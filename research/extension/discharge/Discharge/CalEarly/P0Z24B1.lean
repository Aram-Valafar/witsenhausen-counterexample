import Discharge.CalEarly.P0Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z24B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z24D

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

private def midA : Iv := ⟨⟨false,157840048128⟩,⟨false,161061273600⟩⟩
private def halfA : Iv := ⟨⟨false,3622498699078⟩,⟨false,3622499549150⟩⟩
private def midB : Iv := ⟨⟨false,7448586020731⟩,⟨false,7451847994463⟩⟩
private def halfB : Iv := ⟨⟨false,3668247273524⟩,⟨false,3668287171715⟩⟩
private def midDiff : Iv := ⟨⟨true,7290786720863⟩,⟨true,7290745972603⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612031822596⟩,⟨true,3612008831390⟩⟩,
    ⟨⟨false,128620078580⟩,⟨false,128620079712⟩⟩, ⟨⟨false,9811947⟩,⟨false,10012203⟩⟩,
    ⟨⟨true,22855785⟩,⟨true,22855722⟩⟩, ⟨⟨true,12101⟩,⟨true,11856⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30108⟩⟩, ⟨⟨false,13⟩,⟨false,15⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612008833452⟩,⟨false,3612031839874⟩⟩,
    ⟨⟨false,128648062399⟩,⟨false,128648155650⟩⟩, ⟨⟨false,446849033⟩,⟨false,447033238⟩⟩,
    ⟨⟨true,20124840⟩,⟨true,20122798⟩⟩, ⟨⟨true,494570⟩,⟨true,494392⟩⟩,
    ⟨⟨false,23553⟩,⟨false,23562⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491769102305⟩,⟨false,491924112043⟩⟩, [
        ⟨⟨false,489841915187⟩,⟨false,489997474895⟩⟩,
        ⟨⟨true,42629830312⟩,⟨true,42602537369⟩⟩, ⟨⟨false,3843465520⟩,⟨false,3846936653⟩⟩,
        ⟨⟨true,358930611⟩,⟨true,358360694⟩⟩, ⟨⟨false,34394221⟩,⟨false,34479729⟩⟩,
        ⟨⟨true,3395683⟩,⟨true,3383546⟩⟩, ⟨⟨false,339808⟩,⟨false,341491⟩⟩,
        ⟨⟨true,34958⟩,⟨true,34704⟩⟩, ⟨⟨false,3580⟩,⟨false,3646⟩⟩, ⟨⟨true,405⟩,⟨true,355⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491769102305⟩,⟨false,491924112043⟩⟩,
        ⟨⟨true,42809533106⟩,⟨true,42782329043⟩⟩, ⟨⟨false,3860714136⟩,⟨false,3864210320⟩⟩,
        ⟨⟨true,360631834⟩,⟨true,360057805⟩⟩, ⟨⟨false,34564693⟩,⟨false,34650809⟩⟩,
        ⟨⟨true,3413188⟩,⟨true,3400965⟩⟩, ⟨⟨false,341613⟩,⟨false,343308⟩⟩,
        ⟨⟨true,35149⟩,⟨true,34895⟩⟩, ⟨⟨false,3602⟩,⟨false,3665⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1034277823684⟩,⟨false,1034503550146⟩⟩, [
        ⟨⟨false,1032044494261⟩,⟨false,1032271620018⟩⟩,
        ⟨⟨true,58390024733⟩,⟨true,58347649348⟩⟩, ⟨⟨false,4453652747⟩,⟨false,4458996753⟩⟩,
        ⟨⟨true,385718388⟩,⟨true,384998887⟩⟩, ⟨⟨false,35634858⟩,⟨false,35731525⟩⟩,
        ⟨⟨true,3456677⟩,⟨true,3443706⟩⟩, ⟨⟨false,342792⟩,⟨false,344568⟩⟩,
        ⟨⟨true,35141⟩,⟨true,34837⟩⟩, ⟨⟨false,3570⟩,⟨false,3684⟩⟩, ⟨⟨true,437⟩,⟨true,339⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1034277823684⟩,⟨false,1034503550146⟩⟩,
        ⟨⟨true,58583062988⟩,⟨true,58540833689⟩⟩, ⟨⟨false,4471523037⟩,⟨false,4476895720⟩⟩,
        ⟨⟨true,387450059⟩,⟨true,386726165⟩⟩, ⟨⟨false,35806835⟩,⟨false,35904129⟩⟩,
        ⟨⟨true,3474260⟩,⟨true,3461202⟩⟩, ⟨⟨false,344600⟩,⟨false,346389⟩⟩,
        ⟨⟨true,35332⟩,⟨true,35028⟩⟩, ⟨⟨false,3592⟩,⟨false,3703⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571673500278⟩,⟨false,1571968788493⟩⟩, [
        ⟨⟨false,1569138904160⟩,⟨false,1569436422363⟩⟩,
        ⟨⟨true,42862423526⟩,⟨true,42804760454⟩⟩, ⟨⟨false,5054133205⟩,⟨false,5061310003⟩⟩,
        ⟨⟨true,359542899⟩,⟨true,358676964⟩⟩, ⟨⟨false,36852529⟩,⟨false,36960120⟩⟩,
        ⟨⟨true,3397687⟩,⟨true,3383900⟩⟩, ⟨⟨false,345716⟩,⟨false,347583⟩⟩,
        ⟨⟨true,35010⟩,⟨true,34658⟩⟩, ⟨⟨false,3560⟩,⟨false,3722⟩⟩, ⟨⟨true,453⟩,⟨true,307⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571673500278⟩,⟨false,1571968788493⟩⟩,
        ⟨⟨true,43042301861⟩,⟨true,42984841162⟩⟩, ⟨⟨false,5072613670⟩,⟨false,5079822670⟩⟩,
        ⟨⟨true,361244985⟩,⟨true,360374389⟩⟩, ⟨⟨false,37025981⟩,⟨false,37134220⟩⟩,
        ⟨⟨true,3415198⟩,⟨true,3401318⟩⟩, ⟨⟨false,347528⟩,⟨false,349407⟩⟩,
        ⟨⟨true,35201⟩,⟨true,34849⟩⟩, ⟨⟨false,3582⟩,⟨false,3741⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049668573923⟩,⟨false,2050113459528⟩⟩, [
        ⟨⟨false,2045265318478⟩,⟨false,2045712945647⟩⟩,
        ⟨⟨true,1505547436⟩,⟨true,1421126969⟩⟩, ⟨⟨false,8780932819⟩,⟨false,8791433662⟩⟩,
        ⟨⟨true,12414224⟩,⟨true,11001958⟩⟩, ⟨⟨false,70139446⟩,⟨false,70329136⟩⟩,
        ⟨⟨true,125519⟩,⟨true,100061⟩⟩, ⟨⟨false,674128⟩,⟨false,677621⟩⟩,
        ⟨⟨true,1486⟩,⟨true,892⟩⟩, ⟨⟨false,7015⟩,⟨false,7241⟩⟩, ⟨⟨true,113⟩,⟨false,84⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049668573923⟩,⟨false,2050113459528⟩⟩,
        ⟨⟨true,1511272878⟩,⟨true,1427137869⟩⟩, ⟨⟨false,8816108120⟩,⟨false,8826661904⟩⟩,
        ⟨⟨true,12475066⟩,⟨true,11054199⟩⟩, ⟨⟨false,70477658⟩,⟨false,70668573⟩⟩,
        ⟨⟨true,126200⟩,⟨true,100573⟩⟩, ⟨⟨false,677690⟩,⟨false,681199⟩⟩,
        ⟨⟨true,1495⟩,⟨true,900⟩⟩, ⟨⟨false,7056⟩,⟨false,7278⟩⟩, ⟨⟨true,109⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,954352759577⟩,⟨false,954658108523⟩⟩, [
        ⟨⟨false,950444949910⟩,⟨false,950752615254⟩⟩,
        ⟨⟨true,84650904422⟩,⟨true,84594589306⟩⟩, ⟨⟨false,7790266364⟩,⟨false,7800212382⟩⟩,
        ⟨⟨true,740939870⟩,⟨true,739384972⟩⟩, ⟨⟨false,72022187⟩,⟨false,72247507⟩⟩,
        ⟨⟨true,7201960⟩,⟨true,7170753⟩⟩, ⟨⟨false,727047⟩,⟨false,731275⟩⟩,
        ⟨⟨true,75409⟩,⟨true,74819⟩⟩, ⟨⟨false,7783⟩,⟨false,7887⟩⟩, ⟨⟨true,854⟩,⟨true,800⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,954352759577⟩,⟨false,954658108523⟩⟩,
        ⟨⟨true,85022093844⟩,⟨true,84965361937⟩⟩, ⟨⟨false,7826387190⟩,⟨false,7836409005⟩⟩,
        ⟨⟨true,744548300⟩,⟨true,742981709⟩⟩, ⟨⟨false,72386908⟩,⟨false,72613907⟩⟩,
        ⟨⟨true,7239738⟩,⟨true,7208296⟩⟩, ⟨⟨false,730962⟩,⟨false,735217⟩⟩,
        ⟨⟨true,75825⟩,⟨true,75233⟩⟩, ⟨⟨false,7829⟩,⟨false,7933⟩⟩, ⟨⟨true,858⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1635271508068⟩,⟨false,1635660985775⟩⟩, [
        ⟨⟨false,1630931433369⟩,⟨false,1631322591967⟩⟩,
        ⟨⟨true,106094635406⟩,⟨true,106010504648⟩⟩, ⟨⟨false,8653357999⟩,⟨false,8666531773⟩⟩,
        ⟨⟨true,779813120⟩,⟨true,778004389⟩⟩, ⟨⟨false,73852529⟩,⟨false,74096611⟩⟩,
        ⟨⟨true,7293286⟩,⟨true,7260711⟩⟩, ⟨⟨false,731565⟩,⟨false,735924⟩⟩,
        ⟨⟨true,75672⟩,⟨true,75033⟩⟩, ⟨⟨false,7776⟩,⟨false,7928⟩⟩, ⟨⟨true,886⟩,⟨true,784⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1635271508068⟩,⟨false,1635660985775⟩⟩,
        ⟨⟨true,106485249249⟩,⟨true,106400621852⟩⟩, ⟨⟨false,8690395827⟩,⟨false,8703652263⟩⟩,
        ⟨⟨true,783467164⟩,⟨true,781646213⟩⟩, ⟨⟨false,74219523⟩,⟨false,74465322⟩⟩,
        ⟨⟨true,7331183⟩,⟨true,7298370⟩⟩, ⟨⟨false,735485⟩,⟨false,739872⟩⟩,
        ⟨⟨true,76088⟩,⟨true,75448⟩⟩, ⟨⟨false,7822⟩,⟨false,7974⟩⟩, ⟨⟨true,890⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2070318886252⟩,⟨false,2070770035754⟩⟩, [
        ⟨⟨false,2065765166745⟩,⟨false,2066217968068⟩⟩,
        ⟨⟨true,94592852788⟩,⟨true,94490056384⟩⟩, ⟨⟨false,9079894123⟩,⟨false,9094217817⟩⟩,
        ⟨⟨true,761706371⟩,⟨true,759805013⟩⟩, ⟨⟨false,74679350⟩,⟨false,74930391⟩⟩,
        ⟨⟨true,7253793⟩,⟨true,7220688⟩⟩, ⟨⟨false,733494⟩,⟨false,737926⟩⟩,
        ⟨⟨true,75594⟩,⟨true,74907⟩⟩, ⟨⟨false,7763⟩,⟨false,7963⟩⟩, ⟨⟨true,902⟩,⟨true,752⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2070318886252⟩,⟨false,2070770035754⟩⟩,
        ⟨⟨true,94974368978⟩,⟨true,94871108240⟩⟩, ⟨⟨false,9117346367⟩,⟨false,9131754679⟩⟩,
        ⟨⟨true,765340602⟩,⟨true,763426868⟩⟩, ⟨⟨false,75047322⟩,⟨false,75300090⟩⟩,
        ⟨⟨true,7291643⟩,⟨true,7258295⟩⟩, ⟨⟨false,737415⟩,⟨false,741876⟩⟩,
        ⟨⟨true,76010⟩,⟨true,75322⟩⟩, ⟨⟨false,7809⟩,⟨false,8009⟩⟩, ⟨⟨true,906⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2319220636834⟩,⟨false,2319767974777⟩⟩, [
        ⟨⟨false,2313737715282⟩,⟨false,2314287016375⟩⟩,
        ⟨⟨true,73566509600⟩,⟨true,73447732028⟩⟩, ⟨⟨false,10933071133⟩,⟨false,10949221634⟩⟩,
        ⟨⟨true,592408897⟩,⟨true,590289008⟩⟩, ⟨⟨false,90646953⟩,⟨false,90931263⟩⟩,
        ⟨⟨true,5705380⟩,⟨true,5667430⟩⟩, ⟨⟨false,887210⟩,⟨false,892346⟩⟩,
        ⟨⟨true,60043⟩,⟨true,59234⟩⟩, ⟨⟨false,9347⟩,⟨false,9597⟩⟩, ⟨⟨true,760⟩,⟨true,561⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2319220636834⟩,⟨false,2319767974777⟩⟩,
        ⟨⟨true,73863123541⟩,⟨true,73743891056⟩⟩, ⟨⟨false,10978536438⟩,⟨false,10994768252⟩⟩,
        ⟨⟨true,595266193⟩,⟨true,593133050⟩⟩, ⟨⟨false,91092051⟩,⟨false,91378305⟩⟩,
        ⟨⟨true,5735421⟩,⟨true,5697193⟩⟩, ⟨⟨false,891935⟩,⟨false,897103⟩⟩,
        ⟨⟨true,60376⟩,⟨true,59565⟩⟩, ⟨⟨false,9403⟩,⟨false,9651⟩⟩, ⟨⟨true,762⟩,⟨true,565⟩⟩,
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
        (hz : (⟨⟨false,841813590016⟩,⟨false,858993459200⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,841813590016⟩,⟨false,858993459200⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z24B1
