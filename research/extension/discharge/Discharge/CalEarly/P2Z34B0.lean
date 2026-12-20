import Discharge.CalEarly.P2Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z34B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z34D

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

private def midA : Iv := ⟨⟨false,14678414921846⟩,⟨false,14680493841579⟩⟩
private def halfA : Iv := ⟨⟨false,3796389502647⟩,⟨false,3796437387581⟩⟩
private def midB : Iv := ⟨⟨false,22483665575595⟩,⟨false,22485860456010⟩⟩
private def halfB : Iv := ⟨⟨false,4008861151098⟩,⟨false,4008929226855⟩⟩
private def midDiff : Iv := ⟨⟨true,7805366614433⟩,⟨true,7805250653748⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887409768655⟩,⟨true,3887350086704⟩⟩,
    ⟨⟨false,129402089930⟩,⟨false,129402518511⟩⟩, ⟨⟨false,818078681⟩,⟨false,818176708⟩⟩,
    ⟨⟨true,15722927⟩,⟨true,15721901⟩⟩, ⟨⟨true,773195⟩,⟨true,773128⟩⟩,
    ⟨⟨false,14999⟩,⟨false,15005⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887348783289⟩,⟨false,3887411104554⟩⟩,
    ⟨⟨false,131957110498⟩,⟨false,131958105071⟩⟩, ⟨⟨false,1170781472⟩,⟨false,1170879297⟩⟩,
    ⟨⟨true,13624361⟩,⟨true,13624226⟩⟩, ⟨⟨true,1039281⟩,⟨true,1039181⟩⟩,
    ⟨⟨false,10966⟩,⟨false,10970⟩⟩, ⟨⟨false,1343⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1154126812829⟩,⟨false,1154453665877⟩⟩, [
        ⟨⟨false,1147932660529⟩,⟨false,1148263176759⟩⟩,
        ⟨⟨true,118753071594⟩,⟨true,118648270428⟩⟩,
        ⟨⟨false,12341136052⟩,⟨false,12359935168⟩⟩, ⟨⟨true,1294423023⟩,⟨true,1291571403⟩⟩,
        ⟨⟨false,135974046⟩,⟨false,136373435⟩⟩, ⟨⟨true,14450040⟩,⟨true,14396581⟩⟩,
        ⟨⟨false,1532523⟩,⟨false,1539498⟩⟩, ⟨⟨true,164878⟩,⟨true,163962⟩⟩,
        ⟨⟨false,17615⟩,⟨false,17758⟩⟩, ⟨⟨true,1939⟩,⟨true,1880⟩⟩,
        ⟨⟨false,181⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1154126812829⟩,⟨false,1154453665877⟩⟩,
        ⟨⟨true,119401407896⟩,⟨true,119296543494⟩⟩,
        ⟨⟨false,12409386963⟩,⟨false,12428242643⟩⟩, ⟨⟨true,1301661058⟩,⟨true,1298797852⟩⟩,
        ⟨⟨false,136743331⟩,⟨false,137144589⟩⟩, ⟨⟨true,14532625⟩,⟨true,14478896⟩⟩,
        ⟨⟨false,1541376⟩,⟨false,1548388⟩⟩, ⟨⟨true,165841⟩,⟨true,164917⟩⟩,
        ⟨⟨false,17718⟩,⟨false,17863⟩⟩, ⟨⟨true,1952⟩,⟨true,1893⟩⟩,
        ⟨⟨false,184⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1950828454186⟩,⟨false,1951330231277⟩⟩, [
        ⟨⟨false,1942390653953⟩,⟨false,1942898204896⟩⟩,
        ⟨⟨true,178070750287⟩,⟨true,177903455437⟩⟩,
        ⟨⟨false,16815302041⟩,⟨false,16842902580⟩⟩, ⟨⟨true,1637222000⟩,⟨true,1633359014⟩⟩,
        ⟨⟨false,162370125⟩,⟨false,162875914⟩⟩, ⟨⟨true,16519990⟩,⟨true,16455834⟩⟩,
        ⟨⟨false,1694656⟩,⟨false,1702700⟩⟩, ⟨⟨true,177869⟩,⟨true,176820⟩⟩,
        ⟨⟨false,18624⟩,⟨false,18820⟩⟩, ⟨⟨true,2048⟩,⟨true,1939⟩⟩,
        ⟨⟨false,167⟩,⟨false,266⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1950828454186⟩,⟨false,1951330231277⟩⟩,
        ⟨⟨true,178890497180⟩,⟨true,178723127671⟩⟩,
        ⟨⟨false,16896790350⟩,⟨false,16924462618⟩⟩, ⟨⟨true,1645495139⟩,⟨true,1641618190⟩⟩,
        ⟨⟨false,163220733⟩,⟨false,163728675⟩⟩, ⟨⟨true,16609063⟩,⟨true,16544606⟩⟩,
        ⟨⟨false,1704027⟩,⟨false,1712110⟩⟩, ⟨⟨true,178876⟩,⟨true,177819⟩⟩,
        ⟨⟨false,18728⟩,⟨false,18928⟩⟩, ⟨⟨true,2061⟩,⟨true,1952⟩⟩,
        ⟨⟨false,170⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2484686050509⟩,⟨false,2485271378518⟩⟩, [
        ⟨⟨false,2475673200333⟩,⟨false,2476265209803⟩⟩,
        ⟨⟨true,202433961032⟩,⟨true,202229414682⟩⟩,
        ⟨⟨false,17962031508⟩,⟨false,17993168651⟩⟩, ⟨⟨true,1693135527⟩,⟨true,1689005204⟩⟩,
        ⟨⟨false,165138325⟩,⟨false,165662666⟩⟩, ⟨⟨true,16661852⟩,⟨true,16596438⟩⟩,
        ⟨⟨false,1701907⟩,⟨false,1710066⟩⟩, ⟨⟨true,178277⟩,⟨true,177178⟩⟩,
        ⟨⟨false,18624⟩,⟨false,18868⟩⟩, ⟨⟨true,2080⟩,⟨true,1923⟩⟩,
        ⟨⟨false,151⟩,⟨false,298⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2484686050509⟩,⟨false,2485271378518⟩⟩,
        ⟨⟨true,203281618532⟩,⟨true,203076991413⟩⟩,
        ⟨⟨false,18044907975⟩,⟨false,18076119828⟩⟩, ⟨⟨true,1701479476⟩,⟨true,1697334897⟩⟩,
        ⟨⟨false,165992577⟩,⟨false,166519094⟩⟩, ⟨⟨true,16751117⟩,⟨true,16685399⟩⟩,
        ⟨⟨false,1711287⟩,⟨false,1719484⟩⟩, ⟨⟨true,179286⟩,⟨true,178177⟩⟩,
        ⟨⟨false,18728⟩,⟨false,18976⟩⟩, ⟨⟨true,2093⟩,⟨true,1936⟩⟩,
        ⟨⟨false,154⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2831936356728⟩,⟨false,2832554338469⟩⟩, [
        ⟨⟨false,2822863978182⟩,⟨false,2823488807182⟩⟩,
        ⟨⟨true,208168430678⟩,⟨true,207941400841⟩⟩,
        ⟨⟨false,18080437444⟩,⟨false,18112511343⟩⟩, ⟨⟨true,1695888122⟩,⟨true,1691724431⟩⟩,
        ⟨⟨false,165204392⟩,⟨false,165729917⟩⟩, ⟨⟨true,16663577⟩,⟨true,16598085⟩⟩,
        ⟨⟨false,1701930⟩,⟨false,1710137⟩⟩, ⟨⟨true,178309⟩,⟨true,177162⟩⟩,
        ⟨⟨false,18608⟩,⟨false,18900⟩⟩, ⟨⟨true,2112⟩,⟨true,1907⟩⟩,
        ⟨⟨false,135⟩,⟨false,330⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2831936356728⟩,⟨false,2832554338469⟩⟩,
        ⟨⟨true,209017457821⟩,⟨true,208790344244⟩⟩,
        ⟨⟨false,18163347123⟩,⟨false,18195495978⟩⟩, ⟨⟨true,1704232921⟩,⟨true,1700054958⟩⟩,
        ⟨⟨false,166058665⟩,⟨false,166586366⟩⟩, ⟨⟨true,16752843⟩,⟨true,16687046⟩⟩,
        ⟨⟨false,1711310⟩,⟨false,1719555⟩⟩, ⟨⟨true,179318⟩,⟨true,178161⟩⟩,
        ⟨⟨false,18712⟩,⟨false,19008⟩⟩, ⟨⟨true,2125⟩,⟨true,1920⟩⟩,
        ⟨⟨false,138⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3051183047766⟩,⟨false,3051822473048⟩⟩, [
        ⟨⟨false,3042084622261⟩,⟨false,3042731012704⟩⟩,
        ⟨⟨true,205354278100⟩,⟨true,205113330230⟩⟩,
        ⟨⟨false,18132210847⟩,⟨false,18164677633⟩⟩, ⟨⟨true,1694800252⟩,⟨true,1690623920⟩⟩,
        ⟨⟨false,165228940⟩,⟨false,165754910⟩⟩, ⟨⟨true,16663016⟩,⟨true,16597468⟩⟩,
        ⟨⟨false,1701925⟩,⟨false,1710180⟩⟩, ⟨⟨true,178325⟩,⟨true,177130⟩⟩,
        ⟨⟨false,18592⟩,⟨false,18932⟩⟩, ⟨⟨true,2128⟩,⟨true,1875⟩⟩,
        ⟨⟨false,119⟩,⟨false,362⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3051183047766⟩,⟨false,3051822473048⟩⟩,
        ⟨⟨true,206202756435⟩,⟨true,205961728107⟩⟩,
        ⟨⟨false,18215132882⟩,⟨false,18247674688⟩⟩, ⟨⟨true,1703144758⟩,⟨true,1698954152⟩⟩,
        ⟨⟨false,166083220⟩,⟨false,166611369⟩⟩, ⟨⟨true,16752282⟩,⟨true,16686429⟩⟩,
        ⟨⟨false,1711305⟩,⟨false,1719598⟩⟩, ⟨⟨true,179334⟩,⟨true,178129⟩⟩,
        ⟨⟨false,18696⟩,⟨false,19040⟩⟩, ⟨⟨true,2141⟩,⟨true,1888⟩⟩,
        ⟨⟨false,122⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3185550520310⟩,⟨false,3186214020418⟩⟩, [
        ⟨⟨false,3176326327947⟩,⟨false,3176997100161⟩⟩,
        ⟨⟨true,199665912472⟩,⟨true,199416090899⟩⟩,
        ⟨⟨false,18382964839⟩,⟨false,18416105927⟩⟩, ⟨⟨true,1683339366⟩,⟨true,1679116385⟩⟩,
        ⟨⟨false,165769797⟩,⟨false,166298920⟩⟩, ⟨⟨true,16636793⟩,⟨true,16571010⟩⟩,
        ⟨⟨false,1703206⟩,⟨false,1711516⟩⟩, ⟨⟨true,178283⟩,⟨true,177040⟩⟩,
        ⟨⟨false,18576⟩,⟨false,18964⟩⟩, ⟨⟨true,2144⟩,⟨true,1843⟩⟩,
        ⟨⟨false,103⟩,⟨false,394⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3185550520310⟩,⟨false,3186214020418⟩⟩,
        ⟨⟨true,200508641352⟩,⟨true,200258747451⟩⟩,
        ⟨⟨false,18466158327⟩,⟨false,18499374289⟩⟩, ⟨⟨true,1691670709⟩,⟨true,1687433418⟩⟩,
        ⟨⟨false,166624731⟩,⟨false,167156034⟩⟩, ⟨⟨true,16726025⟩,⟨true,16659939⟩⟩,
        ⟨⟨false,1712588⟩,⟨false,1720936⟩⟩, ⟨⟨true,179292⟩,⟨true,178039⟩⟩,
        ⟨⟨false,18680⟩,⟨false,19072⟩⟩, ⟨⟨true,2157⟩,⟨true,1856⟩⟩,
        ⟨⟨false,106⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3265486526755⟩,⟨false,3266170961862⟩⟩, [
        ⟨⟨false,3256051643174⟩,⟨false,3256743647133⟩⟩,
        ⟨⟨true,193918584694⟩,⟨true,193662983230⟩⟩,
        ⟨⟨false,18803089782⟩,⟨false,18836980501⟩⟩, ⟨⟨true,1652204495⟩,⟨true,1647904765⟩⟩,
        ⟨⟨false,168107571⟩,⟨false,168644497⟩⟩, ⟨⟨true,16459072⟩,⟨true,16392487⟩⟩,
        ⟨⟨false,1716862⟩,⟨false,1725281⟩⟩, ⟨⟨true,177244⟩,⟨true,175947⟩⟩,
        ⟨⟨false,18636⟩,⟨false,19072⟩⟩, ⟨⟨true,2159⟩,⟨true,1810⟩⟩, ⟨⟨false,87⟩,⟨false,426⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3265486526755⟩,⟨false,3266170961862⟩⟩,
        ⟨⟨true,194745700342⟩,⟨true,194490035213⟩⟩,
        ⟨⟨false,18887455819⟩,⟨false,18921421413⟩⟩, ⟨⟨true,1660446672⟩,⟨true,1656132576⟩⟩,
        ⟨⟨false,168969361⟩,⟨false,169508481⟩⟩, ⟨⟨true,16547772⟩,⟨true,16480881⟩⟩,
        ⟨⟨false,1726284⟩,⟨false,1734744⟩⟩, ⟨⟨true,178248⟩,⟨true,176942⟩⟩,
        ⟨⟨false,18740⟩,⟨false,19180⟩⟩, ⟨⟨true,2172⟩,⟨true,1823⟩⟩, ⟨⟨false,90⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3311647812403⟩,⟨false,3312348218588⟩⟩, [
        ⟨⟨false,3301971566937⟩,⟨false,3302679754030⟩⟩,
        ⟨⟨true,189235857050⟩,⟨true,188976450185⟩⟩,
        ⟨⟨false,19283966276⟩,⟨false,19318530124⟩⟩, ⟨⟨true,1602473024⟩,⟨true,1598077284⟩⟩,
        ⟨⟨false,173286596⟩,⟨false,173836105⟩⟩, ⟨⟨true,15916101⟩,⟨true,15847832⟩⟩,
        ⟨⟨false,1774150⟩,⟨false,1782810⟩⟩, ⟨⟨true,171180⟩,⟨true,169815⟩⟩,
        ⟨⟨false,19263⟩,⟨false,19750⟩⟩, ⟨⟨true,2112⟩,⟨true,1715⟩⟩, ⟨⟨false,72⟩,⟨false,459⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3311647812403⟩,⟨false,3312348218588⟩⟩,
        ⟨⟨true,190038011886⟩,⟨true,189778547323⟩⟩,
        ⟨⟨false,19370931837⟩,⟨false,19405571203⟩⟩, ⟨⟨true,1610442618⟩,⟨true,1606032337⟩⟩,
        ⟨⟨false,174177153⟩,⟨false,174728893⟩⟩, ⟨⟨true,16001747⟩,⟨true,15933163⟩⟩,
        ⟨⟨false,1783900⟩,⟨false,1792601⟩⟩, ⟨⟨true,172149⟩,⟨true,170774⟩⟩,
        ⟨⟨false,19371⟩,⟨false,19862⟩⟩, ⟨⟨true,2125⟩,⟨true,1728⟩⟩, ⟨⟨false,75⟩,⟨false,461⟩⟩,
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
    ⟨true, ⟨⟨false,3093887324181⟩,⟨false,3095199861282⟩⟩, [
        ⟨⟨false,3076453681322⟩,⟨false,3077773058922⟩⟩,
        ⟨⟨true,326229575009⟩,⟨true,325874818289⟩⟩,
        ⟨⟨false,34728630377⟩,⟨false,34790883153⟩⟩, ⟨⟨true,3732244569⟩,⟨true,3722785715⟩⟩,
        ⟨⟨false,401315774⟩,⟨false,402653635⟩⟩, ⟨⟨true,43675193⟩,⟨true,43493727⟩⟩,
        ⟨⟨false,4737683⟩,⟨false,4761668⟩⟩, ⟨⟨true,521661⟩,⟨true,518523⟩⟩,
        ⟨⟨false,56990⟩,⟨false,57422⟩⟩, ⟨⟨true,6363⟩,⟨true,6273⟩⟩,
        ⟨⟨false,674⟩,⟨false,727⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3093887324181⟩,⟨false,3095199861282⟩⟩,
        ⟨⟨true,328099123522⟩,⟨true,327743701011⟩⟩,
        ⟨⟨false,34930101936⟩,⟨false,34992585805⟩⟩, ⟨⟨true,3754123540⟩,⟨true,3744621445⟩⟩,
        ⟨⟨false,403694378⟩,⟨false,405039029⟩⟩, ⟨⟨true,43936526⟩,⟨true,43754070⟩⟩,
        ⟨⟨false,4766306⟩,⟨false,4790426⟩⟩, ⟨⟨true,524839⟩,⟨true,521684⟩⟩,
        ⟨⟨false,57344⟩,⟨false,57775⟩⟩, ⟨⟨true,6403⟩,⟨true,6315⟩⟩,
        ⟨⟨false,677⟩,⟨false,732⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4718585893689⟩,⟨false,4720472340896⟩⟩, [
        ⟨⟨false,4696300683122⟩,⟨false,4698197451383⟩⟩,
        ⟨⟨true,450836161745⟩,⟨true,450322988005⟩⟩,
        ⟨⟨false,44402172303⟩,⟨false,44486371010⟩⟩, ⟨⟨true,4495048838⟩,⟨true,4483048490⟩⟩,
        ⟨⟨false,461681044⟩,⟨false,463290324⟩⟩, ⟨⟨true,48541331⟩,⟨true,48332111⟩⟩,
        ⟨⟨false,5128825⟩,⟨false,5155595⟩⟩, ⟨⟨true,553820⟩,⟨true,550376⟩⟩,
        ⟨⟨false,59585⟩,⟨false,60081⟩⟩, ⟨⟨true,6605⟩,⟨true,6464⟩⟩,
        ⟨⟨false,670⟩,⟨false,772⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4718585893689⟩,⟨false,4720472340896⟩⟩,
        ⟨⟨true,453087153414⟩,⟨true,452573174953⟩⟩,
        ⟨⟨false,44633920462⟩,⟨false,44718396215⟩⟩, ⟨⟨true,4519361272⟩,⟨true,4507311019⟩⟩,
        ⟨⟨false,464255846⟩,⟨false,465872711⟩⟩, ⟨⟨true,48818737⟩,⟨true,48608441⟩⟩,
        ⟨⟨false,5158758⟩,⟨false,5185675⟩⟩, ⟨⟨true,557104⟩,⟨true,553646⟩⟩,
        ⟨⟨false,59948⟩,⟨false,60443⟩⟩, ⟨⟨true,6646⟩,⟨true,6506⟩⟩,
        ⟨⟨false,673⟩,⟨false,777⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5543951332532⟩,⟨false,5546071343404⟩⟩, [
        ⟨⟨false,5520705904139⟩,⟨false,5522837476799⟩⟩,
        ⟨⟨true,490026768723⟩,⟨true,489443896003⟩⟩,
        ⟨⟨false,46316820617⟩,⟨false,46407627129⟩⟩, ⟨⟨true,4591819270⟩,⟨true,4579310105⟩⟩,
        ⟨⟨false,466632747⟩,⟨false,468278142⟩⟩, ⟨⟨true,48803451⟩,⟨true,48591739⟩⟩,
        ⟨⟨false,5142643⟩,⟨false,5169608⟩⟩, ⟨⟨true,554599⟩,⟨true,551102⟩⟩,
        ⟨⟨false,59605⟩,⟨false,60149⟩⟩, ⟨⟨true,6637⟩,⟨true,6448⟩⟩,
        ⟨⟨false,654⟩,⟨false,804⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5543951332532⟩,⟨false,5546071343404⟩⟩,
        ⟨⟨true,492326065345⟩,⟨true,491742359128⟩⟩,
        ⟨⟨false,46551052143⟩,⟨false,46642142198⟩⟩, ⟨⟨true,4616262547⟩,⟨true,4603702852⟩⟩,
        ⟨⟨false,469214487⟩,⟨false,470867516⟩⟩, ⟨⟨true,49081234⟩,⟨true,48868445⟩⟩,
        ⟨⟨false,5172597⟩,⟨false,5199708⟩⟩, ⟨⟨true,557886⟩,⟨true,554374⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60511⟩⟩, ⟨⟨true,6678⟩,⟨true,6490⟩⟩,
        ⟨⟨false,657⟩,⟨false,809⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5949576459695⟩,⟨false,5951783054804⟩⟩, [
        ⟨⟨false,5926251742662⟩,⟨false,5928470087158⟩⟩,
        ⟨⟨true,497279241931⟩,⟨true,496665771731⟩⟩,
        ⟨⟨false,46474525298⟩,⟨false,46566653721⟩⟩, ⟨⟨true,4595649139⟩,⟨true,4583090965⟩⟩,
        ⟨⟨false,466728240⟩,⟨false,468375416⟩⟩, ⟨⟨true,48806029⟩,⟨true,48594215⟩⟩,
        ⟨⟨false,5142690⟩,⟨false,5169703⟩⟩, ⟨⟨true,554631⟩,⟨true,551086⟩⟩,
        ⟨⟨false,59589⟩,⟨false,60181⟩⟩, ⟨⟨true,6669⟩,⟨true,6432⟩⟩,
        ⟨⟨false,638⟩,⟨false,836⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5949576459695⟩,⟨false,5951783054804⟩⟩,
        ⟨⟨true,499580444093⟩,⟨true,498966135291⟩⟩,
        ⟨⟨false,46708804827⟩,⟨false,46801217186⟩⟩, ⟨⟨true,4620093686⟩,⟨true,4607484964⟩⟩,
        ⟨⟨false,469310012⟩,⟨false,470964826⟩⟩, ⟨⟨true,49083813⟩,⟨true,48870924⟩⟩,
        ⟨⟨false,5172644⟩,⟨false,5199803⟩⟩, ⟨⟨true,557918⟩,⟨true,554358⟩⟩,
        ⟨⟨false,59952⟩,⟨false,60543⟩⟩, ⟨⟨true,6710⟩,⟨true,6474⟩⟩,
        ⟨⟨false,641⟩,⟨false,841⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6142414245263⟩,⟨false,6144663201204⟩⟩, [
        ⟨⟨false,6119068368007⟩,⟨false,6121329184496⟩⟩,
        ⟨⟨true,494958511349⟩,⟨true,494331386947⟩⟩,
        ⟨⟨false,46516562095⟩,⟨false,46609025582⟩⟩, ⟨⟨true,4594771992⟩,⟨true,4582203399⟩⟩,
        ⟨⟨false,466747995⟩,⟨false,468395542⟩⟩, ⟨⟨true,48805581⟩,⟨true,48593715⟩⟩,
        ⟨⟨false,5142682⟩,⟨false,5169743⟩⟩, ⟨⟨true,554648⟩,⟨true,551055⟩⟩,
        ⟨⟨false,59573⟩,⟨false,60213⟩⟩, ⟨⟨true,6686⟩,⟨true,6401⟩⟩,
        ⟨⟨false,622⟩,⟨false,868⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6142414245263⟩,⟨false,6144663201204⟩⟩,
        ⟨⟨true,497259270984⟩,⟨true,496631310567⟩⟩,
        ⟨⟨false,46750851593⟩,⟨false,46843599018⟩⟩, ⟨⟨true,4619216303⟩,⟨true,4606597157⟩⟩,
        ⟨⟨false,469329773⟩,⟨false,470984956⟩⟩, ⟨⟨true,49083365⟩,⟨true,48870424⟩⟩,
        ⟨⟨false,5172636⟩,⟨false,5199843⟩⟩, ⟨⟨true,557935⟩,⟨true,554327⟩⟩,
        ⟨⟨false,59936⟩,⟨false,60575⟩⟩, ⟨⟨true,6727⟩,⟨true,6443⟩⟩,
        ⟨⟨false,625⟩,⟨false,873⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6231097845963⟩,⟨false,6233375479797⟩⟩, [
        ⟨⟨false,6207669440645⟩,⟨false,6209959157610⟩⟩,
        ⟨⟨true,491217881449⟩,⟨true,490584479678⟩⟩,
        ⟨⟨false,46681060880⟩,⟨false,46774015683⟩⟩, ⟨⟨true,4587255771⟩,⟨true,4574655913⟩⟩,
        ⟨⟨false,467103321⟩,⟨false,468752957⟩⟩, ⟨⟨true,48788290⟩,⟨true,48576261⟩⟩,
        ⟨⟨false,5143524⟩,⟨false,5170639⟩⟩, ⟨⟨true,554628⟩,⟨true,550985⟩⟩,
        ⟨⟨false,59557⟩,⟨false,60245⟩⟩, ⟨⟨true,6702⟩,⟨true,6369⟩⟩,
        ⟨⟨false,606⟩,⟨false,900⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6231097845963⟩,⟨false,6233375479797⟩⟩,
        ⟨⟨true,493514870623⟩,⟨true,492880637571⟩⟩,
        ⟨⟨false,46915528717⟩,⟨false,47008767365⟩⟩, ⟨⟨true,4611691397⟩,⟨true,4599040974⟩⟩,
        ⟨⟨false,469685534⟩,⟨false,471342806⟩⟩, ⟨⟨true,49066052⟩,⟨true,48852948⟩⟩,
        ⟨⟨false,5173479⟩,⟨false,5200741⟩⟩, ⟨⟨true,557915⟩,⟨true,554257⟩⟩,
        ⟨⟨false,59920⟩,⟨false,60607⟩⟩, ⟨⟨true,6743⟩,⟨true,6411⟩⟩,
        ⟨⟨false,609⟩,⟨false,905⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6270552573863⟩,⟨false,6272847133072⟩⟩, [
        ⟨⟨false,6247018499614⟩,⟨false,6249325297709⟩⟩,
        ⟨⟨true,488358751084⟩,⟨true,487722351176⟩⟩,
        ⟨⟨false,46891740701⟩,⟨false,46985102073⟩⟩, ⟨⟨true,4571511126⟩,⟨true,4558868636⟩⟩,
        ⟨⟨false,468296217⟩,⟨false,469949961⟩⟩, ⟨⟨true,48696738⟩,⟨true,48484276⟩⟩,
        ⟨⟨false,5150621⟩,⟨false,5177816⟩⟩, ⟨⟨true,554091⟩,⟨true,550398⟩⟩,
        ⟨⟨false,59577⟩,⟨false,60313⟩⟩, ⟨⟨true,6718⟩,⟨true,6337⟩⟩,
        ⟨⟨false,590⟩,⟨false,932⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6270552573863⟩,⟨false,6272847133072⟩⟩,
        ⟨⟨true,490647843531⟩,⟨true,490010616881⟩⟩,
        ⟨⟨false,47126806849⟩,⟨false,47220452178⟩⟩, ⟨⟨true,4595900819⟩,⟨true,4583207721⟩⟩,
        ⟨⟨false,470882003⟩,⟨false,472543384⟩⟩, ⟨⟨true,48974218⟩,⟨true,48760681⟩⟩,
        ⟨⟨false,5180598⟩,⟨false,5207940⟩⟩, ⟨⟨true,557376⟩,⟨true,553670⟩⟩,
        ⟨⟨false,59940⟩,⟨false,60675⟩⟩, ⟨⟨true,6759⟩,⟨true,6379⟩⟩,
        ⟨⟨false,593⟩,⟨false,937⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6287533416493⟩,⟨false,6289837085945⟩⟩, [
        ⟨⟨false,6263908143980⟩,⟨false,6266224130031⟩⟩,
        ⟨⟨true,486613196550⟩,⟨true,485975150291⟩⟩,
        ⟨⟨false,47073420444⟩,⟨false,47167051463⟩⟩, ⟨⟨true,4552466721⟩,⟨true,4539784287⟩⟩,
        ⟨⟨false,470306823⟩,⟨false,471965934⟩⟩, ⟨⟨true,48482981⟩,⟨true,48269810⟩⟩,
        ⟨⟨false,5173481⟩,⟨false,5200808⟩⟩, ⟨⟨true,551649⟩,⟨true,547899⟩⟩,
        ⟨⟨false,59824⟩,⟨false,60608⟩⟩, ⟨⟨true,6714⟩,⟨true,6285⟩⟩,
        ⟨⟨false,574⟩,⟨false,964⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6287533416493⟩,⟨false,6289837085945⟩⟩,
        ⟨⟨true,488892728341⟩,⟨true,488253858655⟩⟩,
        ⟨⟨false,47309495916⟩,⟨false,47403411275⟩⟩, ⟨⟨true,4576749096⟩,⟨true,4564015959⟩⟩,
        ⟨⟨false,472904100⟩,⟨false,474570862⟩⟩, ⟨⟨true,48759222⟩,⟨true,48544976⟩⟩,
        ⟨⟨false,5203597⟩,⟨false,5231066⟩⟩, ⟨⟨true,554920⟩,⟨true,551153⟩⟩,
        ⟨⟨false,60187⟩,⟨false,60970⟩⟩, ⟨⟨true,6755⟩,⟨true,6327⟩⟩,
        ⟨⟨false,577⟩,⟨false,969⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,380600178846⟩,⟨true,370027951656⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,380600178846⟩,⟨true,370027951656⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z34B0
