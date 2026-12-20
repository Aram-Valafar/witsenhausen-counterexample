import Discharge.CalEarly.P2Z53D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z53B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z53D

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

private def midA : Iv := ⟨⟨false,14759441247019⟩,⟨false,14761519338958⟩⟩
private def halfA : Iv := ⟨⟨false,3798244768518⟩,⟨false,3798292456788⟩⟩
private def midB : Iv := ⟨⟨false,22569192516580⟩,⟨false,22571386218314⟩⟩
private def halfB : Iv := ⟨⟨false,4011506501038⟩,⟨false,4011574422572⟩⟩
private def midDiff : Iv := ⟨⟨true,7809866879357⟩,⟨true,7809751269558⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889740792433⟩,⟨true,3889680750007⟩⟩,
    ⟨⟨false,129418521794⟩,⟨false,129418945860⟩⟩, ⟨⟨false,821899495⟩,⟨false,821997440⟩⟩,
    ⟨⟨true,15683343⟩,⟨true,15682324⟩⟩, ⟨⟨true,775668⟩,⟨true,775600⟩⟩,
    ⟨⟨false,14933⟩,⟨false,14938⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889680846357⟩,⟨false,3889740728553⟩⟩,
    ⟨⟨false,131995591240⟩,⟨false,131996580878⟩⟩, ⟨⟨false,1174591501⟩,⟨false,1174689249⟩⟩,
    ⟨⟨true,13619519⟩,⟨true,13619391⟩⟩, ⟨⟨true,1042900⟩,⟨true,1042802⟩⟩,
    ⟨⟨false,10935⟩,⟨false,10939⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1165256850816⟩,⟨false,1165587657878⟩⟩, [
        ⟨⟨false,1158994329061⟩,⟨false,1159328865083⟩⟩,
        ⟨⟨true,119981045933⟩,⟨true,119874688910⟩⟩,
        ⟨⟨false,12477238596⟩,⟨false,12496333394⟩⟩, ⟨⟨true,1309595884⟩,⟨true,1306697609⟩⟩,
        ⟨⟨false,137658222⟩,⟨false,138064377⟩⟩, ⟨⟨true,14638882⟩,⟨true,14584488⟩⟩,
        ⟨⟨false,1553535⟩,⟨false,1560635⟩⟩, ⟨⟨true,167251⟩,⟨true,166320⟩⟩,
        ⟨⟨false,17879⟩,⟨false,18024⟩⟩, ⟨⟨true,1969⟩,⟨true,1913⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1165256850816⟩,⟨false,1165587657878⟩⟩,
        ⟨⟨true,120636980643⟩,⟨true,120530560279⟩⟩,
        ⟨⟨false,12546335505⟩,⟨false,12565487710⟩⟩, ⟨⟨true,1316928490⟩,⟨true,1314018451⟩⟩,
        ⟨⟨false,138438067⟩,⟨false,138846111⟩⟩, ⟨⟨true,14722658⟩,⟨true,14667986⟩⟩,
        ⟨⟨false,1562520⟩,⟨false,1569655⟩⟩, ⟨⟨true,168225⟩,⟨true,167287⟩⟩,
        ⟨⟨false,17982⟩,⟨false,18128⟩⟩, ⟨⟨true,1980⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1967491891285⟩,⟨false,1967999426758⟩⟩, [
        ⟨⟨false,1958965896878⟩,⟨false,1959479303307⟩⟩,
        ⟨⟨true,179767287464⟩,⟨true,179597642614⟩⟩,
        ⟨⟨false,16990892950⟩,⟨false,17018907943⟩⟩, ⟨⟨true,1655736854⟩,⟨true,1651812880⟩⟩,
        ⟨⟨false,164334791⟩,⟨false,164848918⟩⟩, ⟨⟨true,16732676⟩,⟨true,16667414⟩⟩,
        ⟨⟨false,1717670⟩,⟨false,1725860⟩⟩, ⟨⟨true,180413⟩,⟨true,179349⟩⟩,
        ⟨⟨false,18902⟩,⟨false,19101⟩⟩, ⟨⟨true,2078⟩,⟨true,1973⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1967491891285⟩,⟨false,1967999426758⟩⟩,
        ⟨⟨true,180596303059⟩,⟨true,180426583621⟩⟩,
        ⟨⟨false,17073368051⟩,⟨false,17101455807⟩⟩, ⟨⟨true,1664116477⟩,⟨true,1660178336⟩⟩,
        ⟨⟨false,165196963⟩,⟨false,165713270⟩⟩, ⟨⟨true,16823027⟩,⟨true,16757459⟩⟩,
        ⟨⟨false,1727177⟩,⟨false,1735406⟩⟩, ⟨⟨true,181432⟩,⟨true,180358⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19210⟩⟩, ⟨⟨true,2089⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2503605125828⟩,⟨false,2504196984745⟩⟩, [
        ⟨⟨false,2494499958443⟩,⟨false,2495098607550⟩⟩,
        ⟨⟨true,204270439354⟩,⟨true,204063156650⟩⟩,
        ⟨⟨false,18145830171⟩,⟨false,18177421539⟩⟩, ⟨⟨true,1712126576⟩,⟨true,1707932027⟩⟩,
        ⟨⟨false,167130060⟩,⟨false,167662981⟩⟩, ⟨⟨true,16876102⟩,⟨true,16809568⟩⟩,
        ⟨⟨false,1725010⟩,⟨false,1733317⟩⟩, ⟨⟨true,180827⟩,⟨true,179712⟩⟩,
        ⟨⟨false,18902⟩,⟨false,19149⟩⟩, ⟨⟨true,2110⟩,⟨true,1957⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2503605125828⟩,⟨false,2504196984745⟩⟩,
        ⟨⟨true,205127603012⟩,⟨true,204920239664⟩⟩,
        ⟨⟨false,18229707022⟩,⟨false,18261374159⟩⟩, ⟨⟨true,1720577793⟩,⟨true,1716368776⟩⟩,
        ⟨⟨false,167995924⟩,⟨false,168531046⟩⟩, ⟨⟨true,16966654⟩,⟨true,16899803⟩⟩,
        ⟨⟨false,1734526⟩,⟨false,1742872⟩⟩, ⟨⟨true,181847⟩,⟨true,180722⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19258⟩⟩, ⟨⟨true,2121⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2851370492827⟩,⟨false,2851995343050⟩⟩, [
        ⟨⟨false,2842205325467⟩,⟨false,2842837134494⟩⟩,
        ⟨⟨true,210036534035⟩,⟨true,209806594457⟩⟩,
        ⟨⟨false,18265171793⟩,⟨false,18297708893⟩⟩, ⟨⟨true,1714907087⟩,⟨true,1710678790⟩⟩,
        ⟨⟨false,167196940⟩,⟨false,167731060⟩⟩, ⟨⟨true,16877853⟩,⟨true,16811239⟩⟩,
        ⟨⟨false,1725033⟩,⟨false,1733389⟩⟩, ⟨⟨true,180859⟩,⟨true,179696⟩⟩,
        ⟨⟨false,18886⟩,⟨false,19181⟩⟩, ⟨⟨true,2142⟩,⟨true,1941⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2851370492827⟩,⟨false,2851995343050⟩⟩,
        ⟨⟨true,210895081202⟩,⟨true,210665058010⟩⟩,
        ⟨⟨false,18349082267⟩,⟨false,18381695376⟩⟩, ⟨⟨true,1723359165⟩,⟨true,1719116385⟩⟩,
        ⟨⟨false,168062826⟩,⟨false,168599148⟩⟩, ⟨⟨true,16968405⟩,⟨true,16901474⟩⟩,
        ⟨⟨false,1734549⟩,⟨false,1742944⟩⟩, ⟨⟨true,181879⟩,⟨true,180706⟩⟩,
        ⟨⟨false,18992⟩,⟨false,19290⟩⟩, ⟨⟨true,2153⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3070336519953⟩,⟨false,3070982974979⟩⟩, [
        ⟨⟨false,3061145514065⟩,⟨false,3061799045845⟩⟩,
        ⟨⟨true,207239757337⟩,⟨true,206995835411⟩⟩,
        ⟨⟨false,18316528431⟩,⟨false,18349458282⟩⟩, ⟨⟨true,1713830105⟩,⟨true,1709589215⟩⟩,
        ⟨⟨false,167221196⟩,⟨false,167755759⟩⟩, ⟨⟨true,16877299⟩,⟨true,16810630⟩⟩,
        ⟨⟨false,1725027⟩,⟨false,1733432⟩⟩, ⟨⟨true,180875⟩,⟨true,179664⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19213⟩⟩, ⟨⟨true,2158⟩,⟨true,1909⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3070336519953⟩,⟨false,3070982974979⟩⟩,
        ⟨⟨true,208097761165⟩,⟨true,207853758893⟩⟩,
        ⟨⟨false,18400451112⟩,⟨false,18433457033⟩⟩, ⟨⟨true,1722281899⟩,⟨true,1718026517⟩⟩,
        ⟨⟨false,168087088⟩,⟨false,168623853⟩⟩, ⟨⟨true,16967851⟩,⟨true,16900865⟩⟩,
        ⟨⟨false,1734543⟩,⟨false,1742987⟩⟩, ⟨⟨true,181895⟩,⟨true,180674⟩⟩,
        ⟨⟨false,18976⟩,⟨false,19322⟩⟩, ⟨⟨true,2169⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3204157816121⟩,⟨false,3204828373781⟩⟩, [
        ⟨⟨false,3194841883113⟩,⟨false,3195519824840⟩⟩,
        ⟨⟨true,201582315103⟩,⟨true,201329509382⟩⟩,
        ⟨⟨false,18565603653⟩,⟨false,18599208074⟩⟩, ⟨⟨true,1702459181⟩,⟨true,1698171720⟩⟩,
        ⟨⟨false,167757233⟩,⟨false,168294930⟩⟩, ⟨⟨true,16851337⟩,⟨true,16784434⟩⟩,
        ⟨⟨false,1726293⟩,⟨false,1734756⟩⟩, ⟨⟨true,180833⟩,⟨true,179574⟩⟩,
        ⟨⟨false,18854⟩,⟨false,19245⟩⟩, ⟨⟨true,2174⟩,⟨true,1877⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3204157816121⟩,⟨false,3204828373781⟩⟩,
        ⟨⟨true,202434614526⟩,⟨true,202181736562⟩⟩,
        ⟨⟨false,18649795373⟩,⟨false,18683475710⟩⟩, ⟨⟨true,1710897945⟩,⟨true,1706595955⟩⟩,
        ⟨⟨false,168623767⟩,⟨false,169163678⟩⟩, ⟨⟨true,16941856⟩,⟨true,16874638⟩⟩,
        ⟨⟨false,1735811⟩,⟨false,1744312⟩⟩, ⟨⟨true,181853⟩,⟨true,180584⟩⟩,
        ⟨⟨false,18960⟩,⟨false,19354⟩⟩, ⟨⟨true,2185⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3283544621883⟩,⟨false,3284236051287⟩⟩, [
        ⟨⟨false,3274019745946⟩,⟨false,3274718855914⟩⟩,
        ⟨⟨true,195878657128⟩,⟨true,195620086416⟩⟩,
        ⟨⟨false,18982238795⟩,⟨false,19016591091⟩⟩, ⟨⟨true,1671604211⟩,⟨true,1667240217⟩⟩,
        ⟨⟨false,170072453⟩,⟨false,170617915⟩⟩, ⟨⟨true,16675444⟩,⟨true,16607740⟩⟩,
        ⟨⟨false,1739798⟩,⟨false,1748371⟩⟩, ⟨⟨true,179804⟩,⟨true,178494⟩⟩,
        ⟨⟨false,18913⟩,⟨false,19352⟩⟩, ⟨⟨true,2189⟩,⟨true,1844⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3283544621883⟩,⟨false,3284236051287⟩⟩,
        ⟨⟨true,196715483560⟩,⟨true,196456849257⟩⟩,
        ⟨⟨false,19067591756⟩,⟨false,19102019975⟩⟩, ⟨⟨true,1679954728⟩,⟨true,1675576142⟩⟩,
        ⟨⟨false,170945766⟩,⟨false,171493463⟩⟩, ⟨⟨true,16765435⟩,⟨true,16697420⟩⟩,
        ⟨⟨false,1749358⟩,⟨false,1757971⟩⟩, ⟨⟨true,180823⟩,⟨true,179499⟩⟩,
        ⟨⟨false,19019⟩,⟨false,19462⟩⟩, ⟨⟨true,2200⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3329258280061⟩,⟨false,3329965575473⟩⟩, [
        ⟨⟨false,3319494598257⟩,⟨false,3320209785701⟩⟩,
        ⟨⟨true,191243446787⟩,⟨true,190981094156⟩⟩,
        ⟨⟨false,19458020600⟩,⟨false,19493042252⟩⟩, ⟨⟨true,1622421419⟩,⟨true,1617961936⟩⟩,
        ⟨⟨false,175192118⟩,⟨false,175750091⟩⟩, ⟨⟨true,16138925⟩,⟨true,16069547⟩⟩,
        ⟨⟨false,1796384⟩,⟨false,1805195⟩⟩, ⟨⟨true,173817⟩,⟨true,172436⟩⟩,
        ⟨⟨false,19530⟩,⟨false,20019⟩⟩, ⟨⟨true,2142⟩,⟨true,1749⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3329258280061⟩,⟨false,3329965575473⟩⟩,
        ⟨⟨true,192055587589⟩,⟨true,191793177525⟩⟩,
        ⟨⟨false,19545943301⟩,⟨false,19581041517⟩⟩, ⟨⟨true,1630502595⟩,⟨true,1626028338⟩⟩,
        ⟨⟨false,176093845⟩,⟨false,176654091⟩⟩, ⟨⟨true,16225902⟩,⟨true,16156206⟩⟩,
        ⟨⟨false,1806265⟩,⟨false,1815118⟩⟩, ⟨⟨true,174801⟩,⟨true,173405⟩⟩,
        ⟨⟨false,19641⟩,⟨false,20133⟩⟩, ⟨⟨true,2153⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3129824897122⟩,⟨false,3131157223425⟩⟩, [
        ⟨⟨false,3112194982386⟩,⟨false,3113533450916⟩⟩,
        ⟨⟨true,329961184010⟩,⟨true,329608644162⟩⟩,
        ⟨⟨false,35121103445⟩,⟨false,35182687897⟩⟩, ⟨⟨true,3773625868⟩,⟨true,3764282985⟩⟩,
        ⟨⟨false,405727939⟩,⟨false,407048726⟩⟩, ⟨⟨true,44144457⟩,⟨true,43965324⟩⟩,
        ⟨⟨false,4788336⟩,⟨false,4812019⟩⟩, ⟨⟨true,527087⟩,⟨true,523989⟩⟩,
        ⟨⟨false,57584⟩,⟨false,58009⟩⟩, ⟨⟨true,6426⟩,⟨true,6339⟩⟩,
        ⟨⟨false,679⟩,⟨false,736⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3129824897122⟩,⟨false,3131157223425⟩⟩,
        ⟨⟨true,331851537305⟩,⟨true,331498279307⟩⟩,
        ⟨⟨false,35324781494⟩,⟨false,35386600356⟩⟩, ⟨⟨true,3795740798⟩,⟨true,3786354555⟩⟩,
        ⟨⟨false,408131874⟩,⟨false,409459440⟩⟩, ⟨⟨true,44408519⟩,⟨true,44228398⟩⟩,
        ⟨⟨false,4817257⟩,⟨false,4841070⟩⟩, ⟨⟨true,530298⟩,⟨true,527180⟩⟩,
        ⟨⟨false,57935⟩,⟨false,58366⟩⟩, ⟨⟨true,6467⟩,⟨true,6380⟩⟩,
        ⟨⟨false,685⟩,⟨false,740⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4768165015625⟩,⟨false,4770078551702⟩⟩, [
        ⟨⟨false,4745645909836⟩,⟨false,4747568803494⟩⟩,
        ⟨⟨true,455573853778⟩,⟨true,455064930495⟩⟩,
        ⟨⟨false,44870223209⟩,⟨false,44953403393⟩⟩, ⟨⟨true,4542114563⟩,⟨true,4530272278⟩⟩,
        ⟨⟨false,466531265⟩,⟨false,468119012⟩⟩, ⟨⟨true,49043943⟩,⟨true,48837501⟩⟩,
        ⟨⟨false,5182099⟩,⟨false,5208532⟩⟩, ⟨⟨true,559444⟩,⟨true,556048⟩⟩,
        ⟨⟨false,60195⟩,⟨false,60685⟩⟩, ⟨⟨true,6669⟩,⟨true,6530⟩⟩,
        ⟨⟨false,675⟩,⟨false,781⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4768165015625⟩,⟨false,4770078551702⟩⟩,
        ⟨⟨true,457848513888⟩,⟨true,457338720118⟩⟩,
        ⟨⟨false,45104395855⟩,⟨false,45187856889⟩⟩, ⟨⟨true,4566679761⟩,⟨true,4554787466⟩⟩,
        ⟨⟨false,469132703⟩,⟨false,470728021⟩⟩, ⟨⟨true,49324179⟩,⟨true,49116663⟩⟩,
        ⟨⟨false,5212341⟩,⟨false,5238911⟩⟩, ⟨⟨true,562767⟩,⟨true,559347⟩⟩,
        ⟨⟨false,60555⟩,⟨false,61050⟩⟩, ⟨⟨true,6712⟩,⟨true,6572⟩⟩,
        ⟨⟨false,681⟩,⟨false,785⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5597775644079⟩,⟨false,5599925255056⟩⟩, [
        ⟨⟨false,5574292620389⟩,⟨false,5576452743952⟩⟩,
        ⟨⟨true,494939949655⟩,⟨true,494362700226⟩⟩,
        ⟨⟨false,46792422001⟩,⟨false,46882073774⟩⟩, ⟨⟨true,4639201710⟩,⟨true,4626860819⟩⟩,
        ⟨⟨false,471497155⟩,⟨false,473120327⟩⟩, ⟨⟨true,49306625⟩,⟨true,49097739⟩⟩,
        ⟨⟨false,5195941⟩,⟨false,5222566⟩⟩, ⟨⟨true,560225⟩,⟨true,556776⟩⟩,
        ⟨⟨false,60215⟩,⟨false,60753⟩⟩, ⟨⟨true,6701⟩,⟨true,6514⟩⟩,
        ⟨⟨false,659⟩,⟨false,813⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5597775644079⟩,⟨false,5599925255056⟩⟩,
        ⟨⟨true,497263076976⟩,⟨true,496684925745⟩⟩,
        ⟨⟨false,47029084919⟩,⟨false,47119024075⟩⟩, ⟨⟨true,4663898041⟩,⟨true,4651506522⟩⟩,
        ⟨⟨false,474105546⟩,⟨false,475736332⟩⟩, ⟨⟨true,49587242⟩,⟨true,49377271⟩⟩,
        ⟨⟨false,5226203⟩,⟨false,5252969⟩⟩, ⟨⟨true,563551⟩,⟨true,560075⟩⟩,
        ⟨⟨false,60575⟩,⟨false,61118⟩⟩, ⟨⟨true,6744⟩,⟨true,6556⟩⟩,
        ⟨⟨false,665⟩,⟨false,817⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6004154101327⟩,⟨false,6006391126117⟩⟩, [
        ⟨⟨false,5980591922298⟩,⟨false,5982839630339⟩⟩,
        ⟨⟨true,502189956609⟩,⟨true,501582916947⟩⟩,
        ⟨⟨false,46949892361⟩,⟨false,47040835550⟩⟩, ⟨⟨true,4643020154⟩,⟨true,4630631311⟩⟩,
        ⟨⟨false,471592261⟩,⟨false,473217181⟩⟩, ⟨⟨true,49309189⟩,⟨true,49100203⟩⟩,
        ⟨⟨false,5195988⟩,⟨false,5222661⟩⟩, ⟨⟨true,560257⟩,⟨true,556760⟩⟩,
        ⟨⟨false,60199⟩,⟨false,60785⟩⟩, ⟨⟨true,6733⟩,⟨true,6498⟩⟩,
        ⟨⟨false,643⟩,⟨false,845⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6004154101327⟩,⟨false,6006391126117⟩⟩,
        ⟨⟨true,504514984117⟩,⟨true,503907037351⟩⟩,
        ⟨⟨false,47186603082⟩,⟨false,47277834043⟩⟩, ⟨⟨true,4667717748⟩,⟨true,4655278263⟩⟩,
        ⟨⟨false,474200688⟩,⟨false,475833219⟩⟩, ⟨⟨true,49589806⟩,⟨true,49379737⟩⟩,
        ⟨⟨false,5226250⟩,⟨false,5253064⟩⟩, ⟨⟨true,563583⟩,⟨true,560059⟩⟩,
        ⟨⟨false,60559⟩,⟨false,61150⟩⟩, ⟨⟨true,6776⟩,⟨true,6540⟩⟩,
        ⟨⟨false,649⟩,⟨false,849⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6196709989950⟩,⟨false,6198989639738⟩⟩, [
        ⟨⟨false,6173126572674⟩,⟨false,6175417012176⟩⟩,
        ⟨⟨true,499863418515⟩,⟨true,499243162583⟩⟩,
        ⟨⟨false,46992094968⟩,⟨false,47083363027⟩⟩, ⟨⟨true,4642137911⟩,⟨true,4629738908⟩⟩,
        ⟨⟨false,471612168⟩,⟨false,473237453⟩⟩, ⟨⟨true,49308737⟩,⟨true,49099698⟩⟩,
        ⟨⟨false,5195980⟩,⟨false,5222701⟩⟩, ⟨⟨true,560274⟩,⟨true,556729⟩⟩,
        ⟨⟨false,60183⟩,⟨false,60817⟩⟩, ⟨⟨true,6750⟩,⟨true,6467⟩⟩,
        ⟨⟨false,627⟩,⟨false,877⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6196709989950⟩,⟨false,6198989639738⟩⟩,
        ⟨⟨true,502188001032⟩,⟨true,501566840542⟩⟩,
        ⟨⟨false,47228815732⟩,⟨false,47320371569⟩⟩, ⟨⟨true,4666835265⟩,⟨true,4654385620⟩⟩,
        ⟨⟨false,474220601⟩,⟨false,475853498⟩⟩, ⟨⟨true,49589354⟩,⟨true,49379232⟩⟩,
        ⟨⟨false,5226242⟩,⟨false,5253104⟩⟩, ⟨⟨true,563600⟩,⟨true,560028⟩⟩,
        ⟨⟨false,60543⟩,⟨false,61182⟩⟩, ⟨⟨true,6793⟩,⟨true,6509⟩⟩,
        ⟨⟨false,633⟩,⟨false,881⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6284966723382⟩,⟨false,6287275073719⟩⟩, [
        ⟨⟨false,6261300968819⟩,⟨false,6263620322520⟩⟩,
        ⟨⟨true,496135756871⟩,⟨true,495509449662⟩⟩,
        ⟨⟨false,47156230112⟩,⟨false,47247971517⟩⟩, ⟨⟨true,4634629363⟩,⟨true,4622200261⟩⟩,
        ⟨⟨false,471967538⟩,⟨false,473594845⟩⟩, ⟨⟨true,49291427⟩,⟨true,49082226⟩⟩,
        ⟨⟨false,5196823⟩,⟨false,5223599⟩⟩, ⟨⟨true,560253⟩,⟨true,556659⟩⟩,
        ⟨⟨false,60167⟩,⟨false,60849⟩⟩, ⟨⟨true,6766⟩,⟨true,6435⟩⟩,
        ⟨⟨false,611⟩,⟨false,909⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6284966723382⟩,⟨false,6287275073719⟩⟩,
        ⟨⟨true,498456573156⟩,⟨true,497829365914⟩⟩,
        ⟨⟨false,47393129218⟩,⟨false,47485158314⟩⟩, ⟨⟨true,4659318022⟩,⟨true,4646838261⟩⟩,
        ⟨⟨false,474576406⟩,⟨false,476211326⟩⟩, ⟨⟨true,49572020⟩,⟨true,49361737⟩⟩,
        ⟨⟨false,5227086⟩,⟨false,5254002⟩⟩, ⟨⟨true,563578⟩,⟨true,559958⟩⟩,
        ⟨⟨false,60527⟩,⟨false,61214⟩⟩, ⟨⟨true,6809⟩,⟨true,6477⟩⟩,
        ⟨⟨false,617⟩,⟨false,913⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6324098042090⟩,⟨false,6326423255313⟩⟩, [
        ⟨⟨false,6300327298897⟩,⟨false,6302663663781⟩⟩,
        ⟨⟨true,493297442192⟩,⟨true,492668247839⟩⟩,
        ⟨⟨false,47365565949⟩,⟨false,47457698408⟩⟩, ⟨⟨true,4618971239⟩,⟨true,4606501146⟩⟩,
        ⟨⟨false,473154918⟩,⟨false,474786173⟩⟩, ⟨⟨true,49200219⟩,⟨true,48990602⟩⟩,
        ⟨⟨false,5203899⟩,⟨false,5230754⟩⟩, ⟨⟨true,559717⟩,⟨true,556072⟩⟩,
        ⟨⟨false,60187⟩,⟨false,60917⟩⟩, ⟨⟨true,6782⟩,⟨true,6403⟩⟩,
        ⟨⟨false,595⟩,⟨false,941⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6324098042090⟩,⟨false,6326423255313⟩⟩,
        ⟨⟨true,495610405606⟩,⟨true,494980315477⟩⟩,
        ⟨⟨false,47603060561⟩,⟨false,47695480829⟩⟩, ⟨⟨true,4643614136⟩,⟨true,4631093355⟩⟩,
        ⟨⟨false,475767349⟩,⟨false,477406217⟩⟩, ⟨⟨true,49480531⟩,⟨true,49269831⟩⟩,
        ⟨⟨false,5234182⟩,⟨false,5261179⟩⟩, ⟨⟨true,563040⟩,⟨true,559371⟩⟩,
        ⟨⟨false,60547⟩,⟨false,61282⟩⟩, ⟨⟨true,6825⟩,⟨true,6445⟩⟩,
        ⟨⟨false,601⟩,⟨false,945⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6340881699423⟩,⟨false,6343215951965⟩⟩, [
        ⟨⟨false,6317020684845⟩,⟨false,6319366161987⟩⟩,
        ⟨⟨true,491570859691⟩,⟨true,490940072480⟩⟩,
        ⟨⟨false,47545406428⟩,⟨false,47637797858⟩⟩, ⟨⟨true,4600105586⟩,⟨true,4587597145⟩⟩,
        ⟨⟨false,475148122⟩,⟨false,476784531⟩⟩, ⟨⟨true,48988155⟩,⟨true,48777860⟩⟩,
        ⟨⟨false,5226598⟩,⟨false,5253579⟩⟩, ⟨⟨true,557290⟩,⟨true,553587⟩⟩,
        ⟨⟨false,60432⟩,⟨false,61212⟩⟩, ⟨⟨true,6778⟩,⟨true,6351⟩⟩,
        ⟨⟨false,579⟩,⟨false,973⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6340881699423⟩,⟨false,6343215951965⟩⟩,
        ⟨⟨true,493874352553⟩,⟨true,493242672646⟩⟩,
        ⟨⟨false,47783901592⟩,⟨false,47876581205⟩⟩, ⟨⟨true,4624642020⟩,⟨true,4612082798⟩⟩,
        ⟨⟨false,477771962⟩,⟨false,479415994⟩⟩, ⟨⟨true,49267241⟩,⟨true,49055856⟩⟩,
        ⟨⟨false,5257013⟩,⟨false,5284134⟩⟩, ⟨⟨true,560598⟩,⟨true,556874⟩⟩,
        ⟨⟨false,60794⟩,⟨false,61577⟩⟩, ⟨⟨true,6821⟩,⟨true,6393⟩⟩,
        ⟨⟨false,585⟩,⟨false,977⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,31716681570⟩,⟨false,42288908761⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,31716681570⟩,⟨false,42288908761⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z53B1
