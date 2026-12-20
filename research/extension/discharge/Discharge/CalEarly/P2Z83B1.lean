import Discharge.CalEarly.P2Z83D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z83B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z83D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14884172526469⟩,⟨false,14886252170645⟩⟩
private def halfA : Iv := ⟨⟨false,3801116923454⟩,⟨false,3801164980566⟩⟩
private def midB : Iv := ⟨⟨false,22700879737609⟩,⟨false,22703075649769⟩⟩
private def halfB : Iv := ⟨⟨false,4015590287682⟩,⟨false,4015658498563⟩⟩
private def midDiff : Iv := ⟨⟨true,7816823479127⟩,⟨true,7816707211138⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893343812112⟩,⟨true,3893280184426⟩⟩,
    ⟨⟨false,129444212912⟩,⟨false,129444645444⟩⟩, ⟨⟨false,827769978⟩,⟨false,827868079⟩⟩,
    ⟨⟨true,15623107⟩,⟨true,15622075⟩⟩, ⟨⟨true,779470⟩,⟨true,779401⟩⟩,
    ⟨⟨false,14832⟩,⟨false,14837⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893281917061⟩,⟨false,3893342111931⟩⟩,
    ⟨⟨false,132055241201⟩,⟨false,132056240093⟩⟩, ⟨⟨false,1180460081⟩,⟨false,1180557973⟩⟩,
    ⟨⟨true,13612727⟩,⟨true,13612585⟩⟩, ⟨⟨true,1048516⟩,⟨true,1048417⟩⟩,
    ⟨⟨false,10888⟩,⟨false,10892⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1182628321925⟩,⟨false,1182966041553⟩⟩, [
        ⟨⟨false,1176268901453⟩,⟨false,1176610784550⟩⟩,
        ⟨⟨true,121803889686⟩,⟨true,121691755065⟩⟩,
        ⟨⟨false,12669484721⟩,⟨false,12689711073⟩⟩, ⟨⟨true,1330225004⟩,⟨true,1327151793⟩⟩,
        ⟨⟨false,139846218⟩,⟨false,140276846⟩⟩, ⟨⟨true,14877382⟩,⟨true,14819746⟩⟩,
        ⟨⟨false,1578949⟩,⟨false,1586474⟩⟩, ⟨⟨true,170061⟩,⟨true,169078⟩⟩,
        ⟨⟨false,18178⟩,⟨false,18334⟩⟩, ⟨⟨true,2002⟩,⟨true,1944⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1182628321925⟩,⟨false,1182966041553⟩⟩,
        ⟨⟨true,122470116302⟩,⟨true,122357935451⟩⟩,
        ⟨⟨false,12739684335⟩,⟨false,12759969326⟩⟩, ⟨⟨true,1337676626⟩,⟨true,1334591196⟩⟩,
        ⟨⟨false,140638872⟩,⟨false,141071474⟩⟩, ⟨⟨true,14962560⟩,⟨true,14904634⟩⟩,
        ⟨⟨false,1588090⟩,⟨false,1595646⟩⟩, ⟨⟨true,171053⟩,⟨true,170064⟩⟩,
        ⟨⟨false,18285⟩,⟨false,18439⟩⟩, ⟨⟨true,2018⟩,⟨true,1955⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1993470901973⟩,⟨false,1993988524211⟩⟩, [
        ⟨⟨false,1984822067546⟩,⟨false,1985346208085⟩⟩,
        ⟨⟨true,182253808513⟩,⟨true,182074885525⟩⟩,
        ⟨⟨false,17234472056⟩,⟨false,17264130703⟩⟩, ⟨⟨true,1680456124⟩,⟨true,1676298921⟩⟩,
        ⟨⟨false,166842443⟩,⟨false,167387054⟩⟩, ⟨⟨true,16997326⟩,⟨true,16928238⟩⟩,
        ⟨⟨false,1745144⟩,⟨false,1753816⟩⟩, ⟨⟨true,183395⟩,⟨true,182275⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19426⟩⟩, ⟨⟨true,2111⟩,⟨true,2004⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1993470901973⟩,⟨false,1993988524211⟩⟩,
        ⟨⟨true,183095146477⟩,⟨true,182916172542⟩⟩,
        ⟨⟨false,17318211317⟩,⟨false,17347944224⟩⟩, ⟨⟨true,1688967761⟩,⟨true,1684795846⟩⟩,
        ⟨⟨false,167718459⟩,⟨false,168265351⟩⟩, ⟨⟨true,17089166⟩,⟨true,17019754⟩⟩,
        ⟨⟨false,1754818⟩,⟨false,1763521⟩⟩, ⟨⟨true,184435⟩,⟨true,183303⟩⟩,
        ⟨⟨false,19325⟩,⟨false,19534⟩⟩, ⟨⟨true,2127⟩,⟨true,2015⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2533081217998⟩,⟨false,2533684511875⟩⟩, [
        ⟨⟨false,2523848828439⟩,⟨false,2524459644084⟩⟩,
        ⟨⟨true,206930024310⟩,⟨true,206711371117⟩⟩,
        ⟨⟨false,18397987365⟩,⟨false,18431414655⟩⟩, ⟨⟨true,1737299479⟩,⟨true,1732857857⟩⟩,
        ⟨⟨false,169660684⟩,⟨false,170224999⟩⟩, ⟨⟨true,17142035⟩,⟨true,17071604⟩⟩,
        ⟨⟨false,1752550⟩,⟨false,1761340⟩⟩, ⟨⟨true,183814⟩,⟨true,182642⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19474⟩⟩, ⟨⟨true,2143⟩,⟨true,1988⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2533081217998⟩,⟨false,2533684511875⟩⟩,
        ⟨⟨true,207799733002⟩,⟨true,207581024484⟩⟩,
        ⟨⟨false,18483140080⟩,⟨false,18516644675⟩⟩, ⟨⟨true,1745883342⟩,⟨true,1741426691⟩⟩,
        ⟨⟨false,170540421⟩,⟨false,171107041⟩⟩, ⟨⟨true,17234070⟩,⟨true,17163317⟩⟩,
        ⟨⟨false,1762235⟩,⟨false,1771055⟩⟩, ⟨⟨true,184855⟩,⟨true,183670⟩⟩,
        ⟨⟨false,19325⟩,⟨false,19582⟩⟩, ⟨⟨true,2159⟩,⟨true,1999⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2881642646833⟩,⟨false,2882279489908⟩⟩, [
        ⟨⟨false,2872350001423⟩,⟨false,2872994553871⟩⟩,
        ⟨⟨true,212716386044⟩,⟨true,212473848295⟩⟩,
        ⟨⟨false,18517800675⟩,⟨false,18552215704⟩⟩, ⟨⟨true,1740093571⟩,⟨true,1735616847⟩⟩,
        ⟨⟨false,169727889⟩,⟨false,170293449⟩⟩, ⟨⟨true,17143795⟩,⟨true,17073285⟩⟩,
        ⟨⟨false,1752573⟩,⟨false,1761413⟩⟩, ⟨⟨true,183846⟩,⟨true,182626⟩⟩,
        ⟨⟨false,19199⟩,⟨false,19506⟩⟩, ⟨⟨true,2175⟩,⟨true,1972⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2881642646833⟩,⟨false,2882279489908⟩⟩,
        ⟨⟨true,213587484613⟩,⟨true,213344888737⟩⟩,
        ⟨⟨false,18602987182⟩,⟨false,18637479767⟩⟩, ⟨⟨true,1748678299⟩,⟨true,1744186534⟩⟩,
        ⟨⟨false,170607648⟩,⟨false,171175513⟩⟩, ⟨⟨true,17235831⟩,⟨true,17164998⟩⟩,
        ⟨⟨false,1762258⟩,⟨false,1771128⟩⟩, ⟨⟨true,184887⟩,⟨true,183654⟩⟩,
        ⟨⟨false,19309⟩,⟨false,19614⟩⟩, ⟨⟨true,2191⟩,⟨true,1983⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3100176878958⟩,⟨false,3100835594426⟩⟩, [
        ⟨⟨false,3090858475980⟩,⟨false,3091525027690⟩⟩,
        ⟨⟨true,209928329662⟩,⟨true,209671108304⟩⟩,
        ⟨⟨false,18568978026⟩,⟨false,18603802752⟩⟩, ⟨⟨true,1739020619⟩,⟨true,1734530839⟩⟩,
        ⟨⟨false,169752051⟩,⟨false,170318064⟩⟩, ⟨⟨true,17143243⟩,⟨true,17072677⟩⟩,
        ⟨⟨false,1752567⟩,⟨false,1761456⟩⟩, ⟨⟨true,183862⟩,⟨true,182594⟩⟩,
        ⟨⟨false,19183⟩,⟨false,19538⟩⟩, ⟨⟨true,2191⟩,⟨true,1940⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3100176878958⟩,⟨false,3100835594426⟩⟩,
        ⟨⟨true,210798886759⟩,⟨true,210541610607⟩⟩,
        ⟨⟨false,18654176698⟩,⟨false,18689079038⟩⟩, ⟨⟨true,1747605058⟩,⟨true,1743100237⟩⟩,
        ⟨⟨false,170631817⟩,⟨false,171200136⟩⟩, ⟨⟨true,17235279⟩,⟨true,17164390⟩⟩,
        ⟨⟨false,1762252⟩,⟨false,1771171⟩⟩, ⟨⟨true,184903⟩,⟨true,183622⟩⟩,
        ⟨⟨false,19293⟩,⟨false,19646⟩⟩, ⟨⟨true,2207⟩,⟨true,1951⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3233160494970⟩,⟨false,3233843390909⟩⟩, [
        ⟨⟨false,3223717970286⟩,⟨false,3224409026467⟩⟩,
        ⟨⟨true,204307324668⟩,⟨true,204040835008⟩⟩,
        ⟨⟨false,18816410155⟩,⟨false,18851942393⟩⟩, ⟨⟨true,1727726085⟩,⟨true,1723187636⟩⟩,
        ⟨⟨false,170284435⟩,⟨false,170853716⟩⟩, ⟨⟨true,17117460⟩,⟨true,17046653⟩⟩,
        ⟨⟨false,1753824⟩,⟨false,1762773⟩⟩, ⟨⟨true,183821⟩,⟨true,182504⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19570⟩⟩, ⟨⟨true,2207⟩,⟨true,1908⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3233160494970⟩,⟨false,3233843390909⟩⟩,
        ⟨⟨true,205172214882⟩,⟨true,204905678865⟩⟩,
        ⟨⟨false,18901876069⟩,⟨false,18937485774⟩⟩, ⟨⟨true,1736297581⟩,⟨true,1731744057⟩⟩,
        ⟨⟨false,171164845⟩,⟨false,171736432⟩⟩, ⟨⟨true,17209464⟩,⟨true,17138334⟩⟩,
        ⟨⟨false,1763510⟩,⟨false,1772489⟩⟩, ⟨⟨true,184862⟩,⟨true,183532⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19678⟩⟩, ⟨⟨true,2223⟩,⟨true,1919⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3311707907800⟩,⟨false,3312411614141⟩⟩, [
        ⟨⟨false,3302058626530⟩,⟨false,3302770805020⟩⟩,
        ⟨⟨true,198663927416⟩,⟨true,198391474983⟩⟩,
        ⟨⟨false,19228648389⟩,⟨false,19264958227⟩⟩, ⟨⟨true,1697196132⟩,⟨true,1692577859⟩⟩,
        ⟨⟨false,172575333⟩,⟨false,173152698⟩⟩, ⟨⟨true,16943408⟩,⟨true,16871775⟩⟩,
        ⟨⟨false,1767191⟩,⟨false,1776250⟩⟩, ⟨⟨true,182804⟩,⟨true,181435⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19677⟩⟩, ⟨⟨true,2222⟩,⟨true,1875⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3311707907800⟩,⟨false,3312411614141⟩⟩,
        ⟨⟨true,199513506280⟩,⟨true,199241016689⟩⟩,
        ⟨⟨false,19315263448⟩,⟨false,19351650759⟩⟩, ⟨⟨true,1705680299⟩,⟨true,1701046884⟩⟩,
        ⟨⟨false,173462458⟩,⟨false,174042141⟩⟩, ⟨⟨true,17034890⟩,⟨true,16962932⟩⟩,
        ⟨⟨false,1776915⟩,⟨false,1786006⟩⟩, ⟨⟨true,183842⟩,⟨true,182459⟩⟩,
        ⟨⟨false,19336⟩,⟨false,19785⟩⟩, ⟨⟨true,2238⟩,⟨true,1886⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3356739848883⟩,⟨false,3357459290280⟩⟩, [
        ⟨⟨false,3346855260477⟩,⟨false,3347583397149⟩⟩,
        ⟨⟨true,194097385374⟩,⟨true,193821057893⟩⟩,
        ⟨⟨false,19697429336⟩,⟨false,19734429097⟩⟩, ⟨⟨true,1648731994⟩,⟨true,1644014928⟩⟩,
        ⟨⟨false,177620734⟩,⟨false,178211075⟩⟩, ⟨⟨true,16414609⟩,⟨true,16341247⟩⟩,
        ⟨⟨false,1822968⟩,⟨false,1832274⟩⟩, ⟨⟨true,176903⟩,⟨true,175460⟩⟩,
        ⟨⟨false,19836⟩,⟨false,20337⟩⟩, ⟨⟨true,2177⟩,⟨true,1781⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3356739848883⟩,⟨false,3357459290280⟩⟩,
        ⟨⟨true,194922637738⟩,⟨true,194646279924⟩⟩,
        ⟨⟨false,19786577022⟩,⟨false,19823654887⟩⟩, ⟨⟨true,1656950678⟩,⟨true,1652218288⟩⟩,
        ⟨⟨false,178535872⟩,⟨false,179128562⟩⟩, ⟨⟨true,16503120⟩,⟨true,16429420⟩⟩,
        ⟨⟨false,1833009⟩,⟨false,1842349⟩⟩, ⟨⟨true,177908⟩,⟨true,176452⟩⟩,
        ⟨⟨false,19949⟩,⟨false,20449⟩⟩, ⟨⟨true,2192⟩,⟨true,1791⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3186082269419⟩,⟨false,3187448350551⟩⟩, [
        ⟨⟨false,3168116433641⟩,⟨false,3169488779999⟩⟩,
        ⟨⟨true,336070731414⟩,⟨true,335709488193⟩⟩,
        ⟨⟨false,35790012419⟩,⟨false,35853122138⟩⟩, ⟨⟨true,3847553620⟩,⟨true,3837977255⟩⟩,
        ⟨⟨false,413884421⟩,⟨false,415238578⟩⟩, ⟨⟨true,45055773⟩,⟨true,44872052⟩⟩,
        ⟨⟨false,4889552⟩,⟨false,4913850⟩⟩, ⟨⟨true,538514⟩,⟨true,535331⟩⟩,
        ⟨⟨false,58859⟩,⟨false,59298⟩⟩, ⟨⟨true,6575⟩,⟨true,6483⟩⟩,
        ⟨⟨false,696⟩,⟨false,751⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3186082269419⟩,⟨false,3187448350551⟩⟩,
        ⟨⟨true,337998113953⟩,⟨true,337636132798⟩⟩,
        ⟨⟨false,35997786757⟩,⟨false,36061136898⟩⟩, ⟨⟨true,3870125042⟩,⟨true,3860504203⟩⟩,
        ⟨⟨false,416339189⟩,⟨false,417700306⟩⟩, ⟨⟨true,45325552⟩,⟨true,45140825⟩⟩,
        ⟨⟨false,4919116⟩,⟨false,4943547⟩⟩, ⟨⟨true,541794⟩,⟨true,538599⟩⟩,
        ⟨⟨false,59219⟩,⟨false,59662⟩⟩, ⟨⟨true,6614⟩,⟨true,6525⟩⟩,
        ⟨⟨false,701⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4845691746895⟩,⟨false,4847651468142⟩⟩, [
        ⟨⟨false,4822767203244⟩,⟨false,4824736458523⟩⟩,
        ⟨⟨true,463392575738⟩,⟨true,462871860207⟩⟩,
        ⟨⟨false,45677664212⟩,⟨false,45762796034⟩⟩, ⟨⟨true,4627436014⟩,⟨true,4615310377⟩⟩,
        ⟨⟨false,475623966⟩,⟨false,477250489⟩⟩, ⟨⟨true,50033645⟩,⟨true,49822058⟩⟩,
        ⟨⟨false,5289830⟩,⟨false,5316930⟩⟩, ⟨⟨true,571426⟩,⟨true,567939⟩⟩,
        ⟨⟨false,61517⟩,⟨false,62023⟩⟩, ⟨⟨true,6822⟩,⟨true,6679⟩⟩,
        ⟨⟨false,693⟩,⟨false,796⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4845691746895⟩,⟨false,4847651468142⟩⟩,
        ⟨⟨true,465709960925⟩,⟨true,465188351756⟩⟩,
        ⟨⟨false,45916402945⟩,⟨false,46001822587⟩⟩, ⟨⟨true,4652496897⟩,⟨true,4640319993⟩⟩,
        ⟨⟨false,478279508⟩,⟨false,479913794⟩⟩, ⟨⟨true,50319878⟩,⟨true,50107196⟩⟩,
        ⟨⟨false,5320737⟩,⟨false,5347981⟩⟩, ⟨⟨true,574816⟩,⟨true,571317⟩⟩,
        ⟨⟨false,61888⟩,⟨false,62395⟩⟩, ⟨⟨true,6863⟩,⟨true,6722⟩⟩,
        ⟨⟨false,698⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5681894795474⟩,⟨false,5684094818949⟩⟩, [
        ⟨⟨false,5657997201605⟩,⟨false,5660207929081⟩⟩,
        ⟨⟨true,503102363493⟩,⟨true,502512326717⟩⟩,
        ⟨⟨false,47618052125⟩,⟨false,47709749619⟩⟩, ⟨⟨true,4725512818⟩,⟨true,4712881207⟩⟩,
        ⟨⟨false,480643708⟩,⟨false,482306186⟩⟩, ⟨⟨true,50299355⟩,⟨true,50085285⟩⟩,
        ⟨⟨false,5303841⟩,⟨false,5331135⟩⟩, ⟨⟨true,572217⟩,⟨true,568676⟩⟩,
        ⟨⟨false,61537⟩,⟨false,62091⟩⟩, ⟨⟨true,6854⟩,⟨true,6663⟩⟩,
        ⟨⟨false,677⟩,⟨false,828⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5681894795474⟩,⟨false,5684094818949⟩⟩,
        ⟨⟨true,505468709472⟩,⟨true,504877747304⟩⟩,
        ⟨⟨false,47859308152⟩,⟨false,47951300106⟩⟩, ⟨⟨true,4750706345⟩,⟨true,4738022836⟩⟩,
        ⟨⟨false,483306286⟩,⟨false,484976574⟩⟩, ⟨⟨true,50585970⟩,⟨true,50370805⟩⟩,
        ⟨⟨false,5334767⟩,⟨false,5362205⟩⟩, ⟨⟨true,575607⟩,⟨true,572055⟩⟩,
        ⟨⟨false,61908⟩,⟨false,62463⟩⟩, ⟨⟨true,6895⟩,⟨true,6706⟩⟩,
        ⟨⟨false,682⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6089438715048⟩,⟨false,6091727496735⟩⟩, [
        ⟨⟨false,6065461550462⟩,⟨false,6067761208799⟩⟩,
        ⟨⟨true,510383384305⟩,⟨true,509763287888⟩⟩,
        ⟨⟨false,47776345234⟩,⟨false,47869345884⟩⟩, ⟨⟨true,4729354477⟩,⟨true,4716674463⟩⟩,
        ⟨⟨false,480739457⟩,⟨false,482403703⟩⟩, ⟨⟨true,50301938⟩,⟨true,50087767⟩⟩,
        ⟨⟨false,5303888⟩,⟨false,5331230⟩⟩, ⟨⟨true,572249⟩,⟨true,568660⟩⟩,
        ⟨⟨false,61521⟩,⟨false,62123⟩⟩, ⟨⟨true,6886⟩,⟨true,6647⟩⟩,
        ⟨⟨false,661⟩,⟨false,860⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6089438715048⟩,⟨false,6091727496735⟩⟩,
        ⟨⟨true,512751641985⟩,⟨true,512130614847⟩⟩,
        ⟨⟨false,48017649386⟩,⟨false,48110944893⟩⟩, ⟨⟨true,4754549278⟩,⟨true,4741817348⟩⟩,
        ⟨⟨false,483402068⟩,⟨false,485074125⟩⟩, ⟨⟨true,50588553⟩,⟨true,50373287⟩⟩,
        ⟨⟨false,5334814⟩,⟨false,5362300⟩⟩, ⟨⟨true,575639⟩,⟨true,572039⟩⟩,
        ⟨⟨false,61892⟩,⟨false,62495⟩⟩, ⟨⟨true,6927⟩,⟨true,6690⟩⟩,
        ⟨⟨false,666⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6281560897179⟩,⟨false,6283892732422⟩⟩, [
        ⟨⟨false,6257562565064⟩,⟨false,6259905383885⟩⟩,
        ⟨⟨true,508064356617⟩,⟨true,507431001806⟩⟩,
        ⟨⟨false,47818405742⟩,⟨false,47911731676⟩⟩, ⟨⟨true,4728475188⟩,⟨true,4715785008⟩⟩,
        ⟨⟨false,480759302⟩,⟨false,482423907⟩⟩, ⟨⟨true,50301488⟩,⟨true,50087264⟩⟩,
        ⟨⟨false,5303880⟩,⟨false,5331270⟩⟩, ⟨⟨true,572266⟩,⟨true,568629⟩⟩,
        ⟨⟨false,61505⟩,⟨false,62155⟩⟩, ⟨⟨true,6903⟩,⟨true,6616⟩⟩,
        ⟨⟨false,645⟩,⟨false,892⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6281560897179⟩,⟨false,6283892732422⟩⟩,
        ⟨⟨true,510432170786⟩,⟨true,509797887794⟩⟩,
        ⟨⟨false,48059719901⟩,⟨false,48153340704⟩⟩, ⟨⟨true,4753669750⟩,⟨true,4740927657⟩⟩,
        ⟨⟨false,483421918⟩,⟨false,485094334⟩⟩, ⟨⟨true,50588103⟩,⟨true,50372783⟩⟩,
        ⟨⟨false,5334806⟩,⟨false,5362340⟩⟩, ⟨⟨true,575656⟩,⟨true,572008⟩⟩,
        ⟨⟨false,61876⟩,⟨false,62527⟩⟩, ⟨⟨true,6944⟩,⟨true,6659⟩⟩,
        ⟨⟨false,650⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6369163323957⟩,⟨false,6371523924417⟩⟩, [
        ⟨⟨false,6345083251585⟩,⟨false,6347455048943⟩⟩,
        ⟨⟨true,504364086860⟩,⟨true,503724698220⟩⟩,
        ⟨⟨false,47981348195⟩,⟨false,48075146639⟩⟩, ⟨⟨true,4721020346⟩,⟨true,4708300139⟩⟩,
        ⟨⟨false,481112186⟩,⟨false,482778801⟩⟩, ⟨⟨true,50284294⟩,⟨true,50069910⟩⟩,
        ⟨⟨false,5304719⟩,⟨false,5332161⟩⟩, ⟨⟨true,572246⟩,⟨true,568559⟩⟩,
        ⟨⟨false,61489⟩,⟨false,62187⟩⟩, ⟨⟨true,6919⟩,⟨true,6584⟩⟩,
        ⟨⟨false,629⟩,⟨false,924⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6369163323957⟩,⟨false,6371523924417⟩⟩,
        ⟨⟨true,506728161694⟩,⟨true,506087849382⟩⟩,
        ⟨⟨false,48222839450⟩,⟨false,48316932674⟩⟩, ⟨⟨true,4746206274⟩,⟨true,4733434136⟩⟩,
        ⟨⟨false,483775232⟩,⟨false,485449663⟩⟩, ⟨⟨true,50570888⟩,⟨true,50355408⟩⟩,
        ⟨⟨false,5335646⟩,⟨false,5363232⟩⟩, ⟨⟨true,575636⟩,⟨true,571938⟩⟩,
        ⟨⟨false,61860⟩,⟨false,62559⟩⟩, ⟨⟨true,6960⟩,⟨true,6627⟩⟩,
        ⟨⟨false,634⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6407801004813⟩,⟨false,6410178395047⟩⟩, [
        ⟨⟨false,6383617214119⟩,⟨false,6386005948476⟩⟩,
        ⟨⟨true,501560860501⟩,⟨true,500918607584⟩⟩,
        ⟨⟨false,48188149402⟩,⟨false,48282335952⟩⟩, ⟨⟨true,4705547755⟩,⟨true,4692786835⟩⟩,
        ⟨⟨false,482285812⟩,⟨false,483956352⟩⟩, ⟨⟨true,50194117⟩,⟨true,49979318⟩⟩,
        ⟨⟨false,5311715⟩,⟨false,5339237⟩⟩, ⟨⟨true,571715⟩,⟨true,567978⟩⟩,
        ⟨⟨false,61508⟩,⟨false,62254⟩⟩, ⟨⟨true,6935⟩,⟨true,6552⟩⟩,
        ⟨⟨false,613⟩,⟨false,956⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6407801004813⟩,⟨false,6410178395047⟩⟩,
        ⟨⟨true,503917175440⟩,⟨true,503274003089⟩⟩,
        ⟨⟨false,48430229274⟩,⟨false,48524710717⟩⟩, ⟨⟨true,4730688439⟩,⟨true,4717875553⟩⟩,
        ⟨⟨false,484952383⟩,⟨false,486630742⟩⟩, ⟨⟨true,50480435⟩,⟨true,50264538⟩⟩,
        ⟨⟨false,5342665⟩,⟨false,5370330⟩⟩, ⟨⟨true,575105⟩,⟨true,571355⟩⟩,
        ⟨⟨false,61879⟩,⟨false,62627⟩⟩, ⟨⟨true,6976⟩,⟨true,6595⟩⟩,
        ⟨⟨false,618⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6424284987396⟩,⟨false,6426671322624⟩⟩, [
        ⟨⟨false,6400012475338⟩,⟨false,6402410226691⟩⟩,
        ⟨⟨true,499864525192⟩,⟨true,499220697532⟩⟩,
        ⟨⟨false,48364900743⟩,⟨false,48459342812⟩⟩, ⟨⟨true,4686999731⟩,⟨true,4674200928⟩⟩,
        ⟨⟨false,484246145⟩,⟨false,485921777⟩⟩, ⟨⟨true,49985480⟩,⟨true,49770007⟩⟩,
        ⟨⟨false,5334053⟩,⟨false,5361702⟩⟩, ⟨⟨true,569328⟩,⟨true,565530⟩⟩,
        ⟨⟨false,61745⟩,⟨false,62541⟩⟩, ⟨⟨true,6931⟩,⟨true,6500⟩⟩,
        ⟨⟨false,597⟩,⟨false,988⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6424284987396⟩,⟨false,6426671322624⟩⟩,
        ⟨⟨true,502211528957⟩,⟨true,501566784906⟩⟩,
        ⟨⟨false,48607964670⟩,⟨false,48702702010⟩⟩, ⟨⟨true,4712035669⟩,⟨true,4699184816⟩⟩,
        ⟨⟨false,486923942⟩,⟨false,488607408⟩⟩, ⟨⟨true,50270586⟩,⟨true,50054013⟩⟩,
        ⟨⟨false,5365137⟩,⟨false,5392925⟩⟩, ⟨⟨true,572701⟩,⟨true,568895⟩⟩,
        ⟨⟨false,62118⟩,⟨false,62916⟩⟩, ⟨⟨true,6972⟩,⟨true,6543⟩⟩,
        ⟨⟨false,602⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,666050312980⟩,⟨false,676622540170⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,666050312980⟩,⟨false,676622540170⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z83B1
