import Discharge.CalEarly.P1Z90D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z90B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z90D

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

private def midA : Iv := ⟨⟨false,7482838467640⟩,⟨false,7483654048752⟩⟩
private def halfA : Iv := ⟨⟨false,3668667070769⟩,⟨false,3668677089526⟩⟩
private def midB : Iv := ⟨⟨false,14954244722320⟩,⟨false,14955089929034⟩⟩
private def halfB : Iv := ⟨⟨false,3802739183906⟩,⟨false,3802758790761⟩⟩
private def midDiff : Iv := ⟨⟨true,7471435880285⟩,⟨true,7471406254678⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711466942030⟩,⟨true,3711449814932⟩⟩,
    ⟨⟨false,128649048470⟩,⟨false,128649072166⟩⟩, ⟨⟨false,448770100⟩,⟨false,448816188⟩⟩,
    ⟨⟨true,20103451⟩,⟨true,20102935⟩⟩, ⟨⟨true,496210⟩,⟨true,496161⟩⟩,
    ⟨⟨false,23510⟩,⟨false,23516⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711450391857⟩,⟨false,3711466368563⟩⟩,
    ⟨⟨false,129458861057⟩,⟨false,129459038703⟩⟩, ⟨⟨false,831062224⟩,⟨false,831102117⟩⟩,
    ⟨⟨true,15589620⟩,⟨true,15589193⟩⟩, ⟨⟨true,781566⟩,⟨true,781534⟩⟩,
    ⟨⟨false,14776⟩,⟨false,14782⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957427762548⟩,⟨false,957511826034⟩⟩, [
        ⟨⟨false,953506485145⟩,⟨false,953593341030⟩⟩,
        ⟨⟨true,84913464895⟩,⟨true,84882474233⟩⟩, ⟨⟨false,7818068824⟩,⟨false,7825197623⟩⟩,
        ⟨⟨true,743378416⟩,⟨true,742133495⟩⟩, ⟨⟨false,72299421⟩,⟨false,72490675⟩⟩,
        ⟨⟨true,7226650⟩,⟨true,7199198⟩⟩, ⟨⟨false,730010⟩,⟨false,733820⟩⟩,
        ⟨⟨true,75675⟩,⟨true,75131⟩⟩, ⟨⟨false,7817⟩,⟨false,7918⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957427762548⟩,⟨false,957511826034⟩⟩,
        ⟨⟨true,85285919067⟩,⟨true,85254582362⟩⟩, ⟨⟨false,7854324618⟩,⟨false,7861520179⟩⟩,
        ⟨⟨true,746999616⟩,⟨true,745744105⟩⟩, ⟨⟨false,72665590⟩,⟨false,72858388⟩⟩,
        ⟨⟨true,7264561⟩,⟨true,7236897⟩⟩, ⟨⟨false,733941⟩,⟨false,737777⟩⟩,
        ⟨⟨true,76091⟩,⟨true,75549⟩⟩, ⟨⟨false,7859⟩,⟨false,7963⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639116663252⟩,⟨false,1639230048908⟩⟩, [
        ⟨⟨false,1634762380533⟩,⟨false,1634877853595⟩⟩,
        ⟨⟨true,106387543776⟩,⟨true,106334608664⟩⟩, ⟨⟨false,8682872941⟩,⟨false,8692902588⟩⟩,
        ⟨⟨true,782318604⟩,⟨true,780838182⟩⟩, ⟨⟨false,74134154⟩,⟨false,74343134⟩⟩,
        ⟨⟨true,7318147⟩,⟨true,7289386⟩⟩, ⟨⟨false,734541⟩,⟨false,738478⟩⟩,
        ⟨⟨true,75938⟩,⟨true,75346⟩⟩, ⟨⟨false,7810⟩,⟨false,7959⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1639116663252⟩,⟨false,1639230048908⟩⟩,
        ⟨⟨true,106779460557⟩,⟨true,106726099336⟩⟩, ⟨⟨false,8720047720⟩,⟨false,8730150903⟩⟩,
        ⟨⟨true,785985507⟩,⟨true,784493989⟩⟩, ⟨⟨false,74502602⟩,⟨false,74713164⟩⟩,
        ⟨⟨true,7356179⟩,⟨true,7327203⟩⟩, ⟨⟨false,738479⟩,⟨false,742441⟩⟩,
        ⟨⟨true,76354⟩,⟨true,75764⟩⟩, ⟨⟨false,7852⟩,⟨false,8004⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2073768283254⟩,⟨false,2073913149796⟩⟩, [
        ⟨⟨false,2069200745660⟩,⟨false,2069347632149⟩⟩,
        ⟨⟨true,94901115808⟩,⟨true,94833008678⟩⟩, ⟨⟨false,9108755935⟩,⟨false,9119759600⟩⟩,
        ⟨⟨true,764241839⟩,⟨true,762678173⟩⟩, ⟨⟨false,74959537⟩,⟨false,75174955⟩⟩,
        ⟨⟨true,7278725⟩,⟨true,7249462⟩⟩, ⟨⟨false,736466⟩,⟨false,740474⟩⟩,
        ⟨⟨true,75860⟩,⟨true,75220⟩⟩, ⟨⟨false,7797⟩,⟨false,7994⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073768283254⟩,⟨false,2073913149796⟩⟩,
        ⟨⟨true,95283952367⟩,⟨true,95215451267⟩⟩, ⟨⟨false,9146344313⟩,⟨false,9157423408⟩⟩,
        ⟨⟨true,767888970⟩,⟨true,766314057⟩⟩, ⟨⟨false,75328957⟩,⟨false,75545971⟩⟩,
        ⟨⟨true,7316710⟩,⟨true,7287228⟩⟩, ⟨⟨false,740406⟩,⟨false,744439⟩⟩,
        ⟨⟨true,76276⟩,⟨true,75638⟩⟩, ⟨⟨false,7839⟩,⟨false,8039⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321950981622⟩,⟨false,2322136735828⟩⟩, [
        ⟨⟨false,2316457236789⟩,⟨false,2316645429911⟩⟩,
        ⟨⟨true,73937794318⟩,⟨true,73859954331⟩⟩, ⟨⟨false,10956187713⟩,⟨false,10968342025⟩⟩,
        ⟨⟨true,595484535⟩,⟨true,593775287⟩⟩, ⟨⟨false,90874956⟩,⟨false,91115748⟩⟩,
        ⟨⟨true,5735470⟩,⟨true,5702228⟩⟩, ⟨⟨false,889664⟩,⟨false,894276⟩⟩,
        ⟨⟨true,60364⟩,⟨true,59613⟩⟩, ⟨⟨false,9375⟩,⟨false,9623⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321950981622⟩,⟨false,2322136735828⟩⟩,
        ⟨⟨true,74236009766⟩,⟨true,74157800983⟩⟩, ⟨⟨false,11001762022⟩,⟨false,11013986451⟩⟩,
        ⟨⟨true,598357404⟩,⟨true,596636288⟩⟩, ⟨⟨false,91321235⟩,⟨false,91563808⟩⟩,
        ⟨⟨true,5765672⟩,⟨true,5732176⟩⟩, ⟨⟨false,894405⟩,⟨false,899049⟩⟩,
        ⟨⟨true,60698⟩,⟨true,59946⟩⟩, ⟨⟨false,9426⟩,⟨false,9675⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2008018295513⟩,⟨false,2008507139219⟩⟩, [
        ⟨⟨false,1999313609467⟩,⟨false,1999796182350⟩⟩,
        ⟨⟨true,183559324983⟩,⟨true,183427433550⟩⟩,
        ⟨⟨false,17361081505⟩,⟨false,17385937161⟩⟩, ⟨⟨true,1692139285⟩,⟨true,1688161197⟩⟩,
        ⟨⟨false,167949213⟩,⟨false,168534196⟩⟩, ⟨⟨true,17112219⟩,⟨true,17030253⟩⟩,
        ⟨⟨false,1754338⟩,⟨false,1765504⟩⟩, ⟨⟨true,184594⟩,⟨true,183079⟩⟩,
        ⟨⟨false,19299⟩,⟨false,19530⟩⟩, ⟨⟨true,2101⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2008018295513⟩,⟨false,2008507139219⟩⟩,
        ⟨⟨true,184407212047⟩,⟨true,184273972141⟩⟩,
        ⟨⟨false,17445311096⟩,⟨false,17470390053⟩⟩, ⟨⟨true,1700714565⟩,⟨true,1696703200⟩⟩,
        ⟨⟨false,168829257⟩,⟨false,169418937⟩⟩, ⟨⟨true,17204711⟩,⟨true,17122114⟩⟩,
        ⟨⟨false,1764027⟩,⟨false,1775283⟩⟩, ⟨⟨true,185637⟩,⟨true,184109⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19638⟩⟩, ⟨⟨true,2115⟩,⟨true,2047⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2898474026344⟩,⟨false,2899186255825⟩⟩, [
        ⟨⟨false,2889125732819⟩,⟨false,2889830133433⟩⟩,
        ⟨⟨true,214092032209⟩,⟨true,213908939657⟩⟩,
        ⟨⟨false,18646420037⟩,⟨false,18676696522⟩⟩, ⟨⟨true,1751886723⟩,⟨true,1747476333⟩⟩,
        ⟨⟨false,170828061⟩,⟨false,171445386⟩⟩, ⟨⟨true,17258897⟩,⟨true,17174565⟩⟩,
        ⟨⟨false,1761724⟩,⟨false,1773090⟩⟩, ⟨⟨true,185014⟩,⟨true,183447⟩⟩,
        ⟨⟨false,19300⟩,⟨false,19579⟩⟩, ⟨⟨true,2133⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2898474026344⟩,⟨false,2899186255825⟩⟩,
        ⟨⟨true,214969779754⟩,⟨true,214785185437⟩⟩,
        ⟨⟨false,18732091823⟩,⟨false,18762604106⟩⟩, ⟨⟨true,1760535265⟩,⟨true,1756090663⟩⟩,
        ⟨⟨false,171711813⟩,⟨false,172333907⟩⟩, ⟨⟨true,17351588⟩,⟨true,17266618⟩⟩,
        ⟨⟨false,1771423⟩,⟨false,1782880⟩⟩, ⟨⟨true,186058⟩,⟨true,184477⟩⟩,
        ⟨⟨false,19409⟩,⟨false,19687⟩⟩, ⟨⟨true,2147⟩,⟨true,2031⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3249217344315⟩,⟨false,3250040725422⟩⟩, [
        ⟨⟨false,3239719743903⟩,⟨false,3240535348846⟩⟩,
        ⟨⟨true,205693124796⟩,⟨true,205493010667⟩⟩,
        ⟨⟨false,18944469963⟩,⟨false,18975490424⟩⟩, ⟨⟨true,1739550003⟩,⟨true,1735087699⟩⟩,
        ⟨⟨false,171382532⟩,⟨false,172003911⟩⟩, ⟨⟨true,17232690⟩,⟨true,17148025⟩⟩,
        ⟨⟨false,1762989⟩,⟨false,1774414⟩⟩, ⟨⟨true,184968⟩,⟨true,183353⟩⟩,
        ⟨⟨false,19285⟩,⟨false,19612⟩⟩, ⟨⟨true,2149⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3249217344315⟩,⟨false,3250040725422⟩⟩,
        ⟨⟨true,206564678334⟩,⟨true,206363081181⟩⟩,
        ⟨⟨false,19030420512⟩,⟨false,19061676066⟩⟩, ⟨⟨true,1748185388⟩,⟨true,1743688796⟩⟩,
        ⟨⟨false,172266925⟩,⟨false,172893084⟩⟩, ⟨⟨true,17325348⟩,⟨true,17240045⟩⟩,
        ⟨⟨false,1772689⟩,⟨false,1784207⟩⟩, ⟨⟨true,186012⟩,⟨true,184383⟩⟩,
        ⟨⟨false,19394⟩,⟨false,19720⟩⟩, ⟨⟨true,2163⟩,⟨true,1999⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3371929992464⟩,⟨false,3372809922092⟩⟩, [
        ⟨⟨false,3361993346298⟩,⟨false,3362865777170⟩⟩,
        ⟨⟨true,195548673121⟩,⟨true,195343864995⟩⟩,
        ⟨⟨false,19820086192⟩,⟨false,19851847413⟩⟩, ⟨⟨true,1661021671⟩,⟨true,1656480663⟩⟩,
        ⟨⟨false,178676124⟩,⟨false,179307388⟩⟩, ⟨⟨true,16534035⟩,⟨true,16447820⟩⟩,
        ⟨⟨false,1831711⟩,⟨false,1843388⟩⟩, ⟨⟨true,178069⟩,⟨true,176387⟩⟩,
        ⟨⟨false,19972⟩,⟨false,20349⟩⟩, ⟨⟨true,2099⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3371929992464⟩,⟨false,3372809922092⟩⟩,
        ⟨⟨true,196380853492⟩,⟨true,196174565851⟩⟩,
        ⟨⟨false,19909695049⟩,⟨false,19941690522⟩⟩, ⟨⟨true,1669306415⟩,⟨true,1664731238⟩⟩,
        ⟨⟨false,179595021⟩,⟨false,180231082⟩⟩, ⟨⟨true,16623226⟩,⟨true,16536361⟩⟩,
        ⟨⟨false,1841764⟩,⟨false,1853541⟩⟩, ⟨⟨true,179076⟩,⟨true,177381⟩⟩,
        ⟨⟨false,20084⟩,⟨false,20460⟩⟩, ⟨⟨true,2111⟩,⟨true,1899⟩⟩,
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
        (hz : (⟨⟨false,1022202216448⟩,⟨false,1026497183744⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1022202216448⟩,⟨false,1026497183744⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z90B0
