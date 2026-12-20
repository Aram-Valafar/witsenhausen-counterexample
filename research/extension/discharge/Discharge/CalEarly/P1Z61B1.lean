import Discharge.CalEarly.P1Z61D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z61B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z61D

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

private def midA : Iv := ⟨⟨false,7401291297049⟩,⟨false,7402922028517⟩⟩
private def halfA : Iv := ⟨⟨false,3667670715345⟩,⟨false,3667690535694⟩⟩
private def midB : Iv := ⟨⟨false,14869745714874⟩,⟨false,14871435277950⟩⟩
private def halfB : Iv := ⟨⟨false,3800783702475⟩,⟨false,3800822713743⟩⟩
private def midDiff : Iv := ⟨⟨true,7468513249434⟩,⟨true,7468454417822⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709890411501⟩,⟨true,3709857334502⟩⟩,
    ⟨⟨false,128646727608⟩,⟨false,128646773164⟩⟩, ⟨⟨false,444194871⟩,⟨false,444286886⟩⟩,
    ⟨⟨true,20154312⟩,⟨true,20153290⟩⟩, ⟨⟨true,492036⟩,⟨true,491944⟩⟩,
    ⟨⟨false,23621⟩,⟨false,23629⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709858003329⟩,⟨false,3709889756501⟩⟩,
    ⟨⟨false,129441216327⟩,⟨false,129441566954⟩⟩, ⟨⟨false,827091692⟩,⟨false,827171386⟩⟩,
    ⟨⟨true,15630029⟩,⟨true,15629190⟩⟩, ⟨⟨true,779019⟩,⟨true,778961⟩⟩,
    ⟨⟨false,14844⟩,⟨false,14849⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,950127271546⟩,⟨false,950284699177⟩⟩, [
        ⟨⟨false,946235427362⟩,⟨false,946396623169⟩⟩,
        ⟨⟨true,84276933066⟩,⟨true,84225829008⟩⟩, ⟨⟨false,7756861019⟩,⟨false,7766997254⟩⟩,
        ⟨⟨true,737904780⟩,⟨true,736272343⟩⟩, ⟨⟨false,71725388⟩,⟨false,71963776⟩⟩,
        ⟨⟨true,7174964⟩,⟨true,7141925⟩⟩, ⟨⟨false,724205⟩,⟨false,728674⟩⟩,
        ⟨⟨true,75157⟩,⟨true,74536⟩⟩, ⟨⟨false,7756⟩,⟨false,7865⟩⟩, ⟨⟨true,851⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,950127271546⟩,⟨false,950284699177⟩⟩,
        ⟨⟨true,84646531532⟩,⟨true,84595111722⟩⟩, ⟨⟨false,7792839728⟩,⟨false,7803045041⟩⟩,
        ⟨⟨true,741499031⟩,⟨true,739855276⟩⟩, ⟨⟨false,72088751⟩,⟨false,72328807⟩⟩,
        ⟨⟨true,7212607⟩,⟨true,7179334⟩⟩, ⟨⟨false,728106⟩,⟨false,732602⟩⟩,
        ⟨⟨true,75572⟩,⟨true,74951⟩⟩, ⟨⟨false,7801⟩,⟨false,7909⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1629985112785⟩,⟨false,1630189233058⟩⟩, [
        ⟨⟨false,1625661376660⟩,⟨false,1625868870916⟩⟩,
        ⟨⟨true,105694624979⟩,⟨true,105611155549⟩⟩, ⟨⟨false,8618809598⟩,⟨false,8632485279⟩⟩,
        ⟨⟨true,776753819⟩,⟨true,774847831⟩⟩, ⟨⟨false,73554068⟩,⟨false,73812431⟩⟩,
        ⟨⟨true,7266306⟩,⟨true,7231825⟩⟩, ⟨⟨false,728721⟩,⟨false,733326⟩⟩,
        ⟨⟨true,75420⟩,⟨true,74750⟩⟩, ⟨⟨false,7749⟩,⟨false,7906⟩⟩, ⟨⟨true,883⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1629985112785⟩,⟨false,1630189233058⟩⟩,
        ⟨⟨true,106083627948⟩,⟨true,105999768665⟩⟩, ⟨⟨false,8655704825⟩,⟨false,8669456360⟩⟩,
        ⟨⟨true,780393673⟩,⟨true,778475838⟩⟩, ⟨⟨false,73919707⟩,⟨false,74179776⟩⟩,
        ⟨⟨true,7304066⟩,⟨true,7269350⟩⟩, ⟨⟨false,732627⟩,⟨false,737260⟩⟩,
        ⟨⟨true,75835⟩,⟨true,75166⟩⟩, ⟨⟨false,7794⟩,⟨false,7950⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2065641999445⟩,⟨false,2065887109489⟩⟩, [
        ⟨⟨false,2061104358530⟩,⟨false,2061352932611⟩⟩,
        ⟨⟨true,94182341602⟩,⟨true,94077016815⟩⟩, ⟨⟨false,9045656082⟩,⟨false,9060662484⟩⟩,
        ⟨⟨true,758639551⟩,⟨true,756630531⟩⟩, ⟨⟨false,74380924⟩,⟨false,74646848⟩⟩,
        ⟨⟨true,7226830⟩,⟨true,7191780⟩⟩, ⟨⟨false,730646⟩,⟨false,735328⟩⟩,
        ⟨⟨true,75342⟩,⟨true,74624⟩⟩, ⟨⟨false,7736⟩,⟨false,7941⟩⟩, ⟨⟨true,899⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2065641999445⟩,⟨false,2065887109489⟩⟩,
        ⟨⟨true,94562239186⟩,⟨true,94456559604⟩⟩, ⟨⟨false,9082965909⟩,⟨false,9098050092⟩⟩,
        ⟨⟨true,762259591⟩,⟨true,760238567⟩⟩, ⟨⟨false,74747537⟩,⟨false,75015181⟩⟩,
        ⟨⟨true,7264539⟩,⟨true,7229253⟩⟩, ⟨⟨false,734556⟩,⟨false,739265⟩⟩,
        ⟨⟨true,75757⟩,⟨true,75040⟩⟩, ⟨⟨false,7781⟩,⟨false,7985⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315653589665⟩,⟨false,2315957891898⟩⟩, [
        ⟨⟨false,2310182742944⟩,⟨false,2310491161540⟩⟩,
        ⟨⟨true,73066153305⟩,⟨true,72945759221⟩⟩, ⟨⟨false,10906437796⟩,⟨false,10923363526⟩⟩,
        ⟨⟨true,588675381⟩,⟨true,586423935⟩⟩, ⟨⟨false,90408728⟩,⟨false,90711573⟩⟩,
        ⟨⟨true,5672850⟩,⟨true,5632473⟩⟩, ⟨⟨false,884888⟩,⟨false,890331⟩⟩,
        ⟨⟨true,59742⟩,⟨true,58894⟩⟩, ⟨⟨false,9324⟩,⟨false,9582⟩⟩, ⟨⟨true,756⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2315653589665⟩,⟨false,2315957891898⟩⟩,
        ⟨⟨true,73360797221⟩,⟨true,73240080513⟩⟩, ⟨⟨false,10951792474⟩,⟨false,10968791268⟩⟩,
        ⟨⟨true,591515544⟩,⟨true,589251286⟩⟩, ⟨⟨false,90852749⟩,⟨false,91157524⟩⟩,
        ⟨⟨true,5702723⟩,⟨true,5662075⟩⟩, ⟨⟨false,889603⟩,⟨false,895081⟩⟩,
        ⟨⟨true,60073⟩,⟨true,59225⟩⟩, ⟨⟨false,9378⟩,⟨false,9635⟩⟩, ⟨⟨true,758⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1990226244004⟩,⟨false,1990884966049⟩⟩, [
        ⟨⟨false,1981608032635⟩,⟨false,1982262409635⟩⟩,
        ⟨⟨true,181847167399⟩,⟨true,181671501854⟩⟩,
        ⟨⟨false,17183385315⟩,⟨false,17214818185⟩⟩, ⟨⟨true,1674688163⟩,⟨true,1669851276⟩⟩,
        ⟨⟨false,166032712⟩,⟨false,166723539⟩⟩, ⟨⟨true,16921594⟩,⟨true,16826951⟩⟩,
        ⟨⟨false,1732527⟩,⟨false,1745190⟩⟩, ⟨⟨true,182409⟩,⟨true,180714⟩⟩,
        ⟨⟨false,19043⟩,⟨false,19293⟩⟩, ⟨⟨true,2076⟩,⟨true,2006⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1990226244004⟩,⟨false,1990884966049⟩⟩,
        ⟨⟨true,182686057974⟩,⟨true,182509106883⟩⟩,
        ⟨⟨false,17266677878⟩,⟨false,17298339221⟩⟩, ⟨⟨true,1683165473⟩,⟨true,1678293707⟩⟩,
        ⟨⟨false,166902060⟩,⟨false,167597846⟩⟩, ⟨⟨true,17012971⟩,⟨true,16917647⟩⟩,
        ⟨⟨false,1742090⟩,⟨false,1754849⟩⟩, ⟨⟨true,183440⟩,⟨true,181727⟩⟩,
        ⟨⟨false,19151⟩,⟨false,19400⟩⟩, ⟨⟨true,2088⟩,⟨true,2020⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2877759350321⟩,⟨false,2878667115125⟩⟩, [
        ⟨⟨false,2868501081114⟩,⟨false,2869403366508⟩⟩,
        ⟨⟨true,212237678309⟩,⟨true,211997242389⟩⟩,
        ⟨⟨false,18460760328⟩,⟨false,18498505963⟩⟩, ⟨⟨true,1734069119⟩,⟨true,1728745085⟩⟩,
        ⟨⟨false,168888736⟩,⟨false,169615201⟩⟩, ⟨⟨true,17067210⟩,⟨true,16970007⟩⟩,
        ⟨⟨false,1739841⟩,⟨false,1752716⟩⟩, ⟨⟨true,182826⟩,⟨true,181078⟩⟩,
        ⟨⟨false,19044⟩,⟨false,19342⟩⟩, ⟨⟨true,2108⟩,⟨true,1990⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2877759350321⟩,⟨false,2878667115125⟩⟩,
        ⟨⟨true,213106227677⟩,⟨true,212864362074⟩⟩,
        ⟨⟨false,18545484507⟩,⟨false,18583471073⟩⟩, ⟨⟨true,1742619122⟩,⟨true,1737259254⟩⟩,
        ⟨⟨false,169761760⟩,⟨false,170493254⟩⟩, ⟨⟨true,17158781⟩,⟨true,17060897⟩⟩,
        ⟨⟨false,1749414⟩,⟨false,1762384⟩⟩, ⟨⟨true,183857⟩,⟨true,182092⟩⟩,
        ⟨⟨false,19152⟩,⟨false,19449⟩⟩, ⟨⟨true,2120⟩,⟨true,2004⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3229352900175⟩,⟨false,3230379323855⟩⟩, [
        ⟨⟨false,3219944480398⟩,⟨false,3220965592377⟩⟩,
        ⟨⟨true,203803881400⟩,⟨true,203541069633⟩⟩,
        ⟨⟨false,18760253061⟩,⟨false,18799000055⟩⟩, ⟨⟨true,1721666821⟩,⟨true,1716276988⟩⟩,
        ⟨⟨false,169446352⟩,⟨false,170177652⟩⟩, ⟨⟨true,17040849⟩,⟨true,16943268⟩⟩,
        ⟨⟨false,1741114⟩,⟨false,1754053⟩⟩, ⟨⟨true,182780⟩,⟨true,180984⟩⟩,
        ⟨⟨false,19029⟩,⟨false,19375⟩⟩, ⟨⟨true,2124⟩,⟨true,1958⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3229352900175⟩,⟨false,3230379323855⟩⟩,
        ⟨⟨true,204666199468⟩,⟨true,204401978790⟩⟩,
        ⟨⟨false,18845257763⟩,⟨false,18884244997⟩⟩, ⟨⟨true,1730203585⟩,⟨true,1724777834⟩⟩,
        ⟨⟨false,170320028⟩,⟨false,171056356⟩⟩, ⟨⟨true,17132387⟩,⟨true,17034125⟩⟩,
        ⟨⟨false,1750690⟩,⟨false,1763721⟩⟩, ⟨⟨true,183811⟩,⟨true,181998⟩⟩,
        ⟨⟨false,19137⟩,⟨false,19482⟩⟩, ⟨⟨true,2136⟩,⟨true,1972⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3353078044658⟩,⟨false,3354171186801⟩⟩, [
        ⟨⟨false,3343226491991⟩,⟨false,3344314710151⟩⟩,
        ⟨⟨true,193572006418⟩,⟨true,193301779174⟩⟩,
        ⟨⟨false,19643724408⟩,⟨false,19683593630⟩⟩, ⟨⟨true,1642408973⟩,⟨true,1636894071⟩⟩,
        ⟨⟨false,176809712⟩,⟨false,177556298⟩⟩, ⟨⟨true,16335350⟩,⟨true,16235594⟩⟩,
        ⟨⟨false,1810522⟩,⟨false,1823789⟩⟩, ⟨⟨true,175811⟩,⟨true,173939⟩⟩,
        ⟨⟨false,19723⟩,⟨false,20119⟩⟩, ⟨⟨true,2072⟩,⟨true,1858⟩⟩,
        ⟨⟨false,149⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3353078044658⟩,⟨false,3354171186801⟩⟩,
        ⟨⟨true,194394573003⟩,⟨true,194122942506⟩⟩,
        ⟨⟨false,19732423576⟩,⟨false,19772532528⟩⟩, ⟨⟨true,1650591551⟩,⟨true,1645040761⟩⟩,
        ⟨⟨false,177718243⟩,⟨false,178469897⟩⟩, ⟨⟨true,16423381⟩,⟨true,16322933⟩⟩,
        ⟨⟨false,1820457⟩,⟨false,1833818⟩⟩, ⟨⟨true,176803⟩,⟨true,174916⟩⟩,
        ⟨⟨false,19837⟩,⟨false,20230⟩⟩, ⟨⟨true,2084⟩,⟨true,1872⟩⟩,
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
        (hz : (⟨⟨false,592705486848⟩,⟨false,601295421440⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,592705486848⟩,⟨false,601295421440⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z61B1
