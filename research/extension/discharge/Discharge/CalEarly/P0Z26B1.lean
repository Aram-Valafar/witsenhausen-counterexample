import Discharge.CalEarly.P0Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z26B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z26D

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

private def midA : Iv := ⟨⟨false,170724950016⟩,⟨false,173946175488⟩⟩
private def halfA : Iv := ⟨⟨false,3622502202385⟩,⟨false,3622503121150⟩⟩
private def midB : Iv := ⟨⟨false,7461634121863⟩,⟨false,7464896234141⟩⟩
private def halfB : Iv := ⟨⟨false,3668406969462⟩,⟨false,3668446937505⟩⟩
private def midDiff : Iv := ⟨⟨true,7290950058653⟩,⟨true,7290909171847⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612124000985⟩,⟨true,3612100931907⟩⟩,
    ⟨⟨false,128620073854⟩,⟨false,128620075077⟩⟩, ⟨⟨false,10612890⟩,⟨false,10813147⟩⟩,
    ⟨⟨true,22855541⟩,⟨true,22855474⟩⟩, ⟨⟨true,13069⟩,⟨true,12824⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30107⟩⟩, ⟨⟨false,14⟩,⟨false,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612100934478⟩,⟨false,3612124017759⟩⟩,
    ⟨⟨false,128648436101⟩,⟨false,128648529946⟩⟩, ⟨⟨false,447580817⟩,⟨false,447765072⟩⟩,
    ⟨⟨true,20116697⟩,⟨true,20114653⟩⟩, ⟨⟨true,495244⟩,⟨true,495065⟩⟩,
    ⟨⟨false,23535⟩,⟨false,23544⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492334095260⟩,⟨false,492489327548⟩⟩, [
        ⟨⟨false,490404537910⟩,⟨false,490560324779⟩⟩,
        ⟨⟨true,42680599384⟩,⟨true,42653249666⟩⟩, ⟨⟨false,3848184100⟩,⟨false,3851667515⟩⟩,
        ⟨⟨true,359384068⟩,⟨true,358812363⟩⟩, ⟨⟨false,34438510⟩,⟨false,34524266⟩⟩,
        ⟨⟨true,3400148⟩,⟨true,3387976⟩⟩, ⟨⟨false,340258⟩,⟨false,341947⟩⟩,
        ⟨⟨true,35006⟩,⟨true,34752⟩⟩, ⟨⟨false,3584⟩,⟨false,3652⟩⟩, ⟨⟨true,405⟩,⟨true,356⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492334095260⟩,⟨false,492489327548⟩⟩,
        ⟨⟨true,42860528832⟩,⟨true,42833268367⟩⟩, ⟨⟨false,3865454956⟩,⟨false,3868963467⟩⟩,
        ⟨⟨true,361087526⟩,⟨true,360511703⟩⟩, ⟨⟨false,34609211⟩,⟨false,34695571⟩⟩,
        ⟨⟨true,3417677⟩,⟨true,3405421⟩⟩, ⟨⟨false,342066⟩,⟨false,343768⟩⟩,
        ⟨⟨true,35197⟩,⟨true,34942⟩⟩, ⟨⟨false,3605⟩,⟨false,3672⟩⟩, ⟨⟨true,406⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1035050753050⟩,⟨false,1035276747121⟩⟩, [
        ⟨⟨false,1032814866957⟩,⟨false,1033042266815⟩⟩,
        ⟨⟨true,58449220559⟩,⟨true,58406756866⟩⟩, ⟨⟨false,4458740167⟩,⟨false,4464100337⟩⟩,
        ⟨⟨true,386189421⟩,⟨true,385467865⟩⟩, ⟨⟨false,35679997⟩,⟨false,35776924⟩⟩,
        ⟨⟨true,3461186⟩,⟨true,3448177⟩⟩, ⟨⟨false,343243⟩,⟨false,345025⟩⟩,
        ⟨⟨true,35189⟩,⟨true,34885⟩⟩, ⟨⟨false,3574⟩,⟨false,3690⟩⟩, ⟨⟨true,437⟩,⟨true,340⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1035050753050⟩,⟨false,1035276747121⟩⟩,
        ⟨⟨true,58642494154⟩,⟨true,58600176997⟩⟩, ⟨⟨false,4476633126⟩,⟨false,4482022014⟩⟩,
        ⟨⟨true,387923344⟩,⟨true,387197399⟩⟩, ⟨⟨false,35852204⟩,⟨false,35949755⟩⟩,
        ⟨⟨true,3478793⟩,⟨true,3465699⟩⟩, ⟨⟨false,345056⟩,⟨false,346851⟩⟩,
        ⟨⟨true,35380⟩,⟨true,35076⟩⟩, ⟨⟨false,3595⟩,⟨false,3710⟩⟩, ⟨⟨true,438⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572241178648⟩,⟨false,1572536686121⟩⟩, [
        ⟨⟨false,1569704208099⟩,⟨false,1570001952410⟩⟩,
        ⟨⟨true,42929927558⟩,⟨true,42872129448⟩⟩, ⟨⟨false,5058855686⟩,⟨false,5066049280⟩⟩,
        ⟨⟨true,360031067⟩,⟨true,359163071⟩⟩, ⟨⟨false,36896829⟩,⟨false,37004679⟩⟩,
        ⟨⟨true,3402239⟩,⟨true,3388416⟩⟩, ⟨⟨false,346165⟩,⟨false,348039⟩⟩,
        ⟨⟨true,35058⟩,⟨true,34706⟩⟩, ⟨⟨false,3564⟩,⟨false,3728⟩⟩, ⟨⟨true,453⟩,⟨true,308⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572241178648⟩,⟨false,1572536686121⟩⟩,
        ⟨⟨true,43110049817⟩,⟨true,43052454502⟩⟩, ⟨⟨false,5077358398⟩,⟨false,5084584239⟩⟩,
        ⟨⟨true,361735428⟩,⟨true,360862773⟩⟩, ⟨⟨false,37070512⟩,⟨false,37179005⟩⟩,
        ⟨⟨true,3419772⟩,⟨true,3405860⟩⟩, ⟨⟨false,347981⟩,⟨false,349868⟩⟩,
        ⟨⟨true,35249⟩,⟨true,34897⟩⟩, ⟨⟨false,3585⟩,⟨false,3748⟩⟩, ⟨⟨true,454⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049688087967⟩,⟨false,2050132978234⟩⟩, [
        ⟨⟨false,2045284749911⟩,⟨false,2045732389988⟩⟩,
        ⟨⟨true,1622232048⟩,⟨true,1537663832⟩⟩, ⟨⟨false,8781080857⟩,⟨false,8791598777⟩⟩,
        ⟨⟨true,13340113⟩,⟨true,11925908⟩⟩, ⟨⟨false,70140830⟩,⟨false,70330743⟩⟩,
        ⟨⟨true,134362⟩,⟨true,108879⟩⟩, ⟨⟨false,674140⟩,⟨false,677639⟩⟩,
        ⟨⟨true,1581⟩,⟨true,983⟩⟩, ⟨⟨false,7013⟩,⟨false,7241⟩⟩, ⟨⟨true,113⟩,⟨false,82⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049688087967⟩,⟨false,2050132978234⟩⟩,
        ⟨⟨true,1628420891⟩,⟨true,1544138457⟩⟩, ⟨⟨false,8816257001⟩,⟨false,8826827672⟩⟩,
        ⟨⟨true,13405376⟩,⟨true,11982589⟩⟩, ⟨⟨false,70479056⟩,⟨false,70670191⟩⟩,
        ⟨⟨true,135092⟩,⟨true,109438⟩⟩, ⟨⟨false,677700⟩,⟨false,681218⟩⟩,
        ⟨⟨true,1587⟩,⟨true,991⟩⟩, ⟨⟨false,7055⟩,⟨false,7281⟩⟩, ⟨⟨true,111⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,955522436058⟩,⟨false,955828104120⟩⟩, [
        ⟨⟨false,951609519076⟩,⟨false,951917497312⟩⟩,
        ⟨⟨true,84758378623⟩,⟨true,84701880182⟩⟩, ⟨⟨false,7800446824⟩,⟨false,7810424171⟩⟩,
        ⟨⟨true,741935230⟩,⟨true,740375789⟩⟩, ⟨⟨false,72120713⟩,⟨false,72346646⟩⟩,
        ⟨⟨true,7212015⟩,⟨true,7180726⟩⟩, ⟨⟨false,728073⟩,⟨false,732311⟩⟩,
        ⟨⟨true,75516⟩,⟨true,74927⟩⟩, ⟨⟨false,7796⟩,⟨false,7901⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,955522436058⟩,⟨false,955828104120⟩⟩,
        ⟨⟨true,85130066200⟩,⟨true,85073150247⟩⟩, ⟨⟨false,7836617118⟩,⟨false,7846670415⟩⟩,
        ⟨⟨true,745548693⟩,⟨true,743977536⟩⟩, ⟨⟨false,72485950⟩,⟨false,72713561⟩⟩,
        ⟨⟨true,7249844⟩,⟨true,7218326⟩⟩, ⟨⟨false,731994⟩,⟨false,736258⟩⟩,
        ⟨⟨true,75932⟩,⟨true,75341⟩⟩, ⟨⟨false,7840⟩,⟨false,7944⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1636734356471⟩,⟨false,1637124351907⟩⟩, [
        ⟨⟨false,1632388896006⟩,⟨false,1632780566710⟩⟩,
        ⟨⟨true,106214411637⟩,⟨true,106130011157⟩⟩, ⟨⟨false,8664091291⟩,⟨false,8677302676⟩⟩,
        ⟨⟨true,780835372⟩,⟨true,779021671⟩⟩, ⟨⟨false,73952369⟩,⟨false,74197094⟩⟩,
        ⟨⟨true,7303410⟩,⟨true,7270750⟩⟩, ⟨⟨false,732595⟩,⟨false,736965⟩⟩,
        ⟨⟨true,75779⟩,⟨true,75141⟩⟩, ⟨⟨false,7789⟩,⟨false,7942⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1636734356471⟩,⟨false,1637124351907⟩⟩,
        ⟨⟨true,106605537010⟩,⟨true,106520639114⟩⟩, ⟨⟨false,8701179243⟩,⟨false,8714473458⟩⟩,
        ⟨⟨true,784494489⟩,⟨true,782668535⟩⟩, ⟨⟨false,74319881⟩,⟨false,74566322⟩⟩,
        ⟨⟨true,7341359⟩,⟨true,7308464⟩⟩, ⟨⟨false,736521⟩,⟨false,740917⟩⟩,
        ⟨⟨true,76195⟩,⟨true,75556⟩⟩, ⟨⟨false,7833⟩,⟨false,7985⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2071619331857⟩,⟨false,2072071094411⟩⟩, [
        ⟨⟨false,2067060357651⟩,⟨false,2067513767480⟩⟩,
        ⟨⟨true,94718841410⟩,⟨true,94615740778⟩⟩, ⟨⟨false,9090364002⟩,⟨false,9104726006⟩⟩,
        ⟨⟨true,762740678⟩,⟨true,760834330⟩⟩, ⟨⟨false,74778612⟩,⟨false,75030298⟩⟩,
        ⟨⟨true,7263948⟩,⟨true,7230754⟩⟩, ⟨⟨false,734522⟩,⟨false,738964⟩⟩,
        ⟨⟨true,75701⟩,⟨true,75015⟩⟩, ⟨⟨false,7776⟩,⟨false,7977⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2071619331857⟩,⟨false,2072071094411⟩⟩,
        ⟨⟨true,95100875165⟩,⟨true,94997309405⟩⟩, ⟨⟨false,9127866084⟩,⟨false,9142312871⟩⟩,
        ⟨⟨true,766379995⟩,⟨true,764461241⟩⟩, ⟨⟨false,75147100⟩,⟨false,75400515⟩⟩,
        ⟨⟨true,7301847⟩,⟨true,7268418⟩⟩, ⟨⟨false,738451⟩,⟨false,742919⟩⟩,
        ⟨⟨true,76117⟩,⟨true,75430⟩⟩, ⟨⟨false,7820⟩,⟨false,8020⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2320225862954⟩,⟨false,2320773793139⟩⟩, [
        ⟨⟨false,2314738864207⟩,⟨false,2315288754447⟩⟩,
        ⟨⟨true,73718333525⟩,⟨true,73599250820⟩⟩, ⟨⟨false,10941189083⟩,⟨false,10957379499⟩⟩,
        ⟨⟨true,593664081⟩,⟨true,591539115⟩⟩, ⟨⟨false,90724896⟩,⟨false,91009849⟩⟩,
        ⟨⟨true,5717641⟩,⟨true,5679605⟩⟩, ⟨⟨false,888028⟩,⟨false,893166⟩⟩,
        ⟨⟨true,60172⟩,⟨true,59367⟩⟩, ⟨⟨false,9358⟩,⟨false,9609⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2320225862954⟩,⟨false,2320773793139⟩⟩,
        ⟨⟨true,74015575710⟩,⟨true,73896037302⟩⟩, ⟨⟨false,10986693532⟩,⟨false,11002965446⟩⟩,
        ⟨⟨true,596527516⟩,⟨true,594389276⟩⟩, ⟨⟨false,91170406⟩,⟨false,91457298⟩⟩,
        ⟨⟨true,5747740⟩,⟨true,5709438⟩⟩, ⟨⟨false,892761⟩,⟨false,897933⟩⟩,
        ⟨⟨true,60504⟩,⟨true,59694⟩⟩, ⟨⟨false,9408⟩,⟨false,9662⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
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
        (hz : (⟨⟨false,910533066752⟩,⟨false,927712935936⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,910533066752⟩,⟨false,927712935936⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z26B1
