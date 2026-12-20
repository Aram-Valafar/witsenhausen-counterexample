import Discharge.CalEarly.P2Z63D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z63B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z63D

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

private def midA : Iv := ⟨⟨false,14801007999218⟩,⟨false,14803086608511⟩⟩
private def halfA : Iv := ⟨⟨false,3799199700298⟩,⟨false,3799247511468⟩⟩
private def midB : Iv := ⟨⟨false,22613073544588⟩,⟨false,22615267982940⟩⟩
private def halfB : Iv := ⟨⟨false,4012865845068⟩,⟨false,4012933862965⟩⟩
private def midDiff : Iv := ⟨⟨true,7812181374430⟩,⟨true,7812065545367⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890939740214⟩,⟨true,3890878502366⟩⟩,
    ⟨⟨false,129427028949⟩,⟨false,129427455835⟩⟩, ⟨⟨false,823857331⟩,⟨false,823955329⟩⟩,
    ⟨⟨true,15663176⟩,⟨true,15662153⟩⟩, ⟨⟨true,776936⟩,⟨true,776868⟩⟩,
    ⟨⟨false,14899⟩,⟨false,14905⟩⟩, ⟨⟨false,818⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890879144618⟩,⟨false,3890939130427⟩⟩,
    ⟨⟨false,132015413079⟩,⟨false,132016405801⟩⟩, ⟨⟨false,1176546727⟩,⟨false,1176644522⟩⟩,
    ⟨⟨true,13617168⟩,⟨true,13617035⟩⟩, ⟨⟨true,1044766⟩,⟨true,1044667⟩⟩,
    ⟨⟨false,10920⟩,⟨false,10924⟩⟩, ⟨⟨false,1355⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1171013626217⟩,⟨false,1171346718950⟩⟩, [
        ⟨⟨false,1164719003616⟩,⟨false,1165055968848⟩⟩,
        ⟨⟨true,120585021251⟩,⟨true,120476755120⟩⟩,
        ⟨⟨false,12540927347⟩,⟨false,12560395985⟩⟩, ⟨⟨true,1316428844⟩,⟨true,1313472785⟩⟩,
        ⟨⟨false,138382861⟩,⟨false,138797091⟩⟩, ⟨⟨true,14717855⟩,⟨true,14662393⟩⟩,
        ⟨⟨false,1561951⟩,⟨false,1569190⟩⟩, ⟨⟨true,168180⟩,⟨true,167229⟩⟩,
        ⟨⟨false,17976⟩,⟨false,18125⟩⟩, ⟨⟨true,1980⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1171013626217⟩,⟨false,1171346718950⟩⟩,
        ⟨⟨true,121244364982⟩,⟨true,121136041162⟩⟩,
        ⟨⟨false,12610389449⟩,⟨false,12629915905⟩⟩, ⟨⟨true,1323800861⟩,⟨true,1320832884⟩⟩,
        ⟨⟨false,139166944⟩,⟨false,139583099⟩⟩, ⟨⟨true,14802093⟩,⟨true,14746349⟩⟩,
        ⟨⟨false,1570981⟩,⟨false,1578263⟩⟩, ⟨⟨true,169159⟩,⟨true,168207⟩⟩,
        ⟨⟨false,18083⟩,⟨false,18232⟩⟩, ⟨⟨true,1992⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1976105012237⟩,⟨false,1976615884010⟩⟩, [
        ⟨⟨false,1967538312195⟩,⟨false,1968055268935⟩⟩,
        ⟨⟨true,180591451484⟩,⟨true,180418738274⟩⟩,
        ⟨⟨false,17071609256⟩,⟨false,17100167649⟩⟩, ⟨⟨true,1663926253⟩,⟨true,1659925198⟩⟩,
        ⟨⟨false,165165424⟩,⟨false,165689616⟩⟩, ⟨⟨true,16820320⟩,⟨true,16753794⟩⟩,
        ⟨⟨false,1726770⟩,⟨false,1735114⟩⟩, ⟨⟨true,181400⟩,⟨true,180315⟩⟩,
        ⟨⟨false,19004⟩,⟨false,19208⟩⟩, ⟨⟨true,2089⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1976105012237⟩,⟨false,1976615884010⟩⟩,
        ⟨⟨true,181424549485⟩,⟨true,181251769504⟩⟩,
        ⟨⟨false,17154503088⟩,⟨false,17183134736⟩⟩, ⟨⟨true,1672349597⟩,⟨true,1668334193⟩⟩,
        ⟨⟨false,166032175⟩,⟨false,166558588⟩⟩, ⟨⟨true,16911159⟩,⟨true,16844325⟩⟩,
        ⟨⟨false,1736327⟩,⟨false,1744718⟩⟩, ⟨⟨true,182425⟩,⟨true,181337⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19319⟩⟩, ⟨⟨true,2101⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2513380297936⟩,⟨false,2513975939798⟩⟩, [
        ⟨⟨false,2504232969585⟩,⟨false,2504835643613⟩⟩,
        ⟨⟨true,205152093968⟩,⟨true,204941048270⟩⟩,
        ⟨⟨false,18229395320⟩,⟨false,18261593899⟩⟩, ⟨⟨true,1720466594⟩,⟨true,1716190365⟩⟩,
        ⟨⟨false,167968318⟩,⟨false,168511607⟩⟩, ⟨⟨true,16964174⟩,⟨true,16896350⟩⟩,
        ⟨⟨false,1734130⟩,⟨false,1742594⟩⟩, ⟨⟨true,181815⟩,⟨true,180679⟩⟩,
        ⟨⟨false,19004⟩,⟨false,19256⟩⟩, ⟨⟨true,2121⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2513380297936⟩,⟨false,2513975939798⟩⟩,
        ⟨⟨true,206013413955⟩,⟨true,205802295997⟩⟩,
        ⟨⟨false,18313694787⟩,⟨false,18345969640⟩⟩, ⟨⟨true,1728961738⟩,⟨true,1724670858⟩⟩,
        ⟨⟨false,168838769⟩,⟨false,169384303⟩⟩, ⟨⟨true,17055212⟩,⟨true,16987073⟩⟩,
        ⟨⟨false,1743699⟩,⟨false,1752207⟩⟩, ⟨⟨true,182840⟩,⟨true,181703⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19367⟩⟩, ⟨⟨true,2133⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2861410522345⟩,⟨false,2862039340545⟩⟩, [
        ⟨⟨false,2852203108950⟩,⟨false,2852839134248⟩⟩,
        ⟨⟨true,210924929346⟩,⟨true,210690818097⟩⟩,
        ⟨⟨false,18348893754⟩,⟨false,18382052039⟩⟩, ⟨⟨true,1723251618⟩,⟨true,1718941189⟩⟩,
        ⟨⟨false,168035307⟩,⟨false,168579807⟩⟩, ⟨⟨true,16965927⟩,⟨true,16898023⟩⟩,
        ⟨⟨false,1734153⟩,⟨false,1742666⟩⟩, ⟨⟨true,181847⟩,⟨true,180663⟩⟩,
        ⟨⟨false,18988⟩,⟨false,19288⟩⟩, ⟨⟨true,2153⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2861410522345⟩,⟨false,2862039340545⟩⟩,
        ⟨⟨true,211787634962⟩,⟨true,211553448534⟩⟩,
        ⟨⟨false,18433226901⟩,⟨false,18466461705⟩⟩, ⟨⟨true,1731747627⟩,⟨true,1727422531⟩⟩,
        ⟨⟨false,168905779⟩,⟨false,169452526⟩⟩, ⟨⟨true,17056966⟩,⟨true,16988746⟩⟩,
        ⟨⟨false,1743722⟩,⟨false,1752279⟩⟩, ⟨⟨true,182872⟩,⟨true,181687⟩⟩,
        ⟨⟨false,19097⟩,⟨false,19399⟩⟩, ⟨⟨true,2165⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3080232617233⟩,⟨false,3080883129160⟩⟩, [
        ⟨⟨false,3070999392329⟩,⟨false,3071657232287⟩⟩,
        ⟨⟨true,208131061632⟩,⟨true,207882733896⟩⟩,
        ⟨⟨false,18400190555⟩,⟨false,18433747255⟩⟩, ⟨⟨true,1722175981⟩,⟨true,1717852806⟩⟩,
        ⟨⟨false,168059530⟩,⟨false,168604477⟩⟩, ⟨⟨true,16965374⟩,⟨true,16897414⟩⟩,
        ⟨⟨false,1734147⟩,⟨false,1742709⟩⟩, ⟨⟨true,181863⟩,⟨true,180631⟩⟩,
        ⟨⟨false,18972⟩,⟨false,19320⟩⟩, ⟨⟨true,2169⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3080232617233⟩,⟨false,3080883129160⟩⟩,
        ⟨⟨true,208993224532⟩,⟨true,208744824907⟩⟩,
        ⟨⟨false,18484535896⟩,⟨false,18518169174⟩⟩, ⟨⟨true,1730671703⟩,⟨true,1726333858⟩⟩,
        ⟨⟨false,168930009⟩,⟨false,169477203⟩⟩, ⟨⟨true,17056412⟩,⟨true,16988137⟩⟩,
        ⟨⟨false,1743716⟩,⟨false,1752322⟩⟩, ⟨⟨true,182888⟩,⟨true,181655⟩⟩,
        ⟨⟨false,19081⟩,⟨false,19431⟩⟩, ⟨⟨true,2181⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3213774335498⟩,⟨false,3214448975987⟩⟩, [
        ⟨⟨false,3204416452396⟩,⟨false,3205098733821⟩⟩,
        ⟨⟨true,202485783577⟩,⟨true,202228443236⟩⟩,
        ⟨⟨false,18648717118⟩,⟨false,18682959426⟩⟩, ⟨⟨true,1710830569⟩,⟨true,1706460125⟩⟩,
        ⟨⟨false,168594348⟩,⟨false,169142472⟩⟩, ⟨⟨true,16939473⟩,⟨true,16871276⟩⟩,
        ⟨⟨false,1735412⟩,⟨false,1744031⟩⟩, ⟨⟨true,181821⟩,⟨true,180541⟩⟩,
        ⟨⟨false,18956⟩,⟨false,19352⟩⟩, ⟨⟨true,2185⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3213774335498⟩,⟨false,3214448975987⟩⟩,
        ⟨⟨true,203342254599⟩,⟨true,203084850587⟩⟩,
        ⟨⟨false,18733330900⟩,⟨false,18767649633⟩⟩, ⟨⟨true,1719313295⟩,⟨true,1714928134⟩⟩,
        ⟨⟨false,169465472⟩,⟨false,170015844⟩⟩, ⟨⟨true,17030478⟩,⟨true,16961965⟩⟩,
        ⟨⟨false,1744982⟩,⟨false,1753646⟩⟩, ⟨⟨true,182846⟩,⟨true,181565⟩⟩,
        ⟨⟨false,19065⟩,⟨false,19463⟩⟩, ⟨⟨true,2197⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3292880597542⟩,⟨false,3293576089332⟩⟩, [
        ⟨⟨false,3283314502362⟩,⟨false,3284017936763⟩⟩,
        ⟨⟨true,196802268229⟩,⟨true,196539096379⟩⟩,
        ⟨⟨false,19063882401⟩,⟨false,19098882583⟩⟩, ⟨⟨true,1680084261⟩,⟨true,1675636178⟩⟩,
        ⟨⟨false,170901433⟩,⟨false,171457430⟩⟩, ⟨⟨true,16764195⟩,⟨true,16695192⟩⟩,
        ⟨⟨false,1748870⟩,⟨false,1757599⟩⟩, ⟨⟨true,180799⟩,⟨true,179464⟩⟩,
        ⟨⟨false,19015⟩,⟨false,19459⟩⟩, ⟨⟨true,2200⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3292880597542⟩,⟨false,3293576089332⟩⟩,
        ⟨⟨true,197643320300⟩,⟨true,197380093614⟩⟩,
        ⟨⟨false,19149653382⟩,⟨false,19184729996⟩⟩, ⟨⟨true,1688479048⟩,⟨true,1684016179⟩⟩,
        ⟨⟨false,171779320⟩,⟨false,172337579⟩⟩, ⟨⟨true,16854675⟩,⟨true,16785351⟩⟩,
        ⟨⟨false,1758484⟩,⟨false,1767255⟩⟩, ⟨⟨true,181817⟩,⟨true,180485⟩⟩,
        ⟨⟨false,19124⟩,⟨false,19570⟩⟩, ⟨⟨true,2212⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3338366082827⟩,⟨false,3339077396893⟩⟩, [
        ⟨⟨false,3328562352880⟩,⟨false,3329281824954⟩⟩,
        ⟨⟨true,192190042286⟩,⟨true,191923057035⟩⟩,
        ⟨⟨false,19537320811⟩,⟨false,19572997299⟩⟩, ⟨⟨true,1631142031⟩,⟨true,1626597347⟩⟩,
        ⟨⟨false,175996237⟩,⟨false,176564903⟩⟩, ⟨⟨true,16230260⟩,⟨true,16159564⟩⟩,
        ⟨⟨false,1805185⟩,⟨false,1814157⟩⟩, ⟨⟨true,174842⟩,⟨true,173434⟩⟩,
        ⟨⟨false,19630⟩,⟨false,20124⟩⟩, ⟨⟨true,2153⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3338366082827⟩,⟨false,3339077396893⟩⟩,
        ⟨⟨true,193006528930⟩,⟨true,192739495243⟩⟩,
        ⟨⟨false,19625649110⟩,⟨false,19661402665⟩⟩, ⟨⟨true,1639268769⟩,⟨true,1634709116⟩⟩,
        ⟨⟨false,176902407⟩,⟨false,177473365⟩⟩, ⟨⟨true,16317740⟩,⟨true,16246715⟩⟩,
        ⟨⟨false,1815117⟩,⟨false,1824136⟩⟩, ⟨⟨true,175826⟩,⟨true,174420⟩⟩,
        ⟨⟨false,19741⟩,⟨false,20239⟩⟩, ⟨⟨true,2165⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3148445688657⟩,⟨false,3149789161867⟩⟩, [
        ⟨⟨false,3130704635842⟩,⟨false,3132054291840⟩⟩,
        ⟨⟨true,331982947859⟩,⟨true,331627534217⟩⟩,
        ⟨⟨false,35342410100⟩,⟨false,35404498116⟩⟩, ⟨⟨true,3798079234⟩,⟨true,3788659276⟩⟩,
        ⟨⟨false,408425338⟩,⟨false,409757137⟩⟩, ⟨⟨true,44445771⟩,⟨true,44265119⟩⟩,
        ⟨⟨false,4821795⟩,⟨false,4845679⟩⟩, ⟨⟨true,530863⟩,⟨true,527739⟩⟩,
        ⟨⟨false,58006⟩,⟨false,58437⟩⟩, ⟨⟨true,6473⟩,⟨true,6386⟩⟩,
        ⟨⟨false,685⟩,⟨false,741⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3148445688657⟩,⟨false,3149789161867⟩⟩,
        ⟨⟨true,333885549482⟩,⟨true,333529411152⟩⟩,
        ⟨⟨false,35547442809⟩,⟨false,35609767222⟩⟩, ⟨⟨true,3820345094⟩,⟨true,3810881411⟩⟩,
        ⟨⟨false,410846076⟩,⟨false,412184716⟩⟩, ⟨⟨true,44711723⟩,⟨true,44530078⟩⟩,
        ⟨⟨false,4850930⟩,⟨false,4874946⟩⟩, ⟨⟨true,534100⟩,⟨true,530950⟩⟩,
        ⟨⟨false,58360⟩,⟨false,58796⟩⟩, ⟨⟨true,6515⟩,⟨true,6427⟩⟩,
        ⟨⟨false,689⟩,⟨false,747⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4793837266768⟩,⟨false,4795766060580⟩⟩, [
        ⟨⟨false,4771183987864⟩,⟨false,4773122197478⟩⟩,
        ⟨⟨true,458162112849⟩,⟨true,457649294301⟩⟩,
        ⟨⟨false,45137433985⟩,⟨false,45221258717⟩⟩, ⟨⟨true,4570342396⟩,⟨true,4558406547⟩⟩,
        ⟨⟨false,469538741⟩,⟨false,471139284⟩⟩, ⟨⟨true,49371212⟩,⟨true,49163070⟩⟩,
        ⟨⟨false,5217716⟩,⟨false,5244368⟩⟩, ⟨⟨true,563403⟩,⟨true,559981⟩⟩,
        ⟨⟨false,60632⟩,⟨false,61129⟩⟩, ⟨⟨true,6718⟩,⟨true,6579⟩⟩,
        ⟨⟨false,681⟩,⟨false,786⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4793837266768⟩,⟨false,4795766060580⟩⟩,
        ⟨⟨true,460450908192⟩,⟨true,459937211499⟩⟩,
        ⟨⟨false,45373116888⟩,⟨false,45457224773⟩⟩, ⟨⟨true,4595071502⟩,⟨true,4583085232⟩⟩,
        ⟨⟨false,472158067⟩,⟨false,473766247⟩⟩, ⟨⟨true,49653431⟩,⟨true,49444206⟩⟩,
        ⟨⟨false,5248178⟩,⟨false,5274970⟩⟩, ⟨⟨true,566751⟩,⟨true,563300⟩⟩,
        ⟨⟨false,60995⟩,⟨false,61497⟩⟩, ⟨⟨true,6762⟩,⟨true,6620⟩⟩,
        ⟨⟨false,685⟩,⟨false,792⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5625637047982⟩,⟨false,5627803316778⟩⟩, [
        ⟨⟨false,5602016820556⟩,⟨false,5604193665139⟩⟩,
        ⟨⟨true,497642300619⟩,⟨true,497060826357⟩⟩,
        ⟨⟨false,47065669020⟩,⟨false,47155996496⟩⟩, ⟨⟨true,4667757872⟩,⟨true,4655320975⟩⟩,
        ⟨⟨false,474522491⟩,⟨false,476158636⟩⟩, ⟨⟨true,49634895⟩,⟨true,49424297⟩⟩,
        ⟨⟨false,5231613⟩,⟨false,5258459⟩⟩, ⟨⟨true,564187⟩,⟨true,560710⟩⟩,
        ⟨⟨false,60652⟩,⟨false,61197⟩⟩, ⟨⟨true,6750⟩,⟨true,6563⟩⟩,
        ⟨⟨false,665⟩,⟨false,818⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5625637047982⟩,⟨false,5627803316778⟩⟩,
        ⟨⟨true,499979726923⟩,⟨true,499397343059⟩⟩,
        ⟨⟨false,47303851157⟩,⟨false,47394468359⟩⟩, ⟨⟨true,4692618611⟩,⟨true,4680130673⟩⟩,
        ⟨⟨false,477148797⟩,⟨false,478792625⟩⟩, ⟨⟨true,49917495⟩,⟨true,49705812⟩⟩,
        ⟨⟨false,5262096⟩,⟨false,5289082⟩⟩, ⟨⟨true,567536⟩,⟨true,564030⟩⟩,
        ⟨⟨false,61015⟩,⟨false,61565⟩⟩, ⟨⟨true,6794⟩,⟨true,6604⟩⟩,
        ⟨⟨false,669⟩,⟨false,824⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6032403112317⟩,⟨false,6034657240948⟩⟩, [
        ⟨⟨false,6008703591513⟩,⟨false,6010968467260⟩⟩,
        ⟨⟨true,504902617544⟩,⟨true,504291263704⟩⟩,
        ⟨⟨false,47223412787⟩,⟨false,47315035574⟩⟩, ⟨⟨true,4671584026⟩,⟨true,4659099031⟩⟩,
        ⟨⟨false,474617811⟩,⟨false,476255710⟩⟩, ⟨⟨true,49637464⟩,⟨true,49426766⟩⟩,
        ⟨⟨false,5231660⟩,⟨false,5258554⟩⟩, ⟨⟨true,564219⟩,⟨true,560694⟩⟩,
        ⟨⟨false,60636⟩,⟨false,61229⟩⟩, ⟨⟨true,6782⟩,⟨true,6547⟩⟩,
        ⟨⟨false,649⟩,⟨false,850⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6032403112317⟩,⟨false,6034657240948⟩⟩,
        ⟨⟨true,507241947860⟩,⟨true,506629679106⟩⟩,
        ⟨⟨false,47461642835⟩,⟨false,47553555736⟩⟩, ⟨⟨true,4696446032⟩,⟨true,4683909982⟩⟩,
        ⟨⟨false,477244150⟩,⟨false,478889731⟩⟩, ⟨⟨true,49920065⟩,⟨true,49708282⟩⟩,
        ⟨⟨false,5262143⟩,⟨false,5289177⟩⟩, ⟨⟨true,567568⟩,⟨true,564014⟩⟩,
        ⟨⟨false,60999⟩,⟨false,61597⟩⟩, ⟨⟨true,6826⟩,⟨true,6588⟩⟩,
        ⟨⟨false,653⟩,⟨false,856⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6224814433113⟩,⟨false,6227111329280⟩⟩, [
        ⟨⟨false,6201093697654⟩,⟨false,6203401447553⟩⟩,
        ⟨⟨true,502578583978⟩,⟨true,501953999903⟩⟩,
        ⟨⟨false,47265567993⟩,⟨false,47357515786⟩⟩, ⟨⟨true,4670702767⟩,⟨true,4658207610⟩⟩,
        ⟨⟨false,474637698⟩,⟨false,476275959⟩⟩, ⟨⟨true,49637013⟩,⟨true,49426261⟩⟩,
        ⟨⟨false,5231652⟩,⟨false,5258594⟩⟩, ⟨⟨true,564236⟩,⟨true,560663⟩⟩,
        ⟨⟨false,60620⟩,⟨false,61261⟩⟩, ⟨⟨true,6799⟩,⟨true,6516⟩⟩,
        ⟨⟨false,633⟩,⟨false,882⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6224814433113⟩,⟨false,6227111329280⟩⟩,
        ⟨⟨true,504917469795⟩,⟨true,504291973356⟩⟩,
        ⟨⟨false,47503808073⟩,⟨false,47596045985⟩⟩, ⟨⟨true,4695564534⟩,⟨true,4683018322⟩⟩,
        ⟨⟨false,477264044⟩,⟨false,478909987⟩⟩, ⟨⟨true,49919614⟩,⟨true,49707777⟩⟩,
        ⟨⟨false,5262135⟩,⟨false,5289217⟩⟩, ⟨⟨true,567585⟩,⟨true,563983⟩⟩,
        ⟨⟨false,60983⟩,⟨false,61629⟩⟩, ⟨⟨true,6843⟩,⟨true,6557⟩⟩,
        ⟨⟨false,637⟩,⟨false,888⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6312852737249⟩,⟨false,6315178355577⟩⟩, [
        ⟨⟨false,6289049863851⟩,⟨false,6291386549450⟩⟩,
        ⟨⟨true,498860067575⟩,⟨true,498229438066⟩⟩,
        ⟨⟨false,47429304901⟩,⟨false,47521725760⟩⟩, ⟨⟨true,4663212153⟩,⟨true,4650686921⟩⟩,
        ⟨⟨false,474992237⟩,⟨false,476632515⟩⟩, ⟨⟨true,49619739⟩,⟨true,49408830⟩⟩,
        ⟨⟨false,5232493⟩,⟨false,5259489⟩⟩, ⟨⟨true,564216⟩,⟨true,560593⟩⟩,
        ⟨⟨false,60604⟩,⟨false,61293⟩⟩, ⟨⟨true,6815⟩,⟨true,6484⟩⟩,
        ⟨⟨false,617⟩,⟨false,914⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6312852737249⟩,⟨false,6315178355577⟩⟩,
        ⟨⟨true,501195196145⟩,⟨true,500563658787⟩⟩,
        ⟨⟨false,47667722905⟩,⟨false,47760433800⟩⟩, ⟨⟨true,4688065242⟩,⟨true,4675488943⟩⟩,
        ⟨⟨false,477619018⟩,⟨false,479266978⟩⟩, ⟨⟨true,49902319⟩,⟨true,49690323⟩⟩,
        ⟨⟨false,5262978⟩,⟨false,5290114⟩⟩, ⟨⟨true,567565⟩,⟨true,563913⟩⟩,
        ⟨⟨false,60967⟩,⟨false,61661⟩⟩, ⟨⟨true,6859⟩,⟨true,6525⟩⟩,
        ⟨⟨false,621⟩,⟨false,920⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6351818982071⟩,⟨false,6354161438945⟩⟩, [
        ⟨⟨false,6327911544825⟩,⟨false,6330265216907⟩⟩,
        ⟨⟨true,496033486343⟩,⟨true,495399977335⟩⟩,
        ⟨⟨false,47637793177⟩,⟨false,47730604102⟩⟩, ⟨⟨true,4647616068⟩,⟨true,4635049939⟩⟩,
        ⟨⟨false,476175016⟩,⟨false,477819237⟩⟩, ⟨⟨true,49528877⟩,⟨true,49317550⟩⟩,
        ⟨⟨false,5239541⟩,⟨false,5266620⟩⟩, ⟨⟨true,563681⟩,⟨true,560009⟩⟩,
        ⟨⟨false,60623⟩,⟨false,61361⟩⟩, ⟨⟨true,6831⟩,⟨true,6452⟩⟩,
        ⟨⟨false,601⟩,⟨false,946⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6351818982071⟩,⟨false,6354161438945⟩⟩,
        ⟨⟨true,498360793128⟩,⟨true,497726380527⟩⟩,
        ⟨⟨false,47876804385⟩,⟨false,47969905460⟩⟩, ⟨⟨true,4672423567⟩,⟨true,4659806341⟩⟩,
        ⟨⟨false,478805347⟩,⟨false,480457251⟩⟩, ⟨⟨true,49811175⟩,⟨true,49598763⟩⟩,
        ⟨⟨false,5270048⟩,⟨false,5297265⟩⟩, ⟨⟨true,567029⟩,⟨true,563326⟩⟩,
        ⟨⟨false,60987⟩,⟨false,61729⟩⟩, ⟨⟨true,6875⟩,⟨true,6493⟩⟩,
        ⟨⟨false,605⟩,⟨false,952⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6368502252004⟩,⟨false,6370853716691⟩⟩, [
        ⟨⟨false,6344505062538⟩,⟨false,6346867815064⟩⟩,
        ⟨⟨true,494317035591⟩,⟨true,493681939788⟩⟩,
        ⟨⟨false,47816598972⟩,⟨false,47909667712⟩⟩, ⟨⟨true,4628856796⟩,⟨true,4616252474⟩⟩,
        ⟨⟨false,478157212⟩,⟨false,479806565⟩⟩, ⟨⟨true,49317960⟩,⟨true,49105957⟩⟩,
        ⟨⟨false,5262117⟩,⟨false,5289325⟩⟩, ⟨⟨true,561266⟩,⟨true,557539⟩⟩,
        ⟨⟨false,60863⟩,⟨false,61652⟩⟩, ⟨⟨true,6827⟩,⟨true,6400⟩⟩,
        ⟨⟨false,585⟩,⟨false,978⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6368502252004⟩,⟨false,6370853716691⟩⟩,
        ⟨⟨true,496634925209⟩,⟨true,495998928873⟩⟩,
        ⟨⟨false,48056605210⟩,⟨false,48149964475⟩⟩, ⟨⟨true,4653558404⟩,⟨true,4640902900⟩⟩,
        ⟨⟨false,480798889⟩,⟨false,482455939⟩⟩, ⟨⟨true,49599035⟩,⟨true,49385944⟩⟩,
        ⟨⟨false,5292760⟩,⟨false,5320102⟩⟩, ⟨⟨true,564601⟩,⟨true,560838⟩⟩,
        ⟨⟨false,61232⟩,⟨false,62024⟩⟩, ⟨⟨true,6871⟩,⟨true,6441⟩⟩,
        ⟨⟨false,589⟩,⟨false,984⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,243161225374⟩,⟨false,253733452564⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,243161225374⟩,⟨false,253733452564⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z63B1
