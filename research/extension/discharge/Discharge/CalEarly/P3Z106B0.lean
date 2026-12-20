import Discharge.CalEarly.P3Z106D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z106B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z106D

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

private def midA : Iv := ⟨⟨false,22766459100428⟩,⟨false,22768499183950⟩⟩
private def halfA : Iv := ⟨⟨false,4017628869836⟩,⟨false,4017692342987⟩⟩
private def midB : Iv := ⟨⟨false,30778071599341⟩,⟨false,30779123377677⟩⟩
private def halfB : Iv := ⟨⟨false,3992931850739⟩,⟨false,3993983629075⟩⟩
private def midDiff : Iv := ⟨⟨true,8011612498914⟩,⟨true,8010624193724⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142817279308⟩,⟨true,4142757883864⟩⟩,
    ⟨⟨false,132085129925⟩,⟨false,132086061757⟩⟩, ⟨⟨false,1183383672⟩,⟨false,1183474639⟩⟩,
    ⟨⟨true,13609635⟩,⟨true,13609497⟩⟩, ⟨⟨true,1051327⟩,⟨true,1051233⟩⟩,
    ⟨⟨false,10864⟩,⟨false,10868⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142761169888⟩,⟨false,4142814028966⟩⟩,
    ⟨⟨false,126639847929⟩,⟨false,126675890469⟩⟩, ⟨⟨false,1360444412⟩,⟨false,1361119828⟩⟩,
    ⟨⟨true,10711128⟩,⟨true,10698044⟩⟩, ⟨⟨true,1134583⟩,⟨true,1133272⟩⟩,
    ⟨⟨false,3570⟩,⟨false,3594⟩⟩, ⟨⟨false,1606⟩,⟨false,1615⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1862160948528⟩,⟨false,1862775978537⟩⟩, [
        ⟨⟨false,1850464933270⟩,⟨false,1851086763699⟩⟩,
        ⟨⟨true,207656429261⟩,⟨true,207479487442⟩⟩,
        ⟨⟨false,23295200238⟩,⟨false,23327340544⟩⟩, ⟨⟨true,2624106156⟩,⟨true,2619085910⟩⟩,
        ⟨⟨false,294862247⟩,⟨false,295588865⟩⟩, ⟨⟨true,33341005⟩,⟨true,33240522⟩⟩,
        ⟨⟨false,3752207⟩,⟨false,3765711⟩⟩, ⟨⟨true,425890⟩,⟨true,424087⟩⟩,
        ⟨⟨false,47981⟩,⟨false,48240⟩⟩, ⟨⟨true,5492⟩,⟨true,5416⟩⟩,
        ⟨⟨false,594⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1862160948528⟩,⟨false,1862775978537⟩⟩,
        ⟨⟨true,208971368083⟩,⟨true,208794484048⟩⟩,
        ⟨⟨false,23443246520⟩,⟨false,23475461381⟩⟩, ⟨⟨true,2640813619⟩,⟨true,2635775658⟩⟩,
        ⟨⟨false,296746215⟩,⟨false,297475909⟩⟩, ⟨⟨true,33554416⟩,⟨true,33453461⟩⟩,
        ⟨⟨false,3776307⟩,⟨false,3789878⟩⟩, ⟨⟨true,428630⟩,⟨true,426818⟩⟩,
        ⟨⟨false,48290⟩,⟨false,48551⟩⟩, ⟨⟨true,5527⟩,⟨true,5452⟩⟩,
        ⟨⟨false,595⟩,⟨false,651⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3214821654600⟩,⟨false,3215831897417⟩⟩, [
        ⟨⟨false,3196679561671⟩,⟨false,3197701431168⟩⟩,
        ⟨⟨true,339161581399⟩,⟨true,338867656674⟩⟩,
        ⟨⟨false,36141953125⟩,⟨false,36193321751⟩⟩, ⟨⟨true,3885165523⟩,⟨true,3877481923⟩⟩,
        ⟨⟨false,418348388⟩,⟨false,419414577⟩⟩, ⟨⟨true,45521301⟩,⟨true,45379561⟩⟩,
        ⟨⟨false,4947565⟩,⟨false,4965952⟩⟩, ⟨⟨true,544378⟩,⟨true,541982⟩⟩,
        ⟨⟨false,59611⟩,⟨false,59974⟩⟩, ⟨⟨true,6676⟩,⟨true,6544⟩⟩,
        ⟨⟨false,683⟩,⟨false,787⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3214821654600⟩,⟨false,3215831897417⟩⟩,
        ⟨⟨true,341107865779⟩,⟨true,340814079675⟩⟩,
        ⟨⟨false,36351961621⟩,⟨false,36403436140⟩⟩, ⟨⟨true,3907971123⟩,⟨true,3900262781⟩⟩,
        ⟨⟨false,420832172⟩,⟨false,421902526⟩⟩, ⟨⟨true,45794028⟩,⟨true,45651664⟩⟩,
        ⟨⟨false,4977512⟩,⟨false,4995981⟩⟩, ⟨⟨true,547699⟩,⟨true,545292⟩⟩,
        ⟨⟨false,59978⟩,⟨false,60343⟩⟩, ⟨⟨true,6719⟩,⟨true,6587⟩⟩,
        ⟨⟨false,685⟩,⟨false,791⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4189225139725⟩,⟨false,4190482996322⟩⟩, [
        ⟨⟨false,4167719194300⟩,⟨false,4168991910955⟩⟩,
        ⟨⟨true,419838121756⟩,⟨true,419467186014⟩⟩,
        ⟨⟨false,42849092409⟩,⟨false,42911665130⟩⟩, ⟨⟨true,4446057066⟩,⟨true,4437028561⟩⟩,
        ⟨⟨false,465144649⟩,⟨false,466358504⟩⟩, ⟨⟨true,49459922⟩,⟨true,49302753⟩⟩,
        ⟨⟨false,5277235⟩,⟨false,5297211⟩⟩, ⟨⟨true,572317⟩,⟨true,569737⟩⟩,
        ⟨⟨false,61933⟩,⟨false,62356⟩⟩, ⟨⟨true,6902⟩,⟨true,6719⟩⟩,
        ⟨⟨false,676⟩,⟨false,828⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4189225139725⟩,⟨false,4190482996322⟩⟩,
        ⟨⟨true,422064975762⟩,⟨true,421694242038⟩⟩,
        ⟨⟨false,43082571101⟩,⟨false,43145262083⟩⟩, ⟨⟨true,4470832874⟩,⟨true,4461777079⟩⟩,
        ⟨⟨false,467793790⟩,⟨false,469012146⟩⟩, ⟨⟨true,49746620⟩,⟨true,49588784⟩⟩,
        ⟨⟨false,5308361⟩,⟨false,5328419⟩⟩, ⟨⟨true,575737⟩,⟨true,573145⟩⟩,
        ⟨⟨false,62308⟩,⟨false,62736⟩⟩, ⟨⟨true,6945⟩,⟨true,6762⟩⟩,
        ⟨⟨false,678⟩,⟨false,833⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4885317836441⟩,⟨false,4886726125355⟩⟩, [
        ⟨⟨false,4862179561014⟩,⟨false,4863604747526⟩⟩,
        ⟨⟨true,467347112819⟩,⟨true,466925563022⟩⟩,
        ⟨⟨false,46104676120⟩,⟨false,46173560933⟩⟩, ⟨⟨true,4670856239⟩,⟨true,4661191786⟩⟩,
        ⟨⟨false,480635727⟩,⟨false,481907872⟩⟩, ⟨⟨true,50539332⟩,⟨true,50377071⟩⟩,
        ⟨⟨false,5351982⟩,⟨false,5372418⟩⟩, ⟨⟨true,577593⟩,⟨true,574935⟩⟩,
        ⟨⟨false,62276⟩,⟨false,62750⟩⟩, ⟨⟨true,6951⟩,⟨true,6720⟩⟩,
        ⟨⟨false,660⟩,⟨false,860⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4885317836441⟩,⟨false,4886726125355⟩⟩,
        ⟨⟨true,469686322667⟩,⟨true,469265013663⟩⟩,
        ⟨⟨false,46345922029⟩,⟨false,46414929628⟩⟩, ⟨⟨true,4696171548⟩,⟨true,4686478976⟩⟩,
        ⟨⟨false,483322355⟩,⟨false,484599095⟩⟩, ⟨⟨true,50828657⟩,⟨true,50665719⟩⟩,
        ⟨⟨false,5383292⟩,⟨false,5403808⟩⟩, ⟨⟨true,581026⟩,⟨true,578356⟩⟩,
        ⟨⟨false,62652⟩,⟨false,63130⟩⟩, ⟨⟨true,6994⟩,⟨true,6763⟩⟩,
        ⟨⟨false,662⟩,⟨false,865⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5378461684219⟩,⟨false,5379957825684⟩⟩, [
        ⟨⟨false,5354609545932⟩,⟨false,5356123775257⟩⟩,
        ⟨⟨true,493776651177⟩,⟨true,493321820907⟩⟩,
        ⟨⟨false,47528460461⟩,⟨false,47600733184⟩⟩, ⟨⟨true,4748392935⟩,⟨true,4738455156⟩⟩,
        ⟨⟨false,484853053⟩,⟨false,486145197⟩⟩, ⟨⟨true,50772224⟩,⟨true,50608544⟩⟩,
        ⟨⟨false,5364741⟩,⟨false,5385303⟩⟩, ⟨⟨true,578330⟩,⟨true,575619⟩⟩,
        ⟨⟨false,62291⟩,⟨false,62813⟩⟩, ⟨⟨true,6983⟩,⟨true,6704⟩⟩,
        ⟨⟨false,644⟩,⟨false,892⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5378461684219⟩,⟨false,5379957825684⟩⟩,
        ⟨⟨true,496154580418⟩,⟨true,495700010175⟩⟩,
        ⟨⟨false,47771820878⟩,⟨false,47844217893⟩⟩, ⟨⟨true,4773824538⟩,⟨true,4763858412⟩⟩,
        ⟨⟨false,487546087⟩,⟨false,488842847⟩⟩, ⟨⟨true,51061907⟩,⟨true,50897550⟩⟩,
        ⟨⟨false,5396070⟩,⟨false,5416713⟩⟩, ⟨⟨true,581764⟩,⟨true,579041⟩⟩,
        ⟨⟨false,62667⟩,⟨false,63194⟩⟩, ⟨⟨true,7026⟩,⟨true,6747⟩⟩,
        ⟨⟨false,646⟩,⟨false,897⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5724925954964⟩,⟨false,5726470682331⟩⟩, [
        ⟨⟨false,5700809245612⟩,⟨false,5702372685136⟩⟩,
        ⟨⟨true,507231325425⟩,⟨true,506754540994⟩⟩,
        ⟨⟨false,48055925810⟩,⟨false,48129881699⟩⟩, ⟨⟨true,4769442759⟩,⟨true,4759404133⟩⟩,
        ⟨⟨false,485693989⟩,⟨false,486991631⟩⟩, ⟨⟨true,50806615⟩,⟨true,50642625⟩⟩,
        ⟨⟨false,5366115⟩,⟨false,5386735⟩⟩, ⟨⟨true,578413⟩,⟨true,575652⟩⟩,
        ⟨⟨false,62275⟩,⟨false,62845⟩⟩, ⟨⟨true,7015⟩,⟨true,6688⟩⟩,
        ⟨⟨false,628⟩,⟨false,924⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5724925954964⟩,⟨false,5726470682331⟩⟩,
        ⟨⟨true,509619754952⟩,⟨true,509143237891⟩⟩,
        ⟨⟨false,48299708028⟩,⟨false,48373788640⟩⟩, ⟨⟨true,4794891509⟩,⟨true,4784824488⟩⟩,
        ⟨⟨false,488387722⟩,⟨false,489689985⟩⟩, ⟨⟨true,51096328⟩,⟨true,50931657⟩⟩,
        ⟨⟨false,5397444⟩,⟨false,5418147⟩⟩, ⟨⟨true,581847⟩,⟨true,579075⟩⟩,
        ⟨⟨false,62651⟩,⟨false,63226⟩⟩, ⟨⟨true,7058⟩,⟨true,6731⟩⟩,
        ⟨⟨false,630⟩,⟨false,929⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5966317237187⟩,⟨false,5967886674892⟩⟩, [
        ⟨⟨false,5942128911877⟩,⟨false,5943717331309⟩⟩,
        ⟨⟨true,513020236050⟩,⟨true,512528880707⟩⟩,
        ⟨⟨false,48198504226⟩,⟨false,48273180673⟩⟩, ⟨⟨true,4773090807⟩,⟨true,4763024290⟩⟩,
        ⟨⟨false,485788138⟩,⟨false,487086798⟩⟩, ⟨⟨true,50809167⟩,⟨true,50645105⟩⟩,
        ⟨⟨false,5366158⟩,⟨false,5386827⟩⟩, ⟨⟨true,578445⟩,⟨true,575636⟩⟩,
        ⟨⟨false,62259⟩,⟨false,62877⟩⟩, ⟨⟨true,7047⟩,⟨true,6672⟩⟩,
        ⟨⟨false,612⟩,⟨false,956⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5966317237187⟩,⟨false,5967886674892⟩⟩,
        ⟨⟨true,515410482073⟩,⟨true,514919395823⟩⟩,
        ⟨⟨false,48442333735⟩,⟨false,48517134997⟩⟩, ⟨⟨true,4798540820⟩,⟨true,4788445897⟩⟩,
        ⟨⟨false,488481904⟩,⟨false,489785186⟩⟩, ⟨⟨true,51098881⟩,⟨true,50934138⟩⟩,
        ⟨⟨false,5397487⟩,⟨false,5418239⟩⟩, ⟨⟨true,581879⟩,⟨true,579059⟩⟩,
        ⟨⟨false,62635⟩,⟨false,63258⟩⟩, ⟨⟨true,7090⟩,⟨true,6715⟩⟩,
        ⟨⟨false,614⟩,⟨false,961⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6133104545576⟩,⟨false,6134684748770⟩⟩, [
        ⟨⟨false,6108907864867⟩,⟨false,6110507113752⟩⟩,
        ⟨⟨true,514528935317⟩,⟨true,514027825716⟩⟩,
        ⟨⟨false,48215050150⟩,⟨false,48289927144⟩⟩, ⟨⟨true,4773296644⟩,⟨true,4763226469⟩⟩,
        ⟨⟨false,485790738⟩,⟨false,487089497⟩⟩, ⟨⟨true,50809230⟩,⟨true,50645120⟩⟩,
        ⟨⟨false,5366142⟩,⟨false,5386859⟩⟩, ⟨⟨true,578477⟩,⟨true,575620⟩⟩,
        ⟨⟨false,62243⟩,⟨false,62909⟩⟩, ⟨⟨true,7079⟩,⟨true,6656⟩⟩,
        ⟨⟨false,596⟩,⟨false,988⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6133104545576⟩,⟨false,6134684748770⟩⟩,
        ⟨⟨true,516919283324⟩,⟨true,516418442859⟩⟩,
        ⟨⟨false,48458880979⟩,⟨false,48533882794⟩⟩, ⟨⟨true,4798746676⟩,⟨true,4788648096⟩⟩,
        ⟨⟨false,488484504⟩,⟨false,489787885⟩⟩, ⟨⟨true,51098944⟩,⟨true,50934153⟩⟩,
        ⟨⟨false,5397471⟩,⟨false,5418271⟩⟩, ⟨⟨true,581911⟩,⟨true,579043⟩⟩,
        ⟨⟨false,62619⟩,⟨false,63290⟩⟩, ⟨⟨true,7122⟩,⟨true,6699⟩⟩,
        ⟨⟨false,598⟩,⟨false,993⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6247385691991⟩,⟨false,6248973228827⟩⟩, [
        ⟨⟨false,6223185877031⟩,⟨false,6224792491573⟩⟩,
        ⟨⟨true,513847498110⟩,⟨true,513339777892⟩⟩,
        ⟨⟨false,48221242367⟩,⟨false,48296207593⟩⟩, ⟨⟨true,4773233133⟩,⟨true,4763161628⟩⟩,
        ⟨⟨false,485791418⟩,⟨false,487090237⟩⟩, ⟨⟨true,50809243⟩,⟨true,50645085⟩⟩,
        ⟨⟨false,5366126⟩,⟨false,5386891⟩⟩, ⟨⟨true,578494⟩,⟨true,575589⟩⟩,
        ⟨⟨false,62227⟩,⟨false,62941⟩⟩, ⟨⟨true,7096⟩,⟨true,6625⟩⟩,
        ⟨⟨false,580⟩,⟨false,1020⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6247385691991⟩,⟨false,6248973228827⟩⟩,
        ⟨⟨true,516237813883⟩,⟨true,515730363097⟩⟩,
        ⟨⟨false,48465073551⟩,⟨false,48540163598⟩⟩, ⟨⟨true,4798683161⟩,⟨true,4788583253⟩⟩,
        ⟨⟨false,488485184⟩,⟨false,489788625⟩⟩, ⟨⟨true,51098957⟩,⟨true,50934118⟩⟩,
        ⟨⟨false,5397455⟩,⟨false,5418303⟩⟩, ⟨⟨true,581928⟩,⟨true,579012⟩⟩,
        ⟨⟨false,62603⟩,⟨false,63322⟩⟩, ⟨⟨true,7139⟩,⟨true,6668⟩⟩,
        ⟨⟨false,582⟩,⟨false,1025⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6325038152625⟩,⟨false,6326633953042⟩⟩, [
        ⟨⟨false,6300820331572⟩,⟨false,6302435297351⟩⟩,
        ⟨⟨true,512214146902⟩,⟨true,511701885652⟩⟩,
        ⟨⟨false,48257070911⟩,⟨false,48332218464⟩⟩, ⟨⟨true,4772417110⟩,⟨true,4762339264⟩⟩,
        ⟨⟨false,485810615⟩,⟨false,487109660⟩⟩, ⟨⟨true,50808801⟩,⟨true,50644592⟩⟩,
        ⟨⟨false,5366116⟩,⟨false,5386929⟩⟩, ⟨⟨true,578510⟩,⟨true,575557⟩⟩,
        ⟨⟨false,62211⟩,⟨false,62973⟩⟩, ⟨⟨true,7112⟩,⟨true,6593⟩⟩,
        ⟨⟨false,564⟩,⟨false,1052⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6325038152625⟩,⟨false,6326633953042⟩⟩,
        ⟨⟨true,514604052449⟩,⟨true,514092061777⟩⟩,
        ⟨⟨false,48500911748⟩,⟨false,48576184129⟩⟩, ⟨⟨true,4797866905⟩,⟨true,4787760655⟩⟩,
        ⟨⟨false,488504386⟩,⟨false,489808054⟩⟩, ⟨⟨true,51098515⟩,⟨true,50933625⟩⟩,
        ⟨⟨false,5397445⟩,⟨false,5418341⟩⟩, ⟨⟨true,581944⟩,⟨true,578980⟩⟩,
        ⟨⟨false,62587⟩,⟨false,63354⟩⟩, ⟨⟨true,7155⟩,⟨true,6636⟩⟩,
        ⟨⟨false,566⟩,⟨false,1057⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6377363737009⟩,⟨false,6378967332655⟩⟩, [
        ⟨⟨false,6353111074875⟩,⟨false,6354733937383⟩⟩,
        ⟨⟨true,510322184167⟩,⟨true,509806768954⟩⟩,
        ⟨⟨false,48326518440⟩,⟨false,48401883347⟩⟩, ⟨⟨true,4769831964⟩,⟨true,4759742246⟩⟩,
        ⟨⟨false,485908121⟩,⟨false,487207807⟩⟩, ⟨⟨true,50805098⟩,⟨true,50640814⟩⟩,
        ⟨⟨false,5366237⟩,⟨false,5387098⟩⟩, ⟨⟨true,578526⟩,⟨true,575525⟩⟩,
        ⟨⟨false,62195⟩,⟨false,63005⟩⟩, ⟨⟨true,7128⟩,⟨true,6561⟩⟩,
        ⟨⟨false,548⟩,⟨false,1084⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6377363737009⟩,⟨false,6378967332655⟩⟩,
        ⟨⟨true,512710792778⟩,⟨true,512195650009⟩⟩,
        ⟨⟨false,48570408209⟩,⟨false,48645897942⟩⟩, ⟨⟨true,4795279891⟩,⟨true,4785161766⟩⟩,
        ⟨⟨false,488601966⟩,⟨false,489906272⟩⟩, ⟨⟨true,51094809⟩,⟨true,50929843⟩⟩,
        ⟨⟨false,5397566⟩,⟨false,5418510⟩⟩, ⟨⟨true,581960⟩,⟨true,578948⟩⟩,
        ⟨⟨false,62571⟩,⟨false,63386⟩⟩, ⟨⟨true,7171⟩,⟨true,6604⟩⟩,
        ⟨⟨false,550⟩,⟨false,1089⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6412330158088⟩,⟨false,6413940461893⟩⟩, [
        ⟨⟨false,6388030919950⟩,⟨false,6389660584230⟩⟩,
        ⟨⟨true,508527649363⟩,⟨true,508010022520⟩⟩,
        ⟨⟨false,48419406133⟩,⟨false,48494985017⟩⟩, ⟨⟨true,4764989328⟩,⟨true,4754883549⟩⟩,
        ⟨⟨false,486162345⟩,⟨false,487463176⟩⟩, ⟨⟨true,50791682⟩,⟨true,50627276⟩⟩,
        ⟨⟨false,5366930⟩,⟨false,5387843⟩⟩, ⟨⟨true,578511⟩,⟨true,575462⟩⟩,
        ⟨⟨false,62179⟩,⟨false,63037⟩⟩, ⟨⟨true,7144⟩,⟨true,6529⟩⟩,
        ⟨⟨false,532⟩,⟨false,1116⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6412330158088⟩,⟨false,6413940461893⟩⟩,
        ⟨⟨true,510913829871⟩,⟨true,510396477652⟩⟩,
        ⟨⟨false,48663423388⟩,⟨false,48739127102⟩⟩, ⟨⟨true,4790430517⟩,⟨true,4780296326⟩⟩,
        ⟨⟨false,488856550⟩,⟨false,490162001⟩⟩, ⟨⟨true,51081375⟩,⟨true,50916289⟩⟩,
        ⟨⟨false,5398260⟩,⟨false,5419255⟩⟩, ⟨⟨true,581945⟩,⟨true,578885⟩⟩,
        ⟨⟨false,62555⟩,⟨false,63418⟩⟩, ⟨⟨true,7187⟩,⟨true,6572⟩⟩,
        ⟨⟨false,534⟩,⟨false,1121⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6435502317565⟩,⟨false,6437118067498⟩⟩, [
        ⟨⟨false,6411151338933⟩,⟨false,6412786526017⟩⟩,
        ⟨⟨true,506986353641⟩,⟨true,506467164636⟩⟩,
        ⟨⟨false,48522597243⟩,⟨false,48598367684⟩⟩, ⟨⟨true,4758050591⟩,⟨true,4747926317⟩⟩,
        ⟨⟨false,486630906⟩,⟨false,487933388⟩⟩, ⟨⟨true,50759928⟩,⟨true,50595337⟩⟩,
        ⟨⟨false,5369070⟩,⟨false,5390040⟩⟩, ⟨⟨true,578388⟩,⟨true,575291⟩⟩,
        ⟨⟨false,62165⟩,⟨false,63071⟩⟩, ⟨⟨true,7160⟩,⟨true,6497⟩⟩,
        ⟨⟨false,516⟩,⟨false,1148⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6435502317565⟩,⟨false,6437118067498⟩⟩,
        ⟨⟨true,509369055130⟩,⟨true,508850142842⟩⟩,
        ⟨⟨false,48766849439⟩,⟨false,48842744753⟩⟩, ⟨⟨true,4783475845⟩,⟨true,4773323147⟩⟩,
        ⟨⟨false,489326197⟩,⟨false,490633299⟩⟩, ⟨⟨true,51049545⟩,⟨true,50884280⟩⟩,
        ⟨⟨false,5400404⟩,⟨false,5421460⟩⟩, ⟨⟨true,581822⟩,⟨true,578713⟩⟩,
        ⟨⟨false,62541⟩,⟨false,63452⟩⟩, ⟨⟨true,7203⟩,⟨true,6540⟩⟩,
        ⟨⟨false,518⟩,⟨false,1153⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6450730920505⟩,⟨false,6452350911972⟩⟩, [
        ⟨⟨false,6426328611047⟩,⟨false,6427968097584⟩⟩,
        ⟨⟨true,505741792543⟩,⟨true,505221483928⟩⟩,
        ⟨⟨false,48624944889⟩,⟨false,48700877541⟩⟩, ⟨⟨true,4749609552⟩,⟨true,4739466234⟩⟩,
        ⟨⟨false,487329070⟩,⟨false,488633608⟩⟩, ⟨⟨true,50702037⟩,⟨true,50537196⟩⟩,
        ⟨⟨false,5373862⟩,⟨false,5394901⟩⟩, ⟨⟨true,578010⟩,⟨true,574864⟩⟩,
        ⟨⟨false,62175⟩,⟨false,63129⟩⟩, ⟨⟨true,7176⟩,⟨true,6465⟩⟩,
        ⟨⟨false,500⟩,⟨false,1180⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6450730920505⟩,⟨false,6452350911972⟩⟩,
        ⟨⟨true,508120260507⟩,⟨true,507600230580⟩⟩,
        ⟨⟨false,48869547244⟩,⟨false,48945604849⟩⟩, ⟨⟨true,4775005764⟩,⟨true,4764833993⟩⟩,
        ⟨⟨false,490026779⟩,⟨false,491335938⟩⟩, ⟨⟨true,50991454⟩,⟨true,50825937⟩⟩,
        ⟨⟨false,5405215⟩,⟨false,5426338⟩⟩, ⟨⟨true,581444⟩,⟨true,578284⟩⟩,
        ⟨⟨false,62551⟩,⟨false,63510⟩⟩, ⟨⟨true,7219⟩,⟨true,6508⟩⟩,
        ⟨⟨false,502⟩,⟨false,1185⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6460655950909⟩,⟨false,6462279141540⟩⟩, [
        ⟨⟨false,6436206522205⟩,⟨false,6437849248890⟩⟩,
        ⟨⟨true,504779659799⟩,⟨true,504258536155⟩⟩,
        ⟨⟨false,48718850534⟩,⟨false,48794915586⟩⟩, ⟨⟨true,4740425326⟩,⟨true,4730263769⟩⟩,
        ⟨⟨false,488229166⟩,⟨false,489536008⟩⟩, ⟨⟨true,50613664⟩,⟨true,50448503⟩⟩,
        ⟨⟨false,5382537⟩,⟨false,5403654⟩⟩, ⟨⟨true,577177⟩,⟨true,573981⟩⟩,
        ⟨⟨false,62236⟩,⟨false,63238⟩⟩, ⟨⟨true,7192⟩,⟨true,6433⟩⟩,
        ⟨⟨false,484⟩,⟨false,1212⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6460655950909⟩,⟨false,6462279141540⟩⟩,
        ⟨⟨true,507153519267⟩,⟨true,506632675794⟩⟩,
        ⟨⟨false,48963904538⟩,⟨false,49040094670⟩⟩, ⟨⟨true,4765777184⟩,⟨true,4755587137⟩⟩,
        ⟨⟨false,490931243⟩,⟨false,492242710⟩⟩, ⟨⟨true,50902650⟩,⟨true,50736813⟩⟩,
        ⟨⟨false,5413932⟩,⟨false,5435136⟩⟩, ⟨⟨true,580608⟩,⟨true,577394⟩⟩,
        ⟨⟨false,62612⟩,⟨false,63619⟩⟩, ⟨⟨true,7235⟩,⟨true,6476⟩⟩,
        ⟨⟨false,486⟩,⟨false,1217⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6467070732224⟩,⟨false,6468696273576⟩⟩, [
        ⟨⟨false,6442580472165⟩,⟨false,6444225576865⟩⟩,
        ⟨⟨true,504060257589⟩,⟨true,503538542991⟩⟩,
        ⟨⟨false,48800171558⟩,⟨false,48876341728⟩⟩, ⟨⟨true,4731218698⟩,⟨true,4721040596⟩⟩,
        ⟨⟨false,489273086⟩,⟨false,490582353⟩⟩, ⟨⟨true,50495130⟩,⟨true,50329599⟩⟩,
        ⟨⟨false,5395997⟩,⟨false,5417206⟩⟩, ⟨⟨true,575665⟩,⟨true,572415⟩⟩,
        ⟨⟨false,62386⟩,⟨false,63438⟩⟩, ⟨⟨true,7196⟩,⟨true,6389⟩⟩,
        ⟨⟨false,468⟩,⟨false,1244⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6467070732224⟩,⟨false,6468696273576⟩⟩,
        ⟨⟨true,506429494280⟩,⟨true,505908060767⟩⟩,
        ⟨⟨false,49045749733⟩,⟨false,49122045157⟩⟩, ⟨⟨true,4756511027⟩,⟨true,4746304389⟩⟩,
        ⟨⟨false,491981936⟩,⟨false,493295835⟩⟩, ⟨⟨true,50783343⟩,⟨true,50617135⟩⟩,
        ⟨⟨false,5427481⟩,⟨false,5448777⟩⟩, ⟨⟨true,579086⟩,⟨true,575819⟩⟩,
        ⟨⟨false,62766⟩,⟨false,63821⟩⟩, ⟨⟨true,7239⟩,⟨true,6432⟩⟩,
        ⟨⟨false,470⟩,⟨false,1249⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4970539923547⟩,⟨false,4976524597767⟩⟩, [
        ⟨⟨false,4941799858616⟩,⟨false,4947789800240⟩⟩,
        ⟨⟨true,532498441032⟩,⟨true,531440208415⟩⟩,
        ⟨⟨false,57228075329⟩,⟨false,57387227565⟩⟩, ⟨⟨true,6192930557⟩,⟨true,6170829647⟩⟩,
        ⟨⟨false,666271164⟩,⟨false,669198024⟩⟩, ⟨⟨true,72407445⟩,⟨true,72031759⟩⟩,
        ⟨⟨false,7797465⟩,⟨false,7844670⟩⟩, ⟨⟨true,850993⟩,⟨true,845131⟩⟩,
        ⟨⟨false,91699⟩,⟨false,92448⟩⟩, ⟨⟨true,10072⟩,⟨true,9944⟩⟩,
        ⟨⟨false,1056⟩,⟨false,1117⟩⟩, ⟨⟨true,145⟩,⟨true,93⟩⟩], [
        ⟨⟨false,4970539923547⟩,⟨false,4976524597767⟩⟩,
        ⟨⟨true,535599375613⟩,⟨true,534539235553⟩⟩,
        ⟨⟨false,57562683148⟩,⟨false,57722312143⟩⟩, ⟨⟨true,6229187086⟩,⟨true,6207004971⟩⟩,
        ⟨⟨false,670187198⟩,⟨false,673126102⟩⟩, ⟨⟨true,72833561⟩,⟨true,72456208⟩⟩,
        ⟨⟨false,7843528⟩,⟨false,7890950⟩⟩, ⟨⟨true,856026⟩,⟨true,850138⟩⟩,
        ⟨⟨false,92242⟩,⟨false,92994⟩⟩, ⟨⟨true,10134⟩,⟨true,10003⟩⟩,
        ⟨⟨false,1065⟩,⟨false,1125⟩⟩, ⟨⟨true,146⟩,⟨true,93⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8139067930511⟩,⟨false,8148395894183⟩⟩, [
        ⟨⟨false,8096400698533⟩,⟨false,8105740063470⟩⟩,
        ⟨⟨true,828659289522⟩,⟨true,827036389357⟩⟩,
        ⟨⟨false,84976147659⟩,⟨false,85212232582⟩⟩, ⟨⟨true,8811828817⟩,⟨true,8780206925⟩⟩,
        ⟨⟨false,912081403⟩,⟨false,916124030⟩⟩, ⟨⟨true,95729552⟩,⟨true,95227564⟩⟩,
        ⟨⟨false,9990012⟩,⟨false,10051205⟩⟩, ⟨⟨true,1060118⟩,⟨true,1052705⟩⟩,
        ⟨⟨false,111368⟩,⟨false,112315⟩⟩, ⟨⟨true,11983⟩,⟨true,11789⟩⟩,
        ⟨⟨false,1208⟩,⟨false,1322⟩⟩, ⟨⟨true,187⟩,⟨true,84⟩⟩], [
        ⟨⟨false,8139067930511⟩,⟨false,8148395894183⟩⟩,
        ⟨⟨true,833070487195⟩,⟨true,831445110833⟩⟩,
        ⟨⟨false,85434133050⟩,⟨false,85670857909⟩⟩, ⟨⟨true,8859753828⟩,⟨true,8828024827⟩⟩,
        ⟨⟨false,917097948⟩,⟨false,921156079⟩⟩, ⟨⟨true,96260293⟩,⟨true,95756210⟩⟩,
        ⟨⟨false,10045962⟩,⟨false,10107412⟩⟩, ⟨⟨true,1066095⟩,⟨true,1058651⟩⟩,
        ⟨⟨false,112000⟩,⟨false,112951⟩⟩, ⟨⟨true,12055⟩,⟨true,11858⟩⟩,
        ⟨⟨false,1218⟩,⟨false,1332⟩⟩, ⟨⟨true,188⟩,⟨true,84⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10142309349372⟩,⟨false,10153452947988⟩⟩, [
        ⟨⟨false,10093248607798⟩,⟨false,10104408328126⟩⟩,
        ⟨⟨true,988277662036⟩,⟨true,986359051728⟩⟩,
        ⟨⟨false,97719888739⟩,⟨false,97991897671⟩⟩, ⟨⟨true,9837559888⟩,⟨true,9802054378⟩⟩,
        ⟨⟨false,994215791⟩,⟨false,998652782⟩⟩, ⟨⟨true,102385553⟩,⟨true,101845013⟩⟩,
        ⟨⟨false,10524388⟩,⟨false,10589283⟩⟩, ⟨⟨true,1103728⟩,⟨true,1095941⟩⟩,
        ⟨⟨false,114854⟩,⟨false,115878⟩⟩, ⟨⟨true,12296⟩,⟨true,12049⟩⟩,
        ⟨⟨false,1206⟩,⟨false,1369⟩⟩, ⟨⟨true,219⟩,⟨true,68⟩⟩], [
        ⟨⟨false,10142309349372⟩,⟨false,10153452947988⟩⟩,
        ⟨⟨true,993201646234⟩,⟨true,991280435358⟩⟩,
        ⟨⟨false,98219081340⟩,⟨false,98491781372⟩⟩, ⟨⟨true,9888812433⟩,⟨true,9853192315⟩⟩,
        ⟨⟨false,999500444⟩,⟨false,1003953829⟩⟩, ⟨⟨true,102938086⟩,⟨true,102395358⟩⟩,
        ⟨⟨false,10582101⟩,⟨false,10647257⟩⟩, ⟨⟨true,1109850⟩,⟨true,1102030⟩⟩,
        ⟨⟨false,115496⟩,⟨false,116526⟩⟩, ⟨⟨true,12368⟩,⟨true,12119⟩⟩,
        ⟨⟨false,1216⟩,⟨false,1380⟩⟩, ⟨⟨true,220⟩,⟨true,68⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11398428358468⟩,⟨false,11410523603285⟩⟩, [
        ⟨⟨false,11346636296060⟩,⟨false,11358750689821⟩⟩,
        ⟨⟨true,1070892396768⟩,⟨true,1068821342974⟩⟩,
        ⟨⟨false,103165421059⟩,⟨false,103453558605⟩⟩,
        ⟨⟨true,10199955998⟩,⟨true,10162970179⟩⟩, ⟨⟨false,1018221344⟩,⟨false,1022784825⟩⟩,
        ⟨⟨true,103998108⟩,⟨true,103447186⟩⟩, ⟨⟨false,10631662⟩,⟨false,10697412⟩⟩,
        ⟨⟨true,1111020⟩,⟨true,1103126⟩⟩, ⟨⟨false,115315⟩,⟨false,116393⟩⟩,
        ⟨⟨true,12354⟩,⟨true,12057⟩⟩, ⟨⟨false,1190⟩,⟨false,1401⟩⟩, ⟨⟨true,251⟩,⟨true,52⟩⟩], [
        ⟨⟨false,11398428358468⟩,⟨false,11410523603285⟩⟩,
        ⟨⟨true,1075997412654⟩,⟨true,1073923752387⟩⟩,
        ⟨⟨false,103676654280⟩,⟨false,103965497363⟩⟩,
        ⟨⟨true,10252014090⟩,⟨true,10214911737⟩⟩, ⟨⟨false,1023559811⟩,⟨false,1028139880⟩⟩,
        ⟨⟨true,104554276⟩,⟨true,104001144⟩⟩, ⟨⟨false,10689620⟩,⟨false,10755634⟩⟩,
        ⟨⟨true,1117158⟩,⟨true,1109235⟩⟩, ⟨⟨false,115958⟩,⟨false,117043⟩⟩,
        ⟨⟨true,12426⟩,⟨true,12127⟩⟩, ⟨⟨false,1200⟩,⟨false,1412⟩⟩, ⟨⟨true,252⟩,⟨true,52⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12179606423256⟩,⟨false,12192177354453⟩⟩, [
        ⟨⟨false,12126761445728⟩,⟨false,12139353205234⟩⟩,
        ⟨⟨true,1111315538025⟩,⟨true,1109167009183⟩⟩,
        ⟨⟨false,105264691591⟩,⟨false,105559690693⟩⟩,
        ⟨⟨true,10310342098⟩,⟨true,10272844556⟩⟩, ⟨⟨false,1024004750⟩,⟨false,1028603460⟩⟩,
        ⟨⟨true,104306512⟩,⟨true,103753240⟩⟩, ⟨⟨false,10647928⟩,⟨false,10713858⟩⟩,
        ⟨⟨true,1111923⟩,⟨true,1103973⟩⟩, ⟨⟨false,115337⟩,⟨false,116464⟩⟩,
        ⟨⟨true,12386⟩,⟨true,12041⟩⟩, ⟨⟨false,1174⟩,⟨false,1433⟩⟩, ⟨⟨true,283⟩,⟨true,36⟩⟩], [
        ⟨⟨false,12179606423256⟩,⟨false,12192177354453⟩⟩,
        ⟨⟨true,1116475651845⟩,⟨true,1114324527513⟩⟩,
        ⟨⟨false,105778825569⟩,⟨false,106074533785⟩⟩,
        ⟨⟨true,10362554123⟩,⟨true,10324939627⟩⟩, ⟨⟨false,1029351382⟩,⟨false,1033966717⟩⟩,
        ⟨⟨true,104863120⟩,⟨true,104307635⟩⟩, ⟨⟨false,10705909⟩,⟨false,10772104⟩⟩,
        ⟨⟨true,1118063⟩,⟨true,1110083⟩⟩, ⟨⟨false,115980⟩,⟨false,117114⟩⟩,
        ⟨⟨true,12458⟩,⟨true,12111⟩⟩, ⟨⟨false,1184⟩,⟨false,1444⟩⟩, ⟨⟨true,284⟩,⟨true,36⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12661433327115⟩,⟨false,12674226056557⟩⟩, [
        ⟨⟨false,12608243490258⟩,⟨false,12621057847975⟩⟩,
        ⟨⟨true,1129440765872⟩,⟨true,1127253167115⟩⟩,
        ⟨⟨false,105952004568⟩,⟨false,106249701240⟩⟩,
        ⟨⟨true,10336902425⟩,⟨true,10299252830⟩⟩, ⟨⟨false,1025029912⟩,⟨false,1029636501⟩⟩,
        ⟨⟨true,104347096⟩,⟨true,103793405⟩⟩, ⟨⟨false,10649492⟩,⟨false,10715487⟩⟩,
        ⟨⟨true,1112011⟩,⟨true,1104012⟩⟩, ⟨⟨false,115321⟩,⟨false,116496⟩⟩,
        ⟨⟨true,12418⟩,⟨true,12025⟩⟩, ⟨⟨false,1158⟩,⟨false,1465⟩⟩, ⟨⟨true,315⟩,⟨true,20⟩⟩], [
        ⟨⟨false,12661433327115⟩,⟨false,12674226056557⟩⟩,
        ⟨⟨true,1134614123802⟩,⟨true,1132423935654⟩⟩,
        ⟨⟨false,106466652921⟩,⟨false,106765059456⟩⟩,
        ⟨⟨true,10389134679⟩,⟨true,10351368062⟩⟩, ⟨⟨false,1030377340⟩,⟨false,1035000559⟩⟩,
        ⟨⟨true,104903732⟩,⟨true,104347831⟩⟩, ⟨⟨false,10707477⟩,⟨false,10773734⟩⟩,
        ⟨⟨true,1118151⟩,⟨true,1110122⟩⟩, ⟨⟨false,115964⟩,⟨false,117146⟩⟩,
        ⟨⟨true,12490⟩,⟨true,12095⟩⟩, ⟨⟨false,1168⟩,⟨false,1476⟩⟩, ⟨⟨true,316⟩,⟨true,20⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12956183321556⟩,⟨false,12969067950258⟩⟩, [
        ⟨⟨false,12902910433327⟩,⟨false,12915816994084⟩⟩,
        ⟨⟨true,1136335615987⟩,⟨true,1134128228610⟩⟩,
        ⟨⟨false,106117317870⟩,⟨false,106415934194⟩⟩,
        ⟨⟨true,10341019062⟩,⟨true,10303335274⟩⟩, ⟨⟨false,1025133061⟩,⟨false,1029740848⟩⟩,
        ⟨⟨true,104349814⟩,⟨true,103796043⟩⟩, ⟨⟨false,10649537⟩,⟨false,10715581⟩⟩,
        ⟨⟨true,1112043⟩,⟨true,1103996⟩⟩, ⟨⟨false,115305⟩,⟨false,116528⟩⟩,
        ⟨⟨true,12450⟩,⟨true,12009⟩⟩, ⟨⟨false,1142⟩,⟨false,1497⟩⟩, ⟨⟨true,347⟩,⟨true,4⟩⟩], [
        ⟨⟨false,12956183321556⟩,⟨false,12969067950258⟩⟩,
        ⟨⟨true,1141511023278⟩,⟨true,1139301047973⟩⟩,
        ⟨⟨false,106632018048⟩,⟨false,106931344349⟩⟩,
        ⟨⟨true,10393252659⟩,⟨true,10355451840⟩⟩, ⟨⟨false,1030480525⟩,⟨false,1035104938⟩⟩,
        ⟨⟨true,104906452⟩,⟨true,104350470⟩⟩, ⟨⟨false,10707522⟩,⟨false,10773828⟩⟩,
        ⟨⟨true,1118183⟩,⟨true,1110106⟩⟩, ⟨⟨false,115948⟩,⟨false,117178⟩⟩,
        ⟨⟨true,12522⟩,⟨true,12079⟩⟩, ⟨⟨false,1152⟩,⟨false,1508⟩⟩, ⟨⟨true,348⟩,⟨true,4⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13135012473602⟩,⟨false,13147926307474⟩⟩, [
        ⟨⟨false,13081730719282⟩,⟨false,13094666548144⟩⟩,
        ⟨⟨true,1137959125819⟩,⟨true,1135741479361⟩⟩,
        ⟨⟨false,106134881131⟩,⟨false,106433708147⟩⟩,
        ⟨⟨true,10341233362⟩,⟨true,10303545779⟩⟩, ⟨⟨false,1025135710⟩,⟨false,1029743598⟩⟩,
        ⟨⟨true,104349877⟩,⟨true,103796057⟩⟩, ⟨⟨false,10649521⟩,⟨false,10715613⟩⟩,
        ⟨⟨true,1112075⟩,⟨true,1103980⟩⟩, ⟨⟨false,115289⟩,⟨false,116560⟩⟩,
        ⟨⟨true,12482⟩,⟨true,11993⟩⟩, ⟨⟨false,1126⟩,⟨false,1529⟩⟩, ⟨⟨true,379⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13135012473602⟩,⟨false,13147926307474⟩⟩,
        ⟨⟨true,1143134639313⟩,⟨true,1140914404926⟩⟩,
        ⟨⟨false,106649582655⟩,⟨false,106949119657⟩⟩,
        ⟨⟨true,10393466978⟩,⟨true,10355662365⟩⟩, ⟨⟨false,1030483174⟩,⟨false,1035107689⟩⟩,
        ⟨⟨true,104906515⟩,⟨true,104350484⟩⟩, ⟨⟨false,10707506⟩,⟨false,10773860⟩⟩,
        ⟨⟨true,1118215⟩,⟨true,1110090⟩⟩, ⟨⟨false,115932⟩,⟨false,117210⟩⟩,
        ⟨⟨true,12554⟩,⟨true,12063⟩⟩, ⟨⟨false,1136⟩,⟨false,1540⟩⟩, ⟨⟨true,380⟩,⟨false,12⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13242612994561⟩,⟨false,13255543400677⟩⟩, [
        ⟨⟨false,13189328774069⟩,⟨false,13202281200950⟩⟩,
        ⟨⟨true,1137387483825⟩,⟨true,1135163855037⟩⟩,
        ⟨⟨false,106139751870⟩,⟨false,106438650351⟩⟩,
        ⟨⟨true,10341186666⟩,⟨true,10303498075⟩⟩, ⟨⟨false,1025136173⟩,⟨false,1029744119⟩⟩,
        ⟨⟨true,104349892⟩,⟨true,103796024⟩⟩, ⟨⟨false,10649505⟩,⟨false,10715645⟩⟩,
        ⟨⟨true,1112092⟩,⟨true,1103949⟩⟩, ⟨⟨false,115273⟩,⟨false,116592⟩⟩,
        ⟨⟨true,12499⟩,⟨true,11962⟩⟩, ⟨⟨false,1110⟩,⟨false,1561⟩⟩, ⟨⟨true,396⟩,⟨false,43⟩⟩], [
        ⟨⟨false,13242612994561⟩,⟨false,13255543400677⟩⟩,
        ⟨⟨true,1142562973615⟩,⟨true,1140336757110⟩⟩,
        ⟨⟨false,106654453637⟩,⟨false,106954062107⟩⟩,
        ⟨⟨true,10393420279⟩,⟨true,10355614659⟩⟩, ⟨⟨false,1030483637⟩,⟨false,1035108211⟩⟩,
        ⟨⟨true,104906530⟩,⟨true,104350451⟩⟩, ⟨⟨false,10707490⟩,⟨false,10773892⟩⟩,
        ⟨⟨true,1118232⟩,⟨true,1110059⟩⟩, ⟨⟨false,115916⟩,⟨false,117242⟩⟩,
        ⟨⟨true,12571⟩,⟨true,12032⟩⟩, ⟨⟨false,1120⟩,⟨false,1572⟩⟩, ⟨⟨true,397⟩,⟨false,43⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13306819025942⟩,⟨false,13319769477950⟩⟩, [
        ⟨⟨false,13253521621986⟩,⟨false,13266494162468⟩⟩,
        ⟨⟨true,1136117818875⟩,⟨true,1133890167777⟩⟩,
        ⟨⟨false,106165973635⟩,⟨false,106465020755⟩⟩,
        ⟨⟨true,10340623466⟩,⟨true,10302930119⟩⟩, ⟨⟨false,1025148675⟩,⟨false,1029756800⟩⟩,
        ⟨⟨true,104349628⟩,⟨true,103795710⟩⟩, ⟨⟨false,10649491⟩,⟨false,10715679⟩⟩,
        ⟨⟨true,1112108⟩,⟨true,1103917⟩⟩, ⟨⟨false,115257⟩,⟨false,116624⟩⟩,
        ⟨⟨true,12515⟩,⟨true,11930⟩⟩, ⟨⟨false,1094⟩,⟨false,1593⟩⟩, ⟨⟨true,412⟩,⟨false,75⟩⟩], [
        ⟨⟨false,13306819025942⟩,⟨false,13319769477950⟩⟩,
        ⟨⟨true,1141293025457⟩,⟨true,1139062787411⟩⟩,
        ⟨⟨false,106680681699⟩,⟨false,106980438806⟩⟩,
        ⟨⟨true,10392856936⟩,⟨true,10355046556⟩⟩, ⟨⟨false,1030496143⟩,⟨false,1035120895⟩⟩,
        ⟨⟨true,104906266⟩,⟨true,104350137⟩⟩, ⟨⟨false,10707476⟩,⟨false,10773926⟩⟩,
        ⟨⟨true,1118248⟩,⟨true,1110027⟩⟩, ⟨⟨false,115900⟩,⟨false,117274⟩⟩,
        ⟨⟨true,12587⟩,⟨true,12000⟩⟩, ⟨⟨false,1104⟩,⟨false,1604⟩⟩, ⟨⟨true,413⟩,⟨false,75⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13344816793865⟩,⟨false,13357785287936⟩⟩, [
        ⟨⟨false,13291496606420⟩,⟨false,13304487258861⟩⟩,
        ⟨⟨true,1134814442668⟩,⟨true,1132583970132⟩⟩,
        ⟨⟨false,106211368322⟩,⟨false,106510591452⟩⟩,
        ⟨⟨true,10339019504⟩,⟨true,10301317338⟩⟩, ⟨⟨false,1025206116⟩,⟨false,1029814693⟩⟩,
        ⟨⟨true,104347567⟩,⟨true,103793583⟩⟩, ⟨⟨false,10649544⟩,⟨false,10715781⟩⟩,
        ⟨⟨true,1112124⟩,⟨true,1103885⟩⟩, ⟨⟨false,115241⟩,⟨false,116656⟩⟩,
        ⟨⟨true,12531⟩,⟨true,11898⟩⟩, ⟨⟨false,1078⟩,⟨false,1625⟩⟩, ⟨⟨true,428⟩,⟨false,107⟩⟩], [
        ⟨⟨false,13344816793865⟩,⟨false,13357785287936⟩⟩,
        ⟨⟨true,1139988844284⟩,⟨true,1137755785839⟩⟩,
        ⟨⟨false,106726105227⟩,⟨false,107026038350⟩⟩,
        ⟨⟨true,10391251926⟩,⟨true,10353432727⟩⟩, ⟨⟨false,1030553623⟩,⟨false,1035178827⟩⟩,
        ⟨⟨true,104904202⟩,⟨true,104348008⟩⟩, ⟨⟨false,10707529⟩,⟨false,10774028⟩⟩,
        ⟨⟨true,1118264⟩,⟨true,1109995⟩⟩, ⟨⟨false,115884⟩,⟨false,117306⟩⟩,
        ⟨⟨true,12603⟩,⟨true,11968⟩⟩, ⟨⟨false,1088⟩,⟨false,1636⟩⟩, ⟨⟨true,429⟩,⟨false,107⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13367119684281⟩,⟨false,13380102493233⟩⟩, [
        ⟨⟨false,13313772537209⟩,⟨false,13326777559751⟩⟩,
        ⟨⟨true,1133724228343⟩,⟨true,1131491734307⟩⟩,
        ⟨⟨false,106265113534⟩,⟨false,106564507414⟩⟩,
        ⟨⟨true,10336350573⟩,⟨true,10298636540⟩⟩, ⟨⟨false,1025339587⟩,⟨false,1029948964⟩⟩,
        ⟨⟨true,104340869⟩,⟨true,103786790⟩⟩, ⟨⟨false,10649860⟩,⟨false,10716147⟩⟩,
        ⟨⟨true,1112132⟩,⟨true,1103845⟩⟩, ⟨⟨false,115225⟩,⟨false,116688⟩⟩,
        ⟨⟨true,12547⟩,⟨true,11866⟩⟩, ⟨⟨false,1062⟩,⟨false,1657⟩⟩, ⟨⟨true,444⟩,⟨false,139⟩⟩], [
        ⟨⟨false,13367119684281⟩,⟨false,13380102493233⟩⟩,
        ⟨⟨true,1138897291232⟩,⟨true,1136662212193⟩⟩,
        ⟨⟨false,106779917400⟩,⟨false,107080021309⟩⟩,
        ⟨⟨true,10388579620⟩,⟨true,10350748549⟩⟩, ⟨⟨false,1030687267⟩,⟨false,1035313269⟩⟩,
        ⟨⟨true,104897494⟩,⟨true,104341206⟩⟩, ⟨⟨false,10707845⟩,⟨false,10774394⟩⟩,
        ⟨⟨true,1118272⟩,⟨true,1109955⟩⟩, ⟨⟨false,115868⟩,⟨false,117338⟩⟩,
        ⟨⟨true,12619⟩,⟨true,11936⟩⟩, ⟨⟨false,1072⟩,⟨false,1668⟩⟩, ⟨⟨true,445⟩,⟨false,139⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13380102982103⟩,⟨false,13393096350068⟩⟩, [
        ⟨⟨false,13326729403386⟩,⟨false,13339745021867⟩⟩,
        ⟨⟨true,1132899708933⟩,⟨true,1130665740346⟩⟩,
        ⟨⟨false,106317809903⟩,⟨false,106617354456⟩⟩,
        ⟨⟨true,10332967891⟩,⟨true,10295240577⟩⟩, ⟨⟨false,1025557663⟩,⟨false,1030168151⟩⟩,
        ⟨⟨true,104326771⟩,⟨true,103772559⟩⟩, ⟨⟨false,10650756⟩,⟨false,10717096⟩⟩,
        ⟨⟨true,1112095⟩,⟨true,1103760⟩⟩, ⟨⟨false,115209⟩,⟨false,116720⟩⟩,
        ⟨⟨true,12563⟩,⟨true,11834⟩⟩, ⟨⟨false,1046⟩,⟨false,1689⟩⟩, ⟨⟨true,460⟩,⟨false,171⟩⟩], [
        ⟨⟨false,13380102982103⟩,⟨false,13393096350068⟩⟩,
        ⟨⟨true,1138071075081⟩,⟨true,1135834522111⟩⟩,
        ⟨⟨false,106832723160⟩,⟨false,107132977823⟩⟩,
        ⟨⟨true,10385189855⟩,⟨true,10347345490⟩⟩, ⟨⟨false,1030905803⟩,⟨false,1035532918⟩⟩,
        ⟨⟨true,104883366⟩,⟨true,104326946⟩⟩, ⟨⟨false,10708742⟩,⟨false,10775344⟩⟩,
        ⟨⟨true,1118235⟩,⟨true,1109870⟩⟩, ⟨⟨false,115852⟩,⟨false,117370⟩⟩,
        ⟨⟨true,12635⟩,⟨true,11904⟩⟩, ⟨⟨false,1056⟩,⟨false,1700⟩⟩, ⟨⟨true,461⟩,⟨false,171⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13387598984060⟩,⟨false,13400599766569⟩⟩, [
        ⟨⟨false,13334202292136⟩,⟨false,13347225346283⟩⟩,
        ⟨⟨true,1132313801384⟩,⟨true,1130078759530⟩⟩,
        ⟨⟨false,106363880479⟩,⟨false,106663550380⟩⟩,
        ⟨⟨true,10329334799⟩,⟨true,10291594216⟩⟩, ⟨⟨false,1025844991⟩,⟨false,1030456817⟩⟩,
        ⟨⟨true,104304002⟩,⟨true,103749618⟩⟩, ⟨⟨false,10652544⟩,⟨false,10718943⟩⟩,
        ⟨⟨true,1111974⟩,⟨true,1103590⟩⟩, ⟨⟨false,115195⟩,⟨false,116754⟩⟩,
        ⟨⟨true,12579⟩,⟨true,11802⟩⟩, ⟨⟨false,1030⟩,⟨false,1721⟩⟩, ⟨⟨true,476⟩,⟨false,203⟩⟩], [
        ⟨⟨false,13387598984060⟩,⟨false,13400599766569⟩⟩,
        ⟨⟨true,1137483344783⟩,⟨true,1135245718610⟩⟩,
        ⟨⟨false,106878937896⟩,⟨false,107179318040⟩⟩,
        ⟨⟨true,10381545326⟩,⟨true,10343687672⟩⟩, ⟨⟨false,1031194040⟩,⟨false,1035822496⟩⟩,
        ⟨⟨true,104860525⟩,⟨true,104303933⟩⟩, ⟨⟨false,10710539⟩,⟨false,10777198⟩⟩,
        ⟨⟨true,1118114⟩,⟨true,1109699⟩⟩, ⟨⟨false,115838⟩,⟨false,117404⟩⟩,
        ⟨⟨true,12651⟩,⟨true,11872⟩⟩, ⟨⟨false,1040⟩,⟨false,1732⟩⟩, ⟨⟨true,477⟩,⟨false,203⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13391891334434⟩,⟨false,13404897136461⟩⟩, [
        ⟨⟨false,13338475953125⟩,⟨false,13351504036632⟩⟩,
        ⟨⟨true,1131915294093⟩,⟨true,1129679485205⟩⟩,
        ⟨⟨false,106401117228⟩,⟨false,106700887383⟩⟩,
        ⟨⟨true,10325848226⟩,⟨true,10288095343⟩⟩, ⟨⟨false,1026172121⟩,⟨false,1030785393⟩⟩,
        ⟨⟨true,104273267⟩,⟨true,103718678⟩⟩, ⟨⟨false,10655418⟩,⟨false,10721884⟩⟩,
        ⟨⟨true,1111725⟩,⟨true,1103290⟩⟩, ⟨⟨false,115198⟩,⟨false,116805⟩⟩,
        ⟨⟨true,12595⟩,⟨true,11770⟩⟩, ⟨⟨false,1014⟩,⟨false,1753⟩⟩, ⟨⟨true,492⟩,⟨false,235⟩⟩], [
        ⟨⟨false,13391891334434⟩,⟨false,13404897136461⟩⟩,
        ⟨⟨true,1137083087496⟩,⟨true,1134844693844⟩⟩,
        ⟨⟨false,106916338846⟩,⟨false,107216819424⟩⟩,
        ⟨⟨true,10378043313⟩,⟨true,10340173332⟩⟩, ⟨⟨false,1031522622⟩,⟨false,1036152532⟩⟩,
        ⟨⟨true,104829651⟩,⟨true,104272853⟩⟩, ⟨⟨false,10713426⟩,⟨false,10780150⟩⟩,
        ⟨⟨true,1117863⟩,⟨true,1109398⟩⟩, ⟨⟨false,115841⟩,⟨false,117455⟩⟩,
        ⟨⟨true,12667⟩,⟨true,11840⟩⟩, ⟨⟨false,1024⟩,⟨false,1764⟩⟩, ⟨⟨true,493⟩,⟨false,235⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13394329041073⟩,⟨false,13407338144028⟩⟩, [
        ⟨⟨false,13340899398443⟩,⟨false,13353930785619⟩⟩,
        ⟨⟨true,1131653165453⟩,⟨true,1129416819816⟩⟩,
        ⟨⟨false,106429514122⟩,⟨false,106729362242⟩⟩,
        ⟨⟨true,10322767184⟩,⟨true,10285003552⟩⟩, ⟨⟨false,1026506921⟩,⟨false,1031121642⟩⟩,
        ⟨⟨true,104236850⟩,⟨true,103682030⟩⟩, ⟨⟨false,10659365⟩,⟨false,10725904⟩⟩,
        ⟨⟨true,1111314⟩,⟨true,1102831⟩⟩, ⟨⟨false,115221⟩,⟨false,116877⟩⟩,
        ⟨⟨true,12611⟩,⟨true,11738⟩⟩, ⟨⟨false,998⟩,⟨false,1785⟩⟩, ⟨⟨true,508⟩,⟨false,267⟩⟩], [
        ⟨⟨false,13394329041073⟩,⟨false,13407338144028⟩⟩,
        ⟨⟨true,1136819411476⟩,⟨true,1134580480273⟩⟩,
        ⟨⟨false,106944903900⟩,⟨false,107245462644⟩⟩,
        ⟨⟨true,10374943968⟩,⟨true,10337063201⟩⟩, ⟨⟨false,1031859417⟩,⟨false,1036490781⟩⟩,
        ⟨⟨true,104793016⟩,⟨true,104235988⟩⟩, ⟨⟨false,10717400⟩,⟨false,10784193⟩⟩,
        ⟨⟨true,1117452⟩,⟨true,1108934⟩⟩, ⟨⟨false,115865⟩,⟨false,117527⟩⟩,
        ⟨⟨true,12683⟩,⟨true,11808⟩⟩, ⟨⟨false,1008⟩,⟨false,1796⟩⟩, ⟨⟨true,509⟩,⟨false,267⟩⟩,
        ⟨⟨true,253⟩,⟨false,519⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,981706810514⟩,⟨false,991523878620⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,981706810514⟩,⟨false,991523878620⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z106B0
