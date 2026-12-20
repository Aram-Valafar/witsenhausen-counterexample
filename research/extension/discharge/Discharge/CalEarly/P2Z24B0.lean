import Discharge.CalEarly.P2Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z24B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z24D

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

private def midA : Iv := ⟨⟨false,14636878181936⟩,⟨false,14638957619117⟩⟩
private def halfA : Iv := ⟨⟨false,3795441703793⟩,⟨false,3795489711702⟩⟩
private def midB : Iv := ⟨⟨false,22439827290478⟩,⟨false,22442022907815⟩⟩
private def halfB : Iv := ⟨⟨false,4007507404743⟩,⟨false,4007575577001⟩⟩
private def midDiff : Iv := ⟨⟨true,7803065288701⟩,⟨true,7802949108539⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886217464956⟩,⟨true,3886157886960⟩⟩,
    ⟨⟨false,129393745974⟩,⟨false,129394177377⟩⟩, ⟨⟨false,816117757⟩,⟨false,816215837⟩⟩,
    ⟨⟨true,15743355⟩,⟨true,15742324⟩⟩, ⟨⟨true,771927⟩,⟨true,771857⟩⟩,
    ⟨⟨false,15034⟩,⟨false,15039⟩⟩, ⟨⟨false,811⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886155829856⟩,⟨false,3886219554551⟩⟩,
    ⟨⟨false,131937467631⟩,⟨false,131938465289⟩⟩, ⟨⟨false,1168829002⟩,⟨false,1168926875⟩⟩,
    ⟨⟨true,13626975⟩,⟨true,13626833⟩⟩, ⟨⟨true,1037434⟩,⟨true,1037335⟩⟩,
    ⟨⟨false,10981⟩,⟨false,10986⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1148467836584⟩,⟨false,1148792706687⟩⟩, [
        ⟨⟨false,1142305107388⟩,⟨false,1142633616554⟩⟩,
        ⟨⟨true,118160653917⟩,⟨true,118056545009⟩⟩,
        ⟨⟨false,12278555688⟩,⟨false,12297228504⟩⟩, ⟨⟨true,1287748084⟩,⟨true,1284915783⟩⟩,
        ⟨⟨false,135262378⟩,⟨false,135659056⟩⟩, ⟨⟨true,14373188⟩,⟨true,14320091⟩⟩,
        ⟨⟨false,1524261⟩,⟨false,1531193⟩⟩, ⟨⟨true,163977⟩,⟨true,163063⟩⟩,
        ⟨⟨false,17515⟩,⟨false,17659⟩⟩, ⟨⟨true,1928⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,231⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1148467836584⟩,⟨false,1148792706687⟩⟩,
        ⟨⟨true,118805647764⟩,⟨true,118701476050⟩⟩,
        ⟨⟨false,12346449244⟩,⟨false,12365178245⟩⟩, ⟨⟨true,1294947631⟩,⟨true,1292103823⟩⟩,
        ⟨⟨false,136027521⟩,⟨false,136426043⟩⟩, ⟨⟨true,14455323⟩,⟨true,14401955⟩⟩,
        ⟨⟨false,1533061⟩,⟨false,1540029⟩⟩, ⟨⟨true,164932⟩,⟨true,164016⟩⟩,
        ⟨⟨false,17620⟩,⟨false,17765⟩⟩, ⟨⟨true,1941⟩,⟨true,1882⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1942350461693⟩,⟨false,1942849350774⟩⟩, [
        ⟨⟨false,1933952519813⟩,⟨false,1934457147703⟩⟩,
        ⟨⟨true,177261788287⟩,⟨true,177095524826⟩⟩,
        ⟨⟨false,16735912387⟩,⟨false,16763338561⟩⟩, ⟨⟨true,1629221497⟩,⟨true,1625383373⟩⟩,
        ⟨⟨false,161553827⟩,⟨false,162056321⟩⟩, ⟨⟨true,16434716⟩,⟨true,16370976⟩⟩,
        ⟨⟨false,1685720⟩,⟨false,1693715⟩⟩, ⟨⟨true,176912⟩,⟨true,175868⟩⟩,
        ⟨⟨false,18518⟩,⟨false,18718⟩⟩, ⟨⟨true,2036⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,265⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1942350461693⟩,⟨false,1942849350774⟩⟩,
        ⟨⟨true,178077530245⟩,⟨true,177911192621⟩⟩,
        ⟨⟨false,16816990827⟩,⟨false,16844488285⟩⟩, ⟨⟨true,1637451936⟩,⟨true,1633599945⟩⟩,
        ⟨⟨false,162399956⟩,⟨false,162904571⟩⟩, ⟨⟨true,16523307⟩,⟨true,16459276⟩⟩,
        ⟨⟨false,1695035⟩,⟨false,1703069⟩⟩, ⟨⟨true,177910⟩,⟨true,176863⟩⟩,
        ⟨⟨false,18629⟩,⟨false,18827⟩⟩, ⟨⟨true,2050⟩,⟨true,1940⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2475056626676⟩,⟨false,2475638678539⟩⟩, [
        ⟨⟨false,2466085057049⟩,⟨false,2466673751761⟩⟩,
        ⟨⟨true,201568462778⟩,⟨true,201365102842⟩⟩,
        ⟨⟨false,17879810213⟩,⟨false,17910758414⟩⟩, ⟨⟨true,1684988653⟩,⟨true,1680884296⟩⟩,
        ⟨⟨false,164314435⟩,⟨false,164835404⟩⟩, ⟨⟨true,16576172⟩,⟨true,16511176⟩⟩,
        ⟨⟨false,1692950⟩,⟨false,1701061⟩⟩, ⟨⟨true,177319⟩,⟨true,176226⟩⟩,
        ⟨⟨false,18518⟩,⟨false,18766⟩⟩, ⟨⟨true,2068⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,297⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2475056626676⟩,⟨false,2475638678539⟩⟩,
        ⟨⟨true,202412042372⟩,⟨true,202208602184⟩⟩,
        ⟨⟨false,17962273000⟩,⟨false,17993295450⟩⟩, ⟨⟨true,1693289698⟩,⟨true,1689171181⟩⟩,
        ⟨⟨false,165164201⟩,⟨false,165687313⟩⟩, ⟨⟨true,16664955⟩,⟨true,16599667⟩⟩,
        ⟨⟨false,1702275⟩,⟨false,1710424⟩⟩, ⟨⟨true,178317⟩,⟨true,177221⟩⟩,
        ⟨⟨false,18629⟩,⟨false,18875⟩⟩, ⟨⟨true,2082⟩,⟨true,1924⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2822043524902⟩,⟨false,2822658059715⟩⟩, [
        ⟨⟨false,2813012507589⟩,⟨false,2813633850452⟩⟩,
        ⟨⟨true,207296455017⟩,⟨true,207070673761⟩⟩,
        ⟨⟨false,17998056639⟩,⟨false,18029939116⟩⟩, ⟨⟨true,1687737012⟩,⟨true,1683599375⟩⟩,
        ⟨⟨false,164380391⟩,⟨false,164902541⟩⟩, ⟨⟨true,16577893⟩,⟨true,16512820⟩⟩,
        ⟨⟨false,1692973⟩,⟨false,1701132⟩⟩, ⟨⟨true,177351⟩,⟨true,176210⟩⟩,
        ⟨⟨false,18502⟩,⟨false,18798⟩⟩, ⟨⟨true,2100⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,329⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2822043524902⟩,⟨false,2822658059715⟩⟩,
        ⟨⟨true,208141402153⟩,⟨true,207915537682⟩⟩,
        ⟨⟨false,18080552578⟩,⟨false,18112509554⟩⟩, ⟨⟨true,1696038903⟩,⟨true,1691887095⟩⟩,
        ⟨⟨false,165230178⟩,⟨false,165754472⟩⟩, ⟨⟨true,16666678⟩,⟨true,16601312⟩⟩,
        ⟨⟨false,1702298⟩,⟨false,1710495⟩⟩, ⟨⟨true,178349⟩,⟨true,177205⟩⟩,
        ⟨⟨false,18613⟩,⟨false,18907⟩⟩, ⟨⟨true,2114⟩,⟨true,1908⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3041434146763⟩,⟨false,3042070043397⟩⟩, [
        ⟨⟨false,3032377054101⟩,⟨false,3033019876488⟩⟩,
        ⟨⟨true,204479509058⟩,⟨true,204239826473⟩⟩,
        ⟨⟨false,18049887073⟩,⟨false,18082162345⟩⟩, ⟨⟨true,1686647873⟩,⟨true,1682497594⟩⟩,
        ⟨⟨false,164404968⟩,⟨false,164927564⟩⟩, ⟨⟨true,16577331⟩,⟨true,16512203⟩⟩,
        ⟨⟨false,1692968⟩,⟨false,1701175⟩⟩, ⟨⟨true,177367⟩,⟨true,176178⟩⟩,
        ⟨⟨false,18486⟩,⟨false,18830⟩⟩, ⟨⟨true,2116⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,361⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3041434146763⟩,⟨false,3042070043397⟩⟩,
        ⟨⟨true,205323906750⟩,⟨true,205084144240⟩⟩,
        ⟨⟨false,18132395385⟩,⟨false,18164745214⟩⟩, ⟨⟨true,1694949473⟩,⟨true,1690785019⟩⟩,
        ⟨⟨false,165254763⟩,⟨false,165779503⟩⟩, ⟨⟨true,16666115⟩,⟨true,16600695⟩⟩,
        ⟨⟨false,1702293⟩,⟨false,1710538⟩⟩, ⟨⟨true,178365⟩,⟨true,177173⟩⟩,
        ⟨⟨false,18597⟩,⟨false,18939⟩⟩, ⟨⟨true,2130⟩,⟨true,1876⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3176082227828⟩,⟨false,3176742186231⟩⟩, [
        ⟨⟨false,3166899095079⟩,⟨false,3167566286189⟩⟩,
        ⟨⟨true,198778989867⟩,⟨true,198530429006⟩⟩,
        ⟨⟨false,18301187097⟩,⟨false,18334136904⟩⟩, ⟨⟨true,1675161685⟩,⟨true,1670964712⟩⟩,
        ⟨⟨false,164947031⟩,⟨false,165472781⟩⟩, ⟨⟨true,16551049⟩,⟨true,16485688⟩⟩,
        ⟨⟨false,1694255⟩,⟨false,1702515⟩⟩, ⟨⟨true,177325⟩,⟨true,176088⟩⟩,
        ⟨⟨false,18470⟩,⟨false,18862⟩⟩, ⟨⟨true,2132⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,393⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3176082227828⟩,⟨false,3176742186231⟩⟩,
        ⟨⟨true,199617625427⟩,⟨true,199368992784⟩⟩,
        ⟨⟨false,18383967470⟩,⟨false,18416991678⟩⟩, ⟨⟨true,1683450095⟩,⟨true,1679238913⟩⟩,
        ⟨⟨false,165797482⟩,⟨false,166325379⟩⟩, ⟨⟨true,16639800⟩,⟨true,16574145⟩⟩,
        ⟨⟨false,1703581⟩,⟨false,1711878⟩⟩, ⟨⟨true,178323⟩,⟨true,177083⟩⟩,
        ⟨⟨false,18581⟩,⟨false,18971⟩⟩, ⟨⟨true,2146⟩,⟨true,1844⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3256300981228⟩,⟨false,3256981908342⟩⟩, [
        ⟨⟨false,3246906416842⟩,⟨false,3247594873846⟩⟩,
        ⟨⟨true,193011387430⟩,⟨true,192757033278⟩⟩,
        ⟨⟨false,18722789682⟩,⟨false,18756490549⟩⟩, ⟨⟨true,1643917708⟩,⟨true,1639643848⟩⟩,
        ⟨⟨false,167292961⟩,⟨false,167826526⟩⟩, ⟨⟨true,16372711⟩,⟨true,16306547⟩⟩,
        ⟨⟨false,1707957⟩,⟨false,1716325⟩⟩, ⟨⟨true,176281⟩,⟨true,174991⟩⟩,
        ⟨⟨false,18530⟩,⟨false,18970⟩⟩, ⟨⟨true,2147⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,425⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3256300981228⟩,⟨false,3256981908342⟩⟩,
        ⟨⟨true,193834355083⟩,⟨true,193579937834⟩⟩,
        ⟨⟨false,18806746695⟩,⟨false,18840521962⟩⟩, ⟨⟨true,1652116651⟩,⟨true,1647828510⟩⟩,
        ⟨⟨false,168150289⟩,⟨false,168686022⟩⟩, ⟨⟨true,16460927⟩,⟨true,16394468⟩⟩,
        ⟨⟨false,1717326⟩,⟨false,1725734⟩⟩, ⟨⟨true,177276⟩,⟨true,175982⟩⟩,
        ⟨⟨false,18641⟩,⟨false,19079⟩⟩, ⟨⟨true,2161⟩,⟨true,1811⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3302693209339⟩,⟨false,3303390162637⟩⟩, [
        ⟨⟨false,3293056094379⟩,⟨false,3293760790226⟩⟩,
        ⟨⟨true,188305409198⟩,⟨true,188047234178⟩⟩,
        ⟨⟨false,19206035441⟩,⟨false,19240411864⟩⟩, ⟨⟨true,1593943150⟩,⟨true,1589572960⟩⟩,
        ⟨⟨false,172497092⟩,⟨false,173043281⟩⟩, ⟨⟨true,15827133⟩,⟨true,15759275⟩⟩,
        ⟨⟨false,1765519⟩,⟨false,1774129⟩⟩, ⟨⟨true,170188⟩,⟨true,168828⟩⟩,
        ⟨⟨false,19159⟩,⟨false,19651⟩⟩, ⟨⟨true,2100⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,458⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3302693209339⟩,⟨false,3303390162637⟩⟩,
        ⟨⟨true,189103294077⟩,⟨true,188845061941⟩⟩,
        ⟨⟨false,19292604573⟩,⟨false,19327056043⟩⟩, ⟨⟨true,1601868207⟩,⟨true,1597483552⟩⟩,
        ⟨⟨false,173383325⟩,⟨false,173931717⟩⟩, ⟨⟨true,15912280⟩,⟨true,15844122⟩⟩,
        ⟨⟨false,1775217⟩,⟨false,1783868⟩⟩, ⟨⟨true,171151⟩,⟨true,169780⟩⟩,
        ⟨⟨false,19275⟩,⟨false,19764⟩⟩, ⟨⟨true,2114⟩,⟨true,1716⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3075647473777⟩,⟨false,3076950077715⟩⟩, [
        ⟨⟨false,3058322470965⟩,⟨false,3059632311480⟩⟩,
        ⟨⟨true,324251415595⟩,⟨true,323895151314⟩⟩,
        ⟨⟨false,34511414087⟩,⟨false,34574073486⟩⟩, ⟨⟨true,3708364854⟩,⟨true,3698838489⟩⟩,
        ⟨⟨false,398663633⟩,⟨false,400011085⟩⟩, ⟨⟨true,43381451⟩,⟨true,43198727⟩⟩,
        ⟨⟨false,4704732⟩,⟨false,4728874⟩⟩, ⟨⟨true,517987⟩,⟨true,514828⟩⟩,
        ⟨⟨false,56577⟩,⟨false,57010⟩⟩, ⟨⟨true,6316⟩,⟨true,6226⟩⟩,
        ⟨⟨false,668⟩,⟨false,723⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3075647473777⟩,⟨false,3076950077715⟩⟩,
        ⟨⟨true,326108955863⟩,⟨true,325752055028⟩⟩,
        ⟨⟨false,34711558782⟩,⟨false,34774447410⟩⟩, ⟨⟨true,3730096139⟩,⟨true,3720526610⟩⟩,
        ⟨⟨false,401025746⟩,⟨false,402379998⟩⟩, ⟨⟨true,43640936⟩,⟨true,43457224⟩⟩,
        ⟨⟨false,4733147⟩,⟨false,4757430⟩⟩, ⟨⟨true,521139⟩,⟨true,517964⟩⟩,
        ⟨⟨false,56923⟩,⟨false,57359⟩⟩, ⟨⟨true,6358⟩,⟨true,6265⟩⟩,
        ⟨⟨false,674⟩,⟨false,726⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4693405860225⟩,⟨false,4695278704106⟩⟩, [
        ⟨⟨false,4671251884126⟩,⟨false,4673135595739⟩⟩,
        ⟨⟨true,448301487962⟩,⟨true,447785567019⟩⟩,
        ⟨⟨false,44139591717⟩,⟨false,44224400079⟩⟩, ⟨⟨true,4467472438⟩,⟨true,4455381068⟩⟩,
        ⟨⟨false,458721458⟩,⟨false,460342740⟩⟩, ⟨⟨true,48222230⟩,⟨true,48011524⟩⟩,
        ⟨⟨false,5093730⟩,⟨false,5120679⟩⟩, ⟨⟨true,549964⟩,⟨true,546501⟩⟩,
        ⟨⟨false,59157⟩,⟨false,59655⟩⟩, ⟨⟨true,6556⟩,⟨true,6416⟩⟩,
        ⟨⟨false,664⟩,⟨false,768⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4693405860225⟩,⟨false,4695278704106⟩⟩,
        ⟨⟨true,450538610183⟩,⟨true,450021921329⟩⟩,
        ⟨⟨false,44369859769⟩,⟨false,44454943020⟩⟩, ⟨⟨true,4491624423⟩,⟨true,4479483232⟩⟩,
        ⟨⟨false,461278701⟩,⟨false,462907578⟩⟩, ⟨⟨true,48497697⟩,⟨true,48285919⟩⟩,
        ⟨⟨false,5123448⟩,⟨false,5150549⟩⟩, ⟨⟨true,553225⟩,⟨true,549745⟩⟩,
        ⟨⟨false,59511⟩,⟨false,60012⟩⟩, ⟨⟨true,6599⟩,⟨true,6456⟩⟩,
        ⟨⟨false,670⟩,⟨false,771⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5516606384330⟩,⟨false,5518711525743⟩⟩, [
        ⟨⟨false,5493495164929⟩,⟨false,5495612463102⟩⟩,
        ⟨⟨true,487379751283⟩,⟨true,486793324370⟩⟩,
        ⟨⟨false,46048208959⟩,⟨false,46139701484⟩⟩, ⟨⟨true,4563921496⟩,⟨true,4551315858⟩⟩,
        ⟨⟨false,463655189⟩,⟨false,465312942⟩⟩, ⟨⟨true,48483371⟩,⟨true,48270150⟩⟩,
        ⟨⟨false,5107490⟩,⟨false,5134637⟩⟩, ⟨⟨true,550740⟩,⟨true,547224⟩⟩,
        ⟨⟨false,59177⟩,⟨false,59723⟩⟩, ⟨⟨true,6588⟩,⟨true,6400⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5516606384330⟩,⟨false,5518711525743⟩⟩,
        ⟨⟨true,489665015561⟩,⟨true,489077793401⟩⟩,
        ⟨⟨false,46280951486⟩,⟨false,46372725370⟩⟩, ⟨⟨true,4588203823⟩,⟨true,4575547747⟩⟩,
        ⟨⟨false,466219346⟩,⟨false,467884737⟩⟩, ⟨⟨true,48759217⟩,⟨true,48544919⟩⟩,
        ⟨⟨false,5137229⟩,⟨false,5164528⟩⟩, ⟨⟨true,554001⟩,⟨true,550468⟩⟩,
        ⟨⟨false,59531⟩,⟨false,60080⟩⟩, ⟨⟨true,6631⟩,⟨true,6440⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5921846475680⟩,⟨false,5924037780589⟩⟩, [
        ⟨⟨false,5898656100702⟩,⟨false,5900859759206⟩⟩,
        ⟨⟨true,494622214873⟩,⟨true,494004723660⟩⟩,
        ⟨⟨false,46205630362⟩,⟨false,46298460734⟩⟩, ⟨⟨true,4567743963⟩,⟨true,4555088821⟩⟩,
        ⟨⟨false,463750456⟩,⟨false,465410006⟩⟩, ⟨⟨true,48485942⟩,⟨true,48272620⟩⟩,
        ⟨⟨false,5107537⟩,⟨false,5134732⟩⟩, ⟨⟨true,550772⟩,⟨true,547208⟩⟩,
        ⟨⟨false,59161⟩,⟨false,59755⟩⟩, ⟨⟨true,6620⟩,⟨true,6384⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5921846475680⟩,⟨false,5924037780589⟩⟩,
        ⟨⟨true,496909380804⟩,⟨true,496291089356⟩⟩,
        ⟨⟨false,46438420787⟩,⟨false,46531532904⟩⟩, ⟨⟨true,4592027560⟩,⟨true,4579321959⟩⟩,
        ⟨⟨false,466314646⟩,⟨false,467981834⟩⟩, ⟨⟨true,48761789⟩,⟨true,48547390⟩⟩,
        ⟨⟨false,5137276⟩,⟨false,5164623⟩⟩, ⟨⟨true,554033⟩,⟨true,550452⟩⟩,
        ⟨⟨false,59515⟩,⟨false,60112⟩⟩, ⟨⟨true,6663⟩,⟨true,6424⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6114828821083⟩,⟨false,6117062352480⟩⟩, [
        ⟨⟨false,6091617260547⟩,⟨false,6093863259749⟩⟩,
        ⟨⟨true,492299098713⟩,⟨true,491667702152⟩⟩,
        ⟨⟨false,46247711631⟩,⟨false,46340883357⟩⟩, ⟨⟨true,4566865911⟩,⟨true,4554200173⟩⟩,
        ⟨⟨false,463770229⟩,⟨false,465430157⟩⟩, ⟨⟨true,48485494⟩,⟨true,48272120⟩⟩,
        ⟨⟨false,5107529⟩,⟨false,5134772⟩⟩, ⟨⟨true,550789⟩,⟨true,547177⟩⟩,
        ⟨⟨false,59145⟩,⟨false,59787⟩⟩, ⟨⟨true,6637⟩,⟨true,6353⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6114828821083⟩,⟨false,6117062352480⟩⟩,
        ⟨⟨true,494585821604⟩,⟨true,493953627423⟩⟩,
        ⟨⟨false,46480512036⟩,⟨false,46573965509⟩⟩, ⟨⟨true,4591149273⟩,⟨true,4578433074⟩⟩,
        ⟨⟨false,466334427⟩,⟨false,468001989⟩⟩, ⟨⟨true,48761341⟩,⟨true,48546889⟩⟩,
        ⟨⟨false,5137268⟩,⟨false,5164663⟩⟩, ⟨⟨true,554050⟩,⟨true,550421⟩⟩,
        ⟨⟨false,59499⟩,⟨false,60144⟩⟩, ⟨⟨true,6680⟩,⟨true,6393⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6203731809264⟩,⟨false,6205994007888⟩⟩, [
        ⟨⟨false,6180437517882⟩,⟨false,6182712412165⟩⟩,
        ⟨⟨true,488549345457⟩,⟨true,487911542571⟩⟩,
        ⟨⟨false,46412605170⟩,⟨false,46506278871⟩⟩, ⟨⟨true,4559332020⟩,⟨true,4546634312⟩⟩,
        ⟨⟨false,464126367⟩,⟨false,465788431⟩⟩, ⟨⟨true,48468166⟩,⟨true,48254624⟩⟩,
        ⟨⟨false,5108373⟩,⟨false,5135670⟩⟩, ⟨⟨true,550769⟩,⟨true,547107⟩⟩,
        ⟨⟨false,59129⟩,⟨false,59819⟩⟩, ⟨⟨true,6653⟩,⟨true,6321⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6203731809264⟩,⟨false,6205994007888⟩⟩,
        ⟨⟨true,490832288812⟩,⟨true,490193693157⟩⟩,
        ⟨⟨false,46645584334⟩,⟨false,46739539687⟩⟩, ⟨⟨true,4583606680⟩,⟨true,4570858490⟩⟩,
        ⟨⟨false,466691003⟩,⟨false,468360700⟩⟩, ⟨⟨true,48743989⟩,⟨true,48529372⟩⟩,
        ⟨⟨false,5138112⟩,⟨false,5165562⟩⟩, ⟨⟨true,554029⟩,⟨true,550351⟩⟩,
        ⟨⟨false,59483⟩,⟨false,60176⟩⟩, ⟨⟨true,6696⟩,⟨true,6361⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6243353170189⟩,⟨false,6245632327029⟩⟩, [
        ⟨⟨false,6219952779501⟩,⟨false,6222244792068⟩⟩,
        ⟨⟨true,485678404063⟩,⟨true,485037539758⟩⟩,
        ⟨⟨false,46624135767⟩,⟨false,46718225040⟩⟩, ⟨⟨true,4543525274⟩,⟨true,4530783958⟩⟩,
        ⟨⟨false,465323856⟩,⟨false,466990122⟩⟩, ⟨⟨true,48376270⟩,⟨true,48162287⟩⟩,
        ⟨⟨false,5115496⟩,⟨false,5142874⟩⟩, ⟨⟨true,550230⟩,⟨true,546520⟩⟩,
        ⟨⟨false,59149⟩,⟨false,59887⟩⟩, ⟨⟨true,6669⟩,⟨true,6289⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6243353170189⟩,⟨false,6245632327029⟩⟩,
        ⟨⟨true,487953419279⟩,⟨true,487311766889⟩⟩,
        ⟨⟨false,46857715562⟩,⟨false,46952086606⟩⟩, ⟨⟨true,4567753826⟩,⟨true,4554961987⟩⟩,
        ⟨⟨false,467892073⟩,⟨false,469565979⟩⟩, ⟨⟨true,48651813⟩,⟨true,48436751⟩⟩,
        ⟨⟨false,5145256⟩,⟨false,5172788⟩⟩, ⟨⟨true,553490⟩,⟨true,549762⟩⟩,
        ⟨⟨false,59503⟩,⟨false,60244⟩⟩, ⟨⟨true,6712⟩,⟨true,6329⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6260435872324⟩,⟨false,6262724176416⟩⟩, [
        ⟨⟨false,6236943755972⟩,⟨false,6239244996237⟩⟩,
        ⟨⟨true,483922587018⟩,⟨true,483280045842⟩⟩,
        ⟨⟨false,46806861722⟩,⟨false,46901226769⟩⟩, ⟨⟨true,4524373494⟩,⟨true,4511591303⟩⟩,
        ⟨⟨false,467345554⟩,⟨false,469017313⟩⟩, ⟨⟨true,48161358⟩,⟨true,47946653⟩⟩,
        ⟨⟨false,5138480⟩,⟨false,5165988⟩⟩, ⟨⟨true,547778⟩,⟨true,544005⟩⟩,
        ⟨⟨false,59396⟩,⟨false,60182⟩⟩, ⟨⟨true,6665⟩,⟨true,6237⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6260435872324⟩,⟨false,6262724176416⟩⟩,
        ⟨⟨true,486187987449⟩,⟨true,485544661628⟩⟩,
        ⟨⟨false,47041456432⟩,⟨false,47136103639⟩⟩, ⟨⟨true,4548494147⟩,⟨true,4535661336⟩⟩,
        ⟨⟨false,469925319⟩,⟨false,471604738⟩⟩, ⟨⟨true,48435658⟩,⟨true,48219869⟩⟩,
        ⟨⟨false,5168372⟩,⟨false,5196039⟩⟩, ⟨⟨true,551018⟩,⟨true,547235⟩⟩,
        ⟨⟨false,59750⟩,⟨false,60540⟩⟩, ⟨⟨true,6708⟩,⟨true,6277⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,592044722649⟩,⟨true,581472495458⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,592044722649⟩,⟨true,581472495458⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z24B0
