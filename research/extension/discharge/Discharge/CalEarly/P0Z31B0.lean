import Discharge.CalEarly.P0Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z31B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z31D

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

private def midA : Iv := ⟨⟨false,193273528320⟩,⟨false,194884141056⟩⟩
private def halfA : Iv := ⟨⟨false,3622508994330⟩,⟨false,3622509511674⟩⟩
private def midB : Iv := ⟨⟨false,7484469631646⟩,⟨false,7486100804691⟩⟩
private def halfB : Iv := ⟨⟨false,3668687108995⟩,⟨false,3668707151962⟩⟩
private def midDiff : Iv := ⟨⟨true,7291216663635⟩,⟨true,7291196103326⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612274454295⟩,⟨true,3612262846716⟩⟩,
    ⟨⟨false,128620065403⟩,⟨false,128620066093⟩⟩, ⟨⟨false,12014528⟩,⟨false,12114660⟩⟩,
    ⟨⟨true,22855070⟩,⟨true,22855031⟩⟩, ⟨⟨true,14641⟩,⟨true,14517⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,16⟩,⟨false,18⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612262853311⟩,⟨false,3612274452538⟩⟩,
    ⟨⟨false,128649095830⟩,⟨false,128649143262⟩⟩, ⟨⟨false,448861336⟩,⟨false,448953510⟩⟩,
    ⟨⟨true,20102432⟩,⟨true,20101406⟩⟩, ⟨⟨true,496337⟩,⟨true,496244⟩⟩,
    ⟨⟨false,23506⟩,⟨false,23514⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493324455529⟩,⟨false,493409207408⟩⟩, [
        ⟨⟨false,491391645529⟩,⟨false,491476805070⟩⟩,
        ⟨⟨true,42752890904⟩,⟨true,42737054654⟩⟩, ⟨⟨false,3855564163⟩,⟨false,3857565260⟩⟩,
        ⟨⟨true,359877954⟩,⟨true,359483302⟩⟩, ⟨⟨false,34501127⟩,⟨false,34566356⟩⟩,
        ⟨⟨true,3403761⟩,⟨true,3393943⟩⟩, ⟨⟨false,340837⟩,⟨false,342255⟩⟩,
        ⟨⟨true,35031⟩,⟨true,34808⟩⟩, ⟨⟨false,3589⟩,⟨false,3655⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493324455529⟩,⟨false,493409207408⟩⟩,
        ⟨⟨true,42933107756⟩,⟨true,42917369586⟩⟩, ⟨⟨false,3872862623⟩,⟨false,3874886080⟩⟩,
        ⟨⟨true,361583592⟩,⟨true,361185268⟩⟩, ⟨⟨false,34672083⟩,⟨false,34737860⟩⟩,
        ⟨⟨true,3421311⟩,⟨true,3411416⟩⟩, ⟨⟨false,342648⟩,⟨false,344078⟩⟩,
        ⟨⟨true,35223⟩,⟨true,34998⟩⟩, ⟨⟨false,3612⟩,⟨false,3672⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036405259959⟩,⟨false,1036534819758⟩⟩, [
        ⟨⟨false,1034166128635⟩,⟨false,1034296805046⟩⟩,
        ⟨⟨true,58523772273⟩,⟨true,58499551040⟩⟩, ⟨⟨false,4466434169⟩,⟨false,4469939051⟩⟩,
        ⟨⟨true,386673124⟩,⟨true,386149844⟩⟩, ⟨⟨false,35742972⟩,⟨false,35818157⟩⟩,
        ⟨⟨true,3464737⟩,⟨true,3454152⟩⟩, ⟨⟨false,343822⟩,⟨false,345331⟩⟩,
        ⟨⟨true,35214⟩,⟨true,34941⟩⟩, ⟨⟨false,3579⟩,⟨false,3693⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036405259959⟩,⟨false,1036534819758⟩⟩,
        ⟨⟨true,58717334554⟩,⟨true,58693266551⟩⟩, ⟨⟨false,4484354624⟩,⟨false,4487885454⟩⟩,
        ⟨⟨true,388409210⟩,⟨true,387881994⟩⟩, ⟨⟨false,35915433⟩,⟨false,35991186⟩⟩,
        ⟨⟨true,3482366⟩,⟨true,3471703⟩⟩, ⟨⟨false,345638⟩,⟨false,347157⟩⟩,
        ⟨⟨true,35406⟩,⟨true,35132⟩⟩, ⟨⟨false,3602⟩,⟨false,3710⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573262373533⟩,⟨false,1573435732071⟩⟩, [
        ⟨⟨false,1570722290982⟩,⟨false,1570897454804⟩⟩,
        ⟨⟨true,43006659468⟩,⟨true,42973721459⟩⟩, ⟨⟨false,5066611341⟩,⟨false,5071577973⟩⟩,
        ⟨⟨true,360504624⟩,⟨true,359855987⟩⟩, ⟨⟨false,36960655⟩,⟨false,37045555⟩⟩,
        ⟨⟨true,3405731⟩,⟨true,3394399⟩⟩, ⟨⟨false,346747⟩,⟨false,348344⟩⟩,
        ⟨⟨true,35083⟩,⟨true,34762⟩⟩, ⟨⟨false,3569⟩,⟨false,3731⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573262373533⟩,⟨false,1573435732071⟩⟩,
        ⟨⟨true,43187071711⟩,⟨true,43154340979⟩⟩, ⟨⟨false,5085141704⟩,⟨false,5090137752⟩⟩,
        ⟨⟨true,362211132⟩,⟨true,361558298⟩⟩, ⟨⟨false,37134589⟩,⟨false,37220075⟩⟩,
        ⟨⟨true,3423286⟩,⟨true,3411873⟩⟩, ⟨⟨false,348568⟩,⟨false,350174⟩⟩,
        ⟨⟨true,35275⟩,⟨true,34953⟩⟩, ⟨⟨false,3592⟩,⟨false,3748⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049819887184⟩,⟨false,2050073904651⟩⟩, [
        ⟨⟨false,2045416720594⟩,⟨false,2045672908577⟩⟩,
        ⟨⟨true,1768771268⟩,⟨true,1720237910⟩⟩, ⟨⟨false,8783153529⟩,⟨false,8789996945⟩⟩,
        ⟨⟨true,14288588⟩,⟨true,13267130⟩⟩, ⟨⟨false,70164271⟩,⟨false,70311093⟩⟩,
        ⟨⟨true,141318⟩,⟨true,120637⟩⟩, ⟨⟨false,674430⟩,⟨false,677382⟩⟩,
        ⟨⟨true,1629⟩,⟨true,1096⟩⟩, ⟨⟨false,7017⟩,⟨false,7240⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049819887184⟩,⟨false,2050073904651⟩⟩,
        ⟨⟨true,1775527625⟩,⟨true,1727292208⟩⟩, ⟨⟨false,8818333427⟩,⟨false,8825223997⟩⟩,
        ⟨⟨true,14358086⟩,⟨true,13328955⟩⟩, ⟨⟨false,70502561⟩,⟨false,70650488⟩⟩,
        ⟨⟨true,142080⟩,⟨true,121249⟩⟩, ⟨⟨false,677990⟩,⟨false,680963⟩⟩,
        ⟨⟨true,1638⟩,⟨true,1102⟩⟩, ⟨⟨false,7060⟩,⟨false,7274⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,957574076872⟩,⟨false,957732188166⟩⟩, [
        ⟨⟨false,953651307437⟩,⟨false,953811462101⟩⟩,
        ⟨⟨true,84943168140⟩,⟨true,84910169539⟩⟩, ⟨⟨false,7821890066⟩,⟨false,7828816245⟩⟩,
        ⟨⟨true,743800755⟩,⟨true,742609721⟩⟩, ⟨⟨false,72356349⟩,⟨false,72539137⟩⟩,
        ⟨⟨true,7232178⟩,⟨true,7205877⟩⟩, ⟨⟨false,730785⟩,⟨false,734448⟩⟩,
        ⟨⟨true,75746⟩,⟨true,75225⟩⟩, ⟨⟨false,7829⟩,⟨false,7925⟩⟩, ⟨⟨true,857⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957574076872⟩,⟨false,957732188166⟩⟩,
        ⟨⟨true,85315873337⟩,⟨true,85282477463⟩⟩, ⟨⟨false,7858170710⟩,⟨false,7865166824⟩⟩,
        ⟨⟨true,747425092⟩,⟨true,746223316⟩⟩, ⟨⟨false,72722877⟩,⟨false,72907198⟩⟩,
        ⟨⟨true,7270129⟩,⟨true,7243618⟩⟩, ⟨⟨false,734719⟩,⟨false,738411⟩⟩,
        ⟨⟨true,76165⟩,⟨true,75639⟩⟩, ⟨⟨false,7873⟩,⟨false,7970⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1639299638986⟩,⟨false,1639505536284⟩⟩, [
        ⟨⟨false,1634943613352⟩,⟨false,1635150725023⟩⟩,
        ⟨⟨true,106426378197⟩,⟨true,106374084676⟩⟩, ⟨⟨false,8687409392⟩,⟨false,8697056506⟩⟩,
        ⟨⟨true,782772080⟩,⟨true,781356809⟩⟩, ⟨⟨false,74193580⟩,⟨false,74393408⟩⟩,
        ⟨⟨true,7323784⟩,⟨true,7296209⟩⟩, ⟨⟨false,735325⟩,⟨false,739111⟩⟩,
        ⟨⟨true,76010⟩,⟨true,75440⟩⟩, ⟨⟨false,7822⟩,⟨false,7966⟩⟩, ⟨⟨true,889⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639299638986⟩,⟨false,1639505536284⟩⟩,
        ⟨⟨true,106818565905⟩,⟨true,106765792047⟩⟩, ⟨⟨false,8724610077⟩,⟨false,8734333945⟩⟩,
        ⟨⟨true,786442187⟩,⟨true,785015665⟩⟩, ⟨⟨false,74562390⟩,⟨false,74763791⟩⟩,
        ⟨⟨true,7361854⟩,⟨true,7334070⟩⟩, ⟨⟨false,739265⟩,⟨false,743081⟩⟩,
        ⟨⟨true,76430⟩,⟨true,75854⟩⟩, ⟨⟨false,7866⟩,⟨false,8011⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2073920829371⟩,⟨false,2074168367760⟩⟩, [
        ⟨⟨false,2069351746265⟩,⟨false,2069600366173⟩⟩,
        ⟨⟨true,94945465903⟩,⟨true,94879793054⟩⟩, ⟨⟨false,9113012701⟩,⟨false,9123534891⟩⟩,
        ⟨⟨true,764710371⟩,⟨true,763217569⟩⟩, ⟨⟨false,75018131⟩,⟨false,75224064⟩⟩,
        ⟨⟨true,7284409⟩,⟨true,7256349⟩⟩, ⟨⟨false,737248⟩,⟨false,741102⟩⟩,
        ⟨⟨true,75932⟩,⟨true,75314⟩⟩, ⟨⟨false,7809⟩,⟨false,8001⟩⟩, ⟨⟨true,905⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2073920829371⟩,⟨false,2074168367760⟩⟩,
        ⟨⟨true,95328583069⟩,⟨true,95262460587⟩⟩, ⟨⟨false,9150626478⟩,⟨false,9161227334⟩⟩,
        ⟨⟨true,768360731⟩,⟨true,766856532⟩⟩, ⟨⟨false,75387912⟩,⟨false,75595430⟩⟩,
        ⟨⟨true,7322430⟩,⟨true,7294163⟩⟩, ⟨⟨false,741190⟩,⟨false,745077⟩⟩,
        ⟨⟨true,76352⟩,⟨true,75728⟩⟩, ⟨⟨false,7853⟩,⟨false,8046⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322048291140⟩,⟨false,2322355136079⟩⟩, [
        ⟨⟨false,2316553536817⟩,⟨false,2316861703490⟩⟩,
        ⟨⟨true,73989435346⟩,⟨true,73913659247⟩⟩, ⟨⟨false,10959585602⟩,⟨false,10971195532⟩⟩,
        ⟨⟨true,596049872⟩,⟨true,594425372⟩⟩, ⟨⟨false,90922800⟩,⟨false,91152065⟩⟩,
        ⟨⟨true,5742343⟩,⟨true,5710571⟩⟩, ⟨⟨false,890315⟩,⟨false,894740⟩⟩,
        ⟨⟨true,60449⟩,⟨true,59725⟩⟩, ⟨⟨false,9382⟩,⟨false,9628⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322048291140⟩,⟨false,2322355136079⟩⟩,
        ⟨⟨true,74287989239⟩,⟨true,74211777082⟩⟩, ⟨⟨false,11005179059⟩,⟨false,11016863033⟩⟩,
        ⟨⟨true,598926652⟩,⟨true,597290105⟩⟩, ⟨⟨false,91369363⟩,⟨false,91600400⟩⟩,
        ⟨⟨true,5772593⟩,⟨true,5740581⟩⟩, ⟨⟨false,895054⟩,⟨false,899519⟩⟩,
        ⟨⟨true,60786⟩,⟨true,60056⟩⟩, ⟨⟨false,9438⟩,⟨false,9681⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1030792151040⟩,⟨false,1039382085632⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1030792151040⟩,⟨false,1039382085632⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z31B0
