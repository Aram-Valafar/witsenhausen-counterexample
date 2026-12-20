import Discharge.CalEarly.P1Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z31B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z31D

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

private def midA : Iv := ⟨⟨false,7246410852202⟩,⟨false,7249671544670⟩⟩
private def halfA : Iv := ⟨⟨false,3665807464103⟩,⟨false,3665846716435⟩⟩
private def midB : Iv := ⟨⟨false,14709314265078⟩,⟨false,14712691871183⟩⟩
private def halfB : Iv := ⟨⟨false,3797095948768⟩,⟨false,3797173610083⟩⟩
private def midDiff : Iv := ⟨⟨true,7463020326516⟩,⟨true,7462903412874⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706923993246⟩,⟨true,3706861323331⟩⟩,
    ⟨⟨false,128642567622⟩,⟨false,128642655525⟩⟩, ⟨⟨false,435480925⟩,⟨false,435664674⟩⟩,
    ⟨⟨true,20250324⟩,⟨true,20248296⟩⟩, ⟨⟨true,484033⟩,⟨true,483857⟩⟩,
    ⟨⟨false,23836⟩,⟨false,23844⟩⟩, ⟨⟨false,529⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706860421784⟩,⟨false,3706924950114⟩⟩,
    ⟨⟨false,129408330402⟩,⟨false,129409023356⟩⟩, ⟨⟨false,819536443⟩,⟨false,819695671⟩⟩,
    ⟨⟨true,15707790⟩,⟨true,15706133⟩⟩, ⟨⟨true,774179⟩,⟨true,774071⟩⟩,
    ⟨⟨false,14973⟩,⟨false,14979⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,936433211595⟩,⟨false,936733963445⟩⟩, [
        ⟨⟨false,932598945048⟩,⟨false,932905004352⟩⟩,
        ⟨⟨true,83058153694⟩,⟨true,82969656409⟩⟩, ⟨⟨false,7637677908⟩,⟨false,7653349695⟩⟩,
        ⟨⟨true,727015463⟩,⟨true,724673340⟩⟩, ⟨⟨false,70572009⟩,⟨false,70896409⟩⟩,
        ⟨⟨true,7068359⟩,⟨true,7025153⟩⟩, ⟨⟨false,712207⟩,⟨false,717856⟩⟩,
        ⟨⟨true,74045⟩,⟨true,73289⟩⟩, ⟨⟨false,7622⟩,⟨false,7749⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,936433211595⟩,⟨false,936733963445⟩⟩,
        ⟨⟨true,83422090580⟩,⟨true,83333328267⟩⟩, ⟨⟨false,7673097697⟩,⟨false,7688843132⟩⟩,
        ⟨⟨true,730554398⟩,⟨true,728199602⟩⟩, ⟨⟨false,70929548⟩,⟨false,71255827⟩⟩,
        ⟨⟨true,7105424⟩,⟨true,7061956⟩⟩, ⟨⟨false,716044⟩,⟨false,721727⟩⟩,
        ⟨⟨true,74453⟩,⟨true,73692⟩⟩, ⟨⟨false,7666⟩,⟨false,7792⟩⟩, ⟨⟨true,839⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1612834439728⟩,⟨false,1613216375540⟩⟩, [
        ⟨⟨false,1608570863407⟩,⟨false,1608958488299⟩⟩,
        ⟨⟨true,104350974534⟩,⟨true,104210833083⟩⟩, ⟨⟨false,8493101683⟩,⟨false,8513489158⟩⟩,
        ⟨⟨true,765621834⟩,⟨true,762936351⟩⟩, ⟨⟨false,72385176⟩,⟨false,72733656⟩⟩,
        ⟨⟨true,7159151⟩,⟨true,7114261⟩⟩, ⟨⟨false,716683⟩,⟨false,722482⟩⟩,
        ⟨⟨true,74306⟩,⟨true,73502⟩⟩, ⟨⟨false,7615⟩,⟨false,7790⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1612834439728⟩,⟨false,1613216375540⟩⟩,
        ⟨⟨true,104734171433⟩,⟨true,104593702036⟩⟩, ⟨⟨false,8529431269⟩,⟨false,8549899136⟩⟩,
        ⟨⟨true,769206049⟩,⟨true,766507344⟩⟩, ⟨⟨false,72744970⟩,⟨false,73095369⟩⟩,
        ⟨⟨true,7196336⟩,⟨true,7151180⟩⟩, ⟨⟨false,720526⟩,⟨false,726358⟩⟩,
        ⟨⟨true,74715⟩,⟨true,73905⟩⟩, ⟨⟨false,7659⟩,⟨false,7833⟩⟩, ⟨⟨true,871⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2050406212601⟩,⟨false,2050848383112⟩⟩, [
        ⟨⟨false,2045927181198⟩,⟨false,2046375424913⟩⟩,
        ⟨⟨true,92777445467⟩,⟨true,92602908189⟩⟩, ⟨⟨false,8922418060⟩,⟨false,8944806678⟩⟩,
        ⟨⟨true,747400880⟩,⟨true,744575063⟩⟩, ⟨⟨false,73216834⟩,⟨false,73574990⟩⟩,
        ⟨⟨true,7119455⟩,⟨true,7073870⟩⟩, ⟨⟨false,718621⟩,⟨false,724501⟩⟩,
        ⟨⟨true,74228⟩,⟨true,73374⟩⟩, ⟨⟨false,7602⟩,⟨false,7825⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2050406212601⟩,⟨false,2050848383112⟩⟩,
        ⟨⟨true,93151471566⟩,⟨true,92976646845⟩⟩, ⟨⟨false,8959165146⟩,⟨false,8981636142⟩⟩,
        ⟨⟨true,750965146⟩,⟨true,748125937⟩⟩, ⟨⟨false,73577609⟩,⟨false,73937701⟩⟩,
        ⟨⟨true,7156591⟩,⟨true,7110739⟩⟩, ⟨⟨false,722466⟩,⟨false,728380⟩⟩,
        ⟨⟨true,74636⟩,⟨true,73777⟩⟩, ⟨⟨false,7646⟩,⟨false,7868⟩⟩, ⟨⟨true,887⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2303923706439⟩,⟨false,2304462439379⟩⟩, [
        ⟨⟨false,2298497472771⟩,⟨false,2299043363230⟩⟩,
        ⟨⟨true,71361348599⟩,⟨true,71161388571⟩⟩, ⟨⟨false,10809959507⟩,⟨false,10835747514⟩⟩,
        ⟨⟨true,574968643⟩,⟨true,571714489⟩⟩, ⟨⟨false,89478896⟩,⟨false,89896114⟩⟩,
        ⟨⟨true,5542695⟩,⟨true,5489208⟩⟩, ⟨⟨false,875122⟩,⟨false,882061⟩⟩,
        ⟨⟨true,58399⟩,⟨true,57383⟩⟩, ⟨⟨false,9211⟩,⟨false,9492⟩⟩, ⟨⟨true,738⟩,⟨true,540⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2303923706439⟩,⟨false,2304462439379⟩⟩,
        ⟨⟨true,71648831394⟩,⟨true,71448628388⟩⟩, ⟨⟨false,10854873785⟩,⟨false,10880740690⟩⟩,
        ⟨⟨true,577741159⟩,⟨true,574472419⟩⟩, ⟨⟨false,89918253⟩,⟨false,90337684⟩⟩,
        ⟨⟨true,5571876⟩,⟨true,5518078⟩⟩, ⟨⟨false,879782⟩,⟨false,886767⟩⟩,
        ⟨⟨true,58721⟩,⟨true,57702⟩⟩, ⟨⟨false,9265⟩,⟨false,9546⟩⟩, ⟨⟨true,740⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1956952197245⟩,⟨false,1957941778569⟩⟩, [
        ⟨⟨false,1948490343451⟩,⟨false,1949479523249⟩⟩,
        ⟨⟨true,178704313215⟩,⟨true,178441065387⟩⟩,
        ⟨⟨false,16860939883⟩,⟨false,16905602496⟩⟩, ⟨⟨true,1643584595⟩,⟨true,1637015768⟩⟩,
        ⟨⟨false,162631399⟩,⟨false,163536099⟩⟩, ⟨⟨true,16589841⟩,⟨true,16469517⟩⟩,
        ⟨⟨false,1694507⟩,⟨false,1710211⟩⟩, ⟨⟨true,178678⟩,⟨true,176630⟩⟩,
        ⟨⟨false,18597⟩,⟨false,18891⟩⟩, ⟨⟨true,2032⟩,⟨true,1960⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1956952197245⟩,⟨false,1957941778569⟩⟩,
        ⟨⟨true,179527110486⟩,⟨true,179262707106⟩⟩,
        ⟨⟨false,16942575417⟩,⟨false,16987476922⟩⟩, ⟨⟨true,1651890747⟩,⟨true,1645283770⟩⟩,
        ⟨⟨false,163482168⟩,⟨false,164392382⟩⟩, ⟨⟨true,16679294⟩,⟨true,16558215⟩⟩,
        ⟨⟨false,1703857⟩,⟨false,1719663⟩⟩, ⟨⟨true,179686⟩,⟨true,177625⟩⟩,
        ⟨⟨false,18703⟩,⟨false,19000⟩⟩, ⟨⟨true,2046⟩,⟨true,1969⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2838979346214⟩,⟨false,2840268919279⟩⟩, [
        ⟨⟨false,2829883249576⟩,⟨false,2831172155123⟩⟩,
        ⟨⟨true,208852396671⟩,⟨true,208496471260⟩⟩,
        ⟨⟨false,18124907752⟩,⟨false,18177717786⟩⟩, ⟨⟨true,1702386159⟩,⟨true,1695217109⟩⟩,
        ⟨⟨false,165450673⟩,⟨false,166397823⟩⟩, ⟨⟨true,16733878⟩,⟨true,16610585⟩⟩,
        ⟨⟨false,1701712⟩,⟨false,1717652⟩⟩, ⟨⟨true,179092⟩,⟨true,176987⟩⟩,
        ⟨⟨false,18598⟩,⟨false,18940⟩⟩, ⟨⟨true,2064⟩,⟨true,1944⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2838979346214⟩,⟨false,2840268919279⟩⟩,
        ⟨⟨true,209704525264⟩,⟨true,209347318645⟩⟩,
        ⟨⟨false,18207958241⟩,⟨false,18261019577⟩⟩, ⟨⟨true,1710764131⟩,⟨true,1703555937⟩⟩,
        ⟨⟨false,166305070⟩,⟨false,167257804⟩⟩, ⟨⟨true,16823523⟩,⟨true,16699473⟩⟩,
        ⟨⟨false,1711072⟩,⟨false,1727114⟩⟩, ⟨⟨true,180100⟩,⟨true,177983⟩⟩,
        ⟨⟨false,18704⟩,⟨false,19049⟩⟩, ⟨⟨true,2078⟩,⟨true,1953⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3192191367267⟩,⟨false,3193614849786⟩⟩, [
        ⟨⟨false,3182943727207⟩,⟨false,3184366951548⟩⟩,
        ⟨⟨true,200362080990⟩,⟨true,199972598787⟩⟩,
        ⟨⟨false,18426673666⟩,⟨false,18481024240⟩⟩, ⟨⟨true,1689884203⟩,⟨true,1682620302⟩⟩,
        ⟨⟨false,166012900⟩,⟨false,166966489⟩⟩, ⟨⟨true,16707293⟩,⟨true,16583536⟩⟩,
        ⟨⟨false,1702997⟩,⟨false,1719005⟩⟩, ⟨⟨true,179046⟩,⟨true,176893⟩⟩,
        ⟨⟨false,18583⟩,⟨false,18973⟩⟩, ⟨⟨true,2080⟩,⟨true,1912⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3192191367267⟩,⟨false,3193614849786⟩⟩,
        ⟨⟨true,201207919060⟩,⟨true,200817180642⟩⟩,
        ⟨⟨false,18510007379⟩,⟨false,18564608578⟩⟩, ⟨⟨true,1698248810⟩,⟨true,1690945667⟩⟩,
        ⟨⟨false,166867951⟩,⟨false,167827135⟩⟩, ⟨⟨true,16796906⟩,⟨true,16672391⟩⟩,
        ⟨⟨false,1712358⟩,⟨false,1728468⟩⟩, ⟨⟨true,180054⟩,⟨true,177889⟩⟩,
        ⟨⟨false,18689⟩,⟨false,19082⟩⟩, ⟨⟨true,2094⟩,⟨true,1921⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3317857882681⟩,⟨false,3319368861220⟩⟩, [
        ⟨⟨false,3308159525930⟩,⟨false,3309670871389⟩⟩,
        ⟨⟨true,189965982675⟩,⟨true,189563377427⟩⟩,
        ⟨⟨false,19324640872⟩,⟨false,19380917263⟩⟩, ⟨⟨true,1609300886⟩,⟨true,1601813986⟩⟩,
        ⟨⟨false,173501253⟩,⟨false,174481562⟩⟩, ⟨⟨true,15989693⟩,⟨true,15862443⟩⟩,
        ⟨⟨false,1773600⟩,⟨false,1790089⟩⟩, ⟨⟨true,171956⟩,⟨true,169711⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19732⟩⟩, ⟨⟨true,2027⟩,⟨true,1810⟩⟩,
        ⟨⟨false,147⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3317857882681⟩,⟨false,3319368861220⟩⟩,
        ⟨⟨true,190771377816⟩,⟨true,190367527316⟩⟩,
        ⟨⟨false,19411734224⟩,⟨false,19468261410⟩⟩, ⟨⟨true,1617305002⟩,⟨true,1609778712⟩⟩,
        ⟨⟨false,174391780⟩,⟨false,175377759⟩⟩, ⟨⟨true,16075737⟩,⟨true,15947714⟩⟩,
        ⟨⟨false,1783326⟩,⟨false,1799921⟩⟩, ⟨⟨true,172925⟩,⟨true,170668⟩⟩,
        ⟨⟨false,19399⟩,⟨false,19845⟩⟩, ⟨⟨true,2040⟩,⟨true,1819⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,223338299392⟩,⟨true,206158430208⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,223338299392⟩,⟨true,206158430208⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z31B1
