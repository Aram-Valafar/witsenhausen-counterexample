import Discharge.CalEarly.P3Z28D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z28B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z28D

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

private def midA : Iv := ⟨⟨false,22448593901306⟩,⟨false,22450632553185⟩⟩
private def halfA : Iv := ⟨⟨false,4007778016547⟩,⟨false,4007841301590⟩⟩
private def midB : Iv := ⟨⟨false,30614213573135⟩,⟨false,30615264541595⟩⟩
private def halfB : Iv := ⟨⟨false,4156790686821⟩,⟨false,4157841655281⟩⟩
private def midDiff : Iv := ⟨⟨true,8165619671831⟩,⟨true,8164631988408⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134609904229⟩,⟨true,4134557563810⟩⟩,
    ⟨⟨false,131941391818⟩,⟨false,131942317647⟩⟩, ⟨⟨false,1169219431⟩,⟨false,1169310303⟩⟩,
    ⟨⟨true,13626445⟩,⟨true,13626315⟩⟩, ⟨⟨true,1037796⟩,⟨true,1037703⟩⟩,
    ⟨⟨false,10978⟩,⟨false,10982⟩⟩, ⟨⟨false,1339⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134555414980⟩,⟨false,4134612088981⟩⟩,
    ⟨⟨false,132250321116⟩,⟨false,132286334984⟩⟩, ⟨⟨false,1463852101⟩,⟨false,1464522885⟩⟩,
    ⟨⟨true,12578794⟩,⟨true,12566116⟩⟩, ⟨⟨true,1322277⟩,⟨true,1321003⟩⟩,
    ⟨⟨false,5763⟩,⟨false,5787⟩⟩, ⟨⟨false,2043⟩,⟨false,2052⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1779377680128⟩,⟨false,1779960405344⟩⟩, [
        ⟨⟨false,1768226026413⟩,⟨false,1768814016524⟩⟩,
        ⟨⟨true,198209288241⟩,⟨true,198052439298⟩⟩,
        ⟨⟨false,22213658594⟩,⟨false,22241683056⟩⟩, ⟨⟨true,2499241526⟩,⟨true,2494896591⟩⟩,
        ⟨⟨false,280589693⟩,⟨false,281215956⟩⟩, ⟨⟨true,31685190⟩,⟨true,31598810⟩⟩,
        ⟨⟨false,3563202⟩,⟨false,3574797⟩⟩, ⟨⟨true,403857⟩,⟨true,402310⟩⟩,
        ⟨⟨false,45469⟩,⟨false,45697⟩⟩, ⟨⟨true,5197⟩,⟨true,5127⟩⟩,
        ⟨⟨false,557⟩,⟨false,611⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1779377680128⟩,⟨false,1779960405344⟩⟩,
        ⟨⟨true,199461791137⟩,⟨true,199304931983⟩⟩,
        ⟨⟨false,22354521903⟩,⟨false,22382616581⟩⟩, ⟨⟨true,2515120931⟩,⟨true,2510760149⟩⟩,
        ⟨⟨false,282378547⟩,⟨false,283007516⟩⟩, ⟨⟨true,31887583⟩,⟨true,31800790⟩⟩,
        ⟨⟨false,3586039⟩,⟨false,3597692⟩⟩, ⟨⟨true,406451⟩,⟨true,404895⟩⟩,
        ⟨⟨false,45763⟩,⟨false,45991⟩⟩, ⟨⟨true,5231⟩,⟨true,5158⟩⟩,
        ⟨⟨false,563⟩,⟨false,616⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3079560410224⟩,⟨false,3080519605203⟩⟩, [
        ⟨⟨false,3062226973146⟩,⟨false,3063195281804⟩⟩,
        ⟨⟨true,324467954041⟩,⟨true,324207500160⟩⟩,
        ⟨⟨false,34535357296⟩,⟨false,34580163158⟩⟩, ⟨⟨true,3707209560⟩,⟨true,3700554434⟩⟩,
        ⟨⟨false,398772766⟩,⟨false,399692609⟩⟩, ⟨⟨true,43325992⟩,⟨true,43204002⟩⟩,
        ⟨⟨false,4704762⟩,⟨false,4720565⟩⟩, ⟨⟨true,516841⟩,⟨true,514778⟩⟩,
        ⟨⟨false,56552⟩,⟨false,56875⟩⟩, ⟨⟨true,6325⟩,⟨true,6201⟩⟩,
        ⟨⟨false,641⟩,⟨false,746⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3079560410224⟩,⟨false,3080519605203⟩⟩,
        ⟨⟨true,326325297962⟩,⟨true,326064874755⟩⟩,
        ⟨⟨false,34735513847⟩,⟨false,34780419612⟩⟩, ⟨⟨true,3728917723⟩,⟨true,3722240450⟩⟩,
        ⟨⟨false,401134364⟩,⟨false,402057876⟩⟩, ⟨⟨true,43584951⟩,⟨true,43462418⟩⟩,
        ⟨⟨false,4733172⟩,⟨false,4749047⟩⟩, ⟨⟨true,519987⟩,⟨true,517915⟩⟩,
        ⟨⟨false,56900⟩,⟨false,57224⟩⟩, ⟨⟨true,6364⟩,⟨true,6235⟩⟩,
        ⟨⟨false,647⟩,⟨false,751⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4021746459371⟩,⟨false,4022942766200⟩⟩, [
        ⟨⟨false,4001168275142⟩,⟨false,4002376331798⟩⟩,
        ⟨⟨true,402382535259⟩,⟨true,402053959548⟩⟩,
        ⟨⟨false,41006031070⟩,⟨false,41060626778⟩⟩, ⟨⟨true,4247585977⟩,⟨true,4239761204⟩⟩,
        ⟨⟨false,443816898⟩,⟨false,444864866⟩⟩, ⟨⟨true,47111403⟩,⟨true,46976038⟩⟩,
        ⟨⟨false,5021375⟩,⟨false,5038555⟩⟩, ⟨⟨true,543631⟩,⟨true,541401⟩⟩,
        ⟨⟨false,58774⟩,⟨false,59159⟩⟩, ⟨⟨true,6540⟩,⟨true,6365⟩⟩,
        ⟨⟨false,632⟩,⟨false,787⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4021746459371⟩,⟨false,4022942766200⟩⟩,
        ⟨⟨true,404510226884⟩,⟨true,404181723571⟩⟩,
        ⟨⟨false,41228775518⟩,⟨false,41283482916⟩⟩, ⟨⟨true,4271187986⟩,⟨true,4263338774⟩⟩,
        ⟨⟨false,446337275⟩,⟨false,447389222⟩⟩, ⟨⟨true,47383755⟩,⟨true,47247814⟩⟩,
        ⟨⟨false,5050913⟩,⟨false,5068166⟩⟩, ⟨⟨true,546871⟩,⟨true,544635⟩⟩,
        ⟨⟨false,59131⟩,⟨false,59514⟩⟩, ⟨⟨true,6579⟩,⟨true,6399⟩⟩,
        ⟨⟨false,638⟩,⟨false,792⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4698865406991⟩,⟨false,4700206494113⟩⟩, [
        ⟨⟨false,4676703495081⟩,⟨false,4678058022111⟩⟩,
        ⟨⟨true,448536667163⟩,⟨true,448163374847⟩⟩,
        ⟨⟨false,44165275842⟩,⟨false,44225396238⟩⟩, ⟨⟨true,4465410042⟩,⟨true,4457030369⟩⟩,
        ⟨⟨false,458813627⟩,⟨false,459912392⟩⟩, ⟨⟨true,48154640⟩,⟨true,48014830⟩⟩,
        ⟨⟨false,5093564⟩,⟨false,5111148⟩⟩, ⟨⟨true,548720⟩,⟨true,546415⟩⟩,
        ⟨⟨false,59101⟩,⟨false,59538⟩⟩, ⟨⟨true,6589⟩,⟨true,6366⟩⟩,
        ⟨⟨false,616⟩,⟨false,819⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4698865406991⟩,⟨false,4700206494113⟩⟩,
        ⟨⟨true,450773248240⟩,⟨true,450400056363⟩⟩,
        ⟨⟨false,44395538229⟩,⟨false,44455774660⟩⟩, ⟨⟨true,4489533564⟩,⟨true,4481128701⟩⟩,
        ⟨⟨false,461370197⟩,⟨false,462473031⟩⟩, ⟨⟨true,48429521⟩,⟨true,48289135⟩⟩,
        ⟨⟨false,5123279⟩,⟨false,5140935⟩⟩, ⟨⟨true,551973⟩,⟨true,549663⟩⟩,
        ⟨⟨false,59459⟩,⟨false,59893⟩⟩, ⟨⟨true,6628⟩,⟨true,6400⟩⟩,
        ⟨⟨false,622⟩,⟨false,824⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5181467592583⟩,⟨false,5182893628082⟩⟩, [
        ⟨⟨false,5158609043208⟩,⟨false,5160049519333⟩⟩,
        ⟨⟨true,474364716499⟩,⟨true,473962049373⟩⟩,
        ⟨⟨false,45555034781⟩,⟨false,45618127647⟩⟩, ⟨⟨true,4540969840⟩,⟨true,4532350678⟩⟩,
        ⟨⟨false,462919659⟩,⟨false,464035945⟩⟩, ⟨⟨true,48380964⟩,⟨true,48239912⟩⟩,
        ⟨⟨false,5105954⟩,⟨false,5123653⟩⟩, ⟨⟨true,549437⟩,⟨true,547078⟩⟩,
        ⟨⟨false,59115⟩,⟨false,59600⟩⟩, ⟨⟨true,6621⟩,⟨true,6350⟩⟩,
        ⟨⟨false,600⟩,⟨false,851⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5181467592583⟩,⟨false,5182893628082⟩⟩,
        ⟨⟨true,476639038532⟩,⟨true,476236486372⟩⟩,
        ⟨⟨false,45787355389⟩,⟨false,45850565748⟩⟩, ⟨⟨true,4565206405⟩,⟨true,4556561844⟩⟩,
        ⟨⟨false,465482445⟩,⟨false,466602822⟩⟩, ⟨⟨true,48656190⟩,⟨true,48514561⟩⟩,
        ⟨⟨false,5135686⟩,⟨false,5153457⟩⟩, ⟨⟨true,552690⟩,⟨true,550327⟩⟩,
        ⟨⟨false,59473⟩,⟨false,59955⟩⟩, ⟨⟨true,6660⟩,⟨true,6384⟩⟩,
        ⟨⟨false,606⟩,⟨false,856⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5522589508146⟩,⟨false,5524062711144⟩⟩, [
        ⟨⟨false,5499471292953⟩,⟨false,5500959466851⟩⟩,
        ⟨⟨true,487590772865⟩,⟨true,487168732063⟩⟩,
        ⟨⟨false,46072888705⟩,⟨false,46137463601⟩⟩, ⟨⟨true,4561597081⟩,⟨true,4552889066⟩⟩,
        ⟨⟨false,463742969⟩,⟨false,464864110⟩⟩, ⟨⟨true,48414562⟩,⟨true,48273231⟩⟩,
        ⟨⟨false,5107292⟩,⟨false,5125051⟩⟩, ⟨⟨true,549517⟩,⟨true,547109⟩⟩,
        ⟨⟨false,59099⟩,⟨false,59632⟩⟩, ⟨⟨true,6653⟩,⟨true,6334⟩⟩,
        ⟨⟨false,584⟩,⟨false,883⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5522589508146⟩,⟨false,5524062711144⟩⟩,
        ⟨⟨true,489875387668⟩,⟨true,489453467439⟩⟩,
        ⟨⟨false,46305622142⟩,⟨false,46370314950⟩⟩, ⟨⟨true,4585850400⟩,⟨true,4577116948⟩⟩,
        ⟨⟨false,466306438⟩,⟨false,467431672⟩⟩, ⟨⟨true,48689816⟩,⟨true,48547908⟩⟩,
        ⟨⟨false,5137026⟩,⟨false,5154856⟩⟩, ⟨⟨true,552770⟩,⟨true,550358⟩⟩,
        ⟨⟨false,59457⟩,⟨false,59987⟩⟩, ⟨⟨true,6692⟩,⟨true,6368⟩⟩,
        ⟨⟨false,590⟩,⟨false,888⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5761715056079⟩,⟨false,5763212307564⟩⟩, [
        ⟨⟨false,5738526172466⟩,⟨false,5740038625201⟩⟩,
        ⟨⟨true,493313999436⟩,⟨true,492879086652⟩⟩,
        ⟨⟨false,46213652928⟩,⟨false,46278865840⟩⟩, ⟨⟨true,4565190196⟩,⟨true,4556457400⟩⟩,
        ⟨⟨false,463835627⟩,⟨false,464957676⟩⟩, ⟨⟨true,48417068⟩,⟨true,48275668⟩⟩,
        ⟨⟨false,5107334⟩,⟨false,5125142⟩⟩, ⟨⟨true,549549⟩,⟨true,547093⟩⟩,
        ⟨⟨false,59083⟩,⟨false,59664⟩⟩, ⟨⟨true,6685⟩,⟨true,6318⟩⟩,
        ⟨⟨false,568⟩,⟨false,915⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5761715056079⟩,⟨false,5763212307564⟩⟩,
        ⟨⟨true,495600404272⟩,⟨true,495165613321⟩⟩,
        ⟨⟨false,46446432886⟩,⟨false,46511763793⟩⟩, ⟨⟨true,4589444751⟩,⟨true,4580686516⟩⟩,
        ⟨⟨false,466399129⟩,⟨false,467525270⟩⟩, ⟨⟨true,48692324⟩,⟨true,48550347⟩⟩,
        ⟨⟨false,5137068⟩,⟨false,5154947⟩⟩, ⟨⟨true,552802⟩,⟨true,550342⟩⟩,
        ⟨⟨false,59441⟩,⟨false,60019⟩⟩, ⟨⟨true,6724⟩,⟨true,6352⟩⟩,
        ⟨⟨false,574⟩,⟨false,920⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5927956136502⟩,⟨false,5929463846565⟩⟩, [
        ⟨⟨false,5904758975730⟩,⟨false,5906281941093⟩⟩,
        ⟨⟨true,494812429410⟩,⟨true,494368874971⟩⟩,
        ⟨⟨false,46230062636⟩,⟨false,46295455399⟩⟩, ⟨⟨true,4565393636⟩,⟨true,4556657532⟩⟩,
        ⟨⟨false,463838196⟩,⟨false,464960340⟩⟩, ⟨⟨true,48417131⟩,⟨true,48275682⟩⟩,
        ⟨⟨false,5107318⟩,⟨false,5125174⟩⟩, ⟨⟨true,549581⟩,⟨true,547077⟩⟩,
        ⟨⟨false,59067⟩,⟨false,59696⟩⟩, ⟨⟨true,6717⟩,⟨true,6302⟩⟩,
        ⟨⟨false,552⟩,⟨false,947⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5927956136502⟩,⟨false,5929463846565⟩⟩,
        ⟨⟨true,497098935146⟩,⟨true,496655502534⟩⟩,
        ⟨⟨false,46462843895⟩,⟨false,46528354663⟩⟩, ⟨⟨true,4589648209⟩,⟨true,4580886667⟩⟩,
        ⟨⟨false,466401698⟩,⟨false,467527934⟩⟩, ⟨⟨true,48692387⟩,⟨true,48550361⟩⟩,
        ⟨⟨false,5137052⟩,⟨false,5154979⟩⟩, ⟨⟨true,552834⟩,⟨true,550326⟩⟩,
        ⟨⟨false,59425⟩,⟨false,60051⟩⟩, ⟨⟨true,6756⟩,⟨true,6336⟩⟩,
        ⟨⟨false,558⟩,⟨false,952⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6042570397253⟩,⟨false,6044085276042⟩⟩, [
        ⟨⟨false,6019370088795⟩,⟨false,6020900250555⟩⟩,
        ⟨⟨true,494127193405⟩,⟨true,493677751384⟩⟩,
        ⟨⟨false,46236290337⟩,⟨false,46301762786⟩⟩, ⟨⟨true,4565329745⟩,⟨true,4556592427⟩⟩,
        ⟨⟨false,463838882⟩,⟨false,464961084⟩⟩, ⟨⟨true,48417144⟩,⟨true,48275647⟩⟩,
        ⟨⟨false,5107302⟩,⟨false,5125206⟩⟩, ⟨⟨true,549598⟩,⟨true,547046⟩⟩,
        ⟨⟨false,59051⟩,⟨false,59728⟩⟩, ⟨⟨true,6734⟩,⟨true,6271⟩⟩,
        ⟨⟨false,536⟩,⟨false,979⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6042570397253⟩,⟨false,6044085276042⟩⟩,
        ⟨⟨true,496413666753⟩,⟨true,495964346834⟩⟩,
        ⟨⟨false,46469071952⟩,⟨false,46534662403⟩⟩, ⟨⟨true,4589584314⟩,⟨true,4580821557⟩⟩,
        ⟨⟨false,466402384⟩,⟨false,467528678⟩⟩, ⟨⟨true,48692400⟩,⟨true,48550326⟩⟩,
        ⟨⟨false,5137036⟩,⟨false,5155011⟩⟩, ⟨⟨true,552851⟩,⟨true,550295⟩⟩,
        ⟨⟨false,59409⟩,⟨false,60083⟩⟩, ⟨⟨true,6773⟩,⟨true,6305⟩⟩,
        ⟨⟨false,542⟩,⟨false,984⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6120936056574⟩,⟨false,6122459127547⟩⟩, [
        ⟨⟨false,6097717590868⟩,⟨false,6099256022598⟩⟩,
        ⟨⟨true,492478936962⟩,⟨true,492025418566⟩⟩,
        ⟨⟨false,46272440804⟩,⟨false,46338076010⟩⟩, ⟨⟨true,4564506572⟩,⟨true,4555763553⟩⟩,
        ⟨⟨false,463858239⟩,⟨false,464980652⟩⟩, ⟨⟨true,48416700⟩,⟨true,48275150⟩⟩,
        ⟨⟨false,5107292⟩,⟨false,5125244⟩⟩, ⟨⟨true,549614⟩,⟨true,547014⟩⟩,
        ⟨⟨false,59035⟩,⟨false,59760⟩⟩, ⟨⟨true,6750⟩,⟨true,6239⟩⟩,
        ⟨⟨false,520⟩,⟨false,1011⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6120936056574⟩,⟨false,6122459127547⟩⟩,
        ⟨⟨true,494764996718⟩,⟨true,494311601469⟩⟩,
        ⟨⟨false,46505232149⟩,⟨false,46570985364⟩⟩, ⟨⟨true,4588760907⟩,⟨true,4579992447⟩⟩,
        ⟨⟨false,466421746⟩,⟨false,467548251⟩⟩, ⟨⟨true,48691955⟩,⟨true,48549829⟩⟩,
        ⟨⟨false,5137026⟩,⟨false,5155049⟩⟩, ⟨⟨true,552867⟩,⟨true,550263⟩⟩,
        ⟨⟨false,59393⟩,⟨false,60115⟩⟩, ⟨⟨true,6789⟩,⟨true,6273⟩⟩,
        ⟨⟨false,526⟩,⟨false,1016⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6174074506886⟩,⟨false,6175605380693⟩⟩, [
        ⟨⟨false,6150820709024⟩,⟨false,6152367034222⟩⟩,
        ⟨⟨true,490558594879⟩,⟨true,490102216503⟩⟩,
        ⟨⟨false,46342891845⟩,⟨false,46408722778⟩⟩, ⟨⟨true,4561885548⟩,⟨true,4553131845⟩⟩,
        ⟨⟨false,463957038⟩,⟨false,465080041⟩⟩, ⟨⟨true,48412949⟩,⟨true,48271328⟩⟩,
        ⟨⟨false,5107413⟩,⟨false,5125414⟩⟩, ⟨⟨true,549630⟩,⟨true,546982⟩⟩,
        ⟨⟨false,59019⟩,⟨false,59792⟩⟩, ⟨⟨true,6766⟩,⟨true,6207⟩⟩,
        ⟨⟨false,504⟩,⟨false,1043⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6174074506886⟩,⟨false,6175605380693⟩⟩,
        ⟨⟨true,492843340146⟩,⟨true,492387086589⟩⟩,
        ⟨⟨false,46575732759⟩,⟨false,46641681693⟩⟩, ⟨⟨true,4586137990⟩,⟨true,4577358844⟩⟩,
        ⟨⟨false,466520618⟩,⟨false,467647713⟩⟩, ⟨⟨true,48688200⟩,⟨true,48546002⟩⟩,
        ⟨⟨false,5137147⟩,⟨false,5155219⟩⟩, ⟨⟨true,552883⟩,⟨true,550231⟩⟩,
        ⟨⟨false,59377⟩,⟨false,60147⟩⟩, ⟨⟨true,6805⟩,⟨true,6241⟩⟩,
        ⟨⟨false,510⟩,⟨false,1048⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6209809025481⟩,⟨false,6211346669260⟩⟩, [
        ⟨⟨false,6186507710296⟩,⟨false,6188060889284⟩⟩,
        ⟨⟨true,488725983144⟩,⟨true,488267575234⟩⟩,
        ⟨⟨false,46437680389⟩,⟨false,46503706075⟩⟩, ⟨⟨true,4556947504⟩,⟨true,4548179248⟩⟩,
        ⟨⟨false,464216078⟩,⟨false,465340117⟩⟩, ⟨⟨true,48399289⟩,⟨true,48257554⟩⟩,
        ⟨⟨false,5108114⟩,⟨false,5126170⟩⟩, ⟨⟨true,549615⟩,⟨true,546919⟩⟩,
        ⟨⟨false,59003⟩,⟨false,59824⟩⟩, ⟨⟨true,6782⟩,⟨true,6175⟩⟩,
        ⟨⟨false,488⟩,⟨false,1075⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6209809025481⟩,⟨false,6211346669260⟩⟩,
        ⟨⟨true,491008253075⟩,⟨true,490549971906⟩⟩,
        ⟨⟨false,46670651169⟩,⟨false,46736794867⟩⟩, ⟨⟨true,4581193083⟩,⟨true,4572399383⟩⟩,
        ⟨⟨false,466780023⟩,⟨false,467908153⟩⟩, ⟨⟨true,48674521⟩,⟨true,48532210⟩⟩,
        ⟨⟨false,5137852⟩,⟨false,5155975⟩⟩, ⟨⟨true,552868⟩,⟨true,550168⟩⟩,
        ⟨⟨false,59361⟩,⟨false,60179⟩⟩, ⟨⟨true,6821⟩,⟨true,6209⟩⟩,
        ⟨⟨false,494⟩,⟨false,1080⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6233641160126⟩,⟨false,6235184341886⟩⟩, [
        ⟨⟨false,6210286732196⟩,⟨false,6211845517836⟩⟩,
        ⟨⟨true,487142143208⟩,⟨true,486682282706⟩⟩,
        ⟨⟨false,46543628737⟩,⟨false,46609830709⟩⟩, ⟨⟨true,4549829510⟩,⟨true,4541044334⟩⟩,
        ⟨⟨false,464696326⟩,⟨false,465821877⟩⟩, ⟨⟨true,48366771⟩,⟨true,48224866⟩⟩,
        ⟨⟨false,5110306⟩,⟨false,5128418⟩⟩, ⟨⟨true,549488⟩,⟨true,546743⟩⟩,
        ⟨⟨false,58989⟩,⟨false,59858⟩⟩, ⟨⟨true,6798⟩,⟨true,6143⟩⟩,
        ⟨⟨false,472⟩,⟨false,1107⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6233641160126⟩,⟨false,6235184341886⟩⟩,
        ⟨⟨true,489420844926⟩,⟨true,488961112983⟩⟩,
        ⟨⟨false,46776840273⟩,⟨false,46843160301⟩⟩, ⟨⟨true,4574058777⟩,⟨true,4565248139⟩⟩,
        ⟨⟨false,467261383⟩,⟨false,468391023⟩⟩, ⟨⟨true,48641926⟩,⟨true,48499447⟩⟩,
        ⟨⟨false,5140048⟩,⟨false,5158228⟩⟩, ⟨⟨true,552741⟩,⟨true,549992⟩⟩,
        ⟨⟨false,59347⟩,⟨false,60213⟩⟩, ⟨⟨true,6837⟩,⟨true,6177⟩⟩,
        ⟨⟨false,478⟩,⟨false,1112⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6249403979832⟩,⟨false,6250951505956⟩⟩, [
        ⟨⟨false,6225996528808⟩,⟨false,6227559710513⟩⟩,
        ⟨⟨true,485855130724⟩,⟨true,485394215688⟩⟩,
        ⟨⟨false,46649367305⟩,⟨false,46715720286⟩⟩, ⟨⟨true,4541117075⟩,⟨true,4532314269⟩⟩,
        ⟨⟨false,465416254⟩,⟨false,466543701⟩⟩, ⟨⟨true,48307133⟩,⟨true,48164990⟩⟩,
        ⟨⟨false,5115238⟩,⟨false,5133420⟩⟩, ⟨⟨true,549099⟩,⟨true,546303⟩⟩,
        ⟨⟨false,59000⟩,⟨false,59917⟩⟩, ⟨⟨true,6814⟩,⟨true,6111⟩⟩,
        ⟨⟨false,456⟩,⟨false,1139⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6249403979832⟩,⟨false,6250951505956⟩⟩,
        ⟨⟨true,488129463508⟩,⟨true,487668678701⟩⟩,
        ⟨⟨false,46882939861⟩,⟨false,46949410980⟩⟩, ⟨⟨true,4565316422⟩,⟨true,4556488136⟩⟩,
        ⟨⟨false,467983800⟩,⟨false,469115336⟩⟩, ⟨⟨true,48582084⟩,⟨true,48439365⟩⟩,
        ⟨⟨false,5145000⟩,⟨false,5163245⟩⟩, ⟨⟨true,552349⟩,⟨true,549551⟩⟩,
        ⟨⟨false,59358⟩,⟨false,60272⟩⟩, ⟨⟨true,6853⟩,⟨true,6145⟩⟩,
        ⟨⟨false,462⟩,⟨false,1144⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6259743510554⟩,⟨false,6261294336564⟩⟩, [
        ⟨⟨false,6236287077838⟩,⟨false,6237853595755⟩⟩,
        ⟨⟨true,484853819423⟩,⟨true,484392124880⟩⟩,
        ⟨⟨false,46746997889⟩,⟨false,46813475598⟩⟩, ⟨⟨true,4531578209⟩,⟨true,4522758351⟩⟩,
        ⟨⟨false,466350160⟩,⟨false,467479752⟩⟩, ⟨⟨true,48215531⟩,⟨true,48073088⟩⟩,
        ⟨⟨false,5124221⟩,⟨false,5142483⟩⟩, ⟨⟨true,548235⟩,⟨true,545386⟩⟩,
        ⟨⟨false,59063⟩,⟨false,60028⟩⟩, ⟨⟨true,6830⟩,⟨true,6079⟩⟩,
        ⟨⟨false,440⟩,⟨false,1171⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6259743510554⟩,⟨false,6261294336564⟩⟩,
        ⟨⟨true,487123366413⟩,⟨true,486661803326⟩⟩,
        ⟨⟨false,46981038996⟩,⟨false,47047634979⟩⟩, ⟨⟨true,4555731586⟩,⟨true,4546886215⟩⟩,
        ⟨⟨false,468922223⟩,⟨false,470055913⟩⟩, ⟨⟨true,48490036⟩,⟨true,48347021⟩⟩,
        ⟨⟨false,5154026⟩,⟨false,5172351⟩⟩, ⟨⟨true,551480⟩,⟨true,548632⟩⟩,
        ⟨⟨false,59421⟩,⟨false,60385⟩⟩, ⟨⟨true,6869⟩,⟨true,6113⟩⟩,
        ⟨⟨false,446⟩,⟨false,1176⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6266469616471⟩,⟨false,6268022884117⟩⟩, [
        ⟨⟨false,6242970466542⟩,⟨false,6244539449942⟩⟩,
        ⟨⟨true,484100296297⟩,⟨true,483638028049⟩⟩,
        ⟨⟨false,46832085004⟩,⟨false,46898662954⟩⟩, ⟨⟨true,4521955487⟩,⟨true,4513119991⟩⟩,
        ⟨⟨false,467440093⟩,⟨false,468571972⟩⟩, ⟨⟨true,48091903⟩,⟨true,47949109⟩⟩,
        ⟨⟨false,5138245⟩,⟨false,5156597⟩⟩, ⟨⟨true,546661⟩,⟨true,543760⟩⟩,
        ⟨⟨false,59221⟩,⟨false,60236⟩⟩, ⟨⟨true,6833⟩,⟨true,6034⟩⟩,
        ⟨⟨false,424⟩,⟨false,1203⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6266469616471⟩,⟨false,6268022884117⟩⟩,
        ⟨⟨true,486365012165⟩,⟨true,485902876062⟩⟩,
        ⟨⟨false,47066673321⟩,⟨false,47133369724⟩⟩, ⟨⟨true,4546046786⟩,⟨true,4537185728⟩⟩,
        ⟨⟨false,470019211⟩,⟨false,471155192⟩⟩, ⟨⟨true,48365606⟩,⟨true,48222238⟩⟩,
        ⟨⟨false,5168142⟩,⟨false,5186557⟩⟩, ⟨⟨true,549896⟩,⟨true,546992⟩⟩,
        ⟨⟨false,59582⟩,⟨false,60594⟩⟩, ⟨⟨true,6872⟩,⟨true,6068⟩⟩,
        ⟨⟨false,430⟩,⟨false,1208⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5583803709639⟩,⟨false,5590543228185⟩⟩, [
        ⟨⟨false,5548614312993⟩,⟨false,5555360060666⟩⟩,
        ⟨⟨true,624274823178⟩,⟨true,623031600033⟩⟩,
        ⟨⟨false,70051806872⟩,⟨false,70246949432⟩⟩, ⟨⟨true,7915190122⟩,⟨true,7886902745⟩⟩,
        ⟨⟨false,889129066⟩,⟨false,893039799⟩⟩, ⟨⟨true,100890081⟩,⟨true,100366032⟩⟩,
        ⟨⟨false,11343932⟩,⟨false,11412652⟩⟩, ⟨⟨true,1292648⟩,⟨true,1283753⟩⟩,
        ⟨⟨false,145442⟩,⟨false,146608⟩⟩, ⟨⟨true,16663⟩,⟨true,16483⟩⟩,
        ⟨⟨false,1848⟩,⟨false,1921⟩⟩, ⟨⟨true,241⟩,⟨true,186⟩⟩], [
        ⟨⟨false,5583803709639⟩,⟨false,5590543228185⟩⟩,
        ⟨⟨true,628239178830⟩,⟨true,626993490511⟩⟩,
        ⟨⟨false,70498453759⟩,⟨false,70694235907⟩⟩, ⟨⟨true,7965722173⟩,⟨true,7937321241⟩⟩,
        ⟨⟨false,894827700⟩,⟨false,898756006⟩⟩, ⟨⟨true,101537522⟩,⟨true,101010938⟩⟩,
        ⟨⟨false,11417006⟩,⟨false,11486077⟩⟩, ⟨⟨true,1300982⟩,⟨true,1292047⟩⟩,
        ⟨⟨false,146383⟩,⟨false,147556⟩⟩, ⟨⟨true,16773⟩,⟨true,16590⟩⟩,
        ⟨⟨false,1860⟩,⟨false,1932⟩⟩, ⟨⟨true,245⟩,⟨true,186⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9096683304418⟩,⟨false,9107141249672⟩⟩, [
        ⟨⟨false,9044657784933⟩,⟨false,9055129316717⟩⟩,
        ⟨⟨true,967037286994⟩,⟨true,965138313557⟩⟩,
        ⟨⟨false,103588763724⟩,⟨false,103877192378⟩⟩,
        ⟨⟨true,11220712302⟩,⟨true,11180369972⟩⟩, ⟨⟨false,1213125001⟩,⟨false,1218510900⟩⟩,
        ⟨⟨true,132992284⟩,⟨true,132293881⟩⟩, ⟨⟨false,14495512⟩,⟨false,14584379⟩⟩,
        ⟨⟨true,1606551⟩,⟨true,1595342⟩⟩, ⟨⟨false,176283⟩,⟨false,177739⟩⟩,
        ⟨⟨true,19777⟩,⟨true,19520⟩⟩, ⟨⟨false,2129⟩,⟨false,2252⟩⟩, ⟨⟨true,297⟩,⟨true,191⟩⟩], [
        ⟨⟨false,9096683304418⟩,⟨false,9107141249672⟩⟩,
        ⟨⟨true,972655759899⟩,⟨true,970753593519⟩⟩,
        ⟨⟨false,104198064638⟩,⟨false,104487349367⟩⟩,
        ⟨⟨true,11287308893⟩,⟨true,11246817185⟩⟩, ⟨⟨false,1220405840⟩,⟨false,1225814306⟩⟩,
        ⟨⟨true,133796804⟩,⟨true,133095225⟩⟩, ⟨⟨false,14584080⟩,⟨false,14673369⟩⟩,
        ⟨⟨true,1616430⟩,⟨true,1605174⟩⟩, ⟨⟨false,177379⟩,⟨false,178841⟩⟩,
        ⟨⟨true,19902⟩,⟨true,19641⟩⟩, ⟨⟨false,2141⟩,⟨false,2265⟩⟩, ⟨⟨true,301⟩,⟨true,191⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11287059409220⟩,⟨false,11299510866083⟩⟩, [
        ⟨⟨false,11227407936979⟩,⟨false,11239878613212⟩⟩,
        ⟨⟨true,1149284983516⟩,⟨true,1147046648801⟩⟩,
        ⟨⟨false,118786703138⟩,⟨false,119118197117⟩⟩,
        ⟨⟨true,12498442295⟩,⟨true,12453237187⟩⟩, ⟨⟨false,1319988090⟩,⟨false,1325889727⟩⟩,
        ⟨⟨true,142037744⟩,⟨true,141286690⟩⟩, ⟨⟨false,15254006⟩,⟨false,15348141⟩⟩,
        ⟨⟨true,1671200⟩,⟨true,1659446⟩⟩, ⟨⟨false,181692⟩,⟨false,183241⟩⟩,
        ⟨⟨true,20269⟩,⟨true,19957⟩⟩, ⟨⟨false,2142⟩,⟨false,2317⟩⟩, ⟨⟨true,329⟩,⟨true,175⟩⟩], [
        ⟨⟨false,11287059409220⟩,⟨false,11299510866083⟩⟩,
        ⟨⟨true,1155542312475⟩,⟨true,1153300626813⟩⟩,
        ⟨⟨false,119449626104⟩,⟨false,119782043272⟩⟩,
        ⟨⟨true,12569561627⟩,⟨true,12524196884⟩⟩, ⟨⟨false,1327649546⟩,⟨false,1333575012⟩⟩,
        ⟨⟨true,142874576⟩,⟨true,142120212⟩⟩, ⟨⟨false,15345302⟩,⟨false,15439873⟩⟩,
        ⟨⟨true,1681313⟩,⟨true,1669509⟩⟩, ⟨⟨false,182806⟩,⟨false,184366⟩⟩,
        ⟨⟨true,20394⟩,⟨true,20078⟩⟩, ⟨⟨false,2154⟩,⟨false,2330⟩⟩, ⟨⟨true,333⟩,⟨true,175⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12640678364912⟩,⟨false,12654161019385⟩⟩, [
        ⟨⟨false,12577814427081⟩,⟨false,12591319878421⟩⟩,
        ⟨⟨true,1242280799743⟩,⟨true,1239869624724⟩⟩,
        ⟨⟨false,125190776765⟩,⟨false,125541379595⟩⟩,
        ⟨⟨true,12943712030⟩,⟨true,12896674592⟩⟩, ⟨⟨false,1350801724⟩,⟨false,1356866922⟩⟩,
        ⟨⟨true,144200286⟩,⟨true,143435213⟩⟩, ⟨⟨false,15404300⟩,⟨false,15499629⟩⟩,
        ⟨⟨true,1681863⟩,⟨true,1669975⟩⟩, ⟨⟨false,182411⟩,⟨false,184018⟩⟩,
        ⟨⟨true,20346⟩,⟨true,19984⟩⟩, ⟨⟨false,2126⟩,⟨false,2349⟩⟩, ⟨⟨true,361⟩,⟨true,159⟩⟩], [
        ⟨⟨false,12640678364912⟩,⟨false,12654161019385⟩⟩,
        ⟨⟨true,1248760578750⟩,⟨true,1246346044808⟩⟩,
        ⟨⟨false,125869156911⟩,⟨false,126220701651⟩⟩,
        ⟨⟨true,13015911750⟩,⟨true,12968712077⟩⟩, ⟨⟨false,1358538580⟩,⟨false,1364627878⟩⟩,
        ⟨⟨true,145042435⟩,⟨true,144274028⟩⟩, ⟨⟨false,15495967⟩,⟨false,15591735⟩⟩,
        ⟨⟨true,1692005⟩,⟨true,1680067⟩⟩, ⟨⟨false,183525⟩,⟨false,185143⟩⟩,
        ⟨⟨true,20472⟩,⟨true,20105⟩⟩, ⟨⟨false,2138⟩,⟨false,2362⟩⟩, ⟨⟨true,365⟩,⟨true,159⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13469758418040⟩,⟨false,13483749768776⟩⟩, [
        ⟨⟨false,13405673980748⟩,⟨false,13419690090976⟩⟩,
        ⟨⟨true,1287113248540⟩,⟨true,1284615291255⟩⟩,
        ⟨⟨false,127623961094⟩,⟨false,127982597463⟩⟩,
        ⟨⟨true,13077428195⟩,⟨true,13029764692⟩⟩, ⟨⟨false,1358122641⟩,⟨false,1364232873⟩⟩,
        ⟨⟨true,144608277⟩,⟨true,143840079⟩⟩, ⟨⟨false,15426793⟩,⟨false,15522358⟩⟩,
        ⟨⟨true,1683155⟩,⟨true,1671210⟩⟩, ⟨⟨false,182459⟩,⟨false,184114⟩⟩,
        ⟨⟨true,20378⟩,⟨true,19968⟩⟩, ⟨⟨false,2110⟩,⟨false,2381⟩⟩, ⟨⟨true,393⟩,⟨true,143⟩⟩], [
        ⟨⟨false,13469758418040⟩,⟨false,13483749768776⟩⟩,
        ⟨⟨true,1293659773170⟩,⟨true,1291158470224⟩⟩,
        ⟨⟨false,128306013480⟩,⟨false,128665596344⟩⟩,
        ⟨⟨true,13149831567⟩,⟨true,13102005267⟩⟩, ⟨⟨false,1365870789⟩,⟨false,1372005165⟩⟩,
        ⟨⟨true,145451059⟩,⟨true,144679525⟩⟩, ⟨⟨false,15518495⟩,⟨false,15614500⟩⟩,
        ⟨⟨true,1693300⟩,⟨true,1681302⟩⟩, ⟨⟨false,183573⟩,⟨false,185239⟩⟩,
        ⟨⟨true,20504⟩,⟨true,20089⟩⟩, ⟨⟨false,2122⟩,⟨false,2394⟩⟩, ⟨⟨true,397⟩,⟨true,143⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13973049006363⟩,⟨false,13987274588856⟩⟩, [
        ⟨⟨false,13908570737175⟩,⟨false,13922822003249⟩⟩,
        ⟨⟨true,1306909102471⟩,⟨true,1304367904654⟩⟩,
        ⟨⟨false,128408819535⟩,⟨false,128770576905⟩⟩,
        ⟨⟨true,13109141284⟩,⟨true,13061293931⟩⟩, ⟨⟨false,1359402261⟩,⟨false,1365522445⟩⟩,
        ⟨⟨true,144661233⟩,⟨true,143892492⟩⟩, ⟨⟨false,15428939⟩,⟨false,15524573⟩⟩,
        ⟨⟨true,1683270⟩,⟨true,1671275⟩⟩, ⟨⟨false,182443⟩,⟨false,184146⟩⟩,
        ⟨⟨true,20410⟩,⟨true,19952⟩⟩, ⟨⟨false,2094⟩,⟨false,2413⟩⟩, ⟨⟨true,425⟩,⟨true,127⟩⟩], [
        ⟨⟨false,13973049006363⟩,⟨false,13987274588856⟩⟩,
        ⟨⟨true,1313471440546⟩,⟨true,1310926904419⟩⟩,
        ⟨⟨false,129091514011⟩,⟨false,129454218830⟩⟩,
        ⟨⟨true,13181571060⟩,⟨true,13133560811⟩⟩, ⟨⟨false,1367151499⟩,⟨false,1373295831⟩⟩,
        ⟨⟨true,145504062⟩,⟨true,144731984⟩⟩, ⟨⟨false,15520641⟩,⟨false,15616718⟩⟩,
        ⟨⟨true,1693416⟩,⟨true,1681367⟩⟩, ⟨⟨false,183557⟩,⟨false,185271⟩⟩,
        ⟨⟨true,20536⟩,⟨true,20073⟩⟩, ⟨⟨false,2106⟩,⟨false,2426⟩⟩, ⟨⟨true,429⟩,⟨true,127⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14275854293364⟩,⟨false,14290175958495⟩⟩, [
        ⟨⟨false,14211282560763⟩,⟨false,14225630256513⟩⟩,
        ⟨⟨true,1314323254617⟩,⟨true,1311760416364⟩⟩,
        ⟨⟨false,128594841743⟩,⟨false,128957650575⟩⟩,
        ⟨⟨true,13113988841⟩,⟨true,13066100623⟩⟩, ⟨⟨false,1359529322⟩,⟨false,1365650993⟩⟩,
        ⟨⟨true,144664727⟩,⟨true,143895898⟩⟩, ⟨⟨false,15429010⟩,⟨false,15524693⟩⟩,
        ⟨⟨true,1683302⟩,⟨true,1671259⟩⟩, ⟨⟨false,182427⟩,⟨false,184178⟩⟩,
        ⟨⟨true,20442⟩,⟨true,19936⟩⟩, ⟨⟨false,2078⟩,⟨false,2445⟩⟩, ⟨⟨true,457⟩,⟨true,111⟩⟩], [
        ⟨⟨false,14275854293364⟩,⟨false,14290175958495⟩⟩,
        ⟨⟨true,1320888005794⟩,⟨true,1318321830991⟩⟩,
        ⟨⟨false,129277600058⟩,⟨false,129641356483⟩⟩,
        ⟨⟨true,13186420348⟩,⟨true,13138369223⟩⟩, ⟨⟨false,1367278606⟩,⟨false,1373424426⟩⟩,
        ⟨⟨true,145507556⟩,⟨true,144735391⟩⟩, ⟨⟨false,15520712⟩,⟨false,15616838⟩⟩,
        ⟨⟨true,1693448⟩,⟨true,1681351⟩⟩, ⟨⟨false,183541⟩,⟨false,185303⟩⟩,
        ⟨⟨true,20568⟩,⟨true,20057⟩⟩, ⟨⟨false,2090⟩,⟨false,2458⟩⟩, ⟨⟨true,461⟩,⟨true,111⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14456417974133⟩,⟨false,14470770206942⟩⟩, [
        ⟨⟨false,14391836377468⟩,⟨false,14406214712408⟩⟩,
        ⟨⟨true,1316046003784⟩,⟨true,1313472084306⟩⟩,
        ⟨⟨false,128614378487⟩,⟨false,128977425467⟩⟩,
        ⟨⟨true,13114238633⟩,⟨true,13066345938⟩⟩, ⟨⟨false,1359532559⟩,⟨false,1365654345⟩⟩,
        ⟨⟨true,144664801⟩,⟨true,143895923⟩⟩, ⟨⟨false,15428994⟩,⟨false,15524725⟩⟩,
        ⟨⟨true,1683334⟩,⟨true,1671243⟩⟩, ⟨⟨false,182411⟩,⟨false,184210⟩⟩,
        ⟨⟨true,20474⟩,⟨true,19920⟩⟩, ⟨⟨false,2062⟩,⟨false,2477⟩⟩, ⟨⟨true,489⟩,⟨true,95⟩⟩], [
        ⟨⟨false,14456417974133⟩,⟨false,14470770206942⟩⟩,
        ⟨⟨true,1322610878738⟩,⟨true,1320033622720⟩⟩,
        ⟨⟨false,129297138442⟩,⟨false,129661133033⟩⟩,
        ⟨⟨true,13186670162⟩,⟨true,13138614561⟩⟩, ⟨⟨false,1367281843⟩,⟨false,1373427778⟩⟩,
        ⟨⟨true,145507630⟩,⟨true,144735416⟩⟩, ⟨⟨false,15520696⟩,⟨false,15616870⟩⟩,
        ⟨⟨true,1693480⟩,⟨true,1681335⟩⟩, ⟨⟨false,183525⟩,⟨false,185335⟩⟩,
        ⟨⟨true,20600⟩,⟨true,20041⟩⟩, ⟨⟨false,2074⟩,⟨false,2490⟩⟩, ⟨⟨true,493⟩,⟨true,95⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14563124149682⟩,⟨false,14577493446989⟩⟩, [
        ⟨⟨false,14498539921990⟩,⟨false,14512935349787⟩⟩,
        ⟨⟨true,1315460494358⟩,⟨true,1312880232867⟩⟩,
        ⟨⟨false,128619573055⟩,⟨false,128982698057⟩⟩,
        ⟨⟨true,13114186818⟩,⟨true,13066292985⟩⟩, ⟨⟨false,1359533095⟩,⟨false,1365654941⟩⟩,
        ⟨⟨true,144664814⟩,⟨true,143895888⟩⟩, ⟨⟨false,15428978⟩,⟨false,15524757⟩⟩,
        ⟨⟨true,1683351⟩,⟨true,1671212⟩⟩, ⟨⟨false,182395⟩,⟨false,184242⟩⟩,
        ⟨⟨true,20491⟩,⟨true,19889⟩⟩, ⟨⟨false,2046⟩,⟨false,2509⟩⟩, ⟨⟨true,506⟩,⟨true,64⟩⟩], [
        ⟨⟨false,14563124149682⟩,⟨false,14577493446989⟩⟩,
        ⟨⟨true,1322025343002⟩,⟨true,1319441745209⟩⟩,
        ⟨⟨false,129302333294⟩,⟨false,129666405903⟩⟩,
        ⟨⟨true,13186618345⟩,⟨true,13138561604⟩⟩, ⟨⟨false,1367282379⟩,⟨false,1373428374⟩⟩,
        ⟨⟨true,145507643⟩,⟨true,144735381⟩⟩, ⟨⟨false,15520680⟩,⟨false,15616902⟩⟩,
        ⟨⟨true,1693497⟩,⟨true,1681304⟩⟩, ⟨⟨false,183509⟩,⟨false,185367⟩⟩,
        ⟨⟨true,20617⟩,⟨true,20010⟩⟩, ⟨⟨false,2058⟩,⟨false,2522⟩⟩, ⟨⟨true,510⟩,⟨true,64⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14625617607559⟩,⟨false,14640006809311⟩⟩, [
        ⟨⟨false,14561019461080⟩,⟨false,14575434866481⟩⟩,
        ⟨⟨true,1314173652068⟩,⟨true,1311589233762⟩⟩,
        ⟨⟨false,128647253792⟩,⟨false,129010538967⟩⟩,
        ⟨⟨true,13113567423⟩,⟨true,13065668276⟩⟩, ⟨⟨false,1359547428⟩,⟨false,1365669470⟩⟩,
        ⟨⟨true,144664494⟩,⟨true,143895517⟩⟩, ⟨⟨false,15428965⟩,⟨false,15524792⟩⟩,
        ⟨⟨true,1683367⟩,⟨true,1671180⟩⟩, ⟨⟨false,182379⟩,⟨false,184274⟩⟩,
        ⟨⟨true,20507⟩,⟨true,19857⟩⟩, ⟨⟨false,2030⟩,⟨false,2541⟩⟩, ⟨⟨true,522⟩,⟨true,32⟩⟩], [
        ⟨⟨false,14625617607559⟩,⟨false,14640006809311⟩⟩,
        ⟨⟨true,1320738189219⟩,⟨true,1318150435465⟩⟩,
        ⟨⟨false,129330021247⟩,⟨false,129694254030⟩⟩,
        ⟨⟨true,13185998778⟩,⟨true,13137936721⟩⟩, ⟨⟨false,1367296716⟩,⟨false,1373442907⟩⟩,
        ⟨⟨true,145507323⟩,⟨true,144735010⟩⟩, ⟨⟨false,15520667⟩,⟨false,15616937⟩⟩,
        ⟨⟨true,1693513⟩,⟨true,1681272⟩⟩, ⟨⟨false,183493⟩,⟨false,185399⟩⟩,
        ⟨⟨true,20633⟩,⟨true,19978⟩⟩, ⟨⟨false,2042⟩,⟨false,2554⟩⟩, ⟨⟨true,526⟩,⟨true,32⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14661892060610⟩,⟨false,14676298735132⟩⟩, [
        ⟨⟨false,14597270264789⟩,⟨false,14611703216828⟩⟩,
        ⟨⟨true,1312876313057⟩,⟨true,1310289052421⟩⟩,
        ⟨⟨false,128694369677⟩,⟨false,129057840228⟩⟩,
        ⟨⟨true,13111831388⟩,⟨true,13063922556⟩⟩, ⟨⟨false,1359612267⟩,⟨false,1365734818⟩⟩,
        ⟨⟨true,144662063⟩,⟨true,143893016⟩⟩, ⟨⟨false,15429033⟩,⟨false,15524910⟩⟩,
        ⟨⟨true,1683383⟩,⟨true,1671148⟩⟩, ⟨⟨false,182363⟩,⟨false,184306⟩⟩,
        ⟨⟨true,20523⟩,⟨true,19825⟩⟩, ⟨⟨false,2014⟩,⟨false,2573⟩⟩, ⟨⟨true,538⟩,⟨true,0⟩⟩], [
        ⟨⟨false,14661892060610⟩,⟨false,14676298735132⟩⟩,
        ⟨⟨true,1319439978896⟩,⟨true,1316849383947⟩⟩,
        ⟨⟨false,129377169686⟩,⟨false,129741587855⟩⟩,
        ⟨⟨true,13184261507⟩,⟨true,13136189768⟩⟩, ⟨⟨false,1367361603⟩,⟨false,1373508304⟩⟩,
        ⟨⟨true,145504890⟩,⟨true,144732507⟩⟩, ⟨⟨false,15520735⟩,⟨false,15617055⟩⟩,
        ⟨⟨true,1693529⟩,⟨true,1681240⟩⟩, ⟨⟨false,183477⟩,⟨false,185431⟩⟩,
        ⟨⟨true,20649⟩,⟨true,19946⟩⟩, ⟨⟨false,2026⟩,⟨false,2586⟩⟩, ⟨⟨true,542⟩,⟨true,0⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14682760429485⟩,⟨false,14697180657117⟩⟩, [
        ⟨⟨false,14618111175560⟩,⟨false,14632557737742⟩⟩,
        ⟨⟨true,1311812144249⟩,⟨true,1309222895953⟩⟩,
        ⟨⟨false,128749103976⟩,⟨false,129112750114⟩⟩,
        ⟨⟨true,13108995518⟩,⟨true,13061073942⟩⟩, ⟨⟨false,1359760241⟩,⟨false,1365883681⟩⟩,
        ⟨⟨true,144654309⟩,⟨true,143885161⟩⟩, ⟨⟨false,15429420⟩,⟨false,15525348⟩⟩,
        ⟨⟨true,1683385⟩,⟨true,1671102⟩⟩, ⟨⟨false,182347⟩,⟨false,184338⟩⟩,
        ⟨⟨true,20539⟩,⟨true,19793⟩⟩, ⟨⟨false,1998⟩,⟨false,2605⟩⟩, ⟨⟨true,554⟩,⟨false,32⟩⟩], [
        ⟨⟨false,14682760429485⟩,⟨false,14697180657117⟩⟩,
        ⟨⟨true,1318374387495⟩,⟨true,1315781805884⟩⟩,
        ⟨⟨false,129431978226⟩,⟨false,129796572022⟩⟩,
        ⟨⟨true,13181421737⟩,⟨true,13133337245⟩⟩, ⟨⟨false,1367509784⟩,⟨false,1373657372⟩⟩,
        ⟨⟨true,145497126⟩,⟨true,144724641⟩⟩, ⟨⟨false,15521123⟩,⟨false,15617494⟩⟩,
        ⟨⟨true,1693531⟩,⟨true,1681194⟩⟩, ⟨⟨false,183461⟩,⟨false,185463⟩⟩,
        ⟨⟨true,20665⟩,⟨true,19914⟩⟩, ⟨⟨false,2010⟩,⟨false,2618⟩⟩, ⟨⟨true,558⟩,⟨false,32⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14694659072916⟩,⟨false,14709089079217⟩⟩, [
        ⟨⟨false,14629983434758⟩,⟨false,14644439812830⟩⟩,
        ⟨⟨true,1311023642306⟩,⟨true,1308432972813⟩⟩,
        ⟨⟨false,128801700146⟩,⟨false,129165497568⟩⟩,
        ⟨⟨true,13105471746⟩,⟨true,13057536234⟩⟩, ⟨⟨false,1359997345⟩,⟨false,1366121999⟩⟩,
        ⟨⟨true,144638309⟩,⟨true,143869016⟩⟩, ⟨⟨false,15430482⟩,⟨false,15526468⟩⟩,
        ⟨⟨true,1683335⟩,⟨true,1671004⟩⟩, ⟨⟨false,182331⟩,⟨false,184370⟩⟩,
        ⟨⟨true,20555⟩,⟨true,19761⟩⟩, ⟨⟨false,1982⟩,⟨false,2637⟩⟩, ⟨⟨true,570⟩,⟨false,64⟩⟩], [
        ⟨⟨false,14694659072916⟩,⟨false,14709089079217⟩⟩,
        ⟨⟨true,1317584117848⟩,⟨true,1314990115691⟩⟩,
        ⟨⟨false,129484693338⟩,⟨false,129849438513⟩⟩,
        ⟨⟨true,13177889926⟩,⟨true,13129791485⟩⟩, ⟨⟨false,1367747433⟩,⟨false,1373896235⟩⟩,
        ⟨⟨true,145481088⟩,⟨true,144708457⟩⟩, ⟨⟨false,15522189⟩,⟨false,15618615⟩⟩,
        ⟨⟨true,1693481⟩,⟨true,1681094⟩⟩, ⟨⟨false,183445⟩,⟨false,185495⟩⟩,
        ⟨⟨true,20681⟩,⟨true,19882⟩⟩, ⟨⟨false,1994⟩,⟨false,2650⟩⟩, ⟨⟨true,574⟩,⟨false,64⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14701383072954⟩,⟨false,14715819795225⟩⟩, [
        ⟨⟨false,14636684842859⟩,⟨false,14651147957638⟩⟩,
        ⟨⟨true,1310475136200⟩,⟨true,1307883455429⟩⟩,
        ⟨⟨false,128846725097⟩,⟨false,129210645417⟩⟩,
        ⟨⟨true,13101765083⟩,⟨true,13053815974⟩⟩, ⟨⟨false,1360303379⟩,⟨false,1366429459⟩⟩,
        ⟨⟨true,144612990⟩,⟨true,143843512⟩⟩, ⟨⟨false,15432562⟩,⟨false,15528610⟩⟩,
        ⟨⟨true,1683183⟩,⟨true,1670804⟩⟩, ⟨⟨false,182321⟩,⟨false,184408⟩⟩,
        ⟨⟨true,20571⟩,⟨true,19729⟩⟩, ⟨⟨false,1966⟩,⟨false,2669⟩⟩, ⟨⟨true,586⟩,⟨false,96⟩⟩], [
        ⟨⟨false,14701383072954⟩,⟨false,14715819795225⟩⟩,
        ⟨⟨true,1317033751804⟩,⟨true,1314438738434⟩⟩,
        ⟨⟨false,129529871854⟩,⟨false,129894740072⟩⟩,
        ⟨⟨true,13174170546⟩,⟨true,13126058486⟩⟩, ⟨⟨false,1368054522⟩,⟨false,1374204753⟩⟩,
        ⟨⟨true,145455681⟩,⟨true,144682865⟩⟩, ⟨⟨false,15524277⟩,⟨false,15620764⟩⟩,
        ⟨⟨true,1693329⟩,⟨true,1680893⟩⟩, ⟨⟨false,183435⟩,⟨false,185533⟩⟩,
        ⟨⟨true,20697⟩,⟨true,19850⟩⟩, ⟨⟨false,1978⟩,⟨false,2682⟩⟩, ⟨⟨true,590⟩,⟨false,96⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14705149063926⟩,⟨false,14719590231521⟩⟩, [
        ⟨⟨false,14640432960312⟩,⟨false,14654900529760⟩⟩,
        ⟨⟨true,1310110209102⟩,⟨true,1307517821951⟩⟩,
        ⟨⟨false,128882329163⟩,⟨false,129246345630⟩⟩,
        ⟨⟨true,13098284230⟩,⟨true,13050322823⟩⟩, ⟨⟨false,1360644387⟩,⟨false,1366771980⟩⟩,
        ⟨⟨true,144579534⟩,⟨true,143809837⟩⟩, ⟨⟨false,15435832⟩,⟨false,15531948⟩⟩,
        ⟨⟨true,1682883⟩,⟨true,1670452⟩⟩, ⟨⟨false,182329⟩,⟨false,184464⟩⟩,
        ⟨⟨true,20587⟩,⟨true,19697⟩⟩, ⟨⟨false,1950⟩,⟨false,2701⟩⟩, ⟨⟨true,602⟩,⟨false,128⟩⟩], [
        ⟨⟨false,14705149063926⟩,⟨false,14719590231521⟩⟩,
        ⟨⟨true,1316667077224⟩,⟨true,1314071357032⟩⟩,
        ⟨⟨false,129565647123⟩,⟨false,129930611671⟩⟩,
        ⟨⟨true,13170672889⟩,⟨true,13122548495⟩⟩, ⟨⟨false,1368397183⟩,⟨false,1374548930⟩⟩,
        ⟨⟨true,145422061⟩,⟨true,144649028⟩⟩, ⟨⟨false,15527562⟩,⟨false,15624118⟩⟩,
        ⟨⟨true,1693026⟩,⟨true,1680541⟩⟩, ⟨⟨false,183443⟩,⟨false,185589⟩⟩,
        ⟨⟨true,20713⟩,⟨true,19818⟩⟩, ⟨⟨false,1962⟩,⟨false,2714⟩⟩, ⟨⟨true,606⟩,⟨false,128⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14707239573448⟩,⟨false,14721683597884⟩⟩, [
        ⟨⟨false,14642510135745⟩,⟨false,14656980564466⟩⟩,
        ⟨⟨true,1309875582021⟩,⟨true,1307282711923⟩⟩,
        ⟨⟨false,128908872699⟩,⟨false,129272962256⟩⟩,
        ⟨⟨true,13095276692⟩,⟨true,13047304788⟩⟩, ⟨⟨false,1360985677⟩,⟨false,1367114748⟩⟩,
        ⟨⟨true,144540764⟩,⟨true,143770827⟩⟩, ⟨⟨false,15440224⟩,⟨false,15536414⟩⟩,
        ⟨⟨true,1682403⟩,⟨true,1669921⟩⟩, ⟨⟨false,182362⟩,⟨false,184547⟩⟩,
        ⟨⟨true,20603⟩,⟨true,19665⟩⟩, ⟨⟨false,1934⟩,⟨false,2733⟩⟩, ⟨⟨true,618⟩,⟨false,160⟩⟩], [
        ⟨⟨false,14707239573448⟩,⟨false,14721683597884⟩⟩,
        ⟨⟨true,1316430939275⟩,⟨true,1313834735344⟩⟩,
        ⟨⟨false,129592362120⟩,⟨false,129957399974⟩⟩,
        ⟨⟨true,13167645864⟩,⟨true,13119510929⟩⟩, ⟨⟨false,1368740691⟩,⟨false,1374893924⟩⟩,
        ⟨⟨true,145383038⟩,⟨true,144609765⟩⟩, ⟨⟨false,15531984⟩,⟨false,15628612⟩⟩,
        ⟨⟨true,1692543⟩,⟨true,1680007⟩⟩, ⟨⟨false,183477⟩,⟨false,185672⟩⟩,
        ⟨⟨true,20729⟩,⟨true,19786⟩⟩, ⟨⟨false,1946⟩,⟨false,2746⟩⟩, ⟨⟨true,622⟩,⟨false,160⟩⟩,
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
        (hz : (⟨⟨true,549755813888⟩,⟨true,539938745783⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,549755813888⟩,⟨true,539938745783⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z28B0
