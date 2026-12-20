import Discharge.CalEarly.P0Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z1B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z1D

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

private def midA : Iv := ⟨⟨true,199715979264⟩,⟨true,196494753792⟩⟩
private def halfA : Iv := ⟨⟨false,3622510033298⟩,⟨false,3622511089450⟩⟩
private def midB : Iv := ⟨⟨false,7086720065686⟩,⟨false,7089982455068⟩⟩
private def halfB : Iv := ⟨⟨false,3663926011651⟩,⟨false,3663966119412⟩⟩
private def midDiff : Iv := ⟨⟨true,7286477208860⟩,⟨true,7286436044950⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609596721509⟩,⟨true,3609575845723⟩⟩,
    ⟨⟨false,128620063316⟩,⟨false,128620064721⟩⟩, ⟨⟨true,12415014⟩,⟨true,12214752⟩⟩,
    ⟨⟨true,22854998⟩,⟨true,22854921⟩⟩, ⟨⟨false,14759⟩,⟨false,15004⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨true,19⟩,⟨true,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609573500089⟩,⟨false,3609599086296⟩⟩,
    ⟨⟨false,128638605302⟩,⟨false,128638700345⟩⟩, ⟨⟨false,426462584⟩,⟨false,426646939⟩⟩,
    ⟨⟨true,20348462⟩,⟨true,20346414⟩⟩, ⟨⟨true,475576⟩,⟨true,475397⟩⟩,
    ⟨⟨false,24055⟩,⟨false,24064⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476352504503⟩,⟨false,476501458519⟩⟩, [
        ⟨⟨false,474490712144⟩,⟨false,474640093864⟩⟩,
        ⟨⟨true,41236299596⟩,⟨true,41210525975⟩⟩, ⟨⟨false,3713269350⟩,⟨false,3716417378⟩⟩,
        ⟨⟨true,346363059⟩,⟨true,345840981⟩⟩, ⟨⟨false,33161296⟩,⟨false,33240322⟩⟩,
        ⟨⟨true,3270951⟩,⟨true,3259658⟩⟩, ⟨⟨false,327146⟩,⟨false,328725⟩⟩,
        ⟨⟨true,33632⟩,⟨true,33395⟩⟩, ⟨⟨false,3442⟩,⟨false,3504⟩⟩, ⟨⟨true,388⟩,⟨true,338⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476352504503⟩,⟨false,476501458519⟩⟩,
        ⟨⟨true,41409720034⟩,⟨true,41384025244⟩⟩, ⟨⟨false,3729900603⟩,⟨false,3733069058⟩⟩,
        ⟨⟨true,348001843⟩,⟨true,347475889⟩⟩, ⟨⟨false,33325409⟩,⟨false,33405015⟩⟩,
        ⟨⟨true,3287792⟩,⟨true,3276421⟩⟩, ⟨⟨false,328882⟩,⟨false,330473⟩⟩,
        ⟨⟨true,33816⟩,⟨true,33576⟩⟩, ⟨⟨false,3461⟩,⟨false,3524⟩⟩, ⟨⟨true,391⟩,⟨true,342⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1013132736719⟩,⟨false,1013351106951⟩⟩, [
        ⟨⟨false,1010970224030⟩,⟨false,1011189820625⟩⟩,
        ⟨⟨true,56754416817⟩,⟨true,56714362902⟩⟩, ⟨⟨false,4312721918⟩,⟨false,4317638322⟩⟩,
        ⟨⟨true,372633628⟩,⟨true,371968943⟩⟩, ⟨⟨false,34376680⟩,⟨false,34466400⟩⟩,
        ⟨⟨true,3330630⟩,⟨true,3318532⟩⟩, ⟨⟨false,330064⟩,⟨false,331734⟩⟩,
        ⟨⟨true,33811⟩,⟨true,33526⟩⟩, ⟨⟨false,3432⟩,⟨false,3542⟩⟩, ⟨⟨true,420⟩,⟨true,322⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1013132736719⟩,⟨false,1013351106951⟩⟩,
        ⟨⟨true,56940916520⟩,⟨true,56900996983⟩⟩, ⟨⟨false,4329962147⟩,⟨false,4334902497⟩⟩,
        ⟨⟨true,374302199⟩,⟨true,373633373⟩⟩, ⟨⟨false,34542265⟩,⟨false,34632583⟩⟩,
        ⟨⟨true,3347545⟩,⟨true,3335371⟩⟩, ⟨⟨false,331804⟩,⟨false,333487⟩⟩,
        ⟨⟨true,33995⟩,⟨true,33707⟩⟩, ⟨⟨false,3451⟩,⟨false,3562⟩⟩, ⟨⟨true,423⟩,⟨true,326⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1556265584608⟩,⟨false,1556554806270⟩⟩, [
        ⟨⟨false,1553796403668⟩,⟨false,1554087672967⟩⟩,
        ⟨⟨true,40984103536⟩,⟨true,40930033723⟩⟩, ⟨⟨false,4924016402⟩,⟨false,4930749829⟩⟩,
        ⟨⟨true,345943457⟩,⟨true,345132348⟩⟩, ⟨⟨false,35619860⟩,⟨false,35720559⟩⟩,
        ⟨⟨true,3270344⟩,⟨true,3257421⟩⟩, ⟨⟨false,333054⟩,⟨false,334817⟩⟩,
        ⟨⟨true,33677⟩,⟨true,33343⟩⟩, ⟨⟨false,3422⟩,⟨false,3580⟩⟩, ⟨⟨true,436⟩,⟨true,290⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1556265584608⟩,⟨false,1556554806270⟩⟩,
        ⟨⟨true,41157185573⟩,⟨true,41103306914⟩⟩, ⟨⟨false,4941879526⟩,⟨false,4948640535⟩⟩,
        ⟨⟨true,347581794⟩,⟨true,346766272⟩⟩, ⟨⟨false,35786949⟩,⟨false,35888271⟩⟩,
        ⟨⟨true,3287181⟩,⟨true,3274180⟩⟩, ⟨⟨false,334797⟩,⟨false,336575⟩⟩,
        ⟨⟨true,33860⟩,⟨true,33524⟩⟩, ⟨⟨false,3441⟩,⟨false,3600⟩⟩, ⟨⟨true,439⟩,⟨true,294⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049731664396⟩,⟨false,2050176563753⟩⟩, [
        ⟨⟨false,2045328268158⟩,⟨false,2045775687644⟩⟩,
        ⟨⟨false,1770763592⟩,⟨false,1851238193⟩⟩, ⟨⟨false,8781656026⟩,⟨false,8791713936⟩⟩,
        ⟨⟨false,13774042⟩,⟨false,15135617⟩⟩, ⟨⟨false,70147134⟩,⟨false,70330986⟩⟩,
        ⟨⟨false,126516⟩,⟨false,151303⟩⟩, ⟨⟨false,674218⟩,⟨false,677630⟩⟩,
        ⟨⟨false,1167⟩,⟨false,1750⟩⟩, ⟨⟨false,7018⟩,⟨false,7240⟩⟩, ⟨⟨true,79⟩,⟨false,115⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049731664396⟩,⟨false,2050176563753⟩⟩,
        ⟨⟨false,1778146925⟩,⟨false,1858344480⟩⟩, ⟨⟨false,8816833799⟩,⟨false,8826944487⟩⟩,
        ⟨⟨false,13839428⟩,⟨false,15209519⟩⟩, ⟨⟨false,70485374⟩,⟨false,70670448⟩⟩,
        ⟨⟨false,127168⟩,⟨false,152119⟩⟩, ⟨⟨false,677771⟩,⟨false,681216⟩⟩,
        ⟨⟨false,1177⟩,⟨false,1762⟩⟩, ⟨⟨false,7055⟩,⟨false,7281⟩⟩, ⟨⟨true,81⟩,⟨false,112⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,922546078038⟩,⟨false,922843716928⟩⟩, [
        ⟨⟨false,918775425986⟩,⟨false,919075499683⟩⟩,
        ⟨⟨true,81749964334⟩,⟨true,81694515828⟩⟩, ⟨⟨false,7516554380⟩,⟨false,7526372819⟩⟩,
        ⟨⟨true,714404663⟩,⟨true,712873434⟩⟩, ⟨⟨false,69397566⟩,⟨false,69618808⟩⟩,
        ⟨⟨true,6936711⟩,⟨true,6906146⟩⟩, ⟨⟨false,699967⟩,⟨false,704099⟩⟩,
        ⟨⟨true,72586⟩,⟨true,72018⟩⟩, ⟨⟨false,7489⟩,⟨false,7594⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,922546078038⟩,⟨false,922843716928⟩⟩,
        ⟨⟨true,82107842079⟩,⟨true,82052010398⟩⟩, ⟨⟨false,7551360441⟩,⟨false,7561250754⟩⟩,
        ⟨⟨true,717880035⟩,⟨true,716337599⟩⟩, ⟨⟨false,69748718⟩,⟨false,69971575⟩⟩,
        ⟨⟨true,6973072⟩,⟨true,6942287⟩⟩, ⟨⟨false,703733⟩,⟨false,707893⟩⟩,
        ⟨⟨true,72986⟩,⟨true,72415⟩⟩, ⟨⟨false,7532⟩,⟨false,7637⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1595411886046⟩,⟨false,1595788846928⟩⟩, [
        ⟨⟨false,1591215929073⟩,⟨false,1591595214988⟩⟩,
        ⟨⟨true,102870396199⟩,⟨true,102786594673⟩⟩, ⟨⟨false,8365202800⟩,⟨false,8378260273⟩⟩,
        ⟨⟨true,752595296⟩,⟨true,750810885⟩⟩, ⟨⟨false,71194521⟩,⟨false,71434399⟩⟩,
        ⟨⟨true,7026351⟩,⟨true,6994425⟩⟩, ⟨⟨false,704396⟩,⟨false,708663⟩⟩,
        ⟨⟨true,72846⟩,⟨true,72229⟩⟩, ⟨⟨false,7482⟩,⟨false,7635⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1595411886046⟩,⟨false,1595788846928⟩⟩,
        ⟨⟨true,103247355034⟩,⟨true,103163094432⟩⟩, ⟨⟨false,8400909251⟩,⟨false,8414045216⟩⟩,
        ⟨⟨true,756115430⟩,⟨true,754319301⟩⟩, ⟨⟨false,71547902⟩,⟨false,71789434⟩⟩,
        ⟨⟨true,7062827⟩,⟨true,7030681⟩⟩, ⟨⟨false,708169⟩,⟨false,712463⟩⟩,
        ⟨⟨true,73246⟩,⟨true,72626⟩⟩, ⟨⟨false,7525⟩,⟨false,7678⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2034988299985⟩,⟨false,2035424454334⟩⟩, [
        ⟨⟨false,2030575229198⟩,⟨false,2031013698541⟩⟩,
        ⟨⟨true,91204318545⟩,⟨true,91100929527⟩⟩, ⟨⟨false,8798613906⟩,⟨false,8812901911⟩⟩,
        ⟨⟨true,734178578⟩,⟨true,732296455⟩⟩, ⟨⟨false,72035970⟩,⟨false,72283127⟩⟩,
        ⟨⟨true,6986146⟩,⟨true,6953670⟩⟩, ⟨⟨false,706360⟩,⟨false,710701⟩⟩,
        ⟨⟨true,72766⟩,⟨true,72101⟩⟩, ⟨⟨false,7469⟩,⟨false,7670⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034988299985⟩,⟨false,2035424454334⟩⟩,
        ⟨⟨true,91572022720⟩,⟨true,91468208259⟩⟩, ⟨⟨false,8834742143⟩,⟨false,8849110659⟩⟩,
        ⟨⟨true,737678542⟩,⟨true,735784540⟩⟩, ⟨⟨false,72390344⟩,⟨false,72639167⟩⟩,
        ⟨⟨true,7022573⟩,⟨true,6989874⟩⟩, ⟨⟨false,710135⟩,⟨false,714504⟩⟩,
        ⟨⟨true,73166⟩,⟨true,72498⟩⟩, ⟨⟨false,7512⟩,⟨false,7713⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2292207181415⟩,⟨false,2292740346526⟩⟩, [
        ⟨⟨false,2286832053330⟩,⟨false,2287367895087⟩⟩,
        ⟨⟨true,69454941473⟩,⟨true,69334480683⟩⟩, ⟨⟨false,10717232882⟩,⟨false,10733489217⟩⟩,
        ⟨⟨true,558766871⟩,⟨true,556643849⟩⟩, ⟨⟨false,88590897⟩,⟨false,88874486⟩⟩,
        ⟨⟨true,5379967⟩,⟨true,5342241⟩⟩, ⟨⟨false,865872⟩,⟨false,870965⟩⟩,
        ⟨⟨true,56625⟩,⟨true,55830⟩⟩, ⟨⟨false,9114⟩,⟨false,9366⟩⟩, ⟨⟨true,718⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2292207181415⟩,⟨false,2292740346526⟩⟩,
        ⟨⟨true,69734671438⟩,⟨true,69613798619⟩⟩, ⟨⟨false,10761669515⟩,⟨false,10778002752⟩⟩,
        ⟨⟨true,561460930⟩,⟨true,559324981⟩⟩, ⟨⟨false,89025308⟩,⟨false,89310792⟩⟩,
        ⟨⟨true,5408286⟩,⟨true,5370305⟩⟩, ⟨⟨false,870480⟩,⟨false,875606⟩⟩,
        ⟨⟨true,56939⟩,⟨true,56140⟩⟩, ⟨⟨false,9167⟩,⟨false,9417⟩⟩, ⟨⟨true,722⟩,⟨true,527⟩⟩,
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
        (hz : (⟨⟨true,1065151889408⟩,⟨true,1047972020224⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1065151889408⟩,⟨true,1047972020224⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z1B0
