import Discharge.CalEarly.P2Z57D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z57B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z57D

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

private def midA : Iv := ⟨⟨false,14776066706616⟩,⟨false,14778145005490⟩⟩
private def halfA : Iv := ⟨⟨false,3798626446557⟩,⟨false,3798674183980⟩⟩
private def midB : Iv := ⟨⟨false,22586743161102⟩,⟨false,22588937157459⟩⟩
private def halfB : Iv := ⟨⟨false,4012050007924⟩,⟨false,4012117967995⟩⟩
private def midDiff : Iv := ⟨⟨true,7810792151972⟩,⟨true,7810676454483⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890220124118⟩,⟨true,3890159603483⟩⟩,
    ⟨⟨false,129421917883⟩,⟨false,129422343075⟩⟩, ⟨⟨false,822682752⟩,⟨false,822780718⟩⟩,
    ⟨⟨true,15675266⟩,⟨true,15674245⟩⟩, ⟨⟨true,776175⟩,⟨true,776107⟩⟩,
    ⟨⟨false,14919⟩,⟨false,14925⟩⟩, ⟨⟨false,817⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890159918250⟩,⟨false,3890219841820⟩⟩,
    ⟨⟨false,132003512587⟩,⟨false,132004503458⟩⟩, ⟨⟨false,1175373476⟩,⟨false,1175471243⟩⟩,
    ⟨⟨true,13618568⟩,⟨true,13618439⟩⟩, ⟨⟨true,1043646⟩,⟨true,1043546⟩⟩,
    ⟨⟨false,10929⟩,⟨false,10933⟩⟩, ⟨⟨false,1353⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1167555538774⟩,⟨false,1167887257920⟩⟩, [
        ⟨⟨false,1161280200367⟩,⟨false,1161615705720⟩⟩,
        ⟨⟨true,120222201974⟩,⟨true,120115083306⟩⟩,
        ⟨⟨false,12502667195⟩,⟨false,12521911129⟩⟩, ⟨⟨true,1312323888⟩,⟨true,1309402567⟩⟩,
        ⟨⟨false,137947515⟩,⟨false,138356894⟩⟩, ⟨⟨true,14670410⟩,⟨true,14615588⟩⟩,
        ⟨⟨false,1556896⟩,⟨false,1564047⟩⟩, ⟨⟨true,167621⟩,⟨true,166683⟩⟩,
        ⟨⟨false,17917⟩,⟨false,18066⟩⟩, ⟨⟨true,1974⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1167555538774⟩,⟨false,1167887257920⟩⟩,
        ⟨⟨true,120879497719⟩,⟨true,120772317962⟩⟩,
        ⟨⟨false,12571909898⟩,⟨false,12591211402⟩⟩, ⟨⟨true,1319672232⟩,⟨true,1316739075⟩⟩,
        ⟨⟨false,138729055⟩,⟨false,139140334⟩⟩, ⟨⟨true,14754366⟩,⟨true,14699270⟩⟩,
        ⟨⟨false,1565899⟩,⟨false,1573091⟩⟩, ⟨⟨true,168601⟩,⟨true,167654⟩⟩,
        ⟨⟨false,18022⟩,⟨false,18171⟩⟩, ⟨⟨true,1987⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1970931584558⟩,⟨false,1971440451469⟩⟩, [
        ⟨⟨false,1962389336631⟩,⟨false,1962904159869⟩⟩,
        ⟨⟨true,180096395149⟩,⟨true,179925525858⟩⟩,
        ⟨⟨false,17023122611⟩,⟨false,17051354428⟩⟩, ⟨⟨true,1659006600⟩,⟨true,1655051883⟩⟩,
        ⟨⟨false,164666414⟩,⟨false,165184559⟩⟩, ⟨⟨true,16767664⟩,⟨true,16701902⟩⟩,
        ⟨⟨false,1721302⟩,⟨false,1729551⟩⟩, ⟨⟨true,180804⟩,⟨true,179735⟩⟩,
        ⟨⟨false,18941⟩,⟨false,19144⟩⟩, ⟨⟨true,2083⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1970931584558⟩,⟨false,1971440451469⟩⟩,
        ⟨⟨true,180927040724⟩,⟨true,180756099963⟩⟩,
        ⟨⟨false,17105764884⟩,⟨false,17134069663⟩⟩, ⟨⟨true,1667403684⟩,⟨true,1663434715⟩⟩,
        ⟨⟨false,165530414⟩,⟨false,166050758⟩⟩, ⟨⟨true,16858205⟩,⟨true,16792137⟩⟩,
        ⟨⟨false,1730832⟩,⟨false,1739124⟩⟩, ⟨⟨true,181829⟩,⟨true,180748⟩⟩,
        ⟨⟨false,19050⟩,⟨false,19254⟩⟩, ⟨⟨true,2096⟩,⟨true,1988⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2507509203991⟩,⟨false,2508102572663⟩⟩, [
        ⟨⟨false,2498387201597⟩,⟨false,2498987457004⟩⟩,
        ⟨⟨true,204622519685⟩,⟨true,204413735020⟩⟩,
        ⟨⟨false,18179198113⟩,⟨false,18211031793⟩⟩, ⟨⟨true,1715456500⟩,⟨true,1711229365⟩⟩,
        ⟨⟨false,167464728⟩,⟨false,168001788⟩⟩, ⟨⟨true,16911262⟩,⟨true,16844214⟩⟩,
        ⟨⟨false,1728650⟩,⟨false,1737016⟩⟩, ⟨⟨true,181219⟩,⟨true,180098⟩⟩,
        ⟨⟨false,18941⟩,⟨false,19192⟩⟩, ⟨⟨true,2115⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2507509203991⟩,⟨false,2508102572663⟩⟩,
        ⟨⟨true,205481342856⟩,⟨true,205272480894⟩⟩,
        ⟨⟨false,18263243684⟩,⟨false,18295153349⟩⟩, ⟨⟨true,1723925259⟩,⟨true,1719683576⟩⟩,
        ⟨⟨false,168332425⟩,⟨false,168871704⟩⟩, ⟨⟨true,17002000⟩,⟨true,16934642⟩⟩,
        ⟨⟨false,1738191⟩,⟨false,1746600⟩⟩, ⟨⟨true,182244⟩,⟨true,181112⟩⟩,
        ⟨⟨false,19050⟩,⟨false,19302⟩⟩, ⟨⟨true,2128⟩,⟨true,1972⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2855380454523⟩,⟨false,2856006888395⟩⟩, [
        ⟨⟨false,2846198418160⟩,⟨false,2846831909904⟩⟩,
        ⟨⟨true,210391308851⟩,⟨true,210159703909⟩⟩,
        ⟨⟨false,18298602409⟩,⟨false,18331387409⟩⟩, ⟨⟨true,1718238818⟩,⟨true,1713977750⟩⟩,
        ⟨⟨false,167531651⟩,⟨false,168069916⟩⟩, ⟨⟨true,16913014⟩,⟨true,16845886⟩⟩,
        ⟨⟨false,1728673⟩,⟨false,1737088⟩⟩, ⟨⟨true,181251⟩,⟨true,180082⟩⟩,
        ⟨⟨false,18925⟩,⟨false,19224⟩⟩, ⟨⟨true,2147⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2855380454523⟩,⟨false,2856006888395⟩⟩,
        ⟨⟨true,211251516375⟩,⟨true,211019831190⟩⟩,
        ⟨⟨false,18382681627⟩,⟨false,18415542853⟩⟩, ⟨⟨true,1726708434⟩,⟨true,1722432811⟩⟩,
        ⟨⟨false,168399371⟩,⟨false,168939854⟩⟩, ⟨⟨true,17003753⟩,⟨true,16936314⟩⟩,
        ⟨⟨false,1738214⟩,⟨false,1746672⟩⟩, ⟨⟨true,182276⟩,⟨true,181096⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19334⟩⟩, ⟨⟨true,2160⟩,⟨true,1956⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3074288908680⟩,⟨false,3074936982905⟩⟩, [
        ⟨⟨false,3065081044600⟩,⟨false,3065736295836⟩⟩,
        ⟨⟨true,207595696017⟩,⟨true,207350015022⟩⟩,
        ⟨⟨false,18349935100⟩,⟨false,18383115123⟩⟩, ⟨⟨true,1717162375⟩,⟨true,1712888652⟩⟩,
        ⟨⟨false,167555892⟩,⟨false,168094603⟩⟩, ⟨⟨true,16912460⟩,⟨true,16845277⟩⟩,
        ⟨⟨false,1728667⟩,⟨false,1737131⟩⟩, ⟨⟨true,181267⟩,⟨true,180050⟩⟩,
        ⟨⟨false,18909⟩,⟨false,19256⟩⟩, ⟨⟨true,2163⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3074288908680⟩,⟨false,3074936982905⟩⟩,
        ⟨⟨true,208455360447⟩,⟨true,208209602488⟩⟩,
        ⟨⟨false,18434026524⟩,⟨false,18467282826⟩⟩, ⟨⟨true,1725631703⟩,⟨true,1721343421⟩⟩,
        ⟨⟨false,168423619⟩,⟨false,168964548⟩⟩, ⟨⟨true,17003199⟩,⟨true,16935705⟩⟩,
        ⟨⟨false,1738208⟩,⟨false,1746715⟩⟩, ⟨⟨true,182292⟩,⟨true,181064⟩⟩,
        ⟨⟨false,19018⟩,⟨false,19366⟩⟩, ⟨⟨true,2176⟩,⟨true,1924⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3207998331533⟩,⟨false,3208670518761⟩⟩, [
        ⟨⟨false,3198665647957⟩,⟨false,3199345321746⟩⟩,
        ⟨⟨true,201943121666⟩,⟨true,201688505279⟩⟩,
        ⟨⟨false,18598790746⟩,⟨false,18632649758⟩⟩, ⟨⟨true,1705801663⟩,⟨true,1701481085⟩⟩,
        ⟨⟨false,168091442⟩,⟨false,168633304⟩⟩, ⟨⟨true,16886521⟩,⟨true,16819106⟩⟩,
        ⟨⟨false,1729933⟩,⟨false,1738455⟩⟩, ⟨⟨true,181225⟩,⟨true,179960⟩⟩,
        ⟨⟨false,18893⟩,⟨false,19288⟩⟩, ⟨⟨true,2179⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3207998331533⟩,⟨false,3208670518761⟩⟩,
        ⟨⟨true,202797086704⟩,⟨true,202542401501⟩⟩,
        ⟨⟨false,18683150963⟩,⟨false,18717086111⟩⟩, ⟨⟨true,1714257972⟩,⟨true,1709922802⟩⟩,
        ⟨⟨false,168959811⟩,⟨false,169503900⟩⟩, ⟨⟨true,16977228⟩,⟨true,16909499⟩⟩,
        ⟨⟨false,1739475⟩,⟨false,1748040⟩⟩, ⟨⟨true,182250⟩,⟨true,180974⟩⟩,
        ⟨⟨false,19002⟩,⟨false,19398⟩⟩, ⟨⟨true,2192⟩,⟨true,1892⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3287272830145⟩,⟨false,3287965880938⟩⟩, [
        ⟨⟨false,3277731496231⟩,⟨false,3278432332149⟩⟩,
        ⟨⟨true,196247527435⟩,⟨true,195987119388⟩⟩,
        ⟨⟨false,19014837437⟩,⟨false,19049448335⟩⟩, ⟨⟨true,1674990196⟩,⟨true,1670592643⟩⟩,
        ⟨⟨false,170403405⟩,⟨false,170953075⟩⟩, ⟨⟨true,16710874⟩,⟨true,16642658⟩⟩,
        ⟨⟨false,1743420⟩,⟨false,1752051⟩⟩, ⟨⟨true,180198⟩,⟨true,178881⟩⟩,
        ⟨⟨false,18952⟩,⟨false,19395⟩⟩, ⟨⟨true,2194⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3287272830145⟩,⟨false,3287965880938⟩⟩,
        ⟨⟨true,197086041121⟩,⟨true,196825572974⟩⟩,
        ⟨⟨false,19100357276⟩,⟨false,19135044318⟩⟩, ⟨⟨true,1683358381⟩,⟨true,1678946173⟩⟩,
        ⟨⟨false,171278545⟩,⟨false,171830460⟩⟩, ⟨⟨true,16801055⟩,⟨true,16732523⟩⟩,
        ⟨⟨false,1753003⟩,⟨false,1761677⟩⟩, ⟨⟨true,181221⟩,⟨true,179890⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19505⟩⟩, ⟨⟨true,2207⟩,⟨true,1859⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3332895106796⟩,⟨false,3333604006091⟩⟩, [
        ⟨⟨false,3323115436036⟩,⟨false,3323832333506⟩⟩,
        ⟨⟨true,191621522283⟩,⟨true,191357319669⟩⟩,
        ⟨⟨false,19489680707⟩,⟨false,19524963754⟩⟩, ⟨⟨true,1625903752⟩,⟨true,1621410261⟩⟩,
        ⟨⟨false,175513113⟩,⟨false,176075360⟩⟩, ⟨⟨true,16175390⟩,⟨true,16105491⟩⟩,
        ⟨⟨false,1799897⟩,⟨false,1808767⟩⟩, ⟨⟨true,174223⟩,⟨true,172835⟩⟩,
        ⟨⟨false,19569⟩,⟨false,20061⟩⟩, ⟨⟨true,2147⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3332895106796⟩,⟨false,3333604006091⟩⟩,
        ⟨⟨true,192435398470⟩,⟨true,192171142031⟩⟩,
        ⟨⟨false,19577765311⟩,⟨false,19613125140⟩⟩, ⟨⟨true,1634003110⟩,⟨true,1629494787⟩⟩,
        ⟨⟨false,176416614⟩,⟨false,176981140⟩⟩, ⟨⟨true,16262561⟩,⟨true,16192339⟩⟩,
        ⟨⟨false,1809800⟩,⟨false,1818719⟩⟩, ⟨⟨true,175213⟩,⟨true,173809⟩⟩,
        ⟨⟨false,19679⟩,⟨false,20176⟩⟩, ⟨⟨true,2160⟩,⟨true,1764⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3137257521893⟩,⟨false,3138594294563⟩⟩, [
        ⟨⟨false,3119583251361⟩,⟨false,3120926182537⟩⟩,
        ⟨⟨true,330768131767⟩,⟨true,330414445630⟩⟩,
        ⟨⟨false,35209427984⟩,⟨false,35271213288⟩⟩, ⟨⟨true,3783384672⟩,⟨true,3774011056⟩⟩,
        ⟨⟨false,406804347⟩,⟨false,408129523⟩⟩, ⟨⟨true,44264694⟩,⟨true,44084948⟩⟩,
        ⟨⟨false,4801689⟩,⟨false,4825447⟩⟩, ⟨⟨true,528596⟩,⟨true,525485⟩⟩,
        ⟨⟨false,57752⟩,⟨false,58180⟩⟩, ⟨⟨true,6447⟩,⟨true,6358⟩⟩,
        ⟨⟨false,681⟩,⟨false,737⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3137257521893⟩,⟨false,3138594294563⟩⟩,
        ⟨⟨true,332663373108⟩,⟨true,332308966226⟩⟩,
        ⟨⟨false,35413646613⟩,⟨false,35475667120⟩⟩, ⟨⟨true,3805559832⟩,⟨true,3796142701⟩⟩,
        ⟨⟨false,409214986⟩,⟨false,410546968⟩⟩, ⟨⟨true,44529500⟩,⟨true,44348783⟩⟩,
        ⟨⟨false,4830690⟩,⟨false,4854588⟩⟩, ⟨⟨true,531815⟩,⟨true,528691⟩⟩,
        ⟨⟨false,58106⟩,⟨false,58540⟩⟩, ⟨⟨true,6487⟩,⟨true,6396⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4778413649875⟩,⟨false,4780333272761⟩⟩, [
        ⟨⟨false,4755840990673⟩,⟨false,4757769994418⟩⟩,
        ⟨⟨true,456607014242⟩,⟨true,456096537056⟩⟩,
        ⟨⟨false,44976876804⟩,⟨false,45060314090⟩⟩, ⟨⟨true,4553380360⟩,⟨true,4541500758⟩⟩,
        ⟨⟨false,467731466⟩,⟨false,469324314⟩⟩, ⟨⟨true,49174540⟩,⟨true,48967416⟩⟩,
        ⟨⟨false,5196315⟩,⟨false,5222829⟩⟩, ⟨⟨true,561027⟩,⟨true,557618⟩⟩,
        ⟨⟨false,60369⟩,⟨false,60862⟩⟩, ⟨⟨true,6692⟩,⟨true,6550⟩⟩,
        ⟨⟨false,677⟩,⟨false,782⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4778413649875⟩,⟨false,4780333272761⟩⟩,
        ⟨⟨true,458887315765⟩,⟨true,458375965044⟩⟩,
        ⟨⟨false,45211652144⟩,⟨false,45295371207⟩⟩, ⟨⟨true,4578010969⟩,⟨true,4566081185⟩⟩,
        ⟨⟨false,470340041⟩,⟨false,471940490⟩⟩, ⟨⟨true,49455560⟩,⟨true,49247372⟩⟩,
        ⟨⟨false,5226639⟩,⟨false,5253300⟩⟩, ⟨⟨true,564355⟩,⟨true,560933⟩⟩,
        ⟨⟨false,60732⟩,⟨false,61232⟩⟩, ⟨⟨true,6732⟩,⟨true,6589⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5608898944866⟩,⟨false,5611055201634⟩⟩, [
        ⟨⟨false,5585361157120⟩,⟨false,5587527951730⟩⟩,
        ⟨⟨true,496018690465⟩,⟨true,495439755554⟩⟩,
        ⟨⟨false,46901486893⟩,⟨false,46991408202⟩⟩, ⟨⟨true,4650598653⟩,⟨true,4638219469⟩⟩,
        ⟨⟨false,472704493⟩,⟨false,474332830⟩⟩, ⟨⟨true,49437622⟩,⟨true,49228048⟩⟩,
        ⟨⟨false,5210178⟩,⟨false,5236886⟩⟩, ⟨⟨true,561811⟩,⟨true,558346⟩⟩,
        ⟨⟨false,60389⟩,⟨false,60930⟩⟩, ⟨⟨true,6724⟩,⟨true,6534⟩⟩,
        ⟨⟨false,661⟩,⟨false,814⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5608898944866⟩,⟨false,5611055201634⟩⟩,
        ⟨⟨true,498347524604⟩,⟨true,497767684791⟩⟩,
        ⟨⟨false,47138756082⟩,⟨false,47228965724⟩⟩, ⟨⟨true,4675360594⟩,⟨true,4662930608⟩⟩,
        ⟨⟨false,475320028⟩,⟨false,476956019⟩⟩, ⟨⟨true,49719021⟩,⟨true,49508380⟩⟩,
        ⟨⟨false,5240524⟩,⟨false,5267379⟩⟩, ⟨⟨true,565139⟩,⟨true,561662⟩⟩,
        ⟨⟨false,60752⟩,⟨false,61300⟩⟩, ⟨⟨true,6764⟩,⟨true,6573⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6015432339548⟩,⟨false,6017676188292⟩⟩, [
        ⟨⟨false,5991815341292⟩,⟨false,5994069898813⟩⟩,
        ⟨⟨true,503272818058⟩,⟨true,502664057232⟩⟩,
        ⟨⟨false,47059066511⟩,⟨false,47150280800⟩⟩, ⟨⟨true,4654420178⟩,⟨true,4641992982⟩⟩,
        ⟨⟨false,472799685⟩,⟨false,474429772⟩⟩, ⟨⟨true,49440187⟩,⟨true,49230514⟩⟩,
        ⟨⟨false,5210225⟩,⟨false,5236981⟩⟩, ⟨⟨true,561843⟩,⟨true,558330⟩⟩,
        ⟨⟨false,60373⟩,⟨false,60962⟩⟩, ⟨⟨true,6756⟩,⟨true,6518⟩⟩,
        ⟨⟨false,645⟩,⟨false,846⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6015432339548⟩,⟨false,6017676188292⟩⟩,
        ⟨⟨true,505603553914⟩,⟨true,504993882880⟩⟩,
        ⟨⟨false,47296383550⟩,⟨false,47387886555⟩⟩, ⟨⟨true,4679183384⟩,⟨true,4666705371⟩⟩,
        ⟨⟨false,475415252⟩,⟨false,477052996⟩⟩, ⟨⟨true,49721586⟩,⟨true,49510847⟩⟩,
        ⟨⟨false,5240571⟩,⟨false,5267474⟩⟩, ⟨⟨true,565171⟩,⟨true,561646⟩⟩,
        ⟨⟨false,60736⟩,⟨false,61332⟩⟩, ⟨⟨true,6796⟩,⟨true,6557⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6207930401175⟩,⟨false,6210216931905⟩⟩, [
        ⟨⟨false,6184292174117⟩,⟨false,6186589520136⟩⟩,
        ⟨⟨true,500947281905⟩,⟨true,500325299226⟩⟩,
        ⟨⟨false,47101250151⟩,⟨false,47192789368⟩⟩, ⟨⟨true,4653538328⟩,⟨true,4641100972⟩⟩,
        ⟨⟨false,472819585⟩,⟨false,474450034⟩⟩, ⟨⟨true,49439736⟩,⟨true,49230009⟩⟩,
        ⟨⟨false,5210217⟩,⟨false,5237021⟩⟩, ⟨⟨true,561860⟩,⟨true,558299⟩⟩,
        ⟨⟨false,60357⟩,⟨false,60994⟩⟩, ⟨⟨true,6773⟩,⟨true,6487⟩⟩,
        ⟨⟨false,629⟩,⟨false,878⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6207930401175⟩,⟨false,6210216931905⟩⟩,
        ⟨⟨true,503277572966⟩,⟨true,502654682628⟩⟩,
        ⟨⟨false,47338577229⟩,⟨false,47430405164⟩⟩, ⟨⟨true,4678301296⟩,⟨true,4665813121⟩⟩,
        ⟨⟨false,475435158⟩,⟨false,477073266⟩⟩, ⟨⟨true,49721134⟩,⟨true,49510342⟩⟩,
        ⟨⟨false,5240563⟩,⟨false,5267514⟩⟩, ⟨⟨true,565188⟩,⟨true,561615⟩⟩,
        ⟨⟨false,60720⟩,⟨false,61364⟩⟩, ⟨⟨true,6813⟩,⟨true,6526⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6296099723653⟩,⟨false,6298414963595⟩⟩, [
        ⟨⟨false,6272379239087⟩,⟨false,6274705507920⟩⟩,
        ⟨⟨true,497223280111⟩,⟨true,496595248495⟩⟩,
        ⟨⟨false,47265225916⟩,⟨false,47357238371⟩⟩, ⟨⟨true,4646036954⟩,⟨true,4633569511⟩⟩,
        ⟨⟨false,473174625⟩,⟨false,474807090⟩⟩, ⟨⟨true,49422440⟩,⟨true,49212553⟩⟩,
        ⟨⟨false,5211060⟩,⟨false,5237918⟩⟩, ⟨⟨true,561840⟩,⟨true,558229⟩⟩,
        ⟨⟨false,60341⟩,⟨false,61026⟩⟩, ⟨⟨true,6789⟩,⟨true,6455⟩⟩,
        ⟨⟨false,613⟩,⟨false,910⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6296099723653⟩,⟨false,6298414963595⟩⟩,
        ⟨⟨true,499549808537⟩,⟨true,498920873783⟩⟩,
        ⟨⟨false,47502731170⟩,⟨false,47595032258⟩⟩, ⟨⟨true,4670791236⟩,⟨true,4658272961⟩⟩,
        ⟨⟨false,475790630⟩,⟨false,477430759⟩⟩, ⟨⟨true,49703816⟩,⟨true,49492865⟩⟩,
        ⟨⟨false,5241406⟩,⟨false,5268412⟩⟩, ⟨⟨true,565167⟩,⟨true,561545⟩⟩,
        ⟨⟨false,60704⟩,⟨false,61396⟩⟩, ⟨⟨true,6829⟩,⟨true,6494⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6335164949361⟩,⟨false,6337497042460⟩⟩, [
        ⟨⟨false,6311339646237⟩,⟨false,6313682916383⟩⟩,
        ⟨⟨true,494389663302⟩,⟨true,493758747597⟩⟩,
        ⟨⟨false,47474222405⟩,⟨false,47566625519⟩⟩, ⟨⟨true,4630403671⟩,⟨true,4617895272⟩⟩,
        ⟨⟨false,474360164⟩,⟨false,475996573⟩⟩, ⟨⟨true,49331370⟩,⟨true,49121066⟩⟩,
        ⟨⟨false,5218124⟩,⟨false,5245061⟩⟩, ⟨⟨true,561304⟩,⟨true,557644⟩⟩,
        ⟨⟨false,60361⟩,⟨false,61094⟩⟩, ⟨⟨true,6805⟩,⟨true,6423⟩⟩,
        ⟨⟨false,597⟩,⟨false,942⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6335164949361⟩,⟨false,6337497042460⟩⟩,
        ⟨⟨true,496708351301⟩,⟨true,496076536719⟩⟩,
        ⟨⟨false,47712322247⟩,⟨false,47805014108⟩⟩, ⟨⟨true,4655112258⟩,⟨true,4642553002⟩⟩,
        ⟨⟨false,476979724⟩,⟨false,478623803⟩⟩, ⟨⟨true,49612467⟩,⟨true,49401096⟩⟩,
        ⟨⟨false,5248492⟩,⟨false,5275577⟩⟩, ⟨⟨true,564630⟩,⟨true,560958⟩⟩,
        ⟨⟨false,60724⟩,⟨false,61464⟩⟩, ⟨⟨true,6845⟩,⟨true,6462⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6351908392052⟩,⟨false,6354249511857⟩⟩, [
        ⟨⟨false,6327993025507⟩,⟨false,6330345395182⟩⟩,
        ⟨⟨true,492667139443⟩,⟨true,492034633307⟩⟩,
        ⟨⟨false,47653648416⟩,⟨false,47746310031⟩⟩, ⟨⟨true,4611580631⟩,⟨true,4599033946⟩⟩,
        ⟨⟨false,476348961⟩,⟨false,477990511⟩⟩, ⟨⟨true,49119764⟩,⟨true,48908783⟩⟩,
        ⟨⟨false,5240774⟩,⟨false,5267838⟩⟩, ⟨⟨true,558883⟩,⟨true,555164⟩⟩,
        ⟨⟨false,60604⟩,⟨false,61388⟩⟩, ⟨⟨true,6801⟩,⟨true,6371⟩⟩,
        ⟨⟨false,581⟩,⟨false,974⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6351908392052⟩,⟨false,6354249511857⟩⟩,
        ⟨⟨true,494976378272⟩,⟨true,494342976333⟩⟩,
        ⟨⟨false,47892746592⟩,⟨false,47985697338⟩⟩, ⟨⟨true,4636182985⟩,⟨true,4623585355⟩⟩,
        ⟨⟨false,478979902⟩,⟨false,480629138⟩⟩, ⟨⟨true,49399634⟩,⟨true,49187584⟩⟩,
        ⟨⟨false,5271273⟩,⟨false,5298485⟩⟩, ⟨⟨true,562193⟩,⟨true,558465⟩⟩,
        ⟨⟨false,60971⟩,⟨false,61759⟩⟩, ⟨⟨true,6841⟩,⟨true,6410⟩⟩,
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
        (hz : (⟨⟨false,116294499092⟩,⟨false,126866726282⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,116294499092⟩,⟨false,126866726282⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z57B1
