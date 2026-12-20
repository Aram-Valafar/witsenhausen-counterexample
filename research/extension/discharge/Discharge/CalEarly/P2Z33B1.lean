import Discharge.CalEarly.P2Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z33B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z33D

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

private def midA : Iv := ⟨⟨false,14676337838953⟩,⟨false,14678416784558⟩⟩
private def halfA : Iv := ⟨⟨false,3796342054202⟩,⟨false,3796389945285⟩⟩
private def midB : Iv := ⟨⟨false,22481473310937⟩,⟨false,22483668228194⟩⟩
private def halfB : Iv := ⟨⟨false,4008793417776⟩,⟨false,4008861498357⟩⟩
private def midDiff : Iv := ⟨⟨true,7805251443638⟩,⟨true,7805135471982⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3887350088011⟩,⟨true,3887290443758⟩⟩,
    ⟨⟨false,129401671401⟩,⟨false,129402100122⟩⟩, ⟨⟨false,817980660⟩,⟨false,818078690⟩⟩,
    ⟨⟨true,15723946⟩,⟨true,15722920⟩⟩, ⟨⟨true,773132⟩,⟨true,773063⟩⟩,
    ⟨⟨false,15000⟩,⟨false,15006⟩⟩, ⟨⟨false,813⟩,⟨false,816⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3887289070160⟩,⟨false,3887351494091⟩⟩,
    ⟨⟨false,131956126886⟩,⟨false,131957121612⟩⟩, ⟨⟨false,1170683826⟩,⟨false,1170781653⟩⟩,
    ⟨⟨true,13624490⟩,⟨true,13624354⟩⟩, ⟨⟨true,1039188⟩,⟨true,1039089⟩⟩,
    ⟨⟨false,10967⟩,⟨false,10971⟩⟩, ⟨⟨false,1342⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1153843082636⟩,⟨false,1154169836163⟩⟩, [
        ⟨⟨false,1147644066504⟩,⟨false,1147974479656⟩⟩,
        ⟨⟨true,118784967974⟩,⟨true,118680218222⟩⟩,
        ⟨⟨false,12350807065⟩,⟨false,12369604072⟩⟩, ⟨⟨true,1296092798⟩,⟨true,1293240203⟩⟩,
        ⟨⟨false,136218107⟩,⟨false,136617837⟩⟩, ⟨⟨true,14483120⟩,⟨true,14429586⟩⟩,
        ⟨⟨false,1536791⟩,⟨false,1543782⟩⟩, ⟨⟨true,165419⟩,⟨true,164501⟩⟩,
        ⟨⟨false,17681⟩,⟨false,17824⟩⟩, ⟨⟨true,1950⟩,⟨true,1890⟩⟩,
        ⟨⟨false,184⟩,⟨false,233⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1153843082636⟩,⟨false,1154169836163⟩⟩,
        ⟨⟨true,119434143201⟩,⟨true,119329329938⟩⟩,
        ⟨⟨false,12419180592⟩,⟨false,12438034237⟩⟩, ⟨⟨true,1303347428⟩,⟨true,1300483233⟩⟩,
        ⟨⟨false,136989543⟩,⟨false,137391134⟩⟩, ⟨⟨true,14565973⟩,⟨true,14512174⟩⟩,
        ⟨⟨false,1545674⟩,⟨false,1552702⟩⟩, ⟨⟨true,166382⟩,⟨true,165458⟩⟩,
        ⟨⟨false,17784⟩,⟨false,17931⟩⟩, ⟨⟨true,1962⟩,⟨true,1902⟩⟩,
        ⟨⟨false,184⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1950403474290⟩,⟨false,1950905106477⟩⟩, [
        ⟨⟨false,1941958015756⟩,⟨false,1942465417253⟩⟩,
        ⟨⟨true,178134649363⟩,⟨true,177967437065⟩⟩,
        ⟨⟨false,16830545317⟩,⟨false,16858144575⟩⟩, ⟨⟨true,1639553818⟩,⟨true,1635689103⟩⟩,
        ⟨⟨false,162683097⟩,⟨false,163189377⟩⟩, ⟨⟨true,16559836⟩,⟨true,16495584⟩⟩,
        ⟨⟨false,1699561⟩,⟨false,1707623⟩⟩, ⟨⟨true,178470⟩,⟨true,177420⟩⟩,
        ⟨⟨false,18695⟩,⟨false,18893⟩⟩, ⟨⟨true,2059⟩,⟨true,1949⟩⟩,
        ⟨⟨false,170⟩,⟨false,267⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1950403474290⟩,⟨false,1950905106477⟩⟩,
        ⟨⟨true,178955566897⟩,⟨true,178788279593⟩⟩,
        ⟨⟨false,16912190801⟩,⟨false,16939861889⟩⟩, ⟨⟨true,1647846939⟩,⟨true,1643968244⟩⟩,
        ⟨⟨false,163536174⟩,⟨false,164044598⟩⟩, ⟨⟨true,16649209⟩,⟨true,16584654⟩⟩,
        ⟨⟨false,1708963⟩,⟨false,1717068⟩⟩, ⟨⟨true,179473⟩,⟨true,178419⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19003⟩⟩, ⟨⟨true,2071⟩,⟨true,1962⟩⟩,
        ⟨⟨false,170⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2484203413807⟩,⟨false,2484788577468⟩⟩, [
        ⟨⟨false,2475181654783⟩,⟨false,2475773495598⟩⟩,
        ⟨⟨true,202523895603⟩,⟨true,202319450834⟩⟩,
        ⟨⟨false,17979771745⟩,⟨false,18010909474⟩⟩, ⟨⟨true,1695647243⟩,⟨true,1691514773⟩⟩,
        ⟨⟨false,165463009⟩,⟨false,165987886⟩⟩, ⟨⟨true,16702433⟩,⟨true,16636920⟩⟩,
        ⟨⟨false,1706856⟩,⟨false,1715035⟩⟩, ⟨⟨true,178882⟩,⟨true,177780⟩⟩,
        ⟨⟨false,18695⟩,⟨false,18941⟩⟩, ⟨⟨true,2091⟩,⟨true,1933⟩⟩,
        ⟨⟨false,154⟩,⟨false,299⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2484203413807⟩,⟨false,2484788577468⟩⟩,
        ⟨⟨true,203372813685⟩,⟨true,203168287788⟩⟩,
        ⟨⟨false,18062811259⟩,⟨false,18094023802⟩⟩, ⟨⟨true,1704011539⟩,⟨true,1699864801⟩⟩,
        ⟨⟨false,166319751⟩,⟨false,166846801⟩⟩, ⟨⟨true,16792002⟩,⟨true,16726181⟩⟩,
        ⟨⟨false,1716268⟩,⟨false,1724489⟩⟩, ⟨⟨true,179886⟩,⟨true,178780⟩⟩,
        ⟨⟨false,18800⟩,⟨false,19051⟩⟩, ⟨⟨true,2103⟩,⟨true,1946⟩⟩,
        ⟨⟨false,154⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2831440537946⟩,⟨false,2832058346791⟩⟩, [
        ⟨⟨false,2822358943223⟩,⟨false,2822983595657⟩⟩,
        ⟨⟨true,208276868963⟩,⟨true,208049952317⟩⟩,
        ⟨⟨false,18098790566⟩,⟨false,18130867025⟩⟩, ⟨⟨true,1698419093⟩,⟨true,1694253119⟩⟩,
        ⟨⟨false,165529662⟩,⟨false,166055732⟩⟩, ⟨⟨true,16704176⟩,⟨true,16638584⟩⟩,
        ⟨⟨false,1706879⟩,⟨false,1715107⟩⟩, ⟨⟨true,178914⟩,⟨true,177764⟩⟩,
        ⟨⟨false,18679⟩,⟨false,18973⟩⟩, ⟨⟨true,2123⟩,⟨true,1917⟩⟩,
        ⟨⟨false,138⟩,⟨false,331⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2831440537946⟩,⟨false,2832058346791⟩⟩,
        ⟨⟨true,209127166284⟩,⟨true,208900165536⟩⟩,
        ⟨⟨false,18181863585⟩,⟨false,18214015107⟩⟩, ⟨⟨true,1706784246⟩,⟨true,1702603993⟩⟩,
        ⟨⟨false,166386426⟩,⟨false,166914670⟩⟩, ⟨⟨true,16793745⟩,⟨true,16727847⟩⟩,
        ⟨⟨false,1716291⟩,⟨false,1724561⟩⟩, ⟨⟨true,179918⟩,⟨true,178764⟩⟩,
        ⟨⟨false,18784⟩,⟨false,19083⟩⟩, ⟨⟨true,2135⟩,⟨true,1930⟩⟩,
        ⟨⟨false,138⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3050694425502⟩,⟨false,3051333673808⟩⟩, [
        ⟨⟨false,3041586935580⟩,⟨false,3042233144539⟩⟩,
        ⟨⟨true,205474466713⟩,⟨true,205233639010⟩⟩,
        ⟨⟨false,18150262005⟩,⟨false,18182730064⟩⟩, ⟨⟨true,1697339558⟩,⟨true,1693161013⟩⟩,
        ⟨⟨false,165553977⟩,⟨false,166080487⟩⟩, ⟨⟨true,16703622⟩,⟨true,16637975⟩⟩,
        ⟨⟨false,1706873⟩,⟨false,1715150⟩⟩, ⟨⟨true,178930⟩,⟨true,177732⟩⟩,
        ⟨⟨false,18663⟩,⟨false,19005⟩⟩, ⟨⟨true,2139⟩,⟨true,1885⟩⟩,
        ⟨⟨false,122⟩,⟨false,363⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3050694425502⟩,⟨false,3051333673808⟩⟩,
        ⟨⟨true,206324219423⟩,⟨true,206083310882⟩⟩,
        ⟨⟨false,18233347265⟩,⟨false,18265890444⟩⟩, ⟨⟨true,1705704422⟩,⟨true,1701511595⟩⟩,
        ⟨⟨false,166410746⟩,⟨false,166939433⟩⟩, ⟨⟨true,16793190⟩,⟨true,16727238⟩⟩,
        ⟨⟨false,1716285⟩,⟨false,1724604⟩⟩, ⟨⟨true,179934⟩,⟨true,178732⟩⟩,
        ⟨⟨false,18768⟩,⟨false,19115⟩⟩, ⟨⟨true,2151⟩,⟨true,1898⟩⟩,
        ⟨⟨false,122⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3185075920119⟩,⟨false,3185739242597⟩⟩, [
        ⟨⟨false,3175842958705⟩,⟨false,3176513548192⟩⟩,
        ⟨⟨true,199792763464⟩,⟨true,199543066059⟩⟩,
        ⟨⟨false,18400427070⟩,⟨false,18433568197⟩⟩, ⟨⟨true,1685918139⟩,⟨true,1681693073⟩⟩,
        ⟨⟨false,166092413⟩,⟨false,166622064⟩⟩, ⟨⟨true,16677540⟩,⟨true,16611662⟩⟩,
        ⟨⟨false,1708148⟩,⟨false,1716479⟩⟩, ⟨⟨true,178888⟩,⟨true,177642⟩⟩,
        ⟨⟨false,18647⟩,⟨false,19037⟩⟩, ⟨⟨true,2155⟩,⟨true,1853⟩⟩,
        ⟨⟨false,106⟩,⟨false,395⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3185075920119⟩,⟨false,3185739242597⟩⟩,
        ⟨⟨true,200636786513⟩,⟨true,200387016378⟩⟩,
        ⟨⟨false,18483782573⟩,⟨false,18516998667⟩⟩, ⟨⟨true,1694269917⟩,⟨true,1690030528⟩⟩,
        ⟨⟨false,166949833⟩,⟨false,167481661⟩⟩, ⟨⟨true,16767077⟩,⟨true,16700894⟩⟩,
        ⟨⟨false,1717560⟩,⟨false,1725935⟩⟩, ⟨⟨true,179892⟩,⟨true,178642⟩⟩,
        ⟨⟨false,18752⟩,⟨false,19147⟩⟩, ⟨⟨true,2167⟩,⟨true,1866⟩⟩,
        ⟨⟨false,106⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3265026046080⟩,⟨false,3265710305242⟩⟩, [
        ⟨⟨false,3255582668605⟩,⟨false,3256274491171⟩⟩,
        ⟨⟨true,194048726303⟩,⟨true,193793251128⟩⟩,
        ⟨⟨false,18820004081⟩,⟨false,18853893945⟩⟩, ⟨⟨true,1654846027⟩,⟨true,1650544359⟩⟩,
        ⟨⟨false,168423854⟩,⟨false,168961285⟩⟩, ⟨⟨true,16500420⟩,⟨true,16433745⟩⟩,
        ⟨⟨false,1721748⟩,⟨false,1730187⟩⟩, ⟨⟨true,177853⟩,⟨true,176554⟩⟩,
        ⟨⟨false,18706⟩,⟨false,19145⟩⟩, ⟨⟨true,2170⟩,⟨true,1820⟩⟩, ⟨⟨false,90⟩,⟨false,427⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3265026046080⟩,⟨false,3265710305242⟩⟩,
        ⟨⟨true,194877167615⟩,⟨true,194621628366⟩⟩,
        ⟨⟨false,18904528952⟩,⟨false,18938493791⟩⟩, ⟨⟨true,1663108939⟩,⟨true,1658792891⟩⟩,
        ⟨⟨false,169288104⟩,⟨false,169827728⟩⟩, ⟨⟨true,16589427⟩,⟨true,16522441⟩⟩,
        ⟨⟨false,1731203⟩,⟨false,1739685⟩⟩, ⟨⟨true,178853⟩,⟨true,177550⟩⟩,
        ⟨⟨false,18812⟩,⟨false,19255⟩⟩, ⟨⟨true,2182⟩,⟨true,1833⟩⟩, ⟨⟨false,90⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3311198856418⟩,⟨false,3311899089408⟩⟩, [
        ⟨⟨false,3301514312028⟩,⟨false,3302222320297⟩⟩,
        ⟨⟨true,189367304069⟩,⟨true,189108024535⟩⟩,
        ⟨⟨false,19300493480⟩,⟨false,19335055907⟩⟩, ⟨⟨true,1605180377⟩,⟨true,1600782835⟩⟩,
        ⟨⟨false,173593374⟩,⟨false,174143365⟩⟩, ⟨⟨true,15958720⟩,⟨true,15890363⟩⟩,
        ⟨⟨false,1778875⟩,⟨false,1787555⟩⟩, ⟨⟨true,171810⟩,⟨true,170440⟩⟩,
        ⟨⟨false,19329⟩,⟨false,19821⟩⟩, ⟨⟨true,2123⟩,⟨true,1725⟩⟩, ⟨⟨false,75⟩,⟨false,460⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3311198856418⟩,⟨false,3311899089408⟩⟩,
        ⟨⟨true,190170817676⟩,⟨true,189911480026⟩⟩,
        ⟨⟨false,19387613099⟩,⟨false,19422251145⟩⟩, ⟨⟨true,1613171345⟩,⟨true,1608759249⟩⟩,
        ⟨⟨false,174486311⟩,⟨false,175038533⟩⟩, ⟨⟨true,16044683⟩,⟨true,15976008⟩⟩,
        ⟨⟨false,1788655⟩,⟨false,1797379⟩⟩, ⟨⟨true,172773⟩,⟨true,171402⟩⟩,
        ⟨⟨false,19440⟩,⟨false,19935⟩⟩, ⟨⟨true,2135⟩,⟨true,1738⟩⟩, ⟨⟨false,75⟩,⟨false,462⟩⟩,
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
    ⟨true, ⟨⟨false,3092972292983⟩,⟨false,3094284331345⟩⟩, [
        ⟨⟨false,3075561778224⟩,⟨false,3076880686491⟩⟩,
        ⟨⟨true,325965308172⟩,⟨true,325610453747⟩⟩,
        ⟨⟨false,34682579239⟩,⟨false,34744833660⟩⟩, ⟨⟨true,3725410989⟩,⟨true,3715955738⟩⟩,
        ⟨⟨false,400377690⟩,⟨false,401714431⟩⟩, ⟨⟨true,43551644⟩,⟨true,43370416⟩⟩,
        ⟨⟨false,4721915⟩,⟨false,4745856⟩⟩, ⟨⟨true,519674⟩,⟨true,516543⟩⟩,
        ⟨⟨false,56748⟩,⟨false,57178⟩⟩, ⟨⟨true,6336⟩,⟨true,6244⟩⟩,
        ⟨⟨false,669⟩,⟨false,725⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3092972292983⟩,⟨false,3094284331345⟩⟩,
        ⟨⟨true,327831423872⟩,⟨true,327475906571⟩⟩,
        ⟨⟨false,34883579724⟩,⟨false,34946064786⟩⟩, ⟨⟨true,3747227956⟩,⟨true,3737729544⟩⟩,
        ⟨⟨false,402748373⟩,⟨false,404091894⟩⟩, ⟨⟨true,43811977⟩,⟨true,43629771⟩⟩,
        ⟨⟨false,4750417⟩,⟨false,4774492⟩⟩, ⟨⟨true,522837⟩,⟨true,519690⟩⟩,
        ⟨⟨false,57097⟩,⟨false,57526⟩⟩, ⟨⟨true,6372⟩,⟨true,6283⟩⟩,
        ⟨⟨false,675⟩,⟨false,728⟩⟩, ⟨⟨true,102⟩,⟨true,54⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4717322963420⟩,⟨false,4719208727665⟩⟩, [
        ⟨⟨false,4695068765724⟩,⟨false,4696964890121⟩⟩,
        ⟨⟨true,450456638557⟩,⟨true,449943287599⟩⟩,
        ⟨⟨false,44340386836⟩,⟨false,44424587645⟩⟩, ⟨⟨true,4486456843⟩,⟨true,4474461612⟩⟩,
        ⟨⟨false,460562958⟩,⟨false,462170787⟩⟩, ⟨⟨true,48400111⟩,⟨true,48191181⟩⟩,
        ⟨⟨false,5111377⟩,⟨false,5138097⟩⟩, ⟨⟨true,551673⟩,⟨true,548237⟩⟩,
        ⟨⟨false,59329⟩,⟨false,59824⟩⟩, ⟨⟨true,6577⟩,⟨true,6434⟩⟩,
        ⟨⟨false,665⟩,⟨false,770⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4717322963420⟩,⟨false,4719208727665⟩⟩,
        ⟨⟨true,452703316004⟩,⟨true,452189163980⟩⟩,
        ⟨⟨false,44571573675⟩,⟨false,44656050978⟩⟩, ⟨⟨true,4510698417⟩,⟨true,4498653386⟩⟩,
        ⟨⟨false,463128997⟩,⟨false,464744400⟩⟩, ⟨⟨true,48676439⟩,⟨true,48466446⟩⟩,
        ⟨⟨false,5141184⟩,⟨false,5168046⟩⟩, ⟨⟨true,554942⟩,⟨true,551495⟩⟩,
        ⟨⟨false,59688⟩,⟨false,60179⟩⟩, ⟨⟨true,6614⟩,⟨true,6474⟩⟩,
        ⟨⟨false,671⟩,⟨false,773⟩⟩, ⟨⟨true,134⟩,⟨true,38⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5542579962060⟩,⟨false,5544699226500⟩⟩, [
        ⟨⟨false,5519367818757⟩,⟨false,5521498686276⟩⟩,
        ⟨⟨true,489596994667⟩,⟨true,489013892485⟩⟩,
        ⟨⟨false,46250494680⟩,⟨false,46341301889⟩⟩, ⟨⟨true,4582899178⟩,⟨true,4570395765⟩⟩,
        ⟨⟨false,465492911⟩,⟨false,467136776⟩⟩, ⟨⟨true,48660832⟩,⟨true,48449417⟩⟩,
        ⟨⟨false,5125105⟩,⟨false,5152023⟩⟩, ⟨⟨true,552447⟩,⟨true,548956⟩⟩,
        ⟨⟨false,59349⟩,⟨false,59892⟩⟩, ⟨⟨true,6609⟩,⟨true,6418⟩⟩,
        ⟨⟨false,649⟩,⟨false,802⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5542579962060⟩,⟨false,5544699226500⟩⟩,
        ⟨⟨true,491891812932⟩,⟨true,491307881045⟩⟩,
        ⟨⟨false,46484153991⟩,⟨false,46575244171⟩⟩, ⟨⟨true,4607270897⟩,⟨true,4594717057⟩⟩,
        ⟨⟨false,468065844⟩,⟨false,469717333⟩⟩, ⟨⟨true,48937535⟩,⟨true,48725054⟩⟩,
        ⟨⟨false,5154933⟩,⟨false,5181993⟩⟩, ⟨⟨true,555718⟩,⟨true,552216⟩⟩,
        ⟨⟨false,59708⟩,⟨false,60247⟩⟩, ⟨⟨true,6646⟩,⟨true,6458⟩⟩,
        ⟨⟨false,655⟩,⟨false,805⟩⟩, ⟨⟨true,166⟩,⟨true,22⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5948185816733⟩,⟨false,5950391644334⟩⟩, [
        ⟨⟨false,5924894783843⟩,⟨false,5927112401922⟩⟩,
        ⟨⟨true,496826972849⟩,⟨true,496213242521⟩⟩,
        ⟨⟨false,46407402702⟩,⟨false,46499529733⟩⟩, ⟨⟨true,4586702872⟩,⟨true,4574150620⟩⟩,
        ⟨⟨false,465587575⟩,⟨false,467233213⟩⟩, ⟨⟨true,48663384⟩,⟨true,48451869⟩⟩,
        ⟨⟨false,5125152⟩,⟨false,5152118⟩⟩, ⟨⟨true,552479⟩,⟨true,548940⟩⟩,
        ⟨⟨false,59333⟩,⟨false,59924⟩⟩, ⟨⟨true,6641⟩,⟨true,6402⟩⟩,
        ⟨⟨false,633⟩,⟨false,834⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩], [
        ⟨⟨false,5948185816733⟩,⟨false,5950391644334⟩⟩,
        ⟨⟨true,499123683592⟩,⟨true,498509118475⟩⟩,
        ⟨⟨false,46641109601⟩,⟨false,46733519991⟩⟩, ⟨⟨true,4611075846⟩,⟨true,4598473154⟩⟩,
        ⟨⟨false,468160541⟩,⟨false,469813805⟩⟩, ⟨⟨true,48940087⟩,⟨true,48727506⟩⟩,
        ⟨⟨false,5154980⟩,⟨false,5182088⟩⟩, ⟨⟨true,555750⟩,⟨true,552200⟩⟩,
        ⟨⟨false,59692⟩,⟨false,60279⟩⟩, ⟨⟨true,6678⟩,⟨true,6442⟩⟩,
        ⟨⟨false,639⟩,⟨false,837⟩⟩, ⟨⟨true,198⟩,⟨true,6⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6141030830333⟩,⟨false,6143279012050⟩⟩, [
        ⟨⟨false,6117718509032⟩,⟨false,6119978593224⟩⟩,
        ⟨⟨true,494495663735⟩,⟨true,493868262365⟩⟩,
        ⟨⟨false,46449694369⟩,⟨false,46542157723⟩⟩, ⟨⟨true,4585818816⟩,⟨true,4573256077⟩⟩,
        ⟨⟨false,465607523⟩,⟨false,467253533⟩⟩, ⟨⟨true,48662932⟩,⟨true,48451363⟩⟩,
        ⟨⟨false,5125144⟩,⟨false,5152158⟩⟩, ⟨⟨true,552496⟩,⟨true,548909⟩⟩,
        ⟨⟨false,59317⟩,⟨false,59956⟩⟩, ⟨⟨true,6658⟩,⟨true,6371⟩⟩,
        ⟨⟨false,617⟩,⟨false,866⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6141030830333⟩,⟨false,6143279012050⟩⟩,
        ⟨⟨true,496791928470⟩,⟨true,496163694921⟩⟩,
        ⟨⟨false,46683411334⟩,⟨false,46776158050⟩⟩, ⟨⟨true,4610191551⟩,⟨true,4597578374⟩⟩,
        ⟨⟨false,468180493⟩,⟨false,469834130⟩⟩, ⟨⟨true,48939635⟩,⟨true,48726999⟩⟩,
        ⟨⟨false,5154972⟩,⟨false,5182128⟩⟩, ⟨⟨true,555767⟩,⟨true,552169⟩⟩,
        ⟨⟨false,59676⟩,⟨false,60311⟩⟩, ⟨⟨true,6695⟩,⟨true,6411⟩⟩,
        ⟨⟨false,623⟩,⟨false,869⟩⟩, ⟨⟨true,215⟩,⟨false,25⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6229725392659⟩,⟨false,6232002251729⟩⟩, [
        ⟨⟨false,6206330329671⟩,⟨false,6208619314466⟩⟩,
        ⟨⟨true,490749779275⟩,⟨true,490116091785⟩⟩,
        ⟨⟨false,46614618598⟩,⟨false,46707574700⟩⟩, ⟨⟨true,4578274925⟩,⟨true,4565680794⟩⟩,
        ⟨⟨false,465964522⟩,⟨false,467612632⟩⟩, ⟨⟨true,48645543⟩,⟨true,48433809⟩⟩,
        ⟨⟨false,5125990⟩,⟨false,5153059⟩⟩, ⟨⟨true,552474⟩,⟨true,548839⟩⟩,
        ⟨⟨false,59301⟩,⟨false,59988⟩⟩, ⟨⟨true,6674⟩,⟨true,6339⟩⟩,
        ⟨⟨false,601⟩,⟨false,898⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6229725392659⟩,⟨false,6232002251729⟩⟩,
        ⟨⟨true,493042259664⟩,⟨true,492407744741⟩⟩,
        ⟨⟨false,46848514743⟩,⟨false,46941754113⟩⟩, ⟨⟨true,4602638920⟩,⟨true,4589994345⟩⟩,
        ⟨⟨false,468537930⟩,⟨false,470193667⟩⟩, ⟨⟨true,48922226⟩,⟨true,48709423⟩⟩,
        ⟨⟨false,5155821⟩,⟨false,5183030⟩⟩, ⟨⟨true,555745⟩,⟨true,552099⟩⟩,
        ⟨⟨false,59660⟩,⟨false,60343⟩⟩, ⟨⟨true,6711⟩,⟨true,6379⟩⟩,
        ⟨⟨false,607⟩,⟨false,901⟩⟩, ⟨⟨true,231⟩,⟨false,57⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6269188439595⟩,⟨false,6271482225682⟩⟩, [
        ⟨⟨false,6245687530797⟩,⟨false,6247993598756⟩⟩,
        ⟨⟨true,487887935470⟩,⟨true,487251245190⟩⟩,
        ⟨⟨false,46825650410⟩,⟨false,46919014011⟩⟩, ⟨⟨true,4562492926⟩,⟨true,4549856028⟩⟩,
        ⟨⟨false,467161064⟩,⟨false,468813295⟩⟩, ⟨⟨true,48553652⟩,⟨true,48341480⟩⟩,
        ⟨⟨false,5133113⟩,⟨false,5160266⟩⟩, ⟨⟨true,551935⟩,⟨true,548252⟩⟩,
        ⟨⟨false,59321⟩,⟨false,60056⟩⟩, ⟨⟨true,6690⟩,⟨true,6307⟩⟩,
        ⟨⟨false,585⟩,⟨false,930⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6269188439595⟩,⟨false,6271482225682⟩⟩,
        ⟨⟨true,490172500376⟩,⟨true,489534987213⟩⟩,
        ⟨⟨false,47060146692⟩,⟨false,47153793682⟩⟩, ⟨⟨true,4586810814⟩,⟨true,4574123436⟩⟩,
        ⟨⟨false,469738059⟩,⟨false,471397921⟩⟩, ⟨⟨true,48830053⟩,⟨true,48616813⟩⟩,
        ⟨⟨false,5162970⟩,⟨false,5190259⟩⟩, ⟨⟨true,555206⟩,⟨true,551508⟩⟩,
        ⟨⟨false,59680⟩,⟨false,60411⟩⟩, ⟨⟨true,6727⟩,⟨true,6347⟩⟩,
        ⟨⟨false,591⟩,⟨false,933⟩⟩, ⟨⟨true,247⟩,⟨false,89⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6286174363269⟩,⟨false,6288477261453⟩⟩, [
        ⟨⟨false,6262582135053⟩,⟨false,6264897393024⟩⟩,
        ⟨⟨true,486140962420⟩,⟨true,485502623268⟩⟩,
        ⟨⟨false,47007570802⟩,⟨false,47101204611⟩⟩, ⟨⟨true,4543413683⟩,⟨true,4530736736⟩⟩,
        ⟨⟨false,469176346⟩,⟨false,470833963⟩⟩, ⟨⟨true,48339292⟩,⟨true,48126409⟩⟩,
        ⟨⟨false,5156051⟩,⟨false,5183334⟩⟩, ⟨⟨true,549484⟩,⟨true,545739⟩⟩,
        ⟨⟨false,59568⟩,⟨false,60351⟩⟩, ⟨⟨true,6686⟩,⟨true,6255⟩⟩,
        ⟨⟨false,569⟩,⟨false,962⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6286174363269⟩,⟨false,6288477261453⟩⟩,
        ⟨⟨true,488415949144⟩,⟨true,487776790435⟩⟩,
        ⟨⟨false,47243078759⟩,⟨false,47336996346⟩⟩, ⟨⟨true,4567623951⟩,⟨true,4554896428⟩⟩,
        ⟨⟨false,471764869⟩,⟨false,473430132⟩⟩, ⟨⟨true,48614451⟩,⟨true,48400500⟩⟩,
        ⟨⟨false,5186044⟩,⟨false,5213461⟩⟩, ⟨⟨true,552737⟩,⟨true,548985⟩⟩,
        ⟨⟨false,59927⟩,⟨false,60706⟩⟩, ⟨⟨true,6723⟩,⟨true,6295⟩⟩,
        ⟨⟨false,575⟩,⟨false,965⟩⟩, ⟨⟨true,263⟩,⟨false,121⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,391172406036⟩,⟨true,380600178846⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,391172406036⟩,⟨true,380600178846⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z33B1
