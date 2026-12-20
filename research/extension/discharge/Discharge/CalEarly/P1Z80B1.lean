import Discharge.CalEarly.P1Z80D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z80B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z80D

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

private def midA : Iv := ⟨⟨false,7463265173560⟩,⟨false,7464896234031⟩⟩
private def halfA : Iv := ⟨⟨false,3668426951189⟩,⟨false,3668446937396⟩⟩
private def midB : Iv := ⟨⟨false,14933961072284⟩,⟨false,14935651284754⟩⟩
private def halfB : Iv := ⟨⟨false,3802268947529⟩,⟨false,3802308113331⟩⟩
private def midDiff : Iv := ⟨⟨true,7470755050725⟩,⟨true,7470695898721⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711100197698⟩,⟨true,3711066229481⟩⟩,
    ⟨⟨false,128648482991⟩,⟨false,128648529936⟩⟩, ⟨⟨false,447672612⟩,⟨false,447764743⟩⟩,
    ⟨⟨true,20115678⟩,⟨true,20114653⟩⟩, ⟨⟨true,495242⟩,⟨true,495151⟩⟩,
    ⟨⟨false,23535⟩,⟨false,23542⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711067263576⟩,⟨false,3711099177425⟩⟩,
    ⟨⟨false,129454604933⟩,⟨false,129454959115⟩⟩, ⟨⟨false,830109591⟩,⟨false,830189348⟩⟩,
    ⟨⟨true,15599291⟩,⟨true,15598448⟩⟩, ⟨⟨true,780973⟩,⟨true,780916⟩⟩,
    ⟨⟨false,14792⟩,⟨false,14797⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955669461097⟩,⟨false,955827399168⟩⟩, [
        ⟨⟨false,951753366327⟩,⟨false,951915092528⟩⟩,
        ⟨⟨true,84786642836⟩,⟨true,84734256057⟩⟩, ⟨⟨false,7805109774⟩,⟨false,7815475916⟩⟩,
        ⟨⟨true,742634360⟩,⟨true,740968738⟩⟩, ⟨⟨false,72192442⟩,⟨false,72435254⟩⟩,
        ⟨⟨true,7222820⟩,⟨true,7189209⟩⟩, ⟨⟨false,729067⟩,⟨false,733600⟩⟩,
        ⟨⟨true,75670⟩,⟨true,75043⟩⟩, ⟨⟨false,7808⟩,⟨false,7919⟩⟩, ⟨⟨true,857⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,955669461097⟩,⟨false,955827399168⟩⟩,
        ⟨⟨true,85158604128⟩,⟨true,85105900843⟩⟩, ⟨⟨false,7841323391⟩,⟨false,7851759287⟩⟩,
        ⟨⟨true,746252527⟩,⟨true,744575456⟩⟩, ⟨⟨false,72558255⟩,⟨false,72802745⟩⟩,
        ⟨⟨true,7260720⟩,⟨true,7226876⟩⟩, ⟨⟨false,732991⟩,⟨false,737561⟩⟩,
        ⟨⟨true,76086⟩,⟨true,75457⟩⟩, ⟨⟨false,7852⟩,⟨false,7964⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1636918127652⟩,⟨false,1637123571227⟩⟩, [
        ⟨⟨false,1632568813470⟩,⟨false,1632777654509⟩⟩,
        ⟨⟨true,106263047604⟩,⟨true,106177552494⟩⟩, ⟨⟨false,8669682560⟩,⟨false,8683639346⟩⟩,
        ⟨⟨true,781612411⟩,⟨true,779669871⟩⟩, ⟨⟨false,74027360⟩,⟨false,74290366⟩⟩,
        ⟨⟨true,7314494⟩,⟨true,7279425⟩⟩, ⟨⟨false,733600⟩,⟨false,738268⟩⟩,
        ⟨⟨true,75935⟩,⟨true,75258⟩⟩, ⟨⟨false,7801⟩,⟨false,7960⟩⟩, ⟨⟨true,889⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1636918127652⟩,⟨false,1637123571227⟩⟩,
        ⟨⟨true,106654477120⟩,⟨true,106568591369⟩⟩, ⟨⟨false,8706815858⟩,⟨false,8720849201⟩⟩,
        ⟨⟨true,785276346⟩,⟨true,783321822⟩⟩, ⟨⟨false,74395454⟩,⟨false,74660172⟩⟩,
        ⟨⟨true,7352513⟩,⟨true,7317210⟩⟩, ⟨⟨false,737531⟩,⟨false,742236⟩⟩,
        ⟨⟨true,76351⟩,⟨true,75672⟩⟩, ⟨⟨false,7845⟩,⟨false,8005⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2071803103661⟩,⟨false,2072050021773⟩⟩, [
        ⟨⟨false,2067240507252⟩,⟨false,2067490923248⟩⟩,
        ⟨⟨true,94780483946⟩,⟨true,94672766917⟩⟩, ⟨⟨false,9095267303⟩,⟨false,9110568667⟩⟩,
        ⟨⟨true,763555961⟩,⟨true,761509736⟩⟩, ⟨⟨false,74851444⟩,⟨false,75122033⟩⟩,
        ⟨⟨true,7275154⟩,⟨true,7239514⟩⟩, ⟨⟨false,735522⟩,⟨false,740263⟩⟩,
        ⟨⟨true,75857⟩,⟨true,75132⟩⟩, ⟨⟨false,7788⟩,⟨false,7995⟩⟩, ⟨⟨true,905⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2071803103661⟩,⟨false,2072050021773⟩⟩,
        ⟨⟨true,95162836823⟩,⟨true,95054764238⟩⟩, ⟨⟨false,9132813826⟩,⟨false,9148193663⟩⟩,
        ⟨⟨true,767200151⟩,⟨true,765141783⟩⟩, ⟨⟨false,75220508⟩,⟨false,75492826⟩⟩,
        ⟨⟨true,7313126⟩,⟨true,7277251⟩⟩, ⟨⟨false,739455⟩,⟨false,744233⟩⟩,
        ⟨⟨true,76273⟩,⟨true,75546⟩⟩, ⟨⟨false,7832⟩,⟨false,8040⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320409636489⟩,⟨false,2320715831988⟩⟩, [
        ⟨⟨false,2314919437009⟩,⟨false,2315229797769⟩⟩,
        ⟨⟨true,73787344867⟩,⟨true,73664431151⟩⟩, ⟨⟨false,10944840372⟩,⟨false,10962088169⟩⟩,
        ⟨⟨true,594644964⟩,⟨true,592353410⟩⟩, ⟨⟨false,90777559⟩,⟨false,91085343⟩⟩,
        ⟨⟨true,5731223⟩,⟨true,5690229⟩⟩, ⟨⟨false,888752⟩,⟨false,894255⟩⟩,
        ⟨⟨true,60360⟩,⟨true,59505⟩⟩, ⟨⟨false,9364⟩,⟨false,9627⟩⟩, ⟨⟨true,763⟩,⟨true,566⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2320409636489⟩,⟨false,2320715831988⟩⟩,
        ⟨⟨true,74084971032⟩,⟨true,73961734253⟩⟩, ⟨⟨false,10990380806⟩,⟨false,11007702435⟩⟩,
        ⟨⟨true,597514307⟩,⟨true,595209800⟩⟩, ⟨⟨false,91223521⟩,⟨false,91533251⟩⟩,
        ⟨⟨true,5761409⟩,⟨true,5720152⟩⟩, ⟨⟨false,893485⟩,⟨false,899032⟩⟩,
        ⟨⟨true,60693⟩,⟨true,59836⟩⟩, ⟨⟨false,9418⟩,⟨false,9678⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2003729196338⟩,⟨false,2004397233303⟩⟩, [
        ⟨⟨false,1995047368277⟩,⟨false,1995711009839⟩⟩,
        ⟨⟨true,183138062000⟩,⟨true,182960106884⟩⟩,
        ⟨⟨false,17310149098⟩,⟨false,17341965964⟩⟩, ⟨⟨true,1687490607⟩,⟨true,1682597002⟩⟩,
        ⟨⟨false,167338000⟩,⟨false,168036716⟩⟩, ⟨⟨true,17058390⟩,⟨true,16962683⟩⟩,
        ⟨⟨false,1746821⟩,⟨false,1759623⟩⟩, ⟨⟨true,183949⟩,⟨true,182235⟩⟩,
        ⟨⟨false,19204⟩,⟨false,19457⟩⟩, ⟨⟨true,2095⟩,⟨true,2025⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2003729196338⟩,⟨false,2004397233303⟩⟩,
        ⟨⟨true,183983363694⟩,⟨true,183804109018⟩⟩,
        ⟨⟨false,17394096855⟩,⟨false,17426144639⟩⟩, ⟨⟨true,1696036432⟩,⟨true,1691107572⟩⟩,
        ⟨⟨false,168214521⟩,⟨false,168918259⟩⟩, ⟨⟨true,17150536⟩,⟨true,17054143⟩⟩,
        ⟨⟨false,1756467⟩,⟨false,1769366⟩⟩, ⟨⟨true,184982⟩,⟨true,183265⟩⟩,
        ⟨⟨false,19316⟩,⟨false,19566⟩⟩, ⟨⟨true,2107⟩,⟨true,2037⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2893481828614⟩,⟨false,2894401894261⟩⟩, [
        ⟨⟨false,2884157581744⟩,⟨false,2885072113015⟩⟩,
        ⟨⟨true,213627763321⟩,⟨true,213384498499⟩⟩,
        ⟨⟨false,18592225830⟩,⟨false,18630399013⟩⟩, ⟨⟨true,1747109586⟩,⟨true,1741725598⟩⟩,
        ⟨⟨false,170206113⟩,⟨false,170940695⟩⟩, ⟨⟨true,17204657⟩,⟨true,17106375⟩⟩,
        ⟨⟨false,1754170⟩,⟨false,1767183⟩⟩, ⟨⟨true,184369⟩,⟨true,182600⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19506⟩⟩, ⟨⟨true,2127⟩,⟨true,2009⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2893481828614⟩,⟨false,2894401894261⟩⟩,
        ⟨⟨true,214502842486⟩,⟨true,214258133182⟩⟩,
        ⟨⟨false,18677611277⟩,⟨false,18716027904⟩⟩, ⟨⟨true,1755728428⟩,⟨true,1750308228⟩⟩,
        ⟨⟨false,171086326⟩,⟨false,171826007⟩⟩, ⟨⟨true,17297000⟩,⟨true,17198029⟩⟩,
        ⟨⟨false,1763825⟩,⟨false,1776940⟩⟩, ⟨⟨true,185402⟩,⟨true,183630⟩⟩,
        ⟨⟨false,19317⟩,⟨false,19615⟩⟩, ⟨⟨true,2139⟩,⟨true,2021⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3244422547776⟩,⟨false,3245462094156⟩⟩, [
        ⟨⟨false,3234948610085⟩,⟨false,3235982791532⟩⟩,
        ⟨⟨true,205216862200⟩,⟨true,204951166032⟩⟩,
        ⟨⟨false,18890797177⟩,⟨false,18929972950⟩⟩, ⟨⟨true,1734747733⟩,⟨true,1729298054⟩⟩,
        ⟨⟨false,170761857⟩,⟨false,171501260⟩⟩, ⟨⟨true,17178384⟩,⟨true,17079726⟩⟩,
        ⟨⟨false,1755439⟩,⟨false,1768516⟩⟩, ⟨⟨true,184323⟩,⟨true,182506⟩⟩,
        ⟨⟨false,19190⟩,⟨false,19539⟩⟩, ⟨⟨true,2143⟩,⟨true,1977⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3244422547776⟩,⟨false,3245462094156⟩⟩,
        ⟨⟨true,206085730361⟩,⟨true,205818610412⟩⟩,
        ⟨⟨false,18976462208⟩,⟨false,19015880740⟩⟩, ⟨⟨true,1743353382⟩,⟨true,1737867402⟩⟩,
        ⟨⟨false,171642716⟩,⟨false,172387225⟩⟩, ⟨⟨true,17270694⟩,⟨true,17171346⟩⟩,
        ⟨⟨false,1765094⟩,⟨false,1778275⟩⟩, ⟨⟨true,185356⟩,⟨true,183536⟩⟩,
        ⟨⟨false,19302⟩,⟨false,19648⟩⟩, ⟨⟨true,2155⟩,⟨true,1989⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3367369818719⟩,⟨false,3368476104705⟩⟩, [
        ⟨⟨false,3357455661669⟩,⟨false,3358556969945⟩⟩,
        ⟨⟨true,195050820868⟩,⟨true,194777737991⟩⟩,
        ⟨⟨false,19768455819⟩,⟨false,19808751226⟩⟩, ⟨⟨true,1656021544⟩,⟨true,1650446996⟩⟩,
        ⟨⟨false,178075063⟩,⟨false,178829707⟩⟩, ⟨⟨true,16477742⟩,⟨true,16376924⟩⟩,
        ⟨⟨false,1824366⟩,⟨false,1837769⟩⟩, ⟨⟨true,177403⟩,⟨true,175514⟩⟩,
        ⟨⟨false,19880⟩,⟨false,20277⟩⟩, ⟨⟨true,2092⟩,⟨true,1878⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3367369818719⟩,⟨false,3368476104705⟩⟩,
        ⟨⟨true,195880203720⟩,⟨true,195605703350⟩⟩,
        ⟨⟨false,19857790161⟩,⟨false,19898327833⟩⟩, ⟨⟨true,1664275440⟩,⟨true,1658664630⟩⟩,
        ⟨⟨false,178990541⟩,⟨false,179750322⟩⟩, ⟨⟨true,16566573⟩,⟨true,16465050⟩⟩,
        ⟨⟨false,1834378⟩,⟨false,1847886⟩⟩, ⟨⟨true,178397⟩,⟨true,176503⟩⟩,
        ⟨⟨false,19995⟩,⟨false,20390⟩⟩, ⟨⟨true,2103⟩,⟨true,1889⟩⟩,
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
        (hz : (⟨⟨false,919123001344⟩,⟨false,927712935936⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,919123001344⟩,⟨false,927712935936⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z80B1
