import Discharge.CalEarly.P2Z45D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z45B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z45D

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

private def midA : Iv := ⟨⟨false,14724117292598⟩,⟨false,14726195643206⟩⟩
private def halfA : Iv := ⟨⟨false,3797434925203⟩,⟨false,3797482674918⟩⟩
private def midB : Iv := ⟨⟨false,22531904724840⟩,⟨false,22534098794859⟩⟩
private def halfB : Iv := ⟨⟨false,4010352507034⟩,⟨false,4010420476740⟩⟩
private def midDiff : Iv := ⟨⟨true,7807903151654⟩,⟨true,7807787432240⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3888723694096⟩,⟨true,3888663898171⟩⟩,
    ⟨⟨false,129411333153⟩,⟨false,129411758628⟩⟩, ⟨⟨false,820234497⟩,⟨false,820332469⟩⟩,
    ⟨⟨true,15700557⟩,⟨true,15699536⟩⟩, ⟨⟨true,774591⟩,⟨true,774523⟩⟩,
    ⟨⟨false,14962⟩,⟨false,14967⟩⟩, ⟨⟨false,815⟩,⟨false,818⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3888663423280⟩,⟨false,3888724201463⟩⟩,
    ⟨⟨false,131978789038⟩,⟨false,131979780218⟩⟩, ⟨⟨false,1172930280⟩,⟨false,1173028051⟩⟩,
    ⟨⟨true,13621588⟩,⟨true,13621459⟩⟩, ⟨⟨true,1041319⟩,⟨true,1041221⟩⟩,
    ⟨⟨false,10949⟩,⟨false,10953⟩⟩, ⟨⟨false,1347⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1160389785130⟩,⟨false,1160718836380⟩⟩, [
        ⟨⟨false,1154160844116⟩,⟨false,1154493585278⟩⟩,
        ⟨⟨true,119408830599⟩,⟨true,119303262603⟩⟩,
        ⟨⟨false,12410418993⟩,⟨false,12429358010⟩⟩, ⟨⟨true,1301814082⟩,⟨true,1298941065⟩⟩,
        ⟨⟨false,136762179⟩,⟨false,137164591⟩⟩, ⟨⟨true,14535165⟩,⟨true,14481297⟩⟩,
        ⟨⟨false,1541671⟩,⟨false,1548703⟩⟩, ⟨⟨true,165880⟩,⟨true,164956⟩⟩,
        ⟨⟨false,17719⟩,⟨false,17869⟩⟩, ⟨⟨true,1952⟩,⟨true,1894⟩⟩,
        ⟨⟨false,183⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1160389785130⟩,⟨false,1160718836380⟩⟩,
        ⟨⟨true,120060867958⟩,⟨true,119955236242⟩⟩,
        ⟨⟨false,12479065666⟩,⟨false,12498061669⟩⟩, ⟨⟨true,1309094746⟩,⟨true,1306210057⟩⟩,
        ⟨⟨false,137536064⟩,⟨false,137940350⟩⟩, ⟨⟨true,14618252⟩,⟨true,14564110⟩⟩,
        ⟨⟨false,1550580⟩,⟨false,1557644⟩⟩, ⟨⟨true,166846⟩,⟨true,165917⟩⟩,
        ⟨⟨false,17825⟩,⟨false,17973⟩⟩, ⟨⟨true,1964⟩,⟨true,1905⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1960206910215⟩,⟨false,1960711887995⟩⟩, [
        ⟨⟨false,1951724994902⟩,⟨false,1952235785303⟩⟩,
        ⟨⟨true,178965879395⟩,⟨true,178797442682⟩⟩,
        ⟨⟨false,16903170042⟩,⟨false,16930963627⟩⟩, ⟨⟨true,1646078960⟩,⟨true,1642188440⟩⟩,
        ⟨⟨false,163273991⟩,⟨false,163783449⟩⟩, ⟨⟨true,16614437⟩,⟨true,16549803⟩⟩,
        ⟨⟨false,1704550⟩,⟨false,1712658⟩⟩, ⟨⟨true,178934⟩,⟨true,177876⟩⟩,
        ⟨⟨false,18732⟩,⟨false,18937⟩⟩, ⟨⟨true,2061⟩,⟨true,1954⟩⟩,
        ⟨⟨false,169⟩,⟨false,268⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1960206910215⟩,⟨false,1960711887995⟩⟩,
        ⟨⟨true,179790059963⟩,⟨true,179621548030⟩⟩,
        ⟨⟨false,16985112185⟩,⟨false,17012978017⟩⟩, ⟨⟨true,1654399383⟩,⟨true,1650494805⟩⟩,
        ⟨⟨false,164129567⟩,⟨false,164641192⟩⟩, ⟨⟨true,16704043⟩,⟨true,16639102⟩⟩,
        ⟨⟨false,1713977⟩,⟨false,1722124⟩⟩, ⟨⟨true,179941⟩,⟨true,178879⟩⟩,
        ⟨⟨false,18840⟩,⟨false,19044⟩⟩, ⟨⟨true,2073⟩,⟨true,1965⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2495335233026⟩,⟨false,2495924191353⟩⟩, [
        ⟨⟨false,2486276697301⟩,⟨false,2486872379761⟩⟩,
        ⟨⟨true,203391503022⟩,⟨true,203185643728⟩⟩,
        ⟨⟨false,18053026369⟩,⟨false,18084372650⟩⟩, ⟨⟨true,1702154160⟩,⟨true,1697995089⟩⟩,
        ⟨⟨false,166050576⟩,⟨false,166578670⟩⟩, ⟨⟨true,16756749⟩,⟨true,16690852⟩⟩,
        ⟨⟨false,1711822⟩,⟨false,1720049⟩⟩, ⟨⟨true,179345⟩,⟨true,178234⟩⟩,
        ⟨⟨false,18732⟩,⟨false,18985⟩⟩, ⟨⟨true,2093⟩,⟨true,1938⟩⟩,
        ⟨⟨false,153⟩,⟨false,300⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2495335233026⟩,⟨false,2495924191353⟩⟩,
        ⟨⟨true,204243674792⟩,⟨true,204037734154⟩⟩,
        ⟨⟨false,18136360878⟩,⟨false,18167782406⟩⟩, ⟨⟨true,1710545618⟩,⟨true,1706372193⟩⟩,
        ⟨⟨false,166909813⟩,⟨false,167440092⟩⟩, ⟨⟨true,16846550⟩,⟨true,16780343⟩⟩,
        ⟨⟨false,1721260⟩,⟨false,1729525⟩⟩, ⟨⟨true,180352⟩,⟨true,179237⟩⟩,
        ⟨⟨false,18840⟩,⟨false,19092⟩⟩, ⟨⟨true,2105⟩,⟨true,1949⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2842875856263⟩,⟨false,2843497657203⟩⟩, [
        ⟨⟨false,2833757703172⟩,⟨false,2834386394689⟩⟩,
        ⟨⟨true,209133114612⟩,⟨true,208904703415⟩⟩,
        ⟨⟨false,18171608252⟩,⟨false,18203894026⟩⟩, ⟨⟨true,1704911429⟩,⟨true,1700718892⟩⟩,
        ⟨⟨false,166116764⟩,⟨false,166646049⟩⟩, ⟨⟨true,16758478⟩,⟨true,16692502⟩⟩,
        ⟨⟨false,1711845⟩,⟨false,1720120⟩⟩, ⟨⟨true,179377⟩,⟨true,178218⟩⟩,
        ⟨⟨false,18716⟩,⟨false,19017⟩⟩, ⟨⟨true,2125⟩,⟨true,1922⟩⟩,
        ⟨⟨false,137⟩,⟨false,332⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2842875856263⟩,⟨false,2843497657203⟩⟩,
        ⟨⟨true,209986658339⟩,⟨true,209758162826⟩⟩,
        ⟨⟨false,18254976035⟩,⟨false,18287337303⟩⟩, ⟨⟨true,1713303737⟩,⟨true,1709096837⟩⟩,
        ⟨⟨false,166976025⟩,⟨false,167507493⟩⟩, ⟨⟨true,16848279⟩,⟨true,16781995⟩⟩,
        ⟨⟨false,1721283⟩,⟨false,1729596⟩⟩, ⟨⟨true,180384⟩,⟨true,179221⟩⟩,
        ⟨⟨false,18824⟩,⟨false,19124⟩⟩, ⟨⟨true,2137⟩,⟨true,1933⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3061964224107⟩,⟨false,3062607558791⟩⟩, [
        ⟨⟨false,3052820055255⟩,⟨false,3053470398643⟩⟩,
        ⟨⟨true,206322032427⟩,⟨true,206079684928⟩⟩,
        ⟨⟨false,18223318999⟩,⟨false,18255997762⟩⟩, ⟨⟨true,1703824952⟩,⟨true,1699619774⟩⟩,
        ⟨⟨false,166141279⟩,⟨false,166671012⟩⟩, ⟨⟨true,16757917⟩,⟨true,16691885⟩⟩,
        ⟨⟨false,1711840⟩,⟨false,1720163⟩⟩, ⟨⟨true,179393⟩,⟨true,178186⟩⟩,
        ⟨⟨false,18700⟩,⟨false,19049⟩⟩, ⟨⟨true,2141⟩,⟨true,1890⟩⟩,
        ⟨⟨false,121⟩,⟨false,364⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3061964224107⟩,⟨false,3062607558791⟩⟩,
        ⟨⟨true,207175028048⟩,⟨true,206932599512⟩⟩,
        ⟨⟨false,18306699122⟩,⟨false,18339453440⟩⟩, ⟨⟨true,1712216968⟩,⟨true,1707997426⟩⟩,
        ⟨⟨false,167000548⟩,⟨false,167532462⟩⟩, ⟨⟨true,16847718⟩,⟨true,16781378⟩⟩,
        ⟨⟨false,1721278⟩,⟨false,1729639⟩⟩, ⟨⟨true,180400⟩,⟨true,179189⟩⟩,
        ⟨⟨false,18808⟩,⟨false,19156⟩⟩, ⟨⟨true,2153⟩,⟨true,1901⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3196023433455⟩,⟨false,3196690857378⟩⟩, [
        ⟨⟨false,3186753797765⟩,⟨false,3187428537317⟩⟩,
        ⟨⟨true,200647014754⟩,⟨true,200395798673⟩⟩,
        ⟨⟨false,18473473430⟩,⟨false,18506826245⟩⟩, ⟨⟨true,1692391839⟩,⟨true,1688140061⟩⟩,
        ⟨⟨false,166680816⟩,⟨false,167213694⟩⟩, ⟨⟨true,16731757⟩,⟨true,16665495⟩⟩,
        ⟨⟨false,1713117⟩,⟨false,1721499⟩⟩, ⟨⟨true,179351⟩,⟨true,178096⟩⟩,
        ⟨⟨false,18684⟩,⟨false,19081⟩⟩, ⟨⟨true,2157⟩,⟨true,1858⟩⟩,
        ⟨⟨false,105⟩,⟨false,396⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3196023433455⟩,⟨false,3196690857378⟩⟩,
        ⟨⟨true,201494274836⟩,⟨true,201242985829⟩⟩,
        ⟨⟨false,18557124346⟩,⟨false,18590552564⟩⟩, ⟨⟨true,1700770731⟩,⟨true,1696504548⟩⟩,
        ⟨⟨false,167540733⟩,⟨false,168075804⟩⟩, ⟨⟨true,16821526⟩,⟨true,16754952⟩⟩,
        ⟨⟨false,1722558⟩,⟨false,1730975⟩⟩, ⟨⟨true,180358⟩,⟨true,179099⟩⟩,
        ⟨⟨false,18792⟩,⟨false,19188⟩⟩, ⟨⟨true,2169⟩,⟨true,1869⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3275649284865⟩,⟨false,3276337606783⟩⟩, [
        ⟨⟨false,3266169769991⟩,⟨false,3266865703790⟩⟩,
        ⟨⟨true,194921924682⟩,⟨true,194664943476⟩⟩,
        ⟨⟨false,18891977820⟩,⟨false,18926078697⟩⟩, ⟨⟨true,1661376607⟩,⟨true,1657048243⟩⟩,
        ⟨⟨false,169009651⟩,⟨false,169550306⟩⟩, ⟨⟨true,16554712⟩,⟨true,16487651⟩⟩,
        ⟨⟨false,1726721⟩,⟨false,1735213⟩⟩, ⟨⟨true,178314⟩,⟨true,177008⟩⟩,
        ⟨⟨false,18743⟩,⟨false,19189⟩⟩, ⟨⟨true,2172⟩,⟨true,1825⟩⟩, ⟨⟨false,89⟩,⟨false,428⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3275649284865⟩,⟨false,3276337606783⟩⟩,
        ⟨⟨true,195753631489⟩,⟨true,195496585995⟩⟩,
        ⟨⟨false,18976796807⟩,⟨false,19010973082⟩⟩, ⟨⟨true,1669666680⟩,⟨true,1665323840⟩⟩,
        ⟨⟨false,169876397⟩,⟨false,170419266⟩⟩, ⟨⟨true,16643949⟩,⟨true,16576575⟩⟩,
        ⟨⟨false,1736200⟩,⟨false,1744729⟩⟩, ⟨⟨true,179319⟩,⟨true,178006⟩⟩,
        ⟨⟨false,18852⟩,⟨false,19296⟩⟩, ⟨⟨true,2184⟩,⟨true,1836⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3321557623536⟩,⟨false,3322261856110⟩⟩, [
        ⟨⟨false,3311838048636⟩,⟨false,3312550104482⟩⟩,
        ⟨⟨true,190264662140⟩,⟨true,190003892433⟩⟩,
        ⟨⟨false,19370259483⟩,⟨false,19405030820⟩⟩, ⟨⟨true,1611911359⟩,⟨true,1607487330⟩⟩,
        ⟨⟨false,174161181⟩,⟨false,174714374⟩⟩, ⟨⟨true,16014601⟩,⟨true,15945859⟩⟩,
        ⟨⟨false,1783712⟩,⟨false,1792443⟩⟩, ⟨⟨true,172283⟩,⟨true,170905⟩⟩,
        ⟨⟨false,19366⟩,⟨false,19863⟩⟩, ⟨⟨true,2125⟩,⟨true,1730⟩⟩, ⟨⟨false,74⟩,⟨false,461⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3321557623536⟩,⟨false,3322261856110⟩⟩,
        ⟨⟨true,191071541653⟩,⟨true,190810713694⟩⟩,
        ⟨⟨false,19457664201⟩,⟨false,19492511577⟩⟩, ⟨⟨true,1619930285⟩,⟨true,1615491607⟩⟩,
        ⟨⟨false,175056544⟩,⟨false,175611987⟩⟩, ⟨⟨true,16100796⟩,⟨true,16031738⟩⟩,
        ⟨⟨false,1793515⟩,⟨false,1802287⟩⟩, ⟨⟨true,173254⟩,⟨true,171867⟩⟩,
        ⟨⟨false,19480⟩,⟨false,19974⟩⟩, ⟨⟨true,2137⟩,⟨true,1741⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3114099384380⟩,⟨false,3115422949919⟩⟩, [
        ⟨⟨false,3096545299879⟩,⟨false,3097875264557⟩⟩,
        ⟨⟨true,328422126094⟩,⟨true,328069056953⟩⟩,
        ⟨⟨false,34969446619⟩,⟨false,35031244748⟩⟩, ⟨⟨true,3758724179⟩,⟨true,3749340844⟩⟩,
        ⟨⟨false,404257405⟩,⟨false,405584529⟩⟩, ⟨⟨true,44001057⟩,⟨true,43821002⟩⟩,
        ⟨⟨false,4774245⟩,⟨false,4798048⟩⟩, ⟨⟨true,525739⟩,⟨true,522623⟩⟩,
        ⟨⟨false,57453⟩,⟨false,57880⟩⟩, ⟨⟨true,6414⟩,⟨true,6326⟩⟩,
        ⟨⟨false,678⟩,⟨false,734⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3114099384380⟩,⟨false,3115422949919⟩⟩,
        ⟨⟨true,330304990510⟩,⟨true,329951223023⟩⟩,
        ⟨⟨false,35172389854⟩,⟨false,35234421132⟩⟩, ⟨⟨true,3780766988⟩,⟨true,3771340334⟩⟩,
        ⟨⟨false,406654301⟩,⟨false,407988220⟩⟩, ⟨⟨true,44264436⟩,⟨true,44083398⟩⟩,
        ⟨⟨false,4803097⟩,⟨false,4827040⟩⟩, ⟨⟨true,528943⟩,⟨true,525809⟩⟩,
        ⟨⟨false,57806⟩,⟨false,58239⟩⟩, ⟨⟨true,6453⟩,⟨true,6367⟩⟩,
        ⟨⟨false,683⟩,⟨false,737⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4746475537045⟩,⟨false,4748377082148⟩⟩, [
        ⟨⟨false,4724044876409⟩,⟨false,4725956134005⟩⟩,
        ⟨⟨true,453644523468⟩,⟨true,453134414167⟩⟩,
        ⟨⟨false,44693200407⟩,⟨false,44776718848⟩⟩, ⟨⟨true,4525621123⟩,⟨true,4513722430⟩⟩,
        ⟨⟨false,464963138⟩,⟨false,466559020⟩⟩, ⟨⟨true,48895280⟩,⟨true,48687733⟩⟩,
        ⟨⟨false,5167761⟩,⟨false,5194327⟩⟩, ⟨⟨true,558095⟩,⟨true,554676⟩⟩,
        ⟨⟨false,60064⟩,⟨false,60558⟩⟩, ⟨⟨true,6657⟩,⟨true,6517⟩⟩,
        ⟨⟨false,674⟩,⟨false,779⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4746475537045⟩,⟨false,4748377082148⟩⟩,
        ⟨⟨true,455910891657⟩,⟨true,455399936683⟩⟩,
        ⟨⟨false,44926589939⟩,⟨false,45010387812⟩⟩, ⟨⟨true,4550111529⟩,⟨true,4538162852⟩⟩,
        ⟨⟨false,467557418⟩,⟨false,469160885⟩⟩, ⟨⟨true,49174834⟩,⟨true,48966213⟩⟩,
        ⟨⟨false,5197931⟩,⟨false,5224650⟩⟩, ⟨⟨true,561406⟩,⟨true,557972⟩⟩,
        ⟨⟨false,60427⟩,⟨false,60925⟩⟩, ⟨⟨true,6698⟩,⟨true,6560⟩⟩,
        ⟨⟨false,679⟩,⟨false,782⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5574231853117⟩,⟨false,5576368363851⟩⟩, [
        ⟨⟨false,5550837687496⟩,⟨false,5552985097997⟩⟩,
        ⟨⟨true,492959242688⟩,⟨true,492380326602⟩⟩,
        ⟨⟨false,46614513803⟩,⟨false,46704555578⟩⟩, ⟨⟨true,4622746820⟩,⟨true,4610345334⟩⟩,
        ⟨⟨false,469934711⟩,⟨false,471566318⟩⟩, ⟨⟨true,49158480⟩,⟨true,48948469⟩⟩,
        ⟨⟨false,5181641⟩,⟨false,5208400⟩⟩, ⟨⟨true,558879⟩,⟨true,555404⟩⟩,
        ⟨⟨false,60084⟩,⟨false,60626⟩⟩, ⟨⟨true,6689⟩,⟨true,6501⟩⟩,
        ⟨⟨false,658⟩,⟨false,811⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5574231853117⟩,⟨false,5576368363851⟩⟩,
        ⟨⟨true,495274095909⟩,⟨true,494694303776⟩⟩,
        ⟨⟨false,46850396528⟩,⟨false,46940724263⟩⟩, ⟨⟨true,4647368613⟩,⟨true,4634916527⟩⟩,
        ⟨⟨false,472535958⟩,⟨false,474175199⟩⟩, ⟨⟨true,49438418⟩,⟨true,49227324⟩⟩,
        ⟨⟨false,5211833⟩,⟨false,5238745⟩⟩, ⟨⟨true,562190⟩,⟨true,558701⟩⟩,
        ⟨⟨false,60447⟩,⟨false,60993⟩⟩, ⟨⟨true,6730⟩,⟨true,6544⟩⟩,
        ⟨⟨false,663⟩,⟨false,814⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5980281527587⟩,⟨false,5982505087695⟩⟩, [
        ⟨⟨false,5956807926475⟩,⟨false,5959042563768⟩⟩,
        ⟨⟨true,500222757943⟩,⟨true,499613758576⟩⟩,
        ⟨⟨false,46772531084⟩,⟨false,46863877210⟩⟩, ⟨⟨true,4626584855⟩,⟨true,4614134915⟩⟩,
        ⟨⟨false,470030451⟩,⟨false,471663826⟩⟩, ⟨⟨true,49161063⟩,⟨true,48950954⟩⟩,
        ⟨⟨false,5181688⟩,⟨false,5208495⟩⟩, ⟨⟨true,558911⟩,⟨true,555388⟩⟩,
        ⟨⟨false,60068⟩,⟨false,60658⟩⟩, ⟨⟨true,6721⟩,⟨true,6485⟩⟩,
        ⟨⟨false,642⟩,⟨false,843⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5980281527587⟩,⟨false,5982505087695⟩⟩,
        ⟨⟨true,502539520989⟩,⟨true,501929640343⟩⟩,
        ⟨⟨false,47008461934⟩,⟨false,47100094411⟩⟩, ⟨⟨true,4651207921⟩,⟨true,4638707363⟩⟩,
        ⟨⟨false,472631731⟩,⟨false,474272739⟩⟩, ⟨⟨true,49441001⟩,⟨true,49229809⟩⟩,
        ⟨⟨false,5211880⟩,⟨false,5238840⟩⟩, ⟨⟨true,562222⟩,⟨true,558685⟩⟩,
        ⟨⟨false,60431⟩,⟨false,61025⟩⟩, ⟨⟨true,6762⟩,⟨true,6528⟩⟩,
        ⟨⟨false,647⟩,⟨false,846⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6172960295409⟩,⟨false,6175226364508⟩⟩, [
        ⟨⟨false,6149465561920⟩,⟨false,6151742816007⟩⟩,
        ⟨⟨true,497904650428⟩,⟨true,497282272573⟩⟩,
        ⟨⟨false,46814518998⟩,⟨false,46906193288⟩⟩, ⟨⟨true,4625708701⟩,⟨true,4613248535⟩⟩,
        ⟨⟨false,470050183⟩,⟨false,471683926⟩⟩, ⟨⟨true,49160615⟩,⟨true,48950454⟩⟩,
        ⟨⟨false,5181680⟩,⟨false,5208535⟩⟩, ⟨⟨true,558928⟩,⟨true,555357⟩⟩,
        ⟨⟨false,60052⟩,⟨false,60690⟩⟩, ⟨⟨true,6738⟩,⟨true,6454⟩⟩,
        ⟨⟨false,626⟩,⟨false,875⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6172960295409⟩,⟨false,6175226364508⟩⟩,
        ⟨⟨true,500220971506⟩,⟨true,499597714928⟩⟩,
        ⟨⟨false,47050459803⟩,⟨false,47142420453⟩⟩, ⟨⟨true,4650331534⟩,⟨true,4637820744⟩⟩,
        ⟨⟨false,472651469⟩,⟨false,474292843⟩⟩, ⟨⟨true,49440553⟩,⟨true,49229309⟩⟩,
        ⟨⟨false,5211872⟩,⟨false,5238880⟩⟩, ⟨⟨true,562239⟩,⟨true,558654⟩⟩,
        ⟨⟨false,60415⟩,⟨false,61057⟩⟩, ⟨⟨true,6779⟩,⟨true,6497⟩⟩,
        ⟨⟨false,631⟩,⟨false,878⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6261402947012⟩,⟨false,6263697705702⟩⟩, [
        ⟨⟨false,6237825908111⟩,⟨false,6240132068605⟩⟩,
        ⟨⟨true,494174039620⟩,⟨true,493545525532⟩⟩,
        ⟨⟨false,46978584305⟩,⟨false,47070738246⟩⟩, ⟨⟨true,4618211879⟩,⟨true,4605721220⟩⟩,
        ⟨⟨false,470404615⟩,⟨false,472040400⟩⟩, ⟨⟨true,49143368⟩,⟨true,48933044⟩⟩,
        ⟨⟨false,5182520⟩,⟨false,5209427⟩⟩, ⟨⟨true,558908⟩,⟨true,555287⟩⟩,
        ⟨⟨false,60036⟩,⟨false,60722⟩⟩, ⟨⟨true,6754⟩,⟨true,6422⟩⟩,
        ⟨⟨false,610⟩,⟨false,907⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6261402947012⟩,⟨false,6263697705702⟩⟩,
        ⟨⟨true,496486600206⟩,⟨true,495857211993⟩⟩,
        ⟨⟨false,47214702995⟩,⟨false,47307143198⟩⟩, ⟨⟨true,4642826049⟩,⟨true,4630284759⟩⟩,
        ⟨⟨false,473006334⟩,⟨false,474649752⟩⟩, ⟨⟨true,49423283⟩,⟨true,49211877⟩⟩,
        ⟨⟨false,5212712⟩,⟨false,5239772⟩⟩, ⟨⟨true,562219⟩,⟨true,558584⟩⟩,
        ⟨⟨false,60399⟩,⟨false,61089⟩⟩, ⟨⟨true,6795⟩,⟨true,6465⟩⟩,
        ⟨⟨false,615⟩,⟨false,910⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6300674991640⟩,⟨false,6302986639608⟩⟩, [
        ⟨⟨false,6276992755636⟩,⟨false,6279315956461⟩⟩,
        ⟨⟨true,491327858250⟩,⟨true,490696415081⟩⟩,
        ⟨⟨false,47188331363⟩,⟨false,47280882042⟩⟩, ⟨⟨true,4602535320⟩,⟨true,4590003092⟩⟩,
        ⟨⟨false,471592479⟩,⟨false,473232266⟩⟩, ⟨⟨true,49052193⟩,⟨true,48841446⟩⟩,
        ⟨⟨false,5189585⟩,⟨false,5216574⟩⟩, ⟨⟨true,558372⟩,⟨true,554701⟩⟩,
        ⟨⟨false,60056⟩,⟨false,60790⟩⟩, ⟨⟨true,6770⟩,⟨true,6390⟩⟩,
        ⟨⟨false,594⟩,⟨false,939⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6300674991640⟩,⟨false,6302986639608⟩⟩,
        ⟨⟨true,493632556556⟩,⟨true,493000243618⟩⟩,
        ⟨⟨false,47425045818⟩,⟨false,47517882870⟩⟩, ⟨⟨true,4627103747⟩,⟨true,4614520848⟩⟩,
        ⟨⟨false,474197754⟩,⟨false,475845180⟩⟩, ⟨⟨true,49331828⟩,⟨true,49119997⟩⟩,
        ⟨⟨false,5219801⟩,⟨false,5246941⟩⟩, ⟨⟨true,561682⟩,⟨true,557997⟩⟩,
        ⟨⟨false,60419⟩,⟨false,61157⟩⟩, ⟨⟨true,6811⟩,⟨true,6433⟩⟩,
        ⟨⟨false,599⟩,⟨false,942⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6317544368127⟩,⟨false,6319865085765⟩⟩, [
        ⟨⟨false,6293771511075⟩,⟨false,6296103856306⟩⟩,
        ⟨⟨true,489593534971⟩,⟨true,488960478671⟩⟩,
        ⟨⟨false,47368866053⟩,⟨false,47461679702⟩⟩, ⟨⟨true,4583608447⟩,⟨true,4571037282⟩⟩,
        ⟨⟨false,473590941⟩,⟨false,475235957⟩⟩, ⟨⟨true,48839696⟩,⟨true,48628261⟩⟩,
        ⟨⟨false,5212317⟩,⟨false,5239433⟩⟩, ⟨⟨true,555943⟩,⟨true,552213⟩⟩,
        ⟨⟨false,60301⟩,⟨false,61085⟩⟩, ⟨⟨true,6766⟩,⟨true,6338⟩⟩,
        ⟨⟨false,578⟩,⟨false,971⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6317544368127⟩,⟨false,6319865085765⟩⟩,
        ⟨⟨true,491888731872⟩,⟨true,491254808969⟩⟩,
        ⟨⟨false,47606583705⟩,⟨false,47699684117⟩⟩, ⟨⟨true,4608070192⟩,⟨true,4595448267⟩⟩,
        ⟨⟨false,476207639⟩,⟨false,477860308⟩⟩, ⟨⟨true,49118103⟩,⟨true,48905577⟩⟩,
        ⟨⟨false,5242665⟩,⟨false,5269932⟩⟩, ⟨⟨true,559239⟩,⟨true,555498⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61452⟩⟩, ⟨⟨true,6807⟩,⟨true,6381⟩⟩,
        ⟨⟨false,583⟩,⟨false,974⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,148011180662⟩,⟨true,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,148011180662⟩,⟨true,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z45B0
