import Discharge.CalEarly.P3Z47D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z47B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z47D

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

private def midA : Iv := ⟨⟨false,22525952218301⟩,⟨false,22527989663085⟩⟩
private def halfA : Iv := ⟨⟨false,4010168387601⟩,⟨false,4010231514632⟩⟩
private def midB : Iv := ⟨⟨false,30654087917159⟩,⟨false,30655138203067⟩⟩
private def halfB : Iv := ⟨⟨false,4116917025349⟩,⟨false,4117967311257⟩⟩
private def midDiff : Iv := ⟨⟨true,8128135698860⟩,⟨true,8127148539979⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136600638966⟩,⟨true,4136548165527⟩⟩,
    ⟨⟨false,131976110547⟩,⟨false,131977031322⟩⟩, ⟨⟨false,1172665108⟩,⟨false,1172755903⟩⟩,
    ⟨⟨true,13621925⟩,⟨true,13621804⟩⟩, ⟨⟨true,1041061⟩,⟨true,1040969⟩⟩,
    ⟨⟨false,10951⟩,⟨false,10955⟩⟩, ⟨⟨false,1347⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136547514543⟩,⟨false,4136601325856⟩⟩,
    ⟨⟨false,130882267480⟩,⟨false,130918257345⟩⟩, ⟨⟨false,1438439178⟩,⟨false,1439106121⟩⟩,
    ⟨⟨true,12103896⟩,⟨true,12091555⟩⟩, ⟨⟨true,1274730⟩,⟨true,1273487⟩⟩,
    ⟨⟨false,5170⟩,⟨false,5193⟩⟩, ⟨⟨false,1930⟩,⟨false,1938⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1799139634784⟩,⟨false,1799729440081⟩⟩, [
        ⟨⟨false,1787858316891⟩,⟨false,1788453462837⟩⟩,
        ⟨⟨true,200461906926⟩,⟨true,200302994726⟩⟩,
        ⟨⟨false,22471865953⟩,⟨false,22500271255⟩⟩, ⟨⟨true,2528951169⟩,⟨true,2524545770⟩⟩,
        ⟨⟨false,283997109⟩,⟨false,284632269⟩⟩, ⟨⟨true,32078367⟩,⟨true,31990743⟩⟩,
        ⟨⟨false,3608322⟩,⟨false,3620087⟩⟩, ⟨⟨true,409083⟩,⟨true,407508⟩⟩,
        ⟨⟨false,46069⟩,⟨false,46299⟩⟩, ⟨⟨true,5265⟩,⟨true,5192⟩⟩,
        ⟨⟨false,568⟩,⟨false,620⟩⟩, ⟨⟨true,91⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1799139634784⟩,⟨false,1799729440081⟩⟩,
        ⟨⟨true,201729298603⟩,⟨true,201570376386⟩⟩,
        ⟨⟨false,22614440363⟩,⟨false,22642916866⟩⟩, ⟨⟨true,2545027621⟩,⟨true,2540606141⟩⟩,
        ⟨⟨false,285808626⟩,⟨false,286446523⟩⟩, ⟨⟨true,32283383⟩,⟨true,32195331⟩⟩,
        ⟨⟨false,3631459⟩,⟨false,3643283⟩⟩, ⟨⟨true,411709⟩,⟨true,410127⟩⟩,
        ⟨⟨false,46367⟩,⟨false,46597⟩⟩, ⟨⟨true,5301⟩,⟨true,5230⟩⟩,
        ⟨⟨false,572⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3111878016647⟩,⟨false,3112848376667⟩⟩, [
        ⟨⟨false,3094351846259⟩,⟨false,3095331444522⟩⟩,
        ⟨⟨true,327974109891⟩,⟨true,327710365052⟩⟩,
        ⟨⟨false,34919232836⟩,⟨false,34964625175⟩⟩, ⟨⟨true,3749572381⟩,⟨true,3742827761⟩⟩,
        ⟨⟨false,403449723⟩,⟨false,404382239⟩⟩, ⟨⟨true,43847444⟩,⟨true,43723748⟩⟩,
        ⟨⟨false,4762763⟩,⟨false,4778794⟩⟩, ⟨⟨true,523372⟩,⟨true,521277⟩⟩,
        ⟨⟨false,57281⟩,⟨false,57608⟩⟩, ⟨⟨true,6407⟩,⟨true,6279⟩⟩,
        ⟨⟨false,655⟩,⟨false,756⟩⟩, ⟨⟨true,127⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3111878016647⟩,⟨false,3112848376667⟩⟩,
        ⟨⟨true,329852677638⟩,⟨true,329588964301⟩⟩,
        ⟨⟨false,35121737635⟩,⟨false,35167231236⟩⟩, ⟨⟨true,3771541817⟩,⟨true,3764774735⟩⟩,
        ⟨⟨false,405840450⟩,⟨false,406776675⟩⟩, ⟨⟨true,44109679⟩,⟨true,43985423⟩⟩,
        ⟨⟨false,4791533⟩,⟨false,4807645⟩⟩, ⟨⟨true,526558⟩,⟨true,524453⟩⟩,
        ⟨⟨false,57634⟩,⟨false,57962⟩⟩, ⟨⟨true,6448⟩,⟨true,6322⟩⟩,
        ⟨⟨false,660⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4061789679504⟩,⟨false,4062999425127⟩⟩, [
        ⟨⟨false,4040990292932⟩,⟨false,4042211942141⟩⟩,
        ⟨⟨true,406549878668⟩,⟨true,406217294259⟩⟩,
        ⟨⟨false,41446656636⟩,⟨false,41501945563⟩⟩, ⟨⟨true,4294844881⟩,⟨true,4286917519⟩⟩,
        ⟨⟨false,448914602⟩,⟨false,449976718⟩⟩, ⟨⟨true,47669320⟩,⟨true,47532090⟩⟩,
        ⟨⟨false,5082512⟩,⟨false,5099938⟩⟩, ⟨⟨true,550433⟩,⟨true,548173⟩⟩,
        ⟨⟨false,59529⟩,⟨false,59914⟩⟩, ⟨⟨true,6624⟩,⟨true,6446⟩⟩,
        ⟨⟨false,646⟩,⟨false,797⟩⟩, ⟨⟨true,159⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4061789679504⟩,⟨false,4062999425127⟩⟩,
        ⟨⟨true,408701243191⟩,⟨true,408368732508⟩⟩,
        ⟨⟨false,41671960401⟩,⟨false,41727362502⟩⟩, ⟨⟨true,4318726410⟩,⟨true,4310774261⟩⟩,
        ⟨⟨false,451465682⟩,⟨false,452531818⟩⟩, ⟨⟨true,47945082⟩,⟨true,47807262⟩⟩,
        ⟨⟨false,5112421⟩,⟨false,5129931⟩⟩, ⟨⟨true,553714⟩,⟨true,551445⟩⟩,
        ⟨⟨false,59888⟩,⟨false,60277⟩⟩, ⟨⟨true,6667⟩,⟨true,6490⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4743468781586⟩,⟨false,4744824522062⟩⟩, [
        ⟨⟨false,4721074035449⟩,⟨false,4722443385689⟩⟩,
        ⟨⟨true,453028914024⟩,⟨true,452651201422⟩⟩,
        ⟨⟨false,44629092895⟩,⟨false,44689959167⟩⟩, ⟨⟨true,4514335055⟩,⟨true,4505847339⟩⟩,
        ⟨⟨false,464030472⟩,⟨false,465143906⟩⟩, ⟨⟨true,48721167⟩,⟨true,48579454⟩⟩,
        ⟨⟨false,5155320⟩,⟨false,5173151⟩⟩, ⟨⟨true,555565⟩,⟨true,553232⟩⟩,
        ⟨⟨false,59859⟩,⟨false,60296⟩⟩, ⟨⟨true,6673⟩,⟨true,6447⟩⟩,
        ⟨⟨false,630⟩,⟨false,829⟩⟩, ⟨⟨true,191⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4743468781586⟩,⟨false,4744824522062⟩⟩,
        ⟨⟨true,455290000619⟩,⟨true,454912390071⟩⟩,
        ⟨⟨false,44861974359⟩,⟨false,44922958189⟩⟩, ⟨⟨true,4538742401⟩,⟨true,4530229139⟩⟩,
        ⟨⟨false,466618060⟩,⟨false,467735598⟩⟩, ⟨⟨true,48999485⟩,⟨true,48857170⟩⟩,
        ⟨⟨false,5185408⟩,⟨false,5203323⟩⟩, ⟨⟨true,558860⟩,⟨true,556515⟩⟩,
        ⟨⟨false,60220⟩,⟨false,60660⟩⟩, ⟨⟨true,6716⟩,⟨true,6491⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5228610322840⟩,⟨false,5230051631425⟩⟩, [
        ⟨⟨false,5205514814749⟩,⟨false,5206970741854⟩⟩,
        ⟨⟨true,479001390173⟩,⟨true,478594072278⟩⟩,
        ⟨⟨false,46027073915⟩,⟨false,46090936857⟩⟩, ⟨⟨true,4590366972⟩,⟨true,4581637749⟩⟩,
        ⟨⟨false,468163456⟩,⟨false,469294570⟩⟩, ⟨⟨true,48949053⟩,⟨true,48806082⟩⟩,
        ⟨⟨false,5167798⟩,⟨false,5185745⟩⟩, ⟨⟨true,556286⟩,⟨true,553901⟩⟩,
        ⟨⟨false,59873⟩,⟨false,60359⟩⟩, ⟨⟨true,6705⟩,⟨true,6431⟩⟩,
        ⟨⟨false,614⟩,⟨false,861⟩⟩, ⟨⟨true,223⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5228610322840⟩,⟨false,5230051631425⟩⟩,
        ⟨⟨true,481300453412⟩,⟨true,480893252220⟩⟩,
        ⟨⟨false,46262027125⟩,⟨false,46326009084⟩⟩, ⟨⟨true,4614888137⟩,⟨true,4606133163⟩⟩,
        ⟨⟨false,470757307⟩,⟨false,471892543⟩⟩, ⟨⟨true,49227719⟩,⟨true,49084147⟩⟩,
        ⟨⟨false,5197908⟩,⟨false,5215938⟩⟩, ⟨⟨true,559582⟩,⟨true,557184⟩⟩,
        ⟨⟨false,60234⟩,⟨false,60723⟩⟩, ⟨⟨true,6748⟩,⟨true,6475⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5571022080751⟩,⟨false,5572510858731⟩⟩, [
        ⟨⟨false,5547665734125⟩,⟨false,5549169664378⟩⟩,
        ⟨⟨true,492282346403⟩,⟨true,491855529850⟩⟩,
        ⟨⟨false,46547263735⟩,⟨false,46612618674⟩⟩, ⟨⟨true,4611094855⟩,⟨true,4602276157⟩⟩,
        ⟨⟨false,468991068⟩,⟨false,470127071⟩⟩, ⟨⟨true,48982838⟩,⟨true,48839586⟩⟩,
        ⟨⟨false,5169146⟩,⟨false,5187152⟩⟩, ⟨⟨true,556366⟩,⟨true,553932⟩⟩,
        ⟨⟨false,59857⟩,⟨false,60391⟩⟩, ⟨⟨true,6737⟩,⟨true,6415⟩⟩,
        ⟨⟨false,598⟩,⟨false,893⟩⟩, ⟨⟨true,255⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5571022080751⟩,⟨false,5572510858731⟩⟩,
        ⟨⟨true,494591752578⟩,⟨true,494165058381⟩⟩,
        ⟨⟨false,46782631932⟩,⟨false,46848106311⟩⟩, ⟨⟨true,4635632868⟩,⟨true,4626788381⟩⟩,
        ⟨⟨false,471585608⟩,⟨false,472725735⟩⟩, ⟨⟨true,49261533⟩,⟨true,49117681⟩⟩,
        ⟨⟨false,5199257⟩,⟨false,5217345⟩⟩, ⟨⟨true,559663⟩,⟨true,557215⟩⟩,
        ⟨⟨false,60218⟩,⟨false,60755⟩⟩, ⟨⟨true,6780⟩,⟨true,6459⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5810695900044⟩,⟨false,5812208869319⟩⟩, [
        ⟨⟨false,5787268660308⟩,⟨false,5788797013409⟩⟩,
        ⟨⟨true,498021277385⟩,⟨true,497581524416⟩⟩,
        ⟨⟨false,46688474354⟩,⟨false,46754470679⟩⟩, ⟨⟨true,4614700916⟩,⟨true,4605857303⟩⟩,
        ⟨⟨false,469084094⟩,⟨false,470221013⟩⟩, ⟨⟨true,48985356⟩,⟨true,48842035⟩⟩,
        ⟨⟨false,5169189⟩,⟨false,5187243⟩⟩, ⟨⟨true,556398⟩,⟨true,553916⟩⟩,
        ⟨⟨false,59841⟩,⟨false,60423⟩⟩, ⟨⟨true,6769⟩,⟨true,6399⟩⟩,
        ⟨⟨false,582⟩,⟨false,925⟩⟩, ⟨⟨true,287⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5810695900044⟩,⟨false,5812208869319⟩⟩,
        ⟨⟨true,500332480029⟩,⟨true,499892850688⟩⟩,
        ⟨⟨false,46923889254⟩,⟨false,46990005112⟩⟩, ⟨⟨true,4639240174⟩,⟨true,4630370768⟩⟩,
        ⟨⟨false,471678667⟩,⟨false,472819712⟩⟩, ⟨⟨true,49264052⟩,⟨true,49120130⟩⟩,
        ⟨⟨false,5199300⟩,⟨false,5217436⟩⟩, ⟨⟨true,559695⟩,⟨true,557199⟩⟩,
        ⟨⟨false,60202⟩,⟨false,60787⟩⟩, ⟨⟨true,6812⟩,⟨true,6443⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5977069435203⟩,⟨false,5978592933069⟩⟩, [
        ⟨⟨false,5953633900461⟩,⟨false,5955172836446⟩⟩,
        ⟨⟨true,499522075184⟩,⟨true,499073650309⟩⟩,
        ⟨⟨false,46704919164⟩,⟨false,46771096039⟩⟩, ⟨⟨true,4614904899⟩,⟨true,4606057967⟩⟩,
        ⟨⟨false,469086671⟩,⟨false,470223684⟩⟩, ⟨⟨true,48985419⟩,⟨true,48842049⟩⟩,
        ⟨⟨false,5169173⟩,⟨false,5187275⟩⟩, ⟨⟨true,556430⟩,⟨true,553900⟩⟩,
        ⟨⟨false,59825⟩,⟨false,60455⟩⟩, ⟨⟨true,6801⟩,⟨true,6383⟩⟩,
        ⟨⟨false,566⟩,⟨false,957⟩⟩, ⟨⟨true,319⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5977069435203⟩,⟨false,5978592933069⟩⟩,
        ⟨⟨true,501833378996⟩,⟨true,501385077740⟩⟩,
        ⟨⟨false,46940335371⟩,⟨false,47006631788⟩⟩, ⟨⟨true,4639444174⟩,⟨true,4630571450⟩⟩,
        ⟨⟨false,471681244⟩,⟨false,472822383⟩⟩, ⟨⟨true,49264115⟩,⟨true,49120144⟩⟩,
        ⟨⟨false,5199284⟩,⟨false,5217468⟩⟩, ⟨⟨true,559727⟩,⟨true,557183⟩⟩,
        ⟨⟨false,60186⟩,⟨false,60819⟩⟩, ⟨⟨true,6844⟩,⟨true,6427⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6091602669991⟩,⟨false,6093133374033⟩⟩, [
        ⟨⟨false,6068163991349⟩,⟨false,6069710161235⟩⟩,
        ⟨⟨true,498837682633⟩,⟨true,498383358901⟩⟩,
        ⟨⟨false,46711139203⟩,⟨false,46777395835⟩⟩, ⟨⟨true,4614841088⟩,⟨true,4605992940⟩⟩,
        ⟨⟨false,469087355⟩,⟨false,470224427⟩⟩, ⟨⟨true,48985432⟩,⟨true,48842014⟩⟩,
        ⟨⟨false,5169157⟩,⟨false,5187307⟩⟩, ⟨⟨true,556447⟩,⟨true,553869⟩⟩,
        ⟨⟨false,59809⟩,⟨false,60487⟩⟩, ⟨⟨true,6818⟩,⟨true,6352⟩⟩,
        ⟨⟨false,550⟩,⟨false,989⟩⟩, ⟨⟨true,336⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6091602669991⟩,⟨false,6093133374033⟩⟩,
        ⟨⟨true,501148954096⟩,⟨true,500694754262⟩⟩,
        ⟨⟨false,46946555765⟩,⟨false,47012931940⟩⟩, ⟨⟨true,4639380359⟩,⟨true,4630506418⟩⟩,
        ⟨⟨false,471681928⟩,⟨false,472823126⟩⟩, ⟨⟨true,49264128⟩,⟨true,49120109⟩⟩,
        ⟨⟨false,5199268⟩,⟨false,5217500⟩⟩, ⟨⟨true,559744⟩,⟨true,557152⟩⟩,
        ⟨⟨false,60170⟩,⟨false,60851⟩⟩, ⟨⟨true,6861⟩,⟨true,6396⟩⟩,
        ⟨⟨false,555⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6169794492782⟩,⟨false,6171333401124⟩⟩, [
        ⟨⟨false,6146337694969⟩,⟨false,6147892146988⟩⟩,
        ⟨⟨true,497193005606⟩,⟨true,496734604470⟩⟩,
        ⟨⟨false,46747213458⟩,⟨false,46813632892⟩⟩, ⟨⟨true,4614019584⟩,⟨true,4605165737⟩⟩,
        ⟨⟨false,469106676⟩,⟨false,470243956⟩⟩, ⟨⟨true,48984988⟩,⟨true,48841519⟩⟩,
        ⟨⟨false,5169147⟩,⟨false,5187345⟩⟩, ⟨⟨true,556463⟩,⟨true,553837⟩⟩,
        ⟨⟨false,59793⟩,⟨false,60519⟩⟩, ⟨⟨true,6834⟩,⟨true,6320⟩⟩,
        ⟨⟨false,534⟩,⟨false,1021⟩⟩, ⟨⟨true,352⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6169794492782⟩,⟨false,6171333401124⟩⟩,
        ⟨⟨true,499503864319⟩,⟨true,499045588113⟩⟩,
        ⟨⟨false,46982639731⟩,⟨false,47049178716⟩⟩, ⟨⟨true,4638558619⟩,⟨true,4629678979⟩⟩,
        ⟨⟨false,471701255⟩,⟨false,472842660⟩⟩, ⟨⟨true,49263684⟩,⟨true,49119613⟩⟩,
        ⟨⟨false,5199258⟩,⟨false,5217538⟩⟩, ⟨⟨true,559760⟩,⟨true,557120⟩⟩,
        ⟨⟨false,60154⟩,⟨false,60883⟩⟩, ⟨⟨true,6877⟩,⟨true,6364⟩⟩,
        ⟨⟨false,539⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6222734355355⟩,⟨false,6224281058714⟩⟩, [
        ⟨⟨false,6199242346784⟩,⟨false,6200804684368⟩⟩,
        ⟨⟨true,495279560193⟩,⟨true,494818303258⟩⟩,
        ⟨⟨false,46817421970⟩,⟨false,46884036930⟩⟩, ⟨⟨true,4611407184⟩,⟨true,4602542663⟩⟩,
        ⟨⟨false,469205168⟩,⟨false,470343033⟩⟩, ⟨⟨true,48981250⟩,⟨true,48837710⟩⟩,
        ⟨⟨false,5169268⟩,⟨false,5187515⟩⟩, ⟨⟨true,556479⟩,⟨true,553805⟩⟩,
        ⟨⟨false,59777⟩,⟨false,60551⟩⟩, ⟨⟨true,6850⟩,⟨true,6288⟩⟩,
        ⟨⟨false,518⟩,⟨false,1053⟩⟩, ⟨⟨true,368⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6222734355355⟩,⟨false,6224281058714⟩⟩,
        ⟨⟨true,497589108740⟩,⟨true,497127978390⟩⟩,
        ⟨⟨false,47052897662⟩,⟨false,47119632157⟩⟩, ⟨⟨true,4635944331⟩,⟨true,4627054014⟩⟩,
        ⟨⟨false,471799818⟩,⟨false,472941810⟩⟩, ⟨⟨true,49259942⟩,⟨true,49115799⟩⟩,
        ⟨⟨false,5199379⟩,⟨false,5217708⟩⟩, ⟨⟨true,559776⟩,⟨true,557088⟩⟩,
        ⟨⟨false,60138⟩,⟨false,60915⟩⟩, ⟨⟨true,6893⟩,⟨true,6332⟩⟩,
        ⟨⟨false,523⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6258280781452⟩,⟨false,6259834234016⟩⟩, [
        ⟨⟨false,6234741487361⟩,⟨false,6236310657781⟩⟩,
        ⟨⟨true,493456247238⟩,⟨true,492992967274⟩⟩,
        ⟨⟨false,46911747644⟩,⟨false,46978556833⟩⟩, ⟨⟨true,4606492300⟩,⟨true,4597613265⟩⟩,
        ⟨⟨false,469463043⟩,⟨false,470601940⟩⟩, ⟨⟨true,48967648⟩,⟨true,48823995⟩⟩,
        ⟨⟨false,5169969⟩,⟨false,5188268⟩⟩, ⟨⟨true,556464⟩,⟨true,553742⟩⟩,
        ⟨⟨false,59761⟩,⟨false,60583⟩⟩, ⟨⟨true,6866⟩,⟨true,6256⟩⟩,
        ⟨⟨false,502⟩,⟨false,1085⟩⟩, ⟨⟨true,384⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6258280781452⟩,⟨false,6259834234016⟩⟩,
        ⟨⟨true,495763332048⟩,⟨true,495300180590⟩⟩,
        ⟨⟨false,47147352618⟩,⟨false,47214281349⟩⟩, ⟨⟨true,4631022615⟩,⟨true,4622117776⟩⟩,
        ⟨⟨false,472058055⟩,⟨false,473201082⟩⟩, ⟨⟨true,49246321⟩,⟨true,49102065⟩⟩,
        ⟨⟨false,5200080⟩,⟨false,5218462⟩⟩, ⟨⟨true,559761⟩,⟨true,557025⟩⟩,
        ⟨⟨false,60122⟩,⟨false,60947⟩⟩, ⟨⟨true,6909⟩,⟨true,6300⟩⟩,
        ⟨⟨false,507⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6281950916462⟩,⟨false,6283509879627⟩⟩, [
        ⟨⟨false,6258358847505⟩,⟨false,6259933596925⟩⟩,
        ⟨⟨true,491882832104⟩,⟨true,491418106767⟩⟩,
        ⟨⟨false,47017021604⟩,⟨false,47084006309⟩⟩, ⟨⟨true,4599418069⟩,⟨true,4590522178⟩⟩,
        ⟨⟨false,469940444⟩,⟨false,471080844⟩⟩, ⟨⟨true,48935314⟩,⟨true,48791495⟩⟩,
        ⟨⟨false,5172148⟩,⟨false,5190506⟩⟩, ⟨⟨true,556337⟩,⟨true,553567⟩⟩,
        ⟨⟨false,59747⟩,⟨false,60617⟩⟩, ⟨⟨true,6882⟩,⟨true,6224⟩⟩,
        ⟨⟨false,486⟩,⟨false,1117⟩⟩, ⟨⟨true,400⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6281950916462⟩,⟨false,6283509879627⟩⟩,
        ⟨⟨true,494186370626⟩,⟨true,493721775603⟩⟩,
        ⟨⟨false,47252865911⟩,⟨false,47319970198⟩⟩, ⟨⟨true,4623932162⟩,⟨true,4615010455⟩⟩,
        ⟨⟨false,472536560⟩,⟨false,473681095⟩⟩, ⟨⟨true,49213912⟩,⟨true,49069487⟩⟩,
        ⟨⟨false,5202263⟩,⟨false,5220703⟩⟩, ⟨⟨true,559634⟩,⟨true,556850⟩⟩,
        ⟨⟨false,60108⟩,⟨false,60981⟩⟩, ⟨⟨true,6925⟩,⟨true,6268⟩⟩,
        ⟨⟨false,491⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6297582291632⟩,⟨false,6299145569933⟩⟩, [
        ⟨⟨false,6273937616705⟩,⟨false,6275516732695⟩⟩,
        ⟨⟨true,490606251563⟩,⟨true,490140478305⟩⟩,
        ⟨⟨false,47121927985⟩,⟨false,47189062781⟩⟩, ⟨⟨true,4590772147⟩,⟨true,4581858732⟩⟩,
        ⟨⟨false,470655049⟩,⟨false,471797331⟩⟩, ⟨⟨true,48876105⟩,⟨true,48732052⟩⟩,
        ⟨⟨false,5177048⟩,⟨false,5195470⟩⟩, ⟨⟨true,555949⟩,⟨true,553130⟩⟩,
        ⟨⟨false,59758⟩,⟨false,60676⟩⟩, ⟨⟨true,6898⟩,⟨true,6192⟩⟩,
        ⟨⟨false,470⟩,⟨false,1149⟩⟩, ⟨⟨true,416⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6297582291632⟩,⟨false,6299145569933⟩⟩,
        ⟨⟨true,492905454482⟩,⟨true,492439813218⟩⟩,
        ⟨⟨false,47358130640⟩,⟨false,47425385102⟩⟩, ⟨⟨true,4615256534⟩,⟨true,4606317281⟩⟩,
        ⟨⟨false,473253633⟩,⟨false,474400055⟩⟩, ⟨⟨true,49154494⟩,⟨true,49009836⟩⟩,
        ⟨⟨false,5207179⟩,⟨false,5225684⟩⟩, ⟨⟨true,559246⟩,⟨true,556413⟩⟩,
        ⟨⟨false,60119⟩,⟨false,61040⟩⟩, ⟨⟨true,6941⟩,⟨true,6236⟩⟩,
        ⟨⟨false,475⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6307819588473⟩,⟨false,6309386138769⟩⟩, [
        ⟨⟨false,6284126391690⟩,⟨false,6285708815756⟩⟩,
        ⟨⟨true,489614593654⟩,⟨true,489148047020⟩⟩,
        ⟨⟨false,47218641711⟩,⟨false,47285900271⟩⟩, ⟨⟨true,4581320479⟩,⟨true,4572390138⟩⟩,
        ⟨⟨false,471580650⟩,⟨false,472725063⟩⟩, ⟨⟨true,48785297⟩,⟨true,48640946⟩⟩,
        ⟨⟨false,5185955⟩,⟨false,5204455⟩⟩, ⟨⟨true,555094⟩,⟨true,552224⟩⟩,
        ⟨⟨false,59821⟩,⟨false,60787⟩⟩, ⟨⟨true,6914⟩,⟨true,6160⟩⟩,
        ⟨⟨false,454⟩,⟨false,1181⟩⟩, ⟨⟨true,432⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6307819588473⟩,⟨false,6309386138769⟩⟩,
        ⟨⟨true,491909054508⟩,⟨true,491442641089⟩⟩,
        ⟨⟨false,47455308754⟩,⟨false,47522687108⟩⟩, ⟨⟨true,4605759294⟩,⟨true,4596803079⟩⟩,
        ⟨⟨false,474183718⟩,⟨false,475332273⟩⟩, ⟨⟨true,49063245⟩,⟨true,48918288⟩⟩,
        ⟨⟨false,5216131⟩,⟨false,5234714⟩⟩, ⟨⟨true,558387⟩,⟨true,555499⟩⟩,
        ⟨⟨false,60182⟩,⟨false,61151⟩⟩, ⟨⟨true,6957⟩,⟨true,6204⟩⟩,
        ⟨⟨false,459⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6314468722135⟩,⟨false,6316037689287⟩⟩, [
        ⟨⟨false,6290733274651⟩,⟨false,6292318139235⟩⟩,
        ⟨⟨true,488869499415⟩,⟨true,488402384542⟩⟩,
        ⟨⟨false,47302799302⟩,⟨false,47370157149⟩⟩, ⟨⟨true,4571800363⟩,⟨true,4562854520⟩⟩,
        ⟨⟨false,472659248⟩,⟨false,473805924⟩⟩, ⟨⟨true,48662925⟩,⟨true,48518225⟩⟩,
        ⟨⟨false,5199842⟩,⟨false,5218431⟩⟩, ⟨⟨true,553536⟩,⟨true,550612⟩⟩,
        ⟨⟨false,59977⟩,⟨false,60991⟩⟩, ⟨⟨true,6917⟩,⟨true,6115⟩⟩,
        ⟨⟨false,438⟩,⟨false,1213⟩⟩, ⟨⟨true,448⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6314468722135⟩,⟨false,6316037689287⟩⟩,
        ⟨⟨true,491159180640⟩,⟨true,490692199670⟩⟩,
        ⟨⟨false,47540007863⟩,⟨false,47607485688⟩⟩, ⟨⟨true,4596177729⟩,⟨true,4587205966⟩⟩,
        ⟨⟨false,475269299⟩,⟨false,476420125⟩⟩, ⟨⟨true,48940076⟩,⟨true,48794768⟩⟩,
        ⟨⟨false,5230108⟩,⟨false,5248780⟩⟩, ⟨⟨true,556815⟩,⟨true,553876⟩⟩,
        ⟨⟨false,60339⟩,⟨false,61357⟩⟩, ⟨⟨true,6960⟩,⟨true,6159⟩⟩,
        ⟨⟨false,443⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5429164120280⟩,⟨false,5435707931288⟩⟩, [
        ⟨⟨false,5395649212064⟩,⟨false,5402197965212⟩⟩,
        ⟨⟨true,600802148581⟩,⟨true,599616616032⟩⟩,
        ⟨⟨false,66724872610⟩,⟨false,66908444673⟩⟩, ⟨⟨true,7461275486⟩,⟨true,7434985950⟩⟩,
        ⟨⟨false,829553060⟩,⟨false,833146286⟩⟩, ⟨⟨true,93153274⟩,⟨true,92677064⟩⟩,
        ⟨⟨false,10367062⟩,⟨false,10428840⟩⟩, ⟨⟨true,1169045⟩,⟨true,1161126⟩⟩,
        ⟨⟨false,130196⟩,⟨false,131224⟩⟩, ⟨⟨true,14767⟩,⟨true,14600⟩⟩,
        ⟨⟨false,1618⟩,⟨false,1684⟩⟩, ⟨⟨true,213⟩,⟨true,158⟩⟩], [
        ⟨⟨false,5429164120280⟩,⟨false,5435707931288⟩⟩,
        ⟨⟨true,604539034414⟩,⟨true,603351128225⟩⟩,
        ⟨⟨false,67141551378⟩,⟨false,67325718955⟩⟩, ⟨⟨true,7507930885⟩,⟨true,7481537381⟩⟩,
        ⟨⟨false,834760460⟩,⟨false,838369556⟩⟩, ⟨⟨true,93738786⟩,⟨true,93260313⟩⟩,
        ⟨⟨false,10432470⟩,⟨false,10494556⟩⟩, ⟨⟨true,1176431⟩,⟨true,1168474⟩⟩,
        ⟨⟨false,131018⟩,⟨false,132055⟩⟩, ⟨⟨true,14860⟩,⟨true,14693⟩⟩,
        ⟨⟨false,1629⟩,⟨false,1695⟩⟩, ⟨⟨true,213⟩,⟨true,159⟩⟩, ⟨⟨true,6⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8855590963406⟩,⟨false,8865756057760⟩⟩, [
        ⟨⟨false,8805991835427⟩,⟨false,8816168338435⟩⟩,
        ⟨⟨true,931698797504⟩,⟨true,929887142246⟩⟩,
        ⟨⟨false,98766860420⟩,⟨false,99038278074⟩⟩, ⟨⟨true,10586624371⟩,⟨true,10549119928⟩⟩,
        ⟨⟨false,1132741230⟩,⟨false,1137691272⟩⟩, ⟨⟨true,122880549⟩,⟨true,122245726⟩⟩,
        ⟨⟨false,13255612⟩,⟨false,13335525⟩⟩, ⟨⟨true,1453745⟩,⟨true,1443758⟩⟩,
        ⟨⟨false,157881⟩,⟨false,159172⟩⟩, ⟨⟨true,17535⟩,⟨true,17294⟩⟩,
        ⟨⟨false,1860⟩,⟨false,1978⟩⟩, ⟨⟨true,265⟩,⟨true,159⟩⟩], [
        ⟨⟨false,8855590963406⟩,⟨false,8865756057760⟩⟩,
        ⟨⟨true,936999620326⟩,⟨true,935184878344⟩⟩,
        ⟨⟨false,99335733898⟩,⟨false,99607949178⟩⟩, ⟨⟨true,10648155660⟩,⟨true,10610514393⟩⟩,
        ⟨⟨false,1139398657⟩,⟨false,1144369082⟩⟩, ⟨⟨true,123608520⟩,⟨true,122970867⟩⟩,
        ⟨⟨false,13334926⟩,⟨false,13415215⟩⟩, ⟨⟨true,1462504⟩,⟨true,1452471⟩⟩,
        ⟨⟨false,158835⟩,⟨false,160135⟩⟩, ⟨⟨true,17643⟩,⟨true,17402⟩⟩,
        ⟨⟨false,1874⟩,⟨false,1990⟩⟩, ⟨⟨true,265⟩,⟨true,160⟩⟩, ⟨⟨true,22⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10999203256506⟩,⟨false,11011315828090⟩⟩, [
        ⟨⟨false,10942295218448⟩,⟨false,10954424288872⟩⟩,
        ⟨⟨true,1108212035464⟩,⟨true,1106076044995⟩⟩,
        ⟨⟨false,113334140827⟩,⟨false,113646145201⟩⟩,
        ⟨⟨true,11798536545⟩,⟨true,11756504174⟩⟩, ⟨⟨false,1233054784⟩,⟨false,1238479652⟩⟩,
        ⟨⟨true,131282554⟩,⟨true,130599789⟩⟩, ⟨⟨false,13952922⟩,⟨false,14037583⟩⟩,
        ⟨⟨true,1512554⟩,⟨true,1502081⟩⟩, ⟨⟨false,162750⟩,⟨false,164128⟩⟩,
        ⟨⟨true,17976⟩,⟨true,17680⟩⟩, ⟨⟨false,1869⟩,⟨false,2038⟩⟩, ⟨⟨true,297⟩,⟨true,143⟩⟩], [
        ⟨⟨false,10999203256506⟩,⟨false,11011315828090⟩⟩,
        ⟨⟨true,1114118810799⟩,⟨true,1111979571943⟩⟩,
        ⟨⟨false,113953345822⟩,⟨false,114266210655⟩⟩,
        ⟨⟨true,11864268878⟩,⟨true,11822090265⟩⟩, ⟨⟨false,1240062094⟩,⟨false,1245508490⟩⟩,
        ⟨⟨true,132039922⟩,⟨true,131354202⟩⟩, ⟨⟨false,14034691⟩,⟨false,14119739⟩⟩,
        ⟨⟨true,1521520⟩,⟨true,1510998⟩⟩, ⟨⟨false,163720⟩,⟨false,165108⟩⟩,
        ⟨⟨true,18085⟩,⟨true,17790⟩⟩, ⟨⟨false,1883⟩,⟨false,2050⟩⟩, ⟨⟨true,297⟩,⟨true,144⟩⟩,
        ⟨⟨true,38⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12328577606430⟩,⟨false,12341700779904⟩⟩, [
        ⟨⟨false,12268580250648⟩,⟨false,12281723201177⟩⟩,
        ⟨⟨true,1198590601297⟩,⟨true,1196289340307⟩⟩,
        ⟨⟨false,119493212759⟩,⟨false,119823237073⟩⟩,
        ⟨⟨true,12222267420⟩,⟨true,12178527500⟩⟩, ⟨⟨false,1262074527⟩,⟨false,1267650132⟩⟩,
        ⟨⟨true,133297679⟩,⟨true,132602132⟩⟩, ⟨⟨false,14091525⟩,⟨false,14177271⟩⟩,
        ⟨⟨true,1522285⟩,⟨true,1511689⟩⟩, ⟨⟨false,163396⟩,⟨false,164830⟩⟩,
        ⟨⟨true,18049⟩,⟨true,17702⟩⟩, ⟨⟨false,1853⟩,⟨false,2070⟩⟩, ⟨⟨true,329⟩,⟨true,127⟩⟩], [
        ⟨⟨false,12328577606430⟩,⟨false,12341700779904⟩⟩,
        ⟨⟨true,1204709072505⟩,⟨true,1202404550360⟩⟩,
        ⟨⟨false,120126973886⟩,⟨false,120457876243⟩⟩,
        ⟨⟨true,12289006524⟩,⟨true,12245117969⟩⟩, ⟨⟨false,1269151371⟩,⟨false,1274748748⟩⟩,
        ⟨⟨true,134059902⟩,⟨true,133361371⟩⟩, ⟨⟨false,14173633⟩,⟨false,14259766⟩⟩,
        ⟨⟨true,1531276⟩,⟨true,1520631⟩⟩, ⟨⟨false,164367⟩,⟨false,165814⟩⟩,
        ⟨⟨true,18158⟩,⟨true,17812⟩⟩, ⟨⟨false,1867⟩,⟨false,2082⟩⟩, ⟨⟨true,329⟩,⟨true,128⟩⟩,
        ⟨⟨true,54⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13145808226245⟩,⟨false,13159431534353⟩⟩, [
        ⟨⟨false,13084633036473⟩,⟨false,13098277935238⟩⟩,
        ⟨⟨true,1242317405585⟩,⟨true,1239933171716⟩⟩,
        ⟨⟨false,121841543884⟩,⟨false,122179146608⟩⟩,
        ⟨⟨true,12349951060⟩,⟨true,12305627277⟩⟩, ⟨⟨false,1268992544⟩,⟨false,1274609697⟩⟩,
        ⟨⟨true,133679101⟩,⟨true,132980701⟩⟩, ⟨⟨false,14112333⟩,⟨false,14198299⟩⟩,
        ⟨⟨true,1523471⟩,⟨true,1512817⟩⟩, ⟨⟨false,163434⟩,⟨false,164919⟩⟩,
        ⟨⟨true,18081⟩,⟨true,17686⟩⟩, ⟨⟨false,1837⟩,⟨false,2102⟩⟩, ⟨⟨true,361⟩,⟨true,111⟩⟩], [
        ⟨⟨false,13145808226245⟩,⟨false,13159431534353⟩⟩,
        ⟨⟨true,1248499614726⟩,⟨true,1246112130330⟩⟩,
        ⟨⟨false,122478774851⟩,⟨false,122817259937⟩⟩,
        ⟨⟨true,12416880563⟩,⟨true,12372407632⟩⟩, ⟨⟨false,1276079836⟩,⟨false,1281718800⟩⟩,
        ⟨⟨true,134441908⟩,⟨true,133740520⟩⟩, ⟨⟨false,14194473⟩,⟨false,14280824⟩⟩,
        ⟨⟨true,1532465⟩,⟨true,1521760⟩⟩, ⟨⟨false,164406⟩,⟨false,165903⟩⟩,
        ⟨⟨true,18190⟩,⟨true,17796⟩⟩, ⟨⟨false,1851⟩,⟨false,2114⟩⟩, ⟨⟨true,361⟩,⟨true,112⟩⟩,
        ⟨⟨true,70⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13643818433436⟩,⟨false,13657672737578⟩⟩, [
        ⟨⟨false,13582261812227⟩,⟨false,13596138565563⟩⟩,
        ⟨⟨true,1261696721917⟩,⟨true,1259271177883⟩⟩,
        ⟨⟨false,122601771739⟩,⟨false,122942319201⟩⟩,
        ⟨⟨true,12380338614⟩,⟨true,12335843233⟩⟩, ⟨⟨false,1270205878⟩,⟨false,1275832221⟩⟩,
        ⟨⟨true,133728772⟩,⟨true,133029871⟩⟩, ⟨⟨false,14114323⟩,⟨false,14200357⟩⟩,
        ⟨⟨true,1523580⟩,⟨true,1512875⟩⟩, ⟨⟨false,163418⟩,⟨false,164951⟩⟩,
        ⟨⟨true,18113⟩,⟨true,17670⟩⟩, ⟨⟨false,1821⟩,⟨false,2134⟩⟩, ⟨⟨true,393⟩,⟨true,95⟩⟩], [
        ⟨⟨false,13643818433436⟩,⟨false,13657672737578⟩⟩,
        ⟨⟨true,1267894084896⟩,⟨true,1265465296685⟩⟩,
        ⟨⟨false,123239611471⟩,⟨false,123581042194⟩⟩,
        ⟨⟨true,12447292884⟩,⟨true,12402648263⟩⟩, ⟨⟨false,1277294177⟩,⟨false,1282942339⟩⟩,
        ⟨⟨true,134491622⟩,⟨true,133789734⟩⟩, ⟨⟨false,14196465⟩,⟨false,14282882⟩⟩,
        ⟨⟨true,1532574⟩,⟨true,1521818⟩⟩, ⟨⟨false,164390⟩,⟨false,165935⟩⟩,
        ⟨⟨true,18222⟩,⟨true,17780⟩⟩, ⟨⟨false,1835⟩,⟨false,2146⟩⟩, ⟨⟨true,393⟩,⟨true,96⟩⟩,
        ⟨⟨true,86⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13944653276382⟩,⟨false,13958602572416⟩⟩, [
        ⟨⟨false,13883005815017⟩,⟨false,13896977883561⟩⟩,
        ⟨⟨true,1268982117587⟩,⟨true,1266535925683⟩⟩,
        ⟨⟨false,122782602209⟩,⟨false,123124142130⟩⟩,
        ⟨⟨true,12384999000⟩,⟨true,12340465423⟩⟩, ⟨⟨false,1270326746⟩,⟨false,1275954472⟩⟩,
        ⟨⟨true,133732057⟩,⟨true,133033076⟩⟩, ⟨⟨false,14114386⟩,⟨false,14200470⟩⟩,
        ⟨⟨true,1523612⟩,⟨true,1512859⟩⟩, ⟨⟨false,163402⟩,⟨false,164983⟩⟩,
        ⟨⟨true,18145⟩,⟨true,17654⟩⟩, ⟨⟨false,1805⟩,⟨false,2166⟩⟩, ⟨⟨true,425⟩,⟨true,79⟩⟩], [
        ⟨⟨false,13944653276382⟩,⟨false,13958602572416⟩⟩,
        ⟨⟨true,1275181800841⟩,⟨true,1272732366288⟩⟩,
        ⟨⟨false,123420502661⟩,⟨false,123762925985⟩⟩,
        ⟨⟨true,12451954902⟩,⟨true,12407272072⟩⟩, ⟨⟨false,1277415088⟩,⟨false,1283064633⟩⟩,
        ⟨⟨true,134494911⟩,⟨true,133792939⟩⟩, ⟨⟨false,14196528⟩,⟨false,14282995⟩⟩,
        ⟨⟨true,1532606⟩,⟨true,1521802⟩⟩, ⟨⟨false,164374⟩,⟨false,165967⟩⟩,
        ⟨⟨true,18254⟩,⟨true,17764⟩⟩, ⟨⟨false,1819⟩,⟨false,2178⟩⟩, ⟨⟨true,425⟩,⟨true,80⟩⟩,
        ⟨⟨true,102⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14124794995191⟩,⟨false,14138774511105⟩⟩, [
        ⟨⟨false,14063137920766⟩,⟨false,14077140275577⟩⟩,
        ⟨⟨true,1270680313625⟩,⟨true,1268223560484⟩⟩,
        ⟨⟨false,122801648545⟩,⟨false,123143413756⟩⟩,
        ⟨⟨true,12385239713⟩,⟨true,12340701940⟩⟩, ⟨⟨false,1270329832⟩,⟨false,1275957669⟩⟩,
        ⟨⟨true,133732127⟩,⟨true,133033097⟩⟩, ⟨⟨false,14114370⟩,⟨false,14200502⟩⟩,
        ⟨⟨true,1523644⟩,⟨true,1512843⟩⟩, ⟨⟨false,163386⟩,⟨false,165015⟩⟩,
        ⟨⟨true,18177⟩,⟨true,17638⟩⟩, ⟨⟨false,1789⟩,⟨false,2198⟩⟩, ⟨⟨true,457⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14124794995191⟩,⟨false,14138774511105⟩⟩,
        ⟨⟨true,1276880116193⟩,⟨true,1274420120391⟩⟩,
        ⟨⟨false,123439550560⟩,⟨false,123782199187⟩⟩,
        ⟨⟨true,12452195636⟩,⟨true,12407508611⟩⟩, ⟨⟨false,1277418174⟩,⟨false,1283067830⟩⟩,
        ⟨⟨true,134494981⟩,⟨true,133792960⟩⟩, ⟨⟨false,14196512⟩,⟨false,14283027⟩⟩,
        ⟨⟨true,1532638⟩,⟨true,1521786⟩⟩, ⟨⟨false,164358⟩,⟨false,165999⟩⟩,
        ⟨⟨true,18286⟩,⟨true,17748⟩⟩, ⟨⟨false,1803⟩,⟨false,2210⟩⟩, ⟨⟨true,457⟩,⟨true,64⟩⟩,
        ⟨⟨true,118⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14231716891202⟩,⟨false,14245713344783⟩⟩, [
        ⟨⟨false,14170057226691⟩,⟨false,14184076545834⟩⟩,
        ⟨⟨true,1270098041203⟩,⟨true,1267635222027⟩⟩,
        ⟨⟨false,122806764795⟩,⟨false,123148604292⟩⟩,
        ⟨⟨true,12385189159⟩,⟨true,12340650309⟩⟩, ⟨⟨false,1270330349⟩,⟨false,1275958246⟩⟩,
        ⟨⟨true,133732142⟩,⟨true,133033062⟩⟩, ⟨⟨false,14114354⟩,⟨false,14200534⟩⟩,
        ⟨⟨true,1523661⟩,⟨true,1512812⟩⟩, ⟨⟨false,163370⟩,⟨false,165047⟩⟩,
        ⟨⟨true,18194⟩,⟨true,17607⟩⟩, ⟨⟨false,1773⟩,⟨false,2230⟩⟩, ⟨⟨true,474⟩,⟨true,32⟩⟩], [
        ⟨⟨false,14231716891202⟩,⟨false,14245713344783⟩⟩,
        ⟨⟨true,1276297818110⟩,⟨true,1273831756504⟩⟩,
        ⟨⟨false,123444667085⟩,⟨false,123787389994⟩⟩,
        ⟨⟨true,12452145079⟩,⟨true,12407456977⟩⟩, ⟨⟨false,1277418691⟩,⟨false,1283068407⟩⟩,
        ⟨⟨true,134494996⟩,⟨true,133792925⟩⟩, ⟨⟨false,14196496⟩,⟨false,14283059⟩⟩,
        ⟨⟨true,1532655⟩,⟨true,1521755⟩⟩, ⟨⟨false,164342⟩,⟨false,166031⟩⟩,
        ⟨⟨true,18303⟩,⟨true,17717⟩⟩, ⟨⟨false,1787⟩,⟨false,2242⟩⟩, ⟨⟨true,474⟩,⟨true,33⟩⟩,
        ⟨⟨true,134⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14294620979981⟩,⟨false,14308637359613⟩⟩, [
        ⟨⟨false,14232947576849⟩,⟨false,14246986891597⟩⟩,
        ⟨⟨true,1268815196123⟩,⟨true,1266348363631⟩⟩,
        ⟨⟨false,122834092607⟩,⟨false,123176084906⟩⟩,
        ⟨⟨true,12384583617⟩,⟨true,12340039736⟩⟩, ⟨⟨false,1270344223⟩,⟨false,1275972308⟩⟩,
        ⟨⟨true,133731838⟩,⟨true,133032708⟩⟩, ⟨⟨false,14114341⟩,⟨false,14200569⟩⟩,
        ⟨⟨true,1523677⟩,⟨true,1512780⟩⟩, ⟨⟨false,163354⟩,⟨false,165079⟩⟩,
        ⟨⟨true,18210⟩,⟨true,17575⟩⟩, ⟨⟨false,1757⟩,⟨false,2262⟩⟩, ⟨⟨true,490⟩,⟨true,0⟩⟩], [
        ⟨⟨false,14294620979981⟩,⟨false,14308637359613⟩⟩,
        ⟨⟨true,1275014668560⟩,⟨true,1272544594446⟩⟩,
        ⟨⟨false,123472001882⟩,⟨false,123814877593⟩⟩,
        ⟨⟨true,12451539370⟩,⟨true,12406846238⟩⟩, ⟨⟨false,1277432568⟩,⟨false,1283082472⟩⟩,
        ⟨⟨true,134494692⟩,⟨true,133792571⟩⟩, ⟨⟨false,14196483⟩,⟨false,14283094⟩⟩,
        ⟨⟨true,1532671⟩,⟨true,1521723⟩⟩, ⟨⟨false,164326⟩,⟨false,166063⟩⟩,
        ⟨⟨true,18319⟩,⟨true,17685⟩⟩, ⟨⟨false,1771⟩,⟨false,2274⟩⟩, ⟨⟨true,490⟩,⟨true,1⟩⟩,
        ⟨⟨true,150⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14331305800746⟩,⟨false,14345339777044⟩⟩, [
        ⟨⟨false,14269608957228⟩,⟨false,14283665939258⟩⟩,
        ⟨⟨true,1267516224736⟩,⟨true,1265046619854⟩⟩,
        ⟨⟨false,122880797729⟩,⟨false,123222968522⟩⟩,
        ⟨⟨true,12382879885⟩,⟨true,12338326784⟩⟩, ⟨⟨false,1270407218⟩,⟨false,1276035786⟩⟩,
        ⟨⟨true,133729501⟩,⟨true,133030303⟩⟩, ⟨⟨false,14114408⟩,⟨false,14200684⟩⟩,
        ⟨⟨true,1523693⟩,⟨true,1512748⟩⟩, ⟨⟨false,163338⟩,⟨false,165111⟩⟩,
        ⟨⟨true,18226⟩,⟨true,17543⟩⟩, ⟨⟨false,1741⟩,⟨false,2294⟩⟩, ⟨⟨true,506⟩,⟨false,32⟩⟩], [
        ⟨⟨false,14331305800746⟩,⟨false,14345339777044⟩⟩,
        ⟨⟨true,1273714842173⟩,⟨true,1271241996745⟩⟩,
        ⟨⟨false,123518738631⟩,⟨false,123861792844⟩⟩,
        ⟨⟨true,12449834455⟩,⟨true,12405132099⟩⟩, ⟨⟨false,1277495610⟩,⟨false,1283145995⟩⟩,
        ⟨⟨true,134492352⟩,⟨true,133790165⟩⟩, ⟨⟨false,14196550⟩,⟨false,14283209⟩⟩,
        ⟨⟨true,1532687⟩,⟨true,1521691⟩⟩, ⟨⟨false,164310⟩,⟨false,166095⟩⟩,
        ⟨⟨true,18335⟩,⟨true,17653⟩⟩, ⟨⟨false,1755⟩,⟨false,2306⟩⟩, ⟨⟨true,506⟩,⟨false,31⟩⟩,
        ⟨⟨true,166⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14352513288640⟩,⟨false,14366560988779⟩⟩, [
        ⟨⟨false,14290789103551⟩,⟨false,14304859864148⟩⟩,
        ⟨⟨true,1266445659425⟩,⟨true,1263974096611⟩⟩,
        ⟨⟨false,122935304651⟩,⟨false,123277646067⟩⟩,
        ⟨⟨true,12380084345⟩,⟨true,12335519004⟩⟩, ⟨⟨false,1270551613⟩,⟨false,1276181025⟩⟩,
        ⟨⟨true,133722011⟩,⟨true,133022715⟩⟩, ⟨⟨false,14114777⟩,⟨false,14201104⟩⟩,
        ⟨⟨true,1523697⟩,⟨true,1512704⟩⟩, ⟨⟨false,163322⟩,⟨false,165143⟩⟩,
        ⟨⟨true,18242⟩,⟨true,17511⟩⟩, ⟨⟨false,1725⟩,⟨false,2326⟩⟩, ⟨⟨true,522⟩,⟨false,64⟩⟩], [
        ⟨⟨false,14352513288640⟩,⟨false,14366560988779⟩⟩,
        ⟨⟨true,1272642874632⟩,⟨true,1270168072198⟩⟩,
        ⟨⟨false,123573317993⟩,⟨false,123916542868⟩⟩,
        ⟨⟨true,12447035143⟩,⟨true,12402320546⟩⟩, ⟨⟨false,1277640200⟩,⟨false,1283291431⟩⟩,
        ⟨⟨true,134484854⟩,⟨true,133782567⟩⟩, ⟨⟨false,14196920⟩,⟨false,14283630⟩⟩,
        ⟨⟨true,1532691⟩,⟨true,1521647⟩⟩, ⟨⟨false,164294⟩,⟨false,166127⟩⟩,
        ⟨⟨true,18351⟩,⟨true,17621⟩⟩, ⟨⟨false,1739⟩,⟨false,2338⟩⟩, ⟨⟨true,522⟩,⟨false,63⟩⟩,
        ⟨⟨true,182⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14364666396517⟩,⟨false,14378724051561⟩⟩, [
        ⟨⟨false,14302915810273⟩,⟨false,14316996561537⟩⟩,
        ⟨⟨true,1265648464422⟩,⟨true,1263175489576⟩⟩,
        ⟨⟨false,122987938777⟩,⟨false,123330428503⟩⟩,
        ⟨⟨true,12376593970⟩,⟨true,12332015133⟩⟩, ⟨⟨false,1270784073⟩,⟨false,1276414649⟩⟩,
        ⟨⟨true,133706483⟩,⟨true,133007049⟩⟩, ⟨⟨false,14115797⟩,⟨false,14202178⟩⟩,
        ⟨⟨true,1523651⟩,⟨true,1512609⟩⟩, ⟨⟨false,163306⟩,⟨false,165175⟩⟩,
        ⟨⟨true,18258⟩,⟨true,17479⟩⟩, ⟨⟨false,1709⟩,⟨false,2358⟩⟩, ⟨⟨true,538⟩,⟨false,96⟩⟩], [
        ⟨⟨false,14364666396517⟩,⟨false,14378724051561⟩⟩,
        ⟨⟨true,1271843928818⟩,⟨true,1269367714957⟩⟩,
        ⟨⟨false,123626068727⟩,⟨false,123969442002⟩⟩,
        ⟨⟨true,12443536965⟩,⟨true,12398808861⟩⟩, ⟨⟨false,1277873186⟩,⟨false,1283525582⟩⟩,
        ⟨⟨true,134469291⟩,⟨true,133766867⟩⟩, ⟨⟨false,14197943⟩,⟨false,14284709⟩⟩,
        ⟨⟨true,1532644⟩,⟨true,1521552⟩⟩, ⟨⟨false,164278⟩,⟨false,166159⟩⟩,
        ⟨⟨true,18367⟩,⟨true,17589⟩⟩, ⟨⟨false,1723⟩,⟨false,2370⟩⟩, ⟨⟨true,538⟩,⟨false,95⟩⟩,
        ⟨⟨true,198⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14371570078469⟩,⟨false,14385634607363⟩⟩, [
        ⟨⟨false,14309796769927⟩,⟨false,14323884414908⟩⟩,
        ⟨⟨true,1265091034871⟩,⟨true,1262617046654⟩⟩,
        ⟨⟨false,123033227150⟩,⟨false,123375838378⟩⟩,
        ⟨⟨true,12372903841⟩,⟨true,12328311724⟩⟩, ⟨⟨false,1271085616⟩,⟨false,1276717572⟩⟩,
        ⟨⟨true,133681790⟩,⟨true,132982179⟩⟩, ⟨⟨false,14117806⟩,⟨false,14204245⟩⟩,
        ⟨⟨true,1523506⟩,⟨true,1512416⟩⟩, ⟨⟨false,163295⟩,⟨false,165212⟩⟩,
        ⟨⟨true,18274⟩,⟨true,17447⟩⟩, ⟨⟨false,1693⟩,⟨false,2390⟩⟩, ⟨⟨true,554⟩,⟨false,128⟩⟩], [
        ⟨⟨false,14371570078469⟩,⟨false,14385634607363⟩⟩,
        ⟨⟨true,1271284647772⟩,⟨true,1268807420566⟩⟩,
        ⟨⟨false,123671508405⟩,⟨false,124015003320⟩⟩,
        ⟨⟨true,12439834437⟩,⟨true,12395093031⟩⟩, ⟨⟨false,1278175746⟩,⟨false,1283829527⟩⟩,
        ⟨⟨true,134444514⟩,⟨true,133741913⟩⟩, ⟨⟨false,14199958⟩,⟨false,14286785⟩⟩,
        ⟨⟨true,1532499⟩,⟨true,1521359⟩⟩, ⟨⟨false,164267⟩,⟨false,166196⟩⟩,
        ⟨⟨true,18383⟩,⟨true,17557⟩⟩, ⟨⟨false,1707⟩,⟨false,2402⟩⟩, ⟨⟨true,554⟩,⟨false,127⟩⟩,
        ⟨⟨true,214⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14375457570344⟩,⟨false,14389526674001⟩⟩, [
        ⟨⟨false,14313666189441⟩,⟨false,14327758418000⟩⟩,
        ⟨⟨true,1264718176530⟩,⟨true,1262243474883⟩⟩,
        ⟨⟨false,123069230439⟩,⟨false,123411937446⟩⟩,
        ⟨⟨true,12369420208⟩,⟨true,12324815982⟩⟩, ⟨⟨false,1271423381⟩,⟨false,1277056808⟩⟩,
        ⟨⟨true,133648992⟩,⟨true,132949169⟩⟩, ⟨⟨false,14120978⟩,⟨false,14207483⟩⟩,
        ⟨⟨true,1523218⟩,⟨true,1512079⟩⟩, ⟨⟨false,163302⟩,⟨false,165267⟩⟩,
        ⟨⟨true,18290⟩,⟨true,17415⟩⟩, ⟨⟨false,1677⟩,⟨false,2422⟩⟩, ⟨⟨true,570⟩,⟨false,160⟩⟩], [
        ⟨⟨false,14375457570344⟩,⟨false,14389526674001⟩⟩,
        ⟨⟨true,1270910040708⟩,⟨true,1268432099599⟩⟩,
        ⟨⟨false,123707681255⟩,⟨false,124051272132⟩⟩,
        ⟨⟨true,12436334328⟩,⟨true,12391580781⟩⟩, ⟨⟨false,1278515115⟩,⟨false,1284170373⟩⟩,
        ⟨⟨true,134411559⟩,⟨true,133708747⟩⟩, ⟨⟨false,14203145⟩,⟨false,14290039⟩⟩,
        ⟨⟨true,1532210⟩,⟨true,1521020⟩⟩, ⟨⟨false,164274⟩,⟨false,166251⟩⟩,
        ⟨⟨true,18399⟩,⟨true,17525⟩⟩, ⟨⟨false,1691⟩,⟨false,2434⟩⟩, ⟨⟨true,570⟩,⟨false,159⟩⟩,
        ⟨⟨true,230⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14377627539231⟩,⟨false,14391699599392⟩⟩, [
        ⟨⟨false,14315822601558⟩,⟨false,14329917788705⟩⟩,
        ⟨⟨true,1264477116504⟩,⟨true,1262001923465⟩⟩,
        ⟨⟨false,123096219899⟩,⟨false,123439000272⟩⟩,
        ⟨⟨true,12366393747⟩,⟨true,12321779110⟩⟩, ⟨⟨false,1271763268⟩,⟨false,1277398146⟩⟩,
        ⟨⟨true,133610780⟩,⟨true,132910724⟩⟩, ⟨⟨false,14125260⟩,⟨false,14211840⟩⟩,
        ⟨⟨true,1522756⟩,⟨true,1511566⟩⟩, ⟨⟨false,163333⟩,⟨false,165346⟩⟩,
        ⟨⟨true,18306⟩,⟨true,17383⟩⟩, ⟨⟨false,1661⟩,⟨false,2454⟩⟩, ⟨⟨true,586⟩,⟨false,192⟩⟩], [
        ⟨⟨false,14377627539231⟩,⟨false,14391699599392⟩⟩,
        ⟨⟨true,1270667460455⟩,⟨true,1268189027143⟩⟩,
        ⟨⟨false,123734841456⟩,⟨false,124078505908⟩⟩,
        ⟨⟨true,12433288664⟩,⟨true,12388524665⟩⟩, ⟨⟨false,1278857167⟩,⟨false,1284513879⟩⟩,
        ⟨⟨true,134373100⟩,⟨true,133670058⟩⟩, ⟨⟨false,14207456⟩,⟨false,14294423⟩⟩,
        ⟨⟨true,1531745⟩,⟨true,1520503⟩⟩, ⟨⟨false,164305⟩,⟨false,166330⟩⟩,
        ⟨⟨true,18415⟩,⟨true,17493⟩⟩, ⟨⟨false,1675⟩,⟨false,2466⟩⟩, ⟨⟨true,586⟩,⟨false,191⟩⟩,
        ⟨⟨true,246⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,176707225893⟩,⟨true,166890157788⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,176707225893⟩,⟨true,166890157788⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z47B0
