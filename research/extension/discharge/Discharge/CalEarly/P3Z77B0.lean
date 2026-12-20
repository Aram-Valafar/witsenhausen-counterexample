import Discharge.CalEarly.P3Z77D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z77B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z77D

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

private def midA : Iv := ⟨⟨false,22648188963265⟩,⟨false,22650227202128⟩⟩
private def halfA : Iv := ⟨⟨false,4013954702914⟩,⟨false,4014017933872⟩⟩
private def midB : Iv := ⟨⟨false,30717099447298⟩,⟨false,30718150182208⟩⟩
private def halfB : Iv := ⟨⟨false,4053905046208⟩,⟨false,4054955781118⟩⟩
private def midDiff : Iv := ⟨⟨true,8068910484036⟩,⟨true,8067922980079⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139755430947⟩,⟨true,4139699994002⟩⟩,
    ⟨⟨false,132031314848⟩,⟨false,132032238947⟩⟩, ⟨⟨false,1178111601⟩,⟨false,1178202450⟩⟩,
    ⟨⟨true,13615350⟩,⟨true,13615222⟩⟩, ⟨⟨true,1046256⟩,⟨true,1046165⟩⟩,
    ⟨⟨false,10907⟩,⟨false,10911⟩⟩, ⟨⟨false,1359⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139701408691⟩,⟨false,4139754052120⟩⟩,
    ⟨⟨false,128724004745⟩,⟨false,128760010394⟩⟩, ⟨⟨false,1398603566⟩,⟨false,1399273035⟩⟩,
    ⟨⟨true,11380520⟩,⟨true,11367955⟩⟩, ⟨⟨true,1202075⟩,⟨true,1200810⟩⟩,
    ⟨⟨false,4312⟩,⟨false,4336⟩⟩, ⟨⟨false,1760⟩,⟨false,1768⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1830867415138⟩,⟨false,1831469678479⟩⟩, [
        ⟨⟨false,1819377483011⟩,⟨false,1819985715043⟩⟩,
        ⟨⟨true,204082496946⟩,⟨true,203915512798⟩⟩,
        ⟨⟨false,22886262390⟩,⟨false,22916326458⟩⟩, ⟨⟨true,2576800518⟩,⟨true,2572122754⟩⟩,
        ⟨⟨false,289464188⟩,⟨false,290139830⟩⟩, ⟨⟨true,32712828⟩,⟨true,32619514⟩⟩,
        ⟨⟨false,3680701⟩,⟨false,3693234⟩⟩, ⟨⟨true,417519⟩,⟨true,415849⟩⟩,
        ⟨⟨false,47031⟩,⟨false,47274⟩⟩, ⟨⟨true,5379⟩,⟨true,5304⟩⟩,
        ⟨⟨false,578⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1830867415138⟩,⟨false,1831469678479⟩⟩,
        ⟨⟨true,205373810171⟩,⟨true,205206844237⟩⟩,
        ⟨⟨false,23031588734⟩,⟨false,23061725668⟩⟩, ⟨⟨true,2593194199⟩,⟨true,2588499611⟩⟩,
        ⟨⟨false,291312135⟩,⟨false,291990660⟩⟩, ⟨⟨true,32922061⟩,⟨true,32828300⟩⟩,
        ⟨⟨false,3704322⟩,⟨false,3716919⟩⟩, ⟨⟨true,420206⟩,⟨true,418523⟩⟩,
        ⟨⟨false,47333⟩,⟨false,47578⟩⟩, ⟨⟨true,5414⟩,⟨true,5341⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3163726705728⟩,⟨false,3164716759793⟩⟩, [
        ⟨⟨false,3145890593735⟩,⟨false,3146890914533⟩⟩,
        ⟨⟨true,333606226372⟩,⟨true,333329006322⟩⟩,
        ⟨⟨false,35534877258⟩,⟨false,35582919023⟩⟩, ⟨⟨true,3817775585⟩,⟨true,3810615575⟩⟩,
        ⟨⟨false,410948788⟩,⟨false,411940399⟩⟩, ⟨⟨true,44688718⟩,⟨true,44557041⟩⟩,
        ⟨⟨false,4855749⟩,⟨false,4872821⟩⟩, ⟨⟨true,533919⟩,⟨true,531695⟩⟩,
        ⟨⟨false,58453⟩,⟨false,58796⟩⟩, ⟨⟨true,6541⟩,⟨true,6413⟩⟩,
        ⟨⟨false,667⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3163726705728⟩,⟨false,3164716759793⟩⟩,
        ⟨⟨true,335518874288⟩,⟨true,335241730522⟩⟩,
        ⟨⟨false,35741156914⟩,⟨false,35789302238⟩⟩, ⟨⟨true,3840165490⟩,⟨true,3832981985⟩⟩,
        ⟨⟨false,413386317⟩,⟨false,414381840⟩⟩, ⟨⟨true,44956223⟩,⟨true,44823961⟩⟩,
        ⟨⟨false,4885112⟩,⟨false,4902265⟩⟩, ⟨⟨true,537177⟩,⟨true,534939⟩⟩,
        ⟨⟨false,58811⟩,⟨false,59158⟩⟩, ⟨⟨true,6582⟩,⟨true,6454⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4125995990669⟩,⟨false,4127229489376⟩⟩, [
        ⟨⟨false,4104840978947⟩,⟨false,4106087654933⟩⟩,
        ⟨⟨true,413241386448⟩,⟨true,412891716583⟩⟩,
        ⟨⟨false,42152966310⟩,⟨false,42211479923⟩⟩, ⟨⟨true,4370916610⟩,⟨true,4362502578⟩⟩,
        ⟨⟨false,457085226⟩,⟨false,458214373⟩⟩, ⟨⟨true,48569354⟩,⟨true,48423305⟩⟩,
        ⟨⟨false,5180499⟩,⟨false,5199055⟩⟩, ⟨⟨true,561423⟩,⟨true,559024⟩⟩,
        ⟨⟨false,60736⟩,⟨false,61139⟩⟩, ⟨⟨true,6762⟩,⟨true,6584⟩⟩,
        ⟨⟨false,659⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4125995990669⟩,⟨false,4127229489376⟩⟩,
        ⟨⟨true,415430750387⟩,⟨true,415081208000⟩⟩,
        ⟨⟨false,42382383211⟩,⟨false,42441012528⟩⟩, ⟨⟨true,4395247885⟩,⟨true,4386807929⟩⟩,
        ⟨⟨false,459685624⟩,⟨false,460819017⟩⟩, ⟨⟨true,48850607⟩,⟨true,48703941⟩⟩,
        ⟨⟨false,5211022⟩,⟨false,5229659⟩⟩, ⟨⟨true,564777⟩,⟨true,562365⟩⟩,
        ⟨⟨false,61103⟩,⟨false,61512⟩⟩, ⟨⟨true,6803⟩,⟨true,6626⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4814955747531⟩,⟨false,4816337428333⟩⟩, [
        ⟨⟨false,4792186725839⟩,⟨false,4793583433151⟩⟩,
        ⟨⟨true,460240325052⟩,⟨true,459843118174⟩⟩,
        ⟨⟨false,45372351645⟩,⟨false,45436764438⟩⟩, ⟨⟨true,4593083386⟩,⟨true,4584075896⟩⟩,
        ⟨⟨false,472390614⟩,⟨false,473574133⟩⟩, ⟨⟨true,49635082⟩,⟨true,49484282⟩⟩,
        ⟨⟨false,5254287⟩,⟨false,5273271⟩⟩, ⟨⟨true,566629⟩,⟨true,564154⟩⟩,
        ⟨⟨false,61073⟩,⟨false,61528⟩⟩, ⟨⟨true,6811⟩,⟨true,6585⟩⟩,
        ⟨⟨false,643⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4814955747531⟩,⟨false,4816337428333⟩⟩,
        ⟨⟨true,462540740574⟩,⟨true,462143693953⟩⟩,
        ⟨⟨false,45609441854⟩,⟨false,45673974806⟩⟩, ⟨⟨true,4617947375⟩,⟨true,4608913172⟩⟩,
        ⟨⟨false,475028013⟩,⟨false,476215868⟩⟩, ⟨⟨true,49918929⟩,⟨true,49767500⟩⟩,
        ⟨⟨false,5284988⟩,⟨false,5304057⟩⟩, ⟨⟨true,569993⟩,⟨true,567506⟩⟩,
        ⟨⟨false,61441⟩,⟨false,61901⟩⟩, ⟨⟨true,6852⟩,⟨true,6627⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5304143974648⟩,⟨false,5305612348736⟩⟩, [
        ⟨⟨false,5280667577502⟩,⟨false,5282152065139⟩⟩,
        ⟨⟨true,486443721323⟩,⟨true,486015304673⟩⟩,
        ⟨⟨false,46783385288⟩,⟨false,46850965382⟩⟩, ⟨⟨true,4669874353⟩,⟨true,4660611472⟩⟩,
        ⟨⟨false,476566270⟩,⟨false,477768479⟩⟩, ⟨⟨true,49865489⟩,⟨true,49713364⟩⟩,
        ⟨⟨false,5266906⟩,⟨false,5286010⟩⟩, ⟨⟨true,567359⟩,⟨true,564830⟩⟩,
        ⟨⟨false,61088⟩,⟨false,61591⟩⟩, ⟨⟨true,6843⟩,⟨true,6569⟩⟩,
        ⟨⟨false,627⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5304143974648⟩,⟨false,5305612348736⟩⟩,
        ⟨⟨true,488782488879⟩,⟨true,488354249075⟩⟩,
        ⟨⟨false,47022568837⟩,⟨false,47090270576⟩⟩, ⟨⟨true,4694853411⟩,⟨true,4685563598⟩⟩,
        ⟨⟨false,479210001⟩,⟨false,480416570⟩⟩, ⟨⟨true,50149690⟩,⟨true,49996935⟩⟩,
        ⟨⟨false,5297627⟩,⟨false,5316816⟩⟩, ⟨⟨true,570723⟩,⟨true,568184⟩⟩,
        ⟨⟨false,61456⟩,⟨false,61964⟩⟩, ⟨⟨true,6884⟩,⟨true,6611⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5648607346400⟩,⟨false,5650123739864⟩⟩, [
        ⟨⟨false,5624868226061⟩,⟨false,5626401305818⟩⟩,
        ⟨⟨true,499812498036⟩,⟨true,499363516449⟩⟩,
        ⟨⟨false,47307262197⟩,⟨false,47376417325⟩⟩, ⟨⟨true,4690764619⟩,⟨true,4681407323⟩⟩,
        ⟨⟨false,477400639⟩,⟨false,478607999⟩⟩, ⟨⟨true,49899577⟩,⟨true,49747159⟩⟩,
        ⟨⟨false,5268266⟩,⟨false,5287428⟩⟩, ⟨⟨true,567441⟩,⟨true,564862⟩⟩,
        ⟨⟨false,61072⟩,⟨false,61623⟩⟩, ⟨⟨true,6875⟩,⟨true,6553⟩⟩,
        ⟨⟨false,611⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5648607346400⟩,⟨false,5650123739864⟩⟩,
        ⟨⟨true,502161688159⟩,⟨true,501712889791⟩⟩,
        ⟨⟨false,47546864181⟩,⟨false,47616141372⟩⟩, ⟨⟨true,4715760676⟩,⟨true,4706376406⟩⟩,
        ⟨⟨false,480045064⟩,⟨false,481256787⟩⟩, ⟨⟨true,50183810⟩,⟨true,50030758⟩⟩,
        ⟨⟨false,5298988⟩,⟨false,5318235⟩⟩, ⟨⟨true,570805⟩,⟨true,568216⟩⟩,
        ⟨⟨false,61440⟩,⟨false,61996⟩⟩, ⟨⟨true,6916⟩,⟨true,6595⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5889151612541⟩,⟨false,5890692453781⟩⟩, [
        ⟨⟨false,5865341234555⟩,⟨false,5866899009981⟩⟩,
        ⟨⟨true,505576685722⟩,⟨true,505114061524⟩⟩,
        ⟨⟨false,47449168278⟩,⟨false,47518999046⟩⟩, ⟨⟨true,4694391820⟩,⟨true,4685008321⟩⟩,
        ⟨⟨false,477494236⟩,⟨false,478702557⟩⟩, ⟨⟨true,49902113⟩,⟨true,49749622⟩⟩,
        ⟨⟨false,5268309⟩,⟨false,5287519⟩⟩, ⟨⟨true,567473⟩,⟨true,564846⟩⟩,
        ⟨⟨false,61056⟩,⟨false,61655⟩⟩, ⟨⟨true,6907⟩,⟨true,6537⟩⟩,
        ⟨⟨false,595⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5889151612541⟩,⟨false,5890692453781⟩⟩,
        ⟨⟨true,507927682470⟩,⟨true,507465242949⟩⟩,
        ⟨⟨false,47688817263⟩,⟨false,47758770187⟩⟩, ⟨⟨true,4719389129⟩,⟨true,4709978650⟩⟩,
        ⟨⟨false,480138694⟩,⟨false,481351382⟩⟩, ⟨⟨true,50186346⟩,⟨true,50033222⟩⟩,
        ⟨⟨false,5299031⟩,⟨false,5318326⟩⟩, ⟨⟨true,570837⟩,⟨true,568200⟩⟩,
        ⟨⟨false,61424⟩,⟨false,62028⟩⟩, ⟨⟨true,6948⟩,⟨true,6579⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6055735072483⟩,⟨false,6057286560739⟩⟩, [
        ⟨⟨false,6031916369263⟩,⟨false,6033484850146⟩⟩,
        ⟨⟨true,507081448359⟩,⟨true,506609686927⟩⟩,
        ⟨⟨false,47465665079⟩,⟨false,47535685026⟩⟩, ⟨⟨true,4694596732⟩,⟨true,4685209761⟩⟩,
        ⟨⟨false,477496826⟩,⟨false,478705243⟩⟩, ⟨⟨true,49902176⟩,⟨true,49749636⟩⟩,
        ⟨⟨false,5268293⟩,⟨false,5287551⟩⟩, ⟨⟨true,567505⟩,⟨true,564830⟩⟩,
        ⟨⟨false,61040⟩,⟨false,61687⟩⟩, ⟨⟨true,6939⟩,⟨true,6521⟩⟩,
        ⟨⟨false,579⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6055735072483⟩,⟨false,6057286560739⟩⟩,
        ⟨⟨true,509432546693⟩,⟨true,508960969949⟩⟩,
        ⟨⟨false,47705315381⟩,⟨false,47775457489⟩⟩, ⟨⟨true,4719594057⟩,⟨true,4710180108⟩⟩,
        ⟨⟨false,480141284⟩,⟨false,481354068⟩⟩, ⟨⟨true,50186409⟩,⟨true,50033236⟩⟩,
        ⟨⟨false,5299015⟩,⟨false,5318358⟩⟩, ⟨⟨true,570869⟩,⟨true,568184⟩⟩,
        ⟨⟨false,61408⟩,⟨false,62060⟩⟩, ⟨⟨true,6980⟩,⟨true,6563⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6170140217061⟩,⟨false,6171698975213⟩⟩, [
        ⟨⟨false,6146318375026⟩,⟨false,6147894155366⟩⟩,
        ⟨⟨true,506398530176⟩,⟨true,505920565476⟩⟩,
        ⟨⟨false,47471871305⟩,⟨false,47541974620⟩⟩, ⟨⟨true,4694533070⟩,⟨true,4685144834⟩⟩,
        ⟨⟨false,477497509⟩,⟨false,478705985⟩⟩, ⟨⟨true,49902189⟩,⟨true,49749601⟩⟩,
        ⟨⟨false,5268277⟩,⟨false,5287583⟩⟩, ⟨⟨true,567522⟩,⟨true,564799⟩⟩,
        ⟨⟨false,61024⟩,⟨false,61719⟩⟩, ⟨⟨true,6956⟩,⟨true,6490⟩⟩,
        ⟨⟨false,563⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6170140217061⟩,⟨false,6171698975213⟩⟩,
        ⟨⟨true,508749596221⟩,⟨true,508271816490⟩⟩,
        ⟨⟨false,47711521960⟩,⟨false,47781747441⟩⟩, ⟨⟨true,4719530390⟩,⟨true,4710115177⟩⟩,
        ⟨⟨false,480141967⟩,⟨false,481354810⟩⟩, ⟨⟨true,50186422⟩,⟨true,50033201⟩⟩,
        ⟨⟨false,5298999⟩,⟨false,5318390⟩⟩, ⟨⟨true,570886⟩,⟨true,568153⟩⟩,
        ⟨⟨false,61392⟩,⟨false,62092⟩⟩, ⟨⟨true,6997⟩,⟨true,6532⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6248057701506⟩,⟨false,6249624692222⟩⟩, [
        ⟨⟨false,6224217798264⟩,⟨false,6225801893182⟩⟩,
        ⟨⟨true,504759596383⟩,⟨true,504277357181⟩⟩,
        ⟨⟨false,47507821312⟩,⟨false,47578095738⟩⟩, ⟨⟨true,4693714330⟩,⟨true,4684320123⟩⟩,
        ⟨⟨false,477516767⟩,⟨false,478725459⟩⟩, ⟨⟨true,49901747⟩,⟨true,49749107⟩⟩,
        ⟨⟨false,5268267⟩,⟨false,5287621⟩⟩, ⟨⟨true,567538⟩,⟨true,564767⟩⟩,
        ⟨⟨false,61008⟩,⟨false,61751⟩⟩, ⟨⟨true,6972⟩,⟨true,6458⟩⟩,
        ⟨⟨false,547⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6248057701506⟩,⟨false,6249624692222⟩⟩,
        ⟨⟨true,507110250967⟩,⟨true,506628197818⟩⟩,
        ⟨⟨false,47747481656⟩,⟨false,47817878243⟩⟩, ⟨⟨true,4718711414⟩,⟨true,4709290230⟩⟩,
        ⟨⟨false,480161230⟩,⟨false,481374289⟩⟩, ⟨⟨true,50185979⟩,⟨true,50032707⟩⟩,
        ⟨⟨false,5298989⟩,⟨false,5318428⟩⟩, ⟨⟨true,570902⟩,⟨true,568121⟩⟩,
        ⟨⟨false,61376⟩,⟨false,62124⟩⟩, ⟨⟨true,7013⟩,⟨true,6500⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6300684765327⟩,⟨false,6302259549089⟩⟩, [
        ⟨⟨false,6276809840078⟩,⟨false,6278401823231⟩⟩,
        ⟨⟨true,502857078267⟩,⟨true,502371857464⟩⟩,
        ⟨⟨false,47577643188⟩,⟨false,47648122368⟩⟩, ⟨⟨true,4691115761⟩,⟨true,4681710373⟩⟩,
        ⟨⟨false,477614760⟩,⟨false,478824058⟩⟩, ⟨⟨true,49898024⟩,⟨true,49745311⟩⟩,
        ⟨⟨false,5268388⟩,⟨false,5287790⟩⟩, ⟨⟨true,567554⟩,⟨true,564735⟩⟩,
        ⟨⟨false,60992⟩,⟨false,61783⟩⟩, ⟨⟨true,6988⟩,⟨true,6426⟩⟩,
        ⟨⟨false,531⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6300684765327⟩,⟨false,6302259549089⟩⟩,
        ⟨⟨true,505206429429⟩,⟨true,504721396426⟩⟩,
        ⟨⟨false,47817352700⟩,⟨false,47887954037⟩⟩, ⟨⟨true,4716110967⟩,⟨true,4706678599⟩⟩,
        ⟨⟨false,480259295⟩,⟨false,481472961⟩⟩, ⟨⟨true,50182256⟩,⟨true,50028910⟩⟩,
        ⟨⟨false,5299110⟩,⟨false,5318597⟩⟩, ⟨⟨true,570918⟩,⟨true,568089⟩⟩,
        ⟨⟨false,61360⟩,⟨false,62156⟩⟩, ⟨⟨true,7029⟩,⟨true,6468⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6335935502694⟩,⟨false,6337517012813⟩⟩, [
        ⟨⟨false,6312013654086⟩,⟨false,6313612451420⟩⟩,
        ⟨⟨true,501048427751⟩,⟨true,500561105141⟩⟩,
        ⟨⟨false,47671236668⟩,⟨false,47741918362⟩⟩, ⟨⟨true,4686237641⟩,⟨true,4676817089⟩⟩,
        ⟨⟨false,477870780⟩,⟨false,479081156⟩⟩, ⟨⟨true,49884517⟩,⟨true,49731690⟩⟩,
        ⟨⟨false,5269085⟩,⟨false,5288538⟩⟩, ⟨⟨true,567539⟩,⟨true,564672⟩⟩,
        ⟨⟨false,60976⟩,⟨false,61815⟩⟩, ⟨⟨true,7004⟩,⟨true,6394⟩⟩,
        ⟨⟨false,515⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6335935502694⟩,⟨false,6337517012813⟩⟩,
        ⟨⟨true,503395333357⟩,⟨true,502908200573⟩⟩,
        ⟨⟨false,47911074545⟩,⟨false,47981878405⟩⟩, ⟨⟨true,4711226064⟩,⟨true,4701778526⟩⟩,
        ⟨⟨false,480515675⟩,⟨false,481730421⟩⟩, ⟨⟨true,50168729⟩,⟨true,50015268⟩⟩,
        ⟨⟨false,5299807⟩,⟨false,5319346⟩⟩, ⟨⟨true,570903⟩,⟨true,568026⟩⟩,
        ⟨⟨false,61344⟩,⟨false,62188⟩⟩, ⟨⟨true,7045⟩,⟨true,6436⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6359351470832⟩,⟨false,6360938457002⟩⟩, [
        ⟨⟨false,6335377375614⟩,⟨false,6336981720869⟩⟩,
        ⟨⟨true,499491399612⟩,⟨true,499002583527⟩⟩,
        ⟨⟨false,47775448430⟩,⟨false,47846312301⟩⟩, ⟨⟨true,4679232478⟩,⟨true,4669794386⟩⟩,
        ⟨⟨false,478343678⟩,⟨false,479555619⟩⟩, ⟨⟨true,49852479⟩,⟨true,49699479⟩⟩,
        ⟨⟨false,5271245⟩,⟨false,5290755⟩⟩, ⟨⟨true,567415⟩,⟨true,564497⟩⟩,
        ⟨⟨false,60962⟩,⟨false,61849⟩⟩, ⟨⟨true,7020⟩,⟨true,6362⟩⟩,
        ⟨⟨false,499⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6359351470832⟩,⟨false,6360938457002⟩⟩,
        ⟨⟨true,501834793266⟩,⟨true,501346168946⟩⟩,
        ⟨⟨false,48015523407⟩,⟨false,48086509473⟩⟩, ⟨⟨true,4704204825⟩,⟨true,4694739737⟩⟩,
        ⟨⟨false,480989665⟩,⟨false,482205978⟩⟩, ⟨⟨true,50136619⟩,⟨true,49982980⟩⟩,
        ⟨⟨false,5301972⟩,⟨false,5321568⟩⟩, ⟨⟨true,570777⟩,⟨true,567851⟩⟩,
        ⟨⟨false,61330⟩,⟨false,62222⟩⟩, ⟨⟨true,7061⟩,⟨true,6404⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6374777028629⟩,⟨false,6376368291006⟩⟩, [
        ⟨⟨false,6350750979214⟩,⟨false,6352359654820⟩⟩,
        ⟨⟨true,498231175678⟩,⟨true,497741282626⟩⟩,
        ⟨⟨false,47879048159⟩,⟨false,47950067086⟩⟩, ⟨⟨true,4670691145⟩,⟨true,4661234909⟩⟩,
        ⟨⟨false,479049894⟩,⟨false,480263789⟩⟩, ⟨⟨true,49793940⟩,⟨true,49640699⟩⟩,
        ⟨⟨false,5276088⟩,⟨false,5295666⟩⟩, ⟨⟨true,567034⟩,⟨true,564064⟩⟩,
        ⟨⟨false,60972⟩,⟨false,61907⟩⟩, ⟨⟨true,7036⟩,⟨true,6330⟩⟩,
        ⟨⟨false,483⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6374777028629⟩,⟨false,6376368291006⟩⟩,
        ⟨⟨true,500570285892⟩,⟨true,500080586407⟩⟩,
        ⟨⟨false,48119477302⟩,⟨false,48190618505⟩⟩, ⟨⟨true,4695634123⟩,⟨true,4686150867⟩⟩,
        ⟨⟨false,481698322⟩,⟨false,482916591⟩⟩, ⟨⟨true,50077878⟩,⟨true,49923994⟩⟩,
        ⟨⟨false,5306835⟩,⟨false,5326498⟩⟩, ⟨⟨true,570392⟩,⟨true,567416⟩⟩,
        ⟨⟨false,61340⟩,⟨false,62280⟩⟩, ⟨⟨true,7077⟩,⟨true,6372⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6384854567486⟩,⟨false,6386449063580⟩⟩, [
        ⟨⟨false,6360780713852⟩,⟨false,6362392661307⟩⟩,
        ⟨⟨true,497254618743⟩,⟨true,496763935959⟩⟩,
        ⟨⟨false,47974326077⟩,⟨false,48045472237⟩⟩, ⟨⟨true,4661376185⟩,⟨true,4651902488⟩⟩,
        ⟨⟨false,479962462⟩,⟨false,481178556⟩⟩, ⟨⟨true,49704376⟩,⟨true,49550828⟩⟩,
        ⟨⟨false,5284879⟩,⟨false,5304531⟩⟩, ⟨⟨true,566188⟩,⟨true,563167⟩⟩,
        ⟨⟨false,61033⟩,⟨false,62016⟩⟩, ⟨⟨true,7052⟩,⟨true,6298⟩⟩,
        ⟨⟨false,467⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6384854567486⟩,⟨false,6386449063580⟩⟩,
        ⟨⟨true,499589055217⟩,⟨true,499098567325⟩⟩,
        ⟨⟨false,48215213097⟩,⟨false,48286481659⟩⟩, ⟨⟨true,4686274211⟩,⟨true,4676773461⟩⟩,
        ⟨⟨false,482615313⟩,⟨false,483835787⟩⟩, ⟨⟨true,49987878⟩,⟨true,49833686⟩⟩,
        ⟨⟨false,5315669⟩,⟨false,5335409⟩⟩, ⟨⟨true,569543⟩,⟨true,566516⟩⟩,
        ⟨⟨false,61401⟩,⟨false,62390⟩⟩, ⟨⟨true,7093⟩,⟨true,6340⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6391383661613⟩,⟨false,6392980539934⟩⟩, [
        ⟨⟨false,6367268284257⟩,⟨false,6368882639119⟩⟩,
        ⟨⟨true,496522680951⟩,⟨true,496031421503⟩⟩,
        ⟨⟨false,48057031498⟩,⟨false,48128279224⟩⟩, ⟨⟨true,4652016515⟩,⟨true,4642526903⟩⟩,
        ⟨⟨false,481023319⟩,⟨false,482241741⟩⟩, ⟨⟨true,49583966⟩,⟨true,49430060⟩⟩,
        ⟨⟨false,5298547⟩,⟨false,5318290⟩⟩, ⟨⟨true,564653⟩,⟨true,561579⟩⟩,
        ⟨⟨false,61187⟩,⟨false,62218⟩⟩, ⟨⟨true,7056⟩,⟨true,6254⟩⟩,
        ⟨⟨false,451⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6391383661613⟩,⟨false,6392980539934⟩⟩,
        ⟨⟨true,498852418120⟩,⟨true,498361354340⟩⟩,
        ⟨⟨false,48298451156⟩,⟨false,48369821460⟩⟩, ⟨⟨true,4676854075⟩,⟨true,4667337364⟩⟩,
        ⟨⟨false,483683043⟩,⟨false,484905852⟩⟩, ⟨⟨true,49866684⟩,⟨true,49712138⟩⟩,
        ⟨⟨false,5329428⟩,⟨false,5349257⟩⟩, ⟨⟨true,567999⟩,⟨true,564915⟩⟩,
        ⟨⟨false,61555⟩,⟨false,62594⟩⟩, ⟨⟨true,7097⟩,⟨true,6295⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5191935418496⟩,⟨false,5198188190341⟩⟩, [
        ⟨⟨false,5160926187722⟩,⟨false,5167183742034⟩⟩,
        ⟨⟨true,565224444626⟩,⟨true,564108640876⟩⟩,
        ⟨⟨false,61742280899⟩,⟨false,61912325586⟩⟩, ⟨⟨true,6790733448⟩,⟨true,6766772685⟩⟩,
        ⟨⟨false,742596408⟩,⟨false,745818272⟩⟩, ⟨⟨true,82019815⟩,⟨true,81599764⟩⟩,
        ⟨⟨false,8978028⟩,⟨false,9031636⟩⟩, ⟨⟨true,995802⟩,⟨true,989039⟩⟩,
        ⟨⟨false,109076⟩,⟨false,109947⟩⟩, ⟨⟨true,12171⟩,⟨true,12027⟩⟩,
        ⟨⟨false,1310⟩,⟨false,1370⟩⟩, ⟨⟨true,173⟩,⟨true,119⟩⟩], [
        ⟨⟨false,5191935418496⟩,⟨false,5198188190341⟩⟩,
        ⟨⟨true,568625135561⟩,⟨true,567507187616⟩⟩,
        ⟨⟨false,62115245720⟩,⟨false,62285822477⟩⟩, ⟨⟨true,6831808308⟩,⟨true,6807756027⟩⟩,
        ⟨⟨false,747105649⟩,⟨false,750341272⟩⟩, ⟨⟨true,82518504⟩,⟨true,82096528⟩⟩,
        ⟨⟨false,9032824⟩,⟨false,9086687⟩⟩, ⟨⟨true,1001889⟩,⟨true,995089⟩⟩,
        ⟨⟨false,109745⟩,⟨false,110618⟩⟩, ⟨⟨true,12248⟩,⟨true,12099⟩⟩,
        ⟨⟨false,1314⟩,⟨false,1377⟩⟩, ⟨⟨true,175⟩,⟨true,122⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8485250139601⟩,⟨false,8494979688426⟩⟩, [
        ⟨⟨false,8439286098970⟩,⟨false,8449026537810⟩⟩,
        ⟨⟨true,878068367053⟩,⟨true,876360523154⟩⟩,
        ⟨⟨false,91536514376⟩,⟨false,91788298124⟩⟩, ⟨⟨true,9648924435⟩,⟨true,9614697432⟩⟩,
        ⟨⟨false,1015294991⟩,⟨false,1019738645⟩⟩, ⟨⟨true,108316996⟩,⟨true,107756449⟩⟩,
        ⟨⟨false,11491142⟩,⟨false,11560549⟩⟩, ⟨⟨true,1239420⟩,⟨true,1230881⟩⟩,
        ⟨⟨false,132371⟩,⟨false,133468⟩⟩, ⟨⟨true,14466⟩,⟨true,14253⟩⟩,
        ⟨⟨false,1501⟩,⟨false,1615⟩⟩, ⟨⟨true,219⟩,⟨true,114⟩⟩], [
        ⟨⟨false,8485250139601⟩,⟨false,8494979688426⟩⟩,
        ⟨⟨true,882899191014⟩,⟨true,881188557590⟩⟩,
        ⟨⟨false,92046358594⟩,⟨false,92298855772⟩⟩, ⟨⟨true,9703157636⟩,⟨true,9668810070⟩⟩,
        ⟨⟨false,1021065702⟩,⟨false,1025527041⟩⟩, ⟨⟨true,108937576⟩,⟨true,108374615⟩⟩,
        ⟨⟨false,11557640⟩,⟨false,11627364⟩⟩, ⟨⟨true,1246642⟩,⟨true,1238062⟩⟩,
        ⟨⟨false,133149⟩,⟨false,134246⟩⟩, ⟨⟨true,14554⟩,⟨true,14336⟩⟩,
        ⟨⟨false,1506⟩,⟨false,1623⟩⟩, ⟨⟨true,221⟩,⟨true,117⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10556578357887⟩,⟨false,10568186933736⟩⟩, [
        ⟨⟨false,10503783551568⟩,⟨false,10515407814292⟩⟩,
        ⟨⟨true,1045822081698⟩,⟨true,1043806077461⟩⟩,
        ⟨⟨false,105151539929⟩,⟨false,105441265155⟩⟩,
        ⟨⟨true,10762854919⟩,⟨true,10724464231⟩⟩, ⟨⟨false,1105971224⟩,⟨false,1110844340⟩⟩,
        ⟨⟨true,115786087⟩,⟨true,115182889⟩⟩, ⟨⟨false,12100761⟩,⟨false,12174323⟩⟩,
        ⟨⟨true,1289986⟩,⟨true,1281023⟩⟩, ⟨⟨false,136486⟩,⟨false,137662⟩⟩,
        ⟨⟨true,14835⟩,⟨true,14573⟩⟩, ⟨⟨false,1504⟩,⟨false,1668⟩⟩, ⟨⟨true,251⟩,⟨true,98⟩⟩], [
        ⟨⟨false,10556578357887⟩,⟨false,10568186933736⟩⟩,
        ⟨⟨true,1051209834147⟩,⟨true,1049190894433⟩⟩,
        ⟨⟨false,105706877760⟩,⟨false,105997373047⟩⟩,
        ⟨⟨true,10820822472⟩,⟨true,10782302861⟩⟩, ⟨⟨false,1112047800⟩,⟨false,1116939604⟩⟩,
        ⟨⟨true,116431944⟩,⟨true,115826216⟩⟩, ⟨⟨false,12169337⟩,⟨false,12243227⟩⟩,
        ⟨⟨true,1297380⟩,⟨true,1288372⟩⟩, ⟨⟨false,137276⟩,⟨false,138456⟩⟩,
        ⟨⟨true,14924⟩,⟨true,14656⟩⟩, ⟨⟨false,1509⟩,⟨false,1676⟩⟩, ⟨⟨true,253⟩,⟨true,101⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11848322020566⟩,⟨false,11860910620123⟩⟩, [
        ⟨⟨false,11792624412690⟩,⟨false,11805231794487⟩⟩,
        ⟨⟨true,1132185630856⟩,⟨true,1130011814066⟩⟩,
        ⟨⟨false,110938974009⟩,⟨false,111245626078⟩⟩,
        ⟨⟨true,11154387476⟩,⟨true,11114419229⟩⟩, ⟨⟨false,1132339457⟩,⟨false,1137349533⟩⟩,
        ⟨⟨true,117586622⟩,⟨true,116972001⟩⟩, ⟨⟨false,12222543⟩,⟨false,12297061⟩⟩,
        ⟨⟨true,1298398⟩,⟨true,1289322⟩⟩, ⟨⟨false,137030⟩,⟨false,138263⟩⟩,
        ⟨⟨true,14898⟩,⟨true,14587⟩⟩, ⟨⟨false,1488⟩,⟨false,1700⟩⟩, ⟨⟨true,283⟩,⟨true,82⟩⟩], [
        ⟨⟨false,11848322020566⟩,⟨false,11860910620123⟩⟩,
        ⟨⟨true,1137768984819⟩,⟨true,1135592221693⟩⟩,
        ⟨⟨false,111507537501⟩,⟨false,111814975542⟩⟩,
        ⟨⟨true,11213254547⟩,⟨true,11173155246⟩⟩, ⟨⟨false,1138477122⟩,⟨false,1143506111⟩⟩,
        ⟨⟨true,118236672⟩,⟨true,117619501⟩⟩, ⟨⟨false,12291408⟩,⟨false,12366250⟩⟩,
        ⟨⟨true,1305811⟩,⟨true,1296690⟩⟩, ⟨⟨false,137823⟩,⟨false,139058⟩⟩,
        ⟨⟨true,14988⟩,⟨true,14670⟩⟩, ⟨⟨false,1493⟩,⟨false,1708⟩⟩, ⟨⟨true,285⟩,⟨true,85⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12647080511673⟩,⟨false,12660156573242⟩⟩, [
        ⟨⟨false,12590269976562⟩,⟨false,12603366538692⟩⟩,
        ⟨⟨true,1174208651575⟩,⟨true,1171955203380⟩⟩,
        ⟨⟨false,113157949364⟩,⟨false,113471755071⟩⟩,
        ⟨⟨true,11273014317⟩,⟨true,11232504081⟩⟩, ⟨⟨false,1138659084⟩,⟨false,1143707082⟩⟩,
        ⟨⟨true,117929216⟩,⟨true,117312034⟩⟩, ⟨⟨false,12240918⟩,⟨false,12315633⟩⟩,
        ⟨⟨true,1299431⟩,⟨true,1290300⟩⟩, ⟨⟨false,137059⟩,⟨false,138342⟩⟩,
        ⟨⟨true,14930⟩,⟨true,14571⟩⟩, ⟨⟨false,1472⟩,⟨false,1732⟩⟩, ⟨⟨true,315⟩,⟨true,66⟩⟩], [
        ⟨⟨false,12647080511673⟩,⟨false,12660156573242⟩⟩,
        ⟨⟨true,1179851220947⟩,⟨true,1177594836576⟩⟩,
        ⟨⟨false,113729682488⟩,⟨false,114044278091⟩⟩,
        ⟨⟨true,11332052397⟩,⟨true,11291410653⟩⟩, ⟨⟨false,1144805970⟩,⟨false,1149872925⟩⟩,
        ⟨⟨true,118579772⟩,⟨true,117960033⟩⟩, ⟨⟨false,12309808⟩,⟨false,12384852⟩⟩,
        ⟨⟨true,1306846⟩,⟨true,1297668⟩⟩, ⟨⟨false,137852⟩,⟨false,139137⟩⟩,
        ⟨⟨true,15020⟩,⟨true,14654⟩⟩, ⟨⟨false,1477⟩,⟨false,1740⟩⟩, ⟨⟨true,317⟩,⟨true,69⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13136821401221⟩,⟨false,13150123691559⟩⟩, [
        ⟨⟨false,13079648383706⟩,⟨false,13092971991344⟩⟩,
        ⟨⟨true,1192943091955⟩,⟨true,1190649793939⟩⟩,
        ⟨⟨false,113880421443⟩,⟨false,114197020562⟩⟩,
        ⟨⟨true,11301403345⟩,⟨true,11260733057⟩⟩, ⟨⟨false,1139773450⟩,⟨false,1144829880⟩⟩,
        ⟨⟨true,117974065⟩,⟨true,117356431⟩⟩, ⟨⟨false,12242681⟩,⟨false,12317461⟩⟩,
        ⟨⟨true,1299529⟩,⟨true,1290347⟩⟩, ⟨⟨false,137043⟩,⟨false,138374⟩⟩,
        ⟨⟨true,14962⟩,⟨true,14555⟩⟩, ⟨⟨false,1456⟩,⟨false,1764⟩⟩, ⟨⟨true,347⟩,⟨true,50⟩⟩], [
        ⟨⟨false,13136821401221⟩,⟨false,13150123691559⟩⟩,
        ⟨⟨true,1198599818366⟩,⟨true,1196303590174⟩⟩,
        ⟨⟨false,114452713674⟩,⟨false,114770103503⟩⟩,
        ⟨⟨true,11360463784⟩,⟨true,11319661912⟩⟩, ⟨⟨false,1145921230⟩,⟨false,1150996623⟩⟩,
        ⟨⟨true,118624659⟩,⟨true,118004466⟩⟩, ⟨⟨false,12311572⟩,⟨false,12386683⟩⟩,
        ⟨⟨true,1306944⟩,⟨true,1297715⟩⟩, ⟨⟨false,137836⟩,⟨false,139169⟩⟩,
        ⟨⟨true,15052⟩,⟨true,14638⟩⟩, ⟨⟨false,1461⟩,⟨false,1772⟩⟩, ⟨⟨true,349⟩,⟨true,53⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13434555771365⟩,⟨false,13447951450808⟩⟩, [
        ⟨⟨false,13377295938089⟩,⟨false,13390713243699⟩⟩,
        ⟨⟨true,1200028270412⟩,⟨true,1197714951511⟩⟩,
        ⟨⟨false,114053243102⟩,⟨false,114370788283⟩⟩,
        ⟨⟨true,11305780516⟩,⟨true,11265074436⟩⟩, ⟨⟨false,1139885026⟩,⟨false,1144942730⟩⟩,
        ⟨⟨true,117977053⟩,⟨true,117359336⟩⟩, ⟨⟨false,12242735⟩,⟨false,12317563⟩⟩,
        ⟨⟨true,1299561⟩,⟨true,1290331⟩⟩, ⟨⟨false,137027⟩,⟨false,138406⟩⟩,
        ⟨⟨true,14994⟩,⟨true,14539⟩⟩, ⟨⟨false,1440⟩,⟨false,1796⟩⟩, ⟨⟨true,379⟩,⟨true,34⟩⟩], [
        ⟨⟨false,13434555771365⟩,⟨false,13447951450808⟩⟩,
        ⟨⟨true,1205687176097⟩,⟨true,1203370928460⟩⟩,
        ⟨⟨false,114625591384⟩,⟨false,114943927405⟩⟩,
        ⟨⟨true,11364842436⟩,⟨true,11324004760⟩⟩, ⟨⟨false,1146032844⟩,⟨false,1151109513⟩⟩,
        ⟨⟨true,118627648⟩,⟨true,118007372⟩⟩, ⟨⟨false,12311626⟩,⟨false,12386785⟩⟩,
        ⟨⟨true,1306976⟩,⟨true,1297699⟩⟩, ⟨⟨false,137820⟩,⟨false,139201⟩⟩,
        ⟨⟨true,15084⟩,⟨true,14622⟩⟩, ⟨⟨false,1445⟩,⟨false,1804⟩⟩, ⟨⟨true,381⟩,⟨true,37⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13614030500111⟩,⟨false,13627455876418⟩⟩, [
        ⟨⟨false,13556761439037⟩,⟨false,13570208505094⟩⟩,
        ⟨⟨true,1201688263222⟩,⟨true,1199364649454⟩⟩,
        ⟨⟨false,114071526560⟩,⟨false,114389287463⟩⟩,
        ⟨⟨true,11306007495⟩,⟨true,11265297458⟩⟩, ⟨⟨false,1139887882⟩,⟨false,1144945692⟩⟩,
        ⟨⟨true,117977119⟩,⟨true,117359354⟩⟩, ⟨⟨false,12242719⟩,⟨false,12317595⟩⟩,
        ⟨⟨true,1299593⟩,⟨true,1290315⟩⟩, ⟨⟨false,137011⟩,⟨false,138438⟩⟩,
        ⟨⟨true,15026⟩,⟨true,14523⟩⟩, ⟨⟨false,1424⟩,⟨false,1828⟩⟩, ⟨⟨true,411⟩,⟨true,18⟩⟩], [
        ⟨⟨false,13614030500111⟩,⟨false,13627455876418⟩⟩,
        ⟨⟨true,1207347281411⟩,⟨true,1205020738904⟩⟩,
        ⟨⟨false,114643876291⟩,⟨false,114962428046⟩⟩,
        ⟨⟨true,11365069434⟩,⟨true,11324227801⟩⟩, ⟨⟨false,1146035700⟩,⟨false,1151112475⟩⟩,
        ⟨⟨true,118627714⟩,⟨true,118007390⟩⟩, ⟨⟨false,12311610⟩,⟨false,12386817⟩⟩,
        ⟨⟨true,1307008⟩,⟨true,1297683⟩⟩, ⟨⟨false,137804⟩,⟨false,139233⟩⟩,
        ⟨⟨true,15116⟩,⟨true,14606⟩⟩, ⟨⟨false,1429⟩,⟨false,1836⟩⟩, ⟨⟨true,413⟩,⟨true,21⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13721295793284⟩,⟨false,13734737918680⟩⟩, [
        ⟨⟨false,13664024205515⟩,⟨false,13677488046498⟩⟩,
        ⟨⟨true,1201111325818⟩,⟨true,1198781755528⟩⟩,
        ⟨⟨false,114076517955⟩,⟨false,114394350963⟩⟩,
        ⟨⟨true,11305958918⟩,⟨true,11265247853⟩⟩, ⟨⟨false,1139888371⟩,⟨false,1144946239⟩⟩,
        ⟨⟨true,117977134⟩,⟨true,117359321⟩⟩, ⟨⟨false,12242703⟩,⟨false,12317627⟩⟩,
        ⟨⟨true,1299610⟩,⟨true,1290284⟩⟩, ⟨⟨false,136995⟩,⟨false,138470⟩⟩,
        ⟨⟨true,15043⟩,⟨true,14492⟩⟩, ⟨⟨false,1408⟩,⟨false,1860⟩⟩, ⟨⟨true,428⟩,⟨false,13⟩⟩], [
        ⟨⟨false,13721295793284⟩,⟨false,13734737918680⟩⟩,
        ⟨⟨true,1206770319346⟩,⟨true,1204437820548⟩⟩,
        ⟨⟨false,114648867943⟩,⟨false,114967491802⟩⟩,
        ⟨⟨true,11365020854⟩,⟨true,11324178192⟩⟩, ⟨⟨false,1146036189⟩,⟨false,1151113022⟩⟩,
        ⟨⟨true,118627729⟩,⟨true,118007357⟩⟩, ⟨⟨false,12311594⟩,⟨false,12386849⟩⟩,
        ⟨⟨true,1307025⟩,⟨true,1297652⟩⟩, ⟨⟨false,137788⟩,⟨false,139265⟩⟩,
        ⟨⟨true,15133⟩,⟨true,14575⟩⟩, ⟨⟨false,1413⟩,⟨false,1868⟩⟩, ⟨⟨true,430⟩,⟨false,10⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13784856761217⟩,⟨false,13798318868527⟩⟩, [
        ⟨⟨false,13727571717445⟩,⟨false,13741055608165⟩⟩,
        ⟨⟨true,1199835058676⟩,⟨true,1197501510300⟩⟩,
        ⟨⟨false,114103284298⟩,⟨false,114421266388⟩⟩,
        ⟨⟨true,11305375067⟩,⟨true,11264659159⟩⟩, ⟨⟨false,1139901539⟩,⟨false,1144959586⟩⟩,
        ⟨⟨true,117976850⟩,⟨true,117358988⟩⟩, ⟨⟨false,12242689⟩,⟨false,12317661⟩⟩,
        ⟨⟨true,1299626⟩,⟨true,1290252⟩⟩, ⟨⟨false,136979⟩,⟨false,138502⟩⟩,
        ⟨⟨true,15059⟩,⟨true,14460⟩⟩, ⟨⟨false,1392⟩,⟨false,1892⟩⟩, ⟨⟨true,444⟩,⟨false,45⟩⟩], [
        ⟨⟨false,13784856761217⟩,⟨false,13798318868527⟩⟩,
        ⟨⟨true,1205493758642⟩,⟨true,1203157282535⟩⟩,
        ⟨⟨false,114675640915⟩,⟨false,114994413859⟩⟩,
        ⟨⟨true,11364436848⟩,⟨true,11323589342⟩⟩, ⟨⟨false,1146049359⟩,⟨false,1151126371⟩⟩,
        ⟨⟨true,118627445⟩,⟨true,118007023⟩⟩, ⟨⟨false,12311580⟩,⟨false,12386883⟩⟩,
        ⟨⟨true,1307041⟩,⟨true,1297620⟩⟩, ⟨⟨false,137772⟩,⟨false,139297⟩⟩,
        ⟨⟨true,15149⟩,⟨true,14543⟩⟩, ⟨⟨false,1397⟩,⟨false,1900⟩⟩, ⟨⟨true,446⟩,⟨false,42⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13822201768470⟩,⟨false,13835681692259⟩⟩, [
        ⟨⟨false,13764893616326⟩,⟨false,13778395392962⟩⟩,
        ⟨⟨true,1198533732306⟩,⟨true,1196197410263⟩⟩,
        ⟨⟨false,114149328735⟩,⟨false,114467486433⟩⟩,
        ⟨⟨true,11303722229⟩,⟨true,11262997390⟩⟩, ⟨⟨false,1139961677⟩,⟨false,1145020187⟩⟩,
        ⟨⟨true,117974654⟩,⟨true,117356728⟩⟩, ⟨⟨false,12242746⟩,⟨false,12317767⟩⟩,
        ⟨⟨true,1299642⟩,⟨true,1290220⟩⟩, ⟨⟨false,136963⟩,⟨false,138534⟩⟩,
        ⟨⟨true,15075⟩,⟨true,14428⟩⟩, ⟨⟨false,1376⟩,⟨false,1924⟩⟩, ⟨⟨true,460⟩,⟨false,77⟩⟩], [
        ⟨⟨false,13822201768470⟩,⟨false,13835681692259⟩⟩,
        ⟨⟨true,1204191602825⟩,⟨true,1201852354090⟩⟩,
        ⟨⟨false,114721715545⟩,⟨false,115040664103⟩⟩,
        ⟨⟨true,11362782897⟩,⟨true,11321926457⟩⟩, ⟨⟨false,1146109537⟩,⟨false,1151187013⟩⟩,
        ⟨⟨true,118625248⟩,⟨true,118004758⟩⟩, ⟨⟨false,12311637⟩,⟨false,12386989⟩⟩,
        ⟨⟨true,1307057⟩,⟨true,1297588⟩⟩, ⟨⟨false,137756⟩,⟨false,139329⟩⟩,
        ⟨⟨true,15165⟩,⟨true,14511⟩⟩, ⟨⟨false,1381⟩,⟨false,1932⟩⟩, ⟨⟨true,462⟩,⟨false,74⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13843958084600⟩,⟨false,13857452025111⟩⟩, [
        ⟨⟨false,13786622780854⟩,⟨false,13800138628514⟩⟩,
        ⟨⟨true,1197453140100⟩,⟨true,1195114841972⟩⟩,
        ⟨⟨false,114203458191⟩,⟨false,114521785224⟩⟩,
        ⟨⟨true,11300990874⟩,⟨true,11260254087⟩⟩, ⟨⟨false,1140100477⟩,⟨false,1145159800⟩⟩,
        ⟨⟨true,117967573⟩,⟨true,117349550⟩⟩, ⟨⟨false,12243088⟩,⟨false,12318160⟩⟩,
        ⟨⟨true,1299648⟩,⟨true,1290178⟩⟩, ⟨⟨false,136947⟩,⟨false,138566⟩⟩,
        ⟨⟨true,15091⟩,⟨true,14396⟩⟩, ⟨⟨false,1360⟩,⟨false,1956⟩⟩, ⟨⟨true,476⟩,⟨false,109⟩⟩], [
        ⟨⟨false,13843958084600⟩,⟨false,13857452025111⟩⟩,
        ⟨⟨true,1203109640613⟩,⟨true,1200768416697⟩⟩,
        ⟨⟨false,114775914632⟩,⟨false,115095032561⟩⟩,
        ⟨⟨true,11360047978⟩,⟨true,11319179584⟩⟩, ⟨⟨false,1146248519⟩,⟨false,1151326810⟩⟩,
        ⟨⟨true,118618158⟩,⟨true,117997569⟩⟩, ⟨⟨false,12311979⟩,⟨false,12387382⟩⟩,
        ⟨⟨true,1307063⟩,⟨true,1297546⟩⟩, ⟨⟨false,137740⟩,⟨false,139361⟩⟩,
        ⟨⟨true,15181⟩,⟨true,14479⟩⟩, ⟨⟨false,1365⟩,⟨false,1964⟩⟩, ⟨⟨true,478⟩,⟨false,106⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13856525585894⟩,⟨false,13870029780519⟩⟩, [
        ⟨⟨false,13799163860921⟩,⟨false,13812689998541⟩⟩,
        ⟨⟨true,1196642116269⟩,⟨true,1194302382793⟩⟩,
        ⟨⟨false,114256134129⟩,⟨false,114574609650⟩⟩,
        ⟨⟨true,11297554560⟩,⟨true,11256804492⟩⟩, ⟨⟨false,1140325611⟩,⟨false,1145386063⟩⟩,
        ⟨⟨true,117952780⟩,⟨true,117334624⟩⟩, ⟨⟨false,12244042⟩,⟨false,12319171⟩⟩,
        ⟨⟨true,1299607⟩,⟨true,1290089⟩⟩, ⟨⟨false,136931⟩,⟨false,138598⟩⟩,
        ⟨⟨true,15107⟩,⟨true,14364⟩⟩, ⟨⟨false,1344⟩,⟨false,1988⟩⟩, ⟨⟨true,492⟩,⟨false,141⟩⟩], [
        ⟨⟨false,13856525585894⟩,⟨false,13870029780519⟩⟩,
        ⟨⟨true,1202296893151⟩,⟨true,1199954234483⟩⟩,
        ⟨⟨false,114828703499⟩,⟨false,115147970001⟩⟩,
        ⟨⟨true,11356604233⟩,⟨true,11315722544⟩⟩, ⟨⟨false,1146474144⟩,⟨false,1151553567⟩⟩,
        ⟨⟨true,118603334⟩,⟨true,117982609⟩⟩, ⟨⟨false,12312936⟩,⟨false,12388393⟩⟩,
        ⟨⟨true,1307022⟩,⟨true,1297457⟩⟩, ⟨⟨false,137724⟩,⟨false,139393⟩⟩,
        ⟨⟨true,15197⟩,⟨true,14447⟩⟩, ⟨⟨false,1349⟩,⟨false,1996⟩⟩, ⟨⟨true,494⟩,⟨false,138⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13863723775473⟩,⟨false,13877235111206⟩⟩, [
        ⟨⟨false,13806339126467⟩,⟨false,13819872425333⟩⟩,
        ⟨⟨true,1196070354291⟩,⟨true,1193729582150⟩⟩,
        ⟨⟨false,114301826891⟩,⟨false,114620425132⟩⟩,
        ⟨⟨true,11293892397⟩,⟨true,11253129140⟩⟩, ⟨⟨false,1140619971⟩,⟨false,1145681771⟩⟩,
        ⟨⟨true,117929071⟩,⟨true,117310742⟩⟩, ⟨⟨false,12245939⟩,⟨false,12321124⟩⟩,
        ⟨⟨true,1299476⟩,⟨true,1289909⟩⟩, ⟨⟨false,136918⟩,⟨false,138634⟩⟩,
        ⟨⟨true,15123⟩,⟨true,14332⟩⟩, ⟨⟨false,1328⟩,⟨false,2020⟩⟩, ⟨⟨true,508⟩,⟨false,173⟩⟩], [
        ⟨⟨false,13863723775473⟩,⟨false,13877235111206⟩⟩,
        ⟨⟨true,1201723293803⟩,⟨true,1199379596501⟩⟩,
        ⟨⟨false,114874543953⟩,⟨false,115193933310⟩⟩,
        ⟨⟨true,11352930162⟩,⟨true,11312035263⟩⟩, ⟨⟨false,1146769468⟩,⟨false,1151850243⟩⟩,
        ⟨⟨true,118579548⟩,⟨true,117958651⟩⟩, ⟨⟨false,12314837⟩,⟨false,12390356⟩⟩,
        ⟨⟨true,1306891⟩,⟨true,1297276⟩⟩, ⟨⟨false,137711⟩,⟨false,139429⟩⟩,
        ⟨⟨true,15213⟩,⟨true,14415⟩⟩, ⟨⟨false,1333⟩,⟨false,2028⟩⟩, ⟨⟨true,510⟩,⟨false,170⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13867811751924⟩,⟨false,13881327881639⟩⟩, [
        ⟨⟨false,13810408716465⟩,⟨false,13823946818406⟩⟩,
        ⟨⟨true,1195684650692⟩,⟨true,1193343141090⟩⟩,
        ⟨⟨false,114338458544⟩,⟨false,114657154316⟩⟩,
        ⟨⟨true,11290406206⟩,⟨true,11249630813⟩⟩, ⟨⟨false,1140952430⟩,⟨false,1146015680⟩⟩,
        ⟨⟨true,117897319⟩,⟨true,117278783⟩⟩, ⟨⟨false,12248958⟩,⟨false,12324209⟩⟩,
        ⟨⟨true,1299209⟩,⟨true,1289591⟩⟩, ⟨⟨false,136923⟩,⟨false,138687⟩⟩,
        ⟨⟨true,15139⟩,⟨true,14300⟩⟩, ⟨⟨false,1312⟩,⟨false,2052⟩⟩, ⟨⟨true,524⟩,⟨false,205⟩⟩], [
        ⟨⟨false,13867811751924⟩,⟨false,13881327881639⟩⟩,
        ⟨⟨true,1201335840326⟩,⟨true,1198991405094⟩⟩,
        ⟨⟨false,114911342489⟩,⟨false,115230829558⟩⟩,
        ⟨⟨true,11349428022⟩,⟨true,11308520958⟩⟩, ⟨⟨false,1147103454⟩,⟨false,1152185685⟩⟩,
        ⟨⟨true,118547651⟩,⟨true,117926548⟩⟩, ⟨⟨false,12317870⟩,⟨false,12393455⟩⟩,
        ⟨⟨true,1306622⟩,⟨true,1296957⟩⟩, ⟨⟨false,137716⟩,⟨false,139482⟩⟩,
        ⟨⟨true,15229⟩,⟨true,14383⟩⟩, ⟨⟨false,1317⟩,⟨false,2060⟩⟩, ⟨⟨true,526⟩,⟨false,202⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13870113746263⟩,⟨false,13883633001687⟩⟩, [
        ⟨⟨false,13812696798094⟩,⟨false,13826238027998⟩⟩,
        ⟨⟨true,1195433089118⟩,⟨true,1193091067138⟩⟩,
        ⟨⟨false,114366159354⟩,⟨false,114684930469⟩⟩,
        ⟨⟨true,11287351204⟩,⟨true,11246565279⟩⟩, ⟨⟨false,1141289864⟩,⟨false,1146354558⟩⟩,
        ⟨⟨true,117860008⟩,⟨true,117241243⟩⟩, ⟨⟨false,12253072⟩,⟨false,12328393⟩⟩,
        ⟨⟨true,1298774⟩,⟨true,1289105⟩⟩, ⟨⟨false,136949⟩,⟨false,138762⟩⟩,
        ⟨⟨true,15155⟩,⟨true,14268⟩⟩, ⟨⟨false,1296⟩,⟨false,2084⟩⟩, ⟨⟨true,540⟩,⟨false,237⟩⟩], [
        ⟨⟨false,13870113746263⟩,⟨false,13883633001687⟩⟩,
        ⟨⟨true,1201082744338⟩,⟨true,1198737795916⟩⟩,
        ⟨⟨false,114939212790⟩,⟨false,115258775412⟩⟩,
        ⟨⟨true,11346354266⟩,⟨true,11305436637⟩⟩, ⟨⟨false,1147442966⟩,⟨false,1152526645⟩⟩,
        ⟨⟨true,118510109⟩,⟨true,117888779⟩⟩, ⟨⟨false,12322008⟩,⟨false,12397665⟩⟩,
        ⟨⟨true,1306184⟩,⟨true,1296469⟩⟩, ⟨⟨false,137743⟩,⟨false,139557⟩⟩,
        ⟨⟨true,15245⟩,⟨true,14351⟩⟩, ⟨⟨false,1301⟩,⟨false,2092⟩⟩, ⟨⟨true,542⟩,⟨false,234⟩⟩,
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
        (hz : (⟨⟨false,412316860416⟩,⟨false,422133928521⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,412316860416⟩,⟨false,422133928521⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z77B0
