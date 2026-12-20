import Discharge.CalEarly.P1Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z23B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z23D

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

private def midA : Iv := ⟨⟨false,7194257779057⟩,⟨false,7197519025562⟩⟩
private def halfA : Iv := ⟨⟨false,3665188503113⟩,⟨false,3665228034712⟩⟩
private def midB : Iv := ⟨⟨false,14655308091584⟩,⟨false,14658686790720⟩⟩
private def halfB : Iv := ⟨⟨false,3795861809410⟩,⟨false,3795939730451⟩⟩
private def midDiff : Iv := ⟨⟨true,7461167765161⟩,⟨true,7461050312525⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705922853251⟩,⟨true,3705860452352⟩⟩,
    ⟨⟨false,128641237144⟩,⟨false,128641327345⟩⟩, ⟨⟨false,432539383⟩,⟨false,432723331⟩⟩,
    ⟨⟨true,20282475⟩,⟨true,20280440⟩⟩, ⟨⟨true,481285⟩,⟨true,481107⟩⟩,
    ⟨⟨false,23908⟩,⟨false,23918⟩⟩, ⟨⟨false,527⟩,⟨false,530⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705858396578⟩,⟨false,3705924964352⟩⟩,
    ⟨⟨false,129397437637⟩,⟨false,129398136552⟩⟩, ⟨⟨false,816988044⟩,⟨false,817147381⟩⟩,
    ⟨⟨true,15734281⟩,⟨true,15732613⟩⟩, ⟨⟨true,772531⟩,⟨true,772421⟩⟩,
    ⟨⟨false,15017⟩,⟨false,15024⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,931872205065⟩,⟨false,932171943340⟩⟩, [
        ⟨⟨false,928057896721⟩,⟨false,928362884193⟩⟩,
        ⟨⟨true,82639008827⟩,⟨true,82551331948⟩⟩, ⟨⟨false,7597988124⟩,⟨false,7613516273⟩⟩,
        ⟨⟨true,723131970⟩,⟨true,720810740⟩⟩, ⟨⟨false,70187928⟩,⟨false,70509505⟩⟩,
        ⟨⟨true,7029105⟩,⟨true,6986268⟩⟩, ⟨⟨false,708213⟩,⟨false,713813⟩⟩,
        ⟨⟨true,73619⟩,⟨true,72874⟩⟩, ⟨⟨false,7578⟩,⟨false,7703⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,931872205065⟩,⟨false,932171943340⟩⟩,
        ⟨⟨true,83001003380⟩,⟨true,82913063311⟩⟩, ⟨⟨false,7633214938⟩,⟨false,7648816183⟩⟩,
        ⟨⟨true,726651267⟩,⟨true,724317467⟩⟩, ⟨⟨false,70543452⟩,⟨false,70866906⟩⟩,
        ⟨⟨true,7065959⟩,⟨true,7022865⟩⟩, ⟨⟨false,712024⟩,⟨false,717664⟩⟩,
        ⟨⟨true,74029⟩,⟨true,73274⟩⟩, ⟨⟨false,7623⟩,⟨false,7747⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1607115645187⟩,⟨false,1607495924245⟩⟩, [
        ⟨⟨false,1602873098785⟩,⟨false,1603259070829⟩⟩,
        ⟨⟨true,103883094551⟩,⟨true,103744129122⟩⟩, ⟨⟨false,8451220916⟩,⟨false,8471438137⟩⟩,
        ⟨⟨true,761631528⟩,⟨true,758968789⟩⟩, ⟨⟨false,71995880⟩,⟨false,72341415⟩⟩,
        ⟨⟨true,7119624⟩,⟨true,7075112⟩⟩, ⟨⟨false,712675⟩,⟨false,718423⟩⟩,
        ⟨⟨true,73880⟩,⟨true,73086⟩⟩, ⟨⟨false,7571⟩,⟨false,7744⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1607115645187⟩,⟨false,1607495924245⟩⟩,
        ⟨⟨true,104264295967⟩,⟨true,104125004775⟩⟩, ⟨⟨false,8487354908⟩,⟨false,8507651930⟩⟩,
        ⟨⟨true,765195967⟩,⟨true,762520111⟩⟩, ⟨⟨false,72353654⟩,⟨false,72701105⟩⟩,
        ⟨⟨true,7156595⟩,⟨true,7111824⟩⟩, ⟨⟨false,716493⟩,⟨false,722281⟩⟩,
        ⟨⟨true,74290⟩,⟨true,73487⟩⟩, ⟨⟨false,7616⟩,⟨false,7788⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2045341059079⟩,⟨false,2045781230595⟩⟩, [
        ⟨⟨false,2040882525394⟩,⟨false,2041328770916⟩⟩,
        ⟨⟨true,92284434773⟩,⟨true,92111172384⟩⟩, ⟨⟨false,8881604253⟩,⟨false,8903822518⟩⟩,
        ⟨⟨true,743361691⟩,⟨true,740558524⟩⟩, ⟨⟨false,72829883⟩,⟨false,73185105⟩⟩,
        ⟨⟨true,7079812⟩,⟨true,7034607⟩⟩, ⟨⟨false,714619⟩,⟨false,720447⟩⟩,
        ⟨⟨true,73801⟩,⟨true,72958⟩⟩, ⟨⟨false,7558⟩,⟨false,7779⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2045341059079⟩,⟨false,2045781230595⟩⟩,
        ⟨⟨true,92656440866⟩,⟨true,92482893306⟩⟩, ⟨⟨false,8918156921⟩,⟨false,8940456977⟩⟩,
        ⟨⟨true,746906126⟩,⟨true,744089664⟩⟩, ⟨⟨false,73188641⟩,⟨false,73545795⟩⟩,
        ⟨⟨true,7116731⟩,⟨true,7071266⟩⟩, ⟨⟨false,718438⟩,⟨false,724310⟩⟩,
        ⟨⟨true,74211⟩,⟨true,73359⟩⟩, ⟨⟨false,7603⟩,⟨false,7823⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2300061936187⟩,⟨false,2300598815518⟩⟩, [
        ⟨⟨false,2294651387851⟩,⟨false,2295195423852⟩⟩,
        ⟨⟨true,70762932308⟩,⟨true,70564193338⟩⟩, ⟨⟨false,10778748769⟩,⟨false,10804369457⟩⟩,
        ⟨⟨true,570027045⟩,⟨true,566794577⟩⟩, ⟨⟨false,89179085⟩,⟨false,89593553⟩⟩,
        ⟨⟨true,5494441⟩,⟨true,5441308⟩⟩, ⟨⟨false,871986⟩,⟨false,878880⟩⟩,
        ⟨⟨true,57882⟩,⟨true,56875⟩⟩, ⟨⟨false,9177⟩,⟨false,9456⟩⟩, ⟨⟨true,731⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2300061936187⟩,⟨false,2300598815518⟩⟩,
        ⟨⟨true,71047942480⟩,⟨true,70848962989⟩⟩, ⟨⟨false,10823512369⟩,⟨false,10849211337⟩⟩,
        ⟨⟨true,572775407⟩,⟨true,569528449⟩⟩, ⟨⟨false,89616855⟩,⟨false,90033540⟩⟩,
        ⟨⟨true,5523363⟩,⟨true,5469921⟩⟩, ⟨⟨false,876629⟩,⟨false,883572⟩⟩,
        ⟨⟨true,58208⟩,⟨true,57190⟩⟩, ⟨⟨false,9233⟩,⟨false,9508⟩⟩, ⟨⟨true,737⟩,⟨true,538⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1945899206067⟩,⟨false,1946879648547⟩⟩, [
        ⟨⟨false,1937489102129⟩,⟨false,1938469512199⟩⟩,
        ⟨⟨true,177650991916⟩,⟨true,177386216078⟩⟩,
        ⟨⟨false,16757179800⟩,⟨false,16802158832⟩⟩, ⟨⟨true,1633196353⟩,⟨true,1626584312⟩⟩,
        ⟨⟨false,161563262⟩,⟨false,162473117⟩⟩, ⟨⟨true,16479356⟩,⟨true,16358456⟩⟩,
        ⟨⟨false,1682814⟩,⟨false,1698577⟩⟩, ⟨⟨true,177439⟩,⟨true,175385⟩⟩,
        ⟨⟨false,18464⟩,⟨false,18757⟩⟩, ⟨⟨true,2020⟩,⟨true,1943⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1945899206067⟩,⟨false,1946879648547⟩⟩,
        ⟨⟨true,178468556757⟩,⟨true,178202652591⟩⟩,
        ⟨⟨false,16838282121⟩,⟨false,16883497983⟩⟩, ⟨⟨true,1641446878⟩,⟨true,1634796856⟩⟩,
        ⟨⟨false,162408192⟩,⟨false,163323545⟩⟩, ⟨⟨true,16568187⟩,⟨true,16446536⟩⟩,
        ⟨⟨false,1692094⟩,⟨false,1707962⟩⟩, ⟨⟨true,178439⟩,⟨true,176372⟩⟩,
        ⟨⟨false,18568⟩,⟨false,18863⟩⟩, ⟨⟨true,2032⟩,⟨true,1955⟩⟩,
        ⟨⟨false,189⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2826085516405⟩,⟨false,2827363432845⟩⟩, [
        ⟨⟨false,2817043088631⟩,⟨false,2818320767570⟩⟩,
        ⟨⟨true,207717906780⟩,⟨true,207359213056⟩⟩,
        ⟨⟨false,18017212216⟩,⟨false,18070416777⟩⟩, ⟨⟨true,1691805546⟩,⟨true,1684588776⟩⟩,
        ⟨⟨false,164372382⟩,⟨false,165324935⟩⟩, ⟨⟨true,16622869⟩,⟨true,16498990⟩⟩,
        ⟨⟨false,1689990⟩,⟨false,1705990⟩⟩, ⟨⟨true,177851⟩,⟨true,175741⟩⟩,
        ⟨⟨false,18465⟩,⟨false,18806⟩⟩, ⟨⟨true,2052⟩,⟨true,1927⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2826085516405⟩,⟨false,2827363432845⟩⟩,
        ⟨⟨true,208564704646⟩,⟨true,208204758768⟩⟩,
        ⟨⟨false,18099724505⟩,⟨false,18153178246⟩⟩, ⟨⟨true,1700127625⟩,⟨true,1692871879⟩⟩,
        ⟨⟨false,165220926⟩,⟨false,166179047⟩⟩, ⟨⟨true,16711893⟩,⟨true,16587258⟩⟩,
        ⟨⟨false,1699280⟩,⟨false,1715386⟩⟩, ⟨⟨true,178853⟩,⟨true,176728⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18912⟩⟩, ⟨⟨true,2064⟩,⟨true,1939⟩⟩,
        ⟨⟨false,173⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3179849660923⟩,⟨false,3181260861774⟩⟩, [
        ⟨⟨false,3170655290691⟩,⟨false,3172066679350⟩⟩,
        ⟨⟨true,199208546962⟩,⟨true,198815623951⟩⟩,
        ⟨⟨false,18319742827⟩,⟨false,18374521949⟩⟩, ⟨⟨true,1679270151⟩,⟨true,1671956561⟩⟩,
        ⟨⟨false,164936149⟩,⟨false,165895259⟩⟩, ⟨⟨true,16596212⟩,⟨true,16471860⟩⟩,
        ⟨⟨false,1691279⟩,⟨false,1707347⟩⟩, ⟨⟨true,177805⟩,⟨true,175646⟩⟩,
        ⟨⟨false,18450⟩,⟨false,18839⟩⟩, ⟨⟨true,2068⟩,⟨true,1895⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3179849660923⟩,⟨false,3181260861774⟩⟩,
        ⟨⟨true,200049036897⟩,⟨true,199654887094⟩⟩,
        ⟨⟨false,18402539052⟩,⟨false,18457566850⟩⟩, ⟨⟨true,1687578825⟩,⟨true,1680226159⟩⟩,
        ⟨⟨false,165785350⟩,⟨false,166750033⟩⟩, ⟨⟨true,16685203⟩,⟨true,16560096⟩⟩,
        ⟨⟨false,1700570⟩,⟨false,1716744⟩⟩, ⟨⟨true,178807⟩,⟨true,176633⟩⟩,
        ⟨⟨false,18554⟩,⟨false,18945⟩⟩, ⟨⟨true,2080⟩,⟨true,1907⟩⟩,
        ⟨⟨false,157⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3306182665663⟩,⟨false,3307681482886⟩⟩, [
        ⟨⟨false,3296535066418⟩,⟨false,3298034718844⟩⟩,
        ⟨⟨true,188756122562⟩,⟨true,188349766456⟩⟩,
        ⟨⟨false,19222677398⟩,⟨false,19279430707⟩⟩, ⟨⟨true,1598232985⟩,⟨true,1590690269⟩⟩,
        ⟨⟨false,172467270⟩,⟨false,173453854⟩⟩, ⟨⟨true,15874475⟩,⟨true,15746541⟩⟩,
        ⟨⟨false,1762294⟩,⟨false,1778856⟩⟩, ⟨⟨true,170674⟩,⟨true,168422⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19602⟩⟩, ⟨⟨true,2014⟩,⟨true,1793⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3306182665663⟩,⟨false,3307681482886⟩⟩,
        ⟨⟨true,189555940104⟩,⟨true,189148369143⟩⟩,
        ⟨⟨false,19309254887⟩,⟨false,19366257040⟩⟩, ⟨⟨true,1606179074⟩,⟨true,1598597126⟩⟩,
        ⟨⟨false,173352154⟩,⟨false,174344387⟩⟩, ⟨⟨true,15959873⟩,⟨true,15831171⟩⟩,
        ⟨⟨false,1771951⟩,⟨false,1788620⟩⟩, ⟨⟨true,171634⟩,⟨true,169371⟩⟩,
        ⟨⟨false,19270⟩,⟨false,19712⟩⟩, ⟨⟨true,2026⟩,⟨true,1805⟩⟩,
        ⟨⟨false,145⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,498216206336⟩,⟨true,481036337152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,498216206336⟩,⟨true,481036337152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z23B1
