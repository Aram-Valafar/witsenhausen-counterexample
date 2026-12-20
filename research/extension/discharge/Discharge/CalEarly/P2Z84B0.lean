import Discharge.CalEarly.P2Z84D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z84B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z84D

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

private def midA : Iv := ⟨⟨false,14886252169438⟩,⟨false,14888331839488⟩⟩
private def halfA : Iv := ⟨⟨false,3801164979613⟩,⟨false,3801213042877⟩⟩
private def midB : Iv := ⟨⟨false,22703075645837⟩,⟨false,22705271594851⟩⟩
private def halfB : Iv := ⟨⟨false,4015658496781⟩,⟨false,4015726712491⟩⟩
private def midDiff : Iv := ⟨⟨true,7816939755366⟩,⟨true,7816823476397⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3893404035437⟩,⟨true,3893340315617⟩⟩,
    ⟨⟨false,129444645415⟩,⟨false,129445078089⟩⟩, ⟨⟨false,827867743⟩,⟨false,827965846⟩⟩,
    ⟨⟨true,15622110⟩,⟨true,15621078⟩⟩, ⟨⟨true,779533⟩,⟨true,779464⟩⟩,
    ⟨⟨false,14830⟩,⟨false,14835⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3893342107892⟩,⟨false,3893402275615⟩⟩,
    ⟨⟨false,132056240049⟩,⟨false,132057239095⟩⟩, ⟨⟨false,1180557966⟩,⟨false,1180655860⟩⟩,
    ⟨⟨true,13612620⟩,⟨true,13612479⟩⟩, ⟨⟨true,1048610⟩,⟨true,1048511⟩⟩,
    ⟨⟨false,10887⟩,⟨false,10892⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1182920429129⟩,⟨false,1183258265390⟩⟩, [
        ⟨⟨false,1176566040918⟩,⟨false,1176908050215⟩⟩,
        ⟨⟨true,121770844948⟩,⟨true,121658596073⟩⟩,
        ⟨⟨false,12659466972⟩,⟨false,12679707454⟩⟩, ⟨⟨true,1328497282⟩,⟨true,1325423310⟩⟩,
        ⟨⟨false,139593373⟩,⟨false,140023898⟩⟩, ⟨⟨true,14843135⟩,⟨true,14785540⟩⟩,
        ⟨⟨false,1574526⟩,⟨false,1582038⟩⟩, ⟨⟨true,169502⟩,⟨true,168521⟩⟩,
        ⟨⟨false,18108⟩,⟨false,18262⟩⟩, ⟨⟨true,1995⟩,⟨true,1933⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1182920429129⟩,⟨false,1183258265390⟩⟩,
        ⟨⟨true,122436202932⟩,⟨true,122323908412⟩⟩,
        ⟨⟨false,12729539615⟩,⟨false,12749838668⟩⟩, ⟨⟨true,1335931716⟩,⟨true,1332845534⟩⟩,
        ⟨⟨false,140383804⟩,⟨false,140816301⟩⟩, ⟨⟨true,14928031⟩,⟨true,14870148⟩⟩,
        ⟨⟨false,1583628⟩,⟨false,1591176⟩⟩, ⟨⟨true,170493⟩,⟨true,169505⟩⟩,
        ⟨⟨false,18215⟩,⟨false,18371⟩⟩, ⟨⟨true,2006⟩,⟨true,1948⟩⟩,
        ⟨⟨false,189⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1993907450393⟩,⟨false,1994425242742⟩⟩, [
        ⟨⟨false,1985266518674⟩,⟨false,1985790842780⟩⟩,
        ⟨⟨true,182187893804⟩,⟨true,182008783510⟩⟩,
        ⟨⟨false,17218724835⟩,⟨false,17248402520⟩⟩, ⟨⟨true,1678048071⟩,⟨true,1673890259⟩⟩,
        ⟨⟨false,166518689⟩,⟨false,167063104⟩⟩, ⟨⟨true,16956122⟩,⟨true,16887089⟩⟩,
        ⟨⟨false,1740065⟩,⟨false,1748721⟩⟩, ⟨⟨true,182778⟩,⟨true,181657⟩⟩,
        ⟨⟨false,19139⟩,⟨false,19349⟩⟩, ⟨⟨true,2104⟩,⟨true,1993⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1993907450393⟩,⟨false,1994425242742⟩⟩,
        ⟨⟨true,183028022050⟩,⟨true,182848861570⟩⟩,
        ⟨⟨false,17302301579⟩,⟨false,17332053429⟩⟩, ⟨⟨true,1686539028⟩,⟨true,1682366526⟩⟩,
        ⟨⟨false,167392158⟩,⟨false,167938845⟩⟩, ⟨⟨true,17047646⟩,⟨true,16978294⟩⟩,
        ⟨⟨false,1749697⟩,⟨false,1758388⟩⟩, ⟨⟨true,183809⟩,⟨true,182682⟩⟩,
        ⟨⟨false,19248⟩,⟨false,19461⟩⟩, ⟨⟨true,2115⟩,⟨true,2008⟩⟩,
        ⟨⟨false,175⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2533576329651⟩,⟨false,2534179816299⟩⟩, [
        ⟨⟨false,2524353118501⟩,⟨false,2524964141230⟩⟩,
        ⟨⟨true,206837570143⟩,⟨true,206618683327⟩⟩,
        ⟨⟨false,18379690714⟩,⟨false,18413137376⟩⟩, ⟨⟨true,1734707772⟩,⟨true,1730265816⟩⟩,
        ⟨⟨false,169324954⟩,⟨false,169889037⟩⟩, ⟨⟨true,17100078⟩,⟨true,17029705⟩⟩,
        ⟨⟨false,1747426⟩,⟨false,1756200⟩⟩, ⟨⟨true,183193⟩,⟨true,182022⟩⟩,
        ⟨⟨false,19139⟩,⟨false,19397⟩⟩, ⟨⟨true,2136⟩,⟨true,1977⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2533576329651⟩,⟨false,2534179816299⟩⟩,
        ⟨⟨true,207705977245⟩,⟨true,207487035907⟩⟩,
        ⟨⟨false,18464674912⟩,⟨false,18498198780⟩⟩, ⟨⟨true,1743270571⟩,⟨true,1738813626⟩⟩,
        ⟨⟨false,170202125⟩,⟨false,170768503⟩⟩, ⟨⟨true,17191798⟩,⟨true,17121104⟩⟩,
        ⟨⟨false,1757066⟩,⟨false,1765879⟩⟩, ⟨⟨true,184224⟩,⟨true,183047⟩⟩,
        ⟨⟨false,19248⟩,⟨false,19509⟩⟩, ⟨⟨true,2147⟩,⟨true,1992⟩⟩,
        ⟨⟨false,159⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2882151064127⟩,⟨false,2882788109336⟩⟩, [
        ⟨⟨false,2872867908757⟩,⟨false,2873512677236⟩⟩,
        ⟨⟨true,212605205340⟩,⟨true,212362405023⟩⟩,
        ⟨⟨false,18498882106⟩,⟨false,18533314938⟩⟩, ⟨⟨true,1737482318⟩,⟨true,1733005385⟩⟩,
        ⟨⟨false,169391562⟩,⟨false,169956883⟩⟩, ⟨⟨true,17101819⟩,⟨true,17031367⟩⟩,
        ⟨⟨false,1747449⟩,⟨false,1756271⟩⟩, ⟨⟨true,183225⟩,⟨true,182006⟩⟩,
        ⟨⟨false,19123⟩,⟨false,19429⟩⟩, ⟨⟨true,2168⟩,⟨true,1961⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2882151064127⟩,⟨false,2882788109336⟩⟩,
        ⟨⟨true,213474992570⟩,⟨true,213232134935⟩⟩,
        ⟨⟨false,18583899799⟩,⟨false,18618410083⟩⟩, ⟨⟨true,1746045970⟩,⟨true,1741554038⟩⟩,
        ⟨⟨false,170268759⟩,⟨false,170836372⟩⟩, ⟨⟨true,17193539⟩,⟨true,17122766⟩⟩,
        ⟨⟨false,1757089⟩,⟨false,1765950⟩⟩, ⟨⟨true,184256⟩,⟨true,183031⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19541⟩⟩, ⟨⟨true,2179⟩,⟨true,1976⟩⟩,
        ⟨⟨false,143⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3100678099707⟩,⟨false,3101337021795⟩⟩, [
        ⟨⟨false,3091369034358⟩,⟨false,3092035807610⟩⟩,
        ⟨⟨true,209805340111⟩,⟨true,209547838443⟩⟩,
        ⟨⟨false,18550362373⟩,⟨false,18585206552⟩⟩, ⟨⟨true,1736401006⟩,⟨true,1731910943⟩⟩,
        ⟨⟨false,169415955⟩,⟨false,169981734⟩⟩, ⟨⟨true,17101261⟩,⟨true,17030752⟩⟩,
        ⟨⟨false,1747444⟩,⟨false,1756314⟩⟩, ⟨⟨true,183241⟩,⟨true,181974⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19461⟩⟩, ⟨⟨true,2184⟩,⟨true,1929⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3100678099707⟩,⟨false,3101337021795⟩⟩,
        ⟨⟨true,210674581659⟩,⟨true,210417026029⟩⟩,
        ⟨⟨false,18635392350⟩,⟨false,18670314041⟩⟩, ⟨⟨true,1744964369⟩,⟨true,1740459301⟩⟩,
        ⟨⟨false,170293159⟩,⟨false,170861232⟩⟩, ⟨⟨true,17192980⟩,⟨true,17122151⟩⟩,
        ⟨⟨false,1757084⟩,⟨false,1765993⟩⟩, ⟨⟨true,184272⟩,⟨true,182999⟩⟩,
        ⟨⟨false,19216⟩,⟨false,19573⟩⟩, ⟨⟨true,2195⟩,⟨true,1944⟩⟩,
        ⟨⟨false,127⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3233647781155⟩,⟨false,3234330885011⟩⟩, [
        ⟨⟨false,3224214299122⟩,⟨false,3224905579012⟩⟩,
        ⟨⟨true,204177684929⟩,⟨true,203910904436⟩⟩,
        ⟨⟨false,18798382072⟩,⟨false,18833935606⟩⟩, ⟨⟨true,1725067105⟩,⟨true,1720528206⟩⟩,
        ⟨⟨false,169950753⟩,⟨false,170519814⟩⟩, ⟨⟨true,17075334⟩,⟨true,17004583⟩⟩,
        ⟨⟨false,1748710⟩,⟨false,1757638⟩⟩, ⟨⟨true,183199⟩,⟨true,181884⟩⟩,
        ⟨⟨false,19091⟩,⟨false,19493⟩⟩, ⟨⟨true,2200⟩,⟨true,1897⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3233647781155⟩,⟨false,3234330885011⟩⟩,
        ⟨⟨true,205041239840⟩,⟨true,204774413849⟩⟩,
        ⟨⟨false,18883680500⟩,⟨false,18919311403⟩⟩, ⟨⟨true,1733617454⟩,⟨true,1729063512⟩⟩,
        ⟨⟨false,170828606⟩,⟨false,171399958⟩⟩, ⟨⟨true,17167021⟩,⟨true,17095949⟩⟩,
        ⟨⟨false,1758352⟩,⟨false,1767318⟩⟩, ⟨⟨true,184230⟩,⟨true,182909⟩⟩,
        ⟨⟨false,19200⟩,⟨false,19605⟩⟩, ⟨⟨true,2211⟩,⟨true,1912⟩⟩,
        ⟨⟨false,111⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3312181260924⟩,⟨false,3312885174161⟩⟩, [
        ⟨⟨false,3302540749293⟩,⟨false,3303253151097⟩⟩,
        ⟨⟨true,198531024097⟩,⟨true,198258274845⟩⟩,
        ⟨⟨false,19211163390⟩,⟨false,19247496000⟩⟩, ⟨⟨true,1694474959⟩,⟨true,1689856019⟩⟩,
        ⟨⟨false,172247927⟩,⟨false,172825099⟩⟩, ⟨⟨true,16900686⟩,⟨true,16829103⟩⟩,
        ⟨⟨false,1762128⟩,⟨false,1771169⟩⟩, ⟨⟨true,182178⟩,⟨true,180808⟩⟩,
        ⟨⟨false,19150⟩,⟨false,19600⟩⟩, ⟨⟨true,2215⟩,⟨true,1864⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3312181260924⟩,⟨false,3312885174161⟩⟩,
        ⟨⟨true,199379236419⟩,⟨true,199106450896⟩⟩,
        ⟨⟨false,19297614113⟩,⟨false,19334024101⟩⟩, ⟨⟨true,1702937681⟩,⟨true,1698303631⟩⟩,
        ⟨⟨false,173132522⟩,⟨false,173711997⟩⟩, ⟨⟨true,16991849⟩,⟨true,16919944⟩⟩,
        ⟨⟨false,1771814⟩,⟨false,1780892⟩⟩, ⟨⟨true,183205⟩,⟨true,181831⟩⟩,
        ⟨⟨false,19259⟩,⟨false,19712⟩⟩, ⟨⟨true,2226⟩,⟨true,1879⟩⟩, ⟨⟨false,95⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3357201911112⟩,⟨false,3357921557222⟩⟩, [
        ⟨⟨false,3347325900124⟩,⟨false,3348054258345⟩⟩,
        ⟨⟨true,193963194203⟩,⟨true,193686566592⟩⟩,
        ⟨⟨false,19680325500⟩,⟨false,19717349063⟩⟩, ⟨⟨true,1645946020⟩,⟨true,1641228087⟩⟩,
        ⟨⟨false,177302683⟩,⟨false,177892863⟩⟩, ⟨⟨true,16370639⟩,⟨true,16297320⟩⟩,
        ⟨⟨false,1818063⟩,⟨false,1827355⟩⟩, ⟨⟨true,176256⟩,⟨true,174814⟩⟩,
        ⟨⟨false,19762⟩,⟨false,20262⟩⟩, ⟨⟨true,2170⟩,⟨true,1769⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3357201911112⟩,⟨false,3357921557222⟩⟩,
        ⟨⟨true,194787047407⟩,⟨true,194510390370⟩⟩,
        ⟨⟨false,19769313555⟩,⟨false,19806415128⟩⟩, ⟨⟨true,1654142634⟩,⟨true,1649409399⟩⟩,
        ⟨⟨false,178215371⟩,⟨false,178807889⟩⟩, ⟨⟨true,16458818⟩,⟨true,16385169⟩⟩,
        ⟨⟨false,1828070⟩,⟨false,1837397⟩⟩, ⟨⟨true,177250⟩,⟨true,175803⟩⟩,
        ⟨⟨false,19874⟩,⟨false,20377⟩⟩, ⟨⟨true,2179⟩,⟨true,1784⟩⟩, ⟨⟨false,80⟩,⟨false,466⟩⟩,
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
    ⟨true, ⟨⟨false,3187029986358⟩,⟨false,3188396637975⟩⟩, [
        ⟨⟨false,3169040098275⟩,⟨false,3170413006953⟩⟩,
        ⟨⟨true,336345205562⟩,⟨true,335983835932⟩⟩,
        ⟨⟨false,35837857563⟩,⟨false,35901012402⟩⟩, ⟨⟨true,3854667857⟩,⟨true,3845080404⟩⟩,
        ⟨⟨false,414860941⟩,⟨false,416217304⟩⟩, ⟨⟨true,45184637⟩,⟨true,45000531⟩⟩,
        ⟨⟨false,4905997⟩,⟨false,4930352⟩⟩, ⟨⟨true,540588⟩,⟨true,537398⟩⟩,
        ⟨⟨false,59115⟩,⟨false,59556⟩⟩, ⟨⟨true,6604⟩,⟨true,6515⟩⟩,
        ⟨⟨false,700⟩,⟨false,756⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3187029986358⟩,⟨false,3188396637975⟩⟩,
        ⟨⟨true,338276159531⟩,⟨true,337914050053⟩⟩,
        ⟨⟨false,36046122536⟩,⟨false,36109518279⟩⟩, ⟨⟨true,3877303923⟩,⟨true,3867671902⟩⟩,
        ⟨⟨false,417323971⟩,⟨false,418687312⟩⟩, ⟨⟨true,45455462⟩,⟨true,45270344⟩⟩,
        ⟨⟨false,4935687⟩,⟨false,4960182⟩⟩, ⟨⟨true,543887⟩,⟨true,540679⟩⟩,
        ⟨⟨false,59478⟩,⟨false,59922⟩⟩, ⟨⟨true,6645⟩,⟨true,6554⟩⟩,
        ⟨⟨false,707⟩,⟨false,761⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4846996888020⟩,⟨false,4848957389470⟩⟩, [
        ⟨⟨false,4824040155699⟩,⟨false,4826010181531⟩⟩,
        ⟨⟨true,463785832804⟩,⟨true,463264955575⟩⟩,
        ⟨⟨false,45741728366⟩,⟨false,45826922357⟩⟩, ⟨⟨true,4636366797⟩,⟨true,4624226496⟩⟩,
        ⟨⟨false,476786419⟩,⟨false,478415705⟩⟩, ⟨⟨true,50180803⟩,⟨true,49968754⟩⟩,
        ⟨⟨false,5308010⟩,⟨false,5335180⟩⟩, ⟨⟨true,573660⟩,⟨true,570168⟩⟩,
        ⟨⟨false,61791⟩,⟨false,62294⟩⟩, ⟨⟨true,6857⟩,⟨true,6712⟩⟩,
        ⟨⟨false,697⟩,⟨false,801⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4846996888020⟩,⟨false,4848957389470⟩⟩,
        ⟨⟨true,466107699315⟩,⟨true,465585926082⟩⟩,
        ⟨⟨false,45981051006⟩,⟨false,46066533406⟩⟩, ⟨⟨true,4661501479⟩,⟨true,4649309801⟩⟩,
        ⟨⟨false,479451092⟩,⟨false,481088165⟩⟩, ⟨⟨true,50468161⟩,⟨true,50255011⟩⟩,
        ⟨⟨false,5339051⟩,⟨false,5366369⟩⟩, ⟨⟨true,577072⟩,⟨true,573561⟩⟩,
        ⟨⟨false,62160⟩,⟨false,62670⟩⟩, ⟨⟨true,6898⟩,⟨true,6752⟩⟩,
        ⟨⟨false,704⟩,⟨false,806⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5683310446665⟩,⟨false,5685511321513⟩⟩, [
        ⟨⟨false,5659378337744⟩,⟨false,5661589907310⟩⟩,
        ⟨⟨true,503546999991⟩,⟨true,502956796348⟩⟩,
        ⟨⟨false,47686759722⟩,⟨false,47778526201⟩⟩, ⟨⟨true,4734779947⟩,⟨true,4722132644⟩⟩,
        ⟨⟨false,481828457⟩,⟨false,483493806⟩⟩, ⟨⟨true,50447949⟩,⟨true,50233406⟩⟩,
        ⟨⟨false,5322110⟩,⟨false,5349474⟩⟩, ⟨⟨true,574455⟩,⟨true,570909⟩⟩,
        ⟨⟨false,61811⟩,⟨false,62362⟩⟩, ⟨⟨true,6889⟩,⟨true,6696⟩⟩,
        ⟨⟨false,681⟩,⟨false,833⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5683310446665⟩,⟨false,5685511321513⟩⟩,
        ⟨⟨true,505917995430⟩,⟨true,505326863944⟩⟩,
        ⟨⟨false,47928610840⟩,⟨false,48020672383⟩⟩, ⟨⟨true,4760047995⟩,⟨true,4747348676⟩⟩,
        ⟨⟨false,484500211⟩,⟨false,486173393⟩⟩, ⟨⟨true,50735692⟩,⟨true,50520048⟩⟩,
        ⟨⟨false,5353171⟩,⟨false,5380683⟩⟩, ⟨⟨true,577867⟩,⟨true,574304⟩⟩,
        ⟨⟨false,62180⟩,⟨false,62738⟩⟩, ⟨⟨true,6930⟩,⟨true,6736⟩⟩,
        ⟨⟨false,688⟩,⟨false,838⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6090873857865⟩,⟨false,6093163513489⟩⟩, [
        ⟨⟨false,6066861772622⟩,⟨false,6069162296280⟩⟩,
        ⟨⟨true,510850832858⟩,⟨true,510230572227⟩⟩,
        ⟨⟨false,47845861629⟩,⟨false,47938934319⟩⟩, ⟨⟨true,4738648256⟩,⟨true,4725952343⟩⟩,
        ⟨⟨false,481925055⟩,⟨false,483592173⟩⟩, ⟨⟨true,50450557⟩,⟨true,50235917⟩⟩,
        ⟨⟨false,5322157⟩,⟨false,5349571⟩⟩, ⟨⟨true,574487⟩,⟨true,570893⟩⟩,
        ⟨⟨false,61795⟩,⟨false,62394⟩⟩, ⟨⟨true,6921⟩,⟨true,6680⟩⟩,
        ⟨⟨false,665⟩,⟨false,865⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6090873857865⟩,⟨false,6093163513489⟩⟩,
        ⟨⟨true,513223753288⟩,⟨true,512602559457⟩⟩,
        ⟨⟨false,48087761297⟩,⟨false,48181129448⟩⟩, ⟨⟨true,4763917593⟩,⟨true,4751169643⟩⟩,
        ⟨⟨false,484596843⟩,⟨false,486271797⟩⟩, ⟨⟨true,50738300⟩,⟨true,50522559⟩⟩,
        ⟨⟨false,5353218⟩,⟨false,5380780⟩⟩, ⟨⟨true,577899⟩,⟨true,574288⟩⟩,
        ⟨⟨false,62164⟩,⟨false,62770⟩⟩, ⟨⟨true,6962⟩,⟨true,6720⟩⟩,
        ⟨⟨false,672⟩,⟨false,870⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6282988811499⟩,⟨false,6285321527832⟩⟩, [
        ⟨⟨false,6258955687235⟩,⟨false,6261299377870⟩⟩,
        ⟨⟨true,508542440961⟩,⟨true,507908925423⟩⟩,
        ⟨⟨false,47887666275⟩,⟨false,47981063357⟩⟩, ⟨⟨true,4737775899⟩,⟨true,4725069876⟩⟩,
        ⟨⟨false,481944711⟩,⟨false,483612182⟩⟩, ⟨⟨true,50450111⟩,⟨true,50235419⟩⟩,
        ⟨⟨false,5322148⟩,⟨false,5349611⟩⟩, ⟨⟨true,574504⟩,⟨true,570862⟩⟩,
        ⟨⟨false,61779⟩,⟨false,62426⟩⟩, ⟨⟨true,6938⟩,⟨true,6649⟩⟩,
        ⟨⟨false,649⟩,⟨false,897⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6282988811499⟩,⟨false,6285321527832⟩⟩,
        ⟨⟨true,510914921361⟩,⟨true,510280475156⟩⟩,
        ⟨⟨false,48129575855⟩,⟨false,48223268405⟩⟩, ⟨⟨true,4763045001⟩,⟨true,4750286939⟩⟩,
        ⟨⟨false,484616504⟩,⟨false,486291811⟩⟩, ⟨⟨true,50737854⟩,⟨true,50522061⟩⟩,
        ⟨⟨false,5353210⟩,⟨false,5380820⟩⟩, ⟨⟨true,577916⟩,⟨true,574257⟩⟩,
        ⟨⟨false,62148⟩,⟨false,62802⟩⟩, ⟨⟨true,6979⟩,⟨true,6689⟩⟩,
        ⟨⟨false,656⟩,⟨false,902⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6370580358113⟩,⟨false,6372941840732⟩⟩, [
        ⟨⟨false,6346465706248⟩,⟨false,6348838376100⟩⟩,
        ⟨⟨true,504847407064⟩,⟨true,504207860251⟩⟩,
        ⟨⟨false,48050184675⟩,⟨false,48144053373⟩⟩, ⟨⟨true,4730348645⟩,⟨true,4717612678⟩⟩,
        ⟨⟨false,482295924⟩,⟨false,483965400⟩⟩, ⟨⟨true,50433016⟩,⟨true,50218163⟩⟩,
        ⟨⟨false,5322978⟩,⟨false,5350498⟩⟩, ⟨⟨true,574485⟩,⟨true,570794⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62458⟩⟩, ⟨⟨true,6954⟩,⟨true,6617⟩⟩,
        ⟨⟨false,633⟩,⟨false,929⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6370580358113⟩,⟨false,6372941840732⟩⟩,
        ⟨⟨true,507216161961⟩,⟨true,506575688980⟩⟩,
        ⟨⟨false,48292270515⟩,⟨false,48386434590⟩⟩, ⟨⟨true,4755609162⟩,⟨true,4742821142⟩⟩,
        ⟨⟨false,484968147⟩,⟨false,486645461⟩⟩, ⟨⟨true,50720737⟩,⟨true,50504784⟩⟩,
        ⟨⟨false,5354041⟩,⟨false,5381708⟩⟩, ⟨⟨true,577897⟩,⟨true,574189⟩⟩,
        ⟨⟨false,62132⟩,⟨false,62834⟩⟩, ⟨⟨true,6995⟩,⟨true,6657⟩⟩,
        ⟨⟨false,640⟩,⟨false,934⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6409209851878⟩,⟨false,6411588123051⟩⟩, [
        ⟨⟨false,6384991656262⟩,⟨false,6387381261718⟩⟩,
        ⟨⟨true,502046859722⟩,⟨true,501404450482⟩⟩,
        ⟨⟨false,48256638090⟩,⟨false,48350894370⟩⟩, ⟨⟨true,4714912984⟩,⟨true,4702136386⟩⟩,
        ⟨⟨false,483465945⟩,⟨false,485139334⟩⟩, ⟨⟨true,50343179⟩,⟨true,50127911⟩⟩,
        ⟨⟨false,5329943⟩,⟨false,5357543⟩⟩, ⟨⟨true,573959⟩,⟨true,570215⟩⟩,
        ⟨⟨false,61782⟩,⟨false,62525⟩⟩, ⟨⟨true,6970⟩,⟨true,6585⟩⟩,
        ⟨⟨false,617⟩,⟨false,961⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6409209851878⟩,⟨false,6411588123051⟩⟩,
        ⟨⟨true,504407873257⟩,⟨true,503764542076⟩⟩,
        ⟨⟨false,48499310731⟩,⟨false,48593862512⟩⟩, ⟨⟨true,4740128424⟩,⟨true,4727299743⟩⟩,
        ⟨⟨false,486141675⟩,⟨false,487822906⟩⟩, ⟨⟨true,50630622⟩,⟨true,50414255⟩⟩,
        ⟨⟨false,5361029⟩,⟨false,5388776⟩⟩, ⟨⟨true,577366⟩,⟨true,573610⟩⟩,
        ⟨⟨false,62151⟩,⟨false,62901⟩⟩, ⟨⟨true,7011⟩,⟨true,6625⟩⟩,
        ⟨⟨false,624⟩,⟨false,966⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6425688877594⟩,⟨false,6428076092194⟩⟩, [
        ⟨⟨false,6401382079133⟩,⟨false,6403780699929⟩⟩,
        ⟨⟨true,500351911959⟩,⟨true,499707929256⟩⟩,
        ⟨⟨false,48433153789⟩,⟨false,48527665283⟩⟩, ⟨⟨true,4696399098⟩,⟨true,4683584687⟩⟩,
        ⟨⟨false,485421689⟩,⟨false,487100161⟩⟩, ⟨⟨true,50135132⟩,⟨true,49919194⟩⟩,
        ⟨⟨false,5352208⟩,⟨false,5379930⟩⟩, ⟨⟨true,571579⟩,⟨true,567780⟩⟩,
        ⟨⟨false,62018⟩,⟨false,62810⟩⟩, ⟨⟨true,6966⟩,⟨true,6533⟩⟩,
        ⟨⟨false,601⟩,⟨false,993⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6425688877594⟩,⟨false,6428076092194⟩⟩,
        ⟨⟨true,502703631486⟩,⟨true,502058729879⟩⟩,
        ⟨⟨false,48676808177⟩,⟨false,48771615553⟩⟩, ⟨⟨true,4721510090⟩,⟨true,4708643502⟩⟩,
        ⟨⟨false,488108609⟩,⟨false,489794935⟩⟩, ⟨⟨true,50421368⟩,⟨true,50204327⟩⟩,
        ⟨⟨false,5383427⟩,⟨false,5411297⟩⟩, ⟨⟨true,574973⟩,⟨true,571158⟩⟩,
        ⟨⟨false,62389⟩,⟨false,63188⟩⟩, ⟨⟨true,7007⟩,⟨true,6573⟩⟩,
        ⟨⟨false,608⟩,⟨false,998⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,676622540170⟩,⟨false,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,676622540170⟩,⟨false,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z84B0
