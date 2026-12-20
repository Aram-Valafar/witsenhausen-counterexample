import Discharge.CalEarly.P3Z78D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z78B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z78D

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

private def midA : Iv := ⟨⟨false,22652265469850⟩,⟨false,22654303772251⟩⟩
private def halfA : Iv := ⟨⟨false,4014081167666⟩,⟨false,4014144406943⟩⟩
private def midB : Iv := ⟨⟨false,30719200932966⟩,⟨false,30720251703805⟩⟩
private def halfB : Iv := ⟨⟨false,4051803524611⟩,⟨false,4052854295450⟩⟩
private def midDiff : Iv := ⟨⟨true,8066935463119⟩,⟨true,8065947931553⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139860821944⟩,⟨true,4139805248460⟩⟩,
    ⟨⟨false,132033163136⟩,⟨false,132034087501⟩⟩, ⟨⟨false,1178293279⟩,⟨false,1178384131⟩⟩,
    ⟨⟨true,13615143⟩,⟨true,13615015⟩⟩, ⟨⟨true,1046430⟩,⟨true,1046338⟩⟩,
    ⟨⟨false,10906⟩,⟨false,10910⟩⟩, ⟨⟨false,1359⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139806727843⟩,⟨false,4139859378416⟩⟩,
    ⟨⟨false,128652101538⟩,⟨false,128688108451⟩⟩, ⟨⟨false,1397281952⟩,⟨false,1397951622⟩⟩,
    ⟨⟨true,11356954⟩,⟨true,11344374⟩⟩, ⟨⟨true,1199703⟩,⟨true,1198438⟩⟩,
    ⟨⟨false,4285⟩,⟨false,4308⟩⟩, ⟨⟨false,1754⟩,⟨false,1763⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1831936217760⟩,⟨false,1832538916266⟩⟩, [
        ⟨⟨false,1820439250650⟩,⟨false,1821047946093⟩⟩,
        ⟨⟨true,204204530087⟩,⟨true,204037207467⟩⟩,
        ⟨⟨false,22900222469⟩,⟨false,22930357082⟩⟩, ⟨⟨true,2578414962⟩,⟨true,2573725563⟩⟩,
        ⟨⟨false,289648377⟩,⟨false,290325746⟩⟩, ⟨⟨true,32734257⟩,⟨true,32640697⟩⟩,
        ⟨⟨false,3683141⟩,⟨false,3695707⟩⟩, ⟨⟨true,417805⟩,⟨true,416127⟩⟩,
        ⟨⟨false,47063⟩,⟨false,47309⟩⟩, ⟨⟨true,5384⟩,⟨true,5309⟩⟩,
        ⟨⟨false,578⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1831936217760⟩,⟨false,1832538916266⟩⟩,
        ⟨⟨true,205496649622⟩,⟨true,205329346559⟩⟩,
        ⟨⟨false,23045641626⟩,⟨false,23075849153⟩⟩, ⟨⟨true,2594819344⟩,⟨true,2590113104⟩⟩,
        ⟨⟨false,291497551⟩,⟨false,292177815⟩⟩, ⟨⟨true,32943631⟩,⟨true,32849628⟩⟩,
        ⟨⟨false,3706776⟩,⟨false,3719409⟩⟩, ⟨⟨true,420493⟩,⟨true,418802⟩⟩,
        ⟨⟨false,47365⟩,⟨false,47613⟩⟩, ⟨⟨true,5417⟩,⟨true,5342⟩⟩,
        ⟨⟨false,584⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3165472525601⟩,⟨false,3166463268000⟩⟩, [
        ⟨⟨false,3147625964943⟩,⟨false,3148627020286⟩⟩,
        ⟨⟨true,333795986491⟩,⟨true,333518198271⟩⟩,
        ⟨⟨false,35555608228⟩,⟨false,35603763095⟩⟩, ⟨⟨true,3820076161⟩,⟨true,3812898353⟩⟩,
        ⟨⟨false,411201339⟩,⟨false,412195483⟩⟩, ⟨⟨true,44717127⟩,⟨true,44585104⟩⟩,
        ⟨⟨false,4858881⟩,⟨false,4876000⟩⟩, ⟨⟨true,534275⟩,⟨true,532042⟩⟩,
        ⟨⟨false,58494⟩,⟨false,58840⟩⟩, ⟨⟨true,6547⟩,⟨true,6418⟩⟩,
        ⟨⟨false,667⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3165472525601⟩,⟨false,3166463268000⟩⟩,
        ⟨⟨true,335709782727⟩,⟨true,335432072900⟩⟩,
        ⟨⟨false,35762015152⟩,⟨false,35810273649⟩⟩, ⟨⟨true,3842480245⟩,⟨true,3835278917⟩⟩,
        ⟨⟨false,413640446⟩,⟨false,414638512⟩⟩, ⟨⟨true,44984807⟩,⟨true,44852206⟩⟩,
        ⟨⟨false,4888264⟩,⟨false,4905465⟩⟩, ⟨⟨true,537535⟩,⟨true,535286⟩⟩,
        ⟨⟨false,58852⟩,⟨false,59200⟩⟩, ⟨⟨true,6585⟩,⟨true,6455⟩⟩,
        ⟨⟨false,673⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4128157125849⟩,⟨false,4129391455291⟩⟩, [
        ⟨⟨false,4106990127769⟩,⟨false,4108237691712⟩⟩,
        ⟨⟨true,413466779222⟩,⟨true,413116385627⟩⟩,
        ⟨⟨false,42176743487⟩,⟨false,42235395171⟩⟩, ⟨⟨true,4373482233⟩,⟨true,4365047304⟩⟩,
        ⟨⟨false,457360332⟩,⟨false,458492361⟩⟩, ⟨⟨true,48599744⟩,⟨true,48453315⟩⟩,
        ⟨⟨false,5183801⟩,⟨false,5202405⟩⟩, ⟨⟨true,561793⟩,⟨true,559386⟩⟩,
        ⟨⟨false,60780⟩,⟨false,61185⟩⟩, ⟨⟨true,6768⟩,⟨true,6589⟩⟩,
        ⟨⟨false,659⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4128157125849⟩,⟨false,4129391455291⟩⟩,
        ⟨⟨true,415657423264⟩,⟨true,415307159674⟩⟩,
        ⟨⟨false,42406299041⟩,⟨false,42465066501⟩⟩, ⟨⟨true,4397828667⟩,⟨true,4389367791⟩⟩,
        ⟨⟨false,459962398⟩,⟨false,461098675⟩⟩, ⟨⟨true,48881181⟩,⟨true,48734140⟩⟩,
        ⟨⟨false,5214341⟩,⟨false,5233033⟩⟩, ⟨⟨true,565149⟩,⟨true,562726⟩⟩,
        ⟨⟨false,61145⟩,⟨false,61554⟩⟩, ⟨⟨true,6806⟩,⟨true,6627⟩⟩,
        ⟨⟨false,665⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4817361282702⟩,⟨false,4818743871159⟩⟩, [
        ⟨⟨false,4794579647348⟩,⟨false,4795977325962⟩⟩,
        ⟨⟨true,460483188423⟩,⟨true,460085152688⟩⟩,
        ⟨⟨false,45397368355⟩,⟨false,45461933321⟩⟩, ⟨⟨true,4595739121⟩,⟨true,4586709280⟩⟩,
        ⟨⟨false,472672073⟩,⟨false,473858611⟩⟩, ⟨⟨true,49665939⟩,⟨true,49514750⟩⟩,
        ⟨⟨false,5257621⟩,⟨false,5276656⟩⟩, ⟨⟨true,567000⟩,⟨true,564517⟩⟩,
        ⟨⟨false,61118⟩,⟨false,61574⟩⟩, ⟨⟨true,6817⟩,⟨true,6590⟩⟩,
        ⟨⟨false,643⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4817361282702⟩,⟨false,4818743871159⟩⟩,
        ⟨⟨true,462784928700⟩,⟨true,462387055951⟩⟩,
        ⟨⟨false,45634600427⟩,⟨false,45699285631⟩⟩, ⟨⟨true,4620618503⟩,⟨true,4611561926⟩⟩,
        ⟨⟨false,475311157⟩,⟨false,476502031⟩⟩, ⟨⟨true,49949970⟩,⟨true,49798156⟩⟩,
        ⟨⟨false,5288340⟩,⟨false,5307465⟩⟩, ⟨⟨true,570369⟩,⟨true,567870⟩⟩,
        ⟨⟨false,61483⟩,⟨false,61943⟩⟩, ⟨⟨true,6855⟩,⟨true,6628⟩⟩,
        ⟨⟨false,649⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5306685189640⟩,⟨false,5308154511036⟩⟩, [
        ⟨⟨false,5283195956454⟩,⟨false,5284681458595⟩⟩,
        ⟨⟨true,486694338710⟩,⟨true,486265022313⟩⟩,
        ⟨⟨false,46808839054⟩,⟨false,46876578879⟩⟩, ⟨⟨true,4672555641⟩,⟨true,4663269797⟩⟩,
        ⟨⟨false,476849157⟩,⟨false,478054428⟩⟩, ⟨⟨true,49896431⟩,⟨true,49743914⟩⟩,
        ⟨⟨false,5270245⟩,⟨false,5289400⟩⟩, ⟨⟨true,567730⟩,⟨true,565193⟩⟩,
        ⟨⟨false,61133⟩,⟨false,61637⟩⟩, ⟨⟨true,6849⟩,⟨true,6574⟩⟩,
        ⟨⟨false,627⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5306685189640⟩,⟨false,5308154511036⟩⟩,
        ⟨⟨true,489034443601⟩,⟨true,488605306887⟩⟩,
        ⟨⟨false,47048165193⟩,⟨false,47116026740⟩⟩, ⟨⟨true,4697550134⟩,⟨true,4688237334⟩⟩,
        ⟨⟨false,479494580⟩,⟨false,480704208⟩⟩, ⟨⟨true,50180815⟩,⟨true,50027670⟩⟩,
        ⟨⟨false,5300984⟩,⟨false,5320228⟩⟩, ⟨⟨true,571099⟩,⟨true,568548⟩⟩,
        ⟨⟨false,61498⟩,⟨false,62006⟩⟩, ⟨⟨true,6887⟩,⟨true,6612⟩⟩,
        ⟨⟨false,633⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5651217267424⟩,⟨false,5652734627601⟩⟩, [
        ⟨⟨false,5627465247644⟩,⟨false,5628999363079⟩⟩,
        ⟨⟨true,500066063726⟩,⟨true,499616134737⟩⟩,
        ⟨⟨false,47332839086⟩,⟨false,47402157650⟩⟩, ⟨⟨true,4693451379⟩,⟨true,4684070898⟩⟩,
        ⟨⟨false,477683751⟩,⟨false,478894188⟩⟩, ⟨⟨true,49930533⟩,⟨true,49777720⟩⟩,
        ⟨⟨false,5271606⟩,⟨false,5290819⟩⟩, ⟨⟨true,567812⟩,⟨true,565225⟩⟩,
        ⟨⟨false,61117⟩,⟨false,61669⟩⟩, ⟨⟨true,6881⟩,⟨true,6558⟩⟩,
        ⟨⟨false,611⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5651217267424⟩,⟨false,5652734627601⟩⟩,
        ⟨⟨true,502416593853⟩,⟨true,501966850950⟩⟩,
        ⟨⟨false,47572583773⟩,⟨false,47642024485⟩⟩, ⟨⟨true,4718462880⟩,⟨true,4709055396⟩⟩,
        ⟨⟨false,480329868⟩,⟨false,481544665⟩⟩, ⟨⟨true,50214947⟩,⟨true,50061505⟩⟩,
        ⟨⟨false,5302345⟩,⟨false,5321648⟩⟩, ⟨⟨true,571181⟩,⟨true,568580⟩⟩,
        ⟨⟨false,61482⟩,⟨false,62038⟩⟩, ⟨⟨true,6919⟩,⟨true,6596⟩⟩,
        ⟨⟨false,617⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5891790649290⟩,⟨false,5893332466237⟩⟩, [
        ⟨⟨false,5867967359556⟩,⟨false,5869526180395⟩⟩,
        ⟨⟨true,505831100833⟩,⟨true,505367497326⟩⟩,
        ⟨⟨false,47474768256⟩,⟨false,47544764001⟩⟩, ⟨⟨true,4697079297⟩,⟨true,4687672552⟩⟩,
        ⟨⟨false,477777367⟩,⟨false,478988769⟩⟩, ⟨⟨true,49933069⟩,⟨true,49780183⟩⟩,
        ⟨⟨false,5271649⟩,⟨false,5290910⟩⟩, ⟨⟨true,567844⟩,⟨true,565209⟩⟩,
        ⟨⟨false,61101⟩,⟨false,61701⟩⟩, ⟨⟨true,6913⟩,⟨true,6542⟩⟩,
        ⟨⟨false,595⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5891790649290⟩,⟨false,5893332466237⟩⟩,
        ⟨⟨true,508183437926⟩,⟨true,507720021970⟩⟩,
        ⟨⟨false,47714559958⟩,⟨false,47784677937⟩⟩, ⟨⟨true,4722092048⟩,⟨true,4712658299⟩⟩,
        ⟨⟨false,480423517⟩,⟨false,481639280⟩⟩, ⟨⟨true,50217485⟩,⟨true,50063970⟩⟩,
        ⟨⟨false,5302388⟩,⟨false,5321739⟩⟩, ⟨⟨true,571213⟩,⟨true,568564⟩⟩,
        ⟨⟨false,61466⟩,⟨false,62070⟩⟩, ⟨⟨true,6951⟩,⟨true,6580⟩⟩,
        ⟨⟨false,601⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6058381123368⟩,⟨false,6059933591396⟩⟩, [
        ⟨⟨false,6034549507365⟩,⟨false,6036119037907⟩⟩,
        ⟨⟨true,507335998874⟩,⟨true,506863236877⟩⟩,
        ⟨⟨false,47491266748⟩,⟨false,47561452058⟩⟩, ⟨⟨true,4697284240⟩,⟨true,4687874019⟩⟩,
        ⟨⟨false,477779957⟩,⟨false,478991457⟩⟩, ⟨⟨true,49933132⟩,⟨true,49780197⟩⟩,
        ⟨⟨false,5271633⟩,⟨false,5290942⟩⟩, ⟨⟨true,567876⟩,⟨true,565193⟩⟩,
        ⟨⟨false,61085⟩,⟨false,61733⟩⟩, ⟨⟨true,6945⟩,⟨true,6526⟩⟩,
        ⟨⟨false,579⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6058381123368⟩,⟨false,6059933591396⟩⟩,
        ⟨⟨true,509688437566⟩,⟨true,509215863131⟩⟩,
        ⟨⟨false,47731059763⟩,⟨false,47801367315⟩⟩, ⟨⟨true,4722297008⟩,⟨true,4712859785⟩⟩,
        ⟨⟨false,480426107⟩,⟨false,481641968⟩⟩, ⟨⟨true,50217548⟩,⟨true,50063984⟩⟩,
        ⟨⟨false,5302372⟩,⟨false,5321771⟩⟩, ⟨⟨true,571245⟩,⟨true,568548⟩⟩,
        ⟨⟨false,61450⟩,⟨false,62102⟩⟩, ⟨⟨true,6983⟩,⟨true,6564⟩⟩,
        ⟨⟨false,585⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6172781995033⟩,⟨false,6174341735145⟩⟩, [
        ⟨⟨false,6148947240374⟩,⟨false,6150524072649⟩⟩,
        ⟨⟨true,506653131782⟩,⟨true,506174152450⟩⟩,
        ⟨⟨false,47497472493⟩,⟨false,47567741335⟩⟩, ⟨⟨true,4697220581⟩,⟨true,4687809094⟩⟩,
        ⟨⟨false,477780639⟩,⟨false,478992198⟩⟩, ⟨⟨true,49933145⟩,⟨true,49780162⟩⟩,
        ⟨⟨false,5271617⟩,⟨false,5290974⟩⟩, ⟨⟨true,567893⟩,⟨true,565162⟩⟩,
        ⟨⟨false,61069⟩,⟨false,61765⟩⟩, ⟨⟨true,6962⟩,⟨true,6495⟩⟩,
        ⟨⟨false,563⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6172781995033⟩,⟨false,6174341735145⟩⟩,
        ⟨⟨true,509005538184⟩,⟨true,508526746703⟩⟩,
        ⟨⟨false,47737265857⟩,⟨false,47807656950⟩⟩, ⟨⟨true,4722233346⟩,⟨true,4712794857⟩⟩,
        ⟨⟨false,480426789⟩,⟨false,481642709⟩⟩, ⟨⟨true,50217561⟩,⟨true,50063949⟩⟩,
        ⟨⟨false,5302356⟩,⟨false,5321803⟩⟩, ⟨⟨true,571262⟩,⟨true,568517⟩⟩,
        ⟨⟨false,61434⟩,⟨false,62134⟩⟩, ⟨⟨true,7000⟩,⟨true,6533⟩⟩,
        ⟨⟨false,569⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6250690337897⟩,⟨false,6252258311640⟩⟩, [
        ⟨⟨false,6226837523928⟩,⟨false,6228422672048⟩⟩,
        ⟨⟨true,505014390629⟩,⟨true,504531127567⟩⟩,
        ⟨⟨false,47533418308⟩,⟨false,47603858650⟩⟩, ⟨⟨true,4696401936⟩,⟨true,4686984463⟩⟩,
        ⟨⟨false,477799895⟩,⟨false,479011670⟩⟩, ⟨⟨true,49932703⟩,⟨true,49779668⟩⟩,
        ⟨⟨false,5271607⟩,⟨false,5291012⟩⟩, ⟨⟨true,567909⟩,⟨true,565130⟩⟩,
        ⟨⟨false,61053⟩,⟨false,61797⟩⟩, ⟨⟨true,6978⟩,⟨true,6463⟩⟩,
        ⟨⟨false,547⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6250690337897⟩,⟨false,6252258311640⟩⟩,
        ⟨⟨true,507366385609⟩,⟨true,506883311489⟩⟩,
        ⟨⟨false,47773221359⟩,⟨false,47843783944⟩⟩, ⟨⟨true,4721414466⟩,⟨true,4711969991⟩⟩,
        ⟨⟨false,480446051⟩,⟨false,481662186⟩⟩, ⟨⟨true,50217119⟩,⟨true,50063455⟩⟩,
        ⟨⟨false,5302346⟩,⟨false,5321841⟩⟩, ⟨⟨true,571278⟩,⟨true,568485⟩⟩,
        ⟨⟨false,61418⟩,⟨false,62166⟩⟩, ⟨⟨true,7016⟩,⟨true,6501⟩⟩,
        ⟨⟨false,553⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6303306991214⟩,⟨false,6304882758076⟩⟩, [
        ⟨⟨false,6279419161485⟩,⟨false,6281012198137⟩⟩,
        ⟨⟨true,503112237050⟩,⟨true,502625986403⟩⟩,
        ⟨⟨false,47603227252⟩,⟨false,47673872788⟩⟩, ⟨⟨true,4693803830⟩,⟨true,4684375152⟩⟩,
        ⟨⟨false,477897871⟩,⟨false,479110253⟩⟩, ⟨⟨true,49928982⟩,⟨true,49775874⟩⟩,
        ⟨⟨false,5271728⟩,⟨false,5291181⟩⟩, ⟨⟨true,567925⟩,⟨true,565098⟩⟩,
        ⟨⟨false,61037⟩,⟨false,61829⟩⟩, ⟨⟨true,6994⟩,⟨true,6431⟩⟩,
        ⟨⟨false,531⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6303306991214⟩,⟨false,6304882758076⟩⟩,
        ⟨⟨true,505462928834⟩,⟨true,504976868881⟩⟩,
        ⟨⟨false,47843079464⟩,⟨false,47913847234⟩⟩, ⟨⟨true,4718814482⟩,⟨true,4709358800⟩⟩,
        ⟨⟨false,480544099⟩,⟨false,481760841⟩⟩, ⟨⟨true,50213396⟩,⟨true,50059658⟩⟩,
        ⟨⟨false,5302467⟩,⟨false,5322010⟩⟩, ⟨⟨true,571294⟩,⟨true,568453⟩⟩,
        ⟨⟨false,61402⟩,⟨false,62198⟩⟩, ⟨⟨true,7032⟩,⟨true,6469⟩⟩,
        ⟨⟨false,537⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6338547899729⟩,⟨false,6340130392320⟩⟩, [
        ⟨⟨false,6314613158647⟩,⟨false,6316213009055⟩⟩,
        ⟨⟨true,501304074525⟩,⟨true,500815718249⟩⟩,
        ⟨⟨false,47696796334⟩,⟨false,47767644781⟩⟩, ⟨⟨true,4688926935⟩,⟨true,4679483063⟩⟩,
        ⟨⟨false,478153829⟩,⟨false,479367291⟩⟩, ⟨⟨true,49915478⟩,⟨true,49762256⟩⟩,
        ⟨⟨false,5272425⟩,⟨false,5291929⟩⟩, ⟨⟨true,567910⟩,⟨true,565035⟩⟩,
        ⟨⟨false,61021⟩,⟨false,61861⟩⟩, ⟨⟨true,7010⟩,⟨true,6399⟩⟩,
        ⟨⟨false,515⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6338547899729⟩,⟨false,6340130392320⟩⟩,
        ⟨⟨true,503652321355⟩,⟨true,503164157805⟩⟩,
        ⟨⟨false,47936776880⟩,⟨false,48007747571⟩⟩, ⟨⟨true,4713930806⟩,⟨true,4704459924⟩⟩,
        ⟨⟨false,480800417⟩,⟨false,482018242⟩⟩, ⟨⟨true,50199871⟩,⟨true,50046019⟩⟩,
        ⟨⟨false,5303164⟩,⟨false,5322758⟩⟩, ⟨⟨true,571279⟩,⟨true,568390⟩⟩,
        ⟨⟨false,61386⟩,⟨false,62230⟩⟩, ⟨⟨true,7048⟩,⟨true,6437⟩⟩,
        ⟨⟨false,521⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6361955429815⟩,⟨false,6363543397420⟩⟩, [
        ⟨⟨false,6337968459634⟩,⟨false,6339573857101⟩⟩,
        ⟨⟨true,499747590851⟩,⟨true,499257738700⟩⟩,
        ⟨⟨false,47800972773⟩,⟨false,47872003725⟩⟩, ⟨⟨true,4681924069⟩,⟨true,4672462625⟩⟩,
        ⟨⟨false,478626576⟩,⟨false,479841607⟩⟩, ⟨⟨true,49883450⟩,⟨true,49730054⟩⟩,
        ⟨⟨false,5274584⟩,⟨false,5294146⟩⟩, ⟨⟨true,567786⟩,⟨true,564860⟩⟩,
        ⟨⟨false,61007⟩,⟨false,61895⟩⟩, ⟨⟨true,7026⟩,⟨true,6367⟩⟩,
        ⟨⟨false,499⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6361955429815⟩,⟨false,6363543397420⟩⟩,
        ⟨⟨true,502092326871⟩,⟨true,501602669384⟩⟩,
        ⟨⟨false,48041190342⟩,⟨false,48112343571⟩⟩, ⟨⟨true,4706911868⟩,⟨true,4697423405⟩⟩,
        ⟨⟨false,481274257⟩,⟨false,482493654⟩⟩, ⟨⟨true,50167769⟩,⟨true,50013742⟩⟩,
        ⟨⟨false,5305328⟩,⟨false,5324979⟩⟩, ⟨⟨true,571153⟩,⟨true,568215⟩⟩,
        ⟨⟨false,61372⟩,⟨false,62264⟩⟩, ⟨⟨true,7064⟩,⟨true,6405⟩⟩,
        ⟨⟨false,505⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6377374163346⟩,⟨false,6378966405963⟩⟩, [
        ⟨⟨false,6353335260568⟩,⟨false,6354944987320⟩⟩,
        ⟨⟨true,498487909568⟩,⟨true,497996978961⟩⟩,
        ⟨⟨false,47904529127⟩,⟨false,47975715384⟩⟩, ⟨⟨true,4673386210⟩,⟨true,4663906590⟩⟩,
        ⟨⟨false,479332514⟩,⟨false,480549500⟩⟩, ⟨⟨true,49824936⟩,⟨true,49671299⟩⟩,
        ⟨⟨false,5279427⟩,⟨false,5299056⟩⟩, ⟨⟨true,567405⟩,⟨true,564427⟩⟩,
        ⟨⟨false,61017⟩,⟨false,61953⟩⟩, ⟨⟨true,7042⟩,⟨true,6335⟩⟩,
        ⟨⟨false,483⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6377374163346⟩,⟨false,6378966405963⟩⟩,
        ⟨⟨true,500828363881⟩,⟨true,500337629733⟩⟩,
        ⟨⟨false,48145100722⟩,⟨false,48216409341⟩⟩, ⟨⟨true,4698344652⟩,⟨true,4688837991⟩⟩,
        ⟨⟨false,481982637⟩,⟨false,483203993⟩⟩, ⟨⟨true,50109051⟩,⟨true,49954782⟩⟩,
        ⟨⟨false,5310188⟩,⟨false,5329908⟩⟩, ⟨⟨true,570768⟩,⟨true,567780⟩⟩,
        ⟨⟨false,61382⟩,⟨false,62322⟩⟩, ⟨⟨true,7080⟩,⟨true,6373⟩⟩,
        ⟨⟨false,489⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6387446411875⟩,⟨false,6389041887019⟩⟩, [
        ⟨⟨false,6363359728635⟩,⟨false,6364972726139⟩⟩,
        ⟨⟨true,497511852937⟩,⟨true,497020131701⟩⟩,
        ⟨⟨false,47999759454⟩,⟨false,48071073124⟩⟩, ⟨⟨true,4664075782⟩,⟨true,4654578675⟩⟩,
        ⟨⟨false,480244652⟩,⟨false,481463842⟩⟩, ⟨⟨true,49735414⟩,⟨true,49581469⟩⟩,
        ⟨⟨false,5288211⟩,⟨false,5307918⟩⟩, ⟨⟨true,566559⟩,⟨true,563530⟩⟩,
        ⟨⟨false,61078⟩,⟨false,62062⟩⟩, ⟨⟨true,7058⟩,⟨true,6303⟩⟩,
        ⟨⟨false,467⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6387446411875⟩,⟨false,6389041887019⟩⟩,
        ⟨⟨true,499847635770⟩,⟨true,499356112330⟩⟩,
        ⟨⟨false,48240788711⟩,⟨false,48312224868⟩⟩, ⟨⟨true,4688989295⟩,⟨true,4679465112⟩⟩,
        ⟨⟨false,482899193⟩,⟨false,484122759⟩⟩, ⟨⟨true,50019090⟩,⟨true,49864514⟩⟩,
        ⟨⟨false,5319015⟩,⟨false,5338813⟩⟩, ⟨⟨true,569919⟩,⟨true,566880⟩⟩,
        ⟨⟨false,61443⟩,⟨false,62432⟩⟩, ⟨⟨true,7096⟩,⟨true,6341⟩⟩,
        ⟨⟨false,473⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6393971536041⟩,⟨false,6395569392325⟩⟩, [
        ⟨⟨false,6369843353117⟩,⟨false,6371458757011⟩⟩,
        ⟨⟨true,496780350436⟩,⟨true,496288052029⟩⟩,
        ⟨⟨false,48082416810⟩,⟨false,48153832169⟩⟩, ⟨⟨true,4654721424⟩,⟨true,4645208379⟩⟩,
        ⟨⟨false,481304918⟩,⟨false,482526441⟩⟩, ⟨⟨true,49615069⟩,⟨true,49460768⟩⟩,
        ⟨⟨false,5301873⟩,⟨false,5321669⟩⟩, ⟨⟨true,565024⟩,⟨true,561943⟩⟩,
        ⟨⟨false,61232⟩,⟨false,62264⟩⟩, ⟨⟨true,7062⟩,⟨true,6259⟩⟩,
        ⟨⟨false,451⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6393971536041⟩,⟨false,6395569392325⟩⟩,
        ⟨⟨true,499111436619⟩,⟨true,498619336790⟩⟩,
        ⟨⟨false,48323978410⟩,⟨false,48395516433⟩⟩, ⟨⟨true,4679574504⟩,⟨true,4670034336⟩⟩,
        ⟨⟨false,483966333⟩,⟨false,485192234⟩⟩, ⟨⟨true,49897961⟩,⟨true,49743027⟩⟩,
        ⟨⟨false,5332765⟩,⟨false,5352653⟩⟩, ⟨⟨true,568375⟩,⟨true,565280⟩⟩,
        ⟨⟨false,61597⟩,⟨false,62636⟩⟩, ⟨⟨true,7100⟩,⟨true,6296⟩⟩,
        ⟨⟨false,457⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5184172371959⟩,⟨false,5190415742081⟩⟩, [
        ⟨⟨false,5153243840292⟩,⟨false,5159492010832⟩⟩,
        ⟨⟨true,564069111884⟩,⟨true,562955337462⟩⟩,
        ⟨⟨false,61581749772⟩,⟨false,61751408282⟩⟩, ⟨⟨true,6769316532⟩,⟨true,6745422126⟩⟩,
        ⟨⟨false,739841356⟩,⟨false,743052621⟩⟩, ⟨⟨true,81670229⟩,⟨true,81251785⟩⟩,
        ⟨⟨false,8934766⟩,⟨false,8988140⟩⟩, ⟨⟨true,990454⟩,⟨true,983730⟩⟩,
        ⟨⟨false,108430⟩,⟨false,109295⟩⟩, ⟨⟨true,12093⟩,⟨true,11948⟩⟩,
        ⟨⟨false,1297⟩,⟨false,1361⟩⟩, ⟨⟨true,173⟩,⟨true,119⟩⟩], [
        ⟨⟨false,5184172371959⟩,⟨false,5190415742081⟩⟩,
        ⟨⟨true,567459062976⟩,⟨true,566343152896⟩⟩,
        ⟨⟨false,61953329977⟩,⟨false,62123518566⟩⟩, ⟨⟨true,6810216140⟩,⟨true,6786230599⟩⟩,
        ⟨⟨false,744328856⟩,⟨false,747553820⟩⟩, ⟨⟨true,82166235⟩,⟨true,81745873⟩⟩,
        ⟨⟨false,8989233⟩,⟨false,9042869⟩⟩, ⟨⟨true,996499⟩,⟨true,989740⟩⟩,
        ⟨⟨false,109092⟩,⟨false,109963⟩⟩, ⟨⟨true,12167⟩,⟨true,12022⟩⟩,
        ⟨⟨false,1307⟩,⟨false,1369⟩⟩, ⟨⟨true,174⟩,⟨true,121⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8473120860994⟩,⟨false,8482836336176⟩⟩, [
        ⟨⟨false,8427273984015⟩,⟨false,8437000368348⟩⟩,
        ⟨⟨true,876325369249⟩,⟨true,874620517495⟩⟩,
        ⟨⟨false,91303381097⟩,⟨false,91554608658⟩⟩, ⟨⟨true,9618953596⟩,⟨true,9584819482⟩⟩,
        ⟨⟨false,1011571499⟩,⟨false,1016000750⟩⟩, ⟨⟨true,107859448⟩,⟨true,107301016⟩⟩,
        ⟨⟨false,11436155⟩,⟨false,11505269⟩⟩, ⟨⟨true,1232802⟩,⟨true,1224310⟩⟩,
        ⟨⟨false,131593⟩,⟨false,132680⟩⟩, ⟨⟨true,14376⟩,⟨true,14157⟩⟩,
        ⟨⟨false,1486⟩,⟨false,1603⟩⟩, ⟨⟨true,219⟩,⟨true,114⟩⟩], [
        ⟨⟨false,8473120860994⟩,⟨false,8482836336176⟩⟩,
        ⟨⟨true,881141168169⟩,⟨true,879433538190⟩⟩,
        ⟨⟨false,91811354386⟩,⟨false,92063292730⟩⟩, ⟨⟨true,9672957479⟩,⟨true,9638703296⟩⟩,
        ⟨⟨false,1017314582⟩,⟨false,1021761445⟩⟩, ⟨⟨true,108476705⟩,⟨true,107915877⟩⟩,
        ⟨⟨false,11502257⟩,⟨false,11571689⟩⟩, ⟨⟨true,1239978⟩,⟨true,1231443⟩⟩,
        ⟨⟨false,132363⟩,⟨false,133457⟩⟩, ⟨⟨true,14458⟩,⟨true,14245⟩⟩,
        ⟨⟨false,1497⟩,⟨false,1613⟩⟩, ⟨⟨true,220⟩,⟨true,116⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10542072134021⟩,⟨false,10553664422033⟩⟩, [
        ⟨⟨false,10489409969574⟩,⟨false,10501017961099⟩⟩,
        ⟨⟨true,1043793194093⟩,⟨true,1041780618988⟩⟩,
        ⟨⟨false,104887565342⟩,⟨false,105176663190⟩⟩,
        ⟨⟨true,10729738694⟩,⟨true,10691450844⟩⟩, ⟨⟨false,1101940794⟩,⟨false,1106798253⟩⟩,
        ⟨⟨true,115299100⟩,⟨true,114698163⟩⟩, ⟨⟨false,12043029⟩,⟨false,12116284⟩⟩,
        ⟨⟨true,1283111⟩,⟨true,1274196⟩⟩, ⟨⟨false,135681⟩,⟨false,136852⟩⟩,
        ⟨⟨true,14744⟩,⟨true,14470⟩⟩, ⟨⟨false,1488⟩,⟨false,1656⟩⟩, ⟨⟨true,251⟩,⟨true,98⟩⟩], [
        ⟨⟨false,10542072134021⟩,⟨false,10553664422033⟩⟩,
        ⟨⟨true,1049164347225⟩,⟨true,1047148848727⟩⟩,
        ⟨⟨false,105440878213⟩,⟨false,105730743280⟩⟩,
        ⟨⟨true,10787462205⟩,⟨true,10749045944⟩⟩, ⟨⟨false,1107988369⟩,⟨false,1112864433⟩⟩,
        ⟨⟨true,115941501⟩,⟨true,115338061⟩⟩, ⟨⟨false,12111194⟩,⟨false,12184776⟩⟩,
        ⟨⟨true,1290460⟩,⟨true,1281501⟩⟩, ⟨⟨false,136469⟩,⟨false,137644⟩⟩,
        ⟨⟨true,14826⟩,⟨true,14563⟩⟩, ⟨⟨false,1500⟩,⟨false,1666⟩⟩, ⟨⟨true,252⟩,⟨true,100⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11832575092944⟩,⟨false,11845146415507⟩⟩, [
        ⟨⟨false,11777016181554⟩,⟨false,11789606300662⟩⟩,
        ⟨⟨true,1130025338625⟩,⟨true,1127855139017⟩⟩,
        ⟨⟨false,110662927759⟩,⟨false,110968924358⟩⟩,
        ⟨⟨true,11120234790⟩,⟨true,11080372825⟩⟩, ⟨⟨false,1128224336⟩,⟨false,1133218385⟩⟩,
        ⟨⟨true,117092849⟩,⟨true,116480519⟩⟩, ⟨⟨false,12164285⟩,⟨false,12238489⟩⟩,
        ⟨⟨true,1291482⟩,⟨true,1282455⟩⟩, ⟨⟨false,136222⟩,⟨false,137449⟩⟩,
        ⟨⟨true,14807⟩,⟨true,14484⟩⟩, ⟨⟨false,1472⟩,⟨false,1688⟩⟩, ⟨⟨true,283⟩,⟨true,82⟩⟩], [
        ⟨⟨false,11832575092944⟩,⟨false,11845146415507⟩⟩,
        ⟨⟨true,1135591574967⟩,⟨true,1133418441292⟩⟩,
        ⟨⟨false,111229423816⟩,⟨false,111536203483⟩⟩,
        ⟨⟨true,11178854425⟩,⟨true,11138861928⟩⟩, ⟨⟨false,1134332742⟩,⟨false,1139345606⟩⟩,
        ⟨⟨true,117739421⟩,⟨true,117124571⟩⟩, ⟨⟨false,12232734⟩,⟨false,12307267⟩⟩,
        ⟨⟨true,1298850⟩,⟨true,1289777⟩⟩, ⟨⟨false,137012⟩,⟨false,138242⟩⟩,
        ⟨⟨true,14889⟩,⟨true,14577⟩⟩, ⟨⟨false,1484⟩,⟨false,1698⟩⟩, ⟨⟨true,284⟩,⟨true,84⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12630722849268⟩,⟨false,12643781224163⟩⟩, [
        ⟨⟨false,12574053123801⟩,⟨false,12587132012198⟩⟩,
        ⟨⟨true,1171992433092⟩,⟨true,1169742677465⟩⟩,
        ⟨⟨false,112877688100⟩,⟨false,113190828089⟩⟩,
        ⟨⟨true,11238569262⟩,⟨true,11198166380⟩⟩, ⟨⟨false,1134524788⟩,⟨false,1139556670⟩⟩,
        ⟨⟨true,117434211⟩,⟨true,116819324⟩⟩, ⟨⟨false,12182584⟩,⟨false,12256984⟩⟩,
        ⟨⟨true,1292510⟩,⟨true,1283427⟩⟩, ⟨⟨false,136251⟩,⟨false,137528⟩⟩,
        ⟨⟨true,14839⟩,⟨true,14468⟩⟩, ⟨⟨false,1456⟩,⟨false,1720⟩⟩, ⟨⟨true,315⟩,⟨true,66⟩⟩], [
        ⟨⟨false,12630722849268⟩,⟨false,12643781224163⟩⟩,
        ⟨⟨true,1177617738755⟩,⟨true,1175365059256⟩⟩,
        ⟨⟨false,113447344174⟩,⟨false,113761271143⟩⟩,
        ⟨⟨true,11297359292⟩,⟨true,11256825419⟩⟩, ⟨⟨false,1140642383⟩,⟨false,1145693111⟩⟩,
        ⟨⟨true,118081288⟩,⟨true,117463876⟩⟩, ⟨⟨false,12251060⟩,⟨false,12325789⟩⟩,
        ⟨⟨true,1299880⟩,⟨true,1290750⟩⟩, ⟨⟨false,137041⟩,⟨false,138321⟩⟩,
        ⟨⟨true,14921⟩,⟨true,14561⟩⟩, ⟨⟨false,1468⟩,⟨false,1730⟩⟩, ⟨⟨true,316⟩,⟨true,68⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13120189536020⟩,⟨false,13133473985777⟩⟩, [
        ⟨⟨false,13063157946931⟩,⟨false,13076463726322⟩⟩,
        ⟨⟨true,1190705640209⟩,⟨true,1188416062004⟩⟩,
        ⟨⟨false,113598925713⟩,⟨false,113914855760⟩⟩,
        ⟨⟨true,11266893591⟩,⟨true,11226330933⟩⟩, ⟨⟨false,1135635975⟩,⟨false,1140676268⟩⟩,
        ⟨⟨true,117478907⟩,⟨true,116863569⟩⟩, ⟨⟨false,12184340⟩,⟨false,12258805⟩⟩,
        ⟨⟨true,1292607⟩,⟨true,1283474⟩⟩, ⟨⟨false,136235⟩,⟨false,137560⟩⟩,
        ⟨⟨true,14871⟩,⟨true,14452⟩⟩, ⟨⟨false,1440⟩,⟨false,1752⟩⟩, ⟨⟨true,347⟩,⟨true,50⟩⟩], [
        ⟨⟨false,13120189536020⟩,⟨false,13133473985777⟩⟩,
        ⟨⟨true,1196345070610⟩,⟨true,1194052574537⟩⟩,
        ⟨⟨false,114169139298⟩,⟨false,114485857137⟩⟩,
        ⟨⟨true,11325705900⟩,⟨true,11285012179⟩⟩, ⟨⟨false,1141754461⟩,⟨false,1146813605⟩⟩,
        ⟨⟨true,118126025⟩,⟨true,117508159⟩⟩, ⟨⟨false,12252818⟩,⟨false,12327611⟩⟩,
        ⟨⟨true,1299977⟩,⟨true,1290797⟩⟩, ⟨⟨false,137025⟩,⟨false,138353⟩⟩,
        ⟨⟨true,14953⟩,⟨true,14545⟩⟩, ⟨⟨false,1452⟩,⟨false,1762⟩⟩, ⟨⟨true,348⟩,⟨true,52⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13417820786471⟩,⟨false,13431198573670⟩⟩, [
        ⟨⟨false,13360702513402⟩,⟨false,13374101938927⟩⟩,
        ⟨⟨true,1197784206091⟩,⟨true,1195474615130⟩⟩,
        ⟨⟨false,113771484520⟩,⟨false,114088359713⟩⟩,
        ⟨⟨true,11271261570⟩,⟨true,11230663177⟩⟩, ⟨⟨false,1135747251⟩,⟨false,1140788815⟩⟩,
        ⟨⟨true,117481882⟩,⟨true,116866464⟩⟩, ⟨⟨false,12184394⟩,⟨false,12258907⟩⟩,
        ⟨⟨true,1292639⟩,⟨true,1283458⟩⟩, ⟨⟨false,136219⟩,⟨false,137592⟩⟩,
        ⟨⟨true,14903⟩,⟨true,14436⟩⟩, ⟨⟨false,1424⟩,⟨false,1784⟩⟩, ⟨⟨true,379⟩,⟨true,34⟩⟩], [
        ⟨⟨false,13417820786471⟩,⟨false,13431198573670⟩⟩,
        ⟨⟨true,1203425811181⟩,⟨true,1201113303795⟩⟩,
        ⟨⟨false,114341754007⟩,⟨false,114659417119⟩⟩,
        ⟨⟨true,11330075353⟩,⟨true,11289345888⟩⟩, ⟨⟨false,1141865774⟩,⟨false,1146926192⟩⟩,
        ⟨⟨true,118129001⟩,⟨true,117511056⟩⟩, ⟨⟨false,12252872⟩,⟨false,12327713⟩⟩,
        ⟨⟨true,1300009⟩,⟨true,1290781⟩⟩, ⟨⟨false,137009⟩,⟨false,138385⟩⟩,
        ⟨⟨true,14985⟩,⟨true,14529⟩⟩, ⟨⟨false,1436⟩,⟨false,1794⟩⟩, ⟨⟨true,380⟩,⟨true,36⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13597273267124⟩,⟨false,13610680734139⟩⟩, [
        ⟨⟨false,13540145778889⟩,⟨false,13553574947785⟩⟩,
        ⟨⟨true,1199442935332⟩,⟨true,1197123050799⟩⟩,
        ⟨⟨false,113789742829⟩,⟨false,114106833574⟩⟩,
        ⟨⟨true,11271488102⟩,⟨true,11230885759⟩⟩, ⟨⟨false,1135750098⟩,⟨false,1140791771⟩⟩,
        ⟨⟨true,117481948⟩,⟨true,116866482⟩⟩, ⟨⟨false,12184378⟩,⟨false,12258939⟩⟩,
        ⟨⟨true,1292671⟩,⟨true,1283442⟩⟩, ⟨⟨false,136203⟩,⟨false,137624⟩⟩,
        ⟨⟨true,14935⟩,⟨true,14420⟩⟩, ⟨⟨false,1408⟩,⟨false,1816⟩⟩, ⟨⟨true,411⟩,⟨true,18⟩⟩], [
        ⟨⟨false,13597273267124⟩,⟨false,13610680734139⟩⟩,
        ⟨⟨true,1205084652706⟩,⟨true,1202761851740⟩⟩,
        ⟨⟨false,114360013762⟩,⟨false,114677892431⟩⟩,
        ⟨⟨true,11330301905⟩,⟨true,11289568490⟩⟩, ⟨⟨false,1141868621⟩,⟨false,1146929148⟩⟩,
        ⟨⟨true,118129067⟩,⟨true,117511074⟩⟩, ⟨⟨false,12252856⟩,⟨false,12327745⟩⟩,
        ⟨⟨true,1300041⟩,⟨true,1290765⟩⟩, ⟨⟨false,136993⟩,⟨false,138417⟩⟩,
        ⟨⟨true,15017⟩,⟨true,14513⟩⟩, ⟨⟨false,1420⟩,⟨false,1826⟩⟩, ⟨⟨true,412⟩,⟨true,20⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13704550066010⟩,⟨false,13717974275997⟩⟩, [
        ⟨⟨false,13647420053169⟩,⟨false,13660865990882⟩⟩,
        ⟨⟨true,1198866179317⟩,⟨true,1196540337406⟩⟩,
        ⟨⟨false,113794730052⟩,⟨false,114111892877⟩⟩,
        ⟨⟨true,11271439589⟩,⟨true,11230836219⟩⟩, ⟨⟨false,1135750586⟩,⟨false,1140792317⟩⟩,
        ⟨⟨true,117481963⟩,⟨true,116866449⟩⟩, ⟨⟨false,12184362⟩,⟨false,12258971⟩⟩,
        ⟨⟨true,1292688⟩,⟨true,1283411⟩⟩, ⟨⟨false,136187⟩,⟨false,137656⟩⟩,
        ⟨⟨true,14952⟩,⟨true,14389⟩⟩, ⟨⟨false,1392⟩,⟨false,1848⟩⟩, ⟨⟨true,428⟩,⟨false,13⟩⟩], [
        ⟨⟨false,13704550066010⟩,⟨false,13717974275997⟩⟩,
        ⟨⟨true,1204507872065⟩,⟨true,1202179113947⟩⟩,
        ⟨⟨false,114365001239⟩,⟨false,114682951993⟩⟩,
        ⟨⟨true,11330253392⟩,⟨true,11289518948⟩⟩, ⟨⟨false,1141869109⟩,⟨false,1146929694⟩⟩,
        ⟨⟨true,118129082⟩,⟨true,117511041⟩⟩, ⟨⟨false,12252840⟩,⟨false,12327777⟩⟩,
        ⟨⟨true,1300058⟩,⟨true,1290734⟩⟩, ⟨⟨false,136977⟩,⟨false,138449⟩⟩,
        ⟨⟨true,15034⟩,⟨true,14482⟩⟩, ⟨⟨false,1404⟩,⟨false,1858⟩⟩, ⟨⟨true,429⟩,⟨false,11⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13768133111421⟩,⟨false,13781577305501⟩⟩, [
        ⟨⟨false,13710989651973⟩,⟨false,13724455641594⟩⟩,
        ⟨⟨true,1197590136439⟩,⟨true,1195260314950⟩⟩,
        ⟨⟨false,113821477618⟩,⟨false,114138789516⟩⟩,
        ⟨⟨true,11270856456⟩,⟨true,11230248245⟩⟩, ⟨⟨false,1135763728⟩,⟨false,1140805640⟩⟩,
        ⟨⟨true,117481679⟩,⟨true,116866117⟩⟩, ⟨⟨false,12184348⟩,⟨false,12259005⟩⟩,
        ⟨⟨true,1292704⟩,⟨true,1283379⟩⟩, ⟨⟨false,136171⟩,⟨false,137688⟩⟩,
        ⟨⟨true,14968⟩,⟨true,14357⟩⟩, ⟨⟨false,1376⟩,⟨false,1880⟩⟩, ⟨⟨true,444⟩,⟨false,45⟩⟩], [
        ⟨⟨false,13768133111421⟩,⟨false,13781577305501⟩⟩,
        ⟨⟨true,1203231535986⟩,⟨true,1200898799064⟩⟩,
        ⟨⟨false,114391755425⟩,⟨false,114709855246⟩⟩,
        ⟨⟨true,11329670105⟩,⟨true,11288930821⟩⟩, ⟨⟨false,1141882256⟩,⟨false,1146943021⟩⟩,
        ⟨⟨true,118128798⟩,⟨true,117510709⟩⟩, ⟨⟨false,12252826⟩,⟨false,12327811⟩⟩,
        ⟨⟨true,1300074⟩,⟨true,1290702⟩⟩, ⟨⟨false,136961⟩,⟨false,138481⟩⟩,
        ⟨⟨true,15050⟩,⟨true,14450⟩⟩, ⟨⟨false,1388⟩,⟨false,1890⟩⟩, ⟨⟨true,445⟩,⟨false,43⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13805500386831⟩,⟨false,13818962405080⟩⟩, [
        ⟨⟨false,13748333830135⟩,⟨false,13761817713379⟩⟩,
        ⟨⟨true,1196288735979⟩,⟨true,1193956139208⟩⟩,
        ⟨⟨false,113867499806⟩,⟨false,114184987328⟩⟩,
        ⟨⟨true,11269205310⟩,⟨true,11228588172⟩⟩, ⟨⟨false,1135823772⟩,⟨false,1140866145⟩⟩,
        ⟨⟨true,117479489⟩,⟨true,116863861⟩⟩, ⟨⟨false,12184405⟩,⟨false,12259111⟩⟩,
        ⟨⟨true,1292720⟩,⟨true,1283347⟩⟩, ⟨⟨false,136155⟩,⟨false,137720⟩⟩,
        ⟨⟨true,14984⟩,⟨true,14325⟩⟩, ⟨⟨false,1360⟩,⟨false,1912⟩⟩, ⟨⟨true,460⟩,⟨false,77⟩⟩], [
        ⟨⟨false,13805500386831⟩,⟨false,13818962405080⟩⟩,
        ⟨⟨true,1201929306929⟩,⟨true,1199593795755⟩⟩,
        ⟨⟨false,114437807757⟩,⟨false,114756083208⟩⟩,
        ⟨⟨true,11328017848⟩,⟨true,11287269635⟩⟩, ⟨⟨false,1141942341⟩,⟨false,1147003567⟩⟩,
        ⟨⟨true,118126605⟩,⟨true,117508452⟩⟩, ⟨⟨false,12252883⟩,⟨false,12327917⟩⟩,
        ⟨⟨true,1300090⟩,⟨true,1290670⟩⟩, ⟨⟨false,136945⟩,⟨false,138513⟩⟩,
        ⟨⟨true,15066⟩,⟨true,14418⟩⟩, ⟨⟨false,1372⟩,⟨false,1922⟩⟩, ⟨⟨true,461⟩,⟨false,75⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13827275284736⟩,⟨false,13840751329850⟩⟩, [
        ⟨⟨false,13770081582911⟩,⟨false,13783579547349⟩⟩,
        ⟨⟨true,1195207810971⟩,⟨true,1192873236575⟩⟩,
        ⟨⟨false,113921616311⟩,⟨false,114239273216⟩⟩,
        ⟨⟨true,11266476102⟩,⟨true,11225847020⟩⟩, ⟨⟨false,1135962387⟩,⟨false,1141005573⟩⟩,
        ⟨⟨true,117472420⟩,⟨true,116856698⟩⟩, ⟨⟨false,12184746⟩,⟨false,12259502⟩⟩,
        ⟨⟨true,1292726⟩,⟨true,1283305⟩⟩, ⟨⟨false,136139⟩,⟨false,137752⟩⟩,
        ⟨⟨true,15000⟩,⟨true,14293⟩⟩, ⟨⟨false,1344⟩,⟨false,1944⟩⟩, ⟨⟨true,476⟩,⟨false,109⟩⟩], [
        ⟨⟨false,13827275284736⟩,⟨false,13840751329850⟩⟩,
        ⟨⟨true,1200847012997⟩,⟨true,1198509525091⟩⟩,
        ⟨⟨false,114491993799⟩,⟨false,114810438670⟩⟩,
        ⟨⟨true,11325285084⟩,⟨true,11284524920⟩⟩, ⟨⟨false,1142081136⟩,⟨false,1147143176⟩⟩,
        ⟨⟨true,118119529⟩,⟨true,117501279⟩⟩, ⟨⟨false,12253224⟩,⟨false,12328309⟩⟩,
        ⟨⟨true,1300096⟩,⟨true,1290628⟩⟩, ⟨⟨false,136929⟩,⟨false,138545⟩⟩,
        ⟨⟨true,15082⟩,⟨true,14386⟩⟩, ⟨⟨false,1356⟩,⟨false,1954⟩⟩, ⟨⟨true,477⟩,⟨false,107⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13839856871230⟩,⟨false,13853343180794⟩⟩, [
        ⟨⟨false,13782636747659⟩,⟨false,13796145012435⟩⟩,
        ⟨⟨true,1194396323949⟩,⟨true,1192060312879⟩⟩,
        ⟨⟨false,113974293268⟩,⟨false,114292098737⟩⟩,
        ⟨⟨true,11263041616⟩,⟨true,11222399256⟩⟩, ⟨⟨false,1136187278⟩,⟨false,1141231590⟩⟩,
        ⟨⟨true,117457651⟩,⟨true,116841797⟩⟩, ⟨⟨false,12185697⟩,⟨false,12260511⟩⟩,
        ⟨⟨true,1292685⟩,⟨true,1283216⟩⟩, ⟨⟨false,136123⟩,⟨false,137784⟩⟩,
        ⟨⟨true,15016⟩,⟨true,14261⟩⟩, ⟨⟨false,1328⟩,⟨false,1976⟩⟩, ⟨⟨true,492⟩,⟨false,141⟩⟩], [
        ⟨⟨false,13839856871230⟩,⟨false,13853343180794⟩⟩,
        ⟨⟨true,1200033803264⟩,⟨true,1197694879274⟩⟩,
        ⟨⟨false,114544783566⟩,⟨false,114863377086⟩⟩,
        ⟨⟨true,11321843181⟩,⟨true,11281069720⟩⟩, ⟨⟨false,1142306514⟩,⟨false,1147369687⟩⟩,
        ⟨⟨true,118104728⟩,⟨true,117486345⟩⟩, ⟨⟨false,12254178⟩,⟨false,12329320⟩⟩,
        ⟨⟨true,1300055⟩,⟨true,1290539⟩⟩, ⟨⟨false,136913⟩,⟨false,138577⟩⟩,
        ⟨⟨true,15098⟩,⟨true,14354⟩⟩, ⟨⟨false,1340⟩,⟨false,1986⟩⟩, ⟨⟨true,493⟩,⟨false,139⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13847065111796⟩,⟨false,13860558571700⟩⟩, [
        ⟨⟨false,13789822057565⟩,⟨false,13803337492852⟩⟩,
        ⟨⟨true,1193824079026⟩,⟨true,1191487028122⟩⟩,
        ⟨⟨false,114019999269⟩,⟨false,114337927545⟩⟩,
        ⟨⟨true,11259380422⟩,⟨true,11218724873⟩⟩, ⟨⟨false,1136481399⟩,⟨false,1141527058⟩⟩,
        ⟨⟨true,117433974⟩,⟨true,116817950⟩⟩, ⟨⟨false,12187587⟩,⟨false,12262461⟩⟩,
        ⟨⟨true,1292554⟩,⟨true,1283037⟩⟩, ⟨⟨false,136110⟩,⟨false,137819⟩⟩,
        ⟨⟨true,15032⟩,⟨true,14229⟩⟩, ⟨⟨false,1312⟩,⟨false,2008⟩⟩, ⟨⟨true,508⟩,⟨false,173⟩⟩], [
        ⟨⟨false,13847065111796⟩,⟨false,13860558571700⟩⟩,
        ⟨⟨true,1199459721455⟩,⟨true,1197119757668⟩⟩,
        ⟨⟨false,114590637136⟩,⟨false,114909353599⟩⟩,
        ⟨⟨true,11318170097⟩,⟨true,11277383424⟩⟩, ⟨⟨false,1142601593⟩,⟨false,1147666119⟩⟩,
        ⟨⟨true,118080975⟩,⟨true,117462418⟩⟩, ⟨⟨false,12256076⟩,⟨false,12331277⟩⟩,
        ⟨⟨true,1299924⟩,⟨true,1290359⟩⟩, ⟨⟨false,136900⟩,⟨false,138613⟩⟩,
        ⟨⟨true,15114⟩,⟨true,14322⟩⟩, ⟨⟨false,1324⟩,⟨false,2018⟩⟩, ⟨⟨true,509⟩,⟨false,171⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13851159959177⟩,⟨false,13864658220653⟩⟩, [
        ⟨⟨false,13793898508030⟩,⟨false,13807418754009⟩⟩,
        ⟨⟨true,1193437940333⟩,⟨true,1191100150970⟩⟩,
        ⟨⟨false,114056651818⟩,⟨false,114374677726⟩⟩,
        ⟨⟨true,11255894186⟩,⟨true,11215226495⟩⟩, ⟨⟨false,1136813679⟩,⟨false,1141860788⟩⟩,
        ⟨⟨true,117402258⟩,⟨true,116786026⟩⟩, ⟨⟨false,12190602⟩,⟨false,12265541⟩⟩,
        ⟨⟨true,1292287⟩,⟨true,1282720⟩⟩, ⟨⟨false,136115⟩,⟨false,137872⟩⟩,
        ⟨⟨true,15048⟩,⟨true,14197⟩⟩, ⟨⟨false,1296⟩,⟨false,2040⟩⟩, ⟨⟨true,524⟩,⟨false,205⟩⟩], [
        ⟨⟨false,13851159959177⟩,⟨false,13864658220653⟩⟩,
        ⟨⟨true,1199071832864⟩,⟨true,1196731130148⟩⟩,
        ⟨⟨false,114627456482⟩,⟨false,114946270750⟩⟩,
        ⟨⟨true,11314667930⟩,⟨true,11273869085⟩⟩, ⟨⟨false,1142935394⟩,⟨false,1148001377⟩⟩,
        ⟨⟨true,118049111⟩,⟨true,117430349⟩⟩, ⟨⟨false,12259104⟩,⟨false,12334370⟩⟩,
        ⟨⟨true,1299655⟩,⟨true,1290040⟩⟩, ⟨⟨false,136905⟩,⟨false,138666⟩⟩,
        ⟨⟨true,15130⟩,⟨true,14290⟩⟩, ⟨⟨false,1308⟩,⟨false,2050⟩⟩, ⟨⟨true,525⟩,⟨false,203⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13853466497892⟩,⟨false,13866967890956⟩⟩, [
        ⟨⟨false,13796191122086⟩,⟨false,13809714501917⟩⟩,
        ⟨⟨true,1193186021282⟩,⟨true,1190847718720⟩⟩,
        ⟨⟨false,114084376489⟩,⟨false,114402477830⟩⟩,
        ⟨⟨true,11252838260⟩,⟨true,11212160032⟩⟩, ⟨⟨false,1137151027⟩,⟨false,1142199580⟩⟩,
        ⟨⟨true,117364979⟩,⟨true,116748516⟩⟩, ⟨⟨false,12194708⟩,⟨false,12269720⟩⟩,
        ⟨⟨true,1291853⟩,⟨true,1282235⟩⟩, ⟨⟨false,136141⟩,⟨false,137947⟩⟩,
        ⟨⟨true,15064⟩,⟨true,14165⟩⟩, ⟨⟨false,1280⟩,⟨false,2072⟩⟩, ⟨⟨true,540⟩,⟨false,237⟩⟩], [
        ⟨⟨false,13853466497892⟩,⟨false,13866967890956⟩⟩,
        ⟨⟨true,1198818378940⟩,⟨true,1196477162214⟩⟩,
        ⟨⟨false,114655350605⟩,⟨false,114974240511⟩⟩,
        ⟨⟨true,11311593268⟩,⟨true,11270783847⟩⟩, ⟨⟨false,1143274817⟩,⟨false,1148342250⟩⟩,
        ⟨⟨true,118011601⟩,⟨true,117392608⟩⟩, ⟨⟨false,12263238⟩,⟨false,12338573⟩⟩,
        ⟨⟨true,1299218⟩,⟨true,1289552⟩⟩, ⟨⟨false,136932⟩,⟨false,138741⟩⟩,
        ⟨⟨true,15146⟩,⟨true,14258⟩⟩, ⟨⟨false,1292⟩,⟨false,2082⟩⟩, ⟨⟨true,541⟩,⟨false,235⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,431950996626⟩,⟨false,441768064732⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,431950996626⟩,⟨false,441768064732⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z78B0
