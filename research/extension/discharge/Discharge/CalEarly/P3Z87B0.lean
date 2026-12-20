import Discharge.CalEarly.P3Z87D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z87B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z87D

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

private def midA : Iv := ⟨⟨false,22688959734040⟩,⟨false,22690998608338⟩⟩
private def halfA : Iv := ⟨⟨false,4015220093076⟩,⟨false,4015283407253⟩⟩
private def midB : Iv := ⟨⟨false,30738117527766⟩,⟨false,30739168622004⟩⟩
private def halfB : Iv := ⟨⟨false,4032886606412⟩,⟨false,4033937700650⟩⟩
private def midDiff : Iv := ⟨⟨true,8049157793730⟩,⟨true,8048170013664⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140809953407⟩,⟨true,4140753151355⟩⟩,
    ⟨⟨false,132049821555⟩,⟨false,132050748315⟩⟩, ⟨⟨false,1179928755⟩,⟨false,1180019643⟩⟩,
    ⟨⟨true,13613308⟩,⟨true,13613178⟩⟩, ⟨⟨true,1047999⟩,⟨true,1047907⟩⟩,
    ⟨⟨false,10892⟩,⟨false,10897⟩⟩, ⟨⟨false,1363⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140755212600⟩,⟨false,4140807928014⟩⟩,
    ⟨⟨false,128005087239⟩,⟨false,128041105539⟩⟩, ⟨⟨false,1385405904⟩,⟨false,1386077398⟩⟩,
    ⟨⟨true,11146430⟩,⟨true,11133689⟩⟩, ⟨⟨true,1178500⟩,⟨true,1177221⟩⟩,
    ⟨⟨false,4046⟩,⟨false,4069⟩⟩, ⟨⟨false,1706⟩,⟨false,1714⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1841588339796⟩,⟨false,1842194970839⟩⟩, [
        ⟨⟨false,1830027829787⟩,⟨false,1830640713259⟩⟩,
        ⟨⟨true,205306685143⟩,⟨true,205136300912⟩⟩,
        ⟨⟨false,23026314890⟩,⟨false,23057087653⟩⟩, ⟨⟨true,2592998626⟩,⟨true,2588203995⟩⟩,
        ⟨⟨false,291312304⟩,⟨false,292005337⟩⟩, ⟨⟨true,32927855⟩,⟨true,32832088⟩⟩,
        ⟨⟨false,3705173⟩,⟨false,3718041⟩⟩, ⟨⟨true,420386⟩,⟨true,418667⟩⟩,
        ⟨⟨false,47354⟩,⟨false,47607⟩⟩, ⟨⟨true,5417⟩,⟨true,5341⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1841588339796⟩,⟨false,1842194970839⟩⟩,
        ⟨⟨true,206606088231⟩,⟨true,206435735698⟩⟩,
        ⟨⟨false,23172572431⟩,⟨false,23203418643⟩⟩, ⟨⟨true,2609499716⟩,⟨true,2604687955⟩⟩,
        ⟨⟨false,293172583⟩,⟨false,293868558⟩⟩, ⟨⟨true,33138515⟩,⟨true,33042298⟩⟩,
        ⟨⟨false,3728958⟩,⟨false,3741890⟩⟩, ⟨⟨true,423089⟩,⟨true,421360⟩⟩,
        ⟨⟨false,47660⟩,⟨false,47911⟩⟩, ⟨⟨true,5452⟩,⟨true,5378⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,94⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3181236333211⟩,⟨false,3182233295747⟩⟩, [
        ⟨⟨false,3163295407173⟩,⟨false,3164303100559⟩⟩,
        ⟨⟨true,335509597624⟩,⟨true,335226671231⟩⟩,
        ⟨⟨false,35742835302⟩,⟨false,35792013125⟩⟩, ⟨⟨true,3840855574⟩,⟨true,3833516819⟩⟩,
        ⟨⟨false,413482632⟩,⟨false,414499700⟩⟩, ⟨⟨true,44973761⟩,⟨true,44838639⟩⟩,
        ⟨⟨false,4887177⟩,⟨false,4904700⟩⟩, ⟨⟨true,537501⟩,⟨true,535217⟩⟩,
        ⟨⟨false,58848⟩,⟨false,59204⟩⟩, ⟨⟨true,6589⟩,⟨true,6455⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3181236333211⟩,⟨false,3182233295747⟩⟩,
        ⟨⟨true,337433765685⟩,⟨true,337150936824⟩⟩,
        ⟨⟨false,35950391796⟩,⟨false,35999673982⟩⟩, ⟨⟨true,3863387793⟩,⟨true,3856025125⟩⟩,
        ⟨⟨false,415935998⟩,⟨false,416957051⟩⟩, ⟨⟨true,45243047⟩,⟨true,45107339⟩⟩,
        ⟨⟨false,4916741⟩,⟨false,4934345⟩⟩, ⟨⟨true,540777⟩,⟨true,538479⟩⟩,
        ⟨⟨false,59211⟩,⟨false,59561⟩⟩, ⟨⟨true,6627⟩,⟨true,6500⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,130⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4147668714504⟩,⟨false,4148910549889⟩⟩, [
        ⟨⟨false,4126393472098⟩,⟨false,4127649059336⟩⟩,
        ⟨⟨true,415501971003⟩,⟨true,415145033861⟩⟩,
        ⟨⟨false,42391464852⟩,⟨false,42451365042⟩⟩, ⟨⟨true,4396654132⟩,⟨true,4388030273⟩⟩,
        ⟨⟨false,459845276⟩,⟨false,461003347⟩⟩, ⟨⟨true,48874269⟩,⟨true,48724420⟩⟩,
        ⟨⟨false,5213613⟩,⟨false,5232657⟩⟩, ⟨⟨true,565153⟩,⟨true,562694⟩⟩,
        ⟨⟨false,61142⟩,⟨false,61560⟩⟩, ⟨⟨true,6812⟩,⟨true,6627⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4147668714504⟩,⟨false,4148910549889⟩⟩,
        ⟨⟨true,417704176453⟩,⟨true,417347392209⟩⟩,
        ⟨⟨false,42622272738⟩,⟨false,42682289511⟩⟩, ⟨⟨true,4421137605⟩,⟨true,4412487363⟩⟩,
        ⟨⟨false,462462366⟩,⟨false,463624753⟩⟩, ⟨⟨true,49157384⟩,⟨true,49006907⟩⟩,
        ⟨⟨false,5244343⟩,⟨false,5263466⟩⟩, ⟨⟨true,568529⟩,⟨true,566054⟩⟩,
        ⟨⟨false,61517⟩,⟨false,61925⟩⟩, ⟨⟨true,6851⟩,⟨true,6672⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,162⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4839077479980⟩,⟨false,4840468268813⟩⟩, [
        ⟨⟨false,4816181940353⟩,⟨false,4817588394764⟩⟩,
        ⟨⟨true,462675991657⟩,⟨true,462270463187⟩⟩,
        ⟨⟨false,45623273354⟩,⟨false,45689214163⟩⟩, ⟨⟨true,4619724131⟩,⟨true,4610492259⟩⟩,
        ⟨⟨false,475214366⟩,⟨false,476428153⟩⟩, ⟨⟨true,49944687⟩,⟨true,49789972⟩⟩,
        ⟨⟨false,5287730⟩,⟨false,5307214⟩⟩, ⟨⟨true,570382⟩,⟨true,567846⟩⟩,
        ⟨⟨false,61480⟩,⟨false,61949⟩⟩, ⟨⟨true,6861⟩,⟨true,6628⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4839077479980⟩,⟨false,4840468268813⟩⟩,
        ⟨⟨true,464989696221⟩,⟨true,464584355472⟩⟩,
        ⟨⟨false,45861786762⟩,⟨false,45927848636⟩⟩, ⟨⟨true,4644742645⟩,⟨true,4635483592⟩⟩,
        ⟨⟨false,477868625⟩,⟨false,479086813⟩⟩, ⟨⟨true,50230409⟩,⟨true,50075053⟩⟩,
        ⟨⟨false,5318639⟩,⟨false,5338206⟩⟩, ⟨⟨true,573770⟩,⟨true,571219⟩⟩,
        ⟨⟨false,61856⟩,⟨false,62316⟩⟩, ⟨⟨true,6900⟩,⟨true,6673⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,194⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5329624815957⟩,⟨false,5331102695688⟩⟩, [
        ⟨⟨false,5306019672927⟩,⟨false,5307514340694⟩⟩,
        ⟨⟨true,488957069012⟩,⟨true,488519620328⟩⟩,
        ⟨⟨false,47038685999⟩,⟨false,47107869779⟩⟩, ⟨⟨true,4696771142⟩,⟨true,4687277727⟩⟩,
        ⟨⟨false,479404324⟩,⟨false,480637253⟩⟩, ⟨⟨true,50175947⟩,⟨true,50019873⟩⟩,
        ⟨⟨false,5300395⟩,⟨false,5320005⟩⟩, ⟨⟨true,571114⟩,⟨true,568525⟩⟩,
        ⟨⟨false,61495⟩,⟨false,62012⟩⟩, ⟨⟨true,6893⟩,⟨true,6612⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5329624815957⟩,⟨false,5331102695688⟩⟩,
        ⟨⟨true,491309251735⟩,⟨true,490872008286⟩⟩,
        ⟨⟨false,47279300019⟩,⟨false,47348606346⟩⟩, ⟨⟨true,4721905145⟩,⟨true,4712384330⟩⟩,
        ⟨⟨false,482064944⟩,⟨false,483302293⟩⟩, ⟨⟨true,50462024⟩,⟨true,50305306⟩⟩,
        ⟨⟨false,5331326⟩,⟨false,5351015⟩⟩, ⟨⟨true,574503⟩,⟨true,571901⟩⟩,
        ⟨⟨false,61871⟩,⟨false,62379⟩⟩, ⟨⟨true,6932⟩,⟨true,6657⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,226⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5674776179590⟩,⟨false,5676302273130⟩⟩, [
        ⟨⟨false,5650907678344⟩,⟨false,5652451150362⟩⟩,
        ⟨⟨true,502355372590⟩,⟨true,501896881690⟩⟩,
        ⟨⟨false,47563796113⟩,⟨false,47634592065⟩⟩, ⟨⟨true,4717716227⟩,⟨true,4708126189⟩⟩,
        ⟨⟨false,480240949⟩,⟨false,481479149⟩⟩, ⟨⟨true,50210140⟩,⟨true,50053764⟩⟩,
        ⟨⟨false,5301760⟩,⟨false,5321429⟩⟩, ⟨⟨true,571197⟩,⟨true,568557⟩⟩,
        ⟨⟨false,61479⟩,⟨false,62044⟩⟩, ⟨⟨true,6925⟩,⟨true,6596⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5674776179590⟩,⟨false,5676302273130⟩⟩,
        ⟨⟨true,504718004588⟩,⟨true,504259725621⟩⟩,
        ⟨⟨false,47804829724⟩,⟨false,47875748645⟩⟩, ⟨⟨true,4742867281⟩,⟨true,4733249798⟩⟩,
        ⟨⟨false,482902265⟩,⟨false,484144889⟩⟩, ⟨⟨true,50496247⟩,⟨true,50339229⟩⟩,
        ⟨⟨false,5332692⟩,⟨false,5352439⟩⟩, ⟨⟨true,574586⟩,⟨true,571934⟩⟩,
        ⟨⟨false,61855⟩,⟨false,62411⟩⟩, ⟨⟨true,6964⟩,⟨true,6641⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,258⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5915611897319⟩,⟨false,5917162528794⟩⟩, [
        ⟨⟨false,5891672015209⟩,⟨false,5893240280507⟩⟩,
        ⟨⟨true,508128064414⟩,⟨true,507655611515⟩⟩,
        ⟨⟨false,47705933393⟩,⟨false,47777420426⟩⟩, ⟨⟨true,4721350594⟩,⟨true,4711733774⟩⟩,
        ⟨⟨false,480334734⟩,⟨false,481573918⟩⟩, ⟨⟨true,50212681⟩,⟨true,50056233⟩⟩,
        ⟨⟨false,5301803⟩,⟨false,5321521⟩⟩, ⟨⟨true,571229⟩,⟨true,568541⟩⟩,
        ⟨⟨false,61463⟩,⟨false,62076⟩⟩, ⟨⟨true,6957⟩,⟨true,6580⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5915611897319⟩,⟨false,5917162528794⟩⟩,
        ⟨⟨true,510492506429⟩,⟨true,510020267015⟩⟩,
        ⟨⟨false,47947014108⟩,⟨false,48018624198⟩⟩, ⟨⟨true,4746502905⟩,⟨true,4736858632⟩⟩,
        ⟨⟨false,482996086⟩,⟨false,484239691⟩⟩, ⟨⟨true,50498790⟩,⟨true,50341699⟩⟩,
        ⟨⟨false,5332735⟩,⟨false,5352531⟩⟩, ⟨⟨true,574618⟩,⟨true,571918⟩⟩,
        ⟨⟨false,61839⟩,⟨false,62443⟩⟩, ⟨⟨true,6996⟩,⟨true,6625⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,290⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6082265547160⟩,⟨false,6083826866368⟩⟩, [
        ⟨⟨false,6058317329438⟩,⟨false,6059896342811⟩⟩,
        ⟨⟨true,509634182166⟩,⟨true,509152379425⟩⟩,
        ⟨⟨false,47722447097⟩,⟨false,47794127218⟩⟩, ⟨⟨true,4721555824⟩,⟨true,4711935467⟩⟩,
        ⟨⟨false,480337327⟩,⟨false,481576608⟩⟩, ⟨⟨true,50212744⟩,⟨true,50056247⟩⟩,
        ⟨⟨false,5301787⟩,⟨false,5321553⟩⟩, ⟨⟨true,571261⟩,⟨true,568525⟩⟩,
        ⟨⟨false,61447⟩,⟨false,62108⟩⟩, ⟨⟨true,6989⟩,⟨true,6564⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6082265547160⟩,⟨false,6083826866368⟩⟩,
        ⟨⟨true,511998725901⟩,⟨true,511517136671⟩⟩,
        ⟨⟨false,47963529130⟩,⟨false,48035332314⟩⟩, ⟨⟨true,4746708152⟩,⟨true,4737060343⟩⟩,
        ⟨⟨false,482998679⟩,⟨false,484242381⟩⟩, ⟨⟨true,50498853⟩,⟨true,50341713⟩⟩,
        ⟨⟨false,5332719⟩,⟨false,5352563⟩⟩, ⟨⟨true,574650⟩,⟨true,571902⟩⟩,
        ⟨⟨false,61823⟩,⟨false,62475⟩⟩, ⟨⟨true,7028⟩,⟨true,6609⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,322⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6196627953347⟩,⟨false,6198196564377⟩⟩, [
        ⟨⟨false,6172676598384⟩,⟨false,6174262933990⟩⟩,
        ⟨⟨true,508951774805⟩,⟨true,508463628219⟩⟩,
        ⟨⟨false,47728648487⟩,⟨false,47800413657⟩⟩, ⟨⟨true,4721492214⟩,⟨true,4711870570⟩⟩,
        ⟨⟨false,480338009⟩,⟨false,481577348⟩⟩, ⟨⟨true,50212757⟩,⟨true,50056212⟩⟩,
        ⟨⟨false,5301771⟩,⟨false,5321585⟩⟩, ⟨⟨true,571278⟩,⟨true,568494⟩⟩,
        ⟨⟨false,61431⟩,⟨false,62140⟩⟩, ⟨⟨true,7006⟩,⟨true,6533⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6196627953347⟩,⟨false,6198196564377⟩⟩,
        ⟨⟨true,511316286270⟩,⟨true,510828353483⟩⟩,
        ⟨⟨false,47969730875⟩,⟨false,48041619109⟩⟩, ⟨⟨true,4746644537⟩,⟨true,4736995441⟩⟩,
        ⟨⟨false,482999361⟩,⟨false,484243121⟩⟩, ⟨⟨true,50498866⟩,⟨true,50341678⟩⟩,
        ⟨⟨false,5332703⟩,⟨false,5352595⟩⟩, ⟨⟨true,574667⟩,⟨true,571871⟩⟩,
        ⟨⟨false,61807⟩,⟨false,62507⟩⟩, ⟨⟨true,7045⟩,⟨true,6578⟩⟩,
        ⟨⟨false,572⟩,⟨false,1013⟩⟩, ⟨⟨true,339⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6274454031028⟩,⟨false,6276030885303⟩⟩, [
        ⟨⟨false,6250484633871⟩,⟨false,6252079296691⟩⟩,
        ⟨⟨true,507314766951⟩,⟨true,506822253736⟩⟩,
        ⟨⟨false,47764556582⟩,⟨false,47836496739⟩⟩, ⟨⟨true,4720674413⟩,⟨true,4711046669⟩⟩,
        ⟨⟨false,480357244⟩,⟨false,481596805⟩⟩, ⟨⟨true,50212315⟩,⟨true,50055719⟩⟩,
        ⟨⟨false,5301761⟩,⟨false,5321623⟩⟩, ⟨⟨true,571294⟩,⟨true,568462⟩⟩,
        ⟨⟨false,61415⟩,⟨false,62172⟩⟩, ⟨⟨true,7022⟩,⟨true,6501⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6274454031028⟩,⟨false,6276030885303⟩⟩,
        ⟨⟨true,509678867382⟩,⟨true,509186569070⟩⟩,
        ⟨⟨false,48005648641⟩,⟨false,48077711867⟩⟩, ⟨⟨true,4745826500⟩,⟨true,4736171305⟩⟩,
        ⟨⟨false,483018603⟩,⟨false,484262585⟩⟩, ⟨⟨true,50498424⟩,⟨true,50341185⟩⟩,
        ⟨⟨false,5332693⟩,⟨false,5352633⟩⟩, ⟨⟨true,574683⟩,⟨true,571839⟩⟩,
        ⟨⟨false,61791⟩,⟨false,62539⟩⟩, ⟨⟨true,7061⟩,⟨true,6546⟩⟩,
        ⟨⟨false,556⟩,⟨false,1045⟩⟩, ⟨⟨true,355⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6326977036885⟩,⟨false,6328561684961⟩⟩, [
        ⟨⟨false,6302972680172⟩,⟨false,6304575234172⟩⟩,
        ⟨⟨true,505415892412⟩,⟨true,504920337914⟩⟩,
        ⟨⟨false,47834249225⟩,⟨false,47906398502⟩⟩, ⟨⟨true,4718080476⟩,⟨true,4708441316⟩⟩,
        ⟨⟨false,480455070⟩,⟨false,481695246⟩⟩, ⟨⟨true,50208600⟩,⟨true,50051931⟩⟩,
        ⟨⟨false,5301882⟩,⟨false,5321792⟩⟩, ⟨⟨true,571310⟩,⟨true,568430⟩⟩,
        ⟨⟨false,61399⟩,⟨false,62204⟩⟩, ⟨⟨true,7038⟩,⟨true,6469⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6326977036885⟩,⟨false,6328561684961⟩⟩,
        ⟨⟨true,507778691662⟩,⟨true,507283353852⟩⟩,
        ⟨⟨false,48075390373⟩,⟨false,48147662708⟩⟩, ⟨⟨true,4743230690⟩,⟨true,4733564073⟩⟩,
        ⟨⟨false,483116500⟩,⟨false,484361102⟩⟩, ⟨⟨true,50494706⟩,⟨true,50337392⟩⟩,
        ⟨⟨false,5332814⟩,⟨false,5352802⟩⟩, ⟨⟨true,574699⟩,⟨true,571807⟩⟩,
        ⟨⟨false,61775⟩,⟨false,62571⟩⟩, ⟨⟨true,7077⟩,⟨true,6514⟩⟩,
        ⟨⟨false,540⟩,⟨false,1077⟩⟩, ⟨⟨true,371⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6362129565584⟩,⟨false,6363720933741⟩⟩, [
        ⟨⟨false,6338078405485⟩,⟨false,6339687769403⟩⟩,
        ⟨⟨true,503612117798⟩,⟨true,503114423398⟩⟩,
        ⟨⟨false,47927598909⟩,⟨false,47999954673⟩⟩, ⟨⟨true,4713214616⟩,⟨true,4703559981⟩⟩,
        ⟨⟨false,480710469⟩,⟨false,481951746⟩⟩, ⟨⟨true,50195126⟩,⟨true,50038339⟩⟩,
        ⟨⟨false,5302577⟩,⟨false,5322539⟩⟩, ⟨⟨true,571295⟩,⟨true,568367⟩⟩,
        ⟨⟨false,61383⟩,⟨false,62236⟩⟩, ⟨⟨true,7054⟩,⟨true,6437⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6362129565584⟩,⟨false,6363720933741⟩⟩,
        ⟨⟨true,505972477519⟩,⟨true,505475001886⟩⟩,
        ⟨⟨false,48168868115⟩,⟨false,48241346946⟩⟩, ⟨⟨true,4738358061⟩,⟨true,4728675959⟩⟩,
        ⟨⟨false,483372259⟩,⟨false,484617963⟩⟩, ⟨⟨true,50481212⟩,⟨true,50323780⟩⟩,
        ⟨⟨false,5333511⟩,⟨false,5353550⟩⟩, ⟨⟨true,574684⟩,⟨true,571744⟩⟩,
        ⟨⟨false,61759⟩,⟨false,62603⟩⟩, ⟨⟨true,7093⟩,⟨true,6482⟩⟩,
        ⟨⟨false,524⟩,⟨false,1109⟩⟩, ⟨⟨true,387⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6385461252453⟩,⟨false,6387058086330⟩⟩, [
        ⟨⟨false,6361358020680⟩,⟨false,6362972923860⟩⟩,
        ⟨⟨true,502060527965⟩,⟨true,501561316216⟩⟩,
        ⟨⟨false,48031457870⟩,⟨false,48103999064⟩⟩, ⟨⟨true,4706232413⟩,⟨true,4696559908⟩⟩,
        ⟨⟨false,481181866⟩,⟨false,482424740⟩⟩, ⟨⟨true,50163188⟩,⟨true,50006221⟩⟩,
        ⟨⟨false,5304726⟩,⟨false,5324750⟩⟩, ⟨⟨true,571172⟩,⟨true,568192⟩⟩,
        ⟨⟨false,61369⟩,⟨false,62270⟩⟩, ⟨⟨true,7070⟩,⟨true,6405⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6385461252453⟩,⟨false,6387058086330⟩⟩,
        ⟨⟨true,504417387121⟩,⟨true,503918396124⟩⟩,
        ⟨⟨false,48272963426⟩,⟨false,48345627730⟩⟩, ⟨⟨true,4731359830⟩,⟨true,4721659844⟩⟩,
        ⟨⟨false,483844750⟩,⟨false,485092051⟩⟩, ⟨⟨true,50449198⟩,⟨true,50291587⟩⟩,
        ⟨⟨false,5335669⟩,⟨false,5355765⟩⟩, ⟨⟨true,574560⟩,⟨true,571569⟩⟩,
        ⟨⟨false,61745⟩,⟨false,62637⟩⟩, ⟨⟨true,7109⟩,⟨true,6450⟩⟩,
        ⟨⟨false,508⟩,⟨false,1141⟩⟩, ⟨⟨true,403⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6400818672915⟩,⟨false,6402419771028⟩⟩, [
        ⟨⟨false,6376663702578⟩,⟨false,6378282925439⟩⟩,
        ⟨⟨true,500805722332⟩,⟨true,500305418774⟩⟩,
        ⟨⟨false,48134624487⟩,⟨false,48207323225⟩⟩, ⟨⟨true,4697725773⟩,⟨true,4688034809⟩⟩,
        ⟨⟨false,481885299⟩,⟨false,483130160⟩⟩, ⟨⟨true,50104876⟩,⟨true,49947662⟩⟩,
        ⟨⟨false,5309555⟩,⟨false,5329645⟩⟩, ⟨⟨true,570791⟩,⟨true,567762⟩⟩,
        ⟨⟨false,61379⟩,⟨false,62328⟩⟩, ⟨⟨true,7086⟩,⟨true,6373⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6400818672915⟩,⟨false,6402419771028⟩⟩,
        ⟨⟨true,503158315319⟩,⟨true,502658234364⟩⟩,
        ⟨⟨false,48376482822⟩,⟨false,48449304754⟩⟩, ⟨⟨true,4722823931⟩,⟨true,4713105464⟩⟩,
        ⟨⟨false,484550615⟩,⟨false,485799908⟩⟩, ⟨⟨true,50390681⟩,⟨true,50232826⟩⟩,
        ⟨⟨false,5340512⟩,⟨false,5360677⟩⟩, ⟨⟨true,574179⟩,⟨true,571136⟩⟩,
        ⟨⟨false,61755⟩,⟨false,62695⟩⟩, ⟨⟨true,7125⟩,⟨true,6418⟩⟩,
        ⟨⟨false,492⟩,⟨false,1173⟩⟩, ⟨⟨true,419⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6410843409676⟩,⟨false,6412447729562⟩⟩, [
        ⟨⟨false,6386640872234⟩,⟨false,6388263355990⟩⟩,
        ⟨⟨true,499834159019⟩,⟨true,499333056892⟩⟩,
        ⟨⟨false,48229427365⟩,⟨false,48302255132⟩⟩, ⟨⟨true,4688456066⟩,⟨true,4678747371⟩⟩,
        ⟨⟨false,482793549⟩,⟨false,484040648⟩⟩, ⟨⟨true,50015722⟩,⟨true,49858199⟩⟩,
        ⟨⟨false,5318305⟩,⟨false,5338473⟩⟩, ⟨⟨true,569950⟩,⟨true,566868⟩⟩,
        ⟨⟨false,61440⟩,⟨false,62437⟩⟩, ⟨⟨true,7102⟩,⟨true,6341⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6410843409676⟩,⟨false,6412447729562⟩⟩,
        ⟨⟨true,502182100849⟩,⟨true,501681222707⟩⟩,
        ⟨⟨false,48471741417⟩,⟨false,48544692515⟩⟩, ⟨⟨true,4713509478⟩,⟨true,4703773245⟩⟩,
        ⟨⟨false,485463268⟩,⟨false,486714804⟩⟩, ⟨⟨true,50301095⟩,⟨true,50142927⟩⟩,
        ⟨⟨false,5349306⟩,⟨false,5369548⟩⟩, ⟨⟨true,573332⟩,⟨true,570239⟩⟩,
        ⟨⟨false,61816⟩,⟨false,62805⟩⟩, ⟨⟨true,7141⟩,⟨true,6386⟩⟩,
        ⟨⟨false,476⟩,⟨false,1205⟩⟩, ⟨⟨true,435⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6417332894869⟩,⟨false,6418939586082⟩⟩, [
        ⟨⟨false,6393089073558⟩,⟨false,6394713954558⟩⟩,
        ⟨⟨true,499106564367⟩,⟨true,498604880565⟩⟩,
        ⟨⟨false,48311653185⟩,⟨false,48384583756⟩⟩, ⟨⟨true,4679149408⟩,⟨true,4669424578⟩⟩,
        ⟨⟨false,483848537⟩,⟨false,485098000⟩⟩, ⟨⟨true,49895962⟩,⟨true,49738077⟩⟩,
        ⟨⟨false,5331903⟩,⟨false,5352160⟩⟩, ⟨⟨true,568424⟩,⟨true,565286⟩⟩,
        ⟨⟨false,61594⟩,⟨false,62639⟩⟩, ⟨⟨true,7106⟩,⟨true,6297⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6417332894869⟩,⟨false,6418939586082⟩⟩,
        ⟨⟨true,501449833398⟩,⟨true,500948374408⟩⟩,
        ⟨⟨false,48554496943⟩,⟨false,48627551022⟩⟩, ⟨⟨true,4704142682⟩,⟨true,4694390267⟩⟩,
        ⟨⟨false,486525096⟩,⟨false,487779002⟩⟩, ⟨⟨true,50180556⟩,⟨true,50022026⟩⟩,
        ⟨⟨false,5362993⟩,⟨false,5383322⟩⟩, ⟨⟨true,571795⟩,⟨true,568649⟩⟩,
        ⟨⟨false,61970⟩,⟨false,63007⟩⟩, ⟨⟨true,7145⟩,⟨true,6342⟩⟩,
        ⟨⟨false,460⟩,⟨false,1237⟩⟩, ⟨⟨true,451⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5114720686658⟩,⟨false,5120879947575⟩⟩, [
        ⟨⟨false,5084510476138⟩,⟨false,5090674694588⟩⟩,
        ⟨⟨true,553758108178⟩,⟨true,552662456726⟩⟩,
        ⟨⟨false,60152796121⟩,⟨false,60319012977⟩⟩, ⟨⟨true,6579183086⟩,⟨true,6555878754⟩⟩,
        ⟨⟨false,715448843⟩,⟨false,718566110⟩⟩, ⟨⟨true,78583462⟩,⟨true,78179217⟩⟩,
        ⟨⟨false,8553821⟩,⟨false,8605139⟩⟩, ⟨⟨true,943503⟩,⟨true,937066⟩⟩,
        ⟨⟨false,102767⟩,⟨false,103593⟩⟩, ⟨⟨true,11405⟩,⟨true,11268⟩⟩,
        ⟨⟨false,1215⟩,⟨false,1278⟩⟩, ⟨⟨true,168⟩,⟨true,111⟩⟩], [
        ⟨⟨false,5114720686658⟩,⟨false,5120879947575⟩⟩,
        ⟨⟨true,557052716419⟩,⟨true,555955004918⟩⟩,
        ⟨⟨false,60512117566⟩,⟨false,60678846815⟩⟩, ⟨⟨true,6618535349⟩,⟨true,6595143185⟩⟩,
        ⟨⟨false,719744927⟩,⟨false,722875327⟩⟩, ⟨⟨true,79055937⟩,⟨true,78649863⟩⟩,
        ⟨⟨false,8605447⟩,⟨false,8657005⟩⟩, ⟨⟨true,949206⟩,⟨true,942735⟩⟩,
        ⟨⟨false,103391⟩,⟨false,104223⟩⟩, ⟨⟨true,11475⟩,⟨true,11335⟩⟩,
        ⟨⟨false,1223⟩,⟨false,1285⟩⟩, ⟨⟨true,168⟩,⟨true,111⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8364577167622⟩,⟨false,8374166707261⟩⟩, [
        ⟨⟨false,8319773451960⟩,⟨false,8329374067870⟩⟩,
        ⟨⟨true,860765475140⟩,⟨true,859087351714⟩⟩,
        ⟨⟨false,89227648817⟩,⟨false,89473918258⟩⟩, ⟨⟨true,9352820253⟩,⟨true,9319512309⟩⟩,
        ⟨⟨false,978597885⟩,⟨false,982899410⟩⟩, ⟨⟨true,103818630⟩,⟨true,103278939⟩⟩,
        ⟨⟨false,10951917⟩,⟨false,11018382⟩⟩, ⟨⟨true,1174682⟩,⟨true,1166550⟩⟩,
        ⟨⟨false,124749⟩,⟨false,125789⟩⟩, ⟨⟨true,13559⟩,⟨true,13356⟩⟩,
        ⟨⟨false,1393⟩,⟨false,1510⟩⟩, ⟨⟨true,213⟩,⟨true,104⟩⟩], [
        ⟨⟨false,8364577167622⟩,⟨false,8374166707261⟩⟩,
        ⟨⟨true,865447858897⟩,⟨true,863767057297⟩⟩,
        ⟨⟨false,89719054295⟩,⟨false,89966011030⟩⟩, ⟨⟨true,9404799005⟩,⟨true,9371375300⟩⟩,
        ⟨⟨false,984097691⟩,⟨false,988416097⟩⟩, ⟨⟨true,104406767⟩,⟨true,103864785⟩⟩,
        ⟨⟨false,11014579⟩,⟨false,11081349⟩⟩, ⟨⟨true,1181451⟩,⟨true,1173281⟩⟩,
        ⟨⟨false,125476⟩,⟨false,126523⟩⟩, ⟨⟨true,13641⟩,⟨true,13434⟩⟩,
        ⟨⟨false,1402⟩,⟨false,1518⟩⟩, ⟨⟨true,213⟩,⟨true,104⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10412229828037⟩,⟨false,10423676343258⟩⟩, [
        ⟨⟨false,10360748829944⟩,⟨false,10372211192411⟩⟩,
        ⟨⟨true,1025677627106⟩,⟨true,1023695689176⟩⟩,
        ⟨⟨false,102536846932⟩,⟨false,102820351097⟩⟩,
        ⟨⟨true,10435635462⟩,⟨true,10398262363⟩⟩, ⟨⟨false,1066245218⟩,⟨false,1070963803⟩⟩,
        ⟨⟨true,110997924⟩,⟨true,110417032⟩⟩, ⟨⟨false,11534583⟩,⟨false,11605040⟩⟩,
        ⟨⟨true,1222744⟩,⟨true,1214206⟩⟩, ⟨⟨false,128634⟩,⟨false,129754⟩⟩,
        ⟨⟨true,13910⟩,⟨true,13654⟩⟩, ⟨⟨false,1394⟩,⟨false,1560⟩⟩, ⟨⟨true,245⟩,⟨true,88⟩⟩], [
        ⟨⟨false,10412229828037⟩,⟨false,10423676343258⟩⟩,
        ⟨⟨true,1030901366335⟩,⟨true,1028916611958⟩⟩,
        ⟨⟨false,103072226062⟩,⟨false,103356472207⟩⟩,
        ⟨⟨true,10491203569⟩,⟨true,10453706650⟩⟩, ⟨⟨false,1072037367⟩,⟨false,1076773786⟩⟩,
        ⟨⟨true,111610080⟩,⟨true,111026798⟩⟩, ⟨⟨false,11599205⟩,⟨false,11669976⟩⟩,
        ⟨⟨true,1229672⟩,⟨true,1221098⟩⟩, ⟨⟨false,129376⟩,⟨false,130505⟩⟩,
        ⟨⟨true,13992⟩,⟨true,13732⟩⟩, ⟨⟨false,1403⟩,⟨false,1568⟩⟩, ⟨⟨true,245⟩,⟨true,88⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11691605960067⟩,⟨false,11704022641219⟩⟩, [
        ⟨⟨false,11637282248294⟩,⟨false,11649717848546⟩⟩,
        ⟨⟨true,1110734027031⟩,⟨true,1108596148128⟩⟩,
        ⟨⟨false,108204478063⟩,⟨false,108504629899⟩⟩,
        ⟨⟨true,10816906649⟩,⟨true,10777990144⟩⟩, ⟨⟨false,1091777054⟩,⟨false,1096628900⟩⟩,
        ⟨⟨true,112731569⟩,⟨true,112139622⟩⟩, ⟨⟨false,11651175⟩,⟨false,11722553⟩⟩,
        ⟨⟨true,1230752⟩,⟨true,1222106⟩⟩, ⟨⟨false,129148⟩,⟨false,130324⟩⟩,
        ⟨⟨true,13971⟩,⟨true,13666⟩⟩, ⟨⟨false,1378⟩,⟨false,1592⟩⟩, ⟨⟨true,277⟩,⟨true,72⟩⟩], [
        ⟨⟨false,11691605960067⟩,⟨false,11704022641219⟩⟩,
        ⟨⟨true,1116148236405⟩,⟨true,1114007531963⟩⟩,
        ⟨⟨false,108752663345⟩,⟨false,109053572543⟩⟩,
        ⟨⟨true,10873340831⟩,⟨true,10834298455⟩⟩, ⟨⟨false,1097627687⟩,⟨false,1102497586⟩⟩,
        ⟨⟨true,113347717⟩,⟨true,112753358⟩⟩, ⟨⟨false,11716069⟩,⟨false,11787762⟩⟩,
        ⟨⟨true,1237698⟩,⟨true,1229016⟩⟩, ⟨⟨false,129894⟩,⟨false,131076⟩⟩,
        ⟨⟨true,14053⟩,⟨true,13744⟩⟩, ⟨⟨false,1387⟩,⟨false,1600⟩⟩, ⟨⟨true,277⟩,⟨true,72⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12484271620291⟩,⟨false,12497171678253⟩⟩, [
        ⟨⟨false,12428855971143⟩,⟨false,12441776653006⟩⟩,
        ⟨⟨true,1152200230747⟩,⟨true,1149983471290⟩⟩,
        ⟨⟨false,110381585728⟩,⟨false,110688789217⟩⟩,
        ⟨⟨true,10932636445⟩,⟨true,10893188565⟩⟩, ⟨⟨false,1097907185⟩,⟨false,1102796004⟩⟩,
        ⟨⟨true,113062019⟩,⟨true,112467583⟩⟩, ⟨⟨false,11668797⟩,⟨false,11740367⟩⟩,
        ⟨⟨true,1231737⟩,⟨true,1223037⟩⟩, ⟨⟨false,129176⟩,⟨false,130401⟩⟩,
        ⟨⟨true,14003⟩,⟨true,13650⟩⟩, ⟨⟨false,1362⟩,⟨false,1624⟩⟩, ⟨⟨true,309⟩,⟨true,56⟩⟩], [
        ⟨⟨false,12484271620291⟩,⟨false,12497171678253⟩⟩,
        ⟨⟨true,1157672207997⟩,⟨true,1155452633460⟩⟩,
        ⟨⟨false,110932845622⟩,⟨false,111240810279⟩⟩,
        ⟨⟨true,10989235571⟩,⟨true,10949661374⟩⟩, ⟨⟨false,1103766662⟩,⟨false,1108673579⟩⟩,
        ⟨⟨true,113678646⟩,⟨true,113081797⟩⟩, ⟨⟨false,11733718⟩,⟨false,11805602⟩⟩,
        ⟨⟨true,1238687⟩,⟨true,1229949⟩⟩, ⟨⟨false,129922⟩,⟨false,131153⟩⟩,
        ⟨⟨true,14085⟩,⟨true,13728⟩⟩, ⟨⟨false,1371⟩,⟨false,1632⟩⟩, ⟨⟨true,309⟩,⟨true,56⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12971274678639⟩,⟨false,12984399430085⟩⟩, [
        ⟨⟨false,12915502698924⟩,⟨false,12928648885184⟩⟩,
        ⟨⟨true,1170723066427⟩,⟨true,1168466728624⟩⟩,
        ⟨⟨false,111091784527⟩,⟨false,111401748024⟩⟩,
        ⟨⟨true,10960383791⟩,⟨true,10920778658⟩⟩, ⟨⟨false,1098990081⟩,⟨false,1103887145⟩⟩,
        ⟨⟨true,113105354⟩,⟨true,112510477⟩⟩, ⟨⟨false,11670489⟩,⟨false,11742126⟩⟩,
        ⟨⟨true,1231831⟩,⟨true,1223082⟩⟩, ⟨⟨false,129160⟩,⟨false,130433⟩⟩,
        ⟨⟨true,14035⟩,⟨true,13634⟩⟩, ⟨⟨false,1346⟩,⟨false,1656⟩⟩, ⟨⟨true,341⟩,⟨true,40⟩⟩], [
        ⟨⟨false,12971274678639⟩,⟨false,12984399430085⟩⟩,
        ⟨⟨true,1176208880369⟩,⟨true,1173949733523⟩⟩,
        ⟨⟨false,111643587746⟩,⟨false,111954313200⟩⟩,
        ⟨⟨true,11017004521⟩,⟨true,10977272995⟩⟩, ⟨⟨false,1104850419⟩,⟨false,1109765583⟩⟩,
        ⟨⟨true,113722018⟩,⟨true,113124725⟩⟩, ⟨⟨false,11735413⟩,⟨false,11807361⟩⟩,
        ⟨⟨true,1238781⟩,⟨true,1229995⟩⟩, ⟨⟨false,129906⟩,⟨false,131185⟩⟩,
        ⟨⟨true,14117⟩,⟨true,13712⟩⟩, ⟨⟨false,1355⟩,⟨false,1664⟩⟩, ⟨⟨true,341⟩,⟨true,40⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13267978525079⟩,⟨false,13281196149781⟩⟩, [
        ⟨⟨false,13212121041033⟩,⟨false,13225360407664⟩⟩,
        ⟨⟨true,1177742278420⟩,⟨true,1175466000773⟩⟩,
        ⟨⟨false,111261990419⟩,⟨false,111572890787⟩⟩,
        ⟨⟨true,10964669708⟩,⟨true,10925029347⟩⟩, ⟨⟨false,1099098687⟩,⟨false,1103997003⟩⟩,
        ⟨⟨true,113108243⟩,⟨true,112513288⟩⟩, ⟨⟨false,11670542⟩,⟨false,11742228⟩⟩,
        ⟨⟨true,1231863⟩,⟨true,1223066⟩⟩, ⟨⟨false,129144⟩,⟨false,130465⟩⟩,
        ⟨⟨true,14067⟩,⟨true,13618⟩⟩, ⟨⟨false,1330⟩,⟨false,1688⟩⟩, ⟨⟨true,373⟩,⟨true,24⟩⟩], [
        ⟨⟨false,13267978525079⟩,⟨false,13281196149781⟩⟩,
        ⟨⟨true,1183230226139⟩,⟨true,1180951140889⟩⟩,
        ⟨⟨false,111813848202⟩,⟨false,112125510651⟩⟩,
        ⟨⟨true,11021291871⟩,⟨true,10981525104⟩⟩, ⟨⟨false,1104959063⟩,⟨false,1109875478⟩⟩,
        ⟨⟨true,113724910⟩,⟨true,113127538⟩⟩, ⟨⟨false,11735466⟩,⟨false,11807463⟩⟩,
        ⟨⟨true,1238813⟩,⟨true,1229979⟩⟩, ⟨⟨false,129890⟩,⟨false,131217⟩⟩,
        ⟨⟨true,14149⟩,⟨true,13696⟩⟩, ⟨⟨false,1339⟩,⟨false,1696⟩⟩, ⟨⟨true,373⟩,⟨true,24⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13447230730187⟩,⟨false,13460477881608⟩⟩, [
        ⟨⟨false,13391364144135⟩,⟨false,13404633100845⟩⟩,
        ⟨⟨true,1179389653292⟩,⟨true,1177103093563⟩⟩,
        ⟨⟨false,111280023401⟩,⟨false,111591137745⟩⟩,
        ⟨⟨true,10964892251⟩,⟨true,10925247992⟩⟩, ⟨⟨false,1099101471⟩,⟨false,1103999892⟩⟩,
        ⟨⟨true,113108309⟩,⟨true,112513304⟩⟩, ⟨⟨false,11670526⟩,⟨false,11742260⟩⟩,
        ⟨⟨true,1231895⟩,⟨true,1223050⟩⟩, ⟨⟨false,129128⟩,⟨false,130497⟩⟩,
        ⟨⟨true,14099⟩,⟨true,13602⟩⟩, ⟨⟨false,1314⟩,⟨false,1720⟩⟩, ⟨⟨true,405⟩,⟨true,8⟩⟩], [
        ⟨⟨false,13447230730187⟩,⟨false,13460477881608⟩⟩,
        ⟨⟨true,1184877711314⟩,⟨true,1182588343976⟩⟩,
        ⟨⟨false,111831882600⟩,⟨false,112143759033⟩⟩,
        ⟨⟨true,11021514435⟩,⟨true,10981743769⟩⟩, ⟨⟨false,1104961847⟩,⟨false,1109878367⟩⟩,
        ⟨⟨true,113724976⟩,⟨true,113127554⟩⟩, ⟨⟨false,11735450⟩,⟨false,11807495⟩⟩,
        ⟨⟨true,1238845⟩,⟨true,1229963⟩⟩, ⟨⟨false,129874⟩,⟨false,131249⟩⟩,
        ⟨⟨true,14181⟩,⟨true,13680⟩⟩, ⟨⟨false,1323⟩,⟨false,1728⟩⟩, ⟨⟨true,405⟩,⟨true,8⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13554611253242⟩,⟨false,13567875092641⟩⟩, [
        ⟨⟨false,13498742161406⟩,⟨false,13512027831910⟩⟩,
        ⟨⟨true,1178814533617⟩,⟨true,1176522008753⟩⟩,
        ⟨⟨false,111284973108⟩,⟨false,111596159330⟩⟩,
        ⟨⟨true,10964844328⟩,⟨true,10925199046⟩⟩, ⟨⟨false,1099101951⟩,⟨false,1104000429⟩⟩,
        ⟨⟨true,113108324⟩,⟨true,112513271⟩⟩, ⟨⟨false,11670510⟩,⟨false,11742292⟩⟩,
        ⟨⟨true,1231912⟩,⟨true,1223019⟩⟩, ⟨⟨false,129112⟩,⟨false,130529⟩⟩,
        ⟨⟨true,14116⟩,⟨true,13571⟩⟩, ⟨⟨false,1298⟩,⟨false,1752⟩⟩, ⟨⟨true,422⟩,⟨false,23⟩⟩], [
        ⟨⟨false,13554611253242⟩,⟨false,13567875092641⟩⟩,
        ⟨⟨true,1184302567314⟩,⟨true,1182007235056⟩⟩,
        ⟨⟨false,111836832558⟩,⟨false,112148780874⟩⟩,
        ⟨⟨true,11021466510⟩,⟨true,10981694821⟩⟩, ⟨⟨false,1104962328⟩,⟨false,1109878904⟩⟩,
        ⟨⟨true,113724991⟩,⟨true,113127521⟩⟩, ⟨⟨false,11735434⟩,⟨false,11807527⟩⟩,
        ⟨⟨true,1238862⟩,⟨true,1229932⟩⟩, ⟨⟨false,129858⟩,⟨false,131281⟩⟩,
        ⟨⟨true,14198⟩,⟨true,13649⟩⟩, ⟨⟨false,1307⟩,⟨false,1760⟩⟩, ⟨⟨true,422⟩,⟨false,23⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13618393527697⟩,⟨false,13631677370863⟩⟩, [
        ⟨⟨false,13562511073822⟩,⟨false,13575816815879⟩⟩,
        ⟨⟨true,1177540519969⟩,⟨true,1175244001989⟩⟩,
        ⟨⟨false,111311551690⟩,⟨false,111622886842⟩⟩,
        ⟨⟨true,10964267640⟩,⟨true,10924617543⟩⟩, ⟨⟨false,1099114887⟩,⟨false,1104013542⟩⟩,
        ⟨⟨true,113108048⟩,⟨true,112512943⟩⟩, ⟨⟨false,11670496⟩,⟨false,11742326⟩⟩,
        ⟨⟨true,1231928⟩,⟨true,1222987⟩⟩, ⟨⟨false,129096⟩,⟨false,130561⟩⟩,
        ⟨⟨true,14132⟩,⟨true,13539⟩⟩, ⟨⟨false,1282⟩,⟨false,1784⟩⟩, ⟨⟨true,438⟩,⟨false,55⟩⟩], [
        ⟨⟨false,13618393527697⟩,⟨false,13631677370863⟩⟩,
        ⟨⟨true,1183028263697⟩,⟨true,1180728939098⟩⟩,
        ⟨⟨false,111863417657⟩,⟨false,112175514896⟩⟩,
        ⟨⟨true,11020889666⟩,⟨true,10981113167⟩⟩, ⟨⟨false,1104975266⟩,⟨false,1109892021⟩⟩,
        ⟨⟨true,113724715⟩,⟨true,113127193⟩⟩, ⟨⟨false,11735420⟩,⟨false,11807561⟩⟩,
        ⟨⟨true,1238878⟩,⟨true,1229900⟩⟩, ⟨⟨false,129842⟩,⟨false,131313⟩⟩,
        ⟨⟨true,14214⟩,⟨true,13617⟩⟩, ⟨⟨false,1291⟩,⟨false,1792⟩⟩, ⟨⟨true,438⟩,⟨false,55⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13655961986282⟩,⟨false,13669263723148⟩⟩, [
        ⟨⟨false,13600056535537⟩,⟨false,13613380240884⟩⟩,
        ⟨⟨true,1176238463523⟩,⟨true,1173939155602⟩⟩,
        ⟨⟨false,111357373134⟩,⟨false,111668884030⟩⟩,
        ⟨⟨true,10962631702⟩,⟨true,10922972714⟩⟩, ⟨⟨false,1099174087⟩,⟨false,1104073198⟩⟩,
        ⟨⟨true,113105901⟩,⟨true,112510729⟩⟩, ⟨⟨false,11670553⟩,⟨false,11742431⟩⟩,
        ⟨⟨true,1231944⟩,⟨true,1222955⟩⟩, ⟨⟨false,129080⟩,⟨false,130593⟩⟩,
        ⟨⟨true,14148⟩,⟨true,13507⟩⟩, ⟨⟨false,1266⟩,⟨false,1816⟩⟩, ⟨⟨true,454⟩,⟨false,87⟩⟩], [
        ⟨⟨false,13655961986282⟩,⟨false,13669263723148⟩⟩,
        ⟨⟨true,1181725386272⟩,⟨true,1179423272765⟩⟩,
        ⟨⟨false,111909268824⟩,⟨false,112221541813⟩⟩,
        ⟨⟨true,11019252638⟩,⟨true,10979467245⟩⟩, ⟨⟨false,1105034505⟩,⟨false,1109951719⟩⟩,
        ⟨⟨true,113722565⟩,⟨true,113124978⟩⟩, ⟨⟨false,11735477⟩,⟨false,11807666⟩⟩,
        ⟨⟨true,1238894⟩,⟨true,1229868⟩⟩, ⟨⟨false,129826⟩,⟨false,131345⟩⟩,
        ⟨⟨true,14230⟩,⟨true,13585⟩⟩, ⟨⟨false,1275⟩,⟨false,1824⟩⟩, ⟨⟨true,454⟩,⟨false,87⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13677904967816⟩,⟨false,13691220823280⟩⟩, [
        ⟨⟨false,13621972430658⟩,⟨false,13635310309216⟩⟩,
        ⟨⟨true,1175154546395⟩,⟨true,1172853246914⟩⟩,
        ⟨⟨false,111411372113⟩,⟨false,111723052835⟩⟩,
        ⟨⟨true,10959921842⟩,⟨true,10920250934⟩⟩, ⟨⟨false,1099311039⟩,⟨false,1104210958⟩⟩,
        ⟨⟨true,113098954⟩,⟨true,112503684⟩⟩, ⟨⟨false,11670886⟩,⟨false,11742815⟩⟩,
        ⟨⟨true,1231950⟩,⟨true,1222913⟩⟩, ⟨⟨false,129064⟩,⟨false,130625⟩⟩,
        ⟨⟨true,14164⟩,⟨true,13475⟩⟩, ⟨⟨false,1250⟩,⟨false,1848⟩⟩, ⟨⟨true,470⟩,⟨false,119⟩⟩], [
        ⟨⟨false,13677904967816⟩,⟨false,13691220823280⟩⟩,
        ⟨⟨true,1180640109910⟩,⟨true,1178336005747⟩⟩,
        ⟨⟨false,111963336508⟩,⟨false,112275779361⟩⟩,
        ⟨⟨true,11016539278⟩,⟨true,10976741964⟩⟩, ⟨⟨false,1105171636⟩,⟨false,1110089659⟩⟩,
        ⟨⟨true,113715606⟩,⟨true,113117926⟩⟩, ⟨⟨false,11735811⟩,⟨false,11808052⟩⟩,
        ⟨⟨true,1238900⟩,⟨true,1229826⟩⟩, ⟨⟨false,129810⟩,⟨false,131377⟩⟩,
        ⟨⟨true,14246⟩,⟨true,13553⟩⟩, ⟨⟨false,1259⟩,⟨false,1856⟩⟩, ⟨⟨true,470⟩,⟨false,119⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13690614125970⟩,⟨false,13703940339478⟩⟩, [
        ⟨⟨false,13634655162916⟩,⟨false,13648003435739⟩⟩,
        ⟨⟨true,1174338883587⟩,⟨true,1172036135413⟩⟩,
        ⟨⟨false,111464057250⟩,⟨false,111775887213⟩⟩,
        ⟨⟨true,10956503882⟩,⟨true,10916819693⟩⟩, ⟨⟨false,1099533736⟩,⟨false,1104434779⟩⟩,
        ⟨⟨true,113084402⟩,⟨true,112488999⟩⟩, ⟨⟨false,11671820⟩,⟨false,11743802⟩⟩,
        ⟨⟨true,1231910⟩,⟨true,1222825⟩⟩, ⟨⟨false,129048⟩,⟨false,130657⟩⟩,
        ⟨⟨true,14180⟩,⟨true,13443⟩⟩, ⟨⟨false,1234⟩,⟨false,1880⟩⟩, ⟨⟨true,486⟩,⟨false,151⟩⟩], [
        ⟨⟨false,13690614125970⟩,⟨false,13703940339478⟩⟩,
        ⟨⟨true,1179822732675⟩,⟨true,1177517180422⟩⟩,
        ⟨⟨false,112016133351⟩,⟨false,112328725528⟩⟩,
        ⟨⟨true,11013114009⟩,⟨true,10973303400⟩⟩, ⟨⟨false,1105394811⟩,⟨false,1110313960⟩⟩,
        ⟨⟨true,113701024⟩,⟨true,113103212⟩⟩, ⟨⟨false,11736746⟩,⟨false,11809043⟩⟩,
        ⟨⟨true,1238860⟩,⟨true,1229737⟩⟩, ⟨⟨false,129794⟩,⟨false,131409⟩⟩,
        ⟨⟨true,14262⟩,⟨true,13521⟩⟩, ⟨⟨false,1243⟩,⟨false,1888⟩⟩, ⟨⟨true,486⟩,⟨false,151⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13697913520108⟩,⟨false,13711246967705⟩⟩, [
        ⟨⟨false,13641931567076⟩,⟨false,13655287094462⟩⟩,
        ⟨⟨true,1173762276630⟩,⟨true,1171458478022⟩⟩,
        ⟨⟨false,111509881721⟩,⟨false,111821835308⟩⟩,
        ⟨⟨true,10952851525⟩,⟨true,10913154117⟩⟩, ⟨⟨false,1099825680⟩,⟨false,1104728068⟩⟩,
        ⟨⟨true,113061021⟩,⟨true,112465445⟩⟩, ⟨⟨false,11673678⟩,⟨false,11745718⟩⟩,
        ⟨⟨true,1231783⟩,⟨true,1222647⟩⟩, ⟨⟨false,129035⟩,⟨false,130692⟩⟩,
        ⟨⟨true,14196⟩,⟨true,13411⟩⟩, ⟨⟨false,1218⟩,⟨false,1912⟩⟩, ⟨⟨true,502⟩,⟨false,183⟩⟩], [
        ⟨⟨false,13697913520108⟩,⟨false,13711246967705⟩⟩,
        ⟨⟨true,1179244293274⟩,⟨true,1176937690636⟩⟩,
        ⟨⟨false,112062104302⟩,⟨false,112374820236⟩⟩,
        ⟨⟨true,11009449908⟩,⟨true,10969626063⟩⟩, ⟨⟨false,1105687700⟩,⟨false,1110608196⟩⟩,
        ⟨⟨true,113677566⟩,⟨true,113079579⟩⟩, ⟨⟨false,11738610⟩,⟨false,11810967⟩⟩,
        ⟨⟨true,1238731⟩,⟨true,1229559⟩⟩, ⟨⟨false,129781⟩,⟨false,131444⟩⟩,
        ⟨⟨true,14278⟩,⟨true,13489⟩⟩, ⟨⟨false,1227⟩,⟨false,1920⟩⟩, ⟨⟨true,502⟩,⟨false,183⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13702070766141⟩,⟨false,13715409084219⟩⟩, [
        ⟨⟨false,13646070322076⟩,⟨false,13659430729282⟩⟩,
        ⟨⟨true,1173372201577⟩,⟨true,1171067655461⟩⟩,
        ⟨⟨false,111546722281⟩,⟨false,111858774332⟩⟩,
        ⟨⟨true,10949364976⟩,⟨true,10909655374⟩⟩, ⟨⟨false,1100156321⟩,⟨false,1105060162⟩⟩,
        ⟨⟨true,113029619⟩,⟨true,112433839⟩⟩, ⟨⟨false,11676646⟩,⟨false,11748751⟩⟩,
        ⟨⟨true,1231521⟩,⟨true,1222336⟩⟩, ⟨⟨false,129039⟩,⟨false,130744⟩⟩,
        ⟨⟨true,14212⟩,⟨true,13379⟩⟩, ⟨⟨false,1202⟩,⟨false,1944⟩⟩, ⟨⟨true,518⟩,⟨false,215⟩⟩], [
        ⟨⟨false,13702070766141⟩,⟨false,13715409084219⟩⟩,
        ⟨⟨true,1178852468186⟩,⟨true,1176545117582⟩⟩,
        ⟨⟨false,112099110833⟩,⟨false,112411925409⟩⟩,
        ⟨⟨true,11005947585⟩,⟨true,10966111519⟩⟩, ⟨⟨false,1106019845⟩,⟨false,1110941795⟩⟩,
        ⟨⟨true,113646019⟩,⟨true,113047830⟩⟩, ⟨⟨false,11741594⟩,⟨false,11814015⟩⟩,
        ⟨⟨true,1238468⟩,⟨true,1229246⟩⟩, ⟨⟨false,129785⟩,⟨false,131496⟩⟩,
        ⟨⟨true,14294⟩,⟨true,13457⟩⟩, ⟨⟨false,1211⟩,⟨false,1952⟩⟩, ⟨⟨true,518⟩,⟨false,215⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13704418633310⟩,⟨false,13717760136363⟩⟩, [
        ⟨⟨false,13648404156795⟩,⟨false,13661767751393⟩⟩,
        ⟨⟨true,1173117043205⟩,⟨true,1170811976442⟩⟩,
        ⟨⟨false,111574662182⟩,⟨false,111886790467⟩⟩,
        ⟨⟨true,10946300822⟩,⟨true,10906580615⟩⟩, ⟨⟨false,1100492874⟩,⟨false,1105398162⟩⟩,
        ⟨⟨true,112992614⟩,⟨true,112396607⟩⟩, ⟨⟨false,11680702⟩,⟨false,11752878⟩⟩,
        ⟨⟨true,1231094⟩,⟨true,1221859⟩⟩, ⟨⟨false,129064⟩,⟨false,130817⟩⟩,
        ⟨⟨true,14228⟩,⟨true,13347⟩⟩, ⟨⟨false,1186⟩,⟨false,1976⟩⟩, ⟨⟨true,534⟩,⟨false,247⟩⟩], [
        ⟨⟨false,13704418633310⟩,⟨false,13717760136363⟩⟩,
        ⟨⟨true,1178595770840⟩,⟨true,1176287898788⟩⟩,
        ⟨⟨false,112127219778⟩,⟨false,112440110799⟩⟩,
        ⟨⟨true,11002864835⟩,⟨true,10963018124⟩⟩, ⟨⟨false,1106358448⟩,⟨false,1111281850⟩⟩,
        ⟨⟨true,113608789⟩,⟨true,113010370⟩⟩, ⟨⟨false,11745675⟩,⟨false,11818168⟩⟩,
        ⟨⟨true,1238039⟩,⟨true,1228766⟩⟩, ⟨⟨false,129810⟩,⟨false,131569⟩⟩,
        ⟨⟨true,14310⟩,⟨true,13425⟩⟩, ⟨⟨false,1195⟩,⟨false,1984⟩⟩, ⟨⟨true,534⟩,⟨false,247⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,608658222519⟩,⟨false,618475290624⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,608658222519⟩,⟨false,618475290624⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z87B0
