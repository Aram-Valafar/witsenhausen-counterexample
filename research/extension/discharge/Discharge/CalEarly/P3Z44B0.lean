import Discharge.CalEarly.P3Z44D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z44B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z44D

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

private def midA : Iv := ⟨⟨false,22513734695540⟩,⟨false,22515772330882⟩⟩
private def halfA : Iv := ⟨⟨false,4009790560425⟩,⟨false,4009853712389⟩⟩
private def midB : Iv := ⟨⟨false,30647790242191⟩,⟨false,30648840635844⟩⟩
private def halfB : Iv := ⟨⟨false,4123214592572⟩,⟨false,4124264986225⟩⟩
private def midDiff : Iv := ⟨⟨true,8134055546652⟩,⟨true,8133068304959⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136285979409⟩,⟨true,4136233526825⟩⟩,
    ⟨⟨false,131970615856⟩,⟨false,131971537429⟩⟩, ⟨⟨false,1172120858⟩,⟨false,1172211665⟩⟩,
    ⟨⟨true,13622620⟩,⟨true,13622496⟩⟩, ⟨⟨true,1040544⟩,⟨true,1040452⟩⟩,
    ⟨⟨false,10955⟩,⟨false,10959⟩⟩, ⟨⟨false,1346⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136232639550⟩,⟨false,4136286902590⟩⟩,
    ⟨⟨false,131098215854⟩,⟨false,131134209503⟩⟩, ⟨⟨false,1442442226⟩,⟨false,1443109773⟩⟩,
    ⟨⟨true,12178020⟩,⟨true,12165626⟩⟩, ⟨⟨true,1282159⟩,⟨true,1280911⟩⟩,
    ⟨⟨false,5262⟩,⟨false,5283⟩⟩, ⟨⟨false,1948⟩,⟨false,1956⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1796002319236⟩,⟨false,1796590999971⟩⟩, [
        ⟨⟨false,1784741592107⟩,⟨false,1785335601421⟩⟩,
        ⟨⟨true,200104241156⟩,⟨true,199945656500⟩⟩,
        ⟨⟨false,22430862546⟩,⟨false,22459207391⟩⟩, ⟨⟨true,2524232612⟩,⟨true,2519836807⟩⟩,
        ⟨⟨false,283455855⟩,⟨false,284089609⟩⟩, ⟨⟨true,32015909⟩,⟨true,31928473⟩⟩,
        ⟨⟨false,3601153⟩,⟨false,3612888⟩⟩, ⟨⟨true,408249⟩,⟨true,406682⟩⟩,
        ⟨⟨false,45975⟩,⟨false,46203⟩⟩, ⟨⟨true,5254⟩,⟨true,5185⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1796002319236⟩,⟨false,1796590999971⟩⟩,
        ⟨⟨true,201369268157⟩,⟨true,201210673449⟩⟩,
        ⟨⟨false,22573165158⟩,⟨false,22601581046⟩⟩, ⟨⟨true,2540277762⟩,⟨true,2535865914⟩⟩,
        ⟨⟨false,285263775⟩,⟨false,285900257⟩⟩, ⟨⟨true,32220500⟩,⟨true,32132653⟩⟩,
        ⟨⟨false,3624242⟩,⟨false,3636039⟩⟩, ⟨⟨true,410869⟩,⟨true,409296⟩⟩,
        ⟨⟨false,46268⟩,⟨false,46499⟩⟩, ⟨⟨true,5289⟩,⟨true,5220⟩⟩,
        ⟨⟨false,571⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3106748619717⟩,⟨false,3107717206772⟩⟩, [
        ⟨⟨false,3089253049684⟩,⟨false,3090230855161⟩⟩,
        ⟨⟨true,327417527728⟩,⟨true,327154305169⟩⟩,
        ⟨⟨false,34858284878⟩,⟨false,34903584145⟩⟩, ⟨⟨true,3742845362⟩,⟨true,3736114949⟩⟩,
        ⟨⟨false,402706926⟩,⟨false,403637433⟩⟩, ⟨⟨true,43764620⟩,⟨true,43641180⟩⟩,
        ⟨⟨false,4753548⟩,⟨false,4769540⟩⟩, ⟨⟨true,522331⟩,⟨true,520243⟩⟩,
        ⟨⟨false,57166⟩,⟨false,57490⟩⟩, ⟨⟨true,6395⟩,⟨true,6269⟩⟩,
        ⟨⟨false,650⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3106748619717⟩,⟨false,3107717206772⟩⟩,
        ⟨⟨true,329292725225⟩,⟨true,329029534035⟩⟩,
        ⟨⟨false,35060416730⟩,⟨false,35105817035⟩⟩, ⟨⟨true,3764773304⟩,⟨true,3758020466⟩⟩,
        ⟨⟨false,405093028⟩,⟨false,406027234⟩⟩, ⟨⟨true,44026326⟩,⟨true,43902350⟩⟩,
        ⟨⟨false,4782260⟩,⟨false,4798335⟩⟩, ⟨⟨true,525508⟩,⟨true,523412⟩⟩,
        ⟨⟨false,57517⟩,⟨false,57842⟩⟩, ⟨⟨true,6433⟩,⟨true,6310⟩⟩,
        ⟨⟨false,658⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4055435275646⟩,⟨false,4056642887479⟩⟩, [
        ⟨⟨false,4034671005057⟩,⟨false,4035890496066⟩⟩,
        ⟨⟨true,405888438665⟩,⟨true,405556490295⟩⟩,
        ⟨⟨false,41376707224⟩,⟨false,41431886160⟩⟩, ⟨⟨true,4287341140⟩,⟨true,4279430067⟩⟩,
        ⟨⟨false,448105047⟩,⟨false,449164918⟩⟩, ⟨⟨true,47580707⟩,⟨true,47443763⟩⟩,
        ⟨⟨false,5072801⟩,⟨false,5090185⟩⟩, ⟨⟨true,549348⟩,⟨true,547096⟩⟩,
        ⟨⟨false,59409⟩,⟨false,59792⟩⟩, ⟨⟨true,6612⟩,⟨true,6436⟩⟩,
        ⟨⟨false,641⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4055435275646⟩,⟨false,4056642887479⟩⟩,
        ⟨⟨true,408036044413⟩,⟨true,407704169560⟩⟩,
        ⟨⟨false,41601604553⟩,⟨false,41656896422⟩⟩, ⟨⟨true,4311178285⟩,⟨true,4303242459⟩⟩,
        ⟨⟨false,450651254⟩,⟨false,451715131⟩⟩, ⟨⟨true,47855924⟩,⟨true,47718405⟩⟩,
        ⟨⟨false,5102647⟩,⟨false,5120121⟩⟩, ⟨⟨true,552620⟩,⟨true,550361⟩⟩,
        ⟨⟨false,59769⟩,⟨false,60154⟩⟩, ⟨⟨true,6650⟩,⟨true,6478⟩⟩,
        ⟨⟨false,649⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4736391738890⟩,⟨false,4737745152991⟩⟩, [
        ⟨⟨false,4714033952654⟩,⟨false,4715400949572⟩⟩,
        ⟨⟨true,452315978047⟩,⟨true,451938966656⟩⟩,
        ⟨⟨false,44555467071⟩,⟨false,44616215015⟩⟩, ⟨⟨true,4506567148⟩,⟨true,4498096589⟩⟩,
        ⟨⟨false,463202027⟩,⟨false,464313127⟩⟩, ⟨⟨true,48631190⟩,⟨true,48489764⟩⟩,
        ⟨⟨false,5145509⟩,⟨false,5163298⟩⟩, ⟨⟨true,554475⟩,⟨true,552149⟩⟩,
        ⟨⟨false,59739⟩,⟨false,60174⟩⟩, ⟨⟨true,6661⟩,⟨true,6437⟩⟩,
        ⟨⟨false,625⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4736391738890⟩,⟨false,4737745152991⟩⟩,
        ⟨⟨true,454573173857⟩,⟨true,454196264264⟩⟩,
        ⟨⟨false,44787932623⟩,⟨false,44848797876⟩⟩, ⟨⟨true,4530929431⟩,⟨true,4522433358⟩⟩,
        ⟨⟨false,465784690⟩,⟨false,466899883⟩⟩, ⟨⟨true,48908957⟩,⟨true,48766950⟩⟩,
        ⟨⟨false,5175534⟩,⟨false,5193416⟩⟩, ⟨⟨true,557757⟩,⟨true,555424⟩⟩,
        ⟨⟨false,60099⟩,⟨false,60537⟩⟩, ⟨⟨true,6699⟩,⟨true,6479⟩⟩,
        ⟨⟨false,633⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5221131119040⟩,⟨false,5222570002974⟩⟩, [
        ⟨⟨false,5198073224316⟩,⟨false,5199526698545⟩⟩,
        ⟨⟨true,478265576591⟩,⟨true,477858996365⟩⟩,
        ⟨⟨false,45952145438⟩,⟨false,46015886219⟩⟩, ⟨⟨true,4582524254⟩,⟨true,4573812505⟩⟩,
        ⟨⟨false,467330740⟩,⟨false,468459491⟩⟩, ⟨⟨true,48858831⟩,⟨true,48716149⟩⟩,
        ⟨⟨false,5157973⟩,⟨false,5175878⟩⟩, ⟨⟨true,555195⟩,⟨true,552816⟩⟩,
        ⟨⟨false,59753⟩,⟨false,60237⟩⟩, ⟨⟨true,6693⟩,⟨true,6421⟩⟩,
        ⟨⟨false,609⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5221131119040⟩,⟨false,5222570002974⟩⟩,
        ⟨⟨true,480560711699⟩,⟨true,480154247896⟩⟩,
        ⟨⟨false,46186680590⟩,⟨false,46250540143⟩⟩, ⟨⟨true,4607000233⟩,⟨true,4598262763⟩⟩,
        ⟨⟨false,469919659⟩,⟨false,471052525⟩⟩, ⟨⟨true,49136945⟩,⟨true,48993682⟩⟩,
        ⟨⟨false,5188018⟩,⟨false,5206015⟩⟩, ⟨⟨true,558478⟩,⟨true,556093⟩⟩,
        ⟨⟨false,60113⟩,⟨false,60600⟩⟩, ⟨⟨true,6731⟩,⟨true,6463⟩⟩,
        ⟨⟨false,617⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5563338727993⟩,⟨false,5564825033466⟩⟩, [
        ⟨⟨false,5540020180424⟩,⟨false,5541521609390⟩⟩,
        ⟨⟨true,491537841584⟩,⟨true,491111782451⟩⟩,
        ⟨⟨false,46471965379⟩,⟨false,46537196576⟩⟩, ⟨⟨true,4603236193⟩,⟨true,4594435076⟩⟩,
        ⟨⟨false,468157670⟩,⟨false,469291306⟩⟩, ⟨⟨true,48892590⟩,⟨true,48749624⟩⟩,
        ⟨⟨false,5159318⟩,⟨false,5177283⟩⟩, ⟨⟨true,555275⟩,⟨true,552847⟩⟩,
        ⟨⟨false,59737⟩,⟨false,60269⟩⟩, ⟨⟨true,6725⟩,⟨true,6405⟩⟩,
        ⟨⟨false,593⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5563338727993⟩,⟨false,5564825033466⟩⟩,
        ⟨⟨true,493843311689⟩,⟨true,493417374619⟩⟩,
        ⟨⟨false,46706915178⟩,⟨false,46772265570⟩⟩, ⟨⟨true,4627729011⟩,⟨true,4618902124⟩⟩,
        ⟨⟨false,470747276⟩,⟨false,471885029⟩⟩, ⟨⟨true,49170729⟩,⟨true,49027183⟩⟩,
        ⟨⟨false,5189366⟩,⟨false,5207422⟩⟩, ⟨⟨true,558558⟩,⟨true,556124⟩⟩,
        ⟨⟨false,60097⟩,⟨false,60632⟩⟩, ⟨⟨true,6763⟩,⟨true,6447⟩⟩,
        ⟨⟨false,601⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5802925822840⟩,⟨false,5804436296989⟩⟩, [
        ⟨⟨false,5779536417727⟩,⟨false,5781062246719⟩⟩,
        ⟨⟨true,497274287783⟩,⟨true,496835302400⟩⟩,
        ⟨⟨false,46613105351⟩,⟨false,46678977401⟩⟩, ⟨⟨true,4606840202⟩,⟨true,4598014193⟩⟩,
        ⟨⟨false,468250635⟩,⟨false,469385188⟩⟩, ⟨⟨true,48895106⟩,⟨true,48752072⟩⟩,
        ⟨⟨false,5159360⟩,⟨false,5177374⟩⟩, ⟨⟨true,555307⟩,⟨true,552831⟩⟩,
        ⟨⟨false,59721⟩,⟨false,60301⟩⟩, ⟨⟨true,6757⟩,⟨true,6389⟩⟩,
        ⟨⟨false,577⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5802925822840⟩,⟨false,5804436296989⟩⟩,
        ⟨⟨true,499581553343⟩,⟨true,499142691286⟩⟩,
        ⟨⟨false,46848101823⟩,⟨false,46914093161⟩⟩, ⟨⟨true,4631334265⟩,⟨true,4622482481⟩⟩,
        ⟨⟨false,470840277⟩,⟨false,471978946⟩⟩, ⟨⟨true,49173246⟩,⟨true,49029632⟩⟩,
        ⟨⟨false,5189408⟩,⟨false,5207513⟩⟩, ⟨⟨true,558590⟩,⟨true,556108⟩⟩,
        ⟨⟨false,60081⟩,⟨false,60664⟩⟩, ⟨⟨true,6795⟩,⟨true,6431⟩⟩,
        ⟨⟨false,585⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5969278418374⟩,⟨false,5970799410016⟩⟩, [
        ⟨⟨false,5945880721083⟩,⟨false,5947417121815⟩⟩,
        ⟨⟨true,498774711160⟩,⟨true,498327058625⟩⟩,
        ⟨⟨false,46629544609⟩,⟨false,46695597097⟩⟩, ⟨⟨true,4607044100⟩,⟨true,4598214773⟩⟩,
        ⟨⟨false,468253211⟩,⟨false,469387858⟩⟩, ⟨⟨true,48895169⟩,⟨true,48752086⟩⟩,
        ⟨⟨false,5159344⟩,⟨false,5177406⟩⟩, ⟨⟨true,555339⟩,⟨true,552815⟩⟩,
        ⟨⟨false,59705⟩,⟨false,60333⟩⟩, ⟨⟨true,6789⟩,⟨true,6373⟩⟩,
        ⟨⟨false,561⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5969278418374⟩,⟨false,5970799410016⟩⟩,
        ⟨⟨true,501082077842⟩,⟨true,500634548629⟩⟩,
        ⟨⟨false,46864542388⟩,⟨false,46930714174⟩⟩, ⟨⟨true,4631538178⟩,⟨true,4622683079⟩⟩,
        ⟨⟨false,470842854⟩,⟨false,471981616⟩⟩, ⟨⟨true,49173309⟩,⟨true,49029646⟩⟩,
        ⟨⟨false,5189392⟩,⟨false,5207545⟩⟩, ⟨⟨true,558622⟩,⟨true,556092⟩⟩,
        ⟨⟨false,60065⟩,⟨false,60696⟩⟩, ⟨⟨true,6827⟩,⟨true,6415⟩⟩,
        ⟨⟨false,569⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6083824451718⟩,⟨false,6085352643612⟩⟩, [
        ⟨⟨false,6060423609929⟩,⟨false,6061967238626⟩⟩,
        ⟨⟨true,498090185467⟩,⟨true,497636635834⟩⟩,
        ⟨⟨false,46635765860⟩,⟨false,46701898088⟩⟩, ⟨⟨true,4606980276⟩,⟨true,4598149732⟩⟩,
        ⟨⟨false,468253895⟩,⟨false,469388601⟩⟩, ⟨⟨true,48895182⟩,⟨true,48752051⟩⟩,
        ⟨⟨false,5159328⟩,⟨false,5177438⟩⟩, ⟨⟨true,555356⟩,⟨true,552784⟩⟩,
        ⟨⟨false,59689⟩,⟨false,60365⟩⟩, ⟨⟨true,6806⟩,⟨true,6342⟩⟩,
        ⟨⟨false,545⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6083824451718⟩,⟨false,6085352643612⟩⟩,
        ⟨⟨true,500397519791⟩,⟨true,499944093762⟩⟩,
        ⟨⟨false,46870763993⟩,⟨false,46937015523⟩⟩, ⟨⟨true,4631474351⟩,⟨true,4622618034⟩⟩,
        ⟨⟨false,470843538⟩,⟨false,471982359⟩⟩, ⟨⟨true,49173322⟩,⟨true,49029611⟩⟩,
        ⟨⟨false,5189376⟩,⟨false,5207577⟩⟩, ⟨⟨true,558639⟩,⟨true,556061⟩⟩,
        ⟨⟨false,60049⟩,⟨false,60728⟩⟩, ⟨⟨true,6844⟩,⟨true,6384⟩⟩,
        ⟨⟨false,553⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6162043717689⟩,⟨false,6163580111964⟩⟩, [
        ⟨⟨false,6138624750719⟩,⟨false,6140176659624⟩⟩,
        ⟨⟨true,496444943482⟩,⟨true,495987316588⟩⟩,
        ⟨⟨false,46671852139⟩,⟨false,46738147169⟩⟩, ⟨⟨true,4606158509⟩,⟨true,4597322264⟩⟩,
        ⟨⟨false,468273223⟩,⟨false,469408135⟩⟩, ⟨⟨true,48894738⟩,⟨true,48751555⟩⟩,
        ⟨⟨false,5159318⟩,⟨false,5177476⟩⟩, ⟨⟨true,555372⟩,⟨true,552752⟩⟩,
        ⟨⟨false,59673⟩,⟨false,60397⟩⟩, ⟨⟨true,6822⟩,⟨true,6310⟩⟩,
        ⟨⟨false,529⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6162043717689⟩,⟨false,6163580111964⟩⟩,
        ⟨⟨true,498751864919⟩,⟨true,498294362674⟩⟩,
        ⟨⟨false,46906859991⟩,⟨false,46973274320⟩⟩, ⟨⟨true,4630652349⟩,⟨true,4621790331⟩⟩,
        ⟨⟨false,470862872⟩,⟨false,472001901⟩⟩, ⟨⟨true,49172878⟩,⟨true,49029115⟩⟩,
        ⟨⟨false,5189366⟩,⟨false,5207615⟩⟩, ⟨⟨true,558655⟩,⟨true,556029⟩⟩,
        ⟨⟨false,60033⟩,⟨false,60760⟩⟩, ⟨⟨true,6860⟩,⟨true,6352⟩⟩,
        ⟨⟨false,537⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6215014911247⟩,⟨false,6216559101769⟩⟩, [
        ⟨⟨false,6191560714364⟩,⟨false,6193120510084⟩⟩,
        ⟨⟨true,494530410057⟩,⟨true,494069926689⟩⟩,
        ⟨⟨false,46742098913⟩,⟨false,46808589498⟩⟩, ⟨⟨true,4603544746⟩,⟨true,4594697827⟩⟩,
        ⟨⟨false,468371764⟩,⟨false,469507260⟩⟩, ⟨⟨true,48890997⟩,⟨true,48747746⟩⟩,
        ⟨⟨false,5159439⟩,⟨false,5177646⟩⟩, ⟨⟨true,555388⟩,⟨true,552720⟩⟩,
        ⟨⟨false,59657⟩,⟨false,60429⟩⟩, ⟨⟨true,6838⟩,⟨true,6278⟩⟩,
        ⟨⟨false,513⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6215014911247⟩,⟨false,6216559101769⟩⟩,
        ⟨⟨true,496836020644⟩,⟨true,496375663584⟩⟩,
        ⟨⟨false,46977156204⟩,⟨false,47043766074⟩⟩, ⟨⟨true,4628036699⟩,⟨true,4619164003⟩⟩,
        ⟨⟨false,470961483⟩,⟨false,472101098⟩⟩, ⟨⟨true,49169134⟩,⟨true,49025297⟩⟩,
        ⟨⟨false,5189487⟩,⟨false,5207785⟩⟩, ⟨⟨true,558671⟩,⟨true,555997⟩⟩,
        ⟨⟨false,60017⟩,⟨false,60792⟩⟩, ⟨⟨true,6876⟩,⟨true,6320⟩⟩,
        ⟨⟨false,521⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6250590993561⟩,⟨false,6252141936574⟩⟩, [
        ⟨⟨false,6227089474617⟩,⟨false,6228656106478⟩⟩,
        ⟨⟨true,492705630978⟩,⟨true,492243123546⟩⟩,
        ⟨⟨false,46836497568⟩,⟨false,46903182464⟩⟩, ⟨⟨true,4598626211⟩,⟨true,4589764774⟩⟩,
        ⟨⟨false,468629823⟩,⟨false,469766353⟩⟩, ⟨⟨true,48877386⟩,⟨true,48734024⟩⟩,
        ⟨⟨false,5160140⟩,⟨false,5178399⟩⟩, ⟨⟨true,555373⟩,⟨true,552657⟩⟩,
        ⟨⟨false,59641⟩,⟨false,60461⟩⟩, ⟨⟨true,6854⟩,⟨true,6246⟩⟩,
        ⟨⟨false,497⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6250590993561⟩,⟨false,6252141936574⟩⟩,
        ⟨⟨true,495008776001⟩,⟨true,494546396798⟩⟩,
        ⟨⟨false,47071684234⟩,⟨false,47138488420⟩⟩, ⟨⟨true,4623111330⟩,⟨true,4614224107⟩⟩,
        ⟨⟨false,471219905⟩,⟨false,472360554⟩⟩, ⟨⟨true,49155503⟩,⟨true,49011553⟩⟩,
        ⟨⟨false,5190188⟩,⟨false,5208540⟩⟩, ⟨⟨true,558656⟩,⟨true,555934⟩⟩,
        ⟨⟨false,60001⟩,⟨false,60824⟩⟩, ⟨⟨true,6892⟩,⟨true,6288⟩⟩,
        ⟨⟨false,505⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6274286654297⟩,⟨false,6275843112225⟩⟩, [
        ⟨⟨false,6250732307243⟩,⟨false,6252304522464⟩⟩,
        ⟨⟨true,491130573191⟩,⟨true,490666619244⟩⟩,
        ⟨⟨false,46941877798⟩,⟨false,47008738326⟩⟩, ⟨⟨true,4591545084⟩,⟨true,4582666779⟩⟩,
        ⟨⟨false,469107673⟩,⟨false,470245709⟩⟩, ⟨⟨true,48845026⟩,⟨true,48701492⟩⟩,
        ⟨⟨false,5162319⟩,⟨false,5180639⟩⟩, ⟨⟨true,555246⟩,⟨true,552482⟩⟩,
        ⟨⟨false,59627⟩,⟨false,60495⟩⟩, ⟨⟨true,6870⟩,⟨true,6214⟩⟩,
        ⟨⟨false,481⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6274286654297⟩,⟨false,6275843112225⟩⟩,
        ⟨⟨true,493430168470⟩,⟨true,492966344565⟩⟩,
        ⟨⟨false,47177304020⟩,⟨false,47244283880⟩⟩, ⟨⟨true,4616013967⟩,⟨true,4607109865⟩⟩,
        ⟨⟨false,471698862⟩,⟨false,472841015⟩⟩, ⟨⟨true,49123065⟩,⟨true,48978947⟩⟩,
        ⟨⟨false,5192371⟩,⟨false,5210783⟩⟩, ⟨⟨true,558529⟩,⟨true,555758⟩⟩,
        ⟨⟨false,59987⟩,⟨false,60858⟩⟩, ⟨⟨true,6908⟩,⟨true,6256⟩⟩,
        ⟨⟨false,489⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6289938727246⟩,⟨false,6291499504922⟩⟩, [
        ⟨⟨false,6266331708539⟩,⟨false,6267908294974⟩⟩,
        ⟨⟨true,489852349909⟩,⟨true,489387346993⟩⟩,
        ⟨⟨false,47046915231⟩,⟨false,47113925994⟩⟩, ⟨⟨true,4582888685⟩,⟨true,4573992841⟩⟩,
        ⟨⟨false,469823114⟩,⟨false,470963038⟩⟩, ⟨⟨true,48785748⟩,⟨true,48641978⟩⟩,
        ⟨⟨false,5167226⟩,⟨false,5185613⟩⟩, ⟨⟨true,554858⟩,⟨true,552045⟩⟩,
        ⟨⟨false,59638⟩,⟨false,60554⟩⟩, ⟨⟨true,6886⟩,⟨true,6182⟩⟩,
        ⟨⟨false,465⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6289938727246⟩,⟨false,6291499504922⟩⟩,
        ⟨⟨true,492147604331⟩,⟨true,491682733143⟩⟩,
        ⟨⟨false,47282700222⟩,⟨false,47349830403⟩⟩, ⟨⟨true,4607327832⟩,⟨true,4598406170⟩⟩,
        ⟨⟨false,472416777⟩,⟨false,473560819⟩⟩, ⟨⟨true,49063582⟩,⟨true,48919229⟩⟩,
        ⟨⟨false,5197294⟩,⟨false,5215772⟩⟩, ⟨⟨true,558140⟩,⟨true,555320⟩⟩,
        ⟨⟨false,59998⟩,⟨false,60917⟩⟩, ⟨⟨true,6924⟩,⟨true,6224⟩⟩,
        ⟨⟨false,473⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6300192111686⟩,⟨false,6301756165747⟩⟩, [
        ⟨⟨false,6276536498751⟩,⟨false,6278116397693⟩⟩,
        ⟨⟨true,488859172828⟩,⟨true,488393395575⟩⟩,
        ⟨⟨false,47143773253⟩,⟨false,47210907934⟩⟩, ⟨⟨true,4573423291⟩,⟨true,4564510500⟩⟩,
        ⟨⟨false,470750025⟩,⟨false,471892079⟩⟩, ⟨⟨true,48694815⟩,⟨true,48550746⟩⟩,
        ⟨⟨false,5176147⟩,⟨false,5194609⟩⟩, ⟨⟨true,554003⟩,⟨true,551137⟩⟩,
        ⟨⟨false,59701⟩,⟨false,60665⟩⟩, ⟨⟨true,6902⟩,⟨true,6150⟩⟩,
        ⟨⟨false,449⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6300192111686⟩,⟨false,6301756165747⟩⟩,
        ⟨⟨true,491149678306⟩,⟨true,490684034001⟩⟩,
        ⟨⟨false,47380023290⟩,⟨false,47447277515⟩⟩, ⟨⟨true,4597816805⟩,⟨true,4588878161⟩⟩,
        ⟨⟨false,473348171⟩,⟨false,474494354⟩⟩, ⟨⟨true,48972206⟩,⟨true,48827555⟩⟩,
        ⟨⟨false,5206258⟩,⟨false,5224811⟩⟩, ⟨⟨true,557280⟩,⟨true,554406⟩⟩,
        ⟨⟨false,60061⟩,⟨false,61028⟩⟩, ⟨⟨true,6940⟩,⟨true,6192⟩⟩,
        ⟨⟨false,457⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6306853349755⟩,⟨false,6308419824572⟩⟩, [
        ⟨⟨false,6283155412744⟩,⟨false,6284737756133⟩⟩,
        ⟨⟨true,488112752985⟩,⟨true,487646406629⟩⟩,
        ⟨⟨false,47228077038⟩,⟨false,47295311163⟩⟩, ⟨⟨true,4563887037⟩,⟨true,4554958721⟩⟩,
        ⟨⟨false,471830406⟩,⟨false,472974729⟩⟩, ⟨⟨true,48572244⟩,⟨true,48427826⟩⟩,
        ⟨⟨false,5190058⟩,⟨false,5208605⟩⟩, ⟨⟨true,552443⟩,⟨true,549521⟩⟩,
        ⟨⟨false,59857⟩,⟨false,60869⟩⟩, ⟨⟨true,6905⟩,⟨true,6105⟩⟩,
        ⟨⟨false,433⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6306853349755⟩,⟨false,6308419824572⟩⟩,
        ⟨⟨true,490398470737⟩,⟨true,489932258019⟩⟩,
        ⟨⟨false,47464869492⟩,⟨false,47532223338⟩⟩, ⟨⟨true,4588219001⟩,⟨true,4579264787⟩⟩,
        ⟨⟨false,474435548⟩,⟨false,475584006⟩⟩, ⟨⟨true,48848837⟩,⟨true,48703837⟩⟩,
        ⟨⟨false,5220256⟩,⟨false,5238899⟩⟩, ⟨⟨true,555707⟩,⟨true,552781⟩⟩,
        ⟨⟨false,60219⟩,⟨false,61235⟩⟩, ⟨⟨true,6943⟩,⟨true,6147⟩⟩,
        ⟨⟨false,441⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5453352344150⟩,⟨false,5459926747037⟩⟩, [
        ⟨⟨false,5419577616394⟩,⟨false,5426157158800⟩⟩,
        ⟨⟨true,604459515262⟩,⟨true,603265015031⟩⟩,
        ⟨⟨false,67241116623⟩,⟨false,67426478060⟩⟩, ⟨⟨true,7531410931⟩,⟨true,7504813957⟩⟩,
        ⟨⟨false,838719021⟩,⟨false,842360871⟩⟩, ⟨⟨true,94338424⟩,⟨true,93854926⟩⟩,
        ⟨⟨false,10516056⟩,⟨false,10578887⟩⟩, ⟨⟨true,1187815⟩,⟨true,1179750⟩⟩,
        ⟨⟨false,132499⟩,⟨false,133552⟩⟩, ⟨⟨true,15050⟩,⟨true,14882⟩⟩,
        ⟨⟨false,1653⟩,⟨false,1720⟩⟩, ⟨⟨true,218⟩,⟨true,162⟩⟩], [
        ⟨⟨false,5453352344150⟩,⟨false,5459926747037⟩⟩,
        ⟨⟨true,608231547092⟩,⟨true,607034658943⟩⟩,
        ⟨⟨false,67662405869⟩,⟨false,67848369592⟩⟩, ⟨⟨true,7578660155⟩,⟨true,7551957748⟩⟩,
        ⟨⟨false,844001344⟩,⟨false,847659322⟩⟩, ⟨⟨true,94933339⟩,⟨true,94447539⟩⟩,
        ⟨⟨false,10582621⟩,⟨false,10645769⟩⟩, ⟨⟨true,1195341⟩,⟨true,1187235⟩⟩,
        ⟨⟨false,133342⟩,⟨false,134399⟩⟩, ⟨⟨true,15146⟩,⟨true,14978⟩⟩,
        ⟨⟨false,1663⟩,⟨false,1732⟩⟩, ⟨⟨true,221⟩,⟨true,162⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8893318046777⟩,⟨false,8903528934594⟩⟩, [
        ⟨⟨false,8843342283048⟩,⟨false,8853564914015⟩⟩,
        ⟨⟨true,937207327399⟩,⟨true,935382094078⟩⟩,
        ⟨⟨false,99515373744⟩,⟨false,99789422980⟩⟩, ⟨⟨true,10684633965⟩,⟨true,10646692691⟩⟩,
        ⟨⟨false,1145112562⟩,⟨false,1150129365⟩⟩, ⟨⟨true,124429953⟩,⟨true,123785442⟩⟩,
        ⟨⟨false,13444774⟩,⟨false,13526043⟩⟩, ⟨⟨true,1476951⟩,⟨true,1466784⟩⟩,
        ⟨⟨false,160662⟩,⟨false,161979⟩⟩, ⟨⟨true,17870⟩,⟨true,17630⟩⟩,
        ⟨⟨false,1899⟩,⟨false,2019⟩⟩, ⟨⟨true,270⟩,⟨true,163⟩⟩], [
        ⟨⟨false,8893318046777⟩,⟨false,8903528934594⟩⟩,
        ⟨⟨true,942557247555⟩,⟨true,940728910885⟩⟩,
        ⟨⟨false,100090468856⟩,⟨false,100365324705⟩⟩,
        ⟨⟨true,10746941385⟩,⟨true,10708861369⟩⟩, ⟨⟨false,1151865096⟩,⟨false,1156902619⟩⟩,
        ⟨⟨true,125169552⟩,⟨true,124522154⟩⟩, ⟨⟨false,13525486⟩,⟨false,13607140⟩⟩,
        ⟨⟨true,1485877⟩,⟨true,1475661⟩⟩, ⟨⟨false,161644⟩,⟨false,162963⟩⟩,
        ⟨⟨true,17980⟩,⟨true,17737⟩⟩, ⟨⟨false,1912⟩,⟨false,2033⟩⟩, ⟨⟨true,273⟩,⟨true,163⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11044263079230⟩,⟨false,11056428656384⟩⟩, [
        ⟨⟨false,10986929082344⟩,⟨false,10999111576640⟩⟩,
        ⟨⟨true,1114616386691⟩,⟨true,1112464477076⟩⟩,
        ⟨⟨false,114180770812⟩,⟨false,114495790905⟩⟩,
        ⟨⟨true,11906742380⟩,⟨true,11864221540⟩⟩, ⟨⟨false,1246436405⟩,⟨false,1251934310⟩⟩,
        ⟨⟨true,132930779⟩,⟨true,132237608⟩⟩, ⟨⟨false,14151441⟩,⟨false,14237536⟩⟩,
        ⟨⟨true,1536650⟩,⟨true,1525988⟩⟩, ⟨⟨false,165613⟩,⟨false,167021⟩⟩,
        ⟨⟨true,18318⟩,⟨true,18024⟩⟩, ⟨⟨false,1908⟩,⟨false,2080⟩⟩, ⟨⟨true,302⟩,⟨true,147⟩⟩], [
        ⟨⟨false,11044263079230⟩,⟨false,11056428656384⟩⟩,
        ⟨⟨true,1120577356619⟩,⟨true,1118422182524⟩⟩,
        ⟨⟨false,114806705001⟩,⟨false,115122595194⟩⟩,
        ⟨⟨true,11973300246⟩,⟨true,11930631121⟩⟩, ⟨⟨false,1253543523⟩,⟨false,1259063307⟩⟩,
        ⟨⟨true,133700221⟩,⟨true,133004030⟩⟩, ⟨⟨false,14234648⟩,⟨false,14321142⟩⟩,
        ⟨⟨true,1545788⟩,⟨true,1535073⟩⟩, ⟨⟨false,166614⟩,⟨false,168020⟩⟩,
        ⟨⟨true,18431⟩,⟨true,18133⟩⟩, ⟨⟨false,1921⟩,⟨false,2094⟩⟩, ⟨⟨true,305⟩,⟨true,147⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12377444203753⟩,⟨false,12390623613317⟩⟩, [
        ⟨⟨false,12317001702926⟩,⟨false,12330201354189⟩⟩,
        ⟨⟨true,1205404400805⟩,⟨true,1203086039598⟩⟩,
        ⟨⟨false,120378014875⟩,⟨false,120711223889⟩⟩,
        ⟨⟨true,12333814750⟩,⟨true,12289567104⟩⟩, ⟨⟨false,1275733255⟩,⟨false,1281383864⟩⟩,
        ⟨⟨true,134968573⟩,⟨true,134262433⟩⟩, ⟨⟨false,14291834⟩,⟨false,14379030⟩⟩,
        ⟨⟨true,1546522⟩,⟨true,1535736⟩⟩, ⟨⟨false,166271⟩,⟨false,167735⟩⟩,
        ⟨⟨true,18392⟩,⟨true,18047⟩⟩, ⟨⟨false,1892⟩,⟨false,2112⟩⟩, ⟨⟨true,334⟩,⟨true,131⟩⟩], [
        ⟨⟨false,12377444203753⟩,⟨false,12390623613317⟩⟩,
        ⟨⟨true,1211578734990⟩,⟨true,1209257097266⟩⟩,
        ⟨⟨false,121018644387⟩,⟨false,121352741249⟩⟩,
        ⟨⟨true,12401390708⟩,⟨true,12356992351⟩⟩, ⟨⟨false,1282910803⟩,⟨false,1288583549⟩⟩,
        ⟨⟨true,135742941⟩,⟨true,135033755⟩⟩, ⟨⟨false,14375385⟩,⟨false,14462981⟩⟩,
        ⟨⟨true,1555688⟩,⟨true,1544847⟩⟩, ⟨⟨false,167274⟩,⟨false,168735⟩⟩,
        ⟨⟨true,18505⟩,⟨true,18157⟩⟩, ⟨⟨false,1905⟩,⟨false,2126⟩⟩, ⟨⟨true,337⟩,⟨true,131⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13196538013249⟩,⟨false,13210218901920⟩⟩, [
        ⟨⟨false,13134911020947⟩,⟨false,13148613988015⟩⟩,
        ⟨⟨true,1249304442107⟩,⟨true,1246902512658⟩⟩,
        ⟨⟨false,122739586855⟩,⟨false,123080445007⟩⟩,
        ⟨⟨true,12462435679⟩,⟨true,12417597647⟩⟩, ⟨⟨false,1282713605⟩,⟨false,1288406290⟩⟩,
        ⟨⟨true,135354086⟩,⟨true,134645054⟩⟩, ⟨⟨false,14312900⟩,⟨false,14400317⟩⟩,
        ⟨⟨true,1547724⟩,⟨true,1536881⟩⟩, ⟨⟨false,166311⟩,⟨false,167825⟩⟩,
        ⟨⟨true,18424⟩,⟨true,18031⟩⟩, ⟨⟨false,1876⟩,⟨false,2144⟩⟩, ⟨⟨true,366⟩,⟨true,115⟩⟩], [
        ⟨⟨false,13196538013249⟩,⟨false,13210218901920⟩⟩,
        ⟨⟨true,1255542981544⟩,⟨true,1253137786612⟩⟩,
        ⟨⟨false,123383717519⟩,⟨false,123725467878⟩⟩,
        ⟨⟨true,12530204077⟩,⟨true,12485214816⟩⟩, ⟨⟨false,1289901723⟩,⟨false,1295616601⟩⟩,
        ⟨⟨true,136129042⟩,⟨true,135416963⟩⟩, ⟨⟨false,14396486⟩,⟨false,14484301⟩⟩,
        ⟨⟨true,1556892⟩,⟨true,1545994⟩⟩, ⟨⟨false,167314⟩,⟨false,168825⟩⟩,
        ⟨⟨true,18537⟩,⟨true,18141⟩⟩, ⟨⟨false,1889⟩,⟨false,2158⟩⟩, ⟨⟨true,369⟩,⟨true,115⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13695379739350⟩,⟨false,13709292132709⟩⟩, [
        ⟨⟨false,13633369377488⟩,⟨false,13647304717974⟩⟩,
        ⟨⟨true,1268749132120⟩,⟨true,1266305590184⟩⟩,
        ⟨⟨false,123503664451⟩,⟨false,123847494785⟩⟩,
        ⟨⟨true,12493029512⟩,⟨true,12448017977⟩⟩, ⟨⟨false,1283937204⟩,⟨false,1289639206⟩⟩,
        ⟨⟨true,135404267⟩,⟨true,134694725⟩⟩, ⟨⟨false,14314912⟩,⟨false,14402398⟩⟩,
        ⟨⟨true,1547833⟩,⟨true,1536941⟩⟩, ⟨⟨false,166295⟩,⟨false,167857⟩⟩,
        ⟨⟨true,18456⟩,⟨true,18015⟩⟩, ⟨⟨false,1860⟩,⟨false,2176⟩⟩, ⟨⟨true,398⟩,⟨true,99⟩⟩], [
        ⟨⟨false,13695379739350⟩,⟨false,13709292132709⟩⟩,
        ⟨⟨true,1275002928042⟩,⟨true,1272556127129⟩⟩,
        ⟨⟨false,124148409040⟩,⟨false,124493132496⟩⟩,
        ⟨⟨true,12560822921⟩,⟨true,12515660082⟩⟩, ⟨⟨false,1291126345⟩,⟨false,1296850542⟩⟩,
        ⟨⟨true,136179263⟩,⟨true,135466680⟩⟩, ⟨⟨false,14398499⟩,⟨false,14486383⟩⟩,
        ⟨⟨true,1557001⟩,⟨true,1546055⟩⟩, ⟨⟨false,167298⟩,⟨false,168857⟩⟩,
        ⟨⟨true,18569⟩,⟨true,18125⟩⟩, ⟨⟨false,1873⟩,⟨false,2190⟩⟩, ⟨⟨true,401⟩,⟨true,99⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13996525354510⟩,⟨false,14010532911364⟩⟩, [
        ⟨⟨false,13934423741804⟩,⟨false,13948454572799⟩⟩,
        ⟨⟨true,1276054771873⟩,⟨true,1273590426227⟩⟩,
        ⟨⟨false,123685307755⟩,⟨false,124030139751⟩⟩,
        ⟨⟨true,12497719072⟩,⟨true,12452668928⟩⟩, ⟨⟨false,1284059033⟩,⟨false,1289762434⟩⟩,
        ⟨⟨true,135407586⟩,⟨true,134697961⟩⟩, ⟨⟨false,14314977⟩,⟨false,14402511⟩⟩,
        ⟨⟨true,1547865⟩,⟨true,1536925⟩⟩, ⟨⟨false,166279⟩,⟨false,167889⟩⟩,
        ⟨⟨true,18488⟩,⟨true,17999⟩⟩, ⟨⟨false,1844⟩,⟨false,2208⟩⟩, ⟨⟨true,430⟩,⟨true,83⟩⟩], [
        ⟨⟨false,13996525354510⟩,⟨false,14010532911364⟩⟩,
        ⟨⟨true,1282310902541⟩,⟨true,1279843299477⟩⟩,
        ⟨⟨false,124330113545⟩,⟨false,124675838810⟩⟩,
        ⟨⟨true,12565514125⟩,⟨true,12520312669⟩⟩, ⟨⟨false,1291248218⟩,⟨false,1296973817⟩⟩,
        ⟨⟨true,136182583⟩,⟨true,135469916⟩⟩, ⟨⟨false,14398564⟩,⟨false,14486496⟩⟩,
        ⟨⟨true,1557033⟩,⟨true,1546039⟩⟩, ⟨⟨false,167282⟩,⟨false,168889⟩⟩,
        ⟨⟨true,18601⟩,⟨true,18109⟩⟩, ⟨⟨false,1857⟩,⟨false,2222⟩⟩, ⟨⟨true,433⟩,⟨true,83⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14176733722837⟩,⟨false,14190771554331⟩⟩, [
        ⟨⟨false,14114622457726⟩,⟨false,14128683630543⟩⟩,
        ⟨⟨true,1277756835239⟩,⟨true,1275281846464⟩⟩,
        ⟨⟨false,123704430981⟩,⟨false,124049490281⟩⟩,
        ⟨⟨true,12497961204⟩,⟨true,12452906817⟩⟩, ⟨⟨false,1284062142⟩,⟨false,1289765655⟩⟩,
        ⟨⟨true,135407656⟩,⟨true,134697983⟩⟩, ⟨⟨false,14314961⟩,⟨false,14402543⟩⟩,
        ⟨⟨true,1547897⟩,⟨true,1536909⟩⟩, ⟨⟨false,166263⟩,⟨false,167921⟩⟩,
        ⟨⟨true,18520⟩,⟨true,17983⟩⟩, ⟨⟨false,1828⟩,⟨false,2240⟩⟩, ⟨⟨true,462⟩,⟨true,67⟩⟩], [
        ⟨⟨false,14176733722837⟩,⟨false,14190771554331⟩⟩,
        ⟨⟨true,1284013085917⟩,⟨true,1281534839723⟩⟩,
        ⟨⟨false,124349238348⟩,⟨false,124695190925⟩⟩,
        ⟨⟨true,12565756280⟩,⟨true,12520550579⟩⟩, ⟨⟨false,1291251327⟩,⟨false,1296977038⟩⟩,
        ⟨⟨true,136182653⟩,⟨true,135469938⟩⟩, ⟨⟨false,14398548⟩,⟨false,14486528⟩⟩,
        ⟨⟨true,1557065⟩,⟨true,1546023⟩⟩, ⟨⟨false,167266⟩,⟨false,168921⟩⟩,
        ⟨⟨true,18633⟩,⟨true,18093⟩⟩, ⟨⟨false,1841⟩,⟨false,2254⟩⟩, ⟨⟨true,465⟩,⟨true,67⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14283621466939⟩,⟨false,14297676256096⟩⟩, [
        ⟨⟨false,14221507605288⟩,⟨false,14235585762704⟩⟩,
        ⟨⟨true,1277174049760⟩,⟨true,1274692951339⟩⟩,
        ⟨⟨false,123709559579⟩,⟨false,124054693749⟩⟩,
        ⟨⟨true,12497910454⟩,⟨true,12452854977⟩⟩, ⟨⟨false,1284062663⟩,⟨false,1289766235⟩⟩,
        ⟨⟨true,135407670⟩,⟨true,134697948⟩⟩, ⟨⟨false,14314945⟩,⟨false,14402575⟩⟩,
        ⟨⟨true,1547914⟩,⟨true,1536878⟩⟩, ⟨⟨false,166247⟩,⟨false,167953⟩⟩,
        ⟨⟨true,18537⟩,⟨true,17952⟩⟩, ⟨⟨false,1812⟩,⟨false,2272⟩⟩, ⟨⟨true,479⟩,⟨true,36⟩⟩], [
        ⟨⟨false,14283621466939⟩,⟨false,14297676256096⟩⟩,
        ⟨⟨true,1283430274677⟩,⟨true,1280945919065⟩⟩,
        ⟨⟨false,124354367221⟩,⟨false,124700394667⟩⟩,
        ⟨⟨true,12565705527⟩,⟨true,12520498736⟩⟩, ⟨⟨false,1291251848⟩,⟨false,1296977618⟩⟩,
        ⟨⟨true,136182667⟩,⟨true,135469903⟩⟩, ⟨⟨false,14398532⟩,⟨false,14486560⟩⟩,
        ⟨⟨true,1557082⟩,⟨true,1545992⟩⟩, ⟨⟨false,167250⟩,⟨false,168953⟩⟩,
        ⟨⟨true,18650⟩,⟨true,18062⟩⟩, ⟨⟨false,1825⟩,⟨false,2286⟩⟩, ⟨⟨true,482⟩,⟨true,36⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14346460442795⟩,⟨false,14360535154565⟩⟩, [
        ⟨⟨false,14284332814070⟩,⟨false,14298430964221⟩⟩,
        ⟨⟨true,1275890568079⟩,⟨true,1273405433577⟩⟩,
        ⟨⟨false,123736943125⟩,⟨false,124082231261⟩⟩,
        ⟨⟨true,12497302734⟩,⟨true,12452242181⟩⟩, ⟨⟨false,1284076609⟩,⟨false,1289780370⟩⟩,
        ⟨⟨true,135407364⟩,⟨true,134697590⟩⟩, ⟨⟨false,14314932⟩,⟨false,14402610⟩⟩,
        ⟨⟨true,1547930⟩,⟨true,1536846⟩⟩, ⟨⟨false,166231⟩,⟨false,167985⟩⟩,
        ⟨⟨true,18553⟩,⟨true,17920⟩⟩, ⟨⟨false,1796⟩,⟨false,2304⟩⟩, ⟨⟨true,495⟩,⟨true,4⟩⟩], [
        ⟨⟨false,14346460442795⟩,⟨false,14360535154565⟩⟩,
        ⟨⟨true,1282146487425⟩,⟨true,1279658096539⟩⟩,
        ⟨⟨false,124381757796⟩,⟨false,124727939192⟩⟩,
        ⟨⟨true,12565097642⟩,⟨true,12519885774⟩⟩, ⟨⟨false,1291265797⟩,⟨false,1296991757⟩⟩,
        ⟨⟨true,136182361⟩,⟨true,135469545⟩⟩, ⟨⟨false,14398519⟩,⟨false,14486595⟩⟩,
        ⟨⟨true,1557098⟩,⟨true,1545960⟩⟩, ⟨⟨false,167234⟩,⟨false,168985⟩⟩,
        ⟨⟨true,18666⟩,⟨true,18030⟩⟩, ⟨⟨false,1809⟩,⟨false,2318⟩⟩, ⟨⟨true,498⟩,⟨true,4⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14383080072575⟩,⟨false,14397172361341⟩⟩, [
        ⟨⟨false,14320928970339⟩,⟨false,14335044768616⟩⟩,
        ⟨⟨true,1274591849164⟩,⟨true,1272103931115⟩⟩,
        ⟨⟨false,123783713367⟩,⟨false,124129181088⟩⟩,
        ⟨⟨true,12495593913⟩,⟨true,12450524068⟩⟩, ⟨⟨false,1284139893⟩,⟨false,1289844143⟩⟩,
        ⟨⟨true,135405012⟩,⟨true,134695170⟩⟩, ⟨⟨false,14314999⟩,⟨false,14402725⟩⟩,
        ⟨⟨true,1547946⟩,⟨true,1536814⟩⟩, ⟨⟨false,166215⟩,⟨false,168017⟩⟩,
        ⟨⟨true,18569⟩,⟨true,17888⟩⟩, ⟨⟨false,1780⟩,⟨false,2336⟩⟩, ⟨⟨true,511⟩,⟨false,28⟩⟩], [
        ⟨⟨false,14383080072575⟩,⟨false,14397172361341⟩⟩,
        ⟨⟨true,1280846910935⟩,⟨true,1278355737593⟩⟩,
        ⟨⟨false,124428559807⟩,⟨false,124774920801⟩⟩,
        ⟨⟨true,12563387628⟩,⟨true,12518166467⟩⟩, ⟨⟨false,1291329125⟩,⟨false,1297055576⟩⟩,
        ⟨⟨true,136180007⟩,⟨true,135467123⟩⟩, ⟨⟨false,14398586⟩,⟨false,14486710⟩⟩,
        ⟨⟨true,1557114⟩,⟨true,1545928⟩⟩, ⟨⟨false,167218⟩,⟨false,169017⟩⟩,
        ⟨⟨true,18682⟩,⟨true,17998⟩⟩, ⟨⟨false,1793⟩,⟨false,2350⟩⟩, ⟨⟨true,514⟩,⟨false,28⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14404233583673⟩,⟨false,14418339569132⟩⟩, [
        ⟨⟨false,14342055121224⟩,⟨false,14356184671279⟩⟩,
        ⟨⟨true,1273522292667⟩,⟨true,1271032411906⟩⟩,
        ⟨⟨false,123838256683⟩,⟨false,124183895809⟩⟩,
        ⟨⟨true,12492791997⟩,⟨true,12447709832⟩⟩, ⟨⟨false,1284284850⟩,⟨false,1289989952⟩⟩,
        ⟨⟨true,135397482⟩,⟨true,134687542⟩⟩, ⟨⟨false,14315370⟩,⟨false,14403147⟩⟩,
        ⟨⟨true,1547950⟩,⟨true,1536769⟩⟩, ⟨⟨false,166199⟩,⟨false,168049⟩⟩,
        ⟨⟨true,18585⟩,⟨true,17856⟩⟩, ⟨⟨false,1764⟩,⟨false,2368⟩⟩, ⟨⟨true,527⟩,⟨false,60⟩⟩], [
        ⟨⟨false,14404233583673⟩,⟨false,14418339569132⟩⟩,
        ⟨⟨true,1279775948989⟩,⟨true,1277282813869⟩⟩,
        ⟨⟨false,124483175846⟩,⟨false,124829708284⟩⟩,
        ⟨⟨true,12560581921⟩,⟨true,12515348437⟩⟩, ⟨⟨false,1291474281⟩,⟨false,1297201584⟩⟩,
        ⟨⟨true,136172467⟩,⟨true,135459483⟩⟩, ⟨⟨false,14398958⟩,⟨false,14487133⟩⟩,
        ⟨⟨true,1557118⟩,⟨true,1545883⟩⟩, ⟨⟨false,167202⟩,⟨false,169049⟩⟩,
        ⟨⟨true,18698⟩,⟨true,17966⟩⟩, ⟨⟨false,1777⟩,⟨false,2382⟩⟩, ⟨⟨true,530⟩,⟨false,60⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14416346107300⟩,⟨false,14430462019580⟩⟩, [
        ⟨⟨false,14354141246116⟩,⟨false,14368280758989⟩⟩,
        ⟨⟨true,1272726474325⟩,⟨true,1270235180028⟩⟩,
        ⟨⟨false,123890885313⟩,⟨false,124236673229⟩⟩,
        ⟨⟨true,12489296312⟩,⟨true,12444200581⟩⟩, ⟨⟨false,1284518044⟩,⟨false,1290224317⟩⟩,
        ⟨⟨true,135381880⟩,⟨true,134671800⟩⟩, ⟨⟨false,14316396⟩,⟨false,14404230⟩⟩,
        ⟨⟨true,1547903⟩,⟨true,1536674⟩⟩, ⟨⟨false,166183⟩,⟨false,168081⟩⟩,
        ⟨⟨true,18601⟩,⟨true,17824⟩⟩, ⟨⟨false,1748⟩,⟨false,2400⟩⟩, ⟨⟨true,543⟩,⟨false,92⟩⟩], [
        ⟨⟨false,14416346107300⟩,⟨false,14430462019580⟩⟩,
        ⟨⟨true,1278978377152⟩,⟨true,1276483829104⟩⟩,
        ⟨⟨false,124535921455⟩,⟨false,124882602769⟩⟩,
        ⟨⟨true,12557078397⟩,⟨true,12511831335⟩⟩, ⟨⟨false,1291708001⟩,⟨false,1297436477⟩⟩,
        ⟨⟨true,136156831⟩,⟨true,135443706⟩⟩, ⟨⟨false,14399988⟩,⟨false,14488218⟩⟩,
        ⟨⟨true,1557071⟩,⟨true,1545788⟩⟩, ⟨⟨false,167186⟩,⟨false,169081⟩⟩,
        ⟨⟨true,18714⟩,⟨true,17934⟩⟩, ⟨⟨false,1761⟩,⟨false,2414⟩⟩, ⟨⟨true,546⟩,⟨false,92⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14423221071978⟩,⟨false,14437343832904⟩⟩, [
        ⟨⟨false,14360993508921⟩,⟨false,14375139890447⟩⟩,
        ⟨⟨true,1272170462026⟩,⟨true,1269678154664⟩⟩,
        ⟨⟨false,123936132404⟩,⟨false,124282042047⟩⟩,
        ⟨⟨true,12485603520⟩,⟨true,12440494459⟩⟩, ⟨⟨false,1284820300⟩,⟨false,1290527959⟩⟩,
        ⟨⟨true,135357089⟩,⟨true,134646829⟩⟩, ⟨⟨false,14318414⟩,⟨false,14406310⟩⟩,
        ⟨⟨true,1547758⟩,⟨true,1536480⟩⟩, ⟨⟨false,166172⟩,⟨false,168118⟩⟩,
        ⟨⟨true,18617⟩,⟨true,17792⟩⟩, ⟨⟨false,1732⟩,⟨false,2432⟩⟩, ⟨⟨true,559⟩,⟨false,124⟩⟩], [
        ⟨⟨false,14423221071978⟩,⟨false,14437343832904⟩⟩,
        ⟨⟨true,1278420512000⟩,⟨true,1275924950918⟩⟩,
        ⟨⟨false,124581320203⟩,⟨false,124928123387⟩⟩,
        ⟨⟨true,12553373155⟩,⟨true,12508112741⟩⟩, ⟨⟨false,1292011282⟩,⟨false,1297741148⟩⟩,
        ⟨⟨true,136131956⟩,⟨true,135418652⟩⟩, ⟨⟨false,14402015⟩,⟨false,14490304⟩⟩,
        ⟨⟨true,1556926⟩,⟨true,1545594⟩⟩, ⟨⟨false,167175⟩,⟨false,169118⟩⟩,
        ⟨⟨true,18730⟩,⟨true,17902⟩⟩, ⟨⟨false,1745⟩,⟨false,2446⟩⟩, ⟨⟨true,562⟩,⟨false,124⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14427089103134⟩,⟨false,14441216418115⟩⟩, [
        ⟨⟨false,14364843499101⟩,⟨false,14378994443585⟩⟩,
        ⟨⟨true,1271798866638⟩,⟨true,1269305846951⟩⟩,
        ⟨⟨false,123972072672⟩,⟨false,124318078158⟩⟩,
        ⟨⟨true,12482120270⟩,⟨true,12436999071⟩⟩, ⟨⟨false,1285158583⟩,⟨false,1290867721⟩⟩,
        ⟨⟨true,135324188⟩,⟨true,134613715⟩⟩, ⟨⟨false,14321602⟩,⟨false,14409563⟩⟩,
        ⟨⟨true,1547469⟩,⟨true,1536140⟩⟩, ⟨⟨false,166179⟩,⟨false,168173⟩⟩,
        ⟨⟨true,18633⟩,⟨true,17760⟩⟩, ⟨⟨false,1716⟩,⟨false,2464⟩⟩, ⟨⟨true,575⟩,⟨false,156⟩⟩], [
        ⟨⟨false,14427089103134⟩,⟨false,14441216418115⟩⟩,
        ⟨⟨true,1278047168057⟩,⟨true,1275550894181⟩⟩,
        ⟨⟨false,124617430292⟩,⟨false,124964329501⟩⟩,
        ⟨⟨true,12549873380⟩,⟨true,12504600795⟩⟩, ⟨⟨false,1292351177⟩,⟨false,1298082525⟩⟩,
        ⟨⟨true,136098898⟩,⟨true,135385378⟩⟩, ⟨⟨false,14405218⟩,⟨false,14493573⟩⟩,
        ⟨⟨true,1556635⟩,⟨true,1545252⟩⟩, ⟨⟨false,167182⟩,⟨false,169173⟩⟩,
        ⟨⟨true,18746⟩,⟨true,17870⟩⟩, ⟨⟨false,1729⟩,⟨false,2478⟩⟩, ⟨⟨true,578⟩,⟨false,156⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14429246316545⟩,⟨false,14443376572049⟩⟩, [
        ⟨⟨false,14366987191038⟩,⟨false,14381141078185⟩⟩,
        ⟨⟨true,1271558833560⟩,⟨true,1269065323815⟩⟩,
        ⟨⟨false,123998991453⟩,⟨false,124345070263⟩⟩,
        ⟨⟨true,12479096761⟩,⟨true,12433965133⟩⟩, ⟨⟨false,1285498700⟩,⟨false,1291209292⟩⟩,
        ⟨⟨true,135285887⟩,⟨true,134575179⟩⟩, ⟨⟨false,14325901⟩,⟨false,14413936⟩⟩,
        ⟨⟨true,1547004⟩,⟨true,1535624⟩⟩, ⟨⟨false,166210⟩,⟨false,168252⟩⟩,
        ⟨⟨true,18649⟩,⟨true,17728⟩⟩, ⟨⟨false,1700⟩,⟨false,2496⟩⟩, ⟨⟨true,591⟩,⟨false,188⟩⟩], [
        ⟨⟨false,14429246316545⟩,⟨false,14443376572049⟩⟩,
        ⟨⟨true,1277805616210⟩,⟨true,1275308851470⟩⟩,
        ⟨⟨false,124644519931⟩,⟨false,124991492678⟩⟩,
        ⟨⟨true,12546830621⟩,⟨true,12501547569⟩⟩, ⟨⟨false,1292693465⟩,⟨false,1298426274⟩⟩,
        ⟨⟨true,136060349⟩,⟨true,135346597⟩⟩, ⟨⟨false,14409545⟩,⟨false,14497976⟩⟩,
        ⟨⟨true,1556167⟩,⟨true,1544733⟩⟩, ⟨⟨false,167213⟩,⟨false,169254⟩⟩,
        ⟨⟨true,18762⟩,⟨true,17838⟩⟩, ⟨⟨false,1713⟩,⟨false,2510⟩⟩, ⟨⟨true,594⟩,⟨false,188⟩⟩,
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
        (hz : (⟨⟨true,235609634523⟩,⟨true,225792566418⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,235609634523⟩,⟨true,225792566418⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z44B0
