import Discharge.CalEarly.P2Z74D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z74B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z74D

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

private def midA : Iv := ⟨⟨false,14844664219691⟩,⟨false,14846743372268⟩⟩
private def halfA : Iv := ⟨⟨false,3800205019874⟩,⟨false,3800252960141⟩⟩
private def midB : Iv := ⟨⟨false,22659164462096⟩,⟨false,22661359674103⟩⟩
private def halfB : Iv := ⟨⟨false,4014295222527⟩,⟨false,4014363341698⟩⟩
private def midDiff : Iv := ⟨⟨true,7814616301836⟩,⟨true,7814500242403⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892200868585⟩,⟨true,3892138343477⟩⟩,
    ⟨⟨false,129436022285⟩,⟨false,129436452135⟩⟩, ⟨⟨false,825911970⟩,⟨false,826010022⟩⟩,
    ⟨⟨true,15642097⟩,⟨true,15641068⟩⟩, ⟨⟨true,778267⟩,⟨true,778198⟩⟩,
    ⟨⟨false,14863⟩,⟨false,14869⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892139590843⟩,⟨false,3892199653679⟩⟩,
    ⟨⟨false,132036292214⟩,⟨false,132037288174⟩⟩, ⟨⟨false,1178600753⟩,⟨false,1178698600⟩⟩,
    ⟨⟨true,13614793⟩,⟨true,13614656⟩⟩, ⟨⟨true,1046731⟩,⟨true,1046633⟩⟩,
    ⟨⟨false,10903⟩,⟨false,10907⟩⟩, ⟨⟨false,1360⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1177094448381⟩,⟨false,1177429961013⟩⟩, [
        ⟨⟨false,1170772524205⟩,⟨false,1171112063722⟩⟩,
        ⟨⟨true,121159821004⟩,⟨true,121049515632⟩⟩,
        ⟨⟨false,12595059702⟩,⟨false,12614919679⟩⟩, ⟨⟨true,1321589327⟩,⟨true,1318574156⟩⟩,
        ⟨⟨false,138861085⟩,⟨false,139283386⟩⟩, ⟨⟨true,14763350⟩,⟨true,14706842⟩⟩,
        ⟨⟨false,1566031⟩,⟨false,1573398⟩⟩, ⟨⟨true,168562⟩,⟨true,167595⟩⟩,
        ⟨⟨false,18008⟩,⟨false,18162⟩⟩, ⟨⟨true,1983⟩,⟨true,1925⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1177094448381⟩,⟨false,1177429961013⟩⟩,
        ⟨⟨true,121821732679⟩,⟨true,121711375903⟩⟩,
        ⟨⟨false,12664763281⟩,⟨false,12684681413⟩⟩, ⟨⟨true,1328983950⟩,⟨true,1325956719⟩⟩,
        ⟨⟨false,139647232⟩,⟨false,140071477⟩⟩, ⟨⟨true,14847776⟩,⟨true,14790986⟩⟩,
        ⟨⟨false,1575079⟩,⟨false,1582489⟩⟩, ⟨⟨true,169545⟩,⟨true,168577⟩⟩,
        ⟨⟨false,18113⟩,⟨false,18267⟩⟩, ⟨⟨true,1995⟩,⟨true,1934⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1985198786464⟩,⟨false,1985713189305⟩⟩, [
        ⟨⟨false,1976598992651⟩,⟨false,1977119709655⟩⟩,
        ⟨⟨true,181354784126⟩,⟨true,181178792171⟩⟩,
        ⟨⟨false,17137154101⟩,⟨false,17166279511⟩⟩, ⟨⟨true,1669773541⟩,⟨true,1665694076⟩⟩,
        ⟨⟨false,165679685⟩,⟨false,166213861⟩⟩, ⟨⟨true,16867609⟩,⟨true,16799862⟩⟩,
        ⟨⟨false,1730884⟩,⟨false,1739373⟩⟩, ⟨⟨true,181780⟩,⟨true,180676⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19244⟩⟩, ⟨⟨true,2092⟩,⟨true,1985⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1985198786464⟩,⟨false,1985713189305⟩⟩,
        ⟨⟨true,182190787678⟩,⟨true,182014737595⟩⟩,
        ⟨⟨false,17220307877⟩,⟨false,17249506949⟩⟩, ⟨⟨true,1678220354⟩,⟨true,1674126375⟩⟩,
        ⟨⟨false,166548522⟩,⟨false,167084941⟩⟩, ⟨⟨true,16958637⟩,⟨true,16890575⟩⟩,
        ⟨⟨false,1740459⟩,⟨false,1748996⟩⟩, ⟨⟨true,182805⟩,⟨true,181701⟩⟩,
        ⟨⟨false,19143⟩,⟨false,19352⟩⟩, ⟨⟨true,2104⟩,⟨true,1994⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2523698141206⟩,⟨false,2524297786085⟩⟩, [
        ⟨⟨false,2514517528896⟩,⟨false,2515124464095⟩⟩,
        ⟨⟨true,205946678851⟩,⟨true,205731610777⟩⟩,
        ⟨⟨false,18295260383⟩,⟨false,18328090474⟩⟩, ⟨⟨true,1726282207⟩,⟨true,1721923231⟩⟩,
        ⟨⟨false,168478313⟩,⟨false,169031849⟩⟩, ⟨⟨true,17011139⟩,⟨true,16942078⟩⟩,
        ⟨⟨false,1738222⟩,⟨false,1746829⟩⟩, ⟨⟨true,182194⟩,⟨true,181039⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19292⟩⟩, ⟨⟨true,2124⟩,⟨true,1969⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2523698141206⟩,⟨false,2524297786085⟩⟩,
        ⟨⟨true,206810887126⟩,⟨true,206595756034⟩⟩,
        ⟨⟨false,18379817725⟩,⟨false,18412724497⟩⟩, ⟨⟨true,1734800657⟩,⟨true,1730426859⟩⟩,
        ⟨⟨false,169350842⟩,⟨false,169906640⟩⟩, ⟨⟨true,17102364⟩,⟨true,17032981⟩⟩,
        ⟨⟨false,1747807⟩,⟨false,1756463⟩⟩, ⟨⟨true,183220⟩,⟨true,182064⟩⟩,
        ⟨⟨false,19143⟩,⟨false,19400⟩⟩, ⟨⟨true,2136⟩,⟨true,1978⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2872006999807⟩,⟨false,2872640016332⟩⟩, [
        ⟨⟨false,2862766527898⟩,⟨false,2863407015600⟩⟩,
        ⟨⟨true,211707589686⟩,⟨true,211469017900⟩⟩,
        ⟨⟨false,18414295875⟩,⟨false,18448098153⟩⟩, ⟨⟨true,1729052275⟩,⟨true,1724658770⟩⟩,
        ⟨⟨false,168544816⟩,⟨false,169099572⟩⟩, ⟨⟨true,17012878⟩,⟨true,16943735⟩⟩,
        ⟨⟨false,1738245⟩,⟨false,1746900⟩⟩, ⟨⟨true,182226⟩,⟨true,181023⟩⟩,
        ⟨⟨false,19018⟩,⟨false,19324⟩⟩, ⟨⟨true,2156⟩,⟨true,1953⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2872006999807⟩,⟨false,2872640016332⟩⟩,
        ⟨⟨true,212573175989⟩,⟨true,212334538336⟩⟩,
        ⟨⟨false,18498886656⟩,⟨false,18532765860⟩⟩, ⟨⟨true,1737571577⟩,⟨true,1733163241⟩⟩,
        ⟨⟨false,169417366⟩,⟨false,169974386⟩⟩, ⟨⟨true,17104103⟩,⟨true,17034640⟩⟩,
        ⟨⟨false,1747830⟩,⟨false,1756534⟩⟩, ⟨⟨true,183252⟩,⟨true,182048⟩⟩,
        ⟨⟨false,19127⟩,⟨false,19432⟩⟩, ⟨⟨true,2168⟩,⟨true,1962⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3090677966458⟩,⟨false,3091332770378⟩⟩, [
        ⟨⟨false,3081411557731⟩,⟨false,3082073957743⟩⟩,
        ⟨⟨true,208904832566⟩,⟨true,208651792768⟩⟩,
        ⟨⟨false,18465835619⟩,⟨false,18500043585⟩⟩, ⟨⟨true,1727969631⟩,⟨true,1723563145⟩⟩,
        ⟨⟨false,168569242⟩,⟨false,169124449⟩⟩, ⟨⟨true,17012318⟩,⟨true,16943120⟩⟩,
        ⟨⟨false,1738240⟩,⟨false,1746943⟩⟩, ⟨⟨true,182242⟩,⟨true,180991⟩⟩,
        ⟨⟨false,19002⟩,⟨false,19356⟩⟩, ⟨⟨true,2172⟩,⟨true,1921⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3090677966458⟩,⟨false,3091332770378⟩⟩,
        ⟨⟨true,209769872567⟩,⟨true,209516770238⟩⟩,
        ⟨⟨false,18550438697⟩,⟨false,18584723650⟩⟩, ⟨⟨true,1736488640⟩,⟨true,1732067320⟩⟩,
        ⟨⟨false,169441799⟩,⟨false,169999272⟩⟩, ⟨⟨true,17103543⟩,⟨true,17034025⟩⟩,
        ⟨⟨false,1747825⟩,⟨false,1756577⟩⟩, ⟨⟨true,183268⟩,⟨true,182016⟩⟩,
        ⟨⟨false,19111⟩,⟨false,19464⟩⟩, ⟨⟨true,2184⟩,⟨true,1930⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3223926505929⟩,⟨false,3224605465661⟩⟩, [
        ⟨⟨false,3214535412391⟩,⟨false,3215222287542⟩⟩,
        ⟨⟨true,203265048185⟩,⟨true,203002857050⟩⟩,
        ⟨⟨false,18714402277⟩,⟨false,18749308667⟩⟩, ⟨⟨true,1716610298⟩,⟨true,1712155674⟩⟩,
        ⟨⟨false,169105258⟩,⟨false,169663700⟩⟩, ⟨⟨true,16986332⟩,⟨true,16916894⟩⟩,
        ⟨⟨false,1739511⟩,⟨false,1748270⟩⟩, ⟨⟨true,182200⟩,⟨true,180901⟩⟩,
        ⟨⟨false,18986⟩,⟨false,19388⟩⟩, ⟨⟨true,2188⟩,⟨true,1889⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3223926505929⟩,⟨false,3224605465661⟩⟩,
        ⟨⟨true,204124389057⟩,⟨true,203862143739⟩⟩,
        ⟨⟨false,18799274411⟩,⟨false,18834257635⟩⟩, ⟨⟨true,1725116264⟩,⟨true,1720646772⟩⟩,
        ⟨⟨false,169978461⟩,⟨false,170539172⟩⟩, ⟨⟨true,17077524⟩,⟨true,17007765⟩⟩,
        ⟨⟨false,1749097⟩,⟨false,1757904⟩⟩, ⟨⟨true,183226⟩,⟨true,181926⟩⟩,
        ⟨⟨false,19095⟩,⟨false,19496⟩⟩, ⟨⟨true,2200⟩,⟨true,1898⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3302739000478⟩,⟨false,3303438790042⟩⟩, [
        ⟨⟨false,3293140150170⟩,⟨false,3293848162590⟩⟩,
        ⟨⟨true,197598351063⟩,⟨true,197330256472⟩⟩,
        ⟨⟨false,19128645934⟩,⟨false,19164321579⟩⟩, ⟨⟨true,1685910028⟩,⟨true,1681376450⟩⟩,
        ⟨⟨false,171410525⟩,⟨false,171976972⟩⟩, ⟨⟨true,16811071⟩,⟨true,16740814⟩⟩,
        ⟨⟨false,1752978⟩,⟨false,1761847⟩⟩, ⟨⟨true,181175⟩,⟨true,179823⟩⟩,
        ⟨⟨false,19045⟩,⟨false,19495⟩⟩, ⟨⟨true,2203⟩,⟨true,1856⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3302739000478⟩,⟨false,3303438790042⟩⟩,
        ⟨⟨true,198442295576⟩,⟨true,198174155840⟩⟩,
        ⟨⟨false,19214674392⟩,⟨false,19250426872⟩⟩, ⟨⟨true,1694328058⟩,⟨true,1689779552⟩⟩,
        ⟨⟨false,172290491⟩,⟨false,172859223⟩⟩, ⟨⟨true,16901737⟩,⟨true,16831158⟩⟩,
        ⟨⟨false,1762604⟩,⟨false,1771524⟩⟩, ⟨⟨true,182197⟩,⟨true,180844⟩⟩,
        ⟨⟨false,19154⟩,⟨false,19603⟩⟩, ⟨⟨true,2215⟩,⟨true,1865⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3347985910303⟩,⟨false,3348701476308⟩⟩, [
        ⟨⟨false,3338150398672⟩,⟨false,3338874407232⟩⟩,
        ⟨⟨true,193007723299⟩,⟨true,192735780921⟩⟩,
        ⟨⟨false,19600133040⟩,⟨false,19636492878⟩⟩, ⟨⟨true,1637142352⟩,⟨true,1632510865⟩⟩,
        ⟨⟨false,176489959⟩,⟨false,177069263⟩⟩, ⟨⟨true,16278455⟩,⟨true,16206482⟩⟩,
        ⟨⟨false,1809182⟩,⟨false,1818299⟩⟩, ⟨⟨true,175226⟩,⟨true,173801⟩⟩,
        ⟨⟨false,19659⟩,⟨false,20160⟩⟩, ⟨⟨true,2157⟩,⟨true,1761⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3347985910303⟩,⟨false,3348701476308⟩⟩,
        ⟨⟨true,193827189384⟩,⟨true,193555208486⟩⟩,
        ⟨⟨false,19688711165⟩,⟨false,19725148473⟩⟩, ⟨⟨true,1645292987⟩,⟨true,1640646388⟩⟩,
        ⟨⟨false,177398153⟩,⟨false,177979776⟩⟩, ⟨⟨true,16366125⟩,⟨true,16293823⟩⟩,
        ⟨⟨false,1819130⟩,⟨false,1828297⟩⟩, ⟨⟨true,176214⟩,⟨true,174788⟩⟩,
        ⟨⟨false,19771⟩,⟨false,20270⟩⟩, ⟨⟨true,2168⟩,⟨true,1770⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3168138869527⟩,⟨false,3169494159475⟩⟩, [
        ⟨⟨false,3150261978655⟩,⟨false,3151623484301⟩⟩,
        ⟨⟨true,334291846033⟩,⟨true,333933406527⟩⟩,
        ⟨⟨false,35612851175⟩,⟨false,35675492203⟩⟩, ⟨⟨true,3829779149⟩,⟨true,3820270405⟩⟩,
        ⟨⟨false,412112708⟩,⟨false,413457810⟩⟩, ⟨⟨true,44877336⟩,⟨true,44694771⟩⟩,
        ⟨⟨false,4871840⟩,⟨false,4895990⟩⟩, ⟨⟨true,536732⟩,⟨true,533563⟩⟩,
        ⟨⟨false,58683⟩,⟨false,59122⟩⟩, ⟨⟨true,6556⟩,⟨true,6466⟩⟩,
        ⟨⟨false,695⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3168138869527⟩,⟨false,3169494159475⟩⟩,
        ⟨⟨true,336210333602⟩,⟨true,335851160927⟩⟩,
        ⟨⟨false,35819735940⟩,⟨false,35882615845⟩⟩, ⟨⟨true,3852261282⟩,⟨true,3842708337⟩⟩,
        ⟨⟨false,414558580⟩,⟨false,415910603⟩⟩, ⟨⟨true,45146222⟩,⟨true,44962661⟩⟩,
        ⟨⟨false,4901312⟩,⟨false,4925598⟩⟩, ⟨⟨true,540004⟩,⟨true,536821⟩⟩,
        ⟨⟨false,59046⟩,⟨false,59484⟩⟩, ⟨⟨true,6595⟩,⟨true,6506⟩⟩,
        ⟨⟨false,700⟩,⟨false,756⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4820975647848⟩,⟨false,4822920609763⟩⟩, [
        ⟨⟨false,4798155272701⟩,⟨false,4800109699637⟩⟩,
        ⟨⟨true,461158809416⟩,⟨true,460641900638⟩⟩,
        ⟨⟨false,45470170979⟩,⟨false,45554707715⟩⟩, ⟨⟨true,4607645115⟩,⟨true,4595600321⟩⟩,
        ⟨⟨false,473722889⟩,⟨false,475339090⟩⟩, ⟨⟨true,49847074⟩,⟨true,49636755⟩⟩,
        ⟨⟨false,5271657⟩,⟨false,5298602⟩⟩, ⟨⟨true,569618⟩,⟨true,566148⟩⟩,
        ⟨⟨false,61340⟩,⟨false,61845⟩⟩, ⟨⟨true,6805⟩,⟨true,6662⟩⟩,
        ⟨⟨false,691⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4820975647848⟩,⟨false,4822920609763⟩⟩,
        ⟨⟨true,463466293376⟩,⟨true,462948496404⟩⟩,
        ⟨⟨false,45707955190⟩,⟨false,45792777988⟩⟩, ⟨⟨true,4632612654⟩,⟨true,4620516896⟩⟩,
        ⟨⟨false,476369303⟩,⟨false,477993233⟩⟩, ⟨⟨true,50132397⟩,⟨true,49921001⟩⟩,
        ⟨⟨false,5302472⟩,⟨false,5329563⟩⟩, ⟨⟨true,573004⟩,⟨true,569518⟩⟩,
        ⟨⟨false,61715⟩,⟨false,62214⟩⟩, ⟨⟨true,6845⟩,⟨true,6703⟩⟩,
        ⟨⟨false,697⟩,⟨false,801⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5655082981734⟩,⟨false,5657266898421⟩⟩, [
        ⟨⟨false,5631290298231⟩,⟨false,5633484845284⟩⟩,
        ⟨⟨true,500804718099⟩,⟨true,500218816902⟩⟩,
        ⟨⟨false,47409091171⟩,⟨false,47500168772⟩⟩, ⟨⟨true,4705725191⟩,⟨true,4693175872⟩⟩,
        ⟨⟨false,478746776⟩,⟨false,480398857⟩⟩, ⟨⟨true,50113195⟩,⟨true,49900402⟩⟩,
        ⟨⟨false,5285699⟩,⟨false,5312842⟩⟩, ⟨⟨true,570410⟩,⟨true,566886⟩⟩,
        ⟨⟨false,61360⟩,⟨false,61913⟩⟩, ⟨⟨true,6837⟩,⟨true,6646⟩⟩,
        ⟨⟨false,675⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5655082981734⟩,⟨false,5657266898421⟩⟩,
        ⟨⟨true,503161164868⟩,⟨true,502574343791⟩⟩,
        ⟨⟨false,47649394744⟩,⟨false,47740765031⟩⟩, ⟨⟨true,4730825584⟩,⟨true,4718224670⟩⟩,
        ⟨⟨false,481400241⟩,⟨false,483060101⟩⟩, ⟨⟨true,50398905⟩,⟨true,50185025⟩⟩,
        ⟨⟨false,5316537⟩,⟨false,5343823⟩⟩, ⟨⟨true,573797⟩,⟨true,570256⟩⟩,
        ⟨⟨false,61735⟩,⟨false,62282⟩⟩, ⟨⟨true,6877⟩,⟨true,6687⟩⟩,
        ⟨⟨false,681⟩,⟨false,833⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6062256980181⟩,⟨false,6064529227278⟩⟩, [
        ⟨⟨false,6038384460523⟩,⟨false,6040667510619⟩⟩,
        ⟨⟨true,508098124256⟩,⟨true,507482256388⟩⟩,
        ⟨⟨false,47567915455⟩,⟨false,47660295325⟩⟩, ⟨⟨true,4709585640⟩,⟨true,4696987866⟩⟩,
        ⟨⟨false,478843153⟩,⟨false,480497002⟩⟩, ⟨⟨true,50115796⟩,⟨true,49902904⟩⟩,
        ⟨⟨false,5285746⟩,⟨false,5312938⟩⟩, ⟨⟨true,570442⟩,⟨true,566870⟩⟩,
        ⟨⟨false,61344⟩,⟨false,61945⟩⟩, ⟨⟨true,6869⟩,⟨true,6630⟩⟩,
        ⟨⟨false,659⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6062256980181⟩,⟨false,6064529227278⟩⟩,
        ⟨⟨true,510456492116⟩,⟨true,509839699024⟩⟩,
        ⟨⟨false,47808267469⟩,⟨false,47900940421⟩⟩, ⟨⟨true,4734687317⟩,⟨true,4722037931⟩⟩,
        ⟨⟨false,481496653⟩,⟨false,483158279⟩⟩, ⟨⟨true,50401508⟩,⟨true,50187529⟩⟩,
        ⟨⟨false,5316584⟩,⟨false,5343919⟩⟩, ⟨⟨true,573829⟩,⟨true,570240⟩⟩,
        ⟨⟨false,61719⟩,⟨false,62314⟩⟩, ⟨⟨true,6909⟩,⟨true,6671⟩⟩,
        ⟨⟨false,665⟩,⟨false,865⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6254516503617⟩,⟨false,6256831668247⟩⟩, [
        ⟨⟨false,6230622921311⟩,⟨false,6232948995044⟩⟩,
        ⟨⟨true,505787219938⟩,⟨true,505158111307⟩⟩,
        ⟨⟨false,47609767594⟩,⟨false,47702471710⟩⟩, ⟨⟨true,4708712294⟩,⟨true,4696104410⟩⟩,
        ⟨⟨false,478862828⟩,⟨false,480517036⟩⟩, ⟨⟨true,50115350⟩,⟨true,49902405⟩⟩,
        ⟨⟨false,5285738⟩,⟨false,5312978⟩⟩, ⟨⟨true,570459⟩,⟨true,566839⟩⟩,
        ⟨⟨false,61328⟩,⟨false,61977⟩⟩, ⟨⟨true,6886⟩,⟨true,6599⟩⟩,
        ⟨⟨false,643⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6254516503617⟩,⟨false,6256831668247⟩⟩,
        ⟨⟨true,508145147276⟩,⟨true,507515115952⟩⟩,
        ⟨⟨false,47850129533⟩,⟨false,47943126739⟩⟩, ⟨⟨true,4733813739⟩,⟨true,4721154239⟩⟩,
        ⟨⟨false,481516336⟩,⟨false,483178318⟩⟩, ⟨⟨true,50401062⟩,⟨true,50187030⟩⟩,
        ⟨⟨false,5316576⟩,⟨false,5343959⟩⟩, ⟨⟨true,573846⟩,⟨true,570209⟩⟩,
        ⟨⟨false,61703⟩,⟨false,62346⟩⟩, ⟨⟨true,6926⟩,⟨true,6640⟩⟩,
        ⟨⟨false,649⟩,⟨false,897⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6342325808948⟩,⟨false,6344669718377⟩⟩, [
        ⟨⟨false,6318350500538⟩,⟨false,6320705532110⟩⟩,
        ⟨⟨true,502083074456⟩,⟨true,501447928763⟩⟩,
        ⟨⟨false,47772682542⟩,⟨false,47865858561⟩⟩, ⟨⟨true,4701267193⟩,⟨true,4688629338⟩⟩,
        ⟨⟨false,479214869⟩,⟨false,480871083⟩⟩, ⟨⟨true,50098214⟩,⟨true,49885111⟩⟩,
        ⟨⟨false,5286570⟩,⟨false,5313867⟩⟩, ⟨⟨true,570440⟩,⟨true,566771⟩⟩,
        ⟨⟨false,61312⟩,⟨false,62009⟩⟩, ⟨⟨true,6902⟩,⟨true,6567⟩⟩,
        ⟨⟨false,627⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6342325808948⟩,⟨false,6344669718377⟩⟩,
        ⟨⟨true,504437267350⟩,⟨true,503801203472⟩⟩,
        ⟨⟨false,48013221155⟩,⟨false,48106690171⟩⟩, ⟨⟨true,4726360027⟩,⟨true,4713670554⟩⟩,
        ⟨⟨false,481868806⟩,⟨false,483532796⟩⟩, ⟨⟨true,50383904⟩,⟨true,50169715⟩⟩,
        ⟨⟨false,5317409⟩,⟨false,5344848⟩⟩, ⟨⟨true,573827⟩,⟨true,570141⟩⟩,
        ⟨⟨false,61687⟩,⟨false,62378⟩⟩, ⟨⟨true,6942⟩,⟨true,6608⟩⟩,
        ⟨⟨false,633⟩,⟨false,929⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6381119294682⟩,⟨false,6383480017063⟩⟩, [
        ⟨⟨false,6357040020873⟩,⟨false,6359412012797⟩⟩,
        ⟨⟨true,499270875495⟩,⟨true,498632859782⟩⟩,
        ⟨⟨false,47979977267⟩,⟨false,48073541850⟩⟩, ⟨⟨true,4685769970⟩,⟨true,4673091398⟩⟩,
        ⟨⟨false,480389452⟩,⟨false,482049588⟩⟩, ⟨⟨true,50008034⟩,⟨true,49794516⟩⟩,
        ⟨⟨false,5293560⟩,⟨false,5320939⟩⟩, ⟨⟨true,569909⟩,⟨true,566191⟩⟩,
        ⟨⟨false,61331⟩,⟨false,62076⟩⟩, ⟨⟨true,6918⟩,⟨true,6535⟩⟩,
        ⟨⟨false,611⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6381119294682⟩,⟨false,6383480017063⟩⟩,
        ⟨⟨true,501617296176⟩,⟨true,500978366516⟩⟩,
        ⟨⟨false,48221104973⟩,⟨false,48314962668⟩⟩, ⟨⟨true,4710817561⟩,⟨true,4698087332⟩⟩,
        ⟨⟨false,483046911⟩,⟨false,484714822⟩⟩, ⟨⟨true,50293446⟩,⟨true,50078841⟩⟩,
        ⟨⟨false,5324421⟩,⟨false,5351940⟩⟩, ⟨⟨true,573296⟩,⟨true,569558⟩⟩,
        ⟨⟨false,61706⟩,⟨false,62445⟩⟩, ⟨⟨true,6958⟩,⟨true,6576⟩⟩,
        ⟨⟨false,617⟩,⟨false,961⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6397697692070⟩,⟨false,6400067389257⟩⟩, [
        ⟨⟨false,6373529301745⟩,⟨false,6375910340702⟩⟩,
        ⟨⟨true,497565900915⟩,⟨true,496926305726⟩⟩,
        ⟨⟨false,48157516688⟩,⟨false,48251337633⟩⟩, ⟨⟨true,4667150852⟩,⟨true,4654434314⟩⟩,
        ⟨⟨false,482356084⟩,⟨false,484021320⟩⟩, ⟨⟨true,49798851⟩,⟨true,49584660⟩⟩,
        ⟨⟨false,5315944⟩,⟨false,5343447⟩⟩, ⟨⟨true,567517⟩,⟨true,563742⟩⟩,
        ⟨⟨false,61568⟩,⟨false,62363⟩⟩, ⟨⟨true,6914⟩,⟨true,6483⟩⟩,
        ⟨⟨false,595⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6397697692070⟩,⟨false,6400067389257⟩⟩,
        ⟨⟨true,499902974787⟩,⟨true,499262468700⟩⟩,
        ⟨⟨false,48399631611⟩,⟨false,48493746038⟩⟩, ⟨⟨true,4692093427⟩,⟨true,4679325140⟩⟩,
        ⟨⟨false,485024790⟩,⟨false,486697819⟩⟩, ⟨⟨true,50083050⟩,⟨true,49867773⟩⟩,
        ⟨⟨false,5346936⟩,⟨false,5374580⟩⟩, ⟨⟨true,570891⟩,⟨true,567095⟩⟩,
        ⟨⟨false,61945⟩,⟨false,62736⟩⟩, ⟨⟨true,6954⟩,⟨true,6524⟩⟩,
        ⟨⟨false,601⟩,⟨false,993⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,465177996367⟩,⟨false,475750223557⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,465177996367⟩,⟨false,475750223557⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z74B0
