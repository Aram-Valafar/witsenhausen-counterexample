import Discharge.CalEarly.P3Z110D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z110B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z110D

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

private def midA : Iv := ⟨⟨false,22782780579241⟩,⟨false,22784820917748⟩⟩
private def halfA : Iv := ⟨⟨false,4018136735856⟩,⟨false,4018200242660⟩⟩
private def midB : Iv := ⟨⟨false,30786486271756⟩,⟨false,30787538194412⟩⟩
private def halfB : Iv := ⟨⟨false,3984517034004⟩,⟨false,3985568956660⟩⟩
private def midDiff : Iv := ⟨⟨true,8003705692518⟩,⟨true,8002717276662⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143240494127⟩,⟨true,4143180552667⟩⟩,
    ⟨⟨false,132092587537⟩,⟨false,132093520439⟩⟩, ⟨⟨false,1184111413⟩,⟨false,1184202398⟩⟩,
    ⟨⟨true,13608895⟩,⟨true,13608755⟩⟩, ⟨⟨true,1052030⟩,⟨true,1051937⟩⟩,
    ⟨⟨false,10858⟩,⟨false,10862⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143184095875⟩,⟨false,4143236986597⟩⟩,
    ⟨⟨false,126352547168⟩,⟨false,126388594858⟩⟩, ⟨⟨false,1355208579⟩,⟨false,1355884837⟩⟩,
    ⟨⟨true,10621052⟩,⟨true,10607893⟩⟩, ⟨⟨true,1125483⟩,⟨true,1124164⟩⟩,
    ⟨⟨false,3475⟩,⟨false,3499⟩⟩, ⟨⟨false,1586⟩,⟨false,1595⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1866526179648⟩,⟨false,1867142994882⟩⟩, [
        ⟨⟨false,1854801399842⟩,⟨false,1855425132381⟩⟩,
        ⟨⟨true,208155118209⟩,⟨true,207976779235⟩⟩,
        ⟨⟨false,23352276871⟩,⟨false,23384708665⟩⟩, ⟨⟨true,2630710901⟩,⟨true,2625642549⟩⟩,
        ⟨⟨false,295616093⟩,⟨false,296349878⟩⟩, ⟨⟨true,33428765⟩,⟨true,33327269⟩⟩,
        ⟨⟨false,3762198⟩,⟨false,3775839⟩⟩, ⟨⟨true,427061⟩,⟨true,425240⟩⟩,
        ⟨⟨false,48113⟩,⟨false,48378⟩⟩, ⟨⟨true,5507⟩,⟨true,5431⟩⟩,
        ⟨⟨false,595⟩,⟨false,649⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1866526179648⟩,⟨false,1867142994882⟩⟩,
        ⟨⟨true,209473355520⟩,⟨true,209295079899⟩⟩,
        ⟨⟨false,23500703005⟩,⟨false,23533209594⟩⟩, ⟨⟨true,2647462199⟩,⟨true,2642376002⟩⟩,
        ⟨⟨false,297505094⟩,⟨false,298241978⟩⟩, ⟨⟨true,33642760⟩,⟨true,33540790⟩⟩,
        ⟨⟨false,3786361⟩,⟨false,3800078⟩⟩, ⟨⟨true,429808⟩,⟨true,427978⟩⟩,
        ⟨⟨false,48424⟩,⟨false,48690⟩⟩, ⟨⟨true,5541⟩,⟨true,5465⟩⟩,
        ⟨⟨false,600⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3221945612548⟩,⟨false,3222958677284⟩⟩, [
        ⟨⟨false,3203760828472⟩,⟨false,3204785710744⟩⟩,
        ⟨⟨true,339936410289⟩,⟨true,339640143494⟩⟩,
        ⟨⟨false,36226651077⟩,⟨false,36278486430⟩⟩, ⟨⟨true,3894571082⟩,⟨true,3886813985⟩⟩,
        ⟨⟨false,419381423⟩,⟨false,420458089⟩⟩, ⟨⟨true,45637586⟩,⟨true,45494421⟩⟩,
        ⟨⟨false,4960393⟩,⟨false,4978960⟩⟩, ⟨⟨true,545843⟩,⟨true,543423⟩⟩,
        ⟨⟨false,59774⟩,⟨false,60142⟩⟩, ⟨⟨true,6694⟩,⟨true,6563⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3221945612548⟩,⟨false,3222958677284⟩⟩,
        ⟨⟨true,341887389166⟩,⟨true,341591269748⟩⟩,
        ⟨⟨false,36437180160⟩,⟨false,36489121740⟩⟩, ⟨⟨true,3917434739⟩,⟨true,3909652723⟩⟩,
        ⟨⟨false,421871671⟩,⟨false,422952535⟩⟩, ⟨⟨true,45911042⟩,⟨true,45767253⟩⟩,
        ⟨⟨false,4990417⟩,⟨false,5009081⟩⟩, ⟨⟨true,549171⟩,⟨true,546739⟩⟩,
        ⟨⟨false,60142⟩,⟨false,60513⟩⟩, ⟨⟨true,6733⟩,⟨true,6602⟩⟩,
        ⟨⟨false,691⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4198037515174⟩,⟨false,4199298775398⟩⟩, [
        ⟨⟨false,4176482619329⟩,⟨false,4177758975625⟩⟩,
        ⟨⟨true,420757904075⟩,⟨true,420383988723⟩⟩,
        ⟨⟨false,42946189373⟩,⟨false,43009331218⟩⟩, ⟨⟨true,4456542174⟩,⟨true,4447427464⟩⟩,
        ⟨⟨false,466269616⟩,⟨false,467495359⟩⟩, ⟨⟨true,49584291⟩,⟨true,49425544⟩⟩,
        ⟨⟨false,5290750⟩,⟨false,5310919⟩⟩, ⟨⟨true,573845⟩,⟨true,571235⟩⟩,
        ⟨⟨false,62099⟩,⟨false,62532⟩⟩, ⟨⟨true,6920⟩,⟨true,6738⟩⟩,
        ⟨⟨false,677⟩,⟨false,831⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4198037515174⟩,⟨false,4199298775398⟩⟩,
        ⟨⟨true,422989989323⟩,⟨true,422616286452⟩⟩,
        ⟨⟨false,43180235042⟩,⟨false,43243495517⟩⟩, ⟨⟨true,4481380065⟩,⟨true,4472237862⟩⟩,
        ⟨⟨false,468925563⟩,⟨false,470155856⟩⟩, ⟨⟨true,49871746⟩,⟨true,49712337⟩⟩,
        ⟨⟨false,5321954⟩,⟨false,5342223⟩⟩, ⟨⟨true,577271⟩,⟨true,574651⟩⟩,
        ⟨⟨false,62477⟩,⟨false,62909⟩⟩, ⟨⟨true,6959⟩,⟨true,6778⟩⟩,
        ⟨⟨false,684⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4895121477648⟩,⟨false,4896533483776⟩⟩, [
        ⟨⟨false,4871931703965⟩,⟨false,4873360869984⟩⟩,
        ⟨⟨true,468337804023⟩,⟨true,467912845440⟩⟩,
        ⟨⟨false,46206807148⟩,⟨false,46276318702⟩⟩, ⟨⟨true,4681707579⟩,⟨true,4671950987⟩⟩,
        ⟨⟨false,481786535⟩,⟨false,483071119⟩⟩, ⟨⟨true,50665605⟩,⟨true,50501718⟩⟩,
        ⟨⟨false,5365631⟩,⟨false,5386262⟩⟩, ⟨⟨true,579132⟩,⟨true,576443⟩⟩,
        ⟨⟨false,62442⟩,⟨false,62926⟩⟩, ⟨⟨true,6969⟩,⟨true,6739⟩⟩,
        ⟨⟨false,661⟩,⟨false,863⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4895121477648⟩,⟨false,4896533483776⟩⟩,
        ⟨⟨true,470682426558⟩,⟨true,470257720073⟩⟩,
        ⟨⟨false,46448633101⟩,⟨false,46518267827⟩⟩, ⟨⟨true,4707085913⟩,⟨true,4697300997⟩⟩,
        ⟨⟨false,484480034⟩,⟨false,485769264⟩⟩, ⟨⟨true,50955691⟩,⟨true,50791135⟩⟩,
        ⟨⟨false,5397019⟩,⟨false,5417749⟩⟩, ⟨⟨true,582571⟩,⟨true,579872⟩⟩,
        ⟨⟨false,62821⟩,⟨false,63304⟩⟩, ⟨⟨true,7008⟩,⟨true,6779⟩⟩,
        ⟨⟨false,668⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5388814342855⟩,⟨false,5390314362943⟩⟩, [
        ⟨⟨false,5364909805141⟩,⟨false,5366428189774⟩⟩,
        ⟨⟨true,494798742841⟩,⟨true,494340215612⟩⟩,
        ⟨⟨false,47632362608⟩,⟨false,47705292788⟩⟩, ⟨⟨true,4759347906⟩,⟨true,4749315487⟩⟩,
        ⟨⟨false,486009656⟩,⟨false,487314417⟩⟩, ⟨⟨true,50898839⟩,⟨true,50733524⟩⟩,
        ⟨⟨false,5378408⟩,⟨false,5399167⟩⟩, ⟨⟨true,579869⟩,⟨true,577128⟩⟩,
        ⟨⟨false,62457⟩,⟨false,62989⟩⟩, ⟨⟨true,7001⟩,⟨true,6723⟩⟩,
        ⟨⟨false,645⟩,⟨false,895⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5388814342855⟩,⟨false,5390314362943⟩⟩,
        ⟨⟨true,497182135817⟩,⟨true,496723880291⟩⟩,
        ⟨⟨false,47876306015⟩,⟨false,47949360870⟩⟩, ⟨⟨true,4784842702⟩,⟨true,4774781733⟩⟩,
        ⟨⟨false,488709571⟩,⟨false,490018997⟩⟩, ⟨⟨true,51189284⟩,⟨true,51023297⟩⟩,
        ⟨⟨false,5409817⟩,⟨false,5430673⟩⟩, ⟨⟨true,583311⟩,⟨true,580558⟩⟩,
        ⟨⟨false,62836⟩,⟨false,63368⟩⟩, ⟨⟨true,7040⟩,⟨true,6763⟩⟩,
        ⟨⟨false,652⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5735555974344⟩,⟨false,5737104659133⟩⟩, [
        ⟨⟨false,5711386609172⟩,⟨false,5712954289975⟩⟩,
        ⟨⟨true,508265329814⟩,⟨true,507784655551⟩⟩,
        ⟨⟨false,48160325831⟩,⟨false,48234954196⟩⟩, ⟨⟨true,4780419875⟩,⟨true,4770285719⟩⟩,
        ⟨⟨false,486851504⟩,⟨false,488161813⟩⟩, ⟨⟨true,50933273⟩,⟨true,50767645⟩⟩,
        ⟨⟨false,5379783⟩,⟨false,5400601⟩⟩, ⟨⟨true,579953⟩,⟨true,577162⟩⟩,
        ⟨⟨false,62441⟩,⟨false,63021⟩⟩, ⟨⟨true,7033⟩,⟨true,6707⟩⟩,
        ⟨⟨false,629⟩,⟨false,927⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5735555974344⟩,⟨false,5737104659133⟩⟩,
        ⟨⟨true,510659233866⟩,⟨true,510178838777⟩⟩,
        ⟨⟨false,48404691504⟩,⟨false,48479444980⟩⟩, ⟨⟨true,4805931838⟩,⟨true,4795769086⟩⟩,
        ⟨⟨false,489552117⟩,⟨false,490867096⟩⟩, ⟨⟨true,51223746⟩,⟨true,51057446⟩⟩,
        ⟨⟨false,5411193⟩,⟨false,5432108⟩⟩, ⟨⟨true,583395⟩,⟨true,580592⟩⟩,
        ⟨⟨false,62820⟩,⟨false,63400⟩⟩, ⟨⟨true,7072⟩,⟨true,6747⟩⟩,
        ⟨⟨false,636⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5977064520021⟩,⟨false,5978637951609⟩⟩, [
        ⟨⟨false,5952823489232⟩,⟨false,5954416189410⟩⟩,
        ⟨⟨true,514057665140⟩,⟨true,513562291402⟩⟩,
        ⟨⟨false,48302997431⟩,⟨false,48378352579⟩⟩, ⟨⟨true,4784070815⟩,⟨true,4773908528⟩⟩,
        ⟨⟨false,486945730⟩,⟨false,488257065⟩⟩, ⟨⟨true,50935830⟩,⟨true,50770129⟩⟩,
        ⟨⟨false,5379826⟩,⟨false,5400693⟩⟩, ⟨⟨true,579985⟩,⟨true,577146⟩⟩,
        ⟨⟨false,62425⟩,⟨false,63053⟩⟩, ⟨⟨true,7065⟩,⟨true,6691⟩⟩,
        ⟨⟨false,613⟩,⟨false,959⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5977064520021⟩,⟨false,5978637951609⟩⟩,
        ⟨⟨true,516453387057⟩,⟨true,515958294249⟩⟩,
        ⟨⟨false,48547410434⟩,⟨false,48622890787⟩⟩, ⟨⟨true,4809584040⟩,⟨true,4799393154⟩⟩,
        ⟨⟨false,489646373⟩,⟨false,490962382⟩⟩, ⟨⟨true,51226303⟩,⟨true,51059930⟩⟩,
        ⟨⟨false,5411236⟩,⟨false,5432200⟩⟩, ⟨⟨true,583427⟩,⟨true,580576⟩⟩,
        ⟨⟨false,62804⟩,⟨false,63432⟩⟩, ⟨⟨true,7104⟩,⟨true,6731⟩⟩,
        ⟨⟨false,620⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6143880016859⟩,⟨false,6145464230374⟩⟩, [
        ⟨⟨false,6119630626493⟩,⟨false,6121234173328⟩⟩,
        ⟨⟨true,515566909021⟩,⟨true,515061695808⟩⟩,
        ⟨⟨false,48319550152⟩,⟨false,48395107423⟩⟩, ⟨⟨true,4784276780⟩,⟨true,4774110809⟩⟩,
        ⟨⟨false,486948331⟩,⟨false,488259766⟩⟩, ⟨⟨true,50935893⟩,⟨true,50770144⟩⟩,
        ⟨⟨false,5379810⟩,⟨false,5400725⟩⟩, ⟨⟨true,580017⟩,⟨true,577130⟩⟩,
        ⟨⟨false,62409⟩,⟨false,63085⟩⟩, ⟨⟨true,7097⟩,⟨true,6675⟩⟩,
        ⟨⟨false,597⟩,⟨false,991⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6143880016859⟩,⟨false,6145464230374⟩⟩,
        ⟨⟨true,517962732983⟩,⟨true,517457800737⟩⟩,
        ⟨⟨false,48563964479⟩,⟨false,48639646962⟩⟩, ⟨⟨true,4809790022⟩,⟨true,4799595454⟩⟩,
        ⟨⟨false,489648975⟩,⟨false,490965083⟩⟩, ⟨⟨true,51226366⟩,⟨true,51059945⟩⟩,
        ⟨⟨false,5411220⟩,⟨false,5432232⟩⟩, ⟨⟨true,583459⟩,⟨true,580560⟩⟩,
        ⟨⟨false,62788⟩,⟨false,63464⟩⟩, ⟨⟨true,7136⟩,⟨true,6715⟩⟩,
        ⟨⟨false,604⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6258144046486⟩,⟨false,6259735602462⟩⟩, [
        ⟨⟨false,6233891522497⟩,⟨false,6235502444141⟩⟩,
        ⟨⟨true,514885675992⟩,⟨true,514373796052⟩⟩,
        ⟨⟨false,48325740441⟩,⟨false,48401386612⟩⟩, ⟨⟨true,4784213290⟩,⟨true,4774045980⟩⟩,
        ⟨⟨false,486949011⟩,⟨false,488260506⟩⟩, ⟨⟨true,50935906⟩,⟨true,50770109⟩⟩,
        ⟨⟨false,5379794⟩,⟨false,5400757⟩⟩, ⟨⟨true,580034⟩,⟨true,577099⟩⟩,
        ⟨⟨false,62393⟩,⟨false,63117⟩⟩, ⟨⟨true,7114⟩,⟨true,6644⟩⟩,
        ⟨⟨false,581⟩,⟨false,1023⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6258144046486⟩,⟨false,6259735602462⟩⟩,
        ⟨⟨true,517281467728⟩,⟨true,516769869044⟩⟩,
        ⟨⟨false,48570155121⟩,⟨false,48645926508⟩⟩, ⟨⟨true,4809726528⟩,⟨true,4799530621⟩⟩,
        ⟨⟨false,489649655⟩,⟨false,490965823⟩⟩, ⟨⟨true,51226379⟩,⟨true,51059910⟩⟩,
        ⟨⟨false,5411204⟩,⟨false,5432264⟩⟩, ⟨⟨true,583476⟩,⟨true,580529⟩⟩,
        ⟨⟨false,62772⟩,⟨false,63496⟩⟩, ⟨⟨true,7153⟩,⟨true,6684⟩⟩,
        ⟨⟨false,588⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6335759965552⟩,⟨false,6337359789402⟩⟩, [
        ⟨⟨false,6311489443061⟩,⟨false,6313108721013⟩⟩,
        ⟨⟨true,513253094169⟩,⟨true,512736636577⟩⟩,
        ⟨⟨false,48361552247⟩,⟨false,48437382297⟩⟩, ⟨⟨true,4783397642⟩,⟨true,4773223939⟩⟩,
        ⟨⟨false,486968198⟩,⟨false,488279921⟩⟩, ⟨⟨true,50935464⟩,⟨true,50769616⟩⟩,
        ⟨⟨false,5379784⟩,⟨false,5400795⟩⟩, ⟨⟨true,580050⟩,⟨true,577067⟩⟩,
        ⟨⟨false,62377⟩,⟨false,63149⟩⟩, ⟨⟨true,7130⟩,⟨true,6612⟩⟩,
        ⟨⟨false,565⟩,⟨false,1055⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6335759965552⟩,⟨false,6337359789402⟩⟩,
        ⟨⟨true,515648475847⟩,⟨true,515132300670⟩⟩,
        ⟨⟨false,48605976584⟩,⟨false,48681931843⟩⟩, ⟨⟨true,4808910646⟩,⟨true,4798708347⟩⟩,
        ⟨⟨false,489668849⟩,⟨false,490985245⟩⟩, ⟨⟨true,51225937⟩,⟨true,51059417⟩⟩,
        ⟨⟨false,5411194⟩,⟨false,5432302⟩⟩, ⟨⟨true,583492⟩,⟨true,580497⟩⟩,
        ⟨⟨false,62756⟩,⟨false,63528⟩⟩, ⟨⟨true,7169⟩,⟨true,6652⟩⟩,
        ⟨⟨false,572⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6388044035792⟩,⟨false,6389651655165⟩⟩, [
        ⟨⟨false,6363738697129⟩,⟨false,6365365872973⟩⟩,
        ⟨⟨true,511362584716⟩,⟨true,510842949558⟩⟩,
        ⟨⟨false,48430948242⟩,⟨false,48506997375⟩⟩, ⟨⟨true,4780814345⟩,⟨true,4770628675⟩⟩,
        ⟨⟨false,487065641⟩,⟨false,488378005⟩⟩, ⟨⟨true,50931763⟩,⟨true,50765839⟩⟩,
        ⟨⟨false,5379905⟩,⟨false,5400964⟩⟩, ⟨⟨true,580066⟩,⟨true,577035⟩⟩,
        ⟨⟨false,62361⟩,⟨false,63181⟩⟩, ⟨⟨true,7146⟩,⟨true,6580⟩⟩,
        ⟨⟨false,549⟩,⟨false,1087⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6388044035792⟩,⟨false,6389651655165⟩⟩,
        ⟨⟨true,513756670354⟩,⟨true,513237319482⟩⟩,
        ⟨⟨false,48675421481⟩,⟨false,48751595820⟩⟩, ⟨⟨true,4806325481⟩,⟨true,4796111213⟩⟩,
        ⟨⟨false,489766362⟩,⟨false,491083402⟩⟩, ⟨⟨true,51222234⟩,⟨true,51055638⟩⟩,
        ⟨⟨false,5411315⟩,⟨false,5432471⟩⟩, ⟨⟨true,583508⟩,⟨true,580465⟩⟩,
        ⟨⟨false,62740⟩,⟨false,63560⟩⟩, ⟨⟨true,7185⟩,⟨true,6620⟩⟩,
        ⟨⟨false,556⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6422971357939⟩,⟨false,6424585682962⟩⟩, [
        ⟨⟨false,6398619491042⟩,⟨false,6400253466940⟩⟩,
        ⟨⟨true,509569991066⟩,⟨true,509048129281⟩⟩,
        ⟨⟨false,48523738883⟩,⟨false,48600003554⟩⟩, ⟨⟨true,4775976589⟩,⟨true,4765774738⟩⟩,
        ⟨⟨false,487319620⟩,⟨false,488633135⟩⟩, ⟨⟨true,50918359⟩,⟨true,50752314⟩⟩,
        ⟨⟨false,5380597⟩,⟨false,5401707⟩⟩, ⟨⟨true,580051⟩,⟨true,576972⟩⟩,
        ⟨⟨false,62345⟩,⟨false,63213⟩⟩, ⟨⟨true,7162⟩,⟨true,6548⟩⟩,
        ⟨⟨false,533⟩,⟨false,1119⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6422971357939⟩,⟨false,6424585682962⟩⟩,
        ⟨⟨true,511961651002⟩,⟨true,511440075701⟩⟩,
        ⟨⟨false,48768339483⟩,⟨false,48844729366⟩⟩, ⟨⟨true,4801480993⟩,⟨true,4791250531⟩⟩,
        ⟨⟨false,490020699⟩,⟨false,491338890⟩⟩, ⟨⟨true,51208811⟩,⟨true,51042096⟩⟩,
        ⟨⟨false,5412008⟩,⟨false,5433216⟩⟩, ⟨⟨true,583493⟩,⟨true,580402⟩⟩,
        ⟨⟨false,62724⟩,⟨false,63592⟩⟩, ⟨⟨true,7201⟩,⟨true,6588⟩⟩,
        ⟨⟨false,540⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6446110033940⟩,⟨false,6447729800960⟩⟩, [
        ⟨⟨false,6421706496068⟩,⟨false,6423345991298⟩⟩,
        ⟨⟨true,508030856078⟩,⟨true,507507422789⟩⟩,
        ⟨⟨false,48626789802⟩,⟨false,48703247313⟩⟩, ⟨⟨true,4769046975⟩,⟨true,4758826501⟩⟩,
        ⟨⟨false,487787585⟩,⟨false,489102764⟩⟩, ⟨⟨true,50886645⟩,⟨true,50720417⟩⟩,
        ⟨⟨false,5382735⟩,⟨false,5403903⟩⟩, ⟨⟨true,579928⟩,⟨true,576801⟩⟩,
        ⟨⟨false,62331⟩,⟨false,63247⟩⟩, ⟨⟨true,7178⟩,⟨true,6516⟩⟩,
        ⟨⟨false,517⟩,⟨false,1151⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6446110033940⟩,⟨false,6447729800960⟩⟩,
        ⟨⟨true,510419041519⟩,⟨true,509895896824⟩⟩,
        ⟨⟨false,48871625053⟩,⟨false,48948207814⟩⟩, ⟨⟨true,4794535466⟩,⟨true,4784286366⟩⟩,
        ⟨⟨false,490489751⟩,⟨false,491809604⟩⟩, ⟨⟨true,51177024⟩,⟨true,51010126⟩⟩,
        ⟨⟨false,5414150⟩,⟨false,5435416⟩⟩, ⟨⟨true,583370⟩,⟨true,580230⟩⟩,
        ⟨⟨false,62710⟩,⟨false,63626⟩⟩, ⟨⟨true,7217⟩,⟨true,6556⟩⟩,
        ⟨⟨false,524⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6461311624593⟩,⟨false,6462935628379⟩⟩, [
        ⟨⟨false,6436856841416⟩,⟨false,6438500631838⟩⟩,
        ⟨⟨true,506788443353⟩,⟨true,506263884669⟩⟩,
        ⟨⟨false,48728965690⟩,⟨false,48805586380⟩⟩, ⟨⟨true,4760619698⟩,⟨true,4750380056⟩⟩,
        ⟨⟨false,488484646⟩,⟨false,489801895⟩⟩, ⟨⟨true,50828845⟩,⟨true,50662361⟩⟩,
        ⟨⟨false,5387522⟩,⟨false,5408757⟩⟩, ⟨⟨true,579551⟩,⟨true,576375⟩⟩,
        ⟨⟨false,62341⟩,⟨false,63305⟩⟩, ⟨⟨true,7194⟩,⟨true,6484⟩⟩,
        ⟨⟨false,501⟩,⟨false,1183⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6461311624593⟩,⟨false,6462935628379⟩⟩,
        ⟨⟨true,509172402120⟩,⟨true,508648134025⟩⟩,
        ⟨⟨false,48974150548⟩,⟨false,49050896574⟩⟩, ⟨⟨true,4786079188⟩,⟨true,4775810892⟩⟩,
        ⟨⟨false,491189226⟩,⟨false,492511149⟩⟩, ⟨⟨true,51119021⟩,⟨true,50951869⟩⟩,
        ⟨⟨false,5418954⟩,⟨false,5440290⟩⟩, ⟨⟨true,582992⟩,⟨true,579801⟩⟩,
        ⟨⟨false,62720⟩,⟨false,63684⟩⟩, ⟨⟨true,7233⟩,⟨true,6524⟩⟩,
        ⟨⟨false,508⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6471215766980⟩,⟨false,6472842965180⟩⟩, [
        ⟨⟨false,6446713958401⟩,⟨false,6448360984614⟩⟩,
        ⟨⟨true,505828286448⟩,⟨true,505302909336⟩⟩,
        ⟨⟨false,48822683337⟩,⟨false,48899437119⟩⟩, ⟨⟨true,4751453385⟩,⟨true,4741195400⟩⟩,
        ⟨⟨false,489383033⟩,⟨false,490702600⟩⟩, ⟨⟨true,50740634⟩,⟨true,50573832⟩⟩,
        ⟨⟨false,5396181⟩,⟨false,5417496⟩⟩, ⟨⟨true,578719⟩,⟨true,575492⟩⟩,
        ⟨⟨false,62402⟩,⟨false,63414⟩⟩, ⟨⟨true,7210⟩,⟨true,6452⟩⟩,
        ⟨⟨false,485⟩,⟨false,1215⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6471215766980⟩,⟨false,6472842965180⟩⟩,
        ⟨⟨true,508207645662⟩,⟨true,507682560634⟩⟩,
        ⟨⟨false,49068318989⟩,⟨false,49145198242⟩⟩, ⟨⟨true,4776868603⟩,⟨true,4766581925⟩⟩,
        ⟨⟨false,492091972⟩,⟨false,493416220⟩⟩, ⟨⟨true,51030381⟩,⟨true,50862907⟩⟩,
        ⟨⟨false,5427657⟩,⟨false,5449070⟩⟩, ⟨⟨true,582157⟩,⟨true,578913⟩⟩,
        ⟨⟨false,62781⟩,⟨false,63793⟩⟩, ⟨⟨true,7249⟩,⟨true,6492⟩⟩,
        ⟨⟨false,492⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6477614913126⟩,⟨false,6479244457732⟩⟩, [
        ⟨⟨false,6453072367925⟩,⟨false,6454721768117⟩⟩,
        ⟨⟨true,505110599063⟩,⟨true,504584629086⟩⟩,
        ⟨⟨false,48903814947⟩,⟨false,48980674328⟩⟩, ⟨⟨true,4742267699⟩,⟨true,4731993087⟩⟩,
        ⟨⟨false,490424638⟩,⟨false,491746639⟩⟩, ⟨⟨true,50622356⟩,⟨true,50455183⟩⟩,
        ⟨⟨false,5409612⟩,⟨false,5431018⟩⟩, ⟨⟨true,577211⟩,⟨true,573928⟩⟩,
        ⟨⟨false,62552⟩,⟨false,63612⟩⟩, ⟨⟨true,7214⟩,⟨true,6408⟩⟩,
        ⟨⟨false,469⟩,⟨false,1247⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6477614913126⟩,⟨false,6479244457732⟩⟩,
        ⟨⟨true,507485345980⟩,⟨true,506959669006⟩⟩,
        ⟨⟨false,49149973614⟩,⟨false,49226958635⟩⟩, ⟨⟨true,4767623515⟩,⟨true,4757320163⟩⟩,
        ⟨⟨false,493140332⟩,⟨false,494467023⟩⟩, ⟨⟨true,50911336⟩,⟨true,50743484⟩⟩,
        ⟨⟨false,5441177⟩,⟨false,5462683⟩⟩, ⟨⟨true,580637⟩,⟨true,577342⟩⟩,
        ⟨⟨false,62934⟩,⟨false,63995⟩⟩, ⟨⟨true,7253⟩,⟨true,6448⟩⟩,
        ⟨⟨false,476⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4940604503633⟩,⟨false,4946552934173⟩⟩, [
        ⟨⟨false,4912166086279⟩,⟨false,4918119845876⟩⟩,
        ⟨⟨true,528109393109⟩,⟨true,527058893516⟩⟩,
        ⟨⟨false,56627946667⟩,⟨false,56785646003⟩⟩, ⟨⟨true,6114168539⟩,⟨true,6092313803⟩⟩,
        ⟨⟨false,656306731⟩,⟨false,659194857⟩⟩, ⟨⟨true,71164020⟩,⟨true,70794101⟩⟩,
        ⟨⟨false,7646172⟩,⟨false,7692543⟩⟩, ⟨⟨true,832606⟩,⟨true,826861⟩⟩,
        ⟨⟨false,89513⟩,⟨false,90247⟩⟩, ⟨⟨true,9814⟩,⟨true,9684⟩⟩,
        ⟨⟨false,1026⟩,⟨false,1089⟩⟩, ⟨⟨true,141⟩,⟨true,89⟩⟩], [
        ⟨⟨false,4940604503633⟩,⟨false,4946552934173⟩⟩,
        ⟨⟨true,531170837348⟩,⟨true,530118461266⟩⟩,
        ⟨⟨false,56957547192⟩,⟨false,57115716076⟩⟩, ⟨⟨true,6149801839⟩,⟨true,6127867230⟩⟩,
        ⟨⟨false,660146742⟩,⟨false,663046694⟩⟩, ⟨⟨true,71580918⟩,⟨true,71209374⟩⟩,
        ⟨⟨false,7691135⟩,⟨false,7737724⟩⟩, ⟨⟨true,837509⟩,⟨true,831734⟩⟩,
        ⟨⟨false,90043⟩,⟨false,90780⟩⟩, ⟨⟨true,9871⟩,⟨true,9741⟩⟩,
        ⟨⟨false,1033⟩,⟨false,1098⟩⟩, ⟨⟨true,142⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8092216704228⟩,⟨false,8101490335982⟩⟩, [
        ⟨⟨false,8049988098891⟩,⟨false,8059273195821⟩⟩,
        ⟨⟨true,822026829339⟩,⟨true,820415347884⟩⟩,
        ⟨⟨false,84103263376⟩,⟨false,84337252560⟩⟩, ⟨⟨true,8701454316⟩,⟨true,8670177515⟩⟩,
        ⟨⟨false,898597213⟩,⟨false,902587162⟩⟩, ⟨⟨true,94100256⟩,⟨true,93605887⟩⟩,
        ⟨⟨false,9797529⟩,⟨false,9857649⟩⟩, ⟨⟨true,1037341⟩,⟨true,1030074⟩⟩,
        ⟨⟨false,108725⟩,⟨false,109652⟩⟩, ⟨⟨true,11679⟩,⟨true,11480⟩⟩,
        ⟨⟨false,1173⟩,⟨false,1290⟩⟩, ⟨⟨true,183⟩,⟨true,80⟩⟩], [
        ⟨⟨false,8092216704228⟩,⟨false,8101490335982⟩⟩,
        ⟨⟨true,826382701942⟩,⟨true,824768785277⟩⟩,
        ⟨⟨false,84554474125⟩,⟨false,84789093663⟩⟩, ⟨⟨true,8748562872⟩,⟨true,8717180707⟩⟩,
        ⟨⟨false,903517060⟩,⟨false,907522223⟩⟩, ⟨⟨true,94619581⟩,⟨true,94123166⟩⟩,
        ⟨⟨false,9852144⟩,⟨false,9912531⟩⟩, ⟨⟨true,1043163⟩,⟨true,1035862⟩⟩,
        ⟨⟨false,109344⟩,⟨false,110275⟩⟩, ⟨⟨true,11745⟩,⟨true,11545⟩⟩,
        ⟨⟨false,1181⟩,⟨false,1300⟩⟩, ⟨⟨true,184⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10086203448684⟩,⟨false,10097284104816⟩⟩, [
        ⟨⟨false,10037639786566⟩,⟨false,10048736617514⟩⟩,
        ⟨⟨true,980548100184⟩,⟨true,978642589073⟩⟩,
        ⟨⟨false,96730526200⟩,⟨false,97000168802⟩⟩, ⟨⟨true,9715500059⟩,⟨true,9680376920⟩⟩,
        ⟨⟨false,979610270⟩,⟨false,983989951⟩⟩, ⟨⟨true,100650504⟩,⟨true,100118113⟩⟩,
        ⟨⟨false,10322209⟩,⟨false,10385970⟩⟩, ⟨⟨true,1080063⟩,⟨true,1072427⟩⟩,
        ⟨⟨false,112131⟩,⟨false,113137⟩⟩, ⟨⟨true,11985⟩,⟨true,11735⟩⟩,
        ⟨⟨false,1170⟩,⟨false,1337⟩⟩, ⟨⟨true,215⟩,⟨true,64⟩⟩], [
        ⟨⟨false,10086203448684⟩,⟨false,10097284104816⟩⟩,
        ⟨⟨true,985410911359⟩,⟨true,983502843489⟩⟩,
        ⟨⟨false,97222381477⟩,⟨false,97492704882⟩⟩, ⟨⟨true,9765883242⟩,⟨true,9730647351⟩⟩,
        ⟨⟨false,984793365⟩,⟨false,989189127⟩⟩, ⟨⟨true,101191175⟩,⟨true,100656654⟩⟩,
        ⟨⟨false,10378545⟩,⟨false,10442583⟩⟩, ⟨⟨true,1086027⟩,⟨true,1078357⟩⟩,
        ⟨⟨false,112762⟩,⟨false,113769⟩⟩, ⟨⟨true,12052⟩,⟨true,11800⟩⟩,
        ⟨⟨false,1178⟩,⟨false,1347⟩⟩, ⟨⟨true,216⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11337466356341⟩,⟨false,11349494794784⟩⟩, [
        ⟨⟨false,11286194367844⟩,⟨false,11298241998919⟩⟩,
        ⟨⟨true,1062655738606⟩,⟨true,1060598510367⟩⟩,
        ⟨⟨false,102130210642⟩,⟨false,102415874487⟩⟩,
        ⟨⟨true,10074024197⟩,⟨true,10037433734⟩⟩, ⟨⟨false,1003304727⟩,⟨false,1007809515⟩⟩,
        ⟨⟨true,102238540⟩,⟨true,101695897⟩⟩, ⟨⟨false,10427608⟩,⟨false,10492214⟩⟩,
        ⟨⟨true,1087212⟩,⟨true,1079471⟩⟩, ⟨⟨false,112580⟩,⟨false,113641⟩⟩,
        ⟨⟨true,12042⟩,⟨true,11742⟩⟩, ⟨⟨false,1154⟩,⟨false,1369⟩⟩, ⟨⟨true,247⟩,⟨true,48⟩⟩], [
        ⟨⟨false,11337466356341⟩,⟨false,11349494794784⟩⟩,
        ⟨⟨true,1067697645350⟩,⟨true,1065637855089⟩⟩,
        ⟨⟨false,102633950510⟩,⟨false,102920309395⟩⟩,
        ⟨⟨true,10125200669⟩,⟨true,10088495554⟩⟩, ⟨⟨false,1008540699⟩,⟨false,1013061754⟩⟩,
        ⟨⟨true,102782774⟩,⟨true,102237980⟩⟩, ⟨⟨false,10484183⟩,⟨false,10549068⟩⟩,
        ⟨⟨true,1093195⟩,⟨true,1085419⟩⟩, ⟨⟨false,113215⟩,⟨false,114274⟩⟩,
        ⟨⟨true,12109⟩,⟨true,11807⟩⟩, ⟨⟨false,1162⟩,⟨false,1379⟩⟩, ⟨⟨true,248⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12116240785418⟩,⟨false,12128743303175⟩⟩, [
        ⟨⟨false,12063923955433⟩,⟨false,12076447339829⟩⟩,
        ⟨⟨true,1102861757529⟩,⟨true,1100727346466⟩⟩,
        ⟨⟨false,104213376741⟩,⟨false,104505862742⟩⟩,
        ⟨⟨true,10183311665⟩,⟨true,10146213534⟩⟩, ⟨⟨false,1009017306⟩,⟨false,1013556969⟩⟩,
        ⟨⟨true,102542468⟩,⟨true,101997509⟩⟩, ⟨⟨false,10443598⟩,⟨false,10508386⟩⟩,
        ⟨⟨true,1088097⟩,⟨true,1080300⟩⟩, ⟨⟨false,112601⟩,⟨false,113711⟩⟩,
        ⟨⟨true,12074⟩,⟨true,11726⟩⟩, ⟨⟨false,1138⟩,⟨false,1401⟩⟩, ⟨⟨true,279⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12116240785418⟩,⟨false,12128743303175⟩⟩,
        ⟨⟨true,1107958213292⟩,⟨true,1105821251299⟩⟩,
        ⟨⟨false,104719981850⟩,⟨false,105013166427⟩⟩,
        ⟨⟨true,10234639832⟩,⟨true,10197426640⟩⟩, ⟨⟨false,1014261308⟩,⟨false,1018817271⟩⟩,
        ⟨⟨true,103087133⟩,⟨true,102540019⟩⟩, ⟨⟨false,10500198⟩,⟨false,10565260⟩⟩,
        ⟨⟨true,1094080⟩,⟨true,1086251⟩⟩, ⟨⟨false,113236⟩,⟨false,114344⟩⟩,
        ⟨⟨true,12141⟩,⟨true,11791⟩⟩, ⟨⟨false,1146⟩,⟨false,1411⟩⟩, ⟨⟨true,280⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12596982273689⟩,⟨false,12609705983818⟩⟩, [
        ⟨⟨false,12544322963446⟩,⟨false,12557068337887⟩⟩,
        ⟨⟨true,1120904016801⟩,⟨true,1118730641529⟩⟩,
        ⟨⟨false,104895943313⟩,⟨false,105191113921⟩⟩,
        ⟨⟨true,10209627382⟩,⟨true,10172378280⟩⟩, ⟨⟨false,1010030648⟩,⟨false,1014578116⟩⟩,
        ⟨⟨true,102582490⟩,⟨true,102037116⟩⟩, ⟨⟨false,10445139⟩,⟨false,10509989⟩⟩,
        ⟨⟨true,1088184⟩,⟨true,1080339⟩⟩, ⟨⟨false,112585⟩,⟨false,113743⟩⟩,
        ⟨⟨true,12106⟩,⟨true,11710⟩⟩, ⟨⟨false,1122⟩,⟨false,1433⟩⟩, ⟨⟨true,311⟩,⟨true,16⟩⟩], [
        ⟨⟨false,12596982273689⟩,⟨false,12609705983818⟩⟩,
        ⟨⟨true,1126013594563⟩,⟨true,1123837674479⟩⟩,
        ⟨⟨false,105403056869⟩,⟨false,105698926791⟩⟩,
        ⟨⟨true,10260975501⟩,⟨true,10223611263⟩⟩, ⟨⟨false,1015275435⟩,⟨false,1019839206⟩⟩,
        ⟨⟨true,103127186⟩,⟨true,102579656⟩⟩, ⟨⟨false,10501741⟩,⟨false,10566866⟩⟩,
        ⟨⟨true,1094167⟩,⟨true,1086290⟩⟩, ⟨⟨false,113220⟩,⟨false,114376⟩⟩,
        ⟨⟨true,12173⟩,⟨true,11775⟩⟩, ⟨⟨false,1130⟩,⟨false,1443⟩⟩, ⟨⟨true,312⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12891321626868⟩,⟨false,12904137032252⟩⟩, [
        ⟨⟨false,12838579775227⟩,⟨false,12851417148009⟩⟩,
        ⟨⟨true,1127772847890⟩,⟨true,1125579715313⟩⟩,
        ⟨⟨false,105060239421⟩,⟨false,105356326097⟩⟩,
        ⟨⟨true,10213709055⟩,⟨true,10176425974⟩⟩, ⟨⟨false,1010132675⟩,⟨false,1014681332⟩⟩,
        ⟨⟨true,102585171⟩,⟨true,102039721⟩⟩, ⟨⟨false,10445182⟩,⟨false,10510082⟩⟩,
        ⟨⟨true,1088216⟩,⟨true,1080323⟩⟩, ⟨⟨false,112569⟩,⟨false,113775⟩⟩,
        ⟨⟨true,12138⟩,⟨true,11694⟩⟩, ⟨⟨false,1106⟩,⟨false,1465⟩⟩, ⟨⟨true,343⟩,⟨true,0⟩⟩], [
        ⟨⟨false,12891321626868⟩,⟨false,12904137032252⟩⟩,
        ⟨⟨true,1132884457581⟩,⟨true,1130688781656⟩⟩,
        ⟨⟨false,105567404236⟩,⟨false,105864190347⟩⟩,
        ⟨⟨true,10265058499⟩,⟨true,10227660278⟩⟩, ⟨⟨false,1015377498⟩,⟨false,1019942458⟩⟩,
        ⟨⟨true,103129867⟩,⟨true,102582262⟩⟩, ⟨⟨false,10501784⟩,⟨false,10566959⟩⟩,
        ⟨⟨true,1094199⟩,⟨true,1086274⟩⟩, ⟨⟨false,113204⟩,⟨false,114408⟩⟩,
        ⟨⟨true,12205⟩,⟨true,11759⟩⟩, ⟨⟨false,1114⟩,⟨false,1475⟩⟩, ⟨⟨true,344⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13070061672614⟩,⟨false,13082906215769⟩⟩, [
        ⟨⟨false,13017311004036⟩,⟨false,13030177577433⟩⟩,
        ⟨⟨true,1129391351753⟩,⟨true,1127187964685⟩⟩,
        ⟨⟨false,105077704816⟩,⟨false,105374001505⟩⟩,
        ⟨⟨true,10213921647⟩,⟨true,10176634795⟩⟩, ⟨⟨false,1010135295⟩,⟨false,1014684053⟩⟩,
        ⟨⟨true,102585234⟩,⟨true,102039735⟩⟩, ⟨⟨false,10445166⟩,⟨false,10510114⟩⟩,
        ⟨⟨true,1088248⟩,⟨true,1080307⟩⟩, ⟨⟨false,112553⟩,⟨false,113807⟩⟩,
        ⟨⟨true,12170⟩,⟨true,11678⟩⟩, ⟨⟨false,1090⟩,⟨false,1497⟩⟩, ⟨⟨true,375⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13070061672614⟩,⟨false,13082906215769⟩⟩,
        ⟨⟨true,1134503066797⟩,⟨true,1132297136385⟩⟩,
        ⟨⟨false,105584870961⟩,⟨false,105881867097⟩⟩,
        ⟨⟨true,10265271111⟩,⟨true,10227869118⟩⟩, ⟨⟨false,1015380118⟩,⟨false,1019945179⟩⟩,
        ⟨⟨true,103129930⟩,⟨true,102582276⟩⟩, ⟨⟨false,10501768⟩,⟨false,10566991⟩⟩,
        ⟨⟨true,1094231⟩,⟨true,1086258⟩⟩, ⟨⟨false,113188⟩,⟨false,114440⟩⟩,
        ⟨⟨true,12237⟩,⟨true,11743⟩⟩, ⟨⟨false,1098⟩,⟨false,1507⟩⟩, ⟨⟨true,376⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13177708686800⟩,⟨false,13190569777895⟩⟩, [
        ⟨⟨false,13124955560364⟩,⟨false,13137838707472⟩⟩,
        ⟨⟨true,1128820445955⟩,⟨true,1126611072775⟩⟩,
        ⟨⟨false,105082558974⟩,⟨false,105378927041⟩⟩,
        ⟨⟨true,10213875209⟩,⟨true,10176587352⟩⟩, ⟨⟨false,1010135753⟩,⟨false,1014684571⟩⟩,
        ⟨⟨true,102585249⟩,⟨true,102039702⟩⟩, ⟨⟨false,10445150⟩,⟨false,10510146⟩⟩,
        ⟨⟨true,1088265⟩,⟨true,1080276⟩⟩, ⟨⟨false,112537⟩,⟨false,113839⟩⟩,
        ⟨⟨true,12187⟩,⟨true,11647⟩⟩, ⟨⟨false,1074⟩,⟨false,1529⟩⟩, ⟨⟨true,392⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13177708686800⟩,⟨false,13190569777895⟩⟩,
        ⟨⟨true,1133932137420⟩,⟨true,1131720221113⟩⟩,
        ⟨⟨false,105589725360⟩,⟨false,105886792874⟩⟩,
        ⟨⟨true,10265224670⟩,⟨true,10227821671⟩⟩, ⟨⟨false,1015380577⟩,⟨false,1019945697⟩⟩,
        ⟨⟨true,103129945⟩,⟨true,102582243⟩⟩, ⟨⟨false,10501752⟩,⟨false,10567023⟩⟩,
        ⟨⟨true,1094248⟩,⟨true,1086227⟩⟩, ⟨⟨false,113172⟩,⟨false,114472⟩⟩,
        ⟨⟨true,12254⟩,⟨true,11712⟩⟩, ⟨⟨false,1082⟩,⟨false,1539⟩⟩, ⟨⟨true,393⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13242004480677⟩,⟨false,13254885626642⟩⟩, [
        ⟨⟨false,13189238208382⟩,⟨false,13202141478047⟩⟩,
        ⟨⟨true,1127551707848⟩,⟨true,1125338306094⟩⟩,
        ⟨⟨false,105108705608⟩,⟨false,105405222253⟩⟩,
        ⟨⟨true,10213314831⟩,⟨true,10176022227⟩⟩, ⟨⟨false,1010148166⟩,⟨false,1014697160⟩⟩,
        ⟨⟨true,102584988⟩,⟨true,102039390⟩⟩, ⟨⟨false,10445136⟩,⟨false,10510180⟩⟩,
        ⟨⟨true,1088281⟩,⟨true,1080244⟩⟩, ⟨⟨false,112521⟩,⟨false,113871⟩⟩,
        ⟨⟨true,12203⟩,⟨true,11615⟩⟩, ⟨⟨false,1058⟩,⟨false,1561⟩⟩, ⟨⟨true,408⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13242004480677⟩,⟨false,13254885626642⟩⟩,
        ⟨⟨true,1132663117526⟩,⟨true,1130447173400⟩⟩,
        ⟨⟨false,105615878245⟩,⟨false,105913094336⟩⟩,
        ⟨⟨true,10264664149⟩,⟨true,10227256404⟩⟩, ⟨⟨false,1015392993⟩,⟨false,1019958289⟩⟩,
        ⟨⟨true,103129684⟩,⟨true,102581931⟩⟩, ⟨⟨false,10501738⟩,⟨false,10567057⟩⟩,
        ⟨⟨true,1094264⟩,⟨true,1086195⟩⟩, ⟨⟨false,113156⟩,⟨false,114504⟩⟩,
        ⟨⟨true,12270⟩,⟨true,11680⟩⟩, ⟨⟨false,1066⟩,⟨false,1571⟩⟩, ⟨⟨true,409⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13280093430630⟩,⟨false,13292992650170⟩⟩, [
        ⟨⟨false,13227304420023⟩,⟨false,13240225833221⟩⟩,
        ⟨⟨true,1126248065272⟩,⟨true,1124031835347⟩⟩,
        ⟨⟨false,105154009936⟩,⟨false,105450702653⟩⟩,
        ⟨⟨true,10211717580⟩,⟨true,10174416170⟩⟩, ⟨⟨false,1010205241⟩,⟨false,1014754686⟩⟩,
        ⟨⟨true,102582942⟩,⟨true,102037280⟩⟩, ⟨⟨false,10445188⟩,⟨false,10510281⟩⟩,
        ⟨⟨true,1088297⟩,⟨true,1080212⟩⟩, ⟨⟨false,112505⟩,⟨false,113903⟩⟩,
        ⟨⟨true,12219⟩,⟨true,11583⟩⟩, ⟨⟨false,1042⟩,⟨false,1593⟩⟩, ⟨⟨true,424⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13280093430630⟩,⟨false,13292992650170⟩⟩,
        ⟨⟨true,1131358673347⟩,⟨true,1129139902087⟩⟩,
        ⟨⟨false,105661211230⟩,⟨false,105958603399⟩⟩,
        ⟨⟨true,10263065859⟩,⟨true,10225649307⟩⟩, ⟨⟨false,1015450105⟩,⟨false,1020015851⟩⟩,
        ⟨⟨true,103127638⟩,⟨true,102579821⟩⟩, ⟨⟨false,10501790⟩,⟨false,10567158⟩⟩,
        ⟨⟨true,1094280⟩,⟨true,1086163⟩⟩, ⟨⟨false,113140⟩,⟨false,114536⟩⟩,
        ⟨⟨true,12286⟩,⟨true,11648⟩⟩, ⟨⟨false,1050⟩,⟨false,1603⟩⟩, ⟨⟨true,425⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13302472977978⟩,⟨false,13315386554188⟩⟩, [
        ⟨⟨false,13249657034932⟩,⟨false,13262592860145⟩⟩,
        ⟨⟨true,1125156528834⟩,⟨true,1122938270986⟩⟩,
        ⟨⟨false,105207700733⟩,⟨false,105504564402⟩⟩,
        ⟨⟨true,10209057279⟩,⟨true,10171744013⟩⟩, ⟨⟨false,1010337984⟩,⟨false,1014888223⟩⟩,
        ⟨⟨true,102576293⟩,⟨true,102030537⟩⟩, ⟨⟨false,10445502⟩,⟨false,10510645⟩⟩,
        ⟨⟨true,1088305⟩,⟨true,1080172⟩⟩, ⟨⟨false,112489⟩,⟨false,113935⟩⟩,
        ⟨⟨true,12235⟩,⟨true,11551⟩⟩, ⟨⟨false,1026⟩,⟨false,1625⟩⟩, ⟨⟨true,440⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13302472977978⟩,⟨false,13315386554188⟩⟩,
        ⟨⟨true,1130265802507⟩,⟨true,1128045004232⟩⟩,
        ⟨⟨false,105714968624⟩,⟨false,106012531776⟩⟩,
        ⟨⟨true,10260402212⟩,⟨true,10222973796⟩⟩, ⟨⟨false,1015583019⟩,⟨false,1020149562⟩⟩,
        ⟨⟨true,103120983⟩,⟨true,102573068⟩⟩, ⟨⟨false,10502106⟩,⟨false,10567522⟩⟩,
        ⟨⟨true,1094288⟩,⟨true,1086123⟩⟩, ⟨⟨false,113124⟩,⟨false,114568⟩⟩,
        ⟨⟨true,12302⟩,⟨true,11616⟩⟩, ⟨⟨false,1034⟩,⟨false,1635⟩⟩, ⟨⟨true,441⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13315514835647⟩,⟨false,13328439013772⟩⟩, [
        ⟨⟨false,13262672460275⟩,⟨false,13275618924480⟩⟩,
        ⟨⟨true,1124330137919⟩,⟨true,1122110399990⟩⟩,
        ⟨⟨false,105260398408⟩,⟨false,105557413055⟩⟩,
        ⟨⟨true,10205682093⟩,⟨true,10168355543⟩⟩, ⟨⟨false,1010555088⟩,⟨false,1015106438⟩⟩,
        ⟨⟨true,102562290⟩,⟨true,102016403⟩⟩, ⟨⟨false,10446388⟩,⟨false,10511585⟩⟩,
        ⟨⟨true,1088269⟩,⟨true,1080088⟩⟩, ⟨⟨false,112473⟩,⟨false,113967⟩⟩,
        ⟨⟨true,12251⟩,⟨true,11519⟩⟩, ⟨⟨false,1010⟩,⟨false,1657⟩⟩, ⟨⟨true,456⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13315514835647⟩,⟨false,13328439013772⟩⟩,
        ⟨⟨true,1129437718610⟩,⟨true,1127215440878⟩⟩,
        ⟨⟨false,105767775202⟩,⟨false,106065489412⟩⟩,
        ⟨⟨true,10257019989⟩,⟨true,10219578279⟩⟩, ⟨⟨false,1015800579⟩,⟨false,1020368235⟩⟩,
        ⟨⟨true,103106949⟩,⟨true,102558904⟩⟩, ⟨⟨false,10502993⟩,⟨false,10568466⟩⟩,
        ⟨⟨true,1094252⟩,⟨true,1086038⟩⟩, ⟨⟨false,113108⟩,⟨false,114600⟩⟩,
        ⟨⟨true,12318⟩,⟨true,11584⟩⟩, ⟨⟨false,1018⟩,⟨false,1667⟩⟩, ⟨⟨true,457⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13323052963053⟩,⟨false,13335984594350⟩⟩, [
        ⟨⟨false,13270187448884⟩,⟨false,13283141387530⟩⟩,
        ⟨⟨true,1123742256471⟩,⟨true,1121521440387⟩⟩,
        ⟨⟨false,105306520078⟩,⟨false,105603660445⟩⟩,
        ⟨⟨true,10202053162⟩,⟨true,10164713329⟩⟩, ⟨⟨false,1010841442⟩,⟨false,1015394127⟩⟩,
        ⟨⟨true,102539648⟩,⟨true,101993592⟩⟩, ⟨⟨false,10448163⟩,⟨false,10513418⟩⟩,
        ⟨⟨true,1088149⟩,⟨true,1079920⟩⟩, ⟨⟨false,112459⟩,⟨false,114001⟩⟩,
        ⟨⟨true,12267⟩,⟨true,11487⟩⟩, ⟨⟨false,994⟩,⟨false,1689⟩⟩, ⟨⟨true,472⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13323052963053⟩,⟨false,13335984594350⟩⟩,
        ⟨⟨true,1128848016501⟩,⟨true,1126624660683⟩⟩,
        ⟨⟨false,105814040539⟩,⟨false,106111880608⟩⟩,
        ⟨⟨true,10253379689⟩,⟨true,10215924678⟩⟩, ⟨⟨false,1016087836⟩,⟨false,1020656828⟩⟩,
        ⟨⟨true,103084238⟩,⟨true,102536023⟩⟩, ⟨⟨false,10504774⟩,⟨false,10570306⟩⟩,
        ⟨⟨true,1094132⟩,⟨true,1085869⟩⟩, ⟨⟨false,113094⟩,⟨false,114634⟩⟩,
        ⟨⟨true,12334⟩,⟨true,11552⟩⟩, ⟨⟨false,1002⟩,⟨false,1699⟩⟩, ⟨⟨true,473⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13327374351911⟩,⟨false,13340311034737⟩⟩, [
        ⟨⟨false,13274490106672⟩,⟨false,13287449106797⟩⟩,
        ⟨⟨true,1123341952696⟩,⟨true,1121120365394⟩⟩,
        ⟨⟨false,105343840087⟩,⟨false,105641081094⟩⟩,
        ⟨⟨true,10198566697⟩,⟨true,10161214543⟩⟩, ⟨⟨false,1011167821⟩,⟨false,1015721953⟩⟩,
        ⟨⟨true,102509052⟩,⟨true,101962790⟩⟩, ⟨⟨false,10451017⟩,⟨false,10516338⟩⟩,
        ⟨⟨true,1087902⟩,⟨true,1079624⟩⟩, ⟨⟨false,112461⟩,⟨false,114052⟩⟩,
        ⟨⟨true,12283⟩,⟨true,11455⟩⟩, ⟨⟨false,978⟩,⟨false,1721⟩⟩, ⟨⟨true,488⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13327374351911⟩,⟨false,13340311034737⟩⟩,
        ⟨⟨true,1128445962795⟩,⟨true,1126221835317⟩⟩,
        ⟨⟨false,105851524373⟩,⟨false,106149465259⟩⟩,
        ⟨⟨true,10249877857⟩,⟨true,10212410496⟩⟩, ⟨⟨false,1016415658⟩,⟨false,1020986103⟩⟩,
        ⟨⟨true,103053504⟩,⟨true,102505085⟩⟩, ⟨⟨false,10507641⟩,⟨false,10573239⟩⟩,
        ⟨⟨true,1093884⟩,⟨true,1085571⟩⟩, ⟨⟨false,113097⟩,⟨false,114685⟩⟩,
        ⟨⟨true,12350⟩,⟨true,11520⟩⟩, ⟨⟨false,986⟩,⟨false,1731⟩⟩, ⟨⟨true,489⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13329831430677⟩,⟨false,13342771439416⟩⟩, [
        ⟨⟨false,13276932875713⟩,⟨false,13289895204564⟩⟩,
        ⟨⟨true,1123078333581⟩,⟨true,1120856206068⟩⟩,
        ⟨⟨false,105372333633⟩,⟨false,105669652972⟩⟩,
        ⟨⟨true,10195482186⟩,⟨true,10158119251⟩⟩, ⟨⟨false,1011502236⟩,⟨false,1016057820⟩⟩,
        ⟨⟨true,102472756⟩,⟨true,101926268⟩⟩, ⟨⟨false,10454944⟩,⟨false,10520333⟩⟩,
        ⟨⟨true,1087496⟩,⟨true,1079165⟩⟩, ⟨⟨false,112484⟩,⟨false,114123⟩⟩,
        ⟨⟨true,12299⟩,⟨true,11423⟩⟩, ⟨⟨false,962⟩,⟨false,1753⟩⟩, ⟨⟨true,504⟩,⟨false,271⟩⟩], [
        ⟨⟨false,13329831430677⟩,⟨false,13342771439416⟩⟩,
        ⟨⟨true,1128180794572⟩,⟨true,1125956126084⟩⟩,
        ⟨⟨false,105880185883⟩,⟨false,106178205308⟩⟩,
        ⟨⟨true,10246775108⟩,⟨true,10209296929⟩⟩, ⟨⟨false,1016752056⟩,⟨false,1021323958⟩⟩,
        ⟨⟨true,103016995⟩,⟨true,102468347⟩⟩, ⟨⟨false,10511589⟩,⟨false,10577261⟩⟩,
        ⟨⟨true,1093473⟩,⟨true,1085112⟩⟩, ⟨⟨false,113120⟩,⟨false,114757⟩⟩,
        ⟨⟨true,12366⟩,⟨true,11488⟩⟩, ⟨⟨false,970⟩,⟨false,1763⟩⟩, ⟨⟨true,505⟩,⟨false,270⟩⟩,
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
        (hz : (⟨⟨false,1060243355355⟩,⟨false,1070060423460⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1060243355355⟩,⟨false,1070060423460⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z110B0
