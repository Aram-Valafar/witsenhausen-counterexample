import Discharge.CalEarly.P1Z98D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z98B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z98D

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

private def midA : Iv := ⟨⟨false,7496703638160⟩,⟨false,7497519256077⟩⟩
private def halfA : Iv := ⟨⟨false,3668837535304⟩,⟨false,3668847572619⟩⟩
private def midB : Iv := ⟨⟨false,14968613792595⟩,⟨false,14969459072007⟩⟩
private def halfB : Iv := ⟨⟨false,3803072619125⟩,⟨false,3803092243316⟩⟩
private def midDiff : Iv := ⟨⟨true,7471939815932⟩,⟨true,7471910154432⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711738743873⟩,⟨true,3711721520540⟩⟩,
    ⟨⟨false,128649452273⟩,⟨false,128649476130⟩⟩, ⟨⟨false,449547098⟩,⟨false,449593201⟩⟩,
    ⟨⟨true,20094785⟩,⟨true,20094267⟩⟩, ⟨⟨true,496924⟩,⟨true,496875⟩⟩,
    ⟨⟨false,23491⟩,⟨false,23498⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711722134808⟩,⟨false,3711738133047⟩⟩,
    ⟨⟨false,129461883992⟩,⟨false,129462062039⟩⟩, ⟨⟨false,831736801⟩,⟨false,831776702⟩⟩,
    ⟨⟨true,15582788⟩,⟨true,15582359⟩⟩, ⟨⟨true,782003⟩,⟨true,781971⟩⟩,
    ⟨⟨false,14765⟩,⟨false,14770⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958675249316⟩,⟨false,958759312502⟩⟩, [
        ⟨⟨false,954747283476⟩,⟨false,954834134592⟩⟩,
        ⟨⟨true,85041882603⟩,⟨true,85010721713⟩⟩, ⟨⟨false,7831396824⟩,⟨false,7838557795⟩⟩,
        ⟨⟨true,744781900⟩,⟨true,743532002⟩⟩, ⟨⟨false,72447791⟩,⟨false,72639759⟩⟩,
        ⟨⟨true,7242660⟩,⟨true,7215107⟩⟩, ⟨⟨false,731735⟩,⟨false,735554⟩⟩,
        ⟨⟨true,75864⟩,⟨true,75320⟩⟩, ⟨⟨false,7839⟩,⟨false,7938⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958675249316⟩,⟨false,958759312502⟩⟩,
        ⟨⟨true,85415039589⟩,⟨true,85383532023⟩⟩, ⟨⟨false,7867727113⟩,⟨false,7874955013⟩⟩,
        ⟨⟨true,748411119⟩,⟨true,747150599⟩⟩, ⟨⟨false,72814823⟩,⟨false,73008341⟩⟩,
        ⟨⟨true,7280665⟩,⟨true,7252903⟩⟩, ⟨⟨false,735671⟩,⟨false,739525⟩⟩,
        ⟨⟨true,76283⟩,⟨true,75736⟩⟩, ⟨⟨false,7880⟩,⟨false,7984⟩⟩, ⟨⟨true,862⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,116⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640676238946⟩,⟨false,1640789794090⟩⟩, [
        ⟨⟨false,1636314658022⟩,⟨false,1636430296971⟩⟩,
        ⟨⟨true,106538985189⟩,⟨true,106485782124⟩⟩, ⟨⟨false,8697414878⟩,⟨false,8707484369⟩⟩,
        ⟨⟨true,783788699⟩,⟨true,782302699⟩⟩, ⟨⟨false,74286179⟩,⟨false,74495921⟩⟩,
        ⟨⟨true,7334368⟩,⟨true,7305500⟩⟩, ⟨⟨false,736277⟩,⟨false,740224⟩⟩,
        ⟨⟨true,76129⟩,⟨true,75535⟩⟩, ⟨⟨false,7832⟩,⟨false,7979⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640676238946⟩,⟨false,1640789794090⟩⟩,
        ⟨⟨true,106931638007⟩,⟨true,106878008118⟩⟩, ⟨⟨false,8734665990⟩,⟨false,8744809190⟩⟩,
        ⟨⟨true,787463731⟩,⟨true,785966591⟩⟩, ⟨⟨false,74655500⟩,⟨false,74866822⟩⟩,
        ⟨⟨true,7372491⟩,⟨true,7343414⟩⟩, ⟨⟨false,740219⟩,⟨false,744200⟩⟩,
        ⟨⟨true,76548⟩,⟨true,75951⟩⟩, ⟨⟨false,7873⟩,⟨false,8025⟩⟩, ⟨⟨true,894⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,148⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2075155452168⟩,⟨false,2075300600948⟩⟩, [
        ⟨⟨false,2070580922821⟩,⟨false,2070728089050⟩⟩,
        ⟨⟨true,95065476838⟩,⟨true,94997057842⟩⟩, ⟨⟨false,9122683708⟩,⟨false,9133728368⟩⟩,
        ⟨⟨true,765743323⟩,⟨true,764174079⟩⟩, ⟨⟨false,75109898⟩,⟨false,75326072⟩⟩,
        ⟨⟨true,7295037⟩,⟨true,7265666⟩⟩, ⟨⟨false,738198⟩,⟨false,742214⟩⟩,
        ⟨⟨true,76051⟩,⟨true,75409⟩⟩, ⟨⟨false,7819⟩,⟨false,8014⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2075155452168⟩,⟨false,2075300600948⟩⟩,
        ⟨⟨true,95449065151⟩,⟨true,95380251447⟩⟩, ⟨⟨false,9160347586⟩,⟨false,9171467844⟩⟩,
        ⟨⟨true,769398626⟩,⟨true,767818095⟩⟩, ⟨⟨false,75480190⟩,⟨false,75697954⟩⟩,
        ⟨⟨true,7333111⟩,⟨true,7303531⟩⟩, ⟨⟨false,742142⟩,⟨false,746192⟩⟩,
        ⟨⟨true,76470⟩,⟨true,75825⟩⟩, ⟨⟨false,7860⟩,⟨false,8060⟩⟩, ⟨⟨true,910⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,180⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2323025291824⟩,⟨false,2323211367868⟩⟩, [
        ⟨⟨false,2317526107733⟩,⟨false,2317714621796⟩⟩,
        ⟨⟨true,74133104959⟩,⟨true,74054941596⟩⟩, ⟨⟨false,10967015612⟩,⟨false,10979213702⟩⟩,
        ⟨⟨true,597300473⟩,⟨true,595585431⟩⟩, ⟨⟨false,90992932⟩,⟨false,91234482⟩⟩,
        ⟨⟨true,5755173⟩,⟨true,5721817⟩⟩, ⟨⟨false,891035⟩,⟨false,895659⟩⟩,
        ⟨⟨true,60591⟩,⟨true,59839⟩⟩, ⟨⟨false,9392⟩,⟨false,9635⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2323025291824⟩,⟨false,2323211367868⟩⟩,
        ⟨⟨true,74432229759⟩,⟨true,74353696862⟩⟩, ⟨⟨false,11012649175⟩,⟨false,11024917568⟩⟩,
        ⟨⟨true,600183217⟩,⟨true,598456263⟩⟩, ⟨⟨false,91439904⟩,⟨false,91683228⟩⟩,
        ⟨⟨true,5785481⟩,⟨true,5751891⟩⟩, ⟨⟨false,895777⟩,⟨false,900440⟩⟩,
        ⟨⟨true,60927⟩,⟨true,60172⟩⟩, ⟨⟨false,9443⟩,⟨false,9693⟩⟩, ⟨⟨true,768⟩,⟨true,572⟩⟩,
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
    ⟨true, ⟨⟨false,2011062106249⟩,⟨false,2011552719226⟩⟩, [
        ⟨⟨false,2002345734767⟩,⟨false,2002830061474⟩⟩,
        ⟨⟨true,183821589304⟩,⟨true,183689291865⟩⟩,
        ⟨⟨false,17384385127⟩,⟨false,17409306978⟩⟩, ⟨⟨true,1694272600⟩,⟨true,1690285062⟩⟩,
        ⟨⟨false,168146253⟩,⟨false,168732495⟩⟩, ⟨⟨true,17130883⟩,⟨true,17048762⟩⟩,
        ⟨⟨false,1756088⟩,⟨false,1767280⟩⟩, ⟨⟨true,184762⟩,⟨true,183243⟩⟩,
        ⟨⟨false,19314⟩,⟨false,19543⟩⟩, ⟨⟨true,2105⟩,⟨true,2038⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2011062106249⟩,⟨false,2011552719226⟩⟩,
        ⟨⟨true,184670544475⟩,⟨true,184536895599⟩⟩,
        ⟨⟨false,17468713549⟩,⟨false,17493859155⟩⟩, ⟨⟨true,1702857218⟩,⟨true,1698836353⟩⟩,
        ⟨⟨false,169027182⟩,⟨false,169618117⟩⟩, ⟨⟨true,17223467⟩,⟨true,17140704⟩⟩,
        ⟨⟨false,1765789⟩,⟨false,1777060⟩⟩, ⟨⟨true,185806⟩,⟨true,184277⟩⟩,
        ⟨⟨false,19427⟩,⟨false,19656⟩⟩, ⟨⟨true,2117⟩,⟨true,2050⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2902016375026⟩,⟨false,2902731017983⟩⟩, [
        ⟨⟨false,2892656308209⟩,⟨false,2893363105433⟩⟩,
        ⟨⟨true,214363675078⟩,⟨true,214180078776⟩⟩,
        ⟨⟨false,18669897602⟩,⟨false,18700247084⟩⟩, ⟨⟨true,1754017378⟩,⟨true,1749597143⟩⟩,
        ⟨⟨false,171024384⟩,⟨false,171642989⟩⟩, ⟨⟨true,17277496⟩,⟨true,17193007⟩⟩,
        ⟨⟨false,1763468⟩,⟨false,1774861⟩⟩, ⟨⟨true,185182⟩,⟨true,183611⟩⟩,
        ⟨⟨false,19315⟩,⟨false,19592⟩⟩, ⟨⟨true,2137⟩,⟨true,2022⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2902016375026⟩,⟨false,2902731017983⟩⟩,
        ⟨⟨true,215242489349⟩,⟨true,215057388202⟩⟩,
        ⟨⟨false,18755667863⟩,⟨false,18786253602⟩⟩, ⟨⟨true,1762675229⟩,⟨true,1758220729⟩⟩,
        ⟨⟨false,171909020⟩,⟨false,172532386⟩⟩, ⟨⟨true,17370279⟩,⟨true,17285142⟩⟩,
        ⟨⟨false,1773178⟩,⟨false,1784653⟩⟩, ⟨⟨true,186227⟩,⟨true,184645⟩⟩,
        ⟨⟨false,19428⟩,⟨false,19705⟩⟩, ⟨⟨true,2149⟩,⟨true,2034⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3252613835968⟩,⟨false,3253439817405⟩⟩, [
        ⟨⟨false,3243104442599⟩,⟨false,3243922631584⟩⟩,
        ⟨⟨true,205964788392⟩,⟨true,205764161780⟩⟩,
        ⟨⟨false,18967986101⟩,⟨false,18999079787⟩⟩, ⟨⟨true,1741676687⟩,⟨true,1737204540⟩⟩,
        ⟨⟨false,171579152⟩,⟨false,172201815⟩⟩, ⟨⟨true,17251270⟩,⟨true,17166450⟩⟩,
        ⟨⟨false,1764734⟩,⟨false,1776187⟩⟩, ⟨⟨true,185136⟩,⟨true,183517⟩⟩,
        ⟨⟨false,19300⟩,⟨false,19625⟩⟩, ⟨⟨true,2153⟩,⟨true,1990⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3252613835968⟩,⟨false,3253439817405⟩⟩,
        ⟨⟨true,206837406672⟩,⟨true,206635293952⟩⟩,
        ⟨⟨false,19054035271⟩,⟨false,19085364519⟩⟩, ⟨⟨true,1750321374⟩,⟨true,1745814883⟩⟩,
        ⟨⟨false,172464431⟩,⟨false,173091866⟩⟩, ⟨⟨true,17344020⟩,⟨true,17258552⟩⟩,
        ⟨⟨false,1774445⟩,⟨false,1785981⟩⟩, ⟨⟨true,186181⟩,⟨true,184551⟩⟩,
        ⟨⟨false,19413⟩,⟨false,19738⟩⟩, ⟨⟨true,2165⟩,⟨true,2002⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3375153299597⟩,⟨false,3376035845763⟩⟩, [
        ⟨⟨false,3365205361282⟩,⟨false,3366080392361⟩⟩,
        ⟨⟨true,195833225632⟩,⟨true,195627909899⟩⟩,
        ⟨⟨false,19842602506⟩,⟨false,19874436754⟩⟩, ⟨⟨true,1663228572⟩,⟨true,1658677708⟩⟩,
        ⟨⟨false,178866143⟩,⟨false,179498688⟩⟩, ⟨⟨true,16553169⟩,⟨true,16466801⟩⟩,
        ⟨⟨false,1833408⟩,⟨false,1845117⟩⟩, ⟨⟨true,178241⟩,⟨true,176555⟩⟩,
        ⟨⟨false,19987⟩,⟨false,20361⟩⟩, ⟨⟨true,2103⟩,⟨true,1892⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3375153299597⟩,⟨false,3376035845763⟩⟩,
        ⟨⟨true,196666510925⟩,⟨true,196459712579⟩⟩,
        ⟨⟨false,19932306674⟩,⟨false,19964375651⟩⟩, ⟨⟨true,1671522892⟩,⟨true,1666937800⟩⟩,
        ⟨⟨false,179785901⟩,⟨false,180423242⟩⟩, ⟨⟨true,16642450⟩,⟨true,16555422⟩⟩,
        ⟨⟨false,1843476⟩,⟨false,1855269⟩⟩, ⟨⟨true,179249⟩,⟨true,177552⟩⟩,
        ⟨⟨false,20103⟩,⟨false,20477⟩⟩, ⟨⟨true,2114⟩,⟨true,1902⟩⟩,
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
        (hz : (⟨⟨false,1095216660480⟩,⟨false,1099511627776⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1095216660480⟩,⟨false,1099511627776⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z98B1
