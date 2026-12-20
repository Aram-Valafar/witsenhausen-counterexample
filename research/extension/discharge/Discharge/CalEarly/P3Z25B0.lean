import Discharge.CalEarly.P3Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z25B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z25D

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

private def midA : Iv := ⟨⟨false,22436383628111⟩,⟨false,22438422470634⟩⟩
private def halfA : Iv := ⟨⟨false,4007401140627⟩,⟨false,4007464450642⟩⟩
private def midB : Iv := ⟨⟨false,30607919998577⟩,⟨false,30608971074847⟩⟩
private def halfB : Iv := ⟨⟨false,4163084153569⟩,⟨false,4164135229839⟩⟩
private def midDiff : Iv := ⟨⟨true,8171536370468⟩,⟨true,8170548604209⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134296036891⟩,⟨true,4134243717674⟩⟩,
    ⟨⟨false,131935927509⟩,⟨false,131936854136⟩⟩, ⟨⟨false,1168675643⟩,⟨false,1168766529⟩⟩,
    ⟨⟨true,13627183⟩,⟨true,13627052⟩⟩, ⟨⟨true,1037282⟩,⟨true,1037189⟩⟩,
    ⟨⟨false,10983⟩,⟨false,10987⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134241332056⟩,⟨false,4134298458439⟩⟩,
    ⟨⟨false,132466412001⟩,⟨false,132502429666⟩⟩, ⟨⟨false,1467877684⟩,⟨false,1468549076⟩⟩,
    ⟨⟨true,12654966⟩,⟨true,12642234⟩⟩, ⟨⟨true,1329892⟩,⟨true,1328613⟩⟩,
    ⟨⟨false,5861⟩,⟨false,5885⟩⟩, ⟨⟨false,2062⟩,⟨false,2071⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1776280643584⟩,⟨false,1776862259987⟩⟩, [
        ⟨⟨false,1765149302512⟩,⟨false,1765736171902⟩⟩,
        ⟨⟨true,197856333215⟩,⟨true,197699807627⟩⟩,
        ⟨⟨false,22173208901⟩,⟨false,22201173674⟩⟩, ⟨⟨true,2494588230⟩,⟨true,2490252776⟩⟩,
        ⟨⟨false,280056105⟩,⟨false,280680976⟩⟩, ⟨⟨true,31623633⟩,⟨true,31537443⟩⟩,
        ⟨⟨false,3556139⟩,⟨false,3567706⟩⟩, ⟨⟨true,403041⟩,⟨true,401496⟩⟩,
        ⟨⟨false,45375⟩,⟨false,45603⟩⟩, ⟨⟨true,5188⟩,⟨true,5117⟩⟩,
        ⟨⟨false,557⟩,⟨false,609⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1776280643584⟩,⟨false,1776862259987⟩⟩,
        ⟨⟨true,199106504149⟩,⟨true,198949968322⟩⟩,
        ⟨⟨false,22313804250⟩,⟨false,22341839100⟩⟩, ⟨⟨true,2510436787⟩,⟨true,2506085511⟩⟩,
        ⟨⟨false,281841417⟩,⟨false,282468982⟩⟩, ⟨⟨true,31825617⟩,⟨true,31739020⟩⟩,
        ⟨⟨false,3578931⟩,⟨false,3590552⟩⟩, ⟨⟨true,405627⟩,⟨true,404075⟩⟩,
        ⟨⟨false,45667⟩,⟨false,45895⟩⟩, ⟨⟨true,5220⟩,⟨true,5148⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3074494058937⟩,⟨false,3075451504963⟩⟩, [
        ⟨⟨false,3057190822549⟩,⟨false,3058157362655⟩⟩,
        ⟨⟨true,323918426587⟩,⟨true,323658488663⟩⟩,
        ⟨⟨false,34475205148⟩,⟨false,34519919065⟩⟩, ⟨⟨true,3700572879⟩,⟨true,3693931794⟩⟩,
        ⟨⟨false,398040217⟩,⟨false,398958077⟩⟩, ⟨⟨true,43244336⟩,⟨true,43122611⟩⟩,
        ⟨⟨false,4695679⟩,⟨false,4711451⟩⟩, ⟨⟨true,515820⟩,⟨true,513762⟩⟩,
        ⟨⟨false,56435⟩,⟨false,56759⟩⟩, ⟨⟨true,6312⟩,⟨true,6188⟩⟩,
        ⟨⟨false,641⟩,⟨false,742⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3074494058937⟩,⟨false,3075451504963⟩⟩,
        ⟨⟨true,325772445533⟩,⟨true,325512538157⟩⟩,
        ⟨⟨false,34674993887⟩,⟨false,34719807509⟩⟩, ⟨⟨true,3722240132⟩,⟨true,3715576934⟩⟩,
        ⟨⟨false,400397257⟩,⟨false,401318779⟩⟩, ⟨⟨true,43502783⟩,⟨true,43380520⟩⟩,
        ⟨⟨false,4724032⟩,⟨false,4739872⟩⟩, ⟨⟨true,518955⟩,⟨true,516889⟩⟩,
        ⟨⟨false,56782⟩,⟨false,57105⟩⟩, ⟨⟨true,6350⟩,⟨true,6224⟩⟩,
        ⟨⟨false,645⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4015467360340⟩,⟨false,4016661561611⟩⟩, [
        ⟨⟨false,3994923843790⟩,⟨false,3996129770743⟩⟩,
        ⟨⟨true,401729239511⟩,⟨true,401401292487⟩⟩,
        ⟨⟨false,40936974433⟩,⟨false,40991461433⟩⟩, ⟨⟨true,4240181229⟩,⟨true,4232372558⟩⟩,
        ⟨⟨false,443018359⟩,⟨false,444064115⟩⟩, ⟨⟨true,47024029⟩,⟨true,46888957⟩⟩,
        ⟨⟨false,5011801⟩,⟨false,5028947⟩⟩, ⟨⟨true,542564⟩,⟨true,540343⟩⟩,
        ⟨⟨false,58654⟩,⟨false,59039⟩⟩, ⟨⟨true,6527⟩,⟨true,6352⟩⟩,
        ⟨⟨false,632⟩,⟨false,782⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4015467360340⟩,⟨false,4016661561611⟩⟩,
        ⟨⟨true,403853221965⟩,⟨true,403525347141⟩⟩,
        ⟨⟨false,41159317964⟩,⟨false,41213916436⟩⟩, ⟨⟨true,4263739470⟩,⟨true,4255906397⟩⟩,
        ⟨⟨false,445533929⟩,⟨false,446583657⟩⟩, ⟨⟨true,47295851⟩,⟨true,47160201⟩⟩,
        ⟨⟨false,5041278⟩,⟨false,5058495⟩⟩, ⟨⟨true,545794⟩,⟨true,543565⟩⟩,
        ⟨⟨false,59009⟩,⟨false,59391⟩⟩, ⟨⟨true,6565⟩,⟨true,6388⟩⟩,
        ⟨⟨false,636⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4691869866492⟩,⟨false,4693208657463⟩⟩, [
        ⟨⟨false,4669744448858⟩,⟨false,4671096653061⟩⟩,
        ⟨⟨true,447832338665⟩,⟨true,447459739759⟩⟩,
        ⟨⟨false,44092577390⟩,⟨false,44152580800⟩⟩, ⟨⟨true,4457743724⟩,⟨true,4449381003⟩⟩,
        ⟨⟨false,457996384⟩,⟨false,459092860⟩⟩, ⟨⟨true,48065915⟩,⟨true,47926407⟩⟩,
        ⟨⟨false,5083891⟩,⟨false,5101441⟩⟩, ⟨⟨true,547642⟩,⟨true,545350⟩⟩,
        ⟨⟨false,58981⟩,⟨false,59417⟩⟩, ⟨⟨true,6576⟩,⟨true,6352⟩⟩,
        ⟨⟨false,616⟩,⟨false,814⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4691869866492⟩,⟨false,4693208657463⟩⟩,
        ⟨⟨true,450065079852⟩,⟨true,449692581144⟩⟩,
        ⟨⟨false,44322429482⟩,⟨false,44382548701⟩⟩, ⟨⟨true,4481822803⟩,⟨true,4473434933⟩⟩,
        ⟨⟨false,460548103⟩,⟨false,461648637⟩⟩, ⟨⟨true,48340265⟩,⟨true,48200173⟩⟩,
        ⟨⟨false,5113547⟩,⟨false,5131167⟩⟩, ⟨⟨true,550888⟩,⟨true,548583⟩⟩,
        ⟨⟨false,59336⟩,⟨false,59769⟩⟩, ⟨⟨true,6614⟩,⟨true,6389⟩⟩,
        ⟨⟨false,620⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5174072760578⟩,⟨false,5175496402616⟩⟩, [
        ⟨⟨false,5151251353674⟩,⟨false,5152689408397⟩⟩,
        ⟨⟨true,473637684356⟩,⟨true,473235746942⟩⟩,
        ⟨⟨false,45481044177⟩,⟨false,45544016256⟩⟩, ⟨⟨true,4533229347⟩,⟨true,4524627452⟩⟩,
        ⟨⟨false,462098181⟩,⟨false,463212152⟩⟩, ⟨⟨true,48291994⟩,⟨true,48151248⟩⟩,
        ⟨⟨false,5096266⟩,⟨false,5113932⟩⟩, ⟨⟨true,548358⟩,⟨true,546013⟩⟩,
        ⟨⟨false,58995⟩,⟨false,59479⟩⟩, ⟨⟨true,6608⟩,⟨true,6336⟩⟩,
        ⟨⟨false,600⟩,⟨false,846⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5174072760578⟩,⟨false,5175496402616⟩⟩,
        ⟨⟨true,475908129471⟩,⟨true,475506306760⟩⟩,
        ⟨⟨false,45712952371⟩,⟨false,45776041705⟩⟩, ⟨⟨true,4557421342⟩,⟨true,4548794094⟩⟩,
        ⟨⟨false,464656111⟩,⟨false,465774163⟩⟩, ⟨⟨true,48566688⟩,⟨true,48425355⟩⟩,
        ⟨⟨false,5125941⟩,⟨false,5143678⟩⟩, ⟨⟨true,551605⟩,⟨true,549246⟩⟩,
        ⟨⟨false,59350⟩,⟨false,59831⟩⟩, ⟨⟨true,6646⟩,⟨true,6373⟩⟩,
        ⟨⟨false,604⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5514991688579⟩,⟨false,5516462450668⟩⟩, [
        ⟨⟨false,5491910800300⟩,⟨false,5493396504800⟩⟩,
        ⟨⟨true,486855103645⟩,⟨true,486433812267⟩⟩,
        ⟨⟨false,45998530718⟩,⟨false,46062983261⟩⟩, ⟨⟨true,4553840760⟩,⟨true,4545150114⟩⟩,
        ⟨⟨false,462920816⟩,⟨false,464039635⟩⟩, ⟨⟨true,48325562⟩,⟨true,48184538⟩⟩,
        ⟨⟨false,5097602⟩,⟨false,5115328⟩⟩, ⟨⟨true,548437⟩,⟨true,546044⟩⟩,
        ⟨⟨false,58979⟩,⟨false,59511⟩⟩, ⟨⟨true,6640⟩,⟨true,6320⟩⟩,
        ⟨⟨false,584⟩,⟨false,878⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5514991688579⟩,⟨false,5516462450668⟩⟩,
        ⟨⟨true,489135833639⟩,⟨true,488714662572⟩⟩,
        ⟨⟨false,46230851405⟩,⟨false,46295421617⟩⟩, ⟨⟨true,4578049499⟩,⟨true,4569333456⟩⟩,
        ⟨⟨false,465479428⟩,⟨false,466602333⟩⟩, ⟨⟨true,48600286⟩,⟨true,48458673⟩⟩,
        ⟨⟨false,5127279⟩,⟨false,5145075⟩⟩, ⟨⟨true,551685⟩,⟨true,549277⟩⟩,
        ⟨⟨false,59334⟩,⟨false,59863⟩⟩, ⟨⟨true,6678⟩,⟨true,6357⟩⟩,
        ⟨⟨false,588⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5754030880504⟩,⟨false,5755525668646⟩⟩, [
        ⟨⟨false,5730879359169⟩,⟨false,5732389319877⟩⟩,
        ⟨⟨true,492575857624⟩,⟨true,492141704453⟩⟩,
        ⟨⟨false,46139224686⟩,⟨false,46204314709⟩⟩, ⟨⟨true,4557431838⟩,⟨true,4548716432⟩⟩,
        ⟨⟨false,463013413⟩,⟨false,464133143⟩⟩, ⟨⟨true,48328066⟩,⟨true,48186973⟩⟩,
        ⟨⟨false,5097644⟩,⟨false,5115419⟩⟩, ⟨⟨true,548469⟩,⟨true,546028⟩⟩,
        ⟨⟨false,58963⟩,⟨false,59543⟩⟩, ⟨⟨true,6672⟩,⟨true,6304⟩⟩,
        ⟨⟨false,568⟩,⟨false,910⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5754030880504⟩,⟨false,5755525668646⟩⟩,
        ⟨⟨true,494858376641⟩,⟨true,494424345037⟩⟩,
        ⟨⟨false,46371591861⟩,⟨false,46436799643⟩⟩, ⟨⟨true,4581641813⟩,⟨true,4572901006⟩⟩,
        ⟨⟨false,465572061⟩,⟨false,466695875⟩⟩, ⟨⟨true,48602790⟩,⟨true,48461110⟩⟩,
        ⟨⟨false,5127321⟩,⟨false,5145166⟩⟩, ⟨⟨true,551717⟩,⟨true,549261⟩⟩,
        ⟨⟨false,59318⟩,⟨false,59895⟩⟩, ⟨⟨true,6710⟩,⟨true,6341⟩⟩,
        ⟨⟨false,572⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5920251082352⟩,⟨false,5921756318065⟩⟩, [
        ⟨⟨false,5897091286677⟩,⟨false,5898611748959⟩⟩,
        ⟨⟨true,494073914497⟩,⟨true,493631124469⟩⟩,
        ⟨⟨false,46155628862⟩,⟨false,46220898633⟩⟩, ⟨⟨true,4557635191⟩,⟨true,4548916483⟩⟩,
        ⟨⟨false,463015980⟩,⟨false,464135805⟩⟩, ⟨⟨true,48328129⟩,⟨true,48186987⟩⟩,
        ⟨⟨false,5097628⟩,⟨false,5115451⟩⟩, ⟨⟨true,548501⟩,⟨true,546012⟩⟩,
        ⟨⟨false,58947⟩,⟨false,59575⟩⟩, ⟨⟨true,6704⟩,⟨true,6288⟩⟩,
        ⟨⟨false,552⟩,⟨false,942⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5920251082352⟩,⟨false,5921756318065⟩⟩,
        ⟨⟨true,496356534371⟩,⟨true,495913865904⟩⟩,
        ⟨⟨false,46387997337⟩,⟨false,46453384880⟩⟩, ⟨⟨true,4581845184⟩,⟨true,4573101074⟩⟩,
        ⟨⟨false,465574628⟩,⟨false,466698537⟩⟩, ⟨⟨true,48602853⟩,⟨true,48461124⟩⟩,
        ⟨⟨false,5127305⟩,⟨false,5145198⟩⟩, ⟨⟨true,551749⟩,⟨true,549245⟩⟩,
        ⟨⟨false,59302⟩,⟨false,59927⟩⟩, ⟨⟨true,6742⟩,⟨true,6325⟩⟩,
        ⟨⟨false,556⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6034878129826⟩,⟨false,6036390528361⟩⟩, [
        ⟨⟨false,6011715185866⟩,⟨false,6013242838636⟩⟩,
        ⟨⟨true,493388545271⟩,⟨true,492939869462⟩⟩,
        ⟨⟨false,46161857777⟩,⟨false,46227207216⟩⟩, ⟨⟨true,4557571287⟩,⟨true,4548851363⟩⟩,
        ⟨⟨false,463016666⟩,⟨false,464136549⟩⟩, ⟨⟨true,48328142⟩,⟨true,48186952⟩⟩,
        ⟨⟨false,5097612⟩,⟨false,5115483⟩⟩, ⟨⟨true,548518⟩,⟨true,545981⟩⟩,
        ⟨⟨false,58931⟩,⟨false,59607⟩⟩, ⟨⟨true,6721⟩,⟨true,6257⟩⟩,
        ⟨⟨false,536⟩,⟨false,974⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6034878129826⟩,⟨false,6036390528361⟩⟩,
        ⟨⟨true,495671132750⟩,⟨true,495222578780⟩⟩,
        ⟨⟨false,46394226604⟩,⟨false,46459693821⟩⟩, ⟨⟨true,4581781277⟩,⟨true,4573035950⟩⟩,
        ⟨⟨false,465575314⟩,⟨false,466699281⟩⟩, ⟨⟨true,48602866⟩,⟨true,48461089⟩⟩,
        ⟨⟨false,5127289⟩,⟨false,5145230⟩⟩, ⟨⟨true,551766⟩,⟨true,549214⟩⟩,
        ⟨⟨false,59286⟩,⟨false,59959⟩⟩, ⟨⟨true,6759⟩,⟨true,6294⟩⟩,
        ⟨⟨false,540⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6113271243444⟩,⟨false,6114791832261⟩⟩, [
        ⟨⟨false,6090090136224⟩,⟨false,6091626057046⟩⟩,
        ⟨⟨true,491739723368⟩,⟨true,491286971369⟩⟩,
        ⟨⟨false,46198020286⟩,⟨false,46263532477⟩⟩, ⟨⟨true,4556747850⟩,⟨true,4548022226⟩⟩,
        ⟨⟨false,463036029⟩,⟨false,464156122⟩⟩, ⟨⟨true,48327697⟩,⟨true,48186455⟩⟩,
        ⟨⟨false,5097602⟩,⟨false,5115521⟩⟩, ⟨⟨true,548534⟩,⟨true,545949⟩⟩,
        ⟨⟨false,58915⟩,⟨false,59639⟩⟩, ⟨⟨true,6737⟩,⟨true,6225⟩⟩,
        ⟨⟨false,520⟩,⟨false,1006⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6113271243444⟩,⟨false,6114791832261⟩⟩,
        ⟨⟨true,494021897128⟩,⟨true,493569268003⟩⟩,
        ⟨⟨false,46430398851⟩,⟨false,46496028819⟩⟩, ⟨⟨true,4580957605⟩,⟨true,4572206575⟩⟩,
        ⟨⟨false,465594684⟩,⟨false,466718860⟩⟩, ⟨⟨true,48602421⟩,⟨true,48460592⟩⟩,
        ⟨⟨false,5127279⟩,⟨false,5145268⟩⟩, ⟨⟨true,551782⟩,⟨true,549182⟩⟩,
        ⟨⟨false,59270⟩,⟨false,59991⟩⟩, ⟨⟨true,6775⟩,⟨true,6262⟩⟩,
        ⟨⟨false,524⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6166441084030⟩,⟨false,6167969476911⟩⟩, [
        ⟨⟨false,6143224625461⟩,⟨false,6144768440997⟩⟩,
        ⟨⟨true,489818291053⟩,⟨true,489362678433⟩⟩,
        ⟨⟨false,46268509668⟩,⟨false,46334217619⟩⟩, ⟨⟨true,4554125464⟩,⟨true,4545389152⟩⟩,
        ⟨⟨false,463134878⟩,⟨false,464255558⟩⟩, ⟨⟨true,48323943⟩,⟨true,48182629⟩⟩,
        ⟨⟨false,5097723⟩,⟨false,5115691⟩⟩, ⟨⟨true,548550⟩,⟨true,545917⟩⟩,
        ⟨⟨false,58899⟩,⟨false,59671⟩⟩, ⟨⟨true,6753⟩,⟨true,6193⟩⟩,
        ⟨⟨false,504⟩,⟨false,1038⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6166441084030⟩,⟨false,6167969476911⟩⟩,
        ⟨⟨true,492099149645⟩,⟨true,491643661562⟩⟩,
        ⟨⟨false,46500937828⟩,⟨false,46566763544⟩⟩, ⟨⟨true,4578333324⟩,⟨true,4569571605⟩⟩,
        ⟨⟨false,465693605⟩,⟨false,466818371⟩⟩, ⟨⟨true,48598662⟩,⟨true,48456764⟩⟩,
        ⟨⟨false,5127400⟩,⟨false,5145438⟩⟩, ⟨⟨true,551798⟩,⟨true,549150⟩⟩,
        ⟨⟨false,59254⟩,⟨false,60023⟩⟩, ⟨⟨true,6791⟩,⟨true,6230⟩⟩,
        ⟨⟨false,508⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6202205360012⟩,⟨false,6203740526141⟩⟩, [
        ⟨⟨false,6178941347438⟩,⟨false,6180492020087⟩⟩,
        ⟨⟨true,487984208194⟩,⟨true,487526565021⟩⟩,
        ⟨⟨false,46363371443⟩,⟨false,46429274227⟩⟩, ⟨⟨true,4549183751⟩,⟨true,4540432886⟩⟩,
        ⟨⟨false,463394102⟩,⟨false,464515818⟩⟩, ⟨⟨true,48310275⟩,⟨true,48168847⟩⟩,
        ⟨⟨false,5098427⟩,⟨false,5116447⟩⟩, ⟨⟨true,548535⟩,⟨true,545854⟩⟩,
        ⟨⟨false,58883⟩,⟨false,59703⟩⟩, ⟨⟨true,6769⟩,⟨true,6161⟩⟩,
        ⟨⟨false,488⟩,⟨false,1070⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6202205360012⟩,⟨false,6203740526141⟩⟩,
        ⟨⟨true,490262589616⟩,⟨true,489805072899⟩⟩,
        ⟨⟨false,46595929561⟩,⟨false,46661950121⟩⟩, ⟨⟨true,4573384748⟩,⟨true,4564608468⟩⟩,
        ⟨⟨false,465953194⟩,⟨false,467078995⟩⟩, ⟨⟨true,48584973⟩,⟨true,48442963⟩⟩,
        ⟨⟨false,5128106⟩,⟨false,5146194⟩⟩, ⟨⟨true,551783⟩,⟨true,549087⟩⟩,
        ⟨⟨false,59238⟩,⟨false,60055⟩⟩, ⟨⟨true,6807⟩,⟨true,6198⟩⟩,
        ⟨⟨false,492⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6226063146700⟩,⟨false,6227603855145⟩⟩, [
        ⟨⟨false,6202745967886⟩,⟨false,6204302251556⟩⟩,
        ⟨⟨true,486398717601⟩,⟨true,485939620698⟩⟩,
        ⟨⟨false,46469426568⟩,⟨false,46535505761⟩⟩, ⟨⟨true,4542058830⟩,⟨true,4533291034⟩⟩,
        ⟨⟨false,463874803⟩,⟨false,464998028⟩⟩, ⟨⟨true,48277727⟩,⟨true,48136131⟩⟩,
        ⟨⟨false,5100619⟩,⟨false,5118697⟩⟩, ⟨⟨true,548408⟩,⟨true,545678⟩⟩,
        ⟨⟨false,58869⟩,⟨false,59737⟩⟩, ⟨⟨true,6785⟩,⟨true,6129⟩⟩,
        ⟨⟨false,472⟩,⟨false,1102⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6226063146700⟩,⟨false,6227603855145⟩⟩,
        ⟨⟨true,488673527345⟩,⟨true,488214558712⟩⟩,
        ⟨⟨false,46702225671⟩,⟨false,46768422680⟩⟩, ⟨⟨true,4566243498⟩,⟨true,4557450274⟩⟩,
        ⟨⟨false,466435007⟩,⟨false,467562318⟩⟩, ⟨⟨true,48552349⟩,⟨true,48410170⟩⟩,
        ⟨⟨false,5130303⟩,⟨false,5148449⟩⟩, ⟨⟨true,551656⟩,⟨true,548911⟩⟩,
        ⟨⟨false,59224⟩,⟨false,60089⟩⟩, ⟨⟨true,6823⟩,⟨true,6166⟩⟩,
        ⟨⟨false,476⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6241846798753⟩,⟨false,6243391856189⟩⟩, [
        ⟨⟨false,6218476530747⟩,⟨false,6220037215152⟩⟩,
        ⟨⟨true,485110051906⟩,⟨true,484649899417⟩⟩,
        ⟨⟨false,46575297009⟩,⟨false,46641527354⟩⟩, ⟨⟨true,4533335855⟩,⟨true,4524550413⟩⟩,
        ⟨⟨false,464595577⟩,⟨false,465720698⟩⟩, ⟨⟨true,48218022⟩,⟨true,48076188⟩⟩,
        ⟨⟨false,5105559⟩,⟨false,5123703⟩⟩, ⟨⟨true,548019⟩,⟨true,545238⟩⟩,
        ⟨⟨false,58880⟩,⟨false,59796⟩⟩, ⟨⟨true,6801⟩,⟨true,6097⟩⟩,
        ⟨⟨false,456⟩,⟨false,1134⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6241846798753⟩,⟨false,6243391856189⟩⟩,
        ⟨⟨true,487380487427⟩,⟨true,486920464889⟩⟩,
        ⟨⟨false,46808457556⟩,⟨false,46874805798⟩⟩, ⟨⟨true,4557490571⟩,⟨true,4548679679⟩⟩,
        ⟨⟨false,467158270⟩,⟨false,468287480⟩⟩, ⟨⟨true,48492435⟩,⟨true,48350020⟩⟩,
        ⟨⟨false,5135260⟩,⟨false,5153474⟩⟩, ⟨⟨true,551264⟩,⟨true,548470⟩⟩,
        ⟨⟨false,59235⟩,⟨false,60148⟩⟩, ⟨⟨true,6839⟩,⟨true,6134⟩⟩,
        ⟨⟨false,460⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6252202546868⟩,⟨false,6253750908616⟩⟩, [
        ⟨⟨false,6228783224243⟩,⟨false,6230347249317⟩⟩,
        ⟨⟨true,484107209425⟩,⟨true,483646276464⟩⟩,
        ⟨⟨false,46673073006⟩,⟨false,46739428234⟩⟩, ⟨⟨true,4523783159⟩,⟨true,4514980646⟩⟩,
        ⟨⟨false,465530798⟩,⟨false,466658067⟩⟩, ⟨⟨true,48126295⟩,⟨true,47984163⟩⟩,
        ⟨⟨false,5114556⟩,⟨false,5132777⟩⟩, ⟨⟨true,547153⟩,⟨true,544321⟩⟩,
        ⟨⟨false,58943⟩,⟨false,59908⟩⟩, ⟨⟨true,6817⟩,⟨true,6065⟩⟩,
        ⟨⟨false,440⟩,⟨false,1166⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6252202546868⟩,⟨false,6253750908616⟩⟩,
        ⟨⟨true,486372852218⟩,⟨true,485912050430⟩⟩,
        ⟨⟨false,46906702766⟩,⟨false,46973176020⟩⟩, ⟨⟨true,4547891845⟩,⟨true,4539063846⟩⟩,
        ⟨⟨false,468098018⟩,⟨false,469229379⟩⟩, ⟨⟨true,48400262⟩,⟨true,48257549⟩⟩,
        ⟨⟨false,5144300⟩,⟨false,5162589⟩⟩, ⟨⟨true,550395⟩,⟨true,547551⟩⟩,
        ⟨⟨false,59298⟩,⟨false,60261⟩⟩, ⟨⟨true,6855⟩,⟨true,6102⟩⟩,
        ⟨⟨false,444⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6258940873982⟩,⟨false,6260491681295⟩⟩, [
        ⟨⟨false,6235478760083⟩,⟨false,6237045254608⟩⟩,
        ⟨⟨true,483352348158⟩,⟨true,482890840621⟩⟩,
        ⟨⟨false,46758307676⟩,⟨false,46824763292⟩⟩, ⟨⟨true,4514144153⟩,⟨true,4505325976⟩⟩,
        ⟨⟨false,466622532⟩,⟨false,467752087⟩⟩, ⟨⟨true,48002470⟩,⟨true,47859986⟩⟩,
        ⟨⟨false,5128602⟩,⟨false,5146913⟩⟩, ⟨⟨true,545576⟩,⟨true,542691⟩⟩,
        ⟨⟨false,59102⟩,⟨false,60117⟩⟩, ⟨⟨true,6820⟩,⟨true,6020⟩⟩,
        ⟨⟨false,424⟩,⟨false,1198⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6258940873982⟩,⟨false,6260491681295⟩⟩,
        ⟨⟨true,485613151651⟩,⟨true,485151775981⟩⟩,
        ⟨⟨false,46992485548⟩,⟨false,47059059373⟩⟩, ⟨⟨true,4538190659⟩,⟨true,4529346950⟩⟩,
        ⟨⟨false,469196814⟩,⟨false,470330475⟩⟩, ⟨⟨true,48275631⟩,⟨true,48132564⟩⟩,
        ⟨⟨false,5158440⟩,⟨false,5176816⟩⟩, ⟨⟨true,548806⟩,⟨true,545910⟩⟩,
        ⟨⟨false,59459⟩,⟨false,60470⟩⟩, ⟨⟨true,6858⟩,⟨true,6057⟩⟩,
        ⟨⟨false,428⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5608536192941⟩,⟨false,5615307039689⟩⟩, [
        ⟨⟨false,5573076045222⟩,⟨false,5579853332636⟩⟩,
        ⟨⟨true,628048718465⟩,⟨true,626796190177⟩⟩,
        ⟨⟨false,70589709176⟩,⟨false,70786730950⟩⟩, ⟨⟨true,7989002207⟩,⟨true,7960388187⟩⟩,
        ⟨⟨false,898872739⟩,⟨false,902835721⟩⟩, ⟨⟨true,102162859⟩,⟨true,101630893⟩⟩,
        ⟨⟨false,11505567⟩,⟨false,11575447⟩⟩, ⟨⟨true,1313223⟩,⟨true,1304167⟩⟩,
        ⟨⟨false,147998⟩,⟨false,149184⟩⟩, ⟨⟨true,16986⟩,⟨true,16799⟩⟩,
        ⟨⟨false,1887⟩,⟨false,1959⟩⟩, ⟨⟨true,248⟩,⟨true,191⟩⟩], [
        ⟨⟨false,5608536192941⟩,⟨false,5615307039689⟩⟩,
        ⟨⟨true,632050064791⟩,⟨true,630795056664⟩⟩,
        ⟨⟨false,71041257673⟩,⟨false,71238926250⟩⟩, ⟨⟨true,8040172025⟩,⟨true,8011442865⟩⟩,
        ⟨⟨false,904652660⟩,⟨false,908633500⟩⟩, ⟨⟨true,102820608⟩,⟨true,102286061⟩⟩,
        ⟨⟨false,11579927⟩,⟨false,11650163⟩⟩, ⟨⟨true,1321721⟩,⟨true,1312612⟩⟩,
        ⟨⟨false,148958⟩,⟨false,150152⟩⟩, ⟨⟨true,17095⟩,⟨true,16907⟩⟩,
        ⟨⟨false,1901⟩,⟨false,1970⟩⟩, ⟨⟨true,250⟩,⟨true,192⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9135220213979⟩,⟨false,9145725014549⟩⟩, [
        ⟨⟨false,9082802575680⟩,⟨false,9093321319712⟩⟩,
        ⟨⟨true,972715725319⟩,⟨true,970802674947⟩⟩,
        ⟨⟨false,104367961621⟩,⟨false,104659151909⟩⟩,
        ⟨⟨true,11323773010⟩,⟨true,11282966868⟩⟩, ⟨⟨false,1226266051⟩,⟨false,1231723645⟩⟩,
        ⟨⟨true,134655111⟩,⟨true,133946191⟩⟩, ⟨⟨false,14700593⟩,⟨false,14790959⟩⟩,
        ⟨⟨true,1631980⟩,⟨true,1620567⟩⟩, ⟨⟨false,179367⟩,⟨false,180848⟩⟩,
        ⟨⟨true,20157⟩,⟨true,19895⟩⟩, ⟨⟨false,2171⟩,⟨false,2299⟩⟩, ⟨⟨true,306⟩,⟨true,196⟩⟩], [
        ⟨⟨false,9135220213979⟩,⟨false,9145725014549⟩⟩,
        ⟨⟨true,978385828722⟩,⟨true,976469568448⟩⟩,
        ⟨⟨false,104983871983⟩,⟨false,105275927905⟩⟩,
        ⟨⟨true,11391202593⟩,⟨true,11350244994⟩⟩, ⟨⟨false,1233650009⟩,⟨false,1239130538⟩⟩,
        ⟨⟨true,135472369⟩,⟨true,134760212⟩⟩, ⟨⟨false,14790713⟩,⟨false,14881508⟩⟩,
        ⟨⟨true,1642053⟩,⟨true,1630577⟩⟩, ⟨⟨false,180484⟩,⟨false,181973⟩⟩,
        ⟨⟨true,20284⟩,⟨true,20019⟩⟩, ⟨⟨false,2187⟩,⟨false,2312⟩⟩, ⟨⟨true,308⟩,⟨true,197⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11333050429135⟩,⟨false,11345556087924⟩⟩, [
        ⟨⟨false,11272955757120⟩,⟨false,11285481080589⟩⟩,
        ⟨⟨true,1155882167684⟩,⟨true,1153627339929⟩⟩,
        ⟨⟨false,119667506000⟩,⟨false,120002163026⟩⟩,
        ⟨⟨true,12612168200⟩,⟨true,12566444676⟩⟩, ⟨⟨false,1334196587⟩,⟨false,1340176635⟩⟩,
        ⟨⟨true,143806059⟩,⟨true,143043715⟩⟩, ⟨⟨false,15469180⟩,⟨false,15564898⟩⟩,
        ⟨⟨true,1697596⟩,⟨true,1685631⟩⟩, ⟨⟨false,184869⟩,⟨false,186441⟩⟩,
        ⟨⟨true,20656⟩,⟨true,20341⟩⟩, ⟨⟨false,2185⟩,⟨false,2365⟩⟩, ⟨⟨true,338⟩,⟨true,180⟩⟩], [
        ⟨⟨false,11333050429135⟩,⟨false,11345556087924⟩⟩,
        ⟨⟨true,1162196458906⟩,⟨true,1159938263892⟩⟩,
        ⟨⟨false,120337574740⟩,⟨false,120673165203⟩⟩,
        ⟨⟨true,12684173267⟩,⟨true,12638287883⟩⟩, ⟨⟨false,1341966226⟩,⟨false,1347970491⟩⟩,
        ⟨⟨true,144656119⟩,⟨true,143890397⟩⟩, ⟨⟨false,15562072⟩,⟨false,15658232⟩⟩,
        ⟨⟨true,1707909⟩,⟨true,1695874⟩⟩, ⟨⟨false,186006⟩,⟨false,187587⟩⟩,
        ⟨⟨true,20783⟩,⟨true,20466⟩⟩, ⟨⟨false,2201⟩,⟨false,2378⟩⟩, ⟨⟨true,340⟩,⟨true,181⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12690526848775⟩,⟨false,12704066986662⟩⟩, [
        ⟨⟨false,12627199908994⟩,⟨false,12640763337613⟩⟩,
        ⟨⟨true,1249296486769⟩,⟨true,1246867603898⟩⟩,
        ⟨⟨false,126110974193⟩,⟨false,126464916112⟩⟩,
        ⟨⟨true,13060921367⟩,⟨true,13013345200⟩⟩, ⟨⟨false,1365302033⟩,⟨false,1371447740⟩⟩,
        ⟨⟨true,145992723⟩,⟨true,145216156⟩⟩, ⟨⟨false,15621395⟩,⟨false,15718330⟩⟩,
        ⟨⟨true,1708412⟩,⟨true,1696314⟩⟩, ⟨⟨false,185599⟩,⟨false,187229⟩⟩,
        ⟨⟨true,20736⟩,⟨true,20369⟩⟩, ⟨⟨false,2169⟩,⟨false,2397⟩⟩, ⟨⟨true,370⟩,⟨true,164⟩⟩], [
        ⟨⟨false,12690526848775⟩,⟨false,12704066986662⟩⟩,
        ⟨⟨true,1255834967284⟩,⟨true,1253402709961⟩⟩,
        ⟨⟨false,126796646695⟩,⟨false,127151540949⟩⟩,
        ⟨⟨true,13134018866⟩,⟨true,13086278210⟩⟩, ⟨⟨false,1373148039⟩,⟨false,1379318242⟩⟩,
        ⟨⟨true,146848180⟩,⟨true,146068208⟩⟩, ⟨⟨false,15714663⟩,⟨false,15812046⟩⟩,
        ⟨⟨true,1718754⟩,⟨true,1706582⟩⟩, ⟨⟨false,186738⟩,⟨false,188377⟩⟩,
        ⟨⟨true,20863⟩,⟨true,20494⟩⟩, ⟨⟨false,2185⟩,⟨false,2410⟩⟩, ⟨⟨true,372⟩,⟨true,165⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13521488559647⟩,⟨false,13535538755751⟩⟩, [
        ⟨⟨false,13456934274209⟩,⟨false,13471009747737⟩⟩,
        ⟨⟨true,1294305358138⟩,⟨true,1291789083072⟩⟩,
        ⟨⟨false,128557773762⟩,⟨false,128919822650⟩⟩,
        ⟨⟨true,13195611168⟩,⟨true,13147402074⟩⟩, ⟨⟨false,1372688358⟩,⟨false,1378879670⟩⟩,
        ⟨⟨true,146405049⟩,⟨true,145625317⟩⟩, ⟨⟨false,15644162⟩,⟨false,15741340⟩⟩,
        ⟨⟨true,1709721⟩,⟨true,1697566⟩⟩, ⟨⟨false,185647⟩,⟨false,187326⟩⟩,
        ⟨⟨true,20768⟩,⟨true,20353⟩⟩, ⟨⟨false,2153⟩,⟨false,2429⟩⟩, ⟨⟨true,402⟩,⟨true,148⟩⟩], [
        ⟨⟨false,13521488559647⟩,⟨false,13535538755751⟩⟩,
        ⟨⟨true,1300911069699⟩,⟨true,1298391433874⟩⟩,
        ⟨⟨false,129247151364⟩,⟨false,129610157215⟩⟩,
        ⟨⟨true,13268914480⟩,⟨true,13220540333⟩⟩, ⟨⟨false,1380545795⟩,⟨false,1386761649⟩⟩,
        ⟨⟨true,147261150⟩,⟨true,146478008⟩⟩, ⟨⟨false,15737466⟩,⟨false,15835091⟩⟩,
        ⟨⟨true,1720069⟩,⟨true,1707837⟩⟩, ⟨⟨false,186786⟩,⟨false,188474⟩⟩,
        ⟨⟨true,20895⟩,⟨true,20478⟩⟩, ⟨⟨false,2169⟩,⟨false,2442⟩⟩, ⟨⟨true,404⟩,⟨true,149⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14025615949539⟩,⟨false,14039900891386⟩⟩, [
        ⟨⟨false,13960665846798⟩,⟨false,13974977000726⟩⟩,
        ⟨⟨true,1314167526161⟩,⟨true,1311607702364⟩⟩,
        ⟨⟨false,129346575569⟩,⟨false,129711773831⟩⟩,
        ⟨⟨true,13227537746⟩,⟨true,13179142806⟩⟩, ⟨⟨false,1373978719⟩,⟨false,1380180104⟩⟩,
        ⟨⟨true,146458541⟩,⟨true,145678261⟩⟩, ⟨⟨false,15646332⟩,⟨false,15743581⟩⟩,
        ⟨⟨true,1709838⟩,⟨true,1697632⟩⟩, ⟨⟨false,185631⟩,⟨false,187358⟩⟩,
        ⟨⟨true,20800⟩,⟨true,20337⟩⟩, ⟨⟨false,2137⟩,⟨false,2461⟩⟩, ⟨⟨true,434⟩,⟨true,132⟩⟩], [
        ⟨⟨false,14025615949539⟩,⟨false,14039900891386⟩⟩,
        ⟨⟨true,1320789157402⟩,⟨true,1318225980349⟩⟩,
        ⟨⟨false,130036600665⟩,⟨false,130402756844⟩⟩,
        ⟨⟨true,13300867723⟩,⟨true,13252307638⟩⟩, ⟨⟨false,1381837255⟩,⟨false,1388063188⟩⟩,
        ⟨⟨true,147314688⟩,⟨true,146530995⟩⟩, ⟨⟨false,15739638⟩,⟨false,15837335⟩⟩,
        ⟨⟨true,1720186⟩,⟨true,1707903⟩⟩, ⟨⟨false,186770⟩,⟨false,188506⟩⟩,
        ⟨⟨true,20927⟩,⟨true,20462⟩⟩, ⟨⟨false,2153⟩,⟨false,2474⟩⟩, ⟨⟨true,436⟩,⟨true,133⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14328732839461⟩,⟨false,14343114036994⟩⟩, [
        ⟨⟨false,14263688854255⟩,⟨false,14278096614727⟩⟩,
        ⟨⟨true,1321602126483⟩,⟨true,1319020504324⟩⟩,
        ⟨⟨false,129533427073⟩,⟨false,129899686265⟩⟩,
        ⟨⟨true,13232415386⟩,⟨true,13183979145⟩⟩, ⟨⟨false,1374106780⟩,⟨false,1380309671⟩⟩,
        ⟨⟨true,146462067⟩,⟨true,145681700⟩⟩, ⟨⟨false,15646404⟩,⟨false,15743701⟩⟩,
        ⟨⟨true,1709870⟩,⟨true,1697616⟩⟩, ⟨⟨false,185615⟩,⟨false,187390⟩⟩,
        ⟨⟨true,20832⟩,⟨true,20321⟩⟩, ⟨⟨false,2121⟩,⟨false,2493⟩⟩, ⟨⟨true,466⟩,⟨true,116⟩⟩], [
        ⟨⟨false,14328732839461⟩,⟨false,14343114036994⟩⟩,
        ⟨⟨true,1328226185742⟩,⟨true,1325641212119⟩⟩,
        ⟨⟨false,130223516509⟩,⟨false,130590733771⟩⟩,
        ⟨⟨true,13305747111⟩,⟨true,13257145714⟩⟩, ⟨⟨false,1381965360⟩,⟨false,1388192803⟩⟩,
        ⟨⟨true,147318218⟩,⟨true,146534435⟩⟩, ⟨⟨false,15739710⟩,⟨false,15837455⟩⟩,
        ⟨⟨true,1720218⟩,⟨true,1707887⟩⟩, ⟨⟨false,186754⟩,⟨false,188538⟩⟩,
        ⟨⟨true,20959⟩,⟨true,20446⟩⟩, ⟨⟨false,2137⟩,⟨false,2506⟩⟩, ⟨⟨true,468⟩,⟨true,117⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14509363112632⟩,⟨false,14523774932953⟩⟩, [
        ⟨⟨false,14444309223342⟩,⟨false,14458747678944⟩⟩,
        ⟨⟨true,1323328765482⟩,⟨true,1320735979703⟩⟩,
        ⟨⟨false,129553041996⟩,⟨false,129919541396⟩⟩,
        ⟨⟨true,13232666634⟩,⟨true,13184225869⟩⟩, ⟨⟨false,1374110041⟩,⟨false,1380313047⟩⟩,
        ⟨⟨true,146462141⟩,⟨true,145681725⟩⟩, ⟨⟨false,15646388⟩,⟨false,15743733⟩⟩,
        ⟨⟨true,1709902⟩,⟨true,1697600⟩⟩, ⟨⟨false,185599⟩,⟨false,187422⟩⟩,
        ⟨⟨true,20864⟩,⟨true,20305⟩⟩, ⟨⟨false,2105⟩,⟨false,2525⟩⟩, ⟨⟨true,498⟩,⟨true,100⟩⟩], [
        ⟨⟨false,14509363112632⟩,⟨false,14523774932953⟩⟩,
        ⟨⟨true,1329952949230⟩,⟨true,1327356812003⟩⟩,
        ⟨⟨false,130243133084⟩,⟨false,130610590572⟩⟩,
        ⟨⟨true,13305998383⟩,⟨true,13257392462⟩⟩, ⟨⟨false,1381968621⟩,⟨false,1388196180⟩⟩,
        ⟨⟨true,147318292⟩,⟨true,146534460⟩⟩, ⟨⟨false,15739694⟩,⟨false,15837487⟩⟩,
        ⟨⟨true,1720250⟩,⟨true,1707871⟩⟩, ⟨⟨false,186738⟩,⟨false,188570⟩⟩,
        ⟨⟨true,20991⟩,⟨true,20430⟩⟩, ⟨⟨false,2121⟩,⟨false,2538⟩⟩, ⟨⟨true,500⟩,⟨true,101⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14616035351604⟩,⟨false,14630464256490⟩⟩, [
        ⟨⟨false,14550978824806⟩,⟨false,14565434393607⟩⟩,
        ⟨⟨true,1322742747618⟩,⟨true,1320143576299⟩⟩,
        ⟨⟨false,129558248963⟩,⟨false,129924826968⟩⟩,
        ⟨⟨true,13232614619⟩,⟨true,13184172706⟩⟩, ⟨⟨false,1374110580⟩,⟨false,1380313647⟩⟩,
        ⟨⟨true,146462154⟩,⟨true,145681690⟩⟩, ⟨⟨false,15646372⟩,⟨false,15743765⟩⟩,
        ⟨⟨true,1709919⟩,⟨true,1697569⟩⟩, ⟨⟨false,185583⟩,⟨false,187454⟩⟩,
        ⟨⟨true,20881⟩,⟨true,20274⟩⟩, ⟨⟨false,2089⟩,⟨false,2557⟩⟩, ⟨⟨true,515⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14616035351604⟩,⟨false,14630464256490⟩⟩,
        ⟨⟨true,1329366904943⟩,⟨true,1326764382433⟩⟩,
        ⟨⟨false,130248340333⟩,⟨false,130615876429⟩⟩,
        ⟨⟨true,13305946367⟩,⟨true,13257339295⟩⟩, ⟨⟨false,1381969161⟩,⟨false,1388196780⟩⟩,
        ⟨⟨true,147318305⟩,⟨true,146534425⟩⟩, ⟨⟨false,15739678⟩,⟨false,15837519⟩⟩,
        ⟨⟨true,1720267⟩,⟨true,1707840⟩⟩, ⟨⟨false,186722⟩,⟨false,188602⟩⟩,
        ⟨⟨true,21008⟩,⟨true,20399⟩⟩, ⟨⟨false,2105⟩,⟨false,2570⟩⟩, ⟨⟨true,517⟩,⟨true,70⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14678464351663⟩,⟨false,14692913157632⟩⟩, [
        ⟨⟨false,14613393877640⟩,⟨false,14627869421250⟩⟩,
        ⟨⟨true,1321455281646⟩,⟨true,1318851931010⟩⟩,
        ⟨⟨false,129585985412⟩,⟨false,129952724756⟩⟩,
        ⟨⟨true,13231993027⟩,⟨true,13183545749⟩⟩, ⟨⟨false,1374124983⟩,⟨false,1380328252⟩⟩,
        ⟨⟨true,146461832⟩,⟨true,145681317⟩⟩, ⟨⟨false,15646359⟩,⟨false,15743800⟩⟩,
        ⟨⟨true,1709935⟩,⟨true,1697537⟩⟩, ⟨⟨false,185567⟩,⟨false,187486⟩⟩,
        ⟨⟨true,20897⟩,⟨true,20242⟩⟩, ⟨⟨false,2073⟩,⟨false,2589⟩⟩, ⟨⟨true,531⟩,⟨true,37⟩⟩], [
        ⟨⟨false,14678464351663⟩,⟨false,14692913157632⟩⟩,
        ⟨⟨true,1328079126362⟩,⟨true,1325472425397⟩⟩,
        ⟨⟨false,130276084037⟩,⟨false,130643781466⟩⟩,
        ⟨⟨true,13305324600⟩,⟨true,13256712165⟩⟩, ⟨⟨false,1381983570⟩,⟨false,1388211390⟩⟩,
        ⟨⟨true,147317983⟩,⟨true,146534052⟩⟩, ⟨⟨false,15739665⟩,⟨false,15837554⟩⟩,
        ⟨⟨true,1720283⟩,⟨true,1707808⟩⟩, ⟨⟨false,186706⟩,⟨false,188634⟩⟩,
        ⟨⟨true,21024⟩,⟨true,20367⟩⟩, ⟨⟨false,2089⟩,⟨false,2602⟩⟩, ⟨⟨true,533⟩,⟨true,38⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14714674551420⟩,⟨false,14729140810746⟩⟩, [
        ⟨⟨false,14649580395242⟩,⟨false,14664073466592⟩⟩,
        ⟨⟨true,1320158207546⟩,⟨true,1317552003687⟩⟩,
        ⟨⟨false,129633165791⟩,⟨false,130000091601⟩⟩,
        ⟨⟨true,13230251876⟩,⟨true,13181794841⟩⟩, ⟨⟨false,1374190114⟩,⟨false,1380393900⟩⟩,
        ⟨⟨true,146459386⟩,⟨true,145678803⟩⟩, ⟨⟨false,15646428⟩,⟨false,15743919⟩⟩,
        ⟨⟨true,1709951⟩,⟨true,1697505⟩⟩, ⟨⟨false,185551⟩,⟨false,187518⟩⟩,
        ⟨⟨true,20913⟩,⟨true,20210⟩⟩, ⟨⟨false,2057⟩,⟨false,2621⟩⟩, ⟨⟨true,547⟩,⟨true,5⟩⟩], [
        ⟨⟨false,14714674551420⟩,⟨false,14729140810746⟩⟩,
        ⟨⟨true,1326781178365⟩,⟨true,1324171625324⟩⟩,
        ⟨⟨false,130323297118⟩,⟨false,130691181020⟩⟩,
        ⟨⟨true,13303582209⟩,⟨true,13254960017⟩⟩, ⟨⟨false,1382048753⟩,⟨false,1388277085⟩⟩,
        ⟨⟨true,147315535⟩,⟨true,146531536⟩⟩, ⟨⟨false,15739734⟩,⟨false,15837674⟩⟩,
        ⟨⟨true,1720299⟩,⟨true,1707776⟩⟩, ⟨⟨false,186690⟩,⟨false,188666⟩⟩,
        ⟨⟨true,21040⟩,⟨true,20335⟩⟩, ⟨⟨false,2073⟩,⟨false,2634⟩⟩, ⟨⟨true,549⟩,⟨true,6⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14735489964551⟩,⟨false,14749969750282⟩⟩, [
        ⟨⟨false,14670368332201⟩,⟨false,14684874987361⟩⟩,
        ⟨⟨true,1319095050228⟩,⟨true,1316486854122⟩⟩,
        ⟨⟨false,129687935322⟩,⟨false,130055037494⟩⟩,
        ⟨⟨true,13227409650⟩,⟨true,13178939790⟩⟩, ⟨⟨false,1374338657⟩,⟨false,1380543338⟩⟩,
        ⟨⟨true,146451590⟩,⟨true,145670903⟩⟩, ⟨⟨false,15646817⟩,⟨false,15744364⟩⟩,
        ⟨⟨true,1709953⟩,⟨true,1697459⟩⟩, ⟨⟨false,185535⟩,⟨false,187550⟩⟩,
        ⟨⟨true,20929⟩,⟨true,20178⟩⟩, ⟨⟨false,2041⟩,⟨false,2653⟩⟩, ⟨⟨true,563⟩,⟨false,27⟩⟩], [
        ⟨⟨false,14735489964551⟩,⟨false,14749969750282⟩⟩,
        ⟨⟨true,1325716595244⟩,⟨true,1323105050971⟩⟩,
        ⟨⟨false,130378141176⟩,⟨false,130746201486⟩⟩,
        ⟨⟨true,13300736061⟩,⟨true,13252101035⟩⟩, ⟨⟨false,1382197504⟩,⟨false,1388426732⟩⟩,
        ⟨⟨true,147307728⟩,⟨true,146523628⟩⟩, ⟨⟨false,15740124⟩,⟨false,15838119⟩⟩,
        ⟨⟨true,1720301⟩,⟨true,1707730⟩⟩, ⟨⟨false,186674⟩,⟨false,188698⟩⟩,
        ⟨⟨true,21056⟩,⟨true,20303⟩⟩, ⟨⟨false,2057⟩,⟨false,2666⟩⟩, ⟨⟨true,565⟩,⟨false,26⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14747348982320⟩,⟨false,14761838519235⟩⟩, [
        ⟨⟨false,14682200968755⟩,⟨false,14696717412549⟩⟩,
        ⟨⟨true,1318307915231⟩,⟨true,1315698296553⟩⟩,
        ⟨⟨false,129740524818⟩,⟨false,130107778737⟩⟩,
        ⟨⟨true,13223880654⟩,⟨true,13175396788⟩⟩, ⟨⟨false,1374576493⟩,⟨false,1380782394⟩⟩,
        ⟨⟨true,146435512⟩,⟨true,145654682⟩⟩, ⟨⟨false,15647889⟩,⟨false,15745491⟩⟩,
        ⟨⟨true,1709903⟩,⟨true,1697359⟩⟩, ⟨⟨false,185519⟩,⟨false,187582⟩⟩,
        ⟨⟨true,20945⟩,⟨true,20146⟩⟩, ⟨⟨false,2025⟩,⟨false,2685⟩⟩, ⟨⟨true,579⟩,⟨false,59⟩⟩], [
        ⟨⟨false,14747348982320⟩,⟨false,14761838519235⟩⟩,
        ⟨⟨true,1324927689894⟩,⟨true,1322314723720⟩⟩,
        ⟨⟨false,130430849984⟩,⟨false,130799062135⟩⟩,
        ⟨⟨true,13297198990⟩,⟨true,13248549944⟩⟩, ⟨⟨false,1382435889⟩,⟨false,1388666339⟩⟩,
        ⟨⟨true,147291614⟩,⟨true,146507366⟩⟩, ⟨⟨false,15741197⟩,⟨false,15839247⟩⟩,
        ⟨⟨true,1720249⟩,⟨true,1707630⟩⟩, ⟨⟨false,186658⟩,⟨false,188730⟩⟩,
        ⟨⟨true,21072⟩,⟨true,20271⟩⟩, ⟨⟨false,2041⟩,⟨false,2698⟩⟩, ⟨⟨true,581⟩,⟨false,58⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14754045082988⟩,⟨false,14768541311320⟩⟩, [
        ⟨⟨false,14688874498275⟩,⟨false,14703397654363⟩⟩,
        ⟨⟨true,1317760806707⟩,⟨true,1315150177115⟩⟩,
        ⟨⟨false,129785507763⟩,⟨false,130152884796⟩⟩,
        ⟨⟨true,13220171453⟩,⟨true,13171673943⟩⟩, ⟨⟨false,1374883232⟩,⟨false,1381090566⟩⟩,
        ⟨⟨true,146410092⟩,⟨true,145629075⟩⟩, ⟨⟨false,15649982⟩,⟨false,15747645⟩⟩,
        ⟨⟨true,1709751⟩,⟨true,1697158⟩⟩, ⟨⟨false,185509⟩,⟨false,187620⟩⟩,
        ⟨⟨true,20961⟩,⟨true,20114⟩⟩, ⟨⟨false,2009⟩,⟨false,2717⟩⟩, ⟨⟨true,595⟩,⟨false,91⟩⟩], [
        ⟨⟨false,14754045082988⟩,⟨false,14768541311320⟩⟩,
        ⟨⟨true,1324378720126⟩,⟨true,1321764743122⟩⟩,
        ⟨⟨false,130475986851⟩,⟨false,130844322257⟩⟩,
        ⟨⟨true,13293477024⟩,⟨true,13244814308⟩⟩, ⟨⟨false,1382743690⟩,⟨false,1388975577⟩⟩,
        ⟨⟨true,147266108⟩,⟨true,146481672⟩⟩, ⟨⟨false,15743297⟩,⟨false,15841408⟩⟩,
        ⟨⟨true,1720096⟩,⟨true,1707429⟩⟩, ⟨⟨false,186648⟩,⟨false,188768⟩⟩,
        ⟨⟨true,21088⟩,⟨true,20239⟩⟩, ⟨⟨false,2025⟩,⟨false,2730⟩⟩, ⟨⟨true,597⟩,⟨false,90⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14757792265064⟩,⟨false,14772292918649⟩⟩, [
        ⟨⟨false,14692603838241⟩,⟨false,14707131429013⟩⟩,
        ⟨⟨true,1317397117331⟩,⟨true,1314785782488⟩⟩,
        ⟨⟨false,129821048777⟩,⟨false,130188522015⟩⟩,
        ⟨⟨true,13216691114⟩,⟨true,13168181273⟩⟩, ⟨⟨false,1375224743⟩,⟨false,1381433595⟩⟩,
        ⟨⟨true,146376530⟩,⟨true,145595295⟩⟩, ⟨⟨false,15653268⟩,⟨false,15750998⟩⟩,
        ⟨⟨true,1709447⟩,⟨true,1696806⟩⟩, ⟨⟨false,185517⟩,⟨false,187676⟩⟩,
        ⟨⟨true,20977⟩,⟨true,20082⟩⟩, ⟨⟨false,1993⟩,⟨false,2749⟩⟩, ⟨⟨true,611⟩,⟨false,123⟩⟩], [
        ⟨⟨false,14757792265064⟩,⟨false,14772292918649⟩⟩,
        ⟨⟨true,1324013283505⟩,⟨true,1321398600813⟩⟩,
        ⟨⟨false,130511699326⟩,⟨false,130880131117⟩⟩,
        ⟨⟨true,13289979826⟩,⟨true,13241304747⟩⟩, ⟨⟨false,1383086866⟩,⟨false,1389320273⟩⟩,
        ⟨⟨true,147232384⟩,⟨true,146447727⟩⟩, ⟨⟨false,15746599⟩,⟨false,15844777⟩⟩,
        ⟨⟨true,1719792⟩,⟨true,1707076⟩⟩, ⟨⟨false,186656⟩,⟨false,188824⟩⟩,
        ⟨⟨true,21104⟩,⟨true,20207⟩⟩, ⟨⟨false,2009⟩,⟨false,2762⟩⟩, ⟨⟨true,613⟩,⟨false,122⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14759870512166⟩,⟨false,14774374007189⟩⟩, [
        ⟨⟨false,14694668786229⟩,⟨false,14709199220920⟩⟩,
        ⟨⟨true,1317163490668⟩,⟨true,1314551674206⟩⟩,
        ⟨⟨false,129847522281⟩,⟨false,130215068561⟩⟩,
        ⟨⟨true,13213686612⟩,⟨true,13165166262⟩⟩, ⟨⟨false,1375566246⟩,⟨false,1381776580⟩⟩,
        ⟨⟨true,146337671⟩,⟨true,145556197⟩⟩, ⟨⟨false,15657677⟩,⟨false,15755482⟩⟩,
        ⟨⟨true,1708964⟩,⟨true,1696272⟩⟩, ⟨⟨false,185552⟩,⟨false,187759⟩⟩,
        ⟨⟨true,20993⟩,⟨true,20050⟩⟩, ⟨⟨false,1977⟩,⟨false,2781⟩⟩, ⟨⟨true,627⟩,⟨false,155⟩⟩], [
        ⟨⟨false,14759870512166⟩,⟨false,14774374007189⟩⟩,
        ⟨⟨true,1323778147477⟩,⟨true,1321162982381⟩⟩,
        ⟨⟨false,130538344398⟩,⟨false,130906849446⟩⟩,
        ⟨⟨true,13286955791⟩,⟨true,13238270164⟩⟩, ⟨⟨false,1383430594⟩,⟨false,1389665490⟩⟩,
        ⟨⟨true,147193270⟩,⟨true,146408374⟩⟩, ⟨⟨false,15751038⟩,⟨false,15849290⟩⟩,
        ⟨⟨true,1719306⟩,⟨true,1706539⟩⟩, ⟨⟨false,186691⟩,⟨false,188907⟩⟩,
        ⟨⟨true,21120⟩,⟨true,20175⟩⟩, ⟨⟨false,1993⟩,⟨false,2794⟩⟩, ⟨⟨true,629⟩,⟨false,154⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,608658222519⟩,⟨true,598841154414⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,608658222519⟩,⟨true,598841154414⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z25B0
