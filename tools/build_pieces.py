# Writes Pieces.lua: which picture shows which part of each zone map, so land that hasn't been
# explored yet can be drawn in detail too.
# Usage: python tools/build_pieces.py <OpenMap's Data/Forever/Reveal.lua>
import os,re,sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
text=open(sys.argv[1],encoding="utf-8").read(); text=text[text.index("ns.MapReveal = {"):]; text=text[:text.index("\n}")]
out=[]
for art,body in re.findall(r"\[(\d+)\] = \{(.*?)\},?\n",text+"\n"):
    parts=[f"{k}={v.replace(' ','')}" for k,v in re.findall(r'\["([\d:]+)"\] = "([\d, ]+)"',body)]
    out.append(f'\t[{art}] = "{";".join(parts)}",')
print(len(out),"zone pictures,",sum(l.count("=") -1 for l in out),"pieces")
open(ROOT+"/GotQuests/Pieces.lua","w",newline="\n").write("""-- The pieces that make up each zone map's picture, explored or not.
-- Taken from OpenMap (https://www.curseforge.com/wow/addons/openmap), Copyright (c) 2026
-- OpenMap contributors, MIT license; see LICENSE.md. Reformatted December 2026.
-- [map art] = "width:height:x:y=file,file,...;..."
local _, ns = ...

ns.pieces = {
"""+"\n".join(out)+"\n}\n")
