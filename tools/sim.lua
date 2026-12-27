-- fake server + N clients running the real addon files
local DIR,PREVIEW = ...
now = 0
local timers = {}
local function after(d, f, rep) local t={at=now+d,f=f,rep=rep}; timers[#timers+1]=t; return t end
function World(opt)
  now=0; timers={}
  local W={clients={},opt=opt or {},log={},order={}}
  local function fire(c,ev,...) for _,f in ipairs(c.frames) do if f.ev[ev] and f.scripts.OnEvent then f.scripts.OnEvent(f,ev,...) end end end
  W.fire=fire
  local function roster(p) for _,m in ipairs(p) do fire(m,"GROUP_ROSTER_UPDATE") end end
  local function leave(c) local p=c.party; if not p then return end
    for i,m in ipairs(p) do if m==c then table.remove(p,i) break end end
    c.party=nil; if #p==1 then p[1].party=nil end; roster(p) end
  W.leave=leave
  function W.add(name,o)
    local c={name=name,guid="Player-1-"..name:gsub(" ",""),quests=o.quests or {},done=o.done or {},map=o.map or 1,frames={},far=o.far,prints={},level=20,max=o.max or 25,ignore={}}
    c.title={}
    W.clients[name]=c; W.order[#W.order+1]=c
    local e={} ; c.env=e
    for _,k in ipairs{"pairs","ipairs","next","select","tonumber","tostring","type","unpack","table","string","math","error","assert","pcall","coroutine","xpcall"} do e[k]=_G[k] end
    e._G=e
    e.print=function(s) c.prints[#c.prints+1]=s end
    local meta; 
    local seq=0
    local M={}
    local function obj(kind,parent) seq=seq+1 local f={ev={},scripts={},shown=true,text="",kind=kind,parent=parent,pts={},kids={},seq=seq,w=0,h=0}
      if type(parent)=="table" and parent.kids then parent.kids[#parent.kids+1]=f end
      return setmetatable(f,{__index=function(t,k) if M[k] then return M[k] end if type(k)=="string" and k:match("^%u") then return function() end end end}) end
    function M:RegisterEvent(ev) self.ev[ev]=true end
    function M:SetScript(n,fn) self.scripts[n]=fn end
    function M:HookScript(n,fn) local o=self.scripts[n] self.scripts[n]=function(...) if o then o(...) end fn(...) end end
    function M:CreateFontString(_,layer,font) local o=obj("FontString",self) o.layer=layer o.font=font return o end
    function M:CreateTexture(_,layer) local o=obj("Texture",self) o.layer=layer return o end
    function M:SetText(t) assert(t~=nil) self.text=tostring(t) if self.scripts.OnTextChanged then self.scripts.OnTextChanged(self) end end
    function M:GetText() return self.text end
    function M:GetStringWidth() return #self.text*5.6 end
    local function vis(s,b) b=b and true or false if s.shown~=b then s.shown=b local h=s.scripts[b and "OnShow" or "OnHide"] if h then h(s) end end end
    function M:SetShown(b) vis(self,b) end function M:Show() vis(self,true) end function M:Hide() vis(self,false) end
    function M:IsShown() return self.shown end function M:IsVisible() return self.shown end
    function M:SetChecked(b) self.checked=b end function M:GetChecked() return self.checked end
    function M:GetLeft() return 100 end function M:GetTop() return 500 end function M:GetFrameLevel() return 1 end function M:SetFrameLevel(n) self.flvl=n end
    function M:SetSize(w,h) self.w,self.h=w,h end function M:SetWidth(w) self.w=w end function M:SetHeight(h) self.h=h end
    function M:ClearAllPoints() self.pts={} end
    function M:SetAllPoints(o) self.all=o or self.parent end
    function M:SetPoint(p,r,rp,x,y) if type(r)~="table" then x,y,r,rp=r,rp,nil,nil end
      x,y=x or 0,y or 0 assert(type(x)=="number" and type(y)=="number","bad SetPoint") self.pts[p]={r or self.parent,rp or p,x,y} end
    function M:SetTexture(t) self.tex=t end
    function M:SetTextureSliceMargins(l,t,r,b) self.slice={l,t,r,b} end
    function M:SetColorTexture(r,g,b,a) self.color={r,g,b,a or 1} end
    function M:SetTextColor(r,g,b) assert(r and g and b) self.tc={r,g,b} end
    function M:SetJustifyH(j) self.just=j end
    function M:SetRotation(r) self.rot=r end
    local function tx(s,n,t) s[n]=s[n] or s:CreateTexture(nil,"ARTWORK") s[n].tex=t s[n]:SetAllPoints() end
    function M:SetNormalTexture(t) tx(self,"nt",t) end
    function M:SetCheckedTexture(t) tx(self,"ct",t) self.ct.ischeck=true end
    function M:SetThumbTexture(t) self.th=self:CreateTexture(nil,"ARTWORK") self.th.tex=t self.th:SetPoint("TOP") end
    function M:GetThumbTexture() return self.th end
    function M:SetScrollChild(ch) self.sc=ch ch.parent=self ch.pts={TOPLEFT={self,"TOPLEFT",0,0}} end
    function M:GetVerticalScroll() return self.off or 0 end
    function M:GetVerticalScrollRange() return math.max(0,(self.sc and self.sc.h or 0)-self.h) end
    function M:SetVerticalScroll(v) assert(type(v)=="number") if v~=(self.off or 0) then self.off=v if self.sc then self.sc.pts.TOPLEFT[4]=v end if self.scripts.OnVerticalScroll then self.scripts.OnVerticalScroll(self,v) end end end
    function M:SetFocus() if c.focus and c.focus~=self then c.focus:ClearFocus() end c.focus=self if self.scripts.OnEditFocusGained then self.scripts.OnEditFocusGained(self) end end
    function M:ClearFocus() if c.focus==self then c.focus=nil if self.scripts.OnEditFocusLost then self.scripts.OnEditFocusLost(self) end end end
    function M:HighlightText(a,b) self.hl=not(a==0 and b==0) end
    function M:SetValue(v) if v~=self.val then self.val=v if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self,v) end end end
    e.CreateFrame=function(kind,nm,par,tpl) local f=obj(kind,par); f.name=nm if nm then e[nm]=f end c.frames[#c.frames+1]=f; return f end
    function M:GetEffectiveScale() return 1 end function M:IsMouseOver() return c.over==self end function M:SetClipsChildren(b) self.clips=b end function M:SetAlpha(a) self.alpha=a end function M:SetVertexColor(r,g,b) self.vc={r,g,b} end
    function M:CreateLine() local o=obj("Line",self) o.layer="OVERLAY" return o end function M:SetThickness(t) self.th=t end function M:SetStartPoint(p,r,x,y) self.a={x,y} end function M:SetEndPoint(p,r,x,y) self.b={x,y} end
    e.IsMouseButtonDown=function(b) if b=='RightButton' then return c.rmouse end return c.mouse end e.C_TaxiMap={GetTaxiNodesForMap=function(m) return m==1436 and {{nodeID=4,name='Sentinel Hill, Westfall',position={x=.5655,y=.5266}}} or {} end} e.C_MapExplorationInfo={GetExploredAreaIDsAtPosition=function(m,v) if m~=1436 or v.x<.2 or v.x>.8 then return end return {40,v.y<=.95 and 9000+math.floor(v.x*6)*10+math.floor(v.y*6) or nil} end,GetExploredMapTextures=function() return {{textureWidth=300,textureHeight=200,offsetX=100,offsetY=50,fileDataIDs={21,22}}} end}
    e.GameFontHighlightSmall={} e.UIParent=obj"F"; e.UIParent.w=880 e.UIParent.h=640 e.Minimap=obj"M" e.Minimap.GetWidth=function() return 140 end e.Minimap.GetEffectiveScale=function() return 1 end e.Minimap.GetCenter=function() return 500,500 end e.GetCursorPosition=function() return 500,600 end e.GameTooltip=obj"T"; do local G=e.GameTooltip G.lines={} G.SetOwner=function(g,o) g.owner=o g.lines={} g.shown=false end G.ClearLines=function(g) g.lines={} end
      G.SetText=function(g,t) g.lines={t} end G.AddLine=function(g,t,r,gg,b) assert(type(t)=="string") assert(r==nil or type(b)=="number") g.lines[#g.lines+1]=t end G.IsOwned=function(g,o) return g.owner==o and g.shown end end e.UISpecialFrames={}; e.SlashCmdList={}
    e.strtrim=function(s) return (s:gsub("^%s+",""):gsub("%s+$","")) end
    e.strsplit=function(sep,s) local r={} for p in (s..sep):gmatch("(.-)%"..sep) do r[#r+1]=p end return unpack(r) end
    e.GetTime=function() return now end
    e.C_Timer={After=function(d,f) after(d,f) end,NewTicker=function(d,f) after(d,f,d) end}
    e.UnitLevel=function() return c.level end
    e.UnitGUID=function(u) if u=="player" then return c.guid end local i=tonumber(u:match"party(%d)"); if c.party then local n=0 for _,m in ipairs(c.party) do if m~=c then n=n+1 if n==i then return m.guid end end end end end
    e.UnitName=function(u) local who=c; if u~="player" then local g=e.UnitGUID(u); for _,m in ipairs(W.order) do if m.guid==g then who=m end end end
      local a,b=who.name:match("^(%S+) (%S+)$"); return a or who.name,b end
    e.UnitIsDeadOrGhost=function() return c.dead end
    e.InCombatLockdown=function() return c.combat end
    e.IsInInstance=function() return c.instance or false,c.instance and "party" or "none" end e.C_InstanceEncounter={IsEncounterInProgress=function() return c.boss or false end} e.LE_PARTY_CATEGORY_INSTANCE=2 e.time=function() return 1e9+math.floor(now) end e.PlaySound=function() c.sounds=(c.sounds or 0)+1 end e.SOUNDKIT={TELL_MESSAGE=1}
    e.IsInGroup=function(k) return c.party~=nil and k==nil end e.IsInRaid=function() return false end
    e.GetNumGroupMembers=function() return c.party and #c.party or 0 end
    e.UnitIsGroupLeader=function() return c.party and c.party[1]==c end
    e.GetRealZoneText=function() return "" end
    e.IsGuildMember=function() return false end e.IsInGuild=function() return true end e.UnitExists=function(u) return e.UnitGUID(u)~=nil end e.UnitIsConnected=function() return true end e.GetNumSubgroupMembers=function() return c.party and #c.party-1 or 0 end
    e.CreateVector2D=function(x,y) return {x=x,y=y} end e.GetInventoryItemLink=function(u,slot) return c.worn and c.worn[slot] end
    local WORLD={[1436]={0,0,0},[1429]={0,3500,0},[1433]={0,7000,0},[1413]={1,0,0},[1415]={0,-14000,-9333,35000,23333},[1414]={1,-14000,-9333,35000,23333}}
    e.C_Map={GetWorldPosFromMapPos=function(m,v) local w=WORLD[m] or {2,m*5000,0} if m==1455 then return end return w[1],{x=-(w[3]+v.y*(w[5] or 2333)),y=-(w[2]+v.x*(w[4] or 3500))} end,GetPlayerMapPosition=function(m,u) return c.at and {x=c.at[1],y=c.at[2]} end,GetMapInfo=function(m) if m>=1000 and m<1400 then return {mapType=5,parentMapID=m-1000} end if m==1414 or m==1415 then return {mapID=m,mapType=2,parentMapID=947,name=m==1415 and 'Eastern Kingdoms' or 'Kalimdor'} end return {mapID=m,mapType=3,parentMapID=(m==1436 or m==1429 or m==1433) and 1415 or m==1413 and 1414 or 900,name=m==1436 and 'Westfall' or 'Zone '..m} end,GetMapInfoAtPosition=function(m,x,y) return {mapID=1436,name='Westfall'} end,GetMapArtLayers=function(m) return {{layerWidth=1002,layerHeight=668,tileWidth=256,tileHeight=256}} end,GetMapArtLayerTextures=function(m) return {1,2,3,4,5,6,7,8,9,10,11,12} end,GetBestMapForUnit=function() return c.map end}
    e.C_FriendList={IsFriend=function(g) return c.friend==g end,IsIgnoredByGuid=function(g) return c.ignore[g] or false end}
    c.chans={} e.GetChannelName=function(n) return c.chans[n] or 0 end e.LeaveChannelByName=function(n) c.chans[n]=nil end
    e.GetChannelList=function() local t={1,"General",false,2,"Trade",true} for n,i in pairs(c.chans) do t[#t+1]=i t[#t+1]=n t[#t+1]=false end return unpack(t) end
    e.JoinTemporaryChannel=function(n) local k=0 for _,m in ipairs(W.order) do if m.chans[n] then k=k+1 end end
      if W.opt.cap and k>=W.opt.cap then return end local i=4 local used={} for _,v in pairs(c.chans) do used[v]=true end while used[i] do i=i+1 end c.chans[n]=i end
    e.ListChannelByName=function(n) local t={} for _,m in ipairs(W.order) do if m.chans[n] then t[#t+1]=(#t==0 and "*" or "")..m.name end end
      after(.1,function() fire(c,"CHAT_MSG_CHANNEL_LIST",table.concat(t,", "),"","","5. "..n,"","",0,5,n) end) end
    e.Enum={SendAddonMessageResult={Success=0,AddonMessageThrottle=3,ChannelThrottle=8}}
    e.C_ChatInfo={InChatMessagingLockdown=function() return c.boss or false end,SendChatMessage=function(m,k,_,ch) c.said={m,k,ch} end,RegisterAddonMessagePrefix=function() end,SendAddonMessage=function(p,m,d,t)
      assert(#m<=255,"message too long"); assert(#p<=16); assert(not c.boss,"sent during a boss fight") assert(not c.instance or d~="CHANNEL","channel in a dungeon")
      W.log[#W.log+1]=("%.1f %s %s %s %s"):format(now,c.name,d,tostring(t),m)
      if W.opt.throttle and math.random()<.3 then return 3 end
      local function to(m2) after(.1,function() fire(m2,"CHAT_MSG_ADDON",p,m,d,c.name) end) end
      if d=="CHANNEL" then local nm for n,i in pairs(c.chans) do if i==t then nm=n end end assert(nm,"bad channel") if not W.opt.nochannel then for _,m2 in ipairs(W.order) do if m2.chans[nm] then to(m2) end end end
      elseif d=="PARTY" then for _,m2 in ipairs(c.party) do to(m2) end
      else to(assert(W.clients[t],"no player "..tostring(t))) end
      return 0 end}
    e.C_PartyInfo={LeaveParty=function() c.left=true leave(c) end,InviteUnit=function(n) local t=W.clients[n]
      if c.party and c.party[1]~=c then error"not leader" end
      if not c.party and c.pending then error"party busy" end
      if t.party then return end
      if not c.party then c.pending=true after(30,function() c.pending=nil end) end
      t.inviter=c; fire(t,"PARTY_INVITE_REQUEST",c.name,false,false,true,true,false,false,c.guid,false) end}
    e.AcceptGroup=function() local l=c.inviter after(.2,function() l.pending=nil; l.party=l.party or {l}; assert(#l.party<5); table.insert(l.party,c); c.party=l.party; if c.layer~=l.layer then c.evict=now+(W.opt.evict or 60) after(W.opt.evict or 60,function() if c.evict then c.moveto() end end) end roster(c.party) end) end
    e.StaticPopup_FindVisible=function() return {} end e.StaticPopup_Hide=function() end
    e.ERR_QUEST_PUSH_TOO_FAR_S="%s is too far away to accept that quest."; e.ERR_QUEST_PUSH_BUSY_S="%s is busy."
    e.ERR_QUEST_PUSH_PREREQUISITE_S="%s hasn't completed all of the prerequisite quests required for that quest."
    e.QuestFlagsPVP=function() return false end e.QuestGetAutoAccept=function() return false end
    e.GetQuestID=function() return c.offer end
    e.AcceptQuest=function() local id=c.offer c.offer=nil after(.2,function() c.quests[#c.quests+1]={id=id,h="x",t="x"}; fire(c,"QUEST_ACCEPTED",id) if c.offerer then fire(c.offerer,"CHAT_MSG_SYSTEM",c.name:match"^%S+".." has accepted your quest.") end end) end
    local function find(id) for i,q in ipairs(c.quests) do if q.id==id then return i,q end end end
    c.find=find
    -- header row before every quest
    e.GetPlayerFacing=function() return c.facing end e.C_QuestLog={IsComplete=function(id) local _,q=c.find(id) return q and q.complete or false end,GetQuestObjectives=function(id) local _,q=c.find(id) return q and q.left and {{text=q.left,finished=false}} or {{text='x'}} end,GetNumQuestLogEntries=function() return #c.quests*2,#c.quests end,GetMaxNumQuestsCanAccept=function() return c.max end,
      GetInfo=function(i) local q=c.quests[math.ceil(i/2)] if i%2==1 then return {isHeader=true,title=q.h} end return {title=q.t,questID=q.id,level=q.l or 20} end,
      IsPushableQuest=function(id) local _,q=find(id) return q~=nil and not q.noshare end,IsOnQuest=function(id) return find(id)~=nil end,
      IsQuestFlaggedCompleted=function(id) return c.done[id] or false end,GetLogIndexForQuestID=function(id) local i=find(id) return i and i*2 end,
      GetTitleForQuestID=function() end,RequestLoadQuestByID=function(id) if W.opt.slow then after(.6,function() c.rw[id]=true end) end end}
    e.C_CurrencyInfo={GetCoinTextureString=function(m,h) assert(type(m)=="number" and h==12) local o={} for _,x in ipairs{{math.floor(m/10000),"Gold"},{math.floor(m/100)%100,"Silver"},{m%100,"Copper"}} do if x[1]>0 then o[#o+1]=x[1].."|TInterface\\MoneyFrame\\UI-"..x[2].."Icon:12:12:2:0|t" end end return table.concat(o," ") end}
    e.Enum.PhaseReason={Phasing=0,Sharding=1,RuleSet=5} c.layer=o.layer or 1 c.rules=o.rules or 1
    e.UnitPhaseReason=function(u) local g=e.UnitGUID(u) for _,m in ipairs(W.order) do if m.guid==g then if m.rules~=c.rules then return 5 end if m.layer~=c.layer then return 1 end end end end
    e.GetEvictionTimeRemaining=function() return c.evict and c.evict>now and c.evict-now or nil end
    c.moveto=function() if c.party then c.layer=c.party[1].layer end c.evict=nil end e.C_PlayerInteractionManager={ShardTransferConfirm=function() assert(c.evict) c.clicked=true after(1,c.moveto) end}
    e.IsControlKeyDown=function() return c.ctrl end e.IsMetaKeyDown=function() return false end
    e.date=function() return "2026-12-27 12:00" end e.GetBuildInfo=function() return "1.60.1","71619" end e.C_AddOns={GetAddOnMetadata=function(_,k) for l in io.lines(DIR.."/GotQuests.toc") do local v=l:match("^## "..k:gsub("%-","%%-")..": (.*)") if v then return v end end end}
    e.geterrorhandler=function() return function(m) if c.expect then c.caught=m else print("LuaError FAIL "..tostring(m)) end end end
    e.GetLocale=function() return W.opt.locale or "enUS" end c.items={} e.C_Item={GetItemInfoInstant=function(i) local t=({[2041]={'INVTYPE_CHEST',4,2},[6087]={'INVTYPE_LEGS',4,3},[2042]={'INVTYPE_2HWEAPON',2,10},[1]={'INVTYPE_CHEST',4,2},[2]={'INVTYPE_2HWEAPON',2,8},[3]={'INVTYPE_SHIELD',4,6},[1561]={'INVTYPE_CHEST',4,4},[3578]={'INVTYPE_LEGS',4,2}})[i] if t then return i,'','',t[1],1,t[2],t[3] end end,GetDetailedItemLevelInfo=function(l) return c.ilvl[l] end,RequestLoadItemDataByID=function(i) after(.5,function() c.items[i]=true end) end,GetItemQualityColor=function(q) return .1*q,1,0,"ff00ff00" end}
    e.C_TooltipInfo={GetHyperlink=function(l) return {lines={{leftText="Title"},{leftText=" "},{leftText="You are on this quest"},{leftText="Live description text that comes straight from the game client."},{leftText="Requirements:"},{leftText=" - Thing: 0/8"}}} end}
    c.rw={} e.GetNumQuestLogRewards=function(id) return id==166 and 1 or 0 end e.GetNumQuestLogChoices=function(id) return id==166 and 2 or 0 end
    e.GetQuestLogRewardInfo=function(i,id) return c.items[900] and "Fixed Cape" or nil,"icon",3,2,true,900 end e.GetQuestLogChoiceInfo=function(i,id) return "Choice "..i,"icon",1,3,true,900+i end
    e.C_QuestInfoSystem={GetQuestRewardSpells=function() return {} end,GetQuestRewardSpellInfo=function() end}
    e.C_Map.GetAreaInfo=function() end e.BreakUpLargeNumbers=tostring
    local function rew(id,k) for _,m in ipairs(W.order) do local _,q=m.find(id) if q and q[k] then return q[k] end end return 0 end
    e.HaveQuestRewardData=function(id) if W.opt.slow then return c.rw[id] or false end return not W.opt.noreward end e.GetQuestLogRewardXP=function(id) if c.find(id) or not W.opt.noreward then return rew(id,"xp") end return 0 end
    e.GetQuestLogRewardMoney=function(id) if c.find(id) or not W.opt.noreward then return rew(id,"money") end return 0 end
    e.GetQuestLogQuestText=function(i) return "",c.quests[i/2].o or "" end
    e.QuestLogPushQuest=function(i) local q=c.quests[i/2]
      for _,m in ipairs(c.party) do if m~=c then
        local first=m.name:match"^%S+"
        if m.find(q.id) then elseif not W.opt.anylayer and (m.layer~=c.layer or m.rules~=c.rules) then elseif c.far and now<c.far then fire(c,"UI_INFO_MESSAGE",1,first.." is too far away to accept that quest.")
        elseif q.pre then fire(c,"CHAT_MSG_SYSTEM",first.." hasn't completed all of the prerequisite quests required for that quest.")
        elseif m.offer then fire(c,"CHAT_MSG_SYSTEM",first.." is busy.")
        else after(.2,function() m.offer=q.id m.offerer=c fire(m,"QUEST_DETAIL") if m.noaddon and m.offer then after(m.slow or 1,function() m.env.AcceptQuest() end) end end) end end end end
    e.UnitRace=function() return "Dwarf","Dwarf",3 end e.UnitClass=function() return "Paladin","PALADIN",2 end if W.opt.horde then e.UnitRace=function() return "Orc","Orc",2 end e.UnitClass=function() return "Warrior","WARRIOR",1 end end e.UnitFactionGroup=function() return W.opt.horde and "Horde" or "Alliance" end
    e.debugprofilestop=function() return os.clock()*1000 end
    local ns={} e.ns=ns
    for l in io.lines(DIR.."/GotQuests.toc") do if l:match"%.lua" then
      local f=assert(loadfile(DIR.."/"..l:gsub("%s",""))) setfenv(f,e) f("GotQuests",ns) end end
    if not W.opt.data then ns.questData={} end e.GotQuestsDB=not W.opt.fresh and {asked=true,autoJoin=true} or nil e.ERR_QUEST_PUSH_ACCEPTED_S="%s has accepted your quest." e.ERR_QUEST_PUSH_DECLINED_S="%s has declined your quest."
    fire(c,"ADDON_LOADED","GotQuests"); fire(c,"PLAYER_LOGIN"); return c
  end
  function W.run(t) local stop=now+t
    while now<stop do now=now+.1 local due={} local keep={}
      for _,x in ipairs(timers) do if x.at<=now+1e-9 then due[#due+1]=x if x.rep then x.at=now+x.rep keep[#keep+1]=x end else keep[#keep+1]=x end end
      timers=keep for _,x in ipairs(due) do x.f() end end end
  return W
end
local function Q(id,h,t,x) local q={id=id,h=h or "The Deadmines",t=t or ("q"..id)} for k,v in pairs(x or {}) do q[k]=v end return q end
local function ask(c,m) c.env.SlashCmdList.GOTQUESTS(m) end
if PREVIEW then
  local W=World{data=true} local me=W.add("Me",{done=PREVIEW=="idle" and {[166]=false,[65]=true,[2040]=true} or {}}) me.level=22
  W.add("Bran Oak",{far=60,quests={Q(166,"The Deadmines","The Defias Brotherhood",{l=22,xp=2600,money=1500}),Q(2040,"The Deadmines","Underground Assault",{l=20,xp=1700,money=2500}),Q(167,"The Deadmines","Oh Brother. . .",{l=20,xp=1700,money=1200}),Q(214,"The Deadmines","Red Silk Bandanas",{l=17,xp=1450,money=900,pre=true})}})
  local e=me.env local T={[166]="The Defias Brotherhood",[2040]="Underground Assault",[167]="Oh Brother. . .",[214]="Red Silk Bandanas"} e.C_QuestLog.GetTitleForQuestID=function(i) return T[i] end
  local AN={[10]="Duskwood",[40]="Westfall",[12]="Elwynn Forest",[1581]="The Deadmines",[44]="Redridge Mountains",[11]="Wetlands",[38]="Loch Modan",[148]="Darkshore",[331]="Ashenvale",[1]="Dun Morogh"} e.C_Map.GetAreaInfo=function(i) return AN[i] or "Stonetalon Mountains" end
  e.HaveQuestRewardData=function() return true end local old=e.GetQuestLogRewardMoney e.GetQuestLogRewardMoney=function(i) local m=old(i) return m>0 and m or (i*37)%9000 end
  W.run(15)
  if PREVIEW=="main" then ask(me,"dm") for i=1,200 do W.run(.1) me.far=nil end W.clients["Bran Oak"].far=nil W.run(9) e.ns.Refresh() return e.GotQuestsFrame,e.UIParent
  elseif PREVIEW=="layer" then local h=W.clients["Bran Oak"] h.far=nil h.layer=2 ask(me,"dm") W.run(20) return h.env.GotQuestsLayerFrame,h.env.UIParent elseif PREVIEW=="feedback" then ask(me,"dm") for i=1,300 do W.run(.1) end e.ns.ShowFeedback() return e.GotQuestsFeedbackFrame,e.UIParent elseif PREVIEW=="route" then me.map=1436 me.quests[1]={id=12,h="Westfall",t="The People's Militia",xp=910,money=0,l=12} W.run(3) e.ns.ShowMap() W.run(3) local f=e.GotQuestsMapFrame f.route.scripts.OnClick(f.route) for _,p in ipairs{{300,150},{420,300},{555,310},{560,480},{440,720}} do e.ns.route.Add(1436,p[1],p[2]) end e.ns.map.Refresh() return f,e.UIParent elseif PREVIEW=="found" then me.map=1436 e.ns.browser.Load() W.run(3) e.ns.watch.Add{2040,168} W.add("Cato Reed",{map=2,quests={{id=2040,h="The Deadmines",t="Underground Assault",l=20,xp=1,money=0},{id=168,h="Westfall",t="Collecting Memories",l=18,xp=1,money=0}}}) W.run(30) return e.GotQuestsFoundFrame,e.UIParent elseif PREVIEW=="follow" then me.map=1436 me.quests={{id=214,h="Westfall",t="Red Silk Bandanas",xp=1450,money=900,l=17,left="Red Silk Bandana: 3/10"},{id=9,h="Westfall",t="The Killing Fields",xp=900,money=0,l=15,left="Harvest Watcher slain: 0/20"},{id=12,h="Westfall",t="The People's Militia",xp=910,money=0,l=12}} me.at={.44,.80} me.facing=0.4 W.run(3) for _,p in ipairs{{397,770},{567,474},{450,300},{560,312},{567,474}} do e.ns.route.Add(1436,p[1],p[2]) end e.ns.follow.Start() local w=e.GotQuestsFollowFrame w.scripts.OnUpdate(w,1) return w,e.UIParent elseif PREVIEW=="continent" then me.map=1436 W.run(3) e.ns.ShowMap() W.run(3) local f=e.GotQuestsMapFrame f.route.scripts.OnClick(f.route) for _,p in ipairs{{1436,300,350},{1436,555,310},{1436,900,300},{1429,240,600},{1429,420,650},{1429,850,640}} do e.ns.route.Add(p[1],p[2],p[3]) end f.travel.scripts.OnClick(f.travel) W.run(1) return f,e.UIParent elseif PREVIEW=="zoom" then me.map=1436 W.run(3) e.ns.ShowMap() W.run(3) local f=e.GotQuestsMapFrame f.route.scripts.OnClick(f.route) for _,p in ipairs{{300,150},{420,300},{555,310},{560,480},{440,720}} do e.ns.route.Add(1436,p[1],p[2]) end e.GetCursorPosition=function() return 100+315,500-120 end for i=1,4 do f.canvas.scripts.OnMouseWheel(f.canvas,1) end W.run(1) return f,e.UIParent elseif PREVIEW=="map" or PREVIEW=="mapall" then me.map=1436 me.quests[1]={id=12,h="Westfall",t="The People's Militia",xp=910,money=0,l=12} W.run(3) e.ns.ShowMap() W.run(3) local f=e.GotQuestsMapFrame if PREVIEW=="map" then local cv=f.canvas me.mouse=true local function to(i) local a=i/40*6.283 e.GetCursorPosition=function() return 100+(.52+.14*math.cos(a)+.012*math.sin(5*a))*576,500-(.36+.17*math.sin(a)+.015*math.cos(4*a))*384 end end to(0) cv.scripts.OnMouseDown(cv,"LeftButton") for i=1,40 do to(i) cv.scripts.OnUpdate(cv) end me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") end return f,e.UIParent elseif PREVIEW=="welcome" then me.env.GotQuestsDB.asked=false e.ns.ShowWelcome() return e.GotQuestsWelcomeFrame,e.UIParent elseif PREVIEW=="idle" then me.quests[1]={id=214,h="The Deadmines",t="Red Silk Bandanas",xp=1450,money=900,l=17} ask(me,"") W.run(3) local f=e.GotQuestsFrame f.list.rows[3].scripts.OnClick(f.list.rows[3]) for i=1,2 do local r=f.quests.rows[i] r.scripts.OnClick(r) end return e.GotQuestsFrame,e.UIParent
  else ask(me,"list") W.run(3) local B=e.ns.browser B.sort="xp" B.descending=true B.min=18 B.max=25 B.Query() local b=e.GotQuestsBrowserFrame b.pts={CENTER={e.UIParent,"CENTER",0,0}} b.rows[4].record=nil B.Draw() b.rows[4].scripts.OnClick(b.rows[4])
    if PREVIEW=="menu" then b.area.scripts.OnClick(b.area) end return b,e.UIParent end
end
local pass,fail=0,0
local function check(n,b,extra) if b then pass=pass+1 else fail=fail+1 end print((b and "ok   " or "FAIL ")..n..(b and "" or "  "..tostring(extra))) end
local function status(c) local r=c.env.ns.requester.Get() return r and (r.state..": "..r.status) end
local function has(c,...) for _,i in ipairs{...} do if not c.find(i) then return false end end return true end

for _,mode in ipairs{{},{nochannel=true},{throttle=true}} do
  local tag=mode.nochannel and "[channel blocked] " or mode.throttle and "[throttled] " or "[normal] "
  local W=World(mode) local me=W.add("Rilla Dawn",{})
  local a=W.add("Bran Oak",{quests={Q(1),Q(2),Q(9,"Westfall")}}) local b=W.add("Cato",{quests={Q(2),Q(3,"Westfall","Bandanas",{o="Bring 10 bandanas from the Deadmines"})}})
  local d=W.add("Dull",{quests={Q(2)}}) local z=W.add("Farzone",{map=2,quests={Q(4)}})
  W.run(15) me.env.GotQuestsDB.sameZone=true ask(me,"dm") W.run(60)
  check(tag.."gets quests from two helpers",has(me,1,2,3),status(me))
  check(tag.."unrelated quest not shared",not me.find(9))
  check(tag.."redundant helper not invited",not d.inviter)
  check(tag.."other-zone helper left alone",not z.inviter and not me.find(4))
  check(tag.."helpers released",a.left and b.left and not me.party)
  check(tag.."finished",status(me):find"Finished: 3 of",status(me))
end
do local W=World{} local me=W.add("Me",{}) W.add("H",{far=50,quests={Q(1),Q(2)}}) W.run(15) ask(me,"The Deadmines") W.run(15)
  check("far: tells user to move closer",status(me):find"Move closer",status(me)) W.run(60) check("far: resumes when close",has(me,1,2),status(me)) end
do local W=World{} local me=W.add("Me",{done={[2]=true}}) W.add("H",{quests={Q(1,nil,nil,{pre=true}),Q(2),Q(3)}}) W.run(15) ask(me,"dm") W.run(40)
  check("prerequisite skipped, completed ignored",me.find(3) and not me.find(1) and not me.env.ns.requester.Get().quests[2] and status(me):find"1 of 2",status(me)) end
do local W=World{} local me=W.add("Me",{}) local h=W.add("H",{quests={Q(1)}}) h.env.GotQuestsDB.autoJoin=false local k=W.add("K",{quests={Q(1)}}) k.env.GotQuestsDB.autoJoin=false
  W.run(15) ask(me,"dm") W.run(120) check("ignored invites end cleanly",status(me):find"^done",status(me)) end
do local W=World{} local me=W.add("Me",{}) local h=W.add("H",{quests={Q(1)}}) h.env.GotQuestsDB.help=false local i=W.add("I",{quests={Q(1)}}) i.instance=true local c=W.add("C",{quests={Q(1)}}) c.combat=true local g=W.add("G",{quests={Q(1)}}) g.ignore[me.guid]=true
  W.run(15) ask(me,"dm") W.run(30) check("opted-out/dungeon/combat/ignoring players untouched",not(h.inviter or i.inviter or c.inviter or g.inviter) and status(me):find"Nobody",status(me)) end
do local W=World{} local me=W.add("Me",{}) local f=W.add("Friend",{quests={Q(1)}}) local s=W.add("Stranger",{quests={Q(2)}}) W.run(15) f.party={f,me} me.party=f.party ask(me,"dm") W.run(30)
  check("party member shares, non-leader does not invite, friend stays",me.find(1) and not s.inviter and me.party and not f.left,status(me)) end
do local W=World{} local me=W.add("Me",{}) for i=1,7 do W.add("H"..i,{quests={Q(i)}}) end W.run(15) ask(me,"dm") W.run(90) check("never overfills group",status(me):find"4 of 7",status(me)) end
do local W=World{} local me=W.add("Me",{}) local h=W.add("H",{quests={Q(1),Q(2),Q(3),Q(4),Q(5)}}) W.run(15) ask(me,"dm") W.run(9) while not me.party do W.run(.5) end W.run(1) W.leave(h) W.run(20) check("helper quitting midway ends cleanly",status(me):find"^done",status(me)) end
do local W=World{} local me=W.add("Me",{max=2}) W.add("H",{quests={Q(1),Q(2),Q(3)}}) W.run(15) ask(me,"dm") W.run(40) check("full log stops",status(me):find"log is full",status(me)) end
do local W=World{} local me=W.add("Me",{}) W.add("H",{quests={Q(1,"Westfall","The Defias")}}) W.run(15) ask(me,"westfall") W.run(40) check("free-text zone works",me.find(1),status(me)) end
do local W=World{} local me=W.add("Me",{}) local big={} for i=1,40 do big[i]=Q(90000+i) end W.add("H",{quests=big}) W.run(15) ask(me,"dm") W.run(12) check("long offer fits",next(me.env.ns.requester.Get().quests)~=nil) ask(me,"cancel") W.run(5) check("cancel works",status(me)=="done: Request cancelled.",status(me)) end
for _,nr in ipairs{false,true} do local tag=nr and "[rewards from helper] " or "[rewards local] "
  local qs=function() return {Q(1,"Westfall","A",{l=10,xp=300,money=100}),Q(2,"Westfall","B",{l=14,xp=900,money=5000}),Q(3,"Westfall","C",{l=18,xp=1200,money=200}),Q(4,"Duskwood","D",{l=14,xp=2000,money=20000})} end
  local function go(cmd,set) local W=World{noreward=nr} local me=W.add("Me",{}) local h=W.add("H",{quests=qs()}) W.run(15) for k,v in pairs(set or {}) do me.env.GotQuestsDB[k]=v end ask(me,cmd) W.run(60) return me,h,W end
  local me=go("westfall 12-15") check(tag.."area + level",me.find(2) and not me.find(1) and not me.find(3) and not me.find(4),status(me))
  me=go("12-15") check(tag.."any area by level",me.find(2) and me.find(4) and not me.find(1) and not me.find(3),status(me))
  me=go("westfall",{useMinXP=true,minXP=900}) check(tag.."min XP",me.find(2) and me.find(3) and not me.find(1),status(me))
  me=go("westfall",{useMinXP=false,minXP=900}) check(tag.."unticked filter ignored",has(me,1,2,3),status(me))
  me=go("westfall",{useMinXP=true,minXP=900,useMinMoney=true,minMoney=1000}) check(tag.."min XP + gold",me.find(2) and not me.find(1) and not me.find(3),status(me))
  local h me,h=go("westfall",{useMinXP=true,minXP=9999}) check(tag.."nothing passes: nobody invited",not h.inviter and status(me):find"3 quests found, but none",status(me))
end
do local W=World{} local me=W.add("Me",{}) W.add("H",{quests={Q(1,"Duskwood","A",{xp=5,money=9}),Q(2,"Duskwood","B",{xp=9,money=5})}}) W.run(15)
  for _,s in ipairs{"progress","xp","money","level","name"} do me.env.GotQuestsDB.sort=s if s=="progress" then ask(me,"duskwood") else me.env.ns.Refresh() end W.run(8) end check("every sort runs",has(me,1,2))
  local p=me.env.ns.ParseMoney check("money parsing",p"1g 20s"==12000 and p"50s"==5000 and p"0.5"==5000 and p""==0 and p"2"==20000 and me.env.ns.FormatMoney(12050)=="1g 20s 50c") end
do local W=World{} local me=W.add("Me",{}) local big={} for i=1,25 do big[i]=Q(90000+i,"Westfall",nil,{xp=12345,money=123456}) end W.add("H",{quests=big}) W.run(15) ask(me,"westfall") W.run(6) local n=0 for _ in pairs(me.env.ns.requester.Get().quests) do n=n+1 end check("all 25 quests offered",n==25,n) end
-- quest list with the real QuestieDB data
do
  local W=World{data=true} local me=W.add("Me",{}) W.add("H",{quests={Q(5,"Duskwood","Jitters"),Q(6,"Elwynn Forest","x")}})
  local e=me.env e.C_Map.GetAreaInfo=function(id) return ({[10]="Duskwood",[40]="Westfall",[12]="Elwynn Forest",[1581]="The Deadmines"})[id] or ("Area "..id) end
  local hv={} e.HaveQuestRewardData=function(id) return hv[id] end e.GetQuestLogRewardMoney=function(id) return hv[id] and id*10 or 0 end
  e.C_QuestLog.RequestLoadQuestByID=function(id) after(.3,function() hv[id]=true W.fire(me,"QUEST_DATA_LOAD_RESULT",id,true) end) end
  W.run(15) ask(me,"list") W.run(5) local B=e.ns.browser
  check("list: loads",B.state=="ready",B.message)
  local function n(o) for k,v in pairs{text="",min=0,max=0,minXP=0,minMoney=0,mine=true,hideDone=true,shareable=false,sort="level",descending=false} do B[k]=v end B.area=nil for k,v in pairs(o or {}) do B[k]=v end return B.Query() end
  local all,mine=#n{mine=false},#n() print("     quests listed:",all,"for a dwarf paladin:",mine,"areas:",#B.areas) check("list: character filter",mine<all and mine>1500)
  local r=n{text="duskwood jitters"} check("list: text matches name+area",#r>0 and r[1].name:find"Jitters",#r)
  r=n{area="Duskwood",min=20,max=25} local ok=#r>0 for _,q in ipairs(r) do ok=ok and q.area=="Duskwood" and q.level>=20 and q.level<=25 end check("list: area + level",ok,#r)
  r=n{sort="xp",descending=true} ok=true for i=2,#r do ok=ok and B.XP(r[i-1])>=B.XP(r[i]) end check("list: XP sort",ok) print("     top XP:",r[1].name,r[1].level,B.XP(r[1]))
  r=n{minXP=5000} ok=#r>0 for _,q in ipairs(r) do ok=ok and B.XP(q)>=5000 end check("list: min XP",ok)
  for _,s in ipairs{"level","name","area","xp","money"} do n{sort=s} n{sort=s,descending=true} end check("list: all sorts run",true)
  n{area="Duskwood",sort="money",descending=true,minMoney=100} W.run(40) check("list: gold loads and filters",B.unknownMoney==0 and #B.Query()>0,B.unknownMoney)
  B.Refresh() n() ask(me,"list deadmines") W.run(1) check("list: /rq list <text>",#B.Query()>0)
  W.run(5) e.GotQuestsDB.useMinXP=true e.GotQuestsDB.minXP=99999 e.ns.Request({kind="Q",value="5"}) W.run(40) check("list: request one quest",me.find(5) and not me.find(6),status(me))
end
do local W=World{data=true} local me=W.add("Me",{}) local e=me.env local b for _,f in ipairs(me.frames) do if f.scripts.OnDragStart and f.scripts.OnClick then b=f end end
  check("minimap: button exists",b and b.shown) b.scripts.OnClick(b,"LeftButton") b.scripts.OnClick(b,"RightButton") W.run(2) check("minimap: right-click opens list",e.ns.browser.state=="ready")
  b.scripts.OnEnter(b) b.scripts.OnDragStart(b) b.scripts.OnUpdate(b) b.scripts.OnDragStop(b) check("minimap: drag moves it",math.abs(e.GotQuestsDB.minimapAngle-90)<.01 and not b.scripts.OnUpdate)
  ask(me,"minimap") check("minimap: hides",not b.shown and e.GotQuestsDB.minimapHidden) end
do local W=World{data=true} local me=W.add("Me",{}) W.run(15) ask(me,"") local e=me.env local f=e.GotQuestsFrame me.combat=true
  check("window: X closes it, even in combat",f.shown and (function() f.close.scripts.OnClick(f.close) return not f.shown end)())
  ask(me,"") check("window: opens again",f.shown) ask(me,"list") W.run(2) local b=e.GotQuestsBrowserFrame check("page: list replaces main menu",b.shown and not f.shown) b.back.scripts.OnClick(b.back) check("page: Back returns to main menu",f.shown and not b.shown)
  local tab=f.tabs.all tab.scripts.OnClick(tab) check("page: tab opens list",b.shown and not f.shown) check("page: same spot",b.pts.TOPLEFT and b.pts.TOPLEFT[3]==100 and b.pts.TOPLEFT[4]==500) b.close.scripts.OnClick(b.close) check("page: X closes everything",not b.shown and not f.shown)
  ask(me,"") check("page: opens on main menu",f.shown) ask(me,"list") ask(me,"") check("page: /gq closes list",not b.shown and not f.shown)
  ask(me,"list") b.rows[1].scripts.OnClick(b.rows[1]) e.ns.Request({kind="Q",value="5"}) check("page: requesting shows progress",f.shown and not b.shown) ask(me,"cancel")
  ask(me,"list") local d=b.area d.scripts.OnClick(d) local menu for _,k in ipairs(d.kids) do if k.rows then menu=k end end
  check("menu: opens with areas",menu.shown and #menu.rows>=2) menu.rows[2].scripts.OnClick(menu.rows[2]) check("menu: choosing filters list",e.ns.browser.area~=nil and not menu.shown and d.label.text==e.ns.browser.area,d.label.text)
end
local function click(b) b.scripts.OnClick(b) end
local function rows(f) local t={} for _,r in ipairs(f.quests.rows) do if r.shown then t[r.id]=r end end return t end
do -- dungeon view
  local W=World{data=true} local me=W.add("Me",{done={[2040]=true},quests={Q(65,"Westfall","The Defias Brotherhood")}}) me.level=22 me.env.C_Map.GetAreaInfo=function(i) return i==1581 and "The Deadmines" or i==40 and "Westfall" or "Zone "..i end
  W.add("H",{quests={Q(168,"The Deadmines","a"),Q(214,"The Deadmines","b"),Q(167,"The Deadmines","c")}})
  W.run(15) ask(me,"") W.run(3) local f=me.env.GotQuestsFrame click(f.list.rows[3]) local r=rows(f)
  local n=0 for id,x in pairs(r) do n=n+1 print("     ",id,x.title.text,(x.state.text:gsub("|c%x%x%x%x%x%x%x%x",""):gsub("|r","")),x.note.text,x.box.shown and "[ ]" or "") end print("     status:",f.status.text)
  check("view: dungeon shows quests before requesting",n>=4 and r[168]~=nil)
  check("view: completed marked",r[2040] and r[2040].state.text:find"Completed") check("view: chain marked with current step",r[166] and r[166].state.text:find"Chain started" and r[166].note.text:find"Now: The Defias",r[166] and r[166].note.text)
  check("view: tick only what can be requested",r[168].box.shown and not r[2040].box.shown and not r[166].box.shown)
  click(r[168]) check("tick: count on button",f.some.label.text=="Request selected (1)",f.some.label.text) click(f.some) W.run(40)
  check("tick: only that quest arrives",me.find(168) and not me.find(214) and not me.find(167),status(me))
  W.run(15) click(f.button) W.run(60) check("request all: gets the rest, skips blocked chain",me.find(167) and not me.find(214),status(me)) r=rows(f) check("view: received marked",r[167].state.text:find"Received")
end
do -- empty and unknown
  local W=World{data=true,horde=true} local me=W.add("Me",{}) W.run(15) ask(me,"") W.run(3) local f=me.env.GotQuestsFrame click(f.list.rows[3]) check("empty: says other faction",f.status.text=="All 6 quests here are for the Alliance.",f.status.text)
  local B=me.env.ns.browser local bad={} for _,d in ipairs(me.env.ns.dungeons) do local n=0 for _,r in ipairs(B.ForTarget({kind="D",value=d.key})) do if r.share then n=n+1 end end if n==0 then bad[#bad+1]=d.key end end check("horde: only Alliance dungeons are empty",table.concat(bad," ")=="DM STK",table.concat(bad," "))
  local W=World{data=true} local me=W.add("Me",{}) local h=W.add("H",{quests={Q(96395,"The Hall of Thanes","An Ancient Grudge")}}) W.run(15) ask(me,"") W.run(3) local f=me.env.GotQuestsFrame click(f.list.rows[2]) local r=rows(f)
  for id,x in pairs(r) do print("     ",id,x.title.text,x.state.text,x.note.text) end check("unknown: Hall of Thanes lists its quests",r[96395] and r[96395].state.text:find"Can try" and r[96395].box.shown,f.status.text)
  B=me.env.ns.browser bad={} for _,d in ipairs(me.env.ns.dungeons) do local n=0 for _,r in ipairs(B.ForTarget({kind="D",value=d.key})) do if r.share then n=n+1 end end if n==0 then bad[#bad+1]=d.key end end check("alliance: only Horde dungeons are empty",table.concat(bad," ")=="RFC SFK",table.concat(bad," "))
  click(r[96395]) click(f.some) W.run(40) check("unknown: can be requested and is remembered",me.find(96395) and me.env.GotQuestsDB.canShare[96395]==true,status(me)) end
do -- tooltip
  local W=World{data=true,slow=true} local me=W.add("Me",{}) W.run(15) ask(me,"") W.run(3) local f=me.env.GotQuestsFrame click(f.list.rows[3]) local r=rows(f) local G=me.env.GameTooltip me.env.GetQuestLogRewardMoney=function() return 1500 end
  local function text() return table.concat(G.lines,"\n") end me.rw={}
  r[166].scripts.OnEnter(r[166]) check("tooltip: description at once",text():find("Kill Edwin VanCleef",1,true) and text():find"Rewards",text()) W.run(3) print("      "..text():gsub("\n","\n      "))
  check("tooltip: rewards fill in",text():find"2600 XP" and text():find"Fixed Cape x3" and text():find"Choose one of" and text():find"Choice 2" and text():find"SilverIcon" and not text():find"Loading",text())
  r[166].scripts.OnLeave(r[166]) W.run(3) check("tooltip: closes and stays closed",not G.shown)
  me.quests[1]=Q(168,"The Deadmines","Collecting Memories",{o="Log summary."}) r[168].scripts.OnEnter(r[168]) check("tooltip: quest in log uses its own text",text():find"Log summary")
  local W=World{data=true,locale="deDE"} local me=W.add("Me",{}) W.run(15) ask(me,"") W.run(3) local f=me.env.GotQuestsFrame click(f.list.rows[3]) local r=rows(f) r[166].scripts.OnEnter(r[166]) local t=table.concat(me.env.GameTooltip.lines,"\n") check("tooltip: other languages use the game's text",t:find"Live description" and not t:find"You are on",t) end
do -- ask nearby
  local function L(id,n) return "|cffffff00|Hquest:"..id..":0|h["..n.."]|h|r" end
  local function okmsg(m) local o,c=0,0 for _ in m:gmatch("|Hquest:%d+:0|h%[[^%]|]+%]|h|r") do c=c+1 end for _ in m:gmatch("|H") do o=o+1 end return #m<=255 and o==c and c>0 end
  local W=World{data=true} local me=W.add("Me",{}) W.run(15) ask(me,"") W.run(3) local f=me.env.GotQuestsFrame check("nearby: off until something is picked",f.nearby.enabled==false) click(f.list.rows[3])
  f.nearby.scripts.OnClick(f.nearby,"LeftButton") print("      "..me.said[1]) check("nearby: links the dungeon's quests",me.said[2]=="SAY" and okmsg(me.said[1]) and me.said[1]:find("for The Deadmines with me please?",1,true),me.said[1])
  local r=rows(f) click(r[168]) click(r[2040]) f.nearby.scripts.OnEnter(f.nearby) f.nearby.scripts.OnClick(f.nearby,"RightButton") check("nearby: links ticked quests, right-click yells",me.said[2]=="YELL" and me.said[1]=="Can anyone nearby share "..L(168,"Collecting Memories").." and "..L(2040,"Underground Assault").." with me please?",me.said[1])
  me.said=nil f.nearby.scripts.OnClick(f.nearby,"RightButton") check("nearby: no spamming",me.said==nil)
  local worst=true local B=me.env.ns.browser local ids={} for _,x in ipairs(B.ForTarget({kind="Z",value="Westfall"},true)) do ids[#ids+1]=x.id if #ids>20 then table.remove(ids,1) end end
  for n=1,20 do local v={} for k=1,n do v[k]=ids[k] end if #v>0 and not okmsg(me.env.ns.ChatMessage{kind="L",value=table.concat(v,","),forName="Western Plaguelands"}) then worst=false end end check("nearby: any number of links fits, none cut",worst)
  local allok=true for id=1,99999 do local x=B.Record(id) if x and not okmsg(me.env.ns.ChatMessage{kind="Q",value=tostring(id)}) then allok=false print("BAD",id,x.name) end end check("nearby: every quest in the list makes a valid link",allok)
  W.run(40) ask(me,"list underground assault") W.run(1) local b=me.env.GotQuestsBrowserFrame click(b.rows[1]) b.nearby.scripts.OnClick(b.nearby,"LeftButton") check("nearby: works from the quest list",me.said and me.said[1]=="Can anyone nearby share "..L(2040,"Underground Assault").." with me please?",me.said and me.said[1]) end
do -- version
  local W=World{} local me=W.add("Me",{}) local toc for l in io.lines(DIR.."/GotQuests.toc") do toc=toc or l:match("^## Version: (%S+)") end
  check("version: Core.lua matches the .toc",me.env.ns.RELEASE==toc,tostring(toc)) W.run(3) ask(me,"bug") check("version: shown in the footer",me.env.GotQuestsFeedbackFrame.footer.text:find("v"..toc,1,true),me.env.GotQuestsFeedbackFrame.footer.text) check("version: in the bug report",me.env.ns.BugReport():find(toc,1,true))
end
do -- map page
  local function draw(m,f,pts) local cv=f.canvas local function to(p) m.env.GetCursorPosition=function() return 100+p[1]/100*576,500-p[2]/100*384 end end
    to(pts[1]) m.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") for i=1,#pts do local a,b=pts[i],pts[i%#pts+1] for k=1,30 do to{a[1]+(b[1]-a[1])*k/30,a[2]+(b[2]-a[2])*k/30} cv.scripts.OnUpdate(cv) end end m.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") end
  local W=World{data=true} local me=W.add("Me",{map=1436}) local h=W.add("H",{map=1,quests={{id=12,h="Westfall",t="The People's Militia",l=12,xp=910,money=0},{id=9,h="Westfall",t="The Killing Fields",l=15,xp=1050,money=0},{id=64,h="Westfall",t="The Forgotten Heirloom",l=12,xp=1,money=0}}})
  W.run(16) ask(me,"") W.run(3) local ui=me.env.GotQuestsFrame click(ui.tabs.map) local f=me.env.GotQuestsMapFrame check("map: opens on my zone in place of the menu",f and f.shown and not ui.shown and f.area.label.text=="Westfall",f and f.area.label.text)
  local before=f.count.text check("map: lists the zone",f.count.text:find"^On this map: %d%d",f.count.text) check("map: can't request without a loop",f.ask.enabled==false) check("map: has dots",#f.dots.pool>20,#f.dots.pool)
  draw(me,f,{{53,28},{60,28},{60,35},{53,35}}) check("map: loop lists fewer",f.count.text:find"^In your loop" and f.ask.enabled,f.count.text.." / "..f.ask.label.text) local L=me.env.ns.InLoop
  local v click(f.pick) v=me.env.GotQuestsFrame check("map: pick from list",ui.shown and not f.shown and ui.heading.text=="Westfall (your loop)",ui.heading.text) local r=rows(ui) check("map: right quests",r[9] and not r[12]) me.env.ns.ShowMap() check("map: loop is kept",f.shown and f.count.text:find"^In your loop")
  click(f.ask) W.run(40) check("map: request gets the loop's quests",me.find(9) and not me.find(12) and h.left,status(me)) check("map: receiving side knows the place",table.concat(h.prints,"/"):find"Westfall",table.concat(h.prints,"/"))
  me.env.ns.ShowMap() f.mode.scripts.OnClick(f.mode) local big={} for i=0,59 do local a=i/60*6.283 big[#big+1]={50+45*math.cos(a)*(i%2==0 and 1 or .9),50+45*math.sin(a)*(i%2==0 and 1 or .9)} end draw(me,f,big) click(f.pick) W.run(12) click(ui.button) W.run(40) check("map: wild scribble still fits a message",me.find(12),status(me))
  me.env.ns.ShowMap() draw(me,f,{{50,50},{50.2,50.2}}) check("map: a click clears the loop",f.count.text:find"^On this map",f.count.text)
  me.over=f.canvas me.env.GetCursorPosition=function() return 100+.559*576,500-.312*384 end f.canvas.scripts.OnUpdate(f.canvas) check("map: hovering a dot names its quests",table.concat(me.env.GameTooltip.lines,"/"):find"start here",table.concat(me.env.GameTooltip.lines,"/"))
  ask(me,"") check("map: toggle closes the page",not f.shown and not ui.shown) ask(me,"list wolf") me.env.ns.ShowMap() check("map: only one page at a time",f.shown and not me.env.GotQuestsBrowserFrame.shown) click(f.back) check("map: back",ui.shown and not f.shown)
  local W=World{data=true,horde=true} local me=W.add("Me",{map=1413}) W.run(15) me.env.ns.ShowMap() W.run(3) local f=me.env.GotQuestsMapFrame check("map: Horde zone works",f.count.text:find"On this map: %d%d",f.count.text) for _,a in ipairs(me.env.ns.map.areas) do me.env.ns.map.Set(a[1]) end check("map: every map opens",#me.env.ns.map.areas==51,#me.env.ns.map.areas)
end
do -- following a route
  local function mk(id,t,l) return {id=id,h="Westfall",t=t,l=l or 15,xp=900,money=0} end
  local W=World{data=true} local me=W.add("Me",{map=1436}) W.run(16) local ns=me.env.ns local RT,F=ns.route,ns.follow me.env.ns.ShowMap() W.run(3) local f=me.env.GotQuestsMapFrame click(f.route) check("follow: needs a route",not f.follow.enabled)
  -- from the fields (39.7,77) up to Sentinel Hill (56.7,47.4): Red Silk Bandanas is done first, then handed in
  RT.Add(1436,397,770) RT.Add(1436,567,474) RT.width=100 ns.map.Refresh() click(f.follow) check("follow: nothing to do yet",not F.Active() and me.prints[#me.prints]:find"Request some first",me.prints[#me.prints])
  local q=mk(214,"Red Silk Bandanas",17) q.left="Red Silk Bandana: 3/10" me.quests={q} me.at={.397,.90} me.facing=0 click(f.follow) local w=me.env.GotQuestsFollowFrame check("follow: opens",w and w.shown and f.follow.label.text=="Stop")
  local function list() local t={} for _,r in ipairs(w.list.rows) do if r.shown then t[#t+1]=r.text.text end end return table.concat(t,"/") end check("follow: in order",list():find"^Do: Red Silk Bandanas.*Hand in: Red Silk Bandanas$",list()) check("follow: says what's left",w.what.text=="Go do" and w.detail.text=="Red Silk Bandana: 3/10",w.detail.text)
  w.scripts.OnUpdate(w,1) local d=tonumber(w.distance.text:match"%d+") check("follow: distance",d and d>250 and d<360,w.distance.text) check("follow: arrow straight ahead",w.arrow.shown and math.abs(w.arrow.rot)<.1,w.arrow.rot) me.facing=math.pi/2 w.scripts.OnUpdate(w,1) check("follow: facing west, north is to the right",math.abs(w.arrow.rot+math.pi/2)<.1,w.arrow.rot)
  me.at={.45,.785} me.facing=0 w.scripts.OnUpdate(w,1) check("follow: west is to the left",w.arrow.rot>.3 and w.arrow.rot<2.8,w.arrow.rot) me.at={.397,.786} w.scripts.OnUpdate(w,1) check("follow: you're here",w.distance.text=="You're here" and not w.arrow.shown,w.distance.text) me.facing=nil me.at={.6,.6} w.scripts.OnUpdate(w,1) check("follow: no arrow without a direction",not w.arrow.shown and w.distance.text:find"yards") me.at=nil w.scripts.OnUpdate(w,1) check("follow: no position",w.distance.text=="")
  q.complete=true W.fire(me,"QUEST_LOG_UPDATE") W.run(1) check("follow: moves on to the hand-in",list()=="Hand in: Red Silk Bandanas" and w.what.text=="Hand in",list())
  me.quests[2]=mk(9,"The Killing Fields") RT.Clear() W.fire(me,"QUEST_ACCEPTED",9) W.run(1) check("follow: planning another route doesn't disturb it",list()=="Hand in: Red Silk Bandanas",list()) click(w.list.rows[1]) check("follow: tick off by hand",w.what.text=="All ticked off") click(w.list.rows[1]) check("follow: untick",w.what.text=="Hand in")
  me.quests={} W.fire(me,"QUEST_REMOVED",214) W.run(1) check("follow: ends when all is done",not w.shown and not F.Active() and me.prints[#me.prints]:find"route is done",me.prints[#me.prints])
  local hs=W.add("H",{map=1,quests={mk(9,"The Killing Fields")}}) W.run(15) RT.Add(1436,450,300) RT.Add(1436,560,312) ns.ShowMap() ns.map.Refresh() click(f.ask) W.run(45) check("follow: starts after a route request",me.find(9) and F.Active() and w.shown,status(me)) click(w.close) check("follow: close stops it",not F.Active() and not w.shown) check("follow: Escape leaves it alone",(function() for _,n in ipairs(me.env.UISpecialFrames) do if n=="GotQuestsFollowFrame" then return false end end return true end)())
end
do -- keep looking
  local W=World{data=true} local me=W.add("Me",{map=1}) W.run(16) ask(me,"dm") W.run(30) local ui=me.env.GotQuestsFrame local n=me.env.ns.watch
  check("keep: finish suggests it",status(me):find"Keep looking",status(me)) check("online: nobody",ui.online.text=="No other players online yet",ui.online.text) check("keep: button on",ui.keep.enabled) local r=rows(ui) click(r[2040]) click(r[168]) click(ui.keep) check("keep: adds the ticked ones",#n.List()==2 and n.Has(2040) and n.Has(168),#n.List()) check("keep: row says so",r[2040].state.text:find"Looking") check("keep: nothing new to add",not ui.keep.enabled) check("keep: summary",ui.looking.label.text=="Looking for 2 quests",ui.looking.label.text)
  local h=W.add("Bran",{map=2,quests={Q(2040),Q(999)}}) h.env.GotQuestsDB.sameZone=false W.run(120) check("keep: quiet until it's time",not (me.env.GotQuestsFoundFrame and me.env.GotQuestsFoundFrame.shown)) check("online: counts others",ui.online.text=="1 other player online",ui.online.text)
  W.run(300) local p=me.env.GotQuestsFoundFrame check("keep: tells me",p and p.shown and p.text.text:find("Bran is online with a quest",1,true),p and p.text.text) check("keep: with a sound",me.sounds==1) check("keep: nobody joined by itself",not me.party and not h.inviter)
  click(p.now) W.run(40) check("keep: Request now gets it",me.find(2040) and h.left,status(me)) check("keep: found one drops off the list",#n.List()==1 and not n.Has(2040))
  W.run(700) check("keep: no more popups",me.sounds==1) h.quests[#h.quests+1]=Q(168) W.run(700) check("keep: finds the other later",p.shown and me.sounds==2) click(p.later) W.run(400) check("keep: Later is quiet for a while",not p.shown and me.sounds==2) W.run(900) check("keep: then reminds",p.shown and me.sounds==3) click(p.stop) W.run(900) check("keep: stop",#n.List()==0 and me.sounds==3 and ui.looking.label.text=="Not looking for any quests",ui.looking.label.text)
  -- waits for combat, and never asks from a dungeon
  n.Add{168} me.combat=true W.run(400) check("keep: not in combat",me.sounds==3) me.combat=false W.run(340) check("keep: after combat",me.sounds==4) click(p.later) me.instance=true W.run(1500) check("keep: silent in dungeons",me.sounds==4)
  local W=World{} local me=W.add("Me",{}) W.run(15) local ids={} for i=1,30 do ids[i]=1000+i end me.env.ns.watch.Add(ids) check("keep: at most 20",#me.env.ns.watch.List()==20) local other=W.add("Shy",{quests={Q(1001)}}) other.env.GotQuestsDB.help=false W.run(700) check("keep: people who don't help stay private",not me.sounds)
end
do -- inside a dungeon
  local W=World{} local me=W.add("Me",{}) local f=W.add("Friend",{quests={Q(1),Q(2)}}) local s=W.add("Stranger",{quests={Q(3)}}) W.run(15) me.party={f,me} f.party=me.party me.instance=true f.instance=true ask(me,"dm") check("dungeon: asks the party",status(me):find"Asking your party",status(me)) W.run(30) check("dungeon: party shares",has(me,1,2),status(me)) check("dungeon: strangers left alone",not me.find(3) and not s.inviter) check("dungeon: nobody leaves",#me.party==2)
  local W=World{} local me=W.add("Me",{}) local f=W.add("Friend",{quests={Q(1),Q(2),Q(3),Q(4)}}) W.run(15) me.party={f,me} f.party=me.party me.instance=true f.instance=true ask(me,"dm") W.run(8) me.boss=true f.boss=true W.run(1) check("dungeon: pauses for a boss",status(me):find"Paused",status(me)) W.run(200) check("dungeon: still waiting after a long fight",status(me):find"Paused",status(me)) me.boss=nil f.boss=nil W.run(60) check("dungeon: carries on afterwards",has(me,1,2,3,4),status(me))
  local W=World{} local me=W.add("Me",{}) W.run(15) me.instance=true ask(me,"dm") check("dungeon: alone",me.env.ns.requester.Get()==nil and me.prints[#me.prints]:find"own party",me.prints[#me.prints]) me.party={me,W.add("X",{})} ask(me,"dm") W.run(15) check("dungeon: nobody has any",status(me):find"Nobody in your party",status(me)) me.boss=true W.run(12) ask(me,"wc") check("dungeon: not during a boss",me.prints[#me.prints]:find"boss fights",me.prints[#me.prints])
end
do -- names and landmarks
  local W=World{data=true} local me=W.add("Me",{map=1436}) me.env.C_Map.GetAreaInfo=function(id) return id>=9000 and "Place "..id or id==40 and "Westfall" or nil end W.run(16) me.env.ns.ShowMap() W.run(3) local f=me.env.GotQuestsMapFrame local cv=f.canvas
  local function names() local t,n={},0 for _,l in ipairs(f.names.names) do if l.shown then t[l.text]=l n=n+1 end end return t,n end local function icons() local t={} for _,i in ipairs(f.names.icons) do if i.shown then local k=i.tex:match("([^\\]+)$") t[k]=(t[k] or 0)+1 end end return t end
  local t,n=names() check("labels: town, dungeon and places",t["Sentinel Hill"] and t["The Deadmines"] and n>8,n) check("labels: not the zone itself",not t.Westfall) local ic=icons() check("labels: my faction's landmarks",ic.Inn==1 and ic.Flight==1 and ic.Dungeon==1,tostring(ic.Inn).." "..tostring(ic.Flight).." "..tostring(ic.Dungeon))
  local ok=true for a,x in pairs(t) do for b,y in pairs(t) do if a<b then local p,q=x.pts.CENTER,y.pts.CENTER if math.abs(p[4]-q[4])<11.9 and math.abs(p[3]-q[3])<(x:GetStringWidth()+y:GetStringWidth())/2 then ok=false end end end end check("labels: none overlap",ok)
  me.over=cv me.env.GetCursorPosition=function() return 100+.425*576,500-.717*384 end cv.scripts.OnUpdate(cv,.02) check("labels: hovering a landmark",table.concat(me.env.GameTooltip.lines,"/"):find("The Deadmines/Dungeon entrance/Levels 14-24/ /Quests start here/",1,true),table.concat(me.env.GameTooltip.lines,"/")) check("labels: place under the cursor",f.where.text:find"^Place",f.where.text) me.over=nil
  for i=1,6 do f.canvas.scripts.OnMouseWheel(cv,1) end W.run(1) local _,m=names() check("labels: more fit when zoomed in",m>n,n.." "..m) click(f.labels) local _,z=names() check("labels: can be turned off",z==0 and not icons().Inn and me.env.ns.db.mapLabels==false) click(f.labels)
  click(f.route) click(f.travel) W.run(1) t=names() check("labels: zones on the continent",t.Westfall and t["Zone 1429"]) check("labels: no inns there",not icons().Inn and icons().Dungeon)
  local W=World{data=true,horde=true} local me=W.add("Me",{map=1436}) W.run(16) me.env.ns.ShowMap() W.run(3) local h={} for _,i in ipairs(me.env.GotQuestsMapFrame.names.icons) do if i.shown then h[#h+1]=i.tex:match("([^\\]+)$") end end check("labels: Horde doesn't see Alliance inns",table.concat(h,",")=="Dungeon",table.concat(h,","))
end
do -- zooming
  local W=World{data=true} local me=W.add("Me",{map=1436}) W.run(16) me.env.ns.ShowMap() W.run(3) local f=me.env.GotQuestsMapFrame local cv,RT=f.canvas,me.env.ns.route
  local function at(x,y) me.env.GetCursorPosition=function() return 100+x,500-y end end local function off() local p=f.board.pts.TOPLEFT return -p[3],p[4] end
  local function wheel(d,n) for i=1,n do cv.scripts.OnMouseWheel(cv,d) end end
  local function tap() me.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") cv.scripts.OnUpdate(cv,.02) me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") end
  local function pos() local p=RT.points[#RT.points] local x,y=RT.ToMap(1436,p) return x,y end local near=function(a,b,e) return math.abs(a-b)<(e or .01) end
  check("zoom: starts fitted",f.board.w==576 and not f.zoomOut.enabled and not f.fit.enabled) wheel(-1,3) check("zoom: can't go smaller",f.board.w==576)
  click(f.route) at(400,100) tap() local x0,y0=pos() wheel(1,4) check("zoom: wheel makes it bigger",f.board.w>1300 and f.zoomOut.enabled,f.board.w) tap() local x1,y1=pos() check("zoom: the spot under the cursor stays put",near(x0,x1) and near(y0,y1),x0.." "..x1)
  local m=f.marks[1].pts.CENTER local ox,oy=off() check("zoom: marks sit where they were clicked",near(m[3]-ox,400,.1) and near(-m[4]-oy,100,.1),(m[3]-ox).." "..(-m[4]-oy))
  -- right-drag moves the map without drawing
  local n=#RT.points me.rmouse=true cv.scripts.OnMouseDown(cv,"RightButton") at(340,140) cv.scripts.OnUpdate(cv,.02) local ax,ay=off() me.rmouse=false cv.scripts.OnMouseUp(cv,"RightButton") check("zoom: right-drag moves",near(ax,ox+60) and near(ay,math.max(0,oy-40)) and #RT.points==n,ax-ox) at(100,100) cv.scripts.OnUpdate(cv,.02) check("zoom: and stops on release",near(select(1,off()),ax))
  me.rmouse=true cv.scripts.OnMouseDown(cv,"RightButton") at(5000,5000) cv.scripts.OnUpdate(cv,.02) me.rmouse=false cv.scripts.OnUpdate(cv,.02) check("zoom: can't leave the map",select(1,off())==0 and select(2,off())==0)
  wheel(1,20) check("zoom: has a limit",f.board.w==576*6 and not f.zoomIn.enabled,f.board.w) W.run(1) click(f.loop)
  -- a small loop drawn while zoomed in
  at(100,100) me.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") for i=0,40 do at(200+90*math.cos(i/40*6.28),200+90*math.sin(i/40*6.28)) cv.scripts.OnUpdate(cv,.02) end me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") check("zoom: small loops work zoomed in",f.count.text:find"^In your loop",f.count.text)
  local bx=off() at(300,200) me.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") at(-50,200) for i=1,20 do cv.scripts.OnUpdate(cv,.05) end local cx=off() me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") check("zoom: drawing past the edge moves along",near(bx-cx,300,1),bx-cx)
  click(f.fit) check("zoom: fit",f.board.w==576 and select(1,off())==0) click(f.zoomIn) check("zoom: buttons",f.board.w==864) me.env.ns.map.Set(1429) check("zoom: another map starts fitted",f.board.w==576) W.run(1)
end
do -- continents
  local W=World{data=true} local me=W.add("Me",{map=1436}) W.run(16) me.env.ns.ShowMap() W.run(3) local f=me.env.GotQuestsMapFrame local cv,RT=f.canvas,me.env.ns.route
  local function at(x,y) me.env.GetCursorPosition=function() return 100+x,500-y end end local function tap(x,y) at(x,y) me.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") cv.scripts.OnUpdate(cv,.02) me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") end
  local function off() local p=f.board.pts.TOPLEFT return -p[3],p[4] end
  check("continent: not offered for loops",not f.travel.shown) click(f.route) check("continent: offered for routes",f.travel.shown and f.travel.label.text=="Continent") click(f.travel) check("continent: opens",f.area.label.text=="Eastern Kingdoms",f.area.label.text)
  -- Westfall spans 400-500 across and 400-500 down on this pretend continent
  local x,y=off() local z=f.board.w/576 check("continent: zoomed in on my zone",z>3 and math.abs((x+288)/f.board.w-.45)<.01 and math.abs((y+192)/f.board.h-.45)<.01,z)
  W.run(1) local mid=function(u,v) local ox,oy=off() return u*f.board.w-ox,v*f.board.h-oy end tap(mid(.45,.43)) local bx,by=mid(.55,.43) check("continent: next zone is in view",bx<576,bx) tap(bx,by) W.run(1)
  local zones={} for _,q in ipairs((RT.Find())) do for m in pairs((me.env.ns.map.Places(q.id))) do zones[m]=true end end check("continent: finds quests in both zones",zones[1436] and zones[1429] and f.ask.enabled,f.status.text) check("continent: dots from both zones",#f.dots.pool>10,#f.dots.pool)
  local p=RT.points[1] local wx=RT.ToMap(1436,p) check("continent: click lands in the right place",math.abs(wx-500)<1,wx) at(300,300) cv.scripts.OnUpdate(cv,.02) check("continent: names the zone",f.where.text=="" or f.where.text=="Westfall") me.over=cv cv.scripts.OnUpdate(cv,.02) check("continent: names the zone under the cursor",f.where.text=="Westfall",f.where.text) me.over=nil
  me.at={.45,.45} click(f.me) check("continent: start from me stays here",f.area.label.text=="Eastern Kingdoms" and #RT.points==1) for i=1,30 do cv.scripts.OnMouseWheel(cv,1) end check("continent: zooms further",f.board.w==576*12) W.run(1)
  click(f.travel) check("continent: back to zone",f.area.label.text=="Westfall" and f.board.w==576,f.area.label.text) click(f.travel) click(f.loop) check("continent: loops go back to a zone",f.area.label.text=="Westfall" and not f.travel.shown) f.area.scripts.OnClick(f.area) check("continent: list",#me.env.ns.map.areasAndContinents==53,#me.env.ns.map.areasAndContinents)
end
do -- routes
  local W=World{data=true} local me=W.add("Me",{map=1436}) local h=W.add("H",{map=1,quests={{id=9,h="Westfall",t="The Killing Fields",l=15,xp=1050,money=0},{id=12,h="Westfall",t="The People's Militia",l=12,xp=910,money=0}}})
  W.run(16) me.env.ns.ShowMap() W.run(3) local f=me.env.GotQuestsMapFrame local RT=me.env.ns.route local cv=f.canvas
  local function at(x,y) me.env.GetCursorPosition=function() return 100+x/100*576,500-y/100*384 end end
  local function tap(x,y) at(x,y) me.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") cv.scripts.OnUpdate(cv) me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") end
  local function pick(d,n) d.scripts.OnClick(d) local menu=d.kids[#d.kids] local row for _,fr in ipairs(me.frames) do if fr.label and fr.label.text==n and fr.parent and fr.shown then row=fr end end assert(row,"no menu row "..n) click(row) end
  local function ids() local t={} for _,r in ipairs(f.list.rows) do if r.shown then t[r.id]=r end end return t end
  click(f.route) check("route: asks for a start",f.status.text:find"where you start" and f.options.shown and not f.ask.enabled,f.status.text) tap(45,30) check("route: then a destination",f.status.text:find"where you're going",f.status.text) check("route: A is marked",f.marks[1].shown and not f.marks[2].shown)
  tap(56,31) check("route: ranks by XP",f.status.text:find"^Best %d+: .+ XP" and f.ask.enabled,f.status.text.." / "..f.ask.label.text) check("route: B is marked",f.marks[2].shown)
  local t=ids() check("route: finds one done and handed in on the way",t[9]~=nil) local prev=1e9 local ok=true for _,r in ipairs(f.list.rows) do if r.shown then local x=tonumber((r.level.text:gsub("[^%d]",""))) if x>prev then ok=false end prev=x end end check("route: best first",ok)
  check("route: dungeon quests left out",not t[166])
  -- the other way round, the hand-in comes before the fields
  me.quests[1]={id=214,h="Westfall",t="Red Silk Bandanas",l=18,xp=1,money=0} RT.Clear() RT.width=100 RT.Add(1436,567,474) RT.Add(1436,397,770) me.env.ns.map.Refresh() local back=ids()[214] RT.Clear() RT.Add(1436,397,770) RT.Add(1436,567,474) me.env.ns.map.Refresh() local there=ids()[214] me.quests={} check("route: direction matters",there and not back,tostring(there~=nil).." "..tostring(back~=nil))
  RT.Clear() RT.Add(1436,559,312) RT.Add(1436,300,150) click(f.handIn) f.handIn.checked=false f.handIn.scripts.OnClick(f.handIn) me.env.ns.map.Refresh() check("route: hand-in can be ignored",ids()[9]~=nil) RT.handIn=true RT.width=200
  RT.Clear() for i=0,29 do RT.Add(1436,100+i*28,300+(i%2)*200) end for i=0,29 do RT.Add(1429,100+i*28,300+(i%2)*200) end RT.width=800 local t0=os.clock() for i=1,5 do me.env.ns.map.Refresh() end print(("      long route: %.0f ms"):format((os.clock()-t0)*200)) RT.width=200 me.env.ns.map.Refresh()
  click(f.clear) check("route: clear",#RT.points==0) tap(45,30) f.area.scripts.OnClick(f.area) me.env.ns.map.Set(1429) check("route: kept when switching maps",#RT.points==1) tap(40,60) check("route: crosses zones",#RT.points==2 and RT.points[2].x~=RT.points[1].x and f.ask.enabled,f.status.text) click(f.undo) check("route: undo",#RT.points==1)
  me.env.ns.map.Set(1413) tap(50,50) check("route: crossing the sea finds nothing",not f.ask.enabled and f.status.text:find"sea",f.status.text) me.env.ns.map.Set(1455) tap(50,50) check("route: unplaceable map is refused",#RT.points==2 and me.prints[#me.prints]:find"can't be part",me.prints[#me.prints])
  me.at={.45,.30} click(f.me) check("route: start from me",#RT.points==1 and f.area.label.text=="Westfall") tap(56,31)
  -- a drag adds a line
  local n=#RT.points at(56,31) me.mouse=true cv.scripts.OnMouseDown(cv,"LeftButton") for i=1,30 do at(56+i*.2,31+i*.7) cv.scripts.OnUpdate(cv) end me.mouse=false cv.scripts.OnMouseUp(cv,"LeftButton") check("route: a drag adds its line",#RT.points>=n+2 and #RT.points<n+31,#RT.points-n) click(f.undo) check("route: undo takes the whole line",#RT.points==n)
  me.ilvl={[1]=20,[2]=30,[3]=5} me.worn={} check("gear: empty slot",RT.Upgrade(2041,24)==24) me.worn={[5]=1} check("gear: compared with what I wear",RT.Upgrade(2041,24)==4) check("gear: no gain",RT.Upgrade(2041,20)==nil) check("gear: class can't use it",RT.Upgrade(2042,24)==nil) check("gear: mail yes, plate not before 40",RT.Upgrade(6087,24)==24 and RT.Upgrade(1561,99)==nil) me.level=40 check("gear: plate at 40",RT.Upgrade(1561,99)==79) me.level=20 me.worn={[16]=2} check("gear: shield against a two-hander",RT.Upgrade(3,25)==nil and RT.Upgrade(3,35)==5)
  RT.focus="gear" me.worn={} me.env.ns.map.Refresh() check("route: gear focus",f.status.text:find"upgrade",f.status.text) for _,r in pairs(ids()) do assert(r.level.text:find"^%+%d+ ilvl",r.level.text) end RT.focus="money" me.env.ns.map.Refresh() W.run(10) check("route: gold focus",f.status.text~="",f.status.text)
  RT.focus="xp" me.env.ns.map.Refresh() click(f.ask) local ui=me.env.GotQuestsFrame check("route: request starts",ui.shown and ui.heading.text=="Your route" and status(me):find"^searching",ui.heading.text) W.run(45) check("route: quests arrive",me.find(9),status(me)) check("route: at most 20",select(2,me.env.ns.requester.Get().target.value:gsub("%d+",""))<=20 and #me.env.ns.requester.Get().target.value<=150)
  me.env.ns.ShowMap() click(f.pick) local any=0 for _ in pairs(rows(ui)) do any=any+1 end check("route: pick from list",ui.shown and any>0,any) me.env.ns.ShowMap() click(f.loop) check("route: back to loops",not f.options.shown and f.count.text:find"On this map",f.count.text)
end
do -- distance and getting unstuck
  local W=World{} local me=W.add("Me",{}) W.add("Z",{map=2,quests={Q(1)}}) W.run(20) ask(me,"dm") W.run(40) check("distance: other zones help by default",me.find(1),status(me))
  local W=World{evict=300,anylayer=true} local me=W.add("Me",{}) local h=W.add("H",{layer=2,quests={Q(1),Q(2),Q(3),Q(4)}}) W.run(15) ask(me,"dm") W.run(40) check("distance: another layer doesn't matter if sharing works",has(me,1,2) and h.left,status(me)) check("distance: no needless layer prompt",h.env.GotQuestsLayerFrame==nil)
  local W=World{} local me=W.add("Me",{}) local h=W.add("H",{far=9999,quests={Q(1)}}) W.run(15) ask(me,"dm") W.run(40) local f=me.env.GotQuestsFrame check("stuck: still trying",status(me):find"^sharing",status(me))
  W.run(50) check("stuck: gives up in about a minute",status(me):find"^done",status(me)) check("stuck: buttons back",f.button.enabled and f.button.label.text=="Request all",f.button.label.text) check("stuck: helper let go",h.left)
  local q=me.env.ns.requester.Get().quests[1] check("stuck: says why",q.note=="Too far away",q.note) local r=rows(f) click(r[1]) check("stuck: failed quest can be ticked again",f.some.enabled and f.some.label.text=="Request selected (1)",f.some.label.text)
  h.far=nil W.run(30) click(f.some) W.run(30) check("stuck: asking again works",me.find(1),status(me))
  local W=World{} local me=W.add("Me",{}) W.run(15) ask(me,"dm") W.run(2) local f=me.env.GotQuestsFrame click(f.some) check("wait: countdown after cancel",f.button.enabled==false and f.button.label.text:find"^Ready in %d+s",f.button.label.text) W.run(10) check("wait: ends by itself",f.button.enabled and f.button.label.text=="Request all",f.button.label.text)
  check("results: shown at first",f.status.text=="Request cancelled.",f.status.text) W.run(65) check("results: cleared after a minute",f.status.text:find"No quests found",f.status.text)
  local function reload(c) for _,fr in ipairs(c.frames) do if fr.events and fr.events.ADDON_LOADED and fr.scripts.OnEvent then fr.scripts.OnEvent(fr,"ADDON_LOADED","GotQuests") end end end
  local W=World{} local me=W.add("Me",{}) me.env.GotQuestsDB={sameZone=true} reload(me) check("distance: old setting switched off once",me.env.ns.db.sameZone==false) me.env.ns.db.sameZone=true reload(me) check("distance: own choice kept",me.env.ns.db.sameZone==true)
end
do -- layers
  local W=World{evict=100} local me=W.add("Me",{}) local h=W.add("H",{layer=2,quests={Q(1),Q(2)}}) W.run(15) ask(me,"dm") W.run(40) check("feedback: no helper names",me.env.ns.BugReport():find("Waiting for (helper) to switch",1,true),me.env.ns.BugReport())
  check("layer: waits and says so",status(me)=="sharing: Waiting for H to switch to your layer...",status(me)) local p=h.env.GotQuestsLayerFrame check("layer: helper is asked to refresh",p and p.shown and p.text.text:find"Me needs your",p and p.text.text) check("layer: requester isn't",me.env.GotQuestsLayerFrame==nil)
  local q=me.env.ns.requester.Get().quests[1] check("layer: waiting isn't a failed try",q.tries==0 and q.note=="On another layer",q.tries) W.run(100) check("layer: carries on after the countdown",has(me,1,2) and h.left,status(me)) check("layer: prompt goes away",not p.shown)
  local W=World{evict=300} local me=W.add("Me",{}) local h=W.add("H",{layer=2,quests={Q(1),Q(2)}}) W.run(15) ask(me,"dm") W.run(35) local p=h.env.GotQuestsLayerFrame h.combat=true click(p.now) check("layer: not while in combat",not h.clicked) h.combat=false click(p.now) W.run(20) check("layer: Refresh now speeds it up",has(me,1,2),status(me))
  local W=World{evict=60} local me=W.add("Me",{}) W.add("H",{layer=2,quests={Q(1)}}) W.add("K",{quests={Q(2)}}) W.run(15) ask(me,"dm") W.run(20) check("layer: others share meanwhile",me.find(2) and not me.find(1),status(me)) W.run(70) check("layer: then the late one",me.find(1),status(me))
  local W=World{} local me=W.add("Me",{}) local h=W.add("H",{rules=2,quests={Q(1)}}) W.run(15) ask(me,"dm") W.run(40) check("layer: different rules skipped at once",status(me):find"^done" and me.env.ns.requester.Get().quests[1].note:find"server rules" and h.left,status(me))
  local W=World{evict=8} local me=W.add("Me",{quests={Q(1),Q(2)}}) local a=W.add("Ann",{layer=2}) a.noaddon=true W.run(15) me.party={me,a} a.party=me.party me.env.ns.sharer.Start({kind="D",value="DM"}) after(8,function() a.layer=1 end) W.run(60) check("layer: Share mine retries",has(a,1,2),me.env.ns.sharer.status)
end
do -- feedback
  local W=World{data=true} local me=W.add("Secret Name",{}) W.add("H",{quests={Q(168,"The Deadmines")}}) W.run(15) ask(me,"") local e=me.env local f=e.GotQuestsFrame click(f.feedback) local w=e.GotQuestsFeedbackFrame
  check("feedback: button opens it with the link",w.shown and w.link.box.text=="https://www.curseforge.com/wow/addons/got-quests",w.link.box.text) do local l,r=w.copyLink,w.copyReport check("copy: link ready when opened",l.label.text=="Press Ctrl+C" and w.link.box.hl) click(r) check("copy: report button selects the report",r.label.text=="Press Ctrl+C" and w.report.box.hl and l.label.text=="Copy link" and not w.link.box.hl)
    w.report.box.scripts.OnKeyDown(w.report.box,"C") check("copy: plain C does nothing",r.label.text=="Press Ctrl+C") me.ctrl=true w.report.box.scripts.OnKeyDown(w.report.box,"C") check("copy: Ctrl+C confirms",r.label.text=="Copied!") W.run(3) check("copy: resets",r.label.text=="Copy report") me.ctrl=false end
  check("feedback: no error yet",w.report.box.text:find"Last error: none") click(f.feedback) check("feedback: button closes it",not w.shown)
  ask(me,"dm") W.run(40) me.expect=true e.ns.Timer.After(0,function() error("boom") end) W.run(1) check("feedback: error still reaches the game",me.caught and me.caught:find"boom") ask(me,"bug") print("      "..w.report.box.text:gsub("\n","\n      "))
  check("feedback: report has the error and request",w.report.box.text:find"boom" and w.report.box.text:find"Last request: The Deadmines") check("feedback: no character name",not w.report.box.text:find"Secret")
  local other=0 e.ns.On("TESTEVENT",function() error("x") end) e.ns.On("TESTEVENT",function() other=1 end) W.fire(me,"TESTEVENT") check("feedback: one error doesn't stop the rest",other==1) end
do -- first launch
  local W=World{fresh=true} local me=W.add("Me",{}) local h=W.add("H",{quests={Q(1),Q(2)}}) W.run(15) local w=h.env.GotQuestsWelcomeFrame check("welcome: shows on first launch",w and w.shown)
  ask(me,"dm") W.run(30) check("welcome: no helping before answering",not h.inviter,status(me)) click(w.auto) check("welcome: saves and closes",h.env.GotQuestsDB.autoJoin and h.env.GotQuestsDB.asked and not w.shown)
  ask(me,"dm") W.run(40) check("welcome: helps afterwards",has(me,1,2),status(me)) end
do -- pests and blocking
  local W=World{} local me=W.add("Me",{}) local h=W.add("H",{quests={Q(1)}}) W.run(15) local got=0 for i=1,5 do h.quests[#h.quests+1]=Q(10+i) h.inviter=nil ask(me,"dm") W.run(40) if h.inviter then got=got+1 end end check("pest: same stranger helped 3 times, then skipped",got==3 and status(me):find"Nobody",got)
  W.run(600) ask(me,"dm") W.run(40) check("pest: helped again after the wait",me.find(15),status(me)) h.quests[3]=Q(3) h.env.ns.Block(me.guid,"Me") W.run(700) h.inviter=nil ask(me,"dm") W.run(40) check("block: never answered",not h.inviter) h.env.ns.Unblock(me.guid) ask(me,"dm") W.run(40) check("block: unblock works",me.find(3),status(me))
  local W=World{} local v=W.add("Victim",{quests={Q(1)}}) local n=0 for i=1,9 do W.add("P"..i,{}) end W.run(15) for i=1,9 do v.inviter=nil ask(W.clients["P"..i],"dm") W.run(40) if v.inviter then n=n+1 end end check("pest: at most 6 automatic joins in 10 minutes",n==6,n) end
do -- channels
  local W=World{cap=2} local h=W.add("H",{quests={Q(1)}}) W.add("X",{}) local me=W.add("Me",{}) local h2=W.add("H2",{quests={Q(2)}}) W.run(40) check("channel: full one overflows",me.chans.GotQuestsZ1b~=nil and not me.chans.GotQuestsZ1)
  ask(me,"dm") W.run(40) check("channel: overflow still works",me.find(2),status(me)) me.map=7 W.fire(me,"ZONE_CHANGED_NEW_AREA") W.run(10) check("channel: follows zone",me.chans.GotQuestsZ7 and not me.chans.GotQuestsZ1b)
  me.map=1007 W.fire(me,"ZONE_CHANGED_NEW_AREA") W.run(10) check("channel: cave counts as its zone",me.chans.GotQuestsZ7~=nil)
  local W=World{} local me=W.add("Me",{}) local z=W.add("Z",{map=2,quests={Q(1)}}) W.run(20) me.env.GotQuestsDB.sameZone=false ask(me,"dm") W.run(40) check("channel: lobby reaches other zones",me.find(1),status(me)) end
do -- share mine
  local W=World{} local me=W.add("Me",{quests={Q(1),Q(2),Q(3)}}) local a=W.add("Ann",{}) local b=W.add("Bob",{quests={Q(1)}}) a.noaddon=true b.noaddon=true b.slow=3 W.run(15) me.party={me,a,b} a.party=me.party b.party=me.party
  me.env.ns.sharer.Start({kind="D",value="DM"}) W.run(120) check("share: whole group gets my quests",has(a,1,2,3) and has(b,1,2,3),me.env.ns.sharer.status) check("share: finishes",not me.env.ns.sharer.active and me.env.ns.sharer.status:find"Shared 3",me.env.ns.sharer.status) end
do -- chat
  local W=World{} local me=W.add("Me",{}) W.run(15) ask(me,"") local f=me.env.GotQuestsFrame click(f.list.rows[3]) local p=me.env.ns.ChatPlaces() local own=false for _,x in ipairs(p) do if x[2]:find"GotQuests" then own=true end end check("chat: lists channels, hides ours",#p==4 and not own,#p)
  me.env.ns.AskInChat({kind="D",value="DM",min=0,max=0},"CHANNEL:1") check("chat: message",me.said[1]=="Can anyone nearby share quests for The Deadmines with me please?" and me.said[2]=="CHANNEL" and me.said[3]==1,me.said[1]) me.said=nil me.env.ns.AskInChat({kind="D",value="DM"},"CHANNEL:1") check("chat: cooldown per channel",me.said==nil) me.env.ns.AskInChat({kind="D",value="DM"},"GUILD") check("chat: other places still work",me.said and me.said[2]=="GUILD") end
print(pass.." passed, "..fail.." failed")
