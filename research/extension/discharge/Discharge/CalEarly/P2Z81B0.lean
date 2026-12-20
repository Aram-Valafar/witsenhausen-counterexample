import Discharge.CalEarly.P2Z81D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z81B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z81D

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

private def midA : Iv := ⟨⟨false,14873774699197⟩,⟨false,14875854213999⟩⟩
private def halfA : Iv := ⟨⟨false,3800876734482⟩,⟨false,3800924760843⟩⟩
private def midB : Iv := ⟨⟨false,22689900747485⟩,⟨false,22692096475377⟩⟩
private def halfB : Iv := ⟨⟨false,4015249313801⟩,⟨false,4015317500540⟩⟩
private def midDiff : Iv := ⟨⟨true,7816242261381⟩,⟨true,7816126048286⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893042869697⟩,⟨true,3892979508254⟩⟩,
    ⟨⟨false,129442052522⟩,⟨false,129442484347⟩⟩, ⟨⟨false,827281117⟩,⟨false,827379204⟩⟩,
    ⟨⟨true,15628097⟩,⟨true,15627066⟩⟩, ⟨⟨true,779153⟩,⟨true,779085⟩⟩,
    ⟨⟨false,14840⟩,⟨false,14845⟩⟩, ⟨⟨false,822⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892981137104⟩,⟨false,3893041273297⟩⟩,
    ⟨⟨false,132050249257⟩,⟨false,132051247377⟩⟩, ⟨⟨false,1179970699⟩,⟨false,1180068578⟩⟩,
    ⟨⟨true,13613263⟩,⟨true,13613123⟩⟩, ⟨⟨true,1048047⟩,⟨true,1047947⟩⟩,
    ⟨⟨false,10892⟩,⟨false,10896⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1181169064016⟩,⟨false,1181506201272⟩⟩, [
        ⟨⟨false,1174824436030⟩,⟨false,1175165702386⟩⟩,
        ⟨⟨true,121587152502⟩,⟨true,121475488448⟩⟩,
        ⟨⟨false,12640103177⟩,⟨false,12660229152⟩⟩, ⟨⟨true,1326420302⟩,⟨true,1323364028⟩⟩,
        ⟨⟨false,139373190⟩,⟨false,139801237⟩⟩, ⟨⟨true,14819144⟩,⟨true,14761877⟩⟩,
        ⟨⟨false,1571971⟩,⟨false,1579439⟩⟩, ⟨⟨true,169221⟩,⟨true,168242⟩⟩,
        ⟨⟨false,18079⟩,⟨false,18232⟩⟩, ⟨⟨true,1992⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1181169064016⟩,⟨false,1181506201272⟩⟩,
        ⟨⟨true,122251474307⟩,⟨true,122139762873⟩⟩,
        ⟨⟨false,12710064849⟩,⟨false,12730249270⟩⟩, ⟨⟨true,1333842767⟩,⟨true,1330774324⟩⟩,
        ⟨⟨false,140162335⟩,⟨false,140592345⟩⟩, ⟨⟨true,14903902⟩,⟨true,14846344⟩⟩,
        ⟨⟨false,1581056⟩,⟨false,1588565⟩⟩, ⟨⟨true,170208⟩,⟨true,169227⟩⟩,
        ⟨⟨false,18186⟩,⟨false,18338⟩⟩, ⟨⟨true,2002⟩,⟨true,1945⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1991289923343⟩,⟨false,1991806696112⟩⟩, [
        ⟨⟨false,1982661358485⟩,⟨false,1983184597587⟩⟩,
        ⟨⟨true,181937466070⟩,⟨true,181759293849⟩⟩,
        ⟨⟨false,17194203193⟩,⟨false,17223714716⟩⟩, ⟨⟨true,1675560382⟩,⟨true,1671426152⟩⟩,
        ⟨⟨false,166266432⟩,⟨false,166807763⟩⟩, ⟨⟨true,16929506⟩,⟨true,16860865⟩⟩,
        ⟨⟨false,1737303⟩,⟨false,1745910⟩⟩, ⟨⟨true,182476⟩,⟨true,181363⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19317⟩⟩, ⟨⟨true,2101⟩,⟨true,1991⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1991289923343⟩,⟨false,1991806696112⟩⟩,
        ⟨⟨true,182776354254⟩,⟨true,182598129460⟩⟩,
        ⟨⟨false,17277652764⟩,⟨false,17307238304⟩⟩, ⟨⟨true,1684038073⟩,⟨true,1679889192⟩⟩,
        ⟨⟨false,167138511⟩,⟨false,167682105⟩⟩, ⟨⟨true,17020883⟩,⟨true,16951919⟩⟩,
        ⟨⟨false,1746918⟩,⟨false,1755566⟩⟩, ⟨⟨true,183508⟩,⟨true,182388⟩⟩,
        ⟨⟨false,19217⟩,⟨false,19426⟩⟩, ⟨⟨true,2111⟩,⟨true,2005⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2530607560767⟩,⟨false,2531209891859⟩⟩, [
        ⟨⟨false,2521397155330⟩,⟨false,2522006948622⟩⟩,
        ⟨⟨true,206569787115⟩,⟨true,206352048797⟩⟩,
        ⟨⟨false,18354310083⟩,⟨false,18387571272⟩⟩, ⟨⟨true,1732174705⟩,⟨true,1727757732⟩⟩,
        ⟨⟨false,169070402⟩,⟨false,169631308⟩⟩, ⟨⟨true,17073335⟩,⟨true,17003361⟩⟩,
        ⟨⟨false,1744656⟩,⟨false,1753383⟩⟩, ⟨⟨true,182891⟩,⟨true,181726⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19365⟩⟩, ⟨⟨true,2133⟩,⟨true,1975⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2530607560767⟩,⟨false,2531209891859⟩⟩,
        ⟨⟨true,207436931886⟩,⟨true,207219136490⟩⟩,
        ⟨⟨false,18439165946⟩,⟨false,18472504175⟩⟩, ⟨⟨true,1740724181⟩,⟨true,1736292245⟩⟩,
        ⟨⟨false,169946179⟩,⟨false,170509368⟩⟩, ⟨⟨true,17164907⟩,⟨true,17094609⟩⟩,
        ⟨⟨false,1754281⟩,⟨false,1763049⟩⟩, ⟨⟨true,183923⟩,⟨true,182753⟩⟩,
        ⟨⟨false,19217⟩,⟨false,19474⟩⟩, ⟨⟨true,2143⟩,⟨true,1989⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2879102480151⟩,⟨false,2879738313639⟩⟩, [
        ⟨⟨false,2869832155907⟩,⟨false,2870475636885⟩⟩,
        ⟨⟨true,212335403428⟩,⟨true,212093874599⟩⟩,
        ⟨⟨false,18473454665⟩,⟨false,18507697822⟩⟩, ⟨⟨true,1734947905⟩,⟨true,1730496091⟩⟩,
        ⟨⟨false,169136979⟩,⟨false,169699116⟩⟩, ⟨⟨true,17075076⟩,⟨true,17005022⟩⟩,
        ⟨⟨false,1744679⟩,⟨false,1753454⟩⟩, ⟨⟨true,182923⟩,⟨true,181710⟩⟩,
        ⟨⟨false,19091⟩,⟨false,19397⟩⟩, ⟨⟨true,2165⟩,⟨true,1959⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2879102480151⟩,⟨false,2879738313639⟩⟩,
        ⟨⟨true,213203927694⟩,⟨true,212962338982⟩⟩,
        ⟨⟨false,18558344003⟩,⟨false,18592664450⟩⟩, ⟨⟨true,1743498234⟩,⟨true,1739031449⟩⟩,
        ⟨⟨false,170012778⟩,⟨false,170577200⟩⟩, ⟨⟨true,17166648⟩,⟨true,17096270⟩⟩,
        ⟨⟨false,1754304⟩,⟨false,1763120⟩⟩, ⟨⟨true,183955⟩,⟨true,182737⟩⟩,
        ⟨⟨false,19201⟩,⟨false,19506⟩⟩, ⟨⟨true,2175⟩,⟨true,1973⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3097672694994⟩,⟨false,3098330378490⟩⟩, [
        ⟨⟨false,3088376452716⟩,⟨false,3089041910711⟩⟩,
        ⟨⟨true,209534670860⟩,⟨true,209278510639⟩⟩,
        ⟨⟨false,18524952766⟩,⟨false,18559605574⟩⟩, ⟨⟨true,1733866193⟩,⟨true,1729401292⟩⟩,
        ⟨⟨false,169161382⟩,⟨false,169723977⟩⟩, ⟨⟨true,17074516⟩,⟨true,17004407⟩⟩,
        ⟨⟨false,1744674⟩,⟨false,1753497⟩⟩, ⟨⟨true,182939⟩,⟨true,181678⟩⟩,
        ⟨⟨false,19075⟩,⟨false,19429⟩⟩, ⟨⟨true,2181⟩,⟨true,1927⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3097672694994⟩,⟨false,3098330378490⟩⟩,
        ⟨⟨true,210402649257⟩,⟨true,210146432502⟩⟩,
        ⟨⟨false,18609854389⟩,⟨false,18644584552⟩⟩, ⟨⟨true,1742416234⟩,⟨true,1737936357⟩⟩,
        ⟨⟨false,170037189⟩,⟨false,170602066⟩⟩, ⟨⟨true,17166088⟩,⟨true,17095655⟩⟩,
        ⟨⟨false,1754299⟩,⟨false,1763163⟩⟩, ⟨⟨true,183971⟩,⟨true,182705⟩⟩,
        ⟨⟨false,19185⟩,⟨false,19538⟩⟩, ⟨⟨true,2191⟩,⟨true,1941⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3230725996991⟩,⟨false,3231407854469⟩⟩, [
        ⟨⟨false,3221305257637⟩,⟨false,3221995212827⟩⟩,
        ⟨⟨true,203903378845⟩,⟨true,203637977979⟩⟩,
        ⟨⟨false,18773136452⟩,⟨false,18808495342⟩⟩, ⟨⟨true,1722524666⟩,⟨true,1718011141⟩⟩,
        ⟨⟨false,169696547⟩,⟨false,170262406⟩⟩, ⟨⟨true,17048570⟩,⟨true,16978223⟩⟩,
        ⟨⟨false,1745942⟩,⟨false,1754822⟩⟩, ⟨⟨true,182897⟩,⟨true,181588⟩⟩,
        ⟨⟨false,19059⟩,⟨false,19461⟩⟩, ⟨⟨true,2197⟩,⟨true,1895⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3230725996991⟩,⟨false,3231407854469⟩⟩,
        ⟨⟨true,204765666860⟩,⟨true,204500217888⟩⟩,
        ⟨⟨false,18858306709⟩,⟨false,18893742804⟩⟩, ⟨⟨true,1731061686⟩,⟨true,1726533145⟩⟩,
        ⟨⟨false,170573000⟩,⟨false,171141147⟩⟩, ⟨⟨true,17140110⟩,⟨true,17069438⟩⟩,
        ⟨⟨false,1755570⟩,⟨false,1764489⟩⟩, ⟨⟨true,183929⟩,⟨true,182615⟩⟩,
        ⟨⟨false,19169⟩,⟨false,19570⟩⟩, ⟨⟨true,2207⟩,⟨true,1909⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3309343103033⟩,⟨false,3310045776032⟩⟩, [
        ⟨⟨false,3299715116146⟩,⟨false,3300426197865⟩⟩,
        ⟨⟨true,198250712958⟩,⟨true,197979362866⟩⟩,
        ⟨⟨false,19186356027⟩,⟨false,19222491062⟩⟩, ⟨⟨true,1691900117⟩,⟨true,1687306877⟩⟩,
        ⟨⟨false,171996148⟩,⟨false,172570082⟩⟩, ⟨⟨true,16873739⟩,⟨true,16802562⟩⟩,
        ⟨⟨false,1759373⟩,⟨false,1768368⟩⟩, ⟨⟨true,181876⟩,⟨true,180511⟩⟩,
        ⟨⟨false,19118⟩,⟨false,19568⟩⟩, ⟨⟨true,2212⟩,⟨true,1862⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3309343103033⟩,⟨false,3310045776032⟩⟩,
        ⟨⟨true,199097642271⟩,⟨true,198826253241⟩⟩,
        ⟨⟨false,19272679791⟩,⟨false,19308892031⟩⟩, ⟨⟨true,1700349414⟩,⟨true,1695741093⟩⟩,
        ⟨⟨false,172879347⟩,⟨false,173455587⟩⟩, ⟨⟨true,16964754⟩,⟨true,16893252⟩⟩,
        ⟨⟨false,1769045⟩,⟨false,1778075⟩⟩, ⟨⟨true,182901⟩,⟨true,181536⟩⟩,
        ⟨⟨false,19228⟩,⟨false,19677⟩⟩, ⟨⟨true,2222⟩,⟨true,1876⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3354431533448⟩,⟨false,3355149952391⟩⟩, [
        ⟨⟨false,3344567699129⟩,⟨false,3345294749175⟩⟩,
        ⟨⟨true,193676053636⟩,⟨true,193400834306⟩⟩,
        ⟨⟨false,19656214616⟩,⟨false,19693038583⟩⟩, ⟨⟨true,1643299665⟩,⟨true,1638607751⟩⟩,
        ⟨⟨false,177058297⟩,⟨false,177645193⟩⟩, ⟨⟨true,16342923⟩,⟨true,16270015⟩⟩,
        ⟨⟨false,1815390⟩,⟨false,1824634⟩⟩, ⟨⟨true,175946⟩,⟨true,174511⟩⟩,
        ⟨⟨false,19730⟩,⟨false,20230⟩⟩, ⟨⟨true,2166⟩,⟨true,1767⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3354431533448⟩,⟨false,3355149952391⟩⟩,
        ⟨⟨true,194498588088⟩,⟨true,194223336604⟩⟩,
        ⟨⟨false,19745079405⟩,⟨false,19781981213⟩⟩, ⟨⟨true,1651482468⟩,⟨true,1646775288⟩⟩,
        ⟨⟨false,177969629⟩,⟨false,178558864⟩⟩, ⟨⟨true,16430949⟩,⟨true,16357706⟩⟩,
        ⟨⟨false,1825382⟩,⟨false,1834660⟩⟩, ⟨⟨true,176938⟩,⟨true,175501⟩⟩,
        ⟨⟨false,19844⟩,⟨false,20342⟩⟩, ⟨⟨true,2175⟩,⟨true,1781⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3181348685440⟩,⟨false,3182711917454⟩⟩, [
        ⟨⟨false,3163392785279⟩,⟨false,3164762261931⟩⟩,
        ⟨⟨true,335727631459⟩,⟨true,335367143766⟩⟩,
        ⟨⟨false,35770178914⟩,⟨false,35833179087⟩⟩, ⟨⟨true,3847181114⟩,⟨true,3837617356⟩⟩,
        ⟨⟨false,414034190⟩,⟨false,415387163⟩⟩, ⟨⟨true,45092184⟩,⟨true,44908544⟩⟩,
        ⟨⟨false,4895717⟩,⟨false,4920016⟩⟩, ⟨⟨true,539426⟩,⟨true,536245⟩⟩,
        ⟨⟨false,58985⟩,⟨false,59424⟩⟩, ⟨⟨true,6590⟩,⟨true,6499⟩⟩,
        ⟨⟨false,699⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3181348685440⟩,⟨false,3182711917454⟩⟩,
        ⟨⟨true,337654835430⟩,⟨true,337293609903⟩⟩,
        ⟨⟨false,35978028675⟩,⟨false,36041269153⟩⟩, ⟨⟨true,3869770869⟩,⟨true,3860162655⟩⟩,
        ⟨⟨false,416492058⟩,⟨false,417851989⟩⟩, ⟨⟨true,45362427⟩,⟨true,45177775⟩⟩,
        ⟨⟨false,4925345⟩,⟨false,4949777⟩⟩, ⟨⟨true,542716⟩,⟨true,539518⟩⟩,
        ⟨⟨false,59346⟩,⟨false,59794⟩⟩, ⟨⟨true,6630⟩,⟨true,6540⟩⟩,
        ⟨⟨false,704⟩,⟨false,758⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4839172493479⟩,⟨false,4841128318527⟩⟩, [
        ⟨⟨false,4816256771639⟩,⟨false,4818222103256⟩⟩,
        ⟨⟨true,462995817279⟩,⟨true,462476134348⟩⟩,
        ⟨⟨false,45660055423⟩,⟨false,45745051599⟩⟩, ⟨⟨true,4627727670⟩,⟨true,4615616120⟩⟩,
        ⟨⟨false,475864864⟩,⟨false,477490213⟩⟩, ⟨⟨true,50080403⟩,⟨true,49868876⟩⟩,
        ⟨⟨false,5297070⟩,⟨false,5324177⟩⟩, ⟨⟨true,572443⟩,⟨true,568959⟩⟩,
        ⟨⟨false,61656⟩,⟨false,62156⟩⟩, ⟨⟨true,6841⟩,⟨true,6696⟩⟩,
        ⟨⟨false,696⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4839172493479⟩,⟨false,4841128318527⟩⟩,
        ⟨⟨true,465313357699⟩,⟨true,464792781118⟩⟩,
        ⟨⟨false,45898915278⟩,⟨false,45984199165⟩⟩, ⟨⟨true,4652812069⟩,⟨true,4640649269⟩⟩,
        ⟨⟨false,478524047⟩,⟨false,480157159⟩⟩, ⟨⟨true,50367150⟩,⟨true,50154526⟩⟩,
        ⟨⟨false,5328047⟩,⟨false,5355298⟩⟩, ⟨⟨true,575846⟩,⟨true,572344⟩⟩,
        ⟨⟨false,62026⟩,⟨false,62536⟩⟩, ⟨⟨true,6883⟩,⟨true,6738⟩⟩,
        ⟨⟨false,701⟩,⟨false,803⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5674823305991⟩,⟨false,5677019077878⟩⟩, [
        ⟨⟨false,5650933129412⟩,⟨false,5653139576749⟩⟩,
        ⟨⟨true,502722356967⟩,⟨true,502133448044⟩⟩,
        ⟨⟨false,47603250587⟩,⟨false,47694809746⟩⟩, ⟨⟨true,4726040731⟩,⟨true,4713422925⟩⟩,
        ⟨⟨false,480901448⟩,⟨false,482562804⟩⟩, ⟨⟨true,50347243⟩,⟨true,50133226⟩⟩,
        ⟨⟨false,5311150⟩,⟨false,5338455⟩⟩, ⟨⟨true,573236⟩,⟨true,569699⟩⟩,
        ⟨⟨false,61676⟩,⟨false,62224⟩⟩, ⟨⟨true,6873⟩,⟨true,6680⟩⟩,
        ⟨⟨false,680⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5674823305991⟩,⟨false,5677019077878⟩⟩,
        ⟨⟨true,505088976397⟩,⟨true,504499142032⟩⟩,
        ⟨⟨false,47844636182⟩,⟨false,47936489691⟩⟩, ⟨⟨true,4751258340⟩,⟨true,4738588651⟩⟩,
        ⟨⟨false,483567700⟩,⟨false,485236872⟩⟩, ⟨⟨true,50634374⟩,⟨true,50419259⟩⟩,
        ⟨⟨false,5342151⟩,⟨false,5369595⟩⟩, ⟨⟨true,576641⟩,⟨true,573086⟩⟩,
        ⟨⟨false,62046⟩,⟨false,62604⟩⟩, ⟨⟨true,6915⟩,⟨true,6722⟩⟩,
        ⟨⟨false,685⟩,⟨false,835⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6082269800594⟩,⟨false,6084554217936⟩⟩, [
        ⟨⟨false,6058299689788⟩,⟨false,6060594955696⟩⟩,
        ⟨⟨true,510023058872⟩,⟨true,509404120096⟩⟩,
        ⟨⟨false,47762269115⟩,⟨false,47855133306⟩⟩, ⟨⟨true,4729906682⟩,⟨true,4717240304⟩⟩,
        ⟨⟨false,480997978⟩,⟨false,482661105⟩⟩, ⟨⟨true,50349850⟩,⟨true,50135733⟩⟩,
        ⟨⟨false,5311197⟩,⟨false,5338552⟩⟩, ⟨⟨true,573268⟩,⟨true,569683⟩⟩,
        ⟨⟨false,61660⟩,⟨false,62256⟩⟩, ⟨⟨true,6905⟩,⟨true,6664⟩⟩,
        ⟨⟨false,664⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6082269800594⟩,⟨false,6084554217936⟩⟩,
        ⟨⟨true,512391602114⟩,⟨true,511771732554⟩⟩,
        ⟨⟨false,48003703229⟩,⟨false,48096862161⟩⟩, ⟨⟨true,4755125576⟩,⟨true,4742407301⟩⟩,
        ⟨⟨false,483664264⟩,⟨false,485335207⟩⟩, ⟨⟨true,50636981⟩,⟨true,50421767⟩⟩,
        ⟨⟨false,5342198⟩,⟨false,5369692⟩⟩, ⟨⟨true,576673⟩,⟨true,573070⟩⟩,
        ⟨⟨false,62030⟩,⟨false,62636⟩⟩, ⟨⟨true,6947⟩,⟨true,6706⟩⟩,
        ⟨⟨false,669⟩,⟨false,867⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6274428125243⟩,⟨false,6276755560312⟩⟩, [
        ⟨⟨false,6250436968333⟩,⟨false,6252775358180⟩⟩,
        ⟨⟨true,507713913366⟩,⟨true,507081723935⟩⟩,
        ⟨⟨false,47804088006⟩,⟨false,47897276545⟩⟩, ⟨⟨true,4729034030⟩,⟨true,4716357541⟩⟩,
        ⟨⟨false,481017640⟩,⟨false,482681120⟩⟩, ⟨⟨true,50349404⟩,⟨true,50135235⟩⟩,
        ⟨⟨false,5311189⟩,⟨false,5338592⟩⟩, ⟨⟨true,573285⟩,⟨true,569652⟩⟩,
        ⟨⟨false,61644⟩,⟨false,62288⟩⟩, ⟨⟨true,6922⟩,⟨true,6633⟩⟩,
        ⟨⟨false,648⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6274428125243⟩,⟨false,6276755560312⟩⟩,
        ⟨⟨true,510082016432⟩,⟨true,509448898748⟩⟩,
        ⟨⟨false,48045532037⟩,⟨false,48139015320⟩⟩, ⟨⟨true,4754252692⟩,⟨true,4741524299⟩⟩,
        ⟨⟨false,483683932⟩,⟨false,485355228⟩⟩, ⟨⟨true,50636535⟩,⟨true,50421269⟩⟩,
        ⟨⟨false,5342190⟩,⟨false,5369732⟩⟩, ⟨⟨true,576690⟩,⟨true,573039⟩⟩,
        ⟨⟨false,62014⟩,⟨false,62668⟩⟩, ⟨⟨true,6964⟩,⟨true,6675⟩⟩,
        ⟨⟨false,653⟩,⟨false,899⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6362084965111⟩,⟨false,6364441160020⟩⟩, [
        ⟨⟨false,6338012221085⟩,⟨false,6340379583736⟩⟩,
        ⟨⟨true,504016147531⟩,⟨true,503377925093⟩⟩,
        ⟨⟨false,47966725301⟩,⟨false,48060385540⟩⟩, ⟨⟨true,4721601426⟩,⟨true,4708894985⟩⟩,
        ⟨⟨false,481369100⟩,⟨false,483034586⟩⟩, ⟨⟨true,50332296⟩,⟨true,50117968⟩⟩,
        ⟨⟨false,5312019⟩,⟨false,5339480⟩⟩, ⟨⟨true,573266⟩,⟨true,569584⟩⟩,
        ⟨⟨false,61628⟩,⟨false,62320⟩⟩, ⟨⟨true,6938⟩,⟨true,6601⟩⟩,
        ⟨⟨false,632⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6362084965111⟩,⟨false,6364441160020⟩⟩,
        ⟨⟨true,506380522413⟩,⟨true,505741376224⟩⟩,
        ⟨⟨false,48208345712⟩,⟨false,48302300611⟩⟩, ⟨⟨true,4746811491⟩,⟨true,4734053140⟩⟩,
        ⟨⟨false,484035822⟩,⟨false,485709124⟩⟩, ⟨⟨true,50619405⟩,⟨true,50403980⟩⟩,
        ⟨⟨false,5343022⟩,⟨false,5370621⟩⟩, ⟨⟨true,576671⟩,⟨true,572971⟩⟩,
        ⟨⟨false,61998⟩,⟨false,62700⟩⟩, ⟨⟨true,6980⟩,⟨true,6643⟩⟩,
        ⟨⟨false,637⟩,⟨false,931⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6400763601153⟩,⟨false,6403136591943⟩⟩, [
        ⟨⟨false,6376587187022⟩,⟨false,6378971492705⟩⟩,
        ⟨⟨true,501212108616⟩,⟨true,500571021475⟩⟩,
        ⟨⟨false,48173430827⟩,⟨false,48267478941⟩⟩, ⟨⟨true,4706147319⟩,⟨true,4693400220⟩⟩,
        ⟨⟨false,482540487⟩,⟨false,484209892⟩⟩, ⟨⟨true,50242353⟩,⟨true,50027614⟩⟩,
        ⟨⟨false,5318992⟩,⟨false,5346532⟩⟩, ⟨⟨true,572739⟩,⟨true,569005⟩⟩,
        ⟨⟨false,61647⟩,⟨false,62387⟩⟩, ⟨⟨true,6954⟩,⟨true,6569⟩⟩,
        ⟨⟨false,616⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6400763601153⟩,⟨false,6403136591943⟩⟩,
        ⟨⟨true,503568732892⟩,⟨true,502926726229⟩⟩,
        ⟨⟨false,48415638729⟩,⟨false,48509981621⟩⟩, ⟨⟨true,4731312257⟩,⟨true,4718513214⟩⟩,
        ⟨⟨false,485210721⟩,⟨false,486887942⟩⟩, ⟨⟨true,50529187⟩,⟨true,50313348⟩⟩,
        ⟨⟨false,5350017⟩,⟨false,5377696⟩⟩, ⟨⟨true,576140⟩,⟨true,572391⟩⟩,
        ⟨⟨false,62017⟩,⟨false,62767⟩⟩, ⟨⟨true,6996⟩,⟨true,6611⟩⟩,
        ⟨⟨false,621⟩,⟨false,963⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6417272386550⟩,⟨false,6419654330173⟩⟩, [
        ⟨⟨false,6393007215728⟩,⟨false,6395400546258⟩⟩,
        ⟨⟨true,499514157964⟩,⟨true,498871495564⟩⟩,
        ⟨⟨false,48350253125⟩,⟨false,48444556794⟩⟩, ⟨⟨true,4687601918⟩,⟨true,4674816957⟩⟩,
        ⟨⟨false,484499491⟩,⟨false,486173985⟩⟩, ⟨⟨true,50033965⟩,⟨true,49818555⟩⟩,
        ⟨⟨false,5341293⟩,⟨false,5368959⟩⟩, ⟨⟨true,570354⟩,⟨true,566564⟩⟩,
        ⟨⟨false,61883⟩,⟨false,62673⟩⟩, ⟨⟨true,6950⟩,⟨true,6517⟩⟩,
        ⟨⟨false,600⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6417272386550⟩,⟨false,6419654330173⟩⟩,
        ⟨⟨true,501861472419⟩,⟨true,501217893533⟩⟩,
        ⟨⟨false,48593444410⟩,⟨false,48688043240⟩⟩, ⟨⟨true,4712662235⟩,⟨true,4699825243⟩⟩,
        ⟨⟨false,487180931⟩,⟨false,488863256⟩⟩, ⟨⟨true,50319592⟩,⟨true,50103080⟩⟩,
        ⟨⟨false,5372449⟩,⟨false,5400254⟩⟩, ⟨⟨true,573742⟩,⟨true,569936⟩⟩,
        ⟨⟨false,62255⟩,⟨false,63054⟩⟩, ⟨⟨true,6992⟩,⟨true,6559⟩⟩,
        ⟨⟨false,605⟩,⟨false,995⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,613189177029⟩,⟨false,623761404219⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,613189177029⟩,⟨false,623761404219⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z81B0
