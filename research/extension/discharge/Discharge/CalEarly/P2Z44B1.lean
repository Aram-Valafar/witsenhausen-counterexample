import Discharge.CalEarly.P2Z44D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z44B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z44D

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

private def midA : Iv := ⟨⟨false,14722039640423⟩,⟨false,14724118016900⟩⟩
private def halfA : Iv := ⟨⟨false,3797387341414⟩,⟨false,3797435097272⟩⟩
private def midB : Iv := ⟨⟨false,22529711649268⟩,⟨false,22531905756118⟩⟩
private def halfB : Iv := ⟨⟨false,4010284667426⟩,⟨false,4010352641950⟩⟩
private def midDiff : Iv := ⟨⟨true,7807787739220⟩,⟨true,7807672008842⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888663899683⟩,⟨true,3888604141418⟩⟩,
    ⟨⟨false,129410911530⟩,⟨false,129411337147⟩⟩, ⟨⟨false,820136533⟩,⟨false,820234506⟩⟩,
    ⟨⟨true,15701572⟩,⟨true,15700550⟩⟩, ⟨⟨true,774528⟩,⟨true,774459⟩⟩,
    ⟨⟨false,14963⟩,⟨false,14969⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888603596392⟩,⟨false,3888664477185⟩⟩,
    ⟨⟨false,131977802029⟩,⟨false,131978793363⟩⟩, ⟨⟨false,1172832582⟩,⟨false,1172930356⟩⟩,
    ⟨⟨true,13621712⟩,⟨true,13621582⟩⟩, ⟨⟨true,1041226⟩,⟨true,1041128⟩⟩,
    ⟨⟨false,10949⟩,⟨false,10953⟩⟩, ⟨⟨false,1347⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1160104234765⟩,⟨false,1160433185640⟩⟩, [
        ⟨⟨false,1153870392706⟩,⟨false,1154203029908⟩⟩,
        ⟨⟨true,119440983378⟩,⟨true,119335467062⟩⟩,
        ⟨⟨false,12420164020⟩,⟨false,12439100956⟩⟩, ⟨⟨true,1303496638⟩,⟨true,1300622631⟩⟩,
        ⟨⟨false,137008129⟩,⟨false,137410869⟩⟩, ⟨⟨true,14568503⟩,⟨true,14514561⟩⟩,
        ⟨⟨false,1545978⟩,⟨false,1553019⟩⟩, ⟨⟨true,166422⟩,⟨true,165497⟩⟩,
        ⟨⟨false,17786⟩,⟨false,17935⟩⟩, ⟨⟨true,1962⟩,⟨true,1902⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1160104234765⟩,⟨false,1160433185640⟩⟩,
        ⟨⟨true,120093866080⟩,⟨true,119988285767⟩⟩,
        ⟨⟨false,12488934257⟩,⟨false,12507928244⟩⟩, ⟨⟨true,1310794027⟩,⟨true,1307908329⟩⟩,
        ⟨⟨false,137784175⟩,⟨false,138188794⟩⟩, ⟨⟨true,14651857⟩,⟨true,14597651⟩⟩,
        ⟨⟨false,1554913⟩,⟨false,1561993⟩⟩, ⟨⟨true,167394⟩,⟨true,166461⟩⟩,
        ⟨⟨false,17894⟩,⟨false,18040⟩⟩, ⟨⟨true,1971⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1959779414707⟩,⟨false,1960284246395⟩⟩, [
        ⟨⟨false,1951289787018⟩,⟨false,1951800426742⟩⟩,
        ⟨⟨true,179030228529⟩,⟨true,178861874731⟩⟩,
        ⟨⟨false,16918520952⟩,⟨false,16946313313⟩⟩, ⟨⟨true,1648427610⟩,⟨true,1644535341⟩⟩,
        ⟨⟨false,163589278⟩,⟨false,164099217⟩⟩, ⟨⟨true,16654583⟩,⟨true,16589851⟩⟩,
        ⟨⟨false,1709496⟩,⟨false,1717620⟩⟩, ⟨⟨true,179536⟩,⟨true,178475⟩⟩,
        ⟨⟨false,18804⟩,⟨false,19008⟩⟩, ⟨⟨true,2071⟩,⟨true,1962⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1959779414707⟩,⟨false,1960284246395⟩⟩,
        ⟨⟨true,179855588180⟩,⟨true,179687158817⟩⟩,
        ⟨⟨false,17000621440⟩,⟨false,17028486130⟩⟩, ⟨⟨true,1656768169⟩,⟨true,1652861817⟩⟩,
        ⟨⟨false,164447339⟩,⟨false,164959449⟩⟩, ⟨⟨true,16744486⟩,⟨true,16679459⟩⟩,
        ⟨⟨false,1718955⟩,⟨false,1727122⟩⟩, ⟨⟨true,180549⟩,⟨true,179483⟩⟩,
        ⟨⟨false,18917⟩,⟨false,19116⟩⟩, ⟨⟨true,2080⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2494849882619⟩,⟨false,2495438675231⟩⟩, [
        ⟨⟨false,2485782378354⟩,⟨false,2486377890768⟩⟩,
        ⟨⟨true,203482000908⟩,⟨true,203276243576⟩⟩,
        ⟨⟨false,18070885464⟩,⟨false,18102232408⟩⟩, ⟨⟨true,1704683545⟩,⟨true,1700522301⟩⟩,
        ⟨⟨false,166377635⟩,⟨false,166906252⟩⟩, ⟨⟨true,16797636⟩,⟨true,16731636⟩⟩,
        ⟨⟨false,1716815⟩,⟨false,1725057⟩⟩, ⟨⟨true,179950⟩,⟨true,178837⟩⟩,
        ⟨⟨false,18804⟩,⟨false,19056⟩⟩, ⟨⟨true,2103⟩,⟨true,1946⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2494849882619⟩,⟨false,2495438675231⟩⟩,
        ⟨⟨true,204335442124⟩,⟨true,204129603086⟩⟩,
        ⟨⟨false,18154384218⟩,⟨false,18185806491⟩⟩, ⟨⟨true,1713095512⟩,⟨true,1708919887⟩⟩,
        ⟨⟨false,167239372⟩,⟨false,167770190⟩⟩, ⟨⟨true,16887736⟩,⟨true,16821438⟩⟩,
        ⟨⟨false,1726284⟩,⟨false,1734568⟩⟩, ⟨⟨true,180963⟩,⟨true,179846⟩⟩,
        ⟨⟨false,18917⟩,⟨false,19164⟩⟩, ⟨⟨true,2112⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2842377296693⟩,⟨false,2842998923309⟩⟩, [
        ⟨⟨false,2833249866758⟩,⟨false,2833878380260⟩⟩,
        ⟨⟨true,209242167107⟩,⟨true,209013869474⟩⟩,
        ⟨⟨false,18190082165⟩,⟨false,18222370586⟩⟩, ⟨⟨true,1707460135⟩,⟨true,1703265288⟩⟩,
        ⟨⟨false,166444413⟩,⟨false,166974224⟩⟩, ⟨⟨true,16799384⟩,⟨true,16733305⟩⟩,
        ⟨⟨false,1716838⟩,⟨false,1725129⟩⟩, ⟨⟨true,179982⟩,⟨true,178821⟩⟩,
        ⟨⟨false,18788⟩,⟨false,19088⟩⟩, ⟨⟨true,2135⟩,⟨true,1930⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2842377296693⟩,⟨false,2842998923309⟩⟩,
        ⟨⟨true,210096989910⟩,⟨true,209868607594⟩⟩,
        ⟨⟨false,18273614489⟩,⟨false,18305978485⟩⟩, ⟨⟨true,1715872961⟩,⟨true,1711663718⟩⟩,
        ⟨⟨false,167306173⟩,⟨false,167838186⟩⟩, ⟨⟨true,16889485⟩,⟨true,16823107⟩⟩,
        ⟨⟨false,1726307⟩,⟨false,1734640⟩⟩, ⟨⟨true,180995⟩,⟨true,179830⟩⟩,
        ⟨⟨false,18901⟩,⟨false,19196⟩⟩, ⟨⟨true,2144⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3061472861025⟩,⟨false,3062116017290⟩⟩, [
        ⟨⟨false,3052319567203⟩,⟨false,3052969727651⟩⟩,
        ⟨⟨true,206442849452⟩,⟨true,206200622476⟩⟩,
        ⟨⟨false,18241490696⟩,⟨false,18274170817⟩⟩, ⟨⟨true,1706382000⟩,⟨true,1702174581⟩⟩,
        ⟨⟨false,166468695⟩,⟨false,166998948⟩⟩, ⟨⟨true,16798830⟩,⟨true,16732696⟩⟩,
        ⟨⟨false,1716832⟩,⟨false,1725172⟩⟩, ⟨⟨true,179998⟩,⟨true,178789⟩⟩,
        ⟨⟨false,18772⟩,⟨false,19120⟩⟩, ⟨⟨true,2151⟩,⟨true,1898⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3061472861025⟩,⟨false,3062116017290⟩⟩,
        ⟨⟨true,207297128346⟩,⟨true,207054819951⟩⟩,
        ⟨⟨false,18325035245⟩,⟨false,18357790996⟩⟩, ⟨⟨true,1714794537⟩,⟨true,1710572719⟩⟩,
        ⟨⟨false,167330462⟩,⟨false,167862916⟩⟩, ⟨⟨true,16888931⟩,⟨true,16822498⟩⟩,
        ⟨⟨false,1726301⟩,⟨false,1734683⟩⟩, ⟨⟨true,181011⟩,⟨true,179798⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19228⟩⟩, ⟨⟨true,2160⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3195546073106⟩,⟨false,3196213317951⟩⟩, [
        ⟨⟨false,3186267607696⟩,⟨false,3186942163073⟩⟩,
        ⟨⟨true,200774492323⟩,⟨true,200523400741⟩⟩,
        ⟨⟨false,18491056426⟩,⟨false,18524409355⟩⟩, ⟨⟨true,1694988345⟩,⟨true,1690734442⟩⟩,
        ⟨⟨false,167005813⟩,⟨false,167539200⟩⟩, ⟨⟨true,16772815⟩,⟨true,16706448⟩⟩,
        ⟨⟨false,1718102⟩,⟨false,1726497⟩⟩, ⟨⟨true,179956⟩,⟨true,178699⟩⟩,
        ⟨⟨false,18756⟩,⟨false,19152⟩⟩, ⟨⟨true,2167⟩,⟨true,1866⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3195546073106⟩,⟨false,3196213317951⟩⟩,
        ⟨⟨true,201623055462⟩,⟨true,201371890559⟩⟩,
        ⟨⟨false,18574870556⟩,⟨false,18608298962⟩⟩, ⟨⟨true,1703387823⟩,⟨true,1699119492⟩⟩,
        ⟨⟨false,167868228⟩,⟨false,168403818⟩⟩, ⟨⟨true,16862882⟩,⟨true,16796220⟩⟩,
        ⟨⟨false,1727573⟩,⟨false,1736011⟩⟩, ⟨⟨true,180969⟩,⟨true,179708⟩⟩,
        ⟨⟨false,18869⟩,⟨false,19260⟩⟩, ⟨⟨true,2176⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3275186002802⟩,⟨false,3275874147316⟩⟩, [
        ⟨⟨false,3265697932866⟩,⟨false,3266393683817⟩⟩,
        ⟨⟨true,195052687419⟩,⟨true,194795832812⟩⟩,
        ⟨⟨false,18909013877⟩,⟨false,18943113975⟩⟩, ⟨⟨true,1664035755⟩,⟨true,1659705415⟩⟩,
        ⟨⟨false,169328326⟩,⟨false,169869472⟩⟩, ⟨⟨true,16596370⟩,⟨true,16529206⟩⟩,
        ⟨⟨false,1731648⟩,⟨false,1740155⟩⟩, ⟨⟨true,178926⟩,⟨true,177614⟩⟩,
        ⟨⟨false,18815⟩,⟨false,19259⟩⟩, ⟨⟨true,2182⟩,⟨true,1833⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3275186002802⟩,⟨false,3275874147316⟩⟩,
        ⟨⟨true,195885728722⟩,⟨true,195628809425⟩⟩,
        ⟨⟨false,18993992905⟩,⟨false,19028168479⟩⟩, ⟨⟨true,1672346716⟩,⟨true,1668001877⟩⟩,
        ⟨⟨false,170197544⟩,⟨false,170740911⟩⟩, ⟨⟨true,16685908⟩,⟨true,16618447⟩⟩,
        ⟨⟨false,1741163⟩,⟨false,1749710⟩⟩, ⟨⟨true,179935⟩,⟨true,178621⟩⟩,
        ⟨⟨false,18928⟩,⟨false,19368⟩⟩, ⟨⟨true,2191⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3321105814352⟩,⟨false,3321809872260⟩⟩, [
        ⟨⟨false,3311377878733⟩,⟨false,3312089754286⟩⟩,
        ⟨⟨true,190396726687⟩,⟨true,190136084655⟩⟩,
        ⟨⟨false,19386909699⟩,⟨false,19421679690⟩⟩, ⟨⟨true,1614636110⟩,⟨true,1610210246⟩⟩,
        ⟨⟨false,174470382⟩,⟨false,175024042⟩⟩, ⟨⟨true,16057524⟩,⟨true,15988684⟩⟩,
        ⟨⟨false,1788476⟩,⟨false,1797225⟩⟩, ⟨⟨true,172916⟩,⟨true,171530⟩⟩,
        ⟨⟨false,19433⟩,⟨false,19930⟩⟩, ⟨⟨true,2135⟩,⟨true,1738⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3321105814352⟩,⟨false,3321809872260⟩⟩,
        ⟨⟨true,191204973715⟩,⟨true,190944272983⟩⟩,
        ⟨⟨false,19474469697⟩,⟨false,19509315799⟩⟩, ⟨⟨true,1622676560⟩,⟨true,1618236022⟩⟩,
        ⟨⟨false,175368141⟩,⟨false,175924054⟩⟩, ⟨⟨true,16144034⟩,⟨true,16074888⟩⟩,
        ⟨⟨false,1798314⟩,⟨false,1807102⟩⟩, ⟨⟨true,173889⟩,⟨true,172504⟩⟩,
        ⟨⟨false,19551⟩,⟨false,20044⟩⟩, ⟨⟨true,2144⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3113177267309⟩,⟨false,3114500329247⟩⟩, [
        ⟨⟨false,3095646508500⟩,⟨false,3096975999565⟩⟩,
        ⟨⟨true,328155672841⟩,⟨true,327802504747⟩⟩,
        ⟨⟨false,34923001610⟩,⟨false,34984801965⟩⟩, ⟨⟨true,3751830725⟩,⟨true,3742450853⟩⟩,
        ⟨⟨false,403310874⟩,⟨false,404636900⟩⟩, ⟨⟨true,43876374⟩,⟨true,43696555⟩⟩,
        ⟨⟨false,4758327⟩,⟨false,4782090⟩⟩, ⟨⟨true,523736⟩,⟨true,520625⟩⟩,
        ⟨⟨false,57207⟩,⟨false,57632⟩⟩, ⟨⟨true,6383⟩,⟨true,6296⟩⟩,
        ⟨⟨false,676⟩,⟨false,730⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3113177267309⟩,⟨false,3114500329247⟩⟩,
        ⟨⟨true,330035074283⟩,⟨true,329681210834⟩⟩,
        ⟨⟨false,35125469536⟩,⟨false,35187502581⟩⟩, ⟨⟨true,3773810966⟩,⟨true,3764387847⟩⟩,
        ⟨⟨false,405699777⟩,⟨false,407032584⟩⟩, ⟨⟨true,44138749⟩,⟨true,43957946⟩⟩,
        ⟨⟨false,4787059⟩,⟨false,4810957⟩⟩, ⟨⟨true,526925⟩,⟨true,523793⟩⟩,
        ⟨⟨false,57556⟩,⟨false,57986⟩⟩, ⟨⟨true,6425⟩,⟨true,6335⟩⟩,
        ⟨⟨false,679⟩,⟨false,735⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4745203448771⟩,⟨false,4747104304559⟩⟩, [
        ⟨⟨false,4722804052283⟩,⟨false,4724714660430⟩⟩,
        ⟨⟨true,453262059784⟩,⟨true,452751771451⟩⟩,
        ⟨⟨false,44630913693⟩,⟨false,44714435072⟩⟩, ⟨⟨true,4516956870⟩,⟨true,4505063109⟩⟩,
        ⟨⟨false,463835296⟩,⟨false,465429745⟩⟩, ⟨⟨true,48752795⟩,⟨true,48545536⟩⟩,
        ⟨⟨false,5150151⟩,⟨false,5176670⟩⟩, ⟨⟨true,555931⟩,⟨true,552520⟩⟩,
        ⟨⟨false,59805⟩,⟨false,60292⟩⟩, ⟨⟨true,6625⟩,⟨true,6487⟩⟩,
        ⟨⟨false,672⟩,⟨false,775⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4745203448771⟩,⟨false,4747104304559⟩⟩,
        ⟨⟨true,455524077363⟩,⟨true,455012947104⟩⟩,
        ⟨⟨false,44863737017⟩,⟨false,44947537267⟩⟩, ⟨⟨true,4541375789⟩,⟨true,4529432140⟩⟩,
        ⟨⟨false,466420733⟩,⟨false,468022753⟩⟩, ⟨⟨true,49031263⟩,⟨true,48822930⟩⟩,
        ⟨⟨false,5180192⟩,⟨false,5206861⟩⟩, ⟨⟨true,559228⟩,⟨true,555797⟩⟩,
        ⟨⟨false,60162⟩,⟨false,60655⟩⟩, ⟨⟨true,6668⟩,⟨true,6526⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5572850872694⟩,⟨false,5574986630193⟩⟩, [
        ⟨⟨false,5549490254936⟩,⟨false,5551636954328⟩⟩,
        ⟨⟨true,492526288045⟩,⟨true,491947140508⟩⟩,
        ⟨⟨false,46547663503⟩,⟨false,46637706918⟩⟩, ⟨⟨true,4613752722⟩,⟨true,4601356790⟩⟩,
        ⟨⟨false,468785001⟩,⟨false,470415093⟩⟩, ⟨⟨true,49014591⟩,⟨true,48804872⟩⟩,
        ⟨⟨false,5163941⟩,⟨false,5190655⟩⟩, ⟨⟨true,556708⟩,⟨true,553242⟩⟩,
        ⟨⟨false,59825⟩,⟨false,60360⟩⟩, ⟨⟨true,6657⟩,⟨true,6471⟩⟩,
        ⟨⟨false,656⟩,⟨false,807⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5572850872694⟩,⟨false,5574986630193⟩⟩,
        ⟨⟨true,494836625640⟩,⟨true,494256605946⟩⟩,
        ⟨⟨false,46782969063⟩,⟨false,46873297863⟩⟩, ⟨⟨true,4638302326⟩,⟨true,4625855884⟩⟩,
        ⟨⟨false,471377361⟩,⟨false,473015074⟩⟩, ⟨⟨true,49293432⟩,⟨true,49082641⟩⟩,
        ⟨⟨false,5194003⟩,⟨false,5220868⟩⟩, ⟨⟨true,560005⟩,⟨true,556520⟩⟩,
        ⟨⟨false,60182⟩,⟨false,60723⟩⟩, ⟨⟨true,6700⟩,⟨true,6510⟩⟩,
        ⟨⟨false,659⟩,⟨false,812⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5978881226613⟩,⟨false,5981104012275⟩⟩, [
        ⟨⟨false,5955441573788⟩,⟨false,5957675478598⟩⟩,
        ⟨⟨true,499767241732⟩,⟨true,499157980246⟩⟩,
        ⟨⟨false,46704881336⟩,⟨false,46796227063⟩⟩, ⟨⟨true,4617564482⟩,⟨true,4605120265⟩⟩,
        ⟨⟨false,468879907⟩,⟨false,470511760⟩⟩, ⟨⟨true,49017148⟩,⟨true,48807329⟩⟩,
        ⟨⟨false,5163988⟩,⟨false,5190750⟩⟩, ⟨⟨true,556740⟩,⟨true,553226⟩⟩,
        ⟨⟨false,59809⟩,⟨false,60392⟩⟩, ⟨⟨true,6689⟩,⟨true,6455⟩⟩,
        ⟨⟨false,640⟩,⟨false,839⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5978881226613⟩,⟨false,5981104012275⟩⟩,
        ⟨⟨true,502079476045⟩,⟨true,501469337186⟩⟩,
        ⟨⟨false,46940234602⟩,⟨false,47031866097⟩⟩, ⟨⟨true,4642115349⟩,⟨true,4629620602⟩⟩,
        ⟨⟨false,471472302⟩,⟨false,473111774⟩⟩, ⟨⟨true,49295989⟩,⟨true,49085100⟩⟩,
        ⟨⟨false,5194050⟩,⟨false,5220963⟩⟩, ⟨⟨true,560037⟩,⟨true,556504⟩⟩,
        ⟨⟨false,60166⟩,⟨false,60755⟩⟩, ⟨⟨true,6732⟩,⟨true,6494⟩⟩,
        ⟨⟨false,643⟩,⟨false,844⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6171567222556⟩,⟨false,6173832510467⟩⟩, [
        ⟨⟨false,6148106309069⟩,⟨false,6150382824779⟩⟩,
        ⟨⟨true,497438544405⟩,⟨true,496815887647⟩⟩,
        ⟨⟨false,46747124317⟩,⟨false,46838799437⟩⟩, ⟨⟨true,4616681412⟩,⟨true,4604226910⟩⟩,
        ⟨⟨false,468899833⟩,⟨false,470532053⟩⟩, ⟨⟨true,49016696⟩,⟨true,48806824⟩⟩,
        ⟨⟨false,5163980⟩,⟨false,5190790⟩⟩, ⟨⟨true,556757⟩,⟨true,553195⟩⟩,
        ⟨⟨false,59793⟩,⟨false,60424⟩⟩, ⟨⟨true,6706⟩,⟨true,6424⟩⟩,
        ⟨⟨false,624⟩,⟨false,871⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6171567222556⟩,⟨false,6173832510467⟩⟩,
        ⟨⟨true,499750333275⟩,⟨true,499126801705⟩⟩,
        ⟨⟨false,46982487634⟩,⟨false,47074448529⟩⟩, ⟨⟨true,4641232044⟩,⟨true,4628727004⟩⟩,
        ⟨⟨false,471492234⟩,⟨false,473132072⟩⟩, ⟨⟨true,49295537⟩,⟨true,49084594⟩⟩,
        ⟨⟨false,5194042⟩,⟨false,5221003⟩⟩, ⟨⟨true,560054⟩,⟨true,556473⟩⟩,
        ⟨⟨false,60150⟩,⟨false,60787⟩⟩, ⟨⟨true,6749⟩,⟨true,6463⟩⟩,
        ⟨⟨false,627⟩,⟨false,876⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6260020817815⟩,⟨false,6262314794785⟩⟩, [
        ⟨⟨false,6236477385478⟩,⟨false,6238782807717⟩⟩,
        ⟨⟨true,493702683732⟩,⟨true,493073882034⟩⟩,
        ⟨⟨false,46911614720⟩,⟨false,47003770908⟩⟩, ⟨⟨true,4609156944⟩,⟨true,4596671825⟩⟩,
        ⟨⟨false,469255937⟩,⟨false,470890210⟩⟩, ⟨⟨true,48999350⟩,⟨true,48789316⟩⟩,
        ⟨⟨false,5164824⟩,⟨false,5191689⟩⟩, ⟨⟨true,556735⟩,⟨true,553125⟩⟩,
        ⟨⟨false,59777⟩,⟨false,60456⟩⟩, ⟨⟨true,6722⟩,⟨true,6392⟩⟩,
        ⟨⟨false,608⟩,⟨false,903⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6260020817815⟩,⟨false,6262314794785⟩⟩,
        ⟨⟨true,496010698231⟩,⟨true,495381026336⟩⟩,
        ⟨⟨false,47147156757⟩,⟨false,47239598627⟩⟩, ⟨⟨true,4633698859⟩,⟨true,4621163195⟩⟩,
        ⟨⟨false,471848775⟩,⟨false,473490666⟩⟩, ⟨⟨true,49278168⟩,⟨true,49067063⟩⟩,
        ⟨⟨false,5194886⟩,⟨false,5221904⟩⟩, ⟨⟨true,560032⟩,⟨true,556403⟩⟩,
        ⟨⟨false,60134⟩,⟨false,60819⟩⟩, ⟨⟨true,6765⟩,⟨true,6431⟩⟩,
        ⟨⟨false,611⟩,⟨false,908⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6299301152310⟩,⟨false,6301612020198⟩⟩, [
        ⟨⟨false,6275652346474⟩,⟨false,6277974811074⟩⟩,
        ⟨⟨true,490853796773⟩,⟨true,490222061376⟩⟩,
        ⟨⟨false,47121712805⟩,⟨false,47214266658⟩⟩, ⟨⟨true,4593443132⟩,⟨true,4580916306⟩⟩,
        ⟨⟨false,470447436⟩,⟨false,472085730⟩⟩, ⟨⟨true,48907835⟩,⟨true,48697372⟩⟩,
        ⟨⟨false,5171922⟩,⟨false,5198868⟩⟩, ⟨⟨true,556198⟩,⟨true,552538⟩⟩,
        ⟨⟨false,59797⟩,⟨false,60524⟩⟩, ⟨⟨true,6738⟩,⟨true,6360⟩⟩,
        ⟨⟨false,592⟩,⟨false,935⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6299301152310⟩,⟨false,6301612020198⟩⟩,
        ⟨⟨true,493153930278⟩,⟨true,492521329064⟩⟩,
        ⟨⟨false,47357852430⟩,⟨false,47450692080⟩⟩, ⟨⟨true,4617939127⟩,⟨true,4605361727⟩⟩,
        ⟨⟨false,473043847⟩,⟨false,474689762⟩⟩, ⟨⟨true,49186372⟩,⟨true,48974839⟩⟩,
        ⟨⟨false,5202007⟩,⟨false,5229104⟩⟩, ⟨⟨true,559493⟩,⟨true,555816⟩⟩,
        ⟨⟨false,60154⟩,⟨false,60887⟩⟩, ⟨⟨true,6781⟩,⟨true,6399⟩⟩,
        ⟨⟨false,595⟩,⟨false,940⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6316175582306⟩,⟨false,6318495521705⟩⟩, [
        ⟨⟨false,6292436034833⟩,⟨false,6294767645887⟩⟩,
        ⟨⟨true,489118061944⟩,⟨true,488484710924⟩⟩,
        ⟨⟨false,47302487012⟩,⟨false,47395304392⟩⟩, ⟨⟨true,4574481577⟩,⟨true,4561915715⟩⟩,
        ⟨⟨false,472450555⟩,⟨false,474094094⟩⟩, ⟨⟨true,48694743⟩,⟨true,48483586⟩⟩,
        ⟨⟨false,5194728⟩,⟨false,5221803⟩⟩, ⟨⟨true,553759⟩,⟨true,550044⟩⟩,
        ⟨⟨false,60044⟩,⟨false,60819⟩⟩, ⟨⟨true,6734⟩,⟨true,6308⟩⟩,
        ⟨⟨false,576⟩,⟨false,967⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6316175582306⟩,⟨false,6318495521705⟩⟩,
        ⟨⟨true,491408676601⟩,⟨true,490774462935⟩⟩,
        ⟨⟨false,47539632176⟩,⟨false,47632735746⟩⟩, ⟨⟨true,4598870589⟩,⟨true,4586254061⟩⟩,
        ⟨⟨false,475058429⟩,⟨false,476709604⟩⟩, ⟨⟨true,48972042⟩,⟨true,48759816⟩⟩,
        ⟨⟨false,5224948⟩,⟨false,5252170⟩⟩, ⟨⟨true,557042⟩,⟨true,553303⟩⟩,
        ⟨⟨false,60401⟩,⟨false,61182⟩⟩, ⟨⟨true,6777⟩,⟨true,6347⟩⟩,
        ⟨⟨false,579⟩,⟨false,972⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,158583407852⟩,⟨true,148011180662⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,158583407852⟩,⟨true,148011180662⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z44B1
