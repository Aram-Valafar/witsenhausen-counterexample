import Discharge.CalEarly.P3Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z21B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z21D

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

private def midA : Iv := ⟨⟨false,22422139757258⟩,⟨false,22424178822217⟩⟩
private def halfA : Iv := ⟨⟨false,4006961642409⟩,⟨false,4007024981565⟩⟩
private def midB : Iv := ⟨⟨false,30600578314042⟩,⟨false,30601629516099⟩⟩
private def halfB : Iv := ⟨⟨false,4170425712317⟩,⟨false,4171476914374⟩⟩
private def midDiff : Iv := ⟨⟨true,8178438556787⟩,⟨true,8177450693880⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133929999191⟩,⟨true,4133877740811⟩⟩,
    ⟨⟨false,131929558555⟩,⟨false,131930486114⟩⟩, ⟨⟨false,1168041316⟩,⟨false,1168132217⟩⟩,
    ⟨⟨true,13628053⟩,⟨true,13627922⟩⟩, ⟨⟨true,1036682⟩,⟨true,1036590⟩⟩,
    ⟨⟨false,10988⟩,⟨false,10992⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133875042813⟩,⟨false,4133932733127⟩⟩,
    ⟨⟨false,132718546342⟩,⟨false,132754568437⟩⟩, ⟨⟨false,1472578648⟩,⟨false,1473250751⟩⟩,
    ⟨⟨true,12744245⟩,⟨true,12731450⟩⟩, ⟨⟨true,1338815⟩,⟨true,1337530⟩⟩,
    ⟨⟨false,5977⟩,⟨false,6000⟩⟩, ⟨⟨false,2085⟩,⟨false,2093⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1772675404251⟩,⟨false,1773255730295⟩⟩, [
        ⟨⟨false,1761558323654⟩,⟨false,1762143883057⟩⟩,
        ⟨⟨true,197528180314⟩,⟨true,197372062177⟩⟩,
        ⟨⟨false,22144778895⟩,⟨false,22172675908⟩⟩, ⟨⟨true,2492319039⟩,⟨true,2487992840⟩⟩,
        ⟨⟨false,279906622⟩,⟨false,280530355⟩⟩, ⟨⟨true,31618430⟩,⟨true,31532370⟩⟩,
        ⟨⟨false,3556889⟩,⟨false,3568446⟩⟩, ⟨⟨true,403274⟩,⟨true,401731⟩⟩,
        ⟨⟨false,45418⟩,⟨false,45646⟩⟩, ⟨⟨true,5194⟩,⟨true,5121⟩⟩,
        ⟨⟨false,557⟩,⟨false,612⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1772675404251⟩,⟨false,1773255730295⟩⟩,
        ⟨⟨true,198777218623⟩,⟨true,198621089667⟩⟩,
        ⟨⟨false,22285299351⟩,⟨false,22313266367⟩⟩, ⟨⟨true,2508165047⟩,⟨true,2503823050⟩⟩,
        ⟨⟨false,281692309⟩,⟨false,282318742⟩⟩, ⟨⟨true,31820530⟩,⟨true,31734063⟩⟩,
        ⟨⟨false,3579702⟩,⟨false,3591314⟩⟩, ⟨⟨true,405866⟩,⟨true,404312⟩⟩,
        ⟨⟨false,45710⟩,⟨false,45939⟩⟩, ⟨⟨true,5228⟩,⟨true,5155⟩⟩,
        ⟨⟨false,561⟩,⟨false,616⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3068595794603⟩,⟨false,3069551204978⟩⟩, [
        ⟨⟨false,3051312350768⟩,⟨false,3052276823600⟩⟩,
        ⟨⟨true,323422134834⟩,⟨true,323162853523⟩⟩,
        ⟨⟨false,34435741980⟩,⟨false,34480352045⟩⟩, ⟨⟨true,3697743081⟩,⟨true,3691115393⟩⟩,
        ⟨⟨false,397887289⟩,⟨false,398803603⟩⟩, ⟨⟨true,43243762⟩,⟨true,43122200⟩⟩,
        ⟨⟨false,4697378⟩,⟨false,4713136⟩⟩, ⟨⟨true,516193⟩,⟨true,514138⟩⟩,
        ⟨⟨false,56497⟩,⟨false,56821⟩⟩, ⟨⟨true,6322⟩,⟨true,6195⟩⟩,
        ⟨⟨false,640⟩,⟨false,748⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3068595794603⟩,⟨false,3069551204978⟩⟩,
        ⟨⟨true,325274742641⟩,⟨true,325015490953⟩⟩,
        ⟨⟨false,34635454136⟩,⟨false,34680163804⟩⟩, ⟨⟨true,3719410125⟩,⟨true,3712760347⟩⟩,
        ⟨⟨false,400245184⟩,⟨false,401165159⟩⟩, ⟨⟨true,43502392⟩,⟨true,43380298⟩⟩,
        ⟨⟨false,4725763⟩,⟨false,4741588⟩⟩, ⟨⟨true,519338⟩,⟨true,517271⟩⟩,
        ⟨⟨false,56844⟩,⟨false,57170⟩⟩, ⟨⟨true,6361⟩,⟨true,6233⟩⟩,
        ⟨⟨false,645⟩,⟨false,752⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4008156653605⟩,⟨false,4009348404070⟩⟩, [
        ⟨⟨false,3987634439155⟩,⟨false,3988837876837⟩⟩,
        ⟨⟨true,401156305415⟩,⟨true,400829165971⟩⟩,
        ⟨⟨false,40894501802⟩,⟨false,40948866742⟩⟩, ⟨⟨true,4237376687⟩,⟨true,4229583061⟩⟩,
        ⟨⟨false,442890764⟩,⟨false,443934859⟩⟩, ⟨⟨true,47027499⟩,⟨true,46892586⟩⟩,
        ⟨⟨false,5014000⟩,⟨false,5031130⟩⟩, ⟨⟨true,542996⟩,⟨true,540775⟩⟩,
        ⟨⟨false,58720⟩,⟨false,59106⟩⟩, ⟨⟨true,6537⟩,⟨true,6359⟩⟩,
        ⟨⟨false,632⟩,⟨false,788⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4008156653605⟩,⟨false,4009348404070⟩⟩,
        ⟨⟨true,403278890376⟩,⟨true,402951822011⟩⟩,
        ⟨⟨false,41116781455⟩,⟨false,41171257755⟩⟩, ⟨⟨true,4260936748⟩,⟨true,4253118740⟩⟩,
        ⟨⟨false,445407443⟩,⟨false,446455502⟩⟩, ⟨⟨true,47299528⟩,⟨true,47164052⟩⟩,
        ⟨⟨false,5043512⟩,⟨false,5060714⟩⟩, ⟨⟨true,546234⟩,⟨true,544003⟩⟩,
        ⟨⟨false,59078⟩,⟨false,59465⟩⟩, ⟨⟨true,6577⟩,⟨true,6398⟩⟩,
        ⟨⟨false,637⟩,⟨false,793⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4683724540928⟩,⟨false,4685060659110⟩⟩, [
        ⟨⟨false,4661620364471⟩,⟨false,4662969853940⟩⟩,
        ⟨⟨true,447231847632⟩,⟨true,446860147029⟩⟩,
        ⟨⟨false,44050229453⟩,⟨false,44110102351⟩⟩, ⟨⟨true,4455084233⟩,⟨true,4446737083⟩⟩,
        ⟨⟨false,457888229⟩,⟨false,458983027⟩⟩, ⟨⟨true,48071380⟩,⟨true,47932031⟩⟩,
        ⟨⟨false,5086275⟩,⟨false,5103808⟩⟩, ⟨⟨true,548093⟩,⟨true,545798⟩⟩,
        ⟨⟨false,59047⟩,⟨false,59485⟩⟩, ⟨⟨true,6586⟩,⟨true,6360⟩⟩,
        ⟨⟨false,616⟩,⟨false,820⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4683724540928⟩,⟨false,4685060659110⟩⟩,
        ⟨⟨true,449463264264⟩,⟨true,449091662673⟩⟩,
        ⟨⟨false,44280027402⟩,⟨false,44340016002⟩⟩, ⟨⟨true,4479166131⟩,⟨true,4470793849⟩⟩,
        ⟨⟨false,460441147⟩,⟨false,461539993⟩⟩, ⟨⟨true,48345943⟩,⟨true,48206024⟩⟩,
        ⟨⟨false,5115964⟩,⟨false,5133569⟩⟩, ⟨⟨true,551341⟩,⟨true,549036⟩⟩,
        ⟨⟨false,59407⟩,⟨false,59845⟩⟩, ⟨⟨true,6626⟩,⟨true,6399⟩⟩,
        ⟨⟨false,621⟩,⟨false,825⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5165462164734⟩,⟨false,5166883020658⟩⟩, [
        ⟨⟨false,5142661528742⟩,⟨false,5144096753887⟩⟩,
        ⟨⟨true,473033540727⟩,⟨true,472632555689⟩⟩,
        ⟨⟨false,45439637618⟩,⟨false,45502475826⟩⟩, ⟨⟨true,4530681594⟩,⟨true,4522095357⟩⟩,
        ⟨⟨false,461999402⟩,⟨false,463111704⟩⟩, ⟨⟨true,48298154⟩,⟨true,48157561⟩⟩,
        ⟨⟨false,5098698⟩,⟨false,5116346⟩⟩, ⟨⟨true,548810⟩,⟨true,546463⟩⟩,
        ⟨⟨false,59061⟩,⟨false,59548⟩⟩, ⟨⟨true,6618⟩,⟨true,6344⟩⟩,
        ⟨⟨false,600⟩,⟨false,852⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5165462164734⟩,⟨false,5166883020658⟩⟩,
        ⟨⟨true,475302717275⟩,⟨true,474901845732⟩⟩,
        ⟨⟨false,45671496360⟩,⟨false,45734451727⟩⟩, ⟨⟨true,4554876758⟩,⟨true,4546265180⟩⟩,
        ⟨⟨false,464558553⟩,⟨false,465674923⟩⟩, ⟨⟨true,48573060⟩,⟨true,48431900⟩⟩,
        ⟨⟨false,5128407⟩,⟨false,5146127⟩⟩, ⟨⟨true,552059⟩,⟨true,549703⟩⟩,
        ⟨⟨false,59421⟩,⟨false,59908⟩⟩, ⟨⟨true,6658⟩,⟨true,6383⟩⟩,
        ⟨⟨false,605⟩,⟨false,857⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5506144504734⟩,⟨false,5507612425471⟩⟩, [
        ⟨⟨false,5483083974369⟩,⟨false,5484566793588⟩⟩,
        ⟨⟨true,486257051061⟩,⟨true,485836743982⟩⟩,
        ⟨⟨false,45957950280⟩,⟨false,46022268083⟩⟩, ⟨⟨true,4551348551⟩,⟨true,4542673519⟩⟩,
        ⟨⟨false,462825153⟩,⟨false,463942313⟩⟩, ⟨⟨true,48331887⟩,⟨true,48191014⟩⟩,
        ⟨⟨false,5100044⟩,⟨false,5117751⟩⟩, ⟨⟨true,548890⟩,⟨true,546494⟩⟩,
        ⟨⟨false,59045⟩,⟨false,59580⟩⟩, ⟨⟨true,6650⟩,⟨true,6328⟩⟩,
        ⟨⟨false,584⟩,⟨false,884⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5506144504734⟩,⟨false,5507612425471⟩⟩,
        ⟨⟨true,488536540273⟩,⟨true,488116352290⟩⟩,
        ⟨⟨false,46190223069⟩,⟨false,46254658455⟩⟩, ⟨⟨true,4575560538⟩,⟨true,4566860124⟩⟩,
        ⟨⟨false,465384992⟩,⟨false,466506222⟩⟩, ⟨⟨true,48606820⟩,⟨true,48465380⟩⟩,
        ⟨⟨false,5129753⟩,⟨false,5147533⟩⟩, ⟨⟨true,552139⟩,⟨true,549734⟩⟩,
        ⟨⟨false,59405⟩,⟨false,59940⟩⟩, ⟨⟨true,6690⟩,⟨true,6367⟩⟩,
        ⟨⟨false,589⟩,⟨false,889⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5745083021286⟩,⟨false,5746574941933⟩⟩, [
        ⟨⟨false,5721951627134⟩,⟨false,5723458676471⟩⟩,
        ⟨⟨true,491986269883⟩,⟨true,491553119584⟩⟩,
        ⟨⟨false,46099105390⟩,⟨false,46164060895⟩⟩, ⟨⟨true,4554957426⟩,⟨true,4546257589⟩⟩,
        ⟨⟨false,462918364⟩,⟨false,464036436⟩⟩, ⟨⟨true,48334413⟩,⟨true,48193469⟩⟩,
        ⟨⟨false,5100087⟩,⟨false,5117842⟩⟩, ⟨⟨true,548922⟩,⟨true,546478⟩⟩,
        ⟨⟨false,59029⟩,⟨false,59612⟩⟩, ⟨⟨true,6682⟩,⟨true,6312⟩⟩,
        ⟨⟨false,568⟩,⟨false,916⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5745083021286⟩,⟨false,5746574941933⟩⟩,
        ⟨⟨true,494267557005⟩,⟨true,493834527061⟩⟩,
        ⟨⟨false,46331424973⟩,⟨false,46396498155⟩⟩, ⟨⟨true,4579170658⟩,⟨true,4570445436⟩⟩,
        ⟨⟨false,465478235⟩,⟨false,466600377⟩⟩, ⟨⟨true,48609347⟩,⟨true,48467836⟩⟩,
        ⟨⟨false,5129796⟩,⟨false,5147624⟩⟩, ⟨⟨true,552171⟩,⟨true,549718⟩⟩,
        ⟨⟨false,59389⟩,⟨false,59972⟩⟩, ⟨⟨true,6722⟩,⟨true,6351⟩⟩,
        ⟨⟨false,573⟩,⟨false,921⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5911278876951⟩,⟨false,5912781232339⟩⟩, [
        ⟨⟨false,5888139140406⟩,⟨false,5889656678731⟩⟩,
        ⟨⟨true,493491789845⟩,⟨true,493050013244⟩⟩,
        ⟨⟨false,46115645122⟩,⟨false,46180780964⟩⟩, ⟨⟨true,4555163055⟩,⟨true,4546459888⟩⟩,
        ⟨⟨false,462920969⟩,⟨false,464039133⟩⟩, ⟨⟨true,48334476⟩,⟨true,48193484⟩⟩,
        ⟨⟨false,5100071⟩,⟨false,5117874⟩⟩, ⟨⟨true,548954⟩,⟨true,546462⟩⟩,
        ⟨⟨false,59013⟩,⟨false,59644⟩⟩, ⟨⟨true,6714⟩,⟨true,6296⟩⟩,
        ⟨⟨false,552⟩,⟨false,948⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5911278876951⟩,⟨false,5912781232339⟩⟩,
        ⟨⟨true,495773178955⟩,⟨true,495331522702⟩⟩,
        ⟨⟨false,46347966026⟩,⟨false,46413219552⟩⟩, ⟨⟨true,4579376304⟩,⟨true,4570647754⟩⟩,
        ⟨⟨false,465480841⟩,⟨false,466603074⟩⟩, ⟨⟨true,48609410⟩,⟨true,48467851⟩⟩,
        ⟨⟨false,5129780⟩,⟨false,5147656⟩⟩, ⟨⟨true,552203⟩,⟨true,549702⟩⟩,
        ⟨⟨false,59373⟩,⟨false,60004⟩⟩, ⟨⟨true,6754⟩,⟨true,6335⟩⟩,
        ⟨⟨false,557⟩,⟨false,953⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6025920839891⟩,⟨false,6027430351235⟩⟩, [
        ⟨⟨false,6002777987100⟩,⟨false,6004302708769⟩⟩,
        ⟨⟨true,492811713560⟩,⟨true,492364056914⟩⟩,
        ⟨⟨false,46121810474⟩,⟨false,46187025514⟩⟩, ⟨⟨true,4555100022⟩,⟨true,4546395650⟩⟩,
        ⟨⟨false,462921640⟩,⟨false,464039868⟩⟩, ⟨⟨true,48334489⟩,⟨true,48193449⟩⟩,
        ⟨⟨false,5100055⟩,⟨false,5117906⟩⟩, ⟨⟨true,548971⟩,⟨true,546431⟩⟩,
        ⟨⟨false,58997⟩,⟨false,59676⟩⟩, ⟨⟨true,6731⟩,⟨true,6265⟩⟩,
        ⟨⟨false,536⟩,⟨false,980⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6025920839891⟩,⟨false,6027430351235⟩⟩,
        ⟨⟨true,495093070714⟩,⟨true,494645534695⟩⟩,
        ⟨⟨false,46354131728⟩,⟨false,46419464455⟩⟩, ⟨⟨true,4579313267⟩,⟨true,4570583511⟩⟩,
        ⟨⟨false,465481512⟩,⟨false,466603809⟩⟩, ⟨⟨true,48609423⟩,⟨true,48467816⟩⟩,
        ⟨⟨false,5129764⟩,⟨false,5147688⟩⟩, ⟨⟨true,552220⟩,⟨true,549671⟩⟩,
        ⟨⟨false,59357⟩,⟨false,60036⟩⟩, ⟨⟨true,6771⟩,⟨true,6304⟩⟩,
        ⟨⟨false,541⟩,⟨false,985⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6104345985733⟩,⟨false,6105863685125⟩⟩, [
        ⟨⟨false,6081185041207⟩,⟨false,6082718028457⟩⟩,
        ⟨⟨true,491165956753⟩,⟨true,490714226760⟩⟩,
        ⟨⟨false,46157830449⟩,⟨false,46223207766⟩⟩, ⟨⟨true,4554281425⟩,⟨true,4545571378⟩⟩,
        ⟨⟨false,462940855⟩,⟨false,464059291⟩⟩, ⟨⟨true,48334047⟩,⟨true,48192956⟩⟩,
        ⟨⟨false,5100045⟩,⟨false,5117944⟩⟩, ⟨⟨true,548987⟩,⟨true,546399⟩⟩,
        ⟨⟨false,58981⟩,⟨false,59708⟩⟩, ⟨⟨true,6747⟩,⟨true,6233⟩⟩,
        ⟨⟨false,520⟩,⟨false,1012⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6104345985733⟩,⟨false,6105863685125⟩⟩,
        ⟨⟨true,493446902613⟩,⟨true,492995294285⟩⟩,
        ⟨⟨false,46390161366⟩,⟨false,46455656366⟩⟩, ⟨⟨true,4578494436⟩,⟨true,4569759005⟩⟩,
        ⟨⟨false,465500733⟩,⟨false,466623238⟩⟩, ⟨⟨true,48608981⟩,⟨true,48467323⟩⟩,
        ⟨⟨false,5129754⟩,⟨false,5147726⟩⟩, ⟨⟨true,552236⟩,⟨true,549639⟩⟩,
        ⟨⟨false,59341⟩,⟨false,60068⟩⟩, ⟨⟨true,6787⟩,⟨true,6272⟩⟩,
        ⟨⟨false,525⟩,⟨false,1017⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6157552460112⟩,⟨false,6159077965012⟩⟩, [
        ⟨⟨false,6134356233355⟩,⟨false,6135897116590⟩⟩,
        ⟨⟨true,489245775894⟩,⟨true,488791186413⟩⟩,
        ⟨⟨false,46228182062⟩,⟨false,46293754782⟩⟩, ⟨⟨true,4551667488⟩,⟨true,4542946788⟩⟩,
        ⟨⟨false,463039263⟩,⟨false,464158284⟩⟩, ⟨⟨true,48330315⟩,⟨true,48189150⟩⟩,
        ⟨⟨false,5100166⟩,⟨false,5118113⟩⟩, ⟨⟨true,549003⟩,⟨true,546367⟩⟩,
        ⟨⟨false,58965⟩,⟨false,59740⟩⟩, ⟨⟨true,6763⟩,⟨true,6201⟩⟩,
        ⟨⟨false,504⟩,⟨false,1044⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6157552460112⟩,⟨false,6159077965012⟩⟩,
        ⟨⟨true,491525410824⟩,⟨true,491070944664⟩⟩,
        ⟨⟨false,46460562354⟩,⟨false,46526252741⟩⟩, ⟨⟨true,4575878616⟩,⟨true,4567132527⟩⟩,
        ⟨⟨false,465599213⟩,⟨false,466722305⟩⟩, ⟨⟨true,48605247⟩,⟨true,48463516⟩⟩,
        ⟨⟨false,5129875⟩,⟨false,5147895⟩⟩, ⟨⟨true,552252⟩,⟨true,549607⟩⟩,
        ⟨⟨false,59325⟩,⟨false,60100⟩⟩, ⟨⟨true,6803⟩,⟨true,6240⟩⟩,
        ⟨⟨false,509⟩,⟨false,1049⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6193351473223⟩,⟨false,6194883755211⟩⟩, [
        ⟨⟨false,6170107737013⟩,⟨false,6171655481089⟩⟩,
        ⟨⟨true,487411670451⟩,⟨true,486955050563⟩⟩,
        ⟨⟨false,46322955136⟩,⟨false,46388722475⟩⟩, ⟨⟨true,4546735011⟩,⟨true,4537999788⟩⟩,
        ⟨⟨false,463297761⟩,⟨false,464417818⟩⟩, ⟨⟨true,48316695⟩,⟨true,48175421⟩⟩,
        ⟨⟨false,5100866⟩,⟨false,5118866⟩⟩, ⟨⟨true,548988⟩,⟨true,546304⟩⟩,
        ⟨⟨false,58949⟩,⟨false,59772⟩⟩, ⟨⟨true,6779⟩,⟨true,6169⟩⟩,
        ⟨⟨false,488⟩,⟨false,1076⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6193351473223⟩,⟨false,6194883755211⟩⟩,
        ⟨⟨true,489688832845⟩,⟨true,489232338194⟩⟩,
        ⟨⟨false,46555465021⟩,⟨false,46621350038⟩⟩, ⟨⟨true,4570939299⟩,⟨true,4562178682⟩⟩,
        ⟨⟨false,465858078⟩,⟨false,466982203⟩⟩, ⟨⟨true,48591609⟩,⟨true,48449766⟩⟩,
        ⟨⟨false,5130576⟩,⟨false,5148649⟩⟩, ⟨⟨true,552237⟩,⟨true,549544⟩⟩,
        ⟨⟨false,59309⟩,⟨false,60132⟩⟩, ⟨⟨true,6819⟩,⟨true,6208⟩⟩,
        ⟨⟨false,493⟩,⟨false,1081⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6217239212527⟩,⟨false,6218777041892⟩⟩, [
        ⟨⟨false,6193942323143⟩,⟨false,6195495683253⟩⟩,
        ⟨⟨true,485825380292⟩,⟨true,485367306277⟩⟩,
        ⟨⟨false,46428984439⟩,⟨false,46494928086⟩⟩, ⟨⟨true,4539617106⟩,⟨true,4530864971⟩⟩,
        ⟨⟨false,463777636⟩,⟨false,464899198⟩⟩, ⟨⟨true,48284227⟩,⟨true,48142782⟩⟩,
        ⟨⟨false,5103049⟩,⟨false,5121110⟩⟩, ⟨⟨true,548861⟩,⟨true,546129⟩⟩,
        ⟨⟨false,58935⟩,⟨false,59806⟩⟩, ⟨⟨true,6795⟩,⟨true,6137⟩⟩,
        ⟨⟨false,472⟩,⟨false,1108⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6217239212527⟩,⟨false,6218777041892⟩⟩,
        ⟨⟨true,488098974525⟩,⟨true,487641027567⟩⟩,
        ⟨⟨false,46661734895⟩,⟨false,46727796259⟩⟩, ⟨⟨true,4563805105⟩,⟨true,4555027564⟩⟩,
        ⟨⟨false,466339060⟩,⟨false,467464692⟩⟩, ⟨⟨true,48559065⟩,⟨true,48417053⟩⟩,
        ⟨⟨false,5132765⟩,⟨false,5150898⟩⟩, ⟨⟨true,552110⟩,⟨true,549369⟩⟩,
        ⟨⟨false,59295⟩,⟨false,60166⟩⟩, ⟨⟨true,6835⟩,⟨true,6176⟩⟩,
        ⟨⟨false,477⟩,⟨false,1113⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6233047195902⟩,⟨false,6234589379662⟩⟩, [
        ⟨⟨false,6209697201524⟩,⟨false,6211254967761⟩⟩,
        ⟨⟨true,484535527499⟩,⟨true,484076397389⟩⟩,
        ⟨⟨false,46534886672⟩,⟨false,46600981454⟩⟩, ⟨⟨true,4530896893⟩,⟨true,4522127132⟩⟩,
        ⟨⟨false,464497740⟩,⟨false,465621194⟩⟩, ⟨⟨true,48224613⟩,⟨true,48082933⟩⟩,
        ⟨⟨false,5107978⟩,⟨false,5126105⟩⟩, ⟨⟨true,548472⟩,⟨true,545691⟩⟩,
        ⟨⟨false,58946⟩,⟨false,59865⟩⟩, ⟨⟨true,6811⟩,⟨true,6105⟩⟩,
        ⟨⟨false,456⟩,⟨false,1140⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6233047195902⟩,⟨false,6234589379662⟩⟩,
        ⟨⟨true,486804748909⟩,⟨true,486345747532⟩⟩,
        ⟨⟨false,46767998230⟩,⟨false,46834210814⟩⟩, ⟨⟨true,4555054987⟩,⟨true,4546259798⟩⟩,
        ⟨⟨false,467061648⟩,⟨false,468189174⟩⟩, ⟨⟨true,48499243⟩,⟨true,48356997⟩⟩,
        ⟨⟨false,5137712⟩,⟨false,5155911⟩⟩, ⟨⟨true,551720⟩,⟨true,548929⟩⟩,
        ⟨⟨false,59306⟩,⟨false,60225⟩⟩, ⟨⟨true,6851⟩,⟨true,6144⟩⟩,
        ⟨⟨false,461⟩,⟨false,1145⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6243421890295⟩,⟨false,6244967383532⟩⟩, [
        ⟨⟨false,6220022803892⟩,⟨false,6221583915970⟩⟩,
        ⟨⟨true,483531382320⟩,⟨true,483071471109⟩⟩,
        ⟨⟨false,46632737526⟩,⟨false,46698957232⟩⟩, ⟨⟨true,4521341958⟩,⟨true,4512555132⟩⟩,
        ⟨⟨false,465432686⟩,⟨false,466558285⟩⟩, ⟨⟨true,48132961⟩,⟨true,47990982⟩⟩,
        ⟨⟨false,5116962⟩,⟨false,5135166⟩⟩, ⟨⟨true,547610⟩,⟨true,544775⟩⟩,
        ⟨⟨false,59009⟩,⟨false,59976⟩⟩, ⟨⟨true,6827⟩,⟨true,6073⟩⟩,
        ⟨⟨false,440⟩,⟨false,1172⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6243421890295⟩,⟨false,6244967383532⟩⟩,
        ⟨⟨true,485795809891⟩,⟨true,485336028640⟩⟩,
        ⟨⟨false,46866318157⟩,⟨false,46932655795⟩⟩, ⟨⟨true,4545454058⟩,⟨true,4536641767⟩⟩,
        ⟨⟨false,468001114⟩,⟨false,469130788⟩⟩, ⟨⟨true,48407149⟩,⟨true,48264603⟩⟩,
        ⟨⟨false,5146739⟩,⟨false,5165014⟩⟩, ⟨⟨true,550851⟩,⟨true,548010⟩⟩,
        ⟨⟨false,59369⟩,⟨false,60337⟩⟩, ⟨⟨true,6867⟩,⟨true,6112⟩⟩,
        ⟨⟨false,445⟩,⟨false,1177⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6250174498875⟩,⟨false,6251722442269⟩⟩, [
        ⟨⟨false,6226732570649⟩,⟨false,6228296156777⟩⟩,
        ⟨⟨true,482775272203⟩,⟨true,482314785745⟩⟩,
        ⟨⟨false,46718073185⟩,⟨false,46784393351⟩⟩, ⟨⟨true,4511696041⟩,⟨true,4502893548⟩⟩,
        ⟨⟨false,466524694⟩,⟨false,467652578⟩⟩, ⟨⟨true,48009160⟩,⟨true,47866831⟩⟩,
        ⟨⟨false,5131001⟩,⟨false,5149291⟩⟩, ⟨⟨true,546034⟩,⟨true,543148⟩⟩,
        ⟨⟨false,59167⟩,⟨false,60184⟩⟩, ⟨⟨true,6830⟩,⟨true,6028⟩⟩,
        ⟨⟨false,424⟩,⟨false,1204⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6250174498875⟩,⟨false,6251722442269⟩⟩,
        ⟨⟨true,485034857025⟩,⟨true,484574501219⟩⟩,
        ⟨⟨false,46952202065⟩,⟨false,47018640346⟩⟩, ⟨⟨true,4535745978⟩,⟨true,4526917974⟩⟩,
        ⟨⟨false,469100179⟩,⟨false,470232149⟩⟩, ⟨⟨true,48282547⟩,⟨true,48139650⟩⟩,
        ⟨⟨false,5160868⟩,⟨false,5179230⟩⟩, ⟨⟨true,549265⟩,⟨true,546369⟩⟩,
        ⟨⟨false,59530⟩,⟨false,60546⟩⟩, ⟨⟨true,6870⟩,⟨true,6067⟩⟩,
        ⟨⟨false,429⟩,⟨false,1209⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5637500247269⟩,⟨false,5644307792110⟩⟩, [
        ⟨⟨false,5601752015092⟩,⟨false,5608566286181⟩⟩,
        ⟨⟨true,632212003830⟩,⟨true,630948684679⟩⟩,
        ⟨⟨false,71162022436⟩,⟨false,71361177286⟩⟩, ⟨⟨true,8065733002⟩,⟨true,8036755211⟩⟩,
        ⟨⟨false,908834279⟩,⟨false,912854534⟩⟩, ⟨⟨true,103449362⟩,⟨true,102908819⟩⟩,
        ⟨⟨false,11667440⟩,⟨false,11738559⟩⟩, ⟨⟨true,1333699⟩,⟨true,1324465⟩⟩,
        ⟨⟨false,150524⟩,⟨false,151735⟩⟩, ⟨⟨true,17299⟩,⟨true,17111⟩⟩,
        ⟨⟨false,1923⟩,⟨false,1998⟩⟩, ⟨⟨true,252⟩,⟨true,195⟩⟩], [
        ⟨⟨false,5637500247269⟩,⟨false,5644307792110⟩⟩,
        ⟨⟨true,636251791192⟩,⟨true,634985980267⟩⟩,
        ⟨⟨false,71618582635⟩,⟨false,71818391761⟩⟩, ⟨⟨true,8117547318⟩,⟨true,8088452713⟩⟩,
        ⟨⟨false,914695617⟩,⟨false,918734023⟩⟩, ⟨⟨true,104117368⟩,⟨true,103574202⟩⟩,
        ⟨⟨false,11743069⟩,⟨false,11814552⟩⟩, ⟨⟨true,1342354⟩,⟨true,1333067⟩⟩,
        ⟨⟨false,151502⟩,⟨false,152721⟩⟩, ⟨⟨true,17412⟩,⟨true,17223⟩⟩,
        ⟨⟨false,1940⟩,⟨false,2010⟩⟩, ⟨⟨true,252⟩,⟨true,198⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9180342778686⟩,⟨false,9190902457641⟩⟩, [
        ⟨⟨false,9127511000408⟩,⟨false,9138085096375⟩⟩,
        ⟨⟨true,978945634442⟩,⟨true,977016253608⟩⟩,
        ⟨⟨false,105190853626⟩,⟨false,105485174471⟩⟩,
        ⟨⟨true,11430056004⟩,⟨true,11388734634⟩⟩, ⟨⟨false,1239594056⟩,⟨false,1245129993⟩⟩,
        ⟨⟨true,136323124⟩,⟨true,135602845⟩⟩, ⟨⟨false,14904520⟩,⟨false,14996468⟩⟩,
        ⟨⟨true,1657121⟩,⟨true,1645488⟩⟩, ⟨⟨false,182397⟩,⟨false,183908⟩⟩,
        ⟨⟨true,20525⟩,⟨true,20259⟩⟩, ⟨⟨false,2214⟩,⟨false,2341⟩⟩, ⟨⟨true,311⟩,⟨true,200⟩⟩], [
        ⟨⟨false,9180342778686⟩,⟨false,9190902457641⟩⟩,
        ⟨⟨true,984668964961⟩,⟨true,982736361738⟩⟩,
        ⟨⟨false,105813468288⟩,⟨false,106108664610⟩⟩,
        ⟨⟨true,11498320978⟩,⟨true,11456845966⟩⟩, ⟨⟨false,1247080570⟩,⟨false,1252639812⟩⟩,
        ⟨⟨true,137152970⟩,⟨true,136429405⟩⟩, ⟨⟨false,14996157⟩,⟨false,15088554⟩⟩,
        ⟨⟨true,1667379⟩,⟨true,1655679⟩⟩, ⟨⟨false,183531⟩,⟨false,185054⟩⟩,
        ⟨⟨true,20657⟩,⟨true,20386⟩⟩, ⟨⟨false,2234⟩,⟨false,2353⟩⟩, ⟨⟨true,311⟩,⟨true,203⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11386893796699⟩,⟨false,11399462931696⟩⟩, [
        ⟨⟨false,11326333779321⟩,⟨false,11338923163119⟩⟩,
        ⟨⟨true,1163084704646⟩,⟨true,1160810734971⟩⟩,
        ⟨⟨false,120592218618⟩,⟨false,120930457472⟩⟩,
        ⟨⟨true,12728791305⟩,⟨true,12682492972⟩⟩, ⟨⟨false,1348535773⟩,⟨false,1354601314⟩⟩,
        ⟨⟨true,145572514⟩,⟨true,144798004⟩⟩, ⟨⟨false,15682405⟩,⟨false,15779790⟩⟩,
        ⟨⟨true,1723625⟩,⟨true,1711428⟩⟩, ⟨⟨false,187979⟩,⟨false,189587⟩⟩,
        ⟨⟨true,21033⟩,⟨true,20711⟩⟩, ⟨⟨false,2229⟩,⟨false,2408⟩⟩, ⟨⟨true,343⟩,⟨true,184⟩⟩], [
        ⟨⟨false,11386893796699⟩,⟨false,11399462931696⟩⟩,
        ⟨⟨true,1169457389645⟩,⟨true,1167180041731⟩⟩,
        ⟨⟨false,121269499859⟩,⟨false,121608682674⟩⟩,
        ⟨⟨true,12801680960⟩,⟨true,12755218447⟩⟩, ⟨⟨false,1356412644⟩,⟨false,1362502788⟩⟩,
        ⟨⟨true,146435607⟩,⟨true,145657659⟩⟩, ⟨⟨false,15776856⟩,⟨false,15874705⟩⟩,
        ⟨⟨true,1734123⟩,⟨true,1721859⟩⟩, ⟨⟨false,189132⟩,⟨false,190753⟩⟩,
        ⟨⟨true,21165⟩,⟨true,20842⟩⟩, ⟨⟨false,2249⟩,⟨false,2420⟩⟩, ⟨⟨true,343⟩,⟨true,187⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12748880737858⟩,⟨false,12762488190720⟩⟩, [
        ⟨⟨false,12685069683250⟩,⟨false,12698701070225⟩⟩,
        ⟨⟨true,1256924782397⟩,⟨true,1254475338010⟩⟩,
        ⟨⟨false,127073003553⟩,⟨false,127430723630⟩⟩,
        ⟨⟨true,13180711412⟩,⟨true,13132538659⟩⟩, ⟨⟨false,1379899072⟩,⟨false,1386132458⟩⟩,
        ⟨⟨true,147780125⟩,⟨true,146991188⟩⟩, ⟨⟨false,15836264⟩,⟨false,15934887⟩⟩,
        ⟨⟨true,1734573⟩,⟨true,1722241⟩⟩, ⟨⟨false,188721⟩,⟨false,190382⟩⟩,
        ⟨⟨true,21114⟩,⟨true,20741⟩⟩, ⟨⟨false,2213⟩,⟨false,2440⟩⟩, ⟨⟨true,375⟩,⟨true,168⟩⟩], [
        ⟨⟨false,12748880737858⟩,⟨false,12762488190720⟩⟩,
        ⟨⟨true,1263523236739⟩,⟨true,1261070408073⟩⟩,
        ⟨⟨false,127766018148⟩,⟨false,128124701258⟩⟩,
        ⟨⟨true,13254703958⟩,⟨true,13206364352⟩⟩, ⟨⟨false,1387853140⟩,⟨false,1394111407⟩⟩,
        ⟨⟨true,148648677⟩,⟨true,147856278⟩⟩, ⟨⟨false,15931099⟩,⟨false,16030185⟩⟩,
        ⟨⟨true,1745097⟩,⟨true,1732699⟩⟩, ⟨⟨false,189874⟩,⟨false,191549⟩⟩,
        ⟨⟨true,21246⟩,⟨true,20872⟩⟩, ⟨⟨false,2233⟩,⟨false,2452⟩⟩, ⟨⟨true,375⟩,⟨true,171⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13582041405291⟩,⟨false,13596160508837⟩⟩, [
        ⟨⟨false,13516997126115⟩,⟨false,13531142179089⟩⟩,
        ⟨⟨true,1302100673813⟩,⟨true,1299563119698⟩⟩,
        ⟨⟨false,129531478984⟩,⟨false,129897386846⟩⟩,
        ⟨⟨true,13316192850⟩,⟨true,13267380027⟩⟩, ⟨⟨false,1387336672⟩,⟨false,1393616229⟩⟩,
        ⟨⟨true,148195783⟩,⟨true,147403640⟩⟩, ⟨⟨false,15859241⟩,⟨false,15958108⟩⟩,
        ⟨⟨true,1735896⟩,⟨true,1723504⟩⟩, ⟨⟨false,188770⟩,⟨false,190479⟩⟩,
        ⟨⟨true,21146⟩,⟨true,20725⟩⟩, ⟨⟨false,2197⟩,⟨false,2472⟩⟩, ⟨⟨true,407⟩,⟨true,152⟩⟩], [
        ⟨⟨false,13582041405291⟩,⟨false,13596160508837⟩⟩,
        ⟨⟨true,1308766753373⟩,⟨true,1306225829217⟩⟩,
        ⟨⟨false,130228224467⟩,⟨false,130595100027⟩⟩,
        ⟨⟨true,13390392867⟩,⟨true,13341412624⟩⟩, ⟨⟨false,1395302272⟩,⟨false,1401606760⟩⟩,
        ⟨⟨true,149064986⟩,⟨true,148269379⟩⟩, ⟨⟨false,15954111⟩,⟨false,16053441⟩⟩,
        ⟨⟨true,1746424⟩,⟨true,1733968⟩⟩, ⟨⟨false,189923⟩,⟨false,191646⟩⟩,
        ⟨⟨true,21278⟩,⟨true,20856⟩⟩, ⟨⟨false,2217⟩,⟨false,2484⟩⟩, ⟨⟨true,407⟩,⟨true,155⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14087146116164⟩,⟨false,14101500566149⟩⟩, [
        ⟨⟨false,14021704640396⟩,⟨false,14036085986554⟩⟩,
        ⟨⟨true,1322016436074⟩,⟨true,1319434967116⟩⟩,
        ⟨⟨false,130323010426⟩,⟨false,130692098083⟩⟩,
        ⟨⟨true,13348256565⟩,⟨true,13299255941⟩⟩, ⟨⟨false,1388633582⟩,⟨false,1394923332⟩⟩,
        ⟨⟨true,148249594⟩,⟨true,147456899⟩⟩, ⟨⟨false,15861427⟩,⟨false,15960363⟩⟩,
        ⟨⟨true,1736014⟩,⟨true,1723571⟩⟩, ⟨⟨false,188754⟩,⟨false,190511⟩⟩,
        ⟨⟨true,21178⟩,⟨true,20709⟩⟩, ⟨⟨false,2181⟩,⟨false,2504⟩⟩, ⟨⟨true,439⟩,⟨true,136⟩⟩], [
        ⟨⟨false,14087146116164⟩,⟨false,14101500566149⟩⟩,
        ⟨⟨true,1328698503340⟩,⟨true,1326113672032⟩⟩,
        ⟨⟨false,131020406704⟩,⟨false,131390463024⟩⟩,
        ⟨⟨true,13422483410⟩,⟨true,13373315268⟩⟩, ⟨⟨false,1396600290⟩,⟨false,1402914978⟩⟩,
        ⟨⟨true,149118844⟩,⟨true,148322681⟩⟩, ⟨⟨false,15956298⟩,⟨false,16055697⟩⟩,
        ⟨⟨true,1746542⟩,⟨true,1734035⟩⟩, ⟨⟨false,189907⟩,⟨false,191678⟩⟩,
        ⟨⟨true,21310⟩,⟨true,20840⟩⟩, ⟨⟨false,2201⟩,⟨false,2516⟩⟩, ⟨⟨true,439⟩,⟨true,139⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14390626707511⟩,⟨false,14405077615373⟩⟩, [
        ⟨⟨false,14325091212655⟩,⟨false,14339569371598⟩⟩,
        ⟨⟨true,1329460518695⟩,⟨true,1326857061350⟩⟩,
        ⟨⟨false,130510126306⟩,⟨false,130880284395⟩⟩,
        ⟨⟨true,13353142609⟩,⟨true,13304100309⟩⟩, ⟨⟨false,1388761892⟩,⟨false,1395053162⟩⟩,
        ⟨⟨true,148253129⟩,⟨true,147460345⟩⟩, ⟨⟨false,15861498⟩,⟨false,15960483⟩⟩,
        ⟨⟨true,1736046⟩,⟨true,1723555⟩⟩, ⟨⟨false,188738⟩,⟨false,190543⟩⟩,
        ⟨⟨true,21210⟩,⟨true,20693⟩⟩, ⟨⟨false,2165⟩,⟨false,2536⟩⟩, ⟨⟨true,471⟩,⟨true,120⟩⟩], [
        ⟨⟨false,14390626707511⟩,⟨false,14405077615373⟩⟩,
        ⟨⟨true,1336145018068⟩,⟨true,1333538200209⟩⟩,
        ⟨⟨false,131207587056⟩,⟨false,131578713961⟩⟩,
        ⟨⟨true,13427371204⟩,⟨true,13378161377⟩⟩, ⟨⟨false,1396728650⟩,⟨false,1403044857⟩⟩,
        ⟨⟨true,149122381⟩,⟨true,148326129⟩⟩, ⟨⟨false,15956369⟩,⟨false,16055817⟩⟩,
        ⟨⟨true,1746574⟩,⟨true,1734019⟩⟩, ⟨⟨false,189891⟩,⟨false,191710⟩⟩,
        ⟨⟨true,21342⟩,⟨true,20824⟩⟩, ⟨⟨false,2185⟩,⟨false,2548⟩⟩, ⟨⟨true,471⟩,⟨true,123⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14571334660260⟩,⟨false,14585816255296⟩⟩, [
        ⟨⟨false,14505789296512⟩,⟨false,14520298215574⟩⟩,
        ⟨⟨true,1331183111756⟩,⟨true,1328568390099⟩⟩,
        ⟨⟨false,130529669518⟩,⟨false,130900069268⟩⟩,
        ⟨⟨true,13353392736⟩,⟨true,13304345888⟩⟩, ⟨⟨false,1388765134⟩,⟨false,1395056522⟩⟩,
        ⟨⟨true,148253203⟩,⟨true,147460370⟩⟩, ⟨⟨false,15861482⟩,⟨false,15960515⟩⟩,
        ⟨⟨true,1736078⟩,⟨true,1723539⟩⟩, ⟨⟨false,188722⟩,⟨false,190575⟩⟩,
        ⟨⟨true,21242⟩,⟨true,20677⟩⟩, ⟨⟨false,2149⟩,⟨false,2568⟩⟩, ⟨⟨true,503⟩,⟨true,104⟩⟩], [
        ⟨⟨false,14571334660260⟩,⟨false,14585816255296⟩⟩,
        ⟨⟨true,1337867735052⟩,⟨true,1335249652897⟩⟩,
        ⟨⟨false,131227131913⟩,⟨false,131598500492⟩⟩,
        ⟨⟨true,13427621353⟩,⟨true,13378406979⟩⟩, ⟨⟨false,1396731892⟩,⟨false,1403048219⟩⟩,
        ⟨⟨true,149122455⟩,⟨true,148326154⟩⟩, ⟨⟨false,15956353⟩,⟨false,16055849⟩⟩,
        ⟨⟨true,1746606⟩,⟨true,1734003⟩⟩, ⟨⟨false,189875⟩,⟨false,191742⟩⟩,
        ⟨⟨true,21374⟩,⟨true,20808⟩⟩, ⟨⟨false,2169⟩,⟨false,2580⟩⟩, ⟨⟨true,503⟩,⟨true,107⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14677967349362⟩,⟨false,14692466052374⟩⟩, [
        ⟨⟨false,14612419312238⟩,⟨false,14626945368502⟩⟩,
        ⟨⟨true,1330591433610⟩,⟨true,1327970272258⟩⟩,
        ⟨⟨false,130534947040⟩,⟨false,130905426563⟩⟩,
        ⟨⟨true,13353339736⟩,⟨true,13304291717⟩⟩, ⟨⟨false,1388765688⟩,⟨false,1395057135⟩⟩,
        ⟨⟨true,148253216⟩,⟨true,147460335⟩⟩, ⟨⟨false,15861466⟩,⟨false,15960547⟩⟩,
        ⟨⟨true,1736095⟩,⟨true,1723508⟩⟩, ⟨⟨false,188706⟩,⟨false,190607⟩⟩,
        ⟨⟨true,21259⟩,⟨true,20646⟩⟩, ⟨⟨false,2133⟩,⟨false,2600⟩⟩, ⟨⟨true,520⟩,⟨true,73⟩⟩], [
        ⟨⟨false,14677967349362⟩,⟨false,14692466052374⟩⟩,
        ⟨⟨true,1337276029988⟩,⟨true,1334651508395⟩⟩,
        ⟨⟨false,131232409725⟩,⟨false,131603858077⟩⟩,
        ⟨⟨true,13427568352⟩,⟨true,13378352805⟩⟩, ⟨⟨false,1396732446⟩,⟨false,1403048832⟩⟩,
        ⟨⟨true,149122468⟩,⟨true,148326119⟩⟩, ⟨⟨false,15956337⟩,⟨false,16055881⟩⟩,
        ⟨⟨true,1746623⟩,⟨true,1733972⟩⟩, ⟨⟨false,189859⟩,⟨false,191774⟩⟩,
        ⟨⟨true,21391⟩,⟨true,20777⟩⟩, ⟨⟨false,2153⟩,⟨false,2612⟩⟩, ⟨⟨true,520⟩,⟨true,76⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14740321278471⟩,⟨false,14754839878646⟩⟩, [
        ⟨⟨false,14674759199418⟩,⟨false,14689305227458⟩⟩,
        ⟨⟨true,1329300280783⟩,⟨true,1326674911468⟩⟩,
        ⟨⟨false,130562871037⟩,⟨false,130933513742⟩⟩,
        ⟨⟨true,13352711599⟩,⟨true,13303658137⟩⟩, ⟨⟨false,1388780298⟩,⟨false,1395071946⟩⟩,
        ⟨⟨true,148252891⟩,⟨true,147459956⟩⟩, ⟨⟨false,15861453⟩,⟨false,15960582⟩⟩,
        ⟨⟨true,1736111⟩,⟨true,1723476⟩⟩, ⟨⟨false,188690⟩,⟨false,190639⟩⟩,
        ⟨⟨true,21275⟩,⟨true,20614⟩⟩, ⟨⟨false,2117⟩,⟨false,2632⟩⟩, ⟨⟨true,536⟩,⟨true,41⟩⟩], [
        ⟨⟨false,14740321278471⟩,⟨false,14754839878646⟩⟩,
        ⟨⟨true,1335984561254⟩,⟨true,1333355832571⟩⟩,
        ⟨⟨false,131260341080⟩,⟨false,131631952615⟩⟩,
        ⟨⟨true,13426940040⟩,⟨true,13377719049⟩⟩, ⟨⟨false,1396747060⟩,⟨false,1403063650⟩⟩,
        ⟨⟨true,149122143⟩,⟨true,148325740⟩⟩, ⟨⟨false,15956324⟩,⟨false,16055916⟩⟩,
        ⟨⟨true,1746639⟩,⟨true,1733940⟩⟩, ⟨⟨false,189843⟩,⟨false,191806⟩⟩,
        ⟨⟨true,21407⟩,⟨true,20745⟩⟩, ⟨⟨false,2137⟩,⟨false,2644⟩⟩, ⟨⟨true,536⟩,⟨true,44⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14776456701359⟩,⟨false,14790992732291⟩⟩, [
        ⟨⟨false,14710870840105⟩,⟨false,14725434374013⟩⟩,
        ⟨⟨true,1328001803989⟩,⟨true,1325373567106⟩⟩,
        ⟨⟨false,130610249795⟩,⟨false,130981080588⟩⟩,
        ⟨⟨true,13350957732⟩,⟨true,13301894397⟩⟩, ⟨⟨false,1388846109⟩,⟨false,1395138275⟩⟩,
        ⟨⟨true,148250411⟩,⟨true,147457405⟩⟩, ⟨⟨false,15861526⟩,⟨false,15960705⟩⟩,
        ⟨⟨true,1736127⟩,⟨true,1723444⟩⟩, ⟨⟨false,188674⟩,⟨false,190671⟩⟩,
        ⟨⟨true,21291⟩,⟨true,20582⟩⟩, ⟨⟨false,2101⟩,⟨false,2664⟩⟩, ⟨⟨true,552⟩,⟨true,9⟩⟩], [
        ⟨⟨false,14776456701359⟩,⟨false,14790992732291⟩⟩,
        ⟨⟨true,1334685204164⟩,⟨true,1332053609078⟩⟩,
        ⟨⟨false,131307752884⟩,⟨false,131679552511⟩⟩,
        ⟨⟨true,13425184916⟩,⟨true,13375954050⟩⟩, ⟨⟨false,1396812916⟩,⟨false,1403130029⟩⟩,
        ⟨⟨true,149119661⟩,⟨true,148323187⟩⟩, ⟨⟨false,15956398⟩,⟨false,16056039⟩⟩,
        ⟨⟨true,1746655⟩,⟨true,1733908⟩⟩, ⟨⟨false,189827⟩,⟨false,191838⟩⟩,
        ⟨⟨true,21423⟩,⟨true,20713⟩⟩, ⟨⟨false,2121⟩,⟨false,2676⟩⟩, ⟨⟨true,552⟩,⟨true,12⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14797210533998⟩,⟨false,14811760060284⟩⟩, [
        ⟨⟨false,14731597125020⟩,⟨false,14746174212176⟩⟩,
        ⟨⟨true,1326938844704⟩,⟨true,1324308609089⟩⟩,
        ⟨⟨false,130665161058⟩,⟨false,131036169379⟩⟩,
        ⟨⟨true,13348100282⟩,⟨true,13299023999⟩⟩, ⟨⟨false,1388995861⟩,⟨false,1395288932⟩⟩,
        ⟨⟨true,148242528⟩,⟨true,147449419⟩⟩, ⟨⟨false,15861923⟩,⟨false,15961152⟩⟩,
        ⟨⟨true,1736129⟩,⟨true,1723398⟩⟩, ⟨⟨false,188658⟩,⟨false,190703⟩⟩,
        ⟨⟨true,21307⟩,⟨true,20550⟩⟩, ⟨⟨false,2085⟩,⟨false,2696⟩⟩, ⟨⟨true,568⟩,⟨false,23⟩⟩], [
        ⟨⟨false,14797210533998⟩,⟨false,14811760060284⟩⟩,
        ⟨⟨true,1333620811416⟩,⟨true,1330987218625⟩⟩,
        ⟨⟨false,131362739280⟩,⟨false,131734716477⟩⟩,
        ⟨⟨true,13422323501⟩,⟨true,13373079680⟩⟩, ⟨⟨false,1396962877⟩,⟨false,1403280893⟩⟩,
        ⟨⟨true,149111770⟩,⟨true,148315189⟩⟩, ⟨⟨false,15956795⟩,⟨false,16056486⟩⟩,
        ⟨⟨true,1746657⟩,⟨true,1733862⟩⟩, ⟨⟨false,189811⟩,⟨false,191870⟩⟩,
        ⟨⟨true,21439⟩,⟨true,20681⟩⟩, ⟨⟨false,2105⟩,⟨false,2708⟩⟩, ⟨⟨true,568⟩,⟨false,20⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14809023510204⟩,⟨false,14823582755728⟩⟩, [
        ⟨⟨false,14743383686226⟩,⟨false,14757970530380⟩⟩,
        ⟨⟨true,1326152744827⟩,⟨true,1323521084220⟩⟩,
        ⟨⟨false,130717817060⟩,⟨false,131088977854⟩⟩,
        ⟨⟨true,13344557716⟩,⟨true,13295467322⟩⟩, ⟨⟨false,1389235224⟩,⟨false,1395529532⟩⟩,
        ⟨⟨true,148226306⟩,⟨true,147433051⟩⟩, ⟨⟨false,15863005⟩,⟨false,15962295⟩⟩,
        ⟨⟨true,1736077⟩,⟨true,1723298⟩⟩, ⟨⟨false,188642⟩,⟨false,190735⟩⟩,
        ⟨⟨true,21323⟩,⟨true,20518⟩⟩, ⟨⟨false,2069⟩,⟨false,2728⟩⟩, ⟨⟨true,584⟩,⟨false,55⟩⟩], [
        ⟨⟨false,14809023510204⟩,⟨false,14823582755728⟩⟩,
        ⟨⟨true,1332832934356⟩,⟨true,1330197917250⟩⟩,
        ⟨⟨false,131415515367⟩,⟨false,131787645126⟩⟩,
        ⟨⟨true,13418772785⟩,⟨true,13369514838⟩⟩, ⟨⟨false,1397202797⟩,⟨false,1403522050⟩⟩,
        ⟨⟨true,149095508⟩,⟨true,148298784⟩⟩, ⟨⟨false,15957880⟩,⟨false,16057629⟩⟩,
        ⟨⟨true,1746605⟩,⟨true,1733762⟩⟩, ⟨⟨false,189795⟩,⟨false,191902⟩⟩,
        ⟨⟨true,21455⟩,⟨true,20649⟩⟩, ⟨⟨false,2089⟩,⟨false,2740⟩⟩, ⟨⟨true,584⟩,⟨false,52⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14815687221873⟩,⟨false,14830253130295⟩⟩, [
        ⟨⟨false,14750024825101⟩,⟨false,14764618353211⟩⟩,
        ⟨⟨true,1325606949390⟩,⟨true,1322974277785⟩⟩,
        ⟨⟨false,130762802542⟩,⟨false,131134086830⟩⟩,
        ⟨⟨true,13340839184⟩,⟨true,13291735064⟩⟩, ⟨⟨false,1389543488⟩,⟨false,1395839243⟩⟩,
        ⟨⟨true,148200696⟩,⟨true,147407254⟩⟩, ⟨⟨false,15865117⟩,⟨false,15964470⟩⟩,
        ⟨⟨true,1735922⟩,⟨true,1723095⟩⟩, ⟨⟨false,188632⟩,⟨false,190774⟩⟩,
        ⟨⟨true,21339⟩,⟨true,20486⟩⟩, ⟨⟨false,2053⟩,⟨false,2760⟩⟩, ⟨⟨true,600⟩,⟨false,87⟩⟩], [
        ⟨⟨false,14815687221873⟩,⟨false,14830253130295⟩⟩,
        ⟨⟨true,1332285272965⟩,⟨true,1329649244948⟩⟩,
        ⟨⟨false,131460655542⟩,⟨false,131832908937⟩⟩,
        ⟨⟨true,13415041391⟩,⟨true,13365769695⟩⟩, ⟨⟨false,1397512135⟩,⟨false,1403832839⟩⟩,
        ⟨⟨true,149069810⟩,⟨true,148272899⟩⟩, ⟨⟨false,15960000⟩,⟨false,16059812⟩⟩,
        ⟨⟨true,1746450⟩,⟨true,1733558⟩⟩, ⟨⟨false,189786⟩,⟨false,191941⟩⟩,
        ⟨⟨true,21471⟩,⟨true,20617⟩⟩, ⟨⟨false,2073⟩,⟨false,2772⟩⟩, ⟨⟨true,600⟩,⟨false,84⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14819412587576⟩,⟨false,14833982897969⟩⟩, [
        ⟨⟨false,14753732368093⟩,⟨false,14768330307697⟩⟩,
        ⟨⟨true,1325244524516⟩,⟨true,1322611148649⟩⟩,
        ⟨⟨false,130798304277⟩,⟨false,131169684915⟩⟩,
        ⟨⟨true,13337354423⟩,⟨true,13288237925⟩⟩, ⟨⟨false,1389886247⟩,⟨false,1396183528⟩⟩,
        ⟨⟨true,148166930⟩,⟨true,147373269⟩⟩, ⟨⟨false,15868430⟩,⟨false,15967850⟩⟩,
        ⟨⟨true,1735617⟩,⟨true,1722738⟩⟩, ⟨⟨false,188640⟩,⟨false,190830⟩⟩,
        ⟨⟨true,21355⟩,⟨true,20454⟩⟩, ⟨⟨false,2037⟩,⟨false,2792⟩⟩, ⟨⟨true,616⟩,⟨false,119⟩⟩], [
        ⟨⟨false,14819412587576⟩,⟨false,14833982897969⟩⟩,
        ⟨⟨true,1331921098594⟩,⟨true,1329284365882⟩⟩,
        ⟨⟨false,131496329365⟩,⟨false,131868679295⟩⟩,
        ⟨⟨true,13411539670⟩,⟨true,13362255561⟩⟩, ⟨⟨false,1397856570⟩,⟨false,1404178807⟩⟩,
        ⟨⟨true,149035880⟩,⟨true,148238747⟩⟩, ⟨⟨false,15963329⟩,⟨false,16063210⟩⟩,
        ⟨⟨true,1746142⟩,⟨true,1733200⟩⟩, ⟨⟨false,189794⟩,⟨false,191998⟩⟩,
        ⟨⟨true,21487⟩,⟨true,20585⟩⟩, ⟨⟨false,2057⟩,⟨false,2804⟩⟩, ⟨⟨true,616⟩,⟨false,116⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14821476624550⟩,⟨false,14836049758516⟩⟩, [
        ⟨⟨false,14755783135626⟩,⟨false,14770383901349⟩⟩,
        ⟨⟨true,1325011963575⟩,⟨true,1322378107435⟩⟩,
        ⟨⟨false,130824718162⟩,⟨false,131196171848⟩⟩,
        ⟨⟨true,13334349734⟩,⟨true,13285222700⟩⟩, ⟨⟨false,1390228562⟩,⟨false,1396527333⟩⟩,
        ⟨⟨true,148127889⟩,⟨true,147333988⟩⟩, ⟨⟨false,15872870⟩,⟨false,15972364⟩⟩,
        ⟨⟨true,1735130⟩,⟨true,1722200⟩⟩, ⟨⟨false,188675⟩,⟨false,190913⟩⟩,
        ⟨⟨true,21371⟩,⟨true,20422⟩⟩, ⟨⟨false,2021⟩,⟨false,2824⟩⟩, ⟨⟨true,632⟩,⟨false,151⟩⟩], [
        ⟨⟨false,14821476624550⟩,⟨false,14836049758516⟩⟩,
        ⟨⟨true,1331687028159⟩,⟨true,1329049814397⟩⟩,
        ⟨⟨false,131522915233⟩,⟨false,131895338425⟩⟩,
        ⟨⟨true,13408515356⟩,⟨true,13359220673⟩⟩, ⟨⟨false,1398201127⟩,⟨false,1404524862⟩⟩,
        ⟨⟨true,148996584⟩,⟨true,148199207⟩⟩, ⟨⟨false,15967799⟩,⟨false,16067755⟩⟩,
        ⟨⟨true,1745652⟩,⟨true,1732659⟩⟩, ⟨⟨false,189829⟩,⟨false,192081⟩⟩,
        ⟨⟨true,21503⟩,⟨true,20553⟩⟩, ⟨⟨false,2041⟩,⟨false,2836⟩⟩, ⟨⟨true,632⟩,⟨false,148⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,677377699255⟩,⟨true,667560631150⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,677377699255⟩,⟨true,667560631150⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z21B1
