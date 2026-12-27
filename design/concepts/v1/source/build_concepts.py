"""Rebuild editable SVG studies. Authoring dependency: fontTools.
PNG previews are rendered from SVG by render_previews.gd, not retouched.
"""
import json
from pathlib import Path
from html import escape
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont
from fontTools.pens.svgPathPen import SVGPathPen

ROOT = Path(__file__).resolve().parent.parent
FONT = TTFont(ROOT / 'fonts/Manrope-Variable.ttf')
FONTS = {}
P = dict(bg='#F8F7F2', surface='#FFFEFA', ink='#354E50', muted='#60736F',
         line='#CCD8D1', sage='#DCEAE1', coral='#EBC4BC', aqua='#BBDADD',
         gold='#E8D9B1', lilac='#D9D0E9', dark='#202E33', dark_surface='#29393E',
         dark_ink='#E3ECE5', dark_muted='#ADBFBA', dark_line='#7D9892')
SHAPES = {
    'a': 'M64 18 C74 18 84 38 98 62 C113 88 110 108 85 110 L43 110 C19 110 16 92 29 68 L49 31 C54 22 58 18 64 18 Z',
    'b': 'M107 64 A43 43 0 1 1 21 64 A43 43 0 1 1 107 64 Z',
    'c': 'M52 22 H76 C97 22 106 31 106 52 V76 C106 97 97 106 76 106 H52 C31 106 22 97 22 76 V52 C22 31 31 22 52 22 Z',
}
NAMES = {'a': 'Triângulo suave', 'b': 'Círculo', 'c': 'Quadrado suave'}
ICONS = {
    'back': '<path d="M14 5 7 12l7 7M7 12h13"/>',
    'undo': '<path d="M9 5 4 10l5 5M4 10h10a6 6 0 0 1 0 12" transform="translate(0 -2)"/>',
    'restart': '<path d="M4 4v6h6M4.8 9a8 8 0 1 1-.3 6"/>',
    'pause': '<path d="M8 5v14M16 5v14"/>',
    'play': '<path d="m8 5 11 7-11 7Z"/>',
    'levels': '<rect x="4" y="4" width="6" height="6" rx="2"/><rect x="14" y="4" width="6" height="6" rx="2"/><rect x="4" y="14" width="6" height="6" rx="2"/><rect x="14" y="14" width="6" height="6" rx="2"/>',
    'sun': '<circle cx="12" cy="12" r="4"/><path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M5 19l1.5-1.5m11-11L19 5"/>',
    'moon': '<path d="M20 14A8 8 0 0 1 10 4a8.5 8.5 0 1 0 10 10Z"/>',
    'lock': '<rect x="5" y="10" width="14" height="11" rx="3"/><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v3"/>',
    'sound': '<path d="M4 10v4h4l5 4V6l-5 4ZM17 8a6 6 0 0 1 0 8m3-11a10 10 0 0 1 0 14"/>',
    'settings': '<path d="M4 6h16M4 12h16M4 18h16"/><circle cx="8" cy="6" r="2" fill="var(--surface, #FFFEFA)"/><circle cx="16" cy="12" r="2" fill="var(--surface, #FFFEFA)"/><circle cx="10" cy="18" r="2" fill="var(--surface, #FFFEFA)"/>',
    'star': '<path d="m12 3 2.8 5.7 6.3.9-4.6 4.4 1.1 6.3L12 17.3 6.4 20.3l1.1-6.3-4.6-4.4 6.3-.9Z"/>',
}

def text(value, x, y, size, fill=None, weight=500, spacing=0):
    """Text to vector outlines for font-independent review/rendering."""
    if weight not in FONTS:
        FONTS[weight] = instantiateVariableFont(FONT, {'wght': weight}, inplace=False)
    font = FONTS[weight]
    cmap = font.getBestCmap()
    glyphs = font.getGlyphSet()
    scale = size / font['head'].unitsPerEm
    advance = 0
    paths = []
    for character in value:
        name = cmap.get(ord(character), '.notdef')
        pen = SVGPathPen(glyphs)
        glyphs[name].draw(pen)
        d = pen.getCommands()
        if d:
            paths.append(f'<path d="{d}" transform="translate({x+advance:.3f} {y}) scale({scale:.6f} {-scale:.6f})"/>')
        advance += glyphs[name].width * scale + spacing
    return f'<g fill="{fill or P["ink"]}" aria-label="{escape(value, quote=True)}">'+''.join(paths)+'</g>'

