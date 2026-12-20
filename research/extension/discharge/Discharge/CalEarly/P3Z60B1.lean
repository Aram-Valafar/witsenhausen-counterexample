import Discharge.CalEarly.P3Z60D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z60B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z60D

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

private def midA : Iv := ⟨⟨false,22580944919724⟩,⟨false,22582982110453⟩⟩
private def halfA : Iv := ⟨⟨false,4011870422494⟩,⟨false,4011933516291⟩⟩
private def midB : Iv := ⟨⟨false,30682435285317⟩,⟨false,30683485427580⟩⟩
private def halfB : Iv := ⟨⟨false,4088569800836⟩,⟨false,4089619943099⟩⟩
private def midDiff : Iv := ⟨⟨true,8101490365596⟩,⟨true,8100503317125⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138018435138⟩,⟨true,4137965287914⟩⟩,
    ⟨⟨false,132000894624⟩,⟨false,132001814335⟩⟩, ⟨⟨false,1175115129⟩,⟨false,1175205906⟩⟩,
    ⟨⟨true,13618881⟩,⟨true,13618760⟩⟩, ⟨⟨true,1043392⟩,⟨true,1043300⟩⟩,
    ⟨⟨false,10931⟩,⟨false,10935⟩⟩, ⟨⟨false,1352⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137965597918⟩,⟨false,4138018161020⟩⟩,
    ⟨⟨false,129910773937⟩,⟨false,129946758754⟩⟩, ⟨⟨false,1420469100⟩,⟨false,1421135237⟩⟩,
    ⟨⟨true,11774373⟩,⟨true,11762103⟩⟩, ⟨⟨true,1241668⟩,⟨true,1240432⟩⟩,
    ⟨⟨false,4774⟩,⟨false,4794⟩⟩, ⟨⟨false,1853⟩,⟨false,1861⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1813337012244⟩,⟨false,1813932146443⟩⟩, [
        ⟨⟨false,1801952777820⟩,⟨false,1802553413272⟩⟩,
        ⟨⟨true,202166268128⟩,⟨true,202004851323⟩⟩,
        ⟨⟨false,22676548044⟩,⟨false,22705460811⟩⟩, ⟨⟨true,2553572143⟩,⟨true,2549082614⟩⟩,
        ⟨⟨false,286930587⟩,⟨false,287578447⟩⟩, ⟨⟨true,32430110⟩,⟨true,32340656⟩⟩,
        ⟨⟨false,3649985⟩,⟨false,3661998⟩⟩, ⟨⟨true,414065⟩,⟨true,412460⟩⟩,
        ⟨⟨false,46657⟩,⟨false,46892⟩⟩, ⟨⟨true,5339⟩,⟨true,5263⟩⟩,
        ⟨⟨false,576⟩,⟨false,626⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1813337012244⟩,⟨false,1813932146443⟩⟩,
        ⟨⟨true,203445990320⟩,⟨true,203284569268⟩⟩,
        ⟨⟨false,22820597189⟩,⟨false,22849581983⟩⟩, ⟨⟨true,2569824767⟩,⟨true,2565318889⟩⟩,
        ⟨⟨false,288763039⟩,⟨false,289413700⟩⟩, ⟨⟨true,32637617⟩,⟨true,32547741⟩⟩,
        ⟨⟨false,3673419⟩,⟨false,3685490⟩⟩, ⟨⟨true,416730⟩,⟨true,415116⟩⟩,
        ⟨⟨false,46960⟩,⟨false,47194⟩⟩, ⟨⟨true,5371⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3135084612803⟩,⟨false,3136063386447⟩⟩, [
        ⟨⟨false,3117404073116⟩,⟨false,3118392348842⟩⟩,
        ⟨⟨true,330640864358⟩,⟨true,330372997530⟩⟩,
        ⟨⟨false,35226281952⟩,⟨false,35272477510⟩⟩, ⟨⟨true,3785086078⟩,⟨true,3778213885⟩⟩,
        ⟨⟨false,407528183⟩,⟨false,408479177⟩⟩, ⟨⟨true,44320335⟩,⟨true,44194082⟩⟩,
        ⟨⟨false,4817051⟩,⟨false,4833426⟩⟩, ⟨⟨true,529688⟩,⟨true,527548⟩⟩,
        ⟨⟨false,58006⟩,⟨false,58343⟩⟩, ⟨⟨true,6496⟩,⟨true,6365⟩⟩,
        ⟨⟨false,665⟩,⟨false,763⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3135084612803⟩,⟨false,3136063386447⟩⟩,
        ⟨⟨true,332537211417⟩,⟨true,332269385505⟩⟩,
        ⟨⟨false,35430836841⟩,⟨false,35477134809⟩⟩, ⟨⟨true,3807292300⟩,⟨true,3800397262⟩⟩,
        ⟨⟨false,409946183⟩,⟨false,410900978⟩⟩, ⟨⟨true,44585729⟩,⟨true,44458917⟩⟩,
        ⟨⟨false,4846194⟩,⟨false,4862637⟩⟩, ⟨⟨true,532919⟩,⟨true,530768⟩⟩,
        ⟨⟨false,58366⟩,⟨false,58701⟩⟩, ⟨⟨true,6530⟩,⟨true,6403⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4090532926244⟩,⟨false,4091752809097⟩⟩, [
        ⟨⟨false,4069554955608⟩,⟨false,4070787069387⟩⟩,
        ⟨⟨true,409736099592⟩,⟨true,409398352211⟩⟩,
        ⟨⟨false,41801886021⟩,⟨false,41858145883⟩⟩, ⟨⟨true,4334817589⟩,⟨true,4326741310⟩⟩,
        ⟨⟨false,453398991⟩,⟨false,454482036⟩⟩, ⟨⟨true,48179407⟩,⟨true,48039359⟩⟩,
        ⟨⟨false,5140144⟩,⟨false,5157946⟩⟩, ⟨⟨true,557053⟩,⟨true,554746⟩⟩,
        ⟨⟨false,60280⟩,⟨false,60677⟩⟩, ⟨⟨true,6716⟩,⟨true,6535⟩⟩,
        ⟨⟨false,657⟩,⟨false,804⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4090532926244⟩,⟨false,4091752809097⟩⟩,
        ⟨⟨true,411907471191⟩,⟨true,411569809034⟩⟩,
        ⟨⟨false,42029443813⟩,⟨false,42085818123⟩⟩, ⟨⟨true,4358954494⟩,⟨true,4350853003⟩⟩,
        ⟨⟨false,455979022⟩,⟨false,457066184⟩⟩, ⟨⟨true,48458487⟩,⟨true,48317836⟩⟩,
        ⟨⟨false,5170438⟩,⟨false,5188312⟩⟩, ⟨⟨true,560384⟩,⟨true,558062⟩⟩,
        ⟨⟨false,60648⟩,⟨false,61041⟩⟩, ⟨⟨true,6750⟩,⟨true,6575⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4775476078002⟩,⟨false,4776842880493⟩⟩, [
        ⟨⟨false,4752892171141⟩,⟨false,4754272947792⟩⟩,
        ⟨⟨true,456480473018⟩,⟨true,456096929032⟩⟩,
        ⟨⟨false,45005360699⟩,⟨false,45067289719⟩⟩, ⟨⟨true,4555963195⟩,⟨true,4547316745⟩⟩,
        ⟨⟨false,468642102⟩,⟨false,469777405⟩⟩, ⟨⟨true,49241094⟩,⟨true,49096473⟩⟩,
        ⟨⟨false,5213694⟩,⟨false,5231910⟩⟩, ⟨⟨true,562242⟩,⟨true,559860⟩⟩,
        ⟨⟨false,60616⟩,⟨false,61065⟩⟩, ⟨⟨true,6765⟩,⟨true,6536⟩⟩,
        ⟨⟨false,641⟩,⟨false,836⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4775476078002⟩,⟨false,4776842880493⟩⟩,
        ⟨⟨true,458762392641⟩,⟨true,458378963275⟩⟩,
        ⟨⟨false,45240560118⟩,⟨false,45302608012⟩⟩, ⟨⟨true,4580630829⟩,⟨true,4571958400⟩⟩,
        ⟨⟨false,471259015⟩,⟨false,472398520⟩⟩, ⟨⟨true,49522757⟩,⟨true,49377527⟩⟩,
        ⟨⟨false,5244169⟩,⟨false,5262456⟩⟩, ⟨⟨true,565586⟩,⟨true,563190⟩⟩,
        ⟨⟨false,60985⟩,⟨false,61430⟩⟩, ⟨⟨true,6799⟩,⟨true,6576⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5262432972471⟩,⟨false,5263885816882⟩⟩, [
        ⟨⟨false,5239144099483⟩,⟨false,5240611947083⟩⟩,
        ⟨⟨true,482579545072⟩,⟨true,482165967609⟩⟩,
        ⟨⟨false,46411697395⟩,⟨false,46476670907⟩⟩, ⟨⟨true,4632535823⟩,⟨true,4623643757⟩⟩,
        ⟨⟨false,472808866⟩,⟨false,473962161⟩⟩, ⟨⟨true,49471101⟩,⟨true,49325203⟩⟩,
        ⟨⟨false,5226303⟩,⟨false,5244634⟩⟩, ⟨⟨true,562972⟩,⟨true,560536⟩⟩,
        ⟨⟨false,60631⟩,⟨false,61128⟩⟩, ⟨⟨true,6797⟩,⟨true,6520⟩⟩,
        ⟨⟨false,625⟩,⟨false,868⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5262432972471⟩,⟨false,5263885816882⟩⟩,
        ⟨⟨true,484899710688⟩,⟨true,484486262975⟩⟩,
        ⟨⟨false,46648985534⟩,⟨false,46714079399⟩⟩, ⟨⟨true,4657318336⟩,⟨true,4648400077⟩⟩,
        ⟨⟨false,475432110⟩,⟨false,476589624⟩⟩, ⟨⟨true,49753119⟩,⟨true,49606610⟩⟩,
        ⟨⟨false,5256798⟩,⟨false,5275199⟩⟩, ⟨⟨true,566316⟩,⟨true,563867⟩⟩,
        ⟨⟨false,61000⟩,⟨false,61493⟩⟩, ⟨⟨true,6831⟩,⟨true,6560⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5605765674248⟩,⟨false,5607266219282⟩⟩, [
        ⟨⟨false,5582214484312⟩,⟨false,5583730576444⟩⟩,
        ⟨⟨true,495916181826⟩,⟨true,495482832206⟩⟩,
        ⟨⟨false,46934820575⟩,⟨false,47001309175⟩⟩, ⟨⟨true,4653411161⟩,⟨true,4644428131⟩⟩,
        ⟨⟨false,473643498⟩,⟨false,474801763⟩⟩, ⟨⟨true,49505222⟩,⟨true,49359037⟩⟩,
        ⟨⟨false,5227664⟩,⟨false,5246054⟩⟩, ⟨⟨true,563055⟩,⟨true,560568⟩⟩,
        ⟨⟨false,60615⟩,⟨false,61160⟩⟩, ⟨⟨true,6829⟩,⟨true,6504⟩⟩,
        ⟨⟨false,609⟩,⟨false,900⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5605765674248⟩,⟨false,5607266219282⟩⟩,
        ⟨⟨true,498246763687⟩,⟨true,497813549644⟩⟩,
        ⟨⟨false,47172527237⟩,⟨false,47239136608⟩⟩, ⟨⟨true,4678210688⟩,⟨true,4669201425⟩⟩,
        ⟨⟨false,476267438⟩,⟨false,477429927⟩⟩, ⟨⟨true,49787272⟩,⟨true,49640475⟩⟩,
        ⟨⟨false,5258162⟩,⟨false,5276622⟩⟩, ⟨⟨true,566399⟩,⟨true,563899⟩⟩,
        ⟨⟨false,60984⟩,⟨false,61525⟩⟩, ⟨⟨true,6863⟩,⟨true,6544⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5845830473060⟩,⟨false,5847355317931⟩⟩, [
        ⟨⟨false,5822207953090⟩,⟨false,5823748580983⟩⟩,
        ⟨⟨true,501677845312⟩,⟨true,501231385351⟩⟩,
        ⟨⟨false,47076895568⟩,⟨false,47144035275⟩⟩, ⟨⟨true,4657047000⟩,⟨true,4648038640⟩⟩,
        ⟨⟨false,473737471⟩,⟨false,474896673⟩⟩, ⟨⟨true,49507770⟩,⟨true,49361515⟩⟩,
        ⟨⟨false,5227707⟩,⟨false,5246146⟩⟩, ⟨⟨true,563087⟩,⟨true,560552⟩⟩,
        ⟨⟨false,60599⟩,⟨false,61192⟩⟩, ⟨⟨true,6861⟩,⟨true,6488⟩⟩,
        ⟨⟨false,593⟩,⟨false,932⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5845830473060⟩,⟨false,5847355317931⟩⟩,
        ⟨⟨true,504010238410⟩,⟨true,503563915342⟩⟩,
        ⟨⟨false,47314649414⟩,⟨false,47381909984⟩⟩, ⟨⟨true,4681847785⟩,⟨true,4672813188⟩⟩,
        ⟨⟨false,476361445⟩,⟨false,477524869⟩⟩, ⟨⟨true,49789820⟩,⟨true,49642953⟩⟩,
        ⟨⟨false,5258205⟩,⟨false,5276714⟩⟩, ⟨⟨true,566431⟩,⟨true,563883⟩⟩,
        ⟨⟨false,60968⟩,⟨false,61557⟩⟩, ⟨⟨true,6895⟩,⟨true,6528⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6012298355352⟩,⟨false,6013833780386⟩⟩, [
        ⟨⟨false,5988667455290⟩,⟨false,5990218718951⟩⟩,
        ⟨⟨true,503188329307⟩,⟨true,502733087640⟩⟩,
        ⟨⟨false,47093507769⟩,⟨false,47160830937⟩⟩, ⟨⟨true,4657253780⟩,⟨true,4648242041⟩⟩,
        ⟨⟨false,473740091⟩,⟨false,474899390⟩⟩, ⟨⟨true,49507833⟩,⟨true,49361530⟩⟩,
        ⟨⟨false,5227691⟩,⟨false,5246178⟩⟩, ⟨⟨true,563119⟩,⟨true,560536⟩⟩,
        ⟨⟨false,60583⟩,⟨false,61224⟩⟩, ⟨⟨true,6893⟩,⟨true,6472⟩⟩,
        ⟨⟨false,577⟩,⟨false,964⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6012298355352⟩,⟨false,6013833780386⟩⟩,
        ⟨⟨true,505520824955⟩,⟨true,505065720178⟩⟩,
        ⟨⟨false,47331262941⟩,⟨false,47398706990⟩⟩, ⟨⟨true,4682054584⟩,⟨true,4673016606⟩⟩,
        ⟨⟨false,476364065⟩,⟨false,477527586⟩⟩, ⟨⟨true,49789883⟩,⟨true,49642968⟩⟩,
        ⟨⟨false,5258189⟩,⟨false,5276746⟩⟩, ⟨⟨true,566463⟩,⟨true,563867⟩⟩,
        ⟨⟨false,60952⟩,⟨false,61589⟩⟩, ⟨⟨true,6927⟩,⟨true,6512⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6126773973083⟩,⟨false,6128316631952⟩⟩, [
        ⟨⟨false,6103139964429⟩,⟨false,6104698489820⟩⟩,
        ⟨⟨true,502510036518⟩,⟨true,502048827518⟩⟩,
        ⟨⟨false,47099656841⟩,⟨false,47167060137⟩⟩, ⟨⟨true,4657190915⟩,⟨true,4648177963⟩⟩,
        ⟨⟨false,473740761⟩,⟨false,474900121⟩⟩, ⟨⟨true,49507846⟩,⟨true,49361495⟩⟩,
        ⟨⟨false,5227675⟩,⟨false,5246210⟩⟩, ⟨⟨true,563136⟩,⟨true,560505⟩⟩,
        ⟨⟨false,60567⟩,⟨false,61256⟩⟩, ⟨⟨true,6910⟩,⟨true,6441⟩⟩,
        ⟨⟨false,561⟩,⟨false,996⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6126773973083⟩,⟨false,6128316631952⟩⟩,
        ⟨⟨true,504842500294⟩,⟨true,504381428461⟩⟩,
        ⟨⟨false,47337412361⟩,⟨false,47404936540⟩⟩, ⟨⟨true,4681991715⟩,⟨true,4672952523⟩⟩,
        ⟨⟨false,476364735⟩,⟨false,477528317⟩⟩, ⟨⟨true,49789896⟩,⟨true,49642933⟩⟩,
        ⟨⟨false,5258173⟩,⟨false,5276778⟩⟩, ⟨⟨true,566480⟩,⟨true,563836⟩⟩,
        ⟨⟨false,60936⟩,⟨false,61621⟩⟩, ⟨⟨true,6944⟩,⟨true,6481⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6204842322518⟩,⟨false,6206393196349⟩⟩, [
        ⟨⟨false,6181190299864⟩,⟨false,6182757118760⟩⟩,
        ⟨⟨true,500871649935⟩,⟨true,500406321646⟩⟩,
        ⟨⟨false,47135519391⟩,⟨false,47203086892⟩⟩, ⟨⟨true,4656375776⟩,⟨true,4647357090⟩⟩,
        ⟨⟨false,473759902⟩,⟨false,474919468⟩⟩, ⟨⟨true,49507406⟩,⟨true,49361003⟩⟩,
        ⟨⟨false,5227665⟩,⟨false,5246248⟩⟩, ⟨⟨true,563152⟩,⟨true,560473⟩⟩,
        ⟨⟨false,60551⟩,⟨false,61288⟩⟩, ⟨⟨true,6926⟩,⟨true,6409⟩⟩,
        ⟨⟨false,545⟩,⟨false,1028⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6204842322518⟩,⟨false,6206393196349⟩⟩,
        ⟨⟨true,503203704124⟩,⟨true,502738514054⟩⟩,
        ⟨⟨false,47373284531⟩,⟨false,47440972920⟩⟩, ⟨⟨true,4681176343⟩,⟨true,4672131416⟩⟩,
        ⟨⟨false,476383880⟩,⟨false,477547670⟩⟩, ⟨⟨true,49789455⟩,⟨true,49642441⟩⟩,
        ⟨⟨false,5258163⟩,⟨false,5276816⟩⟩, ⟨⟨true,566496⟩,⟨true,563804⟩⟩,
        ⟨⟨false,60920⟩,⟨false,61653⟩⟩, ⟨⟨true,6960⟩,⟨true,6449⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6257641310582⟩,⟨false,6259199976195⟩⟩, [
        ⟨⟨false,6233954254034⟩,⟨false,6235528956091⟩⟩,
        ⟨⟨true,498965628624⟩,⟨true,498497419685⟩⟩,
        ⟨⟨false,47205372726⟩,⟨false,47273137346⟩⟩, ⟨⟨true,4653779565⟩,⟨true,4644750130⟩⟩,
        ⟨⟨false,473857674⟩,⟨false,475017826⟩⟩, ⟨⟨true,49503698⟩,⟨true,49357223⟩⟩,
        ⟨⟨false,5227786⟩,⟨false,5246417⟩⟩, ⟨⟨true,563168⟩,⟨true,560441⟩⟩,
        ⟨⟨false,60535⟩,⟨false,61320⟩⟩, ⟨⟨true,6942⟩,⟨true,6377⟩⟩,
        ⟨⟨false,529⟩,⟨false,1060⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6257641310582⟩,⟨false,6259199976195⟩⟩,
        ⟨⟨true,501296380715⟩,⟨true,500828311673⟩⟩,
        ⟨⟨false,47443186924⟩,⟨false,47511072419⟩⟩, ⟨⟨true,4678578260⟩,⟨true,4669522585⟩⟩,
        ⟨⟨false,476481722⟩,⟨false,477646102⟩⟩, ⟨⟨true,49785747⟩,⟨true,49638658⟩⟩,
        ⟨⟨false,5258284⟩,⟨false,5276985⟩⟩, ⟨⟨true,566512⟩,⟨true,563772⟩⟩,
        ⟨⟨false,60904⟩,⟨false,61685⟩⟩, ⟨⟨true,6976⟩,⟨true,6417⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6293054480217⟩,⟨false,6294619882523⟩⟩, [
        ⟨⟨false,6269320388771⟩,⟨false,6270901911885⟩⟩,
        ⟨⟨true,497150598605⟩,⟨true,496680352592⟩⟩,
        ⟨⟨false,47299196189⟩,⟨false,47367156396⟩⟩, ⟨⟨true,4648894618⟩,⟨true,4639850572⟩⟩,
        ⟨⟨false,474113783⟩,⟨false,475274978⟩⟩, ⟨⟨true,49490202⟩,⟨true,49343611⟩⟩,
        ⟨⟨false,5228483⟩,⟨false,5247163⟩⟩, ⟨⟨true,563153⟩,⟨true,560378⟩⟩,
        ⟨⟨false,60519⟩,⟨false,61352⟩⟩, ⟨⟨true,6958⟩,⟨true,6345⟩⟩,
        ⟨⟨false,513⟩,⟨false,1092⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6293054480217⟩,⟨false,6294619882523⟩⟩,
        ⟨⟨true,499478901911⟩,⟨true,499008797728⟩⟩,
        ⟨⟨false,47537138787⟩,⟨false,47605219878⟩⟩, ⟨⟨true,4673686535⟩,⟨true,4664616242⟩⟩,
        ⟨⟨false,476738190⟩,⟨false,477903612⟩⟩, ⟨⟨true,49772229⟩,⟨true,49625028⟩⟩,
        ⟨⟨false,5258981⟩,⟨false,5277733⟩⟩, ⟨⟨true,566497⟩,⟨true,563709⟩⟩,
        ⟨⟨false,60888⟩,⟨false,61717⟩⟩, ⟨⟨true,6992⟩,⟨true,6385⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6316609994947⟩,⟨false,6318180890361⟩⟩, [
        ⟨⟨false,6292823442178⟩,⟨false,6294410527398⟩⟩,
        ⟨⟨true,495585684358⟩,⟨true,495113985648⟩⟩,
        ⟨⟨false,47403842815⟩,⟨false,47471979522⟩⟩, ⟨⟨true,4641866426⟩,⟨true,4632805434⟩⟩,
        ⟨⟨false,474587820⟩,⟨false,475750523⟩⟩, ⟨⟨true,49458114⟩,⟨true,49311354⟩⟩,
        ⟨⟨false,5230644⟩,⟨false,5249379⟩⟩, ⟨⟨true,563029⟩,⟨true,560203⟩⟩,
        ⟨⟨false,60505⟩,⟨false,61386⟩⟩, ⟨⟨true,6974⟩,⟨true,6313⟩⟩,
        ⟨⟨false,497⟩,⟨false,1124⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6316609994947⟩,⟨false,6318180890361⟩⟩,
        ⟨⟨true,497910464394⟩,⟨true,497438909345⟩⟩,
        ⟨⟨false,47642023064⟩,⟨false,47710280692⟩⟩, ⟨⟨true,4666642246⟩,⟨true,4657554992⟩⟩,
        ⟨⟨false,477213320⟩,⟨false,478380255⟩⟩, ⟨⟨true,49740067⟩,⟨true,49592696⟩⟩,
        ⟨⟨false,5261147⟩,⟨false,5279958⟩⟩, ⟨⟨true,566371⟩,⟨true,563534⟩⟩,
        ⟨⟨false,60874⟩,⟨false,61751⟩⟩, ⟨⟨true,7008⟩,⟨true,6353⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6332148491481⟩,⟨false,6333723682917⟩⟩, [
        ⟨⟨false,6308309687887⟩,⟨false,6309901121010⟩⟩,
        ⟨⟨true,494317215046⟩,⟨true,493844464928⟩⟩,
        ⟨⟨false,47508039510⟩,⟨false,47576326918⟩⟩, ⟨⟨true,4633282514⟩,⟨true,4624203926⟩⟩,
        ⟨⟨false,475297010⟩,⟨false,476461607⟩⟩, ⟨⟨true,49399375⟩,⟨true,49252380⟩⟩,
        ⟨⟨false,5235502⟩,⟨false,5254304⟩⟩, ⟨⟨true,562646⟩,⟨true,559769⟩⟩,
        ⟨⟨false,60515⟩,⟨false,61444⟩⟩, ⟨⟨true,6990⟩,⟨true,6281⟩⟩,
        ⟨⟨false,481⟩,⟨false,1156⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6332148491481⟩,⟨false,6333723682917⟩⟩,
        ⟨⟨true,496637690517⟩,⟨true,496165085754⟩⟩,
        ⟨⟨false,47746575400⟩,⟨false,47814983808⟩⟩, ⟨⟨true,4658028863⟩,⟨true,4648923995⟩⟩,
        ⟨⟨false,477924959⟩,⟨false,479093791⟩⟩, ⟨⟨true,49681125⟩,⟨true,49533517⟩⟩,
        ⟨⟨false,5266021⟩,⟨false,5284900⟩⟩, ⟨⟨true,565985⟩,⟨true,563099⟩⟩,
        ⟨⟨false,60884⟩,⟨false,61810⟩⟩, ⟨⟨true,7024⟩,⟨true,6321⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6342313646082⟩,⟨false,6343892091022⟩⟩, [
        ⟨⟨false,6318426692024⟩,⟨false,6320021415060⟩⟩,
        ⟨⟨true,493332851679⟩,⟨true,492859327157⟩⟩,
        ⟨⟨false,47604011894⟩,⟨false,47672423360⟩⟩, ⟨⟨true,4623906202⟩,⟨true,4614810639⟩⟩,
        ⟨⟨false,476214949⟩,⟨false,477381684⟩⟩, ⟨⟨true,49309346⟩,⟨true,49162052⟩⟩,
        ⟨⟨false,5244329⟩,⟨false,5263209⟩⟩, ⟨⟨true,561797⟩,⟨true,558871⟩⟩,
        ⟨⟨false,60576⟩,⟨false,61554⟩⟩, ⟨⟨true,7006⟩,⟨true,6249⟩⟩,
        ⟨⟨false,465⟩,⟨false,1188⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6342313646082⟩,⟨false,6343892091022⟩⟩,
        ⟨⟨true,495648622840⟩,⟨true,495175244912⟩⟩,
        ⟨⟨false,47843008327⟩,⟨false,47911540932⟩⟩, ⟨⟨true,4648607370⟩,⟨true,4639485487⟩⟩,
        ⟨⟨false,478847341⟩,⟨false,480018315⟩⟩, ⟨⟨true,49590656⟩,⟨true,49442751⟩⟩,
        ⟨⟨false,5274893⟩,⟨false,5293851⟩⟩, ⟨⟨true,565132⟩,⟨true,562197⟩⟩,
        ⟨⟨false,60946⟩,⟨false,61921⟩⟩, ⟨⟨true,7040⟩,⟨true,6289⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6348908536396⟩,⟨false,6350489381634⟩⟩, [
        ⟨⟨false,6324979695643⟩,⟨false,6326576842883⟩⟩,
        ⟨⟨true,492594009267⟩,⟨true,492119916869⟩⟩,
        ⟨⟨false,47687443647⟩,⟨false,47755954482⟩⟩, ⟨⟨true,4614470409⟩,⟨true,4605359323⟩⟩,
        ⟨⟨false,477283745⟩,⟨false,478452746⟩⟩, ⟨⟨true,49188113⟩,⟨true,49040471⟩⟩,
        ⟨⟨false,5258081⟩,⟨false,5277050⟩⟩, ⟨⟨true,560253⟩,⟨true,557272⟩⟩,
        ⟨⟨false,60730⟩,⟨false,61757⟩⟩, ⟨⟨true,7010⟩,⟨true,6205⟩⟩,
        ⟨⟨false,449⟩,⟨false,1220⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6348908536396⟩,⟨false,6350489381634⟩⟩,
        ⟨⟨true,494905043095⟩,⟨true,494431097992⟩⟩,
        ⟨⟨false,47926976684⟩,⟨false,47995608838⟩⟩, ⟨⟨true,4639110702⟩,⟨true,4629973247⟩⟩,
        ⟨⟨false,479923052⟩,⟨false,481096301⟩⟩, ⟨⟨true,49468635⟩,⟨true,49320382⟩⟩,
        ⟨⟨false,5288736⟩,⟨false,5307782⟩⟩, ⟨⟨true,563578⟩,⟨true,560591⟩⟩,
        ⟨⟨false,61102⟩,⟨false,62125⟩⟩, ⟨⟨true,7043⟩,⟨true,6244⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5321368399110⟩,⟨false,5327777935623⟩⟩, [
        ⟨⟨false,5289029543867⟩,⟨false,5295443587386⟩⟩,
        ⟨⟨true,584319742826⟩,⟨true,583170126742⟩⟩,
        ⟨⟨false,64387192816⟩,⟨false,64563648832⟩⟩, ⟨⟨true,7143467539⟩,⟨true,7118407158⟩⟩,
        ⟨⟨false,788022440⟩,⟨false,791419873⟩⟩, ⟨⟨true,87795915⟩,⟨true,87349260⟩⟩,
        ⟨⟨false,9694738⟩,⟨false,9752220⟩⟩, ⟨⟨true,1084653⟩,⟨true,1077343⟩⟩,
        ⟨⟨false,119855⟩,⟨false,120803⟩⟩, ⟨⟨true,13489⟩,⟨true,13333⟩⟩,
        ⟨⟨false,1464⟩,⟨false,1527⟩⟩, ⟨⟨true,193⟩,⟨true,139⟩⟩], [
        ⟨⟨false,5321368399110⟩,⟨false,5327777935623⟩⟩,
        ⟨⟨true,587897317965⟩,⟨true,586745417615⟩⟩,
        ⟨⟨false,64782988056⟩,⟨false,64960009169⟩⟩, ⟨⟨true,7187437991⟩,⟨true,7162279889⟩⟩,
        ⟨⟨false,792891845⟩,⟨false,796304063⟩⟩, ⟨⟨true,88339137⟩,⟨true,87890395⟩⟩,
        ⟨⟨false,9754946⟩,⟨false,9812716⟩⟩, ⟨⟨true,1091399⟩,⟨true,1084052⟩⟩,
        ⟨⟨false,120603⟩,⟨false,121554⟩⟩, ⟨⟨true,13572⟩,⟨true,13417⟩⟩,
        ⟨⟨false,1472⟩,⟨false,1537⟩⟩, ⟨⟨true,194⟩,⟨true,140⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8687384277264⟩,⟨false,8697348397910⟩⟩, [
        ⟨⟨false,8639493471600⟩,⟨false,8649468197317⟩⟩,
        ⟨⟨true,906831298123⟩,⟨true,905073619142⟩⟩,
        ⟨⟨false,95370332534⟩,⟨false,95631340375⟩⟩, ⟨⟨true,10141579208⟩,⟨true,10105815178⟩⟩,
        ⟨⟨false,1076573013⟩,⟨false,1081254804⟩⟩, ⟨⟨true,115863536⟩,⟨true,115267946⟩⟩,
        ⟨⟨false,12400551⟩,⟨false,12474924⟩⟩, ⟨⟨true,1349226⟩,⟨true,1340004⟩⟩,
        ⟨⟨false,145379⟩,⟨false,146567⟩⟩, ⟨⟨true,16022⟩,⟨true,15797⟩⟩,
        ⟨⟨false,1680⟩,⟨false,1796⟩⟩, ⟨⟨true,242⟩,⟨true,137⟩⟩], [
        ⟨⟨false,8687384277264⟩,⟨false,8697348397910⟩⟩,
        ⟨⟨true,911909100896⟩,⟨true,910148447357⟩⟩,
        ⟨⟨false,95910967618⟩,⟨false,96172732680⟩⟩, ⟨⟨true,10199594657⟩,⟨true,10163701996⟩⟩,
        ⟨⟨false,1082800647⟩,⟨false,1087501437⟩⟩, ⟨⟨true,116539141⟩,⟨true,115940937⟩⟩,
        ⟨⟨false,12473579⟩,⟨false,12548308⟩⟩, ⟨⟨true,1357226⟩,⟨true,1347959⟩⟩,
        ⟨⟨false,146249⟩,⟨false,147441⟩⟩, ⟨⟨true,16118⟩,⟨true,15890⟩⟩,
        ⟨⟨false,1689⟩,⟨false,1808⟩⟩, ⟨⟨true,243⟩,⟨true,138⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10798234574793⟩,⟨false,10810114551866⟩⟩, [
        ⟨⟨false,10743261622523⟩,⟨false,10755157049349⟩⟩,
        ⟨⟨true,1079258363955⟩,⟨true,1077185258674⟩⟩,
        ⟨⟨false,109486237900⟩,⟨false,109786359730⟩⟩,
        ⟨⟨true,11306488623⟩,⟨true,11266398040⟩⟩, ⟨⟨false,1172224659⟩,⟨false,1177356415⟩⟩,
        ⟨⟨true,123810555⟩,⟨true,123169897⟩⟩, ⟨⟨false,13054838⟩,⟨false,13133638⟩⟩,
        ⟨⟨true,1403964⟩,⟨true,1394286⟩⟩, ⟨⟨false,149873⟩,⟨false,151144⟩⟩,
        ⟨⟨true,16424⟩,⟨true,16150⟩⟩, ⟨⟨false,1685⟩,⟨false,1853⟩⟩, ⟨⟨true,274⟩,⟨true,121⟩⟩], [
        ⟨⟨false,10798234574793⟩,⟨false,10810114551866⟩⟩,
        ⟨⟨true,1084918609882⟩,⟨true,1082842371553⟩⟩,
        ⟨⟨false,110074863434⟩,⟨false,110375802316⟩⟩,
        ⟨⟨true,11368477567⟩,⟨true,11328249469⟩⟩, ⟨⟨false,1178780577⟩,⟨false,1183932398⟩⟩,
        ⟨⟨true,124513523⟩,⟨true,123870134⟩⟩, ⟨⟨false,13130130⟩,⟨false,13209301⟩⟩,
        ⟨⟨true,1412152⟩,⟨true,1402433⟩⟩, ⟨⟨false,150759⟩,⟨false,152036⟩⟩,
        ⟨⟨true,16522⟩,⟨true,16243⟩⟩, ⟨⟨false,1694⟩,⟨false,1865⟩⟩, ⟨⟨true,275⟩,⟨true,122⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12110576932194⟩,⟨false,12123453365501⟩⟩, [
        ⟨⟨false,12052604014175⟩,⟨false,12065499033363⟩⟩,
        ⟨⟨true,1167750058574⟩,⟨true,1165516013705⟩⟩,
        ⟨⟨false,115467390125⟩,⟨false,115784898580⟩⟩,
        ⟨⟨true,11714600320⟩,⟨true,11672876315⟩⟩, ⟨⟨false,1199946930⟩,⟨false,1205221680⟩⟩,
        ⟨⟨true,125719774⟩,⟨true,125067087⟩⟩, ⟨⟨false,13185093⟩,⟨false,13264903⟩⟩,
        ⟨⟨true,1413036⟩,⟨true,1403239⟩⟩, ⟨⟨false,150468⟩,⟨false,151796⟩⟩,
        ⟨⟨true,16491⟩,⟨true,16168⟩⟩, ⟨⟨false,1669⟩,⟨false,1885⟩⟩, ⟨⟨true,306⟩,⟨true,105⟩⟩], [
        ⟨⟨false,12110576932194⟩,⟨false,12123453365501⟩⟩,
        ⟨⟨true,1173614196605⟩,⟨true,1171377004978⟩⟩,
        ⟨⟨false,116069920479⟩,⟨false,116388262750⟩⟩,
        ⟨⟨true,11777543118⟩,⟨true,11735679344⟩⟩, ⟨⟨false,1206568188⟩,⟨false,1211863234⟩⟩,
        ⟨⟨true,126427265⟩,⟨true,125771822⟩⟩, ⟨⟨false,13260696⟩,⟨false,13340880⟩⟩,
        ⟨⟨true,1421245⟩,⟨true,1411408⟩⟩, ⟨⟨false,151354⟩,⟨false,152690⟩⟩,
        ⟨⟨true,16589⟩,⟨true,16261⟩⟩, ⟨⟨false,1678⟩,⟨false,1897⟩⟩, ⟨⟨true,307⟩,⟨true,106⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12919459165316⟩,⟨false,12932829857820⟩⟩, [
        ⟨⟨false,12860340044023⟩,⟨false,12873731063385⟩⟩,
        ⟨⟨true,1210665247811⟩,⟨true,1208350315059⟩⟩,
        ⟨⟨false,117752736645⟩,⟨false,118077564814⟩⟩,
        ⟨⟨true,11837809380⟩,⟨true,11795526314⟩⟩, ⟨⟨false,1206566660⟩,⟨false,1211880860⟩⟩,
        ⟨⟨true,126081673⟩,⟨true,125426291⟩⟩, ⟨⟨false,13204669⟩,⟨false,13284687⟩⟩,
        ⟨⟨true,1414146⟩,⟨true,1404288⟩⟩, ⟨⟨false,150503⟩,⟨false,151881⟩⟩,
        ⟨⟨true,16523⟩,⟨true,16152⟩⟩, ⟨⟨false,1653⟩,⟨false,1917⟩⟩, ⟨⟨true,338⟩,⟨true,89⟩⟩], [
        ⟨⟨false,12919459165316⟩,⟨false,12932829857820⟩⟩,
        ⟨⟨true,1216590890735⟩,⟨true,1214272820901⟩⟩,
        ⟨⟨false,118358587111⟩,⟨false,118684253224⟩⟩,
        ⟨⟨true,11900932829⟩,⟨true,11858509514⟩⟩, ⟨⟨false,1213197746⟩,⟨false,1218532279⟩⟩,
        ⟨⟨true,126789705⟩,⟨true,126131568⟩⟩, ⟨⟨false,13280301⟩,⟨false,13360693⟩⟩,
        ⟨⟨true,1422357⟩,⟨true,1412459⟩⟩, ⟨⟨false,151390⟩,⟨false,152775⟩⟩,
        ⟨⟨true,16621⟩,⟨true,16245⟩⟩, ⟨⟨false,1662⟩,⟨false,1929⟩⟩, ⟨⟨true,339⟩,⟨true,90⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13413737850490⟩,⟨false,13427337322086⟩⟩, [
        ⟨⟨false,13354246832320⟩,⟨false,13367867456847⟩⟩,
        ⟨⟨true,1229728809781⟩,⟨true,1227373569497⟩⟩,
        ⟨⟨false,118493989661⟩,⟨false,118821664496⟩⟩,
        ⟨⟨true,11867176551⟩,⟨true,11824729049⟩⟩, ⟨⟨false,1207729031⟩,⟨false,1213051966⟩⟩,
        ⟨⟨true,126128838⟩,⟨true,125472988⟩⟩, ⟨⟨false,13206541⟩,⟨false,13286625⟩⟩,
        ⟨⟨true,1414247⟩,⟨true,1404341⟩⟩, ⟨⟨false,150487⟩,⟨false,151913⟩⟩,
        ⟨⟨true,16555⟩,⟨true,16136⟩⟩, ⟨⟨false,1637⟩,⟨false,1949⟩⟩, ⟨⟨true,370⟩,⟨true,73⟩⟩], [
        ⟨⟨false,13413737850490⟩,⟨false,13427337322086⟩⟩,
        ⟨⟨true,1235669098041⟩,⟨true,1233310726606⟩⟩,
        ⟨⟨false,119100423301⟩,⟨false,119428936944⟩⟩,
        ⟨⟨true,11930323509⟩,⟨true,11887735685⟩⟩, ⟨⟨false,1214361066⟩,⟨false,1219704340⟩⟩,
        ⟨⟨true,126836911⟩,⟨true,126178301⟩⟩, ⟨⟨false,13282173⟩,⟨false,13362633⟩⟩,
        ⟨⟨true,1422459⟩,⟨true,1412512⟩⟩, ⟨⟨false,151374⟩,⟨false,152807⟩⟩,
        ⟨⟨true,16653⟩,⟨true,16229⟩⟩, ⟨⟨false,1646⟩,⟨false,1961⟩⟩, ⟨⟨true,371⟩,⟨true,74⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13713175844318⟩,⟨false,13726869561034⟩⟩, [
        ⟨⟨false,13653596158654⟩,⟨false,13667311339712⟩⟩,
        ⟨⟨true,1236909310788⟩,⟨true,1234533909251⟩⟩,
        ⟨⟨false,118670504265⟩,⟨false,118999139043⟩⟩,
        ⟨⟨true,11871682115⟩,⟨true,11829198001⟩⟩, ⟨⟨false,1207844793⟩,⟨false,1213169038⟩⟩,
        ⟨⟨true,126131961⟩,⟨true,125476027⟩⟩, ⟨⟨false,13206600⟩,⟨false,13286733⟩⟩,
        ⟨⟨true,1414279⟩,⟨true,1404325⟩⟩, ⟨⟨false,150471⟩,⟨false,151945⟩⟩,
        ⟨⟨true,16587⟩,⟨true,16120⟩⟩, ⟨⟨false,1621⟩,⟨false,1981⟩⟩, ⟨⟨true,402⟩,⟨true,57⟩⟩], [
        ⟨⟨false,13713175844318⟩,⟨false,13726869561034⟩⟩,
        ⟨⟨true,1242851842337⟩,⟨true,1240473311069⟩⟩,
        ⟨⟨false,119276996054⟩,⟨false,119606469777⟩⟩,
        ⟨⟨true,11934830617⟩,⟨true,11892206175⟩⟩, ⟨⟨false,1214476870⟩,⟨false,1219821453⟩⟩,
        ⟨⟨true,126840035⟩,⟨true,126181341⟩⟩, ⟨⟨false,13282232⟩,⟨false,13362741⟩⟩,
        ⟨⟨true,1422491⟩,⟨true,1412496⟩⟩, ⟨⟨false,151358⟩,⟨false,152839⟩⟩,
        ⟨⟨true,16685⟩,⟨true,16213⟩⟩, ⟨⟨false,1630⟩,⟨false,1993⟩⟩, ⟨⟨true,403⟩,⟨true,58⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13893017528211⟩,⟨false,13906741223902⟩⟩, [
        ⟨⟨false,13833428484749⟩,⟨false,13847173708412⟩⟩,
        ⟨⟨true,1238581617614⟩,⟨true,1236195895146⟩⟩,
        ⟨⟨false,118689046642⟩,⟨false,119017899170⟩⟩,
        ⟨⟨true,11871913854⟩,⟨true,11829425722⟩⟩, ⟨⟨false,1207847729⟩,⟨false,1213172082⟩⟩,
        ⟨⟨true,126132028⟩,⟨true,125476046⟩⟩, ⟨⟨false,13206584⟩,⟨false,13286765⟩⟩,
        ⟨⟨true,1414311⟩,⟨true,1404309⟩⟩, ⟨⟨false,150455⟩,⟨false,151977⟩⟩,
        ⟨⟨true,16619⟩,⟨true,16104⟩⟩, ⟨⟨false,1605⟩,⟨false,2013⟩⟩, ⟨⟨true,434⟩,⟨true,41⟩⟩], [
        ⟨⟨false,13893017528211⟩,⟨false,13906741223902⟩⟩,
        ⟨⟨true,1244524264040⟩,⟨true,1242135411824⟩⟩,
        ⟨⟨false,119295539921⟩,⟨false,119625231403⟩⟩,
        ⟨⟨true,11935062376⟩,⟨true,11892433914⟩⟩, ⟨⟨false,1214479806⟩,⟨false,1219824497⟩⟩,
        ⟨⟨true,126840102⟩,⟨true,126181360⟩⟩, ⟨⟨false,13282216⟩,⟨false,13362773⟩⟩,
        ⟨⟨true,1422523⟩,⟨true,1412480⟩⟩, ⟨⟨false,151342⟩,⟨false,152871⟩⟩,
        ⟨⟨true,16717⟩,⟨true,16197⟩⟩, ⟨⟨false,1614⟩,⟨false,2025⟩⟩, ⟨⟨true,435⟩,⟨true,42⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14000093529561⟩,⟨false,14013834075470⟩⟩, [
        ⟨⟨false,13940501896690⟩,⟨false,13954263996703⟩⟩,
        ⟨⟨true,1237996584169⟩,⟨true,1235604915641⟩⟩,
        ⟨⟨false,118694162760⟩,⟨false,119023088193⟩⟩,
        ⟨⟨true,11871863461⟩,⟨true,11829374274⟩⟩, ⟨⟨false,1207848243⟩,⟨false,1213172655⟩⟩,
        ⟨⟨true,126132043⟩,⟨true,125476011⟩⟩, ⟨⟨false,13206568⟩,⟨false,13286797⟩⟩,
        ⟨⟨true,1414328⟩,⟨true,1404278⟩⟩, ⟨⟨false,150439⟩,⟨false,152009⟩⟩,
        ⟨⟨true,16636⟩,⟨true,16073⟩⟩, ⟨⟨false,1589⟩,⟨false,2045⟩⟩, ⟨⟨true,451⟩,⟨true,10⟩⟩], [
        ⟨⟨false,14000093529561⟩,⟨false,14013834075470⟩⟩,
        ⟨⟨true,1243939205021⟩,⟨true,1241544406972⟩⟩,
        ⟨⟨false,119300656307⟩,⟨false,119630420699⟩⟩,
        ⟨⟨true,11935011980⟩,⟨true,11892382462⟩⟩, ⟨⟨false,1214480320⟩,⟨false,1219825070⟩⟩,
        ⟨⟨true,126840117⟩,⟨true,126181325⟩⟩, ⟨⟨false,13282200⟩,⟨false,13362805⟩⟩,
        ⟨⟨true,1422540⟩,⟨true,1412449⟩⟩, ⟨⟨false,151326⟩,⟨false,152903⟩⟩,
        ⟨⟨true,16734⟩,⟨true,16166⟩⟩, ⟨⟨false,1598⟩,⟨false,2057⟩⟩, ⟨⟨true,452⟩,⟨true,11⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14063291915813⟩,⟨false,14077052408030⟩⟩, [
        ⟨⟨false,14003686610495⟩,⟨false,14017468724899⟩⟩,
        ⟨⟨true,1236713633556⟩,⟨true,1234318008926⟩⟩,
        ⟨⟨false,118721361251⟩,⟨false,119050436486⟩⟩,
        ⟨⟨true,11871263808⟩,⟨true,11828769708⟩⟩, ⟨⟨false,1207861911⟩,⟨false,1213186507⟩⟩,
        ⟨⟨true,126131746⟩,⟨true,125475663⟩⟩, ⟨⟨false,13206555⟩,⟨false,13286832⟩⟩,
        ⟨⟨true,1414344⟩,⟨true,1404246⟩⟩, ⟨⟨false,150423⟩,⟨false,152041⟩⟩,
        ⟨⟨true,16652⟩,⟨true,16041⟩⟩, ⟨⟨false,1573⟩,⟨false,2077⟩⟩, ⟨⟨true,467⟩,⟨false,22⟩⟩], [
        ⟨⟨false,14063291915813⟩,⟨false,14077052408030⟩⟩,
        ⟨⟨true,1242655952922⟩,⟨true,1240257199559⟩⟩,
        ⟨⟨false,119327861682⟩,⟨false,119657775868⟩⟩,
        ⟨⟨true,11934412166⟩,⟨true,11891777735⟩⟩, ⟨⟨false,1214493991⟩,⟨false,1219838925⟩⟩,
        ⟨⟨true,126839820⟩,⟨true,126180977⟩⟩, ⟨⟨false,13282187⟩,⟨false,13362840⟩⟩,
        ⟨⟨true,1422556⟩,⟨true,1412417⟩⟩, ⟨⟨false,151310⟩,⟨false,152935⟩⟩,
        ⟨⟨true,16750⟩,⟨true,16134⟩⟩, ⟨⟨false,1582⟩,⟨false,2089⟩⟩, ⟨⟨true,468⟩,⟨false,21⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14100271949298⟩,⟨false,14114050131818⟩⟩, [
        ⟨⟨false,14040643290533⟩,⟨false,14054443164553⟩⟩,
        ⟨⟨true,1235411800302⟩,⟨true,1233013426788⟩⟩,
        ⟨⟨false,118767895425⟩,⟨false,119097146392⟩⟩,
        ⟨⟨true,11869576325⟩,⟨true,11827073202⟩⟩, ⟨⟨false,1207923934⟩,⟨false,1213249001⟩⟩,
        ⟨⟨true,126129460⟩,⟨true,125473310⟩⟩, ⟨⟨false,13206620⟩,⟨false,13286946⟩⟩,
        ⟨⟨true,1414360⟩,⟨true,1404214⟩⟩, ⟨⟨false,150407⟩,⟨false,152073⟩⟩,
        ⟨⟨true,16668⟩,⟨true,16009⟩⟩, ⟨⟨false,1557⟩,⟨false,2109⟩⟩, ⟨⟨true,483⟩,⟨false,54⟩⟩], [
        ⟨⟨false,14100271949298⟩,⟨false,14114050131818⟩⟩,
        ⟨⟨true,1241353272860⟩,⟨true,1238951771658⟩⟩,
        ⟨⟨false,119374426994⟩,⟨false,119704516915⟩⟩,
        ⟨⟨true,11932723524⟩,⟨true,11890080066⟩⟩, ⟨⟨false,1214556058⟩,⟨false,1219901464⟩⟩,
        ⟨⟨true,126837533⟩,⟨true,126178623⟩⟩, ⟨⟨false,13282252⟩,⟨false,13362954⟩⟩,
        ⟨⟨true,1422572⟩,⟨true,1412385⟩⟩, ⟨⟨false,151294⟩,⟨false,152967⟩⟩,
        ⟨⟨true,16766⟩,⟨true,16102⟩⟩, ⟨⟨false,1566⟩,⟨false,2121⟩⟩, ⟨⟨true,484⟩,⟨false,53⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14121724358712⟩,⟨false,14135516391981⟩⟩, [
        ⟨⟨false,14062068391593⟩,⟨false,14075882170217⟩⟩,
        ⟨⟨true,1234335687669⟩,⟨true,1231935362010⟩⟩,
        ⟨⟨false,118822338198⟩,⟨false,119151757958⟩⟩,
        ⟨⟨true,11866801783⟩,⟨true,11824286638⟩⟩, ⟨⟨false,1208066333⟩,⟨false,1213392226⟩⟩,
        ⟨⟨true,126122122⟩,⟨true,125465875⟩⟩, ⟨⟨false,13206978⟩,⟨false,13287357⟩⟩,
        ⟨⟨true,1414364⟩,⟨true,1404170⟩⟩, ⟨⟨false,150391⟩,⟨false,152105⟩⟩,
        ⟨⟨true,16684⟩,⟨true,15977⟩⟩, ⟨⟨false,1541⟩,⟨false,2141⟩⟩, ⟨⟨true,499⟩,⟨false,86⟩⟩], [
        ⟨⟨false,14121724358712⟩,⟨false,14135516391981⟩⟩,
        ⟨⟨true,1240275768578⟩,⟨true,1237872316136⟩⟩,
        ⟨⟨false,119428941198⟩,⟨false,119759199954⟩⟩,
        ⟨⟨true,11929945290⟩,⟨true,11887289806⟩⟩, ⟨⟨false,1214698649⟩,⟨false,1220044879⟩⟩,
        ⟨⟨true,126830185⟩,⟨true,126171177⟩⟩, ⟨⟨false,13282610⟩,⟨false,13363366⟩⟩,
        ⟨⟨true,1422576⟩,⟨true,1412341⟩⟩, ⟨⟨false,151278⟩,⟨false,152999⟩⟩,
        ⟨⟨true,16782⟩,⟨true,16070⟩⟩, ⟨⟨false,1550⟩,⟨false,2153⟩⟩, ⟨⟨true,500⟩,⟨false,85⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14134062005071⟩,⟨false,14147864123668⟩⟩, [
        ⟨⟨false,14074379588372⟩,⟨false,14088203487611⟩⟩,
        ⟨⟨true,1233531697816⟩,⟨true,1231129957587⟩⟩,
        ⟨⟨false,118875070743⟩,⟨false,119204637954⟩⟩,
        ⟨⟨true,11863327970⟩,⟨true,11820799518⟩⟩, ⟨⟨false,1208296159⟩,⟨false,1213623194⟩⟩,
        ⟨⟨true,126106870⟩,⟨true,125450489⟩⟩, ⟨⟨false,13207976⟩,⟨false,13288407⟩⟩,
        ⟨⟨true,1414319⟩,⟨true,1404077⟩⟩, ⟨⟨false,150375⟩,⟨false,152137⟩⟩,
        ⟨⟨true,16700⟩,⟨true,15945⟩⟩, ⟨⟨false,1525⟩,⟨false,2173⟩⟩, ⟨⟨true,515⟩,⟨false,118⟩⟩], [
        ⟨⟨false,14134062005071⟩,⟨false,14147864123668⟩⟩,
        ⟨⟨true,1239470036283⟩,⟨true,1237065169859⟩⟩,
        ⟨⟨false,119481789027⟩,⟨false,119812195315⟩⟩,
        ⟨⟨true,11926463816⟩,⟨true,11883795012⟩⟩, ⟨⟨false,1214928986⟩,⟨false,1220276362⟩⟩,
        ⟨⟨true,126814900⟩,⟨true,126155759⟩⟩, ⟨⟨false,13283608⟩,⟨false,13364417⟩⟩,
        ⟨⟨true,1422531⟩,⟨true,1412248⟩⟩, ⟨⟨false,151262⟩,⟨false,153031⟩⟩,
        ⟨⟨true,16798⟩,⟨true,16038⟩⟩, ⟨⟨false,1534⟩,⟨false,2185⟩⟩, ⟨⟨true,516⟩,⟨false,117⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14141096550219⟩,⟨false,14154905659450⟩⟩, [
        ⟨⟨false,14081391292880⟩,⟨false,14095222202368⟩⟩,
        ⟨⟨true,1232967521790⟩,⟨true,1230564761412⟩⟩,
        ⟨⟨false,118920596748⟩,⟨false,119250285335⟩⟩,
        ⟨⟨true,11859643619⟩,⟨true,11817102005⟩⟩, ⟨⟨false,1208595189⟩,⟨false,1213923582⟩⟩,
        ⟨⟨true,126082552⟩,⟨true,125425996⟩⟩, ⟨⟨false,13209938⟩,⟨false,13290430⟩⟩,
        ⟨⟨true,1414181⟩,⟨true,1403891⟩⟩, ⟨⟨false,150363⟩,⟨false,152174⟩⟩,
        ⟨⟨true,16716⟩,⟨true,15913⟩⟩, ⟨⟨false,1509⟩,⟨false,2205⟩⟩, ⟨⟨true,531⟩,⟨false,150⟩⟩], [
        ⟨⟨false,14141096550219⟩,⟨false,14154905659450⟩⟩,
        ⟨⟨true,1238904011735⟩,⟨true,1236498125172⟩⟩,
        ⟨⟨false,119527465060⟩,⟨false,119857992874⟩⟩,
        ⟨⟨true,11922767250⟩,⟨true,11880085264⟩⟩, ⟨⟨false,1215229012⟩,⟨false,1220577749⟩⟩,
        ⟨⟨true,126790499⟩,⟨true,126131182⟩⟩, ⟨⟨false,13285580⟩,⟨false,13366446⟩⟩,
        ⟨⟨true,1422393⟩,⟨true,1412060⟩⟩, ⟨⟨false,151250⟩,⟨false,153068⟩⟩,
        ⟨⟨true,16814⟩,⟨true,16006⟩⟩, ⟨⟨false,1518⟩,⟨false,2217⟩⟩, ⟨⟨true,532⟩,⟨false,149⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14145072923866⟩,⟨false,14158886703721⟩⟩, [
        ⟨⟨false,14085349434745⟩,⟨false,14099185023550⟩⟩,
        ⟨⟨true,1232588744414⟩,⟨true,1230185262470⟩⟩,
        ⟨⟨false,118956919259⟩,⟨false,119286703958⟩⟩,
        ⟨⟨true,11856153352⟩,⟨true,11813599677⟩⟩, ⟨⟨false,1208931262⟩,⟨false,1214261112⟩⟩,
        ⟨⟨true,126050145⟩,⟨true,125393381⟩⟩, ⟨⟨false,13213049⟩,⟨false,13293608⟩⟩,
        ⟨⟨true,1413902⟩,⟨true,1403562⟩⟩, ⟨⟨false,150369⟩,⟨false,152228⟩⟩,
        ⟨⟨true,16732⟩,⟨true,15881⟩⟩, ⟨⟨false,1493⟩,⟨false,2237⟩⟩, ⟨⟨true,547⟩,⟨false,182⟩⟩], [
        ⟨⟨false,14145072923866⟩,⟨false,14158886703721⟩⟩,
        ⟨⟨true,1238523482386⟩,⟨true,1236116873769⟩⟩,
        ⟨⟨false,119563956273⟩,⟨false,119894580383⟩⟩,
        ⟨⟨true,11919260705⟩,⟨true,11876566625⟩⟩, ⟨⟨false,1215566660⟩,⟨false,1220916854⟩⟩,
        ⟨⟨true,126757938⟩,⟨true,126098411⟩⟩, ⟨⟨false,13288707⟩,⟨false,13369639⟩⟩,
        ⟨⟨true,1422112⟩,⟨true,1411728⟩⟩, ⟨⟨false,151256⟩,⟨false,153122⟩⟩,
        ⟨⟨true,16830⟩,⟨true,15974⟩⟩, ⟨⟨false,1502⟩,⟨false,2249⟩⟩, ⟨⟨true,548⟩,⟨false,181⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14147301286215⟩,⟨false,14161118096552⟩⟩, [
        ⟨⟨false,14087564069065⟩,⟨false,14101402690348⟩⟩,
        ⟨⟨true,1232342906726⟩,⟨true,1229938925513⟩⟩,
        ⟨⟨false,118984251156⟩,⟨false,119314109812⟩⟩,
        ⟨⟨true,11853109934⟩,⟨true,11810545835⟩⟩, ⟨⟨false,1209270664⟩,⟨false,1214601952⟩⟩,
        ⟨⟨true,126012256⟩,⟨true,125355261⟩⟩, ⟨⟨false,13217266⟩,⟨false,13297899⟩⟩,
        ⟨⟨true,1413451⟩,⟨true,1403059⟩⟩, ⟨⟨false,150398⟩,⟨false,152305⟩⟩,
        ⟨⟨true,16748⟩,⟨true,15849⟩⟩, ⟨⟨false,1477⟩,⟨false,2269⟩⟩, ⟨⟨true,563⟩,⟨false,214⟩⟩], [
        ⟨⟨false,14147301286215⟩,⟨false,14161118096552⟩⟩,
        ⟨⟨true,1238276116036⟩,⟨true,1235869007326⟩⟩,
        ⟨⟨false,119591458656⟩,⟨false,119922156936⟩⟩,
        ⟨⟨true,11916198240⟩,⟨true,11873493704⟩⟩, ⟨⟨false,1215908191⟩,⟨false,1221259832⟩⟩,
        ⟨⟨true,126719807⟩,⟨true,126060050⟩⟩, ⟨⟨false,13292952⟩,⟨false,13373953⟩⟩,
        ⟨⟨true,1421657⟩,⟨true,1411223⟩⟩, ⟨⟨false,151285⟩,⟨false,153199⟩⟩,
        ⟨⟨true,16846⟩,⟨true,15942⟩⟩, ⟨⟨false,1486⟩,⟨false,2281⟩⟩, ⟨⟨true,564⟩,⟨false,213⟩⟩,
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
        (hz : (⟨⟨false,88353612946⟩,⟨false,98170681051⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,88353612946⟩,⟨false,98170681051⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z60B1
