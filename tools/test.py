# Runs the addon's real files on a pretend server with several players.
# Usage: python tools/test.py [random seed]
import os,sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADDON=ROOT+"/GotQuests/"
import lupa.lua51 as l
r=l.LuaRuntime(); r.execute("math.randomseed(%d)"%int(sys.argv[1] if len(sys.argv)>1 else 1))
r.eval("function(p,d) assert(loadfile(p))(d) end")(ROOT+"/tools/sim.lua",ADDON[:-1])
