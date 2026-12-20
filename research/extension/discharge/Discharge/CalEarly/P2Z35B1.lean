import Discharge.CalEarly.P2Z35D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z35B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z35D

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

private def midA : Iv := ⟨⟨false,14684646325806⟩,⟨false,14686725167928⟩⟩
private def halfA : Iv := ⟨⟨false,3796531884913⟩,⟨false,3796579751405⟩⟩
private def midB : Iv := ⟨⟨false,22490242590811⟩,⟨false,22492437360703⟩⟩
private def halfB : Iv := ⟨⟨false,4009064380087⟩,⟨false,4009132441376⟩⟩
private def midDiff : Iv := ⟨⟨true,7805712192778⟩,⟨true,7805596265002⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887588776633⟩,⟨true,3887529111621⟩⟩,
    ⟨⟨false,129403346366⟩,⟨false,129403774522⟩⟩, ⟨⟨false,818372729⟩,⟨false,818470750⟩⟩,
    ⟨⟨true,15719871⟩,⟨true,15718845⟩⟩, ⟨⟨true,773387⟩,⟨true,773318⟩⟩,
    ⟨⟨false,14994⟩,⟨false,15000⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887527888713⟩,⟨false,3887590032021⟩⟩,
    ⟨⟨false,131960062262⟩,⟨false,131961056371⟩⟩, ⟨⟨false,1171074424⟩,⟨false,1171172242⟩⟩,
    ⟨⟨true,13623977⟩,⟨true,13623842⟩⟩, ⟨⟨true,1039558⟩,⟨true,1039460⟩⟩,
    ⟨⟨false,10963⟩,⟨false,10968⟩⟩, ⟨⟨false,1343⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1154978498253⟩,⟨false,1155305649932⟩⟩, [
        ⟨⟨false,1148773167571⟩,⟨false,1149103983726⟩⟩,
        ⟨⟨true,118903923040⟩,⟨true,118799034332⟩⟩,
        ⟨⟨false,12363382642⟩,⟨false,12382205014⟩⟩, ⟨⟨true,1297435141⟩,⟨true,1294578666⟩⟩,
        ⟨⟨false,136361336⟩,⟨false,136761601⟩⟩, ⟨⟨true,14498596⟩,⟨true,14444991⟩⟩,
        ⟨⟨false,1538457⟩,⟨false,1545459⟩⟩, ⟨⟨true,165600⟩,⟨true,164682⟩⟩,
        ⟨⟨false,17698⟩,⟨false,17846⟩⟩, ⟨⟨true,1952⟩,⟨true,1892⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1154978498253⟩,⟨false,1155305649932⟩⟩,
        ⟨⟨true,119553770448⟩,⟨true,119448818140⟩⟩,
        ⟨⟨false,12431828091⟩,⟨false,12450707173⟩⟩, ⟨⟨true,1304697524⟩,⟨true,1301829432⟩⟩,
        ⟨⟨false,137133603⟩,⟨false,137535740⟩⟩, ⟨⟨true,14581544⟩,⟨true,14527666⟩⟩,
        ⟨⟨false,1547352⟩,⟨false,1554387⟩⟩, ⟨⟨true,166566⟩,⟨true,165642⟩⟩,
        ⟨⟨false,17802⟩,⟨false,17950⟩⟩, ⟨⟨true,1963⟩,⟨true,1904⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1952104077875⟩,⟨false,1952606289847⟩⟩, [
        ⟨⟨false,1943650609758⟩,⟨false,1944158598052⟩⟩,
        ⟨⟨true,178297069921⟩,⟨true,178129650654⟩⟩,
        ⟨⟨false,16846498688⟩,⟨false,16874132958⟩⟩, ⟨⟨true,1641162817⟩,⟨true,1637293108⟩⟩,
        ⟨⟨false,162847396⟩,⟨false,163354326⟩⟩, ⟨⟨true,16577011⟩,⟨true,16512673⟩⟩,
        ⟨⟨false,1701364⟩,⟨false,1709440⟩⟩, ⟨⟨true,178659⟩,⟨true,177612⟩⟩,
        ⟨⟨false,18712⟩,⟨false,18916⟩⟩, ⟨⟨true,2061⟩,⟨true,1952⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1952104077875⟩,⟨false,1952606289847⟩⟩,
        ⟨⟨true,179118792904⟩,⟨true,178951298525⟩⟩,
        ⟨⟨false,16928226669⟩,⟨false,16955932851⟩⟩, ⟨⟨true,1649464539⟩,⟨true,1645580829⟩⟩,
        ⟨⟨false,163701372⟩,⟨false,164210462⟩⟩, ⟨⟨true,16666484⟩,⟨true,16601841⟩⟩,
        ⟨⟨false,1710778⟩,⟨false,1718891⟩⟩, ⟨⟨true,179671⟩,⟨true,178614⟩⟩,
        ⟨⟨false,18819⟩,⟨false,19023⟩⟩, ⟨⟨true,2072⟩,⟨true,1964⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2486134698534⟩,⟨false,2486720519866⟩⟩, [
        ⟨⟨false,2477104643852⟩,⟨false,2477697150064⟩⟩,
        ⟨⟨true,202697667121⟩,⟨true,202492984318⟩⟩,
        ⟨⟨false,17996294733⟩,⟨false,18027470398⟩⟩, ⟨⟨true,1697285735⟩,⟨true,1693148051⟩⟩,
        ⟨⟨false,165628837⟩,⟨false,166154382⟩⟩, ⟨⟨true,16719690⟩,⟨true,16654092⟩⟩,
        ⟨⟨false,1708664⟩,⟨false,1716857⟩⟩, ⟨⟨true,179072⟩,⟨true,177972⟩⟩,
        ⟨⟨false,18712⟩,⟨false,18964⟩⟩, ⟨⟨true,2093⟩,⟨true,1936⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2486134698534⟩,⟨false,2486720519866⟩⟩,
        ⟨⟨true,203547405354⟩,⟨true,203342641316⟩⟩,
        ⟨⟨false,18079417511⟩,⟨false,18110668075⟩⟩, ⟨⟨true,1705658680⟩,⟨true,1701506696⟩⟩,
        ⟨⟨false,166486487⟩,⟨false,167014212⟩⟩, ⟨⟨true,16809361⟩,⟨true,16743451⟩⟩,
        ⟨⟨false,1718087⟩,⟨false,1726319⟩⟩, ⟨⟨true,180084⟩,⟨true,178976⟩⟩,
        ⟨⟨false,18819⟩,⟨false,19071⟩⟩, ⟨⟨true,2104⟩,⟨true,1948⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2833424558338⟩,⟨false,2834043059116⟩⟩, [
        ⟨⟨false,2824334651615⟩,⟨false,2824960003827⟩⟩,
        ⟨⟨true,208451946958⟩,⟨true,208224779840⟩⟩,
        ⟨⟨false,18115345857⟩,⟨false,18147460752⟩⟩, ⟨⟨true,1700058446⟩,⟨true,1695887239⟩⟩,
        ⟨⟨false,165695511⟩,⟨false,166222251⟩⟩, ⟨⟨true,16721433⟩,⟨true,16655758⟩⟩,
        ⟨⟨false,1708687⟩,⟨false,1716929⟩⟩, ⟨⟨true,179104⟩,⟨true,177956⟩⟩,
        ⟨⟨false,18696⟩,⟨false,18996⟩⟩, ⟨⟨true,2125⟩,⟨true,1920⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2833424558338⟩,⟨false,2834043059116⟩⟩,
        ⟨⟨true,209303064856⟩,⟨true,209075813531⟩⟩,
        ⟨⟨false,18198502153⟩,⟨false,18230692195⟩⟩, ⟨⟨true,1708432248⟩,⟨true,1704246730⟩⟩,
        ⟨⟨false,166553186⟩,⟨false,167082103⟩⟩, ⟨⟨true,16811105⟩,⟨true,16745117⟩⟩,
        ⟨⟨false,1718110⟩,⟨false,1726391⟩⟩, ⟨⟨true,180116⟩,⟨true,178960⟩⟩,
        ⟨⟨false,18803⟩,⟨false,19103⟩⟩, ⟨⟨true,2136⟩,⟨true,1932⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3052649659803⟩,⟨false,3053289616407⟩⟩, [
        ⟨⟨false,3043533863570⟩,⟨false,3044180788720⟩⟩,
        ⟨⟨true,205650105730⟩,⟨true,205409024221⟩⟩,
        ⟨⟨false,18166805853⟩,⟨false,18199312363⟩⟩, ⟨⟨true,1698979167⟩,⟨true,1694795386⟩⟩,
        ⟨⟨false,165719820⟩,⟨false,166247001⟩⟩, ⟨⟨true,16720879⟩,⟨true,16655149⟩⟩,
        ⟨⟨false,1708681⟩,⟨false,1716972⟩⟩, ⟨⟨true,179120⟩,⟨true,177924⟩⟩,
        ⟨⟨false,18680⟩,⟨false,19028⟩⟩, ⟨⟨true,2141⟩,⟨true,1888⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3052649659803⟩,⟨false,3053289616407⟩⟩,
        ⟨⟨true,206500679146⟩,⟨true,206259516696⟩⟩,
        ⟨⟨false,18249974386⟩,⟨false,18282556103⟩⟩, ⟨⟨true,1707352680⟩,⟨true,1703154585⟩⟩,
        ⟨⟨false,166577502⟩,⟨false,167106861⟩⟩, ⟨⟨true,16810551⟩,⟨true,16744508⟩⟩,
        ⟨⟨false,1718104⟩,⟨false,1726434⟩⟩, ⟨⟨true,180132⟩,⟨true,178928⟩⟩,
        ⟨⟨false,18787⟩,⟨false,19135⟩⟩, ⟨⟨true,2152⟩,⟨true,1900⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3186975071406⟩,⟨false,3187639104801⟩⟩, [
        ⟨⟨false,3177733858247⟩,⟨false,3178405166556⟩⟩,
        ⟨⟨true,199970830686⟩,⟨true,199720880392⟩⟩,
        ⟨⟨false,18416861865⟩,⟨false,18450041392⟩⟩, ⟨⟨true,1687562803⟩,⟨true,1683332504⟩⟩,
        ⟨⟨false,166258018⟩,⟨false,166788339⟩⟩, ⟨⟨true,16694812⟩,⟨true,16628848⟩⟩,
        ⟨⟨false,1709954⟩,⟨false,1718301⟩⟩, ⟨⟨true,179078⟩,⟨true,177834⟩⟩,
        ⟨⟨false,18664⟩,⟨false,19060⟩⟩, ⟨⟨true,2157⟩,⟨true,1856⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3186975071406⟩,⟨false,3187639104801⟩⟩,
        ⟨⟨true,200815676973⟩,⟨true,200565653844⟩⟩,
        ⟨⟨false,18500300518⟩,⟨false,18533555105⟩⟩, ⟨⟨true,1695923234⟩,⟨true,1691678583⟩⟩,
        ⟨⟨false,167116347⟩,⟨false,167648848⟩⟩, ⟨⟨true,16784450⟩,⟨true,16718173⟩⟩,
        ⟨⟨false,1719379⟩,⟨false,1727765⟩⟩, ⟨⟨true,180090⟩,⟨true,178838⟩⟩,
        ⟨⟨false,18771⟩,⟨false,19167⟩⟩, ⟨⟨true,2168⟩,⟨true,1868⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3266868730556⟩,⟨false,3267553693903⟩⟩, [
        ⟨⟨false,3257417249072⟩,⟨false,3258109783648⟩⟩,
        ⟨⟨true,194230840771⟩,⟨true,193975115386⟩⟩,
        ⟨⟨false,18836144029⟩,⟨false,18870072015⟩⟩, ⟨⟨true,1656512451⟩,⟨true,1652205579⟩⟩,
        ⟨⟨false,168587831⟩,⟨false,169125932⟩⟩, ⟨⟨true,16517816⟩,⟨true,16451054⟩⟩,
        ⟨⟨false,1723545⟩,⟨false,1732001⟩⟩, ⟨⟨true,178044⟩,⟨true,176747⟩⟩,
        ⟨⟨false,18723⟩,⟨false,19168⟩⟩, ⟨⟨true,2172⟩,⟨true,1823⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3266868730556⟩,⟨false,3267553693903⟩⟩,
        ⟨⟨true,195060116229⟩,⟨true,194804326656⟩⟩,
        ⟨⟨false,18920751243⟩,⟨false,18954754281⟩⟩, ⟨⟨true,1664784080⟩,⟨true,1660462796⟩⟩,
        ⟨⟨false,169452989⟩,⟨false,169993281⟩⟩, ⟨⟨true,16606924⟩,⟨true,16539845⟩⟩,
        ⟨⟨false,1733010⟩,⟨false,1741503⟩⟩, ⟨⟨true,179054⟩,⟨true,177748⟩⟩,
        ⟨⟨false,18831⟩,⟨false,19275⟩⟩, ⟨⟨true,2183⟩,⟨true,1835⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3312995456295⟩,⟨false,3313696382467⟩⟩, [
        ⟨⟨false,3303303044924⟩,⟨false,3304011754084⟩⟩,
        ⟨⟨true,189554056504⟩,⟨true,189294529849⟩⟩,
        ⟨⟨false,19316160988⟩,⟨false,19350761046⟩⟩, ⟨⟨true,1606895256⟩,⟨true,1602492577⟩⟩,
        ⟨⟨false,173752349⟩,⟨false,174303002⟩⟩, ⟨⟨true,15976638⟩,⟨true,15908195⟩⟩,
        ⟨⟨false,1780619⟩,⟨false,1789315⟩⟩, ⟨⟨true,172007⟩,⟨true,170638⟩⟩,
        ⟨⟨false,19346⟩,⟨false,19843⟩⟩, ⟨⟨true,2125⟩,⟨true,1728⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3312995456295⟩,⟨false,3313696382467⟩⟩,
        ⟨⟨true,190358428563⟩,⟨true,190098843682⟩⟩,
        ⟨⟨false,19403360439⟩,⟨false,19438036192⟩⟩, ⟨⟨true,1614895203⟩,⟨true,1610477934⟩⟩,
        ⟨⟨false,174646168⟩,⟨false,175199045⟩⟩, ⟨⟨true,16062703⟩,⟨true,15993935⟩⟩,
        ⟨⟨false,1790406⟩,⟨false,1799142⟩⟩, ⟨⟨true,172983⟩,⟨true,171604⟩⟩,
        ⟨⟨false,19459⟩,⟨false,19954⟩⟩, ⟨⟨true,2136⟩,⟨true,1740⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3096634342863⟩,⟨false,3097948377511⟩⟩, [
        ⟨⟨false,3079202038630⟩,⟨false,3080522863545⟩⟩,
        ⟨⟨true,326362261893⟩,⟨true,326007711772⟩⟩,
        ⟨⟨false,34726145803⟩,⟨false,34788318248⟩⟩, ⟨⟨true,3730198050⟩,⟨true,3720756403⟩⟩,
        ⟨⟨false,400909099⟩,⟨false,402243913⟩⟩, ⟨⟨true,43610470⟩,⟨true,43429500⟩⟩,
        ⟨⟨false,4728511⟩,⟨false,4752421⟩⟩, ⟨⟨true,520408⟩,⟨true,517284⟩⟩,
        ⟨⟨false,56830⟩,⟨false,57259⟩⟩, ⟨⟨true,6342⟩,⟨true,6256⟩⟩,
        ⟨⟨false,671⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3096634342863⟩,⟨false,3097948377511⟩⟩,
        ⟨⟨true,328230784853⟩,⟨true,327875565989⟩⟩,
        ⟨⟨false,34927412154⟩,⟨false,34989815601⟩⟩, ⟨⟨true,3752044595⟩,⟨true,3742559770⟩⟩,
        ⟨⟨false,403283090⟩,⟨false,404624673⟩⟩, ⟨⟨true,43871177⟩,⟨true,43689220⟩⟩,
        ⟨⟨false,4757052⟩,⟨false,4781098⟩⟩, ⟨⟨true,523578⟩,⟨true,520435⟩⟩,
        ⟨⟨false,57177⟩,⟨false,57611⟩⟩, ⟨⟨true,6381⟩,⟨true,6293⟩⟩,
        ⟨⟨false,676⟩,⟨false,730⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4722377173021⟩,⟨false,4724265670675⟩⟩, [
        ⟨⟨false,4700096660639⟩,⟨false,4701995408574⟩⟩,
        ⟨⟨true,450965136366⟩,⟨true,450452338904⟩⟩,
        ⟨⟨false,44393039051⟩,⟨false,44477117090⟩⟩, ⟨⟨true,4491983721⟩,⟨true,4480006822⟩⟩,
        ⟨⟨false,461155853⟩,⟨false,462761274⟩⟩, ⟨⟨true,48464001⟩,⟨true,48255384⟩⟩,
        ⟨⟨false,5118401⟩,⟨false,5145088⟩⟩, ⟨⟨true,552441⟩,⟨true,549016⟩⟩,
        ⟨⟨false,59416⟩,⟨false,59907⟩⟩, ⟨⟨true,6583⟩,⟨true,6446⟩⟩,
        ⟨⟨false,667⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4722377173021⟩,⟨false,4724265670675⟩⟩,
        ⟨⟨true,453214593564⟩,⟨true,452700987654⟩⟩,
        ⟨⟨false,44624522405⟩,⟨false,44708877354⟩⟩, ⟨⟨true,4516257429⟩,⟨true,4504230706⟩⟩,
        ⟨⟨false,463725417⟩,⟨false,465338394⟩⟩, ⟨⟨true,48740726⟩,⟨true,48531024⟩⟩,
        ⟨⟨false,5148251⟩,⟨false,5175077⟩⟩, ⟨⟨true,555720⟩,⟨true,552275⟩⟩,
        ⟨⟨false,59769⟩,⟨false,60267⟩⟩, ⟨⟨true,6623⟩,⟨true,6484⟩⟩,
        ⟨⟨false,672⟩,⟨false,775⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5548068055301⟩,⟨false,5550190307231⟩⟩, [
        ⟨⟨false,5524829002918⟩,⟨false,5526962738374⟩⟩,
        ⟨⟨true,490127973055⟩,⟨true,489545586195⟩⟩,
        ⟨⟨false,46304352122⟩,⟨false,46395021258⟩⟩, ⟨⟨true,4588490196⟩,⟨true,4576006204⟩⟩,
        ⟨⟨false,466089392⟩,⟨false,467730775⟩⟩, ⟨⟨true,48724921⟩,⟨true,48513820⟩⟩,
        ⟨⟨false,5132141⟩,⟨false,5159026⟩⟩, ⟨⟨true,553217⟩,⟨true,549736⟩⟩,
        ⟨⟨false,59436⟩,⟨false,59975⟩⟩, ⟨⟨true,6615⟩,⟨true,6430⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5548068055301⟩,⟨false,5550190307231⟩⟩,
        ⟨⟨true,492425603582⟩,⟨true,491842379356⟩⟩,
        ⟨⟨false,46538309717⟩,⟨false,46629262248⟩⟩, ⟨⟨true,4612894144⟩,⟨true,4600359711⟩⟩,
        ⟨⟨false,468665853⟩,⟨false,470314848⟩⟩, ⟨⟨true,49002019⟩,⟨true,48789832⟩⟩,
        ⟨⟨false,5162011⟩,⟨false,5189035⟩⟩, ⟨⟨true,556496⟩,⟨true,552996⟩⟩,
        ⟨⟨false,59789⟩,⟨false,60335⟩⟩, ⟨⟨true,6655⟩,⟨true,6468⟩⟩,
        ⟨⟨false,656⟩,⟨false,807⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5953751013044⟩,⟨false,5955959912498⟩⟩, [
        ⟨⟨false,5930433044650⟩,⟨false,5932653613198⟩⟩,
        ⟨⟨true,497359944336⟩,⟨true,496747022761⟩⟩,
        ⟨⟨false,46461316396⟩,⟨false,46553302172⟩⟩, ⟨⟨true,4592295351⟩,⟨true,4579762622⟩⟩,
        ⟨⟨false,466184100⟩,⟨false,467827254⟩⟩, ⟨⟨true,48727473⟩,⟨true,48516274⟩⟩,
        ⟨⟨false,5132188⟩,⟨false,5159121⟩⟩, ⟨⟨true,553249⟩,⟨true,549720⟩⟩,
        ⟨⟨false,59420⟩,⟨false,60007⟩⟩, ⟨⟨true,6647⟩,⟨true,6414⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5953751013044⟩,⟨false,5955959912498⟩⟩,
        ⟨⟨true,499659468110⟩,⟨true,499045704066⟩⟩,
        ⟨⟨false,46695321603⟩,⟨false,46787591156⟩⟩, ⟨⟨true,4616700559⟩,⟨true,4604117374⟩⟩,
        ⟨⟨false,468760592⟩,⟨false,470411360⟩⟩, ⟨⟨true,49004571⟩,⟨true,48792286⟩⟩,
        ⟨⟨false,5162058⟩,⟨false,5189130⟩⟩, ⟨⟨true,556528⟩,⟨true,552980⟩⟩,
        ⟨⟨false,59773⟩,⟨false,60367⟩⟩, ⟨⟨true,6687⟩,⟨true,6452⟩⟩,
        ⟨⟨false,640⟩,⟨false,839⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6146567114489⟩,⟨false,6148818394959⟩⟩, [
        ⟨⟨false,6123227862726⟩,⟨false,6125490923684⟩⟩,
        ⟨⟨true,495029110170⟩,⟨true,494402567735⟩⟩,
        ⟨⟨false,46503599206⟩,⟨false,46595920048⟩⟩, ⟨⟨true,4591411474⟩,⟨true,4578868296⟩⟩,
        ⟨⟨false,466204042⟩,⟨false,467847569⟩⟩, ⟨⟨true,48727021⟩,⟨true,48515768⟩⟩,
        ⟨⟨false,5132180⟩,⟨false,5159161⟩⟩, ⟨⟨true,553266⟩,⟨true,549689⟩⟩,
        ⟨⟨false,59404⟩,⟨false,60039⟩⟩, ⟨⟨true,6664⟩,⟨true,6383⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6146567114489⟩,⟨false,6148818394959⟩⟩,
        ⟨⟨true,497328188039⟩,⟨true,496700805733⟩⟩,
        ⟨⟨false,46737614479⟩,⟨false,46830219095⟩⟩, ⟨⟨true,4615816447⟩,⟨true,4603222809⟩⟩,
        ⟨⟨false,468780540⟩,⟨false,470431681⟩⟩, ⟨⟨true,49004119⟩,⟨true,48791780⟩⟩,
        ⟨⟨false,5162050⟩,⟨false,5189170⟩⟩, ⟨⟨true,556545⟩,⟨true,552949⟩⟩,
        ⟨⟨false,59757⟩,⟨false,60399⟩⟩, ⟨⟨true,6704⟩,⟨true,6421⟩⟩,
        ⟨⟨false,624⟩,⟨false,871⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6235217835226⟩,⟨false,6237497795185⟩⟩, [
        ⟨⟨false,6211795882327⟩,⟨false,6214087844963⟩⟩,
        ⟨⟨true,491285049504⟩,⟨true,490652246676⟩⟩,
        ⟨⟨false,46668444497⟩,⟨false,46761255959⟩⟩, ⟨⟨true,4583871118⟩,⟨true,4571296686⟩⟩,
        ⟨⟨false,466560877⟩,⟨false,468206498⟩⟩, ⟨⟨true,48709641⟩,⟨true,48498223⟩⟩,
        ⟨⟨false,5133025⟩,⟨false,5160062⟩⟩, ⟨⟨true,553244⟩,⟨true,549619⟩⟩,
        ⟨⟨false,59388⟩,⟨false,60071⟩⟩, ⟨⟨true,6680⟩,⟨true,6351⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6235217835226⟩,⟨false,6237497795185⟩⟩,
        ⟨⟨true,493580344846⟩,⟨true,492946706865⟩⟩,
        ⟨⟨false,46902638865⟩,⟨false,46995734010⟩⟩, ⟨⟨true,4608267357⟩,⟨true,4595642459⟩⟩,
        ⟨⟨false,469137814⟩,⟨false,470791047⟩⟩, ⟨⟨true,48986716⟩,⟨true,48774211⟩⟩,
        ⟨⟨false,5162898⟩,⟨false,5190072⟩⟩, ⟨⟨true,556523⟩,⟨true,552879⟩⟩,
        ⟨⟨false,59741⟩,⟨false,60431⟩⟩, ⟨⟨true,6720⟩,⟨true,6389⟩⟩,
        ⟨⟨false,608⟩,⟨false,903⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6274647613979⟩,⟨false,6276944494386⟩⟩, [
        ⟨⟨false,6251119901268⟩,⟨false,6253428939641⟩⟩,
        ⟨⟨true,488425564847⟩,⟨true,487789771837⟩⟩,
        ⟨⟨false,46879306297⟩,⟨false,46972523474⟩⟩, ⟨⟨true,4568101538⟩,⟨true,4555484528⟩⟩,
        ⟨⟨false,467756502⟩,⟨false,469406226⟩⟩, ⟨⟨true,48617816⟩,⟨true,48405966⟩⟩,
        ⟨⟨false,5140146⟩,⟨false,5167264⟩⟩, ⟨⟨true,552705⟩,⟨true,549032⟩⟩,
        ⟨⟨false,59408⟩,⟨false,60139⟩⟩, ⟨⟨true,6696⟩,⟨true,6319⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6274647613979⟩,⟨false,6276944494386⟩⟩,
        ⟨⟨true,490712950987⟩,⟨true,490076327336⟩⟩,
        ⟨⟨false,47114100342⟩,⟨false,47207601311⟩⟩, ⟨⟨true,4592451700⟩,⟨true,4579784191⟩⟩,
        ⟨⟨false,470337022⟩,⟨false,471994362⟩⟩, ⟨⟨true,48894611⟩,⟨true,48681672⟩⟩,
        ⟨⟨false,5170042⟩,⟨false,5197296⟩⟩, ⟨⟨true,555984⟩,⟨true,552288⟩⟩,
        ⟨⟨false,59761⟩,⟨false,60499⟩⟩, ⟨⟨true,6736⟩,⟨true,6357⟩⟩,
        ⟨⟨false,592⟩,⟨false,935⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6291613220991⟩,⟨false,6293919206105⟩⟩, [
        ⟨⟨false,6267994294139⟩,⟨false,6270312514593⟩⟩,
        ⟨⟨true,486680639589⟩,⟨true,486043203777⟩⟩,
        ⟨⟨false,47061017841⟩,⟨false,47154504009⟩⟩, ⟨⟨true,4549043739⟩,⟨true,4536386863⟩⟩,
        ⟨⟨false,469769569⟩,⟨false,471424652⟩⟩, ⟨⟨true,48403686⟩,⟨true,48191132⟩⟩,
        ⟨⟨false,5163059⟩,⟨false,5190308⟩⟩, ⟨⟨true,550256⟩,⟨true,546523⟩⟩,
        ⟨⟨false,59655⟩,⟨false,60434⟩⟩, ⟨⟨true,6692⟩,⟨true,6267⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6291613220991⟩,⟨false,6293919206105⟩⟩,
        ⟨⟨true,488958458356⟩,⟨true,488320195203⟩⟩,
        ⟨⟨false,47296822443⟩,⟨false,47390592789⟩⟩, ⟨⟨true,4573286398⟩,⟨true,4560578928⟩⟩,
        ⟨⟨false,472361605⟩,⟨false,474024320⟩⟩, ⟨⟨true,48679238⟩,⟨true,48465592⟩⟩,
        ⟨⟨false,5193092⟩,⟨false,5220474⟩⟩, ⟨⟨true,553520⟩,⟨true,549768⟩⟩,
        ⟨⟨false,60008⟩,⟨false,60794⟩⟩, ⟨⟨true,6732⟩,⟨true,6305⟩⟩,
        ⟨⟨false,576⟩,⟨false,967⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,348883497275⟩,⟨true,338311270085⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,348883497275⟩,⟨true,338311270085⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z35B1
