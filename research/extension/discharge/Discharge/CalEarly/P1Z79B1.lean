import Discharge.CalEarly.P1Z79D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z79B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z79D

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

private def midA : Iv := ⟨⟨false,7460003079042⟩,⟨false,7461634122195⟩⟩
private def halfA : Iv := ⟨⟨false,3668386992316⟩,⟨false,3668406969791⟩⟩
private def midB : Iv := ⟨⟨false,14930580702739⟩,⟨false,14932270881008⟩⟩
private def halfB : Iv := ⟨⟨false,3802190631376⟩,⟨false,3802229789027⟩⟩
private def midDiff : Iv := ⟨⟨true,7470636758817⟩,⟨true,7470577623695⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711036374211⟩,⟨true,3711002452903⟩⟩,
    ⟨⟨false,128648389268⟩,⟨false,128648436139⟩⟩, ⟨⟨false,447489684⟩,⟨false,447581811⟩⟩,
    ⟨⟨true,20117715⟩,⟨true,20116690⟩⟩, ⟨⟨true,495074⟩,⟨true,494982⟩⟩,
    ⟨⟨false,23539⟩,⟨false,23546⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711003467789⟩,⟨false,3711035373148⟩⟩,
    ⟨⟨false,129453896894⟩,⟨false,129454250887⟩⟩, ⟨⟨false,829950812⟩,⟨false,830030567⟩⟩,
    ⟨⟨true,15600904⟩,⟨true,15600061⟩⟩, ⟨⟨true,780870⟩,⟨true,780814⟩⟩,
    ⟨⟨false,14795⟩,⟨false,14800⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955376833588⟩,⟨false,955534744966⟩⟩, [
        ⟨⟨false,951462019550⟩,⟨false,951623717973⟩⟩,
        ⟨⟨true,84759726896⟩,⟨true,84707407998⟩⟩, ⟨⟨false,7802561674⟩,⟨false,7812915651⟩⟩,
        ⟨⟨true,742384554⟩,⟨true,740720690⟩⟩, ⟨⟨false,72167774⟩,⟨false,72410349⟩⟩,
        ⟨⟨true,7220294⟩,⟨true,7186714⟩⟩, ⟨⟨false,728811⟩,⟨false,733340⟩⟩,
        ⟨⟨true,75642⟩,⟨true,75015⟩⟩, ⟨⟨false,7806⟩,⟨false,7915⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,955376833588⟩,⟨false,955534744966⟩⟩,
        ⟨⟨true,85131563389⟩,⟨true,85078928026⟩⟩, ⟨⟨false,7838762890⟩,⟨false,7849186578⟩⟩,
        ⟨⟨true,746001458⟩,⟨true,744326155⟩⟩, ⟨⟨false,72533453⟩,⟨false,72777711⟩⟩,
        ⟨⟨true,7258181⟩,⟨true,7224364⟩⟩, ⟨⟨false,732734⟩,⟨false,737297⟩⟩,
        ⟨⟨true,76059⟩,⟨true,75430⟩⟩, ⟨⟨false,7849⟩,⟨false,7960⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1636552180870⟩,⟨false,1636757554690⟩⟩, [
        ⟨⟨false,1632204217693⟩,⟨false,1632412987159⟩⟩,
        ⟨⟨true,106233035931⟩,⟨true,106147647894⟩⟩, ⟨⟨false,8666996078⟩,⟨false,8680937988⟩⟩,
        ⟨⟨true,781355799⟩,⟨true,779415196⟩⟩, ⟨⟨false,74002363⟩,⟨false,74265117⟩⟩,
        ⟨⟨true,7311949⟩,⟨true,7276912⟩⟩, ⟨⟨false,733344⟩,⟨false,738007⟩⟩,
        ⟨⟨true,75906⟩,⟨true,75230⟩⟩, ⟨⟨false,7799⟩,⟨false,7956⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1636552180870⟩,⟨false,1636757554690⟩⟩,
        ⟨⟨true,106624337291⟩,⟨true,106538558650⟩⟩, ⟨⟨false,8704116799⟩,⟨false,8718135238⟩⟩,
        ⟨⟨true,785018465⟩,⟨true,783065886⟩⟩, ⟨⟨false,74370321⟩,⟨false,74634800⟩⟩,
        ⟨⟨true,7349955⟩,⟨true,7314680⟩⟩, ⟨⟨false,737273⟩,⟨false,741972⟩⟩,
        ⟨⟨true,76324⟩,⟨true,75645⟩⟩, ⟨⟨false,7842⟩,⟨false,8001⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2071477752345⟩,⟨false,2071724575120⟩⟩, [
        ⟨⟨false,2066916474223⟩,⟨false,2067166792514⟩⟩,
        ⟨⟨true,94748909744⟩,⟨true,94641319049⟩⟩, ⟨⟨false,9092647145⟩,⟨false,9107932908⟩⟩,
        ⟨⟨true,763296313⟩,⟨true,761252052⟩⟩, ⟨⟨false,74826590⟩,⟨false,75096930⟩⟩,
        ⟨⟨true,7272602⟩,⟨true,7236995⟩⟩, ⟨⟨false,735266⟩,⟨false,740003⟩⟩,
        ⟨⟨true,75828⟩,⟨true,75104⟩⟩, ⟨⟨false,7786⟩,⟨false,7991⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2071477752345⟩,⟨false,2071724575120⟩⟩,
        ⟨⟨true,95131132953⟩,⟨true,95023186743⟩⟩, ⟨⟨false,9130181163⟩,⟨false,9145545370⟩⟩,
        ⟨⟨true,766939231⟩,⟨true,764882836⟩⟩, ⟨⟨false,75195521⟩,⟨false,75467602⟩⟩,
        ⟨⟨true,7310560⟩,⟨true,7274714⟩⟩, ⟨⟨false,739198⟩,⟨false,743969⟩⟩,
        ⟨⟨true,76246⟩,⟨true,75519⟩⟩, ⟨⟨false,7829⟩,⟨false,8036⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320158060983⟩,⟨false,2320464156667⟩⟩, [
        ⟨⟨false,2314668885669⟩,⟨false,2314979143463⟩⟩,
        ⟨⟨true,73749310487⟩,⟨true,73626529753⟩⟩, ⟨⟨false,10942808612⟩,⟨false,10960039392⟩⟩,
        ⟨⟨true,594330034⟩,⟨true,592040596⟩⟩, ⟨⟨false,90758041⟩,⟨false,91065565⟩⟩,
        ⟨⟨true,5728146⟩,⟨true,5687186⟩⟩, ⟨⟨false,888548⟩,⟨false,894048⟩⟩,
        ⟨⟨true,60326⟩,⟨true,59472⟩⟩, ⟨⟨false,9362⟩,⟨false,9623⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2320158060983⟩,⟨false,2320464156667⟩⟩,
        ⟨⟨true,74046779322⟩,⟨true,73923675551⟩⟩, ⟨⟨false,10988339215⟩,⟨false,11005643790⟩⟩,
        ⟨⟨true,597197845⟩,⟨true,594895460⟩⟩, ⟨⟨false,91203900⟩,⟨false,91513373⟩⟩,
        ⟨⟨true,5758313⟩,⟨true,5717088⟩⟩, ⟨⟨false,893279⟩,⟨false,898821⟩⟩,
        ⟨⟨true,60660⟩,⟨true,59803⟩⟩, ⟨⟨false,9415⟩,⟨false,9674⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2003015709618⟩,⟨false,2003683252848⟩⟩, [
        ⟨⟨false,1994337244281⟩,⟨false,1995000394687⟩⟩,
        ⟨⟨true,183069838688⟩,⟨true,182892004880⟩⟩,
        ⟨⟨false,17303448531⟩,⟨false,17335245052⟩⟩, ⟨⟨true,1686813777⟩,⟨true,1681923172⟩⟩,
        ⟨⟨false,167268981⟩,⟨false,167967282⟩⟩, ⟨⟨true,17051157⟩,⟨true,16955504⟩⟩,
        ⟨⟨false,1746067⟩,⟨false,1758859⟩⟩, ⟨⟨true,183866⟩,⟨true,182153⟩⟩,
        ⟨⟨false,19196⟩,⟨false,19449⟩⟩, ⟨⟨true,2094⟩,⟨true,2025⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2003015709618⟩,⟨false,2003683252848⟩⟩,
        ⟨⟨true,183914801448⟩,⟨true,183735668813⟩⟩,
        ⟨⟨false,17387361637⟩,⟨false,17419388960⟩⟩, ⟨⟨true,1695355972⟩,⟨true,1690430140⟩⟩,
        ⟨⟨false,168145128⟩,⟨false,168848438⟩⟩, ⟨⟨true,17143263⟩,⟨true,17046927⟩⟩,
        ⟨⟨false,1755708⟩,⟨false,1768596⟩⟩, ⟨⟨true,184903⟩,⟨true,183182⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19558⟩⟩, ⟨⟨true,2105⟩,⟨true,2036⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2892651277090⟩,⟨false,2893570691063⟩⟩, [
        ⟨⟨false,2883330517548⟩,⟨false,2884244399948⟩⟩,
        ⟨⟨true,213554306805⟩,⟨true,213311191789⟩⟩,
        ⟨⟨false,18585277147⟩,⟨false,18623427682⟩⟩, ⟨⟨true,1746420193⟩,⟨true,1741039374⟩⟩,
        ⟨⟨false,170136458⟩,⟨false,170870614⟩⟩, ⟨⟨true,17197391⟩,⟨true,17099162⟩⟩,
        ⟨⟨false,1753414⟩,⟨false,1766418⟩⟩, ⟨⟨true,184286⟩,⟨true,182518⟩⟩,
        ⟨⟨false,19197⟩,⟨false,19498⟩⟩, ⟨⟨true,2126⟩,⟨true,2009⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2892651277090⟩,⟨false,2893570691063⟩⟩,
        ⟨⟨true,214429040765⟩,⟨true,214184482050⟩⟩,
        ⟨⟨false,18670627622⟩,⟨false,18709021484⟩⟩, ⟨⟨true,1755035392⟩,⟨true,1749618381⟩⟩,
        ⟨⟨false,171016296⟩,⟨false,171755533⟩⟩, ⟨⟨true,17289693⟩,⟨true,17190778⟩⟩,
        ⟨⟨false,1763064⟩,⟨false,1776168⟩⟩, ⟨⟨true,185323⟩,⟨true,183547⟩⟩,
        ⟨⟨false,19306⟩,⟨false,19607⟩⟩, ⟨⟨true,2137⟩,⟨true,2020⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3243626334930⟩,⟨false,3244665186318⟩⟩, [
        ⟨⟨false,3234155860401⟩,⟨false,3235189349571⟩⟩,
        ⟨⟨true,205142201824⟩,⟨true,204876658391⟩⟩,
        ⟨⟨false,18883896930⟩,⟨false,18923049992⟩⟩, ⟨⟨true,1734056217⟩,⟨true,1728609696⟩⟩,
        ⟨⟨false,170692299⟩,⟨false,171431277⟩⟩, ⟨⟨true,17171113⟩,⟨true,17072508⟩⟩,
        ⟨⟨false,1754683⟩,⟨false,1767751⟩⟩, ⟨⟨true,184240⟩,⟨true,182424⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19531⟩⟩, ⟨⟨true,2142⟩,⟨true,1977⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3243626334930⟩,⟨false,3244665186318⟩⟩,
        ⟨⟨true,206010723717⟩,⟨true,205743757283⟩⟩,
        ⟨⟨false,18969527036⟩,⟨false,19008922740⟩⟩, ⟨⟨true,1742658219⟩,⟨true,1737175423⟩⟩,
        ⟨⟨false,171572786⟩,⟨false,172316851⟩⟩, ⟨⟨true,17263383⟩,⟨true,17164091⟩⟩,
        ⟨⟨false,1764334⟩,⟨false,1777503⟩⟩, ⟨⟨true,185277⟩,⟨true,183453⟩⟩,
        ⟨⟨false,19291⟩,⟨false,19640⟩⟩, ⟨⟨true,2153⟩,⟨true,1988⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3366614447335⟩,⟨false,3367720037240⟩⟩, [
        ⟨⟨false,3356703600514⟩,⟨false,3357804215441⟩⟩,
        ⟨⟨true,194972704421⟩,⟨true,194699772773⟩⟩,
        ⟨⟨false,19761860688⟩,⟨false,19802133514⟩⟩, ⟨⟨true,1655302124⟩,⟨true,1649730726⟩⟩,
        ⟨⟨false,178008137⟩,⟨false,178762357⟩⟩, ⟨⟨true,16470220⟩,⟨true,16369450⟩⟩,
        ⟨⟨false,1823635⟩,⟨false,1837029⟩⟩, ⟨⟨true,177316⟩,⟨true,175427⟩⟩,
        ⟨⟨false,19872⟩,⟨false,20269⟩⟩, ⟨⟨true,2091⟩,⟨true,1877⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3366614447335⟩,⟨false,3367720037240⟩⟩,
        ⟨⟨true,195801727015⟩,⟨true,195527378658⟩⟩,
        ⟨⟨false,19851161419⟩,⟨false,19891676402⟩⟩, ⟨⟨true,1663552245⟩,⟨true,1657944607⟩⟩,
        ⟨⟨false,178923250⟩,⟨false,179682597⟩⟩, ⟨⟨true,16559005⟩,⟨true,16457538⟩⟩,
        ⟨⟨false,1833642⟩,⟨false,1847140⟩⟩, ⟨⟨true,178316⟩,⟨true,176419⟩⟩,
        ⟨⟨false,19984⟩,⟨false,20382⟩⟩, ⟨⟨true,2101⟩,⟨true,1888⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,901943132160⟩,⟨false,910533066752⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,901943132160⟩,⟨false,910533066752⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z79B1
