import Discharge.CalEarly.P1Z78D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z78B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z78D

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

private def midA : Iv := ⟨⟨false,7455110002168⟩,⟨false,7456741019344⟩⟩
private def halfA : Iv := ⟨⟨false,3668327086708⟩,⟨false,3668347051087⟩⟩
private def midB : Iv := ⟨⟨false,14925510276299⟩,⟨false,14927200403267⟩⟩
private def halfB : Iv := ⟨⟨false,3802073187416⟩,⟨false,3802112332842⟩⟩
private def midDiff : Iv := ⟨⟨true,7470459383927⟩,⟨true,7470400274128⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710940677229⟩,⟨true,3710906812471⟩⟩,
    ⟨⟨false,128648248962⟩,⟨false,128648295722⟩⟩, ⟨⟨false,447215270⟩,⟨false,447307387⟩⟩,
    ⟨⟨true,20120769⟩,⟨true,20119745⟩⟩, ⟨⟨true,494822⟩,⟨true,494730⟩⟩,
    ⟨⟨false,23546⟩,⟨false,23553⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710907812358⟩,⟨false,3710939691167⟩⟩,
    ⟨⟨false,129452835540⟩,⟨false,129453189252⟩⟩, ⟨⟨false,829712633⟩,⟨false,829792382⟩⟩,
    ⟨⟨true,15603324⟩,⟨true,15602480⟩⟩, ⟨⟨true,780715⟩,⟨true,780659⟩⟩,
    ⟨⟨false,14799⟩,⟨false,14804⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954938087242⟩,⟨false,955095958534⟩⟩, [
        ⟨⟨false,951027648778⟩,⟨false,951189305781⟩⟩,
        ⟨⟨true,84692021982⟩,⟨true,84639796681⟩⟩, ⟨⟨false,7793852229⟩,⟨false,7804187111⟩⟩,
        ⟨⟨true,741333154⟩,⟨true,739672519⟩⟩, ⟨⟨false,72045139⟩,⟨false,72287210⟩⟩,
        ⟨⟨true,7206038⟩,⟨true,7172532⟩⟩, ⟨⟨false,727175⟩,⟨false,731697⟩⟩,
        ⟨⟨true,75453⟩,⟨true,74828⟩⟩, ⟨⟨false,7783⟩,⟨false,7892⟩⟩, ⟨⟨true,854⟩,⟨true,800⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,954938087242⟩,⟨false,955095958534⟩⟩,
        ⟨⟨true,85063331678⟩,⟨true,85010790155⟩⟩, ⟨⟨false,7829991848⟩,⟨false,7840396339⟩⟩,
        ⟨⟨true,744942919⟩,⟨true,743270859⟩⟩, ⟨⟨false,72410004⟩,⟨false,72653753⟩⟩,
        ⟨⟨true,7243829⟩,⟨true,7210093⟩⟩, ⟨⟨false,731092⟩,⟨false,735642⟩⟩,
        ⟨⟨true,75869⟩,⟨true,75242⟩⟩, ⟨⟨false,7828⟩,⟨false,7938⟩⟩, ⟨⟨true,858⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1636003480204⟩,⟨false,1636208749447⟩⟩, [
        ⟨⟨false,1631660619764⟩,⟨false,1631869282216⟩⟩,
        ⟨⟨true,106140979858⟩,⟨true,106055736914⟩⟩, ⟨⟨false,8656837361⟩,⟨false,8670754763⟩⟩,
        ⟨⟨true,780218828⟩,⟨true,778281998⟩⟩, ⟨⟨false,73874754⟩,⟨false,74136960⟩⟩,
        ⟨⟨true,7297398⟩,⟨true,7262440⟩⟩, ⟨⟨false,731690⟩,⟨false,736348⟩⟩,
        ⟨⟨true,75716⟩,⟨true,75042⟩⟩, ⟨⟨false,7776⟩,⟨false,7933⟩⟩, ⟨⟨true,886⟩,⟨true,784⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1636003480204⟩,⟨false,1636208749447⟩⟩,
        ⟨⟨true,106531711686⟩,⟨true,106446078477⟩⟩, ⟨⟨false,8693893996⟩,⟨false,8707887800⟩⟩,
        ⟨⟨true,783874204⟩,⟨true,781925420⟩⟩, ⟨⟨false,74241892⟩,⟨false,74505813⟩⟩,
        ⟨⟨true,7335309⟩,⟨true,7300119⟩⟩, ⟨⟨false,735614⟩,⟨false,740300⟩⟩,
        ⟨⟨true,76132⟩,⟨true,75457⟩⟩, ⟨⟨false,7821⟩,⟨false,7979⟩⟩, ⟨⟨true,890⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070989951418⟩,⟨false,2071236631244⟩⟩, [
        ⟨⟨false,2066433392973⟩,⟨false,2066683565810⟩⟩,
        ⟨⟨true,94641916655⟩,⟨true,94534494428⟩⟩, ⟨⟨false,9083254240⟩,⟨false,9098515074⟩⟩,
        ⟨⟨true,762117750⟩,⟨true,760077180⟩⟩, ⟨⟨false,74701294⟩,⟨false,74971102⟩⟩,
        ⟨⟨true,7257920⟩,⟨true,7222391⟩⟩, ⟨⟨false,733619⟩,⟨false,738351⟩⟩,
        ⟨⟨true,75638⟩,⟨true,74916⟩⟩, ⟨⟨false,7763⟩,⟨false,7968⟩⟩, ⟨⟨true,902⟩,⟨true,752⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2070989951418⟩,⟨false,2071236631244⟩⟩,
        ⟨⟨true,95023549483⟩,⟨true,94915772108⟩⟩, ⟨⟨false,9120725331⟩,⟨false,9136064487⟩⟩,
        ⟨⟨true,765753309⟩,⟨true,763700633⟩⟩, ⟨⟨false,75069408⟩,⟨false,75340944⟩⟩,
        ⟨⟨true,7295782⟩,⟨true,7260019⟩⟩, ⟨⟨false,737544⟩,⟨false,742306⟩⟩,
        ⟨⟨true,76054⟩,⟨true,75330⟩⟩, ⟨⟨false,7808⟩,⟨false,8014⟩⟩, ⟨⟨true,906⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319780960100⟩,⟨false,2320086906084⟩⟩, [
        ⟨⟨false,2314295453328⟩,⟨false,2314605558245⟩⟩,
        ⟨⟨true,73625490991⟩,⟨true,73502885118⟩⟩, ⟨⟨false,10935512098⟩,⟨false,10952717232⟩⟩,
        ⟨⟨true,592907918⟩,⟨true,590622198⟩⟩, ⟨⟨false,90660323⟩,⟨false,90967326⟩⟩,
        ⟨⟨true,5710366⟩,⟨true,5669477⟩⟩, ⟨⟨false,887247⟩,⟨false,892746⟩⟩,
        ⟨⟨true,60097⟩,⟨true,59244⟩⟩, ⟨⟨false,9347⟩,⟨false,9602⟩⟩, ⟨⟨true,760⟩,⟨true,561⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2319780960100⟩,⟨false,2320086906084⟩⟩,
        ⟨⟨true,73922247296⟩,⟨true,73799318734⟩⟩, ⟨⟨false,10980993612⟩,⟨false,10998272411⟩⟩,
        ⟨⟨true,595766812⟩,⟨true,593468172⟩⟩, ⟨⟨false,91105537⟩,⟨false,91414483⟩⟩,
        ⟨⟨true,5740420⟩,⟨true,5699264⟩⟩, ⟨⟨false,891978⟩,⟨false,897509⟩⟩,
        ⟨⟨true,60428⟩,⟨true,59575⟩⟩, ⟨⟨false,9398⟩,⟨false,9656⟩⟩, ⟨⟨true,762⟩,⟨true,565⟩⟩,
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
    ⟨true, ⟨⟨false,2001946065485⟩,⟨false,2002612869003⟩⟩, [
        ⟨⟨false,1993267339268⟩,⟨false,1993929750052⟩⟩,
        ⟨⟨true,183024866991⟩,⟨true,182847221594⟩⟩,
        ⟨⟨false,17303959854⟩,⟨false,17335731472⟩⟩, ⟨⟨true,1687301586⟩,⟨true,1682413395⟩⟩,
        ⟨⟨false,167360131⟩,⟨false,168058287⟩⟩, ⟨⟨true,17064611⟩,⟨true,16968951⟩⟩,
        ⟨⟨false,1747876⟩,⟨false,1760679⟩⟩, ⟨⟨true,184100⟩,⟨true,182387⟩⟩,
        ⟨⟨false,19224⟩,⟨false,19477⟩⟩, ⟨⟨true,2096⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2001946065485⟩,⟨false,2002612869003⟩⟩,
        ⟨⟨true,183870075798⟩,⟨true,183691131864⟩⟩,
        ⟨⟨false,17387918732⟩,⟨false,17419921137⟩⟩, ⟨⟨true,1695850540⟩,⟨true,1690927115⟩⟩,
        ⟨⟨false,168237186⟩,⟨false,168940353⟩⟩, ⟨⟨true,17156833⟩,⟨true,17060490⟩⟩,
        ⟨⟨false,1757537⟩,⟨false,1770425⟩⟩, ⟨⟨true,185139⟩,⟨true,183418⟩⟩,
        ⟨⟨false,19336⟩,⟨false,19589⟩⟩, ⟨⟨true,2110⟩,⟨true,2041⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2891406087369⟩,⟨false,2892324524977⟩⟩, [
        ⟨⟨false,2882084370924⟩,⟨false,2882997276724⟩⟩,
        ⟨⟨true,213527225915⟩,⟨true,213284346092⟩⟩,
        ⟨⟨false,18587179563⟩,⟨false,18625304750⟩⟩, ⟨⟨true,1747001162⟩,⟨true,1741622515⟩⟩,
        ⟨⟨false,170233512⟩,⟨false,170967553⟩⟩, ⟨⟨true,17211212⟩,⟨true,17112977⟩⟩,
        ⟨⟨false,1755247⟩,⟨false,1768262⟩⟩, ⟨⟨true,184520⟩,⟨true,182754⟩⟩,
        ⟨⟨false,19225⟩,⟨false,19526⟩⟩, ⟨⟨true,2128⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2891406087369⟩,⟨false,2892324524977⟩⟩,
        ⟨⟨true,214402252542⟩,⟨true,214157929201⟩⟩,
        ⟨⟨false,18672578769⟩,⟨false,18710947279⟩⟩, ⟨⟨true,1755623305⟩,⟨true,1750208455⟩⟩,
        ⟨⟨false,171114268⟩,⟨false,171853397⟩⟩, ⟨⟨true,17303634⟩,⟨true,17204707⟩⟩,
        ⟨⟨false,1764916⟩,⟨false,1778019⟩⟩, ⟨⟨true,185560⟩,⟨true,183785⟩⟩,
        ⟨⟨false,19337⟩,⟨false,19638⟩⟩, ⟨⟨true,2142⟩,⟨true,2025⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3242432657562⟩,⟨false,3243470467606⟩⟩, [
        ⟨⟨false,3232961434388⟩,⟨false,3233993881128⟩⟩,
        ⟨⟨true,205123481499⟩,⟨true,204858179821⟩⟩,
        ⟨⟨false,18885384341⟩,⟨false,18924511367⟩⟩, ⟨⟨true,1734659943⟩,⟨true,1729215677⟩⟩,
        ⟨⟨false,170788071⟩,⟨false,171526924⟩⟩, ⟨⟨true,17185008⟩,⟨true,17086396⟩⟩,
        ⟨⟨false,1756513⟩,⟨false,1769589⟩⟩, ⟨⟨true,184474⟩,⟨true,182660⟩⟩,
        ⟨⟨false,19210⟩,⟨false,19559⟩⟩, ⟨⟨true,2144⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3242432657562⟩,⟨false,3243470467606⟩⟩,
        ⟨⟨true,205992307473⟩,⟨true,205725582962⟩⟩,
        ⟨⟨false,18971062537⟩,⟨false,19010432198⟩⟩, ⟨⟨true,1743268928⟩,⟨true,1737788368⟩⟩,
        ⟨⟨false,171669469⟩,⟨false,172413424⟩⟩, ⟨⟨true,17277398⟩,⟨true,17178093⟩⟩,
        ⟨⟨false,1766182⟩,⟨false,1779348⟩⟩, ⟨⟨true,185514⟩,⟨true,183691⟩⟩,
        ⟨⟨false,19322⟩,⟨false,19671⟩⟩, ⟨⟨true,2158⟩,⟨true,1993⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3365482052813⟩,⟨false,3366586599738⟩⟩, [
        ⟨⟨false,3355570523079⟩,⟨false,3356670093752⟩⟩,
        ⟨⟨true,194952328461⟩,⟨true,194679637416⟩⟩,
        ⟨⟨false,19763218369⟩,⟨false,19803464678⟩⟩, ⟨⟨true,1655940140⟩,⟨true,1650371107⟩⟩,
        ⟨⟨false,178098742⟩,⟨false,178852829⟩⟩, ⟨⟨true,16484792⟩,⟨true,16384013⟩⟩,
        ⟨⟨false,1825379⟩,⟨false,1838779⟩⟩, ⟨⟨true,177562⟩,⟨true,175671⟩⟩,
        ⟨⟨false,19900⟩,⟨false,20297⟩⟩, ⟨⟨true,2094⟩,⟨true,1880⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3365482052813⟩,⟨false,3366586599738⟩⟩,
        ⟨⟨true,195781672391⟩,⟨true,195507564811⟩⟩,
        ⟨⟨false,19852564599⟩,⟨false,19893053051⟩⟩, ⟨⟨true,1664197592⟩,⟨true,1658592295⟩⟩,
        ⟨⟨false,179014728⟩,⟨false,179773951⟩⟩, ⟨⟨true,16573700⟩,⟨true,16472220⟩⟩,
        ⟨⟨false,1835404⟩,⟨false,1848899⟩⟩, ⟨⟨true,178566⟩,⟨true,176667⟩⟩,
        ⟨⟨false,20014⟩,⟨false,20412⟩⟩, ⟨⟨true,2106⟩,⟨true,1893⟩⟩,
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
        (hz : (⟨⟨false,876173328384⟩,⟨false,884763262976⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,876173328384⟩,⟨false,884763262976⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z78B0
