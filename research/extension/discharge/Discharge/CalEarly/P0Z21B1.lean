import Discharge.CalEarly.P0Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z21B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z21D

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

private def midA : Iv := ⟨⟨false,135291469824⟩,⟨false,141733920768⟩⟩
private def halfA : Iv := ⟨⟨false,3622493229450⟩,⟨false,3622494706342⟩⟩
private def midB : Iv := ⟨⟨false,7425753176326⟩,⟨false,7432276673554⟩⟩
private def halfB : Iv := ⟨⟨false,3667968477051⟩,⟨false,3668048046447⟩⟩
private def midDiff : Iv := ⟨⟨true,7290542752786⟩,⟨true,7290461706502⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3611894104133⟩,⟨true,3611848393529⟩⟩,
    ⟨⟨false,128620084989⟩,⟨false,128620086951⟩⟩, ⟨⟨false,8410276⟩,⟨false,8810780⟩⟩,
    ⟨⟨true,22856165⟩,⟨true,22856058⟩⟩, ⟨⟨true,10649⟩,⟨true,10162⟩⟩,
    ⟨⟨false,30107⟩,⟨false,30109⟩⟩, ⟨⟨false,11⟩,⟨false,14⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3611848396183⟩,⟨false,3611894178600⟩⟩,
    ⟨⟨false,128647414107⟩,⟨false,128647598688⟩⟩, ⟨⟨false,445567397⟩,⟨false,445935641⟩⟩,
    ⟨⟨true,20139078⟩,⟨true,20135004⟩⟩, ⟨⟨true,493560⟩,⟨true,493209⟩⟩,
    ⟨⟨false,23581⟩,⟨false,23595⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,490781933621⟩,⟨false,491077558915⟩⟩, [
        ⟨⟨false,488858002498⟩,⟨false,489154465359⟩⟩,
        ⟨⟨true,42563978537⟩,⟨true,42513830904⟩⟩, ⟨⟨false,3835208843⟩,⟨false,3841624379⟩⟩,
        ⟨⟨true,358491646⟩,⟨true,357569986⟩⟩, ⟨⟨false,34316632⟩,⟨false,34442928⟩⟩,
        ⟨⟨true,3392589⟩,⟨true,3375772⟩⟩, ⟨⟨false,339016⟩,⟨false,341234⟩⟩,
        ⟨⟨true,34939⟩,⟨true,34624⟩⟩, ⟨⟨false,3572⟩,⟨false,3643⟩⟩, ⟨⟨true,405⟩,⟨true,353⟩⟩,
        ⟨⟨false,19⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,490781933621⟩,⟨false,491077558915⟩⟩,
        ⟨⟨true,42743381913⟩,⟨true,42693305664⟩⟩, ⟨⟨false,3852426020⟩,⟨false,3858872139⟩⟩,
        ⟨⟨true,360190604⟩,⟨true,359263914⟩⟩, ⟨⟨false,34486780⟩,⟨false,34613806⟩⟩,
        ⟨⟨true,3410076⟩,⟨true,3393161⟩⟩, ⟨⟨false,340817⟩,⟨false,343051⟩⟩,
        ⟨⟨true,35129⟩,⟨true,34813⟩⟩, ⟨⟨false,3590⟩,⟨false,3663⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1032927014470⟩,⟨false,1033345226003⟩⟩, [
        ⟨⟨false,1030696937460⟩,⟨false,1031117118267⟩⟩,
        ⟨⟨true,58322799548⟩,⟨true,58244248346⟩⟩, ⟨⟨false,4444750349⟩,⟨false,4453780159⟩⟩,
        ⟨⟨true,385291216⟩,⟨true,384177822⟩⟩, ⟨⟨false,35555784⟩,⟨false,35695655⟩⟩,
        ⟨⟨true,3453651⟩,⟨true,3435856⟩⟩, ⟨⟨false,341996⟩,⟨false,344316⟩⟩,
        ⟨⟨true,35122⟩,⟨true,34756⟩⟩, ⟨⟨false,3562⟩,⟨false,3681⟩⟩, ⟨⟨true,437⟩,⟨true,337⟩⟩,
        ⟨⟨false,3⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1032927014470⟩,⟨false,1033345226003⟩⟩,
        ⟨⟨true,58515531608⟩,⟨true,58437113241⟩⟩, ⟨⟨false,4462589014⟩,⟨false,4471653127⟩⟩,
        ⟨⟨true,387020625⟩,⟨true,385901904⟩⟩, ⟨⟨false,35727437⟩,⟨false,35868058⟩⟩,
        ⟨⟨true,3471216⟩,⟨true,3453319⟩⟩, ⟨⟨false,343801⟩,⟨false,346138⟩⟩,
        ⟨⟨true,35312⟩,⟨true,34946⟩⟩, ⟨⟨false,3580⟩,⟨false,3701⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1570630757924⟩,⟨false,1571169985716⟩⟩, [
        ⟨⟨false,1568099138401⟩,⟨false,1568641447319⟩⟩,
        ⟨⟨true,42793888469⟩,⟨true,42686875240⟩⟩, ⟨⟨false,5045133150⟩,⟨false,5056732133⟩⟩,
        ⟨⟨true,359127480⟩,⟨true,357825862⟩⟩, ⟨⟨false,36772533⟩,⟨false,36925723⟩⟩,
        ⟨⟨true,3394725⟩,⟨true,3375977⟩⟩, ⟨⟨false,344918⟩,⟨false,347334⟩⟩,
        ⟨⟨true,34991⟩,⟨true,34577⟩⟩, ⟨⟨false,3552⟩,⟨false,3719⟩⟩, ⟨⟨true,453⟩,⟨true,305⟩⟩,
        ⟨⟨true,13⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1570630757924⟩,⟨false,1571169985716⟩⟩,
        ⟨⟨true,42973453890⟩,⟨true,42866634103⟩⟩, ⟨⟨false,5063582077⟩,⟨false,5075218991⟩⟩,
        ⟨⟨true,360827310⟩,⟨true,359520082⟩⟩, ⟨⟨false,36945658⟩,⟨false,37099623⟩⟩,
        ⟨⟨true,3412215⟩,⟨true,3393362⟩⟩, ⟨⟨false,346725⟩,⟨false,349161⟩⟩,
        ⟨⟨true,35181⟩,⟨true,34767⟩⟩, ⟨⟨false,3570⟩,⟨false,3739⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049449276141⟩,⟨false,2050275866631⟩⟩, [
        ⟨⟨false,2045045553227⟩,⟨false,2045876022893⟩⟩,
        ⟨⟨true,1373059349⟩,⟨true,1216952275⟩⟩, ⟨⟨false,8777079000⟩,⟨false,8794886606⟩⟩,
        ⟨⟨true,11574640⟩,⟨true,9381781⟩⟩, ⟨⟨false,70094912⟩,⟨false,70370213⟩⟩,
        ⟨⟨true,119583⟩,⟨true,84578⟩⟩, ⟨⟨false,673575⟩,⟨false,678142⟩⟩,
        ⟨⟨true,1448⟩,⟨true,732⟩⟩, ⟨⟨false,7008⟩,⟨false,7244⟩⟩, ⟨⟨true,113⟩,⟨false,87⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049449276141⟩,⟨false,2050275866631⟩⟩,
        ⟨⟨true,1378181049⟩,⟨true,1222334341⟩⟩, ⟨⟨false,8812247564⟩,⟨false,8830119821⟩⟩,
        ⟨⟨true,11631033⟩,⟨true,9427728⟩⟩, ⟨⟨false,70432989⟩,⟨false,70709771⟩⟩,
        ⟨⟨true,120228⟩,⟨true,85023⟩⟩, ⟨⟨false,677130⟩,⟨false,681728⟩⟩,
        ⟨⟨true,1454⟩,⟨true,734⟩⟩, ⟨⟨false,7045⟩,⟨false,7285⟩⟩, ⟨⟨true,108⟩,⟨false,84⟩⟩,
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
    ⟨true, ⟨⟨false,952308435062⟩,⟨false,952907626891⟩⟩, [
        ⟨⟨false,948409544618⟩,⟨false,949011549148⟩⟩,
        ⟨⟨true,84490332332⟩,⟨true,84387261614⟩⟩, ⟨⟨false,7768946002⟩,⟨false,7784962309⟩⟩,
        ⟨⟨true,739454156⟩,⟨true,737165755⟩⟩, ⟨⟨false,71788255⟩,⟨false,72099605⟩⟩,
        ⟨⟨true,7186968⟩,⟨true,7145797⟩⟩, ⟨⟨false,724356⟩,⟨false,729731⟩⟩,
        ⟨⟨true,75248⟩,⟨true,74526⟩⟩, ⟨⟨false,7749⟩,⟨false,7873⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,952308435062⟩,⟨false,952907626891⟩⟩,
        ⟨⟨true,84860614182⟩,⟨true,84757084076⟩⟩, ⟨⟨false,7804964966⟩,⟨false,7821069311⟩⟩,
        ⟨⟨true,743053564⟩,⟨true,740751482⟩⟩, ⟨⟨false,72151783⟩,⟨false,72465081⟩⟩,
        ⟨⟨true,7224649⟩,⟨true,7183212⟩⟩, ⟨⟨false,728255⟩,⟨false,733666⟩⟩,
        ⟨⟨true,75663⟩,⟨true,74939⟩⟩, ⟨⟨false,7794⟩,⟨false,7917⟩⟩, ⟨⟨true,857⟩,⟨true,802⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1632714468783⟩,⟨false,1633470993117⟩⟩, [
        ⟨⟨false,1628383796783⟩,⟨false,1629142880022⟩⟩,
        ⟨⟨true,105915654935⟩,⟨true,105767642738⟩⟩, ⟨⟨false,8630179086⟩,⟨false,8650445173⟩⟩,
        ⟨⟨true,778287169⟩,⟨true,775684943⟩⟩, ⟨⟨false,73613083⟩,⟨false,73946700⟩⟩,
        ⟨⟨true,7278190⟩,⟨true,7235444⟩⟩, ⟨⟨false,728856⟩,⟨false,734375⟩⟩,
        ⟨⟨true,75511⟩,⟨true,74739⟩⟩, ⟨⟨false,7742⟩,⟨false,7914⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1632714468783⟩,⟨false,1633470993117⟩⟩,
        ⟨⟨true,106305323037⟩,⟨true,106156777624⟩⟩, ⟨⟨false,8667113095⟩,⟨false,8687474231⟩⟩,
        ⟨⟨true,781932104⟩,⟨true,779315640⟩⟩, ⟨⟨false,73978875⟩,⟨false,74314484⟩⟩,
        ⟨⟨true,7315990⟩,⟨true,7272976⟩⟩, ⟨⟨false,732763⟩,⟨false,738315⟩⟩,
        ⟨⟨true,75926⟩,⟨true,75153⟩⟩, ⟨⟨false,7787⟩,⟨false,7958⟩⟩, ⟨⟨true,889⟩,⟨true,786⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2068005554591⟩,⟨false,2068864230657⟩⟩, [
        ⟨⟨false,2063460799445⟩,⟨false,2064322213895⟩⟩,
        ⟨⟨true,94404566588⟩,⟨true,94227298274⟩⟩, ⟨⟨false,9057109447⟩,⟨false,9079072580⟩⟩,
        ⟨⟨true,760162425⟩,⟨true,757437648⟩⟩, ⟨⟨false,74440767⟩,⟨false,74783013⟩⟩,
        ⟨⟨true,7238657⟩,⟨true,7195282⟩⟩, ⟨⟨false,730786⟩,⟨false,736384⟩⟩,
        ⟨⟨true,75433⟩,⟨true,74612⟩⟩, ⟨⟨false,7729⟩,⟨false,7949⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2068005554591⟩,⟨false,2068864230657⟩⟩,
        ⟨⟨true,94785119019⟩,⟨true,94607352873⟩⟩, ⟨⟨false,9094458692⟩,⟨false,9116518894⟩⟩,
        ⟨⟨true,763787510⟩,⟨true,761048324⟩⟩, ⟨⟨false,74807536⟩,⟨false,75151791⟩⟩,
        ⟨⟨true,7276404⟩,⟨true,7232766⟩⟩, ⟨⟨false,734696⟩,⟨false,740326⟩⟩,
        ⟨⟨true,75848⟩,⟨true,75026⟩⟩, ⟨⟨false,7774⟩,⟨false,7993⟩⟩, ⟨⟨true,905⟩,⟨true,754⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2317350712588⟩,⟨false,2318379597282⟩⟩, [
        ⟨⟨false,2311874547313⟩,⟨false,2312906623898⟩⟩,
        ⟨⟨true,73339481895⟩,⟨true,73134489782⟩⟩, ⟨⟨false,10913810896⟩,⟨false,10939079848⟩⟩,
        ⟨⟨true,590534229⟩,⟨true,587417651⟩⟩, ⟨⟨false,90440259⟩,⟨false,90835527⟩⟩,
        ⟨⟨true,5687095⟩,⟨true,5636646⟩⟩, ⟨⟨false,884818⟩,⟨false,891369⟩⟩,
        ⟨⟨true,59850⟩,⟨true,58878⟩⟩, ⟨⟨false,9315⟩,⟨false,9590⟩⟩, ⟨⟨true,758⟩,⟨true,555⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2317350712588⟩,⟨false,2318379597282⟩⟩,
        ⟨⟨true,73634927204⟩,⟨true,73429438066⟩⟩, ⟨⟨false,10959192777⟩,⟨false,10984558208⟩⟩,
        ⟨⟨true,593380459⟩,⟨true,590248164⟩⟩, ⟨⟨false,90884350⟩,⟨false,91281901⟩⟩,
        ⟨⟨true,5717012⟩,⟨true,5666259⟩⟩, ⟨⟨false,889537⟩,⟨false,896123⟩⟩,
        ⟨⟨true,60180⟩,⟨true,59208⟩⟩, ⟨⟨false,9368⟩,⟨false,9644⟩⟩, ⟨⟨true,760⟩,⟨true,561⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,721554505728⟩,⟨false,755914244096⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,721554505728⟩,⟨false,755914244096⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z21B1
