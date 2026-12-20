import Discharge.CalEarly.P2Z71D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z71B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z71D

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

private def midA : Iv := ⟨⟨false,14832189850590⟩,⟨false,14834268847937⟩⟩
private def halfA : Iv := ⟨⟨false,3799917509807⟩,⟨false,3799965413184⟩⟩
private def midB : Iv := ⟨⟨false,22645993973731⟩,⟨false,22648188964671⟩⟩
private def halfB : Iv := ⟨⟨false,4013886613328⟩,⟨false,4013954703554⟩⟩
private def midDiff : Iv := ⟨⟨true,7813920116735⟩,⟨true,7813804123137⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891840319326⟩,⟨true,3891778152696⟩⟩,
    ⟨⟨false,129433446396⟩,⟨false,129433875396⟩⟩, ⟨⟨false,825325044⟩,⟨false,825423081⟩⟩,
    ⟨⟨true,15648109⟩,⟨true,15647082⟩⟩, ⟨⟨true,777887⟩,⟨true,777818⟩⟩,
    ⟨⟨false,14873⟩,⟨false,14879⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891779236494⟩,⟨false,3891839267986⟩⟩,
    ⟨⟨false,132030319835⟩,⟨false,132031314867⟩⟩, ⟨⟨false,1178013778⟩,⟨false,1178111610⟩⟩,
    ⟨⟨true,13615462⟩,⟨true,13615326⟩⟩, ⟨⟨true,1046169⟩,⟨true,1046070⟩⟩,
    ⟨⟨false,10908⟩,⟨false,10912⟩⟩, ⟨⟨false,1359⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1175353270872⟩,⟨false,1175688090059⟩⟩, [
        ⟨⟨false,1169041046974⟩,⟨false,1169379849434⟩⟩,
        ⟨⟨true,120977227664⟩,⟨true,120867502055⟩⟩,
        ⟨⟨false,12575814626⟩,⟨false,12595561102⟩⟩, ⟨⟨true,1319525445⟩,⟨true,1316527816⟩⟩,
        ⟨⟨false,138642317⟩,⟨false,139062167⟩⟩, ⟨⟨true,14739514⟩,⟨true,14683334⟩⟩,
        ⟨⟨false,1563493⟩,⟨false,1570815⟩⟩, ⟨⟨true,168282⟩,⟨true,167323⟩⟩,
        ⟨⟨false,17981⟩,⟨false,18128⟩⟩, ⟨⟨true,1980⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1175353270872⟩,⟨false,1175688090059⟩⟩,
        ⟨⟨true,121638109679⟩,⟨true,121528330945⟩⟩,
        ⟨⟨false,12645407946⟩,⟨false,12665212464⟩⟩, ⟨⟨true,1326908176⟩,⟨true,1323898528⟩⟩,
        ⟨⟨false,139427187⟩,⟨false,139848972⟩⟩, ⟨⟨true,14823805⟩,⟨true,14767338⟩⟩,
        ⟨⟨false,1572524⟩,⟨false,1579893⟩⟩, ⟨⟨true,169261⟩,⟨true,168300⟩⟩,
        ⟨⟨false,18086⟩,⟨false,18236⟩⟩, ⟨⟨true,1992⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1982595319579⟩,⟨false,1983108710618⟩⟩, [
        ⟨⟨false,1974007819906⟩,⟨false,1974527460182⟩⟩,
        ⟨⟨true,181105768171⟩,⟨true,180930706942⟩⟩,
        ⟨⟨false,17112776315⟩,⟨false,17141736913⟩⟩, ⟨⟨true,1667301040⟩,⟨true,1663244959⟩⟩,
        ⟨⟨false,165429010⟩,⟨false,165960138⟩⟩, ⟨⟨true,16841165⟩,⟨true,16773807⟩⟩,
        ⟨⟨false,1728140⟩,⟨false,1736581⟩⟩, ⟨⟨true,181480⟩,⟨true,180387⟩⟩,
        ⟨⟨false,19006⟩,⟨false,19208⟩⟩, ⟨⟨true,2089⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1982595319579⟩,⟨false,1983108710618⟩⟩,
        ⟨⟨true,181940539221⟩,⟨true,181765417485⟩⟩,
        ⟨⟨false,17195803719⟩,⟨false,17224837835⟩⟩, ⟨⟨true,1675734667⟩,⟨true,1671664121⟩⟩,
        ⟨⟨false,166296468⟩,⟨false,166829824⟩⟩, ⟨⟨true,16932048⟩,⟨true,16864372⟩⟩,
        ⟨⟨false,1737697⟩,⟨false,1746186⟩⟩, ⟨⟨true,182502⟩,⟨true,181405⟩⟩,
        ⟨⟨false,19114⟩,⟨false,19320⟩⟩, ⟨⟨true,2101⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2520744530084⟩,⟨false,2521343027994⟩⟩, [
        ⟨⟨false,2511576649137⟩,⟨false,2512182364008⟩⟩,
        ⟨⟨true,205680366996⟩,⟨true,205466439229⟩⟩,
        ⟨⟨false,18270026773⟩,⟨false,18302672815⟩⟩, ⟨⟨true,1723764512⟩,⟨true,1719430301⟩⟩,
        ⟨⟨false,168225355⟩,⟨false,168775752⟩⟩, ⟨⟨true,16984568⟩,⟨true,16915902⟩⟩,
        ⟨⟨false,1735471⟩,⟨false,1744030⟩⟩, ⟨⟨true,181894⟩,⟨true,180750⟩⟩,
        ⟨⟨false,19006⟩,⟨false,19256⟩⟩, ⟨⟨true,2121⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2520744530084⟩,⟨false,2521343027994⟩⟩,
        ⟨⟨true,206543320589⟩,⟨true,206329327248⟩⟩,
        ⟨⟨false,18354456576⟩,⟨false,18387179158⟩⟩, ⟨⟨true,1732269716⟩,⟨true,1727920733⟩⟩,
        ⟨⟨false,169096498⟩,⟨false,169649146⟩⟩, ⟨⟨true,17075647⟩,⟨true,17006659⟩⟩,
        ⟨⟨false,1745038⟩,⟨false,1753646⟩⟩, ⟨⟨true,182917⟩,⟨true,181768⟩⟩,
        ⟨⟨false,19114⟩,⟨false,19368⟩⟩, ⟨⟨true,2133⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2868973723013⟩,⟨false,2869605536658⟩⟩, [
        ⟨⟨false,2859746007811⟩,⟨false,2860385217384⟩⟩,
        ⟨⟨true,211439263450⟩,⟨true,211201954804⟩⟩,
        ⟨⟨false,18389015578⟩,⟨false,18422629612⟩⟩, ⟨⟨true,1726533238⟩,⟨true,1722164634⟩⟩,
        ⟨⟨false,168291825⟩,⟨false,168843441⟩⟩, ⟨⟨true,16986305⟩,⟨true,16917559⟩⟩,
        ⟨⟨false,1735494⟩,⟨false,1744101⟩⟩, ⟨⟨true,181926⟩,⟨true,180734⟩⟩,
        ⟨⟨false,18990⟩,⟨false,19288⟩⟩, ⟨⟨true,2153⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2868973723013⟩,⟨false,2869605536658⟩⟩,
        ⟨⟨true,212303594443⟩,⟨true,212066217356⟩⟩,
        ⟨⟨false,18473478803⟩,⟨false,18507169623⟩⟩, ⟨⟨true,1735039296⟩,⟨true,1730655908⟩⟩,
        ⟨⟨false,169162990⟩,⟨false,169716857⟩⟩, ⟨⟨true,17077385⟩,⟨true,17008316⟩⟩,
        ⟨⟨false,1745061⟩,⟨false,1753717⟩⟩, ⟨⟨true,182949⟩,⟨true,181752⟩⟩,
        ⟨⟨false,19098⟩,⟨false,19400⟩⟩, ⟨⟨true,2165⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3087687869087⟩,⟨false,3088341443353⟩⟩, [
        ⟨⟨false,3078434209010⟩,⟨false,3079095303224⟩⟩,
        ⟨⟨true,208635638342⟩,⟨true,208383931767⟩⟩,
        ⟨⟨false,18440573177⟩,⟨false,18474591206⟩⟩, ⟨⟨true,1725450193⟩,⟨true,1721068651⟩⟩,
        ⟨⟨false,168316260⟩,⟨false,168868329⟩⟩, ⟨⟨true,16985745⟩,⟨true,16916944⟩⟩,
        ⟨⟨false,1735489⟩,⟨false,1744144⟩⟩, ⟨⟨true,181942⟩,⟨true,180702⟩⟩,
        ⟨⟨false,18974⟩,⟨false,19320⟩⟩, ⟨⟨true,2169⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3087687869087⟩,⟨false,3088341443353⟩⟩,
        ⟨⟨true,209499422849⟩,⟨true,209247651158⟩⟩,
        ⟨⟨false,18525048706⟩,⟨false,18559143575⟩⟩, ⟨⟨true,1733955961⟩,⟨true,1729559631⟩⟩,
        ⟨⟨false,169187434⟩,⟨false,169741751⟩⟩, ⟨⟨true,17076825⟩,⟨true,17007701⟩⟩,
        ⟨⟨false,1745056⟩,⟨false,1753760⟩⟩, ⟨⟨true,182965⟩,⟨true,181720⟩⟩,
        ⟨⟨false,19082⟩,⟨false,19432⟩⟩, ⟨⟨true,2181⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3221020134430⟩,⟨false,3221697856712⟩⟩, [
        ⟨⟨false,3211641709010⟩,⟨false,3212327268910⟩⟩,
        ⟨⟨true,202992211624⟩,⟨true,202731392080⟩⟩,
        ⟨⟨false,18689304112⟩,⟨false,18724017269⟩⟩, ⟨⟨true,1714083224⟩,⟨true,1709653749⟩⟩,
        ⟨⟨false,168852643⟩,⟨false,169407932⟩⟩, ⟨⟨true,16959742⟩,⟨true,16890701⟩⟩,
        ⟨⟨false,1736761⟩,⟨false,1745471⟩⟩, ⟨⟨true,181900⟩,⟨true,180612⟩⟩,
        ⟨⟨false,18958⟩,⟨false,19352⟩⟩, ⟨⟨true,2185⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3221020134430⟩,⟨false,3221697856712⟩⟩,
        ⟨⟨true,203850293247⟩,⟨true,203589416906⟩⟩,
        ⟨⟨false,18774048878⟩,⟨false,18808838719⟩⟩, ⟨⟨true,1722575932⟩,⟨true,1718131647⟩⟩,
        ⟨⟨false,169724465⟩,⟨false,170282006⟩⟩, ⟨⟨true,17050788⟩,⟨true,16981425⟩⟩,
        ⟨⟨false,1746328⟩,⟨false,1755089⟩⟩, ⟨⟨true,182923⟩,⟨true,181630⟩⟩,
        ⟨⟨false,19066⟩,⟨false,19464⟩⟩, ⟨⟨true,2197⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3299916478656⟩,⟨false,3300615036903⟩⟩, [
        ⟨⟨false,3290330077911⟩,⟨false,3291036779677⟩⟩,
        ⟨⟨true,197319492780⟩,⟨true,197052789480⟩⟩,
        ⟨⟨false,19103987290⟩,⟨false,19139466737⟩⟩, ⟨⟨true,1683350452⟩,⟨true,1678842357⟩⟩,
        ⟨⟨false,171160342⟩,⟨false,171723604⟩⟩, ⟨⟨true,16784296⟩,⟨true,16714439⟩⟩,
        ⟨⟨false,1750240⟩,⟨false,1759065⟩⟩, ⟨⟨true,180872⟩,⟨true,179533⟩⟩,
        ⟨⟨false,19017⟩,⟨false,19459⟩⟩, ⟨⟨true,2200⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3299916478656⟩,⟨false,3300615036903⟩⟩,
        ⟨⟨true,198162161874⟩,⟨true,197895410766⟩⟩,
        ⟨⟨false,19189889588⟩,⟨false,19225445722⟩⟩, ⟨⟨true,1691755135⟩,⟨true,1687232165⟩⟩,
        ⟨⟨false,172038935⟩,⟨false,172604464⟩⟩, ⟨⟨true,16874817⟩,⟨true,16804633⟩⟩,
        ⟨⟨false,1759851⟩,⟨false,1768723⟩⟩, ⟨⟨true,181894⟩,⟨true,180546⟩⟩,
        ⟨⟨false,19125⟩,⟨false,19571⟩⟩, ⟨⟨true,2212⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3345231447928⟩,⟨false,3345945795704⟩⟩, [
        ⟨⟨false,3335408036326⟩,⟨false,3336130746154⟩⟩,
        ⟨⟨true,192722007195⟩,⟨true,192451465365⟩⟩,
        ⟨⟨false,19576173797⟩,⟨false,19612335384⟩⟩, ⟨⟨true,1634510958⟩,⟨true,1629905283⟩⟩,
        ⟨⟨false,176247201⟩,⟨false,176823271⟩⟩, ⟨⟨true,16250907⟩,⟨true,16179341⟩⟩,
        ⟨⟨false,1806526⟩,⟨false,1815596⟩⟩, ⟨⟨true,174916⟩,⟨true,173504⟩⟩,
        ⟨⟨false,19632⟩,⟨false,20124⟩⟩, ⟨⟨true,2153⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3345231447928⟩,⟨false,3345945795704⟩⟩,
        ⟨⟨true,193540161969⟩,⟨true,193269578895⟩⟩,
        ⟨⟨false,19664629468⟩,⟨false,19700868387⟩⟩, ⟨⟨true,1642647864⟩,⟨true,1638027126⟩⟩,
        ⟨⟨false,177154059⟩,⟨false,177732435⟩⟩, ⟨⟨true,16338426⟩,⟨true,16266525⟩⟩,
        ⟨⟨false,1816457⟩,⟨false,1825578⟩⟩, ⟨⟨true,175901⟩,⟨true,174481⟩⟩,
        ⟨⟨false,19742⟩,⟨false,20240⟩⟩, ⟨⟨true,2165⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3162497402760⟩,⟨false,3163849304737⟩⟩, [
        ⟨⟨false,3144654246704⟩,⟨false,3146012351939⟩⟩,
        ⟨⟨true,333678739048⟩,⟨true,333321173219⟩⟩,
        ⟨⟨false,35545676568⟩,⟨false,35608164407⟩⟩, ⟨⟨true,3822349812⟩,⟨true,3812864530⟩⟩,
        ⟨⟨false,411292465⟩,⟨false,412634207⟩⟩, ⟨⟨true,44785626⟩,⟨true,44603526⟩⟩,
        ⟨⟨false,4861645⟩,⟨false,4885732⟩⟩, ⟨⟨true,535582⟩,⟨true,532419⟩⟩,
        ⟨⟨false,58556⟩,⟨false,58992⟩⟩, ⟨⟨true,6539⟩,⟨true,6453⟩⟩,
        ⟨⟨false,693⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3162497402760⟩,⟨false,3163849304737⟩⟩,
        ⟨⟨true,335593505363⟩,⟨true,335235208340⟩⟩,
        ⟨⟨false,35752149392⟩,⟨false,35814875503⟩⟩, ⟨⟨true,3844786007⟩,⟨true,3835256637⟩⟩,
        ⟨⟨false,413733217⟩,⟨false,415081863⟩⟩, ⟨⟨true,45053936⟩,⟨true,44870838⟩⟩,
        ⟨⟨false,4891051⟩,⟨false,4915278⟩⟩, ⟨⟨true,538845⟩,⟨true,535671⟩⟩,
        ⟨⟨false,58914⟩,⟨false,59354⟩⟩, ⟨⟨true,6582⟩,⟨true,6489⟩⟩,
        ⟨⟨false,699⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4813202662145⟩,⟨false,4815142989072⟩⟩, [
        ⟨⟨false,4790423002784⟩,⟨false,4792372776950⟩⟩,
        ⟨⟨true,460374237543⟩,⟨true,459858512337⟩⟩,
        ⟨⟨false,45389084791⟩,⟨false,45473425533⟩⟩, ⟨⟨true,4599070503⟩,⟨true,4587054176⟩⟩,
        ⟨⟨false,472808453⟩,⟨false,474420750⟩⟩, ⟨⟨true,49747467⟩,⟨true,49537675⟩⟩,
        ⟨⟨false,5260805⟩,⟨false,5287682⟩⟩, ⟨⟨true,568415⟩,⟨true,564949⟩⟩,
        ⟨⟨false,61209⟩,⟨false,61711⟩⟩, ⟨⟨true,6788⟩,⟨true,6649⟩⟩,
        ⟨⟨false,689⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4813202662145⟩,⟨false,4815142989072⟩⟩,
        ⟨⟨true,462677427710⟩,⟨true,462160816627⟩⟩,
        ⟨⟨false,45626409791⟩,⟨false,45711035896⟩⟩, ⟨⟨true,4623988151⟩,⟨true,4611920995⟩⟩,
        ⟨⟨false,475449415⟩,⟨false,477069421⟩⟩, ⟨⟨true,50032190⟩,⟨true,49821308⟩⟩,
        ⟨⟨false,5291551⟩,⟨false,5318577⟩⟩, ⟨⟨true,571788⟩,⟨true,568313⟩⟩,
        ⟨⟨false,61577⟩,⟨false,62081⟩⟩, ⟨⟨true,6831⟩,⟨true,6685⟩⟩,
        ⟨⟨false,696⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5646649758066⟩,⟨false,5648828615992⟩⟩, [
        ⟨⟨false,5622898708203⟩,⟨false,5625088177184⟩⟩,
        ⟨⟨true,499985661290⟩,⟨true,499401043443⟩⟩,
        ⟨⟨false,47326176899⟩,⟨false,47417049059⟩⟩, ⟨⟨true,4697050962⟩,⟨true,4684530852⟩⟩,
        ⟨⟨false,477826911⟩,⟨false,479475039⟩⟩, ⟨⟨true,50013283⟩,⟨true,49801019⟩⟩,
        ⟨⟨false,5274829⟩,⟨false,5301900⟩⟩, ⟨⟨true,569207⟩,⟨true,565687⟩⟩,
        ⟨⟨false,61229⟩,⟨false,61779⟩⟩, ⟨⟨true,6820⟩,⟨true,6633⟩⟩,
        ⟨⟨false,673⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5646649758066⟩,⟨false,5648828615992⟩⟩,
        ⟨⟨true,502337764587⟩,⟨true,501752229213⟩⟩,
        ⟨⟨false,47566018538⟩,⟨false,47657182676⟩⟩, ⟨⟨true,4722101312⟩,⟨true,4709529742⟩⟩,
        ⟨⟨false,480474914⟩,⟨false,482130798⟩⟩, ⟨⟨true,50298391⟩,⟨true,50085029⟩⟩,
        ⟨⟨false,5305595⟩,⟨false,5332820⟩⟩, ⟨⟨true,572580⟩,⟨true,569051⟩⟩,
        ⟨⟨false,61597⟩,⟨false,62149⟩⟩, ⟨⟨true,6863⟩,⟨true,6669⟩⟩,
        ⟨⟨false,680⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6053707104810⟩,⟨false,6055974158456⟩⟩, [
        ⟨⟨false,6029876260755⟩,⟨false,6032154097888⟩⟩,
        ⟨⟨true,507275944920⟩,⟨true,506661387400⟩⟩,
        ⟨⟨false,47484918064⟩,⟨false,47577091313⟩⟩, ⟨⟨true,4700909062⟩,⟨true,4688340538⟩⟩,
        ⟨⟨false,477923222⟩,⟨false,479573118⟩⟩, ⟨⟨true,50015883⟩,⟨true,49803520⟩⟩,
        ⟨⟨false,5274876⟩,⟨false,5301996⟩⟩, ⟨⟨true,569239⟩,⟨true,565671⟩⟩,
        ⟨⟨false,61213⟩,⟨false,61811⟩⟩, ⟨⟨true,6852⟩,⟨true,6617⟩⟩,
        ⟨⟨false,657⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6053707104810⟩,⟨false,6055974158456⟩⟩,
        ⟨⟨true,509629968140⟩,⟨true,509014487758⟩⟩,
        ⟨⟨false,47724808113⟩,⟨false,47817273727⟩⟩, ⟨⟨true,4725960694⟩,⟨true,4713340695⟩⟩,
        ⟨⟨false,480571261⟩,⟨false,482228910⟩⟩, ⟨⟨true,50300991⟩,⟨true,50087530⟩⟩,
        ⟨⟨false,5305642⟩,⟨false,5332916⟩⟩, ⟨⟨true,572612⟩,⟨true,569035⟩⟩,
        ⟨⟨false,61581⟩,⟨false,62181⟩⟩, ⟨⟨true,6895⟩,⟨true,6653⟩⟩,
        ⟨⟨false,664⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6246009999023⟩,⟨false,6248319927315⟩⟩, [
        ⟨⟨false,6222158085222⟩,⟨false,6224478903063⟩⟩,
        ⟨⟨true,504964286659⟩,⟨true,504336492596⟩⟩,
        ⟨⟨false,47526784455⟩,⟨false,47619281915⟩⟩, ⟨⟨true,4700035422⟩,⟨true,4687456786⟩⟩,
        ⟨⟨false,477942905⟩,⟨false,479593158⟩⟩, ⟨⟨true,50015437⟩,⟨true,49803021⟩⟩,
        ⟨⟨false,5274868⟩,⟨false,5302036⟩⟩, ⟨⟨true,569256⟩,⟨true,565640⟩⟩,
        ⟨⟨false,61197⟩,⟨false,61843⟩⟩, ⟨⟨true,6869⟩,⟨true,6586⟩⟩,
        ⟨⟨false,641⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6246009999023⟩,⟨false,6248319927315⟩⟩,
        ⟨⟨true,507317869210⟩,⟨true,506689154818⟩⟩,
        ⟨⟨false,47766684432⟩,⟨false,47859474261⟩⟩, ⟨⟨true,4725086820⟩,⟨true,4712456706⟩⟩,
        ⟨⟨false,480590948⟩,⟨false,482248955⟩⟩, ⟨⟨true,50300545⟩,⟨true,50087031⟩⟩,
        ⟨⟨false,5305634⟩,⟨false,5332956⟩⟩, ⟨⟨true,572629⟩,⟨true,569004⟩⟩,
        ⟨⟨false,61565⟩,⟨false,62213⟩⟩, ⟨⟨true,6912⟩,⟨true,6622⟩⟩,
        ⟨⟨false,648⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6333884695782⟩,⟨false,6336223362415⟩⟩, [
        ⟨⟨false,6309950996261⟩,⟨false,6312300765510⟩⟩,
        ⟨⟨true,501257404845⟩,⟨true,500623571981⟩⟩,
        ⟨⟨false,47689818502⟩,⟨false,47782787944⟩⟩, ⟨⟨true,4692584957⟩,⟨true,4679976349⟩⟩,
        ⟨⟨false,478295193⟩,⟨false,479947455⟩⟩, ⟨⟨true,49998291⟩,⟨true,49785717⟩⟩,
        ⟨⟨false,5275700⟩,⟨false,5302925⟩⟩, ⟨⟨true,569237⟩,⟨true,565572⟩⟩,
        ⟨⟨false,61181⟩,⟨false,61875⟩⟩, ⟨⟨true,6885⟩,⟨true,6554⟩⟩,
        ⟨⟨false,625⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6333884695782⟩,⟨false,6336223362415⟩⟩,
        ⟨⟨true,503607250266⟩,⟨true,502972501584⟩⟩,
        ⟨⟨false,47929895280⟩,⟨false,48023156998⟩⟩, ⟨⟨true,4717627742⟩,⟨true,4704967645⟩⟩,
        ⟨⟨false,480943666⟩,⟨false,482603681⟩⟩, ⟨⟨true,50283376⟩,⟨true,50069702⟩⟩,
        ⟨⟨false,5306469⟩,⟨false,5333845⟩⟩, ⟨⟨true,572609⟩,⟨true,568936⟩⟩,
        ⟨⟨false,61549⟩,⟨false,62245⟩⟩, ⟨⟨true,6928⟩,⟨true,6590⟩⟩,
        ⟨⟨false,632⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6372727481891⟩,⟨false,6375082968788⟩⟩, [
        ⟨⟨false,6348689690212⟩,⟨false,6351056427238⟩⟩,
        ⟨⟨true,498441703126⟩,⟨true,497804997964⟩⟩,
        ⟨⟨false,47897366144⟩,⟨false,47990724440⟩⟩, ⟨⟨true,4677069229⟩,⟨true,4664419875⟩⟩,
        ⟨⟨false,479471147⟩,⟨false,481127334⟩⟩, ⟨⟨true,49908007⟩,⟨true,49695020⟩⟩,
        ⟨⟨false,5282699⟩,⟨false,5310002⟩⟩, ⟨⟨true,568706⟩,⟨true,564991⟩⟩,
        ⟨⟨false,61200⟩,⟨false,61942⟩⟩, ⟨⟨true,6901⟩,⟨true,6522⟩⟩,
        ⟨⟨false,609⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6372727481891⟩,⟨false,6375082968788⟩⟩,
        ⟨⟨true,500783767066⟩,⟨true,500146150314⟩⟩,
        ⟨⟨false,48138032702⟩,⟨false,48231683391⟩⟩, ⟨⟨true,4702066715⟩,⟨true,4689365839⟩⟩,
        ⟨⟨false,482123144⟩,⟨false,483787084⟩⟩, ⟨⟨true,50192815⟩,⟨true,49978724⟩⟩,
        ⟨⟨false,5313490⟩,⟨false,5340947⟩⟩, ⟨⟨true,572078⟩,⟨true,568353⟩⟩,
        ⟨⟨false,61568⟩,⟨false,62313⟩⟩, ⟨⟨true,6944⟩,⟨true,6558⟩⟩,
        ⟨⟨false,616⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6389335787140⟩,⟨false,6391700258261⟩⟩, [
        ⟨⟨false,6365208724356⟩,⟨false,6367584517934⟩⟩,
        ⟨⟨true,496733710912⟩,⟨true,496095424469⟩⟩,
        ⟨⟨false,48075213651⟩,⟨false,48168828650⟩⟩, ⟨⟨true,4658418447⟩,⟨true,4645731077⟩⟩,
        ⟨⟨false,481441054⟩,⟨false,483102349⟩⟩, ⟨⟨true,49698483⟩,⟨true,49484823⟩⟩,
        ⟨⟨false,5305117⟩,⟨false,5332546⟩⟩, ⟨⟨true,566310⟩,⟨true,562538⟩⟩,
        ⟨⟨false,61438⟩,⟨false,62229⟩⟩, ⟨⟨true,6897⟩,⟨true,6470⟩⟩,
        ⟨⟨false,593⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6389335787140⟩,⟨false,6391700258261⟩⟩,
        ⟨⟨true,499066412152⟩,⟨true,498427217168⟩⟩,
        ⟨⟨false,48316869065⟩,⟨false,48410776837⟩⟩, ⟨⟨true,4683310741⟩,⟨true,4670571766⟩⟩,
        ⟨⟨false,484104319⟩,⟨false,485773380⟩⟩, ⟨⟨true,49982077⟩,⟨true,49767311⟩⟩,
        ⟨⟨false,5336043⟩,⟨false,5363626⟩⟩, ⟨⟨true,569666⟩,⟨true,565887⟩⟩,
        ⟨⟨false,61807⟩,⟨false,62604⟩⟩, ⟨⟨true,6940⟩,⟨true,6506⟩⟩,
        ⟨⟨false,600⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,401744633226⟩,⟨false,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,401744633226⟩,⟨false,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z71B0
