import Discharge.CalEarly.P3Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z5B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z5D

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

private def midA : Iv := ⟨⟨false,22357044785329⟩,⟨false,22359084868851⟩⟩
private def halfA : Iv := ⟨⟨false,4004955122729⟩,⟨false,4005018595880⟩⟩
private def midB : Iv := ⟨⟨false,30567027568237⟩,⟨false,30568079346573⟩⟩
private def halfB : Iv := ⟨⟨false,4203975881843⟩,⟨false,4205027660179⟩⟩
private def midDiff : Iv := ⟨⟨true,8209982782911⟩,⟨true,8208994477721⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132258953013⟩,⟨true,4132206807534⟩⟩,
    ⟨⟨false,131900526708⟩,⟨false,131901458540⟩⟩, ⟨⟨false,1165142786⟩,⟨false,1165233753⟩⟩,
    ⟨⟨true,13632148⟩,⟨true,13632010⟩⟩, ⟨⟨true,1033953⟩,⟨true,1033859⟩⟩,
    ⟨⟨false,11010⟩,⟨false,11014⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132202843795⟩,⟨false,4132262952838⟩⟩,
    ⟨⟨false,133871547420⟩,⟨false,133907589960⟩⟩, ⟨⟨false,1494129408⟩,⟨false,1494804824⟩⟩,
    ⟨⟨true,13158064⟩,⟨true,13144980⟩⟩, ⟨⟨true,1380115⟩,⟨true,1378804⟩⟩,
    ⟨⟨false,6522⟩,⟨false,6546⟩⟩, ⟨⟨false,2188⟩,⟨false,2197⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1756302992624⟩,⟨false,1756877463018⟩⟩, [
        ⟨⟨false,1745293353479⟩,⟨false,1745872994541⟩⟩,
        ⟨⟨true,195661782320⟩,⟨true,195507370986⟩⟩,
        ⟨⟨false,21930824773⟩,⟨false,21958406715⟩⟩, ⟨⟨true,2467699330⟩,⟨true,2463423162⟩⟩,
        ⟨⟨false,277082736⟩,⟨false,277699117⟩⟩, ⟨⟨true,31292557⟩,⟨true,31207534⟩⟩,
        ⟨⟨false,3519493⟩,⟨false,3530904⟩⟩, ⟨⟨true,398948⟩,⟨true,397421⟩⟩,
        ⟨⟨false,44920⟩,⟨false,45147⟩⟩, ⟨⟨true,5135⟩,⟨true,5064⟩⟩,
        ⟨⟨false,552⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1756302992624⟩,⟨false,1756877463018⟩⟩,
        ⟨⟨true,196898482598⟩,⟨true,196744060290⟩⟩,
        ⟨⟨false,22069927155⟩,⟨false,22097578299⟩⟩, ⟨⟨true,2483382030⟩,⟨true,2479090249⟩⟩,
        ⟨⟨false,278849645⟩,⟨false,279468685⟩⟩, ⟨⟨true,31492489⟩,⟨true,31407064⟩⟩,
        ⟨⟨false,3542049⟩,⟨false,3553525⟩⟩, ⟨⟨true,401510⟩,⟨true,399974⟩⟩,
        ⟨⟨false,45210⟩,⟨false,45437⟩⟩, ⟨⟨true,5167⟩,⟨true,5094⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3041802500924⟩,⟨false,3042748671934⟩⟩, [
        ⟨⟨false,3024678859025⟩,⟨false,3025633989296⟩⟩,
        ⟨⟨true,320515187199⟩,⟨true,320258630266⟩⟩,
        ⟨⟨false,34117457049⟩,⟨false,34161581561⟩⟩, ⟨⟨true,3662617170⟩,⟨true,3656063576⟩⟩,
        ⟨⟨false,394009127⟩,⟨false,394914960⟩⟩, ⟨⟨true,42811346⟩,⟨true,42691211⟩⟩,
        ⟨⟨false,4649280⟩,⟨false,4664848⟩⟩, ⟨⟨true,510784⟩,⟨true,508747⟩⟩,
        ⟨⟨false,55891⟩,⟨false,56213⟩⟩, ⟨⟨true,6251⟩,⟨true,6129⟩⟩,
        ⟨⟨false,634⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3041802500924⟩,⟨false,3042748671934⟩⟩,
        ⟨⟨true,322350196840⟩,⟨true,322093668845⟩⟩,
        ⟨⟨false,34315222017⟩,⟨false,34359445031⟩⟩, ⟨⟨true,3684067562⟩,⟨true,3677492140⟩⟩,
        ⟨⟨false,396342874⟩,⟨false,397252313⟩⟩, ⟨⟨true,43067269⟩,⟨true,42946604⟩⟩,
        ⟨⟨false,4677354⟩,⟨false,4692999⟩⟩, ⟨⟨true,513892⟩,⟨true,511846⟩⟩,
        ⟨⟨false,56233⟩,⟨false,56558⟩⟩, ⟨⟨true,6289⟩,⟨true,6162⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3974939654915⟩,⟨false,3976120279860⟩⟩, [
        ⟨⟨false,3954600924776⟩,⟨false,3955793109501⟩⟩,
        ⟨⟨true,397699465589⟩,⟨true,397375646629⟩⟩,
        ⟨⟨false,40529008453⟩,⟨false,40582799159⟩⟩, ⟨⟨true,4198176981⟩,⟨true,4190468332⟩⟩,
        ⟨⟨false,438662439⟩,⟨false,439694829⟩⟩, ⟨⟨true,46564726⟩,⟨true,46431379⟩⟩,
        ⟨⟨false,4963289⟩,⟨false,4980219⟩⟩, ⟨⟨true,537359⟩,⟨true,535158⟩⟩,
        ⟨⟨false,58097⟩,⟨false,58479⟩⟩, ⟨⟨true,6465⟩,⟨true,6292⟩⟩,
        ⟨⟨false,625⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3974939654915⟩,⟨false,3976120279860⟩⟩,
        ⟨⟨true,399802414620⟩,⟨true,399478665652⟩⟩,
        ⟨⟨false,40749165255⟩,⟨false,40803066119⟩⟩, ⟨⟨true,4221505206⟩,⟨true,4213772463⟩⟩,
        ⟨⟨false,441153659⟩,⟨false,442189960⟩⟩, ⟨⟨true,46833938⟩,⟨true,46700024⟩⟩,
        ⟨⟨false,4992481⟩,⟨false,5009491⟩⟩, ⟨⟨true,540560⟩,⟨true,538351⟩⟩,
        ⟨⟨false,58448⟩,⟨false,58830⟩⟩, ⟨⟨true,6504⟩,⟨true,6325⟩⟩,
        ⟨⟨false,631⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4646708937417⟩,⟨false,4648032921104⟩⟩, [
        ⟨⟨false,4624797941878⟩,⟨false,4626135156014⟩⟩,
        ⟨⟨true,443504261174⟩,⟨true,443136223664⟩⟩,
        ⟨⟨false,43665403126⟩,⟨false,43724657943⟩⟩, ⟨⟨true,4414495124⟩,⟨true,4406237491⟩⟩,
        ⟨⟨false,453560507⟩,⟨false,454643179⟩⟩, ⟨⟨true,47601423⟩,⟨true,47463674⟩⟩,
        ⟨⟨false,5035049⟩,⟨false,5052377⟩⟩, ⟨⟨true,542416⟩,⟨true,540143⟩⟩,
        ⟨⟨false,58423⟩,⟨false,58855⟩⟩, ⟨⟨true,6514⟩,⟨true,6292⟩⟩,
        ⟨⟨false,609⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4646708937417⟩,⟨false,4648032921104⟩⟩,
        ⟨⟨true,445715347531⟩,⟨true,445347407713⟩⟩,
        ⟨⟨false,43893028377⟩,⟨false,43952397650⟩⟩, ⟨⟨true,4438341596⟩,⟨true,4430059128⟩⟩,
        ⟨⟨false,456087710⟩,⟨false,457174374⟩⟩, ⟨⟨true,47873151⟩,⟨true,47734826⟩⟩,
        ⟨⟨false,5064418⟩,⟨false,5081828⟩⟩, ⟨⟨true,545631⟩,⟨true,543350⟩⟩,
        ⟨⟨false,58775⟩,⟨false,59206⟩⟩, ⟨⟨true,6553⟩,⟨true,6325⟩⟩,
        ⟨⟨false,615⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5126327400298⟩,⟨false,5127735606258⟩⟩, [
        ⟨⟨false,5103723391508⟩,⟨false,5105145819161⟩⟩,
        ⟨⟨true,469185349334⟩,⟨true,468788219729⟩⟩,
        ⟨⟨false,45047941170⟩,⟨false,45110141099⟩⟩, ⟨⟨true,4489697768⟩,⟨true,4481202734⟩⟩,
        ⟨⟨false,457649127⟩,⟨false,458749183⟩⟩, ⟨⟨true,47826887⟩,⟨true,47687908⟩⟩,
        ⟨⟨false,5047397⟩,⟨false,5064839⟩⟩, ⟨⟨true,543130⟩,⟨true,540805⟩⟩,
        ⟨⟨false,58437⟩,⟨false,58917⟩⟩, ⟨⟨true,6546⟩,⟨true,6276⟩⟩,
        ⟨⟨false,593⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5126327400298⟩,⟨false,5127735606258⟩⟩,
        ⟨⟨true,471433998557⟩,⟨true,471036981025⟩⟩,
        ⟨⟨false,45277615903⟩,⟨false,45339931732⟩⟩, ⟨⟨true,4513656854⟩,⟨true,4505136777⟩⟩,
        ⟨⟨false,460182529⟩,⟨false,461286595⟩⟩, ⟨⟨true,48098959⟩,⟨true,47959402⟩⟩,
        ⟨⟨false,5076786⟩,⟨false,5094310⟩⟩, ⟨⟨true,546347⟩,⟨true,544013⟩⟩,
        ⟨⟨false,58789⟩,⟨false,59268⟩⟩, ⟨⟨true,6585⟩,⟨true,6309⟩⟩,
        ⟨⟨false,599⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5465931352528⟩,⟨false,5467386371935⟩⟩, [
        ⟨⟨false,5443068432043⟩,⟨false,5444538199474⟩⟩,
        ⟨⟨true,482362906094⟩,⟨true,481946559038⟩⟩,
        ⟨⟨false,45564296483⟩,⟨false,45627967665⟩⟩, ⟨⟨true,4510280308⟩,⟨true,4501697002⟩⟩,
        ⟨⟨false,458471269⟩,⟨false,459576152⟩⟩, ⟨⟨true,47860462⟩,⟨true,47721205⟩⟩,
        ⟨⟨false,5048734⟩,⟨false,5066236⟩⟩, ⟨⟨true,543210⟩,⟨true,540836⟩⟩,
        ⟨⟨false,58421⟩,⟨false,58949⟩⟩, ⟨⟨true,6578⟩,⟨true,6260⟩⟩,
        ⟨⟨false,577⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5465931352528⟩,⟨false,5467386371935⟩⟩,
        ⟨⟨true,484621825898⟩,⟨true,484205596485⟩⟩,
        ⟨⟨false,45794383455⟩,⟨false,45858170951⟩⟩, ⟨⟨true,4534256141⟩,⟨true,4525647744⟩⟩,
        ⟨⟨false,461005353⟩,⟨false,462114249⟩⟩, ⟨⟨true,48132562⟩,⟨true,47992725⟩⟩,
        ⟨⟨false,5078126⟩,⟨false,5095708⟩⟩, ⟨⟨true,546427⟩,⟨true,544044⟩⟩,
        ⟨⟨false,58773⟩,⟨false,59300⟩⟩, ⟨⟨true,6617⟩,⟨true,6293⟩⟩,
        ⟨⟨false,583⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5704410642157⟩,⟨false,5705889542468⟩⟩, [
        ⟨⟨false,5681477046989⟩,⟨false,5682970924521⟩⟩,
        ⟨⟨true,488078936048⟩,⟨true,487649799878⟩⟩,
        ⟨⟨false,45705075889⟩,⟨false,45769381946⟩⟩, ⟨⟨true,4513878264⟩,⟨true,4505270272⟩⟩,
        ⟨⟨false,458564166⟩,⟨false,459669956⟩⟩, ⟨⟨true,47862979⟩,⟨true,47723650⟩⟩,
        ⟨⟨false,5048776⟩,⟨false,5066327⟩⟩, ⟨⟨true,543242⟩,⟨true,540820⟩⟩,
        ⟨⟨false,58405⟩,⟨false,58981⟩⟩, ⟨⟨true,6610⟩,⟨true,6244⟩⟩,
        ⟨⟨false,561⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5704410642157⟩,⟨false,5705889542468⟩⟩,
        ⟨⟨true,490339648332⟩,⟨true,489910631065⟩⟩,
        ⟨⟨false,45935209501⟩,⟨false,45999631960⟩⟩, ⟨⟨true,4537855345⟩,⟨true,4529222248⟩⟩,
        ⟨⟨false,461098284⟩,⟨false,462208088⟩⟩, ⟨⟨true,48135079⟩,⟨true,47995172⟩⟩,
        ⟨⟨false,5078168⟩,⟨false,5095799⟩⟩, ⟨⟨true,546459⟩,⟨true,544028⟩⟩,
        ⟨⟨false,58757⟩,⟨false,59332⟩⟩, ⟨⟨true,6649⟩,⟨true,6277⟩⟩,
        ⟨⟨false,567⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5870495367565⟩,⟨false,5871984644174⟩⟩, [
        ⟨⟨false,5847553445196⟩,⟨false,5849057753074⟩⟩,
        ⟨⟨true,489582448810⟩,⟨true,489144711876⟩⟩,
        ⟨⟨false,45721585735⟩,⟨false,45786071534⟩⟩, ⟨⟨true,4514083429⟩,⟨true,4505472122⟩⟩,
        ⟨⟨false,458566764⟩,⟨false,459672646⟩⟩, ⟨⟨true,47863042⟩,⟨true,47723665⟩⟩,
        ⟨⟨false,5048760⟩,⟨false,5066359⟩⟩, ⟨⟨true,543274⟩,⟨true,540804⟩⟩,
        ⟨⟨false,58389⟩,⟨false,59013⟩⟩, ⟨⟨true,6642⟩,⟨true,6228⟩⟩,
        ⟨⟨false,545⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5870495367565⟩,⟨false,5871984644174⟩⟩,
        ⟨⟨true,491843262855⟩,⟨true,491405644812⟩⟩,
        ⟨⟨false,45951720662⟩,⟨false,46016322878⟩⟩, ⟨⟨true,4538060527⟩,⟨true,4529424115⟩⟩,
        ⟨⟨false,461100882⟩,⟨false,462210779⟩⟩, ⟨⟨true,48135142⟩,⟨true,47995187⟩⟩,
        ⟨⟨false,5078152⟩,⟨false,5095831⟩⟩, ⟨⟨true,546491⟩,⟨true,544012⟩⟩,
        ⟨⟨false,58741⟩,⟨false,59364⟩⟩, ⟨⟨true,6681⟩,⟨true,6261⟩⟩,
        ⟨⟨false,551⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5985205483043⟩,⟨false,5986701884272⟩⟩, [
        ⟨⟨false,5962260441199⟩,⟨false,5963771901040⟩⟩,
        ⟨⟨true,488901653323⟩,⟨true,488458045964⟩⟩,
        ⟨⟨false,45727757629⟩,⟨false,45792322556⟩⟩, ⟨⟨true,4514020326⟩,⟨true,4505407818⟩⟩,
        ⟨⟨false,458567436⟩,⟨false,459673381⟩⟩, ⟨⟨true,47863055⟩,⟨true,47723630⟩⟩,
        ⟨⟨false,5048744⟩,⟨false,5066391⟩⟩, ⟨⟨true,543291⟩,⟨true,540773⟩⟩,
        ⟨⟨false,58373⟩,⟨false,59045⟩⟩, ⟨⟨true,6659⟩,⟨true,6197⟩⟩,
        ⟨⟨false,529⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5985205483043⟩,⟨false,5986701884272⟩⟩,
        ⟨⟨true,491162435378⟩,⟨true,490718947184⟩⟩,
        ⟨⟨false,45957892903⟩,⟨false,46022574253⟩⟩, ⟨⟨true,4537997421⟩,⟨true,4529359806⟩⟩,
        ⟨⟨false,461101554⟩,⟨false,462211514⟩⟩, ⟨⟨true,48135155⟩,⟨true,47995152⟩⟩,
        ⟨⟨false,5078136⟩,⟨false,5095863⟩⟩, ⟨⟨true,546508⟩,⟨true,543981⟩⟩,
        ⟨⟨false,58725⟩,⟨false,59396⟩⟩, ⟨⟨true,6698⟩,⟨true,6230⟩⟩,
        ⟨⟨false,535⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6063777091932⟩,⟨false,6065281671067⟩⟩, [
        ⟨⟨false,6040813926206⟩,⟨false,6042333641448⟩⟩,
        ⟨⟨true,487252877897⟩,⟨true,486805198176⟩⟩,
        ⟨⟨false,45763841940⟩,⟨false,45828569105⟩⟩, ⟨⟨true,4513200318⟩,⟨true,4504582138⟩⟩,
        ⟨⟨false,458586682⟩,⟨false,459692833⟩⟩, ⟨⟨true,47862613⟩,⟨true,47723137⟩⟩,
        ⟨⟨false,5048734⟩,⟨false,5066429⟩⟩, ⟨⟨true,543307⟩,⟨true,540741⟩⟩,
        ⟨⟨false,58357⟩,⟨false,59077⟩⟩, ⟨⟨true,6675⟩,⟨true,6165⟩⟩,
        ⟨⟨false,513⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6063777091932⟩,⟨false,6065281671067⟩⟩,
        ⟨⟨true,489513247955⟩,⟨true,489065688435⟩⟩,
        ⟨⟨false,45993986887⟩,⟨false,46058830480⟩⟩, ⟨⟨true,4537177179⟩,⟨true,4528533891⟩⟩,
        ⟨⟨false,461120808⟩,⟨false,462230974⟩⟩, ⟨⟨true,48134713⟩,⟨true,47994658⟩⟩,
        ⟨⟨false,5078126⟩,⟨false,5095901⟩⟩, ⟨⟨true,546524⟩,⟨true,543949⟩⟩,
        ⟨⟨false,58709⟩,⟨false,59428⟩⟩, ⟨⟨true,6714⟩,⟨true,6198⟩⟩,
        ⟨⟨false,519⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6117151196931⟩,⟨false,6118663588193⟩⟩, [
        ⟨⟨false,6094152646548⟩,⟨false,6095680264464⟩⟩,
        ⟨⟨true,485326876956⟩,⟨true,484876334317⟩⟩,
        ⟨⟨false,45834398189⟩,⟨false,45899320923⟩⟩, ⟨⟨true,4510579108⟩,⟨true,4501950262⟩⟩,
        ⟨⟨false,458685349⟩,⟨false,459792089⟩⟩, ⟨⟨true,47858872⟩,⟨true,47719324⟩⟩,
        ⟨⟨false,5048855⟩,⟨false,5066598⟩⟩, ⟨⟨true,543323⟩,⟨true,540709⟩⟩,
        ⟨⟨false,58341⟩,⟨false,59109⟩⟩, ⟨⟨true,6691⟩,⟨true,6133⟩⟩,
        ⟨⟨false,497⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6117151196931⟩,⟨false,6118663588193⟩⟩,
        ⟨⟨true,487585932444⟩,⟨true,487135511664⟩⟩,
        ⟨⟨false,46064592639⟩,⟨false,46129631793⟩⟩, ⟨⟨true,4534554082⟩,⟨true,4525900123⟩⟩,
        ⟨⟨false,461219548⟩,⟨false,462330302⟩⟩, ⟨⟨true,48130970⟩,⟨true,47990844⟩⟩,
        ⟨⟨false,5078247⟩,⟨false,5096071⟩⟩, ⟨⟨true,546540⟩,⟨true,543917⟩⟩,
        ⟨⟨false,58693⟩,⟨false,59460⟩⟩, ⟨⟨true,6730⟩,⟨true,6166⟩⟩,
        ⟨⟨false,503⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6153109285244⟩,⟨false,6154628471130⟩⟩, [
        ⟨⟨false,6130063029539⟩,⟨false,6131597526002⟩⟩,
        ⟨⟨true,483484911145⟩,⟨true,483032332662⟩⟩,
        ⟨⟨false,45929562361⟩,⟨false,45994680151⟩⟩, ⟨⟨true,4505627067⟩,⟨true,4496983668⟩⟩,
        ⟨⟨false,458944833⟩,⟨false,460052610⟩⟩, ⟨⟨true,47845205⟩,⟨true,47705542⟩⟩,
        ⟨⟨false,5049557⟩,⟨false,5067354⟩⟩, ⟨⟨true,543308⟩,⟨true,540646⟩⟩,
        ⟨⟨false,58325⟩,⟨false,59141⟩⟩, ⟨⟨true,6707⟩,⟨true,6101⟩⟩,
        ⟨⟨false,481⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6153109285244⟩,⟨false,6154628471130⟩⟩,
        ⟨⟨true,485741484296⟩,⟨true,485289029602⟩⟩,
        ⟨⟨false,46159886901⟩,⟨false,46225121118⟩⟩, ⟨⟨true,4529595179⟩,⟨true,4520926660⟩⟩,
        ⟨⟨false,461479398⟩,⟨false,462591186⟩⟩, ⟨⟨true,48117282⟩,⟨true,47977045⟩⟩,
        ⟨⟨false,5078951⟩,⟨false,5096827⟩⟩, ⟨⟨true,546525⟩,⟨true,543854⟩⟩,
        ⟨⟨false,58677⟩,⟨false,59492⟩⟩, ⟨⟨true,6746⟩,⟨true,6134⟩⟩,
        ⟨⟨false,487⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6177134297195⟩,⟨false,6178659053638⟩⟩, [
        ⟨⟨false,6154034602322⟩,⟨false,6155574738220⟩⟩,
        ⟨⟨true,481889792276⟩,⟨true,481435753601⟩⟩,
        ⟨⟨false,46036162503⟩,⟨false,46101457241⟩⟩, ⟨⟨true,4498472140⟩,⟨true,4489811776⟩⟩,
        ⟨⟨false,459427115⟩,⟨false,460536402⟩⟩, ⟨⟨true,47812579⟩,⟨true,47672748⟩⟩,
        ⟨⟨false,5051752⟩,⟨false,5069607⟩⟩, ⟨⟨true,543181⟩,⟨true,540470⟩⟩,
        ⟨⟨false,58311⟩,⟨false,59175⟩⟩, ⟨⟨true,6723⟩,⟨true,6069⟩⟩,
        ⟨⟨false,465⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6177134297195⟩,⟨false,6178659053638⟩⟩,
        ⟨⟨true,484142778721⟩,⟨true,483688865658⟩⟩,
        ⟨⟨false,46266728817⟩,⟨false,46332140027⟩⟩, ⟨⟨true,4522423884⟩,⟨true,4513738387⟩⟩,
        ⟨⟨false,461962791⟩,⟨false,463076095⟩⟩, ⟨⟨true,48084582⟩,⟨true,47944175⟩⟩,
        ⟨⟨false,5081152⟩,⟨false,5099085⟩⟩, ⟨⟨true,546398⟩,⟨true,543678⟩⟩,
        ⟨⟨false,58663⟩,⟨false,59526⟩⟩, ⟨⟨true,6762⟩,⟨true,6102⟩⟩,
        ⟨⟨false,471⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6193053879105⟩,⟨false,6194583014731⟩⟩, [
        ⟨⟨false,6169900725498⟩,⟨false,6171445292528⟩⟩,
        ⟨⟨true,480591087652⟩,⟨true,480135987276⟩⟩,
        ⟨⟨false,46142770487⟩,⟨false,46208217126⟩⟩, ⟨⟨true,4489695550⟩,⟨true,4481017471⟩⟩,
        ⟨⟨false,460151733⟩,⟨false,461262917⟩⟩, ⟨⟨true,47752604⟩,⟨true,47612534⟩⟩,
        ⟨⟨false,5056711⟩,⟨false,5074632⟩⟩, ⟨⟨true,542789⟩,⟨true,540029⟩⟩,
        ⟨⟨false,58322⟩,⟨false,59234⟩⟩, ⟨⟨true,6739⟩,⟨true,6037⟩⟩,
        ⟨⟨false,449⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6193053879105⟩,⟨false,6194583014731⟩⟩,
        ⟨⟨true,482839673018⟩,⟨true,482384699928⟩⟩,
        ⟨⟨false,46373700162⟩,⟨false,46439263364⟩⟩, ⟨⟨true,4513617204⟩,⟨true,4504913973⟩⟩,
        ⟨⟨false,462689905⟩,⟨false,463805114⟩⟩, ⟨⟨true,48024398⟩,⟨true,47883756⟩⟩,
        ⟨⟨false,5086127⟩,⟨false,5104127⟩⟩, ⟨⟨true,546005⟩,⟨true,543237⟩⟩,
        ⟨⟨false,58674⟩,⟨false,59586⟩⟩, ⟨⟨true,6778⟩,⟨true,6070⟩⟩,
        ⟨⟨false,455⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6203515542211⟩,⟨false,6205048011018⟩⟩, [
        ⟨⟨false,6180312905851⟩,⟨false,6181860842630⟩⟩,
        ⟨⟨true,479578735169⟩,⟨true,479122848502⟩⟩,
        ⟨⟨false,46241400419⟩,⟨false,46306972793⟩⟩, ⟨⟨true,4480066564⟩,⟨true,4471371313⟩⟩,
        ⟨⟨false,461093729⟩,⟨false,462207069⟩⟩, ⟨⟨true,47660280⟩,⟨true,47519911⟩⟩,
        ⟨⟨false,5065758⟩,⟨false,5083753⟩⟩, ⟨⟨true,541919⟩,⟨true,539110⟩⟩,
        ⟨⟨false,58385⟩,⟨false,59347⟩⟩, ⟨⟨true,6755⟩,⟨true,6005⟩⟩,
        ⟨⟨false,433⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6203515542211⟩,⟨false,6205048011018⟩⟩,
        ⟨⟨true,481822489551⟩,⟨true,481366731409⟩⟩,
        ⟨⟨false,46472802695⟩,⟨false,46538491773⟩⟩, ⟨⟨true,4503941883⟩,⟨true,4495221449⟩⟩,
        ⟨⟨false,463636450⟩,⟨false,464753822⟩⟩, ⟨⟨true,47931630⟩,⟨true,47790684⟩⟩,
        ⟨⟨false,5095218⟩,⟨false,5113296⟩⟩, ⟨⟨true,545131⟩,⟨true,542313⟩⟩,
        ⟨⟨false,58739⟩,⟨false,59699⟩⟩, ⟨⟨true,6794⟩,⟨true,6038⟩⟩,
        ⟨⟨false,439⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6210333759365⟩,⟨false,6211868699421⟩⟩, [
        ⟨⟨false,6187087883993⟩,⟨false,6188638316072⟩⟩,
        ⟨⟨true,478815444611⟩,⟨true,478358978065⟩⟩,
        ⟨⟨false,46327527478⟩,⟨false,46393201123⟩⟩, ⟨⟨true,4470333336⟩,⟨true,4461622301⟩⟩,
        ⟨⟨false,462195377⟩,⟨false,463311019⟩⟩, ⟨⟨true,47535416⟩,⟨true,47394692⟩⟩,
        ⟨⟨false,5079915⟩,⟨false,5097996⟩⟩, ⟨⟨true,540329⟩,⟨true,537469⟩⟩,
        ⟨⟨false,58546⟩,⟨false,59556⟩⟩, ⟨⟨true,6758⟩,⟨true,5960⟩⟩,
        ⟨⟨false,417⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6210333759365⟩,⟨false,6211868699421⟩⟩,
        ⟨⟨true,481054312428⟩,⟨true,480597975090⟩⟩,
        ⟨⟨false,46559482843⟩,⟨false,46625273370⟩⟩, ⟨⟨true,4494145956⟩,⟨true,4485409689⟩⟩,
        ⟨⟨false,464745217⟩,⟨false,465864899⟩⟩, ⟨⟨true,47805954⟩,⟨true,47664653⟩⟩,
        ⟨⟨false,5109465⟩,⟨false,5127633⟩⟩, ⟨⟨true,543533⟩,⟨true,540662⟩⟩,
        ⟨⟨false,58901⟩,⟨false,59909⟩⟩, ⟨⟨true,6797⟩,⟨true,5993⟩⟩,
        ⟨⟨false,423⟩,⟨false,1196⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5771416984227⟩,⟨false,5778394343981⟩⟩, [
        ⟨⟨false,5734184588520⟩,⟨false,5741169859524⟩⟩,
        ⟨⟨true,652767857076⟩,⟨true,651453630686⟩⟩,
        ⟨⟨false,74110387062⟩,⟨false,74319904993⟩⟩, ⟨⟨true,8472931895⟩,⟨true,8442139143⟩⟩,
        ⟨⟨false,962935187⟩,⟨false,967247894⟩⟩, ⟨⟨true,110563035⟩,⟨true,109977834⟩⟩,
        ⟨⟨false,12576742⟩,⟨false,12654426⟩⟩, ⟨⟨true,1450209⟩,⟨true,1440036⟩⟩,
        ⟨⟨false,165072⟩,⟨false,166415⟩⟩, ⟨⟨true,19136⟩,⟨true,18932⟩⟩,
        ⟨⟨false,2150⟩,⟨false,2224⟩⟩, ⟨⟨true,280⟩,⟨true,223⟩⟩], [
        ⟨⟨false,5771416984227⟩,⟨false,5778394343981⟩⟩,
        ⟨⟨true,657011718186⟩,⟨true,655694920716⟩⟩,
        ⟨⟨false,74594165056⟩,⟨false,74804377396⟩⟩, ⟨⟨true,8528310864⟩,⟨true,8497392400⟩⟩,
        ⟨⟨false,969253848⟩,⟨false,973586303⟩⟩, ⟨⟨true,111289420⟩,⟨true,110701337⟩⟩,
        ⟨⟨false,12659686⟩,⟨false,12737774⟩⟩, ⟨⟨true,1459781⟩,⟨true,1449555⟩⟩,
        ⟨⟨false,166168⟩,⟨false,167516⟩⟩, ⟨⟨true,19264⟩,⟨true,19056⟩⟩,
        ⟨⟨false,2165⟩,⟨false,2239⟩⟩, ⟨⟨true,281⟩,⟨true,224⟩⟩, ⟨⟨false,2⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9388861794892⟩,⟨false,9399675303966⟩⟩, [
        ⟨⟨false,9333881955336⟩,⟨false,9344711875712⟩⟩,
        ⟨⟨true,1009854309685⟩,⟨true,1007847958392⟩⟩,
        ⟨⟨false,109459047609⟩,⟨false,109768590011⟩⟩,
        ⟨⟨true,11998265563⟩,⟨true,11954368240⟩⟩, ⟨⟨false,1312517331⟩,⟨false,1318454435⟩⟩,
        ⟨⟨true,145611979⟩,⟨true,144832388⟩⟩, ⟨⟨false,16057696⟩,⟨false,16158113⟩⟩,
        ⟨⟨true,1801055⟩,⟨true,1788242⟩⟩, ⟨⟨false,199946⟩,⟨false,201617⟩⟩,
        ⟨⟨true,22693⟩,⟨true,22411⟩⟩, ⟨⟨false,2475⟩,⟨false,2608⟩⟩, ⟨⟨true,343⟩,⟨true,232⟩⟩], [
        ⟨⟨false,9388861794892⟩,⟨false,9399675303966⟩⟩,
        ⟨⟨true,1015862306308⟩,⟨true,1013852641487⟩⟩,
        ⟨⟨false,110118342542⟩,⟨false,110428813593⟩⟩,
        ⟨⟨true,12071183914⟩,⟨true,12027121290⟩⟩, ⟨⟨false,1320583739⟩,⟨false,1326546180⟩⟩,
        ⟨⟨true,146513930⟩,⟨true,145730729⟩⟩, ⟨⟨false,16158158⟩,⟨false,16259069⟩⟩,
        ⟨⟨true,1812393⟩,⟨true,1799517⟩⟩, ⟨⟨false,201219⟩,⟨false,202895⟩⟩,
        ⟨⟨true,22840⟩,⟨true,22552⟩⟩, ⟨⟨false,2492⟩,⟨false,2623⟩⟩, ⟨⟨true,344⟩,⟨true,233⟩⟩,
        ⟨⟨true,14⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11635614246827⟩,⟨false,11648476889731⟩⟩, [
        ⟨⟨false,11572627382959⟩,⟨false,11585512757438⟩⟩,
        ⟨⟨true,1198976680451⟩,⟨true,1196612568020⟩⟩,
        ⟨⟨false,125414910138⟩,⟨false,125770576676⟩⟩,
        ⟨⟨true,13355575466⟩,⟨true,13306398796⟩⟩, ⟨⟨false,1427358897⟩,⟨false,1433863065⟩⟩,
        ⟨⟨true,155448237⟩,⟨true,154610048⟩⟩, ⟨⟨false,16892072⟩,⟨false,16998417⟩⟩,
        ⟨⟨true,1873017⟩,⟨true,1859589⟩⟩, ⟨⟨false,206041⟩,⟨false,207812⟩⟩,
        ⟨⟨true,23250⟩,⟨true,22912⟩⟩, ⟨⟨false,2494⟩,⟨false,2679⟩⟩, ⟨⟨true,375⟩,⟨true,216⟩⟩], [
        ⟨⟨false,11635614246827⟩,⟨false,11648476889731⟩⟩,
        ⟨⟨true,1205663314460⟩,⟨true,1203295736488⟩⟩,
        ⟨⟨false,126131836094⟩,⟨false,126488503643⟩⟩,
        ⟨⟨true,13433411904⟩,⟨true,13384058621⟩⟩, ⟨⟨false,1435844037⟩,⟨false,1442374957⟩⟩,
        ⟨⟨true,156386160⟩,⟨true,155544202⟩⟩, ⟨⟨false,16995605⟩,⟨false,17102460⟩⟩,
        ⟨⟨true,1884623⟩,⟨true,1871128⟩⟩, ⟨⟨false,207337⟩,⟨false,209111⟩⟩,
        ⟨⟨true,23398⟩,⟨true,23054⟩⟩, ⟨⟨false,2511⟩,⟨false,2694⟩⟩, ⟨⟨true,376⟩,⟨true,217⟩⟩,
        ⟨⟨true,30⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13018360157382⟩,⟨false,13032278808174⟩⟩, [
        ⟨⟨false,12952014446900⟩,⟨false,12965959781881⟩⟩,
        ⟨⟨true,1295081409445⟩,⟨true,1292535213340⟩⟩,
        ⟨⟨false,132110159999⟩,⟨false,132486273282⟩⟩,
        ⟨⟨true,13826578769⟩,⟨true,13775415407⟩⟩, ⟨⟨false,1460330854⟩,⟨false,1467014560⟩⟩,
        ⟨⟨true,157789692⟩,⟨true,156935933⟩⟩, ⟨⟨false,17056674⟩,⟨false,17164358⟩⟩,
        ⟨⟨true,1884830⟩,⟨true,1871260⟩⟩, ⟨⟨false,206849⟩,⟨false,208678⟩⟩,
        ⟨⟨true,23334⟩,⟨true,22947⟩⟩, ⟨⟨false,2478⟩,⟨false,2711⟩⟩, ⟨⟨true,407⟩,⟨true,200⟩⟩], [
        ⟨⟨false,13018360157382⟩,⟨false,13032278808174⟩⟩,
        ⟨⟨true,1302003340735⟩,⟨true,1299453677524⟩⟩,
        ⟨⟨false,132843627393⟩,⟨false,133220761794⟩⟩,
        ⟨⟨true,13905584936⟩,⟨true,13854242101⟩⟩, ⟨⟨false,1468898579⟩,⟨false,1475609346⟩⟩,
        ⟨⟨true,158733510⟩,⟨true,157875948⟩⟩, ⟨⟨false,17160623⟩,⟨false,17268825⟩⟩,
        ⟨⟨true,1896466⟩,⟨true,1882830⟩⟩, ⟨⟨false,208148⟩,⟨false,209980⟩⟩,
        ⟨⟨true,23482⟩,⟨true,23089⟩⟩, ⟨⟨false,2495⟩,⟨false,2726⟩⟩, ⟨⟨true,408⟩,⟨true,201⟩⟩,
        ⟨⟨true,46⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13861623822975⟩,⟨false,13876061453068⟩⟩, [
        ⟨⟨false,13794007714048⟩,⟨false,13808474175796⟩⟩,
        ⟨⟨true,1341209570994⟩,⟨true,1338571955418⟩⟩,
        ⟨⟨false,134642559926⟩,⟨false,135027262770⟩⟩,
        ⟨⟨true,13967379298⟩,⟨true,13915538047⟩⟩, ⟨⟨false,1468127980⟩,⟨false,1474861027⟩⟩,
        ⟨⟨true,158229354⟩,⟨true,157372136⟩⟩, ⟨⟨false,17081188⟩,⟨false,17189134⟩⟩,
        ⟨⟨true,1886255⟩,⟨true,1872623⟩⟩, ⟨⟨false,206902⟩,⟨false,208782⟩⟩,
        ⟨⟨true,23366⟩,⟨true,22931⟩⟩, ⟨⟨false,2462⟩,⟨false,2743⟩⟩, ⟨⟨true,439⟩,⟨true,184⟩⟩], [
        ⟨⟨false,13861623822975⟩,⟨false,13876061453068⟩⟩,
        ⟨⟨true,1348201779359⟩,⟨true,1345560713331⟩⟩,
        ⟨⟨false,135379938836⟩,⟨false,135765667698⟩⟩,
        ⟨⟨true,14046604908⟩,⟨true,13994583577⟩⟩, ⟨⟨false,1476708013⟩,⟨false,1483468173⟩⟩,
        ⟨⟨true,159173872⟩,⟨true,158312845⟩⟩, ⟨⟨false,17185177⟩,⟨false,17293643⟩⟩,
        ⟨⟨true,1897894⟩,⟨true,1884194⟩⟩, ⟨⟨false,208201⟩,⟨false,210084⟩⟩,
        ⟨⟨true,23514⟩,⟨true,23073⟩⟩, ⟨⟨false,2479⟩,⟨false,2758⟩⟩, ⟨⟨true,440⟩,⟨true,185⟩⟩,
        ⟨⟨true,62⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14371210703695⟩,⟨false,14385886441196⟩⟩, [
        ⟨⟨false,14303186649157⟩,⟨false,14317892222761⟩⟩,
        ⟨⟨true,1361482303079⟩,⟨true,1358799105454⟩⟩,
        ⟨⟨false,135455439535⟩,⟨false,135843476962⟩⟩,
        ⟨⟨true,14000605699⟩,⟨true,13948565714⟩⟩, ⟨⟨false,1469483725⟩,⟨false,1476227648⟩⟩,
        ⟨⟨true,158286120⟩,⟨true,157428301⟩⟩, ⟨⟨false,17083515⟩,⟨false,17191534⟩⟩,
        ⟨⟨true,1886380⟩,⟨true,1872697⟩⟩, ⟨⟨false,206886⟩,⟨false,208814⟩⟩,
        ⟨⟨true,23398⟩,⟨true,22915⟩⟩, ⟨⟨false,2446⟩,⟨false,2775⟩⟩, ⟨⟨true,471⟩,⟨true,168⟩⟩], [
        ⟨⟨false,14371210703695⟩,⟨false,14385886441196⟩⟩,
        ⟨⟨true,1368491077677⟩,⟨true,1365804438178⟩⟩,
        ⟨⟨false,136193498821⟩,⟨false,136582563282⟩⟩,
        ⟨⟨true,14079859605⟩,⟨true,14027639436⟩⟩, ⟨⟨false,1478064940⟩,⟨false,1484835979⟩⟩,
        ⟨⟨true,159230688⟩,⟨true,158369061⟩⟩, ⟨⟨false,17187507⟩,⟨false,17296045⟩⟩,
        ⟨⟨true,1898019⟩,⟨true,1884268⟩⟩, ⟨⟨false,208185⟩,⟨false,210116⟩⟩,
        ⟨⟨true,23546⟩,⟨true,23057⟩⟩, ⟨⟨false,2463⟩,⟨false,2790⟩⟩, ⟨⟨true,472⟩,⟨true,169⟩⟩,
        ⟨⟨true,78⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14676356178129⟩,⟨false,14691129301864⟩⟩, [
        ⟨⟨false,14608235843208⟩,⟨false,14623039178670⟩⟩,
        ⟨⟨true,1369036142102⟩,⟨true,1366330105084⟩⟩,
        ⟨⟨false,135647030187⟩,⟨false,136036189532⟩⟩,
        ⟨⟨true,14005654967⟩,⟨true,13953570944⟩⟩, ⟨⟨false,1469617499⟩,⟨false,1476363038⟩⟩,
        ⟨⟨true,158289840⟩,⟨true,157431928⟩⟩, ⟨⟨false,17083592⟩,⟨false,17191662⟩⟩,
        ⟨⟨true,1886412⟩,⟨true,1872681⟩⟩, ⟨⟨false,206870⟩,⟨false,208846⟩⟩,
        ⟨⟨true,23430⟩,⟨true,22899⟩⟩, ⟨⟨false,2430⟩,⟨false,2807⟩⟩, ⟨⟨true,503⟩,⟨true,152⟩⟩], [
        ⟨⟨false,14676356178129⟩,⟨false,14691129301864⟩⟩,
        ⟨⟨true,1376047429746⟩,⟨true,1373337952898⟩⟩,
        ⟨⟨false,136385156694⟩,⟨false,136775343236⟩⟩,
        ⟨⟨true,14084910715⟩,⟨true,14032646500⟩⟩, ⟨⟨false,1478198764⟩,⟨false,1484971420⟩⟩,
        ⟨⟨true,159234410⟩,⟨true,158372690⟩⟩, ⟨⟨false,17187584⟩,⟨false,17296173⟩⟩,
        ⟨⟨true,1898051⟩,⟨true,1884252⟩⟩, ⟨⟨false,208169⟩,⟨false,210148⟩⟩,
        ⟨⟨true,23578⟩,⟨true,23041⟩⟩, ⟨⟨false,2447⟩,⟨false,2822⟩⟩, ⟨⟨true,504⟩,⟨true,153⟩⟩,
        ⟨⟨true,94⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14857419077670⟩,⟨false,14872223183924⟩⟩, [
        ⟨⟨false,14789288658786⟩,⟨false,14804123054163⟩⟩,
        ⟨⟨true,1370779564781⟩,⟨true,1368061821550⟩⟩,
        ⟨⟨false,135666993489⟩,⟨false,136056405629⟩⟩,
        ⟨⟨true,14005912954⟩,⟨true,13953824141⟩⟩, ⟨⟨false,1469620873⟩,⟨false,1476366536⟩⟩,
        ⟨⟨true,158289915⟩,⟨true,157431955⟩⟩, ⟨⟨false,17083576⟩,⟨false,17191694⟩⟩,
        ⟨⟨true,1886444⟩,⟨true,1872665⟩⟩, ⟨⟨false,206854⟩,⟨false,208878⟩⟩,
        ⟨⟨true,23462⟩,⟨true,22883⟩⟩, ⟨⟨false,2414⟩,⟨false,2839⟩⟩, ⟨⟨true,535⟩,⟨true,136⟩⟩], [
        ⟨⟨false,14857419077670⟩,⟨false,14872223183924⟩⟩,
        ⟨⟨true,1377790980205⟩,⟨true,1375069797182⟩⟩,
        ⟨⟨false,136405121707⟩,⟨false,136795561058⟩⟩,
        ⟨⟨true,14085168725⟩,⟨true,14032899722⟩⟩, ⟨⟨false,1478202139⟩,⟨false,1484974918⟩⟩,
        ⟨⟨true,159234485⟩,⟨true,158372717⟩⟩, ⟨⟨false,17187568⟩,⟨false,17296205⟩⟩,
        ⟨⟨true,1898083⟩,⟨true,1884236⟩⟩, ⟨⟨false,208153⟩,⟨false,210180⟩⟩,
        ⟨⟨true,23610⟩,⟨true,23025⟩⟩, ⟨⟨false,2431⟩,⟨false,2854⟩⟩, ⟨⟨true,536⟩,⟨true,137⟩⟩,
        ⟨⟨true,110⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14963871552762⟩,⟨false,14978692874230⟩⟩, [
        ⟨⟨false,14895738425769⟩,⟨false,14910590067037⟩⟩,
        ⟨⟨true,1370185211144⟩,⟨true,1367460796108⟩⟩,
        ⟨⟨false,135672337412⟩,⟨false,136061832535⟩⟩,
        ⟨⟨true,14005858864⟩,⟨true,13953768833⟩⟩, ⟨⟨false,1469621441⟩,⟨false,1476367164⟩⟩,
        ⟨⟨true,158289928⟩,⟨true,157431920⟩⟩, ⟨⟨false,17083560⟩,⟨false,17191726⟩⟩,
        ⟨⟨true,1886461⟩,⟨true,1872634⟩⟩, ⟨⟨false,206838⟩,⟨false,208910⟩⟩,
        ⟨⟨true,23479⟩,⟨true,22852⟩⟩, ⟨⟨false,2398⟩,⟨false,2871⟩⟩, ⟨⟨true,552⟩,⟨true,105⟩⟩], [
        ⟨⟨false,14963871552762⟩,⟨false,14978692874230⟩⟩,
        ⟨⟨true,1377196599090⟩,⟨true,1374468744527⟩⟩,
        ⟨⟨false,136410465930⟩,⟨false,136800988267⟩⟩,
        ⟨⟨true,14085114632⟩,⟨true,14032844410⟩⟩, ⟨⟨false,1478202707⟩,⟨false,1484975546⟩⟩,
        ⟨⟨true,159234498⟩,⟨true,158372682⟩⟩, ⟨⟨false,17187552⟩,⟨false,17296237⟩⟩,
        ⟨⟨true,1898100⟩,⟨true,1884205⟩⟩, ⟨⟨false,208137⟩,⟨false,210212⟩⟩,
        ⟨⟨true,23627⟩,⟨true,22994⟩⟩, ⟨⟨false,2415⟩,⟨false,2886⟩⟩, ⟨⟨true,553⟩,⟨true,106⟩⟩,
        ⟨⟨true,126⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15025884072625⟩,⟨false,15040725273585⟩⟩, [
        ⟨⟨false,14957736752027⟩,⟨false,14972608350455⟩⟩,
        ⟨⟨true,1368890801001⟩,⟨true,1366162058769⟩⟩,
        ⟨⟨false,135700558471⟩,⟨false,136090223043⟩⟩,
        ⟨⟨true,14005218870⟩,⟨true,13953123151⟩⟩, ⟨⟨false,1469636450⟩,⟨false,1476382384⟩⟩,
        ⟨⟨true,158289588⟩,⟨true,157431528⟩⟩, ⟨⟨false,17083547⟩,⟨false,17191762⟩⟩,
        ⟨⟨true,1886477⟩,⟨true,1872602⟩⟩, ⟨⟨false,206822⟩,⟨false,208942⟩⟩,
        ⟨⟨true,23495⟩,⟨true,22820⟩⟩, ⟨⟨false,2382⟩,⟨false,2903⟩⟩, ⟨⟨true,568⟩,⟨true,73⟩⟩], [
        ⟨⟨false,15025884072625⟩,⟨false,15040725273585⟩⟩,
        ⟨⟨true,1375901867029⟩,⟨true,1373169686181⟩⟩,
        ⟨⟨false,136438694549⟩,⟨false,136829386332⟩⟩,
        ⟨⟨true,14084474457⟩,⟨true,14032198543⟩⟩, ⟨⟨false,1478217722⟩,⟨false,1484990769⟩⟩,
        ⟨⟨true,159234157⟩,⟨true,158372290⟩⟩, ⟨⟨false,17187539⟩,⟨false,17296273⟩⟩,
        ⟨⟨true,1898116⟩,⟨true,1884173⟩⟩, ⟨⟨false,208121⟩,⟨false,210244⟩⟩,
        ⟨⟨true,23643⟩,⟨true,22962⟩⟩, ⟨⟨false,2399⟩,⟨false,2918⟩⟩, ⟨⟨true,569⟩,⟨true,74⟩⟩,
        ⟨⟨true,142⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15061680183174⟩,⟨false,15076538712261⟩⟩, [
        ⟨⟨false,14993508906716⟩,⟨false,15008397911120⟩⟩,
        ⟨⟨true,1367593800914⟩,⟨true,1364862133887⟩⟩,
        ⟨⟨false,135748278513⟩,⟨false,136138136960⟩⟩,
        ⟨⟨true,14003437596⟩,⟨true,13951331609⟩⟩, ⟨⟨false,1469703846⟩,⟨false,1476450325⟩⟩,
        ⟨⟨true,158287025⟩,⟨true,157428895⟩⟩, ⟨⟨false,17083623⟩,⟨false,17191888⟩⟩,
        ⟨⟨true,1886493⟩,⟨true,1872570⟩⟩, ⟨⟨false,206806⟩,⟨false,208974⟩⟩,
        ⟨⟨true,23511⟩,⟨true,22788⟩⟩, ⟨⟨false,2366⟩,⟨false,2935⟩⟩, ⟨⟨true,584⟩,⟨true,41⟩⟩], [
        ⟨⟨false,15061680183174⟩,⟨false,15076538712261⟩⟩,
        ⟨⟨true,1374603972806⟩,⟨true,1371868868383⟩⟩,
        ⟨⟨false,136486448435⟩,⟨false,136877334098⟩⟩,
        ⟨⟨true,14082691888⟩,⟨true,14030405698⟩⟩, ⟨⟨false,1478285170⟩,⟨false,1485058762⟩⟩,
        ⟨⟨true,159231592⟩,⟨true,158369656⟩⟩, ⟨⟨false,17187615⟩,⟨false,17296399⟩⟩,
        ⟨⟨true,1898132⟩,⟨true,1884141⟩⟩, ⟨⟨false,208105⟩,⟨false,210276⟩⟩,
        ⟨⟨true,23659⟩,⟨true,22930⟩⟩, ⟨⟨false,2383⟩,⟨false,2950⟩⟩, ⟨⟨true,585⟩,⟨true,42⟩⟩,
        ⟨⟨true,158⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15082155241446⟩,⟨false,15097027125155⟩⟩, [
        ⟨⟨false,15013956323388⟩,⟨false,15028858742225⟩⟩,
        ⟨⟨true,1366536259997⟩,⟨true,1363802570418⟩⟩,
        ⟨⟨false,135803372777⟩,⟨false,136193412871⟩⟩,
        ⟨⟨true,14000546318⟩,⟨true,13948426955⟩⟩, ⟨⟨false,1469856655⟩,⟨false,1476604076⟩⟩,
        ⟨⟨true,158278912⟩,⟨true,157420677⟩⟩, ⟨⟨false,17084035⟩,⟨false,17192352⟩⟩,
        ⟨⟨true,1886494⟩,⟨true,1872523⟩⟩, ⟨⟨false,206790⟩,⟨false,209006⟩⟩,
        ⟨⟨true,23527⟩,⟨true,22756⟩⟩, ⟨⟨false,2350⟩,⟨false,2967⟩⟩, ⟨⟨true,600⟩,⟨true,9⟩⟩], [
        ⟨⟨false,15082155241446⟩,⟨false,15097027125155⟩⟩,
        ⟨⟨true,1373544981345⟩,⟨true,1370807855457⟩⟩,
        ⟨⟨false,136541619375⟩,⟨false,136932686722⟩⟩,
        ⟨⟨true,14079796530⟩,⟨true,14027496953⟩⟩, ⟨⟨false,1478438197⟩,⟨false,1485212731⟩⟩,
        ⟨⟨true,159223470⟩,⟨true,158361425⟩⟩, ⟨⟨false,17188027⟩,⟨false,17296864⟩⟩,
        ⟨⟨true,1898133⟩,⟨true,1884094⟩⟩, ⟨⟨false,208089⟩,⟨false,210308⟩⟩,
        ⟨⟨true,23675⟩,⟨true,22898⟩⟩, ⟨⟨false,2367⟩,⟨false,2982⟩⟩, ⟨⟨true,601⟩,⟨true,10⟩⟩,
        ⟨⟨true,174⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15093760298904⟩,⟨false,15108641757417⟩⟩, [
        ⟨⟨false,15025534984476⟩,⟨false,15040447017074⟩⟩,
        ⟨⟨true,1365757425334⟩,⟨true,1363022303891⟩⟩,
        ⟨⟨false,135855988122⟩,⟨false,136246183114⟩⟩,
        ⟨⟨true,13996976223⟩,⟨true,13944842378⟩⟩, ⟨⟨false,1470099945⟩,⟨false,1476848641⟩⟩,
        ⟨⟨true,158262284⟩,⟨true,157403900⟩⟩, ⟨⟨false,17085156⟩,⟨false,17193531⟩⟩,
        ⟨⟨true,1886439⟩,⟨true,1872419⟩⟩, ⟨⟨false,206774⟩,⟨false,209038⟩⟩,
        ⟨⟨true,23543⟩,⟨true,22724⟩⟩, ⟨⟨false,2334⟩,⟨false,2999⟩⟩, ⟨⟨true,616⟩,⟨false,23⟩⟩], [
        ⟨⟨false,15093760298904⟩,⟨false,15108641757417⟩⟩,
        ⟨⟨true,1372764355568⟩,⟨true,1370025798536⟩⟩,
        ⟨⟨false,136594356784⟩,⟨false,136985579118⟩⟩,
        ⟨⟨true,14076218080⟩,⟨true,14023904009⟩⟩, ⟨⟨false,1478682059⟩,⟨false,1485457873⟩⟩,
        ⟨⟨true,159206802⟩,⟨true,158344605⟩⟩, ⟨⟨false,17189148⟩,⟨false,17298047⟩⟩,
        ⟨⟨true,1898078⟩,⟨true,1883989⟩⟩, ⟨⟨false,208073⟩,⟨false,210340⟩⟩,
        ⟨⟨true,23691⟩,⟨true,22866⟩⟩, ⟨⟨false,2351⟩,⟨false,3014⟩⟩, ⟨⟨true,617⟩,⟨false,22⟩⟩,
        ⟨⟨true,190⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15100278117735⟩,⟨false,15115166110557⟩⟩, [
        ⟨⟨false,15032030343095⟩,⟨false,15046948931757⟩⟩,
        ⟨⟨true,1365219019596⟩,⟨true,1362482889376⟩⟩,
        ⟨⟨false,135900746252⟩,⟨false,136291065839⟩⟩,
        ⟨⟨true,13993244660⟩,⟨true,13941096824⟩⟩, ⟨⟨false,1470411951⟩,⟨false,1477162135⟩⟩,
        ⟨⟨true,158236140⟩,⟨true,157377562⟩⟩, ⟨⟨false,17087332⟩,⟨false,17195771⟩⟩,
        ⟨⟨true,1886278⟩,⟨true,1872209⟩⟩, ⟨⟨false,206765⟩,⟨false,209077⟩⟩,
        ⟨⟨true,23559⟩,⟨true,22692⟩⟩, ⟨⟨false,2318⟩,⟨false,3031⟩⟩, ⟨⟨true,632⟩,⟨false,55⟩⟩], [
        ⟨⟨false,15100278117735⟩,⟨false,15115166110557⟩⟩,
        ⟨⟨true,1372224077212⟩,⟨true,1369484511519⟩⟩,
        ⟨⟨false,136639271494⟩,⟨false,137030618564⟩⟩,
        ⟨⟨true,14072473387⟩,⟨true,14020145300⟩⟩, ⟨⟨false,1478995169⟩,⟨false,1485772478⟩⟩,
        ⟨⟨true,159180565⟩,⟨true,158318176⟩⟩, ⟨⟨false,17191333⟩,⟨false,17300293⟩⟩,
        ⟨⟨true,1897917⟩,⟨true,1883779⟩⟩, ⟨⟨false,208064⟩,⟨false,210379⟩⟩,
        ⟨⟨true,23707⟩,⟨true,22834⟩⟩, ⟨⟨false,2335⟩,⟨false,3046⟩⟩, ⟨⟨true,633⟩,⟨false,54⟩⟩,
        ⟨⟨true,206⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15103905473176⟩,⟨false,15118797763207⟩⟩, [
        ⟨⟨false,15035640043682⟩,⟨false,15050562939506⟩⟩,
        ⟨⟨true,1364863110036⟩,⟨true,1362126281651⟩⟩,
        ⟨⟨false,135935911051⟩,⟨false,136326327244⟩⟩,
        ⟨⟨true,13989763143⟩,⟨true,13937602772⟩⟩, ⟨⟨false,1470757350⟩,⟨false,1477509095⟩⟩,
        ⟨⟨true,158201821⟩,⟨true,157343014⟩⟩, ⟨⟨false,17090731⟩,⟨false,17199237⟩⟩,
        ⟨⟨true,1885961⟩,⟨true,1871840⟩⟩, ⟨⟨false,206774⟩,⟨false,209134⟩⟩,
        ⟨⟨true,23575⟩,⟨true,22660⟩⟩, ⟨⟨false,2302⟩,⟨false,3063⟩⟩, ⟨⟨true,648⟩,⟨false,87⟩⟩], [
        ⟨⟨false,15103905473176⟩,⟨false,15118797763207⟩⟩,
        ⟨⟨true,1371866419653⟩,⟨true,1369126155391⟩⟩,
        ⟨⟨false,136674609723⟩,⟨false,137066053581⟩⟩,
        ⟨⟨true,14068974627⟩,⟨true,14016633972⟩⟩, ⟨⟨false,1479342285⟩,⟨false,1486121161⟩⟩,
        ⟨⟨true,159146075⟩,⟨true,158283458⟩⟩, ⟨⟨false,17194748⟩,⟨false,17303777⟩⟩,
        ⟨⟨true,1897597⟩,⟨true,1883409⟩⟩, ⟨⟨false,208073⟩,⟨false,210437⟩⟩,
        ⟨⟨true,23723⟩,⟨true,22802⟩⟩, ⟨⟨false,2319⟩,⟨false,3078⟩⟩, ⟨⟨true,649⟩,⟨false,86⟩⟩,
        ⟨⟨true,222⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15105905845236⟩,⟨false,15120800878724⟩⟩, [
        ⟨⟨false,15037627331918⟩,⟨false,15052552974011⟩⟩,
        ⟨⟨true,1364635792972⟩,⟨true,1361898491386⟩⟩,
        ⟨⟨false,135961953298⟩,⟨false,136352442276⟩⟩,
        ⟨⟨true,13986775032⟩,⟨true,13934604058⟩⟩, ⟨⟨false,1471100730⟩,⟨false,1477853990⟩⟩,
        ⟨⟨true,158162320⟩,⟨true,157303264⟩⟩, ⟨⟨false,17095264⟩,⟨false,17203846⟩⟩,
        ⟨⟨true,1885458⟩,⟨true,1871287⟩⟩, ⟨⟨false,206811⟩,⟨false,209219⟩⟩,
        ⟨⟨true,23591⟩,⟨true,22628⟩⟩, ⟨⟨false,2286⟩,⟨false,3095⟩⟩, ⟨⟨true,664⟩,⟨false,119⟩⟩], [
        ⟨⟨false,15105905845236⟩,⟨false,15120800878724⟩⟩,
        ⟨⟨true,1371637601298⟩,⟨true,1368896863079⟩⟩,
        ⟨⟨false,136700824506⟩,⟨false,137092341358⟩⟩,
        ⟨⟨true,14065966656⟩,⟨true,14013615359⟩⟩, ⟨⟨false,1479687953⟩,⟨false,1486468348⟩⟩,
        ⟨⟨true,159106310⟩,⟨true,158243444⟩⟩, ⟨⟨false,17199312⟩,⟨false,17308415⟩⟩,
        ⟨⟨true,1897093⟩,⟨true,1882853⟩⟩, ⟨⟨false,208110⟩,⟨false,210523⟩⟩,
        ⟨⟨true,23739⟩,⟨true,22770⟩⟩, ⟨⟨false,2303⟩,⟨false,3110⟩⟩, ⟨⟨true,665⟩,⟨false,118⟩⟩,
        ⟨⟨true,238⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,991523878620⟩,⟨true,981706810514⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,991523878620⟩,⟨true,981706810514⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z5B1
