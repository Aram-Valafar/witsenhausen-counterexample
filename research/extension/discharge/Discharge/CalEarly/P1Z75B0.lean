import Discharge.CalEarly.P1Z75D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z75B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z75D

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

private def midA : Iv := ⟨⟨false,7445324082072⟩,⟨false,7446955047293⟩⟩
private def halfA : Iv := ⟨⟨false,3668207393231⟩,⟨false,3668227331414⟩⟩
private def midB : Iv := ⟨⟨false,14915369883791⟩,⟨false,14917059908166⟩⟩
private def halfB : Iv := ⟨⟨false,3801838408483⟩,⟨false,3801877529463⟩⟩
private def midDiff : Iv := ⟨⟨true,7470104860876⟩,⟨true,7470045801717⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710749382306⟩,⟨true,3710715658283⟩⟩,
    ⟨⟨false,128647969355⟩,⟨false,128648015892⟩⟩, ⟨⟨false,446666357⟩,⟨false,446758456⟩⟩,
    ⟨⟨true,20126874⟩,⟨true,20125851⟩⟩, ⟨⟨true,494315⟩,⟨true,494224⟩⟩,
    ⟨⟨false,23560⟩,⟨false,23567⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710716600529⟩,⟨false,3710748453884⟩⟩,
    ⟨⟨false,129450715364⟩,⟨false,129451068513⟩⟩, ⟨⟨false,829236231⟩,⟨false,829315970⟩⟩,
    ⟨⟨true,15608168⟩,⟨true,15607326⟩⟩, ⟨⟨true,780407⟩,⟨true,780351⟩⟩,
    ⟨⟨false,14807⟩,⟨false,14812⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954061295658⟩,⟨false,954219086625⟩⟩, [
        ⟨⟨false,950154690021⟩,⟨false,950316263447⟩⟩,
        ⟨⟨true,84611424914⟩,⟨true,84559402830⟩⟩, ⟨⟨false,7786226579⟩,⟨false,7796525052⟩⟩,
        ⟨⟨true,740585963⟩,⟨true,738930587⟩⟩, ⟨⟨false,71971386⟩,⟨false,72212756⟩⟩,
        ⟨⟨true,7198484⟩,⟨true,7165071⟩⟩, ⟨⟨false,726412⟩,⟨false,730919⟩⟩,
        ⟨⟨true,75372⟩,⟨true,74748⟩⟩, ⟨⟨false,7776⟩,⟨false,7885⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,954061295658⟩,⟨false,954219086625⟩⟩,
        ⟨⟨true,84982361320⟩,⟨true,84930023159⟩⟩, ⟨⟨false,7822329097⟩,⟨false,7832697076⟩⟩,
        ⟨⟨true,744191953⟩,⟨true,742525174⟩⟩, ⟨⟨false,72335862⟩,⟨false,72578910⟩⟩,
        ⟨⟨true,7236233⟩,⟨true,7202590⟩⟩, ⟨⟨false,730324⟩,⟨false,734860⟩⟩,
        ⟨⟨true,75789⟩,⟨true,75161⟩⟩, ⟨⟨false,7819⟩,⟨false,7931⟩⟩, ⟨⟨true,858⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1634906868581⟩,⟨false,1635111928642⟩⟩, [
        ⟨⟨false,1630568050872⟩,⟨false,1630776498716⟩⟩,
        ⟨⟨true,106051123972⟩,⟨true,105966201723⟩⟩, ⟨⟨false,8648798375⟩,⟨false,8662671278⟩⟩,
        ⟨⟨true,779451335⟩,⟨true,777520294⟩⟩, ⟨⟨false,73800023⟩,⟨false,74061490⟩⟩,
        ⟨⟨true,7289793⟩,⟨true,7254928⟩⟩, ⟨⟨false,730923⟩,⟨false,735566⟩⟩,
        ⟨⟨true,75635⟩,⟨true,74962⟩⟩, ⟨⟨false,7769⟩,⟨false,7926⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1634906868581⟩,⟨false,1635111928642⟩⟩,
        ⟨⟨true,106441472491⟩,⟨true,106356160118⟩⟩, ⟨⟨false,8685817411⟩,⟨false,8699766610⟩⟩,
        ⟨⟨true,783102913⟩,⟨true,781159938⟩⟩, ⟨⟨false,74166768⟩,⟨false,74429954⟩⟩,
        ⟨⟨true,7327662⟩,⟨true,7292565⟩⟩, ⟨⟨false,734842⟩,⟨false,739515⟩⟩,
        ⟨⟨true,76052⟩,⟨true,75375⟩⟩, ⟨⟨false,7812⟩,⟨false,7972⟩⟩, ⟨⟨true,890⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070015162798⟩,⟨false,2070261556783⟩⟩, [
        ⟨⟨false,2065462548993⟩,⟨false,2065712428909⟩⟩,
        ⟨⟨true,94547377627⟩,⟨true,94440333917⟩⟩, ⟨⟨false,9075414070⟩,⟨false,9090628222⟩⟩,
        ⟨⟨true,761341142⟩,⟨true,759306472⟩⟩, ⟨⟨false,74626999⟩,⟨false,74896065⟩⟩,
        ⟨⟨true,7250294⟩,⟨true,7214858⟩⟩, ⟨⟨false,732852⟩,⟨false,737572⟩⟩,
        ⟨⟨true,75557⟩,⟨true,74835⟩⟩, ⟨⟨false,7756⟩,⟨false,7961⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2070015162798⟩,⟨false,2070261556783⟩⟩,
        ⟨⟨true,94928622620⟩,⟨true,94821223897⟩⟩, ⟨⟨false,9112847778⟩,⟨false,9128140145⟩⟩,
        ⟨⟨true,764972896⟩,⟨true,762926134⟩⟩, ⟨⟨false,74994723⟩,⟨false,75265517⟩⟩,
        ⟨⟨true,7288114⟩,⟨true,7252444⟩⟩, ⟨⟨false,736772⟩,⟨false,741522⟩⟩,
        ⟨⟨true,75974⟩,⟨true,75248⟩⟩, ⟨⟨false,7799⟩,⟨false,8007⟩⟩, ⟨⟨true,906⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319027702355⟩,⟨false,2319333349058⟩⟩, [
        ⟨⟨false,2313545256897⟩,⟨false,2313855053082⟩⟩,
        ⟨⟨true,73511551938⟩,⟨true,73389344598⟩⟩, ⟨⟨false,10929439068⟩,⟨false,10946593253⟩⟩,
        ⟨⟨true,591965268⟩,⟨true,589685899⟩⟩, ⟨⟨false,90602060⟩,⟨false,90908280⟩⟩,
        ⟨⟨true,5701154⟩,⟨true,5660363⟩⟩, ⟨⟨false,886640⟩,⟨false,892127⟩⟩,
        ⟨⟨true,60000⟩,⟨true,59147⟩⟩, ⟨⟨false,9340⟩,⟨false,9596⟩⟩, ⟨⟨true,759⟩,⟨true,559⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2319027702355⟩,⟨false,2319333349058⟩⟩,
        ⟨⟨true,73807837329⟩,⟨true,73685307384⟩⟩, ⟨⟨false,10974891228⟩,⟨false,10992118968⟩⟩,
        ⟨⟨true,594819565⟩,⟨true,592527293⟩⟩, ⟨⟨false,91046968⟩,⟨false,91355126⟩⟩,
        ⟨⟨true,5731160⟩,⟨true,5690102⟩⟩, ⟨⟨false,891365⟩,⟨false,896887⟩⟩,
        ⟨⟨true,60332⟩,⟨true,59474⟩⟩, ⟨⟨false,9393⟩,⟨false,9652⟩⟩, ⟨⟨true,762⟩,⟨true,564⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1999808885101⟩,⟨false,2000474211599⟩⟩, [
        ⟨⟨false,1991140240240⟩,⟨false,1991801181939⟩⟩,
        ⟨⟨true,182820420068⟩,⟨true,182643137693⟩⟩,
        ⟨⟨false,17283871752⟩,⟨false,17315582473⟩⟩, ⟨⟨true,1685271690⟩,⟨true,1680392493⟩⟩,
        ⟨⟨false,167153067⟩,⟨false,167849966⟩⟩, ⟨⟨true,17042897⟩,⟨true,16947408⟩⟩,
        ⟨⟨false,1745603⟩,⟨false,1758387⟩⟩, ⟨⟨true,183860⟩,⟨true,182145⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19451⟩⟩, ⟨⟨true,2094⟩,⟨true,2026⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1999808885101⟩,⟨false,2000474211599⟩⟩,
        ⟨⟨true,183664612354⟩,⟨true,183486033663⟩⟩,
        ⟨⟨false,17367726696⟩,⟨false,17399667808⟩⟩, ⟨⟨true,1693809769⟩,⟨true,1688895398⟩⟩,
        ⟨⟨false,168028981⟩,⟨false,168730885⟩⟩, ⟨⟨true,17134998⟩,⟨true,17038826⟩⟩,
        ⟨⟨false,1755252⟩,⟨false,1768124⟩⟩, ⟨⟨true,184891⟩,⟨true,183174⟩⟩,
        ⟨⟨false,19310⟩,⟨false,19563⟩⟩, ⟨⟨true,2105⟩,⟨true,2037⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2888918001864⟩,⟨false,2889834489603⟩⟩, [
        ⟨⟨false,2879606741313⟩,⟨false,2880517705906⟩⟩,
        ⟨⟨true,213307063749⟩,⟨true,213064632353⟩⟩,
        ⟨⟨false,18566345593⟩,⟨false,18604402976⟩⟩, ⟨⟨true,1744933465⟩,⟨true,1739564322⟩⟩,
        ⟨⟨false,170024522⟩,⟨false,170757275⟩⟩, ⟨⟨true,17189395⟩,⟨true,17091330⟩⟩,
        ⟨⟨false,1752967⟩,⟨false,1765965⟩⟩, ⟨⟨true,184280⟩,⟨true,182511⟩⟩,
        ⟨⟨false,19199⟩,⟨false,19500⟩⟩, ⟨⟨true,2126⟩,⟨true,2010⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2888918001864⟩,⟨false,2889834489603⟩⟩,
        ⟨⟨true,214181055007⟩,⟨true,213937182443⟩⟩,
        ⟨⟨false,18651639897⟩,⟨false,18689940198⟩⟩, ⟨⟨true,1753544681⟩,⟨true,1748139398⟩⟩,
        ⟨⟨false,170904138⟩,⟨false,171641965⟩⟩, ⟨⟨true,17281694⟩,⟨true,17182942⟩⟩,
        ⟨⟨false,1762626⟩,⟨false,1775712⟩⟩, ⟨⟨true,185311⟩,⟨true,183541⟩⟩,
        ⟨⟨false,19311⟩,⟨false,19612⟩⟩, ⟨⟨true,2137⟩,⟨true,2021⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3240047612401⟩,⟨false,3241083342675⟩⟩, [
        ⟨⟨false,3230586772497⟩,⟨false,3231617147855⟩⟩,
        ⟨⟨true,204899701352⟩,⟨true,204634856882⟩⟩,
        ⟨⟨false,18864695921⟩,⟨false,18903754947⟩⟩, ⟨⟨true,1732585858⟩,⟨true,1727151077⟩⟩,
        ⟨⟨false,170579377⟩,⟨false,171316946⟩⟩, ⟨⟨true,17163178⟩,⟨true,17064734⟩⟩,
        ⟨⟨false,1754233⟩,⟨false,1767293⟩⟩, ⟨⟨true,184234⟩,⟨true,182417⟩⟩,
        ⟨⟨false,19184⟩,⟨false,19533⟩⟩, ⟨⟨true,2142⟩,⟨true,1978⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3240047612401⟩,⟨false,3241083342675⟩⟩,
        ⟨⟨true,205767488746⟩,⟨true,205501223813⟩⟩,
        ⟨⟨false,18950269360⟩,⟨false,18989570620⟩⟩, ⟨⟨true,1741183907⟩,⟨true,1735712901⟩⟩,
        ⟨⟨false,171459636⟩,⟨false,172202288⟩⟩, ⟨⟨true,17255445⟩,⟨true,17156315⟩⟩,
        ⟨⟨false,1763892⟩,⟨false,1777042⟩⟩, ⟨⟨true,185265⟩,⟨true,183447⟩⟩,
        ⟨⟨false,19296⟩,⟨false,19645⟩⟩, ⟨⟨true,2153⟩,⟨true,1989⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3363219647724⟩,⟨false,3364322111573⟩⟩, [
        ⟨⟨false,3353318042053⟩,⟨false,3354415538113⟩⟩,
        ⟨⟨true,194718170519⟩,⟨true,194445932143⟩⟩,
        ⟨⟨false,19743446100⟩,⟨false,19783624826⟩⟩, ⟨⟨true,1653782277⟩,⟨true,1648222687⟩⟩,
        ⟨⟨false,177897951⟩,⟨false,178650761⟩⟩, ⟨⟨true,16462197⟩,⟨true,16361587⟩⟩,
        ⟨⟨false,1823177⟩,⟨false,1836562⟩⟩, ⟨⟨true,177313⟩,⟨true,175422⟩⟩,
        ⟨⟨false,19874⟩,⟨false,20271⟩⟩, ⟨⟨true,2091⟩,⟨true,1879⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3363219647724⟩,⟨false,3364322111573⟩⟩,
        ⟨⟨true,195546433867⟩,⟨true,195272781341⟩⟩,
        ⟨⟨false,19832691542⟩,⟨false,19873111997⟩⟩, ⟨⟨true,1662028405⟩,⟨true,1656432627⟩⟩,
        ⟨⟨false,178812835⟩,⟨false,179570763⟩⟩, ⟨⟨true,16550977⟩,⟨true,16449673⟩⟩,
        ⟨⟨false,1833193⟩,⟨false,1846672⟩⟩, ⟨⟨true,178307⟩,⟨true,176414⟩⟩,
        ⟨⟨false,19989⟩,⟨false,20387⟩⟩, ⟨⟨true,2101⟩,⟨true,1889⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,824633720832⟩,⟨false,833223655424⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,824633720832⟩,⟨false,833223655424⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z75B0
