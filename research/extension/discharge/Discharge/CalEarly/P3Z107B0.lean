import Discharge.CalEarly.P3Z107D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z107B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z107D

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

private def midA : Iv := ⟨⟨false,22770539280352⟩,⟨false,22772579427612⟩⟩
private def halfA : Iv := ⟨⟨false,4017755811759⟩,⟨false,4017819293320⟩⟩
private def midB : Iv := ⟨⟨false,30780175160263⟩,⟨false,30781226974674⟩⟩
private def halfB : Iv := ⟨⟨false,3990828253742⟩,⟨false,3991880068153⟩⟩
private def midDiff : Iv := ⟨⟨true,8009635879913⟩,⟨true,8008647547059⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142923062871⟩,⟨true,4142863530919⟩⟩,
    ⟨⟨false,132086993537⟩,⟨false,132087925637⟩⟩, ⟨⟨false,1183565594⟩,⟨false,1183656567⟩⟩,
    ⟨⟨true,13609448⟩,⟨true,13609310⟩⟩, ⟨⟨true,1051503⟩,⟨true,1051409⟩⟩,
    ⟨⟨false,10862⟩,⟨false,10867⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142866881258⟩,⟨false,4142919748214⟩⟩,
    ⟨⟨false,126568018879⟩,⟨false,126604062706⟩⟩, ⟨⟨false,1359134822⟩,⟨false,1359810451⟩⟩,
    ⟨⟨true,10688558⟩,⟨true,10675454⟩⟩, ⟨⟨true,1132304⟩,⟨true,1130990⟩⟩,
    ⟨⟨false,3545⟩,⟨false,3571⟩⟩, ⟨⟨false,1602⟩,⟨false,1610⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1863251136892⟩,⟨false,1863866612641⟩⟩, [
        ⟨⟨false,1851547938289⟩,⟨false,1852170243590⟩⟩,
        ⟨⟨true,207780970197⟩,⟨true,207603679621⟩⟩,
        ⟨⟨false,23309454016⟩,⟨false,23341667077⟩⟩, ⟨⟨true,2625755513⟩,⟨true,2620723264⟩⟩,
        ⟨⟨false,295050493⟩,⟨false,295778906⟩⟩, ⟨⟨true,33362918⟩,⟨true,33262185⟩⟩,
        ⟨⟨false,3754702⟩,⟨false,3768239⟩⟩, ⟨⟨true,426183⟩,⟨true,424375⟩⟩,
        ⟨⟨false,48013⟩,⟨false,48275⟩⟩, ⟨⟨true,5495⟩,⟨true,5421⟩⟩,
        ⟨⟨false,594⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1863251136892⟩,⟨false,1863866612641⟩⟩,
        ⟨⟨true,209096732729⟩,⟨true,208919501329⟩⟩,
        ⟨⟨false,23457595154⟩,⟨false,23489882832⟩⟩, ⟨⟨true,2642473920⟩,⟨true,2637423924⟩⟩,
        ⟨⟨false,296935720⟩,⟨false,297667207⟩⟩, ⟨⟨true,33576480⟩,⟨true,33475270⟩⟩,
        ⟨⟨false,3778819⟩,⟨false,3792424⟩⟩, ⟨⟨true,428923⟩,⟨true,427106⟩⟩,
        ⟨⟨false,48323⟩,⟨false,48588⟩⟩, ⟨⟨true,5530⟩,⟨true,5457⟩⟩,
        ⟨⟨false,595⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3216600895428⟩,⟨false,3217611842885⟩⟩, [
        ⟨⟨false,3198448140876⟩,⟨false,3199470762606⟩⟩,
        ⟨⟨true,339355092321⟩,⟨true,339060582921⟩⟩,
        ⟨⟨false,36163105548⟩,⟨false,36214590679⟩⟩, ⟨⟨true,3887514384⟩,⟨true,3879812444⟩⟩,
        ⟨⟨false,418606360⟩,⟨false,419675169⟩⟩, ⟨⟨true,45550336⟩,⟨true,45408246⟩⟩,
        ⟨⟨false,4950771⟩,⟨false,4969201⟩⟩, ⟨⟨true,544745⟩,⟨true,542345⟩⟩,
        ⟨⟨false,59651⟩,⟨false,60016⟩⟩, ⟨⟨true,6679⟩,⟨true,6551⟩⟩,
        ⟨⟨false,683⟩,⟨false,787⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3216600895428⟩,⟨false,3217611842885⟩⟩,
        ⟨⟨true,341302549065⟩,⟨true,341008180477⟩⟩,
        ⟨⟨false,36373244045⟩,⟨false,36424835156⟩⟩, ⟨⟨true,3910334477⟩,⟨true,3902607756⟩⟩,
        ⟨⟨false,421091766⟩,⟨false,422164732⟩⟩, ⟨⟨true,45823249⟩,⟨true,45680531⟩⟩,
        ⟨⟨false,4980736⟩,⟨false,4999253⟩⟩, ⟨⟨true,548066⟩,⟨true,545654⟩⟩,
        ⟨⟨false,60016⟩,⟨false,60386⟩⟩, ⟨⟨true,6722⟩,⟨true,6592⟩⟩,
        ⟨⟨false,685⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4191426148021⟩,⟨false,4192684854557⟩⟩, [
        ⟨⟨false,4169907977496⟩,⟨false,4171181602941⟩⟩,
        ⟨⟨true,420067840974⟩,⟨true,419696161354⟩⟩,
        ⟨⟨false,42873341925⟩,⟨false,42936056723⟩⟩, ⟨⟨true,4448675570⟩,⟨true,4439625559⟩⟩,
        ⟨⟨false,465425585⟩,⟨false,466642411⟩⟩, ⟨⟨true,49490978⟩,⟨true,49333422⟩⟩,
        ⟨⟨false,5280615⟩,⟨false,5300635⟩⟩, ⟨⟨true,572702⟩,⟨true,570114⟩⟩,
        ⟨⟨false,61973⟩,⟨false,62401⟩⟩, ⟨⟨true,6905⟩,⟨true,6726⟩⟩,
        ⟨⟨false,676⟩,⟨false,829⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4191426148021⟩,⟨false,4192684854557⟩⟩,
        ⟨⟨true,422296001410⟩,⟨true,421924526426⟩⟩,
        ⟨⟨false,43106962204⟩,⟨false,43169795359⟩⟩, ⟨⟨true,4473466880⟩,⟨true,4464389532⟩⟩,
        ⟨⟨false,468076432⟩,⟨false,469297761⟩⟩, ⟨⟨true,49777865⟩,⟨true,49619640⟩⟩,
        ⟨⟨false,5311757⟩,⟨false,5331866⟩⟩, ⟨⟨true,576121⟩,⟨true,573521⟩⟩,
        ⟨⟨false,62347⟩,⟨false,62779⟩⟩, ⟨⟨true,6948⟩,⟨true,6767⟩⟩,
        ⟨⟨false,678⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4887766491829⟩,⟨false,4889175708991⟩⟩, [
        ⟨⟨false,4864615354839⟩,⟨false,4866041534985⟩⟩,
        ⟨⟨true,467594546535⟩,⟨true,467172145671⟩⟩,
        ⟨⟨false,46130183211⟩,⟨false,46199224489⟩⟩, ⟨⟨true,4673566233⟩,⟨true,4663878786⟩⟩,
        ⟨⟨false,480923118⟩,⟨false,482198374⟩⟩, ⟨⟨true,50570861⟩,⟨true,50408205⟩⟩,
        ⟨⟨false,5355394⟩,⟨false,5375875⟩⟩, ⟨⟨true,577981⟩,⟨true,575314⟩⟩,
        ⟨⟨false,62316⟩,⟨false,62795⟩⟩, ⟨⟨true,6954⟩,⟨true,6727⟩⟩,
        ⟨⟨false,660⟩,⟨false,861⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4887766491829⟩,⟨false,4889175708991⟩⟩,
        ⟨⟨true,469935108140⟩,⟨true,469512950897⟩⟩,
        ⟨⟨false,46371573972⟩,⟨false,46440738133⟩⟩, ⟨⟨true,4698897274⟩,⟨true,4689181666⟩⟩,
        ⟨⟨false,483611469⟩,⟨false,484891319⟩⟩, ⟨⟨true,50860376⟩,⟨true,50697041⟩⟩,
        ⟨⟨false,5386721⟩,⟨false,5407291⟩⟩, ⟨⟨true,581414⟩,⟨true,578734⟩⟩,
        ⟨⟨false,62691⟩,⟨false,63174⟩⟩, ⟨⟨true,6997⟩,⟨true,6768⟩⟩,
        ⟨⟨false,662⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5381047515989⟩,⟨false,5382544626044⟩⟩, [
        ⟨⟨false,5357182291001⟩,⟨false,5358697557879⟩⟩,
        ⟨⟨true,494031930250⟩,⟨true,493576176924⟩⟩,
        ⟨⟨false,47554410047⟩,⟨false,47626846909⟩⟩, ⟨⟨true,4751128820⟩,⟨true,4741167421⟩⟩,
        ⟨⟨false,485141892⟩,⟨false,486437193⟩⟩, ⟨⟨true,50803839⟩,⟨true,50639762⟩⟩,
        ⟨⟨false,5368155⟩,⟨false,5388764⟩⟩, ⟨⟨true,578718⟩,⟨true,575998⟩⟩,
        ⟨⟨false,62331⟩,⟨false,62858⟩⟩, ⟨⟨true,6986⟩,⟨true,6711⟩⟩,
        ⟨⟨false,644⟩,⟨false,893⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5381047515989⟩,⟨false,5382544626044⟩⟩,
        ⟨⟨true,496411224002⟩,⟨true,495955733621⟩⟩,
        ⟨⟨false,47797916055⟩,⟨false,47870477301⟩⟩, ⟨⟨true,4776576198⟩,⟨true,4766586411⟩⟩,
        ⟨⟨false,487836651⟩,⟨false,489136565⟩⟩, ⟨⟨true,51093710⟩,⟨true,50928954⟩⟩,
        ⟨⟨false,5399504⟩,⟨false,5420199⟩⟩, ⟨⟨true,582153⟩,⟨true,579419⟩⟩,
        ⟨⟨false,62706⟩,⟨false,63238⟩⟩, ⟨⟨true,7029⟩,⟨true,6752⟩⟩,
        ⟨⟨false,646⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5727581095563⟩,⟨false,5729126811204⟩⟩, [
        ⟨⟨false,5703451235450⟩,⟨false,5705015734000⟩⟩,
        ⟨⟨true,507489581202⟩,⟨true,507011825524⟩⟩,
        ⟨⟨false,48081999797⟩,⟨false,48156123577⟩⟩, ⟨⟨true,4772184174⟩,⟨true,4762121711⟩⟩,
        ⟨⟨false,485983056⟩,⟨false,487283868⟩⟩, ⟨⟨true,50838239⟩,⟨true,50673853⟩⟩,
        ⟨⟨false,5369529⟩,⟨false,5390197⟩⟩, ⟨⟨true,578801⟩,⟨true,576031⟩⟩,
        ⟨⟨false,62315⟩,⟨false,62890⟩⟩, ⟨⟨true,7018⟩,⟨true,6695⟩⟩,
        ⟨⟨false,628⟩,⟨false,925⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5727581095563⟩,⟨false,5729126811204⟩⟩,
        ⟨⟨true,509879377934⟩,⟨true,509401892580⟩⟩,
        ⟨⟨false,48325927719⟩,⟨false,48400176320⟩⟩, ⟨⟨true,4797648705⟩,⟨true,4787557804⟩⟩,
        ⟨⟨false,488678514⟩,⟨false,489983943⟩⟩, ⟨⟨true,51128141⟩,⟨true,50963074⟩⟩,
        ⟨⟨false,5400879⟩,⟨false,5421633⟩⟩, ⟨⟨true,582236⟩,⟨true,579453⟩⟩,
        ⟨⟨false,62690⟩,⟨false,63270⟩⟩, ⟨⟨true,7061⟩,⟨true,6736⟩⟩,
        ⟨⟨false,630⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5969001683775⟩,⟨false,5970572118851⟩⟩, [
        ⟨⟨false,5944800195294⟩,⟨false,5946389683600⟩⟩,
        ⟨⟨true,513279347669⟩,⟨true,512786988951⟩⟩,
        ⟨⟨false,48224601500⟩,⟨false,48299447392⟩⟩, ⟨⟨true,4775832944⟩,⟨true,4765742528⟩⟩,
        ⟨⟨false,486077223⟩,⟨false,487379057⟩⟩, ⟨⟨true,50840791⟩,⟨true,50676334⟩⟩,
        ⟨⟨false,5369572⟩,⟨false,5390289⟩⟩, ⟨⟨true,578833⟩,⟨true,576015⟩⟩,
        ⟨⟨false,62299⟩,⟨false,62922⟩⟩, ⟨⟨true,7050⟩,⟨true,6679⟩⟩,
        ⟨⟨false,612⟩,⟨false,957⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5969001683775⟩,⟨false,5970572118851⟩⟩,
        ⟨⟨true,515670961240⟩,⟨true,515178874571⟩⟩,
        ⟨⟨false,48468576723⟩,⟨false,48543547528⟩⟩, ⟨⟨true,4801298738⟩,⟨true,4791179877⟩⟩,
        ⟨⟨false,488772715⟩,⟨false,490079166⟩⟩, ⟨⟨true,51130695⟩,⟨true,50965556⟩⟩,
        ⟨⟨false,5400922⟩,⟨false,5421725⟩⟩, ⟨⟨true,582268⟩,⟨true,579437⟩⟩,
        ⟨⟨false,62674⟩,⟨false,63302⟩⟩, ⟨⟨true,7093⟩,⟨true,6720⟩⟩,
        ⟨⟨false,614⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6135796037650⟩,⟨false,6137377242326⟩⟩, [
        ⟨⟨false,6111586192724⟩,⟨false,6113186514788⟩⟩,
        ⟨⟨true,514788183054⟩,⟨true,514286048776⟩⟩,
        ⟨⟨false,48241149125⟩,⟨false,48316195953⟩⟩, ⟨⟨true,4776038812⟩,⟨true,4765944733⟩⟩,
        ⟨⟨false,486079823⟩,⟨false,487381756⟩⟩, ⟨⟨true,50840854⟩,⟨true,50676349⟩⟩,
        ⟨⟨false,5369556⟩,⟨false,5390321⟩⟩, ⟨⟨true,578865⟩,⟨true,575999⟩⟩,
        ⟨⟨false,62283⟩,⟨false,62954⟩⟩, ⟨⟨true,7082⟩,⟨true,6663⟩⟩,
        ⟨⟨false,596⟩,⟨false,989⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6135796037650⟩,⟨false,6137377242326⟩⟩,
        ⟨⟨true,517179898619⟩,⟨true,516678036441⟩⟩,
        ⟨⟨false,48485125670⟩,⟨false,48560297417⟩⟩, ⟨⟨true,4801504625⟩,⟨true,4791382100⟩⟩,
        ⟨⟨false,488775316⟩,⟨false,490081866⟩⟩, ⟨⟨true,51130758⟩,⟨true,50965571⟩⟩,
        ⟨⟨false,5400906⟩,⟨false,5421757⟩⟩, ⟨⟨true,582300⟩,⟨true,579421⟩⟩,
        ⟨⟨false,62658⟩,⟨false,63334⟩⟩, ⟨⟨true,7125⟩,⟨true,6704⟩⟩,
        ⟨⟨false,598⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6250072905177⟩,⟨false,6251661445698⟩⟩, [
        ⟨⟨false,6225859926157⟩,⟨false,6227467616165⟩⟩,
        ⟨⟨true,514106796894⟩,⟨true,513598037970⟩⟩,
        ⟨⟨false,48247340860⟩,⟨false,48322476088⟩⟩, ⟨⟨true,4775975307⟩,⟨true,4765879896⟩⟩,
        ⟨⟨false,486080503⟩,⟨false,487382496⟩⟩, ⟨⟨true,50840867⟩,⟨true,50676314⟩⟩,
        ⟨⟨false,5369540⟩,⟨false,5390353⟩⟩, ⟨⟨true,578882⟩,⟨true,575968⟩⟩,
        ⟨⟨false,62267⟩,⟨false,62986⟩⟩, ⟨⟨true,7099⟩,⟨true,6632⟩⟩,
        ⟨⟨false,580⟩,⟨false,1021⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6250072905177⟩,⟨false,6251661445698⟩⟩,
        ⟨⟨true,516498480227⟩,⟨true,515989993698⟩⟩,
        ⟨⟨false,48491317760⟩,⟨false,48566577908⟩⟩, ⟨⟨true,4801441116⟩,⟨true,4791317258⟩⟩,
        ⟨⟨false,488775996⟩,⟨false,490082606⟩⟩, ⟨⟨true,51130771⟩,⟨true,50965536⟩⟩,
        ⟨⟨false,5400890⟩,⟨false,5421789⟩⟩, ⟨⟨true,582317⟩,⟨true,579390⟩⟩,
        ⟨⟨false,62642⟩,⟨false,63366⟩⟩, ⟨⟨true,7142⟩,⟨true,6673⟩⟩,
        ⟨⟨false,582⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6327716230111⟩,⟨false,6329313035290⟩⟩, [
        ⟨⟨false,6303485246895⟩,⟨false,6305101289412⟩⟩,
        ⟨⟨true,512473638049⟩,⟨true,511960328930⟩⟩,
        ⟨⟨false,48283165217⟩,⟨false,48358483165⟩⟩, ⟨⟨true,4775159381⟩,⟨true,4765057612⟩⟩,
        ⟨⟨false,486099696⟩,⟨false,487401918⟩⟩, ⟨⟨true,50840425⟩,⟨true,50675821⟩⟩,
        ⟨⟨false,5369530⟩,⟨false,5390391⟩⟩, ⟨⟨true,578898⟩,⟨true,575936⟩⟩,
        ⟨⟨false,62251⟩,⟨false,63018⟩⟩, ⟨⟨true,7115⟩,⟨true,6600⟩⟩,
        ⟨⟨false,564⟩,⟨false,1053⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6327716230111⟩,⟨false,6329313035290⟩⟩,
        ⟨⟨true,514864911194⟩,⟨true,514351875627⟩⟩,
        ⟨⟨false,48527151775⟩,⟨false,48602594638⟩⟩, ⟨⟨true,4800624954⟩,⟨true,4790494741⟩⟩,
        ⟨⟨false,488795196⟩,⟨false,490102033⟩⟩, ⟨⟨true,51130329⟩,⟨true,50965043⟩⟩,
        ⟨⟨false,5400880⟩,⟨false,5421827⟩⟩, ⟨⟨true,582333⟩,⟨true,579358⟩⟩,
        ⟨⟨false,62626⟩,⟨false,63398⟩⟩, ⟨⟨true,7158⟩,⟨true,6641⟩⟩,
        ⟨⟨false,566⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6380031434384⟩,⟨false,6381636034863⟩⟩, [
        ⟨⟨false,6355765616312⟩,⟨false,6357389555854⟩⟩,
        ⟨⟨true,510582038692⟩,⟨true,510065569711⟩⟩,
        ⟨⟨false,48352599861⟩,⟨false,48428135598⟩⟩, ⟨⟨true,4772574698⟩,⟨true,4762461034⟩⟩,
        ⟨⟨false,486197186⟩,⟨false,487500047⟩⟩, ⟨⟨true,50836722⟩,⟨true,50672043⟩⟩,
        ⟨⟨false,5369651⟩,⟨false,5390560⟩⟩, ⟨⟨true,578914⟩,⟨true,575904⟩⟩,
        ⟨⟨false,62235⟩,⟨false,63050⟩⟩, ⟨⟨true,7131⟩,⟨true,6568⟩⟩,
        ⟨⟨false,548⟩,⟨false,1085⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6380031434384⟩,⟨false,6381636034863⟩⟩,
        ⟨⟨true,512972015129⟩,⟨true,512455821559⟩⟩,
        ⟨⟨false,48596635342⟩,⟨false,48672295991⟩⟩, ⟨⟨true,4798038403⟩,⟨true,4787896290⟩⟩,
        ⟨⟨false,488892757⟩,⟨false,490200236⟩⟩, ⟨⟨true,51126623⟩,⟨true,50961263⟩⟩,
        ⟨⟨false,5401001⟩,⟨false,5421996⟩⟩, ⟨⟨true,582349⟩,⟨true,579326⟩⟩,
        ⟨⟨false,62610⟩,⟨false,63430⟩⟩, ⟨⟨true,7174⟩,⟨true,6609⟩⟩,
        ⟨⟨false,550⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6414988078069⟩,⟨false,6416599386080⟩⟩, [
        ⟨⟨false,6390675695935⟩,⟨false,6392306436825⟩⟩,
        ⟨⟨true,508787989311⟩,⟨true,508269304947⟩⟩,
        ⟨⟨false,48445463284⟩,⟨false,48521213390⟩⟩, ⟨⟨true,4767733285⟩,⟨true,4757603529⟩⟩,
        ⟨⟨false,486451348⟩,⟨false,487755354⟩⟩, ⟨⟨true,50823310⟩,⟨true,50658510⟩⟩,
        ⟨⟨false,5370344⟩,⟨false,5391304⟩⟩, ⟨⟨true,578899⟩,⟨true,575841⟩⟩,
        ⟨⟨false,62219⟩,⟨false,63082⟩⟩, ⟨⟨true,7147⟩,⟨true,6536⟩⟩,
        ⟨⟨false,532⟩,⟨false,1117⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6414988078069⟩,⟨false,6416599386080⟩⟩,
        ⟨⟨true,511175538243⟩,⟨true,510657131473⟩⟩,
        ⟨⟨false,48689626222⟩,⟨false,48765501240⟩⟩, ⟨⟨true,4793190252⟩,⟨true,4783032039⟩⟩,
        ⟨⟨false,489147281⟩,⟨false,490455902⟩⟩, ⟨⟨true,51113191⟩,⟨true,50947710⟩⟩,
        ⟨⟨false,5401695⟩,⟨false,5422741⟩⟩, ⟨⟨true,582334⟩,⟨true,579263⟩⟩,
        ⟨⟨false,62594⟩,⟨false,63462⟩⟩, ⟨⟨true,7190⟩,⟨true,6577⟩⟩,
        ⟨⟨false,534⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6438151863380⟩,⟨false,6439768616481⟩⟩, [
        ⟨⟨false,6413787758140⟩,⟨false,6415424020963⟩⟩,
        ⟨⟨true,507247233982⟩,⟨true,506726985116⟩⟩,
        ⟨⟨false,48548619332⟩,⟨false,48624561316⟩⟩, ⟨⟨true,4760796830⟩,⟨true,4750648546⟩⟩,
        ⟨⟨false,486919761⟩,⟨false,488225422⟩⟩, ⟨⟨true,50791565⟩,⟨true,50626584⟩⟩,
        ⟨⟨false,5372484⟩,⟨false,5393501⟩⟩, ⟨⟨true,578776⟩,⟨true,575670⟩⟩,
        ⟨⟨false,62205⟩,⟨false,63116⟩⟩, ⟨⟨true,7163⟩,⟨true,6504⟩⟩,
        ⟨⟨false,516⟩,⟨false,1149⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6438151863380⟩,⟨false,6439768616481⟩⟩,
        ⟨⟨true,509631305028⟩,⟨true,509111335855⟩⟩,
        ⟨⟨false,48793017141⟩,⟨false,48869084078⟩⟩, ⟨⟨true,4786237866⟩,⟨true,4776061114⟩⟩,
        ⟨⟨false,489616778⟩,⟨false,490927056⟩⟩, ⟨⟨true,51081374⟩,⟨true,50915708⟩⟩,
        ⟨⟨false,5403839⟩,⟨false,5424946⟩⟩, ⟨⟨true,582211⟩,⟨true,579091⟩⟩,
        ⟨⟨false,62580⟩,⟨false,63496⟩⟩, ⟨⟨true,7206⟩,⟨true,6545⟩⟩,
        ⟨⟨false,518⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6453373709760⟩,⟨false,6454994703201⟩⟩, [
        ⟨⟨false,6428958295084⟩,⟨false,6430598856290⟩⟩,
        ⟨⟨true,506003210249⟩,⟨true,505481840326⟩⟩,
        ⟨⟨false,48650924016⟩,⟨false,48727028455⟩⟩, ⟨⟨true,4752359236⟩,⟨true,4742191874⟩⟩,
        ⟨⟨false,487617651⟩,⟨false,488925370⟩⟩, ⟨⟨true,50733697⟩,⟨true,50568462⟩⟩,
        ⟨⟨false,5377274⟩,⟨false,5398360⟩⟩, ⟨⟨true,578399⟩,⟨true,575243⟩⟩,
        ⟨⟨false,62215⟩,⟨false,63174⟩⟩, ⟨⟨true,7179⟩,⟨true,6472⟩⟩,
        ⟨⟨false,500⟩,⟨false,1181⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6453373709760⟩,⟨false,6454994703201⟩⟩,
        ⟨⟨true,508383049485⟩,⟨true,507861961229⟩⟩,
        ⟨⟨false,48895671846⟩,⟨false,48971901320⟩⟩, ⟨⟨true,4777771237⟩,⟨true,4767575382⟩⟩,
        ⟨⟨false,490317083⟩,⟨false,491629422⟩⟩, ⟨⟨true,51023304⟩,⟨true,50857387⟩⟩,
        ⟨⟨false,5408649⟩,⟨false,5429823⟩⟩, ⟨⟨true,581833⟩,⟨true,578662⟩⟩,
        ⟨⟨false,62590⟩,⟨false,63554⟩⟩, ⟨⟨true,7222⟩,⟨true,6513⟩⟩,
        ⟨⟨false,502⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6463293514817⟩,⟨false,6464917706229⟩⟩, [
        ⟨⟨false,6438831004366⟩,⟨false,6440474804632⟩⟩,
        ⟨⟨true,505041571773⟩,⟨true,504519385973⟩⟩,
        ⟨⟨false,48744782630⟩,⟨false,48821019646⟩⟩, ⟨⟨true,4743179491⟩,⟨true,4732993866⟩⟩,
        ⟨⟨false,488517320⟩,⟨false,489827346⟩⟩, ⟨⟨true,50645364⟩,⟨true,50479810⟩⟩,
        ⟨⟨false,5385945⟩,⟨false,5407113⟩⟩, ⟨⟨true,577566⟩,⟨true,574360⟩⟩,
        ⟨⟨false,62276⟩,⟨false,63283⟩⟩, ⟨⟨true,7195⟩,⟨true,6440⟩⟩,
        ⟨⟨false,484⟩,⟨false,1213⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6463293514817⟩,⟨false,6464917706229⟩⟩,
        ⟨⟨true,507416804751⟩,⟨true,506894902099⟩⟩,
        ⟨⟨false,48989981899⟩,⟨false,49066344076⟩⟩, ⟨⟨true,4768547157⟩,⟨true,4758332999⟩⟩,
        ⟨⟨false,491221115⟩,⟨false,492535769⟩⟩, ⟨⟨true,50934541⟩,⟨true,50768304⟩⟩,
        ⟨⟨false,5417362⟩,⟨false,5438617⟩⟩, ⟨⟨true,580997⟩,⟨true,577772⟩⟩,
        ⟨⟨false,62651⟩,⟨false,63663⟩⟩, ⟨⟨true,7238⟩,⟨true,6481⟩⟩,
        ⟨⟨false,486⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6469704384349⟩,⟨false,6471330925401⟩⟩, [
        ⟨⟨false,6445201066245⟩,⟨false,6446847243514⟩⟩,
        ⟨⟨true,504322598592⟩,⟨true,503799821357⟩⟩,
        ⟨⟨false,48826056268⟩,⟨false,48902398520⟩⟩, ⟨⟨true,4733978103⟩,⟨true,4723775913⟩⟩,
        ⟨⟨false,489560661⟩,⟨false,490873112⟩⟩, ⟨⟨true,50526896⟩,⟨true,50360968⟩⟩,
        ⟨⟨false,5399398⟩,⟨false,5420660⟩⟩, ⟨⟨true,576055⟩,⟨true,572794⟩⟩,
        ⟨⟨false,62426⟩,⟨false,63482⟩⟩, ⟨⟨true,7199⟩,⟨true,6396⟩⟩,
        ⟨⟨false,468⟩,⟨false,1245⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6469704384349⟩,⟨false,6471330925401⟩⟩,
        ⟨⟨true,506693211415⟩,⟨true,506170718245⟩⟩,
        ⟨⟨false,49071779417⟩,⟨false,49148247006⟩⟩, ⟨⟨true,4759286272⟩,⟨true,4749055498⟩⟩,
        ⟨⟨false,492271226⟩,⟨false,493588313⟩⟩, ⟨⟨true,50815302⟩,⟨true,50648689⟩⟩,
        ⟨⟨false,5430904⟩,⟨false,5452249⟩⟩, ⟨⟨true,579476⟩,⟨true,576198⟩⟩,
        ⟨⟨false,62805⟩,⟨false,63865⟩⟩, ⟨⟨true,7242⟩,⟨true,6437⟩⟩,
        ⟨⟨false,470⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4963042494249⟩,⟨false,4969018090953⟩⟩, [
        ⟨⟨false,4934378094366⟩,⟨false,4940358973985⟩⟩,
        ⟨⟨true,531398376767⟩,⟨true,530342082000⟩⟩,
        ⟨⟨false,57077540456⟩,⟨false,57236328381⟩⟩, ⟨⟨true,6173158048⟩,⟨true,6151118909⟩⟩,
        ⟨⟨false,663767620⟩,⟨false,666684752⟩⟩, ⟨⟨true,72094779⟩,⟨true,71720540⟩⟩,
        ⟨⟨false,7759395⟩,⟨false,7806383⟩⟩, ⟨⟨true,846361⟩,⟨true,840529⟩⟩,
        ⟨⟨false,91146⟩,⟨false,91893⟩⟩, ⟨⟨true,10008⟩,⟨true,9877⟩⟩,
        ⟨⟨false,1050⟩,⟨false,1116⟩⟩, ⟨⟨true,144⟩,⟨true,91⟩⟩], [
        ⟨⟨false,4963042494249⟩,⟨false,4969018090953⟩⟩,
        ⟨⟨true,534489397573⟩,⟨true,533431203134⟩⟩,
        ⟨⟨false,57410890199⟩,⟨false,57570153070⟩⟩, ⟨⟨true,6209257860⟩,⟨true,6187137852⟩⟩,
        ⟨⟨false,667664521⟩,⟨false,670593640⟩⟩, ⟨⟨true,72518573⟩,⟨true,72142681⟩⟩,
        ⟨⟨false,7805178⟩,⟨false,7852386⟩⟩, ⟨⟨true,851363⟩,⟨true,845501⟩⟩,
        ⟨⟨false,91689⟩,⟨false,92436⟩⟩, ⟨⟨true,10066⟩,⟨true,9935⟩⟩,
        ⟨⟨false,1056⟩,⟨false,1116⟩⟩, ⟨⟨true,145⟩,⟨true,92⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8127334861125⟩,⟨false,8136649218003⟩⟩, [
        ⟨⟨false,8084777645593⟩,⟨false,8094103419786⟩⟩,
        ⟨⟨true,826997075543⟩,⟨true,825377036622⟩⟩,
        ⟨⟨false,84757212086⟩,⟨false,84992771546⟩⟩, ⟨⟨true,8784122200⟩,⟨true,8752586894⟩⟩,
        ⟨⟨false,908693739⟩,⟨false,912723139⟩⟩, ⟨⟨true,95319881⟩,⟨true,94819804⟩⟩,
        ⟨⟨false,9941580⟩,⟨false,10002494⟩⟩, ⟨⟨true,1054381⟩,⟨true,1047007⟩⟩,
        ⟨⟨false,110700⟩,⟨false,111644⟩⟩, ⟨⟨true,11908⟩,⟨true,11710⟩⟩,
        ⟨⟨false,1201⟩,⟨false,1320⟩⟩, ⟨⟨true,186⟩,⟨true,82⟩⟩], [
        ⟨⟨false,8127334861125⟩,⟨false,8136649218003⟩⟩,
        ⟨⟨true,831394385206⟩,⟨true,829771880375⟩⟩,
        ⟨⟨false,85213495463⟩,⟨false,85449692451⟩⟩, ⟨⟨true,8831841919⟩,⟨true,8800199943⟩⟩,
        ⟨⟨false,913685952⟩,⟨false,917730780⟩⟩, ⟨⟨true,95847744⟩,⟨true,95345594⟩⟩,
        ⟨⟨false,9997185⟩,⟨false,10058370⟩⟩, ⟨⟨true,1060322⟩,⟨true,1052911⟩⟩,
        ⟨⟨false,111330⟩,⟨false,112273⟩⟩, ⟨⟨true,11973⟩,⟨true,11776⟩⟩,
        ⟨⟨false,1207⟩,⟨false,1321⟩⟩, ⟨⟨true,187⟩,⟨true,83⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10128259521479⟩,⟨false,10139387357604⟩⟩, [
        ⟨⟨false,10079323451162⟩,⟨false,10090467422372⟩⟩,
        ⟨⟨true,986340609621⟩,⟨true,984425281483⟩⟩,
        ⟨⟨false,97471750773⟩,⟨false,97743166422⟩⟩, ⟨⟨true,9806921243⟩,⟨true,9771511670⟩⟩,
        ⟨⟨false,990546535⟩,⟨false,994969137⟩⟩, ⟨⟨true,101949301⟩,⟨true,101410809⟩⟩,
        ⟨⟨false,10473516⟩,⟨false,10538119⟩⟩, ⟨⟨true,1097769⟩,⟨true,1090022⟩⟩,
        ⟨⟨false,114167⟩,⟨false,115187⟩⟩, ⟨⟨true,12219⟩,⟨true,11970⟩⟩,
        ⟨⟨false,1199⟩,⟨false,1367⟩⟩, ⟨⟨true,218⟩,⟨true,66⟩⟩], [
        ⟨⟨false,10128259521479⟩,⟨false,10139387357604⟩⟩,
        ⟨⟨true,991249238461⟩,⟨true,989331320753⟩⟩,
        ⟨⟨false,97969100054⟩,⟨false,98241204218⟩⟩, ⟨⟨true,9857955199⟩,⟨true,9822431484⟩⟩,
        ⟨⟨false,995805634⟩,⟨false,1000244546⟩⟩, ⟨⟨true,102498850⟩,⟨true,101958185⟩⟩,
        ⟨⟨false,10530875⟩,⟨false,10595754⟩⟩, ⟨⟨true,1103850⟩,⟨true,1096067⟩⟩,
        ⟨⟨false,114806⟩,⟨false,115828⟩⟩, ⟨⟨true,12284⟩,⟨true,12036⟩⟩,
        ⟨⟨false,1205⟩,⟨false,1368⟩⟩, ⟨⟨true,219⟩,⟨true,67⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11383163199112⟩,⟨false,11395241714415⟩⟩, [
        ⟨⟨false,11331501571340⟩,⟨false,11343599246583⟩⟩,
        ⟨⟨true,1068828345228⟩,⟨true,1066760755494⟩⟩,
        ⟨⟨false,102905791713⟩,⟨false,103193309072⟩⟩,
        ⟨⟨true,10168346087⟩,⟨true,10131459452⟩⟩, ⟨⟨false,1014473982⟩,⟨false,1019022732⟩⟩,
        ⟨⟨true,103555696⟩,⟨true,103006855⟩⟩, ⟨⟨false,10580318⟩,⟨false,10645777⟩⟩,
        ⟨⟨true,1105024⟩,⟨true,1097173⟩⟩, ⟨⟨false,114626⟩,⟨false,115697⟩⟩,
        ⟨⟨true,12277⟩,⟨true,11978⟩⟩, ⟨⟨false,1183⟩,⟨false,1399⟩⟩, ⟨⟨true,250⟩,⟨true,50⟩⟩], [
        ⟨⟨false,11383163199112⟩,⟨false,11395241714415⟩⟩,
        ⟨⟨true,1073917520085⟩,⟨true,1071847335036⟩⟩,
        ⟨⟨false,103415142440⟩,⟨false,103703362706⟩⟩,
        ⟨⟨true,10220182505⟩,⟨true,10183179819⟩⟩, ⟨⟨false,1019786662⟩,⟨false,1024351915⟩⟩,
        ⟨⟨true,104108859⟩,⟨true,103557828⟩⟩, ⟨⟨false,10637920⟩,⟨false,10703655⟩⟩,
        ⟨⟨true,1111123⟩,⟨true,1103235⟩⟩, ⟨⟨false,115266⟩,⟨false,116340⟩⟩,
        ⟨⟨true,12342⟩,⟨true,12044⟩⟩, ⟨⟨false,1189⟩,⟨false,1400⟩⟩, ⟨⟨true,251⟩,⟨true,51⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12163739872537⟩,⟨false,12176293672082⟩⟩, [
        ⟨⟨false,12111027352653⟩,⟨false,12123601990135⟩⟩,
        ⟨⟨true,1109197125697⟩,⟨true,1107052134074⟩⟩,
        ⟨⟨false,105001026997⟩,⟨false,105295396043⟩⟩,
        ⟨⟨true,10278456678⟩,⟨true,10241059337⟩⟩, ⟨⟨false,1020239609⟩,⟨false,1024823503⟩⟩,
        ⟨⟨true,103862975⟩,⟨true,103311792⟩⟩, ⟨⟨false,10596514⟩,⟨false,10662156⟩⟩,
        ⟨⟨true,1105922⟩,⟨true,1098015⟩⟩, ⟨⟨false,114647⟩,⟨false,115768⟩⟩,
        ⟨⟨true,12309⟩,⟨true,11962⟩⟩, ⟨⟨false,1167⟩,⟨false,1431⟩⟩, ⟨⟨true,282⟩,⟨true,34⟩⟩], [
        ⟨⟨false,12163739872537⟩,⟨false,12176293672082⟩⟩,
        ⟨⟨true,1114341260833⟩,⟨true,1112193684908⟩⟩,
        ⟨⟨false,105513269569⟩,⟨false,105808345087⟩⟩,
        ⟨⟨true,10330446467⟩,⟨true,10292932658⟩⟩, ⟨⟨false,1025560420⟩,⟨false,1030160851⟩⟩,
        ⟨⟨true,104416575⟩,⟨true,103863201⟩⟩, ⟨⟨false,10654139⟩,⟨false,10720054⟩⟩,
        ⟨⟨true,1112023⟩,⟨true,1104078⟩⟩, ⟨⟨false,115288⟩,⟨false,116411⟩⟩,
        ⟨⟨true,12374⟩,⟨true,12028⟩⟩, ⟨⟨false,1173⟩,⟨false,1432⟩⟩, ⟨⟨true,283⟩,⟨true,35⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12645295282119⟩,⟨false,12658070728327⟩⟩, [
        ⟨⟨false,12592238498841⟩,⟨false,12605035582374⟩⟩,
        ⟨⟨true,1127301587390⟩,⟨true,1125117552314⟩⟩,
        ⟨⟨false,105687151052⟩,⟨false,105984214418⟩⟩,
        ⟨⟨true,10304955684⟩,⟨true,10267406560⟩⟩, ⟨⟨false,1021261802⟩,⟨false,1025853560⟩⟩,
        ⟨⟨true,103903416⟩,⟨true,103351819⟩⟩, ⟨⟨false,10598075⟩,⟨false,10663776⟩⟩,
        ⟨⟨true,1106010⟩,⟨true,1098054⟩⟩, ⟨⟨false,114631⟩,⟨false,115800⟩⟩,
        ⟨⟨true,12341⟩,⟨true,11946⟩⟩, ⟨⟨false,1151⟩,⟨false,1463⟩⟩, ⟨⟨true,314⟩,⟨true,18⟩⟩], [
        ⟨⟨false,12645295282119⟩,⟨false,12658070728327⟩⟩,
        ⟨⟨true,1132458936019⟩,⟨true,1130272322751⟩⟩,
        ⟨⟨false,106199906504⟩,⟨false,106497677098⟩⟩,
        ⟨⟨true,10356965630⟩,⟨true,10319299973⟩⟩, ⟨⟨false,1026583409⟩,⟨false,1031191708⟩⟩,
        ⟨⟨true,104457045⟩,⟨true,103903255⟩⟩, ⟨⟨false,10655700⟩,⟨false,10721678⟩⟩,
        ⟨⟨true,1112111⟩,⟨true,1104117⟩⟩, ⟨⟨false,115272⟩,⟨false,116443⟩⟩,
        ⟨⟨true,12406⟩,⟨true,12012⟩⟩, ⟨⟨false,1157⟩,⟨false,1464⟩⟩, ⟨⟨true,315⟩,⟨true,19⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12939942593468⟩,⟨false,12952809887903⟩⟩, [
        ⟨⟨false,12886802886517⟩,⟨false,12899692121884⟩⟩,
        ⟨⟨true,1134189927460⟩,⟨true,1131986111603⟩⟩,
        ⟨⟨false,105852209640⟩,⟨false,106150191759⟩⟩,
        ⟨⟨true,10309063560⟩,⟨true,10271480297⟩⟩, ⟨⟨false,1021364671⟩,⟨false,1025957627⟩⟩,
        ⟨⟨true,103906126⟩,⟨true,103354449⟩⟩, ⟨⟨false,10598120⟩,⟨false,10663870⟩⟩,
        ⟨⟨true,1106042⟩,⟨true,1098038⟩⟩, ⟨⟨false,114615⟩,⟨false,115832⟩⟩,
        ⟨⟨true,12373⟩,⟨true,11930⟩⟩, ⟨⟨false,1135⟩,⟨false,1495⟩⟩, ⟨⟨true,346⟩,⟨true,2⟩⟩], [
        ⟨⟨false,12939942593468⟩,⟨false,12952809887903⟩⟩,
        ⟨⟨true,1139349321077⟩,⟨true,1137142928499⟩⟩,
        ⟨⟨false,106365016774⟩,⟨false,106663706237⟩⟩,
        ⟨⟨true,10361074845⟩,⟨true,10323375039⟩⟩, ⟨⟨false,1026686312⟩,⟨false,1031295806⟩⟩,
        ⟨⟨true,104459756⟩,⟨true,103905886⟩⟩, ⟨⟨false,10655745⟩,⟨false,10721772⟩⟩,
        ⟨⟨true,1112143⟩,⟨true,1104101⟩⟩, ⟨⟨false,115256⟩,⟨false,116475⟩⟩,
        ⟨⟨true,12438⟩,⟨true,11996⟩⟩, ⟨⟨false,1141⟩,⟨false,1496⟩⟩, ⟨⟨true,347⟩,⟨true,3⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13118749470315⟩,⟨false,13131645953059⟩⟩, [
        ⟨⟨false,13065600909578⟩,⟨false,13078519396167⟩⟩,
        ⟨⟨true,1135812185209⟩,⟨true,1133598111418⟩⟩,
        ⟨⟨false,105869748401⟩,⟨false,106167941045⟩⟩,
        ⟨⟨true,10309277430⟩,⟨true,10271690381⟩⟩, ⟨⟨false,1021367313⟩,⟨false,1025960370⟩⟩,
        ⟨⟨true,103906189⟩,⟨true,103354463⟩⟩, ⟨⟨false,10598104⟩,⟨false,10663902⟩⟩,
        ⟨⟨true,1106074⟩,⟨true,1098022⟩⟩, ⟨⟨false,114599⟩,⟨false,115864⟩⟩,
        ⟨⟨true,12405⟩,⟨true,11914⟩⟩, ⟨⟨false,1119⟩,⟨false,1527⟩⟩, ⟨⟨true,378⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13118749470315⟩,⟨false,13131645953059⟩⟩,
        ⟨⟨true,1140971684812⟩,⟨true,1138755034309⟩⟩,
        ⟨⟨false,106382556873⟩,⟨false,106681456872⟩⟩,
        ⟨⟨true,10361288734⟩,⟨true,10323585141⟩⟩, ⟨⟨false,1026688954⟩,⟨false,1031298549⟩⟩,
        ⟨⟨true,104459819⟩,⟨true,103905900⟩⟩, ⟨⟨false,10655729⟩,⟨false,10721804⟩⟩,
        ⟨⟨true,1112175⟩,⟨true,1104085⟩⟩, ⟨⟨false,115240⟩,⟨false,116507⟩⟩,
        ⟨⟨true,12470⟩,⟨true,11980⟩⟩, ⟨⟨false,1125⟩,⟨false,1528⟩⟩, ⟨⟨true,379⟩,⟨false,13⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13226361608765⟩,⟨false,13239274657680⟩⟩, [
        ⟨⟨false,13173210583934⟩,⟨false,13186145662465⟩⟩,
        ⟨⟨true,1135240727133⟩,⟨true,1133020670067⟩⟩,
        ⟨⟨false,105874614995⟩,⟨false,106172879082⟩⟩,
        ⟨⟨true,10309230799⟩,⟨true,10271642744⟩⟩, ⟨⟨false,1021367775⟩,⟨false,1025960891⟩⟩,
        ⟨⟨true,103906204⟩,⟨true,103354430⟩⟩, ⟨⟨false,10598088⟩,⟨false,10663934⟩⟩,
        ⟨⟨true,1106091⟩,⟨true,1097991⟩⟩, ⟨⟨false,114583⟩,⟨false,115896⟩⟩,
        ⟨⟨true,12422⟩,⟨true,11883⟩⟩, ⟨⟨false,1103⟩,⟨false,1559⟩⟩, ⟨⟨true,395⟩,⟨false,45⟩⟩], [
        ⟨⟨false,13226361608765⟩,⟨false,13239274657680⟩⟩,
        ⟨⟨true,1140400203060⟩,⟨true,1138177569499⟩⟩,
        ⟨⟨false,106387423711⟩,⟨false,106686395151⟩⟩,
        ⟨⟨true,10361242101⟩,⟨true,10323537500⟩⟩, ⟨⟨false,1026689416⟩,⟨false,1031299070⟩⟩,
        ⟨⟨true,104459834⟩,⟨true,103905867⟩⟩, ⟨⟨false,10655713⟩,⟨false,10721836⟩⟩,
        ⟨⟨true,1112192⟩,⟨true,1104054⟩⟩, ⟨⟨false,115224⟩,⟨false,116539⟩⟩,
        ⟨⟨true,12487⟩,⟨true,11949⟩⟩, ⟨⟨false,1109⟩,⟨false,1560⟩⟩, ⟨⟨true,396⟩,⟨false,44⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13290590062742⟩,⟨false,13303523159792⟩⟩, [
        ⟨⟨false,13237425863852⟩,⟨false,13250381058218⟩⟩,
        ⟨⟨true,1133971293519⟩,⟨true,1131747212582⟩⟩,
        ⟨⟨false,105900817977⟩,⟨false,106199230688⟩⟩,
        ⟨⟨true,10308668305⟩,⟨true,10271075496⟩⟩, ⟨⟨false,1021380255⟩,⟨false,1025973549⟩⟩,
        ⟨⟨true,103905941⟩,⟨true,103354116⟩⟩, ⟨⟨false,10598074⟩,⟨false,10663968⟩⟩,
        ⟨⟨true,1106107⟩,⟨true,1097959⟩⟩, ⟨⟨false,114567⟩,⟨false,115928⟩⟩,
        ⟨⟨true,12438⟩,⟨true,11851⟩⟩, ⟨⟨false,1087⟩,⟨false,1591⟩⟩, ⟨⟨true,411⟩,⟨false,77⟩⟩], [
        ⟨⟨false,13290590062742⟩,⟨false,13303523159792⟩⟩,
        ⟨⟨true,1139130486598⟩,⟨true,1136903829927⟩⟩,
        ⟨⟨false,106413632980⟩,⟨false,106712753039⟩⟩,
        ⟨⟨true,10360679463⟩,⟨true,10322970108⟩⟩, ⟨⟨false,1026701900⟩,⟨false,1031311732⟩⟩,
        ⟨⟨true,104459571⟩,⟨true,103905553⟩⟩, ⟨⟨false,10655699⟩,⟨false,10721870⟩⟩,
        ⟨⟨true,1112208⟩,⟨true,1104022⟩⟩, ⟨⟨false,115208⟩,⟨false,116571⟩⟩,
        ⟨⟨true,12503⟩,⟨true,11917⟩⟩, ⟨⟨false,1093⟩,⟨false,1592⟩⟩, ⟨⟨true,412⟩,⟨false,76⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13328610599895⟩,⟨false,13341561746877⟩⟩, [
        ⟨⟨false,13275423628805⟩,⟨false,13288396943012⟩⟩,
        ⟨⟨true,1132667850340⟩,⟨true,1130440946284⟩⟩,
        ⟨⟨false,105946190092⟩,⟨false,106244778827⟩⟩,
        ⟨⟨true,10307066022⟩,⟨true,10269464397⟩⟩, ⟨⟨false,1021437606⟩,⟨false,1026031350⟩⟩,
        ⟨⟨true,103903884⟩,⟨true,103351993⟩⟩, ⟨⟨false,10598127⟩,⟨false,10664070⟩⟩,
        ⟨⟨true,1106123⟩,⟨true,1097927⟩⟩, ⟨⟨false,114551⟩,⟨false,115960⟩⟩,
        ⟨⟨true,12454⟩,⟨true,11819⟩⟩, ⟨⟨false,1071⟩,⟨false,1623⟩⟩, ⟨⟨true,427⟩,⟨false,109⟩⟩], [
        ⟨⟨false,13328610599895⟩,⟨false,13341561746877⟩⟩,
        ⟨⟨true,1137826239296⟩,⟨true,1135596760543⟩⟩,
        ⟨⟨false,106459033891⟩,⟨false,106758329976⟩⟩,
        ⟨⟨true,10359076136⟩,⟨true,10321357963⟩⟩, ⟨⟨false,1026759287⟩,⟨false,1031369573⟩⟩,
        ⟨⟨true,104457512⟩,⟨true,103903427⟩⟩, ⟨⟨false,10655752⟩,⟨false,10721972⟩⟩,
        ⟨⟨true,1112224⟩,⟨true,1103990⟩⟩, ⟨⟨false,115192⟩,⟨false,116603⟩⟩,
        ⟨⟨true,12519⟩,⟨true,11885⟩⟩, ⟨⟨false,1077⟩,⟨false,1624⟩⟩, ⟨⟨true,428⟩,⟨false,108⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13350932625410⟩,⟨false,13363898097710⟩⟩, [
        ⟨⟨false,13297718701479⟩,⟨false,13310706396247⟩⟩,
        ⟨⟨true,1131577305367⟩,⟨true,1129348378204⟩⟩,
        ⟨⟨false,105999921733⟩,⟨false,106298681269⟩⟩,
        ⟨⟨true,10304399248⟩,⟨true,10266785758⟩⟩, ⟨⟨false,1021570896⟩,⟨false,1026165436⟩⟩,
        ⟨⟨true,103897198⟩,⟨true,103345212⟩⟩, ⟨⟨false,10598443⟩,⟨false,10664436⟩⟩,
        ⟨⟨true,1106131⟩,⟨true,1097887⟩⟩, ⟨⟨false,114535⟩,⟨false,115992⟩⟩,
        ⟨⟨true,12470⟩,⟨true,11787⟩⟩, ⟨⟨false,1055⟩,⟨false,1655⟩⟩, ⟨⟨true,443⟩,⟨false,141⟩⟩], [
        ⟨⟨false,13350932625410⟩,⟨false,13363898097710⟩⟩,
        ⟨⟨true,1136734356675⟩,⟨true,1134502855724⟩⟩,
        ⟨⟨false,106512832401⟩,⟨false,106812299323⟩⟩,
        ⟨⟨true,10356405995⟩,⟨true,10318675954⟩⟩, ⟨⟨false,1026892747⟩,⟨false,1031503834⟩⟩,
        ⟨⟨true,104450817⟩,⟨true,103896637⟩⟩, ⟨⟨false,10656068⟩,⟨false,10722338⟩⟩,
        ⟨⟨true,1112232⟩,⟨true,1103950⟩⟩, ⟨⟨false,115176⟩,⟨false,116635⟩⟩,
        ⟨⟨true,12535⟩,⟨true,11853⟩⟩, ⟨⟨false,1061⟩,⟨false,1656⟩⟩, ⟨⟨true,444⟩,⟨false,140⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13363930535338⟩,⟨false,13376906577365⟩⟩, [
        ⟨⟨false,13310690179579⟩,⟨false,13323688481031⟩⟩,
        ⟨⟨true,1130752318304⟩,⟨true,1128521915213⟩⟩,
        ⟨⟨false,106052618463⟩,⟨false,106351528749⟩⟩,
        ⟨⟨true,10301018437⟩,⟨true,10263391668⟩⟩, ⟨⟨false,1021788729⟩,⟨false,1026384382⟩⟩,
        ⟨⟨true,103883125⟩,⟨true,103331006⟩⟩, ⟨⟨false,10599335⟩,⟨false,10665384⟩⟩,
        ⟨⟨true,1106095⟩,⟨true,1097802⟩⟩, ⟨⟨false,114519⟩,⟨false,116024⟩⟩,
        ⟨⟨true,12486⟩,⟨true,11755⟩⟩, ⟨⟨false,1039⟩,⟨false,1687⟩⟩, ⟨⟨true,459⟩,⟨false,173⟩⟩], [
        ⟨⟨false,13363930535338⟩,⟨false,13376906577365⟩⟩,
        ⟨⟨true,1135907673810⟩,⟨true,1133674697550⟩⟩,
        ⟨⟨false,106565638399⟩,⟨false,106865256153⟩⟩,
        ⟨⟨true,10353018114⟩,⟨true,10315274779⟩⟩, ⟨⟨false,1027111038⟩,⟨false,1031723238⟩⟩,
        ⟨⟨true,104436710⟩,⟨true,103882401⟩⟩, ⟨⟨false,10656963⟩,⟨false,10723287⟩⟩,
        ⟨⟨true,1112195⟩,⟨true,1103865⟩⟩, ⟨⟨false,115160⟩,⟨false,116667⟩⟩,
        ⟨⟨true,12551⟩,⟨true,11821⟩⟩, ⟨⟨false,1045⟩,⟨false,1688⟩⟩, ⟨⟨true,460⟩,⟨false,172⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13371437044450⟩,⟨false,13384420510653⟩⟩, [
        ⟨⟨false,13318173569074⟩,⟨false,13331179315863⟩⟩,
        ⟨⟨true,1130165917797⟩,⟨true,1127934440225⟩⟩,
        ⟨⟨false,106098701837⟩,⟨false,106397737563⟩⟩,
        ⟨⟨true,10297386382⟩,⟨true,10259746341⟩⟩, ⟨⟨false,1022075812⟩,⟨false,1026672804⟩⟩,
        ⟨⟨true,103860388⟩,⟨true,103308098⟩⟩, ⟨⟨false,10601120⟩,⟨false,10667229⟩⟩,
        ⟨⟨true,1105975⟩,⟨true,1097633⟩⟩, ⟨⟨false,114505⟩,⟨false,116058⟩⟩,
        ⟨⟨true,12502⟩,⟨true,11723⟩⟩, ⟨⟨false,1023⟩,⟨false,1719⟩⟩, ⟨⟨true,475⟩,⟨false,205⟩⟩], [
        ⟨⟨false,13371437044450⟩,⟨false,13384420510653⟩⟩,
        ⟨⟨true,1135319451074⟩,⟨true,1133085400392⟩⟩,
        ⟨⟨false,106611865806⟩,⟨false,106911609139⟩⟩,
        ⟨⟨true,10349374641⟩,⟨true,10311618012⟩⟩, ⟨⟨false,1027399029⟩,⟨false,1032012570⟩⟩,
        ⟨⟨true,104413902⟩,⟨true,103859420⟩⟩, ⟨⟨false,10658755⟩,⟨false,10725136⟩⟩,
        ⟨⟨true,1112074⟩,⟨true,1103695⟩⟩, ⟨⟨false,115146⟩,⟨false,116701⟩⟩,
        ⟨⟨true,12567⟩,⟨true,11789⟩⟩, ⟨⟨false,1029⟩,⟨false,1720⟩⟩, ⟨⟨true,476⟩,⟨false,204⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13375736634779⟩,⟨false,13388725128483⟩⟩, [
        ⟨⟨false,13322454459594⟩,⟨false,13335465243752⟩⟩,
        ⟨⟨true,1129766962086⟩,⟨true,1127534716432⟩⟩,
        ⟨⟨false,106135959406⟩,⟨false,106435095484⟩⟩,
        ⟨⟨true,10293899832⟩,⟨true,10256247487⟩⟩, ⟨⟨false,1022402752⟩,⟨false,1027001193⟩⟩,
        ⟨⟨true,103829685⟩,⟨true,103277191⟩⟩, ⟨⟨false,10603990⟩,⟨false,10670164⟩⟩,
        ⟨⟨true,1105727⟩,⟨true,1097334⟩⟩, ⟨⟨false,114508⟩,⟨false,116109⟩⟩,
        ⟨⟨true,12518⟩,⟨true,11691⟩⟩, ⟨⟨false,1007⟩,⟨false,1751⟩⟩, ⟨⟨true,491⟩,⟨false,237⟩⟩], [
        ⟨⟨false,13375736634779⟩,⟨false,13388725128483⟩⟩,
        ⟨⟨true,1134918745378⟩,⟨true,1132683926173⟩⟩,
        ⟨⟨false,106649287483⟩,⟨false,106949131345⟩⟩,
        ⟨⟨true,10345872670⟩,⟨true,10308103708⟩⟩, ⟨⟨false,1027727422⟩,⟨false,1032342415⟩⟩,
        ⟨⟨true,104383063⟩,⟨true,103828376⟩⟩, ⟨⟨false,10661638⟩,⟨false,10728083⟩⟩,
        ⟨⟨true,1111824⟩,⟨true,1103394⟩⟩, ⟨⟨false,115149⟩,⟨false,116752⟩⟩,
        ⟨⟨true,12583⟩,⟨true,11757⟩⟩, ⟨⟨false,1013⟩,⟨false,1752⟩⟩, ⟨⟨true,492⟩,⟨false,236⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13378179169275⟩,⟨false,13391170970136⟩⟩, [
        ⟨⟨false,13324882720678⟩,⟨false,13337896814748⟩⟩,
        ⟨⟨true,1129504461586⟩,⟨true,1127271678318⟩⟩,
        ⟨⟨false,106164380450⟩,⟨false,106463594583⟩⟩,
        ⟨⟨true,10290817921⟩,⟨true,10253154817⟩⟩, ⟨⟨false,1022737455⟩,⟨false,1027337347⟩⟩,
        ⟨⟨true,103793298⟩,⟨true,103240575⟩⟩, ⟨⟨false,10607933⟩,⟨false,10674175⟩⟩,
        ⟨⟨true,1105316⟩,⟨true,1096875⟩⟩, ⟨⟨false,114531⟩,⟨false,116181⟩⟩,
        ⟨⟨true,12534⟩,⟨true,11659⟩⟩, ⟨⟨false,991⟩,⟨false,1783⟩⟩, ⟨⟨true,507⟩,⟨false,269⟩⟩], [
        ⟨⟨false,13378179169275⟩,⟨false,13391170970136⟩⟩,
        ⟨⟨true,1134654697061⟩,⟨true,1132419339445⟩⟩,
        ⟨⟨false,106677876634⟩,⟨false,106977798760⟩⟩,
        ⟨⟨true,10342772473⟩,⟨true,10304992716⟩⟩, ⟨⟨false,1028064116⟩,⟨false,1032680568⟩⟩,
        ⟨⟨true,104346460⟩,⟨true,103791542⟩⟩, ⟨⟨false,10665603⟩,⟨false,10732122⟩⟩,
        ⟨⟨true,1111413⟩,⟨true,1102930⟩⟩, ⟨⟨false,115173⟩,⟨false,116824⟩⟩,
        ⟨⟨true,12599⟩,⟨true,11725⟩⟩, ⟨⟨false,997⟩,⟨false,1784⟩⟩, ⟨⟨true,508⟩,⟨false,268⟩⟩,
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
        (hz : (⟨⟨false,1001340946725⟩,⟨false,1011158014830⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1001340946725⟩,⟨false,1011158014830⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z107B0
