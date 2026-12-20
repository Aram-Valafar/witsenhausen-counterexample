import Discharge.CalEarly.P1Z60D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z60B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z60D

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

private def midA : Iv := ⟨⟨false,7398029860249⟩,⟨false,7399660574403⟩⟩
private def halfA : Iv := ⟨⟨false,3667631087903⟩,⟨false,3667650899524⟩⟩
private def midB : Iv := ⟨⟨false,14866366641450⟩,⟨false,14868056170364⟩⟩
private def halfB : Iv := ⟨⟨false,3800705693292⟩,⟨false,3800744696441⟩⟩
private def midDiff : Iv := ⟨⟨true,7468395595962⟩,⟨true,7468336781198⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709826905900⟩,⟨true,3709793875806⟩⟩,
    ⟨⟨false,128646636696⟩,⟨false,128646682179⟩⟩, ⟨⟨false,444011707⟩,⟨false,444103717⟩⟩,
    ⟨⟨true,20156342⟩,⟨true,20155320⟩⟩, ⟨⟨true,491867⟩,⟨true,491774⟩⟩,
    ⟨⟨false,23625⟩,⟨false,23633⟩⟩, ⟨⟨false,537⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709794525395⟩,⟨false,3709826270140⟩⟩,
    ⟨⟨false,129440515410⟩,⟨false,129440865851⟩⟩, ⟨⟨false,826932791⟩,⟨false,827012481⟩⟩,
    ⟨⟨true,15631652⟩,⟨true,15630813⟩⟩, ⟨⟨true,778916⟩,⟨true,778858⟩⟩,
    ⟨⟨false,14846⟩,⟨false,14851⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,949836611498⟩,⟨false,949994012103⟩⟩, [
        ⟨⟨false,945946038829⟩,⟨false,946107206555⟩⟩,
        ⟨⟨true,84250204958⟩,⟨true,84199168011⟩⟩, ⟨⟨false,7754331236⟩,⟨false,7764455444⟩⟩,
        ⟨⟨true,737656825⟩,⟨true,736026129⟩⟩, ⟨⟨false,71700905⟩,⟨false,71939060⟩⟩,
        ⟨⟨true,7172453⟩,⟨true,7139447⟩⟩, ⟨⟨false,723951⟩,⟨false,728414⟩⟩,
        ⟨⟨true,75130⟩,⟨true,74508⟩⟩, ⟨⟨false,7752⟩,⟨false,7861⟩⟩, ⟨⟨true,851⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,949836611498⟩,⟨false,949994012103⟩⟩,
        ⟨⟨true,84619679553⟩,⟨true,84568326883⟩⟩, ⟨⟨false,7790297636⟩,⟨false,7800490881⟩⟩,
        ⟨⟨true,741249827⟩,⟨true,739607814⟩⟩, ⟨⟨false,72064140⟩,⟨false,72303962⟩⟩,
        ⟨⟨true,7210084⟩,⟨true,7176844⟩⟩, ⟨⟨false,727850⟩,⟨false,732343⟩⟩,
        ⟨⟨true,75544⟩,⟨true,74921⟩⟩, ⟨⟨false,7796⟩,⟨false,7907⟩⟩, ⟨⟨true,855⟩,⟨true,803⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1629621382210⟩,⟨false,1629825432974⟩⟩, [
        ⟨⟨false,1625298985397⟩,⟨false,1625506412723⟩⟩,
        ⟨⟨true,105664812906⟩,⟨true,105581449597⟩⟩, ⟨⟨false,8616141995⟩,⟨false,8629802968⟩⟩,
        ⟨⟨true,776499090⟩,⟨true,774595016⟩⟩, ⟨⟨false,73529262⟩,⟨false,73787378⟩⟩,
        ⟨⟨true,7263779⟩,⟨true,7229328⟩⟩, ⟨⟨false,728466⟩,⟨false,733066⟩⟩,
        ⟨⟨true,75393⟩,⟨true,74722⟩⟩, ⟨⟨false,7745⟩,⟨false,7902⟩⟩, ⟨⟨true,883⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1629621382210⟩,⟨false,1629825432974⟩⟩,
        ⟨⟨true,106053688657⟩,⟨true,105969935526⟩⟩, ⟨⟨false,8653024749⟩,⟨false,8666761532⟩⟩,
        ⟨⟨true,780137689⟩,⟨true,778221764⟩⟩, ⟨⟨false,73894766⟩,⟨false,74154592⟩⟩,
        ⟨⟨true,7301528⟩,⟨true,7266843⟩⟩, ⟨⟨false,732370⟩,⟨false,737000⟩⟩,
        ⟨⟨true,75807⟩,⟨true,75135⟩⟩, ⟨⟨false,7789⟩,⟨false,7948⟩⟩, ⟨⟨true,887⟩,⟨true,787⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2065318930702⟩,⟨false,2065563945800⟩⟩, [
        ⟨⟨false,2060782596284⟩,⟨false,2061031077445⟩⟩,
        ⟨⟨true,94150963476⟩,⟨true,94045764143⟩⟩, ⟨⟨false,9043054976⟩,⟨false,9058045943⟩⟩,
        ⟨⟨true,758381772⟩,⟨true,756374703⟩⟩, ⟨⟨false,74356267⟩,⟨false,74621939⟩⟩,
        ⟨⟨true,7224295⟩,⟨true,7189274⟩⟩, ⟨⟨false,730393⟩,⟨false,735069⟩⟩,
        ⟨⟨true,75315⟩,⟨true,74596⟩⟩, ⟨⟨false,7732⟩,⟨false,7937⟩⟩, ⟨⟨true,899⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2065318930702⟩,⟨false,2065563945800⟩⟩,
        ⟨⟨true,94530732323⟩,⟨true,94425178227⟩⟩, ⟨⟨false,9080352405⟩,⟨false,9095421105⟩⟩,
        ⟨⟨true,762000555⟩,⟨true,759981474⟩⟩, ⟨⟨false,74722744⟩,⟨false,74990142⟩⟩,
        ⟨⟨true,7261994⟩,⟨true,7226741⟩⟩, ⟨⟨false,734299⟩,⟨false,739005⟩⟩,
        ⟨⟨true,75729⟩,⟨true,75008⟩⟩, ⟨⟨false,7776⟩,⟨false,7983⟩⟩, ⟨⟨true,903⟩,⟨true,755⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2315404665613⟩,⟨false,2315708868408⟩⟩, [
        ⟨⟨false,2309934829655⟩,⟨false,2310243150039⟩⟩,
        ⟨⟨true,73028280995⟩,⟨true,72908019128⟩⟩, ⟨⟨false,10904428331⟩,⟨false,10921337178⟩⟩,
        ⟨⟨true,588362006⟩,⟨true,586112667⟩⟩, ⟨⟨false,90389443⟩,⟨false,90692020⟩⟩,
        ⟨⟨true,5669786⟩,⟨true,5629437⟩⟩, ⟨⟨false,884686⟩,⟨false,890125⟩⟩,
        ⟨⟨true,59709⟩,⟨true,58861⟩⟩, ⟨⟨false,9320⟩,⟨false,9579⟩⟩, ⟨⟨true,756⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2315404665613⟩,⟨false,2315708868408⟩⟩,
        ⟨⟨true,73322768356⟩,⟨true,73202183880⟩⟩, ⟨⟨false,10949773291⟩,⟨false,10966755164⟩⟩,
        ⟨⟨true,591200648⟩,⟨true,588938482⟩⟩, ⟨⟨false,90833348⟩,⟨false,91137872⟩⟩,
        ⟨⟨true,5699647⟩,⟨true,5659030⟩⟩, ⟨⟨false,889401⟩,⟨false,894876⟩⟩,
        ⟨⟨true,60039⟩,⟨true,59188⟩⟩, ⟨⟨false,9373⟩,⟨false,9634⟩⟩, ⟨⟨true,758⟩,⟨true,562⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1989518668826⟩,⟨false,1990176904353⟩⟩, [
        ⟨⟨false,1980903789665⟩,⟨false,1981557682781⟩⟩,
        ⟨⟨true,181779537242⟩,⟨true,181603991355⟩⟩,
        ⟨⟨false,17176745410⟩,⟨false,17208158215⟩⟩, ⟨⟨true,1674017696⟩,⟨true,1669183774⟩⟩,
        ⟨⟨false,165964365⟩,⟨false,166654778⟩⟩, ⟨⟨true,16914432⟩,⟨true,16819843⟩⟩,
        ⟨⟨false,1731777⟩,⟨false,1744434⟩⟩, ⟨⟨true,182327⟩,⟨true,180633⟩⟩,
        ⟨⟨false,19032⟩,⟨false,19285⟩⟩, ⟨⟨true,2076⟩,⟨true,2006⟩⟩,
        ⟨⟨false,194⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1989518668826⟩,⟨false,1990176904353⟩⟩,
        ⟨⟨true,182618092070⟩,⟨true,182441261362⟩⟩,
        ⟨⟨false,17260003669⟩,⟨false,17291644813⟩⟩, ⟨⟨true,1682491418⟩,⟨true,1677622639⟩⟩,
        ⟨⟨false,166833340⟩,⟨false,167528708⟩⟩, ⟨⟨true,17005770⟩,⟨true,16910501⟩⟩,
        ⟨⟨false,1741337⟩,⟨false,1754087⟩⟩, ⟨⟨true,183358⟩,⟨true,181649⟩⟩,
        ⟨⟨false,19142⟩,⟨false,19394⟩⟩, ⟨⟨true,2088⟩,⟨true,2019⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2876935232641⟩,⟨false,2877842354575⟩⟩, [
        ⟨⟨false,2867680419527⟩,⟨false,2868582064935⟩⟩,
        ⟨⟨true,212164841636⟩,⟨true,211924553639⟩⟩,
        ⟨⟨false,18453873689⟩,⟨false,18491596982⟩⟩, ⟨⟨true,1733386165⟩,⟨true,1728065264⟩⟩,
        ⟨⟨false,168819753⟩,⟨false,169545795⟩⟩, ⟨⟨true,17060014⟩,⟨true,16962866⟩⟩,
        ⟨⟨false,1739091⟩,⟨false,1751958⟩⟩, ⟨⟨true,182744⟩,⟨true,180997⟩⟩,
        ⟨⟨false,19033⟩,⟨false,19334⟩⟩, ⟨⟨true,2108⟩,⟨true,1990⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2876935232641⟩,⟨false,2877842354575⟩⟩,
        ⟨⟨true,213033049032⟩,⟨true,212791332115⟩⟩,
        ⟨⟨false,18538563252⟩,⟨false,18576527329⟩⟩, ⟨⟨true,1741932565⟩,⟨true,1736575851⟩⟩,
        ⟨⟨false,169692406⟩,⟨false,170423467⟩⟩, ⟨⟨true,17151548⟩,⟨true,17053717⟩⟩,
        ⟨⟨false,1748660⟩,⟨false,1761621⟩⟩, ⟨⟨true,183775⟩,⟨true,182014⟩⟩,
        ⟨⟨false,19143⟩,⟨false,19443⟩⟩, ⟨⟨true,2120⟩,⟨true,2003⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3228563165156⟩,⟨false,3229588902786⟩⟩, [
        ⟨⟨false,3219158177233⟩,⟨false,3220178605967⟩⟩,
        ⟨⟨true,203729838372⟩,⟨true,203467177444⟩⟩,
        ⟨⟨false,18753414980⟩,⟨false,18792139568⟩⟩, ⟨⟨true,1720981735⟩,⟨true,1715595031⟩⟩,
        ⟨⟨false,169377470⟩,⟨false,170108342⟩⟩, ⟨⟨true,17033647⟩,⟨true,16936121⟩⟩,
        ⟨⟨false,1740364⟩,⟨false,1753295⟩⟩, ⟨⟨true,182698⟩,⟨true,180903⟩⟩,
        ⟨⟨false,19018⟩,⟨false,19367⟩⟩, ⟨⟨true,2124⟩,⟨true,1958⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3228563165156⟩,⟨false,3229588902786⟩⟩,
        ⟨⟨true,204591813402⟩,⟨true,204327744319⟩⟩,
        ⟨⟨false,18838385118⟩,⟨false,18877349799⟩⟩, ⟨⟨true,1729514892⟩,⟨true,1724092290⟩⟩,
        ⟨⟨false,170250771⟩,⟨false,170986667⟩⟩, ⟨⟨true,17125148⟩,⟨true,17026940⟩⟩,
        ⟨⟨false,1749936⟩,⟨false,1762958⟩⟩, ⟨⟨true,183729⟩,⟨true,181920⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19476⟩⟩, ⟨⟨true,2136⟩,⟨true,1971⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3352329360775⟩,⟨false,3353421815729⟩⟩, [
        ⟨⟨false,3342481086160⟩,⟨false,3343568619965⟩⟩,
        ⟨⟨true,193494488599⟩,⟨true,193224410684⟩⟩,
        ⟨⟨false,19637193173⟩,⟨false,19677040124⟩⟩, ⟨⟨true,1641695820⟩,⟨true,1636184032⟩⟩,
        ⟨⟨false,176743480⟩,⟨false,177489639⟩⟩, ⟨⟨true,16327893⟩,⟨true,16228191⟩⟩,
        ⟨⟨false,1809799⟩,⟨false,1823056⟩⟩, ⟨⟨true,175726⟩,⟨true,173854⟩⟩,
        ⟨⟨false,19712⟩,⟨false,20111⟩⟩, ⟨⟨true,2072⟩,⟨true,1858⟩⟩,
        ⟨⟨false,149⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3352329360775⟩,⟨false,3353421815729⟩⟩,
        ⟨⟨true,194316698130⟩,⟨true,194045217609⟩⟩,
        ⟨⟨false,19725859105⟩,⟨false,19765945640⟩⟩, ⟨⟨true,1649874660⟩,⟨true,1644327012⟩⟩,
        ⟨⟨false,177651647⟩,⟨false,178402872⟩⟩, ⟨⟨true,16415884⟩,⟨true,16315491⟩⟩,
        ⟨⟨false,1819727⟩,⟨false,1833080⟩⟩, ⟨⟨true,176717⟩,⟨true,174837⟩⟩,
        ⟨⟨false,19828⟩,⟨false,20224⟩⟩, ⟨⟨true,2084⟩,⟨true,1871⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,575525617664⟩,⟨false,584115552256⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,575525617664⟩,⟨false,584115552256⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z60B1
