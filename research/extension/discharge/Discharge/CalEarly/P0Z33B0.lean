import Discharge.CalEarly.P0Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z33B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z33D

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

private def midA : Iv := ⟨⟨false,199715979264⟩,⟨false,201326592000⟩⟩
private def halfA : Iv := ⟨⟨false,3622511089442⟩,⟨false,3622511623959⟩⟩
private def midB : Iv := ⟨⟨false,7490994374501⟩,⟨false,7492625582184⟩⟩
private def halfB : Iv := ⟨⟨false,3668767305794⟩,⟨false,3668787366227⟩⟩
private def midDiff : Iv := ⟨⟨true,7291298990184⟩,⟨true,7291278395237⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612320908307⟩,⟨true,3612309281218⟩⟩,
    ⟨⟨false,128620062610⟩,⟨false,128620063323⟩⟩, ⟨⟨false,12414989⟩,⟨false,12515123⟩⟩,
    ⟨⟨true,22854925⟩,⟨true,22854884⟩⟩, ⟨⟨true,15125⟩,⟨true,15001⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612309287964⟩,⟨false,3612320906399⟩⟩,
    ⟨⟨false,128649285667⟩,⟨false,128649333250⟩⟩, ⟨⟨false,449226992⟩,⟨false,449319179⟩⟩,
    ⟨⟨true,20098353⟩,⟨true,20097327⟩⟩, ⟨⟨true,496672⟩,⟨true,496580⟩⟩,
    ⟨⟨false,23497⟩,⟨false,23505⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493607785723⟩,⟨false,493692606263⟩⟩, [
        ⟨⟨false,491673788950⟩,⟨false,491759018644⟩⟩,
        ⟨⟨true,42778325509⟩,⟨true,42762476514⟩⟩, ⟨⟨false,3857928793⟩,⟨false,3859933619⟩⟩,
        ⟨⟨true,360104814⟩,⟨true,359709581⟩⟩, ⟨⟨false,34523314⟩,⟨false,34588621⟩⟩,
        ⟨⟨true,3405994⟩,⟨true,3396163⟩⟩, ⟨⟨false,341063⟩,⟨false,342483⟩⟩,
        ⟨⟨true,35055⟩,⟨true,34832⟩⟩, ⟨⟨false,3593⟩,⟨false,3657⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493607785723⟩,⟨false,493692606263⟩⟩,
        ⟨⟨true,42958655844⟩,⟨true,42942905095⟩⟩, ⟨⟨false,3875238382⟩,⟨false,3877265591⟩⟩,
        ⟨⟨true,361811568⟩,⟨true,361412658⟩⟩, ⟨⟨false,34694382⟩,⟨false,34760232⟩⟩,
        ⟨⟨true,3423552⟩,⟨true,3413645⟩⟩, ⟨⟨false,342874⟩,⟨false,344307⟩⟩,
        ⟨⟨true,35246⟩,⟨true,35023⟩⟩, ⟨⟨false,3613⟩,⟨false,3676⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036792690685⟩,⟨false,1036922334717⟩⟩, [
        ⟨⟨false,1034552279876⟩,⟨false,1034683042622⟩⟩,
        ⟨⟨true,58553404757⟩,⟨true,58529166004⟩⟩, ⟨⟨false,4468982869⟩,⟨false,4472492763⟩⟩,
        ⟨⟨true,386908705⟩,⟨true,386384755⟩⟩, ⟨⟨false,35765580⟩,⟨false,35840851⟩⟩,
        ⟨⟨true,3466995⟩,⟨true,3456393⟩⟩, ⟨⟨false,344050⟩,⟨false,345560⟩⟩,
        ⟨⟨true,35238⟩,⟨true,34965⟩⟩, ⟨⟨false,3583⟩,⟨false,3695⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036792690685⟩,⟨false,1036922334717⟩⟩,
        ⟨⟨true,58747084846⟩,⟨true,58722999522⟩⟩, ⟨⟨false,4486914667⟩,⟨false,4490450529⟩⟩,
        ⟨⟨true,388645922⟩,⟨true,388118027⟩⟩, ⟨⟨false,35938157⟩,⟨false,36013987⟩⟩,
        ⟨⟨true,3484631⟩,⟨true,3473952⟩⟩, ⟨⟨false,345866⟩,⟨false,347388⟩⟩,
        ⟨⟨true,35429⟩,⟨true,35157⟩⟩, ⟨⟨false,3603⟩,⟨false,3714⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573547300913⟩,⟨false,1573720725684⟩⟩, [
        ⟨⟨false,1571006029632⟩,⟨false,1571181261737⟩⟩,
        ⟨⟨true,43040423847⟩,⟨true,43007453120⟩⟩, ⟨⟨false,5068978752⟩,⟨false,5073950259⟩⟩,
        ⟨⟨true,360748706⟩,⟨true,360099423⟩⟩, ⟨⟨false,36982846⟩,⟨false,37067832⟩⟩,
        ⟨⟨true,3408009⟩,⟨true,3396662⟩⟩, ⟨⟨false,346973⟩,⟨false,348573⟩⟩,
        ⟨⟨true,35107⟩,⟨true,34786⟩⟩, ⟨⟨false,3573⟩,⟨false,3733⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573547300913⟩,⟨false,1573720725684⟩⟩,
        ⟨⟨true,43220958169⟩,⟨true,43188194900⟩⟩, ⟨⟨false,5087520245⟩,⟨false,5092521193⟩⟩,
        ⟨⟨true,362456360⟩,⟨true,361802866⟩⟩, ⟨⟨false,37156898⟩,⟨false,37242459⟩⟩,
        ⟨⟨true,3425570⟩,⟨true,3414143⟩⟩, ⟨⟨false,348795⟩,⟨false,350405⟩⟩,
        ⟨⟨true,35298⟩,⟨true,34978⟩⟩, ⟨⟨false,3593⟩,⟨false,3752⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049831493550⟩,⟨false,2050085510121⟩⟩, [
        ⟨⟨false,2045428280318⟩,⟨false,2045684469504⟩⟩,
        ⟨⟨true,1827044748⟩,⟨true,1778474246⟩⟩, ⟨⟨false,8783242278⟩,⟨false,8790090114⟩⟩,
        ⟨⟨true,14750629⟩,⟨true,13728677⟩⟩, ⟨⟨false,70165097⟩,⟨false,70311980⟩⟩,
        ⟨⟨true,145732⟩,⟨true,125041⟩⟩, ⟨⟨false,674437⟩,⟨false,677395⟩⟩,
        ⟨⟨true,1673⟩,⟨true,1140⟩⟩, ⟨⟨false,7019⟩,⟨false,7239⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049831493550⟩,⟨false,2050085510121⟩⟩,
        ⟨⟨true,1834032509⟩,⟨true,1785760049⟩⟩, ⟨⟨false,8818422594⟩,⟨false,8825317598⟩⟩,
        ⟨⟨true,14822344⟩,⟨true,13792709⟩⟩, ⟨⟨false,70503399⟩,⟨false,70651370⟩⟩,
        ⟨⟨true,146516⟩,⟨true,125672⟩⟩, ⟨⟨false,677996⟩,⟨false,680977⟩⟩,
        ⟨⟨true,1685⟩,⟨true,1150⟩⟩, ⟨⟨false,7061⟩,⟨false,7276⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,958160998446⟩,⟨false,958319162834⟩⟩, [
        ⟨⟨false,954235663557⟩,⟨false,954395866605⟩⟩,
        ⟨⟨true,84997116156⟩,⟨true,84964058584⟩⟩, ⟨⟨false,7827007899⟩,⟨false,7833944700⟩⟩,
        ⟨⟨true,744300855⟩,⟨true,743108214⟩⟩, ⟨⟨false,72405960⟩,⟨false,72588965⟩⟩,
        ⟨⟨true,7237233⟩,⟨true,7210902⟩⟩, ⟨⟨false,731305⟩,⟨false,734967⟩⟩,
        ⟨⟨true,75800⟩,⟨true,75276⟩⟩, ⟨⟨false,7833⟩,⟨false,7930⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958160998446⟩,⟨false,958319162834⟩⟩,
        ⟨⟨true,85370071827⟩,⟨true,85336616596⟩⟩, ⟨⟨false,7863313430⟩,⟨false,7870320239⟩⟩,
        ⟨⟨true,747927726⟩,⟨true,746724332⟩⟩, ⟨⟨false,72772738⟩,⟨false,72957292⟩⟩,
        ⟨⟨true,7275216⟩,⟨true,7248668⟩⟩, ⟨⟨false,735245⟩,⟨false,738934⟩⟩,
        ⟨⟨true,76219⟩,⟨true,75694⟩⟩, ⟨⟨false,7877⟩,⟨false,7976⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1640033409413⟩,⟨false,1640239446358⟩⟩, [
        ⟨⟨false,1635674678358⟩,⟨false,1635881924852⟩⟩,
        ⟨⟨true,106486502370⟩,⟨true,106434120692⟩⟩, ⟨⟨false,8692806002⟩,⟨false,8702465978⟩⟩,
        ⟨⟨true,783285714⟩,⟨true,781868672⟩⟩, ⟨⟨false,74243853⟩,⟨false,74443917⟩⟩,
        ⟨⟨true,7328875⟩,⟨true,7301270⟩⟩, ⟨⟨false,735846⟩,⟨false,739632⟩⟩,
        ⟨⟨true,76064⟩,⟨true,75491⟩⟩, ⟨⟨false,7826⟩,⟨false,7971⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640033409413⟩,⟨false,1640239446358⟩⟩,
        ⟨⟨true,106878947302⟩,⟨true,106826084860⟩⟩, ⟨⟨false,8730031911⟩,⟨false,8739768712⟩⟩,
        ⟨⟨true,786958373⟩,⟨true,785530064⟩⟩, ⟨⟨false,74612918⟩,⟨false,74814563⟩⟩,
        ⟨⟨true,7366976⟩,⟨true,7339153⟩⟩, ⟨⟨false,739792⟩,⟨false,743605⟩⟩,
        ⟨⟨true,76484⟩,⟨true,75909⟩⟩, ⟨⟨false,7870⟩,⟨false,8017⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2074573464583⟩,⟨false,2074821193924⟩⟩, [
        ⟨⟨false,2070001741828⟩,⟨false,2070250548253⟩⟩,
        ⟨⟨true,95008699494⟩,⟨true,94942927864⟩⟩, ⟨⟨false,9118277440⟩,⟨false,9128812517⟩⟩,
        ⟨⟨true,765230040⟩,⟨true,763735475⟩⟩, ⟨⟨false,75068115⟩,⟨false,75274280⟩⟩,
        ⟨⟨true,7289515⟩,⟨true,7261424⟩⟩, ⟨⟨false,737769⟩,⟨false,741623⟩⟩,
        ⟨⟨true,75986⟩,⟨true,75365⟩⟩, ⟨⟨false,7813⟩,⟨false,8006⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074573464583⟩,⟨false,2074821193924⟩⟩,
        ⟨⟨true,95392076914⟩,⟨true,95325855206⟩⟩, ⟨⟨false,9155916296⟩,⟨false,9166530110⟩⟩,
        ⟨⟨true,768882962⟩,⟨true,767376979⟩⟩, ⟨⟨false,75438153⟩,⟨false,75645912⟩⟩,
        ⟨⟨true,7327566⟩,⟨true,7299259⟩⟩, ⟨⟨false,741717⟩,⟨false,745597⟩⟩,
        ⟨⟨true,76406⟩,⟨true,75783⟩⟩, ⟨⟨false,7857⟩,⟨false,8052⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322553684239⟩,⟨false,2322860729093⟩⟩, [
        ⟨⟨false,2317056877872⟩,⟨false,2317365240434⟩⟩,
        ⟨⟨true,74065555480⟩,⟨true,73989681220⟩⟩, ⟨⟨false,10963677133⟩,⟨false,10975300458⟩⟩,
        ⟨⟨true,596679721⟩,⟨true,595053465⟩⟩, ⟨⟨false,90962147⟩,⟨false,91191641⟩⟩,
        ⟨⟨true,5748503⟩,⟨true,5716699⟩⟩, ⟨⟨false,890727⟩,⟨false,895156⟩⟩,
        ⟨⟨true,60514⟩,⟨true,59786⟩⟩, ⟨⟨false,9386⟩,⟨false,9632⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322553684239⟩,⟨false,2322860729093⟩⟩,
        ⟨⟨true,74364424856⟩,⟨true,74288114080⟩⟩, ⟨⟨false,11009290341⟩,⟨false,11020987773⟩⟩,
        ⟨⟨true,599559594⟩,⟨true,597921267⟩⟩, ⟨⟨false,91408917⟩,⟨false,91640185⟩⟩,
        ⟨⟨true,5778786⟩,⟨true,5746736⟩⟩, ⟨⟨false,895476⟩,⟨false,899933⟩⟩,
        ⟨⟨true,60851⟩,⟨true,60120⟩⟩, ⟨⟨false,9441⟩,⟨false,9686⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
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
        (hz : (⟨⟨false,1065151889408⟩,⟨false,1073741824000⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1065151889408⟩,⟨false,1073741824000⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z33B0
