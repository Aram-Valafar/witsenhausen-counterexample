import Discharge.CalEarly.P3Z109D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z109B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z109D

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

private def midA : Iv := ⟨⟨false,22780740283692⟩,⟨false,22782780590321⟩⟩
private def halfA : Iv := ⟨⟨false,4018073238267⟩,⟨false,4018136740864⟩⟩
private def midB : Iv := ⟨⟨false,30785434375187⟩,⟨false,30786486279800⟩⟩
private def halfB : Iv := ⟨⟨false,3985568948616⟩,⟨false,3986620853229⟩⟩
private def midDiff : Iv := ⟨⟨true,8004694091498⟩,⟨true,8003705689476⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143187562697⟩,⟨true,4143127725158⟩⟩,
    ⟨⟨false,132091654873⟩,⟨false,132092587645⟩⟩, ⟨⟨false,1184020437⟩,⟨false,1184111421⟩⟩,
    ⟨⟨true,13608987⟩,⟨true,13608847⟩⟩, ⟨⟨true,1051942⟩,⟨true,1051848⟩⟩,
    ⟨⟨false,10858⟩,⟨false,10863⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143131200552⟩,⟨false,4143184122974⟩⟩,
    ⟨⟨false,126388457511⟩,⟨false,126424504557⟩⟩, ⟨⟨false,1355862690⟩,⟨false,1356538843⟩⟩,
    ⟨⟨true,10632281⟩,⟨true,10619131⟩⟩, ⟨⟨true,1126617⟩,⟨true,1125300⟩⟩,
    ⟨⟨false,3486⟩,⟨false,3511⟩⟩, ⟨⟨false,1589⟩,⟨false,1598⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1865979872391⟩,⟨false,1866596464170⟩⟩, [
        ⟨⟨false,1854248689985⟩,⟨false,1854872178996⟩⟩,
        ⟨⟨true,208180755690⟩,⟨true,208002623056⟩⟩,
        ⟨⟨false,23365016049⟩,⟨false,23397414771⟩⟩, ⟨⟨true,2633243099⟩,⟨true,2628178410⟩⟩,
        ⟨⟨false,296025559⟩,⟨false,296759077⟩⟩, ⟨⟨true,33488871⟩,⟨true,33387376⟩⟩,
        ⟨⟨false,3770557⟩,⟨false,3784200⟩⟩, ⟨⟨true,428182⟩,⟨true,426360⟩⟩,
        ⟨⟨false,48260⟩,⟨false,48525⟩⟩, ⟨⟨true,5527⟩,⟨true,5450⟩⟩,
        ⟨⟨false,597⟩,⟨false,651⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1865979872391⟩,⟨false,1866596464170⟩⟩,
        ⟨⟨true,209500268151⟩,⟨true,209322197672⟩⟩,
        ⟨⟨false,23513647855⟩,⟨false,23546121454⟩⟩, ⟨⟨true,2650024596⟩,⟨true,2644942052⟩⟩,
        ⟨⟨false,297918756⟩,⟨false,298655374⟩⟩, ⟨⟨true,33703429⟩,⟨true,33601465⟩⟩,
        ⟨⟨false,3794791⟩,⟨false,3808512⟩⟩, ⟨⟨true,430941⟩,⟨true,429111⟩⟩,
        ⟨⟨false,48572⟩,⟨false,48840⟩⟩, ⟨⟨true,5562⟩,⟨true,5485⟩⟩,
        ⟨⟨false,602⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3221054097158⟩,⟨false,3222066808681⟩⟩, [
        ⟨⟨false,3202858319939⟩,⟨false,3203882816905⟩⟩,
        ⟨⟨true,339991727250⟩,⟨true,339695810209⟩⟩,
        ⟨⟨false,36248540974⟩,⟨false,36300323999⟩⟩, ⟨⟨true,3898606844⟩,⟨true,3890855063⟩⟩,
        ⟨⟨false,419998167⟩,⟨false,421074503⟩⟩, ⟨⟨true,45723919⟩,⟨true,45580743⟩⟩,
        ⟨⟨false,4971904⟩,⟨false,4990481⟩⟩, ⟨⟨true,547331⟩,⟨true,544908⟩⟩,
        ⟨⟨false,59960⟩,⟨false,60330⟩⟩, ⟨⟨true,6719⟩,⟨true,6586⟩⟩,
        ⟨⟨false,687⟩,⟨false,791⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3221054097158⟩,⟨false,3222066808681⟩⟩,
        ⟨⟨true,341944737059⟩,⟨true,341648965596⟩⟩,
        ⟨⟨false,36459379725⟩,⟨false,36511269096⟩⟩, ⟨⟨true,3921513856⟩,⟨true,3913737141⟩⟩,
        ⟨⟨false,422494191⟩,⟨false,423574727⟩⟩, ⟨⟨true,45998120⟩,⟨true,45854330⟩⟩,
        ⟨⟨false,5002021⟩,⟨false,5020695⟩⟩, ⟨⟨true,550673⟩,⟨true,548244⟩⟩,
        ⟨⟨false,60329⟩,⟨false,60706⟩⟩, ⟨⟨true,6758⟩,⟨true,6629⟩⟩,
        ⟨⟨false,692⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4196934750954⟩,⟨false,4198195585155⟩⟩, [
        ⟨⟨false,4175365760509⟩,⟨false,4176641651799⟩⟩,
        ⟨⟨true,420841526907⟩,⟨true,420468060914⟩⟩,
        ⟨⟨false,42974270250⟩,⟨false,43037349123⟩⟩, ⟨⟨true,4461411696⟩,⟨true,4452302923⟩⟩,
        ⟨⟨false,466982614⟩,⟨false,468208040⟩⟩, ⟨⟨true,49680915⟩,⟨true,49522150⟩⟩,
        ⟨⟨false,5303312⟩,⟨false,5323491⟩⟩, ⟨⟨true,575436⟩,⟨true,572825⟩⟩,
        ⟨⟨false,62296⟩,⟨false,62728⟩⟩, ⟨⟨true,6945⟩,⟨true,6763⟩⟩,
        ⟨⟨false,680⟩,⟨false,833⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4196934750954⟩,⟨false,4198195585155⟩⟩,
        ⟨⟨true,423076061552⟩,⟨true,422702805958⟩⟩,
        ⟨⟨false,43208673840⟩,⟨false,43271871477⟩⟩, ⟨⟨true,4486298093⟩,⟨true,4477161819⟩⟩,
        ⟨⟨false,469644864⟩,⟨false,470874840⟩⟩, ⟨⟨true,49969164⟩,⟨true,49809747⟩⟩,
        ⟨⟨false,5334611⟩,⟨false,5354892⟩⟩, ⟨⟨true,578876⟩,⟨true,576260⟩⟩,
        ⟨⟨false,62674⟩,⟨false,63111⟩⟩, ⟨⟨true,6984⟩,⟨true,6807⟩⟩,
        ⟨⟨false,685⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4893894706400⟩,⟨false,4895306247247⟩⟩, [
        ⟨⟨false,4870688869671⟩,⟨false,4872117527806⟩⟩,
        ⟨⟨true,468445834351⟩,⟨true,468021394209⟩⟩,
        ⟨⟨false,46238821223⟩,⟨false,46308264393⟩⟩, ⟨⟨true,4687001959⟩,⟨true,4677251447⟩⟩,
        ⟨⟨false,482539490⟩,⟨false,483823780⟩⟩, ⟨⟨true,50765737⟩,⟨true,50601825⟩⟩,
        ⟨⟨false,5378487⟩,⟨false,5399129⟩⟩, ⟨⟨true,580747⟩,⟨true,578056⟩⟩,
        ⟨⟨false,62642⟩,⟨false,63124⟩⟩, ⟨⟨true,6994⟩,⟨true,6764⟩⟩,
        ⟨⟨false,664⟩,⟨false,865⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4893894706400⟩,⟨false,4895306247247⟩⟩,
        ⟨⟨true,470793119241⟩,⟨true,470368929003⟩⟩,
        ⟨⟨false,46481025119⟩,⟨false,46550591595⟩⟩, ⟨⟨true,4712430552⟩,⟨true,4702651711⟩⟩,
        ⟨⟨false,485239441⟩,⟨false,486528379⟩⟩, ⟨⟨true,51056629⟩,⟨true,50892060⟩⟩,
        ⟨⟨false,5409968⟩,⟨false,5430715⟩⟩, ⟨⟨true,584200⟩,⟨true,581508⟩⟩,
        ⟨⟨false,63020⟩,⟨false,63508⟩⟩, ⟨⟨true,7033⟩,⟨true,6808⟩⟩,
        ⟨⟨false,669⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5387518898938⟩,⟨false,5389018433540⟩⟩, [
        ⟨⟨false,5363597138714⟩,⟨false,5365114993576⟩⟩,
        ⟨⟨true,494926477913⟩,⟨true,494468516955⟩⟩,
        ⟨⟨false,47666694915⟩,⟨false,47739554366⟩⟩, ⟨⟨true,4764835367⟩,⟨true,4754808985⟩⟩,
        ⟨⟨false,486776780⟩,⟨false,488081268⟩⟩, ⟨⟨true,50999954⟩,⟨true,50834608⟩⟩,
        ⟨⟨false,5391330⟩,⟨false,5412098⟩⟩, ⟨⟨true,581490⟩,⟨true,578745⟩⟩,
        ⟨⟨false,62657⟩,⟨false,63188⟩⟩, ⟨⟨true,7026⟩,⟨true,6748⟩⟩,
        ⟨⟨false,648⟩,⟨false,897⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5387518898938⟩,⟨false,5389018433540⟩⟩,
        ⟨⟨true,497312629916⟩,⟨true,496854938426⟩⟩,
        ⟨⟨false,47911023360⟩,⟨false,47984007625⟩⟩, ⟨⟨true,4790380912⟩,⟨true,4780325976⟩⟩,
        ⟨⟨false,489483175⟩,⟨false,490792339⟩⟩, ⟨⟨true,51291202⟩,⟨true,51125201⟩⟩,
        ⟨⟨false,5422831⟩,⟨false,5443704⟩⟩, ⟨⟨true,584946⟩,⟨true,582197⟩⟩,
        ⟨⟨false,63035⟩,⟨false,63572⟩⟩, ⟨⟨true,7065⟩,⟨true,6792⟩⟩,
        ⟨⟨false,653⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5734225842045⟩,⟨false,5735774031475⟩⟩, [
        ⟨⟨false,5710038638834⟩,⟨false,5711605779426⟩⟩,
        ⟨⟨true,508408207313⟩,⟨true,507928132345⟩⟩,
        ⟨⟨false,48195889089⟩,⟨false,48270446102⟩⟩, ⟨⟨true,4785981000⟩,⟨true,4775852799⟩⟩,
        ⟨⟨false,487622554⟩,⟨false,488932601⟩⟩, ⟨⟨true,51034583⟩,⟨true,50868925⟩⟩,
        ⟨⟨false,5392714⟩,⟨false,5413541⟩⟩, ⟨⟨true,581574⟩,⟨true,578780⟩⟩,
        ⟨⟨false,62641⟩,⟨false,63220⟩⟩, ⟨⟨true,7058⟩,⟨true,6732⟩⟩,
        ⟨⟨false,632⟩,⟨false,929⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5734225842045⟩,⟨false,5735774031475⟩⟩,
        ⟨⟨true,510804907235⟩,⟨true,510325109201⟩⟩,
        ⟨⟨false,48440641770⟩,⟨false,48515324026⟩⟩, ⟨⟨true,4811543817⟩,⟨true,4801387012⟩⟩,
        ⟨⟨false,490329652⟩,⟨false,491644381⟩⟩, ⟨⟨true,51325864⟩,⟨true,51159547⟩⟩,
        ⟨⟨false,5424217⟩,⟨false,5445148⟩⟩, ⟨⟨true,585030⟩,⟨true,582232⟩⟩,
        ⟨⟨false,63019⟩,⟨false,63604⟩⟩, ⟨⟨true,7097⟩,⟨true,6776⟩⟩,
        ⟨⟨false,637⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5975719724025⟩,⟨false,5977292655696⟩⟩, [
        ⟨⟨false,5951460582739⟩,⟨false,5953052738161⟩⟩,
        ⟨⟨true,514211715233⟩,⟨true,513716963512⟩⟩,
        ⟨⟨false,48339105282⟩,⟨false,48414389334⟩⟩, ⟨⟨true,4789652292⟩,⟨true,4779495904⟩⟩,
        ⟨⟨false,487717469⟩,⟨false,489028546⟩⟩, ⟨⟨true,51037163⟩,⟨true,50871429⟩⟩,
        ⟨⟨false,5392758⟩,⟨false,5413633⟩⟩, ⟨⟨true,581606⟩,⟨true,578764⟩⟩,
        ⟨⟨false,62625⟩,⟨false,63252⟩⟩, ⟨⟨true,7090⟩,⟨true,6716⟩⟩,
        ⟨⟨false,616⟩,⟨false,961⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5975719724025⟩,⟨false,5977292655696⟩⟩,
        ⟨⟨true,516610243188⟩,⟨true,516115770152⟩⟩,
        ⟨⟨false,48583905641⟩,⟨false,48659315028⟩⟩, ⟨⟨true,4815216385⟩,⟨true,4805031382⟩⟩,
        ⟨⟨false,490424601⟩,⟨false,491740360⟩⟩, ⟨⟨true,51328446⟩,⟨true,51162051⟩⟩,
        ⟨⟨false,5424261⟩,⟨false,5445240⟩⟩, ⟨⟨true,585062⟩,⟨true,582216⟩⟩,
        ⟨⟨false,63003⟩,⟨false,63636⟩⟩, ⟨⟨true,7129⟩,⟨true,6760⟩⟩,
        ⟨⟨false,621⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6142531696356⟩,⟨false,6144115407898⟩⟩, [
        ⟨⟨false,6118264123306⟩,⟨false,6119867123585⟩⟩,
        ⟨⟨true,515728909960⟩,⟨true,515224334305⟩⟩,
        ⟨⟨false,48355801797⟩,⟨false,48431288617⟩⟩, ⟨⟨true,4789860667⟩,⟨true,4779700573⟩⟩,
        ⟨⟨false,487720111⟩,⟨false,489031286⟩⟩, ⟨⟨true,51037227⟩,⟨true,50871444⟩⟩,
        ⟨⟨false,5392742⟩,⟨false,5413665⟩⟩, ⟨⟨true,581638⟩,⟨true,578748⟩⟩,
        ⟨⟨false,62609⟩,⟨false,63284⟩⟩, ⟨⟨true,7122⟩,⟨true,6700⟩⟩,
        ⟨⟨false,600⟩,⟨false,993⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6142531696356⟩,⟨false,6144115407898⟩⟩,
        ⟨⟨true,518127541153⟩,⟨true,517623244230⟩⟩,
        ⟨⟨false,48600603495⟩,⟨false,48676215662⟩⟩, ⟨⟨true,4815424780⟩,⟨true,4805236066⟩⟩,
        ⟨⟨false,490427243⟩,⟨false,491743101⟩⟩, ⟨⟨true,51328510⟩,⟨true,51162066⟩⟩,
        ⟨⟨false,5424245⟩,⟨false,5445272⟩⟩, ⟨⟨true,585094⟩,⟨true,582200⟩⟩,
        ⟨⟨false,62987⟩,⟨false,63668⟩⟩, ⟨⟨true,7161⟩,⟨true,6744⟩⟩,
        ⟨⟨false,605⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6256797865754⟩,⟨false,6258388918661⟩⟩, [
        ⟨⟨false,6232527191939⟩,⟨false,6234137565603⟩⟩,
        ⟨⟨true,515053144656⟩,⟨true,514541912848⟩⟩,
        ⟨⟨false,48361927008⟩,⟨false,48437502125⟩⟩, ⟨⟨true,4789798063⟩,⟨true,4779636646⟩⟩,
        ⟨⟨false,487720779⟩,⟨false,489032016⟩⟩, ⟨⟨true,51037240⟩,⟨true,50871409⟩⟩,
        ⟨⟨false,5392726⟩,⟨false,5413697⟩⟩, ⟨⟨true,581655⟩,⟨true,578717⟩⟩,
        ⟨⟨false,62593⟩,⟨false,63316⟩⟩, ⟨⟨true,7139⟩,⟨true,6669⟩⟩,
        ⟨⟨false,584⟩,⟨false,1025⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6256797865754⟩,⟨false,6258388918661⟩⟩,
        ⟨⟨true,517451744067⟩,⟨true,516940791288⟩⟩,
        ⟨⟨false,48606729052⟩,⟨false,48682429520⟩⟩, ⟨⟨true,4815362173⟩,⟨true,4805172135⟩⟩,
        ⟨⟨false,490427911⟩,⟨false,491743831⟩⟩, ⟨⟨true,51328523⟩,⟨true,51162031⟩⟩,
        ⟨⟨false,5424229⟩,⟨false,5445304⟩⟩, ⟨⟨true,585111⟩,⟨true,582169⟩⟩,
        ⟨⟨false,62971⟩,⟨false,63700⟩⟩, ⟨⟨true,7178⟩,⟨true,6713⟩⟩,
        ⟨⟨false,589⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6334418352337⟩,⟨false,6336017672580⟩⟩, [
        ⟨⟨false,6310129757738⟩,⟨false,6311748486817⟩⟩,
        ⟨⟨true,513424195926⟩,⟨true,512908393616⟩⟩,
        ⟨⟨false,48397584125⟩,⟨false,48473342410⟩⟩, ⟨⟨true,4788987521⟩,⟨true,4778819749⟩⟩,
        ⟨⟨false,487739811⟩,⟨false,489051276⟩⟩, ⟨⟨true,51036803⟩,⟨true,50870919⟩⟩,
        ⟨⟨false,5392716⟩,⟨false,5413735⟩⟩, ⟨⟨true,581671⟩,⟨true,578685⟩⟩,
        ⟨⟨false,62577⟩,⟨false,63348⟩⟩, ⟨⟨true,7155⟩,⟨true,6637⟩⟩,
        ⟨⟨false,568⟩,⟨false,1057⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6334418352337⟩,⟨false,6336017672580⟩⟩,
        ⟨⟨true,515822387848⟩,⟨true,515306865714⟩⟩,
        ⟨⟨false,48642395743⟩,⟨false,48718279380⟩⟩, ⟨⟨true,4814551400⟩,⟨true,4804355003⟩⟩,
        ⟨⟨false,490446949⟩,⟨false,491763098⟩⟩, ⟨⟨true,51328086⟩,⟨true,51161541⟩⟩,
        ⟨⟨false,5424219⟩,⟨false,5445342⟩⟩, ⟨⟨true,585127⟩,⟨true,582137⟩⟩,
        ⟨⟨false,62955⟩,⟨false,63732⟩⟩, ⟨⟨true,7194⟩,⟨true,6681⟩⟩,
        ⟨⟨false,573⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6386707610923⟩,⟨false,6388314726658⟩⟩, [
        ⟨⟨false,6362384288078⟩,⟨false,6364010914716⟩⟩,
        ⟨⟨true,511536013810⟩,⟨true,511017038714⟩⟩,
        ⟨⟨false,48466805012⟩,⟨false,48542781738⟩⟩, ⟨⟨true,4786413986⟩,⟨true,4776234296⟩⟩,
        ⟨⟨false,487836767⟩,⟨false,489148870⟩⟩, ⟨⟨true,51033125⟩,⟨true,50867166⟩⟩,
        ⟨⟨false,5392835⟩,⟨false,5413904⟩⟩, ⟨⟨true,581687⟩,⟨true,578653⟩⟩,
        ⟨⟨false,62561⟩,⟨false,63380⟩⟩, ⟨⟨true,7171⟩,⟨true,6605⟩⟩,
        ⟨⟨false,552⟩,⟨false,1089⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6386707610923⟩,⟨false,6388314726658⟩⟩,
        ⟨⟨true,513932914589⟩,⟨true,513414221534⟩⟩,
        ⟨⟨false,48711665287⟩,⟨false,48787767359⟩⟩, ⟨⟨true,4811976007⟩,⟨true,4801767690⟩⟩,
        ⟨⟨false,490543976⟩,⟨false,491860761⟩⟩, ⟨⟨true,51324406⟩,⟨true,51157786⟩⟩,
        ⟨⟨false,5424338⟩,⟨false,5445511⟩⟩, ⟨⟨true,585143⟩,⟨true,582105⟩⟩,
        ⟨⟨false,62939⟩,⟨false,63764⟩⟩, ⟨⟨true,7210⟩,⟨true,6649⟩⟩,
        ⟨⟨false,557⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6421639818883⟩,⟨false,6423253640583⟩⟩, [
        ⟨⟨false,6397270048139⟩,⟨false,6398903474908⟩⟩,
        ⟨⟨true,509744850377⟩,⟨true,509223651810⟩⟩,
        ⟨⟨false,48559435706⟩,⟨false,48635627449⟩⟩, ⟨⟨true,4781588982⟩,⟨true,4771393162⟩⟩,
        ⟨⟨false,488089849⟩,⟨false,489403096⟩⟩, ⟨⟨true,51019782⟩,⟨true,50853702⟩⟩,
        ⟨⟨false,5393521⟩,⟨false,5414645⟩⟩, ⟨⟨true,581672⟩,⟨true,578590⟩⟩,
        ⟨⟨false,62545⟩,⟨false,63412⟩⟩, ⟨⟨true,7187⟩,⟨true,6573⟩⟩,
        ⟨⟨false,536⟩,⟨false,1121⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6421639818883⟩,⟨false,6423253640583⟩⟩,
        ⟨⟨true,512139331852⟩,⟨true,511618417521⟩⟩,
        ⟨⟨false,48804422893⟩,⟨false,48880739990⟩⟩, ⟨⟨true,4807144300⟩,⟨true,4796919845⟩⟩,
        ⟨⟨false,490797415⟩,⟨false,492115345⟩⟩, ⟨⟨true,51311042⟩,⟨true,51144303⟩⟩,
        ⟨⟨false,5425025⟩,⟨false,5446253⟩⟩, ⟨⟨true,585128⟩,⟨true,582042⟩⟩,
        ⟨⟨false,62923⟩,⟨false,63796⟩⟩, ⟨⟨true,7226⟩,⟨true,6617⟩⟩,
        ⟨⟨false,541⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6444782678398⟩,⟨false,6446401942607⟩⟩, [
        ⟨⟨false,6420361302083⟩,⟨false,6422000248521⟩⟩,
        ⟨⟨true,508206550652⟩,⟨true,507683782640⟩⟩,
        ⟨⟨false,48662356513⟩,⟨false,48738740682⟩⟩, ⟨⟨true,4774673060⟩,⟨true,4764458670⟩⟩,
        ⟨⟨false,488556560⟩,⟨false,489871462⟩⟩, ⟨⟨true,50988174⟩,⟨true,50821911⟩⟩,
        ⟨⟨false,5395647⟩,⟨false,5416833⟩⟩, ⟨⟨true,581550⟩,⟨true,578419⟩⟩,
        ⟨⟨false,62531⟩,⟨false,63446⟩⟩, ⟨⟨true,7203⟩,⟨true,6541⟩⟩,
        ⟨⟨false,520⟩,⟨false,1153⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6444782678398⟩,⟨false,6446401942607⟩⟩,
        ⟨⟨true,510597564506⟩,⟨true,510075082842⟩⟩,
        ⟨⟨false,48907577721⟩,⟨false,48984087282⟩⟩, ⟨⟨true,4800212518⟩,⟨true,4789969478⟩⟩,
        ⟨⟨false,491265206⟩,⟨false,492584792⟩⟩, ⟨⟨true,51279360⟩,⟨true,51112439⟩⟩,
        ⟨⟨false,5427160⟩,⟨false,5448445⟩⟩, ⟨⟨true,585006⟩,⟨true,581871⟩⟩,
        ⟨⟨false,62909⟩,⟨false,63830⟩⟩, ⟨⟨true,7242⟩,⟨true,6585⟩⟩,
        ⟨⟨false,525⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6459987643552⟩,⟨false,6461611145122⟩⟩, [
        ⟨⟨false,6435515071051⟩,⟨false,6437158313146⟩⟩,
        ⟨⟨true,506964593154⟩,⟨true,506440701163⟩⟩,
        ⟨⟨false,48764434806⟩,⟨false,48840981853⟩⟩, ⟨⟨true,4766258764⟩,⟨true,4756025253⟩⟩,
        ⟨⟨false,489252142⟩,⟨false,490569105⟩⟩, ⟨⟨true,50930531⟩,⟨true,50764015⟩⟩,
        ⟨⟨false,5400417⟩,⟨false,5421671⟩⟩, ⟨⟨true,581175⟩,⟨true,577994⟩⟩,
        ⟨⟨false,62541⟩,⟨false,63504⟩⟩, ⟨⟨true,7219⟩,⟨true,6509⟩⟩,
        ⟨⟨false,504⟩,⟨false,1185⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6459987643552⟩,⟨false,6461611145122⟩⟩,
        ⟨⟨true,509351386858⟩,⟨true,508827783202⟩⟩,
        ⟨⟨false,49010004884⟩,⟨false,49086677401⟩⟩, ⟨⟨true,4791769296⟩,⟨true,4781507112⟩⟩,
        ⟨⟨false,491963194⟩,⟨false,493284843⟩⟩, ⟨⟨true,51221516⟩,⟨true,51054341⟩⟩,
        ⟨⟨false,5431948⟩,⟨false,5453302⟩⟩, ⟨⟨true,584629⟩,⟨true,581445⟩⟩,
        ⟨⟨false,62919⟩,⟨false,63888⟩⟩, ⟨⟨true,7258⟩,⟨true,6553⟩⟩,
        ⟨⟨false,509⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6469894394989⟩,⟨false,6471521091571⟩⟩, [
        ⟨⟨false,6445374831583⟩,⟨false,6447021309968⟩⟩,
        ⟨⟨true,506004658955⟩,⟨true,505479949434⟩⟩,
        ⟨⟨false,48858084054⟩,⟨false,48934763968⟩⟩, ⟨⟨true,4757103685⟩,⟨true,4746851870⟩⟩,
        ⟨⟨false,490148986⟩,⟨false,491468259⟩⟩, ⟨⟨true,50842515⟩,⟨true,50675681⟩⟩,
        ⟨⟨false,5409052⟩,⟨false,5430387⟩⟩, ⟨⟨true,580346⟩,⟨true,577113⟩⟩,
        ⟨⟨false,62602⟩,⟨false,63613⟩⟩, ⟨⟨true,7235⟩,⟨true,6477⟩⟩,
        ⟨⟨false,488⟩,⟨false,1217⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6469894394989⟩,⟨false,6471521091571⟩⟩,
        ⟨⟨true,508386858762⟩,⟨true,507862439067⟩⟩,
        ⟨⟨false,49104104149⟩,⟨false,49180909669⟩⟩, ⟨⟨true,4782570041⟩,⟨true,4772289516⟩⟩,
        ⟨⟨false,492864382⟩,⟨false,494188349⟩⟩, ⟨⟨true,51133072⟩,⟨true,50965578⟩⟩,
        ⟨⟨false,5440625⟩,⟨false,5462060⟩⟩, ⟨⟨true,583796⟩,⟨true,580562⟩⟩,
        ⟨⟨false,62980⟩,⟨false,63997⟩⟩, ⟨⟨true,7274⟩,⟨true,6521⟩⟩,
        ⟨⟨false,493⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6476295493784⟩,⟨false,6477924537315⟩⟩, [
        ⟨⟨false,6451735216473⟩,⟨false,6453384069317⟩⟩,
        ⟨⟨true,505287059285⟩,⟨true,504761757453⟩⟩,
        ⟨⟨false,48939170751⟩,⟨false,49015956101⟩⟩, ⟨⟨true,4747927032⟩,⟨true,4737658623⟩⟩,
        ⟨⟨false,491189118⟩,⟨false,492510822⟩⟩, ⟨⟨true,50724455⟩,⟨true,50557249⟩⟩,
        ⟨⟨false,5422454⟩,⟨false,5443881⟩⟩, ⟨⟨true,578842⟩,⟨true,575556⟩⟩,
        ⟨⟨false,62751⟩,⟨false,63811⟩⟩, ⟨⟨true,7239⟩,⟨true,6433⟩⟩,
        ⟨⟨false,472⟩,⟨false,1249⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6476295493784⟩,⟨false,6477924537315⟩⟩,
        ⟨⟨true,507664651342⟩,⟨true,507139640262⟩⟩,
        ⟨⟨false,49185713118⟩,⟨false,49262624245⟩⟩, ⟨⟨true,4773334099⟩,⟨true,4763036930⟩⟩,
        ⟨⟨false,493911256⟩,⟨false,495237662⟩⟩, ⟨⟨true,51014248⟩,⟨true,50846376⟩⟩,
        ⟨⟨false,5454113⟩,⟨false,5475642⟩⟩, ⟨⟨true,582279⟩,⟨true,578994⟩⟩,
        ⟨⟨false,63130⟩,⟨false,64199⟩⟩, ⟨⟨true,7278⟩,⟨true,6477⟩⟩,
        ⟨⟨false,477⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4944338518098⟩,⟨false,4950291469244⟩⟩, [
        ⟨⟨false,4915887920614⟩,⟨false,4921846223168⟩⟩,
        ⟨⟨true,528422502076⟩,⟨true,527371160119⟩⟩,
        ⟨⟨false,56652210230⟩,⟨false,56810024494⟩⟩, ⟨⟨true,6115800555⟩,⟨true,6093932315⟩⟩,
        ⟨⟨false,656375000⟩,⟨false,659264542⟩⟩, ⟨⟨true,71160151⟩,⟨true,70790103⟩⟩,
        ⟨⟨false,7644522⟩,⟨false,7690901⟩⟩, ⟨⟨true,832299⟩,⟨true,826550⟩⟩,
        ⟨⟨false,89466⟩,⟨false,90199⟩⟩, ⟨⟨true,9804⟩,⟨true,9678⟩⟩,
        ⟨⟨false,1024⟩,⟨false,1088⟩⟩, ⟨⟨true,141⟩,⟨true,89⟩⟩], [
        ⟨⟨false,4944338518098⟩,⟨false,4950291469244⟩⟩,
        ⟨⟨true,531484758253⟩,⟨true,530431540165⟩⟩,
        ⟨⟨false,56981844985⟩,⟨false,57140128897⟩⟩, ⟨⟨true,6151431855⟩,⟨true,6129483726⟩⟩,
        ⟨⟨false,660214183⟩,⟨false,663115548⟩⟩, ⟨⟨true,71576897⟩,⟨true,71205217⟩⟩,
        ⟨⟨false,7689462⟩,⟨false,7736059⟩⟩, ⟨⟨true,837196⟩,⟨true,831421⟩⟩,
        ⟨⟨false,89991⟩,⟨false,90730⟩⟩, ⟨⟨true,9862⟩,⟨true,9734⟩⟩,
        ⟨⟨false,1032⟩,⟨false,1097⟩⟩, ⟨⟨true,142⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8098061295036⟩,⟨false,8107341704166⟩⟩, [
        ⟨⟨false,8055817573837⟩,⟨false,8065109483948⟩⟩,
        ⟨⟨true,822469819811⟩,⟨true,820857092399⟩⟩,
        ⟨⟨false,84133376723⟩,⟨false,84367526340⟩⟩, ⟨⟨true,8703054975⟩,⟨true,8671760653⟩⟩,
        ⟨⟨false,898607681⟩,⟨false,902599299⟩⟩, ⟨⟨true,94085859⟩,⟨true,93591357⟩⟩,
        ⟨⟨false,9794411⟩,⟨false,9854538⟩⟩, ⟨⟨true,1036847⟩,⟨true,1029581⟩⟩,
        ⟨⟨false,108654⟩,⟨false,109582⟩⟩, ⟨⟨true,11665⟩,⟨true,11474⟩⟩,
        ⟨⟨false,1170⟩,⟨false,1288⟩⟩, ⟨⟨true,183⟩,⟨true,80⟩⟩], [
        ⟨⟨false,8098061295036⟩,⟨false,8107341704166⟩⟩,
        ⟨⟨true,826826486133⟩,⟨true,825211324299⟩⟩,
        ⟨⟨false,84584592686⟩,⟨false,84819372742⟩⟩, ⟨⟨true,8750156246⟩,⟨true,8718756538⟩⟩,
        ⟨⟨false,903525957⟩,⟨false,907532797⟩⟩, ⟨⟨true,94604940⟩,⟨true,94108383⟩⟩,
        ⟨⟨false,9848989⟩,⟨false,9909383⟩⟩, ⟨⟨true,1042666⟩,⟨true,1035366⟩⟩,
        ⟨⟨false,109268⟩,⟨false,110201⟩⟩, ⟨⟨true,11732⟩,⟨true,11537⟩⟩,
        ⟨⟨false,1179⟩,⟨false,1299⟩⟩, ⟨⟨true,184⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10093203072103⟩,⟨false,10104291580051⟩⟩, [
        ⟨⟨false,10044624629752⟩,⟨false,10055729355349⟩⟩,
        ⟨⟨true,981032808615⟩,⟨true,979125863554⟩⟩,
        ⟨⟨false,96759967046⟩,⟨false,97029785924⟩⟩, ⟨⟨true,9716731727⟩,⟨true,9681590327⟩⟩,
        ⟨⟨false,979565984⟩,⟨false,983947306⟩⟩, ⟨⟨true,100629690⟩,⟨true,100097182⟩⟩,
        ⟨⟨false,10318416⟩,⟨false,10382181⟩⟩, ⟨⟨true,1079503⟩,⟨true,1071869⟩⟩,
        ⟨⟨false,112054⟩,⟨false,113060⟩⟩, ⟨⟨true,11970⟩,⟨true,11728⟩⟩,
        ⟨⟨false,1167⟩,⟨false,1335⟩⟩, ⟨⟨true,215⟩,⟨true,64⟩⟩], [
        ⟨⟨false,10093203072103⟩,⟨false,10104291580051⟩⟩,
        ⟨⟨true,985896227900⟩,⟨true,983986727121⟩⟩,
        ⟨⟨false,97251800080⟩,⟨false,97522299824⟩⟩, ⟨⟨true,9767104410⟩,⟨true,9731850238⟩⟩,
        ⟨⟨false,984747169⟩,⟨false,989144577⟩⟩, ⟨⟨true,101170086⟩,⟨true,100635437⟩⟩,
        ⟨⟨false,10374711⟩,⟨false,10438752⟩⟩, ⟨⟨true,1085465⟩,⟨true,1077794⟩⟩,
        ⟨⟨false,112679⟩,⟨false,113689⟩⟩, ⟨⟨true,12038⟩,⟨true,11791⟩⟩,
        ⟨⟨false,1176⟩,⟨false,1346⟩⟩, ⟨⟨true,216⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11345072230764⟩,⟨false,11357109003299⟩⟩, [
        ⟨⟨false,11293786542131⟩,⟨false,11305842553148⟩⟩,
        ⟨⟨true,1063143863080⟩,⟨true,1061085115068⟩⟩,
        ⟨⟨false,102157493801⟩,⟨false,102443338083⟩⟩,
        ⟨⟨true,10074957744⟩,⟨true,10038349184⟩⟩, ⟨⟨false,1003230485⟩,⟨false,1007736852⟩⟩,
        ⟨⟨true,102215052⟩,⟨true,101672301⟩⟩, ⟨⟨false,10423594⟩,⟨false,10488200⟩⟩,
        ⟨⟨true,1086633⟩,⟨true,1078897⟩⟩, ⟨⟨false,112503⟩,⟨false,113563⟩⟩,
        ⟨⟨true,12027⟩,⟨true,11735⟩⟩, ⟨⟨false,1151⟩,⟨false,1367⟩⟩, ⟨⟨true,247⟩,⟨true,48⟩⟩], [
        ⟨⟨false,11345072230764⟩,⟨false,11357109003299⟩⟩,
        ⟨⟨true,1068186228532⟩,⟨true,1066124919637⟩⟩,
        ⟨⟨false,102661196411⟩,⟨false,102947735786⟩⟩,
        ⟨⟨true,10126122376⟩,⟨true,10089399150⟩⟩, ⟨⟨false,1008464434⟩,⟨false,1012987075⟩⟩,
        ⟨⟨true,102759000⟩,⟨true,102214090⟩⟩, ⟨⟨false,10480125⟩,⟨false,10545012⟩⟩,
        ⟨⟨true,1092611⟩,⟨true,1084839⟩⟩, ⟨⟨false,113128⟩,⟨false,114193⟩⟩,
        ⟨⟨true,12095⟩,⟨true,11798⟩⟩, ⟨⟨false,1160⟩,⟨false,1378⟩⟩, ⟨⟨true,248⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12124146832936⟩,⟨false,12136657885444⟩⟩, [
        ⟨⟨false,12071817228267⟩,⟨false,12084349194233⟩⟩,
        ⟨⟨true,1103339648638⟩,⟨true,1101203678819⟩⟩,
        ⟨⟨false,104238810996⟩,⟨false,104531477543⟩⟩,
        ⟨⟨true,10184080874⟩,⟨true,10146964922⟩⟩, ⟨⟨false,1008930959⟩,⟨false,1013472164⟩⟩,
        ⟨⟨true,102518156⟩,⟨true,101973093⟩⟩, ⟨⟨false,10439532⟩,⟨false,10504317⟩⟩,
        ⟨⟨true,1087516⟩,⟨true,1079725⟩⟩, ⟨⟨false,112524⟩,⟨false,113633⟩⟩,
        ⟨⟨true,12059⟩,⟨true,11719⟩⟩, ⟨⟨false,1135⟩,⟨false,1399⟩⟩, ⟨⟨true,279⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12124146832936⟩,⟨false,12136657885444⟩⟩,
        ⟨⟨true,1108436480894⟩,⟨true,1106297961306⟩⟩,
        ⟨⟨false,104745372784⟩,⟨false,105038737952⟩⟩,
        ⟨⟨true,10235396794⟩,⟨true,10198165760⟩⟩, ⟨⟨false,1014172911⟩,⟨false,1018730423⟩⟩,
        ⟨⟨true,103062534⟩,⟨true,102515308⟩⟩, ⟨⟨false,10496087⟩,⟨false,10561152⟩⟩,
        ⟨⟨true,1093495⟩,⟨true,1085668⟩⟩, ⟨⟨false,113149⟩,⟨false,114263⟩⟩,
        ⟨⟨true,12127⟩,⟨true,11782⟩⟩, ⟨⟨false,1144⟩,⟨false,1410⟩⟩, ⟨⟨true,280⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12605023916280⟩,⟨false,12617756236809⟩⟩, [
        ⟨⟨false,12552352401464⟩,⟨false,12565106433161⟩⟩,
        ⟨⟨true,1121369185090⟩,⟨true,1119194232906⟩⟩,
        ⟨⟨false,104920238674⟩,⟨false,105215588867⟩⟩,
        ⟨⟨true,10210328326⟩,⟨true,10173061589⟩⟩, ⟨⟨false,1009940743⟩,⟨false,1014489738⟩⟩,
        ⟨⟨true,102558002⟩,⟨true,102012525⟩⟩, ⟨⟨false,10441063⟩,⟨false,10505914⟩⟩,
        ⟨⟨true,1087603⟩,⟨true,1079764⟩⟩, ⟨⟨false,112508⟩,⟨false,113665⟩⟩,
        ⟨⟨true,12091⟩,⟨true,11703⟩⟩, ⟨⟨false,1119⟩,⟨false,1431⟩⟩, ⟨⟨true,311⟩,⟨true,16⟩⟩], [
        ⟨⟨false,12605023916280⟩,⟨false,12617756236809⟩⟩,
        ⟨⟨true,1126479105236⟩,⟨true,1124301609394⟩⟩,
        ⟨⟨false,105427307125⟩,⟨false,105723356678⟩⟩,
        ⟨⟨true,10261664108⟩,⟨true,10224282218⟩⟩, ⟨⟨false,1015183474⟩,⟨false,1019748779⟩⟩,
        ⟨⟨true,103102410⟩,⟨true,102554772⟩⟩, ⟨⟨false,10497620⟩,⟨false,10562749⟩⟩,
        ⟨⟨true,1093582⟩,⟨true,1085707⟩⟩, ⟨⟨false,113133⟩,⟨false,114295⟩⟩,
        ⟨⟨true,12159⟩,⟨true,11766⟩⟩, ⟨⟨false,1128⟩,⟨false,1442⟩⟩, ⟨⟨true,312⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12899414586314⟩,⟨false,12912238627592⟩⟩, [
        ⟨⟨false,12846660796349⟩,⟨false,12859506851577⟩⟩,
        ⟨⟨true,1128227119849⟩,⟨true,1126032401315⟩⟩,
        ⟨⟨false,105084003255⟩,⟨false,105380268512⟩⟩,
        ⟨⟨true,10214390566⟩,⟨true,10177089935⟩⟩, ⟨⟨false,1010042134⟩,⟨false,1014592314⟩⟩,
        ⟨⟨true,102560664⟩,⟨true,102015107⟩⟩, ⟨⟨false,10441106⟩,⟨false,10506006⟩⟩,
        ⟨⟨true,1087635⟩,⟨true,1079748⟩⟩, ⟨⟨false,112492⟩,⟨false,113697⟩⟩,
        ⟨⟨true,12123⟩,⟨true,11687⟩⟩, ⟨⟨false,1103⟩,⟨false,1463⟩⟩, ⟨⟨true,343⟩,⟨true,0⟩⟩], [
        ⟨⟨false,12899414586314⟩,⟨false,12912238627592⟩⟩,
        ⟨⟨true,1133339062225⟩,⟨true,1131141801496⟩⟩,
        ⟨⟨false,105591122648⟩,⟨false,105888087378⟩⟩,
        ⟨⟨true,10265727663⟩,⟨true,10228311872⟩⟩, ⟨⟨false,1015284897⟩,⟨false,1019851389⟩⟩,
        ⟨⟨true,103105072⟩,⟨true,102557354⟩⟩, ⟨⟨false,10497663⟩,⟨false,10562841⟩⟩,
        ⟨⟨true,1093614⟩,⟨true,1085691⟩⟩, ⟨⟨false,113117⟩,⟨false,114327⟩⟩,
        ⟨⟨true,12191⟩,⟨true,11750⟩⟩, ⟨⟨false,1112⟩,⟨false,1474⟩⟩, ⟨⟨true,344⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13078165771155⟩,⟨false,13091018958617⟩⟩, [
        ⟨⟨false,13025403235696⟩,⟨false,13038278499628⟩⟩,
        ⟨⟨true,1129837655362⟩,⟨true,1127632677358⟩⟩,
        ⟨⟨false,105101326488⟩,⟨false,105397800959⟩⟩,
        ⟨⟨true,10214600832⟩,⟨true,10177296457⟩⟩, ⟨⟨false,1010044720⟩,⟨false,1014594999⟩⟩,
        ⟨⟨true,102560726⟩,⟨true,102015119⟩⟩, ⟨⟨false,10441090⟩,⟨false,10506038⟩⟩,
        ⟨⟨true,1087667⟩,⟨true,1079732⟩⟩, ⟨⟨false,112476⟩,⟨false,113729⟩⟩,
        ⟨⟨true,12155⟩,⟨true,11671⟩⟩, ⟨⟨false,1087⟩,⟨false,1495⟩⟩, ⟨⟨true,375⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13078165771155⟩,⟨false,13091018958617⟩⟩,
        ⟨⟨true,1134949701930⟩,⟨true,1132742181742⟩⟩,
        ⟨⟨false,105608447193⟩,⟨false,105905621146⟩⟩,
        ⟨⟨true,10265937948⟩,⟨true,10228518411⟩⟩, ⟨⟨false,1015287483⟩,⟨false,1019854074⟩⟩,
        ⟨⟨true,103105134⟩,⟨true,102557366⟩⟩, ⟨⟨false,10497647⟩,⟨false,10562873⟩⟩,
        ⟨⟨true,1093646⟩,⟨true,1085675⟩⟩, ⟨⟨false,113101⟩,⟨false,114359⟩⟩,
        ⟨⟨true,12223⟩,⟨true,11734⟩⟩, ⟨⟨false,1096⟩,⟨false,1506⟩⟩, ⟨⟨true,376⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13185806970290⟩,⟨false,13198676708734⟩⟩, [
        ⟨⟨false,13133041948077⟩,⟨false,13145933789017⟩⟩,
        ⟨⟨true,1129261482447⟩,⟨true,1127050515375⟩⟩,
        ⟨⟨false,105106237951⟩,⟨false,105402784257⟩⟩,
        ⟨⟨true,10214553656⟩,⟨true,10177248267⟩⟩, ⟨⟨false,1010045190⟩,⟨false,1014595525⟩⟩,
        ⟨⟨true,102560741⟩,⟨true,102015086⟩⟩, ⟨⟨false,10441074⟩,⟨false,10506070⟩⟩,
        ⟨⟨true,1087684⟩,⟨true,1079701⟩⟩, ⟨⟨false,112460⟩,⟨false,113761⟩⟩,
        ⟨⟨true,12172⟩,⟨true,11640⟩⟩, ⟨⟨false,1071⟩,⟨false,1527⟩⟩, ⟨⟨true,392⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13185806970290⟩,⟨false,13198676708734⟩⟩,
        ⟨⟨true,1134373505064⟩,⟨true,1132159996027⟩⟩,
        ⟨⟨false,105613358901⟩,⟨false,105910604690⟩⟩,
        ⟨⟨true,10265890770⟩,⟨true,10228470217⟩⟩, ⟨⟨false,1015287953⟩,⟨false,1019854600⟩⟩,
        ⟨⟨true,103105149⟩,⟨true,102557333⟩⟩, ⟨⟨false,10497631⟩,⟨false,10562905⟩⟩,
        ⟨⟨true,1093663⟩,⟨true,1085644⟩⟩, ⟨⟨false,113085⟩,⟨false,114391⟩⟩,
        ⟨⟨true,12240⟩,⟨true,11703⟩⟩, ⟨⟨false,1080⟩,⟨false,1538⟩⟩, ⟨⟨true,393⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13250091533334⟩,⟨false,13262981325519⟩⟩, [
        ⟨⟨false,13197313299266⟩,⟨false,13210225261846⟩⟩,
        ⟨⟨true,1127989539370⟩,⟨true,1125774541975⟩⟩,
        ⟨⟨false,105132516107⟩,⟨false,105429211453⟩⟩,
        ⟨⟨true,10213989146⟩,⟨true,10176678985⟩⟩, ⟨⟨false,1010057722⟩,⟨false,1014608236⟩⟩,
        ⟨⟨true,102560477⟩,⟨true,102014772⟩⟩, ⟨⟨false,10441060⟩,⟨false,10506104⟩⟩,
        ⟨⟨true,1087700⟩,⟨true,1079669⟩⟩, ⟨⟨false,112444⟩,⟨false,113793⟩⟩,
        ⟨⟨true,12188⟩,⟨true,11608⟩⟩, ⟨⟨false,1055⟩,⟨false,1559⟩⟩, ⟨⟨true,408⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13250091533334⟩,⟨false,13262981325519⟩⟩,
        ⟨⟨true,1133101278121⟩,⟨true,1130883739529⟩⟩,
        ⟨⟨false,105639643368⟩,⟨false,105937038198⟩⟩,
        ⟨⟨true,10265326115⟩,⟨true,10227900790⟩⟩, ⟨⟨false,1015300487⟩,⟨false,1019867314⟩⟩,
        ⟨⟨true,103104885⟩,⟨true,102557019⟩⟩, ⟨⟨false,10497617⟩,⟨false,10562939⟩⟩,
        ⟨⟨true,1093679⟩,⟨true,1085612⟩⟩, ⟨⟨false,113069⟩,⟨false,114423⟩⟩,
        ⟨⟨true,12256⟩,⟨true,11671⟩⟩, ⟨⟨false,1064⟩,⟨false,1570⟩⟩, ⟨⟨true,409⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13288169070196⟩,⟨false,13301076932007⟩⟩, [
        ⟨⟨false,13235368029295⟩,⟨false,13248298131583⟩⟩,
        ⟨⟨true,1126684102377⟩,⟨true,1124466275875⟩⟩,
        ⟨⟨false,105177957096⟩,⟨false,105474828859⟩⟩,
        ⟨⟨true,10212384513⟩,⟨true,10175065516⟩⟩, ⟨⟨false,1010115150⟩,⟨false,1014666117⟩⟩,
        ⟨⟨true,102558417⟩,⟨true,102012645⟩⟩, ⟨⟨false,10441113⟩,⟨false,10506206⟩⟩,
        ⟨⟨true,1087716⟩,⟨true,1079637⟩⟩, ⟨⟨false,112428⟩,⟨false,113825⟩⟩,
        ⟨⟨true,12204⟩,⟨true,11576⟩⟩, ⟨⟨false,1039⟩,⟨false,1591⟩⟩, ⟨⟨true,424⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13288169070196⟩,⟨false,13301076932007⟩⟩,
        ⟨⟨true,1131795035828⟩,⟨true,1129574669162⟩⟩,
        ⟨⟨false,105685113189⟩,⟨false,105982684446⟩⟩,
        ⟨⟨true,10263720437⟩,⟨true,10226286275⟩⟩, ⟨⟨false,1015357953⟩,⟨false,1019925234⟩⟩,
        ⟨⟨true,103102824⟩,⟨true,102554892⟩⟩, ⟨⟨false,10497670⟩,⟨false,10563041⟩⟩,
        ⟨⟨true,1093695⟩,⟨true,1085580⟩⟩, ⟨⟨false,113053⟩,⟨false,114455⟩⟩,
        ⟨⟨true,12272⟩,⟨true,11639⟩⟩, ⟨⟨false,1048⟩,⟨false,1602⟩⟩, ⟨⟨true,425⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13310539018415⟩,⟨false,13323461231666⟩⟩, [
        ⟨⟨false,13257710989074⟩,⟨false,13270655498200⟩⟩,
        ⟨⟨true,1125591659469⟩,⟨true,1123371804619⟩⟩,
        ⟨⟨false,105231759571⟩,⟨false,105528802530⟩⟩,
        ⟨⟨true,10209715387⟩,⟨true,10172384504⟩⟩, ⟨⟨false,1010248499⟩,⟨false,1014800262⟩⟩,
        ⟨⟨true,102551731⟩,⟨true,102005862⟩⟩, ⟨⟨false,10441429⟩,⟨false,10506572⟩⟩,
        ⟨⟨true,1087724⟩,⟨true,1079597⟩⟩, ⟨⟨false,112412⟩,⟨false,113857⟩⟩,
        ⟨⟨true,12220⟩,⟨true,11544⟩⟩, ⟨⟨false,1023⟩,⟨false,1623⟩⟩, ⟨⟨true,440⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13310539018415⟩,⟨false,13323461231666⟩⟩,
        ⟨⟨true,1130701254095⟩,⟨true,1128478859986⟩⟩,
        ⟨⟨false,105738982565⟩,⟨false,106036725048⟩⟩,
        ⟨⟨true,10261047943⟩,⟨true,10223601891⟩⟩, ⟨⟨false,1015491472⟩,⟨false,1020059551⟩⟩,
        ⟨⟨true,103096129⟩,⟨true,102548102⟩⟩, ⟨⟨false,10497986⟩,⟨false,10563407⟩⟩,
        ⟨⟨true,1093703⟩,⟨true,1085540⟩⟩, ⟨⟨false,113037⟩,⟨false,114487⟩⟩,
        ⟨⟨true,12288⟩,⟨true,11607⟩⟩, ⟨⟨false,1032⟩,⟨false,1634⟩⟩, ⟨⟨true,441⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13323573539837⟩,⟨false,13336506349632⟩⟩, [
        ⟨⟨false,13270719038446⟩,⟨false,13283674181209⟩⟩,
        ⟨⟨true,1124764879791⟩,⟨true,1122543544614⟩⟩,
        ⟨⟨false,105284536407⟩,⟨false,105581730500⟩⟩,
        ⟨⟨true,10206331667⟩,⟨true,10168987475⟩⟩, ⟨⟨false,1010466373⟩,⟨false,1015019251⟩⟩,
        ⟨⟨true,102537662⟩,⟨true,101991662⟩⟩, ⟨⟨false,10442320⟩,⟨false,10507518⟩⟩,
        ⟨⟨true,1087688⟩,⟨true,1079512⟩⟩, ⟨⟨false,112396⟩,⟨false,113889⟩⟩,
        ⟨⟨true,12236⟩,⟨true,11512⟩⟩, ⟨⟨false,1007⟩,⟨false,1655⟩⟩, ⟨⟨true,456⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13323573539837⟩,⟨false,13336506349632⟩⟩,
        ⟨⟨true,1129872777151⟩,⟨true,1127648903341⟩⟩,
        ⟨⟨false,105791868693⟩,⟨false,106089762390⟩⟩,
        ⟨⟨true,10257657153⟩,⟨true,10220197782⟩⟩, ⟨⟨false,1015709807⟩,⟨false,1020279001⟩⟩,
        ⟨⟨true,103082033⟩,⟨true,102533874⟩⟩, ⟨⟨false,10498879⟩,⟨false,10564355⟩⟩,
        ⟨⟨true,1093667⟩,⟨true,1085455⟩⟩, ⟨⟨false,113021⟩,⟨false,114519⟩⟩,
        ⟨⟨true,12304⟩,⟨true,11575⟩⟩, ⟨⟨false,1016⟩,⟨false,1666⟩⟩, ⟨⟨true,457⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13331106387418⟩,⟨false,13344046645547⟩⟩, [
        ⟨⟨false,13278228722122⟩,⟨false,13291191334482⟩⟩,
        ⟨⟨true,1124176886568⟩,⟨true,1121954473247⟩⟩,
        ⟨⟨false,105330708053⟩,⟨false,105628027954⟩⟩,
        ⟨⟨true,10202695573⟩,⟨true,10165338079⟩⟩, ⟨⟨false,1010753548⟩,⟨false,1015307763⟩⟩,
        ⟨⟨true,102514937⟩,⟨true,101968767⟩⟩, ⟨⟨false,10444102⟩,⟨false,10509362⟩⟩,
        ⟨⟨true,1087568⟩,⟨true,1079343⟩⟩, ⟨⟨false,112382⟩,⟨false,113923⟩⟩,
        ⟨⟨true,12252⟩,⟨true,11480⟩⟩, ⟨⟨false,991⟩,⟨false,1687⟩⟩, ⟨⟨true,472⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13331106387418⟩,⟨false,13344046645547⟩⟩,
        ⟨⟨true,1129282959672⟩,⟨true,1127058007785⟩⟩,
        ⟨⟨false,105838184416⟩,⟨false,106136204059⟩⟩,
        ⟨⟨true,10254009648⟩,⟨true,10216536954⟩⟩, ⟨⟨false,1015997886⟩,⟨false,1020568422⟩⟩,
        ⟨⟨true,103059234⟩,⟨true,102510905⟩⟩, ⟨⟨false,10500667⟩,⟨false,10566203⟩⟩,
        ⟨⟨true,1093547⟩,⟨true,1085286⟩⟩, ⟨⟨false,113007⟩,⟨false,114553⟩⟩,
        ⟨⟨true,12320⟩,⟨true,11543⟩⟩, ⟨⟨false,1000⟩,⟨false,1698⟩⟩, ⟨⟨true,473⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13335424134974⟩,⟨false,13348369440623⟩⟩, [
        ⟨⟨false,13282527724550⟩,⟨false,13295495394367⟩⟩,
        ⟨⟨true,1123776602884⟩,⟨true,1121553418482⟩⟩,
        ⟨⟨false,105368055970⟩,⟨false,105665476562⟩⟩,
        ⟨⟨true,10199203725⟩,⟨true,10161833895⟩⟩, ⟨⟨false,1011080688⟩,⟨false,1015636355⟩⟩,
        ⟨⟨true,102484246⟩,⟨true,101937869⟩⟩, ⟨⟨false,10446967⟩,⟨false,10512293⟩⟩,
        ⟨⟨true,1087320⟩,⟨true,1079046⟩⟩, ⟨⟨false,112385⟩,⟨false,113974⟩⟩,
        ⟨⟨true,12268⟩,⟨true,11448⟩⟩, ⟨⟨false,975⟩,⟨false,1719⟩⟩, ⟨⟨true,488⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13335424134974⟩,⟨false,13348369440623⟩⟩,
        ⟨⟨true,1128880923347⟩,⟨true,1126655199941⟩⟩,
        ⟨⟨false,105875696540⟩,⟨false,106173817050⟩⟩,
        ⟨⟨true,10250502385⟩,⟨true,10213017324⟩⟩, ⟨⟨false,1016326477⟩,⟨false,1020898470⟩⟩,
        ⟨⟨true,103028404⟩,⟨true,102479871⟩⟩, ⟨⟨false,10503545⟩,⟨false,10569147⟩⟩,
        ⟨⟨true,1093298⟩,⟨true,1084986⟩⟩, ⟨⟨false,113010⟩,⟨false,114604⟩⟩,
        ⟨⟨true,12336⟩,⟨true,11511⟩⟩, ⟨⟨false,984⟩,⟨false,1730⟩⟩, ⟨⟨true,489⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13337878783355⟩,⟨false,13350827411789⟩⟩, [
        ⟨⟨false,13284968056584⟩,⟨false,13297939051977⟩⟩,
        ⟨⟨true,1123513054572⟩,⟨true,1121289330153⟩⟩,
        ⟨⟨false,105396562612⟩,⟨false,105694061558⟩⟩,
        ⟨⟨true,10196115551⟩,⟨true,10158734932⟩⟩, ⟨⟨false,1011415743⟩,⟨false,1015972864⟩⟩,
        ⟨⟨true,102447854⟩,⟨true,101901250⟩⟩, ⟨⟨false,10450908⟩,⟨false,10516302⟩⟩,
        ⟨⟨true,1086913⟩,⟨true,1078587⟩⟩, ⟨⟨false,112408⟩,⟨false,114046⟩⟩,
        ⟨⟨true,12284⟩,⟨true,11416⟩⟩, ⟨⟨false,959⟩,⟨false,1751⟩⟩, ⟨⟨true,504⟩,⟨false,271⟩⟩], [
        ⟨⟨false,13337878783355⟩,⟨false,13350827411789⟩⟩,
        ⟨⟨true,1128615824078⟩,⟨true,1126389559862⟩⟩,
        ⟨⟨false,105904371467⟩,⟨false,106202570542⟩⟩,
        ⟨⟨true,10247395924⟩,⟨true,10209900038⟩⟩, ⟨⟨false,1016663523⟩,⟨false,1021236974⟩⟩,
        ⟨⟨true,102991798⟩,⟨true,102443037⟩⟩, ⟨⟨false,10507507⟩,⟨false,10573180⟩⟩,
        ⟨⟨true,1092887⟩,⟨true,1084525⟩⟩, ⟨⟨false,113033⟩,⟨false,114676⟩⟩,
        ⟨⟨true,12352⟩,⟨true,11479⟩⟩, ⟨⟨false,968⟩,⟨false,1762⟩⟩, ⟨⟨true,505⟩,⟨false,270⟩⟩,
        ⟨⟨true,253⟩,⟨false,518⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1050426287250⟩,⟨false,1060243355355⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1050426287250⟩,⟨false,1060243355355⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z109B1
