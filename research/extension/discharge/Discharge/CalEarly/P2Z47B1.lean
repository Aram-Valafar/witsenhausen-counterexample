import Discharge.CalEarly.P2Z47D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z47B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z47D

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

private def midA : Iv := ⟨⟨false,14734505941532⟩,⟨false,14736584162805⟩⟩
private def halfA : Iv := ⟨⟨false,3797672936370⟩,⟨false,3797720655360⟩⟩
private def midB : Iv := ⟨⟨false,22542870655327⟩,⟨false,22545064541197⟩⟩
private def halfB : Iv := ⟨⟨false,4010691777420⟩,⟨false,4010759723037⟩⟩
private def midDiff : Iv := ⟨⟨true,7808480378395⟩,⟨true,7808364713792⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889022646188⟩,⟨true,3888962856896⟩⟩,
    ⟨⟨false,129413443379⟩,⟨false,129413868151⟩⟩, ⟨⟨false,820724282⟩,⟨false,820822241⟩⟩,
    ⟨⟨true,15695487⟩,⟨true,15694467⟩⟩, ⟨⟨true,774908⟩,⟨true,774840⟩⟩,
    ⟨⟨false,14953⟩,⟨false,14959⟩⟩, ⟨⟨false,816⟩,⟨false,819⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888962537747⟩,⟨false,3889022997812⟩⟩,
    ⟨⟨false,131983726397⟩,⟨false,131984716806⟩⟩, ⟨⟨false,1173418806⟩,⟨false,1173516564⟩⟩,
    ⟨⟨true,13620972⟩,⟨true,13620843⟩⟩, ⟨⟨true,1041784⟩,⟨true,1041686⟩⟩,
    ⟨⟨false,10945⟩,⟨false,10949⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1161818783763⟩,⟨false,1162148337031⟩⟩, [
        ⟨⟨false,1155575402848⟩,⟨false,1155908649747⟩⟩,
        ⟨⟨true,119620646495⟩,⟨true,119514920133⟩⟩,
        ⟨⟨false,12439160936⟩,⟨false,12458136210⟩⟩, ⟨⟨true,1305524781⟩,⟨true,1302644901⟩⟩,
        ⟨⟨false,137224561⟩,⟨false,137628129⟩⟩, ⟨⟨true,14591895⟩,⟨true,14537842⟩⟩,
        ⟨⟨false,1548492⟩,⟨false,1555551⟩⟩, ⟨⟨true,166698⟩,⟨true,165769⟩⟩,
        ⟨⟨false,17817⟩,⟨false,17966⟩⟩, ⟨⟨true,1963⟩,⟨true,1905⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1161818783763⟩,⟨false,1162148337031⟩⟩,
        ⟨⟨true,120274544786⟩,⟨true,120168754295⟩⟩,
        ⟨⟨false,12508039852⟩,⟨false,12527072295⟩⟩, ⟨⟨true,1312833882⟩,⟨true,1309942293⟩⟩,
        ⟨⟨false,138001869⟩,⟨false,138407325⟩⟩, ⟨⟨true,14675391⟩,⟨true,14621070⟩⟩,
        ⟨⟨false,1557448⟩,⟨false,1564541⟩⟩, ⟨⟨true,167669⟩,⟨true,166737⟩⟩,
        ⟨⟨false,17924⟩,⟨false,18071⟩⟩, ⟨⟨true,1974⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1962346110523⟩,⟨false,1962851819149⟩⟩, [
        ⟨⟨false,1953844387108⟩,⟨false,1954355914372⟩⟩,
        ⟨⟨true,179275441318⟩,⟨true,179106774863⟩⟩,
        ⟨⟨false,16942613048⟩,⟨false,16970458298⟩⟩, ⟨⟨true,1650858072⟩,⟨true,1646958254⟩⟩,
        ⟨⟨false,163837508⟩,⟨false,164348451⟩⟩, ⟨⟨true,16680536⟩,⟨true,16615679⟩⟩,
        ⟨⟨false,1712218⟩,⟨false,1720358⟩⟩, ⟨⟨true,179826⟩,⟨true,178766⟩⟩,
        ⟨⟨false,18838⟩,⟨false,19040⟩⟩, ⟨⟨true,2072⟩,⟨true,1965⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1962346110523⟩,⟨false,1962851819149⟩⟩,
        ⟨⟨true,180102017633⟩,⟨true,179933275455⟩⟩,
        ⟨⟨false,17024838166⟩,⟨false,17052755892⟩⟩, ⟨⟨true,1659211629⟩,⟨true,1655297694⟩⟩,
        ⟨⟨false,164696933⟩,⟨false,165210056⟩⟩, ⟨⟨true,16770590⟩,⟨true,16705433⟩⟩,
        ⟨⟨false,1721695⟩,⟨false,1729875⟩⟩, ⟨⟨true,180841⟩,⟨true,179775⟩⟩,
        ⟨⟨false,18947⟩,⟨false,19148⟩⟩, ⟨⟨true,2083⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2497763843398⟩,⟨false,2498353630585⟩⟩, [
        ⟨⟨false,2488683812450⟩,⟨false,2489280331121⟩⟩,
        ⟨⟨true,203744307027⟩,⟨true,203538190290⟩⟩,
        ⟨⟨false,18095835606⟩,⟨false,18127239844⟩⟩, ⟨⟨true,1707158450⟩,⟨true,1702989324⟩⟩,
        ⟨⟨false,166628171⟩,⟨false,167157816⟩⟩, ⟨⟨true,16823714⟩,⟨true,16757588⟩⟩,
        ⟨⟨false,1719543⟩,⟨false,1727800⟩⟩, ⟨⟨true,180240⟩,⟨true,179129⟩⟩,
        ⟨⟨false,18838⟩,⟨false,19088⟩⟩, ⟨⟨true,2104⟩,⟨true,1949⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2497763843398⟩,⟨false,2498353630585⟩⟩,
        ⟨⟨true,204598987062⟩,⟨true,204392788458⟩⟩,
        ⟨⟨false,18179460152⟩,⟨false,18210939866⟩⟩, ⟨⟨true,1715583477⟩,⟨true,1711399936⟩⟩,
        ⟨⟨false,167491279⟩,⟨false,168023132⟩⟩, ⟨⟨true,16913962⟩,⟨true,16847535⟩⟩,
        ⟨⟨false,1729032⟩,⟨false,1737328⟩⟩, ⟨⟨true,181255⟩,⟨true,180138⟩⟩,
        ⟨⟨false,18947⟩,⟨false,19196⟩⟩, ⟨⟨true,2115⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2845370530990⟩,⟨false,2845993203856⟩⟩, [
        ⟨⟨false,2836230549792⟩,⟨false,2836860121406⟩⟩,
        ⟨⟨true,209506437973⟩,⟨true,209277762273⟩⟩,
        ⟨⟨false,18215080912⟩,⟨false,18247427371⟩⟩, ⟨⟨true,1709936335⟩,⟨true,1705733577⟩⟩,
        ⟨⟨false,166694985⟩,⟨false,167225823⟩⟩, ⟨⟨true,16825463⟩,⟨true,16759257⟩⟩,
        ⟨⟨false,1719566⟩,⟨false,1727872⟩⟩, ⟨⟨true,180272⟩,⟨true,179113⟩⟩,
        ⟨⟨false,18822⟩,⟨false,19120⟩⟩, ⟨⟨true,2136⟩,⟨true,1933⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2845370530990⟩,⟨false,2845993203856⟩⟩,
        ⟨⟨true,210362500237⟩,⟨true,210133739692⟩⟩,
        ⟨⟨false,18298739040⟩,⟨false,18331161231⟩⟩, ⟨⟨true,1718362220⟩,⟨true,1714145037⟩⟩,
        ⟨⟨false,167558114⟩,⟨false,168091162⟩⟩, ⟨⟨true,16915711⟩,⟨true,16849204⟩⟩,
        ⟨⟨false,1729055⟩,⟨false,1737400⟩⟩, ⟨⟨true,181287⟩,⟨true,180122⟩⟩,
        ⟨⟨false,18931⟩,⟨false,19228⟩⟩, ⟨⟨true,2147⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3064422916387⟩,⟨false,3065067143553⟩⟩, [
        ⟨⟨false,3055257079843⟩,⟨false,3055908323103⟩⟩,
        ⟨⟨true,206707961143⟩,⟨true,206465351121⟩⟩,
        ⟨⟨false,18266472300⟩,⟨false,18299210483⟩⟩, ⟨⟨true,1708858581⟩,⟨true,1704643253⟩⟩,
        ⟨⟨false,166719257⟩,⟨false,167250539⟩⟩, ⟨⟨true,16824909⟩,⟨true,16758648⟩⟩,
        ⟨⟨false,1719560⟩,⟨false,1727915⟩⟩, ⟨⟨true,180288⟩,⟨true,179081⟩⟩,
        ⟨⟨false,18806⟩,⟨false,19152⟩⟩, ⟨⟨true,2152⟩,⟨true,1901⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3064422916387⟩,⟨false,3065067143553⟩⟩,
        ⟨⟨true,207563479683⟩,⟨true,207320788086⟩⟩,
        ⟨⟨false,18350142646⟩,⟨false,18382956625⟩⟩, ⟨⟨true,1717284179⟩,⟨true,1713054421⟩⟩,
        ⟨⟨false,167582394⟩,⟨false,168115885⟩⟩, ⟨⟨true,16915157⟩,⟨true,16848595⟩⟩,
        ⟨⟨false,1729049⟩,⟨false,1737443⟩⟩, ⟨⟨true,181303⟩,⟨true,180090⟩⟩,
        ⟨⟨false,18915⟩,⟨false,19260⟩⟩, ⟨⟨true,2163⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3198412125240⟩,⟨false,3199080444924⟩⟩, [
        ⟨⟨false,3189121198799⟩,⟨false,3189796840923⟩⟩,
        ⟨⟨true,201043240047⟩,⟨true,200791766822⟩⟩,
        ⟨⟨false,18515874774⟩,⟨false,18549285690⟩⟩, ⟨⟨true,1697472482⟩,⟨true,1693210691⟩⟩,
        ⟨⟨false,167256013⟩,⟨false,167790431⟩⟩, ⟨⟨true,16798911⟩,⟨true,16732417⟩⟩,
        ⟨⟨false,1720828⟩,⟨false,1729240⟩⟩, ⟨⟨true,180246⟩,⟨true,178991⟩⟩,
        ⟨⟨false,18790⟩,⟨false,19184⟩⟩, ⟨⟨true,2168⟩,⟨true,1869⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3198412125240⟩,⟨false,3199080444924⟩⟩,
        ⟨⟨true,201893046617⟩,⟨true,201641499916⟩⟩,
        ⟨⟨false,18599814520⟩,⟨false,18633301081⟩⟩, ⟨⟨true,1705885036⟩,⟨true,1701608775⟩⟩,
        ⟨⟨false,168119795⟩,⟨false,168656428⟩⟩, ⟨⟨true,16889125⟩,⟨true,16822332⟩⟩,
        ⟨⟨false,1730319⟩,⟨false,1738770⟩⟩, ⟨⟨true,181261⟩,⟨true,180000⟩⟩,
        ⟨⟨false,18899⟩,⟨false,19292⟩⟩, ⟨⟨true,2179⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3277967613313⟩,⟨false,3278656822589⟩⟩, [
        ⟨⟨false,3268467303232⟩,⟨false,3269164130722⟩⟩,
        ⟨⟨true,195327486784⟩,⟨true,195070254564⟩⟩,
        ⟨⟨false,18933391412⟩,⟨false,18967549062⟩⟩, ⟨⟨true,1666552425⟩,⟨true,1662214236⟩⟩,
        ⟨⟨false,169576095⟩,⟨false,170118268⟩⟩, ⟨⟨true,16622650⟩,⟨true,16555359⟩⟩,
        ⟨⟨false,1734361⟩,⟨false,1742881⟩⟩, ⟨⟨true,179217⟩,⟨true,177906⟩⟩,
        ⟨⟨false,18849⟩,⟨false,19291⟩⟩, ⟨⟨true,2183⟩,⟨true,1836⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3277967613313⟩,⟨false,3278656822589⟩⟩,
        ⟨⟨true,196161787821⟩,⟨true,195904490748⟩⟩,
        ⟨⟨false,19018494835⟩,⟨false,19052728134⟩⟩, ⟨⟨true,1674876552⟩,⟨true,1670523825⟩⟩,
        ⟨⟨false,170446675⟩,⟨false,170991078⟩⟩, ⟨⟨true,16712336⟩,⟨true,16644745⟩⟩,
        ⟨⟨false,1743893⟩,⟨false,1752453⟩⟩, ⟨⟨true,180229⟩,⟨true,178913⟩⟩,
        ⟨⟨false,18958⟩,⟨false,19400⟩⟩, ⟨⟨true,2194⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3323818622858⟩,⟨false,3324523729082⟩⟩, [
        ⟨⟨false,3314078800941⟩,⟨false,3314791736410⟩⟩,
        ⟨⟨true,190678450058⟩,⟨true,190417434986⟩⟩,
        ⟨⟨false,19410581957⟩,⟨false,19445408769⟩⟩, ⟨⟨true,1617225114⟩,⟨true,1612791494⟩⟩,
        ⟨⟨false,174710685⟩,⟨false,175265358⟩⟩, ⟨⟨true,16084579⟩,⟨true,16015614⟩⟩,
        ⟨⟨false,1791109⟩,⟨false,1799870⟩⟩, ⟨⟨true,173215⟩,⟨true,171831⟩⟩,
        ⟨⟨false,19467⟩,⟨false,19961⟩⟩, ⟨⟨true,2136⟩,⟨true,1741⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3323818622858⟩,⟨false,3324523729082⟩⟩,
        ⟨⟨true,191487993087⟩,⟨true,191226919198⟩⟩,
        ⟨⟨false,19498262599⟩,⟨false,19533165700⟩⟩, ⟨⟨true,1625279120⟩,⟨true,1620830787⟩⟩,
        ⟨⟨false,175609762⟩,⟨false,176166700⟩⟩, ⟨⟨true,16171239⟩,⟨true,16101967⟩⟩,
        ⟨⟨false,1800962⟩,⟨false,1809763⟩⟩, ⟨⟨true,174190⟩,⟨true,172803⟩⟩,
        ⟨⟨false,19581⟩,⟨false,20075⟩⟩, ⟨⟨true,2147⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3118714824949⟩,⟨false,3120040911792⟩⟩, [
        ⟨⟨false,3101151100947⟩,⟨false,3102483495733⟩⟩,
        ⟨⟨true,328756075128⟩,⟨true,328403372314⟩⟩,
        ⟨⟨false,34988914545⟩,⟨false,35050589712⟩⟩, ⟨⟨true,3759074810⟩,⟨true,3749715729⟩⟩,
        ⟨⟨false,404115260⟩,⟨false,405438337⟩⟩, ⟨⟨true,43965436⟩,⟨true,43786009⟩⟩,
        ⟨⟨false,4768316⟩,⟨false,4792030⟩⟩, ⟨⟨true,524847⟩,⟨true,521746⟩⟩,
        ⟨⟨false,57330⟩,⟨false,57757⟩⟩, ⟨⟨true,6400⟩,⟨true,6311⟩⟩,
        ⟨⟨false,677⟩,⟨false,731⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3118714824949⟩,⟨false,3120040911792⟩⟩,
        ⟨⟨true,330639119463⟩,⟨true,330285712371⟩⟩,
        ⟨⟨false,35191784890⟩,⟨false,35253693321⟩⟩, ⟨⟨true,3781099828⟩,⟨true,3771697478⟩⟩,
        ⟨⟨false,406509164⟩,⟨false,407839015⟩⟩, ⟨⟨true,44228372⟩,⟨true,44047961⟩⟩,
        ⟨⟨false,4797110⟩,⟨false,4820959⟩⟩, ⟨⟨true,528044⟩,⟨true,524922⟩⟩,
        ⟨⟨false,57683⟩,⟨false,58116⟩⟩, ⟨⟨true,6437⟩,⟨true,6348⟩⟩,
        ⟨⟨false,681⟩,⟨false,736⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4752842252109⟩,⟨false,4754747248201⟩⟩, [
        ⟨⟨false,4730403056447⟩,⟨false,4732317637821⟩⟩,
        ⟨⟨true,454030870048⟩,⟨true,453521424766⟩⟩,
        ⟨⟨false,44710548235⟩,⟨false,44793882545⟩⟩, ⟨⟨true,4525318561⟩,⟨true,4513452755⟩⟩,
        ⟨⟨false,464732592⟩,⟨false,466323364⟩⟩, ⟨⟨true,48849518⟩,⟨true,48642718⟩⟩,
        ⟨⟨false,5160788⟩,⟨false,5187251⟩⟩, ⟨⟨true,557096⟩,⟨true,553697⟩⟩,
        ⟨⟨false,59932⟩,⟨false,60423⟩⟩, ⟨⟨true,6643⟩,⟨true,6502⟩⟩,
        ⟨⟨false,673⟩,⟨false,776⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4752842252109⟩,⟨false,4754747248201⟩⟩,
        ⟨⟨true,456297093229⟩,⟨true,455786794796⟩⟩,
        ⟨⟨false,44943820285⟩,⟨false,45027434130⟩⟩, ⟨⟨true,4549786111⟩,⟨true,4537870394⟩⟩,
        ⟨⟨false,467323358⟩,⟨false,468921686⟩⟩, ⟨⟨true,49128575⟩,⟨true,48920704⟩⟩,
        ⟨⟨false,5190893⟩,⟨false,5217507⟩⟩, ⟨⟨true,560400⟩,⟨true,556980⟩⟩,
        ⟨⟨false,60292⟩,⟨false,60791⟩⟩, ⟨⟨true,6680⟩,⟨true,6540⟩⟩,
        ⟨⟨false,677⟩,⟨false,781⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5581143338024⟩,⟨false,5583283619763⟩⟩, [
        ⟨⟨false,5557742024968⟩,⟨false,5559893066911⟩⟩,
        ⟨⟨true,493328978954⟩,⟨true,492750918562⟩⟩,
        ⟨⟨false,46629115110⟩,⟨false,46718948361⟩⟩, ⟨⟨true,4622211141⟩,⟨true,4609844817⟩⟩,
        ⟨⟨false,469687699⟩,⟨false,471314011⟩⟩, ⟨⟨true,49111609⟩,⟨true,48902356⟩⟩,
        ⟨⟨false,5174597⟩,⟨false,5201256⟩⟩, ⟨⟨true,557873⟩,⟨true,554421⟩⟩,
        ⟨⟨false,59952⟩,⟨false,60491⟩⟩, ⟨⟨true,6675⟩,⟨true,6486⟩⟩,
        ⟨⟨false,657⟩,⟨false,808⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5581143338024⟩,⟨false,5583283619763⟩⟩,
        ⟨⟨true,495643571183⟩,⟨true,495064626977⟩⟩,
        ⟨⟨false,46864872068⟩,⟨false,46954991377⟩⟩, ⟨⟨true,4646809528⟩,⟨true,4634392669⟩⟩,
        ⟨⟨false,472285395⟩,⟨false,473919315⟩⟩, ⟨⟨true,49391040⟩,⟨true,49180713⟩⟩,
        ⟨⟨false,5204722⟩,⟨false,5231531⟩⟩, ⟨⟨true,561179⟩,⟨true,557706⟩⟩,
        ⟨⟨false,60312⟩,⟨false,60859⟩⟩, ⟨⟨true,6712⟩,⟨true,6524⟩⟩,
        ⟨⟨false,661⟩,⟨false,813⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5987289648107⟩,⟨false,5989517085267⟩⟩, [
        ⟨⟨false,5963809260213⟩,⟨false,5966047632060⟩⟩,
        ⟨⟨true,500572931685⟩,⟨true,499964897705⟩⟩,
        ⟨⟨false,46786417620⟩,⟨false,46877548395⟩⟩, ⟨⟨true,4626025107⟩,⟨true,4613610649⟩⟩,
        ⟨⟨false,469782672⟩,⟨false,471410737⟩⟩, ⟨⟨true,49114168⟩,⟨true,48904816⟩⟩,
        ⟨⟨false,5174644⟩,⟨false,5201351⟩⟩, ⟨⟨true,557905⟩,⟨true,554405⟩⟩,
        ⟨⟨false,59936⟩,⟨false,60523⟩⟩, ⟨⟨true,6707⟩,⟨true,6470⟩⟩,
        ⟨⟨false,641⟩,⟨false,840⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5987289648107⟩,⟨false,5989517085267⟩⟩,
        ⟨⟨true,502889421788⟩,⟨true,502280498747⟩⟩,
        ⟨⟨false,47022222319⟩,⟨false,47113639533⟩⟩, ⟨⟨true,4650624755⟩,⟨true,4638159749⟩⟩,
        ⟨⟨false,472380403⟩,⟨false,474016078⟩⟩, ⟨⟨true,49393599⟩,⟨true,49183173⟩⟩,
        ⟨⟨false,5204769⟩,⟨false,5231626⟩⟩, ⟨⟨true,561211⟩,⟨true,557690⟩⟩,
        ⟨⟨false,60296⟩,⟨false,60891⟩⟩, ⟨⟨true,6744⟩,⟨true,6508⟩⟩,
        ⟨⟨false,645⟩,⟨false,845⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6179932275280⟩,⟨false,6182202255156⟩⟩, [
        ⟨⟨false,6156430634296⟩,⟨false,6158711656579⟩⟩,
        ⟨⟨true,498244946483⟩,⟨true,497623592332⟩⟩,
        ⟨⟨false,46828647323⟩,⟨false,46920105614⟩⟩, ⟨⟨true,4625142310⟩,⟨true,4612717617⟩⟩,
        ⟨⟨false,469802592⟩,⟨false,471431023⟩⟩, ⟨⟨true,49113716⟩,⟨true,48904311⟩⟩,
        ⟨⟨false,5174636⟩,⟨false,5201391⟩⟩, ⟨⟨true,557922⟩,⟨true,554374⟩⟩,
        ⟨⟨false,59920⟩,⟨false,60555⟩⟩, ⟨⟨true,6724⟩,⟨true,6439⟩⟩,
        ⟨⟨false,625⟩,⟨false,872⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6179932275280⟩,⟨false,6182202255156⟩⟩,
        ⟨⟨true,500560991292⟩,⟨true,499938750640⟩⟩,
        ⟨⟨false,47064462074⟩,⟨false,47156206807⟩⟩, ⟨⟨true,4649741720⟩,⟨true,4637266474⟩⟩,
        ⟨⟨false,472400328⟩,⟨false,474036369⟩⟩, ⟨⟨true,49393147⟩,⟨true,49182668⟩⟩,
        ⟨⟨false,5204761⟩,⟨false,5231666⟩⟩, ⟨⟨true,561228⟩,⟨true,557659⟩⟩,
        ⟨⟨false,60280⟩,⟨false,60923⟩⟩, ⟨⟨true,6761⟩,⟨true,6477⟩⟩,
        ⟨⟨false,629⟩,⟨false,877⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6268320220844⟩,⟨false,6270618892968⟩⟩, [
        ⟨⟨false,6244736121711⟩,⟨false,6247046052137⟩⟩,
        ⟨⟨true,494511816563⟩,⟨true,493884355838⟩⟩,
        ⟨⟨false,46993019545⟩,⟨false,47084955728⟩⟩, ⟨⟨true,4617623129⟩,⟨true,4605168033⟩⟩,
        ⟨⟨false,470158453⟩,⟨false,471788924⟩⟩, ⟨⟨true,49096381⟩,⟨true,48886814⟩⟩,
        ⟨⟨false,5175480⟩,⟨false,5202289⟩⟩, ⟨⟨true,557901⟩,⟨true,554304⟩⟩,
        ⟨⟨false,59904⟩,⟨false,60587⟩⟩, ⟨⟨true,6740⟩,⟨true,6407⟩⟩,
        ⟨⟨false,609⟩,⟨false,904⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6268320220844⟩,⟨false,6270618892968⟩⟩,
        ⟨⟨true,496824089718⟩,⟨true,496195747076⟩⟩,
        ⟨⟨false,47229012893⟩,⟨false,47321235423⟩⟩, ⟨⟨true,4642213831⟩,⟨true,4629708172⟩⟩,
        ⟨⟨false,472756626⟩,⟨false,474394707⟩⟩, ⟨⟨true,49375790⟩,⟨true,49165149⟩⟩,
        ⟨⟨false,5205605⟩,⟨false,5232567⟩⟩, ⟨⟨true,561206⟩,⟨true,557589⟩⟩,
        ⟨⟨false,60264⟩,⟨false,60955⟩⟩, ⟨⟨true,6777⟩,⟨true,6445⟩⟩,
        ⟨⟨false,613⟩,⟨false,909⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6307550835999⟩,⟨false,6309866389202⟩⟩, [
        ⟨⟨false,6283861491896⟩,⟨false,6286188453562⟩⟩,
        ⟨⟨true,491666455459⟩,⟨true,491036079775⟩⟩,
        ⟨⟨false,47202863536⟩,⟨false,47295194714⟩⟩, ⟨⟨true,4601927872⟩,⟨true,4589431360⟩⟩,
        ⟨⟨false,471348581⟩,⟨false,472983041⟩⟩, ⟨⟨true,49004968⟩,⟨true,48794980⟩⟩,
        ⟨⟨false,5182571⟩,⟨false,5209460⟩⟩, ⟨⟨true,557364⟩,⟨true,553717⟩⟩,
        ⟨⟨false,59924⟩,⟨false,60655⟩⟩, ⟨⟨true,6756⟩,⟨true,6375⟩⟩,
        ⟨⟨false,593⟩,⟨false,936⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6307550835999⟩,⟨false,6309866389202⟩⟩,
        ⟨⟨true,493970857008⟩,⟨true,493339603739⟩⟩,
        ⟨⟨false,47439453780⟩,⟨false,47532071421⟩⟩, ⟨⟨true,4626472707⟩,⟨true,4613925602⟩⟩,
        ⟨⟨false,473950321⟩,⟨false,475592397⟩⟩, ⟨⟨true,49284096⟩,⟨true,49073032⟩⟩,
        ⟨⟨false,5212717⟩,⟨false,5239759⟩⟩, ⟨⟨true,560667⟩,⟨true,557002⟩⟩,
        ⟨⟨false,60284⟩,⟨false,61023⟩⟩, ⟨⟨true,6793⟩,⟨true,6413⟩⟩,
        ⟨⟨false,597⟩,⟨false,941⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6324394963680⟩,⟨false,6326719577348⟩⟩, [
        ⟨⟨false,6300615034983⟩,⟨false,6302951131255⟩⟩,
        ⟨⟨true,489933775179⟩,⟨true,489301792863⟩⟩,
        ⟨⟨false,47383326193⟩,⟨false,47475919092⟩⟩, ⟨⟨true,4582998307⟩,⟨true,4570463034⟩⟩,
        ⟨⟨false,473348395⟩,⟨false,474988063⟩⟩, ⟨⟨true,48792216⟩,⟨true,48581543⟩⟩,
        ⟨⟨false,5205340⟩,⟨false,5232357⟩⟩, ⟨⟨true,554930⟩,⟨true,551225⟩⟩,
        ⟨⟨false,60170⟩,⟨false,60950⟩⟩, ⟨⟨true,6752⟩,⟨true,6323⟩⟩,
        ⟨⟨false,577⟩,⟨false,968⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6324394963680⟩,⟨false,6326719577348⟩⟩,
        ⟨⟨true,492228674001⟩,⟨true,491595817236⟩⟩,
        ⟨⟨false,47620920310⟩,⟨false,47713800060⟩⟩, ⟨⟨true,4607436333⟩,⟨true,4594850373⟩⟩,
        ⟨⟨false,475961578⟩,⟨false,477608878⟩⟩, ⟨⟨true,49070114⟩,⟨true,48858359⟩⟩,
        ⟨⟨false,5235620⟩,⟨false,5262792⟩⟩, ⟨⟨true,558218⟩,⟨true,554496⟩⟩,
        ⟨⟨false,60531⟩,⟨false,61318⟩⟩, ⟨⟨true,6789⟩,⟨true,6361⟩⟩,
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
        (hz : (⟨⟨true,95150044712⟩,⟨true,84577817521⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,95150044712⟩,⟨true,84577817521⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z47B1
