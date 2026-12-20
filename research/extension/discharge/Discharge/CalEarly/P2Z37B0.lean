import Discharge.CalEarly.P2Z37D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z37B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z37D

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

private def midA : Iv := ⟨⟨false,14690877962684⟩,⟨false,14692956727196⟩⟩
private def halfA : Iv := ⟨⟨false,3796674322571⟩,⟨false,3796722170621⟩⟩
private def midB : Iv := ⟨⟨false,22496819937859⟩,⟨false,22499014597235⟩⟩
private def halfB : Iv := ⟨⟨false,4009267652600⟩,⟨false,4009335699424⟩⟩
private def midDiff : Iv := ⟨⟨true,7806057870042⟩,⟨true,7805941975173⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887767863690⟩,⟨true,3887708150616⟩⟩,
    ⟨⟨false,129404604064⟩,⟨false,129405031797⟩⟩, ⟨⟨false,818666754⟩,⟨false,818764768⟩⟩,
    ⟨⟨true,15716816⟩,⟨true,15715791⟩⟩, ⟨⟨true,773577⟩,⟨true,773508⟩⟩,
    ⟨⟨false,14989⟩,⟨false,14995⟩⟩, ⟨⟨false,814⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887707073215⟩,⟨false,3887768973570⟩⟩,
    ⟨⟨false,131963015416⟩,⟨false,131964009063⟩⟩, ⟨⟨false,1171367397⟩,⟨false,1171465207⟩⟩,
    ⟨⟨true,13623594⟩,⟨true,13623460⟩⟩, ⟨⟨true,1039835⟩,⟨true,1039737⟩⟩,
    ⟨⟨false,10961⟩,⟨false,10965⟩⟩, ⟨⟨false,1344⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1155830926359⟩,⟨false,1156158377143⟩⟩, [
        ⟨⟨false,1149627309486⟩,⟨false,1149958430714⟩⟩,
        ⟨⟨true,118931487749⟩,⟨true,118826478004⟩⟩,
        ⟨⟨false,12359985069⟩,⟨false,12378822239⟩⟩, ⟨⟨true,1296433699⟩,⟨true,1293576257⟩⟩,
        ⟨⟨false,136188437⟩,⟨false,136588650⟩⟩, ⟨⟨true,14473193⟩,⟨true,14419625⟩⟩,
        ⟨⟨false,1535011⟩,⟨false,1542003⟩⟩, ⟨⟨true,165152⟩,⟨true,164232⟩⟩,
        ⟨⟨false,17642⟩,⟨false,17786⟩⟩, ⟨⟨true,1943⟩,⟨true,1885⟩⟩,
        ⟨⟨false,182⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1155830926359⟩,⟨false,1156158377143⟩⟩,
        ⟨⟨true,119580830895⟩,⟨true,119475757779⟩⟩,
        ⟨⟨false,12428343638⟩,⟨false,12447237491⟩⟩, ⟨⟨true,1303683325⟩,⟨true,1300814282⟩⟩,
        ⟨⟨false,136958976⟩,⟨false,137361056⟩⟩, ⟨⟨true,14555915⟩,⟨true,14502073⟩⟩,
        ⟨⟨false,1543878⟩,⟨false,1550905⟩⟩, ⟨⟨true,166112⟩,⟨true,165189⟩⟩,
        ⟨⟨false,17746⟩,⟨false,17893⟩⟩, ⟨⟨true,1956⟩,⟨true,1895⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1953380728215⟩,⟨false,1953883375722⟩⟩, [
        ⟨⟨false,1944930924803⟩,⟨false,1945439356716⟩⟩,
        ⟨⟨true,178314327200⟩,⟨true,178146721693⟩⟩,
        ⟨⟨false,16839209830⟩,⟨false,16866862892⟩⟩, ⟨⟨true,1639631659⟩,⟨true,1635761178⟩⟩,
        ⟨⟨false,162616016⟩,⟨false,163122803⟩⟩, ⟨⟨true,16545681⟩,⟨true,16481395⟩⟩,
        ⟨⟨false,1697349⟩,⟨false,1705410⟩⟩, ⟨⟨true,178161⟩,⟨true,177109⟩⟩,
        ⟨⟨false,18651⟩,⟨false,18849⟩⟩, ⟨⟨true,2052⟩,⟨true,1944⟩⟩,
        ⟨⟨false,168⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1953380728215⟩,⟨false,1953883375722⟩⟩,
        ⟨⟨true,179135280339⟩,⟨true,178967600016⟩⟩,
        ⟨⟨false,16920821602⟩,⟨false,16948546537⟩⟩, ⟨⟨true,1647917652⟩,⟨true,1644033196⟩⟩,
        ⟨⟨false,163467975⟩,⟨false,163976917⟩⟩, ⟨⟨true,16634902⟩,⟨true,16570308⟩⟩,
        ⟨⟨false,1706733⟩,⟨false,1714835⟩⟩, ⟨⟨true,179159⟩,⟨true,178105⟩⟩,
        ⟨⟨false,18759⟩,⟨false,18961⟩⟩, ⟨⟨true,2065⟩,⟨true,1955⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2487584454152⟩,⟨false,2488170769488⟩⟩, [
        ⟨⟨false,2478559173123⟩,⟨false,2479152181531⟩⟩,
        ⟨⟨true,202694536430⟩,⟨true,202489632815⟩⟩,
        ⟨⟨false,17986790821⟩,⟨false,18017984873⟩⟩, ⟨⟨true,1695589207⟩,⟨true,1691451064⟩⟩,
        ⟨⟨false,165386500⟩,⟨false,165911860⟩⟩, ⟨⟨true,16687664⟩,⟨true,16622120⟩⟩,
        ⟨⟨false,1704605⟩,⟨false,1712781⟩⟩, ⟨⟨true,178571⟩,⟨true,177467⟩⟩,
        ⟨⟨false,18651⟩,⟨false,18897⟩⟩, ⟨⟨true,2084⟩,⟨true,1928⟩⟩,
        ⟨⟨false,152⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2487584454152⟩,⟨false,2488170769488⟩⟩,
        ⟨⟨true,203543422119⟩,⟨true,203338437580⟩⟩,
        ⟨⟨false,18069791899⟩,⟨false,18101060804⟩⟩, ⟨⟨true,1703946073⟩,⟨true,1699793660⟩⟩,
        ⟨⟨false,166242106⟩,⟨false,166769646⟩⟩, ⟨⟨true,16777080⟩,⟨true,16711225⟩⟩,
        ⟨⟨false,1714000⟩,⟨false,1722218⟩⟩, ⟨⟨true,179569⟩,⟨true,178463⟩⟩,
        ⟨⟨false,18759⟩,⟨false,19009⟩⟩, ⟨⟨true,2097⟩,⟨true,1939⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2834913878622⟩,⟨false,2835532899097⟩⟩, [
        ⟨⟨false,2825829044964⟩,⟨false,2826454924498⟩⟩,
        ⟨⟨true,208430952133⟩,⟨true,208203546373⟩⟩,
        ⟨⟨false,18105244694⟩,⟨false,18137376247⟩⟩, ⟨⟨true,1698343077⟩,⟨true,1694171536⟩⟩,
        ⟨⟨false,165452602⟩,⟨false,165979146⟩⟩, ⟨⟨true,16689390⟩,⟨true,16623768⟩⟩,
        ⟨⟨false,1704628⟩,⟨false,1712852⟩⟩, ⟨⟨true,178603⟩,⟨true,177451⟩⟩,
        ⟨⟨false,18635⟩,⟨false,18929⟩⟩, ⟨⟨true,2116⟩,⟨true,1912⟩⟩,
        ⟨⟨false,136⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2834913878622⟩,⟨false,2835532899097⟩⟩,
        ⟨⟨true,209281208096⟩,⟨true,209053718439⟩⟩,
        ⟨⟨false,18188278998⟩,⟨false,18220485652⟩⟩, ⟨⟨true,1706700792⟩,⟨true,1702514970⟩⟩,
        ⟨⟨false,166308227⟩,⟨false,166836955⟩⟩, ⟨⟨true,16778807⟩,⟨true,16712874⟩⟩,
        ⟨⟨false,1714023⟩,⟨false,1722289⟩⟩, ⟨⟨true,179601⟩,⟨true,178447⟩⟩,
        ⟨⟨false,18743⟩,⟨false,19041⟩⟩, ⟨⟨true,2129⟩,⟨true,1923⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3054117390531⟩,⟨false,3054757879123⟩⟩, [
        ⟨⟨false,3045006518422⟩,⟨false,3045653984047⟩⟩,
        ⟨⟨true,205617637178⟩,⟨true,205376308388⟩⟩,
        ⟨⟨false,18157001001⟩,⟨false,18189525469⟩⟩, ⟨⟨true,1697255584⟩,⟨true,1693071407⟩⟩,
        ⟨⟨false,165477140⟩,⟨false,166004131⟩⟩, ⟨⟨true,16688829⟩,⟨true,16623151⟩⟩,
        ⟨⟨false,1704623⟩,⟨false,1712895⟩⟩, ⟨⟨true,178619⟩,⟨true,177419⟩⟩,
        ⟨⟨false,18619⟩,⟨false,18961⟩⟩, ⟨⟨true,2132⟩,⟨true,1880⟩⟩,
        ⟨⟨false,120⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3054117390531⟩,⟨false,3054757879123⟩⟩,
        ⟨⟨true,206467344527⟩,⟨true,206225935121⟩⟩,
        ⟨⟨false,18240047659⟩,⟨false,18272647289⟩⟩, ⟨⟨true,1705613007⟩,⟨true,1701414546⟩⟩,
        ⟨⟨false,166332773⟩,⟨false,166861947⟩⟩, ⟨⟨true,16778246⟩,⟨true,16712257⟩⟩,
        ⟨⟨false,1714018⟩,⟨false,1722332⟩⟩, ⟨⟨true,179617⟩,⟨true,178415⟩⟩,
        ⟨⟨false,18727⟩,⟨false,19073⟩⟩, ⟨⟨true,2145⟩,⟨true,1891⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3188400749101⟩,⟨false,3189065316447⟩⟩, [
        ⟨⟨false,3179164192016⟩,⟨false,3179836043329⟩⟩,
        ⟨⟨true,199932914077⟩,⟨true,199682712973⟩⟩,
        ⟨⟨false,18407591365⟩,⟨false,18440790067⟩⟩, ⟨⟨true,1685802280⟩,⟨true,1681571464⟩⟩,
        ⟨⟨false,166017636⟩,⟨false,166547779⟩⟩, ⟨⟨true,16662623⟩,⟨true,16596714⟩⟩,
        ⟨⟨false,1705904⟩,⟨false,1714231⟩⟩, ⟨⟨true,178577⟩,⟨true,177329⟩⟩,
        ⟨⟨false,18603⟩,⟨false,18993⟩⟩, ⟨⟨true,2148⟩,⟨true,1848⟩⟩,
        ⟨⟨false,104⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3188400749101⟩,⟨false,3189065316447⟩⟩,
        ⟨⟨true,200776875773⟩,⟨true,200526602174⟩⟩,
        ⟨⟨false,18490909295⟩,⟨false,18524183012⟩⟩, ⟨⟨true,1694146550⟩,⟨true,1689901417⟩⟩,
        ⟨⟨false,166873924⟩,⟨false,167406250⟩⟩, ⟨⟨true,16752008⟩,⟨true,16685786⟩⟩,
        ⟨⟨false,1715299⟩,⟨false,1723669⟩⟩, ⟨⟨true,179575⟩,⟨true,178325⟩⟩,
        ⟨⟨false,18711⟩,⟨false,19105⟩⟩, ⟨⟨true,2161⟩,⟨true,1859⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3268252077833⟩,⟨false,3268937570084⟩⟩, [
        ⟨⟨false,3258805051244⟩,⟨false,3259498124073⟩⟩,
        ⟨⟨true,194191657817⟩,⟨true,193935680844⟩⟩,
        ⟨⟨false,18827273834⟩,⟨false,18861221742⟩⟩, ⟨⟨true,1654700076⟩,⟨true,1650392558⟩⟩,
        ⟨⟨false,168352967⟩,⟨false,168890906⟩⟩, ⟨⟨true,16485086⟩,⟨true,16418377⟩⟩,
        ⟨⟨false,1719546⟩,⟨false,1727981⟩⟩, ⟨⟨true,177539⟩,⟨true,176236⟩⟩,
        ⟨⟨false,18663⟩,⟨false,19101⟩⟩, ⟨⟨true,2163⟩,⟨true,1815⟩⟩, ⟨⟨false,88⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3268252077833⟩,⟨false,3268937570084⟩⟩,
        ⟨⟨true,195020022648⟩,⟨true,194763981843⟩⟩,
        ⟨⟨false,18911763091⟩,⟨false,18945786013⟩⟩, ⟨⟨true,1662955276⟩,⟨true,1658633372⟩⟩,
        ⟨⟨false,169216108⟩,⟨false,169756240⟩⟩, ⟨⟨true,16573939⟩,⟨true,16506913⟩⟩,
        ⟨⟨false,1728980⟩,⟨false,1737463⟩⟩, ⟨⟨true,178533⟩,⟨true,177228⟩⟩,
        ⟨⟨false,18771⟩,⟨false,19213⟩⟩, ⟨⟨true,2176⟩,⟨true,1826⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3314344264881⟩,⟨false,3315045711707⟩⟩, [
        ⟨⟨false,3304656232045⟩,⟨false,3305365471329⟩⟩,
        ⟨⟨true,189515886663⟩,⟨true,189256108926⟩⟩,
        ⟨⟨false,19307441469⟩,⟨false,19342061778⟩⟩, ⟨⟨true,1605041332⟩,⟨true,1600637900⟩⟩,
        ⟨⟨false,173524480⟩,⟨false,174074990⟩⟩, ⟨⟨true,15942896⟩,⟨true,15874506⟩⟩,
        ⟨⟨false,1776754⟩,⟨false,1785429⟩⟩, ⟨⟨true,171485⟩,⟨true,170109⟩⟩,
        ⟨⟨false,19287⟩,⟨false,19777⟩⟩, ⟨⟨true,2116⟩,⟨true,1720⟩⟩, ⟨⟨false,73⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3314344264881⟩,⟨false,3315045711707⟩⟩,
        ⟨⟨true,190319327167⟩,⟨true,190059491560⟩⟩,
        ⟨⟨false,19394526479⟩,⟨false,19429222446⟩⟩, ⟨⟨true,1613024343⟩,⟨true,1608606346⟩⟩,
        ⟨⟨false,174416348⟩,⟨false,174969085⟩⟩, ⟨⟨true,16028700⟩,⟨true,15959983⟩⟩,
        ⟨⟨false,1786514⟩,⟨false,1795241⟩⟩, ⟨⟨true,172442⟩,⟨true,171065⟩⟩,
        ⟨⟨false,19399⟩,⟨false,19894⟩⟩, ⟨⟨true,2129⟩,⟨true,1731⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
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
    ⟨true, ⟨⟨false,3099384251694⟩,⟨false,3100699785748⟩⟩, [
        ⟨⟨false,3081917858825⟩,⟨false,3083240113597⟩⟩,
        ⟨⟨true,326825815273⟩,⟨true,326471515759⟩⟩,
        ⟨⟨false,34794111679⟩,⟨false,34856241228⟩⟩, ⟨⟨true,3739444177⟩,⟨true,3730005793⟩⟩,
        ⟨⟨false,402115506⟩,⟨false,403450457⟩⟩, ⟨⟨true,43763778⟩,⟨true,43582694⟩⟩,
        ⟨⟨false,4747621⟩,⟨false,4771554⟩⟩, ⟨⟨true,522768⟩,⟨true,519636⟩⟩,
        ⟨⟨false,57119⟩,⟨false,57548⟩⟩, ⟨⟨true,6377⟩,⟨true,6290⟩⟩,
        ⟨⟨false,676⟩,⟨false,729⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3099384251694⟩,⟨false,3100699785748⟩⟩,
        ⟨⟨true,328698984256⟩,⟨true,328344010124⟩⟩,
        ⟨⟨false,34995983340⟩,⟨false,35058344544⟩⟩, ⟨⟨true,3761367690⟩,⟨true,3751886041⟩⟩,
        ⟨⟨false,404499081⟩,⟨false,405840828⟩⟩, ⟨⟨true,44025666⟩,⟨true,43843596⟩⟩,
        ⟨⟨false,4776307⟩,⟨false,4800375⟩⟩, ⟨⟨true,525954⟩,⟨true,522806⟩⟩,
        ⟨⟨false,57467⟩,⟨false,57902⟩⟩, ⟨⟨true,6417⟩,⟨true,6328⟩⟩,
        ⟨⟨false,678⟩,⟨false,735⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4726172188120⟩,⟨false,4728062738784⟩⟩, [
        ⟨⟨false,4703847423124⟩,⟨false,4705748129661⟩⟩,
        ⟨⟨true,451599970621⟩,⟨true,451087628208⟩⟩,
        ⟨⟨false,44481315332⟩,⟨false,44565329514⟩⟩, ⟨⟨true,4503361888⟩,⟨true,4491389108⟩⟩,
        ⟨⟨false,462573391⟩,⟨false,464179043⟩⟩, ⟨⟨true,48637556⟩,⟨true,48428791⟩⟩,
        ⟨⟨false,5139408⟩,⟨false,5166119⟩⟩, ⟨⟨true,554976⟩,⟨true,551545⟩⟩,
        ⟨⟨false,59719⟩,⟨false,60212⟩⟩, ⟨⟨true,6619⟩,⟨true,6481⟩⟩,
        ⟨⟨false,672⟩,⟨false,774⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4726172188120⟩,⟨false,4728062738784⟩⟩,
        ⟨⟨true,453855143357⟩,⟨true,453341985120⟩⟩,
        ⟨⟨false,44713509750⟩,⟨false,44797801637⟩⟩, ⟨⟨true,4527722710⟩,⟨true,4515699997⟩⟩,
        ⟨⟨false,465153483⟩,⟨false,466766729⟩⟩, ⟨⟨true,48915544⟩,⟨true,48705700⟩⟩,
        ⟨⟨false,5169408⟩,⟨false,5196264⟩⟩, ⟨⟨true,558274⟩,⟨true,554823⟩⟩,
        ⟨⟨false,60074⟩,⟨false,60575⟩⟩, ⟨⟨true,6660⟩,⟨true,6519⟩⟩,
        ⟨⟨false,674⟩,⟨false,780⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5552188698454⟩,⟨false,5554313194173⟩⟩, [
        ⟨⟨false,5528902820723⟩,⟨false,5531038698488⟩⟩,
        ⟨⟨true,490824370777⟩,⟨true,490242572237⟩⟩,
        ⟨⟨false,46397778179⟩,⟨false,46488377178⟩⟩, ⟨⟨true,4600229030⟩,⟨true,4587749069⟩⟩,
        ⟨⟨false,467530502⟩,⟨false,469172164⟩⟩, ⟨⟨true,48899969⟩,⟨true,48688722⟩⟩,
        ⟨⟨false,5153244⟩,⟨false,5180148⟩⟩, ⟨⟨true,555758⟩,⟨true,552272⟩⟩,
        ⟨⟨false,59739⟩,⟨false,60280⟩⟩, ⟨⟨true,6651⟩,⟨true,6465⟩⟩,
        ⟨⟨false,656⟩,⟨false,806⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5552188698454⟩,⟨false,5554313194173⟩⟩,
        ⟨⟨true,493127897482⟩,⟨true,492545253912⟩⟩,
        ⟨⟨false,46632458636⟩,⟨false,46723341848⟩⟩, ⟨⟨true,4624720840⟩,⟨true,4612190329⟩⟩,
        ⟨⟨false,470117537⟩,⟨false,471766848⟩⟩, ⟨⟨true,49178334⟩,⟨true,48966008⟩⟩,
        ⟨⟨false,5183261⟩,⟨false,5210313⟩⟩, ⟨⟨true,559057⟩,⟨true,555551⟩⟩,
        ⟨⟨false,60094⟩,⟨false,60643⟩⟩, ⟨⟨true,6692⟩,⟨true,6503⟩⟩,
        ⟨⟨false,658⟩,⟨false,812⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5957929506398⟩,⟨false,5960140712981⟩⟩, [
        ⟨⟨false,5934564300021⟩,⟨false,5936787073490⟩⟩,
        ⟨⟨true,498079852179⟩,⟨true,497467596323⟩⟩,
        ⟨⟨false,46555568013⟩,⟨false,46647484137⟩⟩, ⟨⟨true,4604061123⟩,⟨true,4591532305⟩⟩,
        ⟨⟨false,467626061⟩,⟨false,469269504⟩⟩, ⟨⟨true,48902548⟩,⟨true,48691202⟩⟩,
        ⟨⟨false,5153291⟩,⟨false,5180243⟩⟩, ⟨⟨true,555790⟩,⟨true,552256⟩⟩,
        ⟨⟨false,59723⟩,⟨false,60312⟩⟩, ⟨⟨true,6683⟩,⟨true,6449⟩⟩,
        ⟨⟨false,640⟩,⟨false,838⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5957929506398⟩,⟨false,5960140712981⟩⟩,
        ⟨⟨true,500385285593⟩,⟨true,499772179567⟩⟩,
        ⟨⟨false,46790296504⟩,⟨false,46882497234⟩⟩, ⟨⟨true,4628554203⟩,⟨true,4615974821⟩⟩,
        ⟨⟨false,470213132⟩,⟨false,471864219⟩⟩, ⟨⟨true,49180914⟩,⟨true,48968488⟩⟩,
        ⟨⟨false,5183308⟩,⟨false,5210408⟩⟩, ⟨⟨true,559089⟩,⟨true,555535⟩⟩,
        ⟨⟨false,60078⟩,⟨false,60675⟩⟩, ⟨⟨true,6724⟩,⟨true,6487⟩⟩,
        ⟨⟨false,642⟩,⟨false,844⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6150723923679⟩,⟨false,6152977531473⟩⟩, [
        ⟨⟨false,6127337564679⟩,⟨false,6129602849598⟩⟩,
        ⟨⟨true,495759837091⟩,⟨true,495134002288⟩⟩,
        ⟨⟨false,46597591474⟩,⟨false,46689840783⟩⟩, ⟨⟨true,4603184245⟩,⟨true,4590645061⟩⟩,
        ⟨⟨false,467645810⟩,⟨false,469289623⟩⟩, ⟨⟨true,48902100⟩,⟨true,48690702⟩⟩,
        ⟨⟨false,5153283⟩,⟨false,5180283⟩⟩, ⟨⟨true,555807⟩,⟨true,552225⟩⟩,
        ⟨⟨false,59707⟩,⟨false,60344⟩⟩, ⟨⟨true,6700⟩,⟨true,6418⟩⟩,
        ⟨⟨false,624⟩,⟨false,870⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6150723923679⟩,⟨false,6152977531473⟩⟩,
        ⟨⟨true,498064828127⟩,⟨true,497438145731⟩⟩,
        ⟨⟨false,46832329930⟩,⟨false,46924863848⟩⟩, ⟨⟨true,4627677091⟩,⟨true,4615087338⟩⟩,
        ⟨⟨false,470232887⟩,⟨false,471884343⟩⟩, ⟨⟨true,49180466⟩,⟨true,48967988⟩⟩,
        ⟨⟨false,5183300⟩,⟨false,5210448⟩⟩, ⟨⟨true,559106⟩,⟨true,555504⟩⟩,
        ⟨⟨false,60062⟩,⟨false,60707⟩⟩, ⟨⟨true,6741⟩,⟨true,6456⟩⟩,
        ⟨⟨false,626⟩,⟨false,876⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6239341771797⟩,⟨false,6241624060678⟩⟩, [
        ⟨⟨false,6215872945501⟩,⟨false,6218167132508⟩⟩,
        ⟨⟨true,492021941396⟩,⟨true,491389867788⟩⟩,
        ⟨⟨false,46761971962⟩,⟨false,46854709398⟩⟩, ⟨⟨true,4595673320⟩,⟨true,4583103079⟩⟩,
        ⟨⟨false,468000892⟩,⟨false,469646782⟩⟩, ⟨⟨true,48884822⟩,⟨true,48673259⟩⟩,
        ⟨⟨false,5154125⟩,⟨false,5181177⟩⟩, ⟨⟨true,555787⟩,⟨true,552155⟩⟩,
        ⟨⟨false,59691⟩,⟨false,60376⟩⟩, ⟨⟨true,6716⟩,⟨true,6386⟩⟩,
        ⟨⟨false,608⟩,⟨false,902⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6239341771797⟩,⟨false,6241624060678⟩⟩,
        ⟨⟨true,494323164689⟩,⟨true,493690248188⟩⟩,
        ⟨⟨false,46996888631⟩,⟨false,47089910581⟩⟩, ⟨⟨true,4620157485⟩,⟨true,4607536665⟩⟩,
        ⟨⟨false,470588403⟩,⟨false,472241938⟩⟩, ⟨⟨true,49163166⟩,⟨true,48950524⟩⟩,
        ⟨⟨false,5184143⟩,⟨false,5211345⟩⟩, ⟨⟨true,559086⟩,⟨true,555434⟩⟩,
        ⟨⟨false,60046⟩,⟨false,60739⟩⟩, ⟨⟨true,6757⟩,⟨true,6424⟩⟩,
        ⟨⟨false,610⟩,⟨false,908⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6278746613340⟩,⟨false,6281045817747⟩⟩, [
        ⟨⟨false,6255172246956⟩,⟨false,6257483503962⟩⟩,
        ⟨⟨true,489166347050⟩,⟨true,488531294201⟩⟩,
        ⟨⟨false,46972397076⟩,⟨false,47065538386⟩⟩, ⟨⟨true,4579947267⟩,⟨true,4567334683⟩⟩,
        ⟨⟨false,469192415⟩,⟨false,470842384⟩⟩, ⟨⟨true,48793374⟩,⟨true,48581381⟩⟩,
        ⟨⟨false,5161214⟩,⟨false,5188346⟩⟩, ⟨⟨true,555250⟩,⟨true,551568⟩⟩,
        ⟨⟨false,59711⟩,⟨false,60444⟩⟩, ⟨⟨true,6732⟩,⟨true,6354⟩⟩,
        ⟨⟨false,592⟩,⟨false,934⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6278746613340⟩,⟨false,6281045817747⟩⟩,
        ⟨⟨true,491459683025⟩,⟨true,490823791768⟩⟩,
        ⟨⟨false,47207911357⟩,⟨false,47301337302⟩⟩, ⟨⟨true,4604385551⟩,⟨true,4591722348⟩⟩,
        ⟨⟨false,471783493⟩,⟨false,473441110⟩⟩, ⟨⟨true,49071435⟩,⟨true,48858362⟩⟩,
        ⟨⟨false,5191250⟩,⟨false,5218536⟩⟩, ⟨⟨true,558547⟩,⟨true,554847⟩⟩,
        ⟨⟨false,60066⟩,⟨false,60807⟩⟩, ⟨⟨true,6773⟩,⟨true,6392⟩⟩,
        ⟨⟨false,594⟩,⟨false,940⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6295696996016⟩,⟨false,6298005299590⟩⟩, [
        ⟨⟨false,6272031589095⟩,⟨false,6274352022164⟩⟩,
        ⟨⟨true,487423861547⟩,⟨true,486787171452⟩⟩,
        ⟨⟨false,47153763931⟩,⟨false,47247173064⟩⟩, ⟨⟨true,4560934974⟩,⟨true,4548282725⟩⟩,
        ⟨⟨false,471199703⟩,⟨false,472855002⟩⟩, ⟨⟨true,48579962⟩,⟨true,48367268⟩⟩,
        ⟨⟨false,5184041⟩,⟨false,5211300⟩⟩, ⟨⟨true,552809⟩,⟨true,549073⟩⟩,
        ⟨⟨false,59958⟩,⟨false,60739⟩⟩, ⟨⟨true,6728⟩,⟨true,6302⟩⟩,
        ⟨⟨false,576⟩,⟨false,966⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6295696996016⟩,⟨false,6298005299590⟩⟩,
        ⟨⟨true,489707653058⟩,⟨true,489070127823⟩⟩,
        ⟨⟨false,47390285862⟩,⟨false,47483980013⟩⟩, ⟨⟨true,4585266116⟩,⟨true,4572563154⟩⟩,
        ⟨⟨false,473802249⟩,⟨false,475465212⟩⟩, ⟨⟨true,48856787⟩,⟨true,48643010⟩⟩,
        ⟨⟨false,5214209⟩,⟨false,5241627⟩⟩, ⟨⟨true,556096⟩,⟨true,552335⟩⟩,
        ⟨⟨false,60313⟩,⟨false,61102⟩⟩, ⟨⟨true,6769⟩,⟨true,6340⟩⟩,
        ⟨⟨false,578⟩,⟨false,972⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,317166815705⟩,⟨true,306594588514⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,317166815705⟩,⟨true,306594588514⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z37B0
