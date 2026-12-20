import Discharge.CalEarly.P3Z100D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z100B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z100D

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

private def midA : Iv := ⟨⟨false,22741980678470⟩,⟨false,22744020379662⟩⟩
private def halfA : Iv := ⟨⟨false,4016867562754⟩,⟨false,4016930985491⟩⟩
private def midB : Iv := ⟨⟨false,30765451734820⟩,⟨false,30766503296785⟩⟩
private def halfB : Iv := ⟨⟨false,4005551931631⟩,⟨false,4006603493596⟩⟩
private def midDiff : Iv := ⟨⟨true,8023471056352⟩,⟨true,8022482917119⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142182860387⟩,⟨true,4142124284068⟩⟩,
    ⟨⟨false,132073959327⟩,⟨false,132074889552⟩⟩, ⟨⟨false,1182292314⟩,⟨false,1182383256⟩⟩,
    ⟨⟨true,13610765⟩,⟨true,13610631⟩⟩, ⟨⟨true,1050273⟩,⟨true,1050180⟩⟩,
    ⟨⟨false,10872⟩,⟨false,10877⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142127183968⟩,⟨false,4142179996204⟩⟩,
    ⟨⟨false,127070876191⟩,⟨false,127106911024⟩⟩, ⟨⟨false,1368310740⟩,⟨false,1368984902⟩⟩,
    ⟨⟨true,10847259⟩,⟨true,10834286⟩⟩, ⟨⟨true,1148328⟩,⟨true,1147029⟩⟩,
    ⟨⟨false,3716⟩,⟨false,3741⟩⟩, ⟨⟨false,1638⟩,⟨false,1647⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1855635451005⟩,⟨false,1856247814276⟩⟩, [
        ⟨⟨false,1843982427337⟩,⟨false,1844601416670⟩⟩,
        ⟨⟨true,206911017162⟩,⟨true,206736160427⟩⟩,
        ⟨⟨false,23209892370⟩,⟨false,23241597736⟩⟩, ⟨⟨true,2614235550⟩,⟨true,2609287074⟩⟩,
        ⟨⟨false,293735729⟩,⟨false,294451659⟩⟩, ⟨⟨true,33209879⟩,⟨true,33110894⟩⟩,
        ⟨⟨false,3737278⟩,⟨false,3750580⟩⟩, ⟨⟨true,424144⟩,⟨true,422365⟩⟩,
        ⟨⟨false,47784⟩,⟨false,48040⟩⟩, ⟨⟨true,5469⟩,⟨true,5392⟩⟩,
        ⟨⟨false,588⟩,⟨false,643⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1855635451005⟩,⟨false,1856247814276⟩⟩,
        ⟨⟨true,208221026464⟩,⟨true,208046219199⟩⟩,
        ⟨⟨false,23357371010⟩,⟨false,23389150587⟩⟩, ⟨⟨true,2630877514⟩,⟨true,2625911511⟩⟩,
        ⟨⟨false,295612173⟩,⟨false,296331139⟩⟩, ⟨⟨true,33422418⟩,⟨true,33322973⟩⟩,
        ⟨⟨false,3761281⟩,⟨false,3774645⟩⟩, ⟨⟨true,426871⟩,⟨true,425085⟩⟩,
        ⟨⟨false,48090⟩,⟨false,48349⟩⟩, ⟨⟨true,5505⟩,⟨true,5427⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3204170631241⟩,⟨false,3205176658173⟩⟩, [
        ⟨⟨false,3186092352342⟩,⟨false,3187109721128⟩⟩,
        ⟨⟨true,338003257310⟩,⟨true,337712828637⟩⟩,
        ⟨⟨false,36015346722⟩,⟨false,36066018778⟩⟩, ⟨⟨true,3871107668⟩,⟨true,3863533738⟩⟩,
        ⟨⟨false,416804512⟩,⟨false,417855069⟩⟩, ⟨⟨true,45347543⟩,⟨true,45207903⟩⟩,
        ⟨⟨false,4928400⟩,⟨false,4946512⟩⟩, ⟨⟨true,542195⟩,⟨true,539833⟩⟩,
        ⟨⟨false,59372⟩,⟨false,59730⟩⟩, ⟨⟨true,6651⟩,⟨true,6516⟩⟩,
        ⟨⟨false,677⟩,⟨false,782⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3204170631241⟩,⟨false,3205176658173⟩⟩,
        ⟨⟨true,339942525114⟩,⟨true,339652221985⟩⟩,
        ⟨⟨false,36224577195⟩,⟨false,36275354663⟩⟩, ⟨⟨true,3893826513⟩,⟨true,3886228104⟩⟩,
        ⟨⟨false,419278639⟩,⟨false,420333305⟩⟩, ⟨⟨true,45619178⟩,⟨true,45478935⟩⟩,
        ⟨⟨false,4958229⟩,⟨false,4976418⟩⟩, ⟨⟨true,545501⟩,⟨true,543130⟩⟩,
        ⟨⟨false,59733⟩,⟨false,60096⟩⟩, ⟨⟨true,6690⟩,⟨true,6558⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4176048218874⟩,⟨false,4177300990118⟩⟩, [
        ⟨⟨false,4154615449459⟩,⟨false,4155882728523⟩⟩,
        ⟨⟨true,418462967969⟩,⟨true,418096480828⟩⟩,
        ⟨⟨false,42703940582⟩,⟨false,42765663762⟩⟩, ⟨⟨true,4430384682⟩,⟨true,4421484845⟩⟩,
        ⟨⟨false,463463303⟩,⟨false,464659402⟩⟩, ⟨⟨true,49274078⟩,⟨true,49119233⟩⟩,
        ⟨⟨false,5257047⟩,⟨false,5276721⟩⟩, ⟨⟨true,570041⟩,⟨true,567499⟩⟩,
        ⟨⟨false,61686⟩,⟨false,62105⟩⟩, ⟨⟨true,6876⟩,⟨true,6688⟩⟩,
        ⟨⟨false,670⟩,⟨false,823⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4176048218874⟩,⟨false,4177300990118⟩⟩,
        ⟨⟨true,420682002665⟩,⟨true,420315701919⟩⟩,
        ⟨⟨false,42936571880⟩,⟨false,42998412790⟩⟩, ⟨⟨true,4455067730⟩,⟨true,4446140886⟩⟩,
        ⟨⟨false,466102266⟩,⟨false,467302819⟩⟩, ⟨⟨true,49559637⟩,⟨true,49404146⟩⟩,
        ⟨⟨false,5288047⟩,⟨false,5307807⟩⟩, ⟨⟨true,573447⟩,⟨true,570893⟩⟩,
        ⟨⟨false,62055⟩,⟨false,62480⟩⟩, ⟨⟨true,6916⟩,⟨true,6733⟩⟩,
        ⟨⟨false,676⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4870657399638⟩,⟨false,4872060134212⟩⟩, [
        ⟨⟨false,4847596112432⟩,⟨false,4849015353058⟩⟩,
        ⟨⟨true,465865849821⟩,⟨true,465449390293⟩⟩,
        ⟨⟨false,45951992002⟩,⟨false,46019941137⟩⟩, ⟨⟨true,4654635941⟩,⟨true,4645109024⟩⟩,
        ⟨⟨false,478915720⟩,⟨false,480169297⟩⟩, ⟨⟨true,50350637⟩,⟨true,50190772⟩⟩,
        ⟨⟨false,5331591⟩,⟨false,5351720⟩⟩, ⟨⟨true,575301⟩,⟨true,572683⟩⟩,
        ⟨⟨false,62027⟩,⟨false,62498⟩⟩, ⟨⟨true,6925⟩,⟨true,6689⟩⟩,
        ⟨⟨false,654⟩,⟨false,855⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4870657399638⟩,⟨false,4872060134212⟩⟩,
        ⟨⟨true,468196968894⟩,⟨true,467780733287⟩⟩,
        ⟨⟨false,46192370965⟩,⟨false,46260442346⟩⟩, ⟨⟨true,4679857080⟩,⟨true,4670302334⟩⟩,
        ⟨⟨false,481592073⟩,⟨false,482850191⟩⟩, ⟨⟨true,50638814⟩,⟨true,50478297⟩⟩,
        ⟨⟨false,5362775⟩,⟨false,5382989⟩⟩, ⟨⟨true,578722⟩,⟨true,576089⟩⟩,
        ⟨⟨false,62398⟩,⟨false,62874⟩⟩, ⟨⟨true,6965⟩,⟨true,6734⟩⟩,
        ⟨⟨false,660⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5362979278602⟩,⟨false,5364469624331⟩⟩, [
        ⟨⟨false,5339205477380⟩,⟨false,5340713497933⟩⟩,
        ⟨⟨true,492248382549⟩,⟨true,491799073678⟩⟩,
        ⟨⟨false,47373125325⟩,⟨false,47444416421⟩⟩, ⟨⟨true,4732017544⟩,⟨true,4722221039⟩⟩,
        ⟨⟨false,483124377⟩,⟨false,484397683⟩⟩, ⟨⟨true,50583012⟩,⟨true,50421747⟩⟩,
        ⟨⟨false,5344321⟩,⟨false,5364574⟩⟩, ⟨⟨true,576037⟩,⟨true,573365⟩⟩,
        ⟨⟨false,62042⟩,⟨false,62561⟩⟩, ⟨⟨true,6957⟩,⟨true,6673⟩⟩,
        ⟨⟨false,638⟩,⟨false,887⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5362979278602⟩,⟨false,5364469624331⟩⟩,
        ⟨⟨true,494618144614⟩,⟨true,494169078353⟩⟩,
        ⟨⟨false,47615614392⟩,⟨false,47687029237⟩⟩, ⟨⟨true,4757354723⟩,⟨true,4747530163⟩⟩,
        ⟨⟨false,485807123⟩,⟨false,487084986⟩⟩, ⟨⟨true,50871545⟩,⟨true,50709628⟩⟩,
        ⟨⟨false,5375525⟩,⟨false,5395864⟩⟩, ⟨⟨true,579459⟩,⟨true,576773⟩⟩,
        ⟨⟨false,62413⟩,⟨false,62937⟩⟩, ⟨⟨true,6997⟩,⟨true,6718⟩⟩,
        ⟨⟨false,644⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5709028134804⟩,⟨false,5710566948529⟩⟩, [
        ⟨⟨false,5684990146419⟩,⟨false,5686547248542⟩⟩,
        ⟨⟨true,505685217223⟩,⟨true,505214242963⟩⟩,
        ⟨⟨false,47899845194⟩,⟨false,47972796967⟩⟩, ⟨⟨true,4753034208⟩,⟨true,4743138194⟩⟩,
        ⟨⟨false,483963949⟩,⟨false,485242682⟩⟩, ⟨⟨true,50617341⟩,⟨true,50455767⟩⟩,
        ⟨⟨false,5345692⟩,⟨false,5366002⟩⟩, ⟨⟨true,576120⟩,⟨true,573398⟩⟩,
        ⟨⟨false,62026⟩,⟨false,62593⟩⟩, ⟨⟨true,6989⟩,⟨true,6657⟩⟩,
        ⟨⟨false,622⟩,⟨false,919⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5709028134804⟩,⟨false,5710566948529⟩⟩,
        ⟨⟨true,508065463422⟩,⟨true,507594738915⟩⟩,
        ⟨⟨false,48142755365⟩,⟨false,48215831313⟩⟩, ⟨⟨true,4778388504⟩,⟨true,4768464391⟩⟩,
        ⟨⟨false,486647394⟩,⟨false,487930685⟩⟩, ⟨⟨true,50905902⟩,⟨true,50743677⟩⟩,
        ⟨⟨false,5376897⟩,⟨false,5397295⟩⟩, ⟨⟨true,579542⟩,⟨true,576806⟩⟩,
        ⟨⟨false,62397⟩,⟨false,62969⟩⟩, ⟨⟨true,7029⟩,⟨true,6702⟩⟩,
        ⟨⟨false,628⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5950243719364⟩,⟨false,5951807188812⟩⟩, [
        ⟨⟨false,5926134189398⟩,⟨false,5927716212321⟩⟩,
        ⟨⟨true,511468997451⟩,⟨true,510983644912⟩⟩,
        ⟨⟨false,48042284041⟩,⟨false,48115947044⟩⟩, ⟨⟨true,4756677927⟩,⟨true,4746754369⟩⟩,
        ⟨⟨false,484057980⟩,⟨false,485337725⟩⟩, ⟨⟨true,50619891⟩,⟨true,50458243⟩⟩,
        ⟨⟨false,5345735⟩,⟨false,5366094⟩⟩, ⟨⟨true,576152⟩,⟨true,573382⟩⟩,
        ⟨⟨false,62010⟩,⟨false,62625⟩⟩, ⟨⟨true,7021⟩,⟨true,6641⟩⟩,
        ⟨⟨false,606⟩,⟨false,951⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5950243719364⟩,⟨false,5951807188812⟩⟩,
        ⟨⟨true,513851058098⟩,⟨true,513365956976⟩⟩,
        ⟨⟨false,48285241443⟩,⟨false,48359028709⟩⟩, ⟨⟨true,4782033483⟩,⟨true,4772081822⟩⟩,
        ⟨⟨false,486741461⟩,⟨false,488025761⟩⟩, ⟨⟨true,50908452⟩,⟨true,50746154⟩⟩,
        ⟨⟨false,5376940⟩,⟨false,5397387⟩⟩, ⟨⟨true,579574⟩,⟨true,576790⟩⟩,
        ⟨⟨false,62381⟩,⟨false,63001⟩⟩, ⟨⟨true,7061⟩,⟨true,6686⟩⟩,
        ⟨⟨false,612⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6116988777587⟩,⟨false,6118562987912⟩⟩, [
        ⟨⟨false,6092870898479⟩,⟨false,6094463725090⟩⟩,
        ⟨⟨true,512976880520⟩,⟨true,512481901536⟩⟩,
        ⟨⟨false,48058819775⟩,⟨false,48132680962⟩⟩, ⟨⟨true,4756883572⟩,⟨true,4746956395⟩⟩,
        ⟨⟨false,484060579⟩,⟨false,485340423⟩⟩, ⟨⟨true,50619954⟩,⟨true,50458258⟩⟩,
        ⟨⟨false,5345719⟩,⟨false,5366126⟩⟩, ⟨⟨true,576184⟩,⟨true,573366⟩⟩,
        ⟨⟨false,61994⟩,⟨false,62657⟩⟩, ⟨⟨true,7053⟩,⟨true,6625⟩⟩,
        ⟨⟨false,590⟩,⟨false,983⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6116988777587⟩,⟨false,6118562987912⟩⟩,
        ⟨⟨true,515359043072⟩,⟨true,514864315535⟩⟩,
        ⟨⟨false,48301778495⟩,⟨false,48375763957⟩⟩, ⟨⟨true,4782239147⟩,⟨true,4772283865⟩⟩,
        ⟨⟨false,486744060⟩,⟨false,488028459⟩⟩, ⟨⟨true,50908515⟩,⟨true,50746169⟩⟩,
        ⟨⟨false,5376924⟩,⟨false,5397419⟩⟩, ⟨⟨true,579606⟩,⟨true,576774⟩⟩,
        ⟨⟨false,62365⟩,⟨false,63033⟩⟩, ⟨⟨true,7093⟩,⟨true,6670⟩⟩,
        ⟨⟨false,596⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6231295593018⟩,⟨false,6232877123761⟩⟩, [
        ⟨⟨false,6207174578719⟩,⟨false,6208774757249⟩⟩,
        ⟨⟨true,512295136996⟩,⟨true,511793631618⟩⟩,
        ⟨⟨false,48065014886⟩,⟨false,48138963304⟩⟩, ⟨⟨true,4756820029⟩,⟨true,4746891537⟩⟩,
        ⟨⟨false,484061259⟩,⟨false,485341163⟩⟩, ⟨⟨true,50619967⟩,⟨true,50458223⟩⟩,
        ⟨⟨false,5345703⟩,⟨false,5366158⟩⟩, ⟨⟨true,576201⟩,⟨true,573335⟩⟩,
        ⟨⟨false,61978⟩,⟨false,62689⟩⟩, ⟨⟨true,7070⟩,⟨true,6594⟩⟩,
        ⟨⟨false,574⟩,⟨false,1015⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6231295593018⟩,⟨false,6232877123761⟩⟩,
        ⟨⟨true,514677267303⟩,⟨true,514176013662⟩⟩,
        ⟨⟨false,48307973959⟩,⟨false,48382046657⟩⟩, ⟨⟨true,4782175600⟩,⟨true,4772219002⟩⟩,
        ⟨⟨false,486744740⟩,⟨false,488029199⟩⟩, ⟨⟨true,50908528⟩,⟨true,50746134⟩⟩,
        ⟨⟨false,5376908⟩,⟨false,5397451⟩⟩, ⟨⟨true,579623⟩,⟨true,576743⟩⟩,
        ⟨⟨false,62349⟩,⟨false,63065⟩⟩, ⟨⟨true,7110⟩,⟨true,6639⟩⟩,
        ⟨⟨false,580⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6309002872145⟩,⟨false,6310592660045⟩⟩, [
        ⟨⟨false,6284863840356⟩,⟨false,6286472362538⟩⟩,
        ⟨⟨true,510660631427⟩,⟨true,510154640011⟩⟩,
        ⟨⟨false,48100868536⟩,⟨false,48174996972⟩⟩, ⟨⟨true,4756003446⟩,⟨true,4746068687⟩⟩,
        ⟨⟨false,484080468⟩,⟨false,485360595⟩⟩, ⟨⟨true,50619525⟩,⟨true,50457730⟩⟩,
        ⟨⟨false,5345693⟩,⟨false,5366196⟩⟩, ⟨⟨true,576217⟩,⟨true,573303⟩⟩,
        ⟨⟨false,61962⟩,⟨false,62721⟩⟩, ⟨⟨true,7086⟩,⟨true,6562⟩⟩,
        ⟨⟨false,558⟩,⟨false,1047⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6309002872145⟩,⟨false,6310592660045⟩⟩,
        ⟨⟨true,513042351253⟩,⟨true,512536612706⟩⟩,
        ⟨⟨false,48343837271⟩,⟨false,48418089987⟩⟩, ⟨⟨true,4781358784⟩,⟨true,4771395918⟩⟩,
        ⟨⟨false,486763955⟩,⟨false,488048636⟩⟩, ⟨⟨true,50908086⟩,⟨true,50745641⟩⟩,
        ⟨⟨false,5376898⟩,⟨false,5397489⟩⟩, ⟨⟨true,579639⟩,⟨true,576711⟩⟩,
        ⟨⟨false,62333⟩,⟨false,63097⟩⟩, ⟨⟨true,7126⟩,⟨true,6607⟩⟩,
        ⟨⟨false,564⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6361390759248⟩,⟨false,6362988341924⟩⟩, [
        ⟨⟨false,6337216848993⟩,⟨false,6338833266154⟩⟩,
        ⟨⟨true,508766487571⟩,⟨true,508257377684⟩⟩,
        ⟨⟨false,48170393410⟩,⟨false,48244736607⟩⟩, ⟨⟨true,4753415529⟩,⟨true,4743469039⟩⟩,
        ⟨⟨false,484178076⟩,⟨false,485458833⟩⟩, ⟨⟨true,50615818⟩,⟨true,50453948⟩⟩,
        ⟨⟨false,5345814⟩,⟨false,5366365⟩⟩, ⟨⟨true,576233⟩,⟨true,573271⟩⟩,
        ⟨⟨false,61946⟩,⟨false,62753⟩⟩, ⟨⟨true,7102⟩,⟨true,6530⟩⟩,
        ⟨⟨false,542⟩,⟨false,1079⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6361390759248⟩,⟨false,6362988341924⟩⟩,
        ⟨⟨true,511146909122⟩,⟨true,510638053939⟩⟩,
        ⟨⟨false,48413411127⟩,⟨false,48487878599⟩⟩, ⟨⟨true,4778768995⟩,⟨true,4768794396⟩⟩,
        ⟨⟨false,486861637⟩,⟨false,488146951⟩⟩, ⟨⟨true,50904378⟩,⟨true,50741856⟩⟩,
        ⟨⟨false,5377019⟩,⟨false,5397658⟩⟩, ⟨⟨true,579655⟩,⟨true,576679⟩⟩,
        ⟨⟨false,62317⟩,⟨false,63129⟩⟩, ⟨⟨true,7142⟩,⟨true,6575⟩⟩,
        ⟨⟨false,548⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6396415881953⟩,⟨false,6398020176555⟩⟩, [
        ⟨⟨false,6372195323970⟩,⟨false,6373818545485⟩⟩,
        ⟨⟨true,506969038382⟩,⟨true,506457739431⟩⟩,
        ⟨⟨false,48263426824⟩,⟨false,48337981637⟩⟩, ⟨⟨true,4748565567⟩,⟨true,4738603202⟩⟩,
        ⟨⟨false,484432671⟩,⟨false,485714557⟩⟩, ⟨⟨true,50602383⟩,⟨true,50440395⟩⟩,
        ⟨⟨false,5346508⟩,⟨false,5367110⟩⟩, ⟨⟨true,576218⟩,⟨true,573208⟩⟩,
        ⟨⟨false,61930⟩,⟨false,62785⟩⟩, ⟨⟨true,7118⟩,⟨true,6498⟩⟩,
        ⟨⟨false,526⟩,⟨false,1111⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6396415881953⟩,⟨false,6398020176555⟩⟩,
        ⟨⟨true,509347028228⟩,⟨true,508835986124⟩⟩,
        ⟨⟨false,48506572206⟩,⟨false,48581251301⟩⟩, ⟨⟨true,4773912287⟩,⟨true,4763921803⟩⟩,
        ⟨⟨false,487116593⟩,⟨false,488403036⟩⟩, ⟨⟨true,50890926⟩,⟨true,50728284⟩⟩,
        ⟨⟨false,5377714⟩,⟨false,5398403⟩⟩, ⟨⟨true,579640⟩,⟨true,576616⟩⟩,
        ⟨⟨false,62301⟩,⟨false,63161⟩⟩, ⟨⟨true,7158⟩,⟨true,6543⟩⟩,
        ⟨⟨false,532⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6419638332644⟩,⟨false,6421248079552⟩⟩, [
        ⟨⟨false,6395365929753⟩,⟨false,6396994679270⟩⟩,
        ⟨⟨true,505424497354⟩,⟨true,504911650321⟩⟩,
        ⟨⟨false,48366828482⟩,⟨false,48441572928⟩⟩, ⟨⟨true,4741613126⟩,⟨true,4731632462⟩⟩,
        ⟨⟨false,484902127⟩,⟨false,486185645⟩⟩, ⟨⟨true,50570570⟩,⟨true,50408401⟩⟩,
        ⟨⟨false,5348651⟩,⟨false,5369314⟩⟩, ⟨⟨true,576095⟩,⟨true,573036⟩⟩,
        ⟨⟨false,61916⟩,⟨false,62819⟩⟩, ⟨⟨true,7134⟩,⟨true,6466⟩⟩,
        ⟨⟨false,510⟩,⟨false,1143⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6419638332644⟩,⟨false,6421248079552⟩⟩,
        ⟨⟨true,507799001391⟩,⟨true,507286413258⟩⟩,
        ⟨⟨false,48610209253⟩,⟨false,48685078024⟩⟩, ⟨⟨true,4766943883⟩,⟨true,4756935088⟩⟩,
        ⟨⟨false,487587135⟩,⟨false,488875215⟩⟩, ⟨⟨true,50859041⟩,⟨true,50696216⟩⟩,
        ⟨⟨false,5379863⟩,⟨false,5400612⟩⟩, ⟨⟨true,579517⟩,⟨true,576443⟩⟩,
        ⟨⟨false,62287⟩,⟨false,63195⟩⟩, ⟨⟨true,7174⟩,⟨true,6511⟩⟩,
        ⟨⟨false,516⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6434907523860⟩,⟨false,6436521519464⟩⟩, [
        ⟨⟨false,6410583661662⟩,⟨false,6412216717012⟩⟩,
        ⟨⟨true,504176708239⟩,⟨true,503662750321⟩⟩,
        ⟨⟨false,48469434191⟩,⟨false,48544339386⟩⟩, ⟨⟨true,4733151417⟩,⟨true,4723151890⟩⟩,
        ⟨⟨false,485601952⟩,⟨false,486887506⟩⟩, ⟨⟨true,50512547⟩,⟨true,50350126⟩⟩,
        ⟨⟨false,5353456⟩,⟨false,5374188⟩⟩, ⟨⟨true,575717⟩,⟨true,572607⟩⟩,
        ⟨⟨false,61926⟩,⟨false,62877⟩⟩, ⟨⟨true,7150⟩,⟨true,6434⟩⟩,
        ⟨⟨false,494⟩,⟨false,1175⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6434907523860⟩,⟨false,6436521519464⟩⟩,
        ⟨⟨true,506546968465⟩,⟨true,506033271382⟩⟩,
        ⟨⟨false,48713165946⟩,⟨false,48788195548⟩⟩, ⟨⟨true,4758453062⟩,⟨true,4748425379⟩⟩,
        ⟨⟨false,488289382⟩,⟨false,489579500⟩⟩, ⟨⟨true,50800816⟩,⟨true,50637739⟩⟩,
        ⟨⟨false,5384683⟩,⟨false,5405503⟩⟩, ⟨⟨true,579138⟩,⟨true,576013⟩⟩,
        ⟨⟨false,62297⟩,⟨false,63253⟩⟩, ⟨⟨true,7190⟩,⟨true,6479⟩⟩,
        ⟨⟨false,500⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6444863953250⟩,⟨false,6446481155137⟩⟩, [
        ⟨⟨false,6420492830745⟩,⟨false,6422129132790⟩⟩,
        ⟨⟨true,503211605512⟩,⟨true,502696837723⟩⟩,
        ⟨⟨false,48563622417⟩,⟨false,48638658958⟩⟩, ⟨⟨true,4723940270⟩,⟨true,4713922661⟩⟩,
        ⟨⟨false,486504616⟩,⟨false,487792456⟩⟩, ⟨⟨true,50423926⟩,⟨true,50261190⟩⟩,
        ⟨⟨false,5362154⟩,⟨false,5382965⟩⟩, ⟨⟨true,574882⟩,⟨true,571720⟩⟩,
        ⟨⟨false,61987⟩,⟨false,62986⟩⟩, ⟨⟨true,7166⟩,⟨true,6402⟩⟩,
        ⟨⟨false,478⟩,⟨false,1207⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6444863953250⟩,⟨false,6446481155137⟩⟩,
        ⟨⟨true,505577243806⟩,⟨true,505062738303⟩⟩,
        ⟨⟨false,48807807106⟩,⟨false,48882968180⟩⟩, ⟨⟨true,4749197435⟩,⟨true,4739151635⟩⟩,
        ⟨⟨false,489196425⟩,⟨false,490488832⟩⟩, ⟨⟨true,50711766⟩,⟨true,50548372⟩⟩,
        ⟨⟨false,5393424⟩,⟨false,5414325⟩⟩, ⟨⟨true,578298⟩,⟨true,575119⟩⟩,
        ⟨⟨false,62358⟩,⟨false,63362⟩⟩, ⟨⟨true,7206⟩,⟨true,6447⟩⟩,
        ⟨⟨false,484⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6451302247193⟩,⟨false,6452921806300⟩⟩, [
        ⟨⟨false,6426890150886⟩,⟨false,6428528837010⟩⟩,
        ⟨⟨true,502489624614⟩,⟨true,501974268770⟩⟩,
        ⟨⟨false,48645228255⟩,⟨false,48720369193⟩⟩, ⟨⟨true,4714702151⟩,⟨true,4704668125⟩⟩,
        ⟨⟨false,487552021⟩,⟨false,488842265⟩⟩, ⟨⟨true,50305007⟩,⟨true,50141901⟩⟩,
        ⟨⟨false,5375656⟩,⟨false,5396559⟩⟩, ⟨⟨true,573364⟩,⟨true,570150⟩⟩,
        ⟨⟨false,62138⟩,⟨false,63188⟩⟩, ⟨⟨true,7170⟩,⟨true,6358⟩⟩,
        ⟨⟨false,462⟩,⟨false,1239⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6451302247193⟩,⟨false,6452921806300⟩⟩,
        ⟨⟨true,504850624384⟩,⟨true,504335531712⟩⟩,
        ⟨⟨false,48889938859⟩,⟨false,48965204504⟩⟩, ⟨⟨true,4739899593⟩,⟨true,4729837333⟩⟩,
        ⟨⟨false,490250625⟩,⟨false,491545442⟩⟩, ⟨⟨true,50592073⟩,⟨true,50428310⟩⟩,
        ⟨⟨false,5407016⟩,⟨false,5428009⟩⟩, ⟨⟨true,576772⟩,⟨true,573537⟩⟩,
        ⟨⟨false,62512⟩,⟨false,63564⟩⟩, ⟨⟨true,7210⟩,⟨true,6403⟩⟩,
        ⟨⟨false,468⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5015715028353⟩,⟨false,5021754400082⟩⟩, [
        ⟨⟨false,4986517408035⟩,⟨false,4992561952356⟩⟩,
        ⟨⟨true,539138225598⟩,⟨true,538068301068⟩⟩,
        ⟨⟨false,58138364640⟩,⟨false,58299718184⟩⟩, ⟨⟨true,6312722629⟩,⟨true,6290247881⟩⟩,
        ⟨⟨false,681468217⟩,⟨false,684454036⟩⟩, ⟨⟨true,74309076⟩,⟨true,73924573⟩⟩,
        ⟨⟨false,8029500⟩,⟨false,8077967⟩⟩, ⟨⟨true,879271⟩,⟨true,873227⟩⟩,
        ⟨⟨false,95067⟩,⟨false,95842⟩⟩, ⟨⟨true,10478⟩,⟨true,10344⟩⟩,
        ⟨⟨false,1105⟩,⟨false,1168⟩⟩, ⟨⟨true,152⟩,⟨true,98⟩⟩], [
        ⟨⟨false,5015715028353⟩,⟨false,5021754400082⟩⟩,
        ⟨⟨true,542299224026⟩,⟨true,541227344862⟩⟩,
        ⟨⟨false,58480609365⟩,⟨false,58642450677⟩⟩, ⟨⟨true,6349932325⟩,⟨true,6327374325⟩⟩,
        ⟨⟨false,685500839⟩,⟨false,688499032⟩⟩, ⟨⟨true,74749362⟩,⟨true,74363143⟩⟩,
        ⟨⟨false,8077256⟩,⟨false,8125951⟩⟩, ⟨⟨true,884508⟩,⟨true,878435⟩⟩,
        ⟨⟨false,95636⟩,⟨false,96417⟩⟩, ⟨⟨true,10540⟩,⟨true,10407⟩⟩,
        ⟨⟨false,1113⟩,⟨false,1174⟩⟩, ⟨⟨true,152⟩,⟨true,99⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8209750710259⟩,⟨false,8219160650310⟩⟩, [
        ⟨⟨false,8166418315787⟩,⟨false,8175839558252⟩⟩,
        ⟨⟨true,838690194021⟩,⟨true,837050033651⟩⟩,
        ⟨⟨false,86299822569⟩,⟨false,86539081939⟩⟩, ⟨⟨true,8979662473⟩,⟨true,8947516652⟩⟩,
        ⟨⟨false,932642206⟩,⟨false,936765027⟩⟩, ⟨⟨true,98220841⟩,⟨true,97707214⟩⟩,
        ⟨⟨false,10285168⟩,⟨false,10347980⟩⟩, ⟨⟨true,1095144⟩,⟨true,1087506⟩⟩,
        ⟨⟨false,115443⟩,⟨false,116420⟩⟩, ⟨⟨true,12464⟩,⟨true,12263⟩⟩,
        ⟨⟨false,1266⟩,⟨false,1380⟩⟩, ⟨⟨true,196⟩,⟨true,90⟩⟩], [
        ⟨⟨false,8209750710259⟩,⟨false,8219160650310⟩⟩,
        ⟨⟨true,843185520098⟩,⟨true,841542821072⟩⟩,
        ⟨⟨false,86768138154⟩,⟨false,87008052103⟩⟩, ⟨⟨true,9028835925⟩,⟨true,8996580326⟩⟩,
        ⟨⟨false,937807034⟩,⟨false,941945780⟩⟩, ⟨⟨true,98769131⟩,⟨true,98253345⟩⟩,
        ⟨⟨false,10343162⟩,⟨false,10406250⟩⟩, ⟨⟨true,1101360⟩,⟨true,1093691⟩⟩,
        ⟨⟨false,116103⟩,⟨false,117086⟩⟩, ⟨⟨true,12536⟩,⟨true,12336⟩⟩,
        ⟨⟨false,1275⟩,⟨false,1386⟩⟩, ⟨⟨true,196⟩,⟨true,91⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10226936008163⟩,⟨false,10238174559329⟩⟩, [
        ⟨⟨false,10177121589731⟩,⟨false,10188376179888⟩⟩,
        ⟨⟨true,999965504838⟩,⟨true,998027097461⟩⟩,
        ⟨⟨false,99219943427⟩,⟨false,99495536061⟩⟩, ⟨⟨true,10023136420⟩,⟨true,9987050466⟩⟩,
        ⟨⟨false,1016483932⟩,⟨false,1021008163⟩⟩, ⟨⟨true,105038314⟩,⟨true,104485316⟩⟩,
        ⟨⟨false,10834390⟩,⟨false,10900990⟩⟩, ⟨⟨true,1140117⟩,⟨true,1132096⟩⟩,
        ⟨⟨false,119050⟩,⟨false,120105⟩⟩, ⟨⟨true,12787⟩,⟨true,12534⟩⟩,
        ⟨⟨false,1266⟩,⟨false,1429⟩⟩, ⟨⟨true,228⟩,⟨true,74⟩⟩], [
        ⟨⟨false,10226936008163⟩,⟨false,10238174559329⟩⟩,
        ⟨⟨true,1004982497048⟩,⟨true,1003041422350⟩⟩,
        ⟨⟨false,99730322968⟩,⟨false,100006622437⟩⟩,
        ⟨⟨true,10075718197⟩,⟨true,10039514789⟩⟩, ⟨⟨false,1021924321⟩,⟨false,1026465382⟩⟩,
        ⟨⟨true,105609078⟩,⟨true,105053829⟩⟩, ⟨⟨false,10894207⟩,⟨false,10961092⟩⟩,
        ⟨⟨true,1146484⟩,⟨true,1138427⟩⟩, ⟨⟨false,119724⟩,⟨false,120785⟩⟩,
        ⟨⟨true,12862⟩,⟨true,12607⟩⟩, ⟨⟨false,1275⟩,⟨false,1435⟩⟩, ⟨⟨true,228⟩,⟨true,75⟩⟩,
        ⟨⟨true,45⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11490365309322⟩,⟨false,11502561325277⟩⟩, [
        ⟨⟨false,11437784782201⟩,⟨false,11449999878398⟩⟩,
        ⟨⟨true,1083345393354⟩,⟨true,1081253446841⟩⟩,
        ⟨⟨false,104734837585⟩,⟨false,105026721073⟩⟩,
        ⟨⟨true,10391406307⟩,⟨true,10353820377⟩⟩, ⟨⟨false,1040962725⟩,⟨false,1045615555⟩⟩,
        ⟨⟨true,106688280⟩,⟨true,106124686⟩⟩, ⟨⟨false,10944533⟩,⟨false,11012007⟩⟩,
        ⟨⟨true,1147628⟩,⟨true,1139505⟩⟩, ⟨⟨false,119528⟩,⟨false,120636⟩⟩,
        ⟨⟨true,12845⟩,⟨true,12543⟩⟩, ⟨⟨false,1250⟩,⟨false,1461⟩⟩, ⟨⟨true,260⟩,⟨true,58⟩⟩], [
        ⟨⟨false,11490365309322⟩,⟨false,11502561325277⟩⟩,
        ⟨⟨true,1088546354380⟩,⟨true,1086451733657⟩⟩,
        ⟨⟨false,105257495107⟩,⟨false,105550100164⟩⟩,
        ⟨⟨true,10444812333⟩,⟨true,10407106982⟩⟩, ⟨⟨false,1046458370⟩,⟨false,1051128225⟩⟩,
        ⟨⟨true,107262784⟩,⟨true,106696926⟩⟩, ⟨⟨false,11004602⟩,⟨false,11072365⟩⟩,
        ⟨⟨true,1154014⟩,⟨true,1145850⟩⟩, ⟨⟨false,120205⟩,⟨false,121317⟩⟩,
        ⟨⟨true,12921⟩,⟨true,12616⟩⟩, ⟨⟨false,1259⟩,⟨false,1467⟩⟩, ⟨⟨true,260⟩,⟨true,59⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12275158478501⟩,⟨false,12287832599262⟩⟩, [
        ⟨⟨false,12221512833973⟩,⟨false,12234207722306⟩⟩,
        ⟨⟨true,1124095824492⟩,⟨true,1121925962420⟩⟩,
        ⟨⟨false,106858448031⟩,⟨false,107157252552⟩⟩,
        ⟨⟨true,10503457425⟩,⟨true,10465353634⟩⟩, ⟨⟨false,1046853763⟩,⟨false,1051542374⟩⟩,
        ⟨⟨true,107003501⟩,⟨true,106437520⟩⟩, ⟨⟨false,10961215⟩,⟨false,11028875⟩⟩,
        ⟨⟨true,1148555⟩,⟨true,1140380⟩⟩, ⟨⟨false,119552⟩,⟨false,120708⟩⟩,
        ⟨⟨true,12877⟩,⟨true,12527⟩⟩, ⟨⟨false,1234⟩,⟨false,1493⟩⟩, ⟨⟨true,292⟩,⟨true,42⟩⟩], [
        ⟨⟨false,12275158478501⟩,⟨false,12287832599262⟩⟩,
        ⟨⟨true,1129352715354⟩,⟨true,1127180189893⟩⟩,
        ⟨⟨false,107384060282⟩,⟨false,107683590022⟩⟩,
        ⟨⟨true,10557020783⟩,⟨true,10518797154⟩⟩, ⟨⟨false,1052357786⟩,⟨false,1057063458⟩⟩,
        ⟨⟨true,107578458⟩,⟨true,107010209⟩⟩, ⟨⟨false,11021308⟩,⟨false,11089257⟩⟩,
        ⟨⟨true,1154943⟩,⟨true,1146725⟩⟩, ⟨⟨false,120229⟩,⟨false,121389⟩⟩,
        ⟨⟨true,12953⟩,⟨true,12600⟩⟩, ⟨⟨false,1243⟩,⟨false,1499⟩⟩, ⟨⟨true,292⟩,⟨true,43⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12758616312350⟩,⟨false,12771513142532⟩⟩, [
        ⟨⟨false,12704622216563⟩,⟨false,12717540617728⟩⟩,
        ⟨⟨true,1142345985826⟩,⟨true,1140136894548⟩⟩,
        ⟨⟨false,107552927180⟩,⟨false,107854448820⟩⟩,
        ⟨⟨true,10530388092⟩,⟨true,10492130631⟩⟩, ⟨⟨false,1047896872⟩,⟨false,1052593475⟩⟩,
        ⟨⟨true,107044936⟩,⟨true,106478528⟩⟩, ⟨⟨false,10962822⟩,⟨false,11030545⟩⟩,
        ⟨⟨true,1148643⟩,⟨true,1140420⟩⟩, ⟨⟨false,119536⟩,⟨false,120740⟩⟩,
        ⟨⟨true,12909⟩,⟨true,12511⟩⟩, ⟨⟨false,1218⟩,⟨false,1525⟩⟩, ⟨⟨true,324⟩,⟨true,26⟩⟩], [
        ⟨⟨false,12758616312350⟩,⟨false,12771513142532⟩⟩,
        ⟨⟨true,1147616305678⟩,⟨true,1145404557087⟩⟩,
        ⟨⟨false,108079062802⟩,⟨false,108381310427⟩⟩,
        ⟨⟨true,10583972107⟩,⟨true,10545594728⟩⟩, ⟨⟨false,1053401714⟩,⟨false,1058115380⟩⟩,
        ⟨⟨true,107619924⟩,⟨true,107051252⟩⟩, ⟨⟨false,11022915⟩,⟨false,11090927⟩⟩,
        ⟨⟨true,1155031⟩,⟨true,1146765⟩⟩, ⟨⟨false,120213⟩,⟨false,121421⟩⟩,
        ⟨⟨true,12985⟩,⟨true,12584⟩⟩, ⟨⟨false,1227⟩,⟨false,1531⟩⟩, ⟨⟨true,324⟩,⟨true,27⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13053982723681⟩,⟨false,13066971759832⟩⟩, [
        ⟨⟨false,12999904807367⟩,⟨false,13012915719319⟩⟩,
        ⟨⟨true,1149279970291⟩,⟨true,1147051043156⟩⟩,
        ⟨⟨false,107719774620⟩,⟨false,108022221301⟩⟩,
        ⟨⟨true,10534557611⟩,⟨true,10496265634⟩⟩, ⟨⟨false,1048001721⟩,⟨false,1052699536⟩⟩,
        ⟨⟨true,107047704⟩,⟨true,106481220⟩⟩, ⟨⟨false,10962868⟩,⟨false,11030642⟩⟩,
        ⟨⟨true,1148675⟩,⟨true,1140404⟩⟩, ⟨⟨false,119520⟩,⟨false,120772⟩⟩,
        ⟨⟨true,12941⟩,⟨true,12495⟩⟩, ⟨⟨false,1202⟩,⟨false,1557⟩⟩, ⟨⟨true,356⟩,⟨true,10⟩⟩], [
        ⟨⟨false,13053982723681⟩,⟨false,13066971759832⟩⟩,
        ⟨⟨true,1154552365869⟩,⟨true,1152320782891⟩⟩,
        ⟨⟨false,108245962914⟩,⟨false,108549135708⟩⟩,
        ⟨⟨true,10588142996⟩,⟨true,10549731091⟩⟩, ⟨⟨false,1053506599⟩,⟨false,1058221479⟩⟩,
        ⟨⟨true,107622693⟩,⟨true,107053944⟩⟩, ⟨⟨false,11022961⟩,⟨false,11091024⟩⟩,
        ⟨⟨true,1155063⟩,⟨true,1146749⟩⟩, ⟨⟨false,120197⟩,⟨false,121453⟩⟩,
        ⟨⟨true,13017⟩,⟨true,12568⟩⟩, ⟨⟨false,1211⟩,⟨false,1563⟩⟩, ⟨⟨true,356⟩,⟨true,11⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13232945507613⟩,⟨false,13245963850225⟩⟩, [
        ⟨⟨false,13178858651146⟩,⟨false,13191898932625⟩⟩,
        ⟨⟨true,1150911000958⟩,⟨true,1148671807743⟩⟩,
        ⟨⟨false,107737485344⟩,⟨false,108040143747⟩⟩,
        ⟨⟨true,10534774491⟩,⟨true,10496478686⟩⟩, ⟨⟨false,1048004410⟩,⟨false,1052702327⟩⟩,
        ⟨⟨true,107047768⟩,⟨true,106481235⟩⟩, ⟨⟨false,10962852⟩,⟨false,11030674⟩⟩,
        ⟨⟨true,1148707⟩,⟨true,1140388⟩⟩, ⟨⟨false,119504⟩,⟨false,120804⟩⟩,
        ⟨⟨true,12973⟩,⟨true,12479⟩⟩, ⟨⟨false,1186⟩,⟨false,1589⟩⟩, ⟨⟨true,388⟩,⟨false,6⟩⟩], [
        ⟨⟨false,13232945507613⟩,⟨false,13245963850225⟩⟩,
        ⟨⟨true,1156183504020⟩,⟨true,1153941654969⟩⟩,
        ⟨⟨false,108263675003⟩,⟨false,108567059528⟩⟩,
        ⟨⟨true,10588359894⟩,⟨true,10549944161⟩⟩, ⟨⟨false,1053509288⟩,⟨false,1058224270⟩⟩,
        ⟨⟨true,107622757⟩,⟨true,107053959⟩⟩, ⟨⟨false,11022945⟩,⟨false,11091056⟩⟩,
        ⟨⟨true,1155095⟩,⟨true,1146733⟩⟩, ⟨⟨false,120181⟩,⟨false,121485⟩⟩,
        ⟨⟨true,13049⟩,⟨true,12552⟩⟩, ⟨⟨false,1195⟩,⟨false,1595⟩⟩, ⟨⟨true,388⟩,⟨false,5⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13340476404925⟩,⟨false,13353511356270⟩⟩, [
        ⟨⟨false,13286387069792⟩,⟨false,13299443985794⟩⟩,
        ⟨⟨true,1150338257310⟩,⟨true,1148093087357⟩⟩,
        ⟨⟨false,107742380986⟩,⟨false,108045110983⟩⟩,
        ⟨⟨true,10534727410⟩,⟨true,10496430592⟩⟩, ⟨⟨false,1048004876⟩,⟨false,1052702852⟩⟩,
        ⟨⟨true,107047783⟩,⟨true,106481202⟩⟩, ⟨⟨false,10962836⟩,⟨false,11030706⟩⟩,
        ⟨⟨true,1148724⟩,⟨true,1140357⟩⟩, ⟨⟨false,119488⟩,⟨false,120836⟩⟩,
        ⟨⟨true,12990⟩,⟨true,12448⟩⟩, ⟨⟨false,1170⟩,⟨false,1621⟩⟩, ⟨⟨true,405⟩,⟨false,37⟩⟩], [
        ⟨⟨false,13340476404925⟩,⟨false,13353511356270⟩⟩,
        ⟨⟨true,1155610736469⟩,⟨true,1153362910900⟩⟩,
        ⟨⟨false,108268570890⟩,⟨false,108572027010⟩⟩,
        ⟨⟨true,10588312808⟩,⟨true,10549896065⟩⟩, ⟨⟨false,1053509754⟩,⟨false,1058224795⟩⟩,
        ⟨⟨true,107622772⟩,⟨true,107053926⟩⟩, ⟨⟨false,11022929⟩,⟨false,11091088⟩⟩,
        ⟨⟨true,1155112⟩,⟨true,1146702⟩⟩, ⟨⟨false,120165⟩,⟨false,121517⟩⟩,
        ⟨⟨true,13066⟩,⟨true,12521⟩⟩, ⟨⟨false,1179⟩,⟨false,1627⟩⟩, ⟨⟨true,405⟩,⟨false,36⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13404548152560⟩,⟨false,13417603136411⟩⟩, [
        ⟨⟨false,13350445577571⟩,⟨false,13363522593806⟩⟩,
        ⟨⟨true,1149067209504⟩,⟨true,1146818026581⟩⟩,
        ⟨⟨false,107768715439⟩,⟨false,108071594164⟩⟩,
        ⟨⟨true,10534159968⟩,⟨true,10495858374⟩⟩, ⟨⟨false,1048017515⟩,⟨false,1052715668⟩⟩,
        ⟨⟨true,107047516⟩,⟨true,106480885⟩⟩, ⟨⟨false,10962822⟩,⟨false,11030740⟩⟩,
        ⟨⟨true,1148740⟩,⟨true,1140325⟩⟩, ⟨⟨false,119472⟩,⟨false,120868⟩⟩,
        ⟨⟨true,13006⟩,⟨true,12416⟩⟩, ⟨⟨false,1154⟩,⟨false,1653⟩⟩, ⟨⟨true,421⟩,⟨false,69⟩⟩], [
        ⟨⟨false,13404548152560⟩,⟨false,13417603136411⟩⟩,
        ⟨⟨true,1154339403329⟩,⟨true,1152087565559⟩⟩,
        ⟨⟨false,108294911713⟩,⟨false,108598516552⟩⟩,
        ⟨⟨true,10587745220⟩,⟨true,10549323701⟩⟩, ⟨⟨false,1053522396⟩,⟨false,1058237616⟩⟩,
        ⟨⟨true,107622505⟩,⟨true,107053609⟩⟩, ⟨⟨false,11022915⟩,⟨false,11091122⟩⟩,
        ⟨⟨true,1155128⟩,⟨true,1146670⟩⟩, ⟨⟨false,120149⟩,⟨false,121549⟩⟩,
        ⟨⟨true,13082⟩,⟨true,12489⟩⟩, ⟨⟨false,1163⟩,⟨false,1659⟩⟩, ⟨⟨true,421⟩,⟨false,68⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13442409671899⟩,⟨false,13455482650725⟩⟩, [
        ⟨⟨false,13388284245825⟩,⟨false,13401379326829⟩⟩,
        ⟨⟨true,1147764240383⟩,⟨true,1145512246070⟩⟩,
        ⟨⟨false,107814245326⟩,⟨false,108117299979⟩⟩,
        ⟨⟨true,10532545927⟩,⟨true,10494235491⟩⟩, ⟨⟨false,1048075506⟩,⟨false,1052774115⟩⟩,
        ⟨⟨true,107045426⟩,⟨true,106478730⟩⟩, ⟨⟨false,10962876⟩,⟨false,11030844⟩⟩,
        ⟨⟨true,1148756⟩,⟨true,1140293⟩⟩, ⟨⟨false,119456⟩,⟨false,120900⟩⟩,
        ⟨⟨true,13022⟩,⟨true,12384⟩⟩, ⟨⟨false,1138⟩,⟨false,1685⟩⟩, ⟨⟨true,437⟩,⟨false,101⟩⟩], [
        ⟨⟨false,13442409671899⟩,⟨false,13455482650725⟩⟩,
        ⟨⟨true,1153035624195⟩,⟨true,1150780976071⟩⟩,
        ⟨⟨false,108340470719⟩,⟨false,108644251486⟩⟩,
        ⟨⟨true,10586130120⟩,⟨true,10547699756⟩⟩, ⟨⟨false,1053580429⟩,⟨false,1058296103⟩⟩,
        ⟨⟨true,107620414⟩,⟨true,107051453⟩⟩, ⟨⟨false,11022969⟩,⟨false,11091226⟩⟩,
        ⟨⟨true,1155144⟩,⟨true,1146638⟩⟩, ⟨⟨false,120133⟩,⟨false,121581⟩⟩,
        ⟨⟨true,13098⟩,⟨true,12457⟩⟩, ⟨⟨false,1147⟩,⟨false,1691⟩⟩, ⟨⟨true,437⟩,⟨false,100⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13464598157997⟩,⟨false,13477685389322⟩⟩, [
        ⟨⟨false,13410445731841⟩,⟨false,13423555120376⟩⟩,
        ⟨⟨true,1146676011647⟩,⟨true,1144422005380⟩⟩,
        ⟨⟨false,107868071514⟩,⟨false,108171296621⟩⟩,
        ⟨⟨true,10529864059⟩,⟨true,10491541741⟩⟩, ⟨⟨false,1048210072⟩,⟨false,1052909483⟩⟩,
        ⟨⟨true,107038649⟩,⟨true,106471856⟩⟩, ⟨⟨false,10963197⟩,⟨false,11031220⟩⟩,
        ⟨⟨true,1148764⟩,⟨true,1140252⟩⟩, ⟨⟨false,119440⟩,⟨false,120932⟩⟩,
        ⟨⟨true,13038⟩,⟨true,12352⟩⟩, ⟨⟨false,1122⟩,⟨false,1717⟩⟩, ⟨⟨true,453⟩,⟨false,133⟩⟩], [
        ⟨⟨false,13464598157997⟩,⟨false,13477685389322⟩⟩,
        ⟨⟨true,1151946050246⟩,⟨true,1149689391081⟩⟩,
        ⟨⟨false,108394364416⟩,⟨false,108698315670⟩⟩,
        ⟨⟨true,10583444841⟩,⟨true,10545002586⟩⟩, ⟨⟨false,1053715169⟩,⟨false,1058431645⟩⟩,
        ⟨⟨true,107613627⟩,⟨true,107044571⟩⟩, ⟨⟨false,11023293⟩,⟨false,11091602⟩⟩,
        ⟨⟨true,1155152⟩,⟨true,1146597⟩⟩, ⟨⟨false,120117⟩,⟨false,121613⟩⟩,
        ⟨⟨true,13114⟩,⟨true,12425⟩⟩, ⟨⟨false,1131⟩,⟨false,1723⟩⟩, ⟨⟨true,453⟩,⟨false,132⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13477494171246⟩,⟨false,13490591897625⟩⟩, [
        ⟨⟨false,13423315314819⟩,⟨false,13436435235105⟩⟩,
        ⟨⟨true,1145854294990⟩,⟨true,1143598822421⟩⟩,
        ⟨⟨false,107920765228⟩,⟨false,108224140556⟩⟩,
        ⟨⟨true,10526470181⟩,⟨true,10488134580⟩⟩, ⟨⟨false,1048429606⟩,⟨false,1053130133⟩⟩,
        ⟨⟨true,107024406⟩,⟨true,106457486⟩⟩, ⟨⟨false,10964102⟩,⟨false,11032182⟩⟩,
        ⟨⟨true,1148727⟩,⟨true,1140167⟩⟩, ⟨⟨false,119424⟩,⟨false,120964⟩⟩,
        ⟨⟨true,13054⟩,⟨true,12320⟩⟩, ⟨⟨false,1106⟩,⟨false,1749⟩⟩, ⟨⟨true,469⟩,⟨false,165⟩⟩], [
        ⟨⟨false,13477494171246⟩,⟨false,13490591897625⟩⟩,
        ⟨⟨true,1151122631238⟩,⟨true,1148864506380⟩⟩,
        ⟨⟨false,108447168253⟩,⟨false,108751269806⟩⟩,
        ⟨⟨true,10580043808⟩,⟨true,10541588258⟩⟩, ⟨⟨false,1053935169⟩,⟨false,1058652762⟩⟩,
        ⟨⟨true,107599355⟩,⟨true,107030168⟩⟩, ⟨⟨false,11024200⟩,⟨false,11092565⟩⟩,
        ⟨⟨true,1155115⟩,⟨true,1146512⟩⟩, ⟨⟨false,120101⟩,⟨false,121645⟩⟩,
        ⟨⟨true,13130⟩,⟨true,12393⟩⟩, ⟨⟨false,1115⟩,⟨false,1755⟩⟩, ⟨⟨true,469⟩,⟨false,164⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13484927467358⟩,⟨false,13498032550750⟩⟩, [
        ⟨⟨false,13430725536342⟩,⟨false,13443852834552⟩⟩,
        ⟨⟨true,1145271337937⟩,⟨true,1143014799379⟩⟩,
        ⟨⟨false,107966758689⟩,⟨false,108270258816⟩⟩,
        ⟨⟨true,10522830911⟩,⟨true,10484482061⟩⟩, ⟨⟨false,1048718396⟩,⟨false,1053420262⟩⟩,
        ⟨⟨true,107001444⟩,⟨true,106434352⟩⟩, ⟨⟨false,10965914⟩,⟨false,11034051⟩⟩,
        ⟨⟨true,1148603⟩,⟨true,1139995⟩⟩, ⟨⟨false,119410⟩,⟨false,120998⟩⟩,
        ⟨⟨true,13070⟩,⟨true,12288⟩⟩, ⟨⟨false,1090⟩,⟨false,1781⟩⟩, ⟨⟨true,485⟩,⟨false,197⟩⟩], [
        ⟨⟨false,13484927467358⟩,⟨false,13498032550750⟩⟩,
        ⟨⟨true,1150537848329⟩,⟨true,1148278657543⟩⟩,
        ⟨⟨false,108493306604⟩,⟨false,108797533093⟩⟩,
        ⟨⟨true,10576393008⟩,⟨true,10537924185⟩⟩, ⟨⟨false,1054224880⟩,⟨false,1058943815⟩⟩,
        ⟨⟨true,107576321⟩,⟨true,107006961⟩⟩, ⟨⟨false,11026016⟩,⟨false,11094443⟩⟩,
        ⟨⟨true,1154991⟩,⟨true,1146340⟩⟩, ⟨⟨false,120087⟩,⟨false,121679⟩⟩,
        ⟨⟨true,13146⟩,⟨true,12361⟩⟩, ⟨⟨false,1099⟩,⟨false,1787⟩⟩, ⟨⟨true,485⟩,⟨false,196⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13489176651570⟩,⟨false,13502286706886⟩⟩, [
        ⟨⟨false,13434956093752⟩,⟨false,13448088373563⟩⟩,
        ⟨⟨true,1144875511454⟩,⟨true,1142618212095⟩⟩,
        ⟨⟨false,108003870443⟩,⟨false,108307470255⟩⟩,
        ⟨⟨true,10519344250⟩,⟨true,10480983137⟩⟩, ⟨⟨false,1049046641⟩,⟨false,1053749958⟩⟩,
        ⟨⟨true,106970498⟩,⟨true,106403201⟩⟩, ⟨⟨false,10968818⟩,⟨false,11037021⟩⟩,
        ⟨⟨true,1148350⟩,⟨true,1139692⟩⟩, ⟨⟨false,119413⟩,⟨false,121049⟩⟩,
        ⟨⟨true,13086⟩,⟨true,12256⟩⟩, ⟨⟨false,1074⟩,⟨false,1813⟩⟩, ⟨⟨true,501⟩,⟨false,229⟩⟩], [
        ⟨⟨false,13489176651570⟩,⟨false,13502286706886⟩⟩,
        ⟨⟨true,1150140271788⟩,⟨true,1147880319755⟩⟩,
        ⟨⟨false,108530583124⟩,⟨false,108834909476⟩⟩,
        ⟨⟨true,10572890802⟩,⟨true,10534409687⟩⟩, ⟨⟨false,1054554595⟩,⟨false,1059274986⟩⟩,
        ⟨⟨true,107545235⟩,⟨true,106975672⟩⟩, ⟨⟨false,11028932⟩,⟨false,11097425⟩⟩,
        ⟨⟨true,1154736⟩,⟨true,1146036⟩⟩, ⟨⟨false,120090⟩,⟨false,121730⟩⟩,
        ⟨⟨true,13162⟩,⟨true,12329⟩⟩, ⟨⟨false,1083⟩,⟨false,1819⟩⟩, ⟨⟨true,501⟩,⟨false,228⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13491585601907⟩,⟨false,13504698921056⟩⟩, [
        ⟨⟨false,13437350855234⟩,⟨false,13450486401513⟩⟩,
        ⟨⟨true,1144615603421⟩,⟨true,1142357772459⟩⟩,
        ⟨⟨false,108032122648⟩,⟨false,108335799872⟩⟩,
        ⟨⟨true,10516268467⟩,⟨true,10477896652⟩⟩, ⟨⟨false,1049382007⟩,⟨false,1054086774⟩⟩,
        ⟨⟨true,106933892⟩,⟨true,106366369⟩⟩, ⟨⟨false,10972799⟩,⟨false,11041075⟩⟩,
        ⟨⟨true,1147934⟩,⟨true,1139228⟩⟩, ⟨⟨false,119437⟩,⟨false,121121⟩⟩,
        ⟨⟨true,13102⟩,⟨true,12224⟩⟩, ⟨⟨false,1058⟩,⟨false,1845⟩⟩, ⟨⟨true,517⟩,⟨false,261⟩⟩], [
        ⟨⟨false,13491585601907⟩,⟨false,13504698921056⟩⟩,
        ⟨⟨true,1149878818996⟩,⟨true,1147618334554⟩⟩,
        ⟨⟨false,108559003770⟩,⟨false,108863407743⟩⟩,
        ⟨⟨true,10569796625⟩,⟨true,10531304770⟩⟩, ⟨⟨false,1054891972⟩,⟨false,1059613817⟩⟩,
        ⟨⟨true,107508409⟩,⟨true,106938621⟩⟩, ⟨⟨false,11032940⟩,⟨false,11101501⟩⟩,
        ⟨⟨true,1154320⟩,⟨true,1145567⟩⟩, ⟨⟨false,120114⟩,⟨false,121802⟩⟩,
        ⟨⟨true,13178⟩,⟨true,12297⟩⟩, ⟨⟨false,1067⟩,⟨false,1851⟩⟩, ⟨⟨true,517⟩,⟨false,260⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,863901993253⟩,⟨false,873719061358⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,863901993253⟩,⟨false,873719061358⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z100B0
