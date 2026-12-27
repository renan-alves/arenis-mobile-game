"""Assemble native SVG-rendered frames into the review GIF. Requires Pillow."""
from pathlib import Path
from PIL import Image

root = Path(__file__).resolve().parent.parent / 'previews'
paths = sorted((root / 'frames').glob('*.png'))
if len(paths) != 64:
    raise SystemExit('Run render_previews.gd first: expected 64 frames.')
frames = [Image.open(path).convert('RGB') for path in paths]
frames[0].save(root / 'mascot-motion-a.gif', save_all=True,
               append_images=frames[1:], duration=60, loop=0, disposal=2)
print(root / 'mascot-motion-a.gif')
