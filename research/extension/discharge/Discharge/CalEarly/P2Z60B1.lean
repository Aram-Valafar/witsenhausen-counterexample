import Discharge.CalEarly.P2Z60D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z60B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z60D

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

private def midA : Iv := ⟨⟨false,14788536887473⟩,⟨false,14790615341554⟩⟩
private def halfA : Iv := ⟨⟨false,3798912962953⟩,⟨false,3798960737248⟩⟩
private def midB : Iv := ⟨⟨false,22599907690460⟩,⟨false,22602101907807⟩⟩
private def halfB : Iv := ⟨⟨false,4012457840030⟩,⟨false,4012525829009⟩⟩
private def midDiff : Iv := ⟨⟨true,7811486566254⟩,⟨true,7811370802984⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890579839418⟩,⟨true,3890518960162⟩⟩,
    ⟨⟨false,129424470874⟩,⟨false,129424896914⟩⟩, ⟨⟨false,823270087⟩,⟨false,823368068⟩⟩,
    ⟨⟨true,15669218⟩,⟨true,15668195⟩⟩, ⟨⟨true,776556⟩,⟨true,776487⟩⟩,
    ⟨⟨false,14909⟩,⟨false,14915⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890519438693⟩,⟨false,3890579393355⟩⟩,
    ⟨⟨false,132009460064⟩,⟨false,132010451859⟩⟩, ⟨⟨false,1175960058⟩,⟨false,1176057840⟩⟩,
    ⟨⟨true,13617865⟩,⟨true,13617733⟩⟩, ⟨⟨true,1044205⟩,⟨true,1044107⟩⟩,
    ⟨⟨false,10924⟩,⟨false,10928⟩⟩, ⟨⟨false,1354⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1169283071776⟩,⟨false,1169615476935⟩⟩, [
        ⟨⟨false,1162998100169⟩,⟨false,1163334334636⟩⟩,
        ⟨⟨true,120403448571⟩,⟨true,120295756914⟩⟩,
        ⟨⟨false,12521779652⟩,⟨false,12541135791⟩⟩, ⟨⟨true,1314374422⟩,⟨true,1311435755⟩⟩,
        ⟨⟨false,138164979⟩,⟨false,138576776⟩⟩, ⟨⟨true,14694109⟩,⟨true,14638966⟩⟩,
        ⟨⟨false,1559420⟩,⟨false,1566616⟩⟩, ⟨⟨true,167901⟩,⟨true,166957⟩⟩,
        ⟨⟨false,17946⟩,⟨false,18096⟩⟩, ⟨⟨true,1977⟩,⟨true,1921⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1169283071776⟩,⟨false,1169615476935⟩⟩,
        ⟨⟨true,121061767343⟩,⟨true,120954016292⟩⟩,
        ⟨⟨false,12591131953⟩,⟨false,12610545777⟩⟩, ⟨⟨true,1321734590⟩,⟨true,1318784050⟩⟩,
        ⟨⟨false,138947788⟩,⟨false,139361501⟩⟩, ⟨⟨true,14778207⟩,⟨true,14722783⟩⟩,
        ⟨⟨false,1568440⟩,⟨false,1575673⟩⟩, ⟨⟨true,168879⟩,⟨true,167931⟩⟩,
        ⟨⟨false,18054⟩,⟨false,18202⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1973516212120⟩,⟨false,1974026080374⟩⟩, [
        ⟨⟨false,1964961748922⟩,⟨false,1965477637763⟩⟩,
        ⟨⟨true,180343713782⟩,⟨true,180171923606⟩⟩,
        ⟨⟨false,17047344575⟩,⟨false,17075739482⟩⟩, ⟨⟨true,1661464173⟩,⟨true,1657486315⟩⟩,
        ⟨⟨false,164915684⟩,⟨false,165436846⟩⟩, ⟨⟨true,16793968⟩,⟨true,16727821⟩⟩,
        ⟨⟨false,1724031⟩,⟨false,1732330⟩⟩, ⟨⟨true,181104⟩,⟨true,180028⟩⟩,
        ⟨⟨false,18973⟩,⟨false,19177⟩⟩, ⟨⟨true,2086⟩,⟨true,1981⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1973516212120⟩,⟨false,1974026080374⟩⟩,
        ⟨⟨true,181175584442⟩,⟨true,181003725149⟩⟩,
        ⟨⟨false,17130112512⟩,⟨false,17158580518⟩⟩, ⟨⟨true,1669874371⟩,⟨true,1665882216⟩⟩,
        ⟨⟨false,165781060⟩,⟨false,166304433⟩⟩, ⟨⟨true,16884659⟩,⟨true,16818201⟩⟩,
        ⟨⟨false,1733580⟩,⟨false,1741916⟩⟩, ⟨⟨true,182125⟩,⟨true,181040⟩⟩,
        ⟨⟨false,19082⟩,⟨false,19286⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2510442501168⟩,⟨false,2511037005248⟩⟩, [
        ⟨⟨false,2501307846831⟩,⟨false,2501909310277⟩⟩,
        ⟨⟨true,204887088431⟩,⟨true,204677174457⟩⟩,
        ⟨⟨false,18204274883⟩,⟨false,18236290807⟩⟩, ⟨⟨true,1717959265⟩,⟨true,1713707619⟩⟩,
        ⟨⟨false,167716288⟩,⟨false,168256453⟩⟩, ⟨⟨true,16937695⟩,⟨true,16870253⟩⟩,
        ⟨⟨false,1731386⟩,⟨false,1739802⟩⟩, ⟨⟨true,181519⟩,⟨true,180392⟩⟩,
        ⟨⟨false,18973⟩,⟨false,19225⟩⟩, ⟨⟨true,2118⟩,⟨true,1965⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2510442501168⟩,⟨false,2511037005248⟩⟩,
        ⟨⟨true,205747158873⟩,⟨true,205537170116⟩⟩,
        ⟨⟨false,18288447290⟩,⟨false,18320539326⟩⟩, ⟨⟨true,1726441202⟩,⟨true,1722174954⟩⟩,
        ⟨⟨false,168585358⟩,⟨false,169127765⟩⟩, ⟨⟨true,17028580⟩,⟨true,16960827⟩⟩,
        ⟨⟨false,1740944⟩,⟨false,1749399⟩⟩, ⟨⟨true,182540⟩,⟨true,181405⟩⟩,
        ⟨⟨false,19082⟩,⟨false,19334⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2858393216336⟩,⟨false,2859020841142⟩⟩, [
        ⟨⟨false,2849198502500⟩,⟨false,2849833259711⟩⟩,
        ⟨⟨true,210657900028⟩,⟨true,210425043169⟩⟩,
        ⟨⟨false,18323726230⟩,⟨false,18356697665⟩⟩, ⟨⟨true,1720742935⟩,⟨true,1716457225⟩⟩,
        ⟨⟨false,167783245⟩,⟨false,168324618⟩⟩, ⟨⟨true,16939448⟩,⟨true,16871925⟩⟩,
        ⟨⟨false,1731409⟩,⟨false,1739874⟩⟩, ⟨⟨true,181551⟩,⟨true,180376⟩⟩,
        ⟨⟨false,18957⟩,⟨false,19257⟩⟩, ⟨⟨true,2150⟩,⟨true,1949⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2858393216336⟩,⟨false,2859020841142⟩⟩,
        ⟨⟨true,211519355461⟩,⟨true,211286420883⟩⟩,
        ⟨⟨false,18407932299⟩,⟨false,18440980091⟩⟩, ⟨⟨true,1729225732⟩,⟨true,1724925409⟩⟩,
        ⟨⟨false,168652338⟩,⟨false,169195951⟩⟩, ⟨⟨true,17030333⟩,⟨true,16962500⟩⟩,
        ⟨⟨false,1740967⟩,⟨false,1749471⟩⟩, ⟨⟨true,182572⟩,⟨true,181389⟩⟩,
        ⟨⟨false,19066⟩,⟨false,19366⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3077258490833⟩,⟨false,3077907782666⟩⟩, [
        ⟨⟨false,3068037957384⟩,⟨false,3068694501660⟩⟩,
        ⟨⟨true,207863159855⟩,⟨true,207616156705⟩⟩,
        ⟨⟨false,18375040975⟩,⟨false,18408409123⟩⟩, ⟨⟨true,1719666895⟩,⟨true,1715368484⟩⟩,
        ⟨⟨false,167807478⟩,⟨false,168349297⟩⟩, ⟨⟨true,16938894⟩,⟨true,16871316⟩⟩,
        ⟨⟨false,1731403⟩,⟨false,1739917⟩⟩, ⟨⟨true,181567⟩,⟨true,180344⟩⟩,
        ⟨⟨false,18941⟩,⟨false,19289⟩⟩, ⟨⟨true,2166⟩,⟨true,1917⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3077258490833⟩,⟨false,3077907782666⟩⟩,
        ⟨⟨true,208724072379⟩,⟨true,208476994801⟩⟩,
        ⟨⟨false,18459259243⟩,⟨false,18492703812⟩⟩, ⟨⟨true,1728149405⟩,⟨true,1723836377⟩⟩,
        ⟨⟨false,168676578⟩,⟨false,169220637⟩⟩, ⟨⟨true,17029779⟩,⟨true,16961891⟩⟩,
        ⟨⟨false,1740961⟩,⟨false,1749514⟩⟩, ⟨⟨true,182588⟩,⟨true,181357⟩⟩,
        ⟨⟨false,19050⟩,⟨false,19398⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3210884045581⟩,⟨false,3211557458204⟩⟩, [
        ⟨⟨false,3201538773310⟩,⟨false,3202219749596⟩⟩,
        ⟨⟨true,202214234482⟩,⟨true,201958257302⟩⟩,
        ⟨⟨false,18623732037⟩,⟨false,18657782486⟩⟩, ⟨⟨true,1708313834⟩,⟨true,1703968362⟩⟩,
        ⟨⟨false,168342662⟩,⟨false,168887645⟩⟩, ⟨⟨true,16912974⟩,⟨true,16845159⟩⟩,
        ⟨⟨false,1732668⟩,⟨false,1741240⟩⟩, ⟨⟨true,181525⟩,⟨true,180254⟩⟩,
        ⟨⟨false,18925⟩,⟨false,19321⟩⟩, ⟨⟨true,2182⟩,⟨true,1885⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3210884045581⟩,⟨false,3211557458204⟩⟩,
        ⟨⟨true,203069451371⟩,⟨true,202813407949⟩⟩,
        ⟨⟨false,18708218920⟩,⟨false,18742345644⟩⟩, ⟨⟨true,1716783335⟩,⟨true,1712423210⟩⟩,
        ⟨⟨false,169212408⟩,⟨false,169759634⟩⟩, ⟨⟨true,17003823⟩,⟨true,16935705⟩⟩,
        ⟨⟨false,1742227⟩,⟨false,1750838⟩⟩, ⟨⟨true,182546⟩,⟨true,181267⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19430⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3290074392297⟩,⟨false,3290768662357⟩⟩, [
        ⟨⟨false,3280520688911⟩,⟨false,3281222822757⟩⟩,
        ⟨⟨true,196524682205⟩,⟨true,196262893412⟩⟩,
        ⟨⟨false,19039337832⟩,⟨false,19074143170⟩⟩, ⟨⟨true,1677534962⟩,⟨true,1673112181⟩⟩,
        ⟨⟨false,170652185⟩,⟨false,171205010⟩⟩, ⟨⟨true,16737510⟩,⟨true,16668893⟩⟩,
        ⟨⟨false,1746142⟩,⟨false,1754823⟩⟩, ⟨⟨true,180499⟩,⟨true,179177⟩⟩,
        ⟨⟨false,18984⟩,⟨false,19428⟩⟩, ⟨⟨true,2197⟩,⟨true,1852⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3290074392297⟩,⟨false,3290768662357⟩⟩,
        ⟨⟨true,197364463948⟩,⟨true,197102617689⟩⟩,
        ⟨⟨false,19124983127⟩,⟨false,19159864739⟩⟩, ⟨⟨true,1685916429⟩,⟨true,1681478934⟩⟩,
        ⟨⟨false,171528698⟩,⟨false,172083780⟩⟩, ⟨⟨true,16827836⟩,⟨true,16758911⟩⟩,
        ⟨⟨false,1755739⟩,⟨false,1764461⟩⟩, ⟨⟨true,181517⟩,⟨true,180187⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19537⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3335628231156⟩,⟨false,3336338336607⟩⟩, [
        ⟨⟨false,3325836542189⟩,⟨false,3326554725640⟩⟩,
        ⟨⟨true,191905570941⟩,⟨true,191639978140⟩⟩,
        ⟨⟨false,19513478231⟩,⟨false,19548957801⟩⟩, ⟨⟨true,1628520669⟩,⟨true,1624001623⟩⟩,
        ⟨⟨false,175754436⟩,⟨false,176319881⟩⟩, ⟨⟨true,16202799⟩,⟨true,16132498⟩⟩,
        ⟨⟨false,1802537⟩,⟨false,1811461⟩⟩, ⟨⟨true,174534⟩,⟨true,173138⟩⟩,
        ⟨⟨false,19600⟩,⟨false,20093⟩⟩, ⟨⟨true,2150⟩,⟨true,1757⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3335628231156⟩,⟨false,3336338336607⟩⟩,
        ⟨⟨true,192720751244⟩,⟨true,192455107315⟩⟩,
        ⟨⟨false,19601684565⟩,⟨false,19637241046⟩⟩, ⟨⟨true,1636633701⟩,⟨true,1632099756⟩⟩,
        ⟨⟨false,176659269⟩,⟨false,177227008⟩⟩, ⟨⟨true,16290122⟩,⟨true,16219501⟩⟩,
        ⟨⟨false,1812454⟩,⟨false,1821420⟩⟩, ⟨⟨true,175517⟩,⟨true,174115⟩⟩,
        ⟨⟨false,19711⟩,⟨false,20207⟩⟩, ⟨⟨true,2163⟩,⟨true,1765⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3142845709964⟩,⟨false,3144185828338⟩⟩, [
        ⟨⟨false,3125138085634⟩,⟨false,3126484374680⟩⟩,
        ⟨⟨true,331374879399⟩,⟨true,331020330716⟩⟩,
        ⟨⟨false,35275844601⟩,⟨false,35337781045⟩⟩, ⟨⟨true,3790723484⟩,⟨true,3781326732⟩⟩,
        ⟨⟨false,407613885⟩,⟨false,408942366⟩⟩, ⟨⟨true,44355122⟩,⟨true,44174925⟩⟩,
        ⟨⟨false,4811732⟩,⟨false,4835551⟩⟩, ⟨⟨true,529728⟩,⟨true,526609⟩⟩,
        ⟨⟨false,57878⟩,⟨false,58308⟩⟩, ⟨⟨true,6462⟩,⟨true,6374⟩⟩,
        ⟨⟨false,682⟩,⟨false,740⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3142845709964⟩,⟨false,3144185828338⟩⟩,
        ⟨⟨true,333273796641⟩,⟨true,332918525249⟩⟩,
        ⟨⟨false,35480469790⟩,⟨false,35542642030⟩⟩, ⟨⟨true,3812943938⟩,⟨true,3803503567⟩⟩,
        ⟨⟨false,410029563⟩,⟨false,411364873⟩⟩, ⟨⟨true,44620500⟩,⟨true,44439322⟩⟩,
        ⟨⟨false,4840797⟩,⟨false,4864754⟩⟩, ⟨⟨true,532957⟩,⟨true,529819⟩⟩,
        ⟨⟨false,58233⟩,⟨false,58667⟩⟩, ⟨⟨true,6500⟩,⟨true,6411⟩⟩,
        ⟨⟨false,688⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4786117845106⟩,⟨false,4788042047416⟩⟩, [
        ⟨⟨false,4763504919559⟩,⟨false,4765438520222⟩⟩,
        ⟨⟨true,457383758398⟩,⟨true,456872112099⟩⟩,
        ⟨⟨false,45057068715⟩,⟨false,45140699449⟩⟩, ⟨⟨true,4561851859⟩,⟨true,4549944181⟩⟩,
        ⟨⟨false,468634058⟩,⟨false,470230747⟩⟩, ⟨⟨true,49272758⟩,⟨true,49065125⟩⟩,
        ⟨⟨false,5207004⟩,⟨false,5233584⟩⟩, ⟨⟨true,562211⟩,⟨true,558795⟩⟩,
        ⟨⟨false,60499⟩,⟨false,60994⟩⟩, ⟨⟨true,6707⟩,⟨true,6567⟩⟩,
        ⟨⟨false,678⟩,⟨false,785⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4786117845106⟩,⟨false,4788042047416⟩⟩,
        ⟨⟨true,459668302061⟩,⟨true,459155779935⟩⟩,
        ⟨⟨false,45292297308⟩,⟨false,45376210508⟩⟩, ⟨⟨true,4586531658⟩,⟨true,4574573670⟩⟩,
        ⟨⟨false,471247996⟩,⟨false,472852308⟩⟩, ⟨⟨true,49554376⟩,⟨true,49345677⟩⟩,
        ⟨⟨false,5237395⟩,⟨false,5264119⟩⟩, ⟨⟨true,565551⟩,⟨true,562118⟩⟩,
        ⟨⟨false,60863⟩,⟨false,61363⟩⟩, ⟨⟨true,6747⟩,⟨true,6604⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5617260009858⟩,⟨false,5619421266206⟩⟩, [
        ⟨⟨false,5593681046381⟩,⟨false,5595852859556⟩⟩,
        ⟨⟨true,496829669217⟩,⟨true,496249466295⟩⟩,
        ⟨⟨false,46983490074⟩,⟨false,47073614186⟩⟩, ⟨⟨true,4659168670⟩,⟨true,4646760684⟩⟩,
        ⟨⟨false,473612443⟩,⟨false,475244676⟩⟩, ⟨⟨true,49536140⟩,⟨true,49326056⟩⟩,
        ⟨⟨false,5220885⟩,⟨false,5247660⟩⟩, ⟨⟨true,562995⟩,⟨true,559524⟩⟩,
        ⟨⟨false,60519⟩,⟨false,61062⟩⟩, ⟨⟨true,6739⟩,⟨true,6551⟩⟩,
        ⟨⟨false,662⟩,⟨false,817⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5617260009858⟩,⟨false,5619421266206⟩⟩,
        ⟨⟨true,499162794633⟩,⟨true,498581684471⟩⟩,
        ⟨⟨false,47221215209⟩,⟨false,47311628345⟩⟩, ⟨⟨true,4683979955⟩,⟨true,4671521033⟩⟩,
        ⟨⟨false,476233351⟩,⟨false,477873255⟩⟩, ⟨⟨true,49818140⟩,⟨true,49606985⟩⟩,
        ⟨⟨false,5251296⟩,⟨false,5278213⟩⟩, ⟨⟨true,566335⟩,⟨true,562847⟩⟩,
        ⟨⟨false,60883⟩,⟨false,61431⟩⟩, ⟨⟨true,6779⟩,⟨true,6588⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6023909699825⟩,⟨false,6026158681981⟩⟩, [
        ⟨⟨false,6000251484428⟩,⟨false,6002511194544⟩⟩,
        ⟨⟨true,504086890219⟩,⟨true,503476834573⟩⟩,
        ⟨⟨false,47141151730⟩,⟨false,47232569983⟩⟩, ⟨⟨true,4662992506⟩,⟨true,4650536470⟩⟩,
        ⟨⟨false,473707697⟩,⟨false,475341684⟩⟩, ⟨⟨true,49538707⟩,⟨true,49328525⟩⟩,
        ⟨⟨false,5220932⟩,⟨false,5247755⟩⟩, ⟨⟨true,563027⟩,⟨true,559508⟩⟩,
        ⟨⟨false,60503⟩,⟨false,61094⟩⟩, ⟨⟨true,6771⟩,⟨true,6535⟩⟩,
        ⟨⟨false,646⟩,⟨false,849⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6023909699825⟩,⟨false,6026158681981⟩⟩,
        ⟨⟨true,506421918499⟩,⟨true,505810950303⟩⟩,
        ⟨⟨false,47378924745⟩,⟨false,47470632413⟩⟩, ⟨⟨true,4687805061⟩,⟨true,4675298065⟩⟩,
        ⟨⟨false,476328639⟩,⟨false,477970298⟩⟩, ⟨⟨true,49820708⟩,⟨true,49609454⟩⟩,
        ⟨⟨false,5251343⟩,⟨false,5278308⟩⟩, ⟨⟨true,566367⟩,⟨true,562831⟩⟩,
        ⟨⟨false,60867⟩,⟨false,61463⟩⟩, ⟨⟨true,6811⟩,⟨true,6572⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6216364391095⟩,⟨false,6218656097991⟩⟩, [
        ⟨⟨false,6192684953967⟩,⟨false,6194987495397⟩⟩,
        ⟨⟨true,501762105410⟩,⟨true,501138823722⟩⟩,
        ⟨⟨false,47183321152⟩,⟨false,47275064370⟩⟩, ⟨⟨true,4662110952⟩,⟨true,4649644757⟩⟩,
        ⟨⟨false,473727592⟩,⟨false,475361941⟩⟩, ⟨⟨true,49538256⟩,⟨true,49328020⟩⟩,
        ⟨⟨false,5220924⟩,⟨false,5247795⟩⟩, ⟨⟨true,563044⟩,⟨true,559477⟩⟩,
        ⟨⟨false,60487⟩,⟨false,61126⟩⟩, ⟨⟨true,6788⟩,⟨true,6504⟩⟩,
        ⟨⟨false,630⟩,⟨false,881⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6216364391095⟩,⟨false,6218656097991⟩⟩,
        ⟨⟨true,504096689043⟩,⟨true,503472497351⟩⟩,
        ⟨⟨false,47421104202⟩,⟨false,47513136839⟩⟩, ⟨⟨true,4686923270⟩,⟨true,4674406110⟩⟩,
        ⟨⟨false,476348539⟩,⟨false,477990560⟩⟩, ⟨⟨true,49820257⟩,⟨true,49608949⟩⟩,
        ⟨⟨false,5251335⟩,⟨false,5278348⟩⟩, ⟨⟨true,566384⟩,⟨true,562800⟩⟩,
        ⟨⟨false,60851⟩,⟨false,61495⟩⟩, ⟨⟨true,6828⟩,⟨true,6541⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6304468189687⟩,⟨false,6306788612272⟩⟩, [
        ⟨⟨false,6280706554852⟩,⟨false,6283038025541⟩⟩,
        ⟨⟨true,498040846974⟩,⟨true,497411518095⟩⟩,
        ⟨⟨false,47347177459⟩,⟨false,47439393830⟩⟩, ⟨⟨true,4654614959⟩,⟨true,4642118684⟩⟩,
        ⟨⟨false,474082379⟩,⟨false,475718747⟩⟩, ⟨⟨true,49520972⟩,⟨true,49310577⟩⟩,
        ⟨⟨false,5221766⟩,⟨false,5248692⟩⟩, ⟨⟨true,563024⟩,⟨true,559407⟩⟩,
        ⟨⟨false,60471⟩,⟨false,61158⟩⟩, ⟨⟨true,6804⟩,⟨true,6472⟩⟩,
        ⟨⟨false,614⟩,⟨false,913⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6304468189687⟩,⟨false,6306788612272⟩⟩,
        ⟨⟨true,500371670663⟩,⟨true,499741436302⟩⟩,
        ⟨⟨false,47585138560⟩,⟨false,47677644258⟩⟩, ⟨⟨true,4679418597⟩,⟨true,4666871343⟩⟩,
        ⟨⟨false,476703762⟩,⟨false,478347804⟩⟩, ⟨⟨true,49802950⟩,⟨true,49591479⟩⟩,
        ⟨⟨false,5252178⟩,⟨false,5279246⟩⟩, ⟨⟨true,566364⟩,⟨true,562730⟩⟩,
        ⟨⟨false,60835⟩,⟨false,61527⟩⟩, ⟨⟨true,6844⟩,⟨true,6509⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6343483901168⟩,⟨false,6345821169606⟩⟩, [
        ⟨⟨false,6319617575191⟩,⟨false,6321966039778⟩⟩,
        ⟨⟨true,495210749636⟩,⟨true,494578538967⟩⟩,
        ⟨⟨false,47555919719⟩,⟨false,47648526456⟩⟩, ⟨⟨true,4639000286⟩,⟨true,4626463083⟩⟩,
        ⟨⟨false,475266541⟩,⟨false,476906848⟩⟩, ⟨⟨true,49430009⟩,⟨true,49219192⟩⟩,
        ⟨⟨false,5228823⟩,⟨false,5255828⟩⟩, ⟨⟨true,562489⟩,⟨true,558822⟩⟩,
        ⟨⟨false,60491⟩,⟨false,61226⟩⟩, ⟨⟨true,6820⟩,⟨true,6440⟩⟩,
        ⟨⟨false,598⟩,⟨false,945⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6343483901168⟩,⟨false,6345821169606⟩⟩,
        ⟨⟨true,497533742222⟩,⟨true,496900630331⟩⟩,
        ⟨⟨false,47794474718⟩,⟨false,47887370893⟩⟩, ⟨⟨true,4663758278⟩,⟨true,4651170069⟩⟩,
        ⟨⟨false,477891472⟩,⟨false,479539459⟩⟩, ⟨⟨true,49711704⟩,⟨true,49499815⟩⟩,
        ⟨⟨false,5259256⟩,⟨false,5286404⟩⟩, ⟨⟨true,565827⟩,⟨true,562143⟩⟩,
        ⟨⟨false,60855⟩,⟨false,61595⟩⟩, ⟨⟨true,6860⟩,⟨true,6477⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6360197235119⟩,⟨false,6362543520813⟩⟩, [
        ⟨⟨false,6336241001433⟩,⟨false,6338598556005⟩⟩,
        ⟨⟨true,493491264556⟩,⟨true,492857465274⟩⟩,
        ⟨⟨false,47735035398⟩,⟨false,47827900293⟩⟩, ⟨⟨true,4620209152⟩,⟨true,4607633711⟩⟩,
        ⟨⟨false,477252035⟩,⟨false,478897480⟩⟩, ⟨⟨true,49218749⟩,⟨true,49007256⟩⟩,
        ⟨⟨false,5251439⟩,⟨false,5278568⟩⟩, ⟨⟨true,560072⟩,⟨true,556345⟩⟩,
        ⟨⟨false,60734⟩,⟨false,61519⟩⟩, ⟨⟨true,6816⟩,⟨true,6388⟩⟩,
        ⟨⟨false,582⟩,⟨false,977⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6360197235119⟩,⟨false,6362543520813⟩⟩,
        ⟨⟨true,495804823987⟩,⟨true,495170126547⟩⟩,
        ⟨⟨false,47974587074⟩,⟨false,48067741791⟩⟩, ⟨⟨true,4644861085⟩,⟨true,4632234546⟩⟩,
        ⟨⟨false,479888330⟩,⟨false,481541469⟩⟩, ⟨⟨true,49499218⟩,⟨true,49286651⟩⟩,
        ⟨⟨false,5282004⟩,⟨false,5309276⟩⟩, ⟨⟨true,563395⟩,⟨true,559653⟩⟩,
        ⟨⟨false,61100⟩,⟨false,61890⟩⟩, ⟨⟨true,6856⟩,⟨true,6425⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,179727862232⟩,⟨false,190300089423⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,179727862232⟩,⟨false,190300089423⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z60B1
