import Discharge.CalEarly.P0Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z29B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z29D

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

private def midA : Iv := ⟨⟨false,188441690112⟩,⟨false,190052302848⟩⟩
private def halfA : Iv := ⟨⟨false,3622507468075⟩,⟨false,3622507972539⟩⟩
private def midB : Iv := ⟨⟨false,7479576165365⟩,⟨false,7481207312429⟩⟩
private def halfB : Iv := ⟨⟨false,3668627007176⟩,⟨false,3668647037043⟩⟩
private def midDiff : Iv := ⟨⟨true,7291155009581⟩,⟨true,7291134475253⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612239661776⟩,⟨true,3612228073663⟩⟩,
    ⟨⟨false,128620067438⟩,⟨false,128620068111⟩⟩, ⟨⟨false,11714180⟩,⟨false,11814312⟩⟩,
    ⟨⟨true,22855177⟩,⟨true,22855137⟩⟩, ⟨⟨true,14278⟩,⟨true,14154⟩⟩,
    ⟨⟨false,30104⟩,⟨false,30106⟩⟩, ⟨⟨false,16⟩,⟨false,18⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612228075312⟩,⟨false,3612239664968⟩⟩,
    ⟨⟨false,128648953844⟩,⟨false,128649001164⟩⟩, ⟨⟨false,448587060⟩,⟨false,448679226⟩⟩,
    ⟨⟨true,20105490⟩,⟨true,20104464⟩⟩, ⟨⟨true,496084⟩,⟨true,495992⟩⟩,
    ⟨⟨false,23513⟩,⟨false,23520⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493112067381⟩,⟨false,493196767772⟩⟩, [
        ⟨⟨false,491179696819⟩,⟨false,491264803498⟩⟩,
        ⟨⟨true,42738960480⟩,⟨true,42723135060⟩⟩, ⟨⟨false,3854688550⟩,⟨false,3856686633⟩⟩,
        ⟨⟨true,359829431⟩,⟨true,359435203⟩⟩, ⟨⟨false,34499614⟩,⟨false,34564794⟩⟩,
        ⟨⟨true,3403906⟩,⟨true,3394098⟩⟩, ⟨⟨false,340883⟩,⟨false,342301⟩⟩,
        ⟨⟨true,35038⟩,⟨true,34817⟩⟩, ⟨⟨false,3592⟩,⟨false,3655⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493112067381⟩,⟨false,493196767772⟩⟩,
        ⟨⟨true,42919153259⟩,⟨true,42903425795⟩⟩, ⟨⟨false,3871986254⟩,⟨false,3874006680⟩⟩,
        ⟨⟨true,361535143⟩,⟨true,361137242⟩⟩, ⟨⟨false,34670595⟩,⟨false,34736314⟩⟩,
        ⟨⟨true,3421459⟩,⟨true,3411568⟩⟩, ⟨⟨false,342692⟩,⟨false,344124⟩⟩,
        ⟨⟨true,35230⟩,⟨true,35006⟩⟩, ⟨⟨false,3612⟩,⟨false,3674⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036114813800⟩,⟨false,1036244310384⟩⟩, [
        ⟨⟨false,1033876025301⟩,⟨false,1034006636612⟩⟩,
        ⟨⟨true,58512406197⟩,⟨true,58488201291⟩⟩, ⟨⟨false,4465752576⟩,⟨false,4469253457⟩⟩,
        ⟨⟨true,386637405⟩,⟨true,386114573⟩⟩, ⟨⟨false,35742269⟩,⟨false,35817403⟩⟩,
        ⟨⟨true,3464933⟩,⟨true,3454358⟩⟩, ⟨⟨false,343872⟩,⟨false,345379⟩⟩,
        ⟨⟨true,35221⟩,⟨true,34950⟩⟩, ⟨⟨false,3582⟩,⟨false,3693⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036114813800⟩,⟨false,1036244310384⟩⟩,
        ⟨⟨true,58705950823⟩,⟨true,58681899015⟩⟩, ⟨⟨false,4483672682⟩,⟨false,4487199492⟩⟩,
        ⟨⟨true,388373585⟩,⟨true,387846824⟩⟩, ⟨⟨false,35914755⟩,⟨false,35990450⟩⟩,
        ⟨⟨true,3482565⟩,⟨true,3471904⟩⟩, ⟨⟨false,345684⟩,⟨false,347205⟩⟩,
        ⟨⟨true,35413⟩,⟨true,35140⟩⟩, ⟨⟨false,3602⟩,⟨false,3712⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573048821788⟩,⟨false,1573222130534⟩⟩, [
        ⟨⟨false,1570509177598⟩,⟨false,1570684289688⟩⟩,
        ⟨⟨true,42997841420⟩,⟨true,42964933988⟩⟩, ⟨⟨false,5065739003⟩,⟨false,5070701491⟩⟩,
        ⟨⟨true,360481482⟩,⟨true,359833331⟩⟩, ⟨⟨false,36959161⟩,⟨false,37044004⟩⟩,
        ⟨⟨true,3405973⟩,⟨true,3394654⟩⟩, ⟨⟨false,346794⟩,⟨false,348390⟩⟩,
        ⟨⟨true,35090⟩,⟨true,34771⟩⟩, ⟨⟨false,3572⟩,⟨false,3731⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573048821788⟩,⟨false,1573222130534⟩⟩,
        ⟨⟨true,43178242320⟩,⟨true,43145542021⟩⟩, ⟨⟨false,5084268618⟩,⟨false,5089260506⟩⟩,
        ⟨⟨true,362188110⟩,⟨true,361535768⟩⟩, ⟨⟨false,37133121⟩,⟨false,37218542⟩⟩,
        ⟨⟨true,3423531⟩,⟨true,3412124⟩⟩, ⟨⟨false,348610⟩,⟨false,350219⟩⟩,
        ⟨⟨true,35282⟩,⟨true,34961⟩⟩, ⟨⟨false,3592⟩,⟨false,3750⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049811431201⟩,⟨false,2050065449251⟩⟩, [
        ⟨⟨false,2045408280834⟩,⟨false,2045664467285⟩⟩,
        ⟨⟨true,1746526120⟩,⟨true,1698029617⟩⟩, ⟨⟨false,8783125369⟩,⟨false,8789964450⟩⟩,
        ⟨⟨true,14219052⟩,⟨true,13198072⟩⟩, ⟨⟨false,70164244⟩,⟨false,70311010⟩⟩,
        ⟨⟨true,141701⟩,⟨true,121032⟩⟩, ⟨⟨false,674434⟩,⟨false,677386⟩⟩,
        ⟨⟨true,1643⟩,⟨true,1111⟩⟩, ⟨⟨false,7019⟩,⟨false,7238⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049811431201⟩,⟨false,2050065449251⟩⟩,
        ⟨⟨true,1753247931⟩,⟨true,1705049271⟩⟩, ⟨⟨false,8818305239⟩,⟨false,8825191475⟩⟩,
        ⟨⟨true,14288746⟩,⟨true,13260094⟩⟩, ⟨⟨false,70502544⟩,⟨false,70650397⟩⟩,
        ⟨⟨true,142473⟩,⟨true,121645⟩⟩, ⟨⟨false,677986⟩,⟨false,680967⟩⟩,
        ⟨⟨true,1652⟩,⟨true,1119⟩⟩, ⟨⟨false,7060⟩,⟨false,7276⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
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
    ⟨true, ⟨⟨false,957134159491⟩,⟨false,957292230825⟩⟩, [
        ⟨⟨false,953214207186⟩,⟨false,953374325773⟩⟩,
        ⟨⟨true,84892770908⟩,⟨true,84859813660⟩⟩, ⟨⟨false,7816273026⟩,⟨false,7823191306⟩⟩,
        ⟨⟨true,743179391⟩,⟨true,741989679⟩⟩, ⟨⟨false,72287961⟩,⟨false,72470536⟩⟩,
        ⟨⟨true,7224576⟩,⟨true,7198311⟩⟩, ⟨⟨false,729945⟩,⟨false,733601⟩⟩,
        ⟨⟨true,75652⟩,⟨true,75127⟩⟩, ⟨⟨false,7816⟩,⟨false,7915⟩⟩, ⟨⟨true,856⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,957134159491⟩,⟨false,957292230825⟩⟩,
        ⟨⟨true,85265164606⟩,⟨true,85231810472⟩⟩, ⟨⟨false,7852519355⟩,⟨false,7859507495⟩⟩,
        ⟨⟨true,746799918⟩,⟨true,745599475⟩⟩, ⟨⟨false,72654062⟩,⟨false,72838179⟩⟩,
        ⟨⟨true,7262483⟩,⟨true,7236001⟩⟩, ⟨⟨false,733874⟩,⟨false,737559⟩⟩,
        ⟨⟨true,76067⟩,⟨true,75544⟩⟩, ⟨⟨false,7860⟩,⟨false,7960⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1638749619479⟩,⟨false,1638955411965⟩⟩, [
        ⟨⟨false,1634396742045⟩,⟨false,1634603753042⟩⟩,
        ⟨⟨true,106364182063⟩,⟨true,106311949254⟩⟩, ⟨⟨false,8681131447⟩,⟨false,8690768769⟩⟩,
        ⟨⟨true,782113161⟩,⟨true,780699409⟩⟩, ⟨⟨false,74123060⟩,⟨false,74322662⟩⟩,
        ⟨⟨true,7316057⟩,⟨true,7288524⟩⟩, ⟨⟨false,734477⟩,⟨false,738259⟩⟩,
        ⟨⟨true,75915⟩,⟨true,75342⟩⟩, ⟨⟨false,7809⟩,⟨false,7956⟩⟩, ⟨⟨true,888⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1638749619479⟩,⟨false,1638955411965⟩⟩,
        ⟨⟨true,106756039500⟩,⟨true,106703326797⟩⟩, ⟨⟨false,8718296751⟩,⟨false,8728010743⟩⟩,
        ⟨⟨true,785779400⟩,⟨true,784354399⟩⟩, ⟨⟨false,74491443⟩,⟨false,74692621⟩⟩,
        ⟨⟨true,7354086⟩,⟨true,7326330⟩⟩, ⟨⟨false,738413⟩,⟨false,742222⟩⟩,
        ⟨⟨true,76330⟩,⟨true,75759⟩⟩, ⟨⟨false,7853⟩,⟨false,8001⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2073431670416⟩,⟨false,2073679065504⟩⟩, [
        ⟨⟨false,2068865564965⟩,⟨false,2069114045613⟩⟩,
        ⟨⟨true,94876363862⟩,⟨true,94810757777⟩⟩, ⟨⟨false,9107075675⟩,⟨false,9117588123⟩⟩,
        ⟨⟨true,764033471⟩,⟨true,762542151⟩⟩, ⟨⟨false,74948587⟩,⟨false,75154300⟩⟩,
        ⟨⟨true,7276628⟩,⟨true,7248610⟩⟩, ⟨⟨false,736402⟩,⟨false,740255⟩⟩,
        ⟨⟨true,75837⟩,⟨true,75216⟩⟩, ⟨⟨false,7796⟩,⟨false,7991⟩⟩, ⟨⟨true,904⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2073431670416⟩,⟨false,2073679065504⟩⟩,
        ⟨⟨true,95259141744⟩,⟨true,95193086481⟩⟩, ⟨⟨false,9144654565⟩,⟨false,9155245589⟩⟩,
        ⟨⟨true,767679939⟩,⟨true,766177216⟩⟩, ⟨⟨false,75317946⟩,⟨false,75525246⟩⟩,
        ⟨⟨true,7314609⟩,⟨true,7286367⟩⟩, ⟨⟨false,740343⟩,⟨false,744220⟩⟩,
        ⟨⟨true,76252⟩,⟨true,75633⟩⟩, ⟨⟨false,7840⟩,⟨false,8036⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2321669614512⟩,⟨false,2321976309413⟩⟩, [
        ⟨⟨false,2316177175840⟩,⟨false,2316485196349⟩⟩,
        ⟨⟨true,73908077266⟩,⟨true,73832366194⟩⟩, ⟨⟨false,10954968962⟩,⟨false,10966569184⟩⟩,
        ⟨⟨true,595232049⟩,⟨true,593608984⟩⟩, ⟨⟨false,90868331⟩,⟨false,91097395⟩⟩,
        ⟨⟨true,5732938⟩,⟨true,5701204⟩⟩, ⟨⟨false,889644⟩,⟨false,894069⟩⟩,
        ⟨⟨true,60334⟩,⟨true,59606⟩⟩, ⟨⟨false,9374⟩,⟨false,9620⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2321669614512⟩,⟨false,2321976309413⟩⟩,
        ⟨⟨true,74206221191⟩,⟨true,74130074528⟩⟩, ⟨⟨false,11000535103⟩,⟨false,11012209263⟩⟩,
        ⟨⟨true,598104121⟩,⟨true,596469003⟩⟩, ⟨⟨false,91314562⟩,⟨false,91545398⟩⟩,
        ⟨⟨true,5763137⟩,⟨true,5731148⟩⟩, ⟨⟨false,894385⟩,⟨false,898842⟩⟩,
        ⟨⟨true,60669⟩,⟨true,59941⟩⟩, ⟨⟨false,9427⟩,⟨false,9672⟩⟩, ⟨⟨true,766⟩,⟨true,570⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1005022347264⟩,⟨false,1013612281856⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1005022347264⟩,⟨false,1013612281856⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z29B1
