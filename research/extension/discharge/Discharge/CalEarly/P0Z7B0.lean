import Discharge.CalEarly.P0Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z7B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z7D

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

private def midA : Iv := ⟨⟨true,141733920768⟩,⟨true,135291469824⟩⟩
private def halfA : Iv := ⟨⟨false,3622493229450⟩,⟨false,3622494706342⟩⟩
private def midB : Iv := ⟨⟨false,7145370852994⟩,⟨false,7151894350223⟩⟩
private def halfB : Iv := ⟨⟨false,3664611544312⟩,⟨false,3664691113707⟩⟩
private def midDiff : Iv := ⟨⟨true,7287185820047⟩,⟨true,7287104773762⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609996698484⟩,⟨true,3609954222940⟩⟩,
    ⟨⟨false,128620084989⟩,⟨false,128620086951⟩⟩, ⟨⟨true,8810780⟩,⟨true,8410276⟩⟩,
    ⟨⟨true,22856165⟩,⟨true,22856058⟩⟩, ⟨⟨false,10162⟩,⟨false,10649⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30109⟩⟩, ⟨⟨true,14⟩,⟨true,11⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609950990439⟩,⟨false,3610000007916⟩⟩,
    ⟨⟨false,128640016181⟩,⟨false,128640200762⟩⟩, ⟨⟨false,429778845⟩,⟨false,430147089⟩⟩,
    ⟨⟨true,20312541⟩,⟨true,20308467⟩⟩, ⟨⟨true,478869⟩,⟨true,478518⟩⟩,
    ⟨⟨false,23971⟩,⟨false,23985⟩⟩, ⟨⟨false,524⟩,⟨false,528⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,478818518217⟩,⟨false,479105880915⟩⟩, [
        ⟨⟨false,476946414832⟩,⟨false,477234453613⟩⟩,
        ⟨⟨true,41469911968⟩,⟨true,41422232447⟩⟩, ⟨⟨false,3732189618⟩,⟨false,3738153440⟩⟩,
        ⟨⟨true,348443979⟩,⟨true,347585791⟩⟩, ⟨⟨false,33326470⟩,⟨false,33444479⟩⟩,
        ⟨⟨true,3291398⟩,⟨true,3275632⟩⟩, ⟨⟨false,328716⟩,⟨false,330808⟩⟩,
        ⟨⟨true,33845⟩,⟨true,33549⟩⟩, ⟨⟨false,3456⟩,⟨false,3525⟩⟩, ⟨⟨true,392⟩,⟨true,340⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,478818518217⟩,⟨false,479105880915⟩⟩,
        ⟨⟨true,41644299762⟩,⟨true,41596681670⟩⟩, ⟨⟨false,3748910283⟩,⟨false,3754900818⟩⟩,
        ⟨⟨true,350092353⟩,⟨true,349229371⟩⟩, ⟨⟨false,33491444⟩,⟨false,33610148⟩⟩,
        ⟨⟨true,3308339⟩,⟨true,3292482⟩⟩, ⟨⟨false,330464⟩,⟨false,332567⟩⟩,
        ⟨⟨true,34033⟩,⟨true,33735⟩⟩, ⟨⟨false,3476⟩,⟨false,3546⟩⟩, ⟨⟨true,393⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1016522261671⟩,⟨false,1016930640628⟩⟩, [
        ⟨⟨false,1014348615775⟩,⟨false,1014758736968⟩⟩,
        ⟨⟨true,57027283301⟩,⟨true,56952724738⟩⟩, ⟨⟨false,4332663820⟩,⟨false,4341105330⟩⟩,
        ⟨⟨true,374795936⟩,⟨true,373754832⟩⟩, ⟨⟨false,34543529⟩,⟨false,34674547⟩⟩,
        ⟨⟨true,3351277⟩,⟨true,3334574⟩⟩, ⟨⟨false,331638⟩,⟨false,333826⟩⟩,
        ⟨⟨true,34024⟩,⟨true,33680⟩⟩, ⟨⟨false,3446⟩,⟨false,3563⟩⟩, ⟨⟨true,424⟩,⟨true,324⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1016522261671⟩,⟨false,1016930640628⟩⟩,
        ⟨⟨true,57214778900⟩,⟨true,57140341485⟩⟩, ⟨⟨false,4349994820⟩,⟨false,4358466677⟩⟩,
        ⟨⟨true,376474175⟩,⟨true,375427996⟩⟩, ⟨⟨false,34709979⟩,⟨false,34841713⟩⟩,
        ⟨⟨true,3368296⟩,⟨true,3351499⟩⟩, ⟨⟨false,333389⟩,⟨false,335590⟩⟩,
        ⟨⟨true,34212⟩,⟨true,33866⟩⟩, ⟨⟨false,3466⟩,⟨false,3584⟩⟩, ⟨⟨true,425⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1558667342520⟩,⟨false,1559198307716⟩⟩, [
        ⟨⟨false,1556187597091⟩,⟨false,1556721389876⟩⟩,
        ⟨⟨true,41296864031⟩,⟨true,41195498327⟩⟩, ⟨⟨false,4942205407⟩,⟨false,4953168386⟩⟩,
        ⟨⟨true,348188091⟩,⟨true,346960666⟩⟩, ⟨⟨false,35782681⟩,⟨false,35926958⟩⟩,
        ⟨⟨true,3291193⟩,⟨true,3273532⟩⟩, ⟨⟨false,334618⟩,⟨false,336907⟩⟩,
        ⟨⟨true,33892⟩,⟨true,33497⟩⟩, ⟨⟨false,3436⟩,⟨false,3601⟩⟩, ⟨⟨true,440⟩,⟨true,292⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1558667342520⟩,⟨false,1559198307716⟩⟩,
        ⟨⟨true,41470971297⟩,⟨true,41369787285⟩⟩, ⟨⟨false,4960157814⟩,⟨false,4971154861⟩⟩,
        ⟨⟨true,349836178⟩,⟨true,348603386⟩⟩, ⟨⟨false,35950636⟩,⟨false,36095651⟩⟩,
        ⟨⟨true,3308138⟩,⟨true,3290378⟩⟩, ⟨⟨false,336373⟩,⟨false,338675⟩⟩,
        ⟨⟨true,34079⟩,⟨true,33683⟩⟩, ⟨⟨false,3456⟩,⟨false,3622⟩⟩, ⟨⟨true,441⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049449276141⟩,⟨false,2050275866631⟩⟩, [
        ⟨⟨false,2045045724737⟩,⟨false,2045875855235⟩⟩,
        ⟨⟨false,1216978183⟩,⟨false,1367040985⟩⟩, ⟨⟨false,8777415301⟩,⟨false,8794542312⟩⟩,
        ⟨⟨false,9381998⟩,⟨false,11497071⟩⟩, ⟨⟨false,70099324⟩,⟨false,70365665⟩⟩,
        ⟨⟨false,84580⟩,⟨false,118551⟩⟩, ⟨⟨false,673635⟩,⟨false,678085⟩⟩,
        ⟨⟨false,732⟩,⟨false,1433⟩⟩, ⟨⟨false,7008⟩,⟨false,7244⟩⟩, ⟨⟨true,87⟩,⟨false,113⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049449276141⟩,⟨false,2050275866631⟩⟩,
        ⟨⟨false,1222334390⟩,⟨false,1372149741⟩⟩, ⟨⟨false,8812583834⟩,⟨false,8829775489⟩⟩,
        ⟨⟨false,9427743⟩,⟨false,11553154⟩⟩, ⟨⟨false,70437416⟩,⟨false,70705221⟩⟩,
        ⟨⟨false,85024⟩,⟨false,119186⟩⟩, ⟨⟨false,677190⟩,⟨false,681665⟩⟩,
        ⟨⟨false,734⟩,⟨false,1440⟩⟩, ⟨⟨false,7046⟩,⟨false,7285⟩⟩, ⟨⟨true,84⟩,⟨false,108⟩⟩,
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
    ⟨true, ⟨⟨false,927618055968⟩,⟨false,928202820325⟩⟩, [
        ⟨⟨false,923823578959⟩,⟨false,924411321858⟩⟩,
        ⟨⟨true,82260648216⟩,⟨true,82158498492⟩⟩, ⟨⟨false,7560485885⟩,⟨false,7576423044⟩⟩,
        ⟨⟨true,719416654⟩,⟨true,717140733⟩⟩, ⟨⟨false,69821125⟩,⟨false,70130287⟩⟩,
        ⟨⟨true,6989771⟩,⟨true,6948951⟩⟩, ⟨⟨false,704360⟩,⟨false,709676⟩⟩,
        ⟨⟨true,73182⟩,⟨true,72475⟩⟩, ⟨⟨false,7538⟩,⟨false,7656⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,927618055968⟩,⟨false,928202820325⟩⟩,
        ⟨⟨true,82620873856⟩,⟨true,82518296523⟩⟩, ⟨⟨false,7595519916⟩,⟨false,7611541737⟩⟩,
        ⟨⟨true,722917095⟩,⟨true,720627886⟩⟩, ⟨⟨false,70174633⟩,⟨false,70485700⟩⟩,
        ⟨⟨true,7026409⟩,⟨true,6985334⟩⟩, ⟨⟨false,708151⟩,⟨false,713504⟩⟩,
        ⟨⟨true,73584⟩,⟨true,72872⟩⟩, ⟨⟨false,7577⟩,⟨false,7701⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1601778823369⟩,⟨false,1602516086844⟩⟩, [
        ⟨⟨false,1597557415377⟩,⟨false,1598297860106⟩⟩,
        ⟨⟨true,103452142860⟩,⟨true,103304047684⟩⟩, ⟨⟨false,8411543863⟩,⟨false,8431776846⟩⟩,
        ⟨⟨true,757784681⟩,⟨true,755193043⟩⟩, ⟨⟨false,71623753⟩,⟨false,71955247⟩⟩,
        ⟨⟨true,7079915⟩,⟨true,7037516⟩⟩, ⟨⟨false,708805⟩,⟨false,714266⟩⟩,
        ⟨⟨true,73443⟩,⟨true,72686⟩⟩, ⟨⟨false,7531⟩,⟨false,7697⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1601778823369⟩,⟨false,1602516086844⟩⟩,
        ⟨⟨true,103831519942⟩,⟨true,103682926735⟩⟩, ⟨⟨false,8447481941⟩,⟨false,8467806414⟩⟩,
        ⟨⟨true,761330101⟩,⟨true,758724630⟩⟩, ⟨⟨false,71979499⟩,⟨false,72312942⟩⟩,
        ⟨⟨true,7116670⟩,⟨true,7074016⟩⟩, ⟨⟨false,712602⟩,⟨false,718101⟩⟩,
        ⟨⟨true,73845⟩,⟨true,73084⟩⟩, ⟨⟨false,7570⟩,⟨false,7742⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2040576875860⟩,⟨false,2041414738848⟩⟩, [
        ⟨⟨false,2036138977324⟩,⟨false,2036980230558⟩⟩,
        ⟨⟨true,91824900116⟩,⟨true,91646254662⟩⟩, ⟨⟨false,8843210169⟩,⟨false,8865234068⟩⟩,
        ⟨⟨true,739452632⟩,⟨true,736732805⟩⟩, ⟨⟨false,72460908⟩,⟨false,72801375⟩⟩,
        ⟨⟨true,7039935⟩,⟨true,6996888⟩⟩, ⟨⟨false,710756⟩,⟨false,716297⟩⟩,
        ⟨⟨true,73363⟩,⟨true,72558⟩⟩, ⟨⟨false,7518⟩,⟨false,7732⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2040576875860⟩,⟨false,2041414738848⟩⟩,
        ⟨⟨true,92195055768⟩,⟨true,92015948950⟩⟩, ⟨⟨false,8879568279⟩,⟨false,8901685741⟩⟩,
        ⟨⟨true,742977973⟩,⟨true,740244143⟩⟩, ⟨⟨false,72817643⟩,⟨false,73160073⟩⟩,
        ⟨⟨true,7076640⟩,⟨true,7033337⟩⟩, ⟨⟨false,714558⟩,⟨false,720136⟩⟩,
        ⟨⟨true,73765⟩,⟨true,72956⟩⟩, ⟨⟨false,7557⟩,⟨false,7777⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2296354785570⟩,⟨false,2297365322729⟩⟩, [
        ⟨⟨false,2290960577939⟩,⟨false,2291975025830⟩⟩,
        ⟨⟨true,70207008657⟩,⟨true,69999211959⟩⟩, ⟨⟨false,10749435041⟩,⟨false,10774960312⟩⟩,
        ⟨⟨true,565240045⟩,⟨true,562100255⟩⟩, ⟨⟨false,88897031⟩,⟨false,89294256⟩⟩,
        ⟨⟨true,5445776⟩,⟨true,5395191⟩⟩, ⟨⟨false,869028⟩,⟨false,875582⟩⟩,
        ⟨⟨true,57351⟩,⟨true,56390⟩⟩, ⟨⟨false,9148⟩,⟨false,9417⟩⟩, ⟨⟨true,727⟩,⟨true,531⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2296354785570⟩,⟨false,2297365322729⟩⟩,
        ⟨⟨true,70489750615⟩,⟨true,70281497311⟩⟩, ⟨⟨false,10794045661⟩,⟨false,10819663730⟩⟩,
        ⟨⟨true,567965115⟩,⟨true,564809909⟩⟩, ⟨⟨false,89333217⟩,⟨false,89732695⟩⟩,
        ⟨⟨true,5474435⟩,⟨true,5423550⟩⟩, ⟨⟨false,873659⟩,⟨false,880254⟩⟩,
        ⟨⟨true,57666⟩,⟨true,56700⟩⟩, ⟨⟨false,9196⟩,⟨false,9472⟩⟩, ⟨⟨true,729⟩,⟨true,533⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,755914244096⟩,⟨true,721554505728⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,755914244096⟩,⟨true,721554505728⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z7B0
