# Adds gold rewards collected in the game with "/gq collect" to GotQuests/QuestMoney.lua.
# Usage: python tools/build_money.py <WTF/Account/.../SavedVariables/GotQuests.lua>
# Only the amounts are read; everything else in that file is ignored.
import os,re,sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT=ROOT+"/GotQuests/QuestMoney.lua"
def pairs(text): return {int(a):int(b) for a,b in re.findall(r"\[(\d+)\] ?= ?(\d+)",text)}
quests={int(m) for m in re.findall(r"^(\d+)\|",open(ROOT+"/GotQuests/QuestData.lua",encoding="utf-8").read(),re.M)}
old=open(OUT,encoding="utf-8").read()
money=pairs(old)
found=re.search(r'^\["money"\] = \{\n(.*?)^\},',open(sys.argv[1],encoding="utf-8",errors="replace").read(),re.M|re.S)
new=pairs(found[1]) if found else {}
changed=sum(1 for i,v in new.items() if i in money and money[i]!=v)
money.update(new)
money={i:v for i,v in money.items() if i in quests}
items=["[%d]=%d"%(i,money[i]) for i in sorted(money)]
lines=[",".join(items[i:i+12]) for i in range(0,len(items),12)]
head=old[:old.index("ns.builtInMoney = {")]
open(OUT,"w",encoding="utf-8").write(head+"ns.builtInMoney = {\n"+"".join(l+",\n" for l in lines)+"}\n")
print("%d of %d quests, %d new in this file, %d changed, %d still missing"%(len(money),len(quests),len(new),changed,len(quests)-len(money)))
