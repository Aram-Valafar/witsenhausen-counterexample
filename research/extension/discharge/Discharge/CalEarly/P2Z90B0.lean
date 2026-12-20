import Discharge.CalEarly.P2Z90D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z90B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z90D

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

private def midA : Iv := ⟨⟨false,14911209900173⟩,⟨false,14913289880801⟩⟩
private def halfA : Iv := ⟨⟨false,3801742130832⟩,⟨false,3801790267967⟩⟩
private def midB : Iv := ⟨⟨false,22729429409031⟩,⟨false,22731625800556⟩⟩
private def halfB : Iv := ⟨⟨false,4016477378021⟩,⟨false,4016545651794⟩⟩
private def midDiff : Iv := ⟨⟨true,7818335919757⟩,⟨true,7818219508855⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894126921074⟩,⟨true,3894062484505⟩⟩,
    ⟨⟨false,129449846524⟩,⟨false,129450280894⟩⟩, ⟨⟨false,829040729⟩,⟨false,829138865⟩⟩,
    ⟨⟨true,15610160⟩,⟨true,15609126⟩⟩, ⟨⟨true,780292⟩,⟨true,780224⟩⟩,
    ⟨⟨false,14810⟩,⟨false,14816⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894064603402⟩,⟨false,3894124834569⟩⟩,
    ⟨⟨false,132068238179⟩,⟨false,132069239080⟩⟩, ⟨⟨false,1181732762⟩,⟨false,1181830687⟩⟩,
    ⟨⟨true,13611359⟩,⟨true,13611213⟩⟩, ⟨⟨true,1049741⟩,⟨true,1049641⟩⟩,
    ⟨⟨false,10877⟩,⟨false,10881⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1186432374632⟩,⟨false,1186771614120⟩⟩, [
        ⟨⟨false,1180058411653⟩,⟨false,1180401912526⟩⟩,
        ⟨⟨true,122139224286⟩,⟨true,122025801066⟩⟩,
        ⟨⟨false,12698301977⟩,⟨false,12718772412⟩⟩, ⟨⟨true,1332663091⟩,⟨true,1329553582⟩⟩,
        ⟨⟨false,140035022⟩,⟨false,140470516⟩⟩, ⟨⟨true,14891265⟩,⟨true,14833007⟩⟩,
        ⟨⟨false,1579654⟩,⟨false,1587249⟩⟩, ⟨⟨true,170068⟩,⟨true,169077⟩⟩,
        ⟨⟨false,18171⟩,⟨false,18324⟩⟩, ⟨⟨true,2001⟩,⟨true,1944⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1186432374632⟩,⟨false,1186771614120⟩⟩,
        ⟨⟨true,122806660531⟩,⟨true,122693195146⟩⟩,
        ⟨⟨false,12768597208⟩,⟨false,12789126461⟩⟩, ⟨⟨true,1340121545⟩,⟨true,1336999727⟩⟩,
        ⟨⟨false,140828034⟩,⟨false,141265522⟩⟩, ⟨⟨true,14976444⟩,⟨true,14917898⟩⟩,
        ⟨⟨false,1588786⟩,⟨false,1596418⟩⟩, ⟨⟨true,171061⟩,⟨true,170063⟩⟩,
        ⟨⟨false,18278⟩,⟨false,18432⟩⟩, ⟨⟨true,2015⟩,⟨true,1954⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1999155219311⟩,⟨false,1999675058041⟩⟩, [
        ⟨⟨false,1990489488060⟩,⟨false,1991015989949⟩⟩,
        ⟨⟨true,182690026381⟩,⟨true,182509033092⟩⟩,
        ⟨⟨false,17267898256⟩,⟨false,17297909523⟩⟩, ⟨⟨true,1683037178⟩,⟨true,1678832039⟩⟩,
        ⟨⟨false,167024636⟩,⟨false,167575238⟩⟩, ⟨⟨true,17009506⟩,⟨true,16939697⟩⟩,
        ⟨⟨false,1745607⟩,⟨false,1754357⟩⟩, ⟨⟨true,183378⟩,⟨true,182246⟩⟩,
        ⟨⟨false,19204⟩,⟨false,19412⟩⟩, ⟨⟨true,2110⟩,⟨true,2004⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1999155219311⟩,⟨false,1999675058041⟩⟩,
        ⟨⟨true,183532641573⟩,⟨true,183351602905⟩⟩,
        ⟨⟨false,17351730070⟩,⟨false,17381815798⟩⟩, ⟨⟨true,1691554768⟩,⟨true,1687334827⟩⟩,
        ⟨⟨false,167900897⟩,⟨false,168453787⟩⟩, ⟨⟨true,17101333⟩,⟨true,17031200⟩⟩,
        ⟨⟨false,1755268⟩,⟨false,1764057⟩⟩, ⟨⟨true,184415⟩,⟨true,183273⟩⟩,
        ⟨⟨false,19315⟩,⟨false,19525⟩⟩, ⟨⟨true,2124⟩,⟨true,2014⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2539527573098⟩,⟨false,2540133378838⟩⟩, [
        ⟨⟨false,2530278683259⟩,⟨false,2530892173444⟩⟩,
        ⟨⟨true,207374466972⟩,⟨true,207153275501⟩⟩,
        ⟨⟨false,18430584961⟩,⟨false,18464403930⟩⟩, ⟨⟨true,1739787783⟩,⟨true,1735295722⟩⟩,
        ⟨⟨false,169835501⟩,⟨false,170405953⟩⟩, ⟨⟨true,17153717⟩,⟨true,17082558⟩⟩,
        ⟨⟨false,1752978⟩,⟨false,1761848⟩⟩, ⟨⟨true,183794⟩,⟨true,182611⟩⟩,
        ⟨⟨false,19204⟩,⟨false,19460⟩⟩, ⟨⟨true,2142⟩,⟨true,1988⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2539527573098⟩,⟨false,2540133378838⟩⟩,
        ⟨⟨true,208245405634⟩,⟨true,208024164794⟩⟩,
        ⟨⟨false,18515826575⟩,⟨false,18549723040⟩⟩, ⟨⟨true,1748377346⟩,⟨true,1743870172⟩⟩,
        ⟨⟨false,170715463⟩,⟨false,171288234⟩⟩, ⟨⟨true,17245740⟩,⟨true,17174259⟩⟩,
        ⟨⟨false,1762651⟩,⟨false,1771560⟩⟩, ⟨⟨true,184832⟩,⟨true,183639⟩⟩,
        ⟨⟨false,19315⟩,⟨false,19573⟩⟩, ⟨⟨true,2156⟩,⟨true,1998⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2888262072492⟩,⟨false,2888901549427⟩⟩, [
        ⟨⟨false,2878953187563⟩,⟨false,2879600539917⟩⟩,
        ⟨⟨true,213146144030⟩,⟨true,212900792888⟩⟩,
        ⟨⟨false,18549870093⟩,⟨false,18584683633⟩⟩, ⟨⟨true,1742565024⟩,⟨true,1738037711⟩⟩,
        ⟨⟨false,169902175⟩,⟨false,170473871⟩⟩, ⟨⟨true,17155460⟩,⟨true,17084220⟩⟩,
        ⟨⟨false,1753001⟩,⟨false,1761920⟩⟩, ⟨⟨true,183826⟩,⟨true,182595⟩⟩,
        ⟨⟨false,19188⟩,⟨false,19492⟩⟩, ⟨⟨true,2174⟩,⟨true,1972⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2888262072492⟩,⟨false,2888901549427⟩⟩,
        ⟨⟨true,214018464079⟩,⟨true,213773060813⟩⟩,
        ⟨⟨false,18635145235⟩,⟨false,18670036524⟩⟩, ⟨⟨true,1751155440⟩,⟨true,1746613008⟩⟩,
        ⟨⟨false,170782159⟩,⟨false,171356175⟩⟩, ⟨⟨true,17247484⟩,⟨true,17175921⟩⟩,
        ⟨⟨false,1762674⟩,⟨false,1771632⟩⟩, ⟨⟨true,184864⟩,⟨true,183623⟩⟩,
        ⟨⟨false,19299⟩,⟨false,19605⟩⟩, ⟨⟨true,2188⟩,⟨true,1982⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3106702749697⟩,⟨false,3107364157327⟩⟩, [
        ⟨⟨false,3097367970877⟩,⟨false,3098037383604⟩⟩,
        ⟨⟨true,210348012917⟩,⟨true,210087820586⟩⟩,
        ⟨⟨false,18601314709⟩,⟨false,18636542985⟩⟩, ⟨⟨true,1741484513⟩,⟨true,1736943976⟩⟩,
        ⟨⟨false,169926550⟩,⟨false,170498704⟩⟩, ⟨⟨true,17154902⟩,⟨true,17083606⟩⟩,
        ⟨⟨false,1752996⟩,⟨false,1761963⟩⟩, ⟨⟨true,183842⟩,⟨true,182563⟩⟩,
        ⟨⟨false,19172⟩,⟨false,19524⟩⟩, ⟨⟨true,2190⟩,⟨true,1940⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3106702749697⟩,⟨false,3107364157327⟩⟩,
        ⟨⟨true,211219787656⟩,⟨true,210959546569⟩⟩,
        ⟨⟨false,18686602120⟩,⟨false,18721908211⟩⟩, ⟨⟨true,1750074638⟩,⟨true,1745518982⟩⟩,
        ⟨⟨false,170806542⟩,⟨false,171381017⟩⟩, ⟨⟨true,17246926⟩,⟨true,17175306⟩⟩,
        ⟨⟨false,1762669⟩,⟨false,1771675⟩⟩, ⟨⟨true,184880⟩,⟨true,183591⟩⟩,
        ⟨⟨false,19283⟩,⟨false,19637⟩⟩, ⟨⟨true,2204⟩,⟨true,1950⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3239505284785⟩,⟨false,3240190889772⟩⟩, [
        ⟨⟨false,3230046249938⟩,⟨false,3230740188208⟩⟩,
        ⟨⟨true,204727626455⟩,⟨true,204458079104⟩⟩,
        ⟨⟨false,18849006683⟩,⟨false,18884950856⟩⟩, ⟨⟨true,1730165848⟩,⟨true,1725576056⟩⟩,
        ⟨⟨false,170460622⟩,⟨false,171036080⟩⟩, ⟨⟨true,17129008⟩,⟨true,17057472⟩⟩,
        ⟨⟨false,1754262⟩,⟨false,1763285⟩⟩, ⟨⟨true,183800⟩,⟨true,182473⟩⟩,
        ⟨⟨false,19156⟩,⟨false,19556⟩⟩, ⟨⟨true,2206⟩,⟨true,1908⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3239505284785⟩,⟨false,3240190889772⟩⟩,
        ⟨⟨true,205593722043⟩,⟨true,205324134461⟩⟩,
        ⟨⟨false,18934562191⟩,⟨false,18970584032⟩⟩, ⟨⟨true,1738742974⟩,⟨true,1734138032⟩⟩,
        ⟨⟨false,171341260⟩,⟨false,171919042⟩⟩, ⟨⟨true,17221002⟩,⟨true,17149140⟩⟩,
        ⟨⟨false,1763935⟩,⟨false,1772998⟩⟩, ⟨⟨true,184838⟩,⟨true,183501⟩⟩,
        ⟨⟨false,19267⟩,⟨false,19669⟩⟩, ⟨⟨true,2220⟩,⟨true,1918⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3317871712798⟩,⟨false,3318578114909⟩⟩, [
        ⟨⟨false,3308206083668⟩,⟨false,3308921134634⟩⟩,
        ⟨⟨true,199092960753⟩,⟨true,198817405738⟩⟩,
        ⟨⟨false,19260912615⟩,⟨false,19297641718⟩⟩, ⟨⟨true,1699638424⟩,⟨true,1694967941⟩⟩,
        ⟨⟨false,172752954⟩,⟨false,173336583⟩⟩, ⟨⟨true,16954726⟩,⟨true,16882355⟩⟩,
        ⟨⟨false,1767655⟩,⟨false,1776790⟩⟩, ⟨⟨true,182782⟩,⟨true,181399⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19663⟩⟩, ⟨⟨true,2221⟩,⟨true,1875⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3317871712798⟩,⟨false,3318578114909⟩⟩,
        ⟨⟨true,199943745945⟩,⟨true,199668160027⟩⟩,
        ⟨⟨false,19347618006⟩,⟨false,19384424790⟩⟩, ⟨⟨true,1708128101⟩,⟨true,1703442402⟩⟩,
        ⟨⟨false,173640319⟩,⟨false,174226286⟩⟩, ⟨⟨true,17046198⟩,⟨true,16973495⟩⟩,
        ⟨⟨false,1777368⟩,⟨false,1786542⟩⟩, ⟨⟨true,183817⟩,⟨true,182424⟩⟩,
        ⟨⟨false,19326⟩,⟨false,19776⟩⟩, ⟨⟨true,2235⟩,⟨true,1885⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3362757053202⟩,⟨false,3363479162096⟩⟩, [
        ⟨⟨false,3352856619584⟩,⟨false,3353587603148⟩⟩,
        ⟨⟨true,194538764241⟩,⟨true,194259312728⟩⟩,
        ⟨⟨false,19728684393⟩,⟨false,19766108461⟩⟩, ⟨⟨true,1651252248⟩,⟨true,1646482118⟩⟩,
        ⟨⟨false,177792956⟩,⟨false,178389681⟩⟩, ⟨⟨true,16426213⟩,⟨true,16352095⟩⟩,
        ⟨⟨false,1823432⟩,⟨false,1832817⟩⟩, ⟨⟨true,176877⟩,⟨true,175423⟩⟩,
        ⟨⟨false,19827⟩,⟨false,20324⟩⟩, ⟨⟨true,2176⟩,⟨true,1781⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3362757053202⟩,⟨false,3363479162096⟩⟩,
        ⟨⟨true,195365261659⟩,⟨true,195085786218⟩⟩,
        ⟨⟨false,19817919740⟩,⟨false,19855422122⟩⟩, ⟨⟨true,1659476580⟩,⟨true,1654691051⟩⟩,
        ⟨⟨false,178708332⟩,⟨false,179307432⟩⟩, ⟨⟨true,16514710⟩,⟨true,16440253⟩⟩,
        ⟨⟨false,1833463⟩,⟨false,1842888⟩⟩, ⟨⟨true,177880⟩,⟨true,176411⟩⟩,
        ⟨⟨false,19939⟩,⟨false,20440⟩⟩, ⟨⟨true,2189⟩,⟨true,1790⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3198428652171⟩,⟨false,3199802172223⟩⟩, [
        ⟨⟨false,3180370558742⟩,⟨false,3181750360955⟩⟩,
        ⟨⟨true,337584399199⟩,⟨true,337221257465⟩⟩,
        ⟨⟨false,35973671288⟩,⟨false,36037136917⟩⟩, ⟨⟨true,3869693341⟩,⟨true,3860058274⟩⟩,
        ⟨⟨false,416520343⟩,⟨false,417883510⟩⟩, ⟨⟨true,45370225⟩,⟨true,45185184⟩⟩,
        ⟨⟨false,4926629⟩,⟨false,4951112⟩⟩, ⟨⟨true,542919⟩,⟨true,539712⟩⟩,
        ⟨⟨false,59375⟩,⟨false,59818⟩⟩, ⟨⟨true,6632⟩,⟨true,6545⟩⟩,
        ⟨⟨false,702⟩,⟨false,759⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3198428652171⟩,⟨false,3199802172223⟩⟩,
        ⟨⟨true,339522879197⟩,⟨true,339158993595⟩⟩,
        ⟨⟨false,36182769635⟩,⟨false,36246477405⟩⟩, ⟨⟨true,3892422373⟩,⟨true,3882742507⟩⟩,
        ⟨⟨false,418993734⟩,⟨false,420363918⟩⟩, ⟨⟨true,45642216⟩,⟨true,45456156⟩⟩,
        ⟨⟨false,4956450⟩,⟨false,4981072⟩⟩, ⟨⟨true,546233⟩,⟨true,543006⟩⟩,
        ⟨⟨false,59742⟩,⟨false,60188⟩⟩, ⟨⟨true,6676⟩,⟨true,6584⟩⟩,
        ⟨⟨false,709⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4862692207318⟩,⟨false,4864662099782⟩⟩, [
        ⟨⟨false,4839653187053⟩,⟨false,4841632639842⟩⟩,
        ⟨⟨true,465370792674⟩,⟨true,464847516059⟩⟩,
        ⟨⟨false,45905605470⟩,⟨false,45991196928⟩⟩, ⟨⟨true,4653703469⟩,⟨true,4641505407⟩⟩,
        ⟨⟨false,478635971⟩,⟨false,480273164⟩⟩, ⟨⟨true,50382333⟩,⟨true,50169233⟩⟩,
        ⟨⟨false,5329970⟩,⟨false,5357280⟩⟩, ⟨⟨true,576105⟩,⟨true,572593⟩⟩,
        ⟨⟨false,62057⟩,⟨false,62566⟩⟩, ⟨⟨true,6885⟩,⟨true,6743⟩⟩,
        ⟨⟨false,699⟩,⟨false,804⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4862692207318⟩,⟨false,4864662099782⟩⟩,
        ⟨⟨true,467701340605⟩,⟨true,467177163268⟩⟩,
        ⟨⟨false,46145856907⟩,⟨false,46231738194⟩⟩, ⟨⟨true,4678939086⟩,⟨true,4666689391⟩⟩,
        ⟨⟨false,481311674⟩,⟨false,482956689⟩⟩, ⟨⟨true,50670912⟩,⟨true,50456707⟩⟩,
        ⟨⟨false,5361146⟩,⟨false,5388602⟩⟩, ⟨⟨true,579532⟩,⟨true,576001⟩⟩,
        ⟨⟨false,62435⟩,⟨false,62946⟩⟩, ⟨⟨true,6929⟩,⟨true,6784⟩⟩,
        ⟨⟨false,706⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5700333523309⟩,⟨false,5702544644731⟩⟩, [
        ⟨⟨false,5676317278903⟩,⟨false,5678539134028⟩⟩,
        ⟨⟨true,505201343720⟩,⟨true,504608539088⟩⟩,
        ⟨⟨false,47854316522⟩,⟨false,47946499561⟩⟩, ⟨⟨true,4752317223⟩,⟨true,4739610658⟩⟩,
        ⟨⟨false,483688947⟩,⟨false,485362308⟩⟩, ⟨⟨true,50650093⟩,⟨true,50434496⟩⟩,
        ⟨⟨false,5344104⟩,⟨false,5371610⟩⟩, ⟨⟨true,576902⟩,⟨true,573337⟩⟩,
        ⟨⟨false,62077⟩,⟨false,62634⟩⟩, ⟨⟨true,6917⟩,⟨true,6727⟩⟩,
        ⟨⟨false,683⟩,⟨false,836⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5700333523309⟩,⟨false,5702544644731⟩⟩,
        ⟨⟨true,507581120630⟩,⟨true,506987383341⟩⟩,
        ⟨⟨false,48097101927⟩,⟨false,48189581464⟩⟩, ⟨⟨true,4777686512⟩,⟨true,4764927674⟩⟩,
        ⟨⟨false,486371742⟩,⟨false,488052980⟩⟩, ⟨⟨true,50939057⟩,⟨true,50722354⟩⟩,
        ⟨⟨false,5375301⟩,⟨false,5402952⟩⟩, ⟨⟨true,580330⟩,⟨true,576746⟩⟩,
        ⟨⟨false,62455⟩,⟨false,63014⟩⟩, ⟨⟨true,6961⟩,⟨true,6768⟩⟩,
        ⟨⟨false,690⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6108131006544⟩,⟨false,6110431179966⟩⟩, [
        ⟨⟨false,6084034701520⟩,⟨false,6086345782358⟩⟩,
        ⟨⟨true,512511446186⟩,⟨true,511888530065⟩⟩,
        ⟨⟨false,48013585404⟩,⟨false,48107077041⟩⟩, ⟨⟨true,4756190259⟩,⟨true,4743434991⟩⟩,
        ⟨⟨false,483785676⟩,⟨false,485460812⟩⟩, ⟨⟨true,50652703⟩,⟨true,50437009⟩⟩,
        ⟨⟨false,5344151⟩,⟨false,5371707⟩⟩, ⟨⟨true,576934⟩,⟨true,573321⟩⟩,
        ⟨⟨false,62061⟩,⟨false,62666⟩⟩, ⟨⟨true,6949⟩,⟨true,6711⟩⟩,
        ⟨⟨false,667⟩,⟨false,868⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6108131006544⟩,⟨false,6110431179966⟩⟩,
        ⟨⟨true,514893150429⟩,⟨true,514269296289⟩⟩,
        ⟨⟨false,48256419426⟩,⟨false,48350207958⟩⟩, ⟨⟨true,4781560841⟩,⟨true,4768753278⟩⟩,
        ⟨⟨false,486468504⟩,⟨false,488151519⟩⟩, ⟨⟨true,50941669⟩,⟨true,50724867⟩⟩,
        ⟨⟨false,5375348⟩,⟨false,5403049⟩⟩, ⟨⟨true,580362⟩,⟨true,576730⟩⟩,
        ⟨⟨false,62439⟩,⟨false,63046⟩⟩, ⟨⟨true,6993⟩,⟨true,6752⟩⟩,
        ⟨⟨false,674⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6300159217961⟩,⟨false,6302502538171⟩⟩, [
        ⟨⟨false,6276041888094⟩,⟨false,6278396222073⟩⟩,
        ⟨⟨true,510204561226⟩,⟨true,509568381643⟩⟩,
        ⟨⟨false,48055361573⟩,⟨false,48149177686⟩⟩, ⟨⟨true,4755318491⟩,⟨true,4742553117⟩⟩,
        ⟨⟨false,483805316⟩,⟨false,485480810⟩⟩, ⟨⟨true,50652257⟩,⟨true,50436511⟩⟩,
        ⟨⟨false,5344142⟩,⟨false,5371747⟩⟩, ⟨⟨true,576951⟩,⟨true,573290⟩⟩,
        ⟨⟨false,62045⟩,⟨false,62698⟩⟩, ⟨⟨true,6966⟩,⟨true,6680⟩⟩,
        ⟨⟨false,651⟩,⟨false,900⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6300159217961⟩,⟨false,6302502538171⟩⟩,
        ⟨⟨true,512585825738⟩,⟨true,511948710666⟩⟩,
        ⟨⟨false,48298205503⟩,⟨false,48392318517⟩⟩, ⟨⟨true,4780688839⟩,⟨true,4767871167⟩⟩,
        ⟨⟨false,486488149⟩,⟨false,488171521⟩⟩, ⟨⟨true,50941223⟩,⟨true,50724369⟩⟩,
        ⟨⟨false,5375339⟩,⟨false,5403089⟩⟩, ⟨⟨true,580379⟩,⟨true,576699⟩⟩,
        ⟨⟨false,62423⟩,⟨false,63078⟩⟩, ⟨⟨true,7010⟩,⟨true,6721⟩⟩,
        ⟨⟨false,658⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6387620266472⟩,⟨false,6389992365834⟩⟩, [
        ⟨⟨false,6363421527942⟩,⟨false,6365804853938⟩⟩,
        ⟨⟨true,506514987260⟩,⟨true,505872779846⟩⟩,
        ⟨⟨false,48217642366⟩,⟨false,48311929931⟩⟩, ⟨⟨true,4747901935⟩,⟨true,4735106628⟩⟩,
        ⟨⟨false,484156033⟩,⟨false,485833531⟩⟩, ⟨⟨true,50635186⟩,⟨true,50419282⟩⟩,
        ⟨⟨false,5344970⟩,⟨false,5372632⟩⟩, ⟨⟨true,576932⟩,⟨true,573222⟩⟩,
        ⟨⟨false,62029⟩,⟨false,62730⟩⟩, ⟨⟨true,6982⟩,⟨true,6648⟩⟩,
        ⟨⟨false,635⟩,⟨false,932⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6387620266472⟩,⟨false,6389992365834⟩⟩,
        ⟨⟨true,508892531629⟩,⟨true,508249393214⟩⟩,
        ⟨⟨false,48460662306⟩,⟨false,48555246683⟩⟩, ⟨⟨true,4773263704⟩,⟨true,4760416090⟩⟩,
        ⟨⟨false,486839294⟩,⟨false,488524674⟩⟩, ⟨⟨true,50924130⟩,⟨true,50707115⟩⟩,
        ⟨⟨false,5376169⟩,⟨false,5403976⟩⟩, ⟨⟨true,580360⟩,⟨true,576631⟩⟩,
        ⟨⟨false,62407⟩,⟨false,63110⟩⟩, ⟨⟨true,7026⟩,⟨true,6689⟩⟩,
        ⟨⟨false,642⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6426151617793⟩,⟨false,6428540491054⟩⟩, [
        ⟨⟨false,6401849587855⟩,⟨false,6404249834587⟩⟩,
        ⟨⟨true,503721413021⟩,⟨true,503076347718⟩⟩,
        ⟨⟨false,48423592275⟩,⟨false,48518266841⟩⟩, ⟨⟨true,4732503116⟩,⟨true,4719667232⟩⟩,
        ⟨⟨false,485323324⟩,⟨false,487004730⟩⟩, ⟨⟨true,50545551⟩,⟨true,50329234⟩⟩,
        ⟨⟨false,5351922⟩,⟨false,5379663⟩⟩, ⟨⟨true,576407⟩,⟨true,572645⟩⟩,
        ⟨⟨false,62048⟩,⟨false,62797⟩⟩, ⟨⟨true,6998⟩,⟨true,6616⟩⟩,
        ⟨⟨false,619⟩,⟨false,964⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6426151617793⟩,⟨false,6428540491054⟩⟩,
        ⟨⟨true,506091234491⟩,⟨true,505445242407⟩⟩,
        ⟨⟨false,48667197657⟩,⟨false,48762169147⟩⟩, ⟨⟨true,4757819912⟩,⟨true,4744931691⟩⟩,
        ⟨⟨false,488010086⟩,⟨false,489699374⟩⟩, ⟨⟨true,50834220⟩,⟨true,50616793⟩⟩,
        ⟨⟨false,5383141⟩,⟨false,5411026⟩⟩, ⟨⟨true,579833⟩,⟨true,576052⟩⟩,
        ⟨⟨false,62426⟩,⟨false,63177⟩⟩, ⟨⟨true,7042⟩,⟨true,6657⟩⟩,
        ⟨⟨false,626⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6442571257153⟩,⟨false,6444969055044⟩⟩, [
        ⟨⟨false,6418180931379⟩,⟨false,6420590174474⟩⟩,
        ⟨⟨true,502032457800⟩,⟨true,501385822624⟩⟩,
        ⟨⟨false,48599496110⟩,⟨false,48694425207⟩⟩, ⟨⟨true,4714052129⟩,⟨true,4701178521⟩⟩,
        ⟨⟨false,487272559⟩,⟨false,488959034⟩⟩, ⟨⟨true,50338181⟩,⟨true,50121196⟩⟩,
        ⟨⟨false,5374116⟩,⟨false,5401980⟩⟩, ⟨⟨true,574035⟩,⟨true,570214⟩⟩,
        ⟨⟨false,62284⟩,⟨false,63081⟩⟩, ⟨⟨true,6994⟩,⟨true,6564⟩⟩,
        ⟨⟨false,603⟩,⟨false,996⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6442571257153⟩,⟨false,6444969055044⟩⟩,
        ⟨⟨true,504393016825⟩,⟨true,503745457894⟩⟩,
        ⟨⟨false,48844079976⟩,⟨false,48939306368⟩⟩, ⟨⟨true,4739264814⟩,⟨true,4726338785⟩⟩,
        ⟨⟨false,489970473⟩,⟨false,491664848⟩⟩, ⟨⟨true,50625646⟩,⟨true,50407551⟩⟩,
        ⟨⟨false,5405463⟩,⟨false,5433476⟩⟩, ⟨⟨true,577447⟩,⟨true,573607⟩⟩,
        ⟨⟨false,62662⟩,⟨false,63464⟩⟩, ⟨⟨true,7038⟩,⟨true,6605⟩⟩,
        ⟨⟨false,610⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,803489266452⟩,⟨false,814061493642⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,803489266452⟩,⟨false,814061493642⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z90B0
