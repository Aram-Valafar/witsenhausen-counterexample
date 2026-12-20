import Discharge.CalEarly.P1Z82D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z82B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z82D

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

private def midA : Iv := ⟨⟨false,7469789466441⟩,⟨false,7471420561548⟩⟩
private def halfA : Iv := ⟨⟨false,3668506921261⟩,⟨false,3668526924931⟩⟩
private def midB : Iv := ⟨⟨false,14940722015963⟩,⟨false,14942412296838⟩⟩
private def halfB : Iv := ⟨⟨false,3802425628258⟩,⟨false,3802464810363⟩⟩
private def midDiff : Iv := ⟨⟨true,7470991735293⟩,⟨true,7470932549520⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711227894819⟩,⟨true,3711193832778⟩⟩,
    ⟨⟨false,128648670884⟩,⟨false,128648717979⟩⟩, ⟨⟨false,448038429⟩,⟨false,448130574⟩⟩,
    ⟨⟨true,20111604⟩,⟨true,20110579⟩⟩, ⟨⟨true,495580⟩,⟨true,495486⟩⟩,
    ⟨⟨false,23526⟩,⟨false,23534⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711194905290⟩,⟨false,3711226836124⟩⟩,
    ⟨⟨false,129456022138⟩,⟨false,129456376693⟩⟩, ⟨⟨false,830427127⟩,⟨false,830506892⟩⟩,
    ⟨⟨true,15596068⟩,⟨true,15595224⟩⟩, ⟨⟨true,781179⟩,⟨true,781122⟩⟩,
    ⟨⟨false,14787⟩,⟨false,14793⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956255028145⟩,⟨false,956413019574⟩⟩, [
        ⟨⟨false,952336370443⟩,⟨false,952498152171⟩⟩,
        ⟨⟨true,84840504526⟩,⟨true,84787981845⟩⟩, ⟨⟨false,7810208880⟩,⟨false,7820599371⟩⟩,
        ⟨⟨true,743134260⟩,⟨true,741465123⟩⟩, ⟨⟨false,72241815⟩,⟨false,72485089⟩⟩,
        ⟨⟨true,7227879⟩,⟨true,7194212⟩⟩, ⟨⟨false,729581⟩,⟨false,734123⟩⟩,
        ⟨⟨true,75726⟩,⟨true,75096⟩⟩, ⟨⟨false,7814⟩,⟨false,7923⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,956255028145⟩,⟨false,956413019574⟩⟩,
        ⟨⟨true,85212715555⟩,⟨true,85159876291⟩⟩, ⟨⟨false,7846447326⟩,⟨false,7856907648⟩⟩,
        ⟨⟨true,746754955⟩,⟨true,745074360⟩⟩, ⟨⟨false,72607883⟩,⟨false,72852841⟩⟩,
        ⟨⟨true,7265806⟩,⟨true,7231902⟩⟩, ⟨⟨false,733511⟩,⟨false,738083⟩⟩,
        ⟨⟨true,76140⟩,⟨true,75514⟩⟩, ⟨⟨false,7858⟩,⟨false,7969⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1637650372644⟩,⟨false,1637855955749⟩⟩, [
        ⟨⟨false,1633298354957⟩,⟨false,1633507339118⟩⟩,
        ⟨⟨true,106323102620⟩,⟨true,106237393199⟩⟩, ⟨⟨false,8675058527⟩,⟨false,8689045069⟩⟩,
        ⟨⟨true,782125923⟩,⟨true,780179513⟩⟩, ⟨⟨false,74077390⟩,⟨false,74340881⟩⟩,
        ⟨⟨true,7319587⟩,⟨true,7284462⟩⟩, ⟨⟨false,734117⟩,⟨false,738795⟩⟩,
        ⟨⟨true,75991⟩,⟨true,75311⟩⟩, ⟨⟨false,7807⟩,⟨false,7964⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1637650372644⟩,⟨false,1637855955749⟩⟩,
        ⟨⟨true,106714788599⟩,⟨true,106628688452⟩⟩, ⟨⟨false,8712216985⟩,⟨false,8726280168⟩⟩,
        ⟨⟨true,785792403⟩,⟨true,783834003⟩⟩, ⟨⟨false,74445746⟩,⟨false,74710953⟩⟩,
        ⟨⟨true,7357634⟩,⟨true,7322269⟩⟩, ⟨⟨false,738052⟩,⟨false,742760⟩⟩,
        ⟨⟨true,76405⟩,⟨true,75729⟩⟩, ⟨⟨false,7851⟩,⟨false,8010⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072454168160⟩,⟨false,2072701277028⟩⟩, [
        ⟨⟨false,2067888933684⟩,⟨false,2068139545106⟩⟩,
        ⟨⟨true,94843663463⟩,⟨true,94735693613⟩⟩, ⟨⟨false,9100510650⟩,⟨false,9115843223⟩⟩,
        ⟨⟨true,764075549⟩,⟨true,762025381⟩⟩, ⟨⟨false,74901180⟩,⟨false,75172264⟩⟩,
        ⟨⟨true,7280263⟩,⟨true,7244567⟩⟩, ⟨⟨false,736038⟩,⟨false,740788⟩⟩,
        ⟨⟨true,75913⟩,⟨true,75185⟩⟩, ⟨⟨false,7794⟩,⟨false,7999⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2072454168160⟩,⟨false,2072701277028⟩⟩,
        ⟨⟨true,95226275827⟩,⟨true,95117950334⟩⟩, ⟨⟨false,9138082188⟩,⟨false,9153493319⟩⟩,
        ⟨⟨true,767722291⟩,⟨true,765659975⟩⟩, ⟨⟨false,75270511⟩,⟨false,75543319⟩⟩,
        ⟨⟨true,7318260⟩,⟨true,7282323⟩⟩, ⟨⟨false,739975⟩,⟨false,744757⟩⟩,
        ⟨⟨true,76327⟩,⟨true,75603⟩⟩, ⟨⟨false,7838⟩,⟨false,8045⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320913207446⟩,⟨false,2321219602665⟩⟩, [
        ⟨⟨false,2315420957877⟩,⟨false,2315731524598⟩⟩,
        ⟨⟨true,73863439401⟩,⟨true,73740259565⟩⟩, ⟨⟨false,10948907434⟩,⟨false,10966189276⟩⟩,
        ⟨⟨true,595275060⟩,⟨true,592979268⟩⟩, ⟨⟨false,90816626⟩,⟨false,91124932⟩⟩,
        ⟨⟨true,5737390⟩,⟨true,5696335⟩⟩, ⟨⟨false,889160⟩,⟨false,894676⟩⟩,
        ⟨⟨true,60426⟩,⟨true,59571⟩⟩, ⟨⟨false,9369⟩,⟨false,9628⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2320913207446⟩,⟨false,2321219602665⟩⟩,
        ⟨⟨true,74161380344⟩,⟨true,74037877397⟩⟩, ⟨⟨false,10994467542⟩,⟨false,11011823298⟩⟩,
        ⟨⟨true,598147486⟩,⟨true,595838729⟩⟩, ⟨⟨false,91262804⟩,⟨false,91573044⟩⟩,
        ⟨⟨true,5767603⟩,⟨true,5726280⟩⟩, ⟨⟨false,893896⟩,⟨false,899448⟩⟩,
        ⟨⟨true,60758⟩,⟨true,59904⟩⟩, ⟨⟨false,9423⟩,⟨false,9681⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2005157108274⟩,⟨false,2005826133685⟩⟩, [
        ⟨⟨false,1996468550016⟩,⟨false,1997133174591⟩⟩,
        ⟨⟨true,183274602758⟩,⟨true,183096404838⟩⟩,
        ⟨⟨false,17323559873⟩,⟨false,17355417455⟩⟩, ⟨⟨true,1688845291⟩,⟨true,1683945671⟩⟩,
        ⟨⟨false,167476143⟩,⟨false,168175691⟩⟩, ⟨⟨true,17072869⟩,⟨true,16977052⟩⟩,
        ⟨⟨false,1748335⟩,⟨false,1761153⟩⟩, ⟨⟨true,184111⟩,⟨true,182396⟩⟩,
        ⟨⟨false,19219⟩,⟨false,19476⟩⟩, ⟨⟨true,2095⟩,⟨true,2026⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2005157108274⟩,⟨false,2005826133685⟩⟩,
        ⟨⟨true,184120582841⟩,⟨true,183941083864⟩⟩,
        ⟨⟨false,17407576963⟩,⟨false,17439665735⟩⟩, ⟨⟨true,1697398360⟩,⟨true,1692463454⟩⟩,
        ⟨⟨false,168353423⟩,⟨false,169058000⟩⟩, ⟨⟨true,17165096⟩,⟨true,17068596⟩⟩,
        ⟨⟨false,1757989⟩,⟨false,1770901⟩⟩, ⟨⟨true,185148⟩,⟨true,183428⟩⟩,
        ⟨⟨false,19334⟩,⟨false,19585⟩⟩, ⟨⟨true,2108⟩,⟨true,2041⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2895143952975⟩,⟨false,2896065323097⟩⟩, [
        ⟨⟨false,2885812726618⟩,⟨false,2886728556435⟩⟩,
        ⟨⟨true,213774774736⟩,⟨true,213531210060⟩⟩,
        ⟨⟨false,18606133059⟩,⟨false,18644351564⟩⟩, ⟨⟨true,1748489409⟩,⟨true,1743099064⟩⟩,
        ⟨⟨false,170345531⟩,⟨false,171080976⟩⟩, ⟨⟨true,17219205⟩,⟨true,17120813⟩⟩,
        ⟨⟨false,1755688⟩,⟨false,1768717⟩⟩, ⟨⟨true,184531⟩,⟨true,182761⟩⟩,
        ⟨⟨false,19220⟩,⟨false,19525⟩⟩, ⟨⟨true,2127⟩,⟨true,2010⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2895143952975⟩,⟨false,2896065323097⟩⟩,
        ⟨⟨true,214650544823⟩,⟨true,214405534087⟩⟩,
        ⟨⟨false,18691588479⟩,⟨false,18730050709⟩⟩, ⟨⟨true,1757115534⟩,⟨true,1751688940⟩⟩,
        ⟨⟨false,171226509⟩,⟨false,171967051⟩⟩, ⟨⟨true,17311630⟩,⟨true,17212548⟩⟩,
        ⟨⟨false,1765350⟩,⟨false,1778477⟩⟩, ⟨⟨true,185568⟩,⟨true,183794⟩⟩,
        ⟨⟨false,19335⟩,⟨false,19634⟩⟩, ⟨⟨true,2140⟩,⟨true,2025⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3246016001724⟩,⟨false,3247056939241⟩⟩, [
        ⟨⟨false,3236535132874⟩,⟨false,3237570699716⟩⟩,
        ⟨⟨true,205366280936⟩,⟨true,205100279066⟩⟩,
        ⟨⟨false,18904607558⟩,⟨false,18943828781⟩⟩, ⟨⟨true,1736131809⟩,⟨true,1730675779⟩⟩,
        ⟨⟨false,170901079⟩,⟨false,171641342⟩⟩, ⟨⟨true,17192941⟩,⟨true,17094172⟩⟩,
        ⟨⟨false,1756956⟩,⟨false,1770050⟩⟩, ⟨⟨true,184485⟩,⟨true,182667⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19558⟩⟩, ⟨⟨true,2143⟩,⟨true,1978⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3246016001724⟩,⟨false,3247056939241⟩⟩,
        ⟨⟨true,206235842151⟩,⟨true,205968414915⟩⟩,
        ⟨⟨false,18990342458⟩,⟨false,19029806727⟩⟩, ⟨⟨true,1744744742⟩,⟨true,1739252382⟩⟩,
        ⟨⟨false,171782704⟩,⟨false,172528068⟩⟩, ⟨⟨true,17285333⟩,⟨true,17185875⟩⟩,
        ⟨⟨false,1766619⟩,⟨false,1779812⟩⟩, ⟨⟨true,185522⟩,⟨true,183700⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19667⟩⟩, ⟨⟨true,2156⟩,⟨true,1993⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3368881622779⟩,⟨false,3369989302078⟩⟩, [
        ⟨⟨false,3358960840298⟩,⟨false,3360063536092⟩⟩,
        ⟨⟨true,195207148793⟩,⟨true,194933763238⟩⟩,
        ⟨⟨false,19781656250⟩,⟨false,19821996833⟩⟩, ⟨⟨true,1657461400⟩,⟨true,1651880525⟩⟩,
        ⟨⟨false,178209023⟩,⟨false,178964523⟩⟩, ⟨⟨true,16492811⟩,⟨true,16391882⟩⟩,
        ⟨⟨false,1825833⟩,⟨false,1839250⟩⟩, ⟨⟨true,177571⟩,⟨true,175677⟩⟩,
        ⟨⟨false,19895⟩,⟨false,20296⟩⟩, ⟨⟨true,2093⟩,⟨true,1879⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3368881622779⟩,⟨false,3369989302078⟩⟩,
        ⟨⟨true,196037252659⟩,⟨true,195762448024⟩⟩,
        ⟨⟨false,19871057821⟩,⟨false,19911640960⟩⟩, ⟨⟨true,1665722838⟩,⟨true,1660105669⟩⟩,
        ⟨⟨false,179125241⟩,⟨false,179885876⟩⟩, ⟨⟨true,16581723⟩,⟨true,16480092⟩⟩,
        ⟨⟨false,1835852⟩,⟨false,1849370⟩⟩, ⟨⟨true,178570⟩,⟨true,176673⟩⟩,
        ⟨⟨false,20013⟩,⟨false,20409⟩⟩, ⟨⟨true,2104⟩,⟨true,1893⟩⟩,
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
        (hz : (⟨⟨false,953482739712⟩,⟨false,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,953482739712⟩,⟨false,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z82B1
