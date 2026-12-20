import Discharge.CalEarly.P2Z94D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z94B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z94D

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

private def midA : Iv := ⟨⟨false,14927850453825⟩,⟨false,14929930641663⟩⟩
private def halfA : Iv := ⟨⟨false,3802127387631⟩,⟨false,3802175574138⟩⟩
private def midB : Iv := ⟨⟨false,22747001521480⟩,⟨false,22749198208528⟩⟩
private def halfB : Iv := ⟨⟨false,4017023680019⟩,⟨false,4017091992733⟩⟩
private def midDiff : Iv := ⟨⟨true,7819267566867⟩,⟨true,7819151067652⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894609255053⟩,⟨true,3894544340529⟩⟩,
    ⟨⟨false,129453325289⟩,⟨false,129453760798⟩⟩, ⟨⟨false,829822523⟩,⟨false,829920677⟩⟩,
    ⟨⟨true,15602210⟩,⟨true,15601175⟩⟩, ⟨⟨true,780799⟩,⟨true,780730⟩⟩,
    ⟨⟨false,14797⟩,⟨false,14802⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894546676946⟩,⟨false,3894606951023⟩⟩,
    ⟨⟨false,132076249179⟩,⟨false,132077251322⟩⟩, ⟨⟨false,1182516158⟩,⟨false,1182614100⟩⟩,
    ⟨⟨true,13610533⟩,⟨true,13610387⟩⟩, ⟨⟨true,1050496⟩,⟨true,1050396⟩⟩,
    ⟨⟨false,10870⟩,⟨false,10875⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1188780517798⟩,⟨false,1189120696612⟩⟩, [
        ⟨⟨false,1182393464599⟩,⟨false,1182737964035⟩⟩,
        ⟨⟨true,122385549426⟩,⟨true,122271339666⟩⟩,
        ⟨⟨false,12724271771⟩,⟨false,12744896237⟩⟩, ⟨⟨true,1335449114⟩,⟨true,1332315792⟩⟩,
        ⟨⟨false,140330405⟩,⟨false,140769229⟩⟩, ⟨⟨true,14923456⟩,⟨true,14864761⟩⟩,
        ⟨⟨false,1583084⟩,⟨false,1590734⟩⟩, ⟨⟨true,170448⟩,⟨true,169448⟩⟩,
        ⟨⟨false,18211⟩,⟨false,18367⟩⟩, ⟨⟨true,2005⟩,⟨true,1947⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1188780517798⟩,⟨false,1189120696612⟩⟩,
        ⟨⟨true,123054375560⟩,⟨true,122940125971⟩⟩,
        ⟨⟨false,12794715878⟩,⟨false,12815399328⟩⟩, ⟨⟨true,1342923626⟩,⟨true,1339777943⟩⟩,
        ⟨⟨false,141125148⟩,⟨false,141565976⟩⟩, ⟨⟨true,15008827⟩,⟨true,14949836⟩⟩,
        ⟨⟨false,1592233⟩,⟨false,1599926⟩⟩, ⟨⟨true,171444⟩,⟨true,170437⟩⟩,
        ⟨⟨false,18319⟩,⟨false,18474⟩⟩, ⟨⟨true,2020⟩,⟨true,1958⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2002663176368⟩,⟨false,2003184384792⟩⟩, [
        ⟨⟨false,1993980863144⟩,⟨false,1994508822801⟩⟩,
        ⟨⟨true,183025730274⟩,⟨true,182843476322⟩⟩,
        ⟨⟨false,17300777191⟩,⟨false,17331011827⟩⟩, ⟨⟨true,1686373473⟩,⟨true,1682136634⟩⟩,
        ⟨⟨false,167363001⟩,⟨false,167917740⟩⟩, ⟨⟨true,17045212⟩,⟨true,16974884⟩⟩,
        ⟨⟨false,1749314⟩,⟨false,1758124⟩⟩, ⟨⟨true,183781⟩,⟨true,182638⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19459⟩⟩, ⟨⟨true,2114⟩,⟨true,2007⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2002663176368⟩,⟨false,2003184384792⟩⟩,
        ⟨⟨true,183870008513⟩,⟨true,183687712398⟩⟩,
        ⟨⟨false,17384779592⟩,⟨false,17415088885⟩⟩, ⟨⟨true,1694908867⟩,⟨true,1690657158⟩⟩,
        ⟨⟨false,168241127⟩,⟨false,168798178⟩⟩, ⟨⟨true,17137243⟩,⟨true,17066586⟩⟩,
        ⟨⟨false,1758991⟩,⟨false,1767851⟩⟩, ⟨⟨true,184819⟩,⟨true,183672⟩⟩,
        ⟨⟨false,19357⟩,⟨false,19568⟩⟩, ⟨⟨true,2129⟩,⟨true,2018⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2543505248413⟩,⟨false,2544112606232⟩⟩, [
        ⟨⟨false,2534239189403⟩,⟨false,2534854331078⟩⟩,
        ⟨⟨true,207733386877⟩,⟨true,207510652979⟩⟩,
        ⟨⟨false,18464613230⟩,⟨false,18498681442⟩⟩, ⟨⟨true,1743184801⟩,⟨true,1738659182⟩⟩,
        ⟨⟨false,170176934⟩,⟨false,170751647⟩⟩, ⟨⟨true,17189594⟩,⟨true,17117908⟩⟩,
        ⟨⟨false,1756696⟩,⟨false,1765625⟩⟩, ⟨⟨true,184198⟩,⟨true,183004⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19507⟩⟩, ⟨⟨true,2146⟩,⟨true,1991⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2543505248413⟩,⟨false,2544112606232⟩⟩,
        ⟨⟨true,208606018393⟩,⟨true,208383238561⟩⟩,
        ⟨⟨false,18550026994⟩,⟨false,18584172911⟩⟩, ⟨⟨true,1751792253⟩,⟨true,1747251446⟩⟩,
        ⟨⟨false,171058771⟩,⟨false,171635819⟩⟩, ⟨⟨true,17281821⟩,⟨true,17209805⟩⟩,
        ⟨⟨false,1766384⟩,⟨false,1775362⟩⟩, ⟨⟨true,185237⟩,⟨true,184038⟩⟩,
        ⟨⟨false,19357⟩,⟨false,19616⟩⟩, ⟨⟨true,2161⟩,⟨true,2002⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2892346357715⟩,⟨false,2892987461970⟩⟩, [
        ⟨⟨false,2883020269640⟩,⟨false,2883669351279⟩⟩,
        ⟨⟨true,213507761546⟩,⟨true,213260703702⟩⟩,
        ⟨⟨false,18583960936⟩,⟨false,18619029334⟩⟩, ⟨⟨true,1745963836⟩,⟨true,1741402792⟩⟩,
        ⟨⟨false,170243651⟩,⟨false,170819615⟩⟩, ⟨⟨true,17191339⟩,⟨true,17119571⟩⟩,
        ⟨⟨false,1756719⟩,⟨false,1765697⟩⟩, ⟨⟨true,184230⟩,⟨true,182988⟩⟩,
        ⟨⟨false,19231⟩,⟨false,19539⟩⟩, ⟨⟨true,2178⟩,⟨true,1975⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2892346357715⟩,⟨false,2892987461970⟩⟩,
        ⟨⟨true,214381775299⟩,⟨true,214134668780⟩⟩,
        ⟨⟨false,18669408251⟩,⟨false,18704554602⟩⟩, ⟨⟨true,1754572146⟩,⟨true,1749995904⟩⟩,
        ⟨⟨false,171125512⟩,⟨false,171703809⟩⟩, ⟨⟨true,17283567⟩,⟨true,17211470⟩⟩,
        ⟨⟨false,1766407⟩,⟨false,1775434⟩⟩, ⟨⟨true,185269⟩,⟨true,184022⟩⟩,
        ⟨⟨false,19341⟩,⟨false,19648⟩⟩, ⟨⟨true,2193⟩,⟨true,1986⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3110729462772⟩,⟨false,3111392533661⟩⟩, [
        ⟨⟨false,3101377491530⟩,⟨false,3102048670666⟩⟩,
        ⟨⟨true,210710786100⟩,⟨true,210448793883⟩⟩,
        ⟨⟨false,18635381796⟩,⟨false,18670867188⟩⟩, ⟨⟨true,1744883859⟩,⟨true,1740309530⟩⟩,
        ⟨⟨false,170268014⟩,⟨false,170844439⟩⟩, ⟨⟨true,17190782⟩,⟨true,17118957⟩⟩,
        ⟨⟨false,1756714⟩,⟨false,1765740⟩⟩, ⟨⟨true,184246⟩,⟨true,182956⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19571⟩⟩, ⟨⟨true,2194⟩,⟨true,1943⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3110729462772⟩,⟨false,3111392533661⟩⟩,
        ⟨⟨true,211584254785⟩,⟨true,211322217272⟩⟩,
        ⟨⟨false,18720841379⟩,⟨false,18756404787⟩⟩, ⟨⟨true,1753491877⟩,⟨true,1748902348⟩⟩,
        ⟨⟨false,171149883⟩,⟨false,171728642⟩⟩, ⟨⟨true,17283009⟩,⟨true,17210856⟩⟩,
        ⟨⟨false,1766402⟩,⟨false,1775477⟩⟩, ⟨⟨true,185285⟩,⟨true,183990⟩⟩,
        ⟨⟨false,19325⟩,⟨false,19680⟩⟩, ⟨⟨true,2209⟩,⟨true,1954⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3243420637120⟩,⟨false,3244107915774⟩⟩, [
        ⟨⟨false,3233944516869⟩,⟨false,3234640234156⟩⟩,
        ⟨⟨true,205095241804⟩,⟨true,204823843861⟩⟩,
        ⟨⟨false,18882855481⟩,⟨false,18919061119⟩⟩, ⟨⟨true,1733575337⟩,⟨true,1728951483⟩⟩,
        ⟨⟨false,170801599⟩,⟨false,171381349⟩⟩, ⟨⟨true,17164917⟩,⟨true,17092845⟩⟩,
        ⟨⟨false,1757978⟩,⟨false,1767061⟩⟩, ⟨⟨true,184204⟩,⟨true,182866⟩⟩,
        ⟨⟨false,19199⟩,⟨false,19603⟩⟩, ⟨⟨true,2210⟩,⟨true,1911⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3243420637120⟩,⟨false,3244107915774⟩⟩,
        ⟨⟨true,205963036318⟩,⟨true,205691601656⟩⟩,
        ⟨⟨false,18968582921⟩,⟨false,19004866426⟩⟩, ⟨⟨true,1742170373⟩,⟨true,1737531277⟩⟩,
        ⟨⟨false,171684115⟩,⟨false,172266199⟩⟩, ⟨⟨true,17257107⟩,⟨true,17184712⟩⟩,
        ⟨⟨false,1767668⟩,⟨false,1776800⟩⟩, ⟨⟨true,185243⟩,⟨true,183900⟩⟩,
        ⟨⟨false,19309⟩,⟨false,19712⟩⟩, ⟨⟨true,2225⟩,⟨true,1922⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3321675845927⟩,⟨false,3322383913523⟩⟩, [
        ⟨⟨false,3311993421184⟩,⟨false,3312710245009⟩⟩,
        ⟨⟨true,199468561772⟩,⟨true,199191130331⟩⟩,
        ⟨⟨false,19294178657⟩,⟨false,19331173118⟩⟩, ⟨⟨true,1703090994⟩,⟨true,1698386023⟩⟩,
        ⟨⟨false,173090707⟩,⟨false,173678670⟩⟩, ⟨⟨true,16990878⟩,⟨true,16917971⟩⟩,
        ⟨⟨false,1771351⟩,⟨false,1780548⟩⟩, ⟨⟨true,183186⟩,⟨true,181795⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19710⟩⟩, ⟨⟨true,2225⟩,⟨true,1878⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3321675845927⟩,⟨false,3322383913523⟩⟩,
        ⟨⟨true,200321067320⟩,⟨true,200043608558⟩⟩,
        ⟨⟨false,19381054379⟩,⟨false,19418126710⟩⟩, ⟨⟨true,1711598707⟩,⟨true,1706878420⟩⟩,
        ⟨⟨false,173979941⟩,⟨false,174570251⟩⟩, ⟨⟨true,17082547⟩,⟨true,17009311⟩⟩,
        ⟨⟨false,1781082⟩,⟨false,1790329⟩⟩, ⟨⟨true,184222⟩,⟨true,182824⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19819⟩⟩, ⟨⟨true,2240⟩,⟨true,1889⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3366471165251⟩,⟨false,3367194922255⟩⟩, [
        ⟨⟨false,3356554398298⟩,⟨false,3357287138860⟩⟩,
        ⟨⟨true,194923435330⟩,⟨true,194642095381⟩⟩,
        ⟨⟨false,19761025486⟩,⟨false,19798717572⟩⟩, ⟨⟨true,1654799792⟩,⟨true,1649994743⟩⟩,
        ⟨⟨false,178120890⟩,⟨false,178722012⟩⟩, ⟨⟨true,16463384⟩,⟨true,16388724⟩⟩,
        ⟨⟨false,1827019⟩,⟨false,1836467⟩⟩, ⟨⟨true,177293⟩,⟨true,175828⟩⟩,
        ⟨⟨false,19868⟩,⟨false,20370⟩⟩, ⟨⟨true,2180⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3366471165251⟩,⟨false,3367194922255⟩⟩,
        ⟨⟨true,195751700571⟩,⟨true,195470340353⟩⟩,
        ⟨⟨false,19850426257⟩,⟨false,19888196848⟩⟩, ⟨⟨true,1663042668⟩,⟨true,1658222120⟩⟩,
        ⟨⟨false,179038085⟩,⟨false,179641586⟩⟩, ⟨⟨true,16552087⟩,⟨true,16477086⟩⟩,
        ⟨⟨false,1837068⟩,⟨false,1846568⟩⟩, ⟨⟨true,178294⟩,⟨true,176826⟩⟩,
        ⟨⟨false,19980⟩,⟨false,20482⟩⟩, ⟨⟨true,2194⟩,⟨true,1794⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3206054568673⟩,⟨false,3207432689662⟩⟩, [
        ⟨⟨false,3187950834424⟩,⟨false,3189335254388⟩⟩,
        ⟨⟨true,338413535910⟩,⟨true,338049205698⟩⟩,
        ⟨⟨false,36064552964⟩,⟨false,36128227108⟩⟩, ⟨⟨true,3879749017⟩,⟨true,3870082000⟩⟩,
        ⟨⟨false,417630986⟩,⟨false,418998727⟩⟩, ⟨⟨true,45494452⟩,⟨true,45308782⟩⟩,
        ⟨⟨false,4940441⟩,⟨false,4965006⟩⟩, ⟨⟨true,544479⟩,⟨true,541262⟩⟩,
        ⟨⟨false,59551⟩,⟨false,59992⟩⟩, ⟨⟨true,6653⟩,⟨true,6566⟩⟩,
        ⟨⟨false,707⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3206054568673⟩,⟨false,3207432689662⟩⟩,
        ⟨⟨true,340357052637⟩,⟨true,339991975847⟩⟩,
        ⟨⟨false,36274209108⟩,⟨false,36338126206⟩⟩, ⟨⟨true,3902540273⟩,⟨true,3892828311⟩⟩,
        ⟨⟨false,420111317⟩,⟨false,421486092⟩⟩, ⟨⟨true,45767226⟩,⟨true,45580534⟩⟩,
        ⟨⟨false,4970347⟩,⟨false,4995058⟩⟩, ⟨⟨true,547802⟩,⟨true,544564⟩⟩,
        ⟨⟨false,59917⟩,⟨false,60363⟩⟩, ⟨⟨true,6694⟩,⟨true,6607⟩⟩,
        ⟨⟨false,712⟩,⟨false,767⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4873190332901⟩,⟨false,4875166515022⟩⟩, [
        ⟨⟨false,4850096255372⟩,⟨false,4852082022017⟩⟩,
        ⟨⟨true,466431096622⟩,⟨true,465906210884⟩⟩,
        ⟨⟨false,46015251584⟩,⟨false,46101109691⟩⟩, ⟨⟨true,4665304719⟩,⟨true,4653067901⟩⟩,
        ⟨⟨false,479873790⟩,⟨false,481516289⟩⟩, ⟨⟨true,50517223⟩,⟨true,50303417⟩⟩,
        ⟨⟨false,5344669⟩,⟨false,5372065⟩⟩, ⟨⟨true,577741⟩,⟨true,574220⟩⟩,
        ⟨⟨false,62239⟩,⟨false,62746⟩⟩, ⟨⟨true,6906⟩,⟨true,6767⟩⟩,
        ⟨⟨false,704⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4873190332901⟩,⟨false,4875166515022⟩⟩,
        ⟨⟨true,468767453915⟩,⟨true,468241664308⟩⟩,
        ⟨⟨false,46256124637⟩,⟨false,46342273518⟩⟩, ⟨⟨true,4690607895⟩,⟨true,4678319272⟩⟩,
        ⟨⟨false,482556876⟩,⟨false,484207223⟩⟩, ⟨⟨true,50806624⟩,⟨true,50591710⟩⟩,
        ⟨⟨false,5375935⟩,⟨false,5403482⟩⟩, ⟨⟨true,581180⟩,⟨true,577633⟩⟩,
        ⟨⟨false,62615⟩,⟨false,63127⟩⟩, ⟨⟨true,6947⟩,⟨true,6809⟩⟩,
        ⟨⟨false,709⟩,⟨false,812⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5711718501448⟩,⟨false,5713936484848⟩⟩, [
        ⟨⟨false,5687645965361⟩,⟨false,5689874708723⟩⟩,
        ⟨⟨true,506307999332⟩,⟨true,505713450365⟩⟩,
        ⟨⟨false,47966421188⟩,⟨false,48058883676⟩⟩, ⟨⟨true,4764052527⟩,⟨true,4751306202⟩⟩,
        ⟨⟨false,484934072⟩,⟨false,486612815⟩⟩, ⟨⟨true,50785392⟩,⟨true,50569089⟩⟩,
        ⟨⟨false,5358825⟩,⟨false,5386419⟩⟩, ⟨⟨true,578540⟩,⟨true,574965⟩⟩,
        ⟨⟨false,62259⟩,⟨false,62814⟩⟩, ⟨⟨true,6938⟩,⟨true,6751⟩⟩,
        ⟨⟨false,688⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5711718501448⟩,⟨false,5713936484848⟩⟩,
        ⟨⟨true,508693652464⟩,⟨true,508098167632⟩⟩,
        ⟨⟨false,48209831875⟩,⟨false,48302591824⟩⟩, ⟨⟨true,4789489577⟩,⟨true,4776690811⟩⟩,
        ⟨⟨false,487624265⟩,⟨false,489310906⟩⟩, ⟨⟨true,51075184⟩,⟨true,50857763⟩⟩,
        ⟨⟨false,5390115⟩,⟨false,5417855⟩⟩, ⟨⟨true,581980⟩,⟨true,578378⟩⟩,
        ⟨⟨false,62635⟩,⟨false,63195⟩⟩, ⟨⟨true,6979⟩,⟨true,6793⟩⟩,
        ⟨⟨false,693⟩,⟨false,844⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6119672209854⟩,⟨false,6121979426522⟩⟩, [
        ⟨⟨false,6095519556846⟩,⟨false,6097837707478⟩⟩,
        ⟨⟨true,513622287257⟩,⟨true,512997590204⟩⟩,
        ⟨⟨false,48125801553⟩,⟨false,48219574244⟩⟩, ⟨⟨true,4767928724⟩,⟨true,4755133628⟩⟩,
        ⟨⟨false,485030887⟩,⟨false,486711409⟩⟩, ⟨⟨true,50788005⟩,⟨true,50571605⟩⟩,
        ⟨⟨false,5358872⟩,⟨false,5386516⟩⟩, ⟨⟨true,578572⟩,⟨true,574949⟩⟩,
        ⟨⟨false,62243⟩,⟨false,62846⟩⟩, ⟨⟨true,6970⟩,⟨true,6735⟩⟩,
        ⟨⟨false,672⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6119672209854⟩,⟨false,6121979426522⟩⟩,
        ⟨⟨true,516009869286⟩,⟨true,515384231000⟩⟩,
        ⟨⟨false,48369260905⟩,⟨false,48463331448⟩⟩, ⟨⟨true,4793367063⟩,⟨true,4780519508⟩⟩,
        ⟨⟨false,487721115⟩,⟨false,489409536⟩⟩, ⟨⟨true,51077797⟩,⟨true,50860279⟩⟩,
        ⟨⟨false,5390162⟩,⟨false,5417952⟩⟩, ⟨⟨true,582012⟩,⟨true,578362⟩⟩,
        ⟨⟨false,62619⟩,⟨false,63227⟩⟩, ⟨⟨true,7011⟩,⟨true,6777⟩⟩,
        ⟨⟨false,677⟩,⟨false,876⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6311642593022⟩,⟨false,6313993013919⟩⟩, [
        ⟨⟨false,6287468924609⟩,⟨false,6289830385897⟩⟩,
        ⟨⟨true,511316406737⟩,⟨true,510678440422⟩⟩,
        ⟨⟨false,48167558742⟩,⟨false,48261655972⟩⟩, ⟨⟨true,4767057351⟩,⟨true,4754252146⟩⟩,
        ⟨⟨false,485050517⟩,⟨false,486731398⟩⟩, ⟨⟨true,50787559⟩,⟨true,50571107⟩⟩,
        ⟨⟨false,5358863⟩,⟨false,5386556⟩⟩, ⟨⟨true,578589⟩,⟨true,574918⟩⟩,
        ⟨⟨false,62227⟩,⟨false,62878⟩⟩, ⟨⟨true,6987⟩,⟨true,6704⟩⟩,
        ⟨⟨false,656⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6311642593022⟩,⟨false,6313993013919⟩⟩,
        ⟨⟨true,513703549238⟩,⟨true,513064644212⟩⟩,
        ⟨⟨false,48411027995⟩,⟨false,48505423084⟩⟩, ⟨⟨true,4792495456⟩,⟨true,4779637791⟩⟩,
        ⟨⟨false,487740751⟩,⟨false,489429531⟩⟩, ⟨⟨true,51077351⟩,⟨true,50859781⟩⟩,
        ⟨⟨false,5390153⟩,⟨false,5417992⟩⟩, ⟨⟨true,582029⟩,⟨true,578331⟩⟩,
        ⟨⟨false,62603⟩,⟨false,63259⟩⟩, ⟨⟨true,7028⟩,⟨true,6746⟩⟩,
        ⟨⟨false,661⟩,⟨false,908⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6399016708284⟩,⟨false,6401395916906⟩⟩, [
        ⟨⟨false,6374761710434⟩,⟨false,6377152172266⟩⟩,
        ⟨⟨true,507630469817⟩,⟨true,506986477925⟩⟩,
        ⟨⟨false,48329681259⟩,⟨false,48424249839⟩⟩, ⟨⟨true,4759647914⟩,⟨true,4746812791⟩⟩,
        ⟨⟨false,485400905⟩,⟨false,487083790⟩⟩, ⟨⟨true,50770500⟩,⟨true,50553893⟩⟩,
        ⟨⟨false,5359690⟩,⟨false,5387441⟩⟩, ⟨⟨true,578570⟩,⟨true,574850⟩⟩,
        ⟨⟨false,62211⟩,⟨false,62910⟩⟩, ⟨⟨true,7003⟩,⟨true,6672⟩⟩,
        ⟨⟨false,640⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6399016708284⟩,⟨false,6401395916906⟩⟩,
        ⟨⟨true,510013895740⟩,⟨true,509368969623⟩⟩,
        ⟨⟨false,48573326361⟩,⟨false,48668192707⟩⟩, ⟨⟨true,4785077453⟩,⟨true,4772189858⟩⟩,
        ⟨⟨false,488091567⟩,⟨false,489782353⟩⟩, ⟨⟨true,51060274⟩,⟨true,50842544⟩⟩,
        ⟨⟨false,5390982⟩,⟨false,5418878⟩⟩, ⟨⟨true,582010⟩,⟨true,578263⟩⟩,
        ⟨⟨false,62587⟩,⟨false,63291⟩⟩, ⟨⟨true,7044⟩,⟨true,6714⟩⟩,
        ⟨⟨false,645⟩,⟨false,940⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6437482736488⟩,⟨false,6439878709248⟩⟩, [
        ⟨⟨false,6413124615194⟩,⟨false,6415531987857⟩⟩,
        ⟨⟨true,504841536883⟩,⟨true,504194690106⟩⟩,
        ⟨⟨false,48535296035⟩,⟨false,48630251225⟩⟩, ⟨⟨true,4744273619⟩,⟨true,4731397956⟩⟩,
        ⟨⟨false,486566380⟩,⟨false,488253169⟩⟩, ⟨⟨true,50681002⟩,⟨true,50463983⟩⟩,
        ⟨⟨false,5366628⟩,⟨false,5394460⟩⟩, ⟨⟨true,578046⟩,⟨true,574274⟩⟩,
        ⟨⟨false,62230⟩,⟨false,62977⟩⟩, ⟨⟨true,7019⟩,⟨true,6640⟩⟩,
        ⟨⟨false,624⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6437482736488⟩,⟨false,6439878709248⟩⟩,
        ⟨⟨true,507217252198⟩,⟨true,506569475412⟩⟩,
        ⟨⟨false,48779525664⟩,⟨false,48874778738⟩⟩, ⟨⟨true,4769658254⟩,⟨true,4756730085⟩⟩,
        ⟨⟨false,489260537⟩,⟨false,490955228⟩⟩, ⟨⟨true,50970500⟩,⟨true,50752357⟩⟩,
        ⟨⟨false,5397942⟩,⟨false,5425918⟩⟩, ⟨⟨true,581484⟩,⟨true,577684⟩⟩,
        ⟨⟨false,62606⟩,⟨false,63358⟩⟩, ⟨⟨true,7060⟩,⟨true,6682⟩⟩,
        ⟨⟨false,629⟩,⟨false,972⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6453862883305⟩,⟨false,6456267768185⟩⟩, [
        ⟨⟨false,6429416670356⟩,⟨false,6431833026745⟩⟩,
        ⟨⟨true,503156566906⟩,⟨true,502508152635⟩⟩,
        ⟨⟨false,48710792946⟩,⟨false,48806002212⟩⟩, ⟨⟨true,4725864459⟩,⟨true,4712951141⟩⟩,
        ⟨⟨false,488511287⟩,⟨false,490203138⟩⟩, ⟨⟨true,50474082⟩,⟨true,50256396⟩⟩,
        ⟨⟨false,5388776⟩,⟨false,5416732⟩⟩, ⟨⟨true,575678⟩,⟨true,571852⟩⟩,
        ⟨⟨false,62466⟩,⟨false,63261⟩⟩, ⟨⟨true,7015⟩,⟨true,6588⟩⟩,
        ⟨⟨false,608⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6453862883305⟩,⟨false,6456267768185⟩⟩,
        ⟨⟨true,505523040761⟩,⟨true,504873699512⟩⟩,
        ⟨⟨false,48955998884⟩,⟨false,49051506416⟩⟩, ⟨⟨true,4751145214⟩,⟨true,4738179298⟩⟩,
        ⟨⟨false,491216572⟩,⟨false,492916342⟩⟩, ⟨⟨true,50762382⟩,⟨true,50543567⟩⟩,
        ⟨⟨false,5420219⟩,⟨false,5448318⟩⟩, ⟨⟨true,579103⟩,⟨true,575247⟩⟩,
        ⟨⟨false,62842⟩,⟨false,63643⟩⟩, ⟨⟨true,7056⟩,⟨true,6630⟩⟩,
        ⟨⟨false,613⟩,⟨false,1004⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,888067083973⟩,⟨false,898639311163⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,888067083973⟩,⟨false,898639311163⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z94B0
