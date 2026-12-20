import Discharge.CalEarly.P2Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z32B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z32D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14670106745566⟩,⟨false,14672185768784⟩⟩
private def halfA : Iv := ⟨⟨false,3796199745808⟩,⟨false,3796247655333⟩⟩
private def midB : Iv := ⟨⟨false,22474896738226⟩,⟨false,22477091766009⟩⟩
private def halfB : Iv := ⟨⟨false,4008590246847⟩,⟨false,4008658341897⟩⟩
private def midDiff : Iv := ⟨⟨true,7804905997227⟩,⟨true,7804789992657⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887171142157⟩,⟨true,3887111480971⟩⟩,
    ⟨⟨false,129400416650⟩,⟨false,129400845794⟩⟩, ⟨⟨false,817686579⟩,⟨false,817784617⟩⟩,
    ⟨⟨true,15727006⟩,⟨true,15725978⟩⟩, ⟨⟨true,772942⟩,⟨true,772873⟩⟩,
    ⟨⟨false,15006⟩,⟨false,15012⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887110026853⟩,⟨false,3887172628756⟩⟩,
    ⟨⟨false,131953176977⟩,⟨false,131954172166⟩⟩, ⟨⟨false,1170390902⟩,⟨false,1170488738⟩⟩,
    ⟨⟨true,13624877⟩,⟨true,13624741⟩⟩, ⟨⟨true,1038910⟩,⟨true,1038812⟩⟩,
    ⟨⟨false,10969⟩,⟨false,10973⟩⟩, ⟨⟨false,1342⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1152992386387⟩,⟨false,1153318841696⟩⟩, [
        ⟨⟨false,1146804534111⟩,⟨false,1147134647752⟩⟩,
        ⟨⟨true,118634304955⟩,⟨true,118529642619⟩⟩,
        ⟨⟨false,12328589285⟩,⟨false,12347363071⟩⟩, ⟨⟨true,1293084680⟩,⟨true,1290236931⟩⟩,
        ⟨⟨false,135831343⟩,⟨false,136230192⟩⟩, ⟨⟨true,14434630⟩,⟨true,14381242⟩⟩,
        ⟨⟨false,1530869⟩,⟨false,1537832⟩⟩, ⟨⟨true,164697⟩,⟨true,163780⟩⟩,
        ⟨⟨false,17594⟩,⟨false,17739⟩⟩, ⟨⟨true,1939⟩,⟨true,1878⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1152992386387⟩,⟨false,1153318841696⟩⟩,
        ⟨⟨true,119281971090⟩,⟨true,119177245593⟩⟩,
        ⟨⟨false,12396768541⟩,⟨false,12415598815⟩⟩, ⟨⟨true,1300314992⟩,⟨true,1297455681⟩⟩,
        ⟨⟨false,136599803⟩,⟨false,137000510⟩⟩, ⟨⟨true,14517126⟩,⟨true,14463466⟩⟩,
        ⟨⟨false,1539707⟩,⟨false,1546709⟩⟩, ⟨⟨true,165657⟩,⟨true,164736⟩⟩,
        ⟨⟨false,17696⟩,⟨false,17842⟩⟩, ⟨⟨true,1949⟩,⟨true,1892⟩⟩,
        ⟨⟨false,183⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1949129217969⟩,⟨false,1949630415832⟩⟩, [
        ⟨⟨false,1940699408079⟩,⟨false,1941206372781⟩⟩,
        ⟨⟨true,177908593854⟩,⟨true,177741505794⟩⟩,
        ⟨⟨false,16799386863⟩,⟨false,16826952442⟩⟩, ⟨⟨true,1635618010⟩,⟨true,1631760000⟩⟩,
        ⟨⟨false,162206456⟩,⟨false,162711585⟩⟩, ⟨⟨true,16502891⟩,⟨true,16438820⟩⟩,
        ⟨⟨false,1692867⟩,⟨false,1700899⟩⟩, ⟨⟨true,177676⟩,⟨true,176629⟩⟩,
        ⟨⟨false,18603⟩,⟨false,18801⟩⟩, ⟨⟨true,2048⟩,⟨true,1936⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1949129217969⟩,⟨false,1949630415832⟩⟩,
        ⟨⟨true,178727537814⟩,⟨true,178560375188⟩⟩,
        ⟨⟨false,16880792990⟩,⟨false,16908430209⟩⟩, ⟨⟨true,1643882579⟩,⟨true,1640010641⟩⟩,
        ⟨⟨false,163056163⟩,⟨false,163563442⟩⟩, ⟨⟨true,16591872⟩,⟨true,16527494⟩⟩,
        ⟨⟨false,1702221⟩,⟨false,1710294⟩⟩, ⟨⟨true,178679⟩,⟨true,177627⟩⟩,
        ⟨⟨false,18706⟩,⟨false,18906⟩⟩, ⟨⟨true,2058⟩,⟨true,1951⟩⟩,
        ⟨⟨false,169⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2482756240951⟩,⟨false,2483340911930⟩⟩, [
        ⟨⟨false,2473751665967⟩,⟨false,2474343010680⟩⟩,
        ⟨⟨true,202260481933⟩,⟨true,202056173415⟩⟩,
        ⟨⟨false,17945549166⟩,⟨false,17976648434⟩⟩, ⟨⟨true,1691502217⟩,⟨true,1687377092⟩⟩,
        ⟨⟨false,164973135⟩,⟨false,165496798⟩⟩, ⟨⟨true,16644673⟩,⟨true,16579341⟩⟩,
        ⟨⟨false,1700114⟩,⟨false,1708261⟩⟩, ⟨⟨true,178084⟩,⟨true,176987⟩⟩,
        ⟨⟨false,18603⟩,⟨false,18849⟩⟩, ⟨⟨true,2080⟩,⟨true,1920⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2482756240951⟩,⟨false,2483340911930⟩⟩,
        ⟨⟨true,203107321886⟩,⟨true,202902932690⟩⟩,
        ⟨⟨false,18028342690⟩,⟨false,18059516572⟩⟩, ⟨⟨true,1699837556⟩,⟨true,1695698208⟩⟩,
        ⟨⟨false,165826484⟩,⟨false,166352325⟩⟩, ⟨⟨true,16733848⟩,⟨true,16668210⟩⟩,
        ⟨⟨false,1709477⟩,⟨false,1717665⟩⟩, ⟨⟨true,179089⟩,⟨true,177985⟩⟩,
        ⟨⟨false,18706⟩,⟨false,18954⟩⟩, ⟨⟨true,2090⟩,⟨true,1935⟩⟩,
        ⟨⟨false,153⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2829953826254⟩,⟨false,2830571116746⟩⟩, [
        ⟨⟨false,2820889739047⟩,⟨false,2821513868958⟩⟩,
        ⟨⟨true,207993654937⟩,⟨true,207766875367⟩⟩,
        ⟨⟨false,18063923164⟩,⟨false,18095958697⟩⟩, ⟨⟨true,1694253965⟩,⟨true,1690095488⟩⟩,
        ⟨⟨false,165039179⟩,⟨false,165564028⟩⟩, ⟨⟨true,16646397⟩,⟨true,16580987⟩⟩,
        ⟨⟨false,1700137⟩,⟨false,1708332⟩⟩, ⟨⟨true,178116⟩,⟨true,176971⟩⟩,
        ⟨⟨false,18587⟩,⟨false,18881⟩⟩, ⟨⟨true,2112⟩,⟨true,1904⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2829953826254⟩,⟨false,2830571116746⟩⟩,
        ⟨⟨true,208841864116⟩,⟨true,208615000892⟩⟩,
        ⟨⟨false,18146749894⟩,⟨false,18178860279⟩⟩, ⟨⟨true,1702590150⟩,⟨true,1698417440⟩⟩,
        ⟨⟨false,165892550⟩,⟨false,166419576⟩⟩, ⟨⟨true,16735573⟩,⟨true,16669857⟩⟩,
        ⟨⟨false,1709500⟩,⟨false,1717736⟩⟩, ⟨⟨true,179121⟩,⟨true,177969⟩⟩,
        ⟨⟨false,18690⟩,⟨false,18986⟩⟩, ⟨⟨true,2122⟩,⟨true,1919⟩⟩,
        ⟨⟨false,137⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3049229303404⟩,⟨false,3049868021072⟩⟩, [
        ⟨⟨false,3040139163565⟩,⟨false,3040784838512⟩⟩,
        ⟨⟨true,205178943843⟩,⟨true,204938249574⟩⟩,
        ⟨⟨false,18115707968⟩,⟨false,18148136371⟩⟩, ⟨⟨true,1693165841⟩,⟨true,1688994723⟩⟩,
        ⟨⟨false,165063733⟩,⟨false,165589030⟩⟩, ⟨⟨true,16645836⟩,⟨true,16580370⟩⟩,
        ⟨⟨false,1700132⟩,⟨false,1708375⟩⟩, ⟨⟨true,178132⟩,⟨true,176939⟩⟩,
        ⟨⟨false,18571⟩,⟨false,18913⟩⟩, ⟨⟨true,2128⟩,⟨true,1872⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3049229303404⟩,⟨false,3049868021072⟩⟩,
        ⟨⟨true,206026604091⟩,⟨true,205785829449⟩⟩,
        ⟨⟨false,18198547059⟩,⟨false,18231050368⟩⟩, ⟨⟨true,1701501732⟩,⟨true,1697316379⟩⟩,
        ⟨⟨false,165917110⟩,⟨false,166444584⟩⟩, ⟨⟨true,16735012⟩,⟨true,16669240⟩⟩,
        ⟨⟨false,1709495⟩,⟨false,1717779⟩⟩, ⟨⟨true,179137⟩,⟨true,177937⟩⟩,
        ⟨⟨false,18674⟩,⟨false,19018⟩⟩, ⟨⟨true,2138⟩,⟨true,1887⟩⟩,
        ⟨⟨false,121⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3183652869517⟩,⟨false,3184315659393⟩⟩, [
        ⟨⟨false,3174436908210⟩,⟨false,3175106962309⟩⟩,
        ⟨⟨true,199488148955⟩,⟨true,199238580062⟩⟩,
        ⟨⟨false,18366571087⟩,⟨false,18399673847⟩⟩, ⟨⟨true,1681699895⟩,⟨true,1677482122⟩⟩,
        ⟨⟨false,165604830⟩,⟨false,166133282⟩⟩, ⟨⟨true,16619600⟩,⟨true,16553902⟩⟩,
        ⟨⟨false,1701413⟩,⟨false,1709711⟩⟩, ⟨⟨true,178090⟩,⟨true,176849⟩⟩,
        ⟨⟨false,18555⟩,⟨false,18945⟩⟩, ⟨⟨true,2144⟩,⟨true,1840⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3183652869517⟩,⟨false,3184315659393⟩⟩,
        ⟨⟨true,200330057215⟩,⟨true,200080416081⟩⟩,
        ⟨⟨false,18449681758⟩,⟨false,18482859268⟩⟩, ⟨⟨true,1690022623⟩,⟨true,1685790575⟩⟩,
        ⟨⟨false,166458864⟩,⟨false,166989489⟩⟩, ⟨⟨true,16708745⟩,⟨true,16642740⟩⟩,
        ⟨⟨false,1710778⟩,⟨false,1719119⟩⟩, ⟨⟨true,179095⟩,⟨true,177847⟩⟩,
        ⟨⟨false,18658⟩,⟨false,19050⟩⟩, ⟨⟨true,2154⟩,⟨true,1855⟩⟩,
        ⟨⟨false,105⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3263645365279⟩,⟨false,3264329096893⟩⟩, [
        ⟨⟨false,3254218564835⟩,⟨false,3254909857509⟩⟩,
        ⟨⟨true,193736770712⟩,⟨true,193481419245⟩⟩,
        ⟨⟨false,18786991220⟩,⟨false,18820843897⟩⟩, ⟨⟨true,1650543229⟩,⟨true,1646248679⟩⟩,
        ⟨⟨false,167944232⟩,⟨false,168480490⟩⟩, ⟨⟨true,16441752⟩,⟨true,16375256⟩⟩,
        ⟨⟨false,1715075⟩,⟨false,1723484⟩⟩, ⟨⟨true,177050⟩,⟨true,175756⟩⟩,
        ⟨⟨false,18615⟩,⟨false,19053⟩⟩, ⟨⟨true,2159⟩,⟨true,1807⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3263645365279⟩,⟨false,3264329096893⟩⟩,
        ⟨⟨true,194563054818⟩,⟨true,194307639781⟩⟩,
        ⟨⟨false,18871275259⟩,⟨false,18905202687⟩⟩, ⟨⟨true,1658776731⟩,⟨true,1654467844⟩⟩,
        ⟨⟨false,168805128⟩,⟨false,169343575⟩⟩, ⟨⟨true,16530369⟩,⟨true,16463558⟩⟩,
        ⟨⟨false,1724485⟩,⟨false,1732934⟩⟩, ⟨⟨true,178051⟩,⟨true,176750⟩⟩,
        ⟨⟨false,18718⟩,⟨false,19158⟩⟩, ⟨⟨true,2169⟩,⟨true,1822⟩⟩, ⟨⟨false,89⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3309852763838⟩,⟨false,3310552477538⟩⟩, [
        ⟨⟨false,3300184364164⟩,⟨false,3300891851101⟩⟩,
        ⟨⟨true,189049400623⟩,⟨true,188790240665⟩⟩,
        ⟨⟨false,19268340780⟩,⟨false,19302867066⟩⟩, ⟨⟨true,1600763222⟩,⟨true,1596372598⟩⟩,
        ⟨⟨false,173128267⟩,⟨false,173677119⟩⟩, ⟨⟨true,15898261⟩,⟨true,15830078⟩⟩,
        ⟨⟨false,1772420⟩,⟨false,1781069⟩⟩, ⟨⟨true,170982⟩,⟨true,169614⟩⟩,
        ⟨⟨false,19243⟩,⟨false,19732⟩⟩, ⟨⟨true,2112⟩,⟨true,1712⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3309852763838⟩,⟨false,3310552477538⟩⟩,
        ⟨⟨true,189850699564⟩,⟨true,189591482003⟩⟩,
        ⟨⟨false,19355226857⟩,⟨false,19389828543⟩⟩, ⟨⟨true,1608723884⟩,⟨true,1604318744⟩⟩,
        ⟨⟨false,174017962⟩,⟨false,174569036⟩⟩, ⟨⟨true,15983819⟩,⟨true,15915316⟩⟩,
        ⟨⟨false,1782156⟩,⟨false,1790847⟩⟩, ⟨⟨true,171948⟩,⟨true,170572⟩⟩,
        ⟨⟨false,19350⟩,⟨false,19841⟩⟩, ⟨⟨true,2122⟩,⟨true,1727⟩⟩, ⟨⟨false,74⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3090229122582⟩,⟨false,3091539665994⟩⟩, [
        ⟨⟨false,3072817272395⟩,⟨false,3074134736029⟩⟩,
        ⟨⟨true,325832799061⟩,⟨true,325477738804⟩⟩,
        ⟨⟨false,34685057491⟩,⟨false,34747392096⟩⟩, ⟨⟨true,3727453995⟩,⟨true,3717981562⟩⟩,
        ⟨⟨false,400783672⟩,⟨false,402123461⟩⟩, ⟨⟨true,43616257⟩,⟨true,43434536⟩⟩,
        ⟨⟨false,4731071⟩,⟨false,4755087⟩⟩, ⟨⟨true,520920⟩,⟨true,517783⟩⟩,
        ⟨⟨false,56909⟩,⟨false,57339⟩⟩, ⟨⟨true,6357⟩,⟨true,6264⟩⟩,
        ⟨⟨false,672⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3090229122582⟩,⟨false,3091539665994⟩⟩,
        ⟨⟨true,327699938544⟩,⟨true,327344218388⟩⟩,
        ⟨⟨false,34886262840⟩,⟨false,34948828165⟩⟩, ⟨⟨true,3749303336⟩,⟨true,3739787675⟩⟩,
        ⟨⟨false,403158963⟩,⟨false,404505552⟩⟩, ⟨⟨true,43877213⟩,⟨true,43694511⟩⟩,
        ⟨⟨false,4759653⟩,⟨false,4783804⟩⟩, ⟨⟨true,524098⟩,⟨true,520937⟩⟩,
        ⟨⟨false,57258⟩,⟨false,57691⟩⟩, ⟨⟨true,6393⟩,⟨true,6303⟩⟩,
        ⟨⟨false,677⟩,⟨false,732⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4713536658809⟩,⟨false,4715420376107⟩⟩, [
        ⟨⟨false,4691277770419⟩,⟨false,4693171918758⟩⟩,
        ⟨⟨true,450327831181⟩,⟨true,449814105051⟩⟩,
        ⟨⟨false,44349505069⟩,⟨false,44433826374⟩⟩, ⟨⟨true,4489517110⟩,⟨true,4477498460⟩⟩,
        ⟨⟨false,461087294⟩,⟨false,462698988⟩⟩, ⟨⟨true,48477307⟩,⟨true,48267794⟩⟩,
        ⟨⟨false,5121781⟩,⟨false,5148589⟩⟩, ⟨⟨true,553040⟩,⟨true,549600⟩⟩,
        ⟨⟨false,59501⟩,⟨false,59994⟩⟩, ⟨⟨true,6598⟩,⟨true,6455⟩⟩,
        ⟨⟨false,668⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4713536658809⟩,⟨false,4715420376107⟩⟩,
        ⟨⟨true,452576040658⟩,⟨true,452061517232⟩⟩,
        ⟨⟨false,44580956288⟩,⟨false,44665554207⟩⟩, ⟨⟨true,4513797354⟩,⟨true,4501728817⟩⟩,
        ⟨⟨false,463658566⟩,⟨false,465277858⟩⟩, ⟨⟨true,48754319⟩,⟨true,48543734⟩⟩,
        ⟨⟨false,5151675⟩,⟨false,5178624⟩⟩, ⟨⟨true,556329⟩,⟨true,552861⟩⟩,
        ⟨⟨false,59859⟩,⟨false,60357⟩⟩, ⟨⟨true,6636⟩,⟨true,6494⟩⟩,
        ⟨⟨false,673⟩,⟨false,777⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5538468459980⟩,⟨false,5540585487061⟩⟩, [
        ⟨⟨false,5515249949702⟩,⟨false,5517378658277⟩⟩,
        ⟨⟨true,489495932501⟩,⟨true,488912345680⟩⟩,
        ⟨⟨false,46262945033⟩,⟨false,46353889450⟩⟩, ⟨⟨true,4586223150⟩,⟨true,4573694585⟩⟩,
        ⟨⟨false,466035397⟩,⟨false,467683277⟩⟩, ⟨⟨true,48739232⟩,⟨true,48527220⟩⟩,
        ⟨⟨false,5135586⟩,⟨false,5162591⟩⟩, ⟨⟨true,553819⟩,⟨true,550324⟩⟩,
        ⟨⟨false,59521⟩,⟨false,60062⟩⟩, ⟨⟨true,6630⟩,⟨true,6439⟩⟩,
        ⟨⟨false,652⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5538468459980⟩,⟨false,5540585487061⟩⟩,
        ⟨⟨true,491792414289⟩,⟨true,491208001686⟩⟩,
        ⟨⟨false,46496877833⟩,⟨false,46588105360⟩⟩, ⟨⟨true,4610634131⟩,⟨true,4598055066⟩⟩,
        ⟨⟨false,468613599⟩,⟨false,470269130⟩⟩, ⟨⟨true,49016620⟩,⟨true,48803535⟩⟩,
        ⟨⟨false,5165499⟩,⟨false,5192647⟩⟩, ⟨⟨true,557109⟩,⟨true,553588⟩⟩,
        ⟨⟨false,59879⟩,⟨false,60425⟩⟩, ⟨⟨true,6668⟩,⟨true,6478⟩⟩,
        ⟨⟨false,657⟩,⟨false,809⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5944016510256⟩,⟨false,5946220037257⟩⟩, [
        ⟨⟨false,5920718737982⟩,⟨false,5922934135935⟩⟩,
        ⟨⟨true,496746401612⟩,⟨true,496132123895⟩⟩,
        ⟨⟨false,46420592985⟩,⟨false,46512862509⟩⟩, ⟨⟨true,4590051536⟩,⟨true,4577473866⟩⟩,
        ⟨⟨false,466130845⟩,⟨false,467780510⟩⟩, ⟨⟨true,48741808⟩,⟨true,48529696⟩⟩,
        ⟨⟨false,5135633⟩,⟨false,5162686⟩⟩, ⟨⟨true,553851⟩,⟨true,550308⟩⟩,
        ⟨⟨false,59505⟩,⟨false,60094⟩⟩, ⟨⟨true,6662⟩,⟨true,6423⟩⟩,
        ⟨⟨false,636⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5944016510256⟩,⟨false,5946220037257⟩⟩,
        ⟨⟨true,499044788160⟩,⟨true,498429679582⟩⟩,
        ⟨⟨false,46654573768⟩,⟨false,46747126793⟩⟩, ⟨⟨true,4614463788⟩,⟨true,4601835600⟩⟩,
        ⟨⟨false,468709078⟩,⟨false,470366396⟩⟩, ⟨⟨true,49019196⟩,⟨true,48806011⟩⟩,
        ⟨⟨false,5165546⟩,⟨false,5192742⟩⟩, ⟨⟨true,557141⟩,⟨true,553572⟩⟩,
        ⟨⟨false,59863⟩,⟨false,60457⟩⟩, ⟨⟨true,6700⟩,⟨true,6462⟩⟩,
        ⟨⟨false,641⟩,⟨false,841⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6136883207933⟩,⟨false,6139129068877⟩⟩, [
        ⟨⟨false,6113564270373⟩,⟨false,6115822114035⟩⟩,
        ⟨⟨true,494425193990⟩,⟨true,493797211879⟩⟩,
        ⟨⟨false,46462638676⟩,⟨false,46555244520⟩⟩, ⟨⟨true,4589174208⟩,⟨true,4576586082⟩⟩,
        ⟨⟨false,466150605⟩,⟨false,467800639⟩⟩, ⟨⟨true,48741360⟩,⟨true,48529196⟩⟩,
        ⟨⟨false,5135625⟩,⟨false,5162726⟩⟩, ⟨⟨true,553868⟩,⟨true,550277⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60126⟩⟩, ⟨⟨true,6679⟩,⟨true,6392⟩⟩,
        ⟨⟨false,620⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6136883207933⟩,⟨false,6139129068877⟩⟩,
        ⟨⟨true,496723137908⟩,⟨true,496094327531⟩⟩,
        ⟨⟨false,46696629426⟩,⟨false,46789518776⟩⟩, ⟨⟨true,4613586225⟩,⟨true,4600947577⟩⟩,
        ⟨⟨false,468728843⟩,⟨false,470386530⟩⟩, ⟨⟨true,49018748⟩,⟨true,48805511⟩⟩,
        ⟨⟨false,5165538⟩,⟨false,5192782⟩⟩, ⟨⟨true,557158⟩,⟨true,553541⟩⟩,
        ⟨⟨false,59847⟩,⟨false,60489⟩⟩, ⟨⟨true,6717⟩,⟨true,6431⟩⟩,
        ⟨⟨false,625⟩,⟨false,873⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6225610660018⟩,⟨false,6227885196717⟩⟩, [
        ⟨⟨false,6202209153861⟩,⟨false,6204495896923⟩⟩,
        ⟨⟨true,490682740569⟩,⟨true,490048455348⟩⟩,
        ⟨⟨false,46627216361⟩,⟨false,46720315646⟩⟩, ⟨⟨true,4581654455⟩,⟨true,4569034922⟩⟩,
        ⟨⟨false,466506093⟩,⟨false,468158226⟩⟩, ⟨⟨true,48724062⟩,⟨true,48511735⟩⟩,
        ⟨⟨false,5136468⟩,⟨false,5163623⟩⟩, ⟨⟨true,553848⟩,⟨true,550207⟩⟩,
        ⟨⟨false,59473⟩,⟨false,60158⟩⟩, ⟨⟨true,6695⟩,⟨true,6360⟩⟩,
        ⟨⟨false,604⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6225610660018⟩,⟨false,6227885196717⟩⟩,
        ⟨⟨true,492976912213⟩,⟨true,492341803483⟩⟩,
        ⟨⟨false,46861385533⟩,⟨false,46954768229⟩⟩, ⟨⟨true,4606057780⟩,⟨true,4593387719⟩⟩,
        ⟨⟨false,469084766⟩,⟨false,470744552⟩⟩, ⟨⟨true,49001428⟩,⟨true,48788026⟩⟩,
        ⟨⟨false,5166382⟩,⟨false,5193680⟩⟩, ⟨⟨true,557138⟩,⟨true,553471⟩⟩,
        ⟨⟨false,59831⟩,⟨false,60521⟩⟩, ⟨⟨true,6733⟩,⟨true,6399⟩⟩,
        ⟨⟨false,609⟩,⟨false,905⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6265098672033⟩,⟨false,6267390140668⟩⟩, [
        ⟨⟨false,6241591410980⟩,⟨false,6243895242594⟩⟩,
        ⟨⟨true,487821250986⟩,⟨true,487183955014⟩⟩,
        ⟨⟨false,46838066123⟩,⟨false,46931573769⟩⟩, ⟨⟨true,4565897403⟩,⟨true,4553235044⟩⟩,
        ⟨⟨false,467699907⟩,⟨false,469356166⟩⟩, ⟨⟨true,48632440⟩,⟨true,48419677⟩⟩,
        ⟨⟨false,5143567⟩,⟨false,5170806⟩⟩, ⟨⟨true,553310⟩,⟨true,549620⟩⟩,
        ⟨⟨false,59493⟩,⟨false,60226⟩⟩, ⟨⟨true,6711⟩,⟨true,6328⟩⟩,
        ⟨⟨false,588⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6265098672033⟩,⟨false,6267390140668⟩⟩,
        ⟨⟨true,490107519632⟩,⟨true,489469404715⟩⟩,
        ⟨⟨false,47072834069⟩,⟨false,47166625245⟩⟩, ⟨⟨true,4590254762⟩,⟨true,4577541833⟩⟩,
        ⟨⟨false,470282153⟩,⟨false,471946072⟩⟩, ⟨⟨true,48909527⟩,⟨true,48695688⟩⟩,
        ⟨⟨false,5173508⟩,⟨false,5200886⟩⟩, ⟨⟨true,556599⟩,⟨true,552884⟩⟩,
        ⟨⟨false,59851⟩,⟨false,60589⟩⟩, ⟨⟨true,6749⟩,⟨true,6367⟩⟩,
        ⟨⟨false,593⟩,⟨false,937⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6282099846374⟩,⟨false,6284400432649⟩⟩, [
        ⟨⟨false,6258501281781⟩,⟨false,6260814309292⟩⟩,
        ⟨⟨true,486073647939⟩,⟨true,485434699537⟩⟩,
        ⟨⟨false,47019954708⟩,⟨false,47113733224⟩⟩, ⟨⟨true,4546831565⟩,⟨true,4534129076⟩⟩,
        ⟨⟨false,469712728⟩,⟨false,471374376⟩⟩, ⟨⟨true,48418452⟩,⟨true,48204980⟩⟩,
        ⟨⟨false,5166453⟩,⟨false,5193822⟩⟩, ⟨⟨true,550864⟩,⟨true,547119⟩⟩,
        ⟨⟨false,59740⟩,⟨false,60521⟩⟩, ⟨⟨true,6707⟩,⟨true,6276⟩⟩,
        ⟨⟨false,572⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6282099846374⟩,⟨false,6284400432649⟩⟩,
        ⟨⟨true,488350345121⟩,⟨true,487710581117⟩⟩,
        ⟨⟨false,47255733097⟩,⟨false,47349795518⟩⟩, ⟨⟨true,4571081490⟩,⟨true,4558328336⟩⟩,
        ⟨⟨false,472306475⟩,⟨false,473975800⟩⟩, ⟨⟨true,48694299⟩,⟨true,48479748⟩⟩,
        ⟨⟨false,5196527⟩,⟨false,5224037⟩⟩, ⟨⟨true,554140⟩,⟨true,550365⟩⟩,
        ⟨⟨false,60098⟩,⟨false,60884⟩⟩, ⟨⟨true,6745⟩,⟨true,6315⟩⟩,
        ⟨⟨false,577⟩,⟨false,969⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,422889087606⟩,⟨true,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,422889087606⟩,⟨true,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z32B0
