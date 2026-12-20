import Discharge.CalEarly.P2Z75D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z75B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z75D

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

private def midA : Iv := ⟨⟨false,14848822549497⟩,⟨false,14850901753820⟩⟩
private def halfA : Iv := ⟨⟨false,3800300905590⟩,⟨false,3800348858155⟩⟩
private def midB : Iv := ⟨⟨false,22663554918981⟩,⟨false,22665750204680⟩⟩
private def halfB : Iv := ⟨⟨false,4014431463889⟩,⟨false,4014499592711⟩⟩
private def midDiff : Iv := ⟨⟨true,7814848450862⟩,⟨true,7814732369481⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892321092803⟩,⟨true,3892258448207⟩⟩,
    ⟨⟨false,129436882047⟩,⟨false,129437312178⟩⟩, ⟨⟨false,826107592⟩,⟨false,826205649⟩⟩,
    ⟨⟨true,15640094⟩,⟨true,15639065⟩⟩, ⟨⟨true,778394⟩,⟨true,778324⟩⟩,
    ⟨⟨false,14860⟩,⟨false,14866⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892259750084⟩,⟨false,3892319823381⟩⟩,
    ⟨⟨false,132038284236⟩,⟨false,132039280505⟩⟩, ⟨⟨false,1178796430⟩,⟨false,1178894281⟩⟩,
    ⟨⟨true,13614573⟩,⟨true,13614435⟩⟩, ⟨⟨true,1046920⟩,⟨true,1046819⟩⟩,
    ⟨⟨false,10901⟩,⟨false,10906⟩⟩, ⟨⟨false,1360⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1177675518200⟩,⟨false,1178011262302⟩⟩, [
        ⟨⟨false,1171350356625⟩,⟨false,1171690142168⟩⟩,
        ⟨⟨true,121220758515⟩,⟨true,121110259562⟩⟩,
        ⟨⟨false,12601482619⟩,⟨false,12621380498⟩⟩, ⟨⟨true,1322278159⟩,⟨true,1319257132⟩⟩,
        ⟨⟨false,138934101⟩,⟨false,139357221⟩⟩, ⟨⟨true,14771301⟩,⟨true,14714690⟩⟩,
        ⟨⟨false,1566877⟩,⟨false,1574257⟩⟩, ⟨⟨true,168658⟩,⟨true,167690⟩⟩,
        ⟨⟨false,18019⟩,⟨false,18170⟩⟩, ⟨⟨true,1986⟩,⟨true,1926⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1177675518200⟩,⟨false,1178011262302⟩⟩,
        ⟨⟨true,121883013844⟩,⟨true,121772464054⟩⟩,
        ⟨⟨false,12671222999⟩,⟨false,12691179074⟩⟩, ⟨⟨true,1329676749⟩,⟨true,1326643648⟩⟩,
        ⟨⟨false,139720675⟩,⟨false,140145748⟩⟩, ⟨⟨true,14855776⟩,⟨true,14798879⟩⟩,
        ⟨⟨false,1575932⟩,⟨false,1583353⟩⟩, ⟨⟨true,169640⟩,⟨true,168671⟩⟩,
        ⟨⟨false,18124⟩,⟨false,18276⟩⟩, ⟨⟨true,1996⟩,⟨true,1937⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1986067543672⟩,⟨false,1986582284199⟩⟩, [
        ⟨⟨false,1977463646984⟩,⟨false,1977984723355⟩⟩,
        ⟨⟨true,181437883307⟩,⟨true,181261580629⟩⟩,
        ⟨⟨false,17145289593⟩,⟨false,17174470028⟩⟩, ⟨⟨true,1670598714⟩,⟨true,1666511448⟩⟩,
        ⟨⟨false,165763347⟩,⟨false,166298546⟩⟩, ⟨⟨true,16876430⟩,⟨true,16808561⟩⟩,
        ⟨⟨false,1731798⟩,⟨false,1740302⟩⟩, ⟨⟨true,181883⟩,⟨true,180776⟩⟩,
        ⟨⟨false,19046⟩,⟨false,19253⟩⟩, ⟨⟨true,2095⟩,⟨true,1986⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1986067543672⟩,⟨false,1986582284199⟩⟩,
        ⟨⟨true,182274298196⟩,⟨true,182097938173⟩⟩,
        ⟨⟨false,17228485548⟩,⟨false,17257739694⟩⟩, ⟨⟨true,1679049929⟩,⟨true,1674948130⟩⟩,
        ⟨⟨false,166632645⟩,⟨false,167170094⟩⟩, ⟨⟨true,16967512⟩,⟨true,16899323⟩⟩,
        ⟨⟨false,1741378⟩,⟨false,1749929⟩⟩, ⟨⟨true,182907⟩,⟨true,181799⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19362⟩⟩, ⟨⟨true,2105⟩,⟨true,1997⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2524683686233⟩,⟨false,2525283713891⟩⟩, [
        ⟨⟨false,2515498825194⟩,⟨false,2516106167661⟩⟩,
        ⟨⟨true,206035547281⟩,⟨true,205820098575⟩⟩,
        ⟨⟨false,18303681363⟩,⟨false,18336572894⟩⟩, ⟨⟨true,1727122459⟩,⟨true,1722755215⟩⟩,
        ⟨⟨false,168562738⟩,⟨false,169117328⟩⟩, ⟨⟨true,17020001⟩,⟨true,16950815⟩⟩,
        ⟨⟨false,1739137⟩,⟨false,1747760⟩⟩, ⟨⟨true,182297⟩,⟨true,181139⟩⟩,
        ⟨⟨false,19046⟩,⟨false,19301⟩⟩, ⟨⟨true,2127⟩,⟨true,1970⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2524683686233⟩,⟨false,2525283713891⟩⟩,
        ⟨⟨true,206900174295⟩,⟨true,206684663409⟩⟩,
        ⟨⟨false,18388281271⟩,⟨false,18421249538⟩⟩, ⟨⟨true,1735645332⟩,⟨true,1731263250⟩⟩,
        ⟨⟨false,169435730⟩,⟨false,169992588⟩⟩, ⟨⟨true,17111283⟩,⟨true,17041767⟩⟩,
        ⟨⟨false,1748726⟩,⟨false,1757398⟩⟩, ⟨⟨true,183322⟩,⟨true,182162⟩⟩,
        ⟨⟨false,19155⟩,⟨false,19410⟩⟩, ⟨⟨true,2137⟩,⟨true,1981⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2873019110012⟩,⟨false,2873652527949⟩⟩, [
        ⟨⟨false,2863774380917⟩,⟨false,2864415295168⟩⟩,
        ⟨⟨true,211797129875⟩,⟨true,211558136504⟩⟩,
        ⟨⟨false,18422732424⟩,⟨false,18456597539⟩⟩, ⟨⟨true,1729892971⟩,⟨true,1725491159⟩⟩,
        ⟨⟨false,168629250⟩,⟨false,169185063⟩⟩, ⟨⟨true,17021740⟩,⟨true,16952474⟩⟩,
        ⟨⟨false,1739160⟩,⟨false,1747831⟩⟩, ⟨⟨true,182329⟩,⟨true,181123⟩⟩,
        ⟨⟨false,19030⟩,⟨false,19333⟩⟩, ⟨⟨true,2159⟩,⟨true,1954⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2873019110012⟩,⟨false,2873652527949⟩⟩,
        ⟨⟨true,212663135127⟩,⟨true,212424076734⟩⟩,
        ⟨⟨false,18507365779⟩,⟨false,18541307876⟩⟩, ⟨⟨true,1738416699⟩,⟨true,1734000034⟩⟩,
        ⟨⟨false,169502265⟩,⟨false,170060347⟩⟩, ⟨⟨true,17113022⟩,⟨true,17043426⟩⟩,
        ⟨⟨false,1748749⟩,⟨false,1757469⟩⟩, ⟨⟨true,183354⟩,⟨true,182146⟩⟩,
        ⟨⟨false,19139⟩,⟨false,19442⟩⟩, ⟨⟨true,2169⟩,⟨true,1965⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3091675683529⟩,⟨false,3092330897803⟩⟩, [
        ⟨⟨false,3082405020304⟩,⟨false,3083067856106⟩⟩,
        ⟨⟨true,208994662044⟩,⟨true,208741177308⟩⟩,
        ⟨⟨false,18474266218⟩,⟨false,18508537584⟩⟩, ⟨⟨true,1728810460⟩,⟨true,1724395652⟩⟩,
        ⟨⟨false,168653673⟩,⟨false,169209939⟩⟩, ⟨⟨true,17021180⟩,⟨true,16951859⟩⟩,
        ⟨⟨false,1739155⟩,⟨false,1747874⟩⟩, ⟨⟨true,182345⟩,⟨true,181091⟩⟩,
        ⟨⟨false,19014⟩,⟨false,19365⟩⟩, ⟨⟨true,2175⟩,⟨true,1922⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3091675683529⟩,⟨false,3092330897803⟩⟩,
        ⟨⟨true,209860121054⟩,⟨true,209606574632⟩⟩,
        ⟨⟨false,18558911869⟩,⟨false,18593260280⟩⟩, ⟨⟨true,1737333898⟩,⟨true,1732904233⟩⟩,
        ⟨⟨false,169526695⟩,⟨false,170085231⟩⟩, ⟨⟨true,17112462⟩,⟨true,17042811⟩⟩,
        ⟨⟨false,1748744⟩,⟨false,1757512⟩⟩, ⟨⟨true,183370⟩,⟨true,182114⟩⟩,
        ⟨⟨false,19123⟩,⟨false,19474⟩⟩, ⟨⟨true,2185⟩,⟨true,1933⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3224896321405⟩,⟨false,3225575694086⟩⟩, [
        ⟨⟨false,3215501000196⟩,⟨false,3216188314297⟩⟩,
        ⟨⟨true,203356091406⟩,⟨true,203093442561⟩⟩,
        ⟨⟨false,18722778137⟩,⟨false,18757749024⟩⟩, ⟨⟨true,1717453672⟩,⟨true,1712990657⟩⟩,
        ⟨⟨false,169189565⟩,⟨false,169749073⟩⟩, ⟨⟨true,16995199⟩,⟨true,16925640⟩⟩,
        ⟨⟨false,1740425⟩,⟨false,1749200⟩⟩, ⟨⟨true,182303⟩,⟨true,181001⟩⟩,
        ⟨⟨false,18998⟩,⟨false,19397⟩⟩, ⟨⟨true,2191⟩,⟨true,1890⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3224896321405⟩,⟨false,3225575694086⟩⟩,
        ⟨⟨true,204215852539⟩,⟨true,203953150363⟩⟩,
        ⟨⟨false,18807692782⟩,⟨false,18842740560⟩⟩, ⟨⟨true,1725964071⟩,⟨true,1721486164⟩⟩,
        ⟨⟨false,170063236⟩,⟨false,170625014⟩⟩, ⟨⟨true,17086450⟩,⟨true,17016560⟩⟩,
        ⟨⟨false,1750016⟩,⟨false,1758839⟩⟩, ⟨⟨true,183328⟩,⟨true,182024⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19506⟩⟩, ⟨⟨true,2201⟩,⟨true,1901⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3303680880968⟩,⟨false,3304381081437⟩⟩, [
        ⟨⟨false,3294077875796⟩,⟨false,3294786325638⟩⟩,
        ⟨⟨true,197691400420⟩,⟨true,197422841553⟩⟩,
        ⟨⟨false,19136875369⟩,⟨false,19172616498⟩⟩, ⟨⟨true,1686764228⟩,⟨true,1682222154⟩⟩,
        ⟨⟨false,171494024⟩,⟨false,172061545⟩⟩, ⟨⟨true,16819997⟩,⟨true,16749618⟩⟩,
        ⟨⟨false,1753888⟩,⟨false,1762774⟩⟩, ⟨⟨true,181278⟩,⟨true,179923⟩⟩,
        ⟨⟨false,19057⟩,⟨false,19504⟩⟩, ⟨⟨true,2206⟩,⟨true,1857⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3303680880968⟩,⟨false,3304381081437⟩⟩,
        ⟨⟨true,198535770572⟩,⟨true,198267167439⟩⟩,
        ⟨⟨false,19222945936⟩,⟨false,19258763955⟩⟩, ⟨⟨true,1695186723⟩,⟨true,1690629695⟩⟩,
        ⟨⟨false,172374455⟩,⟨false,172944264⟩⟩, ⟨⟨true,16910723⟩,⟨true,16840012⟩⟩,
        ⟨⟨false,1763519⟩,⟨false,1772451⟩⟩, ⟨⟨true,182299⟩,⟨true,180942⟩⟩,
        ⟨⟨false,19166⟩,⟨false,19613⟩⟩, ⟨⟨true,2216⟩,⟨true,1868⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3348905122947⟩,⟨false,3349621095506⟩⟩, [
        ⟨⟨false,3339065572870⟩,⟨false,3339790014876⟩⟩,
        ⟨⟨true,193103056704⟩,⟨true,192830646968⟩⟩,
        ⟨⟨false,19608129543⟩,⟨false,19644555534⟩⟩, ⟨⟨true,1638020470⟩,⟨true,1633380379⟩⟩,
        ⟨⟨false,176570985⟩,⟨false,177151376⟩⟩, ⟨⟨true,16287642⟩,⟨true,16215542⟩⟩,
        ⟨⟨false,1810067⟩,⟨false,1819199⟩⟩, ⟨⟨true,175331⟩,⟨true,173905⟩⟩,
        ⟨⟨false,19671⟩,⟨false,20169⟩⟩, ⟨⟨true,2160⟩,⟨true,1762⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3348905122947⟩,⟨false,3349621095506⟩⟩,
        ⟨⟨true,193922960378⟩,⟨true,193650513034⟩⟩,
        ⟨⟨false,19696748535⟩,⟨false,19733252062⟩⟩, ⟨⟨true,1646175702⟩,⟨true,1641520469⟩⟩,
        ⟨⟨false,177479627⟩,⟨false,178062345⟩⟩, ⟨⟨true,16375369⟩,⟨true,16302930⟩⟩,
        ⟨⟨false,1820017⟩,⟨false,1829197⟩⟩, ⟨⟨true,176318⟩,⟨true,174889⟩⟩,
        ⟨⟨false,19783⟩,⟨false,20280⟩⟩, ⟨⟨true,2169⟩,⟨true,1773⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3170022005284⟩,⟨false,3171378426640⟩⟩, [
        ⟨⟨false,3152133852732⟩,⟨false,3153496493847⟩⟩,
        ⟨⟨true,334496511835⟩,⟨true,334137780557⟩⟩,
        ⟨⟨false,35635276199⟩,⟨false,35697968387⟩⟩, ⟨⟨true,3832259409⟩,⟨true,3822742824⟩⟩,
        ⟨⟨false,412386557⟩,⟨false,413732778⟩⟩, ⟨⟨true,44907955⟩,⟨true,44725235⟩⟩,
        ⟨⟨false,4875239⟩,⟨false,4899412⟩⟩, ⟨⟨true,537115⟩,⟨true,533946⟩⟩,
        ⟨⟨false,58725⟩,⟨false,59165⟩⟩, ⟨⟨true,6561⟩,⟨true,6471⟩⟩,
        ⟨⟨false,696⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3170022005284⟩,⟨false,3171378426640⟩⟩,
        ⟨⟨true,336416241729⟩,⟨true,336056776611⟩⟩,
        ⟨⟨false,35842298493⟩,⟨false,35905229765⟩⟩, ⟨⟨true,3854756878⟩,⟨true,3845196065⟩⟩,
        ⟨⟨false,414834136⟩,⟨false,416187285⟩⟩, ⟨⟨true,45177029⟩,⟨true,44993317⟩⟩,
        ⟨⟨false,4904737⟩,⟨false,4929042⟩⟩, ⟨⟨true,540391⟩,⟨true,537204⟩⟩,
        ⟨⟨false,59088⟩,⟨false,59526⟩⟩, ⟨⟨true,6601⟩,⟨true,6509⟩⟩,
        ⟨⟨false,700⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4823570059457⟩,⟨false,4825516569157⟩⟩, [
        ⟨⟨false,4800736092840⟩,⟨false,4802692073446⟩⟩,
        ⟨⟨true,461420695112⟩,⟨true,460903391084⟩⟩,
        ⟨⟨false,45497238697⟩,⟨false,45581840882⟩⟩, ⟨⟨true,4610507610⟩,⟨true,4598453297⟩⟩,
        ⟨⟨false,474028179⟩,⟨false,475645680⟩⟩, ⟨⟨true,49880329⟩,⟨true,49669836⟩⟩,
        ⟨⟨false,5275275⟩,⟨false,5302245⟩⟩, ⟨⟨true,570020⟩,⟨true,566549⟩⟩,
        ⟨⟨false,61384⟩,⟨false,61890⟩⟩, ⟨⟨true,6811⟩,⟨true,6667⟩⟩,
        ⟨⟨false,692⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4823570059457⟩,⟨false,4825516569157⟩⟩,
        ⟨⟨true,463729612479⟩,⟨true,463211419477⟩⟩,
        ⟨⟨false,45735176209⟩,⟨false,45820064702⟩⟩, ⟨⟨true,4635491801⟩,⟨true,4623386491⟩⟩,
        ⟨⟨false,476676406⟩,⟨false,478301643⟩⟩, ⟨⟨true,50165851⟩,⟨true,49954279⟩⟩,
        ⟨⟨false,5306117⟩,⟨false,5333227⟩⟩, ⟨⟨true,573409⟩,⟨true,569920⟩⟩,
        ⟨⟨false,61759⟩,⟨false,62258⟩⟩, ⟨⟨true,6854⟩,⟨true,6706⟩⟩,
        ⟨⟨false,697⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5657897639541⟩,⟨false,5660083245502⟩⟩, [
        ⟨⟨false,5634091058346⟩,⟨false,5636287301050⟩⟩,
        ⟨⟨true,501078108261⟩,⟨true,500491778509⟩⟩,
        ⟨⟨false,47436768787⟩,⟨false,47527914991⟩⟩, ⟨⟨true,4708620922⟩,⟨true,4696061839⟩⟩,
        ⟨⟨false,479053876⟩,⟨false,480707280⟩⟩, ⟨⟨true,50146554⟩,⟨true,49933584⟩⟩,
        ⟨⟨false,5289324⟩,⟨false,5316489⟩⟩, ⟨⟨true,570812⟩,⟨true,567287⟩⟩,
        ⟨⟨false,61404⟩,⟨false,61958⟩⟩, ⟨⟨true,6843⟩,⟨true,6651⟩⟩,
        ⟨⟨false,676⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5657897639541⟩,⟨false,5660083245502⟩⟩,
        ⟨⟨true,503436005019⟩,⟨true,502848754583⟩⟩,
        ⟨⟨false,47677226573⟩,⟨false,47768665713⟩⟩, ⟨⟨true,4733738018⟩,⟨true,4721127306⟩⟩,
        ⟨⟨false,481709157⟩,⟨false,483370344⟩⟩, ⟨⟨true,50432460⟩,⟨true,50218404⟩⟩,
        ⟨⟨false,5320188⟩,⟨false,5347493⟩⟩, ⟨⟨true,574202⟩,⟨true,570658⟩⟩,
        ⟨⟨false,61779⟩,⟨false,62326⟩⟩, ⟨⟨true,6886⟩,⟨true,6690⟩⟩,
        ⟨⟨false,681⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6065110539532⟩,⟨false,6067384520859⟩⟩, [
        ⟨⟨false,6041224108179⟩,⟨false,6043508898947⟩⟩,
        ⟨⟨true,508372555828⟩,⟨true,507756250389⟩⟩,
        ⟨⟨false,47595620799⟩,⟨false,47688069660⟩⟩, ⟨⟨true,4712482159⟩,⟨true,4699874600⟩⟩,
        ⟨⟨false,479150277⟩,⟨false,480805447⟩⟩, ⟨⟨true,50149157⟩,⟨true,49936088⟩⟩,
        ⟨⟨false,5289371⟩,⟨false,5316585⟩⟩, ⟨⟨true,570844⟩,⟨true,567271⟩⟩,
        ⟨⟨false,61388⟩,⟨false,61990⟩⟩, ⟨⟨true,6875⟩,⟨true,6635⟩⟩,
        ⟨⟨false,660⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6065110539532⟩,⟨false,6067384520859⟩⟩,
        ⟨⟨true,510732374062⟩,⟨true,510115142600⟩⟩,
        ⟨⟨false,47836127033⟩,⟨false,47928869231⟩⟩, ⟨⟨true,4737600538⟩,⟨true,4724941335⟩⟩,
        ⟨⟨false,481805591⟩,⟨false,483468545⟩⟩, ⟨⟨true,50435063⟩,⟨true,50220909⟩⟩,
        ⟨⟨false,5320235⟩,⟨false,5347589⟩⟩, ⟨⟨true,574234⟩,⟨true,570642⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62358⟩⟩, ⟨⟨true,6918⟩,⟨true,6674⟩⟩,
        ⟨⟨false,665⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6257355606016⟩,⟨false,6259672519189⟩⟩, [
        ⟨⟨false,6233448114379⟩,⟨false,6235775943106⟩⟩,
        ⟨⟨true,506061902800⟩,⟨true,505432355189⟩⟩,
        ⟨⟨false,47637468185⟩,⟨false,47730241312⟩⟩, ⟨⟨true,4711608913⟩,⟨true,4698991240⟩⟩,
        ⟨⟨false,479169951⟩,⟨false,480825476⟩⟩, ⟨⟨true,50148711⟩,⟨true,49935589⟩⟩,
        ⟨⟨false,5289363⟩,⟨false,5316625⟩⟩, ⟨⟨true,570861⟩,⟨true,567240⟩⟩,
        ⟨⟨false,61372⟩,⟨false,62022⟩⟩, ⟨⟨true,6892⟩,⟨true,6604⟩⟩,
        ⟨⟨false,644⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6257355606016⟩,⟨false,6259672519189⟩⟩,
        ⟨⟨true,508421280562⟩,⟨true,507790809459⟩⟩,
        ⟨⟨false,47877984341⟩,⟨false,47971050811⟩⟩, ⟨⟨true,4736727057⟩,⟨true,4724057743⟩⟩,
        ⟨⟨false,481825271⟩,⟨false,483488580⟩⟩, ⟨⟨true,50434617⟩,⟨true,50220410⟩⟩,
        ⟨⟨false,5320227⟩,⟨false,5347629⟩⟩, ⟨⟨true,574251⟩,⟨true,570611⟩⟩,
        ⟨⟨false,61747⟩,⟨false,62390⟩⟩, ⟨⟨true,6935⟩,⟨true,6643⟩⟩,
        ⟨⟨false,649⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6345143120749⟩,⟨false,6347488780873⟩⟩, [
        ⟨⟨false,6321153922875⟩,⟨false,6323510711578⟩⟩,
        ⟨⟨true,502358669135⟩,⟨true,501723085043⟩⟩,
        ⟨⟨false,47800343449⟩,⟨false,47893588445⟩⟩, ⟨⟨true,4704165597⟩,⟨true,4691517959⟩⟩,
        ⟨⟨false,479521908⟩,⟨false,481179441⟩⟩, ⟨⟨true,50131578⟩,⟨true,49918300⟩⟩,
        ⟨⟨false,5290195⟩,⟨false,5317514⟩⟩, ⟨⟨true,570842⟩,⟨true,567172⟩⟩,
        ⟨⟨false,61356⟩,⟨false,62054⟩⟩, ⟨⟨true,6908⟩,⟨true,6572⟩⟩,
        ⟨⟨false,628⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6345143120749⟩,⟨false,6347488780873⟩⟩,
        ⟨⟨true,504714313351⟩,⟨true,504077810268⟩⟩,
        ⟨⟨false,48041036239⟩,⟨false,48134574489⟩⟩, ⟨⟨true,4729275133⟩,⟨true,4716575845⟩⟩,
        ⟨⟨false,482177659⟩,⟨false,483842978⟩⟩, ⟨⟨true,50417466⟩,⟨true,50203099⟩⟩,
        ⟨⟨false,5321059⟩,⟨false,5348518⟩⟩, ⟨⟨true,574232⟩,⟨true,570543⟩⟩,
        ⟨⟨false,61731⟩,⟨false,62422⟩⟩, ⟨⟨true,6951⟩,⟨true,6611⟩⟩,
        ⟨⟨false,633⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6383920183574⟩,⟨false,6386282654211⟩⟩, [
        ⟨⟨false,6359827062525⟩,⟨false,6362200809108⟩⟩,
        ⟨⟨true,499547637016⟩,⟨true,498909183660⟩⟩,
        ⟨⟨false,48007553927⟩,⟨false,48101187380⟩⟩, ⟨⟨true,4688674541⟩,⟨true,4675986192⟩⟩,
        ⟨⟨false,480696035⟩,⟨false,482357487⟩⟩, ⟨⟨true,50041430⟩,⟨true,49827738⟩⟩,
        ⟨⟨false,5297184⟩,⟨false,5324582⟩⟩, ⟨⟨true,570311⟩,⟨true,566593⟩⟩,
        ⟨⟨false,61375⟩,⟨false,62121⟩⟩, ⟨⟨true,6924⟩,⟨true,6540⟩⟩,
        ⟨⟨false,612⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6383920183574⟩,⟨false,6386282654211⟩⟩,
        ⟨⟨true,501895512106⟩,⟨true,501256143996⟩⟩,
        ⟨⟨false,48248835577⟩,⟨false,48342762405⟩⟩, ⟨⟨true,4713738847⟩,⟨true,4700998814⟩⟩,
        ⟨⟨false,483355306⟩,⟨false,485024544⟩⟩, ⟨⟨true,50327043⟩,⟨true,50112258⟩⟩,
        ⟨⟨false,5328071⟩,⟨false,5355609⟩⟩, ⟨⟨true,573701⟩,⟨true,569960⟩⟩,
        ⟨⟨false,61750⟩,⟨false,62489⟩⟩, ⟨⟨true,6967⟩,⟨true,6579⟩⟩,
        ⟨⟨false,617⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6400488621574⟩,⟨false,6402860063867⟩⟩, [
        ⟨⟨false,6376306435480⟩,⟨false,6378689225927⟩⟩,
        ⟨⟨true,497843667331⟩,⟨true,497203635106⟩⟩,
        ⟨⟨false,48184990755⟩,⟨false,48278880455⟩⟩, ⟨⟨true,4670065969⟩,⟨true,4657339669⟩⟩,
        ⟨⟨false,482661575⟩,⟨false,484328126⟩⟩, ⟨⟨true,49832363⟩,⟨true,49617999⟩⟩,
        ⟨⟨false,5319558⟩,⟨false,5347079⟩⟩, ⟨⟨true,567922⟩,⟨true,564144⟩⟩,
        ⟨⟨false,61612⟩,⟨false,62408⟩⟩, ⟨⟨true,6920⟩,⟨true,6488⟩⟩,
        ⟨⟨false,596⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6400488621574⟩,⟨false,6402860063867⟩⟩,
        ⟨⟨true,500182200902⟩,⟨true,499541256967⟩⟩,
        ⟨⟨false,48427259070⟩,⟨false,48521442521⟩⟩, ⟨⟨true,4695025315⟩,⟨true,4682247242⟩⟩,
        ⟨⟨false,485332089⟩,⟨false,487006441⟩⟩, ⟨⟨true,50116762⟩,⟨true,49901302⟩⟩,
        ⟨⟨false,5350572⟩,⟨false,5378239⟩⟩, ⟨⟨true,571297⟩,⟨true,567497⟩⟩,
        ⟨⟨false,61989⟩,⟨false,62779⟩⟩, ⟨⟨true,6963⟩,⟨true,6527⟩⟩,
        ⟨⟨false,601⟩,⟨false,994⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,486322450747⟩,⟨false,496894677937⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,486322450747⟩,⟨false,496894677937⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z75B0
