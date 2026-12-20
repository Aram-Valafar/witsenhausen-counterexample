import Discharge.CalEarly.P1Z59D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z59B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z59D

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

private def midA : Iv := ⟨⟨false,7393137769961⟩,⟨false,7394768458143⟩⟩
private def halfA : Iv := ⟨⟨false,3667571679451⟩,⟨false,3667591477981⟩⟩
private def midB : Iv := ⟨⟨false,14861298159259⟩,⟨false,14862987636932⟩⟩
private def halfB : Iv := ⟨⟨false,3800588709843⟩,⟨false,3800627700811⟩⟩
private def midDiff : Iv := ⟨⟨true,7468219178790⟩,⟨true,7468160389296⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709731685813⟩,⟨true,3709698712253⟩⟩,
    ⟨⟨false,128646500602⟩,⟨false,128646545977⟩⟩, ⟨⟨false,443736940⟩,⟨false,443828940⟩⟩,
    ⟨⟨true,20159386⟩,⟨true,20158365⟩⟩, ⟨⟨true,491613⟩,⟨true,491521⟩⟩,
    ⟨⟨false,23632⟩,⟨false,23640⟩⟩, ⟨⟨false,537⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709699346807⟩,⟨false,3709731065085⟩⟩,
    ⟨⟨false,129439464737⟩,⟨false,129439814897⟩⟩, ⟨⟨false,826694425⟩,⟨false,826774109⟩⟩,
    ⟨⟨true,15634089⟩,⟨true,15633250⟩⟩, ⟨⟨true,778762⟩,⟨true,778704⟩⟩,
    ⟨⟨false,14851⟩,⟨false,14855⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949400814812⟩,⟨false,949558174848⟩⟩, [
        ⟨⟨false,945514576909⟩,⟨false,945675702860⟩⟩,
        ⟨⟨true,84183075716⟩,⟨true,84132131196⟩⟩, ⟨⟨false,7745702800⟩,⟨false,7755808194⟩⟩,
        ⟨⟨true,736615749⟩,⟨true,734988233⟩⟩, ⟨⟨false,71579522⟩,⟨false,71817178⟩⟩,
        ⟨⟨true,7158351⟩,⟨true,7125414⟩⟩, ⟨⟨false,722338⟩,⟨false,726786⟩⟩,
        ⟨⟨true,74941⟩,⟨true,74324⟩⟩, ⟨⟨false,7729⟩,⟨false,7839⟩⟩, ⟨⟨true,847⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,949400814812⟩,⟨false,949558174848⟩⟩,
        ⟨⟨true,84552028682⟩,⟨true,84500768689⟩⟩, ⟨⟨false,7781608231⟩,⟨false,7791782561⟩⟩,
        ⟨⟨true,740201682⟩,⟨true,738562874⟩⟩, ⟨⟨false,71941947⟩,⟨false,72181264⟩⟩,
        ⟨⟨true,7195886⟩,⟨true,7162717⟩⟩, ⟨⟨false,726227⟩,⟨false,730704⟩⟩,
        ⟨⟨true,75357⟩,⟨true,74735⟩⟩, ⟨⟨false,7773⟩,⟨false,7885⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1629076004227⟩,⟨false,1629279950725⟩⟩, [
        ⟨⟨false,1624758660870⟩,⟨false,1624965988129⟩⟩,
        ⟨⟨true,105573488450⟩,⟨true,105490268781⟩⟩, ⟨⟨false,8606074671⟩,⟨false,8619711485⟩⟩,
        ⟨⟨true,775373092⟩,⟨true,773472741⟩⟩, ⟨⟨false,73402942⟩,⟨false,73660512⟩⟩,
        ⟨⟨true,7249383⟩,⟨true,7215006⟩⟩, ⟨⟨false,726838⟩,⟨false,731419⟩⟩,
        ⟨⟨true,75203⟩,⟨true,74537⟩⟩, ⟨⟨false,7722⟩,⟨false,7880⟩⟩, ⟨⟨true,879⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1629076004227⟩,⟨false,1629279950725⟩⟩,
        ⟨⟨true,105961800168⟩,⟨true,105878191012⟩⟩, ⟨⟨false,8642893983⟩,⟨false,8656606490⟩⟩,
        ⟨⟨true,779004476⟩,⟨true,777092300⟩⟩, ⟨⟨false,73767633⟩,⟨false,74026904⟩⟩,
        ⟨⟨true,7287037⟩,⟨true,7252427⟩⟩, ⟨⟨false,730732⟩,⟨false,735343⟩⟩,
        ⟨⟨true,75620⟩,⟨true,74948⟩⟩, ⟨⟨false,7766⟩,⟨false,7926⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2064834551988⟩,⟨false,2065079424699⟩⟩, [
        ⟨⟨false,2060302888660⟩,⟨false,2060551231541⟩⟩,
        ⟨⟨true,94044737317⟩,⟨true,93939705081⟩⟩, ⟨⟨false,9033752116⟩,⟨false,9048718483⟩⟩,
        ⟨⟨true,757214245⟩,⟨true,755210817⟩⟩, ⟨⟨false,74232253⟩,⟨false,74497393⟩⟩,
        ⟨⟨true,7209768⟩,⟨true,7174821⟩⟩, ⟨⟨false,728773⟩,⟨false,733429⟩⟩,
        ⟨⟨true,75125⟩,⟨true,74410⟩⟩, ⟨⟨false,7709⟩,⟨false,7915⟩⟩, ⟨⟨true,895⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2064834551988⟩,⟨false,2065079424699⟩⟩,
        ⟨⟨true,94423921314⟩,⟨true,94318534682⟩⟩, ⟨⟨false,9070987258⟩,⟨false,9086031244⟩⟩,
        ⟨⟨true,760825747⟩,⟨true,758810333⟩⟩, ⟨⟨false,74597925⟩,⟨false,74864780⟩⟩,
        ⟨⟨true,7247371⟩,⟨true,7212194⟩⟩, ⟨⟨false,732669⟩,⟨false,737355⟩⟩,
        ⟨⟨true,75542⟩,⟨true,74821⟩⟩, ⟨⟨false,7753⟩,⟨false,7961⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315031540425⟩,⟨false,2315335594128⟩⟩, [
        ⟨⟨false,2309565321495⟩,⟨false,2309873496206⟩⟩,
        ⟨⟨true,72905172915⟩,⟨true,72785084669⟩⟩, ⟨⟨false,10897227737⟩,⟨false,10914111229⟩⟩,
        ⟨⟨true,586950287⟩,⟨true,584704618⟩⟩, ⟨⟨false,90293074⟩,⟨false,90595138⟩⟩,
        ⟨⟨true,5652154⟩,⟨true,5611873⟩⟩, ⟨⟨false,883414⟩,⟨false,888835⟩⟩,
        ⟨⟨true,59480⟩,⟨true,58636⟩⟩, ⟨⟨false,9303⟩,⟨false,9560⟩⟩, ⟨⟨true,751⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2315031540425⟩,⟨false,2315335594128⟩⟩,
        ⟨⟨true,73198952959⟩,⟨true,73078542448⟩⟩, ⟨⟨false,10942524286⟩,⟨false,10959480687⟩⟩,
        ⟨⟨true,589780085⟩,⟨true,587521618⟩⟩, ⟨⟨false,90736355⟩,⟨false,91040348⟩⟩,
        ⟨⟨true,5681893⟩,⟨true,5641354⟩⟩, ⟨⟨false,888121⟩,⟨false,893576⟩⟩,
        ⟨⟨true,59811⟩,⟨true,58961⟩⟩, ⟨⟨false,9357⟩,⟨false,9615⟩⟩, ⟨⟨true,756⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1988457886326⟩,⟨false,1989115392813⟩⟩, [
        ⟨⟨false,1979842764235⟩,⟨false,1980495928372⟩⟩,
        ⟨⟨true,181734784991⟩,⟨true,181559425285⟩⟩,
        ⟨⟨false,17177221119⟩,⟨false,17208609250⟩⟩, ⟨⟨true,1674496602⟩,⟨true,1669665071⟩⟩,
        ⟨⟨false,166054084⟩,⟨false,166744344⟩⟩, ⟨⟨true,16927685⟩,⟨true,16833092⟩⟩,
        ⟨⟨false,1733563⟩,⟨false,1746226⟩⟩, ⟨⟨true,182558⟩,⟨true,180864⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19312⟩⟩, ⟨⟨true,2080⟩,⟨true,2010⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1988457886326⟩,⟨false,1989115392813⟩⟩,
        ⟨⟨true,182573581381⟩,⟨true,182396937152⟩⟩,
        ⟨⟨false,17260524422⟩,⟨false,17292140896⟩⟩, ⟨⟨true,1682976979⟩,⟨true,1678110589⟩⟩,
        ⟨⟨false,166923951⟩,⟨false,167619175⟩⟩, ⟨⟨true,17019135⟩,⟨true,16923863⟩⟩,
        ⟨⟨false,1743138⟩,⟨false,1755893⟩⟩, ⟨⟨true,183591⟩,⟨true,181879⟩⟩,
        ⟨⟨false,19170⟩,⟨false,19423⟩⟩, ⟨⟨true,2090⟩,⟨true,2023⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2875699687710⟩,⟨false,2876605846278⟩⟩, [
        ⟨⟨false,2866443941854⟩,⟨false,2867344623633⟩⟩,
        ⟨⟨true,212137827988⟩,⟨true,211897772698⟩⟩,
        ⟨⟨false,18455728099⟩,⟨false,18493426244⟩⟩, ⟨⟨true,1733957378⟩,⟨true,1728638623⟩⟩,
        ⟨⟨false,168915322⟩,⟨false,169641241⟩⟩, ⟨⟨true,17073634⟩,⟨true,16976475⟩⟩,
        ⟨⟨false,1740898⟩,⟨false,1753772⟩⟩, ⟨⟨true,182977⟩,⟨true,181229⟩⟩,
        ⟨⟨false,19062⟩,⟨false,19361⟩⟩, ⟨⟨true,2112⟩,⟨true,1994⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2875699687710⟩,⟨false,2876605846278⟩⟩,
        ⟨⟨true,213006323141⟩,⟨true,212764839122⟩⟩,
        ⟨⟨false,18540465625⟩,⟨false,18578404590⟩⟩, ⟨⟨true,1742510614⟩,⟨true,1737156043⟩⟩,
        ⟨⟨false,169788875⟩,⟨false,170519827⟩⟩, ⟨⟨true,17165280⟩,⟨true,17067440⟩⟩,
        ⟨⟨false,1750484⟩,⟨false,1763451⟩⟩, ⟨⟨true,184011⟩,⟨true,182244⟩⟩,
        ⟨⟨false,19171⟩,⟨false,19472⟩⟩, ⟨⟨true,2122⟩,⟨true,2007⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3227379198557⟩,⟨false,3228403908053⟩⟩, [
        ⟨⟨false,3217973485506⟩,⟨false,3218992884989⟩⟩,
        ⟨⟨true,203711149602⟩,⟨true,203448727982⟩⟩,
        ⟨⟨false,18754855684⟩,⟨false,18793554439⟩⟩, ⟨⟨true,1721575646⟩,⟨true,1716191169⟩⟩,
        ⟨⟨false,169471755⟩,⟨false,170202502⟩⟩, ⟨⟨true,17047342⟩,⟨true,16949804⟩⟩,
        ⟨⟨false,1742167⟩,⟨false,1755105⟩⟩, ⟨⟨true,182931⟩,⟨true,181135⟩⟩,
        ⟨⟨false,19047⟩,⟨false,19394⟩⟩, ⟨⟨true,2128⟩,⟨true,1962⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3227379198557⟩,⟨false,3228403908053⟩⟩,
        ⟨⟨true,204573423775⟩,⟨true,204309594178⟩⟩,
        ⟨⟨false,18839873143⟩,⟨false,18878812022⟩⟩, ⟨⟨true,1730115675⟩,⟨true,1724695296⟩⟩,
        ⟨⟨false,170345956⟩,⟨false,171081739⟩⟩, ⟨⟨true,17138956⟩,⟨true,17040736⟩⟩,
        ⟨⟨false,1751754⟩,⟨false,1764786⟩⟩, ⟨⟨true,183965⟩,⟨true,182150⟩⟩,
        ⟨⟨false,19156⟩,⟨false,19505⟩⟩, ⟨⟨true,2138⟩,⟨true,1975⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3351206991619⟩,⟨false,3352298416724⟩⟩, [
        ⟨⟨false,3341358056731⟩,⟨false,3342444559381⟩⟩,
        ⟨⟨true,193474120700⟩,⟨true,193204280949⟩⟩,
        ⟨⟨false,19638505890⟩,⟨false,19678326527⟩⟩, ⟨⟨true,1642323899⟩,⟨true,1636814446⟩⟩,
        ⟨⟨false,176832607⟩,⟨false,177578630⟩⟩, ⟨⟨true,16342263⟩,⟨true,16242556⟩⟩,
        ⟨⟨false,1811517⟩,⟨false,1824781⟩⟩, ⟨⟨true,175968⟩,⟨true,174101⟩⟩,
        ⟨⟨false,19740⟩,⟨false,20136⟩⟩, ⟨⟨true,2076⟩,⟨true,1862⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3351206991619⟩,⟨false,3352298416724⟩⟩,
        ⟨⟨true,194296646693⟩,⟨true,194025404270⟩⟩,
        ⟨⟨false,19727216553⟩,⟨false,19767276804⟩⟩, ⟨⟨true,1650509953⟩,⟨true,1644964629⟩⟩,
        ⟨⟨false,177741633⟩,⟨false,178492735⟩⟩, ⟨⟨true,16430375⟩,⟨true,16329970⟩⟩,
        ⟨⟨false,1821461⟩,⟨false,1834824⟩⟩, ⟨⟨true,176968⟩,⟨true,175076⟩⟩,
        ⟨⟨false,19853⟩,⟨false,20253⟩⟩, ⟨⟨true,2086⟩,⟨true,1875⟩⟩,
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
        (hz : (⟨⟨false,549755813888⟩,⟨false,558345748480⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,549755813888⟩,⟨false,558345748480⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z59B0
