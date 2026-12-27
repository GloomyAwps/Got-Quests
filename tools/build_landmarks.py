# Writes Landmarks.lua: inns, flight masters and dungeon entrances for the map page.
# Usage: python tools/build_landmarks.py <AddOns folder>
import os
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"build_quests.py")).read(); exec(src[:src.index("hidden,A=view(")])
view("Alliance")
Z=D+"support/Forever/Zones/"
r.execute("ZP={private={}} QuestieLoader={ImportModule=function(_,n) return n=='Expansions' and setmetatable({},{__index=function() return 1 end}) or ZP end}")
r.eval("function(p) assert(loadfile(p))() end")(Z+"areaIdToUiMapId.lua")
r.execute('''
local base=loadstring(ZP.private.areaIdToUiMapId)() local over=loadstring(ZP.private.areaIdToUiMapIdOverride)()
AREA=base for k,v in pairs(over) do AREA[k]=v end
local n=GetLibQuestieDB(7,"GotQuests").Npc OUT={}
for _,id in ipairs(n.GetAllIds()) do local s=n.subName(id) or ""
 local kind=s=="Innkeeper" and "I" or (s:find("Flight Master") or s:find("Gryphon Master") or s:find("Wind Rider Master") or s:find("Hippogryph Master") or s:find("Bat Handler")) and "F"
 if kind and not s:find("NYI") and not s:find("Spectral") then for a,l in pairs(n.spawns(id) or {}) do
  if l[1] and l[1][1]>0 then OUT[#OUT+1]=table.concat({kind,a,l[1][1],l[1][2],n.friendlyToFaction(id) or "",n.name(id)},"|") end end end end''')
area={int(k):int(v) for k,v in g.AREA.items() if v}
rows=set()
for l in g.OUT.values():
    k,a,x,y,f,name=l.split("|"); m=area.get(int(a),0)
    if m and m not in(947,1414,1415): rows.add((m,k,round(float(x)*10),round(float(y)*10),{"A":1,"H":2}.get(f,0),name))
# dungeon entrances, for the dungeons the addon knows
mine={}
for m in re.finditer(r'key = "(\w+)",\s*name = "([^"]+)".*?areas = \{([^}]*)\}',open(ADDON+"Dungeons.lua").read()):
    for a in re.findall(r"\d+",m[3]): mine[int(a)]=(m[1],m[2])
text=open(Z+"dungeons.lua",encoding="utf-8").read(); found=set()
for m in re.finditer(r'^\s*\[(\d+)\] = \{"([^"]+)",(\{[\d,]*\}|nil),(\d+),\{(.*?)\}\}',text,re.M):
    ids=[int(m[1])]+[int(x) for x in re.findall(r"\d+",m[3])]; hit=next((mine[i] for i in ids if i in mine),None)
    if not hit: continue
    for a,x,y in re.findall(r"\{(\d+), ?([\d.]+), ?([\d.]+)\}",m[5]+"}"):
        mm=area.get(int(a),0)
        if mm: rows.add((mm,"D",round(float(x)*10),round(float(y)*10),0,hit[0])); found.add(hit[0])
print("without an entrance:",sorted(v for v in set(mine.values()) if v[0] not in found))
import collections; print(collections.Counter(x[1] for x in rows), len({x[0] for x in rows}),"maps")
with open(ADDON+"Landmarks.lua","w",newline="\n",encoding="utf-8") as f:
    f.write("""-- Inns (I), flight masters (F) and dungeon entrances (D) for the map page.
-- Derived from QuestieDB 1.1.17 by the Questie team and contributors, December 2026.
-- Licensed under the GNU GPL v3; see LICENSE.md.
-- Each entry: map, kind, x, y (tenths of a percent), side (1 Alliance, 2 Horde, 0 both),
-- name of the person or key of the dungeon.
local _, ns = ...

ns.landmarks = {
""")
    for x in sorted(rows): f.write('\t{ %d, "%s", %d, %d, %d, "%s" },\n'%x)
    f.write("}\n")
