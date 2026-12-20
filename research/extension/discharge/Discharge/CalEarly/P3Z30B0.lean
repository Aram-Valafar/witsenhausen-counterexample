import Discharge.CalEarly.P3Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z30B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z30D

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

private def midA : Iv := ⟨⟨false,22456734719737⟩,⟨false,22458773244527⟩⟩
private def halfA : Iv := ⟨⟨false,4008029350774⟩,⟨false,4008092619173⟩⟩
private def midB : Iv := ⟨⟨false,30618409649464⟩,⟨false,30619460546058⟩⟩
private def halfB : Iv := ⟨⟨false,4152594682358⟩,⟨false,4153645578952⟩⟩
private def midDiff : Iv := ⟨⟨true,8161674929729⟩,⟨true,8160687301528⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134819218873⟩,⟨true,4134766864345⟩⟩,
    ⟨⟨false,131945037359⟩,⟨false,131945962655⟩⟩, ⟨⟨false,1169581995⟩,⟨false,1169672860⟩⟩,
    ⟨⟨true,13625957⟩,⟨true,13625826⟩⟩, ⟨⟨true,1038140⟩,⟨true,1038046⟩⟩,
    ⟨⟨false,10975⟩,⟨false,10980⟩⟩, ⟨⟨false,1340⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134764873334⟩,⟨false,4134821245805⟩⟩,
    ⟨⟨false,132106272983⟩,⟨false,132142284324⟩⟩, ⟨⟨false,1461170342⟩,⟨false,1461840720⟩⟩,
    ⟨⟨true,12528194⟩,⟨true,12515552⟩⟩, ⟨⟨true,1317217⟩,⟨true,1315946⟩⟩,
    ⟨⟨false,5698⟩,⟨false,5722⟩⟩, ⟨⟨false,2031⟩,⟨false,2040⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1781445882043⟩,⟨false,1782029347787⟩⟩, [
        ⟨⟨false,1770280662354⟩,⟨false,1770869400927⟩⟩,
        ⟨⟨true,198445002142⟩,⟨true,198287937255⟩⟩,
        ⟨⟨false,22240673308⟩,⟨false,22268737626⟩⟩, ⟨⟨true,2502349409⟩,⟨true,2497998144⟩⟩,
        ⟨⟨false,280946085⟩,⟨false,281573277⟩⟩, ⟨⟨true,31726310⟩,⟨true,31639796⟩⟩,
        ⟨⟨false,3567922⟩,⟨false,3579532⟩⟩, ⟨⟨true,404406⟩,⟨true,402854⟩⟩,
        ⟨⟨false,45533⟩,⟨false,45761⟩⟩, ⟨⟨true,5203⟩,⟨true,5133⟩⟩,
        ⟨⟨false,557⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1781445882043⟩,⟨false,1782029347787⟩⟩,
        ⟨⟨true,199699062527⟩,⟨true,199541987451⟩⟩,
        ⟨⟨false,22381715583⟩,⟨false,22409850227⟩⟩, ⟨⟨true,2518249423⟩,⟨true,2513882284⟩⟩,
        ⟨⟨false,282737308⟩,⟨false,283367212⟩⟩, ⟨⟨true,31928977⟩,⟨true,31842052⟩⟩,
        ⟨⟨false,3590791⟩,⟨false,3602456⟩⟩, ⟨⟨true,407002⟩,⟨true,405440⟩⟩,
        ⟨⟨false,45826⟩,⟨false,46052⟩⟩, ⟨⟨true,5238⟩,⟨true,5166⟩⟩,
        ⟨⟨false,564⟩,⟨false,616⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3082943474290⟩,⟨false,3083903837353⟩⟩, [
        ⟨⟨false,3065589868594⟩,⟨false,3066559358404⟩⟩,
        ⟨⟨true,324834920641⟩,⟨true,324574122213⟩⟩,
        ⟨⟨false,34575528087⟩,⟨false,34620395347⟩⟩, ⟨⟨true,3711641883⟩,⟨true,3704977389⟩⟩,
        ⟨⟨false,399262021⟩,⟨false,400183192⟩⟩, ⟨⟨true,43380533⟩,⟨true,43258363⟩⟩,
        ⟨⟨false,4710828⟩,⟨false,4726654⟩⟩, ⟨⟨true,517525⟩,⟨true,515460⟩⟩,
        ⟨⟨false,56628⟩,⟨false,56954⟩⟩, ⟨⟨true,6332⟩,⟨true,6207⟩⟩,
        ⟨⟨false,641⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3082943474290⟩,⟨false,3083903837353⟩⟩,
        ⟨⟨true,326694485149⟩,⟨true,326433717492⟩⟩,
        ⟨⟨false,34775930284⟩,⟨false,34820897595⟩⟩, ⟨⟨true,3733377376⟩,⟨true,3726690697⟩⟩,
        ⟨⟨false,401626664⟩,⟨false,402551508⟩⟩, ⟨⟨true,43639832⟩,⟨true,43517125⟩⟩,
        ⟨⟨false,4739276⟩,⟨false,4755169⟩⟩, ⟨⟨true,520675⟩,⟨true,518595⟩⟩,
        ⟨⟨false,56975⟩,⟨false,57298⟩⟩, ⟨⟨true,6373⟩,⟨true,6246⟩⟩,
        ⟨⟨false,648⟩,⟨false,752⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4025939091933⟩,⟨false,4027136804892⟩⟩, [
        ⟨⟨false,4005337756832⟩,⟨false,4006547235769⟩⟩,
        ⟨⟨true,402818775801⟩,⟨true,402489780296⟩⟩,
        ⟨⟨false,41052146647⟩,⟨false,41106814946⟩⟩, ⟨⟨true,4252531092⟩,⟨true,4244695589⟩⟩,
        ⟨⟨false,444350211⟩,⟨false,445399665⟩⟩, ⟨⟨true,47169763⟩,⟨true,47034197⟩⟩,
        ⟨⟨false,5027769⟩,⟨false,5044975⟩⟩, ⟨⟨true,544341⟩,⟨true,542110⟩⟩,
        ⟨⟨false,58854⟩,⟨false,59238⟩⟩, ⟨⟨true,6547⟩,⟨true,6372⟩⟩,
        ⟨⟨false,632⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4025939091933⟩,⟨false,4027136804892⟩⟩,
        ⟨⟨true,404948944521⟩,⟨true,404620021564⟩⟩,
        ⟨⟨false,41275158843⟩,⟨false,41329938990⟩⟩, ⟨⟨true,4276162347⟩,⟨true,4268302355⟩⟩,
        ⟨⟨false,446873801⟩,⟨false,447927229⟩⟩, ⟨⟨true,47442469⟩,⟨true,47306336⟩⟩,
        ⟨⟨false,5057346⟩,⟨false,5074622⟩⟩, ⟨⟨true,547588⟩,⟨true,545341⟩⟩,
        ⟨⟨false,59211⟩,⟨false,59593⟩⟩, ⟨⟨true,6588⟩,⟨true,6411⟩⟩,
        ⟨⟨false,639⟩,⟨false,793⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4703536208461⟩,⟨false,4704878828957⟩⟩, [
        ⟨⟨false,4681349926432⟩,⟨false,4682706004682⟩⟩,
        ⟨⟨true,449006969995⟩,⟨true,448633214685⟩⟩,
        ⟨⟨false,44213822313⟩,⟨false,44274020831⟩⟩, ⟨⟨true,4470529764⟩,⟨true,4462138789⟩⟩,
        ⟨⟨false,459359419⟩,⟨false,460459733⟩⟩, ⟨⟨true,48213903⟩,⟨true,48073890⟩⟩,
        ⟨⟨false,5100024⟩,⟨false,5117632⟩⟩, ⟨⟨true,549435⟩,⟨true,547128⟩⟩,
        ⟨⟨false,59181⟩,⟨false,59617⟩⟩, ⟨⟨true,6596⟩,⟨true,6373⟩⟩,
        ⟨⟨false,616⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4703536208461⟩,⟨false,4704878828957⟩⟩,
        ⟨⟨true,451246115422⟩,⟨true,450872460739⟩⟩,
        ⟨⟨false,44444358714⟩,⟨false,44504673418⟩⟩, ⟨⟨true,4494682983⟩,⟨true,4486266768⟩⟩,
        ⟨⟨false,461919239⟩,⟨false,463023609⟩⟩, ⟨⟨true,48489143⟩,⟨true,48348555⟩⟩,
        ⟨⟨false,5129775⟩,⟨false,5147456⟩⟩, ⟨⟨true,552693⟩,⟨true,550371⟩⟩,
        ⟨⟨false,59539⟩,⟨false,59972⟩⟩, ⟨⟨true,6637⟩,⟨true,6412⟩⟩,
        ⟨⟨false,623⟩,⟨false,825⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5186404839202⟩,⟨false,5187832473001⟩⟩, [
        ⟨⟨false,5163521487118⟩,⟨false,5164963580237⟩⟩,
        ⟨⟨true,474850170294⟩,⟨true,474447015962⟩⟩,
        ⟨⟨false,45604443601⟩,⟨false,45667617138⟩⟩, ⟨⟨true,4546139069⟩,⟨true,4537508394⟩⟩,
        ⟨⟨false,463468275⟩,⟨false,464586129⟩⟩, ⟨⟨true,48440390⟩,⟨true,48299133⟩⟩,
        ⟨⟨false,5112422⟩,⟨false,5130144⟩⟩, ⟨⟨true,550152⟩,⟨true,547791⟩⟩,
        ⟨⟨false,59195⟩,⟨false,59679⟩⟩, ⟨⟨true,6628⟩,⟨true,6357⟩⟩,
        ⟨⟨false,600⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5186404839202⟩,⟨false,5187832473001⟩⟩,
        ⟨⟨true,477127081392⟩,⟨true,476724042228⟩⟩,
        ⟨⟨false,45837039642⟩,⟨false,45900330817⟩⟩, ⟨⟨true,4570405410⟩,⟨true,4561749289⟩⟩,
        ⟨⟨false,466034318⟩,⟨false,467156248⟩⟩, ⟨⟨true,48715977⟩,⟨true,48574148⟩⟩,
        ⟨⟨false,5142192⟩,⟨false,5159992⟩⟩, ⟨⟨true,553410⟩,⟨true,551036⟩⟩,
        ⟨⟨false,59553⟩,⟨false,60034⟩⟩, ⟨⟨true,6669⟩,⟨true,6396⟩⟩,
        ⟨⟨false,607⟩,⟨false,857⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5527662181405⟩,⟨false,5529137014346⟩⟩, [
        ⟨⟨false,5504519040433⟩,⟨false,5506008863331⟩⟩,
        ⟨⟨true,488081989453⟩,⟨true,487659448290⟩⟩,
        ⟨⟨false,46122542663⟩,⟨false,46187199275⟩⟩, ⟨⟨true,4566776865⟩,⟨true,4558057278⟩⟩,
        ⟨⟨false,464292034⟩,⟨false,465414752⟩⟩, ⟨⟨true,48474007⟩,⟨true,48332472⟩⟩,
        ⟨⟨false,5113761⟩,⟨false,5131543⟩⟩, ⟨⟨true,550232⟩,⟨true,547822⟩⟩,
        ⟨⟨false,59179⟩,⟨false,59711⟩⟩, ⟨⟨true,6660⟩,⟨true,6341⟩⟩,
        ⟨⟨false,584⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5527662181405⟩,⟨false,5529137014346⟩⟩,
        ⟨⟨true,490369198583⟩,⟨true,489946778200⟩⟩,
        ⟨⟨false,46355551758⟩,⟨false,46420326433⟩⟩, ⟨⟨true,4591059974⟩,⟨true,4582314897⟩⟩,
        ⟨⟨false,466858762⟩,⟨false,467985554⟩⟩, ⟨⟨true,48749623⟩,⟨true,48607515⟩⟩,
        ⟨⟨false,5143534⟩,⟨false,5161392⟩⟩, ⟨⟨true,553490⟩,⟨true,551067⟩⟩,
        ⟨⟨false,59537⟩,⟨false,60066⟩⟩, ⟨⟨true,6701⟩,⟨true,6380⟩⟩,
        ⟨⟨false,591⟩,⟨false,889⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5766845332252⟩,⟨false,5768344228667⟩⟩, [
        ⟨⟨false,5743631499270⟩,⟨false,5745145616110⟩⟩,
        ⟨⟨true,493806865491⟩,⟨true,493371445548⟩⟩,
        ⟨⟨false,46263353759⟩,⟨false,46328648738⟩⟩, ⟨⟨true,4570371338⟩,⟨true,4561626957⟩⟩,
        ⟨⟨false,464384728⟩,⟨false,465508359⟩⟩, ⟨⟨true,48476515⟩,⟨true,48334911⟩⟩,
        ⟨⟨false,5113803⟩,⟨false,5131634⟩⟩, ⟨⟨true,550264⟩,⟨true,547806⟩⟩,
        ⟨⟨false,59163⟩,⟨false,59743⟩⟩, ⟨⟨true,6692⟩,⟨true,6325⟩⟩,
        ⟨⟨false,568⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5766845332252⟩,⟨false,5768344228667⟩⟩,
        ⟨⟨true,496095865325⟩,⟨true,495660567429⟩⟩,
        ⟨⟨false,46496409392⟩,⟨false,46561822525⟩⟩, ⟨⟨true,4594655685⟩,⟨true,4585885813⟩⟩,
        ⟨⟨false,466951490⟩,⟨false,468079195⟩⟩, ⟨⟨true,48752131⟩,⟨true,48609955⟩⟩,
        ⟨⟨false,5143576⟩,⟨false,5161483⟩⟩, ⟨⟨true,553522⟩,⟨true,551051⟩⟩,
        ⟨⟨false,59521⟩,⟨false,60098⟩⟩, ⟨⟨true,6733⟩,⟨true,6364⟩⟩,
        ⟨⟨false,575⟩,⟨false,921⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5933100337074⟩,⟨false,5934609699417⟩⟩, [
        ⟨⟨false,5909878225061⟩,⟨false,5911402861897⟩⟩,
        ⟨⟨true,495305544314⟩,⟨true,494861479521⟩⟩,
        ⟨⟨false,46279767155⟩,⟨false,46345242057⟩⟩, ⟨⟨true,4570574835⟩,⟨true,4561827146⟩⟩,
        ⟨⟨false,464387298⟩,⟨false,465511024⟩⟩, ⟨⟨true,48476578⟩,⟨true,48334925⟩⟩,
        ⟨⟨false,5113787⟩,⟨false,5131666⟩⟩, ⟨⟨true,550296⟩,⟨true,547790⟩⟩,
        ⟨⟨false,59147⟩,⟨false,59775⟩⟩, ⟨⟨true,6724⟩,⟨true,6309⟩⟩,
        ⟨⟨false,552⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5933100337074⟩,⟨false,5934609699417⟩⟩,
        ⟨⟨true,497594645080⟩,⟨true,497150702317⟩⟩,
        ⟨⟨false,46512824092⟩,⟨false,46578417159⟩⟩, ⟨⟨true,4594859199⟩,⟨true,4586086020⟩⟩,
        ⟨⟨false,466954060⟩,⟨false,468081860⟩⟩, ⟨⟨true,48752194⟩,⟨true,48609969⟩⟩,
        ⟨⟨false,5143560⟩,⟨false,5161515⟩⟩, ⟨⟨true,553554⟩,⟨true,551035⟩⟩,
        ⟨⟨false,59505⟩,⟨false,60130⟩⟩, ⟨⟨true,6765⟩,⟨true,6348⟩⟩,
        ⟨⟨false,559⟩,⟨false,953⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6047706072312⟩,⟨false,6049222607311⟩⟩, [
        ⟨⟨false,6024480813012⟩,⟨false,6026012650184⟩⟩,
        ⟨⟨true,494620397117⟩,⟨true,494170443540⟩⟩,
        ⟨⟨false,46285994051⟩,⟨false,46351548641⟩⟩, ⟨⟨true,4570510951⟩,⟨true,4561762048⟩⟩,
        ⟨⟨false,464387984⟩,⟨false,465511768⟩⟩, ⟨⟨true,48476591⟩,⟨true,48334890⟩⟩,
        ⟨⟨false,5113771⟩,⟨false,5131698⟩⟩, ⟨⟨true,550313⟩,⟨true,547759⟩⟩,
        ⟨⟨false,59131⟩,⟨false,59807⟩⟩, ⟨⟨true,6741⟩,⟨true,6278⟩⟩,
        ⟨⟨false,536⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6047706072312⟩,⟨false,6049222607311⟩⟩,
        ⟨⟨true,496909465500⟩,⟨true,496459634230⟩⟩,
        ⟨⟨false,46519051341⟩,⟨false,46584724101⟩⟩, ⟨⟨true,4594795313⟩,⟨true,4586020919⟩⟩,
        ⟨⟨false,466954746⟩,⟨false,468082604⟩⟩, ⟨⟨true,48752207⟩,⟨true,48609934⟩⟩,
        ⟨⟨false,5143544⟩,⟨false,5161547⟩⟩, ⟨⟨true,553571⟩,⟨true,551004⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60162⟩⟩, ⟨⟨true,6782⟩,⟨true,6317⟩⟩,
        ⟨⟨false,543⟩,⟨false,985⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6126053429738⟩,⟨false,6127578158191⟩⟩, [
        ⟨⟨false,6102810017198⟩,⟨false,6104350125616⟩⟩,
        ⟨⟨true,492972517604⟩,⟨true,492518487533⟩⟩,
        ⟨⟨false,46322136492⟩,⟨false,46387853845⟩⟩, ⟨⟨true,4569687957⟩,⟨true,4560933351⟩⟩,
        ⟨⟨false,464407338⟩,⟨false,465531328⟩⟩, ⟨⟨true,48476147⟩,⟨true,48334394⟩⟩,
        ⟨⟨false,5113761⟩,⟨false,5131736⟩⟩, ⟨⟨true,550329⟩,⟨true,547727⟩⟩,
        ⟨⟨false,59115⟩,⟨false,59839⟩⟩, ⟨⟨true,6757⟩,⟨true,6246⟩⟩,
        ⟨⟨false,520⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6126053429738⟩,⟨false,6127578158191⟩⟩,
        ⟨⟨true,495261172485⟩,⟨true,494807265767⟩⟩,
        ⟨⟨false,46555203510⟩,⟨false,46621039037⟩⟩, ⟨⟨true,4593972082⟩,⟨true,4585191987⟩⟩,
        ⟨⟨false,466974107⟩,⟨false,468102173⟩⟩, ⟨⟨true,48751763⟩,⟨true,48609437⟩⟩,
        ⟨⟨false,5143534⟩,⟨false,5161585⟩⟩, ⟨⟨true,553587⟩,⟨true,550972⟩⟩,
        ⟨⟨false,59473⟩,⟨false,60194⟩⟩, ⟨⟨true,6798⟩,⟨true,6285⟩⟩,
        ⟨⟨false,527⟩,⟨false,1017⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6179170958396⟩,⟨false,6180703488863⟩⟩, [
        ⟨⟨false,6155892226493⟩,⟨false,6157440227548⟩⟩,
        ⟨⟨true,491052902146⟩,⟨true,490596012531⟩⟩,
        ⟨⟨false,46392561977⟩,⟨false,46458475038⟩⟩, ⟨⟨true,4567067841⟩,⟨true,4558302551⟩⟩,
        ⟨⟨false,464506105⟩,⟨false,465630681⟩⟩, ⟨⟨true,48472399⟩,⟨true,48330572⟩⟩,
        ⟨⟨false,5113882⟩,⟨false,5131906⟩⟩, ⟨⟨true,550345⟩,⟨true,547695⟩⟩,
        ⟨⟨false,59099⟩,⟨false,59871⟩⟩, ⟨⟨true,6773⟩,⟨true,6214⟩⟩,
        ⟨⟨false,504⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6179170958396⟩,⟨false,6180703488863⟩⟩,
        ⟨⟨true,493340242995⟩,⟨true,492883478397⟩⟩,
        ⟨⟨false,46625678548⟩,⟨false,46691709774⟩⟩, ⟨⟨true,4591350077⟩,⟨true,4582559293⟩⟩,
        ⟨⟨false,467072945⟩,⟨false,468201601⟩⟩, ⟨⟨true,48748010⟩,⟨true,48605611⟩⟩,
        ⟨⟨false,5143655⟩,⟨false,5161755⟩⟩, ⟨⟨true,553603⟩,⟨true,550940⟩⟩,
        ⟨⟨false,59457⟩,⟨false,60226⟩⟩, ⟨⟨true,6814⟩,⟨true,6253⟩⟩,
        ⟨⟨false,511⟩,⟨false,1049⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6214885647611⟩,⟨false,6216424945862⟩⟩, [
        ⟨⟨false,6191559422821⟩,⟨false,6193114275460⟩⟩,
        ⟨⟨true,489221270719⟩,⟨true,488762352255⟩⟩,
        ⟨⟨false,46487301722⟩,⟨false,46553409486⟩⟩, ⟨⟨true,4562132238⟩,⟨true,4553352401⟩⟩,
        ⟨⟨false,464765024⟩,⟨false,465890632⟩⟩, ⟨⟨true,48458743⟩,⟨true,48316806⟩⟩,
        ⟨⟨false,5114583⟩,⟨false,5132662⟩⟩, ⟨⟨true,550330⟩,⟨true,547632⟩⟩,
        ⟨⟨false,59083⟩,⟨false,59903⟩⟩, ⟨⟨true,6789⟩,⟨true,6182⟩⟩,
        ⟨⟨false,488⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6214885647611⟩,⟨false,6216424945862⟩⟩,
        ⟨⟨true,491506137460⟩,⟨true,491047345929⟩⟩,
        ⟨⟨false,46720548097⟩,⟨false,46786774030⟩⟩, ⟨⟨true,4586407615⟩,⟨true,4577602278⟩⟩,
        ⟨⟨false,467332227⟩,⟨false,468461919⟩⟩, ⟨⟨true,48734336⟩,⟨true,48591827⟩⟩,
        ⟨⟨false,5144359⟩,⟨false,5162511⟩⟩, ⟨⟨true,553588⟩,⟨true,550877⟩⟩,
        ⟨⟨false,59441⟩,⟨false,60258⟩⟩, ⟨⟨true,6830⟩,⟨true,6221⟩⟩,
        ⟨⟨false,495⟩,⟨false,1081⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6238700691984⟩,⟨false,6240245525336⟩⟩, [
        ⟨⟨false,6215321390095⟩,⟨false,6216881846468⟩⟩,
        ⟨⟨true,487638530523⟩,⟨true,487178160219⟩⟩,
        ⟨⟨false,46593178928⟩,⟨false,46659462901⟩⟩, ⟨⟨true,4555018860⟩,⟨true,4546222109⟩⟩,
        ⟨⟨false,465244973⟩,⟨false,466372089⟩⟩, ⟨⟨true,48426245⟩,⟨true,48284137⟩⟩,
        ⟨⟨false,5116773⟩,⟨false,5134909⟩⟩, ⟨⟨true,550203⟩,⟨true,547456⟩⟩,
        ⟨⟨false,59069⟩,⟨false,59937⟩⟩, ⟨⟨true,6805⟩,⟨true,6150⟩⟩,
        ⟨⟨false,472⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6238700691984⟩,⟨false,6240245525336⟩⟩,
        ⟨⟨true,489919831361⟩,⟨true,489459589810⟩⟩,
        ⟨⟨false,46826665915⟩,⟨false,46893068093⟩⟩, ⟨⟨true,4579277935⟩,⟨true,4570455670⟩⟩,
        ⟨⟨false,467813286⟩,⟨false,468944488⟩⟩, ⟨⟨true,48701760⟩,⟨true,48559084⟩⟩,
        ⟨⟨false,5146552⟩,⟨false,5164762⟩⟩, ⟨⟨true,553461⟩,⟨true,550701⟩⟩,
        ⟨⟨false,59427⟩,⟨false,60292⟩⟩, ⟨⟨true,6846⟩,⟨true,6189⟩⟩,
        ⟨⟨false,479⟩,⟨false,1113⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6254449635284⟩,⟨false,6255998809911⟩⟩, [
        ⟨⟨false,6231017354332⟩,⟨false,6232582203652⟩⟩,
        ⟨⟨true,486352619264⟩,⟨true,485891195120⟩⟩,
        ⟨⟨false,46698829654⟩,⟨false,46765264537⟩⟩, ⟨⟨true,4546313445⟩,⟨true,4537499078⟩⟩,
        ⟨⟨false,465964340⟩,⟨false,467093349⟩⟩, ⟨⟨true,48366651⟩,⟨true,48224310⟩⟩,
        ⟨⟨false,5121702⟩,⟨false,5139905⟩⟩, ⟨⟨true,549814⟩,⟨true,547016⟩⟩,
        ⟨⟨false,59080⟩,⟨false,59996⟩⟩, ⟨⟨true,6821⟩,⟨true,6118⟩⟩,
        ⟨⟨false,456⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6254449635284⟩,⟨false,6255998809911⟩⟩,
        ⟨⟨true,488629554681⟩,⟨true,488168260968⟩⟩,
        ⟨⟨false,46932677380⟩,⟨false,46999230553⟩⟩, ⟨⟨true,4570542624⟩,⟨true,4561702721⟩⟩,
        ⟨⟨false,468535138⟩,⟨false,469668236⟩⟩, ⟨⟨true,48641961⟩,⟨true,48499049⟩⟩,
        ⟨⟨false,5151500⟩,⟨false,5169776⟩⟩, ⟨⟨true,553070⟩,⟨true,550260⟩⟩,
        ⟨⟨false,59438⟩,⟨false,60351⟩⟩, ⟨⟨true,6862⟩,⟨true,6157⟩⟩,
        ⟨⟨false,463⟩,⟨false,1145⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6264778365820⟩,⟨false,6266330837389⟩⟩, [
        ⟨⟨false,6241297151751⟩,⟨false,6242865334309⟩⟩,
        ⟨⟨true,485352327692⟩,⟨true,484890124690⟩⟩,
        ⟨⟨false,46796363396⟩,⟨false,46862922901⟩⟩, ⟨⟨true,4536783788⟩,⟨true,4527952383⟩⟩,
        ⟨⟨false,466897366⟩,⟨false,468028519⟩⟩, ⟨⟨true,48275134⟩,⟨true,48132494⟩⟩,
        ⟨⟨false,5130676⟩,⟨false,5148957⟩⟩, ⟨⟨true,548952⟩,⟨true,546100⟩⟩,
        ⟨⟨false,59143⟩,⟨false,60107⟩⟩, ⟨⟨true,6837⟩,⟨true,6086⟩⟩,
        ⟨⟨false,440⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6264778365820⟩,⟨false,6266330837389⟩⟩,
        ⟨⟨true,487624481930⟩,⟨true,487162410591⟩⟩,
        ⟨⟨false,47030679229⟩,⟨false,47097357163⟩⟩, ⟨⟨true,4560967042⟩,⟨true,4552110063⟩⟩,
        ⟨⟨false,469472682⟩,⟨false,470607929⟩⟩, ⟨⟨true,48549999⟩,⟨true,48406787⟩⟩,
        ⟨⟨false,5160521⟩,⟨false,5178873⟩⟩, ⟨⟨true,552201⟩,⟨true,549341⟩⟩,
        ⟨⟨false,59501⟩,⟨false,60463⟩⟩, ⟨⟨true,6878⟩,⟨true,6125⟩⟩,
        ⟨⟨false,447⟩,⟨false,1177⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6271496334550⟩,⟨false,6273051245137⟩⟩, [
        ⟨⟨false,6247972452575⟩,⟨false,6249543097984⟩⟩,
        ⟨⟨true,484599695558⟩,⟨true,484136919429⟩⟩,
        ⟨⟨false,46881352261⟩,⟨false,46948011907⟩⟩, ⟨⟨true,4527171912⟩,⟨true,4518324880⟩⟩,
        ⟨⟨false,467986102⟩,⟨false,469119536⟩⟩, ⟨⟨true,48151642⟩,⟨true,48008648⟩⟩,
        ⟨⟨false,5144686⟩,⟨false,5163058⟩⟩, ⟨⟨true,547379⟩,⟨true,544475⟩⟩,
        ⟨⟨false,59301⟩,⟨false,60314⟩⟩, ⟨⟨true,6840⟩,⟨true,6041⟩⟩,
        ⟨⟨false,424⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6271496334550⟩,⟨false,6273051245137⟩⟩,
        ⟨⟨true,486867024119⟩,⟨true,486404380336⟩⟩,
        ⟨⟨false,47116214705⟩,⟨false,47182992956⟩⟩, ⟨⟨true,4551293153⟩,⟨true,4542420501⟩⟩,
        ⟨⟨false,470568464⟩,⟨false,471706001⟩⟩, ⟨⟨true,48425700⟩,⟨true,48282138⟩⟩,
        ⟨⟨false,5174623⟩,⟨false,5193063⟩⟩, ⟨⟨true,550618⟩,⟨true,547703⟩⟩,
        ⟨⟨false,59662⟩,⟨false,60672⟩⟩, ⟨⟨true,6881⟩,⟨true,6080⟩⟩,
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
    ⟨true, ⟨⟨false,5567363417459⟩,⟨false,5574082115221⟩⟩, [
        ⟨⟨false,5532353548660⟩,⟨false,5539078335725⟩⟩,
        ⟨⟨true,621769218865⟩,⟨true,620532169230⟩⟩,
        ⟨⟨false,69695132667⟩,⟨false,69889030434⟩⟩, ⟨⟨true,7866310648⟩,⟨true,7838239315⟩⟩,
        ⟨⟨false,882685135⟩,⟨false,886561363⟩⟩, ⟨⟨true,100049460⟩,⟨true,99530639⟩⟩,
        ⟨⟨false,11237318⟩,⟨false,11305280⟩⟩, ⟨⟨true,1279097⟩,⟨true,1270311⟩⟩,
        ⟨⟨false,143764⟩,⟨false,144915⟩⟩, ⟨⟨true,16456⟩,⟨true,16275⟩⟩,
        ⟨⟨false,1824⟩,⟨false,1893⟩⟩, ⟨⟨true,237⟩,⟨true,186⟩⟩], [
        ⟨⟨false,5567363417459⟩,⟨false,5574082115221⟩⟩,
        ⟨⟨true,625709078949⟩,⟨true,624469573872⟩⟩,
        ⟨⟨false,70138537951⟩,⟨false,70333070528⟩⟩, ⟨⟨true,7916421487⟩,⟨true,7888237635⟩⟩,
        ⟨⟨false,888330157⟩,⟨false,892223768⟩⟩, ⟨⟨true,100690111⟩,⟨true,100168785⟩⟩,
        ⟨⟨false,11309549⟩,⟨false,11377852⟩⟩, ⟨⟨true,1287326⟩,⟨true,1278499⟩⟩,
        ⟨⟨false,144693⟩,⟨false,145848⟩⟩, ⟨⟨true,16560⟩,⟨true,16378⟩⟩,
        ⟨⟨false,1834⟩,⟨false,1904⟩⟩, ⟨⟨true,238⟩,⟨true,186⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9071063471329⟩,⟨false,9081490273063⟩⟩, [
        ⟨⟨false,9019297987050⟩,⟨false,9029738139222⟩⟩,
        ⟨⟨true,963266712044⟩,⟨true,961377078991⟩⟩,
        ⟨⟨false,103072028057⟩,⟨false,103358627224⟩⟩,
        ⟨⟨true,11152456430⟩,⟨true,11112420902⟩⟩, ⟨⟨false,1204433369⟩,⟨false,1209771909⟩⟩,
        ⟨⟨true,131893951⟩,⟨true,131202497⟩⟩, ⟨⟨false,14360228⟩,⟨false,14448113⟩⟩,
        ⟨⟨true,1589804⟩,⟨true,1578730⟩⟩, ⟨⟨false,174258⟩,⟨false,175696⟩⟩,
        ⟨⟨true,19531⟩,⟨true,19273⟩⟩, ⟨⟨false,2100⟩,⟨false,2222⟩⟩, ⟨⟨true,293⟩,⟨true,189⟩⟩], [
        ⟨⟨false,9071063471329⟩,⟨false,9081490273063⟩⟩,
        ⟨⟨true,968850990948⟩,⟨true,966958176220⟩⟩,
        ⟨⟨false,103676957485⟩,⟨false,103964406391⟩⟩,
        ⟨⟨true,11218502827⟩,⟨true,11178319269⟩⟩, ⟨⟨false,1211646189⟩,⟨false,1217007052⟩⟩,
        ⟨⟨true,132690081⟩,⟨true,131995488⟩⟩, ⟨⟨false,14447775⟩,⟨false,14536083⟩⟩,
        ⟨⟨true,1599558⟩,⟨true,1588434⟩⟩, ⟨⟨false,175335⟩,⟨false,176782⟩⟩,
        ⟨⟨true,19649⟩,⟨true,19393⟩⟩, ⟨⟨false,2111⟩,⟨false,2234⟩⟩, ⟨⟨true,294⟩,⟨true,190⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11256480855112⟩,⟨false,11268896282711⟩⟩, [
        ⟨⟨false,11197123316079⟩,⟨false,11209557668466⟩⟩,
        ⟨⟨true,1144903937879⟩,⟨true,1142676547621⟩⟩,
        ⟨⟨false,118202540463⟩,⟨false,118531938892⟩⟩,
        ⟨⟨true,12423118102⟩,⟨true,12378255930⟩⟩, ⟨⟨false,1310589947⟩,⟨false,1316439784⟩⟩,
        ⟨⟨true,140869680⟩,⟨true,140126093⟩⟩, ⟨⟨false,15112063⟩,⟨false,15205158⟩⟩,
        ⟨⟨true,1653815⟩,⟨true,1642202⟩⟩, ⟨⟨false,179610⟩,⟨false,181140⟩⟩,
        ⟨⟨true,20016⟩,⟨true,19701⟩⟩, ⟨⟨false,2113⟩,⟨false,2285⟩⟩, ⟨⟨true,325⟩,⟨true,173⟩⟩], [
        ⟨⟨false,11256480855112⟩,⟨false,11268896282711⟩⟩,
        ⟨⟨true,1151123539227⟩,⟨true,1148892808877⟩⟩,
        ⟨⟨false,118860736974⟩,⟨false,119191051790⟩⟩,
        ⟨⟨true,12493652383⟩,⟨true,12448632003⟩⟩, ⟨⟨false,1318180035⟩,⟨false,1324053450⟩⟩,
        ⟨⟨true,141697805⟩,⟨true,140950943⟩⟩, ⟨⟨false,15202308⟩,⟨false,15295837⟩⟩,
        ⟨⟨true,1663798⟩,⟨true,1652135⟩⟩, ⟨⟨false,180706⟩,⟨false,182247⟩⟩,
        ⟨⟨true,20135⟩,⟨true,19825⟩⟩, ⟨⟨false,2124⟩,⟨false,2297⟩⟩, ⟨⟨true,326⟩,⟨true,174⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12607532624919⟩,⟨false,12620977066934⟩⟩, [
        ⟨⟨false,12544975767145⟩,⟨false,12558442679321⟩⟩,
        ⟨⟨true,1237621551515⟩,⟨true,1235222127842⟩⟩,
        ⟨⟨false,124580459398⟩,⟨false,124928849947⟩⟩,
        ⟨⟨true,12866078185⟩,⟨true,12819397131⟩⟩, ⟨⟨false,1341210356⟩,⟨false,1347222360⟩⟩,
        ⟨⟨true,143016267⟩,⟨true,142258799⟩⟩, ⟨⟨false,15261085⟩,⟨false,15355366⟩⟩,
        ⟨⟨true,1664375⟩,⟨true,1652631⟩⟩, ⟨⟨false,180323⟩,⟨false,181906⟩⟩,
        ⟨⟨true,20092⟩,⟨true,19728⟩⟩, ⟨⟨false,2097⟩,⟨false,2317⟩⟩, ⟨⟨true,357⟩,⟨true,157⟩⟩], [
        ⟨⟨false,12607532624919⟩,⟨false,12620977066934⟩⟩,
        ⟨⟨true,1244062449722⟩,⟨true,1241659677457⟩⟩,
        ⟨⟨false,125254016031⟩,⟨false,125603341566⟩⟩,
        ⟨⟨true,12937684884⟩,⟨true,12890843050⟩⟩, ⟨⟨false,1348875205⟩,⟨false,1354911062⟩⟩,
        ⟨⟨true,143849661⟩,⟨true,143088891⟩⟩, ⟨⟨false,15351697⟩,⟨false,15446414⟩⟩,
        ⟨⟨true,1674386⟩,⟨true,1662590⟩⟩, ⟨⟨false,181419⟩,⟨false,183014⟩⟩,
        ⟨⟨true,20211⟩,⟨true,19852⟩⟩, ⟨⟨false,2108⟩,⟨false,2329⟩⟩, ⟨⟨true,358⟩,⟨true,158⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13435359860762⟩,⟨false,13449312092553⟩⟩, [
        ⟨⟨false,13371587050976⟩,⟨false,13385563699593⟩⟩,
        ⟨⟨true,1282336666049⟩,⟨true,1279850865446⟩⟩,
        ⟨⟨false,127004600036⟩,⟨false,127360975410⟩⟩,
        ⟨⟨true,12999148492⟩,⟨true,12951845912⟩⟩, ⟨⟨false,1348487944⟩,⟨false,1354544602⟩⟩,
        ⟨⟨true,143421386⟩,⟨true,142660824⟩⟩, ⟨⟨false,15283395⟩,⟨false,15377910⟩⟩,
        ⟨⟨true,1665657⟩,⟨true,1653854⟩⟩, ⟨⟨false,180371⟩,⟨false,182002⟩⟩,
        ⟨⟨true,20124⟩,⟨true,19712⟩⟩, ⟨⟨false,2081⟩,⟨false,2349⟩⟩, ⟨⟨true,389⟩,⟨true,141⟩⟩], [
        ⟨⟨false,13435359860762⟩,⟨false,13449312092553⟩⟩,
        ⟨⟨true,1288843987871⟩,⟨true,1286354851649⟩⟩,
        ⟨⟨false,127681807140⟩,⟨false,128039122057⟩⟩,
        ⟨⟨true,13070957408⟩,⟨true,13023493499⟩⟩, ⟨⟨false,1356163990⟩,⟨false,1362244551⟩⟩,
        ⟨⟨true,144255409⟩,⟨true,143491542⟩⟩, ⟨⟨false,15374040⟩,⟨false,15468995⟩⟩,
        ⟨⟨true,1675670⟩,⟨true,1663814⟩⟩, ⟨⟨false,181467⟩,⟨false,183110⟩⟩,
        ⟨⟨true,20243⟩,⟨true,19836⟩⟩, ⟨⟨false,2092⟩,⟨false,2361⟩⟩, ⟨⟨true,390⟩,⟨true,142⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13938093044187⟩,⟨false,13952279165532⟩⟩, [
        ⟨⟨false,13873927721932⟩,⟨false,13888139177189⟩⟩,
        ⟨⟨true,1302088393330⟩,⟨true,1299559557154⟩⟩,
        ⟨⟨false,127786837834⟩,⟨false,128146315383⟩⟩,
        ⟨⟨true,13030719902⟩,⟨true,12983234780⟩⟩, ⟨⟨false,1349760446⟩,⟨false,1355826977⟩⟩,
        ⟨⟨true,143473989⟩,⟨true,142712888⟩⟩, ⟨⟨false,15285524⟩,⟨false,15380107⟩⟩,
        ⟨⟨true,1665771⟩,⟨true,1653918⟩⟩, ⟨⟨false,180355⟩,⟨false,182034⟩⟩,
        ⟨⟨true,20156⟩,⟨true,19696⟩⟩, ⟨⟨false,2065⟩,⟨false,2381⟩⟩, ⟨⟨true,421⟩,⟨true,125⟩⟩], [
        ⟨⟨false,13938093044187⟩,⟨false,13952279165532⟩⟩,
        ⟨⟨true,1308611458099⟩,⟨true,1306079293543⟩⟩,
        ⟨⟨false,128464683455⟩,⟨false,128825101485⟩⟩,
        ⟨⟨true,13102555043⟩,⟨true,13054908501⟩⟩, ⟨⟨false,1357437570⟩,⟨false,1363528009⟩⟩,
        ⟨⟨true,144308057⟩,⟨true,143543651⟩⟩, ⟨⟨false,15376169⟩,⟨false,15471193⟩⟩,
        ⟨⟨true,1675784⟩,⟨true,1663878⟩⟩, ⟨⟨false,181451⟩,⟨false,183142⟩⟩,
        ⟨⟨true,20275⟩,⟨true,19820⟩⟩, ⟨⟨false,2076⟩,⟨false,2393⟩⟩, ⟨⟨true,422⟩,⟨true,126⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14240690668425⟩,⟨false,14254972757153⟩⟩, [
        ⟨⟨false,14176432161379⟩,⟨false,14190739928528⟩⟩,
        ⟨⟨true,1309488931285⟩,⟨true,1306938559776⟩⟩,
        ⟨⟨false,127972308631⟩,⟨false,128332831349⟩⟩,
        ⟨⟨true,13035547487⟩,⟨true,12988021784⟩⟩, ⟨⟨false,1349886842⟩,⟨false,1355954851⟩⟩,
        ⟨⟨true,143477461⟩,⟨true,142716273⟩⟩, ⟨⟨false,15285593⟩,⟨false,15380226⟩⟩,
        ⟨⟨true,1665803⟩,⟨true,1653902⟩⟩, ⟨⟨false,180339⟩,⟨false,182066⟩⟩,
        ⟨⟨true,20188⟩,⟨true,19680⟩⟩, ⟨⟨false,2049⟩,⟨false,2413⟩⟩, ⟨⟨true,453⟩,⟨true,109⟩⟩], [
        ⟨⟨false,14240690668425⟩,⟨false,14254972757153⟩⟩,
        ⟨⟨true,1316014399247⟩,⟨true,1313460701093⟩⟩,
        ⟨⟨false,128650217756⟩,⟨false,129011681104⟩⟩,
        ⟨⟨true,13107384349⟩,⟨true,13059697217⟩⟩, ⟨⟨false,1357564011⟩,⟨false,1363655930⟩⟩,
        ⟨⟨true,144311530⟩,⟨true,143547036⟩⟩, ⟨⟨false,15376238⟩,⟨false,15471312⟩⟩,
        ⟨⟨true,1675816⟩,⟨true,1663862⟩⟩, ⟨⟨false,181435⟩,⟨false,183174⟩⟩,
        ⟨⟨true,20307⟩,⟨true,19804⟩⟩, ⟨⟨false,2060⟩,⟨false,2425⟩⟩, ⟨⟨true,454⟩,⟨true,110⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14421209949209⟩,⟨false,14435522568887⟩⟩, [
        ⟨⟨false,14356941604723⟩,⟨false,14371279973793⟩⟩,
        ⟨⟨true,1311209089203⟩,⟨true,1308647691354⟩⟩,
        ⟨⟨false,127991793364⟩,⟨false,128352552872⟩⟩,
        ⟨⟨true,13035796315⟩,⟨true,12988266160⟩⟩, ⟨⟨false,1349890061⟩,⟨false,1355958188⟩⟩,
        ⟨⟨true,143477534⟩,⟨true,142716298⟩⟩, ⟨⟨false,15285577⟩,⟨false,15380258⟩⟩,
        ⟨⟨true,1665835⟩,⟨true,1653886⟩⟩, ⟨⟨false,180323⟩,⟨false,182098⟩⟩,
        ⟨⟨true,20220⟩,⟨true,19664⟩⟩, ⟨⟨false,2033⟩,⟨false,2445⟩⟩, ⟨⟨true,485⟩,⟨true,93⟩⟩], [
        ⟨⟨false,14421209949209⟩,⟨false,14435522568887⟩⟩,
        ⟨⟨true,1317734680464⟩,⟨true,1315169955979⟩⟩,
        ⟨⟨false,128669704122⟩,⟨false,129031404273⟩⟩,
        ⟨⟨true,13107633198⟩,⟨true,13059941614⟩⟩, ⟨⟨false,1357567230⟩,⟨false,1363659267⟩⟩,
        ⟨⟨true,144311603⟩,⟨true,143547061⟩⟩, ⟨⟨false,15376222⟩,⟨false,15471344⟩⟩,
        ⟨⟨true,1675848⟩,⟨true,1663846⟩⟩, ⟨⟨false,181419⟩,⟨false,183206⟩⟩,
        ⟨⟨true,20339⟩,⟨true,19788⟩⟩, ⟨⟨false,2044⟩,⟨false,2457⟩⟩, ⟨⟨true,486⟩,⟨true,94⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14527938767974⟩,⟨false,14542268438790⟩⟩, [
        ⟨⟨false,14463667796780⟩,⟨false,14478023245164⟩⟩,
        ⟨⟨true,1310623919143⟩,⟨true,1308056208299⟩⟩,
        ⟨⟨false,127996979676⟩,⟨false,128357816806⟩⟩,
        ⟨⟨true,13035744635⟩,⟨true,12988213346⟩⟩, ⟨⟨false,1349890595⟩,⟨false,1355958783⟩⟩,
        ⟨⟨true,143477547⟩,⟨true,142716263⟩⟩, ⟨⟨false,15285561⟩,⟨false,15380290⟩⟩,
        ⟨⟨true,1665852⟩,⟨true,1653855⟩⟩, ⟨⟨false,180307⟩,⟨false,182130⟩⟩,
        ⟨⟨true,20237⟩,⟨true,19633⟩⟩, ⟨⟨false,2017⟩,⟨false,2477⟩⟩, ⟨⟨true,502⟩,⟨true,62⟩⟩], [
        ⟨⟨false,14527938767974⟩,⟨false,14542268438790⟩⟩,
        ⟨⟨true,1317149484157⟩,⟨true,1314578446922⟩⟩,
        ⟨⟨false,128674890714⟩,⟨false,129036668490⟩⟩,
        ⟨⟨true,13107581516⟩,⟨true,13059888796⟩⟩, ⟨⟨false,1357567764⟩,⟨false,1363659862⟩⟩,
        ⟨⟨true,144311616⟩,⟨true,143547026⟩⟩, ⟨⟨false,15376206⟩,⟨false,15471376⟩⟩,
        ⟨⟨true,1675865⟩,⟨true,1663815⟩⟩, ⟨⟨false,181403⟩,⟨false,183238⟩⟩,
        ⟨⟨true,20356⟩,⟨true,19757⟩⟩, ⟨⟨false,2028⟩,⟨false,2489⟩⟩, ⟨⟨true,503⟩,⟨true,63⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14590475254894⟩,⟨false,14604824832412⟩⟩, [
        ⟨⟨false,14526190383876⟩,⟨false,14540565811738⟩⟩,
        ⟨⟨true,1309337493765⟩,⟨true,1306765641130⟩⟩,
        ⟨⟨false,128024623272⟩,⟨false,128385619795⟩⟩,
        ⟨⟨true,13035126707⟩,⟨true,12987590131⟩⟩, ⟨⟨false,1349904879⟩,⟨false,1355973263⟩⟩,
        ⟨⟨true,143477231⟩,⟨true,142715892⟩⟩, ⟨⟨false,15285548⟩,⟨false,15380325⟩⟩,
        ⟨⟨true,1665868⟩,⟨true,1653823⟩⟩, ⟨⟨false,180291⟩,⟨false,182162⟩⟩,
        ⟨⟨true,20253⟩,⟨true,19601⟩⟩, ⟨⟨false,2001⟩,⟨false,2509⟩⟩, ⟨⟨true,518⟩,⟨true,30⟩⟩], [
        ⟨⟨false,14590475254894⟩,⟨false,14604824832412⟩⟩,
        ⟨⟨true,1315862748027⟩,⟨true,1313287569849⟩⟩,
        ⟨⟨false,128702541504⟩,⟨false,129064478667⟩⟩,
        ⟨⟨true,13106963416⟩,⟨true,13059265410⟩⟩, ⟨⟨false,1357582051⟩,⟨false,1363674345⟩⟩,
        ⟨⟨true,144311300⟩,⟨true,143546655⟩⟩, ⟨⟨false,15376193⟩,⟨false,15471411⟩⟩,
        ⟨⟨true,1675881⟩,⟨true,1663783⟩⟩, ⟨⟨false,181387⟩,⟨false,183270⟩⟩,
        ⟨⟨true,20372⟩,⟨true,19725⟩⟩, ⟨⟨false,2012⟩,⟨false,2521⟩⟩, ⟨⟨true,519⟩,⟨true,31⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14626792625130⟩,⟨false,14641159688386⟩⟩, [
        ⟨⟨false,14562484126667⟩,⟨false,14576877113799⟩⟩,
        ⟨⟨true,1308039979223⟩,⟨true,1305465291535⟩⟩,
        ⟨⟨false,128071696103⟩,⟨false,128432877283⟩⟩,
        ⟨⟨true,13033394081⟩,⟨true,12985847870⟩⟩, ⟨⟨false,1349969524⟩,⟨false,1356038414⟩⟩,
        ⟨⟨true,143474809⟩,⟨true,142713401⟩⟩, ⟨⟨false,15285616⟩,⟨false,15380441⟩⟩,
        ⟨⟨true,1665884⟩,⟨true,1653791⟩⟩, ⟨⟨false,180275⟩,⟨false,182194⟩⟩,
        ⟨⟨true,20269⟩,⟨true,19569⟩⟩, ⟨⟨false,1985⟩,⟨false,2541⟩⟩, ⟨⟨true,534⟩,⟨false,2⟩⟩], [
        ⟨⟨false,14626792625130⟩,⟨false,14641159688386⟩⟩,
        ⟨⟨true,1314564363893⟩,⟨true,1311986351793⟩⟩,
        ⟨⟨false,128749646794⟩,⟨false,129111768618⟩⟩,
        ⟨⟨true,13105229561⟩,⟨true,13057521917⟩⟩, ⟨⟨false,1357646742⟩,⟨false,1363739543⟩⟩,
        ⟨⟨true,144308877⟩,⟨true,143544163⟩⟩, ⟨⟨false,15376261⟩,⟨false,15471527⟩⟩,
        ⟨⟨true,1675897⟩,⟨true,1663751⟩⟩, ⟨⟨false,181371⟩,⟨false,183302⟩⟩,
        ⟨⟨true,20388⟩,⟨true,19693⟩⟩, ⟨⟨false,1996⟩,⟨false,2553⟩⟩, ⟨⟨true,535⟩,⟨false,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14647696386567⟩,⟨false,14662077020768⟩⟩, [
        ⟨⟨false,14583360442093⟩,⟨false,14597767056959⟩⟩,
        ⟨⟨true,1306975136307⟩,⟨true,1304398464032⟩⟩,
        ⟨⟨false,128126406815⟩,⟨false,128487763059⟩⟩,
        ⟨⟨true,13030562453⟩,⟨true,12983003548⟩⟩, ⟨⟨false,1350117123⟩,⟨false,1356186891⟩⟩,
        ⟨⟨true,143467083⟩,⟨true,142705574⟩⟩, ⟨⟨false,15286002⟩,⟨false,15380878⟩⟩,
        ⟨⟨true,1665887⟩,⟨true,1653745⟩⟩, ⟨⟨false,180259⟩,⟨false,182226⟩⟩,
        ⟨⟨true,20285⟩,⟨true,19537⟩⟩, ⟨⟨false,1969⟩,⟨false,2573⟩⟩, ⟨⟨true,550⟩,⟨false,34⟩⟩], [
        ⟨⟨false,14647696386567⟩,⟨false,14662077020768⟩⟩,
        ⟨⟨true,1313498100524⟩,⟨true,1310918104824⟩⟩,
        ⟨⟨false,128804431557⟩,⟨false,129166728481⟩⟩,
        ⟨⟨true,13102394044⟩,⟨true,13054673702⟩⟩, ⟨⟨false,1357794544⟩,⟨false,1363888225⟩⟩,
        ⟨⟨true,144301138⟩,⟨true,143536325⟩⟩, ⟨⟨false,15376647⟩,⟨false,15471964⟩⟩,
        ⟨⟨true,1675900⟩,⟨true,1663705⟩⟩, ⟨⟨false,181355⟩,⟨false,183334⟩⟩,
        ⟨⟨true,20404⟩,⟨true,19661⟩⟩, ⟨⟨false,1980⟩,⟨false,2585⟩⟩, ⟨⟨true,551⟩,⟨false,33⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14659621530232⟩,⟨false,14674011961471⟩⟩, [
        ⟨⟨false,14595259199567⟩,⟨false,14609675648544⟩⟩,
        ⟨⟨true,1306185722207⟩,⟨true,1303607629660⟩⟩,
        ⟨⟨false,128179007331⟩,⟨false,128540514551⟩⟩,
        ⟨⟨true,13027042171⟩,⟨true,12979469377⟩⟩, ⟨⟨false,1350353736⟩,⟨false,1356424713⟩⟩,
        ⟨⟨true,143451130⟩,⟨true,142689480⟩⟩, ⟨⟨false,15287060⟩,⟨false,15381993⟩⟩,
        ⟨⟨true,1665837⟩,⟨true,1653647⟩⟩, ⟨⟨false,180243⟩,⟨false,182258⟩⟩,
        ⟨⟨true,20301⟩,⟨true,19505⟩⟩, ⟨⟨false,1953⟩,⟨false,2605⟩⟩, ⟨⟨true,566⟩,⟨false,66⟩⟩], [
        ⟨⟨false,14659621530232⟩,⟨false,14674011961471⟩⟩,
        ⟨⟨true,1312706920484⟩,⟨true,1310125505161⟩⟩,
        ⟨⟨false,128857150771⟩,⟨false,129219598767⟩⟩,
        ⟨⟨true,13098865748⟩,⟨true,13051131501⟩⟩, ⟨⟨false,1358031701⟩,⟨false,1364126591⟩⟩,
        ⟨⟨true,144285150⟩,⟨true,143520195⟩⟩, ⟨⟨false,15377708⟩,⟨false,15473082⟩⟩,
        ⟨⟨true,1675850⟩,⟨true,1663607⟩⟩, ⟨⟨false,181339⟩,⟨false,183366⟩⟩,
        ⟨⟨true,20420⟩,⟨true,19629⟩⟩, ⟨⟨false,1964⟩,⟨false,2617⟩⟩, ⟨⟨true,567⟩,⟨false,65⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14666364200622⟩,⟨false,14680761364255⟩⟩, [
        ⟨⟨false,14601979264185⟩,⟨false,14616402466207⟩⟩,
        ⟨⟨true,1305636282660⟩,⟨true,1303057178593⟩⟩,
        ⟨⟨false,128224060228⟩,⟨false,128585690201⟩⟩,
        ⟨⟨true,13023337210⟩,⟨true,12975750855⟩⟩, ⟨⟨false,1350659298⟩,⟨false,1356731699⟩⟩,
        ⟨⟨true,143425876⟩,⟨true,142664041⟩⟩, ⟨⟨false,15289132⟩,⟨false,15384128⟩⟩,
        ⟨⟨true,1665685⟩,⟨true,1653447⟩⟩, ⟨⟨false,180233⟩,⟨false,182296⟩⟩,
        ⟨⟨true,20317⟩,⟨true,19473⟩⟩, ⟨⟨false,1937⟩,⟨false,2637⟩⟩, ⟨⟨true,582⟩,⟨false,98⟩⟩], [
        ⟨⟨false,14666364200622⟩,⟨false,14680761364255⟩⟩,
        ⟨⟨true,1312155621866⟩,⟨true,1309573195086⟩⟩,
        ⟨⟨false,128902356996⟩,⟨false,129264927891⟩⟩,
        ⟨⟨true,13095148104⟩,⟨true,13047400269⟩⟩, ⟨⟨false,1358338314⟩,⟨false,1364434629⟩⟩,
        ⟨⟨true,144259809⟩,⟨true,143494670⟩⟩, ⟨⟨false,15379788⟩,⟨false,15475223⟩⟩,
        ⟨⟨true,1675698⟩,⟨true,1663407⟩⟩, ⟨⟨false,181329⟩,⟨false,183404⟩⟩,
        ⟨⟨true,20436⟩,⟨true,19597⟩⟩, ⟨⟨false,1948⟩,⟨false,2649⟩⟩, ⟨⟨true,583⟩,⟨false,97⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14670142787133⟩,⟨false,14684544409524⟩⟩, [
        ⟨⟨false,14605739956241⟩,⟨false,14620167626313⟩⟩,
        ⟨⟨true,1305270528208⟩,⟨true,1302690717018⟩⟩,
        ⟨⟨false,128259706326⟩,⟨false,128621432411⟩⟩,
        ⟨⟨true,13019856026⟩,⟨true,12972257393⟩⟩, ⟨⟨false,1350999970⟩,⟨false,1357073878⟩⟩,
        ⟨⟨true,143392489⟩,⟨true,142630436⟩⟩, ⟨⟨false,15292391⟩,⟨false,15387454⟩⟩,
        ⟨⟨true,1665385⟩,⟨true,1653098⟩⟩, ⟨⟨false,180241⟩,⟨false,182352⟩⟩,
        ⟨⟨true,20333⟩,⟨true,19441⟩⟩, ⟨⟨false,1921⟩,⟨false,2669⟩⟩, ⟨⟨true,598⟩,⟨false,130⟩⟩], [
        ⟨⟨false,14670142787133⟩,⟨false,14684544409524⟩⟩,
        ⟨⟨true,1311788119789⟩,⟨true,1309204985431⟩⟩,
        ⟨⟨false,128938174123⟩,⟨false,129300841316⟩⟩,
        ⟨⟨true,13091650151⟩,⟨true,13043890002⟩⟩, ⟨⟨false,1358680633⟩,⟨false,1364778461⟩⟩,
        ⟨⟨true,144226259⟩,⟨true,143460901⟩⟩, ⟨⟨false,15383064⟩,⟨false,15478566⟩⟩,
        ⟨⟨true,1675398⟩,⟨true,1663055⟩⟩, ⟨⟨false,181337⟩,⟨false,183460⟩⟩,
        ⟨⟨true,20452⟩,⟨true,19565⟩⟩, ⟨⟨false,1932⟩,⟨false,2681⟩⟩, ⟨⟨true,599⟩,⟨false,129⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14672241514070⟩,⟨false,14686646003623⟩⟩, [
        ⟨⟨false,14607825325748⟩,⟨false,14622255865372⟩⟩,
        ⟨⟨true,1305035231881⟩,⟨true,1302454936850⟩⟩,
        ⟨⟨false,128286296607⟩,⟨false,128648095813⟩⟩,
        ⟨⟨true,13016846467⟩,⟨true,12969237345⟩⟩, ⟨⟨false,1351341115⟩,⟨false,1357416501⟩⟩,
        ⟨⟨true,143353777⟩,⟨true,142591485⟩⟩, ⟨⟨false,15296772⟩,⟨false,15391908⟩⟩,
        ⟨⟨true,1664908⟩,⟨true,1652569⟩⟩, ⟨⟨false,180274⟩,⟨false,182433⟩⟩,
        ⟨⟨true,20349⟩,⟨true,19409⟩⟩, ⟨⟨false,1905⟩,⟨false,2701⟩⟩, ⟨⟨true,614⟩,⟨false,162⟩⟩], [
        ⟨⟨false,14672241514070⟩,⟨false,14686646003623⟩⟩,
        ⟨⟨true,1311551311592⟩,⟨true,1308967692606⟩⟩,
        ⟨⟨false,128964935795⟩,⟨false,129327676319⟩⟩,
        ⟨⟨true,13088621135⟩,⟨true,13040850455⟩⟩, ⟨⟨false,1359023993⟩,⟨false,1365123304⟩⟩,
        ⟨⟨true,144187296⟩,⟨true,143421699⟩⟩, ⟨⟨false,15387473⟩,⟨false,15483050⟩⟩,
        ⟨⟨true,1674916⟩,⟨true,1662522⟩⟩, ⟨⟨false,181370⟩,⟨false,183543⟩⟩,
        ⟨⟨true,20468⟩,⟨true,19533⟩⟩, ⟨⟨false,1916⟩,⟨false,2713⟩⟩, ⟨⟨true,615⟩,⟨false,161⟩⟩,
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
        (hz : (⟨⟨true,510487541467⟩,⟨true,500670473362⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,510487541467⟩,⟨true,500670473362⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z30B0
