import Discharge.CalEarly.P3Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z9B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z9D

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

private def midA : Iv := ⟨⟨false,22371281523674⟩,⟨false,22373321384150⟩⟩
private def halfA : Iv := ⟨⟨false,4005393681744⟩,⟨false,4005457125478⟩⟩
private def midB : Iv := ⟨⟨false,30574365216917⟩,⟨false,30575416869022⟩⟩
private def halfB : Iv := ⟨⟨false,4196638359394⟩,⟨false,4197690011499⟩⟩
private def midDiff : Iv := ⟨⟨true,8203083693246⟩,⟨true,8202095484871⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132624205069⟩,⟨true,4132571998898⟩⟩,
    ⟨⟨false,131906865724⟩,⟨false,131907796619⟩⟩, ⟨⟨false,1165776666⟩,⟨false,1165867619⟩⟩,
    ⟨⟨true,13631235⟩,⟨true,13631099⟩⟩, ⟨⟨true,1034550⟩,⟨true,1034456⟩⟩,
    ⟨⟨false,11005⟩,⟨false,11009⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132568348461⟩,⟨false,4132627891586⟩⟩,
    ⟨⟨false,133619274293⟩,⟨false,133655312337⟩⟩, ⟨⟨false,1489406717⟩,⟨false,1490081399⟩⟩,
    ⟨⟨true,13066740⟩,⟨true,13053720⟩⟩, ⟨⟨true,1371008⟩,⟨true,1369704⟩⟩,
    ⟨⟨false,6401⟩,⟨false,6424⟩⟩, ⟨⟨false,2165⟩,⟨false,2172⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1759869279496⟩,⟨false,1760445024742⟩⟩, [
        ⟨⟨false,1748845539991⟩,⟨false,1749426475248⟩⟩,
        ⟨⟨true,195986320082⟩,⟨true,195831506371⟩⟩,
        ⟨⟨false,21958935628⟩,⟨false,21986584467⟩⟩, ⟨⟨true,2469942561⟩,⟨true,2465657251⟩⟩,
        ⟨⟨false,277230479⟩,⟨false,277847977⟩⟩, ⟨⟨true,31297698⟩,⟨true,31212549⟩⟩,
        ⟨⟨false,3518753⟩,⟨false,3530174⟩⟩, ⟨⟨true,398717⟩,⟨true,397189⟩⟩,
        ⟨⟨false,44878⟩,⟨false,45106⟩⟩, ⟨⟨true,5128⟩,⟨true,5056⟩⟩,
        ⟨⟨false,550⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1759869279496⟩,⟨false,1760445024742⟩⟩,
        ⟨⟨true,197224140039⟩,⟨true,197069315917⟩⟩,
        ⟨⟨false,22098112032⟩,⟨false,22125830148⟩⟩, ⟨⟨true,2485627779⟩,⟨true,2481326840⟩⟩,
        ⟨⟨false,278997013⟩,⟨false,279617176⟩⟩, ⟨⟨true,31497517⟩,⟨true,31411961⟩⟩,
        ⟨⟨false,3541288⟩,⟨false,3552775⟩⟩, ⟨⟨true,401273⟩,⟨true,399740⟩⟩,
        ⟨⟨false,45167⟩,⟨false,45393⟩⟩, ⟨⟨true,5161⟩,⟨true,5092⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3047639760822⟩,⟨false,3048587943602⟩⟩, [
        ⟨⟨false,3030496541887⟩,⟨false,3031453715249⟩⟩,
        ⟨⟨true,321006211428⟩,⟨true,320749005769⟩⟩,
        ⟨⟨false,34156490512⟩,⟨false,34200717598⟩⟩, ⟨⟨true,3665415307⟩,⟨true,3658848479⟩⟩,
        ⟨⟨false,394160287⟩,⟨false,395067641⟩⟩, ⟨⟨true,42811913⟩,⟨true,42691612⟩⟩,
        ⟨⟨false,4647605⟩,⟨false,4663182⟩⟩, ⟨⟨true,510409⟩,⟨true,508377⟩⟩,
        ⟨⟨false,55829⟩,⟨false,56153⟩⟩, ⟨⟨true,6243⟩,⟨true,6117⟩⟩,
        ⟨⟨false,632⟩,⟨false,737⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3047639760822⟩,⟨false,3048587943602⟩⟩,
        ⟨⟨true,322842616419⟩,⟨true,322585440628⟩⟩,
        ⟨⟨false,34354331182⟩,⟨false,34398656870⟩⟩, ⟨⟨true,3686865902⟩,⟨true,3680277226⟩⟩,
        ⟨⟨false,396493186⟩,⟨false,397404153⟩⟩, ⟨⟨true,43067647⟩,⟨true,42946821⟩⟩,
        ⟨⟨false,4675645⟩,⟨false,4691304⟩⟩, ⟨⟨true,513516⟩,⟨true,511471⟩⟩,
        ⟨⟨false,56174⟩,⟨false,56493⟩⟩, ⟨⟨true,6280⟩,⟨true,6158⟩⟩,
        ⟨⟨false,639⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3982177463374⟩,⟨false,3983360511084⟩⟩, [
        ⟨⟨false,3961817659872⟩,⟨false,3963012305426⟩⟩,
        ⟨⟨true,398266471656⟩,⟨true,397941854535⟩⟩,
        ⟨⟨false,40571025146⟩,⟨false,40624936446⟩⟩, ⟨⟨true,4200950151⟩,⟨true,4193226647⟩⟩,
        ⟨⟨false,438788508⟩,⟨false,439822537⟩⟩, ⟨⟨true,46561294⟩,⟨true,46427773⟩⟩,
        ⟨⟨false,4961119⟩,⟨false,4978058⟩⟩, ⟨⟨true,536927⟩,⟨true,534734⟩⟩,
        ⟨⟨false,58028⟩,⟨false,58413⟩⟩, ⟨⟨true,6455⟩,⟨true,6280⟩⟩,
        ⟨⟨false,623⟩,⟨false,777⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3982177463374⟩,⟨false,3983360511084⟩⟩,
        ⟨⟨true,400370802556⟩,⟨true,400046256537⟩⟩,
        ⟨⟨false,40791245069⟩,⟨false,40845266629⟩⟩, ⟨⟨true,4224276577⟩,⟨true,4216528945⟩⟩,
        ⟨⟨false,441278633⟩,⟨false,442316576⟩⟩, ⟨⟨true,46830288⟩,⟨true,46696206⟩⟩,
        ⟨⟨false,4990273⟩,⟨false,5007296⟩⟩, ⟨⟨true,540129⟩,⟨true,537921⟩⟩,
        ⟨⟨false,58381⟩,⟨false,58761⟩⟩, ⟨⟨true,6493⟩,⟨true,6321⟩⟩,
        ⟨⟨false,630⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4654775342080⟩,⟨false,4656101968497⟩⟩, [
        ⟨⟨false,4632843333433⟩,⟨false,4634183231804⟩⟩,
        ⟨⟨true,444098621400⟩,⟨true,443729695812⟩⟩,
        ⟨⟨false,43707296521⟩,⟨false,43766680303⟩⟩, ⟨⟨true,4417124441⟩,⟨true,4408851436⟩⟩,
        ⟨⟨false,453667301⟩,⟨false,454751626⟩⟩, ⟨⟨true,47596012⟩,⟨true,47458091⟩⟩,
        ⟨⟨false,5032698⟩,⟨false,5050034⟩⟩, ⟨⟨true,541970⟩,⟨true,539703⟩⟩,
        ⟨⟨false,58352⟩,⟨false,58788⟩⟩, ⟨⟨true,6504⟩,⟨true,6280⟩⟩,
        ⟨⟨false,607⟩,⟨false,809⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4654775342080⟩,⟨false,4656101968497⟩⟩,
        ⟨⟨true,446311017290⟩,⟨true,445942190567⟩⟩,
        ⟨⟨false,43934975239⟩,⟨false,43994473575⟩⟩, ⟨⟨true,4440968126⟩,⟨true,4432670245⟩⟩,
        ⟨⟨false,456193317⟩,⟨false,457281639⟩⟩, ⟨⟨true,47867518⟩,⟨true,47729026⟩⟩,
        ⟨⟨false,5062028⟩,⟨false,5079449⟩⟩, ⟨⟨true,545186⟩,⟨true,542905⟩⟩,
        ⟨⟨false,58707⟩,⟨false,59136⟩⟩, ⟨⟨true,6542⟩,⟨true,6321⟩⟩,
        ⟨⟨false,614⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5134856281811⟩,⟨false,5136267242873⟩⟩, [
        ⟨⟨false,5112231726967⟩,⟨false,5113656952710⟩⟩,
        ⟨⟨true,469783341813⟩,⟨true,469385270461⟩⟩,
        ⟨⟨false,45088899643⟩,⟨false,45151231862⟩⟩, ⟨⟨true,4492216131⟩,⟨true,4483705639⟩⟩,
        ⟨⟨false,457746617⟩,⟨false,458848314⟩⟩, ⟨⟨true,47820789⟩,⟨true,47681639⟩⟩,
        ⟨⟨false,5044999⟩,⟨false,5062450⟩⟩, ⟨⟨true,542681⟩,⟨true,540363⟩⟩,
        ⟨⟨false,58366⟩,⟨false,58850⟩⟩, ⟨⟨true,6536⟩,⟨true,6264⟩⟩,
        ⟨⟨false,591⟩,⟨false,841⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5134856281811⟩,⟨false,5136267242873⟩⟩,
        ⟨⟨true,472033244977⟩,⟨true,471635286888⟩⟩,
        ⟨⟨false,45318623182⟩,⟨false,45381071399⟩⟩, ⟨⟨true,4516172089⟩,⟨true,4507636510⟩⟩,
        ⟨⟨false,460278805⟩,⟨false,461384524⟩⟩, ⟨⟨true,48092637⟩,⟨true,47952917⟩⟩,
        ⟨⟨false,5074347⟩,⟨false,5091884⟩⟩, ⟨⟨true,545897⟩,⟨true,543565⟩⟩,
        ⟨⟨false,58721⟩,⟨false,59198⟩⟩, ⟨⟨true,6574⟩,⟨true,6305⟩⟩,
        ⟨⟨false,598⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5474695689476⟩,⟨false,5476153518799⟩⟩, [
        ⟨⟨false,5451812633631⟩,⟨false,5453285254431⟩⟩,
        ⟨⟨true,482954840400⟩,⟨true,482537519874⟩⟩,
        ⟨⟨false,45604433442⟩,⟨false,45668237775⟩⟩, ⟨⟨true,4512743453⟩,⟨true,4504144736⟩⟩,
        ⟨⟨false,458565658⟩,⟨false,459672175⟩⟩, ⟨⟨true,47854202⟩,⟨true,47714772⟩⟩,
        ⟨⟨false,5046331⟩,⟨false,5063839⟩⟩, ⟨⟨true,542760⟩,⟨true,540394⟩⟩,
        ⟨⟨false,58350⟩,⟨false,58882⟩⟩, ⟨⟨true,6568⟩,⟨true,6248⟩⟩,
        ⟨⟨false,575⟩,⟨false,873⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5474695689476⟩,⟨false,5476153518799⟩⟩,
        ⟨⟨true,485214986531⟩,⟨true,484797784834⟩⟩,
        ⟨⟨false,45834567670⟩,⟨false,45898488415⟩⟩, ⟨⟨true,4536716076⟩,⟨true,4528092221⟩⟩,
        ⟨⟨false,461098523⟩,⟨false,462209069⟩⟩, ⟨⟨true,48126078⟩,⟨true,47986080⟩⟩,
        ⟨⟨false,5075680⟩,⟨false,5093275⟩⟩, ⟨⟨true,545976⟩,⟨true,543596⟩⟩,
        ⟨⟨false,58705⟩,⟨false,59230⟩⟩, ⟨⟨true,6606⟩,⟨true,6289⟩⟩,
        ⟨⟨false,582⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5713275294493⟩,⟨false,5714757030686⟩⟩, [
        ⟨⟨false,5690321793681⟩,⟨false,5691818550488⟩⟩,
        ⟨⟨true,488662439695⟩,⟨true,488232311569⟩⟩,
        ⟨⟨false,45744753738⟩,⟨false,45809192724⟩⟩, ⟨⟨true,4516323695⟩,⟨true,4507700342⟩⟩,
        ⟨⟨false,458657946⟩,⟨false,459765369⟩⟩, ⟨⟨true,47856698⟩,⟨true,47717198⟩⟩,
        ⟨⟨false,5046373⟩,⟨false,5063930⟩⟩, ⟨⟨true,542792⟩,⟨true,540378⟩⟩,
        ⟨⟨false,58334⟩,⟨false,58914⟩⟩, ⟨⟨true,6600⟩,⟨true,6232⟩⟩,
        ⟨⟨false,559⟩,⟨false,905⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5713275294493⟩,⟨false,5714757030686⟩⟩,
        ⟨⟨true,490924369465⟩,⟨true,490494361418⟩⟩,
        ⟨⟨false,45974934302⟩,⟨false,46039489785⟩⟩, ⟨⟨true,4540297552⟩,⟨true,4531649055⟩⟩,
        ⟨⟨false,461190845⟩,⟨false,462302295⟩⟩, ⟨⟨true,48128575⟩,⟨true,47988507⟩⟩,
        ⟨⟨false,5075722⟩,⟨false,5093366⟩⟩, ⟨⟨true,546008⟩,⟨true,543580⟩⟩,
        ⟨⟨false,58689⟩,⟨false,59262⟩⟩, ⟨⟨true,6638⟩,⟨true,6273⟩⟩,
        ⟨⟨false,566⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5879384306312⟩,⟨false,5880876431559⟩⟩, [
        ⟨⟨false,5856422546114⟩,⟨false,5857929745781⟩⟩,
        ⟨⟨true,490158510282⟩,⟨true,489719770871⟩⟩,
        ⟨⟨false,45761128496⟩,⟨false,45825746638⟩⟩, ⟨⟨true,4516526593⟩,⟨true,4507899949⟩⟩,
        ⟨⟨false,458660508⟩,⟨false,459768024⟩⟩, ⟨⟨true,47856761⟩,⟨true,47717212⟩⟩,
        ⟨⟨false,5046357⟩,⟨false,5063962⟩⟩, ⟨⟨true,542824⟩,⟨true,540362⟩⟩,
        ⟨⟨false,58318⟩,⟨false,58946⟩⟩, ⟨⟨true,6632⟩,⟨true,6216⟩⟩,
        ⟨⟨false,543⟩,⟨false,937⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5879384306312⟩,⟨false,5880876431559⟩⟩,
        ⟨⟨true,492420540686⟩,⟨true,491981921339⟩⟩,
        ⟨⟨false,45991310359⟩,⟨false,46056045006⟩⟩, ⟨⟨true,4540500469⟩,⟨true,4531848680⟩⟩,
        ⟨⟨false,461193407⟩,⟨false,462304950⟩⟩, ⟨⟨true,48128638⟩,⟨true,47988521⟩⟩,
        ⟨⟨false,5075706⟩,⟨false,5093398⟩⟩, ⟨⟨true,546040⟩,⟨true,543564⟩⟩,
        ⟨⟨false,58673⟩,⟨false,59294⟩⟩, ⟨⟨true,6670⟩,⟨true,6257⟩⟩,
        ⟨⟨false,550⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5994079517980⟩,⟨false,5995578774691⟩⟩, [
        ⟨⟨false,5971114606309⟩,⟨false,5972628965052⟩⟩,
        ⟨⟨true,489472430384⟩,⟨true,489027814816⟩⟩,
        ⟨⟨false,45767363878⟩,⟨false,45832061616⟩⟩, ⟨⟨true,4516462621⟩,⟨true,4507834765⟩⟩,
        ⟨⟨false,458661195⟩,⟨false,459768769⟩⟩, ⟨⟨true,47856774⟩,⟨true,47717177⟩⟩,
        ⟨⟨false,5046341⟩,⟨false,5063994⟩⟩, ⟨⟨true,542841⟩,⟨true,540331⟩⟩,
        ⟨⟨false,58302⟩,⟨false,58978⟩⟩, ⟨⟨true,6649⟩,⟨true,6185⟩⟩,
        ⟨⟨false,527⟩,⟨false,969⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5994079517980⟩,⟨false,5995578774691⟩⟩,
        ⟨⟨true,491734428356⟩,⟨true,491289933135⟩⟩,
        ⟨⟨false,45997546098⟩,⟨false,46062360340⟩⟩, ⟨⟨true,4540436495⟩,⟨true,4531783491⟩⟩,
        ⟨⟨false,461194094⟩,⟨false,462305695⟩⟩, ⟨⟨true,48128651⟩,⟨true,47988486⟩⟩,
        ⟨⟨false,5075690⟩,⟨false,5093430⟩⟩, ⟨⟨true,546057⟩,⟨true,543533⟩⟩,
        ⟨⟨false,58657⟩,⟨false,59326⟩⟩, ⟨⟨true,6687⟩,⟨true,6226⟩⟩,
        ⟨⟨false,534⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6072619083879⟩,⟨false,6074126520712⟩⟩, [
        ⟨⟨false,6049635976834⟩,⟨false,6051158593438⟩⟩,
        ⟨⟨true,487820591403⟩,⟨true,487371900620⟩⟩,
        ⟨⟨false,45803590658⟩,⟨false,45868451109⟩⟩, ⟨⟨true,4515637778⟩,⟨true,4507004220⟩⟩,
        ⟨⟨false,458680591⟩,⟨false,459788374⟩⟩, ⟨⟨true,47856329⟩,⟨true,47716678⟩⟩,
        ⟨⟨false,5046331⟩,⟨false,5064032⟩⟩, ⟨⟨true,542857⟩,⟨true,540299⟩⟩,
        ⟨⟨false,58286⟩,⟨false,59010⟩⟩, ⟨⟨true,6665⟩,⟨true,6153⟩⟩,
        ⟨⟨false,511⟩,⟨false,1001⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6072619083879⟩,⟨false,6074126520712⟩⟩,
        ⟨⟨true,490082174948⟩,⟨true,489633605559⟩⟩,
        ⟨⟨false,46033782629⟩,⟨false,46098759584⟩⟩, ⟨⟨true,4539611415⟩,⟨true,4530952710⟩⟩,
        ⟨⟨false,461213496⟩,⟨false,462325304⟩⟩, ⟨⟨true,48128206⟩,⟨true,47987987⟩⟩,
        ⟨⟨false,5075680⟩,⟨false,5093468⟩⟩, ⟨⟨true,546073⟩,⟨true,543501⟩⟩,
        ⟨⟨false,58641⟩,⟨false,59358⟩⟩, ⟨⟨true,6703⟩,⟨true,6194⟩⟩,
        ⟨⟨false,518⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6125956497003⟩,⟨false,6127471744511⟩⟩, [
        ⟨⟨false,6102937936149⟩,⟨false,6104468454139⟩⟩,
        ⟨⟨true,485893338659⟩,⟨true,485441783818⟩⟩,
        ⟨⟨false,45874284753⟩,⟨false,45939341131⟩⟩, ⟨⟨true,4513008114⟩,⟨true,4504363860⟩⟩,
        ⟨⟨false,458779702⟩,⟨false,459888073⟩⟩, ⟨⟨true,47852569⟩,⟨true,47712843⟩⟩,
        ⟨⟨false,5046452⟩,⟨false,5064203⟩⟩, ⟨⟨true,542873⟩,⟨true,540267⟩⟩,
        ⟨⟨false,58270⟩,⟨false,59042⟩⟩, ⟨⟨true,6681⟩,⟨true,6121⟩⟩,
        ⟨⟨false,495⟩,⟨false,1033⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6125956497003⟩,⟨false,6127471744511⟩⟩,
        ⟨⟨true,488153603396⟩,⟨true,487702171612⟩⟩,
        ⟨⟨false,46104526446⟩,⟨false,46169699323⟩⟩, ⟨⟨true,4536979854⟩,⟨true,4528310449⟩⟩,
        ⟨⟨false,461312678⟩,⟨false,462425077⟩⟩, ⟨⟨true,48124441⟩,⟨true,47984150⟩⟩,
        ⟨⟨false,5075801⟩,⟨false,5093639⟩⟩, ⟨⟨true,546089⟩,⟨true,543469⟩⟩,
        ⟨⟨false,58625⟩,⟨false,59390⟩⟩, ⟨⟨true,6719⟩,⟨true,6162⟩⟩,
        ⟨⟨false,502⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6161879748792⟩,⟨false,6163401787082⟩⟩, [
        ⟨⟨false,6138813438011⟩,⟨false,6140350830803⟩⟩,
        ⟨⟨true,484051396466⟩,⟨true,483597805642⟩⟩,
        ⟨⟨false,45969537751⟩,⟨false,46034789403⟩⟩, ⟨⟨true,4508046826⟩,⟨true,4499387987⟩⟩,
        ⟨⟨false,459039911⟩,⟨false,460149319⟩⟩, ⟨⟨true,47838851⟩,⟨true,47699012⟩⟩,
        ⟨⟨false,5047159⟩,⟨false,5064961⟩⟩, ⟨⟨true,542858⟩,⟨true,540204⟩⟩,
        ⟨⟨false,58254⟩,⟨false,59074⟩⟩, ⟨⟨true,6697⟩,⟨true,6089⟩⟩,
        ⟨⟨false,479⟩,⟨false,1065⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6161879748792⟩,⟨false,6163401787082⟩⟩,
        ⟨⟨true,486309174233⟩,⟨true,485855708382⟩⟩,
        ⟨⟨false,46199909893⟩,⟨false,46265278055⟩⟩, ⟨⟨true,4532011675⟩,⟨true,4523327680⟩⟩,
        ⟨⟨false,461573253⟩,⟨false,462686690⟩⟩, ⟨⟨true,48110700⟩,⟨true,47970299⟩⟩,
        ⟨⟨false,5076509⟩,⟨false,5094397⟩⟩, ⟨⟨true,546074⟩,⟨true,543406⟩⟩,
        ⟨⟨false,58609⟩,⟨false,59422⟩⟩, ⟨⟨true,6735⟩,⟨true,6130⟩⟩,
        ⟨⟨false,486⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6185874683750⟩,⟨false,6187402287521⟩⟩, [
        ⟨⟨false,6162754920736⟩,⟨false,6164297947932⟩⟩,
        ⟨⟨true,482457081004⟩,⟨true,482002030376⟩⟩,
        ⟨⟨false,46076163723⟩,⟨false,46141592428⟩⟩, ⟨⟨true,4500884866⟩,⟨true,4492209037⟩⟩,
        ⟨⟨false,459523019⟩,⟨false,460633944⟩⟩, ⟨⟨true,47806146⟩,⟨true,47666137⟩⟩,
        ⟨⟨false,5049361⟩,⟨false,5067219⟩⟩, ⟨⟨true,542730⟩,⟨true,540027⟩⟩,
        ⟨⟨false,58240⟩,⟨false,59108⟩⟩, ⟨⟨true,6713⟩,⟨true,6057⟩⟩,
        ⟨⟨false,463⟩,⟨false,1097⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6185874683750⟩,⟨false,6187402287521⟩⟩,
        ⟨⟨true,484711268531⟩,⟨true,484256344703⟩⟩,
        ⟨⟨false,46306778056⟩,⟨false,46372323314⟩⟩, ⟨⟨true,4524833308⟩,⟨true,4516132310⟩⟩,
        ⟨⟨false,462057479⟩,⟨false,463172434⟩⟩, ⟨⟨true,48077922⟩,⟨true,47937348⟩⟩,
        ⟨⟨false,5078717⟩,⟨false,5096663⟩⟩, ⟨⟨true,545946⟩,⟨true,543229⟩⟩,
        ⟨⟨false,58595⟩,⟨false,59456⟩⟩, ⟨⟨true,6751⟩,⟨true,6098⟩⟩,
        ⟨⟨false,470⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6201769801595⟩,⟨false,6203301779108⟩⟩, [
        ⟨⟨false,6178596595757⟩,⟨false,6180144048671⟩⟩,
        ⟨⟨true,481159570162⟩,⟨true,480703458347⟩⟩,
        ⟨⟨false,46182739682⟩,⟨false,46248320306⟩⟩, ⟨⟨true,4492105505⟩,⟨true,4483411947⟩⟩,
        ⟨⟨false,460248308⟩,⟨false,461361138⟩⟩, ⟨⟨true,47746077⟩,⟨true,47605832⟩⟩,
        ⟨⟨false,5054329⟩,⟨false,5072254⟩⟩, ⟨⟨true,542337⟩,⟨true,539586⟩⟩,
        ⟨⟨false,58251⟩,⟨false,59167⟩⟩, ⟨⟨true,6729⟩,⟨true,6025⟩⟩,
        ⟨⟨false,447⟩,⟨false,1129⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6201769801595⟩,⟨false,6203301779108⟩⟩,
        ⟨⟨true,483409355208⟩,⟨true,482953371873⟩⟩,
        ⟨⟨false,46413717719⟩,⟨false,46479414979⟩⟩, ⟨⟨true,4516023814⟩,⟨true,4507305064⟩⟩,
        ⟨⟨false,462785272⟩,⟨false,463902134⟩⟩, ⟨⟨true,48017643⟩,⟨true,47876836⟩⟩,
        ⟨⟨false,5083704⟩,⟨false,5101716⟩⟩, ⟨⟨true,545553⟩,⟨true,542787⟩⟩,
        ⟨⟨false,58606⟩,⟨false,59516⟩⟩, ⟨⟨true,6767⟩,⟨true,6066⟩⟩,
        ⟨⟨false,454⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6212212390132⟩,⟨false,6213747695635⟩⟩, [
        ⟨⟨false,6188989739220⟩,⟨false,6190540556685⟩⟩,
        ⟨⟨true,480148529219⟩,⟨true,479691631748⟩⟩,
        ⟨⟨false,46281294222⟩,⟨false,46347000542⟩⟩, ⟨⟨true,4482478779⟩,⟨true,4473768044⟩⟩,
        ⟨⟨false,461190578⟩,⟨false,462305567⟩⟩, ⟨⟨true,47653678⟩,⟨true,47513131⟩⟩,
        ⟨⟨false,5063389⟩,⟨false,5081390⟩⟩, ⟨⟨true,541466⟩,⟨true,538663⟩⟩,
        ⟨⟨false,58315⟩,⟨false,59280⟩⟩, ⟨⟨true,6745⟩,⟨true,5993⟩⟩,
        ⟨⟨false,431⟩,⟨false,1161⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6212212390132⟩,⟨false,6213747695635⟩⟩,
        ⟨⟨true,482393484405⟩,⟨true,481936716649⟩⟩,
        ⟨⟨false,46512744999⟩,⟨false,46578568099⟩⟩, ⟨⟨true,4506350720⟩,⟨true,4497614758⟩⟩,
        ⟨⟨false,463732101⟩,⟨false,464851125⟩⟩, ⟨⟨true,47924796⟩,⟨true,47783688⟩⟩,
        ⟨⟨false,5092808⟩,⟨false,5110897⟩⟩, ⟨⟨true,544678⟩,⟨true,541862⟩⟩,
        ⟨⟨false,58671⟩,⟨false,59629⟩⟩, ⟨⟨true,6783⟩,⟨true,6034⟩⟩,
        ⟨⟨false,438⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6219016210184⟩,⟨false,6220553982310⟩⟩, [
        ⟨⟨false,6195750371218⟩,⟨false,6197303679351⟩⟩,
        ⟨⟨true,479386497548⟩,⟨true,478929020870⟩⟩,
        ⟨⟨false,46367319476⟩,⟨false,46433126988⟩⟩, ⟨⟨true,4472752521⟩,⟨true,4464026004⟩⟩,
        ⟨⟨false,462291949⟩,⟨false,463409242⟩⟩, ⟨⟨true,47528786⟩,⟨true,47387886⟩⟩,
        ⟨⟨false,5077553⟩,⟨false,5095644⟩⟩, ⟨⟨true,539874⟩,⟨true,537019⟩⟩,
        ⟨⟨false,58476⟩,⟨false,59490⟩⟩, ⟨⟨true,6748⟩,⟨true,5948⟩⟩,
        ⟨⟨false,415⟩,⟨false,1193⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6219016210184⟩,⟨false,6220553982310⟩⟩,
        ⟨⟨true,481626569650⟩,⟨true,481169223376⟩⟩,
        ⟨⟨false,46599323203⟩,⟨false,46665247678⟩⟩, ⟨⟨true,4496561746⟩,⟨true,4487809959⟩⟩,
        ⟨⟨false,464840597⟩,⟨false,465961933⟩⟩, ⟨⟨true,47799092⟩,⟨true,47657631⟩⟩,
        ⟨⟨false,5107065⟩,⟨false,5125245⟩⟩, ⟨⟨true,543079⟩,⟨true,540209⟩⟩,
        ⟨⟨false,58833⟩,⟨false,59839⟩⟩, ⟨⟨true,6786⟩,⟨true,5989⟩⟩,
        ⟨⟨false,422⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5741910209314⟩,⟨false,5748850132813⟩⟩, [
        ⟨⟨false,5704976121298⟩,⟨false,5711923653899⟩⟩,
        ⟨⟨true,648492749765⟩,⟨true,647189660868⟩⟩,
        ⟨⟨false,73517821826⟩,⟨false,73725116070⟩⟩, ⟨⟨true,8392813848⟩,⟨true,8362403965⟩⟩,
        ⟨⟨false,952446067⟩,⟨false,956697936⟩⟩, ⟨⟨true,109196771⟩,⟨true,108620756⟩⟩,
        ⟨⟨false,12403369⟩,⟨false,12479718⟩⟩, ⟨⟨true,1428087⟩,⟨true,1418103⟩⟩,
        ⟨⟨false,162322⟩,⟨false,163639⟩⟩, ⟨⟨true,18790⟩,⟨true,18585⟩⟩,
        ⟨⟨false,2110⟩,⟨false,2181⟩⟩, ⟨⟨true,277⟩,⟨true,219⟩⟩], [
        ⟨⟨false,5741910209314⟩,⟨false,5748850132813⟩⟩,
        ⟨⟨true,652696470977⟩,⟨true,651390823053⟩⟩,
        ⟨⟨false,73996322192⟩,⟨false,74204302971⟩⟩, ⟨⟨true,8447508334⟩,⟨true,8416974517⟩⟩,
        ⟨⟨false,958677524⟩,⟨false,962948818⟩⟩, ⟨⟨true,109912070⟩,⟨true,109333229⟩⟩,
        ⟨⟨false,12484931⟩,⟨false,12561673⟩⟩, ⟨⟨true,1437488⟩,⟨true,1427452⟩⟩,
        ⟨⟨false,163391⟩,⟨false,164718⟩⟩, ⟨⟨true,18913⟩,⟨true,18709⟩⟩,
        ⟨⟨false,2123⟩,⟨false,2196⟩⟩, ⟨⟨true,277⟩,⟨true,220⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9342932415865⟩,⟨false,9353689982962⟩⟩, [
        ⟨⟨false,9288381105634⟩,⟨false,9299154584811⟩⟩,
        ⟨⟨true,1003462040167⟩,⟨true,1001472532540⟩⟩,
        ⟨⟨false,108607643416⟩,⟨false,108913924290⟩⟩,
        ⟨⟨true,11887362217⟩,⟨true,11844006868⟩⟩, ⟨⟨false,1298491598⟩,⟨false,1304345521⟩⟩,
        ⟨⟨true,143841470⟩,⟨true,143074033⟩⟩, ⟨⟨false,15839387⟩,⟨false,15938092⟩⟩,
        ⟨⟨true,1773905⟩,⟨true,1761327⟩⟩, ⟨⟨false,196650⟩,⟨false,198288⟩⟩,
        ⟨⟨true,22288⟩,⟨true,22004⟩⟩, ⟨⟨false,2432⟩,⟨false,2554⟩⟩, ⟨⟨true,339⟩,⟨true,228⟩⟩], [
        ⟨⟨false,9342932415865⟩,⟨false,9353689982962⟩⟩,
        ⟨⟨true,1009414493410⟩,⟨true,1007421684725⟩⟩,
        ⟨⟨false,109259882434⟩,⟨false,109567081587⟩⟩,
        ⟨⟨true,11959393802⟩,⟨true,11915875483⟩⟩, ⟨⟨false,1306448210⟩,⟨false,1312327070⟩⟩,
        ⟨⟨true,144729820⟩,⟨true,143958842⟩⟩, ⟨⟨false,15938197⟩,⟨false,16037377⟩⟩,
        ⟨⟨true,1785045⟩,⟨true,1772405⟩⟩, ⟨⟨false,197890⟩,⟨false,199542⟩⟩,
        ⟨⟨true,22430⟩,⟨true,22143⟩⟩, ⟨⟨false,2445⟩,⟨false,2571⟩⟩, ⟨⟨true,339⟩,⟨true,229⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11580843733606⟩,⟨false,11593641702435⟩⟩, [
        ⟨⟨false,11518338166122⟩,⟨false,11531158251867⟩⟩,
        ⟨⟨true,1191590468742⟩,⟨true,1189246089476⟩⟩,
        ⟨⟨false,124458587639⟩,⟨false,124810524158⟩⟩,
        ⟨⟨true,13233926647⟩,⟨true,13185354406⟩⟩, ⟨⟨false,1412273420⟩,⟨false,1418686844⟩⟩,
        ⟨⟨true,153573662⟩,⟨true,152748491⟩⟩, ⟨⟨false,16663850⟩,⟨false,16768385⟩⟩,
        ⟨⟨true,1844916⟩,⟨true,1831732⟩⟩, ⟨⟨false,202658⟩,⟨false,204395⟩⟩,
        ⟨⟨true,22835⟩,⟨true,22496⟩⟩, ⟨⟨false,2451⟩,⟨false,2623⟩⟩, ⟨⟨true,371⟩,⟨true,212⟩⟩], [
        ⟨⟨false,11580843733606⟩,⟨false,11593641702435⟩⟩,
        ⟨⟨true,1198216190118⟩,⟨true,1195868356135⟩⟩,
        ⟨⟨false,125167925037⟩,⟨false,125520851471⟩⟩,
        ⟨⟨true,13310824311⟩,⟨true,13262077935⟩⟩, ⟨⟨false,1420643783⟩,⟨false,1427083535⟩⟩,
        ⟨⟨true,154497509⟩,⟨true,153668642⟩⟩, ⟨⟨false,16765684⟩,⟨false,16870714⟩⟩,
        ⟨⟨true,1856318⟩,⟨true,1843068⟩⟩, ⟨⟨false,203918⟩,⟨false,205669⟩⟩,
        ⟨⟨true,22979⟩,⟨true,22637⟩⟩, ⟨⟨false,2464⟩,⟨false,2640⟩⟩, ⟨⟨true,371⟩,⟨true,213⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12959029038243⟩,⟨false,12972879125379⟩⟩, [
        ⟨⟨false,12893183916959⟩,⟨false,12907060012042⟩⟩,
        ⟨⟨true,1287261233095⟩,⟨true,1284736225311⟩⟩,
        ⟨⟨false,131115482782⟩,⟨false,131487662753⟩⟩,
        ⟨⟨true,13701646971⟩,⟨true,13651110813⟩⟩, ⟨⟨false,1444975792⟩,⟨false,1451566451⟩⟩,
        ⟨⟨true,155893024⟩,⟨true,155052506⟩⟩, ⟨⟨false,16826703⟩,⟨false,16932557⟩⟩,
        ⟨⟨true,1856590⟩,⟨true,1843264⟩⟩, ⟨⟨false,203455⟩,⟨false,205249⟩⟩,
        ⟨⟨true,22918⟩,⟨true,22530⟩⟩, ⟨⟨false,2435⟩,⟨false,2655⟩⟩, ⟨⟨true,403⟩,⟨true,196⟩⟩], [
        ⟨⟨false,12959029038243⟩,⟨false,12972879125379⟩⟩,
        ⟨⟨true,1294120613827⟩,⟨true,1291592148532⟩⟩,
        ⟨⟨false,131841226124⟩,⟨false,132214415929⟩⟩,
        ⟨⟨true,13779703340⟩,⟨true,13728990221⟩⟩, ⟨⟨false,1453427860⟩,⟨false,1460045153⟩⟩,
        ⟨⟨true,156822696⟩,⟨true,155978451⟩⟩, ⟨⟨false,16928949⟩,⟨false,17035302⟩⟩,
        ⟨⟨true,1868021⟩,⟨true,1854628⟩⟩, ⟨⟨false,204717⟩,⟨false,206524⟩⟩,
        ⟨⟨true,23062⟩,⟨true,22671⟩⟩, ⟨⟨false,2448⟩,⟨false,2672⟩⟩, ⟨⟨true,403⟩,⟨true,197⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13800075570973⟩,⟨false,13814443027443⟩⟩, [
        ⟨⟨false,13732966079187⟩,⟨false,13747361661481⟩⟩,
        ⟨⟨true,1333219596141⟩,⟨true,1330603902070⟩⟩,
        ⟨⟨false,133635911554⟩,⟨false,134016597668⟩⟩,
        ⟨⟨true,13841628773⟩,⟨true,13790422178⟩⟩, ⟨⟨false,1452719433⟩,⟨false,1459358836⟩⟩,
        ⟨⟨true,156329180⟩,⟨true,155485248⟩⟩, ⟨⟨false,16850996⟩,⟨false,16957113⟩⟩,
        ⟨⟨true,1858001⟩,⟨true,1844615⟩⟩, ⟨⟨false,203508⟩,⟨false,205351⟩⟩,
        ⟨⟨true,22950⟩,⟨true,22514⟩⟩, ⟨⟨false,2419⟩,⟨false,2687⟩⟩, ⟨⟨true,435⟩,⟨true,180⟩⟩], [
        ⟨⟨false,13800075570973⟩,⟨false,13814443027443⟩⟩,
        ⟨⟨true,1340148846304⟩,⟨true,1337529710799⟩⟩,
        ⟨⟨false,134365539516⟩,⟨false,134747240321⟩⟩,
        ⟨⟨true,13919902841⟩,⟨true,13868518681⟩⟩, ⟨⟨false,1461183698⟩,⟨false,1467849787⟩⟩,
        ⟨⟨true,157259542⟩,⟨true,156411884⟩⟩, ⟨⟨false,16953281⟩,⟨false,17059895⟩⟩,
        ⟨⟨true,1869434⟩,⟨true,1855980⟩⟩, ⟨⟨false,204770⟩,⟨false,206627⟩⟩,
        ⟨⟨true,23094⟩,⟨true,22655⟩⟩, ⟨⟨false,2432⟩,⟨false,2704⟩⟩, ⟨⟨true,435⟩,⟨true,181⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14308679957122⟩,⟨false,14323284914953⟩⟩, [
        ⟨⟨false,14241163931435⟩,⟨false,14255798007092⟩⟩,
        ⟨⟨true,1353437962183⟩,⟨true,1350777058707⟩⟩,
        ⟨⟨false,134445997552⟩,⟨false,134829986964⟩⟩,
        ⟨⟨true,13874713558⟩,⟨true,13823310272⟩⟩, ⟨⟨false,1454068355⟩,⟨false,1460718514⟩⟩,
        ⟨⟨true,156385610⟩,⟨true,155541084⟩⟩, ⟨⟨false,16853308⟩,⟨false,16959497⟩⟩,
        ⟨⟨true,1858124⟩,⟨true,1844689⟩⟩, ⟨⟨false,203492⟩,⟨false,205383⟩⟩,
        ⟨⟨true,22982⟩,⟨true,22498⟩⟩, ⟨⟨false,2403⟩,⟨false,2719⟩⟩, ⟨⟨true,467⟩,⟨true,164⟩⟩], [
        ⟨⟨false,14308679957122⟩,⟨false,14323284914953⟩⟩,
        ⟨⟨true,1360383708339⟩,⟨true,1357719371815⟩⟩,
        ⟨⟨false,135176302451⟩,⟨false,135561307557⟩⟩,
        ⟨⟨true,13953015759⟩,⟨true,13901434802⟩⟩, ⟨⟨false,1462533790⟩,⟨false,1469210642⟩⟩,
        ⟨⟨true,157316021⟩,⟨true,156467771⟩⟩, ⟨⟨false,16955594⟩,⟨false,17062279⟩⟩,
        ⟨⟨true,1869557⟩,⟨true,1856054⟩⟩, ⟨⟨false,204754⟩,⟨false,206659⟩⟩,
        ⟨⟨true,23126⟩,⟨true,22639⟩⟩, ⟨⟨false,2416⟩,⟨false,2736⟩⟩, ⟨⟨true,467⟩,⟨true,165⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14613460924168⟩,⟨false,14628163064590⟩⟩, [
        ⟨⟨false,14545848758598⟩,⟨false,14560580388342⟩⟩,
        ⟨⟨true,1360982165277⟩,⟨true,1358298614898⟩⟩,
        ⟨⟨false,134637316265⟩,⟨false,135022417875⟩⟩,
        ⟨⟨true,13879754101⟩,⟨true,13828307152⟩⟩, ⟨⟨false,1454201864⟩,⟨false,1460853624⟩⟩,
        ⟨⟨true,156389321⟩,⟨true,155544703⟩⟩, ⟨⟨false,16853384⟩,⟨false,16959624⟩⟩,
        ⟨⟨true,1858156⟩,⟨true,1844673⟩⟩, ⟨⟨false,203476⟩,⟨false,205415⟩⟩,
        ⟨⟨true,23014⟩,⟨true,22482⟩⟩, ⟨⟨false,2387⟩,⟨false,2751⟩⟩, ⟨⟨true,499⟩,⟨true,148⟩⟩], [
        ⟨⟨false,14613460924168⟩,⟨false,14628163064590⟩⟩,
        ⟨⟨true,1367930420228⟩,⟨true,1365243438807⟩⟩,
        ⟨⟨false,135367688255⟩,⟨false,135753805713⟩⟩,
        ⟨⟨true,13958058138⟩,⟨true,13906433513⟩⟩, ⟨⟨false,1462667350⟩,⟨false,1469345802⟩⟩,
        ⟨⟨true,157319732⟩,⟨true,156471392⟩⟩, ⟨⟨false,16955670⟩,⟨false,17062407⟩⟩,
        ⟨⟨true,1869589⟩,⟨true,1856038⟩⟩, ⟨⟨false,204738⟩,⟨false,206691⟩⟩,
        ⟨⟨true,23158⟩,⟨true,22623⟩⟩, ⟨⟨false,2400⟩,⟨false,2768⟩⟩, ⟨⟨true,499⟩,⟨true,149⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14794446201649⟩,⟨false,14809179259844⟩⟩, [
        ⟨⟨false,14726823916774⟩,⟨false,14741586541086⟩⟩,
        ⟨⟨true,1362729610104⟩,⟨true,1360034454927⟩⟩,
        ⟨⟨false,134657351590⟩,⟨false,135042704525⟩⟩,
        ⟨⟨true,13880013226⟩,⟨true,13828561511⟩⟩, ⟨⟨false,1454205258⟩,⟨false,1460857139⟩⟩,
        ⟨⟨true,156389397⟩,⟨true,155544730⟩⟩, ⟨⟨false,16853368⟩,⟨false,16959656⟩⟩,
        ⟨⟨true,1858188⟩,⟨true,1844657⟩⟩, ⟨⟨false,203460⟩,⟨false,205447⟩⟩,
        ⟨⟨true,23046⟩,⟨true,22466⟩⟩, ⟨⟨false,2371⟩,⟨false,2783⟩⟩, ⟨⟨true,531⟩,⟨true,132⟩⟩], [
        ⟨⟨false,14794446201649⟩,⟨false,14809179259844⟩⟩,
        ⟨⟨true,1369677993413⟩,⟨true,1366979407223⟩⟩,
        ⟨⟨false,135387725301⟩,⟨false,135774094097⟩⟩,
        ⟨⟨true,13958317288⟩,⟨true,13906687895⟩⟩, ⟨⟨false,1462670745⟩,⟨false,1469349319⟩⟩,
        ⟨⟨true,157319808⟩,⟨true,156471419⟩⟩, ⟨⟨false,16955654⟩,⟨false,17062439⟩⟩,
        ⟨⟨true,1869621⟩,⟨true,1856022⟩⟩, ⟨⟨false,204722⟩,⟨false,206723⟩⟩,
        ⟨⟨true,23190⟩,⟨true,22607⟩⟩, ⟨⟨false,2384⟩,⟨false,2800⟩⟩, ⟨⟨true,531⟩,⟨true,133⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14900938016628⟩,⟨false,14915688266548⟩⟩, [
        ⟨⟨false,14833313059613⟩,⟨false,14848092905722⟩⟩,
        ⟨⟨true,1362140892792⟩,⟨true,1359439119998⟩⟩,
        ⟨⟨false,134662624778⟩,⟨false,135048059506⟩⟩,
        ⟨⟨true,13879960132⟩,⟨true,13828507219⟩⟩, ⟨⟨false,1454205813⟩,⟨false,1460857755⟩⟩,
        ⟨⟨true,156389410⟩,⟨true,155544695⟩⟩, ⟨⟨false,16853352⟩,⟨false,16959688⟩⟩,
        ⟨⟨true,1858205⟩,⟨true,1844626⟩⟩, ⟨⟨false,203444⟩,⟨false,205479⟩⟩,
        ⟨⟨true,23063⟩,⟨true,22435⟩⟩, ⟨⟨false,2355⟩,⟨false,2815⟩⟩, ⟨⟨true,548⟩,⟨true,101⟩⟩], [
        ⟨⟨false,14900938016628⟩,⟨false,14915688266548⟩⟩,
        ⟨⟨true,1369089249124⟩,⟨true,1366384045577⟩⟩,
        ⟨⟨false,135392998777⟩,⟨false,135779449370⟩⟩,
        ⟨⟨true,13958264189⟩,⟨true,13906633600⟩⟩, ⟨⟨false,1462671300⟩,⟨false,1469349935⟩⟩,
        ⟨⟨true,157319821⟩,⟨true,156471384⟩⟩, ⟨⟨false,16955638⟩,⟨false,17062471⟩⟩,
        ⟨⟨true,1869638⟩,⟨true,1855991⟩⟩, ⟨⟨false,204706⟩,⟨false,206755⟩⟩,
        ⟨⟨true,23207⟩,⟨true,22576⟩⟩, ⟨⟨false,2368⟩,⟨false,2832⟩⟩, ⟨⟨true,548⟩,⟨true,102⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14963024972066⟩,⟨false,14977795105321⟩⟩, [
        ⟨⟨false,14895385916165⟩,⟨false,14910185722388⟩⟩,
        ⟨⟨true,1360850134476⟩,⟨true,1358144062931⟩⟩,
        ⟨⟨false,134690658268⟩,⟨false,135076260586⟩⟩,
        ⟨⟨true,13879326741⟩,⟨true,13827868216⟩⟩, ⟨⟨false,1454220614⟩,⟨false,1460872763⟩⟩,
        ⟨⟨true,156389076⟩,⟨true,155544307⟩⟩, ⟨⟨false,16853339⟩,⟨false,16959723⟩⟩,
        ⟨⟨true,1858221⟩,⟨true,1844594⟩⟩, ⟨⟨false,203428⟩,⟨false,205511⟩⟩,
        ⟨⟨true,23079⟩,⟨true,22403⟩⟩, ⟨⟨false,2339⟩,⟨false,2847⟩⟩, ⟨⟨true,564⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14963024972066⟩,⟨false,14977795105321⟩⟩,
        ⟨⟨true,1367798172216⟩,⟨true,1365088670816⟩⟩,
        ⟨⟨false,135421039721⟩,⟨false,135807657902⟩⟩,
        ⟨⟨true,13957630616⟩,⟨true,13905994419⟩⟩, ⟨⟨false,1462686104⟩,⟨false,1469364948⟩⟩,
        ⟨⟨true,157319487⟩,⟨true,156470996⟩⟩, ⟨⟨false,16955625⟩,⟨false,17062506⟩⟩,
        ⟨⟨true,1869654⟩,⟨true,1855959⟩⟩, ⟨⟨false,204690⟩,⟨false,206787⟩⟩,
        ⟨⟨true,23223⟩,⟨true,22544⟩⟩, ⟨⟨false,2352⟩,⟨false,2864⟩⟩, ⟨⟨true,564⟩,⟨true,70⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14998894954801⟩,⟨false,15013682438533⟩⟩, [
        ⟨⟨false,14931232042575⟩,⟨false,14946049276402⟩⟩,
        ⟨⟨true,1359554505509⟩,⟨true,1356845523276⟩⟩,
        ⟨⟨false,134738180950⟩,⟨false,135123975515⟩⟩,
        ⟨⟨true,13877558243⟩,⟨true,13826089568⟩⟩, ⟨⟨false,1454287328⟩,⟨false,1460940013⟩⟩,
        ⟨⟨true,156386548⟩,⟨true,155541707⟩⟩, ⟨⟨false,16853415⟩,⟨false,16959847⟩⟩,
        ⟨⟨true,1858237⟩,⟨true,1844562⟩⟩, ⟨⟨false,203412⟩,⟨false,205543⟩⟩,
        ⟨⟨true,23095⟩,⟨true,22371⟩⟩, ⟨⟨false,2323⟩,⟨false,2879⟩⟩, ⟨⟨true,580⟩,⟨true,37⟩⟩], [
        ⟨⟨false,14998894954801⟩,⟨false,15013682438533⟩⟩,
        ⟨⟨true,1366501655541⟩,⟨true,1363789244660⟩⟩,
        ⟨⟨false,135468595903⟩,⟨false,135855406340⟩⟩,
        ⟨⟨true,13955860838⟩,⟨true,13904214487⟩⟩, ⟨⟨false,1462752868⟩,⟨false,1469432249⟩⟩,
        ⟨⟨true,157316956⟩,⟨true,156468394⟩⟩, ⟨⟨false,16955701⟩,⟨false,17062630⟩⟩,
        ⟨⟨true,1869670⟩,⟨true,1855927⟩⟩, ⟨⟨false,204674⟩,⟨false,206819⟩⟩,
        ⟨⟨true,23239⟩,⟨true,22512⟩⟩, ⟨⟨false,2336⟩,⟨false,2896⟩⟩, ⟨⟨true,580⟩,⟨true,38⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15019430613542⟩,⟨false,15034231482505⟩⟩, [
        ⟨⟨false,14951740130342⟩,⟨false,14966570808727⟩⟩,
        ⟨⟨true,1358496749042⟩,⟨true,1355785750551⟩⟩,
        ⟨⟨false,134793135335⟩,⟨false,135179110387⟩⟩,
        ⟨⟨true,13874682180⟩,⟨true,13823200250⟩⟩, ⟨⟨false,1454438922⟩,⟨false,1461092536⟩⟩,
        ⟨⟨true,156378522⟩,⟨true,155533576⟩⟩, ⟨⟨false,16853821⟩,⟨false,16960306⟩⟩,
        ⟨⟨true,1858238⟩,⟨true,1844515⟩⟩, ⟨⟨false,203396⟩,⟨false,205575⟩⟩,
        ⟨⟨true,23111⟩,⟨true,22339⟩⟩, ⟨⟨false,2307⟩,⟨false,2911⟩⟩, ⟨⟨true,596⟩,⟨true,5⟩⟩], [
        ⟨⟨false,15019430613542⟩,⟨false,15034231482505⟩⟩,
        ⟨⟨true,1365442456187⟩,⟨true,1362728030120⟩⟩,
        ⟨⟨false,135523626348⟩,⟨false,135910617318⟩⟩,
        ⟨⟨true,13952980738⟩,⟨true,13901321125⟩⟩, ⟨⟨false,1462904675⟩,⟨false,1469584985⟩⟩,
        ⟨⟨true,157308919⟩,⟨true,156460254⟩⟩, ⟨⟨false,16956108⟩,⟨false,17063090⟩⟩,
        ⟨⟨true,1869671⟩,⟨true,1855880⟩⟩, ⟨⟨false,204658⟩,⟨false,206851⟩⟩,
        ⟨⟨true,23255⟩,⟨true,22480⟩⟩, ⟨⟨false,2320⟩,⟨false,2928⟩⟩, ⟨⟨true,596⟩,⟨true,6⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15031080797296⟩,⟨false,15045891272437⟩⟩, [
        ⟨⟨false,14963363950514⟩,⟨false,14978204273730⟩⟩,
        ⟨⟨true,1357716877990⟩,⟨true,1355004449934⟩⟩,
        ⟨⟨false,134845686151⟩,⟨false,135231815387⟩⟩,
        ⟨⟨true,13871125547⟩,⟨true,13819629245⟩⟩, ⟨⟨false,1454680677⟩,⟨false,1461335555⟩⟩,
        ⟨⟨true,156362040⟩,⟨true,155516945⟩⟩, ⟨⟨false,16854929⟩,⟨false,16961473⟩⟩,
        ⟨⟨true,1858184⟩,⟨true,1844412⟩⟩, ⟨⟨false,203380⟩,⟨false,205607⟩⟩,
        ⟨⟨true,23127⟩,⟨true,22307⟩⟩, ⟨⟨false,2291⟩,⟨false,2943⟩⟩, ⟨⟨true,612⟩,⟨false,27⟩⟩], [
        ⟨⟨false,15031080797296⟩,⟨false,15045891272437⟩⟩,
        ⟨⟨true,1364660800801⟩,⟨true,1361944945885⟩⟩,
        ⟨⟨false,135576298451⟩,⟨false,135963443698⟩⟩,
        ⟨⟨true,13949415823⟩,⟨true,13897741826⟩⟩, ⟨⟨false,1463146998⟩,⟨false,1469828575⟩⟩,
        ⟨⟨true,157292398⟩,⟨true,156443586⟩⟩, ⟨⟨false,16957219⟩,⟨false,17064257⟩⟩,
        ⟨⟨true,1869616⟩,⟨true,1855777⟩⟩, ⟨⟨false,204642⟩,⟨false,206883⟩⟩,
        ⟨⟨true,23271⟩,⟨true,22448⟩⟩, ⟨⟨false,2304⟩,⟨false,2960⟩⟩, ⟨⟨true,612⟩,⟨false,26⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15037630228375⟩,⟨false,15052447265708⟩⟩, [
        ⟨⟨false,14969890922277⟩,⟨false,14984737829276⟩⟩,
        ⟨⟨true,1357177170856⟩,⟨true,1354463734033⟩⟩,
        ⟨⟨false,134890443217⟩,⟨false,135276696683⟩⟩,
        ⟨⟨true,13867403146⟩,⟨true,13815892935⟩⟩, ⟨⟨false,1454991164⟩,⟨false,1461647515⟩⟩,
        ⟨⟨true,156336089⟩,⟨true,155490801⟩⟩, ⟨⟨false,16857084⟩,⟨false,16963690⟩⟩,
        ⟨⟨true,1858024⟩,⟨true,1844203⟩⟩, ⟨⟨false,203371⟩,⟨false,205646⟩⟩,
        ⟨⟨true,23143⟩,⟨true,22275⟩⟩, ⟨⟨false,2275⟩,⟨false,2975⟩⟩, ⟨⟨true,628⟩,⟨false,59⟩⟩], [
        ⟨⟨false,15037630228375⟩,⟨false,15052447265708⟩⟩,
        ⟨⟨true,1364119225674⟩,⟨true,1361402362107⟩⟩,
        ⟨⟨false,135621211328⟩,⟨false,136008480951⟩⟩,
        ⟨⟨true,13945680388⟩,⟨true,13893992458⟩⟩, ⟨⟨false,1463458576⟩,⟨false,1470141631⟩⟩,
        ⟨⟨true,157266354⟩,⟨true,156417348⟩⟩, ⟨⟨false,16959381⟩,⟨false,17066483⟩⟩,
        ⟨⟨true,1869455⟩,⟨true,1855568⟩⟩, ⟨⟨false,204633⟩,⟨false,206922⟩⟩,
        ⟨⟨true,23287⟩,⟨true,22416⟩⟩, ⟨⟨false,2288⟩,⟨false,2992⟩⟩, ⟨⟨true,628⟩,⟨false,58⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15041278784567⟩,⟨false,15056100141793⟩⟩, [
        ⟨⟨false,14973521803876⟩,⟨false,14988373040615⟩⟩,
        ⟨⟨true,1356820016189⟩,⟨true,1354105880188⟩⟩,
        ⟨⟨false,134925647978⟩,⟨false,135311997908⟩⟩,
        ⟨⟨true,13863925871⟩,⟨true,13812403173⟩⟩, ⟨⟨false,1455335331⟩,⟨false,1461993233⟩⟩,
        ⟨⟨true,156301973⟩,⟨true,155456458⟩⟩, ⟨⟨false,16860453⟩,⟨false,16967127⟩⟩,
        ⟨⟨true,1857709⟩,⟨true,1843839⟩⟩, ⟨⟨false,203380⟩,⟨false,205703⟩⟩,
        ⟨⟨true,23159⟩,⟨true,22243⟩⟩, ⟨⟨false,2259⟩,⟨false,3007⟩⟩, ⟨⟨true,644⟩,⟨false,91⟩⟩], [
        ⟨⟨false,15041278784567⟩,⟨false,15056100141793⟩⟩,
        ⟨⟨true,1363760325172⟩,⟨true,1361042762011⟩⟩,
        ⟨⟨false,135656588894⟩,⟨false,136043955166⟩⟩,
        ⟨⟨true,13942185974⟩,⟨true,13890485524⟩⟩, ⟨⟨false,1463804446⟩,⟨false,1470489058⟩⟩,
        ⟨⟨true,157232069⟩,⟨true,156382837⟩⟩, ⟨⟨false,16962767⟩,⟨false,17069937⟩⟩,
        ⟨⟨true,1869139⟩,⟨true,1855203⟩⟩, ⟨⟨false,204642⟩,⟨false,206979⟩⟩,
        ⟨⟨true,23303⟩,⟨true,22384⟩⟩, ⟨⟨false,2272⟩,⟨false,3024⟩⟩, ⟨⟨true,644⟩,⟨false,90⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15043292903739⟩,⟨false,15058117021735⟩⟩, [
        ⟨⟨false,14975522809598⟩,⟨false,14990376809863⟩⟩,
        ⟨⟨true,1356591655622⟩,⟨true,1353877045086⟩⟩,
        ⟨⟨false,134951749729⟩,⟨false,135338172441⟩⟩,
        ⟨⟨true,13860937803⟩,⟨true,13809404529⟩⟩, ⟨⟨false,1455677920⟩,⟨false,1462337325⟩⟩,
        ⟨⟨true,156262651⟩,⟨true,155416891⟩⟩, ⟨⟨false,16864954⟩,⟨false,16971704⟩⟩,
        ⟨⟨true,1857211⟩,⟨true,1843291⟩⟩, ⟨⟨false,203417⟩,⟨false,205788⟩⟩,
        ⟨⟨true,23175⟩,⟨true,22211⟩⟩, ⟨⟨false,2243⟩,⟨false,3039⟩⟩, ⟨⟨true,660⟩,⟨false,123⟩⟩], [
        ⟨⟨false,15043292903739⟩,⟨false,15058117021735⟩⟩,
        ⟨⟨true,1363530463372⟩,⟨true,1360812424908⟩⟩,
        ⟨⟨false,135682862779⟩,⟨false,136070302047⟩⟩,
        ⟨⟨true,13939178140⟩,⟨true,13887467073⟩⟩, ⟨⟨false,1464149306⟩,⟨false,1470835431⟩⟩,
        ⟨⟨true,157192486⟩,⟨true,156343007⟩⟩, ⟨⟨false,16967299⟩,⟨false,17074543⟩⟩,
        ⟨⟨true,1868639⟩,⟨true,1854651⟩⟩, ⟨⟨false,204679⟩,⟨false,207064⟩⟩,
        ⟨⟨true,23319⟩,⟨true,22352⟩⟩, ⟨⟨false,2256⟩,⟨false,3056⟩⟩, ⟨⟨true,660⟩,⟨false,122⟩⟩,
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
        (hz : (⟨⟨true,922804401883⟩,⟨true,912987333778⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,922804401883⟩,⟨true,912987333778⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z9B0
