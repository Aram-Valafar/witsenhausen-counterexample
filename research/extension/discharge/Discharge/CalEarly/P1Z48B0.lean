import Discharge.CalEarly.P1Z48D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z48B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z48D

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

private def midA : Iv := ⟨⟨false,7354003851872⟩,⟨false,7357264821357⟩⟩
private def halfA : Iv := ⟨⟨false,3667097825038⟩,⟨false,3667137217002⟩⟩
private def midB : Iv := ⟨⟨false,14820755829611⟩,⟨false,14824133982212⟩⟩
private def halfB : Iv := ⟨⟨false,3799654152696⟩,⟨false,3799731943859⟩⟩
private def midDiff : Iv := ⟨⟨true,7466869160857⟩,⟨true,7466751977736⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709003254580⟩,⟨true,3708938395936⟩⟩,
    ⟨⟨false,128645423669⟩,⟨false,128645512721⟩⟩, ⟨⟨false,441537670⟩,⟨false,441721518⟩⟩,
    ⟨⟨true,20183709⟩,⟨true,20181679⟩⟩, ⟨⟨true,489663⟩,⟨true,489486⟩⟩,
    ⟨⟨false,23685⟩,⟨false,23694⟩⟩, ⟨⟨false,535⟩,⟨false,538⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708939240519⟩,⟨false,3709002465301⟩⟩,
    ⟨⟨false,129431089625⟩,⟨false,129431785560⟩⟩, ⟨⟨false,824786894⟩,⟨false,824946177⟩⟩,
    ⟨⟨true,15653632⟩,⟨true,15651971⟩⟩, ⟨⟨true,777578⟩,⟨true,777470⟩⟩,
    ⟨⟨false,14881⟩,⟨false,14888⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,945922071631⟩,⟨false,946225154372⟩⟩, [
        ⟨⟨false,942051020514⟩,⟨false,942359654293⟩⟩,
        ⟨⟨true,83877402889⟩,⟨true,83785769171⟩⟩, ⟨⟨false,7710573226⟩,⟨false,7726787891⟩⟩,
        ⟨⟨true,733789206⟩,⟨true,731371356⟩⟩, ⟨⟨false,71201699⟩,⟨false,71535844⟩⟩,
        ⟨⟨true,7129836⟩,⟨true,7085424⟩⟩, ⟨⟨false,718053⟩,⟨false,723854⟩⟩,
        ⟨⟨true,74636⟩,⟨true,73861⟩⟩, ⟨⟨false,7681⟩,⟨false,7807⟩⟩, ⟨⟨true,842⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,945922071631⟩,⟨false,946225154372⟩⟩,
        ⟨⟨true,84244714347⟩,⟨true,84152817550⟩⟩, ⟨⟨false,7746310491⟩,⟨false,7762599885⟩⟩,
        ⟨⟨true,737358768⟩,⟨true,734928014⟩⟩, ⟨⟨false,71562183⟩,⟨false,71898255⟩⟩,
        ⟨⟨true,7167197⟩,⟨true,7122516⟩⟩, ⟨⟨false,721917⟩,⟨false,727755⟩⟩,
        ⟨⟨true,75048⟩,⟨true,74268⟩⟩, ⟨⟨false,7723⟩,⟨false,7852⟩⟩, ⟨⟨true,848⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1624721583303⟩,⟨false,1625107369539⟩⟩, [
        ⟨⟨false,1620420227225⟩,⟨false,1620811819422⟩⟩,
        ⟨⟨true,105232758145⟩,⟨true,105087733534⟩⟩, ⟨⟨false,8568057087⟩,⟨false,8589100374⟩⟩,
        ⟨⟨true,772470130⟩,⟨true,769702057⟩⟩, ⟨⟨false,73016734⟩,⟨false,73375371⟩⟩,
        ⟨⟨true,7220672⟩,⟨true,7174553⟩⟩, ⟨⟨false,722525⟩,⟨false,728477⟩⟩,
        ⟨⟨true,74897⟩,⟨true,74074⟩⟩, ⟨⟨false,7674⟩,⟨false,7848⟩⟩, ⟨⟨true,874⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1624721583303⟩,⟨false,1625107369539⟩⟩,
        ⟨⟨true,105619365120⟩,⟨true,105474014636⟩⟩, ⟨⟨false,8604705150⟩,⟨false,8625829983⟩⟩,
        ⟨⟨true,776084991⟩,⟨true,773303459⟩⟩, ⟨⟨false,73379471⟩,⟨false,73740078⟩⟩,
        ⟨⟨true,7258154⟩,⟨true,7211759⟩⟩, ⟨⟨false,726394⟩,⟨false,732384⟩⟩,
        ⟨⟨true,75310⟩,⟨true,74481⟩⟩, ⟨⟨false,7716⟩,⟨false,7893⟩⟩, ⟨⟨true,880⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2060948053420⟩,⟨false,2061394824436⟩⟩, [
        ⟨⟨false,2056431662152⟩,⟨false,2056884648621⟩⟩,
        ⟨⟨true,93686177261⟩,⟨true,93505902045⟩⟩, ⟨⟨false,8996490008⟩,⟨false,9019571350⟩⟩,
        ⟨⟨true,754276787⟩,⟨true,751366329⟩⟩, ⟨⟨false,73847695⟩,⟨false,74216131⟩⟩,
        ⟨⟨true,7180978⟩,⟨true,7134160⟩⟩, ⟨⟨false,724463⟩,⟨false,730499⟩⟩,
        ⟨⟨true,74818⟩,⟨true,73946⟩⟩, ⟨⟨false,7661⟩,⟨false,7883⟩⟩, ⟨⟨true,890⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2060948053420⟩,⟨false,2061394824436⟩⟩,
        ⟨⟨true,94063626616⟩,⟨true,93883066259⟩⟩, ⟨⟨false,9033555262⟩,⟨false,9056720119⟩⟩,
        ⟨⟨true,757871700⟩,⟨true,754947609⟩⟩, ⟨⟨false,74211418⟩,⟨false,74581831⟩⟩,
        ⟨⟨true,7218410⟩,⟨true,7171314⟩⟩, ⟨⟨false,728335⟩,⟨false,734407⟩⟩,
        ⟨⟨true,75231⟩,⟨true,74353⟩⟩, ⟨⟨false,7703⟩,⟨false,7928⟩⟩, ⟨⟨true,896⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2311999440926⟩,⟨false,2312542552505⟩⟩, [
        ⟨⟨false,2306544466477⟩,⟨false,2307094913090⟩⟩,
        ⟨⟨true,72471923206⟩,⟨true,72265951725⟩⟩, ⟨⟨false,10866762639⟩,⟨false,10893303921⟩⟩,
        ⟨⟨true,583374744⟩,⟨true,580028961⟩⟩, ⟨⟨false,89970072⟩,⟨false,90398315⟩⟩,
        ⟨⟨true,5617282⟩,⟨true,5562480⟩⟩, ⟨⟨false,879718⟩,⟨false,886823⟩⟩,
        ⟨⟨true,59110⟩,⟨true,58073⟩⟩, ⟨⟨false,9262⟩,⟨false,9537⟩⟩, ⟨⟨true,745⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2311999440926⟩,⟨false,2312542552505⟩⟩,
        ⟨⟨true,72763593748⟩,⟨true,72557382576⟩⟩, ⟨⟨false,10911925226⟩,⟨false,10938546638⟩⟩,
        ⟨⟨true,586184431⟩,⟨true,582823823⟩⟩, ⟨⟨false,90411754⟩,⟨false,90842254⟩⟩,
        ⟨⟨true,5646818⟩,⟨true,5591698⟩⟩, ⟨⟨false,884402⟩,⟨false,891548⟩⟩,
        ⟨⟨true,59438⟩,⟨true,58396⟩⟩, ⟨⟨false,9312⟩,⟨false,9590⟩⟩, ⟨⟨true,750⟩,⟨true,550⟩⟩,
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
    ⟨true, ⟨⟨false,1979993500427⟩,⟨false,1981003296878⟩⟩, [
        ⟨⟨false,1971413020675⟩,⟨false,1972422112946⟩⟩,
        ⟨⟨true,181016440128⟩,⟨true,180750982733⟩⟩,
        ⟨⟨false,17097673552⟩,⟨false,17142671791⟩⟩, ⟨⟨true,1668287243⟩,⟨true,1661664529⟩⟩,
        ⟨⟨false,165234462⟩,⟨false,166147554⟩⟩, ⟨⟨true,16869405⟩,⟨true,16747824⟩⟩,
        ⟨⟨false,1724581⟩,⟨false,1740462⟩⟩, ⟨⟨true,181985⟩,⟨true,179908⟩⟩,
        ⟨⟨false,18958⟩,⟨false,19254⟩⟩, ⟨⟨true,2073⟩,⟨true,1997⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1979993500427⟩,⟨false,1981003296878⟩⟩,
        ⟨⟨true,181851628382⟩,⟨true,181584979061⟩⟩,
        ⟨⟨false,17180614113⟩,⟨false,17225856012⟩⟩, ⟨⟨true,1676733600⟩,⟨true,1670072087⟩⟩,
        ⟨⟨false,166100315⟩,⟨false,167019005⟩⟩, ⟨⟨true,16960521⟩,⟨true,16838164⟩⟩,
        ⟨⟨false,1734108⟩,⟨false,1750096⟩⟩, ⟨⟨true,183012⟩,⟨true,180919⟩⟩,
        ⟨⟨false,19068⟩,⟨false,19365⟩⟩, ⟨⟨true,2086⟩,⟨true,2010⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2865839162861⟩,⟨false,2867154380372⟩⟩, [
        ⟨⟨false,2856618670450⟩,⟨false,2857932871801⟩⟩,
        ⟨⟨true,211385079897⟩,⟨true,211027148343⟩⟩,
        ⟨⟨false,18373213963⟩,⟨false,18426368543⟩⟩, ⟨⟨true,1727714826⟩,⟨true,1720489700⟩⟩,
        ⟨⟨false,168088042⟩,⟨false,169043826⟩⟩, ⟨⟨true,17015374⟩,⟨true,16890803⟩⟩,
        ⟨⟨false,1731895⟩,⟨false,1748013⟩⟩, ⟨⟨true,182404⟩,⟨true,180272⟩⟩,
        ⟨⟨false,18959⟩,⟨false,19303⟩⟩, ⟨⟨true,2105⟩,⟨true,1981⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2865839162861⟩,⟨false,2867154380372⟩⟩,
        ⟨⟨true,212249913383⟩,⟨true,211890661833⟩⟩,
        ⟨⟨false,18457586624⟩,⟨false,18510997438⟩⟩, ⟨⟨true,1736233970⟩,⟨true,1728969040⟩⟩,
        ⟨⟨false,168957575⟩,⟨false,169919036⟩⟩, ⟨⟨true,17106688⟩,⟨true,16981335⟩⟩,
        ⟨⟨false,1741432⟩,⟨false,1757658⟩⟩, ⟨⟨true,183432⟩,⟨true,181284⟩⟩,
        ⟨⟨false,19069⟩,⟨false,19414⟩⟩, ⟨⟨true,2118⟩,⟨true,1994⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3217914278148⟩,⟨false,3219364752596⟩⟩, [
        ⟨⟨false,3208543538725⟩,⟨false,3209993394312⟩⟩,
        ⟨⟨true,202954639324⟩,⟨true,202563595079⟩⟩,
        ⟨⟨false,18672414007⟩,⟨false,18727082356⟩⟩, ⟨⟨true,1715334488⟩,⟨true,1708016383⟩⟩,
        ⟨⟨false,168644181⟩,⟨false,169606288⟩⟩, ⟨⟨true,16989108⟩,⟨true,16864073⟩⟩,
        ⟨⟨false,1733163⟩,⟨false,1749350⟩⟩, ⟨⟨true,182358⟩,⟨true,180178⟩⟩,
        ⟨⟨false,18944⟩,⟨false,19336⟩⟩, ⟨⟨true,2121⟩,⟨true,1949⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3217914278148⟩,⟨false,3219364752596⟩⟩,
        ⟨⟨true,203813243806⟩,⟨true,203420904148⟩⟩,
        ⟨⟨false,18757066816⟩,⟨false,18811990729⟩⟩, ⟨⟨true,1723840421⟩,⟨true,1716482419⟩⟩,
        ⟨⟨false,169514360⟩,⟨false,170482153⟩⟩, ⟨⟨true,17080388⟩,⟨true,16954573⟩⟩,
        ⟨⟨false,1742702⟩,⟨false,1758995⟩⟩, ⟨⟨true,183386⟩,⟨true,181190⟩⟩,
        ⟨⟨false,19054⟩,⟨false,19447⟩⟩, ⟨⟨true,2134⟩,⟨true,1962⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3342215141843⟩,⟨false,3343752929056⟩⟩, [
        ⟨⟨false,3332399407857⟩,⟨false,3333937182738⟩⟩,
        ⟨⟨true,192681156652⟩,⟨true,192277283904⟩⟩,
        ⟨⟨false,19559004486⟩,⟨false,19615554096⟩⟩, ⟨⟨true,1635836482⟩,⟨true,1628300988⟩⟩,
        ⟨⟨false,176026307⟩,⟨false,177014411⟩⟩, ⟨⟨true,16282148⟩,⟨true,16153716⟩⟩,
        ⟨⟨false,1802681⟩,⟨false,1819334⟩⟩, ⟨⟨true,175379⟩,⟨true,173110⟩⟩,
        ⟨⟨false,19637⟩,⟨false,20084⟩⟩, ⟨⟨true,2069⟩,⟨true,1849⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3342215141843⟩,⟨false,3343752929056⟩⟩,
        ⟨⟨true,193499863987⟩,⟨true,193094706014⟩⟩,
        ⟨⟨false,19647363493⟩,⟨false,19704168860⟩⟩, ⟨⟨true,1643987272⟩,⟨true,1636411749⟩⟩,
        ⟨⟨false,176931422⟩,⟨false,177925276⟩⟩, ⟨⟨true,16369915⟩,⟨true,16240688⟩⟩,
        ⟨⟨false,1812579⟩,⟨false,1829343⟩⟩, ⟨⟨true,176372⟩,⟨true,174084⟩⟩,
        ⟨⟨false,19753⟩,⟨false,20197⟩⟩, ⟨⟨true,2082⟩,⟨true,1862⟩⟩,
        ⟨⟨false,150⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,343597383680⟩,⟨false,360777252864⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,343597383680⟩,⟨false,360777252864⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z48B0
