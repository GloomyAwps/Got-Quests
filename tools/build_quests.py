# Runs QuestieDB itself offline so its corrections are applied, then writes a compact quest table.
import os,sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADDON=ROOT+"/GotQuests/"
if len(sys.argv)<2: sys.exit("usage: python "+sys.argv[0]+" <AddOns folder that has Questie and QuestieDB in it>")
ADDONS=sys.argv[1].rstrip("/\\")+"/"
import re,base64,zlib,cbor2,os,collections
import lupa.lua51 as l
D=ADDONS+"QuestieDB/"; Q=ADDONS+"Questie/Database/Corrections/"
r=g=None
meta={}; files=[]
for line in open(D+"QuestieDB_Forever.toc",encoding="latin-1",newline="\n"):
    line=line.rstrip("\r\n")
    m=re.match(r'## ([^:]+): (.*)',line)
    if m: meta[m[1]]=m[2]
    elif line and line[0]!="#": files.append(line.replace("\\","/"))
def T(x):
    if isinstance(x,str): return x.encode().decode("latin-1")
    if isinstance(x,bytes): return x.decode("latin-1")
    if isinstance(x,dict): return r.table_from({(k.decode() if isinstance(k,bytes) else k):T(v) for k,v in x.items()})
    if isinstance(x,list): return r.table_from([T(v) for v in x])
    return x
b=lambda s:s.encode("latin-1")
def view(faction):
    global r,g
    r=l.LuaRuntime(encoding="latin-1"); g=r.globals()
    g.py_meta=lambda a,k: meta.get(k)
    g.py_b64=lambda s: base64.b64decode(b(s)).decode("latin-1")
    def dz(s,m=None):
        for w in(-15,15,31):
            try: return zlib.decompress(b(s),w).decode("latin-1")
            except zlib.error: pass
        raise ValueError
    g.py_z=dz; g.py_cbor=lambda s:T(cbor2.loads(b(s)))
    g.FACTION=faction
    r.execute('''
C_AddOns={GetAddOnMetadata=function(a,k) return py_meta(a,k) end,IsAddOnLoaded=function() return true end}
C_EncodingUtil={DecodeBase64=function(s) return py_b64(s) end,DecompressString=function(s,m) return py_z(s) end,DeserializeCBOR=function(s) return py_cbor(s) end}
UnitFactionGroup=function() return FACTION,FACTION end GetLocale=function() return "enUS" end
UnitRace=function() return "Dwarf","Dwarf",3 end UnitClass=function() return "Paladin","PALADIN",2 end UnitLevel=function() return 20 end
UnitClassBase=function() return "PALADIN",2 end CreateFrame=function() return setmetatable({},{__index=function() return function() end end}) end C_Timer={After=function() end}
GetBuildInfo=function() return "1.60.1","71619","",16001 end WOW_PROJECT_ID=18 strtrim=function(s) return s end debugstack=function() return "" end
bit=bit or {band=function(a,b) local r,p=0,1 while a>0 and b>0 do if a%2==1 and b%2==1 then r=r+p end a=math.floor(a/2) b=math.floor(b/2) p=p*2 end return r end,bor=function(a,b) return a end}
wipe=function(t) for k in pairs(t) do t[k]=nil end return t end tinsert=table.insert floor=math.floor
NS={}''')
    run=r.eval("function(p,...) local f,e=loadfile(p) if not f then error(e) end return f(...) end")
    for f in files:
        if os.path.exists(D+f): run(D+f,"QuestieDB",g.NS)
        else: print("skip",f)
    print("contract ok:", g.GetLibQuestieDB is not None)
    # quests Questie marks as not in the live game
    r.execute('''
Questie=setmetatable({Debug=function() end,IsForever=true,IsClassic=true,db={profile={},global={},char={}}},{__index=function() return nil end})
local mods={} QuestieLoader={ImportModule=function(_,n) mods[n]=mods[n] or {private={}} return mods[n] end,CreateModule=function(_,n) mods[n]=mods[n] or {private={}} return mods[n] end} MODS=mods
mods.Expansions={Era=1,Classic=1,Tbc=2,Wotlk=3,Cata=4,MoP=5,Current=1}
''')
    for f in("BlacklistFilter.lua","ContentPhases/ContentPhases.lua","ContentPhases/Forever.lua","QuestieQuestBlacklist.lua"): 
        run(Q+f,"Questie",r.table())
    hid=r.eval("MODS.BlacklistFilter.filterExpansion(MODS.QuestieQuestBlacklist:Load())")
    hidden={int(k) for k,v in hid.items() if v is True}
    print("hidden",len(hidden))
    r.execute('''
local L=GetLibQuestieDB(7,"ReQuest") local q,n=L.Quest,L.Npc local x=L.Support.Get("QuestXP").db
function ROW(id)
 local s=q.startedBy(id) local a,h,o,giver=false,false,false
 local npcs=s and s[1]
 if npcs and npcs[1] then giver=n.name(npcs[1]) for _,i in ipairs(npcs) do local f=n.friendlyToFaction(i) if f=="A" then a=true elseif f=="H" then h=true else o=true end end end
 local other=FACTION=="Horde" and "A" or "H" local ok=not(npcs and npcs[1])
 for _,i in ipairs(npcs or {}) do if n.friendlyToFaction(i)~=other then ok=true end end
 local xp=x[id]
 return q.name(id),q.questLevel(id),q.requiredLevel(id),q.zoneOrSort(id),xp and xp[1],xp and xp[2],q.requiredRaces(id),q.requiredClasses(id),q.questFlags(id),ok,giver,table.concat(q.objectivesText(id) or {}," "),table.concat(q.preQuestSingle(id) or {},","),table.concat(q.preQuestGroup(id) or {},",")
end IDS=L.Quest.GetAllIds() RM=L.Enum.raceMaskById''')

    return hidden,{int(i):g.ROW(i) for i in g.IDS.values()}
