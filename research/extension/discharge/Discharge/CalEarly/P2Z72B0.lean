import Discharge.CalEarly.P2Z72D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z72B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z72D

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

private def midA : Iv := ⟨⟨false,14836347870234⟩,⟨false,14838426919324⟩⟩
private def halfA : Iv := ⟨⟨false,3800013321979⟩,⟨false,3800061237653⟩⟩
private def midB : Iv := ⟨⟨false,22650383989459⟩,⟨false,22652579054086⟩⟩
private def halfB : Iv := ⟨⟨false,4014022797241⟩,⟨false,4014090897115⟩⟩
private def midDiff : Iv := ⟨⟨true,7814152134765⟩,⟨true,7814036119222⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891960481845⟩,⟨true,3891898195719⟩⟩,
    ⟨⟨false,129434304459⟩,⟨false,129434733743⟩⟩, ⟨⟨false,825520696⟩,⟨false,825618738⟩⟩,
    ⟨⟨true,15646104⟩,⟨true,15645077⟩⟩, ⟨⟨true,778013⟩,⟨true,777945⟩⟩,
    ⟨⟨false,14870⟩,⟨false,14876⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891899334043⟩,⟨false,3891959375977⟩⟩,
    ⟨⟨false,132032310013⟩,⟨false,132033305357⟩⟩, ⟨⟨false,1178209427⟩,⟨false,1178307264⟩⟩,
    ⟨⟨true,13615239⟩,⟨true,13615101⟩⟩, ⟨⟨true,1046357⟩,⟨true,1046258⟩⟩,
    ⟨⟨false,10906⟩,⟨false,10910⟩⟩, ⟨⟨false,1359⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1175933325024⟩,⟨false,1176268375119⟩⟩, [
        ⟨⟨false,1169617869709⟩,⟨false,1169956917588⟩⟩,
        ⟨⟨true,121038055608⟩,⟨true,120928136917⟩⟩,
        ⟨⟨false,12582225708⟩,⟨false,12602009986⟩⟩, ⟨⟨true,1320212971⟩,⟨true,1317209498⟩⟩,
        ⟨⟨false,138715190⟩,⟨false,139135862⟩⟩, ⟨⟨true,14747456⟩,⟨true,14691165⟩⟩,
        ⟨⟨false,1564338⟩,⟨false,1571676⟩⟩, ⟨⟨true,168376⟩,⟨true,167413⟩⟩,
        ⟨⟨false,17988⟩,⟨false,18139⟩⟩, ⟨⟨true,1982⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1175933325024⟩,⟨false,1176268375119⟩⟩,
        ⟨⟨true,121699280625⟩,⟨true,121589309382⟩⟩,
        ⟨⟨false,12651855760⟩,⟨false,12671698114⟩⟩, ⟨⟨true,1327599661⟩,⟨true,1324584162⟩⟩,
        ⟨⟨false,139500487⟩,⟨false,139923096⟩⟩, ⟨⟨true,14831788⟩,⟨true,14775217⟩⟩,
        ⟨⟨false,1573376⟩,⟨false,1580755⟩⟩, ⟨⟨true,169357⟩,⟨true,168391⟩⟩,
        ⟨⟨false,18095⟩,⟨false,18247⟩⟩, ⟨⟨true,1994⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1983462674790⟩,⟨false,1983976402823⟩⟩, [
        ⟨⟨false,1974871079490⟩,⟨false,1975391078392⟩⟩,
        ⟨⟨true,181188726598⟩,⟨true,181013355369⟩⟩,
        ⟨⟨false,17120897464⟩,⟨false,17149912959⟩⟩, ⟨⟨true,1668124703⟩,⟨true,1664060831⟩⟩,
        ⟨⟨false,165512516⟩,⟨false,166044663⟩⟩, ⟨⟨true,16849976⟩,⟨true,16782487⟩⟩,
        ⟨⟨false,1729055⟩,⟨false,1737512⟩⟩, ⟨⟨true,181579⟩,⟨true,180483⟩⟩,
        ⟨⟨false,19014⟩,⟨false,19220⟩⟩, ⟨⟨true,2091⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1983462674790⟩,⟨false,1983976402823⟩⟩,
        ⟨⟨true,182023908232⟩,⟨true,181848477285⟩⟩,
        ⟨⟨false,17203966969⟩,⟨false,17233056024⟩⟩, ⟨⟨true,1676562719⟩,⟨true,1672484374⟩⟩,
        ⟨⟨false,166380432⟩,⟨false,166914814⟩⟩, ⟨⟨true,16940903⟩,⟨true,16873102⟩⟩,
        ⟨⟨false,1738617⟩,⟨false,1747119⟩⟩, ⟨⟨true,182604⟩,⟨true,181502⟩⟩,
        ⟨⟨false,19123⟩,⟨false,19332⟩⟩, ⟨⟨true,2103⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2521728563516⟩,⟨false,2522327443465⟩⟩, [
        ⟨⟨false,2512556441256⟩,⟨false,2513162562607⟩⟩,
        ⟨⟨true,205769088747⟩,⟨true,205554781149⟩⟩,
        ⟨⟨false,18278433092⟩,⟨false,18311140440⟩⟩, ⟨⟨true,1724603235⟩,⟨true,1720260772⟩⟩,
        ⟨⟨false,168309619⟩,⟨false,168861070⟩⟩, ⟨⟨true,16993420⟩,⟨true,16924620⟩⟩,
        ⟨⟨false,1736387⟩,⟨false,1744966⟩⟩, ⟨⟨true,181993⟩,⟨true,180846⟩⟩,
        ⟨⟨false,19014⟩,⟨false,19268⟩⟩, ⟨⟨true,2123⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2521728563516⟩,⟨false,2522327443465⟩⟩,
        ⟨⟨true,206632460315⟩,⟨true,206418087993⟩⟩,
        ⟨⟨false,18362905384⟩,⟨false,18395689315⟩⟩, ⟨⟨true,1733112847⟩,⟨true,1728755606⟩⟩,
        ⟨⟨false,169181225⟩,⟨false,169734928⟩⟩, ⟨⟨true,17084543⟩,⟨true,17015429⟩⟩,
        ⟨⟨false,1745961⟩,⟨false,1754582⟩⟩, ⟨⟨true,183019⟩,⟨true,181865⟩⟩,
        ⟨⟨false,19123⟩,⟨false,19380⟩⟩, ⟨⟨true,2135⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2869984306700⟩,⟨false,2870616520997⟩⟩, [
        ⟨⟨false,2860752341744⟩,⟨false,2861391977034⟩⟩,
        ⟨⟨true,211528656510⟩,⟨true,211290927094⟩⟩,
        ⟨⟨false,18397437455⟩,⟨false,18431114194⟩⟩, ⟨⟨true,1727372410⟩,⟨true,1722995507⟩⟩,
        ⟨⟨false,168376100⟩,⟨false,168928770⟩⟩, ⟨⟨true,16995158⟩,⟨true,16926277⟩⟩,
        ⟨⟨false,1736410⟩,⟨false,1745037⟩⟩, ⟨⟨true,182025⟩,⟨true,180830⟩⟩,
        ⟨⟨false,18998⟩,⟨false,19300⟩⟩, ⟨⟨true,2155⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2869984306700⟩,⟨false,2870616520997⟩⟩,
        ⟨⟨true,212393405688⟩,⟨true,212155608688⟩⟩,
        ⟨⟨false,18481943172⟩,⟨false,18515696743⟩⟩, ⟨⟨true,1735882873⟩,⟨true,1731491183⟩⟩,
        ⟨⟨false,169247727⟩,⟨false,169802652⟩⟩, ⟨⟨true,17086282⟩,⟨true,17017086⟩⟩,
        ⟨⟨false,1745984⟩,⟨false,1754653⟩⟩, ⟨⟨true,183051⟩,⟨true,181849⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19412⟩⟩, ⟨⟨true,2167⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3088684059629⟩,⟨false,3089338043460⟩⟩, [
        ⟨⟨false,3079426152487⟩,⟨false,3080087681626⟩⟩,
        ⟨⟨true,208725320755⟩,⟨true,208473170042⟩⟩,
        ⟨⟨false,18448989104⟩,⟨false,18483070396⟩⟩, ⟨⟨true,1726289498⟩,⟨true,1721899642⟩⟩,
        ⟨⟨false,168400533⟩,⟨false,168953655⟩⟩, ⟨⟨true,16994598⟩,⟨true,16925662⟩⟩,
        ⟨⟨false,1736405⟩,⟨false,1745080⟩⟩, ⟨⟨true,182041⟩,⟨true,180798⟩⟩,
        ⟨⟨false,18982⟩,⟨false,19332⟩⟩, ⟨⟨true,2171⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3088684059629⟩,⟨false,3089338043460⟩⟩,
        ⟨⟨true,209589523507⟩,⟨true,209337308539⟩⟩,
        ⟨⟨false,18533507123⟩,⟨false,18567665306⟩⟩, ⟨⟨true,1734799673⟩,⟨true,1730395025⟩⟩,
        ⟨⟨false,169272165⟩,⟨false,169827544⟩⟩, ⟨⟨true,17085722⟩,⟨true,17016471⟩⟩,
        ⟨⟨false,1745979⟩,⟨false,1754696⟩⟩, ⟨⟨true,183067⟩,⟨true,181817⟩⟩,
        ⟨⟨false,19091⟩,⟨false,19444⟩⟩, ⟨⟨true,2183⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3221988412836⟩,⟨false,3222666547288⟩⟩, [
        ⟨⟨false,3212605767201⟩,⟨false,3213291765186⟩⟩,
        ⟨⟨true,203083108332⟩,⟨true,202821831856⟩⟩,
        ⟨⟨false,18697665277⟩,⟨false,18732442785⟩⟩, ⟨⟨true,1714925074⟩,⟨true,1710487218⟩⟩,
        ⟨⟨false,168936793⟩,⟨false,169493140⟩⟩, ⟨⟨true,16968601⟩,⟨true,16899424⟩⟩,
        ⟨⟨false,1737677⟩,⟨false,1746407⟩⟩, ⟨⟨true,181999⟩,⟨true,180708⟩⟩,
        ⟨⟨false,18966⟩,⟨false,19364⟩⟩, ⟨⟨true,2187⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3221988412836⟩,⟨false,3222666547288⟩⟩,
        ⟨⟨true,203941609448⟩,⟨true,203680277051⟩⟩,
        ⟨⟨false,18782452459⟩,⟨false,18817306721⟩⟩, ⟨⟨true,1723422197⟩,⟨true,1718969522⟩⟩,
        ⟨⟨false,169809074⟩,⟨false,170367681⟩⟩, ⟨⟨true,17059690⟩,⟨true,16990201⟩⟩,
        ⟨⟨false,1747251⟩,⟨false,1756025⟩⟩, ⟨⟨true,183025⟩,⟨true,181727⟩⟩,
        ⟨⟨false,19075⟩,⟨false,19476⟩⟩, ⟨⟨true,2199⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3300856799717⟩,⟨false,3301555768094⟩⟩, [
        ⟨⟨false,3291266251628⟩,⟨false,3291973389947⟩⟩,
        ⟨⟨true,197412397284⟩,⟨true,197145230481⟩⟩,
        ⟨⟨false,19112201908⟩,⟨false,19147746693⟩⟩, ⟨⟨true,1684203142⟩,⟨true,1679686551⟩⟩,
        ⟨⟨false,171243683⟩,⟨false,171808011⟩⟩, ⟨⟨true,16793216⟩,⟨true,16723223⟩⟩,
        ⟨⟨false,1751153⟩,⟨false,1759991⟩⟩, ⟨⟨true,180973⟩,⟨true,179629⟩⟩,
        ⟨⟨false,19025⟩,⟨false,19471⟩⟩, ⟨⟨true,2202⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3300856799717⟩,⟨false,3301555768094⟩⟩,
        ⟨⟨true,198255491262⟩,⟨true,197988277545⟩⟩,
        ⟨⟨false,19198146217⟩,⟨false,19233767764⟩⟩, ⟨⟨true,1692612265⟩,⟨true,1688080797⟩⟩,
        ⟨⟨false,172122728⟩,⟨false,172689339⟩⟩, ⟨⟨true,16883779⟩,⟨true,16813469⟩⟩,
        ⟨⟨false,1760770⟩,⟨false,1769654⟩⟩, ⟨⟨true,181996⟩,⟨true,180645⟩⟩,
        ⟨⟨false,19134⟩,⟨false,19583⟩⟩, ⟨⟨true,2214⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3346149073184⟩,⟨false,3346863826726⟩⟩, [
        ⟨⟨false,3336321630800⟩,⟨false,3337044773204⟩⟩,
        ⟨⟨true,192817198588⟩,⟨true,192546190161⟩⟩,
        ⟨⟨false,19584155180⟩,⟨false,19620382799⟩⟩, ⟨⟨true,1635387599⟩,⟨true,1630773318⟩⟩,
        ⟨⟨false,176328065⟩,⟨false,176905217⟩⟩, ⟨⟨true,16260087⟩,⟨true,16188379⟩⟩,
        ⟨⟨false,1807411⟩,⟨false,1816495⟩⟩, ⟨⟨true,175018⟩,⟨true,173601⟩⟩,
        ⟨⟨false,19640⟩,⟨false,20136⟩⟩, ⟨⟨true,2155⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3346149073184⟩,⟨false,3346863826726⟩⟩,
        ⟨⟨true,193635790214⟩,⟨true,193364741464⟩⟩,
        ⟨⟨false,19672651629⟩,⟨false,19708956643⟩⟩, ⟨⟨true,1643529071⟩,⟨true,1638899725⟩⟩,
        ⟨⟨false,177235365⟩,⟨false,177814837⟩⟩, ⟨⟨true,16347650⟩,⟨true,16275619⟩⟩,
        ⟨⟨false,1817349⟩,⟨false,1826481⟩⟩, ⟨⟨true,176004⟩,⟨true,174583⟩⟩,
        ⟨⟨false,19751⟩,⟨false,20251⟩⟩, ⟨⟨true,2167⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3164376569391⟩,⟨false,3165729599603⟩⟩, [
        ⟨⟨false,3146522176818⟩,⟨false,3147881414458⟩⟩,
        ⟨⟨true,333882959786⟩,⟨true,333525102994⟩⟩,
        ⟨⟨false,35568051379⟩,⟨false,35630590231⟩⟩, ⟨⟨true,3824824352⟩,⟨true,3815331257⟩⟩,
        ⟨⟨false,411565662⟩,⟨false,412908524⟩⟩, ⟨⟨true,44816171⟩,⟨true,44633916⟩⟩,
        ⟨⟨false,4865037⟩,⟨false,4889150⟩⟩, ⟨⟨true,535963⟩,⟨true,532801⟩⟩,
        ⟨⟨false,58598⟩,⟨false,59034⟩⟩, ⟨⟨true,6547⟩,⟨true,6457⟩⟩,
        ⟨⟨false,693⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3164376569391⟩,⟨false,3165729599603⟩⟩,
        ⟨⟨true,335798965560⟩,⟨true,335440376920⟩⟩,
        ⟨⟨false,35774661400⟩,⟨false,35837438736⟩⟩, ⟨⟨true,3847275845⟩,⟨true,3837738630⟩⟩,
        ⟨⟨false,414008123⟩,⟨false,415357891⟩⟩, ⟨⟨true,45084673⟩,⟨true,44901421⟩⟩,
        ⟨⟨false,4894467⟩,⟨false,4918717⟩⟩, ⟨⟨true,539231⟩,⟨true,536053⟩⟩,
        ⟨⟨false,58959⟩,⟨false,59400⟩⟩, ⟨⟨true,6586⟩,⟨true,6497⟩⟩,
        ⟨⟨false,699⟩,⟨false,754⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4815791950368⟩,⟨false,4817733821010⟩⟩, [
        ⟨⟨false,4792998728925⟩,⟨false,4794950052685⟩⟩,
        ⟨⟨true,460635580804⟩,⟨true,460119461404⟩⟩,
        ⟨⟨false,45416094046⟩,⟨false,45500500060⟩⟩, ⟨⟨true,4601926564⟩,⟨true,4589900761⟩⟩,
        ⟨⟨false,473113026⟩,⟨false,474726627⟩⟩, ⟨⟨true,49780640⟩,⟨true,49570676⟩⟩,
        ⟨⟨false,5264414⟩,⟨false,5291320⟩⟩, ⟨⟨true,568812⟩,⟨true,565348⟩⟩,
        ⟨⟨false,61252⟩,⟨false,61755⟩⟩, ⟨⟨true,6796⟩,⟨true,6653⟩⟩,
        ⟨⟨false,689⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4815791950368⟩,⟨false,4817733821010⟩⟩,
        ⟨⟨true,462940201163⟩,⟨true,462423195112⟩⟩,
        ⟨⟨false,45653571991⟩,⟨false,45738263611⟩⟩, ⟨⟨true,4626860827⟩,⟨true,4614784152⟩⟩,
        ⟨⟨false,475755809⟩,⟨false,477377115⟩⟩, ⟨⟨true,50065565⟩,⟨true,49854512⟩⟩,
        ⟨⟨false,5295186⟩,⟨false,5322238⟩⟩, ⟨⟨true,572193⟩,⟨true,568712⟩⟩,
        ⟨⟨false,61624⟩,⟨false,62128⟩⟩, ⟨⟨true,6836⟩,⟨true,6693⟩⟩,
        ⟨⟨false,696⟩,⟨false,799⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5649459042205⟩,⟨false,5651639584982⟩⟩, [
        ⟨⟨false,5625694124442⟩,⟨false,5627885284678⟩⟩,
        ⟨⟨true,500258494794⟩,⟨true,499673449507⟩⟩,
        ⟨⟨false,47353795245⟩,⟨false,47444735826⟩⟩, ⟨⟨true,4699940214⟩,⟨true,4687410377⟩⟩,
        ⟨⟨false,478133293⟩,⟨false,479782739⟩⟩, ⟨⟨true,50046559⟩,⟨true,49834123⟩⟩,
        ⟨⟨false,5278444⟩,⟨false,5305547⟩⟩, ⟨⟨true,569604⟩,⟨true,566086⟩⟩,
        ⟨⟨false,61272⟩,⟨false,61823⟩⟩, ⟨⟨true,6828⟩,⟨true,6637⟩⟩,
        ⟨⟨false,673⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5649459042205⟩,⟨false,5651639584982⟩⟩,
        ⟨⟨true,502612044836⟩,⟨true,502026081234⟩⟩,
        ⟨⟨false,47593790736⟩,⟨false,47685023539⟩⟩, ⟨⟨true,4725007227⟩,⟨true,4712425893⟩⟩,
        ⟨⟨false,480783124⟩,⟨false,482440320⟩⟩, ⟨⟨true,50331867⟩,⟨true,50118337⟩⟩,
        ⟨⟨false,5309237⟩,⟨false,5336486⟩⟩, ⟨⟨true,572985⟩,⟨true,569450⟩⟩,
        ⟨⟨false,61644⟩,⟨false,62196⟩⟩, ⟨⟨true,6868⟩,⟨true,6677⟩⟩,
        ⟨⟨false,680⟩,⟨false,831⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6056555264031⟩,⟨false,6058824047434⟩⟩, [
        ⟨⟨false,6032710538101⟩,⟨false,6034990111448⟩⟩,
        ⟨⟨true,507549818990⟩,⟨true,506934825028⟩⟩,
        ⟨⟨false,47512564109⟩,⟨false,47604806168⟩⟩, ⟨⟨true,4703799098⟩,⟨true,4691220832⟩⟩,
        ⟨⟨false,478229628⟩,⟨false,479880840⟩⟩, ⟨⟨true,50049159⟩,⟨true,49836624⟩⟩,
        ⟨⟨false,5278491⟩,⟨false,5305643⟩⟩, ⟨⟨true,569636⟩,⟨true,566070⟩⟩,
        ⟨⟨false,61256⟩,⟨false,61855⟩⟩, ⟨⟨true,6860⟩,⟨true,6621⟩⟩,
        ⟨⟨false,657⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6056555264031⟩,⟨false,6058824047434⟩⟩,
        ⟨⟨true,509905289343⟩,⟨true,509289371730⟩⟩,
        ⟨⟨false,47752608021⟩,⟨false,47845142695⟩⟩, ⟨⟨true,4728867395⟩,⟨true,4716237613⟩⟩,
        ⟨⟨false,480879491⟩,⟨false,482538456⟩⟩, ⟨⟨true,50334468⟩,⟨true,50120839⟩⟩,
        ⟨⟨false,5309284⟩,⟨false,5336582⟩⟩, ⟨⟨true,573017⟩,⟨true,569434⟩⟩,
        ⟨⟨false,61628⟩,⟨false,62228⟩⟩, ⟨⟨true,6900⟩,⟨true,6661⟩⟩,
        ⟨⟨false,664⟩,⟨false,863⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6248843701329⟩,⟨false,6251155373667⟩⟩, [
        ⟨⟨false,6224977908021⟩,⟨false,6227300476370⟩⟩,
        ⟨⟨true,505238412052⟩,⟨true,504610180148⟩⟩,
        ⟨⟨false,47554425750⟩,⟨false,47646992030⟩⟩, ⟨⟨true,4702925557⟩,⟨true,4690337179⟩⟩,
        ⟨⟨false,478249309⟩,⟨false,479900877⟩⟩, ⟨⟨true,50048713⟩,⟨true,49836125⟩⟩,
        ⟨⟨false,5278483⟩,⟨false,5305683⟩⟩, ⟨⟨true,569653⟩,⟨true,566039⟩⟩,
        ⟨⟨false,61240⟩,⟨false,61887⟩⟩, ⟨⟨true,6877⟩,⟨true,6590⟩⟩,
        ⟨⟨false,641⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6248843701329⟩,⟨false,6251155373667⟩⟩,
        ⟨⟨true,507593441787⟩,⟨true,506964288761⟩⟩,
        ⟨⟨false,47794479588⟩,⟨false,47887338486⟩⟩, ⟨⟨true,4727993620⟩,⟨true,4715353724⟩⟩,
        ⟨⟨false,480899178⟩,⟨false,482558499⟩⟩, ⟨⟨true,50334022⟩,⟨true,50120340⟩⟩,
        ⟨⟨false,5309276⟩,⟨false,5336622⟩⟩, ⟨⟨true,573034⟩,⟨true,569403⟩⟩,
        ⟨⟨false,61612⟩,⟨false,62260⟩⟩, ⟨⟨true,6917⟩,⟨true,6630⟩⟩,
        ⟨⟨false,648⟩,⟨false,895⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6336696597676⟩,⟨false,6339037010505⟩⟩, [
        ⟨⟨false,6312749038520⟩,⟨false,6315100560424⟩⟩,
        ⟨⟨true,501532442490⟩,⟨true,500898172373⟩⟩,
        ⟨⟨false,47717420090⟩,⟨false,47810458328⟩⟩, ⟨⟨true,4695476879⟩,⟨true,4682858530⟩⟩,
        ⟨⟨false,478601515⟩,⟨false,480255088⟩⟩, ⟨⟨true,50031572⟩,⟨true,49818824⟩⟩,
        ⟨⟨false,5279315⟩,⟨false,5306572⟩⟩, ⟨⟨true,569634⟩,⟨true,565971⟩⟩,
        ⟨⟨false,61224⟩,⟨false,61919⟩⟩, ⟨⟨true,6893⟩,⟨true,6558⟩⟩,
        ⟨⟨false,625⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6336696597676⟩,⟨false,6339037010505⟩⟩,
        ⟨⟨true,503883735995⟩,⟨true,503248549260⟩⟩,
        ⟨⟨false,47957650688⟩,⟨false,48050981450⟩⟩, ⟨⟨true,4720536331⟩,⟨true,4707866454⟩⟩,
        ⟨⟨false,481251816⟩,⟨false,482913143⟩⟩, ⟨⟨true,50316859⟩,⟨true,50103016⟩⟩,
        ⟨⟨false,5310110⟩,⟨false,5337511⟩⟩, ⟨⟨true,573015⟩,⟨true,569335⟩⟩,
        ⟨⟨false,61596⟩,⟨false,62292⟩⟩, ⟨⟨true,6933⟩,⟨true,6598⟩⟩,
        ⟨⟨false,632⟩,⟨false,927⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6375522945053⟩,⟨false,6377880175712⟩⟩, [
        ⟨⟨false,6351471336003⟩,⟨false,6353839823211⟩⟩,
        ⟨⟨true,498717908733⟩,⟨true,498080767075⟩⟩,
        ⟨⟨false,47924883400⟩,⟨false,48018310395⟩⟩, ⟨⟨true,4679967322⟩,⟨true,4667308235⟩⟩,
        ⟨⟨false,479777013⟩,⟨false,481434506⟩⟩, ⟨⟨true,49941321⟩,⟨true,49728158⟩⟩,
        ⟨⟨false,5286312⟩,⟨false,5313647⟩⟩, ⟨⟨true,569103⟩,⟨true,565391⟩⟩,
        ⟨⟨false,61243⟩,⟨false,61986⟩⟩, ⟨⟨true,6909⟩,⟨true,6526⟩⟩,
        ⟨⟨false,609⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6375522945053⟩,⟨false,6377880175712⟩⟩,
        ⟨⟨true,501061423842⟩,⟨true,500423369803⟩⟩,
        ⟨⟨false,48165703549⟩,⟨false,48259423182⟩⟩, ⟨⟨true,4704981492⟩,⟨true,4692270846⟩⟩,
        ⟨⟨false,482430838⟩,⟨false,484096088⟩⟩, ⟨⟨true,50226333⟩,⟨true,50012076⟩⟩,
        ⟨⟨false,5317129⟩,⟨false,5344609⟩⟩, ⟨⟨true,572484⟩,⟨true,568752⟩⟩,
        ⟨⟨false,61615⟩,⟨false,62360⟩⟩, ⟨⟨true,6949⟩,⟨true,6566⟩⟩,
        ⟨⟨false,616⟩,⟨false,959⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6392121276065⟩,⟨false,6394487487809⟩⟩, [
        ⟨⟨false,6367980447464⟩,⟨false,6370357988055⟩⟩,
        ⟨⟨true,497010922889⟩,⟨true,496372200552⟩⟩,
        ⟨⟨false,48102628162⟩,⟨false,48196311746⟩⟩, ⟨⟨true,4661327098⟩,⟨true,4648630015⟩⟩,
        ⟨⟨false,481745829⟩,⟨false,483408427⟩⟩, ⟨⟨true,49731913⟩,⟨true,49518076⟩⟩,
        ⟨⟨false,5308720⟩,⟨false,5336180⟩⟩, ⟨⟨true,566710⟩,⟨true,562939⟩⟩,
        ⟨⟨false,61481⟩,⟨false,62273⟩⟩, ⟨⟨true,6905⟩,⟨true,6474⟩⟩,
        ⟨⟨false,593⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6392121276065⟩,⟨false,6394487487809⟩⟩,
        ⟨⟨true,499345080597⟩,⟨true,498705448931⟩⟩,
        ⟨⟨false,48344436620⟩,⟨false,48438413219⟩⟩, ⟨⟨true,4686236137⟩,⟨true,4673487404⟩⟩,
        ⟨⟨false,484410913⟩,⟨false,486081284⟩⟩, ⟨⟨true,50015709⟩,⟨true,49800779⟩⟩,
        ⟨⟨false,5339668⟩,⟨false,5367273⟩⟩, ⟨⟨true,570076⟩,⟨true,566287⟩⟩,
        ⟨⟨false,61854⟩,⟨false,62651⟩⟩, ⟨⟨true,6945⟩,⟨true,6514⟩⟩,
        ⟨⟨false,600⟩,⟨false,991⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,422889087606⟩,⟨false,433461314796⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,422889087606⟩,⟨false,433461314796⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z72B0
