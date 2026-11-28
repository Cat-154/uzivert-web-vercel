local jO10OOIIi=(getfenv and getfenv(1)) or _ENV or _G
local i1LoiL1iIOLli,I1j0iLIlIOjOLI=string.byte,string.char
local function iil1ojjO1I(j1Oo1oilOlLL,lolOiO)
local IillLL1=""
local jijlOiLj=#lolOiO
for lLlI0I1jjlji=1,#j1Oo1oilOlLL do IillLL1=IillLL1..I1j0iLIlIOjOLI((i1LoiL1iIOLli(j1Oo1oilOlLL,lLlI0I1jjlji)-i1LoiL1iIOLli(lolOiO,(lLlI0I1jjlji-1)%jijlOiLj+1))%256) end
return IillLL1
end
local ioooII1=jO10OOIIi[iil1ojjO1I("\r\146\208i\142\231","\154-d\004+s\251")]
local LlLoL1O0LloOL=jO10OOIIi[iil1ojjO1I("\232\228\019f\227\215","up\161\253")][iil1ojjO1I("5!2","\194\172\208")]
local liOo0IiL1l=jO10OOIIi[iil1ojjO1I("\146Yr\188\002","\030\248\016P\157\1505")][iil1ojjO1I("\139\195x\219\137\200","(T\nx")]
local LloijIi0Oji0j1=jO10OOIIi[iil1ojjO1I("!\136\167\250","\180'3\1466")][iil1ojjO1I("b\r\152k\019","\252\161)")]
local iLoj0IIOool=jO10OOIIi[iil1ojjO1I("\208\200v\133\201\187m\130","\\Y\008\016")]
local i0i0Lj1l0=jO10OOIIi[iil1ojjO1I(" \211n]\131","\187a\252\238\017`")]
local I1LoOoLi10l1O=jO10OOIIi[iil1ojjO1I("8\245\180T","\196|D\239e\166p")]
local ii0llil=jO10OOIIi[iil1ojjO1I("~\209\176O|\224\157Vx\206\168G","\023l<\226")]
local IolLj11oLo1ooo=jO10OOIIi[iil1ojjO1I("\152`\134)\139s","&\255\015\194")]
local Io0OIj1OoOOLO=jO10OOIIi[iil1ojjO1I("b\006\030>","\244\161\166\202")]
local jOOI0oOi0lL,j0iio1ILLoL,iOI11IoOo110jI,lOIloOoo=iil1ojjO1I("\014x\223UA","\154\023}\233\220"),iil1ojjO1I("\246.\012>U\014.\254","\144\185\158\219\225\165\191"),iil1ojjO1I("G\153\2111M\172","\232:j\189"),iil1ojjO1I("\159\189\246M3\195","@^\147\236\199W\160")
local ijI0oi1OII=i1LoiL1iIOLli("1")+(I1j0iLIlIOjOLI(81,89)=="QY" and 4615 or 21)+ioooII1("#",0,0,0,0,0)*28+iLoj0IIOool("4621")*4
local j0oilLjl1=jO10OOIIi[iil1ojjO1I("\166p\200\"?","2\015f\182\218")][iil1ojjO1I("\138\212\214\192","\026ssU\242q")] or function(...) return {n=ioooII1("#",...),...} end
local Lololi1=jO10OOIIi[iil1ojjO1I("\151h\007\253\136","#\007\165\145")][iil1ojjO1I("Y\176\160\131\250O","\228B0\"\151")] or jO10OOIIi[iil1ojjO1I("\02787u\237\003","\166\202\199\020\138\152")]
local LiOIIo="r01ndAuHWaVmNF6ilyOjU2bgM+Zxvwt43EoIP/KChJ5XfeT7qGLkc89RpBYzDQSs"
local function jI1Ol1I1O0jL(I0iOOjl0ojOjO)
local L1jOLIIO1Ioo={}
for jOj01jii1=1,64 do L1jOLIIO1Ioo[i1LoiL1iIOLli(LiOIIo,jOj01jii1)]=jOj01jii1-1 end
local IoO0I1Ij,ljlOOLl1io,ljlOO0iOjijjIL,jLiOiLij1iO={},0,0,0
for jOj01jii1=1,#I0iOOjl0ojOjO do
local IjiLi10l1lOi=L1jOLIIO1Ioo[i1LoiL1iIOLli(I0iOOjl0ojOjO,jOj01jii1)]
if IjiLi10l1lOi then
ljlOOLl1io=ljlOOLl1io*64+IjiLi10l1lOi
ljlOO0iOjijjIL=ljlOO0iOjijjIL+6
if ljlOO0iOjijjIL>=8 then ljlOO0iOjijjIL=ljlOO0iOjijjIL-8 jLiOiLij1iO=jLiOiLij1iO+1 IoO0I1Ij[jLiOiLij1iO]=I1j0iLIlIOjOLI(LloijIi0Oji0j1(ljlOOLl1io/(2^ljlOO0iOjijjIL))%256) ljlOOLl1io=ljlOOLl1io%(2^ljlOO0iOjijjIL) end
end
end
return liOo0IiL1l(IoO0I1Ij)
end
local iOIii0LiiI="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"
local IL0oioI1oooOL=jI1Ol1I1O0jL(iOIii0LiiI)
iOIii0LiiI=nil
if #IL0oioI1oooOL~=8261 then i0i0Lj1l0("VM integrity check failed",0) end
local function iI0OO01I()
local iIOOOO0lO=(1173864366)+ijI0oi1OII
local jiLj1oi=17
local I0I1oOiOj0l=0
return function()
I0I1oOiOj0l=I0I1oOiOj0l+1
iIOOOO0lO=(iIOOOO0lO*33187+2171966849)%4294967296
local j1i0olOl=i1LoiL1iIOLli(IL0oioI1oooOL,I0I1oOiOj0l)
local jji0O100lo=(LloijIi0Oji0j1(iIOOOO0lO/65536)+jiLj1oi+(I0I1oOiOj0l-1)*64)%256
local LjljLLo1oOoii=(j1i0olOl-jji0O100lo)%256
jiLj1oi=(jiLj1oi*17+j1i0olOl+1)%251
return LjljLLo1oOoii
end
end
local jl0o1OioIIlo1=iI0OO01I()
local LjO111oLoILiL,IjI0Lilloljojj=1,0
for jiOI11lO1ojj1=1,#IL0oioI1oooOL do
local LjljLLo1oOoii=jl0o1OioIIlo1()
LjO111oLoILiL=(LjO111oLoILiL*257+LjljLLo1oOoii+1)%4294967291
IjI0Lilloljojj=(IjI0Lilloljojj*65599+LjljLLo1oOoii+1)%4294967279
end
if LjO111oLoILiL~=2210788140 or IjI0Lilloljojj~=436723116 then i0i0Lj1l0("VM integrity check failed",0) end
jl0o1OioIIlo1=iI0OO01I()
local I0I1oOiOj0l=1
local function i101L1j01I(jiOI11lO1ojj1)
if jiOI11lO1ojj1<0 or I0I1oOiOj0l+jiOI11lO1ojj1-1>#IL0oioI1oooOL then i0i0Lj1l0("VM payload is truncated",0) end
end
local function Lji1I0l11Ll()
i101L1j01I(1)
local jiOI11lO1ojj1=jl0o1OioIIlo1()
I0I1oOiOj0l=I0I1oOiOj0l+1
return jiOI11lO1ojj1
end
local function j1i1Ljl0lo1()
i101L1j01I(2)
local jiOI11lO1ojj1=jl0o1OioIIlo1()
local LjljLLo1oOoii=jl0o1OioIIlo1()
I0I1oOiOj0l=I0I1oOiOj0l+2
return jiOI11lO1ojj1+LjljLLo1oOoii*256
end
local function j0OI1II()
i101L1j01I(4)
local jiOI11lO1ojj1=jl0o1OioIIlo1()
local LjljLLo1oOoii=jl0o1OioIIlo1()
local j1i0olOl=jl0o1OioIIlo1()
local IiOLjIo0=jl0o1OioIIlo1()
I0I1oOiOj0l=I0I1oOiOj0l+4
return jiOI11lO1ojj1+LjljLLo1oOoii*256+j1i0olOl*65536+IiOLjIo0*16777216
end
local function LOl1LI0joOOjij()
local jiOI11lO1ojj1=j0OI1II()
i101L1j01I(jiOI11lO1ojj1)
local LjljLLo1oOoii={}
for j1i0olOl=1,jiOI11lO1ojj1 do LjljLLo1oOoii[j1i0olOl]=I1j0iLIlIOjOLI(jl0o1OioIIlo1()) end
I0I1oOiOj0l=I0I1oOiOj0l+jiOI11lO1ojj1
return liOo0IiL1l(LjljLLo1oOoii)
end
local function l1ol10LOoi()
local jiOI11lO1ojj1=Lji1I0l11Ll()
local LjljLLo1oOoii=LOl1LI0joOOjij()
if jiOI11lO1ojj1==0 then return iLoj0IIOool(LjljLLo1oOoii)
elseif jiOI11lO1ojj1==1 then return LjljLLo1oOoii
elseif jiOI11lO1ojj1==2 then return 1/0
elseif jiOI11lO1ojj1==3 then return -1/0
else return 0/0 end
end
local function lj1Ij0j()
local LOi0lllLoLi1O={}
return function(IoojolL1jLIo,jiOI10I)
if jiOI10I~=nil then
LOi0lllLoLi1O[IoojolL1jLIo]=(jiOI10I+(IoojolL1jLIo[8]%65536)*1977+(ijI0oi1OII%65536))%65536
else
return (LOi0lllLoLi1O[IoojolL1jLIo]-(IoojolL1jLIo[8]%65536)*1977-(ijI0oi1OII%65536))%65536
end
end
end
local ijliiiIjII=lj1Ij0j()
local function ioIlO0(Ij1i0i)
if Ij1i0i>200 then i0i0Lj1l0("VM function nesting limit exceeded",0) end
local jojoOj=Lji1I0l11Ll()
local jiOI11lO1ojj1=Lji1I0l11Ll()
if jiOI11lO1ojj1>1 then i0i0Lj1l0("VM invalid function flags",0) end
local ioIiijjIjj=j0OI1II()
local jOoji0Ol=ioIiijjIjj%65536
local LjljLLo1oOoii=j1i1Ljl0lo1()
local IL1oIi110j={}
for j1i0olOl=1,LjljLLo1oOoii do local IoOll1=j1i1Ljl0lo1() IL1oIi110j[j1i0olOl]={IoOll1,LOl1LI0joOOjij()} end
local IiOLjIo0=j0OI1II()
i101L1j01I(IiOLjIo0*12)
local LLOoOI110={}
for j1i0olOl=1,IiOLjIo0 do
LLOoOI110[j1i0olOl]={j1i1Ljl0lo1(),j1i1Ljl0lo1(),j0OI1II(),j0OI1II()}
for L0o10i01Io1oI=1,4 do jOoji0Ol=(jOoji0Ol*131+LLOoOI110[j1i0olOl][L0o10i01Io1oI]%65536+L0o10i01Io1oI)%65536 end
end
local I0I1oOiOj0l=j1i1Ljl0lo1()
local I1oooo10lOLl1={}
for j1i0olOl=1,I0I1oOiOj0l do I1oooo10lOLl1[j1i0olOl]=ioIlO0(Ij1i0i+1) end
local i0lL000o=j1i1Ljl0lo1()
local ILo1j11o={}
for j1i0olOl=1,i0lL000o do ILo1j11o[j1i0olOl]={Lji1I0l11Ll(),j1i1Ljl0lo1()} end
local IoojolL1jLIo={jojoOj,jiOI11lO1ojj1,LLOoOI110,IL1oIi110j,I1oooo10lOLl1,ILo1j11o,{},ioIiijjIjj}
ijliiiIjII(IoojolL1jLIo,(ijI0oi1OII+17643+jOoji0Ol)%65536)
return IoojolL1jLIo
end
local function jjLo11l(jijio101Ijo,LILLliLiOIII0,IoOll1,jiOI10I)
if LILLliLiOIII0[IoOll1]~=nil then return LILLliLiOIII0[IoOll1] end
local I0iOOjl0ojOjO=jijio101Ijo[IoOll1]
local L1jOLIIO1Ioo=I0iOOjl0ojOjO[1]
local jOj01jii1=I0iOOjl0ojOjO[2]
local IoO0I1Ij=(jiOI10I+L1jOLIIO1Ioo*251+1)%65536
local ljlOOLl1io={}
for ljlOO0iOjijjIL=1,#jOj01jii1 do
IoO0I1Ij=(IoO0I1Ij*40503+12345)%65536
ljlOOLl1io[ljlOO0iOjijjIL]=I1j0iLIlIOjOLI((i1LoiL1iIOLli(jOj01jii1,ljlOO0iOjijjIL)-LloijIi0Oji0j1(IoO0I1Ij/256)%256-ljlOO0iOjijjIL*(jiOI10I%256))%256)
end
local jLiOiLij1iO=liOo0IiL1l(ljlOOLl1io)
if #jLiOiLij1iO<5 then i0i0Lj1l0("VM invalid constant",0) end
local IjiLi10l1lOi=i1LoiL1iIOLli(jLiOiLij1iO,1)
local jjjoIl0Loo=i1LoiL1iIOLli(jLiOiLij1iO,2)+i1LoiL1iIOLli(jLiOiLij1iO,3)*256+i1LoiL1iIOLli(jLiOiLij1iO,4)*65536+i1LoiL1iIOLli(jLiOiLij1iO,5)*16777216
if jjjoIl0Loo~=#jLiOiLij1iO-5 or IjiLi10l1lOi>4 then i0i0Lj1l0("VM invalid constant",0) end
local iLii01l110I=LlLoL1O0LloOL(jLiOiLij1iO,6,5+jjjoIl0Loo)
local LoiOlil11jl
if IjiLi10l1lOi==0 then LoiOlil11jl=iLoj0IIOool(iLii01l110I) elseif IjiLi10l1lOi==1 then LoiOlil11jl=iLii01l110I elseif IjiLi10l1lOi==2 then LoiOlil11jl=1/0 elseif IjiLi10l1lOi==3 then LoiOlil11jl=-1/0 else LoiOlil11jl=0/0 end
LILLliLiOIII0[IoOll1]=LoiOlil11jl
return LoiOlil11jl
end
local ilLOli={}
local jIj1Ili=j1i1Ljl0lo1()
for iioOL1l0=1,jIj1Ili do local jiOI11lO1ojj1=j1i1Ljl0lo1() local LjljLLo1oOoii=j1i1Ljl0lo1() ilLOli[jiOI11lO1ojj1]=LjljLLo1oOoii end
local iiLl1LL=ioIlO0(0)
if I0I1oOiOj0l~=#IL0oioI1oooOL+1 then i0i0Lj1l0("VM trailing payload data",0) end
IL0oioI1oooOL=nil
jl0o1OioIIlo1=nil
local liLojLO0jLO
local function j0OO0I(iiLl1LL,ILo1j11o)
return function(...) return liLojLO0jLO(iiLl1LL,ILo1j11o,j0oilLjl1(...)) end
end
liLojLO0jLO=function(iiLl1LL,ILo1j11o,L0LoOOo1OL)
local li0lll={}
local IlO0ll0=0
local jojoOj=iiLl1LL[1]
local iiIO1lL0ioL=L0LoOOo1OL.n
for jiOI11lO1ojj1=1,jojoOj do li0lll[jiOI11lO1ojj1-1]=L0LoOOo1OL[jiOI11lO1ojj1] end
local ILjOl1j1l,ioiLjI0o={},0
if iiLl1LL[2]==1 then ioiLjI0o=iiIO1lL0ioL-jojoOj; if ioiLjI0o<0 then ioiLjI0o=0 end; for jiOI11lO1ojj1=1,ioiLjI0o do ILjOl1j1l[jiOI11lO1ojj1]=L0LoOOo1OL[jojoOj+jiOI11lO1ojj1] end end
local LLOoOI110,IL1oIi110j,I1oooo10lOLl1=iiLl1LL[3],iiLl1LL[4],iiLl1LL[5]
local IiIljl1=iiLl1LL[7]
local Il1l100=1
local i0lL000o=0
while true do
local I1iil1LO1=LLOoOI110[Il1l100]
if I1iil1LO1==nil then i0i0Lj1l0("VM invalid instruction address",0) end
local jlijlloj=(iiLl1LL[8]+Il1l100*65599)%4294967296
Il1l100=Il1l100+1
jlijlloj=(jlijlloj*1664525+1013904223)%4294967296
local i1io0LLj1il=(I1iil1LO1[1]-jlijlloj)%65536
jlijlloj=(jlijlloj*1664525+1013904223)%4294967296
local jiOI11lO1ojj1=(I1iil1LO1[2]-jlijlloj)%65536
jlijlloj=(jlijlloj*1664525+1013904223)%4294967296
local LjljLLo1oOoii=(I1iil1LO1[3]-jlijlloj)%4294967296
jlijlloj=(jlijlloj*1664525+1013904223)%4294967296
local j1i0olOl=(I1iil1LO1[4]-jlijlloj)%4294967296
local IiOLjIo0=ilLOli[i1io0LLj1il]
if (IiOLjIo0*IiOLjIo0+IiOLjIo0)%2==1 then IlO0ll0=IlO0ll0-1 end
if (Il1l100*(Il1l100+1)*(Il1l100+2))%3~=0 then IlO0ll0=IlO0ll0-3 end
if (Il1l100*Il1l100+Il1l100)%2~=0 then IlO0ll0=IlO0ll0+8 end
if IiOLjIo0==14 then
local I0iOOjl0ojOjO,L1jOLIIO1Ioo=li0lll[LjljLLo1oOoii],li0lll[j1i0olOl];li0lll[jiOI11lO1ojj1]=(I0iOOjl0ojOjO>=L1jOLIIO1Ioo)
elseif IiOLjIo0==44 then
local I0iOOjl0ojOjO,L1jOLIIO1Ioo=li0lll[LjljLLo1oOoii],li0lll[j1i0olOl];li0lll[jiOI11lO1ojj1]=I0iOOjl0ojOjO//L1jOLIIO1Ioo
elseif IiOLjIo0==6 then
li0lll[jiOI11lO1ojj1]=not li0lll[LjljLLo1oOoii]
elseif IiOLjIo0==30 then
ILo1j11o[LjljLLo1oOoii+1][1]=li0lll[jiOI11lO1ojj1]
elseif IiOLjIo0==34 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]
elseif IiOLjIo0==18 then
local L1jOLIIO1Ioo=I1oooo10lOLl1[LjljLLo1oOoii+1]
local IoO0I1Ij={}
local ljlOOLl1io=L1jOLIIO1Ioo[6]
for I0iOOjl0ojOjO=1,#ljlOOLl1io do
local ljlOO0iOjijjIL=ljlOOLl1io[I0iOOjl0ojOjO]
if ljlOO0iOjijjIL[1]==1 then IoO0I1Ij[I0iOOjl0ojOjO]=li0lll[ljlOO0iOjijjIL[2]] else IoO0I1Ij[I0iOOjl0ojOjO]=ILo1j11o[ljlOO0iOjijjIL[2]+1] end
end
li0lll[jiOI11lO1ojj1]=j0OO0I(L1jOLIIO1Ioo,IoO0I1Ij)
elseif IiOLjIo0==36 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii][li0lll[j1i0olOl]]
elseif IiOLjIo0==17 then
li0lll[jiOI11lO1ojj1]={}
elseif IiOLjIo0==37 then
li0lll[jiOI11lO1ojj1]=-li0lll[LjljLLo1oOoii]
elseif IiOLjIo0==8 then
li0lll[jiOI11lO1ojj1]=(li0lll[LjljLLo1oOoii]==li0lll[j1i0olOl])
elseif IiOLjIo0==42 then
local I0iOOjl0ojOjO,L1jOLIIO1Ioo=li0lll[LjljLLo1oOoii],li0lll[j1i0olOl];li0lll[jiOI11lO1ojj1]=(I0iOOjl0ojOjO<=L1jOLIIO1Ioo)
elseif IiOLjIo0==24 then
if (not not li0lll[jiOI11lO1ojj1])==(LjljLLo1oOoii~=0) then Il1l100=j1i0olOl+1 end
elseif IiOLjIo0==27 then
li0lll[jiOI11lO1ojj1][li0lll[LjljLLo1oOoii]]=li0lll[j1i0olOl]
elseif IiOLjIo0==5 then
jO10OOIIi[jjLo11l(IL1oIi110j,IiIljl1,LjljLLo1oOoii+1,ijliiiIjII(iiLl1LL))]=li0lll[jiOI11lO1ojj1]
elseif IiOLjIo0==40 then
local L1jOLIIO1Ioo=li0lll[jiOI11lO1ojj1]
local jOj01jii1
if LjljLLo1oOoii==0 then jOj01jii1=i0lL000o-jiOI11lO1ojj1-1 else jOj01jii1=LjljLLo1oOoii-1 end
local IoO0I1Ij={}
for I0iOOjl0ojOjO=1,jOj01jii1 do IoO0I1Ij[I0iOOjl0ojOjO]=li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO] end
local ljlOOLl1io=j0oilLjl1(L1jOLIIO1Ioo(Lololi1(IoO0I1Ij,1,jOj01jii1)))
if j1i0olOl==0 then
local ljlOO0iOjijjIL=ljlOOLl1io.n
for I0iOOjl0ojOjO=1,ljlOO0iOjijjIL do li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO-1]=ljlOOLl1io[I0iOOjl0ojOjO] end
i0lL000o=jiOI11lO1ojj1+ljlOO0iOjijjIL
else
for I0iOOjl0ojOjO=1,j1i0olOl-1 do li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO-1]=ljlOOLl1io[I0iOOjl0ojOjO] end
end
elseif IiOLjIo0==33 then
IlO0ll0=(IlO0ll0+LjljLLo1oOoii)%(j1i0olOl+1)
elseif IiOLjIo0==26 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]%li0lll[j1i0olOl]
elseif IiOLjIo0==39 then
local I0iOOjl0ojOjO,L1jOLIIO1Ioo=li0lll[LjljLLo1oOoii],li0lll[j1i0olOl];li0lll[jiOI11lO1ojj1]=(I0iOOjl0ojOjO<L1jOLIIO1Ioo)
elseif IiOLjIo0==12 then
for I0iOOjl0ojOjO=jiOI11lO1ojj1,jiOI11lO1ojj1+LjljLLo1oOoii do li0lll[I0iOOjl0ojOjO]=nil end
elseif IiOLjIo0==43 then
li0lll[jiOI11lO1ojj1]=(li0lll[LjljLLo1oOoii]~=li0lll[j1i0olOl])
elseif IiOLjIo0==7 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]..li0lll[j1i0olOl]
elseif IiOLjIo0==19 then
local L1jOLIIO1Ioo=li0lll[jiOI11lO1ojj1]
local jLiOiLij1iO=li0lll[jiOI11lO1ojj1+1]
local IjiLi10l1lOi=li0lll[jiOI11lO1ojj1+2]
local ljlOOLl1io=j0oilLjl1(L1jOLIIO1Ioo(jLiOiLij1iO,IjiLi10l1lOi))
local ljlOO0iOjijjIL=ljlOOLl1io[1]
if ljlOO0iOjijjIL~=nil then
li0lll[jiOI11lO1ojj1+2]=ljlOO0iOjijjIL
for I0iOOjl0ojOjO=1,LjljLLo1oOoii do li0lll[jiOI11lO1ojj1+3+I0iOOjl0ojOjO-1]=ljlOOLl1io[I0iOOjl0ojOjO] end
Il1l100=j1i0olOl+1
end
elseif IiOLjIo0==15 then
li0lll[jiOI11lO1ojj1]=li0lll[jiOI11lO1ojj1]+li0lll[jiOI11lO1ojj1+2]
local L1jOLIIO1Ioo=li0lll[jiOI11lO1ojj1+2]
local jOj01jii1
if L1jOLIIO1Ioo>0 then jOj01jii1=li0lll[jiOI11lO1ojj1]<=li0lll[jiOI11lO1ojj1+1] else jOj01jii1=li0lll[jiOI11lO1ojj1]>=li0lll[jiOI11lO1ojj1+1] end
if jOj01jii1 then li0lll[jiOI11lO1ojj1+3]=li0lll[jiOI11lO1ojj1]; Il1l100=LjljLLo1oOoii+1 end
elseif IiOLjIo0==41 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]/li0lll[j1i0olOl]
elseif IiOLjIo0==4 then
li0lll[jiOI11lO1ojj1]=#li0lll[LjljLLo1oOoii]
elseif IiOLjIo0==9 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]^li0lll[j1i0olOl]
elseif IiOLjIo0==31 then
local jOj01jii1
if LjljLLo1oOoii==0 then jOj01jii1=i0lL000o-jiOI11lO1ojj1 else jOj01jii1=LjljLLo1oOoii-1 end
local IoO0I1Ij={}
for I0iOOjl0ojOjO=1,jOj01jii1 do IoO0I1Ij[I0iOOjl0ojOjO]=li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO-1] end
return Lololi1(IoO0I1Ij,1,jOj01jii1)
elseif IiOLjIo0==1 then
if LjljLLo1oOoii==0 then
for I0iOOjl0ojOjO=1,ioiLjI0o do li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO-1]=ILjOl1j1l[I0iOOjl0ojOjO] end
i0lL000o=jiOI11lO1ojj1+ioiLjI0o
else
for I0iOOjl0ojOjO=1,LjljLLo1oOoii-1 do li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO-1]=ILjOl1j1l[I0iOOjl0ojOjO] end
end
elseif IiOLjIo0==22 then
local I0iOOjl0ojOjO=jjLo11l(IL1oIi110j,IiIljl1,LjljLLo1oOoii+1,ijliiiIjII(iiLl1LL));li0lll[jiOI11lO1ojj1]=jO10OOIIi[I0iOOjl0ojOjO]
elseif IiOLjIo0==28 then
Il1l100=LjljLLo1oOoii+1
elseif IiOLjIo0==11 then
li0lll[jiOI11lO1ojj1]={li0lll[LjljLLo1oOoii]}
elseif IiOLjIo0==13 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii][1]
elseif IiOLjIo0==21 then
li0lll[jiOI11lO1ojj1]=(LjljLLo1oOoii~=0)
elseif IiOLjIo0==16 then
li0lll[jiOI11lO1ojj1]=jjLo11l(IL1oIi110j,IiIljl1,LjljLLo1oOoii+1,ijliiiIjII(iiLl1LL))
elseif IiOLjIo0==25 then
local I0iOOjl0ojOjO=li0lll[jiOI11lO1ojj1]
if I1LoOoLi10l1O(I0iOOjl0ojOjO)~=j0iio1ILLoL then
local L1jOLIIO1Ioo=ii0llil(I0iOOjl0ojOjO)
if L1jOLIIO1Ioo~=nil and I1LoOoLi10l1O(L1jOLIIO1Ioo)~=jOOI0oOi0lL then i0i0Lj1l0("Protected iterator metatables require an explicit iterator function",0) end
local jOj01jii1=L1jOLIIO1Ioo and IolLj11oLo1ooo(L1jOLIIO1Ioo,iOI11IoOo110jI)
if jOj01jii1~=nil then
li0lll[jiOI11lO1ojj1],li0lll[jiOI11lO1ojj1+1],li0lll[jiOI11lO1ojj1+2]=jOj01jii1(I0iOOjl0ojOjO)
elseif I1LoOoLi10l1O(I0iOOjl0ojOjO)==jOOI0oOi0lL and (L1jOLIIO1Ioo==nil or IolLj11oLo1ooo(L1jOLIIO1Ioo,lOIloOoo)==nil) then
li0lll[jiOI11lO1ojj1],li0lll[jiOI11lO1ojj1+1],li0lll[jiOI11lO1ojj1+2]=Io0OIj1OoOOLO,I0iOOjl0ojOjO,nil
end
end
elseif IiOLjIo0==10 then
li0lll[jiOI11lO1ojj1+1]=li0lll[LjljLLo1oOoii]; li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii][li0lll[j1i0olOl]]
elseif IiOLjIo0==38 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]*li0lll[j1i0olOl]
elseif IiOLjIo0==35 then
li0lll[LjljLLo1oOoii][1]=li0lll[jiOI11lO1ojj1]
elseif IiOLjIo0==29 then
li0lll[jiOI11lO1ojj1]=ILo1j11o[LjljLLo1oOoii+1][1]
elseif IiOLjIo0==2 then
li0lll[jiOI11lO1ojj1]=(li0lll[LjljLLo1oOoii]>li0lll[j1i0olOl])
elseif IiOLjIo0==23 then
li0lll[jiOI11lO1ojj1]=li0lll[LjljLLo1oOoii]-li0lll[j1i0olOl]
elseif IiOLjIo0==20 then
local I0iOOjl0ojOjO,L1jOLIIO1Ioo=li0lll[LjljLLo1oOoii],li0lll[j1i0olOl];li0lll[jiOI11lO1ojj1]=I0iOOjl0ojOjO+L1jOLIIO1Ioo
elseif IiOLjIo0==32 then
local jOj01jii1
if LjljLLo1oOoii==0 then jOj01jii1=i0lL000o-jiOI11lO1ojj1-1 else jOj01jii1=LjljLLo1oOoii end
local L1jOLIIO1Ioo=li0lll[jiOI11lO1ojj1]
for I0iOOjl0ojOjO=1,jOj01jii1 do L1jOLIIO1Ioo[j1i0olOl+I0iOOjl0ojOjO]=li0lll[jiOI11lO1ojj1+I0iOOjl0ojOjO] end
elseif IiOLjIo0==3 then
for I0iOOjl0ojOjO=jiOI11lO1ojj1,jiOI11lO1ojj1+2 do
li0lll[I0iOOjl0ojOjO]=iLoj0IIOool(li0lll[I0iOOjl0ojOjO])
if li0lll[I0iOOjl0ojOjO]==nil then i0i0Lj1l0("Numeric for bounds and step must be numbers",0) end
end
local L1jOLIIO1Ioo=li0lll[jiOI11lO1ojj1+2]
local jOj01jii1
if L1jOLIIO1Ioo>0 then jOj01jii1=li0lll[jiOI11lO1ojj1]<=li0lll[jiOI11lO1ojj1+1] else jOj01jii1=li0lll[jiOI11lO1ojj1]>=li0lll[jiOI11lO1ojj1+1] end
if jOj01jii1 then li0lll[jiOI11lO1ojj1+3]=li0lll[jiOI11lO1ojj1] else Il1l100=LjljLLo1oOoii+1 end
else i0i0Lj1l0() end
end
return IlO0ll0
end
return liLojLO0jLO(iiLl1LL,{},j0oilLjl1(...))
