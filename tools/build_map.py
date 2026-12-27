# Run build_quests.py first.
import os
# Writes QuestMap.lua: where each quest starts and where its objectives are, per game map.
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"build_quests.py")).read(); exec(src[:src.index("hidden,A=view(")])
import collections
view("Alliance")
Z=D+"support/Forever/Zones/areaIdToUiMapId.lua"
r.execute("ZP={private={}} QuestieLoader={ImportModule=function() return ZP end}")
r.eval("function(p) assert(loadfile(p))() end")(Z)
r.execute('''
local base=loadstring(ZP.private.areaIdToUiMapId)() local over=loadstring(ZP.private.areaIdToUiMapIdOverride)()
AREA=base for k,v in pairs(over) do AREA[k]=v end
local L=GetLibQuestieDB(7,"ReQuest") local q,n,o,it=L.Quest,L.Npc,L.Object,L.Item
local function put(out,kind,spawns) for area,list in pairs(spawns or {}) do for _,p in ipairs(list) do if type(p)=="table" and p[1] and p[1]>0 then out[#out+1]=kind..":"..area..":"..p[1]..":"..p[2] end end end end
local function item(out,kind,id,seen) if seen[id] then return end seen[id]=true
 for _,x in ipairs(it.npcDrops(id) or {}) do put(out,kind,n.spawns(x)) end
 for _,x in ipairs(it.objectDrops(id) or {}) do put(out,kind,o.spawns(x)) end
 for _,x in ipairs(it.itemDrops(id) or {}) do item(out,kind,x,seen) end end
function SPOTS(id) local out={}
 local s=q.startedBy(id) or {}
 for _,x in ipairs(s[1] or {}) do put(out,"s",n.spawns(x)) end for _,x in ipairs(s[2] or {}) do put(out,"s",o.spawns(x)) end for _,x in ipairs(s[3] or {}) do item(out,"s",x,{}) end
 local b=q.objectives(id) or {} local n_=0 local function grp() n_=n_+1 return "o"..n_ end
 for _,x in pairs(b[1] or {}) do put(out,grp(),n.spawns(x[1])) end for _,x in pairs(b[2] or {}) do put(out,grp(),o.spawns(x[1])) end for _,x in pairs(b[3] or {}) do item(out,grp(),x[1],{}) end
 for _,x in pairs(b[5] or {}) do if type(x)=="table" and type(x[1])=="table" then local g_=grp() for _,y in pairs(x[1]) do put(out,g_,n.spawns(y)) end end end
 local t=q.triggerEnd(id) if t then put(out,grp(),t[2]) end
 for _,x in pairs(q.extraObjectives(id) or {}) do if type(x[1])=="table" then put(out,grp(),x[1]) end end
 local f=q.finishedBy(id) or {} for _,x in ipairs(f[1] or {}) do put(out,"e",n.spawns(x)) end for _,x in ipairs(f[2] or {}) do put(out,"e",o.spawns(x)) end
 TOTAL=n_ return table.concat(out,";")
end
GEAR={} for _,id in ipairs(it.GetAllIds()) do local k=it.class(id) if k==2 or k==4 then for _,x in ipairs(it.questRewards(id) or {}) do GEAR[x]=(GEAR[x] and GEAR[x].."," or "")..id..":"..(it.itemLevel(id) or 0) end end end
''')
gear={int(k):v for k,v in g.GEAR.items()}
area={int(k):int(v) for k,v in g.AREA.items() if v}
ids=[int(l.split("|")[0]) for l in open(ADDON+"QuestData.lua",encoding="latin-1") if re.match(r"\d+\|",l)]
d36="0123456789abcdefghijklmnopqrstuvwxyz"; enc=lambda v:(lambda n:d36[n//36]+d36[n%36])(max(0,min(1000,round(v*10))))
miss=collections.Counter(); lines=[]; maps=collections.Counter(); st=ob=0
def thin(pts,cap):
    size=2.5
    while True: # one point (nearest the middle) per grid cell; coarser until few enough
        c=collections.defaultdict(list)
        for p in pts: c[(int(p[0]/size),int(p[1]/size))].append(p)
        if len(c)<=cap: break
        size*=1.3
    res=set()
    for v in c.values():
        cx=sum(p[0] for p in v)/len(v); cy=sum(p[1] for p in v)/len(v)
        res.add(min(v,key=lambda p:(p[0]-cx)**2+(p[1]-cy)**2))
    return "".join(enc(x)+enc(y) for x,y in sorted(res))
en=0
for id in ids:
    per=collections.defaultdict(lambda:collections.defaultdict(list))
    spots=g.SPOTS(id); placed=set(e.split(":")[0] for e in spots.split(";") if e[:1]=="o"); lost=int(g.TOTAL)-len(placed)
    for e in filter(None,spots.split(";")):
        k,a,x,y=e.split(":"); m=area.get(int(float(a)),0)
        if not m: miss[a]+=1; continue
        per[m][k].append((float(x),float(y)))
    out=[]
    for m in sorted(per):
        if m in(947,1414,1415): continue
        p=per[m]; groups=sorted((int(k[1:]),k) for k in p if k[0]=="o")
        assert all(n<36 for n,_ in groups)
        out.append(f"{m},{thin(p['s'],16)},{'.'.join(d36[n]+thin(p[k],12) for n,k in groups)},{thin(p['e'],8)}"); maps[m]+=1
    if out or id in gear:
        lines.append(f"{id}|{';'.join(out)}|{gear.get(id,'')}|{lost or ''}")
        st+=any(o.split(",")[1] for o in out); ob+=any(o.split(",")[2] for o in out); en+=any(o.split(",")[3] for o in out)
print("some objective unplaced",sum(not l.endswith("|") for l in lines)); print("hand-in",en,"gear",len(gear))
print("quests",len(ids),"placed",len(lines),"with start",st,"with objective",ob); print("unmapped",miss.most_common(12)); print(len(maps),maps.most_common(70))
with open(ADDON+"QuestMap.lua","w",newline="\n") as f:
    f.write("""-- Where quests start, happen and are handed in, and their gear rewards, for the map page.
-- Derived from QuestieDB 1.1.17 by the Questie team and contributors, December 2026.
-- Licensed under the GNU GPL v3; see LICENSE.md.
-- Each line: id|places|gear rewards as item:item level,...|objectives with no known spot
-- Places: map,starts,objectives,hand-ins;map,... with objectives split by dots, each led by
-- its number. A spot is four base-36 digits: two for x, two for y, in tenths of a percent.
local _, ns = ...

ns.questMap = {
""")
    for i in range(0,len(lines),1000): f.write("[==[\n"+"\n".join(lines[i:i+1000])+"\n]==],\n")
    f.write("}\n")
print(os.path.getsize(ADDON+"QuestMap.lua")); print([l for l in lines if l.startswith(("13|","166|","12|","9|"))])
