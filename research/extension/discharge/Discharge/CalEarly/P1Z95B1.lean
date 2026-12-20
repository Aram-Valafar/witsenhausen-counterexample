import Discharge.CalEarly.P1Z95D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z95B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z95D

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

private def midA : Iv := ⟨⟨false,7491809977177⟩,⟨false,7492625582103⟩⟩
private def halfA : Iv := ⟨⟨false,3668777335382⟩,⟨false,3668787366146⟩⟩
private def midB : Iv := ⟨⟨false,14963542215403⟩,⟨false,14964387469156⟩⟩
private def halfB : Iv := ⟨⟨false,3802954902840⟩,⟨false,3802974520912⟩⟩
private def midDiff : Iv := ⟨⟨true,7471761887055⟩,⟨true,7471732238224⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711642778756⟩,⟨true,3711625590606⟩⟩,
    ⟨⟨false,128649309446⟩,⟨false,128649333245⟩⟩, ⟨⟨false,449272889⟩,⟨false,449318987⟩⟩,
    ⟨⟨true,20097844⟩,⟨true,20097327⟩⟩, ⟨⟨true,496672⟩,⟨true,496623⟩⟩,
    ⟨⟨false,23497⟩,⟨false,23503⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711626190478⟩,⟨false,3711642182333⟩⟩,
    ⟨⟨false,129460816298⟩,⟨false,129460994204⟩⟩, ⟨⟨false,831498727⟩,⟨false,831538626⟩⟩,
    ⟨⟨true,15585198⟩,⟨true,15584771⟩⟩, ⟨⟨true,781848⟩,⟨true,781816⟩⟩,
    ⟨⟨false,14769⟩,⟨false,14774⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958234744578⟩,⟨false,958318807964⟩⟩, [
        ⟨⟨false,954308704940⟩,⟨false,954395557837⟩⟩,
        ⟨⟨true,85001387922⟩,⟨true,84970287915⟩⟩, ⟨⟨false,7827557807⟩,⟨false,7834707543⟩⟩,
        ⟨⟨true,744406376⟩,⟨true,743158158⟩⟩, ⟨⟨false,72410596⟩,⟨false,72602332⟩⟩,
        ⟨⟨true,7238865⟩,⟨true,7211340⟩⟩, ⟨⟨false,731347⟩,⟨false,735161⟩⟩,
        ⟨⟨true,75821⟩,⟨true,75282⟩⟩, ⟨⟨false,7834⟩,⟨false,7931⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958234744578⟩,⟨false,958318807964⟩⟩,
        ⟨⟨true,85374356998⟩,⟨true,85342910509⟩⟩, ⟨⟨false,7863869420⟩,⟨false,7871086032⟩⟩,
        ⟨⟨true,748033699⟩,⟨true,746774859⟩⟩, ⟨⟨false,72777438⟩,⟨false,72970722⟩⟩,
        ⟨⟨true,7276850⟩,⟨true,7249111⟩⟩, ⟨⟨false,735283⟩,⟨false,739130⟩⟩,
        ⟨⟨true,76241⟩,⟨true,75696⟩⟩, ⟨⟨false,7878⟩,⟨false,7979⟩⟩, ⟨⟨true,862⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,116⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640125558043⟩,⟨false,1640239053395⟩⟩, [
        ⟨⟨false,1635766008484⟩,⟨false,1635881588897⟩⟩,
        ⟨⟨true,106493852333⟩,⟨true,106440745276⟩⟩, ⟨⟨false,8693367260⟩,⟨false,8703422981⟩⟩,
        ⟨⟨true,783403009⟩,⟨true,781918854⟩⟩, ⟨⟨false,74248489⟩,⟨false,74457984⟩⟩,
        ⟨⟨true,7330547⟩,⟨true,7301707⟩⟩, ⟨⟨false,735888⟩,⟨false,739829⟩⟩,
        ⟨⟨true,76085⟩,⟨true,75497⟩⟩, ⟨⟨false,7827⟩,⟨false,7972⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640125558043⟩,⟨false,1640239053395⟩⟩,
        ⟨⟨true,106886312192⟩,⟨true,106832778512⟩⟩, ⟨⟨false,8730599443⟩,⟨false,8740728820⟩⟩,
        ⟨⟨true,787076126⟩,⟨true,785580843⟩⟩, ⟨⟨false,74617616⟩,⟨false,74828697⟩⟩,
        ⟨⟨true,7368651⟩,⟨true,7339596⟩⟩, ⟨⟨false,739830⟩,⟨false,743804⟩⟩,
        ⟨⟨true,76506⟩,⟨true,75911⟩⟩, ⟨⟨false,7871⟩,⟨false,8020⟩⟩, ⟨⟨true,894⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,148⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074665613524⟩,⟨false,2074810662717⟩⟩, [
        ⟨⟨false,2070093066365⟩,⟨false,2070240133791⟩⟩,
        ⟨⟨true,95018010181⟩,⟨true,94949703122⟩⟩, ⟨⟨false,9118735078⟩,⟨false,9129765542⟩⟩,
        ⟨⟨true,765353099⟩,⟨true,763785721⟩⟩, ⟨⟨false,75072423⟩,⟨false,75288349⟩⟩,
        ⟨⟨true,7291205⟩,⟨true,7261861⟩⟩, ⟨⟨false,737809⟩,⟨false,741820⟩⟩,
        ⟨⟨true,76007⟩,⟨true,75371⟩⟩, ⟨⟨false,7814⟩,⟨false,8007⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074665613524⟩,⟨false,2074810662717⟩⟩,
        ⟨⟨true,95401403270⟩,⟨true,95332701706⟩⟩, ⟨⟨false,9156380133⟩,⟨false,9167486144⟩⟩,
        ⟨⟨true,769006484⟩,⟨true,767427826⟩⟩, ⟨⟨false,75442523⟩,⟨false,75660048⟩⟩,
        ⟨⟨true,7329262⟩,⟨true,7299702⟩⟩, ⟨⟨false,741754⟩,⟨false,745796⟩⟩,
        ⟨⟨true,76428⟩,⟨true,75785⟩⟩, ⟨⟨false,7858⟩,⟨false,8055⟩⟩, ⟨⟨true,910⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,180⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322645834053⟩,⟨false,2322831796538⟩⟩, [
        ⟨⟨false,2317148191946⟩,⟨false,2317336592611⟩⟩,
        ⟨⟨true,74075977123⟩,⟨true,73997930023⟩⟩, ⟨⟨false,10963946596⟩,⟨false,10976129359⟩⟩,
        ⟨⟨true,596827638⟩,⟨true,595114553⟩⟩, ⟨⟨false,90963430⟩,⟨false,91204730⟩⟩,
        ⟨⟨true,5750547⟩,⟨true,5717226⟩⟩, ⟨⟨false,890727⟩,⟨false,895342⟩⟩,
        ⟨⟨true,60541⟩,⟨true,59792⟩⟩, ⟨⟨false,9387⟩,⟨false,9632⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322645834053⟩,⟨false,2322831796538⟩⟩,
        ⟨⟨true,74374865325⟩,⟨true,74296448880⟩⟩, ⟨⟨false,11009565332⟩,⟨false,11021818345⟩⟩,
        ⟨⟨true,599708065⟩,⟨true,597983081⟩⟩, ⟨⟨false,91410250⟩,⟨false,91653332⟩⟩,
        ⟨⟨true,5780839⟩,⟨true,5747268⟩⟩, ⟨⟨false,895468⟩,⟨false,900125⟩⟩,
        ⟨⟨true,60878⟩,⟨true,60122⟩⟩, ⟨⟨false,9441⟩,⟨false,9689⟩⟩, ⟨⟨true,768⟩,⟨true,572⟩⟩,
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
    ⟨true, ⟨⟨false,2009987172203⟩,⟨false,2010477160189⟩⟩, [
        ⟨⟨false,2001275869036⟩,⟨false,2001759576812⟩⟩,
        ⟨⟨true,183718794769⟩,⟨true,183586640893⟩⟩,
        ⟨⟨false,17374280856⟩,⟨false,17399178396⟩⟩, ⟨⟨true,1693252409⟩,⟨true,1689268533⟩⟩,
        ⟨⟨false,168042099⟩,⟨false,168627821⟩⟩, ⟨⟨true,17119976⟩,⟨true,17037925⟩⟩,
        ⟨⟨false,1754947⟩,⟨false,1766126⟩⟩, ⟨⟨true,184640⟩,⟨true,183119⟩⟩,
        ⟨⟨false,19302⟩,⟨false,19532⟩⟩, ⟨⟨true,2103⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2009987172203⟩,⟨false,2010477160189⟩⟩,
        ⟨⟨true,184567238800⟩,⟨true,184433734676⟩⟩,
        ⟨⟨false,17458557020⟩,⟨false,17483678124⟩⟩, ⟨⟨true,1701831567⟩,⟨true,1697814385⟩⟩,
        ⟨⟨false,168922451⟩,⟨false,169512868⟩⟩, ⟨⟨true,17212495⟩,⟨true,17129805⟩⟩,
        ⟨⟨false,1764639⟩,⟨false,1775904⟩⟩, ⟨⟨true,185683⟩,⟨true,184154⟩⟩,
        ⟨⟨false,19413⟩,⟨false,19641⟩⟩, ⟨⟨true,2115⟩,⟨true,2047⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2900765429397⟩,⟨false,2901479219797⟩⟩, [
        ⟨⟨false,2891410618352⟩,⟨false,2892116569688⟩⟩,
        ⟨⟨true,214253010144⟩,⟨true,214069592055⟩⟩,
        ⟨⟨false,18659419475⟩,⟨false,18689741789⟩⟩, ⟨⟨true,1752978280⟩,⟨true,1748561928⟩⟩,
        ⟨⟨false,170919266⟩,⟨false,171537338⟩⟩, ⟨⟨true,17266536⟩,⟨true,17182121⟩⟩,
        ⟨⟨false,1762324⟩,⟨false,1773703⟩⟩, ⟨⟨true,185060⟩,⟨true,183486⟩⟩,
        ⟨⟨false,19303⟩,⟨false,19581⟩⟩, ⟨⟨true,2135⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2900765429397⟩,⟨false,2901479219797⟩⟩,
        ⟨⟨true,215131303837⟩,⟨true,214946382161⟩⟩,
        ⟨⟨false,18745137000⟩,⟨false,18775695370⟩⟩, ⟨⟨true,1761630647⟩,⟨true,1757180046⟩⟩,
        ⟨⟨false,171803326⟩,⟨false,172426159⟩⟩, ⟨⟨true,17359255⟩,⟨true,17274194⟩⟩,
        ⟨⟨false,1772027⟩,⟨false,1783491⟩⟩, ⟨⟨true,186104⟩,⟨true,184522⟩⟩,
        ⟨⟨false,19414⟩,⟨false,19690⟩⟩, ⟨⟨true,2147⟩,⟨true,2031⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3251414364519⟩,⟨false,3252239427430⟩⟩, [
        ⟨⟨false,3241910190689⟩,⟨false,3242727467715⟩⟩,
        ⟨⟨true,205852319622⟩,⟨true,205651874356⟩⟩,
        ⟨⟨false,18957580527⟩,⟨false,18988646997⟩⟩, ⟨⟨true,1740634406⟩,⟨true,1736166131⟩⟩,
        ⟨⟨false,171474182⟩,⟨false,172096311⟩⟩, ⟨⟨true,17240302⟩,⟨true,17155554⟩⟩,
        ⟨⟨false,1763590⟩,⟨false,1775031⟩⟩, ⟨⟨true,185014⟩,⟨true,183392⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19614⟩⟩, ⟨⟨true,2151⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3251414364519⟩,⟨false,3252239427430⟩⟩,
        ⟨⟨true,206724415723⟩,⟨true,206522485618⟩⟩,
        ⟨⟨false,19043577033⟩,⟨false,19074878867⟩⟩, ⟨⟨true,1749273602⟩,⟨true,1744771001⟩⟩,
        ⟨⟨false,172358886⟩,⟨false,172985786⟩⟩, ⟨⟨true,17332986⟩,⟨true,17247596⟩⟩,
        ⟨⟨false,1773296⟩,⟨false,1784819⟩⟩, ⟨⟨true,186058⟩,⟨true,184428⟩⟩,
        ⟨⟨false,19399⟩,⟨false,19723⟩⟩, ⟨⟨true,2163⟩,⟨true,1999⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3374014929426⟩,⟨false,3374896551350⟩⟩, [
        ⟨⟨false,3364071981934⟩,⟨false,3364946095377⟩⟩,
        ⟨⟨true,195715587131⟩,⟨true,195510451020⟩⟩,
        ⟨⟨false,19832653272⟩,⟨false,19864460443⟩⟩, ⟨⟨true,1662144563⟩,⟨true,1657597560⟩⟩,
        ⟨⟨false,178765110⟩,⟨false,179397122⟩⟩, ⟨⟨true,16541816⟩,⟨true,16455522⟩⟩,
        ⟨⟨false,1832300⟩,⟨false,1844000⟩⟩, ⟨⟨true,178116⟩,⟨true,176428⟩⟩,
        ⟨⟨false,19975⟩,⟨false,20352⟩⟩, ⟨⟨true,2101⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3374014929426⟩,⟨false,3374896551350⟩⟩,
        ⟨⟨true,196548329330⟩,⟨true,196341711877⟩⟩,
        ⟨⟨false,19922306748⟩,⟨false,19954348451⟩⟩, ⟨⟨true,1670433200⟩,⟨true,1665851995⟩⟩,
        ⟨⟨false,179684310⟩,⟨false,180321116⟩⟩, ⟨⟨true,16631031⟩,⟨true,16544082⟩⟩,
        ⟨⟨false,1842365⟩,⟨false,1854146⟩⟩, ⟨⟨true,179122⟩,⟨true,177426⟩⟩,
        ⟨⟨false,20089⟩,⟨false,20463⟩⟩, ⟨⟨true,2111⟩,⟨true,1899⟩⟩,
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
        (hz : (⟨⟨false,1069446856704⟩,⟨false,1073741824000⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1069446856704⟩,⟨false,1073741824000⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z95B1
