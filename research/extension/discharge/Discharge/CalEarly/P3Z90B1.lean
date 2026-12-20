import Discharge.CalEarly.P3Z90D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z90B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z90D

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

private def midA : Iv := ⟨⟨false,22703232497972⟩,⟨false,22705271594709⟩⟩
private def halfA : Iv := ⟨⟨false,4015663369107⟩,⟨false,4015726712426⟩⟩
private def midB : Iv := ⟨⟨false,30745475547748⟩,⟨false,30746526767776⟩⟩
private def halfB : Iv := ⟨⟨false,4025528460640⟩,⟨false,4026579680668⟩⟩
private def midDiff : Iv := ⟨⟨true,8042243049778⟩,⟨true,8041255173064⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141179339291⟩,⟨true,4141122095361⟩⟩,
    ⟨⟨false,132056311402⟩,⟨false,132057239094⟩⟩, ⟨⟨false,1180564957⟩,⟨false,1180655860⟩⟩,
    ⟨⟨true,13612611⟩,⟨true,13612480⟩⟩, ⟨⟨true,1048610⟩,⟨true,1048518⟩⟩,
    ⟨⟨false,10887⟩,⟨false,10892⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141124346930⟩,⟨false,4141177123571⟩⟩,
    ⟨⟨false,127753526362⟩,⟨false,127789549092⟩⟩, ⟨⟨false,1380796464⟩,⟨false,1381468668⟩⟩,
    ⟨⟨true,11065314⟩,⟨true,11052510⟩⟩, ⟨⟨true,1170325⟩,⟨true,1169040⟩⟩,
    ⟨⟨false,3956⟩,⟨false,3980⟩⟩, ⟨⟨false,1688⟩,⟨false,1696⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1845357990050⟩,⟨false,1845966158213⟩⟩, [
        ⟨⟨false,1833762792134⟩,⟨false,1834377307107⟩⟩,
        ⟨⟨true,205824049278⟩,⟨true,205652498297⟩⟩,
        ⟨⟨false,23095181754⟩,⟨false,23126207187⟩⟩, ⟨⟨true,2602008125⟩,⟨true,2597170111⟩⟩,
        ⟨⟨false,292459112⟩,⟨false,293158859⟩⟩, ⟨⟨true,33073562⟩,⟨true,32976819⟩⟩,
        ⟨⟨false,3723250⟩,⟨false,3736253⟩⟩, ⟨⟨true,422644⟩,⟨true,420905⟩⟩,
        ⟨⟨false,47630⟩,⟨false,47884⟩⟩, ⟨⟨true,5452⟩,⟨true,5377⟩⟩,
        ⟨⟨false,587⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1845357990050⟩,⟨false,1845966158213⟩⟩,
        ⟨⟨true,207127962341⟩,⟨true,206956447297⟩⟩,
        ⟨⟨false,23242016499⟩,⟨false,23273115686⟩⟩, ⟨⟨true,2618582173⟩,⟨true,2613726899⟩⟩,
        ⟨⟨false,294328476⟩,⟨false,295031204⟩⟩, ⟨⟨true,33285358⟩,⟨true,33188159⟩⟩,
        ⟨⟨false,3747175⟩,⟨false,3760243⟩⟩, ⟨⟨true,425363⟩,⟨true,423615⟩⟩,
        ⟨⟨false,47939⟩,⟨false,48192⟩⟩, ⟨⟨true,5486⟩,⟨true,5411⟩⟩,
        ⟨⟨false,592⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3187391785841⟩,⟨false,3188391179424⟩⟩, [
        ⟨⟨false,3169397881455⟩,⟨false,3170408161012⟩⟩,
        ⟨⟨true,336329146259⟩,⟨true,336044266137⟩⟩,
        ⟨⟨false,35848025179⟩,⟨false,35897608479⟩⟩, ⟨⟨true,3854115296⟩,⟨true,3846709957⟩⟩,
        ⟨⟨false,415109666⟩,⟨false,416136614⟩⟩, ⟨⟨true,45173490⟩,⟨true,45036993⟩⟩,
        ⟨⟨false,4911166⟩,⟨false,4928870⟩⟩, ⟨⟨true,540411⟩,⟨true,538100⟩⟩,
        ⟨⟨false,59192⟩,⟨false,59550⟩⟩, ⟨⟨true,6628⟩,⟨true,6500⟩⟩,
        ⟨⟨false,676⟩,⟨false,779⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3187391785841⟩,⟨false,3188391179424⟩⟩,
        ⟨⟨true,338259949076⟩,⟨true,337975173263⟩⟩,
        ⟨⟨false,36056400465⟩,⟨false,36106088551⟩⟩, ⟨⟨true,3876747497⟩,⟨true,3869318052⟩⟩,
        ⟨⟨false,417575090⟩,⟨false,418606073⟩⟩, ⟨⟨true,45444244⟩,⟨true,45307142⟩⟩,
        ⟨⟨false,4940903⟩,⟨false,4958692⟩⟩, ⟨⟨true,543707⟩,⟨true,541385⟩⟩,
        ⟨⟨false,59561⟩,⟨false,59914⟩⟩, ⟨⟨true,6669⟩,⟨true,6539⟩⟩,
        ⟨⟨false,681⟩,⟨false,786⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4155286484308⟩,⟨false,4156531252891⟩⟩, [
        ⟨⟨false,4133949004489⟩,⟨false,4135207717584⟩⟩,
        ⟨⟨true,416492962208⟩,⟨true,416133541962⟩⟩,
        ⟨⟨false,42515043554⟩,⟨false,42575439270⟩⟩, ⟨⟨true,4411805726⟩,⟨true,4403103443⟩⟩,
        ⟨⟨false,461658344⟩,⟨false,462827686⟩⟩, ⟨⟨true,49092155⟩,⟨true,48940772⟩⟩,
        ⟨⟨false,5239319⟩,⟨false,5258556⟩⟩, ⟨⟨true,568227⟩,⟨true,565739⟩⟩,
        ⟨⟨false,61502⟩,⟨false,61924⟩⟩, ⟨⟨true,6853⟩,⟨true,6674⟩⟩,
        ⟨⟨false,668⟩,⟨false,820⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4155286484308⟩,⟨false,4156531252891⟩⟩,
        ⟨⟨true,418702746949⟩,⟨true,418343487783⟩⟩,
        ⟨⟨false,42746763786⟩,⟨false,42807276556⟩⟩, ⟨⟨true,4436398251⟩,⟨true,4427669370⟩⟩,
        ⟨⟨false,464288350⟩,⟨false,465462064⟩⟩, ⟨⟨true,49376813⟩,⟨true,49224792⟩⟩,
        ⟨⟨false,5270228⟩,⟨false,5289552⟩⟩, ⟨⟨true,571623⟩,⟨true,569119⟩⟩,
        ⟨⟨false,61883⟩,⟨false,62295⟩⟩, ⟨⟨true,6895⟩,⟨true,6713⟩⟩,
        ⟨⟨false,674⟩,⟨false,827⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4847555038131⟩,⟨false,4848949031170⟩⟩, [
        ⟨⟨false,4824592787566⟩,⟨false,4826002661127⟩⟩,
        ⟨⟨true,463761433977⟩,⟨true,463353067171⟩⟩,
        ⟨⟨false,45755734824⟩,⟨false,45822222494⟩⟩, ⟨⟨true,4635659042⟩,⟨true,4626343072⟩⟩,
        ⟨⟨false,477092570⟩,⟨false,478318187⟩⟩, ⟨⟨true,50167931⟩,⟨true,50011628⟩⟩,
        ⟨⟨false,5313857⟩,⟨false,5333540⟩⟩, ⟨⟨true,573490⟩,⟨true,570923⟩⟩,
        ⟨⟨false,61843⟩,⟨false,62317⟩⟩, ⟨⟨true,6902⟩,⟨true,6675⟩⟩,
        ⟨⟨false,652⟩,⟨false,852⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4847555038131⟩,⟨false,4848949031170⟩⟩,
        ⟨⟨true,466083108374⟩,⟨true,465674938194⟩⟩,
        ⟨⟨false,45995193333⟩,⟨false,46061802553⟩⟩, ⟨⟨true,4660789283⟩,⟨true,4651445904⟩⟩,
        ⟨⟨false,479759956⟩,⟨false,480990038⟩⟩, ⟨⟨true,50455207⟩,⟨true,50298257⟩⟩,
        ⟨⟨false,5344951⟩,⟨false,5364720⟩⟩, ⟨⟨true,576898⟩,⟨true,574318⟩⟩,
        ⟨⟨false,62226⟩,⟨false,62689⟩⟩, ⟨⟨true,6944⟩,⟨true,6714⟩⟩,
        ⟨⟨false,658⟩,⟨false,859⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5338579277536⟩,⟨false,5340060501157⟩⟩, [
        ⟨⟨false,5314905379552⟩,⟨false,5316403618664⟩⟩,
        ⟨⟨true,490093225021⟩,⟨true,489652700293⟩⟩,
        ⟨⟨false,47175204052⟩,⟨false,47244962631⟩⟩, ⟨⟨true,4713000261⟩,⟨true,4703420252⟩⟩,
        ⟨⟨false,481302318⟩,⟨false,482547277⟩⟩, ⟨⟨true,50400502⟩,⟨true,50242827⟩⟩,
        ⟨⟨false,5326607⟩,⟨false,5346415⟩⟩, ⟨⟨true,574227⟩,⟨true,571607⟩⟩,
        ⟨⟨false,61858⟩,⟨false,62381⟩⟩, ⟨⟨true,6934⟩,⟨true,6659⟩⟩,
        ⟨⟨false,636⟩,⟨false,884⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5338579277536⟩,⟨false,5340060501157⟩⟩,
        ⟨⟨true,492453524056⟩,⟨true,492013213790⟩⟩,
        ⟨⟨false,47416773120⟩,⟨false,47486654749⟩⟩, ⟨⟨true,4738246642⟩,⟨true,4728639008⟩⟩,
        ⟨⟨false,483976106⟩,⟨false,485225546⟩⟩, ⟨⟨true,50688135⟩,⟨true,50529811⟩⟩,
        ⟨⟨false,5357721⟩,⟨false,5377613⟩⟩, ⟨⟨true,577636⟩,⟨true,575003⟩⟩,
        ⟨⟨false,62241⟩,⟨false,62753⟩⟩, ⟨⟨true,6976⟩,⟨true,6698⟩⟩,
        ⟨⟨false,642⟩,⟨false,891⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5683971928155⟩,⟨false,5685501433863⟩⟩, [
        ⟨⟨false,5660033805827⟩,⟨false,5661580923990⟩⟩,
        ⟨⟨true,503518415247⟩,⟨true,503056689762⟩⟩,
        ⟨⟨false,47702031597⟩,⟨false,47773416535⟩⟩, ⟨⟨true,4734040479⟩,⟨true,4724362892⟩⟩,
        ⟨⟨false,482143748⟩,⟨false,483394031⟩⟩, ⟨⟨true,50434935⟩,⟨true,50276957⟩⟩,
        ⟨⟨false,5327983⟩,⟨false,5347850⟩⟩, ⟨⟨true,574311⟩,⟨true,571641⟩⟩,
        ⟨⟨false,61842⟩,⟨false,62413⟩⟩, ⟨⟨true,6966⟩,⟨true,6643⟩⟩,
        ⟨⟨false,620⟩,⟨false,916⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5683971928155⟩,⟨false,5685501433863⟩⟩,
        ⟨⟨true,505889210848⟩,⟨true,505427706655⟩⟩,
        ⟨⟨false,47944022671⟩,⟨false,48015531090⟩⟩, ⟨⟨true,4759304035⟩,⟨true,4749598772⟩⟩,
        ⟨⟨false,484818235⟩,⟨false,486073006⟩⟩, ⟨⟨true,50722596⟩,⟨true,50563968⟩⟩,
        ⟨⟨false,5359097⟩,⟨false,5379048⟩⟩, ⟨⟨true,577720⟩,⟨true,575038⟩⟩,
        ⟨⟨false,62225⟩,⟨false,62785⟩⟩, ⟨⟨true,7008⟩,⟨true,6682⟩⟩,
        ⟨⟨false,626⟩,⟨false,923⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5924909808639⟩,⟨false,5926463883930⟩⟩, [
        ⟨⟨false,5900899985027⟩,⟨false,5902471931093⟩⟩,
        ⟨⟨true,509305634834⟩,⟨true,508829842078⟩⟩,
        ⟨⟨false,47844803355⟩,⟨false,47916885765⟩⟩, ⟨⟨true,4737697959⟩,⟨true,4727993296⟩⟩,
        ⟨⟨false,482238296⟩,⟨false,483489573⟩⟩, ⟨⟨true,50437501⟩,⟨true,50279451⟩⟩,
        ⟨⟨false,5328026⟩,⟨false,5347942⟩⟩, ⟨⟨true,574343⟩,⟨true,571625⟩⟩,
        ⟨⟨false,61826⟩,⟨false,62445⟩⟩, ⟨⟨true,6998⟩,⟨true,6627⟩⟩,
        ⟨⟨false,604⟩,⟨false,948⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5924909808639⟩,⟨false,5926463883930⟩⟩,
        ⟨⟨true,511678251925⟩,⟨true,511202682041⟩⟩,
        ⟨⟨false,48086841913⟩,⟨false,48159047897⟩⟩, ⟨⟨true,4762962785⟩,⟨true,4753230438⟩⟩,
        ⟨⟨false,484912819⟩,⟨false,486168580⟩⟩, ⟨⟨true,50725163⟩,⟨true,50566463⟩⟩,
        ⟨⟨false,5359140⟩,⟨false,5379140⟩⟩, ⟨⟨true,577752⟩,⟨true,575022⟩⟩,
        ⟨⟨false,62209⟩,⟨false,62817⟩⟩, ⟨⟨true,7040⟩,⟨true,6666⟩⟩,
        ⟨⟨false,610⟩,⟨false,955⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6091588050458⟩,⟨false,6093152827760⟩⟩, [
        ⟨⟨false,6067569815184⟩,⟨false,6069152524600⟩⟩,
        ⟨⟨true,510820220536⟩,⟨true,510335008407⟩⟩,
        ⟨⟨false,47861467063⟩,⟨false,47933744736⟩⟩, ⟨⟨true,4737905713⟩,⟨true,4728197469⟩⟩,
        ⟨⟨false,482240930⟩,⟨false,483492304⟩⟩, ⟨⟨true,50437565⟩,⟨true,50279466⟩⟩,
        ⟨⟨false,5328010⟩,⟨false,5347974⟩⟩, ⟨⟨true,574375⟩,⟨true,571609⟩⟩,
        ⟨⟨false,61810⟩,⟨false,62477⟩⟩, ⟨⟨true,7030⟩,⟨true,6611⟩⟩,
        ⟨⟨false,588⟩,⟨false,980⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6091588050458⟩,⟨false,6093152827760⟩⟩,
        ⟨⟨true,513192940595⟩,⟨true,512707951373⟩⟩,
        ⟨⟨false,48103506954⟩,⟨false,48175908215⟩⟩, ⟨⟨true,4763170556⟩,⟨true,4753434630⟩⟩,
        ⟨⟨false,484915453⟩,⟨false,486171312⟩⟩, ⟨⟨true,50725227⟩,⟨true,50566478⟩⟩,
        ⟨⟨false,5359124⟩,⟨false,5379172⟩⟩, ⟨⟨true,577784⟩,⟨true,575006⟩⟩,
        ⟨⟨false,62193⟩,⟨false,62849⟩⟩, ⟨⟨true,7072⟩,⟨true,6650⟩⟩,
        ⟨⟨false,594⟩,⟨false,987⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6205935493334⟩,⟨false,6207507570144⟩⟩, [
        ⟨⟨false,6181914154267⟩,⟨false,6183504193607⟩⟩,
        ⟨⟨true,510143475744⟩,⟨true,509651874193⟩⟩,
        ⟨⟨false,47867601512⟩,⟨false,47939964319⟩⟩, ⟨⟨true,4737843010⟩,⟨true,4728133481⟩⟩,
        ⟨⟨false,482241599⟩,⟨false,483493035⟩⟩, ⟨⟨true,50437578⟩,⟨true,50279431⟩⟩,
        ⟨⟨false,5327994⟩,⟨false,5348006⟩⟩, ⟨⟨true,574392⟩,⟨true,571578⟩⟩,
        ⟨⟨false,61794⟩,⟨false,62509⟩⟩, ⟨⟨true,7047⟩,⟨true,6580⟩⟩,
        ⟨⟨false,572⟩,⟨false,1012⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6205935493334⟩,⟨false,6207507570144⟩⟩,
        ⟨⟨true,512516163988⟩,⟨true,512024785626⟩⟩,
        ⟨⟨false,48109641751⟩,⟨false,48182128146⟩⟩, ⟨⟨true,4763107850⟩,⟨true,4753370638⟩⟩,
        ⟨⟨false,484916122⟩,⟨false,486172043⟩⟩, ⟨⟨true,50725240⟩,⟨true,50566443⟩⟩,
        ⟨⟨false,5359108⟩,⟨false,5379204⟩⟩, ⟨⟨true,577801⟩,⟨true,574975⟩⟩,
        ⟨⟨false,62177⟩,⟨false,62881⟩⟩, ⟨⟨true,7089⟩,⟨true,6619⟩⟩,
        ⟨⟨false,578⟩,⟨false,1019⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6283729583414⟩,⟨false,6285309907211⟩⟩, [
        ⟨⟨false,6259690287458⟩,⟨false,6261288658174⟩⟩,
        ⟨⟨true,508510870279⟩,⟨true,508014872493⟩⟩,
        ⟨⟨false,47903338192⟩,⟨false,47975876843⟩⟩, ⟨⟨true,4737030687⟩,⟨true,4727315044⟩⟩,
        ⟨⟨false,482260673⟩,⟨false,483512327⟩⟩, ⟨⟨true,50437139⟩,⟨true,50278941⟩⟩,
        ⟨⟨false,5327984⟩,⟨false,5348044⟩⟩, ⟨⟨true,574408⟩,⟨true,571546⟩⟩,
        ⟨⟨false,61778⟩,⟨false,62541⟩⟩, ⟨⟨true,7063⟩,⟨true,6548⟩⟩,
        ⟨⟨false,556⟩,⟨false,1044⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6283729583414⟩,⟨false,6285309907211⟩⟩,
        ⟨⟨true,510883150223⟩,⟨true,510387376738⟩⟩,
        ⟨⟨false,48145388026⟩,⟨false,48218050258⟩⟩, ⟨⟨true,4762295296⟩,⟨true,4752551969⟩⟩,
        ⟨⟨false,484935199⟩,⟨false,486191343⟩⟩, ⟨⟨true,50724800⟩,⟨true,50565953⟩⟩,
        ⟨⟨false,5359098⟩,⟨false,5379242⟩⟩, ⟨⟨true,577817⟩,⟨true,574943⟩⟩,
        ⟨⟨false,62161⟩,⟨false,62913⟩⟩, ⟨⟨true,7105⟩,⟨true,6587⟩⟩,
        ⟨⟨false,562⟩,⟨false,1051⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6336216193719⟩,⟨false,6337804311579⟩⟩, [
        ⟨⟨false,6312142051197⟩,⟨false,6313748313927⟩⟩,
        ⟨⟨true,506615782374⟩,⟨true,506116724329⟩⟩,
        ⟨⟨false,47972803869⟩,⟨false,48045552744⟩⟩, ⟨⟨true,4734448373⟩,⟨true,4724721269⟩⟩,
        ⟨⟨false,482357944⟩,⟨false,483610216⟩⟩, ⟨⟨true,50433451⟩,⟨true,50275178⟩⟩,
        ⟨⟨false,5328104⟩,⟨false,5348213⟩⟩, ⟨⟨true,574424⟩,⟨true,571514⟩⟩,
        ⟨⟨false,61762⟩,⟨false,62573⟩⟩, ⟨⟨true,7079⟩,⟨true,6516⟩⟩,
        ⟨⟨false,540⟩,⟨false,1076⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6336216193719⟩,⟨false,6337804311579⟩⟩,
        ⟨⟨true,508986766938⟩,⟨true,508487934986⟩⟩,
        ⟨⟨false,48214902516⟩,⟨false,48287774965⟩⟩, ⟨⟨true,4759711124⟩,⟨true,4749956328⟩⟩,
        ⟨⟨false,485032540⟩,⟨false,486289304⟩⟩, ⟨⟨true,50721108⟩,⟨true,50562186⟩⟩,
        ⟨⟨false,5359218⟩,⟨false,5379411⟩⟩, ⟨⟨true,577833⟩,⟨true,574911⟩⟩,
        ⟨⟨false,62145⟩,⟨false,62945⟩⟩, ⟨⟨true,7121⟩,⟨true,6555⟩⟩,
        ⟨⟨false,546⟩,⟨false,1083⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6371334391306⟩,⟨false,6372929227047⟩⟩, [
        ⟨⟨false,6347213573879⟩,⟨false,6348826644890⟩⟩,
        ⟨⟨true,504815389846⟩,⟨true,504314179921⟩⟩,
        ⟨⟨false,48065895786⟩,⟨false,48138852214⟩⟩, ⟨⟨true,4729600190⟩,⟨true,4719857540⟩⟩,
        ⟨⟨false,482612195⟩,⟨false,483865573⟩⟩, ⟨⟨true,50420047⟩,⟨true,50261656⟩⟩,
        ⟨⟨false,5328794⟩,⟨false,5348956⟩⟩, ⟨⟨true,574409⟩,⟨true,571451⟩⟩,
        ⟨⟨false,61746⟩,⟨false,62605⟩⟩, ⟨⟨true,7095⟩,⟨true,6484⟩⟩,
        ⟨⟨false,524⟩,⟨false,1108⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6371334391306⟩,⟨false,6372929227047⟩⟩,
        ⟨⟨true,507183943706⟩,⟨true,506682961965⟩⟩,
        ⟨⟨false,48308121923⟩,⟨false,48381201931⟩⟩, ⟨⟨true,4754856210⟩,⟨true,4745085861⟩⟩,
        ⟨⟨false,485287151⟩,⟨false,486545019⟩⟩, ⟨⟨true,50707687⟩,⟨true,50548647⟩⟩,
        ⟨⟨false,5359910⟩,⟨false,5380156⟩⟩, ⟨⟨true,577818⟩,⟨true,574848⟩⟩,
        ⟨⟨false,62129⟩,⟨false,62977⟩⟩, ⟨⟨true,7137⟩,⟨true,6523⟩⟩,
        ⟨⟨false,530⟩,⟨false,1115⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6394636631815⟩,⟨false,6396236929662⟩⟩, [
        ⟨⟨false,6370463878246⟩,⟨false,6372082485391⟩⟩,
        ⟨⟨true,503266810250⟩,⟨true,502764075572⟩⟩,
        ⟨⟨false,48169483221⟩,⟨false,48242625968⟩⟩, ⟨⟨true,4722640903⟩,⟨true,4712880302⟩⟩,
        ⟨⟨false,483081734⟩,⟨false,484336713⟩⟩, ⟨⟨true,50388255⟩,⟨true,50229686⟩⟩,
        ⟨⟨false,5330936⟩,⟨false,5351153⟩⟩, ⟨⟨true,574286⟩,⟨true,571280⟩⟩,
        ⟨⟨false,61732⟩,⟨false,62639⟩⟩, ⟨⟨true,7111⟩,⟨true,6452⟩⟩,
        ⟨⟨false,508⟩,⟨false,1140⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6394636631815⟩,⟨false,6396236929662⟩⟩,
        ⟨⟨true,505631874989⟩,⟨true,505129370501⟩⟩,
        ⟨⟨false,48411944778⟩,⟨false,48485211149⟩⟩, ⟨⟨true,4747880968⟩,⟨true,4738092660⟩⟩,
        ⟨⟨false,485757776⟩,⟨false,487017250⟩⟩, ⟨⟨true,50675819⟩,⟨true,50516603⟩⟩,
        ⟨⟨false,5362056⟩,⟨false,5382361⟩⟩, ⟨⟨true,577695⟩,⟨true,574676⟩⟩,
        ⟨⟨false,62115⟩,⟨false,63011⟩⟩, ⟨⟨true,7153⟩,⟨true,6491⟩⟩,
        ⟨⟨false,514⟩,⟨false,1147⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6409970259442⟩,⟨false,6411574817336⟩⟩, [
        ⟨⟨false,6385745902759⟩,⟨false,6387368825796⟩⟩,
        ⟨⟨true,502014624685⟩,⟨true,501510793734⟩⟩,
        ⟨⟨false,48272378848⟩,⟨false,48345679822⟩⟩, ⟨⟨true,4714161157⟩,⟨true,4704382024⟩⟩,
        ⟨⟨false,483782568⟩,⟨false,485039543⟩⟩, ⟨⟨true,50330187⟩,⟨true,50171374⟩⟩,
        ⟨⟨false,5335742⟩,⟨false,5356027⟩⟩, ⟨⟨true,573908⟩,⟨true,570852⟩⟩,
        ⟨⟨false,61742⟩,⟨false,62697⟩⟩, ⟨⟨true,7127⟩,⟨true,6420⟩⟩,
        ⟨⟨false,492⟩,⟨false,1172⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6409970259442⟩,⟨false,6411574817336⟩⟩,
        ⟨⟨true,504375436704⟩,⟨true,503871837812⟩⟩,
        ⟨⟨false,48515191884⟩,⟨false,48588616564⟩⟩, ⟨⟨true,4739372089⟩,⟨true,4729565220⟩⟩,
        ⟨⟨false,486461033⟩,⟨false,487722504⟩⟩, ⟨⟨true,50617549⟩,⟨true,50458089⟩⟩,
        ⟨⟨false,5366876⟩,⟨false,5387251⟩⟩, ⟨⟨true,577316⟩,⟨true,574247⟩⟩,
        ⟨⟨false,62125⟩,⟨false,63069⟩⟩, ⟨⟨true,7169⟩,⟨true,6459⟩⟩,
        ⟨⟨false,498⟩,⟨false,1179⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6419976568513⟩,⟨false,6421584344004⟩⟩, [
        ⟨⟨false,6395704774041⟩,⟨false,6397330954103⟩⟩,
        ⟨⟨true,501045277289⟩,⟨true,500540645197⟩⟩,
        ⟨⟨false,48366923364⟩,⟨false,48440353857⟩⟩, ⟨⟨true,4704920812⟩,⟨true,4695123880⟩⟩,
        ⟨⟨false,484687542⟩,⟨false,485946764⟩⟩, ⟨⟨true,50241397⟩,⟨true,50082270⟩⟩,
        ⟨⟨false,5344452⟩,⟨false,5364815⟩⟩, ⟨⟨true,573073⟩,⟨true,569964⟩⟩,
        ⟨⟨false,61803⟩,⟨false,62806⟩⟩, ⟨⟨true,7143⟩,⟨true,6388⟩⟩,
        ⟨⟨false,476⟩,⟨false,1204⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6419976568513⟩,⟨false,6421584344004⟩⟩,
        ⟨⟨true,503401452859⟩,⟨true,502897054215⟩⟩,
        ⟨⟨false,48610190478⟩,⟨false,48683744803⟩⟩, ⟨⟨true,4730087181⟩,⟨true,4720262475⟩⟩,
        ⟨⟨false,487370391⟩,⟨false,488634111⟩⟩, ⟨⟨true,50528326⟩,⟨true,50368554⟩⟩,
        ⟨⟨false,5375629⟩,⟨false,5396082⟩⟩, ⟨⟨true,576475⟩,⟨true,573353⟩⟩,
        ⟨⟨false,62186⟩,⟨false,63178⟩⟩, ⟨⟨true,7185⟩,⟨true,6427⟩⟩,
        ⟨⟨false,482⟩,⟨false,1211⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6426452238105⟩,⟨false,6428062381114⟩⟩, [
        ⟨⟨false,6402139278291⟩,⟨false,6403767852016⟩⟩,
        ⟨⟨true,500319502276⟩,⟨true,499814287102⟩⟩,
        ⟨⟨false,48448912691⟩,⟨false,48522446319⟩⟩, ⟨⟨true,4695644403⟩,⟨true,4685831281⟩⟩,
        ⟨⟨false,485738708⟩,⟨false,487000299⟩⟩, ⟨⟨true,50122114⟩,⟨true,49962625⟩⟩,
        ⟨⟨false,5357989⟩,⟨false,5378442⟩⟩, ⟨⟨true,571553⟩,⟨true,568391⟩⟩,
        ⟨⟨false,61955⟩,⟨false,63008⟩⟩, ⟨⟨true,7147⟩,⟨true,6344⟩⟩,
        ⟨⟨false,460⟩,⟨false,1236⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6426452238105⟩,⟨false,6428062381114⟩⟩,
        ⟨⟨true,502671020208⟩,⟨true,502166039327⟩⟩,
        ⟨⟨false,48692707592⟩,⟨false,48766365235⟩⟩, ⟨⟨true,4720750869⟩,⟨true,4710909927⟩⟩,
        ⟨⟨false,488428370⟩,⟨false,489694465⟩⟩, ⟨⟨true,50408269⟩,⟨true,50248132⟩⟩,
        ⟨⟨false,5389254⟩,⟨false,5409799⟩⟩, ⟨⟨true,574945⟩,⟨true,571770⟩⟩,
        ⟨⟨false,62340⟩,⟨false,63380⟩⟩, ⟨⟨true,7189⟩,⟨true,6383⟩⟩,
        ⟨⟨false,466⟩,⟨false,1243⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5087913102986⟩,⟨false,5094039899496⟩⟩, [
        ⟨⟨false,5058004725040⟩,⟨false,5064136569501⟩⟩,
        ⟨⟨true,549550315300⟩,⟨true,548461767639⟩⟩,
        ⟨⟨false,59552380237⟩,⟨false,59717207144⟩⟩, ⟨⟨true,6497940452⟩,⟨true,6474879916⟩⟩,
        ⟨⟨false,704916177⟩,⟨false,707993979⟩⟩, ⟨⟨true,77242027⟩,⟨true,76843804⟩⟩,
        ⟨⟨false,8387585⟩,⟨false,8438021⟩⟩, ⟨⟨true,922966⟩,⟨true,916659⟩⟩,
        ⟨⟨false,100289⟩,⟨false,101101⟩⟩, ⟨⟨true,11107⟩,⟨true,10968⟩⟩,
        ⟨⟨false,1178⟩,⟨false,1242⟩⟩, ⟨⟨true,159⟩,⟨true,106⟩⟩], [
        ⟨⟨false,5087913102986⟩,⟨false,5094039899496⟩⟩,
        ⟨⟨true,552804178866⟩,⟨true,551713604386⟩⟩,
        ⟨⟨false,59906408394⟩,⟨false,60071740115⟩⟩, ⟨⟨true,6536620229⟩,⟨true,6513473276⟩⟩,
        ⟨⟨false,709128724⟩,⟨false,712219430⟩⟩, ⟨⟨true,77704212⟩,⟨true,77304194⟩⟩,
        ⟨⟨false,8437963⟩,⟨false,8488636⟩⟩, ⟨⟨true,928518⟩,⟨true,922177⟩⟩,
        ⟨⟨false,100898⟩,⟨false,101708⟩⟩, ⟨⟨true,11172⟩,⟨true,11034⟩⟩,
        ⟨⟨false,1186⟩,⟨false,1250⟩⟩, ⟨⟨true,160⟩,⟨true,107⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8322666065069⟩,⟨false,8332206982479⟩⟩, [
        ⟨⟨false,8278303503964⟩,⟨false,8287855605898⟩⟩,
        ⟨⟨true,854382618815⟩,⟨true,852714973422⟩⟩,
        ⟨⟨false,88349832976⟩,⟨false,88594093918⟩⟩, ⟨⟨true,9238352172⟩,⟨true,9205387126⟩⟩,
        ⟨⟨false,964269522⟩,⟨false,968517148⟩⟩, ⟨⟨true,102052202⟩,⟨true,101520500⟩⟩,
        ⟨⟨false,10739452⟩,⟨false,10804783⟩⟩, ⟨⟨true,1149135⟩,⟨true,1141165⟩⟩,
        ⟨⟨false,121741⟩,⟨false,122761⟩⟩, ⟨⟨true,13205⟩,⟨true,13000⟩⟩,
        ⟨⟨false,1351⟩,⟨false,1468⟩⟩, ⟨⟨true,203⟩,⟨true,99⟩⟩], [
        ⟨⟨false,8322666065069⟩,⟨false,8332206982479⟩⟩,
        ⟨⟨true,859007611295⟩,⟨true,857337332068⟩⟩,
        ⟨⟨false,88834039173⟩,⟨false,89078977295⟩⟩, ⟨⟨true,9289445586⟩,⟨true,9256366634⟩⟩,
        ⟨⟨false,969662576⟩,⟨false,973926797⟩⟩, ⟨⟨true,102627544⟩,⟨true,102093588⟩⟩,
        ⟨⟨false,10800603⟩,⟨false,10866232⟩⟩, ⟨⟨true,1155727⟩,⟨true,1147715⟩⟩,
        ⟨⟨false,122450⟩,⟨false,123471⟩⟩, ⟨⟨true,13282⟩,⟨true,13075⟩⟩,
        ⟨⟨false,1359⟩,⟨false,1476⟩⟩, ⟨⟨true,204⟩,⟨true,100⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10362081478413⟩,⟨false,10373471701067⟩⟩, [
        ⟨⟨false,10311102528067⟩,⟨false,10322508703002⟩⟩,
        ⟨⟨true,1018212342783⟩,⟨true,1016242413106⟩⟩,
        ⟨⟨false,101537691331⟩,⟨false,101818924090⟩⟩,
        ⟨⟨true,10308553597⟩,⟨true,10271561423⟩⟩, ⟨⟨false,1050673248⟩,⟨false,1055333030⟩⟩,
        ⟨⟨true,109111628⟩,⟨true,108539318⟩⟩, ⟨⟨false,11310914⟩,⟨false,11380174⟩⟩,
        ⟨⟨true,1196153⟩,⟨true,1187782⟩⟩, ⟨⟨false,125533⟩,⟨false,126635⟩⟩,
        ⟨⟨true,13546⟩,⟨true,13289⟩⟩, ⟨⟨false,1351⟩,⟨false,1517⟩⟩, ⟨⟨true,235⟩,⟨true,83⟩⟩], [
        ⟨⟨false,10362081478413⟩,⟨false,10373471701067⟩⟩,
        ⟨⟨true,1023372376753⟩,⟨true,1021399678235⟩⟩,
        ⟨⟨false,102065247137⟩,⟨false,102347210981⟩⟩,
        ⟨⟨true,10363176388⟩,⟨true,10326062372⟩⟩, ⟨⟨false,1056353020⟩,⟨false,1061030343⟩⟩,
        ⟨⟨true,109710471⟩,⟨true,109135803⟩⟩, ⟨⟨false,11373980⟩,⟨false,11443544⟩⟩,
        ⟨⟨true,1202905⟩,⟨true,1194492⟩⟩, ⟨⟨false,126254⟩,⟨false,127356⟩⟩,
        ⟨⟨true,13624⟩,⟨true,13365⟩⟩, ⟨⟨false,1359⟩,⟨false,1525⟩⟩, ⟨⟨true,236⟩,⟨true,84⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11637149689648⟩,⟨false,11649506645995⟩⟩, [
        ⟨⟨false,11583352869530⟩,⟨false,11595728843815⟩⟩,
        ⟨⟨true,1102754057233⟩,⟨true,1100628841672⟩⟩,
        ⟨⟨false,107155783949⟩,⟨false,107453558247⟩⟩,
        ⟨⟨true,10685477029⟩,⟨true,10646955081⟩⟩, ⟨⟨false,1075845739⟩,⟨false,1080637270⟩⟩,
        ⟨⟨true,110816319⟩,⟨true,110233099⟩⟩, ⟨⟨false,11425249⟩,⟨false,11495414⟩⟩,
        ⟨⟨true,1203987⟩,⟨true,1195506⟩⟩, ⟨⟨false,126034⟩,⟨false,127191⟩⟩,
        ⟨⟨true,13607⟩,⟨true,13301⟩⟩, ⟨⟨false,1335⟩,⟨false,1549⟩⟩, ⟨⟨true,267⟩,⟨true,67⟩⟩], [
        ⟨⟨false,11637149689648⟩,⟨false,11649506645995⟩⟩,
        ⟨⟨true,1108102386869⟩,⟨true,1105974394172⟩⟩,
        ⟨⟨false,107695965677⟩,⟨false,107994486234⟩⟩,
        ⟨⟨true,10740951420⟩,⟨true,10702305602⟩⟩, ⟨⟨false,1081582869⟩,⟨false,1086392147⟩⟩,
        ⟨⟨true,111419062⟩,⟨true,110833468⟩⟩, ⟨⟨false,11488581⟩,⟨false,11559051⟩⟩,
        ⟨⟨true,1210757⟩,⟨true,1202234⟩⟩, ⟨⟨false,126755⟩,⟨false,127914⟩⟩,
        ⟨⟨true,13685⟩,⟨true,13377⟩⟩, ⟨⟨false,1343⟩,⟨false,1557⟩⟩, ⟨⟨true,268⟩,⟨true,68⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12427690476925⟩,⟨false,12440529386387⟩⟩, [
        ⟨⟨false,12372810968941⟩,⟨false,12385670596787⟩⟩,
        ⟨⟨true,1143988874580⟩,⟨true,1141785037040⟩⟩,
        ⟨⟨false,109314438863⟩,⟨false,109619224571⟩⟩,
        ⟨⟨true,10799895167⟩,⟨true,10760846313⟩⟩, ⟨⟨false,1081888821⟩,⟨false,1086716918⟩⟩,
        ⟨⟨true,111141147⟩,⟨true,110555475⟩⟩, ⟨⟨false,11442519⟩,⟨false,11512875⟩⟩,
        ⟨⟨true,1204953⟩,⟨true,1196414⟩⟩, ⟨⟨false,126060⟩,⟨false,127267⟩⟩,
        ⟨⟨true,13639⟩,⟨true,13285⟩⟩, ⟨⟨false,1319⟩,⟨false,1581⟩⟩, ⟨⟨true,299⟩,⟨true,51⟩⟩], [
        ⟨⟨false,12427690476925⟩,⟨false,12440529386387⟩⟩,
        ⟨⟨true,1149394316613⟩,⟨true,1147187712532⟩⟩,
        ⟨⟨false,109857651563⟩,⟨false,110163187277⟩⟩,
        ⟨⟨true,10855531696⟩,⟨true,10816358532⟩⟩, ⟨⟨false,1087634624⟩,⟨false,1092480504⟩⟩,
        ⟨⟨true,111744361⟩,⟨true,111156313⟩⟩, ⟨⟨false,11505879⟩,⟨false,11576536⟩⟩,
        ⟨⟨true,1211723⟩,⟨true,1203142⟩⟩, ⟨⟨false,126781⟩,⟨false,127990⟩⟩,
        ⟨⟨true,13717⟩,⟨true,13361⟩⟩, ⟨⟨false,1327⟩,⟨false,1589⟩⟩, ⟨⟨true,300⟩,⟨true,52⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12913737498893⟩,⟨false,12926800566347⟩⟩, [
        ⟨⟨false,12858504678514⟩,⟨false,12871589272983⟩⟩,
        ⟨⟨true,1162414759766⟩,⟨true,1160171433347⟩⟩,
        ⟨⟨false,110018614757⟩,⟨false,110326146264⟩⟩,
        ⟨⟨true,10827318919⟩,⟨true,10788114107⟩⟩, ⟨⟨false,1082955641⟩,⟨false,1087791883⟩⟩,
        ⟨⟨true,111183705⟩,⟨true,110597598⟩⟩, ⟨⟨false,11444174⟩,⟨false,11514597⟩⟩,
        ⟨⟨true,1205045⟩,⟨true,1196458⟩⟩, ⟨⟨false,126044⟩,⟨false,127299⟩⟩,
        ⟨⟨true,13671⟩,⟨true,13269⟩⟩, ⟨⟨false,1303⟩,⟨false,1613⟩⟩, ⟨⟨true,331⟩,⟨true,35⟩⟩], [
        ⟨⟨false,12913737498893⟩,⟨false,12926800566347⟩⟩,
        ⟨⟨true,1167833876914⟩,⟨true,1165587790006⟩⟩,
        ⟨⟨false,110562362722⟩,⟨false,110870645019⟩⟩,
        ⟨⟨true,10882976662⟩,⟨true,10843647468⟩⟩, ⟨⟨false,1088702287⟩,⟨false,1093556317⟩⟩,
        ⟨⟨true,111786954⟩,⟨true,111198469⟩⟩, ⟨⟨false,11507537⟩,⟨false,11578259⟩⟩,
        ⟨⟨true,1211815⟩,⟨true,1203186⟩⟩, ⟨⟨false,126765⟩,⟨false,128022⟩⟩,
        ⟨⟨true,13749⟩,⟨true,13345⟩⟩, ⟨⟨false,1311⟩,⟨false,1621⟩⟩, ⟨⟨true,332⟩,⟨true,36⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13210081016295⟩,⟨false,13223236776981⟩⟩, [
        ⟨⟨false,13154763482277⟩,⟨false,13167941076085⟩⟩,
        ⟨⟨true,1169396762394⟩,⟨true,1167133519157⟩⟩,
        ⟨⟨false,110187243065⟩,⟨false,110495706784⟩⟩,
        ⟨⟨true,10831548817⟩,⟨true,10792309084⟩⟩, ⟨⟨false,1083062419⟩,⟨false,1087899893⟩⟩,
        ⟨⟨true,111186537⟩,⟨true,110600349⟩⟩, ⟨⟨false,11444224⟩,⟨false,11514696⟩⟩,
        ⟨⟨true,1205077⟩,⟨true,1196442⟩⟩, ⟨⟨false,126028⟩,⟨false,127331⟩⟩,
        ⟨⟨true,13703⟩,⟨true,13253⟩⟩, ⟨⟨false,1287⟩,⟨false,1645⟩⟩, ⟨⟨true,363⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13210081016295⟩,⟨false,13223236776981⟩⟩,
        ⟨⟨true,1174817985378⟩,⟨true,1172551983095⟩⟩,
        ⟨⟨false,110731044672⟩,⟨false,111040259307⟩⟩,
        ⟨⟨true,10887207959⟩,⟨true,10847843835⟩⟩, ⟨⟨false,1088809102⟩,⟨false,1093664363⟩⟩,
        ⟨⟨true,111789788⟩,⟨true,111201221⟩⟩, ⟨⟨false,11507587⟩,⟨false,11578358⟩⟩,
        ⟨⟨true,1211847⟩,⟨true,1203170⟩⟩, ⟨⟨false,126749⟩,⟨false,128054⟩⟩,
        ⟨⟨true,13781⟩,⟨true,13329⟩⟩, ⟨⟨false,1295⟩,⟨false,1653⟩⟩, ⟨⟨true,364⟩,⟨true,20⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13389255315854⟩,⟨false,13402440543846⟩⟩, [
        ⟨⟨false,13333928802129⟩,⟨false,13347135926190⟩⟩,
        ⟨⟨true,1171031137106⟩,⟨true,1168757611790⟩⟩,
        ⟨⟨false,110205032625⟩,⟨false,110513708831⟩⟩,
        ⟨⟨true,10831767221⟩,⟨true,10792523642⟩⟩, ⟨⟨false,1083065135⟩,⟨false,1087902712⟩⟩,
        ⟨⟨true,111186601⟩,⟨true,110600364⟩⟩, ⟨⟨false,11444208⟩,⟨false,11514728⟩⟩,
        ⟨⟨true,1205109⟩,⟨true,1196426⟩⟩, ⟨⟨false,126012⟩,⟨false,127363⟩⟩,
        ⟨⟨true,13735⟩,⟨true,13237⟩⟩, ⟨⟨false,1271⟩,⟨false,1677⟩⟩, ⟨⟨true,395⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13389255315854⟩,⟨false,13402440543846⟩⟩,
        ⟨⟨true,1176452468335⟩,⟨true,1174176183972⟩⟩,
        ⟨⟨false,110748835613⟩,⟨false,111058262740⟩⟩,
        ⟨⟨true,10887426383⟩,⟨true,10848058410⟩⟩, ⟨⟨false,1088811818⟩,⟨false,1093667182⟩⟩,
        ⟨⟨true,111789852⟩,⟨true,111201236⟩⟩, ⟨⟨false,11507571⟩,⟨false,11578390⟩⟩,
        ⟨⟨true,1211879⟩,⟨true,1203154⟩⟩, ⟨⟨false,126733⟩,⟨false,128086⟩⟩,
        ⟨⟨true,13813⟩,⟨true,13313⟩⟩, ⟨⟨false,1279⟩,⟨false,1685⟩⟩, ⟨⟨true,396⟩,⟨true,4⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13496676260193⟩,⟨false,13509878154808⟩⟩, [
        ⟨⟨false,13441347220036⟩,⟨false,13454571036792⟩⟩,
        ⟨⟨true,1170451503764⟩,⟨true,1168172006827⟩⟩,
        ⟨⟨false,110210023192⟩,⟨false,110518771644⟩⟩,
        ⟨⟨true,10831718813⟩,⟨true,10792474203⟩⟩, ⟨⟨false,1083065621⟩,⟨false,1087903255⟩⟩,
        ⟨⟨true,111186616⟩,⟨true,110600331⟩⟩, ⟨⟨false,11444192⟩,⟨false,11514760⟩⟩,
        ⟨⟨true,1205126⟩,⟨true,1196395⟩⟩, ⟨⟨false,125996⟩,⟨false,127395⟩⟩,
        ⟨⟨true,13752⟩,⟨true,13206⟩⟩, ⟨⟨false,1255⟩,⟨false,1709⟩⟩, ⟨⟨true,412⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13496676260193⟩,⟨false,13509878154808⟩⟩,
        ⟨⟨true,1175872810419⟩,⟨true,1173590554657⟩⟩,
        ⟨⟨false,110753826438⟩,⟨false,111063325809⟩⟩,
        ⟨⟨true,10887377972⟩,⟨true,10848008967⟩⟩, ⟨⟨false,1088812304⟩,⟨false,1093667725⟩⟩,
        ⟨⟨true,111789867⟩,⟨true,111201203⟩⟩, ⟨⟨false,11507555⟩,⟨false,11578422⟩⟩,
        ⟨⟨true,1211896⟩,⟨true,1203123⟩⟩, ⟨⟨false,126717⟩,⟨false,128118⟩⟩,
        ⟨⟨true,13830⟩,⟨true,13282⟩⟩, ⟨⟨false,1263⟩,⟨false,1717⟩⟩, ⟨⟨true,413⟩,⟨false,27⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13560536271823⟩,⟨false,13573758177906⟩⟩, [
        ⟨⟨false,13505193841171⟩,⟨false,13518437737366⟩⟩,
        ⟨⟨true,1169175223520⟩,⟨true,1166891725663⟩⟩,
        ⟨⟨false,110236658305⟩,⟨false,110545556083⟩⟩,
        ⟨⟨true,10831140796⟩,⟨true,10791891359⟩⟩, ⟨⟨false,1083078589⟩,⟨false,1087916398⟩⟩,
        ⟨⟨true,111186339⟩,⟨true,110600002⟩⟩, ⟨⟨false,11444178⟩,⟨false,11514794⟩⟩,
        ⟨⟨true,1205142⟩,⟨true,1196363⟩⟩, ⟨⟨false,125980⟩,⟨false,127427⟩⟩,
        ⟨⟨true,13768⟩,⟨true,13174⟩⟩, ⟨⟨false,1239⟩,⟨false,1741⟩⟩, ⟨⟨true,428⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13560536271823⟩,⟨false,13573758177906⟩⟩,
        ⟨⟨true,1174596239537⟩,⟨true,1172309983627⟩⟩,
        ⟨⟨false,110780468078⟩,⟨false,111090116774⟩⟩,
        ⟨⟨true,10886799806⟩,⟨true,10847425973⟩⟩, ⟨⟨false,1088825273⟩,⟨false,1093680874⟩⟩,
        ⟨⟨true,111789590⟩,⟨true,111200874⟩⟩, ⟨⟨false,11507541⟩,⟨false,11578456⟩⟩,
        ⟨⟨true,1211912⟩,⟨true,1203091⟩⟩, ⟨⟨false,126701⟩,⟨false,128150⟩⟩,
        ⟨⟨true,13846⟩,⟨true,13250⟩⟩, ⟨⟨false,1247⟩,⟨false,1749⟩⟩, ⟨⟨true,429⟩,⟨false,59⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13598183344008⟩,⟨false,13611423170959⟩⟩, [
        ⟨⟨false,13542817892991⟩,⟨false,13556079779826⟩⟩,
        ⟨⟨true,1167871114878⟩,⟨true,1165584819585⟩⟩,
        ⟨⟨false,110282526360⟩,⟨false,110591600287⟩⟩,
        ⟨⟨true,10829504176⟩,⟨true,10790245827⟩⟩, ⟨⟨false,1083137777⟩,⟨false,1087976045⟩⟩,
        ⟨⟨true,111184195⟩,⟨true,110597789⟩⟩, ⟨⟨false,11444235⟩,⟨false,11514899⟩⟩,
        ⟨⟨true,1205158⟩,⟨true,1196331⟩⟩, ⟨⟨false,125964⟩,⟨false,127459⟩⟩,
        ⟨⟨true,13784⟩,⟨true,13142⟩⟩, ⟨⟨false,1223⟩,⟨false,1773⟩⟩, ⟨⟨true,444⟩,⟨false,92⟩⟩], [
        ⟨⟨false,13598183344008⟩,⟨false,13611423170959⟩⟩,
        ⟨⟨true,1173291309570⟩,⟨true,1171002257259⟩⟩,
        ⟨⟨false,110826365848⟩,⟨false,111136190701⟩⟩,
        ⟨⟨true,10885162093⟩,⟨true,10845779351⟩⟩, ⟨⟨false,1088884498⟩,⟨false,1093740563⟩⟩,
        ⟨⟨true,111787443⟩,⟨true,111198660⟩⟩, ⟨⟨false,11507598⟩,⟨false,11578561⟩⟩,
        ⟨⟨true,1211928⟩,⟨true,1203059⟩⟩, ⟨⟨false,126685⟩,⟨false,128182⟩⟩,
        ⟨⟨true,13862⟩,⟨true,13218⟩⟩, ⟨⟨false,1231⟩,⟨false,1781⟩⟩, ⟨⟨true,445⟩,⟨false,91⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13620192105550⟩,⟨false,13633446086982⟩⟩, [
        ⟨⟨false,13564799539019⟩,⟨false,13578075635135⟩⟩,
        ⟨⟨true,1166784983974⟩,⟨true,1164496690448⟩⟩,
        ⟨⟨false,110336583177⟩,⟨false,110645827356⟩⟩,
        ⟨⟨true,10826794083⟩,⟨true,10787523797⟩⟩, ⟨⟨false,1083274606⟩,⟨false,1088113681⟩⟩,
        ⟨⟨true,111177260⟩,⟨true,110590760⟩⟩, ⟨⟨false,11444567⟩,⟨false,11515281⟩⟩,
        ⟨⟨true,1205164⟩,⟨true,1196289⟩⟩, ⟨⟨false,125948⟩,⟨false,127491⟩⟩,
        ⟨⟨true,13800⟩,⟨true,13110⟩⟩, ⟨⟨false,1207⟩,⟨false,1805⟩⟩, ⟨⟨true,460⟩,⟨false,124⟩⟩], [
        ⟨⟨false,13620192105550⟩,⟨false,13633446086982⟩⟩,
        ⟨⟨true,1172203819312⟩,⟨true,1169912769675⟩⟩,
        ⟨⟨false,110880491303⟩,⟨false,111190486451⟩⟩,
        ⟨⟨true,10882448510⟩,⟨true,10843053824⟩⟩, ⟨⟨false,1089021502⟩,⟨false,1093878379⟩⟩,
        ⟨⟨true,111780498⟩,⟨true,111191619⟩⟩, ⟨⟨false,11507930⟩,⟨false,11578945⟩⟩,
        ⟨⟨true,1211934⟩,⟨true,1203017⟩⟩, ⟨⟨false,126669⟩,⟨false,128214⟩⟩,
        ⟨⟨true,13878⟩,⟨true,13186⟩⟩, ⟨⟨false,1215⟩,⟨false,1813⟩⟩, ⟨⟨true,461⟩,⟨false,123⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13632951268590⟩,⟨false,13646215644743⟩⟩, [
        ⟨⟨false,13577532235520⟩,⟨false,13590818762741⟩⟩,
        ⟨⟨true,1165967085720⟩,⟨true,1163677337879⟩⟩,
        ⟨⟨false,110389349260⟩,⟨false,110698743135⟩⟩,
        ⟨⟨true,10823375006⟩,⟨true,10784091413⟩⟩, ⟨⟨false,1083497103⟩,⟨false,1088337305⟩⟩,
        ⟨⟨true,111162743⟩,⟨true,110576104⟩⟩, ⟨⟨false,11445498⟩,⟨false,11516266⟩⟩,
        ⟨⟨true,1205124⟩,⟨true,1196201⟩⟩, ⟨⟨false,125932⟩,⟨false,127523⟩⟩,
        ⟨⟨true,13816⟩,⟨true,13078⟩⟩, ⟨⟨false,1191⟩,⟨false,1837⟩⟩, ⟨⟨true,476⟩,⟨false,156⟩⟩], [
        ⟨⟨false,13632951268590⟩,⟨false,13646215644743⟩⟩,
        ⟨⟨true,1171384206069⟩,⟨true,1169091702720⟩⟩,
        ⟨⟨false,110933368996⟩,⟨false,111243513918⟩⟩,
        ⟨⟨true,10879022138⟩,⟨true,10839614131⟩⟩, ⟨⟨false,1089244480⟩,⟨false,1094102484⟩⟩,
        ⟨⟨true,111765946⟩,⟨true,111176934⟩⟩, ⟨⟨false,11508862⟩,⟨false,11579930⟩⟩,
        ⟨⟨true,1211894⟩,⟨true,1202929⟩⟩, ⟨⟨false,126653⟩,⟨false,128246⟩⟩,
        ⟨⟨true,13894⟩,⟨true,13154⟩⟩, ⟨⟨false,1199⟩,⟨false,1845⟩⟩, ⟨⟨true,477⟩,⟨false,155⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13640286451558⟩,⟨false,13653558094665⟩⟩, [
        ⟨⟨false,13584844377819⟩,⟨false,13598138192599⟩⟩,
        ⟨⟨true,1165388426378⟩,⟨true,1163097623363⟩⟩,
        ⟨⟨false,110435274798⟩,⟨false,110744792743⟩⟩,
        ⟨⟨true,10819719544⟩,⟨true,10780422702⟩⟩, ⟨⟨false,1083788899⟩,⟨false,1088630448⟩⟩,
        ⟨⟨true,111139403⟩,⟨true,110552593⟩⟩, ⟨⟨false,11447349⟩,⟨false,11518177⟩⟩,
        ⟨⟨true,1204998⟩,⟨true,1196025⟩⟩, ⟨⟨false,125919⟩,⟨false,127558⟩⟩,
        ⟨⟨true,13832⟩,⟨true,13046⟩⟩, ⟨⟨false,1175⟩,⟨false,1869⟩⟩, ⟨⟨true,492⟩,⟨false,188⟩⟩], [
        ⟨⟨false,13640286451558⟩,⟨false,13653558094665⟩⟩,
        ⟨⟨true,1170803712732⟩,⟨true,1168510154255⟩⟩,
        ⟨⟨false,110979440933⟩,⟨false,111289710066⟩⟩,
        ⟨⟨true,10875354953⟩,⟨true,10835933679⟩⟩, ⟨⟨false,1089537218⟩,⟨false,1094396569⟩⟩,
        ⟨⟨true,111742532⟩,⟨true,111153347⟩⟩, ⟨⟨false,11510720⟩,⟨false,11581847⟩⟩,
        ⟨⟨true,1211767⟩,⟨true,1202751⟩⟩, ⟨⟨false,126640⟩,⟨false,128281⟩⟩,
        ⟨⟨true,13910⟩,⟨true,13122⟩⟩, ⟨⟨false,1183⟩,⟨false,1877⟩⟩, ⟨⟨true,493⟩,⟨false,187⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13644468238448⟩,⟨false,13657744779121⟩⟩, [
        ⟨⟨false,13589007618287⟩,⟨false,13602306340066⟩⟩,
        ⟨⟨true,1164996612614⟩,⟨true,1162705058172⟩⟩,
        ⟨⟨false,110472225824⟩,⟨false,110781842658⟩⟩,
        ⟨⟨true,10816227628⟩,⟨true,10776918554⟩⟩, ⟨⟨false,1084119568⟩,⟨false,1088962570⟩⟩,
        ⟨⟨true,111108048⟩,⟨true,110521028⟩⟩, ⟨⟨false,11450309⟩,⟨false,11521201⟩⟩,
        ⟨⟨true,1204738⟩,⟨true,1195715⟩⟩, ⟨⟨false,125923⟩,⟨false,127610⟩⟩,
        ⟨⟨true,13848⟩,⟨true,13014⟩⟩, ⟨⟨false,1159⟩,⟨false,1901⟩⟩, ⟨⟨true,508⟩,⟨false,220⟩⟩], [
        ⟨⟨false,13644468238448⟩,⟨false,13657744779121⟩⟩,
        ⟨⟨true,1170410146242⟩,⟨true,1168115835883⟩⟩,
        ⟨⟨false,111016557946⟩,⟨false,111326926139⟩⟩,
        ⟨⟨true,10871847284⟩,⟨true,10832413753⟩⟩, ⟨⟨false,1089869385⟩,⟨false,1094730194⟩⟩,
        ⟨⟨true,111711032⟩,⟨true,111121641⟩⟩, ⟨⟨false,11513695⟩,⟨false,11584887⟩⟩,
        ⟨⟨true,1211505⟩,⟨true,1202440⟩⟩, ⟨⟨false,126644⟩,⟨false,128333⟩⟩,
        ⟨⟨true,13926⟩,⟨true,13090⟩⟩, ⟨⟨false,1167⟩,⟨false,1909⟩⟩, ⟨⟨true,509⟩,⟨false,219⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13646832388416⟩,⟨false,13660112135097⟩⟩, [
        ⟨⟨false,13591357681464⟩,⟨false,13604659611721⟩⟩,
        ⟨⟨true,1164740072377⟩,⟨true,1162447994138⟩⟩,
        ⟨⟨false,110500274095⟩,⟨false,110809967549⟩⟩,
        ⟨⟨true,10813156295⟩,⟨true,10773836578⟩⟩, ⟨⟨false,1084456395⟩,⟨false,1089300846⟩⟩,
        ⟨⟨true,111071070⟩,⟨true,110483821⟩⟩, ⟨⟨false,11454354⟩,⟨false,11525319⟩⟩,
        ⟨⟨true,1204311⟩,⟨true,1195240⟩⟩, ⟨⟨false,125948⟩,⟨false,127683⟩⟩,
        ⟨⟨true,13864⟩,⟨true,12982⟩⟩, ⟨⟨false,1143⟩,⟨false,1933⟩⟩, ⟨⟨true,524⟩,⟨false,252⟩⟩], [
        ⟨⟨false,13646832388416⟩,⟨false,13660112135097⟩⟩,
        ⟨⟨true,1170152063435⟩,⟨true,1167857228474⟩⟩,
        ⟨⟨false,111044775401⟩,⟨false,111355220420⟩⟩,
        ⟨⟨true,10868757369⟩,⟨true,10829313154⟩⟩, ⟨⟨false,1090208256⟩,⟨false,1095070521⟩⟩,
        ⟨⟨true,111673829⟩,⟨true,111084207⟩⟩, ⟨⟨false,11517767⟩,⟨false,11589028⟩⟩,
        ⟨⟨true,1211078⟩,⟨true,1201962⟩⟩, ⟨⟨false,126669⟩,⟨false,128406⟩⟩,
        ⟨⟨true,13942⟩,⟨true,13058⟩⟩, ⟨⟨false,1151⟩,⟨false,1941⟩⟩, ⟨⟨true,525⟩,⟨false,251⟩⟩,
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
        (hz : (⟨⟨false,677377699255⟩,⟨false,687194767360⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,677377699255⟩,⟨false,687194767360⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z90B1
