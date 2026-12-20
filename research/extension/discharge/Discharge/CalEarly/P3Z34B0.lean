import Discharge.CalEarly.P3Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z34B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z34D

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

private def midA : Iv := ⟨⟨false,22473017883400⟩,⟨false,22475056154032⟩⟩
private def halfA : Iv := ⟨⟨false,4008532219757⟩,⟨false,4008595454874⟩⟩
private def midB : Iv := ⟨⟨false,30626802665787⟩,⟨false,30627853418662⟩⟩
private def halfB : Iv := ⟨⟨false,4144201809754⟩,⟨false,4145252562629⟩⟩
private def midDiff : Iv := ⟨⟨true,8153784782388⟩,⟨true,8152797264627⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135238015339⟩,⟨true,4135185632670⟩⟩,
    ⟨⟨false,131952334841⟩,⟨false,131953259073⟩⟩, ⟨⟨false,1170307222⟩,⟨false,1170398071⟩⟩,
    ⟨⟨true,13624989⟩,⟨true,13624860⟩⟩, ⟨⟨true,1038824⟩,⟨true,1038732⟩⟩,
    ⟨⟨false,10970⟩,⟨false,10974⟩⟩, ⟨⟨false,1341⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135183957190⟩,⟨false,4135239726735⟩⟩,
    ⟨⟨false,131818206656⟩,⟨false,131854212938⟩⟩, ⟨⟨false,1455811543⟩,⟨false,1456481113⟩⟩,
    ⟨⟨true,12427426⟩,⟨true,12414854⟩⟩, ⟨⟨true,1307136⟩,⟨true,1305870⟩⟩,
    ⟨⟨false,5572⟩,⟨false,5596⟩⟩, ⟨⟨false,2008⟩,⟨false,2016⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1785590731229⟩,⟨false,1786175681385⟩⟩, [
        ⟨⟨false,1774398321263⟩,⟨false,1774988560107⟩⟩,
        ⟨⟨true,198917417544⟩,⟨true,198759919912⟩⟩,
        ⟨⟨false,22294818808⟩,⟨false,22322963005⟩⟩, ⟨⟨true,2508578854⟩,⟨true,2504214904⟩⟩,
        ⟨⟨false,281660472⟩,⟨false,282289532⟩⟩, ⟨⟨true,31808733⟩,⟨true,31721960⟩⟩,
        ⟨⟨false,3577382⟩,⟨false,3589025⟩⟩, ⟨⟨true,405499⟩,⟨true,403942⟩⟩,
        ⟨⟨false,45658⟩,⟨false,45885⟩⟩, ⟨⟨true,5219⟩,⟨true,5147⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1785590731229⟩,⟨false,1786175681385⟩⟩,
        ⟨⟨true,200174599769⟩,⟨true,200017091987⟩⟩,
        ⟨⟨false,22436219830⟩,⟨false,22464434559⟩⟩, ⟨⟨true,2524520172⟩,⟨true,2520140308⟩⟩,
        ⟨⟨false,283456452⟩,⟨false,284088222⟩⟩, ⟨⟨true,32011946⟩,⟨true,31924763⟩⟩,
        ⟨⟨false,3600309⟩,⟨false,3612015⟩⟩, ⟨⟨true,408102⟩,⟨true,406538⟩⟩,
        ⟨⟨false,45950⟩,⟨false,46181⟩⟩, ⟨⟨true,5252⟩,⟨true,5180⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3089722823320⟩,⟨false,3090685527577⟩⟩, [
        ⟨⟨false,3072328796567⟩,⟨false,3073300653665⟩⟩,
        ⟨⟨true,325570333052⟩,⟨true,325308844237⟩⟩,
        ⟨⟨false,34656036512⟩,⟨false,34701026806⟩⟩, ⟨⟨true,3720525469⟩,⟨true,3713842196⟩⟩,
        ⟨⟨false,400242681⟩,⟨false,401166512⟩⟩, ⟨⟨true,43489857⟩,⟨true,43367332⟩⟩,
        ⟨⟨false,4722990⟩,⟨false,4738858⟩⟩, ⟨⟨true,518891⟩,⟨true,516820⟩⟩,
        ⟨⟨false,56780⟩,⟨false,57105⟩⟩, ⟨⟨true,6350⟩,⟨true,6224⟩⟩,
        ⟨⟨false,645⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3089722823320⟩,⟨false,3090685527577⟩⟩,
        ⟨⟨true,327434348247⟩,⟨true,327172890372⟩⟩,
        ⟨⟨false,34856931094⟩,⟨false,34902021719⟩⟩, ⟨⟨true,3742315732⟩,⟨true,3735610220⟩⟩,
        ⟨⟨false,402613437⟩,⟨false,403540944⟩⟩, ⟨⟨true,43749843⟩,⟨true,43626776⟩⟩,
        ⟨⟨false,4751508⟩,⟨false,4767460⟩⟩, ⟨⟨true,522048⟩,⟨true,519968⟩⟩,
        ⟨⟨false,57126⟩,⟨false,57454⟩⟩, ⟨⟨true,6390⟩,⟨true,6262⟩⟩,
        ⟨⟨false,649⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4034340150400⟩,⟨false,4035540681684⟩⟩, [
        ⟨⟨false,4013692419545⟩,⟨false,4014904749042⟩⟩,
        ⟨⟨true,403692964713⟩,⟨true,403363128109⟩⟩,
        ⟨⟨false,41144564989⟩,⟨false,41199378731⟩⟩, ⟨⟨true,4262442094⟩,⟨true,4254585056⟩⟩,
        ⟨⟨false,445419154⟩,⟨false,446471579⟩⟩, ⟨⟨true,47286735⟩,⟨true,47150786⟩⟩,
        ⟨⟨false,5040589⟩,⟨false,5057841⟩⟩, ⟨⟨true,545765⟩,⟨true,543531⟩⟩,
        ⟨⟨false,59011⟩,⟨false,59394⟩⟩, ⟨⟨true,6566⟩,⟨true,6389⟩⟩,
        ⟨⟨false,636⟩,⟨false,791⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4034340150400⟩,⟨false,4035540681684⟩⟩,
        ⟨⟨true,405828098039⟩,⟨true,405498334262⟩⟩,
        ⟨⟨false,41368113858⟩,⟨false,41423039757⟩⟩, ⟨⟨true,4286131942⟩,⟨true,4278250361⟩⟩,
        ⟨⟨false,447949185⟩,⟨false,449005588⟩⟩, ⟨⟨true,47560159⟩,⟨true,47423633⟩⟩,
        ⟨⟨false,5070238⟩,⟨false,5087577⟩⟩, ⟨⟨true,549018⟩,⟨true,546773⟩⟩,
        ⟨⟨false,59363⟩,⟨false,59754⟩⟩, ⟨⟨true,6607⟩,⟨true,6428⟩⟩,
        ⟨⟨false,640⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4712894905776⟩,⟨false,4714240599507⟩⟩, [
        ⟨⟨false,4690659785871⟩,⟨false,4692018973008⟩⟩,
        ⟨⟨true,449949380716⟩,⟨true,449574697831⟩⟩,
        ⟨⟨false,44311109708⟩,⟨false,44371464735⟩⟩, ⟨⟨true,4480790526⟩,⟨true,4472376867⟩⟩,
        ⟨⟨false,460453372⟩,⟨false,461556763⟩⟩, ⟨⟨true,48332681⟩,⟨true,48192275⟩⟩,
        ⟨⟨false,5112974⟩,⟨false,5130630⟩⟩, ⟨⟨true,550867⟩,⟨true,548559⟩⟩,
        ⟨⟨false,59339⟩,⟨false,59773⟩⟩, ⟨⟨true,6615⟩,⟨true,6390⟩⟩,
        ⟨⟨false,620⟩,⟨false,823⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4712894905776⟩,⟨false,4714240599507⟩⟩,
        ⟨⟨true,452193665536⟩,⟨true,451819083616⟩⟩,
        ⟨⟨false,44542195325⟩,⟨false,44602666859⟩⟩, ⟨⟨true,4505003241⟩,⟨true,4496564289⟩⟩,
        ⟨⟨false,463019698⟩,⟨false,464127150⟩⟩, ⟨⟨true,48608644⟩,⟨true,48467655⟩⟩,
        ⟨⟨false,5142801⟩,⟨false,5160543⟩⟩, ⟨⟨true,554134⟩,⟨true,551812⟩⟩,
        ⟨⟨false,59692⟩,⟨false,60134⟩⟩, ⟨⟨true,6656⟩,⟨true,6429⟩⟩,
        ⟨⟨false,624⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5196297029494⟩,⟨false,5197727866632⟩⟩, [
        ⟨⟨false,5173363973251⟩,⟨false,5174809307064⟩⟩,
        ⟨⟨true,475822919476⟩,⟨true,475418789105⟩⟩,
        ⟨⟨false,45703457903⟩,⟨false,45766793034⟩⟩, ⟨⟨true,4556498982⟩,⟨true,4547845195⟩⟩,
        ⟨⟨false,464567888⟩,⟨false,465688852⟩⟩, ⟨⟨true,48559497⟩,⟨true,48417847⟩⟩,
        ⟨⟨false,5125390⟩,⟨false,5143164⟩⟩, ⟨⟨true,551584⟩,⟨true,549224⟩⟩,
        ⟨⟨false,59353⟩,⟨false,59835⟩⟩, ⟨⟨true,6647⟩,⟨true,6374⟩⟩,
        ⟨⟨false,604⟩,⟨false,855⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5196297029494⟩,⟨false,5197727866632⟩⟩,
        ⟨⟨true,478105019465⟩,⟨true,477701004625⟩⟩,
        ⟨⟨false,45936606000⟩,⟨false,46000059093⟩⟩, ⟨⟨true,4580824980⟩,⟨true,4572145695⟩⟩,
        ⟨⟨false,467140447⟩,⟨false,468265490⟩⟩, ⟨⟨true,48835807⟩,⟨true,48693568⟩⟩,
        ⟨⟨false,5155237⟩,⟨false,5173093⟩⟩, ⟨⟨true,554851⟩,⟨true,552478⟩⟩,
        ⟨⟨false,59706⟩,⟨false,60197⟩⟩, ⟨⟨true,6688⟩,⟨true,6413⟩⟩,
        ⟨⟨false,608⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5537825468974⟩,⟨false,5539303568655⟩⟩, [
        ⟨⟨false,5514632377440⟩,⟨false,5516125505163⟩⟩,
        ⟨⟨true,489066275588⟩,⟨true,488642732086⟩⟩,
        ⟨⟨false,46222047770⟩,⟨false,46286868070⟩⟩, ⟨⟨true,4577157921⟩,⟨true,4568415092⟩⟩,
        ⟨⟨false,465392552⟩,⟨false,466518383⟩⟩, ⟨⟨true,48593153⟩,⟨true,48451224⟩⟩,
        ⟨⟨false,5126734⟩,⟨false,5144564⟩⟩, ⟨⟨true,551664⟩,⟨true,549255⟩⟩,
        ⟨⟨false,59337⟩,⟨false,59867⟩⟩, ⟨⟨true,6679⟩,⟨true,6358⟩⟩,
        ⟨⟨false,588⟩,⟨false,887⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5537825468974⟩,⟨false,5539303568655⟩⟩,
        ⟨⟨true,491358684146⟩,⟨true,490935261805⟩⟩,
        ⟨⟨false,46455609373⟩,⟨false,46520548058⟩⟩, ⟨⟨true,4601500707⟩,⟨true,4592732334⟩⟩,
        ⟨⟨false,467965794⟩,⟨false,469095707⟩⟩, ⟨⟨true,48869493⟩,⟨true,48726974⟩⟩,
        ⟨⟨false,5156582⟩,⟨false,5174493⟩⟩, ⟨⟨true,554931⟩,⟨true,552509⟩⟩,
        ⟨⟨false,59690⟩,⟨false,60229⟩⟩, ⟨⟨true,6720⟩,⟨true,6397⟩⟩,
        ⟨⟨false,592⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5777123903115⟩,⟨false,5778626096261⟩⟩, [
        ⟨⟨false,5753860072340⟩,⟨false,5755377524249⟩⟩,
        ⟨⟨true,494794453105⟩,⟨true,494358017257⟩⟩,
        ⟨⟨false,46362952692⟩,⟨false,46428412073⟩⟩, ⟨⟨true,4580755110⟩,⟨true,4571987467⟩⟩,
        ⟨⟨false,465485325⟩,⟨false,466612067⟩⟩, ⟨⟨true,48595662⟩,⟨true,48453666⟩⟩,
        ⟨⟨false,5126776⟩,⟨false,5144655⟩⟩, ⟨⟨true,551696⟩,⟨true,549239⟩⟩,
        ⟨⟨false,59321⟩,⟨false,59899⟩⟩, ⟨⟨true,6711⟩,⟨true,6342⟩⟩,
        ⟨⟨false,572⟩,⟨false,919⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5777123903115⟩,⟨false,5778626096261⟩⟩,
        ⟨⟨true,497088653724⟩,⟨true,496652340302⟩⟩,
        ⟨⟨false,46596560872⟩,⟨false,46662138728⟩⟩, ⟨⟨true,4605099141⟩,⟨true,4596305941⟩⟩,
        ⟨⟨false,468058602⟩,⟨false,469189426⟩⟩, ⟨⟨true,48872002⟩,⟨true,48729416⟩⟩,
        ⟨⟨false,5156624⟩,⟨false,5174584⟩⟩, ⟨⟨true,554963⟩,⟨true,552493⟩⟩,
        ⟨⟨false,59674⟩,⟨false,60261⟩⟩, ⟨⟨true,6752⟩,⟨true,6381⟩⟩,
        ⟨⟨false,576⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5943406769581⟩,⟨false,5944919443340⟩⟩, [
        ⟨⟨false,5920134656021⟩,⟨false,5921662642667⟩⟩,
        ⟨⟨true,496293629910⟩,⟨true,495848542822⟩⟩,
        ⟨⟨false,46379373464⟩,⟨false,46445012925⟩⟩, ⟨⟨true,4580958721⟩,⟨true,4572187766⟩⟩,
        ⟨⟨false,465487897⟩,⟨false,466614732⟩⟩, ⟨⟨true,48595725⟩,⟨true,48453680⟩⟩,
        ⟨⟨false,5126760⟩,⟨false,5144687⟩⟩, ⟨⟨true,551728⟩,⟨true,549223⟩⟩,
        ⟨⟨false,59305⟩,⟨false,59931⟩⟩, ⟨⟨true,6743⟩,⟨true,6326⟩⟩,
        ⟨⟨false,556⟩,⟨false,951⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5943406769581⟩,⟨false,5944919443340⟩⟩,
        ⟨⟨true,498587931512⟩,⟨true,498142966844⟩⟩,
        ⟨⟨false,46612982954⟩,⟨false,46678740886⟩⟩, ⟨⟨true,4605302770⟩,⟨true,4596506258⟩⟩,
        ⟨⟨false,468061174⟩,⟨false,469192091⟩⟩, ⟨⟨true,48872065⟩,⟨true,48729430⟩⟩,
        ⟨⟨false,5156608⟩,⟨false,5174616⟩⟩, ⟨⟨true,554995⟩,⟨true,552477⟩⟩,
        ⟨⟨false,59658⟩,⟨false,60293⟩⟩, ⟨⟨true,6784⟩,⟨true,6365⟩⟩,
        ⟨⟨false,560⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6057995451289⟩,⟨false,6059515305580⟩⟩, [
        ⟨⟨false,6034720191240⟩,⟨false,6036255386107⟩⟩,
        ⟨⟨true,495608660312⟩,⟨true,495157682049⟩⟩,
        ⟨⟨false,46385598746⟩,⟨false,46451317911⟩⟩, ⟨⟨true,4580894855⟩,⟨true,4572122685⟩⟩,
        ⟨⟨false,465488582⟩,⟨false,466615476⟩⟩, ⟨⟨true,48595738⟩,⟨true,48453645⟩⟩,
        ⟨⟨false,5126744⟩,⟨false,5144719⟩⟩, ⟨⟨true,551745⟩,⟨true,549192⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59963⟩⟩, ⟨⟨true,6760⟩,⟨true,6295⟩⟩,
        ⟨⟨false,540⟩,⟨false,983⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6057995451289⟩,⟨false,6059515305580⟩⟩,
        ⟨⟨true,497902929537⟩,⟨true,497452073976⟩⟩,
        ⟨⟨false,46619208590⟩,⟨false,46685046228⟩⟩, ⟨⟨true,4605238901⟩,⟨true,4596441172⟩⟩,
        ⟨⟨false,468061860⟩,⟨false,469192835⟩⟩, ⟨⟨true,48872078⟩,⟨true,48729395⟩⟩,
        ⟨⟨false,5156592⟩,⟨false,5174648⟩⟩, ⟨⟨true,555012⟩,⟨true,552446⟩⟩,
        ⟨⟨false,59642⟩,⟨false,60325⟩⟩, ⟨⟨true,6801⟩,⟨true,6334⟩⟩,
        ⟨⟨false,544⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6136306207251⟩,⟨false,6137834257546⟩⟩, [
        ⟨⟨false,6113012801984⟩,⟨false,6114556270655⟩⟩,
        ⟨⟨true,493961534552⟩,⟨true,493506479568⟩⟩,
        ⟨⟨false,46421725134⟩,⟨false,46487607073⟩⟩, ⟨⟨true,4580072211⟩,⟨true,4571294338⟩⟩,
        ⟨⟨false,465507930⟩,⟨false,466635030⟩⟩, ⟨⟨true,48595294⟩,⟨true,48453149⟩⟩,
        ⟨⟨false,5126734⟩,⟨false,5144757⟩⟩, ⟨⟨true,551761⟩,⟨true,549160⟩⟩,
        ⟨⟨false,59273⟩,⟨false,59995⟩⟩, ⟨⟨true,6776⟩,⟨true,6263⟩⟩,
        ⟨⟨false,524⟩,⟨false,1015⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6136306207251⟩,⟨false,6137834257546⟩⟩,
        ⟨⟨true,496255390453⟩,⟨true,495800459206⟩⟩,
        ⟨⟨false,46655344706⟩,⟨false,46721345117⟩⟩, ⟨⟨true,4604416023⟩,⟨true,4595612591⟩⟩,
        ⟨⟨false,468081212⟩,⟨false,469212394⟩⟩, ⟨⟨true,48871634⟩,⟨true,48728899⟩⟩,
        ⟨⟨false,5156582⟩,⟨false,5174686⟩⟩, ⟨⟨true,555028⟩,⟨true,552414⟩⟩,
        ⟨⟨false,59626⟩,⟨false,60357⟩⟩, ⟨⟨true,6817⟩,⟨true,6302⟩⟩,
        ⟨⟨false,528⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6189381905079⟩,⟨false,6190917755737⟩⟩, [
        ⟨⟨false,6166053206020⟩,⟨false,6167604565661⟩⟩,
        ⟨⟨true,492043371878⟩,⟨true,491585458221⟩⟩,
        ⟨⟨false,46492099530⟩,⟨false,46558177133⟩⟩, ⟨⟨true,4577453912⟩,⟨true,4568665358⟩⟩,
        ⟨⟨false,465606635⟩,⟨false,466734318⟩⟩, ⟨⟨true,48591548⟩,⟨true,48449331⟩⟩,
        ⟨⟨false,5126855⟩,⟨false,5144927⟩⟩, ⟨⟨true,551777⟩,⟨true,549128⟩⟩,
        ⟨⟨false,59257⟩,⟨false,60027⟩⟩, ⟨⟨true,6792⟩,⟨true,6231⟩⟩,
        ⟨⟨false,508⟩,⟨false,1047⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6189381905079⟩,⟨false,6190917755737⟩⟩,
        ⟨⟨true,494335914657⟩,⟨true,493878126400⟩⟩,
        ⟨⟨false,46725768625⟩,⟨false,46791964685⟩⟩, ⟨⟨true,4601795835⟩,⟨true,4592981718⟩⟩,
        ⟨⟨false,468179986⟩,⟨false,469311756⟩⟩, ⟨⟨true,48867886⟩,⟨true,48725077⟩⟩,
        ⟨⟨false,5156703⟩,⟨false,5174856⟩⟩, ⟨⟨true,555044⟩,⟨true,552382⟩⟩,
        ⟨⟨false,59610⟩,⟨false,60389⟩⟩, ⟨⟨true,6833⟩,⟨true,6270⟩⟩,
        ⟨⟨false,512⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6225056956827⟩,⟨false,6226599570898⟩⟩, [
        ⟨⟨false,6201680813731⟩,⟨false,6203239020547⟩⟩,
        ⟨⟨true,490213700021⟩,⟨true,489753758875⟩⟩,
        ⟨⟨false,46586741734⟩,⟨false,46653013926⟩⟩, ⟨⟨true,4572523189⟩,⟨true,4563720098⟩⟩,
        ⟨⟨false,465865305⟩,⟨false,466994023⟩⟩, ⟨⟨true,48577907⟩,⟨true,48435577⟩⟩,
        ⟨⟨false,5127556⟩,⟨false,5145683⟩⟩, ⟨⟨true,551762⟩,⟨true,549065⟩⟩,
        ⟨⟨false,59241⟩,⟨false,60059⟩⟩, ⟨⟨true,6808⟩,⟨true,6199⟩⟩,
        ⟨⟨false,492⟩,⟨false,1079⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6225056956827⟩,⟨false,6226599570898⟩⟩,
        ⟨⟨true,492503771133⟩,⟨true,492043957308⟩⟩,
        ⟨⟨false,46820540508⟩,⟨false,46886931165⟩⟩, ⟨⟨true,4596858263⟩,⟨true,4588029598⟩⟩,
        ⟨⟨false,468439022⟩,⟨false,469571826⟩⟩, ⟨⟨true,48854226⟩,⟨true,48711303⟩⟩,
        ⟨⟨false,5157405⟩,⟨false,5175612⟩⟩, ⟨⟨true,555029⟩,⟨true,552319⟩⟩,
        ⟨⟨false,59594⟩,⟨false,60421⟩⟩, ⟨⟨true,6849⟩,⟨true,6238⟩⟩,
        ⟨⟨false,496⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6248837847270⟩,⟨false,6250385990665⟩⟩, [
        ⟨⟨false,6225408698304⟩,⟨false,6226972503021⟩⟩,
        ⟨⟨true,488633157604⟩,⟨true,488171766141⟩⟩,
        ⟨⟨false,46692476767⟩,⟨false,46758925002⟩⟩, ⟨⟨true,4565419038⟩,⟨true,4556599049⟩⟩,
        ⟨⟨false,466344654⟩,⟨false,467474879⟩⟩, ⟨⟨true,48545447⟩,⟨true,48402947⟩⟩,
        ⟨⟨false,5129740⟩,⟨false,5147928⟩⟩, ⟨⟨true,551635⟩,⟨true,548889⟩⟩,
        ⟨⟨false,59227⟩,⟨false,60093⟩⟩, ⟨⟨true,6824⟩,⟨true,6167⟩⟩,
        ⟨⟨false,476⟩,⟨false,1111⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6248837847270⟩,⟨false,6250385990665⟩⟩,
        ⟨⟨true,490919667438⟩,⟨true,490458405113⟩⟩,
        ⟨⟨false,46926515854⟩,⟨false,46993082589⟩⟩, ⟨⟨true,4589737827⟩,⟨true,4580892248⟩⟩,
        ⟨⟨false,468919478⟩,⟨false,470053793⟩⟩, ⟨⟨true,48821692⟩,⟨true,48678599⟩⟩,
        ⟨⟨false,5159597⟩,⟨false,5177861⟩⟩, ⟨⟨true,554902⟩,⟨true,552143⟩⟩,
        ⟨⟨false,59580⟩,⟨false,60455⟩⟩, ⟨⟨true,6865⟩,⟨true,6206⟩⟩,
        ⟨⟨false,480⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6264559066111⟩,⟨false,6266111544622⟩⟩, [
        ⟨⟨false,6241077026057⟩,⟨false,6242645217504⟩⟩,
        ⟨⟨true,487349446585⟩,⟨true,486887002675⟩⟩,
        ⟨⟨false,46797951982⟩,⟨false,46864550932⟩⟩, ⟨⟨true,4556727650⟩,⟨true,4547890066⟩⟩,
        ⟨⟨false,467062900⟩,⟨false,468195014⟩⟩, ⟨⟨true,48485943⟩,⟨true,48343208⟩⟩,
        ⟨⟨false,5134668⟩,⟨false,5152919⟩⟩, ⟨⟨true,551246⟩,⟨true,548451⟩⟩,
        ⟨⟨false,59238⟩,⟨false,60152⟩⟩, ⟨⟨true,6840⟩,⟨true,6135⟩⟩,
        ⟨⟨false,460⟩,⟨false,1143⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6264559066111⟩,⟨false,6266111544622⟩⟩,
        ⟨⟨true,489631598025⟩,⟨true,489169284938⟩⟩,
        ⟨⟨false,47032351238⟩,⟨false,47099068777⟩⟩, ⟨⟨true,4581016587⟩,⟨true,4572153391⟩⟩,
        ⟨⟨false,469640203⟩,⟨false,470776413⟩⟩, ⟨⟨true,48761983⟩,⟨true,48618655⟩⟩,
        ⟨⟨false,5164538⟩,⟨false,5182868⟩⟩, ⟨⟨true,554512⟩,⟨true,551703⟩⟩,
        ⟨⟨false,59591⟩,⟨false,60514⟩⟩, ⟨⟨true,6881⟩,⟨true,6174⟩⟩,
        ⟨⟨false,464⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6274866223650⟩,⟨false,6276421993216⟩⟩, [
        ⟨⟨false,6251335347498⟩,⟨false,6252906866250⟩⟩,
        ⟨⟨true,486351191943⟩,⟨true,485887970460⟩⟩,
        ⟨⟨false,46895292267⟩,⟨false,46962015638⟩⟩, ⟨⟨true,4547216391⟩,⟨true,4538361796⟩⟩,
        ⟨⟨false,467994176⟩,⟨false,469128428⟩⟩, ⟨⟨true,48394592⟩,⟨true,48251560⟩⟩,
        ⟨⟨false,5143626⟩,⟨false,5161955⟩⟩, ⟨⟨true,550386⟩,⟨true,547537⟩⟩,
        ⟨⟨false,59301⟩,⟨false,60263⟩⟩, ⟨⟨true,6856⟩,⟨true,6103⟩⟩,
        ⟨⟨false,444⟩,⟨false,1175⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6274866223650⟩,⟨false,6276421993216⟩⟩,
        ⟨⟨true,488628571429⟩,⟨true,488165482005⟩⟩,
        ⟨⟨false,47130158752⟩,⟨false,47197000852⟩⟩, ⟨⟨true,4571459483⟩,⟨true,4562579242⟩⟩,
        ⟨⟨false,470575985⟩,⟨false,471714342⟩⟩, ⟨⟨true,48670188⟩,⟨true,48526563⟩⟩,
        ⟨⟨false,5173540⟩,⟨false,5191948⟩⟩, ⟨⟨true,553644⟩,⟨true,550786⟩⟩,
        ⟨⟨false,59654⟩,⟨false,60626⟩⟩, ⟨⟨true,6897⟩,⟨true,6142⟩⟩,
        ⟨⟨false,448⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6281567942644⟩,⟨false,6283126145994⟩⟩, [
        ⟨⟨false,6257994497059⟩,⟨false,6259568473392⟩⟩,
        ⟨⟨true,485600339151⟩,⟨true,485136545691⟩⟩,
        ⟨⟨false,46980084921⟩,⟨false,47046908234⟩⟩, ⟨⟨true,4537626171⟩,⟨true,4528755979⟩⟩,
        ⟨⟨false,469080519⟩,⟨false,470217047⟩⟩, ⟨⟨true,48271363⟩,⟨true,48127980⟩⟩,
        ⟨⟨false,5157606⟩,⟨false,5176024⟩⟩, ⟨⟨true,548814⟩,⟨true,545913⟩⟩,
        ⟨⟨false,59458⟩,⟨false,60469⟩⟩, ⟨⟨true,6859⟩,⟨true,6058⟩⟩,
        ⟨⟨false,428⟩,⟨false,1207⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6281567942644⟩,⟨false,6283126145994⟩⟩,
        ⟨⟨true,487872903825⟩,⟨true,487409243115⟩⟩,
        ⟨⟨false,47215496813⟩,⟨false,47282439034⟩⟩, ⟨⟨true,4561807384⟩,⟨true,4552911499⟩⟩,
        ⟨⟨false,471669361⟩,⟨false,472810003⟩⟩, ⟨⟨true,48546159⟩,⟨true,48402182⟩⟩,
        ⟨⟨false,5187613⟩,⟨false,5206108⟩⟩, ⟨⟨true,552066⟩,⟨true,549153⟩⟩,
        ⟨⟨false,59815⟩,⟨false,60835⟩⟩, ⟨⟨true,6900⟩,⟨true,6097⟩⟩,
        ⟨⟨false,432⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5534597856237⟩,⟨false,5541275068938⟩⟩, [
        ⟨⟨false,5499944720355⟩,⟨false,5506627746057⟩⟩,
        ⟨⟨true,616782702370⟩,⟨true,615557928061⟩⟩,
        ⟨⟨false,68986385997⟩,⟨false,69177813296⟩⟩, ⟨⟨true,7769335021⟩,⟨true,7741691672⟩⟩,
        ⟨⟨false,869920700⟩,⟨false,873728688⟩⟩, ⟨⟨true,98386988⟩,⟨true,97878485⟩⟩,
        ⟨⟨false,11026808⟩,⟨false,11093265⟩⟩, ⟨⟨true,1252387⟩,⟨true,1243810⟩⟩,
        ⟨⟨false,140459⟩,⟨false,141580⟩⟩, ⟨⟨true,16042⟩,⟨true,15864⟩⟩,
        ⟨⟨false,1771⟩,⟨false,1839⟩⟩, ⟨⟨true,232⟩,⟨true,178⟩⟩], [
        ⟨⟨false,5534597856237⟩,⟨false,5541275068938⟩⟩,
        ⟨⟨true,620673964306⟩,⟨true,619446753981⟩⟩,
        ⟨⟨false,69423370269⟩,⟨false,69615422935⟩⟩, ⟨⟨true,7818612838⟩,⟨true,7790859039⟩⟩,
        ⟨⟨false,875459856⟩,⟨false,879284866⟩⟩, ⟨⟨true,99014256⟩,⟨true,98503306⟩⟩,
        ⟨⟨false,11097375⟩,⟨false,11164171⟩⟩, ⟨⟨true,1260408⟩,⟨true,1251791⟩⟩,
        ⟨⟨false,141361⟩,⟨false,142489⟩⟩, ⟨⟨true,16146⟩,⟨true,15967⟩⟩,
        ⟨⟨false,1785⟩,⟨false,1855⟩⟩, ⟨⟨true,235⟩,⟨true,178⟩⟩, ⟨⟨true,3⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9019994913703⟩,⟨false,9030359653872⟩⟩, [
        ⟨⟨false,8968746210565⟩,⟨false,8979123834117⟩⟩,
        ⟨⟨true,955761557023⟩,⟨true,953890498851⟩⟩,
        ⟨⟨false,102045074819⟩,⟨false,102328042672⟩⟩,
        ⟨⟨true,11017020625⟩,⟨true,10977592916⟩⟩, ⟨⟨false,1187214511⟩,⟨false,1192459396⟩⟩,
        ⟨⟨true,129721583⟩,⟨true,129043837⟩⟩, ⟨⟨false,14093081⟩,⟨false,14179029⟩⟩,
        ⟨⟨true,1556787⟩,⟨true,1545976⟩⟩, ⟨⟨false,170269⟩,⟨false,171671⟩⟩,
        ⟨⟨true,19042⟩,⟨true,18788⟩⟩, ⟨⟨false,2037⟩,⟨false,2161⟩⟩, ⟨⟨true,288⟩,⟨true,180⟩⟩], [
        ⟨⟨false,9019994913703⟩,⟨false,9030359653872⟩⟩,
        ⟨⟨true,961277987509⟩,⟨true,959403770150⟩⟩,
        ⟨⟨false,102641344093⟩,⟨false,102925149167⟩⟩,
        ⟨⟨true,11081978791⟩,⟨true,11042405771⟩⟩, ⟨⟨false,1194293006⟩,⟨false,1199559746⟩⟩,
        ⟨⟨true,130501171⟩,⟨true,129820359⟩⟩, ⟨⟨false,14178625⟩,⟨false,14264985⟩⟩,
        ⟨⟨true,1566299⟩,⟨true,1555436⟩⟩, ⟨⟨false,171317⟩,⟨false,172728⟩⟩,
        ⟨⟨true,19159⟩,⟨true,18906⟩⟩, ⟨⟨false,2052⟩,⟨false,2178⟩⟩, ⟨⟨true,291⟩,⟨true,180⟩⟩,
        ⟨⟨true,19⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11195520467772⟩,⟨false,11207864090439⟩⟩, [
        ⟨⟨false,11136747132846⟩,⟨false,11149109097398⟩⟩,
        ⟨⟨true,1136182691617⟩,⟨true,1133977068532⟩⟩,
        ⟨⟨false,117041473178⟩,⟨false,117366711831⟩⟩,
        ⟨⟨true,12273645397⟩,⟨true,12229462680⟩⟩, ⟨⟨false,1291970253⟩,⟨false,1297717656⟩⟩,
        ⟨⟨true,138559287⟩,⟨true,137830419⟩⟩, ⟨⟨false,14831756⟩,⟨false,14922798⟩⟩,
        ⟨⟨true,1619538⟩,⟨true,1608199⟩⟩, ⟨⟨false,175502⟩,⟨false,176997⟩⟩,
        ⟨⟨true,19517⟩,⟨true,19207⟩⟩, ⟨⟨false,2049⟩,⟨false,2223⟩⟩, ⟨⟨true,320⟩,⟨true,164⟩⟩], [
        ⟨⟨false,11195520467772⟩,⟨false,11207864090439⟩⟩,
        ⟨⟨true,1142327427207⟩,⟨true,1140118485710⟩⟩,
        ⟨⟨false,117690305728⟩,⟨false,118016447337⟩⟩,
        ⟨⟨true,12343022437⟩,⟨true,12298684415⟩⟩, ⟨⟨false,1299419406⟩,⟨false,1305189888⟩⟩,
        ⟨⟨true,139370243⟩,⟨true,138638170⟩⟩, ⟨⟨false,14919937⟩,⟨false,15011406⟩⟩,
        ⟨⟨true,1629274⟩,⟨true,1617884⟩⟩, ⟨⟨false,176569⟩,⟨false,178071⟩⟩,
        ⟨⟨true,19635⟩,⟨true,19328⟩⟩, ⟨⟨false,2064⟩,⟨false,2240⟩⟩, ⟨⟨true,323⟩,⟨true,164⟩⟩,
        ⟨⟨true,35⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12541448553104⟩,⟨false,12554816834583⟩⟩, [
        ⟨⟨false,12479502062645⟩,⟨false,12492892167496⟩⟩,
        ⟨⟨true,1228345814054⟩,⟨true,1225969764208⟩⟩,
        ⟨⟨false,123367341803⟩,⟨false,123711340614⟩⟩,
        ⟨⟨true,12712016332⟩,⟨true,12666041411⟩⟩, ⟨⟨false,1322207343⟩,⟨false,1328114166⟩⟩,
        ⟨⟨true,140674283⟩,⟨true,139931799⟩⟩, ⟨⟨false,14978266⟩,⟨false,15070467⟩⟩,
        ⟨⟨true,1629900⟩,⟨true,1618429⟩⟩, ⟨⟨false,176197⟩,⟨false,177747⟩⟩,
        ⟨⟨true,19592⟩,⟨true,19233⟩⟩, ⟨⟨false,2033⟩,⟨false,2255⟩⟩, ⟨⟨true,352⟩,⟨true,148⟩⟩], [
        ⟨⟨false,12541448553104⟩,⟨false,12554816834583⟩⟩,
        ⟨⟨true,1234709555188⟩,⟨true,1232330177396⟩⟩,
        ⟨⟨false,124031341938⟩,⟨false,124376262053⟩⟩,
        ⟨⟨true,12782450017⟩,⟨true,12736317257⟩⟩, ⟨⟨false,1329729994⟩,⟨false,1335660163⟩⟩,
        ⟨⟨true,141490406⟩,⟨true,140744692⟩⟩, ⟨⟨false,15066805⟩,⟨false,15159438⟩⟩,
        ⟨⟨true,1639659⟩,⟨true,1628140⟩⟩, ⟨⟨false,177266⟩,⟨false,178823⟩⟩,
        ⟨⟨true,19710⟩,⟨true,19354⟩⟩, ⟨⟨false,2048⟩,⟨false,2272⟩⟩, ⟨⟨true,355⟩,⟨true,148⟩⟩,
        ⟨⟨true,51⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13366774044184⟩,⟨false,13380648306283⟩⟩, [
        ⟨⟨false,13303620656671⟩,⟨false,13317518657024⟩⟩,
        ⟨⟨true,1272826932783⟩,⟨true,1270365313596⟩⟩,
        ⟨⟨false,125773474319⟩,⟨false,126125361100⟩⟩,
        ⟨⟨true,12843802637⟩,⟨true,12797215203⟩⟩, ⟨⟨false,1329398924⟩,⟨false,1335349656⟩⟩,
        ⟨⟨true,141073713⟩,⟨true,140328194⟩⟩, ⟨⟨false,15000213⟩,⟨false,15092646⟩⟩,
        ⟨⟨true,1631158⟩,⟨true,1619630⟩⟩, ⟨⟨false,176241⟩,⟨false,177841⟩⟩,
        ⟨⟨true,19624⟩,⟨true,19217⟩⟩, ⟨⟨false,2017⟩,⟨false,2287⟩⟩, ⟨⟨true,384⟩,⟨true,132⟩⟩], [
        ⟨⟨false,13366774044184⟩,⟨false,13380648306283⟩⟩,
        ⟨⟨true,1279256457360⟩,⟨true,1276791522639⟩⟩,
        ⟨⟨false,126441081718⟩,⟨false,126793894301⟩⟩,
        ⟨⟨true,12914435699⟩,⟨true,12867689889⟩⟩, ⟨⟨false,1336932593⟩,⟨false,1342906717⟩⟩,
        ⟨⟨true,141890456⟩,⟨true,141141701⟩⟩, ⟨⟨false,15088788⟩,⟨false,15181651⟩⟩,
        ⟨⟨true,1640920⟩,⟨true,1629342⟩⟩, ⟨⟨false,177310⟩,⟨false,178918⟩⟩,
        ⟨⟨true,19742⟩,⟨true,19338⟩⟩, ⟨⟨false,2032⟩,⟨false,2304⟩⟩, ⟨⟨true,387⟩,⟨true,132⟩⟩,
        ⟨⟨true,67⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13868393529076⟩,⟨false,13882500997478⟩⟩, [
        ⟨⟨false,13804850257957⟩,⟨false,13818982367744⟩⟩,
        ⟨⟨true,1292490605160⟩,⟨true,1289986359061⟩⟩,
        ⟨⟨false,126550490640⟩,⟨false,126905442127⟩⟩,
        ⟨⟨true,12875092207⟩,⟨true,12828324850⟩⟩, ⟨⟨false,1330657291⟩,⟨false,1336617729⟩⟩,
        ⟨⟨true,141125614⟩,⟨true,140379565⟩⟩, ⟨⟨false,15002306⟩,⟨false,15094809⟩⟩,
        ⟨⟨true,1631270⟩,⟨true,1619694⟩⟩, ⟨⟨false,176225⟩,⟨false,177873⟩⟩,
        ⟨⟨true,19656⟩,⟨true,19201⟩⟩, ⟨⟨false,2001⟩,⟨false,2319⟩⟩, ⟨⟨true,416⟩,⟨true,116⟩⟩], [
        ⟨⟨false,13868393529076⟩,⟨false,13882500997478⟩⟩,
        ⟨⟨true,1298935732437⟩,⟨true,1296428177827⟩⟩,
        ⟨⟨false,127218729444⟩,⟨false,127574607666⟩⟩,
        ⟨⟨true,12945751143⟩,⟨true,12898825322⟩⟩, ⟨⟨false,1338192020⟩,⟨false,1344175860⟩⟩,
        ⟨⟨true,141942401⟩,⟨true,141193116⟩⟩, ⟨⟨false,15090882⟩,⟨false,15183817⟩⟩,
        ⟨⟨true,1641032⟩,⟨true,1629406⟩⟩, ⟨⟨false,177294⟩,⟨false,178950⟩⟩,
        ⟨⟨true,19774⟩,⟨true,19322⟩⟩, ⟨⟨false,2016⟩,⟨false,2336⟩⟩, ⟨⟨true,419⟩,⟨true,116⟩⟩,
        ⟨⟨true,83⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14170576002080⟩,⟨false,14184779207693⟩⟩, [
        ⟨⟨false,14106940101666⟩,⟨false,14121168288135⟩⟩,
        ⟨⟨true,1299863957735⟩,⟨true,1297338386068⟩⟩,
        ⟨⟨false,126734862089⟩,⟨false,127090846226⟩⟩,
        ⟨⟨true,12879880039⟩,⟨true,12833072668⟩⟩, ⟨⟨false,1330782368⟩,⟨false,1336744262⟩⟩,
        ⟨⟨true,141129040⟩,⟨true,140382906⟩⟩, ⟨⟨false,15002373⟩,⟨false,15094926⟩⟩,
        ⟨⟨true,1631302⟩,⟨true,1619678⟩⟩, ⟨⟨false,176209⟩,⟨false,177905⟩⟩,
        ⟨⟨true,19688⟩,⟨true,19185⟩⟩, ⟨⟨false,1985⟩,⟨false,2351⟩⟩, ⟨⟨true,448⟩,⟨true,100⟩⟩], [
        ⟨⟨false,14170576002080⟩,⟨false,14184779207693⟩⟩,
        ⟨⟨true,1306311468488⟩,⟨true,1303782589995⟩⟩,
        ⟨⟨false,127403163734⟩,⟨false,127760074747⟩⟩,
        ⟨⟨true,12950540670⟩,⟨true,12903574828⟩⟩, ⟨⟨false,1338317142⟩,⟨false,1344302438⟩⟩,
        ⟨⟨true,141945830⟩,⟨true,141196457⟩⟩, ⟨⟨false,15090949⟩,⟨false,15183934⟩⟩,
        ⟨⟨true,1641064⟩,⟨true,1629390⟩⟩, ⟨⟨false,177278⟩,⟨false,178982⟩⟩,
        ⟨⟨true,19806⟩,⟨true,19306⟩⟩, ⟨⟨false,2000⟩,⟨false,2368⟩⟩, ⟨⟨true,451⟩,⟨true,100⟩⟩,
        ⟨⟨true,99⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14351006470778⟩,⟨false,14365240133978⟩⟩, [
        ⟨⟨false,14287360786024⟩,⟨false,14301619499956⟩⟩,
        ⟨⟨true,1301578937887⟩,⟨true,1299042449544⟩⟩,
        ⟨⟨false,126754243089⟩,⟨false,127110461279⟩⟩,
        ⟨⟨true,12880126938⟩,⟨true,12833315180⟩⟩, ⟨⟨false,1330785556⟩,⟨false,1336747563⟩⟩,
        ⟨⟨true,141129113⟩,⟨true,140382931⟩⟩, ⟨⟨false,15002357⟩,⟨false,15094958⟩⟩,
        ⟨⟨true,1631334⟩,⟨true,1619662⟩⟩, ⟨⟨false,176193⟩,⟨false,177937⟩⟩,
        ⟨⟨true,19720⟩,⟨true,19169⟩⟩, ⟨⟨false,1969⟩,⟨false,2383⟩⟩, ⟨⟨true,480⟩,⟨true,84⟩⟩], [
        ⟨⟨false,14351006470778⟩,⟨false,14365240133978⟩⟩,
        ⟨⟨true,1308026570991⟩,⟨true,1305486775829⟩⟩,
        ⟨⟨false,127422546348⟩,⟨false,127779691428⟩⟩,
        ⟨⟨true,12950787589⟩,⟨true,12903817361⟩⟩, ⟨⟨false,1338320330⟩,⟨false,1344305739⟩⟩,
        ⟨⟨true,141945903⟩,⟨true,141196482⟩⟩, ⟨⟨false,15090933⟩,⟨false,15183966⟩⟩,
        ⟨⟨true,1641096⟩,⟨true,1629374⟩⟩, ⟨⟨false,177262⟩,⟨false,179014⟩⟩,
        ⟨⟨true,19838⟩,⟨true,19290⟩⟩, ⟨⟨false,1984⟩,⟨false,2400⟩⟩, ⟨⟨true,483⟩,⟨true,84⟩⟩,
        ⟨⟨true,115⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14457780621223⟩,⟨false,14472031308834⟩⟩, [
        ⟨⟨false,14394132318390⟩,⟨false,14408408084550⟩⟩,
        ⟨⟨true,1300994447518⟩,⟨true,1298451704242⟩⟩,
        ⟨⟨false,126759412892⟩,⟨false,127115707921⟩⟩,
        ⟨⟨true,12880075527⟩,⟨true,12833262644⟩⟩, ⟨⟨false,1330786087⟩,⟨false,1336748153⟩⟩,
        ⟨⟨true,141129126⟩,⟨true,140382896⟩⟩, ⟨⟨false,15002341⟩,⟨false,15094990⟩⟩,
        ⟨⟨true,1631351⟩,⟨true,1619631⟩⟩, ⟨⟨false,176177⟩,⟨false,177969⟩⟩,
        ⟨⟨true,19737⟩,⟨true,19138⟩⟩, ⟨⟨false,1953⟩,⟨false,2415⟩⟩, ⟨⟨true,497⟩,⟨true,53⟩⟩], [
        ⟨⟨false,14457780621223⟩,⟨false,14472031308834⟩⟩,
        ⟨⟨true,1307442054515⟩,⟨true,1304896004661⟩⟩,
        ⟨⟨false,127427716431⟩,⟨false,127784938348⟩⟩,
        ⟨⟨true,12950736174⟩,⟨true,12903764822⟩⟩, ⟨⟨false,1338320861⟩,⟨false,1344306329⟩⟩,
        ⟨⟨true,141945916⟩,⟨true,141196447⟩⟩, ⟨⟨false,15090917⟩,⟨false,15183998⟩⟩,
        ⟨⟨true,1641113⟩,⟨true,1629343⟩⟩, ⟨⟨false,177246⟩,⟨false,179046⟩⟩,
        ⟨⟨true,19855⟩,⟨true,19259⟩⟩, ⟨⟨false,1968⟩,⟨false,2432⟩⟩, ⟨⟨true,500⟩,⟨true,53⟩⟩,
        ⟨⟨true,131⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14520403303692⟩,⟨false,14534673902526⟩⟩, [
        ⟨⟨false,14456741138961⟩,⟨false,14471036888361⟩⟩,
        ⟨⟨true,1299708858665⟩,⟨true,1297162003705⟩⟩,
        ⟨⟨false,126786982196⟩,⟨false,127143435067⟩⟩,
        ⟨⟨true,12879460523⟩,⟨true,12832642413⟩⟩, ⟨⟨false,1330800272⟩,⟨false,1336762531⟩⟩,
        ⟨⟨true,141128813⟩,⟨true,140382529⟩⟩, ⟨⟨false,15002328⟩,⟨false,15095025⟩⟩,
        ⟨⟨true,1631367⟩,⟨true,1619599⟩⟩, ⟨⟨false,176161⟩,⟨false,178001⟩⟩,
        ⟨⟨true,19753⟩,⟨true,19106⟩⟩, ⟨⟨false,1937⟩,⟨false,2447⟩⟩, ⟨⟨true,513⟩,⟨true,21⟩⟩], [
        ⟨⟨false,14520403303692⟩,⟨false,14534673902526⟩⟩,
        ⟨⟨true,1306156156394⟩,⟨true,1303605995697⟩⟩,
        ⟨⟨false,127455292879⟩,⟨false,127812672636⟩⟩,
        ⟨⟨true,12950121002⟩,⟨true,12903144421⟩⟩, ⟨⟨false,1338335051⟩,⟨false,1344320714⟩⟩,
        ⟨⟨true,141945603⟩,⟨true,141196080⟩⟩, ⟨⟨false,15090904⟩,⟨false,15184033⟩⟩,
        ⟨⟨true,1641129⟩,⟨true,1629311⟩⟩, ⟨⟨false,177230⟩,⟨false,179078⟩⟩,
        ⟨⟨true,19871⟩,⟨true,19227⟩⟩, ⟨⟨false,1952⟩,⟨false,2464⟩⟩, ⟨⟨true,516⟩,⟨true,21⟩⟩,
        ⟨⟨true,147⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14556806704785⟩,⟨false,14571094815343⟩⟩, [
        ⟨⟨false,14493120956479⟩,⟨false,14507434290451⟩⟩,
        ⟨⟨true,1298410995649⟩,⟨true,1295861320262⟩⟩,
        ⟨⟨false,126833968793⟩,⟨false,127190604873⟩⟩,
        ⟨⟨true,12877734705⟩,⟨true,12830907061⟩⟩, ⟨⟨false,1330864526⟩,⟨false,1336827286⟩⟩,
        ⟨⟨true,141126410⟩,⟨true,140380057⟩⟩, ⟨⟨false,15002395⟩,⟨false,15095141⟩⟩,
        ⟨⟨true,1631383⟩,⟨true,1619567⟩⟩, ⟨⟨false,176145⟩,⟨false,178033⟩⟩,
        ⟨⟨true,19769⟩,⟨true,19074⟩⟩, ⟨⟨false,1921⟩,⟨false,2479⟩⟩, ⟨⟨true,529⟩,⟨false,11⟩⟩], [
        ⟨⟨false,14556806704785⟩,⟨false,14571094815343⟩⟩,
        ⟨⟨true,1304857427228⟩,⟨true,1302304447215⟩⟩,
        ⟨⟨false,127502311738⟩,⟨false,127859874709⟩⟩,
        ⟨⟨true,12948393968⟩,⟨true,12901407847⟩⟩, ⟨⟨false,1338399351⟩,⟨false,1344385517⟩⟩,
        ⟨⟨true,141943198⟩,⟨true,141193606⟩⟩, ⟨⟨false,15090971⟩,⟨false,15184149⟩⟩,
        ⟨⟨true,1641145⟩,⟨true,1629279⟩⟩, ⟨⟨false,177214⟩,⟨false,179110⟩⟩,
        ⟨⟨true,19887⟩,⟨true,19195⟩⟩, ⟨⟨false,1936⟩,⟨false,2496⟩⟩, ⟨⟨true,532⟩,⟨false,11⟩⟩,
        ⟨⟨true,163⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14577781465008⟩,⟨false,14592083182286⟩⟩, [
        ⟨⟨false,14514068295000⟩,⟨false,14528395291994⟩⟩,
        ⟨⟨true,1297344805057⟩,⟨true,1294793151261⟩⟩,
        ⟨⟨false,126888632081⟩,⟨false,127245442185⟩⟩,
        ⟨⟨true,12874911557⟩,⟨true,12828071330⟩⟩, ⟨⟨false,1331011367⟩,⟨false,1336974999⟩⟩,
        ⟨⟨true,141118740⟩,⟨true,140372288⟩⟩, ⟨⟨false,15002777⟩,⟨false,15095574⟩⟩,
        ⟨⟨true,1631386⟩,⟨true,1619522⟩⟩, ⟨⟨false,176129⟩,⟨false,178065⟩⟩,
        ⟨⟨true,19785⟩,⟨true,19042⟩⟩, ⟨⟨false,1905⟩,⟨false,2511⟩⟩, ⟨⟨true,545⟩,⟨false,43⟩⟩], [
        ⟨⟨false,14577781465008⟩,⟨false,14592083182286⟩⟩,
        ⟨⟨true,1303789820466⟩,⟨true,1301234863020⟩⟩,
        ⟨⟨false,127557048697⟩,⟨false,127914785732⟩⟩,
        ⟨⟨true,12945566960⟩,⟨true,12898568250⟩⟩, ⟨⟨false,1338546395⟩,⟨false,1344533436⟩⟩,
        ⟨⟨true,141935517⟩,⟨true,141185825⟩⟩, ⟨⟨false,15091354⟩,⟨false,15184583⟩⟩,
        ⟨⟨true,1641148⟩,⟨true,1629234⟩⟩, ⟨⟨false,177198⟩,⟨false,179142⟩⟩,
        ⟨⟨true,19903⟩,⟨true,19163⟩⟩, ⟨⟨false,1920⟩,⟨false,2528⟩⟩, ⟨⟨true,548⟩,⟨false,43⟩⟩,
        ⟨⟨true,179⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14589759809463⟩,⟨false,14604071360657⟩⟩, [
        ⟨⟨false,14526020249472⟩,⟨false,14540357117144⟩⟩,
        ⟨⟨true,1296553564583⟩,⟨true,1294000492391⟩⟩,
        ⟨⟨false,126941241045⟩,⟨false,127298201508⟩⟩,
        ⟨⟨true,12871398271⟩,⟨true,12824544250⟩⟩, ⟨⟨false,1331247001⟩,⟨false,1337211831⟩⟩,
        ⟨⟨true,141102888⟩,⟨true,140356296⟩⟩, ⟨⟨false,15003827⟩,⟨false,15096678⟩⟩,
        ⟨⟨true,1631337⟩,⟨true,1619425⟩⟩, ⟨⟨false,176113⟩,⟨false,178097⟩⟩,
        ⟨⟨true,19801⟩,⟨true,19010⟩⟩, ⟨⟨false,1889⟩,⟨false,2543⟩⟩, ⟨⟨true,561⟩,⟨false,75⟩⟩], [
        ⟨⟨false,14589759809463⟩,⟨false,14604071360657⟩⟩,
        ⟨⟨true,1302996817592⟩,⟨true,1300440442392⟩⟩,
        ⟨⟨false,127609775868⟩,⟨false,127967663350⟩⟩,
        ⟨⟨true,12942045713⟩,⟨true,12895033192⟩⟩, ⟨⟨false,1338782569⟩,⟨false,1344770809⟩⟩,
        ⟨⟨true,141919628⟩,⟨true,141169795⟩⟩, ⟨⟨false,15092409⟩,⟨false,15185689⟩⟩,
        ⟨⟨true,1641099⟩,⟨true,1629136⟩⟩, ⟨⟨false,177182⟩,⟨false,179174⟩⟩,
        ⟨⟨true,19919⟩,⟨true,19131⟩⟩, ⟨⟨false,1904⟩,⟨false,2560⟩⟩, ⟨⟨true,564⟩,⟨false,75⟩⟩,
        ⟨⟨true,195⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14596539991248⟩,⟨false,14610858307818⟩⟩, [
        ⟨⟨false,14532777797897⟩,⟨false,14547121451413⟩⟩,
        ⟨⟨true,1296002254016⟩,⟨true,1293448169832⟩⟩,
        ⟨⟨false,126986349679⟩,⟨false,127343432606⟩⟩,
        ⟨⟨true,12867696743⟩,⟨true,12820829227⟩⟩, ⟨⟨false,1331551620⟩,⟨false,1337517861⟩⟩,
        ⟨⟨true,141077769⟩,⟨true,140330991⟩⟩, ⟨⟨false,15005884⟩,⟨false,15098797⟩⟩,
        ⟨⟨true,1631188⟩,⟨true,1619226⟩⟩, ⟨⟨false,176103⟩,⟨false,178135⟩⟩,
        ⟨⟨true,19817⟩,⟨true,18978⟩⟩, ⟨⟨false,1873⟩,⟨false,2575⟩⟩, ⟨⟨true,577⟩,⟨false,107⟩⟩], [
        ⟨⟨false,14596539991248⟩,⟨false,14610858307818⟩⟩,
        ⟨⟨true,1302443649707⟩,⟨true,1299886262573⟩⟩,
        ⟨⟨false,127655037354⟩,⟨false,128013047445⟩⟩,
        ⟨⟨true,12938331569⟩,⟨true,12891305529⟩⟩, ⟨⟨false,1339088233⟩,⟨false,1345077888⟩⟩,
        ⟨⟨true,141894422⟩,⟨true,141144404⟩⟩, ⟨⟨false,15094473⟩,⟨false,15187814⟩⟩,
        ⟨⟨true,1640950⟩,⟨true,1628936⟩⟩, ⟨⟨false,177172⟩,⟨false,179212⟩⟩,
        ⟨⟨true,19935⟩,⟨true,19099⟩⟩, ⟨⟨false,1888⟩,⟨false,2592⟩⟩, ⟨⟨true,580⟩,⟨false,107⟩⟩,
        ⟨⟨true,211⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14600343904670⟩,⟨false,14614666707001⟩⟩, [
        ⟨⟨false,14536563774996⟩,⟨false,14550911923455⟩⟩,
        ⟨⟨true,1295634839580⟩,⟨true,1293080046773⟩⟩,
        ⟨⟨false,127022079835⟩,⟨false,127379258802⟩⟩,
        ⟨⟨true,12864214927⟩,⟨true,12817335169⟩⟩, ⟨⟨false,1331891613⟩,⟨false,1337859354⟩⟩,
        ⟨⟨true,141044521⟩,⟨true,140297528⟩⟩, ⟨⟨false,15009123⟩,⟨false,15102102⟩⟩,
        ⟨⟨true,1630892⟩,⟨true,1618879⟩⟩, ⟨⟨false,176110⟩,⟨false,178191⟩⟩,
        ⟨⟨true,19833⟩,⟨true,18946⟩⟩, ⟨⟨false,1857⟩,⟨false,2607⟩⟩, ⟨⟨true,593⟩,⟨false,139⟩⟩], [
        ⟨⟨false,14600343904670⟩,⟨false,14614666707001⟩⟩,
        ⟨⟨true,1302074487354⟩,⟨true,1299516391146⟩⟩,
        ⟨⟨false,127690938199⟩,⟨false,128049044510⟩⟩,
        ⟨⟨true,12934833051⟩,⟨true,12887794738⟩⟩, ⟨⟨false,1339429864⟩,⟨false,1345421022⟩⟩,
        ⟨⟨true,141861013⟩,⟨true,141110776⟩⟩, ⟨⟨false,15097727⟩,⟨false,15191136⟩⟩,
        ⟨⟨true,1640651⟩,⟨true,1628588⟩⟩, ⟨⟨false,177180⟩,⟨false,179268⟩⟩,
        ⟨⟨true,19951⟩,⟨true,19067⟩⟩, ⟨⟨false,1872⟩,⟨false,2624⟩⟩, ⟨⟨true,596⟩,⟨false,139⟩⟩,
        ⟨⟨true,227⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14602459169037⟩,⟨false,14616784859286⟩⟩, [
        ⟨⟨false,14538665635169⟩,⟨false,14553016673873⟩⟩,
        ⟨⟨true,1295398199201⟩,⟨true,1292842920783⟩⟩,
        ⟨⟨false,127048763749⟩,⟨false,127406015897⟩⟩,
        ⟨⟨true,12861201351⟩,⟨true,12814311121⟩⟩, ⟨⟨false,1332232472⟩,⟨false,1338201680⟩⟩,
        ⟨⟨true,141005927⟩,⟨true,140258696⟩⟩, ⟨⟨false,15013481⟩,⟨false,15106534⟩⟩,
        ⟨⟨true,1630418⟩,⟨true,1618355⟩⟩, ⟨⟨false,176143⟩,⟨false,178272⟩⟩,
        ⟨⟨true,19849⟩,⟨true,18914⟩⟩, ⟨⟨false,1841⟩,⟨false,2639⟩⟩, ⟨⟨true,609⟩,⟨false,171⟩⟩], [
        ⟨⟨false,14602459169037⟩,⟨false,14616784859286⟩⟩,
        ⟨⟨true,1301836333120⟩,⟨true,1299277750505⟩⟩,
        ⟨⟨false,127717793354⟩,⟨false,128075973058⟩⟩,
        ⟨⟨true,12931800075⟩,⟨true,12884751253⟩⟩, ⟨⟨false,1339772925⟩,⟨false,1345765557⟩⟩,
        ⟨⟨true,141822167⟩,⟨true,141071694⟩⟩, ⟨⟨false,15102115⟩,⟨false,15195594⟩⟩,
        ⟨⟨true,1640174⟩,⟨true,1628060⟩⟩, ⟨⟨false,177213⟩,⟨false,179349⟩⟩,
        ⟨⟨true,19967⟩,⟨true,19035⟩⟩, ⟨⟨false,1856⟩,⟨false,2656⟩⟩, ⟨⟨true,612⟩,⟨false,171⟩⟩,
        ⟨⟨true,243⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,431950996626⟩,⟨true,422133928521⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,431950996626⟩,⟨true,422133928521⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z34B0
