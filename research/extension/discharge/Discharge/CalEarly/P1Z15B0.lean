import Discharge.CalEarly.P1Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z15B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z15D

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

private def midA : Iv := ⟨⟨false,7138854852897⟩,⟨false,7142116688088⟩⟩
private def halfA : Iv := ⟨⟨false,3664535754070⟩,⟨false,3664575582412⟩⟩
private def midB : Iv := ⟨⟨false,14597945705631⟩,⟨false,14601325566311⟩⟩
private def halfB : Iv := ⟨⟨false,3794555098659⟩,⟨false,3794633295815⟩⟩
private def midDiff : Iv := ⟨⟨true,7459208878224⟩,⟨true,7459090852731⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704863895527⟩,⟨true,3704801725239⟩⟩,
    ⟨⟨false,128639862644⟩,⟨false,128639955302⟩⟩, ⟨⟨false,429410567⟩,⟨false,429594723⟩⟩,
    ⟨⟨true,20316523⟩,⟨true,20314483⟩⟩, ⟨⟨true,478350⟩,⟨true,478173⟩⟩,
    ⟨⟨false,23984⟩,⟨false,23994⟩⟩, ⟨⟨false,523⟩,⟨false,527⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704798498151⟩,⟨false,3704867177960⟩⟩,
    ⟨⟨false,129385967938⟩,⟨false,129386673194⟩⟩, ⟨⟨false,814278442⟩,⟨false,814437895⟩⟩,
    ⟨⟨true,15762585⟩,⟨true,15760908⟩⟩, ⟨⟨true,770775⟩,⟨true,770666⟩⟩,
    ⟨⟨false,15064⟩,⟨false,15072⟩⟩, ⟨⟨false,809⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,927054284452⟩,⟨false,927352942654⟩⟩, [
        ⟨⟨false,923265690306⟩,⟨false,923569538619⟩⟩,
        ⟨⟨true,82144603977⟩,⟨true,82057759821⟩⟩, ⟨⟨false,7546837638⟩,⟨false,7562213018⟩⟩,
        ⟨⟨true,717753678⟩,⟨true,715455905⟩⟩, ⟨⟨false,69620939⟩,⟨false,69939166⟩⟩,
        ⟨⟨true,6967942⟩,⟨true,6925560⟩⟩, ⟨⟨false,701644⟩,⟨false,707188⟩⟩,
        ⟨⟨true,72895⟩,⟨true,72158⟩⟩, ⟨⟨false,7501⟩,⟨false,7624⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,927054284452⟩,⟨false,927352942654⟩⟩,
        ⟨⟨true,82503906432⟩,⟨true,82416801462⟩⟩, ⟨⟨false,7581779644⟩,⟨false,7597227418⟩⟩,
        ⟨⟨true,721242353⟩,⟨true,718932136⟩⟩, ⟨⟨false,69973165⟩,⟨false,70293247⟩⟩,
        ⟨⟨true,7004433⟩,⟨true,6961797⟩⟩, ⟨⟨false,705423⟩,⟨false,710994⟩⟩,
        ⟨⟨true,73298⟩,⟨true,72555⟩⟩, ⟨⟨false,7543⟩,⟨false,7665⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1601071160033⟩,⟨false,1601449704582⟩⟩, [
        ⟨⟨false,1596856648965⟩,⟨false,1597240910749⟩⟩,
        ⟨⟨true,103299068973⟩,⟨true,103161282991⟩⟩, ⟨⟨false,8395364255⟩,⟨false,8415396958⟩⟩,
        ⟨⟨true,755995487⟩,⟨true,753358809⟩⟩, ⟨⟨false,71414795⟩,⟨false,71756771⟩⟩,
        ⟨⟨true,7057658⟩,⟨true,7013611⟩⟩, ⟨⟨false,706059⟩,⟨false,711755⟩⟩,
        ⟨⟨true,73155⟩,⟨true,72367⟩⟩, ⟨⟨false,7494⟩,⟨false,7665⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1601071160033⟩,⟨false,1601449704582⟩⟩,
        ⟨⟨true,103677449730⟩,⟨true,103539340839⟩⟩, ⟨⟨false,8431206362⟩,⟨false,8451318105⟩⟩,
        ⟨⟨true,759528899⟩,⟨true,756879246⟩⟩, ⟨⟨false,71769244⟩,⟨false,72113120⟩⟩,
        ⟨⟨true,7094268⟩,⟨true,7049964⟩⟩, ⟨⟨false,709844⟩,⟨false,715568⟩⟩,
        ⟨⟨true,73558⟩,⟨true,72765⟩⟩, ⟨⟨false,7536⟩,⟨false,7706⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2039992060602⟩,⟨false,2040430136372⟩⟩, [
        ⟨⟨false,2035560335624⟩,⟨false,2036004508686⟩⟩,
        ⟨⟨true,91648895661⟩,⟨true,91476894696⟩⟩, ⟨⟨false,8828198544⟩,⟨false,8850235505⟩⟩,
        ⟨⟨true,737600386⟩,⟨true,734822765⟩⟩, ⟨⟨false,72255439⟩,⟨false,72607153⟩⟩,
        ⟨⟨true,7017480⟩,⟨true,6972741⟩⟩, ⟨⟨false,708022⟩,⟨false,713801⟩⟩,
        ⟨⟨true,73075⟩,⟨true,72239⟩⟩, ⟨⟨false,7481⟩,⟨false,7700⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2039992060602⟩,⟨false,2040430136372⟩⟩,
        ⟨⟨true,92018018197⟩,⟨true,91845735100⟩⟩, ⟨⟨false,8864462658⟩,⟨false,8886580658⟩⟩,
        ⟨⟨true,741113614⟩,⟨true,738322842⟩⟩, ⟨⟨false,72610882⟩,⟨false,72964514⟩⟩,
        ⟨⟨true,7054044⟩,⟨true,7009042⟩⟩, ⟨⟨false,711810⟩,⟨false,717617⟩⟩,
        ⟨⟨true,73478⟩,⟨true,72637⟩⟩, ⟨⟨false,7523⟩,⟨false,7741⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2295997084608⟩,⟨false,2296532023722⟩⟩, [
        ⟨⟨false,2290606982779⟩,⟨false,2291149101776⟩⟩,
        ⟨⟨true,70000586943⟩,⟨true,69803036390⟩⟩, ⟨⟨false,10738030216⟩,⟨false,10763477834⟩⟩,
        ⟨⟨true,562979623⟩,⟨true,559770880⟩⟩, ⟨⟨false,88737028⟩,⟨false,89148315⟩⟩,
        ⟨⟨true,5418272⟩,⟨true,5365548⟩⟩, ⟨⟨false,866858⟩,⟨false,873707⟩⟩,
        ⟨⟨true,56999⟩,⟨true,56000⟩⟩, ⟨⟨false,9118⟩,⟨false,9393⟩⟩, ⟨⟨true,723⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295997084608⟩,⟨false,2296532023722⟩⟩,
        ⟨⟨true,70282068187⟩,⟨true,70084280391⟩⟩, ⟨⟨false,10782571750⟩,⟨false,10808096842⟩⟩,
        ⟨⟨true,565689852⟩,⟨true,562466711⟩⟩, ⟨⟨false,89172224⟩,⟨false,89585710⟩⟩,
        ⟨⟨true,5446755⟩,⟨true,5393729⟩⟩, ⟨⟨false,871478⟩,⟨false,878361⟩⟩,
        ⟨⟨true,57317⟩,⟨true,56308⟩⟩, ⟨⟨false,9170⟩,⟨false,9444⟩⟩, ⟨⟨true,725⟩,⟨true,527⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1934239451810⟩,⟨false,1935210292624⟩⟩, [
        ⟨⟨false,1925873934678⟩,⟨false,1926845120412⟩⟩,
        ⟨⟨true,176648139749⟩,⟨true,176381806990⟩⟩,
        ⟨⟨false,16667646951⟩,⟨false,16712969245⟩⟩, ⟨⟨true,1625069868⟩,⟨true,1618407526⟩⟩,
        ⟨⟨false,160802703⟩,⟨false,161719111⟩⟩, ⟨⟨true,16408505⟩,⟨true,16286798⟩⟩,
        ⟨⟨false,1676008⟩,⟨false,1691868⟩⟩, ⟨⟨true,176803⟩,⟨true,174739⟩⟩,
        ⟨⟨false,18401⟩,⟨false,18699⟩⟩, ⟨⟨true,2014⟩,⟨true,1936⟩⟩,
        ⟨⟨false,187⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1934239451810⟩,⟨false,1935210292624⟩⟩,
        ⟨⟨true,177461606361⟩,⟨true,177194172204⟩⟩,
        ⟨⟨false,16748370679⟩,⟨false,16793928007⟩⟩, ⟨⟨true,1633284640⟩,⟨true,1626584409⟩⟩,
        ⟨⟨false,161644245⟩,⟨false,162566147⟩⟩, ⟨⟨true,16497020⟩,⟨true,16374549⟩⟩,
        ⟨⟨false,1685259⟩,⟨false,1701222⟩⟩, ⟨⟨true,177800⟩,⟨true,175721⟩⟩,
        ⟨⟨false,18506⟩,⟨false,18805⟩⟩, ⟨⟨true,2025⟩,⟨true,1947⟩⟩,
        ⟨⟨false,188⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2812477405329⟩,⟨false,2813743067213⟩⟩, [
        ⟨⟨false,2803479900544⟩,⟨false,2804745766100⟩⟩,
        ⟨⟨true,206678715866⟩,⟨true,206317179900⟩⟩,
        ⟨⟨false,17926897354⟩,⟨false,17980535463⟩⟩, ⟨⟨true,1683690104⟩,⟨true,1676417052⟩⟩,
        ⟨⟨false,163614183⟩,⟨false,164573677⟩⟩, ⟨⟨true,16552272⟩,⟨true,16427559⟩⟩,
        ⟨⟨false,1683200⟩,⟨false,1699302⟩⟩, ⟨⟨true,177217⟩,⟨true,175096⟩⟩,
        ⟨⟨false,18402⟩,⟨false,18748⟩⟩, ⟨⟨true,2046⟩,⟨true,1920⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2812477405329⟩,⟨false,2813743067213⟩⟩,
        ⟨⟨true,207521418730⟩,⟨true,207158659193⟩⟩,
        ⟨⟨false,18009032341⟩,⟨false,18062917808⟩⟩, ⟨⟨true,1691976548⟩,⟨true,1684664619⟩⟩,
        ⟨⟨false,164459346⟩,⟨false,165424408⟩⟩, ⟨⟨true,16640980⟩,⟨true,16515498⟩⟩,
        ⟨⟨false,1692462⟩,⟨false,1708667⟩⟩, ⟨⟨true,178214⟩,⟨true,176079⟩⟩,
        ⟨⟨false,18507⟩,⟨false,18854⟩⟩, ⟨⟨true,2057⟩,⟨true,1931⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3166828832083⟩,⟨false,3168227116407⟩⟩, [
        ⟨⟨false,3157679443537⟩,⟨false,3159078371609⟩⟩,
        ⟨⟨true,198169083403⟩,⟨true,197772615957⟩⟩,
        ⟨⟨false,18229279263⟩,⟨false,18284525596⟩⟩, ⟨⟨true,1671170399⟩,⟨true,1663798717⟩⟩,
        ⟨⟨false,164176758⟩,⟨false,165142903⟩⟩, ⟨⟨true,16525696⟩,⟨true,16400505⟩⟩,
        ⟨⟨false,1684483⟩,⟨false,1700654⟩⟩, ⟨⟨true,177171⟩,⟨true,175002⟩⟩,
        ⟨⟨false,18387⟩,⟨false,18781⟩⟩, ⟨⟨true,2062⟩,⟨true,1888⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3166828832083⟩,⟨false,3168227116407⟩⟩,
        ⟨⟨true,199005485577⟩,⟨true,198607820255⟩⟩,
        ⟨⟨false,18311697598⟩,⟨false,18367190818⟩⟩, ⟨⟨true,1679443475⟩,⟨true,1672032818⟩⟩,
        ⟨⟨false,165022575⟩,⟨false,165994298⟩⟩, ⟨⟨true,16614371⟩,⟨true,16488410⟩⟩,
        ⟨⟨false,1693746⟩,⟨false,1710021⟩⟩, ⟨⟨true,178168⟩,⟨true,175985⟩⟩,
        ⟨⟨false,18492⟩,⟨false,18887⟩⟩, ⟨⟨true,2073⟩,⟨true,1899⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3293873123621⟩,⟨false,3295359152225⟩⟩, [
        ⟨⟨false,3284268418329⟩,⟨false,3285755761122⟩⟩,
        ⟨⟨true,187663635382⟩,⟨true,187253408947⟩⟩,
        ⟨⟨false,19136334685⟩,⟨false,19193604513⟩⟩, ⟨⟨true,1589801983⟩,⟨true,1582195059⟩⟩,
        ⟨⟨false,171735190⟩,⟨false,172729555⟩⟩, ⟨⟨true,15801667⟩,⟨true,15672810⟩⟩,
        ⟨⟨false,1755689⟩,⟨false,1772362⟩⟩, ⟨⟨true,170023⟩,⟨true,167761⟩⟩,
        ⟨⟨false,19098⟩,⟨false,19545⟩⟩, ⟨⟨true,2008⟩,⟨true,1786⟩⟩,
        ⟨⟨false,143⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3293873123621⟩,⟨false,3295359152225⟩⟩,
        ⟨⟨true,188459197215⟩,⟨true,188047785848⟩⟩,
        ⟨⟨false,19222548164⟩,⟨false,19280065019⟩⟩, ⟨⟨true,1597711309⟩,⟨true,1590065250⟩⟩,
        ⟨⟨false,172616788⟩,⟨false,173616809⟩⟩, ⟨⟨true,15886746⟩,⟨true,15757098⟩⟩,
        ⟨⟨false,1765321⟩,⟨false,1782100⟩⟩, ⟨⟨true,170980⟩,⟨true,168704⟩⟩,
        ⟨⟨false,19208⟩,⟨false,19656⟩⟩, ⟨⟨true,2019⟩,⟨true,1797⟩⟩,
        ⟨⟨false,144⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,790273982464⟩,⟨true,773094113280⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,790273982464⟩,⟨true,773094113280⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z15B0
