import Discharge.CalEarly.P1Z63D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z63B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z63D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7407814274505⟩,⟨false,7409445040601⟩⟩
private def halfA : Iv := ⟨⟨false,3667750022567⟩,⟨false,3667769860371⟩⟩
private def midB : Iv := ⟨⟨false,14876504066426⟩,⟨false,14878193697825⟩⟩
private def halfB : Iv := ⟨⟨false,3800939769350⟩,⟨false,3800978796859⟩⟩
private def midDiff : Iv := ⟨⟨true,7468748657226⟩,⟨true,7468689791918⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710017472934⟩,⟨true,3709984302131⟩⟩,
    ⟨⟨false,128646909874⟩,⟨false,128646955574⟩⟩, ⟨⟨false,444561159⟩,⟨false,444653187⟩⟩,
    ⟨⟨true,20150252⟩,⟨true,20149231⟩⟩, ⟨⟨true,492375⟩,⟨true,492283⟩⟩,
    ⟨⟨false,23613⟩,⟨false,23620⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709985009427⟩,⟨false,3710016779463⟩⟩,
    ⟨⟨false,129442619282⟩,⟨false,129442970283⟩⟩, ⟨⟨false,827409477⟩,⟨false,827489177⟩⟩,
    ⟨⟨true,15626784⟩,⟨true,15625945⟩⟩, ⟨⟨true,779224⟩,⟨true,779168⟩⟩,
    ⟨⟨false,14838⟩,⟨false,14843⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950708901043⟩,⟨false,950866382743⟩⟩, [
        ⟨⟨false,946814512411⟩,⟨false,946975764384⟩⟩,
        ⟨⟨true,84330418816⟩,⟨true,84279180425⟩⟩, ⟨⟨false,7761923460⟩,⟨false,7772083773⟩⟩,
        ⟨⟨true,738400972⟩,⟨true,736765065⟩⟩, ⟨⟨false,71774386⟩,⟨false,72013238⟩⟩,
        ⟨⟨true,7179984⟩,⟨true,7146881⟩⟩, ⟨⟨false,724715⟩,⟨false,729190⟩⟩,
        ⟨⟨true,75210⟩,⟨true,74592⟩⟩, ⟨⟨false,7762⟩,⟨false,7869⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,950708901043⟩,⟨false,950866382743⟩⟩,
        ⟨⟨true,84700265179⟩,⟨true,84648710951⟩⟩, ⟨⟨false,7797926815⟩,⟨false,7808156276⟩⟩,
        ⟨⟨true,741997738⟩,⟨true,740350492⟩⟩, ⟨⟨false,72138007⟩,⟨false,72378525⟩⟩,
        ⟨⟨true,7217652⟩,⟨true,7184322⟩⟩, ⟨⟨false,728618⟩,⟨false,733121⟩⟩,
        ⟨⟨true,75626⟩,⟨true,75001⟩⟩, ⟨⟨false,7805⟩,⟨false,7915⟩⟩, ⟨⟨true,857⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1630712922489⟩,⟨false,1630917181903⟩⟩, [
        ⟨⟨false,1626386506261⟩,⟨false,1626594134465⟩⟩,
        ⟨⟨true,105754280509⟩,⟨true,105670598698⟩⟩, ⟨⟨false,8624147759⟩,⟨false,8637852898⟩⟩,
        ⟨⟨true,777263563⟩,⟨true,775353751⟩⟩, ⟨⟨false,73603722⟩,⟨false,73862572⟩⟩,
        ⟨⟨true,7271361⟩,⟨true,7236813⟩⟩, ⟨⟨false,729231⟩,⟨false,733843⟩⟩,
        ⟨⟨true,75473⟩,⟨true,74806⟩⟩, ⟨⟨false,7755⟩,⟨false,7910⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1630712922489⟩,⟨false,1630917181903⟩⟩,
        ⟨⟨true,106143538064⟩,⟨true,106059466325⟩⟩, ⟨⟨false,8661067965⟩,⟨false,8674849032⟩⟩,
        ⟨⟨true,780905951⟩,⟨true,778984267⟩⟩, ⟨⟨false,73969618⟩,⟨false,74230173⟩⟩,
        ⟨⟨true,7309147⟩,⟨true,7274371⟩⟩, ⟨⟨false,733141⟩,⟨false,737780⟩⟩,
        ⟨⟨true,75889⟩,⟨true,75216⟩⟩, ⟨⟨false,7798⟩,⟨false,7956⟩⟩, ⟨⟨true,889⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2066288496015⟩,⟨false,2066533796083⟩⟩, [
        ⟨⟨false,2061748240606⟩,⟨false,2061997000611⟩⟩,
        ⟨⟨true,94245128673⟩,⟨true,94139552862⟩⟩, ⟨⟨false,9050861265⟩,⟨false,9065898596⟩⟩,
        ⟨⟨true,759155389⟩,⟨true,757142475⟩⟩, ⟨⟨false,74430284⟩,⟨false,74696700⟩⟩,
        ⟨⟨true,7231899⟩,⟨true,7196781⟩⟩, ⟨⟨false,731156⟩,⟨false,735845⟩⟩,
        ⟨⟨true,75395⟩,⟨true,74680⟩⟩, ⟨⟨false,7742⟩,⟨false,7945⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2066288496015⟩,⟨false,2066533796083⟩⟩,
        ⟨⟨true,94625283871⟩,⟨true,94519353195⟩⟩, ⟨⟨false,9088195932⟩,⟨false,9103311103⟩⟩,
        ⟨⟨true,762777970⟩,⟨true,760753028⟩⟩, ⟨⟨false,74797158⟩,⟨false,75065290⟩⟩,
        ⟨⟨true,7269636⟩,⟨true,7234290⟩⟩, ⟨⟨false,735069⟩,⟨false,739784⟩⟩,
        ⟨⟨true,75811⟩,⟨true,75090⟩⟩, ⟨⟨false,7785⟩,⟨false,7991⟩⟩, ⟨⟨true,905⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316151855232⟩,⟨false,2316456356458⟩⟩, [
        ⟨⟨false,2310678985214⟩,⟨false,2310987600304⟩⟩,
        ⟨⟨true,73141923371⟩,⟨true,73021264750⟩⟩, ⟨⟨false,10910460228⟩,⟨false,10927419752⟩⟩,
        ⟨⟨true,589302362⟩,⟨true,587046715⟩⟩, ⟨⟨false,90447360⟩,⟨false,90750721⟩⟩,
        ⟨⟨true,5678979⟩,⟨true,5638532⟩⟩, ⟨⟨false,885291⟩,⟨false,890742⟩⟩,
        ⟨⟨true,59805⟩,⟨true,58962⟩⟩, ⟨⟨false,9329⟩,⟨false,9584⟩⟩, ⟨⟨true,758⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2316151855232⟩,⟨false,2316456356458⟩⟩,
        ⟨⟨true,73436880508⟩,⟨true,73315899231⟩⟩, ⟨⟨false,10955834364⟩,⟨false,10972867030⟩⟩,
        ⟨⟨true,592145599⟩,⟨true,589877109⟩⟩, ⟨⟨false,90891584⟩,⟨false,91196877⟩⟩,
        ⟨⟨true,5708885⟩,⟨true,5668177⟩⟩, ⟨⟨false,890010⟩,⟨false,895493⟩⟩,
        ⟨⟨true,60136⟩,⟨true,59286⟩⟩, ⟨⟨false,9380⟩,⟨false,9640⟩⟩, ⟨⟨true,760⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1991642323580⟩,⟨false,1992302019805⟩⟩, [
        ⟨⟨false,1983017442922⟩,⟨false,1983672788769⟩⟩,
        ⟨⟨true,181982520910⟩,⟨true,181806615806⟩⟩,
        ⟨⟨false,17196674646⟩,⟨false,17228147700⟩⟩, ⟨⟨true,1676030099⟩,⟨true,1671187276⟩⟩,
        ⟨⟨false,166169512⟩,⟨false,166861166⟩⟩, ⟨⟨true,16935930⟩,⟨true,16841176⟩⟩,
        ⟨⟨false,1734024⟩,⟨false,1746702⟩⟩, ⟨⟨true,182568⟩,⟨true,180872⟩⟩,
        ⟨⟨false,19057⟩,⟨false,19310⟩⟩, ⟨⟨true,2078⟩,⟨true,2008⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1991642323580⟩,⟨false,1992302019805⟩⟩,
        ⟨⟨true,182822083498⟩,⟨true,182644891381⟩⟩,
        ⟨⟨false,17280035878⟩,⟨false,17311737660⟩⟩, ⟨⟨true,1684514588⟩,⟨true,1679636848⟩⟩,
        ⟨⟨false,167039614⟩,⟨false,167736231⟩⟩, ⟨⟨true,17027388⟩,⟨true,16931951⟩⟩,
        ⟨⟨false,1743600⟩,⟨false,1756367⟩⟩, ⟨⟨true,183601⟩,⟨true,181889⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19418⟩⟩, ⟨⟨true,2090⟩,⟨true,2023⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2879408597166⟩,⟨false,2880317649021⟩⟩, [
        ⟨⟨false,2870143410749⟩,⟨false,2871046977402⟩⟩,
        ⟨⟨true,212383449042⟩,⟨true,212142717006⟩⟩,
        ⟨⟨false,18474543334⟩,⟨false,18512333721⟩⟩, ⟨⟨true,1735436042⟩,⟨true,1730105733⟩⟩,
        ⟨⟨false,169026805⟩,⟨false,169754120⟩⟩, ⟨⟨true,17081615⟩,⟨true,16984300⟩⟩,
        ⟨⟨false,1741342⟩,⟨false,1754231⟩⟩, ⟨⟨true,182985⟩,⟨true,181236⟩⟩,
        ⟨⟨false,19058⟩,⟨false,19359⟩⟩, ⟨⟨true,2110⟩,⟨true,1992⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2879408597166⟩,⟨false,2880317649021⟩⟩,
        ⟨⟨true,213252682887⟩,⟨true,213010519615⟩⟩,
        ⟨⟨false,18559336824⟩,⟨false,18597368401⟩⟩, ⟨⟨true,1743993262⟩,⟨true,1738627075⟩⟩,
        ⟨⟨false,169900587⟩,⟨false,170632933⟩⟩, ⟨⟨true,17173268⟩,⟨true,17075265⟩⟩,
        ⟨⟨false,1750929⟩,⟨false,1763906⟩⟩, ⟨⟨true,184019⟩,⟨true,182254⟩⟩,
        ⟨⟨false,19168⟩,⟨false,19467⟩⟩, ⟨⟨true,2122⟩,⟨true,2007⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3230933388641⟩,⟨false,3231961185743⟩⟩, [
        ⟨⟨false,3221518100100⟩,⟨false,3222540579902⟩⟩,
        ⟨⟨true,203952064456⟩,⟨true,203688950730⟩⟩,
        ⟨⟨false,18773938972⟩,⟨false,18812730840⟩⟩, ⟨⟨true,1723038004⟩,⟨true,1717641914⟩⟩,
        ⟨⟨false,169584224⟩,⟨false,170316368⟩⟩, ⟨⟨true,17055263⟩,⟨true,16957570⟩⟩,
        ⟨⟨false,1742614⟩,⟨false,1755567⟩⟩, ⟨⟨true,182939⟩,⟨true,181142⟩⟩,
        ⟨⟨false,19043⟩,⟨false,19392⟩⟩, ⟨⟨true,2126⟩,⟨true,1960⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3230933388641⟩,⟨false,3231961185743⟩⟩,
        ⟨⟨true,204815069145⟩,⟨true,204550544942⟩⟩,
        ⟨⟨false,18859012884⟩,⟨false,18898045257⟩⟩, ⟨⟨true,1731581992⟩,⟨true,1726149934⟩⟩,
        ⟨⟨false,170458656⟩,⟨false,171195838⟩⟩, ⟨⟨true,17146883⟩,⟨true,17048501⟩⟩,
        ⟨⟨false,1752204⟩,⟨false,1765243⟩⟩, ⟨⟨true,183973⟩,⟨true,182160⟩⟩,
        ⟨⟨false,19153⟩,⟨false,19500⟩⟩, ⟨⟨true,2138⟩,⟨true,1975⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3354576464018⟩,⟨false,3355670981852⟩⟩, [
        ⟨⟨false,3344718350047⟩,⟨false,3345807938254⟩⟩,
        ⟨⟨true,193727136087⟩,⟨true,193456609922⟩⟩,
        ⟨⟨false,19656796907⟩,⟨false,19696710726⟩⟩, ⟨⟨true,1643836266⟩,⟨true,1638315129⟩⟩,
        ⟨⟨false,176942289⟩,⟨false,177689717⟩⟩, ⟨⟨true,16350279⟩,⟨true,16250414⟩⟩,
        ⟨⟨false,1811970⟩,⟨false,1825252⟩⟩, ⟨⟨true,175975⟩,⟨true,174105⟩⟩,
        ⟨⟨false,19736⟩,⟨false,20134⟩⟩, ⟨⟨true,2074⟩,⟨true,1860⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3354576464018⟩,⟨false,3355670981852⟩⟩,
        ⟨⟨true,194550417322⟩,⟨true,194278486529⟩⟩,
        ⟨⟨false,19745562626⟩,⟨false,19785716450⟩⟩, ⟨⟨true,1652026327⟩,⟨true,1646469250⟩⟩,
        ⟨⟨false,177851551⟩,⟨false,178604054⟩⟩, ⟨⟨true,16438394⟩,⟨true,16337828⟩⟩,
        ⟨⟨false,1821921⟩,⟨false,1835289⟩⟩, ⟨⟨true,176970⟩,⟨true,175081⟩⟩,
        ⟨⟨false,19851⟩,⟨false,20248⟩⟩, ⟨⟨true,2086⟩,⟨true,1875⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,627065225216⟩,⟨false,635655159808⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,627065225216⟩,⟨false,635655159808⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z63B1
