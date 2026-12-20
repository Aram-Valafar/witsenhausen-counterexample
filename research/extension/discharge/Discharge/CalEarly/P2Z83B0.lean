import Discharge.CalEarly.P2Z83D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z83B0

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

private def midA : Iv := ⟨⟨false,14882092909338⟩,⟨false,14884172527638⟩⟩
private def halfA : Iv := ⟨⟨false,3801068873415⟩,⟨false,3801116924378⟩⟩
private def midB : Iv := ⟨⟨false,22698683866113⟩,⟨false,22700879741419⟩⟩
private def halfB : Iv := ⟨⟨false,4015522083356⟩,⟨false,4015590289408⟩⟩
private def midDiff : Iv := ⟨⟨true,7816707213782⟩,⟨true,7816590956773⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893283626328⟩,⟨true,3893220025961⟩⟩,
    ⟨⟨false,129443780550⟩,⟨false,129444212942⟩⟩, ⟨⟨false,827672212⟩,⟨false,827770309⟩⟩,
    ⟨⟨true,15624104⟩,⟨true,15623072⟩⟩, ⟨⟨true,779407⟩,⟨true,779339⟩⟩,
    ⟨⟨false,14833⟩,⟨false,14839⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893221763768⟩,⟨false,3893281920973⟩⟩,
    ⟨⟨false,132054242504⟩,⟨false,132055241243⟩⟩, ⟨⟨false,1180362199⟩,⟨false,1180460089⟩⟩,
    ⟨⟨true,13612833⟩,⟨true,13612692⟩⟩, ⟨⟨true,1048422⟩,⟨true,1048323⟩⟩,
    ⟨⟨false,10889⟩,⟨false,10893⟩⟩, ⟨⟨false,1364⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1182336299957⟩,⟨false,1182673903071⟩⟩, [
        ⟨⟨false,1175985167156⟩,⟨false,1176326928650⟩⟩,
        ⟨⟨true,121709577365⟩,⟨true,121597523595⟩⟩,
        ⟨⟨false,12653008399⟩,⟨false,12673210682⟩⟩, ⟨⟨true,1327804517⟩,⟨true,1324736449⟩⟩,
        ⟨⟨false,139519930⟩,⟨false,139949634⟩⟩, ⟨⟨true,14835136⟩,⟨true,14777646⟩⟩,
        ⟨⟨false,1573673⟩,⟨false,1581174⟩⟩, ⟨⟨true,169409⟩,⟨true,168426⟩⟩,
        ⟨⟨false,18098⟩,⟨false,18253⟩⟩, ⟨⟨true,1994⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1182336299957⟩,⟨false,1182673903071⟩⟩,
        ⟨⟨true,122374589741⟩,⟨true,122262489742⟩⟩,
        ⟨⟨false,12723044029⟩,⟨false,12743304840⟩⟩, ⟨⟨true,1335234956⟩,⟨true,1332154696⟩⟩,
        ⟨⟨false,140309936⟩,⟨false,140741602⟩⟩, ⟨⟨true,14919983⟩,⟨true,14862209⟩⟩,
        ⟨⟨false,1582771⟩,⟨false,1590305⟩⟩, ⟨⟨true,170397⟩,⟨true,169412⟩⟩,
        ⟨⟨false,18209⟩,⟨false,18361⟩⟩, ⟨⟨true,2005⟩,⟨true,1946⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1993034471131⟩,⟨false,1993551923425⟩⟩, [
        ⟨⟨false,1984397664124⟩,⟨false,1984921626362⟩⟩,
        ⟨⟨true,182104370674⟩,⟨true,181925573310⟩⟩,
        ⟨⟨false,17210546139⟩,⟨false,17240168398⟩⟩, ⟨⟨true,1677218331⟩,⟨true,1673068390⟩⟩,
        ⟨⟨false,166434550⟩,⟨false,166977942⟩⟩, ⟨⟨true,16947246⟩,⟨true,16878340⟩⟩,
        ⟨⟨false,1739146⟩,⟨false,1747784⟩⟩, ⟨⟨true,182679⟩,⟨true,181556⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19340⟩⟩, ⟨⟨true,2103⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1993034471131⟩,⟨false,1993551923425⟩⟩,
        ⟨⟨true,182944085316⟩,⟨true,182765236965⟩⟩,
        ⟨⟨false,17294080471⟩,⟨false,17323776834⟩⟩, ⟨⟨true,1685704859⟩,⟨true,1681540249⟩⟩,
        ⟨⟨false,167307559⟩,⟨false,167853211⟩⟩, ⟨⟨true,17038718⟩,⟨true,16969502⟩⟩,
        ⟨⟨false,1748770⟩,⟨false,1757449⟩⟩, ⟨⟨true,183708⟩,⟨true,182585⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19450⟩⟩, ⟨⟨true,2114⟩,⟨true,2006⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2532586233104⟩,⟨false,2533189334365⟩⟩, [
        ⟨⟨false,2523367293006⟩,⟨false,2523977905706⟩⟩,
        ⟨⟨true,206748259933⟩,⟨true,206529756212⟩⟩,
        ⟨⟨false,18371225583⟩,⟨false,18404610382⟩⟩, ⟨⟨true,1733862899⟩,⟨true,1729429283⟩⟩,
        ⟨⟨false,169240051⟩,⟨false,169803077⟩⟩, ⟨⟨true,17091160⟩,⟨true,17020918⟩⟩,
        ⟨⟨false,1746503⟩,⟨false,1755260⟩⟩, ⟨⟨true,183094⟩,⟨true,181920⟩⟩,
        ⟨⟨false,19129⟩,⟨false,19388⟩⟩, ⟨⟨true,2135⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2532586233104⟩,⟨false,2533189334365⟩⟩,
        ⟨⟨true,207616246008⟩,⟨true,207397686905⟩⟩,
        ⟨⟨false,18456166983⟩,⟨false,18489628915⟩⟩, ⟨⟨true,1742421254⟩,⟨true,1737972657⟩⟩,
        ⟨⟨false,170116759⟩,⟨false,170682069⟩⟩, ⟨⟨true,17182827⟩,⟨true,17112275⟩⟩,
        ⟨⟨false,1756136⟩,⟨false,1764938⟩⟩, ⟨⟨true,184123⟩,⟨true,182950⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19498⟩⟩, ⟨⟨true,2146⟩,⟨true,1990⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2881134357557⟩,⟨false,2881770998651⟩⟩, [
        ⟨⟨false,2871855481713⟩,⟨false,2872499820800⟩⟩,
        ⟨⟨true,212515222018⟩,⟨true,212272845799⟩⟩,
        ⟨⟨false,18490401365⟩,⟨false,18524770937⟩⟩, ⟨⟨true,1736636995⟩,⟨true,1732168449⟩⟩,
        ⟨⟨false,169306649⟩,⟨false,169870912⟩⟩, ⟨⟨true,17092901⟩,⟨true,17022579⟩⟩,
        ⟨⟨false,1746526⟩,⟨false,1755331⟩⟩, ⟨⟨true,183126⟩,⟨true,181904⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19420⟩⟩, ⟨⟨true,2167⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2881134357557⟩,⟨false,2881770998651⟩⟩,
        ⟨⟨true,213384588012⟩,⟨true,213142153611⟩⟩,
        ⟨⟨false,18575376257⟩,⟨false,18609823203⟩⟩, ⟨⟨true,1745196207⟩,⟨true,1740712665⟩⟩,
        ⟨⟨false,170183378⟩,⟨false,170749924⟩⟩, ⟨⟨true,17184568⟩,⟨true,17113937⟩⟩,
        ⟨⟨false,1756159⟩,⟨false,1765009⟩⟩, ⟨⟨true,184155⟩,⟨true,182934⟩⟩,
        ⟨⟨false,19226⟩,⟨false,19530⟩⟩, ⟨⟨true,2178⟩,⟨true,1974⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3099675786212⟩,⟨false,3100334295227⟩⟩, [
        ⟨⟨false,3090370997706⟩,⟨false,3091037332310⟩⟩,
        ⟨⟨true,209715067697⟩,⟨true,209458013444⟩⟩,
        ⟨⟨false,18541887576⟩,⟨false,18576667930⟩⟩, ⟨⟨true,1735555552⟩,⟨true,1731073888⟩⟩,
        ⟨⟨false,169331046⟩,⟨false,169895766⟩⟩, ⟨⟨true,17092343⟩,⟨true,17021964⟩⟩,
        ⟨⟨false,1746521⟩,⟨false,1755374⟩⟩, ⟨⟨true,183142⟩,⟨true,181872⟩⟩,
        ⟨⟨false,19097⟩,⟨false,19452⟩⟩, ⟨⟨true,2183⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3099675786212⟩,⟨false,3100334295227⟩⟩,
        ⟨⟨true,210583887945⟩,⟨true,210326778866⟩⟩,
        ⟨⟨false,18626874752⟩,⟨false,18661732542⟩⟩, ⟨⟨true,1744114474⟩,⟨true,1739617811⟩⟩,
        ⟨⟨false,170207782⟩,⟨false,170774787⟩⟩, ⟨⟨true,17184008⟩,⟨true,17113322⟩⟩,
        ⟨⟨false,1756154⟩,⟨false,1765052⟩⟩, ⟨⟨true,184171⟩,⟨true,182902⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19562⟩⟩, ⟨⟨true,2194⟩,⟨true,1942⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3232673337665⟩,⟨false,3233356025854⟩⟩, [
        ⟨⟨false,3223244105682⟩,⟨false,3223934943777⟩⟩,
        ⟨⟨true,204086200424⟩,⟨true,203819880062⟩⟩,
        ⟨⟨false,18789961922⟩,⟨false,18825450547⟩⟩, ⟨⟨true,1724219108⟩,⟨true,1719688680⟩⟩,
        ⟨⟨false,169865968⟩,⟨false,170433964⟩⟩, ⟨⟨true,17066410⟩,⟨true,16995790⟩⟩,
        ⟨⟨false,1747787⟩,⟨false,1756698⟩⟩, ⟨⟨true,183100⟩,⟨true,181782⟩⟩,
        ⟨⟨false,19081⟩,⟨false,19484⟩⟩, ⟨⟨true,2199⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3232673337665⟩,⟨false,3233356025854⟩⟩,
        ⟨⟨true,204949332787⟩,⟨true,204682966049⟩⟩,
        ⟨⟨false,18875217617⟩,⟨false,18910783525⟩⟩, ⟨⟨true,1732765017⟩,⟨true,1728219549⟩⟩,
        ⟨⟨false,170743351⟩,⟨false,171313633⟩⟩, ⟨⟨true,17158041⟩,⟨true,17087117⟩⟩,
        ⟨⟨false,1757423⟩,⟨false,1766378⟩⟩, ⟨⟨true,184129⟩,⟨true,182812⟩⟩,
        ⟨⟨false,19194⟩,⟨false,19594⟩⟩, ⟨⟨true,2210⟩,⟨true,1910⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3311234685414⟩,⟨false,3311938185036⟩⟩, [
        ⟨⟨false,3301598351208⟩,⟨false,3302310312761⟩⟩,
        ⟨⟨true,198437538464⟩,⟨true,198165255846⟩⟩,
        ⟨⟨false,19202889286⟩,⟨false,19239156006⟩⟩, ⟨⟨true,1693616163⟩,⟨true,1689005806⟩⟩,
        ⟨⟨false,172163950⟩,⟨false,172740047⟩⟩, ⟨⟨true,16891702⟩,⟨true,16820253⟩⟩,
        ⟨⟨false,1761212⟩,⟨false,1770233⟩⟩, ⟨⟨true,182079⟩,⟨true,180706⟩⟩,
        ⟨⟨false,19140⟩,⟨false,19591⟩⟩, ⟨⟨true,2214⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3311234685414⟩,⟨false,3311938185036⟩⟩,
        ⟨⟨true,199285322868⟩,⟨true,199013003083⟩⟩,
        ⟨⟨false,19289297677⟩,⟨false,19325641690⟩⟩, ⟨⟨true,1702074411⟩,⟨true,1697448947⟩⟩,
        ⟨⟨false,173048077⟩,⟨false,173626471⟩⟩, ⟨⟨true,16982807⟩,⟨true,16911053⟩⟩,
        ⟨⟨false,1770889⟩,⟨false,1779958⟩⟩, ⟨⟨true,183104⟩,⟨true,181734⟩⟩,
        ⟨⟨false,19253⟩,⟨false,19701⟩⟩, ⟨⟨true,2225⟩,⟨true,1877⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3356277919721⟩,⟨false,3356997156568⟩⟩, [
        ⟨⟨false,3346405970178⟩,⟨false,3347133892122⟩⟩,
        ⟨⟨true,193867433035⟩,⟨true,193591275097⟩⟩,
        ⟨⟨false,19672283460⟩,⟨false,19709240457⟩⟩, ⟨⟨true,1645063397⟩,⟨true,1640354150⟩⟩,
        ⟨⟨false,177221168⟩,⟨false,177810260⟩⟩, ⟨⟨true,16361397⟩,⟨true,16288215⟩⟩,
        ⟨⟨false,1817177⟩,⟨false,1826448⟩⟩, ⟨⟨true,176154⟩,⟨true,174710⟩⟩,
        ⟨⟨false,19752⟩,⟨false,20253⟩⟩, ⟨⟨true,2168⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3356277919721⟩,⟨false,3356997156568⟩⟩,
        ⟨⟨true,194690846415⟩,⟨true,194414658133⟩⟩,
        ⟨⟨false,19761230412⟩,⟨false,19798265338⟩⟩, ⟨⟨true,1653255405⟩,⟨true,1648530867⟩⟩,
        ⟨⟨false,178133403⟩,⟨false,178724825⟩⟩, ⟨⟨true,16449518⟩,⟨true,16376023⟩⟩,
        ⟨⟨false,1827170⟩,⟨false,1836491⟩⟩, ⟨⟨true,177146⟩,⟨true,175703⟩⟩,
        ⟨⟨false,19869⟩,⟨false,20366⟩⟩, ⟨⟨true,2178⟩,⟨true,1782⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3185134886093⟩,⟨false,3186500396726⟩⟩, [
        ⟨⟨false,3167156335852⟩,⟨false,3168528099298⟩⟩,
        ⟨⟨true,336139197981⟩,⟨true,335778122628⟩⟩,
        ⟨⟨false,35815281138⟩,⟨false,35878384375⟩⟩, ⟨⟨true,3852170351⟩,⟨true,3842590809⟩⟩,
        ⟨⟨false,414585142⟩,⟨false,415940370⟩⟩, ⟨⟨true,45153792⟩,⟨true,44969846⟩⟩,
        ⟨⟨false,4902570⟩,⟨false,4926905⟩⟩, ⟨⟨true,540200⟩,⟨true,537012⟩⟩,
        ⟨⟨false,59072⟩,⟨false,59511⟩⟩, ⟨⟨true,6601⟩,⟨true,6509⟩⟩,
        ⟨⟨false,700⟩,⟨false,755⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3185134886093⟩,⟨false,3186500396726⟩⟩,
        ⟨⟨true,338068900990⟩,⟨true,337707086452⟩⟩,
        ⟨⟨false,36023407599⟩,⟨false,36086751536⟩⟩, ⟨⟨true,3874790971⟩,⟨true,3865166887⟩⟩,
        ⟨⟨false,417046449⟩,⟨false,418408648⟩⟩, ⟨⟨true,45424424⟩,⟨true,45239464⟩⟩,
        ⟨⟨false,4932235⟩,⟨false,4956713⟩⟩, ⟨⟨true,543496⟩,⟨true,540290⟩⟩,
        ⟨⟨false,59434⟩,⟨false,59879⟩⟩, ⟨⟨true,6638⟩,⟨true,6551⟩⟩,
        ⟨⟨false,705⟩,⟨false,759⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4844387036188⟩,⟨false,4846345977405⟩⟩, [
        ⟨⟨false,4821443983976⟩,⟨false,4823412443531⟩⟩,
        ⟨⟨true,463522312093⟩,⟨true,463001833349⟩⟩,
        ⟨⟨false,45714484409⟩,⟨false,45799612406⟩⟩, ⟨⟨true,4633484925⟩,⟨true,4621354221⟩⟩,
        ⟨⟨false,476479000⟩,⟨false,478106966⟩⟩, ⟨⟨true,50147308⟩,⟨true,49935435⟩⟩,
        ⟨⟨false,5304363⟩,⟨false,5331511⟩⟩, ⟨⟨true,573256⟩,⟨true,569763⟩⟩,
        ⟨⟨false,61746⟩,⟨false,62249⟩⟩, ⟨⟨true,6854⟩,⟨true,6706⟩⟩,
        ⟨⟨false,697⟩,⟨false,800⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4844387036188⟩,⟨false,4846345977405⟩⟩,
        ⟨⟨true,465842735492⟩,⟨true,465321361517⟩⟩,
        ⟨⟨false,45953652673⟩,⟨false,46039068835⟩⟩, ⟨⟨true,4658602838⟩,⟨true,4646420786⟩⟩,
        ⟨⟨false,479141838⟩,⟨false,480777589⟩⟩, ⟨⟨true,50434462⟩,⟨true,50221491⟩⟩,
        ⟨⟨false,5335380⟩,⟨false,5362677⟩⟩, ⟨⟨true,576662⟩,⟨true,573153⟩⟩,
        ⟨⟨false,62115⟩,⟨false,62625⟩⟩, ⟨⟨true,6891⟩,⟨true,6749⟩⟩,
        ⟨⟨false,702⟩,⟨false,804⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5680479595669⟩,⟨false,5682678768000⟩⟩, [
        ⟨⟨false,5656561474280⟩,⟨false,5658771334790⟩⟩,
        ⟨⟨true,503271932016⟩,⟨true,502682160354⟩⟩,
        ⟨⟨false,47658903429⟩,⟨false,47750600746⟩⟩, ⟨⟨true,4731864697⟩,⟨true,4719227238⟩⟩,
        ⟨⟨false,481519219⟩,⟨false,483183230⟩⟩, ⟨⟨true,50414352⟩,⟨true,50199988⟩⟩,
        ⟨⟨false,5318456⟩,⟨false,5345799⟩⟩, ⟨⟨true,574051⟩,⟨true,570504⟩⟩,
        ⟨⟨false,61766⟩,⟨false,62317⟩⟩, ⟨⟨true,6886⟩,⟨true,6690⟩⟩,
        ⟨⟨false,681⟩,⟨false,832⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5680479595669⟩,⟨false,5682678768000⟩⟩,
        ⟨⟨true,505641467698⟩,⟨true,505050768979⟩⟩,
        ⟨⟨false,47900599256⟩,⟨false,47992591388⟩⟩, ⟨⟨true,4757115918⟩,⟨true,4744426481⟩⟩,
        ⟨⟨false,484189134⟩,⟨false,485860979⟩⟩, ⟨⟨true,50701890⟩,⟨true,50486429⟩⟩,
        ⟨⟨false,5349494⟩,⟨false,5376988⟩⟩, ⟨⟨true,577457⟩,⟨true,573896⟩⟩,
        ⟨⟨false,62135⟩,⟨false,62693⟩⟩, ⟨⟨true,6923⟩,⟨true,6733⟩⟩,
        ⟨⟨false,686⟩,⟨false,836⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6088004025833⟩,⟨false,6090291933795⟩⟩, [
        ⟨⟨false,6064005942164⟩,⟨false,6066304711531⟩⟩,
        ⟨⟨true,510574720947⟩,⟨true,509954901350⟩⟩,
        ⟨⟨false,47817977528⟩,⟨false,47910980672⟩⟩, ⟨⟨true,4735732219⟩,⟨true,4723046165⟩⟩,
        ⟨⟨false,481615794⟩,⟨false,483281576⟩⟩, ⟨⟨true,50416960⟩,⟨true,50202497⟩⟩,
        ⟨⟨false,5318503⟩,⟨false,5345896⟩⟩, ⟨⟨true,574083⟩,⟨true,570488⟩⟩,
        ⟨⟨false,61750⟩,⟨false,62349⟩⟩, ⟨⟨true,6918⟩,⟨true,6674⟩⟩,
        ⟨⟨false,665⟩,⟨false,864⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6088004025833⟩,⟨false,6090291933795⟩⟩,
        ⟨⟨true,512946181224⟩,⟨true,512325429220⟩⟩,
        ⟨⟨false,48059721900⟩,⟨false,48153020247⟩⟩, ⟨⟨true,4760984725⟩,⟨true,4748246676⟩⟩,
        ⟨⟨false,484285744⟩,⟨false,485959358⟩⟩, ⟨⟨true,50704498⟩,⟨true,50488939⟩⟩,
        ⟨⟨false,5349541⟩,⟨false,5377085⟩⟩, ⟨⟨true,577489⟩,⟨true,573880⟩⟩,
        ⟨⟨false,62119⟩,⟨false,62725⟩⟩, ⟨⟨true,6955⟩,⟨true,6717⟩⟩,
        ⟨⟨false,670⟩,⟨false,868⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6280133436474⟩,⟨false,6282464390823⟩⟩, [
        ⟨⟨false,6256114311430⟩,⟨false,6258456233422⟩⟩,
        ⟨⟨true,508266077852⟩,⟨true,507633004776⟩⟩,
        ⟨⟨false,47859786924⟩,⟨false,47953114440⟩⟩, ⟨⟨true,4734859764⟩,⟨true,4722163599⟩⟩,
        ⟨⟨false,481635452⟩,⟨false,483301587⟩⟩, ⟨⟨true,50416514⟩,⟨true,50201999⟩⟩,
        ⟨⟨false,5318494⟩,⟨false,5345936⟩⟩, ⟨⟨true,574100⟩,⟨true,570457⟩⟩,
        ⟨⟨false,61734⟩,⟨false,62381⟩⟩, ⟨⟨true,6935⟩,⟨true,6643⟩⟩,
        ⟨⟨false,649⟩,⟨false,896⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6280133436474⟩,⟨false,6282464390823⟩⟩,
        ⟨⟨true,510637098058⟩,⟨true,510003095096⟩⟩,
        ⟨⟨false,48101541209⟩,⟨false,48195163937⟩⟩, ⟨⟨true,4760112037⟩,⟨true,4747363870⟩⟩,
        ⟨⟨false,484305407⟩,⟨false,485979377⟩⟩, ⟨⟨true,50704052⟩,⟨true,50488441⟩⟩,
        ⟨⟨false,5349533⟩,⟨false,5377125⟩⟩, ⟨⟨true,577506⟩,⟨true,573849⟩⟩,
        ⟨⟨false,62103⟩,⟨false,62757⟩⟩, ⟨⟨true,6972⟩,⟨true,6686⟩⟩,
        ⟨⟨false,654⟩,⟨false,900⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6367746744234⟩,⟨false,6370106462720⟩⟩, [
        ⟨⟨false,6343646071753⟩,⟨false,6346016970824⟩⟩,
        ⟨⟨true,504570133453⟩,⟨true,503931028528⟩⟩,
        ⟨⟨false,48022344949⟩,⟨false,48116144109⟩⟩, ⟨⟨true,4727430728⟩,⟨true,4714704617⟩⟩,
        ⟨⟨false,481986748⟩,⟨false,483654888⟩⟩, ⟨⟨true,50399417⟩,⟨true,50184740⟩⟩,
        ⟨⟨false,5319324⟩,⟨false,5346823⟩⟩, ⟨⟨true,574081⟩,⟨true,570389⟩⟩,
        ⟨⟨false,61718⟩,⟨false,62413⟩⟩, ⟨⟨true,6951⟩,⟨true,6611⟩⟩,
        ⟨⟨false,633⟩,⟨false,928⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6367746744234⟩,⟨false,6370106462720⟩⟩,
        ⟨⟨true,506937427264⟩,⟨true,506297396949⟩⟩,
        ⟨⟨false,48264275536⟩,⟨false,48358369819⟩⟩, ⟨⟨true,4752674409⟩,⟨true,4739896290⟩⟩,
        ⟨⟨false,484657132⟩,⟨false,486333110⟩⟩, ⟨⟨true,50686932⟩,⟨true,50471162⟩⟩,
        ⟨⟨false,5350365⟩,⟨false,5378013⟩⟩, ⟨⟨true,577487⟩,⟨true,573781⟩⟩,
        ⟨⟨false,62087⟩,⟨false,62789⟩⟩, ⟨⟨true,6988⟩,⟨true,6654⟩⟩,
        ⟨⟨false,638⟩,⟨false,932⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6406392613493⟩,⟨false,6408769122974⟩⟩, [
        ⟨⟨false,6382188355155⟩,⟨false,6384576192306⟩⟩,
        ⟨⟨true,501768422626⟩,⟨true,501126454516⟩⟩,
        ⟨⟨false,48228882374⟩,⟨false,48323069217⟩⟩, ⟨⟨true,4711988920⟩,⟨true,4699222168⟩⟩,
        ⟨⟨false,483157225⟩,⟨false,484829279⟩⟩, ⟨⟨true,50309544⟩,⟨true,50094453⟩⟩,
        ⟨⟨false,5326294⟩,⟨false,5353870⟩⟩, ⟨⟨true,573555⟩,⟨true,569810⟩⟩,
        ⟨⟨false,61737⟩,⟨false,62480⟩⟩, ⟨⟨true,6967⟩,⟨true,6579⟩⟩,
        ⟨⟨false,617⟩,⟨false,960⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6406392613493⟩,⟨false,6408769122974⟩⟩,
        ⟨⟨true,504127971996⟩,⟨true,503485082721⟩⟩,
        ⟨⟨false,48471399996⟩,⟨false,48565882074⟩⟩, ⟨⟨true,4737187508⟩,⟨true,4724368717⟩⟩,
        ⟨⟨false,485831117⟩,⟨false,487511013⟩⟩, ⟨⟨true,50596782⟩,⟨true,50380600⟩⟩,
        ⟨⟨false,5357355⟩,⟨false,5385083⟩⟩, ⟨⟨true,576956⟩,⟨true,573202⟩⟩,
        ⟨⟨false,62106⟩,⟨false,62856⟩⟩, ⟨⟨true,7004⟩,⟨true,6622⟩⟩,
        ⟨⟨false,622⟩,⟨false,964⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6422881554174⟩,⟨false,6425267010217⟩⟩, [
        ⟨⟨false,6398588641729⟩,⟨false,6400985497394⟩⟩,
        ⟨⟨true,500072474390⟩,⟨true,499428932218⟩⟩,
        ⟨⟨false,48405500225⟩,⟨false,48499942390⟩⟩, ⟨⟨true,4693464535⟩,⟨true,4680659951⟩⟩,
        ⟨⟨false,485114054⟩,⟨false,486791192⟩⟩, ⟨⟨true,50101381⟩,⟨true,49885620⟩⟩,
        ⟨⟨false,5348572⟩,⟨false,5376273⟩⟩, ⟨⟨true,571174⟩,⟨true,567375⟩⟩,
        ⟨⟨false,61973⟩,⟨false,62765⟩⟩, ⟨⟨true,6963⟩,⟨true,6527⟩⟩,
        ⟨⟨false,601⟩,⟨false,992⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6422881554174⟩,⟨false,6425267010217⟩⟩,
        ⟨⟨true,502422724487⟩,⟨true,501778264180⟩⟩,
        ⟨⟨false,48649000138⟩,⟨false,48743737922⟩⟩, ⟨⟨true,4718558618⟩,⟨true,4705701906⟩⟩,
        ⟨⟨false,487799140⟩,⟨false,489484137⟩⟩, ⟨⟨true,50387413⟩,⟨true,50170558⟩⟩,
        ⟨⟨false,5379762⟩,⟨false,5407617⟩⟩, ⟨⟨true,574562⟩,⟨true,570750⟩⟩,
        ⟨⟨false,62344⟩,⟨false,63143⟩⟩, ⟨⟨true,7000⟩,⟨true,6570⟩⟩,
        ⟨⟨false,606⟩,⟨false,996⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,655478085790⟩,⟨false,666050312980⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,655478085790⟩,⟨false,666050312980⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z83B0
