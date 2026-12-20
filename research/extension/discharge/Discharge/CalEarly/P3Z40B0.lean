import Discharge.CalEarly.P3Z40D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z40B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z40D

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

private def midA : Iv := ⟨⟨false,22497446444820⟩,⟨false,22499484334260⟩⟩
private def halfA : Iv := ⟨⟨false,4009287024058⟩,⟨false,4009350209275⟩⟩
private def midB : Iv := ⟨⟨false,30639394348647⟩,⟨false,30640444885976⟩⟩
private def halfB : Iv := ⟨⟨false,4131610342440⟩,⟨false,4132660879769⟩⟩
private def midDiff : Iv := ⟨⟨true,8141947903829⟩,⟨true,8140960551713⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135866627246⟩,⟨true,4135814202550⟩⟩,
    ⟨⟨false,131963297058⟩,⟨false,131964219696⟩⟩, ⟨⟨false,1171395306⟩,⟨false,1171486130⟩⟩,
    ⟨⟨true,13623558⟩,⟨true,13623434⟩⟩, ⟨⟨true,1039855⟩,⟨true,1039763⟩⟩,
    ⟨⟨false,10961⟩,⟨false,10965⟩⟩, ⟨⟨false,1344⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135813000101⟩,⟨false,4135867865605⟩⟩,
    ⟨⟨false,131386182131⟩,⟨false,131422180833⟩⟩, ⟨⟨false,1447785195⟩,⟨false,1448453551⟩⟩,
    ⟨⟨true,12277352⟩,⟨true,12264888⟩⟩, ⟨⟨true,1292110⟩,⟨true,1290857⟩⟩,
    ⟨⟨false,5385⟩,⟨false,5407⟩⟩, ⟨⟨false,1971⟩,⟨false,1979⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1791829182762⟩,⟨false,1792416367949⟩⟩, [
        ⟨⟨false,1780595841151⟩,⟨false,1781188338974⟩⟩,
        ⟨⟨true,199628517408⟩,⟨true,199470368431⟩⟩,
        ⟨⟨false,22376328169⟩,⟨false,22404592596⟩⟩, ⟨⟨true,2517957328⟩,⟨true,2513574299⟩⟩,
        ⟨⟨false,282736090⟩,⟨false,283367955⟩⟩, ⟨⟨true,31932846⟩,⟨true,31845678⟩⟩,
        ⟨⟨false,3591623⟩,⟨false,3603321⟩⟩, ⟨⟨true,407146⟩,⟨true,405584⟩⟩,
        ⟨⟨false,45847⟩,⟨false,46076⟩⟩, ⟨⟨true,5241⟩,⟨true,5170⟩⟩,
        ⟨⟨false,565⟩,⟨false,618⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1791829182762⟩,⟨false,1792416367949⟩⟩,
        ⟨⟨true,200890399597⟩,⟨true,200732240528⟩⟩,
        ⟨⟨false,22518269333⟩,⟨false,22546604597⟩⟩, ⟨⟨true,2533960851⟩,⟨true,2529561828⟩⟩,
        ⟨⟨false,284539215⟩,⟨false,285173811⟩⟩, ⟨⟨true,32136884⟩,⟨true,32049308⟩⟩,
        ⟨⟨false,3614646⟩,⟨false,3626406⟩⟩, ⟨⟨true,409762⟩,⟨true,408192⟩⟩,
        ⟨⟨false,46142⟩,⟨false,46371⟩⟩, ⟨⟨true,5276⟩,⟨true,5203⟩⟩,
        ⟨⟨false,569⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3099924996084⟩,⟨false,3100891224866⟩⟩, [
        ⟨⟨false,3082470127660⟩,⟨false,3083445548654⟩⟩,
        ⟨⟨true,326677160937⟩,⟨true,326414633200⟩⟩,
        ⟨⟨false,34777217561⟩,⟨false,34822393003⟩⟩, ⟨⟨true,3733898334⟩,⟨true,3727186818⟩⟩,
        ⟨⟨false,401719069⟩,⟨false,402646894⟩⟩, ⟨⟨true,43654466⟩,⟨true,43531397⟩⟩,
        ⟨⟨false,4741299⟩,⟨false,4757239⟩⟩, ⟨⟨true,520950⟩,⟨true,518872⟩⟩,
        ⟨⟨false,57010⟩,⟨false,57335⟩⟩, ⟨⟨true,6377⟩,⟨true,6252⟩⟩,
        ⟨⟨false,649⟩,⟨false,754⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3099924996084⟩,⟨false,3100891224866⟩⟩,
        ⟨⟨true,328547875960⟩,⟨true,328285379419⟩⟩,
        ⟨⟨false,34978853414⟩,⟨false,35024129617⟩⟩, ⟨⟨true,3755771077⟩,⟨true,3749037219⟩⟩,
        ⟨⟨false,404099014⟩,⟨false,405030536⟩⟩, ⟨⟨true,43915482⟩,⟨true,43791872⟩⟩,
        ⟨⟨false,4769931⟩,⟨false,4785953⟩⟩, ⟨⟨true,524122⟩,⟨true,522034⟩⟩,
        ⟨⟨false,57364⟩,⟨false,57686⟩⟩, ⟨⟨true,6418⟩,⟨true,6290⟩⟩,
        ⟨⟨false,656⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4046981334404⟩,⟨false,4048186107955⟩⟩, [
        ⟨⟨false,4026263774280⟩,⟨false,4027480394610⟩⟩,
        ⟨⟨true,405008530308⟩,⟨true,404677428187⟩⟩,
        ⟨⟨false,41283661905⟩,⟨false,41338694492⟩⟩, ⟨⟨true,4277360626⟩,⟨true,4269471212⟩⟩,
        ⟨⟨false,447028370⟩,⟨false,448085247⟩⟩, ⟨⟨true,47462855⟩,⟨true,47326313⟩⟩,
        ⟨⟨false,5059888⟩,⟨false,5077215⟩⟩, ⟨⟨true,547912⟩,⟨true,545669⟩⟩,
        ⟨⟨false,59247⟩,⟨false,59634⟩⟩, ⟨⟨true,6594⟩,⟨true,6417⟩⟩,
        ⟨⟨false,640⟩,⟨false,795⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4046981334404⟩,⟨false,4048186107955⟩⟩,
        ⟨⟨true,407151136621⟩,⟨true,406820107740⟩⟩,
        ⟨⟨false,41508018675⟩,⟨false,41563163891⟩⟩, ⟨⟨true,4301138714⟩,⟨true,4293224645⟩⟩,
        ⟨⟨false,449568085⟩,⟨false,450628971⟩⟩, ⟨⟨true,47737354⟩,⟨true,47600232⟩⟩,
        ⟨⟨false,5089655⟩,⟨false,5107069⟩⟩, ⟨⟨true,551179⟩,⟨true,548924⟩⟩,
        ⟨⟨false,59611⟩,⟨false,59991⟩⟩, ⟨⟨true,6635⟩,⟨true,6457⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4726975807536⟩,⟨false,4728326126941⟩⟩, [
        ⟨⟨false,4704667186080⟩,⟨false,4706031052511⟩⟩,
        ⟨⟨true,451367522641⟩,⟨true,450991444294⟩⟩,
        ⟨⟨false,44457528406⟩,⟨false,44518118898⟩⟩, ⟨⟨true,4496235057⟩,⟨true,4487787304⟩⟩,
        ⟨⟨false,462100203⟩,⟨false,463208205⟩⟩, ⟨⟨true,48511518⟩,⟨true,48370508⟩⟩,
        ⟨⟨false,5132468⟩,⟨false,5150198⟩⟩, ⟨⟨true,553028⟩,⟨true,550712⟩⟩,
        ⟨⟨false,59577⟩,⟨false,60015⟩⟩, ⟨⟨true,6643⟩,⟨true,6418⟩⟩,
        ⟨⟨false,624⟩,⟨false,827⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4726975807536⟩,⟨false,4728326126941⟩⟩,
        ⟨⟨true,453619543315⟩,⟨true,453243566430⟩⟩,
        ⟨⟨false,44689440784⟩,⟨false,44750148275⟩⟩, ⟨⟨true,4520537369⟩,⟨true,4512064212⟩⟩,
        ⟨⟨false,464676309⟩,⟨false,465788407⟩⟩, ⟨⟨true,48788566⟩,⟨true,48646963⟩⟩,
        ⟨⟨false,5162412⟩,⟨false,5180231⟩⟩, ⟨⟨true,556309⟩,⟨true,553981⟩⟩,
        ⟨⟨false,59941⟩,⟨false,60373⟩⟩, ⟨⟨true,6684⟩,⟨true,6458⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5211179680093⟩,⟨false,5212615338572⟩⟩, [
        ⟨⟨false,5188171820116⟩,⟨false,5189622031421⟩⟩,
        ⟨⟨true,477286660595⟩,⟨true,476881061983⟩⟩,
        ⟨⟨false,45852472486⟩,⟨false,45916050720⟩⟩, ⟨⟨true,4572092568⟩,⟨true,4563404055⟩⟩,
        ⟨⟨false,466223226⟩,⟨false,467348852⟩⟩, ⟨⟨true,48738827⟩,⟨true,48596564⟩⟩,
        ⟨⟨false,5144914⟩,⟨false,5162760⟩⟩, ⟨⟨true,553746⟩,⟨true,551378⟩⟩,
        ⟨⟨false,59591⟩,⟨false,60078⟩⟩, ⟨⟨true,6675⟩,⟨true,6402⟩⟩,
        ⟨⟨false,608⟩,⟨false,859⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5211179680093⟩,⟨false,5212615338572⟩⟩,
        ⟨⟨true,479576570844⟩,⟨true,479171088301⟩⟩,
        ⟨⟨false,46086451615⟩,⟨false,46150148304⟩⟩, ⟨⟨true,4596508409⟩,⟨true,4587794286⟩⟩,
        ⟨⟨false,468805583⟩,⟨false,469935320⟩⟩, ⟨⟨true,49016225⟩,⟨true,48873366⟩⟩,
        ⟨⟨false,5174876⟩,⟨false,5192812⟩⟩, ⟨⟨true,557029⟩,⟨true,554648⟩⟩,
        ⟨⟨false,59955⟩,⟨false,60436⟩⟩, ⟨⟨true,6716⟩,⟨true,6442⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5553115376452⟩,⟨false,5554598392807⟩⟩, [
        ⟨⟨false,5529847110919⟩,⟨false,5531345212567⟩⟩,
        ⟨⟨true,490547350622⟩,⟨true,490122299418⟩⟩,
        ⟨⟨false,46371799870⟩,⟨false,46436866423⟩⟩, ⟨⟨true,4592783283⟩,⟨true,4584005534⟩⟩,
        ⟨⟨false,467049250⟩,⟨false,468179753⟩⟩, ⟨⟨true,48772544⟩,⟨true,48630000⟩⟩,
        ⟨⟨false,5146259⟩,⟨false,5164162⟩⟩, ⟨⟨true,553826⟩,⟨true,551409⟩⟩,
        ⟨⟨false,59575⟩,⟨false,60110⟩⟩, ⟨⟨true,6707⟩,⟨true,6386⟩⟩,
        ⟨⟨false,592⟩,⟨false,891⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5553115376452⟩,⟨false,5554598392807⟩⟩,
        ⟨⟨true,492847585282⟩,⟨true,492422655784⟩⟩,
        ⟨⟨false,46606193188⟩,⟨false,46671378620⟩⟩, ⟨⟨true,4617215941⟩,⟨true,4608412535⟩⟩,
        ⟨⟨false,469632291⟩,⟨false,470766910⟩⟩, ⟨⟨true,49049968⟩,⟨true,48906830⟩⟩,
        ⟨⟨false,5176221⟩,⟨false,5194215⟩⟩, ⟨⟨true,557109⟩,⟨true,554679⟩⟩,
        ⟨⟨false,59939⟩,⟨false,60468⟩⟩, ⟨⟨true,6748⟩,⟨true,6426⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5792586929384⟩,⟨false,5794094084291⟩⟩, [
        ⟨⟨false,5769247853663⟩,⟨false,5770770324970⟩⟩,
        ⟨⟨true,496280486778⟩,⟨true,495842522882⟩⟩,
        ⟨⟨false,46512845736⟩,⟨false,46578552438⟩⟩, ⟨⟨true,4596384564⟩,⟨true,4587581955⟩⟩,
        ⟨⟨false,467142138⟩,⟨false,468273556⟩⟩, ⟨⟨true,48775059⟩,⟨true,48632444⟩⟩,
        ⟨⟨false,5146301⟩,⟨false,5164253⟩⟩, ⟨⟨true,553858⟩,⟨true,551393⟩⟩,
        ⟨⟨false,59559⟩,⟨false,60142⟩⟩, ⟨⟨true,6739⟩,⟨true,6370⟩⟩,
        ⟨⟨false,576⟩,⟨false,923⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5792586929384⟩,⟨false,5794094084291⟩⟩,
        ⟨⟨true,498582515537⟩,⟨true,498144674604⟩⟩,
        ⟨⟨false,46747285694⟩,⟨false,46813111362⟩⟩, ⟨⟨true,4620818464⟩,⟨true,4611990189⟩⟩,
        ⟨⟨false,469725215⟩,⟨false,470860747⟩⟩, ⟨⟨true,49052483⟩,⟨true,48909274⟩⟩,
        ⟨⟨false,5176263⟩,⟨false,5194306⟩⟩, ⟨⟨true,557141⟩,⟨true,554663⟩⟩,
        ⟨⟨false,59923⟩,⟨false,60500⟩⟩, ⟨⟨true,6780⟩,⟨true,6410⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5958911620425⟩,⟨false,5960429278070⟩⟩, [
        ⟨⟨false,5935564256288⟩,⟨false,5937097284529⟩⟩,
        ⟨⟨true,497780411245⟩,⟨true,497333786557⟩⟩,
        ⟨⟨false,46529277596⟩,⟨false,46595164592⟩⟩, ⟨⟨true,4596588344⟩,⟨true,4587782422⟩⟩,
        ⟨⟨false,467144713⟩,⟨false,468276223⟩⟩, ⟨⟨true,48775122⟩,⟨true,48632458⟩⟩,
        ⟨⟨false,5146285⟩,⟨false,5164285⟩⟩, ⟨⟨true,553890⟩,⟨true,551377⟩⟩,
        ⟨⟨false,59543⟩,⟨false,60174⟩⟩, ⟨⟨true,6771⟩,⟨true,6354⟩⟩,
        ⟨⟨false,560⟩,⟨false,955⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5958911620425⟩,⟨false,5960429278070⟩⟩,
        ⟨⟨true,500082541073⟩,⟨true,499636039340⟩⟩,
        ⟨⟨false,46763718862⟩,⟨false,46829724828⟩⟩, ⟨⟨true,4621022262⟩,⟨true,4612190673⟩⟩,
        ⟨⟨false,469727790⟩,⟨false,470863414⟩⟩, ⟨⟨true,49052546⟩,⟨true,48909288⟩⟩,
        ⟨⟨false,5176247⟩,⟨false,5194338⟩⟩, ⟨⟨true,557173⟩,⟨true,554647⟩⟩,
        ⟨⟨false,59907⟩,⟨false,60532⟩⟩, ⟨⟨true,6812⟩,⟨true,6394⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6073474715605⟩,⟨false,6074999565608⟩⟩, [
        ⟨⟨false,6050124206178⟩,⟨false,6051664454478⟩⟩,
        ⟨⟨true,497095708003⟩,⟨true,496643188583⟩⟩,
        ⟨⟨false,46535500459⟩,⟨false,46601467182⟩⟩, ⟨⟨true,4596524502⟩,⟨true,4587717365⟩⟩,
        ⟨⟨false,467145397⟩,⟨false,468276966⟩⟩, ⟨⟨true,48775135⟩,⟨true,48632423⟩⟩,
        ⟨⟨false,5146269⟩,⟨false,5164317⟩⟩, ⟨⟨true,553907⟩,⟨true,551346⟩⟩,
        ⟨⟨false,59527⟩,⟨false,60206⟩⟩, ⟨⟨true,6788⟩,⟨true,6323⟩⟩,
        ⟨⟨false,544⟩,⟨false,987⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6073474715605⟩,⟨false,6074999565608⟩⟩,
        ⟨⟨true,499397805470⟩,⟨true,498945409277⟩⟩,
        ⟨⟨false,46769942078⟩,⟨false,46836027776⟩⟩, ⟨⟨true,4620958416⟩,⟨true,4612125612⟩⟩,
        ⟨⟨false,469728474⟩,⟨false,470864158⟩⟩, ⟨⟨true,49052559⟩,⟨true,48909253⟩⟩,
        ⟨⟨false,5176231⟩,⟨false,5194370⟩⟩, ⟨⟨true,557190⟩,⟨true,554616⟩⟩,
        ⟨⟨false,59891⟩,⟨false,60564⟩⟩, ⟨⟨true,6829⟩,⟨true,6363⟩⟩,
        ⟨⟨false,551⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6151730575222⟩,⟨false,6153263625058⟩⟩, [
        ⟨⟨false,6128361932602⟩,⟨false,6129910458550⟩⟩,
        ⟨⟨true,495449712612⟩,⟨true,494993116142⟩⟩,
        ⟨⟨false,46571602779⟩,⟨false,46637732291⟩⟩, ⟨⟨true,4595702383⟩,⟨true,4586889546⟩⟩,
        ⟨⟨false,467164732⟩,⟨false,468296508⟩⟩, ⟨⟨true,48774691⟩,⟨true,48631927⟩⟩,
        ⟨⟨false,5146259⟩,⟨false,5164355⟩⟩, ⟨⟨true,553923⟩,⟨true,551314⟩⟩,
        ⟨⟨false,59511⟩,⟨false,60238⟩⟩, ⟨⟨true,6804⟩,⟨true,6291⟩⟩,
        ⟨⟨false,528⟩,⟨false,1019⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6151730575222⟩,⟨false,6153263625058⟩⟩,
        ⟨⟨true,497751397017⟩,⟨true,497294924815⟩⟩,
        ⟨⟨false,46806054119⟩,⟨false,46872302604⟩⟩, ⟨⟨true,4620136064⟩,⟨true,4611297557⟩⟩,
        ⟨⟨false,469747813⟩,⟨false,470883705⟩⟩, ⟨⟨true,49052115⟩,⟨true,48908757⟩⟩,
        ⟨⟨false,5176221⟩,⟨false,5194408⟩⟩, ⟨⟨true,557206⟩,⟨true,554584⟩⟩,
        ⟨⟨false,59875⟩,⟨false,60596⟩⟩, ⟨⟨true,6845⟩,⟨true,6331⟩⟩,
        ⟨⟨false,535⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6204743557999⟩,⟨false,6206284405731⟩⟩, [
        ⟨⟨false,6181339659928⟩,⟨false,6182896074353⟩⟩,
        ⟨⟨true,493533727952⟩,⟨true,493074274124⟩⟩,
        ⟨⟨false,46641900583⟩,⟨false,46708225693⟩⟩, ⟨⟨true,4593086808⟩,⟨true,4584263292⟩⟩,
        ⟨⟨false,467263337⟩,⟨false,468395699⟩⟩, ⟨⟨true,48770949⟩,⟨true,48628111⟩⟩,
        ⟨⟨false,5146380⟩,⟨false,5164525⟩⟩, ⟨⟨true,553939⟩,⟨true,551282⟩⟩,
        ⟨⟨false,59495⟩,⟨false,60270⟩⟩, ⟨⟨true,6820⟩,⟨true,6259⟩⟩,
        ⟨⟨false,512⟩,⟨false,1051⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6204743557999⟩,⟨false,6206284405731⟩⟩,
        ⟨⟨true,495834100597⟩,⟨true,495374772704⟩⟩,
        ⟨⟨false,46876401397⟩,⟨false,46942845470⟩⟩, ⟨⟨true,4617518598⟩,⟨true,4608669412⟩⟩,
        ⟨⟨false,469846491⟩,⟨false,470982968⟩⟩, ⟨⟨true,49048370⟩,⟨true,48904939⟩⟩,
        ⟨⟨false,5176342⟩,⟨false,5194578⟩⟩, ⟨⟨true,557222⟩,⟨true,554552⟩⟩,
        ⟨⟨false,59859⟩,⟨false,60628⟩⟩, ⟨⟨true,6861⟩,⟨true,6299⟩⟩,
        ⟨⟨false,519⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6240359206792⟩,⟨false,6241906811380⟩⟩, [
        ⟨⟨false,6216907937891⟩,⟨false,6218471192871⟩⟩,
        ⟨⟨true,491706992814⟩,⟨true,491245513555⟩⟩,
        ⟨⟨false,46736396606⟩,⟨false,46802916136⟩⟩, ⟨⟨true,4588163400⟩,⟨true,4579325358⟩⟩,
        ⟨⟨false,467521642⟩,⟨false,468655037⟩⟩, ⟨⟨true,48757324⟩,⟨true,48614377⟩⟩,
        ⟨⟨false,5147081⟩,⟨false,5165279⟩⟩, ⟨⟨true,553924⟩,⟨true,551219⟩⟩,
        ⟨⟨false,59479⟩,⟨false,60302⟩⟩, ⟨⟨true,6836⟩,⟨true,6227⟩⟩,
        ⟨⟨false,496⟩,⟨false,1083⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6240359206792⟩,⟨false,6241906811380⟩⟩,
        ⟨⟨true,494004897459⟩,⟨true,493543546048⟩⟩,
        ⟨⟨false,46971026917⟩,⟨false,47037665419⟩⟩, ⟨⟨true,4612588349⟩,⟨true,4603724628⟩⟩,
        ⟨⟨false,470105157⟩,⟨false,471242670⟩⟩, ⟨⟨true,49034729⟩,⟨true,48891184⟩⟩,
        ⟨⟨false,5177043⟩,⟨false,5195334⟩⟩, ⟨⟨true,557207⟩,⟨true,554489⟩⟩,
        ⟨⟨false,59843⟩,⟨false,60660⟩⟩, ⟨⟨true,6877⟩,⟨true,6267⟩⟩,
        ⟨⟨false,503⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6264088932827⟩,⟨false,6265642058089⟩⟩, [
        ⟨⟨false,6240584764769⟩,⟨false,6242153608917⟩⟩,
        ⟨⟨true,490129742858⟩,⟨true,489666815563⟩⟩,
        ⟨⟨false,46841918648⟩,⟨false,46908613977⟩⟩, ⟨⟨true,4581073069⟩,⟨true,4572218147⟩⟩,
        ⟨⟨false,468000094⟩,⟨false,469134991⟩⟩, ⟨⟨true,48724922⟩,⟨true,48581807⟩⟩,
        ⟨⟨false,5149260⟩,⟨false,5167519⟩⟩, ⟨⟨true,553797⟩,⟨true,551044⟩⟩,
        ⟨⟨false,59465⟩,⟨false,60336⟩⟩, ⟨⟨true,6852⟩,⟨true,6195⟩⟩,
        ⟨⟨false,480⟩,⟨false,1115⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6264088932827⟩,⟨false,6265642058089⟩⟩,
        ⟨⟨true,492424093151⟩,⟨true,491961295514⟩⟩,
        ⟨⟨false,47076788816⟩,⟨false,47143603160⟩⟩, ⟨⟨true,4605481763⟩,⟨true,4596601149⟩⟩,
        ⟨⟨false,470584713⟩,⟨false,471723731⟩⟩, ⟨⟨true,49002253⟩,⟨true,48858539⟩⟩,
        ⟨⟨false,5179231⟩,⟨false,5197579⟩⟩, ⟨⟨true,557080⟩,⟨true,554313⟩⟩,
        ⟨⟨false,59829⟩,⟨false,60694⟩⟩, ⟨⟨true,6893⟩,⟨true,6235⟩⟩,
        ⟨⟨false,487⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6279768635825⟩,⟨false,6281326086972⟩⟩, [
        ⟨⟨false,6256211708424⟩,⟨false,6257784929986⟩⟩,
        ⟨⟨true,488849326684⟩,⟨true,488385349032⟩⟩,
        ⟨⟨false,46947131024⟩,⟨false,47013976778⟩⟩, ⟨⟨true,4572402688⟩,⟨true,4563530201⟩⟩,
        ⟨⟨false,468716659⟩,⟨false,469853438⟩⟩, ⟨⟨true,48665553⟩,⟨true,48522204⟩⟩,
        ⟨⟨false,5154172⟩,⟨false,5172496⟩⟩, ⟨⟨true,553409⟩,⟨true,550607⟩⟩,
        ⟨⟨false,59476⟩,⟨false,60395⟩⟩, ⟨⟨true,6868⟩,⟨true,6163⟩⟩,
        ⟨⟨false,464⟩,⟨false,1147⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6279768635825⟩,⟨false,6281326086972⟩⟩,
        ⟨⟨true,491139329112⟩,⟨true,490675482797⟩⟩,
        ⟨⟨false,47182360518⟩,⟨false,47249325378⟩⟩, ⟨⟨true,4596781600⟩,⟨true,4587883401⟩⟩,
        ⟨⟨false,471303750⟩,⟨false,472444657⟩⟩, ⟨⟨true,48942680⟩,⟨true,48798729⟩⟩,
        ⟨⟨false,5184160⟩,⟨false,5202574⟩⟩, ⟨⟨true,556691⟩,⟨true,553873⟩⟩,
        ⟨⟨false,59840⟩,⟨false,60753⟩⟩, ⟨⟨true,6909⟩,⟨true,6203⟩⟩,
        ⟨⟨false,471⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6290043502204⟩,⟨false,6291604235602⟩⟩, [
        ⟨⟨false,6266437883946⟩,⟨false,6268014423931⟩⟩,
        ⟨⟨true,487854121106⟩,⟨true,487389367821⟩⟩,
        ⟨⟨false,47044181718⟩,⟨false,47111151590⟩⟩, ⟨⟨true,4562918971⟩,⟨true,4554029511⟩⟩,
        ⟨⟨false,469645312⟩,⟨false,470784225⟩⟩, ⟨⟨true,48574452⟩,⟨true,48430806⟩⟩,
        ⟨⟨false,5163106⟩,⟨false,5181510⟩⟩, ⟨⟨true,552552⟩,⟨true,549698⟩⟩,
        ⟨⟨false,59539⟩,⟨false,60506⟩⟩, ⟨⟨true,6884⟩,⟨true,6131⟩⟩,
        ⟨⟨false,448⟩,⟨false,1179⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6290043502204⟩,⟨false,6291604235602⟩⟩,
        ⟨⟨true,490139365397⟩,⟨true,489674744678⟩⟩,
        ⟨⟨false,47279877132⟩,⟨false,47346966237⟩⟩, ⟨⟨true,4587252166⟩,⟨true,4578336958⟩⟩,
        ⟨⟨false,472236898⟩,⟨false,473379945⟩⟩, ⟨⟨true,48851135⟩,⟨true,48706886⟩⟩,
        ⟨⟨false,5193141⟩,⟨false,5211630⟩⟩, ⟨⟨true,555828⟩,⟨true,552956⟩⟩,
        ⟨⟨false,59903⟩,⟨false,60864⟩⟩, ⟨⟨true,6925⟩,⟨true,6171⟩⟩,
        ⟨⟨false,455⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6296720908086⟩,⟨false,6298284067445⟩⟩, [
        ⟨⟨false,6273072867756⟩,⟨false,6274651857436⟩⟩,
        ⟨⟨true,487105930718⟩,⟨true,486640607186⟩⟩,
        ⟨⟨false,47128680768⟩,⟨false,47195750278⟩⟩, ⟨⟨true,4553361161⟩,⟨true,4544456152⟩⟩,
        ⟨⟨false,470728074⟩,⟨false,471869259⟩⟩, ⟨⟨true,48451617⟩,⟨true,48307622⟩⟩,
        ⟨⟨false,5177043⟩,⟨false,5195534⟩⟩, ⟨⟨true,550987⟩,⟨true,548078⟩⟩,
        ⟨⟨false,59695⟩,⟨false,60712⟩⟩, ⟨⟨true,6887⟩,⟨true,6086⟩⟩,
        ⟨⟨false,432⟩,⟨false,1211⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6296720908086⟩,⟨false,6298284067445⟩⟩,
        ⟨⟨true,489386376466⟩,⟨true,488921186185⟩⟩,
        ⟨⟨false,47364919790⟩,⟨false,47432108716⟩⟩, ⟨⟨true,4577632676⟩,⟨true,4568701867⟩⟩,
        ⟨⟨false,473326672⟩,⟨false,474471996⟩⟩, ⟨⟨true,48727501⟩,⟨true,48582901⟩⟩,
        ⟨⟨false,5207168⟩,⟨false,5225748⟩⟩, ⟨⟨true,554252⟩,⟨true,551329⟩⟩,
        ⟨⟨false,60061⟩,⟨false,61073⟩⟩, ⟨⟨true,6928⟩,⟨true,6126⟩⟩,
        ⟨⟨false,439⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5485736244544⟩,⟨false,5492351616632⟩⟩, [
        ⟨⟨false,5451612441524⟩,⟨false,5458233219472⟩⟩,
        ⟨⟨true,609364357706⟩,⟨true,608157818575⟩⟩,
        ⟨⟨false,67934691121⟩,⟨false,68122460112⟩⟩, ⟨⟨true,7625812366⟩,⟨true,7598800849⟩⟩,
        ⟨⟨false,851079200⟩,⟨false,854786749⟩⟩, ⟨⟨true,95939609⟩,⟨true,95446234⟩⟩,
        ⟨⟨false,10717728⟩,⟨false,10781990⟩⟩, ⟨⟨true,1213267⟩,⟨true,1205005⟩⟩,
        ⟨⟨false,135633⟩,⟨false,136711⟩⟩, ⟨⟨true,15438⟩,⟨true,15268⟩⟩,
        ⟨⟨false,1699⟩,⟨false,1765⟩⟩, ⟨⟨true,225⟩,⟨true,168⟩⟩], [
        ⟨⟨false,5485736244544⟩,⟨false,5492351616632⟩⟩,
        ⟨⟨true,613183696166⟩,⟨true,611974749951⟩⟩,
        ⟨⟨false,68362197657⟩,⟨false,68550578073⟩⟩, ⟨⟨true,7673863884⟩,⟨true,7646744947⟩⟩,
        ⟨⟨false,856462930⟩,⟨false,860186963⟩⟩, ⟨⟨true,96547276⟩,⟨true,96051544⟩⟩,
        ⟨⟨false,10785873⟩,⟨false,10850451⟩⟩, ⟨⟨true,1220990⟩,⟨true,1212687⟩⟩,
        ⟨⟨false,136497⟩,⟨false,137584⟩⟩, ⟨⟨true,15539⟩,⟨true,15369⟩⟩,
        ⟨⟨false,1708⟩,⟨false,1782⟩⟩, ⟨⟨true,226⟩,⟨true,170⟩⟩, ⟨⟨true,5⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8943818690139⟩,⟨false,8954090896115⟩⟩, [
        ⟨⟨false,8893336991810⟩,⟨false,8903621392199⟩⟩,
        ⟨⟨true,944593389585⟩,⟨true,942749930866⟩⟩,
        ⟨⟨false,100520830720⟩,⟨false,100798420207⟩⟩,
        ⟨⟨true,10816533099⟩,⟨true,10778002885⟩⟩, ⟨⟨false,1161792783⟩,⟨false,1166899790⟩⟩,
        ⟨⟨true,126522990⟩,⟨true,125865351⟩⟩, ⟨⟨false,13700784⟩,⟨false,13783907⟩⟩,
        ⟨⟨true,1508423⟩,⟨true,1498008⟩⟩, ⟨⟨false,164445⟩,⟨false,165792⟩⟩,
        ⟨⟨true,18329⟩,⟨true,18084⟩⟩, ⟨⟨false,1954⟩,⟨false,2072⟩⟩, ⟨⟨true,279⟩,⟨true,169⟩⟩], [
        ⟨⟨false,8943818690139⟩,⟨false,8954090896115⟩⟩,
        ⟨⟨true,950009384538⟩,⟨true,948162800190⟩⟩,
        ⟨⟨false,101104314607⟩,⟨false,101382722821⟩⟩,
        ⟨⟨true,10879888980⟩,⟨true,10841217428⟩⟩, ⟨⟨false,1168674031⟩,⟨false,1173802208⟩⟩,
        ⟨⟨true,127278351⟩,⟨true,126617762⟩⟩, ⟨⟨false,13783405⟩,⟨false,13866904⟩⟩,
        ⟨⟨true,1517581⟩,⟨true,1507117⟩⟩, ⟨⟨false,165451⟩,⟨false,166808⟩⟩,
        ⟨⟨true,18444⟩,⟨true,18201⟩⟩, ⟨⟨false,1965⟩,⟨false,2090⟩⟩, ⟨⟨true,280⟩,⟨true,171⟩⟩,
        ⟨⟨true,21⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11104570417188⟩,⟨false,11116806961572⟩⟩, [
        ⟨⟨false,11046664294545⟩,⟨false,11058918320187⟩⟩,
        ⟨⟨true,1123202467772⟩,⟨true,1121029193035⟩⟩,
        ⟨⟨false,115317897427⟩,⟨false,115636974131⟩⟩,
        ⟨⟨true,12052349970⟩,⟨true,12009170634⟩⟩, ⟨⟨false,1264477448⟩,⟨false,1270074037⟩⟩,
        ⟨⟨true,135157180⟩,⟨true,134449902⟩⟩, ⟨⟨false,14420100⟩,⟨false,14508157⟩⟩,
        ⟨⟨true,1569327⟩,⟨true,1558401⟩⟩, ⟨⟨false,169506⟩,⟨false,170943⟩⟩,
        ⟨⟨true,18786⟩,⟨true,18488⟩⟩, ⟨⟨false,1964⟩,⟨false,2134⟩⟩, ⟨⟨true,311⟩,⟨true,153⟩⟩], [
        ⟨⟨false,11104570417188⟩,⟨false,11116806961572⟩⟩,
        ⟨⟨true,1129236365574⟩,⟨true,1127059804827⟩⟩,
        ⟨⟨false,115952904064⟩,⟨false,116272863878⟩⟩,
        ⟨⟨true,12120022970⟩,⟨true,12076692580⟩⟩, ⟨⟨false,1271719636⟩,⟨false,1277338576⟩⟩,
        ⟨⟨true,135942978⟩,⟨true,135232628⟩⟩, ⟨⟨false,14505274⟩,⟨false,14593718⟩⟩,
        ⟨⟨true,1578701⟩,⟨true,1567726⟩⟩, ⟨⟨false,170532⟩,⟨false,171980⟩⟩,
        ⟨⟨true,18904⟩,⟨true,18605⟩⟩, ⟨⟨false,1975⟩,⟨false,2152⟩⟩, ⟨⟨true,312⟩,⟨true,155⟩⟩,
        ⟨⟨true,37⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12442839664499⟩,⟨false,12456094361164⟩⟩, [
        ⟨⟨false,12381799306347⟩,⟨false,12395074871171⟩⟩,
        ⟨⟨true,1214538623839⟩,⟨true,1212197314524⟩⟩,
        ⟨⟨false,121566335039⟩,⟨false,121903827680⟩⟩,
        ⟨⟨true,12483912062⟩,⟨true,12438979979⟩⟩, ⟨⟨false,1294147320⟩,⟨false,1299899276⟩⟩,
        ⟨⟨true,137225553⟩,⟨true,136505050⟩⟩, ⟨⟨false,14562911⟩,⟨false,14652092⟩⟩,
        ⟨⟨true,1579391⟩,⟨true,1568338⟩⟩, ⟨⟨false,170179⟩,⟨false,171670⟩⟩,
        ⟨⟨true,18860⟩,⟨true,18513⟩⟩, ⟨⟨false,1948⟩,⟨false,2166⟩⟩, ⟨⟨true,343⟩,⟨true,137⟩⟩], [
        ⟨⟨false,12442839664499⟩,⟨false,12456094361164⟩⟩,
        ⟨⟨true,1220788127590⟩,⟨true,1218443521214⟩⟩,
        ⟨⟨false,122216224358⟩,⟨false,122554618091⟩⟩,
        ⟨⟨true,12552618424⟩,⟨true,12507532819⟩⟩, ⟨⟨false,1301461157⟩,⟨false,1307235715⟩⟩,
        ⟨⟨true,138016373⟩,⟨true,137292768⟩⟩, ⟨⟨false,14648437⟩,⟨false,14738006⟩⟩,
        ⟨⟨true,1588791⟩,⟨true,1577689⟩⟩, ⟨⟨false,171205⟩,⟨false,172709⟩⟩,
        ⟨⟨true,18978⟩,⟨true,18630⟩⟩, ⟨⟨false,1959⟩,⟨false,2184⟩⟩, ⟨⟨true,344⟩,⟨true,139⟩⟩,
        ⟨⟨true,53⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13264422259765⟩,⟨false,13278180232452⟩⟩, [
        ⟨⟨false,13202188487496⟩,⟨false,13215969196101⟩⟩,
        ⟨⟨true,1258670426767⟩,⟨true,1256244751829⟩⟩,
        ⟨⟨false,123945652693⟩,⟨false,124290889442⟩⟩,
        ⟨⟨true,12613791532⟩,⟨true,12568260281⟩⟩, ⟨⟨false,1301211520⟩,⟨false,1307006278⟩⟩,
        ⟨⟨true,137616584⟩,⟨true,136893128⟩⟩, ⟨⟨false,14584328⟩,⟨false,14673732⟩⟩,
        ⟨⟨true,1580617⟩,⟨true,1569505⟩⟩, ⟨⟨false,170220⟩,⟨false,171761⟩⟩,
        ⟨⟨true,18892⟩,⟨true,18497⟩⟩, ⟨⟨false,1932⟩,⟨false,2198⟩⟩, ⟨⟨true,375⟩,⟨true,121⟩⟩], [
        ⟨⟨false,13264422259765⟩,⟨false,13278180232452⟩⟩,
        ⟨⟨true,1264984763254⟩,⟨true,1262555802838⟩⟩,
        ⟨⟨false,124599085287⟩,⟨false,124945227542⟩⟩,
        ⟨⟨true,12682693083⟩,⟨true,12637007782⟩⟩, ⟨⟨false,1308536101⟩,⟨false,1314353515⟩⟩,
        ⟨⟨true,138408002⟩,⟨true,137681444⟩⟩, ⟨⟨false,14669885⟩,⟨false,14759680⟩⟩,
        ⟨⟨true,1590017⟩,⟨true,1578859⟩⟩, ⟨⟨false,171246⟩,⟨false,172800⟩⟩,
        ⟨⟨true,19010⟩,⟨true,18614⟩⟩, ⟨⟨false,1943⟩,⟨false,2216⟩⟩, ⟨⟨true,376⟩,⟨true,123⟩⟩,
        ⟨⟨true,69⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13764373976688⟩,⟨false,13778364133583⟩⟩, [
        ⟨⟨false,13701754239172⟩,⟨false,13715768014397⟩⟩,
        ⟨⟨true,1278202511994⟩,⟨true,1275734820035⟩⟩,
        ⟨⟨false,124714886128⟩,⟨false,125063131870⟩⟩,
        ⟨⟨true,12644662152⟩,⟨true,12598954846⟩⟩, ⟨⟨false,1302448929⟩,⟨false,1308253157⟩⟩,
        ⟨⟨true,137667445⟩,⟨true,136943474⟩⟩, ⟨⟨false,14586374⟩,⟨false,14675845⟩⟩,
        ⟨⟨true,1580728⟩,⟨true,1569566⟩⟩, ⟨⟨false,170204⟩,⟨false,171793⟩⟩,
        ⟨⟨true,18924⟩,⟨true,18481⟩⟩, ⟨⟨false,1916⟩,⟨false,2230⟩⟩, ⟨⟨true,407⟩,⟨true,105⟩⟩], [
        ⟨⟨false,13764373976688⟩,⟨false,13778364133583⟩⟩,
        ⟨⟨true,1284532242703⟩,⟨true,1282061271976⟩⟩,
        ⟨⟨false,125368939591⟩,⟨false,125718091757⟩⟩,
        ⟨⟨true,12713589057⟩,⟨true,12667727617⟩⟩, ⟨⟨false,1309774550⟩,⟨false,1315601433⟩⟩,
        ⟨⟨true,138458907⟩,⟨true,137731833⟩⟩, ⟨⟨false,14671932⟩,⟨false,14761796⟩⟩,
        ⟨⟨true,1590128⟩,⟨true,1578920⟩⟩, ⟨⟨false,171230⟩,⟨false,172832⟩⟩,
        ⟨⟨true,19042⟩,⟨true,18598⟩⟩, ⟨⟨false,1927⟩,⟨false,2248⟩⟩, ⟨⟨true,408⟩,⟨true,107⟩⟩,
        ⟨⟨true,85⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14065934159751⟩,⟨false,14080019709316⟩⟩, [
        ⟨⟨false,14003222621770⟩,⟨false,14017332121637⟩⟩,
        ⟨⟨true,1285535193930⟩,⟨true,1283046489957⟩⟩,
        ⟨⟨false,124897617234⟩,⟨false,125246876971⟩⟩,
        ⟨⟨true,12649390829⟩,⟨true,12603644354⟩⟩, ⟨⟨false,1302572047⟩,⟨false,1308377697⟩⟩,
        ⟨⟨true,137670809⟩,⟨true,136946751⟩⟩, ⟨⟨false,14586439⟩,⟨false,14675959⟩⟩,
        ⟨⟨true,1580760⟩,⟨true,1569550⟩⟩, ⟨⟨false,170188⟩,⟨false,171825⟩⟩,
        ⟨⟨true,18956⟩,⟨true,18465⟩⟩, ⟨⟨false,1900⟩,⟨false,2262⟩⟩, ⟨⟨true,439⟩,⟨true,89⟩⟩], [
        ⟨⟨false,14065934159751⟩,⟨false,14080019709316⟩⟩,
        ⟨⟨true,1291867278785⟩,⟨true,1289375297654⟩⟩,
        ⟨⟨false,125551732550⟩,⟨false,125901898857⟩⟩,
        ⟨⟨true,12718319399⟩,⟨true,12672418784⟩⟩, ⟨⟨false,1309897714⟩,⟨false,1315726020⟩⟩,
        ⟨⟨true,138462271⟩,⟨true,137735112⟩⟩, ⟨⟨false,14671997⟩,⟨false,14761910⟩⟩,
        ⟨⟨true,1590160⟩,⟨true,1578904⟩⟩, ⟨⟨false,171214⟩,⟨false,172864⟩⟩,
        ⟨⟨true,19074⟩,⟨true,18582⟩⟩, ⟨⟨false,1911⟩,⟨false,2280⟩⟩, ⟨⟨true,440⟩,⟨true,91⟩⟩,
        ⟨⟨true,101⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14246231380203⟩,⟨false,14260347277509⟩⟩, [
        ⟨⟨false,14183510137181⟩,⟨false,14197650053046⟩⟩,
        ⟨⟨true,1287242419271⟩,⟨true,1284742962857⟩⟩,
        ⟨⟨false,124916843300⟩,⟨false,125266333028⟩⟩,
        ⟨⟨true,12649634858⟩,⟨true,12603884084⟩⟩, ⟨⟨false,1302575188⟩,⟨false,1308380950⟩⟩,
        ⟨⟨true,137670882⟩,⟨true,136946773⟩⟩, ⟨⟨false,14586423⟩,⟨false,14675991⟩⟩,
        ⟨⟨true,1580792⟩,⟨true,1569534⟩⟩, ⟨⟨false,170172⟩,⟨false,171857⟩⟩,
        ⟨⟨true,18988⟩,⟨true,18449⟩⟩, ⟨⟨false,1884⟩,⟨false,2294⟩⟩, ⟨⟨true,471⟩,⟨true,73⟩⟩], [
        ⟨⟨false,14246231380203⟩,⟨false,14260347277509⟩⟩,
        ⟨⟨true,1293574625069⟩,⟨true,1291071891502⟩⟩,
        ⟨⟨false,125570960209⟩,⟨false,125921356518⟩⟩,
        ⟨⟨true,12718563449⟩,⟨true,12672658535⟩⟩, ⟨⟨false,1309900855⟩,⟨false,1315729273⟩⟩,
        ⟨⟨true,138462344⟩,⟨true,137735134⟩⟩, ⟨⟨false,14671981⟩,⟨false,14761942⟩⟩,
        ⟨⟨true,1590192⟩,⟨true,1578888⟩⟩, ⟨⟨false,171198⟩,⟨false,172896⟩⟩,
        ⟨⟨true,19106⟩,⟨true,18566⟩⟩, ⟨⟨false,1895⟩,⟨false,2312⟩⟩, ⟨⟨true,472⟩,⟨true,75⟩⟩,
        ⟨⟨true,117⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14353073641449⟩,⟨false,14367206523110⟩⟩, [
        ⟨⟨false,14290349793281⟩,⟨false,14304506720782⟩⟩,
        ⟨⟨true,1286658950865⟩,⟨true,1284153326666⟩⟩,
        ⟨⟨false,124921988372⟩,⟨false,125271553753⟩⟩,
        ⟨⟨true,12649583844⟩,⟨true,12603831967⟩⟩, ⟨⟨false,1302575713⟩,⟨false,1308381534⟩⟩,
        ⟨⟨true,137670896⟩,⟨true,136946738⟩⟩, ⟨⟨false,14586407⟩,⟨false,14676023⟩⟩,
        ⟨⟨true,1580809⟩,⟨true,1569503⟩⟩, ⟨⟨false,170156⟩,⟨false,171889⟩⟩,
        ⟨⟨true,19005⟩,⟨true,18418⟩⟩, ⟨⟨false,1868⟩,⟨false,2326⟩⟩, ⟨⟨true,488⟩,⟨true,42⟩⟩], [
        ⟨⟨false,14353073641449⟩,⟨false,14367206523110⟩⟩,
        ⟨⟨true,1292991130762⟩,⟨true,1290482229650⟩⟩,
        ⟨⟨false,125576105558⟩,⟨false,125926577519⟩⟩,
        ⟨⟨true,12718512431⟩,⟨true,12672606414⟩⟩, ⟨⟨false,1309901380⟩,⟨false,1315729857⟩⟩,
        ⟨⟨true,138462358⟩,⟨true,137735099⟩⟩, ⟨⟨false,14671965⟩,⟨false,14761974⟩⟩,
        ⟨⟨true,1590209⟩,⟨true,1578857⟩⟩, ⟨⟨false,171182⟩,⟨false,172928⟩⟩,
        ⟨⟨true,19123⟩,⟨true,18535⟩⟩, ⟨⟨false,1879⟩,⟨false,2344⟩⟩, ⟨⟨true,489⟩,⟨true,44⟩⟩,
        ⟨⟨true,133⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14415825961751⟩,⟨false,14429978761450⟩⟩, [
        ⟨⟨false,14353088308577⟩,⟨false,14367265224994⟩⟩,
        ⟨⟨true,1285374623590⟩,⟨true,1282864933006⟩⟩,
        ⟨⟨false,124949446229⟩,⟨false,125299167121⟩⟩,
        ⟨⟨true,12648973216⟩,⟨true,12603216203⟩⟩, ⟨⟨false,1302589754⟩,⟨false,1308395768⟩⟩,
        ⟨⟨true,137670588⟩,⟨true,136946375⟩⟩, ⟨⟨false,14586394⟩,⟨false,14676058⟩⟩,
        ⟨⟨true,1580825⟩,⟨true,1569471⟩⟩, ⟨⟨false,170140⟩,⟨false,171921⟩⟩,
        ⟨⟨true,19021⟩,⟨true,18386⟩⟩, ⟨⟨false,1852⟩,⟨false,2358⟩⟩, ⟨⟨true,504⟩,⟨true,10⟩⟩], [
        ⟨⟨false,14415825961751⟩,⟨false,14429978761450⟩⟩,
        ⟨⟨true,1291706496436⟩,⟨true,1289193529765⟩⟩,
        ⟨⟨false,125603570486⟩,⟨false,125954197955⟩⟩,
        ⟨⟨true,12717901636⟩,⟨true,12671990482⟩⟩, ⟨⟨false,1309915427⟩,⟨false,1315744096⟩⟩,
        ⟨⟨true,138462050⟩,⟨true,137734736⟩⟩, ⟨⟨false,14671952⟩,⟨false,14762009⟩⟩,
        ⟨⟨true,1590225⟩,⟨true,1578825⟩⟩, ⟨⟨false,171166⟩,⟨false,172960⟩⟩,
        ⟨⟨true,19139⟩,⟨true,18503⟩⟩, ⟨⟨false,1863⟩,⟨false,2376⟩⟩, ⟨⟨true,505⟩,⟨true,12⟩⟩,
        ⟨⟨true,149⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14452358902072⟩,⟨false,14466529252603⟩⟩, [
        ⟨⟨false,14389597731292⟩,⟨false,14403792270367⟩⟩,
        ⟨⟨true,1284076244400⟩,⟨true,1281563755460⟩⟩,
        ⟨⟨false,124996303142⟩,⟨false,125346205075⟩⟩,
        ⟨⟨true,12647257602⟩,⟨true,12601491200⟩⟩, ⟨⟨false,1302653424⟩,⟨false,1308459934⟩⟩,
        ⟨⟨true,137668217⟩,⟨true,136943933⟩⟩, ⟨⟨false,14586461⟩,⟨false,14676173⟩⟩,
        ⟨⟨true,1580841⟩,⟨true,1569439⟩⟩, ⟨⟨false,170124⟩,⟨false,171953⟩⟩,
        ⟨⟨true,19037⟩,⟨true,18354⟩⟩, ⟨⟨false,1836⟩,⟨false,2390⟩⟩, ⟨⟨true,520⟩,⟨false,22⟩⟩], [
        ⟨⟨false,14452358902072⟩,⟨false,14466529252603⟩⟩,
        ⟨⟨true,1290407256244⟩,⟨true,1287891492315⟩⟩,
        ⟨⟨false,125650459368⟩,⟨false,126001267881⟩⟩,
        ⟨⟨true,12716184819⟩,⟨true,12670264272⟩⟩, ⟨⟨false,1309979143⟩,⟨false,1315808306⟩⟩,
        ⟨⟨true,138459677⟩,⟨true,137732294⟩⟩, ⟨⟨false,14672019⟩,⟨false,14762124⟩⟩,
        ⟨⟨true,1590241⟩,⟨true,1578793⟩⟩, ⟨⟨false,171150⟩,⟨false,172992⟩⟩,
        ⟨⟨true,19155⟩,⟨true,18471⟩⟩, ⟨⟨false,1847⟩,⟨false,2408⟩⟩, ⟨⟨true,521⟩,⟨false,20⟩⟩,
        ⟨⟨true,165⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14473440697060⟩,⟨false,14487624708199⟩⟩, [
        ⟨⟨false,14410652141347⟩,⟨false,14424860396603⟩⟩,
        ⟨⟨true,1283008033684⟩,⟨true,1280493575711⟩⟩,
        ⟨⟨false,125050894691⟩,⟨false,125400969081⟩⟩,
        ⟨⟨true,12644447187⟩,⟨true,12598668361⟩⟩, ⟨⟨false,1302799132⟩,⟨false,1308606501⟩⟩,
        ⟨⟨true,137660632⟩,⟨true,136936246⟩⟩, ⟨⟨false,14586836⟩,⟨false,14676601⟩⟩,
        ⟨⟨true,1580844⟩,⟨true,1569394⟩⟩, ⟨⟨false,170108⟩,⟨false,171985⟩⟩,
        ⟨⟨true,19053⟩,⟨true,18322⟩⟩, ⟨⟨false,1820⟩,⟨false,2422⟩⟩, ⟨⟨true,536⟩,⟨false,54⟩⟩], [
        ⟨⟨false,14473440697060⟩,⟨false,14487624708199⟩⟩,
        ⟨⟨true,1289337635790⟩,⟨true,1286819903780⟩⟩,
        ⟨⟨false,125705124017⟩,⟨false,126056105023⟩⟩,
        ⟨⟨true,12713370588⟩,⟨true,12667437609⟩⟩, ⟨⟨false,1310125053⟩,⟨false,1315955079⟩⟩,
        ⟨⟨true,138452080⟩,⟨true,137724599⟩⟩, ⟨⟨false,14672395⟩,⟨false,14762552⟩⟩,
        ⟨⟨true,1590244⟩,⟨true,1578748⟩⟩, ⟨⟨false,171134⟩,⟨false,173024⟩⟩,
        ⟨⟨true,19171⟩,⟨true,18439⟩⟩, ⟨⟨false,1831⟩,⟨false,2440⟩⟩, ⟨⟨true,537⟩,⟨false,52⟩⟩,
        ⟨⟨true,181⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14485499346290⟩,⟨false,14499693246957⟩⟩, [
        ⟨⟨false,14422684395213⟩,⟨false,14436902576307⟩⟩,
        ⟨⟨true,1282214048523⟩,⟨true,1279698175045⟩⟩,
        ⟨⟨false,125103515703⟩,⟨false,125453739512⟩⟩,
        ⟨⟨true,12640944445⟩,⟨true,12595151961⟩⟩, ⟨⟨false,1303033302⟩,⟨false,1308841854⟩⟩,
        ⟨⟨true,137644932⟩,⟨true,136920404⟩⟩, ⟨⟨false,14587873⟩,⟨false,14677693⟩⟩,
        ⟨⟨true,1580797⟩,⟨true,1569298⟩⟩, ⟨⟨false,170092⟩,⟨false,172017⟩⟩,
        ⟨⟨true,19069⟩,⟨true,18290⟩⟩, ⟨⟨false,1804⟩,⟨false,2454⟩⟩, ⟨⟨true,552⟩,⟨false,86⟩⟩], [
        ⟨⟨false,14485499346290⟩,⟨false,14499693246957⟩⟩,
        ⟨⟨true,1288541893564⟩,⟨true,1286022746668⟩⟩,
        ⟨⟨false,125757862501⟩,⟨false,126108993011⟩⟩,
        ⟨⟨true,12709859958⟩,⟨true,12663913308⟩⟩, ⟨⟨false,1310359755⟩,⟨false,1316190963⟩⟩,
        ⟨⟨true,138436342⟩,⟨true,137708720⟩⟩, ⟨⟨false,14673434⟩,⟨false,14763646⟩⟩,
        ⟨⟨true,1590197⟩,⟨true,1578652⟩⟩, ⟨⟨false,171118⟩,⟨false,173056⟩⟩,
        ⟨⟨true,19187⟩,⟨true,18407⟩⟩, ⟨⟨false,1815⟩,⟨false,2472⟩⟩, ⟨⟨true,553⟩,⟨false,84⟩⟩,
        ⟨⟨true,197⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14492336224686⟩,⟨false,14506536940553⟩⟩, [
        ⟨⟨false,14429498599059⟩,⟨false,14443723615551⟩⟩,
        ⟨⟨true,1281659921063⟩,⟨true,1279143034931⟩⟩,
        ⟨⟨false,125148707561⟩,⟨false,125499053402⟩⟩,
        ⟨⟨true,12637248131⟩,⟨true,12591442251⟩⟩, ⟨⟨false,1303336503⟩,⟨false,1309146455⟩⟩,
        ⟨⟨true,137620010⟩,⟨true,136895302⟩⟩, ⟨⟨false,14589906⟩,⟨false,14679789⟩⟩,
        ⟨⟨true,1580651⟩,⟨true,1569103⟩⟩, ⟨⟨false,170081⟩,⟨false,172055⟩⟩,
        ⟨⟨true,19085⟩,⟨true,18258⟩⟩, ⟨⟨false,1788⟩,⟨false,2486⟩⟩, ⟨⟨true,568⟩,⟨false,118⟩⟩], [
        ⟨⟨false,14492336224686⟩,⟨false,14506536940553⟩⟩,
        ⟨⟨true,1287985911451⟩,⟨true,1285465751947⟩⟩,
        ⟨⟨false,125803206497⟩,⟨false,126154459178⟩⟩,
        ⟨⟨true,12706151127⟩,⟨true,12660191062⟩⟩, ⟨⟨false,1310663990⟩,⟨false,1316496597⟩⟩,
        ⟨⟨true,138411333⟩,⟨true,137683531⟩⟩, ⟨⟨false,14675474⟩,⟨false,14765748⟩⟩,
        ⟨⟨true,1590051⟩,⟨true,1578457⟩⟩, ⟨⟨false,171107⟩,⟨false,173094⟩⟩,
        ⟨⟨true,19203⟩,⟨true,18375⟩⟩, ⟨⟨false,1799⟩,⟨false,2504⟩⟩, ⟨⟨true,569⟩,⟨false,116⟩⟩,
        ⟨⟨true,213⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14496178470656⟩,⟨false,14510383713125⟩⟩, [
        ⟨⟨false,14433322845913⟩,⟨false,14447552398016⟩⟩,
        ⟨⟨true,1281290003380⟩,⟨true,1278772406400⟩⟩,
        ⟨⟨false,125184563794⟩,⟨false,125535005550⟩⟩,
        ⟨⟨true,12633765430⟩,⟨true,12587947370⟩⟩, ⟨⟨false,1303675471⟩,⟨false,1309486914⟩⟩,
        ⟨⟨true,137586969⟩,⟨true,136862046⟩⟩, ⟨⟨false,14593113⟩,⟨false,14683062⟩⟩,
        ⟨⟨true,1580357⟩,⟨true,1568761⟩⟩, ⟨⟨false,170088⟩,⟨false,172110⟩⟩,
        ⟨⟨true,19101⟩,⟨true,18226⟩⟩, ⟨⟨false,1772⟩,⟨false,2518⟩⟩, ⟨⟨true,584⟩,⟨false,150⟩⟩], [
        ⟨⟨false,14496178470656⟩,⟨false,14510383713125⟩⟩,
        ⟨⟨true,1287614245454⟩,⟨true,1285093374641⟩⟩,
        ⟨⟨false,125839232898⟩,⟨false,126190581683⟩⟩,
        ⟨⟨true,12702651830⟩,⟨true,12656679551⟩⟩, ⟨⟨false,1311004583⟩,⟨false,1316838681⟩⟩,
        ⟨⟨true,138378135⟩,⟨true,137650116⟩⟩, ⟨⟨false,14678698⟩,⟨false,14769038⟩⟩,
        ⟨⟨true,1589757⟩,⟨true,1578113⟩⟩, ⟨⟨false,171114⟩,⟨false,173149⟩⟩,
        ⟨⟨true,19219⟩,⟨true,18343⟩⟩, ⟨⟨false,1783⟩,⟨false,2536⟩⟩, ⟨⟨true,585⟩,⟨false,148⟩⟩,
        ⟨⟨true,229⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14498318799901⟩,⟨false,14512526961729⟩⟩, [
        ⟨⟨false,14435449700662⟩,⟨false,14449682174338⟩⟩,
        ⟨⟨true,1281051332990⟩,⟨true,1278533247731⟩⟩,
        ⟨⟨false,125211388492⟩,⟨false,125561903519⟩⟩,
        ⟨⟨true,12630745877⟩,⟨true,12584917371⟩⟩, ⟨⟨false,1304015888⟩,⟨false,1309828791⟩⟩,
        ⟨⟨true,137548550⟩,⟨true,136823391⟩⟩, ⟨⟨false,14597437⟩,⟨false,14687456⟩⟩,
        ⟨⟨true,1579889⟩,⟨true,1568241⟩⟩, ⟨⟨false,170119⟩,⟨false,172191⟩⟩,
        ⟨⟨true,19117⟩,⟨true,18194⟩⟩, ⟨⟨false,1756⟩,⟨false,2550⟩⟩, ⟨⟨true,600⟩,⟨false,182⟩⟩], [
        ⟨⟨false,14498318799901⟩,⟨false,14512526961729⟩⟩,
        ⟨⟨true,1287374058249⟩,⟨true,1284852698358⟩⟩,
        ⟨⟨false,125866228610⟩,⟨false,126217650875⟩⟩,
        ⟨⟨true,12699612966⟩,⟨true,12653630201⟩⟩, ⟨⟨false,1311347186⟩,⟨false,1317182748⟩⟩,
        ⟨⟨true,138339472⟩,⟨true,137611213⟩⟩, ⟨⟨false,14683051⟩,⟨false,14773462⟩⟩,
        ⟨⟨true,1589285⟩,⟨true,1577591⟩⟩, ⟨⟨false,171147⟩,⟨false,173230⟩⟩,
        ⟨⟨true,19235⟩,⟨true,18311⟩⟩, ⟨⟨false,1767⟩,⟨false,2568⟩⟩, ⟨⟨true,601⟩,⟨false,180⟩⟩,
        ⟨⟨true,245⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,314146179365⟩,⟨true,304329111260⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,314146179365⟩,⟨true,304329111260⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z40B0
