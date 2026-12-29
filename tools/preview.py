# Draws a rough picture of a page without the game, for checking the layout.
# Usage: python tools/preview.py main|idle|list|menu|welcome|layer|feedback|map|route|zoom|continent|follow|found
import os,sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADDON=ROOT+"/GotQuests/"
import sys,re,lupa.lua51 as l
from PIL import Image,ImageDraw,ImageFont
S=2; mode=sys.argv[1]; A=ADDON
r=l.LuaRuntime(); w,ui=r.eval("function(p,d,m) return assert(loadfile(p))(d,m) end")(ROOT+"/tools/sim.lua",A[:-1],mode)
F="/usr/share/fonts/truetype/dejavu/DejaVuSansCondensed-Bold.ttf"
fonts={"GameFontNormalLarge":ImageFont.truetype(F,15*S),"GameFontNormal":ImageFont.truetype(F,int(11.5*S)),"GameFontNormalSmall":ImageFont.truetype(F,int(9.6*S))}
W,H=int(ui.w),int(ui.h); im=Image.new("RGBA",(W*S,H*S),(58,72,52,255))
cache={}
def fr(p): return (0 if "LEFT" in p else 1 if "RIGHT" in p else .5, 0 if "TOP" in p else 1 if "BOTTOM" in p else .5)
def strip(t): return re.sub(r"\|c[0-9a-f]{8}|\|r","",t)
def es(o):
    s=1
    while o is not None: s*=o["scale"] or 1; o=o["parent"]
    return s
def rect(o):
    if o["seq"]==ui["seq"]: return (0,0,W,H)
    if o["seq"] in cache: return cache[o["seq"]]
    if o["all"] is not None: v=rect(o["all"])
    else:
        k_=es(o); w_,h_=(o["w"] or 0)*k_,(o["h"] or 0)*k_
        if o["kind"]=="FontString":
            f=fonts[o["font"]]; h_=h_ or f.size/S*1.15
            if not w_: w_=f.getlength(strip(o["text"]))/S
        xs=[];ys=[]
        for p,(rel,rp,x,y) in ((p,(q[1],q[2],q[3],q[4])) for p,q in o["pts"].items()):
            R=rect(rel); fx,fy=fr(rp); px=R[0]+(R[2]-R[0])*fx+x*k_; py=R[1]+(R[3]-R[1])*fy-y*k_; a=fr(p); xs.append((a[0],px)); ys.append((a[1],py))
        def solve(v,s):
            d=dict(v)
            if 0 in d and 1 in d: return d[0],d[1]
            if not v: return 0,s
            for k in (0,1,.5):
                if k in d: return d[k]-s*k,d[k]-s*k+s
        x0,x1=solve(xs,w_); y0,y1=solve(ys,h_); v=(x0,y0,x1,y1)
    cache[o["seq"]]=v; return v
def tga(p):
    return Image.open(A+p.split("GotQuests\\")[1].replace("\\","/")+".tga").convert("RGBA")
def clipbox(o):
    b=(0,0,W,H); p=o["parent"]
    while p is not None and p["seq"]!=ui["seq"]:
        if p["kind"]=="ScrollFrame" or p["clips"]:
            q=rect(p); b=(max(b[0],q[0]),max(b[1],q[1]),min(b[2],q[2]),min(b[3],q[3]))
        p=p["parent"]
    return b
def paste(lay,o):
    b=clipbox(o); m=Image.new("RGBA",im.size); c=tuple(int(v*S) for v in b)
    if c[2]>c[0] and c[3]>c[1]: m.paste(lay.crop(c),c[:2]); im.alpha_composite(m)
