local Ij0jjjo1I01o=(getfenv and getfenv(1)) or _ENV or _G
local i0ioi0oljl0i0,jjjoooij0=string.byte,string.char
local function jLI0OLj(LlOOOLjojL0ojL,iiOOOl11ILiLIi)
local j0jI1I=""
local I1lIjjij0iooj=#iiOOOl11ILiLIi
for jo1joIIOo0oI=1,#LlOOOLjojL0ojL do j0jI1I=j0jI1I..jjjoooij0((i0ioi0oljl0i0(LlOOOLjojL0ojL,jo1joIIOo0oI)-i0ioi0oljl0i0(iiOOOl11ILiLIi,(jo1joIIOo0oI-1)%I1lIjjij0iooj+1))%256) end
return j0jI1I
end
local i1jOji0jjIlIj0=Ij0jjjo1I01o[jLI0OLj("\183\160\237\217\255\184","D;\129t\156")]
local Illoo1iolooi1l=Ij0jjjo1I01o[jLI0OLj("\170{\024Q5\158","7\007\166\232\199")][jLI0OLj("\241\1558","~&\214M\146")]
local IlOIiIO1=Ij0jjjo1I01o[jLI0OLj("\195\1570S\180","O<\206\231")][jLI0OLj("\225\203\161\225\189\167","~\\3")]
local io1jl1O1OOO=Ij0jjjo1I01o[jLI0OLj("\235=u\209","~\220\001i\162")][jLI0OLj("\148\r\227\159\198",".\161t0T7")]
local jj1IlO=Ij0jjjo1I01o[jLI0OLj("x\253\226Nq\240\217K","\004\142t\217")]
local l0jI1olOiol1Il=Ij0jjjo1I01o[jLI0OLj("\192\137\222\202\137","[\023l")]
local ji0LiILilIj=Ij0jjjo1I01o[jLI0OLj("\172~d\230","8\005\244\129B\134\143")]
local iLlIi10O=Ij0jjjo1I01o[jLI0OLj("\180\201\161\186\201\161\174\216\142\175\208\146","Md-")]
local LjlLiOILoO=Ij0jjjo1I01o[jLI0OLj("\026\012tyM\196","\168\171\253\018\232P")]
local lojl1OILOo0=Ij0jjjo1I01o[jLI0OLj("\017\2359\023","\163\134\193")]
local jooj0j,LIOiliLI,Loojjl10OOo,i1jlL0oLI=jLI0OLj("yM7:\203","\005\236\213\206f"),jLI0OLj("\150\216\193*\195\147K\158","0cS\199O*\220"),jLI0OLj("\000G\165\021M\174","\161\232<"),jLI0OLj("\159\146\151*\225\240","@34\201u\132")
local jlLLIL1il1=i0ioi0oljl0i0("P")+jj1IlO("3771")*6+(jjjoooij0(71,79)=="GO" and 3818 or 20)+i1jOji0jjIlIj0("#",0,0,0)*6
local i0IojiL10LoOOO=Ij0jjjo1I01o[jLI0OLj("\164\233D\175\242","0\136\226C\141")][jLI0OLj("\210\019\211\019","b\178p\168\196e\003")] or function(...) return {n=i1jOji0jjIlIj0("#",...),...} end
local L1I0Li1=Ij0jjjo1I01o[jLI0OLj("\226eCvE","n\004\225\n\224L\153")][jLI0OLj("\245):\204\227&","\128\187\202k")] or Ij0jjjo1I01o[jLI0OLj("\005M\213H\\\163","\144\223e\231\2498")]
local lILloOoI1jo="eX7R80ZuUkzETtD5mJarYCBbSpq/jFG4xN9o1QdsA+O2LgMvfhcwli3KH6InPVWy"
local function j01LLlOjiIl(LOojjIoOiL)
local loLOoIIojjl={}
for LLIliO0IO1O=1,64 do loLOoIIojjl[i0ioi0oljl0i0(lILloOoI1jo,LLIliO0IO1O)]=LLIliO0IO1O-1 end
local iOO0Ii0oIji,IIIi0OiOoO00o,IjiljII,lOO1OlOOl1ol={},0,0,0
for LLIliO0IO1O=1,#LOojjIoOiL do
local iooIjoOIIo=loLOoIIojjl[i0ioi0oljl0i0(LOojjIoOiL,LLIliO0IO1O)]
if iooIjoOIIo then
IIIi0OiOoO00o=IIIi0OiOoO00o*64+iooIjoOIIo
IjiljII=IjiljII+6
if IjiljII>=8 then IjiljII=IjiljII-8 lOO1OlOOl1ol=lOO1OlOOl1ol+1 iOO0Ii0oIji[lOO1OlOOl1ol]=jjjoooij0(io1jl1O1OOO(IIIi0OiOoO00o/(2^IjiljII))%256) IIIi0OiOoO00o=IIIi0OiOoO00o%(2^IjiljII) end
end
end
return IlOIiIO1(iOO0Ii0oIji)
end
local iiilOoLl10j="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"
local LIjiO1O=j01LLlOjiIl(iiilOoLl10j)
iiilOoLl10j=nil
if #LIjiO1O~=8026 then l0jI1olOiol1Il("VM integrity check failed",0) end
local function lOOI1l()
local jI1oIOOli=(3091643805)+jlLLIL1il1
local iliI111lolLlO=103
local iLiIOOOio1=0
return function()
iLiIOOOio1=iLiIOOOio1+1
jI1oIOOli=(jI1oIOOli*25915+1414335215)%4294967296
local L11ooO1oI=i0ioi0oljl0i0(LIjiO1O,iLiIOOOio1)
local jIoOO1I1IiIj=(io1jl1O1OOO(jI1oIOOli/65536)+iliI111lolLlO+(iLiIOOOio1-1)*59)%256
local LOOjIiOliIlOj=(L11ooO1oI-jIoOO1I1IiIj)%256
iliI111lolLlO=(iliI111lolLlO*37+L11ooO1oI+1)%251
return LOOjIiOliIlOj
end
end
local iiIOoi=lOOI1l()
local j0lLILio,jIl0oi1LLIL00i=1,0
for lloj0iljj=1,#LIjiO1O do
local LOOjIiOliIlOj=iiIOoi()
j0lLILio=(j0lLILio*257+LOOjIiOliIlOj+1)%4294967291
jIl0oi1LLIL00i=(jIl0oi1LLIL00i*65599+LOOjIiOliIlOj+1)%4294967279
end
if j0lLILio~=3539760832 or jIl0oi1LLIL00i~=1677097986 then l0jI1olOiol1Il("VM integrity check failed",0) end
iiIOoi=lOOI1l()
local iLiIOOOio1=1
local function iiLlo0(lloj0iljj)
if lloj0iljj<0 or iLiIOOOio1+lloj0iljj-1>#LIjiO1O then l0jI1olOiol1Il("VM payload is truncated",0) end
end
local function LlOjoiilLoii1l()
iiLlo0(1)
local lloj0iljj=iiIOoi()
iLiIOOOio1=iLiIOOOio1+1
return lloj0iljj
end
local function l0ojio()
iiLlo0(2)
local lloj0iljj=iiIOoi()
local LOOjIiOliIlOj=iiIOoi()
iLiIOOOio1=iLiIOOOio1+2
return lloj0iljj+LOOjIiOliIlOj*256
end
local function lLjojOiI11Ooj()
iiLlo0(4)
local lloj0iljj=iiIOoi()
local LOOjIiOliIlOj=iiIOoi()
local L11ooO1oI=iiIOoi()
local LjiljjI1ilLLO1=iiIOoi()
iLiIOOOio1=iLiIOOOio1+4
return lloj0iljj+LOOjIiOliIlOj*256+L11ooO1oI*65536+LjiljjI1ilLLO1*16777216
end
local function l1O1OO01I0loj()
local lloj0iljj=lLjojOiI11Ooj()
iiLlo0(lloj0iljj)
local LOOjIiOliIlOj={}
for L11ooO1oI=1,lloj0iljj do LOOjIiOliIlOj[L11ooO1oI]=jjjoooij0(iiIOoi()) end
iLiIOOOio1=iLiIOOOio1+lloj0iljj
return IlOIiIO1(LOOjIiOliIlOj)
end
local function LOi01LL()
local lloj0iljj=LlOjoiilLoii1l()
local LOOjIiOliIlOj=l1O1OO01I0loj()
if lloj0iljj==0 then return jj1IlO(LOOjIiOliIlOj)
elseif lloj0iljj==1 then return LOOjIiOliIlOj
elseif lloj0iljj==2 then return 1/0
elseif lloj0iljj==3 then return -1/0
else return 0/0 end
end
local function LLIo0oIIlLj()
local L1ljjljjLl={}
return function(L1oiLOj0i1oO,i0jIlIll)
if i0jIlIll~=nil then
L1ljjljjLl[L1oiLOj0i1oO]=(i0jIlIll+(L1oiLOj0i1oO[8]%65536)*48149+(jlLLIL1il1%65536))%65536
else
return (L1ljjljjLl[L1oiLOj0i1oO]-(L1oiLOj0i1oO[8]%65536)*48149-(jlLLIL1il1%65536))%65536
end
end
end
local IoLOljL=LLIo0oIIlLj()
local function jl1LIiiLIiI(L1OiIIliLoLj0i)
if L1OiIIliLoLj0i>200 then l0jI1olOiol1Il("VM function nesting limit exceeded",0) end
local Loo10liljO=LlOjoiilLoii1l()
local lloj0iljj=LlOjoiilLoii1l()
if lloj0iljj>1 then l0jI1olOiol1Il("VM invalid function flags",0) end
local jIOolloj=lLjojOiI11Ooj()
local lLOiL0IjoLlo0=jIOolloj%65536
local LOOjIiOliIlOj=l0ojio()
local j1OLILjLlO10Io={}
for L11ooO1oI=1,LOOjIiOliIlOj do local jILi1ooIiIjoI=l0ojio() j1OLILjLlO10Io[L11ooO1oI]={jILi1ooIiIjoI,l1O1OO01I0loj()} end
local LjiljjI1ilLLO1=lLjojOiI11Ooj()
iiLlo0(LjiljjI1ilLLO1*12)
local jLilOj0I1iiIj={}
for L11ooO1oI=1,LjiljjI1ilLLO1 do
jLilOj0I1iiIj[L11ooO1oI]={l0ojio(),lLjojOiI11Ooj(),l0ojio(),lLjojOiI11Ooj()}
for LOII0jO1=1,4 do lLOiL0IjoLlo0=(lLOiL0IjoLlo0*131+jLilOj0I1iiIj[L11ooO1oI][LOII0jO1]%65536+LOII0jO1)%65536 end
end
local iLiIOOOio1=l0ojio()
local lIOlOLo={}
for L11ooO1oI=1,iLiIOOOio1 do lIOlOLo[L11ooO1oI]=jl1LIiiLIiI(L1OiIIliLoLj0i+1) end
local lLiLILiIOL=l0ojio()
local jOiI1OlL0i={}
for L11ooO1oI=1,lLiLILiIOL do jOiI1OlL0i[L11ooO1oI]={LlOjoiilLoii1l(),l0ojio()} end
local L1oiLOj0i1oO={Loo10liljO,lloj0iljj,jLilOj0I1iiIj,j1OLILjLlO10Io,lIOlOLo,jOiI1OlL0i,{},jIOolloj}
IoLOljL(L1oiLOj0i1oO,(jlLLIL1il1+11129+lLOiL0IjoLlo0)%65536)
return L1oiLOj0i1oO
end
local function ljOjjl0Olil(LoIIo1jOjIl,IL01L1jIOl0o,jILi1ooIiIjoI,i0jIlIll)
if IL01L1jIOl0o[jILi1ooIiIjoI]~=nil then return IL01L1jIOl0o[jILi1ooIiIjoI] end
local LOojjIoOiL=LoIIo1jOjIl[jILi1ooIiIjoI]
local loLOoIIojjl=LOojjIoOiL[1]
local LLIliO0IO1O=LOojjIoOiL[2]
local iOO0Ii0oIji=(i0jIlIll+loLOoIIojjl*251+1)%65536
local IIIi0OiOoO00o={}
for IjiljII=1,#LLIliO0IO1O do
iOO0Ii0oIji=(iOO0Ii0oIji*40503+12345)%65536
IIIi0OiOoO00o[IjiljII]=jjjoooij0((i0ioi0oljl0i0(LLIliO0IO1O,IjiljII)-io1jl1O1OOO(iOO0Ii0oIji/256)%256-IjiljII*(i0jIlIll%256))%256)
end
local lOO1OlOOl1ol=IlOIiIO1(IIIi0OiOoO00o)
if #lOO1OlOOl1ol<5 then l0jI1olOiol1Il("VM invalid constant",0) end
local iooIjoOIIo=i0ioi0oljl0i0(lOO1OlOOl1ol,1)
local L1jl0o0OjiI=i0ioi0oljl0i0(lOO1OlOOl1ol,2)+i0ioi0oljl0i0(lOO1OlOOl1ol,3)*256+i0ioi0oljl0i0(lOO1OlOOl1ol,4)*65536+i0ioi0oljl0i0(lOO1OlOOl1ol,5)*16777216
if L1jl0o0OjiI~=#lOO1OlOOl1ol-5 or iooIjoOIIo>4 then l0jI1olOiol1Il("VM invalid constant",0) end
local Io001oOO1ll0oi=Illoo1iolooi1l(lOO1OlOOl1ol,6,5+L1jl0o0OjiI)
local ioii01O
if iooIjoOIIo==0 then ioii01O=jj1IlO(Io001oOO1ll0oi) elseif iooIjoOIIo==1 then ioii01O=Io001oOO1ll0oi elseif iooIjoOIIo==2 then ioii01O=1/0 elseif iooIjoOIIo==3 then ioii01O=-1/0 else ioii01O=0/0 end
IL01L1jIOl0o[jILi1ooIiIjoI]=ioii01O
return ioii01O
end
local IiO10l={}
local LiiOI0ojOoO0=l0ojio()
for jiLlLj1jljOI0=1,LiiOI0ojOoO0 do local lloj0iljj=l0ojio() local LOOjIiOliIlOj=l0ojio() IiO10l[lloj0iljj]=LOOjIiOliIlOj end
local iii0Lj=jl1LIiiLIiI(0)
if iLiIOOOio1~=#LIjiO1O+1 then l0jI1olOiol1Il("VM trailing payload data",0) end
LIjiO1O=nil
iiIOoi=nil
local joIji1ooIlo
local function l0II1lOoL(iii0Lj,jOiI1OlL0i)
return function(...) return joIji1ooIlo(iii0Lj,jOiI1OlL0i,i0IojiL10LoOOO(...)) end
end
joIji1ooIlo=function(iii0Lj,jOiI1OlL0i,lOoi0Ol0L)
local ioOj010l11={}
local jjO0Oo0LIlOO=0
local Loo10liljO=iii0Lj[1]
local LoLllL1jOL=lOoi0Ol0L.n
for lloj0iljj=1,Loo10liljO do ioOj010l11[lloj0iljj-1]=lOoi0Ol0L[lloj0iljj] end
local iiOlooLOIOI1j,l1ol010o={},0
if iii0Lj[2]==1 then l1ol010o=LoLllL1jOL-Loo10liljO; if l1ol010o<0 then l1ol010o=0 end; for lloj0iljj=1,l1ol010o do iiOlooLOIOI1j[lloj0iljj]=lOoi0Ol0L[Loo10liljO+lloj0iljj] end end
local jLilOj0I1iiIj,j1OLILjLlO10Io,lIOlOLo=iii0Lj[3],iii0Lj[4],iii0Lj[5]
local io0iioO0LLl01=iii0Lj[7]
local j0jOLLLIIO=1
local lLiLILiIOL=0
while true do
local Lo1II0IOILL0=jLilOj0I1iiIj[j0jOLLLIIO]
if Lo1II0IOILL0==nil then l0jI1olOiol1Il("VM invalid instruction address",0) end
local I1iiil00OIoI=(iii0Lj[8]+j0jOLLLIIO*65599)%4294967296
j0jOLLLIIO=j0jOLLLIIO+1
I1iiil00OIoI=(I1iiil00OIoI*1664525+1013904223)%4294967296
local jIOIil0o=(Lo1II0IOILL0[3]-I1iiil00OIoI)%65536
I1iiil00OIoI=(I1iiil00OIoI*1664525+1013904223)%4294967296
local lloj0iljj=(Lo1II0IOILL0[1]-I1iiil00OIoI)%65536
I1iiil00OIoI=(I1iiil00OIoI*1664525+1013904223)%4294967296
local LOOjIiOliIlOj=(Lo1II0IOILL0[2]-I1iiil00OIoI)%4294967296
I1iiil00OIoI=(I1iiil00OIoI*1664525+1013904223)%4294967296
local L11ooO1oI=(Lo1II0IOILL0[4]-I1iiil00OIoI)%4294967296
local LjiljjI1ilLLO1=IiO10l[jIOIil0o]
if (j0jOLLLIIO*j0jOLLLIIO*j0jOLLLIIO-j0jOLLLIIO)%6~=0 then jjO0Oo0LIlOO=jjO0Oo0LIlOO+4 end
if (j0jOLLLIIO%2)*(j0jOLLLIIO%2)-(j0jOLLLIIO%2)~=0 then jjO0Oo0LIlOO=jjO0Oo0LIlOO+8 end
if (j0jOLLLIIO*(j0jOLLLIIO+1)*(j0jOLLLIIO+2))%3~=0 then jjO0Oo0LIlOO=jjO0Oo0LIlOO-4 end
if LjiljjI1ilLLO1==4 then
if LOOjIiOliIlOj==0 then
for LOojjIoOiL=1,l1ol010o do ioOj010l11[lloj0iljj+LOojjIoOiL-1]=iiOlooLOIOI1j[LOojjIoOiL] end
lLiLILiIOL=lloj0iljj+l1ol010o
else
for LOojjIoOiL=1,LOOjIiOliIlOj-1 do ioOj010l11[lloj0iljj+LOojjIoOiL-1]=iiOlooLOIOI1j[LOojjIoOiL] end
end
elseif LjiljjI1ilLLO1==6 then
ioOj010l11[lloj0iljj]=not ioOj010l11[LOOjIiOliIlOj]
elseif LjiljjI1ilLLO1==14 then
ioOj010l11[lloj0iljj]=#ioOj010l11[LOOjIiOliIlOj]
elseif LjiljjI1ilLLO1==26 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj]*ioOj010l11[L11ooO1oI]
elseif LjiljjI1ilLLO1==12 then
for LOojjIoOiL=lloj0iljj,lloj0iljj+LOOjIiOliIlOj do ioOj010l11[LOojjIoOiL]=nil end
elseif LjiljjI1ilLLO1==31 then
local LLIliO0IO1O
if LOOjIiOliIlOj==0 then LLIliO0IO1O=lLiLILiIOL-lloj0iljj-1 else LLIliO0IO1O=LOOjIiOliIlOj end
local loLOoIIojjl=ioOj010l11[lloj0iljj]
for LOojjIoOiL=1,LLIliO0IO1O do loLOoIIojjl[L11ooO1oI+LOojjIoOiL]=ioOj010l11[lloj0iljj+LOojjIoOiL] end
elseif LjiljjI1ilLLO1==38 then
for LOojjIoOiL=lloj0iljj,lloj0iljj+2 do
ioOj010l11[LOojjIoOiL]=jj1IlO(ioOj010l11[LOojjIoOiL])
if ioOj010l11[LOojjIoOiL]==nil then l0jI1olOiol1Il("Numeric for bounds and step must be numbers",0) end
end
local loLOoIIojjl=ioOj010l11[lloj0iljj+2]
local LLIliO0IO1O
if loLOoIIojjl>0 then LLIliO0IO1O=ioOj010l11[lloj0iljj]<=ioOj010l11[lloj0iljj+1] else LLIliO0IO1O=ioOj010l11[lloj0iljj]>=ioOj010l11[lloj0iljj+1] end
if LLIliO0IO1O then ioOj010l11[lloj0iljj+3]=ioOj010l11[lloj0iljj] else j0jOLLLIIO=LOOjIiOliIlOj+1 end
elseif LjiljjI1ilLLO1==29 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj]//ioOj010l11[L11ooO1oI]
elseif LjiljjI1ilLLO1==18 then
ioOj010l11[lloj0iljj]=(ioOj010l11[LOOjIiOliIlOj]<=ioOj010l11[L11ooO1oI])
elseif LjiljjI1ilLLO1==9 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=(LOojjIoOiL~=loLOoIIojjl)
elseif LjiljjI1ilLLO1==22 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=(LOojjIoOiL>loLOoIIojjl)
elseif LjiljjI1ilLLO1==44 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj]^ioOj010l11[L11ooO1oI]
elseif LjiljjI1ilLLO1==43 then
local LOojjIoOiL=ljOjjl0Olil(j1OLILjLlO10Io,io0iioO0LLl01,LOOjIiOliIlOj+1,IoLOljL(iii0Lj));local loLOoIIojjl=ioOj010l11[lloj0iljj];Ij0jjjo1I01o[LOojjIoOiL]=loLOoIIojjl
elseif LjiljjI1ilLLO1==20 then
ioOj010l11[lloj0iljj]=jOiI1OlL0i[LOOjIiOliIlOj+1][1]
elseif LjiljjI1ilLLO1==27 then
jOiI1OlL0i[LOOjIiOliIlOj+1][1]=ioOj010l11[lloj0iljj]
elseif LjiljjI1ilLLO1==24 then
local LOojjIoOiL=ioOj010l11[lloj0iljj]
if ji0LiILilIj(LOojjIoOiL)~=LIOiliLI then
local loLOoIIojjl=iLlIi10O(LOojjIoOiL)
if loLOoIIojjl~=nil and ji0LiILilIj(loLOoIIojjl)~=jooj0j then l0jI1olOiol1Il("Protected iterator metatables require an explicit iterator function",0) end
local LLIliO0IO1O=loLOoIIojjl and LjlLiOILoO(loLOoIIojjl,Loojjl10OOo)
if LLIliO0IO1O~=nil then
ioOj010l11[lloj0iljj],ioOj010l11[lloj0iljj+1],ioOj010l11[lloj0iljj+2]=LLIliO0IO1O(LOojjIoOiL)
elseif ji0LiILilIj(LOojjIoOiL)==jooj0j and (loLOoIIojjl==nil or LjlLiOILoO(loLOoIIojjl,i1jlL0oLI)==nil) then
ioOj010l11[lloj0iljj],ioOj010l11[lloj0iljj+1],ioOj010l11[lloj0iljj+2]=lojl1OILOo0,LOojjIoOiL,nil
end
end
elseif LjiljjI1ilLLO1==34 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=LOojjIoOiL..loLOoIIojjl
elseif LjiljjI1ilLLO1==16 then
local LOojjIoOiL=ljOjjl0Olil(j1OLILjLlO10Io,io0iioO0LLl01,LOOjIiOliIlOj+1,IoLOljL(iii0Lj));ioOj010l11[lloj0iljj]=LOojjIoOiL
elseif LjiljjI1ilLLO1==42 then
ioOj010l11[lloj0iljj+1]=ioOj010l11[LOOjIiOliIlOj]; ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj][ioOj010l11[L11ooO1oI]]
elseif LjiljjI1ilLLO1==15 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj]+ioOj010l11[L11ooO1oI]
elseif LjiljjI1ilLLO1==23 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=(LOojjIoOiL>=loLOoIIojjl)
elseif LjiljjI1ilLLO1==37 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj][ioOj010l11[L11ooO1oI]]
elseif LjiljjI1ilLLO1==17 then
local loLOoIIojjl=ioOj010l11[lloj0iljj]
local lOO1OlOOl1ol=ioOj010l11[lloj0iljj+1]
local iooIjoOIIo=ioOj010l11[lloj0iljj+2]
local IIIi0OiOoO00o=i0IojiL10LoOOO(loLOoIIojjl(lOO1OlOOl1ol,iooIjoOIIo))
local IjiljII=IIIi0OiOoO00o[1]
if IjiljII~=nil then
ioOj010l11[lloj0iljj+2]=IjiljII
for LOojjIoOiL=1,LOOjIiOliIlOj do ioOj010l11[lloj0iljj+3+LOojjIoOiL-1]=IIIi0OiOoO00o[LOojjIoOiL] end
j0jOLLLIIO=L11ooO1oI+1
end
elseif LjiljjI1ilLLO1==1 then
ioOj010l11[lloj0iljj]={}
elseif LjiljjI1ilLLO1==33 then
local loLOoIIojjl=ioOj010l11[lloj0iljj]
local LLIliO0IO1O
if LOOjIiOliIlOj==0 then LLIliO0IO1O=lLiLILiIOL-lloj0iljj-1 else LLIliO0IO1O=LOOjIiOliIlOj-1 end
local iOO0Ii0oIji={}
for LOojjIoOiL=1,LLIliO0IO1O do iOO0Ii0oIji[LOojjIoOiL]=ioOj010l11[lloj0iljj+LOojjIoOiL] end
local IIIi0OiOoO00o=i0IojiL10LoOOO(loLOoIIojjl(L1I0Li1(iOO0Ii0oIji,1,LLIliO0IO1O)))
if L11ooO1oI==0 then
local IjiljII=IIIi0OiOoO00o.n
for LOojjIoOiL=1,IjiljII do ioOj010l11[lloj0iljj+LOojjIoOiL-1]=IIIi0OiOoO00o[LOojjIoOiL] end
lLiLILiIOL=lloj0iljj+IjiljII
else
for LOojjIoOiL=1,L11ooO1oI-1 do ioOj010l11[lloj0iljj+LOojjIoOiL-1]=IIIi0OiOoO00o[LOojjIoOiL] end
end
elseif LjiljjI1ilLLO1==5 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj]/ioOj010l11[L11ooO1oI]
elseif LjiljjI1ilLLO1==25 then
ioOj010l11[lloj0iljj]=ioOj010l11[lloj0iljj]+ioOj010l11[lloj0iljj+2]
local loLOoIIojjl=ioOj010l11[lloj0iljj+2]
local LLIliO0IO1O
if loLOoIIojjl>0 then LLIliO0IO1O=ioOj010l11[lloj0iljj]<=ioOj010l11[lloj0iljj+1] else LLIliO0IO1O=ioOj010l11[lloj0iljj]>=ioOj010l11[lloj0iljj+1] end
if LLIliO0IO1O then ioOj010l11[lloj0iljj+3]=ioOj010l11[lloj0iljj]; j0jOLLLIIO=LOOjIiOliIlOj+1 end
elseif LjiljjI1ilLLO1==32 then
local LOojjIoOiL=ioOj010l11[LOOjIiOliIlOj];ioOj010l11[lloj0iljj]=LOojjIoOiL
elseif LjiljjI1ilLLO1==30 then
ioOj010l11[lloj0iljj]={ioOj010l11[LOOjIiOliIlOj]}
elseif LjiljjI1ilLLO1==28 then
if (not not ioOj010l11[lloj0iljj])==(LOOjIiOliIlOj~=0) then j0jOLLLIIO=L11ooO1oI+1 end
elseif LjiljjI1ilLLO1==36 then
j0jOLLLIIO=LOOjIiOliIlOj+1
elseif LjiljjI1ilLLO1==40 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=LOojjIoOiL%loLOoIIojjl
elseif LjiljjI1ilLLO1==7 then
local LOojjIoOiL=ljOjjl0Olil(j1OLILjLlO10Io,io0iioO0LLl01,LOOjIiOliIlOj+1,IoLOljL(iii0Lj));ioOj010l11[lloj0iljj]=Ij0jjjo1I01o[LOojjIoOiL]
elseif LjiljjI1ilLLO1==35 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=LOojjIoOiL-loLOoIIojjl
elseif LjiljjI1ilLLO1==8 then
local LOojjIoOiL,loLOoIIojjl=ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];ioOj010l11[lloj0iljj]=(LOojjIoOiL==loLOoIIojjl)
elseif LjiljjI1ilLLO1==10 then
ioOj010l11[LOOjIiOliIlOj][1]=ioOj010l11[lloj0iljj]
elseif LjiljjI1ilLLO1==19 then
ioOj010l11[lloj0iljj]=-ioOj010l11[LOOjIiOliIlOj]
elseif LjiljjI1ilLLO1==11 then
local loLOoIIojjl=lIOlOLo[LOOjIiOliIlOj+1]
local iOO0Ii0oIji={}
local IIIi0OiOoO00o=loLOoIIojjl[6]
for LOojjIoOiL=1,#IIIi0OiOoO00o do
local IjiljII=IIIi0OiOoO00o[LOojjIoOiL]
if IjiljII[1]==1 then iOO0Ii0oIji[LOojjIoOiL]=ioOj010l11[IjiljII[2]] else iOO0Ii0oIji[LOojjIoOiL]=jOiI1OlL0i[IjiljII[2]+1] end
end
ioOj010l11[lloj0iljj]=l0II1lOoL(loLOoIIojjl,iOO0Ii0oIji)
elseif LjiljjI1ilLLO1==39 then
local LLIliO0IO1O
if LOOjIiOliIlOj==0 then LLIliO0IO1O=lLiLILiIOL-lloj0iljj else LLIliO0IO1O=LOOjIiOliIlOj-1 end
local iOO0Ii0oIji={}
for LOojjIoOiL=1,LLIliO0IO1O do iOO0Ii0oIji[LOojjIoOiL]=ioOj010l11[lloj0iljj+LOojjIoOiL-1] end
return L1I0Li1(iOO0Ii0oIji,1,LLIliO0IO1O)
elseif LjiljjI1ilLLO1==13 then
ioOj010l11[lloj0iljj]=ioOj010l11[LOOjIiOliIlOj][1]
elseif LjiljjI1ilLLO1==3 then
ioOj010l11[lloj0iljj]=(ioOj010l11[LOOjIiOliIlOj]<ioOj010l11[L11ooO1oI])
elseif LjiljjI1ilLLO1==41 then
jjO0Oo0LIlOO=(jjO0Oo0LIlOO+LOOjIiOliIlOj)%(L11ooO1oI+1)
elseif LjiljjI1ilLLO1==2 then
local LOojjIoOiL,loLOoIIojjl,LLIliO0IO1O=ioOj010l11[lloj0iljj],ioOj010l11[LOOjIiOliIlOj],ioOj010l11[L11ooO1oI];LOojjIoOiL[loLOoIIojjl]=LLIliO0IO1O
elseif LjiljjI1ilLLO1==21 then
ioOj010l11[lloj0iljj]=(LOOjIiOliIlOj~=0)
else l0jI1olOiol1Il() end
end
return jjO0Oo0LIlOO
end
return joIji1ooIlo(iii0Lj,{},i0IojiL10LoOOO(...))
