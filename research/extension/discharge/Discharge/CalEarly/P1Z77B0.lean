import Discharge.CalEarly.P1Z77D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z77B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z77D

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

private def midA : Iv := ⟨⟨false,7451847994187⟩,⟨false,7453478994044⟩⟩
private def halfA : Iv := ⟨⟨false,3668287171440⟩,⟨false,3668307127086⟩⟩
private def midB : Iv := ⟨⟨false,14922130077257⟩,⟨false,14923820170027⟩⟩
private def halfB : Iv := ⟨⟨false,3801994911624⟩,⟨false,3802034048901⟩⟩
private def midDiff : Iv := ⟨⟨true,7470341175986⟩,⟨true,7470282083068⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710876895534⟩,⟨true,3710843077688⟩⟩,
    ⟨⟨false,128648155611⟩,⟨false,128648202296⟩⟩, ⟨⟨false,447032312⟩,⟨false,447124422⟩⟩,
    ⟨⟨true,20122804⟩,⟨true,20121781⟩⟩, ⟨⟨true,494653⟩,⟨true,494561⟩⟩,
    ⟨⟨false,23551⟩,⟨false,23558⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710844058360⟩,⟨false,3710875928684⟩⟩,
    ⟨⟨false,129452128440⟩,⟨false,129452481963⟩⟩, ⟨⟨false,829553839⟩,⟨false,829633585⟩⟩,
    ⟨⟨true,15604938⟩,⟨true,15604095⟩⟩, ⟨⟨true,780613⟩,⟨true,780556⟩⟩,
    ⟨⟨false,14802⟩,⟨false,14807⟩⟩, ⟨⟨false,825⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954645719530⟩,⟨false,954803564050⟩⟩, [
        ⟨⟨false,950736559164⟩,⟨false,950898188318⟩⟩,
        ⟨⟨true,84665146386⟩,⟨true,84612988859⟩⟩, ⟨⟨false,7791309377⟩,⟨false,7801632120⟩⟩,
        ⟨⟨true,741083993⟩,⟨true,739425112⟩⟩, ⟨⟨false,72020548⟩,⟨false,72262382⟩⟩,
        ⟨⟨true,7203521⟩,⟨true,7170045⟩⟩, ⟨⟨false,726920⟩,⟨false,731440⟩⟩,
        ⟨⟨true,75427⟩,⟨true,74804⟩⟩, ⟨⟨false,7780⟩,⟨false,7891⟩⟩, ⟨⟨true,854⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,954645719530⟩,⟨false,954803564050⟩⟩,
        ⟨⟨true,85036331602⟩,⟨true,84983857904⟩⟩, ⟨⟨false,7827436627⟩,⟨false,7837828939⟩⟩,
        ⟨⟨true,744692497⟩,⟨true,743022202⟩⟩, ⟨⟨false,72385278⟩,⟨false,72628792⟩⟩,
        ⟨⟨true,7241297⟩,⟨true,7207588⟩⟩, ⟨⟨false,730837⟩,⟨false,735384⟩⟩,
        ⟨⟨true,75842⟩,⟨true,75216⟩⟩, ⟨⟨false,7825⟩,⟨false,7934⟩⟩, ⟨⟨true,858⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1635637826024⟩,⟨false,1635843025519⟩⟩, [
        ⟨⟨false,1631296313663⟩,⟨false,1631504904566⟩⟩,
        ⟨⟨true,106111017369⟩,⟨true,106025881372⟩⟩, ⟨⟨false,8654156701⟩,⟨false,8668059267⟩⟩,
        ⟨⟨true,779962896⟩,⟨true,778028000⟩⟩, ⟨⟨false,73849835⟩,⟨false,74111794⟩⟩,
        ⟨⟨true,7294864⟩,⟨true,7259937⟩⟩, ⟨⟨false,731435⟩,⟨false,736091⟩⟩,
        ⟨⟨true,75690⟩,⟨true,75018⟩⟩, ⟨⟨false,7773⟩,⟨false,7932⟩⟩, ⟨⟨true,886⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1635637826024⟩,⟨false,1635843025519⟩⟩,
        ⟨⟨true,106501621376⟩,⟨true,106416095160⟩⟩, ⟨⟨false,8691200799⟩,⟨false,8705179730⟩⟩,
        ⟨⟨true,783617004⟩,⟨true,781670164⟩⟩, ⟨⟨false,74216841⟩,⟨false,74480517⟩⟩,
        ⟨⟨true,7332759⟩,⟨true,7297596⟩⟩, ⟨⟨false,735358⟩,⟨false,740039⟩⟩,
        ⟨⟨true,76105⟩,⟨true,75430⟩⟩, ⟨⟨false,7818⟩,⟨false,7975⟩⟩, ⟨⟨true,890⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070664901420⟩,⟨false,2070911485943⟩⟩, [
        ⟨⟨false,2066109658361⟩,⟨false,2066359733535⟩⟩,
        ⟨⟨true,94610393305⟩,⟨true,94503097294⟩⟩, ⟨⟨false,9080639841⟩,⟨false,9095885112⟩⟩,
        ⟨⟨true,761858781⟩,⟨true,759820180⟩⟩, ⟨⟨false,74676519⟩,⟨false,74946079⟩⟩,
        ⟨⟨true,7255379⟩,⟨true,7219881⟩⟩, ⟨⟨false,733364⟩,⟨false,738094⟩⟩,
        ⟨⟨true,75612⟩,⟨true,74892⟩⟩, ⟨⟨false,7760⟩,⟨false,7967⟩⟩, ⟨⟨true,902⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2070664901420⟩,⟨false,2070911485943⟩⟩,
        ⟨⟨true,94991896799⟩,⟨true,94884245687⟩⟩, ⟨⟨false,9118098468⟩,⟨false,9133422028⟩⟩,
        ⟨⟨true,765493069⟩,⟨true,763442369⟩⟩, ⟨⟨false,75044504⟩,⟨false,75315792⟩⟩,
        ⟨⟨true,7293223⟩,⟨true,7257491⟩⟩, ⟨⟨false,737288⟩,⟨false,742046⟩⟩,
        ⟨⟨true,76027⟩,⟨true,75303⟩⟩, ⟨⟨false,7805⟩,⟨false,8010⟩⟩, ⟨⟨true,906⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319529734337⟩,⟨false,2319835580555⟩⟩, [
        ⟨⟨false,2314045248589⟩,⟨false,2314355250591⟩⟩,
        ⟨⟨true,73587502755⟩,⟨true,73465029761⟩⟩, ⟨⟨false,10933486576⟩,⟨false,10950674725⟩⟩,
        ⟨⟨true,592593619⟩,⟨true,590310017⟩⟩, ⟨⟨false,90640894⟩,⟨false,90947634⟩⟩,
        ⟨⟨true,5707297⟩,⟨true,5666441⟩⟩, ⟨⟨false,887046⟩,⟨false,892545⟩⟩,
        ⟨⟨true,60066⟩,⟨true,59213⟩⟩, ⟨⟨false,9344⟩,⟨false,9601⟩⟩, ⟨⟨true,760⟩,⟨true,560⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2319529734337⟩,⟨false,2319835580555⟩⟩,
        ⟨⟨true,73884102039⟩,⟨true,73761306388⟩⟩, ⟨⟨false,10978958306⟩,⟨false,10996220083⟩⟩,
        ⟨⟨true,595450979⟩,⟨true,593154466⟩⟩, ⟨⟨false,91085999⟩,⟨false,91394689⟩⟩,
        ⟨⟨true,5737330⟩,⟨true,5696206⟩⟩, ⟨⟨false,891776⟩,⟨false,897304⟩⟩,
        ⟨⟨true,60395⟩,⟨true,59541⟩⟩, ⟨⟨false,9397⟩,⟨false,9653⟩⟩, ⟨⟨true,762⟩,⟨true,565⟩⟩,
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
    ⟨true, ⟨⟨false,2001233359910⟩,⟨false,2001899670664⟩⟩, [
        ⟨⟨false,1992557995782⟩,⟨false,1993219916435⟩⟩,
        ⟨⟨true,182956686680⟩,⟨true,182779162374⟩⟩,
        ⟨⟨false,17297260611⟩,⟨false,17329011918⟩⟩, ⟨⟨true,1686624616⟩,⟨true,1681739426⟩⟩,
        ⟨⟨false,167291074⟩,⟨false,167988808⟩⟩, ⟨⟨true,17057367⟩,⟨true,16961767⟩⟩,
        ⟨⟨false,1747120⟩,⟨false,1759913⟩⟩, ⟨⟨true,184020⟩,⟨true,182308⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19469⟩⟩, ⟨⟨true,2095⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2001233359910⟩,⟨false,2001899670664⟩⟩,
        ⟨⟨true,183801556474⟩,⟨true,183622734375⟩⟩,
        ⟨⟨false,17381184828⟩,⟨false,17413166789⟩⟩, ⟨⟨true,1695169946⟩,⟨true,1690249539⟩⟩,
        ⟨⟨false,168167747⟩,⟨false,168870495⟩⟩, ⟨⟨true,17149552⟩,⟨true,17053262⟩⟩,
        ⟨⟨false,1756772⟩,⟨false,1769659⟩⟩, ⟨⟨true,185057⟩,⟨true,183337⟩⟩,
        ⟨⟨false,19326⟩,⟨false,19579⟩⟩, ⟨⟨true,2109⟩,⟨true,2039⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2890576385867⟩,⟨false,2891494173053⟩⟩, [
        ⟨⟨false,2881258156390⟩,⟨false,2882170414650⟩⟩,
        ⟨⟨true,213453805781⟩,⟨true,213211075530⟩⟩,
        ⟨⟨false,18580231624⟩,⟨false,18618334200⟩⟩, ⟨⟨true,1746311589⟩,⟨true,1740936110⟩⟩,
        ⟨⟨false,170163812⟩,⟨false,170897422⟩⟩, ⟨⟨true,17203934⟩,⟨true,17105759⟩⟩,
        ⟨⟨false,1754487⟩,⟨false,1767494⟩⟩, ⟨⟨true,184440⟩,⟨true,182675⟩⟩,
        ⟨⟨false,19216⟩,⟨false,19518⟩⟩, ⟨⟨true,2127⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2890576385867⟩,⟨false,2891494173053⟩⟩,
        ⟨⟨true,214328487115⟩,⟨true,214084314127⟩⟩,
        ⟨⟨false,18665595844⟩,⟨false,18703941610⟩⟩, ⟨⟨true,1754930088⟩,⟨true,1749518432⟩⟩,
        ⟨⟨false,171044186⟩,⟨false,171782882⟩⟩, ⟨⟨true,17296317⟩,⟨true,17197445⟩⟩,
        ⟨⟨false,1764150⟩,⟨false,1777251⟩⟩, ⟨⟨true,185478⟩,⟨true,183704⟩⟩,
        ⟨⟨false,19327⟩,⟨false,19628⟩⟩, ⟨⟨true,2141⟩,⟨true,2023⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3241637300526⟩,⟨false,3242674416844⟩⟩, [
        ⟨⟨false,3232169540117⟩,⟨false,3233201295919⟩⟩,
        ⟨⟨true,205048855506⟩,⟨true,204783706326⟩⟩,
        ⟨⟨false,18878484915⟩,⟨false,18917589261⟩⟩, ⟨⟨true,1733968241⟩,⟨true,1728527135⟩⟩,
        ⟨⟨false,170718469⟩,⟨false,171456895⟩⟩, ⟨⟨true,17177726⟩,⟨true,17079175⟩⟩,
        ⟨⟨false,1755753⟩,⟨false,1768821⟩⟩, ⟨⟨true,184394⟩,⟨true,182581⟩⟩,
        ⟨⟨false,19201⟩,⟨false,19551⟩⟩, ⟨⟨true,2143⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3241637300526⟩,⟨false,3242674416844⟩⟩,
        ⟨⟨true,205917335116⟩,⟨true,205650763889⟩⟩,
        ⟨⟨false,18964128167⟩,⟨false,19003475023⟩⟩, ⟨⟨true,1742573579⟩,⟨true,1737096205⟩⟩,
        ⟨⟨false,171599487⟩,⟨false,172343007⟩⟩, ⟨⟨true,17270077⟩,⟨true,17170826⟩⟩,
        ⟨⟨false,1765416⟩,⟨false,1778580⟩⟩, ⟨⟨true,185432⟩,⟨true,183610⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19661⟩⟩, ⟨⟨true,2157⟩,⟨true,1991⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3364727564782⟩,⟨false,3365831416881⟩⟩, [
        ⟨⟨false,3354819344787⟩,⟨false,3355918223449⟩⟩,
        ⟨⟨true,194874244189⟩,⟨true,194601704129⟩⟩,
        ⟨⟨false,19756624234⟩,⟨false,19796848005⟩⟩, ⟨⟨true,1655220520⟩,⟨true,1649654636⟩⟩,
        ⟨⟨false,178031775⟩,⟨false,178785435⟩⟩, ⟨⟨true,16477254⟩,⟨true,16376537⟩⟩,
        ⟨⟨false,1824647⟩,⟨false,1838040⟩⟩, ⟨⟨true,177479⟩,⟨true,175591⟩⟩,
        ⟨⟨false,19891⟩,⟨false,20289⟩⟩, ⟨⟨true,2093⟩,⟨true,1880⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3364727564782⟩,⟨false,3365831416881⟩⟩,
        ⟨⟨true,195703227759⟩,⟨true,195429271953⟩⟩,
        ⟨⟨false,19845936842⟩,⟨false,19886402627⟩⟩, ⟨⟨true,1663474196⟩,⟨true,1657872070⟩⟩,
        ⟨⟨false,178947391⟩,⟨false,179706182⟩⟩, ⟨⟨true,16566124⟩,⟨true,16464698⟩⟩,
        ⟨⟨false,1834665⟩,⟨false,1848157⟩⟩, ⟨⟨true,178480⟩,⟨true,176585⟩⟩,
        ⟨⟨false,20005⟩,⟨false,20402⟩⟩, ⟨⟨true,2105⟩,⟨true,1891⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,858993459200⟩,⟨false,867583393792⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,858993459200⟩,⟨false,867583393792⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z77B0
