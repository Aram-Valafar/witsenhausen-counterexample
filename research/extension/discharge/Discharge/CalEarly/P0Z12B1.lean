import Discharge.CalEarly.P0Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z12B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z12D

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

private def midA : Iv := ⟨⟨true,12884901888⟩,⟨false,0⟩⟩
private def halfA : Iv := ⟨⟨false,3622478082768⟩,⟨false,3622478220156⟩⟩
private def midB : Iv := ⟨⟨false,7275750695764⟩,⟨false,7288792011308⟩⟩
private def halfB : Iv := ⟨⟨false,3666157514883⟩,⟨false,3666313791153⟩⟩
private def midDiff : Iv := ⟨⟨true,7288792011308⟩,⟨true,7288635597652⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610905407816⟩,⟨true,3610817538611⟩⟩,
    ⟨⟨false,128620106826⟩,⟨false,128620107012⟩⟩, ⟨⟨true,800991⟩,⟨false,0⟩⟩,
    ⟨⟨true,22857219⟩,⟨true,22857206⟩⟩, ⟨⟨false,0⟩,⟨false,969⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨true,2⟩,⟨false,0⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610817228939⟩,⟨false,3610906025559⟩⟩,
    ⟨⟨false,128643331075⟩,⟨false,128643676647⟩⟩, ⟨⟨false,437134161⟩,⟨false,437868619⟩⟩,
    ⟨⟨true,20232196⟩,⟨true,20224120⟩⟩, ⟨⟨true,486085⟩,⟨true,485397⟩⟩,
    ⟨⟨false,23782⟩,⟨false,23804⟩⟩, ⟨⟨false,531⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,484345344263⟩,⟨false,484914735634⟩⟩, [
        ⟨⟨false,482446768248⟩,⟨false,483017424617⟩⟩,
        ⟨⟨true,42029380637⟩,⟨true,41936064021⟩⟩, ⟨⟨false,3781456397⟩,⟨false,3793341516⟩⟩,
        ⟨⟨true,353994163⟩,⟨true,352424996⟩⟩, ⟨⟨false,33812075⟩,⟨false,34012937⟩⟩,
        ⟨⟨true,3350587⟩,⟨true,3325272⟩⟩, ⟨⟨false,333873⟩,⟨false,337059⟩⟩,
        ⟨⟨true,34515⟩,⟨true,34092⟩⟩, ⟨⟨false,3516⟩,⟨false,3602⟩⟩, ⟨⟨true,398⟩,⟨true,348⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,484345344263⟩,⟨false,484914735634⟩⟩,
        ⟨⟨true,42206388220⟩,⟨true,42113101283⟩⟩, ⟨⟨false,3798434108⟩,⟨false,3810360245⟩⟩,
        ⟨⟨true,355670770⟩,⟨true,354094901⟩⟩, ⟨⟨false,33979774⟩,⟨false,34181594⟩⟩,
        ⟨⟨true,3367853⟩,⟨true,3342403⟩⟩, ⟨⟨false,335645⟩,⟨false,338853⟩⟩,
        ⟨⟨true,34707⟩,⟨true,34276⟩⟩, ⟨⟨false,3536⟩,⟨false,3622⟩⟩, ⟨⟨true,401⟩,⟨true,349⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1024108829493⟩,⟨false,1024903269116⟩⟩, [
        ⟨⟨false,1021905625099⟩,⟨false,1022702969064⟩⟩,
        ⟨⟨true,57716978212⟩,⟨true,57570341578⟩⟩, ⟨⟨false,4386775504⟩,⟨false,4402639097⟩⟩,
        ⟨⟨true,380672592⟩,⟨true,378834580⟩⟩, ⟨⟨false,35041526⟩,⟨false,35260372⟩⟩,
        ⟨⟨true,3411411⟩,⟨true,3384867⟩⟩, ⟨⟨false,336827⟩,⟨false,340131⟩⟩,
        ⟨⟨true,34697⟩,⟨true,34224⟩⟩, ⟨⟨false,3506⟩,⟨false,3640⟩⟩, ⟨⟨true,430⟩,⟨true,332⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1024108829493⟩,⟨false,1024903269116⟩⟩,
        ⟨⟨true,57907230782⟩,⟨true,57760692789⟩⟩, ⟨⟨false,4404370874⟩,⟨false,4420279355⟩⟩,
        ⟨⟨true,382379481⟩,⟨true,380534448⟩⟩, ⟨⟨false,35210720⟩,⟨false,35430546⟩⟩,
        ⟨⟨true,3428757⟩,⟨true,3402073⟩⟩, ⟨⟨false,338605⟩,⟨false,341931⟩⟩,
        ⟨⟨true,34890⟩,⟨true,34408⟩⟩, ⟨⟨false,3526⟩,⟨false,3660⟩⟩, ⟨⟨true,433⟩,⟨true,333⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1564078860124⟩,⟨false,1565098473852⟩⟩, [
        ⟨⟨false,1561572094903⟩,⟨false,1562596250780⟩⟩,
        ⟨⟨true,42117446965⟩,⟨true,41917501461⟩⟩, ⟨⟨false,4989965567⟩,⟨false,5009802421⟩⟩,
        ⟨⟨true,354390655⟩,⟨true,352284553⟩⟩, ⟨⟨false,36263395⟩,⟨false,36500152⟩⟩,
        ⟨⟨true,3352260⟩,⟨true,3324499⟩⟩, ⟨⟨false,339756⟩,⟨false,343177⟩⟩,
        ⟨⟨true,34566⟩,⟨true,34044⟩⟩, ⟨⟨false,3495⟩,⟨false,3678⟩⟩, ⟨⟨true,446⟩,⟨true,300⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1564078860124⟩,⟨false,1565098473852⟩⟩,
        ⟨⟨true,42294449719⟩,⟨true,42094671691⟩⟩, ⟨⟨false,5008174788⟩,⟨false,5028060391⟩⟩,
        ⟨⟨true,356067805⟩,⟨true,353954361⟩⟩, ⟨⟨false,36434075⟩,⟨false,36671832⟩⟩,
        ⟨⟨true,3369534⟩,⟨true,3341625⟩⟩, ⟨⟨false,341538⟩,⟨false,344981⟩⟩,
        ⟨⟨true,34759⟩,⟨true,34228⟩⟩, ⟨⟨false,3516⟩,⟨false,3698⟩⟩, ⟨⟨true,449⟩,⟨true,301⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2048980459133⟩,⟨false,2050570180110⟩⟩, [
        ⟨⟨false,2044576143298⟩,⟨false,2046171674966⟩⟩,
        ⟨⟨true,169775032⟩,⟨false,123542489⟩⟩, ⟨⟨false,8769383469⟩,⟨false,8801108328⟩⟩,
        ⟨⟨true,2425713⟩,⟨false,1248928⟩⟩, ⟨⟨false,70006627⟩,⟨false,70444026⟩⟩,
        ⟨⟨true,36111⟩,⟨false,16920⟩⟩, ⟨⟨false,672483⟩,⟨false,679082⟩⟩,
        ⟨⟨true,614⟩,⟨false,331⟩⟩, ⟨⟨false,6993⟩,⟨false,7263⟩⟩, ⟨⟨true,100⟩,⟨false,97⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2048980459133⟩,⟨false,2050570180110⟩⟩,
        ⟨⟨true,169971658⟩,⟨false,123148315⟩⟩, ⟨⟨false,8804535793⟩,⟨false,8836350389⟩⟩,
        ⟨⟨true,2437544⟩,⟨false,1251128⟩⟩, ⟨⟨false,70344425⟩,⟨false,70783789⟩⟩,
        ⟨⟨true,36319⟩,⟨false,16986⟩⟩, ⟨⟨false,676030⟩,⟨false,682673⟩⟩,
        ⟨⟨true,624⟩,⟨false,335⟩⟩, ⟨⟨false,7035⟩,⟨false,7303⟩⟩, ⟨⟨true,101⟩,⟨false,98⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,939006100428⟩,⟨false,940176544858⟩⟩, [
        ⟨⟨false,935165284942⟩,⟨false,936339283336⟩⟩,
        ⟨⟨true,83322000392⟩,⟨true,83130672640⟩⟩, ⟨⟨false,7646692216⟩,⟨false,7674025060⟩⟩,
        ⟨⟨true,728647525⟩,⟨true,725003515⟩⟩, ⟨⟨false,70554645⟩,⟨false,71023856⟩⟩,
        ⟨⟨true,7077928⟩,⟨true,7018583⟩⟩, ⟨⟨false,711058⟩,⟨false,718506⟩⟩,
        ⟨⟨true,74078⟩,⟨true,73118⟩⟩, ⟨⟨false,7599⟩,⟨false,7749⟩⟩, ⟨⟨true,836⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,939006100428⟩,⟨false,940176544858⟩⟩,
        ⟨⟨true,83686566584⟩,⟨true,83494695717⟩⟩, ⟨⟨false,7682120917⟩,⟨false,7709564443⟩⟩,
        ⟨⟨true,732189502⟩,⟨true,728528205⟩⟩, ⟨⟨false,70911773⟩,⟨false,71383430⟩⟩,
        ⟨⟨true,7114989⟩,⟨true,7055321⟩⟩, ⟨⟨false,714883⟩,⟨false,722378⟩⟩,
        ⟨⟨true,74487⟩,⟨true,73524⟩⟩, ⟨⟨false,7643⟩,⟨false,7791⟩⟩, ⟨⟨true,839⟩,⟨true,784⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1616059531117⟩,⟨false,1617530408041⟩⟩, [
        ⟨⟨false,1611790012054⟩,⟨false,1613265082709⟩⟩,
        ⟨⟨true,104613050141⟩,⟨true,104344691110⟩⟩, ⟨⟨false,8499932598⟩,⟨false,8533411980⟩⟩,
        ⟨⟨true,767187575⟩,⟨true,763119208⟩⟩, ⟨⟨false,72358440⟩,⟨false,72856340⟩⟩,
        ⟨⟨true,7168405⟩,⟨true,7107111⟩⟩, ⟨⟨false,715495⟩,⟨false,723111⟩⟩,
        ⟨⟨true,74339⟩,⟨true,73329⟩⟩, ⟨⟨false,7592⟩,⟨false,7790⟩⟩, ⟨⟨true,868⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1616059531117⟩,⟨false,1617530408041⟩⟩,
        ⟨⟨true,104996822408⟩,⟨true,104727858184⟩⟩, ⟨⟨false,8536267320⟩,⟨false,8569864596⟩⟩,
        ⟨⟨true,770774623⟩,⟨true,766688384⟩⟩, ⟨⟨false,72717807⟩,⟨false,73218198⟩⟩,
        ⟨⟨true,7205585⟩,⟨true,7143964⟩⟩, ⟨⟨false,719328⟩,⟨false,726990⟩⟩,
        ⟨⟨true,74748⟩,⟨true,73735⟩⟩, ⟨⟨false,7636⟩,⟨false,7832⟩⟩, ⟨⟨true,871⟩,⟨true,768⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2053141656021⟩,⟨false,2054795381179⟩⟩, [
        ⟨⟨false,2048656141716⟩,⟨false,2050314632290⟩⟩,
        ⟨⟨true,93033540067⟩,⟨true,92715649330⟩⟩, ⟨⟨false,8929763877⟩,⟨false,8965999196⟩⟩,
        ⟨⟨true,748930181⟩,⟨true,744681119⟩⟩, ⟨⟨false,73192473⟩,⟨false,73702274⟩⟩,
        ⟨⟨true,7128558⟩,⟨true,7066449⟩⟩, ⟨⟨false,717441⟩,⟨false,725147⟩⟩,
        ⟨⟨true,74260⟩,⟨true,73201⟩⟩, ⟨⟨false,7579⟩,⟨false,7825⟩⟩, ⟨⟨true,884⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2053141656021⟩,⟨false,2054795381179⟩⟩,
        ⟨⟨true,93408112806⟩,⟨true,93089658226⟩⟩, ⟨⟨false,8966517740⟩,⟨false,9002873147⟩⟩,
        ⟨⟨true,752497191⟩,⟨true,748230060⟩⟩, ⟨⟨false,73552828⟩,⟨false,74065136⟩⟩,
        ⟨⟨true,7165686⟩,⟨true,7103253⟩⟩, ⟨⟨false,721277⟩,⟨false,729028⟩⟩,
        ⟨⟨true,74669⟩,⟨true,73607⟩⟩, ⟨⟨false,7623⟩,⟨false,7867⟩⟩, ⟨⟨true,887⟩,⟨true,736⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2305759900679⟩,⟨false,2307734711153⟩⟩, [
        ⟨⟨false,2300329058020⟩,⟨false,2302309328949⟩⟩,
        ⟨⟨true,71682100400⟩,⟨true,71312998622⟩⟩, ⟨⟨false,10812532639⟩,⟨false,10855004053⟩⟩,
        ⟨⟨true,576854184⟩,⟨true,571869978⟩⟩, ⟨⟨false,89428166⟩,⟨false,90030217⟩⟩,
        ⟨⟨true,5553666⟩,⟨true,5480039⟩⟩, ⟨⟨false,873823⟩,⟨false,882986⟩⟩,
        ⟨⟨true,58436⟩,⟨true,57170⟩⟩, ⟨⟨false,9189⟩,⟨false,9496⟩⟩, ⟨⟨true,738⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2305759900679⟩,⟨false,2307734711153⟩⟩,
        ⟨⟨true,71970262814⟩,⟨true,71600578786⟩⟩, ⟨⟨false,10857444636⟩,⟨false,10900040994⟩⟩,
        ⟨⟨true,579629982⟩,⟨true,574625498⟩⟩, ⟨⟨false,89867084⟩,⟨false,90472039⟩⟩,
        ⟨⟨true,5582838⟩,⟨true,5508832⟩⟩, ⟨⟨false,878480⟩,⟨false,887695⟩⟩,
        ⟨⟨true,58761⟩,⟨true,57491⟩⟩, ⟨⟨false,9243⟩,⟨false,9547⟩⟩, ⟨⟨true,740⟩,⟨true,540⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,68719476736⟩,⟨false,0⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,68719476736⟩,⟨false,0⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z12B1
