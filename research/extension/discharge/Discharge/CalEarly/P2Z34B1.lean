import Discharge.CalEarly.P2Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z34B1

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

private def midA : Iv := ⟨⟨false,14680492030619⟩,⟨false,14682570924482⟩⟩
private def halfA : Iv := ⟨⟨false,3796436957246⟩,⟨false,3796484836033⟩⟩
private def midB : Iv := ⟨⟨false,22485857877127⟩,⟨false,22488052720702⟩⟩
private def halfB : Iv := ⟨⟨false,4008928889257⟩,⟨false,4008996960191⟩⟩
private def midDiff : Iv := ⟨⟨true,7805481796222⟩,⟨true,7805365846506⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887469421969⟩,⟨true,3887409767336⟩⟩,
    ⟨⟨false,129402508601⟩,⟨false,129402937041⟩⟩, ⟨⟨false,818176699⟩,⟨false,818274725⟩⟩,
    ⟨⟨true,15721908⟩,⟨true,15720882⟩⟩, ⟨⟨true,773259⟩,⟨true,773191⟩⟩,
    ⟨⟨false,14997⟩,⟨false,15003⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887408469086⟩,⟨false,3887470752703⟩⟩,
    ⟨⟨false,131958094265⟩,⟨false,131959088683⟩⟩, ⟨⟨false,1170879120⟩,⟨false,1170976942⟩⟩,
    ⟨⟨true,13624232⟩,⟨true,13624097⟩⟩, ⟨⟨true,1039373⟩,⟨true,1039274⟩⟩,
    ⟨⟨false,10965⟩,⟨false,10969⟩⟩, ⟨⟨false,1343⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1154410625491⟩,⟨false,1154737578071⟩⟩, [
        ⟨⟨false,1148208453034⟩,⟨false,1148539067680⟩⟩,
        ⟨⟨true,118844427748⟩,⟨true,118739608535⟩⟩,
        ⟨⟨false,12357092924⟩,⟨false,12375902612⟩⟩, ⟨⟨true,1296763759⟩,⟨true,1293909224⟩⟩,
        ⟨⟨false,136289700⟩,⟨false,136689694⟩⟩, ⟨⟨true,14490855⟩,⟨true,14437285⟩⟩,
        ⟨⟨false,1537625⟩,⟨false,1544619⟩⟩, ⟨⟨true,165510⟩,⟨true,164590⟩⟩,
        ⟨⟨false,17691⟩,⟨false,17833⟩⟩, ⟨⟨true,1950⟩,⟨true,1891⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1154410625491⟩,⟨false,1154737578071⟩⟩,
        ⟨⟨true,119493938960⟩,⟨true,119389056193⟩⟩,
        ⟨⟨false,12425502402⟩,⟨false,12444368763⟩⟩, ⟨⟨true,1304022264⟩,⟨true,1301156120⟩⟩,
        ⟨⟨false,137061548⟩,⟨false,137463412⟩⟩, ⟨⟨true,14573757⟩,⟨true,14519916⟩⟩,
        ⟨⟨false,1546513⟩,⟨false,1553545⟩⟩, ⟨⟨true,166474⟩,⟨true,165551⟩⟩,
        ⟨⟨false,17793⟩,⟨false,17940⟩⟩, ⟨⟨true,1963⟩,⟨true,1902⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1951253548089⟩,⟨false,1951755470097⟩⟩, [
        ⟨⟨false,1942804085910⟩,⟨false,1943311780757⟩⟩,
        ⟨⟨true,178215836808⟩,⟨true,178048521054⟩⟩,
        ⟨⟨false,16838519663⟩,⟨false,16866136418⟩⟩, ⟨⟨true,1640358071⟩,⟨true,1636490861⟩⟩,
        ⟨⟨false,162765222⟩,⟨false,163271825⟩⟩, ⟨⟨true,16568421⟩,⟨true,16504122⟩⟩,
        ⟨⟨false,1700463⟩,⟨false,1708531⟩⟩, ⟨⟨true,178566⟩,⟨true,177515⟩⟩,
        ⟨⟨false,18705⟩,⟨false,18903⟩⟩, ⟨⟨true,2059⟩,⟨true,1950⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1951253548089⟩,⟨false,1951755470097⟩⟩,
        ⟨⟨true,179037156943⟩,⟨true,178869766130⟩⟩,
        ⟨⟨false,16920206380⟩,⟨false,16947895015⟩⟩, ⟨⟨true,1648655491⟩,⟨true,1644774290⟩⟩,
        ⟨⟨false,163618745⟩,⟨false,164127506⟩⟩, ⟨⟨true,16657846⟩,⟨true,16593244⟩⟩,
        ⟨⟨false,1709868⟩,⟨false,1717981⟩⟩, ⟨⟨true,179571⟩,⟨true,178518⟩⟩,
        ⟨⟨false,18809⟩,⟨false,19012⟩⟩, ⟨⟨true,2072⟩,⟨true,1962⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2485168810209⟩,⟨false,2485754302617⟩⟩, [
        ⟨⟨false,2476142904530⟩,⟨false,2476735077979⟩⟩,
        ⟨⟨true,202610757557⟩,⟨true,202406193805⟩⟩,
        ⟨⟨false,17988030849⟩,⟨false,18019187534⟩⟩, ⟨⟨true,1696466238⟩,⟨true,1692331167⟩⟩,
        ⟨⟨false,165545899⟩,⟨false,166071107⟩⟩, ⟨⟨true,16711062⟩,⟨true,16645498⟩⟩,
        ⟨⟨false,1707761⟩,⟨false,1715946⟩⟩, ⟨⟨true,178979⟩,⟨true,177875⟩⟩,
        ⟨⟨false,18705⟩,⟨false,18951⟩⟩, ⟨⟨true,2091⟩,⟨true,1934⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2485168810209⟩,⟨false,2485754302617⟩⟩,
        ⟨⟨true,203460085596⟩,⟨true,203255440655⟩⟩,
        ⟨⟨false,18071111978⟩,⟨false,18102343533⟩⟩, ⟨⟨true,1704834860⟩,⟨true,1700685498⟩⟩,
        ⟨⟨false,166403090⟩,⟨false,166930478⟩⟩, ⟨⟨true,16800682⟩,⟨true,16734811⟩⟩,
        ⟨⟨false,1717174⟩,⟨false,1725407⟩⟩, ⟨⟨true,179984⟩,⟨true,178879⟩⟩,
        ⟨⟨false,18809⟩,⟨false,19060⟩⟩, ⟨⟨true,2104⟩,⟨true,1946⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2832432299722⟩,⟨false,2833050454432⟩⟩, [
        ⟨⟨false,2823346550175⟩,⟨false,2823971552422⟩⟩,
        ⟨⟨true,208364384084⟩,⟨true,208137342235⟩⟩,
        ⟨⟨false,18107065822⟩,⟨false,18139161485⟩⟩, ⟨⟨true,1699238518⟩,⟨true,1695069933⟩⟩,
        ⟨⟨false,165612563⟩,⟨false,166138965⟩⟩, ⟨⟨true,16712805⟩,⟨true,16647162⟩⟩,
        ⟨⟨false,1707784⟩,⟨false,1716018⟩⟩, ⟨⟨true,179011⟩,⟨true,177859⟩⟩,
        ⟨⟨false,18689⟩,⟨false,18983⟩⟩, ⟨⟨true,2123⟩,⟨true,1918⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2832432299722⟩,⟨false,2833050454432⟩⟩,
        ⟨⟨true,209215091572⟩,⟨true,208987965564⟩⟩,
        ⟨⟨false,18190180461⟩,⟨false,18222351242⟩⟩, ⟨⟨true,1707607997⟩,⟨true,1703425110⟩⟩,
        ⟨⟨false,166469775⟩,⟨false,166998358⟩⟩, ⟨⟨true,16802426⟩,⟨true,16736477⟩⟩,
        ⟨⟨false,1717197⟩,⟨false,1725479⟩⟩, ⟨⟨true,180016⟩,⟨true,178863⟩⟩,
        ⟨⟨false,18793⟩,⟨false,19092⟩⟩, ⟨⟨true,2136⟩,⟨true,1930⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3051671794234⟩,⟨false,3052311396582⟩⟩, [
        ⟨⟨false,3042560152324⟩,⟨false,3043206719308⟩⟩,
        ⟨⟨true,205562262354⟩,⟨true,205321307784⟩⟩,
        ⟨⟨false,18158531537⟩,⟨false,18191018812⟩⟩, ⟨⟨true,1698159111⟩,⟨true,1693977954⟩⟩,
        ⟨⟨false,165636875⟩,⟨false,166163718⟩⟩, ⟨⟨true,16712251⟩,⟨true,16646553⟩⟩,
        ⟨⟨false,1707778⟩,⟨false,1716061⟩⟩, ⟨⟨true,179027⟩,⟨true,177827⟩⟩,
        ⟨⟨false,18673⟩,⟨false,19015⟩⟩, ⟨⟨true,2139⟩,⟨true,1886⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3051671794234⟩,⟨false,3052311396582⟩⟩,
        ⟨⟨true,206412425296⟩,⟨true,206171389829⟩⟩,
        ⟨⟨false,18241658416⟩,⟨false,18274220865⟩⟩, ⟨⟨true,1706528300⟩,⟨true,1702332838⟩⟩,
        ⟨⟨false,166494093⟩,⟨false,167023120⟩⟩, ⟨⟨true,16801871⟩,⟨true,16735868⟩⟩,
        ⟨⟨false,1717191⟩,⟨false,1725522⟩⟩, ⟨⟨true,180032⟩,⟨true,178831⟩⟩,
        ⟨⟨false,18777⟩,⟨false,19124⟩⟩, ⟨⟨true,2152⟩,⟨true,1898⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3186025245588⟩,⟨false,3186688923417⟩⟩, [
        ⟨⟨false,3176788159472⟩,⟨false,3177459108302⟩⟩,
        ⟨⟨true,199881773295⟩,⟨true,199631949489⟩⟩,
        ⟨⟨false,18408642069⟩,⟨false,18441802390⟩⟩, ⟨⟨true,1686740218⟩,⟨true,1682512544⟩⟩,
        ⟨⟨false,166175189⟩,⟨false,166705175⟩⟩, ⟨⟨true,16686176⟩,⟨true,16620246⟩⟩,
        ⟨⟨false,1709051⟩,⟨false,1717390⟩⟩, ⟨⟨true,178985⟩,⟨true,177737⟩⟩,
        ⟨⟨false,18657⟩,⟨false,19047⟩⟩, ⟨⟨true,2155⟩,⟨true,1854⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3186025245588⟩,⟨false,3186688923417⟩⟩,
        ⟨⟨true,200726207844⟩,⟨true,200476311244⟩⟩,
        ⟨⟨false,18492039132⟩,⟨false,18525274470⟩⟩, ⟨⟨true,1695096325⟩,⟨true,1690854303⟩⟩,
        ⟨⟨false,167033058⟩,⟨false,167565230⟩⟩, ⟨⟨true,16775767⟩,⟨true,16709527⟩⟩,
        ⟨⟨false,1718466⟩,⟨false,1726853⟩⟩, ⟨⟨true,179990⟩,⟨true,178741⟩⟩,
        ⟨⟨false,18761⟩,⟨false,19156⟩⟩, ⟨⟨true,2168⟩,⟨true,1866⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3265947134392⟩,⟨false,3266631745540⟩⟩, [
        ⟨⟨false,3256499706093⟩,⟨false,3257191884595⟩⟩,
        ⟨⟨true,194139760038⟩,⟨true,193884159798⟩⟩,
        ⟨⟨false,18828071633⟩,⟨false,18861980554⟩⟩, ⟨⟨true,1655678988⟩,⟨true,1651374725⟩⟩,
        ⟨⟨false,168505816⟩,⟨false,169043582⟩⟩, ⟨⟨true,16509118⟩,⟨true,16442390⟩⟩,
        ⟨⟨false,1722647⟩,⟨false,1731094⟩⟩, ⟨⟨true,177951⟩,⟨true,176650⟩⟩,
        ⟨⟨false,18716⟩,⟨false,19155⟩⟩, ⟨⟨true,2170⟩,⟨true,1821⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3265947134392⟩,⟨false,3266631745540⟩⟩,
        ⟨⟨true,194968618307⟩,⟨true,194712953920⟩⟩,
        ⟨⟨false,18912637665⟩,⟨false,18946621600⟩⟩, ⟨⟨true,1663946265⟩,⟨true,1659627591⟩⟩,
        ⟨⟨false,169370513⟩,⟨false,169910480⟩⟩, ⟨⟨true,16598180⟩,⟨true,16531138⟩⟩,
        ⟨⟨false,1732103⟩,⟨false,1740597⟩⟩, ⟨⟨true,178953⟩,⟨true,177649⟩⟩,
        ⟨⟨false,18821⟩,⟨false,19264⟩⟩, ⟨⟨true,2183⟩,⟨true,1833⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3312096897709⟩,⟨false,3312797477188⟩⟩, [
        ⟨⟨false,3302408421039⟩,⟨false,3303116779684⟩⟩,
        ⟨⟨true,189460657263⟩,⟨true,189201254214⟩⟩,
        ⟨⟨false,19308324760⟩,⟨false,19342906003⟩⟩, ⟨⟨true,1606037571⟩,⟨true,1601637465⟩⟩,
        ⟨⟨false,173672833⟩,⟨false,174223155⟩⟩, ⟨⟨true,15967680⟩,⟨true,15899268⟩⟩,
        ⟨⟨false,1779748⟩,⟨false,1788434⟩⟩, ⟨⟨true,171910⟩,⟨true,170538⟩⟩,
        ⟨⟨false,19339⟩,⟨false,19830⟩⟩, ⟨⟨true,2123⟩,⟨true,1726⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3312096897709⟩,⟨false,3312797477188⟩⟩,
        ⟨⟨true,190264599985⟩,⟨true,190005138748⟩⟩,
        ⟨⟨false,19395484284⟩,⟨false,19430141182⟩⟩, ⟨⟨true,1614033037⟩,⟨true,1609618344⟩⟩,
        ⟨⟨false,174566204⟩,⟨false,175118763⟩⟩, ⟨⟨true,16053695⟩,⟨true,15984967⟩⟩,
        ⟨⟨false,1789527⟩,⟨false,1798264⟩⟩, ⟨⟨true,172877⟩,⟨true,171502⟩⟩,
        ⟨⟨false,19449⟩,⟨false,19943⟩⟩, ⟨⟨true,2136⟩,⟨true,1738⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3094802676140⟩,⟨false,3096115712310⟩⟩, [
        ⟨⟨false,3077381270704⟩,⟨false,3078701136959⟩⟩,
        ⟨⟨true,326163713324⟩,⟨true,325809010912⟩⟩,
        ⟨⟨false,34704354401⟩,⟨false,34766567862⟩⟩, ⟨⟨true,3727803606⟩,⟨true,3718355148⟩⟩,
        ⟨⟨false,400643292⟩,⟨false,401979064⟩⟩, ⟨⟨true,43581045⟩,⟨true,43399949⟩⟩,
        ⟨⟨false,4725212⟩,⟨false,4749135⟩⟩, ⟨⟨true,520041⟩,⟨true,516914⟩⟩,
        ⟨⟨false,56787⟩,⟨false,57217⟩⟩, ⟨⟨true,6337⟩,⟨true,6250⟩⟩,
        ⟨⟨false,671⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3094802676140⟩,⟨false,3096115712310⟩⟩,
        ⟨⟨true,328031032185⟩,⟨true,327675663977⟩⟩,
        ⟨⟨false,34905487763⟩,⟨false,34967932055⟩⟩, ⟨⟨true,3749635354⟩,⟨true,3740143731⟩⟩,
        ⟨⟨false,403015626⟩,⟨false,404358180⟩⟩, ⟨⟨true,43841565⟩,⟨true,43659482⟩⟩,
        ⟨⟨false,4753732⟩,⟨false,4777794⟩⟩, ⟨⟨true,523208⟩,⟨true,520061⟩⟩,
        ⟨⟨false,57137⟩,⟨false,57571⟩⟩, ⟨⟨true,6377⟩,⟨true,6289⟩⟩,
        ⟨⟨false,675⟩,⟨false,729⟩⟩, ⟨⟨true,103⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4719849238609⟩,⟨false,4721736369060⟩⟩, [
        ⟨⟨false,4697581888287⟩,⟨false,4699479323973⟩⟩,
        ⟨⟨true,450710799985⟩,⟨true,450197725577⟩⟩,
        ⟨⟨false,44366703480⟩,⟨false,44450842940⟩⟩, ⟨⟨true,4489219253⟩,⟨true,4477233180⟩⟩,
        ⟨⟨false,460859296⟩,⟨false,462465910⟩⟩, ⟨⟨true,48432041⟩,⟨true,48223277⟩⟩,
        ⟨⟨false,5114887⟩,⟨false,5141588⟩⟩, ⟨⟨true,552057⟩,⟨true,548627⟩⟩,
        ⟨⟨false,59372⟩,⟨false,59864⟩⟩, ⟨⟨true,6578⟩,⟨true,6440⟩⟩,
        ⟨⟨false,667⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4719849238609⟩,⟨false,4721736369060⟩⟩,
        ⟨⟨true,452958866777⟩,⟨true,452444987636⟩⟩,
        ⟨⟨false,44598038516⟩,⟨false,44682454686⟩⟩, ⟨⟨true,4513476888⟩,⟨true,4501441007⟩⟩,
        ⟨⟨false,463427091⟩,⟨false,465041283⟩⟩, ⟨⟨true,48708571⟩,⟨true,48498718⟩⟩,
        ⟨⟨false,5144714⟩,⟨false,5171560⟩⟩, ⟨⟨true,555332⟩,⟨true,551884⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60225⟩⟩, ⟨⟨true,6619⟩,⟨true,6480⟩⟩,
        ⟨⟨false,671⟩,⟨false,774⟩⟩, ⟨⟨true,135⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5545323138103⟩,⟨false,5547443895714⟩⟩, [
        ⟨⟨false,5522097545039⟩,⟨false,5524229845968⟩⟩,
        ⟨⟨true,489862394074⟩,⟨true,489279649338⟩⟩,
        ⟨⟨false,46277413804⟩,⟨false,46368152016⟩⟩, ⟨⟨true,4585693649⟩,⟨true,4573199937⟩⟩,
        ⟨⟨false,465791042⟩,⟨false,467433654⟩⟩, ⟨⟨true,48692861⟩,⟨true,48481615⟩⟩,
        ⟨⟨false,5128622⟩,⟨false,5155520⟩⟩, ⟨⟨true,552833⟩,⟨true,549346⟩⟩,
        ⟨⟨false,59392⟩,⟨false,59932⟩⟩, ⟨⟨true,6610⟩,⟨true,6424⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5545323138103⟩,⟨false,5547443895714⟩⟩,
        ⟨⟨true,492158617937⟩,⟨true,491575039685⟩⟩,
        ⟨⟨false,46511222195⟩,⟨false,46602243600⟩⟩, ⟨⟨true,4610081478⟩,⟨true,4597537332⟩⟩,
        ⟨⟨false,468365735⟩,⟨false,470015974⟩⟩, ⟨⟨true,48969766⟩,⟨true,48757425⟩⟩,
        ⟨⟨false,5158468⟩,⟨false,5185510⟩⟩, ⟨⟨true,556108⟩,⟨true,552605⟩⟩,
        ⟨⟨false,59748⟩,⟨false,60293⟩⟩, ⟨⟨true,6651⟩,⟨true,6464⟩⟩,
        ⟨⟨false,655⟩,⟨false,806⟩⟩, ⟨⟨true,167⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5950967539943⟩,⟨false,5953174902880⟩⟩, [
        ⟨⟨false,5927663044077⟩,⟨false,5929882136823⟩⟩,
        ⟨⟨true,497093368668⟩,⟨true,496480042499⟩⟩,
        ⟨⟨false,46434349946⟩,⟨false,46526406391⟩⟩, ⟨⟨true,4589498070⟩,⟨true,4576955578⟩⟩,
        ⟨⟨false,465885728⟩,⟨false,467530113⟩⟩, ⟨⟨true,48695413⟩,⟨true,48484068⟩⟩,
        ⟨⟨false,5128669⟩,⟨false,5155615⟩⟩, ⟨⟨true,552865⟩,⟨true,549330⟩⟩,
        ⟨⟨false,59376⟩,⟨false,59964⟩⟩, ⟨⟨true,6642⟩,⟨true,6408⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5950967539943⟩,⟨false,5953174902880⟩⟩,
        ⟨⟨true,499391485394⟩,⟨true,498777320613⟩⟩,
        ⟨⟨false,46668205940⟩,⟨false,46760545959⟩⟩, ⟨⟨true,4613887157⟩,⟨true,4601294213⟩⟩,
        ⟨⟨false,468460454⟩,⟨false,470112466⟩⟩, ⟨⟨true,48972318⟩,⟨true,48759879⟩⟩,
        ⟨⟨false,5158515⟩,⟨false,5185605⟩⟩, ⟨⟨true,556140⟩,⟨true,552589⟩⟩,
        ⟨⟨false,59732⟩,⟨false,60325⟩⟩, ⟨⟨true,6683⟩,⟨true,6448⟩⟩,
        ⟨⟨false,639⟩,⟨false,838⟩⟩, ⟨⟨true,199⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6143798097477⟩,⟨false,6146047827970⟩⟩, [
        ⟨⟨false,6120472315718⟩,⟨false,6122733887718⟩⟩,
        ⟨⟨true,494762297032⟩,⟨true,494135324918⟩⟩,
        ⟨⟨false,46476637186⟩,⟨false,46569029325⟩⟩, ⟨⟨true,4588614106⟩,⟨true,4576061144⟩⟩,
        ⟨⟨false,465905672⟩,⟨false,467550430⟩⟩, ⟨⟨true,48694961⟩,⟨true,48483562⟩⟩,
        ⟨⟨false,5128661⟩,⟨false,5155655⟩⟩, ⟨⟨true,552882⟩,⟨true,549299⟩⟩,
        ⟨⟨false,59360⟩,⟨false,59996⟩⟩, ⟨⟨true,6659⟩,⟨true,6377⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6143798097477⟩,⟨false,6146047827970⟩⟩,
        ⟨⟨true,497059967800⟩,⟨true,496432159677⟩⟩,
        ⟨⟨false,46710503242⟩,⟨false,46803178959⟩⟩, ⟨⟨true,4613002955⟩,⟨true,4600399540⟩⟩,
        ⟨⟨false,468480404⟩,⟨false,470132789⟩⟩, ⟨⟨true,48971866⟩,⟨true,48759373⟩⟩,
        ⟨⟨false,5158507⟩,⟨false,5185645⟩⟩, ⟨⟨true,556157⟩,⟨true,552558⟩⟩,
        ⟨⟨false,59716⟩,⟨false,60357⟩⟩, ⟨⟨true,6700⟩,⟨true,6417⟩⟩,
        ⟨⟨false,623⟩,⟨false,870⟩⟩, ⟨⟨true,216⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6232470737375⟩,⟨false,6234749146287⟩⟩, [
        ⟨⟨false,6209062234208⟩,⟨false,6211352707344⟩⟩,
        ⟨⟨true,491017324542⟩,⟨true,490384079171⟩⟩,
        ⟨⟨false,46641521943⟩,⟨false,46734405765⟩⟩, ⟨⟨true,4581071982⟩,⟨true,4568487697⟩⟩,
        ⟨⟨false,466262590⟩,⟨false,467909444⟩⟩, ⟨⟨true,48677577⟩,⟨true,48466013⟩⟩,
        ⟨⟨false,5129507⟩,⟨false,5156556⟩⟩, ⟨⟨true,552860⟩,⟨true,549229⟩⟩,
        ⟨⟨false,59344⟩,⟨false,60028⟩⟩, ⟨⟨true,6675⟩,⟨true,6345⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6232470737375⟩,⟨false,6234749146287⟩⟩,
        ⟨⟨true,493311211869⟩,⟨true,492677135228⟩⟩,
        ⟨⟨false,46875567138⟩,⟨false,46968734445⟩⟩, ⟨⟨true,4605452095⟩,⟨true,4592817349⟩⟩,
        ⟨⟨false,468837761⟩,⟨false,470492236⟩⟩, ⟨⟨true,48954460⟩,⟨true,48741799⟩⟩,
        ⟨⟨false,5159355⟩,⟨false,5186547⟩⟩, ⟨⟨true,556135⟩,⟨true,552488⟩⟩,
        ⟨⟨false,59700⟩,⟨false,60389⟩⟩, ⟨⟨true,6716⟩,⟨true,6385⟩⟩,
        ⟨⟨false,607⟩,⟨false,902⟩⟩, ⟨⟨true,232⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6271917147568⟩,⟨false,6274212480211⟩⟩, [
        ⟨⟨false,6248402841593⟩,⟨false,6250710394182⟩⟩,
        ⟨⟨true,488156660500⟩,⟨true,487520418641⟩⟩,
        ⟨⟨false,46852468734⟩,⟨false,46945759162⟩⟩, ⟨⟨true,4565296193⟩,⟨true,4552669236⟩⟩,
        ⟨⟨false,467458672⟩,⟨false,469109638⟩⟩, ⟨⟨true,48585718⟩,⟨true,48373721⟩⟩,
        ⟨⟨false,5136628⟩,⟨false,5163762⟩⟩, ⟨⟨true,552321⟩,⟨true,548642⟩⟩,
        ⟨⟨false,59364⟩,⟨false,60096⟩⟩, ⟨⟨true,6691⟩,⟨true,6313⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6271917147568⟩,⟨false,6274212480211⟩⟩,
        ⟨⟨true,490442635484⟩,⟨true,489805566888⟩⟩,
        ⟨⟨false,47087113835⟩,⟨false,47180687868⟩⟩, ⟨⟨true,4589630215⟩,⟨true,4576952766⟩⟩,
        ⟨⟨false,470037430⟩,⟨false,471696021⟩⟩, ⟨⟨true,48862319⟩,⟨true,48649225⟩⟩,
        ⟨⟨false,5166501⟩,⟨false,5193773⟩⟩, ⟨⟨true,555596⟩,⟨true,551897⟩⟩,
        ⟨⟨false,59720⟩,⟨false,60457⟩⟩, ⟨⟨true,6732⟩,⟨true,6353⟩⟩,
        ⟨⟨false,591⟩,⟨false,934⟩⟩, ⟨⟨true,248⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6288892910403⟩,⟨false,6291197351447⟩⟩, [
        ⟨⟨false,6265287337661⟩,⟨false,6267604076298⟩⟩,
        ⟨⟨true,486410711589⟩,⟨true,485772823903⟩⟩,
        ⟨⟨false,47034284678⟩,⟨false,47127844703⟩⟩, ⟨⟨true,4546227676⟩,⟨true,4533560761⟩⟩,
        ⟨⟨false,469472846⟩,⟨false,471129185⟩⟩, ⟨⟨true,48371473⟩,⟨true,48158769⟩⟩,
        ⟨⟨false,5159555⟩,⟨false,5186816⟩⟩, ⟨⟨true,549872⟩,⟨true,546130⟩⟩,
        ⟨⟨false,59611⟩,⟨false,60391⟩⟩, ⟨⟨true,6687⟩,⟨true,6261⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6288892910403⟩,⟨false,6291197351447⟩⟩,
        ⟨⟨true,488687113801⟩,⟨true,488048402681⟩⟩,
        ⟨⟨false,47269940895⟩,⟨false,47363784910⟩⟩, ⟨⟨true,4570454135⟩,⟨true,4557736635⟩⟩,
        ⟨⟨false,472063127⟩,⟨false,473727105⟩⟩, ⟨⟨true,48646832⟩,⟨true,48433030⟩⟩,
        ⟨⟨false,5189563⟩,⟨false,5216964⟩⟩, ⟨⟨true,553129⟩,⟨true,549376⟩⟩,
        ⟨⟨false,59967⟩,⟨false,60752⟩⟩, ⟨⟨true,6728⟩,⟨true,6301⟩⟩,
        ⟨⟨false,575⟩,⟨false,966⟩⟩, ⟨⟨true,264⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,370027951656⟩,⟨true,359455724465⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,370027951656⟩,⟨true,359455724465⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z34B1
