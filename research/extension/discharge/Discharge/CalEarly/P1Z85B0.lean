import Discharge.CalEarly.P1Z85D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z85B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z85D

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

private def midA : Iv := ⟨⟨false,7474682777029⟩,⟨false,7475498336491⟩⟩
private def halfA : Iv := ⟨⟨false,3668566944664⟩,⟨false,3668576952505⟩⟩
private def midB : Iv := ⟨⟨false,14945792903352⟩,⟨false,14946638067307⟩⟩
private def halfB : Iv := ⟨⟨false,3802543181656⟩,⟨false,3802562778316⟩⟩
private def midDiff : Iv := ⟨⟨true,7471139730818⟩,⟨true,7471110126321⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711307198519⟩,⟨true,3711290130063⟩⟩,
    ⟨⟨false,128648812201⟩,⟨false,128648835804⟩⟩, ⟨⟨false,448312936⟩,⟨false,448359016⟩⟩,
    ⟨⟨true,20108548⟩,⟨true,20108032⟩⟩, ⟨⟨true,495789⟩,⟨true,495741⟩⟩,
    ⟨⟨false,23521⟩,⟨false,23527⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711290682977⟩,⟨false,3711306649059⟩⟩,
    ⟨⟨false,129457086030⟩,⟨false,129457263440⟩⟩, ⟨⟨false,830665359⟩,⟨false,830705247⟩⟩,
    ⟨⟨true,15593644⟩,⟨true,15593219⟩⟩, ⟨⟨true,781308⟩,⟨true,781276⟩⟩,
    ⟨⟨false,14783⟩,⟨false,14789⟩⟩, ⟨⟨false,826⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,956694826797⟩,⟨false,956778890270⟩⟩, [
        ⟨⟨false,952776752172⟩,⟨false,952863610630⟩⟩,
        ⟨⟨true,84846111442⟩,⟨true,84815221955⟩⟩, ⟨⟨false,7811685564⟩,⟨false,7818795693⟩⟩,
        ⟨⟨true,742754210⟩,⟨true,741512075⟩⟩, ⟨⟨false,72237614⟩,⟨false,72428482⟩⟩,
        ⟨⟨true,7220339⟩,⟨true,7192938⟩⟩, ⟨⟨false,729366⟩,⟨false,733170⟩⟩,
        ⟨⟨true,75607⟩,⟨true,75067⟩⟩, ⟨⟨false,7812⟩,⟨false,7911⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,956694826797⟩,⟨false,956778890270⟩⟩,
        ⟨⟨true,85218253255⟩,⟨true,85187018051⟩⟩, ⟨⟨false,7847910328⟩,⟨false,7855087119⟩⟩,
        ⟨⟨true,746372256⟩,⟨true,745119538⟩⟩, ⟨⟨false,72603464⟩,⟨false,72795868⟩⟩,
        ⟨⟨true,7258224⟩,⟨true,7230600⟩⟩, ⟨⟨false,733291⟩,⟨false,737122⟩⟩,
        ⟨⟨true,76021⟩,⟨true,75480⟩⟩, ⟨⟨false,7853⟩,⟨false,7956⟩⟩, ⟨⟨true,859⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1638200256808⟩,⟨false,1638313542802⟩⟩, [
        ⟨⟨false,1633849351631⟩,⟨false,1633964727075⟩⟩,
        ⟨⟨true,106312476526⟩,⟨true,106259701054⟩⟩, ⟨⟨false,8676142999⟩,⟨false,8686149767⟩⟩,
        ⟨⟨true,781677501⟩,⟨true,780200159⟩⟩, ⟨⟨false,74071524⟩,⟨false,74280096⟩⟩,
        ⟨⟨true,7311795⟩,⟨true,7283083⟩⟩, ⟨⟨false,733894⟩,⟨false,737825⟩⟩,
        ⟨⟨true,75870⟩,⟨true,75282⟩⟩, ⟨⟨false,7805⟩,⟨false,7952⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638200256808⟩,⟨false,1638313542802⟩⟩,
        ⟨⟨true,106704072551⟩,⟨true,106650871333⟩⟩, ⟨⟨false,8713286333⟩,⟨false,8723366532⟩⟩,
        ⟨⟨true,785341237⟩,⟨true,783852793⟩⟩, ⟨⟨false,74439653⟩,⟨false,74649799⟩⟩,
        ⟨⟨true,7349800⟩,⟨true,7320865⟩⟩, ⟨⟨false,737826⟩,⟨false,741783⟩⟩,
        ⟨⟨true,76284⟩,⟨true,75695⟩⟩, ⟨⟨false,7846⟩,⟨false,7997⟩⟩, ⟨⟨true,891⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072953321921⟩,⟨false,2073098022567⟩⟩, [
        ⟨⟨false,2068389079920⟩,⟨false,2068535801750⟩⟩,
        ⟨⟨true,94822159354⟩,⟨true,94754238440⟩⟩, ⟨⟨false,9102190978⟩,⟨false,9113171047⟩⟩,
        ⟨⟨true,763593180⟩,⟨true,762032626⟩⟩, ⟨⟨false,74897269⟩,⟨false,75112278⟩⟩,
        ⟨⟨true,7272357⟩,⟨true,7243139⟩⟩, ⟨⟨false,735819⟩,⟨false,739822⟩⟩,
        ⟨⟨true,75792⟩,⟨true,75156⟩⟩, ⟨⟨false,7792⟩,⟨false,7987⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2072953321921⟩,⟨false,2073098022567⟩⟩,
        ⟨⟨true,95204671381⟩,⟨true,95136356868⟩⟩, ⟨⟨false,9139748090⟩,⟨false,9150803488⟩⟩,
        ⟨⟨true,767237137⟩,⟨true,765665325⟩⟩, ⟨⟨false,75266372⟩,⟨false,75482969⟩⟩,
        ⟨⟨true,7310312⟩,⟨true,7280873⟩⟩, ⟨⟨false,739756⟩,⟨false,743782⟩⟩,
        ⟨⟨true,76206⟩,⟨true,75569⟩⟩, ⟨⟨false,7833⟩,⟨false,8032⟩⟩, ⟨⟨true,907⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2321320217914⟩,⟨false,2321505782940⟩⟩, [
        ⟨⟨false,2315829033948⟩,⟨false,2316017038087⟩⟩,
        ⟨⟨true,73842714457⟩,⟨true,73765067925⟩⟩, ⟨⟨false,10951090858⟩,⟨false,10963219683⟩⟩,
        ⟨⟨true,594697972⟩,⟨true,592992003⟩⟩, ⟨⟨false,90826001⟩,⟨false,91066374⟩⟩,
        ⟨⟨true,5727785⟩,⟨true,5694588⟩⟩, ⟨⟨false,889150⟩,⟨false,893758⟩⟩,
        ⟨⟨true,60282⟩,⟨true,59535⟩⟩, ⟨⟨false,9372⟩,⟨false,9617⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321320217914⟩,⟨false,2321505782940⟩⟩,
        ⟨⟨true,74140536304⟩,⟨true,74062521340⟩⟩, ⟨⟨false,10996640573⟩,⟨false,11008839409⟩⟩,
        ⟨⟨true,597567012⟩,⟨true,595849161⟩⟩, ⟨⟨false,91272029⟩,⟨false,91514174⟩⟩,
        ⟨⟨true,5757952⟩,⟨true,5724504⟩⟩, ⟨⟨false,893887⟩,⟨false,898525⟩⟩,
        ⟨⟨true,60612⟩,⟨true,59861⟩⟩, ⟨⟨false,9421⟩,⟨false,9669⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2006230466535⟩,⟨false,2006718272276⟩⟩, [
        ⟨⟨false,1997534212634⟩,⟨false,1998015757531⟩⟩,
        ⟨⟨true,183388330384⟩,⟨true,183256677471⟩⟩,
        ⟨⟨false,17344270965⟩,⟨false,17369086221⟩⟩, ⟨⟨true,1690441770⟩,⟨true,1686469760⟩⟩,
        ⟨⟨false,167775880⟩,⟨false,168359997⟩⟩, ⟨⟨true,17094063⟩,⟨true,17012219⟩⟩,
        ⟨⟨false,1752438⟩,⟨false,1763591⟩⟩, ⟨⟨true,184391⟩,⟨true,182874⟩⟩,
        ⟨⟨false,19278⟩,⟨false,19506⟩⟩, ⟨⟨true,2100⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2006230466535⟩,⟨false,2006718272276⟩⟩,
        ⟨⟨true,184235366966⟩,⟨true,184102367537⟩⟩,
        ⟨⟨false,17428413593⟩,⟨false,17453451834⟩⟩, ⟨⟨true,1699007954⟩,⟨true,1695002712⟩⟩,
        ⟨⟨false,168654974⟩,⟨false,169243778⟩⟩, ⟨⟨true,17186456⟩,⟨true,17103976⟩⟩,
        ⟨⟨false,1762116⟩,⟨false,1773355⟩⟩, ⟨⟨true,185432⟩,⟨true,183902⟩⟩,
        ⟨⟨false,19388⟩,⟨false,19619⟩⟩, ⟨⟨true,2114⟩,⟨true,2044⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2896393172924⟩,⟨false,2897103986190⟩⟩, [
        ⟨⟨false,2887053624016⟩,⟨false,2887756619436⟩⟩,
        ⟨⟨true,213907924367⟩,⟨true,213725127976⟩⟩,
        ⟨⟨false,18628986320⟩,⟨false,18659217657⟩⟩, ⟨⟨true,1750157682⟩,⟨true,1745753735⟩⟩,
        ⟨⟨false,170653122⟩,⟨false,171269555⟩⟩, ⟨⟨true,17240655⟩,⟨true,17156448⟩⟩,
        ⟨⟨false,1759819⟩,⟨false,1771172⟩⟩, ⟨⟨true,184811⟩,⟨true,183242⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19555⟩⟩, ⟨⟨true,2132⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2896393172924⟩,⟨false,2897103986190⟩⟩,
        ⟨⟨true,214784805691⟩,⟨true,214600509607⟩⟩,
        ⟨⟨false,18714570339⟩,⟨false,18745037144⟩⟩, ⟨⟨true,1758797093⟩,⟨true,1754358969⟩⟩,
        ⟨⟨false,171535925⟩,⟨false,172157112⟩⟩, ⟨⟨true,17333248⟩,⟨true,17248394⟩⟩,
        ⟨⟨false,1769507⟩,⟨false,1780949⟩⟩, ⟨⟨true,185853⟩,⟨true,184270⟩⟩,
        ⟨⟨false,19389⟩,⟨false,19668⟩⟩, ⟨⟨true,2146⟩,⟨true,2028⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3247222308676⟩,⟨false,3248044163733⟩⟩, [
        ⟨⟨false,3237733392432⟩,⟨false,3238547482153⟩⟩,
        ⟨⟨true,205506006907⟩,⟨true,205306194170⟩⟩,
        ⟨⟨false,18927157326⟩,⟨false,18958132545⟩⟩, ⟨⟨true,1737815645⟩,⟨true,1733359770⟩⟩,
        ⟨⟨false,171207835⟩,⟨false,171828328⟩⟩, ⟨⟨true,17214437⟩,⟨true,17129895⟩⟩,
        ⟨⟨false,1761085⟩,⟨false,1772497⟩⟩, ⟨⟨true,184765⟩,⟨true,183148⟩⟩,
        ⟨⟨false,19264⟩,⟨false,19588⟩⟩, ⟨⟨true,2148⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3247222308676⟩,⟨false,3248044163733⟩⟩,
        ⟨⟨true,206376691554⟩,⟨true,206175397881⟩⟩,
        ⟨⟨false,19013020223⟩,⟨false,19044230218⟩⟩, ⟨⟨true,1746441895⟩,⟨true,1741951768⟩⟩,
        ⟨⟨false,172091284⟩,⟨false,172716536⟩⟩, ⟨⟨true,17306997⟩,⟨true,17221811⟩⟩,
        ⟨⟨false,1770773⟩,⟨false,1782276⟩⟩, ⟨⟨true,185807⟩,⟨true,184176⟩⟩,
        ⟨⟨false,19374⟩,⟨false,19701⟩⟩, ⟨⟨true,2162⟩,⟨true,1996⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3370036922875⟩,⟨false,3370915316888⟩⟩, [
        ⟨⟨false,3360108579174⟩,⟨false,3360979485322⟩⟩,
        ⟨⟨true,195352927668⟩,⟨true,195148418058⟩⟩,
        ⟨⟨false,19803535138⟩,⟨false,19835251348⟩⟩, ⟨⟨true,1659217674⟩,⟨true,1654683075⟩⟩,
        ⟨⟨false,178507995⟩,⟨false,179138375⟩⟩, ⟨⟨true,16515144⟩,⟨true,16429056⟩⟩,
        ⟨⟨false,1829868⟩,⟨false,1841538⟩⟩, ⟨⟨true,177860⟩,⟨true,176179⟩⟩,
        ⟨⟨false,19953⟩,⟨false,20326⟩⟩, ⟨⟨true,2098⟩,⟨true,1886⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3370036922875⟩,⟨false,3370915316888⟩⟩,
        ⟨⟨true,196184204241⟩,⟨true,195978217205⟩⟩,
        ⟨⟨false,19893059635⟩,⟨false,19925009781⟩⟩, ⟨⟨true,1667492960⟩,⟨true,1662924231⟩⟩,
        ⟨⟨false,179425979⟩,⟨false,180061142⟩⟩, ⟨⟨true,16604234⟩,⟨true,16517487⟩⟩,
        ⟨⟨false,1839911⟩,⟨false,1851674⟩⟩, ⟨⟨true,178865⟩,⟨true,177167⟩⟩,
        ⟨⟨false,20066⟩,⟨false,20441⟩⟩, ⟨⟨true,2110⟩,⟨true,1896⟩⟩,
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
        (hz : (⟨⟨false,979252543488⟩,⟨false,983547510784⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,979252543488⟩,⟨false,983547510784⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z85B0
