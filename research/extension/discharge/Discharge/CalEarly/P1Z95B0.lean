import Discharge.CalEarly.P1Z95D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z95B0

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

private def midA : Iv := ⟨⟨false,7490994374584⟩,⟨false,7491809977346⟩⟩
private def halfA : Iv := ⟨⟨false,3668767305876⟩,⟨false,3668777335549⟩⟩
private def midB : Iv := ⟨⟨false,14962696967452⟩,⟨false,14963542216928⟩⟩
private def halfB : Iv := ⟨⟨false,3802935286988⟩,⟨false,3802954904039⟩⟩
private def midDiff : Iv := ⟨⟨true,7471732239585⟩,⟨true,7471702592865⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711626789950⟩,⟨true,3711609604211⟩⟩,
    ⟨⟨false,128649285672⟩,⟨false,128649309463⟩⟩, ⟨⟨false,449227185⟩,⟨false,449273282⟩⟩,
    ⟨⟨true,20098353⟩,⟨true,20097837⟩⟩, ⟨⟨true,496630⟩,⟨true,496581⟩⟩,
    ⟨⟨false,23498⟩,⟨false,23505⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711610205136⟩,⟨false,3711626192473⟩⟩,
    ⟨⟨false,129460638431⟩,⟨false,129460816313⟩⟩, ⟨⟨false,831459048⟩,⟨false,831498945⟩⟩,
    ⟨⟨true,15585600⟩,⟨true,15585172⟩⟩, ⟨⟨true,781822⟩,⟨true,781790⟩⟩,
    ⟨⟨false,14769⟩,⟨false,14775⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,958161349971⟩,⟨false,958245413353⟩⟩, [
        ⟨⟨false,954236866760⟩,⟨false,954323719940⟩⟩,
        ⟨⟨true,84980880516⟩,⟨true,84949788508⟩⟩, ⟨⟨false,7824458154⟩,⟨false,7831605658⟩⟩,
        ⟨⟨true,744003232⟩,⟨true,742755526⟩⟩, ⟨⟨false,72361290⟩,⟨false,72552929⟩⟩,
        ⟨⟨true,7232967⟩,⟨true,7205462⟩⟩, ⟨⟨false,730652⟩,⟨false,734468⟩⟩,
        ⟨⟨true,75743⟩,⟨true,75199⟩⟩, ⟨⟨false,7825⟩,⟨false,7925⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958161349971⟩,⟨false,958245413353⟩⟩,
        ⟨⟨true,85353647345⟩,⟨true,85322208977⟩⟩, ⟨⟨false,7860745018⟩,⟨false,7867959367⟩⟩,
        ⟨⟨true,747627593⟩,⟨true,746369278⟩⟩, ⟨⟨false,72727783⟩,⟨false,72920965⟩⟩,
        ⟨⟨true,7270913⟩,⟨true,7243192⟩⟩, ⟨⟨false,734586⟩,⟨false,738429⟩⟩,
        ⟨⟨true,76160⟩,⟨true,75614⟩⟩, ⟨⟨false,7868⟩,⟨false,7969⟩⟩, ⟨⟨true,860⟩,⟨true,810⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1640033803603⟩,⟨false,1640147288986⟩⟩, [
        ⟨⟨false,1635676140200⟩,⟨false,1635791710947⟩⟩,
        ⟨⟨true,106462677070⟩,⟨true,106409582111⟩⟩, ⟨⟨false,8689609144⟩,⟨false,8699661707⟩⟩,
        ⟨⟨true,782960317⟩,⟨true,781476830⟩⟩, ⟨⟨false,74196851⟩,⟨false,74406232⟩⟩,
        ⟨⟨true,7324508⟩,⟨true,7295693⟩⟩, ⟨⟨false,735185⟩,⟨false,739127⟩⟩,
        ⟨⟨true,76007⟩,⟨true,75414⟩⟩, ⟨⟨false,7818⟩,⟨false,7966⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640033803603⟩,⟨false,1640147288986⟩⟩,
        ⟨⟨true,106854914907⟩,⟨true,106801393492⟩⟩, ⟨⟨false,8726815408⟩,⟨false,8736941594⟩⟩,
        ⟨⟨true,786630411⟩,⟨true,785135795⟩⟩, ⟨⟨false,74565620⟩,⟨false,74776588⟩⟩,
        ⟨⟨true,7362574⟩,⟨true,7333539⟩⟩, ⟨⟨false,739127⟩,⟨false,743095⟩⟩,
        ⟨⟨true,76424⟩,⟨true,75829⟩⟩, ⟨⟨false,7861⟩,⟨false,8010⟩⟩, ⟨⟨true,892⟩,⟨true,794⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2074584000233⟩,⟨false,2074729032814⟩⟩, [
        ⟨⟨false,2070013163885⟩,⟨false,2070160215180⟩⟩,
        ⟨⟨true,94980137160⟩,⟨true,94911843620⟩⟩, ⟨⟨false,9115327210⟩,⟨false,9126354510⟩⟩,
        ⟨⟨true,764891102⟩,⟨true,763324351⟩⟩, ⟨⟨false,75021871⟩,⟨false,75237693⟩⟩,
        ⟨⟨true,7285106⟩,⟨true,7255787⟩⟩, ⟨⟨false,737110⟩,⟨false,741122⟩⟩,
        ⟨⟨true,75929⟩,⟨true,75288⟩⟩, ⟨⟨false,7805⟩,⟨false,8001⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074584000233⟩,⟨false,2074729032814⟩⟩,
        ⟨⟨true,95363298548⟩,⟨true,95294610686⟩⟩, ⟨⟨false,9152946894⟩,⟨false,9164049706⟩⟩,
        ⟨⟨true,768541433⟩,⟨true,766963400⟩⟩, ⟨⟨false,75391615⟩,⟨false,75609032⟩⟩,
        ⟨⟨true,7323122⟩,⟨true,7293581⟩⟩, ⟨⟨false,741053⟩,⟨false,745093⟩⟩,
        ⟨⟨true,76346⟩,⟨true,75703⟩⟩, ⟨⟨false,7848⟩,⟨false,8045⟩⟩, ⟨⟨true,908⟩,⟨true,762⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2322582621796⟩,⟨false,2322768565349⟩⟩, [
        ⟨⟨false,2317086312409⟩,⟨false,2317274694674⟩⟩,
        ⟨⟨true,74032927949⟩,⟨true,73954894343⟩⟩, ⟨⟨false,10961291946⟩,⟨false,10973471776⟩⟩,
        ⟨⟨true,596271587⟩,⟨true,594559101⟩⟩, ⟨⟨false,90923988⟩,⟨false,91165197⟩⟩,
        ⟨⟨true,5743165⟩,⟨true,5709866⟩⟩, ⟨⟨false,890175⟩,⟨false,894793⟩⟩,
        ⟨⟨true,60445⟩,⟨true,59692⟩⟩, ⟨⟨false,9380⟩,⟨false,9628⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322582621796⟩,⟨false,2322768565349⟩⟩,
        ⟨⟨true,74331537250⟩,⟨true,74253134490⟩⟩, ⟨⟨false,11006890891⟩,⟨false,11019140931⟩⟩,
        ⟨⟨true,599148320⟩,⟨true,597423927⟩⟩, ⟨⟨false,91370528⟩,⟨false,91613511⟩⟩,
        ⟨⟨true,5773404⟩,⟨true,5739854⟩⟩, ⟨⟨false,894918⟩,⟨false,899566⟩⟩,
        ⟨⟨true,60779⟩,⟨true,60023⟩⟩, ⟨⟨false,9434⟩,⟨false,9680⟩⟩, ⟨⟨true,766⟩,⟨true,571⟩⟩,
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
    ⟨true, ⟨⟨false,2009808085341⟩,⟨false,2010297969076⟩⟩, [
        ⟨⟨false,2001094957086⟩,⟨false,2001578559929⟩⟩,
        ⟨⟨true,183730516403⟩,⟨true,183598386050⟩⟩,
        ⟨⟨false,17377912208⟩,⟨false,17402808333⟩⟩, ⟨⟨true,1693838922⟩,⟨true,1689854742⟩⟩,
        ⟨⟨false,168122772⟩,⟨false,168708616⟩⟩, ⟨⟨true,17130394⟩,⟨true,17048317⟩⟩,
        ⟨⟨false,1756243⟩,⟨false,1767425⟩⟩, ⟨⟨true,184798⟩,⟨true,183279⟩⟩,
        ⟨⟨false,19318⟩,⟨false,19550⟩⟩, ⟨⟨true,2104⟩,⟨true,2039⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩], [
        ⟨⟨false,2009808085341⟩,⟨false,2010297969076⟩⟩,
        ⟨⟨true,184579255020⟩,⟨true,184445774216⟩⟩,
        ⟨⟨false,17462228878⟩,⟨false,17487348614⟩⟩, ⟨⟨true,1702423305⟩,⟨true,1698405807⟩⟩,
        ⟨⟨false,169003769⟩,⟨false,169594316⟩⟩, ⟨⟨true,17222993⟩,⟨true,17140274⟩⟩,
        ⟨⟨false,1765945⟩,⟨false,1777212⟩⟩, ⟨⟨true,185844⟩,⟨true,184313⟩⟩,
        ⟨⟨false,19432⟩,⟨false,19662⟩⟩, ⟨⟨true,2117⟩,⟨true,2051⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2900557013319⟩,⟨false,2901270661579⟩⟩, [
        ⟨⟨false,2891199964926⟩,⟨false,2891905773163⟩⟩,
        ⟨⟨true,214276345699⟩,⟨true,214092956535⟩⟩,
        ⟨⟨false,18663874372⟩,⟨false,18694196089⟩⟩, ⟨⟨true,1753617909⟩,⟨true,1749201064⟩⟩,
        ⟨⟨false,171003229⟩,⟨false,171621440⟩⟩, ⟨⟨true,17277159⟩,⟨true,17192712⟩⟩,
        ⟨⟨false,1763632⟩,⟨false,1775017⟩⟩, ⟨⟨true,185219⟩,⟨true,183647⟩⟩,
        ⟨⟨false,19319⟩,⟨false,19599⟩⟩, ⟨⟨true,2136⟩,⟨true,2023⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩], [
        ⟨⟨false,2900557013319⟩,⟨false,2901270661579⟩⟩,
        ⟨⟨true,215154960547⟩,⟨true,214970067526⟩⟩,
        ⟨⟨false,18749634046⟩,⟨false,18780191877⟩⟩, ⟨⟨true,1762275603⟩,⟨true,1757824496⟩⟩,
        ⟨⟨false,171887937⟩,⟨false,172510922⟩⟩, ⟨⟨true,17369956⟩,⟨true,17284866⟩⟩,
        ⟨⟨false,1773344⟩,⟨false,1784814⟩⟩, ⟨⟨true,186265⟩,⟨true,184681⟩⟩,
        ⟨⟨false,19433⟩,⟨false,19711⟩⟩, ⟨⟨true,2149⟩,⟨true,2035⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3251214527974⟩,⟨false,3252039437770⟩⟩, [
        ⟨⟨false,3241708233130⟩,⟨false,3242525355798⟩⟩,
        ⟨⟨true,205880447505⟩,⟨true,205680031531⟩⟩,
        ⟨⟨false,18961803265⟩,⟨false,18992869040⟩⟩, ⟨⟨true,1741286496⟩,⟨true,1736817759⟩⟩,
        ⟨⟨false,171557453⟩,⟨false,172179717⟩⟩, ⟨⟨true,17250965⟩,⟨true,17166187⟩⟩,
        ⟨⟨false,1764897⟩,⟨false,1776341⟩⟩, ⟨⟨true,185173⟩,⟨true,183553⟩⟩,
        ⟨⟨false,19304⟩,⟨false,19632⟩⟩, ⟨⟨true,2152⟩,⟨true,1991⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩], [
        ⟨⟨false,3251214527974⟩,⟨false,3252039437770⟩⟩,
        ⟨⟨true,206752871008⟩,⟨true,206550969918⟩⟩,
        ⟨⟨false,19047841575⟩,⟨false,19079142769⟩⟩, ⟨⟨true,1749931043⟩,⟨true,1745427962⟩⟩,
        ⟨⟨false,172442804⟩,⟨false,173069849⟩⟩, ⟨⟨true,17343729⟩,⟨true,17258306⟩⟩,
        ⟨⟨false,1774610⟩,⟨false,1786141⟩⟩, ⟨⟨true,186219⟩,⟨true,184587⟩⟩,
        ⟨⟨false,19418⟩,⟨false,19744⟩⟩, ⟨⟨true,2165⟩,⟨true,2003⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3373825278826⟩,⟨false,3374706746683⟩⟩, [
        ⟨⟨false,3363880319656⟩,⟨false,3364754277720⟩⟩,
        ⟨⟨true,195744617258⟩,⟨true,195539510163⟩⟩,
        ⟨⟨false,19836658477⟩,⟨false,19868464779⟩⟩, ⟨⟨true,1662827755⟩,⟨true,1658280326⟩⟩,
        ⟨⟨false,178844481⟩,⟨false,179476627⟩⟩, ⟨⟨true,16552946⟩,⟨true,16466621⟩⟩,
        ⟨⟨false,1833554⟩,⟨false,1845255⟩⟩, ⟨⟨true,178279⟩,⟨true,176594⟩⟩,
        ⟨⟨false,19990⟩,⟨false,20367⟩⟩, ⟨⟨true,2102⟩,⟨true,1893⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩], [
        ⟨⟨false,3373825278826⟩,⟨false,3374706746683⟩⟩,
        ⟨⟨true,196577702470⟩,⟨true,196371113766⟩⟩,
        ⟨⟨false,19926351804⟩,⟨false,19958392689⟩⟩, ⟨⟨true,1671121979⟩,⟨true,1666540326⟩⟩,
        ⟨⟨false,179764304⟩,⟨false,180401250⟩⟩, ⟨⟨true,16642245⟩,⟨true,16555262⟩⟩,
        ⟨⟨false,1843623⟩,⟨false,1855412⟩⟩, ⟨⟨true,179289⟩,⟨true,177590⟩⟩,
        ⟨⟨false,20108⟩,⟨false,20482⟩⟩, ⟨⟨true,2114⟩,⟨true,1903⟩⟩,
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
        (hz : (⟨⟨false,1065151889408⟩,⟨false,1069446856704⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1065151889408⟩,⟨false,1069446856704⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z95B0
