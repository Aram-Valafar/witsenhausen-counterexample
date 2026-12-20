import Discharge.CalEarly.P0Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z32B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z32D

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

private def midA : Iv := ⟨⟨false,196494753792⟩,⟨false,198105366528⟩⟩
private def halfA : Iv := ⟨⟨false,3622510033299⟩,⟨false,3622510559230⟩⟩
private def midB : Iv := ⟨⟨false,7487731985767⟩,⟨false,7489363176132⟩⟩
private def halfB : Iv := ⟨⟨false,3668727198675⟩,⟨false,3668747250375⟩⟩
private def midDiff : Iv := ⟨⟨true,7291257809604⟩,⟨true,7291237231975⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612297671699⟩,⟨true,3612286054366⟩⟩,
    ⟨⟨false,128620064018⟩,⟨false,128620064719⟩⟩, ⟨⟨false,12214759⟩,⟨false,12314892⟩⟩,
    ⟨⟨true,22854998⟩,⟨true,22854958⟩⟩, ⟨⟨true,14883⟩,⟨true,14759⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612286061037⟩,⟨false,3612297669868⟩⟩,
    ⟨⟨false,128649190674⟩,⟨false,128649238181⟩⟩, ⟨⟨false,449044170⟩,⟨false,449136350⟩⟩,
    ⟨⟨true,20100393⟩,⟨true,20099366⟩⟩, ⟨⟨true,496504⟩,⟨true,496412⟩⟩,
    ⟨⟨false,23502⟩,⟨false,23509⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493466099751⟩,⟨false,493550885959⟩⟩, [
        ⟨⟨false,491532696453⟩,⟨false,491617891072⟩⟩,
        ⟨⟨true,42765606279⟩,⟨true,42749763655⟩⟩, ⟨⟨false,3856746294⟩,⟨false,3858749255⟩⟩,
        ⟨⟨true,359991367⟩,⟨true,359596424⟩⟩, ⟨⟨false,34512221⟩,⟨false,34577489⟩⟩,
        ⟨⟨true,3404878⟩,⟨true,3395053⟩⟩, ⟨⟨false,340952⟩,⟨false,342369⟩⟩,
        ⟨⟨true,35045⟩,⟨true,34817⟩⟩, ⟨⟨false,3591⟩,⟨false,3655⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493466099751⟩,⟨false,493550885959⟩⟩,
        ⟨⟨true,42945879864⟩,⟨true,42930135405⟩⟩, ⟨⟨false,3874050319⟩,⟨false,3876075651⟩⟩,
        ⟨⟨true,361697560⟩,⟨true,361298946⟩⟩, ⟨⟨false,34683233⟩,⟨false,34749045⟩⟩,
        ⟨⟨true,3422428⟩,⟨true,3412528⟩⟩, ⟨⟨false,342760⟩,⟨false,344194⟩⟩,
        ⟨⟨true,35235⟩,⟨true,35010⟩⟩, ⟨⟨false,3613⟩,⟨false,3675⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036598951132⟩,⟨false,1036728553071⟩⟩, [
        ⟨⟨false,1034359180153⟩,⟨false,1034489899758⟩⟩,
        ⟨⟨true,58538586439⟩,⟨true,58514356443⟩⟩, ⟨⟨false,4467708325⟩,⟨false,4471215717⟩⟩,
        ⟨⟨true,386790896⟩,⟨true,386267282⟩⟩, ⟨⟨false,35754277⟩,⟨false,35829503⟩⟩,
        ⟨⟨true,3465867⟩,⟨true,3455274⟩⟩, ⟨⟨false,343939⟩,⟨false,345446⟩⟩,
        ⟨⟨true,35228⟩,⟨true,34950⟩⟩, ⟨⟨false,3581⟩,⟨false,3693⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036598951132⟩,⟨false,1036728553071⟩⟩,
        ⟨⟨true,58732207615⟩,⟨true,58708130952⟩⟩, ⟨⟨false,4485634456⟩,⟨false,4489167801⟩⟩,
        ⟨⟨true,388527545⟩,⟨true,387999991⟩⟩, ⟨⟨false,35926796⟩,⟨false,36002582⟩⟩,
        ⟨⟨true,3483496⟩,⟨true,3472824⟩⟩, ⟨⟨false,345751⟩,⟨false,347274⟩⟩,
        ⟨⟨true,35418⟩,⟨true,35144⟩⟩, ⟨⟨false,3603⟩,⟨false,3713⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573404809823⟩,⟨false,1573578201498⟩⟩, [
        ⟨⟨false,1570864132997⟩,⟨false,1571039330995⟩⟩,
        ⟨⟨true,43023539724⟩,⟨true,42990585357⟩⟩, ⟨⟨false,5067794845⟩,⟨false,5072763917⟩⟩,
        ⟨⟨true,360626645⟩,⟨true,359977689⟩⟩, ⟨⟨false,36971750⟩,⟨false,37056690⟩⟩,
        ⟨⟨true,3406869⟩,⟨true,3395530⟩⟩, ⟨⟨false,346863⟩,⟨false,348459⟩⟩,
        ⟨⟨true,35097⟩,⟨true,34771⟩⟩, ⟨⟨false,3571⟩,⟨false,3731⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573404809823⟩,⟨false,1573578201498⟩⟩,
        ⟨⟨true,43204012999⟩,⟨true,43171266000⟩⟩, ⟨⟨false,5086330775⟩,⟨false,5091329275⟩⟩,
        ⟨⟨true,362333727⟩,⟨true,361680561⟩⟩, ⟨⟨false,37145745⟩,⟨false,37231263⟩⟩,
        ⟨⟨true,3424426⟩,⟨true,3413003⟩⟩, ⟨⟨false,348680⟩,⟨false,350291⟩⟩,
        ⟨⟨true,35287⟩,⟨true,34965⟩⟩, ⟨⟨false,3593⟩,⟨false,3751⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049825642977⟩,⟨false,2050079660013⟩⟩, [
        ⟨⟨false,2045422453241⟩,⟨false,2045678641855⟩⟩,
        ⟨⟨true,1797907919⟩,⟨true,1749355990⟩⟩, ⟨⟨false,8783197527⟩,⟨false,8790043151⟩⟩,
        ⟨⟨true,14519607⟩,⟨true,13497905⟩⟩, ⟨⟨false,70164685⟩,⟨false,70311526⟩⟩,
        ⟨⟨true,143523⟩,⟨true,122837⟩⟩, ⟨⟨false,674436⟩,⟨false,677388⟩⟩,
        ⟨⟨true,1653⟩,⟨true,1116⟩⟩, ⟨⟨false,7018⟩,⟨false,7238⟩⟩, ⟨⟨true,114⟩,⟨false,80⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049825642977⟩,⟨false,2050079660013⟩⟩,
        ⟨⟨true,1804779981⟩,⟨true,1756526039⟩⟩, ⟨⟨false,8818377636⟩,⟨false,8825270421⟩⟩,
        ⟨⟨true,14590214⟩,⟨true,13560827⟩⟩, ⟨⟨false,70502980⟩,⟨false,70650925⟩⟩,
        ⟨⟨true,144295⟩,⟨true,123457⟩⟩, ⟨⟨false,677990⟩,⟨false,680974⟩⟩,
        ⟨⟨true,1662⟩,⟨true,1127⟩⟩, ⟨⟨false,7061⟩,⟨false,7277⟩⟩, ⟨⟨true,111⟩,⟨false,82⟩⟩,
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
    ⟨true, ⟨⟨false,957867485479⟩,⟨false,958025623352⟩⟩, [
        ⟨⟨false,953943433583⟩,⟨false,954103612440⟩⟩,
        ⟨⟨true,84970137172⟩,⟨true,84937109095⟩⟩, ⟨⟨false,7824448495⟩,⟨false,7831379985⟩⟩,
        ⟨⟨true,744050754⟩,⟨true,742858923⟩⟩, ⟨⟨false,72381149⟩,⟨false,72564046⟩⟩,
        ⟨⟨true,7234705⟩,⟨true,7208391⟩⟩, ⟨⟨false,731044⟩,⟨false,734708⟩⟩,
        ⟨⟨true,75775⟩,⟨true,75251⟩⟩, ⟨⟨false,7831⟩,⟨false,7927⟩⟩, ⟨⟨true,857⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,957867485479⟩,⟨false,958025623352⟩⟩,
        ⟨⟨true,85342967581⟩,⟨true,85309542034⟩⟩, ⟨⟨false,7860741584⟩,⟨false,7867743039⟩⟩,
        ⟨⟨true,747676360⟩,⟨true,746473776⟩⟩, ⟨⟨false,72747803⟩,⟨false,72932242⟩⟩,
        ⟨⟨true,7272671⟩,⟨true,7246142⟩⟩, ⟨⟨false,734981⟩,⟨false,738672⟩⟩,
        ⟨⟨true,76191⟩,⟨true,75663⟩⟩, ⟨⟨false,7874⟩,⟨false,7973⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1639666465442⟩,⟨false,1639872432580⟩⟩, [
        ⟨⟨false,1635309087382⟩,⟨false,1635516266432⟩⟩,
        ⟨⟨true,106456434999⟩,⟨true,106404097406⟩⟩, ⟨⟨false,8690107192⟩,⟨false,8699760740⟩⟩,
        ⟨⟨true,783028845⟩,⟨true,781612694⟩⟩, ⟨⟨false,74218710⟩,⟨false,74418657⟩⟩,
        ⟨⟨true,7326330⟩,⟨true,7298741⟩⟩, ⟨⟨false,735584⟩,⟨false,739372⟩⟩,
        ⟨⟨true,76039⟩,⟨true,75466⟩⟩, ⟨⟨false,7824⟩,⟨false,7968⟩⟩, ⟨⟨true,889⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1639666465442⟩,⟨false,1639872432580⟩⟩,
        ⟨⟨true,106848751291⟩,⟨true,106795933148⟩⟩, ⟨⟨false,8727320493⟩,⟨false,8737050820⟩⟩,
        ⟨⟨true,786700230⟩,⟨true,785272816⟩⟩, ⟨⟨false,74587648⟩,⟨false,74789176⟩⟩,
        ⟨⟨true,7364414⟩,⟨true,7336611⟩⟩, ⟨⟨false,739528⟩,⟨false,743342⟩⟩,
        ⟨⟨true,76456⟩,⟨true,75878⟩⟩, ⟨⟨false,7867⟩,⟨false,8014⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2074247086477⟩,⟨false,2074494720364⟩⟩, [
        ⟨⟨false,2069676683832⟩,⟨false,2069925396966⟩⟩,
        ⟨⟨true,94977077505⟩,⟨true,94911355272⟩⟩, ⟨⟨false,9115644562⟩,⟨false,9126173196⟩⟩,
        ⟨⟨true,764970155⟩,⟨true,763476477⟩⟩, ⟨⟨false,75043115⟩,⟨false,75249165⟩⟩,
        ⟨⟨true,7286964⟩,⟨true,7258891⟩⟩, ⟨⟨false,737507⟩,⟨false,741363⟩⟩,
        ⟨⟨true,75961⟩,⟨true,75340⟩⟩, ⟨⟨false,7811⟩,⟨false,8003⟩⟩, ⟨⟨true,905⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074247086477⟩,⟨false,2074494720364⟩⟩,
        ⟨⟨true,95360324770⟩,⟨true,95294152683⟩⟩, ⟨⟨false,9153270882⟩,⟨false,9163878208⟩⟩,
        ⟨⟨true,768621797⟩,⟨true,767116710⟩⟩, ⟨⟨false,75413026⟩,⟨false,75620670⟩⟩,
        ⟨⟨true,7324997⟩,⟨true,7296709⟩⟩, ⟨⟨false,741453⟩,⟨false,745336⟩⟩,
        ⟨⟨true,76378⟩,⟨true,75752⟩⟩, ⟨⟨false,7854⟩,⟨false,8049⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322300917529⟩,⟨false,2322607862438⟩⟩, [
        ⟨⟨false,2316805137508⟩,⟨false,2317113402083⟩⟩,
        ⟨⟨true,74027491110⟩,⟨true,73951665931⟩⟩, ⟨⟨false,10961630770⟩,⟨false,10973247403⟩⟩,
        ⟨⟨true,596364756⟩,⟨true,594739382⟩⟩, ⟨⟨false,90942464⟩,⟨false,91171846⟩⟩,
        ⟨⟨true,5745425⟩,⟨true,5713640⟩⟩, ⟨⟨false,890519⟩,⟨false,894949⟩⟩,
        ⟨⟨true,60485⟩,⟨true,59754⟩⟩, ⟨⟨false,9384⟩,⟨false,9629⟩⟩, ⟨⟨true,763⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322300917529⟩,⟨false,2322607862438⟩⟩,
        ⟨⟨true,74326202720⟩,⟨true,74249941262⟩⟩, ⟨⟨false,11007234109⟩,⟨false,11018924804⟩⟩,
        ⟨⟨true,599243081⟩,⟨true,597605648⟩⟩, ⟨⟨false,91389132⟩,⟨false,91620293⟩⟩,
        ⟨⟨true,5775687⟩,⟨true,5743656⟩⟩, ⟨⟨false,895265⟩,⟨false,899724⟩⟩,
        ⟨⟨true,60818⟩,⟨true,60085⟩⟩, ⟨⟨false,9439⟩,⟨false,9683⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1047972020224⟩,⟨false,1056561954816⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1047972020224⟩,⟨false,1056561954816⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z32B0
