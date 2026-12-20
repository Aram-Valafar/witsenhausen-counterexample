import Discharge.CalEarly.P1Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z0B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z0D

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

private def midA : Iv := ⟨⟨false,7081833970522⟩,⟨false,7083465195524⟩⟩
private def halfA : Iv := ⟨⟨false,3663869625235⟩,⟨false,3663889694400⟩⟩
private def midB : Iv := ⟨⟨false,14538918978091⟩,⟨false,14540609515526⟩⟩
private def halfB : Iv := ⟨⟨false,3793215382330⟩,⟨false,3793254625607⟩⟩
private def midDiff : Iv := ⟨⟨true,7457144320004⟩,⟨true,7457085007566⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3703747925172⟩,⟨true,3703717009884⟩⟩,
    ⟨⟨false,128638493708⟩,⟨false,128638541365⟩⟩, ⟨⟨false,426186052⟩,⟨false,426278245⟩⟩,
    ⟨⟨true,20351438⟩,⟨true,20350411⟩⟩, ⟨⟨true,475228⟩,⟨true,475136⟩⟩,
    ⟨⟨false,24064⟩,⟨false,24071⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3703714727852⟩,⟨false,3703750221044⟩⟩,
    ⟨⟨false,129374284006⟩,⟨false,129374639974⟩⟩, ⟨⟨false,811487045⟩,⟨false,811566838⟩⟩,
    ⟨⟨true,15791890⟩,⟨true,15791042⟩⟩, ⟨⟨true,768916⟩,⟨true,768858⟩⟩,
    ⟨⟨false,15115⟩,⟨false,15121⟩⟩, ⟨⟨false,808⟩,⟨false,812⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,922125554613⟩,⟨false,922281019493⟩⟩, [
        ⟨⟨false,918356168874⟩,⟨false,918515075348⟩⟩,
        ⟨⟨true,81704727866⟩,⟨true,81657924177⟩⟩, ⟨⟨false,7513251996⟩,⟨false,7522610015⟩⟩,
        ⟨⟨true,714084505⟩,⟨true,712566884⟩⟩, ⟨⟨false,69368449⟩,⟨false,69591180⟩⟩,
        ⟨⟨true,6934316⟩,⟨true,6903331⟩⟩, ⟨⟨false,699689⟩,⟨false,703890⟩⟩,
        ⟨⟨true,72568⟩,⟨true,71990⟩⟩, ⟨⟨false,7487⟩,⟨false,7593⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922125554613⟩,⟨false,922281019493⟩⟩,
        ⟨⟨true,82062409318⟩,⟨true,82015301039⟩⟩, ⟨⟨false,7548046872⟩,⟨false,7557470700⟩⟩,
        ⟨⟨true,717558344⟩,⟨true,716029967⟩⟩, ⟨⟨false,69719494⟩,⟨false,69943813⟩⟩,
        ⟨⟨true,6970667⟩,⟨true,6939457⟩⟩, ⟨⟨false,703457⟩,⟨false,707685⟩⟩,
        ⟨⟨true,72969⟩,⟨true,72386⟩⟩, ⟨⟨false,7529⟩,⟨false,7634⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1594883741302⟩,⟨false,1595082306083⟩⟩, [
        ⟨⟨false,1590689002872⟩,⟨false,1590891040079⟩⟩,
        ⟨⟨true,102823842778⟩,⟨true,102746955047⟩⟩, ⟨⟨false,8361787875⟩,⟨false,8374519725⟩⟩,
        ⟨⟨true,752279892⟩,⟨true,750500070⟩⟩, ⟨⟨false,71165246⟩,⟨false,71407185⟩⟩,
        ⟨⟨true,7023983⟩,⟨true,6991606⟩⟩, ⟨⟨false,704118⟩,⟨false,708457⟩⟩,
        ⟨⟨true,72828⟩,⟨true,72201⟩⟩, ⟨⟨false,7480⟩,⟨false,7634⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1594883741302⟩,⟨false,1595082306083⟩⟩,
        ⟨⟨true,103200603629⟩,⟨true,103123339031⟩⟩, ⟨⟨false,8397483245⟩,⟨false,8410287441⟩⟩,
        ⟨⟨true,755798501⟩,⟨true,754007416⟩⟩, ⟨⟨false,71518520⟩,⟨false,71762086⟩⟩,
        ⟨⟨true,7060452⟩,⟨true,7027844⟩⟩, ⟨⟨false,707893⟩,⟨false,712258⟩⟩,
        ⟨⟨true,73229⟩,⟨true,72597⟩⟩, ⟨⟨false,7522⟩,⟨false,7675⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2034542187937⟩,⟨false,2034779347428⟩⟩, [
        ⟨⟨false,2030130294699⟩,⟨false,2030370988197⟩⟩,
        ⟨⟨true,91157688720⟩,⟨true,91059880790⟩⟩, ⟨⟨false,8795169617⟩,⟨false,8809211463⟩⟩,
        ⟨⟨true,733866135⟩,⟨true,731983843⟩⟩, ⟨⟨false,72006475⟩,⟨false,72255972⟩⟩,
        ⟨⟨true,6983793⟩,⟨true,6950849⟩⟩, ⟨⟨false,706082⟩,⟨false,710495⟩⟩,
        ⟨⟨true,72748⟩,⟨true,72073⟩⟩, ⟨⟨false,7467⟩,⟨false,7669⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034542187937⟩,⟨false,2034779347428⟩⟩,
        ⟨⟨true,91525194309⟩,⟨true,91427044930⟩⟩, ⟨⟨false,8831286752⟩,⟨false,8845402923⟩⟩,
        ⟨⟨true,737364576⟩,⟨true,735470853⟩⟩, ⟨⟨false,72360740⟩,⟨false,72611883⟩⟩,
        ⟨⟨true,7020212⟩,⟨true,6987034⟩⟩, ⟨⟨false,709859⟩,⟨false,714299⟩⟩,
        ⟨⟨true,73149⟩,⟨true,72469⟩⟩, ⟨⟨false,7509⟩,⟨false,7710⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2291913220966⟩,⟨false,2292209251238⟩⟩, [
        ⟨⟨false,2286538708482⟩,⟨false,2286838892039⟩⟩,
        ⟨⟨true,69396757525⟩,⟨true,69283987173⟩⟩, ⟨⟨false,10714701780⟩,⟨false,10730614771⟩⟩,
        ⟨⟨true,558380135⟩,⟨true,556258170⟩⟩, ⟨⟨false,88567571⟩,⟨false,88854072⟩⟩,
        ⟨⟨true,5377097⟩,⟨true,5338781⟩⟩, ⟨⟨false,865638⟩,⟨false,870820⟩⟩,
        ⟨⟨true,56603⟩,⟨true,55797⟩⟩, ⟨⟨false,9112⟩,⟨false,9365⟩⟩, ⟨⟨true,718⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2291913220966⟩,⟨false,2292209251238⟩⟩,
        ⟨⟨true,69676242431⟩,⟨true,69563163159⟩⟩, ⟨⟨false,10759131252⟩,⟨false,10775113545⟩⟩,
        ⟨⟨true,561072332⟩,⟨true,558937984⟩⟩, ⟨⟨false,89001904⟩,⟨false,89290273⟩⟩,
        ⟨⟨true,5405404⟩,⟨true,5366825⟩⟩, ⟨⟨false,870250⟩,⟨false,875464⟩⟩,
        ⟨⟨true,56916⟩,⟨true,56107⟩⟩, ⟨⟨false,9164⟩,⟨false,9414⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1922330181608⟩,⟨false,1922944500480⟩⟩, [
        ⟨⟨false,1914030723589⟩,⟨false,1914641670692⟩⟩,
        ⟨⟨true,175368542984⟩,⟨true,175196038960⟩⟩,
        ⟨⟨false,16546759054⟩,⟨false,16577767604⟩⟩, ⟨⟨true,1610640913⟩,⟨true,1605876437⟩⟩,
        ⟨⟨false,159484468⟩,⟨false,160163146⟩⟩, ⟨⟨true,16239066⟩,⟨true,16146347⟩⟩,
        ⟨⟨false,1660878⟩,⟨false,1673256⟩⟩, ⟨⟨true,174742⟩,⟨true,173096⟩⟩,
        ⟨⟨false,18220⟩,⟨false,18467⟩⟩, ⟨⟨true,1985⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1922330181608⟩,⟨false,1922944500480⟩⟩,
        ⟨⟨true,176175290970⟩,⟨true,176001604796⟩⟩,
        ⟨⟨false,16626771513⟩,⟨false,16657996440⟩⟩, ⟨⟨true,1618775733⟩,⟨true,1613977879⟩⟩,
        ⟨⟨false,160317915⟩,⟨false,161001357⟩⟩, ⟨⟨true,16326596⟩,⟨true,16233221⟩⟩,
        ⟨⟨false,1670037⟩,⟨false,1682496⟩⟩, ⟨⟨true,175727⟩,⟨true,174064⟩⟩,
        ⟨⟨false,18329⟩,⟨false,18572⟩⟩, ⟨⟨true,1997⟩,⟨true,1927⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2798570913867⟩,⟨false,2799419596405⟩⟩, [
        ⟨⟨false,2789643305881⟩,⟨false,2790487629491⟩⟩,
        ⟨⟨true,205257218403⟩,⟨true,205019008538⟩⟩,
        ⟨⟨false,17800171736⟩,⟨false,17837522675⟩⟩, ⟨⟨true,1668824615⟩,⟨true,1663573551⟩⟩,
        ⟨⟨false,162278872⟩,⟨false,162992987⟩⟩, ⟨⟨true,16381415⟩,⟨true,16286162⟩⟩,
        ⟨⟨false,1668018⟩,⟨false,1680608⟩⟩, ⟨⟨true,175151⟩,⟨true,173450⟩⟩,
        ⟨⟨false,18221⟩,⟨false,18516⟩⟩, ⟨⟨true,2017⟩,⟨true,1900⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2798570913867⟩,⟨false,2799419596405⟩⟩,
        ⟨⟨true,206093023029⟩,⟨true,205853493387⟩⟩,
        ⟨⟨false,17881585112⟩,⟨false,17919164526⟩⟩, ⟨⟨true,1677030491⟩,⟨true,1671745111⟩⟩,
        ⟨⟨false,163115912⟩,⟨false,163834857⟩⟩, ⟨⟨true,16469139⟩,⟨true,16373221⟩⟩,
        ⟨⟨false,1677187⟩,⟨false,1689857⟩⟩, ⟨⟨true,176136⟩,⟨true,174418⟩⟩,
        ⟨⟨false,18330⟩,⟨false,18621⟩⟩, ⟨⟨true,2029⟩,⟨true,1911⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3153544943473⟩,⟨false,3154508169630⟩⟩, [
        ⟨⟨false,3144464777007⟩,⟨false,3145423838467⟩⟩,
        ⟨⟨true,196705308175⟩,⟨true,196443532041⟩⟩,
        ⟨⟨false,18104418556⟩,⟨false,18142836381⟩⟩, ⟨⟨true,1656213710⟩,⟨true,1650892494⟩⟩,
        ⟨⟨false,162846144⟩,⟨false,163565350⟩⟩, ⟨⟨true,16354590⟩,⟨true,16258948⟩⟩,
        ⟨⟨false,1669315⟩,⟨false,1681968⟩⟩, ⟨⟨true,175105⟩,⟨true,173355⟩⟩,
        ⟨⟨false,18206⟩,⟨false,18549⟩⟩, ⟨⟨true,2033⟩,⟨true,1868⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3153544943473⟩,⟨false,3154508169630⟩⟩,
        ⟨⟨true,197534775557⟩,⟨true,197271701408⟩⟩,
        ⟨⟨false,18186117260⟩,⟨false,18224763050⟩⟩, ⟨⟨true,1664406112⟩,⟨true,1659050494⟩⟩,
        ⟨⟨false,163683843⟩,⟨false,164407889⟩⟩, ⟨⟨true,16442280⟩,⟨true,16345971⟩⟩,
        ⟨⟨false,1678486⟩,⟨false,1691220⟩⟩, ⟨⟨true,176089⟩,⟨true,174323⟩⟩,
        ⟨⟨false,18315⟩,⟨false,18654⟩⟩, ⟨⟨true,2045⟩,⟨true,1879⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3281345958210⟩,⟨false,3282375881095⟩⟩, [
        ⟨⟨false,3271807345121⟩,⟨false,3272833537127⟩⟩,
        ⟨⟨true,186128450736⟩,⟨true,185858558742⟩⟩,
        ⟨⟨false,19018354037⟩,⟨false,19057996525⟩⟩, ⟨⟨true,1574169187⟩,⟨true,1568710329⟩⟩,
        ⟨⟨false,170472383⟩,⟨false,171208519⟩⟩, ⟨⟨true,15623628⟩,⟨true,15525597⟩⟩,
        ⟨⟨false,1741244⟩,⟨false,1754254⟩⟩, ⟨⟨true,167880⟩,⟨true,166053⟩⟩,
        ⟨⟨false,18927⟩,⟨false,19318⟩⟩, ⟨⟨true,1979⟩,⟨true,1766⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3281345958210⟩,⟨false,3282375881095⟩⟩,
        ⟨⟨true,186916766388⟩,⟨true,186645583169⟩⟩,
        ⟨⟨false,19103879420⟩,⟨false,19143749279⟩⟩, ⟨⟨true,1581994582⟩,⟨true,1576501359⟩⟩,
        ⟨⟨false,171346207⟩,⟨false,172087230⟩⟩, ⟨⟨true,15707685⟩,⟨true,15608969⟩⟩,
        ⟨⟨false,1750786⟩,⟨false,1763879⟩⟩, ⟨⟨true,168826⟩,⟨true,166983⟩⟩,
        ⟨⟨false,19038⟩,⟨false,19429⟩⟩, ⟨⟨true,1991⟩,⟨true,1777⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1090921693184⟩,⟨true,1082331758592⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1090921693184⟩,⟨true,1082331758592⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z0B1
