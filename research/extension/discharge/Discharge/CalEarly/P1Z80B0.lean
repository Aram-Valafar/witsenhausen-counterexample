import Discharge.CalEarly.P1Z80D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z80B0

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

private def midA : Iv := ⟨⟨false,7461634121975⟩,⟨false,7463265173786⟩⟩
private def halfA : Iv := ⟨⟨false,3668406969573⟩,⟨false,3668426951414⟩⟩
private def midB : Iv := ⟨⟨false,14932270878988⟩,⟨false,14933961074357⟩⟩
private def halfB : Iv := ⟨⟨false,3802229787434⟩,⟨false,3802268949161⟩⟩
private def midDiff : Iv := ⟨⟨true,7470695900573⟩,⟨true,7470636757010⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3711068290774⟩,⟨true,3711034332194⟩⟩,
    ⟨⟨false,128648436110⟩,⟨false,128648483019⟩⟩, ⟨⟨false,447581150⟩,⟨false,447673278⟩⟩,
    ⟨⟨true,20116697⟩,⟨true,20115672⟩⟩, ⟨⟨true,495159⟩,⟨true,495066⟩⟩,
    ⟨⟨false,23537⟩,⟨false,23544⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3711035370501⟩,⟨false,3711067266288⟩⟩,
    ⟨⟨false,129454250867⟩,⟨false,129454604953⟩⟩, ⟨⟨false,830030202⟩,⟨false,830109959⟩⟩,
    ⟨⟨true,15600098⟩,⟨true,15599254⟩⟩, ⟨⟨true,780922⟩,⟨true,780865⟩⟩,
    ⟨⟨false,14794⟩,⟨false,14799⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,955523134313⟩,⟨false,955681059054⟩⟩, [
        ⟨⟨false,951610138198⟩,⟨false,951771850813⟩⟩,
        ⟨⟨true,84745802917⟩,⟨true,84693441927⟩⟩, ⟨⟨false,7798940827⟩,⟨false,7809300019⟩⟩,
        ⟨⟨true,741831764⟩,⟨true,740167629⟩⟩, ⟨⟨false,72094361⟩,⟨false,72336895⟩⟩,
        ⟨⟨true,7211079⟩,⟨true,7177518⟩⟩, ⟨⟨false,727690⟩,⟨false,732219⟩⟩,
        ⟨⟨true,75505⟩,⟨true,74880⟩⟩, ⟨⟨false,7789⟩,⟨false,7900⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,955523134313⟩,⟨false,955681059054⟩⟩,
        ⟨⟨true,85117361711⟩,⟨true,85064684416⟩⟩, ⟨⟨false,7835105198⟩,⟨false,7845534073⟩⟩,
        ⟨⟨true,745444048⟩,⟨true,743768472⟩⟩, ⟨⟨false,72459479⟩,⟨false,72703697⟩⟩,
        ⟨⟨true,7248896⟩,⟨true,7215101⟩⟩, ⟨⟨false,731609⟩,⟨false,736166⟩⟩,
        ⟨⟨true,75924⟩,⟨true,75295⟩⟩, ⟨⟨false,7834⟩,⟨false,7944⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1636735139591⟩,⟨false,1636940548296⟩⟩, [
        ⟨⟨false,1632389581479⟩,⟨false,1632598387014⟩⟩,
        ⟨⟨true,106200936430⟩,⟨true,106115479444⟩⟩, ⟨⟨false,8662201662⟩,⟨false,8676148777⟩⟩,
        ⟨⟨true,780730977⟩,⟨true,778790297⟩⟩, ⟨⟨false,73924632⟩,⟨false,74187319⟩⟩,
        ⟨⟨true,7302474⟩,⟨true,7267459⟩⟩, ⟨⟨false,732206⟩,⟨false,736873⟩⟩,
        ⟨⟨true,75768⟩,⟨true,75094⟩⟩, ⟨⟨false,7782⟩,⟨false,7941⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1636735139591⟩,⟨false,1636940548296⟩⟩,
        ⟨⟨true,106591924047⟩,⟨true,106506076704⟩⟩, ⟨⟨false,8699283385⟩,⟨false,8713306973⟩⟩,
        ⟨⟨true,784388891⟩,⟨true,782436236⟩⟩, ⟨⟨false,74292022⟩,⟨false,74556433⟩⟩,
        ⟨⟨true,7340412⟩,⟨true,7305158⟩⟩, ⟨⟨false,736132⟩,⟨false,740825⟩⟩,
        ⟨⟨true,76187⟩,⟨true,75510⟩⟩, ⟨⟨false,7827⟩,⟨false,7985⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2071640412892⟩,⟨false,2071887283338⟩⟩, [
        ⟨⟨false,2067081222149⟩,⟨false,2067331590314⟩⟩,
        ⟨⟨true,94704994396⟩,⟨true,94597319602⟩⟩, ⟨⟨false,9088486040⟩,⟨false,9103778049⟩⟩,
        ⟨⟨true,762635966⟩,⟨true,760591481⟩⟩, ⟨⟨false,74750880⟩,⟨false,75021174⟩⟩,
        ⟨⟨true,7263011⟩,⟨true,7227425⟩⟩, ⟨⟨false,734132⟩,⟨false,738875⟩⟩,
        ⟨⟨true,75690⟩,⟨true,74968⟩⟩, ⟨⟨false,7769⟩,⟨false,7976⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2071640412892⟩,⟨false,2071887283338⟩⟩,
        ⟨⟨true,95086886031⟩,⟨true,94978856004⟩⟩, ⟨⟨false,9125982076⟩,⟨false,9141352474⟩⟩,
        ⟨⟨true,766274073⟩,⟨true,764217458⟩⟩, ⟨⟨false,75119246⟩,⟨false,75391277⟩⟩,
        ⟨⟨true,7300899⟩,⟨true,7265073⟩⟩, ⟨⟨false,738062⟩,⟨false,742831⟩⟩,
        ⟨⟨true,76109⟩,⟨true,75383⟩⟩, ⟨⟨false,7814⟩,⟨false,8020⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2320283831201⟩,⟨false,2320589976793⟩⟩, [
        ⟨⟨false,2314796280592⟩,⟨false,2315106591394⟩⟩,
        ⟨⟨true,73701493157⟩,⟨true,73578621402⟩⟩, ⟨⟨false,10939566650⟩,⟨false,10956805802⟩⟩,
        ⟨⟨true,593536749⟩,⟨true,591246805⟩⟩, ⟨⟨false,90699229⟩,⟨false,91006747⟩⟩,
        ⟨⟨true,5716510⟩,⟨true,5675566⟩⟩, ⟨⟨false,887654⟩,⟨false,893165⟩⟩,
        ⟨⟨true,60160⟩,⟨true,59307⟩⟩, ⟨⟨false,9351⟩,⟨false,9609⟩⟩, ⟨⟨true,761⟩,⟨true,563⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2320283831201⟩,⟨false,2320589976793⟩⟩,
        ⟨⟨true,73998563613⟩,⟨true,73875369118⟩⟩, ⟨⟨false,10985067766⟩,⟨false,11002380651⟩⟩,
        ⟨⟨true,596398718⟩,⟨true,594095835⟩⟩, ⟨⟨false,91144643⟩,⟨false,91454109⟩⟩,
        ⟨⟨true,5746596⟩,⟨true,5705378⟩⟩, ⟨⟨false,892389⟩,⟨false,897928⟩⟩,
        ⟨⟨true,60496⟩,⟨true,59639⟩⟩, ⟨⟨false,9403⟩,⟨false,9662⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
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
    ⟨true, ⟨⟨false,2003372413877⟩,⟨false,2004040203945⟩⟩, [
        ⟨⟨false,1994686958774⟩,⟨false,1995350350694⟩⟩,
        ⟨⟨true,183161321712⟩,⟨true,182983433900⟩⟩,
        ⟨⟨false,17317367971⟩,⟨false,17349180258⟩⟩, ⟨⟨true,1688656536⟩,⟨true,1683762336⟩⟩,
        ⟨⟨false,167498354⟩,⟨false,168197343⟩⟩, ⟨⟨true,17079102⟩,⟨true,16983334⟩⟩,
        ⟨⟨false,1749392⟩,⟨false,1762209⟩⟩, ⟨⟨true,184264⟩,⟨true,182551⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19494⟩⟩, ⟨⟨true,2098⟩,⟨true,2030⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2003372413877⟩,⟨false,2004040203945⟩⟩,
        ⟨⟨true,184007209047⟩,⟨true,183828021206⟩⟩,
        ⟨⟨false,17401396232⟩,⟨false,17433439561⟩⟩, ⟨⟨true,1697212749⟩,⟨true,1692283273⟩⟩,
        ⟨⟨false,168376168⟩,⟨false,169080176⟩⟩, ⟨⟨true,17171407⟩,⟨true,17074953⟩⟩,
        ⟨⟨false,1759057⟩,⟨false,1771969⟩⟩, ⟨⟨true,185303⟩,⟨true,183579⟩⟩,
        ⟨⟨false,19353⟩,⟨false,19607⟩⟩, ⟨⟨true,2112⟩,⟨true,2041⟩⟩,
        ⟨⟨false,199⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2893066510316⟩,⟨false,2893986250051⟩⟩, [
        ⟨⟨false,2883737815089⟩,⟨false,2884652017118⟩⟩,
        ⟨⟨true,213674164515⟩,⟨true,213430985283⟩⟩,
        ⟨⟨false,18601085296⟩,⟨false,18639255761⟩⟩, ⟨⟨true,1748381332⟩,⟨true,1742996334⟩⟩,
        ⟨⟨false,170373014⟩,⟨false,171107918⟩⟩, ⟨⟨true,17225774⟩,⟨true,17127423⟩⟩,
        ⟨⟨false,1756766⟩,⟨false,1769795⟩⟩, ⟨⟨true,184684⟩,⟨true,182918⟩⟩,
        ⟨⟨false,19243⟩,⟨false,19543⟩⟩, ⟨⟨true,2130⟩,⟨true,2014⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2893066510316⟩,⟨false,2893986250051⟩⟩,
        ⟨⟨true,214549882247⟩,⟨true,214305257926⟩⟩,
        ⟨⟨false,18686554527⟩,⟨false,18724968578⟩⟩, ⟨⟨true,1757010772⟩,⟨true,1751589526⟩⟩,
        ⟨⟨false,171254533⟩,⟨false,171994527⟩⟩, ⟨⟨true,17318277⟩,⟨true,17219237⟩⟩,
        ⟨⟨false,1766440⟩,⟨false,1779566⟩⟩, ⟨⟨true,185724⟩,⟨true,183947⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19656⟩⟩, ⟨⟨true,2144⟩,⟨true,2025⟩⟩,
        ⟨⟨false,183⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3244024398529⟩,⟨false,3245063597327⟩⟩, [
        ⟨⟨false,3234546244979⟩,⟨false,3235580074752⟩⟩,
        ⟨⟨true,205272831422⟩,⟨true,205007224484⟩⟩,
        ⟨⟨false,18899193074⟩,⟨false,18938365507⟩⟩, ⟨⟨true,1736044371⟩,⟨true,1730593762⟩⟩,
        ⟨⟨false,170927377⟩,⟨false,171667092⟩⟩, ⟨⟨true,17199579⟩,⟨true,17100853⟩⟩,
        ⟨⟨false,1758031⟩,⟨false,1771122⟩⟩, ⟨⟨true,184638⟩,⟨true,182824⟩⟩,
        ⟨⟨false,19228⟩,⟨false,19576⟩⟩, ⟨⟨true,2146⟩,⟨true,1982⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3244024398529⟩,⟨false,3245063597327⟩⟩,
        ⟨⟨true,206142350643⟩,⟨true,205875319287⟩⟩,
        ⟨⟨false,18984941193⟩,⟨false,19024356528⟩⟩, ⟨⟨true,1744660654⟩,⟨true,1739173711⟩⟩,
        ⟨⟨false,171809539⟩,⟨false,172554351⟩⟩, ⟨⟨true,17292052⟩,⟨true,17192632⟩⟩,
        ⟨⟨false,1767706⟩,⟨false,1780894⟩⟩, ⟨⟨true,185678⟩,⟨true,183853⟩⟩,
        ⟨⟨false,19339⟩,⟨false,19689⟩⟩, ⟨⟨true,2160⟩,⟨true,1993⟩⟩,
        ⟨⟨false,167⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3366992088823⟩,⟨false,3368098026689⟩⟩, [
        ⟨⟨false,3357073934623⟩,⟨false,3358174890466⟩⟩,
        ⟨⟨true,195108591998⟩,⟨true,194835598711⟩⟩,
        ⟨⟨false,19776416787⟩,⟨false,19816708234⟩⟩, ⟨⟨true,1657380384⟩,⟨true,1651805022⟩⟩,
        ⟨⟨false,178232786⟩,⟨false,178987726⟩⟩, ⟨⟨true,16499869⟩,⟨true,16398986⟩⟩,
        ⟨⟨false,1826848⟩,⟨false,1840264⟩⟩, ⟨⟨true,177730⟩,⟨true,175842⟩⟩,
        ⟨⟨false,19917⟩,⟨false,20314⟩⟩, ⟨⟨true,2096⟩,⟨true,1883⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3366992088823⟩,⟨false,3368098026689⟩⟩,
        ⟨⟨true,195938657154⟩,⟨true,195664245743⟩⟩,
        ⟨⟨false,19865830299⟩,⟨false,19906364154⟩⟩, ⟨⟨true,1665645385⟩,⟨true,1660033725⟩⟩,
        ⟨⟨false,179149511⟩,⟨false,179909582⟩⟩, ⟨⟨true,16588864⟩,⟨true,16487275⟩⟩,
        ⟨⟨false,1836879⟩,⟨false,1850394⟩⟩, ⟨⟨true,178734⟩,⟨true,176834⟩⟩,
        ⟨⟨false,20031⟩,⟨false,20430⟩⟩, ⟨⟨true,2108⟩,⟨true,1893⟩⟩,
        ⟨⟨false,154⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,910533066752⟩,⟨false,919123001344⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,910533066752⟩,⟨false,919123001344⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z80B0
