import Discharge.CalEarly.P3Z54D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z54B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z54D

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

private def midA : Iv := ⟨⟨false,22556501028673⟩,⟨false,22558537997124⟩⟩
private def halfA : Iv := ⟨⟨false,4011113610630⟩,⟨false,4011176675357⟩⟩
private def midB : Iv := ⟨⟨false,30669834933860⟩,⟨false,30670884950448⟩⟩
private def halfB : Iv := ⟨⟨false,4101170277968⟩,⟨false,4102220294556⟩⟩
private def midDiff : Iv := ⟨⟨true,8113333905189⟩,⟨true,8112346953322⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137387814095⟩,⟨true,4137335324665⟩⟩,
    ⟨⟨false,131989868220⟩,⟨false,131990787001⟩⟩, ⟨⟨false,1174026057⟩,⟨false,1174116819⟩⟩,
    ⟨⟨true,13620215⟩,⟨true,13620096⟩⟩, ⟨⟨true,1042356⟩,⟨true,1042264⟩⟩,
    ⟨⟨false,10940⟩,⟨false,10944⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137335228156⟩,⟨false,4137387946500⟩⟩,
    ⟨⟨false,130342495502⟩,⟨false,130378475906⟩⟩, ⟨⟨false,1428447298⟩,⟨false,1429112728⟩⟩,
    ⟨⟨true,11919984⟩,⟨true,11907777⟩⟩, ⟨⟨true,1256285⟩,⟨true,1255055⟩⟩,
    ⟨⟨false,4948⟩,⟨false,4969⟩⟩, ⟨⟨false,1886⟩,⟨false,1894⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1807011013645⟩,⟨false,1807603641468⟩⟩, [
        ⟨⟨false,1795668414392⟩,⟨false,1796266407119⟩⟩,
        ⟨⟨true,201444023503⟩,⟨true,201284320790⟩⟩,
        ⟨⟨false,22593865499⟩,⟨false,22622424398⟩⟩, ⟨⟨true,2544017751⟩,⟨true,2539586417⟩⟩,
        ⟨⟨false,285838985⟩,⟨false,286478198⟩⟩, ⟨⟨true,32303302⟩,⟨true,32215071⟩⟩,
        ⟨⟨false,3635522⟩,⟨false,3647374⟩⟩, ⟨⟨true,412378⟩,⟨true,410796⟩⟩,
        ⟨⟨false,46465⟩,⟨false,46697⟩⟩, ⟨⟨true,5314⟩,⟨true,5242⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1807011013645⟩,⟨false,1807603641468⟩⟩,
        ⟨⟨true,202718970369⟩,⟨true,202559257169⟩⟩,
        ⟨⟨false,22737365025⟩,⟨false,22765995625⟩⟩, ⟨⟨true,2560206990⟩,⟨true,2555759458⟩⟩,
        ⟨⟨false,287664160⟩,⟨false,288306136⟩⟩, ⟨⟨true,32509968⟩,⟨true,32421313⟩⟩,
        ⟨⟨false,3658857⟩,⟨false,3670768⟩⟩, ⟨⟨true,415029⟩,⟨true,413438⟩⟩,
        ⟨⟨false,46764⟩,⟨false,46999⟩⟩, ⟨⟨true,5346⟩,⟨true,5274⟩⟩,
        ⟨⟨false,577⟩,⟨false,628⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3124745460493⟩,⟨false,3125720270169⟩⟩, [
        ⟨⟨false,3107126790020⟩,⟨false,3108110878409⟩⟩,
        ⟨⟨true,329517174834⟩,⟨true,329252176134⟩⟩,
        ⟨⟨false,35103426651⟩,⟨false,35149056002⟩⟩, ⟨⟨true,3771464860⟩,⟨true,3764681550⟩⟩,
        ⟨⟨false,406030617⟩,⟨false,406968974⟩⟩, ⟨⟨true,44152159⟩,⟨true,44027618⟩⟩,
        ⟨⟨false,4798466⟩,⟨false,4814623⟩⟩, ⟨⟨true,527579⟩,⟨true,525470⟩⟩,
        ⟨⟨false,57775⟩,⟨false,58104⟩⟩, ⟨⟨true,6465⟩,⟨true,6338⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3124745460493⟩,⟨false,3125720270169⟩⟩,
        ⟨⟨true,331406717502⟩,⟨true,331141749841⟩⟩,
        ⟨⟨false,35307227494⟩,⟨false,35352958792⟩⟩, ⟨⟨true,3793587048⟩,⟨true,3786781116⟩⟩,
        ⟨⟨false,408439271⟩,⟨false,409381372⟩⟩, ⟨⟨true,44416499⟩,⟨true,44291404⟩⟩,
        ⟨⟨false,4827488⟩,⟨false,4843718⟩⟩, ⟨⟨true,530793⟩,⟨true,528672⟩⟩,
        ⟨⟨false,58129⟩,⟨false,58461⟩⟩, ⟨⟨true,6503⟩,⟨true,6376⟩⟩,
        ⟨⟨false,666⟩,⟨false,765⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4077728173688⟩,⟨false,4078943273851⟩⟩, [
        ⟨⟨false,4056821200731⟩,⟨false,4058048255006⟩⟩,
        ⟨⟨true,408400879244⟩,⟨true,408066775595⟩⟩,
        ⟨⟨false,41660923013⟩,⟨false,41716492758⟩⟩, ⟨⟨true,4319622962⟩,⟨true,4311650926⟩⟩,
        ⟨⟨false,451767166⟩,⟨false,452835859⟩⟩, ⟨⟨true,47999466⟩,⟨true,47861308⟩⟩,
        ⟨⟨false,5120560⟩,⟨false,5138122⟩⟩, ⟨⟨true,554858⟩,⟨true,552584⟩⟩,
        ⟨⟨false,60042⟩,⟨false,60429⟩⟩, ⟨⟨true,6685⟩,⟨true,6507⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4077728173688⟩,⟨false,4078943273851⟩⟩,
        ⟨⟨true,410564663118⟩,⟨true,410230632833⟩⟩,
        ⟨⟨false,41887659097⟩,⟨false,41943342783⟩⟩, ⟨⟨true,4343669969⟩,⟨true,4335672972⟩⟩,
        ⟨⟨false,454337349⟩,⟨false,455410101⟩⟩, ⟨⟨true,48277443⟩,⟨true,48138696⟩⟩,
        ⟨⟨false,5150728⟩,⟨false,5168370⟩⟩, ⟨⟨true,558168⟩,⟨true,555881⟩⟩,
        ⟨⟨false,60403⟩,⟨false,60795⟩⟩, ⟨⟨true,6723⟩,⟨true,6545⟩⟩,
        ⟨⟨false,658⟩,⟨false,806⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4761218182104⟩,⟨false,4762579760150⟩⟩, [
        ⟨⟨false,4738709002651⟩,⟨false,4740084246815⟩⟩,
        ⟨⟨true,455041381371⟩,⟨true,454662001623⟩⟩,
        ⟨⟨false,44857013857⟩,⟨false,44918183099⟩⟩, ⟨⟨true,4540232801⟩,⟨true,4531697764⟩⟩,
        ⟨⟨false,466972359⟩,⟨false,468092645⟩⟩, ⟨⟨true,49058369⟩,⟨true,48915698⟩⟩,
        ⟨⟨false,5193913⟩,⟨false,5211885⟩⟩, ⟨⟨true,560032⟩,⟨true,557684⟩⟩,
        ⟨⟨false,60377⟩,⟨false,60815⟩⟩, ⟨⟨true,6734⟩,⟨true,6508⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4761218182104⟩,⟨false,4762579760150⟩⟩,
        ⟨⟨true,457315447327⟩,⟨true,456936169355⟩⟩,
        ⟨⟨false,45091372424⟩,⟨false,45152660017⟩⟩, ⟨⟨true,4564809152⟩,⟨true,4556248395⟩⟩,
        ⟨⟨false,469579323⟩,⟨false,470703759⟩⟩, ⟨⟨true,49338922⟩,⟨true,49195655⟩⟩,
        ⟨⟨false,5224261⟩,⟨false,5242316⟩⟩, ⟨⟨true,563355⟩,⟨true,560994⟩⟩,
        ⟨⟨false,60739⟩,⟨false,61182⟩⟩, ⟨⟨true,6772⟩,⟨true,6546⟩⟩,
        ⟨⟨false,642⟩,⟨false,838⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5247367119414⟩,⟨false,5248814511812⟩⟩, [
        ⟨⟨false,5224154297927⟩,⟨false,5225616368310⟩⟩,
        ⟨⟨true,481094282466⟩,⟨true,480685217946⟩⟩,
        ⟨⟨false,46260740243⟩,⟨false,46324916857⟩⟩, ⟨⟨true,4616653268⟩,⟨true,4607875636⟩⟩,
        ⟨⟨false,471130576⟩,⟨false,472268635⟩⟩, ⟨⟨true,49287869⟩,⟨true,49143934⟩⟩,
        ⟨⟨false,5206495⟩,⟨false,5224581⟩⟩, ⟨⟨true,560760⟩,⟨true,558358⟩⟩,
        ⟨⟨false,60392⟩,⟨false,60878⟩⟩, ⟨⟨true,6766⟩,⟨true,6492⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5247367119414⟩,⟨false,5248814511812⟩⟩,
        ⟨⟨true,483406519248⟩,⟨true,482997571198⟩⟩,
        ⟨⟨false,46497183202⟩,⟨false,46561479642⟩⟩, ⟨⟨true,4641344248⟩,⟨true,4632540684⟩⟩,
        ⟨⟨false,473743853⟩,⟨false,474886082⟩⟩, ⟨⟨true,49568775⟩,⟨true,49424241⟩⟩,
        ⟨⟨false,5236860⟩,⟨false,5255031⟩⟩, ⟨⟨true,564085⟩,⟨true,561669⟩⟩,
        ⟨⟨false,60754⟩,⟨false,61245⟩⟩, ⟨⟨true,6804⟩,⟨true,6530⟩⟩,
        ⟨⟨false,626⟩,⟨false,870⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5590290055591⟩,⟨false,5591785037297⟩⟩, [
        ⟨⟨false,5566815295206⟩,⟨false,5568325490233⟩⟩,
        ⟨⟨true,494413338801⟩,⟨true,493984735164⟩⟩,
        ⟨⟨false,46783125315⟩,⟨false,46848798858⟩⟩, ⟨⟨true,4637495968⟩,⟨true,4628628459⟩⟩,
        ⟨⟨false,471963855⟩,⟨false,473106826⟩⟩, ⟨⟨true,49321928⟩,⟨true,49177710⟩⟩,
        ⟨⟨false,5207856⟩,⟨false,5225999⟩⟩, ⟨⟨true,560842⟩,⟨true,558390⟩⟩,
        ⟨⟨false,60376⟩,⟨false,60910⟩⟩, ⟨⟨true,6798⟩,⟨true,6476⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5590290055591⟩,⟨false,5591785037297⟩⟩,
        ⟨⟨true,496735975852⟩,⟨true,496307494359⟩⟩,
        ⟨⟨false,47019986104⟩,⟨false,47085779894⟩⟩, ⟨⟨true,4662203935⟩,⟨true,4653310452⟩⟩,
        ⟨⟨false,474577825⟩,⟨false,475724969⟩⟩, ⟨⟨true,49602865⟩,⟨true,49458047⟩⟩,
        ⟨⟨false,5238221⟩,⟨false,5256449⟩⟩, ⟨⟨true,564167⟩,⟨true,561701⟩⟩,
        ⟨⟨false,60738⟩,⟨false,61277⟩⟩, ⟨⟨true,6836⟩,⟨true,6514⟩⟩,
        ⟨⟨false,610⟩,⟨false,902⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5830180941364⟩,⟨false,5831700171048⟩⟩, [
        ⟨⟨false,5806634924381⟩,⟨false,5808169599710⟩⟩,
        ⟨⟨true,500169932488⟩,⟨true,499728373724⟩⟩,
        ⟨⟨false,46925060838⟩,⟨false,46991377956⟩⟩, ⟨⟨true,4641127536⟩,⟨true,4632234979⟩⟩,
        ⟨⟨false,472057716⟩,⟨false,473201607⟩⟩, ⟨⟨true,49324472⟩,⟨true,49180184⟩⟩,
        ⟨⟨false,5207899⟩,⟨false,5226091⟩⟩, ⟨⟨true,560874⟩,⟨true,558374⟩⟩,
        ⟨⟨false,60360⟩,⟨false,60942⟩⟩, ⟨⟨true,6830⟩,⟨true,6460⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5830180941364⟩,⟨false,5831700171048⟩⟩,
        ⟨⟨true,502494378730⟩,⟨true,502052943387⟩⟩,
        ⟨⟨false,47161968748⟩,⟨false,47228406206⟩⟩, ⟨⟨true,4665836758⟩,⟨true,4656918225⟩⟩,
        ⟨⟨false,474671719⟩,⟨false,475819788⟩⟩, ⟨⟨true,49605409⟩,⟨true,49460521⟩⟩,
        ⟨⟨false,5238264⟩,⟨false,5256541⟩⟩, ⟨⟨true,564199⟩,⟨true,561685⟩⟩,
        ⟨⟨false,60722⟩,⟨false,61309⟩⟩, ⟨⟨true,6868⟩,⟨true,6498⟩⟩,
        ⟨⟨false,594⟩,⟨false,934⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5996606867844⟩,⟨false,5998136653891⟩⟩, [
        ⟨⟨false,5973052476949⟩,⟨false,5974597763325⟩⟩,
        ⟨⟨true,501679611001⟩,⟨true,501229373396⟩⟩,
        ⟨⟨false,46941662560⟩,⟨false,47008161232⟩⟩, ⟨⟨true,4641334127⟩,⟨true,4632438221⟩⟩,
        ⟨⟨false,472060333⟩,⟨false,473204321⟩⟩, ⟨⟨true,49324535⟩,⟨true,49180199⟩⟩,
        ⟨⟨false,5207883⟩,⟨false,5226123⟩⟩, ⟨⟨true,560906⟩,⟨true,558358⟩⟩,
        ⟨⟨false,60344⟩,⟨false,60974⟩⟩, ⟨⟨true,6862⟩,⟨true,6444⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5996606867844⟩,⟨false,5998136653891⟩⟩,
        ⟨⟨true,504004159706⟩,⟨true,503554045517⟩⟩,
        ⟨⟨false,47178571801⟩,⟨false,47245190818⟩⟩, ⟨⟨true,4666043367⟩,⟨true,4657121485⟩⟩,
        ⟨⟨false,474674336⟩,⟨false,475822502⟩⟩, ⟨⟨true,49605472⟩,⟨true,49460536⟩⟩,
        ⟨⟨false,5238248⟩,⟨false,5256573⟩⟩, ⟨⟨true,564231⟩,⟨true,561669⟩⟩,
        ⟨⟨false,60706⟩,⟨false,61341⟩⟩, ⟨⟨true,6900⟩,⟨true,6482⟩⟩,
        ⟨⟨false,578⟩,⟨false,966⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6111108098079⟩,⟨false,6112645105136⟩⟩, [
        ⟨⟨false,6087550597585⟩,⟨false,6089103132455⟩⟩,
        ⟨⟨true,501001016830⟩,⟨true,500544879588⟩⟩,
        ⟨⟨false,46947814460⟩,⟨false,47014392459⟩⟩, ⟨⟨true,4641271233⟩,⟨true,4632374124⟩⟩,
        ⟨⟨false,472061003⟩,⟨false,473205052⟩⟩, ⟨⟨true,49324548⟩,⟨true,49180164⟩⟩,
        ⟨⟨false,5207867⟩,⟨false,5226155⟩⟩, ⟨⟨true,560923⟩,⟨true,558327⟩⟩,
        ⟨⟨false,60328⟩,⟨false,61006⟩⟩, ⟨⟨true,6879⟩,⟨true,6413⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6111108098079⟩,⟨false,6112645105136⟩⟩,
        ⟨⟨true,503325533649⟩,⟨true,502869520100⟩⟩,
        ⟨⟨false,47184724050⟩,⟨false,47251422395⟩⟩, ⟨⟨true,4665980468⟩,⟨true,4657057381⟩⟩,
        ⟨⟨false,474675006⟩,⟨false,475823234⟩⟩, ⟨⟨true,49605485⟩,⟨true,49460501⟩⟩,
        ⟨⟨false,5238232⟩,⟨false,5256605⟩⟩, ⟨⟨true,564248⟩,⟨true,561638⟩⟩,
        ⟨⟨false,60690⟩,⟨false,61373⟩⟩, ⟨⟨true,6917⟩,⟨true,6451⟩⟩,
        ⟨⟨false,562⟩,⟨false,998⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6189231320674⟩,⟨false,6190776536831⟩⟩, [
        ⟨⟨false,6165655794625⟩,⟨false,6167216616204⟩⟩,
        ⟨⟨true,499361478707⟩,⟨true,498901266304⟩⟩,
        ⟨⟨false,46983701977⟩,⟨false,47050442331⟩⟩, ⟨⟨true,4640455537⟩,⟨true,4631552753⟩⟩,
        ⟨⟨false,472080153⟩,⟨false,473224410⟩⟩, ⟨⟨true,49324107⟩,⟨true,49179672⟩⟩,
        ⟨⟨false,5207857⟩,⟨false,5226193⟩⟩, ⟨⟨true,560939⟩,⟨true,558295⟩⟩,
        ⟨⟨false,60312⟩,⟨false,61038⟩⟩, ⟨⟨true,6895⟩,⟨true,6381⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6189231320674⟩,⟨false,6190776536831⟩⟩,
        ⟨⟨true,501685585680⟩,⟨true,501225498013⟩⟩,
        ⟨⟨false,47220621198⟩,⟨false,47287481891⟩⟩, ⟨⟨true,4665164539⟩,⟨true,4656235778⟩⟩,
        ⟨⟨false,474694161⟩,⟨false,475842596⟩⟩, ⟨⟨true,49605044⟩,⟨true,49460009⟩⟩,
        ⟨⟨false,5238222⟩,⟨false,5256643⟩⟩, ⟨⟨true,564264⟩,⟨true,561606⟩⟩,
        ⟨⟨false,60674⟩,⟨false,61405⟩⟩, ⟨⟨true,6933⟩,⟨true,6419⟩⟩,
        ⟨⟨false,546⟩,⟨false,1030⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6242092896815⟩,⟨false,6243645904904⟩⟩, [
        ⟨⟨false,6218482299191⟩,⟨false,6220051003040⟩⟩,
        ⟨⟨true,497453270282⟩,⟨true,496990205620⟩⟩,
        ⟨⟨false,47053632732⟩,⟨false,47120568126⟩⟩, ⟨⟨true,4637856554⟩,⟨true,4628943137⟩⟩,
        ⟨⟨false,472178024⟩,⟨false,473322862⟩⟩, ⟨⟨true,49320399⟩,⟨true,49175888⟩⟩,
        ⟨⟨false,5207978⟩,⟨false,5226362⟩⟩, ⟨⟨true,560955⟩,⟨true,558263⟩⟩,
        ⟨⟨false,60296⟩,⟨false,61070⟩⟩, ⟨⟨true,6911⟩,⟨true,6349⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6242092896815⟩,⟨false,6243645904904⟩⟩,
        ⟨⟨true,499776073810⟩,⟨true,499313135544⟩⟩,
        ⟨⟨false,47290601056⟩,⟨false,47357656775⟩⟩, ⟨⟨true,4662563685⟩,⟨true,4653624287⟩⟩,
        ⟨⟨false,474792104⟩,⟨false,475941123⟩⟩, ⟨⟨true,49601331⟩,⟨true,49456224⟩⟩,
        ⟨⟨false,5238343⟩,⟨false,5256812⟩⟩, ⟨⟨true,564280⟩,⟨true,561574⟩⟩,
        ⟨⟨false,60658⟩,⟨false,61437⟩⟩, ⟨⟨true,6949⟩,⟨true,6387⟩⟩,
        ⟨⟨false,530⟩,⟨false,1062⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6277565252226⟩,⟨false,6279125001345⟩⟩, [
        ⟨⟨false,6253907547343⟩,⟨false,6255483075632⟩⟩,
        ⟨⟨true,495635305807⟩,⟨true,495170222024⟩⟩,
        ⟨⟨false,47147602720⟩,⟨false,47214731822⟩⟩, ⟨⟨true,4632964249⟩,⟨true,4624036368⟩⟩,
        ⟨⟨false,472434503⟩,⟨false,473580370⟩⟩, ⟨⟨true,49306881⟩,⟨true,49162259⟩⟩,
        ⟨⟨false,5208675⟩,⟨false,5227110⟩⟩, ⟨⟨true,560940⟩,⟨true,558200⟩⟩,
        ⟨⟨false,60280⟩,⟨false,61102⟩⟩, ⟨⟨true,6927⟩,⟨true,6317⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6277565252226⟩,⟨false,6279125001345⟩⟩,
        ⟨⟨true,497955656915⟩,⟨true,497490701441⟩⟩,
        ⟨⟨false,47384699632⟩,⟨false,47451949060⟩⟩, ⟨⟨true,4657664592⟩,⟨true,4648710723⟩⟩,
        ⟨⟨false,475048946⟩,⟨false,476198995⟩⟩, ⟨⟨true,49587795⟩,⟨true,49442574⟩⟩,
        ⟨⟨false,5239040⟩,⟨false,5257561⟩⟩, ⟨⟨true,564265⟩,⟨true,561511⟩⟩,
        ⟨⟨false,60642⟩,⟨false,61469⟩⟩, ⟨⟨true,6965⟩,⟨true,6355⟩⟩,
        ⟨⟨false,514⟩,⟨false,1094⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6301171660063⟩,⟨false,6302736909006⟩⟩, [
        ⟨⟨false,6277461388237⟩,⟨false,6279042484541⟩⟩,
        ⟨⟨true,494067111180⟩,⟨true,493600585808⟩⟩,
        ⟨⟨false,47252461930⟩,⟨false,47319766003⟩⟩, ⟨⟨true,4625922236⟩,⟨true,4616977565⟩⟩,
        ⟨⟨false,472909441⟩,⟨false,474056803⟩⟩, ⟨⟨true,49274734⟩,⟨true,49129945⟩⟩,
        ⟨⟨false,5210840⟩,⟨false,5229333⟩⟩, ⟨⟨true,560815⟩,⟨true,558025⟩⟩,
        ⟨⟨false,60266⟩,⟨false,61136⟩⟩, ⟨⟨true,6943⟩,⟨true,6285⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6301171660063⟩,⟨false,6302736909006⟩⟩,
        ⟨⟨true,496383932152⟩,⟨true,495917536890⟩⟩,
        ⟨⟨false,47489796938⟩,⟨false,47557221376⟩⟩, ⟨⟨true,4650606453⟩,⟨true,4641635780⟩⟩,
        ⟨⟨false,475524981⟩,⟨false,476676528⟩⟩, ⟨⟨true,49555574⟩,⟨true,49410187⟩⟩,
        ⟨⟨false,5241208⟩,⟨false,5259788⟩⟩, ⟨⟨true,564138⟩,⟨true,561336⟩⟩,
        ⟨⟨false,60628⟩,⟨false,61503⟩⟩, ⟨⟨true,6981⟩,⟨true,6323⟩⟩,
        ⟨⟨false,498⟩,⟨false,1126⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6316751383492⟩,⟨false,6318320936085⟩⟩, [
        ⟨⟨false,6292988730450⟩,⟨false,6294574181649⟩⟩,
        ⟨⟨true,492795366493⟩,⟨true,492327796519⟩⟩,
        ⟨⟨false,47356920204⟩,⟨false,47424373826⟩⟩, ⟨⟨true,4617317390⟩,⟨true,4608355270⟩⟩,
        ⟨⟨false,473620309⟩,⟨false,474769546⟩⟩, ⟨⟨true,49215860⟩,⟨true,49070838⟩⟩,
        ⟨⟨false,5215709⟩,⟨false,5234269⟩⟩, ⟨⟨true,560429⟩,⟨true,557590⟩⟩,
        ⟨⟨false,60276⟩,⟨false,61194⟩⟩, ⟨⟨true,6959⟩,⟨true,6253⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6316751383492⟩,⟨false,6318320936085⟩⟩,
        ⟨⟨true,495107872466⟩,⟨true,494640434270⟩⟩,
        ⟨⟨false,47594611685⟩,⟨false,47662185756⟩⟩, ⟨⟨true,4641972070⟩,⟨true,4632983932⟩⟩,
        ⟨⟨false,476238304⟩,⟨false,477391729⟩⟩, ⟨⟨true,49496495⟩,⟨true,49350876⟩⟩,
        ⟨⟨false,5246095⟩,⟨false,5264742⟩⟩, ⟨⟨true,563752⟩,⟨true,560900⟩⟩,
        ⟨⟨false,60638⟩,⟨false,61562⟩⟩, ⟨⟨true,6997⟩,⟨true,6291⟩⟩,
        ⟨⟨false,482⟩,⟨false,1158⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6326948550677⟩,⟨false,6328521364308⟩⟩, [
        ⟨⟨false,6303137603518⟩,⟨false,6304726351693⟩⟩,
        ⟨⟨true,491807978092⟩,⟨true,491339637651⟩⟩,
        ⟨⟨false,47453180119⟩,⟨false,47520756985⟩⟩, ⟨⟨true,4607913707⟩,⟨true,4598934738⟩⟩,
        ⟨⟨false,474540855⟩,⟨false,475692212⟩⟩, ⟨⟨true,49125583⟩,⟨true,48980264⟩⟩,
        ⟨⟨false,5224562⟩,⟨false,5243198⟩⟩, ⟨⟨true,559579⟩,⟨true,556689⟩⟩,
        ⟨⟨false,60338⟩,⟨false,61304⟩⟩, ⟨⟨true,6975⟩,⟨true,6221⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6326948550677⟩,⟨false,6328521364308⟩⟩,
        ⟨⟨true,494115766086⟩,⟨true,493647558632⟩⟩,
        ⟨⟨false,47691333449⟩,⟨false,47759030899⟩⟩, ⟨⟨true,4632523083⟩,⟨true,4623518058⟩⟩,
        ⟨⟨false,477163304⟩,⟨false,478318856⟩⟩, ⟨⟨true,49405778⟩,⟨true,49259862⟩⟩,
        ⟨⟨false,5254991⟩,⟨false,5273716⟩⟩, ⟨⟨true,562898⟩,⟨true,559995⟩⟩,
        ⟨⟨false,60700⟩,⟨false,61673⟩⟩, ⟨⟨true,7013⟩,⟨true,6259⟩⟩,
        ⟨⟨false,466⟩,⟨false,1190⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6333567503610⟩,⟨false,6335142724380⟩⟩, [
        ⟨⟨false,6309714524161⟩,⟨false,6311305703035⟩⟩,
        ⟨⟨true,491066499191⟩,⟨true,490597592988⟩⟩,
        ⟨⟨false,47536902794⟩,⟨false,47604578481⟩⟩, ⟨⟨true,4598445783⟩,⟨true,4589451388⟩⟩,
        ⟨⟨false,475613203⟩,⟨false,476766812⟩⟩, ⟨⟨true,49003955⟩,⟨true,48858290⟩⟩,
        ⟨⟨false,5238361⟩,⟨false,5257085⟩⟩, ⟨⟨true,558030⟩,⟨true,555087⟩⟩,
        ⟨⟨false,60493⟩,⟨false,61508⟩⟩, ⟨⟨true,6979⟩,⟨true,6176⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6333567503610⟩,⟨false,6335142724380⟩⟩,
        ⟨⟨true,493369533769⟩,⟨true,492900761238⟩⟩,
        ⟨⟨false,47775594506⟩,⟨false,47843390953⟩⟩, ⟨⟨true,4622994085⟩,⟨true,4613973589⟩⟩,
        ⟨⟨false,478242591⟩,⟨false,479400402⟩⟩, ⟨⟨true,49283361⟩,⟨true,49137100⟩⟩,
        ⟨⟨false,5268876⟩,⟨false,5287691⟩⟩, ⟨⟨true,561341⟩,⟨true,558384⟩⟩,
        ⟨⟨false,60856⟩,⟨false,61877⟩⟩, ⟨⟨true,7016⟩,⟨true,6214⟩⟩,
        ⟨⟨false,450⟩,⟨false,1222⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5369066121856⟩,⟨false,5375533956246⟩⟩, [
        ⟨⟨false,5336221580058⟩,⟨false,5342693907334⟩⟩,
        ⟨⟨true,591486099971⟩,⟨true,590322886284⟩⟩,
        ⟨⟨false,65392839585⟩,⟨false,65571927161⟩⟩, ⟨⟨true,7279050175⟩,⟨true,7253535525⟩⟩,
        ⟨⟨false,805641016⟩,⟨false,809111172⟩⟩, ⟨⟨true,90055660⟩,⟨true,89597962⟩⟩,
        ⟨⟨false,9977244⟩,⟨false,10036340⟩⟩, ⟨⟨true,1119950⟩,⟨true,1112410⟩⟩,
        ⟨⟨false,124168⟩,⟨false,125145⟩⟩, ⟨⟨true,14016⟩,⟨true,13858⟩⟩,
        ⟨⟨false,1527⟩,⟨false,1592⟩⟩, ⟨⟨true,203⟩,⟨true,147⟩⟩], [
        ⟨⟨false,5369066121856⟩,⟨false,5375533956246⟩⟩,
        ⟨⟨true,595131659767⟩,⟨true,593966112853⟩⟩,
        ⟨⟨false,65797491368⟩,⟨false,65977156870⟩⟩, ⟨⟨true,7324153394⟩,⟨true,7298538530⟩⟩,
        ⟨⟨false,810652402⟩,⟨false,814137781⟩⟩, ⟨⟨true,90616575⟩,⟨true,90156718⟩⟩,
        ⟨⟨false,10039623⟩,⟨false,10099014⟩⟩, ⟨⟨true,1126959⟩,⟨true,1119384⟩⟩,
        ⟨⟨false,124949⟩,⟨false,125930⟩⟩, ⟨⟨true,14104⟩,⟨true,13947⟩⟩,
        ⟨⟨false,1537⟩,⟨false,1602⟩⟩, ⟨⟨true,204⟩,⟨true,149⟩⟩, ⟨⟨true,7⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8761827908683⟩,⟨false,8771879244375⟩⟩, [
        ⟨⟨false,8713203661215⟩,⟨false,8723265634934⟩⟩,
        ⟨⟨true,917631349729⟩,⟨true,915853488056⟩⟩,
        ⟨⟨false,96829304235⟩,⟨false,97094121932⟩⟩, ⟨⟨true,10331136153⟩,⟨true,10294734027⟩⟩,
        ⟨⟨false,1100363944⟩,⟨false,1105144755⟩⟩, ⟨⟨true,118818841⟩,⟨true,118208664⟩⟩,
        ⟨⟨false,12759343⟩,⟨false,12835792⟩⟩, ⟨⟨true,1392883⟩,⟨true,1383374⟩⟩,
        ⟨⟨false,150587⟩,⟨false,151812⟩⟩, ⟨⟨true,16646⟩,⟨true,16418⟩⟩,
        ⟨⟨false,1753⟩,⟨false,1873⟩⟩, ⟨⟨true,254⟩,⟨true,145⟩⟩], [
        ⟨⟨false,8761827908683⟩,⟨false,8771879244375⟩⟩,
        ⟨⟨true,922804172681⟩,⟨true,921023272571⟩⟩,
        ⟨⟨false,97381896093⟩,⟨false,97647488040⟩⟩, ⟨⟨true,10390632694⟩,⟨true,10354098674⟩⟩,
        ⟨⟨false,1106771869⟩,⟨false,1111572238⟩⟩, ⟨⟨true,119516325⟩,⟨true,118903445⟩⟩,
        ⟨⟨false,12834993⟩,⟨false,12911803⟩⟩, ⟨⟨true,1401196⟩,⟨true,1391644⟩⟩,
        ⟨⟨false,151496⟩,⟨false,152724⟩⟩, ⟨⟨true,16747⟩,⟨true,16518⟩⟩,
        ⟨⟨false,1764⟩,⟨false,1884⟩⟩, ⟨⟨true,255⟩,⟨true,147⟩⟩, ⟨⟨true,23⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10887191728183⟩,⟨false,10899172602695⟩⟩, [
        ⟨⟨false,10831388995015⟩,⟨false,10843385397803⟩⟩,
        ⟨⟨true,1091820166811⟩,⟨true,1089723793639⟩⟩,
        ⟨⟨false,111137100597⟩,⟨false,111441537449⟩⟩,
        ⟨⟨true,11515822734⟩,⟨true,11475024029⟩⟩, ⟨⟨false,1197964729⟩,⟨false,1203204283⟩⟩,
        ⟨⟨true,126954842⟩,⟨true,126298566⟩⟩, ⟨⟨false,13431430⟩,⟨false,13512421⟩⟩,
        ⟨⟨true,1449296⟩,⟨true,1439320⟩⟩, ⟨⟨false,155234⟩,⟨false,156545⟩⟩,
        ⟨⟨true,17065⟩,⟨true,16785⟩⟩, ⟨⟨false,1760⟩,⟨false,1930⟩⟩, ⟨⟨true,286⟩,⟨true,129⟩⟩], [
        ⟨⟨false,10887191728183⟩,⟨false,10899172602695⟩⟩,
        ⟨⟨true,1097585329446⟩,⟨true,1095485755607⟩⟩,
        ⟨⟨false,111738661277⟩,⟨false,112043933462⟩⟩,
        ⟨⟨true,11579387315⟩,⟨true,11538447624⟩⟩, ⟨⟨false,1204709871⟩,⟨false,1209970078⟩⟩,
        ⟨⟨true,127680525⟩,⟨true,127021428⟩⟩, ⟨⟨false,13509425⟩,⟨false,13590786⟩⟩,
        ⟨⟨true,1457806⟩,⟨true,1447789⟩⟩, ⟨⟨false,156161⟩,⟨false,157473⟩⟩,
        ⟨⟨true,17166⟩,⟨true,16886⟩⟩, ⟨⟨false,1772⟩,⟨false,1941⟩⟩, ⟨⟨true,287⟩,⟨true,131⟩⟩,
        ⟨⟨true,39⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12207084034013⟩,⟨false,12220067469326⟩⟩, [
        ⟨⟨false,12148243790617⟩,⟨false,12161245920300⟩⟩,
        ⟨⟨true,1181118688502⟩,⟨true,1178859978994⟩⟩,
        ⟨⟨false,117193074469⟩,⟨false,117515103986⟩⟩,
        ⟨⟨true,11930426738⟩,⟨true,11887969858⟩⟩, ⟨⟨false,1226222680⟩,⟨false,1231607876⟩⟩,
        ⟨⟨true,128907475⟩,⟨true,128238910⟩⟩, ⟨⟨false,13565094⟩,⟨false,13647118⟩⟩,
        ⟨⟨true,1458635⟩,⟨true,1448541⟩⟩, ⟨⟨false,155851⟩,⟨false,157216⟩⟩,
        ⟨⟨true,17134⟩,⟨true,16804⟩⟩, ⟨⟨false,1744⟩,⟨false,1962⟩⟩, ⟨⟨true,318⟩,⟨true,113⟩⟩], [
        ⟨⟨false,12207084034013⟩,⟨false,12220067469326⟩⟩,
        ⟨⟨true,1187090988927⟩,⟨true,1184829064418⟩⟩,
        ⟨⟨false,117808808741⟩,⟨false,118131690683⟩⟩,
        ⟨⟨true,11994966872⟩,⟨true,11952366703⟩⟩, ⟨⟨false,1233034876⟩,⟨false,1238440961⟩⟩,
        ⟨⟨true,129637816⟩,⟨true,128966405⟩⟩, ⟨⟨false,13643410⟩,⟨false,13725808⟩⟩,
        ⟨⟨true,1467166⟩,⟨true,1457030⟩⟩, ⟨⟨false,156779⟩,⟨false,158145⟩⟩,
        ⟨⟨true,17235⟩,⟨true,16905⟩⟩, ⟨⟨false,1756⟩,⟨false,1973⟩⟩, ⟨⟨true,319⟩,⟨true,115⟩⟩,
        ⟨⟨true,55⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13019669422440⟩,⟨false,13033149643344⟩⟩, [
        ⟨⟨false,12959669924544⟩,⟨false,12973170596642⟩⟩,
        ⟨⟨true,1224375937956⟩,⟨true,1222035731170⟩⟩,
        ⟨⟨false,119504437917⟩,⟨false,119833865895⟩⟩,
        ⟨⟨true,12055459736⟩,⟨true,12012435910⟩⟩, ⟨⟨false,1232963150⟩,⟨false,1238388482⟩⟩,
        ⟨⟨true,129277216⟩,⟨true,128605907⟩⟩, ⟨⟨false,13585165⟩,⟨false,13667397⟩⟩,
        ⟨⟨true,1459776⟩,⟨true,1449622⟩⟩, ⟨⟨false,155888⟩,⟨false,157301⟩⟩,
        ⟨⟨true,17166⟩,⟨true,16788⟩⟩, ⟨⟨false,1728⟩,⟨false,1994⟩⟩, ⟨⟨true,350⟩,⟨true,97⟩⟩], [
        ⟨⟨false,13019669422440⟩,⟨false,13033149643344⟩⟩,
        ⟨⟨true,1230410654252⟩,⟨true,1228067242136⟩⟩,
        ⟨⟨false,120123552866⟩,⟨false,120453837478⟩⟩,
        ⟨⟨true,12120184439⟩,⟨true,12077016830⟩⟩, ⟨⟨false,1239785420⟩,⟨false,1245231683⟩⟩,
        ⟨⟨true,130008112⟩,⟨true,129333954⟩⟩, ⟨⟨false,13663511⟩,⟨false,13746120⟩⟩,
        ⟨⟨true,1468308⟩,⟨true,1458112⟩⟩, ⟨⟨false,156816⟩,⟨false,158230⟩⟩,
        ⟨⟨true,17267⟩,⟨true,16889⟩⟩, ⟨⟨false,1740⟩,⟨false,2005⟩⟩, ⟨⟨true,351⟩,⟨true,99⟩⟩,
        ⟨⟨true,71⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13515604488258⟩,⟨false,13529314437220⟩⟩, [
        ⟨⟨false,13455229288128⟩,⟨false,13468960521322⟩⟩,
        ⟨⟨true,1243568835772⟩,⟨true,1241188065354⟩⟩,
        ⟨⟨false,120253275942⟩,⟨false,120585578080⟩⟩,
        ⟨⟨true,12085228768⟩,⟨true,12042038365⟩⟩, ⟨⟨false,1234145458⟩,⟨false,1239579663⟩⟩,
        ⟨⟨true,129325354⟩,⟨true,128653565⟩⟩, ⟨⟨false,13587083⟩,⟨false,13669381⟩⟩,
        ⟨⟨true,1459881⟩,⟨true,1449676⟩⟩, ⟨⟨false,155872⟩,⟨false,157333⟩⟩,
        ⟨⟨true,17198⟩,⟨true,16772⟩⟩, ⟨⟨false,1712⟩,⟨false,2026⟩⟩, ⟨⟨true,382⟩,⟨true,81⟩⟩], [
        ⟨⟨false,13515604488258⟩,⟨false,13529314437220⟩⟩,
        ⟨⟨true,1249618397895⟩,⟨true,1247234428131⟩⟩,
        ⟨⟨false,120872984071⟩,⟨false,121206143710⟩⟩,
        ⟨⟨true,12149977473⟩,⟨true,12106643201⟩⟩, ⟨⟨false,1240968699⟩,⟨false,1246423846⟩⟩,
        ⟨⟨true,130056294⟩,⟨true,129381649⟩⟩, ⟨⟨false,13665430⟩,⟨false,13748106⟩⟩,
        ⟨⟨true,1468413⟩,⟨true,1458167⟩⟩, ⟨⟨false,156800⟩,⟨false,158262⟩⟩,
        ⟨⟨true,17299⟩,⟨true,16873⟩⟩, ⟨⟨false,1724⟩,⟨false,2037⟩⟩, ⟨⟨true,383⟩,⟨true,83⟩⟩,
        ⟨⟨true,87⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13815662978785⟩,⟨false,13829467491625⟩⟩, [
        ⟨⟨false,13755198304337⟩,⟨false,13769024415170⟩⟩,
        ⟨⟨true,1250789446804⟩,⟨true,1248388411406⟩⟩,
        ⟨⟨false,120431397255⟩,⟨false,120764667560⟩⟩,
        ⟨⟨true,12089791153⟩,⟨true,12046563701⟩⟩, ⟨⟨false,1234263085⟩,⟨false,1239698626⟩⟩,
        ⟨⟨true,129328536⟩,⟨true,128656662⟩⟩, ⟨⟨false,13587144⟩,⟨false,13669490⟩⟩,
        ⟨⟨true,1459913⟩,⟨true,1449660⟩⟩, ⟨⟨false,155856⟩,⟨false,157365⟩⟩,
        ⟨⟨true,17230⟩,⟨true,16756⟩⟩, ⟨⟨false,1696⟩,⟨false,2058⟩⟩, ⟨⟨true,414⟩,⟨true,65⟩⟩], [
        ⟨⟨false,13815662978785⟩,⟨false,13829467491625⟩⟩,
        ⟨⟨true,1256841280525⟩,⟨true,1254437047207⟩⟩,
        ⟨⟨false,121051164470⟩,⟨false,121385292417⟩⟩,
        ⟨⟨true,12154541435⟩,⟨true,12111170101⟩⟩, ⟨⟨false,1241086368⟩,⟨false,1246542851⟩⟩,
        ⟨⟨true,130059478⟩,⟨true,129384750⟩⟩, ⟨⟨false,13665491⟩,⟨false,13748215⟩⟩,
        ⟨⟨true,1468445⟩,⟨true,1458151⟩⟩, ⟨⟨false,156784⟩,⟨false,158294⟩⟩,
        ⟨⟨true,17331⟩,⟨true,16857⟩⟩, ⟨⟨false,1708⟩,⟨false,2069⟩⟩, ⟨⟨true,415⟩,⟨true,67⟩⟩,
        ⟨⟨true,103⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13995638034920⟩,⟨false,14009472631001⟩⟩, [
        ⟨⟨false,13935163925683⟩,⟨false,13949020183816⟩⟩,
        ⟨⟨true,1252469398805⟩,⟨true,1250058002108⟩⟩,
        ⟨⟨false,120450092341⟩,⟨false,120783582062⟩⟩,
        ⟨⟨true,12090025633⟩,⟨true,12046794117⟩⟩, ⟨⟨false,1234266067⟩,⟨false,1239701718⟩⟩,
        ⟨⟨true,129328605⟩,⟨true,128656681⟩⟩, ⟨⟨false,13587128⟩,⟨false,13669522⟩⟩,
        ⟨⟨true,1459945⟩,⟨true,1449644⟩⟩, ⟨⟨false,155840⟩,⟨false,157397⟩⟩,
        ⟨⟨true,17262⟩,⟨true,16740⟩⟩, ⟨⟨false,1680⟩,⟨false,2090⟩⟩, ⟨⟨true,446⟩,⟨true,49⟩⟩], [
        ⟨⟨false,13995638034920⟩,⟨false,14009472631001⟩⟩,
        ⟨⟨true,1258521348759⟩,⟨true,1256106754130⟩⟩,
        ⟨⟨false,121069861066⟩,⟨false,121404208446⟩⟩,
        ⟨⟨true,12154775937⟩,⟨true,12111400538⟩⟩, ⟨⟨false,1241089351⟩,⟨false,1246545943⟩⟩,
        ⟨⟨true,130059547⟩,⟨true,129384769⟩⟩, ⟨⟨false,13665475⟩,⟨false,13748247⟩⟩,
        ⟨⟨true,1468477⟩,⟨true,1458135⟩⟩, ⟨⟨false,156768⟩,⟨false,158326⟩⟩,
        ⟨⟨true,17363⟩,⟨true,16841⟩⟩, ⟨⟨false,1692⟩,⟨false,2101⟩⟩, ⟨⟨true,447⟩,⟨true,51⟩⟩,
        ⟨⟨true,119⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14102645460129⟩,⟨false,14116496943922⟩⟩, [
        ⟨⟨false,14042168748791⟩,⟨false,14056041920891⟩⟩,
        ⟨⟨true,1251883304110⟩,⟨true,1249465947072⟩⟩,
        ⟨⟨false,120455233553⟩,⟨false,120788796532⟩⟩,
        ⟨⟨true,12089974840⟩,⟨true,12046742260⟩⟩, ⟨⟨false,1234266586⟩,⟨false,1239702297⟩⟩,
        ⟨⟨true,129328620⟩,⟨true,128656646⟩⟩, ⟨⟨false,13587112⟩,⟨false,13669554⟩⟩,
        ⟨⟨true,1459962⟩,⟨true,1449613⟩⟩, ⟨⟨false,155824⟩,⟨false,157429⟩⟩,
        ⟨⟨true,17279⟩,⟨true,16709⟩⟩, ⟨⟨false,1664⟩,⟨false,2122⟩⟩, ⟨⟨true,463⟩,⟨true,18⟩⟩], [
        ⟨⟨false,14102645460129⟩,⟨false,14116496943922⟩⟩,
        ⟨⟨true,1257935228287⟩,⟨true,1255514673547⟩⟩,
        ⟨⟨false,121075002551⟩,⟨false,121409423193⟩⟩,
        ⟨⟨true,12154725138⟩,⟨true,12111348677⟩⟩, ⟨⟨false,1241089871⟩,⟨false,1246546522⟩⟩,
        ⟨⟨true,130059562⟩,⟨true,129384734⟩⟩, ⟨⟨false,13665459⟩,⟨false,13748279⟩⟩,
        ⟨⟨true,1468494⟩,⟨true,1458104⟩⟩, ⟨⟨false,156752⟩,⟨false,158358⟩⟩,
        ⟨⟨true,17380⟩,⟨true,16810⟩⟩, ⟨⟨false,1676⟩,⟨false,2133⟩⟩, ⟨⟨true,464⟩,⟨true,20⟩⟩,
        ⟨⟨true,135⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14165712787283⟩,⟨false,14179584205786⟩⟩, [
        ⟨⟨false,14105222347007⟩,⟨false,14119115522157⟩⟩,
        ⟨⟨true,1250599050704⟩,⟨true,1248177734991⟩⟩,
        ⟨⟨false,120482544448⟩,⟨false,120816257787⟩⟩,
        ⟨⟨true,12089370824⟩,⟨true,12046133299⟩⟩, ⟨⟨false,1234280397⟩,⟨false,1239716291⟩⟩,
        ⟨⟨true,129328319⟩,⟨true,128656292⟩⟩, ⟨⟨false,13587099⟩,⟨false,13669589⟩⟩,
        ⟨⟨true,1459978⟩,⟨true,1449581⟩⟩, ⟨⟨false,155808⟩,⟨false,157461⟩⟩,
        ⟨⟨true,17295⟩,⟨true,16677⟩⟩, ⟨⟨false,1648⟩,⟨false,2154⟩⟩, ⟨⟨true,479⟩,⟨false,14⟩⟩], [
        ⟨⟨false,14165712787283⟩,⟨false,14179584205786⟩⟩,
        ⟨⟨true,1256650671202⟩,⟨true,1254226158576⟩⟩,
        ⟨⟨false,121102320401⟩,⟨false,121436891399⟩⟩,
        ⟨⟨true,12154120956⟩,⟨true,12110739549⟩⟩, ⟨⟨false,1241103684⟩,⟨false,1246560522⟩⟩,
        ⟨⟨true,130059261⟩,⟨true,129384380⟩⟩, ⟨⟨false,13665446⟩,⟨false,13748314⟩⟩,
        ⟨⟨true,1468510⟩,⟨true,1458072⟩⟩, ⟨⟨false,156736⟩,⟨false,158390⟩⟩,
        ⟨⟨true,17396⟩,⟨true,16778⟩⟩, ⟨⟨false,1660⟩,⟨false,2165⟩⟩, ⟨⟨true,480⟩,⟨false,12⟩⟩,
        ⟨⟨true,151⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14202561240377⟩,⟨false,14216450304900⟩⟩, [
        ⟨⟨false,14142047380526⟩,⟨false,14155958271146⟩⟩,
        ⟨⟨true,1249297701141⟩,⟨true,1246873639399⟩⟩,
        ⟨⟨false,120529210408⟩,⟨false,120863099870⟩⟩,
        ⟨⟨true,12087673130⟩,⟨true,12044426536⟩⟩, ⟨⟨false,1234342996⟩,⟨false,1239779367⟩⟩,
        ⟨⟨true,129326004⟩,⟨true,128653910⟩⟩, ⟨⟨false,13587165⟩,⟨false,13669703⟩⟩,
        ⟨⟨true,1459994⟩,⟨true,1449549⟩⟩, ⟨⟨false,155792⟩,⟨false,157493⟩⟩,
        ⟨⟨true,17311⟩,⟨true,16645⟩⟩, ⟨⟨false,1632⟩,⟨false,2186⟩⟩, ⟨⟨true,495⟩,⟨false,46⟩⟩], [
        ⟨⟨false,14202561240377⟩,⟨false,14216450304900⟩⟩,
        ⟨⟨true,1255348469710⟩,⟨true,1252921212106⟩⟩,
        ⟨⟨false,121149017787⟩,⟨false,121483764914⟩⟩,
        ⟨⟨true,12152422090⟩,⟨true,12109031609⟩⟩, ⟨⟨false,1241166331⟩,⟨false,1246623643⟩⟩,
        ⟨⟨true,130056943⟩,⟨true,129381994⟩⟩, ⟨⟨false,13665512⟩,⟨false,13748428⟩⟩,
        ⟨⟨true,1468526⟩,⟨true,1458040⟩⟩, ⟨⟨false,156720⟩,⟨false,158422⟩⟩,
        ⟨⟨true,17412⟩,⟨true,16746⟩⟩, ⟨⟨false,1644⟩,⟨false,2197⟩⟩, ⟨⟨true,496⟩,⟨false,44⟩⟩,
        ⟨⟨true,167⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14223904385559⟩,⟨false,14237807242119⟩⟩, [
        ⟨⟨false,14163363179813⟩,⟨false,14177287916344⟩⟩,
        ⟨⟨true,1248223600851⟩,⟨true,1245797592078⟩⟩,
        ⟨⟨false,120583727910⟩,⟨false,120917786272⟩⟩,
        ⟨⟨true,12084885749⟩,⟨true,12041627090⟩⟩, ⟨⟨false,1234486518⟩,⟨false,1239923721⟩⟩,
        ⟨⟨true,129318586⟩,⟨true,128646393⟩⟩, ⟨⟨false,13587531⟩,⟨false,13670118⟩⟩,
        ⟨⟨true,1459998⟩,⟨true,1449505⟩⟩, ⟨⟨false,155776⟩,⟨false,157525⟩⟩,
        ⟨⟨true,17327⟩,⟨true,16613⟩⟩, ⟨⟨false,1616⟩,⟨false,2218⟩⟩, ⟨⟨true,511⟩,⟨false,78⟩⟩], [
        ⟨⟨false,14223904385559⟩,⟨false,14237807242119⟩⟩,
        ⟨⟨true,1254272971329⟩,⟨true,1251843767599⟩⟩,
        ⟨⟨false,121203607288⟩,⟨false,121538523353⟩⟩,
        ⟨⟨true,12149630975⟩,⟨true,12106228425⟩⟩, ⟨⟨false,1241310048⟩,⟨false,1246768193⟩⟩,
        ⟨⟨true,130049514⟩,⟨true,129374466⟩⟩, ⟨⟨false,13665878⟩,⟨false,13748843⟩⟩,
        ⟨⟨true,1468530⟩,⟨true,1457996⟩⟩, ⟨⟨false,156704⟩,⟨false,158454⟩⟩,
        ⟨⟨true,17428⟩,⟨true,16714⟩⟩, ⟨⟨false,1628⟩,⟨false,2229⟩⟩, ⟨⟨true,512⟩,⟨false,76⟩⟩,
        ⟨⟨true,183⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14236159627730⟩,⟨false,14250072509811⟩⟩, [
        ⟨⟨false,14175591976901⟩,⟨false,14189526774174⟩⟩,
        ⟨⟨true,1247422376373⟩,⟨true,1244994958545⟩⟩,
        ⟨⟨false,120636451236⟩,⟨false,120970656892⟩⟩,
        ⟨⟨true,12081401168⟩,⟨true,12038129165⟩⟩, ⟨⟨false,1234717814⟩,⟨false,1240156164⟩⟩,
        ⟨⟨true,129303190⟩,⟨true,128630859⟩⟩, ⟨⟨false,13588539⟩,⟨false,13671182⟩⟩,
        ⟨⟨true,1459953⟩,⟨true,1449412⟩⟩, ⟨⟨false,155760⟩,⟨false,157557⟩⟩,
        ⟨⟨true,17343⟩,⟨true,16581⟩⟩, ⟨⟨false,1600⟩,⟨false,2250⟩⟩, ⟨⟨true,527⟩,⟨false,110⟩⟩], [
        ⟨⟨false,14236159627730⟩,⟨false,14250072509811⟩⟩,
        ⟨⟨true,1253469999006⟩,⟨true,1251039386796⟩⟩,
        ⟨⟨false,121256446631⟩,⟨false,121591510080⟩⟩,
        ⟨⟨true,12146138659⟩,⟨true,12102722750⟩⟩, ⟨⟨false,1241541859⟩,⟨false,1247001157⟩⟩,
        ⟨⟨true,130034079⟩,⟨true,129358897⟩⟩, ⟨⟨false,13666888⟩,⟨false,13749910⟩⟩,
        ⟨⟨true,1468485⟩,⟨true,1457903⟩⟩, ⟨⟨false,156688⟩,⟨false,158486⟩⟩,
        ⟨⟨true,17444⟩,⟨true,16682⟩⟩, ⟨⟨false,1612⟩,⟨false,2261⟩⟩, ⟨⟨true,528⟩,⟨false,108⟩⟩,
        ⟨⟨true,199⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14243135679524⟩,⟨false,14257055498937⟩⟩, [
        ⟨⟨false,14182545228765⟩,⟨false,14196486982895⟩⟩,
        ⟨⟨true,1246861060316⟩,⟨true,1244432627859⟩⟩,
        ⟨⟨false,120681895704⟩,⟨false,121016222416⟩⟩,
        ⟨⟨true,12077711297⟩,⟨true,12034426123⟩⟩, ⟨⟨false,1235018276⟩,⟨false,1240457991⟩⟩,
        ⟨⟨true,129278674⟩,⟨true,128606167⟩⟩, ⟨⟨false,13590527⟩,⟨false,13673227⟩⟩,
        ⟨⟨true,1459813⟩,⟨true,1449220⟩⟩, ⟨⟨false,155749⟩,⟨false,157594⟩⟩,
        ⟨⟨true,17359⟩,⟨true,16549⟩⟩, ⟨⟨false,1584⟩,⟨false,2282⟩⟩, ⟨⟨true,543⟩,⟨false,142⟩⟩], [
        ⟨⟨false,14243135679524⟩,⟨false,14257055498937⟩⟩,
        ⟨⟨true,1252906831634⟩,⟨true,1250475204814⟩⟩,
        ⟨⟨false,121302041852⟩,⟨false,121637226502⟩⟩,
        ⟨⟨true,12142436475⟩,⟨true,12099007373⟩⟩, ⟨⟨false,1241843331⟩,⟨false,1247303995⟩⟩,
        ⟨⟨true,130009479⟩,⟨true,129334120⟩⟩, ⟨⟨false,13668882⟩,⟨false,13751962⟩⟩,
        ⟨⟨true,1468343⟩,⟨true,1457710⟩⟩, ⟨⟨false,156677⟩,⟨false,158523⟩⟩,
        ⟨⟨true,17460⟩,⟨true,16650⟩⟩, ⟨⟨false,1596⟩,⟨false,2293⟩⟩, ⟨⟨true,544⟩,⟨false,140⟩⟩,
        ⟨⟨true,215⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14247072284288⟩,⟨false,14260996730692⟩⟩, [
        ⟨⟨false,14186463664739⟩,⟨false,14200410054473⟩⟩,
        ⟨⟨true,1246484841681⟩,⟨true,1244055692714⟩⟩,
        ⟨⟨false,120718092248⟩,⟨false,121052514670⟩⟩,
        ⟨⟨true,12074221622⟩,⟨true,12030924401⟩⟩, ⟨⟨false,1235355403⟩,⟨false,1240796579⟩⟩,
        ⟨⟨true,129246058⟩,⟨true,128573339⟩⟩, ⟨⟨false,13593670⟩,⟨false,13676435⟩⟩,
        ⟨⟨true,1459529⟩,⟨true,1448887⟩⟩, ⟨⟨false,155755⟩,⟨false,157648⟩⟩,
        ⟨⟨true,17375⟩,⟨true,16517⟩⟩, ⟨⟨false,1568⟩,⟨false,2314⟩⟩, ⟨⟨true,559⟩,⟨false,174⟩⟩], [
        ⟨⟨false,14247072284288⟩,⟨false,14260996730692⟩⟩,
        ⟨⟨true,1252528861299⟩,⟨true,1250096517482⟩⟩,
        ⟨⟨false,121338407629⟩,⟨false,121673688173⟩⟩,
        ⟨⟨true,12138930418⟩,⟨true,12095489234⟩⟩, ⟨⟨false,1242182048⟩,⟨false,1247644175⟩⟩,
        ⟨⟨true,129976708⟩,⟨true,129301137⟩⟩, ⟨⟨false,13672038⟩,⟨false,13755186⟩⟩,
        ⟨⟨true,1468058⟩,⟨true,1457374⟩⟩, ⟨⟨false,156683⟩,⟨false,158577⟩⟩,
        ⟨⟨true,17476⟩,⟨true,16618⟩⟩, ⟨⟨false,1580⟩,⟨false,2325⟩⟩, ⟨⟨true,560⟩,⟨false,172⟩⟩,
        ⟨⟨true,231⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14249274491838⟩,⟨false,14263201935106⟩⟩, [
        ⟨⟨false,14188652215423⟩,⟨false,14202601603973⟩⟩,
        ⟨⟨true,1246241092518⟩,⟨true,1243811448604⟩⟩,
        ⟨⟨false,120745281958⟩,⟨false,121079777906⟩⟩,
        ⟨⟨true,12071183980⟩,⟨true,12027876365⟩⟩, ⟨⟨false,1235695287⟩,⟨false,1241137901⟩⟩,
        ⟨⟨true,129207987⟩,⟨true,128535036⟩⟩, ⟨⟨false,13597920⟩,⟨false,13680759⟩⟩,
        ⟨⟨true,1459073⟩,⟨true,1448380⟩⟩, ⟨⟨false,155784⟩,⟨false,157727⟩⟩,
        ⟨⟨true,17391⟩,⟨true,16485⟩⟩, ⟨⟨false,1552⟩,⟨false,2346⟩⟩, ⟨⟨true,575⟩,⟨false,206⟩⟩], [
        ⟨⟨false,14249274491838⟩,⟨false,14263201935106⟩⟩,
        ⟨⟨true,1252283586345⟩,⟨true,1249850746759⟩⟩,
        ⟨⟨false,121365768071⟩,⟨false,121701122355⟩⟩,
        ⟨⟨true,12135873642⟩,⟨true,12092422026⟩⟩, ⟨⟨false,1242524075⟩,⟨false,1247987652⟩⟩,
        ⟨⟨true,129938397⟩,⟨true,129262595⟩⟩, ⟨⟨false,13676317⟩,⟨false,13759537⟩⟩,
        ⟨⟨true,1467598⟩,⟨true,1456863⟩⟩, ⟨⟨false,156714⟩,⟨false,158656⟩⟩,
        ⟨⟨true,17492⟩,⟨true,16586⟩⟩, ⟨⟨false,1564⟩,⟨false,2357⟩⟩, ⟨⟨true,576⟩,⟨false,204⟩⟩,
        ⟨⟨true,247⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,29451204316⟩,⟨true,19634136210⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,29451204316⟩,⟨true,19634136210⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z54B1
