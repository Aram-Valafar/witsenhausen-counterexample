import Discharge.CalEarly.P3Z16D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z16B1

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

private def midA : Iv := ⟨⟨false,22401794075872⟩,⟨false,22403833458628⟩⟩
private def halfA : Iv := ⟨⟨false,4006334143752⟩,⟨false,4006397524555⟩⟩
private def midB : Iv := ⟨⟨false,30590091724020⟩,⟨false,30591143105800⟩⟩
private def halfB : Iv := ⟨⟨false,4180912122616⟩,⟨false,4181963504396⟩⟩
private def midDiff : Iv := ⟨⟨true,8188297648152⟩,⟨true,8187309647170⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133407411216⟩,⟨true,4133355188427⟩⟩,
    ⟨⟨false,131920471401⟩,⟨false,131921400291⟩⟩, ⟨⟨false,1167135306⟩,⟨false,1167226228⟩⟩,
    ⟨⟨true,13629313⟩,⟨true,13629178⟩⟩, ⟨⟨true,1035828⟩,⟨true,1035736⟩⟩,
    ⟨⟨false,10995⟩,⟨false,10999⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133352095430⟩,⟨false,4133410540158⟩⟩,
    ⟨⟨false,133078791060⟩,⟨false,133114819488⟩⟩, ⟨⟨false,1479302604⟩,⟨false,1479975723⟩⟩,
    ⟨⟨true,12872559⟩,⟨true,12859675⟩⟩, ⟨⟨true,1351630⟩,⟨true,1350338⟩⟩,
    ⟨⟨false,6142⟩,⟨false,6167⟩⟩, ⟨⟨false,2116⟩,⟨false,2124⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1767539908286⟩,⟨false,1768118396587⟩⟩, [
        ⟨⟨false,1756456535225⟩,⟨false,1757040237120⟩⟩,
        ⟨⟨true,196942694443⟩,⟨true,196787112474⟩⟩,
        ⟨⟨false,22077655457⟩,⟨false,22105453465⟩⟩, ⟨⟨true,2484594382⟩,⟨true,2480283902⟩⟩,
        ⟨⟨false,279020519⟩,⟨false,279641944⟩⟩, ⟨⟨true,31516168⟩,⟨true,31430431⟩⟩,
        ⟨⟨false,3545149⟩,⟨false,3556669⟩⟩, ⟨⟨true,401916⟩,⟨true,400376⟩⟩,
        ⟨⟨false,45263⟩,⟨false,45489⟩⟩, ⟨⟨true,5174⟩,⟨true,5105⟩⟩,
        ⟨⟨false,557⟩,⟨false,608⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1767539908286⟩,⟨false,1768118396587⟩⟩,
        ⟨⟨true,198187861578⟩,⟨true,198032268752⟩⟩,
        ⟨⟨false,22217730936⟩,⟨false,22245598701⟩⟩, ⟨⟨true,2500389139⟩,⟨true,2496062924⟩⟩,
        ⟨⟨false,280800314⟩,⟨false,281424423⟩⟩, ⟨⟨true,31717588⟩,⟨true,31631444⟩⟩,
        ⟨⟨false,3567885⟩,⟨false,3579452⟩⟩, ⟨⟨true,404497⟩,⟨true,402950⟩⟩,
        ⟨⟨false,45553⟩,⟨false,45781⟩⟩, ⟨⟨true,5207⟩,⟨true,5136⟩⟩,
        ⟨⟨false,558⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3060192949476⟩,⟨false,3061145460487⟩⟩, [
        ⟨⟨false,3042959633610⟩,⟨false,3043921174632⟩⟩,
        ⟨⟨true,322510362357⟩,⟨true,322251936807⟩⟩,
        ⟨⟨false,34335900082⟩,⟨false,34380357586⟩⟩, ⟨⟨true,3686723303⟩,⟨true,3680118891⟩⟩,
        ⟨⟨false,396670496⟩,⟨false,397583519⟩⟩, ⟨⟨true,43108076⟩,⟨true,42986964⟩⟩,
        ⟨⟨false,4682281⟩,⟨false,4697987⟩⟩, ⟨⟨true,514498⟩,⟨true,512443⟩⟩,
        ⟨⟨false,56309⟩,⟨false,56629⟩⟩, ⟨⟨true,6298⟩,⟨true,6175⟩⟩,
        ⟨⟨false,640⟩,⟨false,742⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3060192949476⟩,⟨false,3061145460487⟩⟩,
        ⟨⟨true,324357449221⟩,⟨true,324099053094⟩⟩,
        ⟨⟨false,34535001295⟩,⟨false,34579558061⟩⟩, ⟨⟨true,3708322359⟩,⟨true,3701695949⟩⟩,
        ⟨⟨false,399020815⟩,⟨false,399937478⟩⟩, ⟨⟨true,43365859⟩,⟨true,43244209⟩⟩,
        ⟨⟨false,4710570⟩,⟨false,4726338⟩⟩, ⟨⟨true,517625⟩,⟨true,515566⟩⟩,
        ⟨⟨false,56654⟩,⟨false,56976⟩⟩, ⟨⟨true,6337⟩,⟨true,6210⟩⟩,
        ⟨⟨false,642⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3997740562609⟩,⟨false,3998928822192⟩⟩, [
        ⟨⟨false,3977275900075⟩,⟨false,3978475806790⟩⟩,
        ⟨⟨true,400072172428⟩,⟨true,399746075935⟩⟩,
        ⟨⟨false,40779861107⟩,⟨false,40834045632⟩⟩, ⟨⟨true,4225079715⟩,⟨true,4217312790⟩⟩,
        ⟨⟨false,441564180⟩,⟨false,442604598⟩⟩, ⟨⟨true,46882295⟩,⟨true,46747876⟩⟩,
        ⟨⟨false,4998085⟩,⟨false,5015158⟩⟩, ⟨⟨true,541225⟩,⟨true,539011⟩⟩,
        ⟨⟨false,58529⟩,⟨false,58909⟩⟩, ⟨⟨true,6513⟩,⟨true,6339⟩⟩,
        ⟨⟨false,632⟩,⟨false,782⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3997740562609⟩,⟨false,3998928822192⟩⟩,
        ⟨⟨true,402188597582⟩,⟨true,401862571839⟩⟩,
        ⟨⟨false,41001474740⟩,⟨false,41055770254⟩⟩, ⟨⟨true,4248567033⟩,⟨true,4240775821⟩⟩,
        ⟨⟨false,444072874⟩,⟨false,445117233⟩⟩, ⟨⟨true,47153441⟩,⟨true,47018449⟩⟩,
        ⟨⟨false,5027497⟩,⟨false,5044638⟩⟩, ⟨⟨true,544450⟩,⟨true,542227⟩⟩,
        ⟨⟨false,58881⟩,⟨false,59262⟩⟩, ⟨⟨true,6552⟩,⟨true,6374⟩⟩,
        ⟨⟨false,634⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4672118429554⟩,⟨false,4673450740529⟩⟩, [
        ⟨⟨false,4650074843511⟩,⟨false,4651420481456⟩⟩,
        ⟨⟨true,446062885123⟩,⟨true,445692335051⟩⟩,
        ⟨⟨false,43929530705⟩,⟨false,43989209419⟩⟩, ⟨⟨true,4442351831⟩,⟨true,4434032815⟩⟩,
        ⟨⟨false,456530490⟩,⟨false,457621482⟩⟩, ⟨⟨true,47923924⟩,⟨true,47785076⟩⟩,
        ⟨⟨false,5070199⟩,⟨false,5087673⟩⟩, ⟨⟨true,546310⟩,⟨true,544022⟩⟩,
        ⟨⟨false,58856⟩,⟨false,59288⟩⟩, ⟨⟨true,6562⟩,⟨true,6340⟩⟩,
        ⟨⟨false,616⟩,⟨false,814⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4672118429554⟩,⟨false,4673450740529⟩⟩,
        ⟨⟨true,448287924347⟩,⟨true,447917472885⟩⟩,
        ⟨⟨false,44158647015⟩,⟨false,44218441038⟩⟩, ⟨⟨true,4466359863⟩,⟨true,4458015808⟩⟩,
        ⟨⟨false,459075343⟩,⟨false,460170358⟩⟩, ⟨⟨true,48197600⟩,⟨true,48058173⟩⟩,
        ⟨⟨false,5099788⟩,⟨false,5117329⟩⟩, ⟨⟨true,549548⟩,⟨true,547250⟩⟩,
        ⟨⟨false,59209⟩,⟨false,59641⟩⟩, ⟨⟨true,6601⟩,⟨true,6375⟩⟩,
        ⟨⟨false,618⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5153192444257⟩,⟨false,5154609331412⟩⟩, [
        ⟨⟨false,5130453478173⟩,⟨false,5131884688113⟩⟩,
        ⟨⟨true,471826805897⟩,⟨true,471427031787⟩⟩,
        ⟨⟨false,45316786943⟩,⟨false,45379424625⟩⟩, ⟨⟨true,4517825536⟩,⟨true,4509267966⟩⟩,
        ⟨⟨false,460634598⟩,⟨false,461743057⟩⟩, ⟨⟨true,48150285⟩,⟨true,48010198⟩⟩,
        ⟨⟨false,5082597⟩,⟨false,5100187⟩⟩, ⟨⟨true,547027⟩,⟨true,544685⟩⟩,
        ⟨⟨false,58870⟩,⟨false,59350⟩⟩, ⟨⟨true,6594⟩,⟨true,6324⟩⟩,
        ⟨⟨false,600⟩,⟨false,846⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5153192444257⟩,⟨false,5154609331412⟩⟩,
        ⟨⟨true,474089543310⟩,⟨true,473689882258⟩⟩,
        ⟨⟨false,45547960499⟩,⟨false,45610714947⟩⟩, ⟨⟨true,4541946633⟩,⟨true,4533363811⟩⟩,
        ⟨⟨false,463185674⟩,⟨false,464298175⟩⟩, ⟨⟨true,48424309⟩,⟨true,48283641⟩⟩,
        ⟨⟨false,5112208⟩,⟨false,5129864⟩⟩, ⟨⟨true,550265⟩,⟨true,547915⟩⟩,
        ⟨⟨false,59223⟩,⟨false,59704⟩⟩, ⟨⟨true,6633⟩,⟨true,6359⟩⟩,
        ⟨⟨false,602⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5493537232082⟩,⟨false,5495001105267⟩⟩, [
        ⟨⟨false,5470538679306⟩,⟨false,5472017403629⟩⟩,
        ⟨⟨true,485035929730⟩,⟨true,484616866420⟩⟩,
        ⟨⟨false,45834486740⟩,⟨false,45898601397⟩⟩, ⟨⟨true,4538466060⟩,⟨true,4529819856⟩⟩,
        ⟨⟨false,461459219⟩,⟨false,462572525⟩⟩, ⟨⟨true,48183966⟩,⟨true,48043601⟩⟩,
        ⟨⟨false,5083942⟩,⟨false,5101589⟩⟩, ⟨⟨true,547107⟩,⟨true,544716⟩⟩,
        ⟨⟨false,58854⟩,⟨false,59382⟩⟩, ⟨⟨true,6626⟩,⟨true,6308⟩⟩,
        ⟨⟨false,584⟩,⟨false,878⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5493537232082⟩,⟨false,5495001105267⟩⟩,
        ⟨⟨true,487308966625⟩,⟨true,486890021970⟩⟩,
        ⟨⟨false,46066073781⟩,⟨false,46130305621⟩⟩, ⟨⟨true,4562603956⟩,⟨true,4553932457⟩⟩,
        ⟨⟨false,464010981⟩,⟨false,465128332⟩⟩, ⟨⟨true,48458018⟩,⟨true,48317071⟩⟩,
        ⟨⟨false,5113554⟩,⟨false,5131266⟩⟩, ⟨⟨true,550345⟩,⟨true,547946⟩⟩,
        ⟨⟨false,59207⟩,⟨false,59736⟩⟩, ⟨⟨true,6665⟩,⟨true,6343⟩⟩,
        ⟨⟨false,586⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5732332063484⟩,⟨false,5733819899296⟩⟩, [
        ⟨⟨false,5709262706108⟩,⟨false,5710765622953⟩⟩,
        ⟨⟨true,490761021131⟩,⟨true,490329131607⟩⟩,
        ⟨⟨false,45975524255⟩,⟨false,46040275726⟩⟩, ⟨⟨true,4542071521⟩,⟨true,4533400542⟩⟩,
        ⟨⟨false,461552330⟩,⟨false,462666550⟩⟩, ⟨⟨true,48186490⟩,⟨true,48046052⟩⟩,
        ⟨⟨false,5083985⟩,⟨false,5101680⟩⟩, ⟨⟨true,547139⟩,⟨true,544700⟩⟩,
        ⟨⟨false,58838⟩,⟨false,59414⟩⟩, ⟨⟨true,6658⟩,⟨true,6292⟩⟩,
        ⟨⟨false,568⟩,⟨false,910⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5732332063484⟩,⟨false,5733819899296⟩⟩,
        ⟨⟨true,493035854241⟩,⟨true,492604084622⟩⟩,
        ⟨⟨false,46207158046⟩,⟨false,46272026786⟩⟩, ⟨⟨true,4566210661⟩,⟨true,4557514386⟩⟩,
        ⟨⟨false,464104126⟩,⟨false,465222390⟩⟩, ⟨⟨true,48460542⟩,⟨true,48319523⟩⟩,
        ⟨⟨false,5113597⟩,⟨false,5131357⟩⟩, ⟨⟨true,550377⟩,⟨true,547930⟩⟩,
        ⟨⟨false,59191⟩,⟨false,59768⟩⟩, ⟨⟨true,6697⟩,⟨true,6327⟩⟩,
        ⟨⟨false,570⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5898493161602⟩,⟨false,5899991413845⟩⟩, [
        ⟨⟨false,5875415466582⟩,⟨false,5876928854052⟩⟩,
        ⟨⟨true,492265913177⟩,⟨true,491825405387⟩⟩,
        ⟨⟨false,45992054637⟩,⟨false,46056986258⟩⟩, ⟨⟨true,4542277005⟩,⟨true,4533602701⟩⟩,
        ⟨⟨false,461554934⟩,⟨false,462669247⟩⟩, ⟨⟨true,48186553⟩,⟨true,48046067⟩⟩,
        ⟨⟨false,5083969⟩,⟨false,5101712⟩⟩, ⟨⟨true,547171⟩,⟨true,544684⟩⟩,
        ⟨⟨false,58822⟩,⟨false,59446⟩⟩, ⟨⟨true,6690⟩,⟨true,6276⟩⟩,
        ⟨⟨false,552⟩,⟨false,942⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5898493161602⟩,⟨false,5899991413845⟩⟩,
        ⟨⟨true,494540848210⟩,⟨true,494100460311⟩⟩,
        ⟨⟨false,46223689750⟩,⟨false,46288738645⟩⟩, ⟨⟨true,4566416161⟩,⟨true,4557716564⟩⟩,
        ⟨⟨false,464106730⟩,⟨false,465225087⟩⟩, ⟨⟨true,48460605⟩,⟨true,48319538⟩⟩,
        ⟨⟨false,5113581⟩,⟨false,5131389⟩⟩, ⟨⟨true,550409⟩,⟨true,547914⟩⟩,
        ⟨⟨false,59175⟩,⟨false,59800⟩⟩, ⟨⟨true,6729⟩,⟨true,6311⟩⟩,
        ⟨⟨false,554⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6013156427941⟩,⟨false,6014661826327⟩⟩, [
        ⟨⟨false,5990075615662⟩,⟨false,5991596176652⟩⟩,
        ⟨⟨true,491585612165⟩,⟨true,491139227366⟩⟩,
        ⟨⟨false,45998222032⟩,⟨false,46063232830⟩⟩, ⟨⟨true,4542213950⟩,⟨true,4533538442⟩⟩,
        ⟨⟨false,461555605⟩,⟨false,462669982⟩⟩, ⟨⟨true,48186566⟩,⟨true,48046032⟩⟩,
        ⟨⟨false,5083953⟩,⟨false,5101744⟩⟩, ⟨⟨true,547188⟩,⟨true,544653⟩⟩,
        ⟨⟨false,58806⟩,⟨false,59478⟩⟩, ⟨⟨true,6707⟩,⟨true,6245⟩⟩,
        ⟨⟨false,536⟩,⟨false,974⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6013156427941⟩,⟨false,6014661826327⟩⟩,
        ⟨⟨true,493860515233⟩,⟨true,493414250601⟩⟩,
        ⟨⟨false,46229857496⟩,⟨false,46294985567⟩⟩, ⟨⟨true,4566353101⟩,⟨true,4557652299⟩⟩,
        ⟨⟨false,464107401⟩,⟨false,465225822⟩⟩, ⟨⟨true,48460618⟩,⟨true,48319503⟩⟩,
        ⟨⟨false,5113565⟩,⟨false,5131421⟩⟩, ⟨⟨true,550426⟩,⟨true,547883⟩⟩,
        ⟨⟨false,59159⟩,⟨false,59832⟩⟩, ⟨⟨true,6746⟩,⟨true,6280⟩⟩,
        ⟨⟨false,538⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6091627338202⟩,⟨false,6093140921460⟩⟩, [
        ⟨⟨false,6068528424146⟩,⟨false,6070057247527⟩⟩,
        ⟨⟨true,489938912272⟩,⟨true,489488454452⟩⟩,
        ⟨⟨false,46034262104⟩,⟨false,46099435167⟩⟩, ⟨⟨true,4541394912⟩,⟨true,4532713729⟩⟩,
        ⟨⟨false,461574831⟩,⟨false,462689414⟩⟩, ⟨⟨true,48186124⟩,⟨true,48045539⟩⟩,
        ⟨⟨false,5083943⟩,⟨false,5101782⟩⟩, ⟨⟨true,547204⟩,⟨true,544621⟩⟩,
        ⟨⟨false,58790⟩,⟨false,59510⟩⟩, ⟨⟨true,6723⟩,⟨true,6213⟩⟩,
        ⟨⟨false,520⟩,⟨false,1006⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6091627338202⟩,⟨false,6093140921460⟩⟩,
        ⟨⟨true,492213403829⟩,⟨true,491763067213⟩⟩,
        ⟨⟨false,46265907235⟩,⟨false,46331197567⟩⟩, ⟨⟨true,4565533829⟩,⟨true,4556827352⟩⟩,
        ⟨⟨false,464126632⟩,⟨false,465245259⟩⟩, ⟨⟨true,48460176⟩,⟨true,48319010⟩⟩,
        ⟨⟨false,5113555⟩,⟨false,5131459⟩⟩, ⟨⟨true,550442⟩,⟨true,547851⟩⟩,
        ⟨⟨false,59143⟩,⟨false,59864⟩⟩, ⟨⟨true,6762⟩,⟨true,6248⟩⟩,
        ⟨⟨false,522⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6144886168629⟩,⟨false,6146407559462⟩⟩, [
        ⟨⟨false,6121751940357⟩,⟨false,6123288661807⟩⟩,
        ⟨⟨true,488016913701⟩,⟨true,487563595328⟩⟩,
        ⟨⟨false,46104677624⟩,⟨false,46170046144⟩⟩, ⟨⟨true,4538778705⟩,⟨true,4530086863⟩⟩,
        ⟨⟨false,461673320⟩,⟨false,462788488⟩⟩, ⟨⟨true,48182390⟩,⟨true,48041732⟩⟩,
        ⟨⟨false,5084064⟩,⟨false,5101951⟩⟩, ⟨⟨true,547220⟩,⟨true,544589⟩⟩,
        ⟨⟨false,58774⟩,⟨false,59542⟩⟩, ⟨⟨true,6739⟩,⟨true,6181⟩⟩,
        ⟨⟨false,504⟩,⟨false,1038⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6144886168629⟩,⟨false,6146407559462⟩⟩,
        ⟨⟨true,490290093187⟩,⟨true,489836897685⟩⟩,
        ⟨⟨false,46336372172⟩,⟨false,46401857945⟩⟩, ⟨⟨true,4562915735⟩,⟨true,4554198599⟩⟩,
        ⟨⟨false,464225194⟩,⟨false,465344407⟩⟩, ⟨⟨true,48456441⟩,⟨true,48315202⟩⟩,
        ⟨⟨false,5113676⟩,⟨false,5131628⟩⟩, ⟨⟨true,550458⟩,⟨true,547819⟩⟩,
        ⟨⟨false,59127⟩,⟨false,59896⟩⟩, ⟨⟨true,6778⟩,⟨true,6216⟩⟩,
        ⟨⟨false,506⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6180734843938⟩,⟨false,6182263017328⟩⟩, [
        ⟨⟨false,6157553045062⟩,⟨false,6159096632877⟩⟩,
        ⟨⟨true,486180354307⟩,⟨true,485725003835⟩⟩,
        ⟨⟨false,46199572795⟩,⟨false,46265136069⟩⟩, ⟨⟨true,4533840123⟩,⟨true,4525133747⟩⟩,
        ⟨⟨false,461932129⟩,⟨false,463048330⟩⟩, ⟨⟨true,48168756⟩,⟨true,48027985⟩⟩,
        ⟨⟨false,5084765⟩,⟨false,5102705⟩⟩, ⟨⟨true,547205⟩,⟨true,544526⟩⟩,
        ⟨⟨false,58758⟩,⟨false,59574⟩⟩, ⟨⟨true,6755⟩,⟨true,6149⟩⟩,
        ⟨⟨false,488⟩,⟨false,1070⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6180734843938⟩,⟨false,6182263017328⟩⟩,
        ⟨⟨true,488451058198⟩,⟨true,487995832516⟩⟩,
        ⟨⟨false,46431397092⟩,⟨false,46497077628⟩⟩, ⟨⟨true,4557970305⟩,⟨true,4549238630⟩⟩,
        ⟨⟨false,464484363⟩,⟨false,465604614⟩⟩, ⟨⟨true,48442786⟩,⟨true,48301436⟩⟩,
        ⟨⟨false,5114377⟩,⟨false,5132383⟩⟩, ⟨⟨true,550443⟩,⟨true,547756⟩⟩,
        ⟨⟨false,59111⟩,⟨false,59928⟩⟩, ⟨⟨true,6794⟩,⟨true,6184⟩⟩,
        ⟨⟨false,490⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6204665419866⟩,⟨false,6206199147863⟩⟩, [
        ⟨⟨false,6181430378565⟩,⟨false,6182979589714⟩⟩,
        ⟨⟨true,484591309045⟩,⟨true,484134502558⟩⟩,
        ⟨⟨false,46305780240⟩,⟨false,46371520019⟩⟩, ⟨⟨true,4526710663⟩,⟨true,4517987360⟩⟩,
        ⟨⟨false,462412755⟩,⟨false,463530463⟩⟩, ⟨⟨true,48136239⟩,⟨true,47995298⟩⟩,
        ⟨⟨false,5086953⟩,⟨false,5104953⟩⟩, ⟨⟨true,547078⟩,⟨true,544351⟩⟩,
        ⟨⟨false,58744⟩,⟨false,59608⟩⟩, ⟨⟨true,6771⟩,⟨true,6117⟩⟩,
        ⟨⟨false,472⟩,⟨false,1102⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6204665419866⟩,⟨false,6206199147863⟩⟩,
        ⟨⟨true,486858438989⟩,⟨true,486401759110⟩⟩,
        ⟨⟨false,46537845482⟩,⟨false,46603702566⟩⟩, ⟨⟨true,4550824532⟩,⟨true,4542075917⟩⟩,
        ⟨⟨false,464966096⟩,⟨false,466087858⟩⟩, ⟨⟨true,48410192⟩,⟨true,48268673⟩⟩,
        ⟨⟨false,5116570⟩,⟨false,5134634⟩⟩, ⟨⟨true,550316⟩,⟨true,547580⟩⟩,
        ⟨⟨false,59097⟩,⟨false,59962⟩⟩, ⟨⟨true,6810⟩,⟨true,6152⟩⟩,
        ⟨⟨false,474⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6220508212584⟩,⟨false,6222046302710⟩⟩, [
        ⟨⟨false,6197219955946⟩,⟨false,6198773581020⟩⟩,
        ⟨⟨true,483298695129⟩,⟨true,482840830803⟩⟩,
        ⟨⟨false,46411902622⟩,⟨false,46477793775⟩⟩, ⟨⟨true,4517972865⟩,⟨true,4509231906⟩⟩,
        ⟨⟨false,463134267⟩,⟨false,464253871⟩⟩, ⟨⟨true,48076512⟩,⟨true,47935336⟩⟩,
        ⟨⟨false,5091891⟩,⟨false,5109957⟩⟩, ⟨⟨true,546689⟩,⟨true,543911⟩⟩,
        ⟨⟨false,58755⟩,⟨false,59667⟩⟩, ⟨⟨true,6787⟩,⟨true,6085⟩⟩,
        ⟨⟨false,456⟩,⟨false,1134⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6220508212584⟩,⟨false,6222046302710⟩⟩,
        ⟨⟨true,485561443434⟩,⟨true,485103707388⟩⟩,
        ⟨⟨false,46644329676⟩,⟨false,46710338218⟩⟩, ⟨⟨true,4542056770⟩,⟨true,4533290476⟩⟩,
        ⟨⟨false,465690094⟩,⟨false,466813757⟩⟩, ⟨⟨true,48350259⟩,⟨true,48208503⟩⟩,
        ⟨⟨false,5121525⟩,⟨false,5139657⟩⟩, ⟨⟨true,549925⟩,⟨true,547139⟩⟩,
        ⟨⟨false,59108⟩,⟨false,60021⟩⟩, ⟨⟨true,6826⟩,⟨true,6120⟩⟩,
        ⟨⟨false,458⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6230910021692⟩,⟨false,6232451428685⟩⟩, [
        ⟨⟨false,6207572551199⟩,⟨false,6209129529566⟩⟩,
        ⟨⟨true,482291990997⟩,⟨true,481833343953⟩⟩,
        ⟨⟨false,46509996394⟩,⟨false,46576012724⟩⟩, ⟨⟨true,4508394839⟩,⟨true,4499636781⟩⟩,
        ⟨⟨false,464071411⟩,⟨false,465193164⟩⟩, ⟨⟨true,47984651⟩,⟨true,47843175⟩⟩,
        ⟨⟨false,5100895⟩,⟨false,5119038⟩⟩, ⟨⟨true,545822⟩,⟨true,542994⟩⟩,
        ⟨⟨false,58818⟩,⟨false,59778⟩⟩, ⟨⟨true,6803⟩,⟨true,6053⟩⟩,
        ⟨⟨false,440⟩,⟨false,1166⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6230910021692⟩,⟨false,6232451428685⟩⟩,
        ⟨⟨true,484549933882⟩,⟨true,484091416345⟩⟩,
        ⟨⟨false,46742893622⟩,⟨false,46809027475⟩⟩, ⟨⟨true,4532432644⟩,⟨true,4523649219⟩⟩,
        ⟨⟨false,466631766⟩,⟨false,467757587⟩⟩, ⟨⟨true,48257952⟩,⟨true,48115896⟩⟩,
        ⟨⟨false,5130573⟩,⟨false,5148780⟩⟩, ⟨⟨true,549055⟩,⟨true,546220⟩⟩,
        ⟨⟨false,59171⟩,⟨false,60134⟩⟩, ⟨⟨true,6842⟩,⟨true,6088⟩⟩,
        ⟨⟨false,442⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6237683076151⟩,⟨false,6239226939876⟩⟩, [
        ⟨⟨false,6214302640044⟩,⟨false,6215862099084⟩⟩,
        ⟨⟨true,481533643090⟩,⟨true,481074419358⟩⟩,
        ⟨⟨false,46595578707⟩,⟨false,46661695750⟩⟩, ⟨⟨true,4498721708⟩,⟨true,4489947948⟩⟩,
        ⟨⟨false,465166423⟩,⟨false,466290465⟩⟩, ⟨⟨true,47860519⟩,⟨true,47718689⟩⟩,
        ⟨⟨false,5114969⟩,⟨false,5133199⟩⟩, ⟨⟨true,544244⟩,⟨true,541363⟩⟩,
        ⟨⟨false,58977⟩,⟨false,59987⟩⟩, ⟨⟨true,6806⟩,⟨true,6008⟩⟩,
        ⟨⟨false,424⟩,⟨false,1198⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6237683076151⟩,⟨false,6239226939876⟩⟩,
        ⟨⟨true,483786729567⟩,⟨true,483327636034⟩⟩,
        ⟨⟨false,46829025689⟩,⟨false,46895260435⟩⟩, ⟨⟨true,4522697180⟩,⟨true,4513898010⟩⟩,
        ⟨⟨false,467733856⟩,⟨false,468861976⟩⟩, ⟨⟨true,48133015⟩,⟨true,47990606⟩⟩,
        ⟨⟨false,5144737⟩,⟨false,5163033⟩⟩, ⟨⟨true,547463⟩,⟨true,544577⟩⟩,
        ⟨⟨false,59332⟩,⟨false,60344⟩⟩, ⟨⟨true,6845⟩,⟨true,6043⟩⟩,
        ⟨⟨false,426⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5679082571395⟩,⟨false,5685942819730⟩⟩, [
        ⟨⟨false,5642876009836⟩,⟨false,5649743346800⟩⟩,
        ⟨⟨true,638578009374⟩,⟨true,637298956129⟩⟩,
        ⟨⟨false,72072548617⟩,⟨false,72274895242⟩⟩, ⟨⟨true,8191122673⟩,⟨true,8161587742⟩⟩,
        ⟨⟨false,925445421⟩,⟨false,929555164⟩⟩, ⟨⟨true,105627081⟩,⟨true,105072914⟩⟩,
        ⟨⟨false,11944992⟩,⟨false,12018104⟩⟩, ⟨⟨true,1369157⟩,⟨true,1359636⟩⟩,
        ⟨⟨false,154938⟩,⟨false,156188⟩⟩, ⟨⟨true,17857⟩,⟨true,17663⟩⟩,
        ⟨⟨false,1995⟩,⟨false,2065⟩⟩, ⟨⟨true,261⟩,⟨true,203⟩⟩], [
        ⟨⟨false,5679082571395⟩,⟨false,5685942819730⟩⟩,
        ⟨⟨true,642680636568⟩,⟨true,641399066903⟩⟩,
        ⟨⟨false,72537465486⟩,⟨false,72740478699⟩⟩, ⟨⟨true,8244028225⟩,⟨true,8214373758⟩⟩,
        ⟨⟨false,931446347⟩,⟨false,935574725⟩⟩, ⟨⟨true,106312849⟩,⟨true,105755985⟩⟩,
        ⟨⟨false,12022841⟩,⟨false,12096328⟩⟩, ⟨⟨true,1378089⟩,⟨true,1368520⟩⟩,
        ⟨⟨false,155953⟩,⟨false,157210⟩⟩, ⟨⟨true,17973⟩,⟨true,17778⟩⟩,
        ⟨⟨false,2006⟩,⟨false,2077⟩⟩, ⟨⟨true,262⟩,⟨true,205⟩⟩, ⟨⟨false,0⟩,⟨false,54⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9245108569954⟩,⟨false,9255747046692⟩⟩, [
        ⟨⟨false,9191613265490⟩,⟨false,9202266769727⟩⟩,
        ⟨⟨true,988520543291⟩,⟨true,986567367675⟩⟩,
        ⟨⟨false,106509323896⟩,⟨false,106808333823⟩⟩,
        ⟨⟨true,11605068402⟩,⟨true,11562956148⟩⟩, ⟨⟨false,1261989344⟩,⟨false,1267648049⟩⟩,
        ⟨⟨true,139167293⟩,⟨true,138428921⟩⟩, ⟨⟨false,15256574⟩,⟨false,15351093⟩⟩,
        ⟨⟨true,1700933⟩,⟨true,1688936⟩⟩, ⟨⟨false,187722⟩,⟨false,189281⟩⟩,
        ⟨⟨true,21184⟩,⟨true,20912⟩⟩, ⟨⟨false,2295⟩,⟨false,2420⟩⟩, ⟨⟨true,320⟩,⟨true,209⟩⟩], [
        ⟨⟨false,9245108569954⟩,⟨false,9255747046692⟩⟩,
        ⟨⟨true,994331551591⟩,⟨true,992375125178⟩⟩,
        ⟨⟨false,107143202972⟩,⟨false,107443104701⟩⟩,
        ⟨⟨true,11674758181⟩,⟨true,11632488724⟩⟩, ⟨⟨false,1269652886⟩,⟨false,1275335513⟩⟩,
        ⟨⟨true,140019083⟩,⟨true,139277329⟩⟩, ⟨⟨false,15350889⟩,⟨false,15445869⟩⟩,
        ⟨⟨true,1711515⟩,⟨true,1699463⟩⟩, ⟨⟨false,188901⟩,⟨false,190469⟩⟩,
        ⟨⟨true,21316⟩,⟨true,21043⟩⟩, ⟨⟨false,2308⟩,⟨false,2436⟩⟩, ⟨⟨true,321⟩,⟨true,211⟩⟩,
        ⟨⟨true,16⟩,⟨false,86⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11464163425629⟩,⟨false,11476823691473⟩⟩, [
        ⟨⟨false,11402853635873⟩,⟨false,11415534911156⟩⟩,
        ⟨⟨true,1174205613378⟩,⟨true,1171903772103⟩⟩,
        ⟨⟨false,122082235299⟩,⟨false,122425843598⟩⟩,
        ⟨⟨true,12921872614⟩,⟨true,12874690459⟩⟩, ⟨⟨false,1372745740⟩,⟨false,1378945525⟩⟩,
        ⟨⟨true,148596654⟩,⟨true,147802716⟩⟩, ⟨⟨false,16051733⟩,⟨false,16151838⟩⟩,
        ⟨⟨true,1769101⟩,⟨true,1756523⟩⟩, ⟨⟨false,193461⟩,⟨false,195115⟩⟩,
        ⟨⟨true,21704⟩,⟨true,21378⟩⟩, ⟨⟨false,2311⟩,⟨false,2488⟩⟩, ⟨⟨true,352⟩,⟨true,193⟩⟩], [
        ⟨⟨false,11464163425629⟩,⟨false,11476823691473⟩⟩,
        ⟨⟨true,1180675009240⟩,⟨true,1178369762448⟩⟩,
        ⟨⟨false,122771692735⟩,⟨false,123116262518⟩⟩,
        ⟨⟨true,12996277051⟩,⟨true,12948926914⟩⟩, ⟨⟨false,1380808317⟩,⟨false,1387033354⟩⟩,
        ⟨⟨true,149482518⟩,⟨true,148685052⟩⟩, ⟨⟨false,16148938⟩,⟨false,16249521⟩⟩,
        ⟨⟨true,1779932⟩,⟨true,1767298⟩⟩, ⟨⟨false,194661⟩,⟨false,196325⟩⟩,
        ⟨⟨true,21840⟩,⟨true,21513⟩⟩, ⟨⟨false,2325⟩,⟨false,2504⟩⟩, ⟨⟨true,353⟩,⟨true,195⟩⟩,
        ⟨⟨true,32⟩,⟨false,118⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12832612944822⟩,⟨false,12846317031535⟩⟩, [
        ⟨⟨false,12768018732572⟩,⟨false,12781747596380⟩⟩,
        ⟨⟨true,1268748954245⟩,⟨true,1266269591067⟩⟩,
        ⟨⟨false,128629435147⟩,⟨false,128992822668⟩⟩,
        ⟨⟨true,13379685170⟩,⟨true,13330594058⟩⟩, ⟨⟨false,1404604310⟩,⟨false,1410975523⟩⟩,
        ⟨⟨true,150845349⟩,⟨true,150036636⟩⟩, ⟨⟨false,16208880⟩,⟨false,16310256⟩⟩,
        ⟨⟨true,1780311⟩,⟨true,1767597⟩⟩, ⟨⟨false,194222⟩,⟨false,195932⟩⟩,
        ⟨⟨true,21785⟩,⟨true,21410⟩⟩, ⟨⟨false,2295⟩,⟨false,2520⟩⟩, ⟨⟨true,384⟩,⟨true,177⟩⟩], [
        ⟨⟨false,12832612944822⟩,⟨false,12846317031535⟩⟩,
        ⟨⟨true,1275447061464⟩,⟨true,1272964288098⟩⟩,
        ⟨⟨false,129334874718⟩,⟨false,129699243123⟩⟩,
        ⟨⟨true,13455213009⟩,⟨true,13405951197⟩⟩, ⟨⟨false,1412745731⟩,⟨false,1419142485⟩⟩,
        ⟨⟨true,151736806⟩,⟨true,150924533⟩⟩, ⟨⟨false,16306481⟩,⟨false,16408331⟩⟩,
        ⟨⟨true,1791170⟩,⟨true,1778399⟩⟩, ⟨⟨false,195425⟩,⟨false,197146⟩⟩,
        ⟨⟨true,21922⟩,⟨true,21545⟩⟩, ⟨⟨false,2309⟩,⟨false,2536⟩⟩, ⟨⟨true,385⟩,⟨true,179⟩⟩,
        ⟨⟨true,48⟩,⟨false,150⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13668921872778⟩,⟨false,13683139891718⟩⟩, [
        ⟨⟨false,13603082912236⟩,⟨false,13617327764404⟩⟩,
        ⟨⟨true,1314220873709⟩,⟨true,1311652374545⟩⟩,
        ⟨⟨false,131110827355⟩,⟨false,131482526780⟩⟩,
        ⟨⟨true,13516810705⟩,⟨true,13467067880⟩⟩, ⟨⟨false,1412152712⟩,⟨false,1418571065⟩⟩,
        ⟨⟨true,151268385⟩,⟨true,150456386⟩⟩, ⟨⟨false,16232327⟩,⟨false,16333954⟩⟩,
        ⟨⟨true,1781666⟩,⟨true,1768893⟩⟩, ⟨⟨false,194271⟩,⟨false,196031⟩⟩,
        ⟨⟨true,21817⟩,⟨true,21394⟩⟩, ⟨⟨false,2279⟩,⟨false,2552⟩⟩, ⟨⟨true,416⟩,⟨true,161⟩⟩], [
        ⟨⟨false,13668921872778⟩,⟨false,13683139891718⟩⟩,
        ⟨⟨true,1320987425825⟩,⟨true,1318415531460⟩⟩,
        ⟨⟨false,131820053477⟩,⟨false,132192738521⟩⟩,
        ⟨⟨true,13592549697⟩,⟨true,13542635588⟩⟩, ⟨⟨false,1420305904⟩,⟨false,1426749850⟩⟩,
        ⟨⟨true,152160508⟩,⟨true,151344943⟩⟩, ⟨⟨false,16329967⟩,⟨false,16432068⟩⟩,
        ⟨⟨true,1792528⟩,⟨true,1779696⟩⟩, ⟨⟨false,195474⟩,⟨false,197245⟩⟩,
        ⟨⟨true,21954⟩,⟨true,21529⟩⟩, ⟨⟨false,2293⟩,⟨false,2568⟩⟩, ⟨⟨true,417⟩,⟨true,163⟩⟩,
        ⟨⟨true,64⟩,⟨false,182⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14175424721422⟩,⟨false,14189878946975⟩⟩, [
        ⟨⟨false,14109185228460⟩,⟨false,14123667251819⟩⟩,
        ⟨⟨true,1334247731369⟩,⟨true,1331634799767⟩⟩,
        ⟨⟨false,131908984142⟩,⟨false,132283911232⟩⟩,
        ⟨⟨true,13549234186⟩,⟨true,13499300186⟩⟩, ⟨⟨false,1413467775⟩,⟨false,1419896530⟩⟩,
        ⟨⟨true,151323105⟩,⟨true,150510539⟩⟩, ⟨⟨false,16234554⟩,⟨false,16336254⟩⟩,
        ⟨⟨true,1781787⟩,⟨true,1768963⟩⟩, ⟨⟨false,194255⟩,⟨false,196063⟩⟩,
        ⟨⟨true,21849⟩,⟨true,21378⟩⟩, ⟨⟨false,2263⟩,⟨false,2584⟩⟩, ⟨⟨true,448⟩,⟨true,145⟩⟩], [
        ⟨⟨false,14175424721422⟩,⟨false,14189878946975⟩⟩,
        ⟨⟨true,1341030450203⟩,⟨true,1338414131367⟩⟩,
        ⟨⟨false,132618870186⟩,⟨false,132994783875⟩⟩,
        ⟨⟨true,13625000456⟩,⟨true,13574895076⟩⟩, ⟨⟨false,1421622095⟩,⟨false,1428076449⟩⟩,
        ⟨⟨true,152215276⟩,⟨true,151399139⟩⟩, ⟨⟨false,16332196⟩,⟨false,16434370⟩⟩,
        ⟨⟨true,1792649⟩,⟨true,1779766⟩⟩, ⟨⟨false,195458⟩,⟨false,197277⟩⟩,
        ⟨⟨true,21986⟩,⟨true,21513⟩⟩, ⟨⟨false,2277⟩,⟨false,2600⟩⟩, ⟨⟨true,449⟩,⟨true,147⟩⟩,
        ⟨⟨true,80⟩,⟨false,214⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14479425193122⟩,⟨false,14493976165948⟩⟩, [
        ⟨⟨false,14413090978513⟩,⟨false,14427670110453⟩⟩,
        ⟨⟨true,1341726013885⟩,⟨true,1339090829287⟩⟩,
        ⟨⟨false,132097490350⟩,⟨false,132473503813⟩⟩,
        ⟨⟨true,13554170788⟩,⟨true,13504194385⟩⟩, ⟨⟨false,1413597775⟩,⟨false,1420028077⟩⟩,
        ⟨⟨true,151326697⟩,⟨true,150514043⟩⟩, ⟨⟨false,16234626⟩,⟨false,16336377⟩⟩,
        ⟨⟨true,1781819⟩,⟨true,1768947⟩⟩, ⟨⟨false,194239⟩,⟨false,196095⟩⟩,
        ⟨⟨true,21881⟩,⟨true,21362⟩⟩, ⟨⟨false,2247⟩,⟨false,2616⟩⟩, ⟨⟨true,480⟩,⟨true,129⟩⟩], [
        ⟨⟨false,14479425193122⟩,⟨false,14493976165948⟩⟩,
        ⟨⟨true,1348511189895⟩,⟨true,1345872619968⟩⟩,
        ⟨⟨false,132807441715⟩,⟨false,133184441933⟩⟩,
        ⟨⟨true,13629938837⟩,⟨true,13579791043⟩⟩, ⟨⟨false,1421752144⟩,⟨false,1428208047⟩⟩,
        ⟨⟨true,152218868⟩,⟨true,151402643⟩⟩, ⟨⟨false,16332268⟩,⟨false,16434493⟩⟩,
        ⟨⟨true,1792681⟩,⟨true,1779750⟩⟩, ⟨⟨false,195442⟩,⟨false,197309⟩⟩,
        ⟨⟨true,22018⟩,⟨true,21497⟩⟩, ⟨⟨false,2261⟩,⟨false,2632⟩⟩, ⟨⟨true,481⟩,⟨true,131⟩⟩,
        ⟨⟨true,96⟩,⟨false,246⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14660244095019⟩,⟨false,14674825847136⟩⟩, [
        ⟨⟨false,14593899944638⟩,⟨false,14608509930189⟩⟩,
        ⟨⟨true,1343455105267⟩,⟨true,1340808518695⟩⟩,
        ⟨⟨false,132117164214⟩,⟨false,132493422794⟩⟩,
        ⟨⟨true,13554423349⟩,⟨true,13504442328⟩⟩, ⟨⟨false,1413601059⟩,⟨false,1420031478⟩⟩,
        ⟨⟨true,151326771⟩,⟨true,150514068⟩⟩, ⟨⟨false,16234610⟩,⟨false,16336409⟩⟩,
        ⟨⟨true,1781851⟩,⟨true,1768931⟩⟩, ⟨⟨false,194223⟩,⟨false,196127⟩⟩,
        ⟨⟨true,21913⟩,⟨true,21346⟩⟩, ⟨⟨false,2231⟩,⟨false,2648⟩⟩, ⟨⟨true,512⟩,⟨true,113⟩⟩], [
        ⟨⟨false,14660244095019⟩,⟨false,14674825847136⟩⟩,
        ⟨⟨true,1350240406395⟩,⟨true,1347590434514⟩⟩,
        ⟨⟨false,132827117246⟩,⟨false,133204362589⟩⟩,
        ⟨⟨true,13630191420⟩,⟨true,13580039008⟩⟩, ⟨⟨false,1421755428⟩,⟨false,1428211449⟩⟩,
        ⟨⟨true,152218942⟩,⟨true,151402668⟩⟩, ⟨⟨false,16332252⟩,⟨false,16434525⟩⟩,
        ⟨⟨true,1792713⟩,⟨true,1779734⟩⟩, ⟨⟨false,195426⟩,⟨false,197341⟩⟩,
        ⟨⟨true,22050⟩,⟨true,21481⟩⟩, ⟨⟨false,2245⟩,⟨false,2664⟩⟩, ⟨⟨true,513⟩,⟨true,115⟩⟩,
        ⟨⟨true,112⟩,⟨false,278⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14766820364152⟩,⟨false,14781419257724⟩⟩, [
        ⟨⟨false,14700473529547⟩,⟨false,14715100686240⟩⟩,
        ⟨⟨true,1342862588789⟩,⟨true,1340209490062⟩⟩,
        ⟨⟨false,132122462465⟩,⟨false,132498801815⟩⟩,
        ⟨⟨true,13554370011⟩,⟨true,13504387805⟩⟩, ⟨⟨false,1413601618⟩,⟨false,1420032097⟩⟩,
        ⟨⟨true,151326784⟩,⟨true,150514033⟩⟩, ⟨⟨false,16234594⟩,⟨false,16336441⟩⟩,
        ⟨⟨true,1781868⟩,⟨true,1768900⟩⟩, ⟨⟨false,194207⟩,⟨false,196159⟩⟩,
        ⟨⟨true,21930⟩,⟨true,21315⟩⟩, ⟨⟨false,2215⟩,⟨false,2680⟩⟩, ⟨⟨true,529⟩,⟨true,82⟩⟩], [
        ⟨⟨false,14766820364152⟩,⟨false,14781419257724⟩⟩,
        ⟨⟨true,1349647862826⟩,⟨true,1346991379041⟩⟩,
        ⟨⟨false,132832415790⟩,⟨false,133209741907⟩⟩,
        ⟨⟨true,13630138079⟩,⟨true,13579984483⟩⟩, ⟨⟨false,1421755987⟩,⟨false,1428212068⟩⟩,
        ⟨⟨true,152218955⟩,⟨true,151402633⟩⟩, ⟨⟨false,16332236⟩,⟨false,16434557⟩⟩,
        ⟨⟨true,1792730⟩,⟨true,1779703⟩⟩, ⟨⟨false,195410⟩,⟨false,197373⟩⟩,
        ⟨⟨true,22067⟩,⟨true,21450⟩⟩, ⟨⟨false,2229⟩,⟨false,2696⟩⟩, ⟨⟨true,530⟩,⟨true,84⟩⟩,
        ⟨⟨true,128⟩,⟨false,310⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14829067291002⟩,⟨false,14843686076179⟩⟩, [
        ⟨⟨false,14762706367061⟩,⟨false,14777353490922⟩⟩,
        ⟨⟨true,1341570411943⟩,⟨true,1338913067933⟩⟩,
        ⟨⟨false,132150479313⟩,⟨false,132526983794⟩⟩,
        ⟨⟨true,13553738179⟩,⟨true,13503750455⟩⟩, ⟨⟨false,1413616350⟩,⟨false,1420047035⟩⟩,
        ⟨⟨true,151326454⟩,⟨true,150513648⟩⟩, ⟨⟨false,16234581⟩,⟨false,16336476⟩⟩,
        ⟨⟨true,1781884⟩,⟨true,1768868⟩⟩, ⟨⟨false,194191⟩,⟨false,196191⟩⟩,
        ⟨⟨true,21946⟩,⟨true,21283⟩⟩, ⟨⟨false,2199⟩,⟨false,2712⟩⟩, ⟨⟨true,545⟩,⟨true,50⟩⟩], [
        ⟨⟨false,14829067291002⟩,⟨false,14843686076179⟩⟩,
        ⟨⟨true,1348355368202⟩,⟨true,1345694640014⟩⟩,
        ⟨⟨false,132860440054⟩,⟨false,133237931307⟩⟩,
        ⟨⟨true,13629506070⟩,⟨true,13579346954⟩⟩, ⟨⟨false,1421770726⟩,⟨false,1428227011⟩⟩,
        ⟨⟨true,152218625⟩,⟨true,151402248⟩⟩, ⟨⟨false,16332223⟩,⟨false,16434592⟩⟩,
        ⟨⟨true,1792746⟩,⟨true,1779671⟩⟩, ⟨⟨false,195394⟩,⟨false,197405⟩⟩,
        ⟨⟨true,22083⟩,⟨true,21418⟩⟩, ⟨⟨false,2213⟩,⟨false,2728⟩⟩, ⟨⟨true,546⟩,⟨true,52⟩⟩,
        ⟨⟨true,144⟩,⟨false,342⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14865096234812⟩,⟨false,14879732418550⟩⟩, [
        ⟨⟨false,14798711474255⟩,⟨false,14813376072637⟩⟩,
        ⟨⟨true,1340272390861⟩,⟨true,1337612161314⟩⟩,
        ⟨⟨false,132197965026⟩,⟨false,132574659402⟩⟩,
        ⟨⟨true,13551975758⟩,⟨true,13501978038⟩⟩, ⟨⟨false,1413682654⟩,⟨false,1420113866⟩⟩,
        ⟨⟨true,151323948⟩,⟨true,150511071⟩⟩, ⟨⟨false,16234656⟩,⟨false,16336600⟩⟩,
        ⟨⟨true,1781900⟩,⟨true,1768836⟩⟩, ⟨⟨false,194175⟩,⟨false,196223⟩⟩,
        ⟨⟨true,21962⟩,⟨true,21251⟩⟩, ⟨⟨false,2183⟩,⟨false,2744⟩⟩, ⟨⟨true,561⟩,⟨true,18⟩⟩], [
        ⟨⟨false,14865096234812⟩,⟨false,14879732418550⟩⟩,
        ⟨⟨true,1347056462504⟩,⟨true,1344392849962⟩⟩,
        ⟨⟨false,132907959058⟩,⟨false,133285640213⟩⟩,
        ⟨⟨true,13627742377⟩,⟨true,13577573267⟩⟩, ⟨⟨false,1421837078⟩,⟨false,1428293891⟩⟩,
        ⟨⟨true,152216117⟩,⟨true,151399669⟩⟩, ⟨⟨false,16332298⟩,⟨false,16434716⟩⟩,
        ⟨⟨true,1792762⟩,⟨true,1779639⟩⟩, ⟨⟨false,195378⟩,⟨false,197437⟩⟩,
        ⟨⟨true,22099⟩,⟨true,21386⟩⟩, ⟨⟨false,2197⟩,⟨false,2760⟩⟩, ⟨⟨true,562⟩,⟨true,20⟩⟩,
        ⟨⟨true,160⟩,⟨false,374⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14885762469609⟩,⟨false,14900412104504⟩⟩, [
        ⟨⟨false,14819350131716⟩,⟨false,14834028239751⟩⟩,
        ⟨⟨true,1339211123782⟩,⟨true,1336548887981⟩⟩,
        ⟨⟨false,132252934027⟩,⟨false,132629807220⟩⟩,
        ⟨⟨true,13549107727⟩,⟨true,13499096923⟩⟩, ⟨⟨false,1413833359⟩,⟨false,1420265486⟩⟩,
        ⟨⟨true,151315995⟩,⟨true,150503014⟩⟩, ⟨⟨false,16235056⟩,⟨false,16337051⟩⟩,
        ⟨⟨true,1781902⟩,⟨true,1768789⟩⟩, ⟨⟨false,194159⟩,⟨false,196255⟩⟩,
        ⟨⟨true,21978⟩,⟨true,21219⟩⟩, ⟨⟨false,2167⟩,⟨false,2776⟩⟩, ⟨⟨true,577⟩,⟨false,14⟩⟩], [
        ⟨⟨false,14885762469609⟩,⟨false,14900412104504⟩⟩,
        ⟨⟨true,1345993756619⟩,⟨true,1343328138868⟩⟩,
        ⟨⟨false,132963003669⟩,⟨false,133340863689⟩⟩,
        ⟨⟨true,13624870346⟩,⟨true,13574688141⟩⟩, ⟨⟨false,1421987995⟩,⟨false,1428445726⟩⟩,
        ⟨⟨true,152208151⟩,⟨true,151391601⟩⟩, ⟨⟨false,16332698⟩,⟨false,16435169⟩⟩,
        ⟨⟨true,1792764⟩,⟨true,1779592⟩⟩, ⟨⟨false,195362⟩,⟨false,197469⟩⟩,
        ⟨⟨true,22115⟩,⟨true,21354⟩⟩, ⟨⟨false,2181⟩,⟨false,2792⟩⟩, ⟨⟨true,578⟩,⟨false,12⟩⟩,
        ⟨⟨true,176⟩,⟨false,406⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14897510022213⟩,⟨false,14912169330929⟩⟩, [
        ⟨⟨false,14831071274863⟩,⟨false,14845759094856⟩⟩,
        ⟨⟨true,1338427299119⟩,⟨true,1335763636132⟩⟩,
        ⟨⟨false,132305577877⟩,⟨false,132682604301⟩⟩,
        ⟨⟨true,13545556516⟩,⟨true,13495531486⟩⟩, ⟨⟨false,1414073949⟩,⟨false,1420507324⟩⟩,
        ⟨⟨true,151299648⟩,⟨true,150486519⟩⟩, ⟨⟨false,16236151⟩,⟨false,16338201⟩⟩,
        ⟨⟨true,1781850⟩,⟨true,1768689⟩⟩, ⟨⟨false,194143⟩,⟨false,196287⟩⟩,
        ⟨⟨true,21994⟩,⟨true,21187⟩⟩, ⟨⟨false,2151⟩,⟨false,2808⟩⟩, ⟨⟨true,593⟩,⟨false,46⟩⟩], [
        ⟨⟨false,14897510022213⟩,⟨false,14912169330929⟩⟩,
        ⟨⟨true,1345208150400⟩,⟨true,1342541106152⟩⟩,
        ⟨⟨false,133015768221⟩,⟨false,133393781562⟩⟩,
        ⟨⟨true,13621310923⟩,⟨true,13571114476⟩⟩, ⟨⟨false,1422229146⟩,⟨false,1428688127⟩⟩,
        ⟨⟨true,152191764⟩,⟨true,151375067⟩⟩, ⟨⟨false,16333795⟩,⟨false,16436321⟩⟩,
        ⟨⟨true,1792712⟩,⟨true,1779492⟩⟩, ⟨⟨false,195346⟩,⟨false,197501⟩⟩,
        ⟨⟨true,22131⟩,⟨true,21322⟩⟩, ⟨⟨false,2165⟩,⟨false,2824⟩⟩, ⟨⟨true,594⟩,⟨false,44⟩⟩,
        ⟨⟨true,192⟩,⟨false,438⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14904127761401⟩,⟨false,14918793692522⟩⟩, [
        ⟨⟨false,14837666476274⟩,⟨false,14852360939946⟩⟩,
        ⟨⟨true,1337883822443⟩,⟨true,1335219149127⟩⟩,
        ⟨⟨false,132350492640⟩,⟨false,132727642904⟩⟩,
        ⟨⟨true,13541833853⟩,⟨true,13491795014⟩⟩, ⟨⟨false,1414383388⟩,⟨false,1420818222⟩⟩,
        ⟨⟨true,151273874⟩,⟨true,150460555⟩⟩, ⟨⟨false,16238284⟩,⟨false,16340396⟩⟩,
        ⟨⟨true,1781694⟩,⟨true,1768482⟩⟩, ⟨⟨false,194134⟩,⟨false,196326⟩⟩,
        ⟨⟨true,22010⟩,⟨true,21155⟩⟩, ⟨⟨false,2135⟩,⟨false,2840⟩⟩, ⟨⟨true,609⟩,⟨false,78⟩⟩], [
        ⟨⟨false,14904127761401⟩,⟨false,14918793692522⟩⟩,
        ⟨⟨true,1344662805659⟩,⟨true,1341994751174⟩⟩,
        ⟨⟨false,133060838261⟩,⟨false,133438975595⟩⟩,
        ⟨⟨true,13617575314⟩,⟨true,13567365031⟩⟩, ⟨⟨false,1422539668⟩,⟨false,1429000110⟩⟩,
        ⟨⟨true,152165898⟩,⟨true,151349013⟩⟩, ⟨⟨false,16335936⟩,⟨false,16438524⟩⟩,
        ⟨⟨true,1792555⟩,⟨true,1779284⟩⟩, ⟨⟨false,195337⟩,⟨false,197540⟩⟩,
        ⟨⟨true,22147⟩,⟨true,21290⟩⟩, ⟨⟨false,2149⟩,⟨false,2856⟩⟩, ⟨⟨true,610⟩,⟨false,76⟩⟩,
        ⟨⟨true,208⟩,⟨false,470⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14907822197023⟩,⟨false,14922492497074⟩⟩, [
        ⟨⟨false,14841343141640⟩,⟨false,14856041983901⟩⟩,
        ⟨⟨true,1337523445591⟩,⟨true,1334858069914⟩⟩,
        ⟨⟨false,132385889073⟩,⟨false,132763135774⟩⟩,
        ⟨⟨true,13538350046⟩,⟨true,13488298779⟩⟩, ⟨⟨false,1414726976⟩,⟨false,1421163352⟩⟩,
        ⟨⟨true,151239938⟩,⟨true,150426395⟩⟩, ⟨⟨false,16241624⟩,⟨false,16343803⟩⟩,
        ⟨⟨true,1781384⟩,⟨true,1768122⟩⟩, ⟨⟨false,194143⟩,⟨false,196383⟩⟩,
        ⟨⟨true,22026⟩,⟨true,21123⟩⟩, ⟨⟨false,2119⟩,⟨false,2872⟩⟩, ⟨⟨true,625⟩,⟨false,110⟩⟩], [
        ⟨⟨false,14907822197023⟩,⟨false,14922492497074⟩⟩,
        ⟨⟨true,1344300679751⟩,⟨true,1341631922474⟩⟩,
        ⟨⟨false,133096407207⟩,⟨false,133474641156⟩⟩,
        ⟨⟨true,13614074461⟩,⟨true,13563851713⟩⟩, ⟨⟨false,1422884949⟩,⟨false,1429346932⟩⟩,
        ⟨⟨true,152131792⟩,⟨true,151314686⟩⟩, ⟨⟨false,16339292⟩,⟨false,16441948⟩⟩,
        ⟨⟨true,1792243⟩,⟨true,1778921⟩⟩, ⟨⟨false,195346⟩,⟨false,197597⟩⟩,
        ⟨⟨true,22163⟩,⟨true,21258⟩⟩, ⟨⟨false,2133⟩,⟨false,2888⟩⟩, ⟨⟨true,626⟩,⟨false,108⟩⟩,
        ⟨⟨true,224⟩,⟨false,502⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14909866111712⟩,⟨false,14924539210033⟩⟩, [
        ⟨⟨false,14843373845053⟩,⟨false,14858075488213⟩⟩,
        ⟨⟨true,1337292535843⟩,⟨true,1334626682116⟩⟩,
        ⟨⟨false,132412186499⟩,⟨false,132789506164⟩⟩,
        ⟨⟨true,13535350498⟩,⟨true,13485288674⟩⟩, ⟨⟨false,1415069634⟩,⟨false,1421507506⟩⟩,
        ⟨⟨true,151200752⟩,⟨true,150386965⟩⟩, ⟨⟨false,16246093⟩,⟨false,16348348⟩⟩,
        ⟨⟨true,1780893⟩,⟨true,1767579⟩⟩, ⟨⟨false,194178⟩,⟨false,196467⟩⟩,
        ⟨⟨true,22042⟩,⟨true,21091⟩⟩, ⟨⟨false,2103⟩,⟨false,2904⟩⟩, ⟨⟨true,641⟩,⟨false,142⟩⟩], [
        ⟨⟨false,14909866111712⟩,⟨false,14924539210033⟩⟩,
        ⟨⟨true,1344068263058⟩,⟨true,1341399026951⟩⟩,
        ⟨⟨false,133122876791⟩,⟨false,133501183921⟩⟩,
        ⟨⟨true,13611055215⟩,⟨true,13560821869⟩⟩, ⟨⟨false,1423229859⟩,⟨false,1429693347⟩⟩,
        ⟨⟨true,152092347⟩,⟨true,151274997⟩⟩, ⟨⟨false,16343792⟩,⟨false,16446522⟩⟩,
        ⟨⟨true,1791748⟩,⟨true,1778373⟩⟩, ⟨⟨false,195382⟩,⟨false,197682⟩⟩,
        ⟨⟨true,22179⟩,⟨true,21226⟩⟩, ⟨⟨false,2117⟩,⟨false,2920⟩⟩, ⟨⟨true,642⟩,⟨false,140⟩⟩,
        ⟨⟨true,240⟩,⟨false,534⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,775548380306⟩,⟨true,765731312201⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,775548380306⟩,⟨true,765731312201⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z16B1
