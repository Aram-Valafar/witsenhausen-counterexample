import Discharge.CalEarly.P1Z36D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z36B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z36D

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

private def midA : Iv := ⟨⟨false,7275750851582⟩,⟨false,7279011232411⟩⟩
private def halfA : Iv := ⟨⟨false,3666157593421⟩,⟨false,3666196688672⟩⟩
private def midB : Iv := ⟨⟨false,14739700424664⟩,⟨false,14743077416009⟩⟩
private def halfB : Iv := ⟨⟨false,3797791979657⟩,⟨false,3797869494932⟩⟩
private def midDiff : Iv := ⟨⟨true,7464066183601⟩,⟨true,7463949573081⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707489055012⟩,⟨true,3707426178519⟩⟩,
    ⟨⟨false,128643331895⟩,⟨false,128643418508⟩⟩, ⟨⟨false,437134161⟩,⟨false,437317800⟩⟩,
    ⟨⟨true,20232195⟩,⟨true,20230170⟩⟩, ⟨⟨true,485573⟩,⟨true,485397⟩⟩,
    ⟨⟨false,23795⟩,⟨false,23804⟩⟩, ⟨⟨false,531⟩,⟨false,534⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707425981421⟩,⟨false,3707489307427⟩⟩,
    ⟨⟨false,129414499344⟩,⟨false,129415188946⟩⟩, ⟨⟨false,820969150⟩,⟨false,821128316⟩⟩,
    ⟨⟨true,15692954⟩,⟨true,15691303⟩⟩, ⟨⟨true,775106⟩,⟨true,774998⟩⟩,
    ⟨⟨false,14948⟩,⟨false,14955⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,939010135702⟩,⟨false,939311456449⟩⟩, [
        ⟨⟨false,935169345491⟩,⟨false,935476008884⟩⟩,
        ⟨⟨true,83241995746⟩,⟨true,83153002295⟩⟩, ⟨⟨false,7650637267⟩,⟨false,7666388681⟩⟩,
        ⟨⟨true,727899751⟩,⟨true,725547331⟩⟩, ⟨⟨false,70623420⟩,⟨false,70949025⟩⟩,
        ⟨⟨true,7070297⟩,⟨true,7026961⟩⟩, ⟨⟨false,712055⟩,⟨false,717720⟩⟩,
        ⟨⟨true,73995⟩,⟨true,73239⟩⟩, ⟨⟨false,7615⟩,⟨false,7739⟩⟩, ⟨⟨true,836⟩,⟨true,782⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,939010135702⟩,⟨false,939311456449⟩⟩,
        ⟨⟨true,83606372738⟩,⟨true,83517113643⟩⟩, ⟨⟨false,7686082940⟩,⟨false,7701908213⟩⟩,
        ⟨⟨true,731439630⟩,⟨true,729074510⟩⟩, ⟨⟨false,70980880⟩,⟨false,71308377⟩⟩,
        ⟨⟨true,7107339⟩,⟨true,7063739⟩⟩, ⟨⟨false,715887⟩,⟨false,721586⟩⟩,
        ⟨⟨true,74404⟩,⟨true,73641⟩⟩, ⟨⟨false,7657⟩,⟨false,7782⟩⟩, ⟨⟨true,838⟩,⟨true,787⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1616064064977⟩,⟨false,1616446939949⟩⟩, [
        ⟨⟨false,1611794579897⟩,⟨false,1612183137527⟩⟩,
        ⟨⟨true,104523683427⟩,⟨true,104382815585⟩⟩, ⟨⟨false,8504868687⟩,⟨false,8525347030⟩⟩,
        ⟨⟨true,766419042⟩,⟨true,763722902⟩⟩, ⟨⟨false,72430785⟩,⟨false,72780468⟩⟩,
        ⟨⟨true,7160719⟩,⟨true,7115698⟩⟩, ⟨⟨false,716505⟩,⟨false,722322⟩⟩,
        ⟨⟨true,74256⟩,⟨true,73451⟩⟩, ⟨⟨false,7608⟩,⟨false,7780⟩⟩, ⟨⟨true,868⟩,⟨true,766⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1616064064977⟩,⟨false,1616446939949⟩⟩,
        ⟨⟨true,104907276775⟩,⟨true,104766080332⟩⟩, ⟨⟨false,8541221245⟩,⟨false,8561780212⟩⟩,
        ⟨⟨true,770004012⟩,⟨true,767294625⟩⟩, ⟨⟨false,72790492⟩,⟨false,73142105⟩⟩,
        ⟨⟨true,7197881⟩,⟨true,7152593⟩⟩, ⟨⟨false,720343⟩,⟨false,726194⟩⟩,
        ⟨⟨true,74665⟩,⟨true,73853⟩⟩, ⟨⟨false,7650⟩,⟨false,7823⟩⟩, ⟨⟨true,870⟩,⟨true,771⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2053268562041⟩,⟨false,2053711865157⟩⟩, [
        ⟨⟨false,2048783257086⟩,⟨false,2049232631105⟩⟩,
        ⟨⟨true,92939325407⟩,⟨true,92763982927⟩⟩, ⟨⟨false,8934908097⟩,⟨false,8957390996⟩⟩,
        ⟨⟨true,748151978⟩,⟨true,745315158⟩⟩, ⟨⟨false,73265288⟩,⟨false,73624679⟩⟩,
        ⟨⟨true,7120850⟩,⟨true,7075132⟩⟩, ⟨⟨false,718453⟩,⟨false,724353⟩⟩,
        ⟨⟨true,74177⟩,⟨true,73323⟩⟩, ⟨⟨false,7595⟩,⟨false,7815⟩⟩, ⟨⟨true,884⟩,⟨true,734⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2053268562041⟩,⟨false,2053711865157⟩⟩,
        ⟨⟨true,93313724766⟩,⟨true,93138094240⟩⟩, ⟨⟨false,8971679588⟩,⟨false,8994245095⟩⟩,
        ⟨⟨true,751716912⟩,⟨true,748866673⟩⟩, ⟨⟨false,73625984⟩,⟨false,73987316⟩⟩,
        ⟨⟨true,7157961⟩,⟨true,7111977⟩⟩, ⟨⟨false,722294⟩,⟨false,728226⟩⟩,
        ⟨⟨true,74586⟩,⟨true,73725⟩⟩, ⟨⟨false,7637⟩,⟨false,7858⟩⟩, ⟨⟨true,886⟩,⟨true,739⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2306111371238⟩,⟨false,2306651155434⟩⟩, [
        ⟨⟨false,2300680338478⟩,⟨false,2301227280536⟩⟩,
        ⟨⟨true,71568029105⟩,⟨true,71367278379⟩⟩, ⟨⟨false,10819498718⟩,⟨false,10845384311⟩⟩,
        ⟨⟨true,575903527⟩,⟨true,572638109⟩⟩, ⟨⟨false,89517763⟩,⟨false,89936245⟩⟩,
        ⟨⟨true,5544290⟩,⟨true,5490660⟩⟩, ⟨⟨false,875006⟩,⟨false,881967⟩⟩,
        ⟨⟨true,58337⟩,⟨true,57318⟩⟩, ⟨⟨false,9209⟩,⟨false,9484⟩⟩, ⟨⟨true,738⟩,⟨true,539⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2306111371238⟩,⟨false,2306651155434⟩⟩,
        ⟨⟨true,71855977045⟩,⟨true,71654982671⟩⟩, ⟨⟨false,10864432603⟩,⟨false,10890397357⟩⟩,
        ⟨⟨true,578676805⟩,⟨true,575396779⟩⟩, ⟨⟨false,89957068⟩,⟨false,90377764⟩⟩,
        ⟨⟨true,5573436⟩,⟨true,5519503⟩⟩, ⟨⟨false,879667⟩,⟨false,886664⟩⟩,
        ⟨⟨true,58660⟩,⟨true,57634⟩⟩, ⟨⟨false,9258⟩,⟨false,9536⟩⟩, ⟨⟨true,739⟩,⟨true,543⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1963203459096⟩,⟨false,1964198224941⟩⟩, [
        ⟨⟨false,1954702083168⟩,⟨false,1955696227263⟩⟩,
        ⟨⟨true,179410968362⟩,⟨true,179148632806⟩⟩,
        ⟨⟨false,16940043219⟩,⟨false,16984537467⟩⟩, ⟨⟨true,1652364243⟩,⟨true,1645814999⟩⟩,
        ⟨⟨false,163611275⟩,⟨false,164514194⟩⟩, ⟨⟨true,16699240⟩,⟨true,16579028⟩⟩,
        ⟨⟨false,1706801⟩,⟨false,1722505⟩⟩, ⟨⟨true,180066⟩,⟨true,178016⟩⟩,
        ⟨⟨false,18753⟩,⟨false,19047⟩⟩, ⟨⟨true,2051⟩,⟨true,1977⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1963203459096⟩,⟨false,1964198224941⟩⟩,
        ⟨⟨true,180238182681⟩,⟨true,179974674366⟩⟩,
        ⟨⟨false,17022169012⟩,⟨false,17066903706⟩⟩, ⟨⟨true,1660725381⟩,⟨true,1654137819⟩⟩,
        ⟨⟨false,164468197⟩,⟨false,165376656⟩⟩, ⟨⟨true,16789395⟩,⟨true,16668421⟩⟩,
        ⟨⟨false,1716229⟩,⟨false,1732033⟩⟩, ⟨⟨true,181084⟩,⟨true,179020⟩⟩,
        ⟨⟨false,18861⟩,⟨false,19159⟩⟩, ⟨⟨true,2064⟩,⟨true,1987⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2846269115112⟩,⟨false,2847565297942⟩⟩, [
        ⟨⟨false,2837130688593⟩,⟨false,2838425948507⟩⟩,
        ⟨⟨true,209655224627⟩,⟨true,209300938551⟩⟩,
        ⟨⟨false,18209675289⟩,⟨false,18262280293⟩⟩, ⟨⟨true,1711492997⟩,⟨true,1704344884⟩⟩,
        ⟨⟨false,166449640⟩,⟨false,167394990⟩⟩, ⟨⟨true,16844392⟩,⟨true,16721209⟩⟩,
        ⟨⟨false,1714070⟩,⟨false,1730014⟩⟩, ⟨⟨true,180482⟩,⟨true,178378⟩⟩,
        ⟨⟨false,18754⟩,⟨false,19096⟩⟩, ⟨⟨true,2083⟩,⟨true,1961⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2846269115112⟩,⟨false,2847565297942⟩⟩,
        ⟨⟨true,210511935010⟩,⟨true,210156349183⟩⟩,
        ⟨⟨false,18293225551⟩,⟨false,18346083483⟩⟩, ⟨⟨true,1719926514⟩,⟨true,1712739082⟩⟩,
        ⟨⟨false,167310222⟩,⟨false,168261186⟩⟩, ⟨⟨true,16934738⟩,⟨true,16810793⟩⟩,
        ⟨⟨false,1723510⟩,⟨false,1739552⟩⟩, ⟨⟨true,181501⟩,⟨true,179383⟩⟩,
        ⟨⟨false,18862⟩,⟨false,19208⟩⟩, ⟨⟨true,2096⟩,⟨true,1971⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3199170827676⟩,⟨false,3200601272432⟩⟩, [
        ⟨⟨false,3189881567960⟩,⟨false,3191311488031⟩⟩,
        ⟨⟨true,201195749715⟩,⟨true,200808298668⟩⟩,
        ⟨⟨false,18510043759⟩,⟨false,18564167381⟩⟩, ⟨⟨true,1699061363⟩,⟨true,1691819788⟩⟩,
        ⟨⟨false,167008155⟩,⟨false,167959857⟩⟩, ⟨⟨true,16818011⟩,⟨true,16694365⟩⟩,
        ⟨⟨false,1715342⟩,⟨false,1731355⟩⟩, ⟨⟨true,180436⟩,⟨true,178284⟩⟩,
        ⟨⟨false,18739⟩,⟨false,19129⟩⟩, ⟨⟨true,2099⟩,⟨true,1929⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3199170827676⟩,⟨false,3200601272432⟩⟩,
        ⟨⟨true,202046205244⟩,⟨true,201657479169⟩⟩,
        ⟨⟨false,18593875365⟩,⟨false,18648251243⟩⟩, ⟨⟨true,1707481616⟩,⟨true,1700200622⟩⟩,
        ⟨⟨false,167869386⟩,⟨false,168826712⟩⟩, ⟨⟨true,16908325⟩,⟨true,16783914⟩⟩,
        ⟨⟨false,1724784⟩,⟨false,1740895⟩⟩, ⟨⟨true,181455⟩,⟨true,179289⟩⟩,
        ⟨⟨false,18847⟩,⟨false,19241⟩⟩, ⟨⟨true,2112⟩,⟨true,1939⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3324463699315⟩,⟨false,3325981572412⟩⟩, [
        ⟨⟨false,3314725723846⟩,⟨false,3316243684093⟩⟩,
        ⟨⟨true,190838307356⟩,⟨true,190437912902⟩⟩,
        ⟨⟨false,19404047758⟩,⟨false,19460067668⟩⟩, ⟨⟨true,1618885276⟩,⟨true,1611424564⟩⟩,
        ⟨⟨false,174454241⟩,⟨false,175432184⟩⟩, ⟨⟨true,16104856⟩,⟨true,15977778⟩⟩,
        ⟨⟨false,1785474⟩,⟨false,1801959⟩⟩, ⟨⟨true,173398⟩,⟨true,171155⟩⟩,
        ⟨⟨false,19440⟩,⟨false,19880⟩⟩, ⟨⟨true,2047⟩,⟨true,1828⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3324463699315⟩,⟨false,3325981572412⟩⟩,
        ⟨⟨true,191648525367⟩,⟨true,191246866308⟩⟩,
        ⟨⟨false,19491617691⟩,⟨false,19547890027⟩⟩, ⟨⟨true,1626947280⟩,⟨true,1619447007⟩⟩,
        ⟨⟨false,175350716⟩,⟨false,176334347⟩⟩, ⟨⟨true,16191625⟩,⟨true,16063769⟩⟩,
        ⟨⟨false,1795278⟩,⟨false,1811863⟩⟩, ⟨⟨true,174376⟩,⟨true,172121⟩⟩,
        ⟨⟨false,19552⟩,⟨false,19997⟩⟩, ⟨⟨true,2059⟩,⟨true,1838⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,68719476736⟩,⟨true,51539607552⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,68719476736⟩,⟨true,51539607552⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z36B0
