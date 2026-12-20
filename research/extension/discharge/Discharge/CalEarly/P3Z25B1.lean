import Discharge.CalEarly.P3Z25D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z25B1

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

private def midA : Iv := ⟨⟨false,22438418594097⟩,⟨false,22440457404846⟩⟩
private def halfA : Iv := ⟨⟨false,4007463942825⟩,⟨false,4007527248677⟩⟩
private def midB : Iv := ⟨⟨false,30608968882669⟩,⟨false,30610019940970⟩⟩
private def halfB : Iv := ⟨⟨false,4162035287446⟩,⟨false,4163086345747⟩⟩
private def midDiff : Iv := ⟨⟨true,8170550288574⟩,⟨true,8169562536121⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134348321384⟩,⟨true,4134296034640⟩⟩,
    ⟨⟨false,131936837894⟩,⟨false,131937764388⟩⟩, ⟨⟨false,1168766269⟩,⟨false,1168857153⟩⟩,
    ⟨⟨true,13627060⟩,⟨true,13626929⟩⟩, ⟨⟨true,1037368⟩,⟨true,1037275⟩⟩,
    ⟨⟨false,10982⟩,⟨false,10986⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134293652482⟩,⟨false,4134350739469⟩⟩,
    ⟨⟨false,132430395297⟩,⟨false,132466412330⟩⟩, ⟨⟨false,1467206508⟩,⟨false,1467877800⟩⟩,
    ⟨⟨true,12642247⟩,⟨true,12629525⟩⟩, ⟨⟨true,1328622⟩,⟨true,1327343⟩⟩,
    ⟨⟨false,5844⟩,⟨false,5868⟩⟩, ⟨⟨false,2059⟩,⟨false,2068⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1776796377949⟩,⟨false,1777378178980⟩⟩, [
        ⟨⟨false,1765652244558⟩,⟨false,1766239294767⟩⟩,
        ⟨⟨true,197998040265⟩,⟨true,197841491889⟩⟩,
        ⟨⟨false,22198650620⟩,⟨false,22226627075⟩⟩, ⟨⟨true,2498519161⟩,⟨true,2494180340⟩⟩,
        ⟨⟨false,280617895⟩,⟨false,281243490⟩⟩, ⟨⟨true,31700524⟩,⟨true,31614206⟩⟩,
        ⟨⟨false,3566314⟩,⟨false,3577901⟩⟩, ⟨⟨true,404363⟩,⟨true,402816⟩⟩,
        ⟨⟨false,45542⟩,⟨false,45773⟩⟩, ⟨⟨true,5206⟩,⟨true,5135⟩⟩,
        ⟨⟨false,560⟩,⟨false,614⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1776796377949⟩,⟨false,1777378178980⟩⟩,
        ⟨⟨true,199250185713⟩,⟨true,199093626572⟩⟩,
        ⟨⟨false,22339528256⟩,⟨false,22367574922⟩⟩, ⟨⟨true,2514406310⟩,⟨true,2510051646⟩⟩,
        ⟨⟨false,282408314⟩,⟨false,283036616⟩⟩, ⟨⟨true,31903170⟩,⟨true,31816442⟩⟩,
        ⟨⟨false,3589187⟩,⟨false,3600834⟩⟩, ⟨⟨true,406963⟩,⟨true,405407⟩⟩,
        ⟨⟨false,45838⟩,⟨false,46066⟩⟩, ⟨⟨true,5242⟩,⟨true,5169⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3075337764526⟩,⟨false,3076295501717⟩⟩, [
        ⟨⟨false,3058014093524⟩,⟨false,3058980919174⟩⟩,
        ⟨⟨true,324153757017⟩,⟨true,323893789122⟩⟩,
        ⟨⟨false,34515864201⟩,⟨false,34560596659⟩⟩, ⟨⟨true,3706587152⟩,⟨true,3699940768⟩⟩,
        ⟨⟨false,398863925⟩,⟨false,399782890⟩⟩, ⟨⟨true,43352677⟩,⟨true,43230762⟩⟩,
        ⟨⟨false,4709499⟩,⟨false,4725298⟩⟩, ⟨⟨true,517557⟩,⟨true,515494⟩⟩,
        ⟨⟨false,56648⟩,⟨false,56977⟩⟩, ⟨⟨true,6336⟩,⟨true,6210⟩⟩,
        ⟨⟨false,645⟩,⟨false,750⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3075337764526⟩,⟨false,3076295501717⟩⟩,
        ⟨⟨true,326010795709⟩,⟨true,325750857618⟩⟩,
        ⟨⟨false,34716066711⟩,⟨false,34760899062⟩⟩, ⟨⟨true,3728308761⟩,⟨true,3721640232⟩⟩,
        ⟨⟨false,401227906⟩,⟨false,402150537⟩⟩, ⟨⟨true,43611993⟩,⟨true,43489535⟩⟩,
        ⟨⟨false,4737954⟩,⟨false,4753829⟩⟩, ⟨⟨true,520709⟩,⟨true,518638⟩⟩,
        ⟨⟨false,57000⟩,⟨false,57322⟩⟩, ⟨⟨true,6379⟩,⟨true,6251⟩⟩,
        ⟨⟨false,650⟩,⟨false,755⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4016513056905⟩,⟨false,4017707608777⟩⟩, [
        ⟨⟨false,3995944660896⟩,⟨false,3997150932104⟩⟩,
        ⟨⟨true,402026157133⟩,⟨true,401698181016⟩⟩,
        ⟨⟨false,40986493427⟩,⟨false,41041003095⟩⟩, ⟨⟨true,4247245219⟩,⟨true,4239430156⟩⟩,
        ⟨⟨false,443955477⟩,⟨false,445002525⟩⟩, ⟨⟨true,47144047⟩,⟨true,47008752⟩⟩,
        ⟨⟨false,5026777⟩,⟨false,5043956⟩⟩, ⟨⟨true,544414⟩,⟨true,542187⟩⟩,
        ⟨⟨false,58878⟩,⟨false,59267⟩⟩, ⟨⟨true,6551⟩,⟨true,6374⟩⟩,
        ⟨⟨false,637⟩,⟨false,790⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4016513056905⟩,⟨false,4017707608777⟩⟩,
        ⟨⟨true,404153685422⟩,⟨true,403825780677⟩⟩,
        ⟨⟨false,41209307620⟩,⟨false,41263928960⟩⟩, ⟨⟨true,4270863670⟩,⟨true,4263024156⟩⟩,
        ⟨⟨false,446478568⟩,⟨false,447529594⟩⟩, ⟨⟨true,47416793⟩,⟨true,47280922⟩⟩,
        ⟨⟨false,5056362⟩,⟨false,5073619⟩⟩, ⟨⟨true,547664⟩,⟨true,545427⟩⟩,
        ⟨⟨false,59237⟩,⟨false,59620⟩⟩, ⟨⟨true,6596⟩,⟨true,6417⟩⟩,
        ⟨⟨false,642⟩,⟨false,796⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4693034902381⟩,⟨false,4694374075677⟩⟩, [
        ⟨⟨false,4670882108157⟩,⟨false,4672234688232⟩⟩,
        ⟨⟨true,448169708185⟩,⟨true,447797084705⟩⟩,
        ⟨⟨false,44147078369⟩,⟨false,44207107031⟩⟩, ⟨⟨true,4465301920⟩,⟨true,4456932193⟩⟩,
        ⟨⟨false,458977920⟩,⟨false,460075785⟩⟩, ⟨⟨true,48189732⟩,⟨true,48049993⟩⟩,
        ⟨⟨false,5099182⟩,⟨false,5116765⟩⟩, ⟨⟨true,549519⟩,⟨true,547216⟩⟩,
        ⟨⟨false,59206⟩,⟨false,59647⟩⟩, ⟨⟨true,6600⟩,⟨true,6375⟩⟩,
        ⟨⟨false,621⟩,⟨false,822⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4693034902381⟩,⟨false,4694374075677⟩⟩,
        ⟨⟨true,450406242632⟩,⟨true,450033718515⟩⟩,
        ⟨⟨false,44377423388⟩,⟨false,44437568073⟩⟩, ⟨⟨true,4489443112⟩,⟨true,4481048180⟩⟩,
        ⟨⟨false,461537317⟩,⟨false,462639244⟩⟩, ⟨⟨true,48465021⟩,⟨true,48324697⟩⟩,
        ⟨⟨false,5128946⟩,⟨false,5146607⟩⟩, ⟨⟨true,552784⟩,⟨true,550473⟩⟩,
        ⟨⟨false,59567⟩,⟨false,60001⟩⟩, ⟨⟨true,6645⟩,⟨true,6418⟩⟩,
        ⟨⟨false,626⟩,⟨false,828⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5175304313727⟩,⟨false,5176728354297⟩⟩, [
        ⟨⟨false,5152454194714⟩,⟨false,5153892641680⟩⟩,
        ⟨⟨true,474001673740⟩,⟨true,473599717460⟩⟩,
        ⟨⟨false,45538211374⟩,⟨false,45601210432⟩⟩, ⟨⟨true,4540998407⟩,⟨true,4532389164⟩⟩,
        ⟨⟨false,463094754⟩,⟨false,464210157⟩⟩, ⟨⟨true,48416833⟩,⟨true,48275848⟩⟩,
        ⟨⟨false,5111625⟩,⟨false,5129323⟩⟩, ⟨⟨true,550237⟩,⟨true,547883⟩⟩,
        ⟨⟨false,59220⟩,⟨false,59710⟩⟩, ⟨⟨true,6632⟩,⟨true,6359⟩⟩,
        ⟨⟨false,605⟩,⟨false,854⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5175304313727⟩,⟨false,5176728354297⟩⟩,
        ⟨⟨true,476276017588⟩,⟨true,475874175184⟩⟩,
        ⟨⟨false,45770620030⟩,⟨false,45833736561⟩⟩, ⟨⟨true,4565253026⟩,⟨true,4556618375⟩⟩,
        ⟨⟨false,465660395⟩,⟨false,466779880⟩⟩, ⟨⟨true,48692472⟩,⟨true,48550898⟩⟩,
        ⟨⟨false,5141409⟩,⟨false,5159184⟩⟩, ⟨⟨true,553504⟩,⟨true,551141⟩⟩,
        ⟨⟨false,59581⟩,⟨false,60064⟩⟩, ⟨⟨true,6677⟩,⟨true,6402⟩⟩,
        ⟨⟨false,610⟩,⟨false,860⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5516257060300⟩,⟨false,5517728228828⟩⟩, [
        ⟨⟨false,5493146800375⟩,⟨false,5494632905294⟩⟩,
        ⟨⟨true,487236710302⟩,⟨true,486815405694⟩⟩,
        ⟨⟨false,46057015111⟩,⟨false,46121495866⟩⟩, ⟨⟨true,4561686548⟩,⟨true,4552988381⟩⟩,
        ⟨⟨false,463921412⟩,⟨false,465041680⟩⟩, ⟨⟨true,48450603⟩,⟨true,48309337⟩⟩,
        ⟨⟨false,5112971⟩,⟨false,5130729⟩⟩, ⟨⟨true,550317⟩,⟨true,547914⟩⟩,
        ⟨⟨false,59204⟩,⟨false,59742⟩⟩, ⟨⟨true,6664⟩,⟨true,6343⟩⟩,
        ⟨⟨false,589⟩,⟨false,886⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5516257060300⟩,⟨false,5517728228828⟩⟩,
        ⟨⟨true,489521377372⟩,⟨true,489100192252⟩⟩,
        ⟨⟨false,46289838278⟩,⟨false,46354436919⟩⟩, ⟨⟨true,4585958014⟩,⟨true,4577234391⟩⟩,
        ⟨⟨false,466487742⟩,⟨false,467612091⟩⟩, ⟨⟨true,48726274⟩,⟨true,48584418⟩⟩,
        ⟨⟨false,5142758⟩,⟨false,5160592⟩⟩, ⟨⟨true,553584⟩,⟨true,551172⟩⟩,
        ⟨⟨false,59565⟩,⟨false,60096⟩⟩, ⟨⟨true,6709⟩,⟨true,6386⟩⟩,
        ⟨⟨false,594⟩,⟨false,892⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5755310640856⟩,⟨false,5756805839187⟩⟩, [
        ⟨⟨false,5732129469732⟩,⟨false,5733639834920⟩⟩,
        ⟨⟨true,492969234890⟩,⟨true,492535073476⟩⟩,
        ⟨⟨false,46198264415⟩,⟨false,46263383589⟩⟩, ⟨⟨true,4565298159⟩,⟨true,4556575158⟩⟩,
        ⟨⟨false,464014698⟩,⟨false,465135884⟩⟩, ⟨⟨true,48453131⟩,⟨true,48311793⟩⟩,
        ⟨⟨false,5113014⟩,⟨false,5130820⟩⟩, ⟨⟨true,550349⟩,⟨true,547898⟩⟩,
        ⟨⟨false,59188⟩,⟨false,59774⟩⟩, ⟨⟨true,6696⟩,⟨true,6327⟩⟩,
        ⟨⟨false,573⟩,⟨false,918⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5755310640856⟩,⟨false,5756805839187⟩⟩,
        ⟨⟨true,495255701233⟩,⟨true,494821660564⟩⟩,
        ⟨⟨false,46431134415⟩,⟨false,46496371568⟩⟩, ⟨⟨true,4589570875⟩,⟨true,4580822410⟩⟩,
        ⟨⟨false,466581063⟩,⟨false,467706327⟩⟩, ⟨⟨true,48728803⟩,⟨true,48586874⟩⟩,
        ⟨⟨false,5142801⟩,⟨false,5160683⟩⟩, ⟨⟨true,553616⟩,⟨true,551156⟩⟩,
        ⟨⟨false,59549⟩,⟨false,60128⟩⟩, ⟨⟨true,6741⟩,⟨true,6370⟩⟩,
        ⟨⟨false,578⟩,⟨false,924⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5921534321795⟩,⟨false,5923039969524⟩⟩, [
        ⟨⟨false,5898344804467⟩,⟨false,5899865673360⟩⟩,
        ⟨⟨true,494475257592⟩,⟨true,494032463468⟩⟩,
        ⟨⟨false,46214811637⟩,⟨false,46280111293⟩⟩, ⟨⟨true,4565503904⟩,⟨true,4556777574⟩⟩,
        ⟨⟨false,464017304⟩,⟨false,465138583⟩⟩, ⟨⟨true,48453194⟩,⟨true,48311808⟩⟩,
        ⟨⟨false,5112998⟩,⟨false,5130852⟩⟩, ⟨⟨true,550381⟩,⟨true,547882⟩⟩,
        ⟨⟨false,59172⟩,⟨false,59806⟩⟩, ⟨⟨true,6728⟩,⟨true,6311⟩⟩,
        ⟨⟨false,557⟩,⟨false,950⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5921534321795⟩,⟨false,5923039969524⟩⟩,
        ⟨⟨true,496761825984⟩,⟨true,496319152589⟩⟩,
        ⟨⟨false,46447682956⟩,⟨false,46513100606⟩⟩, ⟨⟨true,4589776636⟩,⟨true,4581024843⟩⟩,
        ⟨⟨false,466583669⟩,⟨false,467709026⟩⟩, ⟨⟨true,48728866⟩,⟨true,48586889⟩⟩,
        ⟨⟨false,5142785⟩,⟨false,5160715⟩⟩, ⟨⟨true,553648⟩,⟨true,551140⟩⟩,
        ⟨⟨false,59533⟩,⟨false,60160⟩⟩, ⟨⟨true,6773⟩,⟨true,6354⟩⟩,
        ⟨⟨false,562⟩,⟨false,956⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6036159238273⟩,⟨false,6037672049816⟩⟩, [
        ⟨⟨false,6012966605507⟩,⟨false,6014494665613⟩⟩,
        ⟨⟨true,493795361057⟩,⟨true,493346684473⟩⟩,
        ⟨⟨false,46220975355⟩,⟨false,46286354227⟩⟩, ⟨⟨true,4565440889⟩,⟨true,4556713355⟩⟩,
        ⟨⟨false,464017975⟩,⟨false,465139317⟩⟩, ⟨⟨true,48453207⟩,⟨true,48311773⟩⟩,
        ⟨⟨false,5112982⟩,⟨false,5130884⟩⟩, ⟨⟨true,550398⟩,⟨true,547851⟩⟩,
        ⟨⟨false,59156⟩,⟨false,59838⟩⟩, ⟨⟨true,6745⟩,⟨true,6280⟩⟩,
        ⟨⟨false,541⟩,⟨false,982⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6036159238273⟩,⟨false,6037672049816⟩⟩,
        ⟨⟨true,496081897500⟩,⟨true,495633341927⟩⟩,
        ⟨⟨false,46453847024⟩,⟨false,46519343892⟩⟩, ⟨⟨true,4589713615⟩,⟨true,4580960618⟩⟩,
        ⟨⟨false,466584340⟩,⟨false,467709760⟩⟩, ⟨⟨true,48728879⟩,⟨true,48586854⟩⟩,
        ⟨⟨false,5142769⟩,⟨false,5160747⟩⟩, ⟨⟨true,553665⟩,⟨true,551109⟩⟩,
        ⟨⟨false,59517⟩,⟨false,60192⟩⟩, ⟨⟨true,6790⟩,⟨true,6323⟩⟩,
        ⟨⟨false,546⟩,⟨false,988⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6114547776057⟩,⟨false,6116068778190⟩⟩, [
        ⟨⟨false,6091337059584⟩,⟨false,6092873387827⟩⟩,
        ⟨⟨true,492150358556⟩,⟨true,491697608372⟩⟩,
        ⟨⟨false,46256979259⟩,⟨false,46322520413⟩⟩, ⟨⟨true,4564622645⟩,⟨true,4555889434⟩⟩,
        ⟨⟨false,464037182⟩,⟨false,465158731⟩⟩, ⟨⟨true,48452765⟩,⟨true,48311280⟩⟩,
        ⟨⟨false,5112972⟩,⟨false,5130922⟩⟩, ⟨⟨true,550414⟩,⟨true,547819⟩⟩,
        ⟨⟨false,59140⟩,⟨false,59870⟩⟩, ⟨⟨true,6761⟩,⟨true,6248⟩⟩,
        ⟨⟨false,525⟩,⟨false,1014⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6114547776057⟩,⟨false,6116068778190⟩⟩,
        ⟨⟨true,494436483885⟩,⟨true,493983855746⟩⟩,
        ⟨⟨false,46489860579⟩,⟨false,46555519741⟩⟩, ⟨⟨true,4588895138⟩,⟨true,4580136465⟩⟩,
        ⟨⟨false,466603553⟩,⟨false,467729179⟩⟩, ⟨⟨true,48728437⟩,⟨true,48586361⟩⟩,
        ⟨⟨false,5142759⟩,⟨false,5160785⟩⟩, ⟨⟨true,553681⟩,⟨true,551077⟩⟩,
        ⟨⟨false,59501⟩,⟨false,60224⟩⟩, ⟨⟨true,6806⟩,⟨true,6291⟩⟩,
        ⟨⟨false,530⟩,⟨false,1020⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6167712384277⟩,⟨false,6169241190273⟩⟩, [
        ⟨⟨false,6144466411147⟩,⟨false,6146010633722⟩⟩,
        ⟨⟨true,490231631164⟩,⟨true,489776022345⟩⟩,
        ⟨⟨false,46327279775⟩,⟨false,46393016287⟩⟩, ⟨⟨true,4562010526⟩,⟨true,4553266660⟩⟩,
        ⟨⟨false,464135524⟩,⟨false,465257658⟩⟩, ⟨⟨true,48449035⟩,⟨true,48307478⟩⟩,
        ⟨⟨false,5113093⟩,⟨false,5131091⟩⟩, ⟨⟨true,550430⟩,⟨true,547787⟩⟩,
        ⟨⟨false,59124⟩,⟨false,59902⟩⟩, ⟨⟨true,6777⟩,⟨true,6216⟩⟩,
        ⟨⟨false,509⟩,⟨false,1046⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6167712384277⟩,⟨false,6169241190273⟩⟩,
        ⟨⟨true,492516446472⟩,⟨true,492060961355⟩⟩,
        ⟨⟨false,46560210433⟩,⟨false,46626064945⟩⟩, ⟨⟨true,4586281135⟩,⟨true,4577511805⟩⟩,
        ⟨⟨false,466701968⟩,⟨false,467828178⟩⟩, ⟨⟨true,48724705⟩,⟨true,48582554⟩⟩,
        ⟨⟨false,5142880⟩,⟨false,5160954⟩⟩, ⟨⟨true,553697⟩,⟨true,551045⟩⟩,
        ⟨⟨false,59485⟩,⟨false,60256⟩⟩, ⟨⟨true,6822⟩,⟨true,6259⟩⟩,
        ⟨⟨false,514⟩,⟨false,1052⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6203471699586⟩,⟨false,6205007278282⟩⟩, [
        ⟨⟨false,6180178265874⟩,⟨false,6181729344871⟩⟩,
        ⟨⟨true,488399487302⟩,⟨true,487941849429⟩⟩,
        ⟨⟨false,46421955251⟩,⟨false,46487886272⟩⟩, ⟨⟨true,4557082932⟩,⟨true,4548324549⟩⟩,
        ⟨⟨false,464393779⟩,⟨false,465516946⟩⟩, ⟨⟨true,48435429⟩,⟨true,48293760⟩⟩,
        ⟨⟨false,5113793⟩,⟨false,5131843⟩⟩, ⟨⟨true,550415⟩,⟨true,547724⟩⟩,
        ⟨⟨false,59108⟩,⟨false,59934⟩⟩, ⟨⟨true,6793⟩,⟨true,6184⟩⟩,
        ⟨⟨false,493⟩,⟨false,1078⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6203471699586⟩,⟨false,6205007278282⟩⟩,
        ⟨⟨true,490681832517⟩,⟨true,490224320267⟩⟩,
        ⟨⟨false,46655015378⟩,⟨false,46721064409⟩⟩, ⟨⟨true,4581346710⟩,⟨true,4572562855⟩⟩,
        ⟨⟨false,466960588⟩,⟨false,468087830⟩⟩, ⟨⟨true,48711080⟩,⟨true,48568815⟩⟩,
        ⟨⟨false,5143581⟩,⟨false,5161708⟩⟩, ⟨⟨true,553682⟩,⟨true,550982⟩⟩,
        ⟨⟨false,59469⟩,⟨false,60288⟩⟩, ⟨⟨true,6838⟩,⟨true,6227⟩⟩,
        ⟨⟨false,498⟩,⟨false,1084⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6227325209540⟩,⟨false,6228866329840⟩⟩, [
        ⟨⟨false,6203978693975⟩,⟨false,6205535383171⟩⟩,
        ⟨⟨true,486815398691⟩,⟨true,486356308206⟩⟩,
        ⟨⟨false,46527842204⟩,⟨false,46593949375⟩⟩, ⟨⟨true,4549974259⟩,⟨true,4541198981⟩⟩,
        ⟨⟨false,464873051⟩,⟨false,465997725⟩⟩, ⟨⟨true,48403002⟩,⟨true,48261162⟩⟩,
        ⟨⟨false,5115974⟩,⟨false,5134083⟩⟩, ⟨⟨true,550288⟩,⟨true,547549⟩⟩,
        ⟨⟨false,59094⟩,⟨false,59968⟩⟩, ⟨⟨true,6809⟩,⟨true,6152⟩⟩,
        ⟨⟨false,477⟩,⟨false,1110⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6227325209540⟩,⟨false,6228866329840⟩⟩,
        ⟨⟨true,489094180372⟩,⟨true,488635217323⟩⟩,
        ⟨⟨false,46761142604⟩,⟨false,46827367818⟩⟩, ⟨⟨true,4574221768⟩,⟨true,4565421005⟩⟩,
        ⟨⟨false,467440968⟩,⟨false,468569717⟩⟩, ⟨⟨true,48678577⟩,⟨true,48536143⟩⟩,
        ⟨⟨false,5145769⟩,⟨false,5163953⟩⟩, ⟨⟨true,553555⟩,⟨true,550807⟩⟩,
        ⟨⟨false,59455⟩,⟨false,60322⟩⟩, ⟨⟨true,6854⟩,⟨true,6195⟩⟩,
        ⟨⟨false,482⟩,⟨false,1116⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6243105388058⟩,⟨false,6244650856577⟩⟩, [
        ⟨⟨false,6219705855649⟩,⟨false,6221266944732⟩⟩,
        ⟨⟨true,485527751480⟩,⟨true,485067606298⟩⟩,
        ⟨⟨false,46633568577⟩,⟨false,46699826692⟩⟩, ⟨⟨true,4541268099⟩,⟨true,4532475212⟩⟩,
        ⟨⟨false,465592030⟩,⟨false,466718595⟩⟩, ⟨⟨true,48343479⟩,⟨true,48201402⟩⟩,
        ⟨⟨false,5120896⟩,⟨false,5139072⟩⟩, ⟨⟨true,549899⟩,⟨true,547112⟩⟩,
        ⟨⟨false,59105⟩,⟨false,60027⟩⟩, ⟨⟨true,6825⟩,⟨true,6120⟩⟩,
        ⟨⟨false,461⟩,⟨false,1142⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6243105388058⟩,⟨false,6244650856577⟩⟩,
        ⟨⟨true,487802167382⟩,⟨true,487342151308⟩⟩,
        ⟨⟨false,46867229520⟩,⟨false,46933605758⟩⟩, ⟨⟨true,4565485744⟩,⟨true,4556667350⟩⟩,
        ⟨⟨false,468162428⟩,⟨false,469293070⟩⟩, ⟨⟨true,48618845⟩,⟨true,48476177⟩⟩,
        ⟨⟨false,5150707⟩,⟨false,5168958⟩⟩, ⟨⟨true,553166⟩,⟨true,550367⟩⟩,
        ⟨⟨false,59466⟩,⟨false,60381⟩⟩, ⟨⟨true,6870⟩,⟨true,6163⟩⟩,
        ⟨⟨false,466⟩,⟨false,1148⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6253458431844⟩,⟨false,6255007203939⟩⟩, [
        ⟨⟨false,6230009904700⟩,⟨false,6231574333667⟩⟩,
        ⟨⟨true,484525649656⟩,⟨true,484064724663⟩⟩,
        ⟨⟨false,46731225451⟩,⟨false,46797608289⟩⟩, ⟨⟨true,4531731603⟩,⟨true,4522921675⟩⟩,
        ⟨⟨false,466525220⟩,⟨false,467653927⟩⟩, ⟨⟨true,48251997⟩,⟨true,48109620⟩⟩,
        ⟨⟨false,5129864⟩,⟨false,5148118⟩⟩, ⟨⟨true,549039⟩,⟨true,546198⟩⟩,
        ⟨⟨false,59168⟩,⟨false,60138⟩⟩, ⟨⟨true,6841⟩,⟨true,6088⟩⟩,
        ⟨⟨false,445⟩,⟨false,1174⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6253458431844⟩,⟨false,6255007203939⟩⟩,
        ⟨⟨true,486795280966⟩,⟨true,486334486307⟩⟩,
        ⟨⟨false,46965354587⟩,⟨false,47031855677⟩⟩, ⟨⟨true,4555903339⟩,⟨true,4547067872⟩⟩,
        ⟨⟨false,469100131⟩,⟨false,470232921⟩⟩, ⟨⟨true,48526915⟩,⟨true,48383950⟩⟩,
        ⟨⟨false,5159717⟩,⟨false,5178046⟩⟩, ⟨⟨true,552298⟩,⟨true,549449⟩⟩,
        ⟨⟨false,59529⟩,⟨false,60493⟩⟩, ⟨⟨true,6886⟩,⟨true,6131⟩⟩,
        ⟨⟨false,450⟩,⟨false,1180⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6260194720806⟩,⟨false,6261745937812⟩⟩, [
        ⟨⟨false,6236703450659⟩,⟨false,6238270348383⟩⟩,
        ⟨⟨true,483771325787⟩,⟨true,483309826707⟩⟩,
        ⟨⟨false,46816364213⟩,⟨false,46882847319⟩⟩, ⟨⟨true,4522107408⟩,⟨true,4513281844⟩⟩,
        ⟨⟨false,467614829⟩,⟨false,468745817⟩⟩, ⟨⟨true,48128463⟩,⟨true,47985734⟩⟩,
        ⟨⟨false,5143871⟩,⟨false,5162215⟩⟩, ⟨⟨true,547466⟩,⟨true,544573⟩⟩,
        ⟨⟨false,59326⟩,⟨false,60345⟩⟩, ⟨⟨true,6844⟩,⟨true,6043⟩⟩,
        ⟨⟨false,429⟩,⟨false,1206⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6260194720806⟩,⟨false,6261745937812⟩⟩,
        ⟨⟨true,486036125250⟩,⟨true,485574757194⟩⟩,
        ⟨⟨false,47051040398⟩,⟨false,47117641929⟩⟩, ⟨⟨true,4546217115⟩,⟨true,4537365963⟩⟩,
        ⟨⟨false,470196785⟩,⟨false,471331862⟩⟩, ⟨⟨true,48402579⟩,⟨true,48259263⟩⟩,
        ⟨⟨false,5173816⟩,⟨false,5192234⟩⟩, ⟨⟨true,550716⟩,⟨true,547811⟩⟩,
        ⟨⟨false,59690⟩,⟨false,60702⟩⟩, ⟨⟨true,6889⟩,⟨true,6086⟩⟩,
        ⟨⟨false,434⟩,⟨false,1212⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5604408102473⟩,⟨false,5611173719476⟩⟩, [
        ⟨⟨false,5569022993580⟩,⟨false,5575795051540⟩⟩,
        ⟨⟨true,627156661039⟩,⟨true,625905820342⟩⟩,
        ⟨⟨false,70440615094⟩,⟨false,70637245750⟩⟩, ⟨⟨true,7966620645⟩,⟨true,7938082265⟩⟩,
        ⟨⟨false,895735209⟩,⟨false,899685078⟩⟩, ⟨⟨true,101736193⟩,⟨true,101206343⟩⟩,
        ⟨⟨false,11449623⟩,⟨false,11519173⟩⟩, ⟨⟨true,1305941⟩,⟨true,1296932⟩⟩,
        ⟨⟨false,147071⟩,⟨false,148257⟩⟩, ⟨⟨true,16869⟩,⟨true,16683⟩⟩,
        ⟨⟨false,1874⟩,⟨false,1942⟩⟩, ⟨⟨true,247⟩,⟨true,187⟩⟩], [
        ⟨⟨false,5604408102473⟩,⟨false,5611173719476⟩⟩,
        ⟨⟨true,631146778323⟩,⟨true,629893465451⟩⟩,
        ⟨⟨false,70890585636⟩,⟨false,71087860858⟩⟩, ⟨⟨true,8017576520⟩,⟨true,7988923461⟩⟩,
        ⟨⟨false,901487003⟩,⟨false,905454644⟩⟩, ⟨⟨true,102390292⟩,⟨true,101857877⟩⟩,
        ⟨⟨false,11523514⟩,⟨false,11593422⟩⟩, ⟨⟨true,1314381⟩,⟨true,1305319⟩⟩,
        ⟨⟨false,148027⟩,⟨false,149215⟩⟩, ⟨⟨true,16979⟩,⟨true,16789⟩⟩,
        ⟨⟨false,1886⟩,⟨false,1958⟩⟩, ⟨⟨true,248⟩,⟨true,187⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9128788456974⟩,⟨false,9139285436277⟩⟩, [
        ⟨⟨false,9076482488745⟩,⟨false,9086993403780⟩⟩,
        ⟨⟨true,971340294650⟩,⟨true,969429788895⟩⟩,
        ⟨⟨false,104146007686⟩,⟨false,104436619534⟩⟩,
        ⟨⟨true,11291692829⟩,⟨true,11250995325⟩⟩, ⟨⟨false,1221930621⟩,⟨false,1227369981⟩⟩,
        ⟨⟨true,134085312⟩,⟨true,133379239⟩⟩, ⟨⟨false,14628191⟩,⟨false,14718122⟩⟩,
        ⟨⟨true,1622820⟩,⟨true,1611469⟩⟩, ⟨⟨false,178232⟩,⟨false,179712⟩⟩,
        ⟨⟨true,20017⟩,⟨true,19754⟩⟩, ⟨⟨false,2157⟩,⟨false,2279⟩⟩, ⟨⟨true,304⟩,⟨true,192⟩⟩], [
        ⟨⟨false,9128788456974⟩,⟨false,9139285436277⟩⟩,
        ⟨⟨true,976994308838⟩,⟨true,975080603303⟩⟩,
        ⟨⟨false,104759738189⟩,⟨false,105051212647⟩⟩,
        ⟨⟨true,11358836782⟩,⟨true,11317988424⟩⟩, ⟨⟨false,1229278186⟩,⟨false,1234740365⟩⟩,
        ⟨⟨true,134897975⟩,⟨true,134188695⟩⟩, ⟨⟨false,14717737⟩,⟨false,14808102⟩⟩,
        ⟨⟨true,1632823⟩,⟨true,1621410⟩⟩, ⟨⟨false,179342⟩,⟨false,180824⟩⟩,
        ⟨⟨true,20143⟩,⟨true,19876⟩⟩, ⟨⟨false,2169⟩,⟨false,2297⟩⟩, ⟨⟨true,305⟩,⟨true,192⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11325374983811⟩,⟨false,11337871595400⟩⟩, [
        ⟨⟨false,11265409206723⟩,⟨false,11277925467143⟩⟩,
        ⟨⟨true,1154249903292⟩,⟨true,1151998046074⟩⟩,
        ⟨⟨false,119411260054⟩,⟨false,119745251206⟩⟩,
        ⟨⟨true,12576125259⟩,⟨true,12530524178⟩⟩, ⟨⟨false,1329439288⟩,⟨false,1335399210⟩⟩,
        ⟨⟨true,143192925⟩,⟨true,142433667⟩⟩, ⟨⟨false,15392501⟩,⟨false,15487756⟩⟩,
        ⟨⟨true,1688018⟩,⟨true,1676118⟩⟩, ⟨⟨false,183694⟩,⟨false,185267⟩⟩,
        ⟨⟨true,20512⟩,⟨true,20196⟩⟩, ⟨⟨false,2170⟩,⟨false,2344⟩⟩, ⟨⟨true,336⟩,⟨true,176⟩⟩], [
        ⟨⟨false,11325374983811⟩,⟨false,11337871595400⟩⟩,
        ⟨⟨true,1160546121645⟩,⟨true,1158290907921⟩⟩,
        ⟨⟨false,120078937116⟩,⟨false,120413858425⟩⟩,
        ⟨⟨true,12647823014⟩,⟨true,12602060723⟩⟩, ⟨⟨false,1337170389⟩,⟨false,1343154404⟩⟩,
        ⟨⟨true,144038180⟩,⟨true,143275570⟩⟩, ⟨⟨false,15484800⟩,⟨false,15580502⟩⟩,
        ⟨⟨true,1698257⟩,⟨true,1686293⟩⟩, ⟨⟨false,184822⟩,⟨false,186397⟩⟩,
        ⟨⟨true,20638⟩,⟨true,20319⟩⟩, ⟨⟨false,2182⟩,⟨false,2362⟩⟩, ⟨⟨true,337⟩,⟨true,176⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12682207935408⟩,⟨false,12695738478657⟩⟩, [
        ⟨⟨false,12619017631259⟩,⟨false,12632571443509⟩⟩,
        ⟨⟨true,1247530261934⟩,⟨true,1245104556948⟩⟩,
        ⟨⟨false,125839306102⟩,⟨false,126192542357⟩⟩,
        ⟨⟨true,13023377366⟩,⟨true,12975929152⟩⟩, ⟨⟨false,1360411170⟩,⟨false,1366536108⟩⟩,
        ⟨⟨true,145368147⟩,⟨true,144594733⟩⟩, ⟨⟨false,15543776⟩,⟨false,15640241⟩⟩,
        ⟨⟨true,1698757⟩,⟨true,1686727⟩⟩, ⟨⟨false,184417⟩,⟨false,186046⟩⟩,
        ⟨⟨true,20591⟩,⟨true,20223⟩⟩, ⟨⟨false,2154⟩,⟨false,2376⟩⟩, ⟨⟨true,368⟩,⟨true,160⟩⟩], [
        ⟨⟨false,12682207935408⟩,⟨false,12695738478657⟩⟩,
        ⟨⟨true,1254049918958⟩,⟨true,1251620850360⟩⟩,
        ⟨⟨false,126522519906⟩,⟨false,126876705143⟩⟩,
        ⟨⟨true,13096161839⟩,⟨true,13048549784⟩⟩, ⟨⟨false,1368218167⟩,⟨false,1374367473⟩⟩,
        ⟨⟨true,146218759⟩,⟨true,145441969⟩⟩, ⟨⟨false,15636449⟩,⟨false,15733363⟩⟩,
        ⟨⟨true,1709024⟩,⟨true,1696926⟩⟩, ⟨⟨false,185549⟩,⟨false,187178⟩⟩,
        ⟨⟨true,20717⟩,⟨true,20346⟩⟩, ⟨⟨false,2166⟩,⟨false,2394⟩⟩, ⟨⟨true,369⟩,⟨true,160⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13512855834002⟩,⟨false,13526896208264⟩⟩, [
        ⟨⟨false,13448441463742⟩,⟨false,13462507090029⟩⟩,
        ⟨⟨true,1292470345457⟩,⟨true,1289957347086⟩⟩,
        ⟨⟨false,128279568150⟩,⟨false,128640893765⟩⟩,
        ⟨⟨true,13157555262⟩,⟨true,13109476179⟩⟩, ⟨⟨false,1367761126⟩,⟨false,1373931474⟩⟩,
        ⟨⟨true,145777987⟩,⟨true,145001424⟩⟩, ⟨⟨false,15566382⟩,⟨false,15663085⟩⟩,
        ⟨⟨true,1700060⟩,⟨true,1687967⟩⟩, ⟨⟨false,184465⟩,⟨false,186142⟩⟩,
        ⟨⟨true,20623⟩,⟨true,20207⟩⟩, ⟨⟨false,2138⟩,⟨false,2408⟩⟩, ⟨⟨true,400⟩,⟨true,144⟩⟩], [
        ⟨⟨false,13512855834002⟩,⟨false,13526896208264⟩⟩,
        ⟨⟨true,1299056977794⟩,⟨true,1296540629474⟩⟩,
        ⟨⟨false,128966468810⟩,⟨false,129328748014⟩⟩,
        ⟨⟨true,13230544306⟩,⟨true,13182300819⟩⟩, ⟨⟨false,1375579470⟩,⟨false,1381774231⟩⟩,
        ⟨⟨true,146629238⟩,⟨true,145849296⟩⟩, ⟨⟨false,15659088⟩,⟨false,15756245⟩⟩,
        ⟨⟨true,1710329⟩,⟨true,1698169⟩⟩, ⟨⟨false,185597⟩,⟨false,187274⟩⟩,
        ⟨⟨true,20749⟩,⟨true,20330⟩⟩, ⟨⟨false,2150⟩,⟨false,2426⟩⟩, ⟨⟨true,401⟩,⟨true,144⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14016843699125⟩,⟨false,14031118733396⟩⟩, [
        ⟨⟨false,13952034785813⟩,⟨false,13966336004706⟩⟩,
        ⟨⟨true,1312297530053⟩,⟨true,1309741029036⟩⟩,
        ⟨⟨false,129065829240⟩,⟨false,129430296657⟩⟩,
        ⟨⟨true,13189333490⟩,⟨true,13141069266⟩⟩, ⟨⟨false,1369043669⟩,⟨false,1375224042⟩⟩,
        ⟨⟨true,145831084⟩,⟨true,145053972⟩⟩, ⟨⟨false,15568533⟩,⟨false,15665305⟩⟩,
        ⟨⟨true,1700176⟩,⟨true,1688032⟩⟩, ⟨⟨false,184449⟩,⟨false,186174⟩⟩,
        ⟨⟨true,20655⟩,⟨true,20191⟩⟩, ⟨⟨false,2122⟩,⟨false,2440⟩⟩, ⟨⟨true,432⟩,⟨true,128⟩⟩], [
        ⟨⟨false,14016843699125⟩,⟨false,14031118733396⟩⟩,
        ⟨⟨true,1318900008036⟩,⟨true,1316340164550⟩⟩,
        ⟨⟨false,129753373472⟩,⟨false,130118795428⟩⟩,
        ⟨⟨true,13262349004⟩,⟨true,13213920281⟩⟩, ⟨⟨false,1376863102⟩,⟨false,1383067894⟩⟩,
        ⟨⟨true,146682380⟩,⟨true,145901889⟩⟩, ⟨⟨false,15661240⟩,⟨false,15758468⟩⟩,
        ⟨⟨true,1710445⟩,⟨true,1698234⟩⟩, ⟨⟨false,185581⟩,⟨false,187306⟩⟩,
        ⟨⟨true,20781⟩,⟨true,20314⟩⟩, ⟨⟨false,2134⟩,⟨false,2458⟩⟩, ⟨⟨true,433⟩,⟨true,128⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14319908646178⟩,⟨false,14334279907285⟩⟩, [
        ⟨⟨false,14255006273182⟩,⟨false,14269404068704⟩⟩,
        ⟨⟨true,1319714317382⟩,⟨true,1317136039003⟩⟩,
        ⟨⟨false,129251838102⟩,⟨false,129617363285⟩⟩,
        ⟨⟨true,13194179377⟩,⟨true,13145874056⟩⟩, ⟨⟨false,1369170646⟩,⟨false,1375352515⟩⟩,
        ⟨⟨true,145834573⟩,⟨true,145057376⟩⟩, ⟨⟨false,15568604⟩,⟨false,15665425⟩⟩,
        ⟨⟨true,1700208⟩,⟨true,1688016⟩⟩, ⟨⟨false,184433⟩,⟨false,186206⟩⟩,
        ⟨⟨true,20687⟩,⟨true,20175⟩⟩, ⟨⟨false,2106⟩,⟨false,2472⟩⟩, ⟨⟨true,464⟩,⟨true,112⟩⟩], [
        ⟨⟨false,14319908646178⟩,⟨false,14334279907285⟩⟩,
        ⟨⟨true,1326319207558⟩,⟨true,1323737588493⟩⟩,
        ⟨⟨false,129939446132⟩,⟨false,130305926004⟩⟩,
        ⟨⟨true,13267196619⟩,⟨true,13218726793⟩⟩, ⟨⟨false,1376990125⟩,⟨false,1383196414⟩⟩,
        ⟨⟨true,146685870⟩,⟨true,145905296⟩⟩, ⟨⟨false,15661311⟩,⟨false,15758588⟩⟩,
        ⟨⟨true,1710477⟩,⟨true,1698218⟩⟩, ⟨⟨false,185565⟩,⟨false,187338⟩⟩,
        ⟨⟨true,20813⟩,⟨true,20298⟩⟩, ⟨⟨false,2118⟩,⟨false,2490⟩⟩, ⟨⟨true,465⟩,⟨true,112⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14500527821252⟩,⟨false,14514929695957⟩⟩, [
        ⟨⟨false,14435615632661⟩,⟨false,14450044113630⟩⟩,
        ⟨⟨true,1321431718893⟩,⟨true,1318842286171⟩⟩,
        ⟨⟨false,129271277197⟩,⟨false,129637041301⟩⟩,
        ⟨⟨true,13194427562⟩,⟨true,13146117763⟩⟩, ⟨⟨false,1369173856⟩,⟨false,1375355842⟩⟩,
        ⟨⟨true,145834646⟩,⟨true,145057401⟩⟩, ⟨⟨false,15568588⟩,⟨false,15665457⟩⟩,
        ⟨⟨true,1700240⟩,⟨true,1688000⟩⟩, ⟨⟨false,184417⟩,⟨false,186238⟩⟩,
        ⟨⟨true,20719⟩,⟨true,20159⟩⟩, ⟨⟨false,2090⟩,⟨false,2504⟩⟩, ⟨⟨true,496⟩,⟨true,96⟩⟩], [
        ⟨⟨false,14500527821252⟩,⟨false,14514929695957⟩⟩,
        ⟨⟨true,1328036732039⟩,⟨true,1325443958644⟩⟩,
        ⟨⟨false,129958886855⟩,⟨false,130325605657⟩⟩,
        ⟨⟨true,13267444829⟩,⟨true,13218970522⟩⟩, ⟨⟨false,1376993335⟩,⟨false,1383199741⟩⟩,
        ⟨⟨true,146685943⟩,⟨true,145905321⟩⟩, ⟨⟨false,15661295⟩,⟨false,15758620⟩⟩,
        ⟨⟨true,1710509⟩,⟨true,1698202⟩⟩, ⟨⟨false,185549⟩,⟨false,187370⟩⟩,
        ⟨⟨true,20845⟩,⟨true,20282⟩⟩, ⟨⟨false,2102⟩,⟨false,2522⟩⟩, ⟨⟨true,497⟩,⟨true,96⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14607205713967⟩,⟨false,14621624669890⟩⟩, [
        ⟨⟨false,14542290860666⟩,⟨false,14556736451713⟩⟩,
        ⟨⟨true,1320840712845⟩,⟨true,1318244898442⟩⟩,
        ⟨⟨false,129276538147⟩,⟨false,129642381229⟩⟩,
        ⟨⟨true,13194374835⟩,⟨true,13146063876⟩⟩, ⟨⟨false,1369174405⟩,⟨false,1375356451⟩⟩,
        ⟨⟨true,145834659⟩,⟨true,145057366⟩⟩, ⟨⟨false,15568572⟩,⟨false,15665489⟩⟩,
        ⟨⟨true,1700257⟩,⟨true,1687969⟩⟩, ⟨⟨false,184401⟩,⟨false,186270⟩⟩,
        ⟨⟨true,20736⟩,⟨true,20128⟩⟩, ⟨⟨false,2074⟩,⟨false,2536⟩⟩, ⟨⟨true,513⟩,⟨true,65⟩⟩], [
        ⟨⟨false,14607205713967⟩,⟨false,14621624669890⟩⟩,
        ⟨⟨true,1327445699211⟩,⟨true,1324846544382⟩⟩,
        ⟨⟨false,129964148095⟩,⟨false,130330945874⟩⟩,
        ⟨⟨true,13267392099⟩,⟨true,13218916631⟩⟩, ⟨⟨false,1376993884⟩,⟨false,1383200350⟩⟩,
        ⟨⟨true,146685956⟩,⟨true,145905286⟩⟩, ⟨⟨false,15661279⟩,⟨false,15758652⟩⟩,
        ⟨⟨true,1710526⟩,⟨true,1698171⟩⟩, ⟨⟨false,185533⟩,⟨false,187402⟩⟩,
        ⟨⟨true,20862⟩,⟨true,20251⟩⟩, ⟨⟨false,2086⟩,⟨false,2554⟩⟩, ⟨⟨true,514⟩,⟨true,65⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14669645449858⟩,⟨false,14684084307427⟩⟩, [
        ⟨⟨false,14604716592553⟩,⟨false,14619182159092⟩⟩,
        ⟨⟨true,1319550383237⟩,⟨true,1316950390809⟩⟩,
        ⟨⟨false,129304387861⟩,⟨false,129670392559⟩⟩,
        ⟨⟨true,13193749644⟩,⟨true,13145433307⟩⟩, ⟨⟨false,1369188918⟩,⟨false,1375371164⟩⟩,
        ⟨⟨true,145834336⟩,⟨true,145056992⟩⟩, ⟨⟨false,15568559⟩,⟨false,15665524⟩⟩,
        ⟨⟨true,1700273⟩,⟨true,1687937⟩⟩, ⟨⟨false,184385⟩,⟨false,186302⟩⟩,
        ⟨⟨true,20752⟩,⟨true,20096⟩⟩, ⟨⟨false,2058⟩,⟨false,2568⟩⟩, ⟨⟨true,529⟩,⟨true,33⟩⟩], [
        ⟨⟨false,14669645449858⟩,⟨false,14684084307427⟩⟩,
        ⟨⟨true,1326155055188⟩,⟨true,1323551723204⟩⟩,
        ⟨⟨false,129992005116⟩,⟨false,130358964510⟩⟩,
        ⟨⟨true,13266766735⟩,⟨true,13218285885⟩⟩, ⟨⟨false,1377008399⟩,⟨false,1383215067⟩⟩,
        ⟨⟨true,146685633⟩,⟨true,145904912⟩⟩, ⟨⟨false,15661266⟩,⟨false,15758687⟩⟩,
        ⟨⟨true,1710542⟩,⟨true,1698139⟩⟩, ⟨⟨false,185517⟩,⟨false,187434⟩⟩,
        ⟨⟨true,20878⟩,⟨true,20219⟩⟩, ⟨⟨false,2070⟩,⟨false,2586⟩⟩, ⟨⟨true,530⟩,⟨true,33⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14705866348307⟩,⟨false,14720322662460⟩⟩, [
        ⟨⟨false,14640913752435⟩,⟨false,14655396849989⟩⟩,
        ⟨⟨true,1318251545676⟩,⟨true,1315648700139⟩⟩,
        ⟨⟨false,129351680856⟩,⟨false,129717872199⟩⟩,
        ⟨⟨true,13192002610⟩,⟨true,13143676498⟩⟩, ⟨⟨false,1369254333⟩,⟨false,1375437093⟩⟩,
        ⟨⟨true,145831875⟩,⟨true,145054462⟩⟩, ⟨⟨false,15568630⟩,⟨false,15665645⟩⟩,
        ⟨⟨true,1700289⟩,⟨true,1687905⟩⟩, ⟨⟨false,184369⟩,⟨false,186334⟩⟩,
        ⟨⟨true,20768⟩,⟨true,20064⟩⟩, ⟨⟨false,2042⟩,⟨false,2600⟩⟩, ⟨⟨true,545⟩,⟨true,1⟩⟩], [
        ⟨⟨false,14705866348307⟩,⟨false,14720322662460⟩⟩,
        ⟨⟨true,1324855340784⟩,⟨true,1322249156841⟩⟩,
        ⟨⟨false,130039330956⟩,⟨false,130406476998⟩⟩,
        ⟨⟨true,13265018454⟩,⟨true,13216527829⟩⟩, ⟨⟨false,1377073861⟩,⟨false,1383281047⟩⟩,
        ⟨⟨true,146683171⟩,⟨true,145902381⟩⟩, ⟨⟨false,15661337⟩,⟨false,15758809⟩⟩,
        ⟨⟨true,1710558⟩,⟨true,1698107⟩⟩, ⟨⟨false,185501⟩,⟨false,187466⟩⟩,
        ⟨⟨true,20894⟩,⟨true,20187⟩⟩, ⟨⟨false,2054⟩,⟨false,2618⟩⟩, ⟨⟨true,546⟩,⟨true,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14726690576315⟩,⟨false,14741160421332⟩⟩, [
        ⟨⟨false,14661710456593⟩,⟨false,14676207142417⟩⟩,
        ⟨⟨true,1317187233351⟩,⟨true,1314582395153⟩⟩,
        ⟨⟨false,129406545568⟩,⟨false,129772913403⟩⟩,
        ⟨⟨true,13189153633⟩,⟨true,13140814678⟩⟩, ⟨⟨false,1369403321⟩,⟨false,1375586977⟩⟩,
        ⟨⟨true,145824051⟩,⟨true,145046536⟩⟩, ⟨⟨false,15569021⟩,⟨false,15666090⟩⟩,
        ⟨⟨true,1700291⟩,⟨true,1687859⟩⟩, ⟨⟨false,184353⟩,⟨false,186366⟩⟩,
        ⟨⟨true,20784⟩,⟨true,20032⟩⟩, ⟨⟨false,2026⟩,⟨false,2632⟩⟩, ⟨⟨true,561⟩,⟨false,31⟩⟩], [
        ⟨⟨false,14726690576315⟩,⟨false,14741160421332⟩⟩,
        ⟨⟨true,1323789599271⟩,⟨true,1321181423681⟩⟩,
        ⟨⟨false,130094270418⟩,⟨false,130461592993⟩⟩,
        ⟨⟨true,13262165540⟩,⟨true,13213662067⟩⟩, ⟨⟨false,1377223058⟩,⟨false,1383431140⟩⟩,
        ⟨⟨true,146675334⟩,⟨true,145894444⟩⟩, ⟨⟨false,15661731⟩,⟨false,15759254⟩⟩,
        ⟨⟨true,1710560⟩,⟨true,1698061⟩⟩, ⟨⟨false,185485⟩,⟨false,187498⟩⟩,
        ⟨⟨true,20910⟩,⟨true,20155⟩⟩, ⟨⟨false,2038⟩,⟨false,2650⟩⟩, ⟨⟨true,562⟩,⟨false,31⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14738556187993⟩,⟨false,14753035788765⟩⟩, [
        ⟨⟨false,14673549649021⟩,⟨false,14688056128060⟩⟩,
        ⟨⟨true,1316399310158⟩,⟨true,1313793048768⟩⟩,
        ⟨⟨false,129459210928⟩,⟨false,129825730619⟩⟩,
        ⟨⟨true,13185618011⟩,⟨true,13137265037⟩⟩, ⟨⟨false,1369641705⟩,⟨false,1375826585⟩⟩,
        ⟨⟨true,145807930⟩,⟨true,145030270⟩⟩, ⟨⟨false,15570094⟩,⟨false,15667219⟩⟩,
        ⟨⟨true,1700239⟩,⟨true,1687759⟩⟩, ⟨⟨false,184337⟩,⟨false,186398⟩⟩,
        ⟨⟨true,20800⟩,⟨true,20000⟩⟩, ⟨⟨false,2010⟩,⟨false,2664⟩⟩, ⟨⟨true,577⟩,⟨false,63⟩⟩], [
        ⟨⟨false,14738556187993⟩,⟨false,14753035788765⟩⟩,
        ⟨⟨true,1322999902407⟩,⟨true,1320390304288⟩⟩,
        ⟨⟨false,130147055366⟩,⟨false,130514529893⟩⟩,
        ⟨⟨true,13258621818⟩,⟨true,13210104311⟩⟩, ⟨⟨false,1377461993⟩,⟨false,1383671302⟩⟩,
        ⟨⟨true,146659175⟩,⟨true,145878142⟩⟩, ⟨⟨false,15662808⟩,⟨false,15760385⟩⟩,
        ⟨⟨true,1710508⟩,⟨true,1697961⟩⟩, ⟨⟨false,185469⟩,⟨false,187530⟩⟩,
        ⟨⟨true,20926⟩,⟨true,20123⟩⟩, ⟨⟨false,2022⟩,⟨false,2682⟩⟩, ⟨⟨true,578⟩,⟨false,63⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14745256929733⟩,⟨false,14759743226005⟩⟩, [
        ⟨⟨false,14680227790064⟩,⟨false,14694740985479⟩⟩,
        ⟨⟨true,1315851653499⟩,⟨true,1313244380598⟩⟩,
        ⟨⟨false,129504252775⟩,⟨false,129870895676⟩⟩,
        ⟨⟨true,13181902825⟩,⟨true,13133536193⟩⟩, ⟨⟨false,1369949029⟩,⟨false,1376135347⟩⟩,
        ⟨⟨true,145782456⟩,⟨true,145004610⟩⟩, ⟨⟨false,15572191⟩,⟨false,15669379⟩⟩,
        ⟨⟨true,1700086⟩,⟨true,1687558⟩⟩, ⟨⟨false,184327⟩,⟨false,186436⟩⟩,
        ⟨⟨true,20816⟩,⟨true,19968⟩⟩, ⟨⟨false,1994⟩,⟨false,2696⟩⟩, ⟨⟨true,593⟩,⟨false,95⟩⟩], [
        ⟨⟨false,14745256929733⟩,⟨false,14759743226005⟩⟩,
        ⟨⟨true,1322450381505⟩,⟨true,1319839771952⟩⟩,
        ⟨⟨false,130192251431⟩,⟨false,130559849310⟩⟩,
        ⟨⟨true,13254893837⟩,⟨true,13206362647⟩⟩, ⟨⟨false,1377770383⟩,⟨false,1383981130⟩⟩,
        ⟨⟨true,146633612⟩,⟨true,145852390⟩⟩, ⟨⟨false,15664913⟩,⟨false,15762551⟩⟩,
        ⟨⟨true,1710355⟩,⟨true,1697758⟩⟩, ⟨⟨false,185459⟩,⟨false,187568⟩⟩,
        ⟨⟨true,20942⟩,⟨true,20091⟩⟩, ⟨⟨false,2006⟩,⟨false,2714⟩⟩, ⟨⟨true,594⟩,⟨false,95⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14749007239609⟩,⟨false,14763497964474⟩⟩, [
        ⟨⟨false,14683960235260⟩,⟨false,14698477868693⟩⟩,
        ⟨⟨true,1315487582316⟩,⟨true,1312879603647⟩⟩,
        ⟨⟨false,129539838750⟩,⟨false,129906577933⟩⟩,
        ⟨⟨true,13178417340⟩,⟨true,13130038369⟩⟩, ⟨⟨false,1370291117⟩,⟨false,1376478956⟩⟩,
        ⟨⟨true,145748830⟩,⟨true,144970766⟩⟩, ⟨⟨false,15575484⟩,⟨false,15672739⟩⟩,
        ⟨⟨true,1699782⟩,⟨true,1687205⟩⟩, ⟨⟨false,184335⟩,⟨false,186492⟩⟩,
        ⟨⟨true,20832⟩,⟨true,19936⟩⟩, ⟨⟨false,1978⟩,⟨false,2728⟩⟩, ⟨⟨true,609⟩,⟨false,127⟩⟩], [
        ⟨⟨false,14749007239609⟩,⟨false,14763497964474⟩⟩,
        ⟨⟨true,1322084560497⟩,⟨true,1319473244728⟩⟩,
        ⟨⟨false,130228009156⟩,⟨false,130595703500⟩⟩,
        ⟨⟨true,13251391462⟩,⟨true,13202847898⟩⟩, ⟨⟨false,1378114135⟩,⟨false,1384326409⟩⟩,
        ⟨⟨true,146599822⟩,⟨true,145818380⟩⟩, ⟨⟨false,15668222⟩,⟨false,15765928⟩⟩,
        ⟨⟨true,1710050⟩,⟨true,1697403⟩⟩, ⟨⟨false,185467⟩,⟨false,187624⟩⟩,
        ⟨⟨true,20958⟩,⟨true,20059⟩⟩, ⟨⟨false,1990⟩,⟨false,2746⟩⟩, ⟨⟨true,610⟩,⟨false,127⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14751087525159⟩,⟨false,14765581094018⟩⟩, [
        ⟨⟨false,14686027204732⟩,⟨false,14700547684640⟩⟩,
        ⟨⟨true,1315253692178⟩,⟨true,1312645231465⟩⟩,
        ⟨⟨false,129566346014⟩,⟨false,129933158309⟩⟩,
        ⟨⟨true,13175408568⟩,⟨true,13127019076⟩⟩, ⟨⟨false,1370633153⟩,⟨false,1376822478⟩⟩,
        ⟨⟨true,145709905⟩,⟨true,144931602⟩⟩, ⟨⟨false,15579903⟩,⟨false,15677228⟩⟩,
        ⟨⟨true,1699298⟩,⟨true,1686670⟩⟩, ⟨⟨false,184370⟩,⟨false,186575⟩⟩,
        ⟨⟨true,20848⟩,⟨true,19904⟩⟩, ⟨⟨false,1962⟩,⟨false,2760⟩⟩, ⟨⟨true,625⟩,⟨false,159⟩⟩], [
        ⟨⟨false,14751087525159⟩,⟨false,14765581094018⟩⟩,
        ⟨⟨true,1321849158842⟩,⟨true,1319237360245⟩⟩,
        ⟨⟨false,130254688258⟩,⟨false,130622455928⟩⟩,
        ⟨⟨true,13248363124⟩,⟨true,13199808999⟩⟩, ⟨⟨false,1378458404⟩,⟨false,1384672167⟩⟩,
        ⟨⟨true,146560642⟩,⟨true,145778962⟩⟩, ⟨⟨false,15672670⟩,⟨false,15770447⟩⟩,
        ⟨⟨true,1709563⟩,⟨true,1696865⟩⟩, ⟨⟨false,185502⟩,⟨false,187707⟩⟩,
        ⟨⟨true,20974⟩,⟨true,20027⟩⟩, ⟨⟨false,1974⟩,⟨false,2778⟩⟩, ⟨⟨true,626⟩,⟨false,159⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,598841154414⟩,⟨true,589024086309⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,598841154414⟩,⟨true,589024086309⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z25B1
