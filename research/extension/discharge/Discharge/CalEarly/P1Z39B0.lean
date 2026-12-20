import Discharge.CalEarly.P1Z39D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z39B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z39D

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

private def midA : Iv := ⟨⟨false,7295312322812⟩,⟨false,7298572669015⟩⟩
private def halfA : Iv := ⟨⟨false,3666391754752⟩,⟨false,3666430832550⟩⟩
private def midB : Iv := ⟨⟨false,14759960767575⟩,⟨false,14763337690616⟩⟩
private def halfB : Iv := ⟨⟨false,3798256690007⟩,⟨false,3798334189056⟩⟩
private def midDiff : Iv := ⟨⟨true,7464765021604⟩,⟨true,7464648444761⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707866597092⟩,⟨true,3707803427224⟩⟩,
    ⟨⟨false,128643847457⟩,⟨false,128643933928⟩⟩, ⟨⟨false,438235736⟩,⟨false,438419361⟩⟩,
    ⟨⟨true,20220093⟩,⟨true,20218070⟩⟩, ⟨⟨true,486597⟩,⟨true,486421⟩⟩,
    ⟨⟨false,23767⟩,⟨false,23775⟩⟩, ⟨⟨false,532⟩,⟨false,535⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707803578816⟩,⟨false,3707866500813⟩⟩,
    ⟨⟨false,129418627773⟩,⟨false,129419317003⟩⟩, ⟨⟨false,821923966⟩,⟨false,822083126⟩⟩,
    ⟨⟨true,15683091⟩,⟨true,15681440⟩⟩, ⟨⟨true,775724⟩,⟨true,775616⟩⟩,
    ⟨⟨false,14931⟩,⟨false,14938⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,940732633547⟩,⟨false,941034363138⟩⟩, [
        ⟨⟨false,936884311551⟩,⟨false,937191420370⟩⟩,
        ⟨⟨true,83400233946⟩,⟨true,83310760959⟩⟩, ⟨⟨false,7665585885⟩,⟨false,7681421349⟩⟩,
        ⟨⟨true,729364799⟩,⟨true,727000396⟩⟩, ⟨⟨false,70767748⟩,⟨false,71094932⟩⟩,
        ⟨⟨true,7085097⟩,⟨true,7041554⟩⟩, ⟨⟨false,713554⟩,⟨false,719244⟩⟩,
        ⟨⟨true,74155⟩,⟨true,73394⟩⟩, ⟨⟨false,7630⟩,⟨false,7757⟩⟩, ⟨⟨true,836⟩,⟨true,783⟩⟩,
        ⟨⟨false,63⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,940732633547⟩,⟨false,941034363138⟩⟩,
        ⟨⟨true,83765342329⟩,⟨true,83675603657⟩⟩, ⟨⟨false,7701104198⟩,⟨false,7717013730⟩⟩,
        ⟨⟨true,732912068⟩,⟨true,730534923⟩⟩, ⟨⟨false,71125956⟩,⟨false,71455045⟩⟩,
        ⟨⟨true,7122217⟩,⟨true,7078412⟩⟩, ⟨⟨false,717393⟩,⟨false,723120⟩⟩,
        ⟨⟨true,74566⟩,⟨true,73798⟩⟩, ⟨⟨false,7674⟩,⟨false,7800⟩⟩, ⟨⟨true,840⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1618222263051⟩,⟨false,1618605824621⟩⟩, [
        ⟨⟨false,1613944853096⟩,⟨false,1614334095382⟩⟩,
        ⟨⟨true,104700242859⟩,⟨true,104558642272⟩⟩, ⟨⟨false,8520632760⟩,⟨false,8541212658⟩⟩,
        ⟨⟨true,767924175⟩,⟨true,765214906⟩⟩, ⟨⟨false,72577043⟩,⟨false,72928374⟩⟩,
        ⟨⟨true,7175621⟩,⟨true,7130391⟩⟩, ⟨⟨false,718009⟩,⟨false,723852⟩⟩,
        ⟨⟨true,74416⟩,⟨true,73606⟩⟩, ⟨⟨false,7623⟩,⟨false,7798⟩⟩, ⟨⟨true,868⟩,⟨true,767⟩⟩,
        ⟨⟨false,47⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1618222263051⟩,⟨false,1618605824621⟩⟩,
        ⟨⟨true,105084587389⟩,⟨true,104942658116⟩⟩, ⟨⟨false,8557058935⟩,⟨false,8577719676⟩⟩,
        ⟨⟨true,771516589⟩,⟨true,768794029⟩⟩, ⟨⟨false,72937495⟩,⟨false,73290776⟩⟩,
        ⟨⟨true,7212860⟩,⟨true,7167366⟩⟩, ⟨⟨false,721854⟩,⟨false,727734⟩⟩,
        ⟨⟨true,74827⟩,⟨true,74010⟩⟩, ⟨⟨false,7667⟩,⟨false,7841⟩⟩, ⟨⟨true,872⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2055182065865⟩,⟨false,2055626189491⟩⟩, [
        ⟨⟨false,2050689033515⟩,⟨false,2051139229299⟩⟩,
        ⟨⟨true,93125298858⟩,⟨true,92949109962⟩⟩, ⟨⟨false,8950272182⟩,⟨false,8972860752⟩⟩,
        ⟨⟨true,749675443⟩,⟨true,746825314⟩⟩, ⟨⟨false,73410667⟩,⟨false,73771713⟩⟩,
        ⟨⟨true,7135796⟩,⟨true,7089869⟩⟩, ⟨⟨false,719954⟩,⟨false,725880⟩⟩,
        ⟨⟨true,74337⟩,⟨true,73478⟩⟩, ⟨⟨false,7610⟩,⟨false,7833⟩⟩, ⟨⟨true,884⟩,⟨true,735⟩⟩,
        ⟨⟨false,31⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2055182065865⟩,⟨false,2055626189491⟩⟩,
        ⟨⟨true,93500458524⟩,⟨true,93323981502⟩⟩, ⟨⟨false,8987116856⟩,⟨false,9009788250⟩⟩,
        ⟨⟨true,753247847⟩,⟨true,750384250⟩⟩, ⟨⟨false,73772107⟩,⟨false,74135115⟩⟩,
        ⟨⟨true,7172984⟩,⟨true,7126794⟩⟩, ⟨⟨false,723802⟩,⟨false,729765⟩⟩,
        ⟨⟨true,74748⟩,⟨true,73882⟩⟩, ⟨⟨false,7654⟩,⟨false,7876⟩⟩, ⟨⟨true,888⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2307575965652⟩,⟨false,2308116525448⟩⟩, [
        ⟨⟨false,2302138998216⟩,⟨false,2302686721438⟩⟩,
        ⟨⟨true,71793337015⟩,⟨true,71591714898⟩⟩, ⟨⟨false,10831277990⟩,⟨false,10857275681⟩⟩,
        ⟨⟨true,577763978⟩,⟨true,574484605⟩⟩, ⟨⟨false,89630591⟩,⟨false,90050780⟩⟩,
        ⟨⟨true,5562452⟩,⟨true,5508613⟩⟩, ⟨⟨false,876182⟩,⟨false,883168⟩⟩,
        ⟨⟨true,58527⟩,⟨true,57507⟩⟩, ⟨⟨false,9219⟩,⟨false,9499⟩⟩, ⟨⟨true,738⟩,⟨true,541⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2307575965652⟩,⟨false,2308116525448⟩⟩,
        ⟨⟨true,72082213949⟩,⟨true,71880348204⟩⟩, ⟨⟨false,10876268747⟩,⟨false,10902345833⟩⟩,
        ⟨⟨true,580546335⟩,⟨true,577252310⟩⟩, ⟨⟨false,90070474⟩,⟨false,90492906⟩⟩,
        ⟨⟨true,5591695⟩,⟨true,5537551⟩⟩, ⟨⟨false,880850⟩,⟨false,887876⟩⟩,
        ⟨⟨true,58854⟩,⟨true,57824⟩⟩, ⟨⟨false,9272⟩,⟨false,9552⟩⟩, ⟨⟨true,741⟩,⟨true,545⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1967384558096⟩,⟨false,1968382924674⟩⟩, [
        ⟨⟨false,1958863521846⟩,⟨false,1959861184699⟩⟩,
        ⟨⟨true,179810334882⟩,⟨true,179547919172⟩⟩,
        ⟨⟨false,16979344662⟩,⟨false,17023838135⟩⟩, ⟨⟨true,1656318329⟩,⟨true,1649768640⟩⟩,
        ⟨⟨false,164016356⟩,⟨false,164919499⟩⟩, ⟨⟨true,16741439⟩,⟨true,16621167⟩⟩,
        ⟨⟨false,1711242⟩,⟨false,1726957⟩⟩, ⟨⟨true,180539⟩,⟨true,178490⟩⟩,
        ⟨⟨false,18804⟩,⟨false,19099⟩⟩, ⟨⟨true,2057⟩,⟨true,1983⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1967384558096⟩,⟨false,1968382924674⟩⟩,
        ⟨⟨true,180639535240⟩,⟨true,180375939137⟩⟩,
        ⟨⟨false,17061673212⟩,⟨false,17106407927⟩⟩, ⟨⟨true,1664700658⟩,⟨true,1658112559⟩⟩,
        ⟨⟨false,164875507⟩,⟨false,165784196⟩⟩, ⟨⟨true,16831831⟩,⟨true,16710799⟩⟩,
        ⟨⟨false,1720696⟩,⟨false,1736508⟩⟩, ⟨⟨true,181561⟩,⟨true,179496⟩⟩,
        ⟨⟨false,18911⟩,⟨false,19208⟩⟩, ⟨⟨true,2068⟩,⟨true,1993⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2851143759867⟩,⟨false,2852444517950⟩⟩, [
        ⟨⟨false,2841984939683⟩,⟨false,2843284679782⟩⟩,
        ⟨⟨true,210085459051⟩,⟨true,209731268444⟩⟩,
        ⟨⟨false,18250460369⟩,⟨false,18303055015⟩⟩, ⟨⟨true,1715520912⟩,⟨true,1708372797⟩⟩,
        ⟨⟨false,166858555⟩,⟨false,167804112⟩⟩, ⟨⟨true,16886789⟩,⟨true,16763549⟩⟩,
        ⟨⟨false,1718523⟩,⟨false,1734476⟩⟩, ⟨⟨true,180956⟩,⟨true,178852⟩⟩,
        ⟨⟨false,18805⟩,⟨false,19148⟩⟩, ⟨⟨true,2089⟩,⟨true,1967⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2851143759867⟩,⟨false,2852444517950⟩⟩,
        ⟨⟨true,210944192766⟩,⟨true,210588694289⟩⟩,
        ⟨⟨false,18334215287⟩,⟨false,18387063687⟩⟩, ⟨⟨true,1723975722⟩,⟨true,1716788198⟩⟩,
        ⟨⟨false,167721369⟩,⟨false,168672550⟩⟩, ⟨⟨true,16977379⟩,⟨true,16853373⟩⟩,
        ⟨⟨false,1727987⟩,⟨false,1744038⟩⟩, ⟨⟨true,181978⟩,⟨true,179859⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19257⟩⟩, ⟨⟨true,2100⟩,⟨true,1977⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3203838701282⟩,⟨false,3205273962962⟩⟩, [
        ⟨⟨false,3194529196087⟩,⟨false,3195963834862⟩⟩,
        ⟨⟨true,201633188947⟩,⟨true,201245968394⟩⟩,
        ⟨⟨false,18550539300⟩,⟨false,18604645494⟩⟩, ⟨⟨true,1703101965⟩,⟨true,1695860821⟩⟩,
        ⟨⟨false,167416483⟩,⟨false,168368370⟩⟩, ⟨⟨true,16860436⟩,⟨true,16736735⟩⟩,
        ⟨⟨false,1719794⟩,⟨false,1735816⟩⟩, ⟨⟨true,180910⟩,⟨true,178758⟩⟩,
        ⟨⟨false,18790⟩,⟨false,19181⟩⟩, ⟨⟨true,2105⟩,⟨true,1935⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3203838701282⟩,⟨false,3205273962962⟩⟩,
        ⟨⟨true,202485674305⟩,⟨true,202097170514⟩⟩,
        ⟨⟨false,18634575265⟩,⟨false,18688934535⟩⟩, ⟨⟨true,1711543523⟩,⟨true,1704262876⟩⟩,
        ⟨⟨false,168279945⟩,⟨false,169237463⟩⟩, ⟨⟨true,16950993⟩,⟨true,16826525⟩⟩,
        ⟨⟨false,1729259⟩,⟨false,1745379⟩⟩, ⟨⟨true,181932⟩,⟨true,179765⟩⟩,
        ⟨⟨false,18897⟩,⟨false,19290⟩⟩, ⟨⟨true,2116⟩,⟨true,1945⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3328882974617⟩,⟨false,3330405627466⟩⟩, [
        ⟨⟨false,3319125688239⟩,⟨false,3320648325134⟩⟩,
        ⟨⟨true,191296768117⟩,⟨true,190896677076⟩⟩,
        ⟨⟨false,19442688569⟩,⟨false,19498680041⟩⟩, ⟨⟨true,1623095405⟩,⟨true,1615636497⟩⟩,
        ⟨⟨false,174846592⟩,⟨false,175824542⟩⟩, ⟨⟨true,16148827⟩,⟨true,16021715⟩⟩,
        ⟨⟨false,1789771⟩,⟨false,1806262⟩⟩, ⟨⟨true,173885⟩,⟨true,171644⟩⟩,
        ⟨⟨false,19490⟩,⟨false,19931⟩⟩, ⟨⟨true,2053⟩,⟨true,1835⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3328882974617⟩,⟨false,3330405627466⟩⟩,
        ⟨⟨true,192109101364⟩,⟨true,191707737297⟩⟩,
        ⟨⟨false,19530454811⟩,⟨false,19586699524⟩⟩, ⟨⟨true,1631179492⟩,⟨true,1623680943⟩⟩,
        ⟨⟨false,175745213⟩,⟨false,176728871⟩⟩, ⟨⟨true,16235848⟩,⟨true,16107954⟩⟩,
        ⟨⟨false,1799602⟩,⟨false,1816193⟩⟩, ⟨⟨true,174870⟩,⟨true,172613⟩⟩,
        ⟨⟨false,19600⟩,⟨false,20045⟩⟩, ⟨⟨true,2064⟩,⟨true,1844⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,34359738368⟩,⟨false,51539607552⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,34359738368⟩,⟨false,51539607552⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z39B0
