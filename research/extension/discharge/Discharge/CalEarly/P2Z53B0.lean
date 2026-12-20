import Discharge.CalEarly.P2Z53D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z53B0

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

private def midA : Iv := ⟨⟨false,14757363180954⟩,⟨false,14759441247026⟩⟩
private def halfA : Iv := ⟨⟨false,3798197086401⟩,⟨false,3798244768525⟩⟩
private def midB : Iv := ⟨⟨false,22566998851687⟩,⟨false,22569192516594⟩⟩
private def halfB : Iv := ⟨⟨false,4011438584328⟩,⟨false,4011506501047⟩⟩
private def midDiff : Iv := ⟨⟨true,7809751269569⟩,⟨true,7809635670730⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889680915418⟩,⟨true,3889620900303⟩⟩,
    ⟨⟨false,129418097917⟩,⟨false,129418521843⟩⟩, ⟨⟨false,821801576⟩,⟨false,821899519⟩⟩,
    ⟨⟨true,15684353⟩,⟨true,15683335⟩⟩, ⟨⟨true,775605⟩,⟨true,775536⟩⟩,
    ⟨⟨false,14934⟩,⟨false,14940⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889621001814⟩,⟨false,3889680846375⟩⟩,
    ⟨⟨false,131994601766⟩,⟨false,131995591249⟩⟩, ⟨⟨false,1174493765⟩,⟨false,1174591510⟩⟩,
    ⟨⟨true,13619638⟩,⟨true,13619512⟩⟩, ⟨⟨true,1042807⟩,⟨true,1042709⟩⟩,
    ⟨⟨false,10936⟩,⟨false,10940⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1164969890990⟩,⟨false,1165300584239⟩⟩, [
        ⟨⟨false,1158715493776⟩,⟨false,1159049911244⟩⟩,
        ⟨⟨true,119888536720⟩,⟨true,119782258009⟩⟩,
        ⟨⟨false,12461085926⟩,⟨false,12480157756⟩⟩, ⟨⟨true,1307223989⟩,⟨true,1304330584⟩⟩,
        ⟨⟨false,137338562⟩,⟨false,137743840⟩⟩, ⟨⟨true,14597506⟩,⟨true,14543255⟩⟩,
        ⟨⟨false,1548366⟩,⟨false,1555446⟩⟩, ⟨⟨true,166612⟩,⟨true,165681⟩⟩,
        ⟨⟨false,17800⟩,⟨false,17949⟩⟩, ⟨⟨true,1963⟩,⟨true,1902⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1164969890990⟩,⟨false,1165300584239⟩⟩,
        ⟨⟨true,120543281515⟩,⟨true,120436939487⟩⟩,
        ⟨⟨false,12530022192⟩,⟨false,12549151317⟩⟩, ⟨⟨true,1314535854⟩,⟨true,1311630706⟩⟩,
        ⟨⟨false,138115808⟩,⟨false,138522973⟩⟩, ⟨⟨true,14680957⟩,⟨true,14626434⟩⟩,
        ⟨⟨false,1557310⟩,⟨false,1564425⟩⟩, ⟨⟨true,167583⟩,⟨true,166649⟩⟩,
        ⟨⟨false,17906⟩,⟨false,18051⟩⟩, ⟨⟨true,1971⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1967062449237⟩,⟨false,1967569818533⟩⟩, [
        ⟨⟨false,1958548259739⟩,⟨false,1959061492098⟩⟩,
        ⟨⟨true,179620498585⟩,⟨true,179450975665⟩⟩,
        ⟨⟨false,16967408639⟩,⟨false,16995388893⟩⟩, ⟨⟨true,1652560972⟩,⟨true,1648643881⟩⟩,
        ⟨⟨false,163934877⟩,⟨false,164447847⟩⟩, ⟨⟨true,16683597⟩,⟨true,16618518⟩⟩,
        ⟨⟨false,1711790⟩,⟨false,1719954⟩⟩, ⟨⟨true,179707⟩,⟨true,178648⟩⟩,
        ⟨⟨false,18815⟩,⟨false,19020⟩⟩, ⟨⟨true,2072⟩,⟨true,1962⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1967062449237⟩,⟨false,1967569818533⟩⟩,
        ⟨⟨true,180447921832⟩,⟨true,180278324322⟩⟩,
        ⟨⟨false,17049682827⟩,⟨false,17077735696⟩⟩, ⟨⟨true,1660916002⟩,⟨true,1656984774⟩⟩,
        ⟨⟨false,164794087⟩,⟨false,165309243⟩⟩, ⟨⟨true,16773591⟩,⟨true,16708207⟩⟩,
        ⟨⟨false,1721253⟩,⟨false,1729456⟩⟩, ⟨⟨true,180725⟩,⟨true,179656⟩⟩,
        ⟨⟨false,18928⟩,⟨false,19126⟩⟩, ⟨⟨true,2080⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2503117676448⟩,⟨false,2503709346931⟩⟩, [
        ⟨⟨false,2494025718879⟩,⟨false,2494624169814⟩⟩,
        ⟨⟨true,204091694315⟩,⟨true,203884556934⟩⟩,
        ⟨⟨false,18119543960⟩,⟨false,18151094763⟩⟩, ⟨⟨true,1708754409⟩,⟨true,1704567446⟩⟩,
        ⟨⟨false,166717573⟩,⟨false,167249265⟩⟩, ⟨⟨true,16826242⟩,⟨true,16759891⟩⟩,
        ⟨⟨false,1719082⟩,⟨false,1727363⟩⟩, ⟨⟨true,180119⟩,⟨true,179008⟩⟩,
        ⟨⟨false,18815⟩,⟨false,19068⟩⟩, ⟨⟨true,2104⟩,⟨true,1946⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2503117676448⟩,⟨false,2503709346931⟩⟩,
        ⟨⟨true,204947167565⟩,⟨true,204739949528⟩⟩,
        ⟨⟨false,18203213592⟩,⟨false,18234840011⟩⟩, ⟨⟨true,1717180636⟩,⟨true,1712979241⟩⟩,
        ⟨⟨false,167580448⟩,⟨false,168114351⟩⟩, ⟨⟨true,16916427⟩,⟨true,16849772⟩⟩,
        ⟨⟨false,1728557⟩,⟨false,1736874⟩⟩, ⟨⟨true,181137⟩,⟨true,180017⟩⟩,
        ⟨⟨false,18928⟩,⟨false,19174⟩⟩, ⟨⟨true,2112⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2850869813573⟩,⟨false,2851494466134⟩⟩, [
        ⟨⟨false,2841718173397⟩,⟨false,2842349774034⟩⟩,
        ⟨⟨true,209838532763⟩,⟨true,209608750447⟩⟩,
        ⟨⟨false,18238253416⟩,⟨false,18270747127⟩⟩, ⟨⟨true,1711515109⟩,⟨true,1707294564⟩⟩,
        ⟨⟨false,166783851⟩,⟨false,167316734⟩⟩, ⟨⟨true,16827973⟩,⟨true,16761544⟩⟩,
        ⟨⟨false,1719105⟩,⟨false,1727434⟩⟩, ⟨⟨true,180151⟩,⟨true,178992⟩⟩,
        ⟨⟨false,18799⟩,⟨false,19100⟩⟩, ⟨⟨true,2136⟩,⟨true,1930⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2850869813573⟩,⟨false,2851494466134⟩⟩,
        ⟨⟨true,210695379656⟩,⟨true,210465513715⟩⟩,
        ⟨⟨false,18321956366⟩,⟨false,18354525942⟩⟩, ⟨⟨true,1719942189⟩,⟨true,1715707199⟩⟩,
        ⟨⟨false,167646749⟩,⟨false,168181842⟩⟩, ⟨⟨true,16918159⟩,⟨true,16851427⟩⟩,
        ⟨⟨false,1728580⟩,⟨false,1736945⟩⟩, ⟨⟨true,181169⟩,⟨true,180001⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19206⟩⟩, ⟨⟨true,2144⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3069843037330⟩,⟨false,3070489290260⟩⟩, [
        ⟨⟨false,3060665403885⟩,⟨false,3061318723518⟩⟩,
        ⟨⟨true,207029695681⟩,⟨true,206785936612⟩⟩,
        ⟨⟨false,18289918299⟩,⟨false,18322805770⟩⟩, ⟨⟨true,1710429653⟩,⟨true,1706196448⟩⟩,
        ⟨⟨false,166808344⟩,⟨false,167341669⟩⟩, ⟨⟨true,16827412⟩,⟨true,16760928⟩⟩,
        ⟨⟨false,1719100⟩,⟨false,1727477⟩⟩, ⟨⟨true,180167⟩,⟨true,178960⟩⟩,
        ⟨⟨false,18783⟩,⟨false,19132⟩⟩, ⟨⟨true,2152⟩,⟨true,1898⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3069843037330⟩,⟨false,3070489290260⟩⟩,
        ⟨⟨true,207885994969⟩,⟨true,207642155562⟩⟩,
        ⟨⟨false,18373633574⟩,⟨false,18406596972⟩⟩, ⟨⟨true,1718856442⟩,⟨true,1714608789⟩⟩,
        ⟨⟨false,167671248⟩,⟨false,168206785⟩⟩, ⟨⟨true,16917598⟩,⟨true,16850810⟩⟩,
        ⟨⟨false,1728575⟩,⟨false,1736988⟩⟩, ⟨⟨true,181185⟩,⟨true,179969⟩⟩,
        ⟨⟨false,18896⟩,⟨false,19238⟩⟩, ⟨⟨true,2160⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3203678321616⟩,⟨false,3204348675890⟩⟩, [
        ⟨⟨false,3194375438822⟩,⟨false,3195053167410⟩⟩,
        ⟨⟨true,201364380199⟩,⟨true,201111739586⟩⟩,
        ⟨⟨false,18539636695⟩,⟨false,18573199432⟩⟩, ⟨⟨true,1699016755⟩,⟨true,1694736886⟩⟩,
        ⟨⟨false,167346918⟩,⟨false,167883392⟩⟩, ⟨⟨true,16801301⟩,⟨true,16734584⟩⟩,
        ⟨⟨false,1720376⟩,⟨false,1728810⟩⟩, ⟨⟨true,180125⟩,⟨true,178870⟩⟩,
        ⟨⟨false,18767⟩,⟨false,19164⟩⟩, ⟨⟨true,2168⟩,⟨true,1866⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3203678321616⟩,⟨false,3204348675890⟩⟩,
        ⟨⟨true,202214954038⟩,⟨true,201962241213⟩⟩,
        ⟨⟨false,18623622280⟩,⟨false,18657260796⟩⟩, ⟨⟨true,1707430440⟩,⟨true,1703136087⟩⟩,
        ⟨⟨false,168210472⟩,⟨false,168749160⟩⟩, ⟨⟨true,16891453⟩,⟨true,16824432⟩⟩,
        ⟨⟨false,1729852⟩,⟨false,1738323⟩⟩, ⟨⟨true,181143⟩,⟨true,179879⟩⟩,
        ⟨⟨false,18880⟩,⟨false,19270⟩⟩, ⟨⟨true,2176⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3283079174183⟩,⟨false,3283770401224⟩⟩, [
        ⟨⟨false,3273567000827⟩,⟨false,3274265898783⟩⟩,
        ⟨⟨true,195655425720⟩,⟨true,195397020689⟩⟩,
        ⟨⟨false,18956964975⟩,⟨false,18991276060⟩⟩, ⟨⟨true,1668088378⟩,⟨true,1663731873⟩⟩,
        ⟨⟨false,169669259⟩,⟨false,170213515⟩⟩, ⟨⟨true,16624748⟩,⟨true,16557230⟩⟩,
        ⟨⟨false,1733942⟩,⟨false,1742485⟩⟩, ⟨⟨true,179093⟩,⟨true,177784⟩⟩,
        ⟨⟨false,18826⟩,⟨false,19272⟩⟩, ⟨⟨true,2183⟩,⟨true,1833⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3283079174183⟩,⟨false,3283770401224⟩⟩,
        ⟨⟨true,196490489748⟩,⟨true,196232021168⟩⟩,
        ⟨⟨false,19042115378⟩,⟨false,19076502243⟩⟩, ⟨⟨true,1676413482⟩,⟨true,1672042436⟩⟩,
        ⟨⟨false,170539625⟩,⟨false,171086113⟩⟩, ⟨⟨true,16714368⟩,⟨true,16646547⟩⟩,
        ⟨⟨false,1743460⟩,⟨false,1752040⟩⟩, ⟨⟨true,180106⟩,⟨true,178790⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19378⟩⟩, ⟨⟨true,2191⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3328804265595⟩,⟨false,3329511360839⟩⟩, [
        ⟨⟨false,3319052975000⟩,⟨false,3319767952636⟩⟩,
        ⟨⟨true,191016613673⟩,⟨true,190754426482⟩⟩,
        ⟨⟨false,19433366354⟩,⟨false,19468347137⟩⟩, ⟨⟨true,1618816061⟩,⟨true,1614363972⟩⟩,
        ⟨⟨false,174800859⟩,⟨false,175357646⟩⟩, ⟨⟨true,16086707⟩,⟨true,16017512⟩⟩,
        ⟨⟨false,1790715⟩,⟨false,1799498⟩⟩, ⟨⟨true,173083⟩,⟨true,171700⟩⟩,
        ⟨⟨false,19445⟩,⟨false,19943⟩⟩, ⟨⟨true,2136⟩,⟨true,1738⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3328804265595⟩,⟨false,3329511360839⟩⟩,
        ⟨⟨true,191826947087⟩,⟨true,191564702519⟩⟩,
        ⟨⟨false,19521092496⟩,⟨false,19556149694⟩⟩, ⟨⟨true,1626871058⟩,⟨true,1622404248⟩⟩,
        ⟨⟨false,175699737⟩,⟨false,176258787⟩⟩, ⟨⟨true,16173299⟩,⟨true,16103793⟩⟩,
        ⟨⟨false,1800558⟩,⟨false,1809379⟩⟩, ⟨⟨true,174060⟩,⟨true,172675⟩⟩,
        ⟨⟨false,19562⟩,⟨false,20054⟩⟩, ⟨⟨true,2144⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3128897286048⟩,⟨false,3130229057673⟩⟩, [
        ⟨⟨false,3111254957779⟩,⟨false,3112592859742⟩⟩,
        ⟨⟨true,330027978140⟩,⟨true,329675602717⟩⟩,
        ⟨⟨false,35145774033⟩,⟨false,35207351914⟩⟩, ⟨⟨true,3778131863⟩,⟨true,3768785940⟩⟩,
        ⟨⟨false,406411572⟩,⟨false,407733384⟩⟩, ⟨⟨true,44240047⟩,⟨true,44060683⟩⟩,
        ⟨⟨false,4801020⟩,⟨false,4824743⟩⟩, ⟨⟨true,528734⟩,⟨true,525623⟩⟩,
        ⟨⟨false,57791⟩,⟨false,58220⟩⟩, ⟨⟨true,6451⟩,⟨true,6366⟩⟩,
        ⟨⟨false,682⟩,⟨false,736⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3128897286048⟩,⟨false,3130229057673⟩⟩,
        ⟨⟨true,331920596241⟩,⟨true,331567501480⟩⟩,
        ⟨⟨false,35349795609⟩,⟨false,35411608174⟩⟩, ⟨⟨true,3800294768⟩,⟨true,3790905421⟩⟩,
        ⟨⟨false,408821875⟩,⟨false,410150486⟩⟩, ⟨⟨true,44504928⟩,⟨true,44324585⟩⟩,
        ⟨⟨false,4830044⟩,⟨false,4853902⟩⟩, ⟨⟨true,531953⟩,⟨true,528833⟩⟩,
        ⟨⟨false,58146⟩,⟨false,58578⟩⟩, ⟨⟨true,6493⟩,⟨true,6405⟩⟩,
        ⟨⟨false,686⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4766885831304⟩,⟨false,4768798608005⟩⟩, [
        ⟨⟨false,4744348626015⟩,⟨false,4746270745144⟩⟩,
        ⟨⟨true,455700793903⟩,⟨true,455192103049⟩⟩,
        ⟨⟨false,44906229865⟩,⟨false,44989405953⟩⟩, ⟨⟨true,4548025266⟩,⟨true,4536178112⟩⟩,
        ⟨⟨false,467366168⟩,⟨false,468955308⟩⟩, ⟨⟨true,49154855⟩,⟨true,48948132⟩⟩,
        ⟨⟨false,5196270⟩,⟨false,5222749⟩⟩, ⟨⟨true,561231⟩,⟨true,557824⟩⟩,
        ⟨⟨false,60414⟩,⟨false,60911⟩⟩, ⟨⟨true,6696⟩,⟨true,6559⟩⟩,
        ⟨⟨false,678⟩,⟨false,781⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4766885831304⟩,⟨false,4768798608005⟩⟩,
        ⟨⟨true,457978422794⟩,⟨true,457468859934⟩⟩,
        ⟨⟨false,45140821903⟩,⟨false,45224279207⟩⟩, ⟨⟨true,4572646114⟩,⟨true,4560748870⟩⟩,
        ⟨⟨false,469974720⟩,⟨false,471571451⟩⟩, ⟨⟨true,49435983⟩,⟨true,49228193⟩⟩,
        ⟨⟨false,5226622⟩,⟨false,5253242⟩⟩, ⟨⟨true,564561⟩,⟨true,561144⟩⟩,
        ⟨⟨false,60779⟩,⟨false,61278⟩⟩, ⟨⟨true,6739⟩,⟨true,6599⟩⟩,
        ⟨⟨false,682⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5596387219540⟩,⟨false,5598536001434⟩⟩, [
        ⟨⟨false,5572884105218⟩,⟨false,5575043384436⟩⟩,
        ⟨⟨true,495106201257⟩,⟨true,494529212403⟩⟩,
        ⟨⟨false,46832404255⟩,⟨false,46922055470⟩⟩, ⟨⟨true,4645410987⟩,⟨true,4633064463⟩⟩,
        ⟨⟨false,472352227⟩,⟨false,473976872⟩⟩, ⟨⟨true,49418851⟩,⟨true,49209673⟩⟩,
        ⟨⟨false,5210194⟩,⟨false,5236869⟩⟩, ⟨⟨true,562016⟩,⟨true,558555⟩⟩,
        ⟨⟨false,60434⟩,⟨false,60979⟩⟩, ⟨⟨true,6728⟩,⟨true,6543⟩⟩,
        ⟨⟨false,662⟩,⟨false,813⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5596387219540⟩,⟨false,5598536001434⟩⟩,
        ⟨⟨true,497432446650⟩,⟨true,496854554409⟩⟩,
        ⟨⟨false,47069496666⟩,⟨false,47159435657⟩⟩, ⟨⟨true,4670163624⟩,⟨true,4657766390⟩⟩,
        ⟨⟨false,474967769⟩,⟨false,476600059⟩⟩, ⟨⟨true,49700357⟩,⟨true,49490114⟩⟩,
        ⟨⟨false,5240570⟩,⟨false,5267380⟩⟩, ⟨⟨true,565347⟩,⟨true,561876⟩⟩,
        ⟨⟨false,60799⟩,⟨false,61346⟩⟩, ⟨⟨true,6771⟩,⟨true,6583⟩⟩,
        ⟨⟨false,666⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6002746319487⟩,⟨false,6004982492946⟩⟩, [
        ⟨⟨false,5979163661931⟩,⟨false,5981410503966⟩⟩,
        ⟨⟨true,502377802682⟩,⟨true,501771035313⟩⟩,
        ⟨⟨false,46990648305⟩,⟨false,47081593554⟩⟩, ⟨⟨true,4649255025⟩,⟨true,4636860360⟩⟩,
        ⟨⟨false,472448148⟩,⟨false,474074550⟩⟩, ⟨⟨true,49421440⟩,⟨true,49212163⟩⟩,
        ⟨⟨false,5210241⟩,⟨false,5236964⟩⟩, ⟨⟨true,562048⟩,⟨true,558539⟩⟩,
        ⟨⟨false,60418⟩,⟨false,61011⟩⟩, ⟨⟨true,6760⟩,⟨true,6527⟩⟩,
        ⟨⟨false,646⟩,⟨false,845⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6002746319487⟩,⟨false,6004982492946⟩⟩,
        ⟨⟨true,504705961025⟩,⟨true,504098284952⟩⟩,
        ⟨⟨false,47227788926⟩,⟨false,47319022345⟩⟩, ⟨⟨true,4674008940⟩,⟨true,4661563547⟩⟩,
        ⟨⟨false,475063723⟩,⟨false,476697771⟩⟩, ⟨⟨true,49702946⟩,⟨true,49492606⟩⟩,
        ⟨⟨false,5240617⟩,⟨false,5267475⟩⟩, ⟨⟨true,565379⟩,⟨true,561860⟩⟩,
        ⟨⟨false,60783⟩,⟨false,61378⟩⟩, ⟨⟨true,6803⟩,⟨true,6567⟩⟩,
        ⟨⟨false,650⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6195309436467⟩,⟨false,6197588227813⟩⟩, [
        ⟨⟨false,6171705666566⟩,⟨false,6173995232267⟩⟩,
        ⟨⟨true,500061618645⟩,⟨true,499441639950⟩⟩,
        ⟨⟨false,47032600288⟩,⟨false,47123869500⟩⟩, ⟨⟨true,4648379604⟩,⟨true,4635974831⟩⟩,
        ⟨⟨false,472467867⟩,⟨false,474094628⟩⟩, ⟨⟨true,49420994⟩,⟨true,49211663⟩⟩,
        ⟨⟨false,5210233⟩,⟨false,5237004⟩⟩, ⟨⟨true,562065⟩,⟨true,558508⟩⟩,
        ⟨⟨false,60402⟩,⟨false,61043⟩⟩, ⟨⟨true,6777⟩,⟨true,6496⟩⟩,
        ⟨⟨false,630⟩,⟨false,877⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6195309436467⟩,⟨false,6197588227813⟩⟩,
        ⟨⟨true,502389335430⟩,⟨true,501768450563⟩⟩,
        ⟨⟨false,47269750859⟩,⟨false,47361308244⟩⟩, ⟨⟨true,4673133284⟩,⟨true,4660677779⟩⟩,
        ⟨⟨false,475083447⟩,⟨false,476717854⟩⟩, ⟨⟨true,49702499⟩,⟨true,49492106⟩⟩,
        ⟨⟨false,5240609⟩,⟨false,5267515⟩⟩, ⟨⟨true,565396⟩,⟨true,561829⟩⟩,
        ⟨⟨false,60767⟩,⟨false,61410⟩⟩, ⟨⟨true,6820⟩,⟨true,6536⟩⟩,
        ⟨⟨false,634⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6283577099950⟩,⟨false,6285884590756⟩⟩, [
        ⟨⟨false,6259891185985⟩,⟨false,6262209664415⟩⟩,
        ⟨⟨true,496338291143⟩,⟨true,495712263168⟩⟩,
        ⟨⟨false,47196350196⟩,⟨false,47288091897⟩⟩, ⟨⟨true,4640896912⟩,⟨true,4628462122⟩⟩,
        ⟨⟨false,472821648⟩,⟨false,474450422⟩⟩, ⟨⟨true,49403777⟩,⟨true,49194286⟩⟩,
        ⟨⟨false,5211070⟩,⟨false,5237895⟩⟩, ⟨⟨true,562045⟩,⟨true,558438⟩⟩,
        ⟨⟨false,60386⟩,⟨false,61075⟩⟩, ⟨⟨true,6793⟩,⟨true,6464⟩⟩,
        ⟨⟨false,614⟩,⟨false,909⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6283577099950⟩,⟨false,6285884590756⟩⟩,
        ⟨⟨true,498662254660⟩,⟨true,498035325033⟩⟩,
        ⟨⟨false,47433678315⟩,⟨false,47525708097⟩⟩, ⟨⟨true,4665641947⟩,⟨true,4653156410⟩⟩,
        ⟨⟨false,475437660⟩,⟨false,477074083⟩⟩, ⟨⟨true,49685260⟩,⟨true,49474705⟩⟩,
        ⟨⟨false,5241448⟩,⟨false,5268407⟩⟩, ⟨⟨true,565376⟩,⟨true,561759⟩⟩,
        ⟨⟨false,60751⟩,⟨false,61442⟩⟩, ⟨⟨true,6836⟩,⟨true,6504⟩⟩,
        ⟨⟨false,618⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6322716686230⟩,⟨false,6325041041141⟩⟩, [
        ⟨⟨false,6298925917026⟩,⟨false,6301261407706⟩⟩,
        ⟨⟨true,493501502294⟩,⟨true,492872588280⟩⟩,
        ⟨⟨false,47405420414⟩,⟨false,47497552738⟩⟩, ⟨⟨true,4625269780⟩,⟨true,4612794076⟩⟩,
        ⟨⟨false,474005857⟩,⟨false,475638568⟩⟩, ⟨⟨true,49312875⟩,⟨true,49102966⟩⟩,
        ⟨⟨false,5218114⟩,⟨false,5245020⟩⟩, ⟨⟨true,561512⟩,⟨true,557854⟩⟩,
        ⟨⟨false,60405⟩,⟨false,61143⟩⟩, ⟨⟨true,6809⟩,⟨true,6432⟩⟩,
        ⟨⟨false,598⟩,⟨false,941⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6322716686230⟩,⟨false,6325041041141⟩⟩,
        ⟨⟨true,495817628493⟩,⟨true,495187817084⟩⟩,
        ⟨⟨false,47643342450⟩,⟨false,47735762972⟩⟩, ⟨⟨true,4649969206⟩,⟨true,4637442723⟩⟩,
        ⟨⟨false,476625418⟩,⟨false,478265777⟩⟩, ⟨⟨true,49594080⟩,⟨true,49383106⟩⟩,
        ⟨⟨false,5248513⟩,⟨false,5275555⟩⟩, ⟨⟨true,564840⟩,⟨true,561172⟩⟩,
        ⟨⟨false,60771⟩,⟨false,61510⟩⟩, ⟨⟨true,6852⟩,⟨true,6472⟩⟩,
        ⟨⟨false,602⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6339505375998⟩,⟨false,6341838771799⟩⟩, [
        ⟨⟨false,6315624403460⟩,⟨false,6317969007928⟩⟩,
        ⟨⟨true,491775310975⟩,⟨true,491144804793⟩⟩,
        ⟨⟨false,47585125818⟩,⟨false,47677516915⟩⟩, ⟨⟨true,4606428045⟩,⟨true,4593914043⟩⟩,
        ⟨⟨false,475995521⟩,⟨false,477633374⟩⟩, ⟨⟨true,49101294⟩,⟨true,48890709⟩⟩,
        ⟨⟨false,5240749⟩,⟨false,5267780⟩⟩, ⟨⟨true,559094⟩,⟨true,555378⟩⟩,
        ⟨⟨false,60647⟩,⟨false,61436⟩⟩, ⟨⟨true,6805⟩,⟨true,6380⟩⟩,
        ⟨⟨false,582⟩,⟨false,973⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6339505375998⟩,⟨false,6341838771799⟩⟩,
        ⟨⟨true,494081978658⟩,⟨true,493450578153⟩⟩,
        ⟨⟨false,47824046621⟩,⟨false,47916726302⟩⟩, ⟨⟨true,4631021249⟩,⟨true,4618456381⟩⟩,
        ⟨⟨false,478626455⟩,⟨false,480271972⟩⟩, ⟨⟨true,49381274⟩,⟨true,49169620⟩⟩,
        ⟨⟨false,5271282⟩,⟨false,5298449⟩⟩, ⟨⟨true,562407⟩,⟨true,558682⟩⟩,
        ⟨⟨false,61016⟩,⟨false,61805⟩⟩, ⟨⟨true,6848⟩,⟨true,6420⟩⟩,
        ⟨⟨false,586⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,21144454380⟩,⟨false,31716681570⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,21144454380⟩,⟨false,31716681570⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z53B0
