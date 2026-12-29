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

# Landmarks on the map page: an inn, a flight master and a dungeon entrance.
def mark(name,shape,color):
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32"><g stroke-linejoin="round" stroke-linecap="round"><g fill="#08131d" stroke="#08131d" stroke-width="6">{shape}</g><g fill="{color}" stroke="none">{shape}</g></g></svg>'
    Image.open(io.BytesIO(cairosvg.svg2png(svg.encode(),output_width=128))).convert("RGBA").resize((32,32),Image.LANCZOS).save(O+name+".tga")
mark("Inn",'<path d="M16 5 L28 15 L25 15 L25 27 L19 27 L19 19 L13 19 L13 27 L7 27 L7 15 L4 15 Z"/>',"#ffb35c")
mark("Flight",'<path d="M4 7 C12 6 21 9 28 20 C24 19 21 19 19 20 C20 23 20 25 18 27 C17 23 14 21 11 20 L13 18 C9 17 7 15 6 13 L10 13 C7 12 5 10 4 7 Z"/>',"#8fe3ff")
mark("Dungeon",'<path fill-rule="evenodd" d="M5 27 L5 15 C5 1 27 1 27 15 L27 27 L21 27 L21 16 C21 9 11 9 11 16 L11 27 Z"/>',"#d9a6ff")

# The arrow that points to the next stop when following a route. It points up.
svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><defs>'+g("p",(0,"#ffe9a3"),(1,"#e0901c"))+'</defs><path d="M32 5 L55 56 L32 44 L9 56 Z" fill="url(#p)" stroke="#08131d" stroke-width="5" stroke-linejoin="round"/></svg>'
Image.open(io.BytesIO(cairosvg.svg2png(svg.encode(),output_width=256))).convert("RGBA").resize((64,64),Image.LANCZOS).save(O+"Pointer.tga")

# Soft edges for zone art on the stitched map: "Edge" fades out near a zone map's frame, "Core" is
# an oval in its middle. Drawing a zone's middle over its neighbours' edges hides the seams.
import math
def fade(name,f,s=256):
    im=Image.new("RGBA",(s,s)); px=im.load(); ease=lambda t:(lambda t:t*t*t*(t*(t*6-15)+10))(max(0,min(1,t)))
    for y in range(s):
        for x in range(s):
            px[x,y]=(255,255,255,round(255*ease(f((x+.5)/s,(y+.5)/s))))
    im.save(O+name+".tga")
fade("Edge",lambda x,y:min((min(x,1-x)-.01)/.14,1)*min((min(y,1-y)-.01)/.14,1) if min(x,1-x,y,1-y)>.01 else 0)
fade("Core",lambda x,y:(1-(abs(2*x-1)**2.6+abs(2*y-1)**2.6)**(1/2.6)-.06)/.34)
