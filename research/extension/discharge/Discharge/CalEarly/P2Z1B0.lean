import Discharge.CalEarly.P2Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z1B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z1D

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

private def midA : Iv := ⟨⟨false,14541382985250⟩,⟨false,14543463613508⟩⟩
private def halfA : Iv := ⟨⟨false,3793271125244⟩,⟨false,3793319416743⟩⟩
private def midB : Iv := ⟨⟨false,22339055269967⟩,⟨false,22341252585317⟩⟩
private def halfB : Iv := ⟨⟨false,4004401159467⟩,⟨false,4004469555071⟩⟩
private def midDiff : Iv := ⟨⟨true,7797788971811⟩,⟨true,7797672284714⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3883483044182⟩,⟨true,3883423705546⟩⟩,
    ⟨⟨false,129374767329⟩,⟨false,129375205256⟩⟩, ⟨⟨false,811603652⟩,⟨false,811701853⟩⟩,
    ⟨⟨true,15790663⟩,⟨true,15789622⟩⟩, ⟨⟨true,769003⟩,⟨true,768933⟩⟩,
    ⟨⟨false,15112⟩,⟨false,15119⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3883419912519⟩,⟨false,3883486869778⟩⟩,
    ⟨⟨false,131892524126⟩,⟨false,131893528909⟩⟩, ⟨⟨false,1164341851⟩,⟨false,1164439837⟩⟩,
    ⟨⟨true,13633314⟩,⟨true,13633164⟩⟩, ⟨⟨true,1033208⟩,⟨true,1033108⟩⟩,
    ⟨⟨false,11016⟩,⟨false,11021⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1135576142841⟩,⟨false,1135896507832⟩⟩, [
        ⟨⟨false,1129484960913⟩,⟨false,1129808909935⟩⟩,
        ⟨⟨true,116811427422⟩,⟨true,116708892214⟩⟩,
        ⟨⟨false,12136066156⟩,⟨false,12154451882⟩⟩, ⟨⟨true,1272553811⟩,⟨true,1269765411⟩⟩,
        ⟨⟨false,133642806⟩,⟨false,134033293⟩⟩, ⟨⟨true,14198331⟩,⟨true,14146072⟩⟩,
        ⟨⟨false,1505474⟩,⟨false,1512291⟩⟩, ⟨⟨true,161928⟩,⟨true,161026⟩⟩,
        ⟨⟨false,17295⟩,⟨false,17436⟩⟩, ⟨⟨true,1905⟩,⟨true,1846⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1135576142841⟩,⟨false,1135896507832⟩⟩,
        ⟨⟨true,117448812775⟩,⟨true,117346215741⟩⟩,
        ⟨⟨false,12203146445⟩,⟨false,12221587492⟩⟩, ⟨⟨true,1279665789⟩,⟨true,1276866064⟩⟩,
        ⟨⟨false,134398507⟩,⟨false,134790819⟩⟩, ⟨⟨true,14279437⟩,⟨true,14226908⟩⟩,
        ⟨⟨false,1514162⟩,⟨false,1521016⟩⟩, ⟨⟨true,162871⟩,⟨true,161966⟩⟩,
        ⟨⟨false,17395⟩,⟨false,17538⟩⟩, ⟨⟨true,1915⟩,⟨true,1858⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,47⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1923022512391⟩,⟨false,1923514837410⟩⟩, [
        ⟨⟨false,1914715363776⟩,⟨false,1915213347727⟩⟩,
        ⟨⟨true,175418327066⟩,⟨true,175254410136⟩⟩,
        ⟨⟨false,16555070346⟩,⟨false,16582099914⟩⟩, ⟨⟨true,1611003752⟩,⟨true,1607222165⟩⟩,
        ⟨⟨false,159695675⟩,⟨false,160190641⟩⟩, ⟨⟨true,16240652⟩,⟨true,16177889⟩⟩,
        ⟨⟨false,1665394⟩,⟨false,1673266⟩⟩, ⟨⟨true,174739⟩,⟨true,173708⟩⟩,
        ⟨⟨false,18285⟩,⟨false,18483⟩⟩, ⟨⟨true,2011⟩,⟨true,1903⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1923022512391⟩,⟨false,1923514837410⟩⟩,
        ⟨⟨true,176224949486⟩,⟨true,176060959522⟩⟩,
        ⟨⟨false,16635215798⟩,⟨false,16662315595⟩⟩, ⟨⟨true,1619137023⟩,⟨true,1615341781⟩⟩,
        ⟨⟨false,160531587⟩,⟨false,161028659⟩⟩, ⟨⟨true,16328161⟩,⟨true,16265091⟩⟩,
        ⟨⟨false,1674593⟩,⟨false,1682506⟩⟩, ⟨⟨true,175721⟩,⟨true,174690⟩⟩,
        ⟨⟨false,18391⟩,⟨false,18589⟩⟩, ⟨⟨true,2022⟩,⟨true,1915⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,79⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2453093946178⟩,⟨false,2453668550053⟩⟩, [
        ⟨⟨false,2444216421106⟩,⟨false,2444797579840⟩⟩,
        ⟨⟨true,199595696361⟩,⟨true,199395037239⟩⟩,
        ⟨⟨false,17692494712⟩,⟨false,17723012989⟩⟩, ⟨⟨true,1666436421⟩,⟨true,1662391122⟩⟩,
        ⟨⟨false,162438950⟩,⟨false,162952209⟩⟩, ⟨⟨true,16381176⟩,⟨true,16317169⟩⟩,
        ⟨⟨false,1672573⟩,⟨false,1680558⟩⟩, ⟨⟨true,175145⟩,⟨true,174063⟩⟩,
        ⟨⟨false,18283⟩,⟨false,18531⟩⟩, ⟨⟨true,2043⟩,⟨true,1887⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2453093946178⟩,⟨false,2453668550053⟩⟩,
        ⟨⟨true,200429989674⟩,⟨true,200229251459⟩⟩,
        ⟨⟨false,17774015803⟩,⟨false,17804607255⟩⟩, ⟨⟨true,1674639838⟩,⟨true,1670580590⟩⟩,
        ⟨⟨false,163278471⟩,⟨false,163793857⟩⟩, ⟨⟨true,16468878⟩,⟨true,16404560⟩⟩,
        ⟨⟨false,1681781⟩,⟨false,1689810⟩⟩, ⟨⟨true,176127⟩,⟨true,175045⟩⟩,
        ⟨⟨false,18389⟩,⟨false,18637⟩⟩, ⟨⟨true,2054⟩,⟨true,1899⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,111⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2799476865352⟩,⟨false,2800083562602⟩⟩, [
        ⟨⟨false,2790540077362⟩,⟨false,2791153493338⟩⟩,
        ⟨⟨true,205308845605⟩,⟨true,205085907766⟩⟩,
        ⟨⟨false,17810375849⟩,⟨false,17841822713⟩⟩, ⟨⟨true,1669175083⟩,⟨true,1665096707⟩⟩,
        ⟨⟨false,162504651⟩,⟨false,163019082⟩⟩, ⟨⟨true,16382890⟩,⟨true,16318806⟩⟩,
        ⟨⟨false,1672596⟩,⟨false,1680629⟩⟩, ⟨⟨true,175177⟩,⟨true,174047⟩⟩,
        ⟨⟨false,18267⟩,⟨false,18563⟩⟩, ⟨⟨true,2075⟩,⟨true,1871⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2799476865352⟩,⟨false,2800083562602⟩⟩,
        ⟨⟨true,206144501667⟩,⟨true,205921481767⟩⟩,
        ⟨⟨false,17891929963⟩,⟨false,17923450252⟩⟩, ⟨⟨true,1677379344⟩,⟨true,1673287011⟩⟩,
        ⟨⟨false,163344194⟩,⟨false,163860755⟩⟩, ⟨⟨true,16470592⟩,⟨true,16406198⟩⟩,
        ⟨⟨false,1681804⟩,⟨false,1689881⟩⟩, ⟨⟨true,176159⟩,⟨true,175029⟩⟩,
        ⟨⟨false,18373⟩,⟨false,18669⟩⟩, ⟨⟨true,2086⟩,⟨true,1883⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,143⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3019198530620⟩,⟨false,3019826402664⟩⟩, [
        ⟨⟨false,3010235601843⟩,⟨false,3010870309856⟩⟩,
        ⟨⟨true,202485467309⟩,⟨true,202248666737⟩⟩,
        ⟨⟨false,17862337707⟩,⟨false,17894177147⟩⟩, ⟨⟨true,1668083016⟩,⟨true,1663992002⟩⟩,
        ⟨⟨false,162529297⟩,⟨false,163044172⟩⟩, ⟨⟨true,16382325⟩,⟨true,16318187⟩⟩,
        ⟨⟨false,1672591⟩,⟨false,1680672⟩⟩, ⟨⟨true,175193⟩,⟨true,174015⟩⟩,
        ⟨⟨false,18251⟩,⟨false,18595⟩⟩, ⟨⟨true,2091⟩,⟨true,1839⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3019198530620⟩,⟨false,3019826402664⟩⟩,
        ⟨⟨true,203320572466⟩,⟨true,203083693119⟩⟩,
        ⟨⟨false,17943904230⟩,⟨false,17975817146⟩⟩, ⟨⟨true,1676286984⟩,⟨true,1672182009⟩⟩,
        ⟨⟨false,163368846⟩,⟨false,163885854⟩⟩, ⟨⟨true,16470027⟩,⟨true,16405579⟩⟩,
        ⟨⟨false,1681799⟩,⟨false,1689924⟩⟩, ⟨⟨true,176175⟩,⟨true,174997⟩⟩,
        ⟨⟨false,18357⟩,⟨false,18701⟩⟩, ⟨⟨true,2102⟩,⟨true,1851⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,159⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3154493346714⟩,⟨false,3155145250666⟩⟩, [
        ⟨⟨false,3145403747648⟩,⟨false,3146062794542⟩⟩,
        ⟨⟨true,196756925978⟩,⟨true,196511236798⟩⟩,
        ⟨⟨false,18114897165⟩,⟨false,18147411651⟩⟩, ⟨⟨true,1656538447⟩,⟨true,1652400644⟩⟩,
        ⟨⟨false,163074139⟩,⟨false,163592178⟩⟩, ⟨⟨true,16355907⟩,⟨true,16291535⟩⟩,
        ⟨⟨false,1673881⟩,⟨false,1682018⟩⟩, ⟨⟨true,175151⟩,⟨true,173925⟩⟩,
        ⟨⟨false,18235⟩,⟨false,18627⟩⟩, ⟨⟨true,2107⟩,⟨true,1807⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3154493346714⟩,⟨false,3155145250666⟩⟩,
        ⟨⟨true,197586239760⟩,⟨true,197340479974⟩⟩,
        ⟨⟨false,18196737140⟩,⟨false,18229324947⟩⟩, ⟨⟨true,1664729156⟩,⟨true,1660577360⟩⟩,
        ⟨⟨false,163914348⟩,⟨false,164434522⟩⟩, ⟨⟨true,16443575⟩,⟨true,16378894⟩⟩,
        ⟨⟨false,1683091⟩,⟨false,1691272⟩⟩, ⟨⟨true,176133⟩,⟨true,174907⟩⟩,
        ⟨⟨false,18341⟩,⟨false,18733⟩⟩, ⟨⟨true,2118⟩,⟨true,1819⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,175⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3235365272984⟩,⟨false,3236038223401⟩⟩, [
        ⟨⟨false,3226062531300⟩,⟨false,3226742922854⟩⟩,
        ⟨⟨true,190942479549⟩,⟨true,190690966308⟩⟩,
        ⟨⟨false,18539914344⟩,⟨false,18573183165⟩⟩, ⟨⟨true,1625042315⟩,⟨true,1620827290⟩⟩,
        ⟨⟨false,165438914⟩,⟨false,165964815⟩⟩, ⟨⟨true,16176144⟩,⟨true,16110963⟩⟩,
        ⟨⟨false,1687692⟩,⟨false,1695939⟩⟩, ⟨⟨true,174097⟩,⟨true,172820⟩⟩,
        ⟨⟨false,18295⟩,⟨false,18736⟩⟩, ⟨⟨true,2122⟩,⟨true,1774⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3235365272984⟩,⟨false,3236038223401⟩⟩,
        ⟨⟨true,191755999060⟩,⟨true,191504423945⟩⟩,
        ⟨⟨false,18622940408⟩,⟨false,18656282545⟩⟩, ⟨⟨true,1633142839⟩,⟨true,1628913756⟩⟩,
        ⟨⟨false,166286062⟩,⟨false,166814106⟩⟩, ⟨⟨true,16263275⟩,⟨true,16197781⟩⟩,
        ⟨⟨false,1696945⟩,⟨false,1705235⟩⟩, ⟨⟨true,175079⟩,⟨true,173798⟩⟩,
        ⟨⟨false,18401⟩,⟨false,18843⟩⟩, ⟨⟨true,2133⟩,⟨true,1786⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,191⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3282292265977⟩,⟨false,3282981369971⟩⟩, [
        ⟨⟨false,3272744220927⟩,⟨false,3273440980107⟩⟩,
        ⟨⟨true,186182659832⟩,⟨true,185927290022⟩⟩,
        ⟨⟨false,19028646919⟩,⟨false,19062596903⟩⟩, ⟨⟨true,1574504776⟩,⟨true,1570192687⟩⟩,
        ⟨⟨false,170701193⟩,⟨false,171239815⟩⟩, ⟨⟨true,15624520⟩,⟨true,15557634⟩⟩,
        ⟨⟨false,1745888⟩,⟨false,1754378⟩⟩, ⟨⟨true,167938⟩,⟨true,166587⟩⟩,
        ⟨⟨false,18934⟩,⟨false,19425⟩⟩, ⟨⟨true,2075⟩,⟨true,1679⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3282292265977⟩,⟨false,3282981369971⟩⟩,
        ⟨⟨true,186970814125⟩,⟨true,186715388449⟩⟩,
        ⟨⟨false,19114314282⟩,⟨false,19148338227⟩⟩, ⟨⟨true,1582328378⟩,⟨true,1578002047⟩⟩,
        ⟨⟨false,171577564⟩,⟨false,172118368⟩⟩, ⟨⟨true,15708552⟩,⟨true,15641343⟩⟩,
        ⟨⟨false,1755471⟩,⟨false,1764004⟩⟩, ⟨⟨true,168885⟩,⟨true,167532⟩⟩,
        ⟨⟨false,19042⟩,⟨false,19534⟩⟩, ⟨⟨true,2085⟩,⟨true,1690⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,207⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3034177241564⟩,⟨false,3035457332709⟩⟩, [
        ⟨⟨false,3017099067606⟩,⟨false,3018387288602⟩⟩,
        ⟨⟨true,319755472490⟩,⟨true,319395828317⟩⟩,
        ⟨⟨false,34017912637⟩,⟨false,34081484880⟩⟩, ⟨⟨true,3654129315⟩,⟨true,3644451472⟩⟩,
        ⟨⟨false,392642428⟩,⟨false,394011377⟩⟩, ⟨⟨true,42714762⟩,⟨true,42529211⟩⟩,
        ⟨⟨false,4629982⟩,⟨false,4654475⟩⟩, ⟨⟨true,509651⟩,⟨true,506450⟩⟩,
        ⟨⟨false,55633⟩,⟨false,56073⟩⟩, ⟨⟨true,6210⟩,⟨true,6121⟩⟩,
        ⟨⟨false,656⟩,⟨false,710⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3034177241564⟩,⟨false,3035457332709⟩⟩,
        ⟨⟨true,321585740380⟩,⟨true,321225525634⟩⟩,
        ⟨⟨false,34215044857⟩,⟨false,34278842114⟩⟩, ⟨⟨true,3675525414⟩,⟨true,3665804584⟩⟩,
        ⟨⟨false,394967132⟩,⟨false,396342885⟩⟩, ⟨⟨true,42970050⟩,⟨true,42783518⟩⟩,
        ⟨⟨false,4657925⟩,⟨false,4682556⟩⟩, ⟨⟨true,512749⟩,⟨true,509535⟩⟩,
        ⟨⟨false,55974⟩,⟨false,56418⟩⟩, ⟨⟨true,6250⟩,⟨true,6161⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4636114451861⟩,⟨false,4637956447734⟩⟩, [
        ⟨⟨false,4614258769026⟩,⟨false,4616112867394⟩⟩,
        ⟨⟨true,442537426605⟩,⟨true,442015314006⟩⟩,
        ⟨⟨false,43542764406⟩,⟨false,43628945725⟩⟩, ⟨⟨true,4404820139⟩,⟨true,4392524082⟩⟩,
        ⟨⟨false,452000571⟩,⟨false,453648769⟩⟩, ⟨⟨true,47497846⟩,⟨true,47283795⟩⟩,
        ⟨⟨false,5014101⟩,⟨false,5041457⟩⟩, ⟨⟨true,541223⟩,⟨true,537712⟩⟩,
        ⟨⟨false,58180⟩,⟨false,58684⟩⟩, ⟨⟨true,6449⟩,⟨true,6310⟩⟩,
        ⟨⟨false,651⟩,⟨false,755⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4636114451861⟩,⟨false,4637956447734⟩⟩,
        ⟨⟨true,444743038914⟩,⟨true,444220241536⟩⟩,
        ⟨⟨false,43769671224⟩,⟨false,43856122545⟩⟩, ⟨⟨true,4428607915⟩,⟨true,4416262208⟩⟩,
        ⟨⟨false,454517970⟩,⟨false,456173778⟩⟩, ⟨⟨true,47768915⟩,⟨true,47553792⟩⟩,
        ⟨⟨false,5043332⟩,⟨false,5070833⟩⟩, ⟨⟨true,544426⟩,⟨true,540903⟩⟩,
        ⟨⟨false,58528⟩,⟨false,59038⟩⟩, ⟨⟨true,6489⟩,⟨true,6350⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5454366586194⟩,⟨false,5456437997997⟩⟩, [
        ⟨⟨false,5431560451845⟩,⟨false,5433645365404⟩⟩,
        ⟨⟨true,481359043504⟩,⟨true,480764581740⟩⟩,
        ⟨⟨false,45437610894⟩,⟨false,45530650572⟩⟩, ⟨⟨true,4500535734⟩,⟨true,4487712992⟩⟩,
        ⟨⟨false,456893317⟩,⟨false,458578781⟩⟩, ⟨⟨true,47756757⟩,⟨true,47540141⟩⟩,
        ⟨⟨false,5027733⟩,⟨false,5055290⟩⟩, ⟨⟨true,541992⟩,⟨true,538425⟩⟩,
        ⟨⟨false,58199⟩,⟨false,58752⟩⟩, ⟨⟨true,6481⟩,⟨true,6294⟩⟩,
        ⟨⟨false,635⟩,⟨false,787⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5454366586194⟩,⟨false,5456437997997⟩⟩,
        ⟨⟨true,483612426103⟩,⟨true,483017255504⟩⟩,
        ⟨⟨false,45666971906⟩,⟨false,45760287994⟩⟩, ⟨⟨true,4524452727⟩,⟨true,4511579713⟩⟩,
        ⟨⟨false,459417558⟩,⟨false,461110689⟩⟩, ⟨⟨true,48028200⟩,⟨true,47810508⟩⟩,
        ⟨⟨false,5056982⟩,⟨false,5084685⟩⟩, ⟨⟨true,545197⟩,⟨true,541617⟩⟩,
        ⟨⟨false,58547⟩,⟨false,59106⟩⟩, ⟨⟨true,6521⟩,⟨true,6334⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5858724393704⟩,⟨false,5860881008880⟩⟩, [
        ⟨⟨false,5835839408266⟩,⟨false,5838009743192⟩⟩,
        ⟨⟨true,488578588342⟩,⟨true,487951989994⟩⟩,
        ⟨⟨false,45594384024⟩,⟨false,45688798079⟩⟩, ⟨⟨true,4504341286⟩,⟨true,4491467887⟩⟩,
        ⟨⟨false,456988068⟩,⟨false,458675366⟩⟩, ⟨⟨true,47759315⟩,⟨true,47542595⟩⟩,
        ⟨⟨false,5027780⟩,⟨false,5055385⟩⟩, ⟨⟨true,542024⟩,⟨true,538409⟩⟩,
        ⟨⟨false,58183⟩,⟨false,58784⟩⟩, ⟨⟨true,6513⟩,⟨true,6278⟩⟩,
        ⟨⟨false,619⟩,⟨false,819⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5858724393704⟩,⟨false,5860881008880⟩⟩,
        ⟨⟨true,490833863711⟩,⟨true,490206551807⟩⟩,
        ⟨⟨false,45823792685⟩,⟨false,45918483535⟩⟩, ⟨⟨true,4528259538⟩,⟨true,4515335854⟩⟩,
        ⟨⟨false,459512344⟩,⟨false,461207307⟩⟩, ⟨⟨true,48030759⟩,⟨true,47812962⟩⟩,
        ⟨⟨false,5057029⟩,⟨false,5084780⟩⟩, ⟨⟨true,545229⟩,⟨true,541601⟩⟩,
        ⟨⟨false,58531⟩,⟨false,59138⟩⟩, ⟨⟨true,6553⟩,⟨true,6318⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6052039219267⟩,⟨false,6054237753150⟩⟩, [
        ⟨⟨false,6029132989903⟩,⟨false,6031345364806⟩⟩,
        ⟨⟨true,486249982018⟩,⟨true,485608898471⟩⟩,
        ⟨⟨false,45636567684⟩,⟨false,45731337623⟩⟩, ⟨⟨true,4503461148⟩,⟨true,4490576750⟩⟩,
        ⟨⟨false,457007886⟩,⟨false,458695572⟩⟩, ⟨⟨true,47758867⟩,⟨true,47542094⟩⟩,
        ⟨⟨false,5027772⟩,⟨false,5055425⟩⟩, ⟨⟨true,542041⟩,⟨true,538378⟩⟩,
        ⟨⟨false,58167⟩,⟨false,58816⟩⟩, ⟨⟨true,6530⟩,⟨true,6247⟩⟩,
        ⟨⟨false,603⟩,⟨false,851⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6052039219267⟩,⟨false,6054237753150⟩⟩,
        ⟨⟨true,488504813175⟩,⟨true,487863018753⟩⟩,
        ⟨⟨false,45865986355⟩,⟨false,45961033085⟩⟩, ⟨⟨true,4527379165⟩,⟨true,4514444478⟩⟩,
        ⟨⟨false,459532169⟩,⟨false,461227517⟩⟩, ⟨⟨true,48030311⟩,⟨true,47812461⟩⟩,
        ⟨⟨false,5057021⟩,⟨false,5084820⟩⟩, ⟨⟨true,545246⟩,⟨true,541570⟩⟩,
        ⟨⟨false,58515⟩,⟨false,59170⟩⟩, ⟨⟨true,6570⟩,⟨true,6287⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6141448036850⟩,⟨false,6143675213352⟩⟩, [
        ⟨⟨false,6118458608888⟩,⟨false,6120699866511⟩⟩,
        ⟨⟨true,482479190586⟩,⟨true,481831401529⟩⟩,
        ⟨⟨false,45802371638⟩,⟨false,45897668280⟩⟩, ⟨⟨true,4495886506⟩,⟨true,4482968490⟩⟩,
        ⟨⟨false,457365904⟩,⟨false,459055824⟩⟩, ⟨⟨true,47741451⟩,⟨true,47524502⟩⟩,
        ⟨⟨false,5028619⟩,⟨false,5056327⟩⟩, ⟨⟨true,542019⟩,⟨true,538308⟩⟩,
        ⟨⟨false,58151⟩,⟨false,58848⟩⟩, ⟨⟨true,6546⟩,⟨true,6215⟩⟩,
        ⟨⟨false,587⟩,⟨false,883⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6141448036850⟩,⟨false,6143675213352⟩⟩,
        ⟨⟨true,484730221273⟩,⟨true,484081726469⟩⟩,
        ⟨⟨false,46031970031⟩,⟨false,46127543370⟩⟩, ⟨⟨true,4519795774⟩,⟨true,4506827458⟩⟩,
        ⟨⟨false,459890624⟩,⟨false,461588206⟩⟩, ⟨⟨true,48012873⟩,⟨true,47794849⟩⟩,
        ⟨⟨false,5057869⟩,⟨false,5085723⟩⟩, ⟨⟨true,545224⟩,⟨true,541500⟩⟩,
        ⟨⟨false,58499⟩,⟨false,59202⟩⟩, ⟨⟨true,6586⟩,⟨true,6255⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6181454672946⟩,⟨false,6183698883342⟩⟩, [
        ⟨⟨false,6158358150598⟩,⟨false,6160616612225⟩⟩,
        ⟨⟨true,479580941746⟩,⟨true,478929943770⟩⟩,
        ⟨⟨false,46015869178⟩,⟨false,46111602383⟩⟩, ⟨⟨true,4479936197⟩,⟨true,4466972292⟩⟩,
        ⟨⟨false,458573999⟩,⟨false,460268350⟩⟩, ⟨⟨true,47648762⟩,⟨true,47431349⟩⟩,
        ⟨⟨false,5035801⟩,⟨false,5063593⟩⟩, ⟨⟨true,541478⟩,⟨true,537714⟩⟩,
        ⟨⟨false,58171⟩,⟨false,58916⟩⟩, ⟨⟨true,6562⟩,⟨true,6183⟩⟩,
        ⟨⟨false,571⟩,⟨false,915⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6181454672946⟩,⟨false,6183698883342⟩⟩,
        ⟨⟨true,481823971681⟩,⟨true,481172272968⟩⟩,
        ⟨⟨false,46246073571⟩,⟨false,46342083593⟩⟩, ⟨⟨true,4503798947⟩,⟨true,4490784712⟩⟩,
        ⟨⟨false,461102335⟩,⟨false,462804352⟩⟩, ⟨⟨true,47919903⟩,⟨true,47701412⟩⟩,
        ⟨⟨false,5065072⟩,⟨false,5093009⟩⟩, ⟨⟨true,544681⟩,⟨true,540905⟩⟩,
        ⟨⟨false,58519⟩,⟨false,59270⟩⟩, ⟨⟨true,6602⟩,⟨true,6223⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6198773565335⟩,⟨false,6201027008574⟩⟩, [
        ⟨⟨false,6175584094620⟩,⟨false,6177851875933⟩⟩,
        ⟨⟨true,477801331008⟩,⟨true,477148584719⟩⟩,
        ⟨⟨false,46201020496⟩,⟨false,46297043820⟩⟩, ⟨⟨true,4460535525⟩,⟨true,4447528566⟩⟩,
        ⟨⟨false,460621407⟩,⟨false,462321547⟩⟩, ⟨⟨true,47431178⟩,⟨true,47213005⟩⟩,
        ⟨⟨false,5059064⟩,⟨false,5086991⟩⟩, ⟨⟨true,538993⟩,⟨true,535169⟩⟩,
        ⟨⟨false,58419⟩,⟨false,59213⟩⟩, ⟨⟨true,6558⟩,⟨true,6131⟩⟩,
        ⟨⟨false,555⟩,⟨false,947⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6198773565335⟩,⟨false,6201027008574⟩⟩,
        ⟨⟨true,480034620667⟩,⟨true,479381177408⟩⟩,
        ⟨⟨false,46432252767⟩,⟨false,46528553300⟩⟩, ⟨⟨true,4484289027⟩,⟨true,4471231641⟩⟩,
        ⟨⟨false,463161433⟩,⟨false,464869259⟩⟩, ⟨⟨true,47701061⟩,⟨true,47481805⟩⟩,
        ⟨⟨false,5088470⟩,⟨false,5116545⟩⟩, ⟨⟨true,542181⟩,⟨true,538345⟩⟩,
        ⟨⟨false,58768⟩,⟨false,59570⟩⟩, ⟨⟨true,6598⟩,⟨true,6168⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,1078367173396⟩,⟨true,1067794946206⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1078367173396⟩,⟨true,1067794946206⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z1B0
