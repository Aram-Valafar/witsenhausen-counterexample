import Discharge.CalEarly.P1Z73D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z73B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z73D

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

private def midA : Iv := ⟨⟨false,7438800308419⟩,⟨false,7440431239005⟩⟩
private def halfA : Iv := ⟨⟨false,3668127684792⟩,⟨false,3668147605513⟩⟩
private def midB : Iv := ⟨⟨false,14908609963158⟩,⟨false,14910299919143⟩⟩
private def halfB : Iv := ⟨⟨false,3801681969942⟩,⟨false,3801721074628⟩⟩
private def midDiff : Iv := ⟨⟨true,7469868680139⟩,⟨true,7469809654736⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710621935970⟩,⟨true,3710588305773⟩⟩,
    ⟨⟨false,128647783693⟩,⟨false,128647830081⟩⟩, ⟨⟨false,446300353⟩,⟨false,446392439⟩⟩,
    ⟨⟨true,20130944⟩,⟨true,20129921⟩⟩, ⟨⟨true,493979⟩,⟨true,493888⟩⟩,
    ⟨⟨false,23569⟩,⟨false,23576⟩⟩, ⟨⟨false,538⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710589209585⟩,⟨false,3710621045981⟩⟩,
    ⟨⟨false,129449303789⟩,⟨false,129449656563⟩⟩, ⟨⟨false,828918596⟩,⟨false,828998329⟩⟩,
    ⟨⟨true,15611400⟩,⟨true,15610557⟩⟩, ⟨⟨true,780201⟩,⟨true,780145⟩⟩,
    ⟨⟨false,14813⟩,⟨false,14818⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953477286735⟩,⟨false,953635024098⟩⟩, [
        ⟨⟨false,949573233848⟩,⟨false,949734751620⟩⟩,
        ⟨⟨true,84557743042⟩,⟨true,84505856232⟩⟩, ⟨⟨false,7781147637⟩,⟨false,7791421871⟩⟩,
        ⟨⟨true,740088327⟩,⟨true,738436448⟩⟩, ⟨⟨false,71922267⟩,⟨false,72163171⟩⟩,
        ⟨⟨true,7193452⟩,⟨true,7160100⟩⟩, ⟨⟨false,725902⟩,⟨false,730400⟩⟩,
        ⟨⟨true,75320⟩,⟨true,74694⟩⟩, ⟨⟨false,7770⟩,⟨false,7879⟩⟩, ⟨⟨true,853⟩,⟨true,798⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,953477286735⟩,⟨false,953635024098⟩⟩,
        ⟨⟨true,84928430839⟩,⟨true,84876228021⟩⟩, ⟨⟨false,7817225453⟩,⟨false,7827569116⟩⟩,
        ⟨⟨true,743691804⟩,⟨true,742028530⟩⟩, ⟨⟨false,72286483⟩,⟨false,72529062⟩⟩,
        ⟨⟨true,7231176⟩,⟨true,7197590⟩⟩, ⟨⟨false,729807⟩,⟨false,734339⟩⟩,
        ⟨⟨true,75731⟩,⟨true,75108⟩⟩, ⟨⟨false,7813⟩,⟨false,7924⟩⟩, ⟨⟨true,858⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1634176378477⟩,⟨false,1634381299228⟩⟩, [
        ⟨⟨false,1629840253362⟩,⟨false,1630048558412⟩⟩,
        ⟨⟨true,105991272657⟩,⟨true,105906563948⟩⟩, ⟨⟨false,8643444025⟩,⟨false,8657287301⟩⟩,
        ⟨⟨true,778940172⟩,⟨true,777012984⟩⟩, ⟨⟨false,73750252⟩,⟨false,74011225⟩⟩,
        ⟨⟨true,7284724⟩,⟨true,7249925⟩⟩, ⟨⟨false,730412⟩,⟨false,735046⟩⟩,
        ⟨⟨true,75583⟩,⟨true,74908⟩⟩, ⟨⟨false,7763⟩,⟨false,7920⟩⟩, ⟨⟨true,885⟩,⟨true,782⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1634176378477⟩,⟨false,1634381299228⟩⟩,
        ⟨⟨true,106381365883⟩,⟨true,106296267124⟩⟩, ⟨⟨false,8680438029⟩,⟨false,8694357519⟩⟩,
        ⟨⟨true,782589219⟩,⟨true,780650104⟩⟩, ⟨⟨false,74116734⟩,⟨false,74379428⟩⟩,
        ⟨⟨true,7322572⟩,⟨true,7287531⟩⟩, ⟨⟨false,734323⟩,⟨false,738993⟩⟩,
        ⟨⟨true,75994⟩,⟨true,75322⟩⟩, ⟨⟨false,7806⟩,⟨false,7965⟩⟩, ⟨⟨true,890⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2069365905492⟩,⟨false,2069612109075⟩⟩, [
        ⟨⟨false,2064815918850⟩,⟨false,2065065603811⟩⟩,
        ⟨⟨true,94484403297⟩,⟨true,94377611692⟩⟩, ⟨⟨false,9070192308⟩,⟨false,9085375371⟩⟩,
        ⟨⟨true,760823905⟩,⟨true,758793156⟩⟩, ⟨⟨false,74577520⟩,⟨false,74846088⟩⟩,
        ⟨⟨true,7245211⟩,⟨true,7209840⟩⟩, ⟨⟨false,732342⟩,⟨false,737052⟩⟩,
        ⟨⟨true,75505⟩,⟨true,74781⟩⟩, ⟨⟨false,7750⟩,⟨false,7955⟩⟩, ⟨⟨true,901⟩,⟨true,750⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2069365905492⟩,⟨false,2069612109075⟩⟩,
        ⟨⟨true,94865389974⟩,⟨true,94758243426⟩⟩, ⟨⟨false,9107601131⟩,⟨false,9122862330⟩⟩,
        ⟨⟨true,764453121⟩,⟨true,762410286⟩⟩, ⟨⟨false,74944979⟩,⟨false,75215283⟩⟩,
        ⟨⟨true,7283009⟩,⟨true,7247398⟩⟩, ⟨⟨false,736256⟩,⟨false,741001⟩⟩,
        ⟨⟨true,75916⟩,⟨true,75195⟩⟩, ⟨⟨false,7793⟩,⟨false,8000⟩⟩, ⟨⟨true,906⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318526229240⟩,⟨false,2318831676575⟩⟩, [
        ⟨⟨false,2313045821639⟩,⟨false,2313355412326⟩⟩,
        ⟨⟨true,73435635325⟩,⟨true,73313693464⟩⟩, ⟨⟨false,10925396249⟩,⟨false,10942516499⟩⟩,
        ⟨⟨true,591337251⟩,⟨true,589062116⟩⟩, ⟨⟨false,90563276⟩,⟨false,90868972⟩⟩,
        ⟨⟨true,5695011⟩,⟨true,5654294⟩⟩, ⟨⟨false,886237⟩,⟨false,891713⟩⟩,
        ⟨⟨true,59939⟩,⟨true,59081⟩⟩, ⟨⟨false,9335⟩,⟨false,9592⟩⟩, ⟨⟨true,759⟩,⟨true,558⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2318526229240⟩,⟨false,2318831676575⟩⟩,
        ⟨⟨true,73731606969⟩,⟨true,73609342541⟩⟩, ⟨⟨false,10970828885⟩,⟨false,10988022595⟩⟩,
        ⟨⟨true,594188481⟩,⟨true,591900444⟩⟩, ⟨⟨false,91007970⟩,⟨false,91315615⟩⟩,
        ⟨⟨true,5724988⟩,⟨true,5683996⟩⟩, ⟨⟨false,890957⟩,⟨false,896473⟩⟩,
        ⟨⟨true,60263⟩,⟨true,59412⟩⟩, ⟨⟨false,9387⟩,⟨false,9646⟩⟩, ⟨⟨true,761⟩,⟨true,564⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1998385657797⟩,⟨false,1999050001533⟩⟩, [
        ⟨⟨false,1989723725739⟩,⟨false,1990383689959⟩⟩,
        ⟨⟨true,182684278714⟩,⟨true,182507237918⟩⟩,
        ⟨⟨false,17270495706⟩,⟨false,17302165901⟩⟩, ⟨⟨true,1683920106⟩,⟨true,1679046901⟩⟩,
        ⟨⟨false,167015196⟩,⟨false,167711268⟩⟩, ⟨⟨true,17028444⟩,⟨true,16933065⟩⟩,
        ⟨⟨false,1744097⟩,⟨false,1756862⟩⟩, ⟨⟨true,183693⟩,⟨true,181984⟩⟩,
        ⟨⟨false,19181⟩,⟨false,19434⟩⟩, ⟨⟨true,2092⟩,⟨true,2023⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1998385657797⟩,⟨false,1999050001533⟩⟩,
        ⟨⟨true,183527794163⟩,⟨true,183349458533⟩⟩,
        ⟨⟨false,17354281449⟩,⟨false,17386181779⟩⟩, ⟨⟨true,1692450949⟩,⟨true,1687542604⟩⟩,
        ⟨⟨false,167890357⟩,⟨false,168591421⟩⟩, ⟨⟨true,17120460⟩,⟨true,17024404⟩⟩,
        ⟨⟨false,1753732⟩,⟨false,1766588⟩⟩, ⟨⟨true,184729⟩,⟨true,183011⟩⟩,
        ⟨⟨false,19294⟩,⟨false,19544⟩⟩, ⟨⟨true,2104⟩,⟨true,2035⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2887260975446⟩,⟨false,2888176165633⟩⟩, [
        ⟨⟨false,2877956677212⟩,⟨false,2878866350024⟩⟩,
        ⟨⟨true,213160452611⟩,⟨true,212918319672⟩⟩,
        ⟨⟨false,18552472665⟩,⟨false,18590484929⟩⟩, ⟨⟨true,1743556700⟩,⟨true,1738193891⟩⟩,
        ⟨⟨false,169885372⟩,⟨false,170617272⟩⟩, ⟨⟨true,17174874⟩,⟨true,17076921⟩⟩,
        ⟨⟨false,1751459⟩,⟨false,1764435⟩⟩, ⟨⟨true,184113⟩,⟨true,182349⟩⟩,
        ⟨⟨false,19182⟩,⟨false,19483⟩⟩, ⟨⟨true,2124⟩,⟨true,2007⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2887260975446⟩,⟨false,2888176165633⟩⟩,
        ⟨⟨true,214033754474⟩,⟨true,213790181936⟩⟩,
        ⟨⟨false,18637697123⟩,⟨false,18675952043⟩⟩, ⟨⟨true,1752160641⟩,⟨true,1746761732⟩⟩,
        ⟨⟨false,170764233⟩,⟨false,171501197⟩⟩, ⟨⟨true,17267088⟩,⟨true,17168453⟩⟩,
        ⟨⟨false,1761102⟩,⟨false,1774174⟩⟩, ⟨⟨true,185149⟩,⟨true,183378⟩⟩,
        ⟨⟨false,19295⟩,⟨false,19593⟩⟩, ⟨⟨true,2136⟩,⟨true,2019⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3238459291115⟩,⟨false,3239493637279⟩⟩, [
        ⟨⟨false,3229005365094⟩,⟨false,3230034361935⟩⟩,
        ⟨⟨true,204750677562⟩,⟨true,204486137408⟩⟩,
        ⟨⟨false,18850920061⟩,⟨false,18889933833⟩⟩, ⟨⟨true,1731204831⟩,⟨true,1725776376⟩⟩,
        ⟨⟨false,170440423⟩,⟨false,171177141⟩⟩, ⟨⟨true,17148648⟩,⟨true,17050317⟩⟩,
        ⟨⟨false,1752725⟩,⟨false,1765763⟩⟩, ⟨⟨true,184067⟩,⟨true,182255⟩⟩,
        ⟨⟨false,19167⟩,⟨false,19516⟩⟩, ⟨⟨true,2140⟩,⟨true,1975⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3238459291115⟩,⟨false,3239493637279⟩⟩,
        ⟨⟨true,205617773428⟩,⟨true,205351814382⟩⟩,
        ⟨⟨false,18936423754⟩,⟨false,18975679498⟩⟩, ⟨⟨true,1739795599⟩,⟨true,1734330958⟩⟩,
        ⟨⟨false,171319928⟩,⟨false,172061716⟩⟩, ⟨⟨true,17240829⟩,⟨true,17141815⟩⟩,
        ⟨⟨false,1762370⟩,⟨false,1775504⟩⟩, ⟨⟨true,185103⟩,⟨true,183284⟩⟩,
        ⟨⟨false,19280⟩,⟨false,19626⟩⟩, ⟨⟨true,2152⟩,⟨true,1987⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3361713141613⟩,⟨false,3362814219145⟩⟩, [
        ⟨⟨false,3351818143455⟩,⟨false,3352914258848⟩⟩,
        ⟨⟨true,194562223273⟩,⟨true,194290286194⟩⟩,
        ⟨⟨false,19730281467⟩,⟨false,19770415212⟩⟩, ⟨⟨true,1652345348⟩,⟨true,1646792069⟩⟩,
        ⟨⟨false,177764273⟩,⟨false,178516232⟩⟩, ⟨⟨true,16447153⟩,⟨true,16346657⟩⟩,
        ⟨⟨false,1821717⟩,⟨false,1835084⟩⟩, ⟨⟨true,177143⟩,⟨true,175256⟩⟩,
        ⟨⟨false,19857⟩,⟨false,20255⟩⟩, ⟨⟨true,2089⟩,⟨true,1875⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3361713141613⟩,⟨false,3362814219145⟩⟩,
        ⟨⟨true,195389767072⟩,⟨true,195116417417⟩⟩,
        ⟨⟨false,19819459805⟩,⟨false,19859835019⟩⟩, ⟨⟨true,1660583941⟩,⟨true,1654994506⟩⟩,
        ⟨⟨false,178678423⟩,⟨false,179435494⟩⟩, ⟨⟨true,16535847⟩,⟨true,16434661⟩⟩,
        ⟨⟨false,1831719⟩,⟨false,1845182⟩⟩, ⟨⟨true,178137⟩,⟨true,176248⟩⟩,
        ⟨⟨false,19973⟩,⟨false,20368⟩⟩, ⟨⟨true,2100⟩,⟨true,1887⟩⟩,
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
        (hz : (⟨⟨false,790273982464⟩,⟨false,798863917056⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,790273982464⟩,⟨false,798863917056⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z73B0
