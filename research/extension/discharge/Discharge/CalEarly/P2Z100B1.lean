import Discharge.CalEarly.P2Z100D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z100B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z100D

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

private def midA : Iv := ⟨⟨false,14954894878873⟩,⟨false,14956975403490⟩⟩
private def halfA : Iv := ⟨⟨false,3802754264378⟩,⟨false,3802802531164⟩⟩
private def midB : Iv := ⟨⟨false,22775561213547⟩,⟨false,22777758381022⟩⟩
private def halfB : Iv := ⟨⟨false,4017912070291⟩,⟨false,4017980446373⟩⟩
private def midDiff : Iv := ⟨⟨true,7820782977534⟩,⟨true,7820666334671⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895393730730⟩,⟨true,3895328071959⟩⟩,
    ⟨⟨false,129458997689⟩,⟨false,129459435048⟩⟩, ⟨⟨false,831092602⟩,⟨false,831190792⟩⟩,
    ⟨⟨true,15589323⟩,⟨true,15588284⟩⟩, ⟨⟨true,781623⟩,⟨true,781554⟩⟩,
    ⟨⟨false,14775⟩,⟨false,14781⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895330729264⟩,⟨false,3895391105792⟩⟩,
    ⟨⟨false,132089287934⟩,⟨false,132090292094⟩⟩, ⟨⟨false,1183789510⟩,⟨false,1183887485⟩⟩,
    ⟨⟨true,13609222⟩,⟨true,13609072⟩⟩, ⟨⟨true,1051726⟩,⟨true,1051626⟩⟩,
    ⟨⟨false,10860⟩,⟨false,10865⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1192607975327⟩,⟨false,1192949687062⟩⟩, [
        ⟨⟨false,1186192844525⟩,⟨false,1186538971426⟩⟩,
        ⟨⟨true,122851499564⟩,⟨true,122736022395⟩⟩,
        ⟨⟨false,12780009273⟩,⟨false,12800890532⟩⟩, ⟨⟨true,1342089868⟩,⟨true,1338915388⟩⟩,
        ⟨⟨false,141105022⟩,⟨false,141549821⟩⟩, ⟨⟨true,15014660⟩,⟨true,14955139⟩⟩,
        ⟨⟨false,1593588⟩,⟨false,1601343⟩⟩, ⟨⟨true,171681⟩,⟨true,170667⟩⟩,
        ⟨⟨false,18353⟩,⟨false,18508⟩⟩, ⟨⟨true,2025⟩,⟨true,1961⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1192607975327⟩,⟨false,1192949687062⟩⟩,
        ⟨⟨true,123523645380⟩,⟨true,123408131919⟩⟩,
        ⟨⟨false,12850843321⟩,⟨false,12871783930⟩⟩, ⟨⟨true,1349609992⟩,⟨true,1346423023⟩⟩,
        ⟨⟨false,141905047⟩,⟨false,142351875⟩⟩, ⟨⟨true,15100641⟩,⟨true,15040830⟩⟩,
        ⟨⟨false,1602811⟩,⟨false,1610609⟩⟩, ⟨⟨true,172684⟩,⟨true,171664⟩⟩,
        ⟨⟨false,18459⟩,⟨false,18618⟩⟩, ⟨⟨true,2038⟩,⟨true,1978⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2008379778146⟩,⟨false,2008903221352⟩⟩, [
        ⟨⟨false,1999660363023⟩,⟨false,2000190698790⟩⟩,
        ⟨⟨true,183681674759⟩,⟨true,183497394380⟩⟩,
        ⟨⟨false,17374421030⟩,⟨false,17405029470⟩⟩, ⟨⟨true,1694666698⟩,⟨true,1690374641⟩⟩,
        ⟨⟨false,168284634⟩,⟨false,168846881⟩⟩, ⟨⟨true,17149615⟩,⟨true,17078304⟩⟩,
        ⟨⟨false,1760965⟩,⟨false,1769901⟩⟩, ⟨⟨true,185118⟩,⟨true,183957⟩⟩,
        ⟨⟨false,19398⟩,⟨false,19606⟩⟩, ⟨⟨true,2136⟩,⟨true,2021⟩⟩,
        ⟨⟨false,177⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2008379778146⟩,⟨false,2008903221352⟩⟩,
        ⟨⟨true,184530096350⟩,⟨true,184345778721⟩⟩,
        ⟨⟨false,17458887367⟩,⟨false,17489570914⟩⟩, ⟨⟨true,1703254290⟩,⟨true,1698947207⟩⟩,
        ⟨⟨false,169168626⟩,⟨false,169733202⟩⟩, ⟨⟨true,17242306⟩,⟨true,17170670⟩⟩,
        ⟨⟨false,1770726⟩,⟨false,1779703⟩⟩, ⟨⟨true,186162⟩,⟨true,184999⟩⟩,
        ⟨⟨false,19506⟩,⟨false,19720⟩⟩, ⟨⟨true,2149⟩,⟨true,2038⟩⟩,
        ⟨⟨false,177⟩,⟨false,277⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2549986399763⟩,⟨false,2550596289686⟩⟩, [
        ⟨⟨false,2540680924602⟩,⟨false,2541298758786⟩⟩,
        ⟨⟨true,208456753177⟩,⟨true,208231545175⟩⟩,
        ⟨⟨false,18542839513⟩,⟨false,18577326706⟩⟩, ⟨⟨true,1751769512⟩,⟨true,1747185101⟩⟩,
        ⟨⟨false,171116016⟩,⟨false,171698498⟩⟩, ⟨⟨true,17295052⟩,⟨true,17222368⟩⟩,
        ⟨⟨false,1768406⟩,⟨false,1777463⟩⟩, ⟨⟨true,185539⟩,⟨true,184325⟩⟩,
        ⟨⟨false,19398⟩,⟨false,19654⟩⟩, ⟨⟨true,2168⟩,⟨true,2005⟩⟩,
        ⟨⟨false,161⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2549986399763⟩,⟨false,2550596289686⟩⟩,
        ⟨⟨true,209333672847⟩,⟨true,209108424182⟩⟩,
        ⟨⟨false,18628726005⟩,⟨false,18663291364⟩⟩, ⟨⟨true,1760429684⟩,⟨true,1755829938⟩⟩,
        ⟨⟨false,172003752⟩,⟨false,172588581⟩⟩, ⟨⟨true,17387942⟩,⟨true,17314933⟩⟩,
        ⟨⟨false,1778179⟩,⟨false,1787278⟩⟩, ⟨⟨true,186584⟩,⟨true,185369⟩⟩,
        ⟨⟨false,19506⟩,⟨false,19768⟩⟩, ⟨⟨true,2181⟩,⟨true,2022⟩⟩,
        ⟨⟨false,161⟩,⟨false,309⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2899000920924⟩,⟨false,2899644679925⟩⟩, [
        ⟨⟨false,2889635044013⟩,⟨false,2890286945698⟩⟩,
        ⟨⟨true,214254659833⟩,⟨true,214004869140⟩⟩,
        ⟨⟨false,18662921774⟩,⟨false,18698420641⟩⟩, ⟨⟨true,1754571352⟩,⟨true,1749951069⟩⟩,
        ⟨⟨false,171183408⟩,⟨false,171767159⟩⟩, ⟨⟨true,17296819⟩,⟨true,17224054⟩⟩,
        ⟨⟨false,1768429⟩,⟨false,1777536⟩⟩, ⟨⟨true,185571⟩,⟨true,184309⟩⟩,
        ⟨⟨false,19382⟩,⟨false,19686⟩⟩, ⟨⟨true,2200⟩,⟨true,1989⟩⟩,
        ⟨⟨false,145⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2899000920924⟩,⟨false,2899644679925⟩⟩,
        ⟨⟨true,215132973013⟩,⟨true,214883138950⟩⟩,
        ⟨⟨false,18748842158⟩,⟨false,18784419440⟩⟩, ⟨⟨true,1763232392⟩,⟨true,1758596763⟩⟩,
        ⟨⟨false,172071166⟩,⟨false,172657263⟩⟩, ⟨⟨true,17389711⟩,⟨true,17316619⟩⟩,
        ⟨⟨false,1778202⟩,⟨false,1787351⟩⟩, ⟨⟨true,186616⟩,⟨true,185353⟩⟩,
        ⟨⟨false,19490⟩,⟨false,19800⟩⟩, ⟨⟨true,2213⟩,⟨true,2006⟩⟩,
        ⟨⟨false,145⟩,⟨false,341⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3117290471449⟩,⟨false,3117956255544⟩⟩, [
        ⟨⟨false,3107898882721⟩,⟨false,3108572941403⟩⟩,
        ⟨⟨true,211471536230⟩,⟨true,211206665910⟩⟩,
        ⟨⟨false,18713997828⟩,⟨false,18749915938⟩⟩, ⟨⟨true,1753500674⟩,⟨true,1748867078⟩⟩,
        ⟨⟨false,171207515⟩,⟨false,171791727⟩⟩, ⟨⟨true,17296269⟩,⟨true,17223448⟩⟩,
        ⟨⟨false,1768423⟩,⟨false,1777579⟩⟩, ⟨⟨true,185587⟩,⟨true,184277⟩⟩,
        ⟨⟨false,19366⟩,⟨false,19718⟩⟩, ⟨⟨true,2216⟩,⟨true,1957⟩⟩,
        ⟨⟨false,129⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3117290471449⟩,⟨false,3117956255544⟩⟩,
        ⟨⟨true,212349308987⟩,⟨true,212084398673⟩⟩,
        ⟨⟨false,18799930350⟩,⟨false,18835926942⟩⟩, ⟨⟨true,1762161429⟩,⟨true,1757512483⟩⟩,
        ⟨⟨false,172095279⟩,⟨false,172681837⟩⟩, ⟨⟨true,17389161⟩,⟨true,17316013⟩⟩,
        ⟨⟨false,1778196⟩,⟨false,1787394⟩⟩, ⟨⟨true,186632⟩,⟨true,185321⟩⟩,
        ⟨⟨false,19474⟩,⟨false,19832⟩⟩, ⟨⟨true,2229⟩,⟨true,1974⟩⟩,
        ⟨⟨false,129⟩,⟨false,373⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3249800804310⟩,⟨false,3250490813078⟩⟩, [
        ⟨⟨false,3240285548473⟩,⟨false,3240984165176⟩⟩,
        ⟨⟨true,205871105533⟩,⟨true,205596751459⟩⟩,
        ⟨⟨false,18960502692⟩,⟨false,18997146776⟩⟩, ⟨⟨true,1742249228⟩,⟨true,1737565791⟩⟩,
        ⟨⟨false,171737843⟩,⟨false,172325391⟩⟩, ⟨⟨true,17270586⟩,⟨true,17197521⟩⟩,
        ⟨⟨false,1769675⟩,⟨false,1778891⟩⟩, ⟨⟨true,185547⟩,⟨true,184187⟩⟩,
        ⟨⟨false,19350⟩,⟨false,19750⟩⟩, ⟨⟨true,2232⟩,⟨true,1925⟩⟩,
        ⟨⟨false,113⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3249800804310⟩,⟨false,3250490813078⟩⟩,
        ⟨⟨true,206743232577⟩,⟨true,206468847135⟩⟩,
        ⟨⟨false,19046701442⟩,⟨false,19083423867⟩⟩, ⟨⟨true,1750897092⟩,⟨true,1746198265⟩⟩,
        ⟨⟨false,172626246⟩,⟨false,173216143⟩⟩, ⟨⟨true,17363445⟩,⟨true,17290051⟩⟩,
        ⟨⟨false,1779451⟩,⟨false,1788707⟩⟩, ⟨⟨true,186592⟩,⟨true,185231⟩⟩,
        ⟨⟨false,19458⟩,⟨false,19864⟩⟩, ⟨⟨true,2245⟩,⟨true,1942⟩⟩,
        ⟨⟨false,113⟩,⟨false,405⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3327875535243⟩,⟨false,3328586319673⟩⟩, [
        ⟨⟨false,3318154753497⟩,⟨false,3318874466334⟩⟩,
        ⟨⟨true,200261634021⟩,⟨true,199981207368⟩⟩,
        ⟨⟨false,19370266151⟩,⟨false,19407704348⟩⟩, ⟨⟨true,1711902168⟩,⟨true,1707137076⟩⟩,
        ⟨⟨false,174015060⟩,⟨false,174610867⟩⟩, ⟨⟨true,17097568⟩,⟨true,17023662⟩⟩,
        ⟨⟨false,1782959⟩,⟨false,1792290⟩⟩, ⟨⟨true,184536⟩,⟨true,183122⟩⟩,
        ⟨⟨false,19409⟩,⟨false,19857⟩⟩, ⟨⟨true,2247⟩,⟨true,1892⟩⟩, ⟨⟨false,97⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3327875535243⟩,⟨false,3328586319673⟩⟩,
        ⟨⟨true,201118540675⟩,⟨true,200838092164⟩⟩,
        ⟨⟨false,19457607238⟩,⟨false,19495123787⟩⟩, ⟨⟨true,1720463215⟩,⟨true,1715682666⟩⟩,
        ⟨⟨false,174910136⟩,⟨false,175508308⟩⟩, ⟨⟨true,17189910⟩,⟨true,17115671⟩⟩,
        ⟨⟨false,1792777⟩,⟨false,1802148⟩⟩, ⟨⟨true,185576⟩,⟨true,184164⟩⟩,
        ⟨⟨false,19517⟩,⟨false,19971⟩⟩, ⟨⟨true,2260⟩,⟨true,1909⟩⟩, ⟨⟨false,97⟩,⟨false,437⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3372524886177⟩,⟨false,3373251331801⟩⟩, [
        ⟨⟨false,3362570760594⟩,⟨false,3363306364180⟩⟩,
        ⟨⟨true,195733626194⟩,⟨true,195449273432⟩⟩,
        ⟨⟨false,19835118822⟩,⟨false,19873258243⟩⟩, ⟨⟨true,1663841241⟩,⟨true,1658975536⟩⟩,
        ⟨⟨false,179018801⟩,⟨false,179627831⟩⟩, ⟨⟨true,16573101⟩,⟨true,16497435⟩⟩,
        ⟨⟨false,1838281⟩,⟨false,1847866⟩⟩, ⟨⟨true,178681⟩,⟨true,177197⟩⟩,
        ⟨⟨false,20010⟩,⟨false,20512⟩⟩, ⟨⟨true,2203⟩,⟨true,1799⟩⟩, ⟨⟨false,82⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3372524886177⟩,⟨false,3373251331801⟩⟩,
        ⟨⟨true,196566407865⟩,⟨true,196282040422⟩⟩,
        ⟨⟨false,19924971715⟩,⟨false,19963190115⟩⟩, ⟨⟨true,1672138970⟩,⟨true,1667257623⟩⟩,
        ⟨⟨false,179941662⟩,⟨false,180553096⟩⟩, ⟨⟨true,16662497⟩,⟨true,16586487⟩⟩,
        ⟨⟨false,1848413⟩,⟨false,1858040⟩⟩, ⟨⟨true,179689⟩,⟨true,178204⟩⟩,
        ⟨⟨false,20125⟩,⟨false,20631⟩⟩, ⟨⟨true,2215⟩,⟨true,1816⟩⟩, ⟨⟨false,82⟩,⟨false,470⟩⟩,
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
    ⟨true, ⟨⟨false,3218492620654⟩,⟨false,3219878254856⟩⟩, [
        ⟨⟨false,3200333056444⟩,⟨false,3201725027825⟩⟩,
        ⟨⟨true,339592340923⟩,⟨true,339226049042⟩⟩,
        ⟨⟨false,36175772822⟩,⟨false,36239767788⟩⟩, ⟨⟨true,3890210102⟩,⟨true,3880498171⟩⟩,
        ⟨⟨false,418592956⟩,⟨false,419966503⟩⟩, ⟨⟨true,45582119⟩,⟨true,45395738⟩⟩,
        ⟨⟨false,4948041⟩,⟨false,4972691⟩⟩, ⟨⟨true,545115⟩,⟨true,541889⟩⟩,
        ⟨⟨false,59598⟩,⟨false,60041⟩⟩, ⟨⟨true,6656⟩,⟨true,6570⟩⟩,
        ⟨⟨false,706⟩,⟨false,762⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3218492620654⟩,⟨false,3219878254856⟩⟩,
        ⟨⟨true,341541089280⟩,⟨true,341174048027⟩⟩,
        ⟨⟨false,36385911876⟩,⟨false,36450150754⟩⟩, ⟨⟨true,3913045175⟩,⟨true,3903288129⟩⟩,
        ⟨⟨false,421077097⟩,⟨false,422457705⟩⟩, ⟨⟨true,45855210⟩,⟨true,45667806⟩⟩,
        ⟨⟨false,4977970⟩,⟨false,5002764⟩⟩, ⟨⟨true,548442⟩,⟨true,545196⟩⟩,
        ⟨⟨false,59966⟩,⟨false,60411⟩⟩, ⟨⟨true,6697⟩,⟨true,6610⟩⟩,
        ⟨⟨false,710⟩,⟨false,766⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4890309034095⟩,⟨false,4892295485067⟩⟩, [
        ⟨⟨false,4867150816299⟩,⟨false,4869146904384⟩⟩,
        ⟨⟨true,467895725211⟩,⟨true,467368174550⟩⟩,
        ⟨⟨false,46143026464⟩,⟨false,46229290246⟩⟩, ⟨⟨true,4676643373⟩,⟨true,4664353305⟩⟩,
        ⟨⟨false,480871070⟩,⟨false,482520109⟩⟩, ⟨⟨true,50605116⟩,⟨true,50390540⟩⟩,
        ⟨⟨false,5352068⟩,⟨false,5379555⟩⟩, ⟨⟨true,578345⟩,⟨true,574811⟩⟩,
        ⟨⟨false,62283⟩,⟨false,62791⟩⟩, ⟨⟨true,6908⟩,⟨true,6769⟩⟩,
        ⟨⟨false,703⟩,⟨false,807⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4890309034095⟩,⟨false,4892295485067⟩⟩,
        ⟨⟨true,470237751028⟩,⟨true,469709293348⟩⟩,
        ⟨⟨false,46384400182⟩,⟨false,46470955812⟩⟩, ⟨⟨true,4701990467⟩,⟨true,4689648410⟩⟩,
        ⟨⟨false,483557863⟩,⟨false,485214782⟩⟩, ⟨⟨true,50894811⟩,⟨true,50679134⟩⟩,
        ⟨⟨false,5383356⟩,⟨false,5410992⟩⟩, ⟨⟨true,581783⟩,⟨true,578232⟩⟩,
        ⟨⟨false,62661⟩,⟨false,63170⟩⟩, ⟨⟨true,6949⟩,⟨true,6813⟩⟩,
        ⟨⟨false,707⟩,⟨false,811⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5730281213598⟩,⟨false,5732510398997⟩⟩, [
        ⟨⟨false,5706144716376⟩,⟨false,5708384717546⟩⟩,
        ⟨⟨true,507802169548⟩,⟨true,507204723584⟩⟩,
        ⟨⟨false,48093829190⟩,⟨false,48186712946⟩⟩, ⟨⟨true,4775287253⟩,⟨true,4762486956⟩⟩,
        ⟨⟨false,485921688⟩,⟨false,487606989⟩⟩, ⟨⟨true,50872559⟩,⟨true,50655482⟩⟩,
        ⟨⟨false,5366173⟩,⟨false,5393858⟩⟩, ⟨⟨true,579140⟩,⟨true,575553⟩⟩,
        ⟨⟨false,62303⟩,⟨false,62859⟩⟩, ⟨⟨true,6940⟩,⟨true,6753⟩⟩,
        ⟨⟨false,687⟩,⟨false,839⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5730281213598⟩,⟨false,5732510398997⟩⟩,
        ⟨⟨true,510193438977⟩,⟨true,509595053983⟩⟩,
        ⟨⟨false,48337735712⟩,⟨false,48430917996⟩⟩, ⟨⟨true,4800767857⟩,⟨true,4787914939⟩⟩,
        ⟨⟨false,488615563⟩,⟨false,490308796⟩⟩, ⟨⟨true,51162645⟩,⟨true,50944460⟩⟩,
        ⟨⟨false,5397485⟩,⟨false,5425316⟩⟩, ⟨⟨true,582579⟩,⟨true,578974⟩⟩,
        ⟨⟨false,62681⟩,⟨false,63238⟩⟩, ⟨⟨true,6981⟩,⟨true,6797⟩⟩,
        ⟨⟨false,691⟩,⟨false,843⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6138489090597⟩,⟨false,6140807804559⟩⟩, [
        ⟨⟨false,6114272785540⟩,⟨false,6116602489080⟩⟩,
        ⟨⟨true,515100877468⟩,⟨true,514473216595⟩⟩,
        ⟨⟨false,48252591888⟩,⟨false,48346785561⟩⟩, ⟨⟨true,4779142175⟩,⟨true,4766293212⟩⟩,
        ⟨⟨false,486017808⟩,⟨false,487704881⟩⟩, ⟨⟨true,50875153⟩,⟨true,50657975⟩⟩,
        ⟨⟨false,5366220⟩,⟨false,5393953⟩⟩, ⟨⟨true,579172⟩,⟨true,575537⟩⟩,
        ⟨⟨false,62287⟩,⟨false,62891⟩⟩, ⟨⟨true,6972⟩,⟨true,6737⟩⟩,
        ⟨⟨false,671⟩,⟨false,871⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6138489090597⟩,⟨false,6140807804559⟩⟩,
        ⟨⟨true,517494065175⟩,⟨true,516865459915⟩⟩,
        ⟨⟨false,48496546723⟩,⟨false,48591039321⟩⟩, ⟨⟨true,4804624062⟩,⟨true,4791722454⟩⟩,
        ⟨⟨false,488711716⟩,⟨false,490406725⟩⟩, ⟨⟨true,51165239⟩,⟨true,50946955⟩⟩,
        ⟨⟨false,5397532⟩,⟨false,5425411⟩⟩, ⟨⟨true,582611⟩,⟨true,578958⟩⟩,
        ⟨⟨false,62665⟩,⟨false,63270⟩⟩, ⟨⟨true,7013⟩,⟨true,6781⟩⟩,
        ⟨⟨false,675⟩,⟨false,875⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6330365502705⟩,⟨false,6332727514371⟩⟩, [
        ⟨⟨false,6306128070122⟩,⟨false,6308501178564⟩⟩,
        ⟨⟨true,512786101638⟩,⟨true,512145157840⟩⟩,
        ⟨⟨false,48294572000⟩,⟨false,48389091218⟩⟩, ⟨⟨true,4778264553⟩,⟨true,4765405426⟩⟩,
        ⟨⟨false,486037617⟩,⟨false,487725049⟩⟩, ⟨⟨true,50874705⟩,⟨true,50657472⟩⟩,
        ⟨⟨false,5366212⟩,⟨false,5393993⟩⟩, ⟨⟨true,579189⟩,⟨true,575506⟩⟩,
        ⟨⟨false,62271⟩,⟨false,62923⟩⟩, ⟨⟨true,6989⟩,⟨true,6706⟩⟩,
        ⟨⟨false,655⟩,⟨false,903⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6330365502705⟩,⟨false,6332727514371⟩⟩,
        ⟨⟨true,515178846666⟩,⟨true,514536961017⟩⟩,
        ⟨⟨false,48538536830⟩,⟨false,48633354976⟩⟩, ⟨⟨true,4803746204⟩,⟨true,4790834432⟩⟩,
        ⟨⟨false,488731531⟩,⟨false,490426900⟩⟩, ⟨⟨true,51164791⟩,⟨true,50946452⟩⟩,
        ⟨⟨false,5397524⟩,⟨false,5425451⟩⟩, ⟨⟨true,582628⟩,⟨true,578927⟩⟩,
        ⟨⟨false,62649⟩,⟨false,63302⟩⟩, ⟨⟨true,7030⟩,⟨true,6750⟩⟩,
        ⟨⟨false,659⟩,⟨false,907⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6417598463210⟩,⟨false,6419989276513⟩⟩, [
        ⟨⟨false,6393279627344⟩,⟨false,6395681750556⟩⟩,
        ⟨⟨true,509101295668⟩,⟨true,508454327684⟩⟩,
        ⟨⟨false,48456841275⟩,⟨false,48551832548⟩⟩, ⟨⟨true,4770840019⟩,⟨true,4757950899⟩⟩,
        ⟨⟨false,486389093⟩,⟨false,488078536⟩⟩, ⟨⟨true,50857578⟩,⟨true,50640186⟩⟩,
        ⟨⟨false,5367046⟩,⟨false,5394881⟩⟩, ⟨⟨true,579169⟩,⟨true,575438⟩⟩,
        ⟨⟨false,62255⟩,⟨false,62955⟩⟩, ⟨⟨true,7005⟩,⟨true,6674⟩⟩,
        ⟨⟨false,639⟩,⟨false,935⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6417598463210⟩,⟨false,6419989276513⟩⟩,
        ⟨⟨true,511490316537⟩,⟨true,510842411202⟩⟩,
        ⟨⟨false,48700982496⟩,⟨false,48796272610⟩⟩, ⟨⟨true,4796313067⟩,⟨true,4783371295⟩⟩,
        ⟨⟨false,489083437⟩,⟨false,490780818⟩⟩, ⟨⟨true,51147642⟩,⟨true,50929141⟩⟩,
        ⟨⟨false,5398361⟩,⟨false,5426341⟩⟩, ⟨⟨true,582608⟩,⟨true,578858⟩⟩,
        ⟨⟨false,62633⟩,⟨false,63334⟩⟩, ⟨⟨true,7046⟩,⟨true,6718⟩⟩,
        ⟨⟨false,643⟩,⟨false,939⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6455958520667⟩,⟨false,6458366082221⟩⟩, [
        ⟨⟨false,6431536680951⟩,⟨false,6433955699054⟩⟩,
        ⟨⟨true,506317803901⟩,⟨true,505667984444⟩⟩,
        ⟨⟨false,48662216884⟩,⟨false,48757594613⟩⟩, ⟨⟨true,4755471786⟩,⟨true,4742542104⟩⟩,
        ⟨⟨false,487554984⟩,⟨false,489248337⟩⟩, ⟨⟨true,50767980⟩,⟨true,50550177⟩⟩,
        ⟨⟨false,5373997⟩,⟨false,5401913⟩⟩, ⟨⟨true,578644⟩,⟨true,574861⟩⟩,
        ⟨⟨false,62274⟩,⟨false,63022⟩⟩, ⟨⟨true,7021⟩,⟨true,6642⟩⟩,
        ⟨⟨false,623⟩,⟨false,967⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6455958520667⟩,⟨false,6458366082221⟩⟩,
        ⟨⟨true,508699117175⟩,⟨true,508048364580⟩⟩,
        ⟨⟨false,48906942845⟩,⟨false,49002619533⟩⟩, ⟨⟨true,4780899884⟩,⟨true,4767917510⟩⟩,
        ⟨⟨false,490252828⟩,⟨false,491954124⟩⟩, ⟨⟨true,51057766⟩,⟨true,50838857⟩⟩,
        ⟨⟨false,5405336⟩,⟨false,5433395⟩⟩, ⟨⟨true,582080⟩,⟨true,578279⟩⟩,
        ⟨⟨false,62652⟩,⟨false,63401⟩⟩, ⟨⟨true,7062⟩,⟨true,6686⟩⟩,
        ⟨⟨false,627⟩,⟨false,971⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6472274659617⟩,⟨false,6474691112970⟩⟩, [
        ⟨⟨false,6447764966964⟩,⟨false,6450192948343⟩⟩,
        ⟨⟨true,504638412395⟩,⟨true,503987028338⟩⟩,
        ⟨⟨false,48837237478⟩,⟨false,48932868800⟩⟩, ⟨⟨true,4737101745⟩,⟨true,4724134450⟩⟩,
        ⟨⟨false,489496890⟩,⟨false,491195306⟩⟩, ⟨⟨true,50561260⟩,⟨true,50342790⟩⟩,
        ⟨⟨false,5396135⟩,⟨false,5424175⟩⟩, ⟨⟨true,576278⟩,⟨true,572435⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63306⟩⟩, ⟨⟨true,7017⟩,⟨true,6590⟩⟩,
        ⟨⟨false,607⟩,⟨false,999⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6472274659617⟩,⟨false,6474691112970⟩⟩,
        ⟨⟨true,507010503803⟩,⟨true,506358189634⟩⟩,
        ⟨⟨false,49082938252⟩,⟨false,49178868903⟩⟩, ⟨⟨true,4762426061⟩,⟨true,4749405985⟩⟩,
        ⟨⟨false,492205859⟩,⟨false,493912234⟩⟩, ⟨⟨true,50849844⟩,⟨true,50630268⟩⟩,
        ⟨⟨false,5427604⟩,⟨false,5455790⟩⟩, ⟨⟨true,579698⟩,⟨true,575841⟩⟩,
        ⟨⟨false,62888⟩,⟨false,63687⟩⟩, ⟨⟨true,7058⟩,⟨true,6634⟩⟩,
        ⟨⟨false,611⟩,⟨false,1003⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1025506037445⟩,⟨false,1036078264635⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1025506037445⟩,⟨false,1036078264635⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z100B1
