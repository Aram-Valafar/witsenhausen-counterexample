import Discharge.CalEarly.P1Z92D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z92B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z92D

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

private def midA : Iv := ⟨⟨false,7486100804458⟩,⟨false,7486916394230⟩⟩
private def halfA : Iv := ⟨⟨false,3668707151732⟩,⟨false,3668717174855⟩⟩
private def midB : Iv := ⟨⟨false,14957625569234⟩,⟨false,14958470793054⟩⟩
private def halfB : Iv := ⟨⟨false,3802817613040⟩,⟨false,3802837223974⟩⟩
private def midDiff : Iv := ⟨⟨true,7471554398827⟩,⟨true,7471524764775⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711530868672⟩,⟨true,3711513718117⟩⟩,
    ⟨⟨false,128649143238⟩,⟨false,128649166974⟩⟩, ⟨⟨false,448952943⟩,⟨false,448999034⟩⟩,
    ⟨⟨true,20101413⟩,⟨true,20100896⟩⟩, ⟨⟨true,496378⟩,⟨true,496329⟩⟩,
    ⟨⟨false,23505⟩,⟨false,23511⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711514304639⟩,⟨false,3711530285600⟩⟩,
    ⟨⟨false,129459571724⟩,⟨false,129459749466⟩⟩, ⟨⟨false,831220959⟩,⟨false,831260854⟩⟩,
    ⟨⟨true,15588011⟩,⟨true,15587585⟩⟩, ⟨⟨true,781668⟩,⟨true,781636⟩⟩,
    ⟨⟨false,14773⟩,⟨false,14779⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957721119252⟩,⟨false,957805182748⟩⟩, [
        ⟨⟨false,953798559893⟩,⟨false,953885414755⟩⟩,
        ⟨⟨true,84940423685⟩,⟨true,84909392499⟩⟩, ⟨⟨false,7820623825⟩,⟨false,7827760107⟩⟩,
        ⟨⟨true,743628268⟩,⟨true,742382236⟩⟩, ⟨⟨false,72324161⟩,⟨false,72515566⟩⟩,
        ⟨⟨true,7229177⟩,⟨true,7201702⟩⟩, ⟨⟨false,730265⟩,⟨false,734080⟩⟩,
        ⟨⟨true,75701⟩,⟨true,75159⟩⟩, ⟨⟨false,7821⟩,⟨false,7920⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957721119252⟩,⟨false,957805182748⟩⟩,
        ⟨⟨true,85313002880⟩,⟨true,85281625530⟩⟩, ⟨⟨false,7856892043⟩,⟨false,7864095121⟩⟩,
        ⟨⟨true,747250733⟩,⟨true,745994101⟩⟩, ⟨⟨false,72690460⟩,⟨false,72883411⟩⟩,
        ⟨⟨true,7267103⟩,⟨true,7239412⟩⟩, ⟨⟨false,734198⟩,⟨false,738039⟩⟩,
        ⟨⟨true,76116⟩,⟨true,75574⟩⟩, ⟨⟨false,7862⟩,⟨false,7965⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639483431258⟩,⟨false,1639596856858⟩⟩, [
        ⟨⟨false,1635127796646⟩,⟨false,1635243308849⟩⟩,
        ⟨⟨true,106417589176⟩,⟨true,106364590139⟩⟩, ⟨⟨false,8685566668⟩,⟨false,8695605483⟩⟩,
        ⟨⟨true,782575214⟩,⟨true,781093567⟩⟩, ⟨⟨false,74159223⟩,⟨false,74368362⟩⟩,
        ⟨⟨true,7320694⟩,⟨true,7291909⟩⟩, ⟨⟨false,734796⟩,⟨false,738738⟩⟩,
        ⟨⟨true,75964⟩,⟨true,75374⟩⟩, ⟨⟨false,7814⟩,⟨false,7961⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1639483431258⟩,⟨false,1639596856858⟩⟩,
        ⟨⟨true,106809634335⟩,⟨true,106756209061⟩⟩, ⟨⟨false,8722754039⟩,⟨false,8732866423⟩⟩,
        ⟨⟨true,786243391⟩,⟨true,784750636⟩⟩, ⟨⟨false,74527803⟩,⟨false,74738523⟩⟩,
        ⟨⟨true,7358738⟩,⟨true,7329734⟩⟩, ⟨⟨false,738737⟩,⟨false,742704⟩⟩,
        ⟨⟨true,76380⟩,⟨true,75789⟩⟩, ⟨⟨false,7855⟩,⟨false,8006⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074094479303⟩,⟨false,2074239412298⟩⟩, [
        ⟨⟨false,2069525622593⟩,⟨false,2069672575051⟩⟩,
        ⟨⟨true,94932716572⟩,⟨true,94864534885⟩⟩, ⟨⟨false,9111383685⟩,⟨false,9122396803⟩⟩,
        ⟨⟨true,764501471⟩,⟨true,762936570⟩⟩, ⟨⟨false,74984462⟩,⟨false,75200038⟩⟩,
        ⟨⟨true,7281282⟩,⟨true,7251990⟩⟩, ⟨⟨false,736721⟩,⟨false,740734⟩⟩,
        ⟨⟨true,75886⟩,⟨true,75248⟩⟩, ⟨⟨false,7801⟩,⟨false,7996⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2074094479303⟩,⟨false,2074239412298⟩⟩,
        ⟨⟨true,95315683016⟩,⟨true,95247107235⟩⟩, ⟨⟨false,9148984585⟩,⟨false,9160073164⟩⟩,
        ⟨⟨true,768149874⟩,⟨true,766573721⟩⟩, ⟨⟨false,75354014⟩,⟨false,75571184⟩⟩,
        ⟨⟨true,7319274⟩,⟨true,7289767⟩⟩, ⟨⟨false,740663⟩,⟨false,744702⟩⟩,
        ⟨⟨true,76302⟩,⟨true,75663⟩⟩, ⟨⟨false,7842⟩,⟨false,8041⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322203532458⟩,⟨false,2322389362433⟩⟩, [
        ⟨⟨false,2316708762255⟩,⟨false,2316897031072⟩⟩,
        ⟨⟨true,73975841327⟩,⟨true,73897923900⟩⟩, ⟨⟨false,10958228518⟩,⟨false,10970393036⟩⟩,
        ⟨⟨true,595799293⟩,⟨true,594088749⟩⟩, ⟨⟨false,90894562⟩,⟨false,91135512⟩⟩,
        ⟨⟨true,5738552⟩,⟨true,5705281⟩⟩, ⟨⟨false,889864⟩,⟨false,894484⟩⟩,
        ⟨⟨true,60394⟩,⟨true,59646⟩⟩, ⟨⟨false,9377⟩,⟨false,9625⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2322203532458⟩,⟨false,2322389362433⟩⟩,
        ⟨⟨true,74274214279⟩,⟨true,74195927923⟩⟩, ⟨⟨false,11003812682⟩,⟨false,11016047353⟩⟩,
        ⟨⟨true,598673703⟩,⟨true,596951283⟩⟩, ⟨⟨false,91340947⟩,⟨false,91583678⟩⟩,
        ⟨⟨true,5768765⟩,⟨true,5735248⟩⟩, ⟨⟨false,894608⟩,⟨false,899260⟩⟩,
        ⟨⟨true,60728⟩,⟨true,59976⟩⟩, ⟨⟨false,9428⟩,⟨false,9677⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2008733975969⟩,⟨false,2009223235503⟩⟩, [
        ⟨⟨false,2000025914235⟩,⟨false,2000508898925⟩⟩,
        ⟨⟨true,183627777921⟩,⟨true,183495790962⟩⟩,
        ⟨⟨false,17367811361⟩,⟨false,17392683201⟩⟩, ⟨⟨true,1692818887⟩,⟨true,1688838363⟩⟩,
        ⟨⟨false,168018611⟩,⟨false,168603936⟩⟩, ⟨⟨true,17119487⟩,⟨true,17037477⟩⟩,
        ⟨⟨false,1755100⟩,⟨false,1766271⟩⟩, ⟨⟨true,184676⟩,⟨true,183161⟩⟩,
        ⟨⟨false,19306⟩,⟨false,19534⟩⟩, ⟨⟨true,2102⟩,⟨true,2036⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2008733975969⟩,⟨false,2009223235503⟩⟩,
        ⟨⟨true,184476005485⟩,⟨true,184342669255⟩⟩,
        ⟨⟨false,17452075776⟩,⟨false,17477171035⟩⟩, ⟨⟨true,1701397804⟩,⟨true,1697383991⟩⟩,
        ⟨⟨false,168899038⟩,⟨false,169489059⟩⟩, ⟨⟨true,17212024⟩,⟨true,17129372⟩⟩,
        ⟨⟨false,1764795⟩,⟨false,1776054⟩⟩, ⟨⟨true,185720⟩,⟨true,184191⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19647⟩⟩, ⟨⟨true,2115⟩,⟨true,2049⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2899306964942⟩,⟨false,2900019761654⟩⟩, [
        ⟨⟨false,2889955170713⟩,⟨false,2890660134092⟩⟩,
        ⟨⟨true,214165732915⟩,⟨true,213982521768⟩⟩,
        ⟨⟨false,18653399288⟩,⟨false,18683693867⟩⟩, ⟨⟨true,1752578941⟩,⟨true,1748165971⟩⟩,
        ⟨⟨false,170898100⟩,⟨false,171515781⟩⟩, ⟨⟨true,17266200⟩,⟨true,17181823⟩⟩,
        ⟨⟨false,1762487⟩,⟨false,1773860⟩⟩, ⟨⟨true,185096⟩,⟨true,183529⟩⟩,
        ⟨⟨false,19307⟩,⟨false,19583⟩⟩, ⟨⟨true,2134⟩,⟨true,2020⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2899306964942⟩,⟨false,2900019761654⟩⟩,
        ⟨⟨true,215043827263⟩,⟨true,214859113500⟩⟩,
        ⟨⟨false,18739106226⟩,⟨false,18769636717⟩⟩, ⟨⟨true,1761231142⟩,⟨true,1756783940⟩⟩,
        ⟨⟨false,171782238⟩,⟨false,172404683⟩⟩, ⟨⟨true,17358935⟩,⟨true,17273911⟩⟩,
        ⟨⟨false,1772192⟩,⟨false,1783653⟩⟩, ⟨⟨true,186141⟩,⟨true,184559⟩⟩,
        ⟨⟨false,19420⟩,⟨false,19696⟩⟩, ⟨⟨true,2147⟩,⟨true,2033⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3250015959842⟩,⟨false,3250839952150⟩⟩, [
        ⟨⟨false,3240514882911⟩,⟨false,3241331094657⟩⟩,
        ⟨⟨true,205768029287⟩,⟨true,205567794471⟩⟩,
        ⟨⟨false,18951400798⟩,⟨false,18982439382⟩⟩, ⟨⟨true,1740244345⟩,⟨true,1735779465⟩⟩,
        ⟨⟨false,171452472⟩,⟨false,172074206⟩⟩, ⟨⟨true,17239998⟩,⟨true,17155290⟩⟩,
        ⟨⟨false,1763752⟩,⟨false,1775184⟩⟩, ⟨⟨true,185050⟩,⟨true,183435⟩⟩,
        ⟨⟨false,19292⟩,⟨false,19616⟩⟩, ⟨⟨true,2150⟩,⟨true,1988⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3250015959842⟩,⟨false,3250839952150⟩⟩,
        ⟨⟨true,206639930691⟩,⟨true,206438212002⟩⟩,
        ⟨⟨false,19037386444⟩,⟨false,19068660248⟩⟩, ⟨⟨true,1748883391⟩,⟨true,1744384205⟩⟩,
        ⟨⟨false,172337252⟩,⟨false,172963760⟩⟩, ⟨⟨true,17332702⟩,⟨true,17247344⟩⟩,
        ⟨⟨false,1773458⟩,⟨false,1784980⟩⟩, ⟨⟨true,186095⟩,⟨true,184465⟩⟩,
        ⟨⟨false,19405⟩,⟨false,19729⟩⟩, ⟨⟨true,2163⟩,⟨true,2001⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3372687840826⟩,⟨false,3373568385473⟩⟩, [
        ⟨⟨false,3362747870742⟩,⟨false,3363620912210⟩⟩,
        ⟨⟨true,195627026918⟩,⟨true,195422099257⟩⟩,
        ⟨⟨false,19826712551⟩,⟨false,19858491804⟩⟩, ⟨⟨true,1661743856⟩,⟨true,1657200276⟩⟩,
        ⟨⟨false,178743437⟩,⟨false,179375055⟩⟩, ⟨⟨true,16541599⟩,⟨true,16455341⟩⟩,
        ⟨⟨false,1832448⟩,⟨false,1844137⟩⟩, ⟨⟨true,178154⟩,⟨true,176474⟩⟩,
        ⟨⟨false,19979⟩,⟨false,20353⟩⟩, ⟨⟨true,2100⟩,⟨true,1890⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3372687840826⟩,⟨false,3373568385473⟩⟩,
        ⟨⟨true,196459569112⟩,⟨true,196253161081⟩⟩,
        ⟨⟨false,19916355188⟩,⟨false,19948368822⟩⟩, ⟨⟨true,1670032391⟩,⟨true,1665454617⟩⟩,
        ⟨⟨false,179662710⟩,⟨false,180299117⟩⟩, ⟨⟨true,16630833⟩,⟨true,16543915⟩⟩,
        ⟨⟨false,1842510⟩,⟨false,1854289⟩⟩, ⟨⟨true,179162⟩,⟨true,177465⟩⟩,
        ⟨⟨false,20095⟩,⟨false,20469⟩⟩, ⟨⟨true,2112⟩,⟨true,1901⟩⟩,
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
        (hz : (⟨⟨false,1039382085632⟩,⟨false,1043677052928⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1039382085632⟩,⟨false,1043677052928⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z92B0
