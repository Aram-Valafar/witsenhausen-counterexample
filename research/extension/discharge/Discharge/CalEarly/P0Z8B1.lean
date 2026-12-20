import Discharge.CalEarly.P0Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z8B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z8D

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

private def midA : Iv := ⟨⟨true,115964116992⟩,⟨true,103079215104⟩⟩
private def halfA : Iv := ⟨⟨false,3622486875404⟩,⟨false,3622489210951⟩⟩
private def midB : Iv := ⟨⟨false,7171440117183⟩,⟨false,7184485865009⟩⟩
private def halfB : Iv := ⟨⟨false,3664917358770⟩,⟨false,3665075869163⟩⟩
private def midDiff : Iv := ⟨⟨true,7287565080113⟩,⟨true,7287404234175⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610209857859⟩,⟨true,3610124447333⟩⟩,
    ⟨⟨false,128620092265⟩,⟨false,128620095364⟩⟩, ⟨⟨true,7208858⟩,⟨true,6407859⟩⟩,
    ⟨⟨true,22856607⟩,⟨true,22856441⟩⟩, ⟨⟨false,7743⟩,⟨false,8714⟩⟩,
    ⟨⟨false,30108⟩,⟨false,30110⟩⟩, ⟨⟨true,11⟩,⟨true,9⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610119212736⟩,⟨false,3610215400243⟩⟩,
    ⟨⟨false,128640651858⟩,⟨false,128641015812⟩⟩, ⟨⟨false,431251472⟩,⟨false,431987507⟩⟩,
    ⟨⟨true,20296548⟩,⟨true,20288422⟩⟩, ⟨⟨true,480596⟩,⟨true,479900⟩⟩,
    ⟨⟨false,23926⟩,⟨false,23950⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,479918693689⟩,⟨false,480482461181⟩⟩, [
        ⟨⟨false,478038759737⟩,⟨false,478603680727⟩⟩,
        ⟨⟨true,41630432586⟩,⟨true,41538988782⟩⟩, ⟨⟨false,3744528205⟩,⟨false,3756098961⟩⟩,
        ⟨⟨true,350418274⟩,⟨true,348891832⟩⟩, ⟨⟨false,33465722⟩,⟨false,33661178⟩⟩,
        ⟨⟨true,3315272⟩,⟨true,3290613⟩⟩, ⟨⟨false,330347⟩,⟨false,333453⟩⟩,
        ⟨⟨true,34141⟩,⟨true,33728⟩⟩, ⟨⟨false,3477⟩,⟨false,3563⟩⟩, ⟨⟨true,395⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,479918693689⟩,⟨false,480482461181⟩⟩,
        ⟨⟨true,41805661259⟩,⟨true,41714241698⟩⟩, ⟨⟨false,3761332262⟩,⟨false,3772941397⟩⟩,
        ⟨⟨true,352077280⟩,⟨true,350544263⟩⟩, ⟨⟨false,33631638⟩,⟨false,33828042⟩⟩,
        ⟨⟨true,3332348⟩,⟨true,3307566⟩⟩, ⟨⟨false,332104⟩,⟨false,335228⟩⟩,
        ⟨⟨true,34329⟩,⟨true,33913⟩⟩, ⟨⟨false,3497⟩,⟨false,3583⟩⟩, ⟨⟨true,397⟩,⟨true,346⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1018033552408⟩,⟨false,1018821370360⟩⟩, [
        ⟨⟨false,1015850495463⟩,⟨false,1016641062155⟩⟩,
        ⟨⟨true,57250271588⟩,⟨true,57106767778⟩⟩, ⟨⟨false,4346928231⟩,⟨false,4362385679⟩⟩,
        ⟨⟨true,376954105⟩,⟨true,375164463⟩⟩, ⟨⟨false,34688481⟩,⟨false,34901572⟩⟩,
        ⟨⟨true,3375739⟩,⟨true,3349873⟩⟩, ⟨⟨false,333284⟩,⟨false,336505⟩⟩,
        ⟨⟨true,34321⟩,⟨true,33859⟩⟩, ⟨⟨false,3467⟩,⟨false,3601⟩⟩, ⟨⟨true,427⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1018033552408⟩,⟨false,1018821370360⟩⟩,
        ⟨⟨true,57438675894⟩,⟨true,57295264140⟩⟩, ⟨⟨false,4364346525⟩,⟨false,4379846196⟩⟩,
        ⟨⟨true,378643224⟩,⟨true,376846679⟩⟩, ⟨⟨false,34855883⟩,⟨false,35069942⟩⟩,
        ⟨⟨true,3392890⟩,⟨true,3366903⟩⟩, ⟨⟨false,335045⟩,⟨false,338285⟩⟩,
        ⟨⟨true,34509⟩,⟨true,34044⟩⟩, ⟨⟨false,3487⟩,⟨false,3621⟩⟩, ⟨⟨true,429⟩,⟨true,330⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1559659705242⟩,⟨false,1560673711456⟩⟩, [
        ⟨⟨false,1557171614150⟩,⟨false,1558189981172⟩⟩,
        ⟨⟨true,41582823918⟩,⟨true,41387162797⟩⟩, ⟨⟨false,4953112896⟩,⟨false,4972495681⟩⟩,
        ⟨⟨true,350531043⟩,⟨true,348475812⟩⟩, ⟨⟨false,35917280⟩,⟨false,36148151⟩⟩,
        ⟨⟨true,3316242⟩,⟨true,3289159⟩⟩, ⟨⟨false,336231⟩,⟨false,339567⟩⟩,
        ⟨⟨true,34189⟩,⟨true,33679⟩⟩, ⟨⟨false,3457⟩,⟨false,3639⟩⟩, ⟨⟨true,443⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1559659705242⟩,⟨false,1560673711456⟩⟩,
        ⟨⟨true,41757908731⟩,⟨true,41562407887⟩⟩, ⟨⟨false,4971148461⟩,⟨false,4990577357⟩⟩,
        ⟨⟨true,352190253⟩,⟨true,350127794⟩⟩, ⟨⟨false,36086172⟩,⟨false,36318034⟩⟩,
        ⟨⟨true,3333317⟩,⟨true,3306112⟩⟩, ⟨⟨false,337994⟩,⟨false,341351⟩⟩,
        ⟨⟨true,34377⟩,⟨true,33863⟩⟩, ⟨⟨false,3477⟩,⟨false,3659⟩⟩, ⟨⟨true,445⟩,⟨true,298⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049034917490⟩,⟨false,2050624856359⟩⟩, [
        ⟨⟨false,2044630550953⟩,⟨false,2046226042719⟩⟩,
        ⟨⟨false,767005326⟩,⟨false,1055756408⟩⟩, ⟨⟨false,8769997435⟩,⟨false,8801210762⟩⟩,
        ⟨⟨false,5024151⟩,⟨false,8640075⟩⟩, ⟨⟨false,70012932⟩,⟨false,70443564⟩⟩,
        ⟨⟨false,35212⟩,⟨false,87477⟩⟩, ⟨⟨false,672554⟩,⟨false,679060⟩⟩,
        ⟨⟨false,134⟩,⟨false,1068⟩⟩, ⟨⟨false,6997⟩,⟨false,7263⟩⟩, ⟨⟨true,94⟩,⟨false,104⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049034917490⟩,⟨false,2050624856359⟩⟩,
        ⟨⟨false,770522708⟩,⟨false,1059086487⟩⟩, ⟨⟨false,8805152261⟩,⟨false,8836453254⟩⟩,
        ⟨⟨false,5047915⟩,⟨false,8677800⟩⟩, ⟨⟨false,70350742⟩,⟨false,70783335⟩⟩,
        ⟨⟨false,35384⟩,⟨false,87901⟩⟩, ⟨⟨false,676105⟩,⟨false,682645⟩⟩,
        ⟨⟨false,136⟩,⟨false,1073⟩⟩, ⟨⟨false,7035⟩,⟨false,7301⟩⟩, ⟨⟨true,94⟩,⟨false,107⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,929880352304⟩,⟨false,931040025029⟩⟩, [
        ⟨⟨false,926079013461⟩,⟨false,927242738711⟩⟩,
        ⟨⟨true,82487665187⟩,⟨true,82292279128⟩⟩, ⟨⟨false,7567039074⟩,⟨false,7595159253⟩⟩,
        ⟨⟨true,720995983⟩,⟨true,717242609⟩⟩, ⟨⟨false,69782120⟩,⟨false,70264995⟩⟩,
        ⟨⟨true,7001268⟩,⟨true,6940299⟩⟩, ⟨⟨false,703002⟩,⟨false,710643⟩⟩,
        ⟨⟨true,73262⟩,⟨true,72282⟩⟩, ⟨⟨false,7511⟩,⟨false,7663⟩⟩, ⟨⟨true,826⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,12⟩⟩], [
        ⟨⟨false,929880352304⟩,⟨false,931040025029⟩⟩,
        ⟨⟨true,82848351456⟩,⟨true,82652456353⟩⟩, ⟨⟨false,7602084673⟩,⟨false,7630314024⟩⟩,
        ⟨⟨true,724499120⟩,⟨true,720728453⟩⟩, ⟨⟨false,70135250⟩,⟨false,70620586⟩⟩,
        ⟨⟨true,7037917⟩,⟨true,6976618⟩⟩, ⟨⟨false,706786⟩,⟨false,714473⟩⟩,
        ⟨⟨true,73664⟩,⟨true,72681⟩⟩, ⟨⟨false,7554⟩,⟨false,7706⟩⟩, ⟨⟨true,831⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,12⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1604617664212⟩,⟨false,1606075501682⟩⟩, [
        ⟨⟨false,1600389648621⟩,⟨false,1601852467003⟩⟩,
        ⟨⟨true,103684662445⟩,⟨true,103408183823⟩⟩, ⟨⟨false,8415816862⟩,⟨false,8450329497⟩⟩,
        ⟨⟨true,759335748⟩,⟨true,755143627⟩⟩, ⟨⟨false,71575206⟩,⟨false,72087609⟩⟩,
        ⟨⟨true,7091246⟩,⟨true,7028278⟩⟩, ⟨⟨false,707412⟩,⟨false,715223⟩⟩,
        ⟨⟨true,73522⟩,⟨true,72490⟩⟩, ⟨⟨false,7504⟩,⟨false,7704⟩⟩, ⟨⟨true,858⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,28⟩⟩], [
        ⟨⟨false,1604617664212⟩,⟨false,1606075501682⟩⟩,
        ⟨⟨true,104064449098⟩,⟨true,103787403097⟩⟩, ⟨⟨false,8451763379⟩,⟨false,8486392312⟩⟩,
        ⟨⟨true,762883698⟩,⟨true,758673692⟩⟩, ⟨⟨false,71930562⟩,⟨false,72445470⟩⟩,
        ⟨⟨true,7128013⟩,⟨true,7064713⟩⟩, ⟨⟨false,711203⟩,⟨false,719060⟩⟩,
        ⟨⟨true,73925⟩,⟨true,72889⟩⟩, ⟨⟨false,7547⟩,⟨false,7747⟩⟩, ⟨⟨true,863⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,28⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2043006532362⟩,⟨false,2044647046446⟩⟩, [
        ⟨⟨false,2038561427538⟩,⟨false,2040207572778⟩⟩,
        ⟨⟨true,92057023900⟩,⟨true,91727992292⟩⟩, ⟨⟨false,8847670671⟩,⟨false,8885110773⟩⟩,
        ⟨⟨true,740986758⟩,⟨true,736604138⟩⟩, ⟨⟨false,72413583⟩,⟨false,72938455⟩⟩,
        ⟨⟨true,7051186⟩,⟨true,6987370⟩⟩, ⟨⟨false,709368⟩,⟨false,717272⟩⟩,
        ⟨⟨true,73442⟩,⟨true,72361⟩⟩, ⟨⟨false,7491⟩,⟨false,7739⟩⟩, ⟨⟨true,874⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,60⟩⟩], [
        ⟨⟨false,2043006532362⟩,⟨false,2044647046446⟩⟩,
        ⟨⟨true,92427561884⟩,⟨true,92098005985⟩⟩, ⟨⟨false,8884038632⟩,⟨false,8921597245⟩⟩,
        ⟨⟨true,744514552⟩,⟨true,740113848⟩⟩, ⟨⟨false,72769932⟩,⟨false,73297325⟩⟩,
        ⟨⟨true,7087903⟩,⟨true,7023754⟩⟩, ⟨⟨false,713164⟩,⟨false,721112⟩⟩,
        ⟨⟨true,73845⟩,⟨true,72759⟩⟩, ⟨⟨false,7534⟩,⟨false,7782⟩⟩, ⟨⟨true,879⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,60⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2298028845957⟩,⟨false,2299992983730⟩⟩, [
        ⟨⟨false,2292628734264⟩,⟨false,2294599346302⟩⟩,
        ⟨⟨true,70496154751⟩,⟨true,70113693031⟩⟩, ⟨⟨false,10749430836⟩,⟨false,10793455498⟩⟩,
        ⟨⟨true,567133412⟩,⟨true,561969089⟩⟩, ⟨⟨false,88820268⟩,⟨false,89443163⟩⟩,
        ⟨⟨true,5459454⟩,⟨true,5383432⟩⟩, ⟨⟨false,867442⟩,⟨false,876886⟩⟩,
        ⟨⟨true,57445⟩,⟨true,56149⟩⟩, ⟨⟨false,9121⟩,⟨false,9429⟩⟩, ⟨⟨true,727⟩,⟨true,526⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,92⟩⟩], [
        ⟨⟨false,2298028845957⟩,⟨false,2299992983730⟩⟩,
        ⟨⟨true,70779376695⟩,⟨true,70396378818⟩⟩, ⟨⟨false,10794044083⟩,⟨false,10838192110⟩⟩,
        ⟨⟨true,569861419⟩,⟨true,564676722⟩⟩, ⟨⟨false,89256039⟩,⟨false,89881871⟩⟩,
        ⟨⟨true,5488128⟩,⟨true,5411711⟩⟩, ⟨⟨false,872070⟩,⟨false,881559⟩⟩,
        ⟨⟨true,57762⟩,⟨true,56457⟩⟩, ⟨⟨false,9172⟩,⟨false,9482⟩⟩, ⟨⟨true,730⟩,⟨true,530⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,92⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,618475290624⟩,⟨true,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,618475290624⟩,⟨true,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z8B1
