import Discharge.CalEarly.P0Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z25B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z25D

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

private def midA : Iv := ⟨⟨false,164282499072⟩,⟨false,167503724544⟩⟩
private def halfA : Iv := ⟨⟨false,3622500416385⟩,⟨false,3622501300804⟩⟩
private def midB : Iv := ⟨⟨false,7455110002067⟩,⟨false,7458372045072⟩⟩
private def halfB : Iv := ⟨⟨false,3668327086608⟩,⟨false,3668367019725⟩⟩
private def midDiff : Iv := ⟨⟨true,7290868320528⟩,⟨true,7290827502995⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612077873364⟩,⟨true,3612054843231⟩⟩,
    ⟨⟨false,128620076263⟩,⟨false,128620077440⟩⟩, ⟨⟨false,10212420⟩,⟨false,10412676⟩⟩,
    ⟨⟨true,22855666⟩,⟨true,22855601⟩⟩, ⟨⟨true,12585⟩,⟨true,12340⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30108⟩⟩, ⟨⟨false,14⟩,⟨false,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612054845541⟩,⟨false,3612077890395⟩⟩,
    ⟨⟨false,128648248952⟩,⟨false,128648342500⟩⟩, ⟨⟨false,447214950⟩,⟨false,447399181⟩⟩,
    ⟨⟨true,20120769⟩,⟨true,20118726⟩⟩, ⟨⟨true,494907⟩,⟨true,494729⟩⟩,
    ⟨⟨false,23544⟩,⟨false,23553⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492051515605⟩,⟨false,492206636601⟩⟩, [
        ⟨⟨false,490123143731⟩,⟨false,490278817008⟩⟩,
        ⟨⟨true,42655207151⟩,⟨true,42627885838⟩⟩, ⟨⟨false,3845824076⟩,⟨false,3849301347⟩⟩,
        ⟨⟨true,359157266⟩,⟨true,358586461⟩⟩, ⟨⟨false,34416360⟩,⟨false,34501987⟩⟩,
        ⟨⟨true,3397917⟩,⟨true,3385758⟩⟩, ⟨⟨false,340031⟩,⟨false,341719⟩⟩,
        ⟨⟨true,34983⟩,⟨true,34727⟩⟩, ⟨⟨false,3583⟩,⟨false,3648⟩⟩, ⟨⟨true,405⟩,⟨true,355⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492051515605⟩,⟨false,492206636601⟩⟩,
        ⟨⟨true,42835023231⟩,⟨true,42807790990⟩⟩, ⟨⟨false,3863083810⟩,⟨false,3866586153⟩⟩,
        ⟨⟨true,360859608⟩,⟨true,360284684⟩⟩, ⟨⟨false,34586942⟩,⟨false,34673186⟩⟩,
        ⟨⟨true,3415434⟩,⟨true,3403193⟩⟩, ⟨⟨false,341841⟩,⟨false,343538⟩⟩,
        ⟨⟨true,35172⟩,⟨true,34918⟩⟩, ⟨⟨false,3604⟩,⟨false,3668⟩⟩, ⟨⟨true,406⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1034664191991⟩,⟨false,1034890052252⟩⟩, [
        ⟨⟨false,1032429584609⟩,⟨false,1032656847419⟩⟩,
        ⟨⟨true,58419614349⟩,⟨true,58377194831⟩⟩, ⟨⟨false,4456195695⟩,⟨false,4461547779⟩⟩,
        ⟨⟨true,385953829⟩,⟨true,385233308⟩⟩, ⟨⟨false,35657421⟩,⟨false,35754213⟩⟩,
        ⟨⟨true,3458933⟩,⟨true,3445938⟩⟩, ⟨⟨false,343016⟩,⟨false,344796⟩⟩,
        ⟨⟨true,35166⟩,⟨true,34860⟩⟩, ⟨⟨false,3573⟩,⟨false,3686⟩⟩, ⟨⟨true,437⟩,⟨true,339⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1034664191991⟩,⟨false,1034890052252⟩⟩,
        ⟨⟨true,58612770230⟩,⟨true,58570497031⟩⟩, ⟨⟨false,4474077318⟩,⟨false,4479458099⟩⟩,
        ⟨⟨true,387686630⟩,⟨true,386961706⟩⟩, ⟨⟨false,35829506⟩,⟨false,35926939⟩⟩,
        ⟨⟨true,3476529⟩,⟨true,3463450⟩⟩, ⟨⟨false,344829⟩,⟨false,346620⟩⟩,
        ⟨⟨true,35355⟩,⟨true,35052⟩⟩, ⟨⟨false,3594⟩,⟨false,3706⟩⟩, ⟨⟨true,438⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571957230199⟩,⟨false,1572252628072⟩⟩, [
        ⟨⟨false,1569421447247⟩,⟨false,1569719078543⟩⟩,
        ⟨⟨true,42896167829⟩,⟨true,42838437262⟩⟩, ⟨⟨false,5056493656⟩,⟨false,5063678847⟩⟩,
        ⟨⟨true,359786905⟩,⟨true,358919951⟩⟩, ⟨⟨false,36874674⟩,⟨false,36982387⟩⟩,
        ⟨⟨true,3399967⟩,⟨true,3386154⟩⟩, ⟨⟨false,345938⟩,⟨false,347810⟩⟩,
        ⟨⟨true,35035⟩,⟨true,34681⟩⟩, ⟨⟨false,3563⟩,⟨false,3724⟩⟩, ⟨⟨true,453⟩,⟨true,307⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571957230199⟩,⟨false,1572252628072⟩⟩,
        ⟨⟨true,43076168084⟩,⟨true,43018640108⟩⟩, ⟨⟨false,5074985242⟩,⟨false,5082202660⟩⟩,
        ⟨⟨true,361490138⟩,⟨true,360618509⟩⟩, ⟨⟨false,37048234⟩,⟨false,37156609⟩⟩,
        ⟨⟨true,3417488⟩,⟨true,3403589⟩⟩, ⟨⟨false,347755⟩,⟨false,349638⟩⟩,
        ⟨⟨true,35224⟩,⟨true,34873⟩⟩, ⟨⟨false,3584⟩,⟨false,3744⟩⟩, ⟨⟨true,454⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049678141412⟩,⟨false,2050123029379⟩⟩, [
        ⟨⟨false,2045274845384⟩,⟨false,2045722479061⟩⟩,
        ⟨⟨true,1563889448⟩,⟨true,1479395126⟩⟩, ⟨⟨false,8781005342⟩,⟨false,8791514715⟩⟩,
        ⟨⟨true,12877157⟩,⟨true,11463936⟩⟩, ⟨⟨false,70140127⟩,⟨false,70329920⟩⟩,
        ⟨⟨true,129947⟩,⟨true,104469⟩⟩, ⟨⟨false,674133⟩,⟨false,677629⟩⟩,
        ⟨⟨true,1535⟩,⟨true,936⟩⟩, ⟨⟨false,7016⟩,⟨false,7241⟩⟩, ⟨⟨true,113⟩,⟨false,84⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049678141412⟩,⟨false,2050123029379⟩⟩,
        ⟨⟨true,1569846581⟩,⟨true,1485637887⟩⟩, ⟨⟨false,8816181080⟩,⟨false,8826743262⟩⟩,
        ⟨⟨true,12940220⟩,⟨true,11518390⟩⟩, ⟨⟨false,70478336⟩,⟨false,70669369⟩⟩,
        ⟨⟨true,130648⟩,⟨true,105008⟩⟩, ⟨⟨false,677695⟩,⟨false,681209⟩⟩,
        ⟨⟨true,1539⟩,⟨true,945⟩⟩, ⟨⟨false,7056⟩,⟨false,7279⟩⟩, ⟨⟨true,110⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,954937390054⟩,⟨false,955242898532⟩⟩, [
        ⟨⟨false,951027027694⟩,⟨false,951334849479⟩⟩,
        ⟨⟨true,84704621718⟩,⟨true,84648214987⟩⟩, ⟨⟨false,7795354660⟩,⟨false,7805316330⟩⟩,
        ⟨⟨true,741437351⟩,⟨true,739880193⟩⟩, ⟨⟨false,72071430⟩,⟨false,72297056⟩⟩,
        ⟨⟨true,7206987⟩,⟨true,7175738⟩⟩, ⟨⟨false,727559⟩,⟨false,731793⟩⟩,
        ⟨⟨true,75464⟩,⟨true,74873⟩⟩, ⟨⟨false,7790⟩,⟨false,7893⟩⟩, ⟨⟨true,854⟩,⟨true,801⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,954937390054⟩,⟨false,955242898532⟩⟩,
        ⟨⟨true,85076060117⟩,⟨true,85019236239⟩⟩, ⟨⟨false,7831500207⟩,⟨false,7841537757⟩⟩,
        ⟨⟨true,745048299⟩,⟨true,743479428⟩⟩, ⟨⟨false,72436411⟩,⟨false,72663713⟩⟩,
        ⟨⟨true,7244790⟩,⟨true,7213309⟩⟩, ⟨⟨false,731477⟩,⟨false,735736⟩⟩,
        ⟨⟨true,75878⟩,⟨true,75289⟩⟩, ⟨⟨false,7833⟩,⟨false,7940⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1636002698271⟩,⟨false,1636392434760⟩⟩, [
        ⟨⟨false,1631659931672⟩,⟨false,1632051346273⟩⟩,
        ⟨⟨true,106154502484⟩,⟨true,106070236921⟩⟩, ⟨⟨false,8658722652⟩,⟨false,8671915217⟩⟩,
        ⟨⟨true,780324046⟩,⟨true,778512838⟩⟩, ⟨⟨false,73902427⟩,⟨false,74146833⟩⟩,
        ⟨⟨true,7298348⟩,⟨true,7265728⟩⟩, ⟨⟨false,732079⟩,⟨false,736444⟩⟩,
        ⟨⟨true,75727⟩,⟨true,75087⟩⟩, ⟨⟨false,7783⟩,⟨false,7934⟩⟩, ⟨⟨true,886⟩,⟨true,785⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1636002698271⟩,⟨false,1636392434760⟩⟩,
        ⟨⟨true,106545371988⟩,⟨true,106460609405⟩⟩, ⟨⟨false,8695785527⟩,⟨false,8709060847⟩⟩,
        ⟨⟨true,783980621⟩,⟨true,782157181⟩⟩, ⟨⟨false,74269683⟩,⟨false,74515802⟩⟩,
        ⟨⟨true,7336270⟩,⟨true,7303415⟩⟩, ⟨⟨false,736004⟩,⟨false,740394⟩⟩,
        ⟨⟨true,76141⟩,⟨true,75504⟩⟩, ⟨⟨false,7826⟩,⟨false,7981⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2070968868086⟩,⟨false,2071420324015⟩⟩, [
        ⟨⟨false,2066412522218⟩,⟨false,2066865627734⟩⟩,
        ⟨⟨true,94655826426⟩,⟨true,94552877961⟩⟩, ⟨⟨false,9085127052⟩,⟨false,9099469886⟩⟩,
        ⟨⟨true,762223328⟩,⟨true,760319480⟩⟩, ⟨⟨false,74728959⟩,⟨false,74980327⟩⟩,
        ⟨⟨true,7258871⟩,⟨true,7225718⟩⟩, ⟨⟨false,734008⟩,⟨false,738446⟩⟩,
        ⟨⟨true,75649⟩,⟨true,74961⟩⟩, ⟨⟨false,7770⟩,⟨false,7969⟩⟩, ⟨⟨true,902⟩,⟨true,753⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2070968868086⟩,⟨false,2071420324015⟩⟩,
        ⟨⟨true,95037601298⟩,⟨true,94934188108⟩⟩, ⟨⟨false,9122604199⟩,⟨false,9137031743⟩⟩,
        ⟨⟨true,765860092⟩,⟨true,763943862⟩⟩, ⟨⟨false,75097192⟩,⟨false,75350282⟩⟩,
        ⟨⟨true,7296744⟩,⟨true,7263357⟩⟩, ⟨⟨false,737934⟩,⟨false,742397⟩⟩,
        ⟨⟨true,76063⟩,⟨true,75378⟩⟩, ⟨⟨false,7813⟩,⟨false,8016⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2319722970180⟩,⟨false,2320270604127⟩⟩, [
        ⟨⟨false,2314238011188⟩,⟨false,2314787606779⟩⟩,
        ⟨⟨true,73642404454⟩,⟨true,73523474367⟩⟩, ⟨⟨false,10937127758⟩,⟨false,10953298204⟩⟩,
        ⟨⟨true,593036324⟩,⟨true,590913905⟩⟩, ⟨⟨false,90685904⟩,⟨false,90970533⟩⟩,
        ⟨⟨true,5711511⟩,⟨true,5673516⟩⟩, ⟨⟨false,887618⟩,⟨false,892758⟩⟩,
        ⟨⟨true,60111⟩,⟨true,59300⟩⟩, ⟨⟨false,9354⟩,⟨false,9602⟩⟩, ⟨⟨true,760⟩,⟨true,562⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2319722970180⟩,⟨false,2320270604127⟩⟩,
        ⟨⟨true,73939332436⟩,⟨true,73819947040⟩⟩, ⟨⟨false,10982612619⟩,⟨false,10998864475⟩⟩,
        ⟨⟨true,595896683⟩,⟨true,593761004⟩⟩, ⟨⟨false,91131208⟩,⟨false,91417779⟩⟩,
        ⟨⟨true,5741579⟩,⟨true,5703316⟩⟩, ⟨⟨false,892347⟩,⟨false,897518⟩⟩,
        ⟨⟨true,60440⟩,⟨true,59632⟩⟩, ⟨⟨false,9403⟩,⟨false,9658⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,876173328384⟩,⟨false,893353197568⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,876173328384⟩,⟨false,893353197568⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z25B1
