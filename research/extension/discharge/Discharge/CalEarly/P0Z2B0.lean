import Discharge.CalEarly.P0Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z2B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z2D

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

private def midA : Iv := ⟨⟨true,193273528320⟩,⟨true,190052302848⟩⟩
private def halfA : Iv := ⟨⟨false,3622507972532⟩,⟨false,3622508994337⟩⟩
private def midB : Iv := ⟨⟨false,7093236429192⟩,⟨false,7096498749296⟩⟩
private def halfB : Iv := ⟨⟨false,3664001984979⟩,⟨false,3664042057809⟩⟩
private def midDiff : Iv := ⟨⟨true,7286551052144⟩,⟨true,7286509957512⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609638496005⟩,⟨true,3609617582210⟩⟩,
    ⟨⟨false,128620066087⟩,⟨false,128620067445⟩⟩, ⟨⟨true,12014550⟩,⟨true,11814290⟩⟩,
    ⟨⟨true,22855141⟩,⟨true,22855066⟩⟩, ⟨⟨false,14275⟩,⟨false,14520⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨true,18⟩,⟨true,16⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609615313302⟩,⟨false,3609640784070⟩⟩,
    ⟨⟨false,128638760560⟩,⟨false,128638855303⟩⟩, ⟨⟨false,426831252⟩,⟨false,427015582⟩⟩,
    ⟨⟨true,20344475⟩,⟨true,20342428⟩⟩, ⟨⟨true,475924⟩,⟨true,475744⟩⟩,
    ⟨⟨false,24046⟩,⟨false,24055⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476625865514⟩,⟨false,476774926658⟩⟩, [
        ⟨⟨false,474762930435⟩,⟨false,474912421419⟩⟩,
        ⟨⟨true,41260817191⟩,⟨true,41235016941⟩⟩, ⟨⟨false,3715544546⟩,⟨false,3718698127⟩⟩,
        ⟨⟨true,346581361⟩,⟨true,346058452⟩⟩, ⟨⟨false,33182597⟩,⟨false,33261735⟩⟩,
        ⟨⟨true,3273095⟩,⟨true,3261786⟩⟩, ⟨⟨false,327364⟩,⟨false,328941⟩⟩,
        ⟨⟨true,33654⟩,⟨true,33416⟩⟩, ⟨⟨false,3444⟩,⟨false,3506⟩⟩, ⟨⟨true,389⟩,⟨true,339⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476625865514⟩,⟨false,476774926658⟩⟩,
        ⟨⟨true,41434346748⟩,⟨true,41408625512⟩⟩, ⟨⟨false,3732186494⟩,⟨false,3735360527⟩⟩,
        ⟨⟨true,348221223⟩,⟨true,347694430⟩⟩, ⟨⟨false,33346823⟩,⟨false,33426536⟩⟩,
        ⟨⟨true,3289948⟩,⟨true,3278560⟩⟩, ⟨⟨false,329098⟩,⟨false,330693⟩⟩,
        ⟨⟨true,33838⟩,⟨true,33599⟩⟩, ⟨⟨false,3462⟩,⟨false,3526⟩⟩, ⟨⟨true,392⟩,⟨true,343⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1013508607527⟩,⟨false,1013727109256⟩⟩, [
        ⟨⟨false,1011344861133⟩,⟨false,1011564592249⟩⟩,
        ⟨⟨true,56783059932⟩,⟨true,56742965328⟩⟩, ⟨⟨false,4315177174⟩,⟨false,4320100975⟩⟩,
        ⟨⟨true,372860480⟩,⟨true,372194841⟩⟩, ⟨⟨false,34398392⟩,⟨false,34488233⟩⟩,
        ⟨⟨true,3332794⟩,⟨true,3320682⟩⟩, ⟨⟨false,330283⟩,⟨false,331952⟩⟩,
        ⟨⟨true,33833⟩,⟨true,33547⟩⟩, ⟨⟨false,3434⟩,⟨false,3544⟩⟩, ⟨⟨true,421⟩,⟨true,323⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1013508607527⟩,⟨false,1013727109256⟩⟩,
        ⟨⟨true,56969672979⟩,⟨true,56929712984⟩⟩, ⟨⟨false,4332428313⟩,⟨false,4337376074⟩⟩,
        ⟨⟨true,374530145⟩,⟨true,373860355⟩⟩, ⟨⟨false,34564091⟩,⟨false,34654526⟩⟩,
        ⟨⟨true,3349724⟩,⟨true,3337531⟩⟩, ⟨⟨false,332021⟩,⟨false,333707⟩⟩,
        ⟨⟨true,34017⟩,⟨true,33730⟩⟩, ⟨⟨false,3452⟩,⟨false,3564⟩⟩, ⟨⟨true,424⟩,⟨true,327⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556537368207⟩,⟨false,1556826698987⟩⟩, [
        ⟨⟨false,1554067045797⟩,⟨false,1554358427401⟩⟩,
        ⟨⟨true,41016949674⟩,⟨true,40962816710⟩⟩, ⟨⟨false,4926286984⟩,⟨false,4933028090⟩⟩,
        ⟨⟨true,346178976⟩,⟨true,345366916⟩⟩, ⟨⟨false,35641148⟩,⟨false,35741968⟩⟩,
        ⟨⟨true,3272528⟩,⟨true,3259592⟩⟩, ⟨⟨false,333272⟩,⟨false,335034⟩⟩,
        ⟨⟨true,33700⟩,⟨true,33364⟩⟩, ⟨⟨false,3424⟩,⟨false,3582⟩⟩, ⟨⟨true,437⟩,⟨true,291⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556537368207⟩,⟨false,1556826698987⟩⟩,
        ⟨⟨true,41190149402⟩,⟨true,41136207800⟩⟩, ⟨⟨false,4944160805⟩,⟨false,4950929507⟩⟩,
        ⟨⟨true,347818421⟩,⟨true,347001934⟩⟩, ⟨⟨false,35808354⟩,⟨false,35909788⟩⟩,
        ⟨⟨true,3289381⟩,⟨true,3276362⟩⟩, ⟨⟨false,335013⟩,⟨false,336794⟩⟩,
        ⟨⟨true,33882⟩,⟨true,33547⟩⟩, ⟨⟨false,3442⟩,⟨false,3602⟩⟩, ⟨⟨true,440⟩,⟨true,295⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049720201734⟩,⟨false,2050165098829⟩⟩, [
        ⟨⟨false,2045316849414⟩,⟨false,2045764270541⟩⟩,
        ⟨⟨false,1712491774⟩,⟨false,1793036313⟩⟩, ⟨⟨false,8781560691⟩,⟨false,8791626234⟩⟩,
        ⟨⟨false,13312039⟩,⟨false,14674496⟩⟩, ⟨⟨false,70146214⟩,⟨false,70330165⟩⟩,
        ⟨⟨false,122111⟩,⟨false,146904⟩⟩, ⟨⟨false,674211⟩,⟨false,677624⟩⟩,
        ⟨⟨false,1122⟩,⟨false,1709⟩⟩, ⟨⟨false,7016⟩,⟨false,7240⟩⟩, ⟨⟨true,80⟩,⟨false,114⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049720201734⟩,⟨false,2050165098829⟩⟩,
        ⟨⟨false,1719643857⟩,⟨false,1799911192⟩⟩, ⟨⟨false,8816738036⟩,⟨false,8826856343⟩⟩,
        ⟨⟨false,13375204⟩,⟨false,14746189⟩⟩, ⟨⟨false,70484455⟩,⟨false,70669621⟩⟩,
        ⟨⟨false,122733⟩,⟨false,147699⟩⟩, ⟨⟨false,677763⟩,⟨false,681208⟩⟩,
        ⟨⟨false,1130⟩,⟨false,1714⟩⟩, ⟨⟨false,7054⟩,⟨false,7281⟩⟩, ⟨⟨true,82⟩,⟨false,111⟩⟩,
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
    ⟨true, ⟨⟨false,923108214967⟩,⟨false,923405981423⟩⟩, [
        ⟨⟨false,919335112720⟩,⟨false,919635308320⟩⟩,
        ⟨⟨true,81801515763⟩,⟨true,81746111125⟩⟩, ⟨⟨false,7521452604⟩,⟨false,7531262939⟩⟩,
        ⟨⟨true,714880623⟩,⟨true,713350388⟩⟩, ⟨⟨false,69445019⟩,⟨false,69666153⟩⟩,
        ⟨⟨true,6941510⟩,⟨true,6910952⟩⟩, ⟨⟨false,700460⟩,⟨false,704592⟩⟩,
        ⟨⟨true,72636⟩,⟨true,72069⟩⟩, ⟨⟨false,7496⟩,⟨false,7600⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,923108214967⟩,⟨false,923405981423⟩⟩,
        ⟨⟨true,82159632745⟩,⟨true,82103844121⟩⟩, ⟨⟨false,7556282391⟩,⟨false,7566164666⟩⟩,
        ⟨⟨true,718358404⟩,⟨true,716816956⟩⟩, ⟨⟨false,69796418⟩,⟨false,70019170⟩⟩,
        ⟨⟨true,6977896⟩,⟨true,6947119⟩⟩, ⟨⟨false,704229⟩,⟨false,708388⟩⟩,
        ⟨⟨true,73037⟩,⟨true,72466⟩⟩, ⟨⟨false,7538⟩,⟨false,7640⟩⟩, ⟨⟨true,824⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1596117728300⟩,⟨false,1596494887008⟩⟩, [
        ⟨⟨false,1591919189780⟩,⟨false,1592298657365⟩⟩,
        ⟨⟨true,102927942192⟩,⟨true,102844236607⟩⟩, ⟨⟨false,8370375487⟩,⟨false,8383422012⟩⟩,
        ⟨⟨true,753084290⟩,⟨true,751301017⟩⟩, ⟨⟨false,71242630⟩,⟨false,71482392⟩⟩,
        ⟨⟨true,7031183⟩,⟨true,6999265⟩⟩, ⟨⟨false,704892⟩,⟨false,709158⟩⟩,
        ⟨⟨true,72896⟩,⟨true,72280⟩⟩, ⟨⟨false,7489⟩,⟨false,7641⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1596117728300⟩,⟨false,1596494887008⟩⟩,
        ⟨⟨true,103305146865⟩,⟨true,103220981300⟩⟩, ⟨⟨false,8406105989⟩,⟨false,8419231076⟩⟩,
        ⟨⟨true,756606850⟩,⟨true,754811853⟩⟩, ⟨⟨false,71596260⟩,⟨false,71837677⟩⟩,
        ⟨⟨true,7067684⟩,⟨true,7035545⟩⟩, ⟨⟨false,708668⟩,⟨false,712960⟩⟩,
        ⟨⟨true,73297⟩,⟨true,72677⟩⟩, ⟨⟨false,7531⟩,⟨false,7681⟩⟩, ⟨⟨true,856⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2035612153242⟩,⟨false,2036048547514⟩⟩, [
        ⟨⟨false,2031196568632⟩,⟨false,2031635260648⟩⟩,
        ⟨⟨true,91264994844⟩,⟨true,91161746204⟩⟩, ⟨⟨false,8803653794⟩,⟨false,8817927902⟩⟩,
        ⟨⟨true,734673649⟩,⟨true,732792840⟩⟩, ⟨⟨false,72083789⟩,⟨false,72330814⟩⟩,
        ⟨⟨true,6990993⟩,⟨true,6958523⟩⟩, ⟨⟨false,706856⟩,⟨false,711196⟩⟩,
        ⟨⟨true,72816⟩,⟨true,72152⟩⟩, ⟨⟨false,7476⟩,⟨false,7676⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2035612153242⟩,⟨false,2036048547514⟩⟩,
        ⟨⟨true,91632947956⟩,⟨true,91529272938⟩⟩, ⟨⟨false,8839805935⟩,⟨false,8854160618⟩⟩,
        ⟨⟨true,738176044⟩,⟨true,736283353⟩⟩, ⟨⟨false,72438409⟩,⟨false,72687110⟩⟩,
        ⟨⟨true,7027444⟩,⟨true,6994753⟩⟩, ⟨⟨false,710634⟩,⟨false,715001⟩⟩,
        ⟨⟨true,73217⟩,⟨true,72549⟩⟩, ⟨⟨false,7518⟩,⟨false,7716⟩⟩, ⟨⟨true,872⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2292679023393⟩,⟨false,2293212409939⟩⟩, [
        ⟨⟨false,2287301991548⟩,⟨false,2287838035206⟩⟩,
        ⟨⟨true,69528928172⟩,⟨true,69408644377⟩⟩, ⟨⟨false,10721060393⟩,⟨false,10737297436⟩⟩,
        ⟨⟨true,559375848⟩,⟨true,557254923⟩⟩, ⟨⟨false,88627716⟩,⟨false,88911076⟩⟩,
        ⟨⟨true,5385900⟩,⟨true,5348193⟩⟩, ⟨⟨false,866257⟩,⟨false,871349⟩⟩,
        ⟨⟨true,56687⟩,⟨true,55894⟩⟩, ⟨⟨false,9119⟩,⟨false,9371⟩⟩, ⟨⟨true,718⟩,⟨true,525⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292679023393⟩,⟨false,2293212409939⟩⟩,
        ⟨⟨true,69808964429⟩,⟨true,69688267529⟩⟩, ⟨⟨false,10765515391⟩,⟨false,10781829398⟩⟩,
        ⟨⟨true,562072880⟩,⟨true,559939037⟩⟩, ⟨⟨false,89062320⟩,⟨false,89347582⟩⟩,
        ⟨⟨true,5414247⟩,⟨true,5376287⟩⟩, ⟨⟨false,870871⟩,⟨false,875994⟩⟩,
        ⟨⟨true,56999⟩,⟨true,56203⟩⟩, ⟨⟨false,9171⟩,⟨false,9419⟩⟩, ⟨⟨true,722⟩,⟨true,528⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1030792151040⟩,⟨true,1013612281856⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1030792151040⟩,⟨true,1013612281856⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z2B0
