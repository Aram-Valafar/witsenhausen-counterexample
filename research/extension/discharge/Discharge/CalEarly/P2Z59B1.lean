import Discharge.CalEarly.P2Z59D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z59B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z59D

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

private def midA : Iv := ⟨⟨false,14784380057084⟩,⟨false,14786458459428⟩⟩
private def halfA : Iv := ⟨⟨false,3798817432934⟩,⟨false,3798865194939⟩⟩
private def midB : Iv := ⟨⟨false,22595519366795⟩,⟨false,22597713510477⟩⟩
private def halfB : Iv := ⟨⟨false,4012321876772⟩,⟨false,4012389856115⟩⟩
private def midDiff : Iv := ⟨⟨true,7811255051050⟩,⟨true,7811139309709⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890459913704⟩,⟨true,3890399153984⟩⟩,
    ⟨⟨false,129423619312⟩,⟨false,129424045069⟩⟩, ⟨⟨false,823074319⟩,⟨false,823172295⟩⟩,
    ⟨⟨true,15671233⟩,⟨true,15670211⟩⟩, ⟨⟨true,776429⟩,⟨true,776361⟩⟩,
    ⟨⟨false,14912⟩,⟨false,14918⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890399577931⟩,⟨false,3890459522223⟩⟩,
    ⟨⟨false,132007476956⟩,⟨false,132008468444⟩⟩, ⟨⟨false,1175764520⟩,⟨false,1175862297⟩⟩,
    ⟨⟨true,13618097⟩,⟨true,13617968⟩⟩, ⟨⟨true,1044018⟩,⟨true,1043920⟩⟩,
    ⟨⟨false,10926⟩,⟨false,10930⟩⟩, ⟨⟨false,1354⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1168706892066⟩,⟨false,1169039068365⟩⟩, [
        ⟨⟨false,1162425133463⟩,⟨false,1162761124737⟩⟩,
        ⟨⟨true,120342996840⟩,⟨true,120235496347⟩⟩,
        ⟨⟨false,12515404920⟩,⟨false,12534723626⟩⟩, ⟨⟨true,1313690478⟩,⟨true,1310757599⟩⟩,
        ⟨⟨false,138092445⟩,⟨false,138503439⟩⟩, ⟨⟨true,14686206⟩,⟨true,14631167⟩⟩,
        ⟨⟨false,1558579⟩,⟨false,1565758⟩⟩, ⟨⟨true,167811⟩,⟨true,166865⟩⟩,
        ⟨⟨false,17937⟩,⟨false,18085⟩⟩, ⟨⟨true,1977⟩,⟨true,1919⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1168706892066⟩,⟨false,1169039068365⟩⟩,
        ⟨⟨true,121000974386⟩,⟨true,120893413940⟩⟩,
        ⟨⟨false,12584720666⟩,⟨false,12604097018⟩⟩, ⟨⟨true,1321046702⟩,⟨true,1318101963⟩⟩,
        ⟨⟨false,138874830⟩,⟨false,139287730⟩⟩, ⟨⟨true,14770253⟩,⟨true,14714941⟩⟩,
        ⟨⟨false,1567594⟩,⟨false,1574810⟩⟩, ⟨⟨true,168789⟩,⟨true,167840⟩⟩,
        ⟨⟨false,18045⟩,⟨false,18190⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1972654206423⟩,⟨false,1973163740617⟩⟩, [
        ⟨⟨false,1964103817347⟩,⟨false,1964619350723⟩⟩,
        ⟨⟨true,180261227712⟩,⟨true,180089744746⟩⟩,
        ⟨⟨false,17039265842⟩,⟨false,17067606341⟩⟩, ⟨⟨true,1660644478⟩,⟨true,1656674343⟩⟩,
        ⟨⟨false,164832541⟩,⟨false,165352703⟩⟩, ⟨⟨true,16785195⟩,⟨true,16719173⟩⟩,
        ⟨⟨false,1723125⟩,⟨false,1731402⟩⟩, ⟨⟨true,181008⟩,⟨true,179929⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19166⟩⟩, ⟨⟨true,2086⟩,⟨true,1979⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1972654206423⟩,⟨false,1973163740617⟩⟩,
        ⟨⟨true,181092689761⟩,⟨true,180921136895⟩⟩,
        ⟨⟨false,17121991866⟩,⟨false,17150405424⟩⟩, ⟨⟨true,1669050306⟩,⟨true,1665065884⟩⟩,
        ⟨⟨false,165697459⟩,⟨false,166219820⟩⟩, ⟨⟨true,16875834⟩,⟨true,16809509⟩⟩,
        ⟨⟨false,1732662⟩,⟨false,1740983⟩⟩, ⟨⟨true,182032⟩,⟨true,180945⟩⟩,
        ⟨⟨false,19073⟩,⟨false,19274⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2509464235981⟩,⟨false,2510058361259⟩⟩, [
        ⟨⟨false,2500333801363⟩,⟨false,2500934861824⟩⟩,
        ⟨⟨true,204798850357⟩,⟨true,204589313095⟩⟩,
        ⟨⟨false,18195911111⟩,⟨false,18227866237⟩⟩, ⟨⟨true,1717124502⟩,⟨true,1712881033⟩⟩,
        ⟨⟨false,167632383⟩,⟨false,168171519⟩⟩, ⟨⟨true,16928881⟩,⟨true,16861565⟩⟩,
        ⟨⟨false,1730477⟩,⟨false,1738871⟩⟩, ⟨⟨true,181423⟩,⟨true,180293⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19214⟩⟩, ⟨⟨true,2118⟩,⟨true,1963⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2509464235981⟩,⟨false,2510058361259⟩⟩,
        ⟨⟨true,205658504790⟩,⟨true,205448891911⟩⟩,
        ⟨⟨false,18280041216⟩,⟨false,18312072415⟩⟩, ⟨⟨true,1725602048⟩,⟨true,1721343989⟩⟩,
        ⟨⟨false,168500995⟩,⟨false,169042356⟩⟩, ⟨⟨true,17019714⟩,⟨true,16952096⟩⟩,
        ⟨⟨false,1740023⟩,⟨false,1748464⟩⟩, ⟨⟨true,182447⟩,⟨true,181310⟩⟩,
        ⟨⟨false,19073⟩,⟨false,19322⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2857388457979⟩,⟨false,2858015685460⟩⟩, [
        ⟨⟨false,2848197972368⟩,⟨false,2848832307440⟩⟩,
        ⟨⟨true,210568987662⟩,⟨true,210336548388⟩⟩,
        ⟨⟨false,18315346770⟩,⟨false,18348256008⟩⟩, ⟨⟨true,1719907718⟩,⟨true,1715630232⟩⟩,
        ⟨⟨false,167699329⟩,⟨false,168239671⟩⟩, ⟨⟨true,16930634⟩,⟨true,16863237⟩⟩,
        ⟨⟨false,1730500⟩,⟨false,1738943⟩⟩, ⟨⟨true,181455⟩,⟨true,180277⟩⟩,
        ⟨⟨false,18947⟩,⟨false,19246⟩⟩, ⟨⟨true,2150⟩,⟨true,1947⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2857388457979⟩,⟨false,2858015685460⟩⟩,
        ⟨⟨true,211430026871⟩,⟨true,211197509045⟩⟩,
        ⟨⟨false,18399510532⟩,⟨false,18432496086⟩⟩, ⟨⟨true,1728386127⟩,⟨true,1724094036⟩⟩,
        ⟨⟨false,168567962⟩,⟨false,169110530⟩⟩, ⟨⟨true,17021467⟩,⟨true,16953768⟩⟩,
        ⟨⟨false,1740046⟩,⟨false,1748536⟩⟩, ⟨⟨true,182479⟩,⟨true,181294⟩⟩,
        ⟨⟨false,19057⟩,⟨false,19354⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3076268125693⟩,⟨false,3076917011302⟩⟩, [
        ⟨⟨false,3067051817768⟩,⟨false,3067707930712⟩⟩,
        ⟨⟨true,207773956621⟩,⟨true,207527394471⟩⟩,
        ⟨⟨false,18366667496⟩,⟨false,18399972887⟩⟩, ⟨⟨true,1718831544⟩,⟨true,1714541372⟩⟩,
        ⟨⟨false,167723564⟩,⟨false,168264352⟩⟩, ⟨⟨true,16930080⟩,⟨true,16862628⟩⟩,
        ⟨⟨false,1730494⟩,⟨false,1738986⟩⟩, ⟨⟨true,181471⟩,⟨true,180245⟩⟩,
        ⟨⟨false,18931⟩,⟨false,19278⟩⟩, ⟨⟨true,2166⟩,⟨true,1915⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3076268125693⟩,⟨false,3076917011302⟩⟩,
        ⟨⟨true,208634452865⟩,⟨true,208387815443⟩⟩,
        ⟨⟨false,18450843460⟩,⟨false,18484225224⟩⟩, ⟨⟨true,1727309665⟩,⟨true,1723004885⟩⟩,
        ⟨⟨false,168592204⟩,⟨false,169135220⟩⟩, ⟨⟨true,17020913⟩,⟨true,16953159⟩⟩,
        ⟨⟨false,1740040⟩,⟨false,1748579⟩⟩, ⟨⟨true,182495⟩,⟨true,181262⟩⟩,
        ⟨⟨false,19041⟩,⟨false,19386⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3209921632962⟩,⟨false,3210594636763⟩⟩, [
        ⟨⟨false,3200580559327⟩,⟨false,3201261101131⟩⟩,
        ⟨⟨true,202123815106⟩,⟨true,201868291801⟩⟩,
        ⟨⟨false,18615413409⟩,⟨false,18649399996⟩⟩, ⟨⟨true,1707475934⟩,⟨true,1703138767⟩⟩,
        ⟨⟨false,168258868⟩,⟨false,168802817⟩⟩, ⟨⟨true,16904154⟩,⟨true,16836468⟩⟩,
        ⟨⟨false,1731759⟩,⟨false,1740310⟩⟩, ⟨⟨true,181429⟩,⟨true,180155⟩⟩,
        ⟨⟨false,18915⟩,⟨false,19310⟩⟩, ⟨⟨true,2182⟩,⟨true,1883⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3209921632962⟩,⟨false,3210594636763⟩⟩,
        ⟨⟨true,202978614464⟩,⟨true,202723024057⟩⟩,
        ⟨⟨false,18699858051⟩,⟨false,18733920862⟩⟩, ⟨⟨true,1715941042⟩,⟨true,1711589237⟩⟩,
        ⟨⟨false,169128152⟩,⟨false,169674335⟩⟩, ⟨⟨true,16994953⟩,⟨true,16926966⟩⟩,
        ⟨⟨false,1741306⟩,⟨false,1749903⟩⟩, ⟨⟨true,182453⟩,⟨true,181172⟩⟩,
        ⟨⟨false,19025⟩,⟨false,19418⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3289140022842⟩,⟨false,3289833886117⟩⟩, [
        ⟨⟨false,3279590445038⟩,⟨false,3280292145921⟩⟩,
        ⟨⟨true,196432249402⟩,⟨true,196170921130⟩⟩,
        ⟨⟨false,19031166126⟩,⟨false,19065906601⟩⟩, ⟨⟨true,1676686200⟩,⟨true,1672271835⟩⟩,
        ⟨⟨false,170569204⟩,⟨false,171120986⟩⟩, ⟨⟨true,16728628⟩,⟨true,16660142⟩⟩,
        ⟨⟨false,1745236⟩,⟨false,1753896⟩⟩, ⟨⟨true,180403⟩,⟨true,179077⟩⟩,
        ⟨⟨false,18974⟩,⟨false,19417⟩⟩, ⟨⟨true,2197⟩,⟨true,1850⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3289140022842⟩,⟨false,3289833886117⟩⟩,
        ⟨⟨true,197271608215⟩,⟨true,197010221596⟩⟩,
        ⟨⟨false,19116769586⟩,⟨false,19151586287⟩⟩, ⟨⟨true,1685063245⟩,⟨true,1680634179⟩⟩,
        ⟨⟨false,171445257⟩,⟨false,171999284⟩⟩, ⟨⟨true,16818904⟩,⟨true,16750111⟩⟩,
        ⟨⟨false,1754825⟩,⟨false,1763530⟩⟩, ⟨⟨true,181424⟩,⟨true,180092⟩⟩,
        ⟨⟨false,19084⟩,⟨false,19525⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3334716664937⟩,⟨false,3335426367967⟩⟩, [
        ⟨⟨false,3324928984509⟩,⟨false,3325646738985⟩⟩,
        ⟨⟨true,191810841130⟩,⟨true,191545711990⟩⟩,
        ⟨⟨false,19505540718⟩,⟨false,19540954728⟩⟩, ⟨⟨true,1627647867⟩,⟨true,1623137347⟩⟩,
        ⟨⟨false,175673939⟩,⟨false,176238326⟩⟩, ⟨⟨true,16193662⟩,⟨true,16123487⟩⟩,
        ⟨⟨false,1801658⟩,⟨false,1810562⟩⟩, ⟨⟨true,174433⟩,⟨true,173036⟩⟩,
        ⟨⟨false,19591⟩,⟨false,20082⟩⟩, ⟨⟨true,2150⟩,⟨true,1755⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3334716664937⟩,⟨false,3335426367967⟩⟩,
        ⟨⟨true,192625586482⟩,⟨true,192360405321⟩⟩,
        ⟨⟨false,19593706457⟩,⟨false,19629197336⟩⟩, ⟨⟨true,1635756347⟩,⟨true,1631230941⟩⟩,
        ⟨⟨false,176578329⟩,⟨false,177144996⟩⟩, ⟨⟨true,16280932⟩,⟨true,16210443⟩⟩,
        ⟨⟨false,1811570⟩,⟨false,1820517⟩⟩, ⟨⟨true,175420⟩,⟨true,174017⟩⟩,
        ⟨⟨false,19702⟩,⟨false,20195⟩⟩, ⟨⟨true,2163⟩,⟨true,1765⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3140981671912⟩,⟨false,3142320673865⟩⟩, [
        ⟨⟨false,3123285173827⟩,⟨false,3124630342341⟩⟩,
        ⟨⟨true,331172483571⟩,⟨true,330818222696⟩⟩,
        ⟨⟨false,35253689208⟩,⟨false,35315575218⟩⟩, ⟨⟨true,3788275335⟩,⟨true,3778886300⟩⟩,
        ⟨⟨false,407343826⟩,⟨false,408671204⟩⟩, ⟨⟨true,44324953⟩,⟨true,44144909⟩⟩,
        ⟨⟨false,4808378⟩,⟨false,4832184⟩⟩, ⟨⟨true,529350⟩,⟨true,526232⟩⟩,
        ⟨⟨false,57835⟩,⟨false,58266⟩⟩, ⟨⟨true,6456⟩,⟨true,6368⟩⟩,
        ⟨⟨false,682⟩,⟨false,739⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3140981671912⟩,⟨false,3142320673865⟩⟩,
        ⟨⟨true,333070174578⟩,⟨true,332715191641⟩⟩,
        ⟨⟨false,35458178768⟩,⟨false,35520300379⟩⟩, ⟨⟨true,3810480676⟩,⟨true,3801048062⟩⟩,
        ⟨⟨false,409757826⟩,⟨false,411092022⟩⟩, ⟨⟨true,44590143⟩,⟨true,44409118⟩⟩,
        ⟨⟨false,4837424⟩,⟨false,4861364⟩⟩, ⟨⟨true,532577⟩,⟨true,529439⟩⟩,
        ⟨⟨false,58192⟩,⟨false,58626⟩⟩, ⟨⟨true,6497⟩,⟨true,6407⟩⟩,
        ⟨⟨false,687⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4783548089884⟩,⟨false,4785470764209⟩⟩, [
        ⟨⟨false,4760948596123⟩,⟨false,4762880662924⟩⟩,
        ⟨⟨true,457124664925⟩,⟨true,456613408703⟩⟩,
        ⟨⟨false,45030318836⟩,⟨false,45113885029⟩⟩, ⟨⟨true,4559025914⟩,⟨true,4547127601⟩⟩,
        ⟨⟨false,468332960⟩,⟨false,469928368⟩⟩, ⟨⟨true,49239991⟩,⟨true,49032529⟩⟩,
        ⟨⟨false,5203434⟩,⟨false,5229999⟩⟩, ⟨⟨true,561817⟩,⟨true,558401⟩⟩,
        ⟨⟨false,60455⟩,⟨false,60950⟩⟩, ⟨⟨true,6701⟩,⟨true,6561⟩⟩,
        ⟨⟨false,678⟩,⟨false,784⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4783548089884⟩,⟨false,4785470764209⟩⟩,
        ⟨⟨true,459407793488⟩,⟨true,458895662201⟩⟩,
        ⟨⟨false,45265396229⟩,⟨false,45349244654⟩⟩, ⟨⟨true,4583689300⟩,⟨true,4571740724⟩⟩,
        ⟨⟨false,470945114⟩,⟨false,472548131⟩⟩, ⟨⟨true,49521409⟩,⟨true,49312881⟩⟩,
        ⟨⟨false,5233805⟩,⟨false,5260513⟩⟩, ⟨⟨true,565151⟩,⟨true,561717⟩⟩,
        ⟨⟨false,60821⟩,⟨false,61321⟩⟩, ⟨⟨true,6744⟩,⟨true,6600⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5614471215112⟩,⟨false,5616630803341⟩⟩, [
        ⟨⟨false,5590905986675⟩,⟨false,5593076125374⟩⟩,
        ⟨⟨true,496559159508⟩,⟨true,495979379649⟩⟩,
        ⟨⟨false,46956136171⟩,⟨false,47046192623⟩⟩, ⟨⟨true,4656309873⟩,⟨true,4643911488⟩⟩,
        ⟨⟨false,473309559⟩,⟨false,474940492⟩⟩, ⟨⟨true,49503273⟩,⟨true,49293359⟩⟩,
        ⟨⟨false,5217308⟩,⟨false,5244067⟩⟩, ⟨⟨true,562601⟩,⟨true,559129⟩⟩,
        ⟨⟨false,60475⟩,⟨false,61018⟩⟩, ⟨⟨true,6733⟩,⟨true,6545⟩⟩,
        ⟨⟨false,662⟩,⟨false,816⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5614471215112⟩,⟨false,5616630803341⟩⟩,
        ⟨⟨true,498890853437⟩,⟨true,498310167117⟩⟩,
        ⟨⟨false,47193709208⟩,⟨false,47284054448⟩⟩, ⟨⟨true,4681104690⟩,⟨true,4668655424⟩⟩,
        ⟨⟨false,475928679⟩,⟨false,477567271⟩⟩, ⟨⟨true,49785070⟩,⟨true,49574085⟩⟩,
        ⟨⟨false,5247702⟩,⟨false,5274602⟩⟩, ⟨⟨true,565935⟩,⟨true,562446⟩⟩,
        ⟨⟨false,60841⟩,⟨false,61389⟩⟩, ⟨⟨true,6776⟩,⟨true,6584⟩⟩,
        ⟨⟨false,667⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6021082131199⟩,⟨false,6023329400605⟩⟩, [
        ⟨⟨false,5997437664658⟩,⟨false,5999695655587⟩⟩,
        ⟨⟨true,503815349095⟩,⟨true,503205725448⟩⟩,
        ⟨⟨false,47113770469⟩,⟨false,47205120681⟩⟩, ⟨⟨true,4660132936⟩,⟨true,4647686514⟩⟩,
        ⟨⟨false,473404793⟩,⟨false,475037478⟩⟩, ⟨⟨true,49505838⟩,⟨true,49295827⟩⟩,
        ⟨⟨false,5217355⟩,⟨false,5244162⟩⟩, ⟨⟨true,562633⟩,⟨true,559113⟩⟩,
        ⟨⟨false,60459⟩,⟨false,61050⟩⟩, ⟨⟨true,6765⟩,⟨true,6529⟩⟩,
        ⟨⟨false,646⟩,⟨false,848⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6021082131199⟩,⟨false,6023329400605⟩⟩,
        ⟨⟨true,506148945505⟩,⟨true,505538410091⟩⟩,
        ⟨⟨false,47351391380⟩,⟨false,47443030760⟩⟩, ⟨⟨true,4684929023⟩,⟨true,4672431701⟩⟩,
        ⟨⟨false,476023945⟩,⟨false,477664293⟩⟩, ⟨⟨true,49787637⟩,⟨true,49576554⟩⟩,
        ⟨⟨false,5247749⟩,⟨false,5274697⟩⟩, ⟨⟨true,565967⟩,⟨true,562430⟩⟩,
        ⟨⟨false,60825⟩,⟨false,61421⟩⟩, ⟨⟨true,6808⟩,⟨true,6568⟩⟩,
        ⟨⟨false,651⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6213551279269⟩,⟨false,6215841259152⟩⟩, [
        ⟨⟨false,6189885588637⟩,⟨false,6192186396597⟩⟩,
        ⟨⟨true,501490313847⟩,⟨true,500867465558⟩⟩,
        ⟨⟨false,47155944628⟩,⟨false,47247619795⟩⟩, ⟨⟨true,4659251281⟩,⟨true,4646794700⟩⟩,
        ⟨⟨false,473424690⟩,⟨false,475057737⟩⟩, ⟨⟨true,49505387⟩,⟨true,49295322⟩⟩,
        ⟨⟨false,5217347⟩,⟨false,5244202⟩⟩, ⟨⟨true,562650⟩,⟨true,559082⟩⟩,
        ⟨⟨false,60443⟩,⟨false,61082⟩⟩, ⟨⟨true,6782⟩,⟨true,6498⟩⟩,
        ⟨⟨false,630⟩,⟨false,880⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6213551279269⟩,⟨false,6215841259152⟩⟩,
        ⟨⟨true,503823465561⟩,⟨true,503199708051⟩⟩,
        ⟨⟨false,47393575578⟩,⟨false,47485539915⟩⟩, ⟨⟨true,4684047132⟩,⟨true,4671539649⟩⟩,
        ⟨⟨false,476043846⟩,⟨false,477684557⟩⟩, ⟨⟨true,49787185⟩,⟨true,49576049⟩⟩,
        ⟨⟨false,5247741⟩,⟨false,5274737⟩⟩, ⟨⟨true,565984⟩,⟨true,562399⟩⟩,
        ⟨⟨false,60809⟩,⟨false,61453⟩⟩, ⟨⟨true,6825⟩,⟨true,6537⟩⟩,
        ⟨⟨false,635⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6301676915887⟩,⟨false,6303995609298⟩⟩, [
        ⟨⟨false,6277929007619⟩,⟨false,6280258742689⟩⟩,
        ⟨⟨true,497768141107⟩,⟨true,497139245044⟩⟩,
        ⟨⟨false,47319840748⟩,⟨false,47411989096⟩⟩, ⟨⟨true,4651753493⟩,⟨true,4639266834⟩⟩,
        ⟨⟨false,473779561⟩,⟨false,475414628⟩⟩, ⟨⟨true,49488099⟩,⟨true,49277874⟩⟩,
        ⟨⟨false,5218190⟩,⟨false,5245099⟩⟩, ⟨⟨true,562630⟩,⟨true,559012⟩⟩,
        ⟨⟨false,60427⟩,⟨false,61114⟩⟩, ⟨⟨true,6798⟩,⟨true,6466⟩⟩,
        ⟨⟨false,614⟩,⟨false,912⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6301676915887⟩,⟨false,6303995609298⟩⟩,
        ⟨⟨true,500097531975⟩,⟨true,499467731218⟩⟩,
        ⟨⟨false,47557649792⟩,⟨false,47650087220⟩⟩, ⟨⟨true,4676540665⟩,⟨true,4664003084⟩⟩,
        ⟨⟨false,476399151⟩,⟨false,478041882⟩⟩, ⟨⟨true,49769874⟩,⟨true,49558577⟩⟩,
        ⟨⟨false,5248584⟩,⟨false,5275635⟩⟩, ⟨⟨true,565963⟩,⟨true,562329⟩⟩,
        ⟨⟨false,60793⟩,⟨false,61485⟩⟩, ⟨⟨true,6841⟩,⟨true,6505⟩⟩,
        ⟨⟨false,619⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6340709126828⟩,⟨false,6343044668521⟩⟩, [
        ⟨⟨false,6316856484959⟩,⟨false,6319203216394⟩⟩,
        ⟨⟨true,494936870985⟩,⟨true,494305092366⟩⟩,
        ⟨⟨false,47528667727⟩,⟨false,47621206534⟩⟩, ⟨⟨true,4636132617⟩,⟨true,4623605024⟩⟩,
        ⟨⟨false,474964182⟩,⟨false,476603191⟩⟩, ⟨⟨true,49397099⟩,⟨true,49186455⟩⟩,
        ⟨⟨false,5225248⟩,⟨false,5252238⟩⟩, ⟨⟨true,562095⟩,⟨true,558427⟩⟩,
        ⟨⟨false,60447⟩,⟨false,61182⟩⟩, ⟨⟨true,6814⟩,⟨true,6434⟩⟩,
        ⟨⟨false,598⟩,⟨false,944⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6340709126828⟩,⟨false,6343044668521⟩⟩,
        ⟨⟨true,497258427646⟩,⟨true,496625748589⟩⟩,
        ⟨⟨false,47767070895⟩,⟨false,47859898903⟩⟩, ⟨⟨true,4660874126⟩,⟨true,4648295585⟩⟩,
        ⟨⟨false,477587323⟩,⟨false,479234001⟩⟩, ⟨⟨true,49678595⟩,⟨true,49466880⟩⟩,
        ⟨⟨false,5255664⟩,⟨false,5282795⟩⟩, ⟨⟨true,565426⟩,⟨true,561742⟩⟩,
        ⟨⟨false,60813⟩,⟨false,61553⟩⟩, ⟨⟨true,6857⟩,⟨true,6473⟩⟩,
        ⟨⟨false,603⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6357432492052⟩,⟨false,6359777054151⟩⟩, [
        ⟨⟨false,6333489890597⟩,⟨false,6335845715197⟩⟩,
        ⟨⟨true,493216373476⟩,⟨true,492583005634⟩⟩,
        ⟨⟨false,47707886799⟩,⟨false,47800683880⟩⟩, ⟨⟨true,4617330855⟩,⟨true,4604765004⟩⟩,
        ⟨⟨false,476950775⟩,⟨false,478594924⟩⟩, ⟨⟨true,49185725⟩,⟨true,48974404⟩⟩,
        ⟨⟨false,5247875⟩,⟨false,5274989⟩⟩, ⟨⟨true,559677⟩,⟨true,555949⟩⟩,
        ⟨⟨false,60690⟩,⟨false,61475⟩⟩, ⟨⟨true,6810⟩,⟨true,6382⟩⟩,
        ⟨⟨false,582⟩,⟨false,976⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6357432492052⟩,⟨false,6359777054151⟩⟩,
        ⟨⟨true,495528491642⟩,⟨true,494894226439⟩⟩,
        ⟨⟨false,47947287198⟩,⟨false,48040373862⟩⟩, ⟨⟨true,4641966247⟩,⟨true,4629349357⟩⟩,
        ⟨⟨false,479585287⟩,⟨false,481237120⟩⟩, ⟨⟨true,49465994⟩,⟨true,49253599⟩⟩,
        ⟨⟨false,5278424⟩,⟨false,5305679⟩⟩, ⟨⟨true,562993⟩,⟨true,559252⟩⟩,
        ⟨⟨false,61059⟩,⟨false,61848⟩⟩, ⟨⟨true,6853⟩,⟨true,6421⟩⟩,
        ⟨⟨false,587⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,158583407852⟩,⟨false,169155635042⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,158583407852⟩,⟨false,169155635042⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z59B1
