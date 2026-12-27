# Draws the window, button and icon art.
import os
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
import cairosvg,io
from PIL import Image
O=ROOT+"/GotQuests/Art/"
def out(n,s,body,defs=""):
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {s} {s}"><defs>{defs}</defs>{body}</svg>'
    im=Image.open(io.BytesIO(cairosvg.svg2png(svg.encode(),output_width=s*4))).convert("RGBA").resize((s,s),Image.LANCZOS); im.save(O+n+".tga")
def g(id,*st): return f'<linearGradient id="{id}" x1="0" y1="0" x2="0" y2="1">'+"".join(f'<stop offset="{o}" stop-color="{c}"/>' for o,c in st)+'</linearGradient>'
ring=g("r",(0,"#ffe9a3"),(.35,"#d79a2b"),(.7,"#8a5312"),(1,"#e0a93c"))
r=lambda i,rx,f,s,e="":f'<rect x="{i}" y="{i}" width="{s-2*i}" height="{s-2*i}" rx="{rx}" fill="{f}" {e}/>'
out("Window",128,r(0,14,"#120a03",128)+r(1.5,12.5,"url(#r)",128)+r(6,9,"#120a03",128)+r(7.5,8,"url(#b)",128),ring+g("b",(0,"#173f59"),(.3,"#102c44"),(1,"#081626")))
out("Inset",64,r(0,6,"#2c6478",64)+r(1,5,"#06111d",64))
out("Field",64,r(0,5,"#3b8296",64)+r(1,4,"#040c15",64))
def btn(n,edge,*st): out(n,64,r(0,6,"#0a0602",64)+r(1,5,edge,64)+r(2.3,4,"url(#b)",64)+'<rect x="4" y="3" width="56" height="1.2" rx=".6" fill="#fff" opacity=".22"/>',g("b",*st))
btn("Button","#b8842c",(0,"#24617a"),(1,"#113248"))
btn("ButtonHover","#ffd76b",(0,"#318199"),(1,"#174560"))
btn("ButtonOff","#4a4a45",(0,"#1b2f3c"),(1,"#111f2a"))
btn("Primary","#fff0b0",(0,"#ffdf70"),(1,"#e08e18"))
btn("PrimaryHover","#ffffff",(0,"#fff0a8"),(1,"#f5a52c"))
btn("PrimaryOff","#6b5a35",(0,"#5b4d2c"),(1,"#3b311b"))
out("Tick",32,'<path d="M7 17 L13.5 23.5 L25.5 8.5" fill="none" stroke="#06121d" stroke-width="7.5" stroke-linecap="round" stroke-linejoin="round"/><path d="M7 17 L13.5 23.5 L25.5 8.5" fill="none" stroke="url(#t)" stroke-width="4.4" stroke-linecap="round" stroke-linejoin="round"/>',g("t",(0,"#b9fff0"),(1,"#2fb9b4")))
def cl(n,a,b): out(n,32,f'<circle cx="16" cy="16" r="15.5" fill="#120a03"/><circle cx="16" cy="16" r="14.2" fill="url(#r)"/><circle cx="16" cy="16" r="11.2" fill="{a}"/><path d="M11.5 11.5 L20.5 20.5 M20.5 11.5 L11.5 20.5" stroke="{b}" stroke-width="3.2" stroke-linecap="round"/>',ring)
cl("Close","#123550","#ffd76b"); cl("CloseHover","#8c2a1c","#fff4c8")
out("Arrow",16,'<path d="M3.5 6 L8 10.8 L12.5 6" fill="none" stroke="#ffd76b" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"/>')
out("Thumb",16,'<rect x="3" y="0" width="10" height="16" rx="4" fill="#120a03"/><rect x="4" y="1" width="8" height="14" rx="3" fill="#5fd3c8"/>')

# The dot used on the map page, tinted in game.
from PIL import ImageDraw
im=Image.new("RGBA",(256,256),(255,255,255,0)); d=ImageDraw.Draw(im)
d.ellipse((8,8,247,247),fill=(0,0,0,255)); d.ellipse((52,52,203,203),fill=(255,255,255,255))
im.resize((32,32),Image.LANCZOS).save(O+"Dot.tga")
