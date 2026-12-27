"""Verify exact ELF build IDs and prepare a Play Console native-symbol archive.

Use symbols from the same official Godot export-template build as the AAB.
The tool does not download anything and never reads signing credentials.
"""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import struct
import zipfile


def elf_build_id(stream) -> str:
    header = stream.read(64)
    if header[:4] != b"\x7fELF":
        raise ValueError("Not an ELF library")
    endian = "<" if header[5] == 1 else ">"
    if header[4] == 2:
        offset = struct.unpack_from(endian + "Q", header, 32)[0]
        length, count = struct.unpack_from(endian + "HH", header, 54)
        offset_field, size_field, integer = 8, 32, "Q"
    else:
        offset = struct.unpack_from(endian + "I", header, 28)[0]
        length, count = struct.unpack_from(endian + "HH", header, 42)
        offset_field, size_field, integer = 4, 16, "I"
    stream.seek(offset)
    table = stream.read(length * count)
    for index in range(count):
        program = table[index * length:(index + 1) * length]
        if struct.unpack_from(endian + "I", program)[0] != 4:
            continue
        position = struct.unpack_from(endian + integer, program, offset_field)[0]
        size = struct.unpack_from(endian + integer, program, size_field)[0]
        stream.seek(position)
        notes = stream.read(size)
        cursor = 0
        while cursor + 12 <= len(notes):
            name_size, descriptor_size, kind = struct.unpack_from(endian + "III", notes, cursor)
            cursor += 12
            name = notes[cursor:cursor + name_size].rstrip(b"\0")
            cursor += (name_size + 3) & ~3
            descriptor = notes[cursor:cursor + descriptor_size]
            cursor += (descriptor_size + 3) & ~3
            if name == b"GNU" and kind == 3:
                return descriptor.hex()
    raise ValueError("GNU build ID not found")


def prepare(bundle: Path, symbols: Path, output: Path) -> dict:
    if output.resolve() in [bundle.resolve(), symbols.resolve()]:
        raise ValueError("Output must differ from both input archives")
    records = []
    with zipfile.ZipFile(bundle) as app, zipfile.ZipFile(symbols) as source:
        for entry in sorted(app.namelist()):
            if not entry.startswith("base/lib/") or not entry.endswith(".so"):
                continue
            name = entry.removeprefix("base/lib/")
            if len(Path(name).parts) != 2 or ".." in Path(name).parts:
                raise ValueError("Unexpected native-library path")
            with app.open(entry) as stream:
                expected = elf_build_id(stream)
            with source.open(name) as stream:
                actual = elf_build_id(stream)
            if actual != expected:
                raise ValueError("Mismatched native symbols: " + name)
            records.append({"library": name, "build_id": actual})
        if not records:
            raise ValueError("No native libraries in bundle")
        output.parent.mkdir(parents=True, exist_ok=True)
        temporary = output.with_suffix(output.suffix + ".tmp")
        try:
            with zipfile.ZipFile(temporary, "w", zipfile.ZIP_DEFLATED, compresslevel=1) as target:
                for record in records:
                    name = record["library"]
                    with source.open(name) as incoming, target.open(name, "w", force_zip64=True) as outgoing:
                        shutil.copyfileobj(incoming, outgoing, 1024 * 1024)
            if temporary.stat().st_size > 800_000_000:
                raise ValueError("Native-symbol archive exceeds 800 MB")
            temporary.replace(output)
        finally:
            temporary.unlink(missing_ok=True)
    digest = hashlib.sha256()
    with output.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    report = {"bundle": bundle.name, "archive": output.name, "size_bytes": output.stat().st_size,
              "sha256": digest.hexdigest(), "libraries": records}
    output.with_suffix(".json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    return report


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bundle", required=True, type=Path)
    parser.add_argument("--symbols", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    print(json.dumps(prepare(args.bundle, args.symbols, args.output), indent=2))


if __name__ == "__main__":
    main()
