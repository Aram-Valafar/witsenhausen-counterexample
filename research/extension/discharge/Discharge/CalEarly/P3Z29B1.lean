import Discharge.CalEarly.P3Z29D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z29B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z29D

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

private def midA : Iv := ⟨⟨false,22454699467411⟩,⟨false,22456738023974⟩⟩
private def halfA : Iv := ⟨⟨false,4007966510949⟩,⟨false,4008029783508⟩⟩
private def midB : Iv := ⟨⟨false,30617360603389⟩,⟨false,30618411517949⟩⟩
private def halfB : Iv := ⟨⟨false,4153643710467⟩,⟨false,4154694625027⟩⟩
private def midDiff : Iv := ⟨⟨true,8162661135979⟩,⟨true,8161673493972⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134766866985⟩,⟨true,4134714551977⟩⟩,
    ⟨⟨false,131944125773⟩,⟨false,131945051202⟩⟩, ⟨⟨false,1169491350⟩,⟨false,1169582218⟩⟩,
    ⟨⟨true,13626078⟩,⟨true,13625948⟩⟩, ⟨⟨true,1038053⟩,⟨true,1037960⟩⟩,
    ⟨⟨false,10976⟩,⟨false,10980⟩⟩, ⟨⟨false,1340⟩,⟨false,1343⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134712485521⟩,⟨false,4134768969365⟩⟩,
    ⟨⟨false,132142284081⟩,⟨false,132178296055⟩⟩, ⟨⟨false,1461840635⟩,⟨false,1462511115⟩⟩,
    ⟨⟨true,12540830⟩,⟨true,12528179⟩⟩, ⟨⟨true,1318480⟩,⟨true,1317209⟩⟩,
    ⟨⟨false,5715⟩,⟨false,5739⟩⟩, ⟨⟨false,2034⟩,⟨false,2043⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1780928567907⟩,⟨false,1781511848423⟩⟩, [
        ⟨⟨false,1769757304134⟩,⟨false,1770345849681⟩⟩,
        ⟨⟨true,198469212384⟩,⟨true,198312232600⟩⟩,
        ⟨⟨false,22252676626⟩,⟨false,22280732745⟩⟩, ⟨⟨true,2504737470⟩,⟨true,2500386001⟩⟩,
        ⟨⟨false,281331308⟩,⟨false,281958764⟩⟩, ⟨⟨true,31782870⟩,⟨true,31696290⟩⟩,
        ⟨⟨false,3575766⟩,⟨false,3587391⟩⟩, ⟨⟨true,405457⟩,⟨true,403905⟩⟩,
        ⟨⟨false,45670⟩,⟨false,45897⟩⟩, ⟨⟨true,5223⟩,⟨true,5152⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1780928567907⟩,⟨false,1781511848423⟩⟩,
        ⟨⟨true,199724474113⟩,⟨true,199567483599⟩⟩,
        ⟨⟨false,22393912522⟩,⟨false,22422039048⟩⟩, ⟨⟨true,2520665886⟩,⟨true,2516298526⟩⟩,
        ⟨⟨false,283126474⟩,⟨false,283756644⟩⟩, ⟨⟨true,31986068⟩,⟨true,31899073⟩⟩,
        ⟨⟨false,3598702⟩,⟨false,3610385⟩⟩, ⟨⟨true,408065⟩,⟨true,406501⟩⟩,
        ⟨⟨false,45963⟩,⟨false,46193⟩⟩, ⟨⟨true,5254⟩,⟨true,5185⟩⟩,
        ⟨⟨false,566⟩,⟨false,620⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3082097295571⟩,⟨false,3083057366410⟩⟩, [
        ⟨⟨false,3064733285934⟩,⟨false,3065702471336⟩⟩,
        ⟨⟨true,324887344857⟩,⟨true,324626688608⟩⟩,
        ⟨⟨false,34596208219⟩,⟨false,34641063400⟩⟩, ⟨⟨true,3715456400⟩,⟨true,3708791287⟩⟩,
        ⟨⟨false,399843425⟩,⟨false,400765037⟩⟩, ⟨⟨true,43461916⟩,⟨true,43339645⟩⟩,
        ⟨⟨false,4721653⟩,⟨false,4737498⟩⟩, ⟨⟨true,518924⟩,⟨true,516857⟩⟩,
        ⟨⟨false,56804⟩,⟨false,57128⟩⟩, ⟨⟨true,6356⟩,⟨true,6230⟩⟩,
        ⟨⟨false,646⟩,⟨false,750⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3082097295571⟩,⟨false,3083057366410⟩⟩,
        ⟨⟨true,326748827078⟩,⟨true,326488200801⟩⟩,
        ⟨⟨false,34796902527⟩,⟨false,34841857877⟩⟩, ⟨⟨true,3737232745⟩,⟨true,3730545424⟩⟩,
        ⟨⟨false,402213503⟩,⟨false,403138800⟩⟩, ⟨⟨true,43721924⟩,⟨true,43599104⟩⟩,
        ⟨⟨false,4750185⟩,⟨false,4766105⟩⟩, ⟨⟨true,522087⟩,⟨true,520006⟩⟩,
        ⟨⟨false,57152⟩,⟨false,57479⟩⟩, ⟨⟨true,6395⟩,⟨true,6270⟩⟩,
        ⟨⟨false,651⟩,⟨false,757⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4024890440731⟩,⟨false,4026087802003⟩⟩, [
        ⟨⟨false,4004275738121⟩,⟨false,4005484850939⟩⟩,
        ⟨⟨true,402898278547⟩,⟨true,402569463700⟩⟩,
        ⟨⟨false,41078733924⟩,⟨false,41133388684⟩⟩, ⟨⟨true,4257141345⟩,⟨true,4249304807⟩⟩,
        ⟨⟨false,445023264⟩,⟨false,446073270⟩⟩, ⟨⟨true,47260941⟩,⟨true,47125258⟩⟩,
        ⟨⟨false,5039590⟩,⟨false,5056816⟩⟩, ⟨⟨true,545841⟩,⟨true,543606⟩⟩,
        ⟨⟨false,59040⟩,⟨false,59424⟩⟩, ⟨⟨true,6572⟩,⟨true,6395⟩⟩,
        ⟨⟨false,638⟩,⟨false,791⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4024890440731⟩,⟨false,4026087802003⟩⟩,
        ⟨⟨true,405030764024⟩,⟨true,404702020822⟩⟩,
        ⟨⟨false,41302084199⟩,⟨false,41356850948⟩⟩, ⟨⟨true,4280818363⟩,⟨true,4272957306⟩⟩,
        ⟨⟨false,447552785⟩,⟨false,448606787⟩⟩, ⟨⟨true,47534406⟩,⟨true,47398141⟩⟩,
        ⟨⟨false,5069252⟩,⟨false,5086561⟩⟩, ⟨⟨true,549101⟩,⟨true,546853⟩⟩,
        ⟨⟨false,59395⟩,⟨false,59781⟩⟩, ⟨⟨true,6612⟩,⟨true,6436⟩⟩,
        ⟨⟨false,643⟩,⟨false,798⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4702367974409⟩,⟨false,4703710211391⟩⟩, [
        ⟨⟨false,4680166432511⟩,⟨false,4681522111838⟩⟩,
        ⟨⟨true,449109967812⟩,⟨true,448736419275⟩⟩,
        ⟨⟨false,44244185826⟩,⟨false,44304370637⟩⟩, ⟨⟨true,4475547925⟩,⟨true,4467155579⟩⟩,
        ⟨⟨false,460070745⟩,⟨false,461171670⟩⟩, ⟨⟨true,48308437⟩,⟨true,48168299⟩⟩,
        ⟨⟨false,5112124⟩,⟨false,5129753⟩⟩, ⟨⟨true,550958⟩,⟨true,548648⟩⟩,
        ⟨⟨false,59370⟩,⟨false,59805⟩⟩, ⟨⟨true,6621⟩,⟨true,6396⟩⟩,
        ⟨⟨false,622⟩,⟨false,823⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4702367974409⟩,⟨false,4703710211391⟩⟩,
        ⟨⟨true,451351634300⟩,⟨true,450978185457⟩⟩,
        ⟨⟨false,44475079485⟩,⟨false,44535380639⟩⟩, ⟨⟨true,4499748586⟩,⟨true,4491330972⟩⟩,
        ⟨⟨false,462636636⟩,⟨false,463741646⟩⟩, ⟨⟨true,48584450⟩,⟨true,48443720⟩⟩,
        ⟨⟨false,5141964⟩,⟨false,5159677⟩⟩, ⟨⟨true,554229⟩,⟨true,551908⟩⟩,
        ⟨⟨false,59726⟩,⟨false,60163⟩⟩, ⟨⟨true,6661⟩,⟨true,6437⟩⟩,
        ⟨⟨false,627⟩,⟨false,830⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5185169975045⟩,⟨false,5186597209109⟩⟩, [
        ⟨⟨false,5162270241649⟩,⟨false,5163711919369⟩⟩,
        ⟨⟨true,474972254470⟩,⟨true,474569324724⟩⟩,
        ⟨⟨false,45637046612⟩,⟨false,45700206906⟩⟩, ⟨⟨true,4551343708⟩,⟨true,4542711430⟩⟩,
        ⟨⟨false,464193256⟩,⟨false,465311749⟩⟩, ⟨⟨true,48535867⟩,⟨true,48394482⟩⟩,
        ⟨⟨false,5124587⟩,⟨false,5142329⟩⟩, ⟨⟨true,551678⟩,⟨true,549316⟩⟩,
        ⟨⟨false,59384⟩,⟨false,59868⟩⟩, ⟨⟨true,6653⟩,⟨true,6380⟩⟩,
        ⟨⟨false,606⟩,⟨false,855⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5185169975045⟩,⟨false,5186597209109⟩⟩,
        ⟨⟨true,477251779928⟩,⟨true,476848964410⟩⟩,
        ⟨⟨false,45870006758⟩,⟨false,45933284841⟩⟩, ⟨⟨true,4575657966⟩,⟨true,4567000209⟩⟩,
        ⟨⟨false,466765398⟩,⟨false,467888002⟩⟩, ⟨⟨true,48812229⟩,⟨true,48670248⟩⟩,
        ⟨⟨false,5154443⟩,⟨false,5172274⟩⟩, ⟨⟨true,554951⟩,⟨true,552577⟩⟩,
        ⟨⟨false,59740⟩,⟨false,60226⟩⟩, ⟨⟨true,6693⟩,⟨true,6421⟩⟩,
        ⟨⟨false,611⟩,⟨false,862⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5526393452978⟩,⟨false,5527867878261⟩⟩, [
        ⟨⟨false,5503233331762⟩,⟨false,5504722731430⟩⟩,
        ⟨⟨true,488218832413⟩,⟨true,487796528044⟩⟩,
        ⟨⟨false,46156342128⟩,⟨false,46220986216⟩⟩, ⟨⟨true,4572053068⟩,⟨true,4563331729⟩⟩,
        ⟨⟨false,465020824⟩,⟨false,466144190⟩⟩, ⟨⟨true,48569678⟩,⟨true,48428016⟩⟩,
        ⟨⟨false,5125936⟩,⟨false,5143737⟩⟩, ⟨⟨true,551758⟩,⟨true,549348⟩⟩,
        ⟨⟨false,59368⟩,⟨false,59900⟩⟩, ⟨⟨true,6685⟩,⟨true,6364⟩⟩,
        ⟨⟨false,590⟩,⟨false,887⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5526393452978⟩,⟨false,5527867878261⟩⟩,
        ⟨⟨true,490508691665⟩,⟨true,490086507153⟩⟩,
        ⟨⟨false,46389717237⟩,⟨false,46454479533⟩⟩, ⟨⟨true,4596384190⟩,⟨true,4587637332⟩⟩,
        ⟨⟨false,467593652⟩,⟨false,468721133⟩⟩, ⟨⟨true,48846068⟩,⟨true,48703805⟩⟩,
        ⟨⟨false,5155794⟩,⟨false,5173682⟩⟩, ⟨⟨true,555032⟩,⟨true,552609⟩⟩,
        ⟨⟨false,59724⟩,⟨false,60258⟩⟩, ⟨⟨true,6725⟩,⟨true,6405⟩⟩,
        ⟨⟨false,595⟩,⟨false,894⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5765562200669⟩,⟨false,5767060685692⟩⟩, [
        ⟨⟨false,5742331120781⟩,⟨false,5743844810915⟩⟩,
        ⟨⟨true,493954666184⟩,⟨true,493519491419⟩⟩,
        ⟨⟨false,46297685739⟩,⟨false,46362968955⟩⟩, ⟨⟨true,4575667424⟩,⟨true,4566921219⟩⟩,
        ⟨⟨false,465114189⟩,⟨false,466238470⟩⟩, ⟨⟨true,48572208⟩,⟨true,48430474⟩⟩,
        ⟨⟨false,5125979⟩,⟨false,5143828⟩⟩, ⟨⟨true,551790⟩,⟨true,549332⟩⟩,
        ⟨⟨false,59352⟩,⟨false,59932⟩⟩, ⟨⟨true,6717⟩,⟨true,6348⟩⟩,
        ⟨⟨false,574⟩,⟨false,919⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5765562200669⟩,⟨false,5767060685692⟩⟩,
        ⟨⟨true,496246326070⟩,⟨true,495811272428⟩⟩,
        ⟨⟨false,46531107722⟩,⟨false,46596509240⟩⟩, ⟨⟨true,4599999798⟩,⟨true,4591228066⟩⟩,
        ⟨⟨false,467687052⟩,⟨false,468815450⟩⟩, ⟨⟨true,48848599⟩,⟨true,48706264⟩⟩,
        ⟨⟨false,5155837⟩,⟨false,5173773⟩⟩, ⟨⟨true,555064⟩,⟨true,552593⟩⟩,
        ⟨⟨false,59708⟩,⟨false,60290⟩⟩, ⟨⟨true,6757⟩,⟨true,6389⟩⟩,
        ⟨⟨false,579⟩,⟨false,926⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5931813723990⟩,⟨false,5933322673101⟩⟩, [
        ⟨⟨false,5908574294081⟩,⟨false,5910098502666⟩⟩,
        ⟨⟨true,495461191989⟩,⟨true,495017378116⟩⟩,
        ⟨⟨false,46314240455⟩,⟨false,46379704304⟩⟩, ⟨⟨true,4575873284⟩,⟨true,4567123748⟩⟩,
        ⟨⟨false,465116797⟩,⟨false,466241172⟩⟩, ⟨⟨true,48572271⟩,⟨true,48430489⟩⟩,
        ⟨⟨false,5125963⟩,⟨false,5143860⟩⟩, ⟨⟨true,551822⟩,⟨true,549316⟩⟩,
        ⟨⟨false,59336⟩,⟨false,59964⟩⟩, ⟨⟨true,6749⟩,⟨true,6332⟩⟩,
        ⟨⟨false,558⟩,⟨false,951⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5931813723990⟩,⟨false,5933322673101⟩⟩,
        ⟨⟨true,497752953980⟩,⟨true,497309261219⟩⟩,
        ⟨⟨false,46547663765⟩,⟨false,46613245919⟩⟩, ⟨⟨true,4600205677⟩,⟨true,4591430612⟩⟩,
        ⟨⟨false,467689661⟩,⟨false,468818152⟩⟩, ⟨⟨true,48848662⟩,⟨true,48706279⟩⟩,
        ⟨⟨false,5155821⟩,⟨false,5173805⟩⟩, ⟨⟨true,555096⟩,⟨true,552577⟩⟩,
        ⟨⟨false,59692⟩,⟨false,60322⟩⟩, ⟨⟨true,6789⟩,⟨true,6373⟩⟩,
        ⟨⟨false,563⟩,⟨false,958⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6046421590685⟩,⟨false,6047937711468⟩⟩, [
        ⟨⟨false,6023179046142⟩,⟨false,6024710453813⟩⟩,
        ⟨⟨true,494781475174⟩,⟨true,494331776442⟩⟩,
        ⟨⟨false,46320402542⟩,⟨false,46385945620⟩⟩, ⟨⟨true,4575810283⟩,⟨true,4567059544⟩⟩,
        ⟨⟨false,465117468⟩,⟨false,466241906⟩⟩, ⟨⟨true,48572284⟩,⟨true,48430454⟩⟩,
        ⟨⟨false,5125947⟩,⟨false,5143892⟩⟩, ⟨⟨true,551839⟩,⟨true,549285⟩⟩,
        ⟨⟨false,59320⟩,⟨false,59996⟩⟩, ⟨⟨true,6766⟩,⟨true,6301⟩⟩,
        ⟨⟨false,542⟩,⟨false,983⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6046421590685⟩,⟨false,6047937711468⟩⟩,
        ⟨⟨true,497073205227⟩,⟨true,496623627880⟩⟩,
        ⟨⟨false,46553826197⟩,⟨false,46619487590⟩⟩, ⟨⟨true,4600142670⟩,⟨true,4591366405⟩⟩,
        ⟨⟨false,467690332⟩,⟨false,468818886⟩⟩, ⟨⟨true,48848675⟩,⟨true,48706244⟩⟩,
        ⟨⟨false,5155805⟩,⟨false,5173837⟩⟩, ⟨⟨true,555113⟩,⟨true,552546⟩⟩,
        ⟨⟨false,59676⟩,⟨false,60354⟩⟩, ⟨⟨true,6806⟩,⟨true,6342⟩⟩,
        ⟨⟨false,547⟩,⟨false,990⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6124773523509⟩,⟨false,6126297837431⟩⟩, [
        ⟨⟨false,6101512903290⟩,⟨false,6103052581654⟩⟩,
        ⟨⟨true,493137226829⟩,⟨true,492683454258⟩⟩,
        ⟨⟨false,46356390376⟩,⟨false,46422095748⟩⟩, ⟨⟨true,4574992390⟩,⟨true,4566235975⟩⟩,
        ⟨⟨false,465136669⟩,⟨false,466261310⟩⟩, ⟨⟨true,48571842⟩,⟨true,48429962⟩⟩,
        ⟨⟨false,5125937⟩,⟨false,5143930⟩⟩, ⟨⟨true,551855⟩,⟨true,549253⟩⟩,
        ⟨⟨false,59304⟩,⟨false,60028⟩⟩, ⟨⟨true,6782⟩,⟨true,6269⟩⟩,
        ⟨⟨false,526⟩,⟨false,1015⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6124773523509⟩,⟨false,6126297837431⟩⟩,
        ⟨⟨true,495428545945⟩,⟨true,494974895794⟩⟩,
        ⟨⟨false,46589823684⟩,⟨false,46655647372⟩⟩, ⟨⟨true,4599324542⟩,⟨true,4590542603⟩⟩,
        ⟨⟨false,467709537⟩,⟨false,468838296⟩⟩, ⟨⟨true,48848233⟩,⟨true,48705751⟩⟩,
        ⟨⟨false,5155795⟩,⟨false,5173875⟩⟩, ⟨⟨true,555129⟩,⟨true,552514⟩⟩,
        ⟨⟨false,59660⟩,⟨false,60386⟩⟩, ⟨⟨true,6822⟩,⟨true,6310⟩⟩,
        ⟨⟨false,531⟩,⟨false,1022⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6177896282195⟩,⟨false,6179428398329⟩⟩, [
        ⟨⟨false,6154600430882⟩,⟨false,6156148001910⟩⟩,
        ⟨⟨true,491219952284⟩,⟨true,490763321936⟩⟩,
        ⟨⟨false,46426639817⟩,⟨false,46492540501⟩⟩, ⟨⟨true,4572382086⟩,⟨true,4563615020⟩⟩,
        ⟨⟨false,465234946⟩,⟨false,466360173⟩⟩, ⟨⟨true,48568118⟩,⟨true,48426163⟩⟩,
        ⟨⟨false,5126058⟩,⟨false,5144099⟩⟩, ⟨⟨true,551871⟩,⟨true,549221⟩⟩,
        ⟨⟨false,59288⟩,⟨false,60060⟩⟩, ⟨⟨true,6798⟩,⟨true,6237⟩⟩,
        ⟨⟨false,510⟩,⟨false,1047⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6177896282195⟩,⟨false,6179428398329⟩⟩,
        ⟨⟨true,493509962285⟩,⟨true,493053456017⟩⟩,
        ⟨⟨false,46660122430⟩,⟨false,46726141424⟩⟩, ⟨⟨true,4596712356⟩,⟨true,4587919765⟩⟩,
        ⟨⟨false,467807886⟩,⟨false,468937232⟩⟩, ⟨⟨true,48844502⟩,⟨true,48701948⟩⟩,
        ⟨⟨false,5155916⟩,⟨false,5174044⟩⟩, ⟨⟨true,555145⟩,⟨true,552482⟩⟩,
        ⟨⟨false,59644⟩,⟨false,60418⟩⟩, ⟨⟨true,6838⟩,⟨true,6278⟩⟩,
        ⟨⟨false,515⟩,⟨false,1054⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6213615928090⟩,⟨false,6215154812553⟩⟩, [
        ⟨⟨false,6190272665045⟩,⟨false,6191827088073⟩⟩,
        ⟨⟨true,489389768594⟩,⟨true,488931110553⟩⟩,
        ⟨⟨false,46521217765⟩,⟨false,46587312845⟩⟩, ⟨⟨true,4567459370⟩,⟨true,4558677793⟩⟩,
        ⟨⟨false,465492956⟩,⟨false,466619215⟩⟩, ⟨⟨true,48554524⟩,⟨true,48412458⟩⟩,
        ⟨⟨false,5126757⟩,⟨false,5144848⟩⟩, ⟨⟨true,551856⟩,⟨true,549158⟩⟩,
        ⟨⟨false,59272⟩,⟨false,60092⟩⟩, ⟨⟨true,6814⟩,⟨true,6205⟩⟩,
        ⟨⟨false,494⟩,⟨false,1079⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6213615928090⟩,⟨false,6215154812553⟩⟩,
        ⟨⟨true,491677310945⟩,⟨true,491218778902⟩⟩,
        ⟨⟨false,46754829727⟩,⟨false,46821043126⟩⟩, ⟨⟨true,4591782815⟩,⟨true,4582975708⟩⟩,
        ⟨⟨false,468066259⟩,⟨false,469196638⟩⟩, ⟨⟨true,48830889⟩,⟨true,48688223⟩⟩,
        ⟨⟨false,5156616⟩,⟨false,5174797⟩⟩, ⟨⟨true,555130⟩,⟨true,552419⟩⟩,
        ⟨⟨false,59628⟩,⟨false,60450⟩⟩, ⟨⟨true,6854⟩,⟨true,6246⟩⟩,
        ⟨⟨false,499⟩,⟨false,1086⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6237435244200⟩,⟨false,6238979664483⟩⟩, [
        ⟨⟨false,6214038970544⟩,⟨false,6215598997942⟩⟩,
        ⟨⟨true,487807879276⟩,⟨true,487347770138⟩⟩,
        ⟨⟨false,46626962514⟩,⟨false,46693233578⟩⟩, ⟨⟨true,4560359919⟩,⟨true,4551561462⟩⟩,
        ⟨⟨false,465971629⟩,⟨false,467099392⟩⟩, ⟨⟨true,48522134⟩,⟨true,48379900⟩⟩,
        ⟨⟨false,5128936⟩,⟨false,5147087⟩⟩, ⟨⟨true,551729⟩,⟨true,548983⟩⟩,
        ⟨⟨false,59258⟩,⟨false,60126⟩⟩, ⟨⟨true,6830⟩,⟨true,6173⟩⟩,
        ⟨⟨false,478⟩,⟨false,1111⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6237435244200⟩,⟨false,6238979664483⟩⟩,
        ⟨⟨true,490091862716⟩,⟨true,489631881393⟩⟩,
        ⟨⟨false,46860814447⟩,⟨false,46927203866⟩⟩, ⟨⟨true,4584667118⟩,⟨true,4575843115⟩⟩,
        ⟨⟨false,468546036⟩,⟨false,469677920⟩⟩, ⟨⟨true,48798425⟩,⟨true,48655589⟩⟩,
        ⟨⟨false,5158799⟩,⟨false,5177041⟩⟩, ⟨⟨true,555003⟩,⟨true,552244⟩⟩,
        ⟨⟨false,59614⟩,⟨false,60484⟩⟩, ⟨⟨true,6870⟩,⟨true,6214⟩⟩,
        ⟨⟨false,483⟩,⟨false,1118⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6253187655714⟩,⟨false,6254736418046⟩⟩, [
        ⟨⟨false,6229738453247⟩,⟨false,6231302874305⟩⟩,
        ⟨⟨true,486522434698⟩,⟨true,486061272264⟩⟩,
        ⟨⟨false,46732513260⟩,⟨false,46798935070⟩⟩, ⟨⟨true,4551667791⟩,⟨true,4542851743⟩⟩,
        ⟨⟨false,466689486⟩,⟨false,467819138⟩⟩, ⟨⟨true,48462702⟩,⟨true,48320233⟩⟩,
        ⟨⟨false,5133849⟩,⟨false,5152067⟩⟩, ⟨⟨true,551341⟩,⟨true,548546⟩⟩,
        ⟨⟨false,59269⟩,⟨false,60185⟩⟩, ⟨⟨true,6846⟩,⟨true,6141⟩⟩,
        ⟨⟨false,462⟩,⟨false,1143⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6253187655714⟩,⟨false,6254736418046⟩⟩,
        ⟨⟨true,488802059393⟩,⟨true,488341026441⟩⟩,
        ⟨⟨false,46966725167⟩,⟨false,47033265422⟩⟩, ⟨⟨true,4575945169⟩,⟨true,4567103560⟩⟩,
        ⟨⟨false,469266369⟩,⟨false,470400143⟩⟩, ⟨⟨true,48738783⟩,⟨true,48595713⟩⟩,
        ⟨⟨false,5163730⟩,⟨false,5182039⟩⟩, ⟨⟨true,554614⟩,⟨true,551805⟩⟩,
        ⟨⟨false,59625⟩,⟨false,60543⟩⟩, ⟨⟨true,6886⟩,⟨true,6182⟩⟩,
        ⟨⟨false,467⟩,⟨false,1150⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6263519085438⟩,⟨false,6265071145453⟩⟩, [
        ⟨⟨false,6240020985364⟩,⟨false,6241588740364⟩⟩,
        ⟨⟨true,485522372845⟩,⟨true,485060431893⟩⟩,
        ⟨⟨false,46829976473⟩,⟨false,46896522793⟩⟩, ⟨⟨true,4542149706⟩,⟨true,4533316643⟩⟩,
        ⟨⟨false,467620926⟩,⟨false,468752716⟩⟩, ⟨⟨true,48371386⟩,⟨true,48228619⟩⟩,
        ⟨⟨false,5142801⟩,⟨false,5161097⟩⟩, ⟨⟨true,550482⟩,⟨true,547635⟩⟩,
        ⟨⟨false,59332⟩,⟨false,60296⟩⟩, ⟨⟨true,6862⟩,⟨true,6109⟩⟩,
        ⟨⟨false,446⟩,⟨false,1175⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6263519085438⟩,⟨false,6265071145453⟩⟩,
        ⟨⟨true,487797222184⟩,⟨true,487335411936⟩⟩,
        ⟨⟨false,47064655690⟩,⟨false,47131320593⟩⟩, ⟨⟨true,4566381259⟩,⟨true,4557522599⟩⟩,
        ⟨⟨false,470202312⟩,⟨false,471338228⟩⟩, ⟨⟨true,48647022⟩,⟨true,48503656⟩⟩,
        ⟨⟨false,5172724⟩,⟨false,5191110⟩⟩, ⟨⟨true,553749⟩,⟨true,550888⟩⟩,
        ⟨⟨false,59688⟩,⟨false,60654⟩⟩, ⟨⟨true,6902⟩,⟨true,6150⟩⟩,
        ⟨⟨false,451⟩,⟨false,1182⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6270239087695⟩,⟨false,6271793587382⟩⟩, [
        ⟨⟨false,6246698343245⟩,⟨false,6248268561720⟩⟩,
        ⟨⟨true,484769831689⟩,⟨true,484307317805⟩⟩,
        ⟨⟨false,46914918725⟩,⟨false,46981565109⟩⟩, ⟨⟨true,4532547195⟩,⟨true,4523698527⟩⟩,
        ⟨⟨false,468708138⟩,⟨false,469842204⟩⟩, ⟨⟨true,48248115⟩,⟨true,48104999⟩⟩,
        ⟨⟨false,5156779⟩,⟨false,5175165⟩⟩, ⟨⟨true,548910⟩,⟨true,546014⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60502⟩⟩, ⟨⟨true,6865⟩,⟨true,6064⟩⟩,
        ⟨⟨false,430⟩,⟨false,1207⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6270239087695⟩,⟨false,6271793587382⟩⟩,
        ⟨⟨true,487039860068⟩,⟨true,486577477573⟩⟩,
        ⟨⟨false,47150143784⟩,⟨false,47216908931⟩⟩, ⟨⟨true,4556716851⟩,⟨true,4547842536⟩⟩,
        ⟨⟨false,471296558⟩,⟨false,472434757⟩⟩, ⟨⟨true,48522951⟩,⟨true,48379233⟩⟩,
        ⟨⟨false,5186796⟩,⟨false,5205268⟩⟩, ⟨⟨true,552171⟩,⟨true,549257⟩⟩,
        ⟨⟨false,59847⟩,⟨false,60863⟩⟩, ⟨⟨true,6905⟩,⟨true,6105⟩⟩,
        ⟨⟨false,435⟩,⟨false,1214⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5571469892042⟩,⟨false,5578193790405⟩⟩, [
        ⟨⟨false,5536444783079⟩,⟨false,5543174841008⟩⟩,
        ⟨⟨true,622134443204⟩,⟨true,620895984745⟩⟩,
        ⟨⟨false,69725395762⟩,⟨false,69919527979⟩⟩, ⟨⟨true,7868564116⟩,⟨true,7840459615⟩⟩,
        ⟨⟨false,882802888⟩,⟨false,886683420⟩⟩, ⟨⟨true,100048452⟩,⟨true,99529105⟩⟩,
        ⟨⟨false,11235485⟩,⟨false,11303503⟩⟩, ⟨⟨true,1278713⟩,⟨true,1269915⟩⟩,
        ⟨⟨false,143698⟩,⟨false,144851⟩⟩, ⟨⟨true,16443⟩,⟨true,16264⟩⟩,
        ⟨⟨false,1820⟩,⟨false,1892⟩⟩, ⟨⟨true,237⟩,⟨true,185⟩⟩], [
        ⟨⟨false,5571469892042⟩,⟨false,5578193790405⟩⟩,
        ⟨⟨true,626075420184⟩,⟨true,624834509013⟩⟩,
        ⟨⟨false,70168860681⟩,⟨false,70363627889⟩⟩, ⟨⟨true,7918674304⟩,⟨true,7890457219⟩⟩,
        ⟨⟨false,888446995⟩,⟨false,892344918⟩⟩, ⟨⟨true,100688910⟩,⟨true,100167056⟩⟩,
        ⟨⟨false,11307684⟩,⟨false,11376045⟩⟩, ⟨⟨true,1286938⟩,⟨true,1278099⟩⟩,
        ⟨⟨false,144625⟩,⟨false,145783⟩⟩, ⟨⟨true,16549⟩,⟨true,16369⟩⟩,
        ⟨⟨false,1834⟩,⟨false,1903⟩⟩, ⟨⟨true,238⟩,⟨true,186⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9077463076883⟩,⟨false,9087897657799⟩⟩, [
        ⟨⟨false,9025678496750⟩,⟨false,9036126538508⟩⟩,
        ⟨⟨true,963783231927⟩,⟨true,961891459109⟩⟩,
        ⟨⟨false,103109924692⟩,⟨false,103396864809⟩⟩,
        ⟨⟨true,11154779564⟩,⟨true,11114698144⟩⟩, ⟨⟨false,1204489265⟩,⟨false,1209833471⟩⟩,
        ⟨⟨true,131880402⟩,⟨true,131188283⟩⟩, ⟨⟨false,14356500⟩,⟨false,14444456⟩⟩,
        ⟨⟨true,1589173⟩,⟨true,1578083⟩⟩, ⟨⟨false,174161⟩,⟨false,175601⟩⟩,
        ⟨⟨true,19514⟩,⟨true,19258⟩⟩, ⟨⟨false,2096⟩,⟨false,2221⟩⟩, ⟨⟨true,293⟩,⟨true,188⟩⟩], [
        ⟨⟨false,9077463076883⟩,⟨false,9087897657799⟩⟩,
        ⟨⟨true,969368656954⟩,⟨true,967473706856⟩⟩,
        ⟨⟨false,103714882926⟩,⟨false,104002672963⟩⟩,
        ⟨⟨true,11220818979⟩,⟨true,11180589455⟩⟩, ⟨⟨false,1211700218⟩,⟨false,1217066759⟩⟩,
        ⟨⟨true,132676211⟩,⟨true,131980955⟩⟩, ⟨⟨false,14443999⟩,⟨false,14532378⟩⟩,
        ⟨⟨true,1598920⟩,⟨true,1587786⟩⟩, ⟨⟨false,175239⟩,⟨false,176684⟩⟩,
        ⟨⟨true,19637⟩,⟨true,19378⟩⟩, ⟨⟨false,2110⟩,⟨false,2233⟩⟩, ⟨⟨true,294⟩,⟨true,190⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11264119339980⟩,⟨false,11276543767267⟩⟩, [
        ⟨⟨false,11204742880562⟩,⟨false,11217186364387⟩⟩,
        ⟨⟨true,1145469875914⟩,⟨true,1143239967712⟩⟩,
        ⟨⟨false,118240057868⟩,⟨false,118569843514⟩⟩,
        ⟨⟨true,12425043345⟩,⟨true,12380130876⟩⟩, ⟨⟨false,1310581318⟩,⟨false,1316437173⟩⟩,
        ⟨⟨true,140848168⟩,⟨true,140103888⟩⟩, ⟨⟨false,15107452⟩,⟨false,15200614⟩⟩,
        ⟨⟨true,1653088⟩,⟨true,1641465⟩⟩, ⟨⟨false,179504⟩,⟨false,181035⟩⟩,
        ⟨⟨true,19998⟩,⟨true,19686⟩⟩, ⟨⟨false,2109⟩,⟨false,2283⟩⟩, ⟨⟨true,325⟩,⟨true,172⟩⟩], [
        ⟨⟨false,11264119339980⟩,⟨false,11276543767267⟩⟩,
        ⟨⟨true,1151690421910⟩,⟨true,1149457178859⟩⟩,
        ⟨⟨false,118898250909⟩,⟨false,119228953101⟩⟩,
        ⟨⟨true,12495566640⟩,⟨true,12450495899⟩⟩, ⟨⟨false,1318169095⟩,⟨false,1324048538⟩⟩,
        ⟨⟨true,141675925⟩,⟨true,140928374⟩⟩, ⟨⟨false,15197639⟩,⟨false,15291242⟩⟩,
        ⟨⟨true,1663067⟩,⟨true,1651393⟩⟩, ⟨⟨false,180597⟩,⟨false,182138⟩⟩,
        ⟨⟨true,20122⟩,⟨true,19810⟩⟩, ⟨⟨false,2123⟩,⟨false,2295⟩⟩, ⟨⟨true,326⟩,⟨true,174⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12615812572108⟩,⟨false,12629266559275⟩⟩, [
        ⟨⟨false,12553237920777⟩,⟨false,12566714520041⟩⟩,
        ⟨⟨true,1238193077139⟩,⟨true,1235790938545⟩⟩,
        ⟨⟨false,124615712528⟩,⟨false,124964509161⟩⟩,
        ⟨⟨true,12867667997⟩,⟨true,12820935376⟩⟩, ⟨⟨false,1341166004⟩,⟨false,1347184083⟩⟩,
        ⟨⟨true,142991418⟩,⟨true,142233255⟩⟩, ⟨⟨false,15256181⟩,⟨false,15350527⟩⟩,
        ⟨⟨true,1663624⟩,⟨true,1651870⟩⟩, ⟨⟨false,180214⟩,⟨false,181800⟩⟩,
        ⟨⟨true,20073⟩,⟨true,19713⟩⟩, ⟨⟨false,2093⟩,⟨false,2315⟩⟩, ⟨⟨true,357⟩,⟨true,156⟩⟩], [
        ⟨⟨false,12615812572108⟩,⟨false,12629266559275⟩⟩,
        ⟨⟨true,1244634751373⟩,⟨true,1242229269772⟩⟩,
        ⟨⟨false,125289247815⟩,⟨false,125638979577⟩⟩,
        ⟨⟨true,12939262039⟩,⟨true,12892368572⟩⟩, ⟨⟨false,1348828395⟩,⟨false,1354870339⟩⟩,
        ⟨⟨true,143824429⟩,⟨true,143062971⟩⟩, ⟨⟨false,15346736⟩,⟨false,15441526⟩⟩,
        ⟨⟨true,1673630⟩,⟨true,1661824⟩⟩, ⟨⟨false,181309⟩,⟨false,182905⟩⟩,
        ⟨⟨true,20197⟩,⟨true,19837⟩⟩, ⟨⟨false,2107⟩,⟨false,2327⟩⟩, ⟨⟨true,358⟩,⟨true,158⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13443952890675⟩,⟨false,13457914894115⟩⟩, [
        ⟨⟨false,13380163278128⟩,⟨false,13394149844679⟩⟩,
        ⟨⟨true,1282898252328⟩,⟨true,1280409632576⟩⟩,
        ⟨⟨false,127037867403⟩,⟨false,127394655735⟩⟩,
        ⟨⟨true,13000552710⟩,⟨true,12953198330⟩⟩, ⟨⟨false,1348429201⟩,⟨false,1354491927⟩⟩,
        ⟨⟨true,143395512⟩,⟨true,142634258⟩⟩, ⟨⟨false,15278420⟩,⟨false,15373001⟩⟩,
        ⟨⟨true,1664902⟩,⟨true,1653086⟩⟩, ⟨⟨false,180261⟩,⟨false,181896⟩⟩,
        ⟨⟨true,20105⟩,⟨true,19697⟩⟩, ⟨⟨false,2077⟩,⟨false,2347⟩⟩, ⟨⟨true,389⟩,⟨true,140⟩⟩], [
        ⟨⟨false,13443952890675⟩,⟨false,13457914894115⟩⟩,
        ⟨⟨true,1289406257132⟩,⟨true,1286914307469⟩⟩,
        ⟨⟨false,127715045959⟩,⟨false,128072773970⟩⟩,
        ⟨⟨true,13072348456⟩,⟨true,13024832680⟩⟩, ⟨⟨false,1356102754⟩,⟨false,1362189396⟩⟩,
        ⟨⟨true,144229149⟩,⟨true,143464598⟩⟩, ⟨⟨false,15369011⟩,⟨false,15464036⟩⟩,
        ⟨⟨true,1674908⟩,⟨true,1663046⟩⟩, ⟨⟨false,181356⟩,⟨false,183001⟩⟩,
        ⟨⟨true,20229⟩,⟨true,19821⟩⟩, ⟨⟨false,2091⟩,⟨false,2359⟩⟩, ⟨⟨true,390⟩,⟨true,142⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13946825390610⟩,⟨false,13961021369116⟩⟩, [
        ⟨⟨false,13882643875193⟩,⟨false,13896865335361⟩⟩,
        ⟨⟨true,1302637124293⟩,⟨true,1300105412440⟩⟩,
        ⟨⟨false,127818884645⟩,⟨false,128178777047⟩⟩,
        ⟨⟨true,13032047498⟩,⟨true,12984510616⟩⟩, ⟨⟨false,1349697508⟩,⟨false,1355770096⟩⟩,
        ⟨⟨true,143447896⟩,⟨true,142686106⟩⟩, ⟨⟨false,15280536⟩,⟨false,15375187⟩⟩,
        ⟨⟨true,1665016⟩,⟨true,1653150⟩⟩, ⟨⟨false,180245⟩,⟨false,181928⟩⟩,
        ⟨⟨true,20137⟩,⟨true,19681⟩⟩, ⟨⟨false,2061⟩,⟨false,2379⟩⟩, ⟨⟨true,421⟩,⟨true,124⟩⟩], [
        ⟨⟨false,13946825390610⟩,⟨false,13961021369116⟩⟩,
        ⟨⟨true,1309160833702⟩,⟨true,1306625799199⟩⟩,
        ⟨⟨false,128496699617⟩,⟨false,128857532637⟩⟩,
        ⟨⟨true,13103869360⟩,⟨true,13056170994⟩⟩, ⟨⟨false,1357372134⟩,⟨false,1363468644⟩⟩,
        ⟨⟨true,144281581⟩,⟨true,143516492⟩⟩, ⟨⟨false,15371131⟩,⟨false,15466225⟩⟩,
        ⟨⟨true,1675022⟩,⟨true,1663110⟩⟩, ⟨⟨false,181340⟩,⟨false,183033⟩⟩,
        ⟨⟨true,20261⟩,⟨true,19805⟩⟩, ⟨⟨false,2075⟩,⟨false,2391⟩⟩, ⟨⟨true,422⟩,⟨true,126⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14249474925101⟩,⟨false,14263766899789⟩⟩, [
        ⟨⟨false,14185200507030⟩,⟨false,14199518308111⟩⟩,
        ⟨⟨true,1310026673736⟩,⟨true,1307473394953⟩⟩,
        ⟨⟨false,128003791139⟩,⟨false,128364728713⟩⟩,
        ⟨⟨true,13036853487⟩,⟨true,12989276081⟩⟩, ⟨⟨false,1349823158⟩,⟨false,1355897221⟩⟩,
        ⟨⟨true,143451343⟩,⟨true,142689468⟩⟩, ⟨⟨false,15280604⟩,⟨false,15375306⟩⟩,
        ⟨⟨true,1665048⟩,⟨true,1653134⟩⟩, ⟨⟨false,180229⟩,⟨false,181960⟩⟩,
        ⟨⟨true,20169⟩,⟨true,19665⟩⟩, ⟨⟨false,2045⟩,⟨false,2411⟩⟩, ⟨⟨true,453⟩,⟨true,108⟩⟩], [
        ⟨⟨false,14249474925101⟩,⟨false,14263766899789⟩⟩,
        ⟨⟨true,1316552775552⟩,⟨true,1313996175853⟩⟩,
        ⟨⟨false,128681669241⟩,⟨false,129043547586⟩⟩,
        ⟨⟨true,13108677056⟩,⟨true,13060938155⟩⟩, ⟨⟨false,1357497832⟩,⟨false,1363595813⟩⟩,
        ⟨⟨true,144285028⟩,⟨true,143519855⟩⟩, ⟨⟨false,15371199⟩,⟨false,15466344⟩⟩,
        ⟨⟨true,1675054⟩,⟨true,1663094⟩⟩, ⟨⟨false,181324⟩,⟨false,183065⟩⟩,
        ⟨⟨true,20293⟩,⟨true,19789⟩⟩, ⟨⟨false,2059⟩,⟨false,2423⟩⟩, ⟨⟨true,454⟩,⟨true,110⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14430005306262⟩,⟨false,14444327821073⟩⟩, [
        ⟨⟨false,14365721125704⟩,⟨false,14380069537670⟩⟩,
        ⟨⟨true,1311738890018⟩,⟨true,1309174566716⟩⟩,
        ⟨⟨false,128023126484⟩,⟨false,128384300248⟩⟩,
        ⟨⟨true,13037099750⟩,⟨true,12989517919⟩⟩, ⟨⟨false,1349826338⟩,⟨false,1355900514⟩⟩,
        ⟨⟨true,143451416⟩,⟨true,142689492⟩⟩, ⟨⟨false,15280588⟩,⟨false,15375338⟩⟩,
        ⟨⟨true,1665080⟩,⟨true,1653118⟩⟩, ⟨⟨false,180213⟩,⟨false,181992⟩⟩,
        ⟨⟨true,20201⟩,⟨true,19649⟩⟩, ⟨⟨false,2029⟩,⟨false,2443⟩⟩, ⟨⟨true,485⟩,⟨true,92⟩⟩], [
        ⟨⟨false,14430005306262⟩,⟨false,14444327821073⟩⟩,
        ⟨⟨true,1318265113855⟩,⟨true,1315697469651⟩⟩,
        ⟨⟨false,128701006197⟩,⟨false,129063120743⟩⟩,
        ⟨⟨true,13108923341⟩,⟨true,13061180015⟩⟩, ⟨⟨false,1357501012⟩,⟨false,1363599107⟩⟩,
        ⟨⟨true,144285101⟩,⟨true,143519879⟩⟩, ⟨⟨false,15371183⟩,⟨false,15466376⟩⟩,
        ⟨⟨true,1675086⟩,⟨true,1663078⟩⟩, ⟨⟨false,181308⟩,⟨false,183097⟩⟩,
        ⟨⟨true,20325⟩,⟨true,19773⟩⟩, ⟨⟨false,2043⟩,⟨false,2455⟩⟩, ⟨⟨true,486⟩,⟨true,94⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14536728462809⟩,⟨false,14551068032094⟩⟩, [
        ⟨⟨false,14472441626202⟩,⟨false,14486807121133⟩⟩,
        ⟨⟨true,1311148557351⟩,⟨true,1308577910400⟩⟩,
        ⟨⟨false,128028370878⟩,⟨false,128389622827⟩⟩,
        ⟨⟨true,13037047294⟩,⟨true,12989464314⟩⟩, ⟨⟨false,1349826882⟩,⟨false,1355901118⟩⟩,
        ⟨⟨true,143451429⟩,⟨true,142689457⟩⟩, ⟨⟨false,15280572⟩,⟨false,15375370⟩⟩,
        ⟨⟨true,1665097⟩,⟨true,1653087⟩⟩, ⟨⟨false,180197⟩,⟨false,182024⟩⟩,
        ⟨⟨true,20218⟩,⟨true,19618⟩⟩, ⟨⟨false,2013⟩,⟨false,2475⟩⟩, ⟨⟨true,502⟩,⟨true,61⟩⟩], [
        ⟨⟨false,14536728462809⟩,⟨false,14551068032094⟩⟩,
        ⟨⟨true,1317674754550⟩,⟨true,1315100786939⟩⟩,
        ⟨⟨false,128706250875⟩,⟨false,129068443609⟩⟩,
        ⟨⟨true,13108870881⟩,⟨true,13061126408⟩⟩, ⟨⟨false,1357501557⟩,⟨false,1363599711⟩⟩,
        ⟨⟨true,144285114⟩,⟨true,143519844⟩⟩, ⟨⟨false,15371167⟩,⟨false,15466408⟩⟩,
        ⟨⟨true,1675103⟩,⟨true,1663047⟩⟩, ⟨⟨false,181292⟩,⟨false,183129⟩⟩,
        ⟨⟨true,20342⟩,⟨true,19742⟩⟩, ⟨⟨false,2027⟩,⟨false,2487⟩⟩, ⟨⟨true,503⟩,⟨true,63⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14599254188173⟩,⟨false,14613613663600⟩⟩, [
        ⟨⟨false,14534953385499⟩,⟨false,14549338859651⟩⟩,
        ⟨⟨true,1309859054536⟩,⟨true,1307284259584⟩⟩,
        ⟨⟨false,128056146297⟩,⟨false,128417558303⟩⟩,
        ⟨⟨true,13036425045⟩,⟨true,12988836745⟩⟩, ⟨⟨false,1349841296⟩,⟨false,1355915730⟩⟩,
        ⟨⟨true,143451106⟩,⟨true,142689085⟩⟩, ⟨⟨false,15280559⟩,⟨false,15375405⟩⟩,
        ⟨⟨true,1665113⟩,⟨true,1653055⟩⟩, ⟨⟨false,180181⟩,⟨false,182056⟩⟩,
        ⟨⟨true,20234⟩,⟨true,19586⟩⟩, ⟨⟨false,1997⟩,⟨false,2507⟩⟩, ⟨⟨true,518⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14599254188173⟩,⟨false,14613613663600⟩⟩,
        ⟨⟨true,1316384938810⟩,⟨true,1313806824058⟩⟩,
        ⟨⟨false,128734033552⟩,⟨false,129096386341⟩⟩,
        ⟨⟨true,13108248458⟩,⟨true,13060498667⟩⟩, ⟨⟨false,1357515977⟩,⟨false,1363614326⟩⟩,
        ⟨⟨true,144284791⟩,⟨true,143519472⟩⟩, ⟨⟨false,15371154⟩,⟨false,15466443⟩⟩,
        ⟨⟨true,1675119⟩,⟨true,1663015⟩⟩, ⟨⟨false,181276⟩,⟨false,183161⟩⟩,
        ⟨⟨true,20358⟩,⟨true,19710⟩⟩, ⟨⟨false,2011⟩,⟨false,2519⟩⟩, ⟨⟨true,519⟩,⟨true,31⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14635560822980⟩,⟨false,14649937780898⟩⟩, [
        ⟨⟨false,14571236325459⟩,⟨false,14585639355854⟩⟩,
        ⟨⟨true,1308559859614⟩,⟨true,1305982226095⟩⟩,
        ⟨⟨false,128103353359⟩,⟨false,128464950557⟩⟩,
        ⟨⟨true,13034684838⟩,⟨true,12987086862⟩⟩, ⟨⟨false,1349906320⟩,⟨false,1355981263⟩⟩,
        ⟨⟨true,143448666⟩,⟨true,142686576⟩⟩, ⟨⟨false,15280627⟩,⟨false,15375524⟩⟩,
        ⟨⟨true,1665129⟩,⟨true,1653023⟩⟩, ⟨⟨false,180165⟩,⟨false,182088⟩⟩,
        ⟨⟨true,20250⟩,⟨true,19554⟩⟩, ⟨⟨false,1981⟩,⟨false,2539⟩⟩, ⟨⟨true,534⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14635560822980⟩,⟨false,14649937780898⟩⟩,
        ⟨⟨true,1315084870492⟩,⟨true,1312503918306⟩⟩,
        ⟨⟨false,128781273260⟩,⟨false,129143811247⟩⟩,
        ⟨⟨true,13106507017⟩,⟨true,13058747546⟩⟩, ⟨⟨false,1357581048⟩,⟨false,1363679908⟩⟩,
        ⟨⟨true,144282349⟩,⟨true,143516962⟩⟩, ⟨⟨false,15371222⟩,⟨false,15466562⟩⟩,
        ⟨⟨true,1675135⟩,⟨true,1662983⟩⟩, ⟨⟨false,181260⟩,⟨false,183193⟩⟩,
        ⟨⟨true,20374⟩,⟨true,19678⟩⟩, ⟨⟨false,1995⟩,⟨false,2551⟩⟩, ⟨⟨true,535⟩,⟨false,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14656455729608⟩,⟨false,14670846254012⟩⟩, [
        ⟨⟨false,14592103732270⟩,⟨false,14606520386073⟩⟩,
        ⟨⟨true,1307494194909⟩,⟨true,1304914574865⟩⟩,
        ⟨⟨false,128158171195⟩,⟨false,128519943850⟩⟩,
        ⟨⟨true,13031844337⟩,⟨true,12984233628⟩⟩, ⟨⟨false,1350054550⟩,⟨false,1356130380⟩⟩,
        ⟨⟨true,143440898⟩,⟨true,142678706⟩⟩, ⟨⟨false,15281015⟩,⟨false,15375963⟩⟩,
        ⟨⟨true,1665131⟩,⟨true,1652977⟩⟩, ⟨⟨false,180149⟩,⟨false,182120⟩⟩,
        ⟨⟨true,20266⟩,⟨true,19522⟩⟩, ⟨⟨false,1965⟩,⟨false,2571⟩⟩, ⟨⟨true,550⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14656455729608⟩,⟨false,14670846254012⟩⟩,
        ⟨⟨true,1314017780881⟩,⟨true,1311434843165⟩⟩,
        ⟨⟨false,128836165466⟩,⟨false,129198878947⟩⟩,
        ⟨⟨true,13103662610⟩,⟨true,13055890396⟩⟩, ⟨⟨false,1357729486⟩,⟨false,1363829235⟩⟩,
        ⟨⟨true,144274572⟩,⟨true,143509082⟩⟩, ⟨⟨false,15371611⟩,⟨false,15467001⟩⟩,
        ⟨⟨true,1675137⟩,⟨true,1662937⟩⟩, ⟨⟨false,181244⟩,⟨false,183225⟩⟩,
        ⟨⟨true,20390⟩,⟨true,19646⟩⟩, ⟨⟨false,1979⟩,⟨false,2583⟩⟩, ⟨⟨true,551⟩,⟨false,33⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14668374241966⟩,⟨false,14682774558811⟩⟩, [
        ⟨⟨false,14603995821295⟩,⟨false,14618422304687⟩⟩,
        ⟨⟨true,1306704445622⟩,⟨true,1304123404211⟩⟩,
        ⟨⟨false,128210845589⟩,⟨false,128572769481⟩⟩,
        ⟨⟨true,13028315678⟩,⟨true,12980691042⟩⟩, ⟨⟨false,1350291955⟩,⟨false,1356368999⟩⟩,
        ⟨⟨true,143424876⟩,⟨true,142662543⟩⟩, ⟨⟨false,15282078⟩,⟨false,15377084⟩⟩,
        ⟨⟨true,1665081⟩,⟨true,1652879⟩⟩, ⟨⟨false,180133⟩,⟨false,182152⟩⟩,
        ⟨⟨true,20282⟩,⟨true,19490⟩⟩, ⟨⟨false,1949⟩,⟨false,2603⟩⟩, ⟨⟨true,566⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14668374241966⟩,⟨false,14682774558811⟩⟩,
        ⟨⟨true,1313226261448⟩,⟨true,1310641903022⟩⟩,
        ⟨⟨false,128888958956⟩,⟨false,129251823769⟩⟩,
        ⟨⟨true,13100125908⟩,⟨true,13052339748⟩⟩, ⟨⟨false,1357967438⟩,⟨false,1364068401⟩⟩,
        ⟨⟨true,144258516⟩,⟨true,143492880⟩⟩, ⟨⟨false,15372679⟩,⟨false,15468124⟩⟩,
        ⟨⟨true,1675087⟩,⟨true,1662837⟩⟩, ⟨⟨false,181228⟩,⟨false,183257⟩⟩,
        ⟨⟨true,20406⟩,⟨true,19614⟩⟩, ⟨⟨false,1963⟩,⟨false,2615⟩⟩, ⟨⟨true,567⟩,⟨false,65⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14675112239450⟩,⟨false,14689519284575⟩⟩, [
        ⟨⟨false,14610711190282⟩,⟨false,14625144422645⟩⟩,
        ⟨⟨true,1306154922212⟩,⟨true,1303572868799⟩⟩,
        ⟨⟨false,128255943605⟩,⟨false,128617990417⟩⟩,
        ⟨⟨true,13024603874⟩,⟨true,12976965644⟩⟩, ⟨⟨false,1350598342⟩,⟨false,1356676811⟩⟩,
        ⟨⟨true,143399534⟩,⟨true,142637014⟩⟩, ⟨⟨false,15284160⟩,⟨false,15379227⟩⟩,
        ⟨⟨true,1664929⟩,⟨true,1652678⟩⟩, ⟨⟨false,180123⟩,⟨false,182190⟩⟩,
        ⟨⟨true,20298⟩,⟨true,19458⟩⟩, ⟨⟨false,1933⟩,⟨false,2635⟩⟩, ⟨⟨true,582⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14675112239450⟩,⟨false,14689519284575⟩⟩,
        ⟨⟨true,1312674875522⟩,⟨true,1310089505164⟩⟩,
        ⟨⟨false,128934210713⟩,⟨false,129297198588⟩⟩,
        ⟨⟨true,13096401375⟩,⟨true,13048601598⟩⟩, ⟨⟨false,1358274878⟩,⟨false,1364377271⟩⟩,
        ⟨⟨true,144233084⟩,⟨true,143467263⟩⟩, ⟨⟨false,15374769⟩,⟨false,15470275⟩⟩,
        ⟨⟨true,1674935⟩,⟨true,1662636⟩⟩, ⟨⟨false,181218⟩,⟨false,183295⟩⟩,
        ⟨⟨true,20422⟩,⟨true,19582⟩⟩, ⟨⟨false,1947⟩,⟨false,2647⟩⟩, ⟨⟨true,583⟩,⟨false,97⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14678887672843⟩,⟨false,14693299173363⟩⟩, [
        ⟨⟨false,14614468717034⟩,⟨false,14628906414106⟩⟩,
        ⟨⟨true,1305789197689⟩,⟨true,1303206437001⟩⟩,
        ⟨⟨false,128291613822⟩,⟨false,128653756843⟩⟩,
        ⟨⟨true,13021117700⟩,⟨true,12973467169⟩⟩, ⟨⟨false,1350939758⟩,⟨false,1357019740⟩⟩,
        ⟨⟨true,143366048⟩,⟨true,142603311⟩⟩, ⟨⟨false,15287432⟩,⟨false,15382567⟩⟩,
        ⟨⟨true,1664629⟩,⟨true,1652326⟩⟩, ⟨⟨false,180131⟩,⟨false,182246⟩⟩,
        ⟨⟨true,20314⟩,⟨true,19426⟩⟩, ⟨⟨false,1917⟩,⟨false,2667⟩⟩, ⟨⟨true,598⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14678887672843⟩,⟨false,14693299173363⟩⟩,
        ⟨⟨true,1312307400855⟩,⟨true,1309721322775⟩⟩,
        ⟨⟨false,128970052338⟩,⟨false,129333136606⟩⟩,
        ⟨⟨true,13092898382⟩,⟨true,13045086268⟩⟩, ⟨⟨false,1358617949⟩,⟨false,1364721859⟩⟩,
        ⟨⟨true,144199434⟩,⟨true,143433396⟩⟩, ⟨⟨false,15378057⟩,⟨false,15473629⟩⟩,
        ⟨⟨true,1674632⟩,⟨true,1662284⟩⟩, ⟨⟨false,181226⟩,⟨false,183351⟩⟩,
        ⟨⟨true,20438⟩,⟨true,19550⟩⟩, ⟨⟨false,1931⟩,⟨false,2679⟩⟩, ⟨⟨true,599⟩,⟨false,129⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14680984342233⟩,⟨false,14695398707329⟩⟩, [
        ⟨⟨false,14616552023621⟩,⟨false,14630992587673⟩⟩,
        ⟨⟨true,1305553970994⟩,⟨true,1302970726488⟩⟩,
        ⟨⟨false,128318214649⟩,⟨false,128680430844⟩⟩,
        ⟨⟨true,13018104869⟩,⟨true,12970443832⟩⟩, ⟨⟨false,1351281512⟩,⟨false,1357362973⟩⟩,
        ⟨⟨true,143327240⟩,⟨true,142564264⟩⟩, ⟨⟨false,15291826⟩,⟨false,15387036⟩⟩,
        ⟨⟨true,1664149⟩,⟨true,1651795⟩⟩, ⟨⟨false,180164⟩,⟨false,182329⟩⟩,
        ⟨⟨true,20330⟩,⟨true,19394⟩⟩, ⟨⟨false,1901⟩,⟨false,2699⟩⟩, ⟨⟨true,614⟩,⟨false,163⟩⟩], [
        ⟨⟨false,14680984342233⟩,⟨false,14695398707329⟩⟩,
        ⟨⟨true,1312070660636⟩,⟨true,1309484097944⟩⟩,
        ⟨⟨false,128996824859⟩,⟨false,129359982515⟩⟩,
        ⟨⟨true,13089866042⟩,⟨true,13042043385⟩⟩, ⟨⟨false,1358961925⟩,⟨false,1365067317⟩⟩,
        ⟨⟨true,144160372⟩,⟨true,143394097⟩⟩, ⟨⟨false,15382480⟩,⟨false,15478127⟩⟩,
        ⟨⟨true,1674149⟩,⟨true,1661750⟩⟩, ⟨⟨false,181260⟩,⟨false,183434⟩⟩,
        ⟨⟨true,20454⟩,⟨true,19518⟩⟩, ⟨⟨false,1915⟩,⟨false,2711⟩⟩, ⟨⟨true,615⟩,⟨false,161⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,520304609572⟩,⟨true,510487541467⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,520304609572⟩,⟨true,510487541467⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z29B1
