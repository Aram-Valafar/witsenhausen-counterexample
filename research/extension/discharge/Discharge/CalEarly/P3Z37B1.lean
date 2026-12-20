import Discharge.CalEarly.P3Z37D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z37B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z37D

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

private def midA : Iv := ⟨⟨false,22487267321171⟩,⟨false,22489305369435⟩⟩
private def halfA : Iv := ⟨⟨false,4008972449274⟩,⟨false,4009035655280⟩⟩
private def midB : Iv := ⟨⟨false,30634147499431⟩,⟨false,30635198126565⟩⟩
private def halfB : Iv := ⟨⟨false,4136857101851⟩,⟨false,4137907728985⟩⟩
private def midDiff : Iv := ⟨⟨true,8146880178262⟩,⟨true,8145892757128⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135604626860⟩,⟨true,4135552255614⟩⟩,
    ⟨⟨false,131958727136⟩,⟨false,131959650437⟩⟩, ⟨⟨false,1170941902⟩,⟨false,1171032736⟩⟩,
    ⟨⟨true,13624151⟩,⟨true,13624024⟩⟩, ⟨⟨true,1039426⟩,⟨true,1039333⟩⟩,
    ⟨⟨false,10965⟩,⟨false,10969⟩⟩, ⟨⟨false,1343⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135550820143⟩,⟨false,4135606098244⟩⟩,
    ⟨⟨false,131566181408⟩,⟨false,131602183265⟩⟩, ⟨⟨false,1451127776⟩,⟨false,1451796638⟩⟩,
    ⟨⟨true,12339725⟩,⟨true,12327217⟩⟩, ⟨⟨true,1298356⟩,⟨true,1297098⟩⟩,
    ⟨⟨false,5462⟩,⟨false,5485⟩⟩, ⟨⟨false,1986⟩,⟨false,1995⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1789226733607⟩,⟨false,1789812986355⟩⟩, [
        ⟨⟨false,1778000975763⟩,⟨false,1778592525358⟩⟩,
        ⟨⟨true,199415509598⟩,⟨true,199257663469⟩⟩,
        ⟨⟨false,22361193467⟩,⟨false,22389409551⟩⟩, ⟨⟨true,2517228900⟩,⟨true,2512852020⟩⟩,
        ⟨⟨false,282764571⟩,⟨false,283395766⟩⟩, ⟨⟨true,31948322⟩,⟨true,31861216⟩⟩,
        ⟨⟨false,3594762⟩,⟨false,3606458⟩⟩, ⟨⟨true,407656⟩,⟨true,406096⟩⟩,
        ⟨⟨false,45921⟩,⟨false,46152⟩⟩, ⟨⟨true,5252⟩,⟨true,5180⟩⟩,
        ⟨⟨false,566⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1789226733607⟩,⟨false,1789812986355⟩⟩,
        ⟨⟨true,200677031336⟩,⟨true,200519174557⟩⟩,
        ⟨⟨false,22503149105⟩,⟨false,22531436011⟩⟩, ⟨⟨true,2533240236⟩,⟨true,2528847369⟩⟩,
        ⟨⟨false,284569277⟩,⟨false,285203200⟩⟩, ⟨⟨true,32152621⟩,⟨true,32065098⟩⟩,
        ⟨⟨false,3617822⟩,⟨false,3629580⟩⟩, ⟨⟨true,410277⟩,⟨true,408706⟩⟩,
        ⟨⟨false,46219⟩,⟨false,46449⟩⟩, ⟨⟨true,5284⟩,⟨true,5214⟩⟩,
        ⟨⟨false,571⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3095669247575⟩,⟨false,3096634006065⟩⟩, [
        ⟨⟨false,3078224225320⟩,⟨false,3079198150730⟩⟩,
        ⟨⟨true,326360441363⟩,⟨true,326098403067⟩⟩,
        ⟨⟨false,34757564433⟩,⟨false,34802665996⟩⟩, ⟨⟨true,3733270785⟩,⟨true,3726568053⟩⟩,
        ⟨⟨false,401811021⟩,⟨false,402737973⟩⟩, ⟨⟨true,43681386⟩,⟨true,43558389⟩⟩,
        ⟨⟨false,4746076⟩,⟨false,4762017⟩⟩, ⟨⟨true,521673⟩,⟨true,519594⟩⟩,
        ⟨⟨false,57108⟩,⟨false,57437⟩⟩, ⟨⟨true,6394⟩,⟨true,6265⟩⟩,
        ⟨⟨false,652⟩,⟨false,756⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3095669247575⟩,⟨false,3096634006065⟩⟩,
        ⟨⟨true,328230848627⟩,⟨true,327968840652⟩⟩,
        ⟨⟨false,34959246652⟩,⟨false,35004448959⟩⟩, ⟨⟨true,3755157094⟩,⟨true,3748432024⟩⟩,
        ⟨⟨false,404193373⟩,⟨false,405124015⟩⟩, ⟨⟨true,43942770⟩,⟨true,43819224⟩⟩,
        ⟨⟨false,4774761⟩,⟨false,4790780⟩⟩, ⟨⟨true,524852⟩,⟨true,522761⟩⟩,
        ⟨⟨false,57463⟩,⟨false,57791⟩⟩, ⟨⟨true,6430⟩,⟨true,6306⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4041708389600⟩,⟨false,4042911393498⟩⟩, [
        ⟨⟨false,4021000697600⟩,⟨false,4022215517659⟩⟩,
        ⟨⟨true,404649357359⟩,⟨true,404318858861⟩⟩,
        ⟨⟨false,41263964582⟩,⟨false,41318910602⟩⟩, ⟨⟨true,4277016768⟩,⟨true,4269137096⟩⟩,
        ⟨⟨false,447168085⟩,⟨false,448224051⟩⟩, ⟨⟨true,47495778⟩,⟨true,47359308⟩⟩,
        ⟨⟨false,5065337⟩,⟨false,5082665⟩⟩, ⟨⟨true,548704⟩,⟨true,546459⟩⟩,
        ⟨⟨false,59355⟩,⟨false,59740⟩⟩, ⟨⟨true,6611⟩,⟨true,6431⟩⟩,
        ⟨⟨false,644⟩,⟨false,797⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4041708389600⟩,⟨false,4042911393498⟩⟩,
        ⟨⟨true,406791798830⟩,⟨true,406461372537⟩⟩,
        ⟨⟨false,41488391673⟩,⟨false,41543450310⟩⟩, ⟨⟨true,4300811432⟩,⟨true,4292907106⟩⟩,
        ⟨⟨false,449710544⟩,⟨false,450770508⟩⟩, ⟨⟨true,47770679⟩,⟨true,47633622⟩⟩,
        ⟨⟨false,5095158⟩,⟨false,5112569⟩⟩, ⟨⟨true,551979⟩,⟨true,549723⟩⟩,
        ⟨⟨false,59716⟩,⟨false,60104⟩⟩, ⟨⟨true,6647⟩,⟨true,6475⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4721102504351⟩,⟨false,4722450894219⟩⟩, [
        ⟨⟨false,4698803076313⟩,⟨false,4700164979921⟩⟩,
        ⟨⟨true,450997712345⟩,⟨true,450622307117⟩⟩,
        ⟨⟨false,44439179504⟩,⟨false,44499677722⟩⟩, ⟨⟨true,4496125285⟩,⟨true,4487687511⟩⟩,
        ⟨⟨false,462265801⟩,⟨false,463372904⟩⟩, ⟨⟨true,48546908⟩,⟨true,48405963⟩⟩,
        ⟨⟨false,5138133⟩,⟨false,5155867⟩⟩, ⟨⟨true,553838⟩,⟨true,551517⟩⟩,
        ⟨⟨false,59686⟩,⟨false,60122⟩⟩, ⟨⟨true,6660⟩,⟨true,6432⟩⟩,
        ⟨⟨false,628⟩,⟨false,829⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4721102504351⟩,⟨false,4722450894219⟩⟩,
        ⟨⟨true,453249685617⟩,⟨true,452874380763⟩⟩,
        ⟨⟨false,44671175172⟩,⟨false,44731790385⟩⟩, ⟨⟨true,4520445409⟩,⟨true,4511982225⟩⟩,
        ⟨⟨false,464844761⟩,⟨false,465955949⟩⟩, ⟨⟨true,48824363⟩,⟨true,48682828⟩⟩,
        ⟨⟨false,5168131⟩,⟨false,5185949⟩⟩, ⟨⟨true,557126⟩,⟨true,554794⟩⟩,
        ⟨⟨false,60048⟩,⟨false,60488⟩⟩, ⟨⟨true,6696⟩,⟨true,6476⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5204972094534⟩,⟨false,5206405741862⟩⟩, [
        ⟨⟨false,5181972737118⟩,⟨false,5183420902884⟩⟩,
        ⟨⟨true,476920787474⟩,⟨true,476515904085⟩⟩,
        ⟨⟨false,45835504700⟩,⟨false,45898988580⟩⟩, ⟨⟨true,4572120206⟩,⟨true,4563441650⟩⟩,
        ⟨⟨false,466399688⟩,⟨false,467524431⟩⟩, ⟨⟨true,48774998⟩,⟨true,48632800⟩⟩,
        ⟨⟨false,5150631⟩,⟨false,5168481⟩⟩, ⟨⟨true,554561⟩,⟨true,552186⟩⟩,
        ⟨⟨false,59700⟩,⟨false,60185⟩⟩, ⟨⟨true,6692⟩,⟨true,6416⟩⟩,
        ⟨⟨false,612⟩,⟨false,861⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5204972094534⟩,⟨false,5206405741862⟩⟩,
        ⟨⟨true,479210719129⟩,⟨true,478805950706⟩⟩,
        ⟨⟨false,46069572556⟩,⟨false,46133174895⟩⟩, ⟨⟨true,4596554258⟩,⟨true,4587850072⟩⟩,
        ⟨⟨false,468984922⟩,⟨false,470113766⟩⟩, ⟨⟨true,49052803⟩,⟨true,48910011⟩⟩,
        ⟨⟨false,5180650⟩,⟨false,5198583⟩⟩, ⟨⟨true,557850⟩,⟨true,555464⟩⟩,
        ⟨⟨false,60062⟩,⟨false,60551⟩⟩, ⟨⟨true,6728⟩,⟨true,6460⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5546738011352⟩,⟨false,5548218976791⟩⟩, [
        ⟨⟨false,5523477771273⟩,⟨false,5524973787357⟩⟩,
        ⟨⟨true,490190493732⟩,⟨true,489766183111⟩⟩,
        ⟨⟨false,46355785880⟩,⟨false,46420757755⟩⟩, ⟨⟨true,4592872098⟩,⟨true,4584104220⟩⟩,
        ⟨⟨false,467229077⟩,⟨false,468358704⟩⟩, ⟨⟨true,48808887⟩,⟨true,48666408⟩⟩,
        ⟨⟨false,5151983⟩,⟨false,5169893⟩⟩, ⟨⟨true,554642⟩,⟨true,552218⟩⟩,
        ⟨⟨false,59684⟩,⟨false,60217⟩⟩, ⟨⟨true,6724⟩,⟨true,6400⟩⟩,
        ⟨⟨false,596⟩,⟨false,893⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5546738011352⟩,⟨false,5548218976791⟩⟩,
        ⟨⟨true,492490780384⟩,⟨true,492066590372⟩⟩,
        ⟨⟨false,46590269614⟩,⟨false,46655360365⟩⟩, ⟨⟨true,4617323054⟩,⟨true,4608529503⟩⟩,
        ⟨⟨false,469815000⟩,⟨false,470948730⟩⟩, ⟨⟨true,49086721⟩,⟨true,48943649⟩⟩,
        ⟨⟨false,5182004⟩,⟨false,5199996⟩⟩, ⟨⟨true,557931⟩,⟨true,555496⟩⟩,
        ⟨⟨false,60046⟩,⟨false,60583⟩⟩, ⟨⟨true,6760⟩,⟨true,6444⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5786137403158⟩,⟨false,5787642488359⟩⟩, [
        ⟨⟨false,5762806109302⟩,⟨false,5764326476390⟩⟩,
        ⟨⟨true,495932956115⟩,⟨true,495495747952⟩⟩,
        ⟨⟨false,46497318430⟩,⟨false,46562930862⟩⟩, ⟨⟨true,4596491945⟩,⟨true,4587699144⟩⟩,
        ⟨⟨false,467322603⟩,⟨false,468453145⟩⟩, ⟨⟨true,48811422⟩,⟨true,48668872⟩⟩,
        ⟨⟨false,5152026⟩,⟨false,5169984⟩⟩, ⟨⟨true,554674⟩,⟨true,552202⟩⟩,
        ⟨⟨false,59668⟩,⟨false,60249⟩⟩, ⟨⟨true,6756⟩,⟨true,6384⟩⟩,
        ⟨⟨false,580⟩,⟨false,925⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5786137403158⟩,⟨false,5787642488359⟩⟩,
        ⟨⟨true,498235046132⟩,⟨true,497797959847⟩⟩,
        ⟨⟨false,46731849122⟩,⟨false,46797580517⟩⟩, ⟨⟨true,4620944154⟩,⟨true,4612125678⟩⟩,
        ⟨⟨false,469908558⟩,⟨false,471043206⟩⟩, ⟨⟨true,49089257⟩,⟨true,48946115⟩⟩,
        ⟨⟨false,5182047⟩,⟨false,5200087⟩⟩, ⟨⟨true,557963⟩,⟨true,555480⟩⟩,
        ⟨⟨false,60030⟩,⟨false,60615⟩⟩, ⟨⟨true,6792⟩,⟨true,6428⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5952444662606⟩,⟨false,5953960241328⟩⟩, [
        ⟨⟨false,5929105011099⟩,⟨false,5930635926174⟩⟩,
        ⟨⟨true,497440489229⟩,⟨true,496994629195⟩⟩,
        ⟨⟨false,46513888157⟩,⟨false,46579681521⟩⟩, ⟨⟨true,4596698039⟩,⟨true,4587901901⟩⟩,
        ⟨⟨false,467325213⟩,⟨false,468455850⟩⟩, ⟨⟨true,48811485⟩,⟨true,48668887⟩⟩,
        ⟨⟨false,5152010⟩,⟨false,5170016⟩⟩, ⟨⟨true,554706⟩,⟨true,552186⟩⟩,
        ⟨⟨false,59652⟩,⟨false,60281⟩⟩, ⟨⟨true,6788⟩,⟨true,6368⟩⟩,
        ⟨⟨false,564⟩,⟨false,957⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5952444662606⟩,⟨false,5953960241328⟩⟩,
        ⟨⟨true,499742681466⟩,⟨true,499296943300⟩⟩,
        ⟨⟨false,46748420173⟩,⟨false,46814332508⟩⟩, ⟨⟨true,4621150266⟩,⟨true,4612328454⟩⟩,
        ⟨⟨false,469911169⟩,⟨false,471045911⟩⟩, ⟨⟨true,49089320⟩,⟨true,48946130⟩⟩,
        ⟨⟨false,5182031⟩,⟨false,5200119⟩⟩, ⟨⟨true,557995⟩,⟨true,555464⟩⟩,
        ⟨⟨false,60014⟩,⟨false,60647⟩⟩, ⟨⟨true,6824⟩,⟨true,6412⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6067018419749⟩,⟨false,6068541185895⟩⟩, [
        ⟨⟨false,6043675655215⟩,⟨false,6045213785153⟩⟩,
        ⟨⟨true,496761131779⟩,⟨true,496309382104⟩⟩,
        ⟨⟨false,46520046982⟩,⟨false,46585919608⟩⟩, ⟨⟨true,4596635071⟩,⟨true,4587837731⟩⟩,
        ⟨⟨false,467325884⟩,⟨false,468456583⟩⟩, ⟨⟨true,48811498⟩,⟨true,48668852⟩⟩,
        ⟨⟨false,5151994⟩,⟨false,5170048⟩⟩, ⟨⟨true,554723⟩,⟨true,552155⟩⟩,
        ⟨⟨false,59636⟩,⟨false,60313⟩⟩, ⟨⟨true,6805⟩,⟨true,6337⟩⟩,
        ⟨⟨false,548⟩,⟨false,989⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6067018419749⟩,⟨false,6068541185895⟩⟩,
        ⟨⟨true,499063292092⟩,⟨true,498611664564⟩⟩,
        ⟨⟨false,46754579346⟩,⟨false,46820570945⟩⟩, ⟨⟨true,4621087293⟩,⟨true,4612264280⟩⟩,
        ⟨⟨false,469911840⟩,⟨false,471046644⟩⟩, ⟨⟨true,49089333⟩,⟨true,48946095⟩⟩,
        ⟨⟨false,5182015⟩,⟨false,5200151⟩⟩, ⟨⟨true,558012⟩,⟨true,555433⟩⟩,
        ⟨⟨false,59998⟩,⟨false,60679⟩⟩, ⟨⟨true,6841⟩,⟨true,6381⟩⟩,
        ⟨⟨false,554⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6145297151989⟩,⟨false,6146828116372⟩⟩, [
        ⟨⟨false,6121936327827⟩,⟨false,6123482733573⟩⟩,
        ⟨⟨true,495118391319⟩,⟨true,494662567347⟩⟩,
        ⟨⟨false,46556002692⟩,⟨false,46622037637⟩⟩, ⟨⟨true,4595817884⟩,⟨true,4587014868⟩⟩,
        ⟨⟨false,467345070⟩,⟨false,468475970⟩⟩, ⟨⟨true,48811056⟩,⟨true,48668360⟩⟩,
        ⟨⟨false,5151984⟩,⟨false,5170086⟩⟩, ⟨⟨true,554739⟩,⟨true,552123⟩⟩,
        ⟨⟨false,59620⟩,⟨false,60345⟩⟩, ⟨⟨true,6821⟩,⟨true,6305⟩⟩,
        ⟨⟨false,532⟩,⟨false,1021⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6145297151989⟩,⟨false,6146828116372⟩⟩,
        ⟨⟨true,497420141048⟩,⟨true,496964440255⟩⟩,
        ⟨⟨false,46790544706⟩,⟨false,46856698617⟩⟩, ⟨⟨true,4620269873⟩,⟨true,4611441181⟩⟩,
        ⟨⟨false,469931031⟩,⟨false,471066041⟩⟩, ⟨⟨true,49088891⟩,⟨true,48945603⟩⟩,
        ⟨⟨false,5182005⟩,⟨false,5200189⟩⟩, ⟨⟨true,558028⟩,⟨true,555401⟩⟩,
        ⟨⟨false,59982⟩,⟨false,60711⟩⟩, ⟨⟨true,6857⟩,⟨true,6349⟩⟩,
        ⟨⟨false,538⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6198336261490⟩,⟨false,6199875024791⟩⟩, [
        ⟨⟨false,6174940257329⟩,⟨false,6176494552409⟩⟩,
        ⟨⟨true,493204020590⟩,⟨true,492745340577⟩⟩,
        ⟨⟨false,46626150052⟩,⟨false,46692380225⟩⟩, ⟨⟨true,4593211204⟩,⟨true,4584397545⟩⟩,
        ⟨⟨false,467443217⟩,⟨false,468574701⟩⟩, ⟨⟨true,48807333⟩,⟨true,48664568⟩⟩,
        ⟨⟨false,5152105⟩,⟨false,5170255⟩⟩, ⟨⟨true,554755⟩,⟨true,552091⟩⟩,
        ⟨⟨false,59604⟩,⟨false,60377⟩⟩, ⟨⟨true,6837⟩,⟨true,6273⟩⟩,
        ⟨⟨false,516⟩,⟨false,1053⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6198336261490⟩,⟨false,6199875024791⟩⟩,
        ⟨⟨true,495504463017⟩,⟨true,495045907846⟩⟩,
        ⟨⟨false,46860741304⟩,⟨false,46927090439⟩⟩, ⟨⟨true,4617661317⟩,⟨true,4608821977⟩⟩,
        ⟨⟨false,470029249⟩,⟨false,471164846⟩⟩, ⟨⟨true,49085167⟩,⟨true,48941808⟩⟩,
        ⟨⟨false,5182126⟩,⟨false,5200358⟩⟩, ⟨⟨true,558044⟩,⟨true,555369⟩⟩,
        ⟨⟨false,59966⟩,⟨false,60743⟩⟩, ⟨⟨true,6873⟩,⟨true,6317⟩⟩,
        ⟨⟨false,522⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6233976653749⟩,⟨false,6235522176638⟩⟩, [
        ⟨⟨false,6210533335435⟩,⟨false,6212094473693⟩⟩,
        ⟨⟨true,491377753026⟩,⟨true,490917048042⟩⟩,
        ⟨⟨false,46720533154⟩,⟨false,46786957506⟩⟩, ⟨⟨true,4588298233⟩,⟨true,4579470082⟩⟩,
        ⟨⟨false,467700739⟩,⟨false,468833254⟩⟩, ⟨⟨true,48793763⟩,⟨true,48650887⟩⟩,
        ⟨⟨false,5152802⟩,⟨false,5171004⟩⟩, ⟨⟨true,554740⟩,⟨true,552028⟩⟩,
        ⟨⟨false,59588⟩,⟨false,60409⟩⟩, ⟨⟨true,6853⟩,⟨true,6241⟩⟩,
        ⟨⟨false,500⟩,⟨false,1085⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6233976653749⟩,⟨false,6235522176638⟩⟩,
        ⟨⟨true,493675732685⟩,⟨true,493215154460⟩⟩,
        ⟨⟨false,46955253511⟩,⟨false,47021796830⟩⟩, ⟨⟨true,4612741533⟩,⟨true,4603887690⟩⟩,
        ⟨⟨false,470287132⟩,⟨false,471423758⟩⟩, ⟨⟨true,49071576⟩,⟨true,48928106⟩⟩,
        ⟨⟨false,5182825⟩,⟨false,5201107⟩⟩, ⟨⟨true,558029⟩,⟨true,555306⟩⟩,
        ⟨⟨false,59950⟩,⟨false,60775⟩⟩, ⟨⟨true,6889⟩,⟨true,6285⟩⟩,
        ⟨⟨false,506⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6257727688592⟩,⟨false,6259278735761⟩⟩, [
        ⟨⟨false,6234231501943⟩,⟨false,6235798232919⟩⟩,
        ⟨⟨true,489800255556⟩,⟨true,489338102513⟩⟩,
        ⟨⟨false,46825993923⟩,⟨false,46892593935⟩⟩, ⟨⟨true,4581217203⟩,⟨true,4572372198⟩⟩,
        ⟨⟨false,468178215⟩,⟨false,469312232⟩⟩, ⟨⟨true,48761452⟩,⟨true,48618407⟩⟩,
        ⟨⟨false,5154980⟩,⟨false,5173235⟩⟩, ⟨⟨true,554613⟩,⟨true,551853⟩⟩,
        ⟨⟨false,59574⟩,⟨false,60443⟩⟩, ⟨⟨true,6869⟩,⟨true,6209⟩⟩,
        ⟨⟨false,484⟩,⟨false,1117⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6257727688592⟩,⟨false,6259278735761⟩⟩,
        ⟨⟨true,492094685534⟩,⟨true,491632661055⟩⟩,
        ⟨⟨false,47060953648⟩,⟨false,47127672665⟩⟩, ⟨⟨true,4605644293⟩,⟨true,4596773582⟩⟩,
        ⟨⟨false,470765708⟩,⟨false,471903840⟩⟩, ⟨⟨true,49039190⟩,⟨true,48895550⟩⟩,
        ⟨⟨false,5185004⟩,⟨false,5203346⟩⟩, ⟨⟨true,557902⟩,⟨true,555131⟩⟩,
        ⟨⟨false,59936⟩,⟨false,60809⟩⟩, ⟨⟨true,6905⟩,⟨true,6253⟩⟩,
        ⟨⟨false,490⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6273424679533⟩,⟨false,6274980056432⟩⟩, [
        ⟨⟨false,6249875739790⟩,⟨false,6251446851997⟩⟩,
        ⟨⟨true,488519207429⟩,⟨true,488056003867⟩⟩,
        ⟨⟨false,46931194098⟩,⟨false,46997944477⟩⟩, ⟨⟨true,4572553081⟩,⟨true,4563690532⟩⟩,
        ⟨⟨false,468893827⟩,⟨false,470029730⟩⟩, ⟨⟨true,48702196⟩,⟨true,48558920⟩⟩,
        ⟨⟨false,5159878⟩,⟨false,5178200⟩⟩, ⟨⟨true,554225⟩,⟨true,551417⟩⟩,
        ⟨⟨false,59584⟩,⟨false,60502⟩⟩, ⟨⟨true,6885⟩,⟨true,6177⟩⟩,
        ⟨⟨false,468⟩,⟨false,1149⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6273424679533⟩,⟨false,6274980056432⟩⟩,
        ⟨⟨true,490809292691⟩,⟨true,490346219374⟩⟩,
        ⟨⟨false,47166512676⟩,⟨false,47233382143⟩⟩, ⟨⟨true,4596950444⟩,⟨true,4588062170⟩⟩,
        ⟨⟨false,471483790⟩,⟨false,472623811⟩⟩, ⟨⟨true,48979729⟩,⟨true,48835856⟩⟩,
        ⟨⟨false,5189920⟩,⟨false,5208330⟩⟩, ⟨⟨true,557514⟩,⟨true,554694⟩⟩,
        ⟨⟨false,59947⟩,⟨false,60868⟩⟩, ⟨⟨true,6921⟩,⟨true,6221⟩⟩,
        ⟨⟨false,474⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6283712990601⟩,⟨false,6285271653422⟩⟩, [
        ⟨⟨false,6260115347034⟩,⟨false,6261689781320⟩⟩,
        ⟨⟨true,487523215394⟩,⟨true,487059235886⟩⟩,
        ⟨⟨false,47028270923⟩,⟨false,47095145409⟩⟩, ⟨⟨true,4563071730⟩,⟨true,4554192219⟩⟩,
        ⟨⟨false,469821770⟩,⟨false,470959807⟩⟩, ⟨⟨true,48611213⟩,⟨true,48467639⟩⟩,
        ⟨⟨false,5168796⟩,⟨false,5187196⟩⟩, ⟨⟨true,553370⟩,⟨true,550510⟩⟩,
        ⟨⟨false,59647⟩,⟨false,60613⟩⟩, ⟨⟨true,6901⟩,⟨true,6145⟩⟩,
        ⟨⟨false,452⟩,⟨false,1181⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6283712990601⟩,⟨false,6285271653422⟩⟩,
        ⟨⟨true,489808543722⟩,⟨true,489344695680⟩⟩,
        ⟨⟨false,47264055058⟩,⟨false,47331048767⟩⟩, ⟨⟨true,4587423434⟩,⟨true,4578518160⟩⟩,
        ⟨⟨false,472416217⟩,⟨false,473558379⟩⟩, ⟨⟨true,48888303⟩,⟨true,48744133⟩⟩,
        ⟨⟨false,5198885⟩,⟨false,5217370⟩⟩, ⟨⟨true,556655⟩,⟨true,553780⟩⟩,
        ⟨⟨false,60010⟩,⟨false,60979⟩⟩, ⟨⟨true,6937⟩,⟨true,6189⟩⟩,
        ⟨⟨false,458⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6290400517987⟩,⟨false,6291961610025⟩⟩, [
        ⟨⟨false,6266760426719⟩,⟨false,6268337313956⟩⟩,
        ⟨⟨true,486774229096⟩,⟨true,486309678954⟩⟩,
        ⟨⟨false,47112821298⟩,⟨false,47179795447⟩⟩, ⟨⟨true,4553512463⟩,⟨true,4544617403⟩⟩,
        ⟨⟨false,470904205⟩,⟨false,472044513⟩⟩, ⟨⟨true,48488470⟩,⟨true,48344548⟩⟩,
        ⟨⟨false,5182717⟩,⟨false,5201204⟩⟩, ⟨⟨true,551808⟩,⟨true,548893⟩⟩,
        ⟨⟨false,59803⟩,⟨false,60818⟩⟩, ⟨⟨true,6904⟩,⟨true,6100⟩⟩,
        ⟨⟨false,436⟩,⟨false,1213⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6290400517987⟩,⟨false,6291961610025⟩⟩,
        ⟨⟨true,489054758164⟩,⟨true,488590340172⟩⟩,
        ⟨⟨false,47349148877⟩,⟨false,47416242428⟩⟩, ⟨⟨true,4577802533⟩,⟨true,4568881662⟩⟩,
        ⟨⟨false,473505655⟩,⟨false,474650092⟩⟩, ⟨⟨true,48764765⟩,⟨true,48620244⟩⟩,
        ⟨⟨false,5212894⟩,⟨false,5231471⟩⟩, ⟨⟨true,555082⟩,⟨true,552155⟩⟩,
        ⟨⟨false,60168⟩,⟨false,61186⟩⟩, ⟨⟨true,6940⟩,⟨true,6144⟩⟩,
        ⟨⟨false,442⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5506053510205⟩,⟨false,5512694592757⟩⟩, [
        ⟨⟨false,5471739116471⟩,⟨false,5478385808654⟩⟩,
        ⟨⟨true,612188740787⟩,⟨true,610974760635⟩⟩,
        ⟨⟨false,68313351287⟩,⟨false,68502563041⟩⟩, ⟨⟨true,7675580921⟩,⟨true,7648327794⟩⟩,
        ⟨⟨false,857431180⟩,⟨false,861176132⟩⟩, ⟨⟨true,96747917⟩,⟨true,96249032⟩⟩,
        ⟨⟨false,10818051⟩,⟨false,10883095⟩⟩, ⟨⟨true,1225802⟩,⟨true,1217430⟩⟩,
        ⟨⟨false,137161⟩,⟨false,138253⟩⟩, ⟨⟨true,15628⟩,⟨true,15454⟩⟩,
        ⟨⟨false,1723⟩,⟨false,1790⟩⟩, ⟨⟨true,226⟩,⟨true,171⟩⟩], [
        ⟨⟨false,5506053510205⟩,⟨false,5512694592757⟩⟩,
        ⟨⟨true,616033007468⟩,⟨true,614816613303⟩⟩,
        ⟨⟨false,68744053382⟩,⟨false,68933881346⟩⟩, ⟨⟨true,7724037306⟩,⟨true,7696675702⟩⟩,
        ⟨⟨false,862865362⟩,⟨false,866626989⟩⟩, ⟨⟨true,97361862⟩,⟨true,96860591⟩⟩,
        ⟨⟨false,10886962⟩,⟨false,10952332⟩⟩, ⟨⟨true,1233621⟩,⟨true,1225203⟩⟩,
        ⟨⟨false,138040⟩,⟨false,139139⟩⟩, ⟨⟨true,15729⟩,⟨true,15557⟩⟩,
        ⟨⟨false,1734⟩,⟨false,1801⟩⟩, ⟨⟨true,229⟩,⟨true,172⟩⟩, ⟨⟨true,5⟩,⟨false,50⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8975496674648⟩,⟨false,8985807354851⟩⟩, [
        ⟨⟨false,8924741723308⟩,⟨false,8935064934438⟩⟩,
        ⟨⟨true,948813035608⟩,⟨true,946958305754⟩⟩,
        ⟨⟨false,101063812916⟩,⟨false,101343520135⟩⟩,
        ⟨⟨true,10885251992⟩,⟨true,10846379731⟩⟩, ⟨⟨false,1170263158⟩,⟨false,1175421281⟩⟩,
        ⟨⟨true,127567568⟩,⟨true,126902645⟩⟩, ⟨⟨false,13826770⟩,⟨false,13910886⟩⟩,
        ⟨⟨true,1523769⟩,⟨true,1513213⟩⟩, ⟨⟨false,166274⟩,⟨false,167637⟩⟩,
        ⟨⟨true,18552⟩,⟨true,18303⟩⟩, ⟨⟨false,1981⟩,⟨false,2102⟩⟩, ⟨⟨true,281⟩,⟨true,172⟩⟩], [
        ⟨⟨false,8975496674648⟩,⟨false,8985807354851⟩⟩,
        ⟨⟨true,954263438258⟩,⟨true,952405575940⟩⟩,
        ⟨⟨false,101651557452⟩,⟨false,101932089701⟩⟩,
        ⟨⟨true,10949130941⟩,⟨true,10910115962⟩⟩, ⟨⟨false,1177207757⟩,⟨false,1182387290⟩⟩,
        ⟨⟨true,128330613⟩,⟨true,127662703⟩⟩, ⟨⟨false,13910303⟩,⟨false,13994821⟩⟩,
        ⟨⟨true,1533038⟩,⟨true,1522431⟩⟩, ⟨⟨false,167294⟩,⟨false,168669⟩⟩,
        ⟨⟨true,18668⟩,⟨true,18419⟩⟩, ⟨⟨false,1992⟩,⟨false,2114⟩⟩, ⟨⟨true,284⟩,⟨true,173⟩⟩,
        ⟨⟨true,21⟩,⟨false,82⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11142394851917⟩,⟨false,11154675920358⟩⟩, [
        ⟨⟨false,11084182389886⟩,⟨false,11096481353879⟩⟩,
        ⟨⟨true,1128073145034⟩,⟨true,1125886648436⟩⟩,
        ⟨⟨false,115926665487⟩,⟨false,116248165356⟩⟩,
        ⟨⟨true,12127576982⟩,⟨true,12084016207⟩⟩, ⟨⟨false,1273570657⟩,⟨false,1279222991⟩⟩,
        ⟨⟨true,136261333⟩,⟨true,135546258⟩⟩, ⟨⟨false,14551623⟩,⟨false,14640727⟩⟩,
        ⟨⟨true,1585192⟩,⟨true,1574121⟩⟩, ⟨⟨false,171383⟩,⟨false,172837⟩⟩,
        ⟨⟨true,19012⟩,⟨true,18710⟩⟩, ⟨⟨false,1992⟩,⟨false,2164⟩⟩, ⟨⟨true,313⟩,⟨true,156⟩⟩], [
        ⟨⟨false,11142394851917⟩,⟨false,11154675920358⟩⟩,
        ⟨⟨true,1134144701553⟩,⟨true,1131954913324⟩⟩,
        ⟨⟨false,116566245829⟩,⟨false,116888635536⟩⟩,
        ⟨⟨true,12195802824⟩,⟨true,12152089519⟩⟩, ⟨⟨false,1280878977⟩,⟨false,1286553915⟩⟩,
        ⟨⟨true,137055079⟩,⟨true,136336886⟩⟩, ⟨⟨false,14637733⟩,⟨false,14727249⟩⟩,
        ⟨⟨true,1594680⟩,⟨true,1583556⟩⟩, ⟨⟨false,172422⟩,⟨false,173887⟩⟩,
        ⟨⟨true,19133⟩,⟨true,18830⟩⟩, ⟨⟨false,2003⟩,⟨false,2176⟩⟩, ⟨⟨true,316⟩,⟨true,157⟩⟩,
        ⟨⟨true,37⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12483851392355⟩,⟨false,12497153320213⟩⟩, [
        ⟨⟨false,12422492886806⟩,⟨false,12435816138550⟩⟩,
        ⟨⟨true,1219689685396⟩,⟨true,1217334164598⟩⟩,
        ⟨⟨false,122198572917⟩,⟨false,122538621546⟩⟩,
        ⟨⟨true,12561067212⟩,⟨true,12515739361⟩⟩, ⟨⟨false,1303393454⟩,⟨false,1309202550⟩⟩,
        ⟨⟨true,138341878⟩,⟨true,137613448⟩⟩, ⟨⟨false,14695376⟩,⟨false,14785612⟩⟩,
        ⟨⟨true,1595330⟩,⟨true,1584132⟩⟩, ⟨⟨false,172061⟩,⟨false,173571⟩⟩,
        ⟨⟨true,19086⟩,⟨true,18735⟩⟩, ⟨⟨false,1976⟩,⟨false,2196⟩⟩, ⟨⟨true,345⟩,⟨true,140⟩⟩], [
        ⟨⟨false,12483851392355⟩,⟨false,12497153320213⟩⟩,
        ⟨⟨true,1225977809440⟩,⟨true,1223618986798⟩⟩,
        ⟨⟨false,122853112812⟩,⟨false,123194069377⟩⟩,
        ⟨⟨true,12630332488⟩,⟨true,12584849620⟩⟩, ⟨⟨false,1310773889⟩,⟨false,1316605852⟩⟩,
        ⟨⟨true,139140682⟩,⟨true,138409108⟩⟩, ⟨⟨false,14781837⟩,⟨false,14872489⟩⟩,
        ⟨⟨true,1604844⟩,⟨true,1593593⟩⟩, ⟨⟨false,173100⟩,⟨false,174621⟩⟩,
        ⟨⟨true,19207⟩,⟨true,18855⟩⟩, ⟨⟨false,1987⟩,⟨false,2208⟩⟩, ⟨⟨true,348⟩,⟨true,141⟩⟩,
        ⟨⟨true,53⟩,⟨false,146⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13306992110176⟩,⟨false,13320798439682⟩⟩, [
        ⟨⟨false,13244436693508⟩,⟨false,13258266234660⟩⟩,
        ⟨⟨true,1263927734306⟩,⟨true,1261487344496⟩⟩,
        ⟨⟨false,124584830276⟩,⟨false,124932677568⟩⟩,
        ⟨⟨true,12691396377⟩,⟨true,12645464698⟩⟩, ⟨⟨false,1310485747⟩,⟨false,1316338007⟩⟩,
        ⟨⟨true,138734689⟩,⟨true,138003279⟩⟩, ⟨⟨false,14716900⟩,⟨false,14807361⟩⟩,
        ⟨⟨true,1596559⟩,⟨true,1585306⟩⟩, ⟨⟨false,172102⟩,⟨false,173663⟩⟩,
        ⟨⟨true,19118⟩,⟨true,18719⟩⟩, ⟨⟨false,1960⟩,⟨false,2228⟩⟩, ⟨⟨true,377⟩,⟨true,124⟩⟩], [
        ⟨⟨false,13306992110176⟩,⟨false,13320798439682⟩⟩,
        ⟨⟨true,1270280914791⟩,⟨true,1267837235114⟩⟩,
        ⟨⟨false,125242927581⟩,⟨false,125591687254⟩⟩,
        ⟨⟨true,12760857727⟩,⟨true,12714770501⟩⟩, ⟨⟨false,1317876989⟩,⟨false,1323752158⟩⟩,
        ⟨⟨true,139534098⟩,⟨true,138799539⟩⟩, ⟨⟨false,14803392⟩,⟨false,14894274⟩⟩,
        ⟨⟨true,1606077⟩,⟨true,1594769⟩⟩, ⟨⟨false,173141⟩,⟨false,174713⟩⟩,
        ⟨⟨true,19239⟩,⟨true,18839⟩⟩, ⟨⟨false,1971⟩,⟨false,2240⟩⟩, ⟨⟨true,380⟩,⟨true,125⟩⟩,
        ⟨⟨true,69⟩,⟨false,178⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13807638324891⟩,⟨false,13821677264052⟩⟩, [
        ⟨⟨false,13744696245719⟩,⟨false,13758759287281⟩⟩,
        ⟨⟨true,1283490774519⟩,⟨true,1281008108721⟩⟩,
        ⟨⟨false,125355438969⟩,⟨false,125706315653⟩⟩,
        ⟨⟨true,12722330392⟩,⟨true,12676221408⟩⟩, ⟨⟨false,1311725982⟩,⟨false,1317587779⟩⟩,
        ⟨⟨true,138785684⟩,⟨true,138053754⟩⟩, ⟨⟨false,14718952⟩,⟨false,14809482⟩⟩,
        ⟨⟨true,1596670⟩,⟨true,1585368⟩⟩, ⟨⟨false,172086⟩,⟨false,173695⟩⟩,
        ⟨⟨true,19150⟩,⟨true,18703⟩⟩, ⟨⟨false,1944⟩,⟨false,2260⟩⟩, ⟨⟨true,409⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13807638324891⟩,⟨false,13821677264052⟩⟩,
        ⟨⟨true,1289859380563⟩,⟨true,1287373431736⟩⟩,
        ⟨⟨false,126014158571⟩,⟨false,126365948558⟩⟩,
        ⟨⟨true,12791817164⟩,⟨true,12745552549⟩⟩, ⟨⟨false,1319118263⟩,⟨false,1325002976⟩⟩,
        ⟨⟨true,139585134⟩,⟨true,138850057⟩⟩, ⟨⟨false,14805445⟩,⟨false,14896396⟩⟩,
        ⟨⟨true,1606188⟩,⟨true,1594831⟩⟩, ⟨⟨false,173125⟩,⟨false,174745⟩⟩,
        ⟨⟨true,19271⟩,⟨true,18823⟩⟩, ⟨⟨false,1955⟩,⟨false,2272⟩⟩, ⟨⟨true,412⟩,⟨true,109⟩⟩,
        ⟨⟨true,85⟩,⟨false,210⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14109457731610⟩,⟨false,14123592206898⟩⟩, [
        ⟨⟨false,14046423856788⟩,⟨false,14060582769174⟩⟩,
        ⟨⟨true,1290826020258⟩,⟨true,1288322206644⟩⟩,
        ⟨⟨false,125538154631⟩,⟨false,125890051525⟩⟩,
        ⟨⟨true,12727057348⟩,⟨true,12680908977⟩⟩, ⟨⟨false,1311849018⟩,⟨false,1317712244⟩⟩,
        ⟨⟨true,138789043⟩,⟨true,138057028⟩⟩, ⟨⟨false,14719017⟩,⟨false,14809596⟩⟩,
        ⟨⟨true,1596702⟩,⟨true,1585352⟩⟩, ⟨⟨false,172070⟩,⟨false,173727⟩⟩,
        ⟨⟨true,19182⟩,⟨true,18687⟩⟩, ⟨⟨false,1928⟩,⟨false,2292⟩⟩, ⟨⟨true,441⟩,⟨true,92⟩⟩], [
        ⟨⟨false,14109457731610⟩,⟨false,14123592206898⟩⟩,
        ⟨⟨true,1297196979518⟩,⟨true,1294689884506⟩⟩,
        ⟨⟨false,126196936046⟩,⟨false,126549746390⟩⟩,
        ⟨⟨true,12796545785⟩,⟨true,12750241772⟩⟩, ⟨⟨false,1319241342⟩,⟨false,1325127485⟩⟩,
        ⟨⟨true,139588493⟩,⟨true,138853334⟩⟩, ⟨⟨false,14805510⟩,⟨false,14896510⟩⟩,
        ⟨⟨true,1606220⟩,⟨true,1594815⟩⟩, ⟨⟨false,173109⟩,⟨false,174777⟩⟩,
        ⟨⟨true,19303⟩,⟨true,18807⟩⟩, ⟨⟨false,1939⟩,⟨false,2304⟩⟩, ⟨⟨true,444⟩,⟨true,93⟩⟩,
        ⟨⟨true,101⟩,⟨false,242⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14289810476541⟩,⟨false,14303975345311⟩⟩, [
        ⟨⟨false,14226766944891⟩,⟨false,14240956319345⟩⟩,
        ⟨⟨true,1292527885049⟩,⟨true,1290013246152⟩⟩,
        ⟨⟨false,125557283560⟩,⟨false,125909411218⟩⟩,
        ⟨⟨true,12727299794⟩,⟨true,12681147115⟩⟩, ⟨⟨false,1311852132⟩,⟨false,1317715471⟩⟩,
        ⟨⟨true,138789113⟩,⟨true,138057050⟩⟩, ⟨⟨false,14719001⟩,⟨false,14809628⟩⟩,
        ⟨⟨true,1596734⟩,⟨true,1585336⟩⟩, ⟨⟨false,172054⟩,⟨false,173759⟩⟩,
        ⟨⟨true,19214⟩,⟨true,18671⟩⟩, ⟨⟨false,1912⟩,⟨false,2324⟩⟩, ⟨⟨true,473⟩,⟨true,76⟩⟩], [
        ⟨⟨false,14289810476541⟩,⟨false,14303975345311⟩⟩,
        ⟨⟨true,1298898964453⟩,⟨true,1296381044166⟩⟩,
        ⟨⟨false,126216066555⟩,⟨false,126569107675⟩⟩,
        ⟨⟨true,12796788251⟩,⟨true,12750479932⟩⟩, ⟨⟨false,1319244456⟩,⟨false,1325130712⟩⟩,
        ⟨⟨true,139588563⟩,⟨true,138853356⟩⟩, ⟨⟨false,14805494⟩,⟨false,14896542⟩⟩,
        ⟨⟨true,1606252⟩,⟨true,1594799⟩⟩, ⟨⟨false,173093⟩,⟨false,174809⟩⟩,
        ⟨⟨true,19335⟩,⟨true,18791⟩⟩, ⟨⟨false,1923⟩,⟨false,2336⟩⟩, ⟨⟨true,476⟩,⟨true,77⟩⟩,
        ⟨⟨true,117⟩,⟨false,274⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14396624341756⟩,⟨false,14410806211564⟩⟩, [
        ⟨⟨false,14333578171351⟩,⟨false,14347784574612⟩⟩,
        ⟨⟨true,1291938903011⟩,⟨true,1289418056610⟩⟩,
        ⟨⟨false,125562494881⟩,⟨false,125914699140⟩⟩,
        ⟨⟨true,12727247874⟩,⟨true,12681094071⟩⟩, ⟨⟨false,1311852668⟩,⟨false,1317716068⟩⟩,
        ⟨⟨true,138789126⟩,⟨true,138057015⟩⟩, ⟨⟨false,14718985⟩,⟨false,14809660⟩⟩,
        ⟨⟨true,1596751⟩,⟨true,1585305⟩⟩, ⟨⟨false,172038⟩,⟨false,173791⟩⟩,
        ⟨⟨true,19231⟩,⟨true,18640⟩⟩, ⟨⟨false,1896⟩,⟨false,2356⟩⟩, ⟨⟨true,490⟩,⟨true,45⟩⟩], [
        ⟨⟨false,14396624341756⟩,⟨false,14410806211564⟩⟩,
        ⟨⟨true,1298309956055⟩,⟨true,1295785828502⟩⟩,
        ⟨⟨false,126221278159⟩,⟨false,126574395879⟩⟩,
        ⟨⟨true,12796736328⟩,⟨true,12750426884⟩⟩, ⟨⟨false,1319244992⟩,⟨false,1325131309⟩⟩,
        ⟨⟨true,139588576⟩,⟨true,138853321⟩⟩, ⟨⟨false,14805478⟩,⟨false,14896574⟩⟩,
        ⟨⟨true,1606269⟩,⟨true,1594768⟩⟩, ⟨⟨false,173077⟩,⟨false,174841⟩⟩,
        ⟨⟨true,19352⟩,⟨true,18760⟩⟩, ⟨⟨false,1907⟩,⟨false,2368⟩⟩, ⟨⟨true,493⟩,⟨true,46⟩⟩,
        ⟨⟨true,133⟩,⟨false,306⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14459322595974⟩,⟨false,14473524380974⟩⟩, [
        ⟨⟨false,14396262535370⟩,⟨false,14410488925380⟩⟩,
        ⟨⟨true,1290651064570⟩,⟨true,1288126130429⟩⟩,
        ⟨⟨false,125590121686⟩,⟨false,125942482891⟩⟩,
        ⟨⟨true,12726631489⟩,⟨true,12680472488⟩⟩, ⟨⟨false,1311866885⟩,⟨false,1317730482⟩⟩,
        ⟨⟨true,138788811⟩,⟨true,138056646⟩⟩, ⟨⟨false,14718972⟩,⟨false,14809695⟩⟩,
        ⟨⟨true,1596767⟩,⟨true,1585273⟩⟩, ⟨⟨false,172022⟩,⟨false,173823⟩⟩,
        ⟨⟨true,19247⟩,⟨true,18608⟩⟩, ⟨⟨false,1880⟩,⟨false,2388⟩⟩, ⟨⟨true,506⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14459322595974⟩,⟨false,14473524380974⟩⟩,
        ⟨⟨true,1297021807663⟩,⟨true,1294493593203⟩⟩,
        ⟨⟨false,126248912127⟩,⟨false,126602186782⟩⟩,
        ⟨⟨true,12796119772⟩,⟨true,12749805126⟩⟩, ⟨⟨false,1319259214⟩,⟨false,1325145726⟩⟩,
        ⟨⟨true,139588261⟩,⟨true,138852952⟩⟩, ⟨⟨false,14805465⟩,⟨false,14896609⟩⟩,
        ⟨⟨true,1606285⟩,⟨true,1594736⟩⟩, ⟨⟨false,173061⟩,⟨false,174873⟩⟩,
        ⟨⟨true,19368⟩,⟨true,18728⟩⟩, ⟨⟨false,1891⟩,⟨false,2400⟩⟩, ⟨⟨true,509⟩,⟨true,14⟩⟩,
        ⟨⟨true,149⟩,⟨false,338⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14495801489573⟩,⟨false,14510020809090⟩⟩, [
        ⟨⟨false,14432717821831⟩,⟨false,14446961818732⟩⟩,
        ⟨⟨true,1289351165263⟩,⟨true,1286823421846⟩⟩,
        ⟨⟨false,125637156345⟩,⟨false,125989699843⟩⟩,
        ⟨⟨true,12724904918⟩,⟨true,12678736434⟩⟩, ⟨⟨false,1311931125⟩,⟨false,1317795224⟩⟩,
        ⟨⟨true,138786412⟩,⟨true,138054179⟩⟩, ⟨⟨false,14719039⟩,⟨false,14809811⟩⟩,
        ⟨⟨true,1596783⟩,⟨true,1585241⟩⟩, ⟨⟨false,172006⟩,⟨false,173855⟩⟩,
        ⟨⟨true,19263⟩,⟨true,18576⟩⟩, ⟨⟨false,1864⟩,⟨false,2420⟩⟩, ⟨⟨true,522⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14495801489573⟩,⟨false,14510020809090⟩⟩,
        ⟨⟨true,1295721041842⟩,⟨true,1293190019215⟩⟩,
        ⟨⟨false,126295979040⟩,⟨false,126649435991⟩⟩,
        ⟨⟨true,12794391985⟩,⟨true,12748067852⟩⟩, ⟨⟨false,1319323502⟩,⟨false,1325210511⟩⟩,
        ⟨⟨true,139585859⟩,⟨true,138850479⟩⟩, ⟨⟨false,14805532⟩,⟨false,14896725⟩⟩,
        ⟨⟨true,1606301⟩,⟨true,1594704⟩⟩, ⟨⟨false,173045⟩,⟨false,174905⟩⟩,
        ⟨⟨true,19384⟩,⟨true,18696⟩⟩, ⟨⟨false,1875⟩,⟨false,2432⟩⟩, ⟨⟨true,525⟩,⟨false,18⟩⟩,
        ⟨⟨true,165⟩,⟨false,370⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14516838608273⟩,⟨false,14531071565903⟩⟩, [
        ⟨⟨false,14453727489272⟩,⟨false,14467985180239⟩⟩,
        ⟨⟨true,1288282797925⟩,⟨true,1285753080380⟩⟩,
        ⟨⟨false,125691879463⟩,⟨false,126044596327⟩⟩,
        ⟨⟨true,12722081390⟩,⟨true,12675900387⟩⟩, ⟨⟨false,1312077843⟩,⟨false,1317942809⟩⟩,
        ⟨⟨true,138778758⟩,⟨true,138046422⟩⟩, ⟨⟨false,14719419⟩,⟨false,14810244⟩⟩,
        ⟨⟨true,1596786⟩,⟨true,1585196⟩⟩, ⟨⟨false,171990⟩,⟨false,173887⟩⟩,
        ⟨⟨true,19279⟩,⟨true,18544⟩⟩, ⟨⟨false,1848⟩,⟨false,2452⟩⟩, ⟨⟨true,538⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14516838608273⟩,⟨false,14531071565903⟩⟩,
        ⟨⟨true,1294651258166⟩,⟨true,1292118262378⟩⟩,
        ⟨⟨false,126350775762⟩,⟨false,126704406123⟩⟩,
        ⟨⟨true,12791564607⟩,⟨true,12745227944⟩⟩, ⟨⟨false,1319470424⟩,⟨false,1325358301⟩⟩,
        ⟨⟨true,139578192⟩,⟨true,138842713⟩⟩, ⟨⟨false,14805912⟩,⟨false,14897158⟩⟩,
        ⟨⟨true,1606304⟩,⟨true,1594659⟩⟩, ⟨⟨false,173029⟩,⟨false,174937⟩⟩,
        ⟨⟨true,19400⟩,⟨true,18664⟩⟩, ⟨⟨false,1859⟩,⟨false,2464⟩⟩, ⟨⟨true,541⟩,⟨false,50⟩⟩,
        ⟨⟨true,181⟩,⟨false,402⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14528863723485⟩,⟨false,14543106547430⟩⟩, [
        ⟨⟨false,14465726173477⟩,⟨false,14479993767293⟩⟩,
        ⟨⟨true,1287489388163⟩,⟨true,1284958253028⟩⟩,
        ⟨⟨false,125744570930⟩,⟨false,126097437793⟩⟩,
        ⟨⟨true,12718566738⟩,⟨true,12672371992⟩⟩, ⟨⟨false,1312313290⟩,⟨false,1318179450⟩⟩,
        ⟨⟨true,138762938⟩,⟨true,138030460⟩⟩, ⟨⟨false,14720465⟩,⟨false,14811348⟩⟩,
        ⟨⟨true,1596738⟩,⟨true,1585099⟩⟩, ⟨⟨false,171974⟩,⟨false,173919⟩⟩,
        ⟨⟨true,19295⟩,⟨true,18512⟩⟩, ⟨⟨false,1832⟩,⟨false,2484⟩⟩, ⟨⟨true,554⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14528863723485⟩,⟨false,14543106547430⟩⟩,
        ⟨⟨true,1293856085340⟩,⟨true,1291321672599⟩⟩,
        ⟨⟨false,126403585342⟩,⟨false,126757365788⟩⟩,
        ⟨⟨true,12788042008⟩,⟨true,12741691586⟩⟩, ⟨⟨false,1319706408⟩,⟨false,1325595480⟩⟩,
        ⟨⟨true,139562337⟩,⟨true,138826717⟩⟩, ⟨⟨false,14806961⟩,⟨false,14898262⟩⟩,
        ⟨⟨true,1606255⟩,⟨true,1594562⟩⟩, ⟨⟨false,173013⟩,⟨false,174969⟩⟩,
        ⟨⟨true,19416⟩,⟨true,18632⟩⟩, ⟨⟨false,1843⟩,⟨false,2496⟩⟩, ⟨⟨true,557⟩,⟨false,82⟩⟩,
        ⟨⟨true,197⟩,⟨false,434⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14535676915400⟩,⟨false,14549926533730⟩⟩, [
        ⟨⟨false,14472516681593⟩,⟨false,14486791090121⟩⟩,
        ⟨⟨true,1286936114655⟩,⟨true,1284403966586⟩⟩,
        ⟨⟨false,125789780683⟩,⟨false,126142769883⟩⟩,
        ⟨⟨true,12714861801⟩,⟨true,12668653596⟩⟩, ⟨⟨false,1312617787⟩,⟨false,1318485354⟩⟩,
        ⟨⟨true,138737860⟩,⟨true,138005201⟩⟩, ⟨⟨false,14722516⟩,⟨false,14813461⟩⟩,
        ⟨⟨true,1596591⟩,⟨true,1584902⟩⟩, ⟨⟨false,171964⟩,⟨false,173957⟩⟩,
        ⟨⟨true,19311⟩,⟨true,18480⟩⟩, ⟨⟨false,1816⟩,⟨false,2516⟩⟩, ⟨⟨true,570⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14535676915400⟩,⟨false,14549926533730⟩⟩,
        ⟨⟨true,1293300952825⟩,⟨true,1290765527205⟩⟩,
        ⟨⟨false,126448947878⟩,⟨false,126802850814⟩⟩,
        ⟨⟨true,12784324476⟩,⟨true,12737960573⟩⟩, ⟨⟨false,1320011947⟩,⟨false,1325902426⟩⟩,
        ⟨⟨true,139537171⟩,⟨true,138801373⟩⟩, ⟨⟨false,14809019⟩,⟨false,14900382⟩⟩,
        ⟨⟨true,1606107⟩,⟨true,1594363⟩⟩, ⟨⟨false,173003⟩,⟨false,175007⟩⟩,
        ⟨⟨true,19432⟩,⟨true,18600⟩⟩, ⟨⟨false,1827⟩,⟨false,2528⟩⟩, ⟨⟨true,573⟩,⟨false,114⟩⟩,
        ⟨⟨true,213⟩,⟨false,466⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14539503139335⟩,⟨false,14553757267202⟩⟩, [
        ⟨⟨false,14476324914973⟩,⟨false,14490603842126⟩⟩,
        ⟨⟨true,1286567062257⟩,⟨true,1284034203924⟩⟩,
        ⟨⟨false,125825619363⟩,⟨false,126178704629⟩⟩,
        ⟨⟨true,12711374357⟩,⟨true,12665153929⟩⟩, ⟨⟨false,1312957845⟩,⟨false,1318826907⟩⟩,
        ⟨⟨true,138704652⟩,⟨true,137971777⟩⟩, ⟨⟨false,14725745⟩,⟨false,14816758⟩⟩,
        ⟨⟨true,1596296⟩,⟨true,1584555⟩⟩, ⟨⟨false,171971⟩,⟨false,174012⟩⟩,
        ⟨⟨true,19327⟩,⟨true,18448⟩⟩, ⟨⟨false,1800⟩,⟨false,2548⟩⟩, ⟨⟨true,586⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14539503139335⟩,⟨false,14553757267202⟩⟩,
        ⟨⟨true,1292930149709⟩,⟨true,1290394013368⟩⟩,
        ⟨⟨false,126484957283⟩,⟨false,126838956457⟩⟩,
        ⟨⟨true,12780820351⟩,⟨true,12734444191⟩⟩, ⟨⟨false,1320353641⟩,⟨false,1326245618⟩⟩,
        ⟨⟨true,139503802⟩,⟨true,138767788⟩⟩, ⟨⟨false,14812264⟩,⟨false,14903695⟩⟩,
        ⟨⟨true,1605810⟩,⟨true,1594016⟩⟩, ⟨⟨false,173010⟩,⟨false,175063⟩⟩,
        ⟨⟨true,19448⟩,⟨true,18568⟩⟩, ⟨⟨false,1811⟩,⟨false,2560⟩⟩, ⟨⟨true,589⟩,⟨false,146⟩⟩,
        ⟨⟨true,229⟩,⟨false,498⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14541632986944⟩,⟨false,14555890021024⟩⟩, [
        ⟨⟨false,14478441306056⟩,⟨false,14492723141687⟩⟩,
        ⟨⟨true,1286329140220⟩,⟨true,1283795794513⟩⟩,
        ⟨⟨false,125852407869⟩,⟨false,126205566426⟩⟩,
        ⟨⟨true,12708353479⟩,⟨true,12662122580⟩⟩, ⟨⟨false,1313299017⟩,⟨false,1319169551⟩⟩,
        ⟨⟨true,138666080⟩,⟨true,137932969⟩⟩, ⟨⟨false,14730093⟩,⟨false,14821180⟩⟩,
        ⟨⟨true,1595824⟩,⟨true,1584032⟩⟩, ⟨⟨false,172004⟩,⟨false,174093⟩⟩,
        ⟨⟨true,19343⟩,⟨true,18416⟩⟩, ⟨⟨false,1784⟩,⟨false,2580⟩⟩, ⟨⟨true,602⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14541632986944⟩,⟨false,14555890021024⟩⟩,
        ⟨⟨true,1292690710171⟩,⟨true,1290154085655⟩⟩,
        ⟨⟨false,126511917184⟩,⟨false,126865989865⟩⟩,
        ⟨⟨true,12777780084⟩,⟨true,12731393415⟩⟩, ⟨⟨false,1320697014⟩,⟨false,1326590462⟩⟩,
        ⟨⟨true,139464979⟩,⟨true,138728728⟩⟩, ⟨⟨false,14816640⟩,⟨false,14908146⟩⟩,
        ⟨⟨true,1605335⟩,⟨true,1593490⟩⟩, ⟨⟨false,173043⟩,⟨false,175144⟩⟩,
        ⟨⟨true,19464⟩,⟨true,18536⟩⟩, ⟨⟨false,1795⟩,⟨false,2592⟩⟩, ⟨⟨true,605⟩,⟨false,178⟩⟩,
        ⟨⟨true,245⟩,⟨false,530⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,363231519890⟩,⟨true,353414451785⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,363231519890⟩,⟨true,353414451785⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z37B1
