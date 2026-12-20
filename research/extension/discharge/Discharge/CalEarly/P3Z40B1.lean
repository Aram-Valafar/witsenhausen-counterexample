import Discharge.CalEarly.P3Z40D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z40B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z40D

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

private def midA : Iv := ⟨⟨false,22499482364916⟩,⟨false,22501520222593⟩⟩
private def halfA : Iv := ⟨⟨false,4009349951520⟩,⟨false,4009413132581⟩⟩
private def midB : Iv := ⟨⟨false,30640443772426⟩,⟨false,30641494291795⟩⟩
private def halfB : Iv := ⟨⟨false,4130560936621⟩,⟨false,4131611455990⟩⟩
private def midDiff : Iv := ⟨⟨true,8140961407513⟩,⟨true,8139974069199⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135919016157⟩,⟨true,4135866623923⟩⟩,
    ⟨⟨false,131964211442⟩,⟨false,131965133946⟩⟩, ⟨⟨false,1171485992⟩,⟨false,1171576814⟩⟩,
    ⟨⟨true,13623440⟩,⟨true,13623315⟩⟩, ⟨⟨true,1039942⟩,⟨true,1039850⟩⟩,
    ⟨⟨false,10960⟩,⟨false,10964⟩⟩, ⟨⟨false,1344⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135865424927⟩,⟨false,4135920251066⟩⟩,
    ⟨⟨false,131350184153⟩,⟨false,131386182223⟩⟩, ⟨⟨false,1447116976⟩,⟨false,1447785232⟩⟩,
    ⟨⟨true,12264905⟩,⟨true,12252448⟩⟩, ⟨⟨true,1290863⟩,⟨true,1289610⟩⟩,
    ⟨⟨false,5369⟩,⟨false,5392⟩⟩, ⟨⟨false,1968⟩,⟨false,1976⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1792350203885⟩,⟨false,1792937575778⟩⟩, [
        ⟨⟨false,1781103930203⟩,⟨false,1781696610889⟩⟩,
        ⟨⟨true,199771735171⟩,⟨true,199613562960⟩⟩,
        ⟨⟨false,22402047703⟩,⟨false,22430324003⟩⟩, ⟨⟨true,2521932101⟩,⟨true,2517545664⟩⟩,
        ⟨⟨false,283304263⟩,⟨false,283936871⟩⟩, ⟨⟨true,32010629⟩,⟨true,31923326⟩⟩,
        ⟨⟨false,3601916⟩,⟨false,3613635⟩⟩, ⟨⟨true,408486⟩,⟨true,406917⟩⟩,
        ⟨⟨false,46019⟩,⟨false,46246⟩⟩, ⟨⟨true,5264⟩,⟨true,5190⟩⟩,
        ⟨⟨false,566⟩,⟨false,620⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1792350203885⟩,⟨false,1792937575778⟩⟩,
        ⟨⟨true,201035613899⟩,⟨true,200877431066⟩⟩,
        ⟨⟨false,22544274362⟩,⟨false,22572621634⟩⟩, ⟨⟨true,2537974667⟩,⟨true,2533572196⟩⟩,
        ⟨⟨false,285112563⟩,⟨false,285747901⟩⟩, ⟨⟨true,32215346⟩,⟨true,32127622⟩⟩,
        ⟨⟨false,3625024⟩,⟨false,3636809⟩⟩, ⟨⟨true,411113⟩,⟨true,409538⟩⟩,
        ⟨⟨false,46313⟩,⟨false,46548⟩⟩, ⟨⟨true,5295⟩,⟨true,5223⟩⟩,
        ⟨⟨false,572⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3100776977286⟩,⟨false,3101743500508⟩⟩, [
        ⟨⟨false,3083301459545⟩,⟨false,3084277169283⟩⟩,
        ⟨⟨true,326914895478⟩,⟨true,326652337106⟩⟩,
        ⟨⟨false,34818303586⟩,⟨false,34863497870⟩⟩, ⟨⟨true,3739977362⟩,⟨true,3733260484⟩⟩,
        ⟨⟨false,402551848⟩,⟨false,403480800⟩⟩, ⟨⟨true,43764028⟩,⟨true,43640759⟩⟩,
        ⟨⟨false,4755274⟩,⟨false,4771248⟩⟩, ⟨⟨true,522712⟩,⟨true,520623⟩⟩,
        ⟨⟨false,57230⟩,⟨false,57554⟩⟩, ⟨⟨true,6406⟩,⟨true,6277⟩⟩,
        ⟨⟨false,652⟩,⟨false,757⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3100776977286⟩,⟨false,3101743500508⟩⟩,
        ⟨⟨true,328788662768⟩,⟨true,328526134839⟩⟩,
        ⟨⟨false,35020357768⟩,⟨false,35065653004⟩⟩, ⟨⟨true,3761905083⟩,⟨true,3755165805⟩⟩,
        ⟨⟨false,404938815⟩,⟨false,405871466⟩⟩, ⟨⟨true,44025930⟩,⟨true,43902114⟩⟩,
        ⟨⟨false,4784013⟩,⟨false,4800078⟩⟩, ⟨⟨true,525896⟩,⟨true,523800⟩⟩,
        ⟨⟨false,57578⟩,⟨false,57910⟩⟩, ⟨⟨true,6442⟩,⟨true,6315⟩⟩,
        ⟨⟨false,659⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4048036916480⟩,⟨false,4049242044435⟩⟩, [
        ⟨⟨false,4027294223592⟩,⟨false,4028511191928⟩⟩,
        ⟨⟨true,405308370405⟩,⟨true,404977238433⟩⟩,
        ⟨⟨false,41333684755⟩,⟨false,41388740369⟩⟩, ⟨⟨true,4284498743⟩,⟨true,4276602852⟩⟩,
        ⟨⟨false,447975594⟩,⟨false,449033791⟩⟩, ⟨⟨true,47584204⟩,⟨true,47447435⟩⟩,
        ⟨⟨false,5075032⟩,⟨false,5092397⟩⟩, ⟨⟨true,549786⟩,⟨true,547533⟩⟩,
        ⟨⟨false,59478⟩,⟨false,59862⟩⟩, ⟨⟨true,6623⟩,⟨true,6444⟩⟩,
        ⟨⟨false,644⟩,⟨false,798⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4048036916480⟩,⟨false,4049242044435⟩⟩,
        ⟨⟨true,407454559768⟩,⟨true,407123500196⟩⟩,
        ⟨⟨false,41558517256⟩,⟨false,41613685721⟩⟩, ⟨⟨true,4308337711⟩,⟨true,4300417101⟩⟩,
        ⟨⟨false,450522920⟩,⟨false,451585127⟩⟩, ⟨⟨true,47859645⟩,⟨true,47722290⟩⟩,
        ⟨⟨false,5104910⟩,⟨false,5122371⟩⟩, ⟨⟨true,553066⟩,⟨true,550806⟩⟩,
        ⟨⟨false,59835⟩,⟨false,60225⟩⟩, ⟨⟨true,6660⟩,⟨true,6484⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4728151542938⟩,⟨false,4729502248807⟩⟩, [
        ⟨⟨false,4705815272716⟩,⟨false,4707179519093⟩⟩,
        ⟨⟨true,451708109218⟩,⟨true,451332005495⟩⟩,
        ⟨⟨false,44512570834⟩,⟨false,44573186977⟩⟩, ⟨⟨true,4503871239⟩,⟨true,4495416379⟩⟩,
        ⟨⟨false,463092208⟩,⟨false,464201619⟩⟩, ⟨⟨true,48636703⟩,⟨true,48495451⟩⟩,
        ⟨⟨false,5147926⟩,⟨false,5165697⟩⟩, ⟨⟨true,554926⟩,⟨true,552601⟩⟩,
        ⟨⟨false,59810⟩,⟨false,60245⟩⟩, ⟨⟨true,6672⟩,⟨true,6445⟩⟩,
        ⟨⟨false,628⟩,⟨false,830⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4728151542938⟩,⟨false,4729502248807⟩⟩,
        ⟨⟨true,453963962302⟩,⟨true,453587959191⟩⟩,
        ⟨⟨false,44744981395⟩,⟨false,44805714766⟩⟩, ⟨⟨true,4528236348⟩,⟨true,4519756019⟩⟩,
        ⟨⟨false,465676082⟩,⟨false,466789592⟩⟩, ⟨⟨true,48914701⟩,⟨true,48772856⟩⟩,
        ⟨⟨false,5177984⟩,⟨false,5195849⟩⟩, ⟨⟨true,558220⟩,⟨true,555887⟩⟩,
        ⟨⟨false,60167⟩,⟨false,60610⟩⟩, ⟨⟨true,6709⟩,⟨true,6485⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5212422309767⟩,⟨false,5213858371069⟩⟩, [
        ⟨⟨false,5189385456955⟩,⟨false,5190836064714⟩⟩,
        ⟨⟨true,477654030423⟩,⟨true,477248412133⟩⟩,
        ⟨⟨false,45910198227⟩,⟨false,45973803858⟩⟩, ⟨⟨true,4579941022⟩,⟨true,4571245057⟩⟩,
        ⟨⟨false,467230376⟩,⟨false,468357449⟩⟩, ⟨⟨true,48865042⟩,⟨true,48722532⟩⟩,
        ⟨⟨false,5160439⟩,⟨false,5178326⟩⟩, ⟨⟨true,555650⟩,⟨true,553270⟩⟩,
        ⟨⟨false,59824⟩,⟨false,60308⟩⟩, ⟨⟨true,6704⟩,⟨true,6429⟩⟩,
        ⟨⟨false,612⟩,⟨false,862⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5212422309767⟩,⟨false,5213858371069⟩⟩,
        ⟨⟨true,479947879262⟩,⟨true,479542376193⟩⟩,
        ⟨⟨false,46144683124⟩,⟨false,46208407446⟩⟩, ⟨⟨true,4604420178⟩,⟨true,4595698537⟩⟩,
        ⟨⟨false,469820528⟩,⟨false,470951720⟩⟩, ⟨⟨true,49143390⟩,⟨true,49000287⟩⟩,
        ⟨⟨false,5190517⟩,⟨false,5208498⟩⟩, ⟨⟨true,558944⟩,⟨true,556558⟩⟩,
        ⟨⟨false,60181⟩,⟨false,60673⟩⟩, ⟨⟨true,6741⟩,⟨true,6469⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5554391977344⟩,⟨false,5555875404462⟩⟩, [
        ⟨⟨false,5531094055935⟩,⟨false,5532592562274⟩⟩,
        ⟨⟨true,490932425489⟩,⟨true,490507360231⟩⟩,
        ⟨⟨false,46430849757⟩,⟨false,46495944955⟩⟩, ⟨⟨true,4600708897⟩,⟨true,4591923512⟩⟩,
        ⟨⟨false,468060448⟩,⟨false,469192409⟩⟩, ⟨⟨true,48898959⟩,⟨true,48756170⟩⟩,
        ⟨⟨false,5161793⟩,⟨false,5179739⟩⟩, ⟨⟨true,555731⟩,⟨true,553302⟩⟩,
        ⟨⟨false,59808⟩,⟨false,60340⟩⟩, ⟨⟨true,6736⟩,⟨true,6413⟩⟩,
        ⟨⟨false,596⟩,⟨false,894⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5554391977344⟩,⟨false,5555875404462⟩⟩,
        ⟨⟨true,493236637289⟩,⟨true,492811692903⟩⟩,
        ⟨⟨false,46665750874⟩,⟨false,46730965185⟩⟩, ⟨⟨true,4625204971⟩,⟨true,4616393866⟩⟩,
        ⟨⟨false,470651293⟩,⟨false,471787376⟩⟩, ⟨⟨true,49177341⟩,⟨true,49033952⟩⟩,
        ⟨⟨false,5191872⟩,⟨false,5209913⟩⟩, ⟨⟨true,559025⟩,⟨true,556590⟩⟩,
        ⟨⟨false,60165⟩,⟨false,60705⟩⟩, ⟨⟨true,6773⟩,⟨true,6453⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5793877967347⟩,⟨false,5795385536781⟩⟩, [
        ⟨⟨false,5770508956445⟩,⟨false,5772031836526⟩⟩,
        ⟨⟨true,496677377132⟩,⟨true,496239404157⟩⟩,
        ⟨⟨false,46572453278⟩,⟨false,46638189561⟩⟩, ⟨⟨true,4604330807⟩,⟨true,4595520481⟩⟩,
        ⟨⟨false,468154031⟩,⟨false,469286912⟩⟩, ⟨⟨true,48901496⟩,⟨true,48758637⟩⟩,
        ⟨⟨false,5161836⟩,⟨false,5179830⟩⟩, ⟨⟨true,555763⟩,⟨true,553286⟩⟩,
        ⟨⟨false,59792⟩,⟨false,60372⟩⟩, ⟨⟨true,6768⟩,⟨true,6397⟩⟩,
        ⟨⟨false,580⟩,⟨false,926⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5793877967347⟩,⟨false,5795385536781⟩⟩,
        ⟨⟨true,498983393322⟩,⟨true,498545542492⟩⟩,
        ⟨⟨false,46807401377⟩,⟨false,46873256868⟩⟩, ⟨⟨true,4628828136⟩,⟨true,4619992078⟩⟩,
        ⟨⟨false,470744910⟩,⟨false,471881910⟩⟩, ⟨⟨true,49179878⟩,⟨true,49036419⟩⟩,
        ⟨⟨false,5191915⟩,⟨false,5210004⟩⟩, ⟨⟨true,559057⟩,⟨true,556574⟩⟩,
        ⟨⟨false,60149⟩,⟨false,60737⟩⟩, ⟨⟨true,6805⟩,⟨true,6437⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5960206145510⟩,⟨false,5961724219535⟩⟩, [
        ⟨⟨false,5936828774095⟩,⟨false,5938362213265⟩⟩,
        ⟨⟨true,498185288367⟩,⟨true,497738658740⟩⟩,
        ⟨⟨false,46589028646⟩,⟨false,46654945966⟩⟩, ⟨⟨true,4604536987⟩,⟨true,4595723322⟩⟩,
        ⟨⟨false,468156642⟩,⟨false,469289619⟩⟩, ⟨⟨true,48901559⟩,⟨true,48758652⟩⟩,
        ⟨⟨false,5161820⟩,⟨false,5179862⟩⟩, ⟨⟨true,555795⟩,⟨true,553270⟩⟩,
        ⟨⟨false,59776⟩,⟨false,60404⟩⟩, ⟨⟨true,6800⟩,⟨true,6381⟩⟩,
        ⟨⟨false,564⟩,⟨false,958⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5960206145510⟩,⟨false,5961724219535⟩⟩,
        ⟨⟨true,500491406820⟩,⟨true,500044899332⟩⟩,
        ⟨⟨false,46823978067⟩,⟨false,46890014606⟩⟩, ⟨⟨true,4629034336⟩,⟨true,4620194936⟩⟩,
        ⟨⟨false,470747521⟩,⟨false,471884617⟩⟩, ⟨⟨true,49179941⟩,⟨true,49036434⟩⟩,
        ⟨⟨false,5191899⟩,⟨false,5210036⟩⟩, ⟨⟨true,559089⟩,⟨true,556558⟩⟩,
        ⟨⟨false,60133⟩,⟨false,60769⟩⟩, ⟨⟨true,6837⟩,⟨true,6421⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6074767108140⟩,⟨false,6076292375509⟩⟩, [
        ⟨⟨false,6051386624308⟩,⟨false,6052927284270⟩⟩,
        ⟨⟨true,497506065649⟩,⟨true,497053544603⟩⟩,
        ⟨⟨false,46595186247⟩,⟨false,46661182843⟩⟩, ⟨⟨true,4604474033⟩,⟨true,4595659164⟩⟩,
        ⟨⟨false,468157313⟩,⟨false,469290351⟩⟩, ⟨⟨true,48901572⟩,⟨true,48758617⟩⟩,
        ⟨⟨false,5161804⟩,⟨false,5179894⟩⟩, ⟨⟨true,555812⟩,⟨true,553239⟩⟩,
        ⟨⟨false,59760⟩,⟨false,60436⟩⟩, ⟨⟨true,6817⟩,⟨true,6350⟩⟩,
        ⟨⟨false,548⟩,⟨false,990⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6074767108140⟩,⟨false,6076292375509⟩⟩,
        ⟨⟨true,499812152184⟩,⟨true,499359753557⟩⟩,
        ⟨⟨false,46830136016⟩,⟨false,46896251831⟩⟩, ⟨⟨true,4628971378⟩,⟨true,4620130773⟩⟩,
        ⟨⟨false,470748192⟩,⟨false,471885349⟩⟩, ⟨⟨true,49179954⟩,⟨true,49036399⟩⟩,
        ⟨⟨false,5191883⟩,⟨false,5210068⟩⟩, ⟨⟨true,559106⟩,⟨true,556527⟩⟩,
        ⟨⟨false,60117⟩,⟨false,60801⟩⟩, ⟨⟨true,6854⟩,⟨true,6390⟩⟩,
        ⟨⟨false,555⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6153018393379⟩,⟨false,6154551860900⟩⟩, [
        ⟨⟨false,6129619855933⟩,⟨false,6131168793625⟩⟩,
        ⟨⟨true,495863890499⟩,⟨true,495407294992⟩⟩,
        ⟨⟨false,46631129920⟩,⟨false,46697288836⟩⟩, ⟨⟨true,4603657109⟩,⟨true,4594836566⟩⟩,
        ⟨⟨false,468176489⟩,⟨false,469309736⟩⟩, ⟨⟨true,48901130⟩,⟨true,48758125⟩⟩,
        ⟨⟨false,5161794⟩,⟨false,5179932⟩⟩, ⟨⟨true,555828⟩,⟨true,553207⟩⟩,
        ⟨⟨false,59744⟩,⟨false,60468⟩⟩, ⟨⟨true,6833⟩,⟨true,6318⟩⟩,
        ⟨⟨false,532⟩,⟨false,1022⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6153018393379⟩,⟨false,6154551860900⟩⟩,
        ⟨⟨true,498169566579⟩,⟨true,497713094526⟩⟩,
        ⟨⟨false,46866089329⟩,⟨false,46932367468⟩⟩, ⟨⟨true,4628154221⟩,⟨true,4619307938⟩⟩,
        ⟨⟨false,470767376⟩,⟨false,471904737⟩⟩, ⟨⟨true,49179512⟩,⟨true,49035907⟩⟩,
        ⟨⟨false,5191873⟩,⟨false,5210106⟩⟩, ⟨⟨true,559122⟩,⟨true,556495⟩⟩,
        ⟨⟨false,60101⟩,⟨false,60833⟩⟩, ⟨⟨true,6870⟩,⟨true,6358⟩⟩,
        ⟨⟨false,539⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6206026151597⟩,⟨false,6207567416802⟩⟩, [
        ⟨⟨false,6182592453303⟩,⟨false,6184149279077⟩⟩,
        ⟨⟨true,493950608049⟩,⟨true,493491157169⟩⟩,
        ⟨⟨false,46701239022⟩,⟨false,46767593136⟩⟩, ⟨⟨true,4601051791⟩,⟨true,4592220605⟩⟩,
        ⟨⟨false,468274586⟩,⟨false,469408417⟩⟩, ⟨⟨true,48897409⟩,⟨true,48754334⟩⟩,
        ⟨⟨false,5161915⟩,⟨false,5180101⟩⟩, ⟨⟨true,555844⟩,⟨true,553175⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60500⟩⟩, ⟨⟨true,6849⟩,⟨true,6286⟩⟩,
        ⟨⟨false,516⟩,⟨false,1054⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6206026151597⟩,⟨false,6207567416802⟩⟩,
        ⟨⟨true,496254977514⟩,⟨true,495795651744⟩⟩,
        ⟨⟨false,46936247651⟩,⟨false,47002720977⟩⟩, ⟨⟨true,4625547024⟩,⟨true,4616690096⟩⟩,
        ⟨⟨false,470865547⟩,⟨false,472003495⟩⟩, ⟨⟨true,49175789⟩,⟨true,49032113⟩⟩,
        ⟨⟨false,5191994⟩,⟨false,5210275⟩⟩, ⟨⟨true,559138⟩,⟨true,556463⟩⟩,
        ⟨⟨false,60085⟩,⟨false,60865⟩⟩, ⟨⟨true,6886⟩,⟨true,6326⟩⟩,
        ⟨⟨false,523⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6241636853027⟩,⟨false,6243184874541⟩⟩, [
        ⟨⟨false,6218155877134⟩,⟨false,6219719542777⟩⟩,
        ⟨⟨true,492125807581⟩,⟨true,491664332757⟩⟩,
        ⟨⟨false,46795549130⟩,⟨false,46862097337⟩⟩, ⟨⟨true,4596142473⟩,⟨true,4587296797⟩⟩,
        ⟨⟨false,468531922⟩,⟨false,469666785⟩⟩, ⟨⟨true,48883848⟩,⟨true,48740661⟩⟩,
        ⟨⟨false,5162612⟩,⟨false,5180850⟩⟩, ⟨⟨true,555829⟩,⟨true,553112⟩⟩,
        ⟨⟨false,59712⟩,⟨false,60532⟩⟩, ⟨⟨true,6865⟩,⟨true,6254⟩⟩,
        ⟨⟨false,500⟩,⟨false,1086⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6241636853027⟩,⟨false,6243184874541⟩⟩,
        ⟨⟨true,494427716102⟩,⟨true,493966368308⟩⟩,
        ⟨⟨false,47030686772⟩,⟨false,47097354199⟩⟩, ⟨⟨true,4620630899⟩,⟨true,4611759473⟩⟩,
        ⟨⟨false,471123246⟩,⟨false,472262226⟩⟩, ⟨⟨true,49162210⟩,⟨true,49018423⟩⟩,
        ⟨⟨false,5192692⟩,⟨false,5211024⟩⟩, ⟨⟨true,559123⟩,⟨true,556400⟩⟩,
        ⟨⟨false,60069⟩,⟨false,60897⟩⟩, ⟨⟨true,6902⟩,⟨true,6294⟩⟩,
        ⟨⟨false,507⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6265362318962⟩,⟨false,6266915860432⟩⟩, [
        ⟨⟨false,6241828528015⟩,⟨false,6243397782010⟩⟩,
        ⟨⟨true,490549954736⟩,⟨true,490087032992⟩⟩,
        ⟨⟨false,46900903554⟩,⟨false,46967627298⟩⟩, ⟨⟨true,4589068341⟩,⟨true,4580205824⟩⟩,
        ⟨⟨false,469008948⟩,⟨false,470145311⟩⟩, ⟨⟨true,48851568⟩,⟨true,48708209⟩⟩,
        ⟨⟨false,5164785⟩,⟨false,5183079⟩⟩, ⟨⟨true,555702⟩,⟨true,552937⟩⟩,
        ⟨⟨false,59698⟩,⟨false,60566⟩⟩, ⟨⟨true,6881⟩,⟨true,6222⟩⟩,
        ⟨⟨false,484⟩,⟨false,1118⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6265362318962⟩,⟨false,6266915860432⟩⟩,
        ⟨⟨true,492848317028⟩,⟨true,492385524122⟩⟩,
        ⟨⟨false,47136280337⟩,⟨false,47203123343⟩⟩, ⟨⟨true,4613540571⟩,⟨true,4604652290⟩⟩,
        ⟨⟨false,471601372⟩,⟨false,472741858⟩⟩, ⟨⟨true,49129853⟩,⟨true,48985898⟩⟩,
        ⟨⟨false,5194871⟩,⟨false,5213260⟩⟩, ⟨⟨true,558996⟩,⟨true,556225⟩⟩,
        ⟨⟨false,60055⟩,⟨false,60931⟩⟩, ⟨⟨true,6918⟩,⟨true,6262⟩⟩,
        ⟨⟨false,491⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6281038566138⟩,⟨false,6282596432731⟩⟩, [
        ⟨⟨false,6257452087873⟩,⟨false,6259025718444⟩⟩,
        ⟨⟨true,489270552244⟩,⟨true,488806581028⟩⟩,
        ⟨⟨false,47005972504⟩,⟨false,47072846471⟩⟩, ⟨⟨true,4580414704⟩,⟨true,4571534659⟩⟩,
        ⟨⟨false,469723723⟩,⟨false,470861969⟩⟩, ⟨⟨true,48792380⟩,⟨true,48648788⟩⟩,
        ⟨⟨false,5169678⟩,⟨false,5188039⟩⟩, ⟨⟨true,555315⟩,⟨true,552501⟩⟩,
        ⟨⟨false,59708⟩,⟨false,60625⟩⟩, ⟨⟨true,6897⟩,⟨true,6190⟩⟩,
        ⟨⟨false,468⟩,⟨false,1150⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6281038566138⟩,⟨false,6282596432731⟩⟩,
        ⟨⟨true,491564575078⟩,⟨true,491100734375⟩⟩,
        ⟨⟨false,47241707720⟩,⟨false,47308701032⟩⟩, ⟨⟨true,4604857239⟩,⟨true,4595951411⟩⟩,
        ⟨⟨false,472318617⟩,⟨false,473460983⟩⟩, ⟨⟨true,49070462⟩,⟨true,48926272⟩⟩,
        ⟨⟨false,5199784⟩,⟨false,5218237⟩⟩, ⟨⟨true,558608⟩,⟨true,555788⟩⟩,
        ⟨⟨false,60066⟩,⟨false,60990⟩⟩, ⟨⟨true,6934⟩,⟨true,6230⟩⟩,
        ⟨⟨false,475⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6291310745282⟩,⟨false,6292871893398⟩⟩, [
        ⟨⟨false,6267675635704⟩,⟨false,6269252583910⟩⟩,
        ⟨⟨true,488276082913⟩,⟨true,487811336717⟩⟩,
        ⟨⟨false,47102904756⟩,⟨false,47169902678⟩⟩, ⟨⟨true,4570947096⟩,⟨true,4562050109⟩⟩,
        ⟨⟨false,470650356⟩,⟨false,471790734⟩⟩, ⟨⟨true,48701520⟩,⟨true,48557634⟩⟩,
        ⟨⟨false,5178585⟩,⟨false,5197022⟩⟩, ⟨⟨true,554461⟩,⟨true,551596⟩⟩,
        ⟨⟨false,59770⟩,⟨false,60736⟩⟩, ⟨⟨true,6913⟩,⟨true,6158⟩⟩,
        ⟨⟨false,452⟩,⟨false,1182⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6291310745282⟩,⟨false,6292871893398⟩⟩,
        ⟨⟨true,490565355704⟩,⟨true,490100741242⟩⟩,
        ⟨⟨false,47339104876⟩,⟨false,47406222274⟩⟩, ⟨⟨true,4595344038⟩,⟨true,4586421230⟩⟩,
        ⟨⟨false,473249730⟩,⟨false,474394234⟩⟩, ⟨⟨true,48979164⟩,⟨true,48834675⟩⟩,
        ⟨⟨false,5208736⟩,⟨false,5227268⟩⟩, ⟨⟨true,557749⟩,⟨true,554877⟩⟩,
        ⟨⟨false,60129⟩,⟨false,61101⟩⟩, ⟨⟨true,6950⟩,⟨true,6198⟩⟩,
        ⟨⟨false,459⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6297986128399⟩,⟨false,6299549701824⟩⟩, [
        ⟨⟨false,6274308644679⟩,⟨false,6275888041893⟩⟩,
        ⟨⟨true,487528426057⟩,⟨true,487063110087⟩⟩,
        ⟨⟨false,47187308567⟩,⟨false,47254406005⟩⟩, ⟨⟨true,4561403999⟩,⟨true,4552491487⟩⟩,
        ⟨⟨false,471731008⟩,⟨false,472873651⟩⟩, ⟨⟨true,48578976⟩,⟨true,48434742⟩⟩,
        ⟨⟨false,5192484⟩,⟨false,5211010⟩⟩, ⟨⟨true,552903⟩,⟨true,549983⟩⟩,
        ⟨⟨false,59926⟩,⟨false,60940⟩⟩, ⟨⟨true,6916⟩,⟨true,6113⟩⟩,
        ⟨⟨false,436⟩,⟨false,1214⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6297986128399⟩,⟨false,6299549701824⟩⟩,
        ⟨⟨true,489812907701⟩,⟨true,489347724154⟩⟩,
        ⟨⟨false,47424051237⟩,⟨false,47491268329⟩⟩, ⟨⟨true,4585739407⟩,⟨true,4576801028⟩⟩,
        ⟨⟨false,474337372⟩,⟨false,475484151⟩⟩, ⟨⟨true,48855824⟩,⟨true,48710988⟩⟩,
        ⟨⟨false,5222725⟩,⟨false,5241345⟩⟩, ⟨⟨true,556177⟩,⟨true,553252⟩⟩,
        ⟨⟨false,60286⟩,⟨false,61308⟩⟩, ⟨⟨true,6953⟩,⟨true,6153⟩⟩,
        ⟨⟨false,443⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5481679935225⟩,⟨false,5488290175081⟩⟩, [
        ⟨⟨false,5447628895842⟩,⟨false,5454244542983⟩⟩,
        ⟨⟨true,608492835740⟩,⟨true,607287937236⟩⟩,
        ⟨⟨false,67790103167⟩,⟨false,67977495759⟩⟩, ⟨⟨true,7604276084⟩,⟨true,7577336669⟩⟩,
        ⟨⟨false,848083904⟩,⟨false,851779066⟩⟩, ⟨⟨true,95535555⟩,⟨true,95044163⟩⟩,
        ⟨⟨false,10665169⟩,⟨false,10729128⟩⟩, ⟨⟨true,1206482⟩,⟨true,1198263⟩⟩,
        ⟨⟨false,134782⟩,⟨false,135851⟩⟩, ⟨⟨true,15332⟩,⟨true,15164⟩⟩,
        ⟨⟨false,1686⟩,⟨false,1755⟩⟩, ⟨⟨true,224⟩,⟨true,164⟩⟩], [
        ⟨⟨false,5481679935225⟩,⟨false,5488290175081⟩⟩,
        ⟨⟨true,612301369848⟩,⟨true,611094071710⟩⟩,
        ⟨⟨false,68216103419⟩,⟨false,68404105304⟩⟩, ⟨⟨true,7652125002⟩,⟨true,7625078608⟩⟩,
        ⟨⟨false,853441213⟩,⟨false,857152776⟩⟩, ⟨⟨true,96139819⟩,⟨true,95646086⟩⟩,
        ⟨⟨false,10732881⟩,⟨false,10797159⟩⟩, ⟨⟨true,1214149⟩,⟨true,1205890⟩⟩,
        ⟨⟨false,135639⟩,⟨false,136721⟩⟩, ⟨⟨true,15430⟩,⟨true,15259⟩⟩,
        ⟨⟨false,1699⟩,⟨false,1765⟩⟩, ⟨⟨true,224⟩,⟨true,164⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8937493724407⟩,⟨false,8947758249560⟩⟩, [
        ⟨⟨false,8887120402758⟩,⟨false,8897397116532⟩⟩,
        ⟨⟨true,943248397740⟩,⟨true,941407414497⟩⟩,
        ⟨⟨false,100305401905⟩,⟨false,100582434444⟩⟩,
        ⟨⟨true,10785640685⟩,⟨true,10747214062⟩⟩, ⟨⟨false,1157651017⟩,⟨false,1162740790⟩⟩,
        ⟨⟨true,125983053⟩,⟨true,125328089⟩⟩, ⟨⟨false,13632725⟩,⟨false,13715445⟩⟩,
        ⟨⟨true,1499883⟩,⟨true,1489523⟩⟩, ⟨⟨false,163400⟩,⟨false,164740⟩⟩,
        ⟨⟨true,18202⟩,⟨true,17962⟩⟩, ⟨⟨false,1938⟩,⟨false,2062⟩⟩, ⟨⟨true,277⟩,⟨true,165⟩⟩], [
        ⟨⟨false,8937493724407⟩,⟨false,8947758249560⟩⟩,
        ⟨⟨true,948648899971⟩,⟨true,946804800964⟩⟩,
        ⟨⟨false,100886803484⟩,⟨false,101164651881⟩⟩,
        ⟨⟨true,10848725911⟩,⟨true,10810158527⟩⟩, ⟨⟨false,1164498061⟩,⟨false,1169608892⟩⟩,
        ⟨⟨true,126734134⟩,⟨true,126076233⟩⟩, ⟨⟨false,13714811⟩,⟨false,13797924⟩⟩,
        ⟨⟨true,1508973⟩,⟨true,1498565⟩⟩, ⟨⟨false,164397⟩,⟨false,165750⟩⟩,
        ⟨⟨true,18313⟩,⟨true,18069⟩⟩, ⟨⟨false,1954⟩,⟨false,2073⟩⟩, ⟨⟨true,277⟩,⟨true,165⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11097017755965⟩,⟨false,11109245411432⟩⟩, [
        ⟨⟨false,11039236803167⟩,⟨false,11051481926386⟩⟩,
        ⟨⟨true,1121605192745⟩,⟨true,1119434809288⟩⟩,
        ⟨⟨false,115069033761⟩,⟨false,115387469125⟩⟩,
        ⟨⟨true,12017624298⟩,⟨true,11974561752⟩⟩, ⟨⟨false,1259930843⟩,⟨false,1265508406⟩⟩,
        ⟨⟨true,134575989⟩,⟨true,133871619⟩⟩, ⟨⟨false,14348007⟩,⟨false,14435629⟩⟩,
        ⟨⟨true,1560392⟩,⟨true,1549528⟩⟩, ⟨⟨false,168424⟩,⟨false,169855⟩⟩,
        ⟨⟨true,18654⟩,⟨true,18364⟩⟩, ⟨⟨false,1947⟩,⟨false,2123⟩⟩, ⟨⟨true,309⟩,⟨true,149⟩⟩], [
        ⟨⟨false,11097017755965⟩,⟨false,11109245411432⟩⟩,
        ⟨⟨true,1127621679041⟩,⟨true,1125448020057⟩⟩,
        ⟨⟨false,115701754838⟩,⟨false,116021070197⟩⟩,
        ⟨⟨true,12085006011⟩,⟨true,12041793018⟩⟩, ⟨⟨false,1267136796⟩,⟨false,1272736599⟩⟩,
        ⟨⟨true,135357321⟩,⟨true,134649875⟩⟩, ⟨⟨false,14432624⟩,⟨false,14520658⟩⟩,
        ⟨⟨true,1569698⟩,⟨true,1558784⟩⟩, ⟨⟨false,169439⟩,⟨false,170883⟩⟩,
        ⟨⟨true,18766⟩,⟨true,18472⟩⟩, ⟨⟨false,1964⟩,⟨false,2135⟩⟩, ⟨⟨true,309⟩,⟨true,149⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12434650211011⟩,⟨false,12447895477940⟩⟩, [
        ⟨⟨false,12373742592073⟩,⟨false,12387008708043⟩⟩,
        ⟨⟨true,1212809356331⟩,⟨true,1210471141218⟩⟩,
        ⟨⟨false,121302389727⟩,⟨false,121639202562⟩⟩,
        ⟨⟨true,12447730178⟩,⟨true,12402920151⟩⟩, ⟨⟨false,1289472179⟩,⟨false,1295204497⟩⟩,
        ⟨⟨true,136633441⟩,⟨true,135915907⟩⟩, ⟨⟨false,14489930⟩,⟨false,14578669⟩⟩,
        ⟨⟨true,1570387⟩,⟨true,1559395⟩⟩, ⟨⟨false,169091⟩,⟨false,170576⟩⟩,
        ⟨⟨true,18728⟩,⟨true,18388⟩⟩, ⟨⟨false,1931⟩,⟨false,2155⟩⟩, ⟨⟨true,341⟩,⟨true,133⟩⟩], [
        ⟨⟨false,12434650211011⟩,⟨false,12447895477940⟩⟩,
        ⟨⟨true,1219040720378⟩,⟨true,1216699218775⟩⟩,
        ⟨⟨false,121949928988⟩,⟨false,122287639734⟩⟩,
        ⟨⟨true,12516139792⟩,⟨true,12471176866⟩⟩, ⟨⟨false,1296749333⟩,⟨false,1302504146⟩⟩,
        ⟨⟨true,137419756⟩,⟨true,136699124⟩⟩, ⟨⟨false,14574894⟩,⟨false,14664046⟩⟩,
        ⟨⟨true,1579716⟩,⟨true,1568675⟩⟩, ⟨⟨false,170108⟩,⟨false,171606⟩⟩,
        ⟨⟨true,18840⟩,⟨true,18496⟩⟩, ⟨⟨false,1948⟩,⟨false,2167⟩⟩, ⟨⟨true,341⟩,⟨true,133⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13255921424679⟩,⟨false,13269669742780⟩⟩, [
        ⟨⟨false,13193823608773⟩,⟨false,13207594640216⟩⟩,
        ⟨⟨true,1256873155028⟩,⟨true,1254450671247⟩⟩,
        ⟨⟨false,123675293851⟩,⟨false,124019833749⟩⟩,
        ⟨⟨true,12577111521⟩,⟨true,12531704299⟩⟩, ⟨⟨false,1296501276⟩,⟨false,1302276208⟩⟩,
        ⟨⟨true,137022089⟩,⟨true,136301623⟩⟩, ⟨⟨false,14511192⟩,⟨false,14600154⟩⟩,
        ⟨⟨true,1571604⟩,⟨true,1560550⟩⟩, ⟨⟨false,169132⟩,⟨false,170666⟩⟩,
        ⟨⟨true,18760⟩,⟨true,18372⟩⟩, ⟨⟨false,1915⟩,⟨false,2187⟩⟩, ⟨⟨true,373⟩,⟨true,117⟩⟩], [
        ⟨⟨false,13255921424679⟩,⟨false,13269669742780⟩⟩,
        ⟨⟨true,1263169102958⟩,⟨true,1260743344246⟩⟩,
        ⟨⟨false,124326358778⟩,⟨false,124671800978⟩⟩,
        ⟨⟨true,12645715134⟩,⟨true,12600154491⟩⟩, ⟨⟨false,1303789099⟩,⟨false,1309586574⟩⟩,
        ⟨⟨true,137809003⟩,⟨true,137085431⟩⟩, ⟨⟨false,14596188⟩,⟨false,14685563⟩⟩,
        ⟨⟨true,1580934⟩,⟨true,1569833⟩⟩, ⟨⟨false,170149⟩,⟨false,171696⟩⟩,
        ⟨⟨true,18872⟩,⟨true,18480⟩⟩, ⟨⟨false,1932⟩,⟨false,2199⟩⟩, ⟨⟨true,373⟩,⟨true,117⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13755734311588⟩,⟨false,13769714728875⟩⟩, [
        ⟨⟨false,13693251784648⟩,⟨false,13707255795702⟩⟩,
        ⟨⟨true,1276370530588⟩,⟨true,1273906075157⟩⟩,
        ⟨⟨false,124442026427⟩,⟨false,124789567987⟩⟩,
        ⟨⟨true,12607837327⟩,⟨true,12562254730⟩⟩, ⟨⟨false,1297731120⟩,⟨false,1303515468⟩⟩,
        ⟨⟨true,137072568⟩,⟨true,136351590⟩⟩, ⟨⟨false,14513219⟩,⟨false,14602248⟩⟩,
        ⟨⟨true,1571713⟩,⟨true,1560611⟩⟩, ⟨⟨false,169116⟩,⟨false,170698⟩⟩,
        ⟨⟨true,18792⟩,⟨true,18356⟩⟩, ⟨⟨false,1899⟩,⟨false,2219⟩⟩, ⟨⟨true,405⟩,⟨true,101⟩⟩], [
        ⟨⟨false,13755734311588⟩,⟨false,13769714728875⟩⟩,
        ⟨⟨true,1282681800468⟩,⟨true,1280214076793⟩⟩,
        ⟨⟨false,125093708430⟩,⟨false,125442153197⟩⟩,
        ⟨⟨true,12676466108⟩,⟨true,12630730001⟩⟩, ⟨⟨false,1305019969⟩,⟨false,1310826868⟩⟩,
        ⟨⟨true,137859526⟩,⟨true,137135439⟩⟩, ⟨⟨false,14598218⟩,⟨false,14687660⟩⟩,
        ⟨⟨true,1581044⟩,⟨true,1569894⟩⟩, ⟨⟨false,170133⟩,⟨false,171728⟩⟩,
        ⟨⟨true,18904⟩,⟨true,18464⟩⟩, ⟨⟨false,1916⟩,⟨false,2231⟩⟩, ⟨⟨true,405⟩,⟨true,101⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14057242660869⟩,⟨false,14071318442161⟩⟩, [
        ⟨⟨false,13994668750983⟩,⟨false,14008768456997⟩⟩,
        ⟨⟨true,1283685471542⟩,⟨true,1281200024858⟩⟩,
        ⟨⟨false,124623925290⟩,⟨false,124972477778⟩⟩,
        ⟨⟨true,12612534908⟩,⟨true,12566913344⟩⟩, ⟨⟨false,1297853187⟩,⟨false,1303638947⟩⟩,
        ⟨⟨true,137075896⟩,⟨true,136354834⟩⟩, ⟨⟨false,14513284⟩,⟨false,14602361⟩⟩,
        ⟨⟨true,1571745⟩,⟨true,1560595⟩⟩, ⟨⟨false,169100⟩,⟨false,170730⟩⟩,
        ⟨⟨true,18824⟩,⟨true,18340⟩⟩, ⟨⟨false,1883⟩,⟨false,2251⟩⟩, ⟨⟨true,437⟩,⟨true,85⟩⟩], [
        ⟨⟨false,14057242660869⟩,⟨false,14071318442161⟩⟩,
        ⟨⟨true,1289999080073⟩,⟨true,1287510366742⟩⟩,
        ⟨⟨false,125275668620⟩,⟨false,125625124459⟩⟩,
        ⟨⟨true,12681165340⟩,⟨true,12635390254⟩⟩, ⟨⟨false,1305142081⟩,⟨false,1310950393⟩⟩,
        ⟨⟨true,137862854⟩,⟨true,137138685⟩⟩, ⟨⟨false,14598283⟩,⟨false,14687773⟩⟩,
        ⟨⟨true,1581076⟩,⟨true,1569878⟩⟩, ⟨⟨false,170117⟩,⟨false,171760⟩⟩,
        ⟨⟨true,18936⟩,⟨true,18448⟩⟩, ⟨⟨false,1900⟩,⟨false,2263⟩⟩, ⟨⟨true,437⟩,⟨true,85⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14237528775675⟩,⟨false,14251634895567⟩⟩, [
        ⟨⟨false,14174945248389⟩,⟨false,14189075360783⟩⟩,
        ⟨⟨true,1285383461054⟩,⟨true,1282887271148⟩⟩,
        ⟨⟨false,124642977188⟩,⟨false,124991758416⟩⟩,
        ⟨⟨true,12612775934⟩,⟨true,12567150105⟩⟩, ⟨⟨false,1297856277⟩,⟨false,1303642150⟩⟩,
        ⟨⟨true,137075966⟩,⟨true,136354855⟩⟩, ⟨⟨false,14513268⟩,⟨false,14602393⟩⟩,
        ⟨⟨true,1571777⟩,⟨true,1560579⟩⟩, ⟨⟨false,169084⟩,⟨false,170762⟩⟩,
        ⟨⟨true,18856⟩,⟨true,18324⟩⟩, ⟨⟨false,1867⟩,⟨false,2283⟩⟩, ⟨⟨true,469⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14237528775675⟩,⟨false,14251634895567⟩⟩,
        ⟨⟨true,1291697189032⟩,⟨true,1289197732483⟩⟩,
        ⟨⟨false,125294722081⟩,⟨false,125644406679⟩⟩,
        ⟨⟨true,12681406387⟩,⟨true,12635627039⟩⟩, ⟨⟨false,1305145171⟩,⟨false,1310953596⟩⟩,
        ⟨⟨true,137862924⟩,⟨true,137138706⟩⟩, ⟨⟨false,14598267⟩,⟨false,14687805⟩⟩,
        ⟨⟨true,1581108⟩,⟨true,1569862⟩⟩, ⟨⟨false,170101⟩,⟨false,171792⟩⟩,
        ⟨⟨true,18968⟩,⟨true,18432⟩⟩, ⟨⟨false,1884⟩,⟨false,2295⟩⟩, ⟨⟨true,469⟩,⟨true,69⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14344376718967⟩,⟨false,14358499819875⟩⟩, [
        ⟨⟨false,14281790559400⟩,⟨false,14295937680324⟩⟩,
        ⟨⟨true,1284794986837⟩,⟨true,1282292633006⟩⟩,
        ⟨⟨false,124648176121⟩,⟨false,124997033354⟩⟩,
        ⟨⟨true,12612724213⟩,⟨true,12567097274⟩⟩, ⟨⟨false,1297856810⟩,⟨false,1303642743⟩⟩,
        ⟨⟨true,137075979⟩,⟨true,136354820⟩⟩, ⟨⟨false,14513252⟩,⟨false,14602425⟩⟩,
        ⟨⟨true,1571794⟩,⟨true,1560548⟩⟩, ⟨⟨false,169068⟩,⟨false,170794⟩⟩,
        ⟨⟨true,18873⟩,⟨true,18293⟩⟩, ⟨⟨false,1851⟩,⟨false,2315⟩⟩, ⟨⟨true,486⟩,⟨true,38⟩⟩], [
        ⟨⟨false,14344376718967⟩,⟨false,14358499819875⟩⟩,
        ⟨⟨true,1291108688556⟩,⟨true,1288603068325⟩⟩,
        ⟨⟨false,125299921291⟩,⟨false,125649681901⟩⟩,
        ⟨⟨true,12681354663⟩,⟨true,12635574204⟩⟩, ⟨⟨false,1305145704⟩,⟨false,1310954189⟩⟩,
        ⟨⟨true,137862937⟩,⟨true,137138671⟩⟩, ⟨⟨false,14598251⟩,⟨false,14687837⟩⟩,
        ⟨⟨true,1581125⟩,⟨true,1569831⟩⟩, ⟨⟨false,170085⟩,⟨false,171824⟩⟩,
        ⟨⟨true,18985⟩,⟨true,18401⟩⟩, ⟨⟨false,1868⟩,⟨false,2327⟩⟩, ⟨⟨true,486⟩,⟨true,38⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14407139861125⟩,⟨false,14421282880635⟩⟩, [
        ⟨⟨false,14344539839811⟩,⟨false,14358706950333⟩⟩,
        ⟨⟨true,1283507776262⟩,⟨true,1281001357368⟩⟩,
        ⟨⟨false,124675747185⟩,⟨false,125024760201⟩⟩,
        ⟨⟨true,12612110018⟩,⟨true,12566477926⟩⟩, ⟨⟨false,1297870955⟩,⟨false,1303657082⟩⟩,
        ⟨⟨true,137075666⟩,⟨true,136354456⟩⟩, ⟨⟨false,14513239⟩,⟨false,14602460⟩⟩,
        ⟨⟨true,1571810⟩,⟨true,1560516⟩⟩, ⟨⟨false,169052⟩,⟨false,170826⟩⟩,
        ⟨⟨true,18889⟩,⟨true,18261⟩⟩, ⟨⟨false,1835⟩,⟨false,2347⟩⟩, ⟨⟨true,502⟩,⟨true,6⟩⟩], [
        ⟨⟨false,14407139861125⟩,⟨false,14421282880635⟩⟩,
        ⟨⟨true,1289821169141⟩,⟨true,1287311484675⟩⟩,
        ⟨⟨false,125327499482⟩,⟨false,125677415867⟩⟩,
        ⟨⟨true,12680740297⟩,⟨true,12634954687⟩⟩, ⟨⟨false,1305159855⟩,⟨false,1310968532⟩⟩,
        ⟨⟨true,137862624⟩,⟨true,137138307⟩⟩, ⟨⟨false,14598238⟩,⟨false,14687872⟩⟩,
        ⟨⟨true,1581141⟩,⟨true,1569799⟩⟩, ⟨⟨false,170069⟩,⟨false,171856⟩⟩,
        ⟨⟨true,19001⟩,⟨true,18369⟩⟩, ⟨⟨false,1852⟩,⟨false,2359⟩⟩, ⟨⟨true,502⟩,⟨true,6⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14443683623163⟩,⟨false,14457844196778⟩⟩, [
        ⟨⟨false,14381060027694⟩,⟨false,14395244764177⟩⟩,
        ⟨⟨true,1282207616395⟩,⟨true,1279698399286⟩⟩,
        ⟨⟨false,124722717008⟩,⟨false,125071911234⟩⟩,
        ⟨⟨true,12610388553⟩,⟨true,12564747050⟩⟩, ⟨⟨false,1297934904⟩,⟨false,1303721527⟩⟩,
        ⟨⟨true,137073282⟩,⟨true,136352002⟩⟩, ⟨⟨false,14513306⟩,⟨false,14602575⟩⟩,
        ⟨⟨true,1571826⟩,⟨true,1560484⟩⟩, ⟨⟨false,169036⟩,⟨false,170858⟩⟩,
        ⟨⟨true,18905⟩,⟨true,18229⟩⟩, ⟨⟨false,1819⟩,⟨false,2379⟩⟩, ⟨⟨true,518⟩,⟨false,26⟩⟩], [
        ⟨⟨false,14443683623163⟩,⟨false,14457844196778⟩⟩,
        ⟨⟨true,1288520145337⟩,⟨true,1286007663757⟩⟩,
        ⟨⟨false,125374501410⟩,⟨false,125724599013⟩⟩,
        ⟨⟨true,12679017621⟩,⟨true,12633222600⟩⟩, ⟨⟨false,1305223851⟩,⟨false,1311033023⟩⟩,
        ⟨⟨true,137860239⟩,⟨true,137135852⟩⟩, ⟨⟨false,14598305⟩,⟨false,14687987⟩⟩,
        ⟨⟨true,1581157⟩,⟨true,1569767⟩⟩, ⟨⟨false,170053⟩,⟨false,171888⟩⟩,
        ⟨⟨true,19017⟩,⟨true,18337⟩⟩, ⟨⟨false,1836⟩,⟨false,2391⟩⟩, ⟨⟨true,518⟩,⟨false,26⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14464774366895⟩,⟨false,14478948605620⟩⟩, [
        ⟨⟨false,14402123338544⟩,⟨false,14416321795726⟩⟩,
        ⟨⟨true,1281138236327⟩,⟨true,1278627049792⟩⟩,
        ⟨⟨false,124777404272⟩,⟨false,125126771080⟩⟩,
        ⟨⟨true,12607571398⟩,⟨true,12561917455⟩⟩, ⟨⟨false,1298081056⟩,⟨false,1303868540⟩⟩,
        ⟨⟨true,137065668⟩,⟨true,136344289⟩⟩, ⟨⟨false,14513686⟩,⟨false,14603003⟩⟩,
        ⟨⟨true,1571829⟩,⟨true,1560439⟩⟩, ⟨⟨false,169020⟩,⟨false,170890⟩⟩,
        ⟨⟨true,18921⟩,⟨true,18197⟩⟩, ⟨⟨false,1803⟩,⟨false,2411⟩⟩, ⟨⟨true,534⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14464774366895⟩,⟨false,14478948605620⟩⟩,
        ⟨⟨true,1287449352147⟩,⟨true,1284934902099⟩⟩,
        ⟨⟨false,125429261994⟩,⟨false,125779532221⟩⟩,
        ⟨⟨true,12676196635⟩,⟨true,12630389164⟩⟩, ⟨⟨false,1305370205⟩,⟨false,1311180239⟩⟩,
        ⟨⟨true,137852615⟩,⟨true,137128128⟩⟩, ⟨⟨false,14598685⟩,⟨false,14688417⟩⟩,
        ⟨⟨true,1581160⟩,⟨true,1569722⟩⟩, ⟨⟨false,170037⟩,⟨false,171920⟩⟩,
        ⟨⟨true,19033⟩,⟨true,18305⟩⟩, ⟨⟨false,1820⟩,⟨false,2423⟩⟩, ⟨⟨true,534⟩,⟨false,58⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14476839735594⟩,⟨false,14491023868505⟩⟩, [
        ⟨⟨false,14414162273531⟩,⟨false,14428370661203⟩⟩,
        ⟨⟨true,1280343451056⟩,⟨true,1277830848389⟩⟩,
        ⟨⟨false,124830101801⟩,⟨false,125179618137⟩⟩,
        ⟨⟨true,12604062022⟩,⟨true,12558394407⟩⟩, ⟨⟨false,1298315769⟩,⟨false,1304104439⟩⟩,
        ⟨⟨true,137049922⟩,⟨true,136328403⟩⟩, ⟨⟨false,14514725⟩,⟨false,14604097⟩⟩,
        ⟨⟨true,1571782⟩,⟨true,1560343⟩⟩, ⟨⟨false,169004⟩,⟨false,170922⟩⟩,
        ⟨⟨true,18937⟩,⟨true,18165⟩⟩, ⟨⟨false,1787⟩,⟨false,2443⟩⟩, ⟨⟨true,550⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14476839735594⟩,⟨false,14491023868505⟩⟩,
        ⟨⟨true,1286652806482⟩,⟨true,1284136940927⟩⟩,
        ⟨⟨false,125482077266⟩,⟨false,125832497109⟩⟩,
        ⟨⟨true,12672679348⟩,⟨true,12626858189⟩⟩, ⟨⟨false,1305605453⟩,⟨false,1311416674⟩⟩,
        ⟨⟨true,137836835⟩,⟨true,137112207⟩⟩, ⟨⟨false,14599727⟩,⟨false,14689514⟩⟩,
        ⟨⟨true,1581113⟩,⟨true,1569625⟩⟩, ⟨⟨false,170021⟩,⟨false,171952⟩⟩,
        ⟨⟨true,19049⟩,⟨true,18273⟩⟩, ⟨⟨false,1804⟩,⟨false,2455⟩⟩, ⟨⟨true,550⟩,⟨false,90⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14483681362104⟩,⟨false,14497872314390⟩⟩, [
        ⟨⟨false,14420981195615⟩,⟨false,14435196422840⟩⟩,
        ⟨⟨true,1279788765550⟩,⟨true,1277275149623⟩⟩,
        ⟨⟨false,124875353245⟩,⟨false,125224991699⟩⟩,
        ⟨⟨true,12600359696⟩,⟨true,12554678674⟩⟩, ⟨⟨false,1298619557⟩,⟨false,1304409624⟩⟩,
        ⟨⟨true,137024944⟩,⟨true,136303243⟩⟩, ⟨⟨false,14516764⟩,⟨false,14606199⟩⟩,
        ⟨⟨true,1571636⟩,⟨true,1560148⟩⟩, ⟨⟨false,168993⟩,⟨false,170960⟩⟩,
        ⟨⟨true,18953⟩,⟨true,18133⟩⟩, ⟨⟨false,1771⟩,⟨false,2475⟩⟩, ⟨⟨true,566⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14483681362104⟩,⟨false,14497872314390⟩⟩,
        ⟨⟨true,1286096263303⟩,⟨true,1283579384538⟩⟩,
        ⟨⟨false,125527481139⟩,⟨false,125878023244⟩⟩,
        ⟨⟨true,12668964478⟩,⟨true,12623129887⟩⟩, ⟨⟨false,1305910276⟩,⟨false,1311722897⟩⟩,
        ⟨⟨true,137811772⟩,⟨true,137086960⟩⟩, ⟨⟨false,14601775⟩,⟨false,14691621⟩⟩,
        ⟨⟨true,1580966⟩,⟨true,1569429⟩⟩, ⟨⟨false,170011⟩,⟨false,171990⟩⟩,
        ⟨⟨true,19065⟩,⟨true,18241⟩⟩, ⟨⟨false,1788⟩,⟨false,2487⟩⟩, ⟨⟨true,566⟩,⟨false,122⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14487526821113⟩,⟨false,14501722303421⟩⟩, [
        ⟨⟨false,14424808632606⟩,⟨false,14439028398859⟩⟩,
        ⟨⟨true,1279418457886⟩,⟨true,1276904130586⟩⟩,
        ⟨⟨false,124911255097⟩,⟨false,125260989550⟩⟩,
        ⟨⟨true,12596871810⟩,⟨true,12551178597⟩⟩, ⟨⟨false,1298959105⟩,⟨false,1304750659⟩⟩,
        ⟨⟨true,136991837⟩,⟨true,136269922⟩⟩, ⟨⟨false,14519978⟩,⟨false,14609481⟩⟩,
        ⟨⟨true,1571342⟩,⟨true,1559805⟩⟩, ⟨⟨false,169000⟩,⟨false,171015⟩⟩,
        ⟨⟨true,18969⟩,⟨true,18101⟩⟩, ⟨⟨false,1755⟩,⟨false,2507⟩⟩, ⟨⟨true,582⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14487526821113⟩,⟨false,14501722303421⟩⟩,
        ⟨⟨true,1285724204730⟩,⟨true,1283206614119⟩⟩,
        ⟨⟨false,125563553450⟩,⟨false,125914191740⟩⟩,
        ⟨⟨true,12665459965⟩,⟨true,12619613147⟩⟩, ⟨⟨false,1306251448⟩,⟨false,1312065560⟩⟩,
        ⟨⟨true,137778510⟩,⟨true,137053483⟩⟩, ⟨⟨false,14605005⟩,⟨false,14694919⟩⟩,
        ⟨⟨true,1580672⟩,⟨true,1569084⟩⟩, ⟨⟨false,170018⟩,⟨false,172045⟩⟩,
        ⟨⟨true,19081⟩,⟨true,18209⟩⟩, ⟨⟨false,1772⟩,⟨false,2519⟩⟩, ⟨⟨true,582⟩,⟨false,154⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14489669253220⟩,⟨false,14503867657521⟩⟩, [
        ⟨⟨false,14426937572955⟩,⟨false,14441160263405⟩⟩,
        ⟨⟨true,1279179517413⟩,⟨true,1276664701403⟩⟩,
        ⟨⟨false,124938114169⟩,⟨false,125287921959⟩⟩,
        ⟨⟨true,12593847939⟩,⟨true,12548144271⟩⟩, ⟨⟨false,1299300060⟩,⟨false,1305093073⟩⟩,
        ⟨⟨true,136953352⟩,⟨true,136231202⟩⟩, ⟨⟨false,14524308⟩,⟨false,14613886⟩⟩,
        ⟨⟨true,1570872⟩,⟨true,1559285⟩⟩, ⟨⟨false,169032⟩,⟨false,171096⟩⟩,
        ⟨⟨true,18985⟩,⟨true,18069⟩⟩, ⟨⟨false,1739⟩,⟨false,2539⟩⟩, ⟨⟨true,598⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14489669253220⟩,⟨false,14503867657521⟩⟩,
        ⟨⟨true,1285483745274⟩,⟨true,1282965665150⟩⟩,
        ⟨⟨false,125590583804⟩,⟨false,125941295641⟩⟩,
        ⟨⟨true,12662416751⟩,⟨true,12616559437⟩⟩, ⟨⟨false,1306594590⟩,⟨false,1312410171⟩⟩,
        ⟨⟨true,137739778⟩,⟨true,137014514⟩⟩, ⟨⟨false,14609364⟩,⟨false,14699353⟩⟩,
        ⟨⟨true,1580199⟩,⟨true,1568561⟩⟩, ⟨⟨false,170051⟩,⟨false,172126⟩⟩,
        ⟨⟨true,19097⟩,⟨true,18177⟩⟩, ⟨⟨false,1756⟩,⟨false,2551⟩⟩, ⟨⟨true,598⟩,⟨false,186⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,304329111260⟩,⟨true,294512043154⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,304329111260⟩,⟨true,294512043154⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z40B1
