import Discharge.CalEarly.P2Z69D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z69B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z69D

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

private def midA : Iv := ⟨⟨false,14823874121491⟩,⟨false,14825953015354⟩⟩
private def halfA : Iv := ⟨⟨false,3799725959027⟩,⟨false,3799773837814⟩⟩
private def midB : Iv := ⟨⟨false,22637214383510⟩,⟨false,22639409227084⟩⟩
private def halfB : Iv := ⟨⟨false,4013614302987⟩,⟨false,4013682373921⟩⟩
private def midDiff : Iv := ⟨⟨true,7813456211731⟩,⟨true,7813340262015⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891600056010⟩,⟨true,3891538128384⟩⟩,
    ⟨⟨false,129431731964⟩,⟨false,129432160404⟩⟩, ⟨⟨false,824933709⟩,⟨false,825031735⟩⟩,
    ⟨⟨true,15652122⟩,⟨true,15651096⟩⟩, ⟨⟨true,777633⟩,⟨true,777565⟩⟩,
    ⟨⟨false,14880⟩,⟨false,14886⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891539103114⟩,⟨false,3891599113739⟩⟩,
    ⟨⟨false,132026341318⟩,⟨false,132027335736⟩⟩, ⟨⟨false,1177622512⟩,⟨false,1177720334⟩⟩,
    ⟨⟨true,13615912⟩,⟨true,13615777⟩⟩, ⟨⟨true,1045795⟩,⟨true,1045696⟩⟩,
    ⟨⟨false,10911⟩,⟨false,10915⟩⟩, ⟨⟨false,1358⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1174194176744⟩,⟨false,1174528534526⟩⟩, [
        ⟨⟨false,1167888409699⟩,⟨false,1168226721820⟩⟩,
        ⟨⟨true,120855681176⟩,⟨true,120746341216⟩⟩,
        ⟨⟨false,12563004267⟩,⟨false,12582675257⟩⟩, ⟨⟨true,1318151703⟩,⟨true,1315165729⟩⟩,
        ⟨⟨false,138496709⟩,⟨false,138914926⟩⟩, ⟨⟨true,14723652⟩,⟨true,14667688⟩⟩,
        ⟨⟨false,1561802⟩,⟨false,1569099⟩⟩, ⟨⟨true,168100⟩,⟨true,167140⟩⟩,
        ⟨⟨false,17960⟩,⟨false,18110⟩⟩, ⟨⟨true,1977⟩,⟨true,1922⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1174194176744⟩,⟨false,1174528534526⟩⟩,
        ⟨⟨true,121515877832⟩,⟨true,121406483612⟩⟩,
        ⟨⟨false,12632524211⟩,⟨false,12652253147⟩⟩, ⟨⟨true,1325526513⟩,⟨true,1322528562⟩⟩,
        ⟨⟨false,139280726⟩,⟨false,139700874⟩⟩, ⟨⟨true,14807846⟩,⟨true,14751602⟩⟩,
        ⟨⟨false,1570825⟩,⟨false,1578163⟩⟩, ⟨⟨true,169075⟩,⟨true,168115⟩⟩,
        ⟨⟨false,18065⟩,⟨false,18213⟩⟩, ⟨⟨true,1991⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1980862009123⟩,⟨false,1981374726975⟩⟩, [
        ⟨⟨false,1972282693445⟩,⟨false,1972801617374⟩⟩,
        ⟨⟨true,180939991871⟩,⟨true,180765549884⟩⟩,
        ⟨⟨false,17096548322⟩,⟨false,17125399288⟩⟩, ⟨⟨true,1665655237⟩,⟨true,1661614691⟩⟩,
        ⟨⟨false,165262160⟩,⟨false,165791252⟩⟩, ⟨⟨true,16823568⟩,⟨true,16756463⟩⟩,
        ⟨⟨false,1726312⟩,⟨false,1734723⟩⟩, ⟨⟨true,181289⟩,⟨true,180192⟩⟩,
        ⟨⟨false,18984⟩,⟨false,19187⟩⟩, ⟨⟨true,2086⟩,⟨true,1982⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1980862009123⟩,⟨false,1981374726975⟩⟩,
        ⟨⟨true,181773942505⟩,⟨true,181599438439⟩⟩,
        ⟨⟨false,17179491619⟩,⟨false,17208415991⟩⟩, ⟨⟨true,1674080080⟩,⟨true,1670025118⟩⟩,
        ⟨⟨false,166128697⟩,⟨false,166660013⟩⟩, ⟨⟨true,16914345⟩,⟨true,16846932⟩⟩,
        ⟨⟨false,1735862⟩,⟨false,1744317⟩⟩, ⟨⟨true,182307⟩,⟨true,181209⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19296⟩⟩, ⟨⟨true,2100⟩,⟨true,1991⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2518777972584⟩,⟨false,2519375707346⟩⟩, [
        ⟨⟨false,2509618566845⟩,⟨false,2510223469806⟩⟩,
        ⟨⟨true,205503069970⟩,⟨true,205289901016⟩⟩,
        ⟨⟨false,18253228757⟩,⟨false,18285752355⟩⟩, ⟨⟨true,1722088613⟩,⟨true,1717770855⟩⟩,
        ⟨⟨false,168056984⟩,⟨false,168605283⟩⟩, ⟨⟨true,16966887⟩,⟨true,16898477⟩⟩,
        ⟨⟨false,1733638⟩,⟨false,1742169⟩⟩, ⟨⟨true,181703⟩,⟨true,180555⟩⟩,
        ⟨⟨false,18984⟩,⟨false,19235⟩⟩, ⟨⟨true,2118⟩,⟨true,1966⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2518777972584⟩,⟨false,2519375707346⟩⟩,
        ⟨⟨true,206365188374⟩,⟨true,206151952164⟩⟩,
        ⟨⟨false,18337573678⟩,⟨false,18370173700⟩⟩, ⟨⟨true,1730584987⟩,⟨true,1726252515⟩⟩,
        ⟨⟨false,168927201⟩,⟨false,169477751⟩⟩, ⟨⟨true,17057860⟩,⟨true,16989138⟩⟩,
        ⟨⟨false,1743199⟩,⟨false,1751773⟩⟩, ⟨⟨true,182721⟩,⟨true,181572⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19344⟩⟩, ⟨⟨true,2132⟩,⟨true,1975⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2866954079923⟩,⟨false,2867585093203⟩⟩, [
        ⟨⟨false,2857734856812⟩,⟨false,2858373216000⟩⟩,
        ⟨⟨true,211260624255⟩,⟨true,211024156276⟩⟩,
        ⟨⟨false,18372186457⟩,⟨false,18405675258⟩⟩, ⟨⟨true,1724856445⟩,⟨true,1720504386⟩⟩,
        ⟨⟨false,168123433⟩,⟨false,168672946⟩⟩, ⟨⟨true,16968622⟩,⟨true,16900134⟩⟩,
        ⟨⟨false,1733661⟩,⟨false,1742240⟩⟩, ⟨⟨true,181735⟩,⟨true,180539⟩⟩,
        ⟨⟨false,18968⟩,⟨false,19267⟩⟩, ⟨⟨true,2150⟩,⟨true,1950⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2866954079923⟩,⟨false,2867585093203⟩⟩,
        ⟨⟨true,212124119637⟩,⟨true,211887581530⟩⟩,
        ⟨⟨false,18456564788⟩,⟨false,18490130256⟩⟩, ⟨⟨true,1733353672⟩,⟨true,1728986886⟩⟩,
        ⟨⟨false,168993673⟩,⟨false,169545438⟩⟩, ⟨⟨true,17059596⟩,⟨true,16990795⟩⟩,
        ⟨⟨false,1743222⟩,⟨false,1751844⟩⟩, ⟨⟨true,182753⟩,⟨true,181556⟩⟩,
        ⟨⟨false,19077⟩,⟨false,19376⟩⟩, ⟨⟨true,2164⟩,⟨true,1959⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3085697012323⟩,⟨false,3086349768360⟩⟩, [
        ⟨⟨false,3076451838962⟩,⟨false,3077112064338⟩⟩,
        ⟨⟨true,208456420384⟩,⟨true,208205601213⟩⟩,
        ⟨⟨false,18423755966⟩,⟨false,18457647620⟩⟩, ⟨⟨true,1723773134⟩,⟨true,1719408167⟩⟩,
        ⟨⟨false,168147876⟩,⟨false,168697838⟩⟩, ⟨⟨true,16968062⟩,⟨true,16899519⟩⟩,
        ⟨⟨false,1733656⟩,⟨false,1742283⟩⟩, ⟨⟨true,181751⟩,⟨true,180507⟩⟩,
        ⟨⟨false,18952⟩,⟨false,19299⟩⟩, ⟨⟨true,2166⟩,⟨true,1918⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3085697012323⟩,⟨false,3086349768360⟩⟩,
        ⟨⟨true,209319369157⟩,⟨true,209068483169⟩⟩,
        ⟨⟨false,18508146598⟩,⟨false,18542114987⟩⟩, ⟨⟨true,1732270070⟩,⟨true,1727890372⟩⟩,
        ⟨⟨false,169018123⟩,⟨false,169570337⟩⟩, ⟨⟨true,17059036⟩,⟨true,16990180⟩⟩,
        ⟨⟨false,1743217⟩,⟨false,1751887⟩⟩, ⟨⟨true,182769⟩,⟨true,181524⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19408⟩⟩, ⟨⟨true,2180⟩,⟨true,1927⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3219085112462⟩,⟨false,3219762011329⟩⟩, [
        ⟨⟨false,3209715120051⟩,⟨false,3210399804816⟩⟩,
        ⟨⟨true,202810564521⟩,⟨true,202550657992⟩⟩,
        ⟨⟨false,18672596469⟩,⟨false,18707181050⟩⟩, ⟨⟨true,1712401068⟩,⟨true,1707988311⟩⟩,
        ⟨⟨false,168684501⟩,⟨false,169237675⟩⟩, ⟨⟨true,16942046⟩,⟨true,16873264⟩⟩,
        ⟨⟨false,1734928⟩,⟨false,1743610⟩⟩, ⟨⟨true,181709⟩,⟨true,180417⟩⟩,
        ⟨⟨false,18936⟩,⟨false,19331⟩⟩, ⟨⟨true,2182⟩,⟨true,1886⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3219085112462⟩,⟨false,3219762011329⟩⟩,
        ⟨⟨true,203667807905⟩,⟨true,203407842861⟩⟩,
        ⟨⟨false,18757256452⟩,⟨false,18791917616⟩⟩, ⟨⟨true,1720884947⟩,⟨true,1716457422⟩⟩,
        ⟨⟨false,169555395⟩,⟨false,170110825⟩⟩, ⟨⟨true,17032985⟩,⟨true,16963893⟩⟩,
        ⟨⟨false,1744489⟩,⟨false,1753217⟩⟩, ⟨⟨true,182727⟩,⟨true,181434⟩⟩,
        ⟨⟨false,19045⟩,⟨false,19440⟩⟩, ⟨⟨true,2196⟩,⟨true,1895⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3298037393748⟩,⟨false,3298735132671⟩⟩, [
        ⟨⟨false,3288459280204⟩,⟨false,3289165109901⟩⟩,
        ⟨⟨true,197133828408⟩,⟨true,196868051293⟩⟩,
        ⟨⟨false,19087572874⟩,⟨false,19122921761⟩⟩, ⟨⟨true,1681646615⟩,⟨true,1677155456⟩⟩,
        ⟨⟨false,170993826⟩,⟨false,171554946⟩⟩, ⟨⟨true,16766479⟩,⟨true,16696883⟩⟩,
        ⟨⟨false,1748418⟩,⟨false,1757210⟩⟩, ⟨⟨true,180681⟩,⟨true,179336⟩⟩,
        ⟨⟨false,18995⟩,⟨false,19438⟩⟩, ⟨⟨true,2197⟩,⟨true,1853⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3298037393748⟩,⟨false,3298735132671⟩⟩,
        ⟨⟨true,197975648487⟩,⟨true,197709821799⟩⟩,
        ⟨⟨false,19173391195⟩,⟨false,19208816675⟩⟩, ⟨⟨true,1690042403⟩,⟨true,1685536419⟩⟩,
        ⟨⟨false,171871492⟩,⟨false,172434890⟩⟩, ⟨⟨true,16856890⟩,⟨true,16786982⟩⟩,
        ⟨⟨false,1758021⟩,⟨false,1766861⟩⟩, ⟨⟨true,181698⟩,⟨true,180349⟩⟩,
        ⟨⟨false,19104⟩,⟨false,19547⟩⟩, ⟨⟨true,2211⟩,⟨true,1862⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3343397782613⟩,⟨false,3344111319788⟩⟩, [
        ⟨⟨false,3333582424947⟩,⟨false,3334304270653⟩⟩,
        ⟨⟨true,192531766202⟩,⟨true,192262156748⟩⟩,
        ⟨⟨false,19560226137⟩,⟨false,19596255792⟩⟩, ⟨⟨true,1632759191⟩,⟨true,1628170674⟩⟩,
        ⟨⟨false,176085639⟩,⟨false,176659536⟩⟩, ⟨⟨true,16232577⟩,⟨true,16161273⟩⟩,
        ⟨⟨false,1804758⟩,⟨false,1813797⟩⟩, ⟨⟨true,174717⟩,⟨true,173303⟩⟩,
        ⟨⟨false,19611⟩,⟨false,20103⟩⟩, ⟨⟨true,2150⟩,⟨true,1758⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3343397782613⟩,⟨false,3344111319788⟩⟩,
        ⟨⟨true,193349048004⟩,⟨true,193079395508⟩⟩,
        ⟨⟨false,19648600309⟩,⟨false,19684707198⟩⟩, ⟨⟨true,1640886946⟩,⟨true,1636283412⟩⟩,
        ⟨⟨false,176991596⟩,⟨false,177567809⟩⟩, ⟨⟨true,16319983⟩,⟨true,16248360⟩⟩,
        ⟨⟨false,1814681⟩,⟨false,1823769⟩⟩, ⟨⟨true,175700⟩,⟨true,174279⟩⟩,
        ⟨⟨false,19722⟩,⟨false,20217⟩⟩, ⟨⟨true,2164⟩,⟨true,1767⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3158743031729⟩,⟨false,3160092680277⟩⟩, [
        ⟨⟨false,3140922323430⟩,⟨false,3142278167120⟩⟩,
        ⟨⟨true,333270741856⟩,⟨true,332913757089⟩⟩,
        ⟨⟨false,35500977069⟩,⟨false,35563363026⟩⟩, ⟨⟨true,3817406433⟩,⟨true,3807936760⟩⟩,
        ⟨⟨false,410746713⟩,⟨false,412086224⟩⟩, ⟨⟨true,44724610⟩,⟨true,44542818⟩⟩,
        ⟨⟨false,4854866⟩,⟨false,4878910⟩⟩, ⟨⟨true,534815⟩,⟨true,531663⟩⟩,
        ⟨⟨false,58470⟩,⟨false,58905⟩⟩, ⟨⟨true,6530⟩,⟨true,6443⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3158743031729⟩,⟨false,3160092680277⟩⟩,
        ⟨⟨true,335183032097⟩,⟨true,334825317469⟩⟩,
        ⟨⟨false,35707175808⟩,⟨false,35769799641⟩⟩, ⟨⟨true,3839812066⟩,⟨true,3830298378⟩⟩,
        ⟨⟨false,413184059⟩,⟨false,414530460⟩⟩, ⟨⟨true,44992540⟩,⟨true,44809751⟩⟩,
        ⟨⟨false,4884233⟩,⟨false,4908411⟩⟩, ⟨⟨true,538075⟩,⟨true,534906⟩⟩,
        ⟨⟨false,58830⟩,⟨false,59266⟩⟩, ⟨⟨true,6572⟩,⟨true,6483⟩⟩,
        ⟨⟨false,697⟩,⟨false,751⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4808029200105⟩,⟨false,4809966444099⟩⟩, [
        ⟨⟨false,4785276635658⟩,⟨false,4787223315136⟩⟩,
        ⟨⟨true,459852092542⟩,⟨true,459337154569⟩⟩,
        ⟨⟨false,45335124631⟩,⟨false,45419335016⟩⟩, ⟨⟨true,4593364777⟩,⟨true,4581367403⟩⟩,
        ⟨⟨false,472200000⟩,⟨false,473809708⟩⟩, ⟨⟨true,49681199⟩,⟨true,49471749⟩⟩,
        ⟨⟨false,5253588⟩,⟨false,5280418⟩⟩, ⟨⟨true,567606⟩,⟨true,564158⟩⟩,
        ⟨⟨false,61120⟩,⟨false,61621⟩⟩, ⟨⟨true,6778⟩,⟨true,6639⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4808029200105⟩,⟨false,4809966444099⟩⟩,
        ⟨⟨true,462152425530⟩,⟨true,461636603234⟩⟩,
        ⟨⟨false,45572144088⟩,⟨false,45656639367⟩⟩, ⟨⟨true,4618249246⟩,⟨true,4606201111⟩⟩,
        ⟨⟨false,474837342⟩,⟨false,476454736⟩⟩, ⟨⟨true,49965522⟩,⟨true,49754988⟩⟩,
        ⟨⟨false,5284294⟩,⟨false,5311269⟩⟩, ⟨⟨true,570981⟩,⟨true,567509⟩⟩,
        ⟨⟨false,61488⟩,⟨false,61991⟩⟩, ⟨⟨true,6821⟩,⟨true,6679⟩⟩,
        ⟨⟨false,693⟩,⟨false,796⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5641036554283⟩,⟨false,5643212047146⟩⟩, [
        ⟨⟨false,5617313210544⟩,⟨false,5619499301712⟩⟩,
        ⟨⟨true,499440550023⟩,⟨true,498856785818⟩⟩,
        ⟨⟨false,47270999359⟩,⟨false,47361734881⟩⟩, ⟨⟨true,4691278905⟩,⟨true,4678778241⟩⟩,
        ⟨⟨false,477214842⟩,⟨false,478860342⟩⟩, ⟨⟨true,49946813⟩,⟨true,49734891⟩⟩,
        ⟨⟨false,5267601⟩,⟨false,5294626⟩⟩, ⟨⟨true,568397⟩,⟨true,564895⟩⟩,
        ⟨⟨false,61140⟩,⟨false,61689⟩⟩, ⟨⟨true,6810⟩,⟨true,6623⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5641036554283⟩,⟨false,5643212047146⟩⟩,
        ⟨⟨true,501789763056⟩,⟨true,501205082913⟩⟩,
        ⟨⟨false,47510533643⟩,⟨false,47601560663⟩⟩, ⟨⟨true,4716295975⟩,⟨true,4703743916⟩⟩,
        ⟨⟨false,479859221⟩,⟨false,481512458⟩⟩, ⟨⟨true,50231518⟩,⟨true,50018511⟩⟩,
        ⟨⟨false,5298328⟩,⟨false,5325498⟩⟩, ⟨⟨true,571773⟩,⟨true,568247⟩⟩,
        ⟨⟨false,61508⟩,⟨false,62059⟩⟩, ⟨⟨true,6853⟩,⟨true,6663⟩⟩,
        ⟨⟨false,677⟩,⟨false,828⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6048016177277⟩,⟨false,6050279776199⟩⟩, [
        ⟨⟨false,6024213067305⟩,⟨false,6026487436819⟩⟩,
        ⟨⟨true,506728753371⟩,⟨true,506115067472⟩⟩,
        ⟨⟨false,47429685152⟩,⟨false,47521720977⟩⟩, ⟨⟨true,4695135437⟩,⟨true,4682586387⟩⟩,
        ⟨⟨false,477311110⟩,⟨false,478958377⟩⟩, ⟨⟨true,49949411⟩,⟨true,49737391⟩⟩,
        ⟨⟨false,5267648⟩,⟨false,5294722⟩⟩, ⟨⟨true,568429⟩,⟨true,564879⟩⟩,
        ⟨⟨false,61124⟩,⟨false,61721⟩⟩, ⟨⟨true,6842⟩,⟨true,6607⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6048016177277⟩,⟨false,6050279776199⟩⟩,
        ⟨⟨true,509079885552⟩,⟨true,508465278375⟩⟩,
        ⟨⟨false,47669267826⟩,⟨false,47761595537⟩⟩, ⟨⟨true,4720153789⟩,⟨true,4707553333⟩⟩,
        ⟨⟨false,479955523⟩,⟨false,481610527⟩⟩, ⟨⟨true,50234117⟩,⟨true,50021012⟩⟩,
        ⟨⟨false,5298375⟩,⟨false,5325594⟩⟩, ⟨⟨true,571805⟩,⟨true,568231⟩⟩,
        ⟨⟨false,61492⟩,⟨false,62091⟩⟩, ⟨⟨true,6885⟩,⟨true,6647⟩⟩,
        ⟨⟨false,661⟩,⟨false,860⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6240347985304⟩,⟨false,6242654430292⟩⟩, [
        ⟨⟨false,6216523800858⟩,⟨false,6218841122464⟩⟩,
        ⟨⟨true,504416592426⟩,⟨true,503789672801⟩⟩,
        ⟨⟨false,47471561046⟩,⟨false,47563921055⟩⟩, ⟨⟨true,4694261600⟩,⟨true,4681702437⟩⟩,
        ⟨⟨false,477330797⟩,⟨false,478978420⟩⟩, ⟨⟨true,49948965⟩,⟨true,49736892⟩⟩,
        ⟨⟨false,5267640⟩,⟨false,5294762⟩⟩, ⟨⟨true,568446⟩,⟨true,564848⟩⟩,
        ⟨⟨false,61108⟩,⟨false,61753⟩⟩, ⟨⟨true,6859⟩,⟨true,6576⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6240347985304⟩,⟨false,6242654430292⟩⟩,
        ⟨⟨true,506767283842⟩,⟨true,506139445465⟩⟩,
        ⟨⟨false,47711153654⟩,⟨false,47803805549⟩⟩, ⟨⟨true,4719279716⟩,⟨true,4706669148⟩⟩,
        ⟨⟨false,479975216⟩,⟨false,481630575⟩⟩, ⟨⟨true,50233671⟩,⟨true,50020513⟩⟩,
        ⟨⟨false,5298367⟩,⟨false,5325634⟩⟩, ⟨⟨true,571822⟩,⟨true,568200⟩⟩,
        ⟨⟨false,61476⟩,⟨false,62123⟩⟩, ⟨⟨true,6902⟩,⟨true,6616⟩⟩,
        ⟨⟨false,645⟩,⟨false,892⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6328266292707⟩,⟨false,6330601471727⟩⟩, [
        ⟨⟨false,6304360282779⟩,⟨false,6306706551507⟩⟩,
        ⟨⟨true,500707885656⟩,⟨true,500074926072⟩⟩,
        ⟨⟨false,47634674525⟩,⟨false,47727506573⟩⟩, ⟨⟨true,4686807557⟩,⟨true,4674218422⟩⟩,
        ⟨⟨false,477683251⟩,⟨false,479332883⟩⟩, ⟨⟨true,49931812⟩,⟨true,49719581⟩⟩,
        ⟨⟨false,5268473⟩,⟨false,5295651⟩⟩, ⟨⟨true,568427⟩,⟨true,564780⟩⟩,
        ⟨⟨false,61092⟩,⟨false,61785⟩⟩, ⟨⟨true,6875⟩,⟨true,6544⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6328266292707⟩,⟨false,6330601471727⟩⟩,
        ⟨⟨true,503054838154⟩,⟨true,502420964327⟩⟩,
        ⟨⟨false,47874444019⟩,⟨false,47967567857⟩⟩, ⟨⟨true,4711817059⟩,⟨true,4699176500⟩⟩,
        ⟨⟨false,480328100⟩,⟨false,481985469⟩⟩, ⟨⟨true,50216494⟩,⟨true,50003176⟩⟩,
        ⟨⟨false,5299202⟩,⟨false,5326523⟩⟩, ⟨⟨true,571802⟩,⟨true,568132⟩⟩,
        ⟨⟨false,61460⟩,⟨false,62155⟩⟩, ⟨⟨true,6918⟩,⟨true,6584⟩⟩,
        ⟨⟨false,629⟩,⟨false,924⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6367141972107⟩,⟨false,6369493976270⟩⟩, [
        ⟨⟨false,6343131785452⟩,⟨false,6345495026896⟩⟩,
        ⟨⟨true,497889846906⟩,⟨true,497254013492⟩⟩,
        ⟨⟨false,47842390912⟩,⟨false,47935612013⟩⟩, ⟨⟨true,4671279485⟩,⟨true,4658649582⟩⟩,
        ⟨⟨false,478860120⟩,⟨false,480513676⟩⟩, ⟨⟨true,49841458⟩,⟨true,49628814⟩⟩,
        ⟨⟨false,5275478⟩,⟨false,5302736⟩⟩, ⟨⟨true,567896⟩,⟨true,564199⟩⟩,
        ⟨⟨false,61111⟩,⟨false,61852⟩⟩, ⟨⟨true,6891⟩,⟨true,6512⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6367141972107⟩,⟨false,6369493976270⟩⟩,
        ⟨⟨true,500229011729⟩,⟨true,499592268312⟩⟩,
        ⟨⟨false,48082750648⟩,⟨false,48176263648⟩⟩, ⟨⟨true,4696243652⟩,⟨true,4683562296⟩⟩,
        ⟨⟨false,481508499⟩,⟨false,483169792⟩⟩, ⟨⟨true,50125865⟩,⟨true,49912131⟩⟩,
        ⟨⟨false,5306230⟩,⟨false,5333629⟩⟩, ⟨⟨true,571271⟩,⟨true,567549⟩⟩,
        ⟨⟨false,61479⟩,⟨false,62223⟩⟩, ⟨⟨true,6934⟩,⟨true,6552⟩⟩,
        ⟨⟨false,613⟩,⟨false,956⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6383770240677⟩,⟨false,6386131235356⟩⟩, [
        ⟨⟨false,6359670679734⟩,⟨false,6362042984083⟩⟩,
        ⟨⟨true,496179840471⟩,⟨true,495542424570⟩⟩,
        ⟨⟨false,48020444057⟩,⟨false,48113922090⟩⟩, ⟨⟨true,4652607563⟩,⟨true,4639939616⟩⟩,
        ⟨⟨false,480832214⟩,⟨false,482490883⟩⟩, ⟨⟨true,49631708⟩,⟨true,49418390⟩⟩,
        ⟨⟨false,5297921⟩,⟨false,5325305⟩⟩, ⟨⟨true,565496⟩,⟨true,561744⟩⟩,
        ⟨⟨false,61349⟩,⟨false,62139⟩⟩, ⟨⟨true,6887⟩,⟨true,6460⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6383770240677⟩,⟨false,6386131235356⟩⟩,
        ⟨⟨true,498509631992⟩,⟨true,497871309137⟩⟩,
        ⟨⟨false,48261793747⟩,⟨false,48355564057⟩⟩, ⟨⟨true,4677466430⟩,⟨true,4664746940⟩⟩,
        ⟨⟨false,483491873⟩,⟨false,485158293⟩⟩, ⟨⟨true,49914900⟩,⟨true,49700488⟩⟩,
        ⟨⟨false,5328807⟩,⟨false,5356331⟩⟩, ⟨⟨true,568856⟩,⟨true,565079⟩⟩,
        ⟨⟨false,61718⟩,⟨false,62514⟩⟩, ⟨⟨true,6930⟩,⟨true,6500⟩⟩,
        ⟨⟨false,597⟩,⟨false,988⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,359455724465⟩,⟨false,370027951656⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,359455724465⟩,⟨false,370027951656⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z69B0
