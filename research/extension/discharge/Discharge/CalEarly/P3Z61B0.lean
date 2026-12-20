import Discharge.CalEarly.P3Z61D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z61B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z61D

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

private def midA : Iv := ⟨⟨false,22582982110371⟩,⟨false,22585019332856⟩⟩
private def halfA : Iv := ⟨⟨false,4011933516251⟩,⟨false,4011996614202⟩⟩
private def midB : Iv := ⟨⟨false,30683485427519⟩,⟨false,30684535587737⟩⟩
private def halfB : Iv := ⟨⟨false,4087519640679⟩,⟨false,4088569800897⟩⟩
private def midDiff : Iv := ⟨⟨true,8100503317151⟩,⟨true,8099516254880⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138071033939⟩,⟨true,4138017782518⟩⟩,
    ⟨⟨false,132001814327⟩,⟨false,132002734171⟩⟩, ⟨⟨false,1175205897⟩,⟨false,1175296677⟩⟩,
    ⟨⟨true,13618771⟩,⟨true,13618650⟩⟩, ⟨⟨true,1043478⟩,⟨true,1043387⟩⟩,
    ⟨⟨false,10930⟩,⟨false,10934⟩⟩, ⟨⟨false,1352⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138018160821⟩,⟨false,4138070691523⟩⟩,
    ⟨⟨false,129874801109⟩,⟨false,129910786558⟩⟩, ⟨⟨false,1419804886⟩,⟨false,1420471121⟩⟩,
    ⟨⟨true,11762298⟩,⟨true,11750019⟩⟩, ⟨⟨true,1240455⟩,⟨true,1239219⟩⟩,
    ⟨⟨false,4759⟩,⟨false,4780⟩⟩, ⟨⟨false,1850⟩,⟨false,1858⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1813865344404⟩,⟨false,1814460693242⟩⟩, [
        ⟨⟨false,1802487287168⟩,⟨false,1803088156949⟩⟩,
        ⟨⟨true,202141544109⟩,⟨true,201979929629⟩⟩,
        ⟨⟨false,22664256651⟩,⟨false,22693202024⟩⟩, ⟨⟨true,2551130450⟩,⟨true,2546637102⟩⟩,
        ⟨⟨false,286535936⟩,⟨false,287184132⟩⟩, ⟨⟨true,32372226⟩,⟨true,32282764⟩⟩,
        ⟨⟨false,3641941⟩,⟨false,3653953⟩⟩, ⟨⟨true,412986⟩,⟨true,411381⟩⟩,
        ⟨⟨false,46516⟩,⟨false,46748⟩⟩, ⟨⟨true,5318⟩,⟨true,5245⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1813865344404⟩,⟨false,1814460693242⟩⟩,
        ⟨⟨true,203420036647⟩,⟨true,203258419106⟩⟩,
        ⟨⟨false,22808107587⟩,⟨false,22837124907⟩⟩, ⟨⟨true,2567353987⟩,⟨true,2562844304⟩⟩,
        ⟨⟨false,288364356⟩,⟨false,289015339⟩⟩, ⟨⟨true,32579194⟩,⟨true,32489306⟩⟩,
        ⟨⟨false,3665301⟩,⟨false,3677375⟩⟩, ⟨⟨true,415640⟩,⟨true,414029⟩⟩,
        ⟨⟨false,46815⟩,⟨false,47051⟩⟩, ⟨⟨true,5353⟩,⟨true,5281⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3135948031950⟩,⟨false,3136927145237⟩⟩, [
        ⟨⟨false,3118278115120⟩,⟨false,3119266762155⟩⟩,
        ⟨⟨true,330587388994⟩,⟨true,330319186304⟩⟩,
        ⟨⟨false,35205127930⟩,⟨false,35251375351⟩⟩, ⟨⟨true,3781189203⟩,⟨true,3774311395⟩⟩,
        ⟨⟨false,406933022⟩,⟨false,407884458⟩⟩, ⟨⟨true,44237109⟩,⟨true,44110845⟩⟩,
        ⟨⟨false,4805962⟩,⟨false,4822330⟩⟩, ⟨⟨true,528253⟩,⟨true,526113⟩⟩,
        ⟨⟨false,57827⟩,⟨false,58155⟩⟩, ⟨⟨true,6469⟩,⟨true,6341⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3135948031950⟩,⟨false,3136927145237⟩⟩,
        ⟨⟨true,332481774868⟩,⟨true,332213614907⟩⟩,
        ⟨⟨false,35409384020⟩,⟨false,35455733729⟩⟩, ⟨⟨true,3803353619⟩,⟨true,3796452990⟩⟩,
        ⟨⟨false,409345469⟩,⟨false,410300682⟩⟩, ⟨⟨true,44501784⟩,⟨true,44374960⟩⟩,
        ⟨⟨false,4835006⟩,⟨false,4851452⟩⟩, ⟨⟨true,531471⟩,⟨true,529325⟩⟩,
        ⟨⟨false,58182⟩,⟨false,58514⟩⟩, ⟨⟨true,6510⟩,⟨true,6383⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4091602165411⟩,⟨false,4092822458265⟩⟩, [
        ⟨⟨false,4070637832562⟩,⟨false,4071870394878⟩⟩,
        ⟨⟨true,409655092251⟩,⟨true,409316912487⟩⟩,
        ⟨⟨false,41774713256⟩,⟨false,41831035814⟩⟩, ⟨⟨true,4330110811⟩,⟨true,4322028181⟩⟩,
        ⟨⟨false,452710376⟩,⟨false,453793873⟩⟩, ⟨⟨true,48086200⟩,⟨true,47946150⟩⟩,
        ⟨⟨false,5128039⟩,⟨false,5145832⟩⟩, ⟨⟨true,555519⟩,⟨true,553213⟩⟩,
        ⟨⟨false,60093⟩,⟨false,60479⟩⟩, ⟨⟨true,6689⟩,⟨true,6510⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4091602165411⟩,⟨false,4092822458265⟩⟩,
        ⟨⟨true,411824096135⟩,⟨true,411486003694⟩⟩,
        ⟨⟨false,42001925405⟩,⟨false,42058362276⟩⟩, ⟨⟨true,4354200906⟩,⟨true,4346093095⟩⟩,
        ⟨⟨false,455284347⟩,⟨false,456371937⟩⟩, ⟨⟨true,48364511⟩,⟨true,48223857⟩⟩,
        ⟨⟨false,5158230⟩,⟨false,5176105⟩⟩, ⟨⟨true,558833⟩,⟨true,556520⟩⟩,
        ⟨⟨false,60453⟩,⟨false,60846⟩⟩, ⟨⟨true,6730⟩,⟨true,6552⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4776666590656⟩,⟨false,4778033841233⟩⟩, [
        ⟨⟨false,4754098242284⟩,⟨false,4755479509277⟩⟩,
        ⟨⟨true,456375632361⟩,⟨true,455991588626⟩⟩,
        ⟨⟨false,44974349728⟩,⟨false,45036347110⟩⟩, ⟨⟨true,4550842196⟩,⟨true,4542189177⟩⟩,
        ⟨⟨false,467914552⟩,⟨false,469050292⟩⟩, ⟨⟨true,49144475⟩,⟨true,48999856⟩⟩,
        ⟨⟨false,5201301⟩,⟨false,5219510⟩⟩, ⟨⟨true,560684⟩,⟨true,558302⟩⟩,
        ⟨⟨false,60426⟩,⟨false,60864⟩⟩, ⟨⟨true,6738⟩,⟨true,6511⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4776666590656⟩,⟨false,4778033841233⟩⟩,
        ⟨⟨true,458654976610⟩,⟨true,458271049725⟩⟩,
        ⟨⟨false,45209184000⟩,⟨false,45271300111⟩⟩, ⟨⟨true,4575461311⟩,⟨true,4566782346⟩⟩,
        ⟨⟨false,470525257⟩,⟨false,471665181⟩⟩, ⟨⟨true,49425357⟩,⟨true,49280127⟩⟩,
        ⟨⟨false,5231672⟩,⟨false,5249963⟩⟩, ⟨⟨true,564013⟩,⟨true,561624⟩⟩,
        ⟨⟨false,60787⟩,⟨false,61233⟩⟩, ⟨⟨true,6779⟩,⟨true,6553⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5263690897163⟩,⟨false,5265144209337⟩⟩, [
        ⟨⟨false,5240418718251⟩,⟨false,5241887077650⟩⟩,
        ⟨⟨true,482455388648⟩,⟨true,482041264510⟩⟩,
        ⟨⟨false,46378415654⟩,⟨false,46443460110⟩⟩, ⟨⟨true,4627225890⟩,⟨true,4618327252⟩⟩,
        ⟨⟨false,472067460⟩,⟨false,473221179⟩⟩, ⟨⟨true,49373527⟩,⟨true,49227631⟩⟩,
        ⟨⟨false,5213845⟩,⟨false,5232173⟩⟩, ⟨⟨true,561409⟩,⟨true,558975⟩⟩,
        ⟨⟨false,60441⟩,⟨false,60927⟩⟩, ⟨⟨true,6770⟩,⟨true,6495⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5263690897163⟩,⟨false,5265144209337⟩⟩,
        ⟨⟨true,484772884283⟩,⟨true,484358892168⟩⟩,
        ⟨⟨false,46615331710⟩,⟨false,46680496371⟩⟩, ⟨⟨true,4651959405⟩,⟨true,4643034606⟩⟩,
        ⟨⟨false,474684462⟩,⟨false,475842381⟩⟩, ⟨⟨true,49654759⟩,⟨true,49508251⟩⟩,
        ⟨⟨false,5244238⟩,⟨false,5262644⟩⟩, ⟨⟨true,564740⟩,⟨true,562297⟩⟩,
        ⟨⟨false,60802⟩,⟨false,61296⟩⟩, ⟨⟨true,6811⟩,⟨true,6537⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5607057779280⟩,⟨false,5608558801705⟩⟩, [
        ⟨⟨false,5583523888511⟩,⟨false,5585040502722⟩⟩,
        ⟨⟨true,495777124604⟩,⟨true,495343195702⟩⟩,
        ⟨⟨false,46900328560⟩,⟨false,46966888925⟩⟩, ⟨⟨true,4648028883⟩,⟨true,4639039342⟩⟩,
        ⟨⟨false,472898240⟩,⟨false,474056921⟩⟩, ⟨⟨true,49407453⟩,⟨true,49261272⟩⟩,
        ⟨⟨false,5215198⟩,⟨false,5233584⟩⟩, ⟨⟨true,561490⟩,⟨true,559007⟩⟩,
        ⟨⟨false,60425⟩,⟨false,60959⟩⟩, ⟨⟨true,6802⟩,⟨true,6479⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5607057779280⟩,⟨false,5608558801705⟩⟩,
        ⟨⟨true,498105000296⟩,⟨true,497671209258⟩⟩,
        ⟨⟨false,47137661210⟩,⟨false,47204342198⟩⟩, ⟨⟨true,4672779321⟩,⟨true,4663763573⟩⟩,
        ⟨⟨false,475515931⟩,⟨false,476678817⟩⟩, ⟨⟨true,49688713⟩,⟨true,49541923⟩⟩,
        ⟨⟨false,5245591⟩,⟨false,5264057⟩⟩, ⟨⟨true,564821⟩,⟨true,562329⟩⟩,
        ⟨⟨false,60786⟩,⟨false,61328⟩⟩, ⟨⟨true,6843⟩,⟨true,6521⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5847137081340⟩,⟨false,5848662408075⟩⟩, [
        ⟨⟨false,5823532129325⟩,⟨false,5825073283845⟩⟩,
        ⟨⟨true,501527751359⟩,⟨true,501080689545⟩⟩,
        ⟨⟨false,47041866137⟩,⟨false,47109077499⟩⟩, ⟨⟨true,4651644667⟩,⟨true,4642629844⟩⟩,
        ⟨⟨false,472991537⟩,⟨false,474151145⟩⟩, ⟨⟨true,49409979⟩,⟨true,49263728⟩⟩,
        ⟨⟨false,5215241⟩,⟨false,5233675⟩⟩, ⟨⟨true,561522⟩,⟨true,558991⟩⟩,
        ⟨⟨false,60409⟩,⟨false,60991⟩⟩, ⟨⟨true,6834⟩,⟨true,6463⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5847137081340⟩,⟨false,5848662408075⟩⟩,
        ⟨⟨true,503857428268⟩,⟨true,503410505635⟩⟩,
        ⟨⟨false,47279245628⟩,⟨false,47346577705⟩⟩, ⟨⟨true,4676396352⟩,⟨true,4667355317⟩⟩,
        ⟨⟨false,475609261⟩,⟨false,476773077⟩⟩, ⟨⟨true,49691241⟩,⟨true,49544380⟩⟩,
        ⟨⟨false,5245634⟩,⟨false,5264148⟩⟩, ⟨⟨true,564853⟩,⟨true,562313⟩⟩,
        ⟨⟨false,60770⟩,⟨false,61360⟩⟩, ⟨⟨true,6875⟩,⟨true,6505⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6013608461683⟩,⟨false,6015144370600⟩⟩, [
        ⟨⟨false,5989995200993⟩,⟨false,5991546993100⟩⟩,
        ⟨⟨true,503030350858⟩,⟨true,502574491790⟩⟩,
        ⟨⟨false,47058335988⟩,⟨false,47125730270⟩⟩, ⟨⟨true,4651849068⟩,⟨true,4642830886⟩⟩,
        ⟨⟨false,472994119⟩,⟨false,474153823⟩⟩, ⟨⟨true,49410042⟩,⟨true,49263742⟩⟩,
        ⟨⟨false,5215225⟩,⟨false,5233707⟩⟩, ⟨⟨true,561554⟩,⟨true,558975⟩⟩,
        ⟨⟨false,60393⟩,⟨false,61023⟩⟩, ⟨⟨true,6866⟩,⟨true,6447⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6013608461683⟩,⟨false,6015144370600⟩⟩,
        ⟨⟨true,505360129131⟩,⟨true,504904409239⟩⟩,
        ⟨⟨false,47295716788⟩,⟨false,47363231794⟩⟩, ⟨⟨true,4676600770⟩,⟨true,4667556376⟩⟩,
        ⟨⟨false,475611844⟩,⟨false,476775756⟩⟩, ⟨⟨true,49691304⟩,⟨true,49544394⟩⟩,
        ⟨⟨false,5245618⟩,⟨false,5264180⟩⟩, ⟨⟨true,564885⟩,⟨true,562297⟩⟩,
        ⟨⟨false,60754⟩,⟨false,61392⟩⟩, ⟨⟨true,6907⟩,⟨true,6489⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6128081944685⟩,⟨false,6129625088537⟩⟩, [
        ⟨⟨false,6104465542666⟩,⟨false,6106024597900⟩⟩,
        ⟨⟨true,502346614988⟩,⟨true,501884777933⟩⟩,
        ⟨⟨false,47064549958⟩,⟨false,47132024920⟩⟩, ⟨⟨true,4651785320⟩,⟨true,4642765912⟩⟩,
        ⟨⟨false,472994802⟩,⟨false,474154566⟩⟩, ⟨⟨true,49410055⟩,⟨true,49263707⟩⟩,
        ⟨⟨false,5215209⟩,⟨false,5233739⟩⟩, ⟨⟨true,561571⟩,⟨true,558944⟩⟩,
        ⟨⟨false,60377⟩,⟨false,61055⟩⟩, ⟨⟨true,6883⟩,⟨true,6416⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6128081944685⟩,⟨false,6129625088537⟩⟩,
        ⟨⟨true,504676360938⟩,⟨true,504214663342⟩⟩,
        ⟨⟨false,47301931113⟩,⟨false,47369526799⟩⟩, ⟨⟨true,4676537020⟩,⟨true,4667491400⟩⟩,
        ⟨⟨false,475612527⟩,⟨false,476776499⟩⟩, ⟨⟨true,49691317⟩,⟨true,49544359⟩⟩,
        ⟨⟨false,5245602⟩,⟨false,5264212⟩⟩, ⟨⟨true,564902⟩,⟨true,562266⟩⟩,
        ⟨⟨false,60738⟩,⟨false,61424⟩⟩, ⟨⟨true,6924⟩,⟨true,6458⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6206145721658⟩,⟨false,6207697080999⟩⟩, [
        ⟨⟨false,6182511227982⟩,⟨false,6184078577594⟩⟩,
        ⟨⟨true,500704597655⟩,⟨true,500238634075⟩⟩,
        ⟨⟨false,47100567100⟩,⟨false,47168206939⟩⟩, ⟨⟨true,4650965077⟩,⟨true,4641939901⟩⟩,
        ⟨⟨false,473014094⟩,⟨false,474174067⟩⟩, ⟨⟨true,49409611⟩,⟨true,49263212⟩⟩,
        ⟨⟨false,5215199⟩,⟨false,5233777⟩⟩, ⟨⟨true,561587⟩,⟨true,558912⟩⟩,
        ⟨⟨false,60361⟩,⟨false,61087⟩⟩, ⟨⟨true,6899⟩,⟨true,6384⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6206145721658⟩,⟨false,6207697080999⟩⟩,
        ⟨⟨true,503033931459⟩,⟨true,502568108389⟩⟩,
        ⟨⟨false,47337957957⟩,⟨false,47405718516⟩⟩, ⟨⟨true,4675716541⟩,⟨true,4666665153⟩⟩,
        ⟨⟨false,475631825⟩,⟨false,476796004⟩⟩, ⟨⟨true,49690873⟩,⟨true,49543864⟩⟩,
        ⟨⟨false,5245592⟩,⟨false,5264250⟩⟩, ⟨⟨true,564918⟩,⟨true,562234⟩⟩,
        ⟨⟨false,60722⟩,⟨false,61456⟩⟩, ⟨⟨true,6940⟩,⟨true,6426⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6258939495718⟩,⟨false,6260498646882⟩⟩, [
        ⟨⟨false,6235269879971⟩,⟨false,6236845113076⟩⟩,
        ⟨⟨true,498796241478⟩,⟨true,498327392379⟩⟩,
        ⟨⟨false,47170596069⟩,⟨false,47238433638⟩⟩, ⟨⟨true,4648359079⟩,⟨true,4639323109⟩⟩,
        ⟨⟨false,473112357⟩,⟨false,474272917⟩⟩, ⟨⟨true,49405881⟩,⟨true,49259408⟩⟩,
        ⟨⟨false,5215320⟩,⟨false,5233946⟩⟩, ⟨⟨true,561603⟩,⟨true,558880⟩⟩,
        ⟨⟨false,60345⟩,⟨false,61119⟩⟩, ⟨⟨true,6915⟩,⟨true,6352⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6258939495718⟩,⟨false,6260498646882⟩⟩,
        ⟨⟨true,501124268277⟩,⟨true,500655561366⟩⟩,
        ⟨⟨false,47408036225⟩,⟨false,47475994511⟩⟩, ⟨⟨true,4673108659⟩,⟨true,4664046474⟩⟩,
        ⟨⟨false,475730157⟩,⟨false,476894927⟩⟩, ⟨⟨true,49687139⟩,⟨true,49540058⟩⟩,
        ⟨⟨false,5245713⟩,⟨false,5264419⟩⟩, ⟨⟨true,564934⟩,⟨true,562202⟩⟩,
        ⟨⟨false,60706⟩,⟨false,61488⟩⟩, ⟨⟨true,6956⟩,⟨true,6394⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6294347736061⟩,⟨false,6295913623610⟩⟩, [
        ⟨⟨false,6270631004549⟩,⟨false,6272213058628⟩⟩,
        ⟨⟨true,496979771063⟩,⟨true,496508881641⟩⟩,
        ⟨⟨false,47264580563⟩,⟨false,47332614228⟩⟩, ⟨⟨true,4643461298⟩,⟨true,4634410667⟩⟩,
        ⟨⟨false,473369369⟩,⟨false,474530973⟩⟩, ⟨⟨true,49392325⟩,⟨true,49245739⟩⟩,
        ⟨⟨false,5216018⟩,⟨false,5234695⟩⟩, ⟨⟨true,561588⟩,⟨true,558817⟩⟩,
        ⟨⟨false,60329⟩,⟨false,61151⟩⟩, ⟨⟨true,6931⟩,⟨true,6320⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6294347736061⟩,⟨false,6295913623610⟩⟩,
        ⟨⟨true,499305342632⟩,⟨true,498834597344⟩⟩,
        ⟨⟨false,47502149570⟩,⟨false,47570303964⟩⟩, ⟨⟨true,4668204070⟩,⟨true,4659127217⟩⟩,
        ⟨⟨false,475987533⟩,⟨false,477153348⟩⟩, ⟨⟨true,49673563⟩,⟨true,49526367⟩⟩,
        ⟨⟨false,5246412⟩,⟨false,5265168⟩⟩, ⟨⟨true,564919⟩,⟨true,562139⟩⟩,
        ⟨⟨false,60690⟩,⟨false,61520⟩⟩, ⟨⟨true,6972⟩,⟨true,6362⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6317899013271⟩,⟨false,6319470393410⟩⟩, [
        ⟨⟨false,6294129754336⟩,⟨false,6295717370178⟩⟩,
        ⟨⟨true,495414012365⟩,⟨true,494941668115⟩⟩,
        ⟨⟨false,47369358693⟩,⟨false,47437569262⟩⟩, ⟨⟨true,4636419275⟩,⟨true,4627351643⟩⟩,
        ⟨⟨false,473844671⟩,⟨false,475007791⟩⟩, ⟨⟨true,49360130⟩,⟨true,49213374⟩⟩,
        ⟨⟨false,5218186⟩,⟨false,5236922⟩⟩, ⟨⟨true,561461⟩,⟨true,558642⟩⟩,
        ⟨⟨false,60315⟩,⟨false,61185⟩⟩, ⟨⟨true,6947⟩,⟨true,6288⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6317899013271⟩,⟨false,6319470393410⟩⟩,
        ⟨⟨true,497736053720⟩,⟨true,497263855437⟩⟩,
        ⟨⟨false,47607165986⟩,⟨false,47675497324⟩⟩, ⟨⟨true,4661145894⟩,⟨true,4652052028⟩⟩,
        ⟨⟨false,476463935⟩,⟨false,477631272⟩⟩, ⟨⟨true,49641293⟩,⟨true,49493927⟩⟩,
        ⟨⟨false,5248588⟩,⟨false,5267398⟩⟩, ⟨⟨true,564792⟩,⟨true,561964⟩⟩,
        ⟨⟨false,60676⟩,⟨false,61554⟩⟩, ⟨⟨true,6988⟩,⟨true,6330⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6333434078030⟩,⟨false,6335009753593⟩⟩, [
        ⟨⟨false,6309612518440⟩,⟨false,6311204481705⟩⟩,
        ⟨⟨true,494145081074⟩,⟨true,493671683949⟩⟩,
        ⟨⟨false,47473654399⟩,⟨false,47542015982⟩⟩, ⟨⟨true,4627822202⟩,⟨true,4618736926⟩⟩,
        ⟨⟨false,474555358⟩,⟨false,475720378⟩⟩, ⟨⟨true,49301233⟩,⟨true,49154242⟩⟩,
        ⟨⟨false,5223061⟩,⟨false,5241863⟩⟩, ⟨⟨true,561075⟩,⟨true,558207⟩⟩,
        ⟨⟨false,60325⟩,⟨false,61244⟩⟩, ⟨⟨true,6963⟩,⟨true,6256⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6333434078030⟩,⟨false,6335009753593⟩⟩,
        ⟨⟨true,496462811243⟩,⟨true,495989561796⟩⟩,
        ⟨⟨false,47711818086⟩,⟨false,47780300516⟩⟩, ⟨⟨true,4652519269⟩,⟨true,4643407746⟩⟩,
        ⟨⟨false,477177082⟩,⟨false,478346318⟩⟩, ⟨⟨true,49582191⟩,⟨true,49434590⟩⟩,
        ⟨⟨false,5253480⟩,⟨false,5272356⟩⟩, ⟨⟨true,564405⟩,⟨true,561528⟩⟩,
        ⟨⟨false,60686⟩,⟨false,61613⟩⟩, ⟨⟨true,7004⟩,⟨true,6298⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6343596568580⟩,⟨false,6345175497046⟩⟩, [
        ⟨⟨false,6319726823390⟩,⟨false,6321322076058⟩⟩,
        ⟨⟨true,493160490881⟩,⟨true,492686318410⟩⟩,
        ⟨⟨false,47569696446⟩,⟨false,47638182321⟩⟩, ⟨⟨true,4618434454⟩,⟨true,4609332160⟩⟩,
        ⟨⟨false,475474868⟩,⟨false,476642032⟩⟩, ⟨⟨true,49211003⟩,⟨true,49063714⟩⟩,
        ⟨⟨false,5231913⟩,⟨false,5250793⟩⟩, ⟨⟨true,560225⟩,⟨true,557305⟩⟩,
        ⟨⟨false,60387⟩,⟨false,61354⟩⟩, ⟨⟨true,6979⟩,⟨true,6224⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6343596568580⟩,⟨false,6345175497046⟩⟩,
        ⟨⟨true,495473510986⟩,⟨true,494999487441⟩⟩,
        ⟨⟨false,47808321469⟩,⟨false,47876928327⟩⟩, ⟨⟨true,4643086241⟩,⟨true,4633957666⟩⟩,
        ⟨⟨false,478101045⟩,⟨false,479272430⟩⟩, ⟨⟨true,49491522⟩,⟨true,49343622⟩⟩,
        ⟨⟨false,5262375⟩,⟨false,5281329⟩⟩, ⟨⟨true,563551⟩,⟨true,560623⟩⟩,
        ⟨⟨false,60748⟩,⟨false,61724⟩⟩, ⟨⟨true,7020⟩,⟨true,6266⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6350189456967⟩,⟨false,6351770785183⟩⟩, [
        ⟨⟨false,6326277801854⟩,⟨false,6327875478248⟩⟩,
        ⟨⟨true,492421558877⟩,⟨true,491946817934⟩⟩,
        ⟨⟨false,47653174126⟩,⟨false,47721759536⟩⟩, ⟨⟨true,4608989430⟩,⟨true,4599871581⟩⟩,
        ⟨⟨false,476545165⟩,⟨false,477714603⟩⟩, ⟨⟨true,49089549⟩,⟨true,48941909⟩⟩,
        ⟨⟨false,5245698⟩,⟨false,5264666⟩⟩, ⟨⟨true,558676⟩,⟨true,555703⟩⟩,
        ⟨⟨false,60542⟩,⟨false,61558⟩⟩, ⟨⟨true,6983⟩,⟨true,6179⟩⟩,
        ⟨⟨false,447⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6350189456967⟩,⟨false,6351770785183⟩⟩,
        ⟨⟨true,494729836990⟩,⟨true,494255245682⟩⟩,
        ⟨⟨false,47892336510⟩,⟨false,47961043081⟩⟩, ⟨⟨true,4633580227⟩,⟨true,4624436049⟩⟩,
        ⟨⟨false,479178276⟩,⟨false,480351941⟩⟩, ⟨⟨true,49369280⟩,⟨true,49221026⟩⟩,
        ⟨⟨false,5276251⟩,⟨false,5295292⟩⟩, ⟨⟨true,561994⟩,⟨true,559012⟩⟩,
        ⟨⟨false,60904⟩,⟨false,61928⟩⟩, ⟨⟨true,7023⟩,⟨true,6221⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5317408828648⟩,⟨false,5323813569594⟩⟩, [
        ⟨⟨false,5285083951353⟩,⟨false,5291493174905⟩⟩,
        ⟨⟨true,583975544258⟩,⟨true,582826841648⟩⟩,
        ⟨⟨false,64359350092⟩,⟨false,64535677438⟩⟩, ⟨⟨true,7141477949⟩,⟨true,7116433261⟩⟩,
        ⟨⟨false,787925329⟩,⟨false,791321037⟩⟩, ⟨⟨true,87798351⟩,⟨true,87351860⟩⟩,
        ⟨⟨false,9696496⟩,⟨false,9753969⟩⟩, ⟨⟨true,1085012⟩,⟨true,1077701⟩⟩,
        ⟨⟨false,119916⟩,⟨false,120859⟩⟩, ⟨⟨true,13497⟩,⟨true,13341⟩⟩,
        ⟨⟨false,1467⟩,⟨false,1530⟩⟩, ⟨⟨true,193⟩,⟨true,140⟩⟩], [
        ⟨⟨false,5317408828648⟩,⟨false,5323813569594⟩⟩,
        ⟨⟨true,587552129031⟩,⟨true,586401141790⟩⟩,
        ⟨⟨false,64755096632⟩,⟨false,64931988947⟩⟩, ⟨⟨true,7185449693⟩,⟨true,7160307310⟩⟩,
        ⟨⟨false,792795618⟩,⟨false,796206113⟩⟩, ⟨⟨true,88341751⟩,⟨true,87893173⟩⟩,
        ⟨⟨false,9756738⟩,⟨false,9814492⟩⟩, ⟨⟨true,1091762⟩,⟨true,1084415⟩⟩,
        ⟨⟨false,120661⟩,⟨false,121615⟩⟩, ⟨⟨true,13582⟩,⟨true,13425⟩⟩,
        ⟨⟨false,1475⟩,⟨false,1539⟩⟩, ⟨⟨true,194⟩,⟨true,141⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8681203338565⟩,⟨false,8691160285824⟩⟩, [
        ⟨⟨false,8633329982268⟩,⟨false,8643297495603⟩⟩,
        ⟨⟨true,906344455631⟩,⟨true,904588124788⟩⟩,
        ⟨⟨false,95335571786⟩,⟨false,95596400072⟩⟩, ⟨⟨true,10139565605⟩,⟨true,10103822009⟩⟩,
        ⟨⟨false,1076536140⟩,⟨false,1081215868⟩⟩, ⟨⟨true,115877752⟩,⟨true,115282340⟩⟩,
        ⟨⟨false,12404028⟩,⟨false,12478395⟩⟩, ⟨⟨true,1349810⟩,⟨true,1340581⟩⟩,
        ⟨⟨false,145467⟩,⟨false,146652⟩⟩, ⟨⟨true,16035⟩,⟨true,15807⟩⟩,
        ⟨⟨false,1684⟩,⟨false,1800⟩⟩, ⟨⟨true,242⟩,⟨true,138⟩⟩], [
        ⟨⟨false,8681203338565⟩,⟨false,8691160285824⟩⟩,
        ⟨⟨true,911421258938⟩,⟨true,909661952698⟩⟩,
        ⟨⟨false,95876188414⟩,⟨false,96137773802⟩⟩, ⟨⟨true,10197588278⟩,⟨true,10161716061⟩⟩,
        ⟨⟨false,1082765520⟩,⟨false,1087464251⟩⟩, ⟨⟨true,116553644⟩,⟨true,115955622⟩⟩,
        ⟨⟨false,12477103⟩,⟨false,12551815⟩⟩, ⟨⟨true,1357814⟩,⟨true,1348547⟩⟩,
        ⟨⟨false,146334⟩,⟨false,147529⟩⟩, ⟨⟨true,16132⟩,⟨true,15902⟩⟩,
        ⟨⟨false,1693⟩,⟨false,1811⟩⟩, ⟨⟨true,243⟩,⟨true,139⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10790847594860⟩,⟨false,10802719274289⟩⟩, [
        ⟨⟨false,10735891845139⟩,⟨false,10747778927633⟩⟩,
        ⟨⟨true,1078725233116⟩,⟨true,1076653677030⟩⟩,
        ⟨⟨false,109451972187⟩,⟨false,109751896642⟩⟩,
        ⟨⟨true,11304863136⟩,⟨true,11264793916⟩⟩, ⟨⟨false,1172248314⟩,⟨false,1177378024⟩⟩,
        ⟨⟨true,123832119⟩,⟨true,123191623⟩⟩, ⟨⟨false,13059113⟩,⟨false,13137913⟩⟩,
        ⟨⟨true,1404632⟩,⟨true,1394945⟩⟩, ⟨⟨false,149968⟩,⟨false,151241⟩⟩,
        ⟨⟨true,16438⟩,⟨true,16160⟩⟩, ⟨⟨false,1689⟩,⟨false,1857⟩⟩, ⟨⟨true,274⟩,⟨true,122⟩⟩], [
        ⟨⟨false,10790847594860⟩,⟨false,10802719274289⟩⟩,
        ⟨⟨true,1084384674931⟩,⟨true,1082309984673⟩⟩,
        ⟨⟨false,110040609623⟩,⟨false,110341351033⟩⟩,
        ⟨⟨true,11366862985⟩,⟨true,11326656259⟩⟩, ⟨⟨false,1178806376⟩,⟨false,1183956159⟩⟩,
        ⟨⟨true,124535411⟩,⟨true,123892190⟩⟩, ⟨⟨false,13134457⟩,⟨false,13213614⟩⟩,
        ⟨⟨true,1412823⟩,⟨true,1403101⟩⟩, ⟨⟨false,150852⟩,⟨false,152131⟩⟩,
        ⟨⟨true,16538⟩,⟨true,16255⟩⟩, ⟨⟨false,1698⟩,⟨false,1868⟩⟩, ⟨⟨true,275⟩,⟨true,123⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12102562222545⟩,⟨false,12115429857239⟩⟩, [
        ⟨⟨false,12044605395506⟩,⟨false,12057491566072⟩⟩,
        ⟨⟨true,1167212242454⟩,⟨true,1164979837906⟩⟩,
        ⟨⟨false,115435344954⟩,⟨false,115752651213⟩⟩,
        ⟨⟨true,11713295966⟩,⟨true,11671593199⟩⟩, ⟨⟨false,1200003952⟩,⟨false,1205276719⟩⟩,
        ⟨⟨true,125744408⟩,⟨true,125091871⟩⟩, ⟨⟨false,13189629⟩,⟨false,13269444⟩⟩,
        ⟨⟨true,1413727⟩,⟨true,1403924⟩⟩, ⟨⟨false,150564⟩,⟨false,151895⟩⟩,
        ⟨⟨true,16506⟩,⟨true,16178⟩⟩, ⟨⟨false,1673⟩,⟨false,1889⟩⟩, ⟨⟨true,306⟩,⟨true,106⟩⟩], [
        ⟨⟨false,12102562222545⟩,⟨false,12115429857239⟩⟩,
        ⟨⟨true,1173075737344⟩,⟨true,1170840184801⟩⟩,
        ⟨⟨false,116037903940⟩,⟨false,116356043928⟩⟩,
        ⟨⟨true,11776251203⟩,⟨true,11734408676⟩⟩, ⟨⟨false,1206627487⟩,⟨false,1211920559⟩⟩,
        ⟨⟨true,126452237⟩,⟨true,125796949⟩⟩, ⟨⟨false,13265286⟩,⟨false,13345457⟩⟩,
        ⟨⟨true,1421938⟩,⟨true,1412097⟩⟩, ⟨⟨false,151451⟩,⟨false,152785⟩⟩,
        ⟨⟨true,16606⟩,⟨true,16273⟩⟩, ⟨⟨false,1682⟩,⟨false,1900⟩⟩, ⟨⟨true,307⟩,⟨true,107⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12911136383250⟩,⟨false,12924498070110⟩⟩, [
        ⟨⟨false,12852032386502⟩,⟨false,12865414349131⟩⟩,
        ⟨⟨true,1210137512394⟩,⟨true,1207824261047⟩⟩,
        ⟨⟨false,117722622153⟩,⟨false,118047247812⟩⟩,
        ⟨⟨true,11836682349⟩,⟨true,11794420246⟩⟩, ⟨⟨false,1206637139⟩,⟨false,1211949399⟩⟩,
        ⟨⟨true,126107249⟩,⟨true,125452015⟩⟩, ⟨⟨false,13209270⟩,⟨false,13289292⟩⟩,
        ⟨⟨true,1414840⟩,⟨true,1404980⟩⟩, ⟨⟨false,150599⟩,⟨false,151980⟩⟩,
        ⟨⟨true,16538⟩,⟨true,16162⟩⟩, ⟨⟨false,1657⟩,⟨false,1921⟩⟩, ⟨⟨true,338⟩,⟨true,90⟩⟩], [
        ⟨⟨false,12911136383250⟩,⟨false,12924498070110⟩⟩,
        ⟨⟨true,1216062600899⟩,⟨true,1213746211212⟩⟩,
        ⟨⟨false,118328507998⟩,⟨false,118653971518⟩⟩,
        ⟨⟨true,11899818710⟩,⟨true,11857416364⟩⟩, ⟨⟨false,1213270537⟩,⟨false,1218603136⟩⟩,
        ⟨⟨true,126815622⟩,⟨true,126157636⟩⟩, ⟨⟨false,13284955⟩,⟨false,13365332⟩⟩,
        ⟨⟨true,1423052⟩,⟨true,1413154⟩⟩, ⟨⟨false,151487⟩,⟨false,152870⟩⟩,
        ⟨⟨true,16638⟩,⟨true,16257⟩⟩, ⟨⟨false,1666⟩,⟨false,1932⟩⟩, ⟨⟨true,339⟩,⟨true,91⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13405277187122⟩,⟨false,13418867575484⟩⟩, [
        ⟨⟨false,13345800698844⟩,⟨false,13359412189011⟩⟩,
        ⟨⟨true,1229213892474⟩,⟨true,1226860352584⟩⟩,
        ⟨⟨false,118465063080⟩,⟨false,118792536309⟩⟩,
        ⟨⟨true,11866122874⟩,⟨true,11823696151⟩⟩, ⟨⟨false,1207803447⟩,⟨false,1213124459⟩⟩,
        ⟨⟨true,126154618⟩,⟨true,125498908⟩⟩, ⟨⟨false,13211151⟩,⟨false,13291238⟩⟩,
        ⟨⟨true,1414942⟩,⟨true,1405033⟩⟩, ⟨⟨false,150583⟩,⟨false,152012⟩⟩,
        ⟨⟨true,16570⟩,⟨true,16146⟩⟩, ⟨⟨false,1641⟩,⟨false,1953⟩⟩, ⟨⟨true,370⟩,⟨true,74⟩⟩], [
        ⟨⟨false,13405277187122⟩,⟨false,13418867575484⟩⟩,
        ⟨⟨true,1235153662968⟩,⟨true,1232796990681⟩⟩,
        ⟨⟨false,119071534076⟩,⟨false,119399846023⟩⟩,
        ⟨⟨true,11929282853⟩,⟨true,11886715803⟩⟩, ⟨⟨false,1214437799⟩,⟨false,1219779157⟩⟩,
        ⟨⟨true,126863028⟩,⟨true,126204566⟩⟩, ⟨⟨false,13286837⟩,⟨false,13367281⟩⟩,
        ⟨⟨true,1423154⟩,⟨true,1413207⟩⟩, ⟨⟨false,151471⟩,⟨false,152902⟩⟩,
        ⟨⟨true,16670⟩,⟨true,16241⟩⟩, ⟨⟨false,1650⟩,⟨false,1964⟩⟩, ⟨⟨true,371⟩,⟨true,75⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13704663496645⟩,⟨false,13718348104105⟩⟩, [
        ⟨⟨false,13645098064760⟩,⟨false,13658804085706⟩⟩,
        ⟨⟨true,1236405354349⟩,⟨true,1234031662588⟩⟩,
        ⟨⟨false,118642128953⟩,⟨false,118970563118⟩⟩,
        ⟨⟨true,11870649191⟩,⟨true,11828185767⟩⟩, ⟨⟨false,1207919910⟩,⟨false,1213242237⟩⟩,
        ⟨⟨true,126157761⟩,⟨true,125501972⟩⟩, ⟨⟨false,13211210⟩,⟨false,13291347⟩⟩,
        ⟨⟨true,1414974⟩,⟨true,1405017⟩⟩, ⟨⟨false,150567⟩,⟨false,152044⟩⟩,
        ⟨⟨true,16602⟩,⟨true,16130⟩⟩, ⟨⟨false,1625⟩,⟨false,1985⟩⟩, ⟨⟨true,402⟩,⟨true,58⟩⟩], [
        ⟨⟨false,13704663496645⟩,⟨false,13718348104105⟩⟩,
        ⟨⟨true,1242347378487⟩,⟨true,1239970555761⟩⟩,
        ⟨⟨false,119248658456⟩,⟨false,119577931468⟩⟩,
        ⟨⟨true,11933810725⟩,⟨true,11891206969⟩⟩, ⟨⟨false,1214554305⟩,⟨false,1219896979⟩⟩,
        ⟨⟨true,126866173⟩,⟨true,126207630⟩⟩, ⟨⟨false,13286896⟩,⟨false,13367390⟩⟩,
        ⟨⟨true,1423186⟩,⟨true,1413191⟩⟩, ⟨⟨false,151455⟩,⟨false,152934⟩⟩,
        ⟨⟨true,16702⟩,⟨true,16225⟩⟩, ⟨⟨false,1634⟩,⟨false,1996⟩⟩, ⟨⟨true,403⟩,⟨true,59⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13884494064548⟩,⟨false,13898208642406⟩⟩, [
        ⟨⟨false,13824919201232⟩,⟨false,13838655256525⟩⟩,
        ⟨⟨true,1238085617771⟩,⟨true,1235701610188⟩⟩,
        ⟨⟨false,118660817869⟩,⟨false,118989470573⟩⟩,
        ⟨⟨true,11870883400⟩,⟨true,11828415932⟩⟩, ⟨⟨false,1207922886⟩,⟨false,1213245322⟩⟩,
        ⟨⟨true,126157830⟩,⟨true,125501991⟩⟩, ⟨⟨false,13211194⟩,⟨false,13291379⟩⟩,
        ⟨⟨true,1415006⟩,⟨true,1405001⟩⟩, ⟨⟨false,150551⟩,⟨false,152076⟩⟩,
        ⟨⟨true,16634⟩,⟨true,16114⟩⟩, ⟨⟨false,1609⟩,⟨false,2017⟩⟩, ⟨⟨true,434⟩,⟨true,42⟩⟩], [
        ⟨⟨false,13884494064548⟩,⟨false,13898208642406⟩⟩,
        ⟨⟨true,1244027758014⟩,⟨true,1241640619446⟩⟩,
        ⟨⟨false,119267348881⟩,⟨false,119596840448⟩⟩,
        ⟨⟨true,11934044958⟩,⟨true,11891437153⟩⟩, ⟨⟨false,1214557281⟩,⟨false,1219900064⟩⟩,
        ⟨⟨true,126866242⟩,⟨true,126207649⟩⟩, ⟨⟨false,13286880⟩,⟨false,13367422⟩⟩,
        ⟨⟨true,1423218⟩,⟨true,1413175⟩⟩, ⟨⟨false,151439⟩,⟨false,152966⟩⟩,
        ⟨⟨true,16734⟩,⟨true,16209⟩⟩, ⟨⟨false,1618⟩,⟨false,2028⟩⟩, ⟨⟨true,435⟩,⟨true,43⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13991575786737⟩,⟨false,14005307211744⟩⟩, [
        ⟨⟨false,13931998363165⟩,⟨false,13945751291484⟩⟩,
        ⟨⟨true,1237505789734⟩,⟨true,1235115839087⟩⟩,
        ⟨⟨false,118665876155⟩,⟨false,118994601317⟩⟩,
        ⟨⟨true,11870833766⟩,⟨true,11828365256⟩⟩, ⟨⟨false,1207923391⟩,⟨false,1213245885⟩⟩,
        ⟨⟨true,126157845⟩,⟨true,125501958⟩⟩, ⟨⟨false,13211178⟩,⟨false,13291411⟩⟩,
        ⟨⟨true,1415023⟩,⟨true,1404970⟩⟩, ⟨⟨false,150535⟩,⟨false,152108⟩⟩,
        ⟨⟨true,16651⟩,⟨true,16083⟩⟩, ⟨⟨false,1593⟩,⟨false,2049⟩⟩, ⟨⟨true,451⟩,⟨true,11⟩⟩], [
        ⟨⟨false,13991575786737⟩,⟨false,14005307211744⟩⟩,
        ⟨⟨true,1243447904785⟩,⟨true,1241054823388⟩⟩,
        ⟨⟨false,119272407432⟩,⟨false,119601971458⟩⟩,
        ⟨⟨true,11933995322⟩,⟨true,11891386474⟩⟩, ⟨⟨false,1214557786⟩,⟨false,1219900627⟩⟩,
        ⟨⟨true,126866257⟩,⟨true,126207616⟩⟩, ⟨⟨false,13286864⟩,⟨false,13367454⟩⟩,
        ⟨⟨true,1423235⟩,⟨true,1413144⟩⟩, ⟨⟨false,151423⟩,⟨false,152998⟩⟩,
        ⟨⟨true,16751⟩,⟨true,16178⟩⟩, ⟨⟨false,1602⟩,⟨false,2060⟩⟩, ⟨⟨true,452⟩,⟨true,12⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14054785113470⟩,⟨false,14068536485857⟩⟩, [
        ⟨⟨false,13995194083583⟩,⟨false,14008967027159⟩⟩,
        ⟨⟨true,1236225966762⟩,⟨true,1233832061755⟩⟩,
        ⟨⟨false,118692942847⟩,⟨false,119021817351⟩⟩,
        ⟨⟨true,11870238366⟩,⟨true,11827764969⟩⟩, ⟨⟨false,1207936931⟩,⟨false,1213259609⟩⟩,
        ⟨⟨true,126157551⟩,⟨true,125501613⟩⟩, ⟨⟨false,13211165⟩,⟨false,13291446⟩⟩,
        ⟨⟨true,1415039⟩,⟨true,1404938⟩⟩, ⟨⟨false,150519⟩,⟨false,152140⟩⟩,
        ⟨⟨true,16667⟩,⟨true,16051⟩⟩, ⟨⟨false,1577⟩,⟨false,2081⟩⟩, ⟨⟨true,467⟩,⟨false,21⟩⟩], [
        ⟨⟨false,14054785113470⟩,⟨false,14068536485857⟩⟩,
        ⟨⟨true,1242167782461⟩,⟨true,1239770747492⟩⟩,
        ⟨⟨false,119299480944⟩,⟨false,119629194306⟩⟩,
        ⟨⟨true,11933399759⟩,⟨true,11890786023⟩⟩, ⟨⟨false,1214571332⟩,⟨false,1219914355⟩⟩,
        ⟨⟨true,126865963⟩,⟨true,126207271⟩⟩, ⟨⟨false,13286851⟩,⟨false,13367489⟩⟩,
        ⟨⟨true,1423251⟩,⟨true,1413112⟩⟩, ⟨⟨false,151407⟩,⟨false,153030⟩⟩,
        ⟨⟨true,16767⟩,⟨true,16146⟩⟩, ⟨⟨false,1586⟩,⟨false,2092⟩⟩, ⟨⟨true,468⟩,⟨false,20⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14091776139207⟩,⟨false,14105545205691⟩⟩, [
        ⟨⟨false,14032161823690⟩,⟨false,14045952530558⟩⟩,
        ⟨⟨true,1234925857968⟩,⟨true,1232529205005⟩⟩,
        ⟨⟨false,118739341766⟩,⟨false,119068391664⟩⟩,
        ⟨⟨true,11868558391⟩,⟨true,11826076003⟩⟩, ⟨⟨false,1207998585⟩,⟨false,1213321734⟩⟩,
        ⟨⟨true,126155279⟩,⟨true,125499277⟩⟩, ⟨⟨false,13211227⟩,⟨false,13291559⟩⟩,
        ⟨⟨true,1415055⟩,⟨true,1404906⟩⟩, ⟨⟨false,150503⟩,⟨false,152172⟩⟩,
        ⟨⟨true,16683⟩,⟨true,16019⟩⟩, ⟨⟨false,1561⟩,⟨false,2113⟩⟩, ⟨⟨true,483⟩,⟨false,53⟩⟩], [
        ⟨⟨false,14091776139207⟩,⟨false,14105545205691⟩⟩,
        ⟨⟨true,1240866830625⟩,⟨true,1238467048743⟩⟩,
        ⟨⟨false,119345910816⟩,⟨false,119675799577⟩⟩,
        ⟨⟨true,11931718635⟩,⟨true,11889095901⟩⟩, ⟨⟨false,1214633030⟩,⟨false,1219976523⟩⟩,
        ⟨⟨true,126863690⟩,⟨true,126204932⟩⟩, ⟨⟨false,13286913⟩,⟨false,13367603⟩⟩,
        ⟨⟨true,1423267⟩,⟨true,1413080⟩⟩, ⟨⟨false,151391⟩,⟨false,153062⟩⟩,
        ⟨⟨true,16783⟩,⟨true,16114⟩⟩, ⟨⟨false,1570⟩,⟨false,2124⟩⟩, ⟨⟨true,484⟩,⟨false,52⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14113237683797⟩,⟨false,14127020606013⟩⟩, [
        ⟨⟨false,14053596114551⟩,⟨false,14067400730962⟩⟩,
        ⟨⟨true,1233850599423⟩,⟨true,1231451994762⟩⟩,
        ⟨⟨false,118793675599⟩,⟨false,119122894061⟩⟩,
        ⟨⟨true,11865792709⟩,⟨true,11823298330⟩⟩, ⟨⟨false,1208140360⟩,⟨false,1213464331⟩⟩,
        ⟨⟨true,126147983⟩,⟨true,125491883⟩⟩, ⟨⟨false,13211583⟩,⟨false,13291965⟩⟩,
        ⟨⟨true,1415059⟩,⟨true,1404862⟩⟩, ⟨⟨false,150487⟩,⟨false,152204⟩⟩,
        ⟨⟨true,16699⟩,⟨true,15987⟩⟩, ⟨⟨false,1545⟩,⟨false,2145⟩⟩, ⟨⟨true,499⟩,⟨false,85⟩⟩], [
        ⟨⟨false,14113237683797⟩,⟨false,14127020606013⟩⟩,
        ⟨⟨true,1239790184877⟩,⟨true,1237388452194⟩⟩,
        ⟨⟨false,119400315769⟩,⟨false,119730373137⟩⟩,
        ⟨⟨true,11928949281⟩,⟨true,11886314551⟩⟩, ⟨⟨false,1214774997⟩,⟨false,1220119314⟩⟩,
        ⟨⟨true,126856380⟩,⟨true,126197529⟩⟩, ⟨⟨false,13287270⟩,⟨false,13368009⟩⟩,
        ⟨⟨true,1423271⟩,⟨true,1413036⟩⟩, ⟨⟨false,151375⟩,⟨false,153094⟩⟩,
        ⟨⟨true,16799⟩,⟨true,16082⟩⟩, ⟨⟨false,1554⟩,⟨false,2156⟩⟩, ⟨⟨true,500⟩,⟨false,84⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14125582225337⟩,⟨false,14139375237942⟩⟩, [
        ⟨⟨false,14065914244620⟩,⟨false,14079728986691⟩⟩,
        ⟨⟨true,1233046964937⟩,⟨true,1230646945944⟩⟩,
        ⟨⟨false,118846332213⟩,⟨false,119175697975⟩⟩,
        ⟨⟨true,11862327339⟩,⟨true,11819819680⟩⟩, ⟨⟨false,1208369400⟩,⟨false,1213694512⟩⟩,
        ⟨⟨true,126132800⟩,⟨true,125476565⟩⟩, ⟨⟨false,13212571⟩,⟨false,13293011⟩⟩,
        ⟨⟨true,1415015⟩,⟨true,1404769⟩⟩, ⟨⟨false,150471⟩,⟨false,152236⟩⟩,
        ⟨⟨true,16715⟩,⟨true,15955⟩⟩, ⟨⟨false,1529⟩,⟨false,2177⟩⟩, ⟨⟨true,515⟩,⟨false,117⟩⟩], [
        ⟨⟨false,14125582225337⟩,⟨false,14139375237942⟩⟩,
        ⟨⟨true,1238984812192⟩,⟨true,1236581665759⟩⟩,
        ⟨⟨false,119453087277⟩,⟨false,119783292024⟩⟩,
        ⟨⟨true,11925476284⟩,⟨true,11882828262⟩⟩, ⟨⟨false,1215004546⟩,⟨false,1220350007⟩⟩,
        ⟨⟨true,126841164⟩,⟨true,126182176⟩⟩, ⟨⟨false,13288262⟩,⟨false,13369056⟩⟩,
        ⟨⟨true,1423227⟩,⟨true,1412943⟩⟩, ⟨⟨false,151359⟩,⟨false,153126⟩⟩,
        ⟨⟨true,16815⟩,⟨true,16050⟩⟩, ⟨⟨false,1538⟩,⟨false,2188⟩⟩, ⟨⟨true,516⟩,⟨false,116⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14132621669111⟩,⟨false,14146421676850⟩⟩, [
        ⟨⟨false,14072930871361⟩,⟨false,14086752628186⟩⟩,
        ⟨⟨true,1232482883126⟩,⟨true,1230081843970⟩⟩,
        ⟨⟨false,118891811239⟩,⟨false,119221298294⟩⟩,
        ⟨⟨true,11858649957⟩,⟨true,11816129159⟩⟩, ⟨⟨false,1208667608⟩,⟨false,1213994075⟩⟩,
        ⟨⟨true,126108567⟩,⟨true,125452159⟩⟩, ⟨⟨false,13214526⟩,⟨false,13295027⟩⟩,
        ⟨⟨true,1414877⟩,⟨true,1404583⟩⟩, ⟨⟨false,150459⟩,⟨false,152272⟩⟩,
        ⟨⟨true,16731⟩,⟨true,15923⟩⟩, ⟨⟨false,1513⟩,⟨false,2209⟩⟩, ⟨⟨true,531⟩,⟨false,149⟩⟩], [
        ⟨⟨false,14132621669111⟩,⟨false,14146421676850⟩⟩,
        ⟨⟨true,1238418885359⟩,⟨true,1236014718777⟩⟩,
        ⟨⟨false,119498715922⟩,⟨false,119829042107⟩⟩,
        ⟨⟨true,11921786736⟩,⟨true,11879125549⟩⟩, ⟨⟨false,1215303746⟩,⟨false,1220650565⟩⟩,
        ⟨⟨true,126816852⟩,⟨true,126157687⟩⟩, ⟨⟨false,13290222⟩,⟨false,13371077⟩⟩,
        ⟨⟨true,1423089⟩,⟨true,1412757⟩⟩, ⟨⟨false,151347⟩,⟨false,153162⟩⟩,
        ⟨⟨true,16831⟩,⟨true,16018⟩⟩, ⟨⟨false,1522⟩,⟨false,2220⟩⟩, ⟨⟨true,532⟩,⟨false,148⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14136601376214⟩,⟨false,14150406058268⟩⟩, [
        ⟨⟨false,14076892359564⟩,⟨false,14090718799397⟩⟩,
        ⟨⟨true,1232104079352⟩,⟨true,1229702318492⟩⟩,
        ⟨⟨false,118928108201⟩,⟨false,119257691321⟩⟩,
        ⟨⟨true,11855164833⟩,⟨true,11812631989⟩⟩, ⟨⟨false,1209002927⟩,⟨false,1214330847⟩⟩,
        ⟨⟨true,126076258⟩,⟨true,125419642⟩⟩, ⟨⟨false,13217626⟩,⟨false,13298193⟩⟩,
        ⟨⟨true,1414598⟩,⟨true,1404254⟩⟩, ⟨⟨false,150465⟩,⟨false,152326⟩⟩,
        ⟨⟨true,16747⟩,⟨true,15891⟩⟩, ⟨⟨false,1497⟩,⟨false,2241⟩⟩, ⟨⟨true,547⟩,⟨false,181⟩⟩], [
        ⟨⟨false,14136601376214⟩,⟨false,14150406058268⟩⟩,
        ⟨⟨true,1238038332198⟩,⟨true,1235633443428⟩⟩,
        ⟨⟨false,119535181206⟩,⟨false,119865603637⟩⟩,
        ⟨⟨true,11918285385⟩,⟨true,11875612119⟩⟩, ⟨⟨false,1215640633⟩,⟨false,1220988910⟩⟩,
        ⟨⟨true,126784391⟩,⟨true,126125017⟩⟩, ⟨⟨false,13293336⟩,⟨false,13374258⟩⟩,
        ⟨⟨true,1422810⟩,⟨true,1412427⟩⟩, ⟨⟨false,151353⟩,⟨false,153216⟩⟩,
        ⟨⟨true,16847⟩,⟨true,15986⟩⟩, ⟨⟨false,1506⟩,⟨false,2252⟩⟩, ⟨⟨true,548⟩,⟨false,180⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14138831932887⟩,⟨false,14152639648261⟩⟩, [
        ⟨⟨false,14079109194034⟩,⟨false,14092938669189⟩⟩,
        ⟨⟨true,1231858171464⟩,⟨true,1229455911157⟩⟩,
        ⟨⟨false,118955428604⟩,⟨false,119285085659⟩⟩,
        ⟨⟨true,11852124836⟩,⟨true,11809581582⟩⟩, ⟨⟨false,1209341705⟩,⟨false,1214671066⟩⟩,
        ⟨⟨true,126038465⟩,⟨true,125381617⟩⟩, ⟨⟨false,13221828⟩,⟨false,13302469⟩⟩,
        ⟨⟨true,1414148⟩,⟨true,1403753⟩⟩, ⟨⟨false,150494⟩,⟨false,152403⟩⟩,
        ⟨⟨true,16763⟩,⟨true,15859⟩⟩, ⟨⟨false,1481⟩,⟨false,2273⟩⟩, ⟨⟨true,563⟩,⟨false,213⟩⟩], [
        ⟨⟨false,14138831932887⟩,⟨false,14152639648261⟩⟩,
        ⟨⟨true,1237790897376⟩,⟨true,1235385508333⟩⟩,
        ⟨⟨false,119562671783⟩,⟨false,119893168363⟩⟩,
        ⟨⟨true,11915226394⟩,⟨true,11872542680⟩⟩, ⟨⟨false,1215981536⟩,⟨false,1221331258⟩⟩,
        ⟨⟨true,126746359⟩,⟨true,126086752⟩⟩, ⟨⟨false,13297567⟩,⟨false,13378560⟩⟩,
        ⟨⟨true,1422357⟩,⟨true,1411923⟩⟩, ⟨⟨false,151382⟩,⟨false,153293⟩⟩,
        ⟨⟨true,16863⟩,⟨true,15954⟩⟩, ⟨⟨false,1490⟩,⟨false,2284⟩⟩, ⟨⟨true,564⟩,⟨false,212⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,98170681051⟩,⟨false,107987749156⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,98170681051⟩,⟨false,107987749156⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z61B0
