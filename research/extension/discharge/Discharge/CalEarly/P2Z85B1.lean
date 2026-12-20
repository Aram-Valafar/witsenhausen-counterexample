import Discharge.CalEarly.P2Z85D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z85B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z85D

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

private def midA : Iv := ⟨⟨false,14892491253363⟩,⟨false,14894571001040⟩⟩
private def halfA : Iv := ⟨⟨false,3801309184816⟩,⟨false,3801357266533⟩⟩
private def midB : Iv := ⟨⟨false,22709663590899⟩,⟨false,22711859650481⟩⟩
private def halfB : Iv := ⟨⟨false,4015863152715⟩,⟨false,4015931382914⟩⟩
private def midDiff : Iv := ⟨⟨true,7817288649444⟩,⟨true,7817172337533⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893584671388⟩,⟨true,3893520804791⟩⟩,
    ⟨⟨false,129445943777⟩,⟨false,129446376874⟩⟩, ⟨⟨false,828161023⟩,⟨false,828259134⟩⟩,
    ⟨⟨true,15619120⟩,⟨true,15618086⟩⟩, ⟨⟨true,779723⟩,⟨true,779655⟩⟩,
    ⟨⟨false,14825⟩,⟨false,14830⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893522646362⟩,⟨false,3893582862272⟩⟩,
    ⟨⟨false,132059237514⟩,⟨false,132060237024⟩⟩, ⟨⟨false,1180851631⟩,⟨false,1180949534⟩⟩,
    ⟨⟨true,13612302⟩,⟨true,13612160⟩⟩, ⟨⟨true,1048892⟩,⟨true,1048794⟩⟩,
    ⟨⟨false,10885⟩,⟨false,10889⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1183797262430⟩,⟨false,1184135448828⟩⟩, [
        ⟨⟨false,1177431318098⟩,⟨false,1177773697381⟩⟩,
        ⟨⟨true,121926583147⟩,⟨true,121814057950⟩⟩,
        ⟨⟨false,12682427648⟩,⟨false,12702730513⟩⟩, ⟨⟨true,1331614239⟩,⟨true,1328529210⟩⟩,
        ⟨⟨false,139993599⟩,⟨false,140425876⟩⟩, ⟨⟨true,14893455⟩,⟨true,14835594⟩⟩,
        ⟨⟨false,1580664⟩,⟨false,1588212⟩⟩, ⟨⟨true,170250⟩,⟨true,169264⟩⟩,
        ⟨⟨false,18199⟩,⟨false,18353⟩⟩, ⟨⟨true,2004⟩,⟨true,1947⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1183797262430⟩,⟨false,1184135448828⟩⟩,
        ⟨⟨true,122593502839⟩,⟨true,122480932581⟩⟩,
        ⟨⟨false,12752701532⟩,⟨false,12773063125⟩⟩, ⟨⟨true,1339073885⟩,⟨true,1335976595⟩⟩,
        ⟨⟨false,140787114⟩,⟨false,141221378⟩⟩, ⟨⟨true,14978722⟩,⟨true,14920579⟩⟩,
        ⟨⟨false,1589811⟩,⟨false,1597395⟩⟩, ⟨⟨true,171245⟩,⟨true,170252⟩⟩,
        ⟨⟨false,18307⟩,⟨false,18461⟩⟩, ⟨⟨true,2020⟩,⟨true,1957⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1995217801751⟩,⟨false,1995736104778⟩⟩, [
        ⟨⟨false,1986560700444⟩,⟨false,1987085565524⟩⟩,
        ⟨⟨true,182421080374⟩,⟨true,182241530996⟩⟩,
        ⟨⟨false,17250863995⟩,⟨false,17280633667⟩⟩, ⟨⟨true,1682120267⟩,⟨true,1677947319⟩⟩,
        ⟨⟨false,167011310⟩,⟨false,167557983⟩⟩, ⟨⟨true,17015155⟩,⟨true,16945807⟩⟩,
        ⟨⟨false,1747000⟩,⟨false,1755696⟩⟩, ⟨⟨true,183598⟩,⟨true,182472⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19446⟩⟩, ⟨⟨true,2113⟩,⟨true,2007⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1995217801751⟩,⟨false,1995736104778⟩⟩,
        ⟨⟨true,183263247879⟩,⟨true,183083649167⟩⟩,
        ⟨⟨false,17334688385⟩,⟨false,17364532417⟩⟩, ⟨⟨true,1690640798⟩,⟨true,1686453092⟩⟩,
        ⟨⟨false,167888265⟩,⟨false,168437217⟩⟩, ⟨⟨true,17107093⟩,⟨true,17037423⟩⟩,
        ⟨⟨false,1756676⟩,⟨false,1765412⟩⟩, ⟨⟨true,184636⟩,⟨true,183501⟩⟩,
        ⟨⟨false,19348⟩,⟨false,19556⟩⟩, ⟨⟨true,2130⟩,⟨true,2017⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2535062425697⟩,⟨false,2535666491121⟩⟩, [
        ⟨⟨false,2525821475378⟩,⟨false,2526433111994⟩⟩,
        ⟨⟨true,207108897135⟩,⟨true,206889477149⟩⟩,
        ⟨⟨false,18414954556⟩,⟨false,18448505778⟩⟩, ⟨⟨true,1738994056⟩,⟨true,1734535757⟩⟩,
        ⟨⟨false,169831089⟩,⟨false,170397532⟩⟩, ⟨⟨true,17159951⟩,⟨true,17089256⟩⟩,
        ⟨⟨false,1754410⟩,⟨false,1763225⟩⟩, ⟨⟨true,184018⟩,⟨true,182839⟩⟩,
        ⟨⟨false,19237⟩,⟨false,19494⟩⟩, ⟨⟨true,2145⟩,⟨true,1991⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2535062425697⟩,⟨false,2535666491121⟩⟩,
        ⟨⟨true,207979450301⟩,⟨true,207759976726⟩⟩,
        ⟨⟨false,18500193187⟩,⟨false,18533821812⟩⟩, ⟨⟨true,1747586849⟩,⟨true,1743113490⟩⟩,
        ⟨⟨false,170711771⟩,⟨false,171280514⟩⟩, ⟨⟨true,17252084⟩,⟨true,17181068⟩⟩,
        ⟨⟨false,1764098⟩,⟨false,1772952⟩⟩, ⟨⟨true,185056⟩,⟨true,183868⟩⟩,
        ⟨⟨false,19348⟩,⟨false,19604⟩⟩, ⟨⟨true,2162⟩,⟨true,2001⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2883677084547⟩,⟨false,2884314736663⟩⟩, [
        ⟨⟨false,2874375861240⟩,⟨false,2875021273431⟩⟩,
        ⟨⟨true,212896614813⟩,⟨true,212653228250⟩⟩,
        ⟨⟨false,18534799443⟩,⟨false,18569341215⟩⟩, ⟨⟨true,1741789060⟩,⟨true,1737295565⟩⟩,
        ⟨⟨false,169898315⟩,⟨false,170466006⟩⟩, ⟨⟨true,17161712⟩,⟨true,17090937⟩⟩,
        ⟨⟨false,1754433⟩,⟨false,1763298⟩⟩, ⟨⟨true,184050⟩,⟨true,182823⟩⟩,
        ⟨⟨false,19221⟩,⟨false,19526⟩⟩, ⟨⟨true,2177⟩,⟨true,1975⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2883677084547⟩,⟨false,2884314736663⟩⟩,
        ⟨⟨true,213768558282⟩,⟨true,213525115339⟩⟩,
        ⟨⟨false,18620071877⟩,⟨false,18654691305⟩⟩, ⟨⟨true,1750382716⟩,⟨true,1745874152⟩⟩,
        ⟨⟨false,170779020⟩,⟨false,171349011⟩⟩, ⟨⟨true,17253845⟩,⟨true,17182749⟩⟩,
        ⟨⟨false,1764121⟩,⟨false,1773025⟩⟩, ⟨⟨true,185088⟩,⟨true,183852⟩⟩,
        ⟨⟨false,19332⟩,⟨false,19636⟩⟩, ⟨⟨true,2194⟩,⟨true,1985⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3102182530520⟩,⟨false,3102842072949⟩⟩, [
        ⟨⟨false,3092855555029⟩,⟨false,3093522984999⟩⟩,
        ⟨⟨true,210109139081⟩,⟨true,209851022275⟩⟩,
        ⟨⟨false,18585964868⟩,⟨false,18620917459⟩⟩, ⟨⟨true,1740716376⟩,⟨true,1736209794⟩⟩,
        ⟨⟨false,169922469⟩,⟨false,170490616⟩⟩, ⟨⟨true,17161160⟩,⟨true,17090329⟩⟩,
        ⟨⟨false,1754427⟩,⟨false,1763341⟩⟩, ⟨⟨true,184066⟩,⟨true,182791⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19558⟩⟩, ⟨⟨true,2193⟩,⟨true,1943⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3102182530520⟩,⟨false,3102842072949⟩⟩,
        ⟨⟨true,210980541198⟩,⟨true,210722371358⟩⟩,
        ⟨⟨false,18671249466⟩,⟨false,18706279770⟩⟩, ⟨⟨true,1749309741⟩,⟨true,1744788091⟩⟩,
        ⟨⟨false,170803183⟩,⟨false,171373628⟩⟩, ⟨⟨true,17253293⟩,⟨true,17182141⟩⟩,
        ⟨⟨false,1764115⟩,⟨false,1773068⟩⟩, ⟨⟨true,185104⟩,⟨true,183820⟩⟩,
        ⟨⟨false,19316⟩,⟨false,19668⟩⟩, ⟨⟨true,2210⟩,⟨true,1953⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3235110413532⟩,⟨false,3235794141632⟩⟩, [
        ⟨⟨false,3225659369889⟩,⟨false,3226351310629⟩⟩,
        ⟨⟨true,204490557348⟩,⟨true,204223146804⟩⟩,
        ⟨⟨false,18833287760⟩,⟨false,18868950050⟩⟩, ⟨⟨true,1729426917⟩,⟨true,1724871532⟩⟩,
        ⟨⟨false,170454610⟩,⟨false,171026033⟩⟩, ⟨⟨true,17135389⟩,⟨true,17064316⟩⟩,
        ⟨⟨false,1755684⟩,⟨false,1764657⟩⟩, ⟨⟨true,184025⟩,⟨true,182701⟩⟩,
        ⟨⟨false,19189⟩,⟨false,19590⟩⟩, ⟨⟨true,2209⟩,⟨true,1911⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3235110413532⟩,⟨false,3235794141632⟩⟩,
        ⟨⟨true,205356295076⟩,⟨true,205088839961⟩⟩,
        ⟨⟨false,18918839484⟩,⟨false,18954579338⟩⟩, ⟨⟨true,1738007347⟩,⟨true,1733436856⟩⟩,
        ⟨⟨false,171335968⟩,⟨false,171909690⟩⟩, ⟨⟨true,17227490⟩,⟨true,17156094⟩⟩,
        ⟨⟨false,1765372⟩,⟨false,1774386⟩⟩, ⟨⟨true,185063⟩,⟨true,183730⟩⟩,
        ⟨⟨false,19300⟩,⟨false,19700⟩⟩, ⟨⟨true,2226⟩,⟨true,1921⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3313602105269⟩,⟨false,3314306639683⟩⟩, [
        ⟨⟨false,3303944450134⟩,⟨false,3304657510109⟩⟩,
        ⟨⟨true,198851159675⟩,⟨true,198577773356⟩⟩,
        ⟨⟨false,19245234216⟩,⟨false,19281676059⟩⟩, ⟨⟨true,1698918530⟩,⟨true,1694283102⟩⟩,
        ⟨⟨false,172743897⟩,⟨false,173323422⟩⟩, ⟨⟨true,16961459⟩,⟨true,16889556⟩⟩,
        ⟨⟨false,1769040⟩,⟨false,1778123⟩⟩, ⟨⟨true,183008⟩,⟨true,181632⟩⟩,
        ⟨⟨false,19248⟩,⟨false,19697⟩⟩, ⟨⟨true,2224⟩,⟨true,1878⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3313602105269⟩,⟨false,3314306639683⟩⟩,
        ⟨⟨true,199701596780⟩,⟨true,199428175124⟩⟩,
        ⟨⟨false,19331934280⟩,⟨false,19368453695⟩⟩, ⟨⟨true,1707411691⟩,⟨true,1702761091⟩⟩,
        ⟨⟨false,173631964⟩,⟨false,174213802⟩⟩, ⟨⟨true,17053037⟩,⟨true,16980809⟩⟩,
        ⟨⟨false,1778770⟩,⟨false,1787894⟩⟩, ⟨⟨true,184043⟩,⟨true,182657⟩⟩,
        ⟨⟨false,19359⟩,⟨false,19807⟩⟩, ⟨⟨true,2241⟩,⟨true,1888⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3358588896684⟩,⟨false,3359309157454⟩⟩, [
        ⟨⟨false,3348696166115⟩,⟨false,3349425176333⟩⟩,
        ⟨⟨true,194289165205⟩,⟨true,194011897767⟩⟩,
        ⟨⟨false,19713551556⟩,⟨false,19750684666⟩⟩, ⟨⟨true,1650501978⟩,⟨true,1645767543⟩⟩,
        ⟨⟨false,177784381⟩,⟨false,178376909⟩⟩, ⟨⟨true,16433173⟩,⟨true,16359535⟩⟩,
        ⟨⟨false,1824765⟩,⟨false,1834093⟩⟩, ⟨⟨true,177111⟩,⟨true,175665⟩⟩,
        ⟨⟨false,19857⟩,⟨false,20357⟩⟩, ⟨⟨true,2179⟩,⟨true,1785⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3358588896684⟩,⟨false,3359309157454⟩⟩,
        ⟨⟨true,195115299589⟩,⟨true,194838003691⟩⟩,
        ⟨⟨false,19802781792⟩,⟨false,19839993106⟩⟩, ⟨⟨true,1658729914⟩,⟨true,1653980122⟩⟩,
        ⟨⟨false,178700434⟩,⟨false,179295312⟩⟩, ⟨⟨true,16521782⟩,⟨true,16447810⟩⟩,
        ⟨⟨false,1834812⟩,⟨false,1844186⟩⟩, ⟨⟨true,178111⟩,⟨true,176654⟩⟩,
        ⟨⟨false,19971⟩,⟨false,20470⟩⟩, ⟨⟨true,2195⟩,⟨true,1793⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3189875139385⟩,⟨false,3191243504568⟩⟩, [
        ⟨⟨false,3171886639801⟩,⟨false,3173261278595⟩⟩,
        ⟨⟨true,336482783450⟩,⟨true,336120951203⟩⟩,
        ⟨⟨false,35835141784⟩,⟨false,35898354751⟩⟩, ⟨⟨true,3852543069⟩,⟨true,3842950891⟩⟩,
        ⟨⟨false,414435084⟩,⟨false,415791507⟩⟩, ⟨⟨true,45117318⟩,⟨true,44933287⟩⟩,
        ⟨⟨false,4896391⟩,⟨false,4920729⟩⟩, ⟨⟨true,539284⟩,⟨true,536101⟩⟩,
        ⟨⟨false,58945⟩,⟨false,59384⟩⟩, ⟨⟨true,6582⟩,⟨true,6493⟩⟩,
        ⟨⟨false,696⟩,⟨false,753⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3189875139385⟩,⟨false,3191243504568⟩⟩,
        ⟨⟨true,338412665125⟩,⟨true,338050093596⟩⟩,
        ⟨⟨false,36043192676⟩,⟨false,36106646470⟩⟩, ⟨⟨true,3875145318⟩,⟨true,3865508599⟩⟩,
        ⟨⟨false,416893289⟩,⟨false,418256680⟩⟩, ⟨⟨true,45387487⟩,⟨true,45202445⟩⟩,
        ⟨⟨false,4925995⟩,⟨false,4950474⟩⟩, ⟨⟨true,542573⟩,⟨true,539366⟩⟩,
        ⟨⟨false,59307⟩,⟨false,59749⟩⟩, ⟨⟨true,6624⟩,⟨true,6534⟩⟩,
        ⟨⟨false,702⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4850914894894⟩,⟨false,4852877739488⟩⟩, [
        ⟨⟨false,4827963008854⟩,⟨false,4829935399452⟩⟩,
        ⟨⟨true,463919611152⟩,⟨true,463398098042⟩⟩,
        ⟨⟨false,45732116905⟩,⟨false,45817380773⟩⟩, ⟨⟨true,4633192581⟩,⟨true,4621047757⟩⟩,
        ⟨⟨false,476237684⟩,⟨false,477866840⟩⟩, ⟨⟨true,50100475⟩,⟨true,49888537⟩⟩,
        ⟨⟨false,5297107⟩,⟨false,5324254⟩⟩, ⟨⟨true,572233⟩,⟨true,568746⟩⟩,
        ⟨⟨false,61606⟩,⟨false,62111⟩⟩, ⟨⟨true,6830⟩,⟨true,6689⟩⟩,
        ⟨⟨false,693⟩,⟨false,798⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4850914894894⟩,⟨false,4852877739488⟩⟩,
        ⟨⟨true,466239878967⟩,⟨true,465717470638⟩⟩,
        ⟨⟨false,45971163840⟩,⟨false,46056715987⟩⟩, ⟨⟨true,4658286926⟩,⟨true,4646090772⟩⟩,
        ⟨⟨false,478896883⟩,⟨false,480533811⟩⟩, ⟨⟨true,50387115⟩,⟨true,50174078⟩⟩,
        ⟨⟨false,5328056⟩,⟨false,5355354⟩⟩, ⟨⟨true,575632⟩,⟨true,572122⟩⟩,
        ⟨⟨false,61980⟩,⟨false,62484⟩⟩, ⟨⟨true,6875⟩,⟨true,6732⟩⟩,
        ⟨⟨false,699⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5687560109575⟩,⟨false,5689763541096⟩⟩, [
        ⟨⟨false,5663634560167⟩,⟨false,5665848708672⟩⟩,
        ⟨⟨true,503652463290⟩,⟨true,503061561913⟩⟩,
        ⟨⟨false,47673726030⟩,⟨false,47765561910⟩⟩, ⟨⟨true,4731335860⟩,⟨true,4718684570⟩⟩,
        ⟨⟨false,481261046⟩,⟨false,482926191⟩⟩, ⟨⟨true,50366385⟩,⟨true,50151967⟩⟩,
        ⟨⟨false,5311130⟩,⟨false,5338470⟩⟩, ⟨⟨true,573024⟩,⟨true,569484⟩⟩,
        ⟨⟨false,61626⟩,⟨false,62179⟩⟩, ⟨⟨true,6862⟩,⟨true,6673⟩⟩,
        ⟨⟨false,677⟩,⟨false,830⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5687560109575⟩,⟨false,5689763541096⟩⟩,
        ⟨⟨true,506021725050⟩,⟨true,505429896670⟩⟩,
        ⟨⟨false,47915292083⟩,⟨false,48007422885⟩⟩, ⟨⟨true,4756562952⟩,⟨true,4743859699⟩⟩,
        ⟨⟨false,483927284⟩,⟨false,485600253⟩⟩, ⟨⟨true,50653410⟩,⟨true,50437886⟩⟩,
        ⟨⟨false,5342100⟩,⟨false,5369592⟩⟩, ⟨⟨true,576424⟩,⟨true,572860⟩⟩,
        ⟨⟨false,62000⟩,⟨false,62552⟩⟩, ⟨⟨true,6907⟩,⟨true,6716⟩⟩,
        ⟨⟨false,683⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6095182008925⟩,⟨false,6097474288956⟩⟩, [
        ⟨⟨false,6071176860963⟩,⟨false,6073480030766⟩⟩,
        ⟨⟨true,510935560672⟩,⟨true,510314581540⟩⟩,
        ⟨⟨false,47832074258⟩,⟨false,47925214088⟩⟩, ⟨⟨true,4735179077⟩,⟨true,4722479348⟩⟩,
        ⟨⟨false,481356840⟩,⟨false,483023751⟩⟩, ⟨⟨true,50368968⟩,⟨true,50154450⟩⟩,
        ⟨⟨false,5311177⟩,⟨false,5338565⟩⟩, ⟨⟨true,573056⟩,⟨true,569468⟩⟩,
        ⟨⟨false,61610⟩,⟨false,62211⟩⟩, ⟨⟨true,6894⟩,⟨true,6657⟩⟩,
        ⟨⟨false,661⟩,⟨false,862⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6095182008925⟩,⟨false,6097474288956⟩⟩,
        ⟨⟨true,513306734900⟩,⟨true,512684823437⟩⟩,
        ⟨⟨false,48073688462⟩,⟨false,48167123602⟩⟩, ⟨⟨true,4760407443⟩,⟨true,4747655736⟩⟩,
        ⟨⟨false,484023110⟩,⟨false,485697848⟩⟩, ⟨⟨true,50655995⟩,⟨true,50440371⟩⟩,
        ⟨⟨false,5342147⟩,⟨false,5369687⟩⟩, ⟨⟨true,576456⟩,⟨true,572844⟩⟩,
        ⟨⟨false,61984⟩,⟨false,62584⟩⟩, ⟨⟨true,6939⟩,⟨true,6700⟩⟩,
        ⟨⟨false,667⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6287275277017⟩,⟨false,6289610639275⟩⟩, [
        ⟨⟨false,6263248966234⟩,⟨false,6265595325229⟩⟩,
        ⟨⟨true,508617033340⟩,⟨true,507982792980⟩⟩,
        ⟨⟨false,47874125299⟩,⟨false,47967590444⟩⟩, ⟨⟨true,4734299986⟩,⟨true,4721590089⟩⟩,
        ⟨⟨false,481376681⟩,⟨false,483043950⟩⟩, ⟨⟨true,50368518⟩,⟨true,50153947⟩⟩,
        ⟨⟨false,5311169⟩,⟨false,5338605⟩⟩, ⟨⟨true,573073⟩,⟨true,569437⟩⟩,
        ⟨⟨false,61594⟩,⟨false,62243⟩⟩, ⟨⟨true,6911⟩,⟨true,6626⟩⟩,
        ⟨⟨false,645⟩,⟨false,894⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6287275277017⟩,⟨false,6289610639275⟩⟩,
        ⟨⟨true,510987764153⟩,⟨true,510352594002⟩⟩,
        ⟨⟨false,48115749514⟩,⟨false,48209509976⟩⟩, ⟨⟨true,4759528112⟩,⟨true,4746766240⟩⟩,
        ⟨⟨false,484042957⟩,⟨false,485718053⟩⟩, ⟨⟨true,50655545⟩,⟨true,50439868⟩⟩,
        ⟨⟨false,5342139⟩,⟨false,5369727⟩⟩, ⟨⟨true,576473⟩,⟨true,572813⟩⟩,
        ⟨⟨false,61968⟩,⟨false,62616⟩⟩, ⟨⟨true,6956⟩,⟨true,6669⟩⟩,
        ⟨⟨false,651⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6374834188056⟩,⟨false,6377198319821⟩⟩, [
        ⟨⟨false,6350726176714⟩,⟨false,6353101518506⟩⟩,
        ⟨⟨true,504918585031⟩,⟨true,504278312004⟩⟩,
        ⟨⟨false,48036988455⟩,⟨false,48130926054⟩⟩, ⟨⟨true,4726848715⟩,⟨true,4714108791⟩⟩,
        ⟨⟨false,481729396⟩,⟨false,483398678⟩⟩, ⟨⟨true,50351332⟩,⟨true,50136601⟩⟩,
        ⟨⟨false,5312008⟩,⟨false,5339496⟩⟩, ⟨⟨true,573053⟩,⟨true,569368⟩⟩,
        ⟨⟨false,61578⟩,⟨false,62275⟩⟩, ⟨⟨true,6927⟩,⟨true,6594⟩⟩,
        ⟨⟨false,629⟩,⟨false,926⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6374834188056⟩,⟨false,6377198319821⟩⟩,
        ⟨⟨true,507285578297⟩,⟨true,506644379982⟩⟩,
        ⟨⟨false,48278789682⟩,⟨false,48373022515⟩⟩, ⟨⟨true,4752068209⟩,⟨true,4739276302⟩⟩,
        ⟨⟨false,484396107⟩,⟨false,486073215⟩⟩, ⟨⟨true,50638335⟩,⟨true,50422501⟩⟩,
        ⟨⟨false,5342979⟩,⟨false,5370619⟩⟩, ⟨⟨true,576453⟩,⟨true,572743⟩⟩,
        ⟨⟨false,61952⟩,⟨false,62648⟩⟩, ⟨⟨true,6972⟩,⟨true,6637⟩⟩,
        ⟨⟨false,635⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6413439128454⟩,⟨false,6415820045105⟩⟩, [
        ⟨⟨false,6389227483045⟩,⟨false,6391619756887⟩⟩,
        ⟨⟨true,502117685963⟩,⟨true,501474550176⟩⟩,
        ⟨⟨false,48243621547⟩,⟨false,48337947052⟩⟩, ⟨⟨true,4711388430⟩,⟨true,4698607809⟩⟩,
        ⟨⟨false,482902112⟩,⟨false,484575316⟩⟩, ⟨⟨true,50261224⟩,⟨true,50046078⟩⟩,
        ⟨⟨false,5318998⟩,⟨false,5346567⟩⟩, ⟨⟨true,572522⟩,⟨true,568788⟩⟩,
        ⟨⟨false,61597⟩,⟨false,62342⟩⟩, ⟨⟨true,6943⟩,⟨true,6562⟩⟩,
        ⟨⟨false,613⟩,⟨false,958⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6413439128454⟩,⟨false,6415820045105⟩⟩,
        ⟨⟨true,504476925497⟩,⟨true,503832868662⟩⟩,
        ⟨⟨false,48486010928⟩,⟨false,48580631790⟩⟩, ⟨⟨true,4736562715⟩,⟨true,4723730078⟩⟩,
        ⟨⟨false,485572341⟩,⟨false,487253376⟩⟩, ⟨⟨true,50547952⟩,⟨true,50331701⟩⟩,
        ⟨⟨false,5349993⟩,⟨false,5377711⟩⟩, ⟨⟨true,575922⟩,⟨true,572160⟩⟩,
        ⟨⟨false,61971⟩,⟨false,62716⟩⟩, ⟨⟨true,6988⟩,⟨true,6605⟩⟩,
        ⟨⟨false,619⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6429903290968⟩,⟨false,6432293146340⟩⟩, [
        ⟨⟨false,6405603026731⟩,⟨false,6408004311239⟩⟩,
        ⟨⟨true,500423351381⟩,⟨true,499778642052⟩⟩,
        ⟨⟨false,48420168532⟩,⟨false,48514749327⟩⟩, ⟨⟨true,4692861416⟩,⟨true,4680042950⟩⟩,
        ⟨⟨false,484860267⟩,⟨false,486538562⟩⟩, ⟨⟨true,50052810⟩,⟨true,49836994⟩⟩,
        ⟨⟨false,5341313⟩,⟨false,5369008⟩⟩, ⟨⟨true,570135⟩,⟨true,566344⟩⟩,
        ⟨⟨false,61833⟩,⟨false,62629⟩⟩, ⟨⟨true,6939⟩,⟨true,6510⟩⟩,
        ⟨⟨false,597⟩,⟨false,990⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6429903290968⟩,⟨false,6432293146340⟩⟩,
        ⟨⟨true,502773290287⟩,⟨true,502127662949⟩⟩,
        ⟨⟨false,48663540877⟩,⟨false,48758417409⟩⟩, ⟨⟨true,4717931072⟩,⟨true,4705060497⟩⟩,
        ⟨⟨false,487541711⟩,⟨false,489227852⟩⟩, ⟨⟨true,50338329⟩,⟨true,50121407⟩⟩,
        ⟨⟨false,5372440⟩,⟨false,5400283⟩⟩, ⟨⟨true,573521⟩,⟨true,569703⟩⟩,
        ⟨⟨false,62210⟩,⟨false,63004⟩⟩, ⟨⟨true,6984⟩,⟨true,6553⟩⟩,
        ⟨⟨false,603⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,708339221740⟩,⟨false,718911448930⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,708339221740⟩,⟨false,718911448930⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z85B1
