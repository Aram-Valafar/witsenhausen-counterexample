import Discharge.CalEarly.P3Z48D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z48B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z48D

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

private def midA : Iv := ⟨⟨false,22530024980072⟩,⟨false,22532062361340⟩⟩
private def halfA : Iv := ⟨⟨false,4010294363284⟩,⟨false,4010357482007⟩⟩
private def midB : Iv := ⟨⟨false,30656187285887⟩,⟨false,30657237535882⟩⟩
private def halfB : Iv := ⟨⟨false,4114817692534⟩,⟨false,4115867942529⟩⟩
private def midDiff : Iv := ⟨⟨true,8126162305817⟩,⟨true,8125175174539⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136705553155⟩,⟨true,4136653072777⟩⟩,
    ⟨⟨false,131977943174⟩,⟨false,131978863684⟩⟩, ⟨⟨false,1172846541⟩,⟨false,1172937331⟩⟩,
    ⟨⟨true,13621694⟩,⟨true,13621573⟩⟩, ⟨⟨true,1041233⟩,⟨true,1041142⟩⟩,
    ⟨⟨false,10949⟩,⟨false,10953⟩⟩, ⟨⟨false,1347⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136652500537⟩,⟨false,4136706161297⟩⟩,
    ⟨⟨false,130810289712⟩,⟨false,130846278313⟩⟩, ⟨⟨false,1437105627⟩,⟨false,1437772367⟩⟩,
    ⟨⟨true,12079258⟩,⟨true,12066935⟩⟩, ⟨⟨true,1272260⟩,⟨true,1271019⟩⟩,
    ⟨⟨false,5141⟩,⟨false,5162⟩⟩, ⟨⟨false,1924⟩,⟨false,1932⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1800186831063⟩,⟨false,1800777011768⟩⟩, [
        ⟨⟨false,1788898639781⟩,⟨false,1789494165120⟩⟩,
        ⟨⟨true,200581295472⟩,⟨true,200422273951⟩⟩,
        ⟨⟨false,22485553341⟩,⟨false,22513978826⟩⟩, ⟨⟨true,2530526329⟩,⟨true,2526117725⟩⟩,
        ⟨⟨false,284177797⟩,⟨false,284813427⟩⟩, ⟨⟨true,32099225⟩,⟨true,32011524⟩⟩,
        ⟨⟨false,3610716⟩,⟨false,3622489⟩⟩, ⟨⟨true,409356⟩,⟨true,407783⟩⟩,
        ⟨⟨false,46102⟩,⟨false,46330⟩⟩, ⟨⟨true,5270⟩,⟨true,5199⟩⟩,
        ⟨⟨false,569⟩,⟨false,621⟩⟩, ⟨⟨true,91⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1800186831063⟩,⟨false,1800777011768⟩⟩,
        ⟨⟨true,201849476535⟩,⟨true,201690444997⟩⟩,
        ⟨⟨false,22628218491⟩,⟨false,22656715222⟩⟩, ⟨⟨true,2546613228⟩,⟨true,2542188542⟩⟩,
        ⟨⟨false,285990515⟩,⟨false,286628886⟩⟩, ⟨⟨true,32304372⟩,⟨true,32216259⟩⟩,
        ⟨⟨false,3633867⟩,⟨false,3645703⟩⟩, ⟨⟨true,411986⟩,⟨true,410406⟩⟩,
        ⟨⟨false,46399⟩,⟨false,46629⟩⟩, ⟨⟨true,5306⟩,⟨true,5231⟩⟩,
        ⟨⟨false,573⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3113590044477⟩,⟨false,3114560996390⟩⟩, [
        ⟨⟨false,3096053659906⟩,⟨false,3097033856634⟩⟩,
        ⟨⟨true,328159886751⟩,⟨true,327895967592⟩⟩,
        ⟨⟨false,34939576965⟩,⟨false,34985000379⟩⟩, ⟨⟨true,3751817914⟩,⟨true,3745068548⟩⟩,
        ⟨⟨false,403697687⟩,⟨false,404630869⟩⟩, ⟨⟨true,43875101⟩,⟨true,43751304⟩⟩,
        ⟨⟨false,4765840⟩,⟨false,4781881⟩⟩, ⟨⟨true,523715⟩,⟨true,521621⟩⟩,
        ⟨⟨false,57322⟩,⟨false,57645⟩⟩, ⟨⟨true,6412⟩,⟨true,6287⟩⟩,
        ⟨⟨false,656⟩,⟨false,757⟩⟩, ⟨⟨true,127⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3113590044477⟩,⟨false,3114560996390⟩⟩,
        ⟨⟨true,330039579518⟩,⟨true,329775691893⟩⟩,
        ⟨⟨false,35142206268⟩,⟨false,35187731001⟩⟩, ⟨⟨true,3773801195⟩,⟨true,3767029366⟩⟩,
        ⟨⟨false,406089955⟩,⟨false,407026854⟩⟩, ⟨⟨true,44137504⟩,⟨true,44013157⟩⟩,
        ⟨⟨false,4794627⟩,⟨false,4810753⟩⟩, ⟨⟨true,526906⟩,⟨true,524801⟩⟩,
        ⟨⟨false,57674⟩,⟨false,58000⟩⟩, ⟨⟨true,6453⟩,⟨true,6324⟩⟩,
        ⟨⟨false,661⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4063910475883⟩,⟨false,4065120933802⟩⟩, [
        ⟨⟨false,4043099368212⟩,⟨false,4044321737801⟩⟩,
        ⟨⟨true,406770646625⟩,⟨true,406437849936⟩⟩,
        ⟨⟨false,41470004676⟩,⟨false,41525330321⟩⟩, ⟨⟨true,4297349628⟩,⟨true,4289416826⟩⟩,
        ⟨⟨false,449184845⟩,⟨false,450247706⟩⟩, ⟨⟨true,47698908⟩,⟨true,47561570⟩⟩,
        ⟨⟨false,5085757⟩,⟨false,5103190⟩⟩, ⟨⟨true,550790⟩,⟨true,548531⟩⟩,
        ⟨⟨false,59570⟩,⟨false,59952⟩⟩, ⟨⟨true,6629⟩,⟨true,6454⟩⟩,
        ⟨⟨false,647⟩,⟨false,798⟩⟩, ⟨⟨true,159⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4063910475883⟩,⟨false,4065120933802⟩⟩,
        ⟨⟨true,408923265832⟩,⟨true,408590542926⟩⟩,
        ⟨⟨false,41695444120⟩,⟨false,41750883011⟩⟩, ⟨⟨true,4321245965⟩,⟨true,4313288377⟩⟩,
        ⟨⟨false,451737550⟩,⟨false,452804435⟩⟩, ⟨⟨true,47974847⟩,⟨true,47836924⟩⟩,
        ⟨⟨false,5115682⟩,⟨false,5133205⟩⟩, ⟨⟨true,554078⟩,⟨true,551807⟩⟩,
        ⟨⟨false,59930⟩,⟨false,60315⟩⟩, ⟨⟨true,6672⟩,⟨true,6492⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4745830676208⟩,⟨false,4747187193301⟩⟩, [
        ⟨⟨false,4723423593716⟩,⟨false,4724793729505⟩⟩,
        ⟨⟨true,453266863657⟩,⟨true,452888917023⟩⟩,
        ⟨⟨false,44653667627⟩,⟨false,44714573401⟩⟩, ⟨⟨true,4516927943⟩,⟨true,4508434503⟩⟩,
        ⟨⟨false,464307020⟩,⟨false,465421224⟩⟩, ⟨⟨true,48751210⟩,⟨true,48609384⟩⟩,
        ⟨⟨false,5158594⟩,⟨false,5176437⟩⟩, ⟨⟨true,555926⟩,⟨true,553590⟩⟩,
        ⟨⟨false,59900⟩,⟨false,60334⟩⟩, ⟨⟨true,6678⟩,⟨true,6455⟩⟩,
        ⟨⟨false,631⟩,⟨false,830⟩⟩, ⟨⟨true,191⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4745830676208⟩,⟨false,4747187193301⟩⟩,
        ⟨⟨true,455529248985⟩,⟨true,455151404481⟩⟩,
        ⟨⟨false,44886687932⟩,⟨false,44947711335⟩⟩, ⟨⟨true,4541350329⟩,⟨true,4532831341⟩⟩,
        ⟨⟨false,466896247⟩,⟨false,468014561⟩⟩, ⟨⟨true,49029704⟩,⟨true,48887284⟩⟩,
        ⟨⟨false,5188699⟩,⟨false,5206630⟩⟩, ⟨⟨true,559226⟩,⟨true,556878⟩⟩,
        ⟨⟨false,60262⟩,⟨false,60698⟩⟩, ⟨⟨true,6721⟩,⟨true,6493⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5231106372325⟩,⟨false,5232548490287⟩⟩, [
        ⟨⟨false,5207998309877⟩,⟨false,5209455055710⟩⟩,
        ⟨⟨true,479246971809⟩,⟨true,478839407719⟩⟩,
        ⟨⟨false,46052083239⟩,⟨false,46115986950⟩⟩, ⟨⟨true,4592984822⟩,⟨true,4584249768⟩⟩,
        ⟨⟨false,468441429⟩,⟨false,469573320⟩⟩, ⟨⟨true,48979179⟩,⟨true,48836094⟩⟩,
        ⟨⟨false,5171077⟩,⟨false,5189037⟩⟩, ⟨⟨true,556648⟩,⟨true,554259⟩⟩,
        ⟨⟨false,59914⟩,⟨false,60397⟩⟩, ⟨⟨true,6710⟩,⟨true,6439⟩⟩,
        ⟨⟨false,615⟩,⟨false,862⟩⟩, ⟨⟨true,223⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5231106372325⟩,⟨false,5232548490287⟩⟩,
        ⟨⟨true,481547346244⟩,⟨true,481139898936⟩⟩,
        ⟨⟨false,46287176001⟩,⟨false,46351198811⟩⟩, ⟨⟨true,4617521066⟩,⟨true,4608760261⟩⟩,
        ⟨⟨false,471036922⟩,⟨false,472172940⟩⟩, ⟨⟨true,49258024⟩,⟨true,49114343⟩⟩,
        ⟨⟨false,5201202⟩,⟨false,5219249⟩⟩, ⟨⟨true,559948⟩,⟨true,557547⟩⟩,
        ⟨⟨false,60276⟩,⟨false,60761⟩⟩, ⟨⟨true,6753⟩,⟨true,6477⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5573586220783⟩,⟨false,5575075824098⟩⟩, [
        ⟨⟨false,5550217257856⟩,⟨false,5551722022979⟩⟩,
        ⟨⟨true,492530827023⟩,⟨true,492103757693⟩⟩,
        ⟨⟨false,46572396444⟩,⟨false,46637792670⟩⟩, ⟨⟨true,4613718019⟩,⟨true,4604893460⟩⟩,
        ⟨⟨false,469269268⟩,⟨false,470406052⟩⟩, ⟨⟨true,49012974⟩,⟨true,48869607⟩⟩,
        ⟨⟨false,5172425⟩,⟨false,5190444⟩⟩, ⟨⟨true,556728⟩,⟨true,554290⟩⟩,
        ⟨⟨false,59898⟩,⟨false,60429⟩⟩, ⟨⟨true,6742⟩,⟨true,6423⟩⟩,
        ⟨⟨false,599⟩,⟨false,894⟩⟩, ⟨⟨true,255⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5573586220783⟩,⟨false,5575075824098⟩⟩,
        ⟨⟨true,494841547045⟩,⟨true,494414600152⟩⟩,
        ⟨⟨false,46807904307⟩,⟨false,46873420054⟩⟩, ⟨⟨true,4638271119⟩,⟨true,4629420770⟩⟩,
        ⟨⟨false,471865450⟩,⟨false,473006361⟩⟩, ⟨⟨true,49291850⟩,⟨true,49147885⟩⟩,
        ⟨⟨false,5202551⟩,⟨false,5220656⟩⟩, ⟨⟨true,560029⟩,⟨true,557578⟩⟩,
        ⟨⟨false,60260⟩,⟨false,60793⟩⟩, ⟨⟨true,6785⟩,⟨true,6461⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5813288961186⟩,⟨false,5814802763348⟩⟩, [
        ⟨⟨false,5789849093293⟩,⟨false,5791378288865⟩⟩,
        ⟨⟨true,498270586693⟩,⟨true,497830577568⟩⟩,
        ⟨⟨false,46713630628⟩,⟨false,46779668414⟩⟩, ⟨⟨true,4617324765⟩,⟨true,4608475283⟩⟩,
        ⟨⟨false,469362313⟩,⟨false,470500014⟩⟩, ⟨⟨true,49015492⟩,⟨true,48872056⟩⟩,
        ⟨⟨false,5172468⟩,⟨false,5190535⟩⟩, ⟨⟨true,556760⟩,⟨true,554274⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60461⟩⟩, ⟨⟨true,6774⟩,⟨true,6407⟩⟩,
        ⟨⟨false,583⟩,⟨false,926⟩⟩, ⟨⟨true,287⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5813288961186⟩,⟨false,5814802763348⟩⟩,
        ⟨⟨true,500583103526⟩,⟨true,500143218106⟩⟩,
        ⟨⟨false,46949185204⟩,⟨false,47015342606⟩⟩, ⟨⟨true,4641879105⟩,⟨true,4633003830⟩⟩,
        ⟨⟨false,471958530⟩,⟨false,473100358⟩⟩, ⟨⟨true,49294369⟩,⟨true,49150334⟩⟩,
        ⟨⟨false,5202594⟩,⟨false,5220747⟩⟩, ⟨⟨true,560061⟩,⟨true,557562⟩⟩,
        ⟨⟨false,60244⟩,⟨false,60825⟩⟩, ⟨⟨true,6817⟩,⟨true,6445⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5979669478363⟩,⟨false,5981193812817⟩⟩, [
        ⟨⟨false,5956221314529⟩,⟨false,5957761096688⟩⟩,
        ⟨⟨true,499771509346⟩,⟨true,499322826731⟩⟩,
        ⟨⟨false,46730077291⟩,⟨false,46796295665⟩⟩, ⟨⟨true,4617528777⟩,⟨true,4608675974⟩⟩,
        ⟨⟨false,469364890⟩,⟨false,470502686⟩⟩, ⟨⟨true,49015555⟩,⟨true,48872070⟩⟩,
        ⟨⟨false,5172452⟩,⟨false,5190567⟩⟩, ⟨⟨true,556792⟩,⟨true,554258⟩⟩,
        ⟨⟨false,59866⟩,⟨false,60493⟩⟩, ⟨⟨true,6806⟩,⟨true,6391⟩⟩,
        ⟨⟨false,567⟩,⟨false,958⟩⟩, ⟨⟨true,319⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5979669478363⟩,⟨false,5981193812817⟩⟩,
        ⟨⟨true,502084127361⟩,⟨true,501635568444⟩⟩,
        ⟨⟨false,46965633173⟩,⟨false,47031971168⟩⟩, ⟨⟨true,4642083133⟩,⟨true,4633204537⟩⟩,
        ⟨⟨false,471961107⟩,⟨false,473103030⟩⟩, ⟨⟨true,49294432⟩,⟨true,49150348⟩⟩,
        ⟨⟨false,5202578⟩,⟨false,5220779⟩⟩, ⟨⟨true,560093⟩,⟨true,557546⟩⟩,
        ⟨⟨false,60228⟩,⟨false,60857⟩⟩, ⟨⟨true,6849⟩,⟨true,6429⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6094198446552⟩,⟨false,6095729989160⟩⟩, [
        ⟨⟨false,6070747139016⟩,⟨false,6072294157055⟩⟩,
        ⟨⟨true,499087161178⟩,⟨true,498632579112⟩⟩,
        ⟨⟨false,46736296926⟩,⟨false,46802595062⟩⟩, ⟨⟨true,4617464970⟩,⟨true,4608610950⟩⟩,
        ⟨⟨false,469365574⟩,⟨false,470503429⟩⟩, ⟨⟨true,49015568⟩,⟨true,48872035⟩⟩,
        ⟨⟨false,5172436⟩,⟨false,5190599⟩⟩, ⟨⟨true,556809⟩,⟨true,554227⟩⟩,
        ⟨⟨false,59850⟩,⟨false,60525⟩⟩, ⟨⟨true,6823⟩,⟨true,6360⟩⟩,
        ⟨⟨false,551⟩,⟨false,990⟩⟩, ⟨⟨true,336⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6094198446552⟩,⟨false,6095729989160⟩⟩,
        ⟨⟨true,501399746844⟩,⟨true,500945288759⟩⟩,
        ⟨⟨false,46971853164⟩,⟨false,47038270920⟩⟩, ⟨⟨true,4642019322⟩,⟨true,4633139511⟩⟩,
        ⟨⟨false,471961791⟩,⟨false,473103773⟩⟩, ⟨⟨true,49294445⟩,⟨true,49150313⟩⟩,
        ⟨⟨false,5202562⟩,⟨false,5220811⟩⟩, ⟨⟨true,560110⟩,⟨true,557515⟩⟩,
        ⟨⟨false,60212⟩,⟨false,60889⟩⟩, ⟨⟨true,6866⟩,⟨true,6398⟩⟩,
        ⟨⟨false,556⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6172381122011⟩,⟨false,6173920869557⟩⟩, [
        ⟨⟨false,6148911697305⟩,⟨false,6150466998118⟩⟩,
        ⟨⟨true,497442672459⟩,⟨true,496984012934⟩⟩,
        ⟨⟨false,46772367176⟩,⟨false,46838828114⟩⟩, ⟨⟨true,4616643553⟩,⟨true,4607783835⟩⟩,
        ⟨⟨false,469384893⟩,⟨false,470522956⟩⟩, ⟨⟨true,49015124⟩,⟨true,48871540⟩⟩,
        ⟨⟨false,5172426⟩,⟨false,5190637⟩⟩, ⟨⟨true,556825⟩,⟨true,554195⟩⟩,
        ⟨⟨false,59834⟩,⟨false,60557⟩⟩, ⟨⟨true,6839⟩,⟨true,6328⟩⟩,
        ⟨⟨false,535⟩,⟨false,1022⟩⟩, ⟨⟨true,352⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6172381122011⟩,⟨false,6173920869557⟩⟩,
        ⟨⟨true,499754845412⟩,⟨true,499296310909⟩⟩,
        ⟨⟨false,47007933121⟩,⟨false,47074513689⟩⟩, ⟨⟨true,4641197672⟩,⟨true,4632312160⟩⟩,
        ⟨⟨false,471981116⟩,⟨false,473123305⟩⟩, ⟨⟨true,49294001⟩,⟨true,49149817⟩⟩,
        ⟨⟨false,5202552⟩,⟨false,5220849⟩⟩, ⟨⟨true,560126⟩,⟨true,557483⟩⟩,
        ⟨⟨false,60196⟩,⟨false,60921⟩⟩, ⟨⟨true,6882⟩,⟨true,6366⟩⟩,
        ⟨⟨false,540⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6225310543009⟩,⟨false,6226858085157⟩⟩, [
        ⟨⟨false,6201805913924⟩,⟨false,6203369099888⟩⟩,
        ⟨⟨true,495529589644⟩,⟨true,495068074542⟩⟩,
        ⟨⟨false,46842562941⟩,⟨false,46909219391⟩⟩, ⟨⟨true,4614031603⟩,⟨true,4605161214⟩⟩,
        ⟨⟨false,469483368⟩,⟨false,470622015⟩⟩, ⟨⟨true,49011387⟩,⟨true,48867732⟩⟩,
        ⟨⟨false,5172547⟩,⟨false,5190807⟩⟩, ⟨⟨true,556841⟩,⟨true,554163⟩⟩,
        ⟨⟨false,59818⟩,⟨false,60589⟩⟩, ⟨⟨true,6855⟩,⟨true,6296⟩⟩,
        ⟨⟨false,519⟩,⟨false,1054⟩⟩, ⟨⟨true,368⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6225310543009⟩,⟨false,6226858085157⟩⟩,
        ⟨⟨true,497840452650⟩,⟨true,497379064235⟩⟩,
        ⟨⟨false,47078178296⟩,⟨false,47144954362⟩⟩, ⟨⟨true,4638583836⟩,⟨true,4629687649⟩⟩,
        ⟨⟨false,472079661⟩,⟨false,473222437⟩⟩, ⟨⟨true,49290259⟩,⟨true,49146006⟩⟩,
        ⟨⟨false,5202673⟩,⟨false,5221019⟩⟩, ⟨⟨true,560142⟩,⟨true,557451⟩⟩,
        ⟨⟨false,60180⟩,⟨false,60953⟩⟩, ⟨⟨true,6898⟩,⟨true,6334⟩⟩,
        ⟨⟨false,524⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6260847087241⟩,⟨false,6262401377515⟩⟩, [
        ⟨⟨false,6237295184825⟩,⟨false,6238865202520⟩⟩,
        ⟨⟨true,493706765219⟩,⟨true,493243227436⟩⟩,
        ⟨⟨false,46936864296⟩,⟨false,47003714948⟩⟩, ⟨⟨true,4609117936⟩,⟨true,4600233035⟩⟩,
        ⟨⟨false,469741181⟩,⟨false,470880862⟩⟩, ⟨⟨true,48997788⟩,⟨true,48854019⟩⟩,
        ⟨⟨false,5173248⟩,⟨false,5191560⟩⟩, ⟨⟨true,556826⟩,⟨true,554100⟩⟩,
        ⟨⟨false,59802⟩,⟨false,60621⟩⟩, ⟨⟨true,6871⟩,⟨true,6264⟩⟩,
        ⟨⟨false,503⟩,⟨false,1086⟩⟩, ⟨⟨true,384⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6260847087241⟩,⟨false,6262401377515⟩⟩,
        ⟨⟨true,496015165102⟩,⟨true,495551755920⟩⟩,
        ⟨⟨false,47172608905⟩,⟨false,47239579177⟩⟩, ⟨⟨true,4633663341⟩,⟨true,4624752637⟩⟩,
        ⟨⟨false,472337838⟩,⟨false,473481646⟩⟩, ⟨⟨true,49276643⟩,⟨true,49132275⟩⟩,
        ⟨⟨false,5203374⟩,⟨false,5221772⟩⟩, ⟨⟨true,560127⟩,⟨true,557388⟩⟩,
        ⟨⟨false,60164⟩,⟨false,60985⟩⟩, ⟨⟨true,6914⟩,⟨true,6302⟩⟩,
        ⟨⟨false,508⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6284508718103⟩,⟨false,6286068517538⟩⟩, [
        ⟨⟨false,6260904058557⟩,⟨false,6262479653802⟩⟩,
        ⟨⟨true,492133897354⟩,⟨true,491668914584⟩⟩,
        ⟨⟨false,47042102855⟩,⟨false,47109128977⟩⟩, ⟨⟨true,4602046001⟩,⟨true,4593144251⟩⟩,
        ⟨⟨false,470218434⟩,⟨false,471359616⟩⟩, ⟨⟨true,48965465⟩,⟨true,48821528⟩⟩,
        ⟨⟨false,5175427⟩,⟨false,5193794⟩⟩, ⟨⟨true,556699⟩,⟨true,553925⟩⟩,
        ⟨⟨false,59788⟩,⟨false,60655⟩⟩, ⟨⟨true,6887⟩,⟨true,6232⟩⟩,
        ⟨⟨false,487⟩,⟨false,1118⟩⟩, ⟨⟨true,400⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6284508718103⟩,⟨false,6286068517538⟩⟩,
        ⟨⟨true,494438752101⟩,⟨true,493973899739⟩⟩,
        ⟨⟨false,47278086716⟩,⟨false,47345232505⟩⟩, ⟨⟨true,4626575189⟩,⟨true,4617647621⟩⟩,
        ⟨⟨false,472816193⟩,⟨false,473961507⟩⟩, ⟨⟨true,49244247⟩,⟨true,49099709⟩⟩,
        ⟨⟨false,5205554⟩,⟨false,5224012⟩⟩, ⟨⟨true,560000⟩,⟨true,557213⟩⟩,
        ⟨⟨false,60150⟩,⟨false,61019⟩⟩, ⟨⟨true,6930⟩,⟨true,6270⟩⟩,
        ⟨⟨false,492⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6300133198720⟩,⟨false,6301697311762⟩⟩, [
        ⟨⟨false,6276475955090⟩,⟨false,6278055915353⟩⟩,
        ⟨⟨true,490857864027⟩,⟨true,490391833685⟩⟩,
        ⟨⟨false,47146965581⟩,⟨false,47214141747⟩⟩, ⟨⟨true,4593403570⟩,⟨true,4584484299⟩⟩,
        ⟨⟨false,470932758⟩,⟨false,472075823⟩⟩, ⟨⟨true,48906276⟩,⟨true,48762108⟩⟩,
        ⟨⟨false,5180325⟩,⟨false,5198757⟩⟩, ⟨⟨true,556312⟩,⟨true,553489⟩⟩,
        ⟨⟨false,59799⟩,⟨false,60714⟩⟩, ⟨⟨true,6903⟩,⟨true,6200⟩⟩,
        ⟨⟨false,471⟩,⟨false,1150⟩⟩, ⟨⟨true,416⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6300133198720⟩,⟨false,6301697311762⟩⟩,
        ⟨⟨true,493158384920⟩,⟨true,492692486661⟩⟩,
        ⟨⟨false,47383307649⟩,⟨false,47450603565⟩⟩, ⟨⟨true,4617903061⟩,⟨true,4608957953⟩⟩,
        ⟨⟨false,473532985⟩,⟨false,474680185⟩⟩, ⟨⟨true,49184851⟩,⟨true,49040084⟩⟩,
        ⟨⟨false,5210467⟩,⟨false,5228992⟩⟩, ⟨⟨true,559612⟩,⟨true,556776⟩⟩,
        ⟨⟨false,60161⟩,⟨false,61078⟩⟩, ⟨⟨true,6946⟩,⟨true,6238⟩⟩,
        ⟨⟨false,476⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6310365137570⟩,⟨false,6311932521148⟩⟩, [
        ⟨⟨false,6286659396188⟩,⟨false,6288242663046⟩⟩,
        ⟨⟨true,489866712085⟩,⟨true,489399908693⟩⟩,
        ⟨⟨false,47243631249⟩,⟨false,47310931126⟩⟩, ⟨⟨true,4583956473⟩,⟨true,4575020282⟩⟩,
        ⟨⟨false,471857924⟩,⟨false,473003118⟩⟩, ⟨⟨true,48815508⟩,⟨true,48671044⟩⟩,
        ⟨⟨false,5189229⟩,⟨false,5207737⟩⟩, ⟨⟨true,555458⟩,⟨true,552583⟩⟩,
        ⟨⟨false,59861⟩,⟨false,60825⟩⟩, ⟨⟨true,6919⟩,⟨true,6168⟩⟩,
        ⟨⟨false,455⟩,⟨false,1182⟩⟩, ⟨⟨true,432⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6310365137570⟩,⟨false,6311932521148⟩⟩,
        ⟨⟨true,492162493208⟩,⟨true,491695823119⟩⟩,
        ⟨⟨false,47480437488⟩,⟨false,47547857242⟩⟩, ⟨⟨true,4608410411⟩,⟨true,4599448350⟩⟩,
        ⟨⟨false,474462630⟩,⟨false,475611967⟩⟩, ⟨⟨true,49093642⟩,⟨true,48948577⟩⟩,
        ⟨⟨false,5219417⟩,⟨false,5238016⟩⟩, ⟨⟨true,558753⟩,⟨true,555864⟩⟩,
        ⟨⟨false,60224⟩,⟨false,61189⟩⟩, ⟨⟨true,6962⟩,⟨true,6206⟩⟩,
        ⟨⟨false,460⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6317010240510⟩,⟨false,6318580039646⟩⟩, [
        ⟨⟨false,6293262272858⟩,⟨false,6294847978932⟩⟩,
        ⟨⟨true,489122059273⟩,⟨true,488654687933⟩⟩,
        ⟨⟨false,47327740153⟩,⟨false,47395139272⟩⟩, ⟨⟨true,4574441733⟩,⟨true,4565490048⟩⟩,
        ⟨⟨false,472935928⟩,⟨false,474083387⟩⟩, ⟨⟨true,48693199⟩,⟨true,48548387⟩⟩,
        ⟨⟨false,5203110⟩,⟨false,5221704⟩⟩, ⟨⟨true,553901⟩,⟨true,550971⟩⟩,
        ⟨⟨false,60017⟩,⟨false,61029⟩⟩, ⟨⟨true,6922⟩,⟨true,6123⟩⟩,
        ⟨⟨false,439⟩,⟨false,1214⟩⟩, ⟨⟨true,448⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6317010240510⟩,⟨false,6318580039646⟩⟩,
        ⟨⟨true,491413063471⟩,⟨true,490945826111⟩⟩,
        ⟨⟨false,47565087616⟩,⟨false,47632606786⟩⟩, ⟨⟨true,4598834252⟩,⟨true,4589856651⟩⟩,
        ⟨⟨false,475547615⟩,⟨false,476699221⟩⟩, ⟨⟨true,48970541⟩,⟨true,48825127⟩⟩,
        ⟨⟨false,5233388⟩,⟨false,5252074⟩⟩, ⟨⟨true,557181⟩,⟨true,554243⟩⟩,
        ⟨⟨false,60381⟩,⟨false,61395⟩⟩, ⟨⟨true,6965⟩,⟨true,6161⟩⟩,
        ⟨⟨false,444⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5421120332903⟩,⟨false,5427653972059⟩⟩, [
        ⟨⟨false,5387691654510⟩,⟨false,5394230170562⟩⟩,
        ⟨⟨true,599587063613⟩,⟨true,598404508659⟩⟩,
        ⟨⟨false,66553537681⟩,⟨false,66736516365⟩⟩, ⟨⟨true,7438023026⟩,⟨true,7411835321⟩⟩,
        ⟨⟨false,826517438⟩,⟨false,830094573⟩⟩, ⟨⟨true,92761192⟩,⟨true,92287395⟩⟩,
        ⟨⟨false,10317825⟩,⟨false,10379254⟩⟩, ⟨⟨true,1162848⟩,⟨true,1154982⟩⟩,
        ⟨⟨false,129437⟩,⟨false,130456⟩⟩, ⟨⟨true,14673⟩,⟨true,14504⟩⟩,
        ⟨⟨false,1606⟩,⟨false,1672⟩⟩, ⟨⟨true,212⟩,⟨true,156⟩⟩], [
        ⟨⟨false,5421120332903⟩,⟨false,5427653972059⟩⟩,
        ⟨⟨true,603312297328⟩,⟨true,602127373495⟩⟩,
        ⟨⟨false,66968689549⟩,⟨false,67152261508⟩⟩, ⟨⟨true,7484481977⟩,⟨true,7458190780⟩⟩,
        ⟨⟨false,831700074⟩,⟨false,835293001⟩⟩, ⟨⟨true,93343601⟩,⟨true,92867551⟩⟩,
        ⟨⟨false,10382848⟩,⟨false,10444588⟩⟩, ⟨⟨true,1170186⟩,⟨true,1162280⟩⟩,
        ⟨⟨false,130257⟩,⟨false,131281⟩⟩, ⟨⟨true,14763⟩,⟨true,14597⟩⟩,
        ⟨⟨false,1617⟩,⟨false,1683⟩⟩, ⟨⟨true,212⟩,⟨true,156⟩⟩, ⟨⟨true,6⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8843043484107⟩,⟨false,8853193350642⟩⟩, [
        ⟨⟨false,8793569367648⟩,⟨false,8803730532219⟩⟩,
        ⟨⟨true,929868510196⟩,⟨true,928061363760⟩⟩,
        ⟨⟨false,98518413934⟩,⟨false,98788958849⟩⟩, ⟨⟨true,10554127710⟩,⟨true,10516767968⟩⟩,
        ⟨⟨false,1128643704⟩,⟨false,1133571657⟩⟩, ⟨⟨true,122367928⟩,⟨true,121736310⟩⟩,
        ⟨⟨false,13193099⟩,⟨false,13272557⟩⟩, ⟨⟨true,1446081⟩,⟨true,1436160⟩⟩,
        ⟨⟨false,156962⟩,⟨false,158242⟩⟩, ⟨⟨true,17426⟩,⟨true,17183⟩⟩,
        ⟨⟨false,1848⟩,⟨false,1965⟩⟩, ⟨⟨true,264⟩,⟨true,157⟩⟩], [
        ⟨⟨false,8843043484107⟩,⟨false,8853193350642⟩⟩,
        ⟨⟨true,935153054082⟩,⟨true,933342826469⟩⟩,
        ⟨⟨false,99085226757⟩,⟨false,99356566329⟩⟩, ⟨⟨true,10615402223⟩,⟨true,10577906276⟩⟩,
        ⟨⟨false,1135269703⟩,⟨false,1140217926⟩⟩, ⟨⟨true,123092062⟩,⟨true,122457624⟩⟩,
        ⟨⟨false,13271948⟩,⟨false,13351790⟩⟩, ⟨⟨true,1454785⟩,⟨true,1444814⟩⟩,
        ⟨⟨false,157917⟩,⟨false,159200⟩⟩, ⟨⟨true,17527⟩,⟨true,17285⟩⟩,
        ⟨⟨false,1860⟩,⟨false,1977⟩⟩, ⟨⟨true,264⟩,⟨true,157⟩⟩, ⟨⟨true,22⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10984215769801⟩,⟨false,10996310714219⟩⟩, [
        ⟨⟨false,10927449123538⟩,⟨false,10939560428423⟩⟩,
        ⟨⟨true,1106083937686⟩,⟨true,1103953233810⟩⟩,
        ⟨⟨false,113053109384⟩,⟨false,113364113567⟩⟩,
        ⟨⟨true,11762657262⟩,⟨true,11720786703⟩⟩, ⟨⟨false,1228622449⟩,⟨false,1234023153⟩⟩,
        ⟨⟨true,130737222⟩,⟨true,130057896⟩⟩, ⟨⟨false,13887318⟩,⟨false,13971493⟩⟩,
        ⟨⟨true,1504596⟩,⟨true,1494190⟩⟩, ⟨⟨false,161804⟩,⟨false,163171⟩⟩,
        ⟨⟨true,17862⟩,⟨true,17565⟩⟩, ⟨⟨false,1856⟩,⟨false,2024⟩⟩, ⟨⟨true,296⟩,⟨true,141⟩⟩], [
        ⟨⟨false,10984215769801⟩,⟨false,10996310714219⟩⟩,
        ⟨⟨true,1111972743060⟩,⟨true,1109838796168⟩⟩,
        ⟨⟨false,113670085521⟩,⟨false,113981946978⟩⟩,
        ⟨⟨true,11828116469⟩,⟨true,11786100320⟩⟩, ⟨⟨false,1235596779⟩,⟨false,1241018891⟩⟩,
        ⟨⟨true,131490606⟩,⟨true,130808335⟩⟩, ⟨⟨false,13968607⟩,⟨false,14053182⟩⟩,
        ⟨⟨true,1513508⟩,⟨true,1503050⟩⟩, ⟨⟨false,162775⟩,⟨false,164148⟩⟩,
        ⟨⟨true,17967⟩,⟨true,17672⟩⟩, ⟨⟨false,1868⟩,⟨false,2036⟩⟩, ⟨⟨true,296⟩,⟨true,141⟩⟩,
        ⟨⟨true,38⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12312322968269⟩,⟨false,12325427439543⟩⟩, [
        ⟨⟨false,12252473378368⟩,⟨false,12265597472983⟩⟩,
        ⟨⟨true,1196326335960⟩,⟨true,1194030754076⟩⟩,
        ⟨⟨false,119199499606⟩,⟨false,119528467651⟩⟩,
        ⟨⟨true,12185279198⟩,⟨true,12141707472⟩⟩, ⟨⟨false,1257550324⟩,⟨false,1263101118⟩⟩,
        ⟨⟨true,132744839⟩,⟨true,132052795⟩⟩, ⟨⟨false,14025329⟩,⟨false,14110584⟩⟩,
        ⟨⟨true,1514280⟩,⟨true,1503752⟩⟩, ⟨⟨false,162445⟩,⟨false,163867⟩⟩,
        ⟨⟨true,17935⟩,⟨true,17586⟩⟩, ⟨⟨false,1840⟩,⟨false,2056⟩⟩, ⟨⟨true,328⟩,⟨true,125⟩⟩], [
        ⟨⟨false,12312322968269⟩,⟨false,12325427439543⟩⟩,
        ⟨⟨true,1202426283516⟩,⟨true,1200127445614⟩⟩,
        ⟨⟨false,119830985740⟩,⟨false,120160828572⟩⟩,
        ⟨⟨true,12251741423⟩,⟨true,12208021728⟩⟩, ⟨⟨false,1264593896⟩,⟨false,1270166336⟩⟩,
        ⟨⟨true,133503053⟩,⟨true,132808038⟩⟩, ⟨⟨false,14106953⟩,⟨false,14192610⟩⟩,
        ⟨⟨true,1523214⟩,⟨true,1512636⟩⟩, ⟨⟨false,163420⟩,⟨false,164846⟩⟩,
        ⟨⟨true,18040⟩,⟨true,17693⟩⟩, ⟨⟨false,1852⟩,⟨false,2068⟩⟩, ⟨⟨true,328⟩,⟨true,125⟩⟩,
        ⟨⟨true,54⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13128933172230⟩,⟨false,13142537330625⟩⟩, [
        ⟨⟨false,13067907960952⟩,⟨false,13081533548623⟩⟩,
        ⟨⟨true,1239995505676⟩,⟨true,1237617148863⟩⟩,
        ⟨⟨false,121543430104⟩,⟨false,121879953079⟩⟩,
        ⟨⟨true,12312651667⟩,⟨true,12268498236⟩⟩, ⟨⟨false,1264447671⟩,⟨false,1270039832⟩⟩,
        ⟨⟨true,133124907⟩,⟨true,132430024⟩⟩, ⟨⟨false,14046052⟩,⟨false,14131524⟩⟩,
        ⟨⟨true,1515461⟩,⟨true,1504872⟩⟩, ⟨⟨false,162483⟩,⟨false,163956⟩⟩,
        ⟨⟨true,17967⟩,⟨true,17570⟩⟩, ⟨⟨false,1824⟩,⟨false,2088⟩⟩, ⟨⟨true,360⟩,⟨true,109⟩⟩], [
        ⟨⟨false,13128933172230⟩,⟨false,13142537330625⟩⟩,
        ⟨⟨true,1246159036020⟩,⟨true,1243777433684⟩⟩,
        ⟨⟨false,122178375695⟩,⟨false,122515777759⟩⟩,
        ⟨⟨true,12379303609⟩,⟨true,12335001706⟩⟩, ⟨⟨false,1271501642⟩,⟨false,1277115498⟩⟩,
        ⟨⟨true,133883701⟩,⟨true,133185840⟩⟩, ⟨⟨false,14127706⟩,⟨false,14213584⟩⟩,
        ⟨⟨true,1524396⟩,⟨true,1513759⟩⟩, ⟨⟨false,163459⟩,⟨false,164935⟩⟩,
        ⟨⟨true,18072⟩,⟨true,17677⟩⟩, ⟨⟨false,1836⟩,⟨false,2100⟩⟩, ⟨⟨true,360⟩,⟨true,109⟩⟩,
        ⟨⟨true,70⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13626666392097⟩,⟨false,13640501377147⟩⟩, [
        ⟨⟨false,13565260393794⟩,⟨false,13579117663252⟩⟩,
        ⟨⟨true,1259353063650⟩,⟨true,1256933497237⟩⟩,
        ⟨⟨false,122302377966⟩,⟨false,122641836569⟩⟩,
        ⟨⟨true,12342970714⟩,⟨true,12298646311⟩⟩, ⟨⟨false,1265657594⟩,⟨false,1271258915⟩⟩,
        ⟨⟨true,133174410⟩,⟨true,132479029⟩⟩, ⟨⟨false,14048033⟩,⟨false,14133574⟩⟩,
        ⟨⟨true,1515569⟩,⟨true,1504930⟩⟩, ⟨⟨false,162467⟩,⟨false,163988⟩⟩,
        ⟨⟨true,17999⟩,⟨true,17554⟩⟩, ⟨⟨false,1808⟩,⟨false,2120⟩⟩, ⟨⟨true,392⟩,⟨true,93⟩⟩], [
        ⟨⟨false,13626666392097⟩,⟨false,13640501377147⟩⟩,
        ⟨⟨true,1265531713734⟩,⟨true,1263108908104⟩⟩,
        ⟨⟨false,122937930611⟩,⟨false,123278269198⟩⟩,
        ⟨⟨true,12409647336⟩,⟨true,12365174375⟩⟩, ⟨⟨false,1272712570⟩,⟨false,1278335588⟩⟩,
        ⟨⟨true,133933246⟩,⟨true,133234889⟩⟩, ⟨⟨false,14129690⟩,⟨false,14215636⟩⟩,
        ⟨⟨true,1524504⟩,⟨true,1513817⟩⟩, ⟨⟨false,163443⟩,⟨false,164967⟩⟩,
        ⟨⟨true,18104⟩,⟨true,17661⟩⟩, ⟨⟨false,1820⟩,⟨false,2132⟩⟩, ⟨⟨true,392⟩,⟨true,93⟩⟩,
        ⟨⟨true,86⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13927397673627⟩,⟨false,13941327593423⟩⟩, [
        ⟨⟨false,13865900971769⟩,⟨false,13879853498060⟩⟩,
        ⟨⟨true,1266631718440⟩,⟨true,1264191556036⟩⟩,
        ⟨⟨false,122482938068⟩,⟨false,122823386068⟩⟩,
        ⟨⟨true,12347621408⟩,⟨true,12303258949⟩⟩, ⟨⟨false,1265778145⟩,⟨false,1271380841⟩⟩,
        ⟨⟨true,133177686⟩,⟨true,132482224⟩⟩, ⟨⟨false,14048096⟩,⟨false,14133686⟩⟩,
        ⟨⟨true,1515601⟩,⟨true,1504914⟩⟩, ⟨⟨false,162451⟩,⟨false,164020⟩⟩,
        ⟨⟨true,18031⟩,⟨true,17538⟩⟩, ⟨⟨false,1792⟩,⟨false,2152⟩⟩, ⟨⟨true,424⟩,⟨true,77⟩⟩], [
        ⟨⟨false,13927397673627⟩,⟨false,13941327593423⟩⟩,
        ⟨⟨true,1272812683996⟩,⟨true,1270369283883⟩⟩,
        ⟨⟨false,123118551268⟩,⟨false,123459879400⟩⟩,
        ⟨⟨true,12414299651⟩,⟨true,12369788629⟩⟩, ⟨⟨false,1272833163⟩,⟨false,1278457558⟩⟩,
        ⟨⟨true,133936524⟩,⟨true,133238085⟩⟩, ⟨⟨false,14129753⟩,⟨false,14215748⟩⟩,
        ⟨⟨true,1524536⟩,⟨true,1513801⟩⟩, ⟨⟨false,163427⟩,⟨false,164999⟩⟩,
        ⟨⟨true,18136⟩,⟨true,17645⟩⟩, ⟨⟨false,1804⟩,⟨false,2164⟩⟩, ⟨⟨true,424⟩,⟨true,77⟩⟩,
        ⟨⟨true,102⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14107517173945⟩,⟨false,14121477295388⟩⟩, [
        ⟨⟨false,14046010872125⟩,⟨false,14059993666175⟩⟩,
        ⟨⟨true,1268328626157⟩,⟨true,1265877929796⟩⟩,
        ⟨⟨false,122501958820⟩,⟨false,122842631437⟩⟩,
        ⟨⟨true,12347861649⟩,⟨true,12303495010⟩⟩, ⟨⟨false,1265781224⟩,⟨false,1271384027⟩⟩,
        ⟨⟨true,133177756⟩,⟨true,132482245⟩⟩, ⟨⟨false,14048080⟩,⟨false,14133718⟩⟩,
        ⟨⟨true,1515633⟩,⟨true,1504898⟩⟩, ⟨⟨false,162435⟩,⟨false,164052⟩⟩,
        ⟨⟨true,18063⟩,⟨true,17522⟩⟩, ⟨⟨false,1776⟩,⟨false,2184⟩⟩, ⟨⟨true,456⟩,⟨true,61⟩⟩], [
        ⟨⟨false,14107517173945⟩,⟨false,14121477295388⟩⟩,
        ⟨⟨true,1274509710795⟩,⟨true,1272055776718⟩⟩,
        ⟨⟨false,123137573579⟩,⟨false,123479126342⟩⟩,
        ⟨⟨true,12414539916⟩,⟨true,12370024710⟩⟩, ⟨⟨false,1272836242⟩,⟨false,1278460746⟩⟩,
        ⟨⟨true,133936594⟩,⟨true,133238106⟩⟩, ⟨⟨false,14129737⟩,⟨false,14215780⟩⟩,
        ⟨⟨true,1524568⟩,⟨true,1513785⟩⟩, ⟨⟨false,163411⟩,⟨false,165031⟩⟩,
        ⟨⟨true,18168⟩,⟨true,17629⟩⟩, ⟨⟨false,1788⟩,⟨false,2196⟩⟩, ⟨⟨true,456⟩,⟨true,61⟩⟩,
        ⟨⟨true,118⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14214450461508⟩,⟨false,14228427513955⟩⟩, [
        ⟨⟨false,14152941571756⟩,⟨false,14166941323380⟩⟩,
        ⟨⟨true,1267746524917⟩,⟨true,1265289777065⟩⟩,
        ⟨⟨false,122507070956⟩,⟨false,122847817665⟩⟩,
        ⟨⟨true,12347811160⟩,⟨true,12303443449⟩⟩, ⟨⟨false,1265781741⟩,⟨false,1271384604⟩⟩,
        ⟨⟨true,133177771⟩,⟨true,132482210⟩⟩, ⟨⟨false,14048064⟩,⟨false,14133750⟩⟩,
        ⟨⟨true,1515650⟩,⟨true,1504867⟩⟩, ⟨⟨false,162419⟩,⟨false,164084⟩⟩,
        ⟨⟨true,18080⟩,⟨true,17491⟩⟩, ⟨⟨false,1760⟩,⟨false,2216⟩⟩, ⟨⟨true,473⟩,⟨true,30⟩⟩], [
        ⟨⟨false,14214450461508⟩,⟨false,14228427513955⟩⟩,
        ⟨⟨true,1273927583925⟩,⟨true,1271467598589⟩⟩,
        ⟨⟨false,123142685987⟩,⟨false,123484312844⟩⟩,
        ⟨⟨true,12414489424⟩,⟨true,12369973147⟩⟩, ⟨⟨false,1272836759⟩,⟨false,1278461323⟩⟩,
        ⟨⟨true,133936609⟩,⟨true,133238071⟩⟩, ⟨⟨false,14129721⟩,⟨false,14215812⟩⟩,
        ⟨⟨true,1524585⟩,⟨true,1513754⟩⟩, ⟨⟨false,163395⟩,⟨false,165063⟩⟩,
        ⟨⟨true,18185⟩,⟨true,17598⟩⟩, ⟨⟨false,1772⟩,⟨false,2228⟩⟩, ⟨⟨true,473⟩,⟨true,30⟩⟩,
        ⟨⟨true,134⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14277376277730⟩,⟨false,14291373257376⟩⟩, [
        ⟨⟨false,14215853658841⟩,⟨false,14229873407029⟩⟩,
        ⟨⟨true,1266463892495⟩,⟨true,1264003138926⟩⟩,
        ⟨⟨false,122534380189⟩,⟨false,122875279313⟩⟩,
        ⟨⟨true,12347206341⟩,⟨true,12302833615⟩⟩, ⟨⟨false,1265795590⟩,⟨false,1271398643⟩⟩,
        ⟨⟨true,133177468⟩,⟨true,132481856⟩⟩, ⟨⟨false,14048051⟩,⟨false,14133785⟩⟩,
        ⟨⟨true,1515666⟩,⟨true,1504835⟩⟩, ⟨⟨false,162403⟩,⟨false,164116⟩⟩,
        ⟨⟨true,18096⟩,⟨true,17459⟩⟩, ⟨⟨false,1744⟩,⟨false,2248⟩⟩, ⟨⟨true,489⟩,⟨false,2⟩⟩], [
        ⟨⟨false,14277376277730⟩,⟨false,14291373257376⟩⟩,
        ⟨⟨true,1272644647398⟩,⟨true,1270180657151⟩⟩,
        ⟨⟨false,123170002196⟩,⟨false,123511781463⟩⟩,
        ⟨⟨true,12413884444⟩,⟨true,12369363148⟩⟩, ⟨⟨false,1272850613⟩,⟨false,1278475365⟩⟩,
        ⟨⟨true,133936306⟩,⟨true,133237717⟩⟩, ⟨⟨false,14129708⟩,⟨false,14215847⟩⟩,
        ⟨⟨true,1524601⟩,⟨true,1513722⟩⟩, ⟨⟨false,163379⟩,⟨false,165095⟩⟩,
        ⟨⟨true,18201⟩,⟨true,17566⟩⟩, ⟨⟨false,1756⟩,⟨false,2260⟩⟩, ⟨⟨true,489⟩,⟨false,2⟩⟩,
        ⟨⟨true,150⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14314082862023⟩,⟨false,14328097444901⟩⟩, [
        ⟨⟨false,14252536813802⟩,⟨false,14266574235667⟩⟩,
        ⟨⟨true,1265164837398⟩,⟨true,1262701315167⟩⟩,
        ⟨⟨false,122581063582⟩,⟨false,122922140838⟩⟩,
        ⟨⟨true,12345504307⟩,⟨true,12301122384⟩⟩, ⟨⟨false,1265858489⟩,⟨false,1271462027⟩⟩,
        ⟨⟨true,133175135⟩,⟨true,132479455⟩⟩, ⟨⟨false,14048117⟩,⟨false,14133900⟩⟩,
        ⟨⟨true,1515682⟩,⟨true,1504803⟩⟩, ⟨⟨false,162387⟩,⟨false,164148⟩⟩,
        ⟨⟨true,18112⟩,⟨true,17427⟩⟩, ⟨⟨false,1728⟩,⟨false,2280⟩⟩, ⟨⟨true,505⟩,⟨false,34⟩⟩], [
        ⟨⟨false,14314082862023⟩,⟨false,14328097444901⟩⟩,
        ⟨⟨true,1271344738157⟩,⟨true,1268877980318⟩⟩,
        ⟨⟨false,123216717164⟩,⟨false,123558674575⟩⟩,
        ⟨⟨true,12412181229⟩,⟨true,12367650733⟩⟩, ⟨⟨false,1272913559⟩,⟨false,1278538792⟩⟩,
        ⟨⟨true,133933971⟩,⟨true,133235315⟩⟩, ⟨⟨false,14129774⟩,⟨false,14215962⟩⟩,
        ⟨⟨true,1524617⟩,⟨true,1513690⟩⟩, ⟨⟨false,163363⟩,⟨false,165127⟩⟩,
        ⟨⟨true,18217⟩,⟨true,17534⟩⟩, ⟨⟨false,1740⟩,⟨false,2292⟩⟩, ⟨⟨true,505⟩,⟨false,34⟩⟩,
        ⟨⟨true,166⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14335308378425⟩,⟨false,14349336694215⟩⟩, [
        ⟨⟨false,14273734994872⟩,⟨false,14287786204242⟩⟩,
        ⟨⟨true,1264093935920⟩,⟨true,1261628457359⟩⟩,
        ⟨⟨false,122635558331⟩,⟨false,122976805951⟩⟩,
        ⟨⟨true,12342710891⟩,⟨true,12298316759⟩⟩, ⟨⟨false,1266002695⟩,⟨false,1271607077⟩⟩,
        ⟨⟨true,133167660⟩,⟨true,132471880⟩⟩, ⟨⟨false,14048484⟩,⟨false,14134318⟩⟩,
        ⟨⟨true,1515686⟩,⟨true,1504759⟩⟩, ⟨⟨false,162371⟩,⟨false,164180⟩⟩,
        ⟨⟨true,18128⟩,⟨true,17395⟩⟩, ⟨⟨false,1712⟩,⟨false,2312⟩⟩, ⟨⟨true,521⟩,⟨false,66⟩⟩], [
        ⟨⟨false,14335308378425⟩,⟨false,14349336694215⟩⟩,
        ⟨⟨true,1270272435521⟩,⟨true,1267803722271⟩⟩,
        ⟨⟨false,123271284260⟩,⟨false,123613412067⟩⟩,
        ⟨⟨true,12409384050⟩,⟨true,12364841340⟩⟩, ⟨⟨false,1273057962⟩,⟨false,1278684036⟩⟩,
        ⟨⟨true,133926484⟩,⟨true,133227729⟩⟩, ⟨⟨false,14130143⟩,⟨false,14216381⟩⟩,
        ⟨⟨true,1524621⟩,⟨true,1513646⟩⟩, ⟨⟨false,163347⟩,⟨false,165159⟩⟩,
        ⟨⟨true,18233⟩,⟨true,17502⟩⟩, ⟨⟨false,1724⟩,⟨false,2324⟩⟩, ⟨⟨true,521⟩,⟨false,66⟩⟩,
        ⟨⟨true,182⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14347475048502⟩,⟨false,14361513328576⟩⟩, [
        ⟨⟨false,14285875263007⟩,⟨false,14299936472350⟩⟩,
        ⟨⟨true,1263296281695⟩,⟨true,1260829391609⟩⟩,
        ⟨⟨false,122688194246⟩,⟨false,123029590017⟩⟩,
        ⟨⟨true,12339222288⟩,⟨true,12294814685⟩⟩, ⟨⟨false,1266234911⟩,⟨false,1271840454⟩⟩,
        ⟨⟨true,133152158⟩,⟨true,132456240⟩⟩, ⟨⟨false,14049503⟩,⟨false,14135391⟩⟩,
        ⟨⟨true,1515641⟩,⟨true,1504664⟩⟩, ⟨⟨false,162355⟩,⟨false,164212⟩⟩,
        ⟨⟨true,18144⟩,⟨true,17363⟩⟩, ⟨⟨false,1696⟩,⟨false,2344⟩⟩, ⟨⟨true,537⟩,⟨false,98⟩⟩], [
        ⟨⟨false,14347475048502⟩,⟨false,14361513328576⟩⟩,
        ⟨⟨true,1269473031383⟩,⟨true,1267002907205⟩⟩,
        ⟨⟨false,123324036662⟩,⟨false,123666312704⟩⟩,
        ⟨⟨true,12405887659⟩,⟨true,12361331461⟩⟩, ⟨⟨false,1273290701⟩,⟨false,1278917941⟩⟩,
        ⟨⟨true,133910946⟩,⟨true,133212052⟩⟩, ⟨⟨false,14131164⟩,⟨false,14217456⟩⟩,
        ⟨⟨true,1524575⟩,⟨true,1513551⟩⟩, ⟨⟨false,163331⟩,⟨false,165191⟩⟩,
        ⟨⟨true,18249⟩,⟨true,17470⟩⟩, ⟨⟨false,1708⟩,⟨false,2356⟩⟩, ⟨⟨true,537⟩,⟨false,98⟩⟩,
        ⟨⟨true,198⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14354388332065⟩,⟨false,14368433494419⟩⟩, [
        ⟨⟨false,14292765817477⟩,⟨false,14306833928916⟩⟩,
        ⟨⟨true,1262738379033⟩,⟨true,1260270475479⟩⟩,
        ⟨⟨false,122733496357⟩,⟨false,123075013552⟩⟩,
        ⟨⟨true,12335533051⟩,⟨true,12291112189⟩⟩, ⟨⟨false,1266536219⟩,⟨false,1272143137⟩⟩,
        ⟨⟨true,133127497⟩,⟨true,132431402⟩⟩, ⟨⟨false,14051506⟩,⟨false,14137455⟩⟩,
        ⟨⟨true,1515496⟩,⟨true,1504471⟩⟩, ⟨⟨false,162344⟩,⟨false,164249⟩⟩,
        ⟨⟨true,18160⟩,⟨true,17331⟩⟩, ⟨⟨false,1680⟩,⟨false,2376⟩⟩, ⟨⟨true,553⟩,⟨false,130⟩⟩], [
        ⟨⟨false,14354388332065⟩,⟨false,14368433494419⟩⟩,
        ⟨⟨true,1268913277678⟩,⟨true,1266442140061⟩⟩,
        ⟨⟨false,123369489955⟩,⟨false,123711887563⟩⟩,
        ⟨⟨true,12402186040⟩,⟨true,12357616558⟩⟩, ⟨⟨false,1273593027⟩,⟨false,1279221645⟩⟩,
        ⟨⟨true,133886204⟩,⟨true,133187129⟩⟩, ⟨⟨false,14133175⟩,⟨false,14219526⟩⟩,
        ⟨⟨true,1524430⟩,⟨true,1513358⟩⟩, ⟨⟨false,163320⟩,⟨false,165228⟩⟩,
        ⟨⟨true,18265⟩,⟨true,17438⟩⟩, ⟨⟨false,1692⟩,⟨false,2388⟩⟩, ⟨⟨true,553⟩,⟨false,130⟩⟩,
        ⟨⟨true,214⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14358282334167⟩,⟨false,14372332078214⟩⟩, [
        ⟨⟨false,14296641736758⟩,⟨false,14310714438676⟩⟩,
        ⟨⟨true,1262365098818⟩,⟨true,1259896481465⟩⟩,
        ⟨⟨false,122769520651⟩,⟨false,123111133605⟩⟩,
        ⟨⟨true,12332049292⟩,⟨true,12287616333⟩⟩, ⟨⟨false,1266873811⟩,⟨false,1272482200⟩⟩,
        ⟨⟨true,133094734⟩,⟨true,132398428⟩⟩, ⟨⟨false,14054672⟩,⟨false,14140689⟩⟩,
        ⟨⟨true,1515210⟩,⟨true,1504134⟩⟩, ⟨⟨false,162351⟩,⟨false,164304⟩⟩,
        ⟨⟨true,18176⟩,⟨true,17299⟩⟩, ⟨⟨false,1664⟩,⟨false,2408⟩⟩, ⟨⟨true,569⟩,⟨false,162⟩⟩], [
        ⟨⟨false,14358282334167⟩,⟨false,14372332078214⟩⟩,
        ⟨⟨true,1268538248682⟩,⟨true,1266066396795⟩⟩,
        ⟨⟨false,123405683721⟩,⟨false,123748177271⟩⟩,
        ⟨⟨true,12398685825⟩,⟨true,12354104214⟩⟩, ⟨⟨false,1273932222⟩,⟨false,1279562312⟩⟩,
        ⟨⟨true,133853287⟩,⟨true,133153998⟩⟩, ⟨⟨false,14136357⟩,⟨false,14222775⟩⟩,
        ⟨⟨true,1524141⟩,⟨true,1513021⟩⟩, ⟨⟨false,163327⟩,⟨false,165283⟩⟩,
        ⟨⟨true,18281⟩,⟨true,17406⟩⟩, ⟨⟨false,1676⟩,⟨false,2420⟩⟩, ⟨⟨true,569⟩,⟨false,162⟩⟩,
        ⟨⟨true,230⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14360456572572⟩,⟨false,14374509278468⟩⟩, [
        ⟨⟨false,14298802406620⟩,⟨false,14312878072455⟩⟩,
        ⟨⟨true,1262123695533⟩,⟨true,1259654586346⟩⟩,
        ⟨⟨false,122796533692⟩,⟨false,123138220024⟩⟩,
        ⟨⟨true,12329021853⟩,⟨true,12284578485⟩⟩, ⟨⟨false,1267213622⟩,⟨false,1272823459⟩⟩,
        ⟨⟨true,133056551⟩,⟨true,132360013⟩⟩, ⟨⟨false,14058951⟩,⟨false,14145039⟩⟩,
        ⟨⟨true,1514749⟩,⟨true,1503621⟩⟩, ⟨⟨false,162382⟩,⟨false,164383⟩⟩,
        ⟨⟨true,18192⟩,⟨true,17267⟩⟩, ⟨⟨false,1648⟩,⟨false,2440⟩⟩, ⟨⟨true,585⟩,⟨false,194⟩⟩], [
        ⟨⟨false,14360456572572⟩,⟨false,14374509278468⟩⟩,
        ⟨⟨true,1268295324689⟩,⟨true,1265822980149⟩⟩,
        ⟨⟨false,123432867466⟩,⟨false,123775434601⟩⟩,
        ⟨⟨true,12395639194⟩,⟨true,12351047137⟩⟩, ⟨⟨false,1274274193⟩,⟨false,1279905737⟩⟩,
        ⟨⟨true,133814860⟩,⟨true,133115337⟩⟩, ⟨⟨false,14140664⟩,⟨false,14227152⟩⟩,
        ⟨⟨true,1523676⟩,⟨true,1512505⟩⟩, ⟨⟨false,163358⟩,⟨false,165362⟩⟩,
        ⟨⟨true,18297⟩,⟨true,17374⟩⟩, ⟨⟨false,1660⟩,⟨false,2452⟩⟩, ⟨⟨true,585⟩,⟨false,194⟩⟩,
        ⟨⟨true,246⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,157073089682⟩,⟨true,147256021577⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,157073089682⟩,⟨true,147256021577⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z48B0