def rect(x, y, w, h, fill, stroke='none', r=0, sw=1):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"/>'

def mascot(shape='a', x=0, y=0, size=128, dark=False, with_ids=False):
    line = P['dark_ink'] if dark else P['ink']
    fill = '#30443F' if dark else P['sage']
    ident = lambda name: f' id="{name}"' if with_ids else ''
    return f'''<g transform="translate({x} {y}) scale({size/128})">
    <path{ident('body')} d="{SHAPES[shape]}" fill="{fill}" stroke="{line}" stroke-width="3.2" stroke-linejoin="round"/>
    <g{ident('eyes')} fill="{line}"><rect{ident('eye-left')} x="48" y="58" width="7.5" height="17" rx="3.75"/><rect{ident('eye-right')} x="72.5" y="58" width="7.5" height="17" rx="3.75"/></g></g>'''

def icon(name, x, y, size=24, color=None):
    paths = ICONS[name].replace('var(--surface, #FFFEFA)', P['surface'])
    return f'<g transform="translate({x} {y}) scale({size/24})" stroke="{color or P["ink"]}" stroke-width="1.7" fill="none" stroke-linecap="round" stroke-linejoin="round">{paths}</g>'

def svg(content, width, height, title):
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" role="img"><title>{escape(title)}</title>{content}</svg>'

def options(y=0, width=1440, x=0, height=292):
    out = []
    card = (width-48)/3
    for i, shape in enumerate(SHAPES):
        cx = x+i*(card+24)
        out += [rect(cx,y,card,height,P['surface'],P['line'],24),
                text(shape.upper(),cx+24,y+38,16,P['muted'],600),
                mascot(shape,cx+card/2-70,y+38,140),
                text(NAMES[shape],cx+24,y+height-57,23,weight=600),
                text('1 forma · 2 olhos · contorno leve',cx+24,y+height-26,15,P['muted'])]
        if shape == 'a':
            out += [rect(cx+card-136,y+18,114,29,P['sage'],r=14), text('Sugestão',cx+card-117,y+38,13,weight=600)]
    return ''.join(out)

def bottle(x,y,colors,dark=False,selected=False):
    line = P['dark_ink'] if dark else P['ink']
    sand={'coral':P['coral'],'aqua':P['aqua'],'gold':P['gold']}
    shapes=[]
    for j, color in enumerate(colors):
        sy=y+153-(j+1)*47
        shapes += [rect(x+5,sy,62,46,sand[color],r=3)]
        center=(x+36,sy+23)
        if color=='coral':
            shapes += [f'<circle cx="{center[0]}" cy="{center[1]}" r="3.2" fill="{P["ink"]}"/>']
        elif color=='aqua':
            shapes += [f'<path d="M{center[0]-6} {center[1]}q3-5 6 0t6 0" fill="none" stroke="{P["ink"]}" stroke-width="1.8" stroke-linecap="round"/>']
        else:
            shapes += [f'<path d="m{center[0]} {center[1]-5} 5 5-5 5-5-5Z" fill="none" stroke="{P["ink"]}" stroke-width="1.8"/>']
    shapes += [f'<path d="M{x} {y}v144q0 14 14 14h44q14 0 14-14V{y}M{x-3} {y}h78" fill="none" stroke="{line}" stroke-width="{2.6 if selected else 1.8}" stroke-linecap="round"/>']
    return ''.join(shapes)

def phone(x,y,dark=False):
    bg=P['dark'] if dark else P['surface']
    ink=P['dark_ink'] if dark else P['ink']
    muted=P['dark_muted'] if dark else P['muted']
    line=P['dark_line'] if dark else P['line']
    out=[rect(x,y,420,640,bg,line,28),icon('back',x+27,y+32,24,ink),
         text('Nível 1',x+66,y+52,24,ink,600),text('Fácil · 0 jogadas',x+28,y+97,15,muted),
         mascot('a',x+320,y+25,70,dark),
         bottle(x+46,y+207,['coral','aqua','coral'],dark,True),
         bottle(x+174,y+207,['aqua','coral','aqua'],dark),
         bottle(x+302,y+207,[],dark),
         text('Toque em um frasco para começar.',x+38,y+430,17,muted),
         rect(x+28,y+490,174,54,bg,P['dark_line'] if dark else '#7D9188',15),icon('undo',x+48,y+506,22,ink),text('Desfazer',x+82,y+524,16,ink,600),
         rect(x+218,y+490,174,54,bg,P['dark_line'] if dark else '#7D9188',15),icon('restart',x+234,y+506,22,ink),text('Reiniciar',x+268,y+524,16,ink,600),
         icon('levels',x+28,y+584,22,muted),text('Fases',x+64,y+602,15,muted),icon('pause',x+362,y+584,24,muted)]
    return ''.join(out)

