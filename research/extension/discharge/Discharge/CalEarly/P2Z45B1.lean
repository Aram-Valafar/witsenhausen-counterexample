import Discharge.CalEarly.P2Z45D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z45B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z45D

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

private def midA : Iv := ⟨⟨false,14726194970643⟩,⟨false,14728273295384⟩⟩
private def halfA : Iv := ⟨⟨false,3797482515142⟩,⟨false,3797530258711⟩⟩
private def midB : Iv := ⟨⟨false,22534097837256⟩,⟨false,22536291870444⟩⟩
private def halfB : Iv := ⟨⟨false,4010420351466⟩,⟨false,4010488316354⟩⟩
private def midDiff : Iv := ⟨⟨true,7808018575062⟩,⟨true,7807902866610⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888783461189⟩,⟨true,3888723692578⟩⟩,
    ⟨⟨false,129411754917⟩,⟨false,129412180251⟩⟩, ⟨⟨false,820332460⟩,⟨false,820430429⟩⟩,
    ⟨⟨true,15699543⟩,⟨true,15698521⟩⟩, ⟨⟨true,774655⟩,⟨true,774586⟩⟩,
    ⟨⟨false,14960⟩,⟨false,14966⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888723222848⟩,⟨false,3888783963394⟩⟩,
    ⟨⟨false,131979776202⟩,⟨false,131980767227⟩⟩, ⟨⟨false,1173027980⟩,⟨false,1173125749⟩⟩,
    ⟨⟨true,13621465⟩,⟨true,13621335⟩⟩, ⟨⟨true,1041413⟩,⟨true,1041314⟩⟩,
    ⟨⟨false,10948⟩,⟨false,10952⟩⟩, ⟨⟨false,1348⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1160675418637⟩,⟨false,1161004570186⟩⟩, [
        ⟨⟨false,1154438398889⟩,⟨false,1154771239215⟩⟩,
        ⟨⟨true,119500835276⟩,⟨true,119395248987⟩⟩,
        ⟨⟨false,12426492439⟩,⟨false,12445442144⟩⟩, ⟨⟨true,1304172261⟩,⟨true,1301296293⟩⟩,
        ⟨⟨false,137080226⟩,⟨false,137483244⟩⟩, ⟨⟨true,14576294⟩,⟨true,14522318⟩⟩,
        ⟨⟨false,1546815⟩,⟨false,1553863⟩⟩, ⟨⟨true,166513⟩,⟨true,165589⟩⟩,
        ⟨⟨false,17798⟩,⟨false,17944⟩⟩, ⟨⟨true,1963⟩,⟨true,1903⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1160675418637⟩,⟨false,1161004570186⟩⟩,
        ⟨⟨true,120154056292⟩,⟨true,120048405964⟩⟩,
        ⟨⟨false,12495298876⟩,⟨false,12514305675⟩⟩, ⟨⟨true,1311473549⟩,⟨true,1308585892⟩⟩,
        ⟨⟨false,137856690⟩,⟨false,138261592⟩⟩, ⟨⟨true,14659695⟩,⟨true,14605449⟩⟩,
        ⟨⟨false,1555763⟩,⟨false,1562841⟩⟩, ⟨⟨true,167487⟩,⟨true,166553⟩⟩,
        ⟨⟨false,17903⟩,⟨false,18048⟩⟩, ⟨⟨true,1972⟩,⟨true,1915⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1960634520629⟩,⟨false,1961139644420⟩⟩, [
        ⟨⟨false,1952140863375⟩,⟨false,1952651798760⟩⟩,
        ⟨⟨true,179111920096⟩,⟨true,178943462144⟩⟩,
        ⟨⟨false,16926546935⟩,⟨false,16954356914⟩⟩, ⟨⟨true,1649237271⟩,⟨true,1645342481⟩⟩,
        ⟨⟨false,163671967⟩,⟨false,164182244⟩⟩, ⟨⟨true,16663229⟩,⟨true,16598457⟩⟩,
        ⟨⟨false,1710403⟩,⟨false,1718533⟩⟩, ⟨⟨true,179630⟩,⟨true,178575⟩⟩,
        ⟨⟨false,18818⟩,⟨false,19017⟩⟩, ⟨⟨true,2072⟩,⟨true,1963⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1960634520629⟩,⟨false,1961139644420⟩⟩,
        ⟨⟨true,179937685052⟩,⟨true,179769151484⟩⟩,
        ⟨⟨false,17008688935⟩,⟨false,17036571299⟩⟩, ⟨⟨true,1657582159⟩,⟨true,1653673283⟩⟩,
        ⟨⟨false,164530481⟩,⟨false,165042933⟩⟩, ⟨⟨true,16753179⟩,⟨true,16688111⟩⟩,
        ⟨⟨false,1719873⟩,⟨false,1728035⟩⟩, ⟨⟨true,180647⟩,⟨true,179582⟩⟩,
        ⟨⟨false,18926⟩,⟨false,19124⟩⟩, ⟨⟨true,2081⟩,⟨true,1975⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2495820707398⟩,⟨false,2496409831325⟩⟩, [
        ⟨⟨false,2486749029971⟩,⟨false,2487344877617⟩⟩,
        ⟨⟨true,203569388306⟩,⟨true,203363511245⟩⟩,
        ⟨⟨false,18079197357⟩,⟨false,18110563386⟩⟩, ⟨⟨true,1705508016⟩,⟨true,1701344138⟩⟩,
        ⟨⟨false,166461091⟩,⟨false,166990054⟩⟩, ⟨⟨true,16806326⟩,⟨true,16740282⟩⟩,
        ⟨⟨false,1717725⟩,⟨false,1725972⟩⟩, ⟨⟨true,180044⟩,⟨true,178938⟩⟩,
        ⟨⟨false,18818⟩,⟨false,19065⟩⟩, ⟨⟨true,2104⟩,⟨true,1947⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2495820707398⟩,⟨false,2496409831325⟩⟩,
        ⟨⟨true,204423242211⟩,⟨true,204217283390⟩⟩,
        ⟨⟨false,18162738011⟩,⟨false,18194179425⟩⟩, ⟨⟨true,1713924330⟩,⟨true,1709746071⟩⟩,
        ⟨⟨false,167323285⟩,⟨false,167854452⟩⟩, ⟨⟨true,16896471⟩,⟨true,16830130⟩⟩,
        ⟨⟨false,1727206⟩,⟨false,1735484⟩⟩, ⟨⟨true,181061⟩,⟨true,179945⟩⟩,
        ⟨⟨false,18926⟩,⟨false,19172⟩⟩, ⟨⟨true,2113⟩,⟨true,1959⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2843374541046⟩,⟨false,2843996516182⟩⟩, [
        ⟨⟨false,2834242929756⟩,⟨false,2834871795758⟩⟩,
        ⟨⟨true,209330209273⟩,⟨true,209101785696⟩⟩,
        ⟨⟨false,18198410256⟩,⟨false,18230718010⟩⟩, ⟨⟨true,1708285040⟩,⟨true,1704087546⟩⟩,
        ⟨⟨false,166527881⟩,⟨false,167058039⟩⟩, ⟨⟨true,16808074⟩,⟨true,16741951⟩⟩,
        ⟨⟨false,1717748⟩,⟨false,1726044⟩⟩, ⟨⟨true,180076⟩,⟨true,178922⟩⟩,
        ⟨⟨false,18802⟩,⟨false,19097⟩⟩, ⟨⟨true,2136⟩,⟨true,1931⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2843374541046⟩,⟨false,2843996516182⟩⟩,
        ⟨⟨true,210185444981⟩,⟨true,209956936661⟩⟩,
        ⟨⟨false,18281984484⟩,⟨false,18314367870⟩⟩, ⟨⟨true,1716702211⟩,⟨true,1712490326⟩⟩,
        ⟨⟨false,167390098⟩,⟨false,167922459⟩⟩, ⟨⟨true,16898220⟩,⟨true,16831799⟩⟩,
        ⟨⟨false,1727229⟩,⟨false,1735556⟩⟩, ⟨⟨true,181093⟩,⟨true,179929⟩⟩,
        ⟨⟨false,18910⟩,⟨false,19204⟩⟩, ⟨⟨true,2145⟩,⟨true,1943⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3062455712393⟩,⟨false,3063099225389⟩⟩, [
        ⟨⟨false,3053298240071⟩,⟨false,3053948761236⟩⟩,
        ⟨⟨true,206531171911⟩,⟨true,206288817336⟩⟩,
        ⟨⟨false,18249813074⟩,⟨false,18282512532⟩⟩, ⟨⟨true,1707207031⟩,⟨true,1702996967⟩⟩,
        ⟨⟨false,166552160⟩,⟨false,167082761⟩⟩, ⟨⟨true,16807520⟩,⟨true,16741342⟩⟩,
        ⟨⟨false,1717742⟩,⟨false,1726087⟩⟩, ⟨⟨true,180092⟩,⟨true,178890⟩⟩,
        ⟨⟨false,18786⟩,⟨false,19129⟩⟩, ⟨⟨true,2152⟩,⟨true,1899⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3062455712393⟩,⟨false,3063099225389⟩⟩,
        ⟨⟨true,207385863772⟩,⟨true,207143427720⟩⟩,
        ⟨⟨false,18333399520⟩,⟨false,18366174673⟩⟩, ⟨⟨true,1715623913⟩,⟨true,1711399456⟩⟩,
        ⟨⟨false,167414382⟩,⟨false,167947187⟩⟩, ⟨⟨true,16897666⟩,⟨true,16831190⟩⟩,
        ⟨⟨false,1727223⟩,⟨false,1735599⟩⟩, ⟨⟨true,181109⟩,⟨true,179897⟩⟩,
        ⟨⟨false,18894⟩,⟨false,19236⟩⟩, ⟨⟨true,2161⟩,⟨true,1911⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3196500919891⟩,⟨false,3197168522773⟩⟩, [
        ⟨⟨false,3187218303214⟩,⟨false,3187893220614⟩⟩,
        ⟨⟨true,200864026973⟩,⟨true,200612808263⟩⟩,
        ⟨⟨false,18499324377⟩,⟨false,18532696618⟩⟩, ⟨⟨true,1695815897⟩,⟨true,1691559356⟩⟩,
        ⟨⟨false,167089154⟩,⟨false,167622894⟩⟩, ⟨⟨true,16781508⟩,⟨true,16715099⟩⟩,
        ⟨⟨false,1719012⟩,⟨false,1727412⟩⟩, ⟨⟨true,180050⟩,⟨true,178800⟩⟩,
        ⟨⟨false,18770⟩,⟨false,19161⟩⟩, ⟨⟨true,2168⟩,⟨true,1867⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3196500919891⟩,⟨false,3197168522773⟩⟩,
        ⟨⟨true,201713004343⟩,⟨true,201461712247⟩⟩,
        ⟨⟨false,18583180340⟩,⟨false,18616628128⟩⟩, ⟨⟨true,1704219724⟩,⟨true,1699948755⟩⟩,
        ⟨⟨false,167952026⟩,⟨false,168487969⟩⟩, ⟨⟨true,16871625⟩,⟨true,16804914⟩⟩,
        ⟨⟨false,1728493⟩,⟨false,1736927⟩⟩, ⟨⟨true,181067⟩,⟨true,179807⟩⟩,
        ⟨⟨false,18878⟩,⟨false,19268⟩⟩, ⟨⟨true,2177⟩,⟨true,1879⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3276112694884⟩,⟨false,3276801194091⟩⟩, [
        ⟨⟨false,3266620547337⟩,⟨false,3267316656913⟩⟩,
        ⟨⟨true,195144239839⟩,⟨true,194887259449⟩⟩,
        ⟨⟨false,18917134850⟩,⟨false,18951254114⟩⟩, ⟨⟨true,1664874157⟩,⟨true,1660541188⟩⟩,
        ⟨⟨false,169410858⟩,⟨false,169952355⟩⟩, ⟨⟨true,16605126⟩,⟨true,16537916⟩⟩,
        ⟨⟨false,1732556⟩,⟨false,1741064⟩⟩, ⟨⟨true,179021⟩,⟨true,177715⟩⟩,
        ⟨⟨false,18829⟩,⟨false,19268⟩⟩, ⟨⟨true,2183⟩,⟨true,1834⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3276112694884⟩,⟨false,3276801194091⟩⟩,
        ⟨⟨true,195977700809⟩,⟨true,195720655661⟩⟩,
        ⟨⟨false,19002155302⟩,⟨false,19036350115⟩⟩, ⟨⟨true,1673189494⟩,⟨true,1668842033⟩⟩,
        ⟨⟨false,170280530⟩,⟨false,170824247⟩⟩, ⟨⟨true,16694713⟩,⟨true,16627203⟩⟩,
        ⟨⟨false,1742076⟩,⟨false,1750617⟩⟩, ⟨⟨true,180033⟩,⟨true,178720⟩⟩,
        ⟨⟨false,18937⟩,⟨false,19376⟩⟩, ⟨⟨true,2192⟩,⟨true,1846⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3322009563031⟩,⟨false,3322713970149⟩⟩, [
        ⟨⟨false,3312277667798⟩,⟨false,3312989896434⟩⟩,
        ⟨⟨true,190490588062⟩,⟨true,190229821772⟩⟩,
        ⟨⟨false,19394795484⟩,⟨false,19429584397⟩⟩, ⟨⟨true,1615498632⟩,⟨true,1611070172⟩⟩,
        ⟨⟨false,174550426⟩,⟨false,175104432⟩⟩, ⟨⟨true,16066540⟩,⟨true,15997653⟩⟩,
        ⟨⟨false,1789356⟩,⟨false,1798104⟩⟩, ⟨⟨true,173011⟩,⟨true,171636⟩⟩,
        ⟨⟨false,19447⟩,⟨false,19939⟩⟩, ⟨⟨true,2136⟩,⟨true,1739⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3322009563031⟩,⟨false,3322713970149⟩⟩,
        ⟨⟨true,191299266854⟩,⟨true,191038441807⟩⟩,
        ⟨⟨false,19482395650⟩,⟨false,19517260756⟩⟩, ⟨⟨true,1623543588⟩,⟨true,1619100461⟩⟩,
        ⟨⟨false,175448620⟩,⟨false,176004879⟩⟩, ⟨⟨true,16153098⟩,⟨true,16083906⟩⟩,
        ⟨⟨false,1799202⟩,⟨false,1807983⟩⟩, ⟨⟨true,173990⟩,⟨true,172607⟩⟩,
        ⟨⟨false,19560⟩,⟨false,20052⟩⟩, ⟨⟨true,2145⟩,⟨true,1751⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3115021824999⟩,⟨false,3116345894246⟩⟩, [
        ⟨⟨false,3097480085936⟩,⟨false,3098810543988⟩⟩,
        ⟨⟨true,328355662188⟩,⟨true,328002648932⟩⟩,
        ⟨⟨false,34944956192⟩,⟨false,35006714884⟩⟩, ⟨⟨true,3754243571⟩,⟨true,3744870615⟩⟩,
        ⟨⟨false,403578791⟩,⟨false,404903837⟩⟩, ⟨⟨true,43906035⟩,⟨true,43726348⟩⟩,
        ⟨⟨false,4761653⟩,⟨false,4785405⟩⟩, ⟨⟨true,524103⟩,⟨true,520999⟩⟩,
        ⟨⟨false,57247⟩,⟨false,57678⟩⟩, ⟨⟨true,6389⟩,⟨true,6300⟩⟩,
        ⟨⟨false,676⟩,⟨false,730⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3115021824999⟩,⟨false,3116345894246⟩⟩,
        ⟨⟨true,330236276999⟩,⟨true,329882565414⟩⟩,
        ⟨⟨false,35147558152⟩,⟨false,35209549729⟩⟩, ⟨⟨true,3776238723⟩,⟨true,3766822517⟩⟩,
        ⟨⟨false,405969359⟩,⟨false,407301182⟩⟩, ⟨⟨true,44168598⟩,⟨true,43987932⟩⟩,
        ⟨⟨false,4790404⟩,⟨false,4814290⟩⟩, ⟨⟨true,527297⟩,⟨true,524168⟩⟩,
        ⟨⟨false,57599⟩,⟨false,58028⟩⟩, ⟨⟨true,6429⟩,⟨true,6340⟩⟩,
        ⟨⟨false,681⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4747748043410⟩,⟨false,4749650278014⟩⟩, [
        ⟨⟨false,4725335390014⟩,⟨false,4727247321403⟩⟩,
        ⟨⟨true,453518153366⟩,⟨true,453008145673⟩⟩,
        ⟨⟨false,44657439436⟩,⟨false,44740898543⟩⟩, ⟨⟨true,4519742023⟩,⟨true,4507857564⟩⟩,
        ⟨⟨false,464134163⟩,⟨false,465727390⟩⟩, ⟨⟨true,48785009⟩,⟨true,48577901⟩⟩,
        ⟨⟨false,5153695⟩,⟨false,5180197⟩⟩, ⟨⟨true,556315⟩,⟨true,552914⟩⟩,
        ⟨⟨false,59846⟩,⟨false,60339⟩⟩, ⟨⟨true,6632⟩,⟨true,6491⟩⟩,
        ⟨⟨false,672⟩,⟨false,775⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4747748043410⟩,⟨false,4749650278014⟩⟩,
        ⟨⟨true,455781571763⟩,⟨true,455270718410⟩⟩,
        ⟨⟨false,44890412215⟩,⟨false,44974150424⟩⟩, ⟨⟨true,4544177133⟩,⟨true,4532242784⟩⟩,
        ⟨⟨false,466721373⟩,⟨false,468322167⟩⟩, ⟨⟨true,49063674⟩,⟨true,48855500⟩⟩,
        ⟨⟨false,5183753⟩,⟨false,5210409⟩⟩, ⟨⟨true,559618⟩,⟨true,556191⟩⟩,
        ⟨⟨false,60206⟩,⟨false,60697⟩⟩, ⟨⟨true,6672⟩,⟨true,6531⟩⟩,
        ⟨⟨false,677⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5575613272238⟩,⟨false,5577750536446⟩⟩, [
        ⟨⟨false,5552239099002⟩,⟨false,5554387244646⟩⟩,
        ⟨⟨true,492793670533⟩,⟨true,492214884957⟩⟩,
        ⟨⟨false,46574794665⟩,⟨false,46664768116⟩⟩, ⟨⟨true,4616570103⟩,⟨true,4604184019⟩⟩,
        ⟨⟨false,469085663⟩,⟨false,470714506⟩⟩, ⟨⟨true,49046904⟩,⟨true,48837339⟩⟩,
        ⟨⟨false,5167492⟩,⟨false,5194188⟩⟩, ⟨⟨true,557092⟩,⟨true,553637⟩⟩,
        ⟨⟨false,59866⟩,⟨false,60407⟩⟩, ⟨⟨true,6664⟩,⟨true,6475⟩⟩,
        ⟨⟨false,656⟩,⟨false,807⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5575613272238⟩,⟨false,5577750536446⟩⟩,
        ⟨⟨true,495105425282⟩,⟨true,494525763674⟩⟩,
        ⟨⟨false,46810250574⟩,⟨false,46900509639⟩⟩, ⟨⟨true,4641135944⟩,⟨true,4628699359⟩⟩,
        ⟨⟨false,471679800⟩,⟨false,473316260⟩⟩, ⟨⟨true,49325945⟩,⟨true,49115312⟩⟩,
        ⟨⟨false,5197569⟩,⟨false,5224421⟩⟩, ⟨⟨true,560396⟩,⟨true,556915⟩⟩,
        ⟨⟨false,60226⟩,⟨false,60765⟩⟩, ⟨⟨true,6704⟩,⟨true,6515⟩⟩,
        ⟨⟨false,661⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5981682269458⟩,⟨false,5983906604233⟩⟩, [
        ⟨⟨false,5958229047897⟩,⟨false,5960464440456⟩⟩,
        ⟨⟨true,500035623630⟩,⟨true,499426770886⟩⟩,
        ⟨⟨false,46732040713⟩,⟨false,46823314880⟩⟩, ⟨⟨true,4620382599⟩,⟨true,4607948278⟩⟩,
        ⟨⟨false,469180593⟩,⟨false,470811192⟩⟩, ⟨⟨true,49049461⟩,⟨true,48839797⟩⟩,
        ⟨⟨false,5167539⟩,⟨false,5194283⟩⟩, ⟨⟨true,557124⟩,⟨true,553621⟩⟩,
        ⟨⟨false,59850⟩,⟨false,60439⟩⟩, ⟨⟨true,6696⟩,⟨true,6459⟩⟩,
        ⟨⟨false,640⟩,⟨false,839⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5981682269458⟩,⟨false,5983906604233⟩⟩,
        ⟨⟨true,502349275480⟩,⟨true,501739541480⟩⟩,
        ⟨⟨false,46967544344⟩,⟨false,47059104506⟩⟩, ⟨⟨true,4644949700⟩,⟨true,4632464864⟩⟩,
        ⟨⟨false,471774762⟩,⟨false,473412980⟩⟩, ⟨⟨true,49328504⟩,⟨true,49117772⟩⟩,
        ⟨⟨false,5197616⟩,⟨false,5224516⟩⟩, ⟨⟨true,560428⟩,⟨true,556899⟩⟩,
        ⟨⟨false,60210⟩,⟨false,60797⟩⟩, ⟨⟨true,6736⟩,⟨true,6499⟩⟩,
        ⟨⟨false,645⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6174353809156⟩,⟨false,6176620659667⟩⟩, [
        ⟨⟨false,6150879329462⟩,⟨false,6153157346092⟩⟩,
        ⟨⟨true,497707163690⟩,⟨true,497084940706⟩⟩,
        ⟨⟨false,46774279266⟩,⟨false,46865882201⟩⟩, ⟨⟨true,4619499621⟩,⟨true,4607055030⟩⟩,
        ⟨⟨false,469200516⟩,⟨false,470831480⟩⟩, ⟨⟨true,49049009⟩,⟨true,48839292⟩⟩,
        ⟨⟨false,5167531⟩,⟨false,5194323⟩⟩, ⟨⟨true,557141⟩,⟨true,553590⟩⟩,
        ⟨⟨false,59834⟩,⟨false,60471⟩⟩, ⟨⟨true,6713⟩,⟨true,6428⟩⟩,
        ⟨⟨false,624⟩,⟨false,871⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6174353809156⟩,⟨false,6176620659667⟩⟩,
        ⟨⟨true,500020370145⟩,⟨true,499397268469⟩⟩,
        ⟨⟨false,47009792949⟩,⟨false,47101681883⟩⟩, ⟨⟨true,4644066487⟩,⟨true,4631571376⟩⟩,
        ⟨⟨false,471794692⟩,⟨false,473433276⟩⟩, ⟨⟨true,49328052⟩,⟨true,49117266⟩⟩,
        ⟨⟨false,5197608⟩,⟨false,5224556⟩⟩, ⟨⟨true,560445⟩,⟨true,556868⟩⟩,
        ⟨⟨false,60194⟩,⟨false,60829⟩⟩, ⟨⟨true,6753⟩,⟨true,6468⟩⟩,
        ⟨⟨false,629⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6262785517917⟩,⟨false,6265081058550⟩⟩, [
        ⟨⟨false,6239228539614⟩,⟨false,6241535463306⟩⟩,
        ⟨⟨true,493972213411⟩,⟨true,493343858281⟩⟩,
        ⟨⟨false,46938730271⟩,⟨false,47030813209⟩⟩, ⟨⟨true,4611976917⟩,⟨true,4599501778⟩⟩,
        ⟨⟨false,469556540⟩,⟨false,471189552⟩⟩, ⟨⟨true,49031665⟩,⟨true,48821787⟩⟩,
        ⟨⟨false,5168375⟩,⟨false,5195222⟩⟩, ⟨⟨true,557119⟩,⟨true,553520⟩⟩,
        ⟨⟨false,59818⟩,⟨false,60503⟩⟩, ⟨⟨true,6729⟩,⟨true,6396⟩⟩,
        ⟨⟨false,608⟩,⟨false,903⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6262785517917⟩,⟨false,6265081058550⟩⟩,
        ⟨⟨true,496281646403⟩,⟨true,495652417187⟩⟩,
        ⟨⟨false,47174422631⟩,⟨false,47266791479⟩⟩, ⟨⟨true,4636535068⟩,⟨true,4624009403⟩⟩,
        ⟨⟨false,472151150⟩,⟨false,473791787⟩⟩, ⟨⟨true,49310687⟩,⟨true,49099741⟩⟩,
        ⟨⟨false,5198452⟩,⟨false,5225457⟩⟩, ⟨⟨true,560423⟩,⟨true,556798⟩⟩,
        ⟨⟨false,60178⟩,⟨false,60861⟩⟩, ⟨⟨true,6769⟩,⟨true,6436⟩⟩,
        ⟨⟨false,613⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6302049274003⟩,⟨false,6304361702271⟩⟩, [
        ⟨⟨false,6278386965056⟩,⟨false,6280710927400⟩⟩,
        ⟨⟨true,491124502115⟩,⟨true,490493219531⟩⟩,
        ⟨⟨false,47148743631⟩,⟨false,47241223345⟩⟩, ⟨⟨true,4596269291⟩,⟨true,4583752543⟩⟩,
        ⟨⟨false,470747581⟩,⟨false,472384602⟩⟩, ⟨⟨true,48940184⟩,⟨true,48729881⟩⟩,
        ⟨⟨false,5175469⟩,⟨false,5202399⟩⟩, ⟨⟨true,556582⟩,⟨true,552933⟩⟩,
        ⟨⟨false,59838⟩,⟨false,60571⟩⟩, ⟨⟨true,6745⟩,⟨true,6364⟩⟩,
        ⟨⟨false,592⟩,⟨false,935⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6302049274003⟩,⟨false,6304361702271⟩⟩,
        ⟨⟨true,493426057241⟩,⟨true,492793904934⟩⟩,
        ⟨⟨false,47385033346⟩,⟨false,47477799090⟩⟩, ⟨⟨true,4620781543⟩,⟨true,4608214238⟩⟩,
        ⟨⟨false,473345763⟩,⟨false,474990411⟩⟩, ⟨⟨true,49218926⟩,⟨true,49007554⟩⟩,
        ⟨⟨false,5205572⟩,⟨false,5232654⟩⟩, ⟨⟨true,559884⟩,⟨true,556211⟩⟩,
        ⟨⟨false,60198⟩,⟨false,60929⟩⟩, ⟨⟨true,6785⟩,⟨true,6404⟩⟩,
        ⟨⟨false,597⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6318913598234⟩,⟨false,6321235094326⟩⟩, [
        ⟨⟨false,6295160600022⟩,⟨false,6297493704868⟩⟩,
        ⟨⟨true,489389785964⟩,⟨true,488756890757⟩⟩,
        ⟨⟨false,47329413935⟩,⟨false,47422156578⟩⟩, ⟨⟨true,4577318405⟩,⟨true,4564762711⟩⟩,
        ⟨⟨false,472749597⟩,⟨false,474391851⟩⟩, ⟨⟨true,48727202⟩,⟨true,48516211⟩⟩,
        ⟨⟨false,5198263⟩,⟨false,5225319⟩⟩, ⟨⟨true,554144⟩,⟨true,550439⟩⟩,
        ⟨⟨false,60085⟩,⟨false,60866⟩⟩, ⟨⟨true,6741⟩,⟨true,6312⟩⟩,
        ⟨⟨false,576⟩,⟨false,967⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6318913598234⟩,⟨false,6321235094326⟩⟩,
        ⟨⟨true,491681827618⟩,⟨true,491048065848⟩⟩,
        ⟨⟨false,47566708641⟩,⟨false,47659737691⟩⟩, ⟨⟨true,4601723734⟩,⟨true,4589117390⟩⟩,
        ⟨⟨false,475359235⟩,⟨false,477009131⟩⟩, ⟨⟨true,49004712⟩,⟨true,48792646⟩⟩,
        ⟨⟨false,5228500⟩,⟨false,5255708⟩⟩, ⟨⟨true,557433⟩,⟨true,553699⟩⟩,
        ⟨⟨false,60445⟩,⟨false,61224⟩⟩, ⟨⟨true,6781⟩,⟨true,6352⟩⟩,
        ⟨⟨false,581⟩,⟨false,973⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,137438953472⟩,⟨true,126866726282⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,137438953472⟩,⟨true,126866726282⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z45B1
