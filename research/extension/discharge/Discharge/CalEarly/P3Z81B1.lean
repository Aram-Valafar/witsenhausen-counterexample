import Discharge.CalEarly.P3Z81D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z81B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z81D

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

private def midA : Iv := ⟨⟨false,22666534241396⟩,⟨false,22668572766186⟩⟩
private def halfA : Iv := ⟨⟨false,4014523924321⟩,⟨false,4014587192720⟩⟩
private def midB : Iv := ⟨⟨false,30726556697066⟩,⟨false,30727607593660⟩⟩
private def halfB : Iv := ⟨⟨false,4044447634756⟩,⟨false,4045498531350⟩⟩
private def midDiff : Iv := ⟨⟨true,8060022455673⟩,⟨true,8059034827473⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140229779816⟩,⟨true,4140173764283⟩⟩,
    ⟨⟨false,132039636316⟩,⟨false,132040561612⟩⟩, ⟨⟨false,1178929217⟩,⟨false,1179020082⟩⟩,
    ⟨⟨true,13614424⟩,⟨true,13614293⟩⟩, ⟨⟨true,1047040⟩,⟨true,1046946⟩⟩,
    ⟨⟨false,10900⟩,⟨false,10905⟩⟩, ⟨⟨false,1361⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140175434247⟩,⟨false,4140228145713⟩⟩,
    ⟨⟨false,128400460345⟩,⟨false,128436471686⟩⟩, ⟨⟨false,1392659530⟩,⟨false,1393329908⟩⟩,
    ⟨⟨true,11274751⟩,⟨true,11262109⟩⟩, ⟨⟨true,1191427⟩,⟨true,1190156⟩⟩,
    ⟨⟨false,4191⟩,⟨false,4215⟩⟩, ⟨⟨false,1735⟩,⟨false,1744⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1835682776139⟩,⟨false,1836287000563⟩⟩, [
        ⟨⟨false,1824151345601⟩,⟨false,1824761660351⟩⟩,
        ⟨⟨true,204718631678⟩,⟨true,204550153036⟩⟩,
        ⟨⟨false,22968644602⟩,⟨false,22999029312⟩⟩, ⟨⟨true,2587364757⟩,⟨true,2582632461⟩⟩,
        ⟨⟨false,290787448⟩,⟨false,291471455⟩⟩, ⟨⟨true,32878958⟩,⟨true,32784429⟩⟩,
        ⟨⟨false,3701090⟩,⟨false,3713793⟩⟩, ⟨⟨true,420048⟩,⟨true,418353⟩⟩,
        ⟨⟨false,47335⟩,⟨false,47584⟩⟩, ⟨⟨true,5416⟩,⟨true,5342⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1835682776139⟩,⟨false,1836287000563⟩⟩,
        ⟨⟨true,206015231356⟩,⟨true,205846776461⟩⟩,
        ⟨⟨false,23114637050⟩,⟨false,23145094991⟩⟩, ⟨⟨true,2603841595⟩,⟨true,2599092320⟩⟩,
        ⟨⟨false,292645651⟩,⟨false,293332578⟩⟩, ⟨⟨true,33089458⟩,⟨true,32994480⟩⟩,
        ⟨⟨false,3724866⟩,⟨false,3737630⟩⟩, ⟨⟨true,422752⟩,⟨true,421044⟩⟩,
        ⟨⟨false,47640⟩,⟨false,47893⟩⟩, ⟨⟨true,5451⟩,⟨true,5377⟩⟩,
        ⟨⟨false,587⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3171591883042⟩,⟨false,3172585039164⟩⟩, [
        ⟨⟨false,3153692674981⟩,⟨false,3154696297463⟩⟩,
        ⟨⟨true,334610567251⟩,⟨true,334330842504⟩⟩,
        ⟨⟨false,35660142670⟩,⟨false,35708699023⟩⟩, ⟨⟨true,3833250787⟩,⟨true,3826007113⟩⟩,
        ⟨⟨false,412817712⟩,⟨false,413821623⟩⟩, ⟨⟨true,44915513⟩,⟨true,44782120⟩⟩,
        ⟨⟨false,4882702⟩,⟨false,4900006⟩⟩, ⟨⟨true,537167⟩,⟨true,534908⟩⟩,
        ⟨⟨false,58834⟩,⟨false,59185⟩⟩, ⟨⟨true,6588⟩,⟨true,6457⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3171591883042⟩,⟨false,3172585039164⟩⟩,
        ⟨⟨true,336530955745⟩,⟨true,336251316080⟩⟩,
        ⟨⟨false,35867362992⟩,⟨false,35916023417⟩⟩, ⟨⟨true,3855754176⟩,⟨true,3848486789⟩⟩,
        ⟨⟨false,415268799⟩,⟨false,416276664⟩⟩, ⟨⟨true,45184643⟩,⟨true,45050664⟩⟩,
        ⟨⟨false,4912259⟩,⟨false,4929640⟩⟩, ⟨⟨true,540445⟩,⟨true,538174⟩⟩,
        ⟨⟨false,59198⟩,⟨false,59550⟩⟩, ⟨⟨true,6627⟩,⟨true,6499⟩⟩,
        ⟨⟨false,676⟩,⟨false,779⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4135731825001⟩,⟨false,4136969067279⟩⟩, [
        ⟨⟨false,4114502968183⟩,⟨false,4115753635614⟩⟩,
        ⟨⟨true,414451949202⟩,⟨true,414099093462⟩⟩,
        ⟨⟨false,42299572230⟩,⟨false,42358714693⟩⟩, ⟨⟨true,4388538663⟩,⟨true,4380026146⟩⟩,
        ⟨⟨false,459161727⟩,⟨false,460304899⟩⟩, ⟨⟨true,48816179⟩,⟨true,48668234⟩⟩,
        ⟨⟨false,5209326⟩,⟨false,5228132⟩⟩, ⟨⟨true,564845⟩,⟨true,562412⟩⟩,
        ⟨⟨false,61136⟩,⟨false,61546⟩⟩, ⟨⟨true,6812⟩,⟨true,6629⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4135731825001⟩,⟨false,4136969067279⟩⟩,
        ⟨⟨true,416650125028⟩,⟨true,416297407362⟩⟩,
        ⟨⟨false,42530034226⟩,⟨false,42589292955⟩⟩, ⟨⟨true,4412993423⟩,⟨true,4404454736⟩⟩,
        ⟨⟨false,461776628⟩,⟨false,462924083⟩⟩, ⟨⟨true,49099151⟩,⟨true,48950577⟩⟩,
        ⟨⟨false,5240048⟩,⟨false,5258934⟩⟩, ⟨⟨true,568223⟩,⟨true,565777⟩⟩,
        ⟨⟨false,61505⟩,⟨false,61921⟩⟩, ⟨⟨true,6852⟩,⟨true,6672⟩⟩,
        ⟨⟨false,668⟩,⟨false,820⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4825792257512⟩,⟨false,4827178028386⟩⟩, [
        ⟨⟨false,4802944309977⟩,⟨false,4804345383772⟩⟩,
        ⟨⟨true,461562402550⟩,⟨true,461161551548⟩⟩,
        ⟨⟨false,45529040105⟩,⟨false,45594146798⟩⟩, ⟨⟨true,4611575211⟩,⟨true,4602462162⟩⟩,
        ⟨⟨false,474538295⟩,⟨false,475736526⟩⟩, ⟨⟨true,49887702⟩,⟨true,49734944⟩⟩,
        ⟨⟨false,5283565⟩,⟨false,5302807⟩⟩, ⟨⟨true,570085⟩,⟨true,567577⟩⟩,
        ⟨⟨false,61477⟩,⟨false,61937⟩⟩, ⟨⟨true,6861⟩,⟨true,6630⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4825792257512⟩,⟨false,4827178028386⟩⟩,
        ⟨⟨true,463872063345⟩,⟨true,463471384097⟩⟩,
        ⟨⟨false,45767211216⟩,⟨false,45832438651⟩⟩, ⟨⟨true,4636565578⟩,⟨true,4627425561⟩⟩,
        ⟨⟨false,477190422⟩,⟨false,478393032⟩⟩, ⟨⟨true,50173282⟩,⟨true,50019884⟩⟩,
        ⟨⟨false,5314470⟩,⟨false,5333796⟩⟩, ⟨⟨true,573479⟩,⟨true,570955⟩⟩,
        ⟨⟨false,61846⟩,⟨false,62313⟩⟩, ⟨⟨true,6901⟩,⟨true,6673⟩⟩,
        ⟨⟨false,652⟩,⟨false,852⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5315591447862⟩,⟨false,5317064090659⟩⟩, [
        ⟨⟨false,5292033866298⟩,⟨false,5293522915032⟩⟩,
        ⟨⟨true,487824082108⟩,⟨true,487391713842⟩⟩,
        ⟨⟨false,46944551941⟩,⟨false,47012861247⟩⟩, ⟨⟨true,4688684758⟩,⟨true,4679313235⟩⟩,
        ⟨⟨false,478735083⟩,⟨false,479952250⟩⟩, ⟨⟨true,50119500⟩,⟨true,49965397⟩⟩,
        ⟨⟨false,5296272⟩,⟨false,5315636⟩⟩, ⟨⟨true,570819⟩,⟨true,568259⟩⟩,
        ⟨⟨false,61492⟩,⟨false,62000⟩⟩, ⟨⟨true,6893⟩,⟨true,6614⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5315591447862⟩,⟨false,5317064090659⟩⟩,
        ⟨⟨true,490172253417⟩,⟨true,489740073919⟩⟩,
        ⟨⟨false,47184827027⟩,⟨false,47253258565⟩⟩, ⟨⟨true,4713790889⟩,⟨true,4704392172⟩⟩,
        ⟨⟨false,481393591⟩,⟨false,482615152⟩⟩, ⟨⟨true,50405435⟩,⟨true,50250691⟩⟩,
        ⟨⟨false,5327196⟩,⟨false,5346644⟩⟩, ⟨⟨true,574215⟩,⟨true,571637⟩⟩,
        ⟨⟨false,61861⟩,⟨false,62376⟩⟩, ⟨⟨true,6933⟩,⟨true,6657⟩⟩,
        ⟨⟨false,636⟩,⟨false,884⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5660364159655⟩,⟨false,5661884909218⟩⟩, [
        ⟨⟨false,5636542928113⟩,⟨false,5638080664595⟩⟩,
        ⟨⟨true,501222614254⟩,⟨true,500769475390⟩⟩,
        ⟨⟨false,47470264018⟩,⟨false,47540166168⟩⟩, ⟨⟨true,4709675314⟩,⟨true,4700208204⟩⟩,
        ⟨⟨false,479574466⟩,⟨false,480796852⟩⟩, ⟨⟨true,50153839⟩,⟨true,49999437⟩⟩,
        ⟨⟨false,5297643⟩,⟨false,5317067⟩⟩, ⟨⟨true,570902⟩,⟨true,568292⟩⟩,
        ⟨⟨false,61476⟩,⟨false,62032⟩⟩, ⟨⟨true,6925⟩,⟨true,6598⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5660364159655⟩,⟨false,5661884909218⟩⟩,
        ⟨⟨true,503581257933⟩,⟨true,503128314369⟩⟩,
        ⟨⟨false,47710960060⟩,⟨false,47780984867⟩⟩, ⟨⟨true,4734798570⟩,⟨true,4725304220⟩⟩,
        ⟨⟨false,482233671⟩,⟨false,483460455⟩⟩, ⟨⟨true,50439804⟩,⟨true,50284761⟩⟩,
        ⟨⟨false,5328570⟩,⟨false,5348076⟩⟩, ⟨⟨true,574298⟩,⟨true,571670⟩⟩,
        ⟨⟨false,61845⟩,⟨false,62408⟩⟩, ⟨⟨true,6965⟩,⟨true,6641⟩⟩,
        ⟨⟨false,620⟩,⟨false,916⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5901039498035⟩,⟨false,5902584735901⟩⟩, [
        ⟨⟨false,5877146676920⟩,⟨false,5878709153294⟩⟩,
        ⟨⟨true,507002146245⟩,⟨true,506535227788⟩⟩,
        ⟨⟨false,47612826105⟩,⟨false,47683411784⟩⟩, ⟨⟨true,4713326279⟩,⟨true,4703832622⟩⟩,
        ⟨⟨false,479668842⟩,⟨false,480892204⟩⟩, ⟨⟨true,50156402⟩,⟨true,50001926⟩⟩,
        ⟨⟨false,5297686⟩,⟨false,5317159⟩⟩, ⟨⟨true,570934⟩,⟨true,568276⟩⟩,
        ⟨⟨false,61460⟩,⟨false,62064⟩⟩, ⟨⟨true,6957⟩,⟨true,6582⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5901039498035⟩,⟨false,5902584735901⟩⟩,
        ⟨⟨true,509362608325⟩,⟨true,508895886668⟩⟩,
        ⟨⟨false,47853569540⟩,⟨false,47924277970⟩⟩, ⟨⟨true,4738450802⟩,⟨true,4728929894⟩⟩,
        ⟨⟨false,482328081⟩,⟨false,483555840⟩⟩, ⟨⟨true,50442367⟩,⟨true,50287251⟩⟩,
        ⟨⟨false,5328613⟩,⟨false,5348168⟩⟩, ⟨⟨true,574330⟩,⟨true,571654⟩⟩,
        ⟨⟨false,61829⟩,⟨false,62440⟩⟩, ⟨⟨true,6997⟩,⟨true,6625⟩⟩,
        ⟨⟨false,604⟩,⟨false,948⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6067654530075⟩,⟨false,6069210433260⟩⟩, [
        ⟨⟨false,6043753306793⟩,⟨false,6045326508099⟩⟩,
        ⟨⟨true,508515499180⟩,⟨true,508039352738⟩⟩,
        ⟨⟨false,47629474321⟩,⟨false,47700251722⟩⟩, ⟨⟨true,4713533743⟩,⟨true,4704036564⟩⟩,
        ⟨⟨false,479671471⟩,⟨false,480894931⟩⟩, ⟨⟨true,50156466⟩,⟨true,50001941⟩⟩,
        ⟨⟨false,5297670⟩,⟨false,5317191⟩⟩, ⟨⟨true,570966⟩,⟨true,568260⟩⟩,
        ⟨⟨false,61444⟩,⟨false,62096⟩⟩, ⟨⟨true,6989⟩,⟨true,6566⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6067654530075⟩,⟨false,6069210433260⟩⟩,
        ⟨⟨true,510876064104⟩,⟨true,510400114481⟩⟩,
        ⟨⟨false,47870219091⟩,⟨false,47941119250⟩⟩, ⟨⟨true,4738658281⟩,⟨true,4729133855⟩⟩,
        ⟨⟨false,482330710⟩,⟨false,483558567⟩⟩, ⟨⟨true,50442431⟩,⟨true,50287266⟩⟩,
        ⟨⟨false,5328597⟩,⟨false,5348200⟩⟩, ⟨⟨true,574362⟩,⟨true,571638⟩⟩,
        ⟨⟨false,61813⟩,⟨false,62472⟩⟩, ⟨⟨true,7029⟩,⟨true,6609⟩⟩,
        ⟨⟨false,588⟩,⟨false,980⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6182040444932⟩,⟨false,6183603627869⟩⟩, [
        ⟨⟨false,6158136116419⟩,⟨false,6159716627140⟩⟩,
        ⟨⟨true,507838290199⟩,⟨true,507355880793⟩⟩,
        ⟨⟨false,47635613150⟩,⟨false,47706474190⟩⟩, ⟨⟨true,4713470992⟩,⟨true,4703972551⟩⟩,
        ⟨⟨false,479672140⟩,⟨false,480895662⟩⟩, ⟨⟨true,50156479⟩,⟨true,50001906⟩⟩,
        ⟨⟨false,5297654⟩,⟨false,5317223⟩⟩, ⟨⟨true,570983⟩,⟨true,568229⟩⟩,
        ⟨⟨false,61428⟩,⟨false,62128⟩⟩, ⟨⟨true,7006⟩,⟨true,6535⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6182040444932⟩,⟨false,6183603627869⟩⟩,
        ⟨⟨true,510198823289⟩,⟨true,509716610987⟩⟩,
        ⟨⟨false,47876358270⟩,⟨false,47947342068⟩⟩, ⟨⟨true,4738595524⟩,⟨true,4729069838⟩⟩,
        ⟨⟨false,482331379⟩,⟨false,483559298⟩⟩, ⟨⟨true,50442444⟩,⟨true,50287231⟩⟩,
        ⟨⟨false,5328581⟩,⟨false,5348232⟩⟩, ⟨⟨true,574379⟩,⟨true,571607⟩⟩,
        ⟨⟨false,61797⟩,⟨false,62504⟩⟩, ⟨⟨true,7046⟩,⟨true,6578⟩⟩,
        ⟨⟨false,572⟩,⟨false,1012⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6259916793842⟩,⟨false,6261488214146⟩⟩, [
        ⟨⟨false,6235994491313⟩,⟨false,6237583322048⟩⟩,
        ⟨⟨true,506203951356⟩,⟨true,505717228545⟩⟩,
        ⟨⟨false,47671387559⟩,⟨false,47742420960⟩⟩, ⟨⟨true,4712657825⟩,⟨true,4703153381⟩⟩,
        ⟨⟨false,479691234⟩,⟨false,480914969⟩⟩, ⟨⟨true,50156039⟩,⟨true,50001416⟩⟩,
        ⟨⟨false,5297644⟩,⟨false,5317261⟩⟩, ⟨⟨true,570999⟩,⟨true,568197⟩⟩,
        ⟨⟨false,61412⟩,⟨false,62160⟩⟩, ⟨⟨true,7022⟩,⟨true,6503⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6259916793842⟩,⟨false,6261488214146⟩⟩,
        ⟨⟨true,508564075763⟩,⟨true,508077551139⟩⟩,
        ⟨⟨false,47912142281⟩,⟨false,47983298437⟩⟩, ⟨⟨true,4737782125⟩,⟨true,4728250436⟩⟩,
        ⟨⟨false,482350477⟩,⟨false,483578611⟩⟩, ⟨⟨true,50442004⟩,⟨true,50286740⟩⟩,
        ⟨⟨false,5328571⟩,⟨false,5348270⟩⟩, ⟨⟨true,574395⟩,⟨true,571575⟩⟩,
        ⟨⟨false,61781⟩,⟨false,62536⟩⟩, ⟨⟨true,7062⟩,⟨true,6546⟩⟩,
        ⟨⟨false,556⟩,⟨false,1044⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6312497018630⟩,⟨false,6314076232314⟩⟩, [
        ⟨⟨false,6288539813400⟩,⟨false,6290136533508⟩⟩,
        ⟨⟨true,504305587236⟩,⟨true,503815857779⟩⟩,
        ⟨⟨false,47740969385⟩,⟨false,47812209099⟩⟩, ⟨⟨true,4710071350⟩,⟨true,4700555654⟩⟩,
        ⟨⟨false,479788656⟩,⟨false,481013000⟩⟩, ⟨⟨true,50152344⟩,⟨true,49997647⟩⟩,
        ⟨⟨false,5297764⟩,⟨false,5317430⟩⟩, ⟨⟨true,571015⟩,⟨true,568165⟩⟩,
        ⟨⟨false,61396⟩,⟨false,62192⟩⟩, ⟨⟨true,7038⟩,⟨true,6471⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6312497018630⟩,⟨false,6314076232314⟩⟩,
        ⟨⟨true,506664414253⟩,⟨true,506174884737⟩⟩,
        ⟨⟨false,47981772995⟩,⟨false,48053135452⟩⟩, ⟨⟨true,4735193786⟩,⟨true,4725650841⟩⟩,
        ⟨⟨false,482447970⟩,⟨false,483676714⟩⟩, ⟨⟨true,50438307⟩,⟨true,50282969⟩⟩,
        ⟨⟨false,5328691⟩,⟨false,5348439⟩⟩, ⟨⟨true,574411⟩,⟨true,571543⟩⟩,
        ⟨⟨false,61765⟩,⟨false,62568⟩⟩, ⟨⟨true,7078⟩,⟨true,6514⟩⟩,
        ⟨⟨false,540⟩,⟨false,1076⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6347703540137⟩,⟨false,6349289477352⟩⟩, [
        ⟨⟨false,6323699552202⟩,⟨false,6325303084447⟩⟩,
        ⟨⟨true,502500811857⟩,⟨true,502008964724⟩⟩,
        ⟨⟨false,47834280341⟩,⟨false,47905724043⟩⟩, ⟨⟨true,4705212159⟩,⟨true,4695681196⟩⟩,
        ⟨⟨false,480043465⟩,⟨false,481268894⟩⟩, ⟨⟨true,50138912⟩,⟨true,49984099⟩⟩,
        ⟨⟨false,5298458⟩,⟨false,5318175⟩⟩, ⟨⟨true,571000⟩,⟨true,568102⟩⟩,
        ⟨⟨false,61380⟩,⟨false,62224⟩⟩, ⟨⟨true,7054⟩,⟨true,6439⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6347703540137⟩,⟨false,6349289477352⟩⟩,
        ⟨⟨true,504857202758⟩,⟨true,504365557606⟩⟩,
        ⟨⟨false,48075211716⟩,⟨false,48146778161⟩⟩, ⟨⟨true,4730327850⟩,⟨true,4720769633⟩⟩,
        ⟨⟨false,482703138⟩,⟨false,483932967⟩⟩, ⟨⟨true,50424855⟩,⟨true,50269403⟩⟩,
        ⟨⟨false,5329385⟩,⟨false,5349184⟩⟩, ⟨⟨true,574396⟩,⟨true,571480⟩⟩,
        ⟨⟨false,61749⟩,⟨false,62600⟩⟩, ⟨⟨true,7094⟩,⟨true,6482⟩⟩,
        ⟨⟨false,524⟩,⟨false,1108⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6371081554412⟩,⟨false,6372672963028⟩⟩, [
        ⟨⟨false,6347025473194⟩,⟨false,6348634549372⟩⟩,
        ⟨⟨true,500947345162⟩,⟨true,500453994696⟩⟩,
        ⟨⟨false,47938184679⟩,⟨false,48009811779⟩⟩, ⟨⟨true,4698232254⟩,⟨true,4688683638⟩⟩,
        ⟨⟨false,480514349⟩,⟨false,481741353⟩⟩, ⟨⟨true,50107030⟩,⟨true,49952044⟩⟩,
        ⟨⟨false,5300604⟩,⟨false,5320382⟩⟩, ⟨⟨true,570877⟩,⟨true,567930⟩⟩,
        ⟨⟨false,61366⟩,⟨false,62258⟩⟩, ⟨⟨true,7070⟩,⟨true,6407⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6371081554412⟩,⟨false,6372672963028⟩⟩,
        ⟨⟨true,503300236729⟩,⟨true,502807090188⟩⟩,
        ⟨⟨false,48179352141⟩,⟨false,48251102027⟩⟩, ⟨⟨true,4723331949⟩,⟨true,4713756069⟩⟩,
        ⟨⟨false,483175109⟩,⟨false,484406518⟩⟩, ⟨⟨true,50392899⟩,⟨true,50237271⟩⟩,
        ⟨⟨false,5331536⟩,⟨false,5351395⟩⟩, ⟨⟨true,574273⟩,⟨true,571306⟩⟩,
        ⟨⟨false,61735⟩,⟨false,62634⟩⟩, ⟨⟨true,7110⟩,⟨true,6450⟩⟩,
        ⟨⟨false,508⟩,⟨false,1140⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6386476421459⟩,⟨false,6388072100891⟩⟩, [
        ⟨⟨false,6362368543481⟩,⟨false,6363981945144⟩⟩,
        ⟨⟨true,499690291762⟩,⟨true,499195858327⟩⟩,
        ⟨⟨false,48041469267⟩,⟨false,48113252361⟩⟩, ⟨⟨true,4689721363⟩,⟨true,4680154493⟩⟩,
        ⟨⟨false,481217682⟩,⟨false,482446651⟩⟩, ⟨⟨true,50048761⟩,⟨true,49893532⟩⟩,
        ⟨⟨false,5305422⟩,⟨false,5325272⟩⟩, ⟨⟨true,570498⟩,⟨true,567501⟩⟩,
        ⟨⟨false,61376⟩,⟨false,62316⟩⟩, ⟨⟨true,7086⟩,⟨true,6375⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6386476421459⟩,⟨false,6388072100891⟩⟩,
        ⟨⟨true,502038915108⟩,⟨true,501544687414⟩⟩,
        ⟨⟨false,48282989454⟩,⟨false,48354895415⟩⟩, ⟨⟨true,4714791826⟩,⟨true,4705197668⟩⟩,
        ⟨⟨false,483880870⟩,⟨false,485114247⟩⟩, ⟨⟨true,50334429⟩,⟨true,50178559⟩⟩,
        ⟨⟨false,5336375⟩,⟨false,5356299⟩⟩, ⟨⟨true,573892⟩,⟨true,570874⟩⟩,
        ⟨⟨false,61745⟩,⟨false,62692⟩⟩, ⟨⟨true,7126⟩,⟨true,6418⟩⟩,
        ⟨⟨false,492⟩,⟨false,1172⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6396530171562⟩,⟨false,6398129079332⟩⟩, [
        ⟨⟨false,6372374642906⟩,⟨false,6373991311438⟩⟩,
        ⟨⟨true,498716459310⟩,⟨true,498221232632⟩⟩,
        ⟨⟨false,48136440298⟩,⟨false,48208351300⟩⟩, ⟨⟨true,4680440398⟩,⟨true,4670855975⟩⟩,
        ⟨⟨false,482126532⟩,⟨false,483357713⟩⟩, ⟨⟨true,49959598⟩,⟨true,49804064⟩⟩,
        ⟨⟨false,5314168⟩,⟨false,5334096⟩⟩, ⟨⟨true,569658⟩,⟨true,566607⟩⟩,
        ⟨⟨false,61437⟩,⟨false,62425⟩⟩, ⟨⟨true,7102⟩,⟨true,6343⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6396530171562⟩,⟨false,6398129079332⟩⟩,
        ⟨⟨true,501060425930⟩,⟨true,500565406347⟩⟩,
        ⟨⟨false,48378416498⟩,⟨false,48450450494⟩⟩, ⟨⟨true,4705466114⟩,⟨true,4695854366⟩⟩,
        ⟨⟨false,484794118⟩,⟨false,486029715⟩⟩, ⟨⟨true,50244833⟩,⟨true,50088655⟩⟩,
        ⟨⟨false,5345163⟩,⟨false,5365167⟩⟩, ⟨⟨true,573046⟩,⟨true,569977⟩⟩,
        ⟨⟨false,61806⟩,⟨false,62801⟩⟩, ⟨⟨true,7142⟩,⟨true,6386⟩⟩,
        ⟨⟨false,476⟩,⟨false,1204⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6403041416748⟩,⟨false,6404642701838⟩⟩, [
        ⟨⟨false,6378844507450⟩,⟨false,6380463578783⟩⟩,
        ⟨⟨true,497986784589⟩,⟨true,497490979306⟩⟩,
        ⟨⟨false,48218860129⟩,⟨false,48290873160⟩⟩, ⟨⟨true,4671116415⟩,⟨true,4661516002⟩⟩,
        ⟨⟨false,483182962⟩,⟨false,484416482⟩⟩, ⟨⟨true,49839732⟩,⟨true,49683840⟩⟩,
        ⟨⟨false,5327769⟩,⟨false,5347789⟩⟩, ⟨⟨true,568132⟩,⟨true,565025⟩⟩,
        ⟨⟨false,61591⟩,⟨false,62627⟩⟩, ⟨⟨true,7106⟩,⟨true,6299⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6403041416748⟩,⟨false,6404642701838⟩⟩,
        ⟨⟨true,500326069780⟩,⟨true,499830472396⟩⟩,
        ⟨⟨false,48461366753⟩,⟨false,48533502947⟩⟩, ⟨⟨true,4696081939⟩,⟨true,4686454151⟩⟩,
        ⟨⟨false,485857388⟩,⟨false,487095333⟩⟩, ⟨⟨true,50124190⟩,⟨true,49967650⟩⟩,
        ⟨⟨false,5358853⟩,⟨false,5378947⟩⟩, ⟨⟨true,571509⟩,⟨true,568388⟩⟩,
        ⟨⟨false,61960⟩,⟨false,63003⟩⟩, ⟨⟨true,7146⟩,⟨true,6342⟩⟩,
        ⟨⟨false,460⟩,⟨false,1236⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5157074563454⟩,⟨false,5163285116119⟩⟩, [
        ⟨⟨false,5126453867766⟩,⟨false,5132669314951⟩⟩,
        ⟨⟨true,559797762189⟩,⟨true,558691190729⟩⟩,
        ⟨⟨false,60969414252⟩,⟨false,61137658349⟩⟩, ⟨⟨true,6686062644⟩,⟨true,6662417348⟩⟩,
        ⟨⟨false,728995070⟩,⟨false,732165832⟩⟩, ⟨⟨true,80282059⟩,⟨true,79869827⟩⟩,
        ⟨⟨false,8761881⟩,⟨false,8814345⟩⟩, ⟨⟨true,968992⟩,⟨true,962396⟩⟩,
        ⟨⟨false,105826⟩,⟨false,106676⟩⟩, ⟨⟨true,11777⟩,⟨true,11631⟩⟩,
        ⟨⟨false,1257⟩,⟨false,1325⟩⟩, ⟨⟨true,168⟩,⟨true,116⟩⟩], [
        ⟨⟨false,5157074563454⟩,⟨false,5163285116119⟩⟩,
        ⟨⟨true,563145957974⟩,⟨true,562037285073⟩⟩,
        ⟨⟨false,61335543378⟩,⟨false,61504309748⟩⟩, ⟨⟨true,6726266316⟩,⟨true,6702531339⟩⟩,
        ⟨⟨false,733395693⟩,⟨false,736579912⟩⟩, ⟨⟨true,80767310⟩,⟨true,80353203⟩⟩,
        ⟨⟨false,8815042⟩,⟨false,8867757⟩⟩, ⟨⟨true,974882⟩,⟨true,968248⟩⟩,
        ⟨⟨false,106472⟩,⟨false,107321⟩⟩, ⟨⟨true,11848⟩,⟨true,11704⟩⟩,
        ⟨⟨false,1266⟩,⟨false,1331⟩⟩, ⟨⟨true,168⟩,⟨true,117⟩⟩, ⟨⟨true,11⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8430776995168⟩,⟨false,8440443339299⟩⟩, [
        ⟨⟨false,8385379833443⟩,⟨false,8395057199842⟩⟩,
        ⟨⟨true,869849357242⟩,⟨true,868155124949⟩⟩,
        ⟨⟨false,90408561708⟩,⟨false,90657746425⟩⟩, ⟨⟨true,9501702515⟩,⟨true,9467918606⟩⟩,
        ⟨⟨false,996822270⟩,⟨false,1001196229⟩⟩, ⟨⟨true,106032118⟩,⟨true,105481931⟩⟩,
        ⟨⟨false,11215268⟩,⟨false,11283204⟩⟩, ⟨⟨true,1206110⟩,⟨true,1197779⟩⟩,
        ⟨⟨false,128431⟩,⟨false,129500⟩⟩, ⟨⟨true,13999⟩,⟨true,13783⟩⟩,
        ⟨⟨false,1442⟩,⟨false,1562⟩⟩, ⟨⟨true,214⟩,⟨true,111⟩⟩], [
        ⟨⟨false,8430776995168⟩,⟨false,8440443339299⟩⟩,
        ⟨⟨true,874606366951⟩,⟨true,872909402083⟩⟩,
        ⟨⟨false,90909124030⟩,⟨false,91159009113⟩⟩, ⟨⟨true,9554790507⟩,⟨true,9520888441⟩⟩,
        ⟨⟨false,1002454374⟩,⟨false,1006845632⟩⟩, ⟨⟨true,106636007⟩,⟨true,106083466⟩⟩,
        ⟨⟨false,11279788⟩,⟨false,11348027⟩⟩, ⟨⟨true,1213099⟩,⟨true,1204726⟩⟩,
        ⟨⟨false,129182⟩,⟨false,130254⟩⟩, ⟨⟨true,14081⟩,⟨true,13870⟩⟩,
        ⟨⟨false,1452⟩,⟨false,1568⟩⟩, ⟨⟨true,214⟩,⟨true,112⟩⟩, ⟨⟨true,27⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10491425405668⟩,⟨false,10502960828699⟩⟩, [
        ⟨⟨false,10439274866806⟩,⟨false,10450826103654⟩⟩,
        ⟨⟨true,1036221774854⟩,⟨true,1034221366226⟩⟩,
        ⟨⟨false,103869381667⟩,⟨false,104156170034⟩⟩,
        ⟨⟨true,10599601508⟩,⟨true,10561702583⟩⟩, ⟨⟨false,1085914839⟩,⟨false,1090711996⟩⟩,
        ⟨⟨true,113348107⟩,⟨true,112756010⟩⟩, ⟨⟨false,11810528⟩,⟨false,11882536⟩⟩,
        ⟨⟨true,1255335⟩,⟨true,1246585⟩⟩, ⟨⟨false,132421⟩,⟨false,133572⟩⟩,
        ⟨⟨true,14356⟩,⟨true,14089⟩⟩, ⟨⟨false,1443⟩,⟨false,1615⟩⟩, ⟨⟨true,246⟩,⟨true,95⟩⟩], [
        ⟨⟨false,10491425405668⟩,⟨false,10502960828699⟩⟩,
        ⟨⟨true,1041527688281⟩,⟨true,1039524405282⟩⟩,
        ⟨⟨false,104414642902⟩,⟨false,104702187267⟩⟩,
        ⟨⟨true,10656347246⟩,⟨true,10618321954⟩⟩, ⟨⟨false,1091845605⟩,⟨false,1096661039⟩⟩,
        ⟨⟨true,113976595⟩,⟨true,113382044⟩⟩, ⟨⟨false,11877062⟩,⟨false,11949382⟩⟩,
        ⟨⟨true,1262489⟩,⟨true,1253700⟩⟩, ⟨⟨false,133187⟩,⟨false,134339⟩⟩,
        ⟨⟨true,14438⟩,⟨true,14177⟩⟩, ⟨⟨false,1453⟩,⟨false,1621⟩⟩, ⟨⟨true,246⟩,⟨true,96⟩⟩,
        ⟨⟨true,43⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11777592819025⟩,⟨false,11790103820424⟩⟩, [
        ⟨⟨false,11722570748072⟩,⟨false,11735100650152⟩⟩,
        ⟨⟨true,1121933965638⟩,⟨true,1119776593774⟩⟩,
        ⟨⟨false,109594466660⟩,⟨false,109898046334⟩⟩,
        ⟨⟨true,10985663607⟩,⟨true,10946204420⟩⟩, ⟨⟨false,1111830094⟩,⟨false,1116762285⟩⟩,
        ⟨⟨true,115112026⟩,⟨true,114508697⟩⟩, ⟨⟨false,11929444⟩,⟨false,12002391⟩⟩,
        ⟨⟨true,1263522⟩,⟨true,1254661⟩⟩, ⟨⟨false,132951⟩,⟨false,134153⟩⟩,
        ⟨⟨true,14418⟩,⟨true,14102⟩⟩, ⟨⟨false,1427⟩,⟨false,1647⟩⟩, ⟨⟨true,278⟩,⟨true,79⟩⟩], [
        ⟨⟨false,11777592819025⟩,⟨false,11790103820424⟩⟩,
        ⟨⟨true,1127432744606⟩,⟨true,1125272488517⟩⟩,
        ⟨⟨false,110152726363⟩,⟨false,110457077672⟩⟩,
        ⟨⟨true,11043290554⟩,⟨true,11003702912⟩⟩, ⟨⟨false,1117820515⟩,⟨false,1122771197⟩⟩,
        ⟨⟨true,115744594⟩,⟨true,115138790⟩⟩, ⟨⟨false,11996257⟩,⟨false,12069516⟩⟩,
        ⟨⟨true,1270695⟩,⟨true,1261796⟩⟩, ⟨⟨false,133717⟩,⟨false,134925⟩⟩,
        ⟨⟨true,14501⟩,⟨true,14190⟩⟩, ⟨⟨false,1437⟩,⟨false,1653⟩⟩, ⟨⟨true,278⟩,⟨true,80⟩⟩,
        ⟨⟨true,59⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12573605544608⟩,⟨false,12586602166483⟩⟩, [
        ⟨⟨false,12517482029455⟩,⟨false,12530499264627⟩⟩,
        ⟨⟨true,1163667749722⟩,⟨true,1161431082478⟩⟩,
        ⟨⟨false,111790534233⟩,⟨false,112101216630⟩⟩,
        ⟨⟨true,11102662859⟩,⟨true,11062667283⟩⟩, ⟨⟨false,1118041489⟩,⟨false,1123011095⟩⟩,
        ⟨⟨true,115447609⟩,⟨true,114841757⟩⟩, ⟨⟨false,11947381⟩,⟨false,12020520⟩⟩,
        ⟨⟨true,1264529⟩,⟨true,1255608⟩⟩, ⟨⟨false,132979⟩,⟨false,134231⟩⟩,
        ⟨⟨true,14450⟩,⟨true,14086⟩⟩, ⟨⟨false,1411⟩,⟨false,1679⟩⟩, ⟨⟨true,310⟩,⟨true,63⟩⟩], [
        ⟨⟨false,12573605544608⟩,⟨false,12586602166483⟩⟩,
        ⟨⟨true,1169224930740⟩,⟨true,1166985389608⟩⟩,
        ⟨⟨false,112351909301⟩,⟨false,112663367196⟩⟩,
        ⟨⟨true,11160457311⟩,⟨true,11120332836⟩⟩, ⟨⟨false,1124040918⟩,⟨false,1129029046⟩⟩,
        ⟨⟨true,116080669⟩,⟨true,115472338⟩⟩, ⟨⟨false,12014220⟩,⟨false,12087674⟩⟩,
        ⟨⟨true,1271702⟩,⟨true,1262745⟩⟩, ⟨⟨false,133745⟩,⟨false,135003⟩⟩,
        ⟨⟨true,14533⟩,⟨true,14174⟩⟩, ⟨⟨false,1421⟩,⟨false,1685⟩⟩, ⟨⟨true,310⟩,⟨true,64⟩⟩,
        ⟨⟨true,75⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13062113255794⟩,⟨false,13075335414582⟩⟩, [
        ⟨⟨false,13005630928184⟩,⟨false,13018874514137⟩⟩,
        ⟨⟨true,1182283407325⟩,⟨true,1180007007581⟩⟩,
        ⟨⟨false,112505683023⟩,⟨false,112819141164⟩⟩,
        ⟨⟨true,11130658421⟩,⟨true,11090504383⟩⟩, ⟨⟨false,1119136254⟩,⟨false,1124114181⟩⟩,
        ⟨⟨true,115491507⟩,⟨true,114885208⟩⟩, ⟨⟨false,11949102⟩,⟨false,12022303⟩⟩,
        ⟨⟨true,1264623⟩,⟨true,1255654⟩⟩, ⟨⟨false,132963⟩,⟨false,134263⟩⟩,
        ⟨⟨true,14482⟩,⟨true,14070⟩⟩, ⟨⟨false,1395⟩,⟨false,1711⟩⟩, ⟨⟨true,342⟩,⟨true,47⟩⟩], [
        ⟨⟨false,13062113255794⟩,⟨false,13075335414582⟩⟩,
        ⟨⟨true,1187854548916⟩,⟨true,1185575281307⟩⟩,
        ⟨⟨false,113067607369⟩,⟨false,113381841813⟩⟩,
        ⟨⟨true,11188474758⟩,⟨true,11148191744⟩⟩, ⟨⟨false,1125136557⟩,⟨false,1130133012⟩⟩,
        ⟨⟨true,116124603⟩,⟨true,115515825⟩⟩, ⟨⟨false,12015941⟩,⟨false,12089460⟩⟩,
        ⟨⟨true,1271796⟩,⟨true,1262791⟩⟩, ⟨⟨false,133729⟩,⟨false,135035⟩⟩,
        ⟨⟨true,14565⟩,⟨true,14158⟩⟩, ⟨⟨false,1405⟩,⟨false,1717⟩⟩, ⟨⟨true,342⟩,⟨true,48⟩⟩,
        ⟨⟨true,91⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13359383705023⟩,⟨false,13372699020515⟩⟩, [
        ⟨⟨false,13302815491012⟩,⟨false,13316152541364⟩⟩,
        ⟨⟨true,1189324624591⟩,⟨true,1187028235295⟩⟩,
        ⟨⟨false,112676650471⟩,⟨false,112991049073⟩⟩,
        ⟨⟨true,11134969596⟩,⟨true,11094780135⟩⟩, ⟨⟨false,1119245663⟩,⟨false,1124224846⟩⟩,
        ⟨⟨true,115494424⟩,⟨true,114888045⟩⟩, ⟨⟨false,11949156⟩,⟨false,12022405⟩⟩,
        ⟨⟨true,1264655⟩,⟨true,1255638⟩⟩, ⟨⟨false,132947⟩,⟨false,134295⟩⟩,
        ⟨⟨true,14514⟩,⟨true,14054⟩⟩, ⟨⟨false,1379⟩,⟨false,1743⟩⟩, ⟨⟨true,374⟩,⟨true,31⟩⟩], [
        ⟨⟨false,13359383705023⟩,⟨false,13372699020515⟩⟩,
        ⟨⟨true,1194897912544⟩,⟨true,1192598656817⟩⟩,
        ⟨⟨false,113238629784⟩,⟨false,113553804812⟩⟩,
        ⟨⟨true,11192787376⟩,⟨true,11152468929⟩⟩, ⟨⟨false,1125246003⟩,⟨false,1130243717⟩⟩,
        ⟨⟨true,116127521⟩,⟨true,115518662⟩⟩, ⟨⟨false,12015995⟩,⟨false,12089562⟩⟩,
        ⟨⟨true,1271828⟩,⟨true,1262775⟩⟩, ⟨⟨false,133713⟩,⟨false,135067⟩⟩,
        ⟨⟨true,14597⟩,⟨true,14142⟩⟩, ⟨⟨false,1389⟩,⟨false,1749⟩⟩, ⟨⟨true,374⟩,⟨true,32⟩⟩,
        ⟨⟨true,107⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13538758309852⟩,⟨false,13552103245568⟩⟩, [
        ⟨⟨false,13482181003772⟩,⟨false,13495547737503⟩⟩,
        ⟨⟨true,1190970341625⟩,⟨true,1188663658828⟩⟩,
        ⟨⟨false,112694663741⟩,⟨false,113009276402⟩⟩,
        ⟨⟨true,11135191941⟩,⟨true,11094998580⟩⟩, ⟨⟨false,1119248441⟩,⟨false,1124227733⟩⟩,
        ⟨⟨true,115494490⟩,⟨true,114888061⟩⟩, ⟨⟨false,11949140⟩,⟨false,12022437⟩⟩,
        ⟨⟨true,1264687⟩,⟨true,1255622⟩⟩, ⟨⟨false,132931⟩,⟨false,134327⟩⟩,
        ⟨⟨true,14546⟩,⟨true,14038⟩⟩, ⟨⟨false,1363⟩,⟨false,1775⟩⟩, ⟨⟨true,406⟩,⟨true,15⟩⟩], [
        ⟨⟨false,13538758309852⟩,⟨false,13552103245568⟩⟩,
        ⟨⟨true,1196543739781⟩,⟨true,1194234190545⟩⟩,
        ⟨⟨false,113256644465⟩,⟨false,113572033563⟩⟩,
        ⟨⟨true,11193009740⟩,⟨true,11152687392⟩⟩, ⟨⟨false,1125248781⟩,⟨false,1130246605⟩⟩,
        ⟨⟨true,116127587⟩,⟨true,115518678⟩⟩, ⟨⟨false,12015979⟩,⟨false,12089594⟩⟩,
        ⟨⟨true,1271860⟩,⟨true,1262759⟩⟩, ⟨⟨false,133697⟩,⟨false,135099⟩⟩,
        ⟨⟨true,14629⟩,⟨true,14126⟩⟩, ⟨⟨false,1373⟩,⟨false,1781⟩⟩, ⟨⟨true,406⟩,⟨true,16⟩⟩,
        ⟨⟨true,123⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13646075408949⟩,⟨false,13659437066234⟩⟩, [
        ⟨⟨false,13589495557581⟩,⟨false,13602879038978⟩⟩,
        ⟨⟨true,1190389080177⟩,⟨true,1188076433574⟩⟩,
        ⟨⟨false,112699691889⟩,⟨false,113014376994⟩⟩,
        ⟨⟨true,11135142941⟩,⟨true,11094948543⟩⟩, ⟨⟨false,1119248936⟩,⟨false,1124228286⟩⟩,
        ⟨⟨true,115494505⟩,⟨true,114888028⟩⟩, ⟨⟨false,11949124⟩,⟨false,12022469⟩⟩,
        ⟨⟨true,1264704⟩,⟨true,1255591⟩⟩, ⟨⟨false,132915⟩,⟨false,134359⟩⟩,
        ⟨⟨true,14563⟩,⟨true,14007⟩⟩, ⟨⟨false,1347⟩,⟨false,1807⟩⟩, ⟨⟨true,423⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13646075408949⟩,⟨false,13659437066234⟩⟩,
        ⟨⟨true,1195962453456⟩,⟨true,1193646940647⟩⟩,
        ⟨⟨false,113261672874⟩,⟨false,113577134417⟩⟩,
        ⟨⟨true,11192960738⟩,⟨true,11152637353⟩⟩, ⟨⟨false,1125249276⟩,⟨false,1130247158⟩⟩,
        ⟨⟨true,116127602⟩,⟨true,115518645⟩⟩, ⟨⟨false,12015963⟩,⟨false,12089626⟩⟩,
        ⟨⟨true,1271877⟩,⟨true,1262728⟩⟩, ⟨⟨false,133681⟩,⟨false,135131⟩⟩,
        ⟨⟨true,14646⟩,⟨true,14095⟩⟩, ⟨⟨false,1357⟩,⟨false,1813⟩⟩, ⟨⟨true,423⟩,⟨false,15⟩⟩,
        ⟨⟨true,139⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13709735818482⟩,⟨false,13723117467483⟩⟩, [
        ⟨⟨false,13653142492013⟩,⟨false,13666546033137⟩⟩,
        ⟨⟨true,1189110776216⟩,⟨true,1186794142283⟩⟩,
        ⟨⟨false,112726496044⟩,⟨false,113041330619⟩⟩,
        ⟨⟨true,11134558476⟩,⟨true,11094359223⟩⟩, ⟨⟨false,1119262110⟩,⟨false,1124241641⟩⟩,
        ⟨⟨true,115494221⟩,⟨true,114887695⟩⟩, ⟨⟨false,11949110⟩,⟨false,12022503⟩⟩,
        ⟨⟨true,1264720⟩,⟨true,1255559⟩⟩, ⟨⟨false,132899⟩,⟨false,134391⟩⟩,
        ⟨⟨true,14579⟩,⟨true,13975⟩⟩, ⟨⟨false,1331⟩,⟨false,1839⟩⟩, ⟨⟨true,439⟩,⟨false,48⟩⟩], [
        ⟨⟨false,13709735818482⟩,⟨false,13723117467483⟩⟩,
        ⟨⟨true,1194683855623⟩,⟨true,1192364356263⟩⟩,
        ⟨⟨false,113288483663⟩,⟨false,113604094675⟩⟩,
        ⟨⟨true,11192376116⟩,⟨true,11152047878⟩⟩, ⟨⟨false,1125262455⟩,⟨false,1130260516⟩⟩,
        ⟨⟨true,116127318⟩,⟨true,115518312⟩⟩, ⟨⟨false,12015949⟩,⟨false,12089660⟩⟩,
        ⟨⟨true,1271893⟩,⟨true,1262696⟩⟩, ⟨⟨false,133665⟩,⟨false,135163⟩⟩,
        ⟨⟨true,14662⟩,⟨true,14063⟩⟩, ⟨⟨false,1341⟩,⟨false,1845⟩⟩, ⟨⟨true,439⟩,⟨false,47⟩⟩,
        ⟨⟨true,155⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13747181166925⟩,⟨false,13760580667072⟩⟩, [
        ⟨⟨false,13690564719639⟩,⟨false,13703986181553⟩⟩,
        ⟨⟨true,1187807327716⟩,⟨true,1185487911053⟩⟩,
        ⟨⟨false,112772564987⟩,⟨false,113087575586⟩⟩,
        ⟨⟨true,11132906639⟩,⟨true,11092698446⟩⟩, ⟨⟨false,1119322139⟩,⟨false,1124302133⟩⟩,
        ⟨⟨true,115492034⟩,⟨true,114885441⟩⟩, ⟨⟨false,11949167⟩,⟨false,12022608⟩⟩,
        ⟨⟨true,1264736⟩,⟨true,1255527⟩⟩, ⟨⟨false,132883⟩,⟨false,134423⟩⟩,
        ⟨⟨true,14595⟩,⟨true,13943⟩⟩, ⟨⟨false,1315⟩,⟨false,1871⟩⟩, ⟨⟨true,455⟩,⟨false,80⟩⟩], [
        ⟨⟨false,13747181166925⟩,⟨false,13760580667072⟩⟩,
        ⟨⟨true,1193379578171⟩,⟨true,1191057297131⟩⟩,
        ⟨⟨false,113334582742⟩,⟨false,113650369787⟩⟩,
        ⟨⟨true,11190723169⟩,⟨true,11150385987⟩⟩, ⟨⟨false,1125322526⟩,⟨false,1130321049⟩⟩,
        ⟨⟨true,116125128⟩,⟨true,115516056⟩⟩, ⟨⟨false,12016006⟩,⟨false,12089766⟩⟩,
        ⟨⟨true,1271909⟩,⟨true,1262664⟩⟩, ⟨⟨false,133649⟩,⟨false,135195⟩⟩,
        ⟨⟨true,14678⟩,⟨true,14031⟩⟩, ⟨⟨false,1325⟩,⟨false,1877⟩⟩, ⟨⟨true,455⟩,⟨false,79⟩⟩,
        ⟨⟨true,171⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13769021249078⟩,⟨false,13782434811665⟩⟩, [
        ⟨⟨false,13712377627433⟩,⟨false,13725813206301⟩⟩,
        ⟨⟨true,1186724196027⟩,⟨true,1184402795123⟩⟩,
        ⟨⟨false,112826739585⟩,⟨false,113141919998⟩⟩,
        ⟨⟨true,11130177180⟩,⟨true,11089957022⟩⟩, ⟨⟨false,1119460627⟩,⟨false,1124441435⟩⟩,
        ⟨⟨true,115484979⟩,⟨true,114878290⟩⟩, ⟨⟨false,11949507⟩,⟨false,12022998⟩⟩,
        ⟨⟨true,1264742⟩,⟨true,1255485⟩⟩, ⟨⟨false,132867⟩,⟨false,134455⟩⟩,
        ⟨⟨true,14611⟩,⟨true,13911⟩⟩, ⟨⟨false,1299⟩,⟨false,1903⟩⟩, ⟨⟨true,471⟩,⟨false,112⟩⟩], [
        ⟨⟨false,13769021249078⟩,⟨false,13782434811665⟩⟩,
        ⟨⟨true,1192295077426⟩,⟨true,1189970813048⟩⟩,
        ⟨⟨false,113388826813⟩,⟨false,113704783710⟩⟩,
        ⟨⟨true,11187990161⟩,⟨true,11147641009⟩⟩, ⟨⟨false,1125461199⟩,⟨false,1130460536⟩⟩,
        ⟨⟨true,116118066⟩,⟨true,115508895⟩⟩, ⟨⟨false,12016346⟩,⟨false,12090157⟩⟩,
        ⟨⟨true,1271915⟩,⟨true,1262622⟩⟩, ⟨⟨false,133633⟩,⟨false,135227⟩⟩,
        ⟨⟨true,14694⟩,⟨true,13999⟩⟩, ⟨⟨false,1309⟩,⟨false,1909⟩⟩, ⟨⟨true,471⟩,⟨false,111⟩⟩,
        ⟨⟨true,187⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13781652274267⟩,⟨false,13795076137585⟩⟩, [
        ⟨⟨false,13724982190126⟩,⟨false,13738428105774⟩⟩,
        ⟨⟨true,1185910485319⟩,⟨true,1183587642178⟩⟩,
        ⟨⟨false,112879497704⟩,⟨false,113194827135⟩⟩,
        ⟨⟨true,11126741541⟩,⟨true,11086508076⟩⟩, ⟨⟨false,1119685319⟩,⟨false,1124667259⟩⟩,
        ⟨⟨true,115470241⟩,⟨true,114863417⟩⟩, ⟨⟨false,11950456⟩,⟨false,12024002⟩⟩,
        ⟨⟨true,1264701⟩,⟨true,1255396⟩⟩, ⟨⟨false,132851⟩,⟨false,134487⟩⟩,
        ⟨⟨true,14627⟩,⟨true,13879⟩⟩, ⟨⟨false,1283⟩,⟨false,1935⟩⟩, ⟨⟨true,487⟩,⟨false,144⟩⟩], [
        ⟨⟨false,13781652274267⟩,⟨false,13795076137585⟩⟩,
        ⟨⟨true,1191479643426⟩,⟨true,1189153937408⟩⟩,
        ⟨⟨false,113441697639⟩,⟨false,113757803640⟩⟩,
        ⟨⟨true,11184547119⟩,⟨true,11144184647⟩⟩, ⟨⟨false,1125686379⟩,⟨false,1130686850⟩⟩,
        ⟨⟨true,116103297⟩,⟨true,115493992⟩⟩, ⟨⟨false,12017297⟩,⟨false,12091164⟩⟩,
        ⟨⟨true,1271874⟩,⟨true,1262533⟩⟩, ⟨⟨false,133617⟩,⟨false,135259⟩⟩,
        ⟨⟨true,14710⟩,⟨true,13967⟩⟩, ⟨⟨false,1293⟩,⟨false,1941⟩⟩, ⟨⟨true,487⟩,⟨false,143⟩⟩,
        ⟨⟨true,203⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13788895814486⟩,⟨false,13802326860584⟩⟩, [
        ⟨⟨false,13732202749000⟩,⟨false,13745655867736⟩⟩,
        ⟨⟨true,1185336203676⟩,⟨true,1183012316013⟩⟩,
        ⟨⟨false,112925304753⟩,⟨false,113240757436⟩⟩,
        ⟨⟨true,11123077197⟩,⟨true,11082830508⟩⟩, ⟨⟨false,1119979293⟩,⟨false,1124962585⟩⟩,
        ⟨⟨true,115446609⟩,⟨true,114839609⟩⟩, ⟨⟨false,11952341⟩,⟨false,12025948⟩⟩,
        ⟨⟨true,1264570⟩,⟨true,1255217⟩⟩, ⟨⟨false,132838⟩,⟨false,134522⟩⟩,
        ⟨⟨true,14643⟩,⟨true,13847⟩⟩, ⟨⟨false,1267⟩,⟨false,1967⟩⟩, ⟨⟨true,503⟩,⟨false,176⟩⟩], [
        ⟨⟨false,13788895814486⟩,⟨false,13802326860584⟩⟩,
        ⟨⟨true,1190903523321⟩,⟨true,1188576772822⟩⟩,
        ⟨⟨false,113487652181⟩,⟨false,113803881577⟩⟩,
        ⟨⟨true,11180870907⟩,⟨true,11140495190⟩⟩, ⟨⟨false,1125981313⟩,⟨false,1130983135⟩⟩,
        ⟨⟨true,116079586⟩,⟨true,115470109⟩⟩, ⟨⟨false,12019187⟩,⟨false,12093114⟩⟩,
        ⟨⟨true,1271743⟩,⟨true,1262354⟩⟩, ⟨⟨false,133604⟩,⟨false,135294⟩⟩,
        ⟨⟨true,14726⟩,⟨true,13935⟩⟩, ⟨⟨false,1277⟩,⟨false,1973⟩⟩, ⟨⟨true,503⟩,⟨false,175⟩⟩,
        ⟨⟨true,219⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13793014807826⟩,⟨false,13806450682169⟩⟩, [
        ⟨⟨false,13736303290210⟩,⟨false,13749761246397⟩⟩,
        ⟨⟨true,1184948343903⟩,⟨true,1182623713913⟩⟩,
        ⟨⟨false,112962067429⟩,⟨false,113277618156⟩⟩,
        ⟨⟨true,11119585551⟩,⟨true,11079326683⟩⟩, ⟨⟨false,1120311604⟩,⟨false,1125296349⟩⟩,
        ⟨⟨true,115414936⟩,⟨true,114807730⟩⟩, ⟨⟨false,11955347⟩,⟨false,12029020⟩⟩,
        ⟨⟨true,1264305⟩,⟨true,1254902⟩⟩, ⟨⟨false,132842⟩,⟨false,134575⟩⟩,
        ⟨⟨true,14659⟩,⟨true,13815⟩⟩, ⟨⟨false,1251⟩,⟨false,1999⟩⟩, ⟨⟨true,519⟩,⟨false,208⟩⟩], [
        ⟨⟨false,13793014807826⟩,⟨false,13806450682169⟩⟩,
        ⟨⟨true,1190513910938⟩,⟨true,1188186417648⟩⟩,
        ⟨⟨false,113524581667⟩,⟨false,113840909284⟩⟩,
        ⟨⟨true,11177363351⟩,⟨true,11136975427⟩⟩, ⟨⟨false,1126315144⟩,⟨false,1131318425⟩⟩,
        ⟨⟨true,116047766⟩,⟨true,115438084⟩⟩, ⟨⟨false,12022207⟩,⟨false,12096199⟩⟩,
        ⟨⟨true,1271476⟩,⟨true,1262037⟩⟩, ⟨⟨false,133609⟩,⟨false,135347⟩⟩,
        ⟨⟨true,14742⟩,⟨true,13903⟩⟩, ⟨⟨false,1261⟩,⟨false,2005⟩⟩, ⟨⟨true,519⟩,⟨false,207⟩⟩,
        ⟨⟨true,235⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13795337326646⟩,⟨false,13808776353224⟩⟩, [
        ⟨⟨false,13738611830352⟩,⟨false,13752072941104⟩⟩,
        ⟨⟨true,1184695060584⟩,⟨true,1182369914287⟩⟩,
        ⟨⟨false,112989899816⟩,⟨false,113305526353⟩⟩,
        ⟨⟨true,11116522426⟩,⟨true,11076252983⟩⟩, ⟨⟨false,1120649232⟩,⟨false,1125635423⟩⟩,
        ⟨⟨true,115377683⟩,⟨true,114770248⟩⟩, ⟨⟨false,11959447⟩,⟨false,12033188⟩⟩,
        ⟨⟨true,1263873⟩,⟨true,1254419⟩⟩, ⟨⟨false,132867⟩,⟨false,134649⟩⟩,
        ⟨⟨true,14675⟩,⟨true,13783⟩⟩, ⟨⟨false,1235⟩,⟨false,2031⟩⟩, ⟨⟨true,535⟩,⟨false,240⟩⟩], [
        ⟨⟨false,13795337326646⟩,⟨false,13808776353224⟩⟩,
        ⟨⟨true,1190259089139⟩,⟨true,1187931078731⟩⟩,
        ⟨⟨false,113552583645⟩,⟨false,113868987278⟩⟩,
        ⟨⟨true,11174281504⟩,⟨true,11133882963⟩⟩, ⟨⟨false,1126654841⟩,⟨false,1131659575⟩⟩,
        ⟨⟨true,116010283⟩,⟨true,115400371⟩⟩, ⟨⟨false,12026329⟩,⟨false,12100395⟩⟩,
        ⟨⟨true,1271041⟩,⟨true,1261550⟩⟩, ⟨⟨false,133635⟩,⟨false,135422⟩⟩,
        ⟨⟨true,14758⟩,⟨true,13871⟩⟩, ⟨⟨false,1245⟩,⟨false,2037⟩⟩, ⟨⟨true,535⟩,⟨false,239⟩⟩,
        ⟨⟨true,251⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,500670473362⟩,⟨false,510487541467⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,500670473362⟩,⟨false,510487541467⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z81B1
