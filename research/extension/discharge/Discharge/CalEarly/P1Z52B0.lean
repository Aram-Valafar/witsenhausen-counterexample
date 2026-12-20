import Discharge.CalEarly.P1Z52D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z52B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z52D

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

private def midA : Iv := ⟨⟨false,7370309045220⟩,⟨false,7371939612205⟩⟩
private def halfA : Iv := ⟨⟨false,3667294959050⟩,⟨false,3667314696488⟩⟩
private def midB : Iv := ⟨⟨false,14837647272622⟩,⟨false,14839336511176⟩⟩
private def halfB : Iv := ⟨⟨false,3800043268348⟩,⟨false,3800082202488⟩⟩
private def midDiff : Iv := ⟨⟨true,7467396898973⟩,⟨true,7467338227400⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709287791535⟩,⟨true,3709255146312⟩⟩,
    ⟨⟨false,128645869852⟩,⟨false,128645914724⟩⟩, ⟨⟨false,442454323⟩,⟨false,442546279⟩⟩,
    ⟨⟨true,20173581⟩,⟨true,20172562⟩⟩, ⟨⟨true,490427⟩,⟨true,490335⟩⟩,
    ⟨⟨false,23665⟩,⟨false,23672⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709255646187⟩,⟨false,3709287305489⟩⟩,
    ⟨⟨false,129434572724⟩,⟨false,129434921579⟩⟩, ⟨⟨false,825581855⟩,⟨false,825661516⟩⟩,
    ⟨⟨true,15645476⟩,⟨true,15644640⟩⟩, ⟨⟨true,778041⟩,⟨true,777984⟩⟩,
    ⟨⟨false,14869⟩,⟨false,14875⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947370147998⟩,⟨false,947527341563⟩⟩, [
        ⟨⟨false,943492793914⟩,⟨false,943653722594⟩⟩,
        ⟨⟨true,83996465135⟩,⟨true,83945988857⟩⟩, ⟨⟨false,7728050851⟩,⟨false,7738072341⟩⟩,
        ⟨⟨true,734886576⟩,⟨true,733271170⟩⟩, ⟨⟨false,71408865⟩,⟨false,71644907⟩⟩,
        ⟨⟨true,7140875⟩,⟨true,7108142⟩⟩, ⟨⟨false,720565⟩,⟨false,724990⟩⟩,
        ⟨⟨true,74754⟩,⟨true,74141⟩⟩, ⟨⟨false,7712⟩,⟨false,7817⟩⟩, ⟨⟨true,842⟩,⟨true,791⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,947370147998⟩,⟨false,947527341563⟩⟩,
        ⟨⟨true,84364554240⟩,⟨true,84313762747⟩⟩, ⟨⟨false,7763870446⟩,⟨false,7773960634⟩⟩,
        ⟨⟨true,738463777⟩,⟨true,736837124⟩⟩, ⟨⟨false,71770399⟩,⟨false,72008092⟩⟩,
        ⟨⟨true,7178313⟩,⟨true,7145358⟩⟩, ⟨⟨false,724441⟩,⟨false,728896⟩⟩,
        ⟨⟨true,75168⟩,⟨true,74547⟩⟩, ⟨⟨false,7752⟩,⟨false,7863⟩⟩, ⟨⟨true,850⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1626534345951⟩,⟨false,1626737829674⟩⟩, [
        ⟨⟨false,1622226358773⟩,⟨false,1622433217769⟩⟩,
        ⟨⟨true,105365364724⟩,⟨true,105282885995⟩⟩, ⟨⟨false,8587462656⟩,⟨false,8600996804⟩⟩,
        ⟨⟨true,773596785⟩,⟨true,771709768⟩⟩, ⟨⟨false,73230008⟩,⟨false,73485886⟩⟩,
        ⟨⟨true,7231785⟩,⟨true,7197619⟩⟩, ⟨⟨false,725057⟩,⟨false,729616⟩⟩,
        ⟨⟨true,75016⟩,⟨true,74354⟩⟩, ⟨⟨false,7705⟩,⟨false,7858⟩⟩, ⟨⟨true,874⟩,⟨true,775⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1626534345951⟩,⟨false,1626737829674⟩⟩,
        ⟨⟨true,105752789299⟩,⟨true,105669921354⟩⟩, ⟨⟨false,8624194977⟩,⟨false,8637804569⟩⟩,
        ⟨⟨true,777219377⟩,⟨true,775320587⟩⟩, ⟨⟨false,73593806⟩,⟨false,73851372⟩⟩,
        ⟨⟨true,7269344⟩,⟨true,7234952⟩⟩, ⟨⟨false,728939⟩,⟨false,733529⟩⟩,
        ⟨⟨true,75430⟩,⟨true,74760⟩⟩, ⟨⟨false,7745⟩,⟨false,7904⟩⟩, ⟨⟨true,882⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2062577661203⟩,⟨false,2062821893426⟩⟩, [
        ⟨⟨false,2058055124495⟩,⟨false,2058302817573⟩⟩,
        ⟨⟨true,93825659121⟩,⟨true,93721503265⟩⟩, ⟨⟨false,9015605358⟩,⟨false,9030463925⟩⟩,
        ⟨⟨true,755416614⟩,⟨true,753426763⟩⟩, ⟨⟨false,74060347⟩,⟨false,74323779⟩⟩,
        ⟨⟨true,7192120⟩,⟨true,7157386⟩⟩, ⟨⟨false,726994⟩,⟨false,731628⟩⟩,
        ⟨⟨true,74938⟩,⟨true,74227⟩⟩, ⟨⟨false,7692⟩,⟨false,7893⟩⟩, ⟨⟨true,890⟩,⟨true,743⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2062577661203⟩,⟨false,2062821893426⟩⟩,
        ⟨⟨true,94203945363⟩,⟨true,94099435382⟩⟩, ⟨⟨false,9052754017⟩,⟨false,9067689963⟩⟩,
        ⟨⟨true,759019300⟩,⟨true,757017517⟩⟩, ⟨⟨false,74425125⟩,⟨false,74690257⟩⟩,
        ⟨⟨true,7229629⟩,⟨true,7194668⟩⟩, ⟨⟨false,730880⟩,⟨false,735545⟩⟩,
        ⟨⟨true,75351⟩,⟨true,74633⟩⟩, ⟨⟨false,7732⟩,⟨false,7939⟩⟩, ⟨⟨true,898⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313294412447⟩,⟨false,2313597794288⟩⟩, [
        ⟨⟨false,2307835246559⟩,⟨false,2308142734491⟩⟩,
        ⟨⟨true,72640564688⟩,⟨true,72521400373⟩⟩, ⟨⟨false,10883229364⟩,⟨false,10899994950⟩⟩,
        ⟨⟨true,584762782⟩,⟨true,582531769⟩⟩, ⟨⟨false,90158825⟩,⟨false,90459071⟩⟩,
        ⟨⟨true,5630781⟩,⟨true,5590726⟩⟩, ⟨⟨false,882012⟩,⟨false,887409⟩⟩,
        ⟨⟨true,59251⟩,⟨true,58414⟩⟩, ⟨⟨false,9288⟩,⟨false,9543⟩⟩, ⟨⟨true,745⟩,⟨true,550⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2313294412447⟩,⟨false,2313597794288⟩⟩,
        ⟨⟨true,72933251905⟩,⟨true,72813765477⟩⟩, ⟨⟨false,10928458297⟩,⟨false,10945296515⟩⟩,
        ⟨⟨true,587581901⟩,⟨true,585338148⟩⟩, ⟨⟨false,90601396⟩,⟨false,90903560⟩⟩,
        ⟨⟨true,5660410⟩,⟨true,5620096⟩⟩, ⟨⟨false,886710⟩,⟨false,892142⟩⟩,
        ⟨⟨true,59581⟩,⟨true,58736⟩⟩, ⟨⟨false,9338⟩,⟨false,9596⟩⟩, ⟨⟨true,752⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1983516760577⟩,⟨false,1984170875699⟩⟩, [
        ⟨⟨false,1974924926085⟩,⟨false,1975574717285⟩⟩,
        ⟨⟨true,181262322417⟩,⟨true,181087797300⟩⟩,
        ⟨⟨false,17130817592⟩,⟨false,17162065672⟩⟩, ⟨⟨true,1669809381⟩,⟨true,1664998548⟩⟩,
        ⟨⟨false,165576104⟩,⟨false,166263488⟩⟩, ⟨⟨true,16877586⟩,⟨true,16783380⟩⟩,
        ⟨⟨false,1728328⟩,⟨false,1740936⟩⟩, ⟨⟨true,181995⟩,⟨true,180304⟩⟩,
        ⟨⟨false,19002⟩,⟨false,19251⟩⟩, ⟨⟨true,2073⟩,⟨true,2003⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1983516760577⟩,⟨false,1984170875699⟩⟩,
        ⟨⟨true,182098771562⟩,⟨true,181922967041⟩⟩,
        ⟨⟨false,17213880979⟩,⟨false,17245356499⟩⟩, ⟨⟨true,1678264671⟩,⟨true,1673419110⟩⟩,
        ⟨⟨false,166443347⟩,⟨false,167135669⟩⟩, ⟨⟨true,16968753⟩,⟨true,16873869⟩⟩,
        ⟨⟨false,1737871⟩,⟨false,1750575⟩⟩, ⟨⟨true,183021⟩,⟨true,181324⟩⟩,
        ⟨⟨false,19110⟩,⟨false,19362⟩⟩, ⟨⟨true,2086⟩,⟨true,2013⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2869943818461⟩,⟨false,2870845494455⟩⟩, [
        ⟨⟨false,2860712228716⟩,⟨false,2861608448044⟩⟩,
        ⟨⟨true,211628902983⟩,⟨true,211389879759⟩⟩,
        ⟨⟨false,18407594943⟩,⟨false,18445137083⟩⟩, ⟨⟨true,1729182537⟩,⟨true,1723885674⟩⟩,
        ⟨⟨false,168432888⟩,⟨false,169155848⟩⟩, ⟨⟨true,17023293⟩,⟨true,16926529⟩⟩,
        ⟨⟨false,1735651⟩,⟨false,1748469⟩⟩, ⟨⟨true,182413⟩,⟨true,180669⟩⟩,
        ⟨⟨false,19003⟩,⟨false,19300⟩⟩, ⟨⟨true,2105⟩,⟨true,1987⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2869943818461⟩,⟨false,2870845494455⟩⟩,
        ⟨⟨true,212495007203⟩,⟨true,212254560658⟩⟩,
        ⟨⟨false,18492090326⟩,⟨false,18529872343⟩⟩, ⟨⟨true,1737710569⟩,⟨true,1732378017⟩⟩,
        ⟨⟨false,169303812⟩,⟨false,170031778⟩⟩, ⟨⟨true,17114658⟩,⟨true,17017210⟩⟩,
        ⟨⟨false,1745205⟩,⟨false,1758121⟩⟩, ⟨⟨true,183439⟩,⟨true,181689⟩⟩,
        ⟨⟨false,19111⟩,⟨false,19411⟩⟩, ⟨⟨true,2118⟩,⟨true,1997⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3221864097093⟩,⟨false,3222884022054⟩⟩, [
        ⟨⟨false,3212482370211⟩,⟨false,3213497004643⟩⟩,
        ⟨⟨true,203193763176⟩,⟨true,202932394088⟩⟩,
        ⟨⟨false,18707063109⟩,⟨false,18745605404⟩⟩, ⟨⟨true,1716785850⟩,⟨true,1711423222⟩⟩,
        ⟨⟨false,168990016⟩,⟨false,169717804⟩⟩, ⟨⟨true,16996968⟩,⟨true,16899823⟩⟩,
        ⟨⟨false,1736921⟩,⟨false,1749804⟩⟩, ⟨⟨true,182367⟩,⟨true,180575⟩⟩,
        ⟨⟨false,18988⟩,⟨false,19333⟩⟩, ⟨⟨true,2121⟩,⟨true,1955⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3221864097093⟩,⟨false,3222884022054⟩⟩,
        ⟨⟨true,204053638910⟩,⟨true,203790867278⟩⟩,
        ⟨⟨false,18791838772⟩,⟨false,18830620249⟩⟩, ⟨⟨true,1725300658⟩,⟨true,1719902258⟩⟩,
        ⟨⟨false,169861585⟩,⟨false,170594387⟩⟩, ⟨⟨true,17088300⟩,⟨true,16990471⟩⟩,
        ⟨⟨false,1746477⟩,⟨false,1759458⟩⟩, ⟨⟨true,183393⟩,⟨true,181595⟩⟩,
        ⟨⟨false,19096⟩,⟨false,19444⟩⟩, ⟨⟨true,2134⟩,⟨true,1965⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3345979674085⟩,⟨false,3347066306593⟩⟩, [
        ⟨⟨false,3336153647151⟩,⟨false,3337235376868⟩⟩,
        ⟨⟨true,192932374399⟩,⟨true,192663576496⟩⟩,
        ⟨⟨false,19592864440⟩,⟨false,19632529569⟩⟩, ⟨⟨true,1637337332⟩,⟨true,1631849649⟩⟩,
        ⟨⟨false,176369431⟩,⟨false,177112514⟩⟩, ⟨⟨true,16290092⟩,⟨true,16190770⟩⟩,
        ⟨⟨false,1806450⟩,⟨false,1819658⟩⟩, ⟨⟨true,175389⟩,⟨true,173520⟩⟩,
        ⟨⟨false,19682⟩,⟨false,20079⟩⟩, ⟨⟨true,2069⟩,⟨true,1855⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3345979674085⟩,⟨false,3347066306593⟩⟩,
        ⟨⟨true,193752403629⟩,⟨true,193482207875⟩⟩,
        ⟨⟨false,19681342617⟩,⟨false,19721246411⟩⟩, ⟨⟨true,1645497264⟩,⟨true,1639973841⟩⟩,
        ⟨⟨false,177275914⟩,⟨false,178024050⟩⟩, ⟨⟨true,16377910⟩,⟨true,16277894⟩⟩,
        ⟨⟨false,1816365⟩,⟨false,1829676⟩⟩, ⟨⟨true,176377⟩,⟨true,174505⟩⟩,
        ⟨⟨false,19796⟩,⟨false,20193⟩⟩, ⟨⟨true,2082⟩,⟨true,1865⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,429496729600⟩,⟨false,438086664192⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,429496729600⟩,⟨false,438086664192⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z52B0
