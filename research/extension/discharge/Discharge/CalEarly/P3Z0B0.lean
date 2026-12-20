import Discharge.CalEarly.P3Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z0B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z0D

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

private def midA : Iv := ⟨⟨false,22334675922596⟩,⟨false,22336716356741⟩⟩
private def halfA : Iv := ⟨⟨false,4004266374739⟩,⟨false,4004329894172⟩⟩
private def midB : Iv := ⟨⟨false,30555498762874⟩,⟨false,30556550739664⟩⟩
private def halfB : Iv := ⟨⟨false,4215504488752⟩,⟨false,4216556465542⟩⟩
private def midDiff : Iv := ⟨⟨true,8220822840282⟩,⟨true,8219834382921⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131685380580⟩,⟨true,4131633237745⟩⟩,
    ⟨⟨false,131890578645⟩,⟨false,131891511953⟩⟩, ⟨⟨false,1164146885⟩,⟨false,1164237877⟩⟩,
    ⟨⟨true,13633600⟩,⟨true,13633459⟩⟩, ⟨⟨true,1033018⟩,⟨true,1032924⟩⟩,
    ⟨⟨false,11018⟩,⟨false,11022⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131628874193⟩,⟨false,4131689780233⟩⟩,
    ⟨⟨false,134268037690⟩,⟨false,134304087313⟩⟩, ⟨⟨false,1501560292⟩,⟨false,1502236866⟩⟩,
    ⟨⟨true,13302483⟩,⟨true,13289296⟩⟩, ⟨⟨true,1394507⟩,⟨true,1393185⟩⟩,
    ⟨⟨false,6717⟩,⟨false,6744⟩⟩, ⟨⟨false,2224⟩,⟨false,2233⟩⟩, ⟨⟨false,19⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1750715907383⟩,⟨false,1751288381225⟩⟩, [
        ⟨⟨false,1739752155467⟩,⟨false,1740329784334⟩⟩,
        ⟨⟨true,194943559211⟩,⟨true,194789698728⟩⟩,
        ⟨⟨false,21839478330⟩,⟨false,21866951299⟩⟩, ⟨⟨true,2456205651⟩,⟨true,2451948250⟩⟩,
        ⟨⟨false,275655883⟩,⟨false,276269272⟩⟩, ⟨⟨true,31116113⟩,⟨true,31031538⟩⟩,
        ⟨⟨false,3497924⟩,⟨false,3509271⟩⟩, ⟨⟨true,396305⟩,⟨true,394793⟩⟩,
        ⟨⟨false,44600⟩,⟨false,44827⟩⟩, ⟨⟨true,5097⟩,⟨true,5024⟩⟩,
        ⟨⟨false,546⟩,⟨false,599⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1750715907383⟩,⟨false,1751288381225⟩⟩,
        ⟨⟨true,196174495027⟩,⟨true,196020624050⟩⟩,
        ⟨⟨false,21977864014⟩,⟨false,22005405816⟩⟩, ⟨⟨true,2471799865⟩,⟨true,2467526939⟩⟩,
        ⟨⟨false,277411959⟩,⟨false,278027996⟩⟩, ⟨⟨true,31314722⟩,⟨true,31229745⟩⟩,
        ⟨⟨false,3520328⟩,⟨false,3531728⟩⟩, ⟨⟨true,398850⟩,⟨true,397325⟩⟩,
        ⟨⟨false,44888⟩,⟨false,45114⟩⟩, ⟨⟨true,5129⟩,⟨true,5057⟩⟩,
        ⟨⟨false,551⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3032656421070⟩,⟨false,3033599440998⟩⟩, [
        ⟨⟨false,3015602438092⟩,⟨false,3016554390930⟩⟩,
        ⟨⟨true,319381759354⟩,⟨true,319126075588⟩⟩,
        ⟨⟨false,33978754240⟩,⟨false,34022710255⟩⟩, ⟨⟨true,3645814059⟩,⟨true,3639288579⟩⟩,
        ⟨⟨false,391997649⟩,⟨false,392899154⟩⟩, ⟨⟨true,42570947⟩,⟨true,42451438⟩⟩,
        ⟨⟨false,4620815⟩,⟨false,4636292⟩⟩, ⟨⟨true,507397⟩,⟨true,505378⟩⟩,
        ⟨⟨false,55491⟩,⟨false,55812⟩⟩, ⟨⟨true,6207⟩,⟨true,6078⟩⟩,
        ⟨⟨false,627⟩,⟨false,730⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3032656421070⟩,⟨false,3033599440998⟩⟩,
        ⟨⟨true,321208344122⟩,⟨true,320952689843⟩⟩,
        ⟨⟨false,34175509074⟩,⟨false,34219563072⟩⟩, ⟨⟨true,3667143921⟩,⟨true,3660596732⟩⟩,
        ⟨⟨false,394317102⟩,⟨false,395222193⟩⟩, ⟨⟨true,42825172⟩,⟨true,42705134⟩⟩,
        ⟨⟨false,4648692⟩,⟨false,4664241⟩⟩, ⟨⟨true,510482⟩,⟨true,508450⟩⟩,
        ⟨⟨false,55834⟩,⟨false,56154⟩⟩, ⟨⟨true,6243⟩,⟨true,6118⟩⟩,
        ⟨⟨false,632⟩,⟨false,737⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3963597936651⟩,⟨false,3964774766583⟩⟩, [
        ⟨⟨false,3943340603358⟩,⟨false,3944528959880⟩⟩,
        ⟨⟨true,396334451682⟩,⟨true,396011689803⟩⟩,
        ⟨⟨false,40366907678⟩,⟨false,40420498358⟩⟩, ⟨⟨true,4179074369⟩,⟨true,4171398286⟩⟩,
        ⟨⟨false,436430534⟩,⟨false,437458032⟩⟩, ⟨⟨true,46303409⟩,⟨true,46170754⟩⟩,
        ⟨⟨false,4932873⟩,⟨false,4949705⟩⟩, ⟨⟨true,533789⟩,⟨true,531606⟩⟩,
        ⟨⟨false,57678⟩,⟨false,58059⟩⟩, ⟨⟨true,6418⟩,⟨true,6240⟩⟩,
        ⟨⟨false,618⟩,⟨false,770⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3963597936651⟩,⟨false,3964774766583⟩⟩,
        ⟨⟨true,398427824619⟩,⟨true,398105133225⟩⟩,
        ⟨⟨false,40585943777⟩,⟨false,40639644033⟩⟩, ⟨⟨true,4202271595⟩,⟨true,4194571546⟩⟩,
        ⟨⟨false,438906477⟩,⟨false,439937867⟩⟩, ⟨⟨true,46570830⟩,⟨true,46437610⟩⟩,
        ⟨⟨false,4961859⟩,⟨false,4978766⟩⟩, ⟨⟨true,536966⟩,⟨true,534775⟩⟩,
        ⟨⟨false,58032⟩,⟨false,58409⟩⟩, ⟨⟨true,6454⟩,⟨true,6280⟩⟩,
        ⟨⟨false,623⟩,⟨false,777⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4634067786633⟩,⟨false,4635387630685⟩⟩, [
        ⟨⟨false,4612243668370⟩,⟨false,4613576705644⟩⟩,
        ⟨⟨true,442015094740⟩,⟨true,441648216092⟩⟩,
        ⟨⟨false,43492372340⟩,⟨false,43551410984⟩⟩, ⟨⟨true,4394472841⟩,⟨true,4386249790⟩⟩,
        ⟨⟨false,451253885⟩,⟨false,452331440⟩⟩, ⟨⟨true,47334122⟩,⟨true,47197090⟩⟩,
        ⟨⟨false,5004164⟩,⟨false,5021393⟩⟩, ⟨⟨true,538812⟩,⟨true,536556⟩⟩,
        ⟨⟨false,58001⟩,⟨false,58434⟩⟩, ⟨⟨true,6467⟩,⟨true,6240⟩⟩,
        ⟨⟨false,602⟩,⟨false,802⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4634067786633⟩,⟨false,4635387630685⟩⟩,
        ⟨⟨true,444216144953⟩,⟨true,443849364432⟩⟩,
        ⟨⟨false,43718839421⟩,⟨false,43777991925⟩⟩, ⟨⟨true,4418185323⟩,⟨true,4409937565⟩⟩,
        ⟨⟨false,453765575⟩,⟨false,454847106⟩⟩, ⟨⟨true,47604044⟩,⟨true,47466435⟩⟩,
        ⟨⟨false,5033325⟩,⟨false,5050631⟩⟩, ⟨⟨true,541999⟩,⟨true,539737⟩⟩,
        ⟨⟨false,58355⟩,⟨false,58784⟩⟩, ⟨⟨true,6503⟩,⟨true,6280⟩⟩,
        ⟨⟨false,607⟩,⟨false,809⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5112960729092⟩,⟨false,5114364619250⟩⟩, [
        ⟨⟨false,5090445991080⟩,⟨false,5091864063440⟩⟩,
        ⟨⟨true,467632303091⟩,⟨true,467236386367⟩⟩,
        ⟨⟨false,44870135113⟩,⟨false,44932110907⟩⟩, ⟨⟨true,4469344184⟩,⟨true,4460884587⟩⟩,
        ⟨⟨false,455320628⟩,⟨false,456415487⟩⟩, ⟨⟨true,47558173⟩,⟨true,47419915⟩⟩,
        ⟨⟨false,5016424⟩,⟨false,5033767⟩⟩, ⟨⟨true,539522⟩,⟨true,537212⟩⟩,
        ⟨⟨false,58015⟩,⟨false,58496⟩⟩, ⟨⟨true,6499⟩,⟨true,6224⟩⟩,
        ⟨⟨false,586⟩,⟨false,834⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5112960729092⟩,⟨false,5114364619250⟩⟩,
        ⟨⟨true,469870750577⟩,⟨true,469474946323⟩⟩,
        ⟨⟨false,45098640716⟩,⟨false,45160731795⟩⟩, ⟨⟨true,4493168571⟩,⟨true,4484684064⟩⟩,
        ⟨⟨false,457838476⟩,⟨false,458937323⟩⟩, ⟨⟨true,47828436⟩,⟨true,47689600⟩⟩,
        ⟨⟨false,5045599⟩,⟨false,5063022⟩⟩, ⟨⟨true,542709⟩,⟨true,540395⟩⟩,
        ⟨⟨false,58369⟩,⟨false,58846⟩⟩, ⟨⟨true,6535⟩,⟨true,6264⟩⟩,
        ⟨⟨false,591⟩,⟨false,841⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5452195178617⟩,⟨false,5453645796254⟩⟩, [
        ⟨⟨false,5429422488617⟩,⟨false,5430887813598⟩⟩,
        ⟨⟨true,480778077328⟩,⟨true,480362970022⟩⟩,
        ⟨⟨false,45384575373⟩,⟨false,45448018610⟩⟩, ⟨⟨true,4489824432⟩,⟨true,4481276895⟩⟩,
        ⟨⟨false,456137662⟩,⟨false,457237321⟩⟩, ⟨⟨true,47591499⟩,⟨true,47452964⟩⟩,
        ⟨⟨false,5017752⟩,⟨false,5035152⟩⟩, ⟨⟨true,539601⟩,⟨true,537243⟩⟩,
        ⟨⟨false,57999⟩,⟨false,58528⟩⟩, ⟨⟨true,6531⟩,⟨true,6208⟩⟩,
        ⟨⟨false,570⟩,⟨false,866⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5452195178617⟩,⟨false,5453645796254⟩⟩,
        ⟨⟨true,483026744310⟩,⟨true,482611755025⟩⟩,
        ⟨⟨false,45613490655⟩,⟨false,45677049591⟩⟩, ⟨⟨true,4513665442⟩,⟨true,4505092953⟩⟩,
        ⟨⟨false,458656184⟩,⟨false,459759836⟩⟩, ⟨⟨true,47861790⟩,⟨true,47722675⟩⟩,
        ⟨⟨false,5046930⟩,⟨false,5064407⟩⟩, ⟨⟨true,542788⟩,⟨true,540426⟩⟩,
        ⟨⟨false,58353⟩,⟨false,58878⟩⟩, ⟨⟨true,6567⟩,⟨true,6248⟩⟩,
        ⟨⟨false,575⟩,⟨false,873⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5690516988420⟩,⟨false,5691991446235⟩⟩, [
        ⟨⟨false,5667673958868⟩,⟨false,5669163352597⟩⟩,
        ⟨⟨true,486478301108⟩,⟨true,486050416538⟩⟩,
        ⟨⟨false,45524686245⟩,⟨false,45588762547⟩⟩, ⟨⟨true,4493398606⟩,⟨true,4484826495⟩⟩,
        ⟨⟨false,456229774⟩,⟨false,457330341⟩⟩, ⟨⟨true,47593991⟩,⟨true,47455384⟩⟩,
        ⟨⟨false,5017794⟩,⟨false,5035242⟩⟩, ⟨⟨true,539633⟩,⟨true,537227⟩⟩,
        ⟨⟨false,57983⟩,⟨false,58560⟩⟩, ⟨⟨true,6563⟩,⟨true,6192⟩⟩,
        ⟨⟨false,554⟩,⟨false,898⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5690516988420⟩,⟨false,5691991446235⟩⟩,
        ⟨⟨true,488728748711⟩,⟨true,488300983408⟩⟩,
        ⟨⟨false,45753647775⟩,⟨false,45817839862⟩⟩, ⟨⟨true,4517240848⟩,⟨true,4508643778⟩⟩,
        ⟨⟨false,458748333⟩,⟨false,459852888⟩⟩, ⟨⟨true,47864283⟩,⟨true,47725095⟩⟩,
        ⟨⟨false,5046972⟩,⟨false,5064497⟩⟩, ⟨⟨true,542820⟩,⟨true,540410⟩⟩,
        ⟨⟨false,58337⟩,⟨false,58910⟩⟩, ⟨⟨true,6599⟩,⟨true,6232⟩⟩,
        ⟨⟨false,559⟩,⟨false,905⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5856563575839⟩,⟨false,5858048389946⟩⟩, [
        ⟨⟨false,5833712295296⟩,⟨false,5835212099001⟩⟩,
        ⟨⟨true,487973257085⟩,⟨true,487536775541⟩⟩,
        ⟨⟨false,45541044503⟩,⟨false,45605299631⟩⟩, ⟨⟨true,4493601248⟩,⟨true,4485025853⟩⟩,
        ⟨⟨false,456232330⟩,⟨false,457332992⟩⟩, ⟨⟨true,47594054⟩,⟨true,47455397⟩⟩,
        ⟨⟨false,5017778⟩,⟨false,5035274⟩⟩, ⟨⟨true,539665⟩,⟨true,537211⟩⟩,
        ⟨⟨false,57967⟩,⟨false,58592⟩⟩, ⟨⟨true,6595⟩,⟨true,6176⟩⟩,
        ⟨⟨false,538⟩,⟨false,930⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5856563575839⟩,⟨false,5858048389946⟩⟩,
        ⟨⟨true,490223805198⟩,⟨true,489787442908⟩⟩,
        ⟨⟨false,45770007328⟩,⟨false,45834378252⟩⟩, ⟨⟨true,4517443507⟩,⟨true,4508843154⟩⟩,
        ⟨⟨false,458750890⟩,⟨false,459855540⟩⟩, ⟨⟨true,47864346⟩,⟨true,47725108⟩⟩,
        ⟨⟨false,5046956⟩,⟨false,5064529⟩⟩, ⟨⟨true,542852⟩,⟨true,540394⟩⟩,
        ⟨⟨false,58321⟩,⟨false,58942⟩⟩, ⟨⟨true,6631⟩,⟨true,6216⟩⟩,
        ⟨⟨false,543⟩,⟨false,937⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5971297106432⟩,⟨false,5972789034422⟩⟩, [
        ⟨⟨false,5948442672616⟩,⟨false,5949949617792⟩⟩,
        ⟨⟨true,487286777333⟩,⟨true,486844425024⟩⟩,
        ⟨⟨false,45547283523⟩,⟨false,45611618211⟩⟩, ⟨⟨true,4493537239⟩,⟨true,4484960631⟩⟩,
        ⟨⟨false,456233017⟩,⟨false,457333737⟩⟩, ⟨⟨true,47594067⟩,⟨true,47455362⟩⟩,
        ⟨⟨false,5017762⟩,⟨false,5035306⟩⟩, ⟨⟨true,539682⟩,⟨true,537180⟩⟩,
        ⟨⟨false,57951⟩,⟨false,58624⟩⟩, ⟨⟨true,6612⟩,⟨true,6145⟩⟩,
        ⟨⟨false,522⟩,⟨false,962⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5971297106432⟩,⟨false,5972789034422⟩⟩,
        ⟨⟨true,489537292997⟩,⟨true,489095060218⟩⟩,
        ⟨⟨false,45776246703⟩,⟨false,45840697190⟩⟩, ⟨⟨true,4517379495⟩,⟨true,4508777927⟩⟩,
        ⟨⟨false,458751577⟩,⟨false,459856285⟩⟩, ⟨⟨true,47864359⟩,⟨true,47725073⟩⟩,
        ⟨⟨false,5046940⟩,⟨false,5064561⟩⟩, ⟨⟨true,542869⟩,⟨true,540363⟩⟩,
        ⟨⟨false,58305⟩,⟨false,58974⟩⟩, ⟨⟨true,6648⟩,⟨true,6185⟩⟩,
        ⟨⟨false,527⟩,⟨false,969⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6049919073311⟩,⟨false,6051419175733⟩⟩, [
        ⟨⟨false,6027046426044⟩,⟨false,6028561623367⟩⟩,
        ⟨⟨true,485633240288⟩,⟨true,485186813322⟩⟩,
        ⟨⟨false,45583546487⟩,⟨false,45648043866⟩⟩, ⟨⟨true,4492711604⟩,⟨true,4484129296⟩⟩,
        ⟨⟨false,456252431⟩,⟨false,457353360⟩⟩, ⟨⟨true,47593621⟩,⟨true,47454863⟩⟩,
        ⟨⟨false,5017752⟩,⟨false,5035344⟩⟩, ⟨⟨true,539698⟩,⟨true,537148⟩⟩,
        ⟨⟨false,57935⟩,⟨false,58656⟩⟩, ⟨⟨true,6628⟩,⟨true,6113⟩⟩,
        ⟨⟨false,506⟩,⟨false,994⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6049919073311⟩,⟨false,6051419175733⟩⟩,
        ⟨⟨true,487883341131⟩,⟨true,487437034737⟩⟩,
        ⟨⟨false,45812519427⟩,⟨false,45877132607⟩⟩, ⟨⟨true,4516553624⟩,⟨true,4507946353⟩⟩,
        ⟨⟨false,458770997⟩,⟨false,459875914⟩⟩, ⟨⟨true,47863913⟩,⟨true,47724574⟩⟩,
        ⟨⟨false,5046930⟩,⟨false,5064599⟩⟩, ⟨⟨true,542885⟩,⟨true,540331⟩⟩,
        ⟨⟨false,58289⟩,⟨false,59006⟩⟩, ⟨⟨true,6664⟩,⟨true,6153⟩⟩,
        ⟨⟨false,511⟩,⟨false,1001⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6103350862614⟩,⟨false,6104858779437⟩⟩, [
        ⟨⟨false,6080442703818⟩,⟨false,6081965806290⟩⟩,
        ⟨⟨true,483702709209⟩,⟨true,483253416253⟩⟩,
        ⟨⟨false,45654355897⟩,⟨false,45719049300⟩⟩, ⟨⟨true,4490077842⟩,⟨true,4481484829⟩⟩,
        ⟨⟨false,456351686⟩,⟨false,457453204⟩⟩, ⟨⟨true,47589855⟩,⟨true,47451024⟩⟩,
        ⟨⟨false,5017873⟩,⟨false,5035515⟩⟩, ⟨⟨true,539714⟩,⟨true,537116⟩⟩,
        ⟨⟨false,57919⟩,⟨false,58688⟩⟩, ⟨⟨true,6644⟩,⟨true,6081⟩⟩,
        ⟨⟨false,490⟩,⟨false,1026⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6103350862614⟩,⟨false,6104858779437⟩⟩,
        ⟨⟨true,485951489189⟩,⟨true,485502318472⟩⟩,
        ⟨⟨false,45883378634⟩,⟨false,45948187833⟩⟩, ⟨⟨true,4513917961⟩,⟨true,4505299982⟩⟩,
        ⟨⟨false,458870327⟩,⟨false,459975834⟩⟩, ⟨⟨true,47860144⟩,⟨true,47720732⟩⟩,
        ⟨⟨false,5047052⟩,⟨false,5064770⟩⟩, ⟨⟨true,542901⟩,⟨true,540299⟩⟩,
        ⟨⟨false,58273⟩,⟨false,59038⟩⟩, ⟨⟨true,6680⟩,⟨true,6121⟩⟩,
        ⟨⟨false,495⟩,⟨false,1033⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6139363737965⟩,⟨false,6140878455451⟩⟩, [
        ⟨⟨false,6116407718788⟩,⟨false,6117937706033⟩⟩,
        ⟨⟨true,481856336274⟩,⟨true,481405004267⟩⟩,
        ⟨⟨false,45749829447⟩,⟨false,45814718377⟩⟩, ⟨⟨true,4485105516⟩,⟨true,4476497902⟩⟩,
        ⟨⟨false,456612449⟩,⟨false,457715007⟩⟩, ⟨⟨true,47576107⟩,⟨true,47437164⟩⟩,
        ⟨⟨false,5018581⟩,⟨false,5036275⟩⟩, ⟨⟨true,539699⟩,⟨true,537053⟩⟩,
        ⟨⟨false,57903⟩,⟨false,58720⟩⟩, ⟨⟨true,6660⟩,⟨true,6049⟩⟩,
        ⟨⟨false,474⟩,⟨false,1058⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6139363737965⟩,⟨false,6140878455451⟩⟩,
        ⟨⟨true,484102623754⟩,⟨true,483651415910⟩⟩,
        ⟨⟨false,45978982917⟩,⟨false,46043987646⟩⟩, ⟨⟨true,4508938730⟩,⟨true,4500306147⟩⟩,
        ⟨⟨false,459131455⟩,⟨false,460238004⟩⟩, ⟨⟨true,47846379⟩,⟨true,47706854⟩⟩,
        ⟨⟨false,5047761⟩,⟨false,5065530⟩⟩, ⟨⟨true,542886⟩,⟨true,540236⟩⟩,
        ⟨⟨false,58257⟩,⟨false,59070⟩⟩, ⟨⟨true,6696⟩,⟨true,6089⟩⟩,
        ⟨⟨false,479⟩,⟨false,1065⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6163436068790⟩,⟨false,6164956364818⟩⟩, [
        ⟨⟨false,6140426435999⟩,⟨false,6141962070834⟩⟩,
        ⟨⟨true,480257040982⟩,⟨true,479804245752⟩⟩,
        ⟨⟨false,45856777531⟩,⟨false,45921843880⟩⟩, ⟨⟨true,4477922658⟩,⟨true,4469298020⟩⟩,
        ⟨⟨false,457096921⟩,⟨false,458200995⟩⟩, ⟨⟨true,47543315⟩,⟨true,47404202⟩⟩,
        ⟨⟨false,5020789⟩,⟨false,5038542⟩⟩, ⟨⟨true,539571⟩,⟨true,536875⟩⟩,
        ⟨⟨false,57889⟩,⟨false,58754⟩⟩, ⟨⟨true,6676⟩,⟨true,6017⟩⟩,
        ⟨⟨false,458⟩,⟨false,1090⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6163436068790⟩,⟨false,6164956364818⟩⟩,
        ⟨⟨true,482499727754⟩,⟨true,482047058511⟩⟩,
        ⟨⟨false,46086173875⟩,⟨false,46151356061⟩⟩, ⟨⟨true,4501739420⟩,⟨true,4493089802⟩⟩,
        ⟨⟨false,459617046⟩,⟨false,460725112⟩⟩, ⟨⟨true,47813511⟩,⟨true,47673812⟩⟩,
        ⟨⟨false,5049974⟩,⟨false,5067802⟩⟩, ⟨⟨true,542758⟩,⟨true,540058⟩⟩,
        ⟨⟨false,58243⟩,⟨false,59104⟩⟩, ⟨⟨true,6712⟩,⟨true,6057⟩⟩,
        ⟨⟨false,463⟩,⟨false,1097⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6179394153033⟩,⟨false,6180918836783⟩⟩, [
        ⟨⟨false,6156330877687⟩,⟨false,6157870952345⟩⟩,
        ⟨⟨true,478954533975⟩,⟨true,478500674396⟩⟩,
        ⟨⟨false,45963751966⟩,⟨false,46028970673⟩⟩, ⟨⟨true,4469111452⟩,⟨true,4460469039⟩⟩,
        ⟨⟨false,457824759⟩,⟨false,458930742⟩⟩, ⟨⟨true,47483044⟩,⟨true,47343693⟩⟩,
        ⟨⟨false,5025775⟩,⟨false,5043594⟩⟩, ⟨⟨true,539178⟩,⟨true,536433⟩⟩,
        ⟨⟨false,57900⟩,⟨false,58814⟩⟩, ⟨⟨true,6692⟩,⟨true,5985⟩⟩,
        ⟨⟨false,442⟩,⟨false,1122⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6179394153033⟩,⟨false,6180918836783⟩⟩,
        ⟨⟨true,481192802305⟩,⟨true,480739070395⟩⟩,
        ⟨⟨false,46193513294⟩,⟨false,46258847921⟩⟩, ⟨⟨true,4492897980⟩,⟨true,4484230565⟩⟩,
        ⟨⟨false,460347397⟩,⟨false,461457373⟩⟩, ⟨⟨true,47753029⟩,⟨true,47613095⟩⟩,
        ⟨⟨false,5054977⟩,⟨false,5072868⟩⟩, ⟨⟨true,542364⟩,⟨true,539613⟩⟩,
        ⟨⟨false,58255⟩,⟨false,59164⟩⟩, ⟨⟨true,6728⟩,⟨true,6025⟩⟩,
        ⟨⟨false,447⟩,⟨false,1129⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6189885847321⟩,⟨false,6191413872428⟩⟩, [
        ⟨⟨false,6166772906148⟩,⟨false,6168316358845⟩⟩,
        ⟨⟨true,477938857522⟩,⟨true,477484209361⟩⟩,
        ⟨⟨false,46062746651⟩,⟨false,46128091523⟩⟩, ⟨⟨true,4459442876⟩,⟨true,4450783226⟩⟩,
        ⟨⟨false,458771013⟩,⟨false,459879163⟩⟩, ⟨⟨true,47390266⟩,⟨true,47250613⟩⟩,
        ⟨⟨false,5034871⟩,⟨false,5052767⟩⟩, ⟨⟨true,538303⟩,⟨true,535509⟩⟩,
        ⟨⟨false,57965⟩,⟨false,58927⟩⟩, ⟨⟨true,6708⟩,⟨true,5953⟩⟩,
        ⟨⟨false,426⟩,⟨false,1154⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6189885847321⟩,⟨false,6191413872428⟩⟩,
        ⟨⟨true,480172275005⟩,⟨true,479717755749⟩⟩,
        ⟨⟨false,46292982727⟩,⟨false,46358443648⟩⟩, ⟨⟨true,4483182846⟩,⟨true,4474498161⟩⟩,
        ⟨⟨false,461298227⟩,⟨false,462410374⟩⟩, ⟨⟨true,47659798⟩,⟨true,47519564⟩⟩,
        ⟨⟨false,5064120⟩,⟨false,5082088⟩⟩, ⟨⟨true,541486⟩,⟨true,538684⟩⟩,
        ⟨⟨false,58320⟩,⟨false,59277⟩⟩, ⟨⟨true,6744⟩,⟨true,5993⟩⟩,
        ⟨⟨false,431⟩,⟨false,1161⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6196726739794⟩,⟨false,6198257243441⟩⟩, [
        ⟨⟨false,6173570386024⟩,⟨false,6175116341393⟩⟩,
        ⟨⟨true,477172767522⟩,⟨true,476717537538⟩⟩,
        ⟨⟨false,46149219309⟩,⟨false,46214665828⟩⟩, ⟨⟨true,4449667244⟩,⟨true,4440991749⟩⟩,
        ⟨⟨false,459877836⟩,⟨false,460988303⟩⟩, ⟨⟨true,47264771⟩,⟨true,47124764⟩⟩,
        ⟨⟨false,5049104⟩,⟨false,5067088⟩⟩, ⟨⟨true,536706⟩,⟨true,533859⟩⟩,
        ⟨⟨false,58127⟩,⟨false,59137⟩⟩, ⟨⟨true,6711⟩,⟨true,5908⟩⟩,
        ⟨⟨false,410⟩,⟨false,1186⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6196726739794⟩,⟨false,6198257243441⟩⟩,
        ⟨⟨true,479401277140⟩,⟨true,478946176753⟩⟩,
        ⟨⟨false,46380011073⟩,⟨false,46445573824⟩⟩, ⟨⟨true,4473344198⟩,⟨true,4464643619⟩⟩,
        ⟨⟨false,462412209⟩,⟨false,463526676⟩⟩, ⟨⟨true,47533488⟩,⟨true,47392897⟩⟩,
        ⟨⟨false,5078446⟩,⟨false,5096501⟩⟩, ⟨⟨true,539877⟩,⟨true,537022⟩⟩,
        ⟨⟨false,58482⟩,⟨false,59487⟩⟩, ⟨⟨true,6747⟩,⟨true,5948⟩⟩,
        ⟨⟨false,415⟩,⟨false,1193⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5818026406509⟩,⟨false,5825062922338⟩⟩, [
        ⟨⟨false,5780240711750⟩,⟨false,5787285525405⟩⟩,
        ⟨⟨true,660229487941⟩,⟨true,658897255499⟩⟩,
        ⟨⟨false,75209482553⟩,⟨false,75422744352⟩⟩, ⟨⟨true,8627626164⟩,⟨true,8596165208⟩⟩,
        ⟨⟨false,983801403⟩,⟨false,988223574⟩⟩, ⟨⟨true,113340882⟩,⟨true,112738716⟩⟩,
        ⟨⟨false,12935792⟩,⟨false,13016005⟩⟩, ⟨⟨true,1496658⟩,⟨true,1486127⟩⟩,
        ⟨⟨false,170928⟩,⟨false,172327⟩⟩, ⟨⟨true,19881⟩,⟨true,19671⟩⟩,
        ⟨⟨false,2245⟩,⟨false,2320⟩⟩, ⟨⟨true,291⟩,⟨true,235⟩⟩], [
        ⟨⟨false,5818026406509⟩,⟨false,5825062922338⟩⟩,
        ⟨⟨true,664550892679⟩,⟨true,663216056038⟩⟩,
        ⟨⟨false,75703758450⟩,⟨false,75917730062⟩⟩, ⟨⟨true,8684397318⟩,⟨true,8652807228⟩⟩,
        ⟨⟨false,990300643⟩,⟨false,994743190⟩⟩, ⟨⟨true,114090544⟩,⟨true,113485395⟩⟩,
        ⟨⟨false,13021680⟩,⟨false,13102312⟩⟩, ⟨⟨true,1506610⟩,⟨true,1496016⟩⟩,
        ⟨⟨false,172069⟩,⟨false,173474⟩⟩, ⟨⟨true,20012⟩,⟨true,19800⟩⟩,
        ⟨⟨false,2260⟩,⟨false,2334⟩⟩, ⟨⟨true,291⟩,⟨true,237⟩⟩, ⟨⟨false,3⟩,⟨false,57⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9461395588548⟩,⟨false,9472297478803⟩⟩, [
        ⟨⟨false,9405612231177⟩,⟨false,9416531190405⟩⟩,
        ⟨⟨true,1021102000550⟩,⟨true,1019068445570⟩⟩,
        ⟨⟨false,111055582287⟩,⟨false,111370625572⟩⟩,
        ⟨⟨true,12214905793⟩,⟨true,12170059073⟩⟩, ⟨⟨false,1340742906⟩,⟨false,1346830389⟩⟩,
        ⟨⟨true,149251340⟩,⟨true,148449177⟩⟩, ⟨⟨false,16514461⟩,⟨false,16618140⟩⟩,
        ⟨⟨true,1858599⟩,⟨true,1845333⟩⟩, ⟨⟨false,207029⟩,⟨false,208766⟩⟩,
        ⟨⟨true,23576⟩,⟨true,23284⟩⟩, ⟨⟨false,2586⟩,⟨false,2715⟩⟩, ⟨⟨true,355⟩,⟨true,246⟩⟩], [
        ⟨⟨false,9461395588548⟩,⟨false,9472297478803⟩⟩,
        ⟨⟨true,1027218554071⟩,⟨true,1025181646294⟩⟩,
        ⟨⟨false,111729074775⟩,⟨false,112045067176⟩⟩,
        ⟨⟨true,12289647595⟩,⟨true,12244631097⟩⟩, ⟨⟨false,1349039000⟩,⟨false,1355152624⟩⟩,
        ⟨⟨true,150182122⟩,⟨true,149376225⟩⟩, ⟨⟨false,16618483⟩,⟨false,16722681⟩⟩,
        ⟨⟨true,1870386⟩,⟨true,1857053⟩⟩, ⟨⟨false,208352⟩,⟨false,210101⟩⟩,
        ⟨⟨true,23726⟩,⟨true,23430⟩⟩, ⟨⟨false,2602⟩,⟨false,2732⟩⟩, ⟨⟨true,355⟩,⟨true,248⟩⟩,
        ⟨⟨true,13⟩,⟨false,89⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11722094672727⟩,⟨false,11735059478066⟩⟩, [
        ⟨⟨false,11658197526112⟩,⟨false,11671185886997⟩⟩,
        ⟨⟨true,1212067836888⟩,⟨true,1209671887580⟩⟩,
        ⟨⟨false,127223818475⟩,⟨false,127585785040⟩⟩,
        ⟨⟨true,13595161157⟩,⟨true,13544922762⟩⟩, ⟨⟨false,1457935896⟩,⟨false,1464604657⟩⟩,
        ⟨⟨true,159324653⟩,⟨true,158462205⟩⟩, ⟨⟨false,17371934⟩,⟨false,17481726⟩⟩,
        ⟨⟨true,1932817⟩,⟨true,1918912⟩⟩, ⟨⟨false,213337⟩,⟨false,215176⟩⟩,
        ⟨⟨true,24152⟩,⟨true,23806⟩⟩, ⟨⟨false,2607⟩,⟨false,2789⟩⟩, ⟨⟨true,387⟩,⟨true,230⟩⟩], [
        ⟨⟨false,11722094672727⟩,⟨false,11735059478066⟩⟩,
        ⟨⟨true,1218874501654⟩,⟨true,1216475048205⟩⟩,
        ⟨⟨false,127956123389⟩,⟨false,128319112951⟩⟩,
        ⟨⟨true,13674939582⟩,⟨true,13624519800⟩⟩, ⟨⟨false,1466662322⟩,⟨false,1473358681⟩⟩,
        ⟨⟨true,160292533⟩,⟨true,159426192⟩⟩, ⟨⟨false,17479130⟩,⟨false,17589462⟩⟩,
        ⟨⟨true,1944881⟩,⟨true,1930908⟩⟩, ⟨⟨false,214687⟩,⟨false,216537⟩⟩,
        ⟨⟨true,24304⟩,⟨true,23955⟩⟩, ⟨⟨false,2623⟩,⟨false,2807⟩⟩, ⟨⟨true,387⟩,⟨true,232⟩⟩,
        ⟨⟨true,29⟩,⟨false,121⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13112029446931⟩,⟨false,13126056395061⟩⟩, [
        ⟨⟨false,13044731144313⟩,⟨false,13058785692790⟩⟩,
        ⟨⟨true,1309026061267⟩,⟨true,1306445714691⟩⟩,
        ⟨⟨false,134003254059⟩,⟨false,134386018147⟩⟩,
        ⟨⟨true,14073843065⟩,⟨true,14021575925⟩⟩, ⟨⟨false,1491567227⟩,⟨false,1498420022⟩⟩,
        ⟨⟨true,161721730⟩,⟨true,160843267⟩⟩, ⟨⟨false,17541057⟩,⟨false,17652230⟩⟩,
        ⟨⟨true,1945000⟩,⟨true,1930949⟩⟩, ⟨⟨false,214175⟩,⟨false,216071⟩⟩,
        ⟨⟨true,24241⟩,⟨true,23843⟩⟩, ⟨⟨false,2591⟩,⟨false,2821⟩⟩, ⟨⟨true,419⟩,⟨true,214⟩⟩], [
        ⟨⟨false,13112029446931⟩,⟨false,13126056395061⟩⟩,
        ⟨⟨true,1316071858328⟩,⟨true,1313488007434⟩⟩,
        ⟨⟨false,134752431584⟩,⟨false,135136239184⟩⟩,
        ⟨⟨true,14154819000⟩,⟨true,14102367542⟩⟩, ⟨⟨false,1500378514⟩,⟨false,1507259218⟩⟩,
        ⟨⟨true,162695687⟩,⟨true,161813301⟩⟩, ⟨⟨false,17648685⟩,⟨false,17760402⟩⟩,
        ⟨⟨true,1957094⟩,⟨true,1942975⟩⟩, ⟨⟨false,215525⟩,⟨false,217434⟩⟩,
        ⟨⟨true,24393⟩,⟨true,23993⟩⟩, ⟨⟨false,2607⟩,⟨false,2839⟩⟩, ⟨⟨true,419⟩,⟨true,216⟩⟩,
        ⟨⟨true,45⟩,⟨false,153⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13958785218400⟩,⟨false,13973333683492⟩⟩, [
        ⟨⟨false,13890201336393⟩,⟨false,13904779595546⟩⟩,
        ⟨⟨true,1355524891525⟩,⟨true,1352851974658⟩⟩,
        ⟨⟨false,136565857606⟩,⟨false,136957358060⟩⟩,
        ⟨⟨true,14216876188⟩,⟨true,14163916806⟩⟩, ⟨⟨false,1499518257⟩,⟨false,1506421634⟩⟩,
        ⟨⟨true,162171806⟩,⟨true,161289789⟩⟩, ⟨⟨false,17566250⟩,⟨false,17677692⟩⟩,
        ⟨⟨true,1946470⟩,⟨true,1932355⟩⟩, ⟨⟨false,214235⟩,⟨false,216180⟩⟩,
        ⟨⟨true,24273⟩,⟨true,23827⟩⟩, ⟨⟨false,2575⟩,⟨false,2853⟩⟩, ⟨⟨true,451⟩,⟨true,198⟩⟩], [
        ⟨⟨false,13958785218400⟩,⟨false,13973333683492⟩⟩,
        ⟨⟨true,1362642079253⟩,⟨true,1359965675538⟩⟩,
        ⟨⟨false,137319023944⟩,⟨false,137711572910⟩⟩,
        ⟨⟨true,14298076763⟩,⟨true,14244932436⟩⟩, ⟨⟨false,1508342192⟩,⟨false,1515273529⟩⟩,
        ⟨⟨true,163146484⟩,⟨true,162260543⟩⟩, ⟨⟨false,17673917⟩,⟨false,17785904⟩⟩,
        ⟨⟨true,1958566⟩,⟨true,1944385⟩⟩, ⟨⟨false,215585⟩,⟨false,217543⟩⟩,
        ⟨⟨true,24425⟩,⟨true,23977⟩⟩, ⟨⟨false,2591⟩,⟨false,2871⟩⟩, ⟨⟨true,451⟩,⟨true,200⟩⟩,
        ⟨⟨true,61⟩,⟨false,185⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14469918301968⟩,⟨false,14484705829159⟩⟩, [
        ⟨⟨false,14400921762620⟩,⟨false,14415740108953⟩⟩,
        ⟨⟨true,1375945492859⟩,⟨true,1373226419620⟩⟩,
        ⟨⟨false,137388104617⟩,⟨false,137782996926⟩⟩,
        ⟨⟨true,14250627187⟩,⟨true,14197464810⟩⟩, ⟨⟨false,1500901088⟩,⟨false,1507815618⟩⟩,
        ⟨⟨true,162229947⟩,⟨true,161347317⟩⟩, ⟨⟨false,17568644⟩,⟨false,17680160⟩⟩,
        ⟨⟨true,1946599⟩,⟨true,1932433⟩⟩, ⟨⟨false,214219⟩,⟨false,216212⟩⟩,
        ⟨⟨true,24305⟩,⟨true,23811⟩⟩, ⟨⟨false,2559⟩,⟨false,2885⟩⟩, ⟨⟨true,483⟩,⟨true,182⟩⟩], [
        ⟨⟨false,14469918301968⟩,⟨false,14484705829159⟩⟩,
        ⟨⟨true,1383079508061⟩,⟨true,1380356956871⟩⟩,
        ⟨⟨false,138141964947⟩,⟨false,138537906794⟩⟩,
        ⟨⟨true,14331856741⟩,⟨true,14278509319⟩⟩, ⟨⟨false,1509726233⟩,⟨false,1516668735⟩⟩,
        ⟨⟨true,163204679⟩,⟨true,162318122⟩⟩, ⟨⟨false,17676313⟩,⟨false,17788373⟩⟩,
        ⟨⟨true,1958695⟩,⟨true,1944463⟩⟩, ⟨⟨false,215569⟩,⟨false,217575⟩⟩,
        ⟨⟨true,24457⟩,⟨true,23961⟩⟩, ⟨⟨false,2575⟩,⟨false,2903⟩⟩, ⟨⟨true,483⟩,⟨true,184⟩⟩,
        ⟨⟨true,77⟩,⟨false,217⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14775636927664⟩,⟨false,14790522161727⟩⟩, [
        ⟨⟨false,14706542961866⟩,⟨false,14721459398415⟩⟩,
        ⟨⟨true,1383551752151⟩,⟨true,1380809549914⟩⟩,
        ⟨⟨false,137581969115⟩,⟨false,137978003035⟩⟩,
        ⟨⟨true,14255761206⟩,⟨true,14202553807⟩⟩, ⟨⟨false,1501037741⟩,⟨false,1507953939⟩⟩,
        ⟨⟨true,162233763⟩,⟨true,161351040⟩⟩, ⟨⟨false,17568726⟩,⟨false,17680290⟩⟩,
        ⟨⟨true,1946631⟩,⟨true,1932417⟩⟩, ⟨⟨false,214203⟩,⟨false,216244⟩⟩,
        ⟨⟨true,24337⟩,⟨true,23795⟩⟩, ⟨⟨false,2543⟩,⟨false,2917⟩⟩, ⟨⟨true,515⟩,⟨true,166⟩⟩], [
        ⟨⟨false,14775636927664⟩,⟨false,14790522161727⟩⟩,
        ⟨⟨true,1390688322494⟩,⟨true,1387942644440⟩⟩,
        ⟨⟨false,138335898120⟩,⟨false,138732981735⟩⟩,
        ⟨⟨true,14336992651⟩,⟨true,14283600194⟩⟩, ⟨⟨false,1509862937⟩,⟨false,1516807109⟩⟩,
        ⟨⟨true,163208496⟩,⟨true,162321845⟩⟩, ⟨⟨false,17676395⟩,⟨false,17788503⟩⟩,
        ⟨⟨true,1958727⟩,⟨true,1944447⟩⟩, ⟨⟨false,215553⟩,⟨false,217607⟩⟩,
        ⟨⟨true,24489⟩,⟨true,23945⟩⟩, ⟨⟨false,2559⟩,⟨false,2935⟩⟩, ⟨⟨true,515⟩,⟨true,168⟩⟩,
        ⟨⟨true,93⟩,⟨false,249⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14956821778991⟩,⟨false,14971738097483⟩⟩, [
        ⟨⟨false,14887717571501⟩,⟨false,14902665171813⟩⟩,
        ⟨⟨true,1385310944690⟩,⟨true,1382556888119⟩⟩,
        ⟨⟨false,137602243476⟩,⟨false,137998535084⟩⟩,
        ⟨⟨true,14256024840⟩,⟨true,14202812538⟩⟩, ⟨⟨false,1501041211⟩,⟨false,1507957534⟩⟩,
        ⟨⟨true,162233839⟩,⟨true,161351068⟩⟩, ⟨⟨false,17568710⟩,⟨false,17680322⟩⟩,
        ⟨⟨true,1946663⟩,⟨true,1932401⟩⟩, ⟨⟨false,214187⟩,⟨false,216276⟩⟩,
        ⟨⟨true,24369⟩,⟨true,23779⟩⟩, ⟨⟨false,2527⟩,⟨false,2949⟩⟩, ⟨⟨true,547⟩,⟨true,150⟩⟩], [
        ⟨⟨false,14956821778991⟩,⟨false,14971738097483⟩⟩,
        ⟨⟨true,1392447645609⟩,⟨true,1389690113258⟩⟩,
        ⟨⟨false,138356174245⟩,⟨false,138753515552⟩⟩,
        ⟨⟨true,14337256311⟩,⟨true,14283858948⟩⟩, ⟨⟨false,1509866407⟩,⟨false,1516810704⟩⟩,
        ⟨⟨true,163208572⟩,⟨true,162321873⟩⟩, ⟨⟨false,17676379⟩,⟨false,17788535⟩⟩,
        ⟨⟨true,1958759⟩,⟨true,1944431⟩⟩, ⟨⟨false,215537⟩,⟨false,217639⟩⟩,
        ⟨⟨true,24521⟩,⟨true,23929⟩⟩, ⟨⟨false,2543⟩,⟨false,2967⟩⟩, ⟨⟨true,547⟩,⟨true,152⟩⟩,
        ⟨⟨true,109⟩,⟨false,281⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15063212526735⟩,⟨false,15078146097359⟩⟩, [
        ⟨⟨false,14994105627572⟩,⟨false,15009070510905⟩⟩,
        ⟨⟨true,1384720717964⟩,⟨true,1381959913195⟩⟩,
        ⟨⟨false,137607554003⟩,⟨false,138003929213⟩⟩,
        ⟨⟨true,14255971133⟩,⟨true,14202757603⟩⟩, ⟨⟨false,1501041777⟩,⟨false,1507958161⟩⟩,
        ⟨⟨true,162233852⟩,⟨true,161351033⟩⟩, ⟨⟨false,17568694⟩,⟨false,17680354⟩⟩,
        ⟨⟨true,1946680⟩,⟨true,1932370⟩⟩, ⟨⟨false,214171⟩,⟨false,216308⟩⟩,
        ⟨⟨true,24386⟩,⟨true,23748⟩⟩, ⟨⟨false,2511⟩,⟨false,2981⟩⟩, ⟨⟨true,564⟩,⟨true,119⟩⟩], [
        ⟨⟨false,15063212526735⟩,⟨false,15078146097359⟩⟩,
        ⟨⟨true,1391857391593⟩,⟨true,1389093111305⟩⟩,
        ⟨⟨false,138361485067⟩,⟨false,138758909977⟩⟩,
        ⟨⟨true,14337202600⟩,⟨true,14283804011⟩⟩, ⟨⟨false,1509866974⟩,⟨false,1516811331⟩⟩,
        ⟨⟨true,163208585⟩,⟨true,162321838⟩⟩, ⟨⟨false,17676363⟩,⟨false,17788567⟩⟩,
        ⟨⟨true,1958776⟩,⟨true,1944400⟩⟩, ⟨⟨false,215521⟩,⟨false,217671⟩⟩,
        ⟨⟨true,24538⟩,⟨true,23898⟩⟩, ⟨⟨false,2527⟩,⟨false,2999⟩⟩, ⟨⟨true,564⟩,⟨true,121⟩⟩,
        ⟨⟨true,125⟩,⟨false,313⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15125108355400⟩,⟨false,15140061799529⟩⟩, [
        ⟨⟨false,15055987272063⟩,⟨false,15070972107406⟩⟩,
        ⟨⟨true,1383428132609⟩,⟨true,1380662962301⟩⟩,
        ⟨⟨false,137635754518⟩,⟨false,138032300856⟩⟩,
        ⟨⟨true,14255331059⟩,⟨true,14202111778⟩⟩, ⟨⟨false,1501056802⟩,⟨false,1507973400⟩⟩,
        ⟨⟨true,162233511⟩,⟨true,161350641⟩⟩, ⟨⟨false,17568681⟩,⟨false,17680390⟩⟩,
        ⟨⟨true,1946696⟩,⟨true,1932338⟩⟩, ⟨⟨false,214155⟩,⟨false,216340⟩⟩,
        ⟨⟨true,24402⟩,⟨true,23716⟩⟩, ⟨⟨false,2495⟩,⟨false,3013⟩⟩, ⟨⟨true,580⟩,⟨true,87⟩⟩], [
        ⟨⟨false,15125108355400⟩,⟨false,15140061799529⟩⟩,
        ⟨⟨true,1390564484260⟩,⟨true,1387795839351⟩⟩,
        ⟨⟨false,138389693149⟩,⟨false,138787289185⟩⟩,
        ⟨⟨true,14336562341⟩,⟨true,14283158003⟩⟩, ⟨⟨false,1509882003⟩,⟨false,1516826572⟩⟩,
        ⟨⟨true,163208244⟩,⟨true,162321446⟩⟩, ⟨⟨false,17676350⟩,⟨false,17788603⟩⟩,
        ⟨⟨true,1958792⟩,⟨true,1944368⟩⟩, ⟨⟨false,215505⟩,⟨false,217703⟩⟩,
        ⟨⟨true,24554⟩,⟨true,23866⟩⟩, ⟨⟨false,2511⟩,⟨false,3031⟩⟩, ⟨⟨true,580⟩,⟨true,89⟩⟩,
        ⟨⟨true,141⟩,⟨false,345⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15160788777304⟩,⟨false,15175759514540⟩⟩, [
        ⟨⟨false,15091643740294⟩,⟨false,15106645947404⟩⟩,
        ⟨⟨true,1382133340009⟩,⟨true,1379365227135⟩⟩,
        ⟨⟨false,137683468512⟩,⟨false,138080210350⟩⟩,
        ⟨⟨true,14253547130⟩,⟨true,14200317473⟩⟩, ⟨⟨false,1501124412⟩,⟨false,1508041562⟩⟩,
        ⟨⟨true,162230936⟩,⟨true,161347995⟩⟩, ⟨⟨false,17568758⟩,⟨false,17680516⟩⟩,
        ⟨⟨true,1946712⟩,⟨true,1932306⟩⟩, ⟨⟨false,214139⟩,⟨false,216372⟩⟩,
        ⟨⟨true,24418⟩,⟨true,23684⟩⟩, ⟨⟨false,2479⟩,⟨false,3045⟩⟩, ⟨⟨true,596⟩,⟨true,55⟩⟩], [
        ⟨⟨false,15160788777304⟩,⟨false,15175759514540⟩⟩,
        ⟨⟨true,1389268796162⟩,⟨true,1386497209922⟩⟩,
        ⟨⟨false,138437441093⟩,⟨false,138835232640⟩⟩,
        ⟨⟨true,14334777112⟩,⟨true,14281362389⟩⟩, ⟨⟨false,1509949664⟩,⟨false,1516894781⟩⟩,
        ⟨⟨true,163205668⟩,⟨true,162318797⟩⟩, ⟨⟨false,17676427⟩,⟨false,17788729⟩⟩,
        ⟨⟨true,1958808⟩,⟨true,1944336⟩⟩, ⟨⟨false,215489⟩,⟨false,217735⟩⟩,
        ⟨⟨true,24570⟩,⟨true,23834⟩⟩, ⟨⟨false,2495⟩,⟨false,3063⟩⟩, ⟨⟨true,596⟩,⟨true,57⟩⟩,
        ⟨⟨true,157⟩,⟨false,377⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15181169034370⟩,⟨false,15196153078304⟩⟩, [
        ⟨⟨false,15111996374187⟩,⟨false,15127011948400⟩⟩,
        ⟨⟨true,1381078625712⟩,⟨true,1378308483425⟩⟩,
        ⟨⟨false,137738524634⟩,⟨false,138135449263⟩⟩,
        ⟨⟨true,14250652075⟩,⟨true,14197408921⟩⟩, ⟨⟨false,1501277731⟩,⟨false,1508195829⟩⟩,
        ⟨⟨true,162222781⟩,⟨true,161339732⟩⟩, ⟨⟨false,17569174⟩,⟨false,17680983⟩⟩,
        ⟨⟨true,1946713⟩,⟨true,1932259⟩⟩, ⟨⟨false,214123⟩,⟨false,216404⟩⟩,
        ⟨⟨true,24434⟩,⟨true,23652⟩⟩, ⟨⟨false,2463⟩,⟨false,3077⟩⟩, ⟨⟨true,612⟩,⟨true,23⟩⟩], [
        ⟨⟨false,15181169034370⟩,⟨false,15196153078304⟩⟩,
        ⟨⟨true,1388212629390⟩,⟨true,1385439014839⟩⟩,
        ⟨⟨false,138492574144⟩,⟨false,138890548526⟩⟩,
        ⟨⟨true,14331877953⟩,⟨true,14278449727⟩⟩, ⟨⟨false,1510103202⟩,⟨false,1517049271⟩⟩,
        ⟨⟨true,163197500⟩,⟨true,162310522⟩⟩, ⟨⟨false,17676843⟩,⟨false,17789196⟩⟩,
        ⟨⟨true,1958809⟩,⟨true,1944289⟩⟩, ⟨⟨false,215473⟩,⟨false,217767⟩⟩,
        ⟨⟨true,24586⟩,⟨true,23802⟩⟩, ⟨⟨false,2479⟩,⟨false,3095⟩⟩, ⟨⟨true,612⟩,⟨true,25⟩⟩,
        ⟨⟨true,173⟩,⟨false,409⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15192703577838⟩,⟨false,15207697147530⟩⟩, [
        ⟨⟨false,15123504565124⟩,⟨false,15138529704422⟩⟩,
        ⟨⟨true,1380302820858⟩,⟨true,1377531245304⟩⟩,
        ⟨⟨false,137791051442⟩,⟨false,138188131609⟩⟩,
        ⟨⟨true,14247080063⟩,⟨true,14193822332⟩⟩, ⟨⟨false,1501521693⟩,⟨false,1508441081⟩⟩,
        ⟨⟨true,162206070⟩,⟨true,161322868⟩⟩, ⟨⟨false,17570305⟩,⟨false,17682167⟩⟩,
        ⟨⟨true,1946656⟩,⟨true,1932154⟩⟩, ⟨⟨false,214107⟩,⟨false,216436⟩⟩,
        ⟨⟨true,24450⟩,⟨true,23620⟩⟩, ⟨⟨false,2447⟩,⟨false,3109⟩⟩, ⟨⟨true,628⟩,⟨false,9⟩⟩], [
        ⟨⟨false,15192703577838⟩,⟨false,15207697147530⟩⟩,
        ⟨⟨true,1387435032423⟩,⟨true,1384659985342⟩⟩,
        ⟨⟨false,138545223354⟩,⟨false,138943353362⟩⟩,
        ⟨⟨true,14328297546⟩,⟨true,14274854728⟩⟩, ⟨⟨false,1510347741⟩,⟨false,1517295103⟩⟩,
        ⟨⟨true,163180747⟩,⟨true,162293618⟩⟩, ⟨⟨false,17677978⟩,⟨false,17790385⟩⟩,
        ⟨⟨true,1958752⟩,⟨true,1944184⟩⟩, ⟨⟨false,215457⟩,⟨false,217799⟩⟩,
        ⟨⟨true,24602⟩,⟨true,23770⟩⟩, ⟨⟨false,2463⟩,⟨false,3127⟩⟩, ⟨⟨true,628⟩,⟨false,7⟩⟩,
        ⟨⟨true,189⟩,⟨false,441⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15199172057791⟩,⟨false,15214172118238⟩⟩, [
        ⟨⟨false,15129950649339⟩,⟨false,15144982301374⟩⟩,
        ⟨⟨true,1379767238325⟩,⟨true,1376994655336⟩⟩,
        ⟨⟨false,137835680131⟩,⟨false,138232885135⟩⟩,
        ⟨⟨true,14243350482⟩,⟨true,14190078694⟩⟩, ⟨⟨false,1501834273⟩,⟨false,1508755164⟩⟩,
        ⟨⟨true,162179818⟩,⟨true,161296423⟩⟩, ⟨⟨false,17572497⟩,⟨false,17684420⟩⟩,
        ⟨⟨true,1946494⟩,⟨true,1931942⟩⟩, ⟨⟨false,214098⟩,⟨false,216476⟩⟩,
        ⟨⟨true,24466⟩,⟨true,23588⟩⟩, ⟨⟨false,2431⟩,⟨false,3141⟩⟩, ⟨⟨true,644⟩,⟨false,41⟩⟩], [
        ⟨⟨false,15199172057791⟩,⟨false,15214172118238⟩⟩,
        ⟨⟨true,1386897578228⟩,⟨true,1384121523842⟩⟩,
        ⟨⟨false,138590008913⟩,⟨false,138988263903⟩⟩,
        ⟨⟨true,14324554781⟩,⟨true,14271097883⟩⟩, ⟨⟨false,1510661435⟩,⟨false,1517610298⟩⟩,
        ⟨⟨true,163154398⟩,⟨true,162267076⟩⟩, ⟨⟨false,17680176⟩,⟨false,17792647⟩⟩,
        ⟨⟨true,1958589⟩,⟨true,1943971⟩⟩, ⟨⟨false,215449⟩,⟨false,217839⟩⟩,
        ⟨⟨true,24618⟩,⟨true,23738⟩⟩, ⟨⟨false,2447⟩,⟨false,3159⟩⟩, ⟨⟨true,644⟩,⟨false,39⟩⟩,
        ⟨⟨true,205⟩,⟨false,473⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15202766364513⟩,⟨false,15217770686799⟩⟩, [
        ⟨⟨false,15133527375683⟩,⟨false,15148563299640⟩⟩,
        ⟨⟨true,1379413710574⟩,⟨true,1376640431857⟩⟩,
        ⟨⟨false,137870695784⟩,⟨false,138267997387⟩⟩,
        ⟨⟨true,14239875170⟩,⟨true,14186590810⟩⟩, ⟨⟨false,1502179908⟩,⟨false,1509102370⟩⟩,
        ⟨⟨true,162145392⟩,⟨true,161261766⟩⟩, ⟨⟨false,17575913⟩,⟨false,17687905⟩⟩,
        ⟨⟨true,1946173⟩,⟨true,1931572⟩⟩, ⟨⟨false,214108⟩,⟨false,216534⟩⟩,
        ⟨⟨true,24482⟩,⟨true,23556⟩⟩, ⟨⟨false,2415⟩,⟨false,3173⟩⟩, ⟨⟨true,660⟩,⟨false,73⟩⟩], [
        ⟨⟨false,15202766364513⟩,⟨false,15217770686799⟩⟩,
        ⟨⟨true,1386542305557⟩,⟨true,1383765555044⟩⟩,
        ⟨⟨false,138625198115⟩,⟨false,139023549892⟩⟩,
        ⟨⟨true,14321062172⟩,⟨true,14267592669⟩⟩, ⟨⟨false,1511008799⟩,⟨false,1517959236⟩⟩,
        ⟨⟨true,163119798⟩,⟨true,162232248⟩⟩, ⟨⟨false,17683610⟩,⟨false,17796150⟩⟩,
        ⟨⟨true,1958267⟩,⟨true,1943599⟩⟩, ⟨⟨false,215459⟩,⟨false,217897⟩⟩,
        ⟨⟨true,24634⟩,⟨true,23706⟩⟩, ⟨⟨false,2431⟩,⟨false,3191⟩⟩, ⟨⟨true,660⟩,⟨false,71⟩⟩,
        ⟨⟨true,221⟩,⟨false,505⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15204745334026⟩,⟨false,15219752372795⟩⟩, [
        ⟨⟨false,15135493335529⟩,⟨false,15150531978868⟩⟩,
        ⟨⟨true,1379188261352⟩,⟨true,1376414512062⟩⟩,
        ⟨⟨false,137896589754⟩,⟨false,138293963986⟩⟩,
        ⟨⟨true,14236896509⟩,⟨true,14183601533⟩⟩, ⟨⟨false,1502523072⟩,⟨false,1509447053⟩⟩,
        ⟨⟨true,162105813⟩,⟨true,161221941⟩⟩, ⟨⟨false,17580465⟩,⟨false,17692534⟩⟩,
        ⟨⟨true,1945667⟩,⟨true,1931016⟩⟩, ⟨⟨false,214146⟩,⟨false,216620⟩⟩,
        ⟨⟨true,24498⟩,⟨true,23524⟩⟩, ⟨⟨false,2399⟩,⟨false,3205⟩⟩, ⟨⟨true,676⟩,⟨false,105⟩⟩], [
        ⟨⟨false,15204745334026⟩,⟨false,15219752372795⟩⟩,
        ⟨⟨true,1386315359761⟩,⟨true,1383538137914⟩⟩,
        ⟨⟨false,138651264516⟩,⟨false,139049689136⟩⟩,
        ⟨⟨true,14318063611⟩,⟨true,14264583458⟩⟩, ⟨⟨false,1511354264⟩,⟨false,1518306227⟩⟩,
        ⟨⟨true,163079953⟩,⟨true,162192158⟩⟩, ⟨⟨false,17688193⟩,⟨false,17800810⟩⟩,
        ⟨⟨true,1957759⟩,⟨true,1943039⟩⟩, ⟨⟨false,215497⟩,⟨false,217984⟩⟩,
        ⟨⟨true,24650⟩,⟨true,23674⟩⟩, ⟨⟨false,2415⟩,⟨false,3223⟩⟩, ⟨⟨true,676⟩,⟨false,103⟩⟩,
        ⟨⟨true,237⟩,⟨false,537⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,1099511627776⟩,⟨true,1089694559671⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1099511627776⟩,⟨true,1089694559671⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z0B0
