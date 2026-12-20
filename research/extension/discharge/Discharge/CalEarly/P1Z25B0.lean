import Discharge.CalEarly.P1Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z25B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z25D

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

private def midA : Iv := ⟨⟨false,7204035804985⟩,⟨false,7207296947607⟩⟩
private def halfA : Iv := ⟨⟨false,3665304217887⟩,⟨false,3665343697123⟩⟩
private def midB : Iv := ⟨⟨false,14665432916439⟩,⟨false,14668811410621⟩⟩
private def halfB : Iv := ⟨⟨false,3796092893563⟩,⟨false,3796170765896⟩⟩
private def midDiff : Iv := ⟨⟨true,7461514463016⟩,⟨true,7461397111452⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706110266344⟩,⟨true,3706047759659⟩⟩,
    ⟨⟨false,128641483872⟩,⟨false,128641573643⟩⟩, ⟨⟨false,433091161⟩,⟨false,433275071⟩⟩,
    ⟨⟨true,20276454⟩,⟨true,20274421⟩⟩, ⟨⟨true,481801⟩,⟨true,481624⟩⟩,
    ⟨⟨false,23894⟩,⟨false,23903⟩⟩, ⟨⟨false,527⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706045975656⟩,⟨false,3706112105668⟩⟩,
    ⟨⟨false,129399472803⟩,⟨false,129400170598⟩⟩, ⟨⟨false,817466002⟩,⟨false,817625319⟩⟩,
    ⟨⟨true,15729302⟩,⟨true,15727637⟩⟩, ⟨⟨true,772839⟩,⟨true,772730⟩⟩,
    ⟨⟨false,15008⟩,⟨false,15015⟩⟩, ⟨⟨false,812⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,932725431307⟩,⟨false,933025359822⟩⟩, [
        ⟨⟨false,928912085229⟩,⟨false,929217276058⟩⟩,
        ⟨⟨true,82665066572⟩,⟨true,82577204717⟩⟩, ⟨⟨false,7596060795⟩,⟨false,7611614249⟩⟩,
        ⟨⟨true,722564505⟩,⟨true,720240852⟩⟩, ⟨⟨false,70096227⟩,⟨false,70417950⟩⟩,
        ⟨⟨true,7016465⟩,⟨true,6973634⟩⟩, ⟨⟨false,706579⟩,⟨false,712178⟩⟩,
        ⟨⟨true,73418⟩,⟨true,72673⟩⟩, ⟨⟨false,7556⟩,⟨false,7678⟩⟩, ⟨⟨true,828⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,932725431307⟩,⟨false,933025359822⟩⟩,
        ⟨⟨true,83026775160⟩,⟨true,82938650201⟩⟩, ⟨⟨false,7631241598⟩,⟨false,7646868132⟩⟩,
        ⟨⟨true,726077454⟩,⟨true,723741239⟩⟩, ⟨⟨false,70450932⟩,⟨false,70774532⟩⟩,
        ⟨⟨true,7053217⟩,⟨true,7010126⟩⟩, ⟨⟨false,710380⟩,⟨false,716018⟩⟩,
        ⟨⟨true,73820⟩,⟨true,73072⟩⟩, ⟨⟨false,7597⟩,⟨false,7721⟩⟩, ⟨⟨true,832⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1608185706184⟩,⟨false,1608566295609⟩⟩, [
        ⟨⟨false,1603945126816⟩,⟨false,1604331410126⟩⟩,
        ⟨⟨true,103879981331⟩,⟨true,103740734809⟩⟩, ⟨⟨false,8447297548⟩,⟨false,8467541373⟩⟩,
        ⟨⟨true,760938111⟩,⟨true,758273273⟩⟩, ⟨⟨false,71896496⟩,⟨false,72242127⟩⟩,
        ⟨⟨true,7106518⟩,⟨true,7062013⟩⟩, ⟨⟨false,711010⟩,⟨false,716761⟩⟩,
        ⟨⟨true,73679⟩,⟨true,72884⟩⟩, ⟨⟨false,7549⟩,⟨false,7719⟩⟩, ⟨⟨true,860⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1608185706184⟩,⟨false,1608566295609⟩⟩,
        ⟨⟨true,104260833788⟩,⟨true,104121261675⟩⟩, ⟨⟨false,8483381677⟩,⟨false,8503705278⟩⟩,
        ⟨⟨true,764495970⟩,⟨true,761818025⟩⟩, ⟨⟨false,72253436⟩,⟨false,72600984⟩⟩,
        ⟨⟨true,7143387⟩,⟨true,7098619⟩⟩, ⟨⟨false,714818⟩,⟨false,720608⟩⟩,
        ⟨⟨true,74081⟩,⟨true,73283⟩⟩, ⟨⟨false,7590⟩,⟨false,7762⟩⟩, ⟨⟨true,864⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2046288493429⟩,⟨false,2046729039322⟩⟩, [
        ⟨⟨false,2041831364979⟩,⟨false,2042277988729⟩⟩,
        ⟨⟨true,92261189285⟩,⟨true,92087603760⟩⟩, ⟨⟨false,8878798928⟩,⟨false,8901047160⟩⟩,
        ⟨⟨true,742604083⟩,⟨true,739798427⟩⟩, ⟨⟨false,72734211⟩,⟨false,73089569⟩⟩,
        ⟨⟨true,7066488⟩,⟨true,7021287⟩⟩, ⟨⟨false,712966⟩,⟨false,718799⟩⟩,
        ⟨⟨true,73599⟩,⟨true,72756⟩⟩, ⟨⟨false,7536⟩,⟨false,7754⟩⟩, ⟨⟨true,876⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2046288493429⟩,⟨false,2046729039322⟩⟩,
        ⟨⟨true,92632814155⟩,⟨true,92458943716⟩⟩, ⟨⟨false,8915303595⟩,⟨false,8937633598⟩⟩,
        ⟨⟨true,746141827⟩,⟨true,743322891⟩⟩, ⟨⟨false,73092143⟩,⟨false,73449429⟩⟩,
        ⟨⟨true,7103306⟩,⟨true,7057844⟩⟩, ⟨⟨false,716775⟩,⟨false,722648⟩⟩,
        ⟨⟨true,74001⟩,⟨true,73155⟩⟩, ⟨⟨false,7577⟩,⟨false,7797⟩⟩, ⟨⟨true,880⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2300783350886⟩,⟨false,2301320577261⟩⟩, [
        ⟨⟨false,2295373887979⟩,⟨false,2295918276934⟩⟩,
        ⟨⟨true,70745191616⟩,⟨true,70546123575⟩⟩, ⟨⟨false,10776572984⟩,⟨false,10802228142⟩⟩,
        ⟨⟨true,569116701⟩,⟨true,565881118⟩⟩, ⟨⟨false,89106328⟩,⟨false,89521033⟩⟩,
        ⟨⟨true,5478100⟩,⟨true,5424955⟩⟩, ⟨⟨false,870712⟩,⟨false,877611⟩⟩,
        ⟨⟨true,57635⟩,⟨true,56630⟩⟩, ⟨⟨false,9163⟩,⟨false,9434⟩⟩, ⟨⟨true,729⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2300783350886⟩,⟨false,2301320577261⟩⟩,
        ⟨⟨true,71029743661⟩,⟨true,70830435357⟩⟩, ⟨⟨false,10821300111⟩,⟨false,10847033535⟩⟩,
        ⟨⟨true,571856851⟩,⟨true,568606798⟩⟩, ⟨⟨false,89543465⟩,⟨false,89960377⟩⟩,
        ⟨⟨true,5506897⟩,⟨true,5453445⟩⟩, ⟨⟨false,875346⟩,⟨false,882292⟩⟩,
        ⟨⟨true,57952⟩,⟨true,56940⟩⟩, ⟨⟨false,9211⟩,⟨false,9488⟩⟩, ⟨⟨true,733⟩,⟨true,535⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1947965778817⟩,⟨false,1948947927241⟩⟩, [
        ⟨⟨false,1939535905251⟩,⟨false,1940517942064⟩⟩,
        ⟨⟨true,177957167300⟩,⟨true,177692720367⟩⟩,
        ⟨⟨false,16796679071⟩,⟨false,16841610944⟩⟩, ⟨⟨true,1637996696⟩,⟨true,1631387632⟩⟩,
        ⟨⟨false,162132587⟩,⟨false,163042648⟩⟩, ⟨⟨true,16546158⟩,⟨true,16425144⟩⟩,
        ⟨⟨false,1690583⟩,⟨false,1706372⟩⟩, ⟨⟨true,178347⟩,⟨true,176290⟩⟩,
        ⟨⟨false,18568⟩,⟨false,18863⟩⟩, ⟨⟨true,2031⟩,⟨true,1957⟩⟩,
        ⟨⟨false,188⟩,⟨false,241⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1947965778817⟩,⟨false,1948947927241⟩⟩,
        ⟨⟨true,178777144820⟩,⟨true,178511562775⟩⟩,
        ⟨⟨false,16878066703⟩,⟨false,16923236165⟩⟩, ⟨⟨true,1646280765⟩,⟨true,1639633610⟩⟩,
        ⟨⟨false,162981412⟩,⟨false,163896989⟩⟩, ⟨⟨true,16635443⟩,⟨true,16513674⟩⟩,
        ⟨⟨false,1699914⟩,⟨false,1715808⟩⟩, ⟨⟨true,179358⟩,⟨true,177280⟩⟩,
        ⟨⟨false,18678⟩,⟨false,18972⟩⟩, ⟨⟨true,2044⟩,⟨true,1968⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2828496721482⟩,⟨false,2829776814435⟩⟩, [
        ⟨⟨false,2819432457113⟩,⟨false,2820712221359⟩⟩,
        ⟨⟨true,208089196761⟩,⟨true,207731091851⟩⟩,
        ⟨⟨false,18060857142⟩,⟨false,18114007519⟩⟩, ⟨⟨true,1696858246⟩,⟨true,1689644082⟩⟩,
        ⟨⟨false,164956820⟩,⟨false,165909658⟩⟩, ⟨⟨true,16690579⟩,⟨true,16566577⟩⟩,
        ⟨⟨false,1697812⟩,⟨false,1713840⟩⟩, ⟨⟨true,178762⟩,⟨true,176648⟩⟩,
        ⟨⟨false,18569⟩,⟨false,18912⟩⟩, ⟨⟨true,2063⟩,⟨true,1941⟩⟩,
        ⟨⟨false,172⟩,⟨false,273⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2828496721482⟩,⟨false,2829776814435⟩⟩,
        ⟨⟨true,208938533818⟩,⟨true,208579169344⟩⟩,
        ⟨⟨false,18143662297⟩,⟨false,18197062667⟩⟩, ⟨⟨true,1705214322⟩,⟨true,1697961076⟩⟩,
        ⟨⟨false,165809286⟩,⟨false,166767715⟩⟩, ⟨⟨true,16780056⟩,⟨true,16655301⟩⟩,
        ⟨⟨false,1707154⟩,⟨false,1723286⟩⟩, ⟨⟨true,179773⟩,⟨true,177640⟩⟩,
        ⟨⟨false,18679⟩,⟨false,19021⟩⟩, ⟨⟨true,2076⟩,⟨true,1952⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3182157297621⟩,⟨false,3183570792004⟩⟩, [
        ⟨⟨false,3172941650514⟩,⟨false,3174355236291⟩⟩,
        ⟨⟨true,199603477310⟩,⟨true,199211283979⟩⟩,
        ⟨⟨false,18362278949⟩,⟨false,18416994594⟩⟩, ⟨⟨true,1684380552⟩,⟨true,1677070222⟩⟩,
        ⟨⟨false,165517457⟩,⟨false,166476806⟩⟩, ⟨⟨true,16664096⟩,⟨true,16539623⟩⟩,
        ⟨⟨false,1699090⟩,⟨false,1715187⟩⟩, ⟨⟨true,178716⟩,⟨true,176554⟩⟩,
        ⟨⟨false,18554⟩,⟨false,18945⟩⟩, ⟨⟨true,2079⟩,⟨true,1909⟩⟩,
        ⟨⟨false,156⟩,⟨false,305⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3182157297621⟩,⟨false,3183570792004⟩⟩,
        ⟨⟨true,200446535541⟩,⟨true,200053107870⟩⟩,
        ⟨⟨false,18445366452⟩,⟨false,18500331618⟩⟩, ⟨⟨true,1692723307⟩,⟨true,1685373802⟩⟩,
        ⟨⟨false,166370576⟩,⟨false,167335523⟩⟩, ⟨⟨true,16753539⟩,⟨true,16628316⟩⟩,
        ⟨⟨false,1708434⟩,⟨false,1724634⟩⟩, ⟨⟨true,179727⟩,⟨true,177546⟩⟩,
        ⟨⟨false,18664⟩,⟨false,19054⟩⟩, ⟨⟨true,2092⟩,⟨true,1920⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3308365117489⟩,⟨false,3309866205681⟩⟩, [
        ⟨⟨false,3298697307295⟩,⟨false,3300199129222⟩⟩,
        ⟨⟨true,189168727324⟩,⟨true,188763165804⟩⟩,
        ⟨⟨false,19263099183⟩,⟨false,19319777347⟩⟩, ⟨⟨true,1603581832⟩,⟨true,1596043981⟩⟩,
        ⟨⟨false,173022204⟩,⟨false,174008827⟩⟩, ⟨⟨true,15945264⟩,⟨true,15817236⟩⟩,
        ⟨⟨false,1769781⟩,⟨false,1786367⟩⟩, ⟨⟨true,171619⟩,⟨true,169368⟩⟩,
        ⟨⟨false,19261⟩,⟨false,19704⟩⟩, ⟨⟨true,2026⟩,⟨true,1807⟩⟩,
        ⟨⟨false,144⟩,⟨false,341⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3308365117489⟩,⟨false,3309866205681⟩⟩,
        ⟨⟨true,189971233253⟩,⟨true,189564449125⟩⟩,
        ⟨⟨false,19349954678⟩,⟨false,19406882519⟩⟩, ⟨⟨true,1611563469⟩,⟨true,1603986283⟩⟩,
        ⟨⟨false,173910847⟩,⟨false,174903140⟩⟩, ⟨⟨true,16031135⟩,⟨true,15902342⟩⟩,
        ⟨⟨false,1779493⟩,⟨false,1796183⟩⟩, ⟨⟨true,172591⟩,⟨true,170319⟩⟩,
        ⟨⟨false,19374⟩,⟨false,19818⟩⟩, ⟨⟨true,2038⟩,⟨true,1818⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,446676598784⟩,⟨true,429496729600⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,446676598784⟩,⟨true,429496729600⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z25B0
