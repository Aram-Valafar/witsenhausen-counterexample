import Discharge.CalEarly.P1Z77D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z77B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z77D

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

private def midA : Iv := ⟨⟨false,7453478993850⟩,⟨false,7455110002367⟩⟩
private def halfA : Iv := ⟨⟨false,3668307126895⟩,⟨false,3668327086907⟩⟩
private def midB : Iv := ⟨⟨false,14923820168253⟩,⟨false,14925510278122⟩⟩
private def halfB : Iv := ⟨⟨false,3802034047502⟩,⟨false,3802073188853⟩⟩
private def midDiff : Iv := ⟨⟨true,7470400275758⟩,⟨true,7470341174399⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710908777384⟩,⟨true,3710874949899⟩⟩,
    ⟨⟨false,128648202268⟩,⟨false,128648248990⟩⟩, ⟨⟨false,447123793⟩,⟨false,447215906⟩⟩,
    ⟨⟨true,20121786⟩,⟨true,20120763⟩⟩, ⟨⟨true,494738⟩,⟨true,494645⟩⟩,
    ⟨⟨false,23548⟩,⟨false,23555⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710875926360⟩,⟨false,3710907814744⟩⟩,
    ⟨⟨false,129452481944⟩,⟨false,129452835561⟩⟩, ⟨⟨false,829633237⟩,⟨false,829712984⟩⟩,
    ⟨⟨true,15604131⟩,⟨true,15603288⟩⟩, ⟨⟨true,780665⟩,⟨true,780608⟩⟩,
    ⟨⟨false,14800⟩,⟨false,14806⟩⟩, ⟨⟨false,825⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954791890417⟩,⟨false,954949748281⟩⟩, [
        ⟨⟨false,950879636394⟩,⟨false,951041279131⟩⟩,
        ⟨⟨true,84705924783⟩,⟨true,84653741534⟩⟩, ⟨⟨false,7797468383⟩,⟨false,7807798047⟩⟩,
        ⟨⟨true,741885242⟩,⟨true,740224886⟩⟩, ⟨⟨false,72118463⟩,⟨false,72360569⟩⟩,
        ⟨⟨true,7215239⟩,⟨true,7181722⟩⟩, ⟨⟨false,728297⟩,⟨false,732820⟩⟩,
        ⟨⟨true,75591⟩,⟨true,74963⟩⟩, ⟨⟨false,7802⟩,⟨false,7910⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,954791890417⟩,⟨false,954949748281⟩⟩,
        ⟨⟨true,85077511828⟩,⟨true,85025012193⟩⟩, ⟨⟨false,7833644791⟩,⟨false,7844044101⟩⟩,
        ⟨⟨true,745499620⟩,⟨true,743827837⟩⟩, ⟨⟨false,72483885⟩,⟨false,72727671⟩⟩,
        ⟨⟨true,7253098⟩,⟨true,7219344⟩⟩, ⟨⟨false,732219⟩,⟨false,736773⟩⟩,
        ⟨⟨true,76006⟩,⟨true,75380⟩⟩, ⟨⟨false,7843⟩,⟨false,7956⟩⟩, ⟨⟨true,859⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1635820638496⟩,⟨false,1636025872811⟩⟩, [
        ⟨⟨false,1631475375841⟩,⟨false,1631684002182⟩⟩,
        ⟨⟨true,106173044224⟩,⟨true,106087870185⟩⟩, ⟨⟨false,8661626099⟩,⟨false,8675538306⟩⟩,
        ⟨⟨true,780842884⟩,⟨true,778906143⟩⟩, ⟨⟨false,73952394⟩,⟨false,74214658⟩⟩,
        ⟨⟨true,7306859⟩,⟨true,7271885⟩⟩, ⟨⟨false,732827⟩,⟨false,737486⟩⟩,
        ⟨⟨true,75855⟩,⟨true,75178⟩⟩, ⟨⟨false,7795⟩,⟨false,7951⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1635820638496⟩,⟨false,1636025872811⟩⟩,
        ⟨⟨true,106564089410⟩,⟨true,106478524858⟩⟩, ⟨⟨false,8698721686⟩,⟨false,8712710339⟩⟩,
        ⟨⟨true,784503002⟩,⟨true,782554306⟩⟩, ⟨⟨false,74320095⟩,⟨false,74584082⟩⟩,
        ⟨⟨true,7344840⟩,⟨true,7309625⟩⟩, ⟨⟨false,736756⟩,⟨false,741446⟩⟩,
        ⟨⟨true,76271⟩,⟨true,75595⟩⟩, ⟨⟨false,7836⟩,⟨false,7997⟩⟩, ⟨⟨true,891⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070827411360⟩,⟨false,2071074043470⟩⟩, [
        ⟨⟨false,2066268768293⟩,⟨false,2066518891209⟩⟩,
        ⟨⟨true,94685792425⟩,⟨true,94578454264⟩⟩, ⟨⟨false,9087409843⟩,⟨false,9102664444⟩⟩,
        ⟨⟨true,762777317⟩,⟨true,760736991⟩⟩, ⟨⟨false,74776915⟩,⟨false,75046759⟩⟩,
        ⟨⟨true,7267498⟩,⟨true,7231953⟩⟩, ⟨⟨false,734750⟩,⟨false,739482⟩⟩,
        ⟨⟨true,75777⟩,⟨true,75052⟩⟩, ⟨⟨false,7782⟩,⟨false,7986⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2070827411360⟩,⟨false,2071074043470⟩⟩,
        ⟨⟨true,95067756441⟩,⟨true,94960062845⟩⟩, ⟨⟨false,9124918869⟩,⟨false,9140251840⟩⟩,
        ⟨⟨true,766417679⟩,⟨true,764365238⟩⟩, ⟨⟨false,75145588⟩,⟨false,75417170⟩⟩,
        ⟨⟨true,7305430⟩,⟨true,7269646⟩⟩, ⟨⟨false,738681⟩,⟨false,743444⟩⟩,
        ⟨⟨true,76193⟩,⟨true,75469⟩⟩, ⟨⟨false,7823⟩,⟨false,8032⟩⟩, ⟨⟨true,907⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319655329730⟩,⟨false,2319961225777⟩⟩, [
        ⟨⟨false,2314168200984⟩,⟨false,2314478252854⟩⟩,
        ⟨⟨true,73673267448⟩,⟨true,73550752568⟩⟩, ⟨⟨false,10938748614⟩,⟨false,10955945395⟩⟩,
        ⟨⟨true,593700424⟩,⟨true,591415230⟩⟩, ⟨⟨false,90719049⟩,⟨false,91026041⟩⟩,
        ⟨⟨true,5721988⟩,⟨true,5681090⟩⟩, ⟨⟨false,888138⟩,⟨false,893633⟩⟩,
        ⟨⟨true,60265⟩,⟨true,59410⟩⟩, ⟨⟨false,9360⟩,⟨false,9618⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2319655329730⟩,⟨false,2319961225777⟩⟩,
        ⟨⟨true,73970421743⟩,⟨true,73847583880⟩⟩, ⟨⟨false,10984259573⟩,⟨false,11001530068⟩⟩,
        ⟨⟨true,596565151⟩,⟨true,594267025⟩⟩, ⟨⟨false,91164699⟩,⟨false,91473645⟩⟩,
        ⟨⟨true,5752126⟩,⟨true,5710957⟩⟩, ⟨⟨false,892870⟩,⟨false,898402⟩⟩,
        ⟨⟨true,60596⟩,⟨true,59742⟩⟩, ⟨⟨false,9411⟩,⟨false,9674⟩⟩, ⟨⟨true,764⟩,⟨true,569⟩⟩,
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
    ⟨true, ⟨⟨false,2001589673671⟩,⟨false,2002256230788⟩⟩, [
        ⟨⟨false,1992917928909⟩,⟨false,1993580098591⟩⟩,
        ⟨⟨true,182933486200⟩,⟨true,182755894701⟩⟩,
        ⟨⟨false,17290057018⟩,⟨false,17321812907⟩⟩, ⟨⟨true,1685461115⟩,⟨true,1680576516⟩⟩,
        ⟨⟨false,167131051⟩,⟨false,167828521⟩⟩, ⟨⟨true,17036702⟩,⟨true,16941160⟩⟩,
        ⟨⟨false,1744553⟩,⟨false,1757336⟩⟩, ⟨⟨true,183702⟩,⟨true,181992⟩⟩,
        ⟨⟨false,19179⟩,⟨false,19431⟩⟩, ⟨⟨true,2091⟩,⟨true,2023⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2001589673671⟩,⟨false,2002256230788⟩⟩,
        ⟨⟨true,183777771579⟩,⟨true,183598882743⟩⟩,
        ⟨⟨false,17373900892⟩,⟨false,17405887319⟩⟩, ⟨⟨true,1693996074⟩,⟨true,1689076282⟩⟩,
        ⟨⟨false,168006441⟩,⟨false,168708912⟩⟩, ⟨⟨true,17128721⟩,⟨true,17032503⟩⟩,
        ⟨⟨false,1754189⟩,⟨false,1767064⟩⟩, ⟨⟨true,184741⟩,⟨true,183022⟩⟩,
        ⟨⟨false,19287⟩,⟨false,19540⟩⟩, ⟨⟨true,2103⟩,⟨true,2035⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2890991194184⟩,⟨false,2891909306481⟩⟩, [
        ⟨⟨false,2881677404275⟩,⟨false,2882589990902⟩⟩,
        ⟨⟨true,213407492123⟩,⟨true,213164676385⟩⟩,
        ⟨⟨false,18571389618⟩,⟨false,18609494923⟩⟩, ⟨⟨true,1745042417⟩,⟨true,1739667945⟩⟩,
        ⟨⟨false,169997250⟩,⟨false,170730552⟩⟩, ⟨⟨true,17182866⟩,⟨true,17084753⟩⟩,
        ⟨⟨false,1751897⟩,⟨false,1764892⟩⟩, ⟨⟨true,184121⟩,⟨true,182357⟩⟩,
        ⟨⟨false,19180⟩,⟨false,19480⟩⟩, ⟨⟨true,2123⟩,⟨true,2007⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2890991194184⟩,⟨false,2891909306481⟩⟩,
        ⟨⟨true,214281536180⟩,⟨true,214037278315⟩⟩,
        ⟨⟨false,18656670224⟩,⟨false,18695018580⟩⟩, ⟨⟨true,1753650346⟩,⟨true,1748239717⟩⟩,
        ⟨⟨false,170876330⟩,⟨false,171614706⟩⟩, ⟨⟨true,17275082⟩,⟨true,17176287⟩⟩,
        ⟨⟨false,1761543⟩,⟨false,1774629⟩⟩, ⟨⟨true,185161⟩,⟨true,183387⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19589⟩⟩, ⟨⟨true,2135⟩,⟨true,2019⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3242034936323⟩,⟨false,3243072399400⟩⟩, [
        ⟨⟨false,3232571383075⟩,⟨false,3233603489656⟩⟩,
        ⟨⟨true,204992979033⟩,⟨true,204727740728⟩⟩,
        ⟨⟨false,18870106293⟩,⟨false,18909213993⟩⟩, ⟨⟨true,1732674187⟩,⟨true,1727234009⟩⟩,
        ⟨⟨false,170553290⟩,⟨false,171291415⟩⟩, ⟨⟨true,17156581⟩,⟨true,17058088⟩⟩,
        ⟨⟨false,1753166⟩,⟨false,1766225⟩⟩, ⟨⟨true,184075⟩,⟨true,182263⟩⟩,
        ⟨⟨false,19165⟩,⟨false,19513⟩⟩, ⟨⟨true,2139⟩,⟨true,1975⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3242034936323⟩,⟨false,3243072399400⟩⟩,
        ⟨⟨true,205860808888⟩,⟨true,205594149161⟩⟩,
        ⟨⟨false,18955666630⟩,⟨false,18995016694⟩⟩, ⟨⟨true,1741268913⟩,⟨true,1735792492⟩⟩,
        ⟨⟨false,171433017⟩,⟨false,172176221⟩⟩, ⟨⟨true,17248763⟩,⟨true,17149590⟩⟩,
        ⟨⟨false,1762814⟩,⟨false,1775964⟩⟩, ⟨⟨true,185115⟩,⟨true,183293⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19622⟩⟩, ⟨⟨true,2151⟩,⟨true,1987⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3365104764697⟩,⟨false,3366208964105⟩⟩, [
        ⟨⟨false,3355200533159⟩,⟨false,3356299763365⟩⟩,
        ⟨⟨true,194816566547⟩,⟨true,194543936998⟩⟩,
        ⟨⟨false,19748680546⟩,⟨false,19788908285⟩⟩, ⟨⟨true,1653864260⟩,⟨true,1648299181⟩⟩,
        ⟨⟨false,177874392⟩,⟨false,178627770⟩⟩, ⟨⟨true,16455176⟩,⟨true,16354518⟩⟩,
        ⟨⟨false,1822164⟩,⟨false,1835553⟩⟩, ⟨⟨true,177145⟩,⟨true,175261⟩⟩,
        ⟨⟨false,19855⟩,⟨false,20252⟩⟩, ⟨⟨true,2088⟩,⟨true,1875⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3365104764697⟩,⟨false,3366208964105⟩⟩,
        ⟨⟨true,195644869110⟩,⟨true,195370824442⟩⟩,
        ⟨⟨false,19837914153⟩,⟨false,19878383765⟩⟩, ⟨⟨true,1662106850⟩,⟨true,1656505567⟩⟩,
        ⟨⟨false,178788776⟩,⟨false,179547265⟩⟩, ⟨⟨true,16543872⟩,⟨true,16442524⟩⟩,
        ⟨⟨false,1832173⟩,⟨false,1845651⟩⟩, ⟨⟨true,178149⟩,⟨true,176256⟩⟩,
        ⟨⟨false,19966⟩,⟨false,20364⟩⟩, ⟨⟨true,2099⟩,⟨true,1887⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,867583393792⟩,⟨false,876173328384⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,867583393792⟩,⟨false,876173328384⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z77B1
