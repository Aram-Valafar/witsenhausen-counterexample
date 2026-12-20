import Discharge.CalEarly.P3Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z10B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z10D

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

private def midA : Iv := ⟨⟨false,22377383460829⟩,⟨false,22379423225731⟩⟩
private def halfA : Iv := ⟨⟨false,4005581698611⟩,⟨false,4005645129746⟩⟩
private def midB : Iv := ⟨⟨false,30577510193928⟩,⟨false,30578561791947⟩⟩
private def halfB : Iv := ⟨⟨false,4193493436469⟩,⟨false,4194545034488⟩⟩
private def midDiff : Iv := ⟨⟨true,8200126733102⟩,⟨true,8199138566214⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132780768656⟩,⟨true,4132728588014⟩⟩,
    ⟨⟨false,131909584452⟩,⟨false,131910514946⟩⟩, ⟨⟨false,1166048358⟩,⟨false,1166139304⟩⟩,
    ⟨⟨true,13630847⟩,⟨true,13630713⟩⟩, ⟨⟨true,1034805⟩,⟨true,1034713⟩⟩,
    ⟨⟨false,11003⟩,⟨false,11007⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132725020273⟩,⟨false,4132784372471⟩⟩,
    ⟨⟨false,133511166509⟩,⟨false,133547202626⟩⟩, ⟨⟨false,1487384152⟩,⟨false,1488058522⟩⟩,
    ⟨⟨true,13027739⟩,⟨true,13014747⟩⟩, ⟨⟨true,1367117⟩,⟨true,1365815⟩⟩,
    ⟨⟨false,6348⟩,⟨false,6372⟩⟩, ⟨⟨false,2155⟩,⟨false,2163⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1761400282916⟩,⟨false,1761976575484⟩⟩, [
        ⟨⟨false,1750357200145⟩,⟨false,1750938682858⟩⟩,
        ⟨⟨true,196242798808⟩,⟨true,196087856573⟩⟩,
        ⟨⟨false,21997423042⟩,⟨false,22025102966⟩⟩, ⟨⟨true,2475362046⟩,⟨true,2471070314⟩⟩,
        ⟨⟨false,277961566⟩,⟨false,278580236⟩⟩, ⟨⟨true,31393966⟩,⟨true,31308618⟩⟩,
        ⟨⟨false,3531130⟩,⟨false,3542585⟩⟩, ⟨⟨true,400294⟩,⟨true,398760⟩⟩,
        ⟨⟨false,45077⟩,⟨false,45303⟩⟩, ⟨⟨true,5155⟩,⟨true,5083⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1761400282916⟩,⟨false,1761976575484⟩⟩,
        ⟨⟨true,197483339212⟩,⟨true,197328386056⟩⟩,
        ⟨⟨false,22136966744⟩,⟨false,22164716123⟩⟩, ⟨⟨true,2491095561⟩,⟨true,2486788164⟩⟩,
        ⟨⟨false,279734321⟩,⟨false,280355657⟩⟩, ⟨⟨true,31594576⟩,⟨true,31508818⟩⟩,
        ⟨⟨false,3553767⟩,⟨false,3565282⟩⟩, ⟨⟨true,402862⟩,⟨true,401322⟩⟩,
        ⟨⟨false,45365⟩,⟨false,45594⟩⟩, ⟨⟨true,5187⟩,⟨true,5117⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3050145508040⟩,⟨false,3051094554595⟩⟩, [
        ⟨⟨false,3032972117555⟩,⟨false,3033930155460⟩⟩,
        ⟨⟨true,321420262267⟩,⟨true,321162857809⟩⟩,
        ⟨⟨false,34216543757⟩,⟨false,34260819287⟩⟩, ⟨⟨true,3673551160⟩,⟨true,3666974516⟩⟩,
        ⟨⟨false,395216190⟩,⟨false,396125285⟩⟩, ⟨⟨true,42945921⟩,⟨true,42825342⟩⟩,
        ⟨⟨false,4664249⟩,⟨false,4679875⟩⟩, ⟨⟨true,512465⟩,⟨true,510423⟩⟩,
        ⟨⟨false,56081⟩,⟨false,56404⟩⟩, ⟨⟨true,6274⟩,⟨true,6149⟩⟩,
        ⟨⟨false,639⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3050145508040⟩,⟨false,3051094554595⟩⟩,
        ⟨⟨true,323260749868⟩,⟨true,323003374562⟩⟩,
        ⟨⟨false,34414914772⟩,⟨false,34459289157⟩⟩, ⟨⟨true,3695068973⟩,⟨true,3688470425⟩⟩,
        ⟨⟨false,397557455⟩,⟨false,398470166⟩⟩, ⟨⟨true,43202694⟩,⟨true,43081572⟩⟩,
        ⟨⟨false,4692418⟩,⟨false,4708119⟩⟩, ⟨⟨true,515583⟩,⟨true,513534⟩⟩,
        ⟨⟨false,56424⟩,⟨false,56747⟩⟩, ⟨⟨true,6312⟩,⟨true,6188⟩⟩,
        ⟨⟨false,640⟩,⟨false,744⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3985284238843⟩,⟨false,3986468326709⟩⟩, [
        ⟨⟨false,3964888382542⟩,⟨false,3966084069803⟩⟩,
        ⟨⟨true,398775863487⟩,⟨true,398451011458⟩⟩,
        ⟨⟨false,40642801670⟩,⟨false,40696770994⟩⟩, ⟨⟨true,4210379907⟩,⟨true,4202644825⟩⟩,
        ⟨⟨false,439978560⟩,⟨false,441014600⟩⟩, ⟨⟨true,46708755⟩,⟨true,46574922⟩⟩,
        ⟨⟨false,4979072⟩,⟨false,4996062⟩⟩, ⟨⟨true,539109⟩,⟨true,536905⟩⟩,
        ⟨⟨false,58293⟩,⟨false,58676⟩⟩, ⟨⟨true,6488⟩,⟨true,6312⟩⟩,
        ⟨⟨false,630⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3985284238843⟩,⟨false,3986468326709⟩⟩,
        ⟨⟨true,400884925218⟩,⟨true,400560143521⟩⟩,
        ⟨⟨false,40863619233⟩,⟨false,40917699095⟩⟩, ⟨⟨true,4233780285⟩,⟨true,4226021022⟩⟩,
        ⟨⟨false,442477710⟩,⟨false,443517661⟩⟩, ⟨⟨true,46978852⟩,⟨true,46844437⟩⟩,
        ⟨⟨false,5008361⟩,⟨false,5025431⟩⟩, ⟨⟨true,542323⟩,⟨true,540111⟩⟩,
        ⟨⟨false,58644⟩,⟨false,59027⟩⟩, ⟨⟨true,6527⟩,⟨true,6352⟩⟩,
        ⟨⟨false,631⟩,⟨false,784⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4658237632086⟩,⟨false,4659565393001⟩⟩, [
        ⟨⟨false,4636266488483⟩,⟨false,4637607523635⟩⟩,
        ⟨⟨true,444665046492⟩,⟨true,444295869237⟩⟩,
        ⟨⟨false,43785221414⟩,⟨false,43844668497⟩⟩, ⟨⟨true,4427131001⟩,⟨true,4418845526⟩⟩,
        ⟨⟨false,454907599⟩,⟨false,455994046⟩⟩, ⟨⟨true,47747688⟩,⟨true,47609441⟩⟩,
        ⟨⟨false,5050993⟩,⟨false,5068383⟩⟩, ⟨⟨true,544179⟩,⟨true,541902⟩⟩,
        ⟨⟨false,58620⟩,⟨false,59052⟩⟩, ⟨⟨true,6537⟩,⟨true,6312⟩⟩,
        ⟨⟨false,614⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4658237632086⟩,⟨false,4659565393001⟩⟩,
        ⟨⟨true,446882461911⟩,⟨true,446513382762⟩⟩,
        ⟨⟨false,44013522957⟩,⟨false,44073084888⟩⟩, ⟨⟨true,4451050744⟩,⟨true,4442740341⟩⟩,
        ⟨⟨false,457442808⟩,⟨false,458533259⟩⟩, ⟨⟨true,48020312⟩,⟨true,47881475⟩⟩,
        ⟨⟨false,5080459⟩,⟨false,5097929⟩⟩, ⟨⟨true,547406⟩,⟨true,545121⟩⟩,
        ⟨⟨false,58971⟩,⟨false,59406⟩⟩, ⟨⟨true,6576⟩,⟨true,6352⟩⟩,
        ⟨⟨false,615⟩,⟨false,816⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5138516962641⟩,⟨false,5139929106463⟩⟩, [
        ⟨⟨false,5115851731338⟩,⟨false,5117278142721⟩⟩,
        ⟨⟨true,470383740529⟩,⟨true,469985411281⟩⟩,
        ⟨⟨false,45169901354⟩,⟨false,45232299845⟩⟩, ⟨⟨true,4502456689⟩,⟨true,4493933288⟩⟩,
        ⟨⟨false,459003248⟩,⟨false,460107122⟩⟩, ⟨⟨true,47973560⟩,⟨true,47834079⟩⟩,
        ⟨⟨false,5063363⟩,⟨false,5080871⟩⟩, ⟨⟨true,544895⟩,⟨true,542565⟩⟩,
        ⟨⟨false,58634⟩,⟨false,59114⟩⟩, ⟨⟨true,6569⟩,⟨true,6296⟩⟩,
        ⟨⟨false,598⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5138516962641⟩,⟨false,5139929106463⟩⟩,
        ⟨⟨true,472638780244⟩,⟨true,472240563512⟩⟩,
        ⟨⟨false,45400255906⟩,⟨false,45462770686⟩⟩, ⟨⟨true,4526489250⟩,⟨true,4517940714⟩⟩,
        ⟨⟨false,461544667⟩,⟨false,462652556⟩⟩, ⟨⟨true,48246529⟩,⟨true,48106458⟩⟩,
        ⟨⟨false,5092849⟩,⟨false,5110435⟩⟩, ⟨⟨true,548123⟩,⟨true,545784⟩⟩,
        ⟨⟨false,58985⟩,⟨false,59468⟩⟩, ⟨⟨true,6608⟩,⟨true,6336⟩⟩,
        ⟨⟨false,599⟩,⟨false,848⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5478457355430⟩,⟨false,5479916391046⟩⟩, [
        ⟨⟨false,5455532905947⟩,⟨false,5457006736370⟩⟩,
        ⟨⟨true,483575631815⟩,⟨true,483158052530⟩⟩,
        ⟨⟨false,45686867144⟩,⟨false,45750739486⟩⟩, ⟨⟨true,4523065556⟩,⟨true,4514453715⟩⟩,
        ⟨⟨false,459826516⟩,⟨false,460935224⟩⟩, ⟨⟨true,48007183⟩,⟨true,47867422⟩⟩,
        ⟨⟨false,5064704⟩,⟨false,5082271⟩⟩, ⟨⟨true,544975⟩,⟨true,542596⟩⟩,
        ⟨⟨false,58618⟩,⟨false,59146⟩⟩, ⟨⟨true,6601⟩,⟨true,6280⟩⟩,
        ⟨⟨false,582⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5478457355430⟩,⟨false,5479916391046⟩⟩,
        ⟨⟨true,485840955236⟩,⟨true,485423494044⟩⟩,
        ⟨⟨false,45917634499⟩,⟨false,45981623549⟩⟩, ⟨⟨true,4547114886⟩,⟨true,4538477870⟩⟩,
        ⟨⟨false,462368616⟩,⟨false,463481348⟩⟩, ⟨⟨true,48280182⟩,⟨true,48139829⟩⟩,
        ⟨⟨false,5094192⟩,⟨false,5111835⟩⟩, ⟨⟨true,548203⟩,⟨true,545815⟩⟩,
        ⟨⟨false,58969⟩,⟨false,59500⟩⟩, ⟨⟨true,6640⟩,⟨true,6320⟩⟩,
        ⟨⟨false,583⟩,⟨false,880⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5717079976830⟩,⟨false,5718562930444⟩⟩, [
        ⟨⟨false,5694084793660⟩,⟨false,5695582771594⟩⟩,
        ⟨⟨true,489295777415⟩,⟨true,488865392160⟩⟩,
        ⟨⟨false,45827763772⟩,⟨false,45892271869⟩⟩, ⟨⟨true,4526666921⟩,⟨true,4518030349⟩⟩,
        ⟨⟨false,459919510⟩,⟨false,461029128⟩⟩, ⟨⟨true,48009700⟩,⟨true,47869871⟩⟩,
        ⟨⟨false,5064747⟩,⟨false,5082362⟩⟩, ⟨⟨true,545007⟩,⟨true,542580⟩⟩,
        ⟨⟨false,58602⟩,⟨false,59178⟩⟩, ⟨⟨true,6633⟩,⟨true,6264⟩⟩,
        ⟨⟨false,566⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5717079976830⟩,⟨false,5718562930444⟩⟩,
        ⟨⟨true,491562895008⟩,⟨true,491132629110⟩⟩,
        ⟨⟨false,46058577815⟩,⟨false,46123202710⟩⟩, ⟨⟨true,4550717497⟩,⟨true,4542055743⟩⟩,
        ⟨⟨false,462461644⟩,⟨false,463575287⟩⟩, ⟨⟨true,48282701⟩,⟨true,48142278⟩⟩,
        ⟨⟨false,5094235⟩,⟨false,5111926⟩⟩, ⟨⟨true,548235⟩,⟨true,545799⟩⟩,
        ⟨⟨false,58953⟩,⟨false,59532⟩⟩, ⟨⟨true,6672⟩,⟨true,6304⟩⟩,
        ⟨⟨false,567⟩,⟨false,912⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5883199401110⟩,⟨false,5884692749240⟩⟩, [
        ⟨⟨false,5860195885996⟩,⟨false,5861704312565⟩⟩,
        ⟨⟨true,490799916776⟩,⟨true,490360922801⟩⟩,
        ⟨⟨false,45844282943⟩,⟨false,45908970971⟩⟩, ⟨⟨true,4526872230⟩,⟨true,4518232340⟩⟩,
        ⟨⟨false,459922109⟩,⟨false,461031821⟩⟩, ⟨⟨true,48009763⟩,⟨true,47869886⟩⟩,
        ⟨⟨false,5064731⟩,⟨false,5082394⟩⟩, ⟨⟨true,545039⟩,⟨true,542564⟩⟩,
        ⟨⟨false,58586⟩,⟨false,59210⟩⟩, ⟨⟨true,6665⟩,⟨true,6248⟩⟩,
        ⟨⟨false,550⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5883199401110⟩,⟨false,5884692749240⟩⟩,
        ⟨⟨true,493067136206⟩,⟨true,492628261570⟩⟩,
        ⟨⟨false,46075098303⟩,⟨false,46139903140⟩⟩, ⟨⟨true,4550922825⟩,⟨true,4542257751⟩⟩,
        ⟨⟨false,462464243⟩,⟨false,463577980⟩⟩, ⟨⟨true,48282764⟩,⟨true,48142293⟩⟩,
        ⟨⟨false,5094219⟩,⟨false,5111958⟩⟩, ⟨⟨true,548267⟩,⟨true,545783⟩⟩,
        ⟨⟨false,58937⟩,⟨false,59564⟩⟩, ⟨⟨true,6704⟩,⟨true,6288⟩⟩,
        ⟨⟨false,551⟩,⟨false,944⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5997888224654⟩,⟨false,5999388707175⟩⟩, [
        ⟨⟨false,5974881591070⟩,⟨false,5976397179389⟩⟩,
        ⟨⟨true,490119346070⟩,⟨true,489674478676⟩⟩,
        ⟨⟨false,45850452791⟩,⟨false,45915219968⟩⟩, ⟨⟨true,4526809148⟩,⟨true,4518168054⟩⟩,
        ⟨⟨false,459922780⟩,⟨false,461032556⟩⟩, ⟨⟨true,48009776⟩,⟨true,47869851⟩⟩,
        ⟨⟨false,5064715⟩,⟨false,5082426⟩⟩, ⟨⟨true,545056⟩,⟨true,542533⟩⟩,
        ⟨⟨false,58570⟩,⟨false,59242⟩⟩, ⟨⟨true,6682⟩,⟨true,6217⟩⟩,
        ⟨⟨false,534⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,5997888224654⟩,⟨false,5999388707175⟩⟩,
        ⟨⟨true,492386533522⟩,⟨true,491941785741⟩⟩,
        ⟨⟨false,46081268501⟩,⟨false,46146152490⟩⟩, ⟨⟨true,4550859739⟩,⟨true,4542193462⟩⟩,
        ⟨⟨false,462464914⟩,⟨false,463578715⟩⟩, ⟨⟨true,48282777⟩,⟨true,48142258⟩⟩,
        ⟨⟨false,5094203⟩,⟨false,5111990⟩⟩, ⟨⟨true,548284⟩,⟨true,545752⟩⟩,
        ⟨⟨false,58921⟩,⟨false,59596⟩⟩, ⟨⟨true,6721⟩,⟨true,6257⟩⟩,
        ⟨⟨false,535⟩,⟨false,976⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6076414058561⟩,⟨false,6077922722155⟩⟩, [
        ⟨⟨false,6053389311146⟩,⟨false,6054913158047⟩⟩,
        ⟨⟨true,488471514200⟩,⟨true,488022574143⟩⟩,
        ⟨⟨false,45886516991⟩,⟨false,45951446414⟩⟩, ⟨⟨true,4525989583⟩,⟨true,4517342813⟩⟩,
        ⟨⟨false,459942015⟩,⟨false,461052000⟩⟩, ⟨⟨true,48009334⟩,⟨true,47869358⟩⟩,
        ⟨⟨false,5064705⟩,⟨false,5082464⟩⟩, ⟨⟨true,545072⟩,⟨true,542501⟩⟩,
        ⟨⟨false,58554⟩,⟨false,59274⟩⟩, ⟨⟨true,6698⟩,⟨true,6185⟩⟩,
        ⟨⟨false,518⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6076414058561⟩,⟨false,6077922722155⟩⟩,
        ⟨⟨true,490738289876⟩,⟨true,490289470467⟩⟩,
        ⟨⟨false,46117342373⟩,⟨false,46182388606⟩⟩, ⟨⟨true,4550039937⟩,⟨true,4541367986⟩⟩,
        ⟨⟨false,462484157⟩,⟨false,463598164⟩⟩, ⟨⟨true,48282335⟩,⟨true,48141765⟩⟩,
        ⟨⟨false,5094193⟩,⟨false,5112028⟩⟩, ⟨⟨true,548300⟩,⟨true,545720⟩⟩,
        ⟨⟨false,58905⟩,⟨false,59628⟩⟩, ⟨⟨true,6737⟩,⟨true,6225⟩⟩,
        ⟨⟨false,519⟩,⟨false,1008⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6129735750481⟩,⟨false,6131252224127⟩⟩, [
        ⟨⟨false,6106675650438⟩,⟨false,6108207397913⟩⟩,
        ⟨⟨true,486547333100⟩,⟨true,486095531201⟩⟩,
        ⟨⟨false,45957009253⟩,⟨false,46022134189⟩⟩, ⟨⟨true,4523370649⟩,⟨true,4514713214⟩⟩,
        ⟨⟨false,460040600⟩,⟨false,461151171⟩⟩, ⟨⟨true,48005597⟩,⟨true,47865550⟩⟩,
        ⟨⟨false,5064826⟩,⟨false,5082633⟩⟩, ⟨⟨true,545088⟩,⟨true,542469⟩⟩,
        ⟨⟨false,58538⟩,⟨false,59306⟩⟩, ⟨⟨true,6714⟩,⟨true,6153⟩⟩,
        ⟨⟨false,502⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6129735750481⟩,⟨false,6131252224127⟩⟩,
        ⟨⟨true,488812795343⟩,⟨true,488361115749⟩⟩,
        ⟨⟨false,46187884097⟩,⟨false,46253125836⟩⟩, ⟨⟨true,4547419114⟩,⟨true,4538736496⟩⟩,
        ⟨⟨false,462582816⟩,⟨false,463697411⟩⟩, ⟨⟨true,48278594⟩,⟨true,48137952⟩⟩,
        ⟨⟨false,5094314⟩,⟨false,5112197⟩⟩, ⟨⟨true,548316⟩,⟨true,545688⟩⟩,
        ⟨⟨false,58889⟩,⟨false,59660⟩⟩, ⟨⟨true,6753⟩,⟨true,6193⟩⟩,
        ⟨⟨false,503⟩,⟨false,1040⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6165644078984⟩,⟨false,6167167341770⟩⟩, [
        ⟨⟨false,6142536334892⟩,⟨false,6144074955373⟩⟩,
        ⟨⟨true,484707826069⟩,⟨true,484253990032⟩⟩,
        ⟨⟨false,46052051088⟩,⟨false,46117370939⟩⟩, ⟨⟨true,4518424730⟩,⟨true,4509752748⟩⟩,
        ⟨⟨false,460299775⟩,⟨false,461411383⟩⟩, ⟨⟨true,47991944⟩,⟨true,47851786⟩⟩,
        ⟨⟨false,5065527⟩,⟨false,5083388⟩⟩, ⟨⟨true,545073⟩,⟨true,542406⟩⟩,
        ⟨⟨false,58522⟩,⟨false,59338⟩⟩, ⟨⟨true,6730⟩,⟨true,6121⟩⟩,
        ⟨⟨false,486⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6165644078984⟩,⟨false,6167167341770⟩⟩,
        ⟨⟨true,486970809044⟩,⟨true,486517097230⟩⟩,
        ⟨⟨false,46283055864⟩,⟨false,46348492530⟩⟩, ⟨⟨true,4542466338⟩,⟨true,4533769169⟩⟩,
        ⟨⟨false,462842357⟩,⟨false,463957988⟩⟩, ⟨⟨true,48264924⟩,⟨true,48124168⟩⟩,
        ⟨⟨false,5095016⟩,⟨false,5112953⟩⟩, ⟨⟨true,548301⟩,⟨true,545625⟩⟩,
        ⟨⟨false,58873⟩,⟨false,59692⟩⟩, ⟨⟨true,6769⟩,⟨true,6161⟩⟩,
        ⟨⟨false,487⟩,⟨false,1072⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6189626132137⟩,⟨false,6191154958228⟩⟩, [
        ⟨⟨false,6166465038379⟩,⟨false,6168009290969⟩⟩,
        ⟨⟨true,483115470044⟩,⟨true,482660175715⟩⟩,
        ⟨⟨false,46158472593⟩,⟨false,46223969195⟩⟩, ⟨⟨true,4511281385⟩,⟨true,4502592457⟩⟩,
        ⟨⟨false,460781305⟩,⟨false,461894422⟩⟩, ⟨⟨true,47959369⟩,⟨true,47819041⟩⟩,
        ⟨⟨false,5067720⟩,⟨false,5085638⟩⟩, ⟨⟨true,544946⟩,⟨true,542230⟩⟩,
        ⟨⟨false,58508⟩,⟨false,59372⟩⟩, ⟨⟨true,6746⟩,⟨true,6089⟩⟩,
        ⟨⟨false,470⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6189626132137⟩,⟨false,6191154958228⟩⟩,
        ⟨⟨true,485374872116⟩,⟨true,484919703830⟩⟩,
        ⟨⟨false,46389718770⟩,⟨false,46455332226⟩⟩, ⟨⟨true,4535306653⟩,⟨true,4526592522⟩⟩,
        ⟨⟨false,463324994⟩,⟨false,464442139⟩⟩, ⟨⟨true,48232273⟩,⟨true,48091346⟩⟩,
        ⟨⟨false,5097214⟩,⟨false,5115208⟩⟩, ⟨⟨true,548174⟩,⟨true,545449⟩⟩,
        ⟨⟨false,58859⟩,⟨false,59726⟩⟩, ⟨⟨true,6785⟩,⟨true,6129⟩⟩,
        ⟨⟨false,471⟩,⟨false,1104⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6205510774278⟩,⟨false,6207043971792⟩⟩, [
        ⟨⟨false,6182296332530⟩,⟨false,6183845008426⟩⟩,
        ⟨⟨true,481819536692⟩,⟨true,481363182421⟩⟩,
        ⟨⟨false,46264859631⟩,⟨false,46330507896⟩⟩, ⟨⟨true,4502522445⟩,⟨true,4493815829⟩⟩,
        ⟨⟨false,461504509⟩,⟨false,462619523⟩⟩, ⟨⟨true,47899506⟩,⟨true,47758943⟩⟩,
        ⟨⟨false,5072669⟩,⟨false,5090654⟩⟩, ⟨⟨true,544556⟩,⟨true,541789⟩⟩,
        ⟨⟨false,58519⟩,⟨false,59431⟩⟩, ⟨⟨true,6762⟩,⟨true,6057⟩⟩,
        ⟨⟨false,454⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6205510774278⟩,⟨false,6207043971792⟩⟩,
        ⟨⟨true,484074546531⟩,⟨true,483618319972⟩⟩,
        ⟨⟨false,46496468467⟩,⟨false,46562233670⟩⟩, ⟨⟨true,4526517679⟩,⟨true,4517785841⟩⟩,
        ⟨⟨false,464050691⟩,⟨false,465169739⟩⟩, ⟨⟨true,48172204⟩,⟨true,48031039⟩⟩,
        ⟨⟨false,5102181⟩,⟨false,5120242⟩⟩, ⟨⟨true,547782⟩,⟨true,545008⟩⟩,
        ⟨⟨false,58870⟩,⟨false,59785⟩⟩, ⟨⟨true,6801⟩,⟨true,6097⟩⟩,
        ⟨⟨false,455⟩,⟨false,1136⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6215945196612⟩,⟨false,6217481719886⟩⟩, [
        ⟨⟨false,6192681394489⟩,⟨false,6194233432648⟩⟩,
        ⟨⟨true,480809754820⟩,⟨true,480352615888⟩⟩,
        ⟨⟨false,46363245557⟩,⟨false,46429019303⟩⟩, ⟨⟨true,4492916650⟩,⟨true,4484192896⟩⟩,
        ⟨⟨false,462444297⟩,⟨false,463561463⟩⟩, ⟨⟨true,47807395⟩,⟨true,47666530⟩⟩,
        ⟨⟨false,5081695⟩,⟨false,5099758⟩⟩, ⟨⟨true,543687⟩,⟨true,540870⟩⟩,
        ⟨⟨false,58582⟩,⟨false,59543⟩⟩, ⟨⟨true,6778⟩,⟨true,6025⟩⟩,
        ⟨⟨false,438⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6215945196612⟩,⟨false,6217481719886⟩⟩,
        ⟨⟨true,483059945316⟩,⟨true,482602935322⟩⟩,
        ⟨⟨false,46595325891⟩,⟨false,46661216713⟩⟩, ⟨⟨true,4516865656⟩,⟨true,4508116646⟩⟩,
        ⟨⟨false,464995020⟩,⟨false,466116228⟩⟩, ⟨⟨true,48079643⟩,⟨true,47938178⟩⟩,
        ⟨⟨false,5111251⟩,⟨false,5129391⟩⟩, ⟨⟨true,546911⟩,⟨true,544085⟩⟩,
        ⟨⟨false,58934⟩,⟨false,59898⟩⟩, ⟨⟨true,6817⟩,⟨true,6065⟩⟩,
        ⟨⟨false,439⟩,⟨false,1168⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6222742854244⟩,⟨false,6224281842157⟩⟩, [
        ⟨⟨false,6199435937562⟩,⟨false,6200990464361⟩⟩,
        ⟨⟨true,480048714248⟩,⟨true,479590996895⟩⟩,
        ⟨⟨false,46449124644⟩,⟨false,46514999406⟩⟩, ⟨⟨true,4483210778⟩,⟨true,4474471278⟩⟩,
        ⟨⟨false,463542925⟩,⟨false,464662388⟩⟩, ⟨⟨true,47682863⟩,⟨true,47541647⟩⟩,
        ⟨⟨false,5095813⟩,⟨false,5113964⟩⟩, ⟨⟨true,542104⟩,⟨true,539230⟩⟩,
        ⟨⟨false,58743⟩,⟨false,59752⟩⟩, ⟨⟨true,6781⟩,⟨true,5980⟩⟩,
        ⟨⟨false,422⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6222742854244⟩,⟨false,6224281842157⟩⟩,
        ⟨⟨true,482294031908⟩,⟨true,481836444180⟩⟩,
        ⟨⟨false,46681756551⟩,⟨false,46747748569⟩⟩, ⟨⟨true,4507097251⟩,⟨true,4498332446⟩⟩,
        ⟨⟨false,466100748⟩,⟨false,467224262⟩⟩, ⟨⟨true,47954304⟩,⟨true,47812485⟩⟩,
        ⟨⟨false,5125463⟩,⟨false,5143691⟩⟩, ⟨⟨true,545317⟩,⟨true,542438⟩⟩,
        ⟨⟨false,59095⟩,⟨false,60108⟩⟩, ⟨⟨true,6820⟩,⟨true,6020⟩⟩,
        ⟨⟨false,423⟩,⟨false,1200⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5729300969535⟩,⟨false,5736224898568⟩⟩, [
        ⟨⟨false,5692537865402⟩,⟨false,5699469327574⟩⟩,
        ⟨⟨true,646286316449⟩,⟨true,644988170975⟩⟩,
        ⟨⟨false,73178147897⟩,⟨false,73384381046⟩⟩, ⟨⟨true,8343814003⟩,⟨true,8313598419⟩⟩,
        ⟨⟨false,945731632⟩,⟨false,949951043⟩⟩, ⟨⟨true,108294409⟩,⟨true,107723505⟩⟩,
        ⟨⟨false,12285927⟩,⟨false,12361504⟩⟩, ⟨⟨true,1412836⟩,⟨true,1402966⟩⟩,
        ⟨⟨false,160392⟩,⟨false,161695⟩⟩, ⟨⟨true,18544⟩,⟨true,18347⟩⟩,
        ⟨⟨false,2080⟩,⟨false,2152⟩⟩, ⟨⟨true,272⟩,⟨true,213⟩⟩], [
        ⟨⟨false,5729300969535⟩,⟨false,5736224898568⟩⟩,
        ⟨⟨true,650465467119⟩,⟨true,649164775497⟩⟩,
        ⟨⟨false,73653270621⟩,⟨false,73860185405⟩⟩, ⟨⟨true,8398056147⟩,⟨true,8367717697⟩⟩,
        ⟨⟨false,951904026⟩,⟨false,956142672⟩⟩, ⟨⟨true,109002071⟩,⟨true,108428361⟩⟩,
        ⟨⟨false,12366520⟩,⟨false,12442485⟩⟩, ⟨⟨true,1422116⟩,⟨true,1412195⟩⟩,
        ⟨⟨false,161450⟩,⟨false,162762⟩⟩, ⟨⟨true,18665⟩,⟨true,18465⟩⟩,
        ⟨⟨false,2092⟩,⟨false,2163⟩⟩, ⟨⟨true,274⟩,⟨true,216⟩⟩, ⟨⟨false,0⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9323302672582⟩,⟨false,9334036336033⟩⟩, [
        ⟨⟨false,9269001870870⟩,⟨false,9279751310076⟩⟩,
        ⟨⟨true,1000111102986⟩,⟨true,998129060079⟩⟩,
        ⟨⟨false,108109844873⟩,⟨false,108414563477⟩⟩,
        ⟨⟨true,11818135860⟩,⟨true,11775057558⟩⟩, ⟨⟨false,1289333431⟩,⟨false,1295142571⟩⟩,
        ⟨⟨true,142650228⟩,⟨true,141889630⟩⟩, ⟨⟨false,15688950⟩,⟨false,15786645⟩⟩,
        ⟨⟨true,1754891⟩,⟨true,1742458⟩⟩, ⟨⟨false,194301⟩,⟨false,195924⟩⟩,
        ⟨⟨true,21996⟩,⟨true,21718⟩⟩, ⟨⟨false,2395⟩,⟨false,2522⟩⟩, ⟨⟨true,333⟩,⟨true,222⟩⟩], [
        ⟨⟨false,9323302672582⟩,⟨false,9334036336033⟩⟩,
        ⟨⟨true,1006028855442⟩,⟨true,1004043527583⟩⟩,
        ⟨⟨false,108757477978⟩,⟨false,109063108312⟩⟩,
        ⟨⟨true,11889570464⟩,⟨true,11846330591⟩⟩, ⟨⟨false,1297214395⟩,⟨false,1303048231⟩⟩,
        ⟨⟨true,143529061⟩,⟨true,142764944⟩⟩, ⟨⟨false,15786573⟩,⟨false,15884748⟩⟩,
        ⟨⟨true,1765886⟩,⟨true,1753394⟩⟩, ⟨⟨false,195532⟩,⟨false,197162⟩⟩,
        ⟨⟨true,22133⟩,⟨true,21853⟩⟩, ⟨⟨false,2411⟩,⟨false,2533⟩⟩, ⟨⟨true,335⟩,⟨true,225⟩⟩,
        ⟨⟨true,16⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11557433014792⟩,⟨false,11570203346620⟩⟩, [
        ⟨⟨false,11495213185756⟩,⟨false,11508005458603⟩⟩,
        ⟨⟨true,1187664890483⟩,⟨true,1185329241444⟩⟩,
        ⟨⟨false,123890687859⟩,⟨false,124240832269⟩⟩,
        ⟨⟨true,13156904646⟩,⟨true,13108643041⟩⟩, ⟨⟨false,1402302128⟩,⟨false,1408666398⟩⟩,
        ⟨⟨true,152299644⟩,⟨true,151481841⟩⟩, ⟨⟨false,16505288⟩,⟨false,16608753⟩⟩,
        ⟨⟨true,1825104⟩,⟨true,1812072⟩⟩, ⟨⟨false,200229⟩,⟨false,201954⟩⟩,
        ⟨⟨true,22536⟩,⟨true,22205⟩⟩, ⟨⟨false,2414⟩,⟨false,2590⟩⟩, ⟨⟨true,365⟩,⟨true,206⟩⟩], [
        ⟨⟨false,11557433014792⟩,⟨false,11570203346620⟩⟩,
        ⟨⟨true,1194252011129⟩,⟨true,1191912923869⟩⟩,
        ⟨⟨false,124595010924⟩,⟨false,124946138187⟩⟩,
        ⟨⟨true,13233163927⟩,⟨true,13184729678⟩⟩, ⟨⟨false,1410592764⟩,⟨false,1416983106⟩⟩,
        ⟨⟨true,153213575⟩,⟨true,152392103⟩⟩, ⟨⟨false,16605898⟩,⟨false,16709863⟩⟩,
        ⟨⟨true,1836359⟩,⟨true,1823267⟩⟩, ⟨⟨false,201486⟩,⟨false,203213⟩⟩,
        ⟨⟨true,22675⟩,⟨true,22341⟩⟩, ⟨⟨false,2430⟩,⟨false,2601⟩⟩, ⟨⟨true,367⟩,⟨true,209⟩⟩,
        ⟨⟨true,32⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12933667134230⟩,⟨false,12947487920770⟩⟩, [
        ⟨⟨false,12868122454944⟩,⟨false,12881969050433⟩⟩,
        ⟨⟨true,1283057469132⟩,⟨true,1280541819281⟩⟩,
        ⟨⟨false,130518310505⟩,⟨false,130888596278⟩⟩,
        ⟨⟨true,13621873151⟩,⟨true,13571660491⟩⟩, ⟨⟨false,1434763909⟩,⟨false,1441303996⟩⟩,
        ⟨⟨true,154598525⟩,⟨true,153765517⟩⟩, ⟨⟨false,16666463⟩,⟨false,16771236⟩⟩,
        ⟨⟨true,1836640⟩,⟨true,1823468⟩⟩, ⟨⟨false,201015⟩,⟨false,202797⟩⟩,
        ⟨⟨true,22618⟩,⟨true,22238⟩⟩, ⟨⟨false,2398⟩,⟨false,2622⟩⟩, ⟨⟨true,397⟩,⟨true,190⟩⟩], [
        ⟨⟨false,12933667134230⟩,⟨false,12947487920770⟩⟩,
        ⟨⟨true,1289876873986⟩,⟨true,1287357782922⟩⟩,
        ⟨⟨false,131238918727⟩,⟨false,131610207127⟩⟩,
        ⟨⟨true,13699280906⟩,⟨true,13648892796⟩⟩, ⟨⟨false,1443135412⟩,⟨false,1449701869⟩⟩,
        ⟨⟨true,155518212⟩,⟨true,154681504⟩⟩, ⟨⟨false,16767478⟩,⟨false,16872754⟩⟩,
        ⟨⟨true,1847924⟩,⟨true,1834694⟩⟩, ⟨⟨false,202274⟩,⟨false,204058⟩⟩,
        ⟨⟨true,22758⟩,⟨true,22374⟩⟩, ⟨⟨false,2414⟩,⟨false,2633⟩⟩, ⟨⟨true,399⟩,⟨true,193⟩⟩,
        ⟨⟨true,48⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13773764685002⟩,⟨false,13788102152078⟩⟩, [
        ⟨⟨false,13706961317419⟩,⟨false,13721326699124⟩⟩,
        ⟨⟨true,1328886488270⟩,⟨true,1326280460942⟩⟩,
        ⟨⟨false,133027423986⟩,⟨false,133406172362⟩⟩,
        ⟨⟨true,13760993294⟩,⟨true,13710114732⟩⟩, ⟨⟨false,1442447127⟩,⟨false,1449035546⟩⟩,
        ⟨⟨true,155030562⟩,⟨true,154194170⟩⟩, ⟨⟨false,16690489⟩,⟨false,16795516⟩⟩,
        ⟨⟨true,1838033⟩,⟨true,1824798⟩⟩, ⟨⟨false,201067⟩,⟨false,202899⟩⟩,
        ⟨⟨true,22650⟩,⟨true,22222⟩⟩, ⟨⟨false,2382⟩,⟨false,2654⟩⟩, ⟨⟨true,429⟩,⟨true,174⟩⟩], [
        ⟨⟨false,13773764685002⟩,⟨false,13788102152078⟩⟩,
        ⟨⟨true,1335775332442⟩,⟨true,1333165879787⟩⟩,
        ⟨⟨false,133751886492⟩,⟨false,134131642325⟩⟩,
        ⟨⟨true,13838616687⟩,⟨true,13787562081⟩⟩, ⟨⟨false,1450830689⟩,⟨false,1457445533⟩⟩,
        ⟨⟨true,155950931⟩,⟨true,155110838⟩⟩, ⟨⟨false,16791542⟩,⟨false,16897073⟩⟩,
        ⟨⟨true,1849319⟩,⟨true,1836027⟩⟩, ⟨⟨false,202326⟩,⟨false,204160⟩⟩,
        ⟨⟨true,22790⟩,⟨true,22358⟩⟩, ⟨⟨false,2398⟩,⟨false,2665⟩⟩, ⟨⟨true,431⟩,⟨true,177⟩⟩,
        ⟨⟨true,64⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14281948348124⟩,⟨false,14296523057184⟩⟩, [
        ⟨⟨false,14214740417251⟩,⟨false,14229344027190⟩⟩,
        ⟨⟨true,1349047209364⟩,⟨true,1346396124189⟩⟩,
        ⟨⟨false,133833586250⟩,⟨false,134215620348⟩⟩,
        ⟨⟨true,13793852771⟩,⟨true,13742778934⟩⟩, ⟨⟨false,1443784254⟩,⟨false,1450383329⟩⟩,
        ⟨⟨true,155086393⟩,⟨true,154249413⟩⟩, ⟨⟨false,16692774⟩,⟨false,16797870⟩⟩,
        ⟨⟨true,1838155⟩,⟨true,1824871⟩⟩, ⟨⟨false,201051⟩,⟨false,202931⟩⟩,
        ⟨⟨true,22682⟩,⟨true,22206⟩⟩, ⟨⟨false,2366⟩,⟨false,2686⟩⟩, ⟨⟨true,461⟩,⟨true,158⟩⟩], [
        ⟨⟨false,14281948348124⟩,⟨false,14296523057184⟩⟩,
        ⟨⟨true,1355952437198⟩,⟨true,1353297934994⟩⟩,
        ⟨⟨false,134558719772⟩,⟨false,134941762325⟩⟩,
        ⟨⟨true,13871503992⟩,⟨true,13820254015⟩⟩, ⟨⟨false,1452168971⟩,⟨false,1458794480⟩⟩,
        ⟨⟨true,156006806⟩,⟨true,155166130⟩⟩, ⟨⟨false,16793827⟩,⟨false,16899429⟩⟩,
        ⟨⟨true,1849441⟩,⟨true,1836100⟩⟩, ⟨⟨false,202310⟩,⟨false,204192⟩⟩,
        ⟨⟨true,22822⟩,⟨true,22342⟩⟩, ⟨⟨false,2382⟩,⟨false,2697⟩⟩, ⟨⟨true,463⟩,⟨true,161⟩⟩,
        ⟨⟨true,80⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14586573151463⟩,⟨false,14601244955934⟩⟩, [
        ⟨⟨false,14519269650956⟩,⟨false,14533970725397⟩⟩,
        ⟨⟨true,1356566650557⟩,⟨true,1353892993130⟩⟩,
        ⟨⟨false,134023770482⟩,⟨false,134406910273⟩⟩,
        ⟨⟨true,13798850582⟩,⟨true,13747733455⟩⟩, ⟨⟨false,1443916302⟩,⟨false,1450516961⟩⟩,
        ⟨⟨true,155090053⟩,⟨true,154252986⟩⟩, ⟨⟨false,16692849⟩,⟨false,16797994⟩⟩,
        ⟨⟨true,1838187⟩,⟨true,1824855⟩⟩, ⟨⟨false,201035⟩,⟨false,202963⟩⟩,
        ⟨⟨true,22714⟩,⟨true,22190⟩⟩, ⟨⟨false,2350⟩,⟨false,2718⟩⟩, ⟨⟨true,493⟩,⟨true,142⟩⟩], [
        ⟨⟨false,14586573151463⟩,⟨false,14601244955934⟩⟩,
        ⟨⟨true,1363474365922⟩,⟨true,1360797293446⟩⟩,
        ⟨⟨false,134748970356⟩,⟨false,135133118756⟩⟩,
        ⟨⟨true,13876503618⟩,⟨true,13825210338⟩⟩, ⟨⟨false,1452301068⟩,⟨false,1458928161⟩⟩,
        ⟨⟨true,156010466⟩,⟨true,155169703⟩⟩, ⟨⟨false,16793902⟩,⟨false,16899553⟩⟩,
        ⟨⟨true,1849473⟩,⟨true,1836084⟩⟩, ⟨⟨false,202294⟩,⟨false,204224⟩⟩,
        ⟨⟨true,22854⟩,⟨true,22326⟩⟩, ⟨⟨false,2366⟩,⟨false,2729⟩⟩, ⟨⟨true,495⟩,⟨true,145⟩⟩,
        ⟨⟨true,96⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14767525158470⟩,⟨false,14782227852985⟩⟩, [
        ⟨⟨false,14700211641541⟩,⟨false,14714943682017⟩⟩,
        ⟨⟨true,1358303553082⟩,⟨true,1355618327893⟩⟩,
        ⟨⟨false,134043601881⟩,⟨false,134426990957⟩⟩,
        ⟨⟨true,13799106088⟩,⟨true,13747984254⟩⟩, ⟨⟨false,1443919636⟩,⟨false,1450520415⟩⟩,
        ⟨⟨true,155090128⟩,⟨true,154253012⟩⟩, ⟨⟨false,16692833⟩,⟨false,16798026⟩⟩,
        ⟨⟨true,1838219⟩,⟨true,1824839⟩⟩, ⟨⟨false,201019⟩,⟨false,202995⟩⟩,
        ⟨⟨true,22746⟩,⟨true,22174⟩⟩, ⟨⟨false,2334⟩,⟨false,2750⟩⟩, ⟨⟨true,525⟩,⟨true,126⟩⟩], [
        ⟨⟨false,14767525158470⟩,⟨false,14782227852985⟩⟩,
        ⟨⟨true,1365211395012⟩,⟨true,1362522754802⟩⟩,
        ⟨⟨false,134768803445⟩,⟨false,135153201147⟩⟩,
        ⟨⟨true,13876759150⟩,⟨true,13825461160⟩⟩, ⟨⟨false,1452304402⟩,⟨false,1458931615⟩⟩,
        ⟨⟨true,156010541⟩,⟨true,155169729⟩⟩, ⟨⟨false,16793886⟩,⟨false,16899585⟩⟩,
        ⟨⟨true,1849505⟩,⟨true,1836068⟩⟩, ⟨⟨false,202278⟩,⟨false,204256⟩⟩,
        ⟨⟨true,22886⟩,⟨true,22310⟩⟩, ⟨⟨false,2350⟩,⟨false,2761⟩⟩, ⟨⟨true,527⟩,⟨true,129⟩⟩,
        ⟨⟨true,112⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14874033847426⟩,⟨false,14888753723609⟩⟩, [
        ⟨⟨false,14806717633250⟩,⟨false,14821466885619⟩⟩,
        ⟨⟨true,1357710033319⟩,⟨true,1355018208888⟩⟩,
        ⟨⟨false,134048925035⟩,⟨false,134432396084⟩⟩,
        ⟨⟨true,13799052340⟩,⟨true,13747929303⟩⟩, ⟨⟨false,1443920201⟩,⟨false,1450521040⟩⟩,
        ⟨⟨true,155090141⟩,⟨true,154252977⟩⟩, ⟨⟨false,16692817⟩,⟨false,16798058⟩⟩,
        ⟨⟨true,1838236⟩,⟨true,1824808⟩⟩, ⟨⟨false,201003⟩,⟨false,203027⟩⟩,
        ⟨⟨true,22763⟩,⟨true,22143⟩⟩, ⟨⟨false,2318⟩,⟨false,2782⟩⟩, ⟨⟨true,542⟩,⟨true,95⟩⟩], [
        ⟨⟨false,14874033847426⟩,⟨false,14888753723609⟩⟩,
        ⟨⟨true,1364617847944⟩,⟨true,1361922608755⟩⟩,
        ⟨⟨false,134774126893⟩,⟨false,135158606571⟩⟩,
        ⟨⟨true,13876705398⟩,⟨true,13825406205⟩⟩, ⟨⟨false,1452304967⟩,⟨false,1458932240⟩⟩,
        ⟨⟨true,156010554⟩,⟨true,155169694⟩⟩, ⟨⟨false,16793870⟩,⟨false,16899617⟩⟩,
        ⟨⟨true,1849522⟩,⟨true,1836037⟩⟩, ⟨⟨false,202262⟩,⟨false,204288⟩⟩,
        ⟨⟨true,22903⟩,⟨true,22279⟩⟩, ⟨⟨false,2334⟩,⟨false,2793⟩⟩, ⟨⟨true,544⟩,⟨true,98⟩⟩,
        ⟨⟨true,128⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14936152746199⟩,⟨false,14950892507360⟩⟩, [
        ⟨⟨false,14868822385807⟩,⟨false,14883591599864⟩⟩,
        ⟨⟨true,1356416635005⟩,⟨true,1353720520551⟩⟩,
        ⟨⟨false,134077053282⟩,⟨false,134460691812⟩⟩,
        ⟨⟨true,13798416061⟩,⟨true,13747287414⟩⟩, ⟨⟨false,1443935083⟩,⟨false,1450536130⟩⟩,
        ⟨⟨true,155089804⟩,⟨true,154252588⟩⟩, ⟨⟨false,16692804⟩,⟨false,16798093⟩⟩,
        ⟨⟨true,1838252⟩,⟨true,1824776⟩⟩, ⟨⟨false,200987⟩,⟨false,203059⟩⟩,
        ⟨⟨true,22779⟩,⟨true,22111⟩⟩, ⟨⟨false,2302⟩,⟨false,2814⟩⟩, ⟨⟨true,558⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14936152746199⟩,⟨false,14950892507360⟩⟩,
        ⟨⟨true,1363324129599⟩,⟨true,1360624601283⟩⟩,
        ⟨⟨false,134802262633⟩,⟨false,135186909792⟩⟩,
        ⟨⟨true,13876068941⟩,⟨true,13824764136⟩⟩, ⟨⟨false,1452319854⟩,⟨false,1458947336⟩⟩,
        ⟨⟨true,156010217⟩,⟨true,155169305⟩⟩, ⟨⟨false,16793857⟩,⟨false,16899652⟩⟩,
        ⟨⟨true,1849538⟩,⟨true,1836005⟩⟩, ⟨⟨false,202246⟩,⟨false,204320⟩⟩,
        ⟨⟨true,22919⟩,⟨true,22247⟩⟩, ⟨⟨false,2318⟩,⟨false,2825⟩⟩, ⟨⟨true,560⟩,⟨true,66⟩⟩,
        ⟨⟨true,144⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14972054448656⟩,⟨false,14986811569892⟩⟩, [
        ⟨⟨false,14904700186520⟩,⟨false,14919486837652⟩⟩,
        ⟨⟨true,1355119167715⟩,⟨true,1352420146252⟩⟩,
        ⟨⟨false,134124666973⟩,⟨false,134508497572⟩⟩,
        ⟨⟨true,13796643364⟩,⟨true,13745504571⟩⟩, ⟨⟨false,1444001984⟩,⟨false,1450603565⟩⟩,
        ⟨⟨true,155087268⟩,⟨true,154249982⟩⟩, ⟨⟨false,16692880⟩,⟨false,16798217⟩⟩,
        ⟨⟨true,1838268⟩,⟨true,1824744⟩⟩, ⟨⟨false,200971⟩,⟨false,203091⟩⟩,
        ⟨⟨true,22795⟩,⟨true,22079⟩⟩, ⟨⟨false,2286⟩,⟨false,2846⟩⟩, ⟨⟨true,574⟩,⟨true,31⟩⟩], [
        ⟨⟨false,14972054448656⟩,⟨false,14986811569892⟩⟩,
        ⟨⟨true,1362025772506⟩,⟨true,1359323338380⟩⟩,
        ⟨⟨false,134849909918⟩,⟨false,135234749151⟩⟩,
        ⟨⟨true,13874294957⟩,⟨true,13822980008⟩⟩, ⟨⟨false,1452386804⟩,⟨false,1459014823⟩⟩,
        ⟨⟨true,156007680⟩,⟨true,155166698⟩⟩, ⟨⟨false,16793933⟩,⟨false,16899776⟩⟩,
        ⟨⟨true,1849554⟩,⟨true,1835973⟩⟩, ⟨⟨false,202230⟩,⟨false,204352⟩⟩,
        ⟨⟨true,22935⟩,⟨true,22215⟩⟩, ⟨⟨false,2302⟩,⟨false,2857⟩⟩, ⟨⟨true,576⟩,⟨true,34⟩⟩,
        ⟨⟨true,160⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14992616144143⟩,⟨false,15007386663760⟩⟩, [
        ⟨⟨false,14925234269469⟩,⟨false,14940034378200⟩⟩,
        ⟨⟨true,1354059932548⟩,⟨true,1351358895891⟩⟩,
        ⟨⟨false,134179704596⟩,⟨false,134563715562⟩⟩,
        ⟨⟨true,13793762650⟩,⟨true,13742610610⟩⟩, ⟨⟨false,1444153834⟩,⟨false,1450756346⟩⟩,
        ⟨⟨true,155079228⟩,⟨true,154241836⟩⟩, ⟨⟨false,16693287⟩,⟨false,16798677⟩⟩,
        ⟨⟨true,1838269⟩,⟨true,1824697⟩⟩, ⟨⟨false,200955⟩,⟨false,203123⟩⟩,
        ⟨⟨true,22811⟩,⟨true,22047⟩⟩, ⟨⟨false,2270⟩,⟨false,2878⟩⟩, ⟨⟨true,590⟩,⟨false,1⟩⟩], [
        ⟨⟨false,14992616144143⟩,⟨false,15007386663760⟩⟩,
        ⟨⟨true,1360965092128⟩,⟨true,1358260643877⟩⟩,
        ⟨⟨false,134905023735⟩,⟨false,135290043371⟩⟩,
        ⟨⟨true,13871410195⟩,⟨true,13820081993⟩⟩, ⟨⟨false,1452538871⟩,⟨false,1459167822⟩⟩,
        ⟨⟨true,155999630⟩,⟨true,155158545⟩⟩, ⟨⟨false,16794341⟩,⟨false,16900236⟩⟩,
        ⟨⟨true,1849555⟩,⟨true,1835926⟩⟩, ⟨⟨false,202214⟩,⟨false,204384⟩⟩,
        ⟨⟨true,22951⟩,⟨true,22183⟩⟩, ⟨⟨false,2286⟩,⟨false,2889⟩⟩, ⟨⟨true,592⟩,⟨true,2⟩⟩,
        ⟨⟨true,176⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15004285728446⟩,⟨false,15019065867727⟩⟩, [
        ⟨⟨false,14936877451305⟩,⟨false,14951687218280⟩⟩,
        ⟨⟨true,1353278832353⟩,⟨true,1350576365929⟩⟩,
        ⟨⟨false,134232333197⟩,⟨false,134616498307⟩⟩,
        ⟨⟨true,13790201116⟩,⟨true,13739034712⟩⟩, ⟨⟨false,1444395896⟩,⟨false,1450999675⟩⟩,
        ⟨⟨true,155062728⟩,⟨true,154225187⟩⟩, ⟨⟨false,16694396⟩,⟨false,16799844⟩⟩,
        ⟨⟨true,1838214⟩,⟨true,1824594⟩⟩, ⟨⟨false,200939⟩,⟨false,203155⟩⟩,
        ⟨⟨true,22827⟩,⟨true,22015⟩⟩, ⟨⟨false,2254⟩,⟨false,2910⟩⟩, ⟨⟨true,606⟩,⟨false,33⟩⟩], [
        ⟨⟨false,15004285728446⟩,⟨false,15019065867727⟩⟩,
        ⟨⟨true,1360182205152⟩,⟨true,1357476327842⟩⟩,
        ⟨⟨false,134957773779⟩,⟨false,135342947649⟩⟩,
        ⟨⟨true,13867840372⟩,⟨true,13816497790⟩⟩, ⟨⟨false,1452781499⟩,⟨false,1459411717⟩⟩,
        ⟨⟨true,155983090⟩,⟨true,155141854⟩⟩, ⟨⟨false,16795453⟩,⟨false,16901403⟩⟩,
        ⟨⟨true,1849500⟩,⟨true,1835823⟩⟩, ⟨⟨false,202198⟩,⟨false,204416⟩⟩,
        ⟨⟨true,22967⟩,⟨true,22151⟩⟩, ⟨⟨false,2270⟩,⟨false,2921⟩⟩, ⟨⟨true,608⟩,⟨false,30⟩⟩,
        ⟨⟨true,192⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15010848759056⟩,⟨false,15025635472528⟩⟩, [
        ⟨⟨false,14943417986365⟩,⟨false,14958234349061⟩⟩,
        ⟨⟨true,1352738126813⟩,⟨true,1350034650884⟩⟩,
        ⟨⟨false,134277162697⟩,⟨false,134661452062⟩⟩,
        ⟨⟨true,13786473564⟩,⟨true,13735293255⟩⟩, ⟨⟨false,1444706736⟩,⟨false,1451311990⟩⟩,
        ⟨⟨true,155036753⟩,⟨true,154199019⟩⟩, ⟨⟨false,16696551⟩,⟨false,16802062⟩⟩,
        ⟨⟨true,1838054⟩,⟨true,1824385⟩⟩, ⟨⟨false,200930⟩,⟨false,203194⟩⟩,
        ⟨⟨true,22843⟩,⟨true,21983⟩⟩, ⟨⟨false,2238⟩,⟨false,2942⟩⟩, ⟨⟨true,622⟩,⟨false,65⟩⟩], [
        ⟨⟨false,15010848759056⟩,⟨false,15025635472528⟩⟩,
        ⟨⟨true,1359639629046⟩,⟨true,1356932742342⟩⟩,
        ⟨⟨false,135002759269⟩,⟨false,135388057537⟩⟩,
        ⟨⟨true,13864099774⟩,⟨true,13812743262⟩⟩, ⟨⟨false,1453093433⟩,⟨false,1459725129⟩⟩,
        ⟨⟨true,155957022⟩,⟨true,155115596⟩⟩, ⟨⟨false,16797619⟩,⟨false,16903629⟩⟩,
        ⟨⟨true,1849339⟩,⟨true,1835614⟩⟩, ⟨⟨false,202189⟩,⟨false,204455⟩⟩,
        ⟨⟨true,22983⟩,⟨true,22119⟩⟩, ⟨⟨false,2254⟩,⟨false,2953⟩⟩, ⟨⟨true,624⟩,⟨false,62⟩⟩,
        ⟨⟨true,208⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15014506441971⟩,⟨false,15029297485093⟩⟩, [
        ⟨⟨false,14947057961969⟩,⟨false,14961878664138⟩⟩,
        ⟨⟨true,1352380193182⟩,⟨true,1349676017184⟩⟩,
        ⟨⟨false,134312432778⟩,⟨false,134696818674⟩⟩,
        ⟨⟨true,13782990973⟩,⟨true,13731798179⟩⟩, ⟨⟨false,1445051315⟩,⟨false,1451658123⟩⟩,
        ⟨⟨true,155002608⟩,⟨true,154164647⟩⟩, ⟨⟨false,16699923⟩,⟨false,16805502⟩⟩,
        ⟨⟨true,1837739⟩,⟨true,1824021⟩⟩, ⟨⟨false,200939⟩,⟨false,203251⟩⟩,
        ⟨⟨true,22859⟩,⟨true,21951⟩⟩, ⟨⟨false,2222⟩,⟨false,2974⟩⟩, ⟨⟨true,638⟩,⟨false,97⟩⟩], [
        ⟨⟨false,15014506441971⟩,⟨false,15029297485093⟩⟩,
        ⟨⟨true,1359279946921⟩,⟨true,1356572359728⟩⟩,
        ⟨⟨false,135038202360⟩,⟨false,135423597345⟩⟩,
        ⟨⟨true,13860600030⟩,⟨true,13809230996⟩⟩, ⟨⟨false,1453439717⟩,⟨false,1460072971⟩⟩,
        ⟨⟨true,155922707⟩,⟨true,155081054⟩⟩, ⟨⟨false,16801006⟩,⟨false,16907086⟩⟩,
        ⟨⟨true,1849023⟩,⟨true,1835249⟩⟩, ⟨⟨false,202198⟩,⟨false,204512⟩⟩,
        ⟨⟨true,22999⟩,⟨true,22087⟩⟩, ⟨⟨false,2238⟩,⟨false,2985⟩⟩, ⟨⟨true,640⟩,⟨false,94⟩⟩,
        ⟨⟨true,224⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15016526483300⟩,⟨false,15031320294651⟩⟩, [
        ⟨⟨false,14949064861628⟩,⟨false,14963888334757⟩⟩,
        ⟨⟨true,1352151249861⟩,⟨true,1349446598456⟩⟩,
        ⟨⟨false,134338590837⟩,⟨false,134723049601⟩⟩,
        ⟨⟨true,13779997640⟩,⟨true,13728794263⟩⟩, ⟨⟨false,1445394371⟩,⟨false,1452002687⟩⟩,
        ⟨⟨true,154963249⟩,⟨true,154125042⟩⟩, ⟨⟨false,16704426⟩,⟨false,16810080⟩⟩,
        ⟨⟨true,1837241⟩,⟨true,1823473⟩⟩, ⟨⟨false,200976⟩,⟨false,203336⟩⟩,
        ⟨⟨true,22875⟩,⟨true,21919⟩⟩, ⟨⟨false,2206⟩,⟨false,3006⟩⟩, ⟨⟨true,654⟩,⟨false,129⟩⟩], [
        ⟨⟨false,15016526483300⟩,⟨false,15031320294651⟩⟩,
        ⟨⟨true,1359049499726⟩,⟨true,1356341436362⟩⟩,
        ⟨⟨false,135064532785⟩,⟨false,135450000850⟩⟩,
        ⟨⟨true,13857586912⟩,⟨true,13806207256⟩⟩, ⟨⟨false,1453785048⟩,⟨false,1460419815⟩⟩,
        ⟨⟨true,155883085⟩,⟨true,155041187⟩⟩, ⟨⟨false,16805540⟩,⟨false,16911695⟩⟩,
        ⟨⟨true,1848523⟩,⟨true,1834697⟩⟩, ⟨⟨false,202235⟩,⟨false,204597⟩⟩,
        ⟨⟨true,23015⟩,⟨true,22055⟩⟩, ⟨⟨false,2222⟩,⟨false,3017⟩⟩, ⟨⟨true,656⟩,⟨false,126⟩⟩,
        ⟨⟨true,240⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,893353197568⟩,⟨true,883536129463⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,893353197568⟩,⟨true,883536129463⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z10B1
