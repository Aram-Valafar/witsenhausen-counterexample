import Discharge.CalEarly.P2Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z26B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z26D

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

private def midA : Iv := ⟨⟨false,14647261396195⟩,⟨false,14649340704008⟩⟩
private def halfA : Iv := ⟨⟨false,3795678422520⟩,⟨false,3795726399681⟩⟩
private def midB : Iv := ⟨⟨false,22450785478346⟩,⟨false,22452980911436⟩⟩
private def halfB : Iv := ⟨⟨false,4007845659627⟩,⟨false,4007913807752⟩⟩
private def midDiff : Iv := ⟨⟨true,7803640207430⟩,⟨true,7803524082149⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3886515330308⟩,⟨true,3886455758815⟩⟩,
    ⟨⟨false,129395826706⟩,⟨false,129396257401⟩⟩, ⟨⟨false,816608085⟩,⟨false,816706152⟩⟩,
    ⟨⟨true,15738241⟩,⟨true,15737211⟩⟩, ⟨⟨true,772244⟩,⟨true,772175⟩⟩,
    ⟨⟨false,15024⟩,⟨false,15030⟩⟩, ⟨⟨false,812⟩,⟨false,815⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3886453857654⟩,⟨false,3886517263956⟩⟩,
    ⟨⟨false,131942372548⟩,⟨false,131943369433⟩⟩, ⟨⟨false,1169317032⟩,⟨false,1169414892⟩⟩,
    ⟨⟨true,13626313⟩,⟨true,13626173⟩⟩, ⟨⟨true,1037896⟩,⟨true,1037795⟩⟩,
    ⟨⟨false,10977⟩,⟨false,10982⟩⟩, ⟨⟨false,1339⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1149879501022⟩,⟨false,1150204865563⟩⟩, [
        ⟨⟨false,1143702524870⟩,⟨false,1144031532113⟩⟩,
        ⟨⟨true,118369742184⟩,⟨true,118265477322⟩⟩,
        ⟨⟨false,12306913738⟩,⟨false,12325622238⟩⟩, ⟨⟨true,1291407853⟩,⟨true,1288568807⟩⟩,
        ⟨⟨false,135718275⟩,⟨false,136116093⟩⟩, ⟨⟨true,14429104⟩,⟨true,14375830⟩⟩,
        ⟨⟨false,1530983⟩,⟨false,1537938⟩⟩, ⟨⟨true,164784⟩,⟨true,163870⟩⟩,
        ⟨⟨false,17613⟩,⟨false,17753⟩⟩, ⟨⟨true,1939⟩,⟨true,1883⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1149879501022⟩,⟨false,1150204865563⟩⟩,
        ⟨⟨true,119016571424⟩,⟨true,118912243354⟩⟩,
        ⟨⟨false,12375036276⟩,⟨false,12393801141⟩⟩, ⟨⟨true,1298635436⟩,⟨true,1295784841⟩⟩,
        ⟨⟨false,136486793⟩,⟨false,136886460⟩⟩, ⟨⟨true,14511643⟩,⟨true,14458098⟩⟩,
        ⟨⟨false,1539830⟩,⟨false,1546826⟩⟩, ⟨⟨true,165745⟩,⟨true,164825⟩⟩,
        ⟨⟨false,17715⟩,⟨false,17859⟩⟩, ⟨⟨true,1952⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1944465701855⟩,⟨false,1944965311059⟩⟩, [
        ⟨⟨false,1936048202930⟩,⟨false,1936553556928⟩⟩,
        ⟨⟨true,177567613684⟩,⟨true,177401123788⟩⟩,
        ⟨⟨false,16774855590⟩,⟨false,16802332658⟩⟩, ⟨⟨true,1633937705⟩,⟨true,1630090430⟩⟩,
        ⟨⟨false,162109692⟩,⟨false,162613650⟩⟩, ⟨⟨true,16499890⟩,⟨true,16435942⟩⟩,
        ⟨⟨false,1693278⟩,⟨false,1701301⟩⟩, ⟨⟨true,177795⟩,⟨true,176749⟩⟩,
        ⟨⟨false,18622⟩,⟨false,18816⟩⟩, ⟨⟨true,2048⟩,⟨true,1942⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1944465701855⟩,⟨false,1944965311059⟩⟩,
        ⟨⟨true,178385719861⟩,⟨true,178219155306⟩⟩,
        ⟨⟨false,16856213168⟩,⟨false,16883761731⟩⟩, ⟨⟨true,1642200815⟩,⟨true,1638339622⟩⟩,
        ⟨⟨false,162959612⟩,⟨false,163465704⟩⟩, ⟨⟨true,16588932⟩,⟨true,16524673⟩⟩,
        ⟨⟨false,1702645⟩,⟨false,1710709⟩⟩, ⟨⟨true,178799⟩,⟨true,177748⟩⟩,
        ⟨⟨false,18728⟩,⟨false,18929⟩⟩, ⟨⟨true,2061⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2477459388492⟩,⟨false,2478042257322⟩⟩, [
        ⟨⟨false,2468466588744⟩,⟨false,2469056107716⟩⟩,
        ⟨⟨true,201917192432⟩,⟨true,201713578617⟩⟩,
        ⟨⟨false,17922091658⟩,⟨false,17953096967⟩⟩, ⟨⟨true,1689928079⟩,⟨true,1685813822⟩⟩,
        ⟨⟨false,164884254⟩,⟨false,165406753⟩⟩, ⟨⟨true,16642201⟩,⟨true,16576995⟩⟩,
        ⟨⟨false,1700559⟩,⟨false,1708698⟩⟩, ⟨⟨true,178206⟩,⟨true,177108⟩⟩,
        ⟨⟨false,18622⟩,⟨false,18864⟩⟩, ⟨⟨true,2080⟩,⟨true,1926⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2477459388492⟩,⟨false,2478042257322⟩⟩,
        ⟨⟨true,202763247782⟩,⟨true,202559553199⟩⟩,
        ⟨⟨false,18004840576⟩,⟨false,18035920363⟩⟩, ⟨⟨true,1698262221⟩,⟨true,1694133755⟩⟩,
        ⟨⟨false,165737830⟩,⟨false,166262491⟩⟩, ⟨⟨true,16731435⟩,⟨true,16665917⟩⟩,
        ⟨⟨false,1709934⟩,⟨false,1718115⟩⟩, ⟨⟨true,179210⟩,⟨true,178107⟩⟩,
        ⟨⟨false,18728⟩,⟨false,18977⟩⟩, ⟨⟨true,2093⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2824512092668⟩,⟨false,2825127487070⟩⟩, [
        ⟨⟨false,2815459514338⟩,⟨false,2816081724906⟩⟩,
        ⟨⟨true,207665597701⟩,⟨true,207439555541⟩⟩,
        ⟨⟨false,18040997550⟩,⟨false,18072939844⟩⟩, ⟨⟨true,1692696921⟩,⟨true,1688549221⟩⟩,
        ⟨⟨false,164950827⟩,⟨false,165474516⟩⟩, ⟨⟨true,16643942⟩,⟨true,16578659⟩⟩,
        ⟨⟨false,1700582⟩,⟨false,1708769⟩⟩, ⟨⟨true,178238⟩,⟨true,177092⟩⟩,
        ⟨⟨false,18606⟩,⟨false,18896⟩⟩, ⟨⟨true,2112⟩,⟨true,1910⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2824512092668⟩,⟨false,2825127487070⟩⟩,
        ⟨⟨true,208513030804⟩,⟨true,208286904900⟩⟩,
        ⟨⟨false,18123779934⟩,⟨false,18155796952⟩⟩, ⟨⟨true,1701031919⟩,⟨true,1696869999⟩⟩,
        ⟨⟨false,165804426⟩,⟨false,166330276⟩⟩, ⟨⟨true,16733176⟩,⟨true,16667581⟩⟩,
        ⟨⟨false,1709957⟩,⟨false,1718186⟩⟩, ⟨⟨true,179242⟩,⟨true,178091⟩⟩,
        ⟨⟨false,18712⟩,⟨false,19009⟩⟩, ⟨⟨true,2125⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3043866731773⟩,⟨false,3044503508387⟩⟩, [
        ⟨⟨false,3034788238282⟩,⟨false,3035431947994⟩⟩,
        ⟨⟨true,204861231217⟩,⟨true,204621289699⟩⟩,
        ⟨⟨false,18092509063⟩,⟨false,18124842895⟩⟩, ⟨⟨true,1691616497⟩,⟨true,1687456223⟩⟩,
        ⟨⟨false,164975161⟩,⟨false,165499295⟩⟩, ⟨⟨true,16643387⟩,⟨true,16578049⟩⟩,
        ⟨⟨false,1700577⟩,⟨false,1708812⟩⟩, ⟨⟨true,178254⟩,⟨true,177060⟩⟩,
        ⟨⟨false,18590⟩,⟨false,18928⟩⟩, ⟨⟨true,2128⟩,⟨true,1878⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3043866731773⟩,⟨false,3044503508387⟩⟩,
        ⟨⟨true,205708119262⟩,⟨true,205468097266⟩⟩,
        ⟨⟨false,18175303696⟩,⟨false,18207712316⟩⟩, ⟨⟨true,1699951208⟩,⟨true,1695776704⟩⟩,
        ⟨⟨false,165828768⟩,⟨false,166355062⟩⟩, ⟨⟨true,16732621⟩,⟨true,16666971⟩⟩,
        ⟨⟨false,1709952⟩,⟨false,1718229⟩⟩, ⟨⟨true,179258⟩,⟨true,178059⟩⟩,
        ⟨⟨false,18696⟩,⟨false,19041⟩⟩, ⟨⟨true,2141⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3178444627728⟩,⟨false,3179105469378⟩⟩, [
        ⟨⟨false,3169240471600⟩,⟨false,3169908552720⟩⟩,
        ⟨⟨true,199171023511⟩,⟨true,198922209094⟩⟩,
        ⟨⟨false,18343056114⟩,⟨false,18376063175⟩⟩, ⟨⟨true,1680177383⟩,⟨true,1675970555⟩⟩,
        ⟨⟨false,165514439⟩,⟨false,166041716⟩⟩, ⟨⟨true,16617267⟩,⟨true,16551696⟩⟩,
        ⟨⟨false,1701852⟩,⟨false,1710143⟩⟩, ⟨⟨true,178212⟩,⟨true,176970⟩⟩,
        ⟨⟨false,18574⟩,⟨false,18960⟩⟩, ⟨⟨true,2144⟩,⟨true,1846⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3178444627728⟩,⟨false,3179105469378⟩⟩,
        ⟨⟨true,200012173028⟩,⟨true,199763286256⟩⟩,
        ⟨⟨false,18426121413⟩,⟨false,18459203107⟩⟩, ⟨⟨true,1688498989⟩,⟨true,1684277889⟩⟩,
        ⟨⟨false,166368698⟩,⟨false,166898138⟩⟩, ⟨⟨true,16706466⟩,⟨true,16640584⟩⟩,
        ⟨⟨false,1711228⟩,⟨false,1719565⟩⟩, ⟨⟨true,179216⟩,⟨true,177969⟩⟩,
        ⟨⟨false,18680⟩,⟨false,19073⟩⟩, ⟨⟨true,2157⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3258592623973⟩,⟨false,3259274425896⟩⟩, [
        ⟨⟨false,3249177534025⟩,⟨false,3249866872128⟩⟩,
        ⟨⟨true,193412803399⟩,⟨true,193158201842⟩⟩,
        ⟨⟨false,18763666402⟩,⟨false,18797423201⟩⟩, ⟨⟨true,1649029004⟩,⟨true,1644745477⟩⟩,
        ⟨⟨false,167851578⟩,⟨false,168386647⟩⟩, ⟨⟨true,16439715⟩,⟨true,16373347⟩⟩,
        ⟨⟨false,1715484⟩,⟨false,1723882⟩⟩, ⟨⟨true,177175⟩,⟨true,175880⟩⟩,
        ⟨⟨false,18634⟩,⟨false,19068⟩⟩, ⟨⟨true,2159⟩,⟨true,1813⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3258592623973⟩,⟨false,3259274425896⟩⟩,
        ⟨⟨true,194238332962⟩,⟨true,193983667720⟩⟩,
        ⟨⟨false,18847903928⟩,⟨false,18881735364⟩⟩, ⟨⟨true,1657261536⟩,⟨true,1652963668⟩⟩,
        ⟨⟨false,168712683⟩,⟨false,169249932⟩⟩, ⟨⟨true,16528384⟩,⟨true,16461700⟩⟩,
        ⟨⟨false,1724902⟩,⟨false,1733347⟩⟩, ⟨⟨true,178175⟩,⟨true,176875⟩⟩,
        ⟨⟨false,18740⟩,⟨false,19181⟩⟩, ⟨⟨true,2172⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3304927027843⟩,⟨false,3305624842155⟩⟩, [
        ⟨⟨false,3295269939816⟩,⟨false,3295975502610⟩⟩,
        ⟨⟨true,188715118086⟩,⟨true,188456701360⟩⟩,
        ⟨⟨false,19245812460⟩,⟨false,19280243516⟩⟩, ⟨⟨true,1599193438⟩,⟨true,1594813819⟩⟩,
        ⟨⟨false,173038645⟩,⟨false,173586299⟩⟩, ⟨⟨true,15896192⟩,⟨true,15828138⟩⟩,
        ⟨⟨false,1772802⟩,⟨false,1781440⟩⟩, ⟨⟨true,171111⟩,⟨true,169745⟩⟩,
        ⟨⟨false,19260⟩,⟨false,19744⟩⟩, ⟨⟨true,2112⟩,⟨true,1718⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3304927027843⟩,⟨false,3305624842155⟩⟩,
        ⟨⟨true,189515634700⟩,⟨true,189257160250⟩⟩,
        ⟨⟨false,19332653536⟩,⟨false,19367159872⟩⟩, ⟨⟨true,1607153116⟩,⟨true,1602758970⟩⟩,
        ⟨⟨false,173928529⟩,⟨false,174478402⟩⟩, ⟨⟨true,15981808⟩,⟨true,15913430⟩⟩,
        ⟨⟨false,1782546⟩,⟨false,1791233⟩⟩, ⟨⟨true,172076⟩,⟨true,170706⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19862⟩⟩, ⟨⟨true,2125⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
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
    ⟨true, ⟨⟨false,3080195463613⟩,⟨false,3081500542669⟩⟩, [
        ⟨⟨false,3062860956959⟩,⟨false,3064173183284⟩⟩,
        ⟨⟨true,324580478584⟩,⟨true,324224567007⟩⟩,
        ⟨⟨false,34530606772⟩,⟨false,34593146126⟩⟩, ⟨⟨true,3708713846⟩,⟨true,3699211305⟩⟩,
        ⟨⟨false,398524330⟩,⟨false,399867783⟩⟩, ⟨⟨true,43346492⟩,⟨true,43164381⟩⟩,
        ⟨⟨false,4698916⟩,⟨false,4722967⟩⟩, ⟨⟨true,517113⟩,⟨true,513966⟩⟩,
        ⟨⟨false,56456⟩,⟨false,56889⟩⟩, ⟨⟨true,6301⟩,⟨true,6214⟩⟩,
        ⟨⟨false,666⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3080195463613⟩,⟨false,3081500542669⟩⟩,
        ⟨⟨true,326438197884⟩,⟨true,326081643897⟩⟩,
        ⟨⟨false,34730680031⟩,⟨false,34793448718⟩⟩, ⟨⟨true,3730427668⟩,⟨true,3720882021⟩⟩,
        ⟨⟨false,400883507⟩,⟨false,402233739⟩⟩, ⟨⟨true,43605534⟩,⟨true,43422444⟩⟩,
        ⟨⟨false,4727269⟩,⟨false,4751461⟩⟩, ⟨⟨true,520257⟩,⟨true,517096⟩⟩,
        ⟨⟨false,56804⟩,⟨false,57237⟩⟩, ⟨⟨true,6339⟩,⟨true,6250⟩⟩,
        ⟨⟨false,671⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4699685388099⟩,⟨false,4701561622001⟩⟩, [
        ⟨⟨false,4677522994604⟩,⟨false,4679409971428⟩⟩,
        ⟨⟨true,448682396148⟩,⟨true,448167119446⟩⟩,
        ⟨⟨false,44156699142⟩,⟨false,44241327052⟩⟩, ⟨⟨true,4467177462⟩,⟨true,4455118502⟩⟩,
        ⟨⟨false,458495015⟩,⟨false,460111236⟩⟩, ⟨⟨true,48177275⟩,⟨true,47967301⟩⟩,
        ⟨⟨false,5086886⟩,⟨false,5113731⟩⟩, ⟨⟨true,548987⟩,⟨true,545536⟩⟩,
        ⟨⟨false,59026⟩,⟨false,59523⟩⟩, ⟨⟨true,6541⟩,⟨true,6404⟩⟩,
        ⟨⟨false,662⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4699685388099⟩,⟨false,4701561622001⟩⟩,
        ⟨⟨true,450919377092⟩,⟨true,450403325087⟩⟩,
        ⟨⟨false,44386851803⟩,⟨false,44471754685⟩⟩, ⟨⟨true,4491306999⟩,⟨true,4479198288⟩⟩,
        ⟨⟨false,461048809⟩,⟨false,462672592⟩⟩, ⟨⟨true,48452247⟩,⟨true,48241212⟩⟩,
        ⟨⟨false,5116536⟩,⟨false,5143532⟩⟩, ⟨⟨true,552238⟩,⟨true,548773⟩⟩,
        ⟨⟨false,59382⟩,⟨false,59880⟩⟩, ⟨⟨true,6580⟩,⟨true,6440⟩⟩,
        ⟨⟨false,667⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5523426374267⟩,⟨false,5525535221459⟩⟩, [
        ⟨⟨false,5500308111397⟩,⟨false,5502428978242⟩⟩,
        ⟨⟨true,487744215537⟩,⟨true,487158622418⟩⟩,
        ⟨⟨false,46062597093⟩,⟨false,46153884823⟩⟩, ⟨⟨true,4563395784⟩,⟨true,4550824829⟩⟩,
        ⟨⟨false,463412460⟩,⟨false,465064963⟩⟩, ⟨⟨true,48437317⟩,⟨true,48224844⟩⟩,
        ⟨⟨false,5100576⟩,⟨false,5127618⟩⟩, ⟨⟨true,549760⟩,⟨true,546252⟩⟩,
        ⟨⟨false,59046⟩,⟨false,59591⟩⟩, ⟨⟨true,6573⟩,⟨true,6388⟩⟩,
        ⟨⟨false,646⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5523426374267⟩,⟨false,5525535221459⟩⟩,
        ⟨⟨true,490029223748⟩,⟨true,489442827698⟩⟩,
        ⟨⟨false,46295216035⟩,⟨false,46386785197⟩⟩, ⟨⟨true,4587655120⟩,⟨true,4575033795⟩⟩,
        ⟨⟨false,465973130⟩,⟨false,467633242⟩⟩, ⟨⟨true,48712661⟩,⟨true,48499125⟩⟩,
        ⟨⟨false,5130246⟩,⟨false,5157440⟩⟩, ⟨⟨true,553011⟩,⟨true,549489⟩⟩,
        ⟨⟨false,59402⟩,⟨false,59948⟩⟩, ⟨⟨true,6612⟩,⟨true,6424⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5928762642899⟩,⟨false,5930957758587⟩⟩, [
        ⟨⟨false,5905565582759⟩,⟨false,5907772911954⟩⟩,
        ⟨⟨true,494967226439⟩,⟨true,494350678335⟩⟩,
        ⟨⟨false,46219308507⟩,⟨false,46311927179⟩⟩, ⟨⟨true,4567194351⟩,⟨true,4554574220⟩⟩,
        ⟨⟨false,463506967⟩,⟨false,465161255⟩⟩, ⟨⟨true,48439864⟩,⟨true,48227292⟩⟩,
        ⟨⟨false,5100623⟩,⟨false,5127713⟩⟩, ⟨⟨true,549792⟩,⟨true,546236⟩⟩,
        ⟨⟨false,59030⟩,⟨false,59623⟩⟩, ⟨⟨true,6605⟩,⟨true,6372⟩⟩,
        ⟨⟨false,630⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5928762642899⟩,⟨false,5930957758587⟩⟩,
        ⟨⟨true,497254124438⟩,⟨true,496636768404⟩⟩,
        ⟨⟨false,46451974964⟩,⟨false,46544875453⟩⟩, ⟨⟨true,4591454947⟩,⟨true,4578784423⟩⟩,
        ⟨⟨false,466067671⟩,⟨false,467729566⟩⟩, ⟨⟨true,48715209⟩,⟨true,48501574⟩⟩,
        ⟨⟨false,5130293⟩,⟨false,5157535⟩⟩, ⟨⟨true,553043⟩,⟨true,549473⟩⟩,
        ⟨⟨false,59386⟩,⟨false,59980⟩⟩, ⟨⟨true,6644⟩,⟨true,6408⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6121708848516⟩,⟨false,6123946224240⟩⟩, [
        ⟨⟨false,6098490482279⟩,⟨false,6100740185658⟩⟩,
        ⟨⟨true,492634254727⟩,⟨true,492003859807⟩⟩,
        ⟨⟨false,46261631177⟩,⟨false,46354590586⟩⟩, ⟨⟨true,4566309667⟩,⟨true,4553678924⟩⟩,
        ⟨⟨false,463526929⟩,⟨false,465181591⟩⟩, ⟨⟨true,48439412⟩,⟨true,48226785⟩⟩,
        ⟨⟨false,5100615⟩,⟨false,5127753⟩⟩, ⟨⟨true,549809⟩,⟨true,546205⟩⟩,
        ⟨⟨false,59014⟩,⟨false,59655⟩⟩, ⟨⟨true,6622⟩,⟨true,6341⟩⟩,
        ⟨⟨false,614⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6121708848516⟩,⟨false,6123946224240⟩⟩,
        ⟨⟨true,494920706362⟩,⟨true,494289506138⟩⟩,
        ⟨⟨false,46494307707⟩,⟨false,46587548938⟩⟩, ⟨⟨true,4590570025⟩,⟨true,4577888888⟩⟩,
        ⟨⟨false,466087638⟩,⟨false,467749908⟩⟩, ⟨⟨true,48714757⟩,⟨true,48501067⟩⟩,
        ⟨⟨false,5130285⟩,⟨false,5157575⟩⟩, ⟨⟨true,553060⟩,⟨true,549442⟩⟩,
        ⟨⟨false,59370⟩,⟨false,60012⟩⟩, ⟨⟨true,6661⟩,⟨true,6377⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6210556959228⟩,⟨false,6212823004844⟩⟩, [
        ⟨⟨false,6187255709278⟩,⟨false,6189534309488⟩⟩,
        ⟨⟨true,488881982465⟩,⟨true,488245211189⟩⟩,
        ⟨⟨false,46426831885⟩,⟨false,46520291511⟩⟩, ⟨⟨true,4558753397⟩,⟨true,4546090768⟩⟩,
        ⟨⟨false,463884500⟩,⟨false,465541291⟩⟩, ⟨⟨true,48421997⟩,⟨true,48209204⟩⟩,
        ⟨⟨false,5101464⟩,⟨false,5128655⟩⟩, ⟨⟨true,549787⟩,⟨true,546135⟩⟩,
        ⟨⟨false,58998⟩,⟨false,59687⟩⟩, ⟨⟨true,6638⟩,⟨true,6309⟩⟩,
        ⟨⟨false,598⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6210556959228⟩,⟨false,6212823004844⟩⟩,
        ⟨⟨true,491164643394⟩,⟨true,490527071647⟩⟩,
        ⟨⟨false,46659687889⟩,⟨false,46753429241⟩⟩, ⟨⟨true,4583005008⟩,⟨true,4570291970⟩⟩,
        ⟨⟨false,466445647⟩,⟨false,468110046⟩⟩, ⟨⟨true,48697319⟩,⟨true,48483464⟩⟩,
        ⟨⟨false,5131135⟩,⟨false,5158478⟩⟩, ⟨⟨true,553038⟩,⟨true,549372⟩⟩,
        ⟨⟨false,59354⟩,⟨false,60044⟩⟩, ⟨⟨true,6677⟩,⟨true,6345⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6250136612087⟩,⟨false,6252419607703⟩⟩, [
        ⟨⟨false,6226729214898⟩,⟨false,6229024924273⟩⟩,
        ⟨⟨true,486011869869⟩,⟨true,485372051539⟩⟩,
        ⟨⟨false,46638459566⟩,⟨false,46732333004⟩⟩, ⟨⟨true,4542927887⟩,⟨true,4530221807⟩⟩,
        ⟨⟨false,465084261⟩,⟨false,466745242⟩⟩, ⟨⟨true,48329864⟩,⟨true,48116628⟩⟩,
        ⟨⟨false,5108608⟩,⟨false,5135880⟩⟩, ⟨⟨true,549248⟩,⟨true,545544⟩⟩,
        ⟨⟨false,59018⟩,⟨false,59755⟩⟩, ⟨⟨true,6654⟩,⟨true,6277⟩⟩,
        ⟨⟨false,582⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6250136612087⟩,⟨false,6252419607703⟩⟩,
        ⟨⟨true,488286593305⟩,⟨true,487645979155⟩⟩,
        ⟨⟨false,46871917336⟩,⟨false,46966072616⟩⟩, ⟨⟨true,4567133268⟩,⟨true,4554376745⟩⟩,
        ⟨⟨false,467649001⟩,⟨false,469317597⟩⟩, ⟨⟨true,48604903⟩,⟨true,48390604⟩⟩,
        ⟨⟨false,5138301⟩,⟨false,5165727⟩⟩, ⟨⟨true,552497⟩,⟨true,548780⟩⟩,
        ⟨⟨false,59374⟩,⟨false,60112⟩⟩, ⟨⟨true,6693⟩,⟨true,6313⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6267193802217⟩,⟨false,6269485935829⟩⟩, [
        ⟨⟨false,6243694716335⟩,⟨false,6245999643531⟩⟩,
        ⟨⟨true,484257713858⟩,⟨true,483616225310⟩⟩,
        ⟨⟨false,46821112501⟩,⟨false,46915260435⟩⟩, ⟨⟨true,4523773436⟩,⟨true,4511026652⟩⟩,
        ⟨⟨false,467107316⟩,⟨false,468773771⟩⟩, ⟨⟨true,48114697⟩,⟨true,47900741⟩⟩,
        ⟨⟨false,5131632⟩,⟨false,5159034⟩⟩, ⟨⟨true,546785⟩,⟨true,543025⟩⟩,
        ⟨⟨false,59265⟩,⟨false,60050⟩⟩, ⟨⟨true,6650⟩,⟨true,6225⟩⟩,
        ⟨⟨false,566⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6267193802217⟩,⟨false,6269485935829⟩⟩,
        ⟨⟨true,486522821194⟩,⟨true,485880540242⟩⟩,
        ⟨⟨false,47055585868⟩,⟨false,47150016027⟩⟩, ⟨⟨true,4547870787⟩,⟨true,4535073469⟩⟩,
        ⟨⟨false,469683627⟩,⟨false,471357713⟩⟩, ⟨⟨true,48388487⟩,⟨true,48173464⟩⟩,
        ⟨⟨false,5161463⟩,⟨false,5189018⟩⟩, ⟨⟨true,550024⟩,⟨true,546245⟩⟩,
        ⟨⟨false,59621⟩,⟨false,60408⟩⟩, ⟨⟨true,6689⟩,⟨true,6261⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,539183586698⟩,⟨true,528611359508⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,539183586698⟩,⟨true,528611359508⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z26B1
