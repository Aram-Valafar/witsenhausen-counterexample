import Discharge.CalEarly.P0Z22D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z22B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z22D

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

private def midA : Iv := ⟨⟨false,141733920768⟩,⟨false,144955146240⟩⟩
private def halfA : Iv := ⟨⟨false,3622494706337⟩,⟨false,3622495470543⟩⟩
private def midB : Iv := ⟨⟨false,7432276673165⟩,⟨false,7435538473726⟩⟩
private def halfB : Iv := ⟨⟨false,3668048046060⟩,⟨false,3668087856944⟩⟩
private def midDiff : Iv := ⟨⟨true,7290583327486⟩,⟨true,7290542752397⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611917041663⟩,⟨true,3611894128322⟩⟩,
    ⟨⟨false,128620083979⟩,⟨false,128620084995⟩⟩, ⟨⟨false,8810759⟩,⟨false,9011013⟩⟩,
    ⟨⟨true,22856062⟩,⟨true,22856005⟩⟩, ⟨⟨true,10891⟩,⟨true,10646⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30109⟩⟩, ⟨⟨false,12⟩,⟨false,14⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611894149124⟩,⟨false,3611917040141⟩⟩,
    ⟨⟨false,128647598613⟩,⟨false,128647691123⟩⟩, ⟨⟨false,445934024⟩,⟨false,446118168⟩⟩,
    ⟨⟨true,20135011⟩,⟨true,20132971⟩⟩, ⟨⟨true,493726⟩,⟨true,493549⟩⟩,
    ⟨⟨false,23577⟩,⟨false,23586⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,491063796089⟩,⟨false,491218527828⟩⟩, [
        ⟨⟨false,489140453334⟩,⟨false,489295730195⟩⟩,
        ⟨⟨true,42556348865⟩,⟨true,42529121267⟩⟩, ⟨⟨false,3835810264⟩,⟨false,3839266817⟩⟩,
        ⟨⟨true,358125468⟩,⟨true,357557798⟩⟩, ⟨⟨false,34309193⟩,⟨false,34394381⟩⟩,
        ⟨⟨true,3386535⟩,⟨true,3374443⟩⟩, ⟨⟨false,338820⟩,⟨false,340502⟩⟩,
        ⟨⟨true,34851⟩,⟨true,34595⟩⟩, ⟨⟨false,3570⟩,⟨false,3634⟩⟩, ⟨⟨true,401⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,491063796089⟩,⟨false,491218527828⟩⟩,
        ⟨⟨true,42735648721⟩,⟨true,42708509570⟩⟩, ⟨⟨false,3853016202⟩,⟨false,3856497728⟩⟩,
        ⟨⟨true,359822111⟩,⟨true,359250339⟩⟩, ⟨⟨false,34479173⟩,⟨false,34564962⟩⟩,
        ⟨⟨true,3403987⟩,⟨true,3391808⟩⟩, ⟨⟨false,340621⟩,⟨false,342314⟩⟩,
        ⟨⟨true,35040⟩,⟨true,34785⟩⟩, ⟨⟨false,3588⟩,⟨false,3654⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1033312745445⟩,⟨false,1033538137417⟩⟩, [
        ⟨⟨false,1031083820971⟩,⟨false,1031310605155⟩⟩,
        ⟨⟨true,58294745190⟩,⟨true,58252466387⟩⟩, ⟨⟨false,4444881769⟩,⟨false,4450206416⟩⟩,
        ⟨⟨true,384853147⟩,⟨true,384136291⟩⟩, ⟨⟨false,35546558⟩,⟨false,35642876⟩⟩,
        ⟨⟨true,3447345⟩,⟨true,3434419⟩⟩, ⟨⟨false,341793⟩,⟨false,343569⟩⟩,
        ⟨⟨true,35032⟩,⟨true,34727⟩⟩, ⟨⟨false,3560⟩,⟨false,3672⟩⟩, ⟨⟨true,433⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1033312745445⟩,⟨false,1033538137417⟩⟩,
        ⟨⟨true,58487350594⟩,⟨true,58445217325⟩⟩, ⟨⟨false,4462707736⟩,⟨false,4468060982⟩⟩,
        ⟨⟨true,386580146⟩,⟨true,385858912⟩⟩, ⟨⟨false,35718035⟩,⟨false,35814974⟩⟩,
        ⟨⟨true,3464877⟩,⟨true,3451860⟩⟩, ⟨⟨false,343598⟩,⟨false,345385⟩⟩,
        ⟨⟨true,35222⟩,⟨true,34917⟩⟩, ⟨⟨false,3578⟩,⟨false,3692⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1570965130628⟩,⟨false,1571260144570⟩⟩, [
        ⟨⟨false,1568434387402⟩,⟨false,1568731624216⟩⟩,
        ⟨⟨true,42745577625⟩,⟨true,42688058584⟩⟩, ⟨⟨false,5046465444⟩,⟨false,5053623125⟩⟩,
        ⟨⟨true,358618695⟩,⟨true,357755268⟩⟩, ⟨⟨false,36767459⟩,⟨false,36874719⟩⟩,
        ⟨⟨true,3388178⟩,⟨true,3374432⟩⟩, ⟨⟨false,344726⟩,⟨false,346596⟩⟩,
        ⟨⟨true,34901⟩,⟨true,34548⟩⟩, ⟨⟨false,3550⟩,⟨false,3710⟩⟩, ⟨⟨true,449⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1570965130628⟩,⟨false,1571260144570⟩⟩,
        ⟨⟨true,42924993526⟩,⟨true,42867676394⟩⟩, ⟨⟨false,5064903201⟩,⟨false,5072093016⟩⟩,
        ⟨⟨true,360316021⟩,⟨true,359447947⟩⟩, ⟨⟨false,36940419⟩,⟨false,37048316⟩⟩,
        ⟨⟨true,3405633⟩,⟨true,3391797⟩⟩, ⟨⟨false,346535⟩,⟨false,348417⟩⟩,
        ⟨⟨true,35091⟩,⟨true,34737⟩⟩, ⟨⟨false,3568⟩,⟨false,3730⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049646313192⟩,⟨false,2050091193006⟩⟩, [
        ⟨⟨false,2045243178535⟩,⟨false,2045690791620⟩⟩,
        ⟨⟨true,1317293467⟩,⟨true,1233021394⟩⟩, ⟨⟨false,8780708772⟩,⟨false,8791192391⟩⟩,
        ⟨⟨true,10709614⟩,⟨true,9299293⟩⟩, ⟨⟨false,70136991⟩,⟨false,70326462⟩⟩,
        ⟨⟨true,107166⟩,⟨true,81734⟩⟩, ⟨⟨false,674096⟩,⟨false,677593⟩⟩,
        ⟨⟨true,1273⟩,⟨true,675⟩⟩, ⟨⟨false,7017⟩,⟨false,7239⟩⟩, ⟨⟨true,106⟩,⟨false,87⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049646313192⟩,⟨false,2050091193006⟩⟩,
        ⟨⟨true,1322164947⟩,⟨true,1238178018⟩⟩, ⟨⟨false,8815882628⟩,⟨false,8826419508⟩⟩,
        ⟨⟨true,10761259⟩,⟨true,9342347⟩⟩, ⟨⟨false,70475189⟩,⟨false,70665879⟩⟩,
        ⟨⟨true,107741⟩,⟨true,82138⟩⟩, ⟨⟨false,677655⟩,⟨false,681172⟩⟩,
        ⟨⟨true,1277⟩,⟨true,680⟩⟩, ⟨⟨false,7053⟩,⟨false,7282⟩⟩, ⟨⟨true,108⟩,⟨false,86⟩⟩,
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
    ⟨true, ⟨⟨false,952892999096⟩,⟨false,953197949317⟩⟩, [
        ⟨⟨false,948989803407⟩,⟨false,949297076523⟩⟩,
        ⟨⟨true,84536385213⟩,⟨true,84480309678⟩⟩, ⟨⟨false,7781067300⟩,⟨false,7790973587⟩⟩,
        ⟨⟨true,740182840⟩,⟨true,738633415⟩⟩, ⟨⟨false,71960647⟩,⟨false,72185271⟩⟩,
        ⟨⟨true,7196913⟩,⟨true,7165785⟩⟩, ⟨⟨false,726665⟩,⟨false,730877⟩⟩,
        ⟨⟨true,75379⟩,⟨true,74793⟩⟩, ⟨⟨false,7784⟩,⟨false,7886⟩⟩, ⟨⟨true,854⟩,⟨true,801⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,952892999096⟩,⟨false,953197949317⟩⟩,
        ⟨⟨true,84907196539⟩,⟨true,84850704856⟩⟩, ⟨⟨false,7817157208⟩,⟨false,7827139142⟩⟩,
        ⟨⟨true,743788756⟩,⟨true,742227650⟩⟩, ⟨⟨false,72325176⟩,⟨false,72551479⟩⟩,
        ⟨⟨true,7234674⟩,⟨true,7203319⟩⟩, ⟨⟨false,730580⟩,⟨false,734822⟩⟩,
        ⟨⟨true,75796⟩,⟨true,75205⟩⟩, ⟨⟨false,7827⟩,⟨false,7931⟩⟩, ⟨⟨true,858⟩,⟨true,807⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1633445577719⟩,⟨false,1633834409097⟩⟩, [
        ⟨⟨false,1629110018713⟩,⟨false,1629500536442⟩⟩,
        ⟨⟨true,105978895639⟩,⟨true,105895122632⟩⟩, ⟨⟨false,8644359901⟩,⟨false,8657486487⟩⟩,
        ⟨⟨true,779076559⟩,⟨true,777273687⟩⟩, ⟨⟨false,73792564⟩,⟨false,74035935⟩⟩,
        ⟨⟨true,7288346⟩,⟨true,7255849⟩⟩, ⟨⟨false,731190⟩,⟨false,735533⟩⟩,
        ⟨⟨true,75642⟩,⟨true,75008⟩⟩, ⟨⟨false,7777⟩,⟨false,7927⟩⟩, ⟨⟨true,886⟩,⟨true,785⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1633445577719⟩,⟨false,1633834409097⟩⟩,
        ⟨⟨true,106369141725⟩,⟨true,106284872729⟩⟩, ⟨⟨false,8681367594⟩,⟨false,8694576694⟩⟩,
        ⟨⟨true,782728142⟩,⟨true,780913060⟩⟩, ⟨⟨false,74159371⟩,⟨false,74404459⟩⟩,
        ⟨⟨true,7326227⟩,⟨true,7293499⟩⟩, ⟨⟨false,735111⟩,⟨false,739484⟩⟩,
        ⟨⟨true,76060⟩,⟨true,75420⟩⟩, ⟨⟨false,7820⟩,⟨false,7972⟩⟩, ⟨⟨true,890⟩,⟨true,791⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2068696037876⟩,⟨false,2069146422079⟩⟩, [
        ⟨⟨false,2064146910224⟩,⟨false,2064598949808⟩⟩,
        ⟨⟨true,94478391935⟩,⟨true,94376004591⟩⟩, ⟨⟨false,9070746505⟩,⟨false,9085021598⟩⟩,
        ⟨⟨true,760981362⟩,⟨true,759085975⟩⟩, ⟨⟨false,74618605⟩,⟨false,74868920⟩⟩,
        ⟨⟨true,7248903⟩,⟨true,7215876⟩⟩, ⟨⟨false,733115⟩,⟨false,737531⟩⟩,
        ⟨⟨true,75564⟩,⟨true,74882⟩⟩, ⟨⟨false,7764⟩,⟨false,7962⟩⟩, ⟨⟨true,902⟩,⟨true,753⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2068696037876⟩,⟨false,2069146422079⟩⟩,
        ⟨⟨true,94859546183⟩,⟨true,94756695146⟩⟩, ⟨⟨false,9108168222⟩,⟨false,9122527785⟩⟩,
        ⟨⟨true,764613159⟩,⟨true,762705402⟩⟩, ⟨⟨false,74986386⟩,⟨false,75238431⟩⟩,
        ⟨⟨true,7286735⟩,⟨true,7253473⟩⟩, ⟨⟨false,737039⟩,⟨false,741485⟩⟩,
        ⟨⟨true,75982⟩,⟨true,75294⟩⟩, ⟨⟨false,7807⟩,⟨false,8007⟩⟩, ⟨⟨true,906⟩,⟨true,759⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2317967248977⟩,⟨false,2318513847694⟩⟩, [
        ⟨⟨false,2312487884434⟩,⟨false,2313036447594⟩⟩,
        ⟨⟨true,73424846459⟩,⟨true,73306484623⟩⟩, ⟨⟨false,10925994042⟩,⟨false,10942092509⟩⟩,
        ⟨⟨true,591523004⟩,⟨true,589409378⟩⟩, ⟨⟨false,90598806⟩,⟨false,90882372⟩⟩,
        ⟨⟨true,5699512⟩,⟨true,5661647⟩⟩, ⟨⟨false,886903⟩,⟨false,892024⟩⟩,
        ⟨⟨true,60010⟩,⟨true,59205⟩⟩, ⟨⟨false,9348⟩,⟨false,9597⟩⟩, ⟨⟨true,760⟩,⟨true,562⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2317967248977⟩,⟨false,2318513847694⟩⟩,
        ⟨⟨true,73721017968⟩,⟨true,73602201858⟩⟩, ⟨⟨false,10971435132⟩,⟨false,10987614749⟩⟩,
        ⟨⟨true,594377377⟩,⟨true,592250506⟩⟩, ⟨⟨false,91043754⟩,⟨false,91329259⟩⟩,
        ⟨⟨true,5729533⟩,⟨true,5691396⟩⟩, ⟨⟨false,891629⟩,⟨false,896787⟩⟩,
        ⟨⟨true,60343⟩,⟨true,59531⟩⟩, ⟨⟨false,9400⟩,⟨false,9649⟩⟩, ⟨⟨true,762⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,755914244096⟩,⟨false,773094113280⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,755914244096⟩,⟨false,773094113280⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z22B0
