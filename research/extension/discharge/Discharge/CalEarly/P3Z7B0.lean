import Discharge.CalEarly.P3Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z7B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z7D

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

private def midA : Iv := ⟨⟨false,22363146053459⟩,⟨false,22365186041381⟩⟩
private def halfA : Iv := ⟨⟨false,4005143051384⟩,⟨false,4005206511924⟩⟩
private def midB : Iv := ⟨⟨false,30570172166629⟩,⟨false,30571223890860⟩⟩
private def halfB : Iv := ⟨⟨false,4200831337556⟩,⟨false,4201883061787⟩⟩
private def midDiff : Iv := ⟨⟨true,8207026113174⟩,⟨true,8206037849478⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132415478806⟩,⟨true,4132363286691⟩⟩,
    ⟨⟨false,131903242624⟩,⟨false,131904174056⟩⟩, ⟨⟨false,1165414438⟩,⟨false,1165505398⟩⟩,
    ⟨⟨true,13631756⟩,⟨true,13631619⟩⟩, ⟨⟨true,1034209⟩,⟨true,1034116⟩⟩,
    ⟨⟨false,11008⟩,⟨false,11012⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132359477866⟩,⟨false,4132419323717⟩⟩,
    ⟨⟨false,133763426659⟩,⟨false,133799467271⟩⟩, ⟨⟨false,1492104819⟩,⟨false,1492779921⟩⟩,
    ⟨⟨true,13118870⟩,⟨true,13105814⟩⟩, ⟨⟨true,1376206⟩,⟨true,1374899⟩⟩,
    ⟨⟨false,6469⟩,⟨false,6494⟩⟩, ⟨⟨false,2177⟩,⟨false,2187⟩⟩, ⟨⟨false,20⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1757830364303⟩,⟨false,1758405380611⟩⟩, [
        ⟨⟨false,1746819988707⟩,⟨false,1747400187196⟩⟩,
        ⟨⟨true,195754030547⟩,⟨true,195599429216⟩⟩,
        ⟨⟨false,21932323209⟩,⟨false,21959932862⟩⟩, ⟨⟨true,2466882098⟩,⟨true,2462603003⟩⟩,
        ⟨⟨false,276879652⟩,⟨false,277496237⟩⟩, ⟨⟨true,31257238⟩,⟨true,31172216⟩⟩,
        ⟨⟨false,3514110⟩,⟨false,3525516⟩⟩, ⟨⟨true,398179⟩,⟨true,396651⟩⟩,
        ⟨⟨false,44816⟩,⟨false,45042⟩⟩, ⟨⟨true,5119⟩,⟨true,5051⟩⟩,
        ⟨⟨false,548⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1757830364303⟩,⟨false,1758405380611⟩⟩,
        ⟨⟨true,196990316783⟩,⟨true,196835705017⟩⟩,
        ⟨⟨false,22071323434⟩,⟨false,22099002267⟩⟩, ⟨⟨true,2482547039⟩,⟨true,2478252337⟩⟩,
        ⟨⟨false,278643858⟩,⟨false,279263098⟩⟩, ⟨⟨true,31456784⟩,⟨true,31371361⟩⟩,
        ⟨⟨false,3536616⟩,⟨false,3548087⟩⟩, ⟨⟨true,400735⟩,⟨true,399202⟩⟩,
        ⟨⟨false,45106⟩,⟨false,45332⟩⟩, ⟨⟨true,5157⟩,⟨true,5083⟩⟩,
        ⟨⟨false,555⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3044302559266⟩,⟨false,3045249591850⟩⟩, [
        ⟨⟨false,3027179218484⟩,⟨false,3028135228764⟩⟩,
        ⟨⟨true,320644375438⟩,⟨true,320387508813⟩⟩,
        ⟨⟨false,34116898128⟩,⟨false,34161064829⟩⟩, ⟨⟨true,3661048645⟩,⟨true,3654491026⟩⟩,
        ⟨⟨false,393678472⟩,⟨false,394584528⟩⟩, ⟨⟨true,42758223⟩,⟨true,42638103⟩⟩,
        ⟨⟨false,4641633⟩,⟨false,4657191⟩⟩, ⟨⟨true,509740⟩,⟨true,507704⟩⟩,
        ⟨⟨false,55754⟩,⟨false,56074⟩⟩, ⟨⟨true,6232⟩,⟨true,6110⟩⟩,
        ⟨⟨false,630⟩,⟨false,737⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3044302559266⟩,⟨false,3045249591850⟩⟩,
        ⟨⟨true,322478592741⟩,⟨true,322221755885⟩⟩,
        ⟨⟨false,34314496885⟩,⟨false,34358762044⟩⟩, ⟨⟨true,3682472340⟩,⟨true,3675892906⟩⟩,
        ⟨⟨false,396008379⟩,⟨false,396918036⟩⟩, ⟨⟨true,43013621⟩,⟨true,42892970⟩⟩,
        ⟨⟨false,4669640⟩,⟨false,4685275⟩⟩, ⟨⟨true,512839⟩,⟨true,510798⟩⟩,
        ⟨⟨false,56097⟩,⟨false,56419⟩⟩, ⟨⟨true,6275⟩,⟨true,6148⟩⟩,
        ⟨⟨false,637⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3978039631332⟩,⟨false,3979221293899⟩⟩, [
        ⟨⟨false,3957702652776⟩,⟨false,3958895897272⟩⟩,
        ⟨⟨true,397836155966⟩,⟨true,397511952106⟩⟩,
        ⟨⟨false,40525558599⟩,⟨false,40579398487⟩⟩, ⟨⟨true,4196076996⟩,⟨true,4188364053⟩⟩,
        ⟨⟨false,438263190⟩,⟨false,439295774⟩⟩, ⟨⟨true,46503832⟩,⟨true,46370516⟩⟩,
        ⟨⟨false,4954823⟩,⟨false,4971741⟩⟩, ⟨⟨true,536232⟩,⟨true,534032⟩⟩,
        ⟨⟨false,57952⟩,⟨false,58329⟩⟩, ⟨⟨true,6443⟩,⟨true,6273⟩⟩,
        ⟨⟨false,621⟩,⟨false,777⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3978039631332⟩,⟨false,3979221293899⟩⟩,
        ⟨⟨true,399938045826⟩,⟨true,399613912914⟩⟩,
        ⟨⟨false,40745514789⟩,⟨false,40799464775⟩⟩, ⟨⟨true,4219374635⟩,⟨true,4211637607⟩⟩,
        ⟨⟨false,440750161⟩,⟨false,441786643⟩⟩, ⟨⟨true,46772481⟩,⟨true,46638589⟩⟩,
        ⟨⟨false,4983942⟩,⟨false,5000941⟩⟩, ⟨⟨true,539427⟩,⟨true,537217⟩⟩,
        ⟨⟨false,58303⟩,⟨false,58684⟩⟩, ⟨⟨true,6488⟩,⟨true,6311⟩⟩,
        ⟨⟨false,628⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4650163865857⟩,⟨false,4651488981385⟩⟩, [
        ⟨⟨false,4628255888740⟩,⟨false,4629594258616⟩⟩,
        ⟨⟨true,443634581606⟩,⟨true,443266111947⟩⟩,
        ⟨⟨false,43659424306⟩,⟨false,43718731218⟩⟩, ⟨⟨true,4412078572⟩,⟨true,4403816687⟩⟩,
        ⟨⟨false,453129640⟩,⟨false,454212465⟩⟩, ⟨⟨true,47537659⟩,⟨true,47399947⟩⟩,
        ⟨⟨false,5026340⟩,⟨false,5043654⟩⟩, ⟨⟨true,541271⟩,⟨true,538996⟩⟩,
        ⟨⟨false,58275⟩,⟨false,58704⟩⟩, ⟨⟨true,6492⟩,⟨true,6273⟩⟩,
        ⟨⟨false,605⟩,⟨false,809⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4650163865857⟩,⟨false,4651488981385⟩⟩,
        ⟨⟨true,445844450140⟩,⟨true,445476079168⟩⟩,
        ⟨⟨false,43886833099⟩,⟨false,43946254403⟩⟩, ⟨⟨true,4435893021⟩,⟨true,4427606311⟩⟩,
        ⟨⟨false,455652472⟩,⟨false,456739276⟩⟩, ⟨⟨true,47808816⟩,⟨true,47670520⟩⟩,
        ⟨⟨false,5055633⟩,⟨false,5073031⟩⟩, ⟨⟨true,544479⟩,⟨true,542196⟩⟩,
        ⟨⟨false,58627⟩,⟨false,59059⟩⟩, ⟨⟨true,6537⟩,⟨true,6311⟩⟩,
        ⟨⟨false,612⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5129980458533⟩,⟨false,5131389844470⟩⟩, [
        ⟨⟨false,5107380363955⟩,⟨false,5108803996135⟩⟩,
        ⟨⟨true,469304278269⟩,⟨true,468906686808⟩⟩,
        ⟨⟨false,45040172746⟩,⟨false,45102425585⟩⟩, ⟨⟨true,4487121221⟩,⟨true,4478622056⟩⟩,
        ⟨⟨false,457206158⟩,⟨false,458306338⟩⟩, ⟨⟨true,47762275⟩,⟨true,47623333⟩⟩,
        ⟨⟨false,5038632⟩,⟨false,5056061⟩⟩, ⟨⟨true,541981⟩,⟨true,539655⟩⟩,
        ⟨⟨false,58289⟩,⟨false,58766⟩⟩, ⟨⟨true,6524⟩,⟨true,6257⟩⟩,
        ⟨⟨false,589⟩,⟨false,841⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5129980458533⟩,⟨false,5131389844470⟩⟩,
        ⟨⟨true,471551629593⟩,⟨true,471154151210⟩⟩,
        ⟨⟨false,45269624958⟩,⟨false,45331993626⟩⟩, ⟨⟨true,4511047857⟩,⟨true,4502523662⟩⟩,
        ⟨⟨false,459735157⟩,⟨false,460839342⟩⟩, ⟨⟨true,48033776⟩,⟨true,47894249⟩⟩,
        ⟨⟨false,5067943⟩,⟨false,5085458⟩⟩, ⟨⟨true,545190⟩,⟨true,542856⟩⟩,
        ⟨⟨false,58641⟩,⟨false,59121⟩⟩, ⟨⟨true,6569⟩,⟨true,6295⟩⟩,
        ⟨⟨false,596⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5469685289980⟩,⟨false,5471141512843⟩⟩, [
        ⟨⟨false,5446826816564⟩,⟨false,5448297812082⟩⟩,
        ⟨⟨true,482470053757⟩,⟨true,482053226155⟩⟩,
        ⟨⟨false,45555463234⟩,⟨false,45619187146⟩⟩, ⟨⟨true,4507638068⟩,⟨true,4499050740⟩⟩,
        ⟨⟨false,458024753⟩,⟨false,459129749⟩⟩, ⟨⟨true,47795667⟩,⟨true,47656448⟩⟩,
        ⟨⟨false,5039964⟩,⟨false,5057449⟩⟩, ⟨⟨true,542060⟩,⟨true,539686⟩⟩,
        ⟨⟨false,58273⟩,⟨false,58798⟩⟩, ⟨⟨true,6556⟩,⟨true,6241⟩⟩,
        ⟨⟨false,573⟩,⟨false,873⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5469685289980⟩,⟨false,5471141512843⟩⟩,
        ⟨⟨true,484727642824⟩,⟨true,484310933862⟩⟩,
        ⟨⟨false,45785325910⟩,⟨false,45849166066⟩⟩, ⟨⟨true,4531581360⟩,⟨true,4522968956⟩⟩,
        ⟨⟨false,460554428⟩,⟨false,461663436⟩⟩, ⟨⟨true,48067198⟩,⟨true,47927390⟩⟩,
        ⟨⟨false,5069275⟩,⟨false,5086848⟩⟩, ⟨⟨true,545269⟩,⟨true,542887⟩⟩,
        ⟨⟨false,58625⟩,⟨false,59153⟩⟩, ⟨⟨true,6601⟩,⟨true,6279⟩⟩,
        ⟨⟨false,580⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5708207562299⟩,⟨false,5709687677184⟩⟩, [
        ⟨⟨false,5685278667363⟩,⟨false,5686773783916⟩⟩,
        ⟨⟨true,488176012562⟩,⟨true,487746384105⟩⟩,
        ⟨⟨false,45695736945⟩,⟨false,45760095156⟩⟩, ⟨⟨true,4511216962⟩,⟨true,4502605009⟩⟩,
        ⟨⟨false,458117002⟩,⟨false,459222906⟩⟩, ⟨⟨true,47798163⟩,⟨true,47658872⟩⟩,
        ⟨⟨false,5040006⟩,⟨false,5057540⟩⟩, ⟨⟨true,542092⟩,⟨true,539670⟩⟩,
        ⟨⟨false,58257⟩,⟨false,58830⟩⟩, ⟨⟨true,6588⟩,⟨true,6225⟩⟩,
        ⟨⟨false,557⟩,⟨false,905⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5708207562299⟩,⟨false,5709687677184⟩⟩,
        ⟨⟨true,490435384594⟩,⟨true,490005876028⟩⟩,
        ⟨⟨false,45925645934⟩,⟨false,45990120480⟩⟩, ⟨⟨true,4535161486⟩,⟨true,4526524454⟩⟩,
        ⟨⟨false,460646711⟩,⟨false,461756624⟩⟩, ⟨⟨true,48069694⟩,⟨true,47929815⟩⟩,
        ⟨⟨false,5069317⟩,⟨false,5086939⟩⟩, ⟨⟨true,545301⟩,⟨true,542871⟩⟩,
        ⟨⟨false,58609⟩,⟨false,59185⟩⟩, ⟨⟨true,6633⟩,⟨true,6263⟩⟩,
        ⟨⟨false,564⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5874302694571⟩,⟨false,5875793191217⟩⟩, [
        ⟨⟨false,5851365542120⟩,⟨false,5852871094209⟩⟩,
        ⟨⟨true,489671835294⟩,⟨true,489233598730⟩⟩,
        ⟨⟨false,45712108034⟩,⟨false,45776645328⟩⟩, ⟨⟨true,4511419802⟩,⟨true,4502804559⟩⟩,
        ⟨⟨false,458119562⟩,⟨false,459225560⟩⟩, ⟨⟨true,47798226⟩,⟨true,47658886⟩⟩,
        ⟨⟨false,5039990⟩,⟨false,5057572⟩⟩, ⟨⟨true,542124⟩,⟨true,539654⟩⟩,
        ⟨⟨false,58241⟩,⟨false,58862⟩⟩, ⟨⟨true,6620⟩,⟨true,6209⟩⟩,
        ⟨⟨false,541⟩,⟨false,937⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5874302694571⟩,⟨false,5875793191217⟩⟩,
        ⟨⟨true,491931307934⟩,⟨true,491493191248⟩⟩,
        ⟨⟨false,45942018320⟩,⟨false,46006671962⟩⟩, ⟨⟨true,4535364343⟩,⟨true,4526724023⟩⟩,
        ⟨⟨false,460649271⟩,⟨false,461759279⟩⟩, ⟨⟨true,48069757⟩,⟨true,47929829⟩⟩,
        ⟨⟨false,5069301⟩,⟨false,5086971⟩⟩, ⟨⟨true,545333⟩,⟨true,542855⟩⟩,
        ⟨⟨false,58593⟩,⟨false,59217⟩⟩, ⟨⟨true,6665⟩,⟨true,6247⟩⟩,
        ⟨⟨false,548⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5989006423013⟩,⟨false,5990504047215⟩⟩, [
        ⟨⟨false,5966066118688⟩,⟨false,5967578825939⟩⟩,
        ⟨⟨true,488985666547⟩,⟨true,488541555025⟩⟩,
        ⟨⟨false,45718344223⟩,⟨false,45782961103⟩⟩, ⟨⟨true,4511355824⟩,⟨true,4502739365⟩⟩,
        ⟨⟨false,458120249⟩,⟨false,459226305⟩⟩, ⟨⟨true,47798239⟩,⟨true,47658851⟩⟩,
        ⟨⟨false,5039974⟩,⟨false,5057604⟩⟩, ⟨⟨true,542141⟩,⟨true,539623⟩⟩,
        ⟨⟨false,58225⟩,⟨false,58894⟩⟩, ⟨⟨true,6637⟩,⟨true,6178⟩⟩,
        ⟨⟨false,525⟩,⟨false,969⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5989006423013⟩,⟨false,5990504047215⟩⟩,
        ⟨⟨true,491245106754⟩,⟨true,490801115387⟩⟩,
        ⟨⟨false,45948254865⟩,⟨false,46012988095⟩⟩, ⟨⟨true,4535300360⟩,⟨true,4526658825⟩⟩,
        ⟨⟨false,460649958⟩,⟨false,461760024⟩⟩, ⟨⟨true,48069770⟩,⟨true,47929794⟩⟩,
        ⟨⟨false,5069285⟩,⟨false,5087003⟩⟩, ⟨⟨true,545350⟩,⟨true,542824⟩⟩,
        ⟨⟨false,58577⟩,⟨false,59249⟩⟩, ⟨⟨true,6682⟩,⟨true,6216⟩⟩,
        ⟨⟨false,532⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6067564298905⟩,⟨false,6069070101963⟩⟩, [
        ⟨⟨false,6044605795191⟩,⟨false,6046126759031⟩⟩,
        ⟨⟨true,487333450278⟩,⟨true,486885263664⟩⟩,
        ⟨⟨false,45754579040⟩,⟨false,45819358629⟩⟩, ⟨⟨true,4510530805⟩,⟨true,4501908646⟩⟩,
        ⟨⟨false,458139647⟩,⟨false,459245914⟩⟩, ⟨⟨true,47797794⟩,⟨true,47658352⟩⟩,
        ⟨⟨false,5039964⟩,⟨false,5057642⟩⟩, ⟨⟨true,542157⟩,⟨true,539591⟩⟩,
        ⟨⟨false,58209⟩,⟨false,58926⟩⟩, ⟨⟨true,6653⟩,⟨true,6146⟩⟩,
        ⟨⟨false,509⟩,⟨false,1001⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6067564298905⟩,⟨false,6069070101963⟩⟩,
        ⟨⟨true,489592475972⟩,⟨true,489144410554⟩⟩,
        ⟨⟨false,45984499438⟩,⟨false,46049395374⟩⟩, ⟨⟨true,4534475104⟩,⟨true,4525827870⟩⟩,
        ⟨⟨false,460669362⟩,⟨false,461779638⟩⟩, ⟨⟨true,48069325⟩,⟨true,47929295⟩⟩,
        ⟨⟨false,5069275⟩,⟨false,5087041⟩⟩, ⟨⟨true,545366⟩,⟨true,542792⟩⟩,
        ⟨⟨false,58561⟩,⟨false,59281⟩⟩, ⟨⟨true,6698⟩,⟨true,6184⟩⟩,
        ⟨⟨false,516⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6120922677260⟩,⟨false,6122436291826⟩⟩, [
        ⟨⟨false,6097928706916⟩,⟨false,6099457572981⟩⟩,
        ⟨⟨true,485405469286⟩,⟨true,484954418185⟩⟩,
        ⟨⟨false,45825298749⟩,⟨false,45890274290⟩⟩, ⟨⟨true,4507900229⟩,⟨true,4499267374⟩⟩,
        ⟨⟨false,458238789⟩,⟨false,459345648⟩⟩, ⟨⟨true,47794030⟩,⟨true,47654516⟩⟩,
        ⟨⟨false,5040085⟩,⟨false,5057813⟩⟩, ⟨⟨true,542173⟩,⟨true,539559⟩⟩,
        ⟨⟨false,58193⟩,⟨false,58958⟩⟩, ⟨⟨true,6669⟩,⟨true,6114⟩⟩,
        ⟨⟨false,493⟩,⟨false,1033⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6120922677260⟩,⟨false,6122436291826⟩⟩,
        ⟨⟨true,487663175714⟩,⟨true,487212247472⟩⟩,
        ⟨⟨false,46055268891⟩,⟨false,46120360765⟩⟩, ⟨⟨true,4531842634⟩,⟨true,4523184692⟩⟩,
        ⟨⟨false,460768577⟩,⟨false,461879443⟩⟩, ⟨⟨true,48065560⟩,⟨true,47925457⟩⟩,
        ⟨⟨false,5069396⟩,⟨false,5087212⟩⟩, ⟨⟨true,545382⟩,⟨true,542760⟩⟩,
        ⟨⟨false,58545⟩,⟨false,59313⟩⟩, ⟨⟨true,6714⟩,⟨true,6152⟩⟩,
        ⟨⟨false,500⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6156865832973⟩,⟨false,6158386240516⟩⟩, [
        ⟨⟨false,6133824088170⟩,⟨false,6135359831254⟩⟩,
        ⟨⟨true,483562543102⟩,⟨true,483109455328⟩⟩,
        ⟨⟨false,45920600728⟩,⟨false,45985771600⟩⟩, ⟨⟨true,4502936487⟩,⟨true,4494289047⟩⟩,
        ⟨⟨false,458499122⟩,⟨false,459607018⟩⟩, ⟨⟨true,47780304⟩,⟨true,47640676⟩⟩,
        ⟨⟨false,5040793⟩,⟨false,5058571⟩⟩, ⟨⟨true,542158⟩,⟨true,539496⟩⟩,
        ⟨⟨false,58177⟩,⟨false,58990⟩⟩, ⟨⟨true,6685⟩,⟨true,6082⟩⟩,
        ⟨⟨false,477⟩,⟨false,1065⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6156865832973⟩,⟨false,6158386240516⟩⟩,
        ⟨⟨true,485817761324⟩,⟨true,485364798341⟩⟩,
        ⟨⟨false,46150701382⟩,⟨false,46215988596⟩⟩, ⟨⟨true,4526871999⟩,⟨true,4518199465⟩⟩,
        ⟨⟨false,461029272⟩,⟨false,462141179⟩⟩, ⟨⟨true,48051816⟩,⟨true,47911599⟩⟩,
        ⟨⟨false,5070104⟩,⟨false,5087972⟩⟩, ⟨⟨true,545367⟩,⟨true,542697⟩⟩,
        ⟨⟨false,58529⟩,⟨false,59345⟩⟩, ⟨⟨true,6730⟩,⟨true,6120⟩⟩,
        ⟨⟨false,484⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6180877951451⟩,⟨false,6182403927371⟩⟩, [
        ⟨⟨false,6157782718583⟩,⟨false,6159324099000⟩⟩,
        ⟨⟨true,481967121997⟩,⟨true,481512573660⟩⟩,
        ⟨⟨false,46027298218⟩,⟨false,46092646222⟩⟩, ⟨⟨true,4495769886⟩,⟨true,4487105452⟩⟩,
        ⟨⟨false,458982535⟩,⟨false,460091945⟩⟩, ⟨⟨true,47747581⟩,⟨true,47607782⟩⟩,
        ⟨⟨false,5042996⟩,⟨false,5060832⟩⟩, ⟨⟨true,542030⟩,⟨true,539319⟩⟩,
        ⟨⟨false,58163⟩,⟨false,59024⟩⟩, ⟨⟨true,6701⟩,⟨true,6050⟩⟩,
        ⟨⟨false,461⟩,⟨false,1097⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6180877951451⟩,⟨false,6182403927371⟩⟩,
        ⟨⟨true,484218747657⟩,⟨true,483764325936⟩⟩,
        ⟨⟨false,46257641218⟩,⟨false,46323105604⟩⟩, ⟨⟨true,4519688984⟩,⟨true,4510999440⟩⟩,
        ⟨⟨false,461513801⟩,⟨false,462627224⟩⟩, ⟨⟨true,48019015⟩,⟨true,47878627⟩⟩,
        ⟨⟨false,5072313⟩,⟨false,5090239⟩⟩, ⟨⟨true,545239⟩,⟨true,542519⟩⟩,
        ⟨⟨false,58515⟩,⟨false,59379⟩⟩, ⟨⟨true,6746⟩,⟨true,6088⟩⟩,
        ⟨⟨false,468⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6196787045202⟩,⟨false,6198317397969⟩⟩, [
        ⟨⟨false,6173638325176⟩,⟨false,6175184134440⟩⟩,
        ⟨⟨true,480668502193⟩,⟨true,480212891964⟩⟩,
        ⟨⟨false,46133962627⟩,⟨false,46199462646⟩⟩, ⟨⟨true,4486983457⟩,⟨true,4478301286⟩⟩,
        ⟨⟨false,459708392⟩,⟨false,460819705⟩⟩, ⟨⟨true,47687467⟩,⟨true,47547432⟩⟩,
        ⟨⟨false,5047969⟩,⟨false,5065870⟩⟩, ⟨⟨true,541637⟩,⟨true,538878⟩⟩,
        ⟨⟨false,58174⟩,⟨false,59083⟩⟩, ⟨⟨true,6717⟩,⟨true,6018⟩⟩,
        ⟨⟨false,445⟩,⟨false,1129⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6196787045202⟩,⟨false,6198317397969⟩⟩,
        ⟨⟨true,482915721828⟩,⟨true,482460239897⟩⟩,
        ⟨⟨false,46364669611⟩,⟨false,46430286104⟩⟩, ⟨⟨true,4510872399⟩,⟨true,4502165095⟩⟩,
        ⟨⟨false,462242161⟩,⟨false,463357492⟩⟩, ⟨⟨true,47958692⟩,⟨true,47818070⟩⟩,
        ⟨⟨false,5077304⟩,⟨false,5095295⟩⟩, ⟨⟨true,544846⟩,⟨true,542077⟩⟩,
        ⟨⟨false,58526⟩,⟨false,59439⟩⟩, ⟨⟨true,6762⟩,⟨true,6056⟩⟩,
        ⟨⟨false,452⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6207240530050⟩,⟨false,6208774213768⟩⟩, [
        ⟨⟨false,6184042315959⟩,⟨false,6185591492768⟩⟩,
        ⟨⟨true,479656432623⟩,⟨true,479200036095⟩⟩,
        ⟨⟨false,46232614837⟩,⟨false,46298240658⟩⟩, ⟨⟨true,4477347444⟩,⟨true,4468648082⟩⟩,
        ⟨⟨false,460651545⟩,⟨false,461765022⟩⟩, ⟨⟨true,47594984⟩,⟨true,47454650⟩⟩,
        ⟨⟨false,5057036⟩,⟨false,5075017⟩⟩, ⟨⟨true,540766⟩,⟨true,537955⟩⟩,
        ⟨⟨false,58238⟩,⟨false,59196⟩⟩, ⟨⟨true,6733⟩,⟨true,5986⟩⟩,
        ⟨⟨false,429⟩,⟨false,1161⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6207240530050⟩,⟨false,6208774213768⟩⟩,
        ⟨⟨true,481898817743⟩,⟨true,481442550740⟩⟩,
        ⟨⟨false,46463795007⟩,⟨false,46529537441⟩⟩, ⟨⟨true,4501189974⟩,⟨true,4492465447⟩⟩,
        ⟨⟨false,463189876⟩,⟨false,464307374⟩⟩, ⟨⟨true,47865758⟩,⟨true,47724837⟩⟩,
        ⟨⟨false,5086415⟩,⟨false,5104485⟩⟩, ⟨⟨true,543971⟩,⟨true,541151⟩⟩,
        ⟨⟨false,58591⟩,⟨false,59552⟩⟩, ⟨⟨true,6778⟩,⟨true,6024⟩⟩,
        ⟨⟨false,436⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6214052573909⟩,⟨false,6215588726898⟩⟩, [
        ⟨⟨false,6190811121952⟩,⟨false,6192362792093⟩⟩,
        ⟨⟨true,478893500658⟩,⟨true,478436524348⟩⟩,
        ⟨⟨false,46318739346⟩,⟨false,46384466458⟩⟩, ⟨⟨true,4467610231⟩,⟨true,4458895074⟩⟩,
        ⟨⟨false,461754126⟩,⟨false,462869909⟩⟩, ⟨⟨true,47469957⟩,⟨true,47329271⟩⟩,
        ⟨⟨false,5071216⟩,⟨false,5089286⟩⟩, ⟨⟨true,539173⟩,⟨true,536310⟩⟩,
        ⟨⟨false,58399⟩,⟨false,59406⟩⟩, ⟨⟨true,6736⟩,⟨true,5941⟩⟩,
        ⟨⟨false,413⟩,⟨false,1193⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6214052573909⟩,⟨false,6215588726898⟩⟩,
        ⟨⟨true,481130997196⟩,⟨true,480674151095⟩⟩,
        ⟨⟨false,46550473074⟩,⟨false,46616316985⟩⟩, ⟨⟨true,4491389982⟩,⟨true,4482649612⟩⟩,
        ⟨⟨false,464299588⟩,⟨false,465419401⟩⟩, ⟨⟨true,47739923⟩,⟨true,47598645⟩⟩,
        ⟨⟨false,5100687⟩,⟨false,5118847⟩⟩, ⟨⟨true,542370⟩,⟨true,539493⟩⟩,
        ⟨⟨false,58753⟩,⟨false,59762⟩⟩, ⟨⟨true,6781⟩,⟨true,5979⟩⟩,
        ⟨⟨false,420⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5758756603014⟩,⟨false,5765717898664⟩⟩, [
        ⟨⟨false,5721634684442⟩,⟨false,5728603740502⟩⟩,
        ⟨⟨true,651086062843⟩,⟨true,649776541287⟩⟩,
        ⟨⟨false,73890942957⟩,⟨false,74099551494⟩⟩, ⟨⟨true,8444510861⟩,⟨true,8413869972⟩⟩,
        ⟨⟨false,959336738⟩,⟨false,963625953⟩⟩, ⟨⟨true,110105782⟩,⟨true,109524050⟩⟩,
        ⟨⟨false,12519941⟩,⟨false,12597136⟩⟩, ⟨⟨true,1443073⟩,⟨true,1432966⟩⟩,
        ⟨⟨false,164199⟩,⟨false,165534⟩⟩, ⟨⟨true,19029⟩,⟨true,18823⟩⟩,
        ⟨⟨false,2138⟩,⟨false,2210⟩⟩, ⟨⟨true,279⟩,⟨true,222⟩⟩], [
        ⟨⟨false,5758756603014⟩,⟨false,5765717898664⟩⟩,
        ⟨⟨true,655315693307⟩,⟨true,654003602747⟩⟩,
        ⟨⟨false,74372910093⟩,⟨false,74582210279⟩⟩, ⟨⟨true,8499660858⟩,⟨true,8468894902⟩⟩,
        ⟨⟨false,965626820⟩,⟨false,969935678⟩⟩, ⟨⟨true,110828600⟩,⟨true,110243993⟩⟩,
        ⟨⟨false,12602450⟩,⟨false,12680038⟩⟩, ⟨⟨true,1452591⟩,⟨true,1442436⟩⟩,
        ⟨⟨false,165288⟩,⟨false,166630⟩⟩, ⟨⟨true,19153⟩,⟨true,18949⟩⟩,
        ⟨⟨false,2154⟩,⟨false,2227⟩⟩, ⟨⟨true,280⟩,⟨true,223⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9369156047766⟩,⟨false,9379945552916⟩⟩, [
        ⟨⟨false,9314332951398⟩,⟨false,9325138622834⟩⟩,
        ⟨⟨true,1007360405777⟩,⟨true,1005361174408⟩⟩,
        ⟨⟨false,109147663106⟩,⟨false,109455874074⟩⟩,
        ⟨⟨true,11959486232⟩,⟨true,11915803068⟩⟩, ⟨⟨false,1307778060⟩,⟨false,1313683209⟩⟩,
        ⟨⟨true,145028275⟩,⟨true,144253244⟩⟩, ⟨⟨false,15987212⟩,⟨false,16087002⟩⟩,
        ⟨⟨true,1792418⟩,⟨true,1779684⟩⟩, ⟨⟨false,198912⟩,⟨false,200575⟩⟩,
        ⟨⟨true,22571⟩,⟨true,22280⟩⟩, ⟨⟨false,2463⟩,⟨false,2591⟩⟩, ⟨⟨true,342⟩,⟨true,231⟩⟩], [
        ⟨⟨false,9369156047766⟩,⟨false,9379945552916⟩⟩,
        ⟨⟨true,1013348992960⟩,⟨true,1011346449091⟩⟩,
        ⟨⟨false,109804573352⟩,⟨false,110113709373⟩⟩,
        ⟨⟨true,12032112376⟩,⟨true,11988264749⟩⟩, ⟨⟨false,1315809007⟩,⟨false,1321739359⟩⟩,
        ⟨⟨true,145925908⟩,⟨true,145147276⟩⟩, ⟨⟨false,16087157⟩,⟨false,16187432⟩⟩,
        ⟨⟨true,1803694⟩,⟨true,1790904⟩⟩, ⟨⟨false,200177⟩,⟨false,201847⟩⟩,
        ⟨⟨true,22710⟩,⟨true,22428⟩⟩, ⟨⟨false,2479⟩,⟨false,2610⟩⟩, ⟨⟨true,343⟩,⟨true,232⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11612116207680⟩,⟨false,11624951100752⟩⟩, [
        ⟨⟨false,11549303627965⟩,⟨false,11562160954288⟩⟩,
        ⟨⟨true,1196116473353⟩,⟨true,1193760708310⟩⟩,
        ⟨⟨false,125068669272⟩,⟨false,125422815319⟩⟩,
        ⟨⟨true,13313476437⟩,⟨true,13264537941⟩⟩, ⟨⟨false,1422310358⟩,⟨false,1428779781⟩⟩,
        ⟨⟨true,154835374⟩,⟨true,154002052⟩⟩, ⟨⟨false,16818907⟩,⟨false,16924593⟩⟩,
        ⟨⟨true,1864132⟩,⟨true,1850785⟩⟩, ⟨⟨false,204986⟩,⟨false,206745⟩⟩,
        ⟨⟨true,23124⟩,⟨true,22779⟩⟩, ⟨⟨false,2482⟩,⟨false,2661⟩⟩, ⟨⟨true,374⟩,⟨true,215⟩⟩], [
        ⟨⟨false,11612116207680⟩,⟨false,11624951100752⟩⟩,
        ⟨⟨true,1202782041022⟩,⟨true,1200422810333⟩⟩,
        ⟨⟨false,125783054988⟩,⟨false,126138198220⟩⟩,
        ⟨⟨true,13391006113⟩,⟨true,13341891885⟩⟩, ⟨⟨false,1430758690⟩,⟨false,1437254722⟩⟩,
        ⟨⟨true,155768855⟩,⟨true,154931772⟩⟩, ⟨⟨false,16921912⟩,⟨false,17028100⟩⟩,
        ⟨⟨true,1875672⟩,⟨true,1862267⟩⟩, ⟨⟨false,206272⟩,⟨false,208041⟩⟩,
        ⟨⟨true,23265⟩,⟨true,22929⟩⟩, ⟨⟨false,2498⟩,⟨false,2680⟩⟩, ⟨⟨true,375⟩,⟨true,216⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12992906228434⟩,⟨false,13006795461066⟩⟩, [
        ⟨⟨false,12926740484093⟩,⟨false,12940656074931⟩⟩,
        ⟨⟨true,1292072201834⟩,⟨true,1289534975131⟩⟩,
        ⟨⟨false,131752639672⟩,⟨false,132127151374⟩⟩,
        ⟨⟨true,13783614276⟩,⟨true,13732697595⟩⟩, ⟨⟨false,1455217230⟩,⟨false,1461865382⟩⟩,
        ⟨⟨true,157171813⟩,⟨true,156322995⟩⟩, ⟨⟨false,16983134⟩,⟨false,17090154⟩⟩,
        ⟨⟨true,1875917⟩,⟨true,1862429⟩⟩, ⟨⟨false,205791⟩,⟨false,207606⟩⟩,
        ⟨⟨true,23208⟩,⟨true,22814⟩⟩, ⟨⟨false,2466⟩,⟨false,2693⟩⟩, ⟨⟨true,406⟩,⟨true,199⟩⟩], [
        ⟨⟨false,12992906228434⟩,⟨false,13006795461066⟩⟩,
        ⟨⟨true,1298972635886⟩,⟨true,1296431941321⟩⟩,
        ⟨⟨false,132483534064⟩,⟨false,132859063001⟩⟩,
        ⟨⟨true,13862311180⟩,⟨true,13811215923⟩⟩, ⟨⟨false,1463747959⟩,⟨false,1470423028⟩⟩,
        ⟨⟨true,158111173⟩,⟨true,157258564⟩⟩, ⟨⟨false,17086555⟩,⟨false,17194078⟩⟩,
        ⟨⟨true,1887486⟩,⟨true,1873939⟩⟩, ⟨⟨false,207079⟩,⟨false,208907⟩⟩,
        ⟨⟨true,23349⟩,⟨true,22964⟩⟩, ⟨⟨false,2482⟩,⟨false,2712⟩⟩, ⟨⟨true,407⟩,⟨true,200⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13835219207024⟩,⟨false,13849626728560⟩⟩, [
        ⟨⟨false,13767784403050⟩,⟨false,13782220417370⟩⟩,
        ⟨⟨true,1338150270512⟩,⟨true,1335521940740⟩⟩,
        ⟨⟨false,134282393134⟩,⟨false,134665461783⟩⟩,
        ⟨⟨true,13924269468⟩,⟨true,13872677547⟩⟩, ⟨⟨false,1463006560⟩,⟨false,1469703853⟩⟩,
        ⟨⟨true,157611029⟩,⟨true,156758766⟩⟩, ⟨⟨false,17007623⟩,⟨false,17114906⟩⟩,
        ⟨⟨true,1877341⟩,⟨true,1863791⟩⟩, ⟨⟨false,205844⟩,⟨false,207710⟩⟩,
        ⟨⟨true,23240⟩,⟨true,22798⟩⟩, ⟨⟨false,2450⟩,⟨false,2725⟩⟩, ⟨⟨true,438⟩,⟨true,183⟩⟩], [
        ⟨⟨false,13835219207024⟩,⟨false,13849626728560⟩⟩,
        ⟨⟨true,1345120909715⟩,⟨true,1342489128458⟩⟩,
        ⟨⟨false,135017195093⟩,⟨false,135401285871⟩⟩,
        ⟨⟨true,14003185595⟩,⟨true,13951414489⟩⟩, ⟨⟨false,1471549580⟩,⟨false,1478273848⟩⟩,
        ⟨⟨true,158551087⟩,⟨true,157695030⟩⟩, ⟨⟨false,17111082⟩,⟨false,17218870⟩⟩,
        ⟨⟨true,1888911⟩,⟨true,1875302⟩⟩, ⟨⟨false,207132⟩,⟨false,209011⟩⟩,
        ⟨⟨true,23381⟩,⟨true,22948⟩⟩, ⟨⟨false,2466⟩,⟨false,2744⟩⟩, ⟨⟨true,439⟩,⟨true,184⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14344384880244⟩,⟨false,14359030249305⟩⟩, [
        ⟨⟨false,14276542187558⟩,⟨false,14291217048736⟩⟩,
        ⟨⟨true,1358413460890⟩,⟨true,1355739712040⟩⟩,
        ⟨⟨false,135095169781⟩,⟨false,135481561282⟩⟩,
        ⟨⟨true,13957501380⟩,⟨true,13905711373⟩⟩, ⟨⟨false,1464362955⟩,⟨false,1471071092⟩⟩,
        ⟨⟨true,157667836⟩,⟨true,156814975⟩⟩, ⟨⟨false,17009953⟩,⟨false,17117307⟩⟩,
        ⟨⟨true,1877466⟩,⟨true,1863865⟩⟩, ⟨⟨false,205828⟩,⟨false,207742⟩⟩,
        ⟨⟨true,23272⟩,⟨true,22782⟩⟩, ⟨⟨false,2434⟩,⟨false,2757⟩⟩, ⟨⟨true,470⟩,⟨true,167⟩⟩], [
        ⟨⟨false,14344384880244⟩,⟨false,14359030249305⟩⟩,
        ⟨⟨true,1365400669285⟩,⟨true,1362723477456⟩⟩,
        ⟨⟨false,135830652431⟩,⟨false,136218067081⟩⟩,
        ⟨⟨true,14036445825⟩,⟨true,13984476534⟩⟩, ⟨⟨false,1472907154⟩,⟨false,1479642273⟩⟩,
        ⟨⟨true,158607942⟩,⟨true,157751289⟩⟩, ⟨⟨false,17113416⟩,⟨false,17221273⟩⟩,
        ⟨⟨true,1889036⟩,⟨true,1875376⟩⟩, ⟨⟨false,207116⟩,⟨false,209043⟩⟩,
        ⟨⟨true,23413⟩,⟨true,22932⟩⟩, ⟨⟨false,2450⟩,⟨false,2776⟩⟩, ⟨⟨true,471⟩,⟨true,168⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14649374115736⟩,⟨false,14664116783722⟩⟩, [
        ⟨⟨false,14581434998310⟩,⟨false,14596207532524⟩⟩,
        ⟨⟨true,1365971429060⟩,⟨true,1363274926452⟩⟩,
        ⟨⟨false,135287052166⟩,⟨false,135674562362⟩⟩,
        ⟨⟨true,13962562578⟩,⟨true,13910728612⟩⟩, ⟨⟨false,1464497159⟩,⟨false,1471206909⟩⟩,
        ⟨⟨true,157671568⟩,⟨true,156818616⟩⟩, ⟨⟨false,17010030⟩,⟨false,17117436⟩⟩,
        ⟨⟨true,1877498⟩,⟨true,1863849⟩⟩, ⟨⟨false,205812⟩,⟨false,207774⟩⟩,
        ⟨⟨true,23304⟩,⟨true,22766⟩⟩, ⟨⟨false,2418⟩,⟨false,2789⟩⟩, ⟨⟨true,502⟩,⟨true,151⟩⟩], [
        ⟨⟨false,14649374115736⟩,⟨false,14664116783722⟩⟩,
        ⟨⟨true,1372961156495⟩,⟨true,1370261212938⟩⟩,
        ⟨⟨false,136022602252⟩,⟨false,136411135759⟩⟩,
        ⟨⟨true,14041508871⟩,⟨true,13989495615⟩⟩, ⟨⟨false,1473041408⟩,⟨false,1479778143⟩⟩,
        ⟨⟨true,158611677⟩,⟨true,157754931⟩⟩, ⟨⟨false,17113493⟩,⟨false,17221402⟩⟩,
        ⟨⟨true,1889068⟩,⟨true,1875360⟩⟩, ⟨⟨false,207100⟩,⟨false,209075⟩⟩,
        ⟨⟨true,23445⟩,⟨true,22916⟩⟩, ⟨⟨false,2434⟩,⟨false,2808⟩⟩, ⟨⟨true,503⟩,⟨true,152⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14830403750239⟩,⟨false,14845177372986⟩⟩, [
        ⟨⟨false,14762454486396⟩,⟨false,14777258052716⟩⟩,
        ⟨⟨true,1367721481733⟩,⟨true,1365013318945⟩⟩,
        ⟨⟨false,135307140452⟩,⟨false,135694903378⟩⟩,
        ⟨⟨true,13962822700⟩,⟨true,13910983936⟩⟩, ⟨⟨false,1464500569⟩,⟨false,1471210442⟩⟩,
        ⟨⟨true,157671644⟩,⟨true,156818643⟩⟩, ⟨⟨false,17010014⟩,⟨false,17117468⟩⟩,
        ⟨⟨true,1877530⟩,⟨true,1863833⟩⟩, ⟨⟨false,205796⟩,⟨false,207806⟩⟩,
        ⟨⟨true,23336⟩,⟨true,22750⟩⟩, ⟨⟨false,2402⟩,⟨false,2821⟩⟩, ⟨⟨true,534⟩,⟨true,135⟩⟩], [
        ⟨⟨false,14830403750239⟩,⟨false,14845177372986⟩⟩,
        ⟨⟨true,1374711338015⟩,⟨true,1371999734316⟩⟩,
        ⟨⟨false,136042692265⟩,⟨false,136431478520⟩⟩,
        ⟨⟨true,14041769020⟩,⟨true,13989750961⟩⟩, ⟨⟨false,1473044818⟩,⟨false,1479781676⟩⟩,
        ⟨⟨true,158611753⟩,⟨true,157754958⟩⟩, ⟨⟨false,17113477⟩,⟨false,17221434⟩⟩,
        ⟨⟨true,1889100⟩,⟨true,1875344⟩⟩, ⟨⟨false,207084⟩,⟨false,209107⟩⟩,
        ⟨⟨true,23477⟩,⟨true,22900⟩⟩, ⟨⟨false,2418⟩,⟨false,2840⟩⟩, ⟨⟨true,535⟩,⟨true,136⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14936873079676⟩,⟨false,14951663907569⟩⟩, [
        ⟨⟨false,14868921139355⟩,⟨false,14883741941075⟩⟩,
        ⟨⟨true,1367132428439⟩,⟨true,1364417619013⟩⟩,
        ⟨⟨false,135312421932⟩,⟨false,135700267052⟩⟩,
        ⟨⟨true,13962769470⟩,⟨true,13910929503⟩⟩, ⟨⟨false,1464501127⟩,⟨false,1471211060⟩⟩,
        ⟨⟨true,157671657⟩,⟨true,156818608⟩⟩, ⟨⟨false,17009998⟩,⟨false,17117500⟩⟩,
        ⟨⟨true,1877547⟩,⟨true,1863802⟩⟩, ⟨⟨false,205780⟩,⟨false,207838⟩⟩,
        ⟨⟨true,23353⟩,⟨true,22719⟩⟩, ⟨⟨false,2386⟩,⟨false,2853⟩⟩, ⟨⟨true,551⟩,⟨true,104⟩⟩], [
        ⟨⟨false,14936873079676⟩,⟨false,14951663907569⟩⟩,
        ⟨⟨true,1374122257678⟩,⟨true,1371404007597⟩⟩,
        ⟨⟨false,136047974036⟩,⟨false,136436842487⟩⟩,
        ⟨⟨true,14041715788⟩,⟨true,13989696524⟩⟩, ⟨⟨false,1473045376⟩,⟨false,1479782294⟩⟩,
        ⟨⟨true,158611766⟩,⟨true,157754923⟩⟩, ⟨⟨false,17113461⟩,⟨false,17221466⟩⟩,
        ⟨⟨true,1889117⟩,⟨true,1875313⟩⟩, ⟨⟨false,207068⟩,⟨false,209139⟩⟩,
        ⟨⟨true,23494⟩,⟨true,22869⟩⟩, ⟨⟨false,2402⟩,⟨false,2872⟩⟩, ⟨⟨true,552⟩,⟨true,105⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14998917483564⟩,⟨false,15013728192599⟩⟩, [
        ⟨⟨false,14930951425404⟩,⟨false,14945792185424⟩⟩,
        ⟨⟨true,1365841262575⟩,⟨true,1363122139529⟩⟩,
        ⟨⟨false,135340492540⟩,⟨false,135728506038⟩⟩,
        ⟨⟨true,13962134596⟩,⟨true,13910288988⟩⟩, ⟨⟨false,1464515977⟩,⟨false,1471226118⟩⟩,
        ⟨⟨true,157671322⟩,⟨true,156818220⟩⟩, ⟨⟨false,17009985⟩,⟨false,17117535⟩⟩,
        ⟨⟨true,1877563⟩,⟨true,1863770⟩⟩, ⟨⟨false,205764⟩,⟨false,207870⟩⟩,
        ⟨⟨true,23369⟩,⟨true,22687⟩⟩, ⟨⟨false,2370⟩,⟨false,2885⟩⟩, ⟨⟨true,567⟩,⟨true,72⟩⟩], [
        ⟨⟨false,14998917483564⟩,⟨false,15013728192599⟩⟩,
        ⟨⟨true,1372830772477⟩,⟨true,1370108209672⟩⟩,
        ⟨⟨false,136076052126⟩,⟨false,136465088949⟩⟩,
        ⟨⟨true,14041080735⟩,⟨true,13989055827⟩⟩, ⟨⟨false,1473060230⟩,⟨false,1479797357⟩⟩,
        ⟨⟨true,158611431⟩,⟨true,157754534⟩⟩, ⟨⟨false,17113448⟩,⟨false,17221501⟩⟩,
        ⟨⟨true,1889133⟩,⟨true,1875281⟩⟩, ⟨⟨false,207052⟩,⟨false,209171⟩⟩,
        ⟨⟨true,23510⟩,⟨true,22837⟩⟩, ⟨⟨false,2386⟩,⟨false,2904⟩⟩, ⟨⟨true,568⟩,⟨true,73⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15034745229560⟩,⟨false,15049573276290⟩⟩, [
        ⟨⟨false,14966755293406⟩,⟨false,14981613468588⟩⟩,
        ⟨⟨true,1364545818021⟩,⟨true,1361823777178⟩⟩,
        ⟨⟨false,135388057810⟩,⟨false,135776264281⟩⟩,
        ⟨⟨true,13960362673⟩,⟨true,13908506864⟩⟩, ⟨⟨false,1464582887⟩,⟨false,1471293571⟩⟩,
        ⟨⟨true,157668783⟩,⟨true,156815609⟩⟩, ⟨⟨false,17010061⟩,⟨false,17117659⟩⟩,
        ⟨⟨true,1877579⟩,⟨true,1863738⟩⟩, ⟨⟨false,205748⟩,⟨false,207902⟩⟩,
        ⟨⟨true,23385⟩,⟨true,22655⟩⟩, ⟨⟨false,2354⟩,⟨false,2917⟩⟩, ⟨⟨true,583⟩,⟨true,40⟩⟩], [
        ⟨⟨false,15034745229560⟩,⟨false,15049573276290⟩⟩,
        ⟨⟨true,1371534438485⟩,⟨true,1368808959098⟩⟩,
        ⟨⟨false,136123650999⟩,⟨false,136512880799⟩⟩,
        ⟨⟨true,14039307523⟩,⟨true,13987272414⟩⟩, ⟨⟨false,1473127190⟩,⟨false,1479864860⟩⟩,
        ⟨⟨true,158608890⟩,⟨true,157751923⟩⟩, ⟨⟨false,17113524⟩,⟨false,17221625⟩⟩,
        ⟨⟨true,1889149⟩,⟨true,1875249⟩⟩, ⟨⟨false,207036⟩,⟨false,209203⟩⟩,
        ⟨⟨true,23526⟩,⟨true,22805⟩⟩, ⟨⟨false,2370⟩,⟨false,2936⟩⟩, ⟨⟨true,584⟩,⟨true,41⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15055246233449⟩,⟨false,15070087647906⟩⟩, [
        ⟨⟨false,14987228714652⟩,⟨false,15002100317123⟩⟩,
        ⟨⟨true,1363488737344⟩,⟨true,1360764677303⟩⟩,
        ⟨⟨false,135443034943⟩,⟨false,135831422412⟩⟩,
        ⟨⟨true,13957482387⟩,⟨true,13905613271⟩⟩, ⟨⟨false,1464734861⟩,⟨false,1471446482⟩⟩,
        ⟨⟨true,157660731⟩,⟨true,156807448⟩⟩, ⟨⟨false,17010470⟩,⟨false,17118119⟩⟩,
        ⟨⟨true,1877580⟩,⟨true,1863691⟩⟩, ⟨⟨false,205732⟩,⟨false,207934⟩⟩,
        ⟨⟨true,23401⟩,⟨true,22623⟩⟩, ⟨⟨false,2338⟩,⟨false,2949⟩⟩, ⟨⟨true,599⟩,⟨true,8⟩⟩], [
        ⟨⟨false,15055246233449⟩,⟨false,15070087647906⟩⟩,
        ⟨⟨true,1370475912793⟩,⟨true,1367748415278⟩⟩,
        ⟨⟨false,136178704386⟩,⟨false,136568115228⟩⟩,
        ⟨⟨true,14036423186⟩,⟨true,13984374758⟩⟩, ⟨⟨false,1473279383⟩,⟨false,1480017985⟩⟩,
        ⟨⟨true,158600824⟩,⟨true,157743753⟩⟩, ⟨⟨false,17113934⟩,⟨false,17222085⟩⟩,
        ⟨⟨true,1889150⟩,⟨true,1875202⟩⟩, ⟨⟨false,207020⟩,⟨false,209235⟩⟩,
        ⟨⟨true,23542⟩,⟨true,22773⟩⟩, ⟨⟨false,2354⟩,⟨false,2968⟩⟩, ⟨⟨true,600⟩,⟨true,9⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15066870606502⟩,⟨false,15081721609197⟩⟩, [
        ⟨⟨false,14998826726511⟩,⟨false,15013707956022⟩⟩,
        ⟨⟨true,1362709771133⟩,⟨true,1359984280686⟩⟩,
        ⟨⟨false,135495580559⟩,⟨false,135884122516⟩⟩,
        ⟨⟨true,13953922327⟩,⟨true,13902038795⟩⟩, ⟨⟨false,1464977105⟩,⟨false,1471689996⟩⟩,
        ⟨⟨true,157644197⟩,⟨true,156790763⟩⟩, ⟨⟨false,17011582⟩,⟨false,17119287⟩⟩,
        ⟨⟨true,1877525⟩,⟨true,1863588⟩⟩, ⟨⟨false,205716⟩,⟨false,207966⟩⟩,
        ⟨⟨true,23417⟩,⟨true,22591⟩⟩, ⟨⟨false,2322⟩,⟨false,2981⟩⟩, ⟨⟨true,615⟩,⟨false,24⟩⟩], [
        ⟨⟨false,15066870606502⟩,⟨false,15081721609197⟩⟩,
        ⟨⟨true,1369695160514⟩,⟨true,1366966233314⟩⟩,
        ⟨⟨false,136231371540⟩,⟨false,136620936961⟩⟩,
        ⟨⟨true,14032854820⟩,⟨true,13980791958⟩⟩, ⟨⟨false,1473522197⟩,⟨false,1480262071⟩⟩,
        ⟨⟨true,158584249⟩,⟨true,157727029⟩⟩, ⟨⟨false,17115052⟩,⟨false,17223254⟩⟩,
        ⟨⟨true,1889095⟩,⟨true,1875099⟩⟩, ⟨⟨false,207004⟩,⟨false,209267⟩⟩,
        ⟨⟨true,23558⟩,⟨true,22741⟩⟩, ⟨⟨false,2338⟩,⟨false,3000⟩⟩, ⟨⟨true,616⟩,⟨false,23⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15073401952906⟩,⟨false,15088259501846⟩⟩, [
        ⟨⟨false,15005335627689⟩,⟨false,15020223425118⟩⟩,
        ⟨⟨true,1362170982979⟩,⟨true,1359444484055⟩⟩,
        ⟨⟨false,135540309180⟩,⟨false,135928975497⟩⟩,
        ⟨⟨true,13950198318⟩,⟨true,13898300840⟩⟩, ⟨⟨false,1465288055⟩,⟨false,1472002427⟩⟩,
        ⟨⟨true,157618178⟩,⟨true,156764550⟩⟩, ⟨⟨false,17013745⟩,⟨false,17121512⟩⟩,
        ⟨⟨true,1877364⟩,⟨true,1863379⟩⟩, ⟨⟨false,205707⟩,⟨false,208005⟩⟩,
        ⟨⟨true,23433⟩,⟨true,22559⟩⟩, ⟨⟨false,2306⟩,⟨false,3013⟩⟩, ⟨⟨true,631⟩,⟨false,56⟩⟩], [
        ⟨⟨false,15073401952906⟩,⟨false,15088259501846⟩⟩,
        ⟨⟨true,1369154503547⟩,⟨true,1366424567984⟩⟩,
        ⟨⟨false,136276256204⟩,⟨false,136665946139⟩⟩,
        ⟨⟨true,14029117740⟩,⟨true,13977040913⟩⟩, ⟨⟨false,1473834245⟩,⟨false,1480575604⟩⟩,
        ⟨⟨true,158558138⟩,⟨true,157700726⟩⟩, ⟨⟨false,17117223⟩,⟨false,17225488⟩⟩,
        ⟨⟨true,1888934⟩,⟨true,1874890⟩⟩, ⟨⟨false,206995⟩,⟨false,209306⟩⟩,
        ⟨⟨true,23574⟩,⟨true,22709⟩⟩, ⟨⟨false,2322⟩,⟨false,3032⟩⟩, ⟨⟨true,632⟩,⟨false,55⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15077038378145⟩,⟨false,15091900234000⟩⟩, [
        ⟨⟨false,15008954399271⟩,⟨false,15023846513520⟩⟩,
        ⟨⟨true,1361814637319⟩,⟨true,1359087439983⟩⟩,
        ⟨⟨false,135575471912⟩,⟨false,135964234722⟩⟩,
        ⟨⟨true,13946721464⟩,⟨true,13894811480⟩⟩, ⟨⟨false,1465632549⟩,⟨false,1472348477⟩⟩,
        ⟨⟨true,157583993⟩,⟨true,156730139⟩⟩, ⟨⟨false,17017125⟩,⟨false,17124960⟩⟩,
        ⟨⟨true,1877048⟩,⟨true,1863014⟩⟩, ⟨⟨false,205716⟩,⟨false,208062⟩⟩,
        ⟨⟨true,23449⟩,⟨true,22527⟩⟩, ⟨⟨false,2290⟩,⟨false,3045⟩⟩, ⟨⟨true,647⟩,⟨false,88⟩⟩], [
        ⟨⟨false,15077038378145⟩,⟨false,15091900234000⟩⟩,
        ⟨⟨true,1368796412247⟩,⟨true,1366065777859⟩⟩,
        ⟨⟨false,136311591908⟩,⟨false,136701378523⟩⟩,
        ⟨⟨true,14025623712⟩,⟨true,13973534346⟩⟩, ⟨⟨false,1474180452⟩,⟨false,1480923370⟩⟩,
        ⟨⟨true,158523785⟩,⟨true,157666144⟩⟩, ⟨⟨false,17120620⟩,⟨false,17228953⟩⟩,
        ⟨⟨true,1888618⟩,⟨true,1874521⟩⟩, ⟨⟨false,207004⟩,⟨false,209363⟩⟩,
        ⟨⟨true,23590⟩,⟨true,22677⟩⟩, ⟨⟨false,2306⟩,⟨false,3064⟩⟩, ⟨⟨true,648⟩,⟨false,87⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15079044629637⟩,⟨false,15093909236355⟩⟩, [
        ⟨⟨false,15010947560419⟩,⟨false,15025842428319⟩⟩,
        ⟨⟨true,1361586926861⟩,⟨true,1358859255868⟩⟩,
        ⟨⟨false,135601527406⟩,⟨false,135990362968⟩⟩,
        ⟨⟨true,13943735476⟩,⟨true,13891814907⟩⟩, ⟨⟨false,1465975266⟩,⟨false,1472692702⟩⟩,
        ⟨⟨true,157544614⟩,⟨true,156690515⟩⟩, ⟨⟨false,17021638⟩,⟨false,17129545⟩⟩,
        ⟨⟨true,1876548⟩,⟨true,1862463⟩⟩, ⟨⟨false,205753⟩,⟨false,208147⟩⟩,
        ⟨⟨true,23465⟩,⟨true,22495⟩⟩, ⟨⟨false,2274⟩,⟨false,3077⟩⟩, ⟨⟨true,663⟩,⟨false,120⟩⟩], [
        ⟨⟨false,15079044629637⟩,⟨false,15093909236355⟩⟩,
        ⟨⟨true,1368567201590⟩,⟨true,1365836092771⟩⟩,
        ⟨⟨false,136337819603⟩,⟨false,136727679180⟩⟩,
        ⟨⟨true,14022617927⟩,⟨true,13970517938⟩⟩, ⟨⟨false,1474525449⟩,⟨false,1481269882⟩⟩,
        ⟨⟨true,158484144⟩,⟨true,157626257⟩⟩, ⟨⟨false,17125164⟩,⟨false,17233570⟩⟩,
        ⟨⟨true,1888114⟩,⟨true,1873966⟩⟩, ⟨⟨false,207041⟩,⟨false,209448⟩⟩,
        ⟨⟨true,23606⟩,⟨true,22645⟩⟩, ⟨⟨false,2290⟩,⟨false,3096⟩⟩, ⟨⟨true,664⟩,⟨false,119⟩⟩,
        ⟨⟨true,239⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,962072674304⟩,⟨true,952255606199⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,962072674304⟩,⟨true,952255606199⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z7B0
