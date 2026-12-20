import Discharge.CalEarly.P1Z92D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z92B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z92D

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

private def midA : Iv := ⟨⟨false,7486916394071⟩,⟨false,7487731986007⟩⟩
private def halfA : Iv := ⟨⟨false,3668717174698⟩,⟨false,3668727198912⟩⟩
private def midB : Iv := ⟨⟨false,14958470791617⟩,⟨false,14959316019713⟩⟩
private def halfB : Iv := ⟨⟨false,3802837222845⟩,⟨false,3802856834798⟩⟩
private def midDiff : Iv := ⟨⟨true,7471584033707⟩,⟨true,7471554397545⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711546851215⟩,⟨true,3711529698250⟩⟩,
    ⟨⟨false,128649166954⟩,⟨false,128649190698⟩⟩, ⟨⟨false,448998652⟩,⟨false,449044745⟩⟩,
    ⟨⟨true,20100903⟩,⟨true,20100386⟩⟩, ⟨⟨true,496420⟩,⟨true,496370⟩⟩,
    ⟨⟨false,23504⟩,⟨false,23510⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711530283719⟩,⟨false,3711546269197⟩⟩,
    ⟨⟨false,129459749450⟩,⟨false,129459927214⟩⟩, ⟨⟨false,831260641⟩,⟨false,831300536⟩⟩,
    ⟨⟨true,15587610⟩,⟨true,15587183⟩⟩, ⟨⟨true,781693⟩,⟨true,781662⟩⟩,
    ⟨⟨false,14773⟩,⟨false,14778⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957794474748⟩,⟨false,957878538244⟩⟩, [
        ⟨⟨false,953870360224⟩,⟨false,953957214776⟩⟩,
        ⟨⟨true,84960915653⟩,⟨true,84929876475⟩⟩, ⟨⟨false,7823720982⟩,⟨false,7830859486⟩⟩,
        ⟨⟨true,744031076⟩,⟨true,742784530⟩⟩, ⟨⟨false,72373424⟩,⟨false,72564932⟩⟩,
        ⟨⟨true,7235068⟩,⟨true,7207576⟩⟩, ⟨⟨false,730959⟩,⟨false,734771⟩⟩,
        ⟨⟨true,75782⟩,⟨true,75240⟩⟩, ⟨⟨false,7831⟩,⟨false,7929⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957794474748⟩,⟨false,957878538244⟩⟩,
        ⟨⟨true,85333696926⟩,⟨true,85302311456⟩⟩, ⟨⟨false,7860013927⟩,⟨false,7867219259⟩⟩,
        ⟨⟨true,747656499⟩,⟨true,746399343⟩⟩, ⟨⟨false,72740069⟩,⟨false,72933125⟩⟩,
        ⟨⟨true,7273034⟩,⟨true,7245327⟩⟩, ⟨⟨false,734895⟩,⟨false,738737⟩⟩,
        ⟨⟨true,76201⟩,⟨true,75657⟩⟩, ⟨⟨false,7874⟩,⟨false,7974⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639575141638⟩,⟨false,1639688577200⟩⟩, [
        ⟨⟨false,1635217622314⟩,⟨false,1635333144153⟩⟩,
        ⟨⟨true,106448743286⟩,⟨true,106395732169⟩⟩, ⟨⟨false,8689321900⟩,⟨false,8699363860⟩⟩,
        ⟨⟨true,783017538⟩,⟨true,781535233⟩⟩, ⟨⟨false,74210820⟩,⟨false,74420079⟩⟩,
        ⟨⟨true,7326726⟩,⟨true,7297916⟩⟩, ⟨⟨false,735499⟩,⟨false,739438⟩⟩,
        ⟨⟨true,76046⟩,⟨true,75455⟩⟩, ⟨⟨false,7824⟩,⟨false,7970⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639575141638⟩,⟨false,1639688577200⟩⟩,
        ⟨⟨true,106841010289⟩,⟨true,106787572760⟩⟩, ⟨⟨false,8726535169⟩,⟨false,8736650734⟩⟩,
        ⟨⟨true,786688750⟩,⟨true,785195316⟩⟩, ⟨⟨false,74579747⟩,⟨false,74790592⟩⟩,
        ⟨⟨true,7364809⟩,⟨true,7335786⟩⟩, ⟨⟨false,739442⟩,⟨false,743411⟩⟩,
        ⟨⟨true,76466⟩,⟨true,75872⟩⟩, ⟨⟨false,7867⟩,⟨false,8015⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074176047240⟩,⟨false,2074320996825⟩⟩, [
        ⟨⟨false,2069605481139⟩,⟨false,2069752449681⟩⟩,
        ⟨⟨true,94970566915⟩,⟨true,94902371732⟩⟩, ⟨⟨false,9114788729⟩,⟨false,9125804997⟩⟩,
        ⟨⟨true,764963097⟩,⟨true,763397582⟩⟩, ⟨⟨false,75034972⟩,⟨false,75250665⟩⟩,
        ⟨⟨true,7287375⟩,⟨true,7258059⟩⟩, ⟨⟨false,737422⟩,⟨false,741429⟩⟩,
        ⟨⟨true,75968⟩,⟨true,75329⟩⟩, ⟨⟨false,7811⟩,⟨false,8005⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074176047240⟩,⟨false,2074320996825⟩⟩,
        ⟨⟨true,95353764883⟩,⟨true,95285175411⟩⟩, ⟨⟨false,9152414975⟩,⟨false,9163506752⟩⟩,
        ⟨⟨true,768614572⟩,⟨true,767037775⟩⟩, ⟨⟨false,75404872⟩,⟨false,75622162⟩⟩,
        ⟨⟨true,7325408⟩,⟨true,7295880⟩⟩, ⟨⟨false,741367⟩,⟨false,745405⟩⟩,
        ⟨⟨true,76388⟩,⟨true,75746⟩⟩, ⟨⟨false,7854⟩,⟨false,8050⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322266692103⟩,⟨false,2322452541012⟩⟩, [
        ⟨⟨false,2316770590649⟩,⟨false,2316958877837⟩⟩,
        ⟨⟨true,74018868682⟩,⟨true,73940937781⟩⟩, ⟨⟨false,10960880237⟩,⟨false,10973047681⟩⟩,
        ⟨⟨true,596354984⟩,⟨true,594643858⟩⟩, ⟨⟨false,90933957⟩,⟨false,91175020⟩⟩,
        ⟨⟨true,5745930⟩,⟨true,5712636⟩⟩, ⟨⟨false,890419⟩,⟨false,895034⟩⟩,
        ⟨⟨true,60494⟩,⟨true,59743⟩⟩, ⟨⟨false,9384⟩,⟨false,9631⟩⟩, ⟨⟨true,764⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322266692103⟩,⟨false,2322452541012⟩⟩,
        ⟨⟨true,74317520359⟩,⟨true,74239220334⟩⟩, ⟨⟨false,11006484169⟩,⟨false,11018721810⟩⟩,
        ⟨⟨true,599233107⟩,⟨true,597510078⟩⟩, ⟨⟨false,91380615⟩,⟨false,91623457⟩⟩,
        ⟨⟨true,5776192⟩,⟨true,5742656⟩⟩, ⟨⟨false,895164⟩,⟨false,899813⟩⟩,
        ⟨⟨true,60831⟩,⟨true,60077⟩⟩, ⟨⟨false,9438⟩,⟨false,9685⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2008912945170⟩,⟨false,2009402308638⟩⟩, [
        ⟨⟨false,2000206706618⟩,⟨false,2000689795859⟩⟩,
        ⟨⟨true,183616071155⟩,⟨true,183484060715⟩⟩,
        ⟨⟨false,17364183851⟩,⟨false,17389057103⟩⟩, ⟨⟨true,1692232985⟩,⟨true,1688252765⟩⟩,
        ⟨⟨false,167938023⟩,⟨false,168523222⟩⟩, ⟨⟨true,17109078⟩,⟨true,17027100⟩⟩,
        ⟨⟨false,1753808⟩,⟨false,1764973⟩⟩, ⟨⟨true,184516⟩,⟨true,182998⟩⟩,
        ⟨⟨false,19291⟩,⟨false,19517⟩⟩, ⟨⟨true,2101⟩,⟨true,2034⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2008912945170⟩,⟨false,2009402308638⟩⟩,
        ⟨⟨true,184464004440⟩,⟨true,184330644934⟩⟩,
        ⟨⟨false,17448407801⟩,⟨false,17473504421⟩⟩, ⟨⟨true,1700806679⟩,⟨true,1696793182⟩⟩,
        ⟨⟨false,168817801⟩,⟨false,169407694⟩⟩, ⟨⟨true,17201534⟩,⟨true,17118915⟩⟩,
        ⟨⟨false,1763490⟩,⟨false,1774749⟩⟩, ⟨⟨true,185559⟩,⟨true,184032⟩⟩,
        ⟨⟨false,19400⟩,⟨false,19628⟩⟩, ⟨⟨true,2115⟩,⟨true,2046⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2899515252981⟩,⟨false,2900228191527⟩⟩, [
        ⟨⟨false,2890165693897⟩,⟨false,2890870800021⟩⟩,
        ⟨⟨true,214142419314⟩,⟨true,213959179282⟩⟩,
        ⟨⟨false,18648948781⟩,⟨false,18679243950⟩⟩, ⟨⟨true,1751939962⟩,⟨true,1747527484⟩⟩,
        ⟨⟨false,170814229⟩,⟨false,171431756⟩⟩, ⟨⟨true,17255585⟩,⟨true,17171243⟩⟩,
        ⟨⟨false,1761182⟩,⟨false,1772548⟩⟩, ⟨⟨true,184936⟩,⟨true,183365⟩⟩,
        ⟨⟨false,19292⟩,⟨false,19566⟩⟩, ⟨⟨true,2133⟩,⟨true,2018⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2899515252981⟩,⟨false,2900228191527⟩⟩,
        ⟨⟨true,215020192826⟩,⟨true,214835450461⟩⟩,
        ⟨⟨false,18734613607⟩,⟨false,18765144637⟩⟩, ⟨⟨true,1760586838⟩,⟨true,1756140147⟩⟩,
        ⟨⟨false,171697711⟩,⟨false,172320006⟩⟩, ⟨⟨true,17348241⟩,⟨true,17263252⟩⟩,
        ⟨⟨false,1770875⟩,⟨false,1782334⟩⟩, ⟨⟨true,185979⟩,⟨true,184400⟩⟩,
        ⟨⟨false,19401⟩,⟨false,19677⟩⟩, ⟨⟨true,2147⟩,⟨true,2030⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3250215667489⟩,⟨false,3251039812612⟩⟩, [
        ⟨⟨false,3240716709385⟩,⟨false,3241533075147⟩⟩,
        ⟨⟨true,205739924663⟩,⟨true,205539660584⟩⟩,
        ⟨⟨false,18947182407⟩,⟨false,18978221673⟩⟩, ⟨⟨true,1739592901⟩,⟨true,1735128493⟩⟩,
        ⟨⟨false,171369293⟩,⟨false,171990876⟩⟩, ⟨⟨true,17229345⟩,⟨true,17144670⟩⟩,
        ⟨⟨false,1762448⟩,⟨false,1773876⟩⟩, ⟨⟨true,184890⟩,⟨true,183271⟩⟩,
        ⟨⟨false,19277⟩,⟨false,19599⟩⟩, ⟨⟨true,2149⟩,⟨true,1986⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3250215667489⟩,⟨false,3251039812612⟩⟩,
        ⟨⟨true,206611498983⟩,⟨true,206409751327⟩⟩,
        ⟨⟨false,19033126285⟩,⟨false,19064400721⟩⟩, ⟨⟨true,1748226607⟩,⟨true,1743727904⟩⟩,
        ⟨⟨false,172253418⟩,⟨false,172879780⟩⟩, ⟨⟨true,17321966⟩,⟨true,17236646⟩⟩,
        ⟨⟨false,1772144⟩,⟨false,1783662⟩⟩, ⟨⟨true,185933⟩,⟨true,184306⟩⟩,
        ⟨⟨false,19386⟩,⟨false,19710⟩⟩, ⟨⟨true,2163⟩,⟨true,1998⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3372877358401⟩,⟨false,3373758056815⟩⟩, [
        ⟨⟨false,3362939397817⟩,⟨false,3363812594311⟩⟩,
        ⟨⟨true,195598020236⟩,⟨true,195393063578⟩⟩,
        ⟨⟨false,19822711691⟩,⟨false,19854491801⟩⟩, ⟨⟨true,1661061306⟩,⟨true,1656518165⟩⟩,
        ⟨⟨false,178664158⟩,⟨false,179295630⟩⟩, ⟨⟨true,16530479⟩,⟨true,16444258⟩⟩,
        ⟨⟨false,1831198⟩,⟨false,1842884⟩⟩, ⟨⟨true,177987⟩,⟨true,176304⟩⟩,
        ⟨⟨false,19965⟩,⟨false,20337⟩⟩, ⟨⟨true,2099⟩,⟨true,1887⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3372877358401⟩,⟨false,3373758056815⟩⟩,
        ⟨⟨true,196430219722⟩,⟨true,196223782999⟩⟩,
        ⟨⟨false,19912314515⟩,⟨false,19944328959⟩⟩, ⟨⟨true,1669344262⟩,⟨true,1664766952⟩⟩,
        ⟨⟨false,179582801⟩,⟨false,180219070⟩⟩, ⟨⟨true,16619629⟩,⟨true,16532750⟩⟩,
        ⟨⟨false,1841249⟩,⟨false,1853026⟩⟩, ⟨⟨true,178993⟩,⟨true,177300⟩⟩,
        ⟨⟨false,20077⟩,⟨false,20450⟩⟩, ⟨⟨true,2111⟩,⟨true,1898⟩⟩,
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
        (hz : (⟨⟨false,1043677052928⟩,⟨false,1047972020224⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1043677052928⟩,⟨false,1047972020224⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z92B1
