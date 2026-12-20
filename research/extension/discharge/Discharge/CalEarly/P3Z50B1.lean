import Discharge.CalEarly.P3Z50D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z50B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z50D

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

private def midA : Iv := ⟨⟨false,22540207440440⟩,⟨false,22542244662925⟩⟩
private def halfA : Iv := ⟨⟨false,4010609375283⟩,⟨false,4010672473234⟩⟩
private def midB : Iv := ⟨⟨false,30661436022070⟩,⟨false,30662486182288⟩⟩
private def halfB : Iv := ⟨⟨false,4109569046128⟩,⟨false,4110619206346⟩⟩
private def midDiff : Iv := ⟨⟨true,8121228581632⟩,⟨true,8120241519360⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136967881131⟩,⟨true,4136915419347⟩⟩,
    ⟨⟨false,131982527071⟩,⟨false,131983446915⟩⟩, ⟨⟨false,1173300160⟩,⟨false,1173390940⟩⟩,
    ⟨⟨true,13621122⟩,⟨true,13621001⟩⟩, ⟨⟨true,1041664⟩,⟨true,1041573⟩⟩,
    ⟨⟨false,10946⟩,⟨false,10950⟩⟩, ⟨⟨false,1348⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136915008020⟩,⟨false,4136968328360⟩⟩,
    ⟨⟨false,130630356283⟩,⟨false,130666341732⟩⟩, ⟨⟨false,1433773498⟩,⟨false,1434439733⟩⟩,
    ⟨⟨true,12017822⟩,⟨true,12005543⟩⟩, ⟨⟨true,1266099⟩,⟨true,1264863⟩⟩,
    ⟨⟨false,5066⟩,⟨false,5087⟩⟩, ⟨⟨false,1909⟩,⟨false,1917⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1802807942934⟩,⟨false,1803399063349⟩⟩, [
        ⟨⟨false,1791492963984⟩,⟨false,1792089433208⟩⟩,
        ⟨⟨true,200964556953⟩,⟨true,200805293020⟩⟩,
        ⟨⟨false,22538863993⟩,⟨false,22567341876⟩⟩, ⟨⟨true,2537684399⟩,⟨true,2533265932⟩⟩,
        ⟨⟨false,285112058⟩,⟨false,285749374⟩⟩, ⟨⟨true,32219357⟩,⟨true,32131394⟩⟩,
        ⟨⟨false,3625880⟩,⟨false,3637696⟩⟩, ⟨⟨true,411262⟩,⟨true,409682⟩⟩,
        ⟨⟨false,46337⟩,⟨false,46566⟩⟩, ⟨⟨true,5302⟩,⟨true,5230⟩⟩,
        ⟨⟨false,571⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1802807942934⟩,⟨false,1803399063349⟩⟩,
        ⟨⟨true,202236329879⟩,⟨true,202077055412⟩⟩,
        ⟨⟨false,22681998473⟩,⟨false,22710547847⟩⟩, ⟨⟨true,2553831565⟩,⟨true,2549396958⟩⟩,
        ⟨⟨false,286932394⟩,⟨false,287572461⟩⟩, ⟨⟨true,32425464⟩,⟨true,32337078⟩⟩,
        ⟨⟨false,3649153⟩,⟨false,3661027⟩⟩, ⟨⟨true,413905⟩,⟨true,412321⟩⟩,
        ⟨⟨false,46632⟩,⟨false,46867⟩⟩, ⟨⟨true,5333⟩,⟨true,5262⟩⟩,
        ⟨⟨false,576⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3117874997705⟩,⟨false,3118847431182⟩⟩, [
        ⟨⟨false,3100297369783⟩,⟨false,3101279055571⟩⟩,
        ⟨⟨true,328771166400⟩,⟨true,328506867186⟩⟩,
        ⟨⟨false,35021680685⟩,⟨false,35067185330⟩⟩, ⟨⟨true,3762436375⟩,⟨true,3755672097⟩⟩,
        ⟨⟨false,405033047⟩,⟨false,405968701⟩⟩, ⟨⟨true,44040846⟩,⟨true,43916668⟩⟩,
        ⟨⟨false,4786075⟩,⟨false,4802183⟩⟩, ⟨⟨true,526182⟩,⟨true,524076⟩⟩,
        ⟨⟨false,57619⟩,⟨false,57943⟩⟩, ⟨⟨true,6452⟩,⟨true,6324⟩⟩,
        ⟨⟨false,659⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3117874997705⟩,⟨false,3118847431182⟩⟩,
        ⟨⟨true,330656185748⟩,⟨true,330391917390⟩⟩,
        ⟨⟨false,35224980650⟩,⟨false,35270586956⟩⟩, ⟨⟨true,3784502783⟩,⟨true,3777715962⟩⟩,
        ⟨⟨false,407435480⟩,⟨false,408374867⟩⟩, ⟨⟨true,44304487⟩,⟨true,44179759⟩⟩,
        ⟨⟨false,4815019⟩,⟨false,4831198⟩⟩, ⟨⟨true,529390⟩,⟨true,527277⟩⟩,
        ⟨⟨false,57966⟩,⟨false,58301⟩⟩, ⟨⟨true,6488⟩,⟨true,6361⟩⟩,
        ⟨⟨false,665⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4069218298495⟩,⟨false,4070430539269⟩⟩, [
        ⟨⟨false,4048358421690⟩,⟨false,4049582584008⟩⟩,
        ⟨⟨true,407514419691⟩,⟨true,407181167711⟩⟩,
        ⟨⟨false,41567109793⟩,⟨false,41622532188⟩⟩, ⟨⟨true,4309552344⟩,⟨true,4301602128⟩⟩,
        ⟨⟨false,450679952⟩,⟨false,451745630⟩⟩, ⟨⟨true,47880378⟩,⟨true,47742614⟩⟩,
        ⟨⟨false,5107500⟩,⟨false,5125010⟩⟩, ⟨⟨true,553401⟩,⟨true,551129⟩⟩,
        ⟨⟨false,59879⟩,⟨false,60263⟩⟩, ⟨⟨true,6672⟩,⟨true,6493⟩⟩,
        ⟨⟨false,651⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4069218298495⟩,⟨false,4070430539269⟩⟩,
        ⟨⟨true,409673158960⟩,⟨true,409339980055⟩⟩,
        ⟨⟨false,41793300031⟩,⟨false,41848836047⟩⟩, ⟨⟨true,4333539684⟩,⟨true,4325564588⟩⟩,
        ⟨⟨false,453243576⟩,⟨false,454313303⟩⟩, ⟨⟨true,48157629⟩,⟨true,48019281⟩⟩,
        ⟨⟨false,5137588⟩,⟨false,5155174⟩⟩, ⟨⟨true,556706⟩,⟨true,554428⟩⟩,
        ⟨⟨false,60235⟩,⟨false,60631⟩⟩, ⟨⟨true,6708⟩,⟨true,6530⟩⟩,
        ⟨⟨false,657⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4751741723228⟩,⟨false,4753100184039⟩⟩, [
        ⟨⟨false,4729282111541⟩,⟨false,4730654202497⟩⟩,
        ⟨⟨true,454085968530⟩,⟨true,453707527566⟩⟩,
        ⟨⟨false,44758272745⟩,⟨false,44819283485⟩⟩, ⟨⟨true,4529807738⟩,⟨true,4521295676⟩⟩,
        ⟨⟨false,465859768⟩,⟨false,466976934⟩⟩, ⟨⟨true,48937447⟩,⟨true,48795178⟩⟩,
        ⟨⟨false,5180721⟩,⟨false,5198638⟩⟩, ⟨⟨true,558567⟩,⟨true,556219⟩⟩,
        ⟨⟨false,60212⟩,⟨false,60649⟩⟩, ⟨⟨true,6721⟩,⟨true,6494⟩⟩,
        ⟨⟨false,635⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4751741723228⟩,⟨false,4753100184039⟩⟩,
        ⟨⟨true,456354812746⟩,⟨true,455976473215⟩⟩,
        ⟨⟨false,44992072739⟩,⟨false,45053201499⟩⟩, ⟨⟨true,4554323506⟩,⟨true,4545785805⟩⟩,
        ⟨⟨false,468460106⟩,⟨false,469581404⟩⟩, ⟨⟨true,49217269⟩,⟨true,49074406⟩⟩,
        ⟨⟨false,5210989⟩,⟨false,5228983⟩⟩, ⟨⟨true,561884⟩,⟨true,559532⟩⟩,
        ⟨⟨false,60570⟩,⟨false,61018⟩⟩, ⟨⟨true,6757⟩,⟨true,6531⟩⟩,
        ⟨⟨false,641⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5237353027948⟩,⟨false,5238797171649⟩⟩, [
        ⟨⟨false,5214190650204⟩,⟨false,5215649434229⟩⟩,
        ⟨⟨true,480108242502⟩,⟨true,479700165438⟩⟩,
        ⟨⟨false,46160252847⟩,⟨false,46224265840⟩⟩, ⟨⟨true,4606127785⟩,⟨true,4597373552⟩⟩,
        ⟨⟨false,470012242⟩,⟨false,471147151⟩⟩, ⟨⟨true,49166614⟩,⟨true,49023085⟩⟩,
        ⟨⟨false,5193281⟩,⟨false,5211314⟩⟩, ⟨⟨true,559293⟩,⟨true,556892⟩⟩,
        ⟨⟨false,60227⟩,⟨false,60712⟩⟩, ⟨⟨true,6753⟩,⟨true,6478⟩⟩,
        ⟨⟨false,619⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5237353027948⟩,⟨false,5238797171649⟩⟩,
        ⟨⟨true,482415207405⟩,⟨true,482007246456⟩⟩,
        ⟨⟨false,46396134351⟩,⟨false,46460266840⟩⟩, ⟨⟨true,4630758017⟩,⟨true,4621977933⟩⟩,
        ⟨⟨false,472618885⟩,⟨false,473757943⟩⟩, ⟨⟨true,49446788⟩,⟨true,49302663⟩⟩,
        ⟨⟨false,5223571⟩,⟨false,5241679⟩⟩, ⟨⟨true,562611⟩,⟨true,560206⟩⟩,
        ⟨⟨false,60585⟩,⟨false,61081⟩⟩, ⟨⟨true,6789⟩,⟨true,6515⟩⟩,
        ⟨⟨false,625⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5580003192341⟩,⟨false,5581494861345⟩⟩, [
        ⟨⟨false,5556579124799⟩,⟨false,5558085968726⟩⟩,
        ⟨⟨true,493415662224⟩,⟨true,492988072383⟩⟩,
        ⟨⟨false,46682141739⟩,⟨false,46747649554⟩⟩, ⟨⟨true,4626949065⟩,⟨true,4618105086⟩⟩,
        ⟨⟨false,470844602⟩,⟨false,471984418⟩⟩, ⟨⟨true,49200635⟩,⟨true,49056823⟩⟩,
        ⟨⟨false,5194640⟩,⟨false,5212732⟩⟩, ⟨⟨true,559374⟩,⟨true,556924⟩⟩,
        ⟨⟨false,60211⟩,⟨false,60744⟩⟩, ⟨⟨true,6785⟩,⟨true,6462⟩⟩,
        ⟨⟨false,603⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5580003192341⟩,⟨false,5581494861345⟩⟩,
        ⟨⟨true,495733016716⟩,⟨true,495305548657⟩⟩,
        ⟨⟨false,46918440610⟩,⟨false,46984068347⟩⟩, ⟨⟨true,4651596265⟩,⟨true,4642726390⟩⟩,
        ⟨⟨false,473451938⟩,⟨false,474595905⟩⟩, ⟨⟨true,49480836⟩,⟨true,49336428⟩⟩,
        ⟨⟨false,5224931⟩,⟨false,5243097⟩⟩, ⟨⟨true,562692⟩,⟨true,560238⟩⟩,
        ⟨⟨false,60569⟩,⟨false,61113⟩⟩, ⟨⟨true,6821⟩,⟨true,6499⟩⟩,
        ⟨⟨false,609⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5819778263896⟩,⟨false,5821294150633⟩⟩, [
        ⟨⟨false,5796282987565⟩,⟨false,5797814281291⟩⟩,
        ⟨⟨true,499168925318⟩,⟨true,498728393890⟩⟩,
        ⟨⟨false,46823982265⟩,⟨false,46890132947⟩⟩, ⟨⟨true,4630577872⟩,⟨true,4621708870⟩⟩,
        ⟨⟨false,470938382⟩,⟨false,472079119⟩⟩, ⟨⟨true,49203178⟩,⟨true,49059294⟩⟩,
        ⟨⟨false,5194683⟩,⟨false,5212823⟩⟩, ⟨⟨true,559406⟩,⟨true,556908⟩⟩,
        ⟨⟨false,60195⟩,⟨false,60776⟩⟩, ⟨⟨true,6817⟩,⟨true,6446⟩⟩,
        ⟨⟨false,587⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5819778263896⟩,⟨false,5821294150633⟩⟩,
        ⟨⟨true,501488087630⟩,⟨true,501047679254⟩⟩,
        ⟨⟨false,47060328217⟩,⟨false,47126598912⟩⟩, ⟨⟨true,4655226325⟩,⟨true,4646331425⟩⟩,
        ⟨⟨false,473545752⟩,⟨false,474690641⟩⟩, ⟨⟨true,49483379⟩,⟨true,49338900⟩⟩,
        ⟨⟨false,5224974⟩,⟨false,5243189⟩⟩, ⟨⟨true,562724⟩,⟨true,560222⟩⟩,
        ⟨⟨false,60553⟩,⟨false,61145⟩⟩, ⟨⟨true,6853⟩,⟨true,6483⟩⟩,
        ⟨⟨false,593⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5986176240825⟩,⟨false,5987702669104⟩⟩, [
        ⟨⟨false,5962672594410⟩,⟨false,5964214484316⟩⟩,
        ⟨⟨true,500678098435⟩,⟨true,500228894494⟩⟩,
        ⟨⟨false,46840576448⟩,⟨false,46906908536⟩⟩, ⟨⟨true,4630784345⟩,⟨true,4621911997⟩⟩,
        ⟨⟨false,470940998⟩,⟨false,472081830⟩⟩, ⟨⟨true,49203241⟩,⟨true,49059309⟩⟩,
        ⟨⟨false,5194667⟩,⟨false,5212855⟩⟩, ⟨⟨true,559438⟩,⟨true,556892⟩⟩,
        ⟨⟨false,60179⟩,⟨false,60808⟩⟩, ⟨⟨true,6849⟩,⟨true,6430⟩⟩,
        ⟨⟨false,571⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5986176240825⟩,⟨false,5987702669104⟩⟩,
        ⟨⟨true,502997363156⟩,⟨true,502548282255⟩⟩,
        ⟨⟨false,47076923726⟩,⟨false,47143375838⟩⟩, ⟨⟨true,4655432817⟩,⟨true,4646534569⟩⟩,
        ⟨⟨false,473548368⟩,⟨false,474693352⟩⟩, ⟨⟨true,49483442⟩,⟨true,49338915⟩⟩,
        ⟨⟨false,5224958⟩,⟨false,5243221⟩⟩, ⟨⟨true,562756⟩,⟨true,560206⟩⟩,
        ⟨⟨false,60537⟩,⟨false,61177⟩⟩, ⟨⟨true,6885⟩,⟨true,6467⟩⟩,
        ⟨⟨false,577⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6100694541600⟩,⟨false,6102228182981⟩⟩, [
        ⟨⟨false,6077187784781⟩,⟨false,6078736915260⟩⟩,
        ⟨⟨true,499999324715⟩,⟨true,499544223472⟩⟩,
        ⟨⟨false,46846729977⟩,⟨false,46913141376⟩⟩, ⟨⟨true,4630721434⟩,⟨true,4621847882⟩⟩,
        ⟨⟨false,470941669⟩,⟨false,472082562⟩⟩, ⟨⟨true,49203254⟩,⟨true,49059274⟩⟩,
        ⟨⟨false,5194651⟩,⟨false,5212887⟩⟩, ⟨⟨true,559455⟩,⟨true,556861⟩⟩,
        ⟨⟨false,60163⟩,⟨false,60840⟩⟩, ⟨⟨true,6866⟩,⟨true,6399⟩⟩,
        ⟨⟨false,555⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6100694541600⟩,⟨false,6102228182981⟩⟩,
        ⟨⟨true,502318557540⟩,⟨true,501863579612⟩⟩,
        ⟨⟨false,47083077604⟩,⟨false,47149609029⟩⟩, ⟨⟨true,4655369902⟩,⟨true,4646470449⟩⟩,
        ⟨⟨false,473549039⟩,⟨false,474694084⟩⟩, ⟨⟨true,49483455⟩,⟨true,49338880⟩⟩,
        ⟨⟨false,5224942⟩,⟨false,5243253⟩⟩, ⟨⟨true,562773⟩,⟨true,560175⟩⟩,
        ⟨⟨false,60521⟩,⟨false,61209⟩⟩, ⟨⟨true,6902⟩,⟨true,6436⟩⟩,
        ⟨⟨false,561⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6178854349587⟩,⟨false,6180396197507⟩⟩, [
        ⟨⟨false,6155329559196⟩,⟨false,6156886973818⟩⟩,
        ⟨⟨true,498359033337⟩,⟨true,497899857123⟩⟩,
        ⟨⟨false,46882633533⟩,⟨false,46949207276⟩⟩, ⟨⟨true,4629905387⟩,⟨true,4621026159⟩⟩,
        ⟨⟨false,470960825⟩,⟨false,472101927⟩⟩, ⟨⟨true,49202813⟩,⟨true,49058782⟩⟩,
        ⟨⟨false,5194641⟩,⟨false,5212925⟩⟩, ⟨⟨true,559471⟩,⟨true,556829⟩⟩,
        ⟨⟨false,60147⟩,⟨false,60872⟩⟩, ⟨⟨true,6882⟩,⟨true,6367⟩⟩,
        ⟨⟨false,539⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6178854349587⟩,⟨false,6180396197507⟩⟩,
        ⟨⟨true,500677856141⟩,⟨true,500218804283⟩⟩,
        ⟨⟨false,47118990793⟩,⟨false,47185684559⟩⟩, ⟨⟨true,4654553623⟩,⟨true,4645648493⟩⟩,
        ⟨⟨false,473568201⟩,⟨false,474713453⟩⟩, ⟨⟨true,49483014⟩,⟨true,49338388⟩⟩,
        ⟨⟨false,5224932⟩,⟨false,5243291⟩⟩, ⟨⟨true,562789⟩,⟨true,560143⟩⟩,
        ⟨⟨false,60505⟩,⟨false,61241⟩⟩, ⟨⟨true,6918⟩,⟨true,6404⟩⟩,
        ⟨⟨false,545⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6231757671199⟩,⟨false,6233307312691⟩⟩, [
        ⟨⟨false,6208197783741⟩,⟨false,6209763082295⟩⟩,
        ⟨⟨true,496449375971⟩,⟨true,495987346601⟩⟩,
        ⟨⟨false,46952615217⟩,⟨false,47019384043⟩⟩, ⟨⟨true,4627304596⟩,⟨true,4618414731⟩⟩,
        ⟨⟨false,471058762⟩,⟨false,472200447⟩⟩, ⟨⟨true,49199100⟩,⟨true,49054997⟩⟩,
        ⟨⟨false,5194762⟩,⟨false,5213094⟩⟩, ⟨⟨true,559487⟩,⟨true,556797⟩⟩,
        ⟨⟨false,60131⟩,⟨false,60904⟩⟩, ⟨⟨true,6898⟩,⟨true,6335⟩⟩,
        ⟨⟨false,523⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6231757671199⟩,⟨false,6233307312691⟩⟩,
        ⟨⟨true,498766894429⟩,⟨true,498304991066⟩⟩,
        ⟨⟨false,47189021613⟩,⟨false,47255910450⟩⟩, ⟨⟨true,4651950958⟩,⟨true,4643035188⟩⟩,
        ⟨⟨false,473666209⟩,⟨false,474812047⟩⟩, ⟨⟨true,49479296⟩,⟨true,49334599⟩⟩,
        ⟨⟨false,5225053⟩,⟨false,5243460⟩⟩, ⟨⟨true,562805⟩,⟨true,560111⟩⟩,
        ⟨⟨false,60489⟩,⟨false,61273⟩⟩, ⟨⟨true,6934⟩,⟨true,6372⟩⟩,
        ⟨⟨false,529⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6267269518551⟩,⟨false,6268825905435⟩⟩, [
        ⟨⟨false,6243662475209⟩,⟨false,6245234602609⟩⟩,
        ⟨⟨true,494629460111⟩,⟨true,494165410238⟩⟩,
        ⟨⟨false,47046682293⟩,⟨false,47113644941⟩⟩, ⟨⟨true,4622407434⟩,⟨true,4613503098⟩⟩,
        ⟨⟨false,471315486⟩,⟨false,472458202⟩⟩, ⟨⟨true,49185570⟩,⟨true,49041356⟩⟩,
        ⟨⟨false,5195459⟩,⟨false,5213842⟩⟩, ⟨⟨true,559472⟩,⟨true,556734⟩⟩,
        ⟨⟨false,60115⟩,⟨false,60936⟩⟩, ⟨⟨true,6914⟩,⟨true,6303⟩⟩,
        ⟨⟨false,507⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6267269518551⟩,⟨false,6268825905435⟩⟩,
        ⟨⟨true,496944523717⟩,⟨true,496480601767⟩⟩,
        ⟨⟨false,47283217398⟩,⟨false,47350300057⟩⟩, ⟨⟨true,4647047003⟩,⟨true,4638116756⟩⟩,
        ⟨⟨false,473923295⟩,⟨false,475070164⟩⟩, ⟨⟨true,49465747⟩,⟨true,49320939⟩⟩,
        ⟨⟨false,5225750⟩,⟨false,5244209⟩⟩, ⟨⟨true,562790⟩,⟨true,560048⟩⟩,
        ⟨⟨false,60473⟩,⟨false,61305⟩⟩, ⟨⟨true,6950⟩,⟨true,6340⟩⟩,
        ⟨⟨false,513⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6290909898724⟩,⟨false,6292471791178⟩⟩, [
        ⟨⟨false,6267250217640⟩,⟨false,6268827918864⟩⟩,
        ⟨⟨true,493059080232⟩,⟨true,492593587235⟩⟩,
        ⟨⟨false,47151682815⟩,⟨false,47218820592⟩⟩, ⟨⟨true,4615356256⟩,⟨true,4606435115⟩⟩,
        ⟨⟨false,471791021⟩,⟨false,472935232⟩⟩, ⟨⟨true,49153386⟩,⟨true,49009001⟩⟩,
        ⟨⟨false,5197625⟩,⟨false,5216069⟩⟩, ⟨⟨true,559346⟩,⟨true,556559⟩⟩,
        ⟨⟨false,60101⟩,⟨false,60970⟩⟩, ⟨⟨true,6930⟩,⟨true,6271⟩⟩,
        ⟨⟨false,491⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6290909898724⟩,⟨false,6292471791178⟩⟩,
        ⟨⟨true,495370609107⟩,⟨true,494905245843⟩⟩,
        ⟨⟨false,47388456313⟩,⟨false,47455714144⟩⟩, ⟨⟨true,4639979680⟩,⟨true,4631032612⟩⟩,
        ⟨⟨false,474399927⟩,⟨false,475548296⟩⟩, ⟨⟨true,49433486⟩,⟨true,49288509⟩⟩,
        ⟨⟨false,5227920⟩,⟨false,5246436⟩⟩, ⟨⟨true,562663⟩,⟨true,559873⟩⟩,
        ⟨⟨false,60459⟩,⟨false,61339⟩⟩, ⟨⟨true,6966⟩,⟨true,6308⟩⟩,
        ⟨⟨false,497⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6306517153272⟩,⟨false,6308083355496⟩⟩, [
        ⟨⟨false,6282805003647⟩,⟨false,6284387065962⟩⟩,
        ⟨⟨true,491785151266⟩,⟨true,491318612272⟩⟩,
        ⟨⟨false,47256315281⟩,⟨false,47323602801⟩⟩, ⟨⟨true,4606737492⟩,⟨true,4597798880⟩⟩,
        ⟨⟨false,472503004⟩,⟨false,473649090⟩⟩, ⟨⟨true,49094425⟩,⟨true,48949803⟩⟩,
        ⟨⟨false,5202502⟩,⟨false,5221011⟩⟩, ⟨⟨true,558960⟩,⟨true,556124⟩⟩,
        ⟨⟨false,60111⟩,⟨false,61029⟩⟩, ⟨⟨true,6946⟩,⟨true,6239⟩⟩,
        ⟨⟨false,475⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6306517153272⟩,⟨false,6308083355496⟩⟩,
        ⟨⟨true,494092358163⟩,⟨true,493625950578⟩⟩,
        ⟨⟨false,47493445814⟩,⟨false,47560853469⟩⟩, ⟨⟨true,4631331335⟩,⟨true,4622366776⟩⟩,
        ⟨⟨false,475114366⟩,⟨false,476264619⟩⟩, ⟨⟨true,49374319⟩,⟨true,49229108⟩⟩,
        ⟨⟨false,5232813⟩,⟨false,5251396⟩⟩, ⟨⟨true,562276⟩,⟨true,559437⟩⟩,
        ⟨⟨false,60469⟩,⟨false,61398⟩⟩, ⟨⟨true,6982⟩,⟨true,6276⟩⟩,
        ⟨⟨false,481⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6316735707071⟩,⟨false,6318305176169⟩⟩, [
        ⟨⟨false,6292975167180⟩,⟨false,6294560532362⟩⟩,
        ⟨⟨true,490795743942⟩,⟨true,490328433189⟩⟩,
        ⟨⟨false,47352766900⟩,⟨false,47420177870⟩⟩, ⟨⟨true,4597315583⟩,⟨true,4588360093⟩⟩,
        ⟨⟨false,473425286⟩,⟨false,474573496⟩⟩, ⟨⟨true,49003980⟩,⟨true,48859063⟩⟩,
        ⟨⟨false,5211371⟩,⟨false,5229955⟩⟩, ⟨⟨true,558109⟩,⟨true,555222⟩⟩,
        ⟨⟨false,60173⟩,⟨false,61139⟩⟩, ⟨⟨true,6962⟩,⟨true,6207⟩⟩,
        ⟨⟨false,459⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6316735707071⟩,⟨false,6318305176169⟩⟩,
        ⟨⟨true,493098223718⟩,⟨true,492631045589⟩⟩,
        ⟨⟨false,47590360159⟩,⟨false,47657891389⟩⟩, ⟨⟨true,4621864038⟩,⟨true,4612882564⟩⟩,
        ⟨⟨false,476041110⟩,⟨false,477193493⟩⟩, ⟨⟨true,49283437⟩,⟨true,49137929⟩⟩,
        ⟨⟨false,5241725⟩,⟨false,5260384⟩⟩, ⟨⟨true,561422⟩,⟨true,558530⟩⟩,
        ⟨⟨false,60532⟩,⟨false,61509⟩⟩, ⟨⟨true,6998⟩,⟨true,6244⟩⟩,
        ⟨⟨false,465⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6323370742129⟩,⟨false,6324942623545⟩⟩, [
        ⟨⟨false,6299568072517⟩,⟨false,6301155873611⟩⟩,
        ⟨⟨true,490052504288⟩,⟨true,489584626632⟩⟩,
        ⟨⟨false,47436683711⟩,⟨false,47504193699⟩⟩, ⟨⟨true,4587826232⟩,⟨true,4578855290⟩⟩,
        ⟨⟨false,474500001⟩,⟨false,475650469⟩⟩, ⟨⟨true,48882091⟩,⟨true,48736827⟩⟩,
        ⟨⟨false,5225196⟩,⟨false,5243872⟩⟩, ⟨⟨true,556555⟩,⟨true,553617⟩⟩,
        ⟨⟨false,60328⟩,⟨false,61343⟩⟩, ⟨⟨true,6966⟩,⟨true,6162⟩⟩,
        ⟨⟨false,443⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6323370742129⟩,⟨false,6324942623545⟩⟩,
        ⟨⟨true,492350219893⟩,⟨true,491882475547⟩⟩,
        ⟨⟨false,47674816539⟩,⟨false,47742446966⟩⟩, ⟨⟨true,4612313483⟩,⟨true,4603316509⟩⟩,
        ⟨⟨false,477122779⟩,⟨false,478277425⟩⟩, ⟨⟨true,49160758⟩,⟨true,49014900⟩⟩,
        ⟨⟨false,5255642⟩,⟨false,5274390⟩⟩, ⟨⟨true,559860⟩,⟨true,556914⟩⟩,
        ⟨⟨false,60688⟩,⟨false,61714⟩⟩, ⟨⟨true,7001⟩,⟨true,6199⟩⟩,
        ⟨⟨false,449⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5401052260023⟩,⟨false,5407560525781⟩⟩, [
        ⟨⟨false,5367866755784⟩,⟨false,5374379770801⟩⟩,
        ⟨⟨true,596304908257⟩,⟨true,595129900933⟩⟩,
        ⟨⟨false,66070339139⟩,⟨false,66251768848⟩⟩, ⟨⟨true,7370718680⟩,⟨true,7344803467⟩⟩,
        ⟨⟨false,817571999⟩,⟨false,821105219⟩⟩, ⟨⟨true,91591891⟩,⟨true,91124775⟩⟩,
        ⟨⟨false,10169573⟩,⟨false,10230029⟩⟩, ⟨⟨true,1144075⟩,⟨true,1136347⟩⟩,
        ⟨⟨false,127119⟩,⟨false,128122⟩⟩, ⟨⟨true,14382⟩,⟨true,14221⟩⟩,
        ⟨⟨false,1573⟩,⟨false,1636⟩⟩, ⟨⟨true,208⟩,⟨true,152⟩⟩], [
        ⟨⟨false,5401052260023⟩,⟨false,5407560525781⟩⟩,
        ⟨⟨true,599996403437⟩,⟨true,598819044036⟩⟩,
        ⟨⟨false,66480991941⟩,⟨false,66663008394⟩⟩, ⟨⟨true,7416591615⟩,⟨true,7390574300⟩⟩,
        ⟨⟨false,822680097⟩,⟨false,826228866⟩⟩, ⟨⟨true,92164890⟩,⟨true,91695567⟩⟩,
        ⟨⟨false,10233433⟩,⟨false,10294190⟩⟩, ⟨⟨true,1151270⟩,⟨true,1143499⟩⟩,
        ⟨⟨false,127921⟩,⟨false,128929⟩⟩, ⟨⟨true,14474⟩,⟨true,14311⟩⟩,
        ⟨⟨false,1581⟩,⟨false,1647⟩⟩, ⟨⟨true,208⟩,⟨true,154⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8811736413692⟩,⟨false,8821848291678⟩⟩, [
        ⟨⟨false,8762617746559⟩,⟨false,8772740697847⟩⟩,
        ⟨⟨true,924891773175⟩,⟨true,923096048774⟩⟩,
        ⟨⟨false,97811938810⟩,⟨false,98080201965⟩⟩, ⟨⟨true,10459272080⟩,⟨true,10422300683⟩⟩,
        ⟨⟨false,1116471012⟩,⟨false,1121338436⟩⟩, ⟨⟨true,120827618⟩,⟨true,120204923⟩⟩,
        ⟨⟨false,13003561⟩,⟨false,13081767⟩⟩, ⟨⟨true,1422718⟩,⟨true,1412976⟩⟩,
        ⟨⟨false,154150⟩,⟨false,155406⟩⟩, ⟨⟨true,17080⟩,⟨true,16846⟩⟩,
        ⟨⟨false,1807⟩,⟨false,1924⟩⟩, ⟨⟨true,260⟩,⟨true,151⟩⟩], [
        ⟨⟨false,8811736413692⟩,⟨false,8821848291678⟩⟩,
        ⟨⟨true,930128783570⟩,⟨true,928329998748⟩⟩,
        ⟨⟨false,98372630695⟩,⟨false,98641679793⟩⟩, ⟨⟨true,10519774838⟩,⟨true,10482669072⟩⟩,
        ⟨⟨false,1123001725⟩,⟨false,1127889121⟩⟩, ⟨⟨true,121540048⟩,⟨true,120914585⟩⟩,
        ⟨⟨false,13081002⟩,⟨false,13159570⟩⟩, ⟨⟨true,1431252⟩,⟨true,1421456⟩⟩,
        ⟨⟨false,155082⟩,⟨false,156345⟩⟩, ⟨⟨true,17183⟩,⟨true,16949⟩⟩,
        ⟨⟨false,1819⟩,⟨false,1936⟩⟩, ⟨⟨true,260⟩,⟨true,154⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10946817944781⟩,⟨false,10958868912369⟩⟩, [
        ⟨⟨false,10890455927365⟩,⟨false,10902522968013⟩⟩,
        ⟨⟨true,1100263492023⟩,⟨true,1098146171001⟩⟩,
        ⟨⟨false,112248772229⟩,⟨false,112557158227⟩⟩,
        ⟨⟨true,11657311660⟩,⟨true,11615876306⟩⟩, ⟨⟨false,1215389247⟩,⟨false,1220723565⟩⟩,
        ⟨⟨true,129091927⟩,⟨true,128422201⟩⟩, ⟨⟨false,13687748⟩,⟨false,13770590⟩⟩,
        ⟨⟨true,1480274⟩,⟨true,1470055⟩⟩, ⟨⟨false,158903⟩,⟨false,160247⟩⟩,
        ⟨⟨true,17509⟩,⟨true,17221⟩⟩, ⟨⟨false,1815⟩,⟨false,1981⟩⟩, ⟨⟨true,292⟩,⟨true,135⟩⟩], [
        ⟨⟨false,10946817944781⟩,⟨false,10958868912369⟩⟩,
        ⟨⟨true,1106099517408⟩,⟨true,1103978974403⟩⟩,
        ⟨⟨false,112859094784⟩,⟨false,113168328671⟩⟩,
        ⟨⟨true,11721946601⟩,⟨true,11680367628⟩⟩, ⟨⟨false,1222263252⟩,⟨false,1227618662⟩⟩,
        ⟨⟨true,129833121⟩,⟨true,129160512⟩⟩, ⟨⟨false,13767583⟩,⟨false,13850803⟩⟩,
        ⟨⟨true,1489010⟩,⟨true,1478736⟩⟩, ⟨⟨false,159853⟩,⟨false,161201⟩⟩,
        ⟨⟨true,17613⟩,⟨true,17325⟩⟩, ⟨⟨false,1827⟩,⟨false,1993⟩⟩, ⟨⟨true,292⟩,⟨true,138⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12271761141513⟩,⟨false,12284818952272⟩⟩, [
        ⟨⟨false,12212336353388⟩,⟨false,12225413464073⟩⟩,
        ⟨⟨true,1190103336518⟩,⟨true,1187822120762⟩⟩,
        ⟨⟨false,118355004690⟩,⟨false,118681205150⟩⟩,
        ⟨⟨true,12076296113⟩,⟨true,12033177426⟩⟩, ⟨⟨false,1244008875⟩,⟨false,1249491395⟩⟩,
        ⟨⟨true,131074016⟩,⟨true,130391758⟩⟩, ⟨⟨false,13823726⟩,⟨false,13907628⟩⟩,
        ⟨⟨true,1489797⟩,⟨true,1479456⟩⟩, ⟨⟨false,159533⟩,⟨false,160933⟩⟩,
        ⟨⟨true,17579⟩,⟨true,17241⟩⟩, ⟨⟨false,1799⟩,⟨false,2013⟩⟩, ⟨⟨true,324⟩,⟨true,119⟩⟩], [
        ⟨⟨false,12271761141513⟩,⟨false,12284818952272⟩⟩,
        ⟨⟨true,1196148686810⟩,⟨true,1193864235690⟩⟩,
        ⟨⟨false,118979682488⟩,⟨false,119306748163⟩⟩,
        ⟨⟨true,12141921319⟩,⟨true,12098656663⟩⟩, ⟨⟨false,1250951096⟩,⟨false,1256454946⟩⟩,
        ⟨⟨true,131819961⟩,⟨true,131134793⟩⟩, ⟨⟨false,13903889⟩,⟨false,13988172⟩⟩,
        ⟨⟨true,1498556⟩,⟨true,1488162⟩⟩, ⟨⟨false,160485⟩,⟨false,161887⟩⟩,
        ⟨⟨true,17684⟩,⟨true,17345⟩⟩, ⟨⟨false,1811⟩,⟨false,2025⟩⟩, ⟨⟨true,324⟩,⟨true,122⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13086821721736⟩,⟨false,13100378102099⟩⟩, [
        ⟨⟨false,13026228903714⟩,⟨false,13039806371206⟩⟩,
        ⟨⟨true,1233589919089⟩,⟨true,1231226419291⟩⟩,
        ⟨⟨false,120683821635⟩,⟨false,121017513516⟩⟩,
        ⟨⟨true,12202559007⟩,⟨true,12158864848⟩⟩, ⟨⟨false,1250830761⟩,⟨false,1256354111⟩⟩,
        ⟨⟨true,131449073⟩,⟨true,130764021⟩⟩, ⟨⟨false,13844131⟩,⟨false,13928248⟩⟩,
        ⟨⟨true,1490956⟩,⟨true,1480558⟩⟩, ⟨⟨false,159571⟩,⟨false,161019⟩⟩,
        ⟨⟨true,17611⟩,⟨true,17225⟩⟩, ⟨⟨false,1783⟩,⟨false,2045⟩⟩, ⟨⟨true,356⟩,⟨true,103⟩⟩], [
        ⟨⟨false,13086821721736⟩,⟨false,13100378102099⟩⟩,
        ⟨⟨true,1239698298463⟩,⟨true,1237331573500⟩⟩,
        ⟨⟨false,121311921009⟩,⟨false,121646482360⟩⟩,
        ⟨⟨true,12268371437⟩,⟨true,12224530802⟩⟩, ⟨⟨false,1257783220⟩,⟨false,1263327949⟩⟩,
        ⟨⟨true,132195588⟩,⟨true,131507618⟩⟩, ⟨⟨false,13924326⟩,⟨false,14008823⟩⟩,
        ⟨⟨true,1499717⟩,⟨true,1489266⟩⟩, ⟨⟨false,160523⟩,⟨false,161973⟩⟩,
        ⟨⟨true,17716⟩,⟨true,17329⟩⟩, ⟨⟨false,1795⟩,⟨false,2057⟩⟩, ⟨⟨true,356⟩,⟨true,106⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13583862879485⟩,⟨false,13597649663504⟩⟩, [
        ⟨⟨false,13522891801698⟩,⟨false,13536700519281⟩⟩,
        ⟨⟨true,1252869482130⟩,⟨true,1250465018465⟩⟩,
        ⟨⟨false,121437739905⟩,⟨false,121774342052⟩⟩,
        ⟨⟨true,12232598921⟩,⟨true,12188735701⟩⟩, ⟨⟨false,1252026488⟩,⟨false,1257558871⟩⟩,
        ⟨⟨true,131497872⟩,⟨true,130812328⟩⟩, ⟨⟨false,13846079⟩,⟨false,13930263⟩⟩,
        ⟨⟨true,1491062⟩,⟨true,1480615⟩⟩, ⟨⟨false,159555⟩,⟨false,161051⟩⟩,
        ⟨⟨true,17643⟩,⟨true,17209⟩⟩, ⟨⟨false,1767⟩,⟨false,2077⟩⟩, ⟨⟨true,388⟩,⟨true,87⟩⟩], [
        ⟨⟨false,13583862879485⟩,⟨false,13597649663504⟩⟩,
        ⟨⟨true,1258992842135⟩,⟨true,1256585159485⟩⟩,
        ⟨⟨false,122066439205⟩,⟨false,122403911705⟩⟩,
        ⟨⟨true,12298435678⟩,⟨true,12254425901⟩⟩, ⟨⟨false,1258979935⟩,⟨false,1264533701⟩⟩,
        ⟨⟨true,132244427⟩,⟨true,131555968⟩⟩, ⟨⟨false,13926278⟩,⟨false,14010840⟩⟩,
        ⟨⟨true,1499823⟩,⟨true,1489323⟩⟩, ⟨⟨false,160507⟩,⟨false,162005⟩⟩,
        ⟨⟨true,17748⟩,⟨true,17313⟩⟩, ⟨⟨false,1779⟩,⟨false,2089⟩⟩, ⟨⟨true,388⟩,⟨true,90⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13884335321730⟩,⟨false,13898216897722⟩⟩, [
        ⟨⟨false,13823274227214⟩,⟨false,13837178055399⟩⟩,
        ⟨⟨true,1260116973064⟩,⟨true,1257692037646⟩⟩,
        ⟨⟨false,121616934787⟩,⟨false,121954517229⟩⟩,
        ⟨⟨true,12237199619⟩,⟨true,12193298811⟩⟩, ⟨⟨false,1252145369⟩,⟨false,1257679109⟩⟩,
        ⟨⟨true,131501094⟩,⟨true,130815469⟩⟩, ⟨⟨false,13846140⟩,⟨false,13930374⟩⟩,
        ⟨⟨true,1491094⟩,⟨true,1480599⟩⟩, ⟨⟨false,159539⟩,⟨false,161083⟩⟩,
        ⟨⟨true,17675⟩,⟨true,17193⟩⟩, ⟨⟨false,1751⟩,⟨false,2109⟩⟩, ⟨⟨true,420⟩,⟨true,71⟩⟩], [
        ⟨⟨false,13884335321730⟩,⟨false,13898216897722⟩⟩,
        ⟨⟨true,1266242623672⟩,⟨true,1263814470741⟩⟩,
        ⟨⟨false,122245693809⟩,⟨false,122584146744⟩⟩,
        ⟨⟨true,12303037973⟩,⟨true,12258990595⟩⟩, ⟨⟨false,1259098859⟩,⟨false,1264653981⟩⟩,
        ⟨⟨true,132247652⟩,⟨true,131559110⟩⟩, ⟨⟨false,13926339⟩,⟨false,14010951⟩⟩,
        ⟨⟨true,1499855⟩,⟨true,1489307⟩⟩, ⟨⟨false,160491⟩,⟨false,162037⟩⟩,
        ⟨⟨true,17780⟩,⟨true,17297⟩⟩, ⟨⟨false,1763⟩,⟨false,2121⟩⟩, ⟨⟨true,420⟩,⟨true,74⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14064399271513⟩,⟨false,14078311003579⟩⟩, [
        ⟨⟨false,14003328690268⟩,⟨false,14017262739637⟩⟩,
        ⟨⟨true,1261802070707⟩,⟨true,1259366665055⟩⟩,
        ⟨⟨false,121635731367⟩,⟨false,121973535876⟩⟩,
        ⟨⟨true,12237435958⟩,⟨true,12193531026⟩⟩, ⟨⟨false,1252148380⟩,⟨false,1257682232⟩⟩,
        ⟨⟨true,131501163⟩,⟨true,130815489⟩⟩, ⟨⟨false,13846124⟩,⟨false,13930406⟩⟩,
        ⟨⟨true,1491126⟩,⟨true,1480583⟩⟩, ⟨⟨false,159523⟩,⟨false,161115⟩⟩,
        ⟨⟨true,17707⟩,⟨true,17177⟩⟩, ⟨⟨false,1735⟩,⟨false,2141⟩⟩, ⟨⟨true,452⟩,⟨true,55⟩⟩], [
        ⟨⟨false,14064399271513⟩,⟨false,14078311003579⟩⟩,
        ⟨⟨true,1267927838467⟩,⟨true,1265489215281⟩⟩,
        ⟨⟨false,122264491918⟩,⟨false,122603166931⟩⟩,
        ⟨⟨true,12303274334⟩,⟨true,12259222831⟩⟩, ⟨⟨false,1259101870⟩,⟨false,1264657105⟩⟩,
        ⟨⟨true,132247721⟩,⟨true,131559130⟩⟩, ⟨⟨false,13926323⟩,⟨false,14010983⟩⟩,
        ⟨⟨true,1499887⟩,⟨true,1489291⟩⟩, ⟨⟨false,160475⟩,⟨false,162069⟩⟩,
        ⟨⟨true,17812⟩,⟨true,17281⟩⟩, ⟨⟨false,1747⟩,⟨false,2153⟩⟩, ⟨⟨true,452⟩,⟨true,58⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14171361054567⟩,⟨false,14185289700978⟩⟩, [
        ⟨⟨false,14110287862602⟩,⟨false,14124238852932⟩⟩,
        ⟨⟨true,1261215294511⟩,⟨true,1258773870322⟩⟩,
        ⟨⟨false,121640889055⟩,⟨false,121978767605⟩⟩,
        ⟨⟨true,12237384899⟩,⟨true,12193478892⟩⟩, ⟨⟨false,1252148904⟩,⟨false,1257682814⟩⟩,
        ⟨⟨true,131501177⟩,⟨true,130815454⟩⟩, ⟨⟨false,13846108⟩,⟨false,13930438⟩⟩,
        ⟨⟨true,1491143⟩,⟨true,1480552⟩⟩, ⟨⟨false,159507⟩,⟨false,161147⟩⟩,
        ⟨⟨true,17724⟩,⟨true,17146⟩⟩, ⟨⟨false,1719⟩,⟨false,2173⟩⟩, ⟨⟨true,469⟩,⟨true,24⟩⟩], [
        ⟨⟨false,14171361054567⟩,⟨false,14185289700978⟩⟩,
        ⟨⟨true,1267341036359⟩,⟨true,1264896394865⟩⟩,
        ⟨⟨false,122269649879⟩,⟨false,122608398938⟩⟩,
        ⟨⟨true,12303223272⟩,⟨true,12259170695⟩⟩, ⟨⟨false,1259102394⟩,⟨false,1264657687⟩⟩,
        ⟨⟨true,132247735⟩,⟨true,131559095⟩⟩, ⟨⟨false,13926307⟩,⟨false,14011015⟩⟩,
        ⟨⟨true,1499904⟩,⟨true,1489260⟩⟩, ⟨⟨false,160459⟩,⟨false,162101⟩⟩,
        ⟨⟨true,17829⟩,⟨true,17250⟩⟩, ⟨⟨false,1731⟩,⟨false,2185⟩⟩, ⟨⟨true,469⟩,⟨true,27⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14234341240065⟩,⟨false,14248289816558⟩⟩, [
        ⟨⟨false,14173254281215⟩,⟨false,14187225270725⟩⟩,
        ⟨⟨true,1259930191621⟩,⟨true,1257484778261⟩⟩,
        ⟨⟨false,121668274295⟩,⟨false,122006304750⟩⟩,
        ⟨⟨true,12236777982⟩,⟨true,12192866974⟩⟩, ⟨⟨false,1252162809⟩,⟨false,1257696907⟩⟩,
        ⟨⟨true,131500872⟩,⟨true,130815100⟩⟩, ⟨⟨false,13846095⟩,⟨false,13930473⟩⟩,
        ⟨⟨true,1491159⟩,⟨true,1480520⟩⟩, ⟨⟨false,159491⟩,⟨false,161179⟩⟩,
        ⟨⟨true,17740⟩,⟨true,17114⟩⟩, ⟨⟨false,1703⟩,⟨false,2205⟩⟩, ⟨⟨true,485⟩,⟨false,8⟩⟩], [
        ⟨⟨false,14234341240065⟩,⟨false,14248289816558⟩⟩,
        ⟨⟨true,1266055628317⟩,⟨true,1263606998461⟩⟩,
        ⟨⟨false,122297042121⟩,⟨false,122635943085⟩⟩,
        ⟨⟨true,12302616191⟩,⟨true,12258558609⟩⟩, ⟨⟨false,1259116302⟩,⟨false,1264671783⟩⟩,
        ⟨⟨true,132247430⟩,⟨true,131558741⟩⟩, ⟨⟨false,13926294⟩,⟨false,14011050⟩⟩,
        ⟨⟨true,1499920⟩,⟨true,1489228⟩⟩, ⟨⟨false,160443⟩,⟨false,162133⟩⟩,
        ⟨⟨true,17845⟩,⟨true,17218⟩⟩, ⟨⟨false,1715⟩,⟨false,2217⟩⟩, ⟨⟨true,485⟩,⟨false,5⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14271102305945⟩,⟨false,14285068502101⟩⟩, [
        ⟨⟨false,14209991883239⟩,⟨false,14223980562555⟩⟩,
        ⟨⟨true,1258629177523⟩,⟨true,1256181003128⟩⟩,
        ⟨⟨false,121715027295⟩,⟨false,122053235326⟩⟩,
        ⟨⟨true,12235073505⟩,⟨true,12191153331⟩⟩, ⟨⟨false,1252225795⟩,⟨false,1257760373⟩⟩,
        ⟨⟨true,131498538⟩,⟨true,130812698⟩⟩, ⟨⟨false,13846161⟩,⟨false,13930588⟩⟩,
        ⟨⟨true,1491175⟩,⟨true,1480488⟩⟩, ⟨⟨false,159475⟩,⟨false,161211⟩⟩,
        ⟨⟨true,17756⟩,⟨true,17082⟩⟩, ⟨⟨false,1687⟩,⟨false,2237⟩⟩, ⟨⟨true,501⟩,⟨false,40⟩⟩], [
        ⟨⟨false,14271102305945⟩,⟨false,14285068502101⟩⟩,
        ⟨⟨true,1264753758863⟩,⟨true,1262302369036⟩⟩,
        ⟨⟨false,122343826735⟩,⟨false,122682905291⟩⟩,
        ⟨⟨true,12300910531⟩,⟨true,12256843782⟩⟩, ⟨⟨false,1259179331⟩,⟨false,1264735294⟩⟩,
        ⟨⟨true,132245094⟩,⟨true,131556336⟩⟩, ⟨⟨false,13926360⟩,⟨false,14011165⟩⟩,
        ⟨⟨true,1499936⟩,⟨true,1489196⟩⟩, ⟨⟨false,160427⟩,⟨false,162165⟩⟩,
        ⟨⟨true,17861⟩,⟨true,17186⟩⟩, ⟨⟨false,1699⟩,⟨false,2249⟩⟩, ⟨⟨true,501⟩,⟨false,37⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14292372973098⟩,⟨false,14306352924862⟩⟩, [
        ⟨⟨false,14231235179438⟩,⟨false,14245237668726⟩⟩,
        ⟨⟨true,1257556424846⟩,⟨true,1255106296953⟩⟩,
        ⟨⟨false,121769593711⟩,⟨false,122107971697⟩⟩,
        ⟨⟨true,12232277608⟩,⟨true,12188345263⟩⟩, ⟨⟨false,1252370068⟩,⟨false,1257905486⟩⟩,
        ⟨⟨true,131491061⟩,⟨true,130805123⟩⟩, ⟨⟨false,13846528⟩,⟨false,13931006⟩⟩,
        ⟨⟨true,1491179⟩,⟨true,1480444⟩⟩, ⟨⟨false,159459⟩,⟨false,161243⟩⟩,
        ⟨⟨true,17772⟩,⟨true,17050⟩⟩, ⟨⟨false,1671⟩,⟨false,2269⟩⟩, ⟨⟨true,517⟩,⟨false,72⟩⟩], [
        ⟨⟨false,14292372973098⟩,⟨false,14306352924862⟩⟩,
        ⟨⟨true,1263679603802⟩,⟨true,1261226261390⟩⟩,
        ⟨⟨false,122398465525⟩,⟨false,122737714078⟩⟩,
        ⟨⟨true,12298110872⟩,⟨true,12254031947⟩⟩, ⟨⟨false,1259323800⟩,⟨false,1264880601⟩⟩,
        ⟨⟨true,132237607⟩,⟨true,131548752⟩⟩, ⟨⟨false,13926729⟩,⟨false,14011584⟩⟩,
        ⟨⟨true,1499940⟩,⟨true,1489152⟩⟩, ⟨⟨false,160411⟩,⟨false,162197⟩⟩,
        ⟨⟨true,17877⟩,⟨true,17154⟩⟩, ⟨⟨false,1683⟩,⟨false,2281⟩⟩, ⟨⟨true,517⟩,⟨false,69⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14304573623525⟩,⟨false,14318563563069⟩⟩, [
        ⟨⟨false,14243409387815⟩,⟨false,14257421900420⟩⟩,
        ⟨⟨true,1256757043516⟩,⟨true,1254305504491⟩⟩,
        ⟨⟨false,121822310086⟩,⟨false,122160836011⟩⟩,
        ⟨⟨true,12228785912⟩,⟨true,12184840130⟩⟩, ⟨⟨false,1252602339⟩,⟨false,1258138916⟩⟩,
        ⟨⟨true,131475564⟩,⟨true,130789489⟩⟩, ⟨⟨false,13847546⟩,⟨false,13932077⟩⟩,
        ⟨⟨true,1491134⟩,⟨true,1480349⟩⟩, ⟨⟨false,159443⟩,⟨false,161275⟩⟩,
        ⟨⟨true,17788⟩,⟨true,17018⟩⟩, ⟨⟨false,1655⟩,⟨false,2301⟩⟩, ⟨⟨true,533⟩,⟨false,104⟩⟩], [
        ⟨⟨false,14304573623525⟩,⟨false,14318563563069⟩⟩,
        ⟨⟨true,1262878471024⟩,⟨true,1260423718074⟩⟩,
        ⟨⟨false,122451298414⟩,⟨false,122790694994⟩⟩,
        ⟨⟨true,12294611392⟩,⟨true,12250519015⟩⟩, ⟨⟨false,1259556594⟩,⟨false,1265114555⟩⟩,
        ⟨⟨true,132222076⟩,⟨true,131533083⟩⟩, ⟨⟨false,13927748⟩,⟨false,14012657⟩⟩,
        ⟨⟨true,1499894⟩,⟨true,1489057⟩⟩, ⟨⟨false,160395⟩,⟨false,162229⟩⟩,
        ⟨⟨true,17893⟩,⟨true,17122⟩⟩, ⟨⟨false,1667⟩,⟨false,2313⟩⟩, ⟨⟨true,533⟩,⟨false,101⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14311510975192⟩,⟨false,14325507818125⟩⟩, [
        ⟨⟨false,14250323966701⟩,⟨false,14264343402418⟩⟩,
        ⟨⟨true,1256197628837⟩,⟨true,1253745075546⟩⟩,
        ⟨⟨false,121867699670⟩,⟨false,122206346957⟩⟩,
        ⟨⟨true,12225092435⟩,⟨true,12181133416⟩⟩, ⟨⟨false,1252903755⟩,⟨false,1258441705⟩⟩,
        ⟨⟨true,131450916⟩,⟨true,130764663⟩⟩, ⟨⟨false,13849546⟩,⟨false,13934139⟩⟩,
        ⟨⟨true,1490989⟩,⟨true,1480156⟩⟩, ⟨⟨false,159432⟩,⟨false,161312⟩⟩,
        ⟨⟨true,17804⟩,⟨true,16986⟩⟩, ⟨⟨false,1639⟩,⟨false,2333⟩⟩, ⟨⟨true,549⟩,⟨false,136⟩⟩], [
        ⟨⟨false,14311510975192⟩,⟨false,14325507818125⟩⟩,
        ⟨⟨true,1262317203191⟩,⟨true,1259861436001⟩⟩,
        ⟨⟨false,122496839229⟩,⟨false,122836357316⟩⟩,
        ⟨⟨true,12290905541⟩,⟨true,12246799902⟩⟩, ⟨⟨false,1259859026⟩,⟨false,1265418363⟩⟩,
        ⟨⟨true,132197342⟩,⟨true,131508171⟩⟩, ⟨⟨false,13929757⟩,⟨false,14014724⟩⟩,
        ⟨⟨true,1499749⟩,⟨true,1488864⟩⟩, ⟨⟨false,160384⟩,⟨false,162266⟩⟩,
        ⟨⟨true,17909⟩,⟨true,17090⟩⟩, ⟨⟨false,1651⟩,⟨false,2345⟩⟩, ⟨⟨true,549⟩,⟨false,133⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14315421304101⟩,⟨false,14329422746095⟩⟩, [
        ⟨⟨false,14254216168747⟩,⟨false,14268240212247⟩⟩,
        ⟨⟨true,1255823107999⟩,⟨true,1253369839651⟩⟩,
        ⟨⟨false,121903812036⟩,⟨false,122242555117⟩⟩,
        ⟨⟨true,12221603227⟩,⟨true,12177632118⟩⟩, ⟨⟨false,1253241578⟩,⟨false,1258780996⟩⟩,
        ⟨⟨true,131418158⟩,⟨true,130731697⟩⟩, ⟨⟨false,13852710⟩,⟨false,13937369⟩⟩,
        ⟨⟨true,1490703⟩,⟨true,1479819⟩⟩, ⟨⟨false,159438⟩,⟨false,161367⟩⟩,
        ⟨⟨true,17820⟩,⟨true,16954⟩⟩, ⟨⟨false,1623⟩,⟨false,2365⟩⟩, ⟨⟨true,565⟩,⟨false,168⟩⟩], [
        ⟨⟨false,14315421304101⟩,⟨false,14329422746095⟩⟩,
        ⟨⟨true,1261940930852⟩,⟨true,1259484448133⟩⟩,
        ⟨⟨false,122533121181⟩,⟨false,122872735247⟩⟩,
        ⟨⟨true,12287399879⟩,⟨true,12243282117⟩⟩, ⟨⟨false,1260198449⟩,⟨false,1265759258⟩⟩,
        ⟨⟨true,132164429⟩,⟨true,131475046⟩⟩, ⟨⟨false,13932935⟩,⟨false,14017969⟩⟩,
        ⟨⟨true,1499461⟩,⟨true,1488527⟩⟩, ⟨⟨false,160391⟩,⟨false,162321⟩⟩,
        ⟨⟨true,17925⟩,⟨true,17058⟩⟩, ⟨⟨false,1635⟩,⟨false,2377⟩⟩, ⟨⟨true,565⟩,⟨false,165⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14317606255184⟩,⟨false,14331610672445⟩⟩, [
        ⟨⟨false,14256387510251⟩,⟨false,14270414531032⟩⟩,
        ⟨⟨true,1255580742204⟩,⟨true,1253126980693⟩⟩,
        ⟨⟨false,121930907057⟩,⟨false,122269723612⟩⟩,
        ⟨⟨true,12218569485⟩,⟨true,12174587967⟩⟩, ⟨⟨false,1253581770⟩,⟨false,1259122637⟩⟩,
        ⟨⟨true,131379969⟩,⟨true,130693275⟩⟩, ⟨⟨false,13856986⟩,⟨false,13941714⟩⟩,
        ⟨⟨true,1490242⟩,⟨true,1479308⟩⟩, ⟨⟨false,159469⟩,⟨false,161446⟩⟩,
        ⟨⟨true,17836⟩,⟨true,16922⟩⟩, ⟨⟨false,1607⟩,⟨false,2397⟩⟩, ⟨⟨true,581⟩,⟨false,200⟩⟩], [
        ⟨⟨false,14317606255184⟩,⟨false,14331610672445⟩⟩,
        ⟨⟨true,1261697041194⟩,⟨true,1259240064494⟩⟩,
        ⟨⟨false,122560387096⟩,⟨false,122900074848⟩⟩,
        ⟨⟨true,12284346943⟩,⟨true,12240218732⟩⟩, ⟨⟨false,1260540800⟩,⟨false,1266103064⟩⟩,
        ⟨⟨true,132125996⟩,⟨true,131436379⟩⟩, ⟨⟨false,13937237⟩,⟨false,14022343⟩⟩,
        ⟨⟨true,1498998⟩,⟨true,1488011⟩⟩, ⟨⟨false,160422⟩,⟨false,162400⟩⟩,
        ⟨⟨true,17941⟩,⟨true,17026⟩⟩, ⟨⟨false,1619⟩,⟨false,2409⟩⟩, ⟨⟨true,581⟩,⟨false,197⟩⟩,
        ⟨⟨true,247⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,107987749156⟩,⟨true,98170681051⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,107987749156⟩,⟨true,98170681051⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z50B1
