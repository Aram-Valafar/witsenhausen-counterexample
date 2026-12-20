import Discharge.CalEarly.P0Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z20B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z20D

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

private def midA : Iv := ⟨⟨false,115964116992⟩,⟨false,122406567936⟩⟩
private def halfA : Iv := ⟨⟨false,3622489210946⟩,⟨false,3622490481760⟩⟩
private def midB : Iv := ⟨⟨false,7406183517025⟩,⟨false,7412706598711⟩⟩
private def halfB : Iv := ⟨⟨false,3667730189086⟩,⟨false,3667809549016⟩⟩
private def midDiff : Iv := ⟨⟨true,7290300030775⟩,⟨true,7290219400033⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611757143391⟩,⟨true,3611711587760⟩⟩,
    ⟨⟨false,128620090583⟩,⟨false,128620092271⟩⟩, ⟨⟨false,7208833⟩,⟨false,7609335⟩⟩,
    ⟨⟨true,22856445⟩,⟨true,22856353⟩⟩, ⟨⟨true,9198⟩,⟨true,8710⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30110⟩⟩, ⟨⟨false,10⟩,⟨false,12⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611711666775⟩,⟨false,3611757141484⟩⟩,
    ⟨⟨false,128646864201⟩,⟨false,128647047049⟩⟩, ⟨⟨false,444468904⟩,⟨false,444836998⟩⟩,
    ⟨⟨true,20151267⟩,⟨true,20147199⟩⟩, ⟨⟨true,492546⟩,⟨true,492195⟩⟩,
    ⟨⟨false,23607⟩,⟨false,23622⟩⟩, ⟨⟨false,537⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,489937435436⟩,⟨false,490232472504⟩⟩, [
        ⟨⟨false,488018808010⟩,⟨false,488314674233⟩⟩,
        ⟨⟨true,42467972157⟩,⟨true,42417979990⟩⟩, ⟨⟨false,3824656345⟩,⟨false,3831041719⟩⟩,
        ⟨⟨true,357338043⟩,⟨true,356420913⟩⟩, ⟨⟨false,34191484⟩,⟨false,34317141⟩⟩,
        ⟨⟨true,3378803⟩,⟨true,3362076⟩⟩, ⟨⟨false,337504⟩,⟨false,339713⟩⟩,
        ⟨⟨true,34769⟩,⟨true,34455⟩⟩, ⟨⟨false,3553⟩,⟨false,3628⟩⟩, ⟨⟨true,401⟩,⟨true,351⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,489937435436⟩,⟨false,490232472504⟩⟩,
        ⟨⟨true,42646798416⟩,⟨true,42596877092⟩⟩, ⟨⟨false,3841810661⟩,⟨false,3848226496⟩⟩,
        ⟨⟨true,359030100⟩,⟨true,358107963⟩⟩, ⟨⟨false,34360871⟩,⟨false,34487261⟩⟩,
        ⟨⟨true,3396204⟩,⟨true,3379379⟩⟩, ⟨⟨false,339299⟩,⟨false,341518⟩⟩,
        ⟨⟨true,34959⟩,⟨true,34643⟩⟩, ⟨⟨false,3574⟩,⟨false,3645⟩⟩, ⟨⟨true,405⟩,⟨true,353⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1031771086831⟩,⟨false,1032188601580⟩⟩, [
        ⟨⟨false,1029547245116⟩,⟨false,1029966716432⟩⟩,
        ⟨⟨true,58191733043⟩,⟨true,58113416760⟩⟩, ⟨⟨false,4432345182⟩,⟨false,4441335237⟩⟩,
        ⟨⟨true,384035325⟩,⟨true,382927272⟩⟩, ⟨⟨false,35424972⟩,⟨false,35564139⟩⟩,
        ⟨⟨true,3439539⟩,⟨true,3421839⟩⟩, ⟨⟨false,340467⟩,⟨false,342777⟩⟩,
        ⟨⟨true,34949⟩,⟨true,34587⟩⟩, ⟨⟨false,3543⟩,⟨false,3666⟩⟩, ⟨⟨true,433⟩,⟨true,335⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1031771086831⟩,⟨false,1032188601580⟩⟩,
        ⟨⟨true,58383837103⟩,⟨true,58305652909⟩⟩, ⟨⟨false,4450118141⟩,⟨false,4459142367⟩⟩,
        ⟨⟨true,385757671⟩,⟨true,384644315⟩⟩, ⟨⟨false,35595854⟩,⟨false,35735777⟩⟩,
        ⟨⟨true,3457016⟩,⟨true,3439218⟩⟩, ⟨⟨false,342265⟩,⟨false,344586⟩⟩,
        ⟨⟨true,35140⟩,⟨true,34775⟩⟩, ⟨⟨false,3564⟩,⟨false,3683⟩⟩, ⟨⟨true,437⟩,⟨true,337⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1569783132099⟩,⟨false,1570321773589⟩⟩, [
        ⟨⟨false,1567256828813⟩,⟨false,1567798538536⟩⟩,
        ⟨⟨true,42628076486⟩,⟨true,42521373871⟩⟩, ⟨⟨false,5034564577⟩,⟨false,5046124413⟩⟩,
        ⟨⟨true,357771095⟩,⟨true,356474532⟩⟩, ⟨⟨false,36647326⟩,⟨false,36799845⟩⟩,
        ⟨⟨true,3380299⟩,⟨true,3361640⟩⟩, ⟨⟨false,343404⟩,⟨false,345814⟩⟩,
        ⟨⟨true,34818⟩,⟨true,34407⟩⟩, ⟨⟨false,3533⟩,⟨false,3704⟩⟩, ⟨⟨true,449⟩,⟨true,303⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1569783132099⟩,⟨false,1570321773589⟩⟩,
        ⟨⟨true,42806963488⟩,⟨true,42700453691⟩⟩, ⟨⟨false,5052950601⟩,⟨false,5064548253⟩⟩,
        ⟨⟨true,359463703⟩,⟨true,358161558⟩⟩, ⟨⟨false,36819693⟩,⟨false,36972986⟩⟩,
        ⟨⟨true,3397703⟩,⟨true,3378942⟩⟩, ⟨⟨false,345206⟩,⟨false,347628⟩⟩,
        ⟨⟨true,35009⟩,⟨true,34595⟩⟩, ⟨⟨false,3554⟩,⟨false,3721⟩⟩, ⟨⟨true,453⟩,⟨true,305⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049426550197⟩,⟨false,2050253118652⟩⟩, [
        ⟨⟨false,2045022973790⟩,⟨false,2045853405036⟩⟩,
        ⟨⟨true,1113593650⟩,⟨true,957781789⟩⟩, ⟨⟨false,8776820112⟩,⟨false,8794593871⟩⟩,
        ⟨⟨true,9095921⟩,⟨true,6906916⟩⟩, ⟨⟨false,70091904⟩,⟨false,70366762⟩⟩,
        ⟨⟨true,91783⟩,⟨true,56834⟩⟩, ⟨⟨false,673536⟩,⟨false,678104⟩⟩,
        ⟨⟨true,1111⟩,⟨true,398⟩⟩, ⟨⟨false,7008⟩,⟨false,7252⟩⟩, ⟨⟨true,105⟩,⟨false,90⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049426550197⟩,⟨false,2050253118652⟩⟩,
        ⟨⟨true,1117473795⟩,⟨true,961921663⟩⟩, ⟨⟨false,8811986871⟩,⟨false,8829825647⟩⟩,
        ⟨⟨true,9138389⟩,⟨true,6938944⟩⟩, ⟨⟨false,70429962⟩,⟨false,70706302⟩⟩,
        ⟨⟨true,92263⟩,⟨true,57109⟩⟩, ⟨⟨false,677093⟩,⟨false,681681⟩⟩,
        ⟨⟨true,1119⟩,⟨true,398⟩⟩, ⟨⟨false,7047⟩,⟨false,7287⟩⟩, ⟨⟨true,107⟩,⟨false,91⟩⟩,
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
    ⟨true, ⟨⟨false,950561387079⟩,⟨false,951159467424⟩⟩, [
        ⟨⟨false,946666636409⟩,⟨false,947267523448⟩⟩,
        ⟨⟨true,84368626293⟩,⟨true,84266069279⟩⟩, ⟨⟨false,7760719132⟩,⟨false,7776654897⟩⟩,
        ⟨⟨true,738928977⟩,⟨true,736651020⟩⟩, ⟨⟨false,71763306⟩,⟨false,72073416⟩⟩,
        ⟨⟨true,7186817⟩,⟨true,7145784⟩⟩, ⟨⟨false,724604⟩,⟨false,729963⟩⟩,
        ⟨⟨true,75297⟩,⟨true,74579⟩⟩, ⟨⟨false,7761⟩,⟨false,7881⟩⟩, ⟨⟨true,853⟩,⟨true,797⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,950561387079⟩,⟨false,951159467424⟩⟩,
        ⟨⟨true,84738648110⟩,⟨true,84635631793⟩⟩, ⟨⟨false,7796725416⟩,⟨false,7812749073⟩⟩,
        ⟨⟨true,742528334⟩,⟨true,740236724⟩⟩, ⟨⟨false,72126959⟩,⟨false,72439005⟩⟩,
        ⟨⟨true,7224521⟩,⟨true,7183223⟩⟩, ⟨⟨false,728507⟩,⟨false,733903⟩⟩,
        ⟨⟨true,75712⟩,⟨true,74989⟩⟩, ⟨⟨false,7805⟩,⟨false,7925⟩⟩, ⟨⟨true,857⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1630528606633⟩,⟨false,1631283643918⟩⟩, [
        ⟨⟨false,1626201605581⟩,⟨false,1626959191648⟩⟩,
        ⟨⟨true,105803611405⟩,⟨true,105656367772⟩⟩, ⟨⟨false,8622899958⟩,⟨false,8643071346⟩⟩,
        ⟨⟨true,777829063⟩,⟨true,775237920⟩⟩, ⟨⟨false,73592568⟩,⟨false,73924926⟩⟩,
        ⟨⟨true,7278321⟩,⟨true,7235713⟩⟩, ⟨⟨false,729120⟩,⟨false,734624⟩⟩,
        ⟨⟨true,75561⟩,⟨true,74793⟩⟩, ⟨⟨false,7754⟩,⟨false,7922⟩⟩, ⟨⟨true,885⟩,⟨true,781⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1630528606633⟩,⟨false,1631283643918⟩⟩,
        ⟨⟨true,106193053252⟩,⟨true,106045276386⟩⟩, ⟨⟨false,8659823495⟩,⟨false,8680089796⟩⟩,
        ⟨⟨true,781474084⟩,⟨true,778868730⟩⟩, ⟨⟨false,73958493⟩,⟨false,74292831⟩⟩,
        ⟨⟨true,7316144⟩,⟨true,7273269⟩⟩, ⟨⟨false,733031⟩,⟨false,738569⟩⟩,
        ⟨⟨true,75976⟩,⟨true,75204⟩⟩, ⟨⟨false,7798⟩,⟨false,7966⟩⟩, ⟨⟨true,889⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2066063527002⟩,⟨false,2066920594572⟩⟩, [
        ⟨⟨false,2061522724916⟩,⟨false,2062382516298⟩⟩,
        ⟨⟨true,94301179436⟩,⟨true,94124804494⟩⟩, ⟨⟨false,9049273980⟩,⟨false,9071136606⟩⟩,
        ⟨⟨true,759739139⟩,⟨true,757025870⟩⟩, ⟨⟨false,74418123⟩,⟨false,74759083⟩⟩,
        ⟨⟨true,7238917⟩,⟨true,7195681⟩⟩, ⟨⟨false,731044⟩,⟨false,736626⟩⟩,
        ⟨⟨true,75483⟩,⟨true,74667⟩⟩, ⟨⟨false,7741⟩,⟨false,7957⟩⟩, ⟨⟨true,901⟩,⟨true,749⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2066063527002⟩,⟨false,2066920594572⟩⟩,
        ⟨⟨true,94681523176⟩,⟨true,94504650323⟩⟩, ⟨⟨false,9086611675⟩,⟨false,9108571241⟩⟩,
        ⟨⟨true,763364371⟩,⟨true,760636728⟩⟩, ⟨⟨false,74785023⟩,⟨false,75127975⟩⟩,
        ⟨⟨true,7276690⟩,⟨true,7233187⟩⟩, ⟨⟨false,734956⟩,⟨false,740573⟩⟩,
        ⟨⟨true,75898⟩,⟨true,75078⟩⟩, ⟨⟨false,7785⟩,⟨false,8001⟩⟩, ⟨⟨true,905⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2315852794768⟩,⟨false,2316880218944⟩⟩, [
        ⟨⟨false,2310379686802⟩,⟨false,2311410282628⟩⟩,
        ⟨⟨true,73207439836⟩,⟨true,73003371902⟩⟩, ⟨⟨false,10907776364⟩,⟨false,10932935273⟩⟩,
        ⟨⟨true,590008595⟩,⟨true,586904684⟩⟩, ⟨⟨false,90421665⟩,⟨false,90815511⟩⟩,
        ⟨⟨true,5687493⟩,⟨true,5637198⟩⟩, ⟨⟨false,885014⟩,⟨false,891544⟩⟩,
        ⟨⟨true,59911⟩,⟨true,58944⟩⟩, ⟨⟨false,9325⟩,⟨false,9596⟩⟩, ⟨⟨true,759⟩,⟨true,557⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2315852794768⟩,⟨false,2316880218944⟩⟩,
        ⟨⟨true,73502625655⟩,⟨true,73298060484⟩⟩, ⟨⟨false,10953148695⟩,⟨false,10978403922⟩⟩,
        ⟨⟨true,592855049⟩,⟨true,589735450⟩⟩, ⟨⟨false,90865850⟩,⟨false,91261964⟩⟩,
        ⟨⟨true,5717443⟩,⟨true,5666839⟩⟩, ⟨⟨false,889730⟩,⟨false,896304⟩⟩,
        ⟨⟨true,60242⟩,⟨true,59271⟩⟩, ⟨⟨false,9379⟩,⟨false,9650⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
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
        (hz : (⟨⟨false,618475290624⟩,⟨false,652835028992⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,618475290624⟩,⟨false,652835028992⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z20B0
