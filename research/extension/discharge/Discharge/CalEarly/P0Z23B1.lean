import Discharge.CalEarly.P0Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z23B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z23D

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

private def midA : Iv := ⟨⟨false,151397597184⟩,⟨false,154618822656⟩⟩
private def halfA : Iv := ⟨⟨false,3622497050462⟩,⟨false,3622497866188⟩⟩
private def midB : Iv := ⟨⟨false,7442062177858⟩,⟨false,7445324082319⟩⟩
private def halfB : Iv := ⟨⟨false,3668167530210⟩,⟨false,3668207393476⟩⟩
private def midDiff : Iv := ⟨⟨true,7290705259663⟩,⟨true,7290664580674⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611985848687⟩,⟨true,3611962896394⟩⟩,
    ⟨⟨false,128620080808⟩,⟨false,128620081893⟩⟩, ⟨⟨false,9411473⟩,⟨false,9611728⟩⟩,
    ⟨⟨true,22855899⟩,⟨true,22855839⟩⟩, ⟨⟨true,11617⟩,⟨true,11372⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30108⟩⟩, ⟨⟨false,13⟩,⟨false,15⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611962898214⟩,⟨false,3611985866202⟩⟩,
    ⟨⟨false,128647876440⟩,⟨false,128647969395⟩⟩, ⟨⟨false,446483067⟩,⟨false,446667248⟩⟩,
    ⟨⟨true,20128909⟩,⟨true,20126869⟩⟩, ⟨⟨true,494233⟩,⟨true,494054⟩⟩,
    ⟨⟨false,23562⟩,⟨false,23571⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491486855239⟩,⟨false,491641753764⟩⟩, [
        ⟨⟨false,489560852120⟩,⟨false,489716298319⟩⟩,
        ⟨⟨true,42604468855⟩,⟨true,42577204260⟩⟩, ⟨⟨false,3841108422⟩,⟨false,3844573430⟩⟩,
        ⟨⟨true,358704093⟩,⟨true,358135078⟩⟩, ⟨⟨false,34372093⟩,⟨false,34457482⟩⟩,
        ⟨⟨true,3393454⟩,⟨true,3381330⟩⟩, ⟨⟨false,339582⟩,⟨false,341266⟩⟩,
        ⟨⟨true,34937⟩,⟨true,34681⟩⟩, ⟨⟨false,3578⟩,⟨false,3642⟩⟩, ⟨⟨true,405⟩,⟨true,353⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491486855239⟩,⟨false,491641753764⟩⟩,
        ⟨⟨true,42784058426⟩,⟨true,42756882526⟩⟩, ⟨⟨false,3858345932⟩,⟨false,3861835960⟩⟩,
        ⟨⟨true,360404205⟩,⟨true,359831074⟩⟩, ⟨⟨false,34542455⟩,⟨false,34628449⟩⟩,
        ⟨⟨true,3410947⟩,⟨true,3398741⟩⟩, ⟨⟨false,341386⟩,⟨false,343081⟩⟩,
        ⟨⟨true,35123⟩,⟨true,34873⟩⟩, ⟨⟨false,3598⟩,⟨false,3663⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1033891648028⟩,⟨false,1034117240702⟩⟩, [
        ⟨⟨false,1031659595778⟩,⟨false,1031886584500⟩⟩,
        ⟨⟨true,58360451706⟩,⟨true,58318120424⟩⟩, ⟨⟨false,4451111309⟩,⟨false,4456447261⟩⟩,
        ⟨⟨true,385483090⟩,⟨true,384764613⟩⟩, ⟨⟨false,35612307⟩,⟨false,35708845⟩⟩,
        ⟨⟨true,3454428⟩,⟨true,3441467⟩⟩, ⟨⟨false,342565⟩,⟨false,344341⟩⟩,
        ⟨⟨true,35120⟩,⟨true,34813⟩⟩, ⟨⟨false,3568⟩,⟨false,3680⟩⟩, ⟨⟨true,437⟩,⟨true,337⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1033891648028⟩,⟨false,1034117240702⟩⟩,
        ⟨⟨true,58553372397⟩,⟨true,58511186972⟩⟩, ⟨⟨false,4468970284⟩,⟨false,4474334872⟩⟩,
        ⟨⟨true,387213637⟩,⟨true,386490768⟩⟩, ⟨⟨false,35784175⟩,⟨false,35881338⟩⟩,
        ⟨⟨true,3471998⟩,⟨true,3458954⟩⟩, ⟨⟨false,344372⟩,⟨false,346160⟩⟩,
        ⟨⟨true,35306⟩,⟨true,35006⟩⟩, ⟨⟨false,3588⟩,⟨false,3701⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1571389988724⟩,⟨false,1571685167279⟩⟩, [
        ⟨⟨false,1568856578621⟩,⟨false,1569153983726⟩⟩,
        ⟨⟨true,42828694636⟩,⟨true,42771099043⟩⟩, ⟨⟨false,5051774319⟩,⟨false,5058942749⟩⟩,
        ⟨⟨true,359299028⟩,⟨true,358434120⟩⟩, ⟨⟨false,36830398⟩,⟨false,36937860⟩⟩,
        ⟨⟨true,3395419⟩,⟨true,3381641⟩⟩, ⟨⟨false,345489⟩,⟨false,347358⟩⟩,
        ⟨⟨true,34989⟩,⟨true,34634⟩⟩, ⟨⟨false,3558⟩,⟨false,3718⟩⟩, ⟨⟨true,453⟩,⟨true,305⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1571389988724⟩,⟨false,1571685167279⟩⟩,
        ⟨⟨true,43008451114⟩,⟨true,42951057673⟩⟩, ⟨⟨false,5070243678⟩,⟨false,5077444273⟩⟩,
        ⟨⟨true,360999980⟩,⟨true,360130414⟩⟩, ⟨⟨false,37003743⟩,⟨false,37111849⟩⟩,
        ⟨⟨true,3412911⟩,⟨true,3399050⟩⟩, ⟨⟨false,347301⟩,⟨false,349181⟩⟩,
        ⟨⟨true,35175⟩,⟨true,34827⟩⟩, ⟨⟨false,3578⟩,⟨false,3739⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049659385388⟩,⟨false,2050104268699⟩⟩, [
        ⟨⟨false,2045256168981⟩,⟨false,2045703789700⟩⟩,
        ⟨⟨true,1447205994⟩,⟨true,1362859381⟩⟩, ⟨⟨false,8780863278⟩,⟨false,8791355612⟩⟩,
        ⟨⟨true,11951289⟩,⟨true,10539983⟩⟩, ⟨⟨false,70138794⟩,⟨false,70328367⟩⟩,
        ⟨⟨true,121099⟩,⟨true,95652⟩⟩, ⟨⟨false,674121⟩,⟨false,677614⟩⟩,
        ⟨⟨true,1442⟩,⟨true,844⟩⟩, ⟨⟨false,7015⟩,⟨false,7239⟩⟩, ⟨⟨true,112⟩,⟨false,86⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049659385388⟩,⟨false,2050104268699⟩⟩,
        ⟨⟨true,1452699740⟩,⟨true,1368638406⟩⟩, ⟨⟨false,8816038165⟩,⟨false,8826583561⟩⟩,
        ⟨⟨true,12009911⟩,⟨true,10590019⟩⟩, ⟨⟨false,70477005⟩,⟨false,70667808⟩⟩,
        ⟨⟨true,121752⟩,⟨true,96141⟩⟩, ⟨⟨false,677680⟩,⟨false,681191⟩⟩,
        ⟨⟨true,1446⟩,⟨true,852⟩⟩, ⟨⟨false,7054⟩,⟨false,7277⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,953768544309⟩,⟨false,954073733753⟩⟩, [
        ⟨⟨false,949863285364⟩,⟨false,950170794372⟩⟩,
        ⟨⟨true,84597226718⟩,⟨true,84541003107⟩⟩, ⟨⟨false,7785181935⟩,⟨false,7795112310⟩⟩,
        ⟨⟨true,740442769⟩,⟨true,738890146⟩⟩, ⟨⟨false,71972983⟩,⟨false,72197994⟩⟩,
        ⟨⟨true,7196942⟩,⟨true,7165768⟩⟩, ⟨⟨false,726535⟩,⟨false,730757⟩⟩,
        ⟨⟨true,75357⟩,⟨true,74768⟩⟩, ⟨⟨false,7777⟩,⟨false,7883⟩⟩, ⟨⟨true,853⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,953768544309⟩,⟨false,954073733753⟩⟩,
        ⟨⟨true,84968167355⟩,⟨true,84911527306⟩⟩, ⟨⟨false,7821278057⟩,⟨false,7831284154⟩⟩,
        ⟨⟨true,744048688⟩,⟨true,742484381⟩⟩, ⟨⟨false,72337450⟩,⟨false,72564134⟩⟩,
        ⟨⟨true,7234688⟩,⟨true,7203290⟩⟩, ⟨⟨false,730449⟩,⟨false,734696⟩⟩,
        ⟨⟨true,75772⟩,⟨true,75181⟩⟩, ⟨⟨false,7823⟩,⟨false,7930⟩⟩, ⟨⟨true,858⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1634540785552⟩,⟨false,1634930004613⟩⟩, [
        ⟨⟨false,1630203400700⟩,⟨false,1630594303549⟩⟩,
        ⟨⟨true,106034810386⟩,⟨true,105950814307⟩⟩, ⟨⟨false,8647997341⟩,⟨false,8661152324⟩⟩,
        ⟨⟨true,779302582⟩,⟨true,777496342⟩⟩, ⟨⟨false,73802672⟩,⟨false,74046428⟩⟩,
        ⟨⟨true,7288232⟩,⟨true,7255693⟩⟩, ⟨⟨false,731051⟩,⟨false,735404⟩⟩,
        ⟨⟨true,75620⟩,⟨true,74982⟩⟩, ⟨⟨false,7770⟩,⟨false,7924⟩⟩, ⟨⟨true,885⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1634540785552⟩,⟨false,1634930004613⟩⟩,
        ⟨⟨true,106425168760⟩,⟨true,106340676423⟩⟩, ⟨⟨false,8685010127⟩,⟨false,8698247706⟩⟩,
        ⟨⟨true,782954095⟩,⟨true,781135649⟩⟩, ⟨⟨false,74169410⟩,⟨false,74414878⟩⟩,
        ⟨⟨true,7326101⟩,⟨true,7293329⟩⟩, ⟨⟨false,734971⟩,⟨false,739350⟩⟩,
        ⟨⟨true,76035⟩,⟨true,75396⟩⟩, ⟨⟨false,7816⟩,⟨false,7971⟩⟩, ⟨⟨true,890⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2069669386065⟩,⟨false,2070120229295⟩⟩, [
        ⟨⟨false,2065118290846⟩,⟨false,2065570788244⟩⟩,
        ⟨⟨true,94529920471⟩,⟨true,94427276021⟩⟩, ⟨⟨false,9074665225⟩,⟨false,9088969778⟩⟩,
        ⟨⟨true,761189806⟩,⟨true,759290944⟩⟩, ⟨⟨false,74629782⟩,⟨false,74880497⟩⟩,
        ⟨⟨true,7248727⟩,⟨true,7215654⟩⟩, ⟨⟨false,732981⟩,⟨false,737406⟩⟩,
        ⟨⟨true,75542⟩,⟨true,74856⟩⟩, ⟨⟨false,7757⟩,⟨false,7959⟩⟩, ⟨⟨true,901⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2069669386065⟩,⟨false,2070120229295⟩⟩,
        ⟨⟨true,94911178178⟩,⟨true,94808069774⟩⟩, ⟨⟨false,9112092575⟩,⟨false,9126481675⟩⟩,
        ⟨⟨true,764821495⟩,⟨true,762910278⟩⟩, ⟨⟨false,74997499⟩,⟨false,75249937⟩⟩,
        ⟨⟨true,7286546⟩,⟨true,7253240⟩⟩, ⟨⟨false,736904⟩,⟨false,741355⟩⟩,
        ⟨⟨true,75957⟩,⟨true,75269⟩⟩, ⟨⟨false,7803⟩,⟨false,8006⟩⟩, ⟨⟨true,906⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2318718862674⟩,⟨false,2319265904759⟩⟩, [
        ⟨⟨false,2313237976154⟩,⟨false,2313786983000⟩⟩,
        ⟨⟨true,73490648933⟩,⟨true,73372023780⟩⟩, ⟨⟨false,10929019217⟩,⟨false,10945149769⟩⟩,
        ⟨⟨true,591781796⟩,⟨true,589664445⟩⟩, ⟨⟨false,90608054⟩,⟨false,90892040⟩⟩,
        ⟨⟨true,5699260⟩,⟨true,5661343⟩⟩, ⟨⟨false,886803⟩,⟨false,891931⟩⟩,
        ⟨⟨true,59982⟩,⟨true,59172⟩⟩, ⟨⟨false,9341⟩,⟨false,9594⟩⟩, ⟨⟨true,759⟩,⟨true,560⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2318718862674⟩,⟨false,2319265904759⟩⟩,
        ⟨⟨true,73786949001⟩,⟨true,73667869319⟩⟩, ⟨⟨false,10974464979⟩,⟨false,10990676769⟩⟩,
        ⟨⟨true,594636022⟩,⟨true,592505439⟩⟩, ⟨⟨false,91052952⟩,⟨false,91338878⟩⟩,
        ⟨⟨true,5729263⟩,⟨true,5691078⟩⟩, ⟨⟨false,891532⟩,⟨false,896690⟩⟩,
        ⟨⟨true,60311⟩,⟨true,59503⟩⟩, ⟨⟨false,9397⟩,⟨false,9650⟩⟩, ⟨⟨true,762⟩,⟨true,564⟩⟩,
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
        (hz : (⟨⟨false,807453851648⟩,⟨false,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,807453851648⟩,⟨false,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z23B1
