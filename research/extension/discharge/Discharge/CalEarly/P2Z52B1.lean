import Discharge.CalEarly.P2Z52D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z52B1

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

private def midA : Iv := ⟨⟨false,14755285140753⟩,⟨false,14757363180959⟩⟩
private def halfA : Iv := ⟨⟨false,3798149410425⟩,⟨false,3798197086406⟩⟩
private def midB : Iv := ⟨⟨false,22564805223613⟩,⟨false,22566998851695⟩⟩
private def halfB : Iv := ⟨⟨false,4011370672431⟩,⟨false,4011438584334⟩⟩
private def midDiff : Iv := ⟨⟨true,7809635670738⟩,⟨true,7809520082858⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3889621011091⟩,⟨true,3889561088226⟩⟩,
    ⟨⟨false,129417674182⟩,⟨false,129418097965⟩⟩, ⟨⟨false,821703655⟩,⟨false,821801595⟩⟩,
    ⟨⟨true,15685364⟩,⟨true,15684347⟩⟩, ⟨⟨true,775541⟩,⟨true,775473⟩⟩,
    ⟨⟨false,14936⟩,⟨false,14942⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3889561129962⟩,⟨false,3889621001827⟩⟩,
    ⟨⟨false,131993612445⟩,⟨false,131994601774⟩⟩, ⟨⟨false,1174396032⟩,⟨false,1174493773⟩⟩,
    ⟨⟨true,13619759⟩,⟨true,13619632⟩⟩, ⟨⟨true,1042714⟩,⟨true,1042616⟩⟩,
    ⟨⟨false,10937⟩,⟨false,10941⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1164683014709⟩,⟨false,1165013594215⟩⟩, [
        ⟨⟨false,1158423692178⟩,⟨false,1158757986378⟩⟩,
        ⟨⟨true,119920847121⟩,⟨true,119814680096⟩⟩,
        ⟨⟨false,12470891195⟩,⟨false,12489948788⟩⟩, ⟨⟨true,1308914957⟩,⟨true,1306022432⟩⟩,
        ⟨⟨false,137586017⟩,⟨false,137991361⟩⟩, ⟨⟨true,14631015⟩,⟨true,14576726⟩⟩,
        ⟨⟨false,1552697⟩,⟨false,1559784⟩⟩, ⟨⟨true,167157⟩,⟨true,166228⟩⟩,
        ⟨⟨false,17867⟩,⟨false,18015⟩⟩, ⟨⟨true,1969⟩,⟨true,1913⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1164683014709⟩,⟨false,1165013594215⟩⟩,
        ⟨⟨true,120576442109⟩,⟨true,120470211183⟩⟩,
        ⟨⟨false,12539951710⟩,⟨false,12559066675⟩⟩, ⟨⟨true,1316243636⟩,⟨true,1313339363⟩⟩,
        ⟨⟨false,138365439⟩,⟨false,138772675⟩⟩, ⟨⟨true,14714738⟩,⟨true,14660177⟩⟩,
        ⟨⟨false,1561675⟩,⟨false,1568798⟩⟩, ⟨⟨true,168134⟩,⟨true,167195⟩⟩,
        ⟨⟨false,17974⟩,⟨false,18122⟩⟩, ⟨⟨true,1979⟩,⟨true,1922⟩⟩,
        ⟨⟨false,186⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1966633122551⟩,⟨false,1967140325818⟩⟩, [
        ⟨⟨false,1958111185534⟩,⟨false,1958624238462⟩⟩,
        ⟨⟨true,179685126485⟩,⟨true,179515787135⟩⟩,
        ⟨⟨false,16982847357⟩,⟨false,17010808249⟩⟩, ⟨⟨true,1654920659⟩,⟨true,1651004360⟩⟩,
        ⟨⟨false,164252014⟩,⟨false,164765137⟩⟩, ⟨⟨true,16723944⟩,⟨true,16658808⟩⟩,
        ⟨⟨false,1716764⟩,⟨false,1724937⟩⟩, ⟨⟨true,180314⟩,⟨true,179253⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19092⟩⟩, ⟨⟨true,2078⟩,⟨true,1973⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1966633122551⟩,⟨false,1967140325818⟩⟩,
        ⟨⟨true,180513735203⟩,⟨true,180344320501⟩⟩,
        ⟨⟨false,17065280726⟩,⟨false,17093314335⟩⟩, ⟨⟨true,1663295927⟩,⟨true,1659365483⟩⟩,
        ⟨⟨false,165113729⟩,⟨false,165629033⟩⟩, ⟨⟨true,16814242⟩,⟨true,16748798⟩⟩,
        ⟨⟨false,1726266⟩,⟨false,1734478⟩⟩, ⟨⟨true,181334⟩,⟨true,180259⟩⟩,
        ⟨⟨false,19000⟩,⟨false,19203⟩⟩, ⟨⟨true,2088⟩,⟨true,1982⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2502630351482⟩,⟨false,2503221833663⟩⟩, [
        ⟨⟨false,2493529386727⟩,⟨false,2494127635006⟩⟩,
        ⟨⟨true,204182540129⟩,⟨true,203975632220⟩⟩,
        ⟨⟨false,18137500269⟩,⟨false,18169031169⟩⟩, ⟨⟨true,1711295357⟩,⟨true,1707108934⟩⟩,
        ⟨⟨false,167046523⟩,⟨false,167578408⟩⟩, ⟨⟨true,16867329⟩,⟨true,16800921⟩⟩,
        ⟨⟨false,1724103⟩,⟨false,1732390⟩⟩, ⟨⟨true,180728⟩,⟨true,179616⟩⟩,
        ⟨⟨false,18890⟩,⟨false,19140⟩⟩, ⟨⟨true,2110⟩,⟨true,1957⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2502630351482⟩,⟨false,2503221833663⟩⟩,
        ⟨⟨true,205039289527⟩,⟨true,204832300162⟩⟩,
        ⟨⟨false,18221335003⟩,⟨false,18252941621⟩⟩, ⟨⟨true,1719742199⟩,⟨true,1715541328⟩⟩,
        ⟨⟨false,167911927⟩,⟨false,168446017⟩⟩, ⟨⟨true,16957823⟩,⟨true,16891101⟩⟩,
        ⟨⟨false,1733615⟩,⟨false,1741943⟩⟩, ⟨⟨true,181749⟩,⟨true,180623⟩⟩,
        ⟨⟨false,19000⟩,⟨false,19251⟩⟩, ⟨⟨true,2120⟩,⟨true,1966⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2850369259967⟩,⟨false,2850993714997⟩⟩, [
        ⟨⟨false,2841208303736⟩,⟨false,2841839692844⟩⟩,
        ⟨⟨true,209947961561⟩,⟨true,209718437618⟩⟩,
        ⟨⟨false,18256826230⟩,⟨false,18289301469⟩⟩, ⟨⟨true,1714075417⟩,⟨true,1709855287⟩⟩,
        ⟨⟨false,167113392⟩,⟨false,167646474⟩⟩, ⟨⟨true,16869079⟩,⟨true,16802590⟩⟩,
        ⟨⟨false,1724126⟩,⟨false,1732462⟩⟩, ⟨⟨true,180760⟩,⟨true,179600⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19172⟩⟩, ⟨⟨true,2142⟩,⟨true,1941⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2850369259967⟩,⟨false,2850993714997⟩⟩,
        ⟨⟨true,210806094257⟩,⟨true,210576485880⟩⟩,
        ⟨⟨false,18340694583⟩,⟨false,18373245778⟩⟩, ⟨⟨true,1722523119⟩,⟨true,1718288533⟩⟩,
        ⟨⟨false,167978818⟩,⟨false,168514108⟩⟩, ⟨⟨true,16959574⟩,⟨true,16892772⟩⟩,
        ⟨⟨false,1733638⟩,⟨false,1742015⟩⟩, ⟨⟨true,181781⟩,⟨true,180607⟩⟩,
        ⟨⟨false,18984⟩,⟨false,19283⟩⟩, ⟨⟨true,2152⟩,⟨true,1950⟩⟩,
        ⟨⟨false,140⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3069349680361⟩,⟨false,3069995731314⟩⟩, [
        ⟨⟨false,3060162882898⟩,⟨false,3060815985585⟩⟩,
        ⟨⟨true,207150893845⟩,⟨true,206907410985⟩⟩,
        ⟨⟨false,18308188853⟩,⟨false,18341056279⟩⟩, ⟨⟨true,1712998303⟩,⟨true,1708765591⟩⟩,
        ⟨⟨false,167137651⟩,⟨false,167671175⟩⟩, ⟨⟨true,16868525⟩,⟨true,16801981⟩⟩,
        ⟨⟨false,1724120⟩,⟨false,1732505⟩⟩, ⟨⟨true,180776⟩,⟨true,179568⟩⟩,
        ⟨⟨false,18858⟩,⟨false,19204⟩⟩, ⟨⟨true,2158⟩,⟨true,1909⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3069349680361⟩,⟨false,3069995731314⟩⟩,
        ⟨⟨true,208008483139⟩,⟨true,207764919108⟩⟩,
        ⟨⟨false,18392069416⟩,⟨false,18425012860⟩⟩, ⟨⟨true,1721445717⟩,⟨true,1717198545⟩⟩,
        ⟨⟨false,168003084⟩,⟨false,168538817⟩⟩, ⟨⟨true,16959020⟩,⟨true,16892163⟩⟩,
        ⟨⟨false,1733632⟩,⟨false,1742058⟩⟩, ⟨⟨true,181797⟩,⟨true,180575⟩⟩,
        ⟨⟨false,18968⟩,⟨false,19315⟩⟩, ⟨⟨true,2168⟩,⟨true,1918⟩⟩,
        ⟨⟨false,124⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3203198953649⟩,⟨false,3203869104643⟩⟩, [
        ⟨⟨false,3193887202150⟩,⟨false,3194564711625⟩⟩,
        ⟨⟨true,201492234181⟩,⟨true,201239880440⟩⟩,
        ⟨⟨false,18557318995⟩,⟨false,18590859883⟩⟩, ⟨⟨true,1701624824⟩,⟨true,1697345611⟩⟩,
        ⟨⟨false,167673807⟩,⟨false,168210465⟩⟩, ⟨⟨true,16842557⟩,⟨true,16775780⟩⟩,
        ⟨⟨false,1725387⟩,⟨false,1733829⟩⟩, ⟨⟨true,180734⟩,⟨true,179478⟩⟩,
        ⟨⟨false,18842⟩,⟨false,19236⟩⟩, ⟨⟨true,2174⟩,⟨true,1877⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3203198953649⟩,⟨false,3203869104643⟩⟩,
        ⟨⟨true,202344117810⟩,⟨true,202091690996⟩⟩,
        ⟨⟨false,18641468654⟩,⟨false,18675085413⟩⟩, ⟨⟨true,1710059205⟩,⟨true,1705765497⟩⟩,
        ⟨⟨false,168539886⟩,⟨false,169078761⟩⟩, ⟨⟨true,16933021⟩,⟨true,16865930⟩⟩,
        ⟨⟨false,1734901⟩,⟨false,1743383⟩⟩, ⟨⟨true,181755⟩,⟨true,180485⟩⟩,
        ⟨⟨false,18952⟩,⟨false,19347⟩⟩, ⟨⟨true,2184⟩,⟨true,1886⟩⟩,
        ⟨⟨false,108⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3282613854891⟩,⟨false,3283304879672⟩⟩, [
        ⟨⟨false,3273093087266⟩,⟨false,3273791766498⟩⟩,
        ⟨⟨true,195786558872⟩,⟨true,195528446824⟩⟩,
        ⟨⟨false,18974101352⟩,⟨false,19008389117⟩⟩, ⟨⟨true,1670758966⟩,⟨true,1666403337⟩⟩,
        ⟨⟨false,169989841⟩,⟨false,170534254⟩⟩, ⟨⟨true,16666604⟩,⟨true,16599028⟩⟩,
        ⟨⟨false,1738896⟩,⟨false,1747449⟩⟩, ⟨⟨true,179705⟩,⟨true,178398⟩⟩,
        ⟨⟨false,18901⟩,⟨false,19343⟩⟩, ⟨⟨true,2189⟩,⟨true,1844⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3282613854891⟩,⟨false,3283304879672⟩⟩,
        ⟨⟨true,196622964099⟩,⟨true,196364787610⟩⟩,
        ⟨⟨false,19059412659⟩,⟨false,19093776299⟩⟩, ⟨⟨true,1679105073⟩,⟨true,1674734879⟩⟩,
        ⟨⟨false,170862704⟩,⟨false,171409349⟩⟩, ⟨⟨true,16756540⟩,⟨true,16688650⟩⟩,
        ⟨⟨false,1748453⟩,⟨false,1757045⟩⟩, ⟨⟨true,180724⟩,⟨true,179400⟩⟩,
        ⟨⟨false,19011⟩,⟨false,19455⟩⟩, ⟨⟨true,2199⟩,⟨true,1853⟩⟩, ⟨⟨false,92⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3328350381887⟩,⟨false,3329057277057⟩⟩, [
        ⟨⟨false,3318590691021⟩,⟨false,3319305451707⟩⟩,
        ⟨⟨true,191149044854⟩,⟨true,190887154056⟩⟩,
        ⟨⟨false,19450118034⟩,⟨false,19485074461⟩⟩, ⟨⟨true,1621552062⟩,⟨true,1617101057⟩⟩,
        ⟨⟨false,175111997⟩,⟨false,175668907⟩⟩, ⟨⟨true,16129823⟩,⟨true,16060578⟩⟩,
        ⟨⟨false,1795509⟩,⟨false,1804302⟩⟩, ⟨⟨true,173714⟩,⟨true,172338⟩⟩,
        ⟨⟨false,19518⟩,⟨false,20010⟩⟩, ⟨⟨true,2142⟩,⟨true,1749⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3328350381887⟩,⟨false,3329057277057⟩⟩,
        ⟨⟨true,191960752404⟩,⟨true,191698803290⟩⟩,
        ⟨⟨false,19538000327⟩,⟨false,19573033267⟩⟩, ⟨⟨true,1629628696⟩,⟨true,1625162947⟩⟩,
        ⟨⟨false,176013292⟩,⟨false,176572463⟩⟩, ⟨⟨true,16216745⟩,⟨true,16147176⟩⟩,
        ⟨⟨false,1805388⟩,⟨false,1814219⟩⟩, ⟨⟨true,174701⟩,⟨true,173305⟩⟩,
        ⟨⟨false,19633⟩,⟨false,20126⟩⟩, ⟨⟨true,2152⟩,⟨true,1758⟩⟩, ⟨⟨false,77⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3127970000607⟩,⟨false,3129301217828⟩⟩, [
        ⟨⟨false,3110351154029⟩,⟨false,3111688509539⟩⟩,
        ⟨⟨true,329759812175⟩,⟨true,329407558239⟩⟩,
        ⟨⟨false,35099063466⟩,⟨false,35160597815⟩⟩, ⟨⟨true,3771190846⟩,⟨true,3761855633⟩⟩,
        ⟨⟨false,405459370⟩,⟨false,406779058⟩⟩, ⟨⟨true,44114463⟩,⟨true,43935472⟩⟩,
        ⟨⟨false,4785006⟩,⟨false,4808666⟩⟩, ⟨⟨true,526712⟩,⟨true,523614⟩⟩,
        ⟨⟨false,57542⟩,⟨false,57967⟩⟩, ⟨⟨true,6423⟩,⟨true,6335⟩⟩,
        ⟨⟨false,679⟩,⟨false,734⟩⟩, ⟨⟨true,104⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3127970000607⟩,⟨false,3129301217828⟩⟩,
        ⟨⟨true,331648945806⟩,⟨true,331295974380⟩⟩,
        ⟨⟨false,35302606632⟩,⟨false,35364375198⟩⟩, ⟨⟨true,3793290753⟩,⟨true,3783912210⟩⟩,
        ⟨⟨false,407861632⟩,⟨false,409188095⟩⟩, ⟨⟨true,44378334⟩,⟨true,44198363⟩⟩,
        ⟨⟨false,4813905⟩,⟨false,4837701⟩⟩, ⟨⟨true,529921⟩,⟨true,526805⟩⟩,
        ⟨⟨false,57896⟩,⟨false,58324⟩⟩, ⟨⟨true,6463⟩,⟨true,6374⟩⟩,
        ⟨⟨false,684⟩,⟨false,739⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4765607067614⟩,⟨false,4767519085300⟩⟩, [
        ⟨⟨false,4743101326017⟩,⟨false,4745022695531⟩⟩,
        ⟨⟨true,455316008865⟩,⟨true,454807473207⟩⟩,
        ⟨⟨false,44843607747⟩,⟨false,44926723782⟩⟩, ⟨⟨true,4539303372⟩,⟨true,4527470401⟩⟩,
        ⟨⟨false,466231795⟩,⟨false,467818268⟩⟩, ⟨⟨true,49011363⟩,⟨true,48805083⟩⟩,
        ⟨⟨false,5178556⟩,⟨false,5204964⟩⟩, ⟨⟨true,559052⟩,⟨true,555655⟩⟩,
        ⟨⟨false,60152⟩,⟨false,60639⟩⟩, ⟨⟨true,6666⟩,⟨true,6526⟩⟩,
        ⟨⟨false,675⟩,⟨false,779⟩⟩, ⟨⟨true,136⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4765607067614⟩,⟨false,4767519085300⟩⟩,
        ⟨⟨true,457589261260⟩,⟨true,457079855882⟩⟩,
        ⟨⟨false,45077629995⟩,⟨false,45161026672⟩⟩, ⟨⟨true,4563852257⟩,⟨true,4551969304⟩⟩,
        ⟨⟨false,468831456⟩,⟨false,470425492⟩⟩, ⟨⟨true,49291400⟩,⟨true,49084052⟩⟩,
        ⟨⟨false,5208773⟩,⟨false,5235325⟩⟩, ⟨⟨true,562369⟩,⟨true,558954⟩⟩,
        ⟨⟨false,60515⟩,⟨false,61007⟩⟩, ⟨⟨true,6708⟩,⟨true,6566⟩⟩,
        ⟨⟨false,680⟩,⟨false,784⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5594999236328⟩,⟨false,5597147189407⟩⟩, [
        ⟨⟨false,5571529879158⟩,⟨false,5573688338576⟩⟩,
        ⟨⟨true,494670721396⟩,⟨true,494093892426⟩⟩,
        ⟨⟨false,46765204382⟩,⟨false,46854788901⟩⟩, ⟨⟨true,4636357769⟩,⟨true,4624026438⟩⟩,
        ⟨⟨false,471195905⟩,⟨false,472817782⟩⟩, ⟨⟨true,49273945⟩,⟨true,49065220⟩⟩,
        ⟨⟨false,5192391⟩,⟨false,5218994⟩⟩, ⟨⟨true,559831⟩,⟨true,556382⟩⟩,
        ⟨⟨false,60172⟩,⟨false,60707⟩⟩, ⟨⟨true,6698⟩,⟨true,6510⟩⟩,
        ⟨⟨false,659⟩,⟨false,811⟩⟩, ⟨⟨true,168⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5594999236328⟩,⟨false,5597147189407⟩⟩,
        ⟨⟨true,496992424665⟩,⟨true,496414694683⟩⟩,
        ⟨⟨false,47001716006⟩,⟨false,47091587704⟩⟩, ⟨⟨true,4661037737⟩,⟨true,4648655806⟩⟩,
        ⟨⟨false,473802515⟩,⟨false,475432000⟩⟩, ⟨⟨true,49554364⟩,⟨true,49344564⟩⟩,
        ⟨⟨false,5222630⟩,⟨false,5249377⟩⟩, ⟨⟨true,563152⟩,⟨true,559682⟩⟩,
        ⟨⟨false,60535⟩,⟨false,61075⟩⟩, ⟨⟨true,6740⟩,⟨true,6550⟩⟩,
        ⟨⟨false,664⟩,⟨false,816⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6001338981150⟩,⟨false,6003574303563⟩⟩, [
        ⟨⟨false,5977790482420⟩,⟨false,5980036481768⟩⟩,
        ⟨⟨true,501919698892⟩,⟨true,501313088594⟩⟩,
        ⟨⟨false,46922647444⟩,⟨false,47013522996⟩⟩, ⟨⟨true,4640175441⟩,⟨true,4627796176⟩⟩,
        ⟨⟨false,471290989⟩,⟨false,472914614⟩⟩, ⟨⟨true,49276508⟩,⟨true,49067684⟩⟩,
        ⟨⟨false,5192438⟩,⟨false,5219089⟩⟩, ⟨⟨true,559863⟩,⟨true,556366⟩⟩,
        ⟨⟨false,60156⟩,⟨false,60739⟩⟩, ⟨⟨true,6730⟩,⟨true,6494⟩⟩,
        ⟨⟨false,643⟩,⟨false,843⟩⟩, ⟨⟨true,200⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6001338981150⟩,⟨false,6003574303563⟩⟩,
        ⟨⟨true,504243301962⟩,⟨true,503635785356⟩⟩,
        ⟨⟨false,47159206863⟩,⟨false,47250369980⟩⟩, ⟨⟨true,4664856673⟩,⟨true,4652426793⟩⟩,
        ⟨⟨false,473897632⟩,⟨false,475528865⟩⟩, ⟨⟨true,49556928⟩,⟨true,49347028⟩⟩,
        ⟨⟨false,5222677⟩,⟨false,5249472⟩⟩, ⟨⟨true,563184⟩,⟨true,559666⟩⟩,
        ⟨⟨false,60519⟩,⟨false,61107⟩⟩, ⟨⟨true,6772⟩,⟨true,6534⟩⟩,
        ⟨⟨false,648⟩,⟨false,848⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6193909326483⟩,⟨false,6196187259668⟩⟩, [
        ⟨⟨false,6170339587149⟩,⟨false,6172628303704⟩⟩,
        ⟨⟨true,499592910291⟩,⟨true,498973085108⟩⟩,
        ⟨⟨false,46964854792⟩,⟨false,47056055202⟩⟩, ⟨⟨true,4639293098⟩,⟨true,4626903675⟩⟩,
        ⟨⟨false,471310899⟩,⟨false,472934890⟩⟩, ⟨⟨true,49276056⟩,⟨true,49067179⟩⟩,
        ⟨⟨false,5192430⟩,⟨false,5219129⟩⟩, ⟨⟨true,559880⟩,⟨true,556335⟩⟩,
        ⟨⟨false,60140⟩,⟨false,60771⟩⟩, ⟨⟨true,6747⟩,⟨true,6463⟩⟩,
        ⟨⟨false,627⟩,⟨false,875⟩⟩, ⟨⟨true,217⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6193909326483⟩,⟨false,6196187259668⟩⟩,
        ⟨⟨true,501916068316⟩,⟨true,501295339375⟩⟩,
        ⟨⟨false,47201424258⟩,⟨false,47292912235⟩⟩, ⟨⟨true,4663974092⟩,⟨true,4651534050⟩⟩,
        ⟨⟨false,473917548⟩,⟨false,475549147⟩⟩, ⟨⟨true,49556476⟩,⟨true,49346523⟩⟩,
        ⟨⟨false,5222669⟩,⟨false,5249512⟩⟩, ⟨⟨true,563201⟩,⟨true,559635⟩⟩,
        ⟨⟨false,60503⟩,⟨false,61139⟩⟩, ⟨⟨true,6789⟩,⟨true,6503⟩⟩,
        ⟨⟨false,632⟩,⟨false,880⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6282187920822⟩,⟨false,6284494552394⟩⟩, [
        ⟨⟨false,6258535824248⟩,⟨false,6260853452852⟩⟩,
        ⟨⟨true,495864333321⟩,⟨true,495238456271⟩⟩,
        ⟨⟨false,47129029796⟩,⟨false,47220703582⟩⟩, ⟨⟨true,4631782751⟩,⟨true,4619363231⟩⟩,
        ⟨⟨false,471666353⟩,⟨false,473292364⟩⟩, ⟨⟨true,49258741⟩,⟨true,49049703⟩⟩,
        ⟨⟨false,5193273⟩,⟨false,5220027⟩⟩, ⟨⟨true,559859⟩,⟨true,556265⟩⟩,
        ⟨⟨false,60124⟩,⟨false,60803⟩⟩, ⟨⟨true,6763⟩,⟨true,6431⟩⟩,
        ⟨⟨false,611⟩,⟨false,907⟩⟩, ⟨⟨true,233⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6282187920822⟩,⟨false,6284494552394⟩⟩,
        ⟨⟨true,498183724215⟩,⟨true,497556947935⟩⟩,
        ⟨⟨false,47365777646⟩,⟨false,47457738910⟩⟩, ⟨⟨true,4656455053⟩,⟨true,4643984894⟩⟩,
        ⟨⟨false,474273436⟩,⟨false,475907056⟩⟩, ⟨⟨true,49539138⟩,⟨true,49329023⟩⟩,
        ⟨⟨false,5223513⟩,⟨false,5250411⟩⟩, ⟨⟨true,563179⟩,⟨true,559565⟩⟩,
        ⟨⟨false,60487⟩,⟨false,61171⟩⟩, ⟨⟨true,6805⟩,⟨true,6471⟩⟩,
        ⟨⟨false,616⟩,⟨false,912⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6321335776003⟩,⟨false,6323659272894⟩⟩, [
        ⟨⟨false,6297578648248⟩,⟨false,6299913290504⟩⟩,
        ⟨⟨true,493024843241⟩,⟨true,492396078276⟩⟩,
        ⟨⟨false,47338450539⟩,⟨false,47430515472⟩⟩, ⟨⟨true,4616118411⟩,⟨true,4603657894⟩⟩,
        ⟨⟨false,472854193⟩,⟨false,474484154⟩⟩, ⟨⟨true,49167497⟩,⟨true,48958041⟩⟩,
        ⟨⟨false,5200350⟩,⟨false,5227183⟩⟩, ⟨⟨true,559323⟩,⟨true,555678⟩⟩,
        ⟨⟨false,60144⟩,⟨false,60871⟩⟩, ⟨⟨true,6779⟩,⟨true,6399⟩⟩,
        ⟨⟨false,595⟩,⟨false,939⟩⟩, ⟨⟨true,249⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6321335776003⟩,⟨false,6323659272894⟩⟩,
        ⟨⟨true,495336378143⟩,⟨true,494706718222⟩⟩,
        ⟨⟨false,47575794128⟩,⟨false,47668146657⟩⟩, ⟨⟨true,4640744932⟩,⟨true,4628233744⟩⟩,
        ⟨⟨false,475464839⟩,⟨false,477102410⟩⟩, ⟨⟨true,49447615⟩,⟨true,49237083⟩⟩,
        ⟨⟨false,5230613⟩,⟨false,5257593⟩⟩, ⟨⟨true,562641⟩,⟨true,558978⟩⟩,
        ⟨⟨false,60507⟩,⟨false,61239⟩⟩, ⟨⟨true,6821⟩,⟨true,6439⟩⟩,
        ⟨⟨false,600⟩,⟨false,944⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6338129499448⟩,⟨false,6340462038809⟩⟩, [
        ⟨⟨false,6314282048254⟩,⟨false,6316625805953⟩⟩,
        ⟨⟨true,491297244838⟩,⟨true,490666886409⟩⟩,
        ⟨⟨false,47518394761⟩,⟨false,47610718777⟩⟩, ⟨⟨true,4597242093⟩,⟨true,4584743210⟩⟩,
        ⟨⟨false,474848502⟩,⟨false,476483617⟩⟩, ⟨⟨true,48955321⟩,⟨true,48745182⟩⟩,
        ⟨⟨false,5223060⟩,⟨false,5250021⟩⟩, ⟨⟨true,556895⟩,⟨true,553191⟩⟩,
        ⟨⟨false,60389⟩,⟨false,61166⟩⟩, ⟨⟨true,6775⟩,⟨true,6347⟩⟩,
        ⟨⟨false,579⟩,⟨false,971⟩⟩, ⟨⟨true,265⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6338129499448⟩,⟨false,6340462038809⟩⟩,
        ⟨⟨true,493599303841⟩,⟨true,492968053535⟩⟩,
        ⟨⟨false,47756739454⟩,⟨false,47849351448⟩⟩, ⟨⟨true,4621762094⟩,⟨true,4609212448⟩⟩,
        ⟨⟨false,477470564⟩,⟨false,479113301⟩⟩, ⟨⟨true,49234207⟩,⟨true,49022993⟩⟩,
        ⟨⟨false,5253457⟩,⟨false,5280565⟩⟩, ⟨⟨true,560199⟩,⟨true,556478⟩⟩,
        ⟨⟨false,60754⟩,⟨false,61534⟩⟩, ⟨⟨true,6817⟩,⟨true,6387⟩⟩,
        ⟨⟨false,584⟩,⟨false,976⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,10572227190⟩,⟨false,21144454380⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,10572227190⟩,⟨false,21144454380⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z52B1
