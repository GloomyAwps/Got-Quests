# Writes Needs.lua: what else a quest asks for besides level, class, race and earlier quests.
# Usage: python tools/build_needs.py <AddOns folder>, after build_quests.py
import os
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"build_quests.py")).read(); exec(src[:src.index("hidden,A=view(")])
view("Alliance")
r.execute('''
local q=GetLibQuestieDB(7,"GotQuests").Quest
local function list(v) local t={} for _,x in ipairs(v or {}) do t[#t+1]=x end return t end
function N(id) local o={} local function add(k,...) o[#o+1]=k..table.concat({...},":") end
 local s=q.requiredSkill(id) if s and s[1] then add("skill=",s[1],s[2] or 1) end
 s=q.requiredSpecialization(id) if s and s>0 then add(s<1000 and "skill=" or "spell=",s,1) end
 s=q.requiredMinRep(id) if s and s[1] then add("rep=",s[1],s[2]) end
 s=q.requiredMaxRep(id) if s and s[1] then add("norep=",s[1],s[2]) end
 s=q.requiredMaxLevel(id) if s and s>0 then add("max=",s) end
 s=q.requiredSpell(id) if s and s~=0 then add(s>0 and "spell=" or "nospell=",math.abs(s)) end
 -- closed once any of these is taken or done
 local x=list(q.exclusiveTo(id)) for _,f in ipairs({"nextQuestInChain","breadcrumbForQuestId"}) do s=q[f](id) if s and s>0 then x[#x+1]=s end end if #x>0 then o[#o+1]="closed="..table.concat(x,",") end
 -- hidden while any of these is in the log
 x=list(q.breadcrumbs(id)) s=q.disabledByQuest(id) if s and s>0 then x[#x+1]=s end if #x>0 then o[#o+1]="while="..table.concat(x,",") end
 s=q.parentQuest(id) if s and s>0 then add("during=",s) end
 s=q.availableUntilCompleted(id) if s and s>0 then add("until=",s) end
 s=q.availableStartingWith(id) if s and s>0 then add("from=",s) end
 return table.concat(o," ") end''')
ids=[int(l.split("|")[0]) for l in open(ADDON+"QuestData.lua",encoding="latin-1") if re.match(r"\d+\|",l)]
out=[f"{i}|{g.N(i)}" for i in ids if g.N(i)]
print(len(out),"quests",collections.Counter(p.split("=")[0] for l in out for p in l.split("|")[1].split()))
with open(ADDON+"Needs.lua","w",newline="\n") as f:
    f.write("""-- What quests ask for besides level, class, race and earlier quests.
-- Derived from QuestieDB 1.1.17 by the Questie team and contributors, December 2026.
-- Licensed under the GNU GPL v3; see LICENSE.md.
-- Each line: id|needs. skill=line:rank  spell=id  nospell=id  rep=faction:at least
-- norep=faction:below  max=level  closed=quests that rule it out once taken or done
-- while=quests that hide it while in the log  during=quest that must be in the log
-- until=gone once that quest is done  from=needs that quest taken or done
local _, ns = ...

ns.questNeeds = {
""")
    for i in range(0,len(out),1000): f.write("[==[\n"+"\n".join(out[i:i+1000])+"\n]==],\n")
    f.write("}\n")
