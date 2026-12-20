import Discharge.CalEarly.P3Z86D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z86B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z86D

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

private def midA : Iv := ⟨⟨false,22686920894471⟩,⟨false,22688959736993⟩⟩
private def halfA : Iv := ⟨⟨false,4015156784402⟩,⟨false,4015220094417⟩⟩
private def midB : Iv := ⟨⟨false,30737066453644⟩,⟨false,30738117529914⟩⟩
private def halfB : Iv := ⟨⟨false,4033937698502⟩,⟨false,4034988774772⟩⟩
private def midDiff : Iv := ⟨⟨true,8050145559176⟩,⟨true,8049157792917⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140757177118⟩,⟨true,4140700479075⟩⟩,
    ⟨⟨false,132048894963⟩,⟨false,132049821590⟩⟩, ⟨⟨false,1179837877⟩,⟨false,1179928763⟩⟩,
    ⟨⟨true,13613409⟩,⟨true,13613278⟩⟩, ⟨⟨true,1047912⟩,⟨true,1047819⟩⟩,
    ⟨⟨false,10893⟩,⟨false,10897⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140702472244⟩,⟨false,4140755219801⟩⟩,
    ⟨⟨false,128041027061⟩,⟨false,128077044726⟩⟩, ⟨⟨false,1386064808⟩,⟨false,1386736200⟩⟩,
    ⟨⟨true,11158053⟩,⟨true,11145321⟩⟩, ⟨⟨true,1179672⟩,⟨true,1178393⟩⟩,
    ⟨⟨false,4060⟩,⟨false,4084⟩⟩, ⟨⟨false,1709⟩,⟨false,1718⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1841050553476⟩,⟨false,1841656965283⟩⟩, [
        ⟨⟨false,1829483747582⟩,⟨false,1830096391919⟩⟩,
        ⟨⟨true,205331891401⟩,⟨true,205161709315⟩⟩,
        ⟨⟨false,23038842110⟩,⟨false,23069582039⟩⟩, ⟨⟨true,2595487967⟩,⟨true,2590697061⟩⟩,
        ⟨⟨false,291714751⟩,⟨false,292407485⟩⟩, ⟨⟨true,32986908⟩,⟨true,32891152⟩⟩,
        ⟨⟨false,3713381⟩,⟨false,3726252⟩⟩, ⟨⟨true,421491⟩,⟨true,419768⟩⟩,
        ⟨⟨false,47499⟩,⟨false,47751⟩⟩, ⟨⟨true,5435⟩,⟨true,5362⟩⟩,
        ⟨⟨false,586⟩,⟨false,639⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1841050553476⟩,⟨false,1841656965283⟩⟩,
        ⟨⟨true,206632548087⟩,⟨true,206462396511⟩⟩,
        ⟨⟨false,23185301792⟩,⟨false,23216115247⟩⟩, ⟨⟨true,2612018723⟩,⟨true,2607210690⟩⟩,
        ⟨⟨false,293579149⟩,⟨false,294274833⟩⟩, ⟨⟨true,33198123⟩,⟨true,33101913⟩⟩,
        ⟨⟨false,3737240⟩,⟨false,3750175⟩⟩, ⟨⟨true,424201⟩,⟨true,422471⟩⟩,
        ⟨⟨false,47805⟩,⟨false,48055⟩⟩, ⟨⟨true,5470⟩,⟨true,5397⟩⟩,
        ⟨⟨false,590⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3180358131846⟩,⟨false,3181354747725⟩⟩, [
        ⟨⟨false,3162406387898⟩,⟨false,3163413702789⟩⟩,
        ⟨⟨true,335564045142⟩,⟨true,335281461767⟩⟩,
        ⟨⟨false,35764377011⟩,⟨false,35813502752⟩⟩, ⟨⟨true,3844825589⟩,⟨true,3837492284⟩⟩,
        ⟨⟨false,414089152⟩,⟨false,415105839⟩⟩, ⟨⟨true,45058622⟩,⟨true,44923505⟩⟩,
        ⟨⟨false,4898490⟩,⟨false,4916021⟩⟩, ⟨⟨true,538969⟩,⟨true,536677⟩⟩,
        ⟨⟨false,59034⟩,⟨false,59387⟩⟩, ⟨⟨true,6608⟩,⟨true,6482⟩⟩,
        ⟨⟨false,675⟩,⟨false,776⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3180358131846⟩,⟨false,3181354747725⟩⟩,
        ⟨⟨true,337490211104⟩,⟨true,337207723470⟩⟩,
        ⟨⟨false,35972238031⟩,⟨false,36021468251⟩⟩, ⟨⟨true,3867400427⟩,⟨true,3860043194⟩⟩,
        ⟨⟨false,416548194⟩,⟨false,417568876⟩⟩, ⟨⟨true,45328647⟩,⟨true,45192935⟩⟩,
        ⟨⟨false,4928146⟩,⟨false,4945757⟩⟩, ⟨⟨true,542253⟩,⟨true,539957⟩⟩,
        ⟨⟨false,59399⟩,⟨false,59747⟩⟩, ⟨⟨true,6653⟩,⟨true,6521⟩⟩,
        ⟨⟨false,679⟩,⟨false,783⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4146581832599⟩,⟨false,4147823249718⟩⟩, [
        ⟨⟨false,4125292711718⟩,⟨false,4126547841981⟩⟩,
        ⟨⟨true,415584359221⟩,⟨true,415227863197⟩⟩,
        ⟨⟨false,42419116184⟩,⟨false,42478953559⟩⟩, ⟨⟨true,4401446633⟩,⟨true,4392828898⟩⟩,
        ⟨⟨false,460546732⟩,⟨false,461704413⟩⟩, ⟨⟨true,48969274⟩,⟨true,48819421⟩⟩,
        ⟨⟨false,5225963⟩,⟨false,5245011⟩⟩, ⟨⟨true,566723⟩,⟨true,564254⟩⟩,
        ⟨⟨false,61340⟩,⟨false,61755⟩⟩, ⟨⟨true,6832⟩,⟨true,6654⟩⟩,
        ⟨⟨false,667⟩,⟨false,817⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4146581832599⟩,⟨false,4147823249718⟩⟩,
        ⟨⟨true,417788975391⟩,⟨true,417432630199⟩⟩,
        ⟨⟨false,42650276177⟩,⟨false,42710230273⟩⟩, ⟨⟨true,4425977808⟩,⟨true,4417333678⟩⟩,
        ⟨⟨false,463170009⟩,⟨false,464332031⟩⟩, ⟨⟨true,49253175⟩,⟨true,49102690⟩⟩,
        ⟨⟨false,5256787⟩,⟨false,5275920⟩⟩, ⟨⟨true,570106⟩,⟨true,567633⟩⟩,
        ⟨⟨false,61713⟩,⟨false,62123⟩⟩, ⟨⟨true,6878⟩,⟨true,6695⟩⟩,
        ⟨⟨false,672⟩,⟨false,824⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4837867882899⟩,⟨false,4839258214777⟩⟩, [
        ⟨⟨false,4814956518870⟩,⟨false,4816362473975⟩⟩,
        ⟨⟨true,462782516704⟩,⟨true,462377497585⟩⟩,
        ⟨⟨false,45654813065⟩,⟨false,45720685536⟩⟩, ⟨⟨true,4624936470⟩,⟨true,4615710899⟩⟩,
        ⟨⟨false,475955299⟩,⟨false,477168714⟩⟩, ⟨⟨true,50043155⟩,⟨true,49888428⟩⟩,
        ⟨⟨false,5300370⟩,⟨false,5319856⟩⟩, ⟨⟨true,571978⟩,⟨true,569432⟩⟩,
        ⟨⟨false,61681⟩,⟨false,62147⟩⟩, ⟨⟨true,6881⟩,⟨true,6655⟩⟩,
        ⟨⟨false,651⟩,⟨false,849⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4837867882899⟩,⟨false,4839258214777⟩⟩,
        ⟨⟨true,465098842437⟩,⟨true,464694008863⟩⟩,
        ⟨⟨false,45893698356⟩,⟨false,45959692037⟩⟩, ⟨⟨true,4650004417⟩,⟨true,4640751657⟩⟩,
        ⟨⟨false,478615890⟩,⟨false,479833734⟩⟩, ⟨⟨true,50329673⟩,⟨true,50174305⟩⟩,
        ⟨⟨false,5331375⟩,⟨false,5350951⟩⟩, ⟨⟨true,575373⟩,⟨true,572823⟩⟩,
        ⟨⟨false,62055⟩,⟨false,62516⟩⟩, ⟨⟨true,6927⟩,⟨true,6696⟩⟩,
        ⟨⟨false,656⟩,⟨false,856⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5328347141316⟩,⟨false,5329824544179⟩⟩, [
        ⟨⟨false,5304725025668⟩,⟨false,5306219172501⟩⟩,
        ⟨⟨true,489083115659⟩,⟨true,488646223714⟩⟩,
        ⟨⟨false,47072521577⟩,⟨false,47141634567⟩⟩, ⟨⟨true,4702174609⟩,⟨true,4692687473⟩⟩,
        ⟨⟨false,480159282⟩,⟨false,481391853⟩⟩, ⟨⟨true,50275381⟩,⟨true,50119296⟩⟩,
        ⟨⟨false,5313101⟩,⟨false,5332710⟩⟩, ⟨⟨true,572714⟩,⟨true,570114⟩⟩,
        ⟨⟨false,61696⟩,⟨false,62211⟩⟩, ⟨⟨true,6913⟩,⟨true,6639⟩⟩,
        ⟨⟨false,635⟩,⟨false,881⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5328347141316⟩,⟨false,5329824544179⟩⟩,
        ⟨⟨true,491438015256⟩,⟨true,491001326317⟩⟩,
        ⟨⟨false,47313514498⟩,⟨false,47382750191⟩⟩, ⟨⟨true,4727358527⟩,⟨true,4717843985⟩⟩,
        ⟨⟨false,482826260⟩,⟨false,484063288⟩⟩, ⟨⟨true,50562256⟩,⟨true,50405526⟩⟩,
        ⟨⟨false,5344125⟩,⟨false,5363825⟩⟩, ⟨⟨true,576110⟩,⟨true,573508⟩⟩,
        ⟨⟨false,62070⟩,⟨false,62580⟩⟩, ⟨⟨true,6959⟩,⟨true,6680⟩⟩,
        ⟨⟨false,640⟩,⟨false,888⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5673464056144⟩,⟨false,5674989663075⟩⟩, [
        ⟨⟨false,5649577971647⟩,⟨false,5651120912410⟩⟩,
        ⟨⟨true,502496448076⟩,⟨true,502038546725⟩⟩,
        ⟨⟨false,47598852915⟩,⟨false,47669577356⟩⟩, ⟨⟨true,4723192734⟩,⟨true,4713608905⟩⟩,
        ⟨⟨false,480999799⟩,⟨false,482237653⟩⟩, ⟨⟨true,50309773⟩,⟨true,50153384⟩⟩,
        ⟨⟨false,5314476⟩,⟨false,5334142⟩⟩, ⟨⟨true,572798⟩,⟨true,570147⟩⟩,
        ⟨⟨false,61680⟩,⟨false,62243⟩⟩, ⟨⟨true,6945⟩,⟨true,6623⟩⟩,
        ⟨⟨false,619⟩,⟨false,913⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5673464056144⟩,⟨false,5674989663075⟩⟩,
        ⟨⟨true,504861833480⟩,⟨true,504404141826⟩⟩,
        ⟨⟨false,47840267374⟩,⟨false,47911114946⟩⟩, ⟨⟨true,4748393801⟩,⟨true,4738782523⟩⟩,
        ⟨⟨false,483667478⟩,⟨false,484909789⟩⟩, ⟨⟨true,50596676⟩,⟨true,50439644⟩⟩,
        ⟨⟨false,5345501⟩,⟨false,5365260⟩⟩, ⟨⟨true,576194⟩,⟨true,573542⟩⟩,
        ⟨⟨false,62054⟩,⟨false,62612⟩⟩, ⟨⟨true,6991⟩,⟨true,6664⟩⟩,
        ⟨⟨false,624⟩,⟨false,920⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5914285185753⟩,⟨false,5915835326095⟩⟩, [
        ⟨⟨false,5890327449668⟩,⟨false,5891895179154⟩⟩,
        ⟨⟨true,508280248754⟩,⟨true,507808408048⟩⟩,
        ⟨⟨false,47741531418⟩,⟨false,47812947128⟩⟩, ⟨⟨true,4726847316⟩,⟨true,4717236644⟩⟩,
        ⟨⟨false,481094270⟩,⟨false,482333111⟩⟩, ⟨⟨true,50312337⟩,⟨true,50155875⟩⟩,
        ⟨⟨false,5314519⟩,⟨false,5334234⟩⟩, ⟨⟨true,572830⟩,⟨true,570131⟩⟩,
        ⟨⟨false,61664⟩,⟨false,62275⟩⟩, ⟨⟨true,6977⟩,⟨true,6607⟩⟩,
        ⟨⟨false,603⟩,⟨false,945⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5914285185753⟩,⟨false,5915835326095⟩⟩,
        ⟨⟨true,510647454271⟩,⟨true,510175824811⟩⟩,
        ⟨⟨false,47982993322⟩,⟨false,48054532255⟩⟩, ⟨⟨true,4752049651⟩,⟨true,4742411525⟩⟩,
        ⟨⟨false,483761981⟩,⟨false,485005278⟩⟩, ⟨⟨true,50599241⟩,⟨true,50442136⟩⟩,
        ⟨⟨false,5345544⟩,⟨false,5365352⟩⟩, ⟨⟨true,576226⟩,⟨true,573526⟩⟩,
        ⟨⟨false,62038⟩,⟨false,62644⟩⟩, ⟨⟨true,7023⟩,⟨true,6648⟩⟩,
        ⟨⟨false,608⟩,⟨false,952⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6080935323534⟩,⟨false,6082496149563⟩⟩, [
        ⟨⟨false,6056969180007⟩,⟨false,6058547655755⟩⟩,
        ⟨⟨true,509794286318⟩,⟨true,509313111313⟩⟩,
        ⟨⟨false,47758188235⟩,⟨false,47829797636⟩⟩, ⟨⟨true,4727054941⟩,⟨true,4717440714⟩⟩,
        ⟨⟨false,481096902⟩,⟨false,482335842⟩⟩, ⟨⟨true,50312401⟩,⟨true,50155890⟩⟩,
        ⟨⟨false,5314503⟩,⟨false,5334266⟩⟩, ⟨⟨true,572862⟩,⟨true,570115⟩⟩,
        ⟨⟨false,61648⟩,⟨false,62307⟩⟩, ⟨⟨true,7009⟩,⟨true,6591⟩⟩,
        ⟨⟨false,587⟩,⟨false,977⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6080935323534⟩,⟨false,6082496149563⟩⟩,
        ⟨⟨true,512161594752⟩,⟨true,511680631015⟩⟩,
        ⟨⟨false,47999651472⟩,⟨false,48071384106⟩⟩, ⟨⟨true,4752257295⟩,⟨true,4742615613⟩⟩,
        ⟨⟨false,483764613⟩,⟨false,485008009⟩⟩, ⟨⟨true,50599305⟩,⟨true,50442151⟩⟩,
        ⟨⟨false,5345528⟩,⟨false,5365384⟩⟩, ⟨⟨true,576258⟩,⟨true,573510⟩⟩,
        ⟨⟨false,62022⟩,⟨false,62676⟩⟩, ⟨⟨true,7055⟩,⟨true,6632⟩⟩,
        ⟨⟨false,592⟩,⟨false,984⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6195299867132⟩,⟨false,6196867983888⟩⟩, [
        ⟨⟨false,6171330619169⟩,⟨false,6172916415729⟩⟩,
        ⟨⟨true,509117335243⟩,⟨true,508629826999⟩⟩,
        ⟨⟨false,47764324629⟩,⟨false,47836018502⟩⟩, ⟨⟨true,4726992217⟩,⟨true,4717376716⟩⟩,
        ⟨⟨false,481097571⟩,⟨false,482336573⟩⟩, ⟨⟨true,50312414⟩,⟨true,50155855⟩⟩,
        ⟨⟨false,5314487⟩,⟨false,5334298⟩⟩, ⟨⟨true,572879⟩,⟨true,570084⟩⟩,
        ⟨⟨false,61632⟩,⟨false,62339⟩⟩, ⟨⟨true,7026⟩,⟨true,6560⟩⟩,
        ⟨⟨false,571⟩,⟨false,1009⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6195299867132⟩,⟨false,6196867983888⟩⟩,
        ⟨⟨true,511484611847⟩,⟨true,510997315165⟩⟩,
        ⟨⟨false,48005788214⟩,⟨false,48077605322⟩⟩, ⟨⟨true,4752194566⟩,⟨true,4742551611⟩⟩,
        ⟨⟨false,483765282⟩,⟨false,485008740⟩⟩, ⟨⟨true,50599318⟩,⟨true,50442116⟩⟩,
        ⟨⟨false,5345512⟩,⟨false,5365416⟩⟩, ⟨⟨true,576275⟩,⟨true,573479⟩⟩,
        ⟨⟨false,62006⟩,⟨false,62708⟩⟩, ⟨⟨true,7072⟩,⟨true,6601⟩⟩,
        ⟨⟨false,576⟩,⟨false,1016⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6273130514669⟩,⟨false,6274706874142⟩⟩, [
        ⟨⟨false,6249143302205⟩,⟨false,6250737425096⟩⟩,
        ⟨⟨true,507483959488⟩,⟨true,506992091797⟩⟩,
        ⟨⟨false,47800078073⟩,⟨false,47871946243⟩⟩, ⟨⟨true,4726179521⟩,⟨true,4716557952⟩⟩,
        ⟨⟨false,481116653⟩,⟨false,482355874⟩⟩, ⟨⟨true,50311974⟩,⟨true,50155365⟩⟩,
        ⟨⟨false,5314477⟩,⟨false,5334336⟩⟩, ⟨⟨true,572895⟩,⟨true,570052⟩⟩,
        ⟨⟨false,61616⟩,⟨false,62371⟩⟩, ⟨⟨true,7042⟩,⟨true,6528⟩⟩,
        ⟨⟨false,555⟩,⟨false,1041⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6273130514669⟩,⟨false,6274706874142⟩⟩,
        ⟨⟨true,509850827620⟩,⟨true,509359172595⟩⟩,
        ⟨⟨false,48041551257⟩,⟨false,48113542660⟩⟩, ⟨⟨true,4751381638⟩,⟨true,4741732617⟩⟩,
        ⟨⟨false,483784371⟩,⟨false,485028044⟩⟩, ⟨⟨true,50598878⟩,⟨true,50441626⟩⟩,
        ⟨⟨false,5345502⟩,⟨false,5365454⟩⟩, ⟨⟨true,576291⟩,⟨true,573447⟩⟩,
        ⟨⟨false,61990⟩,⟨false,62740⟩⟩, ⟨⟨true,7088⟩,⟨true,6569⟩⟩,
        ⟨⟨false,560⟩,⟨false,1048⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6325658720939⟩,⟨false,6327242874176⟩⟩, [
        ⟨⟨false,6301636636971⟩,⟨false,6303238650700⟩⟩,
        ⟨⟨true,505587415895⟩,⟨true,505092511740⟩⟩,
        ⟨⟨false,47869595357⟩,⟨false,47941672016⟩⟩, ⟨⟨true,4723595360⟩,⟨true,4713962419⟩⟩,
        ⟨⟨false,481213992⟩,⟨false,482453825⟩⟩, ⟨⟨true,50308283⟩,⟨true,50151599⟩⟩,
        ⟨⟨false,5314597⟩,⟨false,5334505⟩⟩, ⟨⟨true,572911⟩,⟨true,570020⟩⟩,
        ⟨⟨false,61600⟩,⟨false,62403⟩⟩, ⟨⟨true,7058⟩,⟨true,6496⟩⟩,
        ⟨⟨false,539⟩,⟨false,1073⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6325658720939⟩,⟨false,6327242874176⟩⟩,
        ⟨⟨true,507952987750⟩,⟨true,507458298039⟩⟩,
        ⟨⟨false,48111117385⟩,⟨false,48183317267⟩⟩, ⟨⟨true,4748795613⟩,⟨true,4739135219⟩⟩,
        ⟨⟨false,483881781⟩,⟨false,485126068⟩⟩, ⟨⟨true,50595183⟩,⟨true,50437857⟩⟩,
        ⟨⟨false,5345622⟩,⟨false,5365623⟩⟩, ⟨⟨true,576307⟩,⟨true,573415⟩⟩,
        ⟨⟨false,61974⟩,⟨false,62772⟩⟩, ⟨⟨true,7104⟩,⟨true,6537⟩⟩,
        ⟨⟨false,544⟩,⟨false,1080⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6360816155854⟩,⟨false,6362407029487⟩⟩, [
        ⟨⟨false,6336747349094⟩,⟨false,6338356172819⟩⟩,
        ⟨⟨true,503785076324⟩,⟨true,503288035463⟩⟩,
        ⟨⟨false,47962784581⟩,⟨false,48035067208⟩⟩, ⟨⟨true,4718742290⟩,⟨true,4709093925⟩⟩,
        ⟨⟨false,481468493⟩,⟨false,482709420⟩⟩, ⟨⟨true,50294868⟩,⟨true,50138067⟩⟩,
        ⟨⟨false,5315289⟩,⟨false,5335249⟩⟩, ⟨⟨true,572896⟩,⟨true,569957⟩⟩,
        ⟨⟨false,61584⟩,⟨false,62435⟩⟩, ⟨⟨true,7074⟩,⟨true,6464⟩⟩,
        ⟨⟨false,523⟩,⟨false,1105⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6360816155854⟩,⟨false,6362407029487⟩⟩,
        ⟨⟨true,506148215069⟩,⟨true,505651390722⟩⟩,
        ⟨⟨false,48204434222⟩,⟨false,48276840074⟩⟩, ⟨⟨true,4743935801⟩,⟨true,4734259979⟩⟩,
        ⟨⟨false,484136637⟩,⟨false,485382024⟩⟩, ⟨⟨true,50581749⟩,⟨true,50424305⟩⟩,
        ⟨⟨false,5346316⟩,⟨false,5366368⟩⟩, ⟨⟨true,576292⟩,⟨true,573352⟩⟩,
        ⟨⟨false,61958⟩,⟨false,62804⟩⟩, ⟨⟨true,7120⟩,⟨true,6505⟩⟩,
        ⟨⟨false,528⟩,⟨false,1112⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6384152051547⟩,⟨false,6385748391419⟩⟩, [
        ⟨⟨false,6360031238852⟩,⟨false,6361645602175⟩⟩,
        ⟨⟨true,502234326092⟩,⟨true,501735769976⟩⟩,
        ⟨⟨false,48066512771⟩,⟨false,48138980423⟩⟩, ⟨⟨true,4711773847⟩,⟨true,4702107661⟩⟩,
        ⟨⟨false,481938630⟩,⟨false,483181147⟩⟩, ⟨⟨true,50263037⟩,⟨true,50106058⟩⟩,
        ⟨⟨false,5317433⟩,⟨false,5337451⟩⟩, ⟨⟨true,572773⟩,⟨true,569785⟩⟩,
        ⟨⟨false,61570⟩,⟨false,62469⟩⟩, ⟨⟨true,7090⟩,⟨true,6432⟩⟩,
        ⟨⟨false,507⟩,⟨false,1137⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6384152051547⟩,⟨false,6385748391419⟩⟩,
        ⟨⟨true,504593971177⟩,⟨true,504095633557⟩⟩,
        ⟨⟨false,48308398130⟩,⟨false,48380989044⟩⟩, ⟨⟨true,4736951386⟩,⟨true,4727257731⟩⟩,
        ⟨⟨false,484607860⟩,⟨false,485854840⟩⟩, ⟨⟨true,50549844⟩,⟨true,50392222⟩⟩,
        ⟨⟨false,5348464⟩,⟨false,5368576⟩⟩, ⟨⟨true,576169⟩,⟨true,573180⟩⟩,
        ⟨⟨false,61944⟩,⟨false,62838⟩⟩, ⟨⟨true,7136⟩,⟨true,6473⟩⟩,
        ⟨⟨false,512⟩,⟨false,1144⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6399512873321⟩,⟨false,6401113478027⟩⟩, [
        ⟨⟨false,6375340371518⟩,⟨false,6376959054997⟩⟩,
        ⟨⟨true,500979978873⟩,⟨true,500480332379⟩⟩,
        ⟨⟨false,48169581125⟩,⟨false,48242206014⟩⟩, ⟨⟨true,4703280272⟩,⟨true,4693595674⟩⟩,
        ⟨⟨false,482640575⟩,⟨false,483885072⟩⟩, ⟨⟨true,50204882⟩,⟨true,50047657⟩⟩,
        ⟨⟨false,5322244⟩,⟨false,5342329⟩⟩, ⟨⟨true,572395⟩,⟨true,569356⟩⟩,
        ⟨⟨false,61580⟩,⟨false,62527⟩⟩, ⟨⟨true,7106⟩,⟨true,6400⟩⟩,
        ⟨⟨false,491⟩,⟨false,1169⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6399512873321⟩,⟨false,6401113478027⟩⟩,
        ⟨⟨true,503335364351⟩,⟨true,502835938203⟩⟩,
        ⟨⟨false,48411818518⟩,⟨false,48484566747⟩⟩, ⟨⟨true,4728428632⟩,⟨true,4718716543⟩⟩,
        ⟨⟨false,485312230⟩,⟨false,486561195⟩⟩, ⟨⟨true,50491486⟩,⟨true,50333617⟩⟩,
        ⟨⟨false,5353293⟩,⟨false,5373472⟩⟩, ⟨⟨true,575789⟩,⟨true,572750⟩⟩,
        ⟨⟨false,61954⟩,⟨false,62896⟩⟩, ⟨⟨true,7152⟩,⟨true,6441⟩⟩,
        ⟨⟨false,496⟩,⟨false,1176⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6409540244852⟩,⟨false,6411144071927⟩⟩, [
        ⟨⟨false,6385320210739⟩,⟨false,6386942155618⟩⟩,
        ⟨⟨true,500008640203⟩,⟨true,499508196066⟩⟩,
        ⟨⟨false,48264315010⟩,⟨false,48337068701⟩⟩, ⟨⟨true,4694021892⟩,⟨true,4684319603⟩⟩,
        ⟨⟨false,483547271⟩,⟨false,484793998⟩⟩, ⟨⟨true,50115924⟩,⟨true,49958390⟩⟩,
        ⟨⟨false,5330968⟩,⟨false,5351133⟩⟩, ⟨⟨true,571558⟩,⟨true,568466⟩⟩,
        ⟨⟨false,61641⟩,⟨false,62636⟩⟩, ⟨⟨true,7122⟩,⟨true,6368⟩⟩,
        ⟨⟨false,475⟩,⟨false,1201⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6409540244852⟩,⟨false,6411144071927⟩⟩,
        ⟨⟨true,502359380224⟩,⟨true,501859157809⟩⟩,
        ⟨⟨false,48507007335⟩,⟨false,48579884504⟩⟩, ⟨⟨true,4719125607⟩,⟨true,4709395793⟩⟩,
        ⟨⟨false,486223316⟩,⟨false,487474517⟩⟩, ⟨⟨true,50402096⟩,⟨true,50243918⟩⟩,
        ⟨⟨false,5362061⟩,⟨false,5382318⟩⟩, ⟨⟨true,574945⟩,⟨true,571854⟩⟩,
        ⟨⟨false,62015⟩,⟨false,63005⟩⟩, ⟨⟨true,7168⟩,⟨true,6409⟩⟩,
        ⟨⟨false,480⟩,⟨false,1208⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6416031705711⟩,⟨false,6417637904661⟩⟩, [
        ⟨⟨false,6391770410686⟩,⟨false,6393394753285⟩⟩,
        ⟨⟨true,499281134149⟩,⟨true,498780108912⟩⟩,
        ⟨⟨false,48346495440⟩,⟨false,48419351775⟩⟩, ⟨⟨true,4684724363⟩,⟨true,4675005973⟩⟩,
        ⟨⟨false,484600776⟩,⟨false,485849856⟩⟩, ⟨⟨true,49996385⟩,⟨true,49838487⟩⟩,
        ⟨⟨false,5344534⟩,⟨false,5364789⟩⟩, ⟨⟨true,570036⟩,⟨true,566889⟩⟩,
        ⟨⟨false,61795⟩,⟨false,62838⟩⟩, ⟨⟨true,7126⟩,⟨true,6324⟩⟩,
        ⟨⟨false,459⟩,⟨false,1233⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6416031705711⟩,⟨false,6417637904661⟩⟩,
        ⟨⟨true,501627205972⟩,⟨true,501126403282⟩⟩,
        ⟨⟨false,48589716724⟩,⟨false,48662696709⟩⟩, ⟨⟨true,4709768048⟩,⟨true,4700022085⟩⟩,
        ⟨⟨false,487283644⟩,⟨false,488537208⟩⟩, ⟨⟨true,50281779⟩,⟨true,50123237⟩⟩,
        ⟨⟨false,5375716⟩,⟨false,5396062⟩⟩, ⟨⟨true,573410⟩,⟨true,570267⟩⟩,
        ⟨⟨false,62169⟩,⟨false,63207⟩⟩, ⟨⟨true,7172⟩,⟨true,6365⟩⟩,
        ⟨⟨false,464⟩,⟨false,1240⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5118559528814⟩,⟨false,5124723438650⟩⟩, [
        ⟨⟨false,5088336318366⟩,⟨false,5094505208785⟩⟩,
        ⟨⟨true,554085541177⟩,⟨true,552989013979⟩⟩,
        ⟨⟨false,60178691820⟩,⟨false,60345030018⟩⟩, ⟨⟨true,6580976118⟩,⟨true,6557657263⟩⟩,
        ⟨⟨false,715529845⟩,⟨false,718648661⟩⟩, ⟨⟨true,78580190⟩,⟨true,78175797⟩⟩,
        ⟨⟨false,8552115⟩,⟨false,8603442⟩⟩, ⟨⟨true,943171⟩,⟨true,936732⟩⟩,
        ⟨⟨false,102718⟩,⟨false,103542⟩⟩, ⟨⟨true,11400⟩,⟨true,11257⟩⟩,
        ⟨⟨false,1213⟩,⟨false,1278⟩⟩, ⟨⟨true,167⟩,⟨true,110⟩⟩], [
        ⟨⟨false,5118559528814⟩,⟨false,5124723438650⟩⟩,
        ⟨⟨true,557381041716⟩,⟨true,556282454794⟩⟩,
        ⟨⟨false,60538053880⟩,⟨false,60704904589⟩⟩, ⟨⟨true,6620326673⟩,⟨true,6596919968⟩⟩,
        ⟨⟨false,719825065⟩,⟨false,722957024⟩⟩, ⟨⟨true,79052501⟩,⟨true,78646275⟩⟩,
        ⟨⟨false,8603712⟩,⟨false,8655280⟩⟩, ⟨⟨true,948871⟩,⟨true,942397⟩⟩,
        ⟨⟨false,103336⟩,⟨false,104170⟩⟩, ⟨⟨true,11470⟩,⟨true,11329⟩⟩,
        ⟨⟨false,1221⟩,⟨false,1285⟩⟩, ⟨⟨true,167⟩,⟨true,110⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8370578169802⟩,⟨false,8380174671620⟩⟩, [
        ⟨⟨false,8325758274602⟩,⟨false,8335365889876⟩⟩,
        ⟨⟨true,861228675666⟩,⟨true,859549258159⟩⟩,
        ⟨⟨false,89259880308⟩,⟨false,89506319140⟩⟩, ⟨⟨true,9354606347⟩,⟨true,9321279525⟩⟩,
        ⟨⟨false,978619852⟩,⟨false,982923225⟩⟩, ⟨⟨true,103804251⟩,⟨true,103264402⟩⟩,
        ⟨⟨false,10948628⟩,⟨false,11015100⟩⟩, ⟨⟨true,1174150⟩,⟨true,1166016⟩⟩,
        ⟨⟨false,124677⟩,⟨false,125715⟩⟩, ⟨⟨true,13552⟩,⟨true,13345⟩⟩,
        ⟨⟨false,1391⟩,⟨false,1510⟩⟩, ⟨⟨true,212⟩,⟨true,103⟩⟩], [
        ⟨⟨false,8370578169802⟩,⟨false,8380174671620⟩⟩,
        ⟨⟨true,865911945529⟩,⟨true,864229850656⟩⟩,
        ⟨⟨false,89751296772⟩,⟨false,89998422995⟩⟩, ⟨⟨true,9406577806⟩,⟨true,9373135213⟩⟩,
        ⟨⟨false,984117997⟩,⟨false,988438264⟩⟩, ⟨⟨true,104392124⟩,⟨true,103849976⟩⟩,
        ⟨⟨false,11011251⟩,⟨false,11078026⟩⟩, ⟨⟨true,1180912⟩,⟨true,1172740⟩⟩,
        ⟨⟨false,125397⟩,⟨false,126446⟩⟩, ⟨⟨true,13634⟩,⟨true,13425⟩⟩,
        ⟨⟨false,1400⟩,⟨false,1518⟩⟩, ⟨⟨true,212⟩,⟨true,103⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10419409659183⟩,⟨false,10430864234387⟩⟩, [
        ⟨⟨false,10367912777466⟩,⟨false,10379383244382⟩⟩,
        ⟨⟨true,1026184654237⟩,⟨true,1024201227956⟩⟩,
        ⟨⟨false,102568485226⟩,⟨false,102852175555⟩⟩,
        ⟨⟨true,10437043453⟩,⟨true,10399650644⟩⟩, ⟨⟨false,1066209766⟩,⟨false,1070930167⟩⟩,
        ⟨⟨true,110976704⟩,⟨true,110395669⟩⟩, ⟨⟨false,11530559⟩,⟨false,11601022⟩⟩,
        ⟨⟨true,1222137⟩,⟨true,1213598⟩⟩, ⟨⟨false,128555⟩,⟨false,129673⟩⟩,
        ⟨⟨true,13901⟩,⟨true,13642⟩⟩, ⟨⟨false,1392⟩,⟨false,1560⟩⟩, ⟨⟨true,244⟩,⟨true,87⟩⟩], [
        ⟨⟨false,10419409659183⟩,⟨false,10430864234387⟩⟩,
        ⟨⟨true,1031409089325⟩,⟨true,1029422847673⟩⟩,
        ⟨⟨false,103103846544⟩,⟨false,103388278933⟩⟩,
        ⟨⟨true,10492600838⟩,⟨true,10455084202⟩⟩, ⟨⟨false,1071999885⟩,⟨false,1076738140⟩⟩,
        ⟨⟨true,111588562⟩,⟨true,111005125⟩⟩, ⟨⟨false,11595142⟩,⟨false,11665915⟩⟩,
        ⟨⟨true,1229060⟩,⟨true,1220482⟩⟩, ⟨⟨false,129287⟩,⟨false,130417⟩⟩,
        ⟨⟨true,13985⟩,⟨true,13723⟩⟩, ⟨⟨false,1401⟩,⟨false,1568⟩⟩, ⟨⟨true,244⟩,⟨true,87⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11699402084454⟩,⟨false,11711827316703⟩⟩, [
        ⟨⟨false,11645063584171⟩,⟨false,11657507783236⟩⟩,
        ⟨⟨true,1111245054553⟩,⟨true,1109105598868⟩⟩,
        ⟨⟨false,108233928508⟩,⟨false,108534270994⟩⟩,
        ⟨⟨true,10818005823⟩,⟨true,10779069756⟩⟩, ⟨⟨false,1091710077⟩,⟨false,1096563678⟩⟩,
        ⟨⟨true,112707493⟩,⟨true,112115413⟩⟩, ⟨⟨false,11646910⟩,⟨false,11718293⟩⟩,
        ⟨⟨true,1230124⟩,⟨true,1221477⟩⟩, ⟨⟨false,129067⟩,⟨false,130243⟩⟩,
        ⟨⟨true,13962⟩,⟨true,13654⟩⟩, ⟨⟨false,1376⟩,⟨false,1592⟩⟩, ⟨⟨true,276⟩,⟨true,71⟩⟩], [
        ⟨⟨false,11699402084454⟩,⟨false,11711827316703⟩⟩,
        ⟨⟨true,1116659805000⟩,⟨true,1114517524965⟩⟩,
        ⟨⟨false,108782080171⟩,⟨false,109083180094⟩⟩,
        ⟨⟨true,10874427858⟩,⟨true,10835365907⟩⟩, ⟨⟨false,1097558563⟩,⟨false,1102430232⟩⟩,
        ⟨⟨true,113323336⟩,⟨true,112728831⟩⟩, ⟨⟨false,11711762⟩,⟨false,11783458⟩⟩,
        ⟨⟨true,1237070⟩,⟨true,1228381⟩⟩, ⟨⟨false,129801⟩,⟨false,130987⟩⟩,
        ⟨⟨true,14046⟩,⟨true,13735⟩⟩, ⟨⟨false,1385⟩,⟨false,1600⟩⟩, ⟨⟨true,276⟩,⟨true,71⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12492371620302⟩,⟨false,12505280432995⟩⟩, [
        ⟨⟨false,12436942127291⟩,⟨false,12449871612634⟩⟩,
        ⟨⟨true,1152701093282⟩,⟨true,1150482717004⟩⟩,
        ⟨⟨false,110409148918⟩,⟨false,110716543274⟩⟩,
        ⟨⟨true,10933565264⟩,⟨true,10894098090⟩⟩, ⟨⟨false,1097827479⟩,⟨false,1102718019⟩⟩,
        ⟨⟨true,113037064⟩,⟨true,112442500⟩⟩, ⟨⟨false,11664475⟩,⟨false,11736049⟩⟩,
        ⟨⟨true,1231108⟩,⟨true,1222403⟩⟩, ⟨⟨false,129095⟩,⟨false,130319⟩⟩,
        ⟨⟨true,13994⟩,⟨true,13638⟩⟩, ⟨⟨false,1360⟩,⟨false,1624⟩⟩, ⟨⟨true,308⟩,⟨true,55⟩⟩], [
        ⟨⟨false,12492371620302⟩,⟨false,12505280432995⟩⟩,
        ⟨⟨true,1158173526375⟩,⟨true,1155952336223⟩⟩,
        ⟨⟨false,110960368815⟩,⟨false,111268524411⟩⟩,
        ⟨⟨true,10990151803⟩,⟨true,10950558304⟩⟩, ⟨⟨false,1103684783⟩,⟨false,1108593430⟩⟩,
        ⟨⟨true,113653385⟩,⟨true,113056396⟩⟩, ⟨⟨false,11729354⟩,⟨false,11801238⟩⟩,
        ⟨⟨true,1238054⟩,⟨true,1229309⟩⟩, ⟨⟨false,129829⟩,⟨false,131063⟩⟩,
        ⟨⟨true,14078⟩,⟨true,13719⟩⟩, ⟨⟨false,1369⟩,⟨false,1632⟩⟩, ⟨⟨true,308⟩,⟨true,55⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12979511348623⟩,⟨false,12992644931384⟩⟩, [
        ⟨⟨false,12923726106648⟩,⟨false,12936881173022⟩⟩,
        ⟨⟨true,1171211160346⟩,⟨true,1168953187123⟩⟩,
        ⟨⟨false,111118185876⟩,⟨false,111428339309⟩⟩,
        ⟨⟨true,10961241979⟩,⟨true,10921617741⟩⟩, ⟨⟨false,1098906641⟩,⟨false,1103805410⟩⟩,
        ⟨⟨true,113080214⟩,⟨true,112485210⟩⟩, ⟨⟨false,11666160⟩,⟨false,11737795⟩⟩,
        ⟨⟨true,1231202⟩,⟨true,1222447⟩⟩, ⟨⟨false,129079⟩,⟨false,130351⟩⟩,
        ⟨⟨true,14026⟩,⟨true,13622⟩⟩, ⟨⟨false,1344⟩,⟨false,1656⟩⟩, ⟨⟨true,340⟩,⟨true,39⟩⟩], [
        ⟨⟨false,12979511348623⟩,⟨false,12992644931384⟩⟩,
        ⟨⟨true,1176697394837⟩,⟨true,1174436613780⟩⟩,
        ⟨⟨false,111669947231⟩,⟨false,111980862692⟩⟩,
        ⟨⟨true,11017850030⟩,⟨true,10978099394⟩⟩, ⟨⟨false,1104764800⟩,⟨false,1109681682⟩⟩,
        ⟨⟨true,113696570⟩,⟨true,113099139⟩⟩, ⟨⟨false,11731039⟩,⟨false,11802986⟩⟩,
        ⟨⟨true,1238148⟩,⟨true,1229353⟩⟩, ⟨⟨false,129813⟩,⟨false,131095⟩⟩,
        ⟨⟨true,14110⟩,⟨true,13703⟩⟩, ⟨⟨false,1353⟩,⟨false,1664⟩⟩, ⟨⟨true,340⟩,⟨true,39⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13276266685663⟩,⟨false,13289493167426⟩⟩, [
        ⟨⟨false,13220396210226⟩,⟨false,13233644482422⟩⟩,
        ⟨⟨true,1178219445204⟩,⟨true,1175941522896⟩⟩,
        ⟨⟨false,111287850987⟩,⟨false,111598940292⟩⟩,
        ⟨⟨true,10965507852⟩,⟨true,10925848468⟩⟩, ⟨⟨false,1099014580⟩,⟨false,1103914595⟩⟩,
        ⟨⟨true,113083081⟩,⟨true,112488001⟩⟩, ⟨⟨false,11666210⟩,⟨false,11737897⟩⟩,
        ⟨⟨true,1231234⟩,⟨true,1222431⟩⟩, ⟨⟨false,129063⟩,⟨false,130383⟩⟩,
        ⟨⟨true,14058⟩,⟨true,13606⟩⟩, ⟨⟨false,1328⟩,⟨false,1688⟩⟩, ⟨⟨true,372⟩,⟨true,23⟩⟩], [
        ⟨⟨false,13276266685663⟩,⟨false,13289493167426⟩⟩,
        ⟨⟨true,1183707803467⟩,⟨true,1181427074769⟩⟩,
        ⟨⟨false,111839666570⟩,⟨false,112151518027⟩⟩,
        ⟨⟨true,11022117321⟩,⟨true,10982331535⟩⟩, ⟨⟨false,1104872778⟩,⟨false,1109790906⟩⟩,
        ⟨⟨true,113699437⟩,⟨true,113101931⟩⟩, ⟨⟨false,11731089⟩,⟨false,11803088⟩⟩,
        ⟨⟨true,1238180⟩,⟨true,1229337⟩⟩, ⟨⟨false,129797⟩,⟨false,131127⟩⟩,
        ⟨⟨true,14142⟩,⟨true,13687⟩⟩, ⟨⟨false,1337⟩,⟨false,1696⟩⟩, ⟨⟨true,372⟩,⟨true,23⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13455530019190⟩,⟨false,13468786036164⟩⟩, [
        ⟨⟨false,13399650514222⟩,⟨false,13412928384672⟩⟩,
        ⟨⟨true,1179858856998⟩,⟨true,1177570647554⟩⟩,
        ⟨⟨false,111305739751⟩,⟨false,111617042236⟩⟩,
        ⟨⟨true,10965728000⟩,⟨true,10926064748⟩⟩, ⟨⟨false,1099017324⟩,⟨false,1103917444⟩⟩,
        ⟨⟨true,113083145⟩,⟨true,112488017⟩⟩, ⟨⟨false,11666194⟩,⟨false,11737929⟩⟩,
        ⟨⟨true,1231266⟩,⟨true,1222415⟩⟩, ⟨⟨false,129047⟩,⟨false,130415⟩⟩,
        ⟨⟨true,14090⟩,⟨true,13590⟩⟩, ⟨⟨false,1312⟩,⟨false,1720⟩⟩, ⟨⟨true,404⟩,⟨true,7⟩⟩], [
        ⟨⟨false,13455530019190⟩,⟨false,13468786036164⟩⟩,
        ⟨⟨true,1185347324367⟩,⟨true,1183056308537⟩⟩,
        ⟨⟨false,111857556724⟩,⟨false,112169621377⟩⟩,
        ⟨⟨true,11022337487⟩,⟨true,10982547834⟩⟩, ⟨⟨false,1104875523⟩,⟨false,1109793755⟩⟩,
        ⟨⟨true,113699501⟩,⟨true,113101947⟩⟩, ⟨⟨false,11731073⟩,⟨false,11803120⟩⟩,
        ⟨⟨true,1238212⟩,⟨true,1229321⟩⟩, ⟨⟨false,129781⟩,⟨false,131159⟩⟩,
        ⟨⟨true,14174⟩,⟨true,13671⟩⟩, ⟨⟨false,1321⟩,⟨false,1728⟩⟩, ⟨⟨true,404⟩,⟨true,7⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13562904771624⟩,⟨false,13576177479632⟩⟩, [
        ⟨⟨false,13507022731851⟩,⟨false,13520317319407⟩⟩,
        ⟨⟨true,1179278499192⟩,⟨true,1176984321616⟩⟩,
        ⟨⟨false,111310747012⟩,⟨false,111622121829⟩⟩,
        ⟨⟨true,10965679331⟩,⟨true,10926015041⟩⟩, ⟨⟨false,1099017813⟩,⟨false,1103917990⟩⟩,
        ⟨⟨true,113083160⟩,⟨true,112487984⟩⟩, ⟨⟨false,11666178⟩,⟨false,11737961⟩⟩,
        ⟨⟨true,1231283⟩,⟨true,1222384⟩⟩, ⟨⟨false,129031⟩,⟨false,130447⟩⟩,
        ⟨⟨true,14107⟩,⟨true,13559⟩⟩, ⟨⟨false,1296⟩,⟨false,1752⟩⟩, ⟨⟨true,421⟩,⟨false,24⟩⟩], [
        ⟨⟨false,13562904771624⟩,⟨false,13576177479632⟩⟩,
        ⟨⟨true,1184766941855⟩,⟨true,1182469958117⟩⟩,
        ⟨⟨false,111862564241⟩,⟨false,112174701232⟩⟩,
        ⟨⟨true,11022288815⟩,⟨true,10982498124⟩⟩, ⟨⟨false,1104876012⟩,⟨false,1109794301⟩⟩,
        ⟨⟨true,113699516⟩,⟨true,113101914⟩⟩, ⟨⟨false,11731057⟩,⟨false,11803152⟩⟩,
        ⟨⟨true,1238229⟩,⟨true,1229290⟩⟩, ⟨⟨false,129765⟩,⟨false,131191⟩⟩,
        ⟨⟨true,14191⟩,⟨true,13640⟩⟩, ⟨⟨false,1305⟩,⟨false,1760⟩⟩, ⟨⟨true,421⟩,⟨false,24⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13626675952637⟩,⟨false,13639968663314⟩⟩, [
        ⟨⟨false,13570780484764⟩,⟨false,13584095142980⟩⟩,
        ⟨⟨true,1178001317102⟩,⟨true,1175703144665⟩⟩,
        ⟨⟨false,111337457258⟩,⟨false,111648981466⟩⟩,
        ⟨⟨true,10965098452⟩,⟨true,10925429323⟩⟩, ⟨⟨false,1099030872⟩,⟨false,1103931229⟩⟩,
        ⟨⟨true,113082881⟩,⟨true,112487652⟩⟩, ⟨⟨false,11666164⟩,⟨false,11737995⟩⟩,
        ⟨⟨true,1231299⟩,⟨true,1222352⟩⟩, ⟨⟨false,129015⟩,⟨false,130479⟩⟩,
        ⟨⟨true,14123⟩,⟨true,13527⟩⟩, ⟨⟨false,1280⟩,⟨false,1784⟩⟩, ⟨⟨true,437⟩,⟨false,56⟩⟩], [
        ⟨⟨false,13626675952637⟩,⟨false,13639968663314⟩⟩,
        ⟨⟨true,1183489467696⟩,⟨true,1181188489868⟩⟩,
        ⟨⟨false,111889281061⟩,⟨false,112201567442⟩⟩,
        ⟨⟨true,11021707782⟩,⟨true,10981912254⟩⟩, ⟨⟨false,1104889073⟩,⟨false,1109807543⟩⟩,
        ⟨⟨true,113699237⟩,⟨true,113101582⟩⟩, ⟨⟨false,11731043⟩,⟨false,11803186⟩⟩,
        ⟨⟨true,1238245⟩,⟨true,1229258⟩⟩, ⟨⟨false,129749⟩,⟨false,131223⟩⟩,
        ⟨⟨true,14207⟩,⟨true,13608⟩⟩, ⟨⟨false,1289⟩,⟨false,1792⟩⟩, ⟨⟨true,437⟩,⟨false,56⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13664233197927⟩,⟨false,13677543798426⟩⟩, [
        ⟨⟨false,13608314664987⟩,⟨false,13621647282743⟩⟩,
        ⟨⟨true,1176697499441⟩,⟨true,1174396536120⟩⟩,
        ⟨⟨false,111383414709⟩,⟨false,111695115007⟩⟩,
        ⟨⟨true,10963455071⟩,⟨true,10923777020⟩⟩, ⟨⟨false,1099090433⟩,⟨false,1103991251⟩⟩,
        ⟨⟨true,113080716⟩,⟨true,112485421⟩⟩, ⟨⟨false,11666221⟩,⟨false,11738100⟩⟩,
        ⟨⟨true,1231315⟩,⟨true,1222320⟩⟩, ⟨⟨false,128999⟩,⟨false,130511⟩⟩,
        ⟨⟨true,14139⟩,⟨true,13495⟩⟩, ⟨⟨false,1264⟩,⟨false,1816⟩⟩, ⟨⟨true,453⟩,⟨false,88⟩⟩], [
        ⟨⟨false,13664233197927⟩,⟨false,13677543798426⟩⟩,
        ⟨⟨true,1182184825323⟩,⟨true,1179881057648⟩⟩,
        ⟨⟨false,111935268412⟩,⟨false,112247730894⟩⟩,
        ⟨⟨true,11020063305⟩,⟨true,10980258850⟩⟩, ⟨⟨false,1104948675⟩,⟨false,1109867606⟩⟩,
        ⟨⟨true,113697071⟩,⟨true,113099350⟩⟩, ⟨⟨false,11731100⟩,⟨false,11803291⟩⟩,
        ⟨⟨true,1238261⟩,⟨true,1229226⟩⟩, ⟨⟨false,129733⟩,⟨false,131255⟩⟩,
        ⟨⟨true,14223⟩,⟨true,13576⟩⟩, ⟨⟨false,1273⟩,⟨false,1824⟩⟩, ⟨⟨true,453⟩,⟨false,88⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13686166801309⟩,⟨false,13699491515288⟩⟩, [
        ⟨⟨false,13630221126599⟩,⟨false,13643567912504⟩⟩,
        ⟨⟨true,1175612700821⟩,⟨true,1173309745502⟩⟩,
        ⟨⟨false,111437524082⟩,⟨false,111749394442⟩⟩,
        ⟨⟨true,10960736368⟩,⟨true,10921046368⟩⟩, ⟨⟨false,1099227998⟩,⟨false,1104129626⟩⟩,
        ⟨⟨true,113073728⟩,⟨true,112478337⟩⟩, ⟨⟨false,11666557⟩,⟨false,11738487⟩⟩,
        ⟨⟨true,1231321⟩,⟨true,1222278⟩⟩, ⟨⟨false,128983⟩,⟨false,130543⟩⟩,
        ⟨⟨true,14155⟩,⟨true,13463⟩⟩, ⟨⟨false,1248⟩,⟨false,1848⟩⟩, ⟨⟨true,469⟩,⟨false,120⟩⟩], [
        ⟨⟨false,13686166801309⟩,⟨false,13699491515288⟩⟩,
        ⟨⟨true,1181098663033⟩,⟨true,1178792904266⟩⟩,
        ⟨⟨false,111989446797⟩,⟨false,112302079379⟩⟩,
        ⟨⟨true,11017341084⟩,⟨true,10977524678⟩⟩, ⟨⟨false,1105086420⟩,⟨false,1110006162⟩⟩,
        ⟨⟨true,113690074⟩,⟨true,113092258⟩⟩, ⟨⟨false,11731436⟩,⟨false,11803678⟩⟩,
        ⟨⟨true,1238267⟩,⟨true,1229184⟩⟩, ⟨⟨false,129717⟩,⟨false,131287⟩⟩,
        ⟨⟨true,14239⟩,⟨true,13544⟩⟩, ⟨⟨false,1257⟩,⟨false,1856⟩⟩, ⟨⟨true,469⟩,⟨false,120⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13698868833974⟩,⟨false,13712203900773⟩⟩, [
        ⟨⟨false,13642896694410⟩,⟨false,13656253869371⟩⟩,
        ⟨⟨true,1174796665267⟩,⟨true,1172492261016⟩⟩,
        ⟨⟨false,111490286850⟩,⟨false,111802306604⟩⟩,
        ⟨⟨true,10957309914⟩,⟨true,10917606610⟩⟩, ⟨⟨false,1099451469⟩,⟨false,1104354227⟩⟩,
        ⟨⟨true,113059113⟩,⟨true,112463586⟩⟩, ⟨⟨false,11667494⟩,⟨false,11739482⟩⟩,
        ⟨⟨true,1231281⟩,⟨true,1222189⟩⟩, ⟨⟨false,128967⟩,⟨false,130575⟩⟩,
        ⟨⟨true,14171⟩,⟨true,13431⟩⟩, ⟨⟨false,1232⟩,⟨false,1880⟩⟩, ⟨⟨true,485⟩,⟨false,152⟩⟩], [
        ⟨⟨false,13698868833974⟩,⟨false,13712203900773⟩⟩,
        ⟨⟨true,1180280908789⟩,⟨true,1177973701695⟩⟩,
        ⟨⟨false,112042321663⟩,⟨false,112355103720⟩⟩,
        ⟨⟨true,11013907287⟩,⟨true,10974077560⟩⟩, ⟨⟨false,1105310374⟩,⟨false,1110231247⟩⟩,
        ⟨⟨true,113675427⟩,⟨true,113077475⟩⟩, ⟨⟨false,11732377⟩,⟨false,11804675⟩⟩,
        ⟨⟨true,1238227⟩,⟨true,1229095⟩⟩, ⟨⟨false,129701⟩,⟨false,131319⟩⟩,
        ⟨⟨true,14255⟩,⟨true,13512⟩⟩, ⟨⟨false,1241⟩,⟨false,1888⟩⟩, ⟨⟨true,485⟩,⟨false,152⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13706163131051⟩,⟨false,13719505427250⟩⟩, [
        ⟨⟨false,13650167977107⟩,⟨false,13663532401947⟩⟩,
        ⟨⟨true,1174219955029⟩,⟨true,1171914500360⟩⟩,
        ⟨⟨false,111536159872⟩,⟨false,111848303336⟩⟩,
        ⟨⟨true,10953650481⟩,⟨true,10913933941⟩⟩, ⟨⟨false,1099744236⟩,⟨false,1104648338⟩⟩,
        ⟨⟨true,113035643⟩,⟨true,112439941⟩⟩, ⟨⟨false,11669360⟩,⟨false,11741409⟩⟩,
        ⟨⟨true,1231151⟩,⟨true,1222011⟩⟩, ⟨⟨false,128954⟩,⟨false,130610⟩⟩,
        ⟨⟨true,14187⟩,⟨true,13399⟩⟩, ⟨⟨false,1216⟩,⟨false,1912⟩⟩, ⟨⟨true,501⟩,⟨false,184⟩⟩], [
        ⟨⟨false,13706163131051⟩,⟨false,13719505427250⟩⟩,
        ⟨⟨true,1179702362565⟩,⟨true,1177394105082⟩⟩,
        ⟨⟨false,112088341575⟩,⟨false,112401247479⟩⟩,
        ⟨⟨true,11010236068⟩,⟨true,10970393084⟩⟩, ⟨⟨false,1105604090⟩,⟨false,1110526310⟩⟩,
        ⟨⟨true,113651882⟩,⟨true,113053757⟩⟩, ⟨⟨false,11734248⟩,⟨false,11806607⟩⟩,
        ⟨⟨true,1238097⟩,⟨true,1228916⟩⟩, ⟨⟨false,129688⟩,⟨false,131354⟩⟩,
        ⟨⟨true,14271⟩,⟨true,13480⟩⟩, ⟨⟨false,1225⟩,⟨false,1920⟩⟩, ⟨⟨true,501⟩,⟨false,184⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13710316883877⟩,⟨false,13723664046694⟩⟩, [
        ⟨⟨false,13654303225404⟩,⟨false,13667672526199⟩⟩,
        ⟨⟨true,1173829903179⟩,⟨true,1171523701147⟩⟩,
        ⟨⟨false,111573027211⟩,⟨false,111885269190⟩⟩,
        ⟨⟨true,10950158658⟩,⟨true,10910429913⟩⟩, ⟨⟨false,1100075635⟩,⟨false,1104981195⟩⟩,
        ⟨⟨true,113004144⟩,⟨true,112408238⟩⟩, ⟨⟨false,11672342⟩,⟨false,11744456⟩⟩,
        ⟨⟨true,1230888⟩,⟨true,1221698⟩⟩, ⟨⟨false,128958⟩,⟨false,130662⟩⟩,
        ⟨⟨true,14203⟩,⟨true,13367⟩⟩, ⟨⟨false,1200⟩,⟨false,1944⟩⟩, ⟨⟨true,517⟩,⟨false,216⟩⟩], [
        ⟨⟨false,13710316883877⟩,⟨false,13723664046694⟩⟩,
        ⟨⟨true,1179310558030⟩,⟨true,1177001552719⟩⟩,
        ⟨⟨false,112125375265⟩,⟨false,112438379864⟩⟩,
        ⟨⟨true,11006728424⟩,⟨true,10966873203⟩⟩, ⟨⟨false,1105936998⟩,⟨false,1110860675⟩⟩,
        ⟨⟨true,113620238⟩,⟨true,113021910⟩⟩, ⟨⟨false,11737240⟩,⟨false,11809667⟩⟩,
        ⟨⟨true,1237832⟩,⟨true,1228603⟩⟩, ⟨⟨false,129692⟩,⟨false,131406⟩⟩,
        ⟨⟨true,14287⟩,⟨true,13448⟩⟩, ⟨⟨false,1209⟩,⟨false,1952⟩⟩, ⟨⟨true,517⟩,⟨false,216⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13712662434618⟩,⟨false,13726012779422⟩⟩, [
        ⟨⟨false,13656634737453⟩,⟨false,13670007222642⟩⟩,
        ⟨⟨true,1173574815389⟩,⟨true,1171268092911⟩⟩,
        ⟨⟨false,111600979437⟩,⟨false,111913297670⟩⟩,
        ⟨⟨true,10947090956⟩,⟨true,10907351596⟩⟩, ⟨⟨false,1100412822⟩,⟨false,1105319827⟩⟩,
        ⟨⟨true,112967042⟩,⟨true,112370909⟩⟩, ⟨⟨false,11676412⟩,⟨false,11748594⟩⟩,
        ⟨⟨true,1230461⟩,⟨true,1221218⟩⟩, ⟨⟨false,128983⟩,⟨false,130735⟩⟩,
        ⟨⟨true,14219⟩,⟨true,13335⟩⟩, ⟨⟨false,1184⟩,⟨false,1976⟩⟩, ⟨⟨true,533⟩,⟨false,248⟩⟩], [
        ⟨⟨false,13712662434618⟩,⟨false,13726012779422⟩⟩,
        ⟨⟨true,1179053929484⟩,⟨true,1176744402910⟩⟩,
        ⟨⟨false,112153496851⟩,⟨false,112466577919⟩⟩,
        ⟨⟨true,11003642076⟩,⟨true,10963776202⟩⟩, ⟨⟨false,1106276241⟩,⟨false,1111201368⟩⟩,
        ⟨⟨true,113582911⟩,⟨true,112984354⟩⟩, ⟨⟨false,11741334⟩,⟨false,11813833⟩⟩,
        ⟨⟨true,1237400⟩,⟨true,1228121⟩⟩, ⟨⟨false,129717⟩,⟨false,131479⟩⟩,
        ⟨⟨true,14303⟩,⟨true,13416⟩⟩, ⟨⟨false,1193⟩,⟨false,1984⟩⟩, ⟨⟨true,533⟩,⟨false,248⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,598841154414⟩,⟨false,608658222519⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,598841154414⟩,⟨false,608658222519⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z86B1
