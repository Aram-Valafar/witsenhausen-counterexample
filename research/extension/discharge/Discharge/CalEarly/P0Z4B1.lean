import Discharge.CalEarly.P0Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z4B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z4D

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

private def midA : Iv := ⟨⟨true,173946175488⟩,⟨true,167503724544⟩⟩
private def halfA : Iv := ⟨⟨false,3622501300797⟩,⟨false,3622503121152⟩⟩
private def midB : Iv := ⟨⟨false,7112784532910⟩,⟨false,7119308722824⟩⟩
private def halfB : Iv := ⟨⟨false,3664229407601⟩,⟨false,3664309326218⟩⟩
private def midDiff : Iv := ⟨⟨true,7286812447368⟩,⟨true,7286730708398⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609785279310⟩,⟨true,3609743261932⟩⟩,
    ⟨⟨false,128620073853⟩,⟨false,128620076270⟩⟩, ⟨⟨true,10813157⟩,⟨true,10412646⟩⟩,
    ⟨⟨true,22855604⟩,⟨true,22855474⟩⟩, ⟨⟨false,12582⟩,⟨false,13069⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30108⟩⟩, ⟨⟨true,17⟩,⟨true,14⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609739184636⟩,⟨false,3609789433274⟩⟩,
    ⟨⟨false,128639222079⟩,⟨false,128639409612⟩⟩, ⟨⟨false,427936963⟩,⟨false,428305453⟩⟩,
    ⟨⟨true,20332527⟩,⟨true,20328445⟩⟩, ⟨⟨true,477138⟩,⟨true,476787⟩⟩,
    ⟨⟨false,24015⟩,⟨false,24029⟩⟩, ⟨⟨false,521⟩,⟨false,525⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,477446902549⟩,⟨false,477733326650⟩⟩, [
        ⟨⟨false,475578955109⟩,⟨false,475866033468⟩⟩,
        ⟨⟨true,41364879983⟩,⟨true,41317504053⟩⟩, ⟨⟨false,3723939837⟩,⟨false,3729850132⟩⟩,
        ⟨⟨true,347774013⟩,⟨true,346923078⟩⟩, ⟨⟨false,33272842⟩,⟨false,33389960⟩⟩,
        ⟨⟨true,3286994⟩,⟨true,3271329⟩⟩, ⟨⟨false,328384⟩,⟨false,330465⟩⟩,
        ⟨⟨true,33822⟩,⟨true,33529⟩⟩, ⟨⟨false,3457⟩,⟨false,3524⟩⟩, ⟨⟨true,392⟩,⟨true,341⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,477446902549⟩,⟨false,477733326650⟩⟩,
        ⟨⟨true,41538934732⟩,⟨true,41491618898⟩⟩, ⟨⟨false,3740633800⟩,⟨false,3746570053⟩⟩,
        ⟨⟨true,349420191⟩,⟨true,348564488⟩⟩, ⟨⟨false,33437644⟩,⟨false,33555453⟩⟩,
        ⟨⟨true,3303922⟩,⟨true,3288169⟩⟩, ⟨⟨false,330131⟩,⟨false,332220⟩⟩,
        ⟨⟨true,34007⟩,⟨true,33710⟩⟩, ⟨⟨false,3474⟩,⟨false,3547⟩⟩, ⟨⟨true,393⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1014637325307⟩,⟨false,1015044580843⟩⟩, [
        ⟨⟨false,1012467697386⟩,⟨false,1012876665291⟩⟩,
        ⟨⟨true,56922079586⟩,⟨true,56848034231⟩⟩, ⟨⟨false,4324705503⟩,⟨false,4333077501⟩⟩,
        ⟨⟨true,374152143⟩,⟨true,373119125⟩⟩, ⟨⟨false,34491864⟩,⟨false,34621953⟩⟩,
        ⟨⟨true,3347003⟩,⟨true,3330403⟩⟩, ⟨⟨false,331313⟩,⟨false,333492⟩⟩,
        ⟨⟨true,34001⟩,⟨true,33660⟩⟩, ⟨⟨false,3447⟩,⟨false,3562⟩⟩, ⟨⟨true,424⟩,⟨true,325⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1014637325307⟩,⟨false,1015044580843⟩⟩,
        ⟨⟨true,57109255536⟩,⟨true,57035329823⟩⟩, ⟨⟨false,4342010777⟩,⟨false,4350412359⟩⟩,
        ⟨⟨true,375828250⟩,⟨true,374790179⟩⟩, ⟨⟨false,34658144⟩,⟨false,34788946⟩⟩,
        ⟨⟨true,3364008⟩,⟨true,3347316⟩⟩, ⟨⟨false,333064⟩,⟨false,335252⟩⟩,
        ⟨⟨true,34187⟩,⟨true,33841⟩⟩, ⟨⟨false,3464⟩,⟨false,3585⟩⟩, ⟨⟨true,425⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1557301982591⟩,⟨false,1557832004562⟩⟩, [
        ⟨⟨false,1554826400522⟩,⟨false,1555359215268⟩⟩,
        ⟨⟨true,41191381877⟩,⟨true,41090765324⟩⟩, ⟨⟨false,4933966743⟩,⟨false,4944850247⟩⟩,
        ⟨⟨true,347570892⟩,⟨true,346352238⟩⟩, ⟨⟨false,35729061⟩,⟨false,35872370⟩⟩,
        ⟨⟨true,3287049⟩,⟨true,3269495⟩⟩, ⟨⟨false,334285⟩,⟨false,336563⟩⟩,
        ⟨⟨true,33869⟩,⟨true,33478⟩⟩, ⟨⟨false,3437⟩,⟨false,3600⟩⟩, ⟨⟨true,440⟩,⟨true,293⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1557301982591⟩,⟨false,1557832004562⟩⟩,
        ⟨⟨true,41365183009⟩,⟨true,41264746579⟩⟩, ⟨⟨false,4951892436⟩,⟨false,4962809246⟩⟩,
        ⟨⟨true,349216911⟩,⟨true,347992912⟩⟩, ⟨⟨false,35896844⟩,⟨false,36040884⟩⟩,
        ⟨⟨true,3303977⟩,⟨true,3286330⟩⟩, ⟨⟨false,336039⟩,⟨false,338329⟩⟩,
        ⟨⟨true,34055⟩,⟨true,33658⟩⟩, ⟨⟨false,3454⟩,⟨false,3623⟩⟩, ⟨⟨true,441⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049494731489⟩,⟨false,2050321360737⟩⟩, [
        ⟨⟨false,2045091077797⟩,⟨false,2045921199236⟩⟩,
        ⟨⟨false,1430505033⟩,⟨false,1579720576⟩⟩, ⟨⟨false,8777714445⟩,⟨false,8794747012⟩⟩,
        ⟨⟨false,10687522⟩,⟨false,12791710⟩⟩, ⟨⟨false,70101639⟩,⟨false,70366746⟩⟩,
        ⟨⟨false,93234⟩,⟨false,127063⟩⟩, ⟨⟨false,673654⟩,⟨false,678087⟩⟩,
        ⟨⟨false,779⟩,⟨false,1477⟩⟩, ⟨⟨false,7013⟩,⟨false,7244⟩⟩, ⟨⟨true,87⟩,⟨false,112⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049494731489⟩,⟨false,2050321360737⟩⟩,
        ⟨⟨false,1436511452⟩,⟨false,1585481354⟩⟩, ⟨⟨false,8812884147⟩,⟨false,8829980716⟩⟩,
        ⟨⟨false,10737579⟩,⟨false,12852093⟩⟩, ⟨⟨false,70439735⟩,⟨false,70706293⟩⟩,
        ⟨⟨false,93704⟩,⟨false,127727⟩⟩, ⟨⟨false,677209⟩,⟨false,681665⟩⟩,
        ⟨⟨false,780⟩,⟨false,1486⟩⟩, ⟨⟨false,7046⟩,⟨false,7288⟩⟩, ⟨⟨true,84⟩,⟨false,108⟩⟩,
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
    ⟨true, ⟨⟨false,924795412886⟩,⟨false,925378639246⟩⟩, [
        ⟨⟨false,921016363784⟩,⟨false,921602644494⟩⟩,
        ⟨⟨true,81966854434⟩,⟨true,81864099872⟩⟩, ⟨⟨false,7529585755⟩,⟨false,7545634128⟩⟩,
        ⟨⟨true,716164859⟩,⟨true,713874679⟩⟩, ⟨⟨false,69472642⟩,⟨false,69783410⟩⟩,
        ⟨⟨true,6952382⟩,⟨true,6911404⟩⟩, ⟨⟨false,700272⟩,⟨false,705611⟩⟩,
        ⟨⟨true,72733⟩,⟨true,72026⟩⟩, ⟨⟨false,7487⟩,⟨false,7608⟩⟩, ⟨⟨true,821⟩,⟨true,769⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,924795412886⟩,⟨false,925378639246⟩⟩,
        ⟨⟨true,82325442504⟩,⟨true,82222267162⟩⟩, ⟨⟨false,7564445673⟩,⟨false,7580578233⟩⟩,
        ⟨⟨true,719646498⟩,⟨true,717343057⟩⟩, ⟨⟨false,69824112⟩,⟨false,70136773⟩⟩,
        ⟨⟨true,6988802⟩,⟨true,6947566⟩⟩, ⟨⟨false,704040⟩,⟨false,709411⟩⟩,
        ⟨⟨true,73135⟩,⟨true,72421⟩⟩, ⟨⟨false,7530⟩,⟨false,7650⟩⟩, ⟨⟨true,826⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1598236112608⟩,⟨false,1598971384052⟩⟩, [
        ⟨⟨false,1594031595441⟩,⟨false,1594770187746⟩⟩,
        ⟨⟨true,103102717202⟩,⟨true,102953381707⟩⟩, ⟨⟨false,8377639213⟩,⟨false,8398017735⟩⟩,
        ⟨⟨true,754370178⟩,⟨true,751762618⟩⟩, ⟨⟨false,71266123⟩,⟨false,71599292⟩⟩,
        ⟨⟨true,7042014⟩,⟨true,6999458⟩⟩, ⟨⟨false,704687⟩,⟨false,710173⟩⟩,
        ⟨⟨true,72992⟩,⟨true,72235⟩⟩, ⟨⟨false,7480⟩,⟨false,7649⟩⟩, ⟨⟨true,853⟩,⟨true,753⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1598236112608⟩,⟨false,1598971384052⟩⟩,
        ⟨⟨true,103480374459⟩,⟨true,103330548604⟩⟩, ⟨⟨false,8413398639⟩,⟨false,8433868135⟩⟩,
        ⟨⟨true,757896534⟩,⟨true,755275180⟩⟩, ⟨⟨false,71619818⟩,⟨false,71954920⟩⟩,
        ⟨⟨true,7078552⟩,⟨true,7035731⟩⟩, ⟨⟨false,708462⟩,⟨false,713979⟩⟩,
        ⟨⟨true,73395⟩,⟨true,72632⟩⟩, ⟨⟨false,7523⟩,⟨false,7691⟩⟩, ⟨⟨true,858⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2037443638563⟩,⟨false,2038279351540⟩⟩, [
        ⟨⟨false,2033021841757⟩,⟨false,2033861098191⟩⟩,
        ⟨⟨true,91443177003⟩,⟨true,91262793904⟩⟩, ⟨⟨false,8810853735⟩,⟨false,8833053784⟩⟩,
        ⟨⟨true,735958505⟩,⟨true,733220845⟩⟩, ⟨⟨false,72107524⟩,⟨false,72449786⟩⟩,
        ⟨⟨true,7001803⟩,⟨true,6958590⟩⟩, ⟨⟨false,706651⟩,⟨false,712217⟩⟩,
        ⟨⟨true,72912⟩,⟨true,72107⟩⟩, ⟨⟨false,7467⟩,⟨false,7684⟩⟩, ⟨⟨true,869⟩,⟨true,721⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2037443638563⟩,⟨false,2038279351540⟩⟩,
        ⟨⟨true,91811572326⟩,⟨true,91630735905⟩⟩, ⟨⟨false,8847035344⟩,⟨false,8869328443⟩⟩,
        ⟨⟨true,739464671⟩,⟨true,736713037⟩⟩, ⟨⟨false,72462214⟩,⟨false,72806424⟩⟩,
        ⟨⟨true,7038290⟩,⟨true,6994812⟩⟩, ⟨⟨false,710429⟩,⟨false,716026⟩⟩,
        ⟨⟨true,73315⟩,⟨true,72504⟩⟩, ⟨⟨false,7510⟩,⟨false,7726⟩⟩, ⟨⟨true,874⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2293978995738⟩,⟨false,2294987710810⟩⟩, [
        ⟨⟨false,2288597012540⟩,⟨false,2289609816400⟩⟩,
        ⟨⟨true,69749342632⟩,⟨true,69539429333⟩⟩, ⟨⟨false,10724757857⟩,⟨false,10750519325⟩⟩,
        ⟨⟨true,560961323⟩,⟨true,557795430⟩⟩, ⟨⟨false,88624909⟩,⟨false,89024994⟩⟩,
        ⟨⟨true,5399103⟩,⟨true,5348222⟩⟩, ⟨⟨false,865834⟩,⟨false,872425⟩⟩,
        ⟨⟨true,56801⟩,⟨true,55837⟩⟩, ⟨⟨false,9109⟩,⟨false,9381⟩⟩, ⟨⟨true,720⟩,⟨true,522⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2293978995738⟩,⟨false,2294987710810⟩⟩,
        ⟨⟨true,70029928242⟩,⟨true,69819567541⟩⟩, ⟨⟨false,10769232995⟩,⟨false,10795086731⟩⟩,
        ⟨⟨true,563662935⟩,⟨true,560481592⟩⟩, ⟨⟨false,89059507⟩,⟨false,89461835⟩⟩,
        ⟨⟨true,5427496⟩,⟨true,5376307⟩⟩, ⟨⟨false,870446⟩,⟨false,877073⟩⟩,
        ⟨⟨true,57119⟩,⟨true,56148⟩⟩, ⟨⟨false,9160⟩,⟨false,9430⟩⟩, ⟨⟨true,724⟩,⟨true,526⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,927712935936⟩,⟨true,893353197568⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,927712935936⟩,⟨true,893353197568⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z4B1
