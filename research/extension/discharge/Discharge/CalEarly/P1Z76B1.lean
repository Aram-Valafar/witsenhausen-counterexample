import Discharge.CalEarly.P1Z76D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z76B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z76D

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

private def midA : Iv := ⟨⟨false,7450217003177⟩,⟨false,7451847994375⟩⟩
private def halfA : Iv := ⟨⟨false,3668267220347⟩,⟨false,3668287171628⟩⟩
private def midB : Iv := ⟨⟨false,14920440003313⟩,⟨false,14922130078984⟩⟩
private def halfB : Iv := ⟨⟨false,3801955779783⟩,⟨false,3801994912985⟩⟩
private def midDiff : Iv := ⟨⟨true,7470282084611⟩,⟨true,7470223000133⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710845004047⟩,⟨true,3710811223476⟩⟩,
    ⟨⟨false,128648108991⟩,⟨false,128648155640⟩⟩, ⟨⟨false,446940828⟩,⟨false,447032935⟩⟩,
    ⟨⟨true,20123822⟩,⟨true,20122798⟩⟩, ⟨⟨true,494569⟩,⟨true,494477⟩⟩,
    ⟨⟨false,23553⟩,⟨false,23560⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710812180723⟩,⟨false,3710844060621⟩⟩,
    ⟨⟨false,129451775031⟩,⟨false,129452128460⟩⟩, ⟨⟨false,829474440⟩,⟨false,829554184⟩⟩,
    ⟨⟨true,15605745⟩,⟨true,15604902⟩⟩, ⟨⟨true,780562⟩,⟨true,780505⟩⟩,
    ⟨⟨false,14803⟩,⟨false,14808⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954499574639⟩,⟨false,954657405784⟩⟩, [
        ⟨⟨false,950588599915⟩,⟨false,950750214820⟩⟩,
        ⟨⟨true,84679038612⟩,⟨true,84626923118⟩⟩, ⟨⟨false,7794923184⟩,⟨false,7805240708⟩⟩,
        ⟨⟨true,741635729⟩,⟨true,739977131⟩⟩, ⟨⟨false,72093819⟩,⟨false,72335697⟩⟩,
        ⟨⟨true,7212716⟩,⟨true,7179224⟩⟩, ⟨⟨false,728039⟩,⟨false,732562⟩⟩,
        ⟨⟨true,75563⟩,⟨true,74935⟩⟩, ⟨⟨false,7798⟩,⟨false,7907⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,954499574639⟩,⟨false,954657405784⟩⟩,
        ⟨⟨true,85050501000⟩,⟨true,84998069175⟩⟩, ⟨⟨false,7831087205⟩,⟨false,7841474334⟩⟩,
        ⟨⟨true,745248849⟩,⟨true,743578823⟩⟩, ⟨⟨false,72459114⟩,⟨false,72702666⟩⟩,
        ⟨⟨true,7250558⟩,⟨true,7216838⟩⟩, ⟨⟨false,731961⟩,⟨false,736513⟩⟩,
        ⟨⟨true,75976⟩,⟨true,75352⟩⟩, ⟨⟨false,7842⟩,⟨false,7953⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1635455042826⟩,⟨false,1635660207446⟩⟩, [
        ⟨⟨false,1631111129695⟩,⟨false,1631319684506⟩⟩,
        ⟨⟨true,106143064182⟩,⟨true,106057997061⟩⟩, ⟨⟨false,8658942610⟩,⟨false,8672839967⟩⟩,
        ⟨⟨true,780586573⟩,⟨true,778651764⟩⟩, ⟨⟨false,73927423⟩,⟨false,74189448⟩⟩,
        ⟨⟨true,7304318⟩,⟨true,7269372⟩⟩, ⟨⟨false,732568⟩,⟨false,737227⟩⟩,
        ⟨⟨true,75827⟩,⟨true,75150⟩⟩, ⟨⟨false,7791⟩,⟨false,7948⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1635455042826⟩,⟨false,1635660207446⟩⟩,
        ⟨⟨true,106533981354⟩,⟨true,106448523780⟩⟩, ⟨⟨false,8696025639⟩,⟨false,8709999409⟩⟩,
        ⟨⟨true,784245428⟩,⟨true,782298658⟩⟩, ⟨⟨false,74294994⟩,⟨false,74558735⟩⟩,
        ⟨⟨true,7342280⟩,⟨true,7307104⟩⟩, ⟨⟨false,736498⟩,⟨false,741185⟩⟩,
        ⟨⟨true,76241⟩,⟨true,75567⟩⟩, ⟨⟨false,7835⟩,⟨false,7994⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070502421624⟩,⟨false,2070748958477⟩⟩, [
        ⟨⟨false,2065945095332⟩,⟨false,2066195120622⟩⟩,
        ⟨⟨true,94654249299⟩,⟨true,94547037327⟩⟩, ⟨⟨false,9084792703⟩,⟨false,9100031730⟩⟩,
        ⟨⟨true,762517966⟩,⟨true,760479604⟩⟩, ⟨⟨false,74752088⟩,⟨false,75021694⟩⟩,
        ⟨⟨true,7264950⟩,⟨true,7229433⟩⟩, ⟨⟨false,734491⟩,⟨false,739223⟩⟩,
        ⟨⟨true,75749⟩,⟨true,75024⟩⟩, ⟨⟨false,7778⟩,⟨false,7983⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2070502421624⟩,⟨false,2070748958477⟩⟩,
        ⟨⟨true,95036083785⟩,⟨true,94928516443⟩⟩, ⟨⟨false,9122289246⟩,⟨false,9137606603⟩⟩,
        ⟨⟨true,766157060⟩,⟨true,764106586⟩⟩, ⟨⟨false,75120633⟩,⟨false,75391966⟩⟩,
        ⟨⟨true,7302863⟩,⟨true,7267117⟩⟩, ⟨⟨false,738423⟩,⟨false,743183⟩⟩,
        ⟨⟨true,76163⟩,⟨true,75441⟩⟩, ⟨⟨false,7822⟩,⟨false,8029⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319404173934⟩,⟨false,2319709970235⟩⟩, [
        ⟨⟨false,2313918067592⟩,⟨false,2314228016556⟩⟩,
        ⟨⟨true,73635258778⟩,⟨true,73512876766⟩⟩, ⟨⟨false,10936720382⟩,⟨false,10953900164⟩⟩,
        ⟨⟨true,593385746⟩,⟨true,591102665⟩⟩, ⟨⟨false,90699561⟩,⟨false,91006303⟩⟩,
        ⟨⟨true,5718910⟩,⟨true,5678047⟩⟩, ⟨⟨false,887930⟩,⟨false,893426⟩⟩,
        ⟨⟨true,60230⟩,⟨true,59378⟩⟩, ⟨⟨false,9357⟩,⟨false,9615⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2319404173934⟩,⟨false,2319709970235⟩⟩,
        ⟨⟨true,73932255861⟩,⟨true,73809550906⟩⟩, ⟨⟨false,10982221534⟩,⟨false,10999474992⟩⟩,
        ⟨⟨true,596248937⟩,⟨true,593952934⟩⟩, ⟨⟨false,91145110⟩,⟨false,91453799⟩⟩,
        ⟨⟨true,5749027⟩,⟨true,5707900⟩⟩, ⟨⟨false,892666⟩,⟨false,898195⟩⟩,
        ⟨⟨true,60562⟩,⟨true,59707⟩⟩, ⟨⟨false,9410⟩,⟨false,9671⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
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
    ⟨true, ⟨⟨false,2000877124195⟩,⟨false,2001543188783⟩⟩, [
        ⟨⟨false,1992208737338⟩,⟨false,1992870417127⟩⟩,
        ⟨⟨true,182865356962⟩,⟨true,182687886500⟩⟩,
        ⟨⟨false,17283366070⟩,⟨false,17315101664⟩⟩, ⟨⟨true,1684785290⟩,⟨true,1679903688⟩⟩,
        ⟨⟨false,167062144⟩,⟨false,167759194⟩⟩, ⟨⟨true,17029477⟩,⟨true,16933997⟩⟩,
        ⟨⟨false,1743801⟩,⟨false,1756574⟩⟩, ⟨⟨true,183623⟩,⟨true,181911⟩⟩,
        ⟨⟨false,19171⟩,⟨false,19422⟩⟩, ⟨⟨true,2089⟩,⟨true,2023⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2000877124195⟩,⟨false,2001543188783⟩⟩,
        ⟨⟨true,183709303905⟩,⟨true,183530536847⟩⟩,
        ⟨⟨false,17367175356⟩,⟨false,17399141355⟩⟩, ⟨⟨true,1693316628⟩,⟨true,1688399858⟩⟩,
        ⟨⟨false,167937153⟩,⟨false,168639203⟩⟩, ⟨⟨true,17121461⟩,⟨true,17025294⟩⟩,
        ⟨⟨false,1753429⟩,⟨false,1766296⟩⟩, ⟨⟨true,184658⟩,⟨true,182941⟩⟩,
        ⟨⟨false,19279⟩,⟨false,19533⟩⟩, ⟨⟨true,2102⟩,⟨true,2034⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2890161662532⟩,⟨false,2891079124685⟩⟩, [
        ⟨⟨false,2880851354995⟩,⟨false,2881763294385⟩⟩,
        ⟨⟨true,213334133899⟩,⟨true,213091467669⟩⟩,
        ⟨⟨false,18564450772⟩,⟨false,18602533486⟩⟩, ⟨⟨true,1744354039⟩,⟨true,1738982739⟩⟩,
        ⟨⟨false,169927701⟩,⟨false,170660576⟩⟩, ⟨⟨true,17175607⟩,⟨true,17077555⟩⟩,
        ⟨⟨false,1751142⟩,⟨false,1764128⟩⟩, ⟨⟨true,184042⟩,⟨true,182276⟩⟩,
        ⟨⟨false,19172⟩,⟨false,19471⟩⟩, ⟨⟨true,2121⟩,⟨true,2007⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2890161662532⟩,⟨false,2891079124685⟩⟩,
        ⟨⟨true,214207833264⟩,⟨true,213963725684⟩⟩,
        ⟨⟨false,18649696469⟩,⟨false,18688022097⟩⟩, ⟨⟨true,1752958330⟩,⟨true,1747550896⟩⟩,
        ⟨⟨false,170806404⟩,⟨false,171544346⟩⟩, ⟨⟨true,17267790⟩,⟨true,17169045⟩⟩,
        ⟨⟨false,1760781⟩,⟨false,1773860⟩⟩, ⟨⟨true,185078⟩,⟨true,183306⟩⟩,
        ⟨⟨false,19280⟩,⟨false,19582⟩⟩, ⟨⟨true,2134⟩,⟨true,2018⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3241239750292⟩,⟨false,3242276519932⟩⟩, [
        ⟨⟨false,3231779655246⟩,⟨false,3232811071193⟩⟩,
        ⟨⟨true,204918416556⟩,⟨true,204653330682⟩⟩,
        ⟨⟨false,18863215900⟩,⟨false,18902300941⟩⟩, ⟨⟨true,1731983684⟩,⟨true,1726546666⟩⟩,
        ⟨⟨false,170483840⟩,⟨false,171221536⟩⟩, ⟨⟨true,17149317⟩,⟨true,17050886⟩⟩,
        ⟨⟨false,1752411⟩,⟨false,1765462⟩⟩, ⟨⟨true,183996⟩,⟨true,182182⟩⟩,
        ⟨⟨false,19157⟩,⟨false,19504⟩⟩, ⟨⟨true,2137⟩,⟨true,1975⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3241239750292⟩,⟨false,3242276519932⟩⟩,
        ⟨⟨true,205785900651⟩,⟨true,205519394139⟩⟩,
        ⟨⟨false,18948741378⟩,⟨false,18988068650⟩⟩, ⟨⟨true,1740574769⟩,⟨true,1735101534⟩⟩,
        ⟨⟨false,171363192⟩,⟨false,172105961⟩⟩, ⟨⟨true,17241466⟩,⟨true,17142343⟩⟩,
        ⟨⟨false,1762052⟩,⟨false,1775195⟩⟩, ⟨⟨true,185032⟩,⟨true,183212⟩⟩,
        ⟨⟨false,19265⟩,⟨false,19615⟩⟩, ⟨⟨true,2150⟩,⟨true,1986⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3364350453184⟩,⟨false,3365453958052⟩⟩, [
        ⟨⟨false,3354449526772⟩,⟨false,3355548065272⟩⟩,
        ⟨⟨true,194738545050⟩,⟨true,194466066422⟩⟩,
        ⟨⟨false,19742095541⟩,⟨false,19782300754⟩⟩, ⟨⟨true,1653145824⟩,⟨true,1647583898⟩⟩,
        ⟨⟨false,177807576⟩,⟨false,178560528⟩⟩, ⟨⟨true,16447658⟩,⟨true,16347059⟩⟩,
        ⟨⟨false,1821438⟩,⟨false,1834817⟩⟩, ⟨⟨true,177064⟩,⟨true,175177⟩⟩,
        ⟨⟨false,19847⟩,⟨false,20243⟩⟩, ⟨⟨true,2086⟩,⟨true,1875⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3364350453184⟩,⟨false,3365453958052⟩⟩,
        ⟨⟨true,195566487856⟩,⟨true,195292594892⟩⟩,
        ⟨⟨false,19831295609⟩,⟨false,19871742562⟩⟩, ⟨⟨true,1661384647⟩,⟨true,1655786542⟩⟩,
        ⟨⟨false,178721599⟩,⟨false,179479653⟩⟩, ⟨⟨true,16536320⟩,⟨true,16435021⟩⟩,
        ⟨⟨false,1831436⟩,⟨false,1844908⟩⟩, ⟨⟨true,178065⟩,⟨true,176171⟩⟩,
        ⟨⟨false,19958⟩,⟨false,20358⟩⟩, ⟨⟨true,2098⟩,⟨true,1886⟩⟩,
        ⟨⟨false,152⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,850403524608⟩,⟨false,858993459200⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,850403524608⟩,⟨false,858993459200⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z76B1
