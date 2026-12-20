import Discharge.CalEarly.P3Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z33B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z33D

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

private def midA : Iv := ⟨⟨false,22470982376627⟩,⟨false,22473020679028⟩⟩
private def halfA : Iv := ⟨⟨false,4008469346519⟩,⟨false,4008532585796⟩⟩
private def midB : Iv := ⟨⟨false,30625753475781⟩,⟨false,30626804246620⟩⟩
private def halfB : Iv := ⟨⟨false,4145250981796⟩,⟨false,4146301752635⟩⟩
private def midDiff : Iv := ⟨⟨true,8154771099156⟩,⟨true,8153783567590⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135185635610⟩,⟨true,4135133292433⟩⟩,
    ⟨⟨false,131951422189⟩,⟨false,131952346554⟩⟩, ⟨⟨false,1170216561⟩,⟨false,1170307413⟩⟩,
    ⟨⟨true,13625109⟩,⟨true,13624981⟩⟩, ⟨⟨true,1038739⟩,⟨true,1038647⟩⟩,
    ⟨⟨false,10970⟩,⟨false,10974⟩⟩, ⟨⟨false,1341⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135131541540⟩,⟨false,4135187422421⟩⟩,
    ⟨⟨false,131854212763⟩,⟨false,131890219676⟩⟩, ⟨⟨false,1456481050⟩,⟨false,1457150720⟩⟩,
    ⟨⟨true,12439991⟩,⟨true,12427411⟩⟩, ⟨⟨true,1308392⟩,⟨true,1307127⟩⟩,
    ⟨⟨false,5587⟩,⟨false,5610⟩⟩, ⟨⟨false,2010⟩,⟨false,2019⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1785072008371⟩,⟨false,1785656772872⟩⟩, [
        ⟨⟨false,1773873536584⟩,⟨false,1774463582011⟩⟩,
        ⟨⟨true,198941700815⟩,⟨true,198784288430⟩⟩,
        ⟨⟨false,22306857409⟩,⟨false,22334993408⟩⟩, ⟨⟨true,2510974029⟩,⟨true,2506609873⟩⟩,
        ⟨⟨false,282046861⟩,⟨false,282676189⟩⟩, ⟨⟨true,31865471⟩,⟨true,31778626⟩⟩,
        ⟨⟨false,3585250⟩,⟨false,3596909⟩⟩, ⟨⟨true,406556⟩,⟨true,404997⟩⟩,
        ⟨⟨false,45795⟩,⟨false,46024⟩⟩, ⟨⟨true,5235⟩,⟨true,5164⟩⟩,
        ⟨⟨false,564⟩,⟨false,617⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1785072008371⟩,⟨false,1785656772872⟩⟩,
        ⟨⟨true,200200087953⟩,⟨true,200042664882⟩⟩,
        ⟨⟨false,22448452636⟩,⟨false,22476659248⟩⟩, ⟨⟨true,2526943844⟩,⟨true,2522563746⟩⟩,
        ⟨⟨false,283846792⟩,⟨false,284478838⟩⟩, ⟨⟨true,32069215⟩,⟨true,31981960⟩⟩,
        ⟨⟨false,3608249⟩,⟨false,3619968⟩⟩, ⟨⟨true,409169⟩,⟨true,407603⟩⟩,
        ⟨⟨false,46090⟩,⟨false,46320⟩⟩, ⟨⟨true,5269⟩,⟨true,5200⟩⟩,
        ⟨⟨false,569⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3088874439380⟩,⟨false,3089836850686⟩⟩, [
        ⟨⟨false,3071469979503⟩,⟨false,3072441531506⟩⟩,
        ⟨⟨true,325622904349⟩,⟨true,325361557953⟩⟩,
        ⟨⟨false,34676774733⟩,⟨false,34721752953⟩⟩, ⟨⟨true,3724350918⟩,⟨true,3717667024⟩⟩,
        ⟨⟨false,400825782⟩,⟨false,401750062⟩⟩, ⟨⟨true,43571489⟩,⟨true,43448852⟩⟩,
        ⟨⟨false,4733848⟩,⟨false,4749739⟩⟩, ⟨⟨true,520298⟩,⟨true,518222⟩⟩,
        ⟨⟨false,56958⟩,⟨false,57282⟩⟩, ⟨⟨true,6372⟩,⟨true,6246⟩⟩,
        ⟨⟨false,649⟩,⟨false,753⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3088874439380⟩,⟨false,3089836850686⟩⟩,
        ⟨⟨true,327488842732⟩,⟨true,327227526485⟩⟩,
        ⟨⟨false,34877962276⟩,⟨false,34923040948⟩⟩, ⟨⟨true,3746182165⟩,⟨true,3739475994⟩⟩,
        ⟨⟨false,403201990⟩,⟨false,404129956⟩⟩, ⟨⟨true,43832177⟩,⟨true,43709001⟩⟩,
        ⟨⟨false,4762455⟩,⟨false,4778426⟩⟩, ⟨⟨true,523468⟩,⟨true,521384⟩⟩,
        ⟨⟨false,57307⟩,⟨false,57634⟩⟩, ⟨⟨true,6411⟩,⟨true,6287⟩⟩,
        ⟨⟨false,655⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4033288865010⟩,⟨false,4034489043604⟩⟩, [
        ⟨⟨false,4012627730582⟩,⟨false,4013839692992⟩⟩,
        ⟨⟨true,403772676410⟩,⟨true,403443020763⟩⟩,
        ⟨⟨false,41171224055⟩,⟨false,41226024273⟩⟩, ⟨⟨true,4267065166⟩,⟨true,4259207092⟩⟩,
        ⟨⟨false,446094126⟩,⟨false,447147109⟩⟩, ⟨⟨true,47378187⟩,⟨true,47242107⟩⟩,
        ⟨⟨false,5052447⟩,⟨false,5069722⟩⟩, ⟨⟨true,547273⟩,⟨true,545032⟩⟩,
        ⟨⟨false,59197⟩,⟨false,59582⟩⟩, ⟨⟨true,6589⟩,⟨true,6412⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4033288865010⟩,⟨false,4034489043604⟩⟩,
        ⟨⟨true,405910132913⟩,⟨true,405580549199⟩⟩,
        ⟨⟨false,41395111965⟩,⟨false,41450024479⟩⟩, ⟨⟨true,4290800921⟩,⟨true,4282918259⟩⟩,
        ⟨⟨false,448630108⟩,⟨false,449687087⟩⟩, ⟨⟨true,47652364⟩,⟨true,47515706⟩⟩,
        ⟨⟨false,5082189⟩,⟨false,5099549⟩⟩, ⟨⟨true,550537⟩,⟨true,548289⟩⟩,
        ⟨⟨false,59555⟩,⟨false,59941⟩⟩, ⟨⟨true,6628⟩,⟨true,6453⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4711723820594⟩,⟨false,4713069129730⟩⟩, [
        ⟨⟨false,4689473400926⟩,⟨false,4690832188077⟩⟩,
        ⟨⟨true,450052633564⟩,⟨true,449678157768⟩⟩,
        ⟨⟨false,44341552612⟩,⟨false,44401893945⟩⟩, ⟨⟨true,4485822351⟩,⟨true,4477407319⟩⟩,
        ⟨⟨false,461166700⟩,⟨false,462270709⟩⟩, ⟨⟨true,48427498⟩,⟨true,48286951⟩⟩,
        ⟨⟨false,5125112⟩,⟨false,5142793⟩⟩, ⟨⟨true,552399⟩,⟨true,550084⟩⟩,
        ⟨⟨false,59527⟩,⟨false,59964⟩⟩, ⟨⟨true,6638⟩,⟨true,6413⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4711723820594⟩,⟨false,4713069129730⟩⟩,
        ⟨⟨true,452299446289⟩,⟨true,451925070538⟩⟩,
        ⟨⟨false,44572996488⟩,⟨false,44633454484⟩⟩, ⟨⟨true,4510082657⟩,⟨true,4501642287⟩⟩,
        ⟨⟨false,463739115⟩,⟨false,464847208⟩⟩, ⟨⟨true,48704226⟩,⟨true,48563096⟩⟩,
        ⟨⟨false,5155032⟩,⟨false,5172800⟩⟩, ⟨⟨true,555675⟩,⟨true,553350⟩⟩,
        ⟨⟨false,59886⟩,⟨false,60324⟩⟩, ⟨⟨true,6677⟩,⟨true,6454⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5195059213679⟩,⟨false,5196489649977⟩⟩, [
        ⟨⟨false,5172109734304⟩,⟨false,5173554651626⟩⟩,
        ⟨⟨true,475945290049⟩,⟨true,475541384585⟩⟩,
        ⟨⟨false,45736144126⟩,⟨false,45799466031⟩⟩, ⟨⟨true,4561717615⟩,⟨true,4553062225⟩⟩,
        ⟨⟨false,465294893⟩,⟨false,466416509⟩⟩, ⟨⟨true,48655260⟩,⟨true,48513459⟩⟩,
        ⟨⟨false,5137591⟩,⟨false,5155390⟩⟩, ⟨⟨true,553121⟩,⟨true,550753⟩⟩,
        ⟨⟨false,59541⟩,⟨false,60027⟩⟩, ⟨⟨true,6670⟩,⟨true,6397⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5195059213679⟩,⟨false,5196489649977⟩⟩,
        ⟨⟨true,478230011407⟩,⟨true,477826220554⟩⟩,
        ⟨⟨false,45969657338⟩,⟨false,46033097360⟩⟩, ⟨⟨true,4586091679⟩,⟨true,4577410743⟩⟩,
        ⟨⟨false,467873572⟩,⟨false,468999290⟩⟩, ⟨⟨true,48932335⟩,⟨true,48789949⟩⟩,
        ⟨⟨false,5167531⟩,⟨false,5185413⟩⟩, ⟨⟨true,556398⟩,⟨true,554019⟩⟩,
        ⟨⟨false,59900⟩,⟨false,60387⟩⟩, ⟨⟨true,6709⟩,⟨true,6438⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5536553748188⟩,⟨false,5538031439099⟩⟩, [
        ⟨⟨false,5513343633750⟩,⟨false,5514836337158⟩⟩,
        ⟨⟨true,489203424549⟩,⟨true,488780118162⟩⟩,
        ⟨⟨false,46255932125⟩,⟨false,46320739919⟩⟩, ⟨⟨true,4582448226⟩,⟨true,4573703646⟩⟩,
        ⟨⟨false,466123368⟩,⟨false,467249865⟩⟩, ⟨⟨true,48689111⟩,⟨true,48547029⟩⟩,
        ⟨⟨false,5138942⟩,⟨false,5156799⟩⟩, ⟨⟨true,553202⟩,⟨true,550785⟩⟩,
        ⟨⟨false,59525⟩,⟨false,60059⟩⟩, ⟨⟨true,6702⟩,⟨true,6381⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5536553748188⟩,⟨false,5538031439099⟩⟩,
        ⟨⟨true,491498490295⟩,⟨true,491075304154⟩⟩,
        ⟨⟨false,46489860755⟩,⟨false,46554787088⟩⟩, ⟨⟨true,4606839172⟩,⟨true,4598069003⟩⟩,
        ⟨⟨false,468702734⟩,⟨false,469833336⟩⟩, ⟨⟨true,48966214⟩,⟨true,48823549⟩⟩,
        ⟨⟨false,5168883⟩,⟨false,5186823⟩⟩, ⟨⟨true,556479⟩,⟨true,554051⟩⟩,
        ⟨⟨false,59884⟩,⟨false,60419⟩⟩, ⟨⟨true,6741⟩,⟨true,6422⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5775837766272⟩,⟨false,5777339546900⟩⟩, [
        ⟨⟨false,5752556645638⟩,⟨false,5754073669750⟩⟩,
        ⟨⟨true,494942570919⟩,⟨true,494506380556⟩⟩,
        ⟨⟨false,46397370152⟩,⟨false,46462817789⟩⟩, ⟨⟨true,4586065325⟩,⟨true,4577295853⟩⟩,
        ⟨⟨false,466216813⟩,⟨false,467344226⟩⟩, ⟨⟨true,48691644⟩,⟨true,48549489⟩⟩,
        ⟨⟨false,5138985⟩,⟨false,5156890⟩⟩, ⟨⟨true,553234⟩,⟨true,550769⟩⟩,
        ⟨⟨false,59509⟩,⟨false,60091⟩⟩, ⟨⟨true,6734⟩,⟨true,6365⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5775837766272⟩,⟨false,5777339546900⟩⟩,
        ⟨⟨true,497239438662⟩,⟨true,496803369813⟩⟩,
        ⟨⟨false,46631345695⟩,⟨false,46696911963⟩⟩, ⟨⟨true,4610457523⟩,⟨true,4601662454⟩⟩,
        ⟨⟨false,468796213⟩,⟨false,469927733⟩⟩, ⟨⟨true,48968747⟩,⟨true,48826010⟩⟩,
        ⟨⟨false,5168926⟩,⟨false,5186914⟩⟩, ⟨⟨true,556511⟩,⟨true,554035⟩⟩,
        ⟨⟨false,59868⟩,⟨false,60451⟩⟩, ⟨⟨true,6773⟩,⟨true,6406⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5942117149089⟩,⟨false,5943629408516⟩⟩, [
        ⟨⟨false,5918827674625⟩,⟨false,5920355231946⟩⟩,
        ⟨⟨true,496449600197⟩,⟨true,496004764334⟩⟩,
        ⟨⟨false,46413932371⟩,⟨false,46479560788⟩⟩, ⟨⟨true,4586271305⟩,⟨true,4577498494⟩⟩,
        ⟨⟨false,466219422⟩,⟨false,467346930⟩⟩, ⟨⟨true,48691707⟩,⟨true,48549504⟩⟩,
        ⟨⟨false,5138969⟩,⟨false,5156922⟩⟩, ⟨⟨true,553266⟩,⟨true,550753⟩⟩,
        ⟨⟨false,59493⟩,⟨false,60123⟩⟩, ⟨⟨true,6766⟩,⟨true,6349⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5942117149089⟩,⟨false,5943629408516⟩⟩,
        ⟨⟨true,498746570100⟩,⟨true,498301855745⟩⟩,
        ⟨⟨false,46647909241⟩,⟨false,46713656293⟩⟩, ⟨⟨true,4610663521⟩,⟨true,4601865115⟩⟩,
        ⟨⟨false,468798822⟩,⟨false,469930437⟩⟩, ⟨⟨true,48968810⟩,⟨true,48826025⟩⟩,
        ⟨⟨false,5168910⟩,⟨false,5186946⟩⟩, ⟨⟨true,556543⟩,⟨true,554019⟩⟩,
        ⟨⟨false,59852⟩,⟨false,60483⟩⟩, ⟨⟨true,6805⟩,⟨true,6390⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6056707962670⟩,⟨false,6058227401638⟩⟩, [
        ⟨⟨false,6033415374378⟩,⟨false,6034950138664⟩⟩,
        ⟨⟨true,495770063078⟩,⟨true,495319339961⟩⟩,
        ⟨⟨false,46420092829⟩,⟨false,46485800489⟩⟩, ⟨⟨true,4586208321⟩,⟨true,4577434307⟩⟩,
        ⟨⟨false,466220093⟩,⟨false,467347664⟩⟩, ⟨⟨true,48691720⟩,⟨true,48549469⟩⟩,
        ⟨⟨false,5138953⟩,⟨false,5156954⟩⟩, ⟨⟨true,553283⟩,⟨true,550722⟩⟩,
        ⟨⟨false,59477⟩,⟨false,60155⟩⟩, ⟨⟨true,6783⟩,⟨true,6318⟩⟩,
        ⟨⟨false,545⟩,⟨false,986⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6056707962670⟩,⟨false,6058227401638⟩⟩,
        ⟨⟨true,498067001051⟩,⟨true,497616399717⟩⟩,
        ⟨⟨false,46654070044⟩,⟨false,46719896347⟩⟩, ⟨⟨true,4610600531⟩,⟨true,4601800924⟩⟩,
        ⟨⟨false,468799493⟩,⟨false,469931171⟩⟩, ⟨⟨true,48968823⟩,⟨true,48825990⟩⟩,
        ⟨⟨false,5168894⟩,⟨false,5186978⟩⟩, ⟨⟨true,556560⟩,⟨true,553988⟩⟩,
        ⟨⟨false,59836⟩,⟨false,60515⟩⟩, ⟨⟨true,6822⟩,⟨true,6359⟩⟩,
        ⟨⟨false,551⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6135023293647⟩,⟨false,6136550928296⟩⟩, [
        ⟨⟨false,6111712637697⟩,⟨false,6113255675234⟩⟩,
        ⟨⟨true,494126568752⟩,⟨true,493671771560⟩⟩,
        ⟨⟨false,46456064600⟩,⟨false,46521934567⟩⟩, ⟨⟨true,4585390782⟩,⟨true,4576611091⟩⟩,
        ⟨⟨false,466239285⟩,⟨false,467367062⟩⟩, ⟨⟨true,48691278⟩,⟨true,48548977⟩⟩,
        ⟨⟨false,5138943⟩,⟨false,5156992⟩⟩, ⟨⟨true,553299⟩,⟨true,550690⟩⟩,
        ⟨⟨false,59461⟩,⟨false,60187⟩⟩, ⟨⟨true,6799⟩,⟨true,6286⟩⟩,
        ⟨⟨false,529⟩,⟨false,1018⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6135023293647⟩,⟨false,6136550928296⟩⟩,
        ⟨⟨true,496423095959⟩,⟨true,495968421588⟩⟩,
        ⟨⟨false,46690051468⟩,⟨false,46756040072⟩⟩, ⟨⟨true,4609782759⟩,⟨true,4600977474⟩⟩,
        ⟨⟨false,468818690⟩,⟨false,469950573⟩⟩, ⟨⟨true,48968381⟩,⟨true,48825498⟩⟩,
        ⟨⟨false,5168884⟩,⟨false,5187016⟩⟩, ⟨⟨true,556576⟩,⟨true,553956⟩⟩,
        ⟨⟨false,59820⟩,⟨false,60547⟩⟩, ⟨⟨true,6838⟩,⟨true,6327⟩⟩,
        ⟨⟨false,535⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6188104219419⟩,⟨false,6189639654637⟩⟩, [
        ⟨⟨false,6164758357932⟩,⟨false,6166309286466⟩⟩,
        ⟨⟨true,492210746426⟩,⟨true,491753092322⟩⟩,
        ⟨⟨false,46526262988⟩,⟨false,46592328227⟩⟩, ⟨⟨true,4582782290⟩,⟨true,4573991952⟩⟩,
        ⟨⟨false,466337497⟩,⟨false,467465859⟩⟩, ⟨⟨true,48687555⟩,⟨true,48545182⟩⟩,
        ⟨⟨false,5139064⟩,⟨false,5157161⟩⟩, ⟨⟨true,553315⟩,⟨true,550658⟩⟩,
        ⟨⟨false,59445⟩,⟨false,60219⟩⟩, ⟨⟨true,6815⟩,⟨true,6254⟩⟩,
        ⟨⟨false,513⟩,⟨false,1050⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6188104219419⟩,⟨false,6189639654637⟩⟩,
        ⟨⟨true,494505965427⟩,⟨true,494048435807⟩⟩,
        ⟨⟨false,46760299132⟩,⟨false,46826482996⟩⟩, ⟨⟨true,4607172389⟩,⟨true,4598356450⟩⟩,
        ⟨⟨false,468916974⟩,⟨false,470049443⟩⟩, ⟨⟨true,48964655⟩,⟨true,48821699⟩⟩,
        ⟨⟨false,5169005⟩,⟨false,5187185⟩⟩, ⟨⟨true,556592⟩,⟨true,553924⟩⟩,
        ⟨⟨false,59804⟩,⟨false,60579⟩⟩, ⟨⟨true,6854⟩,⟨true,6295⟩⟩,
        ⟨⟨false,519⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6223784224298⟩,⟨false,6225326423474⟩⟩, [
        ⟨⟨false,6200390999887⟩,⟨false,6201948776009⟩⟩,
        ⟨⟨true,490382521500⟩,⟨true,489922841064⟩⟩,
        ⟨⟨false,46620743477⟩,⟨false,46687003003⟩⟩, ⟨⟨true,4577864450⟩,⟨true,4569059609⟩⟩,
        ⟨⟨false,466595262⟩,⟨false,467724656⟩⟩, ⟨⟨true,48673972⟩,⟨true,48531490⟩⟩,
        ⟨⟨false,5139762⟩,⟨false,5157910⟩⟩, ⟨⟨true,553300⟩,⟨true,550595⟩⟩,
        ⟨⟨false,59429⟩,⟨false,60251⟩⟩, ⟨⟨true,6831⟩,⟨true,6222⟩⟩,
        ⟨⟨false,497⟩,⟨false,1082⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6223784224298⟩,⟨false,6225326423474⟩⟩,
        ⟨⟨true,492675275297⟩,⟨true,492215721253⟩⟩,
        ⟨⟨false,46854908849⟩,⟨false,46921287007⟩⟩, ⟨⟨true,4602247729⟩,⟨true,4593417281⟩⟩,
        ⟨⟨false,469175102⟩,⟨false,470308601⟩⟩, ⟨⟨true,48951054⟩,⟨true,48807985⟩⟩,
        ⟨⟨false,5169705⟩,⟨false,5187937⟩⟩, ⟨⟨true,556577⟩,⟨true,553861⟩⟩,
        ⟨⟨false,59788⟩,⟨false,60611⟩⟩, ⟨⟨true,6870⟩,⟨true,6263⟩⟩,
        ⟨⟨false,503⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6247569382040⟩,⟨false,6249117111265⟩⟩, [
        ⟨⟨false,6224123218191⟩,⟨false,6225686592856⟩⟩,
        ⟨⟨true,488802829235⟩,⟨true,488341699216⟩⟩,
        ⟨⟨false,46726346162⟩,⟨false,46792781512⟩⟩, ⟨⟨true,4570774213⟩,⟨true,4561952507⟩⟩,
        ⟨⟨false,467073336⟩,⟨false,468204233⟩⟩, ⟨⟨true,48641622⟩,⟨true,48498973⟩⟩,
        ⟨⟨false,5141941⟩,⟨false,5160145⟩⟩, ⟨⟨true,553173⟩,⟨true,550420⟩⟩,
        ⟨⟨false,59415⟩,⟨false,60285⟩⟩, ⟨⟨true,6847⟩,⟨true,6190⟩⟩,
        ⟨⟨false,481⟩,⟨false,1114⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6247569382040⟩,⟨false,6249117111265⟩⟩,
        ⟨⟨true,491092028732⟩,⟨true,490631026919⟩⟩,
        ⟨⟨false,46960751207⟩,⟨false,47027305222⟩⟩, ⟨⟨true,4595141265⟩,⟨true,4586293936⟩⟩,
        ⟨⟨false,469654280⟩,⟨false,470789282⟩⟩, ⟨⟨true,48918629⟩,⟨true,48775389⟩⟩,
        ⟨⟨false,5171886⟩,⟨false,5190177⟩⟩, ⟨⟨true,556450⟩,⟨true,553686⟩⟩,
        ⟨⟨false,59774⟩,⟨false,60645⟩⟩, ⟨⟨true,6886⟩,⟨true,6231⟩⟩,
        ⟨⟨false,487⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6263294064372⟩,⟨false,6264846129483⟩⟩, [
        ⟨⟨false,6239795059626⟩,⟨false,6241362821735⟩⟩,
        ⟨⟨true,487519584355⟩,⟨true,487057402426⟩⟩,
        ⟨⟨false,46831721508⟩,⟨false,46898307414⟩⟩, ⟨⟨true,4562096094⟩,⟨true,4553256825⟩⟩,
        ⟨⟨false,467790069⟩,⟨false,468922856⟩⟩, ⟨⟨true,48582279⟩,⟨true,48439396⟩⟩,
        ⟨⟨false,5146851⟩,⟨false,5165122⟩⟩, ⟨⟨true,552785⟩,⟨true,549983⟩⟩,
        ⟨⟨false,59426⟩,⟨false,60344⟩⟩, ⟨⟨true,6863⟩,⟨true,6158⟩⟩,
        ⟨⟨false,465⟩,⟨false,1146⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6263294064372⟩,⟨false,6264846129483⟩⟩,
        ⟨⟨true,489804432123⟩,⟨true,489342380079⟩⟩,
        ⟨⟨false,47066485968⟩,⟨false,47133190623⟩⟩, ⟨⟨true,4586433378⟩,⟨true,4577568461⟩⟩,
        ⟨⟨false,470373485⟩,⟨false,471510378⟩⟩, ⟨⟨true,48859080⟩,⟨true,48715603⟩⟩,
        ⟨⟨false,5176811⟩,⟨false,5195167⟩⟩, ⟨⟨true,556061⟩,⟨true,553248⟩⟩,
        ⟨⟨false,59785⟩,⟨false,60704⟩⟩, ⟨⟨true,6902⟩,⟨true,6199⟩⟩,
        ⟨⟨false,471⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6273603916539⟩,⟨false,6275159273443⟩⟩, [
        ⟨⟨false,6250056111156⟩,⟨false,6251627201269⟩⟩,
        ⟨⟨true,486521559101⟩,⟨true,486058599935⟩⟩,
        ⟨⟨false,46928991368⟩,⟨false,46995701584⟩⟩, ⟨⟨true,4552596390⟩,⟨true,4543740133⟩⟩,
        ⟨⟨false,468719760⟩,⟨false,469854679⟩⟩, ⟨⟨true,48491129⟩,⟨true,48347948⟩⟩,
        ⟨⟨false,5155786⟩,⟨false,5174135⟩⟩, ⟨⟨true,551928⟩,⟨true,549075⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60455⟩⟩, ⟨⟨true,6879⟩,⟨true,6126⟩⟩,
        ⟨⟨false,449⟩,⟨false,1178⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6273603916539⟩,⟨false,6275159273443⟩⟩,
        ⟨⟨true,488801640726⟩,⟨true,488338812674⟩⟩,
        ⟨⟨false,47164222261⟩,⟨false,47231051365⟩⟩, ⟨⟨true,4576887932⟩,⟨true,4568005992⟩⟩,
        ⟨⟨false,471307669⟩,⟨false,472446703⟩⟩, ⟨⟨true,48767489⟩,⟨true,48623710⟩⟩,
        ⟨⟨false,5185791⟩,⟨false,5204223⟩⟩, ⟨⟨true,555199⟩,⟨true,552332⟩⟩,
        ⟨⟨false,59848⟩,⟨false,60815⟩⟩, ⟨⟨true,6918⟩,⟨true,6167⟩⟩,
        ⟨⟨false,455⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6280307664951⟩,⟨false,6281865456299⟩⟩, [
        ⟨⟨false,6256717313625⟩,⟨false,6258290861951⟩⟩,
        ⟨⟨true,485770797140⟩,⟨true,485307266186⟩⟩,
        ⟨⟨false,47013737490⟩,⟨false,47080547570⟩⟩, ⟨⟨true,4543015523⟩,⟨true,4534143686⟩⟩,
        ⟨⟨false,469804583⟩,⟨false,470941775⟩⟩, ⟨⟨true,48368125⟩,⟨true,48224594⟩⟩,
        ⟨⟨false,5169735⟩,⟨false,5188175⟩⟩, ⟨⟨true,550363⟩,⟨true,547454⟩⟩,
        ⟨⟨false,59645⟩,⟨false,60661⟩⟩, ⟨⟨true,6882⟩,⟨true,6081⟩⟩,
        ⟨⟨false,433⟩,⟨false,1210⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6280307664951⟩,⟨false,6281865456299⟩⟩,
        ⟨⟨true,488046068659⟩,⟨true,487582669512⟩⟩,
        ⟨⟨false,47249513027⟩,⟨false,47316442174⟩⟩, ⟨⟨true,4567245296⟩,⟨true,4558347733⟩⟩,
        ⟨⟨false,472399509⟩,⟨false,473540824⟩⟩, ⟨⟨true,48643685⟩,⟨true,48499557⟩⟩,
        ⟨⟨false,5199832⟩,⟨false,5218352⟩⟩, ⟨⟨true,553622⟩,⟨true,550705⟩⟩,
        ⟨⟨false,60007⟩,⟨false,61024⟩⟩, ⟨⟨true,6921⟩,⟨true,6122⟩⟩,
        ⟨⟨false,439⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5538685175370⟩,⟨false,5545367562034⟩⟩, [
        ⟨⟨false,5504016964072⟩,⟨false,5510705233564⟩⟩,
        ⟨⟨true,617145189788⟩,⟨true,615919018019⟩⟩,
        ⟨⟨false,69016321928⟩,⟨false,69207981249⟩⟩, ⟨⟨true,7771553997⟩,⟨true,7743877891⟩⟩,
        ⟨⟨false,870035484⟩,⟨false,873847710⟩⟩, ⟨⟨true,98385805⟩,⟨true,97876776⟩⟩,
        ⟨⟨false,11024981⟩,⟨false,11091499⟩⟩, ⟨⟨true,1252001⟩,⟨true,1243419⟩⟩,
        ⟨⟨false,140396⟩,⟨false,141514⟩⟩, ⟨⟨true,16031⟩,⟨true,15855⟩⟩,
        ⟨⟨false,1770⟩,⟨false,1837⟩⟩, ⟨⟨true,232⟩,⟨true,177⟩⟩], [
        ⟨⟨false,5538685175370⟩,⟨false,5545367562034⟩⟩,
        ⟨⟨true,621037551452⟩,⟨true,619808946403⟩⟩,
        ⟨⟨false,69453364342⟩,⟨false,69645649191⟩⟩, ⟨⟨true,7820831071⟩,⟨true,7793044457⟩⟩,
        ⟨⟨false,875573728⟩,⟨false,879402987⟩⟩, ⟨⟨true,99012875⟩,⟨true,98501403⟩⟩,
        ⟨⟨false,11095516⟩,⟨false,11162371⟩⟩, ⟨⟨true,1260019⟩,⟨true,1251397⟩⟩,
        ⟨⟨false,141297⟩,⟨false,142424⟩⟩, ⟨⟨true,16134⟩,⟨true,15959⟩⟩,
        ⟨⟨false,1782⟩,⟨false,1853⟩⟩, ⟨⟨true,235⟩,⟨true,178⟩⟩, ⟨⟨true,3⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9026366022219⟩,⟨false,9036738503439⟩⟩, [
        ⟨⟨false,8975098437632⟩,⟨false,8985483911675⟩⟩,
        ⟨⟨true,956274220589⟩,⟨true,954401039506⟩⟩,
        ⟨⟨false,102082545922⟩,⟨false,102365851262⟩⟩,
        ⟨⟨true,11019303497⟩,⟨true,10979830462⟩⟩, ⟨⟨false,1187267571⟩,⟨false,1192518033⟩⟩,
        ⟨⟨true,129707963⟩,⟨true,129029557⟩⟩, ⟨⟨false,14089381⟩,⟨false,14175402⟩⟩,
        ⟨⟨true,1556154⟩,⟨true,1545338⟩⟩, ⟨⟨false,170174⟩,⟨false,171575⟩⟩,
        ⟨⟨true,19028⟩,⟨true,18777⟩⟩, ⟨⟨false,2036⟩,⟨false,2159⟩⟩, ⟨⟨true,288⟩,⟨true,179⟩⟩], [
        ⟨⟨false,9026366022219⟩,⟨false,9036738503439⟩⟩,
        ⟨⟨true,961791777208⟩,⟨true,959915441320⟩⟩,
        ⟨⟨false,102678842577⟩,⟨false,102962985295⟩⟩,
        ⟨⟨true,11084254640⟩,⟨true,11044636224⟩⟩, ⟨⟨false,1194344215⟩,⟨false,1199616549⟩⟩,
        ⟨⟨true,130487233⟩,⟨true,129805764⟩⟩, ⟨⟨false,14174880⟩,⟨false,14261309⟩⟩,
        ⟨⟨true,1565659⟩,⟨true,1554794⟩⟩, ⟨⟨false,171225⟩,⟨false,172631⟩⟩,
        ⟨⟨true,19146⟩,⟨true,18894⟩⟩, ⟨⟨false,2049⟩,⟨false,2176⟩⟩, ⟨⟨true,291⟩,⟨true,180⟩⟩,
        ⟨⟨true,19⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11203126188962⟩,⟨false,11215478768526⟩⟩, [
        ⟨⟨false,11144334156885⟩,⟨false,11156705208727⟩⟩,
        ⟨⟨true,1136744372829⟩,⟨true,1134536251249⟩⟩,
        ⟨⟨false,117078547704⟩,⟨false,117404169697⟩⟩,
        ⟨⟨true,12275531807⟩,⟨true,12231299409⟩⟩, ⟨⟨false,1291959287⟩,⟨false,1297712619⟩⟩,
        ⟨⟨true,138537786⟩,⟨true,137808235⟩⟩, ⟨⟨false,14827182⟩,⟨false,14918293⟩⟩,
        ⟨⟨true,1618814⟩,⟨true,1607470⟩⟩, ⟨⟨false,175398⟩,⟨false,176890⟩⟩,
        ⟨⟨true,19502⟩,⟨true,19196⟩⟩, ⟨⟨false,2048⟩,⟨false,2221⟩⟩, ⟨⟨true,320⟩,⟨true,163⟩⟩], [
        ⟨⟨false,11203126188962⟩,⟨false,11215478768526⟩⟩,
        ⟨⟨true,1142890033825⟩,⟨true,1140678599055⟩⟩,
        ⟨⟨false,117727375610⟩,⟨false,118053900696⟩⟩,
        ⟨⟨true,12344897865⟩,⟨true,12300510094⟩⟩, ⟨⟨false,1299406150⟩,⟨false,1305182579⟩⟩,
        ⟨⟨true,139348375⟩,⟨true,138615625⟩⟩, ⟨⟨false,14915312⟩,⟨false,15006848⟩⟩,
        ⟨⟨true,1628543⟩,⟨true,1617149⟩⟩, ⟨⟨false,176470⟩,⟨false,177965⟩⟩,
        ⟨⟨true,19622⟩,⟨true,19315⟩⟩, ⟨⟨false,2061⟩,⟨false,2238⟩⟩, ⟨⟨true,323⟩,⟨true,164⟩⟩,
        ⟨⟨true,35⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12549693956003⟩,⟨false,12563071738010⟩⟩, [
        ⟨⟨false,12487729892850⟩,⟨false,12501129638845⟩⟩,
        ⟨⟨true,1228912970554⟩,⟨true,1226534226421⟩⟩,
        ⟨⟨false,123402156732⟩,⟨false,123746557606⟩⟩,
        ⟨⟨true,12713569260⟩,⟨true,12667543396⟩⟩, ⟨⟨false,1322160956⟩,⟨false,1328073763⟩⟩,
        ⟨⟨true,140649478⟩,⟨true,139906311⟩⟩, ⟨⟨false,14973402⟩,⟨false,15065671⟩⟩,
        ⟨⟨true,1629150⟩,⟨true,1617678⟩⟩, ⟨⟨false,176091⟩,⟨false,177638⟩⟩,
        ⟨⟨true,19577⟩,⟨true,19222⟩⟩, ⟨⟨false,2032⟩,⟨false,2253⟩⟩, ⟨⟨true,352⟩,⟨true,147⟩⟩], [
        ⟨⟨false,12549693956003⟩,⟨false,12563071738010⟩⟩,
        ⟨⟨true,1235277469450⟩,⟨true,1232895402937⟩⟩,
        ⟨⟨false,124066134498⟩,⟨false,124411456798⟩⟩,
        ⟨⟨true,12783990306⟩,⟨true,12737806539⟩⟩, ⟨⟨false,1329681173⟩,⟨false,1335617351⟩⟩,
        ⟨⟨true,141465219⟩,⟨true,140718834⟩⟩, ⟨⟨false,15061893⟩,⟨false,15154589⟩⟩,
        ⟨⟨true,1638905⟩,⟨true,1627380⟩⟩, ⟨⟨false,177163⟩,⟨false,178715⟩⟩,
        ⟨⟨true,19697⟩,⟨true,19341⟩⟩, ⟨⟨false,2045⟩,⟨false,2270⟩⟩, ⟨⟨true,355⟩,⟨true,148⟩⟩,
        ⟨⟨true,51⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13375331881580⟩,⟨false,13389215870056⟩⟩, [
        ⟨⟨false,13312161908830⟩,⟨false,13326069780508⟩⟩,
        ⟨⟨true,1273384134893⟩,⟨true,1270919717733⟩⟩,
        ⟨⟨false,125806310192⟩,⟨false,126158605870⟩⟩,
        ⟨⟨true,12845171082⟩,⟨true,12798532477⟩⟩, ⟨⟨false,1329338267⟩,⟨false,1335294977⟩⟩,
        ⟨⟨true,141047893⟩,⟨true,140301695⟩⟩, ⟨⟨false,14995280⟩,⟨false,15087780⟩⟩,
        ⟨⟨true,1630405⟩,⟨true,1618871⟩⟩, ⟨⟨false,176135⟩,⟨false,177732⟩⟩,
        ⟨⟨true,19609⟩,⟨true,19206⟩⟩, ⟨⟨false,2016⟩,⟨false,2285⟩⟩, ⟨⟨true,384⟩,⟨true,131⟩⟩], [
        ⟨⟨false,13375331881580⟩,⟨false,13389215870056⟩⟩,
        ⟨⟨true,1279814324748⟩,⟨true,1277346597735⟩⟩,
        ⟨⟨false,126473888082⟩,⟨false,126827109678⟩⟩,
        ⟨⟨true,12915791004⟩,⟨true,12868993947⟩⟩, ⟨⟨false,1336869466⟩,⟨false,1342849592⟩⟩,
        ⟨⟨true,141864252⟩,⟨true,141114828⟩⟩, ⟨⟨false,15083807⟩,⟨false,15176732⟩⟩,
        ⟨⟨true,1640162⟩,⟨true,1628577⟩⟩, ⟨⟨false,177207⟩,⟨false,178809⟩⟩,
        ⟨⟨true,19729⟩,⟨true,19325⟩⟩, ⟨⟨false,2029⟩,⟨false,2302⟩⟩, ⟨⟨true,387⟩,⟨true,132⟩⟩,
        ⟨⟨true,67⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13877090497739⟩,⟨false,13891207777848⟩⟩, [
        ⟨⟨false,13813531248951⟩,⟨false,13827673316848⟩⟩,
        ⟨⟨true,1293034958865⟩,⟨true,1290527858484⟩⟩,
        ⟨⟨false,126582109998⟩,⟨false,126937472276⟩⟩,
        ⟨⟨true,12876384472⟩,⟨true,12829565975⟩⟩, ⟨⟨false,1330592472⟩,⟨false,1336558878⟩⟩,
        ⟨⟨true,141099579⟩,⟨true,140352853⟩⟩, ⟨⟨false,14997365⟩,⟨false,15089934⟩⟩,
        ⟨⟨true,1630517⟩,⟨true,1618934⟩⟩, ⟨⟨false,176119⟩,⟨false,177764⟩⟩,
        ⟨⟨true,19641⟩,⟨true,19190⟩⟩, ⟨⟨false,2000⟩,⟨false,2317⟩⟩, ⟨⟨true,416⟩,⟨true,115⟩⟩], [
        ⟨⟨false,13877090497739⟩,⟨false,13891207777848⟩⟩,
        ⟨⟨true,1299480713295⟩,⟨true,1296970310118⟩⟩,
        ⟨⟨false,127250317212⟩,⟨false,127606606339⟩⟩,
        ⟨⟨true,12947030160⟩,⟨true,12900053122⟩⟩, ⟨⟨false,1338124730⟩,⟨false,1344114556⟩⟩,
        ⟨⟨true,141915982⟩,⟨true,141166030⟩⟩, ⟨⟨false,15085895⟩,⟨false,15178887⟩⟩,
        ⟨⟨true,1640274⟩,⟨true,1628641⟩⟩, ⟨⟨false,177191⟩,⟨false,178841⟩⟩,
        ⟨⟨true,19761⟩,⟨true,19309⟩⟩, ⟨⟨false,2013⟩,⟨false,2334⟩⟩, ⟨⟨true,419⟩,⟨true,116⟩⟩,
        ⟨⟨true,83⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14179324851933⟩,⟨false,14193537897988⟩⟩, [
        ⟨⟨false,14115673255172⟩,⟨false,14129911428696⟩⟩,
        ⟨⟨true,1300397327789⟩,⟨true,1297868870325⟩⟩,
        ⟨⟨false,126765918764⟩,⟨false,127122313694⟩⟩,
        ⟨⟨true,12881150817⟩,⟨true,12834292366⟩⟩, ⟨⟨false,1330716809⟩,⟨false,1336684667⟩⟩,
        ⟨⟨true,141102985⟩,⟨true,140356170⟩⟩, ⟨⟨false,14997431⟩,⟨false,15090049⟩⟩,
        ⟨⟨true,1630549⟩,⟨true,1618918⟩⟩, ⟨⟨false,176103⟩,⟨false,177796⟩⟩,
        ⟨⟨true,19673⟩,⟨true,19174⟩⟩, ⟨⟨false,1984⟩,⟨false,2349⟩⟩, ⟨⟨true,448⟩,⟨true,99⟩⟩], [
        ⟨⟨false,14179324851933⟩,⟨false,14193537897988⟩⟩,
        ⟨⟨true,1306845454966⟩,⟨true,1304313696393⟩⟩,
        ⟨⟨false,127434188448⟩,⟨false,127791510374⟩⟩,
        ⟨⟨true,12951798192⟩,⟨true,12904781188⟩⟩, ⟨⟨false,1338249112⟩,⟨false,1344240392⟩⟩,
        ⟨⟨true,141919388⟩,⟨true,141169348⟩⟩, ⟨⟨false,15085961⟩,⟨false,15179003⟩⟩,
        ⟨⟨true,1640306⟩,⟨true,1628625⟩⟩, ⟨⟨false,177175⟩,⟨false,178873⟩⟩,
        ⟨⟨true,19793⟩,⟨true,19293⟩⟩, ⟨⟨false,1997⟩,⟨false,2366⟩⟩, ⟨⟨true,451⟩,⟨true,100⟩⟩,
        ⟨⟨true,99⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14359766423022⟩,⟨false,14374009935830⟩⟩, [
        ⟨⟨false,14296105116700⟩,⟨false,14310373826640⟩⟩,
        ⟨⟨true,1302104365158⟩,⟨true,1299564972870⟩⟩,
        ⟨⟨false,126785150720⟩,⟨false,127141779116⟩⟩,
        ⟨⟨true,12881395163⟩,⟨true,12834532351⟩⟩, ⟨⟨false,1330719956⟩,⟨false,1336687928⟩⟩,
        ⟨⟨true,141103058⟩,⟨true,140356192⟩⟩, ⟨⟨false,14997415⟩,⟨false,15090081⟩⟩,
        ⟨⟨true,1630581⟩,⟨true,1618902⟩⟩, ⟨⟨false,176087⟩,⟨false,177828⟩⟩,
        ⟨⟨true,19705⟩,⟨true,19158⟩⟩, ⟨⟨false,1968⟩,⟨false,2381⟩⟩, ⟨⟨true,480⟩,⟨true,83⟩⟩], [
        ⟨⟨false,14359766423022⟩,⟨false,14374009935830⟩⟩,
        ⟨⟨true,1308552613419⟩,⟨true,1306009920024⟩⟩,
        ⟨⟨false,127453422001⟩,⟨false,127810977402⟩⟩,
        ⟨⟨true,12952042560⟩,⟨true,12905021194⟩⟩, ⟨⟨false,1338252259⟩,⟨false,1344243653⟩⟩,
        ⟨⟨true,141919461⟩,⟨true,141169370⟩⟩, ⟨⟨false,15085945⟩,⟨false,15179035⟩⟩,
        ⟨⟨true,1640338⟩,⟨true,1628609⟩⟩, ⟨⟨false,177159⟩,⟨false,178905⟩⟩,
        ⟨⟨true,19825⟩,⟨true,19277⟩⟩, ⟨⟨false,1981⟩,⟨false,2398⟩⟩, ⟨⟨true,483⟩,⟨true,84⟩⟩,
        ⟨⟨true,115⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14466534903707⟩,⟨false,14480795444264⟩⟩, [
        ⟨⟨false,14402870949984⟩,⟨false,14417156715813⟩⟩,
        ⟨⟨true,1301514707161⟩,⟨true,1298969049279⟩⟩,
        ⟨⟨false,126790378572⟩,⟨false,127147084356⟩⟩,
        ⟨⟨true,12881342973⟩,⟨true,12834479027⟩⟩, ⟨⟨false,1330720497⟩,⟨false,1336688529⟩⟩,
        ⟨⟨true,141103071⟩,⟨true,140356157⟩⟩, ⟨⟨false,14997399⟩,⟨false,15090113⟩⟩,
        ⟨⟨true,1630598⟩,⟨true,1618871⟩⟩, ⟨⟨false,176071⟩,⟨false,177860⟩⟩,
        ⟨⟨true,19722⟩,⟨true,19127⟩⟩, ⟨⟨false,1952⟩,⟨false,2413⟩⟩, ⟨⟨true,497⟩,⟨true,52⟩⟩], [
        ⟨⟨false,14466534903707⟩,⟨false,14480795444264⟩⟩,
        ⟨⟨true,1307962928924⟩,⟨true,1305413970176⟩⟩,
        ⟨⟨false,127458650138⟩,⟨false,127816282925⟩⟩,
        ⟨⟨true,12951990368⟩,⟨true,12904967868⟩⟩, ⟨⟨false,1338252800⟩,⟨false,1344244254⟩⟩,
        ⟨⟨true,141919474⟩,⟨true,141169335⟩⟩, ⟨⟨false,15085929⟩,⟨false,15179067⟩⟩,
        ⟨⟨true,1640355⟩,⟨true,1628578⟩⟩, ⟨⟨false,177143⟩,⟨false,178937⟩⟩,
        ⟨⟨true,19842⟩,⟨true,19246⟩⟩, ⟨⟨false,1965⟩,⟨false,2430⟩⟩, ⟨⟨true,500⟩,⟨true,53⟩⟩,
        ⟨⟨true,131⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14529146801695⟩,⟨false,14543427252912⟩⟩, [
        ⟨⟨false,14465468919836⟩,⟨false,14479774668644⟩⟩,
        ⟨⟨true,1300226034727⟩,⟨true,1297676258940⟩⟩,
        ⟨⟨false,126818079690⟩,⟨false,127174943970⟩⟩,
        ⟨⟨true,12880723659⟩,⟨true,12833854455⟩⟩, ⟨⟨false,1330734813⟩,⟨false,1336703041⟩⟩,
        ⟨⟨true,141102754⟩,⟨true,140355786⟩⟩, ⟨⟨false,14997386⟩,⟨false,15090148⟩⟩,
        ⟨⟨true,1630614⟩,⟨true,1618839⟩⟩, ⟨⟨false,176055⟩,⟨false,177892⟩⟩,
        ⟨⟨true,19738⟩,⟨true,19095⟩⟩, ⟨⟨false,1936⟩,⟨false,2445⟩⟩, ⟨⟨true,513⟩,⟨true,20⟩⟩], [
        ⟨⟨false,14529146801695⟩,⟨false,14543427252912⟩⟩,
        ⟨⟨true,1306673945056⟩,⟨true,1304120869247⟩⟩,
        ⟨⟨false,127486358462⟩,⟨false,127844149750⟩⟩,
        ⟨⟨true,12951370882⟩,⟨true,12904343122⟩⟩, ⟨⟨false,1338267120⟩,⟨false,1344258771⟩⟩,
        ⟨⟨true,141919155⟩,⟨true,141168964⟩⟩, ⟨⟨false,15085916⟩,⟨false,15179102⟩⟩,
        ⟨⟨true,1640371⟩,⟨true,1628546⟩⟩, ⟨⟨false,177127⟩,⟨false,178969⟩⟩,
        ⟨⟨true,19858⟩,⟨true,19214⟩⟩, ⟨⟨false,1949⟩,⟨false,2462⟩⟩, ⟨⟨true,516⟩,⟨true,21⟩⟩,
        ⟨⟨true,147⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14565539434580⟩,⟨false,14579837394270⟩⟩, [
        ⟨⟨false,14501837901685⟩,⟨false,14516161232026⟩⟩,
        ⟨⟨true,1298926485880⟩,⟨true,1296373886136⟩⟩,
        ⟨⟨false,126865200637⟩,⟨false,127222248660⟩⟩,
        ⟨⟨true,12878990273⟩,⟨true,12832111489⟩⟩, ⟨⟨false,1330799446⟩,⟨false,1336768179⟩⟩,
        ⟨⟨true,141100336⟩,⟨true,140353299⟩⟩, ⟨⟨false,14997454⟩,⟨false,15090264⟩⟩,
        ⟨⟨true,1630630⟩,⟨true,1618807⟩⟩, ⟨⟨false,176039⟩,⟨false,177924⟩⟩,
        ⟨⟨true,19754⟩,⟨true,19063⟩⟩, ⟨⟨false,1920⟩,⟨false,2477⟩⟩, ⟨⟨true,529⟩,⟨false,12⟩⟩], [
        ⟨⟨false,14565539434580⟩,⟨false,14579837394270⟩⟩,
        ⟨⟨true,1305373526261⟩,⟨true,1302817627611⟩⟩,
        ⟨⟨false,127533511858⟩,⟨false,127891486898⟩⟩,
        ⟨⟨true,12949636271⟩,⟨true,12902598929⟩⟩, ⟨⟨false,1338331798⟩,⟨false,1344323954⟩⟩,
        ⟨⟨true,141916733⟩,⟨true,141166473⟩⟩, ⟨⟨false,15085984⟩,⟨false,15179218⟩⟩,
        ⟨⟨true,1640387⟩,⟨true,1628514⟩⟩, ⟨⟨false,177111⟩,⟨false,179001⟩⟩,
        ⟨⟨true,19874⟩,⟨true,19182⟩⟩, ⟨⟨false,1933⟩,⟨false,2494⟩⟩, ⟨⟨true,532⟩,⟨false,11⟩⟩,
        ⟨⟨true,163⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14586505304348⟩,⟨false,14600816866270⟩⟩, [
        ⟨⟨false,14522776295830⟩,⟨false,14537113284847⟩⟩,
        ⟨⟨true,1297859469499⟩,⟨true,1295304889403⟩⟩,
        ⟨⟨false,126919971277⟩,⟨false,127277193710⟩⟩,
        ⟨⟨true,12876158259⟩,⟨true,12829266842⟩⟩, ⟨⟨false,1330946920⟩,⟨false,1336916528⟩⟩,
        ⟨⟨true,141092623⟩,⟨true,140345486⟩⟩, ⟨⟨false,14997839⟩,⟨false,15090699⟩⟩,
        ⟨⟨true,1630633⟩,⟨true,1618761⟩⟩, ⟨⟨false,176023⟩,⟨false,177956⟩⟩,
        ⟨⟨true,19770⟩,⟨true,19031⟩⟩, ⟨⟨false,1904⟩,⟨false,2509⟩⟩, ⟨⟨true,545⟩,⟨false,44⟩⟩], [
        ⟨⟨false,14586505304348⟩,⟨false,14600816866270⟩⟩,
        ⟨⟨true,1304305089257⟩,⟨true,1301747211233⟩⟩,
        ⟨⟨false,127588356483⟩,⟨false,127946505976⟩⟩,
        ⟨⟨true,12946800371⟩,⟨true,12899750397⟩⟩, ⟨⟨false,1338479475⟩,⟨false,1344472511⟩⟩,
        ⟨⟨true,141909011⟩,⟨true,141158649⟩⟩, ⟨⟨false,15086369⟩,⟨false,15179654⟩⟩,
        ⟨⟨true,1640390⟩,⟨true,1628468⟩⟩, ⟨⟨false,177095⟩,⟨false,179033⟩⟩,
        ⟨⟨true,19890⟩,⟨true,19150⟩⟩, ⟨⟨false,1917⟩,⟨false,2526⟩⟩, ⟨⟨true,548⟩,⟨false,43⟩⟩,
        ⟨⟨true,179⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14598476984061⟩,⟨false,14612798375279⟩⟩, [
        ⟨⟨false,14534721548285⟩,⟨false,14549068403445⟩⟩,
        ⟨⟨true,1297067891349⟩,⟨true,1294511891758⟩⟩,
        ⟨⟨false,126972654373⟩,⟨false,127330027425⟩⟩,
        ⟨⟨true,12872636591⟩,⟨true,12825731343⟩⟩, ⟨⟨false,1331183346⟩,⟨false,1337154157⟩⟩,
        ⟨⟨true,141076703⟩,⟨true,140329425⟩⟩, ⟨⟨false,14998895⟩,⟨false,15091809⟩⟩,
        ⟨⟨true,1630584⟩,⟨true,1618663⟩⟩, ⟨⟨false,176007⟩,⟨false,177988⟩⟩,
        ⟨⟨true,19786⟩,⟨true,18999⟩⟩, ⟨⟨false,1888⟩,⟨false,2541⟩⟩, ⟨⟨true,561⟩,⟨false,76⟩⟩], [
        ⟨⟨false,14598476984061⟩,⟨false,14612798375279⟩⟩,
        ⟨⟨true,1303511744499⟩,⟨true,1300952447619⟩⟩,
        ⟨⟨false,127641158180⟩,⟨false,127999458387⟩⟩,
        ⟨⟨true,12943270704⟩,⟨true,12896206884⟩⟩, ⟨⟨false,1338716444⟩,⟨false,1344710683⟩⟩,
        ⟨⟨true,141893055⟩,⟨true,141142552⟩⟩, ⟨⟨false,15087427⟩,⟨false,15180768⟩⟩,
        ⟨⟨true,1640340⟩,⟨true,1628370⟩⟩, ⟨⟨false,177079⟩,⟨false,179065⟩⟩,
        ⟨⟨true,19906⟩,⟨true,19118⟩⟩, ⟨⟨false,1901⟩,⟨false,2558⟩⟩, ⟨⟨true,564⟩,⟨false,75⟩⟩,
        ⟨⟨true,195⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14605252464441⟩,⟨false,14619580616900⟩⟩, [
        ⟨⟨false,14541474372466⟩,⟨false,14555828009378⟩⟩,
        ⟨⟨true,1296516495655⟩,⟨true,1293959483591⟩⟩,
        ⟨⟨false,127017808357⟩,⟨false,127375304041⟩⟩,
        ⟨⟨true,12868928202⟩,⟨true,12822009429⟩⟩, ⟨⟨false,1331488789⟩,⟨false,1337461014⟩⟩,
        ⟨⟨true,141051492⟩,⟨true,140304032⟩⟩, ⟨⟨false,15000962⟩,⟨false,15093935⟩⟩,
        ⟨⟨true,1630435⟩,⟨true,1618463⟩⟩, ⟨⟨false,175997⟩,⟨false,178026⟩⟩,
        ⟨⟨true,19802⟩,⟨true,18967⟩⟩, ⟨⟨false,1872⟩,⟨false,2573⟩⟩, ⟨⟨true,577⟩,⟨false,108⟩⟩], [
        ⟨⟨false,14605252464441⟩,⟨false,14619580616900⟩⟩,
        ⟨⟨true,1302958488038⟩,⟨true,1300398178740⟩⟩,
        ⟨⟨false,127686465429⟩,⟨false,128044888409⟩⟩,
        ⟨⟨true,12939549654⟩,⟨true,12892472284⟩⟩, ⟨⟨false,1339022933⟩,⟨false,1345018593⟩⟩,
        ⟨⟨true,141867757⟩,⟨true,141117069⟩⟩, ⟨⟨false,15089500⟩,⟨false,15182903⟩⟩,
        ⟨⟨true,1640188⟩,⟨true,1628170⟩⟩, ⟨⟨false,177069⟩,⟨false,179103⟩⟩,
        ⟨⟨true,19922⟩,⟨true,19086⟩⟩, ⟨⟨false,1885⟩,⟨false,2590⟩⟩, ⟨⟨true,580⟩,⟨false,107⟩⟩,
        ⟨⟨true,211⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14609053202062⟩,⟨false,14623385836893⟩⟩, [
        ⟨⟨false,14545257161483⟩,⟨false,14559615289978⟩⟩,
        ⟨⟨true,1296149110732⟩,⟨true,1293591389897⟩⟩,
        ⟨⟨false,127053562808⟩,⟨false,127411154632⟩⟩,
        ⟨⟨true,12865441376⟩,⟨true,12818510341⟩⟩, ⟨⟨false,1331829527⟩,⟨false,1337803255⟩⟩,
        ⟨⟨true,141018146⟩,⟨true,140270468⟩⟩, ⟨⟨false,15004213⟩,⟨false,15097253⟩⟩,
        ⟨⟨true,1630136⟩,⟨true,1618115⟩⟩, ⟨⟨false,176005⟩,⟨false,178082⟩⟩,
        ⟨⟨true,19818⟩,⟨true,18935⟩⟩, ⟨⟨false,1856⟩,⟨false,2605⟩⟩, ⟨⟨true,593⟩,⟨false,140⟩⟩], [
        ⟨⟨false,14609053202062⟩,⟨false,14623385836893⟩⟩,
        ⟨⟨true,1302589352680⟩,⟨true,1300028334154⟩⟩,
        ⟨⟨false,127722390945⟩,⟨false,128080910246⟩⟩,
        ⟨⟨true,12936046078⟩,⟨true,12888956411⟩⟩, ⟨⟨false,1339365318⟩,⟨false,1345362484⟩⟩,
        ⟨⟨true,141834246⟩,⟨true,141083342⟩⟩, ⟨⟨false,15092766⟩,⟨false,15186237⟩⟩,
        ⟨⟨true,1639888⟩,⟨true,1627821⟩⟩, ⟨⟨false,177077⟩,⟨false,179159⟩⟩,
        ⟨⟨true,19938⟩,⟨true,19054⟩⟩, ⟨⟨false,1869⟩,⟨false,2622⟩⟩, ⟨⟨true,596⟩,⟨false,139⟩⟩,
        ⟨⟨true,227⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14611166391742⟩,⟨false,14625501911885⟩⟩, [
        ⟨⟨false,14547356941542⟩,⟨false,14561717957688⟩⟩,
        ⟨⟨true,1295912540080⟩,⟨true,1293354333649⟩⟩,
        ⟨⟨false,127080257382⟩,⟨false,127437922443⟩⟩,
        ⟨⟨true,12862424508⟩,⟨true,12815482983⟩⟩, ⟨⟨false,1332170995⟩,⟨false,1338146195⟩⟩,
        ⟨⟨true,140979456⟩,⟨true,140231539⟩⟩, ⟨⟨false,15008585⟩,⟨false,15101697⟩⟩,
        ⟨⟨true,1629660⟩,⟨true,1617588⟩⟩, ⟨⟨false,176038⟩,⟨false,178163⟩⟩,
        ⟨⟨true,19834⟩,⟨true,18903⟩⟩, ⟨⟨false,1840⟩,⟨false,2637⟩⟩, ⟨⟨true,609⟩,⟨false,172⟩⟩], [
        ⟨⟨false,14611166391742⟩,⟨false,14625501911885⟩⟩,
        ⟨⟨true,1302351266513⟩,⟨true,1299789761594⟩⟩,
        ⟨⟨false,127749257063⟩,⟨false,128107849815⟩⟩,
        ⟨⟨true,12933009762⟩,⟨true,12885909568⟩⟩, ⟨⟨false,1339708993⟩,⟨false,1345707639⟩⟩,
        ⟨⟨true,141795304⟩,⟨true,141044161⟩⟩, ⟨⟨false,15097167⟩,⟨false,15190710⟩⟩,
        ⟨⟨true,1639409⟩,⟨true,1627290⟩⟩, ⟨⟨false,177110⟩,⟨false,179240⟩⟩,
        ⟨⟨true,19954⟩,⟨true,19022⟩⟩, ⟨⟨false,1853⟩,⟨false,2654⟩⟩, ⟨⟨true,612⟩,⟨false,171⟩⟩,
        ⟨⟨true,243⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,441768064732⟩,⟨true,431950996626⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,441768064732⟩,⟨true,431950996626⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z33B1
