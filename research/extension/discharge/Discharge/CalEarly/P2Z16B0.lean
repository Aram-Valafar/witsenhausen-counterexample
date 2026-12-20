import Discharge.CalEarly.P2Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z16B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z16D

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

private def midA : Iv := ⟨⟨false,14603656245978⟩,⟨false,14605736097159⟩⟩
private def halfA : Iv := ⟨⟨false,3794685239375⟩,⟨false,3794733345698⟩⟩
private def midB : Iv := ⟨⟨false,22404767289795⟩,⟨false,22406963496809⟩⟩
private def halfB : Iv := ⟨⟨false,4006425804439⟩,⟨false,4006494053959⟩⟩
private def midDiff : Iv := ⟨⟨true,7801227399654⟩,⟨true,7801111043816⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885265115213⟩,⟨true,3885205620612⟩⟩,
    ⟨⟨false,129387111162⟩,⟨false,129387544825⟩⟩, ⟨⟨false,814548266⟩,⟨false,814646387⟩⟩,
    ⟨⟨true,15759760⟩,⟨true,15758726⟩⟩, ⟨⟨true,770910⟩,⟨true,770842⟩⟩,
    ⟨⟨false,15061⟩,⟨false,15066⟩⟩, ⟨⟨false,810⟩,⟨false,813⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885202960229⟩,⟨false,3885267808093⟩⟩,
    ⟨⟨false,131921797907⟩,⟨false,131922798033⟩⟩, ⟨⟨false,1167267698⟩,⟨false,1167365611⟩⟩,
    ⟨⟨true,13629127⟩,⟨true,13628984⟩⟩, ⟨⟨true,1035960⟩,⟨true,1035861⟩⟩,
    ⟨⟨false,10994⟩,⟨false,10998⟩⟩, ⟨⟨false,1335⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1143964251175⟩,⟨false,1144287545519⟩⟩, [
        ⟨⟨false,1137826522315⟩,⟨false,1138153436409⟩⟩,
        ⟨⟨true,117689258255⟩,⟨true,117585699830⟩⟩,
        ⟨⟨false,12228766606⟩,⟨false,12247338988⟩⟩, ⟨⟨true,1282438233⟩,⟨true,1279621291⟩⟩,
        ⟨⟨false,134696333⟩,⟨false,135090847⟩⟩, ⟨⟨true,14312068⟩,⟨true,14259265⟩⟩,
        ⟨⟨false,1517694⟩,⟨false,1524583⟩⟩, ⟨⟨true,163261⟩,⟨true,162355⟩⟩,
        ⟨⟨false,17440⟩,⟨false,17582⟩⟩, ⟨⟨true,1922⟩,⟨true,1861⟩⟩,
        ⟨⟨false,179⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1143964251175⟩,⟨false,1144287545519⟩⟩,
        ⟨⟨true,118331593209⟩,⟨true,118227972320⟩⟩,
        ⟨⟨false,12296375920⟩,⟨false,12315004188⟩⟩, ⟨⟨true,1289607169⟩,⟨true,1286778790⟩⟩,
        ⟨⟨false,135458177⟩,⟨false,135854527⟩⟩, ⟨⟨true,14393843⟩,⟨true,14340771⟩⟩,
        ⟨⟨false,1526457⟩,⟨false,1533383⟩⟩, ⟨⟨true,164209⟩,⟨true,163299⟩⟩,
        ⟨⟨false,17542⟩,⟨false,17684⟩⟩, ⟨⟨true,1931⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1935600696067⟩,⟨false,1936097289606⟩⟩, [
        ⟨⟨false,1927234473197⟩,⟨false,1927736777576⟩⟩,
        ⟨⟨true,176617883368⟩,⟨true,176452440466⟩⟩,
        ⟨⟨false,16672734650⟩,⟨false,16700022124⟩⟩, ⟨⟨true,1622856011⟩,⟨true,1619037667⟩⟩,
        ⟨⟨false,160904473⟩,⟨false,161404331⟩⟩, ⟨⟨true,16366891⟩,⟨true,16303491⟩⟩,
        ⟨⟨false,1678616⟩,⟨false,1686567⟩⟩, ⟨⟨true,176151⟩,⟨true,175116⟩⟩,
        ⟨⟨false,18439⟩,⟨false,18638⟩⟩, ⟨⟨true,2030⟩,⟨true,1919⟩⟩,
        ⟨⟨false,165⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1935600696067⟩,⟨false,1936097289606⟩⟩,
        ⟨⟨true,177430438856⟩,⟨true,177264922197⟩⟩,
        ⟨⟨false,16753487048⟩,⟨false,16780845426⟩⟩, ⟨⟨true,1631052488⟩,⟨true,1627220351⟩⟩,
        ⟨⟨false,161747030⟩,⟨false,162249008⟩⟩, ⟨⟨true,16455102⟩,⟨true,16391408⟩⟩,
        ⟨⟨false,1687891⟩,⟨false,1695881⟩⟩, ⟨⟨true,177144⟩,⟨true,176101⟩⟩,
        ⟨⟨false,18544⟩,⟨false,18742⟩⟩, ⟨⟨true,2039⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2467388294033⟩,⟨false,2467967741522⟩⟩, [
        ⟨⟨false,2458449577427⟩,⟨false,2459035636955⟩⟩,
        ⟨⟨true,200879467270⟩,⟨true,200677051575⟩⟩,
        ⟨⟨false,17814374646⟩,⟨false,17845172512⟩⟩, ⟨⟨true,1678506479⟩,⟨true,1674422787⟩⟩,
        ⟨⟨false,163659032⟩,⟨false,164177304⟩⟩, ⟨⟨true,16508024⟩,⟨true,16443371⟩⟩,
        ⟨⟨false,1685828⟩,⟨false,1693895⟩⟩, ⟨⟨true,176558⟩,⟨true,175473⟩⟩,
        ⟨⟨false,18439⟩,⟨false,18686⟩⟩, ⟨⟨true,2062⟩,⟨true,1903⟩⟩,
        ⟨⟨false,149⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2467388294033⟩,⟨false,2467967741522⟩⟩,
        ⟨⟨true,201719802230⟩,⟨true,201517306690⟩⟩,
        ⟨⟨false,17896508351⟩,⟨false,17927380086⟩⟩, ⟨⟨true,1686773405⟩,⟨true,1682675621⟩⟩,
        ⟨⟨false,164505214⟩,⟨false,165025631⟩⟩, ⟨⟨true,16596425⟩,⟨true,16531477⟩⟩,
        ⟨⟨false,1695115⟩,⟨false,1703219⟩⟩, ⟨⟨true,177551⟩,⟨true,176459⟩⟩,
        ⟨⟨false,18544⟩,⟨false,18790⟩⟩, ⟨⟨true,2071⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2814164819129⟩,⟨false,2814776613543⟩⟩, [
        ⟨⟨false,2805166719226⟩,⟨false,2805785290424⟩⟩,
        ⟨⟨true,206602288013⟩,⟨true,206377500720⟩⟩,
        ⟨⟨false,17932493768⟩,⟨false,17964223921⟩⟩, ⟨⟨true,1681251457⟩,⟨true,1677134561⟩⟩,
        ⟨⟨false,163724900⟩,⟨false,164244349⟩⟩, ⟨⟨true,16509744⟩,⟨true,16445014⟩⟩,
        ⟨⟨false,1685851⟩,⟨false,1693966⟩⟩, ⟨⟨true,176590⟩,⟨true,175457⟩⟩,
        ⟨⟨false,18423⟩,⟨false,18718⟩⟩, ⟨⟨true,2094⟩,⟨true,1887⟩⟩,
        ⟨⟨false,133⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2814164819129⟩,⟨false,2814776613543⟩⟩,
        ⟨⟨true,207443988847⟩,⟨true,207219118743⟩⟩,
        ⟨⟨false,18014660583⟩,⟨false,18046464855⟩⟩, ⟨⟨true,1689519228⟩,⟨true,1685388228⟩⟩,
        ⟨⟨false,164571104⟩,⟨false,165092697⟩⟩, ⟨⟨true,16598145⟩,⟨true,16533121⟩⟩,
        ⟨⟨false,1695138⟩,⟨false,1703290⟩⟩, ⟨⟨true,177583⟩,⟨true,176443⟩⟩,
        ⟨⟨false,18528⟩,⟨false,18822⟩⟩, ⟨⟨true,2103⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3033670586140⟩,⟨false,3034303677149⟩⟩, [
        ⟨⟨false,3024646388145⟩,⟨false,3025286373483⟩⟩,
        ⟨⟨true,203783105897⟩,⟨true,203544430714⟩⟩,
        ⟨⟨false,17984369877⟩,⟨false,18016492744⟩⟩, ⟨⟨true,1680161299⟩,⟨true,1676031764⟩⟩,
        ⟨⟨false,163749501⟩,⟨false,164269397⟩⟩, ⟨⟨true,16509181⟩,⟨true,16444396⟩⟩,
        ⟨⟨false,1685846⟩,⟨false,1694009⟩⟩, ⟨⟨true,176606⟩,⟨true,175425⟩⟩,
        ⟨⟨false,18407⟩,⟨false,18750⟩⟩, ⟨⟨true,2110⟩,⟨true,1855⟩⟩,
        ⟨⟨false,117⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3033670586140⟩,⟨false,3034303677149⟩⟩,
        ⟨⟨true,204624256779⟩,⟨true,204385502073⟩⟩,
        ⟨⟨false,18066549076⟩,⟨false,18098746120⟩⟩, ⟨⟨true,1688428779⟩,⟨true,1684285135⟩⟩,
        ⟨⟨false,164595713⟩,⟨false,165117752⟩⟩, ⟨⟨true,16597582⟩,⟨true,16532502⟩⟩,
        ⟨⟨false,1695133⟩,⟨false,1703333⟩⟩, ⟨⟨true,177599⟩,⟨true,176411⟩⟩,
        ⟨⟨false,18512⟩,⟨false,18854⟩⟩, ⟨⟨true,2119⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3168543407330⟩,⟨false,3169200549692⟩⟩, [
        ⟨⟨false,3159392950327⟩,⟨false,3160057293979⟩⟩,
        ⟨⟨true,198072850766⟩,⟨true,197825293713⟩⟩,
        ⟨⟨false,18236107406⟩,⟨false,18268904981⟩⟩, ⟨⟨true,1668654832⟩,⟨true,1664478573⟩⟩,
        ⟨⟨false,164292530⟩,⟨false,164815582⟩⟩, ⟨⟨true,16482852⟩,⟨true,16417836⟩⟩,
        ⟨⟨false,1687134⟩,⟨false,1695350⟩⟩, ⟨⟨true,176564⟩,⟨true,175335⟩⟩,
        ⟨⟨false,18391⟩,⟨false,18782⟩⟩, ⟨⟨true,2126⟩,⟨true,1823⟩⟩,
        ⟨⟨false,101⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3168543407330⟩,⟨false,3169200549692⟩⟩,
        ⟨⟨true,198908229365⟩,⟨true,198660600932⟩⟩,
        ⟨⟨false,18318559148⟩,⟨false,18351430748⟩⟩, ⟨⟨true,1676909098⟩,⟨true,1672718694⟩⟩,
        ⟨⟨false,165139397⟩,⟨false,165664596⟩⟩, ⟨⟨true,16571223⟩,⟨true,16505906⟩⟩,
        ⟨⟨false,1696421⟩,⟨false,1704677⟩⟩, ⟨⟨true,177557⟩,⟨true,176321⟩⟩,
        ⟨⟨false,18496⟩,⟨false,18886⟩⟩, ⟨⟨true,2135⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3248988899458⟩,⟨false,3249667037533⟩⟩, [
        ⟨⟨false,3239626416961⟩,⟨false,3240312053863⟩⟩,
        ⟨⟨true,192288988358⟩,⟨true,192035627326⟩⟩,
        ⟨⟨false,18658895143⟩,⟨false,18692444916⟩⟩, ⟨⟨true,1637323343⟩,⟨true,1633070078⟩⟩,
        ⟨⟨false,166644996⟩,⟨false,167175882⟩⟩, ⟨⟨true,16304018⟩,⟨true,16238200⟩⟩,
        ⟨⟨false,1700872⟩,⟨false,1709198⟩⟩, ⟨⟨true,175517⟩,⟨true,174235⟩⟩,
        ⟨⟨false,18451⟩,⟨false,18890⟩⟩, ⟨⟨true,2141⟩,⟨true,1790⟩⟩, ⟨⟨false,85⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3248988899458⟩,⟨false,3249667037533⟩⟩,
        ⟨⟨true,193108655195⟩,⟨true,192855231483⟩⟩,
        ⟨⟨false,18742526802⟩,⟨false,18776150599⟩⟩, ⟨⟨true,1645487892⟩,⟨true,1641220412⟩⟩,
        ⟨⟨false,167498766⟩,⟨false,168031812⟩⟩, ⟨⟨true,16391854⟩,⟨true,16325731⟩⟩,
        ⟨⟨false,1710203⟩,⟨false,1718567⟩⟩, ⟨⟨true,176508⟩,⟨true,175218⟩⟩,
        ⟨⟨false,18556⟩,⟨false,18994⟩⟩, ⟨⟨true,2150⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3295566562938⟩,⟨false,3296260771396⟩⟩, [
        ⟨⟨false,3285960575355⟩,⟨false,3286662495784⟩⟩,
        ⟨⟨true,187564340489⟩,⟨true,187307146200⟩⟩,
        ⟨⟨false,19144043414⟩,⟨false,19178270693⟩⟩, ⟨⟨true,1587153581⟩,⟨true,1582803731⟩⟩,
        ⟨⟨false,171869287⟩,⟨false,172412831⟩⟩, ⟨⟨true,15756341⟩,⟨true,15688827⟩⟩,
        ⟨⟨false,1758653⟩,⟨false,1767222⟩⟩, ⟨⟨true,169402⟩,⟨true,168048⟩⟩,
        ⟨⟨false,19084⟩,⟨false,19574⟩⟩, ⟨⟨true,2094⟩,⟨true,1695⟩⟩, ⟨⟨false,70⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3295566562938⟩,⟨false,3296260771396⟩⟩,
        ⟨⟨true,188358826620⟩,⟨true,188101575642⟩⟩,
        ⟨⟨false,19230297312⟩,⟨false,19264599259⟩⟩, ⟨⟨true,1595043190⟩,⟨true,1590678940⟩⟩,
        ⟨⟨false,172752074⟩,⟨false,173297814⟩⟩, ⟨⟨true,15841098⟩,⟨true,15773271⟩⟩,
        ⟨⟨false,1768312⟩,⟨false,1776922⟩⟩, ⟨⟨true,170357⟩,⟨true,168995⟩⟩,
        ⟨⟨false,19193⟩,⟨false,19683⟩⟩, ⟨⟨true,2103⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3061147290964⟩,⟨false,3062442011465⟩⟩, [
        ⟨⟨false,3043908620597⟩,⟨false,3045210890980⟩⟩,
        ⟨⟨true,322679140328⟩,⟨true,322321688060⟩⟩,
        ⟨⟨false,34338802571⟩,⟨false,34401782710⟩⟩, ⟨⟨true,3689392109⟩,⟨true,3679812506⟩⟩,
        ⟨⟨false,396556923⟩,⟨false,397911932⟩⟩, ⟨⟨true,43148160⟩,⟨true,42964441⟩⟩,
        ⟨⟨false,4678569⟩,⟨false,4702839⟩⟩, ⟨⟨true,515068⟩,⟨true,511895⟩⟩,
        ⟨⟨false,56245⟩,⟨false,56684⟩⟩, ⟨⟨true,6279⟩,⟨true,6188⟩⟩,
        ⟨⟨false,661⟩,⟨false,719⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3061147290964⟩,⟨false,3062442011465⟩⟩,
        ⟨⟨true,324527140034⟩,⟨true,324169074344⟩⟩,
        ⟨⟨false,34537893267⟩,⟨false,34601101158⟩⟩, ⟨⟨true,3711006101⟩,⟨true,3701383392⟩⟩,
        ⟨⟨false,398905944⟩,⟨false,400267757⟩⟩, ⟨⟨true,43406174⟩,⟨true,43221469⟩⟩,
        ⟨⟨false,4706822⟩,⟨false,4731224⟩⟩, ⟨⟨true,518203⟩,⟨true,515014⟩⟩,
        ⟨⟨false,56592⟩,⟨false,57030⟩⟩, ⟨⟨true,6318⟩,⟨true,6229⟩⟩,
        ⟨⟨false,667⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4673380411846⟩,⟨false,4675242456118⟩⟩, [
        ⟨⟨false,4651330748102⟩,⟨false,4653204092864⟩⟩,
        ⟨⟨true,446286259147⟩,⟨true,445768166723⟩⟩,
        ⟨⟨false,43930881465⟩,⟨false,44016171579⟩⟩, ⟨⟨true,4445558634⟩,⟨true,4433395402⟩⟩,
        ⟨⟨false,456370213⟩,⟨false,458000950⟩⟩, ⟨⟨true,47968769⟩,⟨true,47756889⟩⟩,
        ⟨⟨false,5065862⟩,⟨false,5092956⟩⟩, ⟨⟨true,546903⟩,⟨true,543424⟩⟩,
        ⟨⟨false,58812⟩,⟨false,59316⟩⟩, ⟨⟨true,6519⟩,⟨true,6378⟩⟩,
        ⟨⟨false,657⟩,⟨false,764⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4673380411846⟩,⟨false,4675242456118⟩⟩,
        ⟨⟨true,448512360073⟩,⟨true,447993528874⟩⟩,
        ⟨⟨false,44159973628⟩,⟨false,44245536919⟩⟩, ⟨⟨true,4469583180⟩,⟨true,4457370187⟩⟩,
        ⟨⟨false,458913514⟩,⟨false,460551850⟩⟩, ⟨⟨true,48242701⟩,⟨true,48029742⟩⟩,
        ⟨⟨false,5095410⟩,⟨false,5122648⟩⟩, ⟨⟨true,550147⟩,⟨true,546648⟩⟩,
        ⟨⟨false,59169⟩,⟨false,59672⟩⟩, ⟨⟨true,6558⟩,⟨true,6419⟩⟩,
        ⟨⟨false,663⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5494854882525⟩,⟨false,5496948217140⟩⟩, [
        ⟨⟨false,5471850345655⟩,⟨false,5473956308278⟩⟩,
        ⟨⟨true,485274979029⟩,⟨true,484685737850⟩⟩,
        ⟨⟨false,45834693024⟩,⟨false,45926728080⟩⟩, ⟨⟨true,4541751675⟩,⟨true,4529069838⟩⟩,
        ⟨⟨false,461289635⟩,⟨false,462957123⟩⟩, ⟨⟨true,48229131⟩,⟨true,48014719⟩⟩,
        ⟨⟨false,5079575⟩,⟨false,5106871⟩⟩, ⟨⟨true,547676⟩,⟨true,544143⟩⟩,
        ⟨⟨false,58832⟩,⟨false,59384⟩⟩, ⟨⟨true,6551⟩,⟨true,6362⟩⟩,
        ⟨⟨false,641⟩,⟨false,796⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5494854882525⟩,⟨false,5496948217140⟩⟩,
        ⟨⟨true,487549092243⟩,⟨true,486959086102⟩⟩,
        ⟨⟨false,46066252585⟩,⟨false,46158567259⟩⟩, ⟨⟨true,4565906171⟩,⟨true,4553173953⟩⟩,
        ⟨⟨false,463839825⟩,⟨false,465514957⟩⟩, ⟨⟨true,48503439⟩,⟨true,48287943⟩⟩,
        ⟨⟨false,5109145⟩,⟨false,5136584⟩⟩, ⟨⟨true,550923⟩,⟨true,547368⟩⟩,
        ⟨⟨false,59189⟩,⟨false,59740⟩⟩, ⟨⟨true,6590⟩,⟨true,6403⟩⟩,
        ⟨⟨false,647⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5899787571893⟩,⟨false,5901966734846⟩⟩, [
        ⟨⟨false,5876703985600⟩,⟨false,5878895980774⟩⟩,
        ⟨⟨true,492509454480⟩,⟨true,491888775985⟩⟩,
        ⟨⟨false,45991888430⟩,⟨false,46085274050⟩⟩, ⟨⟨true,4545568242⟩,⟨true,4532836500⟩⟩,
        ⟨⟨false,461384722⟩,⟨false,463054020⟩⟩, ⟨⟨true,48231696⟩,⟨true,48017184⟩⟩,
        ⟨⟨false,5079622⟩,⟨false,5106966⟩⟩, ⟨⟨true,547708⟩,⟨true,544127⟩⟩,
        ⟨⟨false,58816⟩,⟨false,59416⟩⟩, ⟨⟨true,6583⟩,⟨true,6346⟩⟩,
        ⟨⟨false,625⟩,⟨false,828⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5899787571893⟩,⟨false,5901966734846⟩⟩,
        ⟨⟨true,494785466251⟩,⟨true,494164017898⟩⟩,
        ⟨⟨false,46223495800⟩,⟨false,46317161427⟩⟩, ⟨⟨true,4569724005⟩,⟨true,4556941864⟩⟩,
        ⟨⟨false,463934945⟩,⟨false,465611889⟩⟩, ⟨⟨true,48506005⟩,⟨true,48290409⟩⟩,
        ⟨⟨false,5109192⟩,⟨false,5136679⟩⟩, ⟨⟨true,550955⟩,⟨true,547352⟩⟩,
        ⟨⟨false,59173⟩,⟨false,59772⟩⟩, ⟨⟨true,6622⟩,⟨true,6387⟩⟩,
        ⟨⟨false,631⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6092885563814⟩,⟨false,6095106846015⟩⟩, [
        ⟨⟨false,6069780771680⟩,⟨false,6072015002757⟩⟩,
        ⟨⟨true,490184429184⟩,⟨true,489549644087⟩⟩,
        ⟨⟨false,46034005297⟩,⟨false,46127737312⟩⟩, ⟨⟨true,4544689464⟩,⟨true,4531946989⟩⟩,
        ⟨⟨false,461404511⟩,⟨false,463074187⟩⟩, ⟨⟨true,48231248⟩,⟨true,48016683⟩⟩,
        ⟨⟨false,5079614⟩,⟨false,5107006⟩⟩, ⟨⟨true,547725⟩,⟨true,544096⟩⟩,
        ⟨⟨false,58800⟩,⟨false,59448⟩⟩, ⟨⟨true,6600⟩,⟨true,6315⟩⟩,
        ⟨⟨false,609⟩,⟨false,860⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6092885563814⟩,⟨false,6095106846015⟩⟩,
        ⟨⟨true,492459997507⟩,⟨true,491824445192⟩⟩,
        ⟨⟨false,46265622656⟩,⟨false,46359634679⟩⟩, ⟨⟨true,4568844993⟩,⟨true,4556052113⟩⟩,
        ⟨⟨false,463954740⟩,⟨false,465632061⟩⟩, ⟨⟨true,48505557⟩,⟨true,48289908⟩⟩,
        ⟨⟨false,5109184⟩,⟨false,5136719⟩⟩, ⟨⟨true,550972⟩,⟨true,547321⟩⟩,
        ⟨⟨false,59157⟩,⟨false,59804⟩⟩, ⟨⟨true,6639⟩,⟨true,6356⟩⟩,
        ⟨⟨false,615⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6181964296965⟩,⟨false,6184214237831⟩⟩, [
        ⟨⟨false,6158776611503⟩,⟨false,6161039733340⟩⟩,
        ⟨⟨true,486427366895⟩,⟨true,485786071851⟩⟩,
        ⟨⟨false,46199215110⟩,⟨false,46293457666⟩⟩, ⟨⟨true,4537141420⟩,⟨true,4524366401⟩⟩,
        ⟨⟨false,461761302⟩,⟨false,463433149⟩⟩, ⟨⟨true,48213890⟩,⟨true,47999155⟩⟩,
        ⟨⟨false,5080458⟩,⟨false,5107906⟩⟩, ⟨⟨true,547703⟩,⟨true,544026⟩⟩,
        ⟨⟨false,58784⟩,⟨false,59480⟩⟩, ⟨⟨true,6616⟩,⟨true,6283⟩⟩,
        ⟨⟨false,593⟩,⟨false,892⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6181964296965⟩,⟨false,6184214237831⟩⟩,
        ⟨⟨true,488699148410⟩,⟨true,488057091100⟩⟩,
        ⟨⟨false,46431011566⟩,⟨false,46525534029⟩⟩, ⟨⟨true,4561288225⟩,⟨true,4548462791⟩⟩,
        ⟨⟨false,464311967⟩,⟨false,465991458⟩⟩, ⟨⟨true,48488174⟩,⟨true,48272358⟩⟩,
        ⟨⟨false,5110030⟩,⟨false,5137621⟩⟩, ⟨⟨true,550950⟩,⟨true,547251⟩⟩,
        ⟨⟨false,59141⟩,⟨false,59836⟩⟩, ⟨⟨true,6655⟩,⟨true,6324⟩⟩,
        ⟨⟨false,599⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6221719347084⟩,⟨false,6223986272464⟩⟩, [
        ⟨⟨false,6198425217033⟩,⟨false,6200705486917⟩⟩,
        ⟨⟨true,483546949738⟩,⟨true,482902542294⟩⟩,
        ⟨⟨false,46411428253⟩,⟨false,46506093637⟩⟩, ⟨⟨true,4521284854⟩,⟨true,4508465441⟩⟩,
        ⟨⟨false,462962470⟩,⟨false,464638599⟩⟩, ⟨⟨true,48121721⟩,⟨true,47906532⟩⟩,
        ⟨⟨false,5087599⟩,⟨false,5115131⟩⟩, ⟨⟨true,547164⟩,⟨true,543437⟩⟩,
        ⟨⟨false,58804⟩,⟨false,59548⟩⟩, ⟨⟨true,6632⟩,⟨true,6251⟩⟩,
        ⟨⟨false,577⟩,⟨false,924⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6221719347084⟩,⟨false,6223986272464⟩⟩,
        ⟨⟨true,485810777908⟩,⟨true,485165613018⟩⟩,
        ⟨⟨false,46643827204⟩,⟨false,46738772608⟩⟩, ⟨⟨true,4545385409⟩,⟨true,4532515545⟩⟩,
        ⟨⟨false,465516730⟩,⟨false,467200506⟩⟩, ⟨⟨true,48395723⟩,⟨true,48179454⟩⟩,
        ⟨⟨false,5117194⟩,⟨false,5144868⟩⟩, ⟨⟨true,550409⟩,⟨true,546660⟩⟩,
        ⟨⟨false,59161⟩,⟨false,59904⟩⟩, ⟨⟨true,6671⟩,⟨true,6292⟩⟩,
        ⟨⟨false,583⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6238883899193⟩,⟨false,6241160001524⟩⟩, [
        ⟨⟨false,6215497619726⟩,⟨false,6217787149206⟩⟩,
        ⟨⟨true,481782886712⟩,⟨true,481136777751⟩⟩,
        ⟨⟨false,46594994791⟩,⟨false,46689940899⟩⟩, ⟨⟨true,4502046809⟩,⟨true,4489185768⟩⟩,
        ⟨⟨false,464993080⟩,⟨false,466674804⟩⟩, ⟨⟨true,47905886⟩,⟨true,47689958⟩⟩,
        ⟨⟨false,5110679⟩,⟨false,5138345⟩⟩, ⟨⟨true,544697⟩,⟨true,540914⟩⟩,
        ⟨⟨false,59051⟩,⟨false,59843⟩⟩, ⟨⟨true,6628⟩,⟨true,6199⟩⟩,
        ⟨⟨false,561⟩,⟨false,956⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6238883899193⟩,⟨false,6241160001524⟩⟩,
        ⟨⟨true,484037056602⟩,⟨true,483390193752⟩⟩,
        ⟨⟨false,46828413154⟩,⟨false,46923639663⟩⟩, ⟨⟨true,4526038996⟩,⟨true,4513127412⟩⟩,
        ⟨⟨false,467558937⟩,⟨false,469248329⟩⟩, ⟨⟨true,48178636⟩,⟨true,47961627⟩⟩,
        ⟨⟨false,5140410⟩,⟨false,5168217⟩⟩, ⟨⟨true,547930⟩,⟨true,544123⟩⟩,
        ⟨⟨false,59408⟩,⟨false,60200⟩⟩, ⟨⟨true,6667⟩,⟨true,6240⟩⟩,
        ⟨⟨false,567⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,761200357691⟩,⟨true,750628130501⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,761200357691⟩,⟨true,750628130501⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z16B0
