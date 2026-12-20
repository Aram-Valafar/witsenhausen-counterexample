import Discharge.CalEarly.P2Z99D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z99B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z99D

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

private def midA : Iv := ⟨⟨false,14948653470349⟩,⟨false,14950733917238⟩⟩
private def halfA : Iv := ⟨⟨false,3802609508848⟩,⟨false,3802657757103⟩⟩
private def midB : Iv := ⟨⟨false,22768969965035⟩,⟨false,22771167021619⟩⟩
private def halfB : Iv := ⟨⟨false,4017706985835⟩,⟨false,4017775347283⟩⟩
private def midDiff : Iv := ⟨⟨true,7820433104382⟩,⟨true,7820316494684⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895212633543⟩,⟨true,3895147121615⟩⟩,
    ⟨⟨false,129457686541⟩,⟨false,129458123471⟩⟩, ⟨⟨false,830799543⟩,⟨false,830897725⟩⟩,
    ⟨⟨true,15592294⟩,⟨true,15591256⟩⟩, ⟨⟨true,781433⟩,⟨true,781363⟩⟩,
    ⟨⟨false,14780⟩,⟨false,14786⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895149729793⟩,⟨false,3895210057736⟩⟩,
    ⟨⟨false,132086276699⟩,⟨false,132087280392⟩⟩, ⟨⟨false,1183495624⟩,⟨false,1183593591⟩⟩,
    ⟨⟨true,13609522⟩,⟨true,13609374⟩⟩, ⟨⟨true,1051442⟩,⟨true,1051342⟩⟩,
    ⟨⟨false,10863⟩,⟨false,10867⟩⟩, ⟨⟨false,1371⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1191723424854⟩,⟨false,1192064782089⟩⟩, [
        ⟨⟨false,1185319963391⟩,⟨false,1185665715486⟩⟩,
        ⟨⟨true,122694289934⟩,⟨true,122579093111⟩⟩,
        ⟨⟨false,12756824139⟩,⟨false,12777641913⟩⟩, ⟨⟨true,1338941582⟩,⟨true,1335778386⟩⟩,
        ⟨⟨false,140700710⟩,⟨false,141143720⟩⟩, ⟨⟨true,14963816⟩,⟨true,14904564⟩⟩,
        ⟨⟨false,1587383⟩,⟨false,1595106⟩⟩, ⟨⟨true,170925⟩,⟨true,169914⟩⟩,
        ⟨⟨false,18263⟩,⟨false,18419⟩⟩, ⟨⟨true,2012⟩,⟨true,1952⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1191723424854⟩,⟨false,1192064782089⟩⟩,
        ⟨⟨true,123364858386⟩,⟨true,123249624658⟩⟩,
        ⟨⟨false,12827454877⟩,⟨false,12848331849⟩⟩, ⟨⟨true,1346436238⟩,⟨true,1343260595⟩⟩,
        ⟨⟨false,141497618⟩,⟨false,141942648⟩⟩, ⟨⟨true,15049423⟩,⟨true,14989877⟩⟩,
        ⟨⟨false,1596560⟩,⟨false,1604323⟩⟩, ⟨⟨true,171921⟩,⟨true,170907⟩⟩,
        ⟨⟨false,18368⟩,⟨false,18525⟩⟩, ⟨⟨true,2026⟩,⟨true,1964⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2007058781905⟩,⟨false,2007581708359⟩⟩, [
        ⟨⟨false,1998355686081⟩,⟨false,1998885474151⟩⟩,
        ⟨⟨true,183446431007⟩,⟨true,183262595577⟩⟩,
        ⟨⟨false,17341985028⟩,⟨false,17372499908⟩⟩, ⟨⟨true,1690555368⟩,⟨true,1686278753⟩⟩,
        ⟨⟨false,167787162⟩,⟨false,168347104⟩⟩, ⟨⟨true,17089978⟩,⟨true,17018991⟩⟩,
        ⟨⟨false,1753961⟩,⟨false,1762852⟩⟩, ⟨⟨true,184287⟩,⟨true,183132⟩⟩,
        ⟨⟨false,19301⟩,⟨false,19512⟩⟩, ⟨⟨true,2121⟩,⟨true,2012⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2007058781905⟩,⟨false,2007581708359⟩⟩,
        ⟨⟨true,184292793789⟩,⟨true,184108920227⟩⟩,
        ⟨⟨false,17426201262⟩,⟨false,17456791064⟩⟩, ⟨⟨true,1699113089⟩,⟨true,1694821513⟩⟩,
        ⟨⟨false,168667626⟩,⟨false,169229899⟩⟩, ⟨⟨true,17182261⟩,⟨true,17110944⟩⟩,
        ⟨⟨false,1763669⟩,⟨false,1772606⟩⟩, ⟨⟨true,185328⟩,⟨true,184169⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19620⟩⟩, ⟨⟨true,2135⟩,⟨true,2024⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2548488830667⟩,⟨false,2549098135130⟩⟩, [
        ⟨⟨false,2539201253846⟩,⟨false,2539818466731⟩⟩,
        ⟨⟨true,208183152527⟩,⟨true,207958484268⟩⟩,
        ⟨⟨false,18507260125⟩,⟨false,18541640989⟩⟩, ⟨⟨true,1747442742⟩,⟨true,1742875005⟩⟩,
        ⟨⟨false,170604942⟩,⟨false,171185011⟩⟩, ⟨⟨true,17234575⟩,⟨true,17162220⟩⟩,
        ⟨⟨false,1761355⟩,⟨false,1770365⟩⟩, ⟨⟨true,184705⟩,⟨true,183498⟩⟩,
        ⟨⟨false,19301⟩,⟨false,19560⟩⟩, ⟨⟨true,2153⟩,⟨true,1996⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2548488830667⟩,⟨false,2549098135130⟩⟩,
        ⟨⟨true,209057905908⟩,⟨true,208833196030⟩⟩,
        ⟨⟨false,18592889681⟩,⟨false,18627348522⟩⟩, ⟨⟨true,1756072620⟩,⟨true,1751489616⟩⟩,
        ⟨⟨false,171489124⟩,⟨false,172071549⟩⟩, ⟨⟨true,17327051⟩,⟨true,17254367⟩⟩,
        ⟨⟨false,1771071⟩,⟨false,1780130⟩⟩, ⟨⟨true,185746⟩,⟨true,184536⟩⟩,
        ⟨⟨false,19408⟩,⟨false,19668⟩⟩, ⟨⟨true,2167⟩,⟨true,2008⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2897463314919⟩,⟨false,2898106460130⟩⟩, [
        ⟨⟨false,2888115666533⟩,⟨false,2888766916858⟩⟩,
        ⟨⟨true,213960902630⟩,⟨true,213711704929⟩⟩,
        ⟨⟨false,18626686143⟩,⟨false,18662074215⟩⟩, ⟨⟨true,1750224028⟩,⟨true,1745620642⟩⟩,
        ⟨⟨false,170671714⟩,⟨false,171253040⟩⟩, ⟨⟨true,17236321⟩,⟨true,17163887⟩⟩,
        ⟨⟨false,1761378⟩,⟨false,1770437⟩⟩, ⟨⟨true,184737⟩,⟨true,183482⟩⟩,
        ⟨⟨false,19285⟩,⟨false,19592⟩⟩, ⟨⟨true,2185⟩,⟨true,1980⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2897463314919⟩,⟨false,2898106460130⟩⟩,
        ⟨⟨true,214837039296⟩,⟨true,214587797274⟩⟩,
        ⟨⟨false,18712349281⟩,⟨false,18747815578⟩⟩, ⟨⟨true,1758854763⟩,⟨true,1754236100⟩⟩,
        ⟨⟨false,171555917⟩,⟨false,172139601⟩⟩, ⟨⟨true,17328798⟩,⟨true,17256034⟩⟩,
        ⟨⟨false,1771094⟩,⟨false,1780202⟩⟩, ⟨⟨true,185778⟩,⟨true,184520⟩⟩,
        ⟨⟨false,19392⟩,⟨false,19700⟩⟩, ⟨⟨true,2199⟩,⟨true,1992⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3115774454923⟩,⟨false,3116439611743⟩⟩, [
        ⟨⟨false,3106400936760⟩,⟨false,3107074331041⟩⟩,
        ⟨⟨true,211165371292⟩,⟨true,210901122809⟩⟩,
        ⟨⟨false,18678077328⟩,⟨false,18713885215⟩⟩, ⟨⟨true,1749144716⟩,⟨true,1744527970⟩⟩,
        ⟨⟨false,170696064⟩,⟨false,171277850⟩⟩, ⟨⟨true,17235764⟩,⟨true,17163273⟩⟩,
        ⟨⟨false,1761373⟩,⟨false,1770480⟩⟩, ⟨⟨true,184753⟩,⟨true,183450⟩⟩,
        ⟨⟨false,19269⟩,⟨false,19624⟩⟩, ⟨⟨true,2201⟩,⟨true,1948⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3115774454923⟩,⟨false,3116439611743⟩⟩,
        ⟨⟨true,212040963200⟩,⟨true,211776673785⟩⟩,
        ⟨⟨false,18763752724⟩,⟨false,18799638900⟩⟩, ⟨⟨true,1757775160⟩,⟨true,1753143134⟩⟩,
        ⟨⟨false,171580273⟩,⟨false,172164418⟩⟩, ⟨⟨true,17328241⟩,⟨true,17255420⟩⟩,
        ⟨⟨false,1771089⟩,⟨false,1780245⟩⟩, ⟨⟨true,185794⟩,⟨true,184488⟩⟩,
        ⟨⟨false,19376⟩,⟨false,19732⟩⟩, ⟨⟨true,2215⟩,⟨true,1960⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3248326507285⟩,⟨false,3249015884871⟩⟩, [
        ⟨⟨false,3238828973782⟩,⟨false,3239526921962⟩⟩,
        ⟨⟨true,205555875575⟩,⟨true,205282158135⟩⟩,
        ⟨⟨false,18925278358⟩,⟨false,18961811919⟩⟩, ⟨⟨true,1737848868⟩,⟨true,1733182247⟩⟩,
        ⟨⟨false,171229045⟩,⟨false,171814174⟩⟩, ⟨⟨true,17209926⟩,⟨true,17137192⟩⟩,
        ⟨⟨false,1762635⟩,⟨false,1771800⟩⟩, ⟨⟨true,184712⟩,⟨true,183360⟩⟩,
        ⟨⟨false,19253⟩,⟨false,19656⟩⟩, ⟨⟨true,2217⟩,⟨true,1916⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3248326507285⟩,⟨false,3249015884871⟩⟩,
        ⟨⟨true,206425799538⟩,⟨true,206152049798⟩⟩,
        ⟨⟨false,19011221320⟩,⟨false,19047833016⟩⟩, ⟨⟨true,1746466343⟩,⟨true,1741784404⟩⟩,
        ⟨⟨false,172113899⟩,⟨false,172701391⟩⟩, ⟨⟨true,17302371⟩,⟨true,17229305⟩⟩,
        ⟨⟨false,1772353⟩,⟨false,1781566⟩⟩, ⟨⟨true,185752⟩,⟨true,184398⟩⟩,
        ⟨⟨false,19360⟩,⟨false,19764⟩⟩, ⟨⟨true,2231⟩,⟨true,1928⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3326442859131⟩,⟨false,3327153015449⟩⟩, [
        ⟨⟨false,3316739382931⟩,⟨false,3317458429930⟩⟩,
        ⟨⟨true,199939165174⟩,⟨true,199659382067⟩⟩,
        ⟨⟨false,19335874037⟩,⟨false,19373201259⟩⟩, ⟨⟨true,1707418308⟩,⟨true,1702670027⟩⟩,
        ⟨⟨false,173514127⟩,⟨false,174107521⟩⟩, ⟨⟨true,17036191⟩,⟨true,16962616⟩⟩,
        ⟨⟨false,1775986⟩,⟨false,1785262⟩⟩, ⟨⟨true,183695⟩,⟨true,182291⟩⟩,
        ⟨⟨false,19312⟩,⟨false,19763⟩⟩, ⟨⟨true,2232⟩,⟨true,1883⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3326442859131⟩,⟨false,3327153015449⟩⟩,
        ⟨⟨true,200793826918⟩,⟨true,200514021006⟩⟩,
        ⟨⟨false,19422963274⟩,⟨false,19460368642⟩⟩, ⟨⟨true,1715948607⟩,⟨true,1711184944⟩⟩,
        ⟨⟨false,174405688⟩,⟨false,175001458⟩⟩, ⟨⟨true,17128116⟩,⟨true,17054206⟩⟩,
        ⟨⟨false,1785744⟩,⟨false,1795068⟩⟩, ⟨⟨true,184733⟩,⟨true,183324⟩⟩,
        ⟨⟨false,19419⟩,⟨false,19871⟩⟩, ⟨⟨true,2246⟩,⟨true,1895⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3371125860399⟩,⟨false,3371851684419⟩⟩, [
        ⟨⟨false,3361188618755⟩,⟨false,3361923562670⟩⟩,
        ⟨⟨true,195405355148⟩,⟨true,195121648609⟩⟩,
        ⟨⟨false,19801566857⟩,⟨false,19839595009⟩⟩, ⟨⟨true,1659245597⟩,⟨true,1654396706⟩⟩,
        ⟨⟨false,178532063⟩,⟨false,179138689⟩⟩, ⟨⟨true,16509973⟩,⟨true,16434633⟩⟩,
        ⟨⟨false,1831523⟩,⟨false,1841051⟩⟩, ⟨⟨true,177817⟩,⟨true,176340⟩⟩,
        ⟨⟨false,19919⟩,⟨false,20423⟩⟩, ⟨⟨true,2187⟩,⟨true,1790⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3371125860399⟩,⟨false,3371851684419⟩⟩,
        ⟨⟨true,196235835803⟩,⟨true,195952113619⟩⟩,
        ⟨⟨false,19891175021⟩,⟨false,19929281955⟩⟩, ⟨⟨true,1667511695⟩,⟨true,1662647236⟩⟩,
        ⟨⟨false,179451515⟩,⟨false,180060555⟩⟩, ⟨⟨true,16598937⟩,⟨true,16523257⟩⟩,
        ⟨⟨false,1841598⟩,⟨false,1851174⟩⟩, ⟨⟨true,178821⟩,⟨true,177340⟩⟩,
        ⟨⟨false,20031⟩,⟨false,20533⟩⟩, ⟨⟨true,2201⟩,⟨true,1800⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3215617240908⟩,⟨false,3217001137187⟩⟩, [
        ⟨⟨false,3197456262997⟩,⟨false,3198846479537⟩⟩,
        ⟨⟨true,339453353524⟩,⟨true,339087531106⟩⟩,
        ⟨⟨false,36178538426⟩,⟨false,36242474378⟩⟩, ⟨⟨true,3892362287⟩,⟨true,3882655159⟩⟩,
        ⟨⟨false,419024244⟩,⟨false,420397726⟩⟩, ⟨⟨true,45650309⟩,⟨true,45463847⟩⟩,
        ⟨⟨false,4957768⟩,⟨false,4982448⟩⟩, ⟨⟨true,546436⟩,⟨true,543205⟩⟩,
        ⟨⟨false,59771⟩,⟨false,60213⟩⟩, ⟨⟨true,6679⟩,⟨true,6589⟩⟩,
        ⟨⟨false,708⟩,⟨false,764⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3215617240908⟩,⟨false,3217001137187⟩⟩,
        ⟨⟨true,341403188015⟩,⟨true,341036615637⟩⟩,
        ⟨⟨false,36388894293⟩,⟨false,36453074234⟩⟩, ⟨⟨true,3915231614⟩,⟨true,3905479345⟩⟩,
        ⟨⟨false,421513273⟩,⟨false,422893827⟩⟩, ⟨⟨true,45924060⟩,⟨true,45736578⟩⟩,
        ⟨⟨false,4987788⟩,⟨false,5012601⟩⟩, ⟨⟨true,549774⟩,⟨true,546524⟩⟩,
        ⟨⟨false,60137⟩,⟨false,60584⟩⟩, ⟨⟨true,6719⟩,⟨true,6628⟩⟩,
        ⟨⟨false,714⟩,⟨false,769⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4886352039259⟩,⟨false,4888336115037⟩⟩, [
        ⟨⟨false,4863188916071⟩,⟨false,4865182606994⟩⟩,
        ⟨⟨true,467760613804⟩,⟨true,467233708043⟩⟩,
        ⟨⟨false,46152755324⟩,⟨false,46238948192⟩⟩, ⟨⟨true,4679855348⟩,⟨true,4667569874⟩⟩,
        ⟨⟨false,481426475⟩,⟨false,483075644⟩⟩, ⟨⟨true,50686446⟩,⟨true,50471754⟩⟩,
        ⟨⟨false,5363108⟩,⟨false,5390631⟩⟩, ⟨⟨true,579793⟩,⟨true,576255⟩⟩,
        ⟨⟨false,62467⟩,⟨false,62976⟩⟩, ⟨⟨true,6932⟩,⟨true,6792⟩⟩,
        ⟨⟨false,705⟩,⟨false,809⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4886352039259⟩,⟨false,4888336115037⟩⟩,
        ⟨⟨true,470104257350⟩,⟨true,469576443770⟩⟩,
        ⟨⟨false,46394408103⟩,⟨false,46480892941⟩⟩, ⟨⟨true,4705243272⟩,⟨true,4692905787⟩⟩,
        ⟨⟨false,484118817⟩,⟨false,485775873⟩⟩, ⟨⟨true,50976873⟩,⟨true,50761071⟩⟩,
        ⟨⟨false,5394490⟩,⟨false,5422156⟩⟩, ⟨⟨true,583246⟩,⟨true,579686⟩⟩,
        ⟨⟨false,62842⟩,⟨false,63355⟩⟩, ⟨⟨true,6972⟩,⟨true,6831⟩⟩,
        ⟨⟨false,711⟩,⟨false,814⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5725990669096⟩,⟨false,5728217263575⟩⟩, [
        ⟨⟨false,5701847541241⟩,⟨false,5704084928868⟩⟩,
        ⟨⟨true,507695563923⟩,⟨true,507098825350⟩⟩,
        ⟨⟨false,48107004242⟩,⟨false,48199817555⟩⟩, ⟨⟨true,4778771078⟩,⟨true,4765974839⟩⟩,
        ⟨⟨false,486495910⟩,⟨false,488181419⟩⟩, ⟨⟨true,50955133⟩,⟨true,50737933⟩⟩,
        ⟨⟨false,5377294⟩,⟨false,5405013⟩⟩, ⟨⟨true,580593⟩,⟨true,577001⟩⟩,
        ⟨⟨false,62487⟩,⟨false,63044⟩⟩, ⟨⟨true,6964⟩,⟨true,6776⟩⟩,
        ⟨⟨false,689⟩,⟨false,841⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5725990669096⟩,⟨false,5728217263575⟩⟩,
        ⟨⟨true,510088587049⟩,⟨true,509490908594⟩⟩,
        ⟨⟨false,48351199252⟩,⟨false,48444311238⟩⟩, ⟨⟨true,4804293131⟩,⟨true,4791444248⟩⟩,
        ⟨⟨false,489195377⟩,⟨false,490888819⟩⟩, ⟨⟨true,51245950⟩,⟨true,51027633⟩⟩,
        ⟨⟨false,5408698⟩,⟨false,5436560⟩⟩, ⟨⟨true,584048⟩,⟨true,580433⟩⟩,
        ⟨⟨false,62862⟩,⟨false,63423⟩⟩, ⟨⟨true,7004⟩,⟨true,6815⟩⟩,
        ⟨⟨false,695⟩,⟨false,846⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6134139858509⟩,⟨false,6136455913333⟩⟩, [
        ⟨⟨false,6109916543273⟩,⟨false,6112243565584⟩⟩,
        ⟨⟨true,515015090056⟩,⟨true,514388157493⟩⟩,
        ⟨⟨false,48266524157⟩,⟨false,48360649676⟩⟩, ⟨⟨true,4782651226⟩,⟨true,4769806140⟩⟩,
        ⟨⟨false,486592836⟩,⟨false,488280130⟩⟩, ⟨⟨true,50957749⟩,⟨true,50740451⟩⟩,
        ⟨⟨false,5377341⟩,⟨false,5405110⟩⟩, ⟨⟨true,580625⟩,⟨true,576985⟩⟩,
        ⟨⟨false,62471⟩,⟨false,63076⟩⟩, ⟨⟨true,6996⟩,⟨true,6760⟩⟩,
        ⟨⟨false,673⟩,⟨false,873⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6134139858509⟩,⟨false,6136455913333⟩⟩,
        ⟨⟨true,517410044036⟩,⟨true,516782166224⟩⟩,
        ⟨⟨false,48510767887⟩,⟨false,48605192472⟩⟩, ⟨⟨true,4808174571⟩,⟨true,4795276824⟩⟩,
        ⟨⟨false,489292336⟩,⟨false,490987564⟩⟩, ⟨⟨true,51248570⟩,⟨true,51030152⟩⟩,
        ⟨⟨false,5408745⟩,⟨false,5436657⟩⟩, ⟨⟨true,584080⟩,⟨true,580417⟩⟩,
        ⟨⟨false,62846⟩,⟨false,63455⟩⟩, ⟨⟨true,7036⟩,⟨true,6799⟩⟩,
        ⟨⟨false,679⟩,⟨false,878⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6326037956257⟩,⟨false,6328397287195⟩⟩, [
        ⟨⟨false,6301793637421⟩,⟨false,6304164042343⟩⟩,
        ⟨⟨true,512710464856⟩,⟨true,512070255727⟩⟩,
        ⟨⟨false,48308257630⟩,⟨false,48402707765⟩⟩, ⟨⟨true,4781780347⟩,⟨true,4768925150⟩⟩,
        ⟨⟨false,486612456⟩,⟨false,488300110⟩⟩, ⟨⟨true,50957303⟩,⟨true,50739955⟩⟩,
        ⟨⟨false,5377332⟩,⟨false,5405150⟩⟩, ⟨⟨true,580642⟩,⟨true,576954⟩⟩,
        ⟨⟨false,62455⟩,⟨false,63108⟩⟩, ⟨⟨true,7013⟩,⟨true,6729⟩⟩,
        ⟨⟨false,657⟩,⟨false,905⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6326037956257⟩,⟨false,6328397287195⟩⟩,
        ⟨⟨true,515104979548⟩,⟨true,514463827702⟩⟩,
        ⟨⟨false,48552511260⟩,⟨false,48647260463⟩⟩, ⟨⟨true,4807303459⟩,⟨true,4794395600⟩⟩,
        ⟨⟨false,489311962⟩,⟨false,491007548⟩⟩, ⟨⟨true,51248124⟩,⟨true,51029654⟩⟩,
        ⟨⟨false,5408736⟩,⟨false,5436697⟩⟩, ⟨⟨true,584097⟩,⟨true,580386⟩⟩,
        ⟨⟨false,62830⟩,⟨false,63487⟩⟩, ⟨⟨true,7053⟩,⟨true,6768⟩⟩,
        ⟨⟨false,663⟩,⟨false,910⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6413303478655⟩,⟨false,6415691608021⟩⟩, [
        ⟨⟨false,6388977929337⟩,⟨false,6391377345456⟩⟩,
        ⟨⟨true,509029070955⟩,⟨true,508382839050⟩⟩,
        ⟨⟨false,48470182459⟩,⟨false,48565103813⟩⟩, ⟨⟨true,4774379807⟩,⟨true,4761494705⟩⟩,
        ⟨⟨false,486962432⟩,⟨false,488652088⟩⟩, ⟨⟨true,50940266⟩,⟨true,50722761⟩⟩,
        ⟨⟨false,5378159⟩,⟨false,5406034⟩⟩, ⟨⟨true,580623⟩,⟨true,576886⟩⟩,
        ⟨⟨false,62439⟩,⟨false,63140⟩⟩, ⟨⟨true,7029⟩,⟨true,6697⟩⟩,
        ⟨⟨false,641⟩,⟨false,937⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6413303478655⟩,⟨false,6415691608021⟩⟩,
        ⟨⟨true,511419873523⟩,⟨true,510772703385⟩⟩,
        ⟨⟨false,48714611724⟩,⟨false,48809832063⟩⟩, ⟨⟨true,4799894363⟩,⟨true,4786956583⟩⟩,
        ⟨⟨false,489662362⟩,⟨false,491359955⟩⟩, ⟨⟨true,51231063⟩,⟨true,51012439⟩⟩,
        ⟨⟨false,5409563⟩,⟨false,5437582⟩⟩, ⟨⟨true,584078⟩,⟨true,580318⟩⟩,
        ⟨⟨false,62814⟩,⟨false,63519⟩⟩, ⟨⟨true,7069⟩,⟨true,6736⟩⟩,
        ⟨⟨false,647⟩,⟨false,942⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6451687971207⟩,⟨false,6454092852491⟩⟩, [
        ⟨⟨false,6427259508092⟩,⟨false,6429675822651⟩⟩,
        ⟨⟨true,506245931301⟩,⟨true,505596848248⟩⟩,
        ⟨⟨false,48675378918⟩,⟨false,48770686400⟩⟩, ⟨⟨true,4759036120⟩,⟨true,4746110525⟩⟩,
        ⟨⟨false,488125641⟩,⟨false,489819195⟩⟩, ⟨⟨true,50850937⟩,⟨true,50633023⟩⟩,
        ⟨⟨false,5385086⟩,⟨false,5413041⟩⟩, ⟨⟨true,580100⟩,⟨true,576312⟩⟩,
        ⟨⟨false,62458⟩,⟨false,63207⟩⟩, ⟨⟨true,7045⟩,⟨true,6665⟩⟩,
        ⟨⟨false,625⟩,⟨false,969⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6451687971207⟩,⟨false,6454092852491⟩⟩,
        ⟨⟨true,508629038596⟩,⟨true,507979021526⟩⟩,
        ⟨⟨false,48920391570⟩,⟨false,49015998160⟩⟩, ⟨⟨true,4784505856⟩,⟨true,4771527549⟩⟩,
        ⟨⟨false,490829057⟩,⟨false,492530551⟩⟩, ⟨⟨true,51141459⟩,⟨true,50922425⟩⟩,
        ⟨⟨false,5416512⟩,⟨false,5444612⟩⟩, ⟨⟨true,583554⟩,⟨true,579741⟩⟩,
        ⟨⟨false,62833⟩,⟨false,63586⟩⟩, ⟨⟨true,7085⟩,⟨true,6704⟩⟩,
        ⟨⟨false,631⟩,⟨false,974⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6468018862813⟩,⟨false,6470432640588⟩⟩, [
        ⟨⟨false,6443502562712⟩,⟨false,6445927845212⟩⟩,
        ⟨⟨true,504565931877⟩,⟨true,503915284315⟩⟩,
        ⟨⟨false,48850368275⟩,⟨false,48945929277⟩⟩, ⟨⟨true,4740679138⟩,⟨true,4727715966⟩⟩,
        ⟨⟨false,490065149⟩,⟨false,491763756⟩⟩, ⟨⟨true,50644580⟩,⟨true,50426000⟩⟩,
        ⟨⟨false,5407174⟩,⟨false,5435253⟩⟩, ⟨⟨true,577738⟩,⟨true,573895⟩⟩,
        ⟨⟨false,62693⟩,⟨false,63491⟩⟩, ⟨⟨true,7041⟩,⟨true,6613⟩⟩,
        ⟨⟨false,609⟩,⟨false,1001⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6468018862813⟩,⟨false,6470432640588⟩⟩,
        ⟨⟨true,506939823896⟩,⟨true,506288245333⟩⟩,
        ⟨⟨false,49096354535⟩,⟨false,49192215011⟩⟩, ⟨⟨true,4766045276⟩,⟨true,4753029300⟩⟩,
        ⟨⟨false,492779663⟩,⟨false,494486224⟩⟩, ⟨⟨true,50933904⟩,⟨true,50714202⟩⟩,
        ⟨⟨false,5438731⟩,⟨false,5466954⟩⟩, ⟨⟨true,581180⟩,⟨true,577307⟩⟩,
        ⟨⟨false,63069⟩,⟨false,63870⟩⟩, ⟨⟨true,7081⟩,⟨true,6652⟩⟩,
        ⟨⟨false,615⟩,⟨false,1006⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,993789355874⟩,⟨false,1004361583064⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,993789355874⟩,⟨false,1004361583064⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z99B0
