import Discharge.CalEarly.P3Z57D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z57B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z57D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1090921693184⟩, ⟨true,1082331758592⟩, ⟨true,1073741824000⟩,
    ⟨true,1065151889408⟩, ⟨true,1056561954816⟩, ⟨true,1047972020224⟩, ⟨true,1039382085632⟩,
    ⟨true,1030792151040⟩, ⟨true,1022202216448⟩, ⟨true,1013612281856⟩, ⟨true,1005022347264⟩,
    ⟨true,996432412672⟩, ⟨true,987842478080⟩, ⟨true,979252543488⟩, ⟨true,970662608896⟩,
    ⟨true,962072674304⟩, ⟨true,953482739712⟩, ⟨true,944892805120⟩, ⟨true,936302870528⟩,
    ⟨true,927712935936⟩, ⟨true,919123001344⟩, ⟨true,910533066752⟩, ⟨true,901943132160⟩,
    ⟨true,893353197568⟩, ⟨true,884763262976⟩, ⟨true,876173328384⟩, ⟨true,867583393792⟩,
    ⟨true,858993459200⟩, ⟨true,850403524608⟩, ⟨true,841813590016⟩, ⟨true,833223655424⟩,
    ⟨true,824633720832⟩, ⟨true,816043786240⟩, ⟨true,807453851648⟩, ⟨true,798863917056⟩,
    ⟨true,790273982464⟩, ⟨true,781684047872⟩, ⟨true,773094113280⟩, ⟨true,764504178688⟩,
    ⟨true,755914244096⟩, ⟨true,747324309504⟩, ⟨true,738734374912⟩, ⟨true,730144440320⟩,
    ⟨true,721554505728⟩, ⟨true,712964571136⟩, ⟨true,704374636544⟩, ⟨true,695784701952⟩,
    ⟨true,687194767360⟩, ⟨true,678604832768⟩, ⟨true,670014898176⟩, ⟨true,661424963584⟩,
    ⟨true,652835028992⟩, ⟨true,644245094400⟩, ⟨true,635655159808⟩, ⟨true,627065225216⟩,
    ⟨true,618475290624⟩, ⟨true,609885356032⟩, ⟨true,601295421440⟩, ⟨true,592705486848⟩,
    ⟨true,584115552256⟩, ⟨true,575525617664⟩, ⟨true,566935683072⟩, ⟨true,558345748480⟩,
    ⟨true,549755813888⟩, ⟨true,541165879296⟩, ⟨true,532575944704⟩, ⟨true,523986010112⟩,
    ⟨true,515396075520⟩, ⟨true,506806140928⟩, ⟨true,498216206336⟩, ⟨true,489626271744⟩,
    ⟨true,481036337152⟩, ⟨true,472446402560⟩, ⟨true,463856467968⟩, ⟨true,455266533376⟩,
    ⟨true,446676598784⟩, ⟨true,438086664192⟩, ⟨true,429496729600⟩, ⟨true,420906795008⟩,
    ⟨true,412316860416⟩, ⟨true,403726925824⟩, ⟨true,395136991232⟩, ⟨true,386547056640⟩,
    ⟨true,377957122048⟩, ⟨true,369367187456⟩, ⟨true,360777252864⟩, ⟨true,352187318272⟩,
    ⟨true,343597383680⟩, ⟨true,335007449088⟩, ⟨true,326417514496⟩, ⟨true,317827579904⟩,
    ⟨true,309237645312⟩, ⟨true,300647710720⟩, ⟨true,292057776128⟩, ⟨true,283467841536⟩,
    ⟨true,274877906944⟩, ⟨true,266287972352⟩, ⟨true,257698037760⟩, ⟨true,249108103168⟩,
    ⟨true,240518168576⟩, ⟨true,231928233984⟩, ⟨true,223338299392⟩, ⟨true,214748364800⟩,
    ⟨true,206158430208⟩, ⟨true,197568495616⟩, ⟨true,188978561024⟩, ⟨true,180388626432⟩,
    ⟨true,171798691840⟩, ⟨true,163208757248⟩, ⟨true,154618822656⟩, ⟨true,146028888064⟩,
    ⟨true,137438953472⟩, ⟨true,128849018880⟩, ⟨true,120259084288⟩, ⟨true,111669149696⟩,
    ⟨true,103079215104⟩, ⟨true,94489280512⟩, ⟨true,85899345920⟩, ⟨true,77309411328⟩,
    ⟨true,68719476736⟩, ⟨true,60129542144⟩, ⟨true,51539607552⟩, ⟨true,42949672960⟩,
    ⟨true,34359738368⟩, ⟨true,25769803776⟩, ⟨true,17179869184⟩, ⟨true,8589934592⟩,
    ⟨false,0⟩, ⟨false,8589934592⟩, ⟨false,17179869184⟩, ⟨false,25769803776⟩,
    ⟨false,34359738368⟩, ⟨false,42949672960⟩, ⟨false,51539607552⟩, ⟨false,60129542144⟩,
    ⟨false,68719476736⟩, ⟨false,77309411328⟩, ⟨false,85899345920⟩, ⟨false,94489280512⟩,
    ⟨false,103079215104⟩, ⟨false,111669149696⟩, ⟨false,120259084288⟩, ⟨false,128849018880⟩,
    ⟨false,137438953472⟩, ⟨false,146028888064⟩, ⟨false,154618822656⟩, ⟨false,163208757248⟩,
    ⟨false,171798691840⟩, ⟨false,180388626432⟩, ⟨false,188978561024⟩, ⟨false,197568495616⟩,
    ⟨false,206158430208⟩, ⟨false,214748364800⟩, ⟨false,223338299392⟩, ⟨false,231928233984⟩,
    ⟨false,240518168576⟩, ⟨false,249108103168⟩, ⟨false,257698037760⟩, ⟨false,266287972352⟩,
    ⟨false,274877906944⟩, ⟨false,283467841536⟩, ⟨false,292057776128⟩, ⟨false,300647710720⟩,
    ⟨false,309237645312⟩, ⟨false,317827579904⟩, ⟨false,326417514496⟩, ⟨false,335007449088⟩,
    ⟨false,343597383680⟩, ⟨false,352187318272⟩, ⟨false,360777252864⟩, ⟨false,369367187456⟩,
    ⟨false,377957122048⟩, ⟨false,386547056640⟩, ⟨false,395136991232⟩, ⟨false,403726925824⟩,
    ⟨false,412316860416⟩, ⟨false,420906795008⟩, ⟨false,429496729600⟩, ⟨false,438086664192⟩,
    ⟨false,446676598784⟩, ⟨false,455266533376⟩, ⟨false,463856467968⟩, ⟨false,472446402560⟩,
    ⟨false,481036337152⟩, ⟨false,489626271744⟩, ⟨false,498216206336⟩, ⟨false,506806140928⟩,
    ⟨false,515396075520⟩, ⟨false,523986010112⟩, ⟨false,532575944704⟩, ⟨false,541165879296⟩,
    ⟨false,549755813888⟩, ⟨false,558345748480⟩, ⟨false,566935683072⟩, ⟨false,575525617664⟩,
    ⟨false,584115552256⟩, ⟨false,592705486848⟩, ⟨false,601295421440⟩, ⟨false,609885356032⟩,
    ⟨false,618475290624⟩, ⟨false,627065225216⟩, ⟨false,635655159808⟩, ⟨false,644245094400⟩,
    ⟨false,652835028992⟩, ⟨false,661424963584⟩, ⟨false,670014898176⟩, ⟨false,678604832768⟩,
    ⟨false,687194767360⟩, ⟨false,695784701952⟩, ⟨false,704374636544⟩, ⟨false,712964571136⟩,
    ⟨false,721554505728⟩, ⟨false,730144440320⟩, ⟨false,738734374912⟩, ⟨false,747324309504⟩,
    ⟨false,755914244096⟩, ⟨false,764504178688⟩, ⟨false,773094113280⟩, ⟨false,781684047872⟩,
    ⟨false,790273982464⟩, ⟨false,798863917056⟩, ⟨false,807453851648⟩, ⟨false,816043786240⟩,
    ⟨false,824633720832⟩, ⟨false,833223655424⟩, ⟨false,841813590016⟩, ⟨false,850403524608⟩,
    ⟨false,858993459200⟩, ⟨false,867583393792⟩, ⟨false,876173328384⟩, ⟨false,884763262976⟩,
    ⟨false,893353197568⟩, ⟨false,901943132160⟩, ⟨false,910533066752⟩, ⟨false,919123001344⟩,
    ⟨false,927712935936⟩, ⟨false,936302870528⟩, ⟨false,944892805120⟩, ⟨false,953482739712⟩,
    ⟨false,962072674304⟩, ⟨false,970662608896⟩, ⟨false,979252543488⟩, ⟨false,987842478080⟩,
    ⟨false,996432412672⟩, ⟨false,1005022347264⟩, ⟨false,1013612281856⟩,
    ⟨false,1022202216448⟩, ⟨false,1030792151040⟩, ⟨false,1039382085632⟩,
    ⟨false,1047972020224⟩, ⟨false,1056561954816⟩, ⟨false,1065151889408⟩,
    ⟨false,1073741824000⟩, ⟨false,1082331758592⟩, ⟨false,1090921693184⟩,
    ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,22568722442433⟩,⟨false,22570759442636⟩⟩
