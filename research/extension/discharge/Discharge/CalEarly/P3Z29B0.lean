import Discharge.CalEarly.P3Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z29B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z29D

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

private def midA : Iv := ⟨⟨false,22452664246897⟩,⟨false,22454702835232⟩⟩
private def halfA : Iv := ⟨⟨false,4007903675302⟩,⟨false,4007966952023⟩⟩
private def midB : Iv := ⟨⟨false,30616311575308⟩,⟨false,30617362507835⟩⟩
private def halfB : Iv := ⟨⟨false,4154692720581⟩,⟨false,4155743653108⟩⟩
private def midDiff : Iv := ⟨⟨true,8163647328412⟩,⟨true,8162659672601⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134714554580⟩,⟨true,4134662207102⟩⟩,
    ⟨⟨false,131943214321⟩,⟨false,131944139884⟩⟩, ⟨⟨false,1169400709⟩,⟨false,1169491578⟩⟩,
    ⟨⟨true,13626200⟩,⟨true,13626070⟩⟩, ⟨⟨true,1037968⟩,⟨true,1037875⟩⟩,
    ⟨⟨false,10977⟩,⟨false,10981⟩⟩, ⟨⟨false,1339⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134660137188⟩,⟨false,4134716660418⟩⟩,
    ⟨⟨false,132178295803⟩,⟨false,132214308408⟩⟩, ⟨⟨false,1462511025⟩,⟨false,1463181607⟩⟩,
    ⟨⟨true,12553476⟩,⟨true,12540815⟩⟩, ⟨⟨true,1319746⟩,⟨true,1318473⟩⟩,
    ⟨⟨false,5730⟩,⟨false,5755⟩⟩, ⟨⟨false,2037⟩,⟨false,2047⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1780411429579⟩,⟨false,1780994524974⟩⟩, [
        ⟨⟨false,1769252995272⟩,⟨false,1769841359558⟩⟩,
        ⟨⟨true,198327104095⟩,⟨true,198170147199⟩⟩,
        ⟨⟨false,22227161118⟩,⟨false,22255205505⟩⟩, ⟨⟨true,2500794898⟩,⟨true,2496446798⟩⟩,
        ⟨⟨false,280767820⟩,⟨false,281394550⟩⟩, ⟨⟨true,31705744⟩,⟨true,31619294⟩⟩,
        ⟨⟨false,3565562⟩,⟨false,3577165⟩⟩, ⟨⟨true,404132⟩,⟨true,402583⟩⟩,
        ⟨⟨false,45501⟩,⟨false,45729⟩⟩, ⟨⟨true,5201⟩,⟨true,5129⟩⟩,
        ⟨⟨false,557⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1780411429579⟩,⟨false,1780994524974⟩⟩,
        ⟨⟨true,199580385447⟩,⟨true,199423418360⟩⟩,
        ⟨⟨false,22368113875⟩,⟨false,22396228537⟩⟩, ⟨⟨true,2516684603⟩,⟨true,2512320642⟩⟩,
        ⟨⟨false,282557864⟩,⟨false,283187295⟩⟩, ⟨⟨true,31908273⟩,⟨true,31821414⟩⟩,
        ⟨⟨false,3588413⟩,⟨false,3600070⟩⟩, ⟨⟨true,406725⟩,⟨true,405170⟩⟩,
        ⟨⟨false,45795⟩,⟨false,46019⟩⟩, ⟨⟨true,5234⟩,⟨true,5161⟩⟩,
        ⟨⟨false,564⟩,⟨false,616⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3081251392009⟩,⟨false,3082211170896⟩⟩, [
        ⟨⟨false,3063907874048⟩,⟨false,3064876773205⟩⟩,
        ⟨⟨true,324651375785⟩,⟨true,324390749665⟩⟩,
        ⟨⟨false,34555435745⟩,⟨false,34600272301⟩⟩, ⟨⟨true,3709424934⟩,⟨true,3702765125⟩⟩,
        ⟨⟨false,399017300⟩,⟨false,399937813⟩⟩, ⟨⟨true,43353253⟩,⟨true,43231170⟩⟩,
        ⟨⟨false,4707795⟩,⟨false,4723611⟩⟩, ⟨⟨true,517182⟩,⟨true,515119⟩⟩,
        ⟨⟨false,56590⟩,⟨false,56911⟩⟩, ⟨⟨true,6330⟩,⟨true,6203⟩⟩,
        ⟨⟨false,641⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3081251392009⟩,⟨false,3082211170896⟩⟩,
        ⟨⟨true,326509829605⟩,⟨true,326249234213⟩⟩,
        ⟨⟨false,34755715073⟩,⟨false,34800651609⟩⟩, ⟨⟨true,3731146754⟩,⟨true,3724464779⟩⟩,
        ⟨⟨false,401380427⟩,⟨false,402304603⟩⟩, ⟨⟨true,43612382⟩,⟨true,43489762⟩⟩,
        ⟨⟨false,4736221⟩,⟨false,4752104⟩⟩, ⟨⟨true,520328⟩,⟨true,518258⟩⟩,
        ⟨⟨false,56937⟩,⟨false,57256⟩⟩, ⟨⟨true,6367⟩,⟨true,6239⟩⟩,
        ⟨⟨false,648⟩,⟨false,752⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4023842118333⟩,⟨false,4025039128036⟩⟩, [
        ⟨⟨false,4003252362503⟩,⟨false,4004461130185⟩⟩,
        ⟨⟨true,402600584454⟩,⟨true,402271798893⟩⟩,
        ⟨⟨false,41029081066⟩,⟨false,41083713060⟩⟩, ⟨⟨true,4250057673⟩,⟨true,4242227535⟩⟩,
        ⟨⟨false,444083455⟩,⟨false,445132172⟩⟩, ⟨⟨true,47140575⟩,⟨true,47005104⟩⟩,
        ⟨⟨false,5024574⟩,⟨false,5041766⟩⟩, ⟨⟨true,543982⟩,⟨true,541757⟩⟩,
        ⟨⟨false,58813⟩,⟨false,59195⟩⟩, ⟨⟨true,6545⟩,⟨true,6367⟩⟩,
        ⟨⟨false,632⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4023842118333⟩,⟨false,4025039128036⟩⟩,
        ⟨⟨true,404729514198⟩,⟨true,404400801113⟩⟩,
        ⟨⟨false,41251959338⟩,⟨false,41306703104⟩⟩, ⟨⟨true,4273674297⟩,⟨true,4265819694⟩⟩,
        ⟨⟨false,446605442⟩,⟨false,447658131⟩⟩, ⟨⟨true,47413102⟩,⟨true,47277066⟩⟩,
        ⟨⟨false,5054125⟩,⟨false,5071390⟩⟩, ⟨⟨true,547225⟩,⟨true,544992⟩⟩,
        ⟨⟨false,59168⟩,⟨false,59551⟩⟩, ⟨⟨true,6582⟩,⟨true,6403⟩⟩,
        ⟨⟨false,639⟩,⟨false,793⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4701200096245⟩,⟨false,4702541949839⟩⟩, [
        ⟨⟨false,4679026003266⟩,⟨false,4680381305767⟩⟩,
        ⟨⟨true,448771743458⟩,⟨true,448398219693⟩⟩,
        ⟨⟨false,44189540984⟩,⟨false,44249700429⟩⟩, ⟨⟨true,4467969020⟩,⟨true,4459583693⟩⟩,
        ⟨⟨false,459086419⟩,⟨false,460185967⟩⟩, ⟨⟨true,48184261⟩,⟨true,48044349⟩⟩,
        ⟨⟨false,5096795⟩,⟨false,5114391⟩⟩, ⟨⟨true,549074⟩,⟨true,546774⟩⟩,
        ⟨⟨false,59140⟩,⟨false,59574⟩⟩, ⟨⟨true,6594⟩,⟨true,6368⟩⟩,
        ⟨⟨false,616⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4701200096245⟩,⟨false,4702541949839⟩⟩,
        ⟨⟨true,451009606265⟩,⟨true,450636183044⟩⟩,
        ⟨⟨false,44419940327⟩,⟨false,44480215889⟩⟩, ⟨⟨true,4492107381⟩,⟨true,4483696843⟩⟩,
        ⟨⟨false,461644620⟩,⟨false,462748225⟩⟩, ⟨⟨true,48459323⟩,⟨true,48318836⟩⟩,
        ⟨⟨false,5126523⟩,⟨false,5144192⟩⟩, ⟨⟨true,552328⟩,⟨true,550020⟩⟩,
        ⟨⟨false,59496⟩,⟨false,59930⟩⟩, ⟨⟨true,6631⟩,⟨true,6404⟩⟩,
        ⟨⟨false,623⟩,⟨false,825⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5183935479334⟩,⟨false,5185362313759⟩⟩, [
        ⟨⟨false,5161064532646⟩,⟨false,5162505817122⟩⟩,
        ⟨⟨true,474607366752⟩,⟨true,474204456077⟩⟩,
        ⟨⟨false,45579731008⟩,⟨false,45642864195⟩⟩, ⟨⟨true,4543553566⟩,⟨true,4534928642⟩⟩,
        ⟨⟨false,463193863⟩,⟨false,464310940⟩⟩, ⟨⟨true,48410668⟩,⟨true,48269512⟩⟩,
        ⟨⟨false,5109188⟩,⟨false,5126902⟩⟩, ⟨⟨true,549791⟩,⟨true,547437⟩⟩,
        ⟨⟨false,59154⟩,⟨false,59636⟩⟩, ⟨⟨true,6626⟩,⟨true,6352⟩⟩,
        ⟨⟨false,600⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5183935479334⟩,⟨false,5185362313759⟩⟩,
        ⟨⟨true,476882982877⟩,⟨true,476480187268⟩⟩,
        ⟨⟨false,45812189281⟩,⟨false,45875440041⟩⟩, ⟨⟨true,4567805008⟩,⟨true,4559154670⟩⟩,
        ⟨⟨false,465758282⟩,⟨false,466879440⟩⟩, ⟨⟨true,48686074⟩,⟨true,48544343⟩⟩,
        ⟨⟨false,5138934⟩,⟨false,5156720⟩⟩, ⟨⟨true,553045⟩,⟨true,550685⟩⟩,
        ⟨⟨false,59510⟩,⟨false,59992⟩⟩, ⟨⟨true,6663⟩,⟨true,6388⟩⟩,
        ⟨⟨false,607⟩,⟨false,857⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5525125098060⟩,⟨false,5526599115808⟩⟩, [
        ⟨⟨false,5501994424034⟩,⟨false,5503483422284⟩⟩,
        ⟨⟨true,487836304040⟩,⟨true,487414013114⟩⟩,
        ⟨⟨false,46097707475⟩,⟨false,46162323220⟩⟩, ⟨⟨true,4564186078⟩,⟨true,4555472279⟩⟩,
        ⟨⟨false,464017397⟩,⟨false,465139333⟩⟩, ⟨⟨true,48444280⟩,⟨true,48302840⟩⟩,
        ⟨⟨false,5110527⟩,⟨false,5128300⟩⟩, ⟨⟨true,549871⟩,⟨true,547468⟩⟩,
        ⟨⟨false,59138⟩,⟨false,59668⟩⟩, ⟨⟨true,6658⟩,⟨true,6336⟩⟩,
        ⟨⟨false,584⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5525125098060⟩,⟨false,5526599115808⟩⟩,
        ⟨⟨true,490122215569⟩,⟨true,489700045315⟩⟩,
        ⟨⟨false,46330578691⟩,⟨false,46395312427⟩⟩, ⟨⟨true,4588454289⟩,⟨true,4579715025⟩⟩,
        ⟨⟨false,466582502⟩,⟨false,467708517⟩⟩, ⟨⟨true,48719709⟩,⟨true,48577701⟩⟩,
        ⟨⟨false,5140275⟩,⟨false,5158119⟩⟩, ⟨⟨true,553125⟩,⟨true,550716⟩⟩,
        ⟨⟨false,59494⟩,⟨false,60024⟩⟩, ⟨⟨true,6695⟩,⟨true,6372⟩⟩,
        ⟨⟨false,591⟩,⟨false,889⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5764279444230⟩,⟨false,5765777517955⟩⟩, [
        ⟨⟨false,5741078089987⟩,⟨false,5742591374624⟩⟩,
        ⟨⟨true,493560355238⟩,⟨true,493125188929⟩⟩,
        ⟨⟨false,46238495130⟩,⟨false,46303749069⟩⟩, ⟨⟨true,4567779871⟩,⟨true,4559041288⟩⟩,
        ⟨⟨false,464110073⟩,⟨false,465232917⟩⟩, ⟨⟨true,48446787⟩,⟨true,48305277⟩⟩,
        ⟨⟨false,5110569⟩,⟨false,5128391⟩⟩, ⟨⟨true,549903⟩,⟨true,547452⟩⟩,
        ⟨⟨false,59122⟩,⟨false,59700⟩⟩, ⟨⟨true,6690⟩,⟨true,6320⟩⟩,
        ⟨⟨false,568⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5764279444230⟩,⟨false,5765777517955⟩⟩,
        ⟨⟨true,495848057135⟩,⟨true,495413012768⟩⟩,
        ⟨⟨false,46471412874⟩,⟨false,46536784893⟩⟩, ⟨⟨true,4592049320⟩,⟨true,4583285266⟩⟩,
        ⟨⟨false,466675208⟩,⟨false,467802138⟩⟩, ⟨⟨true,48722217⟩,⟨true,48580141⟩⟩,
        ⟨⟨false,5140317⟩,⟨false,5158210⟩⟩, ⟨⟨true,553157⟩,⟨true,550700⟩⟩,
        ⟨⟨false,59478⟩,⟨false,60056⟩⟩, ⟨⟨true,6727⟩,⟨true,6356⟩⟩,
        ⟨⟨false,575⟩,⟨false,921⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5930527486324⟩,⟨false,5932036022287⟩⟩, [
        ⟨⟨false,5907317853986⟩,⟨false,5908841654925⟩⟩,
        ⟨⟨true,495058909624⟩,⟨true,494615100065⟩⟩,
        ⟨⟨false,46254906685⟩,⟨false,46320340507⟩⟩, ⟨⟨true,4567983339⟩,⟨true,4559241450⟩⟩,
        ⟨⟨false,464112642⟩,⟨false,465235581⟩⟩, ⟨⟨true,48446850⟩,⟨true,48305291⟩⟩,
        ⟨⟨false,5110553⟩,⟨false,5128423⟩⟩, ⟨⟨true,549935⟩,⟨true,547436⟩⟩,
        ⟨⟨false,59106⟩,⟨false,59732⟩⟩, ⟨⟨true,6722⟩,⟨true,6304⟩⟩,
        ⟨⟨false,552⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5930527486324⟩,⟨false,5932036022287⟩⟩,
        ⟨⟨true,497346712438⟩,⟨true,496903024807⟩⟩,
        ⟨⟨false,46487825727⟩,⟨false,46553377646⟩⟩, ⟨⟨true,4592252805⟩,⟨true,4583485445⟩⟩,
        ⟨⟨false,466677777⟩,⟨false,467804803⟩⟩, ⟨⟨true,48722280⟩,⟨true,48580155⟩⟩,
        ⟨⟨false,5140301⟩,⟨false,5158242⟩⟩, ⟨⟨true,553189⟩,⟨true,550684⟩⟩,
        ⟨⟨false,59462⟩,⟨false,60088⟩⟩, ⟨⟨true,6759⟩,⟨true,6340⟩⟩,
        ⟨⟨false,559⟩,⟨false,953⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6045137484424⟩,⟨false,6046653191077⟩⟩, [
        ⟨⟨false,6021924704596⟩,⟨false,6023455703904⟩⟩,
        ⟨⟨true,494373718024⟩,⟨true,493924020278⟩⟩,
        ⟨⟨false,46261133983⟩,⟨false,46326647492⟩⟩, ⟨⟨true,4567919453⟩,⟨true,4559176347⟩⟩,
        ⟨⟨false,464113328⟩,⟨false,465236325⟩⟩, ⟨⟨true,48446863⟩,⟨true,48305256⟩⟩,
        ⟨⟨false,5110537⟩,⟨false,5128455⟩⟩, ⟨⟨true,549952⟩,⟨true,547405⟩⟩,
        ⟨⟨false,59090⟩,⟨false,59764⟩⟩, ⟨⟨true,6739⟩,⟨true,6273⟩⟩,
        ⟨⟨false,536⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6045137484424⟩,⟨false,6046653191077⟩⟩,
        ⟨⟨true,496661488449⟩,⟨true,496211912917⟩⟩,
        ⟨⟨false,46494053381⟩,⟨false,46559684988⟩⟩, ⟨⟨true,4592188914⟩,⟨true,4583420339⟩⟩,
        ⟨⟨false,466678463⟩,⟨false,467805547⟩⟩, ⟨⟨true,48722293⟩,⟨true,48580120⟩⟩,
        ⟨⟨false,5140285⟩,⟨false,5158274⟩⟩, ⟨⟨true,553206⟩,⟨true,550653⟩⟩,
        ⟨⟨false,59446⟩,⟨false,60120⟩⟩, ⟨⟨true,6776⟩,⟨true,6309⟩⟩,
        ⟨⟨false,543⟩,⟨false,985⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6123493992701⟩,⟨false,6125017892172⟩⟩, [
        ⟨⟨false,6100263057628⟩,⟨false,6101802327546⟩⟩,
        ⟨⟨true,492725650048⟩,⟨true,492271875870⟩⟩,
        ⟨⟨false,46297280437⟩,⟨false,46362956707⟩⟩, ⟨⟨true,4567096370⟩,⟨true,4558347561⟩⟩,
        ⟨⟨false,464132684⟩,⟨false,465255888⟩⟩, ⟨⟨true,48446419⟩,⟨true,48304759⟩⟩,
        ⟨⟨false,5110527⟩,⟨false,5128493⟩⟩, ⟨⟨true,549968⟩,⟨true,547373⟩⟩,
        ⟨⟨false,59074⟩,⟨false,59796⟩⟩, ⟨⟨true,6755⟩,⟨true,6241⟩⟩,
        ⟨⟨false,520⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6123493992701⟩,⟨false,6125017892172⟩⟩,
        ⟨⟨true,495013006930⟩,⟨true,494559356005⟩⟩,
        ⟨⟨false,46530209563⟩,⟨false,46596003938⟩⟩, ⟨⟨true,4591365594⟩,⟨true,4582591317⟩⟩,
        ⟨⟨false,466697824⟩,⟨false,467825119⟩⟩, ⟨⟨true,48721849⟩,⟨true,48579623⟩⟩,
        ⟨⟨false,5140275⟩,⟨false,5158312⟩⟩, ⟨⟨true,553222⟩,⟨true,550621⟩⟩,
        ⟨⟨false,59430⟩,⟨false,60152⟩⟩, ⟨⟨true,6792⟩,⟨true,6277⟩⟩,
        ⟨⟨false,527⟩,⟨false,1017⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6176621981670⟩,⟨false,6178153683560⟩⟩, [
        ⟨⟨false,6153355720837⟩,⟨false,6154902883804⟩⟩,
        ⟨⟨true,490805671294⟩,⟨true,490349037359⟩⟩,
        ⟨⟨false,46367718700⟩,⟨false,46433590686⟩⟩, ⟨⟨true,4564475801⟩,⟨true,4555716307⟩⟩,
        ⟨⟨false,464231466⟩,⟨false,465355257⟩⟩, ⟨⟨true,48442669⟩,⟨true,48300937⟩⟩,
        ⟨⟨false,5110648⟩,⟨false,5128663⟩⟩, ⟨⟨true,549984⟩,⟨true,547341⟩⟩,
        ⟨⟨false,59058⟩,⟨false,59828⟩⟩, ⟨⟨true,6771⟩,⟨true,6209⟩⟩,
        ⟨⟨false,504⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6176621981670⟩,⟨false,6178153683560⟩⟩,
        ⟨⟨true,493091713919⟩,⟨true,492635204901⟩⟩,
        ⟨⟨false,46600697386⟩,⟨false,46666687470⟩⟩, ⟨⟨true,4588743133⟩,⟨true,4579958169⟩⟩,
        ⟨⟨false,466796680⟩,⟨false,467924564⟩⟩, ⟨⟨true,48718095⟩,⟨true,48575797⟩⟩,
        ⟨⟨false,5140396⟩,⟨false,5158482⟩⟩, ⟨⟨true,553238⟩,⟨true,550589⟩⟩,
        ⟨⟨false,59414⟩,⟨false,60184⟩⟩, ⟨⟨true,6808⟩,⟨true,6245⟩⟩,
        ⟨⟨false,511⟩,⟨false,1049⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6212346584687⟩,⟨false,6213885055456⟩⟩, [
        ⟨⟨false,6189032818750⟩,⟨false,6190586834404⟩⟩,
        ⟨⟨true,488973549757⟩,⟨true,488514886630⟩⟩,
        ⟨⟨false,46462482845⟩,⟨false,46528549553⟩⟩, ⟨⟨true,4559538976⟩,⟨true,4550764934⟩⟩,
        ⟨⟨false,464490443⟩,⟨false,465615269⟩⟩, ⟨⟨true,48429012⟩,⟨true,48287168⟩⟩,
        ⟨⟨false,5111349⟩,⟨false,5129419⟩⟩, ⟨⟨true,549969⟩,⟨true,547278⟩⟩,
        ⟨⟨false,59042⟩,⟨false,59860⟩⟩, ⟨⟨true,6787⟩,⟨true,6177⟩⟩,
        ⟨⟨false,488⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6212346584687⟩,⟨false,6213885055456⟩⟩,
        ⟨⟨true,491257117658⟩,⟨true,490798581372⟩⟩,
        ⟨⟨false,46695591362⟩,⟨false,46761776184⟩⟩, ⟨⟨true,4583799450⟩,⟨true,4574999933⟩⟩,
        ⟨⟨false,467056022⟩,⟨false,468184943⟩⟩, ⟨⟨true,48704418⟩,⟨true,48562007⟩⟩,
        ⟨⟨false,5141101⟩,⟨false,5159238⟩⟩, ⟨⟨true,553223⟩,⟨true,550526⟩⟩,
        ⟨⟨false,59398⟩,⟨false,60216⟩⟩, ⟨⟨true,6824⟩,⟨true,6213⟩⟩,
        ⟨⟨false,495⟩,⟨false,1081⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6236170173088⟩,⟨false,6237714180397⟩⟩, [
        ⟨⟨false,6212803312234⟩,⟨false,6214362933073⟩⟩,
        ⟨⟨true,487390259761⟩,⟨true,486930144414⟩⟩,
        ⟨⟨false,46568395616⟩,⟨false,46634638574⟩⟩, ⟨⟨true,4552423289⟩,⟨true,4543632334⟩⟩,
        ⟨⟨false,464970543⟩,⟨false,466096877⟩⟩, ⟨⟨true,48396504⟩,⟨true,48254492⟩⟩,
        ⟨⟨false,5113540⟩,⟨false,5131667⟩⟩, ⟨⟨true,549842⟩,⟨true,547102⟩⟩,
        ⟨⟨false,59028⟩,⟨false,59894⟩⟩, ⟨⟨true,6803⟩,⟨true,6145⟩⟩,
        ⟨⟨false,472⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6236170173088⟩,⟨false,6237714180397⟩⟩,
        ⟨⟨true,489670260608⟩,⟨true,489210273917⟩⟩,
        ⟨⟨false,46801744820⟩,⟨false,46868105927⟩⟩, ⟨⟨true,4576667457⟩,⟨true,4567851008⟩⟩,
        ⟨⟨false,467537229⟩,⟨false,468667660⟩⟩, ⟨⟨true,48671834⟩,⟨true,48529252⟩⟩,
        ⟨⟨false,5143297⟩,⟨false,5161491⟩⟩, ⟨⟨true,553096⟩,⟨true,550350⟩⟩,
        ⟨⟨false,59384⟩,⟨false,60250⟩⟩, ⟨⟨true,6840⟩,⟨true,6181⟩⟩,
        ⟨⟨false,479⟩,⟨false,1113⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6251926053410⟩,⟨false,6253474403540⟩⟩, [
        ⟨⟨false,6228506191481⟩,⟨false,6230070206827⟩⟩,
        ⟨⟨true,486103797980⟩,⟨true,485642628449⟩⟩,
        ⟨⟨false,46674090258⟩,⟨false,46740484174⟩⟩, ⟨⟨true,4543714365⟩,⟨true,4534905787⟩⟩,
        ⟨⟨false,465690191⟩,⟨false,466818419⟩⟩, ⟨⟨true,48336886⟩,⟨true,48194642⟩⟩,
        ⟨⟨false,5118472⟩,⟨false,5136666⟩⟩, ⟨⟨true,549453⟩,⟨true,546662⟩⟩,
        ⟨⟨false,59039⟩,⟨false,59953⟩⟩, ⟨⟨true,6819⟩,⟨true,6113⟩⟩,
        ⟨⟨false,456⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6251926053410⟩,⟨false,6253474403540⟩⟩,
        ⟨⟨true,488379431647⟩,⟨true,487918392451⟩⟩,
        ⟨⟨false,46907800338⟩,⟨false,46974312490⟩⟩, ⟨⟨true,4567928625⟩,⟨true,4559094531⟩⟩,
        ⟨⟨false,468259364⟩,⟨false,469391691⟩⟩, ⟨⟨true,48612009⟩,⟨true,48469191⟩⟩,
        ⟨⟨false,5148247⟩,⟨false,5166507⟩⟩, ⟨⟨true,552705⟩,⟨true,549909⟩⟩,
        ⟨⟨false,59395⟩,⟨false,60309⟩⟩, ⟨⟨true,6856⟩,⟨true,6149⟩⟩,
        ⟨⟨false,463⟩,⟨false,1145⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6262260182894⟩,⟨false,6263811831445⟩⟩, [
        ⟨⟨false,6238791363565⟩,⟨false,6240358713644⟩⟩,
        ⟨⟨true,485102996647⟩,⟨true,484641047938⟩⟩,
        ⟨⟨false,46771672411⟩,⟨false,46838191001⟩⟩, ⟨⟨true,4534180105⟩,⟨true,4525354483⟩⟩,
        ⟨⟨false,466623655⟩,⟨false,467754029⟩⟩, ⟨⟨true,48245326⟩,⟨true,48102784⟩⟩,
        ⟨⟨false,5127454⟩,⟨false,5145721⟩⟩, ⟨⟨true,548590⟩,⟨true,545746⟩⟩,
        ⟨⟨false,59102⟩,⟨false,60064⟩⟩, ⟨⟨true,6835⟩,⟨true,6081⟩⟩,
        ⟨⟨false,440⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6262260182894⟩,⟨false,6263811831445⟩⟩,
        ⟨⟨true,487373846831⟩,⟨true,486912029681⟩⟩,
        ⟨⟨false,47005850822⟩,⟨false,47072487782⟩⟩, ⟨⟨true,4558348417⟩,⟨true,4549497243⟩⟩,
        ⟨⟨false,469197347⟩,⟨false,470331824⟩⟩, ⟨⟨true,48520004⟩,⟨true,48376889⟩⟩,
        ⟨⟨false,5157270⟩,⟨false,5175607⟩⟩, ⟨⟨true,551836⟩,⟨true,548990⟩⟩,
        ⟨⟨false,59458⟩,⟨false,60421⟩⟩, ⟨⟨true,6872⟩,⟨true,6117⟩⟩,
        ⟨⟨false,447⟩,⟨false,1177⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6268982219189⟩,⟨false,6270536308067⟩⟩, [
        ⟨⟨false,6245470707308⟩,⟨false,6247040521552⟩⟩,
        ⟨⟨true,484349919131⟩,⟨true,483887397001⟩⟩,
        ⟨⟨false,46856710389⟩,⟨false,46923329173⟩⟩, ⟨⟨true,4524562806⟩,⟨true,4515721551⟩⟩,
        ⟨⟨false,467712991⟩,⟨false,468845646⟩⟩, ⟨⟨true,48121765⟩,⟨true,47978872⟩⟩,
        ⟨⟨false,5141474⟩,⟨false,5159828⟩⟩, ⟨⟨true,547017⟩,⟨true,544120⟩⟩,
        ⟨⟨false,59260⟩,⟨false,60272⟩⟩, ⟨⟨true,6838⟩,⟨true,6036⟩⟩,
        ⟨⟨false,424⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6268982219189⟩,⟨false,6270536308067⟩⟩,
        ⟨⟨true,486615940911⟩,⟨true,486153551033⟩⟩,
        ⟨⟨false,47091435710⟩,⟨false,47158173041⟩⟩, ⟨⟨true,4548669074⟩,⟨true,4539802220⟩⟩,
        ⟨⟨false,470293732⟩,⟨false,471430499⟩⟩, ⟨⟨true,48395641⟩,⟨true,48252175⟩⟩,
        ⟨⟨false,5171379⟩,⟨false,5189804⟩⟩, ⟨⟨true,550253⟩,⟨true,547350⟩⟩,
        ⟨⟨false,59619⟩,⟨false,60630⟩⟩, ⟨⟨true,6875⟩,⟨true,6072⟩⟩,
        ⟨⟨false,431⟩,⟨false,1209⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5575578765194⟩,⟨false,5582307866776⟩⟩, [
        ⟨⟨false,5540479229423⟩,⟨false,5547214490370⟩⟩,
        ⟨⟨true,623020990118⟩,⟨true,621780856685⟩⟩,
        ⟨⟨false,69873277475⟩,⟨false,70067796843⟩⟩, ⟨⟨true,7890717628⟩,⟨true,7862538440⟩⟩,
        ⟨⟨false,885901935⟩,⟨false,889795382⟩⟩, ⟨⟨true,100468981⟩,⟨true,99947557⟩⟩,
        ⟨⟨false,11290511⟩,⟨false,11358850⟩⟩, ⟨⟨true,1285857⟩,⟨true,1277015⟩⟩,
        ⟨⟨false,144601⟩,⟨false,145762⟩⟩, ⟨⟨true,16557⟩,⟨true,16377⟩⟩,
        ⟨⟨false,1834⟩,⟨false,1903⟩⟩, ⟨⟨true,239⟩,⟨true,186⟩⟩], [
        ⟨⟨false,5575578765194⟩,⟨false,5582307866776⟩⟩,
        ⟨⟨true,626973081532⟩,⟨true,625730487825⟩⟩,
        ⟨⟨false,70318300958⟩,⟨false,70513457523⟩⟩, ⟨⟨true,7941038678⟩,⟨true,7912746457⟩⟩,
        ⟨⟨false,891573706⟩,⟨false,895484633⟩⟩, ⟨⟨true,101113024⟩,⟨true,100589075⟩⟩,
        ⟨⟨false,11363162⟩,⟨false,11431847⟩⟩, ⟨⟨true,1294142⟩,⟨true,1285253⟩⟩,
        ⟨⟨false,145537⟩,⟨false,146697⟩⟩, ⟨⟨true,16666⟩,⟨true,16484⟩⟩,
        ⟨⟨false,1847⟩,⟨false,1920⟩⟩, ⟨⟨true,242⟩,⟨true,186⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9083866250317⟩,⟨false,9094308614398⟩⟩, [
        ⟨⟨false,9031970885832⟩,⟨false,9042426718376⟩⟩,
        ⟨⟨true,965150496820⟩,⟨true,963256197957⟩⟩,
        ⟨⟨false,103330123533⟩,⟨false,103617636297⟩⟩,
        ⟨⟨true,11186539374⟩,⟨true,11146350683⟩⟩, ⟨⟨false,1208772305⟩,⟨false,1214134476⟩⟩,
        ⟨⟨true,132442100⟩,⟨true,131747178⟩⟩, ⟨⟨false,14427724⟩,⟨false,14516102⟩⟩,
        ⟨⟨true,1598159⟩,⟨true,1587016⟩⟩, ⟨⟨false,175271⟩,⟨false,176717⟩⟩,
        ⟨⟨true,19652⟩,⟨true,19396⟩⟩, ⟨⟨false,2112⟩,⟨false,2233⟩⟩, ⟨⟨true,295⟩,⟨true,190⟩⟩], [
        ⟨⟨false,9083866250317⟩,⟨false,9094308614398⟩⟩,
        ⟨⟨true,970751850143⟩,⟨true,968854363997⟩⟩,
        ⟨⟨false,103937235245⟩,⟨false,104225600902⟩⟩,
        ⟨⟨true,11252860357⟩,⟨true,11212522966⟩⟩, ⟨⟨false,1216019065⟩,⟨false,1221403681⟩⟩,
        ⟨⟨true,133242419⟩,⟨true,132544333⟩⟩, ⟨⟨false,14515784⟩,⟨false,14604578⟩⟩,
        ⟨⟨true,1607977⟩,⟨true,1596783⟩⟩, ⟨⟨false,176356⟩,⟨false,177807⟩⟩,
        ⟨⟨true,19777⟩,⟨true,19515⟩⟩, ⟨⟨false,2126⟩,⟨false,2252⟩⟩, ⟨⟨true,298⟩,⟨true,190⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11271761926664⟩,⟨false,11284195358336⟩⟩, [
        ⟨⟨false,11212257573988⟩,⟨false,11224710077684⟩⟩,
        ⟨⟨true,1147092755599⟩,⟨true,1144859898154⟩⟩,
        ⟨⟨false,118494318534⟩,⟨false,118824763444⟩⟩,
        ⟨⟨true,12460731037⟩,⟨true,12415697660⟩⟩, ⟨⟨false,1315281626⟩,⟨false,1321157313⟩⟩,
        ⟨⟨true,141452635⟩,⟨true,140705321⟩⟩, ⟨⟨false,15182885⟩,⟨false,15276497⟩⟩,
        ⟨⟨true,1662487⟩,⟨true,1650805⟩⟩, ⟨⟨false,180651⟩,⟨false,182189⟩⟩,
        ⟨⟨true,20140⟩,⟨true,19830⟩⟩, ⟨⟨false,2125⟩,⟨false,2296⟩⟩, ⟨⟨true,327⟩,⟨true,174⟩⟩], [
        ⟨⟨false,11271761926664⟩,⟨false,11284195358336⟩⟩,
        ⟨⟨true,1153331196090⟩,⟨true,1151094993143⟩⟩,
        ⟨⟨false,119154874559⟩,⟨false,119486239238⟩⟩,
        ⟨⟨true,12531557301⟩,⟨true,12486365009⟩⟩, ⟨⟨false,1322907328⟩,⟨false,1328806713⟩⟩,
        ⟨⟨true,142285109⟩,⟨true,141534495⟩⟩, ⟨⟨false,15273653⟩,⟨false,15367702⟩⟩,
        ⟨⟨true,1672539⟩,⟨true,1660803⟩⟩, ⟨⟨false,181756⟩,⟨false,183302⟩⟩,
        ⟨⟨true,20267⟩,⟨true,19950⟩⟩, ⟨⟨false,2139⟩,⟨false,2315⟩⟩, ⟨⟨true,330⟩,⟨true,174⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12624096843885⟩,⟨false,12637560381059⟩⟩, [
        ⟨⟨false,12561386604518⟩,⟨false,12574872775130⟩⟩,
        ⟨⟨true,1239949390672⟩,⟨true,1237544096672⟩⟩,
        ⟨⟨false,124885303994⟩,⟨false,125234799332⟩⟩,
        ⟨⟨true,12904844685⟩,⟨true,12857985712⟩⟩, ⟨⟨false,1345998516⟩,⟨false,1352037064⟩⟩,
        ⟨⟨true,143607186⟩,⟨true,142845924⟩⟩, ⟨⟨false,15332542⟩,⟨false,15427343⟩⟩,
        ⟨⟨true,1673096⟩,⟨true,1661285⟩⟩, ⟨⟨false,181366⟩,⟨false,182956⟩⟩,
        ⟨⟨true,20217⟩,⟨true,19857⟩⟩, ⟨⟨false,2109⟩,⟨false,2328⟩⟩, ⟨⟨true,359⟩,⟨true,158⟩⟩], [
        ⟨⟨false,12624096843885⟩,⟨false,12637560381059⟩⟩,
        ⟨⟨true,1246409703989⟩,⟨true,1244001056243⟩⟩,
        ⟨⟨false,125561268608⟩,⟨false,125911702369⟩⟩,
        ⟨⟨true,12976747343⟩,⟨true,12929726873⟩⟩, ⟨⟨false,1353699299⟩,⟨false,1359761821⟩⟩,
        ⟨⟨true,144444955⟩,⟨true,143680363⟩⟩, ⟨⟨false,15423679⟩,⟨false,15518920⟩⟩,
        ⟨⟨true,1683177⟩,⟨true,1671309⟩⟩, ⟨⟨false,182474⟩,⟨false,184073⟩⟩,
        ⟨⟨true,20345⟩,⟨true,19977⟩⟩, ⟨⟨false,2123⟩,⟨false,2347⟩⟩, ⟨⟨true,362⟩,⟨true,158⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13452550326212⟩,⟨false,13466522106295⟩⟩, [
        ⟨⟨false,13388621862790⟩,⟨false,13402618230937⟩⟩,
        ⟨⟨true,1284723144282⟩,⟨true,1282231270805⟩⟩,
        ⟨⟨false,127313963167⟩,⟨false,127671467667⟩⟩,
        ⟨⟨true,13038237600⟩,⟨true,12990754830⟩⟩, ⟨⟨false,1353297745⟩,⟨false,1359381133⟩⟩,
        ⟨⟨true,144013739⟩,⟨true,143249369⟩⟩, ⟨⟨false,15354942⟩,⟨false,15449980⟩⟩,
        ⟨⟨true,1674385⟩,⟨true,1662513⟩⟩, ⟨⟨false,181414⟩,⟨false,183052⟩⟩,
        ⟨⟨true,20249⟩,⟨true,19841⟩⟩, ⟨⟨false,2093⟩,⟨false,2360⟩⟩, ⟨⟨true,391⟩,⟨true,142⟩⟩], [
        ⟨⟨false,13452550326212⟩,⟨false,13466522106295⟩⟩,
        ⟨⟨true,1291250042054⟩,⟨true,1288754827955⟩⟩,
        ⟨⟨false,127993589126⟩,⟨false,128352036612⟩⟩,
        ⟨⟨true,13110343189⟩,⟨true,13062698373⟩⟩, ⟨⟨false,1361009766⟩,⟨false,1367117184⟩⟩,
        ⟨⟨true,144852138⟩,⟨true,144084435⟩⟩, ⟨⟨false,15446114⟩,⟨false,15541591⟩⟩,
        ⟨⟨true,1684466⟩,⟨true,1672539⟩⟩, ⟨⟨false,182522⟩,⟨false,184169⟩⟩,
        ⟨⟨true,20377⟩,⟨true,19961⟩⟩, ⟨⟨false,2107⟩,⟨false,2379⟩⟩, ⟨⟨true,394⟩,⟨true,142⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13955562165794⟩,⟨false,13969768006478⟩⟩, [
        ⟨⟨false,13891240530600⟩,⟨false,13905471879932⟩⟩,
        ⟨⟨true,1304496926618⟩,⟨true,1301961915140⟩⟩,
        ⟨⟨false,128097510460⟩,⟨false,128458126540⟩⟩,
        ⟨⟨true,13069879785⟩,⟨true,13022213822⟩⟩, ⟨⟨false,1354573802⟩,⟨false,1360667099⟩⟩,
        ⟨⟨true,144066519⟩,⟨true,143301606⟩⟩, ⟨⟨false,15357079⟩,⟨false,15452186⟩⟩,
        ⟨⟨true,1674499⟩,⟨true,1662578⟩⟩, ⟨⟨false,181398⟩,⟨false,183084⟩⟩,
        ⟨⟨true,20281⟩,⟨true,19825⟩⟩, ⟨⟨false,2077⟩,⟨false,2392⟩⟩, ⟨⟨true,423⟩,⟨true,126⟩⟩], [
        ⟨⟨false,13955562165794⟩,⟨false,13969768006478⟩⟩,
        ⟨⟨true,1311039602554⟩,⟨true,1308501257748⟩⟩,
        ⟨⟨false,128777776721⟩,⟨false,129139336733⟩⟩,
        ⟨⟨true,13142011689⟩,⟨true,13094183582⟩⟩, ⟨⟨false,1362286906⟩,⟨false,1368404240⟩⟩,
        ⟨⟨true,144904965⟩,⟨true,144136718⟩⟩, ⟨⟨false,15448252⟩,⟨false,15543798⟩⟩,
        ⟨⟨true,1684580⟩,⟨true,1672604⟩⟩, ⟨⟨false,182506⟩,⟨false,184201⟩⟩,
        ⟨⟨true,20409⟩,⟨true,19945⟩⟩, ⟨⟨false,2091⟩,⟨false,2411⟩⟩, ⟨⟨true,426⟩,⟨true,126⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14258263614154⟩,⟨false,14272565479844⟩⟩, [
        ⟨⟨false,14193848654940⟩,⟨false,14208176375045⟩⟩,
        ⟨⟨true,1311904269875⟩,⟨true,1309347670532⟩⟩,
        ⟨⟨false,128283256818⟩,⟨false,128644921208⟩⟩,
        ⟨⟨true,13074717350⟩,⟨true,13027010662⟩⟩, ⟨⟨false,1354700530⟩,⟨false,1360795310⟩⟩,
        ⟨⟨true,144070001⟩,⟨true,143305000⟩⟩, ⟨⟨false,15357149⟩,⟨false,15452306⟩⟩,
        ⟨⟨true,1674531⟩,⟨true,1662562⟩⟩, ⟨⟨false,181382⟩,⟨false,183116⟩⟩,
        ⟨⟨true,20313⟩,⟨true,19809⟩⟩, ⟨⟨false,2061⟩,⟨false,2424⟩⟩, ⟨⟨true,455⟩,⟨true,110⟩⟩], [
        ⟨⟨false,14258263614154⟩,⟨false,14272565479844⟩⟩,
        ⟨⟨true,1318449353954⟩,⟨true,1315889423032⟩⟩,
        ⟨⟨false,128963586749⟩,⟨false,129326195222⟩⟩,
        ⟨⟨true,13146850978⟩,⟨true,13098982135⟩⟩, ⟨⟨false,1362413681⟩,⟨false,1368532497⟩⟩,
        ⟨⟨true,144908447⟩,⟨true,144140114⟩⟩, ⟨⟨false,15448322⟩,⟨false,15543918⟩⟩,
        ⟨⟨true,1684612⟩,⟨true,1672588⟩⟩, ⟨⟨false,182490⟩,⟨false,184233⟩⟩,
        ⟨⟨true,20441⟩,⟨true,19929⟩⟩, ⟨⟨false,2075⟩,⟨false,2443⟩⟩, ⟨⟨true,458⟩,⟨true,110⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14438805095438⟩,⟨false,14453137510431⟩⟩, [
        ⟨⟨false,14374380285475⟩,⟨false,14388738626125⟩⟩,
        ⟨⟨true,1313625723219⟩,⟨true,1311058070103⟩⟩,
        ⟨⟨false,128302767546⟩,⟨false,128664669405⟩⟩,
        ⟨⟨true,13074966659⟩,⟨true,13027255508⟩⟩, ⟨⟨false,1354703757⟩,⟨false,1360798653⟩⟩,
        ⟨⟨true,144070074⟩,⟨true,143305025⟩⟩, ⟨⟨false,15357133⟩,⟨false,15452338⟩⟩,
        ⟨⟨true,1674563⟩,⟨true,1662546⟩⟩, ⟨⟨false,181366⟩,⟨false,183148⟩⟩,
        ⟨⟨true,20345⟩,⟨true,19793⟩⟩, ⟨⟨false,2045⟩,⟨false,2456⟩⟩, ⟨⟨true,487⟩,⟨true,94⟩⟩], [
        ⟨⟨false,14438805095438⟩,⟨false,14453137510431⟩⟩,
        ⟨⟨true,1320170930833⟩,⟨true,1317599946150⟩⟩,
        ⟨⟨false,128983099115⟩,⟨false,129345945067⟩⟩,
        ⟨⟨true,13147100310⟩,⟨true,13099227004⟩⟩, ⟨⟨false,1362416909⟩,⟨false,1368535842⟩⟩,
        ⟨⟨true,144908520⟩,⟨true,144140139⟩⟩, ⟨⟨false,15448306⟩,⟨false,15543950⟩⟩,
        ⟨⟨true,1684644⟩,⟨true,1672572⟩⟩, ⟨⟨false,182474⟩,⟨false,184265⟩⟩,
        ⟨⟨true,20473⟩,⟨true,19913⟩⟩, ⟨⟨false,2059⟩,⟨false,2475⟩⟩, ⟨⟨true,490⟩,⟨true,94⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14545522590713⟩,⟨false,14559872063520⟩⟩, [
        ⟨⟨false,14481095151881⟩,⟨false,14495470578614⟩⟩,
        ⟨⟨true,1313040383434⟩,⟨true,1310466402814⟩⟩,
        ⟨⟨false,128307957988⟩,⟨false,128669937663⟩⟩,
        ⟨⟨true,13074914912⟩,⟨true,13027202624⟩⟩, ⟨⟨false,1354704292⟩,⟨false,1360799248⟩⟩,
        ⟨⟨true,144070087⟩,⟨true,143304990⟩⟩, ⟨⟨false,15357117⟩,⟨false,15452370⟩⟩,
        ⟨⟨true,1674580⟩,⟨true,1662515⟩⟩, ⟨⟨false,181350⟩,⟨false,183180⟩⟩,
        ⟨⟨true,20362⟩,⟨true,19762⟩⟩, ⟨⟨false,2029⟩,⟨false,2488⟩⟩, ⟨⟨true,504⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14545522590713⟩,⟨false,14559872063520⟩⟩,
        ⟨⟨true,1319585564773⟩,⟨true,1317008252825⟩⟩,
        ⟨⟨false,128988289838⟩,⟨false,129351213608⟩⟩,
        ⟨⟨true,13147048560⟩,⟨true,13099174117⟩⟩, ⟨⟨false,1362417444⟩,⟨false,1368536437⟩⟩,
        ⟨⟨true,144908533⟩,⟨true,144140104⟩⟩, ⟨⟨false,15448290⟩,⟨false,15543982⟩⟩,
        ⟨⟨true,1684661⟩,⟨true,1672541⟩⟩, ⟨⟨false,182458⟩,⟨false,184297⟩⟩,
        ⟨⟨true,20490⟩,⟨true,19882⟩⟩, ⟨⟨false,2043⟩,⟨false,2507⟩⟩, ⟨⟨true,507⟩,⟨true,63⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14608037557389⟩,⟨false,14622406935770⟩⟩, [
        ⟨⟨false,14543596209252⟩,⟨false,14557991614527⟩⟩,
        ⟨⟨true,1311753749487⟩,⟨true,1309175619562⟩⟩,
        ⟨⟨false,128335620153⟩,⟨false,128697759615⟩⟩,
        ⟨⟨true,13074296252⟩,⟨true,13026578664⟩⟩, ⟨⟨false,1354718600⟩,⟨false,1360813755⟩⟩,
        ⟨⟨true,144069768⟩,⟨true,143304619⟩⟩, ⟨⟨false,15357104⟩,⟨false,15452405⟩⟩,
        ⟨⟨true,1674596⟩,⟨true,1662483⟩⟩, ⟨⟨false,181334⟩,⟨false,183212⟩⟩,
        ⟨⟨true,20378⟩,⟨true,19730⟩⟩, ⟨⟨false,2013⟩,⟨false,2520⟩⟩, ⟨⟨true,520⟩,⟨true,31⟩⟩], [
        ⟨⟨false,14608037557389⟩,⟨false,14622406935770⟩⟩,
        ⟨⟨true,1318298619709⟩,⟨true,1315717159302⟩⟩,
        ⟨⟨false,129015959211⟩,⟨false,129379042759⟩⟩,
        ⟨⟨true,13146429727⟩,⟨true,13098549984⟩⟩, ⟨⟨false,1362431756⟩,⟨false,1368550947⟩⟩,
        ⟨⟨true,144908214⟩,⟨true,144139733⟩⟩, ⟨⟨false,15448277⟩,⟨false,15544017⟩⟩,
        ⟨⟨true,1684677⟩,⟨true,1672509⟩⟩, ⟨⟨false,182442⟩,⟨false,184329⟩⟩,
        ⟨⟨true,20506⟩,⟨true,19850⟩⟩, ⟨⟨false,2027⟩,⟨false,2539⟩⟩, ⟨⟨true,523⟩,⟨true,31⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14644333460859⟩,⟨false,14658720318492⟩⟩, [
        ⟨⟨false,14579868474327⟩,⟨false,14594281432549⟩⟩,
        ⟨⟨true,1310456322600⟩,⟨true,1307875353987⟩⟩,
        ⟨⟨false,128382714517⟩,⟨false,128745038996⟩⟩,
        ⟨⟨true,13072561920⟩,⟨true,13024834674⟩⟩, ⟨⟨false,1354783341⟩,⟨false,1360879007⟩⟩,
        ⟨⟨true,144067340⟩,⟨true,143302124⟩⟩, ⟨⟨false,15357172⟩,⟨false,15452522⟩⟩,
        ⟨⟨true,1674612⟩,⟨true,1662451⟩⟩, ⟨⟨false,181318⟩,⟨false,183244⟩⟩,
        ⟨⟨true,20394⟩,⟨true,19698⟩⟩, ⟨⟨false,1997⟩,⟨false,2552⟩⟩, ⟨⟨true,536⟩,⟨false,1⟩⟩], [
        ⟨⟨false,14644333460859⟩,⟨false,14658720318492⟩⟩,
        ⟨⟨true,1317000322373⟩,⟨true,1314416024404⟩⟩,
        ⟨⟨false,129063086082⟩,⟨false,129426354655⟩⟩,
        ⟨⟨true,13144694167⟩,⟨true,13096804760⟩⟩, ⟨⟨false,1362496546⟩,⟨false,1368616245⟩⟩,
        ⟨⟨true,144905784⟩,⟨true,144137235⟩⟩, ⟨⟨false,15448345⟩,⟨false,15544135⟩⟩,
        ⟨⟨true,1684693⟩,⟨true,1672477⟩⟩, ⟨⟨false,182426⟩,⟨false,184361⟩⟩,
        ⟨⟨true,20522⟩,⟨true,19818⟩⟩, ⟨⟨false,2011⟩,⟨false,2571⟩⟩, ⟨⟨true,539⟩,⟨false,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14665219517129⟩,⟨false,14679619936785⟩⟩, [
        ⟨⟨false,14600727078531⟩,⟨false,14615153655691⟩⟩,
        ⟨⟨true,1309391816712⟩,⟨true,1306808861981⟩⟩,
        ⟨⟨false,128437437034⟩,⟨false,128799936838⟩⟩,
        ⟨⟨true,13069728170⟩,⟨true,13021988207⟩⟩, ⟨⟨false,1354931124⟩,⟨false,1361027678⟩⟩,
        ⟨⟨true,144059600⟩,⟨true,143294285⟩⟩, ⟨⟨false,15357558⟩,⟨false,15452959⟩⟩,
        ⟨⟨true,1674615⟩,⟨true,1662405⟩⟩, ⟨⟨false,181302⟩,⟨false,183276⟩⟩,
        ⟨⟨true,20410⟩,⟨true,19666⟩⟩, ⟨⟨false,1981⟩,⟨false,2584⟩⟩, ⟨⟨true,552⟩,⟨false,33⟩⟩], [
        ⟨⟨false,14665219517129⟩,⟨false,14679619936785⟩⟩,
        ⟨⟨true,1315934394966⟩,⟨true,1313348111869⟩⟩,
        ⟨⟨false,129117882746⟩,⟨false,129481326679⟩⟩,
        ⟨⟨true,13141856523⟩,⟨true,13093954389⟩⟩, ⟨⟨false,1362644536⟩,⟨false,1368765120⟩⟩,
        ⟨⟨true,144898032⟩,⟨true,144129382⟩⟩, ⟨⟨false,15448731⟩,⟨false,15544572⟩⟩,
        ⟨⟨true,1684695⟩,⟨true,1672431⟩⟩, ⟨⟨false,182410⟩,⟨false,184393⟩⟩,
        ⟨⟨true,20538⟩,⟨true,19786⟩⟩, ⟨⟨false,1995⟩,⟨false,2603⟩⟩, ⟨⟨true,555⟩,⟨false,33⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14677131402353⟩,⟨false,14691541609852⟩⟩, [
        ⟨⟨false,14612612578530⟩,⟨false,14627048980688⟩⟩,
        ⟨⟨true,1308602858775⟩,⟨true,1306018483310⟩⟩,
        ⟨⟨false,128490035388⟩,⟨false,128852686323⟩⟩,
        ⟨⟨true,13066206142⟩,⟨true,13018452268⟩⟩, ⟨⟨false,1355167981⟩,⟨false,1361265749⟩⟩,
        ⟨⟨true,144043621⟩,⟨true,143278168⟩⟩, ⟨⟨false,15358619⟩,⟨false,15454078⟩⟩,
        ⟨⟨true,1674565⟩,⟨true,1662307⟩⟩, ⟨⟨false,181286⟩,⟨false,183308⟩⟩,
        ⟨⟨true,20426⟩,⟨true,19634⟩⟩, ⟨⟨false,1965⟩,⟨false,2616⟩⟩, ⟨⟨true,568⟩,⟨false,65⟩⟩], [
        ⟨⟨false,14677131402353⟩,⟨false,14691541609852⟩⟩,
        ⟨⟨true,1315143670210⟩,⟨true,1312555967027⟩⟩,
        ⟨⟨false,129170599920⟩,⟨false,129534195079⟩⟩,
        ⟨⟨true,13138326469⟩,⟨true,13090410408⟩⟩, ⟨⟨false,1362881938⟩,⟨false,1369003736⟩⟩,
        ⟨⟨true,144882019⟩,⟨true,144113225⟩⟩, ⟨⟨false,15449794⟩,⟨false,15545693⟩⟩,
        ⟨⟨true,1684645⟩,⟨true,1672333⟩⟩, ⟨⟨false,182394⟩,⟨false,184425⟩⟩,
        ⟨⟨true,20554⟩,⟨true,19754⟩⟩, ⟨⟨false,1979⟩,⟨false,2635⟩⟩, ⟨⟨true,571⟩,⟨false,65⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14683864730475⟩,⟨false,14698281662150⟩⟩, [
        ⟨⟨false,14619323307794⟩,⟨false,14633766454822⟩⟩,
        ⟨⟨true,1308053886126⟩,⟨true,1305468499257⟩⟩,
        ⟨⟨false,128535074318⟩,⟨false,128897848081⟩⟩,
        ⟨⟨true,13062500328⟩,⟨true,13014732874⟩⟩, ⟨⟨false,1355473778⟩,⟨false,1361572971⟩⟩,
        ⟨⟨true,144018334⟩,⟨true,143252696⟩⟩, ⟨⟨false,15360696⟩,⟨false,15456216⟩⟩,
        ⟨⟨true,1674413⟩,⟨true,1662107⟩⟩, ⟨⟨false,181276⟩,⟨false,183346⟩⟩,
        ⟨⟨true,20442⟩,⟨true,19602⟩⟩, ⟨⟨false,1949⟩,⟨false,2648⟩⟩, ⟨⟨true,584⟩,⟨false,97⟩⟩], [
        ⟨⟨false,14683864730475⟩,⟨false,14698281662150⟩⟩,
        ⟨⟨true,1314592838051⟩,⟨true,1312004123533⟩⟩,
        ⟨⟨false,129215792297⟩,⟨false,129579510429⟩⟩,
        ⟨⟨true,13134607958⟩,⟨true,13086678291⟩⟩, ⟨⟨false,1363188790⟩,⟨false,1369312015⟩⟩,
        ⟨⟨true,144856645⟩,⟨true,144087666⟩⟩, ⟨⟨false,15451879⟩,⟨false,15547837⟩⟩,
        ⟨⟨true,1684493⟩,⟨true,1672132⟩⟩, ⟨⟨false,182384⟩,⟨false,184463⟩⟩,
        ⟨⟨true,20570⟩,⟨true,19722⟩⟩, ⟨⟨false,1963⟩,⟨false,2667⟩⟩, ⟨⟨true,587⟩,⟨false,97⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14687637013575⟩,⟨false,14702058397286⟩⟩, [
        ⟨⟨false,14623077706912⟩,⟨false,14637525315289⟩⟩,
        ⟨⟨true,1307688545570⟩,⟨true,1305102451949⟩⟩,
        ⟨⟨false,128570699398⟩,⟨false,128933569292⟩⟩,
        ⟨⟨true,13059019311⟩,⟨true,13011239567⟩⟩, ⟨⟨false,1355814617⟩,⟨false,1361915320⟩⟩,
        ⟨⟨true,143984913⟩,⟨true,143219057⟩⟩, ⟨⟨false,15363961⟩,⟨false,15459549⟩⟩,
        ⟨⟨true,1674113⟩,⟨true,1661757⟩⟩, ⟨⟨false,181284⟩,⟨false,183402⟩⟩,
        ⟨⟨true,20458⟩,⟨true,19570⟩⟩, ⟨⟨false,1933⟩,⟨false,2680⟩⟩, ⟨⟨true,600⟩,⟨false,129⟩⟩], [
        ⟨⟨false,14687637013575⟩,⟨false,14702058397286⟩⟩,
        ⟨⟨true,1314225749940⟩,⟨true,1311636328225⟩⟩,
        ⟨⟨false,129251588497⟩,⟨false,129615402941⟩⟩,
        ⟨⟨true,13131110150⟩,⟨true,13083168159⟩⟩, ⟨⟨false,1363531279⟩,⟨false,1369656020⟩⟩,
        ⟨⟨true,144823059⟩,⟨true,144053864⟩⟩, ⟨⟨false,15455160⟩,⟨false,15551185⟩⟩,
        ⟨⟨true,1684192⟩,⟨true,1671780⟩⟩, ⟨⟨false,182392⟩,⟨false,184519⟩⟩,
        ⟨⟨true,20586⟩,⟨true,19690⟩⟩, ⟨⟨false,1947⟩,⟨false,2699⟩⟩, ⟨⟨true,603⟩,⟨false,129⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14689731627548⟩,⟨false,14704155873252⟩⟩, [
        ⟨⟨false,14625158975124⟩,⟨false,14639609447908⟩⟩,
        ⟨⟨true,1307453584095⟩,⟨true,1304867007081⟩⟩,
        ⟨⟨false,128597266300⟩,⟨false,128960209300⟩⟩,
        ⟨⟨true,13056010761⟩,⟨true,13008220525⟩⟩, ⟨⟨false,1356155837⟩,⟨false,1362258015⟩⟩,
        ⟨⟨true,143946172⟩,⟨true,143180078⟩⟩, ⟨⟨false,15368349⟩,⟨false,15464006⟩⟩,
        ⟨⟨true,1673634⟩,⟨true,1661227⟩⟩, ⟨⟨false,181317⟩,⟨false,183484⟩⟩,
        ⟨⟨true,20474⟩,⟨true,19538⟩⟩, ⟨⟨false,1917⟩,⟨false,2712⟩⟩, ⟨⟨true,616⟩,⟨false,161⟩⟩], [
        ⟨⟨false,14689731627548⟩,⟨false,14704155873252⟩⟩,
        ⟨⟨true,1313989277097⟩,⟨true,1311399371199⟩⟩,
        ⟨⟨false,129278326825⟩,⟨false,129642214592⟩⟩,
        ⟨⟨true,13128082126⟩,⟨true,13080129601⟩⟩, ⟨⟨false,1363874713⟩,⟨false,1370000937⟩⟩,
        ⟨⟨true,144784065⟩,⟨true,144014631⟩⟩, ⟨⟨false,15459577⟩,⟨false,15555673⟩⟩,
        ⟨⟨true,1683710⟩,⟨true,1671247⟩⟩, ⟨⟨false,182426⟩,⟨false,184602⟩⟩,
        ⟨⟨true,20602⟩,⟨true,19658⟩⟩, ⟨⟨false,1931⟩,⟨false,2731⟩⟩, ⟨⟨true,619⟩,⟨false,161⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,530121677678⟩,⟨true,520304609572⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,530121677678⟩,⟨true,520304609572⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z29B0
