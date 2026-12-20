import Discharge.CalEarly.P2Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z31B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z31D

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

private def midA : Iv := ⟨⟨false,14668029766202⟩,⟨false,14670108815291⟩⟩
private def halfA : Iv := ⟨⟨false,3796152321989⟩,⟨false,3796200237663⟩⟩
private def midB : Iv := ⟨⟨false,22472704621080⟩,⟨false,22474899685707⟩⟩
private def halfB : Iv := ⟨⟨false,4008522532884⟩,⟨false,4008590632759⟩⟩
private def midDiff : Iv := ⟨⟨true,7804790870418⟩,⟨true,7804674854876⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887111482220⟩,⟨true,3887051858740⟩⟩,
    ⟨⟨false,129399998681⟩,⟨false,129400427965⟩⟩, ⟨⟨false,817588546⟩,⟨false,817686588⟩⟩,
    ⟨⟨true,15728026⟩,⟨true,15726999⟩⟩, ⟨⟨true,772878⟩,⟨true,772810⟩⟩,
    ⟨⟨false,15007⟩,⟨false,15013⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887050334431⟩,⟨false,3887113039011⟩⟩,
    ⟨⟨false,131952193982⟩,⟨false,131953189326⟩⟩, ⟨⟨false,1170293267⟩,⟨false,1170391104⟩⟩,
    ⟨⟨true,13625007⟩,⟨true,13624869⟩⟩, ⟨⟨true,1038818⟩,⟨true,1038719⟩⟩,
    ⟨⟨false,10970⟩,⟨false,10974⟩⟩, ⟨⟨false,1341⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1152708985698⟩,⟨false,1153035341677⟩⟩, [
        ⟨⟨false,1146516276359⟩,⟨false,1146846287109⟩⟩,
        ⟨⟨true,118666154905⟩,⟨true,118561543923⟩⟩,
        ⟨⟨false,12338246894⟩,⟨false,12357018572⟩⟩, ⟨⟨true,1294752142⟩,⟨true,1291903420⟩⟩,
        ⟨⟨false,136075072⟩,⟨false,136474248⟩⟩, ⟨⟨true,14467664⟩,⟨true,14414202⟩⟩,
        ⟨⟨false,1535130⟩,⟨false,1542106⟩⟩, ⟨⟨true,165237⟩,⟨true,164321⟩⟩,
        ⟨⟨false,17662⟩,⟨false,17806⟩⟩, ⟨⟨true,1946⟩,⟨true,1888⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1152708985698⟩,⟨false,1153035341677⟩⟩,
        ⟨⟨true,119314658798⟩,⟨true,119209984387⟩⟩,
        ⟨⟨false,12406548594⟩,⟨false,12425376832⟩⟩, ⟨⟨true,1301999026⟩,⟨true,1299138728⟩⟩,
        ⟨⟨false,136845670⟩,⟨false,137246708⟩⟩, ⟨⟨true,14550424⟩,⟨true,14496698⟩⟩,
        ⟨⟨false,1544003⟩,⟨false,1551021⟩⟩, ⟨⟨true,166202⟩,⟨true,165278⟩⟩,
        ⟨⟨false,17763⟩,⟨false,17910⟩⟩, ⟨⟨true,1958⟩,⟨true,1899⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1948704693561⟩,⟨false,1949205746746⟩⟩, [
        ⟨⟨false,1940267235218⟩,⟨false,1940774050657⟩⟩,
        ⟨⟨true,177972411386⟩,⟨true,177805405807⟩⟩,
        ⟨⟨false,16814610645⟩,⟨false,16842174931⟩⟩, ⟨⟨true,1637946779⟩,⟨true,1634087051⟩⟩,
        ⟨⟨false,162519015⟩,⟨false,163024624⟩⟩, ⟨⟨true,16542682⟩,⟨true,16478515⟩⟩,
        ⟨⟨false,1697764⟩,⟨false,1705813⟩⟩, ⟨⟨true,178278⟩,⟨true,177228⟩⟩,
        ⟨⟨false,18675⟩,⟨false,18874⟩⟩, ⟨⟨true,2055⟩,⟨true,1947⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1948704693561⟩,⟨false,1949205746746⟩⟩,
        ⟨⟨true,178792524455⟩,⟨true,178625443964⟩⟩,
        ⟨⟨false,16896173735⟩,⟨false,16923809761⟩⟩, ⟨⟨true,1646231302⟩,⟨true,1642357624⟩⟩,
        ⟨⟨false,163371184⟩,⟨false,163878940⟩⟩, ⟨⟨true,16631958⟩,⟨true,16567492⟩⟩,
        ⟨⟨false,1707157⟩,⟨false,1715251⟩⟩, ⟨⟨true,179281⟩,⟨true,178229⟩⟩,
        ⟨⟨false,18779⟩,⟨false,18981⟩⟩, ⟨⟨true,2067⟩,⟨true,1959⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2482274095658⟩,⟨false,2482858602522⟩⟩, [
        ⟨⟨false,2473260622710⟩,⟨false,2473851798963⟩⟩,
        ⟨⟨true,202350314403⟩,⟨true,202146107393⟩⟩,
        ⟨⟨false,17963267878⟩,⟨false,17994367708⟩⟩, ⟨⟨true,1694010729⟩,⟨true,1689883472⟩⟩,
        ⟨⟨false,165297395⟩,⟨false,165821588⟩⟩, ⟨⟨true,16685199⟩,⟨true,16619768⟩⟩,
        ⟨⟨false,1705054⟩,⟨false,1713220⟩⟩, ⟨⟨true,178690⟩,⟨true,177587⟩⟩,
        ⟨⟨false,18675⟩,⟨false,18922⟩⟩, ⟨⟨true,2087⟩,⟨true,1931⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2482274095658⟩,⟨false,2482858602522⟩⟩,
        ⟨⟨true,203198413327⟩,⟨true,202994125285⟩⟩,
        ⟨⟨false,18046224228⟩,⟨false,18077398781⟩⟩, ⟨⟨true,1702366391⟩,⟨true,1698224885⟩⟩,
        ⟨⟨false,166153229⟩,⟨false,166679593⟩⟩, ⟨⟨true,16774667⟩,⟨true,16708939⟩⟩,
        ⟨⟨false,1714458⟩,⟨false,1722670⟩⟩, ⟨⟨true,179693⟩,⟨true,178590⟩⟩,
        ⟨⟨false,18779⟩,⟨false,19029⟩⟩, ⟨⟨true,2099⟩,⟨true,1943⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2829458503807⟩,⟨false,2830075621634⟩⟩, [
        ⟨⟨false,2820385211482⟩,⟨false,2821009165015⟩⟩,
        ⟨⟨true,208101981867⟩,⟨true,207875315419⟩⟩,
        ⟨⟨false,18082254412⟩,⟨false,18114292477⟩⟩, ⟨⟨true,1696781723⟩,⟨true,1692620971⟩⟩,
        ⟨⟨false,165364025⟩,⟨false,165889411⟩⟩, ⟨⟨true,16686940⟩,⟨true,16621432⟩⟩,
        ⟨⟨false,1705077⟩,⟨false,1713292⟩⟩, ⟨⟨true,178722⟩,⟨true,177571⟩⟩,
        ⟨⟨false,18659⟩,⟨false,18954⟩⟩, ⟨⟨true,2119⟩,⟨true,1915⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2829458503807⟩,⟨false,2830075621634⟩⟩,
        ⟨⟨true,208951459607⟩,⟨true,208724709149⟩⟩,
        ⟨⟨false,18165244258⟩,⟨false,18197357289⟩⟩, ⟨⟨true,1705138236⟩,⟨true,1700963233⟩⟩,
        ⟨⟨false,166219881⟩,⟨false,166747436⟩⟩, ⟨⟨true,16776409⟩,⟨true,16710603⟩⟩,
        ⟨⟨false,1714481⟩,⟨false,1722742⟩⟩, ⟨⟨true,179725⟩,⟨true,178574⟩⟩,
        ⟨⟨false,18763⟩,⟨false,19061⟩⟩, ⟨⟨true,2131⟩,⟨true,1927⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3048741177491⟩,⟨false,3049379718396⟩⟩, [
        ⟨⟨false,3039641984253⟩,⟨false,3040287477901⟩⟩,
        ⟨⟨true,205299018511⟩,⟨true,205058444345⟩⟩,
        ⟨⟨false,18133737299⟩,⟨false,18166166945⟩⟩, ⟨⟨true,1695701934⟩,⟨true,1691528608⟩⟩,
        ⟨⟨false,165388344⟩,⟨false,165914174⟩⟩, ⟨⟨true,16686386⟩,⟨true,16620823⟩⟩,
        ⟨⟨false,1705071⟩,⟨false,1713335⟩⟩, ⟨⟨true,178738⟩,⟨true,177539⟩⟩,
        ⟨⟨false,18643⟩,⟨false,18986⟩⟩, ⟨⟨true,2135⟩,⟨true,1883⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3048741177491⟩,⟨false,3049379718396⟩⟩,
        ⟨⟨true,206147951512⟩,⟨true,205907296602⟩⟩,
        ⟨⟨false,18216739384⟩,⟨false,18249244060⟩⟩, ⟨⟨true,1704058158⟩,⟨true,1699870582⟩⟩,
        ⟨⟨false,166244208⟩,⟨false,166772205⟩⟩, ⟨⟨true,16775854⟩,⟨true,16709994⟩⟩,
        ⟨⟨false,1714475⟩,⟨false,1722785⟩⟩, ⟨⟨true,179741⟩,⟨true,178542⟩⟩,
        ⟨⟨false,18747⟩,⟨false,19093⟩⟩, ⟨⟨true,2147⟩,⟨true,1895⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3183178769190⟩,⟨false,3183841381652⟩⟩, [
        ⟨⟨false,3173954049866⟩,⟨false,3174623921441⟩⟩,
        ⟨⟨true,199614886330⟩,⟨true,199365441541⟩⟩,
        ⟨⟨false,18384011457⟩,⟨false,18417114215⟩⟩, ⟨⟨true,1684275461⟩,⟨true,1680055605⟩⟩,
        ⟨⟨false,165927021⟩,⟨false,166455994⟩⟩, ⟨⟨true,16660294⟩,⟨true,16594495⟩⟩,
        ⟨⟨false,1706346⟩,⟨false,1714666⟩⟩, ⟨⟨true,178696⟩,⟨true,177449⟩⟩,
        ⟨⟨false,18627⟩,⟨false,19018⟩⟩, ⟨⟨true,2151⟩,⟨true,1851⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3183178769190⟩,⟨false,3183841381652⟩⟩,
        ⟨⟨true,200458087138⟩,⟨true,200208569717⟩⟩,
        ⟨⟨false,18467283904⟩,⟨false,18500461541⟩⟩, ⟨⟨true,1692618593⟩,⟨true,1688384447⟩⟩,
        ⟨⟨false,166783533⟩,⟨false,167314675⟩⟩, ⟨⟨true,16749730⟩,⟨true,16683637⟩⟩,
        ⟨⟨false,1715750⟩,⟨false,1724119⟩⟩, ⟨⟨true,179699⟩,⟨true,178452⟩⟩,
        ⟨⟨false,18731⟩,⟨false,19125⟩⟩, ⟨⟨true,2163⟩,⟨true,1863⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3263185391974⟩,⟨false,3263868947858⟩⟩, [
        ⟨⟨false,3253750108765⟩,⟨false,3254441220244⟩⟩,
        ⟨⟨true,193866799686⟩,⟨true,193611574455⟩⟩,
        ⟨⟨false,18803883476⟩,⟨false,18837735261⟩⟩, ⟨⟨true,1653181569⟩,⟨true,1648885089⟩⟩,
        ⟨⟨false,168260088⟩,⟨false,168796846⟩⟩, ⟨⟨true,16483053⟩,⟨true,16416453⟩⟩,
        ⟨⟨false,1719955⟩,⟨false,1728385⟩⟩, ⟨⟨true,177661⟩,⟨true,176360⟩⟩,
        ⟨⟨false,18686⟩,⟨false,19126⟩⟩, ⟨⟨true,2166⟩,⟨true,1818⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3263185391974⟩,⟨false,3263868947858⟩⟩,
        ⟨⟨true,194694407851⟩,⟨true,194439118641⟩⟩,
        ⟨⟨false,18888326111⟩,⟨false,18922252777⟩⟩, ⟨⟨true,1661435783⟩,⟨true,1657124945⟩⟩,
        ⟨⟨false,169123434⟩,⟨false,169662378⟩⟩, ⟨⟨true,16571956⟩,⟨true,16505062⟩⟩,
        ⟨⟨false,1729400⟩,⟨false,1737877⟩⟩, ⟨⟨true,178660⟩,⟨true,177359⟩⟩,
        ⟨⟨false,18791⟩,⟨false,19233⟩⟩, ⟨⟨true,2178⟩,⟨true,1830⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3309404324659⟩,⟨false,3310103865384⟩⟩, [
        ⟨⟨false,3299727637309⟩,⟨false,3300434945621⟩⟩,
        ⟨⟨true,189180735653⟩,⟨true,188921702974⟩⟩,
        ⟨⟨false,19284845713⟩,⟨false,19319370545⟩⟩, ⟨⟨true,1603467421⟩,⟨true,1599075008⟩⟩,
        ⟨⟨false,173434616⟩,⟨false,173983941⟩⟩, ⟨⟨true,15940835⟩,⟨true,15872550⟩⟩,
        ⟨⟨false,1777135⟩,⟨false,1785809⟩⟩, ⟨⟨true,171611⟩,⟨true,170240⟩⟩,
        ⟨⟨false,19309⟩,⟨false,19802⟩⟩, ⟨⟨true,2119⟩,⟨true,1723⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3309404324659⟩,⟨false,3310103865384⟩⟩,
        ⟨⟨true,189983391777⟩,⟨true,189724301088⟩⟩,
        ⟨⟨false,19371885606⟩,⟨false,19406485969⟩⟩, ⟨⟨true,1611449434⟩,⟨true,1607042480⟩⟩,
        ⟨⟨false,174326677⟩,⟨false,174878224⟩⟩, ⟨⟨true,16026690⟩,⟨true,15958102⟩⟩,
        ⟨⟨false,1786908⟩,⟨false,1795625⟩⟩, ⟨⟨true,172576⟩,⟨true,171203⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19914⟩⟩, ⟨⟨true,2131⟩,⟨true,1735⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3089315373145⟩,⟨false,3090625418719⟩⟩, [
        ⟨⟨false,3071926615387⟩,⟨false,3073243610402⟩⟩,
        ⟨⟨true,325568927737⟩,⟨true,325213769994⟩⟩,
        ⟨⟨false,34639077592⟩,⟨false,34701413739⟩⟩, ⟨⟨true,3720631254⟩,⟨true,3711162433⟩⟩,
        ⟨⟨false,399847114⟩,⟨false,401185779⟩⟩, ⟨⟨true,43492909⟩,⟨true,43311432⟩⟩,
        ⟨⟨false,4715330⟩,⟨false,4739301⟩⟩, ⟨⟨true,518940⟩,⟨true,515807⟩⟩,
        ⟨⟨false,56662⟩,⟨false,57094⟩⟩, ⟨⟨true,6326⟩,⟨true,6232⟩⟩,
        ⟨⟨false,666⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3089315373145⟩,⟨false,3090625418719⟩⟩,
        ⟨⟨true,327432639859⟩,⟨true,327076825115⟩⟩,
        ⟨⟨false,34839812630⟩,⟨false,34902379046⟩⟩, ⟨⟨true,3742418693⟩,⟨true,3732906728⟩⟩,
        ⟨⟨false,402214501⟩,⟨false,403559952⟩⟩, ⟨⟨true,43752876⟩,⟨true,43570412⟩⟩,
        ⟨⟨false,4743788⟩,⟨false,4767897⟩⟩, ⟨⟨true,522099⟩,⟨true,518947⟩⟩,
        ⟨⟨false,57010⟩,⟨false,57445⟩⟩, ⟨⟨true,6365⟩,⟨true,6273⟩⟩,
        ⟨⟨false,674⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4712275385546⟩,⟨false,4714158421005⟩⟩, [
        ⟨⟨false,4690047464672⟩,⟨false,4691940969975⟩⟩,
        ⟨⟨true,449948840075⟩,⟨true,449434937057⟩⟩,
        ⟨⟨false,44287810286⟩,⟨false,44372133542⟩⟩, ⟨⟨true,4480938189⟩,⟨true,4468924683⟩⟩,
        ⟨⟨false,459970976⟩,⟨false,461581208⟩⟩, ⟨⟨true,48336314⟩,⟨true,48127092⟩⟩,
        ⟨⟨false,5104365⟩,⟨false,5131120⟩⟩, ⟨⟨true,550903⟩,⟨true,547465⟩⟩,
        ⟨⟨false,59241⟩,⟨false,59736⟩⟩, ⟨⟨true,6566⟩,⟨true,6422⟩⟩,
        ⟨⟨false,662⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4712275385546⟩,⟨false,4714158421005⟩⟩,
        ⟨⟨true,452192741913⟩,⟨true,451678045226⟩⟩,
        ⟨⟨false,44518701072⟩,⟨false,44603300388⟩⟩, ⟨⟨true,4505147696⟩,⟨true,4493084400⟩⟩,
        ⟨⟨false,462533504⟩,⟨false,464151320⟩⟩, ⟨⟨true,48612258⟩,⟨true,48401962⟩⟩,
        ⟨⟨false,5134126⟩,⟨false,5161025⟩⟩, ⟨⟨true,554170⟩,⟨true,550715⟩⟩,
        ⟨⟨false,59598⟩,⟨false,60096⟩⟩, ⟨⟨true,6607⟩,⟨true,6463⟩⟩,
        ⟨⟨false,670⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5537098828511⟩,⟨false,5539215110323⟩⟩, [
        ⟨⟨false,5513913555888⟩,⟨false,5516041560149⟩⟩,
        ⟨⟨true,489066734076⟩,⟨true,488482918150⟩⟩,
        ⟨⟨false,46196713975⟩,⟨false,46287658913⟩⟩, ⟨⟨true,4577316445⟩,⟨true,4564793665⟩⟩,
        ⟨⟨false,464897351⟩,⟨false,466543694⟩⟩, ⟨⟨true,48596840⟩,⟨true,48385132⟩⟩,
        ⟨⟨false,5118082⟩,⟨false,5145035⟩⟩, ⟨⟨true,551676⟩,⟨true,548182⟩⟩,
        ⟨⟨false,59261⟩,⟨false,59804⟩⟩, ⟨⟨true,6598⟩,⟨true,6406⟩⟩,
        ⟨⟨false,646⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5537098828511⟩,⟨false,5539215110323⟩⟩,
        ⟨⟨true,491358744250⟩,⟨true,490774106308⟩⟩,
        ⟨⟨false,46430075459⟩,⟨false,46521302930⟩⟩, ⟨⟨true,4601655997⟩,⟨true,4589082805⟩⟩,
        ⟨⟨false,467466768⟩,⟨false,469120739⟩⟩, ⟨⟨true,48873162⟩,⟨true,48660371⟩⟩,
        ⟨⟨false,5147864⟩,⟨false,5174960⟩⟩, ⟨⟨true,554946⟩,⟨true,551435⟩⟩,
        ⟨⟨false,59618⟩,⟨false,60164⟩⟩, ⟨⟨true,6639⟩,⟨true,6447⟩⟩,
        ⟨⟨false,654⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5942627615006⟩,⟨false,5944830375688⟩⟩, [
        ⟨⟨false,5919363479182⟩,⟨false,5921578151579⟩⟩,
        ⟨⟨true,496294720246⟩,⟨true,495680182763⟩⟩,
        ⟨⟨false,46353565778⟩,⟨false,46445833719⟩⟩, ⟨⟨true,4581118671⟩,⟨true,4568546960⟩⟩,
        ⟨⟨false,464991971⟩,⟨false,466640088⟩⟩, ⟨⟨true,48599389⟩,⟨true,48387582⟩⟩,
        ⟨⟨false,5118129⟩,⟨false,5145130⟩⟩, ⟨⟨true,551708⟩,⟨true,548166⟩⟩,
        ⟨⟨false,59245⟩,⟨false,59836⟩⟩, ⟨⟨true,6630⟩,⟨true,6390⟩⟩,
        ⟨⟨false,630⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5942627615006⟩,⟨false,5944830375688⟩⟩,
        ⟨⟨true,498588622131⟩,⟨true,497973257571⟩⟩,
        ⟨⟨false,46586974831⟩,⟨false,46679525688⟩⟩, ⟨⟨true,4605459480⟩,⟨true,4592837339⟩⟩,
        ⟨⟨false,467561420⟩,⟨false,469217167⟩⟩, ⟨⟨true,48875714⟩,⟨true,48662822⟩⟩,
        ⟨⟨false,5147911⟩,⟨false,5175055⟩⟩, ⟨⟨true,554978⟩,⟨true,551419⟩⟩,
        ⟨⟨false,59602⟩,⟨false,60196⟩⟩, ⟨⟨true,6671⟩,⟨true,6431⟩⟩,
        ⟨⟨false,638⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6135501540697⟩,⟨false,6137746628602⟩⟩, [
        ⟨⟨false,6112216111409⟩,⟨false,6114473223643⟩⟩,
        ⟨⟨true,493962936146⟩,⟨true,493334677426⟩⟩,
        ⟨⟨false,46395866301⟩,⟨false,46488471825⟩⟩, ⟨⟨true,4580234437⟩,⟨true,4567652204⟩⟩,
        ⟨⟨false,465011921⟩,⟨false,466660412⟩⟩, ⟨⟨true,48598937⟩,⟨true,48387075⟩⟩,
        ⟨⟨false,5118121⟩,⟨false,5145170⟩⟩, ⟨⟨true,551725⟩,⟨true,548135⟩⟩,
        ⟨⟨false,59229⟩,⟨false,59868⟩⟩, ⟨⟨true,6647⟩,⟨true,6359⟩⟩,
        ⟨⟨false,614⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6135501540697⟩,⟨false,6137746628602⟩⟩,
        ⟨⟨true,496256391924⟩,⟨true,495627308734⟩⟩,
        ⟨⟨false,46629285422⟩,⟨false,46722173866⟩⟩, ⟨⟨true,4604575006⟩,⟨true,4591942344⟩⟩,
        ⟨⟨false,467581376⟩,⟨false,469237497⟩⟩, ⟨⟨true,48875262⟩,⟨true,48662315⟩⟩,
        ⟨⟨false,5147903⟩,⟨false,5175095⟩⟩, ⟨⟨true,554995⟩,⟨true,551388⟩⟩,
        ⟨⟨false,59586⟩,⟨false,60228⟩⟩, ⟨⟨true,6688⟩,⟨true,6400⟩⟩,
        ⟨⟨false,622⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6224239957664⟩,⟨false,6226513720796⟩⟩, [
        ⟨⟨false,6200871746130⟩,⟨false,6203157757887⟩⟩,
        ⟨⟨true,490215227318⟩,⟨true,489580656722⟩⟩,
        ⟨⟨false,46560869491⟩,⟨false,46653969894⟩⟩, ⟨⟨true,4572687010⟩,⟨true,4560073244⟩⟩,
        ⟨⟨false,465369084⟩,⟨false,467019682⟩⟩, ⟨⟨true,48581541⟩,⟨true,48369511⟩⟩,
        ⟨⟨false,5118968⟩,⟨false,5146071⟩⟩, ⟨⟨true,551703⟩,⟨true,548065⟩⟩,
        ⟨⟨false,59213⟩,⟨false,59900⟩⟩, ⟨⟨true,6663⟩,⟨true,6327⟩⟩,
        ⟨⟨false,598⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6224239957664⟩,⟨false,6226513720796⟩⟩,
        ⟨⟨true,492504896933⟩,⟨true,491869506644⟩⟩,
        ⟨⟨false,46794467877⟩,⟨false,46887851104⟩⟩, ⟨⟨true,4597018840⟩,⟨true,4584354634⟩⟩,
        ⟨⟨false,467938975⟩,⟨false,469597205⟩⟩, ⟨⟨true,48857844⟩,⟨true,48644731⟩⟩,
        ⟨⟨false,5148753⟩,⟨false,5175997⟩⟩, ⟨⟨true,554973⟩,⟨true,551318⟩⟩,
        ⟨⟨false,59570⟩,⟨false,60260⟩⟩, ⟨⟨true,6704⟩,⟨true,6368⟩⟩,
        ⟨⟨false,606⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6263736294025⟩,⟨false,6266026990736⟩⟩, [
        ⟨⟨false,6240262150627⟩,⟨false,6242565252971⟩⟩,
        ⟨⟨true,487351022868⟩,⟨true,486713436859⟩⟩,
        ⟨⟨false,46772071417⟩,⟨false,46865581123⟩⟩, ⟨⟨true,4556892589⟩,⟨true,4544235861⟩⟩,
        ⟨⟨false,466566543⟩,⟨false,468221283⟩⟩, ⟨⟨true,48489581⟩,⟨true,48277113⟩⟩,
        ⟨⟨false,5126099⟩,⟨false,5153285⟩⟩, ⟨⟨true,551164⟩,⟨true,547477⟩⟩,
        ⟨⟨false,59233⟩,⟨false,59968⟩⟩, ⟨⟨true,6679⟩,⟨true,6295⟩⟩,
        ⟨⟨false,582⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6263736294025⟩,⟨false,6266026990736⟩⟩,
        ⟨⟨true,489632770718⟩,⟨true,488994369592⟩⟩,
        ⟨⟨false,47006270405⟩,⟨false,47100063055⟩⟩, ⟨⟨true,4581178279⟩,⟨true,4568471075⟩⟩,
        ⟨⟨false,469140026⟩,⟨false,470802398⟩⟩, ⟨⟨true,48765600⟩,⟨true,48552048⟩⟩,
        ⟨⟨false,5155908⟩,⟨false,5183233⟩⟩, ⟨⟨true,554434⟩,⟨true,550727⟩⟩,
        ⟨⟨false,59590⟩,⟨false,60328⟩⟩, ⟨⟨true,6720⟩,⟨true,6336⟩⟩,
        ⟨⟨false,590⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6280742554430⟩,⟨false,6283042370634⟩⟩, [
        ⟨⟨false,6257176986241⟩,⟨false,6259489286526⟩⟩,
        ⟨⟨true,485602000037⟩,⟨true,484962759073⟩⟩,
        ⟨⟨false,46954200857⟩,⟨false,47047981994⟩⟩, ⟨⟨true,4537791884⟩,⟨true,4525094919⟩⟩,
        ⟨⟨false,468584044⟩,⟨false,470244194⟩⟩, ⟨⟨true,48274991⟩,⟨true,48061810⟩⟩,
        ⟨⟨false,5149061⟩,⟨false,5176380⟩⟩, ⟨⟨true,548711⟩,⟨true,544964⟩⟩,
        ⟨⟨false,59480⟩,⟨false,60263⟩⟩, ⟨⟨true,6675⟩,⟨true,6243⟩⟩,
        ⟨⟨false,566⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6280742554430⟩,⟨false,6283042370634⟩⟩,
        ⟨⟨true,487874158884⟩,⟨true,487234106153⟩⟩,
        ⟨⟨false,47189412642⟩,⟨false,47283477105⟩⟩, ⟨⟨true,4561969839⟩,⟨true,4549222301⟩⟩,
        ⟨⟨false,471169067⟩,⟨false,472836865⟩⟩, ⟨⟨true,48549766⟩,⟨true,48335498⟩⟩,
        ⟨⟨false,5179005⟩,⟨false,5206461⟩⟩, ⟨⟨true,551964⟩,⟨true,548200⟩⟩,
        ⟨⟨false,59837⟩,⟨false,60624⟩⟩, ⟨⟨true,6716⟩,⟨true,6284⟩⟩,
        ⟨⟨false,574⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,433461314796⟩,⟨true,422889087606⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,433461314796⟩,⟨true,422889087606⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z31B1
