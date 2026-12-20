import Discharge.CalEarly.P0Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z8B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z8D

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

private def midA : Iv := ⟨⟨true,128849018880⟩,⟨true,115964116992⟩⟩
private def halfA : Iv := ⟨⟨false,3622489210945⟩,⟨false,3622491821263⟩⟩
private def midB : Iv := ⟨⟨false,7158403788249⟩,⟨false,7171450090128⟩⟩
private def halfB : Iv := ⟨⟨false,3664763596183⟩,⟨false,3664922385859⟩⟩
private def midDiff : Iv := ⟨⟨true,7287414207120⟩,⟨true,7287252807129⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3610124455996⟩,⟨true,3610039044989⟩⟩,
    ⟨⟨false,128620088808⟩,⟨false,128620092272⟩⟩, ⟨⟨true,8009827⟩,⟨true,7208825⟩⟩,
    ⟨⟨true,22856445⟩,⟨true,22856259⟩⟩, ⟨⟨false,8710⟩,⟨false,9682⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30110⟩⟩, ⟨⟨true,12⟩,⟨true,10⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3610033502452⟩,⟨false,3610130306320⟩⟩,
    ⟨⟨false,128640327032⟩,⟨false,128640693295⟩⟩, ⟨⟨false,430515254⟩,⟨false,431251487⟩⟩,
    ⟨⟨true,20304563⟩,⟨true,20296430⟩⟩, ⟨⟨true,479906⟩,⟨true,479210⟩⟩,
    ⟨⟨false,23944⟩,⟨false,23968⟩⟩, ⟨⟨false,525⟩,⟨false,529⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,479368276872⟩,⟨false,479931345070⟩⟩, [
        ⟨⟨false,477493872617⟩,⟨false,478058093430⟩⟩,
        ⟨⟨true,41544127933⟩,⟨true,41452824973⟩⟩, ⟨⟨false,3733521813⟩,⟨false,3745064137⟩⟩,
        ⟨⟨true,349106183⟩,⟨true,347584551⟩⟩, ⟨⟨false,33314802⟩,⟨false,33509515⟩⟩,
        ⟨⟨true,3297917⟩,⟨true,3273377⟩⟩, ⟨⟨false,328381⟩,⟨false,331472⟩⟩,
        ⟨⟨true,33916⟩,⟨true,33506⟩⟩, ⟨⟨false,3451⟩,⟨false,3533⟩⟩, ⟨⟨true,393⟩,⟨true,340⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,479368276872⟩,⟨false,479931345070⟩⟩,
        ⟨⟨true,41718699549⟩,⟨true,41627420925⟩⟩, ⟨⟨false,3750250154⟩,⟨false,3761830504⟩⟩,
        ⟨⟨true,350756497⟩,⟨true,349228321⟩⟩, ⟨⟨false,33479734⟩,⟨false,33675384⟩⟩,
        ⟨⟨true,3314880⟩,⟨true,3290214⟩⟩, ⟨⟨false,330124⟩,⟨false,333236⟩⟩,
        ⟨⟨true,34099⟩,⟨true,33687⟩⟩, ⟨⟨false,3472⟩,⟨false,3556⟩⟩, ⟨⟨true,395⟩,⟨true,342⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1017277523552⟩,⟨false,1018064517084⟩⟩, [
        ⟨⟨false,1015101389771⟩,⟨false,1015891127555⟩⟩,
        ⟨⟨true,57113941342⟩,⟨true,56970602200⟩⟩, ⟨⟨false,4333145856⟩,⟨false,4348564692⟩⟩,
        ⟨⟨true,375483940⟩,⟨true,373700203⟩⟩, ⟨⟨false,34528595⟩,⟨false,34740850⟩⟩,
        ⟨⟨true,3357862⟩,⟨true,3332123⟩⟩, ⟨⟨false,331288⟩,⟨false,334495⟩⟩,
        ⟨⟨true,34095⟩,⟨true,33636⟩⟩, ⟨⟨false,3440⟩,⟨false,3571⟩⟩, ⟨⟨true,425⟩,⟨true,324⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1017277523552⟩,⟨false,1018064517084⟩⟩,
        ⟨⟨true,57301609884⟩,⟨true,57158362653⟩⟩, ⟨⟨false,4350483930⟩,⟨false,4365944620⟩⟩,
        ⟨⟨true,377164105⟩,⟨true,375373503⟩⟩, ⟨⟨false,34694997⟩,⟨false,34908212⟩⟩,
        ⟨⟨true,3374901⟩,⟨true,3349035⟩⟩, ⟨⟨false,333035⟩,⟨false,336263⟩⟩,
        ⟨⟨true,34278⟩,⟨true,33818⟩⟩, ⟨⟨false,3461⟩,⟨false,3594⟩⟩, ⟨⟨true,427⟩,⟨true,326⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1559111163828⟩,⟨false,1560124471934⟩⟩, [
        ⟨⟨false,1556628588711⟩,⟨false,1557646256839⟩⟩,
        ⟨⟨true,41396120087⟩,⟨true,41200597194⟩⟩, ⟨⟨false,4942133716⟩,⟨false,4961488273⟩⟩,
        ⟨⟨true,348902170⟩,⟨true,346851731⟩⟩, ⟨⟨false,35766464⟩,⟨false,35996596⟩⟩,
        ⟨⟨true,3297844⟩,⟨true,3270880⟩⟩, ⟨⟨false,334264⟩,⟨false,337588⟩⟩,
        ⟨⟨true,33963⟩,⟨true,33452⟩⟩, ⟨⟨false,3430⟩,⟨false,3609⟩⟩, ⟨⟨true,441⟩,⟨true,292⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1559111163828⟩,⟨false,1560124471934⟩⟩,
        ⟨⟨true,41570389324⟩,⟨true,41375026791⟩⟩, ⟨⟨false,4960093614⟩,⟨false,4979493940⟩⟩,
        ⟨⟨true,350552165⟩,⟨true,348494534⟩⟩, ⟨⟨false,35934372⟩,⟨false,36165490⟩⟩,
        ⟨⟨true,3314805⟩,⟨true,3287714⟩⟩, ⟨⟨false,336015⟩,⟨false,339360⟩⟩,
        ⟨⟨true,34146⟩,⟨true,33634⟩⟩, ⟨⟨false,3451⟩,⟨false,3632⟩⟩, ⟨⟨true,443⟩,⟨true,294⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049048542942⟩,⟨false,2050638515066⟩⟩, [
        ⟨⟨false,2044644040905⟩,⟨false,2046239566069⟩⟩,
        ⟨⟨false,1041725423⟩,⟨false,1330484285⟩⟩, ⟨⟨false,8770266674⟩,⟨false,8801481410⟩⟩,
        ⟨⟨false,7989774⟩,⟨false,11605867⟩⟩, ⟨⟨false,70016511⟩,⟨false,70447172⟩⟩,
        ⟨⟨false,71254⟩,⟨false,123515⟩⟩, ⟨⟨false,672598⟩,⟨false,679109⟩⟩,
        ⟨⟨false,588⟩,⟨false,1527⟩⟩, ⟨⟨false,6996⟩,⟨false,7260⟩⟩, ⟨⟨true,88⟩,⟨false,113⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049048542942⟩,⟨false,2050638515066⟩⟩,
        ⟨⟨false,1046730173⟩,⟨false,1335301730⟩⟩, ⟨⟨false,8805423387⟩,⟨false,8836725623⟩⟩,
        ⟨⟨false,8031614⟩,⟨false,11661677⟩⟩, ⟨⟨false,70354349⟩,⟨false,70786968⟩⟩,
        ⟨⟨false,71657⟩,⟨false,124174⟩⟩, ⟨⟨false,676147⟩,⟨false,682699⟩⟩,
        ⟨⟨false,596⟩,⟨false,1535⟩⟩, ⟨⟨false,7035⟩,⟨false,7302⟩⟩, ⟨⟨true,87⟩,⟨false,112⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,928746868751⟩,⟨false,929905201033⟩⟩, [
        ⟨⟨false,924944060697⟩,⟨false,926106482906⟩⟩,
        ⟨⟨true,82455140756⟩,⟨true,82259427901⟩⟩, ⟨⟨false,7569867647⟩,⟨false,7598068910⟩⟩,
        ⟨⟨true,721803324⟩,⟨true,718036304⟩⟩, ⟨⟨false,69908526⟩,⟨false,70393435⟩⟩,
        ⟨⟨true,7018893⟩,⟨true,6957640⟩⟩, ⟨⟨false,705232⟩,⟨false,712918⟩⟩,
        ⟨⟨true,73545⟩,⟨true,72560⟩⟩, ⟨⟨false,7547⟩,⟨false,7696⟩⟩, ⟨⟨true,830⟩,⟨true,776⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,928746868751⟩,⟨false,929905201033⟩⟩,
        ⟨⟨true,82816228387⟩,⟨true,82620008653⟩⟩, ⟨⟨false,7604977206⟩,⟨false,7633287709⟩⟩,
        ⟨⟨true,725315259⟩,⟨true,721530907⟩⟩, ⟨⟨false,70262776⟩,⟨false,70750165⟩⟩,
        ⟨⟨true,7055692⟩,⟨true,6994095⟩⟩, ⟨⟨false,709034⟩,⟨false,716761⟩⟩,
        ⟨⟨true,73949⟩,⟨true,72962⟩⟩, ⟨⟨false,7588⟩,⟨false,7740⟩⟩, ⟨⟨true,836⟩,⟨true,780⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1603195589119⟩,⟨false,1604651806279⟩⟩, [
        ⟨⟨false,1598964712574⟩,⟨false,1600425989408⟩⟩,
        ⟨⟨true,103692544422⟩,⟨true,103415399066⟩⟩, ⟨⟨false,8421369254⟩,⟨false,8455994315⟩⟩,
        ⟨⟨true,760316824⟩,⟨true,756108494⟩⟩, ⟨⟨false,71712068⟩,⟨false,72226707⟩⟩,
        ⟨⟨true,7109515⟩,⟨true,7046250⟩⟩, ⟨⟨false,709680⟩,⟨false,717537⟩⟩,
        ⟨⟨true,73806⟩,⟨true,72772⟩⟩, ⟨⟨false,7540⟩,⟨false,7737⟩⟩, ⟨⟨true,862⟩,⟨true,760⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1603195589119⟩,⟨false,1604651806279⟩⟩,
        ⟨⟨true,104072818641⟩,⟨true,103795108270⟩⟩, ⟨⟨false,8457384998⟩,⟨false,8492126455⟩⟩,
        ⟨⟨true,763873896⟩,⟨true,759647632⟩⟩, ⟨⟨false,72068567⟩,⟨false,72585728⟩⟩,
        ⟨⟨true,7146432⟩,⟨true,7082819⟩⟩, ⟨⟨false,713489⟩,⟨false,721386⟩⟩,
        ⟨⟨true,74210⟩,⟨true,73174⟩⟩, ⟨⟨false,7581⟩,⟨false,7781⟩⟩, ⟨⟨true,868⟩,⟨true,764⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2041748054853⟩,⟨false,2043386927856⟩⟩, [
        ⟨⟨false,2037300857908⟩,⟨false,2038945444280⟩⟩,
        ⟨⟨true,92092769058⟩,⟨true,91762826048⟩⟩, ⟨⟨false,8851678633⟩,⟨false,8889240339⟩⟩,
        ⟨⟨true,742056401⟩,⟨true,737657397⟩⟩, ⟨⟨false,72545321⟩,⟨false,73072425⟩⟩,
        ⟨⟨true,7069752⟩,⟨true,7005640⟩⟩, ⟨⟨false,711620⟩,⟨false,719567⟩⟩,
        ⟨⟨true,73727⟩,⟨true,72644⟩⟩, ⟨⟨false,7527⟩,⟨false,7772⟩⟩, ⟨⟨true,878⟩,⟨true,728⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2041748054853⟩,⟨false,2043386927856⟩⟩,
        ⟨⟨true,92463838858⟩,⟨true,92133373972⟩⟩, ⟨⟨false,8888113262⟩,⟨false,8925793567⟩⟩,
        ⟨⟨true,745593468⟩,⟨true,741176326⟩⟩, ⟨⟨false,72902808⟩,⟨false,73432445⟩⟩,
        ⟨⟨true,7106619⟩,⟨true,7042159⟩⟩, ⟨⟨false,715433⟩,⟨false,723419⟩⟩,
        ⟨⟨true,74131⟩,⟨true,73046⟩⟩, ⟨⟨false,7568⟩,⟨false,7816⟩⟩, ⟨⟨true,884⟩,⟨true,732⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2297072299970⟩,⟨false,2299035115561⟩⟩, [
        ⟨⟨false,2291670558069⟩,⟨false,2293639942815⟩⟩,
        ⟨⟨true,70525131732⟩,⟨true,70141572185⟩⟩, ⟨⟨false,10752498565⟩,⟨false,10796668391⟩⟩,
        ⟨⟨true,568420194⟩,⟨true,563236657⟩⟩, ⟨⟨false,88919798⟩,⟨false,89545215⟩⟩,
        ⟨⟨true,5482239⟩,⟨true,5405892⟩⟩, ⟨⟨false,869167⟩,⟨false,878656⟩⟩,
        ⟨⟨true,57792⟩,⟨true,56496⟩⟩, ⟨⟨false,9148⟩,⟨false,9455⟩⟩, ⟨⟨true,731⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2297072299970⟩,⟨false,2299035115561⟩⟩,
        ⟨⟨true,70808993521⟩,⟨true,70424900958⟩⟩, ⟨⟨false,10797162394⟩,⟨false,10841455646⟩⟩,
        ⟨⟨true,571159597⟩,⟨true,565955607⟩⟩, ⟨⟨false,89356444⟩,⟨false,89984810⟩⟩,
        ⟨⟨true,5511094⟩,⟨true,5434339⟩⟩, ⟨⟨false,873808⟩,⟨false,883342⟩⟩,
        ⟨⟨true,58113⟩,⟨true,56809⟩⟩, ⟨⟨false,9198⟩,⟨false,9510⟩⟩, ⟨⟨true,737⟩,⟨true,535⟩⟩,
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
        (hz : (⟨⟨true,687194767360⟩,⟨true,618475290624⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,687194767360⟩,⟨true,618475290624⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z8B0
