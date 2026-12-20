import Discharge.CalEarly.P1Z81D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z81B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z81D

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

private def midA : Iv := ⟨⟨false,7466527302693⟩,⟨false,7468158380483⟩⟩
private def halfA : Iv := ⟨⟨false,3668466927504⟩,⟨false,3668486922443⟩⟩
private def midB : Iv := ⟨⟨false,14937341510026⟩,⟨false,14939031756698⟩⟩
private def halfB : Iv := ⟨⟨false,3802347279823⟩,⟨false,3802386453777⟩⟩
private def midDiff : Iv := ⟨⟨true,7470873376218⟩,⟨true,7470814207331⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711164037902⟩,⟨true,3711130022772⟩⟩,
    ⟨⟨false,128648576863⟩,⟨false,128648623883⟩⟩, ⟨⟨false,447855526⟩,⟨false,447947665⟩⟩,
    ⟨⟨true,20113641⟩,⟨true,20112617⟩⟩, ⟨⟨true,495411⟩,⟨true,495319⟩⟩,
    ⟨⟨false,23530⟩,⟨false,23537⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711131076077⟩,⟨false,3711162998418⟩⟩,
    ⟨⟨false,129455313347⟩,⟨false,129455667717⟩⟩, ⟨⟨false,830268362⟩,⟨false,830348123⟩⟩,
    ⟨⟨true,15597679⟩,⟨true,15596835⟩⟩, ⟨⟨true,781076⟩,⟨true,781019⟩⟩,
    ⟨⟨false,14789⟩,⟨false,14795⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955962192603⟩,⟨false,956120157356⟩⟩, [
        ⟨⟨false,952044816619⟩,⟨false,952206570567⟩⟩,
        ⟨⟨true,84813568712⟩,⟨true,84761114006⟩⟩, ⟨⟨false,7807658842⟩,⟨false,7818037156⟩⟩,
        ⟨⟨true,742884259⟩,⟨true,741216882⟩⟩, ⟨⟨false,72217121⟩,⟨false,72460167⟩⟩,
        ⟨⟨true,7225349⟩,⟨true,7191712⟩⟩, ⟨⟨false,729325⟩,⟨false,733864⟩⟩,
        ⟨⟨true,75697⟩,⟨true,75068⟩⟩, ⟨⟨false,7813⟩,⟨false,7921⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,955962192603⟩,⟨false,956120157356⟩⟩,
        ⟨⟨true,85185654847⟩,⟨true,85132883598⟩⟩, ⟨⟨false,7843884873⟩,⟨false,7854332979⟩⟩,
        ⟨⟨true,746503693⟩,⟨true,744824860⟩⟩, ⟨⟨false,72583062⟩,⟨false,72827789⟩⟩,
        ⟨⟨true,7263264⟩,⟨true,7229388⟩⟩, ⟨⟨false,733253⟩,⟨false,737822⟩⟩,
        ⟨⟨true,76113⟩,⟨true,75483⟩⟩, ⟨⟨false,7854⟩,⟨false,7966⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1637284191582⟩,⟨false,1637489704879⟩⟩, [
        ⟨⟨false,1632933525912⟩,⟨false,1633142438433⟩⟩,
        ⟨⟨true,106293069831⟩,⟨true,106207467598⟩⟩, ⟨⟨false,8672370045⟩,⟨false,8686341703⟩⟩,
        ⟨⟨true,781869114⟩,⟨true,779924644⟩⟩, ⟨⟨false,74052365⟩,⟨false,74315618⟩⟩,
        ⟨⟨true,7317042⟩,⟨true,7281944⟩⟩, ⟨⟨false,733860⟩,⟨false,738534⟩⟩,
        ⟨⟨true,75962⟩,⟨true,75283⟩⟩, ⟨⟨false,7806⟩,⟨false,7962⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1637284191582⟩,⟨false,1637489704879⟩⟩,
        ⟨⟨true,106684627553⟩,⟨true,106598634636⟩⟩, ⟨⟨false,8709515919⟩,⟨false,8723564182⟩⟩,
        ⟨⟨true,785534324⟩,⟨true,783577865⟩⟩, ⟨⟨false,74420589⟩,⟨false,74685561⟩⟩,
        ⟨⟨true,7355074⟩,⟨true,7319738⟩⟩, ⟨⟨false,737794⟩,⟨false,742498⟩⟩,
        ⟨⟨true,76378⟩,⟨true,75698⟩⟩, ⟨⟨false,7847⟩,⟨false,8007⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2072128575598⟩,⟨false,2072375589042⟩⟩, [
        ⟨⟨false,2067564660427⟩,⟨false,2067815174047⟩⟩,
        ⟨⟨true,94812068514⟩,⟨true,94704225108⟩⟩, ⟨⟨false,9097888472⟩,⟨false,9113205439⟩⟩,
        ⟨⟨true,763815704⟩,⟨true,761767507⟩⟩, ⟨⟨false,74876302⟩,⟨false,75147144⟩⟩,
        ⟨⟨true,7277710⟩,⟨true,7242041⟩⟩, ⟨⟨false,735781⟩,⟨false,740529⟩⟩,
        ⟨⟨true,75884⟩,⟨true,75157⟩⟩, ⟨⟨false,7793⟩,⟨false,7997⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2072128575598⟩,⟨false,2072375589042⟩⟩,
        ⟨⟨true,95194551110⟩,⟨true,95086352103⟩⟩, ⟨⟨false,9135447500⟩,⟨false,9150842982⟩⟩,
        ⟨⟨true,767461169⟩,⟨true,765400834⟩⟩, ⟨⟨false,75245498⟩,⟨false,75518073⟩⟩,
        ⟨⟨true,7315693⟩,⟨true,7279787⟩⟩, ⟨⟨false,739717⟩,⟨false,744495⟩⟩,
        ⟨⟨true,76300⟩,⟨true,75572⟩⟩, ⟨⟨false,7834⟩,⟨false,8042⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320661351968⟩,⟨false,2320967647289⟩⟩, [
        ⟨⟨false,2315170127762⟩,⟨false,2315480591422⟩⟩,
        ⟨⟨true,73825387835⟩,⟨true,73702341092⟩⟩, ⟨⟨false,10946873314⟩,⟨false,10964138133⟩⟩,
        ⟨⟨true,594959969⟩,⟨true,592666296⟩⟩, ⟨⟨false,90797079⟩,⟨false,91105133⟩⟩,
        ⟨⟨true,5734309⟩,⟨true,5693285⟩⟩, ⟨⟨false,888957⟩,⟨false,894467⟩⟩,
        ⟨⟨true,60391⟩,⟨true,59534⟩⟩, ⟨⟨false,9368⟩,⟨false,9627⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2320661351968⟩,⟨false,2320967647289⟩⟩,
        ⟨⟨true,74123171372⟩,⟨true,73999801534⟩⟩, ⟨⟨false,10992423581⟩,⟨false,11009762272⟩⟩,
        ⟨⟨true,597830853⟩,⟨true,595524227⟩⟩, ⟨⟨false,91243148⟩,⟨false,91553150⟩⟩,
        ⟨⟨true,5764507⟩,⟨true,5723216⟩⟩, ⟨⟨false,893694⟩,⟨false,899241⟩⟩,
        ⟨⟨true,60724⟩,⟨true,59868⟩⟩, ⟨⟨false,9419⟩,⟨false,9679⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2004442995832⟩,⟨false,2005111526828⟩⟩, [
        ⟨⟨false,1995757803510⟩,⟨false,1996421936332⟩⟩,
        ⟨⟨true,183206316673⟩,⟨true,183028240202⟩⟩,
        ⟨⟨false,17316852883⟩,⟨false,17348690096⟩⟩, ⟨⟨true,1688167781⟩,⟨true,1683271170⟩⟩,
        ⟨⟨false,167407050⟩,⟨false,168106189⟩⟩, ⟨⟨true,17065630⟩,⟨true,16969863⟩⟩,
        ⟨⟨false,1747574⟩,⟨false,1760389⟩⟩, ⟨⟨true,184029⟩,⟨true,182316⟩⟩,
        ⟨⟨false,19212⟩,⟨false,19465⟩⟩, ⟨⟨true,2095⟩,⟨true,2026⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2004442995832⟩,⟨false,2005111526828⟩⟩,
        ⟨⟨true,184051957481⟩,⟨true,183872580694⟩⟩,
        ⟨⟨false,17400835294⟩,⟨false,17432903567⟩⟩, ⟨⟨true,1696717228⟩,⟨true,1691785345⟩⟩,
        ⟨⟨false,168283956⟩,⟨false,168988111⟩⟩, ⟨⟨true,17157819⟩,⟨true,17061365⟩⟩,
        ⟨⟨false,1757229⟩,⟨false,1770131⟩⟩, ⟨⟨true,185064⟩,⟨true,183345⟩⟩,
        ⟨⟨false,19326⟩,⟨false,19577⟩⟩, ⟨⟨true,2107⟩,⟨true,2039⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2894312720507⟩,⟨false,2895233438172⟩⟩, [
        ⟨⟨false,2884984984735⟩,⟨false,2885900165018⟩⟩,
        ⟨⟨true,213701252617⟩,⟨true,213457837918⟩⟩,
        ⟨⟨false,18599177804⟩,⟨false,18637373637⟩⟩, ⟨⟨true,1747799328⟩,⟨true,1742412162⟩⟩,
        ⟨⟨false,170275800⟩,⟨false,171010823⟩⟩, ⟨⟨true,17211932⟩,⟨true,17113589⟩⟩,
        ⟨⟨false,1754926⟩,⟨false,1767952⟩⟩, ⟨⟨true,184449⟩,⟨true,182681⟩⟩,
        ⟨⟨false,19213⟩,⟨false,19514⟩⟩, ⟨⟨true,2127⟩,⟨true,2010⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2894312720507⟩,⟨false,2895233438172⟩⟩,
        ⟨⟨true,214576677163⟩,⟨true,214331817184⟩⟩,
        ⟨⟨false,18684598226⟩,⟨false,18723037651⟩⟩, ⟨⟨true,1756421812⟩,⟨true,1750998414⟩⟩,
        ⟨⟨false,171156401⟩,⟨false,171896508⟩⟩, ⟨⟨true,17304318⟩,⟨true,17205284⟩⟩,
        ⟨⟨false,1764588⟩,⟨false,1777707⟩⟩, ⟨⟨true,185484⟩,⟨true,183710⟩⟩,
        ⟨⟨false,19327⟩,⟨false,19626⟩⟩, ⟨⟨true,2139⟩,⟨true,2023⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3245219103299⟩,⟨false,3246259345032⟩⟩, [
        ⟨⟨false,3235741700874⟩,⟨false,3236776574760⟩⟩,
        ⟨⟨true,205291555225⟩,⟨true,205025706252⟩⟩,
        ⟨⟨false,18897700725⟩,⟨false,18936899211⟩⟩, ⟨⟨true,1735439606⟩,⟨true,1729986747⟩⟩,
        ⟨⟨false,170831445⟩,⟨false,171571288⟩⟩, ⟨⟨true,17185664⟩,⟨true,17086943⟩⟩,
        ⟨⟨false,1756195⟩,⟨false,1769285⟩⟩, ⟨⟨true,184403⟩,⟨true,182587⟩⟩,
        ⟨⟨false,19198⟩,⟨false,19547⟩⟩, ⟨⟨true,2143⟩,⟨true,1978⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3245219103299⟩,⟨false,3246259345032⟩⟩,
        ⟨⟨true,206160769836⟩,⟨true,205893496275⟩⟩,
        ⟨⟨false,18983400677⟩,⟨false,19022842075⟩⟩, ⟨⟨true,1744048896⟩,⟨true,1738559723⟩⟩,
        ⟨⟨false,171712693⟩,⟨false,172457625⟩⟩, ⟨⟨true,17278018⟩,⟨true,17178606⟩⟩,
        ⟨⟨false,1765857⟩,⟨false,1779042⟩⟩, ⟨⟨true,185438⟩,⟨true,183616⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19659⟩⟩, ⟨⟨true,2155⟩,⟨true,1991⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3368125543792⟩,⟨false,3369232526224⟩⟩, [
        ⟨⟨false,3358208074897⟩,⟨false,3359310076671⟩⟩,
        ⟨⟨true,195128968980⟩,⟨true,194855734806⟩⟩,
        ⟨⟨false,19775054348⟩,⟨false,19815372327⟩⟩, ⟨⟨true,1656741311⟩,⟨true,1651163594⟩⟩,
        ⟨⟨false,178142020⟩,⟨false,178897100⟩⟩, ⟨⟨true,16485281⟩,⟨true,16384397⟩⟩,
        ⟨⟨false,1825094⟩,⟨false,1838509⟩⟩, ⟨⟨true,177486⟩,⟨true,175595⟩⟩,
        ⟨⟨false,19888⟩,⟨false,20285⟩⟩, ⟨⟨true,2093⟩,⟨true,1879⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3368125543792⟩,⟨false,3369232526224⟩⟩,
        ⟨⟨true,195958712257⟩,⟨true,195684059800⟩⟩,
        ⟨⟨false,19864422288⟩,⟨false,19904982692⟩⟩, ⟨⟨true,1664998976⟩,⟨true,1659384986⟩⟩,
        ⟨⟨false,179057871⟩,⟨false,179818079⟩⟩, ⟨⟨true,16574152⟩,⟨true,16472565⟩⟩,
        ⟨⟨false,1835113⟩,⟨false,1848630⟩⟩, ⟨⟨true,178480⟩,⟨true,176588⟩⟩,
        ⟨⟨false,20005⟩,⟨false,20401⟩⟩, ⟨⟨true,2103⟩,⟨true,1891⟩⟩,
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
        (hz : (⟨⟨false,936302870528⟩,⟨false,944892805120⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,936302870528⟩,⟨false,944892805120⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z81B1
