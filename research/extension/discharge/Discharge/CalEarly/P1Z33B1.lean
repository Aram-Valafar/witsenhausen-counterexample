import Discharge.CalEarly.P1Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z33B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z33D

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

private def midA : Iv := ⟨⟨false,7259450505650⟩,⟨false,7262711059612⟩⟩
private def halfA : Iv := ⟨⟨false,3665962902589⟩,⟨false,3666002085107⟩⟩
private def midB : Iv := ⟨⟨false,14722818541728⟩,⟨false,14726195874601⟩⟩
private def halfB : Iv := ⟨⟨false,3797405133484⟩,⟨false,3797482729887⟩⟩
private def midDiff : Iv := ⟨⟨true,7463484814991⟩,⟨true,7463368036075⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707174951369⟩,⟨true,3707112214222⟩⟩,
    ⟨⟨false,128642905880⟩,⟨false,128642993209⟩⟩, ⟨⟨false,436215820⟩,⟨false,436399519⟩⟩,
    ⟨⟨true,20242270⟩,⟨true,20240245⟩⟩, ⟨⟨true,484718⟩,⟨true,484542⟩⟩,
    ⟨⟨false,23818⟩,⟨false,23826⟩⟩, ⟨⟨false,530⟩,⟨false,533⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707111601188⟩,⟨false,3707175619722⟩⟩,
    ⟨⟨false,129411068438⟩,⟨false,129411759902⟩⟩, ⟨⟨false,820173268⟩,⟨false,820332470⟩⟩,
    ⟨⟨true,15701191⟩,⟨true,15699536⟩⟩, ⟨⟨true,774591⟩,⟨true,774483⟩⟩,
    ⟨⟨false,14962⟩,⟨false,14968⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,937577498678⟩,⟨false,937878503536⟩⟩, [
        ⟨⟨false,933738223659⟩,⟨false,934044550622⟩⟩,
        ⟨⟨true,83163324577⟩,⟨true,83074621141⟩⟩, ⟨⟨false,7647637915⟩,⟨false,7663345791⟩⟩,
        ⟨⟨true,727990120⟩,⟨true,725642744⟩⟩, ⟨⟨false,70668413⟩,⟨false,70993521⟩⟩,
        ⟨⟨true,7078212⟩,⟨true,7034916⟩⟩, ⟨⟨false,713210⟩,⟨false,718872⟩⟩,
        ⟨⟨true,74149⟩,⟨true,73392⟩⟩, ⟨⟨false,7635⟩,⟨false,7759⟩⟩, ⟨⟨true,836⟩,⟨true,784⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,937577498678⟩,⟨false,937878503536⟩⟩,
        ⟨⟨true,83527748945⟩,⟨true,83438780003⟩⟩, ⟨⟨false,7683106134⟩,⟨false,7698887803⟩⟩,
        ⟨⟨true,731533979⟩,⟨true,729173915⟩⟩, ⟨⟨false,71026450⟩,⟨false,71353448⟩⟩,
        ⟨⟨true,7115331⟩,⟨true,7071767⟩⟩, ⟨⟨false,717050⟩,⟨false,722750⟩⟩,
        ⟨⟨true,74561⟩,⟨true,73796⟩⟩, ⟨⟨false,7678⟩,⟨false,7802⟩⟩, ⟨⟨true,842⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1614268688493⟩,⟨false,1614651039079⟩⟩, [
        ⟨⟨false,1609999835216⟩,⟨false,1610387873912⟩⟩,
        ⟨⟨true,104468353433⟩,⟨true,104327916687⟩⟩, ⟨⟨false,8503610618⟩,⟨false,8524040853⟩⟩,
        ⟨⟨true,766623256⟩,⟨true,763932058⟩⟩, ⟨⟨false,72482884⟩,⟨false,72832110⟩⟩,
        ⟨⟨true,7169073⟩,⟨true,7124090⟩⟩, ⟨⟨false,717688⟩,⟨false,723501⟩⟩,
        ⟨⟨true,74411⟩,⟨true,73605⟩⟩, ⟨⟨false,7628⟩,⟨false,7800⟩⟩, ⟨⟨true,868⟩,⟨true,768⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1614268688493⟩,⟨false,1614651039079⟩⟩,
        ⟨⟨true,104852051129⟩,⟨true,104711285882⟩⟩, ⟨⟨false,8539989288⟩,⟨false,8560500077⟩⟩,
        ⟨⟨true,770212424⟩,⟨true,767507992⟩⟩, ⟨⟨false,72843180⟩,⟨false,73194331⟩⟩,
        ⟨⟨true,7206310⟩,⟨true,7161058⟩⟩, ⟨⟨false,721534⟩,⟨false,727385⟩⟩,
        ⟨⟨true,74824⟩,⟨true,74009⟩⟩, ⟨⟨false,7671⟩,⟨false,7843⟩⟩, ⟨⟨true,874⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2051677192403⟩,⟨false,2052119863581⟩⟩, [
        ⟨⟨false,2047193016901⟩,⟨false,2047641761110⟩⟩,
        ⟨⟨true,92901099592⟩,⟨true,92726242370⟩⟩, ⟨⟨false,8932660624⟩,⟨false,8955092027⟩⟩,
        ⟨⟨true,748414499⟩,⟨true,745583001⟩⟩, ⟨⟨false,73313955⟩,⟨false,73672857⟩⟩,
        ⟨⟨true,7129405⟩,⟨true,7083728⟩⟩, ⟨⟨false,719625⟩,⟨false,725519⟩⟩,
        ⟨⟨true,74333⟩,⟨true,73478⟩⟩, ⟨⟨false,7615⟩,⟨false,7835⟩⟩, ⟨⟨true,884⟩,⟨true,736⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2051677192403⟩,⟨false,2052119863581⟩⟩,
        ⟨⟨true,93275632606⟩,⟨true,93100487375⟩⟩, ⟨⟨false,8969456505⟩,⟨false,8991970441⟩⟩,
        ⟨⟨true,751983737⟩,⟨true,749138826⟩⟩, ⟨⟨false,73675231⟩,⟨false,74036074⟩⟩,
        ⟨⟨true,7166594⟩,⟨true,7120646⟩⟩, ⟨⟨false,723473⟩,⟨false,729407⟩⟩,
        ⟨⟨true,74746⟩,⟨true,73881⟩⟩, ⟨⟨false,7658⟩,⟨false,7878⟩⟩, ⟨⟨true,890⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2304894629554⟩,⟨false,2305433826984⟩⟩, [
        ⟨⟨false,2299464451430⟩,⟨false,2300010806606⟩⟩,
        ⟨⟨true,71511281429⟩,⟨true,71311014962⟩⟩, ⟨⟨false,10817808223⟩,⟨false,10843638235⟩⟩,
        ⟨⟨true,576207192⟩,⟨true,572947595⟩⟩, ⟨⟨false,89554299⟩,⟨false,89972219⟩⟩,
        ⟨⟨true,5554794⟩,⟨true,5501216⟩⟩, ⟨⟨false,875912⟩,⟨false,882859⟩⟩,
        ⟨⟨true,58526⟩,⟨true,57510⟩⟩, ⟨⟨false,9224⟩,⟨false,9498⟩⟩, ⟨⟨true,738⟩,⟨true,542⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2304894629554⟩,⟨false,2305433826984⟩⟩,
        ⟨⟨true,71799383954⟩,⟨true,71598873897⟩⟩, ⟨⟨false,10862760389⟩,⟨false,10888669471⟩⟩,
        ⟨⟨true,578985756⟩,⟨true,575711558⟩⟩, ⟨⟨false,89994048⟩,⟨false,90414185⟩⟩,
        ⟨⟨true,5584037⟩,⟨true,5530151⟩⟩, ⟨⟨false,880573⟩,⟨false,887573⟩⟩,
        ⟨⟨true,58854⟩,⟨true,57828⟩⟩, ⟨⟨false,9275⟩,⟨false,9553⟩⟩, ⟨⟨true,743⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1959727507255⟩,⟨false,1960719388857⟩⟩, [
        ⟨⟨false,1951252654344⟩,⟨false,1952244041422⟩⟩,
        ⟨⟨true,178968848483⟩,⟨true,178705985882⟩⟩,
        ⟨⟨false,16887003914⟩,⟨false,16931586713⟩⟩, ⟨⟨true,1646194496⟩,⟨true,1639636572⟩⟩,
        ⟨⟨false,162899801⟩,⟨false,163803202⟩⟩, ⟨⟨true,16617607⟩,⟨true,16497424⟩⟩,
        ⟨⟨false,1697447⟩,⟨false,1713135⟩⟩, ⟨⟨true,178989⟩,⟨true,176943⟩⟩,
        ⟨⟨false,18631⟩,⟨false,18922⟩⟩, ⟨⟨true,2037⟩,⟨true,1963⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1959727507255⟩,⟨false,1960719388857⟩⟩,
        ⟨⟨true,179792960352⟩,⟨true,179528935341⟩⟩,
        ⟨⟨false,16968773437⟩,⟨false,17013595642⟩⟩, ⟨⟨true,1654514627⟩,⟨true,1647918511⟩⟩,
        ⟨⟨false,163752039⟩,⟨false,164660954⟩⟩, ⟨⟨true,16707220⟩,⟨true,16586281⟩⟩,
        ⟨⟨false,1706814⟩,⟨false,1722603⟩⟩, ⟨⟨true,179996⟩,⟨true,177942⟩⟩,
        ⟨⟨false,18736⟩,⟨false,19033⟩⟩, ⟨⟨true,2049⟩,⟨true,1973⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2842215944523⟩,⟨false,2843508450537⟩⟩, [
        ⟨⟨false,2833106367599⟩,⟨false,2834398097831⟩⟩,
        ⟨⟨true,209137278479⟩,⟨true,208782049042⟩⟩,
        ⟨⟨false,18151958543⟩,⟨false,18204669179⟩⟩, ⟨⟨true,1705044306⟩,⟨true,1697887290⟩⟩,
        ⟨⟨false,165721622⟩,⟨false,166667409⟩⟩, ⟨⟨true,16761771⟩,⟨true,16638629⟩⟩,
        ⟨⟨false,1704659⟩,⟨false,1720584⟩⟩, ⟨⟨true,179403⟩,⟨true,177301⟩⟩,
        ⟨⟨false,18632⟩,⟨false,18971⟩⟩, ⟨⟨true,2069⟩,⟨true,1947⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2842215944523⟩,⟨false,2843508450537⟩⟩,
        ⟨⟨true,209990746328⟩,⟨true,209634228355⟩⟩,
        ⟨⟨false,18235144276⟩,⟨false,18288106736⟩⟩, ⟨⟨true,1713436323⟩,⟨true,1706240119⟩⟩,
        ⟨⟨false,166577492⟩,⟨false,167528863⟩⟩, ⟨⟨true,16851578⟩,⟨true,16727675⟩⟩,
        ⟨⟨false,1714036⟩,⟨false,1730061⟩⟩, ⟨⟨true,180410⟩,⟨true,178300⟩⟩,
        ⟨⟨false,18737⟩,⟨false,19082⟩⟩, ⟨⟨true,2081⟩,⟨true,1957⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3195290027500⟩,⟨false,3196716599550⟩⟩, [
        ⟨⟨false,3186029006768⟩,⟨false,3187455208418⟩⟩,
        ⟨⟨true,200651718717⟩,⟨true,200263100275⟩⟩,
        ⟨⟨false,18453533536⟩,⟨false,18507776228⟩⟩, ⟨⟨true,1692550700⟩,⟨true,1685299322⟩⟩,
        ⟨⟨false,166283463⟩,⟨false,167235665⟩⟩, ⟨⟨true,16735205⟩,⟨true,16611598⟩⟩,
        ⟨⟨false,1705942⟩,⟨false,1721935⟩⟩, ⟨⟨true,179357⟩,⟨true,177207⟩⟩,
        ⟨⟨false,18617⟩,⟨false,19004⟩⟩, ⟨⟨true,2085⟩,⟨true,1915⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3195290027500⟩,⟨false,3196716599550⟩⟩,
        ⟨⟨true,201498900387⟩,⟨true,201109018309⟩⟩,
        ⟨⟨false,18537002289⟩,⟨false,18591496135⟩⟩, ⟨⟨true,1700929357⟩,⟨true,1693638699⟩⟩,
        ⟨⟨false,167139986⟩,⟨false,168097781⟩⟩, ⟨⟨true,16824980⟩,⟨true,16700613⟩⟩,
        ⟨⟨false,1715322⟩,⟨false,1731415⟩⟩, ⟨⟨true,180364⟩,⟨true,178206⟩⟩,
        ⟨⟨false,18722⟩,⟨false,19115⟩⟩, ⟨⟨true,2097⟩,⟨true,1925⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3320790367473⟩,⟨false,3322304405466⟩⟩, [
        ⟨⟨false,3311079256255⟩,⟨false,3312593543411⟩⟩,
        ⟨⟨true,190269662190⟩,⟨true,189867997769⟩⟩,
        ⟨⟨false,19350262564⟩,⟨false,19406419056⟩⟩, ⟨⟨true,1612080498⟩,⟨true,1604607637⟩⟩,
        ⟨⟨false,173761160⟩,⟨false,174739892⟩⟩, ⟨⟨true,16018636⟩,⟨true,15891559⟩⟩,
        ⟨⟨false,1776444⟩,⟨false,1792915⟩⟩, ⟨⟨true,172276⟩,⟨true,170036⟩⟩,
        ⟨⟨false,19324⟩,⟨false,19761⟩⟩, ⟨⟨true,2032⟩,⟨true,1814⟩⟩,
        ⟨⟨false,147⟩,⟨false,341⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3320790367473⟩,⟨false,3322304405466⟩⟩,
        ⟨⟨true,191076458115⟩,⟨true,190673540792⟩⟩,
        ⟨⟨false,19437485568⟩,⟨false,19493893382⟩⟩, ⟨⟨true,1620099180⟩,⟨true,1612586905⟩⟩,
        ⟨⟨false,174653103⟩,⟨false,175637507⟩⟩, ⟨⟨true,16104845⟩,⟨true,15976996⟩⟩,
        ⟨⟨false,1786190⟩,⟨false,1802762⟩⟩, ⟨⟨true,173244⟩,⟨true,170996⟩⟩,
        ⟨⟨false,19432⟩,⟨false,19876⟩⟩, ⟨⟨true,2044⟩,⟨true,1823⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,154618822656⟩,⟨true,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,154618822656⟩,⟨true,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z33B1
