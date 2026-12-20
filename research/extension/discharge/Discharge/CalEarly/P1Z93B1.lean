import Discharge.CalEarly.P1Z93D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z93B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z93D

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

private def midA : Iv := ⟨⟨false,7488547579786⟩,⟨false,7489363176053⟩⟩
private def halfA : Iv := ⟨⟨false,3668737223899⟩,⟨false,3668747250297⟩⟩
private def midB : Iv := ⟨⟨false,14960161249167⟩,⟨false,14961006485814⟩⟩
private def halfB : Iv := ⟨⟨false,3802876445478⟩,⟨false,3802896059470⟩⟩
private def midDiff : Iv := ⟨⟨true,7471643309764⟩,⟨true,7471613669378⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711578822886⟩,⟨true,3711561658193⟩⟩,
    ⟨⟨false,128649214414⟩,⟨false,128649238175⟩⟩, ⟨⟨false,449090066⟩,⟨false,449136161⟩⟩,
    ⟨⟨true,20099883⟩,⟨true,20099366⟩⟩, ⟨⟨true,496504⟩,⟨true,496455⟩⟩,
    ⟨⟨false,23502⟩,⟨false,23508⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711562248464⟩,⟨false,3711578236066⟩⟩,
    ⟨⟨false,129460104972⟩,⟨false,129460282783⟩⟩, ⟨⟨false,831340004⟩,⟨false,831379901⟩⟩,
    ⟨⟨true,15586806⟩,⟨true,15586379⟩⟩, ⟨⟨true,781745⟩,⟨true,781713⟩⟩,
    ⟨⟨false,14771⟩,⟨false,14777⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,957941205259⟩,⟨false,958025268726⟩⟩, [
        ⟨⟨false,954016449148⟩,⟨false,954103303169⟩⟩,
        ⟨⟨true,84974403921⟩,⟨true,84943344472⟩⟩, ⟨⟨false,7824999679⟩,⟨false,7832141926⟩⟩,
        ⟨⟨true,744156153⟩,⟨true,742909048⟩⟩, ⟨⟨false,72385815⟩,⟨false,72577394⟩⟩,
        ⟨⟨true,7236335⟩,⟨true,7208831⟩⟩, ⟨⟨false,731089⟩,⟨false,734903⟩⟩,
        ⟨⟨true,75796⟩,⟨true,75254⟩⟩, ⟨⟨false,7831⟩,⟨false,7930⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957941205259⟩,⟨false,958025268726⟩⟩,
        ⟨⟨true,85347247777⟩,⟨true,85315841981⟩⟩, ⟨⟨false,7861298847⟩,⟨false,7868507938⟩⟩,
        ⟨⟨true,747782205⟩,⟨true,746524494⟩⟩, ⟨⟨false,72752527⟩,⟨false,72945652⟩⟩,
        ⟨⟨true,7274308⟩,⟨true,7246590⟩⟩, ⟨⟨false,735022⟩,⟨false,738866⟩⟩,
        ⟨⟨true,76212⟩,⟨true,75668⟩⟩, ⟨⟨false,7874⟩,⟨false,7975⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1639758584386⟩,⟨false,1639872039896⟩⟩, [
        ⟨⟨false,1635400388437⟩,⟨false,1635515929841⟩⟩,
        ⟨⟨true,106463776993⟩,⟨true,106410733902⟩⟩, ⟨⟨false,8690670102⟩,⟨false,8700716648⟩⟩,
        ⟨⟨true,783146006⟩,⟨true,781663082⟩⟩, ⟨⟨false,74223374⟩,⟨false,74432711⟩⟩,
        ⟨⟨true,7328001⟩,⟨true,7299181⟩⟩, ⟨⟨false,735629⟩,⟨false,739570⟩⟩,
        ⟨⟨true,76060⟩,⟨true,75469⟩⟩, ⟨⟨false,7824⟩,⟨false,7971⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639758584386⟩,⟨false,1639872039896⟩⟩,
        ⟨⟨true,106856108262⟩,⟨true,106802638696⟩⟩, ⟨⟨false,8727889674⟩,⟨false,8738009843⟩⟩,
        ⟨⟨true,786817847⟩,⟨true,785323801⟩⟩, ⟨⟨false,74592373⟩,⟨false,74803289⟩⟩,
        ⟨⟨true,7366092⟩,⟨true,7337059⟩⟩, ⟨⟨false,739569⟩,⟨false,743540⟩⟩,
        ⟨⟨true,76477⟩,⟨true,75883⟩⟩, ⟨⟨false,7867⟩,⟨false,8016⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074339205739⟩,⟨false,2074484188547⟩⟩, [
        ⟨⟨false,2069767979407⟩,⟨false,2069914980957⟩⟩,
        ⟨⟨true,94986378738⟩,⟨true,94918146271⟩⟩, ⟨⟨false,9116103926⟩,⟨false,9127124924⟩⟩,
        ⟨⟨true,765093074⟩,⟨true,763526937⟩⟩, ⟨⟨false,75047454⟩,⟨false,75263224⟩⟩,
        ⟨⟨true,7288652⟩,⟨true,7259330⟩⟩, ⟨⟨false,737551⟩,⟨false,741561⟩⟩,
        ⟨⟨true,75982⟩,⟨true,75343⟩⟩, ⟨⟨false,7811⟩,⟨false,8006⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074339205739⟩,⟨false,2074484188547⟩⟩,
        ⟨⟨true,95369641727⟩,⟨true,95301014907⟩⟩, ⟨⟨false,9153736439⟩,⟨false,9164832959⟩⟩,
        ⟨⟨true,768745177⟩,⟨true,767167771⟩⟩, ⟨⟨false,75417424⟩,⟨false,75634784⟩⟩,
        ⟨⟨true,7326694⟩,⟨true,7297157⟩⟩, ⟨⟨false,741494⟩,⟨false,745534⟩⟩,
        ⟨⟨true,76399⟩,⟨true,75757⟩⟩, ⟨⟨false,7854⟩,⟨false,8051⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322393037661⟩,⟨false,2322578924446⟩⟩, [
        ⟨⟨false,2316896422798⟩,⟨false,2317084747846⟩⟩,
        ⟨⟨true,74037902676⟩,⟨true,73959933048⟩⟩, ⟨⟨false,10961902062⟩,⟨false,10974074608⟩⟩,
        ⟨⟨true,596512514⟩,⟨true,594800736⟩⟩, ⟨⟨false,90943777⟩,⟨false,91184921⟩⟩,
        ⟨⟨true,5747471⟩,⟨true,5714170⟩⟩, ⟨⟨false,890522⟩,⟨false,895137⟩⟩,
        ⟨⟨true,60510⟩,⟨true,59758⟩⟩, ⟨⟨false,9384⟩,⟨false,9632⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322393037661⟩,⟨false,2322578924446⟩⟩,
        ⟨⟨true,74336633173⟩,⟨true,74258294362⟩⟩, ⟨⟨false,11007510924⟩,⟨false,11019753691⟩⟩,
        ⟨⟨true,599391398⟩,⟨true,597667730⟩⟩, ⟨⟨false,91390495⟩,⟨false,91633410⟩⟩,
        ⟨⟨true,5777743⟩,⟨true,5744196⟩⟩, ⟨⟨false,895261⟩,⟨false,899912⟩⟩,
        ⟨⟨true,60844⟩,⟨true,60091⟩⟩, ⟨⟨false,9438⟩,⟨false,9685⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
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
    ⟨true, ⟨⟨false,2009270942390⟩,⟨false,2009760513773⟩⟩, [
        ⟨⟨false,2000563016042⟩,⟨false,2001046311200⟩⟩,
        ⟨⟨true,183650304468⟩,⟨true,183518246253⟩⟩,
        ⟨⟨false,17367548711⟩,⟨false,17392430058⟩⟩, ⟨⟨true,1692572711⟩,⟨true,1688591269⟩⟩,
        ⟨⟨false,167972707⟩,⟨false,168558080⟩⟩, ⟨⟨true,17112710⟩,⟨true,17030705⟩⟩,
        ⟨⟨false,1754190⟩,⟨false,1765359⟩⟩, ⟨⟨true,184558⟩,⟨true,183041⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19522⟩⟩, ⟨⟨true,2101⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2009270942390⟩,⟨false,2009760513773⟩⟩,
        ⟨⟨true,184498407961⟩,⟨true,184365000285⟩⟩,
        ⟨⟨false,17451790063⟩,⟨false,17476894839⟩⟩, ⟨⟨true,1701148223⟩,⟨true,1697133499⟩⟩,
        ⟨⟨false,168852675⟩,⟨false,169442743⟩⟩, ⟨⟨true,17205189⟩,⟨true,17122544⟩⟩,
        ⟨⟨false,1763873⟩,⟨false,1775133⟩⟩, ⟨⟨true,185600⟩,⟨true,184072⟩⟩,
        ⟨⟨false,19404⟩,⟨false,19635⟩⟩, ⟨⟨true,2115⟩,⟨true,2046⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2899931893096⟩,⟨false,2900645115325⟩⟩, [
        ⟨⟨false,2890580583780⟩,⟨false,2891285971374⟩⟩,
        ⟨⟨true,214179274681⟩,⟨true,213995975334⟩⟩,
        ⟨⟨false,18652438184⟩,⟨false,18682742406⟩⟩, ⟨⟨true,1752285986⟩,⟨true,1747872213⟩⟩,
        ⟨⟨false,170849235⟩,⟨false,171466943⟩⟩, ⟨⟨true,17259235⟩,⟨true,17174867⟩⟩,
        ⟨⟨false,1761565⟩,⟨false,1772935⟩⟩, ⟨⟨true,184978⟩,⟨true,183408⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19571⟩⟩, ⟨⟨true,2133⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2899931893096⟩,⟨false,2900645115325⟩⟩,
        ⟨⟨true,215057221543⟩,⟨true,214872419448⟩⟩,
        ⟨⟨false,18738120576⟩,⟨false,18768660712⟩⟩, ⟨⟨true,1760934686⟩,⟨true,1756486694⟩⟩,
        ⟨⟨false,171732905⟩,⟨false,172355381⟩⟩, ⟨⟨true,17351915⟩,⟨true,17266897⟩⟩,
        ⟨⟨false,1771259⟩,⟨false,1782719⟩⟩, ⟨⟨true,186020⟩,⟨true,184440⟩⟩,
        ⟨⟨false,19405⟩,⟨false,19684⟩⟩, ⟨⟨true,2147⟩,⟨true,2030⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3250615147225⟩,⟨false,3251439598018⟩⟩, [
        ⟨⟨false,3241114450966⟩,⟨false,3241931120226⟩⟩,
        ⟨⟨true,205777381438⟩,⟨true,205577057007⟩⟩,
        ⟨⟨false,18950647616⟩,⟨false,18981695956⟩⟩, ⟨⟨true,1739939986⟩,⟨true,1735474289⟩⟩,
        ⟨⟨false,171404248⟩,⟨false,172026016⟩⟩, ⟨⟨true,17232997⟩,⟨true,17148296⟩⟩,
        ⟨⟨false,1762831⟩,⟨false,1774263⟩⟩, ⟨⟨true,184932⟩,⟨true,183314⟩⟩,
        ⟨⟨false,19280⟩,⟨false,19604⟩⟩, ⟨⟨true,2149⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3250615147225⟩,⟨false,3251439598018⟩⟩,
        ⟨⟨true,206649129643⟩,⟨true,206447321210⟩⟩,
        ⟨⟨false,19036609040⟩,⟨false,19067892594⟩⟩, ⟨⟨true,1748575517⟩,⟨true,1744075519⟩⟩,
        ⟨⟨false,172288563⟩,⟨false,172915103⟩⟩, ⟨⟨true,17325642⟩,⟨true,17240294⟩⟩,
        ⟨⟨false,1772528⟩,⟨false,1784047⟩⟩, ⟨⟨true,185974⟩,⟨true,184346⟩⟩,
        ⟨⟨false,19390⟩,⟨false,19717⟩⟩, ⟨⟨true,2163⟩,⟨true,1998⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3373256460051⟩,⟨false,3374137466039⟩⟩, [
        ⟨⟨false,3363316837592⟩,⟨false,3364190339482⟩⟩,
        ⟨⟨true,195637201236⟩,⟨true,195432184804⟩⟩,
        ⟨⟨false,19826024698⟩,⟨false,19857813832⟩⟩, ⟨⟨true,1661422310⟩,⟨true,1656877884⟩⟩,
        ⟨⟨false,178697799⟩,⟨false,179329456⟩⟩, ⟨⟨true,16534255⟩,⟨true,16448009⟩⟩,
        ⟨⟨false,1831569⟩,⟨false,1843257⟩⟩, ⟨⟨true,178029⟩,⟨true,176348⟩⟩,
        ⟨⟨false,19967⟩,⟨false,20342⟩⟩, ⟨⟨true,2099⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3373256460051⟩,⟨false,3374137466039⟩⟩,
        ⟨⟨true,196469581585⟩,⟨true,196263084656⟩⟩,
        ⟨⟨false,19915644409⟩,⟨false,19947667923⟩⟩, ⟨⟨true,1669707157⟩,⟨true,1665128550⟩⟩,
        ⟨⟨false,179616624⟩,⟨false,180253073⟩⟩, ⟨⟨true,16623433⟩,⟨true,16536524⟩⟩,
        ⟨⟨false,1841621⟩,⟨false,1853399⟩⟩, ⟨⟨true,179035⟩,⟨true,177342⟩⟩,
        ⟨⟨false,20080⟩,⟨false,20457⟩⟩, ⟨⟨true,2111⟩,⟨true,1898⟩⟩,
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
        (hz : (⟨⟨false,1052266987520⟩,⟨false,1056561954816⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1052266987520⟩,⟨false,1056561954816⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z93B1
