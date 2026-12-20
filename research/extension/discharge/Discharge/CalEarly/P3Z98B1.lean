import Discharge.CalEarly.P3Z98D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z98B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z98D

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

private def midA : Iv := ⟨⟨false,22735861784984⟩,⟨false,22737901390621⟩⟩
private def halfA : Iv := ⟨⟨false,4016677328315⟩,⟨false,4016740738460⟩⟩
private def midB : Iv := ⟨⟨false,30762297170858⟩,⟨false,30763348678748⟩⟩
private def halfB : Iv := ⟨⟨false,4008706549668⟩,⟨false,4009758057558⟩⟩
private def midDiff : Iv := ⟨⟨true,8026435385876⟩,⟨true,8025447288125⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142024313570⟩,⟨true,4141965977772⟩⟩,
    ⟨⟨false,132071169643⟩,⟨false,132072099469⟩⟩, ⟨⟨false,1182019522⟩,⟨false,1182110459⟩⟩,
    ⟨⟨true,13611055⟩,⟨true,13610919⟩⟩, ⟨⟨true,1050010⟩,⟨true,1049918⟩⟩,
    ⟨⟨false,10875⟩,⟨false,10879⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141968745352⟩,⟨false,4142021581711⟩⟩,
    ⟨⟨false,127178647696⟩,⟨false,127214680605⟩⟩, ⟨⟨false,1370279675⟩,⟨false,1370953522⟩⟩,
    ⟨⟨true,10881485⟩,⟨true,10868537⟩⟩, ⟨⟨true,1151783⟩,⟨true,1150485⟩⟩,
    ⟨⟨false,3752⟩,⟨false,3778⟩⟩, ⟨⟨false,1646⟩,⟨false,1654⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1854008254851⟩,⟨false,1854619953420⟩⟩, [
        ⟨⟨false,1842356027006⟩,⟨false,1842974302692⟩⟩,
        ⟨⟨true,206812517427⟩,⟨true,206638211336⟩⟩,
        ⟨⟨false,23208347531⟩,⟨false,23239947709⟩⟩, ⟨⟨true,2615106310⟩,⟨true,2610173445⟩⟩,
        ⟨⟨false,293954562⟩,⟨false,294668439⟩⟩, ⟨⟨true,33247684⟩,⟨true,33148953⟩⟩,
        ⟨⟨false,3743083⟩,⟨false,3756354⟩⟩, ⟨⟨true,424965⟩,⟨true,423192⟩⟩,
        ⟨⟨false,47893⟩,⟨false,48153⟩⟩, ⟨⟨true,5483⟩,⟨true,5408⟩⟩,
        ⟨⟨false,591⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1854008254851⟩,⟨false,1854619953420⟩⟩,
        ⟨⟨true,208122972055⟩,⟨true,207948712875⟩⟩,
        ⟨⟨false,23355935795⟩,⟨false,23387610195⟩⟩, ⟨⟨true,2631767332⟩,⟨true,2626816962⟩⟩,
        ⟨⟨false,295833920⟩,⟨false,296550823⟩⟩, ⟨⟨true,33460637⟩,⟨true,33361444⟩⟩,
        ⟨⟨false,3767139⟩,⟨false,3780474⟩⟩, ⟨⟨true,427702⟩,⟨true,425920⟩⟩,
        ⟨⟨false,48206⟩,⟨false,48462⟩⟩, ⟨⟨true,5517⟩,⟨true,5443⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3201514403368⟩,⟨false,3202519379342⟩⟩, [
        ⟨⟨false,3183435825324⟩,⟨false,3184452063737⟩⟩,
        ⟨⟨true,337865559251⟩,⟨true,337576057891⟩⟩,
        ⟨⟨false,36016019669⟩,⟨false,36066523811⟩⟩, ⟨⟨true,3872774756⟩,⟨true,3865224414⟩⟩,
        ⟨⟨false,417159685⟩,⟨false,418207303⟩⟩, ⟨⟨true,45404285⟩,⟨true,45264989⟩⟩,
        ⟨⟨false,4936631⟩,⟨false,4954704⟩⟩, ⟨⟨true,543310⟩,⟨true,540955⟩⟩,
        ⟨⟨false,59515⟩,⟨false,59878⟩⟩, ⟨⟨true,6667⟩,⟨true,6536⟩⟩,
        ⟨⟨false,680⟩,⟨false,783⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3201514403368⟩,⟨false,3202519379342⟩⟩,
        ⟨⟨true,339805675616⟩,⟨true,339516295834⟩⟩,
        ⟨⟨false,36225428013⟩,⟨false,36276037592⟩⟩, ⟨⟨true,3895522183⟩,⟨true,3887947394⟩⟩,
        ⟨⟨false,419637944⟩,⟨false,420689657⟩⟩, ⟨⟨true,45676482⟩,⟨true,45536582⟩⟩,
        ⟨⟨false,4966530⟩,⟨false,4984684⟩⟩, ⟨⟨true,546627⟩,⟨true,544260⟩⟩,
        ⟨⟨false,59885⟩,⟨false,60247⟩⟩, ⟨⟨true,6708⟩,⟨true,6577⟩⟩,
        ⟨⟨false,685⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4172761775370⟩,⟨false,4174013278799⟩⟩, [
        ⟨⟨false,4151327182176⟩,⟨false,4152593095914⟩⟩,
        ⟨⟨true,418317332307⟩,⟨true,417952029705⟩⟩,
        ⟨⟨false,42707680763⟩,⟨false,42769199917⟩⟩, ⟨⟨true,4432611594⟩,⟨true,4423739146⟩⟩,
        ⟨⟨false,463891232⟩,⟨false,465084045⟩⟩, ⟨⟨true,49339029⟩,⟨true,49184558⟩⟩,
        ⟨⟨false,5266148⟩,⟨false,5285784⟩⟩, ⟨⟨true,571248⟩,⟨true,568709⟩⟩,
        ⟨⟨false,61838⟩,⟨false,62262⟩⟩, ⟨⟨true,6893⟩,⟨true,6711⟩⟩,
        ⟨⟨false,673⟩,⟨false,824⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4172761775370⟩,⟨false,4174013278799⟩⟩,
        ⟨⟨true,420537497814⟩,⟨true,420172376933⟩⟩,
        ⟨⟨false,42940526327⟩,⟨false,43002163249⟩⟩, ⟨⟨true,4457327342⟩,⟨true,4448427924⟩⟩,
        ⟨⟨false,466534760⟩,⟨false,467732017⟩⟩, ⟨⟨true,49625198⟩,⟨true,49470074⟩⟩,
        ⟨⟨false,5297225⟩,⟨false,5316946⟩⟩, ⟨⟨true,574662⟩,⟨true,572111⟩⟩,
        ⟨⟨false,62215⟩,⟨false,62640⟩⟩, ⟨⟨true,6934⟩,⟨true,6752⟩⟩,
        ⟨⟨false,678⟩,⟨false,832⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4867000710115⟩,⟨false,4868402059907⟩⟩, [
        ⟨⟨false,4843936275751⟩,⟨false,4845354023929⟩⟩,
        ⟨⟨true,465726836662⟩,⟨true,465311737064⟩⟩,
        ⟨⟨false,45958390705⟩,⟨false,46026116025⟩⟩, ⟨⟨true,4657194150⟩,⟨true,4647696258⟩⟩,
        ⟨⟨false,479376945⟩,⟨false,480627120⟩⟩, ⟨⟨true,50418600⟩,⟨true,50259116⟩⟩,
        ⟨⟨false,5340954⟩,⟨false,5361042⟩⟩, ⟨⟨true,576532⟩,⟨true,573915⟩⟩,
        ⟨⟨false,62181⟩,⟨false,62656⟩⟩, ⟨⟨true,6942⟩,⟨true,6712⟩⟩,
        ⟨⟨false,657⟩,⟨false,856⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4867000710115⟩,⟨false,4868402059907⟩⟩,
        ⟨⟨true,468059253140⟩,⟨true,467644372468⟩⟩,
        ⟨⟨false,46199000586⟩,⟨false,46266848188⟩⟩, ⟨⟨true,4682449500⟩,⟨true,4672923812⟩⟩,
        ⟨⟨false,482057991⟩,⟨false,483312704⟩⟩, ⟨⟨true,50707399⟩,⟨true,50547253⟩⟩,
        ⟨⟨false,5372216⟩,⟨false,5392387⟩⟩, ⟨⟨true,579960⟩,⟨true,577328⟩⟩,
        ⟨⟨false,62559⟩,⟨false,63035⟩⟩, ⟨⟨true,6983⟩,⟨true,6753⟩⟩,
        ⟨⟨false,662⟩,⟨false,864⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5359117388403⟩,⟨false,5360606289117⟩⟩, [
        ⟨⟨false,5335339510418⟩,⟨false,5336845973017⟩⟩,
        ⟨⟨true,492121163219⟩,⟨true,491673333629⟩⟩,
        ⟨⟨false,47381390372⟩,⟨false,47452447608⟩⟩, ⟨⟨true,4734742089⟩,⟨true,4724975198⟩⟩,
        ⟨⟨false,483598257⟩,⟨false,484868135⟩⟩, ⟨⟨true,50651863⟩,⟨true,50490981⟩⟩,
        ⟨⟨false,5353743⟩,⟨false,5373955⟩⟩, ⟨⟨true,577273⟩,⟨true,574600⟩⟩,
        ⟨⟨false,62196⟩,⟨false,62720⟩⟩, ⟨⟨true,6974⟩,⟨true,6696⟩⟩,
        ⟨⟨false,641⟩,⟨false,888⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5359117388403⟩,⟨false,5360606289117⟩⟩,
        ⟨⟨true,494492306178⟩,⟨true,494044714072⟩⟩,
        ⟨⟨false,47624116682⟩,⟨false,47695297712⟩⟩, ⟨⟨true,4760113922⟩,⟨true,4750319010⟩⟩,
        ⟨⟨false,486285726⟩,⟨false,487560161⟩⟩, ⟨⟨true,50941018⟩,⟨true,50779471⟩⟩,
        ⟨⟨false,5385023⟩,⟨false,5405321⟩⟩, ⟨⟨true,580703⟩,⟨true,578015⟩⟩,
        ⟨⟨false,62574⟩,⟨false,63099⟩⟩, ⟨⟨true,7015⟩,⟨true,6737⟩⟩,
        ⟨⟨false,646⟩,⟨false,896⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5705062508281⟩,⟨false,5706599847576⟩⟩, [
        ⟨⟨false,5681019893848⟩,⟨false,5682575406252⟩⟩,
        ⟨⟨true,505570116133⟩,⟨true,505100702147⟩⟩,
        ⟨⟨false,47909212446⟩,⟨false,47981925948⟩⟩, ⟨⟨true,4755826599⟩,⟨true,4745960352⟩⟩,
        ⟨⟨false,484441512⟩,⟨false,485716814⟩⟩, ⟨⟨true,50686379⟩,⟨true,50525188⟩⟩,
        ⟨⟨false,5355122⟩,⟨false,5375393⟩⟩, ⟨⟨true,577357⟩,⟨true,574635⟩⟩,
        ⟨⟨false,62180⟩,⟨false,62752⟩⟩, ⟨⟨true,7006⟩,⟨true,6680⟩⟩,
        ⟨⟨false,625⟩,⟨false,920⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5705062508281⟩,⟨false,5706599847576⟩⟩,
        ⟨⟨true,507951777233⟩,⟨true,507482607830⟩⟩,
        ⟨⟨false,48152361698⟩,⟨false,48225199424⟩⟩, ⟨⟨true,4781215643⟩,⟨true,4771321326⟩⟩,
        ⟨⟨false,487129683⟩,⟨false,488409548⟩⟩, ⟨⟨true,50975561⟩,⟨true,50813710⟩⟩,
        ⟨⟨false,5386402⟩,⟨false,5406761⟩⟩, ⟨⟨true,580787⟩,⟨true,578050⟩⟩,
        ⟨⟨false,62558⟩,⟨false,63131⟩⟩, ⟨⟨true,7047⟩,⟨true,6721⟩⟩,
        ⟨⟨false,630⟩,⟨false,928⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5946234205415⟩,⟨false,5947796186812⟩⟩, [
        ⟨⟨false,5922119790167⟩,⟨false,5923700208980⟩⟩,
        ⟨⟨true,511364184189⟩,⟨true,510880446690⟩⟩,
        ⟨⟨false,48052171037⟩,⟨false,48125594440⟩⟩, ⟨⟨true,4759489886⟩,⟨true,4749596095⟩⟩,
        ⟨⟨false,484536215⟩,⟨false,485812525⟩⟩, ⟨⟨true,50688950⟩,⟨true,50527684⟩⟩,
        ⟨⟨false,5355165⟩,⟨false,5375485⟩⟩, ⟨⟨true,577389⟩,⟨true,574619⟩⟩,
        ⟨⟨false,62164⟩,⟨false,62784⟩⟩, ⟨⟨true,7038⟩,⟨true,6664⟩⟩,
        ⟨⟨false,609⟩,⟨false,952⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5946234205415⟩,⟨false,5947796186812⟩⟩,
        ⟨⟨true,513747669531⟩,⟨true,513264178264⟩⟩,
        ⟨⟨false,48295367854⟩,⟨false,48368915575⟩⟩, ⟨⟨true,4784880201⟩,⟨true,4774958333⟩⟩,
        ⟨⟨false,487224418⟩,⟨false,488505291⟩⟩, ⟨⟨true,50978133⟩,⟨true,50816209⟩⟩,
        ⟨⟨false,5386445⟩,⟨false,5406853⟩⟩, ⟨⟨true,580819⟩,⟨true,578034⟩⟩,
        ⟨⟨false,62542⟩,⟨false,63163⟩⟩, ⟨⟨true,7079⟩,⟨true,6705⟩⟩,
        ⟨⟨false,614⟩,⟨false,960⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6112968707188⟩,⟨false,6114541423315⟩⟩, [
        ⟨⟨false,6088845871825⟩,⟨false,6090437088240⟩⟩,
        ⟨⟨true,512879867338⟩,⟨true,512386540241⟩⟩,
        ⟨⟨false,48068848542⟩,⟨false,48142470366⟩⟩, ⟨⟨true,4759697900⟩,⟨true,4749800476⟩⟩,
        ⟨⟨false,484538850⟩,⟨false,485815261⟩⟩, ⟨⟨true,50689014⟩,⟨true,50527699⟩⟩,
        ⟨⟨false,5355149⟩,⟨false,5375517⟩⟩, ⟨⟨true,577421⟩,⟨true,574603⟩⟩,
        ⟨⟨false,62148⟩,⟨false,62816⟩⟩, ⟨⟨true,7070⟩,⟨true,6648⟩⟩,
        ⟨⟨false,593⟩,⟨false,984⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6112968707188⟩,⟨false,6114541423315⟩⟩,
        ⟨⟨true,515263455768⟩,⟨true,514770374930⟩⟩,
        ⟨⟨false,48312046692⟩,⟨false,48385792848⟩⟩, ⟨⟨true,4785088234⟩,⟨true,4775162735⟩⟩,
        ⟨⟨false,487227054⟩,⟨false,488508027⟩⟩, ⟨⟨true,50978197⟩,⟨true,50816224⟩⟩,
        ⟨⟨false,5386429⟩,⟨false,5406885⟩⟩, ⟨⟨true,580851⟩,⟨true,578018⟩⟩,
        ⟨⟨false,62526⟩,⟨false,63195⟩⟩, ⟨⟨true,7111⟩,⟨true,6689⟩⟩,
        ⟨⟨false,598⟩,⟨false,992⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6227281938722⟩,⟨false,6228861971952⟩⟩, [
        ⟨⟨false,6203156000839⟩,⟨false,6204754565453⟩⟩,
        ⟨⟨true,512203535033⟩,⟨true,511703706178⟩⟩,
        ⟨⟨false,48074979097⟩,⟨false,48148687390⟩⟩, ⟨⟨true,4759635237⟩,⟨true,4749736512⟩⟩,
        ⟨⟨false,484539518⟩,⟨false,485815992⟩⟩, ⟨⟨true,50689027⟩,⟨true,50527664⟩⟩,
        ⟨⟨false,5355133⟩,⟨false,5375549⟩⟩, ⟨⟨true,577438⟩,⟨true,574572⟩⟩,
        ⟨⟨false,62132⟩,⟨false,62848⟩⟩, ⟨⟨true,7087⟩,⟨true,6617⟩⟩,
        ⟨⟨false,577⟩,⟨false,1016⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6227281938722⟩,⟨false,6228861971952⟩⟩,
        ⟨⟨true,514587091662⟩,⟨true,514087509358⟩⟩,
        ⟨⟨false,48318177595⟩,⟨false,48392010222⟩⟩, ⟨⟨true,4785025567⟩,⟨true,4775098768⟩⟩,
        ⟨⟨false,487227722⟩,⟨false,488508758⟩⟩, ⟨⟨true,50978210⟩,⟨true,50816189⟩⟩,
        ⟨⟨false,5386413⟩,⟨false,5406917⟩⟩, ⟨⟨true,580868⟩,⟨true,577987⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63227⟩⟩, ⟨⟨true,7128⟩,⟨true,6658⟩⟩,
        ⟨⟨false,582⟩,⟨false,1024⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6305002923623⟩,⟨false,6306591212400⟩⟩, [
        ⟨⟨false,6280859044054⟩,⟨false,6282465950167⟩⟩,
        ⟨⟨true,510572469675⟩,⟨true,510068171124⟩⟩,
        ⟨⟨false,48110682263⟩,⟨false,48184569485⟩⟩, ⟨⟨true,4758823665⟩,⟨true,4748918724⟩⟩,
        ⟨⟨false,484558574⟩,⟨false,485835271⟩⟩, ⟨⟨true,50688589⟩,⟨true,50527174⟩⟩,
        ⟨⟨false,5355123⟩,⟨false,5375587⟩⟩, ⟨⟨true,577454⟩,⟨true,574540⟩⟩,
        ⟨⟨false,62116⟩,⟨false,62880⟩⟩, ⟨⟨true,7103⟩,⟨true,6585⟩⟩,
        ⟨⟨false,561⟩,⟨false,1048⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6305002923623⟩,⟨false,6306591212400⟩⟩,
        ⟨⟨true,512955618349⟩,⟨true,512451567469⟩⟩,
        ⟨⟨false,48353890346⟩,⟨false,48427901904⟩⟩, ⟨⟨true,4784213764⟩,⟨true,4774280745⟩⟩,
        ⟨⟨false,487246784⟩,⟨false,488528043⟩⟩, ⟨⟨true,50977772⟩,⟨true,50815699⟩⟩,
        ⟨⟨false,5386403⟩,⟨false,5406955⟩⟩, ⟨⟨true,580884⟩,⟨true,577955⟩⟩,
        ⟨⟨false,62494⟩,⟨false,63259⟩⟩, ⟨⟨true,7144⟩,⟨true,6626⟩⟩,
        ⟨⟨false,566⟩,⟨false,1056⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6357406392312⟩,⟨false,6359002475742⟩⟩, [
        ⟨⟨false,6333227716025⟩,⟨false,6334842516483⟩⟩,
        ⟨⟨true,508680291235⟩,⟨true,508172884940⟩⟩,
        ⟨⟨false,48180044798⟩,⟨false,48254145720⟩⟩, ⟨⟨true,4756245051⟩,⟨true,4746328456⟩⟩,
        ⟨⟨false,484655711⟩,⟨false,485933036⟩⟩, ⟨⟨true,50684904⟩,⟨true,50523414⟩⟩,
        ⟨⟨false,5355243⟩,⟨false,5375756⟩⟩, ⟨⟨true,577470⟩,⟨true,574508⟩⟩,
        ⟨⟨false,62100⟩,⟨false,62912⟩⟩, ⟨⟨true,7119⟩,⟨true,6553⟩⟩,
        ⟨⟨false,545⟩,⟨false,1080⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6357406392312⟩,⟨false,6359002475742⟩⟩,
        ⟨⟨true,511062146313⟩,⟨true,510554989513⟩⟩,
        ⟨⟨false,48423301635⟩,⟨false,48497526874⟩⟩, ⟨⟨true,4781633289⟩,⟨true,4771688611⟩⟩,
        ⟨⟨false,487343992⟩,⟨false,488625878⟩⟩, ⟨⟨true,50974084⟩,⟨true,50811936⟩⟩,
        ⟨⟨false,5386523⟩,⟨false,5407124⟩⟩, ⟨⟨true,580900⟩,⟨true,577923⟩⟩,
        ⟨⟨false,62478⟩,⟨false,63291⟩⟩, ⟨⟨true,7160⟩,⟨true,6594⟩⟩,
        ⟨⟨false,550⟩,⟨false,1088⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6392446200409⟩,⟨false,6394048996702⟩⟩, [
        ⟨⟨false,6368220944887⟩,⟨false,6369842550203⟩⟩,
        ⟨⟨true,506883788540⟩,⟨true,506374200124⟩⟩,
        ⟨⟨false,48272942321⟩,⟨false,48347253948⟩⟩, ⟨⟨true,4751406637⟩,⟨true,4741474251⟩⟩,
        ⟨⟨false,484909470⟩,⟨false,486187918⟩⟩, ⟨⟨true,50671527⟩,⟨true,50509918⟩⟩,
        ⟨⟨false,5355931⟩,⟨false,5376499⟩⟩, ⟨⟨true,577455⟩,⟨true,574445⟩⟩,
        ⟨⟨false,62084⟩,⟨false,62944⟩⟩, ⟨⟨true,7135⟩,⟨true,6521⟩⟩,
        ⟨⟨false,529⟩,⟨false,1112⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6392446200409⟩,⟨false,6394048996702⟩⟩,
        ⟨⟨true,509263217719⟩,⟨true,508753880933⟩⟩,
        ⟨⟨false,48516326405⟩,⟨false,48590762352⟩⟩, ⟨⟨true,4776788157⟩,⟨true,4766827678⟩⟩,
        ⟨⟨false,487598109⟩,⟨false,488881117⟩⟩, ⟨⟨true,50960687⟩,⟨true,50798422⟩⟩,
        ⟨⟨false,5387213⟩,⟨false,5407867⟩⟩, ⟨⟨true,580885⟩,⟨true,577860⟩⟩,
        ⟨⟨false,62462⟩,⟨false,63323⟩⟩, ⟨⟨true,7176⟩,⟨true,6562⟩⟩,
        ⟨⟨false,534⟩,⟨false,1120⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6415681236281⟩,⟨false,6417289486426⟩⟩, [
        ⟨⟨false,6391404183999⟩,⟨false,6393031318518⟩⟩,
        ⟨⟨true,505339543478⟩,⟨true,504828411415⟩⟩,
        ⟨⟨false,48376248672⟩,⟨false,48450749207⟩⟩, ⟨⟨true,4744465633⟩,⟨true,4734515036⟩⟩,
        ⟨⟨false,485377817⟩,⟨false,486657891⟩⟩, ⟨⟨true,50639812⟩,⟨true,50478024⟩⟩,
        ⟨⟨false,5358069⟩,⟨false,5378693⟩⟩, ⟨⟨true,577332⟩,⟨true,574274⟩⟩,
        ⟨⟨false,62070⟩,⟨false,62978⟩⟩, ⟨⟨true,7151⟩,⟨true,6489⟩⟩,
        ⟨⟨false,513⟩,⟨false,1144⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6415681236281⟩,⟨false,6417289486426⟩⟩,
        ⟨⟨true,507715492605⟩,⟨true,507204614211⟩⟩,
        ⟨⟨false,48619867588⟩,⟨false,48694492478⟩⟩, ⟨⟨true,4769831239⟩,⟨true,4759852535⟩⟩,
        ⟨⟨false,488067538⟩,⟨false,489352173⟩⟩, ⟨⟨true,50928898⟩,⟨true,50766455⟩⟩,
        ⟨⟨false,5389355⟩,⟨false,5410064⟩⟩, ⟨⟨true,580762⟩,⟨true,577689⟩⟩,
        ⟨⟨false,62448⟩,⟨false,63357⟩⟩, ⟨⟨true,7192⟩,⟨true,6530⟩⟩,
        ⟨⟨false,518⟩,⟨false,1152⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6430960587679⟩,⟨false,6432573088301⟩⟩, [
        ⟨⟨false,6406632103928⟩,⟨false,6408263545808⟩⟩,
        ⟨⟨true,504091672478⟩,⟨true,503579432413⟩⟩,
        ⟨⟨false,48478799528⟩,⟨false,48553460262⟩⟩, ⟨⟨true,4736013493⟩,⟨true,4726044114⟩⟩,
        ⟨⟨false,486076436⟩,⟨false,487358532⟩⟩, ⟨⟨true,50581923⟩,⟨true,50419884⟩⟩,
        ⟨⟨false,5362859⟩,⟨false,5383552⟩⟩, ⟨⟨true,576955⟩,⟨true,573848⟩⟩,
        ⟨⟨false,62080⟩,⟨false,63036⟩⟩, ⟨⟨true,7167⟩,⟨true,6457⟩⟩,
        ⟨⟨false,497⟩,⟨false,1176⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6430960587679⟩,⟨false,6432573088301⟩⟩,
        ⟨⟨true,506463382619⟩,⟨true,505951398146⟩⟩,
        ⟨⟨false,48722768823⟩,⟨false,48797553990⟩⟩, ⟨⟨true,4761350056⟩,⟨true,4751352545⟩⟩,
        ⟨⟨false,488768573⟩,⟨false,490055235⟩⟩, ⟨⟨true,50870807⟩,⟨true,50708116⟩⟩,
        ⟨⟨false,5394165⟩,⟨false,5414940⟩⟩, ⟨⟨true,580384⟩,⟨true,577260⟩⟩,
        ⟨⟨false,62458⟩,⟨false,63415⟩⟩, ⟨⟨true,7208⟩,⟨true,6498⟩⟩,
        ⟨⟨false,502⟩,⟨false,1184⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6440924879378⟩,⟨false,6442540588075⟩⟩, [
        ⟨⟨false,6416549146422⟩,⟨false,6418183836588⟩⟩,
        ⟨⟨true,503126297661⟩,⟨true,502613249500⟩⟩,
        ⟨⟨false,48572966235⟩,⟨false,48647757910⟩⟩, ⟨⟨true,4726809131⟩,⟨true,4716821737⟩⟩,
        ⟨⟨false,486977980⟩,⟨false,488262349⟩⟩, ⟨⟨true,50493459⟩,⟨true,50331105⟩⟩,
        ⟨⟨false,5371536⟩,⟨false,5392308⟩⟩, ⟨⟨true,576122⟩,⟨true,572965⟩⟩,
        ⟨⟨false,62141⟩,⟨false,63145⟩⟩, ⟨⟨true,7183⟩,⟨true,6425⟩⟩,
        ⟨⟨false,481⟩,⟨false,1208⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6440924879378⟩,⟨false,6442540588075⟩⟩,
        ⟨⟨true,505493389306⟩,⟨true,504980598174⟩⟩,
        ⟨⟨false,48817387897⟩,⟨false,48892304130⟩⟩, ⟨⟨true,4752101292⟩,⟨true,4742085730⟩⟩,
        ⟨⟨false,489674484⟩,⟨false,490963423⟩⟩, ⟨⟨true,50781913⟩,⟨true,50618907⟩⟩,
        ⟨⟨false,5402886⟩,⟨false,5423739⟩⟩, ⟨⟨true,579547⟩,⟨true,576371⟩⟩,
        ⟨⟨false,62519⟩,⟨false,63524⟩⟩, ⟨⟨true,7224⟩,⟨true,6466⟩⟩,
        ⟨⟨false,486⟩,⟨false,1216⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6447369062724⟩,⟨false,6448987130259⟩⟩, [
        ⟨⟨false,6422952355014⟩,⟨false,6424589430744⟩⟩,
        ⟨⟨true,502403974365⟩,⟨true,501890339204⟩⟩,
        ⟨⟨false,48654574480⟩,⟨false,48729470270⟩⟩, ⟨⟨true,4717574835⟩,⟨true,4707571081⟩⟩,
        ⟨⟨false,488024490⟩,⟨false,489311252⟩⟩, ⟨⟨true,50374691⟩,⟨true,50211971⟩⟩,
        ⟨⟨false,5385017⟩,⟨false,5405879⟩⟩, ⟨⟨true,574607⟩,⟨true,571398⟩⟩,
        ⟨⟨false,62291⟩,⟨false,63346⟩⟩, ⟨⟨true,7187⟩,⟨true,6381⟩⟩,
        ⟨⟨false,465⟩,⟨false,1240⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6447369062724⟩,⟨false,6448987130259⟩⟩,
        ⟨⟨true,504766429435⟩,⟨true,504253052181⟩⟩,
        ⟨⟨false,48899521606⟩,⟨false,48974542124⟩⟩, ⟨⟨true,4742807350⟩,⟨true,4732775383⟩⟩,
        ⟨⟨false,490727772⟩,⟨false,492019117⟩⟩, ⟨⟨true,50662375⟩,⟨true,50499003⟩⟩,
        ⟨⟨false,5416454⟩,⟨false,5437400⟩⟩, ⟨⟨true,578024⟩,⟨true,574794⟩⟩,
        ⟨⟨false,62673⟩,⟨false,63726⟩⟩, ⟨⟨true,7228⟩,⟨true,6422⟩⟩,
        ⟨⟨false,470⟩,⟨false,1248⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5027059950656⟩,⟨false,5033113059266⟩⟩, [
        ⟨⟨false,4997772906895⟩,⟨false,5003831194701⟩⟩,
        ⟨⟨true,540571345711⟩,⟨true,539498603758⟩⟩,
        ⟨⟨false,58316299028⟩,⟨false,58478139939⟩⟩, ⟨⟨true,6334589565⟩,⟨true,6312037993⟩⟩,
        ⟨⟨false,684104768⟩,⟨false,687101990⟩⟩, ⟨⟨true,74626726⟩,⟨true,74240597⟩⟩,
        ⟨⟨false,8067099⟩,⟨false,8115783⟩⟩, ⟨⟨true,883747⟩,⟨true,877677⟩⟩,
        ⟨⟨false,95592⟩,⟨false,96367⟩⟩, ⟨⟨true,10539⟩,⟨true,10406⟩⟩,
        ⟨⟨false,1113⟩,⟨false,1176⟩⟩, ⟨⟨true,152⟩,⟨true,98⟩⟩], [
        ⟨⟨false,5027059950656⟩,⟨false,5033113059266⟩⟩,
        ⟨⟨true,543743301899⟩,⟨true,542668597707⟩⟩,
        ⟨⟨false,58659868619⟩,⟨false,58822199262⟩⟩, ⟨⟨true,6371958416⟩,⟨true,6349323234⟩⟩,
        ⟨⟨false,688156280⟩,⟨false,691165940⟩⟩, ⟨⟨true,75069251⟩,⟨true,74681400⟩⟩,
        ⟨⟨false,8115118⟩,⟨false,8164033⟩⟩, ⟨⟨true,889013⟩,⟨true,882914⟩⟩,
        ⟨⟨false,96162⟩,⟨false,96944⟩⟩, ⟨⟨true,10604⟩,⟨true,10469⟩⟩,
        ⟨⟨false,1120⟩,⟨false,1184⟩⟩, ⟨⟨true,152⟩,⟨true,101⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8227497731102⟩,⟨false,8236928255157⟩⟩, [
        ⟨⟨false,8184038010379⟩,⟨false,8193479856566⟩⟩,
        ⟨⟨true,840824220455⟩,⟨true,839179899546⟩⟩,
        ⟨⟨false,86553232553⟩,⟨false,86793189199⟩⟩, ⟨⟨true,9009589573⟩,⟨true,8977337538⟩⟩,
        ⟨⟨false,936124220⟩,⟨false,940262291⟩⟩, ⟨⟨true,98627245⟩,⟨true,98111509⟩⟩,
        ⟨⟨false,10331924⟩,⟨false,10395010⟩⟩, ⟨⟨true,1100571⟩,⟨true,1092904⟩⟩,
        ⟨⟨false,116064⟩,⟨false,117043⟩⟩, ⟨⟨true,12537⟩,⟨true,12335⟩⟩,
        ⟨⟨false,1274⟩,⟨false,1389⟩⟩, ⟨⟨true,196⟩,⟨true,91⟩⟩], [
        ⟨⟨false,8227497731102⟩,⟨false,8236928255157⟩⟩,
        ⟨⟨true,845334539150⟩,⟨true,843687669864⟩⟩,
        ⟨⟨false,87023297554⟩,⟨false,87263911335⟩⟩, ⟨⟨true,9058966605⟩,⟨true,9026604332⟩⟩,
        ⟨⟨false,941312530⟩,⟨false,945466613⟩⟩, ⟨⟨true,99178248⟩,⟨true,98660347⟩⟩,
        ⟨⟨false,10390227⟩,⟨false,10453598⟩⟩, ⟨⟨true,1106824⟩,⟨true,1099120⟩⟩,
        ⟨⟨false,116728⟩,⟨false,117709⟩⟩, ⟨⟨true,12607⟩,⟨true,12405⟩⟩,
        ⟨⟨false,1282⟩,⟨false,1398⟩⟩, ⟨⟨true,196⟩,⟨true,94⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10248180620347⟩,⟨false,10259443010796⟩⟩, [
        ⟨⟨false,10198224342341⟩,⟨false,10209502801336⟩⟩,
        ⟨⟨true,1002419727362⟩,⟨true,1000476543869⟩⟩,
        ⟨⟨false,99502309615⟩,⟨false,99778684399⟩⟩, ⟨⟨true,10055672548⟩,⟨true,10019470101⟩⟩,
        ⟨⟨false,1020197467⟩,⟨false,1024738104⟩⟩, ⟨⟨true,105465349⟩,⟨true,104910118⟩⟩,
        ⟨⟨false,10882954⟩,⟨false,10949842⟩⟩, ⟨⟨true,1145704⟩,⟨true,1137651⟩⟩,
        ⟨⟨false,119685⟩,⟨false,120745⟩⟩, ⟨⟨true,12862⟩,⟨true,12606⟩⟩,
        ⟨⟨false,1274⟩,⟨false,1438⟩⟩, ⟨⟨true,228⟩,⟨true,75⟩⟩], [
        ⟨⟨false,10248180620347⟩,⟨false,10259443010796⟩⟩,
        ⟨⟨true,1007453016937⟩,⟨true,1005507155947⟩⟩,
        ⟨⟨false,100014554765⟩,⟨false,100291639104⟩⟩,
        ⟨⟨true,10108468223⟩,⟨true,10072147835⟩⟩, ⟨⟨false,1025662247⟩,⟨false,1030219800⟩⟩,
        ⟨⟨true,106038909⟩,⟨true,105481414⟩⟩, ⟨⟨false,10943085⟩,⟨false,11010269⟩⟩,
        ⟨⟨true,1152108⟩,⟨true,1144014⟩⟩, ⟨⟨false,120363⟩,⟨false,121421⟩⟩,
        ⟨⟨true,12933⟩,⟨true,12677⟩⟩, ⟨⟨false,1282⟩,⟨false,1447⟩⟩, ⟨⟨true,228⟩,⟨true,78⟩⟩,
        ⟨⟨true,45⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11513442401679⟩,⟨false,11525663715772⟩⟩, [
        ⟨⟨false,11460715269623⟩,⟨false,11472955699044⟩⟩,
        ⟨⟨true,1085931362099⟩,⟨true,1083834369156⟩⟩,
        ⟨⟨false,105026661002⟩,⟨false,105319358124⟩⟩,
        ⟨⟨true,10424625919⟩,⟨true,10386920350⟩⟩, ⟨⟨false,1044725213⟩,⟨false,1049394739⟩⟩,
        ⟨⟨true,107118862⟩,⟨true,106553012⟩⟩, ⟨⟨false,10993350⟩,⟨false,11061115⟩⟩,
        ⟨⟨true,1153235⟩,⟨true,1145076⟩⟩, ⟨⟨false,120167⟩,⟨false,121277⟩⟩,
        ⟨⟨true,12920⟩,⟨true,12615⟩⟩, ⟨⟨false,1258⟩,⟨false,1470⟩⟩, ⟨⟨true,260⟩,⟨true,59⟩⟩], [
        ⟨⟨false,11513442401679⟩,⟨false,11525663715772⟩⟩,
        ⟨⟨true,1091148961920⟩,⟨true,1089049284524⟩⟩,
        ⟨⟨false,105551208693⟩,⟨false,105844630143⟩⟩,
        ⟨⟨true,10478247612⟩,⟨true,10440422135⟩⟩, ⟨⟨false,1050245373⟩,⟨false,1054932014⟩⟩,
        ⟨⟨true,107696173⟩,⟨true,107128043⟩⟩, ⟨⟨false,11053732⟩,⟨false,11121798⟩⟩,
        ⟨⟨true,1159657⟩,⟨true,1151457⟩⟩, ⟨⟨false,120846⟩,⟨false,121954⟩⟩,
        ⟨⟨true,12992⟩,⟨true,12686⟩⟩, ⟨⟨false,1266⟩,⟨false,1479⟩⟩, ⟨⟨true,260⟩,⟨true,62⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12299141157307⟩,⟨false,12311841182249⟩⟩, [
        ⟨⟨false,12245347797990⟩,⟨false,12258068627925⟩⟩,
        ⟨⟨true,1126726327965⟩,⟨true,1124551306349⟩⟩,
        ⟨⟨false,107152482333⟩,⟨false,107452110605⟩⟩,
        ⟨⟨true,10536789343⟩,⟨true,10498565160⟩⟩, ⟨⟨false,1050621960⟩,⟨false,1055327317⟩⟩,
        ⟨⟨true,107434383⟩,⟨true,106866139⟩⟩, ⟨⟨false,11010048⟩,⟨false,11077997⟩⟩,
        ⟨⟨true,1154163⟩,⟨true,1145951⟩⟩, ⟨⟨false,120191⟩,⟨false,121349⟩⟩,
        ⟨⟨true,12952⟩,⟨true,12599⟩⟩, ⟨⟨false,1242⟩,⟨false,1502⟩⟩, ⟨⟨true,292⟩,⟨true,43⟩⟩], [
        ⟨⟨false,12299141157307⟩,⟨false,12311841182249⟩⟩,
        ⟨⟨true,1131999913625⟩,⟨true,1129822218374⟩⟩,
        ⟨⟨false,107679987618⟩,⟨false,107980343873⟩⟩,
        ⟨⟨true,10590568518⟩,⟨true,10552224010⟩⟩, ⟨⟨false,1056150508⟩,⟨false,1060873010⟩⟩,
        ⟨⟨true,108012146⟩,⟨true,107441622⟩⟩, ⟨⟨false,11070455⟩,⟨false,11138707⟩⟩,
        ⟨⟨true,1160586⟩,⟨true,1152333⟩⟩, ⟨⟨false,120870⟩,⟨false,122026⟩⟩,
        ⟨⟨true,13024⟩,⟨true,12670⟩⟩, ⟨⟨false,1250⟩,⟨false,1511⟩⟩, ⟨⟨true,292⟩,⟨true,46⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12783007249628⟩,⟨false,12795930212227⟩⟩, [
        ⟨⟨false,12728865413273⟩,⟨false,12741809984863⟩⟩,
        ⟨⟨true,1144984622720⟩,⟨true,1142770326928⟩⟩,
        ⟨⟨false,107847011440⟩,⟨false,108149359157⟩⟩,
        ⟨⟨true,10563712745⟩,⟨true,10525334802⟩⟩, ⟨⟨false,1051664444⟩,⟨false,1056377795⟩⟩,
        ⟨⟨true,107475781⟩,⟨true,106907111⟩⟩, ⟨⟨false,11011652⟩,⟨false,11079665⟩⟩,
        ⟨⟨true,1154251⟩,⟨true,1145991⟩⟩, ⟨⟨false,120175⟩,⟨false,121381⟩⟩,
        ⟨⟨true,12984⟩,⟨true,12583⟩⟩, ⟨⟨false,1226⟩,⟨false,1534⟩⟩, ⟨⟨true,324⟩,⟨true,27⟩⟩], [
        ⟨⟨false,12783007249628⟩,⟨false,12795930212227⟩⟩,
        ⟨⟨true,1150271633719⟩,⟨true,1148054670352⟩⟩,
        ⟨⟨false,108375039786⟩,⟨false,108678116249⟩⟩,
        ⟨⟨true,10617512555⟩,⟨true,10579014219⟩⟩, ⟨⟨false,1057193807⟩,⟨false,1061924310⟩⟩,
        ⟨⟨true,108053578⟩,⟨true,107482628⟩⟩, ⟨⟨false,11072060⟩,⟨false,11140375⟩⟩,
        ⟨⟨true,1160674⟩,⟨true,1152373⟩⟩, ⟨⟨false,120854⟩,⟨false,122058⟩⟩,
        ⟨⟨true,13056⟩,⟨true,12654⟩⟩, ⟨⟨false,1234⟩,⟨false,1543⟩⟩, ⟨⟨true,324⟩,⟨true,30⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13078527850325⟩,⟨false,13091543095686⟩⟩, [
        ⟨⟨false,13024302333214⟩,⟨false,13037339492266⟩⟩,
        ⟨⟨true,1151914230740⟩,⟨true,1149680082072⟩⟩,
        ⟨⟨false,108013579596⟩,⟨false,108316852252⟩⟩,
        ⟨⟨true,10567871403⟩,⟨true,10529458976⟩⟩, ⟨⟨false,1051768925⟩,⟨false,1056483489⟩⟩,
        ⟨⟨true,107478540⟩,⟨true,106909792⟩⟩, ⟨⟨false,11011698⟩,⟨false,11079760⟩⟩,
        ⟨⟨true,1154283⟩,⟨true,1145975⟩⟩, ⟨⟨false,120159⟩,⟨false,121413⟩⟩,
        ⟨⟨true,13016⟩,⟨true,12567⟩⟩, ⟨⟨false,1210⟩,⟨false,1566⟩⟩, ⟨⟨true,356⟩,⟨true,11⟩⟩], [
        ⟨⟨false,13078527850325⟩,⟨false,13091543095686⟩⟩,
        ⟨⟨true,1157203312049⟩,⟨true,1154966497259⟩⟩,
        ⟨⟨false,108541660432⟩,⟨false,108845661961⟩⟩,
        ⟨⟨true,10621672580⟩,⟨true,10583139749⟩⟩, ⟨⟨false,1057298324⟩,⟨false,1062030040⟩⟩,
        ⟨⟨true,108056337⟩,⟨true,107485310⟩⟩, ⟨⟨false,11072106⟩,⟨false,11140470⟩⟩,
        ⟨⟨true,1160706⟩,⟨true,1152357⟩⟩, ⟨⟨false,120838⟩,⟨false,122090⟩⟩,
        ⟨⟨true,13088⟩,⟨true,12638⟩⟩, ⟨⟨false,1218⟩,⟨false,1575⟩⟩, ⟨⟨true,356⟩,⟨true,14⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13257524037040⟩,⟨false,13270568614223⟩⟩, [
        ⟨⟨false,13203289639333⟩,⟨false,13216356192973⟩⟩,
        ⟨⟨true,1153538550373⟩,⟨true,1151294129449⟩⟩,
        ⟨⟨false,108031171829⟩,⟨false,108334655579⟩⟩,
        ⟨⟨true,10568086353⟩,⟨true,10529670120⟩⟩, ⟨⟨false,1051771585⟩,⟨false,1056486251⟩⟩,
        ⟨⟨true,107478603⟩,⟨true,106909807⟩⟩, ⟨⟨false,11011682⟩,⟨false,11079792⟩⟩,
        ⟨⟨true,1154315⟩,⟨true,1145959⟩⟩, ⟨⟨false,120143⟩,⟨false,121445⟩⟩,
        ⟨⟨true,13048⟩,⟨true,12551⟩⟩, ⟨⟨false,1194⟩,⟨false,1598⟩⟩, ⟨⟨true,388⟩,⟨false,5⟩⟩], [
        ⟨⟨false,13257524037040⟩,⟨false,13270568614223⟩⟩,
        ⟨⟨true,1158827738209⟩,⟨true,1156580651161⟩⟩,
        ⟨⟨false,108559254011⟩,⟨false,108863466653⟩⟩,
        ⟨⟨true,10621887549⟩,⟨true,10583350910⟩⟩, ⟨⟨false,1057300984⟩,⟨false,1062032803⟩⟩,
        ⟨⟨true,108056400⟩,⟨true,107485325⟩⟩, ⟨⟨false,11072090⟩,⟨false,11140502⟩⟩,
        ⟨⟨true,1160738⟩,⟨true,1152341⟩⟩, ⟨⟨false,120822⟩,⟨false,122122⟩⟩,
        ⟨⟨true,13120⟩,⟨true,12622⟩⟩, ⟨⟨false,1202⟩,⟨false,1607⟩⟩, ⟨⟨true,388⟩,⟨false,2⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13365037550197⟩,⟨false,13378098745241⟩⟩, [
        ⟨⟨false,13310800642780⟩,⟨false,13323883840338⟩⟩,
        ⟨⟨true,1152960370164⟩,⟨true,1150709970462⟩⟩,
        ⟨⟨false,108036129050⟩,⟨false,108339684873⟩⟩,
        ⟨⟨true,10568038466⟩,⟨true,10529621207⟩⟩, ⟨⟨false,1051772064⟩,⟨false,1056486787⟩⟩,
        ⟨⟨true,107478618⟩,⟨true,106909774⟩⟩, ⟨⟨false,11011666⟩,⟨false,11079824⟩⟩,
        ⟨⟨true,1154332⟩,⟨true,1145928⟩⟩, ⟨⟨false,120127⟩,⟨false,121477⟩⟩,
        ⟨⟨true,13065⟩,⟨true,12520⟩⟩, ⟨⟨false,1178⟩,⟨false,1630⟩⟩, ⟨⟨true,405⟩,⟨false,36⟩⟩], [
        ⟨⟨false,13365037550197⟩,⟨false,13378098745241⟩⟩,
        ⟨⟨true,1158249533691⟩,⟨true,1155996468085⟩⟩,
        ⟨⟨false,108564211483⟩,⟨false,108868496199⟩⟩,
        ⟨⟨true,10621839658⟩,⟨true,10583301994⟩⟩, ⟨⟨false,1057301463⟩,⟨false,1062033339⟩⟩,
        ⟨⟨true,108056415⟩,⟨true,107485292⟩⟩, ⟨⟨false,11072074⟩,⟨false,11140534⟩⟩,
        ⟨⟨true,1160755⟩,⟨true,1152310⟩⟩, ⟨⟨false,120806⟩,⟨false,122154⟩⟩,
        ⟨⟨true,13137⟩,⟨true,12591⟩⟩, ⟨⟨false,1186⟩,⟨false,1639⟩⟩, ⟨⟨true,405⟩,⟨false,33⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13429075794233⟩,⟨false,13442157018450⟩⟩, [
        ⟨⟨false,13374825571535⟩,⟨false,13387928866201⟩⟩,
        ⟨⟨true,1151685905294⟩,⟨true,1149431492426⟩⟩,
        ⟨⟨false,108062613877⟩,⟨false,108366318904⟩⟩,
        ⟨⟨true,10567466156⟩,⟨true,10529044090⟩⟩, ⟨⟨false,1051784847⟩,⟨false,1056499748⟩⟩,
        ⟨⟨true,107478349⟩,⟨true,106909451⟩⟩, ⟨⟨false,11011652⟩,⟨false,11079858⟩⟩,
        ⟨⟨true,1154348⟩,⟨true,1145896⟩⟩, ⟨⟨false,120111⟩,⟨false,121509⟩⟩,
        ⟨⟨true,13081⟩,⟨true,12488⟩⟩, ⟨⟨false,1162⟩,⟨false,1662⟩⟩, ⟨⟨true,421⟩,⟨false,68⟩⟩], [
        ⟨⟨false,13429075794233⟩,⟨false,13442157018450⟩⟩,
        ⟨⟨true,1156974781043⟩,⟨true,1154717703044⟩⟩,
        ⟨⟨false,108590702748⟩,⟨false,108895136666⟩⟩,
        ⟨⟨true,10621267198⟩,⟨true,10582724732⟩⟩, ⟨⟨false,1057314248⟩,⟨false,1062046302⟩⟩,
        ⟨⟨true,108056145⟩,⟨true,107484969⟩⟩, ⟨⟨false,11072060⟩,⟨false,11140568⟩⟩,
        ⟨⟨true,1160771⟩,⟨true,1152278⟩⟩, ⟨⟨false,120790⟩,⟨false,122186⟩⟩,
        ⟨⟨true,13153⟩,⟨true,12559⟩⟩, ⟨⟨false,1170⟩,⟨false,1671⟩⟩, ⟨⟨true,421⟩,⟨false,65⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13466903349429⟩,⟨false,13480002556887⟩⟩, [
        ⟨⟨false,13412630196029⟩,⟨false,13425751543838⟩⟩,
        ⟨⟨true,1150381226438⟩,⟨true,1148124002906⟩⟩,
        ⟨⟨false,108108302607⟩,⟨false,108412183896⟩⟩,
        ⟨⟨true,10565843026⟩,⟨true,10527412079⟩⟩, ⟨⟨false,1051843290⟩,⟨false,1056558646⟩⟩,
        ⟨⟨true,107476239⟩,⟨true,106907275⟩⟩, ⟨⟨false,11011708⟩,⟨false,11079962⟩⟩,
        ⟨⟨true,1154364⟩,⟨true,1145864⟩⟩, ⟨⟨false,120095⟩,⟨false,121541⟩⟩,
        ⟨⟨true,13097⟩,⟨true,12456⟩⟩, ⟨⟨false,1146⟩,⟨false,1694⟩⟩, ⟨⟨true,437⟩,⟨false,100⟩⟩], [
        ⟨⟨false,13466903349429⟩,⟨false,13480002556887⟩⟩,
        ⟨⟨true,1155669287615⟩,⟨true,1153409399993⟩⟩,
        ⟨⟨false,108636420819⟩,⟨false,108941031005⟩⟩,
        ⟨⟨true,10619642995⟩,⟨true,10581091649⟩⟩, ⟨⟨false,1057372733⟩,⟨false,1062105239⟩⟩,
        ⟨⟨true,108054032⟩,⟨true,107482793⟩⟩, ⟨⟨false,11072116⟩,⟨false,11140672⟩⟩,
        ⟨⟨true,1160787⟩,⟨true,1152246⟩⟩, ⟨⟨false,120774⟩,⟨false,122218⟩⟩,
        ⟨⟨true,13169⟩,⟨true,12527⟩⟩, ⟨⟨false,1154⟩,⟨false,1703⟩⟩, ⟨⟨true,437⟩,⟨false,97⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13489063342925⟩,⟨false,13502176787352⟩⟩, [
        ⟨⟨false,13434763127042⟩,⟨false,13447898766870⟩⟩,
        ⟨⟨true,1149292434470⟩,⟨true,1147033200140⟩⟩,
        ⟨⟨false,108162253280⟩,⟨false,108466305211⟩⟩,
        ⟨⟨true,10563150171⟩,⟨true,10524707304⟩⟩, ⟨⟨false,1051978648⟩,⟨false,1056694807⟩⟩,
        ⟨⟨true,107469409⟩,⟨true,106900350⟩⟩, ⟨⟨false,11012036⟩,⟨false,11080338⟩⟩,
        ⟨⟨true,1154371⟩,⟨true,1145822⟩⟩, ⟨⟨false,120079⟩,⟨false,121573⟩⟩,
        ⟨⟨true,13113⟩,⟨true,12424⟩⟩, ⟨⟨false,1130⟩,⟨false,1726⟩⟩, ⟨⟨true,453⟩,⟨false,132⟩⟩], [
        ⟨⟨false,13489063342925⟩,⟨false,13502176787352⟩⟩,
        ⟨⟨true,1154579144932⟩,⟨true,1152317247414⟩⟩,
        ⟨⟨false,108690439395⟩,⟨false,108995220263⟩⟩,
        ⟨⟨true,10616946698⟩,⟨true,10578383431⟩⟩, ⟨⟨false,1057508266⟩,⟨false,1062241577⟩⟩,
        ⟨⟨true,108047194⟩,⟨true,107475860⟩⟩, ⟨⟨false,11072444⟩,⟨false,11141048⟩⟩,
        ⟨⟨true,1160794⟩,⟨true,1152204⟩⟩, ⟨⟨false,120758⟩,⟨false,122250⟩⟩,
        ⟨⟨true,13185⟩,⟨true,12495⟩⟩, ⟨⟨false,1138⟩,⟨false,1735⟩⟩, ⟨⟨true,453⟩,⟨false,129⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13501937638581⟩,⟨false,13515061562142⟩⟩, [
        ⟨⟨false,13447610953336⟩,⟨false,13460757108977⟩⟩,
        ⟨⟨true,1148470803384⟩,⟨true,1146210103875⟩⟩,
        ⟨⟨false,108215024901⟩,⟨false,108519227130⟩⟩,
        ⟨⟨true,10559745915⟩,⟨true,10521289741⟩⟩, ⟨⟨false,1052199199⟩,⟨false,1056916478⟩⟩,
        ⟨⟨true,107455080⟩,⟨true,106885887⟩⟩, ⟨⟨false,11012950⟩,⟨false,11081305⟩⟩,
        ⟨⟨true,1154334⟩,⟨true,1145737⟩⟩, ⟨⟨false,120063⟩,⟨false,121605⟩⟩,
        ⟨⟨true,13129⟩,⟨true,12392⟩⟩, ⟨⟨false,1114⟩,⟨false,1758⟩⟩, ⟨⟨true,469⟩,⟨false,164⟩⟩], [
        ⟨⟨false,13501937638581⟩,⟨false,13515061562142⟩⟩,
        ⟨⟨true,1153755806286⟩,⟨true,1151492444203⟩⟩,
        ⟨⟨false,108743321645⟩,⟨false,109048252897⟩⟩,
        ⟨⟨true,10613535245⟩,⟨true,10574958655⟩⟩, ⟨⟨false,1057729286⟩,⟨false,1062463718⟩⟩,
        ⟨⟨true,108032834⟩,⟨true,107461368⟩⟩, ⟨⟨false,11073360⟩,⟨false,11142020⟩⟩,
        ⟨⟨true,1160757⟩,⟨true,1152118⟩⟩, ⟨⟨false,120742⟩,⟨false,122282⟩⟩,
        ⟨⟨true,13201⟩,⟨true,12463⟩⟩, ⟨⟨false,1122⟩,⟨false,1767⟩⟩, ⟨⟨true,469⟩,⟨false,161⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13509355348100⟩,⟨false,13522486614367⟩⟩, [
        ⟨⟨false,13455005569958⟩,⟨false,13468159089186⟩⟩,
        ⟨⟨true,1147888229217⟩,⟨true,1145626464942⟩⟩,
        ⟨⟨false,108261054744⟩,⟨false,108565381769⟩⟩,
        ⟨⟨true,10556098505⟩,⟨true,10517629060⟩⟩, ⟨⟨false,1052489050⟩,⟨false,1057207677⟩⟩,
        ⟨⟨true,107432000⟩,⟨true,106862633⟩⟩, ⟨⟨false,11014771⟩,⟨false,11083187⟩⟩,
        ⟨⟨true,1154210⟩,⟨true,1145565⟩⟩, ⟨⟨false,120049⟩,⟨false,121639⟩⟩,
        ⟨⟨true,13145⟩,⟨true,12360⟩⟩, ⟨⟨false,1098⟩,⟨false,1790⟩⟩, ⟨⟨true,485⟩,⟨false,196⟩⟩], [
        ⟨⟨false,13509355348100⟩,⟨false,13522486614367⟩⟩,
        ⟨⟨true,1153171402175⟩,⟨true,1150906975380⟩⟩,
        ⟨⟨false,108789496912⟩,⟨false,109094553098⟩⟩,
        ⟨⟨true,10609876248⟩,⟨true,10571286363⟩⟩, ⟨⟨false,1058020065⟩,⟨false,1062755844⟩⟩,
        ⟨⟨true,108009681⟩,⟨true,107438041⟩⟩, ⟨⟨false,11075190⟩,⟨false,11143908⟩⟩,
        ⟨⟨true,1160633⟩,⟨true,1151944⟩⟩, ⟨⟨false,120728⟩,⟨false,122316⟩⟩,
        ⟨⟨true,13217⟩,⟨true,12431⟩⟩, ⟨⟨false,1106⟩,⟨false,1799⟩⟩, ⟨⟨true,485⟩,⟨false,193⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13513593813658⟩,⟨false,13526730040019⟩⟩, [
        ⟨⟨false,13459225405361⟩,⟨false,13472383894329⟩⟩,
        ⟨⟨true,1147492869527⟩,⟨true,1145230345626⟩⟩,
        ⟨⟨false,108298173017⟩,⟨false,108602599682⟩⟩,
        ⟨⟨true,10552606510⟩,⟨true,10514124789⟩⟩, ⟨⟨false,1052818243⟩,⟨false,1057538322⟩⟩,
        ⟨⟨true,107400922⟩,⟨true,106831350⟩⟩, ⟨⟨false,11017690⟩,⟨false,11086173⟩⟩,
        ⟨⟨true,1153955⟩,⟨true,1145260⟩⟩, ⟨⟨false,120052⟩,⟨false,121690⟩⟩,
        ⟨⟨true,13161⟩,⟨true,12328⟩⟩, ⟨⟨false,1082⟩,⟨false,1822⟩⟩, ⟨⟨true,501⟩,⟨false,228⟩⟩], [
        ⟨⟨false,13513593813658⟩,⟨false,13526730040019⟩⟩,
        ⟨⟨true,1152774289746⟩,⟨true,1150509102873⟩⟩,
        ⟨⟨false,108826780427⟩,⟨false,109131936428⟩⟩,
        ⟨⟨true,10606368642⟩,⟨true,10567766453⟩⟩, ⟨⟨false,1058350737⟩,⟨false,1063087970⟩⟩,
        ⟨⟨true,107978463⟩,⟨true,107406616⟩⟩, ⟨⟨false,11078124⟩,⟨false,11146907⟩⟩,
        ⟨⟨true,1160377⟩,⟨true,1151638⟩⟩, ⟨⟨false,120731⟩,⟨false,122368⟩⟩,
        ⟨⟨true,13233⟩,⟨true,12399⟩⟩, ⟨⟨false,1090⟩,⟨false,1831⟩⟩, ⟨⟨true,501⟩,⟨false,225⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13515995631053⟩,⟨false,13529135112041⟩⟩, [
        ⟨⟨false,13461613039519⟩,⟨false,13474774785723⟩⟩,
        ⟨⟨true,1147233400557⟩,⟨true,1144970346096⟩⟩,
        ⟨⟨false,108326413860⟩,⟨false,108630917869⟩⟩,
        ⟨⟨true,10549528006⟩,⟨true,10511035577⟩⟩, ⟨⟨false,1053154337⟩,⟨false,1057875866⟩⟩,
        ⟨⟨true,107364190⟩,⟨true,106794389⟩⟩, ⟨⟨false,11021693⟩,⟨false,11090246⟩⟩,
        ⟨⟨true,1153539⟩,⟨true,1144791⟩⟩, ⟨⟨false,120076⟩,⟨false,121762⟩⟩,
        ⟨⟨true,13177⟩,⟨true,12296⟩⟩, ⟨⟨false,1066⟩,⟨false,1854⟩⟩, ⟨⟨true,517⟩,⟨false,260⟩⟩], [
        ⟨⟨false,13515995631053⟩,⟨false,13529135112041⟩⟩,
        ⟨⟨true,1152513274635⟩,⟨true,1150247556402⟩⟩,
        ⟨⟨false,108855190082⟩,⟨false,109160423636⟩⟩,
        ⟨⟨true,10603271678⟩,⟨true,10564658746⟩⟩, ⟨⟨false,1058688853⟩,⟨false,1063427541⟩⟩,
        ⟨⟨true,107941510⟩,⟨true,107369436⟩⟩, ⟨⟨false,11082149⟩,⟨false,11151003⟩⟩,
        ⟨⟨true,1159956⟩,⟨true,1151168⟩⟩, ⟨⟨false,120755⟩,⟨false,122441⟩⟩,
        ⟨⟨true,13249⟩,⟨true,12367⟩⟩, ⟨⟨false,1074⟩,⟨false,1863⟩⟩, ⟨⟨true,517⟩,⟨false,257⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,834450788937⟩,⟨false,844267857042⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,834450788937⟩,⟨false,844267857042⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z98B1
