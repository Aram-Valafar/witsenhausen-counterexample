import Discharge.CalEarly.P0Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z10B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z10D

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

private def midA : Iv := ⟨⟨true,77309411328⟩,⟨true,64424509440⟩⟩
private def halfA : Iv := ⟨⟨false,3622481517393⟩,⟨false,3622483028631⟩⟩
private def midB : Iv := ⟨⟨false,7210552428614⟩,⟨false,7223596514304⟩⟩
private def halfB : Iv := ⟨⟨false,3665380322548⟩,⟨false,3665537995114⟩⟩
private def midDiff : Iv := ⟨⟨true,7288021023744⟩,⟨true,7287861839942⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610468529481⟩,⟨true,3610381890624⟩⟩,
    ⟨⟨false,128620100454⟩,⟨false,128620102461⟩⟩, ⟨⟨true,4805928⟩,⟨true,4004932⟩⟩,
    ⟨⟨true,22856981⟩,⟨true,22856871⟩⟩, ⟨⟨false,4839⟩,⟨false,5809⟩⟩,
    ⟨⟨false,30109⟩,⟨false,30112⟩⟩, ⟨⟨true,8⟩,⟨true,5⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610378809481⟩,⟨false,3610471918557⟩⟩,
    ⟨⟨false,128641639696⟩,⟨false,128641996740⟩⟩, ⟨⟨false,433458951⟩,⟨false,434194395⟩⟩,
    ⟨⟨true,20272463⟩,⟨true,20264355⟩⟩, ⟨⟨true,482660⟩,⟨true,481967⟩⟩,
    ⟨⟨false,23872⟩,⟨false,23894⟩⟩, ⟨⟨false,527⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,481573821144⟩,⟨false,482139691427⟩⟩, [
        ⟨⟨false,479690192768⟩,⟨false,480257271009⟩⟩,
        ⟨⟨true,41742174655⟩,⟨true,41649941149⟩⟩, ⟨⟨false,3751793876⟩,⟨false,3763492007⟩⟩,
        ⟨⟨true,350870382⟩,⟨true,349327597⟩⟩, ⟨⟨false,33485206⟩,⟨false,33682588⟩⟩,
        ⟨⟨true,3315253⟩,⟨true,3290380⟩⟩, ⟨⟨false,330110⟩,⟨false,333238⟩⟩,
        ⟨⟨true,34097⟩,⟨true,33684⟩⟩, ⟨⟨false,3470⟩,⟨false,3556⟩⟩, ⟨⟨true,395⟩,⟨true,342⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,481573821144⟩,⟨false,482139691427⟩⟩,
        ⟨⟨true,41917623877⟩,⟨true,41825417401⟩⟩, ⟨⟨false,3768607608⟩,⟨false,3780345158⟩⟩,
        ⟨⟨true,352529334⟩,⟨true,350979939⟩⟩, ⟨⟨false,33651012⟩,⟨false,33849337⟩⟩,
        ⟨⟨true,3332307⟩,⟨true,3307311⟩⟩, ⟨⟨false,331862⟩,⟨false,335007⟩⟩,
        ⟨⟨true,34283⟩,⟨true,33867⟩⟩, ⟨⟨false,3489⟩,⟨false,3575⟩⟩, ⟨⟨true,396⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1020306136653⟩,⟨false,1021096432176⟩⟩, [
        ⟨⟨false,1018120047596⟩,⟨false,1018913164589⟩⟩,
        ⟨⟨true,57345141864⟩,⟨true,57200244316⟩⟩, ⟨⟨false,4352834793⟩,⟨false,4368454940⟩⟩,
        ⟨⟨true,377316911⟩,⟨true,375509233⟩⟩, ⟨⟨false,34702204⟩,⟨false,34917293⟩⟩,
        ⟨⟨true,3375367⟩,⟨true,3349285⟩⟩, ⟨⟨false,333025⟩,⟨false,336271⟩⟩,
        ⟨⟨true,34277⟩,⟨true,33815⟩⟩, ⟨⟨false,3459⟩,⟨false,3594⟩⟩, ⟨⟨true,427⟩,⟨true,326⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1020306136653⟩,⟨false,1021096432176⟩⟩,
        ⟨⟨true,57533721434⟩,⟨true,57388919065⟩⟩, ⟨⟨false,4370259897⟩,⟨false,4385923301⟩⟩,
        ⟨⟨true,379005797⟩,⟨true,377191190⟩⟩, ⟨⟨false,34869485⟩,⟨false,35085543⟩⟩,
        ⟨⟨true,3392499⟩,⟨true,3366292⟩⟩, ⟨⟨false,334782⟩,⟨false,338043⟩⟩,
        ⟨⟨true,34463⟩,⟨true,33998⟩⟩, ⟨⟨false,3478⟩,⟨false,3613⟩⟩, ⟨⟨true,428⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1561310457717⟩,⟨false,1562326562119⟩⟩, [
        ⟨⟨false,1558818650307⟩,⟨false,1559839204905⟩⟩,
        ⟨⟨true,41660793049⟩,⟨true,41463138744⟩⟩, ⟨⟨false,4960352488⟩,⟨false,4979932511⟩⟩,
        ⟨⟨true,350804150⟩,⟨true,348728497⟩⟩, ⟨⟨false,35936701⟩,⟨false,36169730⟩⟩,
        ⟨⟨true,3315516⟩,⟨true,3288208⟩⟩, ⟨⟨false,335993⟩,⟨false,339356⟩⟩,
        ⟨⟨true,34145⟩,⟨true,33632⟩⟩, ⟨⟨false,3449⟩,⟨false,3632⟩⟩, ⟨⟨true,443⟩,⟨true,294⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1561310457717⟩,⟨false,1562326562119⟩⟩,
        ⟨⟨true,41836007256⟩,⟨true,41638517111⟩⟩, ⟨⟨false,4978397748⟩,⟨false,4998024929⟩⟩,
        ⟨⟨true,352462948⟩,⟨true,350380038⟩⟩, ⟨⟨false,36105484⟩,⟨false,36339506⟩⟩,
        ⟨⟨true,3332571⟩,⟨true,3305137⟩⟩, ⟨⟨false,337754⟩,⟨false,341132⟩⟩,
        ⟨⟨true,34331⟩,⟨true,33814⟩⟩, ⟨⟨false,3468⟩,⟨false,3651⟩⟩, ⟨⟨true,444⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049003132193⟩,⟨false,2050592979408⟩⟩, [
        ⟨⟨false,2044598763408⟩,⟨false,2046194292259⟩⟩,
        ⟨⟨false,575610687⟩,⟨false,866643749⟩⟩, ⟨⟨false,8769745384⟩,⟨false,8801214691⟩⟩,
        ⟨⟨false,4294235⟩,⟨false,7939546⟩⟩, ⟨⟨false,70010882⟩,⟨false,70444899⟩⟩,
        ⟨⟨false,35984⟩,⟨false,88631⟩⟩, ⟨⟨false,672534⟩,⟨false,679091⟩⟩,
        ⟨⟨false,220⟩,⟨false,1162⟩⟩, ⟨⟨false,6994⟩,⟨false,7261⟩⟩, ⟨⟨true,92⟩,⟨false,108⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049003132193⟩,⟨false,2050592979408⟩⟩,
        ⟨⟨false,578773246⟩,⟨false,869613676⟩⟩, ⟨⟨false,8804899562⟩,⟨false,8836457468⟩⟩,
        ⟨⟨false,4318476⟩,⟨false,7977787⟩⟩, ⟨⟨false,70348703⟩,⟨false,70784677⟩⟩,
        ⟨⟨false,36201⟩,⟨false,89107⟩⟩, ⟨⟨false,676086⟩,⟨false,682675⟩⟩,
        ⟨⟨false,225⟩,⟨false,1170⟩⟩, ⟨⟨false,7034⟩,⟨false,7302⟩⟩, ⟨⟨true,92⟩,⟨false,108⟩⟩,
        ⟨⟨false,5⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,933290421877⟩,⟨false,934454123907⟩⟩, [
        ⟨⟨false,929467839397⟩,⟨false,930635383654⟩⟩,
        ⟨⟨true,82871866347⟩,⟨true,82678164319⟩⟩, ⟨⟨false,7609762537⟩,⟨false,7637573495⟩⟩,
        ⟨⟨true,725646175⟩,⟨true,721933372⟩⟩, ⟨⟨false,70297366⟩,⟨false,70775509⟩⟩,
        ⟨⟨true,7057583⟩,⟨true,6997132⟩⟩, ⟨⟨false,709303⟩,⟨false,716896⟩⟩,
        ⟨⟨true,73955⟩,⟨true,72988⟩⟩, ⟨⟨false,7589⟩,⟨false,7741⟩⟩, ⟨⟨true,836⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,933290421877⟩,⟨false,934454123907⟩⟩,
        ⟨⟨true,83234902368⟩,⟨true,83040676502⟩⟩, ⟨⟨false,7645064955⟩,⟨false,7672985916⟩⟩,
        ⟨⟨true,729177709⟩,⟨true,725447569⟩⟩, ⟨⟨false,70653645⟩,⟨false,71134249⟩⟩,
        ⟨⟨true,7094588⟩,⟨true,7033801⟩⟩, ⟨⟨false,713129⟩,⟨false,720760⟩⟩,
        ⟨⟨true,74369⟩,⟨true,73387⟩⟩, ⟨⟨false,7632⟩,⟨false,7783⟩⟩, ⟨⟨true,838⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1608894738113⟩,⟨false,1610357447232⟩⟩, [
        ⟨⟨false,1604643050604⟩,⟨false,1606110424120⟩⟩,
        ⟨⟨true,104157030864⟩,⟨true,103883921497⟩⟩, ⟨⟨false,8463544764⟩,⟨false,8497656845⟩⟩,
        ⟨⟨true,764262927⟩,⟨true,760115995⟩⟩, ⟨⟨false,72106451⟩,⟨false,72613908⟩⟩,
        ⟨⟨true,7148467⟩,⟨true,7086028⟩⟩, ⟨⟨false,713768⟩,⟨false,721527⟩⟩,
        ⟨⟨true,74217⟩,⟨true,73200⟩⟩, ⟨⟨false,7582⟩,⟨false,7782⟩⟩, ⟨⟨true,868⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1608894738113⟩,⟨false,1610357447232⟩⟩,
        ⟨⟨true,104539307879⟩,⟨true,104265614657⟩⟩, ⟨⟨false,8499756022⟩,⟨false,8533985293⟩⟩,
        ⟨⟨true,767839735⟩,⟨true,763674860⟩⟩, ⟨⟨false,72464980⟩,⟨false,72974947⟩⟩,
        ⟨⟨true,7185590⟩,⟨true,7122814⟩⟩, ⟨⟨false,717599⟩,⟨false,725398⟩⟩,
        ⟨⟨true,74632⟩,⟨true,73600⟩⟩, ⟨⟨false,7625⟩,⟨false,7824⟩⟩, ⟨⟨true,870⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2046793153519⟩,⟨false,2048438602461⟩⟩, [
        ⟨⟨false,2042325704580⟩,⟨false,2043976432292⟩⟩,
        ⟨⟨true,92581793340⟩,⟨true,92257399915⟩⟩, ⟨⟨false,8892819018⟩,⟨false,8929781907⟩⟩,
        ⟨⟨true,746049596⟩,⟨true,741716887⟩⟩, ⟨⟨false,72937464⟩,⟨false,73457098⟩⟩,
        ⟨⟨true,7108816⟩,⟨true,7045546⟩⟩, ⟨⟨false,715703⟩,⟨false,723551⟩⟩,
        ⟨⟨true,74139⟩,⟨true,73072⟩⟩, ⟨⟨false,7569⟩,⟨false,7817⟩⟩, ⟨⟨true,884⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2046793153519⟩,⟨false,2048438602461⟩⟩,
        ⟨⟨true,92954891160⟩,⟨true,92629956138⟩⟩, ⟨⟨false,8929447973⟩,⟨false,8966530248⟩⟩,
        ⟨⟨true,749606457⟩,⟨true,745255607⟩⟩, ⟨⟨false,73296973⟩,⟨false,73819133⟩⟩,
        ⟨⟨true,7145889⟩,⟨true,7082281⟩⟩, ⟨⟨false,719535⟩,⟨false,727426⟩⟩,
        ⟨⟨true,74554⟩,⟨true,73472⟩⟩, ⟨⟨false,7612⟩,⟨false,7859⟩⟩, ⟨⟨true,886⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2300911573160⟩,⟨false,2302879691245⟩⟩, [
        ⟨⟨false,2295494451225⟩,⟨false,2297468629401⟩⟩,
        ⟨⟨true,71119405490⟩,⟨true,70742511561⟩⟩, ⟨⟨false,10784078982⟩,⟨false,10827474751⟩⟩,
        ⟨⟨true,573309342⟩,⟨true,568215508⟩⟩, ⟨⟨false,89225637⟩,⟨false,89840686⟩⟩,
        ⟨⟨true,5529813⟩,⟨true,5454655⟩⟩, ⟨⟨false,872398⟩,⟨false,881745⟩⟩,
        ⟨⟨true,58292⟩,⟨true,57016⟩⟩, ⟨⟨false,9182⟩,⟨false,9492⟩⟩, ⟨⟨true,738⟩,⟨true,537⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2300911573160⟩,⟨false,2302879691245⟩⟩,
        ⟨⟨true,71405751850⟩,⟨true,71028301894⟩⟩, ⟨⟨false,10828893155⟩,⟨false,10872413137⟩⟩,
        ⟨⟨true,576072858⟩,⟨true,570958637⟩⟩, ⟨⟨false,89663871⟩,⟨false,90281849⟩⟩,
        ⟨⟨true,5558917⟩,⟨true,5483363⟩⟩, ⟨⟨false,877050⟩,⟨false,886447⟩⟩,
        ⟨⟨true,58622⟩,⟨true,57329⟩⟩, ⟨⟨false,9232⟩,⟨false,9541⟩⟩, ⟨⟨true,739⟩,⟨true,540⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,412316860416⟩,⟨true,343597383680⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,412316860416⟩,⟨true,343597383680⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z10B0