private def halfA : Iv := ⟨⟨false,4011491947052⟩,⟨false,4011555015931⟩⟩
private def midB : Iv := ⟨⟨false,30676134808950⟩,⟨false,30677184843492⟩⟩
private def halfB : Iv := ⟨⟨false,4094870384924⟩,⟨false,4095920419466⟩⟩
private def midDiff : Iv := ⟨⟨true,8107412366521⟩,⟨true,8106425400853⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137703022122⟩,⟨true,4137650284887⟩⟩,
    ⟨⟨false,131995379197⟩,⟨false,131996298111⟩⟩, ⟨⟨false,1174570558⟩,⟨false,1174661323⟩⟩,
    ⟨⟨true,13619544⟩,⟨true,13619425⟩⟩, ⟨⟨true,1042873⟩,⟨true,1042782⟩⟩,
    ⟨⟨false,10936⟩,⟨false,10939⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137650400286⟩,⟨false,4137702942614⟩⟩,
    ⟨⟨false,130126624157⟩,⟨false,130162605192⟩⟩, ⟨⟨false,1424456511⟩,⟨false,1425122043⟩⟩,
    ⟨⟨true,11847008⟩,⟨true,11834792⟩⟩, ⟨⟨true,1248961⟩,⟨true,1247730⟩⟩,
    ⟨⟨false,4861⟩,⟨false,4881⟩⟩, ⟨⟨false,1870⟩,⟨false,1878⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1810170796320⟩,⟨false,1810764644581⟩⟩, [
        ⟨⟨false,1798807409257⟩,⟨false,1799406675750⟩⟩,
        ⟨⟨true,201804697762⟩,⟨true,201644277688⟩⟩,
        ⟨⟨false,22635177587⟩,⟨false,22663882688⟩⟩, ⟨⟨true,2548787129⟩,⟨true,2544331839⟩⟩,
        ⟨⟨false,286384550⟩,⟨false,287027320⟩⟩, ⟨⟨true,32366580⟩,⟨true,32277846⟩⟩,
        ⟨⟨false,3642752⟩,⟨false,3654671⟩⟩, ⟨⟨true,413218⟩,⟨true,411625⟩⟩,
        ⟨⟨false,46561⟩,⟨false,46795⟩⟩, ⟨⟨true,5325⟩,⟨true,5256⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1810170796320⟩,⟨false,1810764644581⟩⟩,
        ⟨⟨true,203082030071⟩,⟨true,202921601807⟩⟩,
        ⟨⟨false,22778951617⟩,⟨false,22807728575⟩⟩, ⟨⟨true,2565008013⟩,⟨true,2560536469⟩⟩,
        ⟨⟨false,288213365⟩,⟨false,288858908⟩⟩, ⟨⟨true,32573667⟩,⟨true,32484509⟩⟩,
        ⟨⟨false,3666138⟩,⟨false,3678113⟩⟩, ⟨⟨true,415877⟩,⟨true,414274⟩⟩,
        ⟨⟨false,46861⟩,⟨false,47095⟩⟩, ⟨⟨true,5358⟩,⟨true,5289⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3129910005975⟩,⟨false,3130886744407⟩⟩, [
        ⟨⟨false,3112260445163⟩,⟨false,3113246549714⟩⟩,
        ⟨⟨true,330078333231⟩,⟨true,329812140996⟩⟩,
        ⟨⟨false,35164815370⟩,⟨false,35210677687⟩⟩, ⟨⟨true,3778264218⟩,⟨true,3771444445⟩⟩,
        ⟨⟨false,406779139⟩,⟨false,407722680⟩⟩, ⟨⟨true,44236083⟩,⟨true,44110830⟩⟩,
        ⟨⟨false,4807759⟩,⟨false,4824006⟩⟩, ⟨⟨true,528626⟩,⟨true,526507⟩⟩,
        ⟨⟨false,57892⟩,⟨false,58223⟩⟩, ⟨⟨true,6478⟩,⟨true,6355⟩⟩,
        ⟨⟨false,662⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3129910005975⟩,⟨false,3130886744407⟩⟩,
        ⟨⟨true,331971275089⟩,⟨true,331705117553⟩⟩,
        ⟨⟨false,35368992825⟩,⟨false,35414957311⟩⟩, ⟨⟨true,3800428363⟩,⟨true,3793585879⟩⟩,
        ⟨⟨false,409192472⟩,⟨false,410139769⟩⟩, ⟨⟨true,44500946⟩,⟨true,44375142⟩⟩,
        ⟨⟨false,4836840⟩,⟨false,4853158⟩⟩, ⟨⟨true,531852⟩,⟨true,529720⟩⟩,
        ⟨⟨false,58249⟩,⟨false,58576⟩⟩, ⟨⟨true,6516⟩,⟨true,6394⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4084124544857⟩,⟨false,4085341970682⟩⟩, [
        ⟨⟨false,4063182124165⟩,⟨false,4064411612379⟩⟩,
        ⟨⟨true,409067679707⟩,⟨true,408732067015⟩⟩,
        ⟨⟨false,41731363747⟩,⟨false,41787216531⟩⟩, ⟨⟨true,4327207591⟩,⟨true,4319192893⟩⟩,
        ⟨⟨false,452582835⟩,⟨false,453657408⟩⟩, ⟨⟨true,48089257⟩,⟨true,47950319⟩⟩,
        ⟨⟨false,5130352⟩,⟨false,5148016⟩⟩, ⟨⟨true,555947⟩,⟨true,553660⟩⟩,
        ⟨⟨false,60161⟩,⟨false,60555⟩⟩, ⟨⟨true,6698⟩,⟨true,6525⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4084124544857⟩,⟨false,4085341970682⟩⟩,
        ⟨⟨true,411235254214⟩,⟨true,410899719293⟩⟩,
        ⟨⟨false,41958510243⟩,⟨false,42014477211⟩⟩, ⟨⟨true,4351299486⟩,⟨true,4343259723⟩⟩,
        ⟨⟨false,455157950⟩,⟨false,456236591⟩⟩, ⟨⟨true,48367782⟩,⟨true,48228253⟩⟩,
        ⟨⟨false,5160585⟩,⟨false,5178321⟩⟩, ⟨⟨true,559271⟩,⟨true,556972⟩⟩,
        ⟨⟨false,60528⟩,⟨false,60916⟩⟩, ⟨⟨true,6736⟩,⟨true,6565⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4768340633693⟩,⟨false,4769704750990⟩⟩, [
        ⟨⟨false,4745794144759⟩,⟨false,4747172048595⟩⟩,
        ⟨⟨true,455760054744⟩,⟨true,455378957147⟩⟩,
        ⟨⟨false,44931147224⟩,⟨false,44992627357⟩⟩, ⟨⟨true,4548084744⟩,⟨true,4539504181⟩⟩,
        ⟨⟨false,467807002⟩,⟨false,468933439⟩⟩, ⟨⟨true,49149548⟩,⟨true,49006074⟩⟩,
        ⟨⟨false,5203803⟩,⟨false,5221877⟩⟩, ⟨⟨true,561130⟩,⟨true,558768⟩⟩,
        ⟨⟨false,60496⟩,⟨false,60942⟩⟩, ⟨⟨true,6747⟩,⟨true,6526⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4768340633693⟩,⟨false,4769704750990⟩⟩,
        ⟨⟨true,458038044255⟩,⟨true,457657053225⟩⟩,
        ⟨⟨false,45165925770⟩,⟨false,45227524501⟩⟩, ⟨⟨true,4572706676⟩,⟨true,4564100284⟩⟩,
        ⟨⟨false,470418948⟩,⟨false,471549537⟩⟩, ⟨⟨true,49430655⟩,⟨true,49286578⟩⟩,
        ⟨⟨false,5234218⟩,⟨false,5252362⟩⟩, ⟨⟨true,564466⟩,⟨true,562092⟩⟩,
        ⟨⟨false,60865⟩,⟨false,61303⟩⟩, ⟨⟨true,6785⟩,⟨true,6566⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5254893322819⟩,⟨false,5256343364259⟩⟩, [
        ⟨⟨false,5231642531197⟩,⟨false,5233107377692⟩⟩,
        ⟨⟨true,481836009266⟩,⟨true,481425088895⟩⟩,
        ⟨⟨false,46336179863⟩,⟨false,46400682048⟩⟩, ⟨⟨true,4624581083⟩,⟨true,4615756731⟩⟩,
        ⟨⟨false,471969502⟩,⟨false,473113798⟩⟩, ⟨⟨true,49379301⟩,⟨true,49234559⟩⟩,
        ⟨⟨false,5216395⟩,⟨false,5234588⟩⟩, ⟨⟨true,561859⟩,⟨true,559443⟩⟩,
        ⟨⟨false,60511⟩,⟨false,61005⟩⟩, ⟨⟨true,6779⟩,⟨true,6510⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5254893322819⟩,⟨false,5256343364259⟩⟩,
        ⟨⟨true,484152207182⟩,⟨true,483741408247⟩⟩,
        ⟨⟨false,46573044968⟩,⟨false,46637667220⟩⟩, ⟨⟨true,4649317771⟩,⟨true,4640467370⟩⟩,
        ⟨⟨false,474587767⟩,⟨false,475736237⟩⟩, ⟨⟨true,49660759⟩,⟨true,49515411⟩⟩,
        ⟨⟨false,5246832⟩,⟨false,5265092⟩⟩, ⟨⟨true,565196⟩,⟨true,562768⟩⟩,
        ⟨⟨false,60880⟩,⟨false,61366⟩⟩, ⟨⟨true,6817⟩,⟨true,6550⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5598021050402⟩,⟨false,5599518734763⟩⟩, [
        ⟨⟨false,5574508131440⟩,⟨false,5576021159506⟩⟩,
        ⟨⟨true,495163838744⟩,⟨true,494733288242⟩⟩,
        ⟨⟨false,46858934778⟩,⟨false,46924940993⟩⟩, ⟨⟨true,4645440032⟩,⟨true,4636525381⟩⟩,
        ⟨⟨false,472803460⟩,⟨false,473952694⟩⟩, ⟨⟨true,49413391⟩,⟨true,49268367⟩⟩,
        ⟨⟨false,5217756⟩,⟨false,5236006⟩⟩, ⟨⟨true,561941⟩,⟨true,559475⟩⟩,
        ⟨⟨false,60495⟩,⟨false,61037⟩⟩, ⟨⟨true,6811⟩,⟨true,6494⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5598021050402⟩,⟨false,5599518734763⟩⟩,
        ⟨⟨true,497490444917⟩,⟨true,497060021591⟩⟩,
        ⟨⟨false,47096218059⟩,⟨false,47162344762⟩⟩, ⟨⟨true,4670193729⟩,⟨true,4661252973⟩⟩,
        ⟨⟨false,475422421⟩,⟨false,476575830⟩⟩, ⟨⟨true,49694877⟩,⟨true,49549246⟩⟩,
        ⟨⟨false,5248193⟩,⟨false,5266512⟩⟩, ⟨⟨true,565278⟩,⟨true,562800⟩⟩,
        ⟨⟨false,60864⟩,⟨false,61398⟩⟩, ⟨⟨true,6849⟩,⟨true,6534⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5837998863859⟩,⟨false,5839520821280⟩⟩, [
        ⟨⟨false,5814414651806⟩,⟨false,5815952186630⟩⟩,
        ⟨⟨true,500922957477⟩,⟨true,500479392009⟩⟩,
        ⟨⟨false,47000940427⟩,⟨false,47067593138⟩⟩, ⟨⟨true,4649073718⟩,⟨true,4640133911⟩⟩,
        ⟨⟨false,472897377⟩,⟨false,474047539⟩⟩, ⟨⟨true,49415937⟩,⟨true,49270841⟩⟩,
        ⟨⟨false,5217799⟩,⟨false,5236098⟩⟩, ⟨⟨true,561973⟩,⟨true,559459⟩⟩,
        ⟨⟨false,60479⟩,⟨false,61069⟩⟩, ⟨⟨true,6843⟩,⟨true,6478⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5837998863859⟩,⟨false,5839520821280⟩⟩,
        ⟨⟨true,503251373865⟩,⟨true,502807936866⟩⟩,
        ⟨⟨false,47238270862⟩,⟨false,47305044148⟩⟩, ⟨⟨true,4673828674⟩,⟨true,4664862754⟩⟩,
        ⟨⟨false,475516372⟩,⟨false,476670709⟩⟩, ⟨⟨true,49697424⟩,⟨true,49551720⟩⟩,
        ⟨⟨false,5248236⟩,⟨false,5266604⟩⟩, ⟨⟨true,565310⟩,⟨true,562784⟩⟩,
        ⟨⟨false,60848⟩,⟨false,61430⟩⟩, ⟨⟨true,6881⟩,⟨true,6518⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6004445763513⟩,⟨false,6005978288984⟩⟩, [
        ⟨⟨false,5980853174515⟩,⟨false,5982401332422⟩⟩,
        ⟨⟨true,502433032482⟩,⟨true,501980749028⟩⟩,
        ⟨⟨false,47017547497⟩,⟨false,47084382495⟩⟩, ⟨⟨true,4649280401⟩,⟨true,4640337234⟩⟩,
        ⟨⟨false,472899996⟩,⟨false,474050255⟩⟩, ⟨⟨true,49416000⟩,⟨true,49270856⟩⟩,
        ⟨⟨false,5217783⟩,⟨false,5236130⟩⟩, ⟨⟨true,562005⟩,⟨true,559443⟩⟩,
        ⟨⟨false,60463⟩,⟨false,61101⟩⟩, ⟨⟨true,6875⟩,⟨true,6462⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6004445763513⟩,⟨false,6005978288984⟩⟩,
        ⟨⟨true,504761551378⟩,⟨true,504309396388⟩⟩,
        ⟨⟨false,47254879261⟩,⟨false,47321834842⟩⟩, ⟨⟨true,4674035375⟩,⟨true,4665066095⟩⟩,
        ⟨⟨false,475518991⟩,⟨false,476673425⟩⟩, ⟨⟨true,49697487⟩,⟨true,49551735⟩⟩,
        ⟨⟨false,5248220⟩,⟨false,5266636⟩⟩, ⟨⟨true,565342⟩,⟨true,562768⟩⟩,
        ⟨⟨false,60832⟩,⟨false,61462⟩⟩, ⟨⟨true,6913⟩,⟨true,6502⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6118934188486⟩,⟨false,6120473941253⟩⟩, [
        ⟨⟨false,6095338490418⟩,⟨false,6096893903263⟩⟩,
        ⟨⟨true,501754584787⟩,⟨true,501296376290⟩⟩,
        ⟨⟨false,47023698033⟩,⟨false,47090612655⟩⟩, ⟨⟨true,4649217522⟩,⟨true,4640273146⟩⟩,
        ⟨⟨false,472900666⟩,⟨false,474050986⟩⟩, ⟨⟨true,49416013⟩,⟨true,49270821⟩⟩,
        ⟨⟨false,5217767⟩,⟨false,5236162⟩⟩, ⟨⟨true,562022⟩,⟨true,559412⟩⟩,
        ⟨⟨false,60447⟩,⟨false,61133⟩⟩, ⟨⟨true,6892⟩,⟨true,6431⟩⟩,
        ⟨⟨false,558⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6118934188486⟩,⟨false,6120473941253⟩⟩,
        ⟨⟨true,504083071802⟩,⟨true,503624992046⟩⟩,
        ⟨⟨false,47261030147⟩,⟨false,47328065353⟩⟩, ⟨⟨true,4673972491⟩,⟨true,4665002003⟩⟩,
        ⟨⟨false,475519661⟩,⟨false,476674156⟩⟩, ⟨⟨true,49697500⟩,⟨true,49551700⟩⟩,
        ⟨⟨false,5248204⟩,⟨false,5266668⟩⟩, ⟨⟨true,565359⟩,⟨true,562737⟩⟩,
        ⟨⟨false,60816⟩,⟨false,61494⟩⟩, ⟨⟨true,6930⟩,⟨true,6471⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6197029973748⟩,⟨false,6198577938272⟩⟩, [
        ⟨⟨false,6173416255959⟩,⟨false,6174979958521⟩⟩,
        ⟨⟨true,500115619587⟩,⟨true,499653319637⟩⟩,
        ⟨⟨false,47059573184⟩,⟨false,47126650847⟩⟩, ⟨⟨true,4648402100⟩,⟨true,4639452027⟩⟩,
        ⟨⟨false,472919811⟩,⟨false,474070337⟩⟩, ⟨⟨true,49415572⟩,⟨true,49270329⟩⟩,
        ⟨⟨false,5217757⟩,⟨false,5236200⟩⟩, ⟨⟨true,562038⟩,⟨true,559380⟩⟩,
        ⟨⟨false,60431⟩,⟨false,61165⟩⟩, ⟨⟨true,6908⟩,⟨true,6399⟩⟩,
        ⟨⟨false,542⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6197029973748⟩,⟨false,6198577938272⟩⟩,
        ⟨⟨true,502443696891⟩,⟨true,501981526718⟩⟩,
        ⟨⟨false,47296914926⟩,⟨false,47364113168⟩⟩, ⟨⟨true,4673156834⟩,⟨true,4664180653⟩⟩,
        ⟨⟨false,475538810⟩,⟨false,476693514⟩⟩, ⟨⟨true,49697059⟩,⟨true,49551208⟩⟩,
        ⟨⟨false,5248194⟩,⟨false,5266706⟩⟩, ⟨⟨true,565375⟩,⟨true,562705⟩⟩,
        ⟨⟨false,60800⟩,⟨false,61526⟩⟩, ⟨⟨true,6946⟩,⟨true,6439⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6249860251308⟩,⟨false,6251416007387⟩⟩, [
        ⟨⟨false,6226211480861⟩,⟨false,6227783065691⟩⟩,
        ⟨⟨true,498208502942⟩,⟨true,497743340443⟩⟩,
        ⟨⟨false,47129465359⟩,⟨false,47196738823⟩⟩, ⟨⟨true,4645804495⟩,⟨true,4636843747⟩⟩,
        ⟨⟨false,473017635⟩,⟨false,474168742⟩⟩, ⟨⟨true,49411864⟩,⟨true,49266547⟩⟩,
        ⟨⟨false,5217878⟩,⟨false,5236369⟩⟩, ⟨⟨true,562054⟩,⟨true,559348⟩⟩,
        ⟨⟨false,60415⟩,⟨false,61197⟩⟩, ⟨⟨true,6924⟩,⟨true,6367⟩⟩,
        ⟨⟨false,526⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6249860251308⟩,⟨false,6251416007387⟩⟩,
        ⟨⟨true,500535277476⟩,⟨true,500070246419⟩⟩,
        ⟨⟨false,47366856187⟩,⟨false,47434250211⟩⟩, ⟨⟨true,4670557359⟩,⟨true,4661570499⟩⟩,
        ⟨⟨false,475636705⟩,⟨false,476791994⟩⟩, ⟨⟨true,49693349⟩,⟨true,49547424⟩⟩,
        ⟨⟨false,5248315⟩,⟨false,5266875⟩⟩, ⟨⟨true,565391⟩,⟨true,562673⟩⟩,
        ⟨⟨false,60784⟩,⟨false,61558⟩⟩, ⟨⟨true,6962⟩,⟨true,6407⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6285303005989⟩,⟨false,6286865500641⟩⟩, [
        ⟨⟨false,6261607164543⟩,⟨false,6263185571694⟩⟩,
        ⟨⟨true,496392004772⟩,⟨true,495924816812⟩⟩,
        ⟨⟨false,47223362201⟩,⟨false,47290830041⟩⟩, ⟨⟨true,4640915860⟩,⟨true,4631940597⟩⟩,
        ⟨⟨false,473273931⟩,⟨false,474426070⟩⟩, ⟨⟨true,49398357⟩,⟨true,49252926⟩⟩,
        ⟨⟨false,5218575⟩,⟨false,5237115⟩⟩, ⟨⟨true,562039⟩,⟨true,559285⟩⟩,
        ⟨⟨false,60399⟩,⟨false,61229⟩⟩, ⟨⟨true,6940⟩,⟨true,6335⟩⟩,
        ⟨⟨false,510⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6285303005989⟩,⟨false,6286865500641⟩⟩,
        ⟨⟨true,498716328712⟩,⟨true,498249274103⟩⟩,
        ⟨⟨false,47460881523⟩,⟨false,47528469926⟩⟩, ⟨⟨true,4665661941⟩,⟨true,4656660558⟩⟩,
        ⟨⟨false,475893362⟩,⟨false,477049683⟩⟩, ⟨⟨true,49679823⟩,⟨true,49533787⟩⟩,
        ⟨⟨false,5249012⟩,⟨false,5267623⟩⟩, ⟨⟨true,565376⟩,⟨true,562610⟩⟩,
        ⟨⟨false,60768⟩,⟨false,61590⟩⟩, ⟨⟨true,6978⟩,⟨true,6375⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6308883957451⟩,⟨false,6310451948315⟩⟩, [
        ⟨⟨false,6285135601948⟩,⟨false,6286719573795⟩⟩,
        ⟨⟨true,494825450088⟩,⟨true,494356816738⟩⟩,
        ⟨⟨false,47328115195⟩,⟨false,47395758538⟩⟩, ⟨⟨true,4633880750⟩,⟨true,4624888641⟩⟩,
        ⟨⟨false,473748418⟩,⟨false,474902057⟩⟩, ⟨⟨true,49366242⟩,⟨true,49220640⟩⟩,
        ⟨⟨false,5220738⟩,⟨false,5239333⟩⟩, ⟨⟨true,561914⟩,⟨true,559110⟩⟩,
        ⟨⟨false,60385⟩,⟨false,61263⟩⟩, ⟨⟨true,6956⟩,⟨true,6303⟩⟩,
        ⟨⟨false,494⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6308883957451⟩,⟨false,6310451948315⟩⟩,
        ⟨⟨true,497146247329⟩,⟨true,496677749141⟩⟩,
        ⟨⟨false,47565872391⟩,⟨false,47633636335⟩⟩, ⟨⟨true,4658610718⟩,⟨true,4649592474⟩⟩,
        ⟨⟨false,476368944⟩,⟨false,477526769⟩⟩, ⟨⟨true,49647632⟩,⟨true,49501428⟩⟩,
        ⟨⟨false,5251178⟩,⟨false,5269850⟩⟩, ⟨⟨true,565249⟩,⟨true,562435⟩⟩,
        ⟨⟨false,60754⟩,⟨false,61624⟩⟩, ⟨⟨true,6994⟩,⟨true,6343⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6324443056957⟩,⟨false,6326015347450⟩⟩, [
        ⟨⟨false,6300642385509⟩,⟨false,6302230708458⟩⟩,
        ⟨⟨true,493555343329⟩,⟨true,493085663142⟩⟩,
        ⟨⟨false,47432442709⟩,⟨false,47500235987⟩⟩, ⟨⟨true,4625286365⟩,⟨true,4616276758⟩⟩,
        ⟨⟨false,474458449⟩,⟨false,475613968⟩⟩, ⟨⟨true,49307434⟩,⟨true,49161600⟩⟩,
        ⟨⟨false,5225603⟩,⟨false,5244264⟩⟩, ⟨⟨true,561530⟩,⟨true,558675⟩⟩,
        ⟨⟨false,60395⟩,⟨false,61321⟩⟩, ⟨⟨true,6972⟩,⟨true,6271⟩⟩,
        ⟨⟨false,478⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6324443056957⟩,⟨false,6326015347450⟩⟩,
        ⟨⟨true,495871830788⟩,⟨true,495402287444⟩⟩,
        ⟨⟨false,47670555963⟩,⟨false,47738469923⟩⟩, ⟨⟨true,4649986829⟩,⟨true,4640951070⟩⟩,
        ⟨⟨false,477081425⟩,⟨false,478241134⟩⟩, ⟨⟨true,49588623⟩,⟨true,49442183⟩⟩,
        ⟨⟨false,5256059⟩,⟨false,5274797⟩⟩, ⟨⟨true,564863⟩,⟨true,561999⟩⟩,
        ⟨⟨false,60764⟩,⟨false,61683⟩⟩, ⟨⟨true,7010⟩,⟨true,6311⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6334624207750⟩,⟨false,6336199755347⟩⟩, [
        ⟨⟨false,6310775314087⟩,⟨false,6312366930248⟩⟩,
        ⟨⟨true,492569468003⟩,⟨true,492099016150⟩⟩,
        ⟨⟨false,47528558843⟩,⟨false,47596475625⟩⟩, ⟨⟨true,4615896366⟩,⟨true,4606869866⟩⟩,
        ⟨⟨false,475377693⟩,⟨false,476535338⟩⟩, ⟨⟨true,49217282⟩,⟨true,49071149⟩⟩,
        ⟨⟨false,5234443⟩,⟨false,5253181⟩⟩, ⟨⟨true,560681⟩,⟨true,557774⟩⟩,
        ⟨⟨false,60456⟩,⟨false,61431⟩⟩, ⟨⟨true,6988⟩,⟨true,6239⟩⟩,
        ⟨⟨false,462⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6334624207750⟩,⟨false,6336199755347⟩⟩,
        ⟨⟨true,494881244322⟩,⟨true,494410930536⟩⟩,
        ⟨⟨false,47767133297⟩,⟨false,47835170895⟩⟩, ⟨⟨true,4640551586⟩,⟨true,4631498900⟩⟩,
        ⟨⟨false,478005117⟩,⟨false,479166958⟩⟩, ⟨⟨true,49498030⟩,⟨true,49351294⟩⟩,
        ⟨⟨false,5264946⟩,⟨false,5283757⟩⟩, ⟨⟨true,564009⟩,⟨true,561096⟩⟩,
        ⟨⟨false,60826⟩,⟨false,61794⟩⟩, ⟨⟨true,7026⟩,⟨true,6279⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6341231120289⟩,⟨false,6342809071480⟩⟩, [
        ⟨⟨false,6317340267212⟩,⟨false,6318934310649⟩⟩,
        ⟨⟨true,491829308076⟩,⟨true,491358289908⟩⟩,
        ⟨⟨false,47612136007⟩,⟨false,47680151771⟩⟩, ⟨⟨true,4606444511⟩,⟨true,4597402556⟩⟩,
        ⟨⟨false,476448266⟩,⟨false,477608165⟩⟩, ⟨⟨true,49095853⟩,⟨true,48949371⟩⟩,
        ⟨⟨false,5248219⟩,⟨false,5267044⟩⟩, ⟨⟨true,559136⟩,⟨true,556172⟩⟩,
        ⟨⟨false,60610⟩,⟨false,61635⟩⟩, ⟨⟨true,6992⟩,⟨true,6194⟩⟩,
        ⟨⟨false,446⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6341231120289⟩,⟨false,6342809071480⟩⟩,
        ⟨⟨true,494136339026⟩,⟨true,493665459616⟩⟩,
        ⟨⟨false,47851247955⟩,⟨false,47919384711⟩⟩, ⟨⟨true,4631038755⟩,⟨true,4621970567⟩⟩,
        ⟨⟨false,479082617⟩,⟨false,480246720⟩⟩, ⟨⟨true,49375810⟩,⟨true,49228726⟩⟩,
        ⟨⟨false,5278811⟩,⟨false,5297708⟩⟩, ⟨⟨true,562452⟩,⟨true,559488⟩⟩,
        ⟨⟨false,60982⟩,⟨false,61998⟩⟩, ⟨⟨true,7029⟩,⟨true,6234⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
        ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

private theorem stepA240 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA224 (grid.drop 240) = accA240 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA240 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    joinBand grid 112 stepA112 <|
    joinBand grid 128 stepA128 <|
    joinBand grid 144 stepA144 <|
    joinBand grid 160 stepA160 <|
    joinBand grid 176 stepA176 <|
    joinBand grid 192 stepA192 <|
    joinBand grid 208 stepA208 <|
    joinBand grid 224 stepA224 <|
    stepA240

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,5345175091036⟩,⟨false,5351613463662⟩⟩, [
        ⟨⟨false,5312584248566⟩,⟨false,5319027069416⟩⟩,
        ⟨⟨true,587893708448⟩,⟨true,586737828575⟩⟩,
        ⟨⟨false,64888423916⟩,⟨false,65066080807⟩⟩, ⟨⟨true,7210973772⟩,⟨true,7185705309⟩⟩,
        ⟨⟨false,796790106⟩,⟨false,800221060⟩⟩, ⟨⟨true,88919181⟩,⟨true,88467400⟩⟩,
        ⟨⟨false,9835095⟩,⟨false,9893336⟩⟩, ⟨⟨true,1102169⟩,⟨true,1094754⟩⟩,
        ⟨⟨false,121994⟩,⟨false,122956⟩⟩, ⟨⟨true,13751⟩,⟨true,13595⟩⟩,
        ⟨⟨false,1495⟩,⟨false,1563⟩⟩, ⟨⟨true,200⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5345175091036⟩,⟨false,5351613463662⟩⟩,
        ⟨⟨true,591505138678⟩,⟨true,590346947394⟩⟩,
        ⟨⟨false,65288625818⟩,⟨false,65466854169⟩⟩, ⟨⟨true,7255507366⟩,⟨true,7230139985⟩⟩,
        ⟨⟨false,801730043⟩,⟨false,805175994⟩⟩, ⟨⟨true,89471182⟩,⟨true,89017280⟩⟩,
        ⟨⟨false,9896379⟩,⟨false,9954907⟩⟩, ⟨⟨true,1109045⟩,⟨true,1101592⟩⟩,
        ⟨⟨false,122758⟩,⟨false,123723⟩⟩, ⟨⟨true,13836⟩,⟨true,13679⟩⟩,
        ⟨⟨false,1505⟩,⟨false,1571⟩⟩, ⟨⟨true,200⟩,⟨true,144⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8724543295582⟩,⟨false,8734550545295⟩⟩, [
        ⟨⟨false,8676286986119⟩,⟨false,8686304776951⟩⟩,
        ⟨⟨true,912217836565⟩,⟨true,910450930462⟩⟩,
        ⟨⟨false,96097567364⟩,⟨false,96360303106⟩⟩, ⟨⟨true,10235964777⟩,⟨true,10199909755⟩⟩,
        ⟨⟨false,1088413086⟩,⟨false,1093140379⟩⟩, ⟨⟨true,117332618⟩,⟨true,116730276⟩⟩,
        ⟨⟨false,12578818⟩,⟨false,12654164⟩⟩, ⟨⟨true,1370890⟩,⟨true,1361540⟩⟩,
        ⟨⟨false,147962⟩,⟨false,149169⟩⟩, ⟨⟨true,16334⟩,⟨true,16105⟩⟩,
        ⟨⟨false,1718⟩,⟨false,1839⟩⟩, ⟨⟨true,250⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8724543295582⟩,⟨false,8734550545295⟩⟩,
        ⟨⟨true,917342960953⟩,⟨true,915573044376⟩⟩,
        ⟨⟨false,96644152031⟩,⟨false,96907653433⟩⟩, ⟨⟨true,10294716577⟩,⟨true,10258531353⟩⟩,
        ⟨⟨false,1094730292⟩,⟨false,1099476848⟩⟩, ⟨⟨true,118019078⟩,⟨true,117414081⟩⟩,
        ⟨⟨false,12653149⟩,⟨false,12728844⟩⟩, ⟨⟨true,1379046⟩,⟨true,1369649⟩⟩,
        ⟨⟨false,148852⟩,⟨false,150061⟩⟩, ⟨⟨true,16429⟩,⟨true,16200⟩⟩,
        ⟨⟨false,1728⟩,⟨false,1847⟩⟩, ⟨⟨true,250⟩,⟨true,142⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10842640901745⟩,⟨false,10854570763781⟩⟩, [
        ⟨⟨false,10787254418095⟩,⟨false,10799199673312⟩⟩,
        ⟨⟨true,1085523906543⟩,⟨true,1083440233252⟩⟩,
        ⟨⟨false,110309166993⟩,⟨false,110611236657⟩⟩,
        ⟨⟨true,11410725400⟩,⟨true,11370312843⟩⟩, ⟨⟨false,1185035232⟩,⟨false,1190216439⟩⟩,
        ⟨⟨true,125373616⟩,⟨true,124725735⟩⟩, ⟨⟨false,13241956⟩,⟨false,13321777⟩⟩,
        ⟨⟨true,1426462⟩,⟨true,1416648⟩⟩, ⟨⟨false,152531⟩,⟨false,153824⟩⟩,
        ⟨⟨true,16748⟩,⟨true,16463⟩⟩, ⟨⟨false,1723⟩,⟨false,1896⟩⟩, ⟨⟨true,282⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10842640901745⟩,⟨false,10854570763781⟩⟩,
        ⟨⟨true,1091236404919⟩,⟨true,1089149560184⟩⟩,
        ⟨⟨false,110904229145⟩,⟨false,111207124927⟩⟩,
        ⟨⟨true,11473497717⟩,⟨true,11432945977⟩⟩, ⟨⟨false,1191685166⟩,⟨false,1196886709⟩⟩,
        ⟨⟨true,126087850⟩,⟨true,125437200⟩⟩, ⟨⟨false,13318591⟩,⟨false,13398775⟩⟩,
        ⟨⟨true,1434807⟩,⟨true,1424952⟩⟩, ⟨⟨false,153439⟩,⟨false,154733⟩⟩,
        ⟨⟨true,16843⟩,⟨true,16559⟩⟩, ⟨⟨false,1733⟩,⟨false,1904⟩⟩, ⟨⟨true,282⟩,⟨true,126⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12158754274990⟩,⟨false,12171683603390⟩⟩, [
        ⟨⟨false,12100349104546⟩,⟨false,12113296969287⟩⟩,
        ⟨⟨true,1174418251399⟩,⟨true,1172173063266⟩⟩,
        ⟨⟨false,116327644150⟩,⟨false,116647186935⟩⟩,
        ⟨⟨true,11822071668⟩,⟨true,11780015007⟩⟩, ⟨⟨false,1213024313⟩,⟨false,1218349681⟩⟩,
        ⟨⟨true,127304430⟩,⟨true,126644400⟩⟩, ⟨⟨false,13373907⟩,⟨false,13454750⟩⟩,
        ⟨⟨true,1435668⟩,⟨true,1425733⟩⟩, ⟨⟨false,153138⟩,⟨false,154485⟩⟩,
        ⟨⟨true,16817⟩,⟨true,16482⟩⟩, ⟨⟨false,1707⟩,⟨false,1928⟩⟩, ⟨⟨true,314⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12158754274990⟩,⟨false,12171683603390⟩⟩,
        ⟨⟨true,1180336259473⟩,⟨true,1178087885610⟩⟩,
        ⟨⟨false,116936744952⟩,⟨false,117257130782⟩⟩,
        ⟨⟨true,11885808639⟩,⟨true,11843610508⟩⟩, ⟨⟨false,1219740438⟩,⟨false,1225086378⟩⟩,
        ⟨⟨true,128023251⟩,⟨true,127360433⟩⟩, ⟨⟨false,13450859⟩,⟨false,13532064⟩⟩,
        ⟨⟨true,1444033⟩,⟨true,1434059⟩⟩, ⟨⟨false,154048⟩,⟨false,155396⟩⟩,
        ⟨⟨true,16912⟩,⟨true,16578⟩⟩, ⟨⟨false,1717⟩,⟨false,1936⟩⟩, ⟨⟨true,314⟩,⟨true,110⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12969486639915⟩,⟨false,12982911470926⟩⟩, [
        ⟨⟨false,12909928757055⟩,⟨false,12923373869392⟩⟩,
        ⟨⟨true,1217504185596⟩,⟨true,1215177879638⟩⟩,
        ⟨⟨false,118625974119⟩,⟨false,118952868069⟩⟩,
        ⟨⟨true,11946189625⟩,⟨true,11903570594⟩⟩, ⟨⟨false,1219704202⟩,⟨false,1225069316⟩⟩,
        ⟨⟨true,127670230⟩,⟨true,127007485⟩⟩, ⟨⟨false,13393730⟩,⟨false,13474781⟩⟩,
        ⟨⟨true,1436792⟩,⟨true,1426799⟩⟩, ⟨⟨false,153175⟩,⟨false,154570⟩⟩,
        ⟨⟨true,16849⟩,⟨true,16466⟩⟩, ⟨⟨false,1691⟩,⟨false,1960⟩⟩, ⟨⟨true,346⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12969486639915⟩,⟨false,12982911470926⟩⟩,
        ⟨⟨true,1223484152723⟩,⟨true,1221154670604⟩⟩,
        ⟨⟨false,119238425199⟩,⟨false,119566166361⟩⟩,
        ⟨⟨true,12010109191⟩,⟨true,11967348210⟩⟩, ⟨⟨false,1226430276⟩,⟨false,1231816005⟩⟩,
        ⟨⟨true,128389598⟩,⟨true,127724066⟩⟩, ⟨⟨false,13470713⟩,⟨false,13552125⟩⟩,
        ⟨⟨true,1445158⟩,⟨true,1435128⟩⟩, ⟨⟨false,154085⟩,⟨false,155481⟩⟩,
        ⟨⟨true,16944⟩,⟨true,16562⟩⟩, ⟨⟨false,1701⟩,⟨false,1968⟩⟩, ⟨⟨true,346⟩,⟨true,94⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13464593101099⟩,⟨false,13478247177197⟩⟩, [
        ⟨⟨false,13404661423188⟩,⟨false,13418336608465⟩⟩,
        ⟨⟨true,1236632319508⟩,⟨true,1234265623110⟩⟩,
        ⟨⟨false,119371014095⟩,⟨false,119700764968⟩⟩,
        ⟨⟨true,11975757077⟩,⟨true,11932972743⟩⟩, ⟨⟨false,1220876513⟩,⟨false,1226250419⟩⟩,
        ⟨⟨true,127717879⟩,⟨true,127054661⟩⟩, ⟨⟨false,13395627⟩,⟨false,13476742⟩⟩,
        ⟨⟨true,1436894⟩,⟨true,1426853⟩⟩, ⟨⟨false,153159⟩,⟨false,154602⟩⟩,
        ⟨⟨true,16881⟩,⟨true,16450⟩⟩, ⟨⟨false,1675⟩,⟨false,1992⟩⟩, ⟨⟨true,378⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13464593101099⟩,⟨false,13478247177197⟩⟩,
        ⟨⟨true,1242627031956⟩,⟨true,1240257165324⟩⟩,
        ⟨⟨false,119984053331⟩,⟨false,120314652287⟩⟩,
        ⟨⟨true,12039700397⟩,⟨true,11996774035⟩⟩, ⟨⟨false,1227603545⟩,⟨false,1232998075⟩⟩,
        ⟨⟨true,128437289⟩,⟨true,127771280⟩⟩, ⟨⟨false,13472610⟩,⟨false,13554088⟩⟩,
        ⟨⟨true,1445260⟩,⟨true,1435182⟩⟩, ⟨⟨false,154069⟩,⟨false,155513⟩⟩,
        ⟨⟨true,16976⟩,⟨true,16546⟩⟩, ⟨⟨false,1685⟩,⟨false,2000⟩⟩, ⟨⟨true,378⟩,⟨true,78⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13764341278341⟩,⟨false,13778089755850⟩⟩, [
        ⟨⟨false,13704320530486⟩,⟨false,13718090429115⟩⟩,
        ⟨⟨true,1243832845991⟩,⟨true,1241445963579⟩⟩,
        ⟨⟨false,119548331410⟩,⟨false,119879045037⟩⟩,
        ⟨⟨true,11980290958⟩,⟨true,11937469842⟩⟩, ⟨⟨false,1220993204⟩,⟨false,1226368430⟩⟩,
        ⟨⟨true,127721028⟩,⟨true,127057728⟩⟩, ⟨⟨false,13395686⟩,⟨false,13476851⟩⟩,
        ⟨⟨true,1436926⟩,⟨true,1426837⟩⟩, ⟨⟨false,153143⟩,⟨false,154634⟩⟩,
        ⟨⟨true,16913⟩,⟨true,16434⟩⟩, ⟨⟨false,1659⟩,⟨false,2024⟩⟩, ⟨⟨true,410⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13764341278341⟩,⟨false,13778089755850⟩⟩,
        ⟨⟨true,1249829815854⟩,⟨true,1247439764624⟩⟩,
        ⟨⟨false,120161429266⟩,⟨false,120492991111⟩⟩,
        ⟨⟨true,12044235835⟩,⟨true,12001272685⟩⟩, ⟨⟨false,1227720280⟩,⟨false,1233116130⟩⟩,
        ⟨⟨true,128440440⟩,⟨true,127774349⟩⟩, ⟨⟨false,13472669⟩,⟨false,13554197⟩⟩,
        ⟨⟨true,1445292⟩,⟨true,1435166⟩⟩, ⟨⟨false,154053⟩,⟨false,155545⟩⟩,
        ⟨⟨true,17008⟩,⟨true,16530⟩⟩, ⟨⟨false,1669⟩,⟨false,2032⟩⟩, ⟨⟨true,410⟩,⟨true,62⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13944249653067⟩,⟨false,13958028161014⟩⟩, [
        ⟨⟨false,13884219509041⟩,⟨false,13898019501811⟩⟩,
        ⟨⟨true,1245508965552⟩,⟨true,1243111758198⟩⟩,
        ⟨⟨false,119566950186⟩,⟨false,119897882099⟩⟩,
        ⟨⟨true,11980524062⟩,⟨true,11937698912⟩⟩, ⟨⟨false,1220996163⟩,⟨false,1226371500⟩⟩,
        ⟨⟨true,127721097⟩,⟨true,127057747⟩⟩, ⟨⟨false,13395670⟩,⟨false,13476883⟩⟩,
        ⟨⟨true,1436958⟩,⟨true,1426821⟩⟩, ⟨⟨false,153127⟩,⟨false,154666⟩⟩,
        ⟨⟨true,16945⟩,⟨true,16418⟩⟩, ⟨⟨false,1643⟩,⟨false,2056⟩⟩, ⟨⟨true,442⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13944249653067⟩,⟨false,13958028161014⟩⟩,
        ⟨⟨true,1251506050966⟩,⟨true,1249105674784⟩⟩,
        ⟨⟨false,120180049545⟩,⟨false,120511829685⟩⟩,
        ⟨⟨true,12044468961⟩,⟨true,12001501774⟩⟩, ⟨⟨false,1227723239⟩,⟨false,1233119200⟩⟩,
        ⟨⟨true,128440509⟩,⟨true,127774368⟩⟩, ⟨⟨false,13472653⟩,⟨false,13554229⟩⟩,
        ⟨⟨true,1445324⟩,⟨true,1435150⟩⟩, ⟨⟨false,154037⟩,⟨false,155577⟩⟩,
        ⟨⟨true,17040⟩,⟨true,16514⟩⟩, ⟨⟨false,1653⟩,⟨false,2064⟩⟩, ⟨⟨true,442⟩,⟨true,46⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14051291349369⟩,⟨false,14065086725963⟩⟩, [
        ⟨⟨false,13991258609613⟩,⟨false,14005075497173⟩⟩,
        ⟨⟨true,1244923396301⟩,⟨true,1242520245360⟩⟩,
        ⟨⟨false,119572078901⟩,⟨false,119903083785⟩⟩,
        ⟨⟨true,11980473468⟩,⟨true,11937647261⟩⟩, ⟨⟨false,1220996680⟩,⟨false,1226372077⟩⟩,
        ⟨⟨true,127721112⟩,⟨true,127057712⟩⟩, ⟨⟨false,13395654⟩,⟨false,13476915⟩⟩,
        ⟨⟨true,1436975⟩,⟨true,1426790⟩⟩, ⟨⟨false,153111⟩,⟨false,154698⟩⟩,
        ⟨⟨true,16962⟩,⟨true,16387⟩⟩, ⟨⟨false,1627⟩,⟨false,2088⟩⟩, ⟨⟨true,459⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14051291349369⟩,⟨false,14065086725963⟩⟩,
        ⟨⟨true,1250920456037⟩,⟨true,1248514136500⟩⟩,
        ⟨⟨false,120185178531⟩,⟨false,120517031647⟩⟩,
        ⟨⟨true,12044418364⟩,⟨true,12001450121⟩⟩, ⟨⟨false,1227723756⟩,⟨false,1233119777⟩⟩,
        ⟨⟨true,128440524⟩,⟨true,127774333⟩⟩, ⟨⟨false,13472637⟩,⟨false,13554261⟩⟩,
        ⟨⟨true,1445341⟩,⟨true,1435119⟩⟩, ⟨⟨false,154021⟩,⟨false,155609⟩⟩,
        ⟨⟨true,17057⟩,⟨true,16483⟩⟩, ⟨⟨false,1637⟩,⟨false,2096⟩⟩, ⟨⟨true,459⟩,⟨true,15⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14114424153963⟩,⟨false,14128239470446⟩⟩, [
        ⟨⟨false,14054377713569⟩,⟨false,14068214609117⟩⟩,
        ⟨⟨true,1243639790393⟩,⟨true,1241232687758⟩⟩,
        ⟨⟨false,119599333714⟩,⟨false,119930488444⟩⟩,
        ⟨⟨true,11979871632⟩,⟨true,11937040504⟩⟩, ⟨⟨false,1221010418⟩,⟨false,1226386001⟩⟩,
        ⟨⟨true,127720812⟩,⟨true,127057360⟩⟩, ⟨⟨false,13395641⟩,⟨false,13476950⟩⟩,
        ⟨⟨true,1436991⟩,⟨true,1426758⟩⟩, ⟨⟨false,153095⟩,⟨false,154730⟩⟩,
        ⟨⟨true,16978⟩,⟨true,16355⟩⟩, ⟨⟨false,1611⟩,⟨false,2120⟩⟩, ⟨⟨true,475⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14114424153963⟩,⟨false,14128239470446⟩⟩,
        ⟨⟨true,1249636547546⟩,⟨true,1247226277105⟩⟩,
        ⟨⟨false,120212440260⟩,⟨false,120544443219⟩⟩,
        ⟨⟨true,12043816365⟩,⟨true,12000843200⟩⟩, ⟨⟨false,1227737498⟩,⟨false,1233133705⟩⟩,
        ⟨⟨true,128440224⟩,⟨true,127773981⟩⟩, ⟨⟨false,13472624⟩,⟨false,13554296⟩⟩,
        ⟨⟨true,1445357⟩,⟨true,1435087⟩⟩, ⟨⟨false,154005⟩,⟨false,155641⟩⟩,
        ⟨⟨true,17073⟩,⟨true,16451⟩⟩, ⟨⟨false,1621⟩,⟨false,2128⟩⟩, ⟨⟨true,475⟩,⟨false,17⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14151338322126⟩,⟨false,14165171306136⟩⟩, [
        ⟨⟨false,14091268495254⟩,⟨false,14105123127596⟩⟩,
        ⟨⟨true,1242338196279⟩,⟨true,1239928349541⟩⟩,
        ⟨⟨false,119645933946⟩,⟨false,119977264371⟩⟩,
        ⟨⟨true,11978179040⟩,⟨true,11935338879⟩⟩, ⟨⟨false,1221072731⟩,⟨false,1226448785⟩⟩,
        ⟨⟨true,127718509⟩,⟨true,127054990⟩⟩, ⟨⟨false,13395707⟩,⟨false,13477064⟩⟩,
        ⟨⟨true,1437007⟩,⟨true,1426726⟩⟩, ⟨⟨false,153079⟩,⟨false,154762⟩⟩,
        ⟨⟨true,16994⟩,⟨true,16323⟩⟩, ⟨⟨false,1595⟩,⟨false,2152⟩⟩, ⟨⟨true,491⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14151338322126⟩,⟨false,14165171306136⟩⟩,
        ⟨⟨true,1248334104066⟩,⟨true,1245921090566⟩⟩,
        ⟨⟨false,120259071770⟩,⟨false,120591250434⟩⟩,
        ⟨⟨true,12042122608⟩,⟨true,11999140403⟩⟩, ⟨⟨false,1227799852⟩,⟨false,1233196535⟩⟩,
        ⟨⟨true,128437920⟩,⟨true,127771610⟩⟩, ⟨⟨false,13472690⟩,⟨false,13554410⟩⟩,
        ⟨⟨true,1445373⟩,⟨true,1435055⟩⟩, ⟨⟨false,153989⟩,⟨false,155673⟩⟩,
        ⟨⟨true,17089⟩,⟨true,16419⟩⟩, ⟨⟨false,1605⟩,⟨false,2160⟩⟩, ⟨⟨true,491⟩,⟨false,49⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14172736017095⟩,⟨false,14186582821955⟩⟩, [
        ⟨⟨false,14112638863103⟩,⟨false,14126507370061⟩⟩,
        ⟨⟨true,1241263088585⟩,⟨true,1238851294218⟩⟩,
        ⟨⟨false,119700414272⟩,⟨false,120031913351⟩⟩,
        ⟨⟨true,11975398070⟩,⟨true,11932545881⟩⟩, ⟨⟨false,1221215691⟩,⟨false,1226592574⟩⟩,
        ⟨⟨true,127711129⟩,⟨true,127047513⟩⟩, ⟨⟨false,13396070⟩,⟨false,13477478⟩⟩,
        ⟨⟨true,1437011⟩,⟨true,1426682⟩⟩, ⟨⟨false,153063⟩,⟨false,154794⟩⟩,
        ⟨⟨true,17010⟩,⟨true,16291⟩⟩, ⟨⟨false,1579⟩,⟨false,2184⟩⟩, ⟨⟨true,507⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14172736017095⟩,⟨false,14186582821955⟩⟩,
        ⟨⟨true,1247257601503⟩,⟨true,1244842641274⟩⟩,
        ⟨⟨false,120313623816⟩,⟨false,120645971168⟩⟩,
        ⟨⟨true,12039337924⟩,⟨true,11996343684⟩⟩, ⟨⟨false,1227943008⟩,⟨false,1233340517⟩⟩,
        ⟨⟨true,128430531⟩,⟨true,127764122⟩⟩, ⟨⟨false,13473053⟩,⟨false,13554824⟩⟩,
        ⟨⟨true,1445377⟩,⟨true,1435011⟩⟩, ⟨⟨false,153973⟩,⟨false,155705⟩⟩,
        ⟨⟨true,17105⟩,⟨true,16387⟩⟩, ⟨⟨false,1589⟩,⟨false,2192⟩⟩, ⟨⟨true,507⟩,⟨false,81⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14185032383598⟩,⟨false,14198889243454⟩⟩, [
        ⟨⟨false,14124908782264⟩,⟨false,14138787379396⟩⟩,
        ⟨⟨true,1240460481591⟩,⟨true,1238047276554⟩⟩,
        ⟨⟨false,119753142378⟩,⟨false,120084788683⟩⟩,
        ⟨⟨true,11971918859⟩,⟨true,11929053358⟩⟩, ⟨⟨false,1221446251⟩,⟨false,1226824280⟩⟩,
        ⟨⟨true,127695807⟩,⟨true,127032052⟩⟩, ⟨⟨false,13397072⟩,⟨false,13478535⟩⟩,
        ⟨⟨true,1436966⟩,⟨true,1426589⟩⟩, ⟨⟨false,153047⟩,⟨false,154826⟩⟩,
        ⟨⟨true,17026⟩,⟨true,16259⟩⟩, ⟨⟨false,1563⟩,⟨false,2216⟩⟩, ⟨⟨true,523⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14185032383598⟩,⟨false,14198889243454⟩⟩,
        ⟨⟨true,1246453249363⟩,⟨true,1244036879047⟩⟩,
        ⟨⟨false,120366467573⟩,⟨false,120698962236⟩⟩,
        ⟨⟨true,12035851013⟩,⟨true,11992843454⟩⟩, ⟨⟨false,1228174082⟩,⟨false,1233572738⟩⟩,
        ⟨⟨true,128415171⟩,⟨true,127748626⟩⟩, ⟨⟨false,13474056⟩,⟨false,13555882⟩⟩,
        ⟨⟨true,1445332⟩,⟨true,1434918⟩⟩, ⟨⟨false,153957⟩,⟨false,155737⟩⟩,
        ⟨⟨true,17121⟩,⟨true,16355⟩⟩, ⟨⟨false,1573⟩,⟨false,2224⟩⟩, ⟨⟨true,523⟩,⟨false,113⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14192037615321⟩,⟨false,14205901438837⟩⟩, [
        ⟨⟨false,14131891193696⟩,⟨false,14145776774006⟩⟩,
        ⟨⟨true,1239897736777⟩,⟨true,1237483515010⟩⟩,
        ⟨⟨false,119798627729⟩,⟨false,120130395145⟩⟩,
        ⟨⟨true,11968231730⟩,⟨true,11925353077⟩⟩, ⟨⟨false,1221746000⟩,⟨false,1227125389⟩⟩,
        ⟨⟨true,127671390⟩,⟨true,127007456⟩⟩, ⟨⟨false,13399045⟩,⟨false,13480572⟩⟩,
        ⟨⟨true,1436828⟩,⟨true,1426401⟩⟩, ⟨⟨false,153036⟩,⟨false,154863⟩⟩,
        ⟨⟨true,17042⟩,⟨true,16227⟩⟩, ⟨⟨false,1547⟩,⟨false,2248⟩⟩, ⟨⟨true,539⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14192037615321⟩,⟨false,14205901438837⟩⟩,
        ⟨⟨true,1245888654629⟩,⟨true,1243471267593⟩⟩,
        ⟨⟨false,120412103317⟩,⟨false,120744719234⟩⟩,
        ⟨⟨true,12032151622⟩,⟨true,11989130888⟩⟩, ⟨⟨false,1228474835⟩,⟨false,1233874852⟩⟩,
        ⟨⟨true,128390668⟩,⟨true,127723949⟩⟩, ⟨⟨false,13476036⟩,⟨false,13557924⟩⟩,
        ⟨⟨true,1445192⟩,⟨true,1434728⟩⟩, ⟨⟨false,153946⟩,⟨false,155774⟩⟩,
        ⟨⟨true,17137⟩,⟨true,16323⟩⟩, ⟨⟨false,1557⟩,⟨false,2256⟩⟩, ⟨⟨true,539⟩,⟨false,145⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14195994051007⟩,⟨false,14209862523101⟩⟩, [
        ⟨⟨false,14135829429115⟩,⟨false,14149719666611⟩⟩,
        ⟨⟨true,1239520240608⟩,⟨true,1237105300180⟩⟩,
        ⟨⟨false,119834887296⟩,⟨false,120166750556⟩⟩,
        ⟨⟨true,11964741744⟩,⟨true,11921851046⟩⟩, ⟨⟨false,1222082601⟩,⟨false,1227463446⟩⟩,
        ⟨⟨true,127638877⟩,⟨true,126974735⟩⟩, ⟨⟨false,13402173⟩,⟨false,13483765⟩⟩,
        ⟨⟨true,1436547⟩,⟨true,1426069⟩⟩, ⟨⟨false,153042⟩,⟨false,154917⟩⟩,
        ⟨⟨true,17058⟩,⟨true,16195⟩⟩, ⟨⟨false,1531⟩,⟨false,2280⟩⟩, ⟨⟨true,555⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14195994051007⟩,⟨false,14209862523101⟩⟩,
        ⟨⟨true,1245509406617⟩,⟨true,1243091300436⟩⟩,
        ⟨⟨false,120448531856⟩,⟨false,120781243795⟩⟩,
        ⟨⟨true,12028645306⟩,⟨true,11985612496⟩⟩, ⟨⟨false,1228813017⟩,⟨false,1234214497⟩⟩,
        ⟨⟨true,128358002⟩,⟨true,127691074⟩⟩, ⟨⟨false,13479179⟩,⟨false,13561133⟩⟩,
        ⟨⟨true,1444908⟩,⟨true,1434395⟩⟩, ⟨⟨false,153952⟩,⟨false,155828⟩⟩,
        ⟨⟨true,17153⟩,⟨true,16291⟩⟩, ⟨⟨false,1541⟩,⟨false,2288⟩⟩, ⟨⟨true,555⟩,⟨false,177⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14198209295225⟩,⟨false,14212080780825⟩⟩, [
        ⟨⟨false,14138030980927⟩,⟨false,14151924233871⟩⟩,
        ⟨⟨true,1239275449222⟩,⟨true,1236860011908⟩⟩,
        ⟨⟨false,119862148073⟩,⟨false,120194085028⟩⟩,
        ⟨⟨true,11961701200⟩,⟨true,11918800103⟩⟩, ⟨⟨false,1222422245⟩,⟨false,1227804531⟩⟩,
        ⟨⟨true,127600897⟩,⟨true,126936525⟩⟩, ⟨⟨false,13406407⟩,⟨false,13488072⟩⟩,
        ⟨⟨true,1436092⟩,⟨true,1425565⟩⟩, ⟨⟨false,153071⟩,⟨false,154994⟩⟩,
        ⟨⟨true,17074⟩,⟨true,16163⟩⟩, ⟨⟨false,1515⟩,⟨false,2312⟩⟩, ⟨⟨true,571⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14198209295225⟩,⟨false,14212080780825⟩⟩,
        ⟨⟨true,1245263088003⟩,⟨true,1242844484112⟩⟩,
        ⟨⟨false,120475963245⟩,⟨false,120808749091⟩⟩,
        ⟨⟨true,12025585673⟩,⟨true,11982542429⟩⟩, ⟨⟨false,1229154800⟩,⟨false,1234557727⟩⟩,
        ⟨⟨true,128319780⟩,⟨true,127652623⟩⟩, ⟨⟨false,13483441⟩,⟨false,13565466⟩⟩,
        ⟨⟨true,1444452⟩,⟨true,1433887⟩⟩, ⟨⟨false,153981⟩,⟨false,155907⟩⟩,
        ⟨⟨true,17169⟩,⟨true,16259⟩⟩, ⟨⟨false,1525⟩,⟨false,2320⟩⟩, ⟨⟨true,571⟩,⟨false,209⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

private theorem stepB240 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB224 (grid.drop 240) = accB240 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB240 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    joinBand grid 112 stepB112 <|
    joinBand grid 128 stepB128 <|
    joinBand grid 144 stepB144 <|
    joinBand grid 160 stepB160 <|
    joinBand grid 176 stepB176 <|
    joinBand grid 192 stepB192 <|
    joinBand grid 208 stepB208 <|
    joinBand grid 224 stepB224 <|
    stepB240

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,29451204316⟩,⟨false,39268272421⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,29451204316⟩,⟨false,39268272421⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z57B1
