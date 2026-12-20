import Discharge.CalEarly.P2Z56D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z56B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z56D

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

private def midA : Iv := ⟨⟨false,14771910186544⟩,⟨false,14773988433683⟩⟩
private def halfA : Iv := ⟨⟨false,3798530990203⟩,⟨false,3798578715337⟩⟩
private def midB : Iv := ⟨⟨false,22582355279096⟩,⟨false,22584549201795⟩⟩
private def halfB : Iv := ⟨⟨false,4011914102345⟩,⟨false,4011982052779⟩⟩
private def midDiff : Iv := ⟨⟨true,7810560768113⟩,⟨true,7810445092549⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890100260256⟩,⟨true,3890039859167⟩⟩,
    ⟨⟨false,129421068013⟩,⟨false,129421492926⟩⟩, ⟨⟨false,822486953⟩,⟨false,822584913⟩⟩,
    ⟨⟨true,15677284⟩,⟨true,15676264⟩⟩, ⟨⟨true,776049⟩,⟨true,775980⟩⟩,
    ⟨⟨false,14922⟩,⟨false,14928⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890040119339⟩,⟨false,3890100032555⟩⟩,
    ⟨⟨false,132001531327⟩,⟨false,132002521889⟩⟩, ⟨⟨false,1175177968⟩,⟨false,1175275730⟩⟩,
    ⟨⟨true,13618804⟩,⟨true,13618675⟩⟩, ⟨⟨true,1043458⟩,⟨true,1043360⟩⟩,
    ⟨⟨false,10931⟩,⟨false,10934⟩⟩, ⟨⟨false,1352⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1166980364812⟩,⟨false,1167311855668⟩⟩, [
        ⟨⟨false,1160708233534⟩,⟨false,1161043496262⟩⟩,
        ⟨⟨true,120161858794⟩,⟨true,120054930782⟩⟩,
        ⟨⟨false,12496304190⟩,⟨false,12515510796⟩⟩, ⟨⟨true,1311641243⟩,⟨true,1308725688⟩⟩,
        ⟨⟨false,137875126⟩,⟨false,138283692⟩⟩, ⟨⟨true,14662518⟩,⟨true,14607809⟩⟩,
        ⟨⟨false,1556054⟩,⟨false,1563195⟩⟩, ⟨⟨true,167530⟩,⟨true,166590⟩⟩,
        ⟨⟨false,17907⟩,⟨false,18056⟩⟩, ⟨⟨true,1972⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1166980364812⟩,⟨false,1167311855668⟩⟩,
        ⟨⟨true,120818813958⟩,⟨true,120711824295⟩⟩,
        ⟨⟨false,12565510411⟩,⟨false,12584774541⟩⟩, ⟨⟨true,1318985647⟩,⟨true,1316058279⟩⟩,
        ⟨⟨false,138656238⟩,⟨false,139066708⟩⟩, ⟨⟨true,14746429⟩,⟨true,14691441⟩⟩,
        ⟨⟨false,1565051⟩,⟨false,1572231⟩⟩, ⟨⟨true,168506⟩,⟨true,167563⟩⟩,
        ⟨⟨false,18012⟩,⟨false,18162⟩⟩, ⟨⟨true,1985⟩,⟨true,1927⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1970070967928⟩,⟨false,1970579501574⟩⟩, [
        ⟨⟨false,1961532786989⟩,⟨false,1962047255583⟩⟩,
        ⟨⟨true,180014048601⟩,⟨true,179843485781⟩⟩,
        ⟨⟨false,17015058098⟩,⟨false,17043235647⟩⟩, ⟨⟨true,1658188418⟩,⟨true,1654241391⟩⟩,
        ⟨⟨false,164583432⟩,⟨false,165100572⟩⟩, ⟨⟨true,16758908⟩,⟨true,16693273⟩⟩,
        ⟨⟨false,1720393⟩,⟨false,1728628⟩⟩, ⟨⟨true,180708⟩,⟨true,179637⟩⟩,
        ⟨⟨false,18931⟩,⟨false,19134⟩⟩, ⟨⟨true,2081⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1970070967928⟩,⟨false,1970579501574⟩⟩,
        ⟨⟨true,180844286307⟩,⟨true,180673651235⟩⟩,
        ⟨⟨false,17097658543⟩,⟨false,17125908995⟩⟩, ⟨⟨true,1666581128⟩,⟨true,1662619878⟩⟩,
        ⟨⟨false,165446975⟩,⟨false,165966306⟩⟩, ⟨⟨true,16849401⟩,⟨true,16783458⟩⟩,
        ⟨⟨false,1729915⟩,⟨false,1738195⟩⟩, ⟨⟨true,181728⟩,⟨true,180653⟩⟩,
        ⟨⟨false,19040⟩,⟨false,19245⟩⟩, ⟨⟨true,2094⟩,⟨true,1987⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2506532436731⟩,⟨false,2507125427537⟩⟩, [
        ⟨⟨false,2497414646782⟩,⟨false,2498014500134⟩⟩,
        ⟨⟨true,204534427029⟩,⟨true,204326018252⟩⟩,
        ⟨⟨false,18170848871⟩,⟨false,18202621908⟩⟩, ⟨⟨true,1714623265⟩,⟨true,1710404281⟩⟩,
        ⟨⟨false,167380985⟩,⟨false,167917010⟩⟩, ⟨⟨true,16902464⟩,⟨true,16835547⟩⟩,
        ⟨⟨false,1727738⟩,⟨false,1736092⟩⟩, ⟨⟨true,181123⟩,⟨true,180000⟩⟩,
        ⟨⟨false,18931⟩,⟨false,19182⟩⟩, ⟨⟨true,2113⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2506532436731⟩,⟨false,2507125427537⟩⟩,
        ⟨⟨true,205392834943⟩,⟨true,205184348031⟩⟩,
        ⟨⟨false,18254852230⟩,⟨false,18286701183⟩⟩, ⟨⟨true,1723087631⟩,⟨true,1718854126⟩⟩,
        ⟨⟨false,168248225⟩,⟨false,168786457⟩⟩, ⟨⟨true,16993154⟩,⟨true,16925923⟩⟩,
        ⟨⟨false,1737273⟩,⟨false,1745668⟩⟩, ⟨⟨true,182143⟩,⟨true,181017⟩⟩,
        ⟨⟨false,19040⟩,⟨false,19293⟩⟩, ⟨⟨true,2126⟩,⟨true,1971⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2854377208949⟩,⟨false,2855003246476⟩⟩, [
        ⟨⟨false,2845199393530⟩,⟨false,2845832464118⟩⟩,
        ⟨⟨true,210302542349⟩,⟨true,210071354153⟩⟩,
        ⟨⟨false,18290237495⟩,⟨false,18322960448⟩⟩, ⟨⟨true,1717405131⟩,⟨true,1713152260⟩⟩,
        ⟨⟨false,167447898⟩,⟨false,167985126⟩⟩, ⟨⟨true,16904216⟩,⟨true,16837219⟩⟩,
        ⟨⟨false,1727761⟩,⟨false,1736164⟩⟩, ⟨⟨true,181155⟩,⟨true,179984⟩⟩,
        ⟨⟨false,18915⟩,⟨false,19214⟩⟩, ⟨⟨true,2145⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2854377208949⟩,⟨false,2855003246476⟩⟩,
        ⟨⟨true,211162334406⟩,⟨true,210931065123⟩⟩,
        ⟨⟨false,18374274487⟩,⟨false,18407073612⟩⟩, ⟨⟨true,1725870357⟩,⟨true,1721602953⟩⟩,
        ⟨⟨false,168315159⟩,⟨false,168854594⟩⟩, ⟨⟨true,16994906⟩,⟨true,16927595⟩⟩,
        ⟨⟨false,1737296⟩,⟨false,1745740⟩⟩, ⟨⟨true,182175⟩,⟨true,181001⟩⟩,
        ⟨⟨false,19024⟩,⟨false,19325⟩⟩, ⟨⟨true,2158⟩,⟨true,1955⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3073300056350⟩,⟨false,3073947725329⟩⟩, [
        ⟨⟨false,3064096410510⟩,⟨false,3064751231397⟩⟩,
        ⟨⟨true,207506638579⟩,⟨true,207261397754⟩⟩,
        ⟨⟨false,18341576175⟩,⟨false,18374693576⟩⟩, ⟨⟨true,1716328554⟩,⟨true,1712063043⟩⟩,
        ⟨⟨false,167472143⟩,⟨false,168009817⟩⟩, ⟨⟨true,16903662⟩,⟨true,16836610⟩⟩,
        ⟨⟨false,1727755⟩,⟨false,1736207⟩⟩, ⟨⟨true,181171⟩,⟨true,179952⟩⟩,
        ⟨⟨false,18899⟩,⟨false,19246⟩⟩, ⟨⟨true,2161⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3073300056350⟩,⟨false,3073947725329⟩⟩,
        ⟨⟨true,208365887483⟩,⟨true,208120568843⟩⟩,
        ⟨⟨false,18425625368⟩,⟨false,18458819010⟩⟩, ⟨⟨true,1724793493⟩,⟨true,1720513443⟩⟩,
        ⟨⟨false,168339413⟩,⟨false,168879291⟩⟩, ⟨⟨true,16994352⟩,⟨true,16926986⟩⟩,
        ⟨⟨false,1737290⟩,⟨false,1745783⟩⟩, ⟨⟨true,182191⟩,⟨true,180969⟩⟩,
        ⟨⟨false,19008⟩,⟨false,19357⟩⟩, ⟨⟨true,2174⟩,⟨true,1923⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3207037442265⟩,⟨false,3207709221649⟩⟩, [
        ⟨⟨false,3197708950026⟩,⟨false,3198388190316⟩⟩,
        ⟨⟨true,201852847537⟩,⟨true,201598684203⟩⟩,
        ⟨⟨false,18590486699⟩,⟨false,18624281986⟩⟩, ⟨⟨true,1704965290⟩,⟨true,1700652996⟩⟩,
        ⟨⟨false,168007813⟩,⟨false,168548637⟩⟩, ⟨⟨true,16877717⟩,⟨true,16810433⟩⟩,
        ⟨⟨false,1729021⟩,⟨false,1737531⟩⟩, ⟨⟨true,181129⟩,⟨true,179862⟩⟩,
        ⟨⟨false,18883⟩,⟨false,19278⟩⟩, ⟨⟨true,2177⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3207037442265⟩,⟨false,3207709221649⟩⟩,
        ⟨⟨true,202706395794⟩,⟨true,202452162786⟩⟩,
        ⟨⟨false,18674804747⟩,⟨false,18708676128⟩⟩, ⟨⟨true,1713417205⟩,⟨true,1709090338⟩⟩,
        ⟨⟨false,168875726⟩,⟨false,169418761⟩⟩, ⟨⟨true,16968374⟩,⟨true,16900774⟩⟩,
        ⟨⟨false,1738557⟩,⟨false,1747108⟩⟩, ⟨⟨true,182149⟩,⟨true,180879⟩⟩,
        ⟨⟨false,18992⟩,⟨false,19389⟩⟩, ⟨⟨true,2190⟩,⟨true,1891⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3286340006451⟩,⟨false,3287032651443⟩⟩, [
        ⟨⟨false,3276802790754⟩,⟨false,3277503194709⟩⟩,
        ⟨⟨true,196155238211⟩,⟨true,195895289868⟩⟩,
        ⟨⟨false,19006680435⟩,⟨false,19041226616⟩⟩, ⟨⟨true,1674142951⟩,⟨true,1669753790⟩⟩,
        ⟨⟨false,170320589⟩,⟨false,170869212⟩⟩, ⟨⟨true,16702009⟩,⟨true,16633924⟩⟩,
        ⟨⟨false,1742513⟩,⟨false,1751130⟩⟩, ⟨⟨true,180101⟩,⟨true,178783⟩⟩,
        ⟨⟨false,18942⟩,⟨false,19385⟩⟩, ⟨⟨true,2192⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3286340006451⟩,⟨false,3287032651443⟩⟩,
        ⟨⟨true,196993329703⟩,⟨true,196733320399⟩⟩,
        ⟨⟨false,19092158513⟩,⟨false,19126780792⟩⟩, ⟨⟨true,1682506714⟩,⟨true,1678102920⟩⟩,
        ⟨⟨false,171195281⟩,⟨false,171746125⟩⟩, ⟨⟨true,16792139⟩,⟨true,16723736⟩⟩,
        ⟨⟨false,1752090⟩,⟨false,1760750⟩⟩, ⟨⟨true,181120⟩,⟨true,179795⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19496⟩⟩, ⟨⟨true,2205⟩,⟨true,1858⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3331985114426⟩,⟨false,3332693612295⟩⟩, [
        ⟨⟨false,3322209444705⟩,⟨false,3322925914185⟩⟩,
        ⟨⟨true,191526933191⟩,⟨true,191263193438⟩⟩,
        ⟨⟨false,19481758191⟩,⟨false,19516975827⟩⟩, ⟨⟨true,1625032435⟩,⟨true,1620547448⟩⟩,
        ⟨⟨false,175432784⟩,⟨false,175993967⟩⟩, ⟨⟨true,16166265⟩,⟨true,16096501⟩⟩,
        ⟨⟨false,1799016⟩,⟨false,1807874⟩⟩, ⟨⟨true,174122⟩,⟨true,172733⟩⟩,
        ⟨⟨false,19559⟩,⟨false,20051⟩⟩, ⟨⟨true,2145⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3331985114426⟩,⟨false,3332693612295⟩⟩,
        ⟨⟨true,192340375157⟩,⟨true,192076580693⟩⟩,
        ⟨⟨false,19569802279⟩,⟨false,19605096646⟩⟩, ⟨⟨true,1633127246⟩,⟨true,1628627443⟩⟩,
        ⟨⟨false,176335852⟩,⟨false,176899288⟩⟩, ⟨⟨true,16253384⟩,⟨true,16183291⟩⟩,
        ⟨⟨false,1808915⟩,⟨false,1817816⟩⟩, ⟨⟨true,175107⟩,⟨true,173713⟩⟩,
        ⟨⟨false,19669⟩,⟨false,20167⟩⟩, ⟨⟨true,2158⟩,⟨true,1763⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3135397407840⟩,⟨false,3136733067325⟩⟩, [
        ⟨⟨false,3117734238667⟩,⟨false,3119076052651⟩⟩,
        ⟨⟨true,330566175519⟩,⟨true,330212776364⟩⟩,
        ⟨⟨false,35187322136⟩,⟨false,35249057148⟩⟩, ⟨⟨true,3780942161⟩,⟨true,3771576235⟩⟩,
        ⟨⟨false,406534931⟩,⟨false,407859004⟩⟩, ⟨⟨true,44234597⟩,⟨true,44055007⟩⟩,
        ⟨⟨false,4798346⟩,⟨false,4822087⟩⟩, ⟨⟨true,528219⟩,⟨true,525108⟩⟩,
        ⟨⟨false,57710⟩,⟨false,58139⟩⟩, ⟨⟨true,6442⟩,⟨true,6352⟩⟩,
        ⟨⟨false,681⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3135397407840⟩,⟨false,3136733067325⟩⟩,
        ⟨⟨true,332460193437⟩,⟨true,332106074188⟩⟩,
        ⟨⟨false,35391405461⟩,⟨false,35453375475⟩⟩, ⟨⟨true,3803102241⟩,⟨true,3793692848⟩⟩,
        ⟨⟨false,408943890⟩,⟨false,410274765⟩⟩, ⟨⟨true,44499222⟩,⟨true,44318650⟩⟩,
        ⟨⟨false,4827327⟩,⟨false,4851204⟩⟩, ⟨⟨true,531432⟩,⟨true,528308⟩⟩,
        ⟨⟨false,58065⟩,⟨false,58496⟩⟩, ⟨⟨true,6481⟩,⟨true,6394⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4775848962552⟩,⟨false,4777767061555⟩⟩, [
        ⟨⟨false,4753289706159⟩,⟨false,4755217180260⟩⟩,
        ⟨⟨true,456348456710⟩,⟨true,455838368548⟩⟩,
        ⟨⟨false,44950184626⟩,⟨false,45033557537⟩⟩, ⟨⟨true,4550560753⟩,⟨true,4538690490⟩⟩,
        ⟨⟨false,467431071⟩,⟨false,469022639⟩⟩, ⟨⟨true,49141853⟩,⟨true,48934899⟩⟩,
        ⟨⟨false,5192756⟩,⟨false,5219250⟩⟩, ⟨⟨true,560633⟩,⟨true,557222⟩⟩,
        ⟨⟨false,60325⟩,⟨false,60821⟩⟩, ⟨⟨true,6686⟩,⟨true,6544⟩⟩,
        ⟨⟨false,677⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4775848962552⟩,⟨false,4777767061555⟩⟩,
        ⟨⟨true,458627346297⟩,⟨true,458116385360⟩⟩,
        ⟨⟨false,45184809116⟩,⟨false,45268463573⟩⟩, ⟨⟨true,4575174983⟩,⟨true,4563254591⟩⟩,
        ⟨⟨false,470037860⟩,⟨false,471637019⟩⟩, ⟨⟨true,49422679⟩,⟨true,49214659⟩⟩,
        ⟨⟨false,5223060⟩,⟨false,5249699⟩⟩, ⟨⟨true,563952⟩,⟨true,560531⟩⟩,
        ⟨⟨false,60688⟩,⟨false,61188⟩⟩, ⟨⟨true,6726⟩,⟨true,6586⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5606115466730⟩,⟨false,5608270059708⟩⟩, [
        ⟨⟨false,5582591384641⟩,⟨false,5584756509213⟩⟩,
        ⟨⟨true,495748730802⟩,⟨true,495170217843⟩⟩,
        ⟨⟨false,46874191487⟩,⟨false,46964045316⟩⟩, ⟨⟨true,4647746234⟩,⟨true,4635376638⟩⟩,
        ⟨⟨false,472402312⟩,⟨false,474029352⟩⟩, ⟨⟨true,49404835⟩,⟨true,49195435⟩⟩,
        ⟨⟨false,5206615⟩,⟨false,5233303⟩⟩, ⟨⟨true,561417⟩,⟨true,557950⟩⟩,
        ⟨⟨false,60345⟩,⟨false,60889⟩⟩, ⟨⟨true,6718⟩,⟨true,6528⟩⟩,
        ⟨⟨false,661⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5606115466730⟩,⟨false,5608270059708⟩⟩,
        ⟨⟨true,498076136642⟩,⟨true,497496719555⟩⟩,
        ⟨⟨false,47111308931⟩,⟨false,47201450855⟩⟩, ⟨⟨true,4672491750⟩,⟨true,4660071398⟩⟩,
        ⟨⟨false,475016060⟩,⟨false,476650739⟩⟩, ⟨⟨true,49686042⟩,⟨true,49475566⟩⟩,
        ⟨⟨false,5236940⟩,⟨false,5263771⟩⟩, ⟨⟨true,564736⟩,⟨true,561260⟩⟩,
        ⟨⟨false,60708⟩,⟨false,61256⟩⟩, ⟨⟨true,6758⟩,⟨true,6570⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6012610113884⟩,⟨false,6014852254266⟩⟩, [
        ⟨⟨false,5989006835089⟩,⟨false,5991259677933⟩⟩,
        ⟨⟨true,503001827817⟩,⟨true,502393497867⟩⟩,
        ⟨⟨false,47031743780⟩,⟨false,47122890195⟩⟩, ⟨⟨true,4651566989⟩,⟨true,4639149400⟩⟩,
        ⟨⟨false,472497483⟩,⟨false,474126270⟩⟩, ⟨⟨true,49407400⟩,⟨true,49197901⟩⟩,
        ⟨⟨false,5206662⟩,⟨false,5233398⟩⟩, ⟨⟨true,561449⟩,⟨true,557934⟩⟩,
        ⟨⟨false,60329⟩,⟨false,60921⟩⟩, ⟨⟨true,6750⟩,⟨true,6512⟩⟩,
        ⟨⟨false,645⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6012610113884⟩,⟨false,6014852254266⟩⟩,
        ⟨⟨true,505331134989⟩,⟨true,504721895608⟩⟩,
        ⟨⟨false,47268909062⟩,⟨false,47360343954⟩⟩, ⟨⟨true,4676313768⟩,⟨true,4663845406⟩⟩,
        ⟨⟨false,475111263⟩,⟨false,476747695⟩⟩, ⟨⟨true,49688607⟩,⟨true,49478032⟩⟩,
        ⟨⟨false,5236987⟩,⟨false,5263866⟩⟩, ⟨⟨true,564768⟩,⟨true,561244⟩⟩,
        ⟨⟨false,60692⟩,⟨false,61288⟩⟩, ⟨⟨true,6790⟩,⟨true,6554⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6205122632285⟩,⟨false,6207407440396⟩⟩, [
        ⟨⟨false,6181498122323⟩,⟨false,6183793739402⟩⟩,
        ⟨⟨true,500676041192⟩,⟨true,500054490790⟩⟩,
        ⟨⟨false,47073932165⟩,⟨false,47165403484⟩⟩, ⟨⟨true,4650685041⟩,⟨true,4638257291⟩⟩,
        ⟨⟨false,472517384⟩,⟨false,474146535⟩⟩, ⟨⟨true,49406948⟩,⟨true,49197396⟩⟩,
        ⟨⟨false,5206654⟩,⟨false,5233438⟩⟩, ⟨⟨true,561466⟩,⟨true,557903⟩⟩,
        ⟨⟨false,60313⟩,⟨false,60953⟩⟩, ⟨⟨true,6767⟩,⟨true,6481⟩⟩,
        ⟨⟨false,629⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6205122632285⟩,⟨false,6207407440396⟩⟩,
        ⟨⟨true,503004903524⟩,⟨true,502382446231⟩⟩,
        ⟨⟨false,47311107484⟩,⟨false,47402867292⟩⟩, ⟨⟨true,4675431582⟩,⟨true,4662953058⟩⟩,
        ⟨⟨false,475131171⟩,⟨false,476767967⟩⟩, ⟨⟨true,49688155⟩,⟨true,49477527⟩⟩,
        ⟨⟨false,5236979⟩,⟨false,5263906⟩⟩, ⟨⟨true,564785⟩,⟨true,561213⟩⟩,
        ⟨⟨false,60676⟩,⟨false,61320⟩⟩, ⟨⟨true,6807⟩,⟨true,6523⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6293313802597⟩,⟨false,6295627317753⟩⟩, [
        ⟨⟨false,6269607015192⟩,⟨false,6271931552927⟩⟩,
        ⟨⟨true,496951124658⟩,⟨true,496323524729⟩⟩,
        ⟨⟨false,47237947766⟩,⟨false,47329892349⟩⟩, ⟨⟨true,4643181873⟩,⟨true,4630724033⟩⟩,
        ⟨⟨false,472872504⟩,⟨false,474503675⟩⟩, ⟨⟨true,49389650⟩,⟨true,49179934⟩⟩,
        ⟨⟨false,5207497⟩,⟨false,5234335⟩⟩, ⟨⟨true,561446⟩,⟨true,557833⟩⟩,
        ⟨⟨false,60297⟩,⟨false,60985⟩⟩, ⟨⟨true,6783⟩,⟨true,6449⟩⟩,
        ⟨⟨false,613⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6293313802597⟩,⟨false,6295627317753⟩⟩,
        ⟨⟨true,499276223453⟩,⟨true,498647721161⟩⟩,
        ⟨⟨false,47475301302⟩,⟨false,47567534286⟩⟩, ⟨⟨true,4667919726⟩,⟨true,4655411100⟩⟩,
        ⟨⟨false,475486726⟩,⟨false,477125541⟩⟩, ⟨⟨true,49670834⟩,⟨true,49460043⟩⟩,
        ⟨⟨false,5237822⟩,⟨false,5264804⟩⟩, ⟨⟨true,564764⟩,⟨true,561143⟩⟩,
        ⟨⟨false,60660⟩,⟨false,61352⟩⟩, ⟨⟨true,6823⟩,⟨true,6491⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6332395543622⟩,⟨false,6334725914365⟩⟩, [
        ⟨⟨false,6308583895160⟩,⟨false,6310925436676⟩⟩,
        ⟨⟨true,494116333942⟩,⟨true,493485849163⟩⟩,
        ⟨⟨false,47447029052⟩,⟨false,47539364394⟩⟩, ⟨⟨true,4627542383⟩,⟨true,4615043579⟩⟩,
        ⟨⟨false,474058503⟩,⟨false,475693619⟩⟩, ⟨⟨true,49298544⟩,⟨true,49088415⟩⟩,
        ⟨⟨false,5214564⟩,⟨false,5241482⟩⟩, ⟨⟨true,560910⟩,⟨true,557247⟩⟩,
        ⟨⟨false,60317⟩,⟨false,61053⟩⟩, ⟨⟨true,6799⟩,⟨true,6417⟩⟩,
        ⟨⟨false,597⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6332395543622⟩,⟨false,6334725914365⟩⟩,
        ⟨⟨true,496433589199⟩,⟨true,495802206321⟩⟩,
        ⟨⟨false,47684977402⟩,⟨false,47777601262⟩⟩, ⟨⟨true,4652234523⟩,⟨true,4639684905⟩⟩,
        ⟨⟨false,476676282⟩,⟨false,478319045⟩⟩, ⟨⟨true,49579450⟩,⟨true,49368242⟩⟩,
        ⟨⟨false,5244911⟩,⟨false,5271971⟩⟩, ⟨⟨true,564227⟩,⟨true,560556⟩⟩,
        ⟨⟨false,60680⟩,⟨false,61420⟩⟩, ⟨⟨true,6839⟩,⟨true,6459⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6349149032508⟩,⟨false,6351488433108⟩⟩, [
        ⟨⟨false,6325247268670⟩,⟨false,6327597912896⟩⟩,
        ⟨⟨true,492392796165⟩,⟨true,491760720349⟩⟩,
        ⟨⟨false,47626558603⟩,⟨false,47719152566⟩⟩, ⟨⟨true,4608708700⟩,⟨true,4596171592⟩⟩,
        ⟨⟨false,476048400⟩,⟨false,477688662⟩⟩, ⟨⟨true,49086824⟩,⟨true,48876020⟩⟩,
        ⟨⟨false,5237227⟩,⟨false,5264270⟩⟩, ⟨⟨true,558488⟩,⟨true,554767⟩⟩,
        ⟨⟨false,60560⟩,⟨false,61347⟩⟩, ⟨⟨true,6795⟩,⟨true,6365⟩⟩,
        ⟨⟨false,581⟩,⟨false,973⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6349149032508⟩,⟨false,6351488433108⟩⟩,
        ⟨⟨true,494700596912⟩,⟨true,494067626072⟩⟩,
        ⟨⟨false,47865505844⟩,⟨false,47958388703⟩⟩, ⟨⟨true,4633294547⟩,⟨true,4620706537⟩⟩,
        ⟨⟨false,478677567⟩,⟨false,480325489⟩⟩, ⟨⟨true,49366502⟩,⟨true,49154613⟩⟩,
        ⟨⟨false,5267704⟩,⟨false,5294893⟩⟩, ⟨⟨true,561788⟩,⟨true,558062⟩⟩,
        ⟨⟨false,60927⟩,⟨false,61715⟩⟩, ⟨⟨true,6835⟩,⟨true,6407⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,95150044712⟩,⟨false,105722271902⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,95150044712⟩,⟨false,105722271902⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z56B1
