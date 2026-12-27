# Draws the logo.
import os
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
import math,cairosvg
from PIL import Image
C=256
def arc(r0,r1,a0,a1,head):
    # thick tapering arrow from a0 to a1 (degrees, clockwise), arrowhead at a1
    p=lambda r,a:(C+r*math.cos(math.radians(a)),C+r*math.sin(math.radians(a)))
    m=(r0+r1)/2; w=(r1-r0)/2
    o=p(r1,a0);o2=p(r1,a1);i2=p(r0,a1);i=p(r0,a0)
    tip=p(m,a1+head); ho=p(r1+w*.95,a1-1); hi=p(r0-w*.95,a1-1)
    f=lambda q:"%.1f %.1f"%q
    return f"M{f(o)} A{r1} {r1} 0 0 1 {f(o2)} L{f(ho)} L{f(tip)} L{f(hi)} L{f(i2)} A{r0} {r0} 0 0 0 {f(i)} Z"
a1=arc(136,172,-58,54,26); a2=arc(136,172,122,234,26)
bang="M218 126 Q256 104 294 126 L279 284 Q256 298 233 284 Z"
svg=f'''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
<defs>
<radialGradient id="bg" cx=".5" cy=".38" r=".7"><stop offset="0" stop-color="#2b6f86"/><stop offset=".55" stop-color="#143a55"/><stop offset="1" stop-color="#081626"/></radialGradient>
<linearGradient id="ring" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffe9a3"/><stop offset=".35" stop-color="#d79a2b"/><stop offset=".7" stop-color="#8a5312"/><stop offset="1" stop-color="#e0a93c"/></linearGradient>
<linearGradient id="gold" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff6c2"/><stop offset=".45" stop-color="#ffcf3a"/><stop offset="1" stop-color="#e58a10"/></linearGradient>
<linearGradient id="arw" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#b9fff0"/><stop offset="1" stop-color="#2fb9b4"/></linearGradient>
<radialGradient id="glow"><stop offset="0" stop-color="#ffd860" stop-opacity=".55"/><stop offset="1" stop-color="#ffd860" stop-opacity="0"/></radialGradient>
</defs>
<circle cx="256" cy="256" r="252" fill="#1a0f05"/>
<circle cx="256" cy="256" r="244" fill="url(#ring)"/>
<circle cx="256" cy="256" r="212" fill="#1a0f05"/>
<circle cx="256" cy="256" r="204" fill="url(#bg)"/>
<circle cx="256" cy="246" r="150" fill="url(#glow)"/>
<g stroke="#06121d" stroke-width="12" stroke-linejoin="round" paint-order="stroke"><path d="{a1}" fill="url(#arw)"/><path d="{a2}" fill="url(#arw)"/></g>
<path d="{a1}" fill="url(#arw)"/><path d="{a2}" fill="url(#arw)"/>
<g stroke="#3a1c02" stroke-width="18" stroke-linejoin="round"><path d="{bang}"/><circle cx="256" cy="344" r="33"/></g>
<path d="{bang}" fill="url(#gold)"/><circle cx="256" cy="344" r="33" fill="url(#gold)"/>
<path d="M232 133 Q250 122 262 122 L256 262 Q250 268 244 262 Z" fill="#fff" opacity=".45"/>
<ellipse cx="247" cy="332" rx="13" ry="9" fill="#fff" opacity=".5"/>
</svg>'''
open(ROOT+"/docs/logo.svg","w").write(svg)
cairosvg.svg2png(svg.encode(),write_to=ROOT+"/docs/logo.png",output_width=1024)
im=Image.open(ROOT+"/docs/logo.png").convert("RGBA")
im.resize((128,128),Image.LANCZOS).save(ROOT+"/GotQuests/Logo.tga")
