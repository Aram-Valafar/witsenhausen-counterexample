import Discharge.CalEarly.P2Z40D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z40B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z40D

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

private def midA : Iv := ⟨⟨false,14703341935144⟩,⟨false,14705420544438⟩⟩
private def halfA : Iv := ⟨⟨false,3796959364025⟩,⟨false,3797007175195⟩⟩
private def midB : Iv := ⟨⟨false,22509975627304⟩,⟨false,22512170065656⟩⟩
private def halfB : Iv := ⟨⟨false,4009674328130⟩,⟨false,4009742346028⟩⟩
private def midDiff : Iv := ⟨⟨true,7806749521220⟩,⟨true,7806633692157⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888126144978⟩,⟨true,3888066400813⟩⟩,
    ⟨⟨false,129407123254⟩,⟨false,129407550140⟩⟩, ⟨⟨false,819254735⟩,⟨false,819352733⟩⟩,
    ⟨⟨true,15710712⟩,⟨true,15709689⟩⟩, ⟨⟨true,773957⟩,⟨true,773889⟩⟩,
    ⟨⟨false,14978⟩,⟨false,14984⟩⟩, ⟨⟨false,814⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888065549387⟩,⟨false,3888127028880⟩⟩,
    ⟨⟨false,131968925893⟩,⟨false,131969918615⟩⟩, ⟨⟨false,1171953408⟩,⟨false,1172051203⟩⟩,
    ⟨⟨true,13622836⟩,⟨true,13622703⟩⟩, ⟨⟨true,1040392⟩,⟨true,1040293⟩⟩,
    ⟨⟨false,10956⟩,⟨false,10960⟩⟩, ⟨⟨false,1345⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1157538013944⟩,⟨false,1157866063722⟩⟩, [
        ⟨⟨false,1151324915082⟩,⟨false,1151656642605⟩⟩,
        ⟨⟨true,119110223937⟩,⟨true,119005005208⟩⟩,
        ⟨⟨false,12378868795⟩,⟨false,12397744089⟩⟩, ⟨⟨true,1298448173⟩,⟨true,1295584897⟩⟩,
        ⟨⟨false,136403245⟩,⟨false,136804279⟩⟩, ⟨⟨true,14496399⟩,⟨true,14442712⟩⟩,
        ⟨⟨false,1537506⟩,⟨false,1544512⟩⟩, ⟨⟨true,165422⟩,⟨true,164503⟩⟩,
        ⟨⟨false,17672⟩,⟨false,17819⟩⟩, ⟨⟨true,1947⟩,⟨true,1889⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1157538013944⟩,⟨false,1157866063722⟩⟩,
        ⟨⟨true,119760575823⟩,⟨true,119655293591⟩⟩,
        ⟨⟨false,12447335231⟩,⟨false,12466267321⟩⟩, ⟨⟨true,1305709415⟩,⟨true,1302834518⟩⟩,
        ⟨⟨false,137175036⟩,⟨false,137577940⟩⟩, ⟨⟨true,14579253⟩,⟨true,14525301⟩⟩,
        ⟨⟨false,1546386⟩,⟨false,1553430⟩⟩, ⟨⟨true,166386⟩,⟨true,165463⟩⟩,
        ⟨⟨false,17776⟩,⟨false,17922⟩⟩, ⟨⟨true,1961⟩,⟨true,1899⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1955937112949⟩,⟨false,1956440632654⟩⟩, [
        ⟨⟨false,1947475285230⟩,⟨false,1947984599937⟩⟩,
        ⟨⟨true,178558315558⟩,⟨true,178390398844⟩⟩,
        ⟨⟨false,16863159735⟩,⟨false,16890865402⟩⟩, ⟨⟨true,1642045719⟩,⟨true,1638167732⟩⟩,
        ⟨⟨false,162862371⟩,⟨false,163370153⟩⟩, ⟨⟨true,16571426⟩,⟨true,16507004⟩⟩,
        ⟨⟨false,1700047⟩,⟨false,1708124⟩⟩, ⟨⟨true,178447⟩,⟨true,177396⟩⟩,
        ⟨⟨false,18682⟩,⟨false,18883⟩⟩, ⟨⟨true,2056⟩,⟨true,1948⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1955937112949⟩,⟨false,1956440632654⟩⟩,
        ⟨⟨true,179380477137⟩,⟨true,179212485455⟩⟩,
        ⟨⟨false,16944895202⟩,⟨false,16972672884⟩⟩, ⟨⟨true,1650344602⟩,⟨true,1646452613⟩⟩,
        ⟨⟨false,163715683⟩,⟨false,164225631⟩⟩, ⟨⟨true,16660785⟩,⟨true,16596067⟩⟩,
        ⟨⟨false,1709440⟩,⟨false,1717567⟩⟩, ⟨⟨true,179453⟩,⟨true,178397⟩⟩,
        ⟨⟨false,18790⟩,⟨false,18993⟩⟩, ⟨⟨true,2070⟩,⟨true,1959⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2490487292422⟩,⟨false,2491074597044⟩⟩, [
        ⟨⟨false,2481449558934⟩,⟨false,2482043568289⟩⟩,
        ⟨⟨true,202955540662⟩,⟨true,202750279207⟩⟩,
        ⟨⟨false,18011593188⟩,⟨false,18042844238⟩⟩, ⟨⟨true,1698047344⟩,⟨true,1693901362⟩⟩,
        ⟨⟨false,165635140⟩,⟨false,166161520⟩⟩, ⟨⟨true,16713535⟩,⟨true,16647850⟩⟩,
        ⟨⟨false,1707309⟩,⟨false,1715504⟩⟩, ⟨⟨true,178857⟩,⟨true,177754⟩⟩,
        ⟨⟨false,18682⟩,⟨false,18931⟩⟩, ⟨⟨true,2088⟩,⟨true,1932⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2490487292422⟩,⟨false,2491074597044⟩⟩,
        ⟨⟨true,203805656769⟩,⟨true,203600314224⟩⟩,
        ⟨⟨false,18094719111⟩,⟨false,18126045156⟩⟩, ⟨⟨true,1706417162⟩,⟨true,1702256879⟩⟩,
        ⟨⟨false,166492102⟩,⟨false,167020671⟩⟩, ⟨⟨true,16803086⟩,⟨true,16737107⟩⟩,
        ⟨⟨false,1716712⟩,⟨false,1724958⟩⟩, ⟨⟨true,179864⟩,⟨true,178755⟩⟩,
        ⟨⟨false,18790⟩,⟨false,19041⟩⟩, ⟨⟨true,2102⟩,⟨true,1943⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2837895879471⟩,⟨false,2838515940723⟩⟩, [
        ⟨⟨false,2828798569101⟩,⟨false,2829425501231⟩⟩,
        ⟨⟨true,208693903728⟩,⟨true,208466121475⟩⟩,
        ⟨⟨false,18130095033⟩,⟨false,18162284331⟩⟩, ⟨⟨true,1700802488⟩,⟨true,1696623084⟩⟩,
        ⟨⟨false,165701274⟩,⟨false,166228839⟩⟩, ⟨⟨true,16715262⟩,⟨true,16649499⟩⟩,
        ⟨⟨false,1707332⟩,⟨false,1715575⟩⟩, ⟨⟨true,178889⟩,⟨true,177738⟩⟩,
        ⟨⟨false,18666⟩,⟨false,18963⟩⟩, ⟨⟨true,2120⟩,⟨true,1916⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2837895879471⟩,⟨false,2838515940723⟩⟩,
        ⟨⟨true,209545390741⟩,⟨true,209317524425⟩⟩,
        ⟨⟨false,18213254203⟩,⟨false,18245518736⟩⟩, ⟨⟨true,1709173157⟩,⟨true,1704979435⟩⟩,
        ⟨⟨false,166558257⟩,⟨false,167088015⟩⟩, ⟨⟨true,16804814⟩,⟨true,16738756⟩⟩,
        ⟨⟨false,1716735⟩,⟨false,1725029⟩⟩, ⟨⟨true,179896⟩,⟨true,178739⟩⟩,
        ⟨⟨false,18774⟩,⟨false,19073⟩⟩, ⟨⟨true,2134⟩,⟨true,1927⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3057056212302⟩,⟨false,3057697766272⟩⟩, [
        ⟨⟨false,3047932871996⟩,⟨false,3048581414874⟩⟩,
        ⟨⟨true,205881426211⟩,⟨true,205639715946⟩⟩,
        ⟨⟨false,18181834250⟩,⟨false,18214416490⟩⟩, ⟨⟨true,1699715378⟩,⟨true,1695523333⟩⟩,
        ⟨⟨false,165725804⟩,⟨false,166253816⟩⟩, ⟨⟨true,16714701⟩,⟨true,16648882⟩⟩,
        ⟨⟨false,1707327⟩,⟨false,1715618⟩⟩, ⟨⟨true,178905⟩,⟨true,177706⟩⟩,
        ⟨⟨false,18650⟩,⟨false,18995⟩⟩, ⟨⟨true,2136⟩,⟨true,1884⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3057056212302⟩,⟨false,3057697766272⟩⟩,
        ⟨⟨true,206732364802⟩,⟨true,206490573751⟩⟩,
        ⟨⟨false,18265005767⟩,⟨false,18297663303⟩⟩, ⟨⟨true,1708085754⟩,⟨true,1703879392⟩⟩,
        ⟨⟨false,166582793⟩,⟨false,167113000⟩⟩, ⟨⟨true,16804253⟩,⟨true,16738139⟩⟩,
        ⟨⟨false,1716730⟩,⟨false,1725072⟩⟩, ⟨⟨true,179912⟩,⟨true,178707⟩⟩,
        ⟨⟨false,18758⟩,⟨false,19105⟩⟩, ⟨⟨true,2150⟩,⟨true,1895⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3191255488556⟩,⟨false,3191921125195⟩⟩, [
        ⟨⟨false,3182006545105⟩,⟨false,3182679477590⟩⟩,
        ⟨⟨true,200200344006⟩,⟨true,199949762821⟩⟩,
        ⟨⟨false,18432261070⟩,⟨false,18465517474⟩⟩, ⟨⟨true,1688269652⟩,⟨true,1684030975⟩⟩,
        ⟨⟨false,166265941⟩,⟨false,166797103⟩⟩, ⟨⟨true,16688513⟩,⟨true,16622460⟩⟩,
        ⟨⟨false,1708607⟩,⟨false,1716954⟩⟩, ⟨⟨true,178863⟩,⟨true,177616⟩⟩,
        ⟨⟨false,18634⟩,⟨false,19027⟩⟩, ⟨⟨true,2152⟩,⟨true,1852⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3191255488556⟩,⟨false,3191921125195⟩⟩,
        ⟨⟨true,201045540735⟩,⟨true,200794886886⟩⟩,
        ⟨⟨false,18515703680⟩,⟨false,18549035229⟩⟩, ⟨⟨true,1696626884⟩,⟨true,1692373857⟩⟩,
        ⟨⟨false,167123584⟩,⟨false,167656941⟩⟩, ⟨⟨true,16778033⟩,⟨true,16711683⟩⟩,
        ⟨⟨false,1718011⟩,⟨false,1726408⟩⟩, ⟨⟨true,179870⟩,⟨true,178617⟩⟩,
        ⟨⟨false,18742⟩,⟨false,19137⟩⟩, ⟨⟨true,2166⟩,⟨true,1863⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3271022207083⟩,⟨false,3271708758531⟩⟩, [
        ⟨⟨false,3261563015658⟩,⟨false,3262257159428⟩⟩,
        ⟨⟨true,194465154247⟩,⟨true,194208801213⟩⟩,
        ⟨⟨false,18851501444⟩,⟨false,18885506626⟩⟩, ⟨⟨true,1657200087⟩,⟨true,1652884750⟩⟩,
        ⟨⟨false,168598837⟩,⟨false,169137785⟩⟩, ⟨⟨true,16511160⟩,⟨true,16444308⟩⟩,
        ⟨⟨false,1722235⟩,⟨false,1730690⟩⟩, ⟨⟨true,177826⟩,⟨true,176524⟩⟩,
        ⟨⟨false,18694⟩,⟨false,19135⟩⟩, ⟨⟨true,2167⟩,⟨true,1819⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3271022207083⟩,⟨false,3271708758531⟩⟩,
        ⟨⟨true,195294770471⟩,⟨true,195038353424⟩⟩,
        ⟨⟨false,18936114159⟩,⟨false,18970194482⟩⟩, ⟨⟨true,1665468341⟩,⟨true,1661138590⟩⟩,
        ⟨⟨false,169463320⟩,⟨false,170004481⟩⟩, ⟨⟨true,16600149⟩,⟨true,16532997⟩⟩,
        ⟨⟨false,1731678⟩,⟨false,1740185⟩⟩, ⟨⟨true,178829⟩,⟨true,177523⟩⟩,
        ⟨⟨false,18802⟩,⟨false,19245⟩⟩, ⟨⟨true,2181⟩,⟨true,1830⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3317045380366⟩,⟨false,3317747869912⟩⟩, [
        ⟨⟨false,3307345537902⟩,⟨false,3308055831460⟩⟩,
        ⟨⟨true,189796330973⟩,⟨true,189536181803⟩⟩,
        ⟨⟨false,19330961104⟩,⟨false,19365637958⟩⟩, ⟨⟨true,1607613979⟩,⟨true,1603202822⟩⟩,
        ⟨⟨false,173762848⟩,⟨false,174314353⟩⟩, ⟨⟨true,15969751⟩,⟨true,15901216⟩⟩,
        ⟨⟨false,1779362⟩,⟨false,1788058⟩⟩, ⟨⟨true,171779⟩,⟨true,170406⟩⟩,
        ⟨⟨false,19317⟩,⟨false,19811⟩⟩, ⟨⟨true,2120⟩,⟨true,1724⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3317045380366⟩,⟨false,3317747869912⟩⟩,
        ⟨⟨true,190601059313⟩,⟨true,190340852092⟩⟩,
        ⟨⟨false,19418165811⟩,⟨false,19452918447⟩⟩, ⟨⟨true,1615610436⟩,⟨true,1611184689⟩⟩,
        ⟨⟨false,174656017⟩,⟨false,175209771⟩⟩, ⟨⟨true,16055693⟩,⟨true,15986852⟩⟩,
        ⟨⟨false,1789129⟩,⟨false,1797878⟩⟩, ⟨⟨true,172747⟩,⟨true,171370⟩⟩,
        ⟨⟨false,19430⟩,⟨false,19926⟩⟩, ⟨⟨true,2134⟩,⟨true,1735⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3104892753188⟩,⟨false,3106211292384⟩⟩, [
        ⟨⟨false,3087393537140⟩,⟨false,3088718676914⟩⟩,
        ⟨⟨true,327423349940⟩,⟨true,327069509900⟩⟩,
        ⟨⟨false,34859739668⟩,⟨false,34921745412⟩⟩, ⟨⟨true,3746660340⟩,⟨true,3737242520⟩⟩,
        ⟨⟨false,402917131⟩,⟨false,404249163⟩⟩, ⟨⟨true,43852580⟩,⟨true,43671880⟩⟩,
        ⟨⟨false,4757582⟩,⟨false,4781470⟩⟩, ⟨⟨true,523880⟩,⟨true,520756⟩⟩,
        ⟨⟨false,57243⟩,⟨false,57676⟩⟩, ⟨⟨true,6392⟩,⟨true,6303⟩⟩,
        ⟨⟨false,676⟩,⟨false,730⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3104892753188⟩,⟨false,3106211292384⟩⟩,
        ⟨⟨true,329300147729⟩,⟨true,328945624205⟩⟩,
        ⟨⟨false,35062012372⟩,⟨false,35124250337⟩⟩, ⟨⟨true,3768628500⟩,⟨true,3759167392⟩⟩,
        ⟨⟨false,405305693⟩,⟨false,406644514⟩⟩, ⟨⟨true,44115024⟩,⟨true,43933339⟩⟩,
        ⟨⟨false,4786329⟩,⟨false,4810356⟩⟩, ⟨⟨true,527074⟩,⟨true,523928⟩⟩,
        ⟨⟨false,57595⟩,⟨false,58025⟩⟩, ⟨⟨true,6430⟩,⟨true,6340⟩⟩,
        ⟨⟨false,681⟩,⟨false,735⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4733773442577⟩,⟨false,4735668107410⟩⟩, [
        ⟨⟨false,4711409038011⟩,⟨false,4713313692941⟩⟩,
        ⟨⟨true,452365358397⟩,⟨true,451853850622⟩⟩,
        ⟨⟨false,44560629331⟩,⟨false,44644458240⟩⟩, ⟨⟨true,4511693548⟩,⟨true,4499748452⟩⟩,
        ⟨⟨false,463467810⟩,⟨false,465069813⟩⟩, ⟨⟨true,48734011⟩,⟨true,48525700⟩⟩,
        ⟨⟨false,5150017⟩,⟨false,5176677⟩⟩, ⟨⟨true,556143⟩,⟨true,552719⟩⟩,
        ⟨⟨false,59847⟩,⟨false,60344⟩⟩, ⟨⟨true,6635⟩,⟨true,6494⟩⟩,
        ⟨⟨false,672⟩,⟨false,775⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4733773442577⟩,⟨false,4735668107410⟩⟩,
        ⟨⟨true,454624721584⟩,⟨true,454112386825⟩⟩,
        ⟨⟨false,44793271050⟩,⟨false,44877378308⟩⟩, ⟨⟨true,4536102866⟩,⟨true,4524107823⟩⟩,
        ⟨⟨false,466053217⟩,⟨false,467662801⟩⟩, ⟨⟨true,49012586⟩,⟨true,48803197⟩⟩,
        ⟨⟨false,5180074⟩,⟨false,5206894⟩⟩, ⟨⟨true,559447⟩,⟨true,556000⟩⟩,
        ⟨⟨false,60208⟩,⟨false,60704⟩⟩, ⟨⟨true,6674⟩,⟨true,6532⟩⟩,
        ⟨⟨false,677⟩,⟨false,780⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5560441763275⟩,⟨false,5562570755290⟩⟩, [
        ⟨⟨false,5537115349870⟩,⟨false,5539255543576⟩⟩,
        ⟨⟨true,491623593405⟩,⟨true,491042872715⟩⟩,
        ⟨⟨false,46478909118⟩,⟨false,46569299823⟩⟩, ⟨⟨true,4608657532⟩,⟨true,4596206905⟩⟩,
        ⟨⟨false,468430336⟩,⟨false,470068246⟩⟩, ⟨⟨true,48996719⟩,⟨true,48785932⟩⟩,
        ⟨⟨false,5163868⟩,⟨false,5190721⟩⟩, ⟨⟨true,556926⟩,⟨true,553447⟩⟩,
        ⟨⟨false,59867⟩,⟨false,60412⟩⟩, ⟨⟨true,6667⟩,⟨true,6478⟩⟩,
        ⟨⟨false,656⟩,⟨false,807⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5560441763275⟩,⟨false,5562570755290⟩⟩,
        ⟨⟨true,493931359653⟩,⟨true,493349782333⟩⟩,
        ⟨⟨false,46714039554⟩,⟨false,46804715128⟩⟩, ⟨⟨true,4633197989⟩,⟨true,4620696793⟩⟩,
        ⟨⟨false,471022698⟩,⟨false,472668236⟩⟩, ⟨⟨true,49275675⟩,⟨true,49063804⟩⟩,
        ⟨⟨false,5193944⟩,⟨false,5220959⟩⟩, ⟨⟨true,560231⟩,⟨true,556728⟩⟩,
        ⟨⟨false,60228⟩,⟨false,60772⟩⟩, ⟨⟨true,6706⟩,⟨true,6516⟩⟩,
        ⟨⟨false,661⟩,⟨false,812⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5966298330604⟩,⟨false,5968514160278⟩⟩, [
        ⟨⟨false,5942892548520⟩,⟨false,5945119761940⟩⟩,
        ⟨⟨true,498882085454⟩,⟨true,498271047670⟩⟩,
        ⟨⟨false,46636784178⟩,⟨false,46728487224⟩⟩, ⟨⟨true,4612491852⟩,⟨true,4599992518⟩⟩,
        ⟨⟨false,468525965⟩,⟨false,470165647⟩⟩, ⟨⟨true,48999299⟩,⟨true,48788413⟩⟩,
        ⟨⟨false,5163915⟩,⟨false,5190816⟩⟩, ⟨⟨true,556958⟩,⟨true,553431⟩⟩,
        ⟨⟨false,59851⟩,⟨false,60444⟩⟩, ⟨⟨true,6699⟩,⟨true,6462⟩⟩,
        ⟨⟨false,640⟩,⟨false,839⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5966298330604⟩,⟨false,5968514160278⟩⟩,
        ⟨⟨true,501191759580⟩,⟨true,500579859984⟩⟩,
        ⟨⟨false,46871962685⟩,⟨false,46963950986⟩⟩, ⟨⟨true,4637033585⟩,⟨true,4624483659⟩⟩,
        ⟨⟨false,471118359⟩,⟨false,472765671⟩⟩, ⟨⟨true,49278257⟩,⟨true,49066286⟩⟩,
        ⟨⟨false,5193991⟩,⟨false,5221054⟩⟩, ⟨⟨true,560263⟩,⟨true,556712⟩⟩,
        ⟨⟨false,60212⟩,⟨false,60804⟩⟩, ⟨⟨true,6738⟩,⟨true,6500⟩⟩,
        ⟨⟨false,645⟩,⟨false,844⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6159049379453⟩,⟨false,6161307650726⟩⟩, [
        ⟨⟨false,6135622452334⟩,⟨false,6137892216689⟩⟩,
        ⟨⟨true,496562785775⟩,⟨true,495938244252⟩⟩,
        ⟨⟨false,46678794306⟩,⟨false,46770828652⟩⟩, ⟨⟨true,4611615250⟩,⟨true,4599105595⟩⟩,
        ⟨⟨false,468545708⟩,⟨false,470185757⟩⟩, ⟨⟨true,48998851⟩,⟨true,48787913⟩⟩,
        ⟨⟨false,5163907⟩,⟨false,5190856⟩⟩, ⟨⟨true,556975⟩,⟨true,553400⟩⟩,
        ⟨⟨false,59835⟩,⟨false,60476⟩⟩, ⟨⟨true,6716⟩,⟨true,6431⟩⟩,
        ⟨⟨false,624⟩,⟨false,871⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6159049379453⟩,⟨false,6161307650726⟩⟩,
        ⟨⟨true,498872017678⟩,⟨true,498246616911⟩⟩,
        ⟨⟨false,46913982775⟩,⟨false,47006302382⟩⟩, ⟨⟨true,4636156746⟩,⟨true,4623596501⟩⟩,
        ⟨⟨false,471138108⟩,⟨false,472785788⟩⟩, ⟨⟨true,49277809⟩,⟨true,49065786⟩⟩,
        ⟨⟨false,5193983⟩,⟨false,5221094⟩⟩, ⟨⟨true,560280⟩,⟨true,556681⟩⟩,
        ⟨⟨false,60196⟩,⟨false,60836⟩⟩, ⟨⟨true,6755⟩,⟨true,6469⟩⟩,
        ⟨⟨false,629⟩,⟨false,876⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6247601504378⟩,⟨false,6249888459928⟩⟩, [
        ⟨⟨false,6224092170697⟩,⟨false,6226390838762⟩⟩,
        ⟨⟨true,492827622986⟩,⟨true,492196881175⟩⟩,
        ⟨⟨false,46843056549⟩,⟨false,46935575840⟩⟩, ⟨⟨true,4604109617⟩,⟨true,4591569117⟩⟩,
        ⟨⟨false,468900545⟩,⟨false,470542659⟩⟩, ⟨⟨true,48981583⟩,⟨true,48770484⟩⟩,
        ⟨⟨false,5164747⟩,⟨false,5191748⟩⟩, ⟨⟨true,556955⟩,⟨true,553330⟩⟩,
        ⟨⟨false,59819⟩,⟨false,60508⟩⟩, ⟨⟨true,6732⟩,⟨true,6399⟩⟩,
        ⟨⟨false,608⟩,⟨false,903⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6247601504378⟩,⟨false,6249888459928⟩⟩,
        ⟨⟨true,495133089871⟩,⟨true,494501493472⟩⟩,
        ⟨⟨false,47078423107⟩,⟨false,47171227569⟩⟩, ⟨⟨true,4628642438⟩,⟨true,4616051339⟩⟩,
        ⟨⟨false,471493381⟩,⟨false,473143126⟩⟩, ⟨⟨true,49260519⟩,⟨true,49048335⟩⟩,
        ⟨⟨false,5194825⟩,⟨false,5221990⟩⟩, ⟨⟨true,560260⟩,⟨true,556611⟩⟩,
        ⟨⟨false,60180⟩,⟨false,60868⟩⟩, ⟨⟨true,6771⟩,⟨true,6437⟩⟩,
        ⟨⟨false,613⟩,⟨false,908⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6286956507314⟩,⟨false,6289260368538⟩⟩, [
        ⟨⟨false,6263341762266⟩,⟨false,6265657489196⟩⟩,
        ⟨⟨true,489975561305⟩,⟨true,489341859099⟩⟩,
        ⟨⟨false,47053227190⟩,⟨false,47146147677⟩⟩, ⟨⟨true,4588402138⟩,⟨true,4575819589⟩⟩,
        ⟨⟨false,470090694⟩,⟨false,471736858⟩⟩, ⟨⟨true,48890237⟩,⟨true,48678708⟩⟩,
        ⟨⟨false,5171826⟩,⟨false,5198909⟩⟩, ⟨⟨true,556418⟩,⟨true,552743⟩⟩,
        ⟨⟨false,59839⟩,⟨false,60576⟩⟩, ⟨⟨true,6748⟩,⟨true,6367⟩⟩,
        ⟨⟨false,592⟩,⟨false,935⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6286956507314⟩,⟨false,6289260368538⟩⟩,
        ⟨⟨true,492273150262⟩,⟨true,491638597914⟩⟩,
        ⟨⟨false,47289190670⟩,⟨false,47382396442⟩⟩, ⟨⟨true,4612889129⟩,⟨true,4600255942⟩⟩,
        ⟨⟨false,472687095⟩,⟨false,474340895⟩⟩, ⟨⟨true,49168894⟩,⟨true,48956281⟩⟩,
        ⟨⟨false,5201927⟩,⟨false,5229173⟩⟩, ⟨⟨true,559721⟩,⟨true,556024⟩⟩,
        ⟨⟨false,60200⟩,⟨false,60936⟩⟩, ⟨⟨true,6787⟩,⟨true,6405⟩⟩,
        ⟨⟨false,597⟩,⟨false,940⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6303876475138⟩,⟨false,6306189424455⟩⟩, [
        ⟨⟨false,6280170847050⟩,⟨false,6282495738160⟩⟩,
        ⟨⟨true,488236140363⟩,⟨true,487600809975⟩⟩,
        ⟨⟨false,47234281607⟩,⟨false,47327468094⟩⟩, ⟨⟨true,4569421915⟩,⟨true,4556799976⟩⟩,
        ⟨⟨false,472094666⟩,⟨false,473746125⟩⟩, ⟨⟨true,48677169⟩,⟨true,48464941⟩⟩,
        ⟨⟨false,5194616⟩,⟨false,5221827⟩⟩, ⟨⟨true,553984⟩,⟨true,550251⟩⟩,
        ⟨⟨false,60084⟩,⟨false,60871⟩⟩, ⟨⟨true,6744⟩,⟨true,6315⟩⟩,
        ⟨⟨false,576⟩,⟨false,967⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6303876475138⟩,⟨false,6306189424455⟩⟩,
        ⟨⟨true,490524201025⟩,⟨true,489888023721⟩⟩,
        ⟨⟨false,47471251070⟩,⟨false,47564723220⟩⟩, ⟨⟨true,4593801935⟩,⟨true,4581129267⟩⟩,
        ⟨⟨false,474702523⟩,⟨false,476361629⟩⟩, ⟨⟨true,48954592⟩,⟨true,48741280⟩⟩,
        ⟨⟨false,5224852⟩,⟨false,5252225⟩⟩, ⟨⟨true,557272⟩,⟨true,553516⟩⟩,
        ⟨⟨false,60447⟩,⟨false,61231⟩⟩, ⟨⟨true,6783⟩,⟨true,6353⟩⟩,
        ⟨⟨false,581⟩,⟨false,972⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,253733452564⟩,⟨true,243161225374⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,253733452564⟩,⟨true,243161225374⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z40B0
