import Discharge.CalEarly.P1Z71D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z71B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z71D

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

private def midA : Iv := ⟨⟨false,7432276673231⟩,⟨false,7433907569185⟩⟩
private def halfA : Iv := ⟨⟨false,3668048046125⟩,⟨false,3668067949388⟩⟩
private def midB : Iv := ⟨⟨false,14901850315366⟩,⟨false,14903540202991⟩⟩
private def halfB : Iv := ⟨⟨false,3801525596003⟩,⟨false,3801564684423⟩⟩
private def midDiff : Iv := ⟨⟨true,7469632633808⟩,⟨true,7469573642132⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710494556548⟩,⟨true,3710461020164⟩⟩,
    ⟨⟨false,128647598624⟩,⟨false,128647644865⟩⟩, ⟨⟨false,445934300⟩,⟨false,446026374⟩⟩,
    ⟨⟨true,20135011⟩,⟨true,20133988⟩⟩, ⟨⟨true,493641⟩,⟨true,493550⟩⟩,
    ⟨⟨false,23579⟩,⟨false,23586⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710461885532⟩,⟨false,3710493705010⟩⟩,
    ⟨⟨false,129447893714⟩,⟨false,129448246113⟩⟩, ⟨⟨false,828600936⟩,⟨false,828680662⟩⟩,
    ⟨⟨true,15614635⟩,⟨true,15613792⟩⟩, ⟨⟨true,779996⟩,⟨true,779940⟩⟩,
    ⟨⟨false,14817⟩,⟨false,14822⟩⟩, ⟨⟨false,823⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,952893692506⟩,⟨false,953051376187⟩⟩, [
        ⟨⟨false,948992190398⟩,⟨false,949153652450⟩⟩,
        ⟨⟨true,84504100740⟩,⟨true,84452349026⟩⟩, ⟨⟨false,7776072550⟩,⟨false,7786322579⟩⟩,
        ⟨⟨true,739591078⟩,⟨true,737942695⟩⟩, ⟨⟨false,71873186⟩,⟨false,72113621⟩⟩,
        ⟨⟨true,7188427⟩,⟨true,7155134⟩⟩, ⟨⟨false,725391⟩,⟨false,729884⟩⟩,
        ⟨⟨true,75264⟩,⟨true,74640⟩⟩, ⟨⟨false,7766⟩,⟨false,7874⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,952893692506⟩,⟨false,953051376187⟩⟩,
        ⟨⟨true,84874540121⟩,⟨true,84822472483⟩⟩, ⟨⟨false,7812125680⟩,⟨false,7822445070⟩⟩,
        ⟨⟨true,743192042⟩,⟨true,741532281⟩⟩, ⟨⟨false,72237149⟩,⟨false,72479258⟩⟩,
        ⟨⟨true,7226126⟩,⟨true,7192594⟩⟩, ⟨⟨false,729294⟩,⟨false,733818⟩⟩,
        ⟨⟨true,75679⟩,⟨true,75056⟩⟩, ⟨⟨false,7808⟩,⟨false,7918⟩⟩, ⟨⟨true,857⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1633446355506⟩,⟨false,1633651136940⟩⟩, [
        ⟨⟨false,1629112920975⟩,⟨false,1629321083217⟩⟩,
        ⟨⟨true,105931463388⟩,⟨true,105846967997⟩⟩, ⟨⟨false,8638093648⟩,⟨false,8651907338⟩⟩,
        ⟨⟨true,778429404⟩,⟨true,776506066⟩⟩, ⟨⟨false,73700516⟩,⟨false,73961002⟩⟩,
        ⟨⟨true,7279665⟩,⟨true,7244926⟩⟩, ⟨⟨false,729900⟩,⟨false,734529⟩⟩,
        ⟨⟨true,75527⟩,⟨true,74854⟩⟩, ⟨⟨false,7759⟩,⟨false,7915⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1633446355506⟩,⟨false,1633651136940⟩⟩,
        ⟨⟨true,106321301520⟩,⟨true,106236416167⟩⟩, ⟨⟨false,8675062636⟩,⟨false,8688952468⟩⟩,
        ⟨⟨true,782075922⟩,⟨true,780140676⟩⟩, ⟨⟨false,74066748⟩,⟨false,74328948⟩⟩,
        ⟨⟨true,7317483⟩,⟨true,7282504⟩⟩, ⟨⟨false,733810⟩,⟨false,738469⟩⟩,
        ⟨⟨true,75942⟩,⟨true,75270⟩⟩, ⟨⟨false,7801⟩,⟨false,7959⟩⟩, ⟨⟨true,889⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2068717129275⟩,⟨false,2068963142500⟩⟩, [
        ⟨⟨false,2064169767790⟩,⟨false,2064419257792⟩⟩,
        ⟨⟨true,94421470277⟩,⟨true,94314930561⟩⟩, ⟨⟨false,9064974561⟩,⟨false,9080126575⟩⟩,
        ⟨⟨true,760307060⟩,⟨true,758280231⟩⟩, ⟨⟨false,74528075⟩,⟨false,74796153⟩⟩,
        ⟨⟨true,7240136⟩,⟨true,7204828⟩⟩, ⟨⟨false,731830⟩,⟨false,736535⟩⟩,
        ⟨⟨true,75449⟩,⟨true,74727⟩⟩, ⟨⟨false,7746⟩,⟨false,7950⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2068717129275⟩,⟨false,2068963142500⟩⟩,
        ⟨⟨true,94802198838⟩,⟨true,94695304266⟩⟩, ⟨⟨false,9102358509⟩,⟨false,9117588591⟩⟩,
        ⟨⟨true,763933741⟩,⟨true,761894840⟩⟩, ⟨⟨false,74895287⟩,⟨false,75165088⟩⟩,
        ⟨⟨true,7277905⟩,⟨true,7242356⟩⟩, ⟨⟨false,735743⟩,⟨false,740478⟩⟩,
        ⟨⟨true,75864⟩,⟨true,75143⟩⟩, ⟨⟨false,7788⟩,⟨false,7994⟩⟩, ⟨⟨true,905⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318025314836⟩,⟨false,2318330562849⟩⟩, [
        ⟨⟨false,2312546942742⟩,⟨false,2312856327927⟩⟩,
        ⟨⟨true,73359752868⟩,⟨true,73238076292⟩⟩, ⟨⟨false,10921358128⟩,⟨false,10938444470⟩⟩,
        ⟨⟨true,590709563⟩,⟨true,588438652⟩⟩, ⟨⟨false,90524538⟩,⟨false,90829712⟩⟩,
        ⟨⟨true,5688881⟩,⟨true,5648223⟩⟩, ⟨⟨false,885832⟩,⟨false,891305⟩⟩,
        ⟨⟨true,59870⟩,⟨true,59018⟩⟩, ⟨⟨false,9332⟩,⟨false,9589⟩⟩, ⟨⟨true,758⟩,⟨true,556⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2318025314836⟩,⟨false,2318330562849⟩⟩,
        ⟨⟨true,73655410938⟩,⟨true,73533411847⟩⟩, ⟨⟨false,10966771249⟩,⟨false,10983930985⟩⟩,
        ⟨⟨true,593557728⟩,⟨true,591273929⟩⟩, ⟨⟨false,90969038⟩,⟨false,91276147⟩⟩,
        ⟨⟨true,5718821⟩,⟨true,5677896⟩⟩, ⟨⟨false,890551⟩,⟨false,896056⟩⟩,
        ⟨⟨true,60201⟩,⟨true,59348⟩⟩, ⟨⟨false,9382⟩,⟨false,9643⟩⟩, ⟨⟨true,760⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1996963676595⟩,⟨false,1997627039085⟩⟩, [
        ⟨⟨false,1988308450915⟩,⟨false,1988967439213⟩⟩,
        ⟨⟨true,182548262488⟩,⟨true,182371462885⟩⟩,
        ⟨⟨false,17257132467⟩,⟨false,17288762197⟩⟩, ⟨⟨true,1682569872⟩,⟨true,1677702643⟩⟩,
        ⟨⟨false,166877474⟩,⟨false,167572704⟩⟩, ⟨⟨true,17014002⟩,⟨true,16918740⟩⟩,
        ⟨⟨false,1742585⟩,⟨false,1755334⟩⟩, ⟨⟨true,183530⟩,⟨true,181827⟩⟩,
        ⟨⟨false,19163⟩,⟨false,19417⟩⟩, ⟨⟨true,2089⟩,⟨true,2021⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1996963676595⟩,⟨false,1997627039085⟩⟩,
        ⟨⟨true,183391101774⟩,⟨true,183213008815⟩⟩,
        ⟨⟨false,17340849076⟩,⟨false,17372708682⟩⟩, ⟨⟨true,1691093481⟩,⟨true,1686191157⟩⟩,
        ⟨⟨false,167751870⟩,⟨false,168452102⟩⟩, ⟨⟨true,17105944⟩,⟨true,17009993⟩⟩,
        ⟨⟨false,1752214⟩,⟨false,1765053⟩⟩, ⟨⟨true,184566⟩,⟨true,182848⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19526⟩⟩, ⟨⟨true,2102⟩,⟨true,2033⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2885605305182⟩,⟨false,2886519199685⟩⟩, [
        ⟨⟨false,2876307962672⟩,⟨false,2877216345597⟩⟩,
        ⟨⟨true,213013972243⟩,⟨true,212772137303⟩⟩,
        ⟨⟨false,18538612837⟩,⟨false,18576580047⟩⟩, ⟨⟨true,1742181298⟩,⟨true,1736824810⟩⟩,
        ⟨⟨false,169746370⟩,⟨false,170477407⟩⟩, ⟨⟨true,17160362⟩,⟨true,17062529⟩⟩,
        ⟨⟨false,1749942⟩,⟨false,1762903⟩⟩, ⟨⟨true,183950⟩,⟨true,182192⟩⟩,
        ⟨⟨false,19164⟩,⟨false,19466⟩⟩, ⟨⟨true,2121⟩,⟨true,2005⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2885605305182⟩,⟨false,2886519199685⟩⟩,
        ⟨⟨true,213886585400⟩,⟨true,213643312414⟩⟩,
        ⟨⟨false,18623767519⟩,⟨false,18661977115⟩⟩, ⟨⟨true,1750777974⟩,⟨true,1745385427⟩⟩,
        ⟨⟨false,170624464⟩,⟨false,171360570⟩⟩, ⟨⟨true,17252504⟩,⟨true,17153973⟩⟩,
        ⟨⟨false,1759581⟩,⟨false,1772633⟩⟩, ⟨⟨true,184986⟩,⟨true,183215⟩⟩,
        ⟨⟨false,19274⟩,⟨false,19575⟩⟩, ⟨⟨true,2134⟩,⟨true,2017⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3236872335235⟩,⟨false,3237905299188⟩⟩, [
        ⟨⟨false,3227425316483⟩,⟨false,3228452936733⟩⟩,
        ⟨⟨true,204601784017⟩,⟨true,204337547713⟩⟩,
        ⟨⟨false,18837157324⟩,⟨false,18876125913⟩⟩, ⟨⟨true,1729825168⟩,⟨true,1724403020⟩⟩,
        ⟨⟨false,170301621⟩,⟨false,171037473⟩⟩, ⟨⟨true,17134127⟩,⟨true,17035914⟩⟩,
        ⟨⟨false,1751208⟩,⟨false,1764232⟩⟩, ⟨⟨true,183904⟩,⟨true,182098⟩⟩,
        ⟨⟨false,19149⟩,⟨false,19499⟩⟩, ⟨⟨true,2137⟩,⟨true,1973⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3236872335235⟩,⟨false,3237905299188⟩⟩,
        ⟨⟨true,205468189041⟩,⟨true,205202535395⟩⟩,
        ⟨⟨false,18922591341⟩,⟨false,18961801631⟩⟩, ⟨⟨true,1738408667⟩,⟨true,1732950373⟩⟩,
        ⟨⟨false,171180358⟩,⟨false,171921288⟩⟩, ⟨⟨true,17226236⟩,⟨true,17127325⟩⟩,
        ⟨⟨false,1760849⟩,⟨false,1773963⟩⟩, ⟨⟨true,184940⟩,⟨true,183121⟩⟩,
        ⟨⟨false,19259⟩,⟨false,19608⟩⟩, ⟨⟨true,2150⟩,⟨true,1985⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3360208045022⟩,⟨false,3361307738117⟩⟩, [
        ⟨⟨false,3350319647586⟩,⟨false,3351414384210⟩⟩,
        ⟨⟨true,194406402331⟩,⟨true,194134766074⟩⟩,
        ⟨⟨false,19717130320⟩,⟨false,19757219154⟩⟩, ⟨⟨true,1650909752⟩,⟨true,1645362757⟩⟩,
        ⟨⟨false,177630746⟩,⟨false,178381848⟩⟩, ⟨⟨true,16432120⟩,⟨true,16331745⟩⟩,
        ⟨⟨false,1820251⟩,⟨false,1833604⟩⟩, ⟨⟨true,176974⟩,⟨true,175093⟩⟩,
        ⟨⟨false,19839⟩,⟨false,20239⟩⟩, ⟨⟨true,2086⟩,⟨true,1873⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3360208045022⟩,⟨false,3361307738117⟩⟩,
        ⟨⟨true,195233227252⟩,⟨true,194960179975⟩⟩,
        ⟨⟨false,19806241626⟩,⟨false,19846571661⟩⟩, ⟨⟨true,1659140816⟩,⟨true,1653557709⟩⟩,
        ⟨⟨false,178544158⟩,⟨false,179300369⟩⟩, ⟨⟨true,16520743⟩,⟨true,16419656⟩⟩,
        ⟨⟨false,1830251⟩,⟨false,1843692⟩⟩, ⟨⟨true,177971⟩,⟨true,176082⟩⟩,
        ⟨⟨false,19952⟩,⟨false,20351⟩⟩, ⟨⟨true,2098⟩,⟨true,1885⟩⟩,
        ⟨⟨false,153⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,755914244096⟩,⟨false,764504178688⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,755914244096⟩,⟨false,764504178688⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z71B0
