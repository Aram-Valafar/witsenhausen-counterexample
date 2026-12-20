import Discharge.CalEarly.P2Z52D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z52B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z52D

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

private def midA : Iv := ⟨⟨false,14753207126418⟩,⟨false,14755285140757⟩⟩
private def halfA : Iv := ⟨⟨false,3798101740594⟩,⟨false,3798149410430⟩⟩
private def midB : Iv := ⟨⟨false,22562611632364⟩,⟨false,22564805223619⟩⟩
private def halfB : Iv := ⟨⟨false,4011302765350⟩,⟨false,4011370672437⟩⟩
private def midDiff : Iv := ⟨⟨true,7809520082863⟩,⟨true,7809404505944⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889561144395⟩,⟨true,3889501248842⟩⟩,
    ⟨⟨false,129417250588⟩,⟨false,129417674230⟩⟩, ⟨⟨false,821605732⟩,⟨false,821703668⟩⟩,
    ⟨⟨true,15686375⟩,⟨true,15685358⟩⟩, ⟨⟨true,775478⟩,⟨true,775410⟩⟩,
    ⟨⟨false,14938⟩,⟨false,14943⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889501295740⟩,⟨false,3889561129972⟩⟩,
    ⟨⟨false,131992623278⟩,⟨false,131993612453⟩⟩, ⟨⟨false,1174298301⟩,⟨false,1174396040⟩⟩,
    ⟨⟨true,13619879⟩,⟨true,13619753⟩⟩, ⟨⟨true,1042621⟩,⟨true,1042523⟩⟩,
    ⟨⟨false,10938⟩,⟨false,10941⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1164396221861⟩,⟨false,1164726687665⟩⟩, [
        ⟨⟨false,1158145018521⟩,⟨false,1158479194256⟩⟩,
        ⟨⟨true,119828397400⟩,⟨true,119722308615⟩⟩,
        ⟨⟨false,12454749203⟩,⟨false,12473783860⟩⟩, ⟨⟨true,1306544665⟩,⟨true,1303657000⟩⟩,
        ⟨⟨false,137266574⟩,⟨false,137671045⟩⟩, ⟨⟨true,14589667⟩,⟨true,14535522⟩⟩,
        ⟨⟨false,1547533⟩,⟨false,1554594⟩⟩, ⟨⟨true,166519⟩,⟨true,165592⟩⟩,
        ⟨⟨false,17790⟩,⟨false,17936⟩⟩, ⟨⟨true,1962⟩,⟨true,1901⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1164396221861⟩,⟨false,1164726687665⟩⟩,
        ⟨⟨true,120482803279⟩,⟨true,120376650605⟩⟩,
        ⟨⟨false,12523649186⟩,⟨false,12542741106⟩⟩, ⟨⟨true,1313852616⟩,⟨true,1310953225⟩⟩,
        ⟨⟨false,138043402⟩,⟨false,138449755⟩⟩, ⟨⟨true,14673074⟩,⟨true,14618655⟩⟩,
        ⟨⟨false,1556471⟩,⟨false,1563574⟩⟩, ⟨⟨true,167491⟩,⟨true,166555⟩⟩,
        ⟨⟨false,17895⟩,⟨false,18043⟩⟩, ⟨⟨true,1970⟩,⟨true,1914⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1966203911189⟩,⟨false,1966710948422⟩⟩, [
        ⟨⟨false,1957693771759⟩,⟨false,1958206650761⟩⟩,
        ⟨⟨true,179538425074⟩,⟨true,179369207559⟩⟩,
        ⟨⟨false,16959377624⟩,⟨false,16987303827⟩⟩, ⟨⟨true,1651746822⟩,⟨true,1647837395⟩⟩,
        ⟨⟨false,163852366⟩,⟨false,164364333⟩⟩, ⟨⟨true,16674900⟩,⟨true,16609943⟩⟩,
        ⟨⟨false,1710888⟩,⟨false,1719030⟩⟩, ⟨⟨true,179610⟩,⟨true,178550⟩⟩,
        ⟨⟨false,18805⟩,⟨false,19007⟩⟩, ⟨⟨true,2071⟩,⟨true,1961⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1966203911189⟩,⟨false,1966710948422⟩⟩,
        ⟨⟨true,180365442476⟩,⟨true,180196149578⟩⟩,
        ⟨⟨false,17041610209⟩,⟨false,17069608995⟩⟩, ⟨⟨true,1660097513⟩,⟨true,1656173965⟩⟩,
        ⟨⟨false,164711126⟩,⟨false,165225263⟩⟩, ⟨⟨true,16764846⟩,⟨true,16699584⟩⟩,
        ⟨⟨false,1720345⟩,⟨false,1728536⟩⟩, ⟨⟨true,180623⟩,⟨true,179554⟩⟩,
        ⟨⟨false,18916⟩,⟨false,19118⟩⟩, ⟨⟨true,2079⟩,⟨true,1974⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2502143150879⟩,⟨false,2502734444805⟩⟩, [
        ⟨⟨false,2493055388044⟩,⟨false,2493653438338⟩⟩,
        ⟨⟨true,204003894835⟩,⟨true,203797132155⟩⟩,
        ⟨⟨false,18111229766⟩,⟨false,18142720157⟩⟩, ⟨⟨true,1707925313⟩,⟨true,1703746471⟩⟩,
        ⟨⟨false,166634304⟩,⟨false,167164964⟩⟩, ⟨⟨true,16817504⟩,⟨true,16751276⟩⟩,
        ⟨⟨false,1718179⟩,⟨false,1726438⟩⟩, ⟨⟨true,180021⟩,⟨true,178910⟩⟩,
        ⟨⟨false,18805⟩,⟨false,19055⟩⟩, ⟨⟨true,2103⟩,⟨true,1945⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2502143150879⟩,⟨false,2502734444805⟩⟩,
        ⟨⟨true,204858954907⟩,⟨true,204652110719⟩⟩,
        ⟨⟨false,18194857408⟩,⟨false,18226423386⟩⟩, ⟨⟨true,1716347185⟩,⟨true,1712153925⟩⟩,
        ⟨⟨false,167496730⟩,⟨false,168029581⟩⟩, ⟨⟨true,16907639⟩,⟨true,16841109⟩⟩,
        ⟨⟨false,1727646⟩,⟨false,1735953⟩⟩, ⟨⟨true,181035⟩,⟨true,179915⟩⟩,
        ⟨⟨false,18916⟩,⟨false,19166⟩⟩, ⟨⟨true,2111⟩,⟨true,1958⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2849868831955⟩,⟨false,2850493089515⟩⟩, [
        ⟨⟨false,2840721394918⟩,⟨false,2841352575840⟩⟩,
        ⟨⟨true,209750064811⟩,⟨true,209520698030⟩⟩,
        ⟨⟨false,18229923742⟩,⟨false,18262355649⟩⟩, ⟨⟨true,1710685569⟩,⟨true,1706473190⟩⟩,
        ⟨⟨false,166700571⟩,⟨false,167232424⟩⟩, ⟨⟨true,16819233⟩,⟨true,16752929⟩⟩,
        ⟨⟨false,1718202⟩,⟨false,1726509⟩⟩, ⟨⟨true,180053⟩,⟨true,178894⟩⟩,
        ⟨⟨false,18789⟩,⟨false,19087⟩⟩, ⟨⟨true,2135⟩,⟨true,1929⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2849868831955⟩,⟨false,2850493089515⟩⟩,
        ⟨⟨true,210606498318⟩,⟨true,210377047057⟩⟩,
        ⟨⟨false,18313584697⟩,⟨false,18346092436⟩⟩, ⟨⟨true,1719108292⟩,⟨true,1714881482⟩⟩,
        ⟨⟨false,167563019⟩,⟨false,168097062⟩⟩, ⟨⟨true,16909370⟩,⟨true,16842763⟩⟩,
        ⟨⟨false,1727669⟩,⟨false,1736024⟩⟩, ⟨⟨true,181067⟩,⟨true,179899⟩⟩,
        ⟨⟨false,18900⟩,⟨false,19198⟩⟩, ⟨⟨true,2143⟩,⟨true,1942⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3068856448980⟩,⟨false,3069502298022⟩⟩, [
        ⟨⟨false,3059683015978⟩,⟨false,3060335906715⟩⟩,
        ⟨⟨true,206940937970⟩,⟨true,206697617872⟩⟩,
        ⟨⟨false,18281594589⟩,⟨false,18314419687⟩⟩, ⟨⟨true,1709599979⟩,⟨true,1705374954⟩⟩,
        ⟨⟨false,166725067⟩,⟨false,167257363⟩⟩, ⟨⟨true,16818672⟩,⟨true,16752313⟩⟩,
        ⟨⟨false,1718197⟩,⟨false,1726552⟩⟩, ⟨⟨true,180069⟩,⟨true,178862⟩⟩,
        ⟨⟨false,18773⟩,⟨false,19119⟩⟩, ⟨⟨true,2151⟩,⟨true,1897⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3068856448980⟩,⟨false,3069502298022⟩⟩,
        ⟨⟨true,207796823813⟩,⟨true,207553422513⟩⟩,
        ⟨⟨false,18365267876⟩,⟨false,18398168866⟩⟩, ⟨⟨true,1718022411⟩,⟨true,1713782953⟩⟩,
        ⟨⟨false,167587521⟩,⟨false,168122008⟩⟩, ⟨⟨true,16908809⟩,⟨true,16842146⟩⟩,
        ⟨⟨false,1727664⟩,⟨false,1736067⟩⟩, ⟨⟨true,181083⟩,⟨true,179867⟩⟩,
        ⟨⟨false,18884⟩,⟨false,19230⟩⟩, ⟨⟨true,2159⟩,⟨true,1910⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3202719712136⟩,⟨false,3203389659930⟩⟩, [
        ⟨⟨false,3193421002858⟩,⟨false,3194098299393⟩⟩,
        ⟨⟨true,201274404696⟩,⟨true,201022215977⟩⟩,
        ⟨⟨false,18531367932⟩,⟨false,18564867195⟩⟩, ⟨⟨true,1698184524⟩,⟨true,1693912906⟩⟩,
        ⟨⟨false,167263760⟩,⟨false,167799203⟩⟩, ⟨⟨true,16792555⟩,⟨true,16725963⟩⟩,
        ⟨⟨false,1719473⟩,⟨false,1727886⟩⟩, ⟨⟨true,180027⟩,⟨true,178772⟩⟩,
        ⟨⟨false,18757⟩,⟨false,19151⟩⟩, ⟨⟨true,2167⟩,⟨true,1865⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3202719712136⟩,⟨false,3203389659930⟩⟩,
        ⟨⟨true,202124563838⟩,⟨true,201872302024⟩⟩,
        ⟨⟨false,18615311593⟩,⟨false,18648886593⟩⟩, ⟨⟨true,1706593848⟩,⟨true,1702307762⟩⟩,
        ⟨⟨false,168126868⟩,⟨false,168664502⟩⟩, ⟨⟨true,16882658⟩,⟨true,16815762⟩⟩,
        ⟨⟨false,1728941⟩,⟨false,1737403⟩⟩, ⟨⟨true,181041⟩,⟨true,179777⟩⟩,
        ⟨⟨false,18868⟩,⟨false,19262⟩⟩, ⟨⟨true,2175⟩,⟨true,1878⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3282148663924⟩,⟨false,3282839486526⟩⟩, [
        ⟨⟨false,3272640590820⟩,⟨false,3273339058239⟩⟩,
        ⟨⟨true,195563431824⟩,⟨true,195305485378⟩⟩,
        ⟨⟨false,18948843562⟩,⟨false,18983090168⟩⟩, ⟨⟨true,1667245245⟩,⟨true,1662897107⟩⟩,
        ⟨⟨false,169586917⟩,⟨false,170130130⟩⟩, ⟨⟨true,16615941⟩,⟨true,16548546⟩⟩,
        ⟨⟨false,1733045⟩,⟨false,1741564⟩⟩, ⟨⟨true,178995⟩,⟨true,177686⟩⟩,
        ⟨⟨false,18816⟩,⟨false,19259⟩⟩, ⟨⟨true,2182⟩,⟨true,1832⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3282148663924⟩,⟨false,3282839486526⟩⟩,
        ⟨⟨true,196398075740⟩,⟨true,196140064835⟩⟩,
        ⟨⟨false,19033952449⟩,⟨false,19068274793⟩⟩, ⟨⟨true,1675565960⟩,⟨true,1671203294⟩⟩,
        ⟨⟨false,170456840⟩,⟨false,171002260⟩⟩, ⟨⟨true,16705512⟩,⟨true,16637816⟩⟩,
        ⟨⟨false,1742554⟩,⟨false,1751123⟩⟩, ⟨⟨true,180004⟩,⟨true,178688⟩⟩,
        ⟨⟨false,18928⟩,⟨false,19370⟩⟩, ⟨⟨true,2190⟩,⟨true,1845⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3327896628847⟩,⟨false,3328603324027⟩⟩, [
        ⟨⟨false,3318149321019⟩,⟨false,3318863872099⟩⟩,
        ⟨⟨true,190922314819⟩,⟨true,190660589383⟩⟩,
        ⟨⟨false,19425480035⟩,⟨false,19460395632⟩⟩, ⟨⟨true,1617948785⟩,⟨true,1613505177⟩⟩,
        ⟨⟨false,174721013⟩,⟨false,175276741⟩⟩, ⟨⟨true,16077639⟩,⟨true,16008572⟩⟩,
        ⟨⟨false,1789847⟩,⟨false,1798605⟩⟩, ⟨⟨true,172983⟩,⟨true,171602⟩⟩,
        ⟨⟨false,19435⟩,⟨false,19930⟩⟩, ⟨⟨true,2135⟩,⟨true,1737⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3327896628847⟩,⟨false,3328603324027⟩⟩,
        ⟨⟨true,191732216057⟩,⟨true,191470432305⟩⟩,
        ⟨⟨false,19513165900⟩,⟨false,19548157885⟩⟩, ⟨⟨true,1625999265⟩,⟨true,1621540950⟩⟩,
        ⟨⟨false,175619461⟩,⟨false,176177427⟩⟩, ⟨⟨true,16164182⟩,⟨true,16094803⟩⟩,
        ⟨⟨false,1799678⟩,⟨false,1808490⟩⟩, ⟨⟨true,173957⟩,⟨true,172570⟩⟩,
        ⟨⟨false,19551⟩,⟨false,20046⟩⟩, ⟨⟨true,2143⟩,⟨true,1750⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3127043040660⟩,⟨false,3128373703648⟩⟩, [
        ⟨⟨false,3109411790489⟩,⟨false,3110748579856⟩⟩,
        ⟨⟨true,329826551172⟩,⟨true,329474461549⟩⟩,
        ⟨⟨false,35123714351⟩,⟨false,35185242129⟩⟩, ⟨⟨true,3775693199⟩,⟨true,3766354945⟩⟩,
        ⟨⟨false,406142436⟩,⟨false,407463153⟩⟩, ⟨⟨true,44209966⟩,⟨true,44030761⟩⟩,
        ⟨⟨false,4797676⟩,⟨false,4821383⟩⟩, ⟨⟨true,528354⟩,⟨true,525251⟩⟩,
        ⟨⟨false,57749⟩,⟨false,58175⟩⟩, ⟨⟨true,6449⟩,⟨true,6360⟩⟩,
        ⟨⟨false,681⟩,⟨false,736⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3127043040660⟩,⟨false,3128373703648⟩⟩,
        ⟨⟨true,331717947774⟩,⟨true,331365139471⟩⟩,
        ⟨⟨false,35327600766⟩,⟨false,35389363033⟩⟩, ⟨⟨true,3797841034⟩,⟨true,3788459395⟩⟩,
        ⟨⟨false,408551061⟩,⟨false,409878573⟩⟩, ⟨⟨true,44474664⟩,⟨true,44294471⟩⟩,
        ⟨⟨false,4826681⟩,⟨false,4850519⟩⟩, ⟨⟨true,531576⟩,⟨true,528457⟩⟩,
        ⟨⟨false,58105⟩,⟨false,58534⟩⟩, ⟨⟨true,6491⟩,⟨true,6398⟩⟩,
        ⟨⟨false,686⟩,⟨false,743⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4764328724279⟩,⟨false,4766239983254⟩⟩, [
        ⟨⟨false,4741804896683⟩,⟨false,4743725492342⟩⟩,
        ⟨⟨true,455442856711⟩,⟨true,454934553332⟩⟩,
        ⟨⟨false,44879587579⟩,⟨false,44962699522⟩⟩, ⟨⟨true,4545209528⟩,⟨true,4533371689⟩⟩,
        ⟨⟨false,467066033⟩,⟨false,468653900⟩⟩, ⟨⟨true,49122176⟩,⟨true,48915633⟩⟩,
        ⟨⟨false,5192709⟩,⟨false,5219171⟩⟩, ⟨⟨true,560834⟩,⟨true,557434⟩⟩,
        ⟨⟨false,60370⟩,⟨false,60864⟩⟩, ⟨⟨true,6694⟩,⟨true,6553⟩⟩,
        ⟨⟨false,677⟩,⟨false,781⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4764328724279⟩,⟨false,4766239983254⟩⟩,
        ⟨⟨true,457719075596⟩,⟨true,457209900980⟩⟩,
        ⟨⟨false,45114028899⟩,⟨false,45197421837⟩⟩, ⟨⟨true,4569814007⟩,⟨true,4557926118⟩⟩,
        ⟨⟨false,469672804⟩,⟨false,471268248⟩⟩, ⟨⟨true,49403115⟩,⟨true,49195493⟩⟩,
        ⟨⟨false,5223043⟩,⟨false,5249639⟩⟩, ⟨⟨true,564166⟩,⟨true,560748⟩⟩,
        ⟨⟨false,60736⟩,⟨false,61230⟩⟩, ⟨⟨true,6737⟩,⟨true,6592⟩⟩,
        ⟨⟨false,682⟩,⟨false,788⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5593611694078⟩,⟨false,5595758818747⟩⟩, [
        ⟨⟨false,5570122260687⟩,⟨false,5572279876452⟩⟩,
        ⟨⟨true,494836863445⟩,⟨true,494260294907⟩⟩,
        ⟨⟨false,46805157972⟩,⟨false,46894741933⟩⟩, ⟨⟨true,4642562354⟩,⟨true,4630225392⟩⟩,
        ⟨⟨false,472050299⟩,⟨false,473673656⟩⟩, ⟨⟨true,49386069⟩,⟨true,49177074⟩⟩,
        ⟨⟨false,5206628⟩,⟨false,5233284⟩⟩, ⟨⟨true,561619⟩,⟨true,558163⟩⟩,
        ⟨⟨false,60390⟩,⟨false,60932⟩⟩, ⟨⟨true,6726⟩,⟨true,6537⟩⟩,
        ⟨⟨false,661⟩,⟨false,813⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5593611694078⟩,⟨false,5595758818747⟩⟩,
        ⟨⟨true,497161682428⟩,⟨true,496584211283⟩⟩,
        ⟨⟨false,47042098765⟩,⟨false,47131970279⟩⟩, ⟨⟨true,4667298573⟩,⟨true,4654910938⟩⟩,
        ⟨⟨false,474664058⟩,⟨false,476295042⟩⟩, ⟨⟨true,49667389⟩,⟨true,49457313⟩⟩,
        ⟨⟨false,5236983⟩,⟨false,5263773⟩⟩, ⟨⟨true,564952⟩,⟨true,561480⟩⟩,
        ⟨⟨false,60756⟩,⟨false,61298⟩⟩, ⟨⟨true,6769⟩,⟨true,6576⟩⟩,
        ⟨⟨false,666⟩,⟨false,820⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5999932085981⟩,⟨false,6002166557732⟩⟩, [
        ⟨⟨false,5976363123272⟩,⟨false,5978608257287⟩⟩,
        ⟨⟨true,502107429630⟩,⟨true,501501091484⟩⟩,
        ⟨⟨false,46963374481⟩,⟨false,47054252092⟩⟩, ⟨⟨true,4646405610⟩,⟨true,4634020531⟩⟩,
        ⟨⟨false,472146197⟩,⟨false,473771311⟩⟩, ⟨⟨true,49388657⟩,⟨true,49179564⟩⟩,
        ⟨⟨false,5206675⟩,⟨false,5233379⟩⟩, ⟨⟨true,561651⟩,⟨true,558147⟩⟩,
        ⟨⟨false,60374⟩,⟨false,60964⟩⟩, ⟨⟨true,6758⟩,⟨true,6521⟩⟩,
        ⟨⟨false,645⟩,⟨false,845⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5999932085981⟩,⟨false,6002166557732⟩⟩,
        ⟨⟨true,504434161171⟩,⟨true,503826915105⟩⟩,
        ⟨⟨false,47200363477⟩,⟨false,47291529026⟩⟩, ⟨⟨true,4671143109⟩,⟨true,4658707335⟩⟩,
        ⟨⟨false,474759990⟩,⟨false,476392733⟩⟩, ⟨⟨true,49669978⟩,⟨true,49459804⟩⟩,
        ⟨⟨false,5237030⟩,⟨false,5263868⟩⟩, ⟨⟨true,564984⟩,⟨true,561464⟩⟩,
        ⟨⟨false,60740⟩,⟨false,61330⟩⟩, ⟨⟨true,6801⟩,⟨true,6560⟩⟩,
        ⟨⟨false,650⟩,⟨false,852⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6192509659664⟩,⟨false,6194786735067⟩⟩, [
        ⟨⟨false,6168919582241⟩,⟨false,6171207425671⟩⟩,
        ⟨⟨true,499790994055⟩,⟨true,499171445979⟩⟩,
        ⟨⟨false,47005331224⟩,⟨false,47096532782⟩⟩, ⟨⟨true,4645530091⟩,⟨true,4633134901⟩⟩,
        ⟨⟨false,472165919⟩,⟨false,473791390⟩⟩, ⟨⟨true,49388210⟩,⟨true,49179064⟩⟩,
        ⟨⟨false,5206667⟩,⟨false,5233419⟩⟩, ⟨⟨true,561668⟩,⟨true,558116⟩⟩,
        ⟨⟨false,60358⟩,⟨false,60996⟩⟩, ⟨⟨true,6775⟩,⟨true,6490⟩⟩,
        ⟨⟨false,629⟩,⟨false,877⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6192509659664⟩,⟨false,6194786735067⟩⟩,
        ⟨⟨true,502117283987⟩,⟨true,501496830523⟩⟩,
        ⟨⟨false,47242330169⟩,⟨false,47333819673⟩⟩, ⟨⟨true,4670267354⟩,⟨true,4657821471⟩⟩,
        ⟨⟨false,474779716⟩,⟨false,476412820⟩⟩, ⟨⟨true,49669531⟩,⟨true,49459304⟩⟩,
        ⟨⟨false,5237022⟩,⟨false,5263908⟩⟩, ⟨⟨true,565001⟩,⟨true,561433⟩⟩,
        ⟨⟨false,60724⟩,⟨false,61362⟩⟩, ⟨⟨true,6818⟩,⟨true,6529⟩⟩,
        ⟨⟨false,634⟩,⟨false,884⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6280799185688⟩,⟨false,6283104958395⟩⟩, [
        ⟨⟨false,6257126944257⟩,⟨false,6259443698275⟩⟩,
        ⟨⟨true,496066751508⟩,⟨true,495441153573⟩⟩,
        ⟨⟨false,47169120966⟩,⟨false,47260795043⟩⟩, ⟨⟨true,4638045606⟩,⟨true,4625620398⟩⟩,
        ⟨⟨false,472519783⟩,⟨false,474147267⟩⟩, ⟨⟨true,49370988⟩,⟨true,49161685⟩⟩,
        ⟨⟨false,5207504⟩,⟨false,5234310⟩⟩, ⟨⟨true,561648⟩,⟨true,558047⟩⟩,
        ⟨⟨false,60342⟩,⟨false,61028⟩⟩, ⟨⟨true,6791⟩,⟨true,6458⟩⟩,
        ⟨⟨false,613⟩,⟨false,909⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6280799185688⟩,⟨false,6283104958395⟩⟩,
        ⟨⟨true,498389287274⟩,⟨true,497762788474⟩⟩,
        ⟨⟨false,47406297503⟩,⟨false,47498259429⟩⟩, ⟨⟨true,4662774221⟩,⟨true,4650298304⟩⟩,
        ⟨⟨false,475134011⟩,⟨false,476769133⟩⟩, ⟨⟨true,49652289⟩,⟨true,49441901⟩⟩,
        ⟨⟨false,5237862⟩,⟨false,5264800⟩⟩, ⟨⟨true,564981⟩,⟨true,561363⟩⟩,
        ⟨⟨false,60708⟩,⟨false,61394⟩⟩, ⟨⟨true,6834⟩,⟨true,6497⟩⟩,
        ⟨⟨false,618⟩,⟨false,916⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6319955311090⟩,⟨false,6322277950333⟩⟩, [
        ⟨⟨false,6296178171897⟩,⟨false,6298511940631⟩⟩,
        ⟨⟨true,493228787598⟩,⟨true,492600302858⟩⟩,
        ⟨⟨false,47378276026⟩,⟨false,47470340828⟩⟩, ⟨⟨true,4622412265⟩,⟨true,4609946138⟩⟩,
        ⟨⟨false,473704454⟩,⟨false,475335873⟩⟩, ⟨⟨true,49280048⟩,⟨true,49070331⟩⟩,
        ⟨⟨false,5214552⟩,⟨false,5241436⟩⟩, ⟨⟨true,561114⟩,⟨true,557462⟩⟩,
        ⟨⟨false,60361⟩,⟨false,61096⟩⟩, ⟨⟨true,6807⟩,⟨true,6426⟩⟩,
        ⟨⟨false,597⟩,⟨false,941⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6319955311090⟩,⟨false,6322277950333⟩⟩,
        ⟨⟨true,495543482935⟩,⟨true,494914101589⟩⟩,
        ⟨⟨false,47616046714⟩,⟨false,47708399476⟩⟩, ⟨⟨true,4647095252⟩,⟨true,4634578386⟩⟩,
        ⟨⟨false,476322227⟩,⟨false,477961291⟩⟩, ⟨⟨true,49561073⟩,⟨true,49350268⟩⟩,
        ⟨⟨false,5244935⟩,⟨false,5271951⟩⟩, ⟨⟨true,564445⟩,⟨true,560776⟩⟩,
        ⟨⟨false,60728⟩,⟨false,61462⟩⟩, ⟨⟨true,6850⟩,⟨true,6465⟩⟩,
        ⟨⟨false,602⟩,⟨false,948⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6336754069460⟩,⟨false,6339085752748⟩⟩, [
        ⟨⟨false,6312886674908⟩,⟨false,6315229560615⟩⟩,
        ⟨⟨true,491501580514⟩,⟨true,490871503000⟩⟩,
        ⟨⟨false,47558085123⟩,⟨false,47650408810⟩⟩, ⟨⟨true,4603559878⟩,⟨true,4591055430⟩⟩,
        ⟨⟨false,475695222⟩,⟨false,477331783⟩⟩, ⟨⟨true,49068354⟩,⟨true,48857958⟩⟩,
        ⟨⟨false,5237199⟩,⟨false,5264209⟩⟩, ⟨⟨true,558696⟩,⟨true,554984⟩⟩,
        ⟨⟨false,60604⟩,⟨false,61389⟩⟩, ⟨⟨true,6803⟩,⟨true,6374⟩⟩,
        ⟨⟨false,581⟩,⟨false,973⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6336754069460⟩,⟨false,6339085752748⟩⟩,
        ⟨⟨true,493806811988⟩,⟨true,493175840941⟩⟩,
        ⟨⟨false,47796855130⟩,⟨false,47889467161⟩⟩, ⟨⟨true,4628136584⟩,⟨true,4615581312⟩⟩,
        ⟨⟨false,478324375⟩,⟨false,479968597⟩⟩, ⟨⟨true,49348151⟩,⟨true,49136666⟩⟩,
        ⟨⟨false,5267714⟩,⟨false,5294857⟩⟩, ⟨⟨true,562011⟩,⟨true,558285⟩⟩,
        ⟨⟨false,60973⟩,⟨false,61757⟩⟩, ⟨⟨true,6846⟩,⟨true,6413⟩⟩,
        ⟨⟨false,586⟩,⟨false,980⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,0⟩,⟨false,10572227190⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,0⟩,⟨false,10572227190⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z52B0
