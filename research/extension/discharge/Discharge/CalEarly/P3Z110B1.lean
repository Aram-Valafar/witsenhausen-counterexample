import Discharge.CalEarly.P3Z110D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z110B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z110D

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

private def midA : Iv := ⟨⟨false,22784820906415⟩,⟨false,22786861276801⟩⟩
private def halfA : Iv := ⟨⟨false,4018200237540⟩,⟨false,4018263748553⟩⟩
private def midB : Iv := ⟨⟨false,30787538186185⟩,⟨false,30788590126885⟩⟩
private def halfB : Iv := ⟨⟨false,3983465101531⟩,⟨false,3984517042231⟩⟩
private def midDiff : Iv := ⟨⟨true,8002717279773⟩,⟨true,8001728850081⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143293393243⟩,⟨true,4143233419204⟩⟩,
    ⟨⟨false,132093520331⟩,⟨false,132094453369⟩⟩, ⟨⟨false,1184202390⟩,⟨false,1184293378⟩⟩,
    ⟨⟨true,13608804⟩,⟨true,13608663⟩⟩, ⟨⟨true,1052118⟩,⟨true,1052024⟩⟩,
    ⟨⟨false,10857⟩,⟨false,10862⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143236958876⟩,⟨false,4143289889244⟩⟩,
    ⟨⟨false,126316637469⟩,⟨false,126352685803⟩⟩, ⟨⟨false,1354554573⟩,⟨false,1355230936⟩⟩,
    ⟨⟨true,10609830⟩,⟨true,10596662⟩⟩, ⟨⟨true,1124348⟩,⟨true,1123030⟩⟩,
    ⟨⟨false,3463⟩,⟨false,3488⟩⟩, ⟨⟨false,1583⟩,⟨false,1593⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1867072673884⟩,⟨false,1867689712656⟩⟩, [
        ⟨⟨false,1855334282736⟩,⟨false,1855958248012⟩⟩,
        ⟨⟨true,208305665836⟩,⟨true,208127183214⟩⟩,
        ⟨⟨false,23379320155⟩,⟨false,23411791934⟩⟩, ⟨⟨true,2634899216⟩,⟨true,2629822462⟩⟩,
        ⟨⟨false,296214684⟩,⟨false,296949997⟩⟩, ⟨⟨true,33510898⟩,⟨true,33409151⟩⟩,
        ⟨⟨false,3773065⟩,⟨false,3786744⟩⟩, ⟨⟨true,428476⟩,⟨true,426650⟩⟩,
        ⟨⟨false,48294⟩,⟨false,48559⟩⟩, ⟨⟨true,5528⟩,⟨true,5455⟩⟩,
        ⟨⟨false,597⟩,⟨false,652⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1867072673884⟩,⟨false,1867689712656⟩⟩,
        ⟨⟨true,209626005377⟩,⟨true,209447586310⟩⟩,
        ⟨⟨false,23528047262⟩,⟨false,23560593974⟩⟩, ⟨⟨true,2651691714⟩,⟨true,2646597076⟩⟩,
        ⟨⟨false,298109145⟩,⟨false,298847567⟩⟩, ⟨⟨true,33725604⟩,⟨true,33623383⟩⟩,
        ⟨⟨false,3797317⟩,⟨false,3811072⟩⟩, ⟨⟨true,431235⟩,⟨true,429401⟩⟩,
        ⟨⟨false,48606⟩,⟨false,48874⟩⟩, ⟨⟨true,5565⟩,⟨true,5491⟩⟩,
        ⟨⟨false,604⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3222837419949⟩,⟨false,3223850838049⟩⟩, [
        ⟨⟨false,3204630943732⟩,⟨false,3205656195072⟩⟩,
        ⟨⟨true,340185799981⟩,⟨true,339889296304⟩⟩,
        ⟨⟨false,36269767522⟩,⟨false,36321667518⟩⟩, ⟨⟨true,3900965334⟩,⟨true,3893195121⟩⟩,
        ⟨⟨false,420257351⟩,⟨false,421336306⟩⟩, ⟨⟨true,45753106⟩,⟨true,45609578⟩⟩,
        ⟨⟨false,4975124⟩,⟨false,4993751⟩⟩, ⟨⟨true,547696⟩,⟨true,545272⟩⟩,
        ⟨⟨false,60002⟩,⟨false,60372⟩⟩, ⟨⟨true,6720⟩,⟨true,6592⟩⟩,
        ⟨⟨false,687⟩,⟨false,792⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3222837419949⟩,⟨false,3223850838049⟩⟩,
        ⟨⟨true,342139986955⟩,⟨true,341843631053⟩⟩,
        ⟨⟨false,36480736890⟩,⟨false,36532743311⟩⟩, ⟨⟨true,3923886916⟩,⟨true,3916091733⟩⟩,
        ⟨⟨false,422755000⟩,⟨false,423838164⟩⟩, ⟨⟨true,46027495⟩,⟨true,45883342⟩⟩,
        ⟨⟨false,5005265⟩,⟨false,5023981⟩⟩, ⟨⟨true,551041⟩,⟨true,548605⟩⟩,
        ⟨⟨false,60372⟩,⟨false,60743⟩⟩, ⟨⟨true,6762⟩,⟨true,6635⟩⟩,
        ⟨⟨false,695⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4199140627615⟩,⟨false,4200402314019⟩⟩, [
        ⟨⟨false,4177559369320⟩,⟨false,4178836171951⟩⟩,
        ⟨⟨true,421071904101⟩,⟨true,420697691836⟩⟩,
        ⟨⟨false,42998604544⟩,⟨false,43061826043⟩⟩, ⟨⟨true,4464040968⟩,⟨true,4454910577⟩⟩,
        ⟨⟨false,467264875⟩,⟨false,468493274⟩⟩, ⟨⟨true,49712133⟩,⟨true,49552980⟩⟩,
        ⟨⟨false,5306704⟩,⟨false,5326935⟩⟩, ⟨⟨true,575814⟩,⟨true,573204⟩⟩,
        ⟨⟨false,62340⟩,⟨false,62770⟩⟩, ⟨⟨true,6946⟩,⟨true,6770⟩⟩,
        ⟨⟨false,680⟩,⟨false,834⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4199140627615⟩,⟨false,4200402314019⟩⟩,
        ⟨⟨true,423307750542⟩,⟨true,422933751303⟩⟩,
        ⟨⟨false,43233150395⟩,⟨false,43296490745⟩⟩, ⟨⟨true,4488942947⟩,⟨true,4479785009⟩⟩,
        ⟨⟨false,469928837⟩,⟨false,471161794⟩⟩, ⟨⟨true,50000577⟩,⟨true,49840758⟩⟩,
        ⟨⟨false,5338029⟩,⟨false,5358355⟩⟩, ⟨⟨true,579260⟩,⟨true,576636⟩⟩,
        ⟨⟨false,62717⟩,⟨false,63151⟩⟩, ⟨⟨true,6989⟩,⟨true,6813⟩⟩,
        ⟨⟨false,688⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4896348625402⟩,⟨false,4897761096979⟩⟩, [
        ⟨⟨false,4873129882086⟩,⟨false,4874559536679⟩⟩,
        ⟨⟨true,468693971802⟩,⟨true,468268677954⟩⟩,
        ⟨⟨false,46264417561⟩,⟨false,46334017792⟩⟩, ⟨⟨true,4689723125⟩,⟨true,4679949512⟩⟩,
        ⟨⟨false,482828241⟩,⟨false,484115639⟩⟩, ⟨⟨true,50797432⟩,⟨true,50633124⟩⟩,
        ⟨⟨false,5381911⟩,⟨false,5402608⟩⟩, ⟨⟨true,581128⟩,⟨true,578436⟩⟩,
        ⟨⟨false,62686⟩,⟨false,63166⟩⟩, ⟨⟨true,6995⟩,⟨true,6771⟩⟩,
        ⟨⟨false,664⟩,⟨false,866⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4896348625402⟩,⟨false,4897761096979⟩⟩,
        ⟨⟨true,471042614023⟩,⟨true,470617572911⟩⟩,
        ⟨⟨false,46506767000⟩,⟨false,46576490628⟩⟩, ⟨⟨true,4715167543⟩,⟨true,4705365542⟩⟩,
        ⟨⟨false,485529922⟩,⟨false,486821975⟩⟩, ⟨⟨true,51088521⟩,⟨true,50923537⟩⟩,
        ⟨⟨false,5413422⟩,⟨false,5434213⟩⟩, ⟨⟨true,584585⟩,⟨true,581884⟩⟩,
        ⟨⟨false,63063⟩,⟨false,63548⟩⟩, ⟨⟨true,7038⟩,⟨true,6814⟩⟩,
        ⟨⟨false,672⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5390110176280⟩,⟨false,5391610682011⟩⟩, [
        ⟨⟨false,5366175283442⟩,⟨false,5367694178774⟩⟩,
        ⟨⟨true,495182481398⟩,⟨true,494723594621⟩⟩,
        ⟨⟨false,47692735480⟩,⟨false,47765759687⟩⟩, ⟨⟨true,4767582553⟩,⟨true,4757532451⟩⟩,
        ⟨⟨false,487066988⟩,⟨false,488374627⟩⟩, ⟨⟨true,51031734⟩,⟨true,50865991⟩⟩,
        ⟨⟨false,5394758⟩,⟨false,5415582⟩⟩, ⟨⟨true,581872⟩,⟨true,579125⟩⟩,
        ⟨⟨false,62701⟩,⟨false,63230⟩⟩, ⟨⟨true,7027⟩,⟨true,6755⟩⟩,
        ⟨⟨false,648⟩,⟨false,898⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5390110176280⟩,⟨false,5391610682011⟩⟩,
        ⟨⟨true,497570003550⟩,⟨true,497111389167⟩⟩,
        ⟨⟨false,47937210210⟩,⟨false,48010359326⟩⟩, ⟨⟨true,4793143968⟩,⟨true,4783065243⟩⟩,
        ⟨⟨false,489775115⟩,⟨false,491087440⟩⟩, ⟨⟨true,51323182⟩,⟨true,51156763⟩⟩,
        ⟨⟨false,5426289⟩,⟨false,5447207⟩⟩, ⟨⟨true,585331⟩,⟨true,582575⟩⟩,
        ⟨⟨false,63078⟩,⟨false,63612⟩⟩, ⟨⟨true,7070⟩,⟨true,6798⟩⟩,
        ⟨⟨false,656⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5736886501382⟩,⟨false,5738435681669⟩⟩, [
        ⟨⟨false,5712686101193⟩,⟨false,5714254303773⟩⟩,
        ⟨⟨true,508667196391⟩,⟨true,508186147348⟩⟩,
        ⟨⟨false,48222054659⟩,⟨false,48296780189⟩⟩, ⟨⟨true,4788733755⟩,⟨true,4778581611⟩⟩,
        ⟨⟨false,487912991⟩,⟨false,489226200⟩⟩, ⟨⟨true,51066377⟩,⟨true,50900317⟩⟩,
        ⟨⟨false,5396143⟩,⟨false,5417025⟩⟩, ⟨⟨true,581956⟩,⟨true,579160⟩⟩,
        ⟨⟨false,62685⟩,⟨false,63262⟩⟩, ⟨⟨true,7059⟩,⟨true,6739⟩⟩,
        ⟨⟨false,632⟩,⟨false,930⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5736886501382⟩,⟨false,5738435681669⟩⟩,
        ⟨⟨true,511065269172⟩,⟨true,510584500025⟩⟩,
        ⟨⟨false,48466953740⟩,⟨false,48541804615⟩⟩, ⟨⟨true,4814312446⟩,⟨true,4804131627⟩⟩,
        ⟨⟨false,490621823⟩,⟨false,491939724⟩⟩, ⟨⟨true,51357852⟩,⟨true,51191120⟩⟩,
        ⟨⟨false,5427675⟩,⟨false,5448651⟩⟩, ⟨⟨true,585415⟩,⟨true,582610⟩⟩,
        ⟨⟨false,63062⟩,⟨false,63644⟩⟩, ⟨⟨true,7102⟩,⟨true,6782⟩⟩,
        ⟨⟨false,640⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5978409712400⟩,⟨false,5979983644064⟩⟩, [
        ⟨⟨false,5954137361641⟩,⟨false,5955730588935⟩⟩,
        ⟨⟨true,514471563811⟩,⟨true,513975805859⟩⟩,
        ⟨⟨false,48365294312⟩,⟨false,48440748444⟩⟩, ⟨⟨true,4792405776⟩,⟨true,4782225387⟩⟩,
        ⟨⟨false,488007926⟩,⟨false,489322167⟩⟩, ⟨⟨true,51068958⟩,⟨true,50902821⟩⟩,
        ⟨⟨false,5396187⟩,⟨false,5417117⟩⟩, ⟨⟨true,581988⟩,⟨true,579144⟩⟩,
        ⟨⟨false,62669⟩,⟨false,63294⟩⟩, ⟨⟨true,7091⟩,⟨true,6723⟩⟩,
        ⟨⟨false,616⟩,⟨false,962⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5978409712400⟩,⟨false,5979983644064⟩⟩,
        ⟨⟨true,516871464970⟩,⟨true,516375988675⟩⟩,
        ⟨⟨false,48610241084⟩,⟨false,48685820646⟩⟩, ⟨⟨true,4817985743⟩,⟨true,4807776668⟩⟩,
        ⟨⟨false,490716790⟩,⟨false,492035727⟩⟩, ⟨⟨true,51360434⟩,⟨true,51193624⟩⟩,
        ⟨⟨false,5427719⟩,⟨false,5448743⟩⟩, ⟨⟨true,585447⟩,⟨true,582594⟩⟩,
        ⟨⟨false,63046⟩,⟨false,63676⟩⟩, ⟨⟨true,7134⟩,⟨true,6766⟩⟩,
        ⟨⟨false,624⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6145228734012⟩,⟨false,6146813449659⟩⟩, [
        ⟨⟨false,6120947950428⟩,⟨false,6122552026877⟩⟩,
        ⟨⟨true,515988896096⟩,⟨true,515483292901⟩⟩,
        ⟨⟨false,48381992555⟩,⟨false,48457649855⟩⟩, ⟨⟨true,4792614186⟩,⟨true,4782430079⟩⟩,
        ⟨⟨false,488010568⟩,⟨false,489324908⟩⟩, ⟨⟨true,51069022⟩,⟨true,50902836⟩⟩,
        ⟨⟨false,5396171⟩,⟨false,5417149⟩⟩, ⟨⟨true,582020⟩,⟨true,579128⟩⟩,
        ⟨⟨false,62653⟩,⟨false,63326⟩⟩, ⟨⟨true,7123⟩,⟨true,6707⟩⟩,
        ⟨⟨false,600⟩,⟨false,994⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6145228734012⟩,⟨false,6146813449659⟩⟩,
        ⟨⟨true,518388900512⟩,⟨true,517883579015⟩⟩,
        ⟨⟨false,48626940670⟩,⟨false,48702723405⟩⟩, ⟨⟨true,4818194171⟩,⟨true,4807981380⟩⟩,
        ⟨⟨false,490719432⟩,⟨false,492038468⟩⟩, ⟨⟨true,51360498⟩,⟨true,51193639⟩⟩,
        ⟨⟨false,5427703⟩,⟨false,5448775⟩⟩, ⟨⟨true,585479⟩,⟨true,582578⟩⟩,
        ⟨⟨false,63030⟩,⟨false,63708⟩⟩, ⟨⟨true,7166⟩,⟨true,6750⟩⟩,
        ⟨⟨false,608⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6259490623810⟩,⟨false,6261082683022⟩⟩, [
        ⟨⟨false,6235206739618⟩,⟨false,6236818191739⟩⟩,
        ⟨⟨true,515313182319⟩,⟨true,514800908954⟩⟩,
        ⟨⟨false,48388117279⟩,⟨false,48463863044⟩⟩, ⟨⟨true,4792551587⟩,⟨true,4782366154⟩⟩,
        ⟨⟨false,488011236⟩,⟨false,489325638⟩⟩, ⟨⟨true,51069035⟩,⟨true,50902801⟩⟩,
        ⟨⟨false,5396155⟩,⟨false,5417181⟩⟩, ⟨⟨true,582037⟩,⟨true,579097⟩⟩,
        ⟨⟨false,62637⟩,⟨false,63358⟩⟩, ⟨⟨true,7140⟩,⟨true,6676⟩⟩,
        ⟨⟨false,584⟩,⟨false,1026⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6259490623810⟩,⟨false,6261082683022⟩⟩,
        ⟨⟨true,517713154958⟩,⟨true,517201163582⟩⟩,
        ⟨⟨false,48633065743⟩,⟨false,48708936941⟩⟩, ⟨⟨true,4818131569⟩,⟨true,4807917452⟩⟩,
        ⟨⟨false,490720100⟩,⟨false,492039198⟩⟩, ⟨⟨true,51360511⟩,⟨true,51193604⟩⟩,
        ⟨⟨false,5427687⟩,⟨false,5448807⟩⟩, ⟨⟨true,585496⟩,⟨true,582547⟩⟩,
        ⟨⟨false,63014⟩,⟨false,63740⟩⟩, ⟨⟨true,7183⟩,⟨true,6719⟩⟩,
        ⟨⟨false,592⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6337101975412⟩,⟨false,6338702303032⟩⟩, [
        ⟨⟨false,6312800172337⟩,⟨false,6314419981137⟩⟩,
        ⟨⟨true,513684425947⟩,⟨true,513167572931⟩⟩,
        ⟨⟨false,48423770215⟩,⟨false,48499699529⟩⟩, ⟨⟨true,4791741139⟩,⟨true,4781549336⟩⟩,
        ⟨⟨false,488030267⟩,⟨false,489344895⟩⟩, ⟨⟨true,51068598⟩,⟨true,50902311⟩⟩,
        ⟨⟨false,5396145⟩,⟨false,5417219⟩⟩, ⟨⟨true,582053⟩,⟨true,579065⟩⟩,
        ⟨⟨false,62621⟩,⟨false,63390⟩⟩, ⟨⟨true,7156⟩,⟨true,6644⟩⟩,
        ⟨⟨false,568⟩,⟨false,1058⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6337101975412⟩,⟨false,6338702303032⟩⟩,
        ⟨⟨true,516083991139⟩,⟨true,515567421263⟩⟩,
        ⟨⟨false,48668728249⟩,⟨false,48744783002⟩⟩, ⟨⟨true,4817320891⟩,⟨true,4807100404⟩⟩,
        ⟨⟨false,490739136⟩,⟨false,492058461⟩⟩, ⟨⟨true,51360074⟩,⟨true,51193114⟩⟩,
        ⟨⟨false,5427677⟩,⟨false,5448845⟩⟩, ⟨⟨true,585512⟩,⟨true,582515⟩⟩,
        ⟨⟨false,62998⟩,⟨false,63772⟩⟩, ⟨⟨true,7199⟩,⟨true,6687⟩⟩,
        ⟨⟨false,576⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6389380857559⟩,⟨false,6390988980746⟩⟩, [
        ⟨⟨false,6365044332460⟩,⟨false,6366672039109⟩⟩,
        ⟨⟨true,511796606892⟩,⟨true,511276575190⟩⟩,
        ⟨⟨false,48492978233⟩,⟨false,48569126419⟩⟩, ⟨⟨true,4789168063⟩,⟨true,4778964320⟩⟩,
        ⟨⟨false,488127204⟩,⟨false,489442472⟩⟩, ⟨⟨true,51064920⟩,⟨true,50898559⟩⟩,
        ⟨⟨false,5396264⟩,⟨false,5417388⟩⟩, ⟨⟨true,582069⟩,⟨true,579033⟩⟩,
        ⟨⟨false,62605⟩,⟨false,63422⟩⟩, ⟨⟨true,7172⟩,⟨true,6612⟩⟩,
        ⟨⟨false,552⟩,⟨false,1090⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6389380857559⟩,⟨false,6390988980746⟩⟩,
        ⟨⟨true,514194881164⟩,⟨true,513675134473⟩⟩,
        ⟨⟨false,48737984919⟩,⟨false,48814258535⟩⟩, ⟨⟨true,4814745959⟩,⟨true,4804513528⟩⟩,
        ⟨⟨false,490836145⟩,⟨false,492156108⟩⟩, ⟨⟨true,51356395⟩,⟨true,51189359⟩⟩,
        ⟨⟨false,5427796⟩,⟨false,5449014⟩⟩, ⟨⟨true,585528⟩,⟨true,582483⟩⟩,
        ⟨⟨false,62982⟩,⟨false,63804⟩⟩, ⟨⟨true,7215⟩,⟨true,6655⟩⟩,
        ⟨⟨false,560⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6424303294335⟩,⟨false,6425918122856⟩⟩, [
        ⟨⟨false,6399920333264⟩,⟨false,6401554839607⟩⟩,
        ⟨⟨true,510005928312⟩,⟨true,509483669401⟩⟩,
        ⟨⟨false,48585584700⟩,⟨false,48661948290⟩⟩, ⟨⟨true,4784344277⟩,⟨true,4774124372⟩⟩,
        ⟨⟨false,488380224⟩,⟨false,489696637⟩⟩, ⟨⟨true,51051577⟩,⟨true,50885098⟩⟩,
        ⟨⟨false,5396949⟩,⟨false,5418129⟩⟩, ⟨⟨true,582054⟩,⟨true,578970⟩⟩,
        ⟨⟨false,62589⟩,⟨false,63454⟩⟩, ⟨⟨true,7188⟩,⟨true,6580⟩⟩,
        ⟨⟨false,536⟩,⟨false,1122⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6424303294335⟩,⟨false,6425918122856⟩⟩,
        ⟨⟨true,512401783880⟩,⟨true,511879812176⟩⟩,
        ⟨⟨false,48830718266⟩,⟨false,48907207296⟩⟩, ⟨⟨true,4809915469⟩,⟨true,4799666871⟩⟩,
        ⟨⟨false,491089522⟩,⟨false,492410634⟩⟩, ⟨⟨true,51343037⟩,⟨true,51175879⟩⟩,
        ⟨⟨false,5428483⟩,⟨false,5449756⟩⟩, ⟨⟨true,585513⟩,⟨true,582420⟩⟩,
        ⟨⟨false,62966⟩,⟨false,63836⟩⟩, ⟨⟨true,7231⟩,⟨true,6623⟩⟩,
        ⟨⟨false,544⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6447437787375⟩,⟨false,6449058057379⟩⟩, [
        ⟨⟨false,6423003238089⟩,⟨false,6424643263236⟩⟩,
        ⟨⟨true,508468168229⟩,⟨true,507944337542⟩⟩,
        ⟨⟨false,48688470511⟩,⟨false,48765026850⟩⟩, ⟨⟨true,4777430632⟩,⟨true,4767192126⟩⟩,
        ⟨⟨false,488846785⟩,⟨false,490164859⟩⟩, ⟨⟨true,51019978⟩,⟨true,50853318⟩⟩,
        ⟨⟨false,5399075⟩,⟨false,5420317⟩⟩, ⟨⟨true,581932⟩,⟨true,578799⟩⟩,
        ⟨⟨false,62575⟩,⟨false,63488⟩⟩, ⟨⟨true,7204⟩,⟨true,6548⟩⟩,
        ⟨⟨false,520⟩,⟨false,1154⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6447437787375⟩,⟨false,6449058057379⟩⟩,
        ⟨⟨true,510860557307⟩,⟨true,510337015942⟩⟩,
        ⟨⟨false,48933838023⟩,⟨false,49010519838⟩⟩, ⟨⟨true,4802985968⟩,⟨true,4792718756⟩⟩,
        ⟨⟨false,491557161⟩,⟨false,492879937⟩⟩, ⟨⟨true,51311367⟩,⟨true,51144026⟩⟩,
        ⟨⟨false,5430616⟩,⟨false,5451947⟩⟩, ⟨⟨true,585391⟩,⟨true,582249⟩⟩,
        ⟨⟨false,62952⟩,⟨false,63870⟩⟩, ⟨⟨true,7247⟩,⟨true,6591⟩⟩,
        ⟨⟨false,528⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6462636004108⟩,⟨false,6464260510284⟩⟩, [
        ⟨⟨false,6438150279984⟩,⟨false,6439794599728⟩⟩,
        ⟨⟨true,507226747229⟩,⟨true,506701791119⟩⟩,
        ⟨⟨false,48790505935⟩,⟨false,48867225388⟩⟩, ⟨⟨true,4769019768⟩,⟨true,4758762110⟩⟩,
        ⟨⟨false,489542092⟩,⟨false,490862232⟩⟩, ⟨⟨true,50962355⟩,⟨true,50795442⟩⟩,
        ⟨⟨false,5403844⟩,⟨false,5425154⟩⟩, ⟨⟨true,581557⟩,⟨true,578374⟩⟩,
        ⟨⟨false,62585⟩,⟨false,63546⟩⟩, ⟨⟨true,7220⟩,⟨true,6516⟩⟩,
        ⟨⟨false,504⟩,⟨false,1186⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6462636004108⟩,⟨false,6464260510284⟩⟩,
        ⟨⟨true,509614917866⟩,⟨true,509090253074⟩⟩,
        ⟨⟨false,49036222174⟩,⟨false,49113067186⟩⟩, ⟨⟨true,4794546192⟩,⟨true,4784259802⟩⟩,
        ⟨⟨false,492254874⟩,⟨false,493579716⟩⟩, ⟨⟨true,51253545⟩,⟨true,51085951⟩⟩,
        ⟨⟨false,5435402⟩,⟨false,5456803⟩⟩, ⟨⟨true,585014⟩,⟨true,581823⟩⟩,
        ⟨⟨false,62962⟩,⟨false,63928⟩⟩, ⟨⟨true,7263⟩,⟨true,6559⟩⟩,
        ⟨⟨false,512⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6472537538001⟩,⟨false,6474165238000⟩⟩, [
        ⟨⟨false,6448004846392⟩,⟨false,6449652401342⟩⟩,
        ⟨⟨true,506267306390⟩,⟨true,505741531899⟩⟩,
        ⟨⟨false,48884108257⟩,⟨false,48960960750⟩⟩, ⟨⟨true,4759869158⟩,⟨true,4749593170⟩⟩,
        ⟨⟨false,490438509⟩,⟨false,491760965⟩⟩, ⟨⟨true,50874381⟩,⟨true,50707149⟩⟩,
        ⟨⟨false,5412477⟩,⟨false,5433866⟩⟩, ⟨⟨true,580728⟩,⟨true,577494⟩⟩,
        ⟨⟨false,62646⟩,⟨false,63655⟩⟩, ⟨⟨true,7236⟩,⟨true,6484⟩⟩,
        ⟨⟨false,488⟩,⟨false,1218⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6472537538001⟩,⟨false,6474165238000⟩⟩,
        ⟨⟨true,508650885361⟩,⟨true,508125403681⟩⟩,
        ⟨⟨false,49130274300⟩,⟨false,49207252490⟩⟩, ⟨⟨true,4785351428⟩,⟨true,4775046670⟩⟩,
        ⟨⟨false,493155636⟩,⟨false,494482799⟩⟩, ⟨⟨true,51165143⟩,⟨true,50997227⟩⟩,
        ⟨⟨false,5444076⟩,⟨false,5465557⟩⟩, ⟨⟨true,584181⟩,⟨true,580940⟩⟩,
        ⟨⟨false,63023⟩,⟨false,64037⟩⟩, ⟨⟨true,7279⟩,⟨true,6527⟩⟩,
        ⟨⟨false,496⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6478934731992⟩,⟨false,6480564777859⟩⟩, [
        ⟨⟨false,6454361350120⟩,⟨false,6456011278521⟩⟩,
        ⟨⟨true,505550134850⟩,⟨true,505023767572⟩⟩,
        ⟨⟨false,48965147677⟩,⟨false,49042105727⟩⟩, ⟨⟨true,4750697732⟩,⟨true,4740405128⟩⟩,
        ⟨⟨false,491478065⟩,⟨false,492802953⟩⟩, ⟨⟨true,50756385⟩,⟨true,50588781⟩⟩,
        ⟨⟨false,5425871⟩,⟨false,5447352⟩⟩, ⟨⟨true,579225⟩,⟨true,575937⟩⟩,
        ⟨⟨false,62795⟩,⟨false,63853⟩⟩, ⟨⟨true,7240⟩,⟨true,6440⟩⟩,
        ⟨⟨false,472⟩,⟨false,1250⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6478934731992⟩,⟨false,6480564777859⟩⟩,
        ⟨⟨true,507929108686⟩,⟨true,507403035149⟩⟩,
        ⟨⟨false,49211835705⟩,⟨false,49288919623⟩⟩, ⟨⟨true,4776120745⟩,⟨true,4765799320⟩⟩,
        ⟨⟨false,494201928⟩,⟨false,495531535⟩⟩, ⟨⟨true,51046378⟩,⟨true,50878089⟩⟩,
        ⟨⟨false,5457558⟩,⟨false,5479131⟩⟩, ⟨⟨true,582665⟩,⟨true,579372⟩⟩,
        ⟨⟨false,63173⟩,⟨false,64239⟩⟩, ⟨⟨true,7283⟩,⟨true,6483⟩⟩,
        ⟨⟨false,480⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4936872747601⟩,⟨false,4942816659861⟩⟩, [
        ⟨⟨false,4908497175668⟩,⟨false,4914446454802⟩⟩,
        ⟨⟨true,527329290487⟩,⟨true,526279875524⟩⟩,
        ⟨⟨false,56502944794⟩,⟨false,56660397382⟩⟩, ⟨⟨true,6096239565⟩,⟨true,6074432529⟩⟩,
        ⟨⟨false,653904014⟩,⟨false,656783940⟩⟩, ⟨⟨true,70852271⟩,⟨true,70483656⟩⟩,
        ⟨⟨false,7607113⟩,⟨false,7653296⟩⟩, ⟨⟨true,827761⟩,⟨true,822040⟩⟩,
        ⟨⟨false,88924⟩,⟨false,89658⟩⟩, ⟨⟨true,9741⟩,⟨true,9614⟩⟩,
        ⟨⟨false,1020⟩,⟨false,1080⟩⟩, ⟨⟨true,141⟩,⟨true,89⟩⟩], [
        ⟨⟨false,4936872747601⟩,⟨false,4942816659861⟩⟩,
        ⟨⟨true,530381739146⟩,⟨true,529330455756⟩⟩,
        ⟨⟨false,56831337853⟩,⟨false,56989258293⟩⟩, ⟨⟨true,6131716552⟩,⟨true,6109829964⟩⟩,
        ⟨⟨false,657724403⟩,⟨false,660616101⟩⟩, ⟨⟨true,71266745⟩,⟨true,70896507⟩⟩,
        ⟨⟨false,7651785⟩,⟨false,7698178⟩⟩, ⟨⟨true,832626⟩,⟨true,826879⟩⟩,
        ⟨⟨false,89453⟩,⟨false,90183⟩⟩, ⟨⟨true,9800⟩,⟨true,9672⟩⟩,
        ⟨⟨false,1024⟩,⟨false,1089⟩⟩, ⟨⟨true,142⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8086375485039⟩,⟨false,8095642342875⟩⟩, [
        ⟨⟨false,8044240867373⟩,⟨false,8053519242051⟩⟩,
        ⟨⟨true,820817661222⟩,⟨true,819207779568⟩⟩,
        ⟨⟨false,83916254063⟩,⟨false,84149881927⟩⟩, ⟨⟨true,8675641358⟩,⟨true,8644432842⟩⟩,
        ⟨⟨false,895263754⟩,⟨false,899242290⟩⟩, ⟨⟨true,93682431⟩,⟨true,93189816⟩⟩,
        ⟨⟨false,9746820⟩,⟨false,9806689⟩⟩, ⟨⟨true,1031228⟩,⟨true,1023993⟩⟩,
        ⟨⟨false,108001⟩,⟨false,108930⟩⟩, ⟨⟨true,11589⟩,⟨true,11399⟩⟩,
        ⟨⟨false,1165⟩,⟨false,1278⟩⟩, ⟨⟨true,183⟩,⟨true,80⟩⟩], [
        ⟨⟨false,8086375485039⟩,⟨false,8095642342875⟩⟩,
        ⟨⟨true,825160586686⟩,⟨true,823548280793⟩⟩,
        ⟨⟨false,84365790011⟩,⟨false,84600045926⟩⟩, ⟨⟨true,8722540468⟩,⟨true,8691227006⟩⟩,
        ⟨⟨false,900158122⟩,⟨false,904151817⟩⟩, ⟨⟨true,94198693⟩,⟨true,93704047⟩⟩,
        ⟨⟨false,9801071⟩,⟨false,9861205⟩⟩, ⟨⟨true,1037008⟩,⟨true,1029741⟩⟩,
        ⟨⟨false,108618⟩,⟨false,109540⟩⟩, ⟨⟨true,11657⟩,⟨true,11465⟩⟩,
        ⟨⟨false,1170⟩,⟨false,1289⟩⟩, ⟨⟨true,184⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10079207711368⟩,⟨false,10090280519373⟩⟩, [
        ⟨⟨false,10030752918201⟩,⟨false,10041841956989⟩⟩,
        ⟨⟨true,979107221535⟩,⟨true,977203541281⟩⟩,
        ⟨⟨false,96513859318⟩,⟨false,96783089027⟩⟩, ⟨⟨true,9686414955⟩,⟨true,9651368639⟩⟩,
        ⟨⟨false,975943932⟩,⟨false,980311016⟩⟩, ⟨⟨true,100200071⟩,⟨true,99669593⟩⟩,
        ⟨⟨false,10268428⟩,⟨false,10331924⟩⟩, ⟨⟨true,1073664⟩,⟨true,1066063⟩⟩,
        ⟨⟨false,111382⟩,⟨false,112387⟩⟩, ⟨⟨true,11893⟩,⟨true,11651⟩⟩,
        ⟨⟨false,1162⟩,⟨false,1324⟩⟩, ⟨⟨true,215⟩,⟨true,64⟩⟩], [
        ⟨⟨false,10079207711368⟩,⟨false,10090280519373⟩⟩,
        ⟨⟨true,983955447085⟩,⟨true,982049221994⟩⟩,
        ⟨⟨false,97003872768⟩,⟨false,97273780785⟩⟩, ⟨⟨true,9736572378⟩,⟨true,9701413754⟩⟩,
        ⟨⟨false,981100006⟩,⟨false,985483114⟩⟩, ⟨⟨true,100737543⟩,⟨true,100204935⟩⟩,
        ⟨⟨false,10324390⟩,⟨false,10388157⟩⟩, ⟨⟨true,1079584⟩,⟨true,1071948⟩⟩,
        ⟨⟨false,112009⟩,⟨false,113009⟩⟩, ⟨⟨true,11961⟩,⟨true,11717⟩⟩,
        ⟨⟨false,1167⟩,⟨false,1335⟩⟩, ⟨⟨true,216⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11329864585547⟩,⟨false,11341884693678⟩⟩, [
        ⟨⟨false,11278708269420⟩,⟨false,11290747626852⟩⟩,
        ⟨⟨true,1061091851658⟩,⟨true,1059036549643⟩⟩,
        ⟨⟨false,101899974378⟩,⟨false,102185202727⟩⟩,
        ⟨⟨true,10043678889⟩,⟨true,10007168642⟩⟩, ⟨⟨false,999531272⟩,⟨false,1004023058⟩⟩,
        ⟨⟨true,101779358⟩,⟨true,101238676⟩⟩, ⟨⟨false,10373141⟩,⟨false,10437477⟩⟩,
        ⟨⟨true,1080760⟩,⟨true,1073056⟩⟩, ⟨⟨false,111831⟩,⟨false,112887⟩⟩,
        ⟨⟨true,11950⟩,⟨true,11658⟩⟩, ⟨⟨false,1146⟩,⟨false,1356⟩⟩, ⟨⟨true,247⟩,⟨true,48⟩⟩], [
        ⟨⟨false,11329864585547⟩,⟨false,11341884693678⟩⟩,
        ⟨⟨true,1066118542301⟩,⟨true,1064060690449⟩⟩,
        ⟨⟨false,102401818700⟩,⟨false,102687739540⟩⟩,
        ⟨⟨true,10094625223⟩,⟨true,10058000788⟩⟩, ⟨⟨false,1004739880⟩,⟨false,1009247874⟩⟩,
        ⟨⟨true,102320369⟩,⟨true,101777533⟩⟩, ⟨⟨false,10429340⟩,⟨false,10493946⟩⟩,
        ⟨⟨true,1086695⟩,⟨true,1078958⟩⟩, ⟨⟨false,112458⟩,⟨false,113511⟩⟩,
        ⟨⟨true,12018⟩,⟨true,11724⟩⟩, ⟨⟨false,1151⟩,⟨false,1367⟩⟩, ⟨⟨true,248⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12108338921942⟩,⟨false,12120832908787⟩⟩, [
        ⟨⟨false,12056140699737⟩,⟨false,12068655609511⟩⟩,
        ⟨⟨true,1101233487361⟩,⟨true,1099101036459⟩⟩,
        ⟨⟨false,103977282345⟩,⟨false,104269323129⟩⟩,
        ⟨⟨true,10152529037⟩,⟨true,10115512400⟩⟩, ⟨⟨false,1005214186⟩,⟨false,1009740717⟩⟩,
        ⟨⟨true,102081353⟩,⟨true,101538368⟩⟩, ⟨⟨false,10389011⟩,⟨false,10453529⟩⟩,
        ⟨⟨true,1081639⟩,⟨true,1073881⟩⟩, ⟨⟨false,111851⟩,⟨false,112957⟩⟩,
        ⟨⟨true,11982⟩,⟨true,11642⟩⟩, ⟨⟨false,1130⟩,⟨false,1388⟩⟩, ⟨⟨true,279⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12108338921942⟩,⟨false,12120832908787⟩⟩,
        ⟨⟨true,1106314508415⟩,⟨true,1104179518823⟩⟩,
        ⟨⟨false,104481977035⟩,⟨false,104774713832⟩⟩,
        ⟨⟨true,10203626100⟩,⟨true,10166494874⟩⟩, ⟨⟨false,1010430762⟩,⟨false,1014973537⟩⟩,
        ⟨⟨true,102622792⟩,⟨true,102077650⟩⟩, ⟨⟨false,10445232⟩,⟨false,10510018⟩⟩,
        ⟨⟨true,1087575⟩,⟨true,1079784⟩⟩, ⟨⟨false,112478⟩,⟨false,113581⟩⟩,
        ⟨⟨true,12050⟩,⟨true,11708⟩⟩, ⟨⟨false,1135⟩,⟨false,1399⟩⟩, ⟨⟨true,280⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12588944838566⟩,⟨false,12601659942116⟩⟩, [
        ⟨⟨false,12536405298560⟩,⟨false,12549142122153⟩⟩,
        ⟨⟨true,1119242323695⟩,⟨true,1117070916822⟩⟩,
        ⟨⟨false,104657528281⟩,⟨false,104952249483⟩⟩,
        ⟨⟨true,10178715720⟩,⟨true,10141548568⟩⟩, ⟨⟨false,1006221039⟩,⟨false,1010755342⟩⟩,
        ⟨⟨true,102121061⟩,⟨true,101577665⟩⟩, ⟨⟨false,10390538⟩,⟨false,10455119⟩⟩,
        ⟨⟨true,1081726⟩,⟨true,1073919⟩⟩, ⟨⟨false,111835⟩,⟨false,112989⟩⟩,
        ⟨⟨true,12014⟩,⟨true,11626⟩⟩, ⟨⟨false,1114⟩,⟨false,1420⟩⟩, ⟨⟨true,311⟩,⟨true,16⟩⟩], [
        ⟨⟨false,12588944838566⟩,⟨false,12601659942116⟩⟩,
        ⟨⟨true,1124336402308⟩,⟨true,1122162462850⟩⟩,
        ⟨⟨false,105162728169⟩,⟨false,105458146113⟩⟩,
        ⟨⟨true,10229832579⟩,⟨true,10192550766⟩⟩, ⟨⟨false,1011438392⟩,⟨false,1015988945⟩⟩,
        ⟨⟨true,102662532⟩,⟨true,102116977⟩⟩, ⟨⟨false,10446760⟩,⟨false,10511609⟩⟩,
        ⟨⟨true,1087662⟩,⟨true,1079822⟩⟩, ⟨⟨false,112462⟩,⟨false,113613⟩⟩,
        ⟨⟨true,12082⟩,⟨true,11692⟩⟩, ⟨⟨false,1119⟩,⟨false,1431⟩⟩, ⟨⟨true,312⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12883232878684⟩,⟨false,12896039652009⟩⟩, [
        ⟨⟨false,12830611190477⟩,⟨false,12843439986454⟩⟩,
        ⟨⟨true,1126093763871⟩,⟨true,1123902598467⟩⟩,
        ⟨⟨false,104821039662⟩,⟨false,105116675029⟩⟩,
        ⟨⟨true,10182769278⟩,⟨true,10145568289⟩⟩, ⟨⟨false,1006322153⟩,⟨false,1010857640⟩⟩,
        ⟨⟨true,102123715⟩,⟨true,101580240⟩⟩, ⟨⟨false,10390581⟩,⟨false,10455211⟩⟩,
        ⟨⟨true,1081758⟩,⟨true,1073903⟩⟩, ⟨⟨false,111819⟩,⟨false,113021⟩⟩,
        ⟨⟨true,12046⟩,⟨true,11610⟩⟩, ⟨⟨false,1098⟩,⟨false,1452⟩⟩, ⟨⟨true,343⟩,⟨true,0⟩⟩], [
        ⟨⟨false,12883232878684⟩,⟨false,12896039652009⟩⟩,
        ⟨⟨true,1131189860390⟩,⟨true,1128996163858⟩⟩,
        ⟨⟨false,105326290349⟩,⟨false,105622622578⟩⟩,
        ⟨⟨true,10233887449⟩,⟨true,10196571793⟩⟩, ⟨⟨false,1011539541⟩,⟨false,1016091274⟩⟩,
        ⟨⟨true,102665186⟩,⟨true,102119553⟩⟩, ⟨⟨false,10446803⟩,⟨false,10511701⟩⟩,
        ⟨⟨true,1087694⟩,⟨true,1079806⟩⟩, ⟨⟨false,112446⟩,⟨false,113645⟩⟩,
        ⟨⟨true,12114⟩,⟨true,11676⟩⟩, ⟨⟨false,1103⟩,⟨false,1463⟩⟩, ⟨⟨true,344⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13061961785113⟩,⟨false,13074797687790⟩⟩, [
        ⟨⟨false,13009331363630⟩,⟨false,13022189351452⟩⟩,
        ⟨⟨true,1127703048662⟩,⟨true,1125501624934⟩⟩,
        ⟨⟨false,104838338575⟩,⟨false,105134182985⟩⟩,
        ⟨⟨true,10182979124⟩,⟨true,10145774393⟩⟩, ⟨⟨false,1006324732⟩,⟨false,1010860316⟩⟩,
        ⟨⟨true,102123777⟩,⟨true,101580252⟩⟩, ⟨⟨false,10390565⟩,⟨false,10455243⟩⟩,
        ⟨⟨true,1081790⟩,⟨true,1073887⟩⟩, ⟨⟨false,111803⟩,⟨false,113053⟩⟩,
        ⟨⟨true,12078⟩,⟨true,11594⟩⟩, ⟨⟨false,1082⟩,⟨false,1484⟩⟩, ⟨⟨true,375⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13061961785113⟩,⟨false,13074797687790⟩⟩,
        ⟨⟨true,1132799249168⟩,⟨true,1130595294316⟩⟩,
        ⟨⟨false,105343590568⟩,⟨false,105640131854⟩⟩,
        ⟨⟨true,10234097311⟩,⟨true,10196777915⟩⟩, ⟨⟨false,1011542120⟩,⟨false,1016093950⟩⟩,
        ⟨⟨true,102665248⟩,⟨true,102119565⟩⟩, ⟨⟨false,10446787⟩,⟨false,10511733⟩⟩,
        ⟨⟨true,1087726⟩,⟨true,1079790⟩⟩, ⟨⟨false,112430⟩,⟨false,113677⟩⟩,
        ⟨⟨true,12146⟩,⟨true,11660⟩⟩, ⟨⟨false,1087⟩,⟨false,1495⟩⟩, ⟨⟨true,376⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13169614615311⟩,⟨false,13182467062895⟩⟩, [
        ⟨⟨false,13116981709157⟩,⟨false,13129856267912⟩⟩,
        ⟨⟨true,1127127058754⟩,⟨true,1124919645011⟩⟩,
        ⟨⟨false,104843245881⟩,⟨false,105139162108⟩⟩,
        ⟨⟨true,10182932015⟩,⟨true,10145726266⟩⟩, ⟨⟨false,1006325200⟩,⟨false,1010860841⟩⟩,
        ⟨⟨true,102123792⟩,⟨true,101580219⟩⟩, ⟨⟨false,10390549⟩,⟨false,10455275⟩⟩,
        ⟨⟨true,1081807⟩,⟨true,1073856⟩⟩, ⟨⟨false,111787⟩,⟨false,113085⟩⟩,
        ⟨⟨true,12095⟩,⟨true,11563⟩⟩, ⟨⟨false,1066⟩,⟨false,1516⟩⟩, ⟨⟨true,392⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13169614615311⟩,⟨false,13182467062895⟩⟩,
        ⟨⟨true,1132223235341⟩,⟨true,1130013290694⟩⟩,
        ⟨⟨false,105348498123⟩,⟨false,105645111223⟩⟩,
        ⟨⟨true,10234050198⟩,⟨true,10196729784⟩⟩, ⟨⟨false,1011542588⟩,⟨false,1016094475⟩⟩,
        ⟨⟨true,102665263⟩,⟨true,102119532⟩⟩, ⟨⟨false,10446771⟩,⟨false,10511765⟩⟩,
        ⟨⟨true,1087743⟩,⟨true,1079759⟩⟩, ⟨⟨false,112414⟩,⟨false,113709⟩⟩,
        ⟨⟨true,12163⟩,⟨true,11629⟩⟩, ⟨⟨false,1071⟩,⟨false,1527⟩⟩, ⟨⟨true,393⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13233921643031⟩,⟨false,13246794146604⟩⟩, [
        ⟨⟨false,13181275534422⟩,⟨false,13194170217065⟩⟩,
        ⟨⟨true,1125855346408⟩,⟨true,1123643900776⟩⟩,
        ⟨⟨false,104869505247⟩,⟨false,105165570500⟩⟩,
        ⟨⟨true,10182368209⟩,⟨true,10145157693⟩⟩, ⟨⟨false,1006337710⟩,⟨false,1010873529⟩⟩,
        ⟨⟨true,102123529⟩,⟨true,101579905⟩⟩, ⟨⟨false,10390535⟩,⟨false,10455309⟩⟩,
        ⟨⟨true,1081823⟩,⟨true,1073824⟩⟩, ⟨⟨false,111771⟩,⟨false,113117⟩⟩,
        ⟨⟨true,12111⟩,⟨true,11531⟩⟩, ⟨⟨false,1050⟩,⟨false,1548⟩⟩, ⟨⟨true,408⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13233921643031⟩,⟨false,13246794146604⟩⟩,
        ⟨⟨true,1130951239486⟩,⟨true,1128737263711⟩⟩,
        ⟨⟨false,105374763791⟩,⟨false,105671525914⟩⟩,
        ⟨⟨true,10233486247⟩,⟨true,10196161065⟩⟩, ⟨⟨false,1011555102⟩,⟨false,1016107165⟩⟩,
        ⟨⟨true,102664999⟩,⟨true,102119218⟩⟩, ⟨⟨false,10446757⟩,⟨false,10511799⟩⟩,
        ⟨⟨true,1087759⟩,⟨true,1079727⟩⟩, ⟨⟨false,112398⟩,⟨false,113741⟩⟩,
        ⟨⟨true,12179⟩,⟨true,11597⟩⟩, ⟨⟨false,1055⟩,⟨false,1559⟩⟩, ⟨⟨true,409⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13272022010462⟩,⟨false,13284912591561⟩⟩, [
        ⟨⟨false,13219353106319⟩,⟨false,13232265936575⟩⟩,
        ⟨⟨true,1124549842002⟩,⟨true,1122335565564⟩⟩,
        ⟨⟨false,104914923646⟩,⟨false,105211165334⟩⟩,
        ⟨⟨true,10180765255⟩,⟨true,10143545906⟩⟩, ⟨⟨false,1006395045⟩,⟨false,1010931317⟩⟩,
        ⟨⟨true,102121474⟩,⟨true,101577783⟩⟩, ⟨⟨false,10390588⟩,⟨false,10455411⟩⟩,
        ⟨⟨true,1081839⟩,⟨true,1073792⟩⟩, ⟨⟨false,111755⟩,⟨false,113149⟩⟩,
        ⟨⟨true,12127⟩,⟨true,11499⟩⟩, ⟨⟨false,1034⟩,⟨false,1580⟩⟩, ⟨⟨true,424⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13272022010462⟩,⟨false,13284912591561⟩⟩,
        ⟨⟨true,1129644930616⟩,⟨true,1127428125077⟩⟩,
        ⟨⟨false,105420210979⟩,⟨false,105717149542⟩⟩,
        ⟨⟨true,10231882251⟩,⟨true,10194548233⟩⟩, ⟨⟨false,1011612477⟩,⟨false,1016164993⟩⟩,
        ⟨⟨true,102662942⟩,⟨true,102117096⟩⟩, ⟨⟨false,10446810⟩,⟨false,10511901⟩⟩,
        ⟨⟨true,1087775⟩,⟨true,1079695⟩⟩, ⟨⟨false,112382⟩,⟨false,113773⟩⟩,
        ⟨⟨true,12195⟩,⟨true,11565⟩⟩, ⟨⟨false,1039⟩,⟨false,1591⟩⟩, ⟨⟨true,425⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13294411161802⟩,⟨false,13307316104809⟩⟩, [
        ⟨⟨false,13241715276010⟩,⟨false,13254642523608⟩⟩,
        ⟨⟨true,1123457067669⟩,⟨true,1121240761276⟩⟩,
        ⟨⟨false,104968712523⟩,⟨false,105265125451⟩⟩,
        ⟨⟨true,10178098288⟩,⟨true,10140867057⟩⟩, ⟨⟨false,1006528211⟩,⟨false,1011065281⟩⟩,
        ⟨⟨true,102114801⟩,⟨true,101571014⟩⟩, ⟨⟨false,10390904⟩,⟨false,10455775⟩⟩,
        ⟨⟨true,1081847⟩,⟨true,1073752⟩⟩, ⟨⟨false,111739⟩,⟨false,113181⟩⟩,
        ⟨⟨true,12143⟩,⟨true,11467⟩⟩, ⟨⟨false,1018⟩,⟨false,1612⟩⟩, ⟨⟨true,440⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13294411161802⟩,⟨false,13307316104809⟩⟩,
        ⟨⟨true,1128550818541⟩,⟨true,1126331983947⟩⟩,
        ⟨⟨false,105474066663⟩,⟨false,105771176502⟩⟩,
        ⟨⟨true,10229211924⟩,⟨true,10191866017⟩⟩, ⟨⟨false,1011745812⟩,⟨false,1016299125⟩⟩,
        ⟨⟨true,102656258⟩,⟨true,102110321⟩⟩, ⟨⟨false,10447126⟩,⟨false,10512266⟩⟩,
        ⟨⟨true,1087783⟩,⟨true,1079655⟩⟩, ⟨⟨false,112366⟩,⟨false,113805⟩⟩,
        ⟨⟨true,12211⟩,⟨true,11533⟩⟩, ⟨⟨false,1023⟩,⟨false,1623⟩⟩, ⟨⟨true,441⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13307460360374⟩,⟨false,13320375910676⟩⟩, [
        ⟨⟨false,13254738002353⟩,⟨false,13267675894381⟩⟩,
        ⟨⟨true,1122629819030⟩,⟨true,1120412030925⟩⟩,
        ⟨⟨false,105021489693⟩,⟨false,105318053832⟩⟩,
        ⟨⟨true,10174716443⟩,⟨true,10137471905⟩⟩, ⟨⟨false,1006745843⟩,⟨false,1011284027⟩⟩,
        ⟨⟨true,102100759⟩,⟨true,101556839⟩⟩, ⟨⟨false,10391792⟩,⟨false,10456719⟩⟩,
        ⟨⟨true,1081811⟩,⟨true,1073667⟩⟩, ⟨⟨false,111723⟩,⟨false,113213⟩⟩,
        ⟨⟨true,12159⟩,⟨true,11435⟩⟩, ⟨⟨false,1002⟩,⟨false,1644⟩⟩, ⟨⟨true,456⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13307460360374⟩,⟨false,13320375910676⟩⟩,
        ⟨⟨true,1127721873579⟩,⟨true,1125501557898⟩⟩,
        ⟨⟨false,105526953001⟩,⟨false,105824214132⟩⟩,
        ⟨⟨true,10225823022⟩,⟨true,10188463795⟩⟩, ⟨⟨false,1011963900⟩,⟨false,1016518331⟩⟩,
        ⟨⟨true,102642183⟩,⟨true,102096116⟩⟩, ⟨⟨false,10448018⟩,⟨false,10513213⟩⟩,
        ⟨⟨true,1087747⟩,⟨true,1079570⟩⟩, ⟨⟨false,112350⟩,⟨false,113837⟩⟩,
        ⟨⟨true,12227⟩,⟨true,11501⟩⟩, ⟨⟨false,1007⟩,⟨false,1655⟩⟩, ⟨⟨true,457⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13315003771646⟩,⟨false,13327926779976⟩⟩, [
        ⟨⟨false,13262258243315⟩,⟨false,13275203614662⟩⟩,
        ⟨⟨true,1122041331088⟩,⟨true,1119822463614⟩⟩,
        ⟨⟨false,105067674134⟩,⟨false,105364364175⟩⟩,
        ⟨⟨true,10171081391⟩,⟨true,10133823551⟩⟩, ⟨⟨false,1007032771⟩,⟨false,1011572294⟩⟩,
        ⟨⟨true,102078066⟩,⟨true,101533976⟩⟩, ⟨⟨false,10393573⟩,⟨false,10458557⟩⟩,
        ⟨⟨true,1081691⟩,⟨true,1073498⟩⟩, ⟨⟨false,111709⟩,⟨false,113247⟩⟩,
        ⟨⟨true,12175⟩,⟨true,11403⟩⟩, ⟨⟨false,986⟩,⟨false,1676⟩⟩, ⟨⟨true,472⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13315003771646⟩,⟨false,13327926779976⟩⟩,
        ⟨⟨true,1127131561903⟩,⟨true,1124910166923⟩⟩,
        ⟨⟨false,105573281401⟩,⟨false,105870668569⟩⟩,
        ⟨⟨true,10222176575⟩,⟨true,10184804021⟩⟩, ⟨⟨false,1012251733⟩,⟨false,1016807505⟩⟩,
        ⟨⟨true,102619418⟩,⟨true,102073178⟩⟩, ⟨⟨false,10449803⟩,⟨false,10515058⟩⟩,
        ⟨⟨true,1087627⟩,⟨true,1079401⟩⟩, ⟨⟨false,112336⟩,⟨false,113871⟩⟩,
        ⟨⟨true,12243⟩,⟨true,11469⟩⟩, ⟨⟨false,991⟩,⟨false,1687⟩⟩, ⟨⟨true,473⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13319328805096⟩,⟨false,13332256868975⟩⟩, [
        ⟨⟨false,13266564521198⟩,⟨false,13279514958055⟩⟩,
        ⟨⟨true,1121640596980⟩,⟨true,1119420957370⟩⟩,
        ⟨⟨false,105105042907⟩,⟨false,105401833735⟩⟩,
        ⟨⟨true,10167589572⟩,⟨true,10130319390⟩⟩, ⟨⟨false,1007359724⟩,⟨false,1011900699⟩⟩,
        ⟨⟨true,102047409⟩,⟨true,101503112⟩⟩, ⟨⟨false,10396433⟩,⟨false,10461482⟩⟩,
        ⟨⟨true,1081444⟩,⟨true,1073201⟩⟩, ⟨⟨false,111711⟩,⟨false,113298⟩⟩,
        ⟨⟨true,12191⟩,⟨true,11371⟩⟩, ⟨⟨false,970⟩,⟨false,1708⟩⟩, ⟨⟨true,488⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13319328805096⟩,⟨false,13332256868975⟩⟩,
        ⟨⟨true,1126729075169⟩,⟨true,1124506907618⟩⟩,
        ⟨⟨false,105610814287⟩,⟨false,105908302418⟩⟩,
        ⟨⟨true,10218669355⟩,⟨true,10181284431⟩⟩, ⟨⟨false,1012580136⟩,⟨false,1017137362⟩⟩,
        ⟨⟨true,102588624⟩,⟨true,102042178⟩⟩, ⟨⟨false,10452676⟩,⟨false,10517997⟩⟩,
        ⟨⟨true,1087379⟩,⟨true,1079102⟩⟩, ⟨⟨false,112339⟩,⟨false,113922⟩⟩,
        ⟨⟨true,12259⟩,⟨true,11437⟩⟩, ⟨⟨false,975⟩,⟨false,1719⟩⟩, ⟨⟨true,489⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13321788316783⟩,⟨false,13334719709719⟩⟩, [
        ⟨⟨false,13269009704408⟩,⟨false,13281963473131⟩⟩,
        ⟨⟨true,1121376674791⟩,⟨true,1119156494297⟩⟩,
        ⟨⟨false,105133573771⟩,⟨false,105430443045⟩⟩,
        ⟨⟨true,10164500533⟩,⟨true,10127219550⟩⟩, ⟨⟨false,1007694684⟩,⟨false,1012237112⟩⟩,
        ⟨⟨true,102011049⟩,⟨true,101466526⟩⟩, ⟨⟨false,10400365⟩,⟨false,10465488⟩⟩,
        ⟨⟨true,1081038⟩,⟨true,1072742⟩⟩, ⟨⟨false,111734⟩,⟨false,113369⟩⟩,
        ⟨⟨true,12207⟩,⟨true,11339⟩⟩, ⟨⟨false,954⟩,⟨false,1740⟩⟩, ⟨⟨true,504⟩,⟨false,271⟩⟩], [
        ⟨⟨false,13321788316783⟩,⟨false,13334719709719⟩⟩,
        ⟨⟨true,1126463601594⟩,⟨true,1124240892358⟩⟩,
        ⟨⟨false,105639513386⟩,⟨false,105937080174⟩⟩,
        ⟨⟨true,10215562041⟩,⟨true,10178166286⟩⟩, ⟨⟨false,1012917082⟩,⟨false,1017475766⟩⟩,
        ⟨⟨true,102552049⟩,⟨true,102005375⟩⟩, ⟨⟨false,10456634⟩,⟨false,10522024⟩⟩,
        ⟨⟨true,1086968⟩,⟨true,1078643⟩⟩, ⟨⟨false,112362⟩,⟨false,113994⟩⟩,
        ⟨⟨true,12275⟩,⟨true,11405⟩⟩, ⟨⟨false,959⟩,⟨false,1751⟩⟩, ⟨⟨true,505⟩,⟨false,270⟩⟩,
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
        (hz : (⟨⟨false,1070060423460⟩,⟨false,1079877491566⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1070060423460⟩,⟨false,1079877491566⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z110B1
