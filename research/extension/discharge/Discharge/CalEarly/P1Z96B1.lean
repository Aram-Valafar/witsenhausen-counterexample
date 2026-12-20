import Discharge.CalEarly.P1Z96D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z96B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z96D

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

private def midA : Iv := ⟨⟨false,7493441188852⟩,⟨false,7494256798108⟩⟩
private def halfA : Iv := ⟨⟨false,3668797397663⟩,⟨false,3668807430611⟩⟩
private def midB : Iv := ⟨⟨false,14965232724089⟩,⟨false,14966077986395⟩⟩
private def halfB : Iv := ⟨⟨false,3802994137570⟩,⟨false,3803013757682⟩⟩
private def midDiff : Iv := ⟨⟨true,7471821188289⟩,⟨true,7471791535235⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711674762952⟩,⟨true,3711657563075⟩⟩,
    ⟨⟨false,128649357017⟩,⟨false,128649380836⟩⟩, ⟨⟨false,449364294⟩,⟨false,449410393⟩⟩,
    ⟨⟨true,20096825⟩,⟨true,20096306⟩⟩, ⟨⟨true,496756⟩,⟨true,496707⟩⟩,
    ⟨⟨false,23495⟩,⟨false,23501⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711658167748⟩,⟨false,3711674161732⟩⟩,
    ⟨⟨false,129461172103⟩,⟨false,129461350056⟩⟩, ⟨⟨false,831578087⟩,⟨false,831617987⟩⟩,
    ⟨⟨true,15584395⟩,⟨true,15583967⟩⟩, ⟨⟨true,781899⟩,⟨true,781868⟩⟩,
    ⟨⟨false,14767⟩,⟨false,14773⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958381553400⟩,⟨false,958465616708⟩⟩, [
        ⟨⟨false,954454871831⟩,⟨false,954541724100⟩⟩,
        ⟨⟨true,85014883659⟩,⟨true,84983763363⟩⟩, ⟨⟨false,7828837236⟩,⟨false,7835990713⟩⟩,
        ⟨⟨true,744531524⟩,⟨true,743282751⟩⟩, ⟨⟨false,72422992⟩,⟨false,72614806⟩⟩,
        ⟨⟨true,7240128⟩,⟨true,7212597⟩⟩, ⟨⟨false,731476⟩,⟨false,735291⟩⟩,
        ⟨⟨true,75836⟩,⟨true,75294⟩⟩, ⟨⟨false,7836⟩,⟨false,7936⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958381553400⟩,⟨false,958465616708⟩⟩,
        ⟨⟨true,85387915356⟩,⟨true,85356448513⟩⟩, ⟨⟨false,7865155071⟩,⟨false,7872375450⟩⟩,
        ⟨⟨true,748159480⟩,⟨true,746900081⟩⟩, ⟨⟨false,72789897⟩,⟨false,72983260⟩⟩,
        ⟨⟨true,7278124⟩,⟨true,7250376⟩⟩, ⟨⟨false,735412⟩,⟨false,739260⟩⟩,
        ⟨⟨true,76255⟩,⟨true,75708⟩⟩, ⟨⟨false,7879⟩,⟨false,7979⟩⟩, ⟨⟨true,862⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,116⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640309088943⟩,⟨false,1640422604229⟩⟩, [
        ⟨⟨false,1635948862402⟩,⟨false,1636064462306⟩⟩,
        ⟨⟨true,106508893970⟩,⟨true,106455754922⟩⟩, ⟨⟨false,8694716217⟩,⟨false,8704776518⟩⟩,
        ⟨⟨true,783531542⟩,⟨true,782046782⟩⟩, ⟨⟨false,74261048⟩,⟨false,74470632⟩⟩,
        ⟨⟨true,7331820⟩,⟨true,7302973⟩⟩, ⟨⟨false,736017⟩,⟨false,739959⟩⟩,
        ⟨⟨true,76100⟩,⟨true,75509⟩⟩, ⟨⟨false,7829⟩,⟨false,7977⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640309088943⟩,⟨false,1640422604229⟩⟩,
        ⟨⟨true,106901418131⟩,⟨true,106847852390⟩⟩, ⟨⟨false,8731954711⟩,⟨false,8742088691⟩⟩,
        ⟨⟨true,787205305⟩,⟨true,785709398⟩⟩, ⟨⟨false,74630239⟩,⟨false,74841403⟩⟩,
        ⟨⟨true,7369935⟩,⟨true,7340870⟩⟩, ⟨⟨false,739960⟩,⟨false,743935⟩⟩,
        ⟨⟨true,76520⟩,⟨true,75923⟩⟩, ⟨⟨false,7872⟩,⟨false,8020⟩⟩, ⟨⟨true,894⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,148⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074828862800⟩,⟨false,2074973945189⟩⟩, [
        ⟨⟨false,2070255655060⟩,⟨false,2070402755392⟩⟩,
        ⟨⟨true,95033829795⟩,⟨true,94965485437⟩⟩, ⟨⟨false,9120051039⟩,⟨false,9131086221⟩⟩,
        ⟨⟨true,765483141⟩,⟨true,763915154⟩⟩, ⟨⟨false,75084911⟩,⟨false,75300927⟩⟩,
        ⟨⟨true,7292483⟩,⟨true,7263130⟩⟩, ⟨⟨false,737938⟩,⟨false,741950⟩⟩,
        ⟨⟨true,76022⟩,⟨true,75383⟩⟩, ⟨⟨false,7816⟩,⟨false,8012⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074828862800⟩,⟨false,2074973945189⟩⟩,
        ⟨⟨true,95417287941⟩,⟨true,95348549009⟩⟩, ⟨⟨false,9157702369⟩,⟨false,9168813124⟩⟩,
        ⟨⟨true,769137172⟩,⟨true,767557888⟩⟩, ⟨⟨false,75455074⟩,⟨false,75672683⟩⟩,
        ⟨⟨true,7330549⟩,⟨true,7300980⟩⟩, ⟨⟨false,741883⟩,⟨false,745927⟩⟩,
        ⟨⟨true,76442⟩,⟨true,75797⟩⟩, ⟨⟨false,7859⟩,⟨false,8055⟩⟩, ⟨⟨true,910⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,180⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322772284872⟩,⟨false,2322958285213⟩⟩, [
        ⟨⟨false,2317274128934⟩,⟨false,2317462567379⟩⟩,
        ⟨⟨true,74095017578⟩,⟨true,74016931733⟩⟩, ⟨⟨false,10964969308⟩,⟨false,10977157170⟩⟩,
        ⟨⟨true,596985223⟩,⟨true,595271499⟩⟩, ⟨⟨false,90973262⟩,⟨false,91214653⟩⟩,
        ⟨⟨true,5752090⟩,⟨true,5718758⟩⟩, ⟨⟨false,890827⟩,⟨false,895449⟩⟩,
        ⟨⟨true,60558⟩,⟨true,59806⟩⟩, ⟨⟨false,9389⟩,⟨false,9635⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322772284872⟩,⟨false,2322958285213⟩⟩,
        ⟨⟨true,74393984626⟩,⟨true,74315529374⟩⟩, ⟨⟨false,11010592987⟩,⟨false,11022851127⟩⟩,
        ⟨⟨true,599866426⟩,⟨true,598140786⟩⟩, ⟨⟨false,91420129⟩,⟨false,91663298⟩⟩,
        ⟨⟨true,5782390⟩,⟨true,5748810⟩⟩, ⟨⟨false,895571⟩,⟨false,900228⟩⟩,
        ⟨⟨true,60896⟩,⟨true,60137⟩⟩, ⟨⟨false,9442⟩,⟨false,9689⟩⟩, ⟨⟨true,768⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2010345405053⟩,⟨false,2010835601253⟩⟩, [
        ⟨⟨false,2001632412842⟩,⟨false,2002116326810⟩⟩,
        ⟨⟨true,183753051728⟩,⟨true,183620850020⟩⟩,
        ⟨⟨false,17377648139⟩,⟨false,17402553779⟩⟩, ⟨⟨true,1693592385⟩,⟨true,1689607296⟩⟩,
        ⟨⟨false,168076809⟩,⟨false,168662704⟩⟩, ⟨⟨true,17123612⟩,⟨true,17041537⟩⟩,
        ⟨⟨false,1755325⟩,⟨false,1766510⟩⟩, ⟨⟨true,184682⟩,⟨true,183163⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19535⟩⟩, ⟨⟨true,2103⟩,⟨true,2036⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2010345405053⟩,⟨false,2010835601253⟩⟩,
        ⟨⟨true,184601666101⟩,⟨true,184468113745⟩⟩,
        ⟨⟨false,17461941718⟩,⟨false,17487070986⟩⟩, ⟨⟨true,1702173366⟩,⟨true,1698154957⟩⟩,
        ⟨⟨false,168957352⟩,⟨false,169547943⟩⟩, ⟨⟨true,17216153⟩,⟨true,17133435⟩⟩,
        ⟨⟨false,1765023⟩,⟨false,1776292⟩⟩, ⟨⟨true,185725⟩,⟨true,184194⟩⟩,
        ⟨⟨false,19415⟩,⟨false,19645⟩⟩, ⟨⟨true,2115⟩,⟨true,2048⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2901182325872⟩,⟨false,2901896400323⟩⟩, [
        ⟨⟨false,2891825763303⟩,⟨false,2892531996479⟩⟩,
        ⟨⟨true,214289890215⟩,⟨true,214106412744⟩⟩,
        ⟨⟨false,18662911361⟩,⟨false,18693242725⟩⟩, ⟨⟨true,1753324559⟩,⟨true,1748906919⟩⟩,
        ⟨⟨false,170954296⟩,⟨false,171572546⟩⟩, ⟨⟨true,17270189⟩,⟨true,17185749⟩⟩,
        ⟨⟨false,1762703⟩,⟨false,1774090⟩⟩, ⟨⟨true,185102⟩,⟨true,183530⟩⟩,
        ⟨⟨false,19306⟩,⟨false,19584⟩⟩, ⟨⟨true,2135⟩,⟨true,2020⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2901182325872⟩,⟨false,2901896400323⟩⟩,
        ⟨⟨true,215168357396⟩,⟨true,214983375919⟩⟩,
        ⟨⟨false,18748646457⟩,⟨false,18779213949⟩⟩, ⟨⟨true,1761978758⟩,⟨true,1757526856⟩⟩,
        ⟨⟨false,171838546⟩,⟨false,172461562⟩⟩, ⟨⟨true,17362930⟩,⟨true,17277839⟩⟩,
        ⟨⟨false,1772412⟩,⟨false,1783880⟩⟩, ⟨⟨true,186146⟩,⟨true,184562⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19694⟩⟩, ⟨⟨true,2147⟩,⟨true,2032⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3251814102355⟩,⟨false,3252639471319⟩⟩, [
        ⟨⟨false,3242308189073⟩,⟨false,3243125769975⟩⟩,
        ⟨⟨true,205889801005⟩,⟨true,205689295313⟩⟩,
        ⟨⟨false,18961048230⟩,⟨false,18992123765⟩⟩, ⟨⟨true,1740981745⟩,⟨true,1736512186⟩⟩,
        ⟨⟨false,171509164⟩,⟨false,172131469⟩⟩, ⟨⟨true,17243957⟩,⟨true,17159186⟩⟩,
        ⟨⟨false,1763969⟩,⟨false,1775417⟩⟩, ⟨⟨true,185056⟩,⟨true,183436⟩⟩,
        ⟨⟨false,19291⟩,⟨false,19617⟩⟩, ⟨⟨true,2151⟩,⟨true,1988⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3251814102355⟩,⟨false,3252639471319⟩⟩,
        ⟨⟨true,206762071127⟩,⟨true,206560080174⟩⟩,
        ⟨⟨false,19047062283⟩,⟨false,19078373248⟩⟩, ⟨⟨true,1749622780⟩,⟨true,1745118876⟩⟩,
        ⟨⟨false,172394055⟩,⟨false,173021140⟩⟩, ⟨⟨true,17336667⟩,⟨true,17251244⟩⟩,
        ⟨⟨false,1773681⟩,⟨false,1785208⟩⟩, ⟨⟨true,186100⟩,⟨true,184468⟩⟩,
        ⟨⟨false,19401⟩,⟨false,19727⟩⟩, ⟨⟨true,2163⟩,⟨true,2000⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3374394297422⟩,⟨false,3375276227307⟩⟩, [
        ⟨⟨false,3364449686730⟩,⟨false,3365324105940⟩⟩,
        ⟨⟨true,195754792004⟩,⟨true,195549596037⟩⟩,
        ⟨⟨false,19835968840⟩,⟨false,19867785025⟩⟩, ⟨⟨true,1662505812⟩,⟨true,1657957531⟩⟩,
        ⟨⟨false,178798777⟩,⟨false,179430966⟩⟩, ⟨⟨true,16545600⟩,⟨true,16459281⟩⟩,
        ⟨⟨false,1832668⟩,⟨false,1844372⟩⟩, ⟨⟨true,178159⟩,⟨true,176473⟩⟩,
        ⟨⟨false,19978⟩,⟨false,20354⟩⟩, ⟨⟨true,2101⟩,⟨true,1889⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3374394297422⟩,⟨false,3375276227307⟩⟩,
        ⟨⟨true,196587715194⟩,⟨true,196381037469⟩⟩,
        ⟨⟨false,19925639205⟩,⟨false,19957689991⟩⟩, ⟨⟨true,1670796353⟩,⟨true,1666213848⟩⟩,
        ⟨⟨false,179718162⟩,⟨false,180355154⟩⟩, ⟨⟨true,16634842⟩,⟨true,16547856⟩⟩,
        ⟨⟨false,1842738⟩,⟨false,1854521⟩⟩, ⟨⟨true,179166⟩,⟨true,177467⟩⟩,
        ⟨⟨false,20091⟩,⟨false,20467⟩⟩, ⟨⟨true,2111⟩,⟨true,1900⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,1078036791296⟩,⟨false,1082331758592⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1078036791296⟩,⟨false,1082331758592⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z96B1
