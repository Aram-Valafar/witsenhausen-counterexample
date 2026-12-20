import Discharge.CalEarly.P2Z77D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z77B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z77D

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

private def midA : Iv := ⟨⟨false,14859218826294⟩,⟨false,14861298159980⟩⟩
private def halfA : Iv := ⟨⟨false,3800540727103⟩,⟨false,3800588710413⟩⟩
private def midB : Iv := ⟨⟨false,22674531704418⟩,⟨false,22676727174356⟩⟩
private def halfB : Iv := ⟨⟨false,4014772151017⟩,⟨false,4014840303967⟩⟩
private def midDiff : Iv := ⟨⟨true,7815429014377⟩,⟨true,7815312878121⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892621727067⟩,⟨true,3892558816190⟩⟩,
    ⟨⟨false,129439033932⟩,⟨false,129439464769⟩⟩, ⟨⟨false,826596605⟩,⟨false,826694673⟩⟩,
    ⟨⟨true,15635091⟩,⟨true,15634061⟩⟩, ⟨⟨true,778710⟩,⟨true,778641⟩⟩,
    ⟨⟨false,14851⟩,⟨false,14857⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892560221910⟩,⟨false,3892620353804⟩⟩,
    ⟨⟨false,132043266976⟩,⟨false,132044264017⟩⟩, ⟨⟨false,1179285667⟩,⟨false,1179383528⟩⟩,
    ⟨⟨true,13614024⟩,⟨true,13613884⟩⟩, ⟨⟨true,1047388⟩,⟨true,1047288⟩⟩,
    ⟨⟨false,10898⟩,⟨false,10902⟩⟩, ⟨⟨false,1361⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1179129676278⟩,⟨false,1179466000036⟩⟩, [
        ⟨⟨false,1172789779093⟩,⟨false,1173130178503⟩⟩,
        ⟨⟨true,121436692129⟩,⟨true,121325725136⟩⟩,
        ⟨⟨false,12630751376⟩,⟨false,12650749001⟩⟩, ⟨⟨true,1326067812⟩,⟨true,1323029974⟩⟩,
        ⟨⟨false,139405228⟩,⟨false,139830901⟩⟩, ⟨⟨true,14829307⟩,⟨true,14772320⟩⟩,
        ⟨⟨false,1573827⟩,⟨false,1581263⟩⟩, ⟨⟨true,169494⟩,⟨true,168522⟩⟩,
        ⟨⟨false,18118⟩,⟨false,18271⟩⟩, ⟨⟨true,1995⟩,⟨true,1939⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1179129676278⟩,⟨false,1179466000036⟩⟩,
        ⟨⟨true,122100844751⟩,⟨true,121989828068⟩⟩,
        ⟨⟨false,12700728735⟩,⟨false,12720784751⟩⟩, ⟨⟨true,1333495442⟩,⟨true,1330445475⟩⟩,
        ⟨⟨false,140195296⟩,⟨false,140622931⟩⟩, ⟨⟨true,14914194⟩,⟨true,14856929⟩⟩,
        ⟨⟨false,1582932⟩,⟨false,1590405⟩⟩, ⟨⟨true,170484⟩,⟨true,169504⟩⟩,
        ⟨⟨false,18225⟩,⟨false,18376⟩⟩, ⟨⟨true,2009⟩,⟨true,1949⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1988241484322⟩,⟨false,1988757070498⟩⟩, [
        ⟨⟨false,1979617391979⟩,⟨false,1980139365729⟩⟩,
        ⟨⟨true,181753126834⟩,⟨true,181576077059⟩⟩,
        ⟨⟨false,17185411871⟩,⟨false,17214738551⟩⟩, ⟨⟨true,1675475890⟩,⟨true,1671365814⟩⟩,
        ⟨⟨false,166337120⟩,⟨false,166875560⟩⟩, ⟨⟨true,16943984⟩,⟨true,16875667⟩⟩,
        ⟨⟨false,1739608⟩,⟨false,1748177⟩⟩, ⟨⟨true,182795⟩,⟨true,181684⟩⟩,
        ⟨⟨false,19152⟩,⟨false,19359⟩⟩, ⟨⟨true,2104⟩,⟨true,1999⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1988241484322⟩,⟨false,1988757070498⟩⟩,
        ⟨⟨true,182591982226⟩,⟨true,182414876734⟩⟩,
        ⟨⟨false,17268896384⟩,⟨false,17298297020⟩⟩, ⟨⟨true,1683960916⟩,⟨true,1679836238⟩⟩,
        ⟨⟨false,167210340⟩,⟨false,167751048⟩⟩, ⟨⟨true,17035517⟩,⟨true,16966887⟩⟩,
        ⟨⟨false,1749242⟩,⟨false,1757851⟩⟩, ⟨⟨true,183828⟩,⟨true,182709⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19469⟩⟩, ⟨⟨true,2118⟩,⟨true,2009⟩⟩,
        ⟨⟨false,174⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2527149756320⟩,⟨false,2527750742502⟩⟩, [
        ⟨⟨false,2517942989160⟩,⟨false,2518551349457⟩⟩,
        ⟨⟨true,206394587442⟩,⟨true,206178227968⟩⟩,
        ⟨⟨false,18347203972⟩,⟨false,18380260640⟩⟩, ⟨⟨true,1732228092⟩,⟨true,1727836374⟩⟩,
        ⟨⟨false,169150742⟩,⟨false,169708706⟩⟩, ⟨⟨true,17088437⟩,⟨true,17018788⟩⟩,
        ⟨⟨false,1747003⟩,⟨false,1755689⟩⟩, ⟨⟨true,183213⟩,⟨true,182050⟩⟩,
        ⟨⟨false,19152⟩,⟨false,19407⟩⟩, ⟨⟨true,2136⟩,⟨true,1983⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2527149756320⟩,⟨false,2527750742502⟩⟩,
        ⟨⟨true,207261768817⟩,⟨true,207045348915⟩⟩,
        ⟨⟨false,18432099585⟩,⟨false,18465233249⟩⟩, ⟨⟨true,1740785212⟩,⟨true,1736378589⟩⟩,
        ⟨⟨false,170027679⟩,⟨false,170587932⟩⟩, ⟨⟨true,17180166⟩,⟨true,17110205⟩⟩,
        ⟨⟨false,1756646⟩,⟨false,1765371⟩⟩, ⟨⟨true,184246⟩,⟨true,183076⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19517⟩⟩, ⟨⟨true,2150⟩,⟨true,1993⟩⟩,
        ⟨⟨false,158⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2875551614804⟩,⟨false,2876186037948⟩⟩, [
        ⟨⟨false,2866284643126⟩,⟨false,2866926624188⟩⟩,
        ⟨⟨true,212176884956⟩,⟨true,211936886859⟩⟩,
        ⟨⟨false,18466922643⟩,⟨false,18500958624⟩⟩, ⟨⟨true,1735019462⟩,⟨true,1730592906⟩⟩,
        ⟨⟨false,169217884⟩,⟨false,169777080⟩⟩, ⟨⟨true,17090196⟩,⟨true,17020466⟩⟩,
        ⟨⟨false,1747026⟩,⟨false,1755762⟩⟩, ⟨⟨true,183245⟩,⟨true,182034⟩⟩,
        ⟨⟨false,19136⟩,⟨false,19439⟩⟩, ⟨⟨true,2168⟩,⟨true,1967⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2875551614804⟩,⟨false,2876186037948⟩⟩,
        ⟨⟨true,213045454932⟩,⟨true,212805393568⟩⟩,
        ⟨⟨false,18551852016⟩,⟨false,18585965245⟩⟩, ⟨⟨true,1743577447⟩,⟨true,1739135975⟩⟩,
        ⟨⟨false,170094843⟩,⟨false,170656331⟩⟩, ⟨⟨true,17181926⟩,⟨true,17111884⟩⟩,
        ⟨⟨false,1756669⟩,⟨false,1765444⟩⟩, ⟨⟨true,184278⟩,⟨true,183060⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19549⟩⟩, ⟨⟨true,2182⟩,⟨true,1977⟩⟩,
        ⟨⟨false,142⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3094172205513⟩,⟨false,3094828447345⟩⟩, [
        ⟨⟨false,3084879460096⟩,⟨false,3085543384942⟩⟩,
        ⟨⟨true,209387086105⟩,⟨true,209132544371⟩⟩,
        ⟨⟨false,18518135799⟩,⟨false,18552578095⟩⟩, ⟨⟨true,1733945704⟩,⟨true,1729506187⟩⟩,
        ⟨⟨false,169242065⟩,⟨false,169801712⟩⟩, ⟨⟨true,17089644⟩,⟨true,17019858⟩⟩,
        ⟨⟨false,1747020⟩,⟨false,1755805⟩⟩, ⟨⟨true,183261⟩,⟨true,182002⟩⟩,
        ⟨⟨false,19120⟩,⟨false,19471⟩⟩, ⟨⟨true,2184⟩,⟨true,1935⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3094172205513⟩,⟨false,3094828447345⟩⟩,
        ⟨⟨true,210255114234⟩,⟨true,210000512553⟩⟩,
        ⟨⟨false,18603077346⟩,⟨false,18637596950⟩⟩, ⟨⟨true,1742503404⟩,⟨true,1738048966⟩⟩,
        ⟨⟨false,170119030⟩,⟨false,170680969⟩⟩, ⟨⟨true,17181374⟩,⟨true,17111276⟩⟩,
        ⟨⟨false,1756663⟩,⟨false,1765487⟩⟩, ⟨⟨true,184294⟩,⟨true,183028⟩⟩,
        ⟨⟨false,19231⟩,⟨false,19581⟩⟩, ⟨⟨true,2198⟩,⟨true,1945⟩⟩,
        ⟨⟨false,126⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3227323104753⟩,⟨false,3228003511473⟩⟩, [
        ⟨⟨false,3217906076874⟩,⟨false,3218594487287⟩⟩,
        ⟨⟨true,203758806925⟩,⟨true,203495073333⟩⟩,
        ⟨⟨false,18765895856⟩,⟨false,18801039117⟩⟩, ⟨⟨true,1722635927⟩,⟨true,1718148162⟩⟩,
        ⟨⟨false,169775178⟩,⟨false,170338065⟩⟩, ⟨⟨true,17063822⟩,⟨true,16993800⟩⟩,
        ⟨⟨false,1748279⟩,⟨false,1757123⟩⟩, ⟨⟨true,183220⟩,⟨true,181912⟩⟩,
        ⟨⟨false,19104⟩,⟨false,19503⟩⟩, ⟨⟨true,2200⟩,⟨true,1903⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3227323104753⟩,⟨false,3228003511473⟩⟩,
        ⟨⟨true,204621160683⟩,⟨true,204357375517⟩⟩,
        ⟨⟨false,18851105004⟩,⟨false,18886325423⟩⟩, ⟨⟨true,1731180669⟩,⟨true,1726677943⟩⟩,
        ⟨⟨false,170652788⟩,⟨false,171217968⟩⟩, ⟨⟨true,17155522⟩,⟨true,17085186⟩⟩,
        ⟨⟨false,1757924⟩,⟨false,1766807⟩⟩, ⟨⟨true,184253⟩,⟨true,182938⟩⟩,
        ⟨⟨false,19215⟩,⟨false,19613⟩⟩, ⟨⟨true,2214⟩,⟨true,1913⟩⟩,
        ⟨⟨false,110⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3306037859440⟩,⟨false,3306739088835⟩⟩, [
        ⟨⟨false,3296413639197⟩,⟨false,3297123181135⟩⟩,
        ⟨⟨true,198103397607⟩,⟨true,197833740377⟩⟩,
        ⟨⟨false,19179010433⟩,⟨false,19214925418⟩⟩, ⟨⟨true,1692041209⟩,⟨true,1687474262⟩⟩,
        ⟨⟨false,172070925⟩,⟨false,172641830⟩⟩, ⟨⟨true,16889403⟩,⟨true,16818562⟩⟩,
        ⟨⟨false,1761670⟩,⟨false,1770626⟩⟩, ⟨⟨true,182201⟩,⟨true,180839⟩⟩,
        ⟨⟨false,19163⟩,⟨false,19610⟩⟩, ⟨⟨true,2215⟩,⟨true,1870⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3306037859440⟩,⟨false,3306739088835⟩⟩,
        ⟨⟨true,198950407799⟩,⟨true,198680708088⟩⟩,
        ⟨⟨false,19265371139⟩,⟨false,19301363285⟩⟩, ⟨⟨true,1700498432⟩,⟨true,1695916469⟩⟩,
        ⟨⟨false,172955261⟩,⟨false,173528475⟩⟩, ⟨⟨true,16980579⟩,⟨true,16909423⟩⟩,
        ⟨⟨false,1771359⟩,⟨false,1780352⟩⟩, ⟨⟨true,183232⟩,⟨true,181861⟩⟩,
        ⟨⟨false,19274⟩,⟨false,19720⟩⟩, ⟨⟨true,2229⟩,⟨true,1880⟩⟩, ⟨⟨false,94⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3351205472558⟩,⟨false,3351922463138⟩⟩, [
        ⟨⟨false,3341345248919⟩,⟨false,3342070772876⟩⟩,
        ⟨⟨true,193523190175⟩,⟨true,193249676208⟩⟩,
        ⟨⟨false,19649184525⟩,⟨false,19685785385⟩⟩, ⟨⟨true,1643434068⟩,⟨true,1638768978⟩⟩,
        ⟨⟨false,177131104⟩,⟨false,177714891⟩⟩, ⟨⟨true,16359071⟩,⟨true,16286508⟩⟩,
        ⟨⟨false,1817607⟩,⟨false,1826813⟩⟩, ⟨⟨true,176285⟩,⟨true,174846⟩⟩,
        ⟨⟨false,19775⟩,⟨false,20272⟩⟩, ⟨⟨true,2170⟩,⟨true,1776⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3351205472558⟩,⟨false,3351922463138⟩⟩,
        ⟨⟨true,194345802400⟩,⟨true,194072252647⟩⟩,
        ⟨⟨false,19738085243⟩,⟨false,19774763900⟩⟩, ⟨⟨true,1651625039⟩,⟨true,1646944753⟩⟩,
        ⟨⟨false,178043532⟩,⟨false,178629664⟩⟩, ⟨⟨true,16447263⟩,⟨true,16374378⟩⟩,
        ⟨⟨false,1827614⟩,⟨false,1836856⟩⟩, ⟨⟨true,177279⟩,⟨true,175835⟩⟩,
        ⟨⟨false,19889⟩,⟨false,20385⟩⟩, ⟨⟨true,2183⟩,⟨true,1785⟩⟩, ⟨⟨false,79⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3174735644749⟩,⟨false,3176094899170⟩⟩, [
        ⟨⟨false,3156837597255⟩,⟨false,3158203091901⟩⟩,
        ⟨⟨true,334838160122⟩,⟨true,334478677358⟩⟩,
        ⟨⟨false,35655028587⟩,⟨false,35717829736⟩⟩, ⟨⟨true,3832631286⟩,⟨true,3823102160⟩⟩,
        ⟨⟨false,412237630⟩,⟨false,413585037⟩⟩, ⟨⟨true,44871731⟩,⟨true,44688936⟩⟩,
        ⟨⟨false,4869106⟩,⟨false,4893282⟩⟩, ⟨⟨true,536205⟩,⟨true,533037⟩⟩,
        ⟨⟨false,58600⟩,⟨false,59040⟩⟩, ⟨⟨true,6542⟩,⟨true,6455⟩⟩,
        ⟨⟨false,692⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3174735644749⟩,⟨false,3176094899170⟩⟩,
        ⟨⟨true,336758068315⟩,⟨true,336397851602⟩⟩,
        ⟨⟨false,35861975882⟩,⟨false,35925016237⟩⟩, ⟨⟨true,3855110518⟩,⟨true,3845537146⟩⟩,
        ⟨⟨false,414682132⟩,⟨false,416036458⟩⟩, ⟨⟨true,45140358⟩,⟨true,44956557⟩⟩,
        ⟨⟨false,4898542⟩,⟨false,4922847⟩⟩, ⟨⟨true,539473⟩,⟨true,536292⟩⟩,
        ⟨⟨false,58961⟩,⟨false,59403⟩⟩, ⟨⟨true,6583⟩,⟨true,6495⟩⟩,
        ⟨⟨false,698⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4830063574767⟩,⟨false,4832013959653⟩⟩, [
        ⟨⟨false,4807220821926⟩,⟨false,4809180705036⟩⟩,
        ⟨⟨true,461815837165⟩,⟨true,461297505757⟩⟩,
        ⟨⟨false,45514776635⟩,⟨false,45599513791⟩⟩, ⟨⟨true,4610218014⟩,⟨true,4598149689⟩⟩,
        ⟨⟨false,473788489⟩,⟨false,475407167⟩⟩, ⟨⟨true,49833804⟩,⟨true,49623252⟩⟩,
        ⟨⟨false,5268068⟩,⟨false,5295040⟩⟩, ⟨⟨true,569005⟩,⟨true,565534⟩⟩,
        ⟨⟨false,61248⟩,⟨false,61756⟩⟩, ⟨⟨true,6789⟩,⟨true,6651⟩⟩,
        ⟨⟨false,689⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4830063574767⟩,⟨false,4832013959653⟩⟩,
        ⟨⟨true,464124600382⟩,⟨true,463605379995⟩⟩,
        ⟨⟨false,45752593645⟩,⟨false,45837617204⟩⟩, ⟨⟨true,4635178806⟩,⟨true,4623059469⟩⟩,
        ⟨⟨false,476433104⟩,⟨false,478059509⟩⟩, ⟨⟨true,50118823⟩,⟨true,49907183⟩⟩,
        ⟨⟨false,5298846⟩,⟨false,5325951⟩⟩, ⟨⟨true,572381⟩,⟨true,568901⟩⟩,
        ⟨⟨false,61619⟩,⟨false,62128⟩⟩, ⟨⟨true,6830⟩,⟨true,6691⟩⟩,
        ⟨⟨false,695⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5664942135869⟩,⟨false,5667131971012⟩⟩, [
        ⟨⟨false,5641128169007⟩,⟨false,5643328669316⟩⟩,
        ⟨⟨true,501456545899⟩,⟨true,500869093806⟩⟩,
        ⟨⟨false,47451507380⟩,⟨false,47542791249⟩⟩, ⟨⟨true,4708095763⟩,⟨true,4695522950⟩⟩,
        ⟨⟨false,478797394⟩,⟨false,480451922⟩⟩, ⟨⟨true,50098902⟩,⟨true,49885880⟩⟩,
        ⟨⟨false,5282046⟩,⟨false,5309211⟩⟩, ⟨⟨true,569792⟩,⟨true,566269⟩⟩,
        ⟨⟨false,61268⟩,⟨false,61824⟩⟩, ⟨⟨true,6821⟩,⟨true,6635⟩⟩,
        ⟨⟨false,673⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5664942135869⟩,⟨false,5667131971012⟩⟩,
        ⟨⟨true,503814170631⟩,⟨true,503225797894⟩⟩,
        ⟨⟨false,47691836251⟩,⟨false,47783413138⟩⟩, ⟨⟨true,4733188891⟩,⟨true,4720564443⟩⟩,
        ⟨⟨false,481449031⟩,⟨false,483111330⟩⟩, ⟨⟨true,50384305⟩,⟨true,50170186⟩⟩,
        ⟨⟨false,5312844⟩,⟨false,5340141⟩⟩, ⟨⟨true,573171⟩,⟨true,569636⟩⟩,
        ⟨⟨false,61639⟩,⟨false,62196⟩⟩, ⟨⟨true,6862⟩,⟨true,6675⟩⟩,
        ⟨⟨false,679⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6072252328311⟩,⟨false,6074530651263⟩⟩, [
        ⟨⟨false,6048358874106⟩,⟨false,6050648034479⟩⟩,
        ⟨⟨true,508731343766⟩,⟨true,508113886243⟩⟩,
        ⟨⟨false,47609635330⟩,⟨false,47702219994⟩⟩, ⟨⟨true,4711932761⟩,⟨true,4699311634⟩⟩,
        ⟨⟨false,478893013⟩,⟨false,480549306⟩⟩, ⟨⟨true,50101479⟩,⟨true,49888358⟩⟩,
        ⟨⟨false,5282093⟩,⟨false,5309306⟩⟩, ⟨⟨true,569824⟩,⟨true,566253⟩⟩,
        ⟨⟨false,61252⟩,⟨false,61856⟩⟩, ⟨⟨true,6853⟩,⟨true,6619⟩⟩,
        ⟨⟨false,657⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6072252328311⟩,⟨false,6074530651263⟩⟩,
        ⟨⟨true,511090877885⟩,⟨true,510472494394⟩⟩,
        ⟨⟨false,47850012262⟩,⟨false,47942890340⟩⟩, ⟨⟨true,4737027160⟩,⟨true,4724354381⟩⟩,
        ⟨⟨false,481544685⟩,⟨false,483208745⟩⟩, ⟨⟨true,50386883⟩,⟨true,50172666⟩⟩,
        ⟨⟨false,5312891⟩,⟨false,5340236⟩⟩, ⟨⟨true,573203⟩,⟨true,569620⟩⟩,
        ⟨⟨false,61623⟩,⟨false,62228⟩⟩, ⟨⟨true,6894⟩,⟨true,6659⟩⟩,
        ⟨⟨false,663⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6264461252408⟩,⟨false,6266782542961⟩⟩, [
        ⟨⟨false,6240546616542⟩,⟨false,6242878851356⟩⟩,
        ⟨⟨true,506410814758⟩,⟨true,505780107326⟩⟩,
        ⟨⟨false,47651724230⟩,⟨false,47744634098⟩⟩, ⟨⟨true,4711052882⟩,⟨true,4698421588⟩⟩,
        ⟨⟨false,478912870⟩,⟨false,480569524⟩⟩, ⟨⟨true,50101029⟩,⟨true,49887854⟩⟩,
        ⟨⟨false,5282085⟩,⟨false,5309346⟩⟩, ⟨⟨true,569841⟩,⟨true,566222⟩⟩,
        ⟨⟨false,61236⟩,⟨false,61888⟩⟩, ⟨⟨true,6870⟩,⟨true,6588⟩⟩,
        ⟨⟨false,641⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6264461252408⟩,⟨false,6266782542961⟩⟩,
        ⟨⟨true,508769905071⟩,⟨true,508138274207⟩⟩,
        ⟨⟨false,47892111179⟩,⟨false,47985314467⟩⟩, ⟨⟨true,4736147042⟩,⟨true,4723464097⟩⟩,
        ⟨⟨false,481564549⟩,⟨false,483228968⟩⟩, ⟨⟨true,50386432⟩,⟨true,50172162⟩⟩,
        ⟨⟨false,5312883⟩,⟨false,5340276⟩⟩, ⟨⟨true,573220⟩,⟨true,569589⟩⟩,
        ⟨⟨false,61607⟩,⟨false,62260⟩⟩, ⟨⟨true,6911⟩,⟨true,6628⟩⟩,
        ⟨⟨false,647⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6352194304965⟩,⟨false,6354544347839⟩⟩, [
        ⟨⟨false,6328197809677⟩,⟨false,6330559010203⟩⟩,
        ⟨⟨true,502705077141⟩,⟨true,502068332412⟩⟩,
        ⟨⟨false,47814904734⟩,⟨false,47908287282⟩⟩, ⟨⟨true,4703587322⟩,⟨true,4690925983⟩⟩,
        ⟨⟨false,479266250⟩,⟨false,480924915⟩⟩, ⟨⟨true,50083812⟩,⟨true,49870477⟩⟩,
        ⟨⟨false,5282925⟩,⟨false,5310238⟩⟩, ⟨⟨true,569821⟩,⟨true,566152⟩⟩,
        ⟨⟨false,61220⟩,⟨false,61920⟩⟩, ⟨⟨true,6886⟩,⟨true,6556⟩⟩,
        ⟨⟨false,625⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6352194304965⟩,⟨false,6354544347839⟩⟩,
        ⟨⟨true,505060422752⟩,⟨true,504422759103⟩⟩,
        ⟨⟨false,48055469030⟩,⟨false,48149144906⟩⟩, ⟨⟨true,4728672835⟩,⟨true,4715959834⟩⟩,
        ⟨⟨false,481918360⟩,⟨false,483584796⟩⟩, ⟨⟨true,50369194⟩,⟨true,50154763⟩⟩,
        ⟨⟨false,5313724⟩,⟨false,5341169⟩⟩, ⟨⟨true,573200⟩,⟨true,569519⟩⟩,
        ⟨⟨false,61591⟩,⟨false,62292⟩⟩, ⟨⟨true,6927⟩,⟨true,6596⟩⟩,
        ⟨⟨false,631⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6390930333574⟩,⟨false,6393297180868⟩⟩, [
        ⟨⟨false,6366829866869⟩,⟨false,6369208019258⟩⟩,
        ⟨⟨true,499894859980⟩,⟨true,499255246417⟩⟩,
        ⟨⟨false,48022210935⟩,⟨false,48115982176⟩⟩, ⟨⟨true,4688077765⟩,⟨true,4675375658⟩⟩,
        ⟨⟨false,480442618⟩,⟨false,482105212⟩⟩, ⟨⟨true,49993429⟩,⟨true,49779680⟩⟩,
        ⟨⟨false,5289937⟩,⟨false,5317329⟩⟩, ⟨⟨true,569290⟩,⟨true,565569⟩⟩,
        ⟨⟨false,61239⟩,⟨false,61987⟩⟩, ⟨⟨true,6902⟩,⟨true,6524⟩⟩,
        ⟨⟨false,609⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6390930333574⟩,⟨false,6393297180868⟩⟩,
        ⟨⟨true,502242427170⟩,⟨true,501601898926⟩⟩,
        ⟨⟨false,48263365221⟩,⟨false,48357429907⟩⟩, ⟨⟨true,4713117932⟩,⟨true,4700364126⟩⟩,
        ⟨⟨false,483098259⟩,⟨false,484768624⟩⟩, ⟨⟨true,50278532⟩,⟨true,50063689⟩⟩,
        ⟨⟨false,5320757⟩,⟨false,5348282⟩⟩, ⟨⟨true,572667⟩,⟨true,568935⟩⟩,
        ⟨⟨false,61610⟩,⟨false,62360⟩⟩, ⟨⟨true,6943⟩,⟨true,6564⟩⟩,
        ⟨⟨false,615⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6407473894714⟩,⟨false,6409849705822⟩⟩, [
        ⟨⟨false,6383284398436⟩,⟨false,6385671586822⟩⟩,
        ⟨⟨true,498192510704⟩,⟨true,497551318793⟩⟩,
        ⟨⟨false,48199576532⟩,⟨false,48293603978⟩⟩, ⟨⟨true,4669466574⟩,⟨true,4656726498⟩⟩,
        ⟨⟨false,482409487⟩,⟨false,484077187⟩⟩, ⟨⟨true,49784108⟩,⟨true,49569686⟩⟩,
        ⟨⟨false,5312346⟩,⟨false,5339865⟩⟩, ⟨⟨true,566892⟩,⟨true,563115⟩⟩,
        ⟨⟨false,61478⟩,⟨false,62275⟩⟩, ⟨⟨true,6898⟩,⟨true,6472⟩⟩,
        ⟨⟨false,593⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6407473894714⟩,⟨false,6409849705822⟩⟩,
        ⟨⟨true,500530735035⟩,⟨true,499888631482⟩⟩,
        ⟨⟨false,48441718154⟩,⟨false,48536039425⟩⟩, ⟨⟨true,4694401656⟩,⟨true,4681609788⟩⟩,
        ⟨⟨false,485076391⟩,⟨false,486751875⟩⟩, ⟨⟨true,50067996⟩,⟨true,49852478⟩⟩,
        ⟨⟨false,5343300⟩,⟨false,5370949⟩⟩, ⟨⟨true,570256⟩,⟨true,566469⟩⟩,
        ⟨⟨false,61849⟩,⟨false,62651⟩⟩, ⟨⟨true,6939⟩,⟨true,6512⟩⟩,
        ⟨⟨false,599⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,539183586698⟩,⟨false,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,539183586698⟩,⟨false,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z77B1