def draw(o):
    x0,y0,x1,y1=[int(round(v*S)) for v in rect(o)]; lay=Image.new("RGBA",im.size)
    if o["kind"]=="Texture":
        if x1<=x0 or y1<=y0: return
        if o["color"] is not None:
            c=o["color"]; ImageDraw.Draw(lay).rectangle((x0,y0,x1-1,y1-1),fill=tuple(int(c[i]*255) for i in (1,2,3,4)))
        elif isinstance(o["tex"],int):
            n=o["tex"]; ImageDraw.Draw(lay).rectangle((x0,y0,x1-1,y1-1),fill=(120+n%3*4,104+n%2*4,70,255) if n<20 else (96,112,62,255))
        elif o["tex"]:
            t=tga(o["tex"]); w_,h_=x1-x0,y1-y0
            if o["vc"] is not None:
                R,G,B_,A_=t.split(); R=R.point(lambda v,c=o["vc"][1]:int(v*c)); G=G.point(lambda v,c=o["vc"][2]:int(v*c)); B_=B_.point(lambda v,c=o["vc"][3]:int(v*c)); A_=A_.point(lambda v,c=o["alpha"] if o["alpha"] is not None else 1:int(v*c)); t=Image.merge("RGBA",(R,G,B_,A_))
            if o["rot"]: t=t.rotate(o["rot"]*57.29578)
            if o["slice"] is not None:
                L,T,Rr,B=[o["slice"][i] for i in (1,2,3,4)]; sw,sh=t.size; res=Image.new("RGBA",(w_,h_))
                sx=[0,L,sw-Rr,sw]; sy=[0,T,sh-B,sh]; dx=[0,L*S,w_-Rr*S,w_]; dy=[0,T*S,h_-B*S,h_]
                for i in range(3):
                    for j in range(3):
                        a,b=dx[i+1]-dx[i],dy[j+1]-dy[j]
                        if a>0 and b>0: res.paste(t.crop((sx[i],sy[j],sx[i+1],sy[j+1])).resize((int(a),int(b)),Image.LANCZOS),(int(dx[i]),int(dy[j])))
                t=res
            else: t=t.resize((w_,h_),Image.LANCZOS)
            lay.paste(t,(x0,y0))
    else:
        f=fonts[o["font"]]; base=tuple(int(c*255) for c in ((o["tc"][1],o["tc"][2],o["tc"][3]) if o["tc"] else (1,1,1))); d=ImageDraw.Draw(lay)
        t=re.sub(r"\|T[^|]*UI-(\w)\w+Icon[^|]*\|t",lambda m:{"G":"|cffffd700●|r","S":"|cffc8c8d0●|r","C":"|cffc87533●|r"}[m[1]],o["text"])
        if (o["w"] or 0)>300 and f.getlength(strip(t).replace("\n"," "))>(x1-x0):
            ln=[];
            for para in strip(t).split("\n"):
                cur=""
                for wrd in para.split(" "):
                    if f.getlength(cur+" "+wrd)>x1-x0: ln.append(cur); cur=wrd
                    else: cur=(cur+" "+wrd).strip()
                ln.append(cur)
            for n,q in enumerate(ln): d.text((x0,y0+n*13*S),q,font=f,fill=base+(255,))
            return paste(lay,o)
        pl=strip(t); wd=f.getlength(pl); mx=x1-x0
        if wd>mx+2:
            while pl and f.getlength(pl+"...")>mx: pl=pl[:-1]
            t=pl+"..."; wd=f.getlength(t)
        x=x0 if o["just"]=="LEFT" else x0+(mx-wd)/2; y=(y0+y1)/2
        col=base
        for part in re.split(r"(\|c[0-9a-f]{8}|\|r)",t):
            if part.startswith("|c"): col=tuple(int(part[i:i+2],16) for i in (4,6,8))
            elif part=="|r": col=base
            elif part: (base!=(40,20,2)) and d.text((x+S*.6,y+S*.6),part,font=f,fill=(0,0,0,200),anchor="lm"); d.text((x,y),part,font=f,fill=col+(255,),anchor="lm"); x+=f.getlength(part)
    paste(lay,o)
LO={"BACKGROUND":0,"BORDER":1,"ARTWORK":2,"OVERLAY":3}
late=[]
def walk(o):
    if not o["shown"]: return
    ks=list(o["kids"].values()); regs=[k for k in ks if k["kind"] in("Texture","FontString") and k["shown"] and k["layer"]!="HIGHLIGHT" and not (k["ischeck"] and not o["checked"])]
    for k in sorted(regs,key=lambda k:LO.get(k["layer"],2)): draw(k)
    for k in ks:
        if k["kind"]=="Line" and k["shown"]:
            R=rect(o); c=k["color"]; lay=Image.new("RGBA",im.size); ImageDraw.Draw(lay).line([(R[0]+k["a"][1])*S,(R[1]-k["a"][2])*S,(R[0]+k["b"][1])*S,(R[1]-k["b"][2])*S],fill=tuple(int(c[i]*255) for i in (1,2,3,4)),width=int(k["th"]*S)); paste(lay,k)
    if o["kind"]=="EditBox" and o["text"]:
        R=rect(o); d=ImageDraw.Draw(im)
        if "\n" in o["text"]:
            for n,q in enumerate(o["text"].split("\n")): d.text((R[0]*S,(R[1]+n*13)*S),q[:78],font=fonts["GameFontNormalSmall"],fill=(255,255,255,255))
        else: d.text(((R[0]+7)*S,(R[1]+R[3])/2*S),o["text"],font=fonts["GameFontNormalSmall"],fill=(255,255,255,255),anchor="lm")
    for k in ks:
        if k["kind"] in("Texture","FontString","Line"): continue
        if (k["flvl"] or 0)>=10: late.append(k)
        else: walk(k)
walk(w)
i=0
while i<len(late): walk(late[i]); i+=1
R=rect(w); im.crop((int((R[0]-24)*S),int((R[1]-24)*S),int((R[2]+16)*S),int((R[3]+16)*S))).convert("RGB").save(f"{ROOT}/preview-{mode}.png")
