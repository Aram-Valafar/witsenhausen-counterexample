import Discharge.CalEarly.P3Z93D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z93B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z93D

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

private def midA : Iv := ⟨⟨false,22713428279505⟩,⟨false,22715467535139⟩⟩
private def halfA : Iv := ⟨⟨false,4015980118317⟩,⟨false,4016043482459⟩⟩
private def midB : Iv := ⟨⟨false,30750731813120⟩,⟨false,30751783123007⟩⟩
private def halfB : Iv := ⟨⟨false,4020272105409⟩,⟨false,4021323415296⟩⟩
private def midDiff : Iv := ⟨⟨true,8037303533616⟩,⟨true,8036315587866⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141443318600⟩,⟨true,4141385697802⟩⟩,
    ⟨⟨false,132060950972⟩,⟨false,132061879329⟩⟩, ⟨⟨false,1181019450⟩,⟨false,1181110364⟩⟩,
    ⟨⟨true,13612120⟩,⟨true,13611987⟩⟩, ⟨⟨true,1049047⟩,⟨true,1048955⟩⟩,
    ⟨⟨false,10884⟩,⟨false,10888⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141388146535⟩,⟨false,4141440905711⟩⟩,
    ⟨⟨false,127573859188⟩,⟨false,127609885083⟩⟩, ⟨⟨false,1377507113⟩,⟨false,1378179826⟩⟩,
    ⟨⟨true,11007632⟩,⟨true,10994784⟩⟩, ⟨⟨true,1164509⟩,⟨true,1163220⟩⟩,
    ⟨⟨false,3892⟩,⟨false,3916⟩⟩, ⟨⟨false,1675⟩,⟨false,1682⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1848056120270⟩,⟨false,1848665389155⟩⟩, [
        ⟨⟨false,1836453019257⟩,⟨false,1837068712347⟩⟩,
        ⟨⟨true,206045328081⟩,⟨true,205872887354⟩⟩,
        ⟨⟨false,23110830092⟩,⟨false,23142031616⟩⟩, ⟨⟨true,2602774969⟩,⟨true,2597909614⟩⟩,
        ⟨⟨false,292427863⟩,⟨false,293131421⟩⟩, ⟨⟨true,33057668⟩,⟨true,32960421⟩⟩,
        ⟨⟨false,3719950⟩,⟨false,3733019⟩⟩, ⟨⟨true,422115⟩,⟨true,420368⟩⟩,
        ⟨⟨false,47550⟩,⟨false,47804⟩⟩, ⟨⟨true,5440⟩,⟨true,5366⟩⟩,
        ⟨⟨false,585⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1848056120270⟩,⟨false,1848665389155⟩⟩,
        ⟨⟨true,207349613720⟩,⟨true,207177212872⟩⟩,
        ⟨⟨false,23257649736⟩,⟨false,23288925049⟩⟩, ⟨⟨true,2619340904⟩,⟨true,2614458234⟩⟩,
        ⟨⟨false,294295583⟩,⟨false,295002125⟩⟩, ⟨⟨true,33269190⟩,⟨true,33171496⟩⟩,
        ⟨⟨false,3743833⟩,⟨false,3756963⟩⟩, ⟨⟨true,424827⟩,⟨true,423074⟩⟩,
        ⟨⟨false,47857⟩,⟨false,48112⟩⟩, ⟨⟨true,5475⟩,⟨true,5400⟩⟩,
        ⟨⟨false,589⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3191797169198⟩,⟨false,3192798303423⟩⟩, [
        ⟨⟨false,3173793004040⟩,⟨false,3174805150017⟩⟩,
        ⟨⟨true,336657798439⟩,⟨true,336371421901⟩⟩,
        ⟨⟨false,35868304354⟩,⟨false,35918169249⟩⟩, ⟨⟨true,3854783072⟩,⟨true,3847336189⟩⟩,
        ⟨⟨false,415011873⟩,⟨false,416044338⟩⟩, ⟨⟨true,45145817⟩,⟨true,45008622⟩⟩,
        ⟨⟨false,4906154⟩,⟨false,4923949⟩⟩, ⟨⟨true,539661⟩,⟨true,537340⟩⟩,
        ⟨⟨false,59087⟩,⟨false,59443⟩⟩, ⟨⟨true,6613⟩,⟨true,6486⟩⟩,
        ⟨⟨false,674⟩,⟨false,779⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3191797169198⟩,⟨false,3192798303423⟩⟩,
        ⟨⟨true,338588918168⟩,⟨true,338302652043⟩⟩,
        ⟨⟨false,36076631477⟩,⟨false,36126601202⟩⟩, ⟨⟨true,3877401198⟩,⟨true,3869930138⟩⟩,
        ⟨⟨false,417474799⟩,⟨false,418511302⟩⟩, ⟨⟨true,45416185⟩,⟨true,45278395⟩⟩,
        ⟨⟨false,4935832⟩,⟨false,4953709⟩⟩, ⟨⟨true,542948⟩,⟨true,540618⟩⟩,
        ⟨⟨false,59452⟩,⟨false,59807⟩⟩, ⟨⟨true,6657⟩,⟨true,6524⟩⟩,
        ⟨⟨false,678⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4160738046689⟩,⟨false,4161984915395⟩⟩, [
        ⟨⟨false,4139390272723⟩,⟨false,4140651240850⟩⟩,
        ⟨⟨true,416865448680⟩,⟨true,416504119082⟩⟩,
        ⟨⟨false,42535342102⟩,⟨false,42596080634⟩⟩, ⟨⟨true,4412183735⟩,⟨true,4403432971⟩⟩,
        ⟨⟨false,461510910⟩,⟨false,462686465⟩⟩, ⟨⟨true,49058314⟩,⟨true,48906168⟩⟩,
        ⟨⟨false,5233607⟩,⟨false,5252943⟩⟩, ⟨⟨true,567403⟩,⟨true,564901⟩⟩,
        ⟨⟨false,61393⟩,⟨false,61807⟩⟩, ⟨⟨true,6836⟩,⟨true,6658⟩⟩,
        ⟨⟨false,666⟩,⟨false,820⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4160738046689⟩,⟨false,4161984915395⟩⟩,
        ⟨⟨true,419075402374⟩,⟨true,418714241083⟩⟩,
        ⟨⟨false,42766989441⟩,⟨false,42827845065⟩⟩, ⟨⟨true,4436759076⟩,⟨true,4427981645⟩⟩,
        ⟨⟨false,464138068⟩,⟨false,465318007⟩⟩, ⟨⟨true,49342549⟩,⟨true,49189774⟩⟩,
        ⟨⟨false,5264455⟩,⟨false,5283877⟩⟩, ⟨⟨true,570791⟩,⟨true,568279⟩⟩,
        ⟨⟨false,61764⟩,⟨false,62181⟩⟩, ⟨⟨true,6882⟩,⟨true,6697⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4853621573950⟩,⟨false,4855017861139⟩⟩, [
        ⟨⟨false,4830649715297⟩,⟨false,4832062054545⟩⟩,
        ⟨⟨true,464144920778⟩,⟨true,463734364037⟩⟩,
        ⟨⟨false,45774634268⟩,⟨false,45841498737⟩⟩, ⟨⟨true,4635797932⟩,⟨true,4626430380⟩⟩,
        ⟨⟨false,476918386⟩,⟨false,478150468⟩⟩, ⟨⟨true,50131563⟩,⟨true,49974478⟩⟩,
        ⟨⟨false,5307920⟩,⟨false,5327702⟩⟩, ⟨⟨true,572647⟩,⟨true,570067⟩⟩,
        ⟨⟨false,61732⟩,⟨false,62198⟩⟩, ⟨⟨true,6885⟩,⟨true,6659⟩⟩,
        ⟨⟨false,650⟩,⟨false,852⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4853621573950⟩,⟨false,4855017861139⟩⟩,
        ⟨⟨true,466466643215⟩,⟨true,466056290853⟩⟩,
        ⟨⟨false,46014006545⟩,⟨false,46080992600⟩⟩, ⟨⟨true,4660909721⟩,⟨true,4651514690⟩⟩,
        ⟨⟨false,479582813⟩,⟨false,480819371⟩⟩, ⟨⟨true,50418408⟩,⟨true,50260686⟩⟩,
        ⟨⟨false,5338951⟩,⟨false,5358820⟩⟩, ⟨⟨true,576050⟩,⟨true,573460⟩⟩,
        ⟨⟨false,62105⟩,⟨false,62573⟩⟩, ⟨⟨true,6931⟩,⟨true,6698⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5344986845404⟩,⟨false,5346470463112⟩⟩, [
        ⟨⟨false,5321304042007⟩,⟨false,5322804855559⟩⟩,
        ⟨⟨true,490472757462⟩,⟨true,490029852557⟩⟩,
        ⟨⟨false,47192683294⟩,⟨false,47262836320⟩⟩, ⟨⟨true,4712999123⟩,⟨true,4703366325⟩⟩,
        ⟨⟨false,481116963⟩,⟨false,482368454⟩⟩, ⟨⟨true,50363336⟩,⟨true,50204875⟩⟩,
        ⟨⟨false,5320615⟩,⟨false,5340521⟩⟩, ⟨⟨true,573380⟩,⟨true,570749⟩⟩,
        ⟨⟨false,61747⟩,⟨false,62261⟩⟩, ⟨⟨true,6917⟩,⟨true,6643⟩⟩,
        ⟨⟨false,634⟩,⟨false,884⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5344986845404⟩,⟨false,5346470463112⟩⟩,
        ⟨⟨true,492833034018⟩,⟨true,492390351540⟩⟩,
        ⟨⟨false,47434160556⟩,⟨false,47504436662⟩⟩, ⟨⟨true,4738226657⟩,⟨true,4728566153⟩⟩,
        ⟨⟨false,483787764⟩,⟨false,485043753⟩⟩, ⟨⟨true,50650538⟩,⟨true,50491436⟩⟩,
        ⟨⟨false,5351667⟩,⟨false,5371660⟩⟩, ⟨⟨true,576784⟩,⟨true,574142⟩⟩,
        ⟨⟨false,62120⟩,⟨false,62636⟩⟩, ⟨⟨true,6963⟩,⟨true,6682⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5690551999656⟩,⟨false,5692083948289⟩⟩, [
        ⟨⟨false,5666605455926⟩,⟨false,5668155201508⟩⟩,
        ⟨⟨true,503888824017⟩,⟨true,503424589722⟩⟩,
        ⟨⟨false,47718535448⟩,⟨false,47790322993⟩⟩, ⟨⟨true,4733977199⟩,⟨true,4724246451⟩⟩,
        ⟨⟨false,481954945⟩,⟨false,483211777⟩⟩, ⟨⟨true,50397593⟩,⟨true,50238827⟩⟩,
        ⟨⟨false,5321981⟩,⟨false,5341945⟩⟩, ⟨⟨true,573463⟩,⟨true,570782⟩⟩,
        ⟨⟨false,61731⟩,⟨false,62293⟩⟩, ⟨⟨true,6949⟩,⟨true,6627⟩⟩,
        ⟨⟨false,618⟩,⟨false,916⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5690551999656⟩,⟨false,5692083948289⟩⟩,
        ⟨⟨true,506259565913⟩,⟨true,505795560954⟩⟩,
        ⟨⟨false,47960432997⟩,⟨false,48032344051⟩⟩, ⟨⟨true,4759221815⟩,⟨true,4749463314⟩⟩,
        ⟨⟨false,484626442⟩,⟨false,485887780⟩⟩, ⟨⟨true,50684823⟩,⟨true,50525416⟩⟩,
        ⟨⟨false,5353034⟩,⟨false,5373087⟩⟩, ⟨⟨true,576867⟩,⟨true,574175⟩⟩,
        ⟨⟨false,62104⟩,⟨false,62668⟩⟩, ⟨⟨true,6995⟩,⟨true,6666⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5931562902714⟩,⟨false,5933119443564⟩⟩, [
        ⟨⟨false,5907544904023⟩,⟨false,5909119501649⟩⟩,
        ⟨⟨true,509666628895⟩,⟨true,509188240669⟩⟩,
        ⟨⟨false,47860811772⟩,⟨false,47933299687⟩⟩, ⟨⟨true,4737615879⟩,⟨true,4727857996⟩⟩,
        ⟨⟨false,482048846⟩,⟨false,483306670⟩⟩, ⟨⟨true,50400137⟩,⟨true,50241298⟩⟩,
        ⟨⟨false,5322024⟩,⟨false,5342037⟩⟩, ⟨⟨true,573495⟩,⟨true,570766⟩⟩,
        ⟨⟨false,61715⟩,⟨false,62325⟩⟩, ⟨⟨true,6981⟩,⟨true,6611⟩⟩,
        ⟨⟨false,602⟩,⟨false,948⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5931562902714⟩,⟨false,5933119443564⟩⟩,
        ⟨⟨true,512039182856⟩,⟨true,511561025564⟩⟩,
        ⟨⟨false,48102756482⟩,⟨false,48175367996⟩⟩, ⟨⟨true,4762861754⟩,⟨true,4753076109⟩⟩,
        ⟨⟨false,484720378⟩,⟨false,485982708⟩⟩, ⟨⟨true,50687367⟩,⟨true,50527888⟩⟩,
        ⟨⟨false,5353077⟩,⟨false,5373179⟩⟩, ⟨⟨true,576899⟩,⟨true,574159⟩⟩,
        ⟨⟨false,62088⟩,⟨false,62700⟩⟩, ⟨⟨true,7027⟩,⟨true,6650⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6098258718329⟩,⟨false,6099825971400⟩⟩, [
        ⟨⟨false,6074232377784⟩,⟨false,6075817749117⟩⟩,
        ⟨⟨true,511173560872⟩,⟨true,510685695209⟩⟩,
        ⟨⟨false,47877335633⟩,⟨false,47950018993⟩⟩, ⟨⟨true,4737821301⟩,⟨true,4728059842⟩⟩,
        ⟨⟨false,482051442⟩,⟨false,483309363⟩⟩, ⟨⟨true,50400200⟩,⟨true,50241313⟩⟩,
        ⟨⟨false,5322008⟩,⟨false,5342069⟩⟩, ⟨⟨true,573527⟩,⟨true,570750⟩⟩,
        ⟨⟨false,61699⟩,⟨false,62357⟩⟩, ⟨⟨true,7013⟩,⟨true,6595⟩⟩,
        ⟨⟨false,586⟩,⟨false,980⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6098258718329⟩,⟨false,6099825971400⟩⟩,
        ⟨⟨true,513546216643⟩,⟨true,513058581933⟩⟩,
        ⟨⟨false,48119281662⟩,⟨false,48192088624⟩⟩, ⟨⟨true,4763067194⟩,⟨true,4753277973⟩⟩,
        ⟨⟨false,484722974⟩,⟨false,485985401⟩⟩, ⟨⟨true,50687430⟩,⟨true,50527903⟩⟩,
        ⟨⟨false,5353061⟩,⟨false,5373211⟩⟩, ⟨⟨true,576931⟩,⟨true,574143⟩⟩,
        ⟨⟨false,62072⟩,⟨false,62732⟩⟩, ⟨⟨true,7059⟩,⟨true,6634⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6212595471579⟩,⟨false,6214170029653⟩⟩, [
        ⟨⟨false,6188565994740⟩,⟨false,6190158701993⟩⟩,
        ⟨⟨true,510491459920⟩,⟨true,509997166152⟩⟩,
        ⟨⟨false,47883534124⟩,⟨false,47956303542⟩⟩, ⟨⟨true,4737757720⟩,⟨true,4727994963⟩⟩,
        ⟨⟨false,482052124⟩,⟨false,483310103⟩⟩, ⟨⟨true,50400213⟩,⟨true,50241278⟩⟩,
        ⟨⟨false,5321992⟩,⟨false,5342101⟩⟩, ⟨⟨true,573544⟩,⟨true,570719⟩⟩,
        ⟨⟨false,61683⟩,⟨false,62389⟩⟩, ⟨⟨true,7030⟩,⟨true,6564⟩⟩,
        ⟨⟨false,570⟩,⟨false,1012⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6212595471579⟩,⟨false,6214170029653⟩⟩,
        ⟨⟨true,512864083432⟩,⟨true,512370020903⟩⟩,
        ⟨⟨false,48125480508⟩,⟨false,48198373526⟩⟩, ⟨⟨true,4763003610⟩,⟨true,4753213092⟩⟩,
        ⟨⟨false,484723656⟩,⟨false,485986141⟩⟩, ⟨⟨true,50687443⟩,⟨true,50527868⟩⟩,
        ⟨⟨false,5353045⟩,⟨false,5373243⟩⟩, ⟨⟨true,576948⟩,⟨true,574112⟩⟩,
        ⟨⟨false,62056⟩,⟨false,62764⟩⟩, ⟨⟨true,7076⟩,⟨true,6603⟩⟩,
        ⟨⟨false,575⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6290366714897⟩,⟨false,6291949522628⟩⟩, [
        ⟨⟨false,6266319207266⟩,⟨false,6267920249317⟩⟩,
        ⟨⟨true,508855607163⟩,⟨true,508356891615⟩⟩,
        ⟨⟨false,47919417080⟩,⟨false,47992363813⟩⟩, ⟨⟨true,4736940479⟩,⟨true,4727171549⟩⟩,
        ⟨⟨false,482071349⟩,⟨false,483329549⟩⟩, ⟨⟨true,50399771⟩,⟨true,50240785⟩⟩,
        ⟨⟨false,5321982⟩,⟨false,5342139⟩⟩, ⟨⟨true,573560⟩,⟨true,570687⟩⟩,
        ⟨⟨false,61667⟩,⟨false,62421⟩⟩, ⟨⟨true,7046⟩,⟨true,6532⟩⟩,
        ⟨⟨false,554⟩,⟨false,1044⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6290366714897⟩,⟨false,6291949522628⟩⟩,
        ⟨⟨true,511227819897⟩,⟨true,510729336705⟩⟩,
        ⟨⟨false,48161373139⟩,⟨false,48234443464⟩⟩, ⟨⟨true,4762186135⟩,⟨true,4752389441⟩⟩,
        ⟨⟨false,484742885⟩,⟨false,486005594⟩⟩, ⟨⟨true,50687001⟩,⟨true,50527375⟩⟩,
        ⟨⟨false,5353035⟩,⟨false,5373281⟩⟩, ⟨⟨true,576964⟩,⟨true,574080⟩⟩,
        ⟨⟨false,62040⟩,⟨false,62796⟩⟩, ⟨⟨true,7092⟩,⟨true,6571⟩⟩,
        ⟨⟨false,559⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6342827336242⟩,⟨false,6344417938219⟩⟩, [
        ⟨⟨false,6318744906493⟩,⟨false,6320353841478⟩⟩,
        ⟨⟨true,506958916850⟩,⟨true,506457124350⟩⟩,
        ⟨⟨false,47989032254⟩,⟨false,48062190721⟩⟩, ⟨⟨true,4734349322⟩,⟨true,4724568830⟩⟩,
        ⟨⟨false,482169076⟩,⟨false,483427899⟩⟩, ⟨⟨true,50396059⟩,⟨true,50237000⟩⟩,
        ⟨⟨false,5322103⟩,⟨false,5342308⟩⟩, ⟨⟨true,573576⟩,⟨true,570655⟩⟩,
        ⟨⟨false,61651⟩,⟨false,62453⟩⟩, ⟨⟨true,7062⟩,⟨true,6500⟩⟩,
        ⟨⟨false,538⟩,⟨false,1076⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6342827336242⟩,⟨false,6344417938219⟩⟩,
        ⟨⟨true,509329829742⟩,⟨true,508828271406⟩⟩,
        ⟨⟨false,48231037359⟩,⟨false,48304319400⟩⟩, ⟨⟨true,4759593106⟩,⟨true,4749784846⟩⟩,
        ⟨⟨false,484840681⟩,⟨false,486104017⟩⟩, ⟨⟨true,50683286⟩,⟨true,50523587⟩⟩,
        ⟨⟨false,5353156⟩,⟨false,5373450⟩⟩, ⟨⟨true,576980⟩,⟨true,574048⟩⟩,
        ⟨⟨false,62024⟩,⟨false,62828⟩⟩, ⟨⟨true,7108⟩,⟨true,6539⟩⟩,
        ⟨⟨false,543⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6377921024914⟩,⟨false,6379518343205⟩⟩, [
        ⟨⟨false,6353791863671⟩,⟨false,6355407605996⟩⟩,
        ⟨⟨true,505158063520⟩,⟨true,504654108382⟩⟩,
        ⟨⟨false,48082235873⟩,⟨false,48155603199⟩⟩, ⟨⟨true,4729490804⟩,⟨true,4719694651⟩⟩,
        ⟨⟨false,482424103⟩,⟨false,483684041⟩⟩, ⟨⟨true,50382601⟩,⟨true,50223426⟩⟩,
        ⟨⟨false,5322798⟩,⟨false,5343053⟩⟩, ⟨⟨true,573561⟩,⟨true,570592⟩⟩,
        ⟨⟨false,61635⟩,⟨false,62485⟩⟩, ⟨⟨true,7078⟩,⟨true,6468⟩⟩,
        ⟨⟨false,522⟩,⟨false,1108⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6377921024914⟩,⟨false,6379518343205⟩⟩,
        ⟨⟨true,507526540499⟩,⟨true,507022821630⟩⟩,
        ⟨⟨false,48324368854⟩,⟨false,48397859763⟩⟩, ⟨⟨true,4754727828⟩,⟨true,4744903900⟩⟩,
        ⟨⟨false,485096068⟩,⟨false,486360521⟩⟩, ⟨⟨true,50669811⟩,⟨true,50509993⟩⟩,
        ⟨⟨false,5353851⟩,⟨false,5374197⟩⟩, ⟨⟨true,576965⟩,⟨true,573985⟩⟩,
        ⟨⟨false,62008⟩,⟨false,62860⟩⟩, ⟨⟨true,7124⟩,⟨true,6507⟩⟩,
        ⟨⟨false,527⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6401202248833⟩,⟨false,6402805026648⟩⟩, [
        ⟨⟨false,6377021120673⟩,⟨false,6378642397058⟩⟩,
        ⟨⟨true,503609729923⟩,⟨true,503104243220⟩⟩,
        ⟨⟨false,48185883582⟩,⟨false,48259438285⟩⟩, ⟨⟨true,4722522349⟩,⟨true,4712708129⟩⟩,
        ⟨⟨false,482894603⟩,⟨false,484156154⟩⟩, ⟨⟨true,50350721⟩,⟨true,50191369⟩⟩,
        ⟨⟨false,5324947⟩,⟨false,5345261⟩⟩, ⟨⟨true,573438⟩,⟨true,570419⟩⟩,
        ⟨⟨false,61621⟩,⟨false,62519⟩⟩, ⟨⟨true,7094⟩,⟨true,6436⟩⟩,
        ⟨⟨false,506⟩,⟨false,1140⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6401202248833⟩,⟨false,6402805026648⟩⟩,
        ⟨⟨true,505974713154⟩,⟨true,505469464735⟩⟩,
        ⟨⟨false,48428252465⟩,⟨false,48501930796⟩⟩, ⟨⟨true,4747743377⟩,⟨true,4737901365⟩⟩,
        ⟨⟨false,485567658⟩,⟨false,486833726⟩⟩, ⟨⟨true,50637855⟩,⟨true,50477859⟩⟩,
        ⟨⟨false,5356003⟩,⟨false,5376408⟩⟩, ⟨⟨true,576841⟩,⟨true,573810⟩⟩,
        ⟨⟨false,61994⟩,⟨false,62894⟩⟩, ⟨⟨true,7140⟩,⟨true,6475⟩⟩,
        ⟨⟨false,511⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6416518899096⟩,⟨false,6418125933967⟩⟩, [
        ⟨⟨false,6392286161403⟩,⟨false,6393911751080⟩⟩,
        ⟨⟨true,502358166509⟩,⟨true,501851579167⟩⟩,
        ⟨⟨false,48288791017⟩,⟨false,48362504749⟩⟩, ⟨⟨true,4714036467⟩,⟨true,4704203602⟩⟩,
        ⟨⟨false,483596368⟩,⟨false,484859929⟩⟩, ⟨⟨true,50292542⟩,⟨true,50132941⟩⟩,
        ⟨⟨false,5329764⟩,⟨false,5350143⟩⟩, ⟨⟨true,573059⟩,⟨true,569990⟩⟩,
        ⟨⟨false,61631⟩,⟨false,62577⟩⟩, ⟨⟨true,7110⟩,⟨true,6404⟩⟩,
        ⟨⟨false,490⟩,⟨false,1172⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6416518899096⟩,⟨false,6418125933967⟩⟩,
        ⟨⟨true,504718893900⟩,⟨true,504212546731⟩⟩,
        ⟨⟨false,48531511851⟩,⟨false,48605349291⟩⟩, ⟨⟨true,4739228307⟩,⟨true,4729367625⟩⟩,
        ⟨⟨false,486271850⟩,⟨false,487539932⟩⟩, ⟨⟨true,50579475⟩,⟨true,50419231⟩⟩,
        ⟨⟨false,5360836⟩,⟨false,5381311⟩⟩, ⟨⟨true,576460⟩,⟨true,573377⟩⟩,
        ⟨⟨false,62004⟩,⟨false,62952⟩⟩, ⟨⟨true,7156⟩,⟨true,6443⟩⟩,
        ⟨⟨false,495⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6426512062343⟩,⟨false,6428122311835⟩⟩, [
        ⟨⟨false,6402231899348⟩,⟨false,6403860743358⟩⟩,
        ⟨⟨true,501389589368⟩,⟨true,500882198219⟩⟩,
        ⟨⟨false,48383309803⟩,⟨false,48457153636⟩⟩, ⟨⟨true,4704793825⟩,⟨true,4694943069⟩⟩,
        ⟨⟨false,484502038⟩,⟨false,485767858⟩⟩, ⟨⟨true,50203636⟩,⟨true,50043722⟩⟩,
        ⟨⟨false,5338490⟩,⟨false,5358947⟩⟩, ⟨⟨true,572221⟩,⟨true,569098⟩⟩,
        ⟨⟨false,61692⟩,⟨false,62686⟩⟩, ⟨⟨true,7126⟩,⟨true,6372⟩⟩,
        ⟨⟨false,474⟩,⟨false,1204⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6426512062343⟩,⟨false,6428122311835⟩⟩,
        ⟨⟨true,503745679109⟩,⟨true,503238529544⟩⟩,
        ⟨⟨false,48626485070⟩,⟨false,48700452739⟩⟩, ⟨⟨true,4729941044⟩,⟨true,4720062431⟩⟩,
        ⟨⟨false,487181910⟩,⟨false,488452257⟩⟩, ⟨⟨true,50490137⟩,⟨true,50329576⟩⟩,
        ⟨⟨false,5369606⟩,⟨false,5390158⟩⟩, ⟨⟨true,575614⟩,⟨true,572481⟩⟩,
        ⟨⟨false,62065⟩,⟨false,63061⟩⟩, ⟨⟨true,7172⟩,⟨true,6411⟩⟩,
        ⟨⟨false,479⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6432977878701⟩,⟨false,6434590492996⟩⟩, [
        ⟨⟨false,6408656575191⟩,⟨false,6410287810355⟩⟩,
        ⟨⟨true,500664590210⟩,⟨true,500156614424⟩⟩,
        ⟨⟨false,48465248988⟩,⟨false,48539196361⟩⟩, ⟨⟨true,4695518855⟩,⟨true,4685651835⟩⟩,
        ⟨⟨false,485553521⟩,⟨false,486821721⟩⟩, ⟨⟨true,50084264⟩,⟨true,49923984⟩⟩,
        ⟨⟨false,5352043⟩,⟨false,5372590⟩⟩, ⟨⟨true,570699⟩,⟨true,567522⟩⟩,
        ⟨⟨false,61846⟩,⟨false,62888⟩⟩, ⟨⟨true,7130⟩,⟨true,6328⟩⟩,
        ⟨⟨false,458⟩,⟨false,1236⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6432977878701⟩,⟨false,6434590492996⟩⟩,
        ⟨⟨true,503016022996⟩,⟨true,502508289650⟩⟩,
        ⟨⟨false,48708952204⟩,⟨false,48783023597⟩⟩, ⟨⟨true,4720606128⟩,⟨true,4710711201⟩⟩,
        ⟨⟨false,488240209⟩,⟨false,489512948⟩⟩, ⟨⟨true,50369989⟩,⟨true,50209063⟩⟩,
        ⟨⟨false,5383248⟩,⟨false,5403892⟩⟩, ⟨⟨true,574079⟩,⟨true,570895⟩⟩,
        ⟨⟨false,62219⟩,⟨false,63263⟩⟩, ⟨⟨true,7176⟩,⟨true,6367⟩⟩,
        ⟨⟨false,463⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5068833619380⟩,⟨false,5074937311533⟩⟩, [
        ⟨⟨false,5039094394585⟩,⟨false,5045203145090⟩⟩,
        ⟨⟨true,546970515395⟩,⟨true,545886806046⟩⟩,
        ⟨⟨false,59215837753⟩,⟨false,59379793781⟩⟩, ⟨⟨true,6455014345⟩,⟨true,6432096281⟩⟩,
        ⟨⟨false,699584090⟩,⟨false,702640041⟩⟩, ⟨⟨true,76584062⟩,⟨true,76189042⟩⟩,
        ⟨⟨false,8308093⟩,⟨false,8358076⟩⟩, ⟨⟨true,913342⟩,⟨true,907094⟩⟩,
        ⟨⟨false,99147⟩,⟨false,99947⟩⟩, ⟨⟨true,10968⟩,⟨true,10833⟩⟩,
        ⟨⟨false,1166⟩,⟨false,1225⟩⟩, ⟨⟨true,157⟩,⟨true,104⟩⟩], [
        ⟨⟨false,5068833619380⟩,⟨false,5074937311533⟩⟩,
        ⟨⟨true,550202861325⟩,⟨true,549117141121⟩⟩,
        ⟨⟨false,59567186376⟩,⟨false,59731643300⟩⟩, ⟨⟨true,6493364373⟩,⟨true,6470360625⟩⟩,
        ⟨⟨false,703756692⟩,⟨false,706825431⟩⟩, ⟨⟨true,77041423⟩,⟨true,76644626⟩⟩,
        ⟨⟨false,8357898⟩,⟨false,8408117⟩⟩, ⟨⟨true,918823⟩,⟨true,912547⟩⟩,
        ⟨⟨false,99742⟩,⟨false,100548⟩⟩, ⟨⟨true,11035⟩,⟨true,10899⟩⟩,
        ⟨⟨false,1172⟩,⟨false,1236⟩⟩, ⟨⟨true,159⟩,⟨true,105⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8292832166530⟩,⟨false,8302338475022⟩⟩, [
        ⟨⟨false,8248712685424⟩,⟨false,8258230176557⟩⟩,
        ⟨⟨true,850518479781⟩,⟨true,848857975665⟩⟩,
        ⟨⟨false,87866088102⟩,⟨false,88109099268⟩⟩, ⟨⟨true,9178959083⟩,⟨true,9146192159⟩⟩,
        ⟨⟨false,957145357⟩,⟨false,961363536⟩⟩, ⟨⟨true,101200531⟩,⟨true,100673017⟩⟩,
        ⟨⟨false,10639470⟩,⟨false,10704234⟩⟩, ⟨⟨true,1137339⟩,⟨true,1129440⟩⟩,
        ⟨⟨false,120373⟩,⟨false,121382⟩⟩, ⟨⟨true,13044⟩,⟨true,12842⟩⟩,
        ⟨⟨false,1336⟩,⟨false,1448⟩⟩, ⟨⟨true,201⟩,⟨true,97⟩⟩], [
        ⟨⟨false,8292832166530⟩,⟨false,8302338475022⟩⟩,
        ⟨⟨true,855113708464⟩,⟨true,853450591288⟩⟩,
        ⟨⟨false,88346714880⟩,⟨false,88590398066⟩⟩, ⟨⟨true,9229625763⟩,⟨true,9196745887⟩⟩,
        ⟨⟨false,962488180⟩,⟨false,966722807⟩⟩, ⟨⟨true,101769958⟩,⟨true,101240213⟩⟩,
        ⟨⟨false,10699943⟩,⟨false,10764988⟩⟩, ⟨⟨true,1143847⟩,⟨true,1135915⟩⟩,
        ⟨⟨false,121064⟩,⟨false,122083⟩⟩, ⟨⟨true,13120⟩,⟨true,12916⟩⟩,
        ⟨⟨false,1343⟩,⟨false,1460⟩⟩, ⟨⟨true,203⟩,⟨true,98⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10326379411176⟩,⟨false,10337729561275⟩⟩, [
        ⟨⟨false,10275673362057⟩,⟨false,10287039449881⟩⟩,
        ⟨⟨true,1013744096891⟩,⟨true,1011782360277⟩⟩,
        ⟨⟨false,100994527731⟩,⟨false,101274354998⟩⟩,
        ⟨⟨true,10243462705⟩,⟨true,10206688769⟩⟩, ⟨⟨false,1043017970⟩,⟨false,1047645918⟩⟩,
        ⟨⟨true,108210769⟩,⟨true,107642909⟩⟩, ⟨⟨false,11206479⟩,⟨false,11275137⟩⟩,
        ⟨⟨true,1183953⟩,⟨true,1175656⟩⟩, ⟨⟨false,124127⟩,⟨false,125217⟩⟩,
        ⟨⟨true,13382⟩,⟨true,13126⟩⟩, ⟨⟨false,1336⟩,⟨false,1497⟩⟩, ⟨⟨true,233⟩,⟨true,81⟩⟩], [
        ⟨⟨false,10326379411176⟩,⟨false,10337729561275⟩⟩,
        ⟨⟨true,1018871516447⟩,⟨true,1016907032978⟩⟩,
        ⟨⟨false,101518237581⟩,⟨false,101798790422⟩⟩,
        ⟨⟨true,10297634152⟩,⟨true,10260739390⟩⟩, ⟨⟨false,1048645279⟩,⟨false,1053290604⟩⟩,
        ⟨⟨true,108803495⟩,⟨true,108233296⟩⟩, ⟨⟨false,11268846⟩,⟨false,11337800⟩⟩,
        ⟨⟨true,1190616⟩,⟨true,1182288⟩⟩, ⟨⟨false,124832⟩,⟨false,125930⟩⟩,
        ⟨⟨true,13459⟩,⟨true,13203⟩⟩, ⟨⟨false,1343⟩,⟨false,1509⟩⟩, ⟨⟨true,235⟩,⟨true,82⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11598377101688⟩,⟨false,11610691539541⟩⟩, [
        ⟨⟨false,11544863905604⟩,⟨false,11557197338865⟩⟩,
        ⟨⟨true,1098023535238⟩,⟨true,1095906971127⟩⟩,
        ⟨⟨false,106591245437⟩,⟨false,106887554763⟩⟩,
        ⟨⟨true,10618686199⟩,⟨true,10580389044⟩⟩, ⟨⟨false,1068059026⟩,⟨false,1072818071⟩⟩,
        ⟨⟨true,109905338⟩,⟨true,109326642⟩⟩, ⟨⟨false,11320054⟩,⟨false,11389613⟩⟩,
        ⟨⟨true,1191728⟩,⟨true,1183324⟩⟩, ⟨⟨false,124625⟩,⟨false,125766⟩⟩,
        ⟨⟨true,13443⟩,⟨true,13137⟩⟩, ⟨⟨false,1320⟩,⟨false,1529⟩⟩, ⟨⟨true,265⟩,⟨true,65⟩⟩], [
        ⟨⟨false,11598377101688⟩,⟨false,11610691539541⟩⟩,
        ⟨⟨true,1103338400754⟩,⟨true,1101219081726⟩⟩,
        ⟨⟨false,107127515275⟩,⟨false,107424565261⟩⟩,
        ⟨⟨true,10673704194⟩,⟨true,10635284196⟩⟩, ⟨⟨false,1073743311⟩,⟨false,1078519938⟩⟩,
        ⟨⟨true,110501944⟩,⟨true,109920883⟩⟩, ⟨⟨false,11382683⟩,⟨false,11452539⟩⟩,
        ⟨⟨true,1198408⟩,⟨true,1189974⟩⟩, ⟨⟨false,125331⟩,⟨false,126480⟩⟩,
        ⟨⟨true,13520⟩,⟨true,13214⟩⟩, ⟨⟨false,1327⟩,⟨false,1541⟩⟩, ⟨⟨true,267⟩,⟨true,66⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12387402539528⟩,⟨false,12400197915452⟩⟩, [
        ⟨⟨false,12332809849695⟩,⟨false,12345625917763⟩⟩,
        ⟨⟨true,1139158249515⟩,⟨true,1136963252136⟩⟩,
        ⟨⟨false,108743532108⟩,⟨false,109046832497⟩⟩,
        ⟨⟨true,10732705959⟩,⟨true,10693883705⟩⟩, ⟨⟨false,1074077804⟩,⟨false,1078873264⟩⟩,
        ⟨⟨true,110228681⟩,⟨true,109647542⟩⟩, ⟨⟨false,11337235⟩,⟨false,11406984⟩⟩,
        ⟨⟨true,1192687⟩,⟨true,1184226⟩⟩, ⟨⟨false,124651⟩,⟨false,125842⟩⟩,
        ⟨⟨true,13475⟩,⟨true,13121⟩⟩, ⟨⟨false,1304⟩,⟨false,1561⟩⟩, ⟨⟨true,297⟩,⟨true,49⟩⟩], [
        ⟨⟨false,12387402539528⟩,⟨false,12400197915452⟩⟩,
        ⟨⟨true,1144530028490⟩,⟨true,1142332286820⟩⟩,
        ⟨⟨false,109282820721⟩,⟨false,109586865502⟩⟩,
        ⟨⟨true,10787885347⟩,⟨true,10748939820⟩⟩, ⟨⟨false,1079770713⟩,⟨false,1084583794⟩⟩,
        ⟨⟨true,110825754⟩,⟨true,110242251⟩⟩, ⟨⟨false,11399892⟩,⟨false,11469935⟩⟩,
        ⟨⟨true,1199369⟩,⟨true,1190879⟩⟩, ⟨⟨false,125357⟩,⟨false,126556⟩⟩,
        ⟨⟨true,13552⟩,⟨true,13198⟩⟩, ⟨⟨false,1311⟩,⟨false,1573⟩⟩, ⟨⟨true,299⟩,⟨true,50⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12872767378710⟩,⟨false,12885786530713⟩⟩, [
        ⟨⟨false,12817822011434⟩,⟨false,12830862663011⟩⟩,
        ⟨⟨true,1157554897321⟩,⟨true,1155320483481⟩⟩,
        ⟨⟨false,109446442750⟩,⟨false,109752483259⟩⟩,
        ⟨⟨true,10760073932⟩,⟨true,10721096092⟩⟩, ⟨⟨false,1075142183⟩,⟨false,1079945769⟩⟩,
        ⟨⟨true,110271132⟩,⟨true,109689556⟩⟩, ⟨⟨false,11338887⟩,⟨false,11408701⟩⟩,
        ⟨⟨true,1192779⟩,⟨true,1184269⟩⟩, ⟨⟨false,124635⟩,⟨false,125874⟩⟩,
        ⟨⟨true,13507⟩,⟨true,13105⟩⟩, ⟨⟨false,1288⟩,⟨false,1593⟩⟩, ⟨⟨true,329⟩,⟨true,33⟩⟩], [
        ⟨⟨false,12872767378710⟩,⟨false,12885786530713⟩⟩,
        ⟨⟨true,1162940323600⟩,⟨true,1160703171522⟩⟩,
        ⟨⟨false,109986265404⟩,⟨false,110293051081⟩⟩,
        ⟨⟨true,10815274486⟩,⟨true,10776173294⟩⟩, ⟨⟨false,1080835933⟩,⟨false,1085657142⟩⟩,
        ⟨⟨true,110868238⟩,⟨true,110284301⟩⟩, ⟨⟨false,11401545⟩,⟨false,11471653⟩⟩,
        ⟨⟨true,1199461⟩,⟨true,1190922⟩⟩, ⟨⟨false,125341⟩,⟨false,126588⟩⟩,
        ⟨⟨true,13584⟩,⟨true,13182⟩⟩, ⟨⟨false,1295⟩,⟨false,1605⟩⟩, ⟨⟨true,331⟩,⟨true,34⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13168853631026⟩,⟨false,13181965347824⟩⟩, [
        ⟨⟨false,13113823539512⟩,⟨false,13126957061928⟩⟩,
        ⟨⟨true,1164534699239⟩,⟨true,1162280393873⟩⟩,
        ⟨⟨false,109615092703⟩,⟨false,109922064603⟩⟩,
        ⟨⟨true,10764305820⟩,⟨true,10725293076⟩⟩, ⟨⟨false,1075249042⟩,⟨false,1080053861⟩⟩,
        ⟨⟨true,110273966⟩,⟨true,109692312⟩⟩, ⟨⟨false,11338937⟩,⟨false,11408800⟩⟩,
        ⟨⟨true,1192811⟩,⟨true,1184253⟩⟩, ⟨⟨false,124619⟩,⟨false,125906⟩⟩,
        ⟨⟨true,13539⟩,⟨true,13089⟩⟩, ⟨⟨false,1272⟩,⟨false,1625⟩⟩, ⟨⟨true,361⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13168853631026⟩,⟨false,13181965347824⟩⟩,
        ⟨⟨true,1169922232349⟩,⟨true,1167665190191⟩⟩,
        ⟨⟨false,110154969044⟩,⟨false,110462686234⟩⟩,
        ⟨⟨true,10819507775⟩,⟨true,10780371673⟩⟩, ⟨⟨false,1080942827⟩,⟨false,1085765269⟩⟩,
        ⟨⟨true,110871073⟩,⟨true,110287058⟩⟩, ⟨⟨false,11401595⟩,⟨false,11471752⟩⟩,
        ⟨⟨true,1199493⟩,⟨true,1190906⟩⟩, ⟨⟨false,125325⟩,⟨false,126620⟩⟩,
        ⟨⟨true,13616⟩,⟨true,13166⟩⟩, ⟨⟨false,1279⟩,⟨false,1637⟩⟩, ⟨⟨true,363⟩,⟨true,18⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13347972276726⟩,⟨false,13361113418451⟩⟩, [
        ⟨⟨false,13292933158144⟩,⟨false,13306096168713⟩⟩,
        ⟨⟨true,1166174522281⟩,⟨true,1163909942381⟩⟩,
        ⟨⟨false,109632976482⟩,⟨false,109940161309⟩⟩,
        ⟨⟨true,10764525734⟩,⟨true,10725509127⟩⟩, ⟨⟨false,1075251782⟩,⟨false,1080056703⟩⟩,
        ⟨⟨true,110274030⟩,⟨true,109692327⟩⟩, ⟨⟨false,11338921⟩,⟨false,11408832⟩⟩,
        ⟨⟨true,1192843⟩,⟨true,1184237⟩⟩, ⟨⟨false,124603⟩,⟨false,125938⟩⟩,
        ⟨⟨true,13571⟩,⟨true,13073⟩⟩, ⟨⟨false,1256⟩,⟨false,1657⟩⟩, ⟨⟨true,393⟩,⟨true,1⟩⟩], [
        ⟨⟨false,13347972276726⟩,⟨false,13361113418451⟩⟩,
        ⟨⟨true,1171562164383⟩,⟨true,1169294847697⟩⟩,
        ⟨⟨false,110172854211⟩,⟨false,110480784345⟩⟩,
        ⟨⟨true,10819727707⟩,⟨true,10780587744⟩⟩, ⟨⟨false,1080945567⟩,⟨false,1085768111⟩⟩,
        ⟨⟨true,110871137⟩,⟨true,110287073⟩⟩, ⟨⟨false,11401579⟩,⟨false,11471784⟩⟩,
        ⟨⟨true,1199525⟩,⟨true,1190890⟩⟩, ⟨⟨false,125309⟩,⟨false,126652⟩⟩,
        ⟨⟨true,13648⟩,⟨true,13150⟩⟩, ⟨⟨false,1263⟩,⟨false,1669⟩⟩, ⟨⟨true,395⟩,⟨true,2⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13455422122304⟩,⟨false,13468579915408⟩⟩, [
        ⟨⟨false,13400380510467⟩,⟨false,13413560198214⟩⟩,
        ⟨⟨true,1165600497378⟩,⟨true,1163329947091⟩⟩,
        ⟨⟨false,109637901216⟩,⟨false,109945157793⟩⟩,
        ⟨⟨true,10764478201⟩,⟨true,10725460577⟩⟩, ⟨⟨false,1075252258⟩,⟨false,1080057234⟩⟩,
        ⟨⟨true,110274045⟩,⟨true,109692294⟩⟩, ⟨⟨false,11338905⟩,⟨false,11408864⟩⟩,
        ⟨⟨true,1192860⟩,⟨true,1184206⟩⟩, ⟨⟨false,124587⟩,⟨false,125970⟩⟩,
        ⟨⟨true,13588⟩,⟨true,13042⟩⟩, ⟨⟨false,1240⟩,⟨false,1689⟩⟩, ⟨⟨true,410⟩,⟨false,30⟩⟩], [
        ⟨⟨false,13455422122304⟩,⟨false,13468579915408⟩⟩,
        ⟨⟨true,1170988115349⟩,⟨true,1168714828499⟩⟩,
        ⟨⟨false,110177779195⟩,⟨false,110485781078⟩⟩,
        ⟨⟨true,10819680171⟩,⟨true,10780539190⟩⟩, ⟨⟨false,1080946043⟩,⟨false,1085768642⟩⟩,
        ⟨⟨true,110871152⟩,⟨true,110287040⟩⟩, ⟨⟨false,11401563⟩,⟨false,11471816⟩⟩,
        ⟨⟨true,1199542⟩,⟨true,1190859⟩⟩, ⟨⟨false,125293⟩,⟨false,126684⟩⟩,
        ⟨⟨true,13665⟩,⟨true,13119⟩⟩, ⟨⟨false,1247⟩,⟨false,1701⟩⟩, ⟨⟨true,412⟩,⟨false,29⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13519337749642⟩,⟨false,13532515559733⟩⟩, [
        ⟨⟨false,13464282832160⟩,⟨false,13477482604646⟩⟩,
        ⟨⟨true,1164327847439⟩,⟨true,1162053294946⟩⟩,
        ⟨⟨false,109664367128⟩,⟨false,109971772540⟩⟩,
        ⟨⟨true,10763905789⟩,⟨true,10724883365⟩⟩, ⟨⟨false,1075265055⟩,⟨false,1080070209⟩⟩,
        ⟨⟨true,110273773⟩,⟨true,109691970⟩⟩, ⟨⟨false,11338891⟩,⟨false,11408898⟩⟩,
        ⟨⟨true,1192876⟩,⟨true,1184174⟩⟩, ⟨⟨false,124571⟩,⟨false,126002⟩⟩,
        ⟨⟨true,13604⟩,⟨true,13010⟩⟩, ⟨⟨false,1224⟩,⟨false,1721⟩⟩, ⟨⟨true,426⟩,⟨false,62⟩⟩], [
        ⟨⟨false,13519337749642⟩,⟨false,13532515559733⟩⟩,
        ⟨⟨true,1169715177582⟩,⟨true,1167437889298⟩⟩,
        ⟨⟨false,110204251558⟩,⟨false,110512402265⟩⟩,
        ⟨⟨true,10819107609⟩,⟨true,10779961832⟩⟩, ⟨⟨false,1080958846⟩,⟨false,1085781622⟩⟩,
        ⟨⟨true,110870880⟩,⟨true,110286716⟩⟩, ⟨⟨false,11401549⟩,⟨false,11471850⟩⟩,
        ⟨⟨true,1199558⟩,⟨true,1190827⟩⟩, ⟨⟨false,125277⟩,⟨false,126716⟩⟩,
        ⟨⟨true,13681⟩,⟨true,13087⟩⟩, ⟨⟨false,1231⟩,⟨false,1733⟩⟩, ⟨⟨true,428⟩,⟨false,61⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13557041103771⟩,⟨false,13570236854177⟩⟩, [
        ⟨⟨false,13501963256586⟩,⟨false,13515181039076⟩⟩,
        ⟨⟨true,1163025364591⟩,⟨true,1160748012303⟩⟩,
        ⟨⟨false,109710054241⟩,⟨false,110017635481⟩⟩,
        ⟨⟨true,10762279967⟩,⟨true,10723248673⟩⟩, ⟨⟨false,1075323694⟩,⟨false,1080129306⟩⟩,
        ⟨⟨true,110271653⟩,⟨true,109689782⟩⟩, ⟨⟨false,11338947⟩,⟨false,11409003⟩⟩,
        ⟨⟨true,1192892⟩,⟨true,1184142⟩⟩, ⟨⟨false,124555⟩,⟨false,126034⟩⟩,
        ⟨⟨true,13620⟩,⟨true,12978⟩⟩, ⟨⟨false,1208⟩,⟨false,1753⟩⟩, ⟨⟨true,442⟩,⟨false,94⟩⟩], [
        ⟨⟨false,13557041103771⟩,⟨false,13570236854177⟩⟩,
        ⟨⟨true,1168411878814⟩,⟨true,1166131791783⟩⟩,
        ⟨⟨false,110249968113⟩,⟨false,110558294653⟩⟩,
        ⟨⟨true,10817480711⟩,⟨true,10778326061⟩⟩, ⟨⟨false,1081017526⟩,⟨false,1085840760⟩⟩,
        ⟨⟨true,110868757⟩,⟨true,110284527⟩⟩, ⟨⟨false,11401605⟩,⟨false,11471955⟩⟩,
        ⟨⟨true,1199574⟩,⟨true,1190795⟩⟩, ⟨⟨false,125261⟩,⟨false,126748⟩⟩,
        ⟨⟨true,13697⟩,⟨true,13055⟩⟩, ⟨⟨false,1215⟩,⟨false,1765⟩⟩, ⟨⟨true,444⟩,⟨false,93⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13579096993829⟩,⟨false,13592306924426⟩⟩, [
        ⟨⟨false,13523992099858⟩,⟨false,13537224117339⟩⟩,
        ⟨⟨true,1161939455919⟩,⟨true,1159660102705⟩⟩,
        ⟨⟨false,109763973919⟩,⟨false,110071725275⟩⟩,
        ⟨⟨true,10759583019⟩,⟨true,10720539824⟩⟩, ⟨⟨false,1075459544⟩,⟨false,1080265961⟩⟩,
        ⟨⟨true,110264784⟩,⟨true,109682817⟩⟩, ⟨⟨false,11339275⟩,⟨false,11409382⟩⟩,
        ⟨⟨true,1192898⟩,⟨true,1184100⟩⟩, ⟨⟨false,124539⟩,⟨false,126066⟩⟩,
        ⟨⟨true,13636⟩,⟨true,12946⟩⟩, ⟨⟨false,1192⟩,⟨false,1785⟩⟩, ⟨⟨true,458⟩,⟨false,126⟩⟩], [
        ⟨⟨false,13579096993829⟩,⟨false,13592306924426⟩⟩,
        ⟨⟨true,1167324617375⟩,⟨true,1165042530329⟩⟩,
        ⟨⟨false,110303955945⟩,⟨false,110612452633⟩⟩,
        ⟨⟨true,10814780307⟩,⟨true,10775613748⟩⟩, ⟨⟨false,1081153553⟩,⟨false,1085977592⟩⟩,
        ⟨⟨true,110861878⟩,⟨true,110277554⟩⟩, ⟨⟨false,11401933⟩,⟨false,11472334⟩⟩,
        ⟨⟨true,1199580⟩,⟨true,1190753⟩⟩, ⟨⟨false,125245⟩,⟨false,126780⟩⟩,
        ⟨⟨true,13713⟩,⟨true,13023⟩⟩, ⟨⟨false,1199⟩,⟨false,1797⟩⟩, ⟨⟨true,460⟩,⟨false,125⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13591892010561⟩,⟨false,13605112362167⟩⟩, [
        ⟨⟨false,13536760688438⟩,⟨false,13550003163366⟩⟩,
        ⟨⟨true,1161121002248⟩,⟨true,1158840192258⟩⟩,
        ⟨⟨false,109816663493⟩,⟨false,110124564540⟩⟩,
        ⟨⟨true,10756176143⟩,⟨true,10717119665⟩⟩, ⟨⟨false,1075680777⟩,⟨false,1080488316⟩⟩,
        ⟨⟨true,110250378⟩,⟨true,109668277⟩⟩, ⟨⟨false,11340194⟩,⟨false,11410359⟩⟩,
        ⟨⟨true,1192860⟩,⟨true,1184014⟩⟩, ⟨⟨false,124523⟩,⟨false,126098⟩⟩,
        ⟨⟨true,13652⟩,⟨true,12914⟩⟩, ⟨⟨false,1176⟩,⟨false,1817⟩⟩, ⟨⟨true,474⟩,⟨false,158⟩⟩], [
        ⟨⟨false,13591892010561⟩,⟨false,13605112362167⟩⟩,
        ⟨⟨true,1166504454837⟩,⟨true,1164220911618⟩⟩,
        ⟨⟨false,110356756493⟩,⟨false,110665402955⟩⟩,
        ⟨⟨true,10811366189⟩,⟨true,10772186340⟩⟩, ⟨⟨false,1081375262⟩,⟨false,1086200425⟩⟩,
        ⟨⟨true,110847440⟩,⟨true,110262984⟩⟩, ⟨⟨false,11402857⟩,⟨false,11473312⟩⟩,
        ⟨⟨true,1199542⟩,⟨true,1190666⟩⟩, ⟨⟨false,125229⟩,⟨false,126812⟩⟩,
        ⟨⟨true,13729⟩,⟨true,12991⟩⟩, ⟨⟨false,1183⟩,⟨false,1829⟩⟩, ⟨⟨true,476⟩,⟨false,157⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13599252874588⟩,⟨false,13612480516722⟩⟩, [
        ⟨⟨false,13544098523277⟩,⟨false,13557348309409⟩⟩,
        ⟨⟨true,1160541471728⟩,⟨true,1158259604163⟩⟩,
        ⟨⟨false,109862566282⟩,⟨false,110170591489⟩⟩,
        ⟨⟨true,10752529779⟩,⟨true,10713460067⟩⟩, ⟨⟨false,1075971269⟩,⟨false,1080780149⟩⟩,
        ⟨⟨true,110227189⟩,⟨true,109644917⟩⟩, ⟨⟨false,11342029⟩,⟨false,11412255⟩⟩,
        ⟨⟨true,1192734⟩,⟨true,1183840⟩⟩, ⟨⟨false,124509⟩,⟨false,126133⟩⟩,
        ⟨⟨true,13668⟩,⟨true,12882⟩⟩, ⟨⟨false,1160⟩,⟨false,1849⟩⟩, ⟨⟨true,490⟩,⟨false,190⟩⟩], [
        ⟨⟨false,13599252874588⟩,⟨false,13612480516722⟩⟩,
        ⟨⟨true,1165923094889⟩,⟨true,1163638494151⟩⟩,
        ⟨⟨false,110402805027⟩,⟨false,110711575787⟩⟩,
        ⟨⟨true,10807708178⟩,⟨true,10768515077⟩⟩, ⟨⟨false,1081666685⟩,⟨false,1086493194⟩⟩,
        ⟨⟨true,110824177⟩,⟨true,110239548⟩⟩, ⟨⟨false,11404700⟩,⟨false,11475213⟩⟩,
        ⟨⟨true,1199416⟩,⟨true,1190492⟩⟩, ⟨⟨false,125216⟩,⟨false,126847⟩⟩,
        ⟨⟨true,13745⟩,⟨true,12959⟩⟩, ⟨⟨false,1167⟩,⟨false,1861⟩⟩, ⟨⟨true,492⟩,⟨false,189⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13603452285752⟩,⟨false,13616684844901⟩⟩, [
        ⟨⟨false,13548279380713⟩,⟨false,13561534093359⟩⟩,
        ⟨⟨true,1160148751832⟩,⟨true,1157866130657⟩⟩,
        ⟨⟨false,109899532072⟩,⟨false,110207656300⟩⟩,
        ⟨⟨true,10749043126⟩,⟨true,10709961189⟩⟩, ⟨⟨false,1076300810⟩,⟨false,1081111142⟩⟩,
        ⟨⟨true,110195995⟩,⟨true,109613519⟩⟩, ⟨⟨false,11344968⟩,⟨false,11415260⟩⟩,
        ⟨⟨true,1192476⟩,⟨true,1183532⟩⟩, ⟨⟨false,124513⟩,⟨false,126185⟩⟩,
        ⟨⟨true,13684⟩,⟨true,12850⟩⟩, ⟨⟨false,1144⟩,⟨false,1881⟩⟩, ⟨⟨true,506⟩,⟨false,222⟩⟩], [
        ⟨⟨false,13603452285752⟩,⟨false,13616684844901⟩⟩,
        ⟨⟨true,1165528624920⟩,⟨true,1163243270121⟩⟩,
        ⟨⟨false,110439936230⟩,⟨false,110748806192⟩⟩,
        ⟨⟨true,10804205857⟩,⟨true,10765000504⟩⟩, ⟨⟨false,1081997713⟩,⟨false,1086825679⟩⟩,
        ⟨⟨true,110792842⟩,⟨true,110208007⟩⟩, ⟨⟨false,11407651⟩,⟨false,11478229⟩⟩,
        ⟨⟨true,1199157⟩,⟨true,1190183⟩⟩, ⟨⟨false,125220⟩,⟨false,126899⟩⟩,
        ⟨⟨true,13761⟩,⟨true,12927⟩⟩, ⟨⟨false,1151⟩,⟨false,1893⟩⟩, ⟨⟨true,508⟩,⟨false,221⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13605828139301⟩,⟨false,13619063919568⟩⟩, [
        ⟨⟨false,13550641129731⟩,⟨false,13563899066012⟩⟩,
        ⟨⟨true,1159891411742⟩,⟨true,1157608264897⟩⟩,
        ⟨⟨false,109927615907⟩,⟨false,110235816911⟩⟩,
        ⟨⟨true,10745973567⟩,⟨true,10706880979⟩⟩, ⟨⟨false,1076636823⟩,⟨false,1081448601⟩⟩,
        ⟨⟨true,110159176⟩,⟨true,109576470⟩⟩, ⟨⟨false,11348990⟩,⟨false,11419351⟩⟩,
        ⟨⟨true,1192055⟩,⟨true,1183061⟩⟩, ⟨⟨false,124537⟩,⟨false,126258⟩⟩,
        ⟨⟨true,13700⟩,⟨true,12818⟩⟩, ⟨⟨false,1128⟩,⟨false,1913⟩⟩, ⟨⟨true,522⟩,⟨false,254⟩⟩], [
        ⟨⟨false,13605828139301⟩,⟨false,13619063919568⟩⟩,
        ⟨⟨true,1165269743165⟩,⟨true,1162983861892⟩⟩,
        ⟨⟨false,110468188835⟩,⟨false,110777135784⟩⟩,
        ⟨⟨true,10801117795⟩,⟨true,10761901753⟩⟩, ⟨⟨false,1082335758⟩,⟨false,1087165177⟩⟩,
        ⟨⟨true,110755799⟩,⟨true,110170734⟩⟩, ⟨⟨false,11411695⟩,⟨false,11482347⟩⟩,
        ⟨⟨true,1198734⟩,⟨true,1189708⟩⟩, ⟨⟨false,125245⟩,⟨false,126972⟩⟩,
        ⟨⟨true,13777⟩,⟨true,12895⟩⟩, ⟨⟨false,1135⟩,⟨false,1925⟩⟩, ⟨⟨true,524⟩,⟨false,253⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,726463039781⟩,⟨false,736280107886⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,726463039781⟩,⟨false,736280107886⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z93B0
