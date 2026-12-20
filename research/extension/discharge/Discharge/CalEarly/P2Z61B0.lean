import Discharge.CalEarly.P2Z61D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z61B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z61D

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

private def midA : Iv := ⟨⟨false,14790615341454⟩,⟨false,14792693821403⟩⟩
private def halfA : Iv := ⟨⟨false,3798960737169⟩,⟨false,3799008517610⟩⟩
private def midB : Iv := ⟨⟨false,22602101907492⟩,⟨false,22604296161671⟩⟩
private def halfB : Iv := ⟨⟨false,4012525828864⟩,⟨false,4012593822663⟩⟩
private def midDiff : Iv := ⟨⟨true,7811602340269⟩,⟨true,7811486566035⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890639826233⟩,⟨true,3890578854755⟩⟩,
    ⟨⟨false,129424896867⟩,⟨false,129425323048⟩⟩, ⟨⟨false,823367968⟩,⟨false,823465952⟩⟩,
    ⟨⟨true,15668211⟩,⟨true,15667188⟩⟩, ⟨⟨true,776619⟩,⟨true,776551⟩⟩,
    ⟨⟨false,14907⟩,⟨false,14913⟩⟩, ⟨⟨false,818⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890579393028⟩,⟨false,3890639320426⟩⟩,
    ⟨⟨false,132010451848⟩,⟨false,132011443799⟩⟩, ⟨⟨false,1176057831⟩,⟨false,1176155614⟩⟩,
    ⟨⟨true,13617748⟩,⟨true,13617617⟩⟩, ⟨⟨true,1044298⟩,⟨true,1044200⟩⟩,
    ⟨⟨false,10924⟩,⟨false,10927⟩⟩, ⟨⟨false,1354⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1169571287511⟩,⟨false,1169903807199⟩⟩, [
        ⟨⟨false,1163291268666⟩,⟨false,1163627627167⟩⟩,
        ⟨⟨true,120370949968⟩,⟨true,120263145975⟩⟩,
        ⟨⟨false,12511919956⟩,⟨false,12531290302⟩⟩, ⟨⟨true,1312674044⟩,⟨true,1309734523⟩⟩,
        ⟨⟨false,137916141⟩,⟨false,138327866⟩⟩, ⟨⟨true,14660413⟩,⟨true,14605310⟩⟩,
        ⟨⟨false,1555067⟩,⟨false,1562252⟩⟩, ⟨⟨true,167352⟩,⟨true,166409⟩⟩,
        ⟨⟨false,17879⟩,⟨false,18028⟩⟩, ⟨⟨true,1970⟩,⟨true,1914⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1169571287511⟩,⟨false,1169903807199⟩⟩,
        ⟨⟨true,121028413825⟩,⟨true,120920551015⟩⟩,
        ⟨⟨false,12581147309⟩,⟨false,12600575267⟩⟩, ⟨⟨true,1320017298⟩,⟨true,1317065913⟩⟩,
        ⟨⟨false,138696766⟩,⟨false,139110399⟩⟩, ⟨⟨true,14744234⟩,⟨true,14688853⟩⟩,
        ⟨⟨false,1564050⟩,⟨false,1571275⟩⟩, ⟨⟨true,168327⟩,⟨true,167378⟩⟩,
        ⟨⟨false,17987⟩,⟨false,18135⟩⟩, ⟨⟨true,1979⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1973947388847⟩,⟨false,1974457424213⟩⟩, [
        ⟨⟨false,1965400713010⟩,⟨false,1965916782337⟩⟩,
        ⟨⟨true,180278755843⟩,⟨true,180106781147⟩⟩,
        ⟨⟨false,17031826788⟩,⟨false,17060240971⟩⟩, ⟨⟨true,1659092093⟩,⟨true,1655113491⟩⟩,
        ⟨⟨false,164596845⟩,⟨false,165117853⟩⟩, ⟨⟨true,16753402⟩,⟨true,16687314⟩⟩,
        ⟨⟨false,1719033⟩,⟨false,1727316⟩⟩, ⟨⟨true,180495⟩,⟨true,179418⟩⟩,
        ⟨⟨false,18901⟩,⟨false,19103⟩⟩, ⟨⟨true,2079⟩,⟨true,1974⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1973947388847⟩,⟨false,1974457424213⟩⟩,
        ⟨⟨true,181109434816⟩,⟨true,180937391765⟩⟩,
        ⟨⟨false,17114434690⟩,⟨false,17142921871⟩⟩, ⟨⟨true,1667481940⟩,⟨true,1663489054⟩⟩,
        ⟨⟨false,165459713⟩,⟨false,165982918⟩⟩, ⟨⟨true,16843787⟩,⟨true,16777391⟩⟩,
        ⟨⟨false,1728539⟩,⟨false,1736866⟩⟩, ⟨⟨true,181512⟩,⟨true,180429⟩⟩,
        ⟨⟨false,19011⟩,⟨false,19212⟩⟩, ⟨⟨true,2088⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2510931821295⟩,⟨false,2511526514828⟩⟩, [
        ⟨⟨false,2501806218115⟩,⟨false,2502407885321⟩⟩,
        ⟨⟨true,204795829860⟩,⟨true,204585685359⟩⟩,
        ⟨⟨false,18186231319⟩,⟨false,18218267007⟩⟩, ⟨⟨true,1715405311⟩,⟨true,1711153175⟩⟩,
        ⟨⟨false,167385597⟩,⟨false,167925565⟩⟩, ⟨⟨true,16896381⟩,⟨true,16829007⟩⟩,
        ⟨⟨false,1726341⟩,⟨false,1734742⟩⟩, ⟨⟨true,180908⟩,⟨true,179779⟩⟩,
        ⟨⟨false,18901⟩,⟨false,19151⟩⟩, ⟨⟨true,2111⟩,⟨true,1958⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2510931821295⟩,⟨false,2511526514828⟩⟩,
        ⟨⟨true,205654617632⟩,⟨true,205444399144⟩⟩,
        ⟨⟨false,18270237751⟩,⟨false,18302349443⟩⟩, ⟨⟨true,1723866520⟩,⟨true,1719599802⟩⟩,
        ⟨⟨false,168252136⟩,⟨false,168794331⟩⟩, ⟨⟨true,16986961⟩,⟨true,16919277⟩⟩,
        ⟨⟨false,1735858⟩,⟨false,1744303⟩⟩, ⟨⟨true,181926⟩,⟨true,180791⟩⟩,
        ⟨⟨false,19011⟩,⟨false,19260⟩⟩, ⟨⟨true,2120⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2858895784900⟩,⟨false,2859523608432⟩⟩, [
        ⟨⟨false,2849710431791⟩,⟨false,2850345401668⟩⟩,
        ⟨⟨true,210548021445⟩,⟨true,210314905140⟩⟩,
        ⟨⟨false,18305064764⟩,⟨false,18338054498⟩⟩, ⟨⟨true,1718169574⟩,⟨true,1713883497⟩⟩,
        ⟨⟨false,167451962⟩,⟨false,167993133⟩⟩, ⟨⟨true,16898114⟩,⟨true,16830662⟩⟩,
        ⟨⟨false,1726364⟩,⟨false,1734813⟩⟩, ⟨⟨true,180940⟩,⟨true,179763⟩⟩,
        ⟨⟨false,18885⟩,⟨false,19183⟩⟩, ⟨⟨true,2143⟩,⟨true,1942⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2858895784900⟩,⟨false,2859523608432⟩⟩,
        ⟨⟨true,211408184526⟩,⟨true,211174991315⟩⟩,
        ⟨⟨false,18389104557⟩,⟨false,18422170547⟩⟩, ⟨⟨true,1726631634⟩,⟨true,1722330961⟩⟩,
        ⟨⟨false,168318522⟩,⟨false,168861920⟩⟩, ⟨⟨true,16988694⟩,⟨true,16920932⟩⟩,
        ⟨⟨false,1735881⟩,⟨false,1744374⟩⟩, ⟨⟨true,181958⟩,⟨true,180775⟩⟩,
        ⟨⟨false,18995⟩,⟨false,19292⟩⟩, ⟨⟨true,2152⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3077753862797⟩,⟨false,3078403357801⟩⟩, [
        ⟨⟨false,3068542537935⟩,⟨false,3069199300321⟩⟩,
        ⟨⟨true,207741501656⟩,⟨true,207494221255⟩⟩,
        ⟨⟨false,18356681936⟩,⟨false,18390069979⟩⟩, ⟨⟨true,1717085190⟩,⟨true,1712786330⟩⟩,
        ⟨⟨false,167476431⟩,⟨false,168018047⟩⟩, ⟨⟨true,16897553⟩,⟨true,16830047⟩⟩,
        ⟨⟨false,1726359⟩,⟨false,1734856⟩⟩, ⟨⟨true,180956⟩,⟨true,179731⟩⟩,
        ⟨⟨false,18869⟩,⟨false,19215⟩⟩, ⟨⟨true,2159⟩,⟨true,1910⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3077753862797⟩,⟨false,3078403357801⟩⟩,
        ⟨⟨true,208601117630⟩,⟨true,208353763627⟩⟩,
        ⟨⟨false,18440734042⟩,⟨false,18474198406⟩⟩, ⟨⟨true,1725546960⟩,⟨true,1721233498⟩⟩,
        ⟨⟨false,168342995⟩,⟨false,168886843⟩⟩, ⟨⟨true,16988133⟩,⟨true,16920317⟩⟩,
        ⟨⟨false,1735876⟩,⟨false,1744417⟩⟩, ⟨⟨true,181974⟩,⟨true,180743⟩⟩,
        ⟨⟨false,18979⟩,⟨false,19324⟩⟩, ⟨⟨true,2168⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3211365442601⟩,⟨false,3212039059690⟩⟩, [
        ⟨⟨false,3202029083688⟩,⟨false,3202710280244⟩⟩,
        ⟨⟨true,202085921866⟩,⟨true,201829656810⟩⟩,
        ⟨⟨false,18605961077⟩,⟨false,18640033238⟩⟩, ⟨⟨true,1705692723⟩,⟨true,1701346638⟩⟩,
        ⟨⟨false,168014032⟩,⟨false,168558823⟩⟩, ⟨⟨true,16871490⟩,⟨true,16803750⟩⟩,
        ⟨⟨false,1727634⟩,⟨false,1736187⟩⟩, ⟨⟨true,180914⟩,⟨true,179641⟩⟩,
        ⟨⟨false,18853⟩,⟨false,19247⟩⟩, ⟨⟨true,2175⟩,⟨true,1878⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3211365442601⟩,⟨false,3212039059690⟩⟩,
        ⟨⟨true,202939822430⟩,⟨true,202683491981⟩⟩,
        ⟨⟨false,18690283013⟩,⟨false,18724431348⟩⟩, ⟨⟨true,1714141411⟩,⟨true,1709780687⟩⟩,
        ⟨⟨false,168881242⟩,⟨false,169428275⟩⟩, ⟨⟨true,16962036⟩,⟨true,16893985⟩⟩,
        ⟨⟨false,1737152⟩,⟨false,1745750⟩⟩, ⟨⟨true,181932⟩,⟨true,180653⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19356⟩⟩, ⟨⟨true,2184⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3290541770541⟩,⟨false,3291236244038⟩⟩, [
        ⟨⟨false,3280996706443⟩,⟨false,3281699060161⟩⟩,
        ⟨⟨true,196393094413⟩,⟨true,196131011668⟩⟩,
        ⟨⟨false,19022112068⟩,⟨false,19056940583⟩⟩, ⟨⟨true,1674851407⟩,⟨true,1670427806⟩⟩,
        ⟨⟨false,170329856⟩,⟨false,170882516⟩⟩, ⟨⟨true,16695430⟩,⟨true,16626883⟩⟩,
        ⟨⟨false,1741162⟩,⟨false,1749824⟩⟩, ⟨⟨true,179885⟩,⟨true,178557⟩⟩,
        ⟨⟨false,18912⟩,⟨false,19354⟩⟩, ⟨⟨true,2190⟩,⟨true,1845⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3290541770541⟩,⟨false,3291236244038⟩⟩,
        ⟨⟨true,197231528470⟩,⟨true,196969389135⟩⟩,
        ⟨⟨false,19107595580⟩,⟨false,19142500272⟩⟩, ⟨⟨true,1683211765⟩,⟨true,1678773457⟩⟩,
        ⟨⟨false,171203860⟩,⟨false,171758774⟩⟩, ⟨⟨true,16785446⟩,⟨true,16716585⟩⟩,
        ⟨⟨false,1750722⟩,⟨false,1759431⟩⟩, ⟨⟨true,180900⟩,⟨true,179567⟩⟩,
        ⟨⟨false,19022⟩,⟨false,19464⟩⟩, ⟨⟨true,2199⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3336084211290⟩,⟨false,3336794517989⟩⟩, [
        ⟨⟨false,3326300968070⟩,⟨false,3327019369622⟩⟩,
        ⟨⟨true,191772687736⟩,⟨true,191506797597⟩⟩,
        ⟨⟨false,19496636255⟩,⟨false,19532140034⟩⟩, ⟨⟨true,1625771862⟩,⟨true,1621251783⟩⟩,
        ⟨⟨false,175441528⟩,⟨false,176006845⟩⟩, ⟨⟨true,16159463⟩,⟨true,16089223⟩⟩,
        ⟨⟨false,1797718⟩,⟨false,1806625⟩⟩, ⟨⟨true,173899⟩,⟨true,172500⟩⟩,
        ⟨⟨false,19529⟩,⟨false,20021⟩⟩, ⟨⟨true,2143⟩,⟨true,1750⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3336084211290⟩,⟨false,3336794517989⟩⟩,
        ⟨⟨true,192586487506⟩,⟨true,192320547133⟩⟩,
        ⟨⟨false,19584685542⟩,⟨false,19620266139⟩⟩, ⟨⟨true,1633863151⟩,⟨true,1629328183⟩⟩,
        ⟨⟨false,176343934⟩,⟨false,176911539⟩⟩, ⟨⟨true,16246463⟩,⟨true,16175901⟩⟩,
        ⟨⟨false,1807602⟩,⟨false,1816554⟩⟩, ⟨⟨true,174879⟩,⟨true,173472⟩⟩,
        ⟨⟨false,19643⟩,⟨false,20136⟩⟩, ⟨⟨true,2152⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3143778220277⟩,⟨false,3145118896972⟩⟩, [
        ⟨⟨false,3126046968407⟩,⟨false,3127393807775⟩⟩,
        ⟨⟨true,331644658580⟩,⟨true,331289987179⟩⟩,
        ⟨⟨false,35322845264⟩,⟨false,35384825639⟩⟩, ⟨⟨true,3797708780⟩,⟨true,3788301220⟩⟩,
        ⟨⟨false,408572299⟩,⟨false,409902929⟩⟩, ⟨⟨true,44481544⟩,⟨true,44300970⟩⟩,
        ⟨⟨false,4827853⟩,⟨false,4851736⟩⟩, ⟨⟨true,531761⟩,⟨true,528636⟩⟩,
        ⟨⟨false,58129⟩,⟨false,58560⟩⟩, ⟨⟨true,6493⟩,⟨true,6402⟩⟩,
        ⟨⟨false,687⟩,⟨false,744⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3143778220277⟩,⟨false,3145118896972⟩⟩,
        ⟨⟨true,333547082515⟩,⟨true,333191686545⟩⟩,
        ⟨⟨false,35527951986⟩,⟨false,35590168631⟩⟩, ⟨⟨true,3819992655⟩,⟨true,3810541377⟩⟩,
        ⟨⟨false,410996082⟩,⟨false,412333552⟩⟩, ⟨⟨true,44747946⟩,⟨true,44566381⟩⟩,
        ⟨⟨false,4857046⟩,⟨false,4881066⟩⟩, ⟨⟨true,535010⟩,⟨true,531855⟩⟩,
        ⟨⟨false,58486⟩,⟨false,58920⟩⟩, ⟨⟨true,6530⟩,⟨true,6445⟩⟩,
        ⟨⟨false,692⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4787403357122⟩,⟨false,4789328323817⟩⟩, [
        ⟨⟨false,4764758782446⟩,⟨false,4766693138071⟩⟩,
        ⟨⟨true,457770711249⟩,⟨true,457258908106⟩⟩,
        ⟨⟨false,45120059705⟩,⟨false,45203751036⟩⟩, ⟨⟨true,4570627168⟩,⟨true,4558705182⟩⟩,
        ⟨⟨false,469775598⟩,⟨false,471374989⟩⟩, ⟨⟨true,49417186⟩,⟨true,49209105⟩⟩,
        ⟨⟨false,5224836⟩,⟨false,5251485⟩⟩, ⟨⟨true,564406⟩,⟨true,560980⟩⟩,
        ⟨⟨false,60764⟩,⟨false,61263⟩⟩, ⟨⟨true,6739⟩,⟨true,6596⟩⟩,
        ⟨⟨false,683⟩,⟨false,789⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4787403357122⟩,⟨false,4789328323817⟩⟩,
        ⟨⟨true,460059658205⟩,⟨true,459546976940⟩⟩,
        ⟨⟨false,45355861700⟩,⟨false,45439836072⟩⟩, ⟨⟨true,4595379400⟩,⟨true,4583406993⟩⟩,
        ⟨⟨false,472398509⟩,⟨false,474005523⟩⟩, ⟨⟨true,49699911⟩,⟨true,49490747⟩⟩,
        ⟨⟨false,5255358⟩,⟨false,5282160⟩⟩, ⟨⟨true,567767⟩,⟨true,564311⟩⟩,
        ⟨⟨false,61132⟩,⟨false,61634⟩⟩, ⟨⟨true,6778⟩,⟨true,6641⟩⟩,
        ⟨⟨false,688⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5618655072722⟩,⟨false,5620817163568⟩⟩, [
        ⟨⟨false,5595042158193⟩,⟨false,5597214796823⟩⟩,
        ⟨⟨true,497267492793⟩,⟨true,496687128213⟩⟩,
        ⟨⟨false,47051075688⟩,⟨false,47141267085⟩⟩, ⟨⟨true,4668276595⟩,⟨true,4655853281⟩⟩,
        ⟨⟨false,474776020⟩,⟨false,476411062⟩⟩, ⟨⟨true,49681988⟩,⟨true,49471447⟩⟩,
        ⟨⟨false,5238806⟩,⟨false,5265648⟩⟩, ⟨⟨true,565194⟩,⟨true,561716⟩⟩,
        ⟨⟨false,60784⟩,⟨false,61331⟩⟩, ⟨⟨true,6771⟩,⟨true,6580⟩⟩,
        ⟨⟨false,667⟩,⟨false,821⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5618655072722⟩,⟨false,5620817163568⟩⟩,
        ⟨⟨true,499605187772⟩,⟨true,499023913574⟩⟩,
        ⟨⟨false,47289385268⟩,⟨false,47379866288⟩⟩, ⟨⟨true,4693161017⟩,⟨true,4680686661⟩⟩,
        ⟨⟨false,477405942⟩,⟨false,479048662⟩⟩, ⟨⟨true,49965093⟩,⟨true,49753469⟩⟩,
        ⟨⟨false,5269348⟩,⟨false,5296344⟩⟩, ⟨⟨true,568555⟩,⟨true,565047⟩⟩,
        ⟨⟨false,61152⟩,⟨false,61702⟩⟩, ⟨⟨true,6810⟩,⟨true,6625⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6025324152917⟩,⟨false,6027573991905⟩⟩, [
        ⟨⟨false,6001631583791⟩,⟨false,6003892142329⟩⟩,
        ⟨⟨true,504547386222⟩,⟨true,503937171689⟩⟩,
        ⟨⟨false,47209540340⟩,⟨false,47301028898⟩⟩, ⟨⟨true,4672126872⟩,⟨true,4659655295⟩⟩,
        ⟨⟨false,474872114⟩,⟨false,476508917⟩⟩, ⟨⟨true,49684580⟩,⟨true,49473942⟩⟩,
        ⟨⟨false,5238853⟩,⟨false,5265743⟩⟩, ⟨⟨true,565226⟩,⟨true,561700⟩⟩,
        ⟨⟨false,60768⟩,⟨false,61363⟩⟩, ⟨⟨true,6803⟩,⟨true,6564⟩⟩,
        ⟨⟨false,651⟩,⟨false,853⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6025324152917⟩,⟨false,6027573991905⟩⟩,
        ⟨⟨true,506886997247⟩,⟨true,506275867765⟩⟩,
        ⟨⟨false,47447898218⟩,⟨false,47539676791⟩⟩, ⟨⟨true,4697012575⟩,⟨true,4684489939⟩⟩,
        ⟨⟨false,477502070⟩,⟨false,479146551⟩⟩, ⟨⟨true,49967687⟩,⟨true,49755964⟩⟩,
        ⟨⟨false,5269395⟩,⟨false,5296439⟩⟩, ⟨⟨true,568587⟩,⟨true,565031⟩⟩,
        ⟨⟨false,61136⟩,⟨false,61734⟩⟩, ⟨⟨true,6842⟩,⟨true,6609⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6217771615782⟩,⟨false,6220064186641⟩⟩, [
        ⟨⟨false,6194057953251⟩,⟨false,6196361349564⟩⟩,
        ⟨⟨true,502233214091⟩,⟨true,501609777058⟩⟩,
        ⟨⟨false,47251454271⟩,⟨false,47343266896⟩⟩, ⟨⟨true,4671252244⟩,⟨true,4658770554⟩⟩,
        ⟨⟨false,474891819⟩,⟨false,476528978⟩⟩, ⟨⟨true,49684134⟩,⟨true,49473443⟩⟩,
        ⟨⟨false,5238845⟩,⟨false,5265783⟩⟩, ⟨⟨true,565243⟩,⟨true,561669⟩⟩,
        ⟨⟨false,60752⟩,⟨false,61395⟩⟩, ⟨⟨true,6820⟩,⟨true,6533⟩⟩,
        ⟨⟨false,635⟩,⟨false,885⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6217771615782⟩,⟨false,6220064186641⟩⟩,
        ⟨⟨true,504572383950⟩,⟨true,503948034503⟩⟩,
        ⟨⟨false,47489822086⟩,⟨false,47581924738⟩⟩, ⟨⟨true,4696137715⟩,⟨true,4683604960⟩⟩,
        ⟨⟨false,477521779⟩,⟨false,479166616⟩⟩, ⟨⟨true,49967241⟩,⟨true,49755464⟩⟩,
        ⟨⟨false,5269387⟩,⟨false,5296479⟩⟩, ⟨⟨true,568604⟩,⟨true,565000⟩⟩,
        ⟨⟨false,61120⟩,⟨false,61766⟩⟩, ⟨⟨true,6859⟩,⟨true,6578⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6305864496589⟩,⟨false,6308185784212⟩⟩, [
        ⟨⟨false,6282068849390⟩,⟨false,6284401175652⟩⟩,
        ⟨⟨true,498517201647⟩,⟨true,497887719997⟩⟩,
        ⟨⟨false,47414885749⟩,⟨false,47507170636⟩⟩, ⟨⟨true,4663783888⟩,⟨true,4651272201⟩⟩,
        ⟨⟨false,475244935⟩,⟨false,476884106⟩⟩, ⟨⟨true,49666948⟩,⟨true,49456098⟩⟩,
        ⟨⟨false,5239680⟩,⟨false,5266673⟩⟩, ⟨⟨true,565223⟩,⟨true,561601⟩⟩,
        ⟨⟨false,60736⟩,⟨false,61427⟩⟩, ⟨⟨true,6836⟩,⟨true,6501⟩⟩,
        ⟨⟨false,619⟩,⟨false,917⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6305864496589⟩,⟨false,6308185784212⟩⟩,
        ⟨⟨true,500852625416⟩,⟨true,500222235874⟩⟩,
        ⟨⟨false,47653430781⟩,⟨false,47746005599⟩⟩, ⟨⟨true,4688660727⟩,⟨true,4676097962⟩⟩,
        ⟨⟨false,477875326⟩,⟨false,479522177⟩⟩, ⟨⟨true,49950034⟩,⟨true,49738094⟩⟩,
        ⟨⟨false,5270224⟩,⟨false,5297370⟩⟩, ⟨⟨true,568584⟩,⟨true,564931⟩⟩,
        ⟨⟨false,61104⟩,⟨false,61798⟩⟩, ⟨⟨true,6875⟩,⟨true,6546⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6344871960327⟩,⟨false,6347210092582⟩⟩, [
        ⟨⟨false,6320971797576⟩,⟨false,6323321116329⟩⟩,
        ⟨⟨true,495689799810⟩,⟨true,495057438234⟩⟩,
        ⟨⟨false,47623278194⟩,⟨false,47715952916⟩⟩, ⟨⟨true,4648206346⟩,⟨true,4635653823⟩⟩,
        ⟨⟨false,476425467⟩,⟨false,478068573⟩⟩, ⟨⟨true,49576321⟩,⟨true,49365054⟩⟩,
        ⟨⟨false,5246708⟩,⟨false,5273779⟩⟩, ⟨⟨true,564692⟩,⟨true,561018⟩⟩,
        ⟨⟨false,60755⟩,⟨false,61495⟩⟩, ⟨⟨true,6852⟩,⟨true,6469⟩⟩,
        ⟨⟨false,603⟩,⟨false,949⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6344871960327⟩,⟨false,6347210092582⟩⟩,
        ⟨⟨true,498017411118⟩,⟨true,497384145896⟩⟩,
        ⟨⟨false,47862415300⟩,⟨false,47955380067⟩⟩, ⟨⟨true,4673037715⟩,⟨true,4660434081⟩⟩,
        ⟨⟨false,479059396⟩,⟨false,480710182⟩⟩, ⟨⟨true,49859131⟩,⟨true,49646771⟩⟩,
        ⟨⟨false,5277272⟩,⟨false,5304496⟩⟩, ⟨⟨true,568050⟩,⟨true,564346⟩⟩,
        ⟨⟨false,61123⟩,⟨false,61866⟩⟩, ⟨⟨true,6891⟩,⟨true,6514⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6361580280504⟩,⟨false,6363927428440⟩⟩, [
        ⟨⟨false,6337590329744⟩,⟨false,6339948736821⟩⟩,
        ⟨⟨true,493971716759⟩,⟨true,493337767861⟩⟩,
        ⟨⟨false,47802155875⟩,⟨false,47895088447⟩⟩, ⟨⟨true,4629449682⟩,⟨true,4616858984⟩⟩,
        ⟨⟨false,478406329⟩,⟨false,480054563⟩⟩, ⟨⟨true,49365657⟩,⟨true,49153714⟩⟩,
        ⟨⟨false,5269249⟩,⟨false,5296444⟩⟩, ⟨⟨true,562284⟩,⟨true,558553⟩⟩,
        ⟨⟨false,60994⟩,⟨false,61786⟩⟩, ⟨⟨true,6848⟩,⟨true,6417⟩⟩,
        ⟨⟨false,587⟩,⟨false,981⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6361580280504⟩,⟨false,6363927428440⟩⟩,
        ⟨⟨true,496289912239⟩,⟨true,495655062758⟩⟩,
        ⟨⟨false,48042287334⟩,⟨false,48135510330⟩⟩, ⟨⟨true,4654175289⟩,⟨true,4641533396⟩⟩,
        ⟨⟨false,481051585⟩,⟨false,482707515⟩⟩, ⟨⟨true,49647246⟩,⟨true,49434209⟩⟩,
        ⟨⟨false,5299941⟩,⟨false,5327294⟩⟩, ⟨⟨true,565628⟩,⟨true,561866⟩⟩,
        ⟨⟨false,61367⟩,⟨false,62159⟩⟩, ⟨⟨true,6887⟩,⟨true,6462⟩⟩,
        ⟨⟨false,592⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,190300089423⟩,⟨false,200872316613⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,190300089423⟩,⟨false,200872316613⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z61B0
