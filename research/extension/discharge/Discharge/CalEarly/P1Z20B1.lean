import Discharge.CalEarly.P1Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z20B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z20D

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

private def midA : Iv := ⟨⟨false,7174702662247⟩,⟨false,7177964116521⟩⟩
private def halfA : Iv := ⟨⟨false,3664957544936⟩,⟨false,3664997181266⟩⟩
private def midB : Iv := ⟨⟨false,14635060287472⟩,⟨false,14638439396537⟩⟩
private def halfB : Iv := ⟨⟨false,3795400080283⟩,⟨false,3795478098755⟩⟩
private def midDiff : Iv := ⟨⟨true,7460475280018⟩,⟨true,7460357625223⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3705548537328⟩,⟨true,3705486237343⟩⟩,
    ⟨⟨false,128640747451⟩,⟨false,128640838518⟩⟩, ⟨⟨false,431435499⟩,⟨false,431619519⟩⟩,
    ⟨⟨true,20294506⟩,⟨true,20292468⟩⟩, ⟨⟨true,480251⟩,⟨true,480073⟩⟩,
    ⟨⟨false,23935⟩,⟨false,23945⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3705483748662⟩,⟨false,3705551081335⟩⟩,
    ⟨⟨false,129393377306⟩,⟨false,129394078458⟩⟩, ⟨⟨false,816031942⟩,⟨false,816191320⟩⟩,
    ⟨⟨true,15744251⟩,⟨true,15742580⟩⟩, ⟨⟨true,771911⟩,⟨true,771802⟩⟩,
    ⟨⟨false,15034⟩,⟨false,15040⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,930168461366⟩,⟨false,930467818779⟩⟩, [
        ⟨⟨false,926361606264⟩,⟨false,926666191150⟩⟩,
        ⟨⟨true,82482461733⟩,⟨true,82395090769⟩⟩, ⟨⟨false,7583166175⟩,⟨false,7598640765⟩⟩,
        ⟨⟨true,721681875⟩,⟨true,719368431⟩⟩, ⟨⟨false,70044522⟩,⟨false,70365053⟩⟩,
        ⟨⟨true,7014449⟩,⟨true,6971753⟩⟩, ⟨⟨false,706719⟩,⟨false,712303⟩⟩,
        ⟨⟨true,73463⟩,⟨true,72720⟩⟩, ⟨⟨false,7564⟩,⟨false,7686⟩⟩, ⟨⟨true,829⟩,⟨true,777⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,930168461366⟩,⟨false,930467818779⟩⟩,
        ⟨⟨true,82843731017⟩,⟨true,82756097552⟩⟩, ⟨⟨false,7618320943⟩,⟨false,7633868415⟩⟩,
        ⟨⟨true,725193844⟩,⟨true,722867862⟩⟩, ⟨⟨false,70399299⟩,⟨false,70721693⟩⟩,
        ⟨⟨true,7051228⟩,⟨true,7008268⟩⟩, ⟨⟨false,710525⟩,⟨false,716143⟩⟩,
        ⟨⟨true,73871⟩,⟨true,73121⟩⟩, ⟨⟨false,7607⟩,⟨false,7730⟩⟩, ⟨⟨true,833⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1604978578079⟩,⟨false,1605358236636⟩⟩, [
        ⟨⟨false,1600743885869⟩,⟨false,1601129238920⟩⟩,
        ⟨⟨true,103708311656⟩,⟨true,103569785120⟩⟩, ⟨⟨false,8435579290⟩,⟨false,8455733006⟩⟩,
        ⟨⟨true,760141481⟩,⟨true,757487215⟩⟩, ⟨⟨false,71850524⟩,⟨false,72194969⟩⟩,
        ⟨⟨true,7104866⟩,⟨true,7060498⟩⟩, ⟨⟨false,711177⟩,⟨false,716908⟩⟩,
        ⟨⟨true,73724⟩,⟨true,72932⟩⟩, ⟨⟨false,7557⟩,⟨false,7727⟩⟩, ⟨⟨true,861⟩,⟨true,761⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1604978578079⟩,⟨false,1605358236636⟩⟩,
        ⟨⟨true,104088767926⟩,⟨true,103949916438⟩⟩, ⟨⟨false,8471640253⟩,⟨false,8491873545⟩⟩,
        ⟨⟨true,763698541⟩,⟨true,761031192⟩⟩, ⟨⟨false,72207548⟩,⟨false,72553893⟩⟩,
        ⟨⟨true,7141764⟩,⟨true,7097126⟩⟩, ⟨⟨false,714988⟩,⟨false,720754⟩⟩,
        ⟨⟨true,74132⟩,⟨true,73333⟩⟩, ⟨⟨false,7600⟩,⟨false,7771⟩⟩, ⟨⟨true,865⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2043449340844⟩,⟨false,2043888764100⟩⟩, [
        ⟨⟨false,2038998461472⟩,⟨false,2039443959080⟩⟩,
        ⟨⟨true,92100215556⟩,⟨true,91927429247⟩⟩, ⟨⟨false,8866363354⟩,⟨false,8888518069⟩⟩,
        ⟨⟨true,741853284⟩,⟨true,739058550⟩⟩, ⟨⟨false,72685407⟩,⟨false,73039545⟩⟩,
        ⟨⟨true,7065009⟩,⟨true,7019947⟩⟩, ⟨⟨false,713122⟩,⟨false,718936⟩⟩,
        ⟨⟨true,73645⟩,⟨true,72804⟩⟩, ⟨⟨false,7544⟩,⟨false,7762⟩⟩, ⟨⟨true,877⟩,⟨true,729⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2043449340844⟩,⟨false,2043888764100⟩⟩,
        ⟨⟨true,92471467288⟩,⟨true,92298396657⟩⟩, ⟨⟨false,8902843430⟩,⟨false,8925079716⟩⟩,
        ⟨⟨true,745390317⟩,⟨true,742582324⟩⟩, ⟨⟨false,73043418⟩,⟨false,73399470⟩⟩,
        ⟨⟨true,7101856⟩,⟨true,7056525⟩⟩, ⟨⟨false,716936⟩,⟨false,722784⟩⟩,
        ⟨⟨true,74053⟩,⟨true,73205⟩⟩, ⟨⟨false,7587⟩,⟨false,7806⟩⟩, ⟨⟨true,881⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2298622791789⟩,⟨false,2299158977623⟩⟩, [
        ⟨⟨false,2293218087393⟩,⟨false,2293761429609⟩⟩,
        ⟨⟨true,70539065768⟩,⟨true,70340782766⟩⟩, ⟨⟨false,10767120454⟩,⟨false,10792678726⟩⟩,
        ⟨⟨true,568179119⟩,⟨true,564954727⟩⟩, ⟨⟨false,89067396⟩,⟨false,89480845⟩⟩,
        ⟨⟨true,5476398⟩,⟨true,5423393⟩⟩, ⟨⟨false,870818⟩,⟨false,877697⟩⟩,
        ⟨⟨true,57694⟩,⟨true,56690⟩⟩, ⟨⟨false,9167⟩,⟨false,9440⟩⟩, ⟨⟨true,730⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2298622791789⟩,⟨false,2299158977623⟩⟩,
        ⟨⟨true,70823151286⟩,⟨true,70624628683⟩⟩, ⟨⟨false,10811827928⟩,⟨false,10837464236⟩⟩,
        ⟨⟨true,570918453⟩,⟨true,567679601⟩⟩, ⟨⟨false,89504586⟩,⟨false,89920234⟩⟩,
        ⟨⟨true,5505227⟩,⟨true,5451915⟩⟩, ⟨⟨false,875456⟩,⟨false,882375⟩⟩,
        ⟨⟨true,58019⟩,⟨true,57002⟩⟩, ⟨⟨false,9220⟩,⟨false,9494⟩⟩, ⟨⟨true,734⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1941774147997⟩,⟨false,1942751189013⟩⟩, [
        ⟨⟨false,1933383349053⟩,⟨false,1934360494917⟩⟩,
        ⟨⟨true,177257975291⟩,⟨true,176992631743⟩⟩,
        ⟨⟨false,16718473390⟩,⟨false,16763569915⟩⟩, ⟨⟨true,1629321836⟩,⟨true,1622693761⟩⟩,
        ⟨⟨false,161164961⟩,⟨false,162076726⟩⟩, ⟨⟨true,16438163⟩,⟨true,16317050⟩⟩,
        ⟨⟨false,1678452⟩,⟨false,1694241⟩⟩, ⟨⟨true,176979⟩,⟨true,174926⟩⟩,
        ⟨⟨false,18414⟩,⟨false,18707⟩⟩, ⟨⟨true,2013⟩,⟨true,1937⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1941774147997⟩,⟨false,1942751189013⟩⟩,
        ⟨⟨true,178073588617⟩,⟨true,177807126869⟩⟩,
        ⟨⟨false,16799376880⟩,⟨false,16844709461⟩⟩, ⟨⟨true,1637551626⟩,⟨true,1630885629⟩⟩,
        ⟨⟨false,162007709⟩,⟨false,162924970⟩⟩, ⟨⟨true,16526760⟩,⟨true,16404901⟩⟩,
        ⟨⟨false,1687712⟩,⟨false,1703596⟩⟩, ⟨⟨true,177974⟩,⟨true,175907⟩⟩,
        ⟨⟨false,18520⟩,⟨false,18817⟩⟩, ⟨⟨true,2026⟩,⟨true,1949⟩⟩,
        ⟨⟨false,189⟩,⟨false,240⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2821271918677⟩,⟨false,2822545494740⟩⟩, [
        ⟨⟨false,2812249513223⟩,⟨false,2813523011780⟩⟩,
        ⟨⟨true,207294541407⟩,⟨true,206934815962⟩⟩,
        ⟨⟨false,17977034780⟩,⟨false,18030386027⟩⟩, ⟨⟨true,1687859143⟩,⟨true,1680624648⟩⟩,
        ⟨⟨false,163970287⟩,⟨false,164924845⟩⟩, ⟨⟨true,16581480⟩,⟨true,16457383⟩⟩,
        ⟨⟨false,1685618⟩,⟨false,1701646⟩⟩, ⟨⟨true,177389⟩,⟨true,175281⟩⟩,
        ⟨⟨false,18415⟩,⟨false,18756⟩⟩, ⟨⟨true,2045⟩,⟨true,1921⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2821271918677⟩,⟨false,2822545494740⟩⟩,
        ⟨⟨true,208139351027⟩,⟨true,207778384236⟩⟩,
        ⟨⟨false,18059346373⟩,⟨false,18112946007⟩⟩, ⟨⟨true,1696160384⟩,⟨true,1688886984⟩⟩,
        ⟨⟨false,164816643⟩,⟨false,165776767⟩⟩, ⟨⟨true,16670270⟩,⟨true,16545423⟩⟩,
        ⟨⟨false,1694889⟩,⟨false,1711008⟩⟩, ⟨⟨true,178386⟩,⟨true,176263⟩⟩,
        ⟨⟨false,18521⟩,⟨false,18866⟩⟩, ⟨⟨true,2058⟩,⟨true,1933⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3175243262673⟩,⟨false,3176649889244⟩⟩, [
        ⟨⟨false,3166068764907⟩,⟨false,3167475745268⟩⟩,
        ⟨⟨true,198778031596⟩,⟨true,198383824115⟩⟩,
        ⟨⟨false,18279852528⟩,⟨false,18334791208⟩⟩, ⟨⟨true,1675311188⟩,⟨true,1667979128⟩⟩,
        ⟨⟨false,164534634⟩,⟨false,165495788⟩⟩, ⟨⟨true,16554796⟩,⟨true,16430224⟩⟩,
        ⟨⟨false,1686908⟩,⟨false,1703003⟩⟩, ⟨⟨true,177343⟩,⟨true,175186⟩⟩,
        ⟨⟨false,18400⟩,⟨false,18789⟩⟩, ⟨⟨true,2061⟩,⟨true,1889⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3175243262673⟩,⟨false,3176649889244⟩⟩,
        ⟨⟨true,199616526747⟩,⟨true,199221103423⟩⟩,
        ⟨⟨false,18362448343⟩,⟨false,18417634937⟩⟩, ⟨⟨true,1683599007⟩,⟨true,1676227950⟩⟩,
        ⟨⟨false,165381648⟩,⟨false,166348374⟩⟩, ⟨⟨true,16643551⟩,⟨true,16518231⟩⟩,
        ⟨⟨false,1696180⟩,⟨false,1712368⟩⟩, ⟨⟨true,178340⟩,⟨true,176168⟩⟩,
        ⟨⟨false,18506⟩,⟨false,18899⟩⟩, ⟨⟨true,2074⟩,⟨true,1901⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3301826939619⟩,⟨false,3303321227696⟩⟩, [
        ⟨⟨false,3292198267624⟩,⟨false,3293693565305⟩⟩,
        ⟨⟨true,188304419213⟩,⟨true,187896661651⟩⟩,
        ⟨⟨false,19184655916⟩,⟨false,19241587054⟩⟩, ⟨⟨true,1594103258⟩,⟨true,1586539758⟩⟩,
        ⟨⟨false,172081847⟩,⟨false,173070763⟩⟩, ⟨⟨true,15831498⟩,⟨true,15703313⟩⟩,
        ⟨⟨false,1758078⟩,⟨false,1774668⟩⟩, ⟨⟨true,170196⟩,⟨true,167946⟩⟩,
        ⟨⟨false,19113⟩,⟨false,19554⟩⟩, ⟨⟨true,2007⟩,⟨true,1787⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3301826939619⟩,⟨false,3303321227696⟩⟩,
        ⟨⟨true,189102155636⟩,⟨true,188693194520⟩⟩,
        ⟨⟨false,19271041141⟩,⟨false,19328220344⟩⟩, ⟨⟨true,1602027698⟩,⟨true,1594425050⟩⟩,
        ⟨⟨false,172964621⟩,⟨false,173959190⟩⟩, ⟨⟨true,15916655⟩,⟨true,15787702⟩⟩,
        ⟨⟨false,1767716⟩,⟨false,1784405⟩⟩, ⟨⟨true,171151⟩,⟨true,168889⟩⟩,
        ⟨⟨false,19222⟩,⟨false,19668⟩⟩, ⟨⟨true,2020⟩,⟨true,1799⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,601295421440⟩,⟨true,584115552256⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,601295421440⟩,⟨true,584115552256⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z20B1
