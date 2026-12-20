import Discharge.CalEarly.P2Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z18B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z18D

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

private def midA : Iv := ⟨⟨false,14611961108530⟩,⟨false,14614040856207⟩⟩
private def halfA : Iv := ⟨⟨false,3794874207504⟩,⟨false,3794922289221⟩⟩
private def midB : Iv := ⟨⟨false,22413531403992⟩,⟨false,22415727463575⟩⟩
private def halfB : Iv := ⟨⟨false,4006696087953⟩,⟨false,4006764318152⟩⟩
private def midDiff : Iv := ⟨⟨true,7801686607371⟩,⟨true,7801570295459⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885503078099⟩,⟨true,3885443562630⟩⟩,
    ⟨⟨false,129388766506⟩,⟨false,129389199603⟩⟩, ⟨⟨false,814940702⟩,⟨false,815038813⟩⟩,
    ⟨⟨true,15755653⟩,⟨true,15754619⟩⟩, ⟨⟨true,771163⟩,⟨true,771095⟩⟩,
    ⟨⟨false,15054⟩,⟨false,15059⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885441053096⟩,⟨false,3885505620133⟩⟩,
    ⟨⟨false,131925711620⟩,⟨false,131926711130⟩⟩, ⟨⟨false,1167657968⟩,⟨false,1167755871⟩⟩,
    ⟨⟨true,13628584⟩,⟨true,13628442⟩⟩, ⟨⟨true,1036327⟩,⟨true,1036229⟩⟩,
    ⟨⟨false,10991⟩,⟨false,10995⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1145088188257⟩,⟨false,1145411875716⟩⟩, [
        ⟨⟨false,1138944220771⟩,⟨false,1139271532798⟩⟩,
        ⟨⟨true,117806896410⟩,⟨true,117703200640⟩⟩,
        ⟨⟨false,12241191028⟩,⟨false,12259788474⟩⟩, ⟨⟨true,1283763199⟩,⟨true,1280942423⟩⟩,
        ⟨⟨false,134837573⟩,⟨false,135232625⟩⟩, ⟨⟨true,14327317⟩,⟨true,14274441⟩⟩,
        ⟨⟨false,1519330⟩,⟨false,1526234⟩⟩, ⟨⟨true,163438⟩,⟨true,162530⟩⟩,
        ⟨⟨false,17458⟩,⟨false,17602⟩⟩, ⟨⟨true,1922⟩,⟨true,1865⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1145088188257⟩,⟨false,1145411875716⟩⟩,
        ⟨⟨true,118449894841⟩,⟨true,118346136518⟩⟩,
        ⟨⟨false,12308871268⟩,⟨false,12327524669⟩⟩, ⟨⟨true,1290939773⟩,⟨true,1288107538⟩⟩,
        ⟨⟨false,135600239⟩,⟨false,135997130⟩⟩, ⟨⟨true,14409181⟩,⟨true,14356037⟩⟩,
        ⟨⟨false,1528107⟩,⟨false,1535039⟩⟩, ⟨⟨true,164389⟩,⟨true,163477⟩⟩,
        ⟨⟨false,17560⟩,⟨false,17703⟩⟩, ⟨⟨true,1935⟩,⟨true,1875⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1937285427630⟩,⟨false,1937782593878⟩⟩, [
        ⟨⟨false,1928911288906⟩,⟨false,1929414172999⟩⟩,
        ⟨⟨true,176778588504⟩,⟨true,176612940838⟩⟩,
        ⟨⟨false,16688501353⟩,⟨false,16715823441⟩⟩, ⟨⟨true,1624444486⟩,⟨true,1620621203⟩⟩,
        ⟨⟨false,161066507⟩,⟨false,161567022⟩⟩, ⟨⟨true,16383811⟩,⟨true,16320330⟩⟩,
        ⟨⟨false,1680387⟩,⟨false,1688351⟩⟩, ⟨⟨true,176342⟩,⟨true,175302⟩⟩,
        ⟨⟨false,18459⟩,⟨false,18660⟩⟩, ⟨⟨true,2030⟩,⟨true,1923⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1937285427630⟩,⟨false,1937782593878⟩⟩,
        ⟨⟨true,177591939158⟩,⟨true,177426217636⟩⟩,
        ⟨⟨false,16769335111⟩,⟨false,16796728194⟩⟩, ⟨⟨true,1632649435⟩,⟨true,1628812342⟩⟩,
        ⟨⟨false,161909951⟩,⟨false,162412595⟩⟩, ⟨⟨true,16472122⟩,⟨true,16408339⟩⟩,
        ⟨⟨false,1689677⟩,⟨false,1697674⟩⟩, ⟨⟨true,177333⟩,⟨true,176290⟩⟩,
        ⟨⟨false,18564⟩,⟨false,18761⟩⟩, ⟨⟨true,2044⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2469302452983⟩,⟨false,2469882550240⟩⟩, [
        ⟨⟨false,2460355537319⟩,⟨false,2460942254340⟩⟩,
        ⟨⟨true,201051433545⟩,⟨true,200848782192⟩⟩,
        ⟨⟨false,17830705183⟩,⟨false,17861540569⟩⟩, ⟨⟨true,1680124093⟩,⟨true,1676035238⟩⟩,
        ⟨⟨false,163822577⟩,⟨false,164341520⟩⟩, ⟨⟨true,16525025⟩,⟨true,16460287⟩⟩,
        ⟨⟨false,1687601⟩,⟨false,1695684⟩⟩, ⟨⟨true,176749⟩,⟨true,175659⟩⟩,
        ⟨⟨false,18459⟩,⟨false,18708⟩⟩, ⟨⟨true,2062⟩,⟨true,1907⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2469302452983⟩,⟨false,2469882550240⟩⟩,
        ⟨⟨true,201892578196⟩,⟨true,201689846898⟩⟩,
        ⟨⟨false,17912921009⟩,⟨false,17943830353⟩⟩, ⟨⟨true,1688399529⟩,⟨true,1684296569⟩⟩,
        ⟨⟨false,164669648⟩,⟨false,165190745⟩⟩, ⟨⟨true,16613525⟩,⟨true,16548490⟩⟩,
        ⟨⟨false,1696903⟩,⟨false,1705016⟩⟩, ⟨⟨true,177740⟩,⟨true,176648⟩⟩,
        ⟨⟨false,18564⟩,⟨false,18809⟩⟩, ⟨⟨true,2076⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2816131541982⟩,⟨false,2816744020105⟩⟩, [
        ⟨⟨false,2807125226934⟩,⟨false,2807744489690⟩⟩,
        ⟨⟨true,206775546295⟩,⟨true,206550510916⟩⟩,
        ⟨⟨false,17948856108⟩,⟨false,17980624273⟩⟩, ⟨⟨true,1682869915⟩,⟨true,1678747838⟩⟩,
        ⟨⟨false,163888469⟩,⟨false,164408587⟩⟩, ⟨⟨true,16526745⟩,⟨true,16461931⟩⟩,
        ⟨⟨false,1687624⟩,⟨false,1695755⟩⟩, ⟨⟨true,176781⟩,⟨true,175643⟩⟩,
        ⟨⟨false,18443⟩,⟨false,18740⟩⟩, ⟨⟨true,2094⟩,⟨true,1891⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2816131541982⟩,⟨false,2816744020105⟩⟩,
        ⟨⟨true,207618057232⟩,⟨true,207392938949⟩⟩,
        ⟨⟨false,18031105051⟩,⟨false,18062947429⟩⟩, ⟨⟨true,1691146199⟩,⟨true,1687009997⟩⟩,
        ⟨⟨false,164735559⟩,⟨false,165257836⟩⟩, ⟨⟨true,16615245⟩,⟨true,16550134⟩⟩,
        ⟨⟨false,1696926⟩,⟨false,1705087⟩⟩, ⟨⟨true,177772⟩,⟨true,176632⟩⟩,
        ⟨⟨false,18548⟩,⟨false,18841⟩⟩, ⟨⟨true,2108⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3035608522661⟩,⟨false,3036242313671⟩⟩, [
        ⟨⟨false,3026576115205⟩,⟨false,3027216808436⟩⟩,
        ⟨⟨true,203956923337⟩,⟨true,203717996705⟩⟩,
        ⟨⟨false,18000720790⟩,⟨false,18032881695⟩⟩, ⟨⟨true,1681780013⟩,⟨true,1677645296⟩⟩,
        ⟨⟨false,163913064⟩,⟨false,164433628⟩⟩, ⟨⟨true,16526182⟩,⟨true,16461314⟩⟩,
        ⟨⟨false,1687619⟩,⟨false,1695798⟩⟩, ⟨⟨true,176797⟩,⟨true,175611⟩⟩,
        ⟨⟨false,18427⟩,⟨false,18772⟩⟩, ⟨⟨true,2110⟩,⟨true,1859⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3035608522661⟩,⟨false,3036242313671⟩⟩,
        ⟨⟨true,204798884454⟩,⟨true,204559878200⟩⟩,
        ⟨⟨false,18082982115⟩,⟨false,18115217290⟩⟩, ⟨⟨true,1690056003⟩,⟨true,1685907158⟩⟩,
        ⟨⟨false,164760161⟩,⟨false,165282884⟩⟩, ⟨⟨true,16614682⟩,⟨true,16549516⟩⟩,
        ⟨⟨false,1696921⟩,⟨false,1705130⟩⟩, ⟨⟨true,177788⟩,⟨true,176600⟩⟩,
        ⟨⟨false,18532⟩,⟨false,18873⟩⟩, ⟨⟨true,2124⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3170425137708⟩,⟨false,3171082982666⟩⟩, [
        ⟨⟨false,3161266526005⟩,⟨false,3161931580139⟩⟩,
        ⟨⟨true,198249103281⟩,⟨true,198001295678⟩⟩,
        ⟨⟨false,18252348886⟩,⟨false,18285184458⟩⟩, ⟨⟨true,1670278621⟩,⟨true,1666097184⟩⟩,
        ⟨⟨false,164455850⟩,⟨false,164979572⟩⟩, ⟨⟨true,16499867⟩,⟨true,16434764⟩⟩,
        ⟨⟨false,1688907⟩,⟨false,1697138⟩⟩, ⟨⟨true,176755⟩,⟨true,175521⟩⟩,
        ⟨⟨false,18411⟩,⟨false,18804⟩⟩, ⟨⟨true,2126⟩,⟨true,1827⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3170425137708⟩,⟨false,3171082982666⟩⟩,
        ⟨⟨true,199085294652⟩,⟨true,198837415568⟩⟩,
        ⟨⟨false,18334882635⟩,⟨false,18367792320⟩⟩, ⟨⟨true,1678541401⟩,⟨true,1674345802⟩⟩,
        ⟨⟨false,165303603⟩,⟨false,165829487⟩⟩, ⟨⟨true,16588331⟩,⟨true,16522934⟩⟩,
        ⟨⟨false,1698209⟩,⟨false,1706473⟩⟩, ⟨⟨true,177746⟩,⟨true,176510⟩⟩,
        ⟨⟨false,18516⟩,⟨false,18905⟩⟩, ⟨⟨true,2140⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3250813900013⟩,⟨false,3251492733933⟩⟩, [
        ⟨⟨false,3241443411411⟩,⟨false,3242129751946⟩⟩,
        ⟨⟨true,192469309224⟩,⟨true,192215700309⟩⟩,
        ⟨⟨false,18674840079⟩,⟨false,18708427566⟩⟩, ⟨⟨true,1638969026⟩,⟨true,1634710615⟩⟩,
        ⟨⟨false,166806681⟩,⟨false,167338232⟩⟩, ⟨⟨true,16321158⟩,⟨true,16255251⟩⟩,
        ⟨⟨false,1702639⟩,⟨false,1710978⟩⟩, ⟨⟨true,175709⟩,⟨true,174421⟩⟩,
        ⟨⟨false,18471⟩,⟨false,18912⟩⟩, ⟨⟨true,2141⟩,⟨true,1794⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3250813900013⟩,⟨false,3251492733933⟩⟩,
        ⟨⟨true,193289799806⟩,⟨true,193036128107⟩⟩,
        ⟨⟨false,18758552926⟩,⟨false,18792214525⟩⟩, ⟨⟨true,1647142153⟩,⟨true,1642869511⟩⟩,
        ⟨⟨false,167661329⟩,⟨false,168195060⟩⟩, ⟨⟨true,16409087⟩,⟨true,16342883⟩⟩,
        ⟨⟨false,1711981⟩,⟨false,1720354⟩⟩, ⟨⟨true,176698⟩,⟨true,175407⟩⟩,
        ⟨⟨false,18576⟩,⟨false,19014⟩⟩, ⟨⟨true,2155⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3297345147767⟩,⟨false,3298040041017⟩⟩, [
        ⟨⟨false,3287731393004⟩,⟨false,3288434005892⟩⟩,
        ⟨⟨true,187749334535⟩,⟨true,187491895467⟩⟩,
        ⟨⟨false,19159512127⟩,⟨false,19193776635⟩⟩, ⟨⟨true,1588848126⟩,⟨true,1584493195⟩⟩,
        ⟨⟨false,172025925⟩,⟨false,172570127⟩⟩, ⟨⟨true,15774009⟩,⟨true,15706405⟩⟩,
        ⟨⟨false,1760366⟩,⟨false,1768948⟩⟩, ⟨⟨true,169598⟩,⟨true,168239⟩⟩,
        ⟨⟨false,19104⟩,⟨false,19595⟩⟩, ⟨⟨true,2094⟩,⟨true,1699⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3297345147767⟩,⟨false,3298040041017⟩⟩,
        ⟨⟨true,188544668929⟩,⟨true,188287173056⟩⟩,
        ⟨⟨false,19245844680⟩,⟨false,19280183945⟩⟩, ⟨⟨true,1596746575⟩,⟨true,1592377233⟩⟩,
        ⟨⟨false,172909563⟩,⟨false,173455981⟩⟩, ⟨⟨true,15858859⟩,⟨true,15790952⟩⟩,
        ⟨⟨false,1770035⟩,⟨false,1778653⟩⟩, ⟨⟨true,170555⟩,⟨true,169191⟩⟩,
        ⟨⟨false,19213⟩,⟨false,19702⟩⟩, ⟨⟨true,2108⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3064764727186⟩,⟨false,3066061413351⟩⟩, [
        ⟨⟨false,3047504521771⟩,⟨false,3048808679848⟩⟩,
        ⟨⟨true,323071358470⟩,⟨true,322714201688⟩⟩,
        ⟨⟨false,34381859087⟩,⟨false,34444759415⟩⟩, ⟨⟨true,3694124427⟩,⟨true,3684558070⟩⟩,
        ⟨⟨false,397082357⟩,⟨false,398435485⟩⟩, ⟨⟨true,43206344⟩,⟨true,43022866⟩⟩,
        ⟨⟨false,4685094⟩,⟨false,4709332⟩⟩, ⟨⟨true,515799⟩,⟨true,512626⟩⟩,
        ⟨⟨false,56328⟩,⟨false,56766⟩⟩, ⟨⟨true,6291⟩,⟨true,6201⟩⟩,
        ⟨⟨false,664⟩,⟨false,720⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3064764727186⟩,⟨false,3066061413351⟩⟩,
        ⟨⟨true,324921737836⟩,⟨true,324563961873⟩⟩,
        ⟨⟨false,34581212656⟩,⟨false,34644341112⟩⟩, ⟨⟨true,3715767673⟩,⟨true,3706158194⟩⟩,
        ⟨⟨false,399434642⟩,⟨false,400794574⟩⟩, ⟨⟨true,43464722⟩,⟨true,43280264⟩⟩,
        ⟨⟨false,4713386⟩,⟨false,4737758⟩⟩, ⟨⟨true,518935⟩,⟨true,515751⟩⟩,
        ⟨⟨false,56675⟩,⟨false,57111⟩⟩, ⟨⟨true,6328⟩,⟨true,6238⟩⟩,
        ⟨⟨false,669⟩,⟨false,724⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4678376931758⟩,⟨false,4680241669121⟩⟩, [
        ⟨⟨false,4656301245907⟩,⟨false,4658177176050⟩⟩,
        ⟨⟨true,446789028161⟩,⟨true,446271476407⟩⟩,
        ⟨⟨false,43982946665⟩,⟨false,44068116832⟩⟩, ⟨⟨true,4451024865⟩,⟨true,4438879518⟩⟩,
        ⟨⟨false,456956665⟩,⟨false,458585045⟩⟩, ⟨⟨true,48031984⟩,⟨true,47820396⟩⟩,
        ⟨⟨false,5072813⟩,⟨false,5099871⟩⟩, ⟨⟨true,547672⟩,⟨true,544191⟩⟩,
        ⟨⟨false,58899⟩,⟨false,59400⟩⟩, ⟨⟨true,6531⟩,⟨true,6391⟩⟩,
        ⟨⟨false,660⟩,⟨false,765⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4678376931758⟩,⟨false,4680241669121⟩⟩,
        ⟨⟨true,449017878246⟩,⟨true,448499580466⟩⟩,
        ⟨⟨false,44212332118⟩,⟨false,44297775893⟩⟩, ⟨⟨true,4475081199⟩,⟨true,4462886069⟩⟩,
        ⟨⟨false,459503439⟩,⟨false,461139422⟩⟩, ⟨⟨true,48306295⟩,⟨true,48093634⟩⟩,
        ⟨⟨false,5102402⟩,⟨false,5129606⟩⟩, ⟨⟨true,550915⟩,⟨true,547422⟩⟩,
        ⟨⟨false,59254⟩,⟨false,59756⟩⟩, ⟨⟨true,6568⟩,⟨true,6428⟩⟩,
        ⟨⟨false,665⟩,⟨false,769⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5500282427100⟩,⟨false,5502378706168⟩⟩, [
        ⟨⟨false,5477251276376⟩,⟨false,5479360066125⟩⟩,
        ⟨⟨true,485800106350⟩,⟨true,485211566302⟩⟩,
        ⟨⟨false,45887958048⟩,⟨false,45979857990⟩⟩, ⟨⟨true,4547281817⟩,⟨true,4534618954⟩⟩,
        ⟨⟨false,461879661⟩,⟨false,463544719⟩⟩, ⟨⟨true,48292538⟩,⟨true,48078426⟩⟩,
        ⟨⟨false,5086541⟩,⟨false,5113799⟩⟩, ⟨⟨true,548446⟩,⟨true,544911⟩⟩,
        ⟨⟨false,58919⟩,⟨false,59468⟩⟩, ⟨⟨true,6563⟩,⟨true,6375⟩⟩,
        ⟨⟨false,644⟩,⟨false,797⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5500282427100⟩,⟨false,5502378706168⟩⟩,
        ⟨⟨true,488077001119⟩,⟨true,487487688571⟩⟩,
        ⟨⟨false,46119812667⟩,⟨false,46211992668⟩⟩, ⟨⟨true,4571468203⟩,⟨true,4558754933⟩⟩,
        ⟨⟨false,464433326⟩,⟨false,466106039⟩⟩, ⟨⟨true,48567230⟩,⟨true,48352037⟩⟩,
        ⟨⟨false,5116149⟩,⟨false,5143553⟩⟩, ⟨⟨true,551691⟩,⟨true,548144⟩⟩,
        ⟨⟨false,59274⟩,⟨false,59824⟩⟩, ⟨⟨true,6600⟩,⟨true,6412⟩⟩,
        ⟨⟨false,649⟩,⟨false,801⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5905291914817⟩,⟨false,5907474105894⟩⟩, [
        ⟨⟨false,5882181688163⟩,⟨false,5884376592286⟩⟩,
        ⟨⟨true,493036577208⟩,⟨true,492416693062⟩⟩,
        ⟨⟨false,46045209902⟩,⟨false,46138457229⟩⟩, ⟨⟨true,4551099858⟩,⟨true,4538387190⟩⟩,
        ⟨⟨false,461974793⟩,⟨false,463641660⟩⟩, ⟨⟨true,48295104⟩,⟨true,48080893⟩⟩,
        ⟨⟨false,5086588⟩,⟨false,5113894⟩⟩, ⟨⟨true,548478⟩,⟨true,544895⟩⟩,
        ⟨⟨false,58903⟩,⟨false,59500⟩⟩, ⟨⟨true,6595⟩,⟨true,6359⟩⟩,
        ⟨⟨false,628⟩,⟨false,829⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5905291914817⟩,⟨false,5907474105894⟩⟩,
        ⟨⟨true,495315371306⟩,⟨true,494694709740⟩⟩,
        ⟨⟨false,46277112353⟩,⟨false,46370640127⟩⟩, ⟨⟨true,4575287513⟩,⟨true,4562524418⟩⟩,
        ⟨⟨false,464528493⟩,⟨false,466203014⟩⟩, ⟨⟨true,48569797⟩,⟨true,48354504⟩⟩,
        ⟨⟨false,5116196⟩,⟨false,5143648⟩⟩, ⟨⟨true,551723⟩,⟨true,548128⟩⟩,
        ⟨⟨false,59258⟩,⟨false,59856⟩⟩, ⟨⟨true,6632⟩,⟨true,6396⟩⟩,
        ⟨⟨false,633⟩,⟨false,833⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6098360995235⟩,⟨false,6100585332339⟩⟩, [
        ⟨⟨false,6075229567809⟩,⟨false,6077466734002⟩⟩,
        ⟨⟨true,490712029251⟩,⟨true,490078088845⟩⟩,
        ⟨⟨false,46087317868⟩,⟨false,46180910325⟩⟩, ⟨⟨true,4550221261⟩,⟨true,4537497894⟩⟩,
        ⟨⟨false,461994578⟩,⟨false,463661823⟩⟩, ⟨⟨true,48294656⟩,⟨true,48080392⟩⟩,
        ⟨⟨false,5086580⟩,⟨false,5113934⟩⟩, ⟨⟨true,548495⟩,⟨true,544864⟩⟩,
        ⟨⟨false,58887⟩,⟨false,59532⟩⟩, ⟨⟨true,6612⟩,⟨true,6328⟩⟩,
        ⟨⟨false,612⟩,⟨false,861⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6098360995235⟩,⟨false,6100585332339⟩⟩,
        ⟨⟨true,492990380004⟩,⟨true,492355664810⟩⟩,
        ⟨⟨false,46319230304⟩,⟨false,46413103214⟩⟩, ⟨⟨true,4574408681⟩,⟨true,4561634883⟩⟩,
        ⟨⟨false,464548283⟩,⟨false,466223182⟩⟩, ⟨⟨true,48569349⟩,⟨true,48354003⟩⟩,
        ⟨⟨false,5116188⟩,⟨false,5143688⟩⟩, ⟨⟨true,551740⟩,⟨true,548097⟩⟩,
        ⟨⟨false,59242⟩,⟨false,59888⟩⟩, ⟨⟨true,6649⟩,⟨true,6365⟩⟩,
        ⟨⟨false,617⟩,⟨false,865⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6187395772566⟩,⟨false,6189648770477⟩⟩, [
        ⟨⟨false,6164181492452⟩,⟨false,6166447550483⟩⟩,
        ⟨⟨true,486956795081⟩,⟨true,486316370672⟩⟩,
        ⟨⟨false,46252448572⟩,⟨false,46346549428⟩⟩, ⟨⟨true,4542676758⟩,⟨true,4529920988⟩⟩,
        ⟨⟨false,462351208⟩,⟨false,464020612⟩⟩, ⟨⟨true,48277304⟩,⟨true,48062870⟩⟩,
        ⟨⟨false,5087424⟩,⟨false,5114833⟩⟩, ⟨⟨true,548474⟩,⟨true,544794⟩⟩,
        ⟨⟨false,58871⟩,⟨false,59564⟩⟩, ⟨⟨true,6628⟩,⟨true,6296⟩⟩,
        ⟨⟨false,596⟩,⟨false,893⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6187395772566⟩,⟨false,6189648770477⟩⟩,
        ⟨⟨true,489231360844⟩,⟨true,488590166576⟩⟩,
        ⟨⟨false,46484540023⟩,⟨false,46578921227⟩⟩, ⟨⟨true,4566855460⟩,⟨true,4554049248⟩⟩,
        ⟨⟨false,464905346⟩,⟨false,466582408⟩⟩, ⟨⟨true,48551974⟩,⟨true,48336459⟩⟩,
        ⟨⟨false,5117033⟩,⟨false,5144589⟩⟩, ⟨⟨true,551718⟩,⟨true,548027⟩⟩,
        ⟨⟨false,59226⟩,⟨false,59920⟩⟩, ⟨⟨true,6665⟩,⟨true,6333⟩⟩,
        ⟨⟨false,601⟩,⟨false,897⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6227117368460⟩,⟨false,6229387344310⟩⟩, [
        ⟨⟨false,6203796730161⟩,⟨false,6206079928792⟩⟩,
        ⟨⟨true,484078749115⟩,⟨true,483435225078⟩⟩,
        ⟨⟨false,46464490918⟩,⟨false,46559012784⟩⟩, ⟨⟨true,4526832659⟩,⟨true,4514032692⟩⟩,
        ⟨⟨false,463551455⟩,⟨false,465225121⟩⟩, ⟨⟨true,48185203⟩,⟨true,47970319⟩⟩,
        ⟨⟨false,5094561⟩,⟨false,5122053⟩⟩, ⟨⟨true,547935⟩,⟨true,544205⟩⟩,
        ⟨⟨false,58891⟩,⟨false,59632⟩⟩, ⟨⟨true,6644⟩,⟨true,6264⟩⟩,
        ⟨⟨false,580⟩,⟨false,925⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6227117368460⟩,⟨false,6229387344310⟩⟩,
        ⟨⟨true,486345367839⟩,⟨true,485701078728⟩⟩,
        ⟨⟨false,46697184394⟩,⟨false,46791986730⟩⟩, ⟨⟨true,4550965147⟩,⟨true,4538114700⟩⟩,
        ⟨⟨false,466109186⟩,⟨false,467790516⟩⟩, ⟨⟨true,48459592⟩,⟨true,48243625⟩⟩,
        ⟨⟨false,5124194⟩,⟨false,5151832⟩⟩, ⟨⟨true,551178⟩,⟨true,547436⟩⟩,
        ⟨⟨false,59246⟩,⟨false,59988⟩⟩, ⟨⟨true,6681⟩,⟨true,6301⟩⟩,
        ⟨⟨false,585⟩,⟨false,929⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6244261427819⟩,⟨false,6246540573192⟩⟩, [
        ⟨⟨false,6220848746198⟩,⟨false,6223141196442⟩⟩,
        ⟨⟨true,482316750590⟩,⟨true,481671531210⟩⟩,
        ⟨⟨false,46647847007⟩,⟨false,46742648360⟩⟩, ⟨⟨true,4507616212⟩,⟨true,4494774804⟩⟩,
        ⟨⟨false,465579834⟩,⟨false,467259071⟩⟩, ⟨⟨true,47969599⟩,⟨true,47753981⟩⟩,
        ⟨⟨false,5117618⟩,⟨false,5145243⟩⟩, ⟨⟨true,545471⟩,⟨true,541685⟩⟩,
        ⟨⟨false,59138⟩,⟨false,59927⟩⟩, ⟨⟨true,6640⟩,⟨true,6212⟩⟩,
        ⟨⟨false,564⟩,⟨false,957⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6244261427819⟩,⟨false,6246540573192⟩⟩,
        ⟨⟨true,484573721921⟩,⟨true,483927740999⟩⟩,
        ⟨⟨false,46881558765⟩,⟨false,46976640977⟩⟩, ⟨⟨true,4531640447⟩,⟨true,4518748466⟩⟩,
        ⟨⟨false,468149152⟩,⟨false,469836068⟩⟩, ⟨⟨true,48242738⟩,⟨true,48026039⟩⟩,
        ⟨⟨false,5147384⟩,⟨false,5175156⟩⟩, ⟨⟨true,548700⟩,⟨true,544899⟩⟩,
        ⟨⟨false,59493⟩,⟨false,60284⟩⟩, ⟨⟨true,6677⟩,⟨true,6249⟩⟩,
        ⟨⟨false,569⟩,⟨false,961⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,718911448930⟩,⟨true,708339221740⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,718911448930⟩,⟨true,708339221740⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z18B0
