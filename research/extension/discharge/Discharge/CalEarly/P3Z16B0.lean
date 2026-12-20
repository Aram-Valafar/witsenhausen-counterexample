import Discharge.CalEarly.P3Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z16B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z16D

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

private def midA : Iv := ⟨⟨false,22399759682835⟩,⟨false,22401799097398⟩⟩
private def halfA : Iv := ⟨⟨false,4006271416935⟩,⟨false,4006334801915⟩⟩
private def midB : Iv := ⟨⟨false,30589043164093⟩,⟨false,30590094563864⟩⟩
private def halfB : Iv := ⟨⟨false,4181960664552⟩,⟨false,4183012064323⟩⟩
private def midDiff : Iv := ⟨⟨true,8189283481261⟩,⟨true,8188295466465⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133355189705⟩,⟨true,4133302934411⟩⟩,
    ⟨⟨false,131919563420⟩,⟨false,131920492444⟩⟩, ⟨⟨false,1167044716⟩,⟨false,1167135640⟩⟩,
    ⟨⟨true,13629440⟩,⟨true,13629305⟩⟩, ⟨⟨true,1035743⟩,⟨true,1035651⟩⟩,
    ⟨⟨false,10995⟩,⟨false,11000⟩⟩, ⟨⟨false,1334⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133299837971⟩,⟨false,4133358322170⟩⟩,
    ⟨⟨false,133114818941⟩,⟨false,133150848006⟩⟩, ⟨⟨false,1479975534⟩,⟨false,1480648755⟩⟩,
    ⟨⟨true,12885440⟩,⟨true,12872548⟩⟩, ⟨⟨true,1352917⟩,⟨true,1351622⟩⟩,
    ⟨⟨false,6159⟩,⟨false,6183⟩⟩, ⟨⟨false,2119⟩,⟨false,2128⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,6⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1767027317113⟩,⟨false,1767605622039⟩⟩, [
        ⟨⟨false,1755956653267⟩,⟨false,1756540175604⟩⟩,
        ⟨⟨true,196801885975⟩,⟨true,196646326488⟩⟩,
        ⟨⟨false,22052378967⟩,⟨false,22080165406⟩⟩, ⟨⟨true,2480689523⟩,⟨true,2476382370⟩⟩,
        ⟨⟨false,278462528⟩,⟨false,279083233⟩⟩, ⟨⟨true,31439800⟩,⟨true,31354202⟩⟩,
        ⟨⟨false,3535052⟩,⟨false,3546535⟩⟩, ⟨⟨true,400602⟩,⟨true,399066⟩⟩,
        ⟨⟨false,45094⟩,⟨false,45322⟩⟩, ⟨⟨true,5155⟩,⟨true,5081⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1767027317113⟩,⟨false,1767605622039⟩⟩,
        ⟨⟨true,198045091693⟩,⟨true,197889521869⟩⟩,
        ⟨⟨false,22192174063⟩,⟨false,22220030131⟩⟩, ⟨⟨true,2496445953⟩,⟨true,2492123093⟩⟩,
        ⟨⟨false,280237250⟩,⟨false,280860628⟩⟩, ⟨⟨true,31640563⟩,⟨true,31554556⟩⟩,
        ⟨⟨false,3557699⟩,⟨false,3569244⟩⟩, ⟨⟨true,403173⟩,⟨true,401631⟩⟩,
        ⟨⟨false,45385⟩,⟨false,45613⟩⟩, ⟨⟨true,5186⟩,⟨true,5117⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3059354165856⟩,⟨false,3060306387583⟩⟩, [
        ⟨⟨false,3042141156914⟩,⟨false,3043102414224⟩⟩,
        ⟨⟨true,322276462497⟩,⟨true,322018066460⟩⟩,
        ⟨⟨false,34295495068⟩,⟨false,34339934207⟩⟩, ⟨⟨true,3680747556⟩,⟨true,3674148383⟩⟩,
        ⟨⟨false,395852186⟩,⟨false,396764116⟩⟩, ⟨⟨true,43000454⟩,⟨true,42879542⟩⟩,
        ⟨⟨false,4668565⟩,⟨false,4684224⟩⟩, ⟨⟨true,512769⟩,⟨true,510722⟩⟩,
        ⟨⟨false,56094⟩,⟨false,56416⟩⟩, ⟨⟨true,6274⟩,⟨true,6147⟩⟩,
        ⟨⟨false,639⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3059354165856⟩,⟨false,3060306387583⟩⟩,
        ⟨⟨true,324120548964⟩,⟨true,323862183080⟩⟩,
        ⟨⟨false,34494185216⟩,⟨false,34538723436⟩⟩, ⟨⟨true,3702292616⟩,⟨true,3695671485⟩⟩,
        ⟨⟨false,398195613⟩,⟨false,399111168⟩⟩, ⟨⟨true,43257374⟩,⟨true,43135922⟩⟩,
        ⟨⟨false,4696740⟩,⟨false,4712478⟩⟩, ⟨⟨true,515887⟩,⟨true,513836⟩⟩,
        ⟨⟨false,56440⟩,⟨false,56762⟩⟩, ⟨⟨true,6309⟩,⟨true,6187⟩⟩,
        ⟨⟨false,641⟩,⟨false,744⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3996700746955⟩,⟨false,3997888658200⟩⟩, [
        ⟨⟨false,3976260813166⟩,⟨false,3977460377858⟩⟩,
        ⟨⟨true,399776994400⟩,⟨true,399450926464⟩⟩,
        ⟨⟨false,40730641975⟩,⟨false,40784804051⟩⟩, ⟨⟨true,4218059831⟩,⟨true,4210299230⟩⟩,
        ⟨⟨false,440633078⟩,⟨false,441672217⟩⟩, ⟨⟨true,46763061⟩,⟨true,46628871⟩⟩,
        ⟨⟨false,4983217⟩,⟨false,5000243⟩⟩, ⟨⟨true,539387⟩,⟨true,537176⟩⟩,
        ⟨⟨false,58301⟩,⟨false,58684⟩⟩, ⟨⟨true,6487⟩,⟨true,6310⟩⟩,
        ⟨⟨false,630⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3996700746955⟩,⟨false,3997888658200⟩⟩,
        ⟨⟨true,401889895868⟩,⟨true,401563899495⟩⟩,
        ⟨⟨false,40951787966⟩,⟨false,41006060825⟩⟩, ⟨⟨true,4241487335⟩,⟨true,4233702496⟩⟩,
        ⟨⟨false,443134299⟩,⟨false,444177368⟩⟩, ⟨⟨true,47033290⟩,⟨true,46898521⟩⟩,
        ⟨⟨false,5012511⟩,⟨false,5029620⟩⟩, ⟨⟨true,542600⟩,⟨true,540385⟩⟩,
        ⟨⟨false,58656⟩,⟨false,59038⟩⟩, ⟨⟨true,6524⟩,⟨true,6351⟩⟩,
        ⟨⟨false,632⟩,⟨false,784⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4670959759963⟩,⟨false,4672291691007⟩⟩, [
        ⟨⟨false,4648943388548⟩,⟨false,4650288652998⟩⟩,
        ⟨⟨true,445727431041⟩,⟨true,445356904966⟩⟩,
        ⟨⟨false,43875352028⟩,⟨false,43935005728⟩⟩, ⟨⟨true,4434840045⟩,⟨true,4426527959⟩⟩,
        ⟨⟨false,455555179⟩,⟨false,456644799⟩⟩, ⟨⟨true,47800906⟩,⟨true,47662302⟩⟩,
        ⟨⟨false,5055019⟩,⟨false,5072445⟩⟩, ⟨⟨true,544447⟩,⟨true,542161⟩⟩,
        ⟨⟨false,58627⟩,⟨false,59059⟩⟩, ⟨⟨true,6536⟩,⟨true,6310⟩⟩,
        ⟨⟨false,614⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4670959759963⟩,⟨false,4672291691007⟩⟩,
        ⟨⟨true,447948700298⟩,⟨true,447578273659⟩⟩,
        ⟨⟨false,44103978532⟩,⟨false,44163747329⟩⟩, ⟨⟨true,4458786368⟩,⟨true,4450449300⟩⟩,
        ⟨⟨false,458092403⟩,⟨false,459186040⟩⟩, ⟨⟨true,48073656⟩,⟨true,47934461⟩⟩,
        ⟨⟨false,5084489⟩,⟨false,5102000⟩⟩, ⟨⟨true,547671⟩,⟨true,545381⟩⟩,
        ⟨⟨false,58983⟩,⟨false,59414⟩⟩, ⟨⟨true,6573⟩,⟨true,6351⟩⟩,
        ⟨⟨false,616⟩,⟨false,816⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5151967482437⟩,⟨false,5153383973508⟩⟩, [
        ⟨⟨false,5129257061364⟩,⟨false,5130687881499⟩⟩,
        ⟨⟨true,471464829616⟩,⟨true,471065073773⟩⟩,
        ⟨⟨false,45259952263⟩,⟨false,45322563218⟩⟩, ⟨⟨true,4510103735⟩,⟨true,4501553421⟩⟩,
        ⟨⟨false,459644307⟩,⟨false,460751362⟩⟩, ⟨⟨true,48026251⟩,⟨true,47886412⟩⟩,
        ⟨⟨false,5067354⟩,⟨false,5084892⟩⟩, ⟨⟨true,545158⟩,⟨true,542822⟩⟩,
        ⟨⟨false,58641⟩,⟨false,59121⟩⟩, ⟨⟨true,6568⟩,⟨true,6294⟩⟩,
        ⟨⟨false,598⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5151967482437⟩,⟨false,5153383973508⟩⟩,
        ⟨⟨true,473723692010⟩,⟨true,473324050047⟩⟩,
        ⟨⟨false,45490628516⟩,⟨false,45553356007⟩⟩, ⟨⟨true,4534162609⟩,⟨true,4525587108⟩⟩,
        ⟨⟨false,462187723⟩,⟨false,463298807⟩⟩, ⟨⟨true,48299344⟩,⟨true,48158915⟩⟩,
        ⟨⟨false,5096843⟩,⟨false,5114468⟩⟩, ⟨⟨true,548384⟩,⟨true,546043⟩⟩,
        ⟨⟨false,58997⟩,⟨false,59476⟩⟩, ⟨⟨true,6605⟩,⟨true,6335⟩⟩,
        ⟨⟨false,600⟩,⟨false,848⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5492278542864⟩,⟨false,5493742012105⟩⟩, [
        ⟨⟨false,5469309192572⟩,⟨false,5470787518938⟩⟩,
        ⟨⟨true,484656388721⟩,⟨true,484237338036⟩⟩,
        ⟨⟨false,45776339023⟩,⟨false,45840425729⟩⟩, ⟨⟨true,4530667782⟩,⟨true,4522029014⟩⟩,
        ⟨⟨false,460464918⟩,⟨false,461576806⟩⟩, ⟨⟨true,48059732⟩,⟨true,47919614⟩⟩,
        ⟨⟨false,5068688⟩,⟨false,5086285⟩⟩, ⟨⟨true,545237⟩,⟨true,542853⟩⟩,
        ⟨⟨false,58625⟩,⟨false,59153⟩⟩, ⟨⟨true,6600⟩,⟨true,6278⟩⟩,
        ⟨⟨false,582⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5492278542864⟩,⟨false,5493742012105⟩⟩,
        ⟨⟨true,486925512386⟩,⟨true,486506581161⟩⟩,
        ⟨⟨false,46007426750⟩,⟨false,46071630408⟩⟩, ⟨⟨true,4554743355⟩,⟨true,4546079357⟩⟩,
        ⟨⟨false,463009014⟩,⟨false,464124933⟩⟩, ⟨⟨true,48332853⟩,⟨true,48192145⟩⟩,
        ⟨⟨false,5098179⟩,⟨false,5115862⟩⟩, ⟨⟨true,548463⟩,⟨true,546074⟩⟩,
        ⟨⟨false,58981⟩,⟨false,59508⟩⟩, ⟨⟨true,6637⟩,⟨true,6319⟩⟩,
        ⟨⟨false,584⟩,⟨false,880⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5731059014588⟩,⟨false,5732546442740⟩⟩, [
        ⟨⟨false,5708019137150⟩,⟨false,5709521652002⟩⟩,
        ⟨⟨true,490369736430⟩,⟨true,489937854540⟩⟩,
        ⟨⟨false,45916822587⟩,⟨false,45981545180⟩⟩, ⟨⟨true,4534252756⟩,⟨true,4525589301⟩⟩,
        ⟨⟨false,460557343⟩,⟨false,461670139⟩⟩, ⟨⟨true,48062231⟩,⟨true,47922044⟩⟩,
        ⟨⟨false,5068730⟩,⟨false,5086376⟩⟩, ⟨⟨true,545269⟩,⟨true,542837⟩⟩,
        ⟨⟨false,58609⟩,⟨false,59185⟩⟩, ⟨⟨true,6632⟩,⟨true,6262⟩⟩,
        ⟨⟨false,566⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5731059014588⟩,⟨false,5732546442740⟩⟩,
        ⟨⟨true,492640646088⟩,⟨true,492208884910⟩⟩,
        ⟨⟨false,46147956716⟩,⟨false,46212796349⟩⟩, ⟨⟨true,4558329566⟩,⟨true,4549640873⟩⟩,
        ⟨⟨false,463101471⟩,⟨false,464218297⟩⟩, ⟨⟨true,48335353⟩,⟨true,48194576⟩⟩,
        ⟨⟨false,5098221⟩,⟨false,5115953⟩⟩, ⟨⟨true,548495⟩,⟨true,546058⟩⟩,
        ⟨⟨false,58965⟩,⟨false,59540⟩⟩, ⟨⟨true,6669⟩,⟨true,6303⟩⟩,
        ⟨⟨false,568⟩,⟨false,912⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5897216638423⟩,⟨false,5898714481174⟩⟩, [
        ⟨⟨false,5874168495064⟩,⟨false,5875681478406⟩⟩,
        ⟨⟨true,491866675252⟩,⟨true,491426170941⟩⟩,
        ⟨⟨false,45933210203⟩,⟨false,45998112209⟩⟩, ⟨⟨true,4534455852⟩,⟨true,4525789102⟩⟩,
        ⟨⟨false,460559907⟩,⟨false,461672799⟩⟩, ⟨⟨true,48062294⟩,⟨true,47922058⟩⟩,
        ⟨⟨false,5068714⟩,⟨false,5086408⟩⟩, ⟨⟨true,545301⟩,⟨true,542821⟩⟩,
        ⟨⟨false,58593⟩,⟨false,59217⟩⟩, ⟨⟨true,6664⟩,⟨true,6246⟩⟩,
        ⟨⟨false,550⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5897216638423⟩,⟨false,5898714481174⟩⟩,
        ⟨⟨true,494137685642⟩,⟨true,493697302032⟩⟩,
        ⟨⟨false,46164345632⟩,⟨false,46229364688⟩⟩, ⟨⟨true,4558532680⟩,⟨true,4549840690⟩⟩,
        ⟨⟨false,463104035⟩,⟨false,464220957⟩⟩, ⟨⟨true,48335416⟩,⟨true,48194590⟩⟩,
        ⟨⟨false,5098205⟩,⟨false,5115985⟩⟩, ⟨⟨true,548527⟩,⟨true,546042⟩⟩,
        ⟨⟨false,58949⟩,⟨false,59572⟩⟩, ⟨⟨true,6701⟩,⟨true,6287⟩⟩,
        ⟨⟨false,552⟩,⟨false,944⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6011882034811⟩,⟨false,6013387022731⟩⟩, [
        ⟨⟨false,5988830741374⟩,⟨false,5990350897518⟩⟩,
        ⟨⟨true,491180906288⟩,⟨true,490734521642⟩⟩,
        ⟨⟨false,45939442756⟩,⟨false,46004424385⟩⟩, ⟨⟨true,4534391911⟩,⟨true,4525723944⟩⟩,
        ⟨⟨false,460560594⟩,⟨false,461673544⟩⟩, ⟨⟨true,48062307⟩,⟨true,47922023⟩⟩,
        ⟨⟨false,5068698⟩,⟨false,5086440⟩⟩, ⟨⟨true,545318⟩,⟨true,542790⟩⟩,
        ⟨⟨false,58577⟩,⟨false,59249⟩⟩, ⟨⟨true,6681⟩,⟨true,6215⟩⟩,
        ⟨⟨false,534⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6011882034811⟩,⟨false,6013387022731⟩⟩,
        ⟨⟨true,493451884266⟩,⟨true,493005620597⟩⟩,
        ⟨⟨false,46170578539⟩,⟨false,46235677220⟩⟩, ⟨⟨true,4558468735⟩,⟨true,4549775529⟩⟩,
        ⟨⟨false,463104722⟩,⟨false,464221702⟩⟩, ⟨⟨true,48335429⟩,⟨true,48194555⟩⟩,
        ⟨⟨false,5098189⟩,⟨false,5116017⟩⟩, ⟨⟨true,548544⟩,⟨true,546011⟩⟩,
        ⟨⟨false,58933⟩,⟨false,59604⟩⟩, ⟨⟨true,6718⟩,⟨true,6256⟩⟩,
        ⟨⟨false,536⟩,⟨false,976⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6090357521778⟩,⟨false,6091870694252⟩⟩, [
        ⟨⟨false,6067288047017⟩,⟨false,6068816465472⟩⟩,
        ⟨⟨true,489530387536⟩,⟨true,489079927265⟩⟩,
        ⟨⟨false,45975641411⟩,⟨false,46040785768⟩⟩, ⟨⟨true,4533567685⟩,⟨true,4524894017⟩⟩,
        ⟨⟨false,460579976⟩,⟨false,461693135⟩⟩, ⟨⟨true,48061862⟩,⟨true,47921525⟩⟩,
        ⟨⟨false,5068688⟩,⟨false,5086478⟩⟩, ⟨⟨true,545334⟩,⟨true,542758⟩⟩,
        ⟨⟨false,58561⟩,⟨false,59281⟩⟩, ⟨⟨true,6697⟩,⟨true,6183⟩⟩,
        ⟨⟨false,518⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6090357521778⟩,⟨false,6091870694252⟩⟩,
        ⟨⟨true,491800951394⟩,⟨true,491350613148⟩⟩,
        ⟨⟨false,46206786938⟩,⟨false,46272048345⟩⟩, ⟨⟨true,4557644270⟩,⟨true,4548945366⟩⟩,
        ⟨⟨false,463124111⟩,⟨false,464241299⟩⟩, ⟨⟨true,48334984⟩,⟨true,48194057⟩⟩,
        ⟨⟨false,5098179⟩,⟨false,5116055⟩⟩, ⟨⟨true,548560⟩,⟨true,545979⟩⟩,
        ⟨⟨false,58917⟩,⟨false,59636⟩⟩, ⟨⟨true,6734⟩,⟨true,6224⟩⟩,
        ⟨⟨false,520⟩,⟨false,1008⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6143621589239⟩,⟨false,6145142569492⟩⟩, [
        ⟨⟨false,6120516705519⟩,⟨false,6122053022437⟩⟩,
        ⟨⟨true,487605682438⟩,⟨true,487152359631⟩⟩,
        ⟨⟨false,46046245895⟩,⟨false,46111586110⟩⟩, ⟨⟨true,4530941207⟩,⟨true,4522256847⟩⟩,
        ⟨⟨false,460678972⟩,⟨false,461792716⟩⟩, ⟨⟨true,48058103⟩,⟨true,47917696⟩⟩,
        ⟨⟨false,5068809⟩,⟨false,5086648⟩⟩, ⟨⟨true,545350⟩,⟨true,542726⟩⟩,
        ⟨⟨false,58545⟩,⟨false,59313⟩⟩, ⟨⟨true,6713⟩,⟨true,6151⟩⟩,
        ⟨⟨false,502⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6143621589239⟩,⟨false,6145142569492⟩⟩,
        ⟨⟨true,489874929080⟩,⟨true,489421729962⟩⟩,
        ⟨⟨false,46277441091⟩,⟨false,46342898343⟩⟩, ⟨⟨true,4555015896⟩,⟨true,4546306295⟩⟩,
        ⟨⟨false,463223179⟩,⟨false,464340956⟩⟩, ⟨⟨true,48331224⟩,⟨true,48190225⟩⟩,
        ⟨⟨false,5098300⟩,⟨false,5116226⟩⟩, ⟨⟨true,548576⟩,⟨true,545947⟩⟩,
        ⟨⟨false,58901⟩,⟨false,59668⟩⟩, ⟨⟨true,6750⟩,⟨true,6192⟩⟩,
        ⟨⟨false,504⟩,⟨false,1040⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6179475233206⟩,⟨false,6181002996564⟩⟩, [
        ⟨⟨false,6156322685345⟩,⟨false,6157865869319⟩⟩,
        ⟨⟨true,485767181464⟩,⟨true,485311825055⟩⟩,
        ⟨⟨false,46141327594⟩,⟨false,46206862890⟩⟩, ⟨⟨true,4525988491⟩,⟨true,4517289558⟩⟩,
        ⟨⟨false,460938750⟩,⟨false,462053532⟩⟩, ⟨⟨true,48044405⟩,⟨true,47903886⟩⟩,
        ⟨⟨false,5069515⟩,⟨false,5087406⟩⟩, ⟨⟨true,545335⟩,⟨true,542663⟩⟩,
        ⟨⟨false,58529⟩,⟨false,59345⟩⟩, ⟨⟨true,6729⟩,⟨true,6119⟩⟩,
        ⟨⟨false,486⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6179475233206⟩,⟨false,6181002996564⟩⟩,
        ⟨⟨true,488033945421⟩,⟨true,487578714628⟩⟩,
        ⟨⟨false,46372653024⟩,⟨false,46438305368⟩⟩, ⟨⟨true,4550056302⟩,⟨true,4541332123⟩⟩,
        ⟨⟨false,463483324⟩,⟨false,464602137⟩⟩, ⟨⟨true,48317509⟩,⟨true,48176396⟩⟩,
        ⟨⟨false,5099007⟩,⟨false,5116984⟩⟩, ⟨⟨true,548561⟩,⟨true,545884⟩⟩,
        ⟨⟨false,58885⟩,⟨false,59700⟩⟩, ⟨⟨true,6766⟩,⟨true,6160⟩⟩,
        ⟨⟨false,488⟩,⟨false,1072⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6203410095850⟩,⟨false,6204943414539⟩⟩, [
        ⟨⟨false,6180204221021⟩,⟨false,6181753029149⟩⟩,
        ⟨⟨true,484176731312⟩,⟨true,483719917764⟩⟩,
        ⟨⟨false,46247703538⟩,⟨false,46313415606⟩⟩, ⟨⟨true,4518842752⟩,⟨true,4510126856⟩⟩,
        ⟨⟨false,461420807⟩,⟨false,462537100⟩⟩, ⟨⟨true,48011768⟩,⟨true,47871081⟩⟩,
        ⟨⟨false,5071715⟩,⟨false,5089662⟩⟩, ⟨⟨true,545208⟩,⟨true,542487⟩⟩,
        ⟨⟨false,58515⟩,⟨false,59379⟩⟩, ⟨⟨true,6745⟩,⟨true,6087⟩⟩,
        ⟨⟨false,470⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6203410095850⟩,⟨false,6204943414539⟩⟩,
        ⟨⟨true,486439913157⟩,⟨true,485983227047⟩⟩,
        ⟨⟨false,46479270633⟩,⟨false,46545099788⟩⟩, ⟨⟨true,4542894191⟩,⟨true,4534153037⟩⟩,
        ⟨⟨false,463966493⟩,⟨false,465086819⟩⟩, ⟨⟨true,48284794⟩,⟨true,48143512⟩⟩,
        ⟨⟨false,5101210⟩,⟨false,5119243⟩⟩, ⟨⟨true,548433⟩,⟨true,545707⟩⟩,
        ⟨⟨false,58871⟩,⟨false,59734⟩⟩, ⟨⟨true,6782⟩,⟨true,6128⟩⟩,
        ⟨⟨false,472⟩,⟨false,1104⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6219256372764⟩,⟨false,6220794054348⟩⟩, [
        ⟨⟨false,6195997210050⟩,⟨false,6197550432949⟩⟩,
        ⟨⟨true,482883096028⟩,⟨true,482425223753⟩⟩,
        ⟨⟨false,46353970378⟩,⟨false,46419834030⟩⟩, ⟨⟨true,4510088097⟩,⟨true,4501354507⟩⟩,
        ⟨⟨false,462144119⟩,⟨false,463262309⟩⟩, ⟨⟨true,47951859⟩,⟨true,47810937⟩⟩,
        ⟨⟨false,5076671⟩,⟨false,5094685⟩⟩, ⟨⟨true,544816⟩,⟨true,542046⟩⟩,
        ⟨⟨false,58526⟩,⟨false,59438⟩⟩, ⟨⟨true,6761⟩,⟨true,6055⟩⟩,
        ⟨⟨false,454⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6219256372764⟩,⟨false,6220794054348⟩⟩,
        ⟨⟨true,485141887777⟩,⟨true,484684144615⟩⟩,
        ⟨⟨false,46585900187⟩,⟨false,46651881007⟩⟩, ⟨⟨true,4534109480⟩,⟨true,4525350612⟩⟩,
        ⟨⟨false,464692301⟩,⟨false,465814530⟩⟩, ⟨⟨true,48224675⟩,⟨true,48083158⟩⟩,
        ⟨⟨false,5106185⟩,⟨false,5124282⟩⟩, ⟨⟨true,548040⟩,⟨true,545266⟩⟩,
        ⟨⟨false,58882⟩,⟨false,59794⟩⟩, ⟨⟨true,6798⟩,⟨true,6096⟩⟩,
        ⟨⟨false,456⟩,⟨false,1136⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6229660896488⟩,⟨false,6231201895681⟩⟩, [
        ⟨⟨false,6206352459835⟩,⟨false,6207909036816⟩⟩,
        ⟨⟨true,481875648583⟩,⟨true,481416992929⟩⟩,
        ⟨⟨false,46452183684⟩,⟨false,46518172675⟩⟩, ⟨⟨true,4500493815⟩,⟨true,4491743100⟩⟩,
        ⟨⟨false,463083298⟩,⟨false,464203645⟩⟩, ⟨⟨true,47859756⟩,⟨true,47718532⟩⟩,
        ⟨⟨false,5085701⟩,⟨false,5103793⟩⟩, ⟨⟨true,543947⟩,⟨true,541127⟩⟩,
        ⟨⟨false,58589⟩,⟨false,59551⟩⟩, ⟨⟨true,6777⟩,⟨true,6023⟩⟩,
        ⟨⟨false,438⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6229660896488⟩,⟨false,6231201895681⟩⟩,
        ⟨⟨true,484129626745⟩,⟨true,483671101437⟩⟩,
        ⟨⟨false,46684584692⟩,⟨false,46750690983⟩⟩, ⟨⟨true,4524468978⟩,⟨true,4515692947⟩⟩,
        ⟨⟨false,465636025⟩,⟨false,466760412⟩⟩, ⟨⟨true,48132125⟩,⟨true,47990306⟩⟩,
        ⟨⟨false,5115258⟩,⟨false,5133435⟩⟩, ⟨⟨true,547169⟩,⟨true,544343⟩⟩,
        ⟨⟨false,58947⟩,⟨false,59907⟩⟩, ⟨⟨true,6814⟩,⟨true,6064⟩⟩,
        ⟨⟨false,440⟩,⟨false,1168⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6236435998373⟩,⟨false,6237979454953⟩⟩, [
        ⟨⟨false,6213084547636⟩,⟨false,6214643605982⟩⟩,
        ⟨⟨true,481116760942⟩,⟨true,480657528119⟩⟩,
        ⟨⟨false,46537862302⟩,⟨false,46603952132⟩⟩, ⟨⟨true,4490805808⟩,⟨true,4482039366⟩⟩,
        ⟨⟨false,464180446⟩,⟨false,465303085⟩⟩, ⟨⟨true,47735332⟩,⟨true,47593752⟩⟩,
        ⟨⟨false,5099813⟩,⟨false,5117997⟩⟩, ⟨⟨true,542364⟩,⟨true,539487⟩⟩,
        ⟨⟨false,58750⟩,⟨false,59760⟩⟩, ⟨⟨true,6780⟩,⟨true,5978⟩⟩,
        ⟨⟨false,422⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6236435998373⟩,⟨false,6237979454953⟩⟩,
        ⟨⟨true,483365875215⟩,⟨true,482906773429⟩⟩,
        ⟨⟨false,46770814141⟩,⟨false,46837021451⟩⟩, ⟨⟨true,4514718494⟩,⟨true,4505926688⟩⟩,
        ⟨⟨false,466740268⟩,⟨false,467866959⟩⟩, ⟨⟨true,48006893⟩,⟨true,47864719⟩⟩,
        ⟨⟨false,5129463⟩,⟨false,5147730⟩⟩, ⟨⟨true,545574⟩,⟨true,542696⟩⟩,
        ⟨⟨false,59108⟩,⟨false,60117⟩⟩, ⟨⟨true,6817⟩,⟨true,6019⟩⟩,
        ⟨⟨false,424⟩,⟨false,1200⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5683254103424⟩,⟨false,5690119640439⟩⟩, [
        ⟨⟨false,5646971111155⟩,⟨false,5653843737160⟩⟩,
        ⟨⟨true,639482557430⟩,⟨true,638201787638⟩⟩,
        ⟨⟨false,72224399282⟩,⟨false,72427146123⟩⟩, ⟨⟨true,8214024475⟩,⟨true,8184411712⟩⟩,
        ⟨⟨false,928671027⟩,⟨false,932794342⟩⟩, ⟨⟨true,106067835⟩,⟨true,105511471⟩⟩,
        ⟨⟨false,12003064⟩,⟨false,12076513⟩⟩, ⟨⟨true,1376751⟩,⟨true,1367178⟩⟩,
        ⟨⟨false,155904⟩,⟨false,157161⟩⟩, ⟨⟨true,17976⟩,⟨true,17783⟩⟩,
        ⟨⟨false,2009⟩,⟨false,2079⟩⟩, ⟨⟨true,261⟩,⟨true,206⟩⟩], [
        ⟨⟨false,5683254103424⟩,⟨false,5690119640439⟩⟩,
        ⟨⟨true,643596675056⟩,⟨true,642313381051⟩⟩,
        ⟨⟨false,72690938489⟩,⟨false,72894354227⟩⟩, ⟨⟨true,8267151043⟩,⟨true,8237418262⟩⟩,
        ⟨⟨false,934701151⟩,⟨false,938843188⟩⟩, ⟨⟨true,106757415⟩,⟨true,106198328⟩⟩,
        ⟨⟨false,12081399⟩,⟨false,12155228⟩⟩, ⟨⟨true,1385745⟩,⟨true,1376127⟩⟩,
        ⟨⟨false,156926⟩,⟨false,158191⟩⟩, ⟨⟨true,18097⟩,⟨true,17903⟩⟩,
        ⟨⟨false,2022⟩,⟨false,2095⟩⟩, ⟨⟨true,262⟩,⟨true,210⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9251604922752⟩,⟨false,9262251305728⟩⟩, [
        ⟨⟨false,9197995934661⟩,⟨false,9208657354331⟩⟩,
        ⟨⟨true,989914477276⟩,⟨true,987958714354⟩⟩,
        ⟨⟨false,106735267104⟩,⟨false,107034868764⟩⟩,
        ⟨⟨true,11637879183⟩,⟨true,11595655182⟩⟩, ⟨⟨false,1266444628⟩,⟨false,1272122209⟩⟩,
        ⟨⟨true,139755692⟩,⟨true,139014353⟩⟩, ⟨⟨false,15331706⟩,⟨false,15426668⟩⟩,
        ⟨⟨true,1710482⟩,⟨true,1698421⟩⟩, ⟨⟨false,188905⟩,⟨false,190475⟩⟩,
        ⟨⟨true,21326⟩,⟨true,21056⟩⟩, ⟨⟨false,2313⟩,⟨false,2440⟩⟩, ⟨⟨true,321⟩,⟨true,213⟩⟩], [
        ⟨⟨false,9251604922752⟩,⟨false,9262251305728⟩⟩,
        ⟨⟨true,995741941694⟩,⟨true,993782917711⟩⟩,
        ⟨⟨false,107371386424⟩,⟨false,107671882995⟩⟩,
        ⟨⟨true,11707863937⟩,⟨true,11665482082⟩⟩, ⟨⟨false,1274145939⟩,⟨false,1279847556⟩⟩,
        ⟨⟨true,140612270⟩,⟨true,139867528⟩⟩, ⟨⟨false,15426612⟩,⟨false,15522052⟩⟩,
        ⟨⟨true,1721140⟩,⟨true,1709025⟩⟩, ⟨⟨false,190094⟩,⟨false,191671⟩⟩,
        ⟨⟨true,21464⟩,⟨true,21192⟩⟩, ⟨⟨false,2326⟩,⟨false,2457⟩⟩, ⟨⟨true,322⟩,⟨true,217⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11471913113303⟩,⟨false,11484582521941⟩⟩, [
        ⟨⟨false,11410472151969⟩,⟨false,11423162587765⟩⟩,
        ⟨⟨true,1175859138209⟩,⟨true,1173554277438⟩⟩,
        ⟨⟨false,122342992724⟩,⟨false,122687282071⟩⟩,
        ⟨⟨true,12958725529⟩,⟨true,12911417441⟩⟩, ⟨⟨false,1377633402⟩,⟨false,1383854009⟩⟩,
        ⟨⟨true,149229684⟩,⟨true,148432533⟩⟩, ⟨⟨false,16131292⟩,⟨false,16231866⟩⟩,
        ⟨⟨true,1779085⟩,⟨true,1766441⟩⟩, ⟨⟨false,194689⟩,⟨false,196351⟩⟩,
        ⟨⟨true,21852⟩,⟨true,21527⟩⟩, ⟨⟨false,2330⟩,⟨false,2508⟩⟩, ⟨⟨true,353⟩,⟨true,197⟩⟩], [
        ⟨⟨false,11471913113303⟩,⟨false,11484582521941⟩⟩,
        ⟨⟨true,1182347013598⟩,⟨true,1180038736412⟩⟩,
        ⟨⟨false,123034907508⟩,⟨false,123380161702⟩⟩,
        ⟨⟨true,13033447269⟩,⟨true,12985970508⟩⟩, ⟨⟨false,1385735963⟩,⟨false,1391981951⟩⟩,
        ⟨⟨true,150120554⟩,⟨true,149319852⟩⟩, ⟨⟨false,16229105⟩,⟨false,16330180⟩⟩,
        ⟨⟨true,1789995⟩,⟨true,1777294⟩⟩, ⟨⟨false,195894⟩,⟨false,197570⟩⟩,
        ⟨⟨true,21991⟩,⟨true,21664⟩⟩, ⟨⟨false,2344⟩,⟨false,2525⟩⟩, ⟨⟨true,354⟩,⟨true,201⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12841010119109⟩,⟨false,12854723900111⟩⟩, [
        ⟨⟨false,12776276890354⟩,⟨false,12790015472308⟩⟩,
        ⟨⟨true,1270537629127⟩,⟨true,1268055036334⟩⟩,
        ⟨⟨false,128905821649⟩,⟨false,129269930836⟩⟩,
        ⟨⟨true,13418066565⟩,⟨true,13368843869⟩⟩, ⟨⟨false,1409628629⟩,⟨false,1416021329⟩⟩,
        ⟨⟨true,151490145⟩,⟨true,150678145⟩⟩, ⟨⟨false,16289411⟩,⟨false,16391258⟩⟩,
        ⟨⟨true,1790376⟩,⟨true,1777594⟩⟩, ⟨⟨false,195457⟩,⟨false,197176⟩⟩,
        ⟨⟨true,21933⟩,⟨true,21560⟩⟩, ⟨⟨false,2314⟩,⟨false,2540⟩⟩, ⟨⟨true,385⟩,⟨true,181⟩⟩], [
        ⟨⟨false,12841010119109⟩,⟨false,12854723900111⟩⟩,
        ⟨⟨true,1277254980213⟩,⟨true,1274768966248⟩⟩,
        ⟨⟨false,129613787154⟩,⟨false,129978880654⟩⟩,
        ⟨⟨true,13493917592⟩,⟨true,13444523484⟩⟩, ⟨⟨false,1417810519⟩,⟨false,1424228892⟩⟩,
        ⟨⟨true,152386644⟩,⟨true,151571070⟩⟩, ⟨⟨false,16387623⟩,⟨false,16489973⟩⟩,
        ⟨⟨true,1801315⟩,⟨true,1788475⟩⟩, ⟨⟨false,196663⟩,⟨false,198396⟩⟩,
        ⟨⟨true,22073⟩,⟨true,21697⟩⟩, ⟨⟨false,2328⟩,⟨false,2557⟩⟩, ⟨⟨true,386⟩,⟨true,185⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13677634319315⟩,⟨false,13691862261139⟩⟩, [
        ⟨⟨false,13611653024903⟩,⟨false,13625907827549⟩⟩,
        ⟨⟨true,1316078808880⟩,⟨true,1313506980128⟩⟩,
        ⟨⟨false,131393826530⟩,⟨false,131766265577⟩⟩,
        ⟨⟨true,13555712410⟩,⟨true,13505835888⟩⟩, ⟨⟨false,1417214177⟩,⟨false,1423654224⟩⟩,
        ⟨⟨true,151915733⟩,⟨true,151100428⟩⟩, ⟨⟨false,16313026⟩,⟨false,16415126⟩⟩,
        ⟨⟨true,1791743⟩,⟨true,1778899⟩⟩, ⟨⟨false,195507⟩,⟨false,197276⟩⟩,
        ⟨⟨true,21965⟩,⟨true,21544⟩⟩, ⟨⟨false,2298⟩,⟨false,2572⟩⟩, ⟨⟨true,417⟩,⟨true,165⟩⟩], [
        ⟨⟨false,13677634319315⟩,⟨false,13691862261139⟩⟩,
        ⟨⟨true,1322864864793⟩,⟨true,1320289629882⟩⟩,
        ⟨⟨false,132105597217⟩,⟨false,132479025341⟩⟩,
        ⟨⟨true,13631775862⟩,⟨true,13581727342⟩⟩, ⟨⟨false,1425407923⟩,⟨false,1431873692⟩⟩,
        ⟨⟨true,152812903⟩,⟨true,151994018⟩⟩, ⟨⟨false,16411276⟩,⟨false,16513877⟩⟩,
        ⟨⟨true,1802685⟩,⟨true,1789782⟩⟩, ⟨⟨false,196713⟩,⟨false,198496⟩⟩,
        ⟨⟨true,22105⟩,⟨true,21681⟩⟩, ⟨⟨false,2312⟩,⟨false,2589⟩⟩, ⟨⟨true,418⟩,⟨true,169⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14184277108813⟩,⟨false,14198741343402⟩⟩, [
        ⟨⟨false,14117893995593⟩,⟨false,14132386057692⟩⟩,
        ⟨⟨true,1336140814491⟩,⟨true,1333524506760⟩⟩,
        ⟨⟨false,132194548120⟩,⟨false,132570222550⟩⟩,
        ⟨⟨true,13588286389⟩,⟨true,13538217974⟩⟩, ⟨⟨false,1418537209⟩,⟨false,1424987710⟩⟩,
        ⟨⟨true,151970861⟩,⟨true,151154982⟩⟩, ⟨⟨false,16315277⟩,⟨false,16417447⟩⟩,
        ⟨⟨true,1791865⟩,⟨true,1778970⟩⟩, ⟨⟨false,195491⟩,⟨false,197308⟩⟩,
        ⟨⟨true,21997⟩,⟨true,21528⟩⟩, ⟨⟨false,2282⟩,⟨false,2604⟩⟩, ⟨⟨true,449⟩,⟨true,149⟩⟩], [
        ⟨⟨false,14184277108813⟩,⟨false,14198741343402⟩⟩,
        ⟨⟨true,1342943112227⟩,⟨true,1340323406330⟩⟩,
        ⟨⟨false,132906982723⟩,⟨false,133283647216⟩⟩,
        ⟨⟨true,13664377320⟩,⟨true,13614136810⟩⟩, ⟨⟨false,1426732093⟩,⟨false,1433208327⟩⟩,
        ⟨⟨true,152868079⟩,⟨true,152048620⟩⟩, ⟨⟨false,16413528⟩,⟨false,16516199⟩⟩,
        ⟨⟨true,1802807⟩,⟨true,1789853⟩⟩, ⟨⟨false,196697⟩,⟨false,198528⟩⟩,
        ⟨⟨true,22137⟩,⟨true,21665⟩⟩, ⟨⟨false,2296⟩,⟨false,2621⟩⟩, ⟨⟨true,450⟩,⟨true,153⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14488329588368⟩,⟨false,14502890599208⟩⟩, [
        ⟨⟨false,14421851327567⟩,⟨false,14436440528306⟩⟩,
        ⟨⟨true,1343636953076⟩,⟨true,1340998371190⟩⟩,
        ⟨⟨false,132383903228⟩,⟨false,132760667258⟩⟩,
        ⟨⟨true,13593255145⟩,⟨true,13543144116⟩⟩, ⟨⟨false,1418668310⟩,⟨false,1425120372⟩⟩,
        ⟨⟨true,151974489⟩,⟨true,151158523⟩⟩, ⟨⟨false,16315352⟩,⟨false,16417571⟩⟩,
        ⟨⟨true,1791897⟩,⟨true,1778954⟩⟩, ⟨⟨false,195475⟩,⟨false,197340⟩⟩,
        ⟨⟨true,22029⟩,⟨true,21512⟩⟩, ⟨⟨false,2266⟩,⟨false,2636⟩⟩, ⟨⟨true,481⟩,⟨true,133⟩⟩], [
        ⟨⟨false,14488329588368⟩,⟨false,14502890599208⟩⟩,
        ⟨⟨true,1350441724016⟩,⟨true,1347799745875⟩⟩,
        ⟨⟨false,133096403708⟩,⟨false,133474157958⟩⟩,
        ⟨⟨true,13669347876⟩,⟨true,13619064739⟩⟩, ⟨⟨false,1426863244⟩,⟨false,1433341039⟩⟩,
        ⟨⟨true,152871710⟩,⟨true,152052162⟩⟩, ⟨⟨false,16413603⟩,⟨false,16516323⟩⟩,
        ⟨⟨true,1802839⟩,⟨true,1789837⟩⟩, ⟨⟨false,196681⟩,⟨false,198560⟩⟩,
        ⟨⟨true,22169⟩,⟨true,21649⟩⟩, ⟨⟨false,2280⟩,⟨false,2653⟩⟩, ⟨⟨true,482⟩,⟨true,137⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14669159583762⟩,⟨false,14683751383126⟩⟩, [
        ⟨⟨false,14602671298188⟩,⟨false,14617291362280⟩⟩,
        ⟨⟨true,1345375282851⟩,⟨true,1342725289666⟩⟩,
        ⟨⟨false,132403753913⟩,⟨false,132780764374⟩⟩,
        ⟨⟨true,13593510801⟩,⟨true,13543395112⟩⟩, ⟨⟨false,1418671644⟩,⟨false,1425123827⟩⟩,
        ⟨⟨true,151974564⟩,⟨true,151158549⟩⟩, ⟨⟨false,16315336⟩,⟨false,16417603⟩⟩,
        ⟨⟨true,1791929⟩,⟨true,1778938⟩⟩, ⟨⟨false,195459⟩,⟨false,197372⟩⟩,
        ⟨⟨true,22061⟩,⟨true,21496⟩⟩, ⟨⟨false,2250⟩,⟨false,2668⟩⟩, ⟨⟨true,513⟩,⟨true,117⟩⟩], [
        ⟨⟨false,14669159583762⟩,⟨false,14683751383126⟩⟩,
        ⟨⟨true,1352180180446⟩,⟨true,1349526791033⟩⟩,
        ⟨⟨false,133116256083⟩,⟨false,133494256780⟩⟩,
        ⟨⟨true,13669603558⟩,⟨true,13619315760⟩⟩, ⟨⟨false,1426866578⟩,⟨false,1433344495⟩⟩,
        ⟨⟨true,152871785⟩,⟨true,152052188⟩⟩, ⟨⟨false,16413587⟩,⟨false,16516355⟩⟩,
        ⟨⟨true,1802871⟩,⟨true,1789821⟩⟩, ⟨⟨false,196665⟩,⟨false,198592⟩⟩,
        ⟨⟨true,22201⟩,⟨true,21633⟩⟩, ⟨⟨false,2264⟩,⟨false,2685⟩⟩, ⟨⟨true,514⟩,⟨true,121⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14775730216058⟩,⟨false,14790339160231⟩⟩, [
        ⟨⟨false,14709239273510⟩,⟨false,14723876511853⟩⟩,
        ⟨⟨true,1344787743980⟩,⟨true,1342131234778⟩⟩,
        ⟨⟨false,132408998102⟩,⟨false,132786088958⟩⟩,
        ⟨⟨true,13593458182⟩,⟨true,13543341315⟩⟩, ⟨⟨false,1418672192⟩,⟨false,1425124436⟩⟩,
        ⟨⟨true,151974577⟩,⟨true,151158514⟩⟩, ⟨⟨false,16315320⟩,⟨false,16417635⟩⟩,
        ⟨⟨true,1791946⟩,⟨true,1778907⟩⟩, ⟨⟨false,195443⟩,⟨false,197404⟩⟩,
        ⟨⟨true,22078⟩,⟨true,21465⟩⟩, ⟨⟨false,2234⟩,⟨false,2700⟩⟩, ⟨⟨true,530⟩,⟨true,86⟩⟩], [
        ⟨⟨false,14775730216058⟩,⟨false,14790339160231⟩⟩,
        ⟨⟨true,1351592614845⟩,⟨true,1348932709670⟩⟩,
        ⟨⟨false,133121500559⟩,⟨false,133499581654⟩⟩,
        ⟨⟨true,13669550937⟩,⟨true,13619261960⟩⟩, ⟨⟨false,1426867126⟩,⟨false,1433345104⟩⟩,
        ⟨⟨true,152871798⟩,⟨true,152052153⟩⟩, ⟨⟨false,16413571⟩,⟨false,16516387⟩⟩,
        ⟨⟨true,1802888⟩,⟨true,1789790⟩⟩, ⟨⟨false,196649⟩,⟨false,198624⟩⟩,
        ⟨⟨true,22218⟩,⟨true,21602⟩⟩, ⟨⟨false,2248⟩,⟨false,2717⟩⟩, ⟨⟨true,531⟩,⟨true,90⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14837966458310⟩,⟨false,14852595293533⟩⟩, [
        ⟨⟨false,14771461483223⟩,⟨false,14786118688057⟩⟩,
        ⟨⟨true,1343498419035⟩,⟨true,1340837663259⟩⟩,
        ⟨⟨false,132436901656⟩,⟨false,132814157355⟩⟩,
        ⟨⟨true,13592829965⟩,⟨true,13542707598⟩⟩, ⟨⟨false,1418686818⟩,⟨false,1425139269⟩⟩,
        ⟨⟨true,151974252⟩,⟨true,151158134⟩⟩, ⟨⟨false,16315307⟩,⟨false,16417670⟩⟩,
        ⟨⟨true,1791962⟩,⟨true,1778875⟩⟩, ⟨⟨false,195427⟩,⟨false,197436⟩⟩,
        ⟨⟨true,22094⟩,⟨true,21433⟩⟩, ⟨⟨false,2218⟩,⟨false,2732⟩⟩, ⟨⟨true,546⟩,⟨true,54⟩⟩], [
        ⟨⟨false,14837966458310⟩,⟨false,14852595293533⟩⟩,
        ⟨⟨true,1350302973933⟩,⟨true,1347638823064⟩⟩,
        ⟨⟨false,133149411479⟩,⟨false,133527657418⟩⟩,
        ⟨⟨true,13668922541⟩,⟨true,13618628064⟩⟩, ⟨⟨false,1426881756⟩,⟨false,1433359941⟩⟩,
        ⟨⟨true,152871473⟩,⟨true,152051772⟩⟩, ⟨⟨false,16413558⟩,⟨false,16516422⟩⟩,
        ⟨⟨true,1802904⟩,⟨true,1789758⟩⟩, ⟨⟨false,196633⟩,⟨false,198656⟩⟩,
        ⟨⟨true,22234⟩,⟨true,21570⟩⟩, ⟨⟨false,2232⟩,⟨false,2749⟩⟩, ⟨⟨true,547⟩,⟨true,58⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14873984776480⟩,⟨false,14888631007050⟩⟩, [
        ⟨⟨false,14807456021097⟩,⟨false,14822130697199⟩⟩,
        ⟨⟨true,1342202151169⟩,⟨true,1339538509745⟩⟩,
        ⟨⟨false,132484274927⟩,⟨false,132861720341⟩⟩,
        ⟨⟨true,13591073444⟩,⟨true,13540941101⟩⟩, ⟨⟨false,1418752835⟩,⟨false,1425205814⟩⟩,
        ⟨⟨true,151971759⟩,⟨true,151155572⟩⟩, ⟨⟨false,16315381⟩,⟨false,16417794⟩⟩,
        ⟨⟨true,1791978⟩,⟨true,1778843⟩⟩, ⟨⟨false,195411⟩,⟨false,197468⟩⟩,
        ⟨⟨true,22110⟩,⟨true,21401⟩⟩, ⟨⟨false,2202⟩,⟨false,2764⟩⟩, ⟨⟨true,562⟩,⟨true,22⟩⟩], [
        ⟨⟨false,14873984776480⟩,⟨false,14888631007050⟩⟩,
        ⟨⟨true,1349005824408⟩,⟨true,1346338789075⟩⟩,
        ⟨⟨false,133196817898⟩,⟨false,133575253562⟩⟩,
        ⟨⟨true,13667164756⟩,⟨true,13616860299⟩⟩, ⟨⟨false,1426947823⟩,⟨false,1433426536⟩⟩,
        ⟨⟨true,152868979⟩,⟨true,152049207⟩⟩, ⟨⟨false,16413632⟩,⟨false,16516546⟩⟩,
        ⟨⟨true,1802920⟩,⟨true,1789726⟩⟩, ⟨⟨false,196617⟩,⟨false,198688⟩⟩,
        ⟨⟨true,22250⟩,⟨true,21538⟩⟩, ⟨⟨false,2216⟩,⟨false,2781⟩⟩, ⟨⟨true,563⟩,⟨true,26⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14894642275631⟩,⟨false,14909301952949⟩⟩, [
        ⟨⟨false,14828085990433⟩,⟨false,14842774171769⟩⟩,
        ⟨⟨true,1341142030586⟩,⟨true,1338476383321⟩⟩,
        ⟨⟨false,132539149069⟩,⟨false,132916773171⟩⟩,
        ⟨⟨true,13588212175⟩,⟨true,13538066763⟩⟩, ⟨⟨false,1418903088⟩,⟨false,1425356984⟩⟩,
        ⟨⟨true,151963833⟩,⟨true,151147543⟩⟩, ⟨⟨false,16315780⟩,⟨false,16418244⟩⟩,
        ⟨⟨true,1791980⟩,⟨true,1778796⟩⟩, ⟨⟨false,195395⟩,⟨false,197500⟩⟩,
        ⟨⟨true,22126⟩,⟨true,21369⟩⟩, ⟨⟨false,2186⟩,⟨false,2796⟩⟩, ⟨⟨true,578⟩,⟨false,10⟩⟩], [
        ⟨⟨false,14894642275631⟩,⟨false,14909301952949⟩⟩,
        ⟨⟨true,1347944268402⟩,⟨true,1345275228280⟩⟩,
        ⟨⟨false,133251767431⟩,⟨false,133630381822⟩⟩,
        ⟨⟨true,13664299500⟩,⟨true,13613981967⟩⟩, ⟨⟨false,1427098289⟩,⟨false,1433577919⟩⟩,
        ⟨⟨true,152861044⟩,⟨true,152041168⟩⟩, ⟨⟨false,16414031⟩,⟨false,16516996⟩⟩,
        ⟨⟨true,1802922⟩,⟨true,1789679⟩⟩, ⟨⟨false,196601⟩,⟨false,198720⟩⟩,
        ⟨⟨true,22266⟩,⟨true,21506⟩⟩, ⟨⟨false,2200⟩,⟨false,2813⟩⟩, ⟨⟨true,579⟩,⟨false,6⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14906383308434⟩,⟨false,14921052655043⟩⟩, [
        ⟨⟨false,14839800651617⟩,⟨false,14854498540377⟩⟩,
        ⟨⟨true,1340358987053⟩,⟨true,1337691913228⟩⟩,
        ⟨⟨false,132591717440⟩,⟨false,132969494668⟩⟩,
        ⟨⟨true,13584667588⟩,⟨true,13534507964⟩⟩, ⟨⟨false,1419143127⟩,⟨false,1425598269⟩⟩,
        ⟨⟨true,151947528⟩,⟨true,151131092⟩⟩, ⟨⟨false,16316875⟩,⟨false,16419390⟩⟩,
        ⟨⟨true,1791928⟩,⟨true,1778696⟩⟩, ⟨⟨false,195379⟩,⟨false,197532⟩⟩,
        ⟨⟨true,22142⟩,⟨true,21337⟩⟩, ⟨⟨false,2170⟩,⟨false,2828⟩⟩, ⟨⟨true,594⟩,⟨false,42⟩⟩], [
        ⟨⟨false,14906383308434⟩,⟨false,14921052655043⟩⟩,
        ⟨⟨true,1347159446632⟩,⟨true,1344488980639⟩⟩,
        ⟨⟨false,133304456229⟩,⟨false,133683223835⟩⟩,
        ⟨⟨true,13660746720⟩,⟨true,13610414961⟩⟩, ⟨⟨false,1427338888⟩,⟨false,1433819764⟩⟩,
        ⟨⟨true,152844702⟩,⟨true,152024680⟩⟩, ⟨⟨false,16415126⟩,⟨false,16518145⟩⟩,
        ⟨⟨true,1802870⟩,⟨true,1789579⟩⟩, ⟨⟨false,196585⟩,⟨false,198752⟩⟩,
        ⟨⟨true,22282⟩,⟨true,21474⟩⟩, ⟨⟨false,2184⟩,⟨false,2845⟩⟩, ⟨⟨true,595⟩,⟨false,38⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14912996469530⟩,⟨false,14927672434511⟩⟩, [
        ⟨⟨false,14846391304280⟩,⟨false,14861095832693⟩⟩,
        ⟨⟨true,1339816052648⟩,⟨true,1337147969087⟩⟩,
        ⟨⟨false,132636573704⟩,⟨false,133014474680⟩⟩,
        ⟨⟨true,13580950896⟩,⟨true,13530777475⟩⟩, ⟨⟨false,1419451979⟩,⟨false,1425908576⟩⟩,
        ⟨⟨true,151921808⟩,⟨true,151105183⟩⟩, ⟨⟨false,16319002⟩,⟨false,16421580⟩⟩,
        ⟨⟨true,1791772⟩,⟨true,1778490⟩⟩, ⟨⟨false,195370⟩,⟨false,197571⟩⟩,
        ⟨⟨true,22158⟩,⟨true,21305⟩⟩, ⟨⟨false,2154⟩,⟨false,2860⟩⟩, ⟨⟨true,610⟩,⟨false,74⟩⟩], [
        ⟨⟨false,14912996469530⟩,⟨false,14927672434511⟩⟩,
        ⟨⟨true,1346614647155⟩,⟨true,1343943171523⟩⟩,
        ⟨⟨false,133349467475⟩,⟨false,133728358980⟩⟩,
        ⟨⟨true,13657017108⟩,⟨true,13606671531⟩⟩, ⟨⟨false,1427648819⟩,⟨false,1434131153⟩⟩,
        ⟨⟨true,152818893⟩,⟨true,151998681⟩⟩, ⟨⟨false,16417261⟩,⟨false,16520343⟩⟩,
        ⟨⟨true,1802713⟩,⟨true,1789371⟩⟩, ⟨⟨false,196576⟩,⟨false,198791⟩⟩,
        ⟨⟨true,22298⟩,⟨true,21442⟩⟩, ⟨⟨false,2168⟩,⟨false,2877⟩⟩, ⟨⟨true,611⟩,⟨false,70⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14916687827333⟩,⟨false,14931368157964⟩⟩, [
        ⟨⟨false,14850064914203⟩,⟨false,14864773817928⟩⟩,
        ⟨⟨true,1339456052780⟩,⟨true,1336787267379⟩⟩,
        ⟨⟨false,132671925568⟩,⟨false,133049922901⟩⟩,
        ⟨⟨true,13577472211⟩,⟨true,13527286373⟩⟩, ⟨⟨false,1419794992⟩,⟨false,1426253125⟩⟩,
        ⟨⟨true,151887936⟩,⟨true,151071088⟩⟩, ⟨⟨false,16322335⟩,⟨false,16424981⟩⟩,
        ⟨⟨true,1791463⟩,⟨true,1778130⟩⟩, ⟨⟨false,195379⟩,⟨false,197628⟩⟩,
        ⟨⟨true,22174⟩,⟨true,21273⟩⟩, ⟨⟨false,2138⟩,⟨false,2892⟩⟩, ⟨⟨true,626⟩,⟨false,106⟩⟩], [
        ⟨⟨false,14916687827333⟩,⟨false,14931368157964⟩⟩,
        ⟨⟨true,1346252900801⟩,⟨true,1343580722900⟩⟩,
        ⟨⟨false,133384991565⟩,⟨false,133763979604⟩⟩,
        ⟨⟨true,13653521405⟩,⟨true,13603163380⟩⟩, ⟨⟨false,1427993516⟩,⟨false,1434477395⟩⟩,
        ⟨⟨true,152784852⟩,⟨true,151964419⟩⟩, ⟨⟨false,16420610⟩,⟨false,16523761⟩⟩,
        ⟨⟨true,1802403⟩,⟨true,1789010⟩⟩, ⟨⟨false,196585⟩,⟨false,198848⟩⟩,
        ⟨⟨true,22314⟩,⟨true,21410⟩⟩, ⟨⟨false,2152⟩,⟨false,2909⟩⟩, ⟨⟨true,627⟩,⟨false,102⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14918729741231⟩,⟨false,14933412867613⟩⟩, [
        ⟨⟨false,14852093633603⟩,⟨false,14866805335722⟩⟩,
        ⟨⟨true,1339225402625⟩,⟨true,1336556139589⟩⟩,
        ⟨⟨false,132698189595⟩,⟨false,133076259825⟩⟩,
        ⟨⟨true,13574476907⟩,⟨true,13524280521⟩⟩, ⟨⟨false,1420137114⟩,⟨false,1426596743⟩⟩,
        ⟨⟨true,151848816⟩,⟨true,151031725⟩⟩, ⟨⟨false,16326797⟩,⟨false,16429515⟩⟩,
        ⟨⟨true,1790972⟩,⟨true,1777588⟩⟩, ⟨⟨false,195414⟩,⟨false,197712⟩⟩,
        ⟨⟨true,22190⟩,⟨true,21241⟩⟩, ⟨⟨false,2122⟩,⟨false,2924⟩⟩, ⟨⟨true,642⟩,⟨false,138⟩⟩], [
        ⟨⟨false,14918729741231⟩,⟨false,14933412867613⟩⟩,
        ⟨⟨true,1346020745829⟩,⟨true,1343348089520⟩⟩,
        ⟨⟨false,133411427484⟩,⟨false,133790488632⟩⟩,
        ⟨⟨true,13650506434⟩,⟨true,13600137822⟩⟩, ⟨⟨false,1428337892⟩,⟨false,1434823271⟩⟩,
        ⟨⟨true,152745475⟩,⟨true,151924796⟩⟩, ⟨⟨false,16425100⟩,⟨false,16528326⟩⟩,
        ⟨⟨true,1801909⟩,⟨true,1788465⟩⟩, ⟨⟨false,196621⟩,⟨false,198933⟩⟩,
        ⟨⟨true,22330⟩,⟨true,21378⟩⟩, ⟨⟨false,2136⟩,⟨false,2941⟩⟩, ⟨⟨true,643⟩,⟨false,134⟩⟩,
        ⟨⟨true,240⟩,⟨false,535⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,785365448411⟩,⟨true,775548380306⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,785365448411⟩,⟨true,775548380306⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z16B0
