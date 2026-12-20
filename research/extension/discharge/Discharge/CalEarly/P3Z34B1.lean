import Discharge.CalEarly.P3Z34D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z34B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z34D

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

private def midA : Iv := ⟨⟨false,22475053421974⟩,⟨false,22477091660838⟩⟩
private def halfA : Iv := ⟨⟨false,4008595097169⟩,⟨false,4008658328128⟩⟩
private def midB : Iv := ⟨⟨false,30627851873781⟩,⟨false,30628902608691⟩⟩
private def halfB : Iv := ⟨⟨false,4143152619725⟩,⟨false,4144203354635⟩⟩
private def midDiff : Iv := ⟨⟨true,8152798451808⟩,⟨true,8151810947851⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135290362567⟩,⟨true,4135238012363⟩⟩,
    ⟨⟨false,131953247626⟩,⟨false,131954171725⟩⟩, ⟨⟨false,1170397883⟩,⟨false,1170488732⟩⟩,
    ⟨⟨true,13624869⟩,⟨true,13624741⟩⟩, ⟨⟨true,1038910⟩,⟨true,1038819⟩⟩,
    ⟨⟨false,10969⟩,⟨false,10973⟩⟩, ⟨⟨false,1342⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135236340338⟩,⟨false,4135292070508⟩⟩,
    ⟨⟨false,131782201175⟩,⟨false,131818206824⟩⟩, ⟨⟨false,1455142138⟩,⟨false,1455811607⟩⟩,
    ⟨⟨true,12414872⟩,⟨true,12402307⟩⟩, ⟨⟨true,1305879⟩,⟨true,1304614⟩⟩,
    ⟨⟨false,5556⟩,⟨false,5580⟩⟩, ⟨⟨false,2005⟩,⟨false,2013⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1786109630354⟩,⟨false,1786694766467⟩⟩, [
        ⟨⟨false,1774904344345⟩,⟨false,1775494765401⟩⟩,
        ⟨⟨true,199060029060⟩,⟨true,198902508343⟩⟩,
        ⟨⟨false,22320426846⟩,⟨false,22348582846⟩⟩, ⟨⟨true,2512536031⟩,⟨true,2508168696⟩⟩,
        ⟨⟨false,282226086⟩,⟨false,282855880⟩⟩, ⟨⟨true,31886161⟩,⟨true,31799249⟩⟩,
        ⟨⟨false,3587627⟩,⟨false,3599290⟩⟩, ⟨⟨true,406832⟩,⟨true,405273⟩⟩,
        ⟨⟨false,45827⟩,⟨false,46058⟩⟩, ⟨⟨true,5241⟩,⟨true,5169⟩⟩,
        ⟨⟨false,565⟩,⟨false,618⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1786109630354⟩,⟨false,1786694766467⟩⟩,
        ⟨⟨true,200319198987⟩,⟨true,200161667595⟩⟩,
        ⟨⟨false,22462112076⟩,⟨false,22490338739⟩⟩, ⟨⟨true,2528516209⟩,⟨true,2524132924⟩⟩,
        ⟨⟨false,284027213⟩,⟨false,284659724⟩⟩, ⟨⟨true,32090046⟩,⟨true,32002721⟩⟩,
        ⟨⟨false,3610639⟩,⟨false,3622368⟩⟩, ⟨⟨true,409447⟩,⟨true,407877⟩⟩,
        ⟨⟨false,46123⟩,⟨false,46353⟩⟩, ⟨⟨true,5275⟩,⟨true,5203⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3090571483326⟩,⟨false,3091534480799⟩⟩, [
        ⟨⟨false,3073156893301⟩,⟨false,3074129038083⟩⟩,
        ⟨⟨true,325807102972⟩,⟨true,325545583755⟩⟩,
        ⟨⟨false,34696951208⟩,⟨false,34741960229⟩⟩, ⟨⟨true,3726578507⟩,⟨true,3719889908⟩⟩,
        ⟨⟨false,401071827⟩,⟨false,401996766⟩⟩, ⟨⟨true,43598936⟩,⟨true,43476205⟩⟩,
        ⟨⟨false,4736904⟩,⟨false,4752799⟩⟩, ⟨⟨true,520642⟩,⟨true,518567⟩⟩,
        ⟨⟨false,56996⟩,⟨false,57325⟩⟩, ⟨⟨true,6378⟩,⟨true,6251⟩⟩,
        ⟨⟨false,650⟩,⟨false,754⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3090571483326⟩,⟨false,3091534480799⟩⟩,
        ⟨⟨true,327674157386⟩,⟨true,327412668365⟩⟩,
        ⟨⟨false,34898262287⟩,⟨false,34943371832⟩⟩, ⟨⟨true,3748423497⟩,⟨true,3741712612⟩⟩,
        ⟨⟨false,403449568⟩,⟨false,404378200⟩⟩, ⟨⟨true,43859797⟩,⟨true,43736529⟩⟩,
        ⟨⟨false,4765528⟩,⟨false,4781512⟩⟩, ⟨⟨true,523814⟩,⟨true,521727⟩⟩,
        ⟨⟨false,57345⟩,⟨false,57674⟩⟩, ⟨⟨true,6417⟩,⟨true,6291⟩⟩,
        ⟨⟨false,656⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4035391765600⟩,⟨false,4036592649770⟩⟩, [
        ⟨⟨false,4014719003527⟩,⟨false,4015931679632⟩⟩,
        ⟨⟨true,403991632341⟩,⟨true,403661766161⟩⟩,
        ⟨⟨false,41194385685⟩,⟨false,41249222312⟩⟩, ⟨⟨true,4269550463⟩,⟨true,4261686992⟩⟩,
        ⟨⟨false,446362331⟩,⟨false,447416054⟩⟩, ⟨⟨true,47407557⟩,⟨true,47271374⟩⟩,
        ⟨⟨false,5055668⟩,⟨false,5072947⟩⟩, ⟨⟨true,547630⟩,⟨true,545389⟩⟩,
        ⟨⟨false,59235⟩,⟨false,59627⟩⟩, ⟨⟨true,6595⟩,⟨true,6417⟩⟩,
        ⟨⟨false,642⟩,⟨false,795⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4035391765600⟩,⟨false,4036592649770⟩⟩,
        ⟨⟨true,406130333784⟩,⟨true,405800539605⟩⟩,
        ⟨⟨false,41418408242⟩,⟨false,41473357250⟩⟩, ⟨⟨true,4293300924⟩,⟨true,4285412850⟩⟩,
        ⟨⟨false,448899930⟩,⟨false,449957651⟩⟩, ⟨⟨true,47681914⟩,⟨true,47545155⟩⟩,
        ⟨⟨false,5085431⟩,⟨false,5102802⟩⟩, ⟨⟨true,550898⟩,⟨true,548647⟩⟩,
        ⟨⟨false,59596⟩,⟨false,59984⟩⟩, ⟨⟨true,6634⟩,⟨true,6458⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4714066347941⟩,⟨false,4715412426473⟩⟩, [
        ⟨⟨false,4691803688399⟩,⟨false,4693163253891⟩⟩,
        ⟨⟨true,450288676759⟩,⟨true,449913968799⟩⟩,
        ⟨⟨false,44365934922⟩,⟨false,44426315432⟩⟩, ⟨⟨true,4488395413⟩,⟨true,4479974699⟩⟩,
        ⟨⟨false,461441185⟩,⟨false,462545962⟩⟩, ⟨⟨true,48457323⟩,⟨true,48316671⟩⟩,
        ⟨⟨false,5128366⟩,⟨false,5146050⟩⟩, ⟨⟨true,552757⟩,⟨true,550443⟩⟩,
        ⟨⟨false,59566⟩,⟨false,60009⟩⟩, ⟨⟨true,6644⟩,⟨true,6418⟩⟩,
        ⟨⟨false,626⟩,⟨false,827⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4714066347941⟩,⟨false,4715412426473⟩⟩,
        ⟨⟨true,452536778287⟩,⟨true,452162170448⟩⟩,
        ⟨⟨false,44597516597⟩,⟨false,44658013857⟩⟩, ⟨⟨true,4512670654⟩,⟨true,4504224582⟩⟩,
        ⟨⟨false,464015238⟩,⟨false,465124095⟩⟩, ⟨⟨true,48734231⟩,⟨true,48592998⟩⟩,
        ⟨⟨false,5158309⟩,⟨false,5176083⟩⟩, ⟨⟨true,556037⟩,⟨true,553714⟩⟩,
        ⟨⟨false,59927⟩,⟨false,60367⟩⟩, ⟨⟨true,6683⟩,⟨true,6459⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5197535214819⟩,⟨false,5198966453048⟩⟩, [
        ⟨⟨false,5174573278301⟩,⟨false,5176019006911⟩⟩,
        ⟨⟨true,476188933324⟩,⟨true,475784783583⟩⟩,
        ⟨⟨false,45760959581⟩,⟨false,45824321933⟩⟩, ⟨⟨true,4564315573⟩,⟨true,4555654396⟩⟩,
        ⟨⟨false,465570801⟩,⟨false,466693193⟩⟩, ⟨⟨true,48685164⟩,⟨true,48543261⟩⟩,
        ⟨⟨false,5140851⟩,⟨false,5158650⟩⟩, ⟨⟨true,553479⟩,⟨true,551112⟩⟩,
        ⟨⟨false,59580⟩,⟨false,60072⟩⟩, ⟨⟨true,6676⟩,⟨true,6402⟩⟩,
        ⟨⟨false,610⟩,⟨false,859⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5197535214819⟩,⟨false,5198966453048⟩⟩,
        ⟨⟨true,478474955913⟩,⟨true,478070920863⟩⟩,
        ⟨⟨false,45994611304⟩,⟨false,46058091858⟩⟩, ⟨⟨true,4588704616⟩,⟨true,4580017867⟩⟩,
        ⟨⟨false,468151120⟩,⟨false,469277608⟩⟩, ⟨⟨true,48962421⟩,⟨true,48819934⟩⟩,
        ⟨⟨false,5170811⟩,⟨false,5188701⟩⟩, ⟨⟨true,556760⟩,⟨true,554383⟩⟩,
        ⟨⟨false,59941⟩,⟨false,60430⟩⟩, ⟨⟨true,6715⟩,⟨true,6443⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5539097564347⟩,⟨false,5540576073054⟩⟩, [
        ⟨⟨false,5515874930905⟩,⟨false,5517368461644⟩⟩,
        ⟨⟨true,489449959338⟩,⟨true,489026402096⟩⟩,
        ⟨⟨false,46280870805⟩,⟨false,46345719578⟩⟩, ⟨⟨true,4585051499⟩,⟨true,4576301099⟩⟩,
        ⟨⟨false,466399507⟩,⟨false,467526780⟩⟩, ⟨⟨true,48719023⟩,⟨true,48576839⟩⟩,
        ⟨⟨false,5142203⟩,⟨false,5160060⟩⟩, ⟨⟨true,553560⟩,⟨true,551144⟩⟩,
        ⟨⟨false,59564⟩,⟨false,60104⟩⟩, ⟨⟨true,6708⟩,⟨true,6386⟩⟩,
        ⟨⟨false,594⟩,⟨false,891⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5539097564347⟩,⟨false,5540576073054⟩⟩,
        ⟨⟨true,491746328967⟩,⟨true,491322892051⟩⟩,
        ⟨⟨false,46514938063⟩,⟨false,46579905456⟩⟩, ⟨⟨true,4609457432⟩,⟨true,4600681416⟩⟩,
        ⟨⟨false,468980512⟩,⟨false,470111885⟩⟩, ⟨⟨true,48996309⟩,⟨true,48853542⟩⟩,
        ⟨⟨false,5172163⟩,⟨false,5190111⟩⟩, ⟨⟨true,556841⟩,⟨true,554415⟩⟩,
        ⟨⟨false,59925⟩,⟨false,60462⟩⟩, ⟨⟨true,6747⟩,⟨true,6427⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5778410416165⟩,⟨false,5779913022102⟩⟩, [
        ⟨⟨false,5755116764638⟩,⟨false,5756634623653⟩⟩,
        ⟨⟨true,495189934391⟩,⟨true,494753489780⟩⟩,
        ⟨⟨false,46422332450⟩,⟨false,46487821247⟩⟩, ⟨⟨true,4588669284⟩,⟨true,4579893985⟩⟩,
        ⟨⟨false,466492970⟩,⟨false,467621161⟩⟩, ⟨⟨true,48721556⟩,⟨true,48579300⟩⟩,
        ⟨⟨false,5142246⟩,⟨false,5160151⟩⟩, ⟨⟨true,553592⟩,⟨true,551128⟩⟩,
        ⟨⟨false,59548⟩,⟨false,60136⟩⟩, ⟨⟨true,6740⟩,⟨true,6370⟩⟩,
        ⟨⟨false,578⟩,⟨false,923⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5778410416165⟩,⟨false,5779913022102⟩⟩,
        ⟨⟨true,497488106359⟩,⟨true,497051783342⟩⟩,
        ⟨⟨false,46656446637⟩,⟨false,46722054140⟩⟩, ⟨⟨true,4613076469⟩,⟨true,4604275548⟩⟩,
        ⟨⟨false,469074010⟩,⟨false,470206299⟩⟩, ⟨⟨true,48998842⟩,⟨true,48856003⟩⟩,
        ⟨⟨false,5172206⟩,⟨false,5190202⟩⟩, ⟨⟨true,556873⟩,⟨true,554399⟩⟩,
        ⟨⟨false,59909⟩,⟨false,60494⟩⟩, ⟨⟨true,6779⟩,⟨true,6411⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5944696766531⟩,⟨false,5946209854942⟩⟩, [
        ⟨⟨false,5921394760216⟩,⟨false,5922923156138⟩⟩,
        ⟨⟨true,496697089592⟩,⟨true,496251997892⟩⟩,
        ⟨⟨false,46438896548⟩,⟨false,46504566159⟩⟩, ⟨⟨true,4588875291⟩,⟨true,4580096657⟩⟩,
        ⟨⟨false,466495579⟩,⟨false,467623865⟩⟩, ⟨⟨true,48721619⟩,⟨true,48579315⟩⟩,
        ⟨⟨false,5142230⟩,⟨false,5160183⟩⟩, ⟨⟨true,553624⟩,⟨true,551112⟩⟩,
        ⟨⟨false,59532⟩,⟨false,60168⟩⟩, ⟨⟨true,6772⟩,⟨true,6354⟩⟩,
        ⟨⟨false,562⟩,⟨false,955⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5944696766531⟩,⟨false,5946209854942⟩⟩,
        ⟨⟨true,498995363738⟩,⟨true,498550393621⟩⟩,
        ⟨⟨false,46673012056⟩,⟨false,46738800386⟩⟩, ⟨⟨true,4613282493⟩,⟨true,4604478238⟩⟩,
        ⟨⟨false,469076619⟩,⟨false,470209004⟩⟩, ⟨⟨true,48998905⟩,⟨true,48856018⟩⟩,
        ⟨⟨false,5172190⟩,⟨false,5190234⟩⟩, ⟨⟨true,556905⟩,⟨true,554383⟩⟩,
        ⟨⟨false,59893⟩,⟨false,60526⟩⟩, ⟨⟨true,6811⟩,⟨true,6395⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6059283316315⟩,⟨false,6060803586237⟩⟩, [
        ⟨⟨false,6035978196373⟩,⟨false,6037513801233⟩⟩,
        ⟨⟨true,496017597393⟩,⟨true,495566617841⟩⟩,
        ⟨⟨false,46445056598⟩,⟨false,46510805455⟩⟩, ⟨⟨true,4588812311⟩,⟨true,4580032473⟩⟩,
        ⟨⟨false,466496250⟩,⟨false,467624599⟩⟩, ⟨⟨true,48721632⟩,⟨true,48579280⟩⟩,
        ⟨⟨false,5142214⟩,⟨false,5160215⟩⟩, ⟨⟨true,553641⟩,⟨true,551081⟩⟩,
        ⟨⟨false,59516⟩,⟨false,60200⟩⟩, ⟨⟨true,6789⟩,⟨true,6323⟩⟩,
        ⟨⟨false,546⟩,⟨false,987⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6059283316315⟩,⟨false,6060803586237⟩⟩,
        ⟨⟨true,498315839611⟩,⟨true,497864981916⟩⟩,
        ⟨⟨false,46679172451⟩,⟨false,46745040037⟩⟩, ⟨⟨true,4613219509⟩,⟨true,4604414050⟩⟩,
        ⟨⟨false,469077290⟩,⟨false,470209738⟩⟩, ⟨⟨true,48998918⟩,⟨true,48855983⟩⟩,
        ⟨⟨false,5172174⟩,⟨false,5190266⟩⟩, ⟨⟨true,556922⟩,⟨true,554352⟩⟩,
        ⟨⟨false,59877⟩,⟨false,60558⟩⟩, ⟨⟨true,6828⟩,⟨true,6364⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6137589497317⟩,⟨false,6139117963559⟩⟩, [
        ⟨⟨false,6114266311725⟩,⟨false,6115810190470⟩⟩,
        ⟨⟨true,494374291544⟩,⟨true,493919237865⟩⟩,
        ⟨⟨false,46481024357⟩,⟨false,46546935519⟩⟩, ⟨⟨true,4587994858⟩,⟨true,4579209346⟩⟩,
        ⟨⟨false,466515441⟩,⟨false,467643995⟩⟩, ⟨⟨true,48721190⟩,⟨true,48578788⟩⟩,
        ⟨⟨false,5142204⟩,⟨false,5160253⟩⟩, ⟨⟨true,553657⟩,⟨true,551049⟩⟩,
        ⟨⟨false,59500⟩,⟨false,60232⟩⟩, ⟨⟨true,6805⟩,⟨true,6291⟩⟩,
        ⟨⟨false,530⟩,⟨false,1019⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6137589497317⟩,⟨false,6139117963559⟩⟩,
        ⟨⟨true,496672123045⟩,⟨true,496217192252⟩⟩,
        ⟨⟨false,46715149859⟩,⟨false,46781179745⟩⟩, ⟨⟨true,4612401823⟩,⟨true,4603590688⟩⟩,
        ⟨⟨false,469096486⟩,⟨false,470229140⟩⟩, ⟨⟨true,48998476⟩,⟨true,48855491⟩⟩,
        ⟨⟨false,5172164⟩,⟨false,5190304⟩⟩, ⟨⟨true,556938⟩,⟨true,554320⟩⟩,
        ⟨⟨false,59861⟩,⟨false,60590⟩⟩, ⟨⟨true,6844⟩,⟨true,6332⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6190659967464⟩,⟨false,6192196233857⟩⟩, [
        ⟨⟨false,6167301582716⟩,⟨false,6168853352047⟩⟩,
        ⟨⟨true,492458832171⟩,⟨true,492000921806⟩⟩,
        ⟨⟨false,46551209984⟩,⟨false,46617316410⟩⟩, ⟨⟨true,4585386821⟩,⟨true,4576590661⟩⟩,
        ⟨⟨false,466613639⟩,⟨false,467742774⟩⟩, ⟨⟨true,48717467⟩,⟨true,48574994⟩⟩,
        ⟨⟨false,5142325⟩,⟨false,5160422⟩⟩, ⟨⟨true,553673⟩,⟨true,551017⟩⟩,
        ⟨⟨false,59484⟩,⟨false,60264⟩⟩, ⟨⟨true,6821⟩,⟨true,6259⟩⟩,
        ⟨⟨false,514⟩,⟨false,1051⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6190659967464⟩,⟨false,6192196233857⟩⟩,
        ⟨⟨true,494755355698⟩,⟨true,494297569870⟩⟩,
        ⟨⟨false,46785384754⟩,⟨false,46851609892⟩⟩, ⟨⟨true,4609791906⟩,⟨true,4600970119⟩⟩,
        ⟨⟨false,469194753⟩,⟨false,470327994⟩⟩, ⟨⟨true,48994752⟩,⟨true,48851693⟩⟩,
        ⟨⟨false,5172285⟩,⟨false,5190473⟩⟩, ⟨⟨true,556954⟩,⟨true,554288⟩⟩,
        ⟨⟨false,59845⟩,⟨false,60622⟩⟩, ⟨⟨true,6860⟩,⟨true,6300⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6226330066526⟩,⟨false,6227873095783⟩⟩, [
        ⟨⟨false,6202924331046⟩,⟨false,6204482946864⟩⟩,
        ⟨⟨true,490631096719⟩,⟨true,490171160360⟩⟩,
        ⟨⟨false,46645666119⟩,⟨false,46711966805⟩⟩, ⟨⟨true,4580470199⟩,⟨true,4571659538⟩⟩,
        ⟨⟨false,466871346⟩,⟨false,468001510⟩⟩, ⟨⟨true,48703889⟩,⟨true,48561305⟩⟩,
        ⟨⟨false,5143023⟩,⟨false,5161171⟩⟩, ⟨⟨true,553658⟩,⟨true,550954⟩⟩,
        ⟨⟨false,59468⟩,⟨false,60296⟩⟩, ⟨⟨true,6837⟩,⟨true,6227⟩⟩,
        ⟨⟨false,498⟩,⟨false,1083⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6226330066526⟩,⟨false,6227873095783⟩⟩,
        ⟨⟨true,492925155647⟩,⟨true,492465345746⟩⟩,
        ⟨⟨false,46879970087⟩,⟨false,46946389493⟩⟩, ⟨⟨true,4604868465⟩,⟨true,4596032171⟩⟩,
        ⟨⟨false,469452818⟩,⟨false,470587092⟩⟩, ⟨⟨true,48981154⟩,⟨true,48837981⟩⟩,
        ⟨⟨false,5172985⟩,⟨false,5191223⟩⟩, ⟨⟨true,556939⟩,⟨true,554225⟩⟩,
        ⟨⟨false,59829⟩,⟨false,60654⟩⟩, ⟨⟨true,6876⟩,⟨true,6268⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6250106690218⟩,⟨false,6251655248086⟩⟩, [
        ⟨⟨false,6226648033082⟩,⟨false,6228212245986⟩⟩,
        ⟨⟨true,489051953362⟩,⟨true,488590567800⟩⟩,
        ⟨⟨false,46751233311⟩,⟨false,46817709779⟩⟩, ⟨⟨true,4573382264⟩,⟨true,4564554743⟩⟩,
        ⟨⟨false,467349271⟩,⟨false,468480936⟩⟩, ⟨⟨true,48671549⟩,⟨true,48528795⟩⟩,
        ⟨⟨false,5145201⟩,⟨false,5163404⟩⟩, ⟨⟨true,553531⟩,⟨true,550779⟩⟩,
        ⟨⟨false,59454⟩,⟨false,60330⟩⟩, ⟨⟨true,6853⟩,⟨true,6195⟩⟩,
        ⟨⟨false,482⟩,⟨false,1115⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6250106690218⟩,⟨false,6251655248086⟩⟩,
        ⟨⟨true,491342459145⟩,⟨true,490881201858⟩⟩,
        ⟨⟨false,46985776875⟩,⟨false,47052372101⟩⟩, ⟨⟨true,4597764306⟩,⟨true,4588911134⟩⟩,
        ⟨⟨false,469931842⟩,⟨false,471067625⟩⟩, ⟨⟨true,48948738⟩,⟨true,48805397⟩⟩,
        ⟨⟨false,5175166⟩,⟨false,5193463⟩⟩, ⟨⟨true,556812⟩,⟨true,554050⟩⟩,
        ⟨⟨false,59815⟩,⟨false,60688⟩⟩, ⟨⟨true,6892⟩,⟨true,6236⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6265824446161⟩,⟨false,6267377338373⟩⟩, [
        ⟨⟨false,6242312970088⟩,⟨false,6243881568884⟩⟩,
        ⟨⟨true,487769257946⟩,⟨true,487306820822⟩⟩,
        ⟨⟨false,46856564845⟩,⟨false,46923191819⟩⟩, ⟨⟨true,4564707646⟩,⟨true,4555862566⟩⟩,
        ⟨⟨false,468065725⟩,⟨false,469199276⟩⟩, ⟨⟨true,48612226⟩,⟨true,48469238⟩⟩,
        ⟨⟨false,5150108⟩,⟨false,5168380⟩⟩, ⟨⟨true,553143⟩,⟨true,550342⟩⟩,
        ⟨⟨false,59464⟩,⟨false,60389⟩⟩, ⟨⟨true,6869⟩,⟨true,6163⟩⟩,
        ⟨⟨false,466⟩,⟨false,1147⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6265824446161⟩,⟨false,6267377338373⟩⟩,
        ⟨⟨true,490055413755⟩,⟨true,489593106585⟩⟩,
        ⟨⟨false,47091467678⟩,⟨false,47158213499⟩⟩, ⟨⟨true,4589059928⟩,⟨true,4580189177⟩⟩,
        ⟨⟨false,470650767⟩,⟨false,471788437⟩⟩, ⟨⟨true,48889210⟩,⟨true,48745635⟩⟩,
        ⟨⟨false,5180090⟩,⟨false,5198452⟩⟩, ⟨⟨true,556423⟩,⟨true,553612⟩⟩,
        ⟨⟨false,59826⟩,⟨false,60747⟩⟩, ⟨⟨true,6908⟩,⟨true,6204⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6276128909640⟩,⟨false,6277685092173⟩⟩, [
        ⟨⟨false,6252568657144⟩,⟨false,6254140582460⟩⟩,
        ⟨⟨true,486771741308⟩,⟨true,486308527278⟩⟩,
        ⟨⟨false,46953786419⟩,⟨false,47020537649⟩⟩, ⟨⟨true,4555212534⟩,⟨true,4546350471⟩⟩,
        ⟨⟨false,468994976⟩,⟨false,470130662⟩⟩, ⟨⟨true,48521116⟩,⟨true,48377831⟩⟩,
        ⟨⟨false,5159039⟩,⟨false,5177387⟩⟩, ⟨⟨true,552286⟩,⟨true,549434⟩⟩,
        ⟨⟨false,59527⟩,⟨false,60500⟩⟩, ⟨⟨true,6885⟩,⟨true,6131⟩⟩,
        ⟨⟨false,450⟩,⟨false,1179⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6276128909640⟩,⟨false,6277685092173⟩⟩,
        ⟨⟨true,489053133282⟩,⟨true,488590050427⟩⟩,
        ⟨⟨false,47189155462⟩,⟨false,47256025683⟩⟩, ⟨⟨true,4579519093⟩,⟨true,4570631325⟩⟩,
        ⟨⟨false,471584513⟩,⟨false,472724324⟩⟩, ⟨⟨true,48797661⟩,⟨true,48653787⟩⟩,
        ⟨⟨false,5189064⟩,⟨false,5207504⟩⟩, ⟨⟨true,555561⟩,⟨true,552696⟩⟩,
        ⟨⟨false,59889⟩,⟨false,60858⟩⟩, ⟨⟨true,6924⟩,⟨true,6172⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6282828599726⟩,⟨false,6284387215389⟩⟩, [
        ⟨⟨false,6259225825864⟩,⟨false,6260800208069⟩⟩,
        ⟨⟨true,486021423591⟩,⟨true,485557638064⟩⟩,
        ⟨⟨false,47038483566⟩,⟨false,47105334613⟩⟩, ⟨⟨true,4545637070⟩,⟨true,4536759436⟩⟩,
        ⟨⟨false,470079200⟩,⟨false,471217161⟩⟩, ⟨⟨true,48398179⟩,⟨true,48254540⟩⟩,
        ⟨⟨false,5172981⟩,⟨false,5191417⟩⟩, ⟨⟨true,550722⟩,⟨true,547814⟩⟩,
        ⟨⟨false,59683⟩,⟨false,60705⟩⟩, ⟨⟨true,6888⟩,⟨true,6086⟩⟩,
        ⟨⟨false,434⟩,⟨false,1211⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6282828599726⟩,⟨false,6284387215389⟩⟩,
        ⟨⟨true,488298008174⟩,⟨true,487834354509⟩⟩,
        ⟨⟨false,47274396954⟩,⟨false,47341367171⟩⟩, ⟨⟨true,4569881895⟩,⟨true,4560978513⟩⟩,
        ⟨⟨false,472675750⟩,⟨false,473817841⟩⟩, ⟨⟨true,48673922⟩,⟨true,48529698⟩⟩,
        ⟨⟨false,5203098⟩,⟨false,5221626⟩⟩, ⟨⟨true,553984⟩,⟨true,551069⟩⟩,
        ⟨⟨false,60047⟩,⟨false,61067⟩⟩, ⟨⟨true,6927⟩,⟨true,6127⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5530512927701⟩,⟨false,5537184969363⟩⟩, [
        ⟨⟨false,5495933458908⟩,⟨false,5502611314491⟩⟩,
        ⟨⟨true,615903008418⟩,⟨true,614679893403⟩⟩,
        ⟨⟨false,68840008741⟩,⟨false,69031053809⟩⟩, ⟨⟨true,7747463866⟩,⟨true,7719894014⟩⟩,
        ⟨⟨false,866869188⟩,⟨false,870664500⟩⟩, ⟨⟨true,97974024⟩,⟨true,97467550⟩⟩,
        ⟨⟨false,10972913⟩,⟨false,11039062⟩⟩, ⟨⟨true,1245406⟩,⟨true,1236873⟩⟩,
        ⟨⟨false,139580⟩,⟨false,140694⟩⟩, ⟨⟨true,15930⟩,⟨true,15756⟩⟩,
        ⟨⟨false,1759⟩,⟨false,1830⟩⟩, ⟨⟨true,229⟩,⟨true,176⟩⟩], [
        ⟨⟨false,5530512927701⟩,⟨false,5537184969363⟩⟩,
        ⟨⟨true,619783297750⟩,⟨true,618557754252⟩⟩,
        ⟨⟨false,69275458401⟩,⟨false,69467126663⟩⟩, ⟨⟨true,7796534612⟩,⟨true,7768854758⟩⟩,
        ⟨⟨false,872381250⟩,⟨false,876193505⟩⟩, ⟨⟨true,98597789⟩,⟨true,98088886⟩⟩,
        ⟨⟨false,11043042⟩,⟨false,11109520⟩⟩, ⟨⟨true,1253374⟩,⟨true,1244798⟩⟩,
        ⟨⟨false,140477⟩,⟨false,141594⟩⟩, ⟨⟨true,16034⟩,⟨true,15858⟩⟩,
        ⟨⟨false,1769⟩,⟨false,1836⟩⟩, ⟨⟨true,232⟩,⟨true,177⟩⟩, ⟨⟨true,5⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9013627361813⟩,⟨false,9023984365374⟩⟩, [
        ⟨⟨false,8962488343518⟩,⟨false,8972858223703⟩⟩,
        ⟨⟨true,954404449476⟩,⟨true,952535894258⟩⟩,
        ⟨⟨false,101827054404⟩,⟨false,102109456799⟩⟩,
        ⟨⟨true,10985657551⟩,⟨true,10946335431⟩⟩, ⟨⟨false,1182996193⟩,⟨false,1188223438⟩⟩,
        ⟨⟨true,129169877⟩,⟨true,128494864⟩⟩, ⟨⟨false,14023308⟩,⟨false,14108853⟩⟩,
        ⟨⟨true,1548004⟩,⟨true,1537246⟩⟩, ⟨⟨false,169192⟩,⟨false,170586⟩⟩,
        ⟨⟨true,18907⟩,⟨true,18659⟩⟩, ⟨⟨false,2021⟩,⟨false,2149⟩⟩, ⟨⟨true,284⟩,⟨true,178⟩⟩], [
        ⟨⟨false,9013627361813⟩,⟨false,9023984365374⟩⟩,
        ⟨⟨true,959905150873⟩,⟨true,958033446429⟩⟩,
        ⟨⟨false,102421202812⟩,⟨false,102704439482⟩⟩,
        ⟨⟨true,11050339156⟩,⟨true,11010872312⟩⟩, ⟨⟨false,1190039614⟩,⟨false,1195288615⟩⟩,
        ⟨⟨true,129945060⟩,⟨true,129267006⟩⟩, ⟨⟨false,14108310⟩,⟨false,14194257⟩⟩,
        ⟨⟨true,1557449⟩,⟨true,1546643⟩⟩, ⟨⟨false,170234⟩,⟨false,171630⟩⟩,
        ⟨⟨true,19027⟩,⟨true,18777⟩⟩, ⟨⟨false,2033⟩,⟨false,2156⟩⟩, ⟨⟨true,287⟩,⟨true,179⟩⟩,
        ⟨⟨true,21⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11187918835949⟩,⟨false,11200253506893⟩⟩, [
        ⟨⟨false,11129272150680⟩,⟨false,11141625148823⟩⟩,
        ⟨⟨true,1134571487365⟩,⟨true,1132368787052⟩⟩,
        ⟨⟨false,116789677019⟩,⟨false,117114264619⟩⟩,
        ⟨⟨true,12238397681⟩,⟨true,12194333989⟩⟩, ⟨⟨false,1287340350⟩,⟨false,1293068289⟩⟩,
        ⟨⟨true,137965511⟩,⟨true,137239597⟩⟩, ⟨⟨false,14757853⟩,⟨false,14848462⟩⟩,
        ⟨⟨true,1610354⟩,⟨true,1599071⟩⟩, ⟨⟨false,174388⟩,⟨false,175870⟩⟩,
        ⟨⟨true,19378⟩,⟨true,19076⟩⟩, ⟨⟨false,2033⟩,⟨false,2211⟩⟩, ⟨⟨true,316⟩,⟨true,162⟩⟩], [
        ⟨⟨false,11187918835949⟩,⟨false,11200253506893⟩⟩,
        ⟨⟨true,1140698549344⟩,⟨true,1138492541210⟩⟩,
        ⟨⟨false,117436182058⟩,⟨false,117761669417⟩⟩,
        ⟨⟨true,12307477108⟩,⟨true,12263258748⟩⟩, ⟨⟨false,1294752361⟩,⟨false,1300503263⟩⟩,
        ⟨⟨true,138771856⟩,⟨true,138042774⟩⟩, ⟨⟨false,14845474⟩,⟨false,14936500⟩⟩,
        ⟨⟨true,1620019⟩,⟨true,1608691⟩⟩, ⟨⟨false,175448⟩,⟨false,176933⟩⟩,
        ⟨⟨true,19498⟩,⟨true,19196⟩⟩, ⟨⟨false,2045⟩,⟨false,2218⟩⟩, ⟨⟨true,319⟩,⟨true,163⟩⟩,
        ⟨⟨true,37⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12533207462080⟩,⟨false,12546566248369⟩⟩, [
        ⟨⟨false,12471395258809⟩,⟨false,12484775848131⟩⟩,
        ⟨⟨true,1226601832354⟩,⟨true,1224228909952⟩⟩,
        ⟨⟨false,123100328456⟩,⟨false,123443637229⟩⟩,
        ⟨⟨true,12675294593⟩,⟨true,12629444058⟩⟩, ⟨⟨false,1317446914⟩,⟨false,1323333646⟩⟩,
        ⟨⟨true,140069380⟩,⟨true,139329915⟩⟩, ⟨⟨false,14903454⟩,⟨false,14995215⟩⟩,
        ⟨⟨true,1620639⟩,⟨true,1609231⟩⟩, ⟨⟨false,175075⟩,⟨false,176614⟩⟩,
        ⟨⟨true,19453⟩,⟨true,19101⟩⟩, ⟨⟨false,2017⟩,⟨false,2243⟩⟩, ⟨⟨true,348⟩,⟨true,146⟩⟩], [
        ⟨⟨false,12533207462080⟩,⟨false,12546566248369⟩⟩,
        ⟨⟨true,1232947162768⟩,⟨true,1230570923111⟩⟩,
        ⟨⟨false,123761935589⟩,⟨false,124106162387⟩⟩,
        ⟨⟨true,12745425098⟩,⟨true,12699417380⟩⟩, ⟨⟨false,1324931971⟩,⟨false,1330841933⟩⟩,
        ⟨⟨true,140880854⟩,⟨true,140138197⟩⟩, ⟨⟨false,14991432⟩,⟨false,15083613⟩⟩,
        ⟨⟨true,1630329⟩,⟨true,1618873⟩⟩, ⟨⟨false,176139⟩,⟨false,177680⟩⟩,
        ⟨⟨true,19573⟩,⟨true,19221⟩⟩, ⟨⟨false,2029⟩,⟨false,2250⟩⟩, ⟨⟨true,351⟩,⟨true,147⟩⟩,
        ⟨⟨true,53⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13358220599667⟩,⟨false,13372085140781⟩⟩, [
        ⟨⟨false,13295204741377⟩,⟨false,13309092996852⟩⟩,
        ⟨⟨true,1271014633971⟩,⟨true,1268556239926⟩⟩,
        ⟨⟨false,125499998037⟩,⟨false,125851177503⟩⟩,
        ⟨⟨true,12806577295⟩,⟨true,12760116255⟩⟩, ⟨⟨false,1324602892⟩,⟨false,1330533336⟩⟩,
        ⟨⟨true,140466390⟩,⟨true,139723905⟩⟩, ⟨⟨false,14925246⟩,⟨false,15017235⟩⟩,
        ⟨⟨true,1621889⟩,⟨true,1610420⟩⟩, ⟨⟨false,175117⟩,⟨false,176708⟩⟩,
        ⟨⟨true,19485⟩,⟨true,19085⟩⟩, ⟨⟨false,2001⟩,⟨false,2275⟩⟩, ⟨⟨true,380⟩,⟨true,130⟩⟩], [
        ⟨⟨false,13358220599667⟩,⟨false,13372085140781⟩⟩,
        ⟨⟨true,1277425496245⟩,⟨true,1274963797322⟩⟩,
        ⟨⟨false,126165194576⟩,⟨false,126517296546⟩⟩,
        ⟨⟨true,12876905967⟩,⟨true,12830287211⟩⟩, ⟨⟨false,1332098886⟩,⟨false,1338052606⟩⟩,
        ⟨⟨true,141278476⟩,⟨true,140532797⟩⟩, ⟨⟨false,15013255⟩,⟨false,15105666⟩⟩,
        ⟨⟨true,1631581⟩,⟨true,1620062⟩⟩, ⟨⟨false,176181⟩,⟨false,177774⟩⟩,
        ⟨⟨true,19605⟩,⟨true,19205⟩⟩, ⟨⟨false,2013⟩,⟨false,2282⟩⟩, ⟨⟨true,383⟩,⟨true,131⟩⟩,
        ⟨⟨true,69⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13859700976473⟩,⟨false,13873798638561⟩⟩, [
        ⟨⟨false,13796296496768⟩,⟨false,13810418774347⟩⟩,
        ⟨⟨true,1290643487246⟩,⟨true,1288142511942⟩⟩,
        ⟨⟨false,126274497601⟩,⟨false,126628734341⟩⟩,
        ⟨⟨true,12837720649⟩,⟨true,12791080372⟩⟩, ⟨⟨false,1325853590⟩,⟨false,1331793694⟩⟩,
        ⟨⟨true,140517903⟩,⟨true,139774891⟩⟩, ⟨⟨false,14927325⟩,⟨false,15019377⟩⟩,
        ⟨⟨true,1622001⟩,⟨true,1610483⟩⟩, ⟨⟨false,175101⟩,⟨false,176740⟩⟩,
        ⟨⟨true,19517⟩,⟨true,19069⟩⟩, ⟨⟨false,1985⟩,⟨false,2307⟩⟩, ⟨⟨true,412⟩,⟨true,114⟩⟩], [
        ⟨⟨false,13859700976473⟩,⟨false,13873798638561⟩⟩,
        ⟨⟨true,1297069879254⟩,⟨true,1294565606065⟩⟩,
        ⟨⟨false,126940321701⟩,⟨false,127295481872⟩⟩,
        ⟨⟨true,12908075002⟩,⟨true,12861276917⟩⟩, ⟨⟨false,1333350637⟩,⟨false,1339314024⟩⟩,
        ⟨⟨true,141330034⟩,⟨true,140583824⟩⟩, ⟨⟨false,15015334⟩,⟨false,15107812⟩⟩,
        ⟨⟨true,1631693⟩,⟨true,1620125⟩⟩, ⟨⟨false,176165⟩,⟨false,177806⟩⟩,
        ⟨⟨true,19637⟩,⟨true,19189⟩⟩, ⟨⟨false,1997⟩,⟨false,2314⟩⟩, ⟨⟨true,415⟩,⟨true,115⟩⟩,
        ⟨⟨true,85⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14161831571944⟩,⟨false,14176024942484⟩⟩, [
        ⟨⟨false,14098334882558⟩,⟨false,14112553207030⟩⟩,
        ⟨⟨true,1297999069999⟩,⟨true,1295476789985⟩⟩,
        ⟨⟨false,126458032655⟩,⟨false,126813298937⟩⟩,
        ⟨⟨true,12842477122⟩,⟨true,12795797035⟩⟩, ⟨⟨false,1325977600⟩,⟨false,1331919152⟩⟩,
        ⟨⟨true,140521296⟩,⟨true,139778199⟩⟩, ⟨⟨false,14927391⟩,⟨false,15019492⟩⟩,
        ⟨⟨true,1622033⟩,⟨true,1610467⟩⟩, ⟨⟨false,175085⟩,⟨false,176772⟩⟩,
        ⟨⟨true,19549⟩,⟨true,19053⟩⟩, ⟨⟨false,1969⟩,⟨false,2339⟩⟩, ⟨⟨true,444⟩,⟨true,98⟩⟩], [
        ⟨⟨false,14161831571944⟩,⟨false,14176024942484⟩⟩,
        ⟨⟨true,1304427829860⟩,⟨true,1301902253635⟩⟩,
        ⟨⟨false,127123919063⟩,⟨false,127480108915⟩⟩,
        ⟨⟨true,12912833158⟩,⟨true,12865995249⟩⟩, ⟨⟨false,1333474693⟩,⟨false,1339439527⟩⟩,
        ⟨⟨true,141333428⟩,⟨true,140587132⟩⟩, ⟨⟨false,15015400⟩,⟨false,15107927⟩⟩,
        ⟨⟨true,1631725⟩,⟨true,1620109⟩⟩, ⟨⟨false,176149⟩,⟨false,177838⟩⟩,
        ⟨⟨true,19669⟩,⟨true,19173⟩⟩, ⟨⟨false,1981⟩,⟨false,2346⟩⟩, ⟨⟨true,447⟩,⟨true,99⟩⟩,
        ⟨⟨true,101⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14342250937994⟩,⟨false,14356474756965⟩⟩, [
        ⟨⟨false,14278744552247⟩,⟨false,14292993394545⟩⟩,
        ⟨⟨true,1299704813635⟩,⟨true,1297171626190⟩⟩,
        ⟨⟨false,126477238820⟩,⟨false,126832737892⟩⟩,
        ⟨⟨true,12842720993⟩,⟨true,12796036556⟩⟩, ⟨⟨false,1325980740⟩,⟨false,1331922406⟩⟩,
        ⟨⟨true,140521369⟩,⟨true,139778221⟩⟩, ⟨⟨false,14927375⟩,⟨false,15019524⟩⟩,
        ⟨⟨true,1622065⟩,⟨true,1610451⟩⟩, ⟨⟨false,175069⟩,⟨false,176804⟩⟩,
        ⟨⟨true,19581⟩,⟨true,19037⟩⟩, ⟨⟨false,1953⟩,⟨false,2371⟩⟩, ⟨⟨true,476⟩,⟨true,82⟩⟩], [
        ⟨⟨false,14342250937994⟩,⟨false,14356474756965⟩⟩,
        ⟨⟨true,1306133694343⟩,⟨true,1303597210691⟩⟩,
        ⟨⟨false,127143126820⟩,⟨false,127499549470⟩⟩,
        ⟨⟨true,12913077050⟩,⟨true,12866234792⟩⟩, ⟨⟨false,1333477833⟩,⟨false,1339442781⟩⟩,
        ⟨⟨true,141333501⟩,⟨true,140587154⟩⟩, ⟨⟨false,15015384⟩,⟨false,15107959⟩⟩,
        ⟨⟨true,1631757⟩,⟨true,1620093⟩⟩, ⟨⟨false,176133⟩,⟨false,177870⟩⟩,
        ⟨⟨true,19701⟩,⟨true,19157⟩⟩, ⟨⟨false,1965⟩,⟨false,2378⟩⟩, ⟨⟨true,479⟩,⟨true,83⟩⟩,
        ⟨⟨true,117⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14449030759144⟩,⟨false,14463271599188⟩⟩, [
        ⟨⟨false,14385521728157⟩,⟨false,14399787619574⟩⟩,
        ⟨⟨true,1299115324506⟩,⟨true,1296575885988⟩⟩,
        ⟨⟨false,126482462540⟩,⟨false,126838038800⟩⟩,
        ⟨⟨true,12842668871⟩,⟨true,12795983302⟩⟩, ⟨⟨false,1325981281⟩,⟨false,1331923006⟩⟩,
        ⟨⟨true,140521382⟩,⟨true,139778186⟩⟩, ⟨⟨false,14927359⟩,⟨false,15019556⟩⟩,
        ⟨⟨true,1622082⟩,⟨true,1610420⟩⟩, ⟨⟨false,175053⟩,⟨false,176836⟩⟩,
        ⟨⟨true,19598⟩,⟨true,19006⟩⟩, ⟨⟨false,1937⟩,⟨false,2403⟩⟩, ⟨⟨true,493⟩,⟨true,51⟩⟩], [
        ⟨⟨false,14449030759144⟩,⟨false,14463271599188⟩⟩,
        ⟨⟨true,1305544178752⟩,⟨true,1303001444264⟩⟩,
        ⟨⟨false,127148350822⟩,⟨false,127504850663⟩⟩,
        ⟨⟨true,12913024925⟩,⟨true,12866181533⟩⟩, ⟨⟨false,1333478374⟩,⟨false,1339443381⟩⟩,
        ⟨⟨true,141333514⟩,⟨true,140587119⟩⟩, ⟨⟨false,15015368⟩,⟨false,15107991⟩⟩,
        ⟨⟨true,1631774⟩,⟨true,1620062⟩⟩, ⟨⟨false,176117⟩,⟨false,177902⟩⟩,
        ⟨⟨true,19718⟩,⟨true,19126⟩⟩, ⟨⟨false,1949⟩,⟨false,2410⟩⟩, ⟨⟨true,496⟩,⟨true,52⟩⟩,
        ⟨⟨true,133⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14511664228960⟩,⟨false,14525924980791⟩⟩, [
        ⟨⟨false,14448141279325⟩,⟨false,14462427154654⟩⟩,
        ⟨⟨true,1297826860234⟩,⟨true,1295283311344⟩⟩,
        ⟨⟨false,126510145077⟩,⟨false,126865879451⟩⟩,
        ⟨⟨true,12842050292⟩,⟨true,12795359476⟩⟩, ⟨⟨false,1325995574⟩,⟨false,1331937490⟩⟩,
        ⟨⟨true,140521066⟩,⟨true,139777815⟩⟩, ⟨⟨false,14927346⟩,⟨false,15019591⟩⟩,
        ⟨⟨true,1622098⟩,⟨true,1610388⟩⟩, ⟨⟨false,175037⟩,⟨false,176868⟩⟩,
        ⟨⟨true,19614⟩,⟨true,18974⟩⟩, ⟨⟨false,1921⟩,⟨false,2435⟩⟩, ⟨⟨true,509⟩,⟨true,19⟩⟩], [
        ⟨⟨false,14511664228960⟩,⟨false,14525924980791⟩⟩,
        ⟨⟨true,1304255403418⟩,⟨true,1301708559395⟩⟩,
        ⟨⟨false,127176040557⟩,⟨false,127532698507⟩⟩,
        ⟨⟨true,12912406173⟩,⟨true,12865557535⟩⟩, ⟨⟨false,1333492669⟩,⟨false,1339457870⟩⟩,
        ⟨⟨true,141333198⟩,⟨true,140586748⟩⟩, ⟨⟨false,15015355⟩,⟨false,15108026⟩⟩,
        ⟨⟨true,1631790⟩,⟨true,1620030⟩⟩, ⟨⟨false,176101⟩,⟨false,177934⟩⟩,
        ⟨⟨true,19734⟩,⟨true,19094⟩⟩, ⟨⟨false,1933⟩,⟨false,2442⟩⟩, ⟨⟨true,512⟩,⟨true,20⟩⟩,
        ⟨⟨true,149⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14548078402370⟩,⟨false,14562356669171⟩⟩, [
        ⟨⟨false,14484531812665⟩,⟨false,14498835275856⟩⟩,
        ⟨⟨true,1296527223450⟩,⟨true,1293980854263⟩⟩,
        ⟨⟨false,126557244469⟩,⟨false,126913162224⟩⟩,
        ⟨⟨true,12840318610⟩,⟨true,12793618239⟩⟩, ⟨⟨false,1326060108⟩,⟨false,1332002528⟩⟩,
        ⟨⟨true,140518652⟩,⟨true,139775332⟩⟩, ⟨⟨false,14927414⟩,⟨false,15019707⟩⟩,
        ⟨⟨true,1622114⟩,⟨true,1610356⟩⟩, ⟨⟨false,175021⟩,⟨false,176900⟩⟩,
        ⟨⟨true,19630⟩,⟨true,18942⟩⟩, ⟨⟨false,1905⟩,⟨false,2467⟩⟩, ⟨⟨true,525⟩,⟨false,13⟩⟩], [
        ⟨⟨false,14548078402370⟩,⟨false,14562356669171⟩⟩,
        ⟨⟨true,1302954897542⟩,⟨true,1300405234336⟩⟩,
        ⟨⟨false,127223172348⟩,⟨false,127580013688⟩⟩,
        ⟨⟨true,12910673267⟩,⟨true,12863815073⟩⟩, ⟨⟨false,1333557250⟩,⟨false,1339522954⟩⟩,
        ⟨⟨true,141330784⟩,⟨true,140584264⟩⟩, ⟨⟨false,15015423⟩,⟨false,15108142⟩⟩,
        ⟨⟨true,1631806⟩,⟨true,1619998⟩⟩, ⟨⟨false,176085⟩,⟨false,177966⟩⟩,
        ⟨⟨true,19750⟩,⟨true,19062⟩⟩, ⟨⟨false,1917⟩,⟨false,2474⟩⟩, ⟨⟨true,528⟩,⟨false,12⟩⟩,
        ⟨⟨true,165⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14569062057524⟩,⟨false,14583353935521⟩⟩, [
        ⟨⟨false,14505487998271⟩,⟨false,14519805128978⟩⟩,
        ⟨⟨true,1295459869262⟩,⟨true,1292911521272⟩⟩,
        ⟨⟨false,126612003259⟩,⟨false,126968095164⟩⟩,
        ⟨⟨true,12837488715⟩,⟨true,12790775745⟩⟩, ⟨⟨false,1326207392⟩,⟨false,1332150686⟩⟩,
        ⟨⟨true,140510954⟩,⟨true,139767533⟩⟩, ⟨⟨false,14927798⟩,⟨false,15020141⟩⟩,
        ⟨⟨true,1622117⟩,⟨true,1610310⟩⟩, ⟨⟨false,175005⟩,⟨false,176932⟩⟩,
        ⟨⟨true,19646⟩,⟨true,18910⟩⟩, ⟨⟨false,1889⟩,⟨false,2499⟩⟩, ⟨⟨true,541⟩,⟨false,45⟩⟩], [
        ⟨⟨false,14569062057524⟩,⟨false,14583353935521⟩⟩,
        ⟨⟨true,1301886123802⟩,⟨true,1299334482768⟩⟩,
        ⟨⟨false,127278005028⟩,⟨false,127635020562⟩⟩,
        ⟨⟨true,12907839498⟩,⟨true,12860968698⟩⟩, ⟨⟨false,1333704740⟩,⟨false,1339671319⟩⟩,
        ⟨⟨true,141323076⟩,⟨true,140576454⟩⟩, ⟨⟨false,15015808⟩,⟨false,15108577⟩⟩,
        ⟨⟨true,1631809⟩,⟨true,1619952⟩⟩, ⟨⟨false,176069⟩,⟨false,177998⟩⟩,
        ⟨⟨true,19766⟩,⟨true,19030⟩⟩, ⟨⟨false,1901⟩,⟨false,2506⟩⟩, ⟨⟨true,544⟩,⟨false,44⟩⟩,
        ⟨⟨true,181⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14581047070917⟩,⟨false,14595348787447⟩⟩, [
        ⟨⟨false,14517446583454⟩,⟨false,14531773589459⟩⟩,
        ⟨⟨true,1294667833467⟩,⟨true,1292118066455⟩⟩,
        ⟨⟨false,126664688479⟩,⟨false,127020930849⟩⟩,
        ⟨⟨true,12833968801⟩,⟨true,12787242017⟩⟩, ⟨⟨false,1326443575⟩,⟨false,1332388067⟩⟩,
        ⟨⟨true,140495057⟩,⟨true,139751497⟩⟩, ⟨⟨false,14928853⟩,⟨false,15021249⟩⟩,
        ⟨⟨true,1622068⟩,⟨true,1610212⟩⟩, ⟨⟨false,174989⟩,⟨false,176964⟩⟩,
        ⟨⟨true,19662⟩,⟨true,18878⟩⟩, ⟨⟨false,1873⟩,⟨false,2531⟩⟩, ⟨⟨true,557⟩,⟨false,77⟩⟩], [
        ⟨⟨false,14581047070917⟩,⟨false,14595348787447⟩⟩,
        ⟨⟨true,1301092322279⟩,⟨true,1298539262867⟩⟩,
        ⟨⟨false,127330808728⟩,⟨false,127687974818⟩⟩,
        ⟨⟨true,12904311599⟩,⟨true,12857426971⟩⟩, ⟨⟨false,1333941462⟩,⟨false,1339909242⟩⟩,
        ⟨⟨true,141307145⟩,⟨true,140560382⟩⟩, ⟨⟨false,15016864⟩,⟨false,15109687⟩⟩,
        ⟨⟨true,1631760⟩,⟨true,1619854⟩⟩, ⟨⟨false,176053⟩,⟨false,178030⟩⟩,
        ⟨⟨true,19782⟩,⟨true,18998⟩⟩, ⟨⟨false,1885⟩,⟨false,2538⟩⟩, ⟨⟨true,560⟩,⟨false,76⟩⟩,
        ⟨⟨true,197⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14587831957685⟩,⟨false,14602140443728⟩⟩, [
        ⟨⟨false,14524208807115⟩,⟨false,14538542603094⟩⟩,
        ⟨⟨true,1294115968837⟩,⟨true,1291565189235⟩⟩,
        ⟨⟨false,126709856424⟩,⟨false,127066221348⟩⟩,
        ⟨⟨true,12830261272⟩,⟨true,12783520979⟩⟩, ⟨⟨false,1326748781⟩,⟨false,1332694686⟩⟩,
        ⟨⟨true,140469878⟩,⟨true,139726137⟩⟩, ⟨⟨false,14930916⟩,⟨false,15023374⟩⟩,
        ⟨⟨true,1621919⟩,⟨true,1610012⟩⟩, ⟨⟨false,174979⟩,⟨false,177002⟩⟩,
        ⟨⟨true,19678⟩,⟨true,18846⟩⟩, ⟨⟨false,1857⟩,⟨false,2563⟩⟩, ⟨⟨true,573⟩,⟨false,109⟩⟩], [
        ⟨⟨false,14587831957685⟩,⟨false,14602140443728⟩⟩,
        ⟨⟨true,1300538597321⟩,⟨true,1297984525375⟩⟩,
        ⟨⟨false,127376129817⟩,⟨false,127733418611⟩⟩,
        ⟨⟨true,12900591424⟩,⟨true,12853693264⟩⟩, ⟨⟨false,1334247715⟩,⟨false,1340216911⟩⟩,
        ⟨⟨true,141281881⟩,⟨true,140534934⟩⟩, ⟨⟨false,15018934⟩,⟨false,15111818⟩⟩,
        ⟨⟨true,1631609⟩,⟨true,1619654⟩⟩, ⟨⟨false,176043⟩,⟨false,178068⟩⟩,
        ⟨⟨true,19798⟩,⟨true,18966⟩⟩, ⟨⟨false,1869⟩,⟨false,2570⟩⟩, ⟨⟨true,576⟩,⟨false,108⟩⟩,
        ⟨⟨true,213⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14591639049760⟩,⟨false,14605952024951⟩⟩, [
        ⟨⟨false,14527997940100⟩,⟨false,14542336234400⟩⟩,
        ⟨⟨true,1293748167713⟩,⟨true,1291196678961⟩⟩,
        ⟨⟨false,126745631931⟩,⟨false,127102092979⟩⟩,
        ⟨⟨true,12826774288⟩,⟨true,12780021743⟩⟩, ⟨⟨false,1327089350⟩,⟨false,1333036757⟩⟩,
        ⟨⟨true,140436565⟩,⟨true,139692609⟩⟩, ⟨⟨false,14934163⟩,⟨false,15026687⟩⟩,
        ⟨⟨true,1621621⟩,⟨true,1609664⟩⟩, ⟨⟨false,174986⟩,⟨false,177058⟩⟩,
        ⟨⟨true,19694⟩,⟨true,18814⟩⟩, ⟨⟨false,1841⟩,⟨false,2595⟩⟩, ⟨⟨true,589⟩,⟨false,141⟩⟩], [
        ⟨⟨false,14591639049760⟩,⟨false,14605952024951⟩⟩,
        ⟨⟨true,1300169045685⟩,⟨true,1297614264139⟩⟩,
        ⟨⟨false,127412076307⟩,⟨false,127769461402⟩⟩,
        ⟨⟨true,12897087705⟩,⟨true,12850177262⟩⟩, ⟨⟨false,1334589927⟩,⟨false,1340560628⟩⟩,
        ⟨⟨true,141248409⟩,⟨true,140501241⟩⟩, ⟨⟨false,15022195⟩,⟨false,15115146⟩⟩,
        ⟨⟨true,1631310⟩,⟨true,1619305⟩⟩, ⟨⟨false,176051⟩,⟨false,178124⟩⟩,
        ⟨⟨true,19814⟩,⟨true,18934⟩⟩, ⟨⟨false,1853⟩,⟨false,2602⟩⟩, ⟨⟨true,592⟩,⟨false,140⟩⟩,
        ⟨⟨true,229⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14593756390971⟩,⟨false,14608072256684⟩⟩, [
        ⟨⟨false,14530101859976⟩,⟨false,14544443047111⟩⟩,
        ⟨⟨true,1293511259914⟩,⟨true,1290959285122⟩⟩,
        ⟨⟨false,126772349972⟩,⟨false,127128884268⟩⟩,
        ⟨⟨true,12823756417⟩,⟨true,12776993387⟩⟩, ⟨⟨false,1327430745⟩,⟨false,1333379622⟩⟩,
        ⟨⟨true,140397905⟩,⟨true,139653710⟩⟩, ⟨⟨false,14938529⟩,⟨false,15031125⟩⟩,
        ⟨⟨true,1621147⟩,⟨true,1609138⟩⟩, ⟨⟨false,175019⟩,⟨false,177139⟩⟩,
        ⟨⟨true,19710⟩,⟨true,18782⟩⟩, ⟨⟨false,1825⟩,⟨false,2627⟩⟩, ⟨⟨true,605⟩,⟨false,173⟩⟩], [
        ⟨⟨false,14593756390971⟩,⟨false,14608072256684⟩⟩,
        ⟨⟨true,1299930621871⟩,⟨true,1297375353485⟩⟩,
        ⟨⟨false,127438965854⟩,⟨false,127796424416⟩⟩,
        ⟨⟨true,12894050399⟩,⟨true,12847129432⟩⟩, ⟨⟨false,1334933527⟩,⟨false,1340905703⟩⟩,
        ⟨⟨true,141209497⟩,⟨true,140462091⟩⟩, ⟨⟨false,15026589⟩,⟨false,15119614⟩⟩,
        ⟨⟨true,1630832⟩,⟨true,1618775⟩⟩, ⟨⟨false,176084⟩,⟨false,178205⟩⟩,
        ⟨⟨true,19830⟩,⟨true,18902⟩⟩, ⟨⟨false,1837⟩,⟨false,2634⟩⟩, ⟨⟨true,608⟩,⟨false,172⟩⟩,
        ⟨⟨true,245⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,422133928521⟩,⟨true,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,422133928521⟩,⟨true,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z34B1