def build():
    (ROOT/'tokens.json').write_text(json.dumps(P,indent=2)+'\n',encoding='utf-8')
    for shape in SHAPES:
        for dark in [False,True]:
            suffix='-dark' if dark else ''
            (ROOT/f'mascots/{shape}{suffix}.svg').write_text(svg(mascot(shape,dark=dark,with_ids=True),128,128,NAMES[shape]),encoding='utf-8')
        lockup=mascot(shape,0,10,98)+text('arenis',114,87,82,weight=600)+text('SAND SORT CHALLENGE',116,117,13,P['muted'],600,1.5)
        (ROOT/f'logos/logo-study-{shape}.svg').write_text(svg(lockup,400,140,'Arenis: Sand Sort Challenge — estudo '+shape.upper()),encoding='utf-8')
        app=rect(0,0,512,512,P['bg'],r=114)+mascot(shape,50,50,412)
        (ROOT/f'logos/app-icon-study-{shape}.svg').write_text(svg(app,512,512,'Estudo do ícone '+shape.upper()),encoding='utf-8')
    for name in ICONS:
        (ROOT/f'icons/{name}.svg').write_text(svg(icon(name,0,0),24,24,name),encoding='utf-8')
    board=[rect(0,0,1600,1440,P['bg']),text('ARENIS / DIREÇÃO VISUAL 01',80,64,14,P['muted'],600,1),
           text('arenis',80,171,94,weight=600),text('SAND SORT CHALLENGE',85,210,17,P['muted'],600,2),
           text('Contornos leves.',1030,130,34,weight=500),text('Tons pastéis. Espaço para respirar.',1030,172,22,P['muted']),
           text('TRÊS SILHUETAS · MESMO SISTEMA VISUAL',80,262,13,P['muted'],600,1),options(286,1440,80),
           text('NO JOGO / CLARO',80,636,13,P['muted'],600,1),text('NO JOGO / ESCURO',540,636,13,P['muted'],600,1),
           phone(80,660),phone(540,660,True),text('PALETA PROPOSTA',1020,684,14,P['muted'],600,1)]
    colors=[('sage','Sálvia'),('coral','Coral'),('aqua','Água'),('gold','Areia'),('lilac','Lavanda'),('ink','Contorno')]
    for i,(key,name) in enumerate(colors):
        cx=1020+(i%3)*174; cy=715+(i//3)*115
        board += [rect(cx,cy,144,52,P[key],P['line'] if key!='ink' else 'none',14),text(name,cx,cy+77,15,weight=600),text(P[key].upper(),cx,cy+99,12,P['muted'])]
    board += [text('TIPOGRAFIA / MANROPE',1020,991,13,P['muted'],600,1),text('Simples. Suave. Legível.',1020,1043,31,weight=600),text('Nível 1   /   Level 1   /   Nivel 1',1020,1080,19,P['muted']),
              text('ÍCONES / CONTORNO 1,7',1020,1148,13,P['muted'],600,1)]
    for i,name in enumerate(ICONS):
        board.append(icon(name,1020+(i%6)*75,1175+(i//6)*54,28))
    board += [text('Estudo A aplicado às telas. Nenhuma forma está aprovada.',80,1361,15,P['muted']),text('Conceitos editáveis · 12 nov 2026',1190,1403,13,P['muted'])]
    (ROOT/'concept-board.svg').write_text(svg(''.join(board),1600,1440,'Arenis — conceitos outline em tons pastéis'),encoding='utf-8')
    (ROOT/'mascot-options.svg').write_text(svg(rect(0,0,1440,356,P['bg'])+options(26,1376,32,300),1440,356,'Três opções de mascote Arenis: A, B e C'),encoding='utf-8')
    (ROOT/'source/shapes.json').write_text(json.dumps({'paths':SHAPES,'names':NAMES,'icons':ICONS},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    (ROOT/'model.js').write_text('"use strict";\nconst Study = '+json.dumps({'paths':SHAPES,'names':NAMES,'icons':ICONS,'palette':P},ensure_ascii=False)+';\n',encoding='utf-8')

if __name__=='__main__':
    build()
