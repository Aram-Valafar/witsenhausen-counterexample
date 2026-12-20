import Discharge.CalEarly.P3Z111D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z111B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z111D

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

private def midA : Iv := ⟨⟨false,22786861265213⟩,⟨false,22788901667478⟩⟩
private def halfA : Iv := ⟨⟨false,4018263743318⟩,⟨false,4018327258541⟩⟩
private def midB : Iv := ⟨⟨false,30788590118473⟩,⟨false,30789642077217⟩⟩
private def halfB : Iv := ⟨⟨false,3982413151199⟩,⟨false,3983465109943⟩⟩
private def midDiff : Iv := ⟨⟨true,8001728853263⟩,⟨true,8000740409737⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143346331381⟩,⟨true,4143286253424⟩⟩,
    ⟨⟨false,132094453256⟩,⟨false,132095386428⟩⟩, ⟨⟨false,1184293369⟩,⟨false,1184384360⟩⟩,
    ⟨⟨true,13608712⟩,⟨true,13608572⟩⟩, ⟨⟨true,1052206⟩,⟨true,1052113⟩⟩,
    ⟨⟨false,10856⟩,⟨false,10861⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143289860893⟩,⟨false,4143342759579⟩⟩,
    ⟨⟨false,126280728413⟩,⟨false,126316777393⟩⟩, ⟨⟨false,1353900673⟩,⟨false,1354577142⟩⟩,
    ⟨⟨true,10598616⟩,⟨true,10585439⟩⟩, ⟨⟨true,1123215⟩,⟨true,1121894⟩⟩,
    ⟨⟨false,3450⟩,⟨false,3476⟩⟩, ⟨⟨false,1581⟩,⟨false,1590⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1867619355125⟩,⟨false,1868236617583⟩⟩, [
        ⟨⟨false,1855887371301⟩,⟨false,1856511580306⟩⟩,
        ⟨⟨true,208280009532⟩,⟨true,208101320385⟩⟩,
        ⟨⟨false,23366571696⟩,⟨false,23399076554⟩⟩, ⟨⟨true,2632365135⟩,⟨true,2627284729⟩⟩,
        ⟨⟨false,295804905⟩,⟨false,296540492⟩⟩, ⟨⟨true,33450744⟩,⟨true,33348998⟩⟩,
        ⟨⟨false,3764701⟩,⟨false,3778377⟩⟩, ⟨⟨true,427355⟩,⟨true,425526⟩⟩,
        ⟨⟨false,48148⟩,⟨false,48411⟩⟩, ⟨⟨true,5509⟩,⟨true,5434⟩⟩,
        ⟨⟨false,595⟩,⟨false,649⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1867619355125⟩,⟨false,1868236617583⟩⟩,
        ⟨⟨true,209599072984⟩,⟨true,209420448575⟩⟩,
        ⟨⟨false,23515092971⟩,⟨false,23547672686⟩⟩, ⟨⟨true,2649127412⟩,⟨true,2644029133⟩⟩,
        ⟨⟨false,297695173⟩,⟨false,298433857⟩⟩, ⟨⟨true,33664884⟩,⟨true,33562668⟩⟩,
        ⟨⟨false,3788880⟩,⟨false,3802633⟩⟩, ⟨⟨true,430102⟩,⟨true,428269⟩⟩,
        ⟨⟨false,48457⟩,⟨false,48722⟩⟩, ⟨⟨true,5544⟩,⟨true,5468⟩⟩,
        ⟨⟨false,602⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3223729519442⟩,⟨false,3224743291065⟩⟩, [
        ⟨⟨false,3205534044029⟩,⟨false,3206559681033⟩⟩,
        ⟨⟨true,340130445049⟩,⟨true,339833591313⟩⟩,
        ⟨⟨false,36247862381⟩,⟨false,36299814719⟩⟩, ⟨⟨true,3896926687⟩,⟨true,3889151173⟩⟩,
        ⟨⟨false,419640154⟩,⟨false,420719449⟩⟩, ⟨⟨true,45666707⟩,⟨true,45523192⟩⟩,
        ⟨⟨false,4963606⟩,⟨false,4982221⟩⟩, ⟨⟨true,546208⟩,⟨true,543779⟩⟩,
        ⟨⟨false,59815⟩,⟨false,60181⟩⟩, ⟨⟨true,6698⟩,⟨true,6568⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3223729519442⟩,⟨false,3224743291065⟩⟩,
        ⟨⟨true,342082599647⟩,⟨true,341785895469⟩⟩,
        ⟨⟨false,36458521848⟩,⟨false,36510580491⟩⟩, ⟨⟨true,3919804880⟩,⟨true,3912004411⟩⟩,
        ⟨⟨false,422132025⟩,⟨false,423215516⟩⟩, ⟨⟨true,45940348⟩,⟨true,45796209⟩⟩,
        ⟨⟨false,4993646⟩,⟨false,5012361⟩⟩, ⟨⟨true,549536⟩,⟨true,547103⟩⟩,
        ⟨⟨false,60180⟩,⟨false,60551⟩⟩, ⟨⟨true,6738⟩,⟨true,6606⟩⟩,
        ⟨⟨false,693⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4200244088414⟩,⟨false,4201506201216⟩⟩, [
        ⟨⟨false,4178676934143⟩,⟨false,4179954202165⟩⟩,
        ⟨⟨true,420988227344⟩,⟨true,420613565354⟩⟩,
        ⟨⟨false,42970504864⟩,⟨false,43033789353⟩⟩, ⟨⟨true,4459168067⟩,⟨true,4450031759⟩⟩,
        ⟨⟨false,466551362⟩,⟨false,467780093⟩⟩, ⟨⟨true,49615437⟩,⟨true,49456304⟩⟩,
        ⟨⟨false,5294135⟩,⟨false,5314355⟩⟩, ⟨⟨true,574223⟩,⟨true,571609⟩⟩,
        ⟨⟨false,62144⟩,⟨false,62571⟩⟩, ⟨⟨true,6924⟩,⟨true,6744⟩⟩,
        ⟨⟨false,677⟩,⟨false,831⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4200244088414⟩,⟨false,4201506201216⟩⟩,
        ⟨⟨true,423221622700⟩,⟨true,422847175800⟩⟩,
        ⟨⟨false,43204692534⟩,⟨false,43268095733⟩⟩, ⟨⟨true,4484021502⟩,⟨true,4474857658⟩⟩,
        ⟨⟨false,469209022⟩,⟨false,470442294⟩⟩, ⟨⟨true,49903082⟩,⟨true,49743286⟩⟩,
        ⟨⟨false,5325354⟩,⟨false,5345679⟩⟩, ⟨⟨true,577650⟩,⟨true,575032⟩⟩,
        ⟨⟨false,62516⟩,⟨false,62949⟩⟩, ⟨⟨true,6964⟩,⟨true,6784⟩⟩,
        ⟨⟨false,686⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4897576149771⟩,⟨false,4898989086998⟩⟩, [
        ⟨⟨false,4874373479915⟩,⟨false,4875803642736⟩⟩,
        ⟨⟨true,468585875736⟩,⟨true,468160063043⟩⟩,
        ⟨⟨false,46232382727⟩,⟨false,46302051354⟩⟩, ⟨⟨true,4684425149⟩,⟨true,4674645474⟩⟩,
        ⟨⟨false,482074749⟩,⟨false,483362457⟩⟩, ⟨⟨true,50697226⟩,⟨true,50532942⟩⟩,
        ⟨⟨false,5369047⟩,⟨false,5389732⟩⟩, ⟨⟨true,579512⟩,⟨true,576819⟩⟩,
        ⟨⟨false,62487⟩,⟨false,62965⟩⟩, ⟨⟨true,6973⟩,⟨true,6745⟩⟩,
        ⟨⟨false,661⟩,⟨false,863⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4897576149771⟩,⟨false,4898989086998⟩⟩,
        ⟨⟨true,470931853801⟩,⟨true,470506296022⟩⟩,
        ⟨⟨false,46474353953⟩,⟨false,46544145831⟩⟩, ⟨⟨true,4709819265⟩,⟨true,4700011221⟩⟩,
        ⟨⟨false,484769982⟩,⟨false,486062321⟩⟩, ⟨⟨true,50987506⟩,⟨true,50822547⟩⟩,
        ⟨⟨false,5400451⟩,⟨false,5421240⟩⟩, ⟨⟨true,582952⟩,⟨true,580256⟩⟩,
        ⟨⟨false,62860⟩,⟨false,63345⟩⟩, ⟨⟨true,7013⟩,⟨true,6785⟩⟩,
        ⟨⟨false,670⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5391406399328⟩,⟨false,5392907390935⟩⟩, [
        ⟨⟨false,5367488739921⟩,⟨false,5369008165364⟩⟩,
        ⟨⟨true,495054672605⟩,⟨true,494595219135⟩⟩,
        ⟨⟨false,47658381437⟩,⟨false,47731476383⟩⟩, ⟨⟨true,4762091413⟩,⟨true,4752035290⟩⟩,
        ⟨⟨false,486299319⟩,⟨false,487607254⟩⟩, ⟨⟨true,50930549⟩,⟨true,50764831⟩⟩,
        ⟨⟨false,5381831⟩,⟨false,5402642⟩⟩, ⟨⟨true,580250⟩,⟨true,577504⟩⟩,
        ⟨⟨false,62502⟩,⟨false,63028⟩⟩, ⟨⟨true,7005⟩,⟨true,6729⟩⟩,
        ⟨⟨false,645⟩,⟨false,895⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5391406399328⟩,⟨false,5392907390935⟩⟩,
        ⟨⟨true,497439433891⟩,⟨true,496980255023⟩⟩,
        ⟨⟨false,47902470857⟩,⟨false,47975690553⟩⟩, ⟨⟨true,4787602038⟩,⟨true,4777517308⟩⟩,
        ⟨⟨false,489000970⟩,⟨false,490313557⟩⟩, ⟨⟨true,51221187⟩,⟨true,51054793⟩⟩,
        ⟨⟨false,5413253⟩,⟨false,5434168⟩⟩, ⟨⟨true,583692⟩,⟨true,580943⟩⟩,
        ⟨⟨false,62875⟩,⟨false,63409⟩⟩, ⟨⟨true,7045⟩,⟨true,6769⟩⟩,
        ⟨⟨false,654⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5738217423282⟩,⟨false,5739767099315⟩⟩, [
        ⟨⟨false,5714034872272⟩,⟨false,5715603615385⟩⟩,
        ⟨⟨true,508524240224⟩,⟨true,508042591457⟩⟩,
        ⟨⟨false,48186469239⟩,⟨false,48261266131⟩⟩, ⟨⟨true,4783168925⟩,⟨true,4773010840⟩⟩,
        ⟨⟨false,487141395⟩,⟨false,488454890⟩⟩, ⟨⟨true,50964993⟩,⟨true,50798958⟩⟩,
        ⟨⟨false,5383207⟩,⟨false,5404077⟩⟩, ⟨⟨true,580334⟩,⟨true,577538⟩⟩,
        ⟨⟨false,62486⟩,⟨false,63060⟩⟩, ⟨⟨true,7037⟩,⟨true,6713⟩⟩,
        ⟨⟨false,629⟩,⟨false,927⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5738217423282⟩,⟨false,5739767099315⟩⟩,
        ⟨⟨true,510919515286⟩,⟨true,510438148625⟩⟩,
        ⟨⟨false,48430981044⟩,⟨false,48505903118⟩⟩, ⟨⟨true,4808696724⟩,⟨true,4798509984⟩⟩,
        ⟨⟨false,489843745⟩,⟨false,491161898⟩⟩, ⟨⟨true,51255660⟩,⟨true,51088951⟩⟩,
        ⟨⟨false,5414629⟩,⟨false,5435603⟩⟩, ⟨⟨true,583776⟩,⟨true,580977⟩⟩,
        ⟨⟨false,62859⟩,⟨false,63441⟩⟩, ⟨⟨true,7077⟩,⟨true,6753⟩⟩,
        ⟨⟨false,638⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5979755301305⟩,⟨false,5981329733267⟩⟩, [
        ⟨⟨false,5955501072252⟩,⟨false,5957094844620⟩⟩,
        ⟨⟨true,514317432277⟩,⟨true,513821051883⟩⟩,
        ⟨⟨false,48329164153⟩,⟨false,48404689384⟩⟩, ⟨⟨true,4786820589⟩,⟨true,4776634318⟩⟩,
        ⟨⟨false,487235638⟩,⟨false,488550163⟩⟩, ⟨⟨true,50967550⟩,⟨true,50801442⟩⟩,
        ⟨⟨false,5383250⟩,⟨false,5404169⟩⟩, ⟨⟨true,580366⟩,⟨true,577522⟩⟩,
        ⟨⟨false,62470⟩,⟨false,63092⟩⟩, ⟨⟨true,7069⟩,⟨true,6697⟩⟩,
        ⟨⟨false,613⟩,⟨false,959⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5979755301305⟩,⟨false,5981329733267⟩⟩,
        ⟨⟨true,516714525549⟩,⟨true,516218429023⟩⟩,
        ⟨⟨false,48573723298⟩,⟨false,48649373805⟩⟩, ⟨⟨true,4812349649⟩,⟨true,4802134715⟩⟩,
        ⟨⟨false,489938023⟩,⟨false,491257207⟩⟩, ⟨⟨true,51258218⟩,⟨true,51091435⟩⟩,
        ⟨⟨false,5414672⟩,⟨false,5435695⟩⟩, ⟨⟨true,583808⟩,⟨true,580961⟩⟩,
        ⟨⟨false,62843⟩,⟨false,63473⟩⟩, ⟨⟨true,7109⟩,⟨true,6737⟩⟩,
        ⟨⟨false,622⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6146577847962⟩,⟨false,6148163065971⟩⟩, [
        ⟨⟨false,6122315258290⟩,⟨false,6123919881616⟩⟩,
        ⟨⟨true,515826812378⟩,⟨true,515320571190⟩⟩,
        ⟨⟨false,48345718580⟩,⟨false,48421446324⟩⟩, ⟨⟨true,4787026587⟩,⟨true,4776836625⟩⟩,
        ⟨⟨false,487238240⟩,⟨false,488552864⟩⟩, ⟨⟨true,50967613⟩,⟨true,50801457⟩⟩,
        ⟨⟨false,5383234⟩,⟨false,5404201⟩⟩, ⟨⟨true,580398⟩,⟨true,577506⟩⟩,
        ⟨⟨false,62454⟩,⟨false,63124⟩⟩, ⟨⟨true,7101⟩,⟨true,6681⟩⟩,
        ⟨⟨false,597⟩,⟨false,991⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6146577847962⟩,⟨false,6148163065971⟩⟩,
        ⟨⟨true,518224007706⟩,⟨true,517718050432⟩⟩,
        ⟨⟨false,48590279047⟩,⟨false,48666132077⟩⟩, ⟨⟨true,4812555667⟩,⟨true,4802337041⟩⟩,
        ⟨⟨false,489940625⟩,⟨false,491259908⟩⟩, ⟨⟨true,51258281⟩,⟨true,51091450⟩⟩,
        ⟨⟨false,5414656⟩,⟨false,5435727⟩⟩, ⟨⟨true,583840⟩,⟨true,580945⟩⟩,
        ⟨⟨false,62827⟩,⟨false,63505⟩⟩, ⟨⟨true,7141⟩,⟨true,6721⟩⟩,
        ⟨⟨false,606⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6260837597874⟩,⟨false,6262430160557⟩⟩, [
        ⟨⟨false,6236571874736⟩,⟨false,6238183875173⟩⟩,
        ⟨⟨true,515145630391⟩,⟨true,514632708447⟩⟩,
        ⟨⟨false,48351908385⟩,⟨false,48427725199⟩⟩, ⟨⟨true,4786963102⟩,⟨true,4776771800⟩⟩,
        ⟨⟨false,487238920⟩,⟨false,488553604⟩⟩, ⟨⟨true,50967626⟩,⟨true,50801422⟩⟩,
        ⟨⟨false,5383218⟩,⟨false,5404233⟩⟩, ⟨⟨true,580415⟩,⟨true,577475⟩⟩,
        ⟨⟨false,62438⟩,⟨false,63156⟩⟩, ⟨⟨true,7118⟩,⟨true,6650⟩⟩,
        ⟨⟨false,581⟩,⟨false,1023⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6260837597874⟩,⟨false,6262430160557⟩⟩,
        ⟨⟨true,517542793493⟩,⟨true,517030155758⟩⟩,
        ⟨⟨false,48596469203⟩,⟨false,48672411309⟩⟩, ⟨⟨true,4812492179⟩,⟨true,4802272212⟩⟩,
        ⟨⟨false,489941305⟩,⟨false,491260648⟩⟩, ⟨⟨true,51258294⟩,⟨true,51091415⟩⟩,
        ⟨⟨false,5414640⟩,⟨false,5435759⟩⟩, ⟨⟨true,583857⟩,⟨true,580914⟩⟩,
        ⟨⟨false,62811⟩,⟨false,63537⟩⟩, ⟨⟨true,7158⟩,⟨true,6690⟩⟩,
        ⟨⟨false,590⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6338444382061⟩,⟨false,6340045213692⟩⟩, [
        ⟨⟨false,6314160662320⟩,⟨false,6315781020332⟩⟩,
        ⟨⟨true,513513240886⟩,⟨true,512995732149⟩⟩,
        ⟨⟨false,48387716007⟩,⟨false,48463717088⟩⟩, ⟨⟨true,4786147549⟩,⟨true,4775949840⟩⟩,
        ⟨⟨false,487258104⟩,⟨false,488573017⟩⟩, ⟨⟨true,50967184⟩,⟨true,50800929⟩⟩,
        ⟨⟨false,5383208⟩,⟨false,5404271⟩⟩, ⟨⟨true,580431⟩,⟨true,577443⟩⟩,
        ⟨⟨false,62422⟩,⟨false,63188⟩⟩, ⟨⟨true,7134⟩,⟨true,6618⟩⟩,
        ⟨⟨false,565⟩,⟨false,1055⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6338444382061⟩,⟨false,6340045213692⟩⟩,
        ⟨⟨true,515909993977⟩,⟨true,515392770604⟩⟩,
        ⟨⟨false,48632286480⟩,⟨false,48708412847⟩⟩, ⟨⟨true,4811676390⟩,⟨true,4801450018⟩⟩,
        ⟨⟨false,489960496⟩,⟨false,491280066⟩⟩, ⟨⟨true,51257852⟩,⟨true,51090922⟩⟩,
        ⟨⟨false,5414630⟩,⟨false,5435797⟩⟩, ⟨⟨true,583873⟩,⟨true,580882⟩⟩,
        ⟨⟨false,62795⟩,⟨false,63569⟩⟩, ⟨⟨true,7174⟩,⟨true,6658⟩⟩,
        ⟨⟨false,574⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6390718076389⟩,⟨false,6392326703616⟩⟩, [
        ⟨⟨false,6366399546701⟩,⟨false,6368027802894⟩⟩,
        ⟨⟨true,511623094656⟩,⟨true,511102402453⟩⟩,
        ⟨⟨false,48457099126⟩,⟨false,48533319718⟩⟩, ⟨⟨true,4783564713⟩,⟨true,4773355014⟩⟩,
        ⟨⟨false,487355528⟩,⟨false,488671083⟩⟩, ⟨⟨true,50963485⟩,⟨true,50797155⟩⟩,
        ⟨⟨false,5383328⟩,⟨false,5404440⟩⟩, ⟨⟨true,580447⟩,⟨true,577411⟩⟩,
        ⟨⟨false,62406⟩,⟨false,63220⟩⟩, ⟨⟨true,7150⟩,⟨true,6586⟩⟩,
        ⟨⟨false,549⟩,⟨false,1087⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6390718076389⟩,⟨false,6392326703616⟩⟩,
        ⟨⟨true,514018551926⟩,⟨true,513498146972⟩⟩,
        ⟨⟨false,48701718490⟩,⟨false,48778064368⟩⟩, ⟨⟨true,4809091686⟩,⟨true,4798853322⟩⟩,
        ⟨⟨false,490057993⟩,⟨false,491378204⟩⟩, ⟨⟨true,51254149⟩,⟨true,51087144⟩⟩,
        ⟨⟨false,5414751⟩,⟨false,5435966⟩⟩, ⟨⟨true,583889⟩,⟨true,580850⟩⟩,
        ⟨⟨false,62779⟩,⟨false,63601⟩⟩, ⟨⟨true,7190⟩,⟨true,6626⟩⟩,
        ⟨⟨false,558⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6425635628241⟩,⟨false,6427250960485⟩⟩, [
        ⟨⟨false,6401270582257⟩,⟨false,6402905638068⟩⟩,
        ⟨⟨true,509830986073⟩,⟨true,509308063503⟩⟩,
        ⟨⟨false,48549865514⟩,⟨false,48626302034⟩⟩, ⟨⟨true,4778728177⟩,⟨true,4768502267⟩⟩,
        ⟨⟨false,487609444⟩,⟨false,488926154⟩⟩, ⟨⟨true,50950085⟩,⟨true,50783634⟩⟩,
        ⟨⟨false,5384019⟩,⟨false,5405183⟩⟩, ⟨⟨true,580432⟩,⟨true,577348⟩⟩,
        ⟨⟨false,62390⟩,⟨false,63252⟩⟩, ⟨⟨true,7166⟩,⟨true,6554⟩⟩,
        ⟨⟨false,533⟩,⟨false,1119⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6425635628241⟩,⟨false,6427250960485⟩⟩,
        ⟨⟨true,512224018244⟩,⟨true,511701385118⟩⟩,
        ⟨⟨false,48794612211⟩,⟨false,48871174024⟩⟩, ⟨⟨true,4804248419⟩,⟨true,4793993832⟩⟩,
        ⟨⟨false,490312269⟩,⟨false,491633634⟩⟩, ⟨⟨true,51240727⟩,⟨true,51073602⟩⟩,
        ⟨⟨false,5415444⟩,⟨false,5436711⟩⟩, ⟨⟨true,583874⟩,⟨true,580787⟩⟩,
        ⟨⟨false,62763⟩,⟨false,63633⟩⟩, ⟨⟨true,7206⟩,⟨true,6594⟩⟩,
        ⟨⟨false,542⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6448765938867⟩,⟨false,6450386712082⟩⟩, [
        ⟨⟨false,6424349239278⟩,⟨false,6425989813556⟩⟩,
        ⟨⟨true,508292390920⟩,⟨true,507767894510⟩⟩,
        ⟨⟨false,48652881410⟩,⟨false,48729511089⟩⟩, ⟨⟨true,4771800843⟩,⟨true,4761556280⟩⟩,
        ⟨⟨false,488077262⟩,⟨false,489395637⟩⟩, ⟨⟨true,50918379⟩,⟨true,50751746⟩⟩,
        ⟨⟨false,5386157⟩,⟨false,5407379⟩⟩, ⟨⟨true,580309⟩,⟨true,577177⟩⟩,
        ⟨⟨false,62376⟩,⟨false,63286⟩⟩, ⟨⟨true,7182⟩,⟨true,6522⟩⟩,
        ⟨⟨false,517⟩,⟨false,1151⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6448765938867⟩,⟨false,6450386712082⟩⟩,
        ⟨⟨true,510681949724⟩,⟨true,510157744880⟩⟩,
        ⟨⟨false,48897862684⟩,⟨false,48974617692⟩⟩, ⟨⟨true,4797305176⟩,⟨true,4787031918⟩⟩,
        ⟨⟨false,490781170⟩,⟨false,492104204⟩⟩, ⟨⟨true,51208947⟩,⟨true,51041638⟩⟩,
        ⟨⟨false,5417586⟩,⟨false,5438910⟩⟩, ⟨⟨true,583751⟩,⟨true,580615⟩⟩,
        ⟨⟨false,62749⟩,⟨false,63667⟩⟩, ⟨⟨true,7222⟩,⟨true,6562⟩⟩,
        ⟨⟨false,526⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6463960782265⟩,⟨false,6465585791051⟩⟩, [
        ⟨⟨false,6439492858727⟩,⟨false,6441137727140⟩⟩,
        ⟨⟨true,507050514832⟩,⟨true,506524891590⟩⟩,
        ⟨⟨false,48755014393⟩,⟨false,48831807496⟩⟩, ⟨⟨true,4763377004⟩,⟨true,4753113240⟩⟩,
        ⟨⟨false,488774050⟩,⟨false,490094495⟩⟩, ⟨⟨true,50860599⟩,⟨true,50693712⟩⟩,
        ⟨⟨false,5390943⟩,⟨false,5412233⟩⟩, ⟨⟨true,579932⟩,⟨true,576751⟩⟩,
        ⟨⟨false,62386⟩,⟨false,63344⟩⟩, ⟨⟨true,7198⟩,⟨true,6490⟩⟩,
        ⟨⟨false,501⟩,⟨false,1183⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6463960782265⟩,⟨false,6465585791051⟩⟩,
        ⟨⟨true,509435848674⟩,⟨true,508910518993⟩⟩,
        ⟨⟨false,49000345140⟩,⟨false,49077263653⟩⟩, ⟨⟨true,4788852344⟩,⟨true,4778559863⟩⟩,
        ⟨⟨false,491480366⟩,⟨false,492805476⟩⟩, ⟨⟨true,51150967⟩,⟨true,50983405⟩⟩,
        ⟨⟨false,5422386⟩,⟨false,5443781⟩⟩, ⟨⟨true,583373⟩,⟨true,580186⟩⟩,
        ⟨⟨false,62759⟩,⟨false,63725⟩⟩, ⟨⟨true,7238⟩,⟨true,6530⟩⟩,
        ⟨⟨false,510⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6473859708220⟩,⟨false,6475487910237⟩⟩, [
        ⟨⟨false,6449344782720⟩,⟨false,6450992885835⟩⟩,
        ⟨⟨true,506090851371⟩,⟨true,505564408849⟩⟩,
        ⟨⟨false,48848685089⟩,⟨false,48925611456⟩⟩, ⟨⟨true,4754215168⟩,⟨true,4743933030⟩⟩,
        ⟨⟨false,489672011⟩,⟨false,490994779⟩⟩, ⟨⟨true,50772428⟩,⟨true,50605222⟩⟩,
        ⟨⟨false,5399597⟩,⟨false,5420969⟩⟩, ⟨⟨true,579101⟩,⟨true,575868⟩⟩,
        ⟨⟨false,62447⟩,⟨false,63453⟩⟩, ⟨⟨true,7214⟩,⟨true,6458⟩⟩,
        ⟨⟨false,485⟩,⟨false,1215⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6473859708220⟩,⟨false,6475487910237⟩⟩,
        ⟨⟨true,508471587897⟩,⟨true,507945440429⟩⟩,
        ⟨⟨false,49094466416⟩,⟨false,49171518332⟩⟩, ⟨⟨true,4779646254⟩,⟨true,4769335364⟩⟩,
        ⟨⟨false,492382683⟩,⟨false,493710120⟩⟩, ⟨⟨true,51062366⟩,⟨true,50894484⟩⟩,
        ⟨⟨false,5431083⟩,⟨false,5452558⟩⟩, ⟨⟨true,582538⟩,⟨true,579298⟩⟩,
        ⟨⟨false,62820⟩,⟨false,63834⟩⟩, ⟨⟨true,7254⟩,⟨true,6498⟩⟩,
        ⟨⟨false,494⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6480254950555⟩,⟨false,6481885497899⟩⟩, [
        ⟨⟨false,6455699312090⟩,⟨false,6457349788178⟩⟩,
        ⟨⟨true,505373592157⟩,⟨true,504846556295⟩⟩,
        ⟨⟨false,48929769406⟩,⟨false,49006801490⟩⟩, ⟨⟨true,4745034709⟩,⟨true,4734735925⟩⟩,
        ⟨⟨false,490713034⟩,⟨false,492038243⟩⟩, ⟨⟨true,50654214⟩,⟨true,50486634⟩⟩,
        ⟨⟨false,5413023⟩,⟨false,5434486⟩⟩, ⟨⟨true,577594⟩,⟨true,574304⟩⟩,
        ⟨⟨false,62597⟩,⟨false,63651⟩⟩, ⟨⟨true,7218⟩,⟨true,6414⟩⟩,
        ⟨⟨false,469⟩,⟨false,1247⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6480254950555⟩,⟨false,6481885497899⟩⟩,
        ⟨⟨true,507749719001⟩,⟨true,507222979112⟩⟩,
        ⟨⟨false,49176073458⟩,⟨false,49253231259⟩⟩, ⟨⟨true,4770406429⟩,⟨true,4760078840⟩⟩,
        ⟨⟨false,493430462⟩,⟨false,494760346⟩⟩, ⟨⟨true,50943384⟩,⟨true,50775126⟩⟩,
        ⟨⟨false,5444598⟩,⟨false,5466163⟩⟩, ⟨⟨true,581020⟩,⟨true,577728⟩⟩,
        ⟨⟨false,62972⟩,⟨false,64036⟩⟩, ⟨⟨true,7258⟩,⟨true,6454⟩⟩,
        ⟨⟨false,478⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4933143249032⟩,⟨false,4939082645702⟩⟩, [
        ⟨⟨false,4904779822798⟩,⟨false,4910724563662⟩⟩,
        ⟨⟨true,527016793611⟩,⟨true,525968219669⟩⟩,
        ⟨⟨false,56478750329⟩,⟨false,56636088259⟩⟩, ⟨⟨true,6094614288⟩,⟨true,6072820712⟩⟩,
        ⟨⟨false,653836269⟩,⟨false,656714786⟩⟩, ⟨⟨true,70856164⟩,⟨true,70487676⟩⟩,
        ⟨⟨false,7608761⟩,⟨false,7654935⟩⟩, ⟨⟨true,828066⟩,⟨true,822351⟩⟩,
        ⟨⟨false,88974⟩,⟨false,89706⟩⟩, ⟨⟨true,9749⟩,⟨true,9620⟩⟩,
        ⟨⟨false,1021⟩,⟨false,1081⟩⟩, ⟨⟨true,140⟩,⟨true,89⟩⟩], [
        ⟨⟨false,4933143249032⟩,⟨false,4939082645702⟩⟩,
        ⟨⟨true,530068433702⟩,⟨true,529017990937⟩⟩,
        ⟨⟨false,56807109421⟩,⟨false,56964915104⟩⟩, ⟨⟨true,6130093283⟩,⟨true,6108220169⟩⟩,
        ⟨⟨false,657657487⟩,⟨false,660547773⟩⟩, ⟨⟨true,71270790⟩,⟨true,70900684⟩⟩,
        ⟨⟨false,7653457⟩,⟨false,7699841⟩⟩, ⟨⟨true,832939⟩,⟨true,827193⟩⟩,
        ⟨⟨false,89498⟩,⟨false,90232⟩⟩, ⟨⟨true,9805⟩,⟨true,9676⟩⟩,
        ⟨⟨false,1024⟩,⟨false,1089⟩⟩, ⟨⟨true,142⟩,⟨true,89⟩⟩, ⟨⟨true,13⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8080537635943⟩,⟨false,8089797723776⟩⟩, [
        ⟨⟨false,8038418089450⟩,⟨false,8047689658000⟩⟩,
        ⟨⟨true,820375534608⟩,⟨true,818766896947⟩⟩,
        ⟨⟨false,83886230350⟩,⟨false,84119698159⟩⟩, ⟨⟨true,8674048435⟩,⟨true,8642857385⟩⟩,
        ⟨⟨false,895253757⟩,⟨false,899230627⟩⟩, ⟨⟨true,93696831⟩,⟨true,93204345⟩⟩,
        ⟨⟨false,9749931⟩,⟨false,9809796⟩⟩, ⟨⟨true,1031718⟩,⟨true,1024489⟩⟩,
        ⟨⟨false,108073⟩,⟨false,108998⟩⟩, ⟨⟨true,11603⟩,⟨true,11407⟩⟩,
        ⟨⟨false,1166⟩,⟨false,1280⟩⟩, ⟨⟨true,182⟩,⟨true,80⟩⟩], [
        ⟨⟨false,8080537635943⟩,⟨false,8089797723776⟩⟩,
        ⟨⟨true,824717670220⟩,⟨true,823106607484⟩⟩,
        ⟨⟨false,84335761320⟩,⟨false,84569857089⟩⟩, ⟨⟨true,8720954827⟩,⟨true,8689658848⟩⟩,
        ⟨⟨false,900149692⟩,⟨false,904141711⟩⟩, ⟨⟨true,94213335⟩,⟨true,93718821⟩⟩,
        ⟨⟨false,9804222⟩,⟨false,9864347⟩⟩, ⟨⟨true,1037501⟩,⟨true,1030237⟩⟩,
        ⟨⟨false,108683⟩,⟨false,109612⟩⟩, ⟨⟨true,11666⟩,⟨true,11471⟩⟩,
        ⟨⟨false,1170⟩,⟨false,1290⟩⟩, ⟨⟨true,184⟩,⟨true,80⟩⟩, ⟨⟨true,29⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10072215858409⟩,⟨false,10083280822815⟩⟩, [
        ⟨⟨false,10023775799056⟩,⟨false,10034856951196⟩⟩,
        ⟨⟨true,978623467176⟩,⟨true,976721218651⟩⟩,
        ⟨⟨false,96484511396⟩,⟨false,96753565252⟩⟩, ⟨⟨true,9685190624⟩,⟨true,9650162506⟩⟩,
        ⟨⟨false,975988575⟩,⟨false,980354024⟩⟩, ⟨⟨true,100220866⟩,⟨true,99690505⟩⟩,
        ⟨⟨false,10272212⟩,⟨false,10335705⟩⟩, ⟨⟨true,1074223⟩,⟨true,1066626⟩⟩,
        ⟨⟨false,111458⟩,⟨false,112462⟩⟩, ⟨⟨true,11908⟩,⟨true,11659⟩⟩,
        ⟨⟨false,1163⟩,⟨false,1326⟩⟩, ⟨⟨true,214⟩,⟨true,64⟩⟩], [
        ⟨⟨false,10072215858409⟩,⟨false,10083280822815⟩⟩,
        ⟨⟨true,983471088284⟩,⟨true,981566293829⟩⟩,
        ⟨⟨false,96974547270⟩,⟨false,97244279360⟩⟩, ⟨⟨true,9735358531⟩,⟨true,9700218123⟩⟩,
        ⟨⟨false,981146553⟩,⟨false,985528017⟩⟩, ⟨⟨true,100758618⟩,⟨true,100226127⟩⟩,
        ⟨⟨false,10328217⟩,⟨false,10391975⟩⟩, ⟨⟨true,1080146⟩,⟨true,1072511⟩⟩,
        ⟨⟨false,112080⟩,⟨false,113085⟩⟩, ⟨⟨true,11972⟩,⟨true,11724⟩⟩,
        ⟨⟨false,1167⟩,⟨false,1336⟩⟩, ⟨⟨true,216⟩,⟨true,64⟩⟩, ⟨⟨true,45⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11322266916573⟩,⟨false,11334278699148⟩⟩, [
        ⟨⟨false,11271124254907⟩,⟨false,11283155240689⟩⟩,
        ⟨⟨true,1060604706201⟩,⟨true,1058550921631⟩⟩,
        ⟨⟨false,101872782804⟩,⟨false,102157831157⟩⟩,
        ⟨⟨true,10042752219⟩,⟨true,10006260001⟩⟩, ⟨⟨false,999605805⟩,⟨false,1004096017⟩⟩,
        ⟨⟨true,101802820⟩,⟨true,101262246⟩⟩, ⟨⟨false,10377148⟩,⟨false,10441481⟩⟩,
        ⟨⟨true,1081337⟩,⟨true,1073637⟩⟩, ⟨⟨false,111907⟩,⟨false,112964⟩⟩,
        ⟨⟨true,11965⟩,⟨true,11666⟩⟩, ⟨⟨false,1147⟩,⟨false,1358⟩⟩, ⟨⟨true,246⟩,⟨true,48⟩⟩], [
        ⟨⟨false,11322266916573⟩,⟨false,11334278699148⟩⟩,
        ⟨⟨true,1065630941578⟩,⟨true,1063574605974⟩⟩,
        ⟨⟨false,102374664532⟩,⟨false,102660405314⟩⟩,
        ⟨⟨true,10093710372⟩,⟨true,10057103980⟩⟩, ⟨⟨false,1004816425⟩,⟨false,1009322841⟩⟩,
        ⟨⟨true,102344119⟩,⟨true,101801391⟩⟩, ⟨⟨false,10433390⟩,⟨false,10497989⟩⟩,
        ⟨⟨true,1087276⟩,⟨true,1079538⟩⟩, ⟨⟨false,112529⟩,⟨false,113588⟩⟩,
        ⟨⟨true,12029⟩,⟨true,11731⟩⟩, ⟨⟨false,1151⟩,⟨false,1368⟩⟩, ⟨⟨true,248⟩,⟨true,48⟩⟩,
        ⟨⟨true,61⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12100441240629⟩,⟨false,12112926701413⟩⟩, [
        ⟨⟨false,12048255748251⟩,⟨false,12060762084916⟩⟩,
        ⟨⟨true,1100756578111⟩,⟨true,1098625683587⟩⟩,
        ⟨⟨false,103951938005⟩,⟨false,104243798698⟩⟩,
        ⟨⟨true,10151766441⟩,⟨true,10114767564⟩⟩, ⟨⟨false,1005300792⟩,⟨false,1009825790⟩⟩,
        ⟨⟨true,102105638⟩,⟨true,101562756⟩⟩, ⟨⟨false,10393071⟩,⟨false,10457584⟩⟩,
        ⟨⟨true,1082219⟩,⟨true,1074465⟩⟩, ⟨⟨false,111928⟩,⟨false,113034⟩⟩,
        ⟨⟨true,11997⟩,⟨true,11650⟩⟩, ⟨⟨false,1131⟩,⟨false,1390⟩⟩, ⟨⟨true,278⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12100441240629⟩,⟨false,12112926701413⟩⟩,
        ⟨⟨true,1105837225987⟩,⟨true,1103703791549⟩⟩,
        ⟨⟨false,104456676157⟩,⟨false,104749232799⟩⟩,
        ⟨⟨true,10202875736⟩,⟨true,10165762276⟩⟩, ⟨⟨false,1010519406⟩,⟨false,1015060643⟩⟩,
        ⟨⟨true,102647365⟩,⟨true,102102328⟩⟩, ⟨⟨false,10449337⟩,⟨false,10514117⟩⟩,
        ⟨⟨true,1088160⟩,⟨true,1080366⟩⟩, ⟨⟨false,112550⟩,⟨false,113658⟩⟩,
        ⟨⟨true,12061⟩,⟨true,11715⟩⟩, ⟨⟨false,1135⟩,⟨false,1400⟩⟩, ⟨⟨true,280⟩,⟨true,32⟩⟩,
        ⟨⟨true,77⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12580911609003⟩,⟨false,12593618110868⟩⟩, [
        ⟨⟨false,12528384229206⟩,⟨false,12541112404046⟩⟩,
        ⟨⟨true,1118778135233⟩,⟨true,1116608302868⟩⟩,
        ⟨⟨false,104633321845⟩,⟨false,104927863908⟩⟩,
        ⟨⟨true,10178021294⟩,⟨true,10140871707⟩⟩, ⟨⟨false,1006311198⟩,⟨false,1010843982⟩⟩,
        ⟨⟨true,102145521⟩,⟨true,101602227⟩⟩, ⟨⟨false,10394605⟩,⟨false,10459182⟩⟩,
        ⟨⟨true,1082306⟩,⟨true,1074504⟩⟩, ⟨⟨false,111912⟩,⟨false,113066⟩⟩,
        ⟨⟨true,12029⟩,⟨true,11634⟩⟩, ⟨⟨false,1115⟩,⟨false,1422⟩⟩, ⟨⟨true,310⟩,⟨true,16⟩⟩], [
        ⟨⟨false,12580911609003⟩,⟨false,12593618110868⟩⟩,
        ⟨⟨true,1123871874725⟩,⟨true,1121699508555⟩⟩,
        ⟨⟨false,105138566969⟩,⟨false,105433805722⟩⟩,
        ⟨⟨true,10229150468⟩,⟨true,10191886233⟩⟩, ⟨⟨false,1011530590⟩,⟨false,1016079620⟩⟩,
        ⟨⟨true,102687280⟩,⟨true,102141830⟩⟩, ⟨⟨false,10450872⟩,⟨false,10515715⟩⟩,
        ⟨⟨true,1088247⟩,⟨true,1080405⟩⟩, ⟨⟨false,112534⟩,⟨false,113690⟩⟩,
        ⟨⟨true,12093⟩,⟨true,11699⟩⟩, ⟨⟨false,1119⟩,⟨false,1432⟩⟩, ⟨⟨true,312⟩,⟨true,16⟩⟩,
        ⟨⟨true,93⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12875148339855⟩,⟨false,12887946486039⟩⟩, [
        ⟨⟨false,12822538545812⟩,⟨false,12835358667883⟩⟩,
        ⟨⟨true,1125640470376⟩,⟨true,1123450888515⟩⟩,
        ⟨⟨false,104797364347⟩,⟨false,105092821582⟩⟩,
        ⟨⟨true,10182094263⟩,⟨true,10144910749⟩⟩, ⟨⟨false,1006412947⟩,⟨false,1010946919⟩⟩,
        ⟨⟨true,102148192⟩,⟨true,101604822⟩⟩, ⟨⟨false,10394648⟩,⟨false,10459274⟩⟩,
        ⟨⟨true,1082338⟩,⟨true,1074488⟩⟩, ⟨⟨false,111896⟩,⟨false,113098⟩⟩,
        ⟨⟨true,12061⟩,⟨true,11618⟩⟩, ⟨⟨false,1099⟩,⟨false,1454⟩⟩, ⟨⟨true,342⟩,⟨true,0⟩⟩], [
        ⟨⟨false,12875148339855⟩,⟨false,12887946486039⟩⟩,
        ⟨⟨true,1130736237458⟩,⟨true,1128544123255⟩⟩,
        ⟨⟨false,105302660592⟩,⟨false,105598814637⟩⟩,
        ⟨⟨true,10233224758⟩,⟨true,10195926589⟩⟩, ⟨⟨false,1011632376⟩,⟨false,1016182589⟩⟩,
        ⟨⟨true,102689953⟩,⟨true,102144425⟩⟩, ⟨⟨false,10450915⟩,⟨false,10515807⟩⟩,
        ⟨⟨true,1088279⟩,⟨true,1080389⟩⟩, ⟨⟨false,112518⟩,⟨false,113722⟩⟩,
        ⟨⟨true,12125⟩,⟨true,11683⟩⟩, ⟨⟨false,1103⟩,⟨false,1464⟩⟩, ⟨⟨true,344⟩,⟨true,0⟩⟩,
        ⟨⟨true,109⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13053866106737⟩,⟨false,13066693373867⟩⟩, [
        ⟨⟨false,13001247508014⟩,⟨false,13014096813851⟩⟩,
        ⟨⟨true,1127257723745⟩,⟨true,1125057888518⟩⟩,
        ⟨⟨false,104814805333⟩,⟨false,105110472411⟩⟩,
        ⟨⟨true,10182306431⟩,⟨true,10145119153⟩⟩, ⟨⟨false,1006415561⟩,⟨false,1010949632⟩⟩,
        ⟨⟨true,102148255⟩,⟨true,101604836⟩⟩, ⟨⟨false,10394632⟩,⟨false,10459306⟩⟩,
        ⟨⟨true,1082370⟩,⟨true,1074472⟩⟩, ⟨⟨false,111880⟩,⟨false,113130⟩⟩,
        ⟨⟨true,12093⟩,⟨true,11602⟩⟩, ⟨⟨false,1083⟩,⟨false,1486⟩⟩, ⟨⟨true,374⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13053866106737⟩,⟨false,13066693373867⟩⟩,
        ⟨⟨true,1132353595962⟩,⟨true,1130151228410⟩⟩,
        ⟨⟨false,105320102905⟩,⟨false,105616466801⟩⟩,
        ⟨⟨true,10233436944⟩,⟨true,10196135009⟩⟩, ⟨⟨false,1011634990⟩,⟨false,1016185302⟩⟩,
        ⟨⟨true,102690016⟩,⟨true,102144439⟩⟩, ⟨⟨false,10450899⟩,⟨false,10515839⟩⟩,
        ⟨⟨true,1088311⟩,⟨true,1080373⟩⟩, ⟨⟨false,112502⟩,⟨false,113754⟩⟩,
        ⟨⟨true,12157⟩,⟨true,11667⟩⟩, ⟨⟨false,1087⟩,⟨false,1496⟩⟩, ⟨⟨true,376⟩,⟨false,16⟩⟩,
        ⟨⟨true,125⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13161524753920⟩,⟨false,13174368562925⟩⟩, [
        ⟨⟨false,13108903699416⟩,⟨false,13121769572898⟩⟩,
        ⟨⟨true,1126687002213⟩,⟨true,1124481179927⟩⟩,
        ⟨⟨false,104819655345⟩,⟨false,105115393783⟩⟩,
        ⟨⟨true,10182260056⟩,⟨true,10145071773⟩⟩, ⟨⟨false,1006416019⟩,⟨false,1010950149⟩⟩,
        ⟨⟨true,102148270⟩,⟨true,101604803⟩⟩, ⟨⟨false,10394616⟩,⟨false,10459338⟩⟩,
        ⟨⟨true,1082387⟩,⟨true,1074441⟩⟩, ⟨⟨false,111864⟩,⟨false,113162⟩⟩,
        ⟨⟨true,12110⟩,⟨true,11571⟩⟩, ⟨⟨false,1067⟩,⟨false,1518⟩⟩, ⟨⟨true,391⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13161524753920⟩,⟨false,13174368562925⟩⟩,
        ⟨⟨true,1131782850890⟩,⟨true,1129574496488⟩⟩,
        ⟨⟨false,105324953159⟩,⟨false,105621388416⟩⟩,
        ⟨⟨true,10233390567⟩,⟨true,10196087627⟩⟩, ⟨⟨false,1011635448⟩,⟨false,1016185819⟩⟩,
        ⟨⟨true,102690031⟩,⟨true,102144406⟩⟩, ⟨⟨false,10450883⟩,⟨false,10515871⟩⟩,
        ⟨⟨true,1088328⟩,⟨true,1080342⟩⟩, ⟨⟨false,112486⟩,⟨false,113786⟩⟩,
        ⟨⟨true,12174⟩,⟨true,11636⟩⟩, ⟨⟨false,1071⟩,⟨false,1528⟩⟩, ⟨⟨true,393⟩,⟨false,47⟩⟩,
        ⟨⟨true,141⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13225843018490⟩,⟨false,13238706884613⟩⟩, [
        ⟨⟨false,13173208827526⟩,⟨false,13186094825812⟩⟩,
        ⟨⟨true,1125418496442⟩,⟨true,1123208644000⟩⟩,
        ⟨⟨false,104845783193⟩,⟨false,105141670199⟩⟩,
        ⟨⟨true,10181700380⟩,⟨true,10144507355⟩⟩, ⟨⟨false,1006428410⟩,⟨false,1010962716⟩⟩,
        ⟨⟨true,102148010⟩,⟨true,101604491⟩⟩, ⟨⟨false,10394602⟩,⟨false,10459372⟩⟩,
        ⟨⟨true,1082403⟩,⟨true,1074409⟩⟩, ⟨⟨false,111848⟩,⟨false,113194⟩⟩,
        ⟨⟨true,12126⟩,⟨true,11539⟩⟩, ⟨⟨false,1051⟩,⟨false,1550⟩⟩, ⟨⟨true,407⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13225843018490⟩,⟨false,13238706884613⟩⟩,
        ⟨⟨true,1130514063681⟩,⟨true,1128301679887⟩⟩,
        ⟨⟨false,105351087250⟩,⟨false,105647671068⟩⟩,
        ⟨⟨true,10232830750⟩,⟨true,10195523068⟩⟩, ⟨⟨false,1011647842⟩,⟨false,1016198392⟩⟩,
        ⟨⟨true,102689771⟩,⟨true,102144094⟩⟩, ⟨⟨false,10450869⟩,⟨false,10515905⟩⟩,
        ⟨⟨true,1088344⟩,⟨true,1080310⟩⟩, ⟨⟨false,112470⟩,⟨false,113818⟩⟩,
        ⟨⟨true,12190⟩,⟨true,11604⟩⟩, ⟨⟨false,1055⟩,⟨false,1560⟩⟩, ⟨⟨true,409⟩,⟨false,79⟩⟩,
        ⟨⟨true,157⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13263954807795⟩,⟨false,13276836755389⟩⟩, [
        ⟨⟨false,13211297889829⟩,⟨false,13224202039558⟩⟩,
        ⟨⟨true,1124114787908⟩,⟨true,1121902105601⟩⟩,
        ⟨⟨false,104891064907⟩,⟨false,105187127994⟩⟩,
        ⟨⟨true,10180104804⟩,⟨true,10142902979⟩⟩, ⟨⟨false,1006485395⟩,⟨false,1011020148⟩⟩,
        ⟨⟨true,102145970⟩,⟨true,101602386⟩⟩, ⟨⟨false,10394653⟩,⟨false,10459473⟩⟩,
        ⟨⟨true,1082419⟩,⟨true,1074377⟩⟩, ⟨⟨false,111832⟩,⟨false,113226⟩⟩,
        ⟨⟨true,12142⟩,⟨true,11507⟩⟩, ⟨⟨false,1035⟩,⟨false,1582⟩⟩, ⟨⟨true,423⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13263954807795⟩,⟨false,13276836755389⟩⟩,
        ⟨⟨true,1129209554386⟩,⟨true,1126994341764⟩⟩,
        ⟨⟨false,105396397576⟩,⟨false,105693157480⟩⟩,
        ⟨⟨true,10231234137⟩,⟨true,10193917657⟩⟩, ⟨⟨false,1011704863⟩,⟨false,1016255863⟩⟩,
        ⟨⟨true,102687728⟩,⟨true,102141987⟩⟩, ⟨⟨false,10450920⟩,⟨false,10516006⟩⟩,
        ⟨⟨true,1088360⟩,⟨true,1080278⟩⟩, ⟨⟨false,112454⟩,⟨false,113850⟩⟩,
        ⟨⟨true,12206⟩,⟨true,11572⟩⟩, ⟨⟨false,1039⟩,⟨false,1592⟩⟩, ⟨⟨true,425⟩,⟨false,111⟩⟩,
        ⟨⟨true,173⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13286353568001⟩,⟨false,13299249882736⟩⟩, [
        ⟨⟨false,13233669724415⟩,⟨false,13246588296670⟩⟩,
        ⟨⟨true,1123022921146⟩,⟨true,1120808209313⟩⟩,
        ⟨⟨false,104944742047⟩,⟨false,105240976131⟩⟩,
        ⟨⟨true,10177446659⟩,⟨true,10140232983⟩⟩, ⟨⟨false,1006617959⟩,⟨false,1011153505⟩⟩,
        ⟨⟨true,102139335⟩,⟨true,101595654⟩⟩, ⟨⟨false,10394966⟩,⟨false,10459837⟩⟩,
        ⟨⟨true,1082427⟩,⟨true,1074337⟩⟩, ⟨⟨false,111816⟩,⟨false,113258⟩⟩,
        ⟨⟨true,12158⟩,⟨true,11475⟩⟩, ⟨⟨false,1019⟩,⟨false,1614⟩⟩, ⟨⟨true,439⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13286353568001⟩,⟨false,13299249882736⟩⟩,
        ⟨⟨true,1128116354305⟩,⟨true,1125899113059⟩⟩,
        ⟨⟨false,105450141221⟩,⟨false,105747072159⟩⟩,
        ⟨⟨true,10228572651⟩,⟨true,10191244316⟩⟩, ⟨⟨false,1011837595⟩,⟨false,1016389388⟩⟩,
        ⟨⟨true,102681082⟩,⟨true,102135249⟩⟩, ⟨⟨false,10451234⟩,⟨false,10516370⟩⟩,
        ⟨⟨true,1088368⟩,⟨true,1080238⟩⟩, ⟨⟨false,112438⟩,⟨false,113882⟩⟩,
        ⟨⟨true,12222⟩,⟨true,11540⟩⟩, ⟨⟨false,1023⟩,⟨false,1624⟩⟩, ⟨⟨true,441⟩,⟨false,143⟩⟩,
        ⟨⟨true,189⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13299410112135⟩,⟨false,13312317039547⟩⟩, [
        ⟨⟨false,13246699836082⟩,⟨false,13259629058124⟩⟩,
        ⟨⟨true,1122196061983⟩,⟨true,1119979868680⟩⟩,
        ⟨⟨false,104997439990⟩,⟨false,105293825126⟩⟩,
        ⟨⟨true,10174073349⟩,⟨true,10136846393⟩⟩, ⟨⟨false,1006834822⟩,⟨false,1011371478⟩⟩,
        ⟨⟨true,102125352⟩,⟨true,101581543⟩⟩, ⟨⟨false,10395850⟩,⟨false,10460773⟩⟩,
        ⟨⟨true,1082391⟩,⟨true,1074253⟩⟩, ⟨⟨false,111800⟩,⟨false,113290⟩⟩,
        ⟨⟨true,12174⟩,⟨true,11443⟩⟩, ⟨⟨false,1003⟩,⟨false,1646⟩⟩, ⟨⟨true,455⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13299410112135⟩,⟨false,13312317039547⟩⟩,
        ⟨⟨true,1127287803105⟩,⟨true,1125069081007⟩⟩,
        ⟨⟨false,105502947943⟩,⟨false,105800030019⟩⟩,
        ⟨⟨true,10225192318⟩,⟨true,10187850687⟩⟩, ⟨⟨false,1012054912⟩,⟨false,1016607818⟩⟩,
        ⟨⟨true,102667072⟩,⟨true,102121108⟩⟩, ⟨⟨false,10452119⟩,⟨false,10517310⟩⟩,
        ⟨⟨true,1088332⟩,⟨true,1080154⟩⟩, ⟨⟨false,112422⟩,⟨false,113914⟩⟩,
        ⟨⟨true,12238⟩,⟨true,11508⟩⟩, ⟨⟨false,1007⟩,⟨false,1656⟩⟩, ⟨⟨true,457⟩,⟨false,175⟩⟩,
        ⟨⟨true,205⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13306958811335⟩,⟨false,13319873201623⟩⟩, [
        ⟨⟨false,13254225390117⟩,⟨false,13267162096326⟩⟩,
        ⟨⟨true,1121607686198⟩,⟨true,1119390413513⟩⟩,
        ⟨⟨false,105043574393⟩,⟨false,105340085344⟩⟩,
        ⟨⟨true,10170445465⟩,⟨true,10133205225⟩⟩, ⟨⟨false,1007120932⟩,⟨false,1011658921⟩⟩,
        ⟨⟨true,102102745⟩,⟨true,101558764⟩⟩, ⟨⟨false,10397620⟩,⟨false,10462603⟩⟩,
        ⟨⟨true,1082272⟩,⟨true,1074085⟩⟩, ⟨⟨false,111785⟩,⟨false,113324⟩⟩,
        ⟨⟨true,12190⟩,⟨true,11411⟩⟩, ⟨⟨false,987⟩,⟨false,1678⟩⟩, ⟨⟨true,471⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13306958811335⟩,⟨false,13319873201623⟩⟩,
        ⟨⟨true,1126697607186⟩,⟨true,1124477805771⟩⟩,
        ⟨⟨false,105549225896⟩,⟨false,105846433914⟩⟩,
        ⟨⟨true,10221553081⟩,⟨true,10184198147⟩⟩, ⟨⟨false,1012341924⟩,⟨false,1016896166⟩⟩,
        ⟨⟨true,102644393⟩,⟨true,102098258⟩⟩, ⟨⟨false,10453898⟩,⟨false,10519145⟩⟩,
        ⟨⟨true,1088212⟩,⟨true,1079986⟩⟩, ⟨⟨false,112408⟩,⟨false,113948⟩⟩,
        ⟨⟨true,12254⟩,⟨true,11476⟩⟩, ⟨⟨false,991⟩,⟨false,1688⟩⟩, ⟨⟨true,473⟩,⟨false,207⟩⟩,
        ⟨⟨true,221⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13311287492677⟩,⟨false,13324206942528⟩⟩, [
        ⟨⟨false,13258535329967⟩,⟨false,13271477105719⟩⟩,
        ⟨⟨true,1121206932145⟩,⟨true,1118988887184⟩⟩,
        ⟨⟨false,105080915209⟩,⟨false,105377526899⟩⟩,
        ⟨⟨true,10166959035⟩,⟨true,10129706466⟩⟩, ⟨⟨false,1007447120⟩,⟨false,1011986560⟩⟩,
        ⟨⟨true,102072185⟩,⟨true,101527999⟩⟩, ⟨⟨false,10400470⟩,⟨false,10465518⟩⟩,
        ⟨⟨true,1082026⟩,⟨true,1073789⟩⟩, ⟨⟨false,111787⟩,⟨false,113375⟩⟩,
        ⟨⟨true,12206⟩,⟨true,11379⟩⟩, ⟨⟨false,971⟩,⟨false,1710⟩⟩, ⟨⟨true,487⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13311287492677⟩,⟨false,13324206942528⟩⟩,
        ⟨⟨true,1126295103217⟩,⟨true,1124074529090⟩⟩,
        ⟨⟨false,105586730442⟩,⟨false,105884039373⟩⟩,
        ⟨⟨true,10218051297⟩,⟨true,10180684008⟩⟩, ⟨⟨false,1012669557⟩,⟨false,1017225251⟩⟩,
        ⟨⟨true,102613696⟩,⟨true,102067355⟩⟩, ⟨⟨false,10456761⟩,⟨false,10522072⟩⟩,
        ⟨⟨true,1087965⟩,⟨true,1079689⟩⟩, ⟨⟨false,112410⟩,⟨false,113999⟩⟩,
        ⟨⟨true,12270⟩,⟨true,11444⟩⟩, ⟨⟨false,975⟩,⟨false,1720⟩⟩, ⟨⟨true,489⟩,⟨false,239⟩⟩,
        ⟨⟨true,237⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13313749439836⟩,⟨false,13326672221879⟩⟩, [
        ⟨⟨false,13260982955295⟩,⟨false,13273928066055⟩⟩,
        ⟨⟨true,1120942939150⟩,⟨true,1118724353103⟩⟩,
        ⟨⟨false,105109432941⟩,⟨false,105406123058⟩⟩,
        ⟨⟨true,10163873661⟩,⟨true,10126610302⟩⟩, ⟨⟨false,1007781437⟩,⟨false,1012322330⟩⟩,
        ⟨⟨true,102035919⟩,⟨true,101491510⟩⟩, ⟨⟨false,10404391⟩,⟨false,10469509⟩⟩,
        ⟨⟨true,1081621⟩,⟨true,1073333⟩⟩, ⟨⟨false,111810⟩,⟨false,113446⟩⟩,
        ⟨⟨true,12222⟩,⟨true,11347⟩⟩, ⟨⟨false,955⟩,⟨false,1742⟩⟩, ⟨⟨true,503⟩,⟨false,271⟩⟩], [
        ⟨⟨false,13313749439836⟩,⟨false,13326672221879⟩⟩,
        ⟨⟨true,1126029560679⟩,⟨true,1123808444678⟩⟩,
        ⟨⟨false,105615416087⟩,⟨false,105912803650⟩⟩,
        ⟨⟨true,10214947699⟩,⟨true,10177569586⟩⟩, ⟨⟨false,1013005855⟩,⟨false,1017563007⟩⟩,
        ⟨⟨true,102577216⟩,⟨true,102030649⟩⟩, ⟨⟨false,10460705⟩,⟨false,10526085⟩⟩,
        ⟨⟨true,1087558⟩,⟨true,1079230⟩⟩, ⟨⟨false,112433⟩,⟨false,114070⟩⟩,
        ⟨⟨true,12286⟩,⟨true,11412⟩⟩, ⟨⟨false,959⟩,⟨false,1752⟩⟩, ⟨⟨true,505⟩,⟨false,271⟩⟩,
        ⟨⟨true,253⟩,⟨false,518⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1079877491566⟩,⟨false,1089694559671⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1079877491566⟩,⟨false,1089694559671⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z111B0
