import Discharge.CalEarly.P2Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z19B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z19D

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

private def midA : Iv := ⟨⟨false,14618190027337⟩,⟨false,14620269697387⟩⟩
private def halfA : Iv := ⟨⟨false,3795015998350⟩,⟨false,3795064061614⟩⟩
private def midB : Iv := ⟨⟨false,22420104877296⟩,⟨false,22422300826311⟩⟩
private def halfB : Iv := ⟨⟨false,4006898851605⟩,⟨false,4006967067315⟩⟩
private def midDiff : Iv := ⟨⟨true,7802031128927⟩,⟨true,7801914849958⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885681588502⟩,⟨true,3885622089926⟩⟩,
    ⟨⟨false,129390009483⟩,⟨false,129390442157⟩⟩, ⟨⟨false,815235002⟩,⟨false,815333105⟩⟩,
    ⟨⟨true,15752575⟩,⟨true,15751543⟩⟩, ⟨⟨true,771355⟩,⟨true,771286⟩⟩,
    ⟨⟨false,15049⟩,⟨false,15054⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885619660978⟩,⟨false,3885684049946⟩⟩,
    ⟨⟨false,131928648533⟩,⟨false,131929647579⟩⟩, ⟨⟨false,1167950695⟩,⟨false,1168048589⟩⟩,
    ⟨⟨true,13628178⟩,⟨true,13628037⟩⟩, ⟨⟨true,1036604⟩,⟨true,1036505⟩⟩,
    ⟨⟨false,10988⟩,⟨false,10993⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1145931997429⟩,⟨false,1146255979984⟩⟩, [
        ⟨⟨false,1139776966913⟩,⟨false,1140104575307⟩⟩,
        ⟨⟨true,117956247443⟩,⟨true,117852465216⟩⟩,
        ⟨⟨false,12263208229⟩,⟨false,12281828627⟩⟩, ⟨⟨true,1286743471⟩,⟨true,1283917897⟩⟩,
        ⟨⟨false,135220689⟩,⟨false,135616601⟩⟩, ⟨⟨true,14375343⟩,⟨true,14322323⟩⟩,
        ⟨⟨false,1525200⟩,⟨false,1532124⟩⟩, ⟨⟨true,164152⟩,⟨true,163241⟩⟩,
        ⟨⟨false,17541⟩,⟨false,17686⟩⟩, ⟨⟨true,1933⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1145931997429⟩,⟨false,1146255979984⟩⟩,
        ⟨⟨true,118600740987⟩,⟨true,118496895863⟩⟩,
        ⟨⟨false,12331080903⟩,⟨false,12349757407⟩⟩, ⟨⟨true,1293944125⟩,⟨true,1291107069⟩⟩,
        ⟨⟨false,135986301⟩,⟨false,136384061⟩⟩, ⟨⟨true,14457559⟩,⟨true,14404276⟩⟩,
        ⟨⟨false,1534015⟩,⟨false,1540976⟩⟩, ⟨⟨true,165108⟩,⟨true,164194⟩⟩,
        ⟨⟨false,17646⟩,⟨false,17789⟩⟩, ⟨⟨true,1945⟩,⟨true,1887⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1938550160782⟩,⟨false,1939047756980⟩⟩, [
        ⟨⟨false,1930160507028⟩,⟨false,1930663823515⟩⟩,
        ⟨⟨true,177002804318⟩,⟨true,176837033725⟩⟩,
        ⟨⟨false,16719393819⟩,⟨false,16746749210⟩⟩, ⟨⟨true,1628345447⟩,⟨true,1624515521⟩⟩,
        ⟨⟨false,161538806⟩,⟨false,162040449⟩⟩, ⟨⟨true,16440225⟩,⟨true,16376564⟩⟩,
        ⟨⟨false,1687025⟩,⟨false,1695012⟩⟩, ⟨⟨true,177124⟩,⟨true,176082⟩⟩,
        ⟨⟨false,18550⟩,⟨false,18747⟩⟩, ⟨⟨true,2042⟩,⟨true,1933⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1938550160782⟩,⟨false,1939047756980⟩⟩,
        ⟨⟨true,177818111065⟩,⟨true,177652266179⟩⟩,
        ⟨⟨false,16800464746⟩,⟨false,16827891324⟩⟩, ⟨⟨true,1636578680⟩,⟨true,1632734907⟩⟩,
        ⟨⟨false,162385585⟩,⟨false,162889359⟩⟩, ⟨⟨true,16528920⟩,⟨true,16464969⟩⟩,
        ⟨⟨false,1696354⟩,⟨false,1704381⟩⟩, ⟨⟨true,178123⟩,⟨true,177077⟩⟩,
        ⟨⟨false,18656⟩,⟨false,18853⟩⟩, ⟨⟨true,2054⟩,⟨true,1946⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2470739350399⟩,⟨false,2471319935480⟩⟩, [
        ⟨⟨false,2461775392905⟩,⟨false,2462362601144⟩⟩,
        ⟨⟨true,201312810011⟩,⟨true,201110023818⟩⟩,
        ⟨⟨false,17864644636⟩,⟨false,17895518071⟩⟩, ⟨⟨true,1684233047⟩,⟨true,1680136916⟩⟩,
        ⟨⟨false,164308027⟩,⟨false,164828164⟩⟩, ⟨⟨true,16582250⟩,⟨true,16517330⟩⟩,
        ⟨⟨false,1694291⟩,⟨false,1702392⟩⟩, ⟨⟨true,177534⟩,⟨true,176441⟩⟩,
        ⟨⟨false,18550⟩,⟨false,18795⟩⟩, ⟨⟨true,2074⟩,⟨true,1917⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2470739350399⟩,⟨false,2471319935480⟩⟩,
        ⟨⟨true,202156014700⟩,⟨true,201953148115⟩⟩,
        ⟨⟨false,17947104226⟩,⟨false,17978051814⟩⟩, ⟨⟨true,1692537174⟩,⟨true,1688426900⟩⟩,
        ⟨⟨false,165158459⟩,⟨false,165680748⟩⟩, ⟨⟨true,16671140⟩,⟨true,16605928⟩⟩,
        ⟨⟨false,1703631⟩,⟨false,1711772⟩⟩, ⟨⟨true,178534⟩,⟨true,177436⟩⟩,
        ⟨⟨false,18656⟩,⟨false,18901⟩⟩, ⟨⟨true,2086⟩,⟨true,1930⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2817607875170⟩,⟨false,2818220866609⟩⟩, [
        ⟨⟨false,2808584196102⟩,⟨false,2809203976317⟩⟩,
        ⟨⟨true,207056654313⟩,⟨true,206831483285⟩⟩,
        ⟨⟨false,17983437803⟩,⟨false,18015246480⟩⟩, ⟨⟨true,1686998885⟩,⟨true,1682869376⟩⟩,
        ⟨⟨false,164374521⟩,⟨false,164895846⟩⟩, ⟨⟨true,16583989⟩,⟨true,16518991⟩⟩,
        ⟨⟨false,1694314⟩,⟨false,1702463⟩⟩, ⟨⟨true,177566⟩,⟨true,176425⟩⟩,
        ⟨⟨false,18534⟩,⟨false,18827⟩⟩, ⟨⟨true,2106⟩,⟨true,1901⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2817607875170⟩,⟨false,2818220866609⟩⟩,
        ⟨⟨true,207901235267⟩,⟨true,207675980875⟩⟩,
        ⟨⟨false,18065930821⟩,⟨false,18097813897⟩⟩, ⟨⟨true,1695303870⟩,⟨true,1691160204⟩⟩,
        ⟨⟨false,165224977⟩,⟨false,165748453⟩⟩, ⟨⟨true,16672879⟩,⟨true,16607589⟩⟩,
        ⟨⟨false,1703654⟩,⟨false,1711843⟩⟩, ⟨⟨true,178566⟩,⟨true,177420⟩⟩,
        ⟨⟨false,18640⟩,⟨false,18933⟩⟩, ⟨⟨true,2118⟩,⟨true,1914⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3037063266130⟩,⟨false,3037697582674⟩⟩, [
        ⟨⟨false,3028013651927⟩,⟨false,3028654874042⟩⟩,
        ⟨⟨true,204250322579⟩,⟨true,204011263935⟩⟩,
        ⟨⟨false,18034989427⟩,⟨false,18067189574⟩⟩, ⟨⟨true,1685917569⟩,⟨true,1681775481⟩⟩,
        ⟨⟨false,164398876⟩,⟨false,164920646⟩⟩, ⟨⟨true,16583434⟩,⟨true,16518380⟩⟩,
        ⟨⟨false,1694309⟩,⟨false,1702506⟩⟩, ⟨⟨true,177582⟩,⟨true,176393⟩⟩,
        ⟨⟨false,18518⟩,⟨false,18859⟩⟩, ⟨⟨true,2122⟩,⟨true,1869⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3037063266130⟩,⟨false,3037697582674⟩⟩,
        ⟨⟨true,205094358027⟩,⟨true,204855219292⟩⟩,
        ⟨⟨false,18117494705⟩,⟨false,18149769311⟩⟩, ⟨⟨true,1694222263⟩,⟨true,1690066019⟩⟩,
        ⟨⟨false,165249338⟩,⟨false,165773260⟩⟩, ⟨⟨true,16672324⟩,⟨true,16606978⟩⟩,
        ⟨⟨false,1703649⟩,⟨false,1711886⟩⟩, ⟨⟨true,178582⟩,⟨true,177388⟩⟩,
        ⟨⟨false,18624⟩,⟨false,18965⟩⟩, ⟨⟨true,2134⟩,⟨true,1882⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3171837735803⟩,⟨false,3172496108257⟩⟩, [
        ⟨⟨false,3162662267594⟩,⟨false,3163327851997⟩⟩,
        ⟨⟨true,198551601487⟩,⟨true,198303666787⟩⟩,
        ⟨⟨false,18285918927⟩,⟨false,18318792460⟩⟩, ⟨⟨true,1674460737⟩,⟨true,1670272065⟩⟩,
        ⟨⟨false,164938999⟩,⟨false,165463913⟩⟩, ⟨⟨true,16557274⟩,⟨true,16491985⟩⟩,
        ⟨⟨false,1695586⟩,⟨false,1703842⟩⟩, ⟨⟨true,177540⟩,⟨true,176303⟩⟩,
        ⟨⟨false,18502⟩,⟨false,18891⟩⟩, ⟨⟨true,2138⟩,⟨true,1837⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3171837735803⟩,⟨false,3172496108257⟩⟩,
        ⟨⟨true,199389889530⟩,⟨true,199141882871⟩⟩,
        ⟨⟨false,18368695296⟩,⟨false,18401643129⟩⟩, ⟨⟨true,1682752299⟩,⟨true,1678549436⟩⟩,
        ⟨⟨false,165790111⟩,⟨false,166317182⟩⟩, ⟨⟨true,16646129⟩,⟨true,16580551⟩⟩,
        ⟨⟨false,1704927⟩,⟨false,1713222⟩⟩, ⟨⟨true,178540⟩,⟨true,177298⟩⟩,
        ⟨⟨false,18608⟩,⟨false,18997⟩⟩, ⟨⟨true,2150⟩,⟨true,1850⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3252183970499⟩,⟨false,3252863326853⟩⟩, [
        ⟨⟨false,3242797049683⟩,⟨false,3243483914996⟩⟩,
        ⟨⟨true,192779171035⟩,⟨true,192525439844⟩⟩,
        ⟨⟨false,18707564561⟩,⟨false,18741188829⟩⟩, ⟨⟨true,1643235936⟩,⟨true,1638970462⟩⟩,
        ⟨⟨false,167281849⟩,⟨false,167814566⟩⟩, ⟨⟨true,16379291⟩,⟨true,16313200⟩⟩,
        ⟨⟨false,1709251⟩,⟨false,1717616⟩⟩, ⟨⟨true,176501⟩,⟨true,175209⟩⟩,
        ⟨⟨false,18562⟩,⟨false,18999⟩⟩, ⟨⟨true,2153⟩,⟨true,1804⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3252183970499⟩,⟨false,3252863326853⟩⟩,
        ⟨⟨true,193601800831⟩,⟨true,193348006357⟩⟩,
        ⟨⟨false,18791516023⟩,⟨false,18825214585⟩⟩, ⟨⟨true,1651438206⟩,⟨true,1647158476⟩⟩,
        ⟨⟨false,168139821⟩,⟨false,168674716⟩⟩, ⟨⟨true,16467613⟩,⟨true,16401234⟩⟩,
        ⟨⟨false,1718633⟩,⟨false,1727038⟩⟩, ⟨⟨true,177497⟩,⟨true,176202⟩⟩,
        ⟨⟨false,18668⟩,⟨false,19105⟩⟩, ⟨⟨true,2165⟩,⟨true,1817⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3298680431364⟩,⟨false,3299375838750⟩⟩, [
        ⟨⟨false,3289050678886⟩,⟨false,3289753807949⟩⟩,
        ⟨⟨true,188065175608⟩,⟨true,187807618419⟩⟩,
        ⟨⟨false,19191372103⟩,⟨false,19225672335⟩⟩, ⟨⟨true,1593229958⟩,⟨true,1588868160⟩⟩,
        ⟨⟨false,172486508⟩,⟨false,173031843⟩⟩, ⟨⟨true,15833942⟩,⟨true,15766158⟩⟩,
        ⟨⟨false,1766761⟩,⟨false,1775365⟩⟩, ⟨⟨true,170418⟩,⟨true,169055⟩⟩,
        ⟨⟨false,19190⟩,⟨false,19680⟩⟩, ⟨⟨true,2106⟩,⟨true,1709⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3298680431364⟩,⟨false,3299375838750⟩⟩,
        ⟨⟨true,188862706955⟩,⟨true,188605092454⟩⟩,
        ⟨⟨false,19277935943⟩,⟨false,19312311112⟩⟩, ⟨⟨true,1601158453⟩,⟨true,1596782222⟩⟩,
        ⟨⟨false,173373359⟩,⟨false,173920908⟩⟩, ⟨⟨true,15919198⟩,⟨true,15851120⟩⟩,
        ⟨⟨false,1776468⟩,⟨false,1785118⟩⟩, ⟨⟨true,171378⟩,⟨true,170011⟩⟩,
        ⟨⟨false,19300⟩,⟨false,19790⟩⟩, ⟨⟨true,2118⟩,⟨true,1722⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3067481129766⟩,⟨false,3068779292417⟩⟩, [
        ⟨⟨false,3050222236499⟩,⟨false,3051527821533⟩⟩,
        ⟨⟨true,323202631846⟩,⟨true,322845675410⟩⟩,
        ⟨⟨false,34379424915⟩,⟨false,34442246105⟩⟩, ⟨⟨true,3692105835⟩,⟨true,3682556527⟩⟩,
        ⟨⟨false,396681169⟩,⟨false,398031263⟩⟩, ⟨⟨true,43142491⟩,⟨true,42959513⟩⟩,
        ⟨⟨false,4676048⟩,⟨false,4700213⟩⟩, ⟨⟨true,514564⟩,⟨true,511402⟩⟩,
        ⟨⟨false,56167⟩,⟨false,56603⟩⟩, ⟨⟨true,6269⟩,⟨true,6180⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3067481129766⟩,⟨false,3068779292417⟩⟩,
        ⟨⟨true,325051999672⟩,⟨true,324694421127⟩⟩,
        ⟨⟨false,34578576040⟩,⟨false,34641625271⟩⟩, ⟨⟨true,3713717094⟩,⟨true,3704124732⟩⟩,
        ⟨⟨false,399028901⟩,⟨false,400385780⟩⟩, ⟨⟨true,43400257⟩,⟨true,43216292⟩⟩,
        ⟨⟨false,4704261⟩,⟨false,4728558⟩⟩, ⟨⟨true,517694⟩,⟨true,514517⟩⟩,
        ⟨⟨false,56512⟩,⟨false,56948⟩⟩, ⟨⟨true,6309⟩,⟨true,6217⟩⟩,
        ⟨⟨false,666⟩,⟨false,722⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4682128623049⟩,⟨false,4683995383143⟩⟩, [
        ⟨⟨false,4660057574027⟩,⟨false,4661935456881⟩⟩,
        ⟨⟨true,446916673580⟩,⟨true,446399489017⟩⟩,
        ⟨⟨false,43973933114⟩,⟨false,44058984065⟩⟩, ⟨⟨true,4447998297⟩,⟨true,4435876233⟩⟩,
        ⟨⟨false,456438234⟩,⟨false,458062762⟩⟩, ⟨⟨true,47955666⟩,⟨true,47744673⟩⟩,
        ⟨⟨false,5062529⟩,⟨false,5089503⟩⟩, ⟨⟨true,546314⟩,⟨true,542845⟩⟩,
        ⟨⟨false,58728⟩,⟨false,59229⟩⟩, ⟨⟨true,6508⟩,⟨true,6370⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4682128623049⟩,⟨false,4683995383143⟩⟩,
        ⟨⟨true,449144008538⟩,⟨true,448626074226⟩⟩,
        ⟨⟨false,44203057159⟩,⟨false,44288381590⟩⟩, ⟨⟨true,4472016410⟩,⟨true,4459844649⟩⟩,
        ⟨⟨false,458979836⟩,⟨false,460611941⟩⟩, ⟨⟨true,48229303⟩,⟨true,48017232⟩⟩,
        ⟨⟨false,5092036⟩,⟨false,5119153⟩⟩, ⟨⟨true,549553⟩,⟨true,546068⟩⟩,
        ⟨⟨false,59080⟩,⟨false,59582⟩⟩, ⟨⟨true,6549⟩,⟨true,6407⟩⟩,
        ⟨⟨false,662⟩,⟨false,767⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5504357600552⟩,⟨false,5506456091017⟩⟩, [
        ⟨⟨false,5481332751978⟩,⟨false,5483443675633⟩⟩,
        ⟨⟨true,485900181690⟩,⟨true,485312117427⟩⟩,
        ⟨⟨false,45875634191⟩,⟨false,45967398179⟩⟩, ⟨⟨true,4543993340⟩,⟨true,4531355491⟩⟩,
        ⟨⟨false,461343212⟩,⟨false,463004268⟩⟩, ⟨⟨true,48215030⟩,⟨true,48001522⟩⟩,
        ⟨⟨false,5076179⟩,⟨false,5103355⟩⟩, ⟨⟨true,547084⟩,⟨true,543559⟩⟩,
        ⟨⟨false,58747⟩,⟨false,59297⟩⟩, ⟨⟨true,6540⟩,⟨true,6354⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5504357600552⟩,⟨false,5506456091017⟩⟩,
        ⟨⟨true,488175430738⟩,⟨true,487586590106⟩⟩,
        ⟨⟨false,46107218352⟩,⟨false,46199262252⟩⟩, ⟨⟨true,4568140907⟩,⟨true,4555452741⟩⟩,
        ⟨⟨false,463891673⟩,⟨false,465560350⟩⟩, ⟨⟨true,48489039⟩,⟨true,48274451⟩⟩,
        ⟨⟨false,5105708⟩,⟨false,5133021⟩⟩, ⟨⟨true,550324⟩,⟨true,546783⟩⟩,
        ⟨⟨false,59100⟩,⟨false,59650⟩⟩, ⟨⟨true,6581⟩,⟨true,6391⟩⟩,
        ⟨⟨false,646⟩,⟨false,799⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5909424709827⟩,⟨false,5911609175104⟩⟩, [
        ⟨⟨false,5886321156105⟩,⟨false,5888518254860⟩⟩,
        ⟨⟨true,493116238594⟩,⟨true,492496892811⟩⟩,
        ⟨⟨false,46032149417⟩,⟨false,46125255450⟩⟩, ⟨⟨true,4547786806⟩,⟨true,4535099426⟩⟩,
        ⟨⟨false,461437565⟩,⟨false,463100415⟩⟩, ⟨⟨true,48217572⟩,⟨true,48003964⟩⟩,
        ⟨⟨false,5076226⟩,⟨false,5103450⟩⟩, ⟨⟨true,547116⟩,⟨true,543543⟩⟩,
        ⟨⟨false,58731⟩,⟨false,59329⟩⟩, ⟨⟨true,6572⟩,⟨true,6338⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5909424709827⟩,⟨false,5911609175104⟩⟩,
        ⟨⟨true,495393374752⟩,⟨true,494773247679⟩⟩,
        ⟨⟨false,46263781016⟩,⟨false,46357167348⟩⟩, ⟨⟨true,4571935624⟩,⟨true,4559197914⟩⟩,
        ⟨⟨false,463986059⟩,⟨false,465656531⟩⟩, ⟨⟨true,48491582⟩,⟨true,48276895⟩⟩,
        ⟨⟨false,5105755⟩,⟨false,5133116⟩⟩, ⟨⟨true,550356⟩,⟨true,546767⟩⟩,
        ⟨⟨false,59084⟩,⟨false,59682⟩⟩, ⟨⟨true,6613⟩,⟨true,6375⟩⟩,
        ⟨⟨false,630⟩,⟨false,831⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6102472106563⟩,⟨false,6104698737960⟩⟩, [
        ⟨⟨false,6079347229055⟩,⟨false,6081586610231⟩⟩,
        ⟨⟨true,490781603860⟩,⟨true,490148235244⟩⟩,
        ⟨⟨false,46074503102⟩,⟨false,46167954296⟩⟩, ⟨⟨true,4546901489⟩,⟨true,4534203379⟩⟩,
        ⟨⟨false,461457539⟩,⟨false,463120766⟩⟩, ⟨⟨true,48217120⟩,⟨true,48003457⟩⟩,
        ⟨⟨false,5076218⟩,⟨false,5103490⟩⟩, ⟨⟨true,547133⟩,⟨true,543512⟩⟩,
        ⟨⟨false,58715⟩,⟨false,59361⟩⟩, ⟨⟨true,6589⟩,⟨true,6307⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6102472106563⟩,⟨false,6104698737960⟩⟩,
        ⟨⟨true,493058293298⟩,⟨true,492424146040⟩⟩,
        ⟨⟨false,46306144781⟩,⟨false,46399876278⟩⟩, ⟨⟨true,4571050070⟩,⟨true,4558301629⟩⟩,
        ⟨⟨false,464006038⟩,⟨false,465676888⟩⟩, ⟨⟨true,48491130⟩,⟨true,48276388⟩⟩,
        ⟨⟨false,5105747⟩,⟨false,5133156⟩⟩, ⟨⟨true,550373⟩,⟨true,546736⟩⟩,
        ⟨⟨false,59068⟩,⟨false,59714⟩⟩, ⟨⟨true,6630⟩,⟨true,6344⟩⟩,
        ⟨⟨false,614⟩,⟨false,863⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6191473925595⟩,⟨false,6193729219404⟩⟩, [
        ⟨⟨false,6168266022176⟩,⟨false,6170534296409⟩⟩,
        ⟨⟨true,487022936770⟩,⟨true,486383101256⟩⟩,
        ⟨⟨false,46239980610⟩,⟨false,46333939515⟩⟩, ⟨⟨true,4539332826⟩,⟨true,4526602330⟩⟩,
        ⟨⟨false,461815679⟩,⟨false,463481068⟩⟩, ⟨⟨true,48199677⟩,⟨true,47985845⟩⟩,
        ⟨⟨false,5077068⟩,⟨false,5104393⟩⟩, ⟨⟨true,547111⟩,⟨true,543442⟩⟩,
        ⟨⟨false,58699⟩,⟨false,59393⟩⟩, ⟨⟨true,6605⟩,⟨true,6275⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6191473925595⟩,⟨false,6193729219404⟩⟩,
        ⟨⟨true,489295829139⟩,⟨true,488655219900⟩⟩,
        ⟨⟨false,46471802059⟩,⟨false,46566041166⟩⟩, ⟨⟨true,4563472643⟩,⟨true,4550691804⟩⟩,
        ⟨⟨false,464364618⟩,⟨false,466037631⟩⟩, ⟨⟨true,48473663⟩,⟨true,48258756⟩⟩,
        ⟨⟨false,5106598⟩,⟨false,5134059⟩⟩, ⟨⟨true,550351⟩,⟨true,546665⟩⟩,
        ⟨⟨false,59052⟩,⟨false,59746⟩⟩, ⟨⟨true,6646⟩,⟨true,6312⟩⟩,
        ⟨⟨false,598⟩,⟨false,895⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6231170444793⟩,⟨false,6233442711608⟩⟩, [
        ⟨⟨false,6207856092038⟩,⟨false,6210141501471⟩⟩,
        ⟨⟨true,484144537062⟩,⟨true,483501609985⟩⟩,
        ⟨⟨false,46452205472⟩,⟨false,46546584526⟩⟩, ⟨⟨true,4523463709⟩,⟨true,4510689078⟩⟩,
        ⟨⟨false,463018661⟩,⟨false,464688306⟩⟩, ⟨⟨true,48107303⟩,⟨true,47893023⟩⟩,
        ⟨⟨false,5084230⟩,⟨false,5111638⟩⟩, ⟨⟨true,546571⟩,⟨true,542850⟩⟩,
        ⟨⟨false,58719⟩,⟨false,59461⟩⟩, ⟨⟨true,6621⟩,⟨true,6243⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6231170444793⟩,⟨false,6233442711608⟩⟩,
        ⟨⟨true,486409469879⟩,⟨true,485765773835⟩⟩,
        ⟨⟨false,46684630320⟩,⟨false,46779289694⟩⟩, ⟨⟨true,4547557175⟩,⟨true,4534732162⟩⟩,
        ⟨⟨false,465571204⟩,⟨false,467248484⟩⟩, ⟨⟨true,48381005⟩,⟨true,48165649⟩⟩,
        ⟨⟨false,5113783⟩,⟨false,5141326⟩⟩, ⟨⟨true,549808⟩,⟨true,546071⟩⟩,
        ⟨⟨false,59072⟩,⟨false,59814⟩⟩, ⟨⟨true,6662⟩,⟨true,6280⟩⟩,
        ⟨⟨false,582⟩,⟨false,927⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6248299147835⟩,⟨false,6250580578602⟩⟩, [
        ⟨⟨false,6224892735860⟩,⟨false,6227187390996⟩⟩,
        ⟨⟨true,482383173620⟩,⟨true,481738554823⟩⟩,
        ⟨⟨false,46635593405⟩,⟨false,46730251277⟩⟩, ⟨⟨true,4504233799⟩,⟨true,4491417808⟩⟩,
        ⟨⟨false,465049517⟩,⟨false,466724721⟩⟩, ⟨⟨true,47891324⟩,⟨true,47676312⟩⟩,
        ⟨⟨false,5107338⟩,⟨false,5134880⟩⟩, ⟨⟨true,544101⟩,⟨true,540322⟩⟩,
        ⟨⟨false,58966⟩,⟨false,59757⟩⟩, ⟨⟨true,6617⟩,⟨true,6191⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6248299147835⟩,⟨false,6250580578602⟩⟩,
        ⟨⟨true,484638452294⟩,⟨true,483993068046⟩⟩,
        ⟨⟨false,46869037778⟩,⟨false,46963976361⟩⟩, ⟨⟨true,4528218826⟩,⟨true,4515352358⟩⟩,
        ⟨⟨false,467613674⟩,⟨false,469296532⟩⟩, ⟨⟨true,48163773⟩,⟨true,47947685⟩⟩,
        ⟨⟨false,5137026⟩,⟨false,5164704⟩⟩, ⟨⟨true,547323⟩,⟨true,543528⟩⟩,
        ⟨⟨false,59320⟩,⟨false,60111⟩⟩, ⟨⟨true,6658⟩,⟨true,6227⟩⟩,
        ⟨⟨false,566⟩,⟨false,959⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,687194767360⟩,⟨true,676622540170⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,687194767360⟩,⟨true,676622540170⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z19B1