hidden,A=view("Alliance"); hh,H=view("Horde"); hidden&=hh
def norm(t):
    t=(t or "").encode("latin-1").decode("utf8","ignore").replace("\u2019","").lower(); t=re.sub(r"['\-.,:!?]","",t); t=re.sub(r"\s+"," ",t).strip(); return re.sub(r"^the ","",t)
DUN=[(m[1],norm(m[2]),set(map(int,re.findall(r"\d+",m[3])))) for m in re.finditer(r'key = "(\w+)",\s*name = "([^"]+)".*?areas = \{([^}]*)\}',open(ADDON+"Dungeons.lua").read())]
assert len(DUN)==28,len(DUN)
tags=collections.Counter()
rows=[];drop=collections.Counter()
for id in sorted(set(A)|set(H)):
    ra,rh=A.get(id),H.get(id); fa,fh=bool(ra and ra[9]),bool(rh and rh[9])
    use=rh if (fh and not fa) else (ra or rh)
    name,lv,need,area,xl,xp,races,classes,flags,_,giver,obj,pre1,preAll=use
    side=1 if fa and not fh else 2 if fh and not fa else 0
    alt=rh[10] if side==0 and rh and rh[10] and rh[10]!=giver else ""
    if not name or re.search(r'<[A-Z]+>',name): drop["unfinished"]+=1; continue
    if id in hidden: drop["not in game"]+=1; continue
    lv=lv or 0; 
    if lv<=0: lv=xl if xl and xl>0 else need or 0
    o=norm(obj); tag=next((k for k,nm,ar in DUN if int(area or 0) not in ar and nm in o),'')
    if tag: tags[tag]+=1
    c=lambda s:(s or "").replace("|","/").replace("\n"," ")
    n=lambda v:"" if not v else str(int(v))
    rows.append("|".join([str(id),c(name),n(lv),n(need),n(area),n(xp),n(races),n(classes),n(side),"?" if not flags and id>=80000 else "1" if (int(flags or 0)>>3)&1 else "",c(giver)]+[c(alt),tag,(pre1 or '').replace('-',''),(preAll or '').replace('-','')]))
print(len(rows),drop,"with xp",sum(1 for x in rows if x.split("|")[5]))
out="\n".join(rows); assert "]==]" not in out
CH=[rows[i:i+1000] for i in range(0,len(rows),1000)]
with open(ADDON+"QuestData.lua","w",encoding="latin-1",newline="\n") as f:
    f.write('''-- Built-in quest list for World of Warcraft: Forever (1.60.1).
-- Derived from QuestieDB 1.1.17 by the Questie team and contributors, reduced to the
-- fields ReQuest shows. Modified December 2026. Licensed under the GNU GPL v3; see LICENSE.md.
-- Each line: id|name|level|required level|area|base XP|race mask|class mask|side (1 Alliance, 2 Horde)|shareable (1 yes, ? not known)|quest giver|Horde quest giver if different|dungeon it leads to|needs one of these quests first|needs all of these first
local _, ns = ...

ns.questData = {
''')
    for c in CH: f.write("[==[\n"+"\n".join(c)+"\n]==],\n")
    f.write("}\n")
print(os.path.getsize(ADDON+"QuestData.lua")); print("\n".join(rows[:6])); print({int(k):int(v) for k,v in g.RM.items()})

TXT={}
for id in sorted(set(A)|set(H)):
    for v in (A.get(id),H.get(id)):
        if v and v[11] and id not in TXT: TXT[id]=v[11].replace("\n"," ").strip()
keep={int(x.split("|")[0]) for x in rows}
TXT={k:v for k,v in TXT.items() if k in keep and v}
print("texts",len(TXT),sum(map(len,TXT.values())),max(map(len,TXT.values())))
for k in (166,168,96395,214): print(k,len(TXT.get(k,"")),repr(TXT.get(k,"")[:60]))
lines=[f"{k}|{v}" for k,v in TXT.items()]; assert not any("]==]" in x for x in lines)
with open(ADDON+"QuestText.lua","w",encoding="latin-1",newline="\n") as f:
    f.write("""-- One-line summaries for the built-in quest list, in English. Each line: id|summary
-- Derived from QuestieDB 1.1.17 by the Questie team and contributors, December 2026.
-- Licensed under the GNU GPL v3; see LICENSE.md.
local _, ns = ...

ns.questText = {
""")
    for i in range(0,len(lines),1000): f.write("[==[\n"+"\n".join(lines[i:i+1000])+"\n]==],\n")
    f.write("}\n")
print("lead-ups",tags)
