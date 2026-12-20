import Discharge.CalEarly.P3Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z27B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z27D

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

private def midA : Iv := ⟨⟨false,22446558776231⟩,⟨false,22448597459883⟩⟩
private def halfA : Iv := ⟨⟨false,4007715193440⟩,⟨false,4007778482645⟩⟩
private def midB : Iv := ⟨⟨false,30613164599044⟩,⟨false,30614215585472⟩⟩
private def halfB : Iv := ⟨⟨false,4157839642944⟩,⟨false,4158890629372⟩⟩
private def midDiff : Iv := ⟨⟨true,8166605822815⟩,⟨true,8165618125586⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134557566283⟩,⟨true,4134505265395⟩⟩,
    ⟨⟨false,131940480767⟩,⟨false,131941406727⟩⟩, ⟨⟨false,1169128794⟩,⟨false,1169219669⟩⟩,
    ⟨⟨true,13626568⟩,⟨true,13626438⟩⟩, ⟨⟨true,1037710⟩,⟨true,1037618⟩⟩,
    ⟨⟨false,10979⟩,⟨false,10983⟩⟩, ⟨⟨false,1339⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134503041104⟩,⟨false,4134559826498⟩⟩,
    ⟨⟨false,132286334706⟩,⟨false,132322349208⟩⟩, ⟨⟨false,1464522787⟩,⟨false,1465193672⟩⟩,
    ⟨⟨true,12591466⟩,⟨true,12578781⟩⟩, ⟨⟨true,1323545⟩,⟨true,1322270⟩⟩,
    ⟨⟨false,5780⟩,⟨false,5804⟩⟩, ⟨⟨false,2047⟩,⟨false,2055⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1778861068781⟩,⟨false,1779443609067⟩⟩, [
        ⟨⟨false,1767703379904⟩,⟨false,1768291177273⟩⟩,
        ⟨⟨true,198233462056⟩,⟨true,198076698113⟩⟩,
        ⟨⟨false,22225644306⟩,⟨false,22253660568⟩⟩, ⟨⟨true,2501626036⟩,⟨true,2497280898⟩⟩,
        ⟨⟨false,280974336⟩,⟨false,281600858⟩⟩, ⟨⟨true,31741669⟩,⟨true,31655214⟩⟩,
        ⟨⟨false,3571036⟩,⟨false,3582642⟩⟩, ⟨⟨true,404911⟩,⟨true,403361⟩⟩,
        ⟨⟨false,45605⟩,⟨false,45834⟩⟩, ⟨⟨true,5214⟩,⟨true,5145⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1778861068781⟩,⟨false,1779443609067⟩⟩,
        ⟨⟨true,199487164499⟩,⟨true,199330389816⟩⟩,
        ⟨⟨false,22366700939⟩,⟨false,22394787509⟩⟩, ⟨⟨true,2517533805⟩,⟨true,2513172798⟩⟩,
        ⟨⟨false,282767123⟩,⟨false,283396361⟩⟩, ⟨⟨true,31944588⟩,⟨true,31857725⟩⟩,
        ⟨⟨false,3593942⟩,⟨false,3605603⟩⟩, ⟨⟨true,407515⟩,⟨true,405954⟩⟩,
        ⟨⟨false,45901⟩,⟨false,46130⟩⟩, ⟨⟨true,5249⟩,⟨true,5176⟩⟩,
        ⟨⟨false,566⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3078715331715⟩,⟨false,3079674234962⟩⟩, [
        ⟨⟨false,3061371505366⟩,⟨false,3062339510077⟩⟩,
        ⟨⟨true,324520304869⟩,⟨true,324259993012⟩⟩,
        ⟨⟨false,34556008444⟩,⟨false,34600802221⟩⟩, ⟨⟨true,3711018618⟩,⟨true,3704362883⟩⟩,
        ⟨⟨false,399353319⟩,⟨false,400273602⟩⟩, ⟨⟨true,43407258⟩,⟨true,43285158⟩⟩,
        ⟨⟨false,4715571⟩,⟨false,4731393⟩⟩, ⟨⟨true,518239⟩,⟨true,516175⟩⟩,
        ⟨⟨false,56726⟩,⟨false,57049⟩⟩, ⟨⟨true,6345⟩,⟨true,6222⟩⟩,
        ⟨⟨false,646⟩,⟨false,750⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3078715331715⟩,⟨false,3079674234962⟩⟩,
        ⟨⟨true,326379563738⟩,⟨true,326119281781⟩⟩,
        ⟨⟨false,34756456673⟩,⟨false,34801350482⟩⟩, ⟨⟨true,3732767580⟩,⟨true,3726089665⟩⟩,
        ⟨⟨false,401720342⟩,⟨false,402644309⟩⟩, ⟨⟨true,43666917⟩,⟨true,43544280⟩⟩,
        ⟨⟨false,4744066⟩,⟨false,4759960⟩⟩, ⟨⟨true,521400⟩,⟨true,519322⟩⟩,
        ⟨⟨false,57077⟩,⟨false,57403⟩⟩, ⟨⟨true,6386⟩,⟨true,6258⟩⟩,
        ⟨⟨false,651⟩,⟨false,756⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4020699122563⟩,⟨false,4021895078187⟩⟩, [
        ⟨⟨false,4000107588925⟩,⟨false,4001315279928⟩⟩,
        ⟨⟨true,402461933717⟩,⟨true,402133538492⟩⟩,
        ⟨⟨false,41032582522⟩,⟨false,41087164685⟩⟩, ⟨⟨true,4252189823⟩,⟨true,4244364034⟩⟩,
        ⟨⟨false,444488988⟩,⟨false,445537513⟩⟩, ⟨⟨true,47202455⟩,⟨true,47066959⟩⟩,
        ⟨⟨false,5033178⟩,⟨false,5050382⟩⟩, ⟨⟨true,545124⟩,⟨true,542898⟩⟩,
        ⟨⟨false,58959⟩,⟨false,59342⟩⟩, ⟨⟨true,6560⟩,⟨true,6387⟩⟩,
        ⟨⟨false,638⟩,⟨false,791⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4020699122563⟩,⟨false,4021895078187⟩⟩,
        ⟨⟨true,404591938859⟩,⟨true,404263615156⟩⟩,
        ⟨⟨false,41255664563⟩,⟨false,41310358557⟩⟩, ⟨⟨true,4275837538⟩,⟨true,4267987265⟩⟩,
        ⟨⟨false,447015288⟩,⟨false,448067802⟩⟩, ⟨⟨true,47475557⟩,⟨true,47339490⟩⟩,
        ⟨⟨false,5062805⟩,⟨false,5080080⟩⟩, ⟨⟨true,548384⟩,⟨true,546140⟩⟩,
        ⟨⟨false,59316⟩,⟨false,59704⟩⟩, ⟨⟨true,6603⟩,⟨true,6424⟩⟩,
        ⟨⟨false,643⟩,⟨false,797⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4697698595669⟩,⟨false,4699039299763⟩⟩, [
        ⟨⟨false,4675521443876⟩,⟨false,4676875572467⟩⟩,
        ⟨⟨true,448639537684⟩,⟨true,448266451951⟩⟩,
        ⟨⟨false,44195599735⟩,⟨false,44255706418⟩⟩, ⟨⟨true,4470421374⟩,⟨true,4462040348⟩⟩,
        ⟨⟨false,459523945⟩,⟨false,460623340⟩⟩, ⟨⟨true,48249045⟩,⟨true,48109099⟩⟩,
        ⟨⟨false,5105648⟩,⟨false,5123254⟩⟩, ⟨⟨true,550232⟩,⟨true,547935⟩⟩,
        ⟨⟨false,59288⟩,⟨false,59723⟩⟩, ⟨⟨true,6609⟩,⟨true,6388⟩⟩,
        ⟨⟨false,622⟩,⟨false,823⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4697698595669⟩,⟨false,4699039299763⟩⟩,
        ⟨⟨true,450878636365⟩,⟨true,450505650174⟩⟩,
        ⟨⟨false,44426218878⟩,⟨false,44486441742⟩⟩, ⟨⟨true,4494592280⟩,⟨true,4486186022⟩⟩,
        ⟨⟨false,462086584⟩,⟨false,463190047⟩⟩, ⟨⟨true,48524692⟩,⟨true,48384168⟩⟩,
        ⟨⟨false,5135453⟩,⟨false,5153131⟩⟩, ⟨⟨true,553507⟩,⟨true,551189⟩⟩,
        ⟨⟨false,59646⟩,⟨false,60086⟩⟩, ⟨⟨true,6652⟩,⟨true,6425⟩⟩,
        ⟨⟨false,627⟩,⟨false,829⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5180234201333⟩,⟨false,5181659837581⟩⟩, [
        ⟨⟨false,5157359291586⟩,⟨false,5158799352799⟩⟩,
        ⟨⟨true,474486657705⟩,⟨true,474084214974⟩⟩,
        ⟨⟨false,45587596264⟩,⟨false,45650675880⟩⟩, ⟨⟨true,4546167487⟩,⟨true,4537546735⟩⟩,
        ⟨⟨false,463643619⟩,⟨false,464760564⟩⟩, ⟨⟨true,48476308⟩,⟨true,48335117⟩⟩,
        ⟨⟨false,5118099⟩,⟨false,5135819⟩⟩, ⟨⟨true,550951⟩,⟨true,548602⟩⟩,
        ⟨⟨false,59302⟩,⟨false,59786⟩⟩, ⟨⟨true,6641⟩,⟨true,6372⟩⟩,
        ⟨⟨false,606⟩,⟨false,855⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5180234201333⟩,⟨false,5181659837581⟩⟩,
        ⟨⟨true,476763590559⟩,⟨true,476361261897⟩⟩,
        ⟨⟨false,45820280467⟩,⟨false,45883477719⟩⟩, ⟨⟨true,4570451904⟩,⟨true,4561805717⟩⟩,
        ⟨⟨false,466212503⟩,⟨false,467333544⟩⟩, ⟨⟨true,48752308⟩,⟨true,48610532⟩⟩,
        ⟨⟨false,5147924⟩,⟨false,5165719⟩⟩, ⟨⟨true,554228⟩,⟨true,551858⟩⟩,
        ⟨⟨false,59660⟩,⟨false,60149⟩⟩, ⟨⟨true,6684⟩,⟨true,6409⟩⟩,
        ⟨⟨false,611⟩,⟨false,861⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5521322272955⟩,⟨false,5522795068792⟩⟩, [
        ⟨⟨false,5498187098879⟩,⟨false,5499674850053⟩⟩,
        ⟨⟨true,487727463061⟩,⟨true,487305658858⟩⟩,
        ⟨⟨false,46106645805⟩,⟨false,46171208163⟩⟩, ⟨⟨true,4566866232⟩,⟨true,4558156491⟩⟩,
        ⟨⟨false,464470733⟩,⟨false,465592545⟩⟩, ⟨⟨true,48510099⟩,⟨true,48368627⟩⟩,
        ⟨⟨false,5119448⟩,⟨false,5137227⟩⟩, ⟨⟨true,551031⟩,⟨true,548634⟩⟩,
        ⟨⟨false,59286⟩,⟨false,59818⟩⟩, ⟨⟨true,6673⟩,⟨true,6356⟩⟩,
        ⟨⟨false,590⟩,⟨false,887⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5521322272955⟩,⟨false,5522795068792⟩⟩,
        ⟨⟨true,490014724422⟩,⟨true,489593039903⟩⟩,
        ⟨⟨false,46339744744⟩,⟨false,46404425155⟩⟩, ⟨⟨true,4591167505⟩,⟨true,4582432283⟩⟩,
        ⟨⟨false,467040301⟩,⟨false,468166215⟩⟩, ⟨⟨true,48786128⟩,⟨true,48644071⟩⟩,
        ⟨⟨false,5149274⟩,⟨false,5167127⟩⟩, ⟨⟨true,554309⟩,⟨true,551890⟩⟩,
        ⟨⟨false,59644⟩,⟨false,60181⟩⟩, ⟨⟨true,6716⟩,⟨true,6393⟩⟩,
        ⟨⟨false,595⟩,⟨false,893⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5760433424194⟩,⟨false,5761930264777⟩⟩, [
        ⟨⟨false,5737227315190⟩,⟨false,5738739341705⟩⟩,
        ⟨⟨true,493461641817⟩,⟨true,493026974009⟩⟩,
        ⟨⟨false,46247942246⟩,⟨false,46313143381⟩⟩, ⟨⟨true,4570479213⟩,⟨true,4561744625⟩⟩,
        ⟨⟨false,464564059⟩,⟨false,465686786⟩⟩, ⟨⟨true,48512628⟩,⟨true,48371083⟩⟩,
        ⟨⟨false,5119491⟩,⟨false,5137318⟩⟩, ⟨⟨true,551063⟩,⟨true,548618⟩⟩,
        ⟨⟨false,59270⟩,⟨false,59850⟩⟩, ⟨⟨true,6705⟩,⟨true,6340⟩⟩,
        ⟨⟨false,574⟩,⟨false,919⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5760433424194⟩,⟨false,5761930264777⟩⟩,
        ⟨⟨true,495750703129⟩,⟨true,495316156266⟩⟩,
        ⟨⟨false,46481088042⟩,⟨false,46546407318⟩⟩, ⟨⟨true,4594781737⟩,⟨true,4586021662⟩⟩,
        ⟨⟨false,467133662⟩,⟨false,468260490⟩⟩, ⟨⟨true,48788657⟩,⟨true,48646529⟩⟩,
        ⟨⟨false,5149317⟩,⟨false,5167218⟩⟩, ⟨⟨true,554341⟩,⟨true,551874⟩⟩,
        ⟨⟨false,59628⟩,⟨false,60213⟩⟩, ⟨⟨true,6748⟩,⟨true,6377⟩⟩,
        ⟨⟨false,579⟩,⟨false,925⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5926671024191⟩,⟨false,5928178321508⟩⟩, [
        ⟨⟨false,5903456567071⟩,⟨false,5904979104658⟩⟩,
        ⟨⟨true,494967916026⟩,⟨true,494524612307⟩⟩,
        ⟨⟨false,46264493215⟩,⟨false,46329874906⟩⟩, ⟨⟨true,4570685016⟩,⟨true,4561947097⟩⟩,
        ⟨⟨false,464566667⟩,⟨false,465689487⟩⟩, ⟨⟨true,48512691⟩,⟨true,48371098⟩⟩,
        ⟨⟨false,5119475⟩,⟨false,5137350⟩⟩, ⟨⟨true,551095⟩,⟨true,548602⟩⟩,
        ⟨⟨false,59254⟩,⟨false,59882⟩⟩, ⟨⟨true,6737⟩,⟨true,6324⟩⟩,
        ⟨⟨false,558⟩,⟨false,951⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5926671024191⟩,⟨false,5928178321508⟩⟩,
        ⟨⟨true,497257079412⟩,⟨true,496813896630⟩⟩,
        ⟨⟨false,46497640333⟩,⟨false,46563140175⟩⟩, ⟨⟨true,4594987559⟩,⟨true,4586224151⟩⟩,
        ⟨⟨false,467136270⟩,⟨false,468263191⟩⟩, ⟨⟨true,48788720⟩,⟨true,48646544⟩⟩,
        ⟨⟨false,5149301⟩,⟨false,5167250⟩⟩, ⟨⟨true,554373⟩,⟨true,551858⟩⟩,
        ⟨⟨false,59612⟩,⟨false,60245⟩⟩, ⟨⟨true,6780⟩,⟨true,6361⟩⟩,
        ⟨⟨false,563⟩,⟨false,957⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6041287416194⟩,⟨false,6042801881253⟩⟩, [
        ⟨⟨false,6018069844032⟩,⟨false,6019599576772⟩⟩,
        ⟨⟨true,494288109352⟩,⟨true,493838921976⟩⟩,
        ⟨⟨false,46270656114⟩,⟨false,46336117033⟩⟩, ⟨⟨true,4570622006⟩,⟨true,4561882886⟩⟩,
        ⟨⟨false,464567338⟩,⟨false,465690221⟩⟩, ⟨⟨true,48512704⟩,⟨true,48371063⟩⟩,
        ⟨⟨false,5119459⟩,⟨false,5137382⟩⟩, ⟨⟨true,551112⟩,⟨true,548571⟩⟩,
        ⟨⟨false,59238⟩,⟨false,59914⟩⟩, ⟨⟨true,6754⟩,⟨true,6293⟩⟩,
        ⟨⟨false,542⟩,⟨false,983⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6041287416194⟩,⟨false,6042801881253⟩⟩,
        ⟨⟨true,496577240796⟩,⟨true,496128174631⟩⟩,
        ⟨⟨false,46503803586⟩,⟨false,46569382652⟩⟩, ⟨⟨true,4594924544⟩,⟨true,4586159933⟩⟩,
        ⟨⟨false,467136941⟩,⟨false,468263925⟩⟩, ⟨⟨true,48788733⟩,⟨true,48646509⟩⟩,
        ⟨⟨false,5149285⟩,⟨false,5167282⟩⟩, ⟨⟨true,554390⟩,⟨true,551827⟩⟩,
        ⟨⟨false,59596⟩,⟨false,60277⟩⟩, ⟨⟨true,6797⟩,⟨true,6330⟩⟩,
        ⟨⟨false,547⟩,⟨false,989⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6119657651111⟩,⟨false,6121180308036⟩⟩, [
        ⟨⟨false,6096421999258⟩,⟨false,6097960001408⟩⟩,
        ⟨⟨true,492643483948⟩,⟨true,492190222852⟩⟩,
        ⟨⟨false,46306651982⟩,⟨false,46372275190⟩⟩, ⟨⟨true,4569803939⟩,⟨true,4561059141⟩⟩,
        ⟨⟨false,464586541⟩,⟨false,465709630⟩⟩, ⟨⟨true,48512262⟩,⟨true,48370570⟩⟩,
        ⟨⟨false,5119449⟩,⟨false,5137420⟩⟩, ⟨⟨true,551128⟩,⟨true,548539⟩⟩,
        ⟨⟨false,59222⟩,⟨false,59946⟩⟩, ⟨⟨true,6770⟩,⟨true,6261⟩⟩,
        ⟨⟨false,526⟩,⟨false,1015⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6119657651111⟩,⟨false,6121180308036⟩⟩,
        ⟨⟨true,494932204363⟩,⟨true,494479065517⟩⟩,
        ⟨⟨false,46539809109⟩,⟨false,46605550464⟩⟩, ⟨⟨true,4594106241⟩,⟨true,4585335957⟩⟩,
        ⟨⟨false,467156150⟩,⟨false,468283340⟩⟩, ⟨⟨true,48788291⟩,⟨true,48646016⟩⟩,
        ⟨⟨false,5149275⟩,⟨false,5167320⟩⟩, ⟨⟨true,554406⟩,⟨true,551795⟩⟩,
        ⟨⟨false,59580⟩,⟨false,60309⟩⟩, ⟨⟨true,6813⟩,⟨true,6298⟩⟩,
        ⟨⟨false,531⟩,⟨false,1021⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6172801332487⟩,⟨false,6174331792449⟩⟩, [
        ⟨⟨false,6149530436760⟩,⟨false,6151076332406⟩⟩,
        ⟨⟨true,490725483055⟩,⟨true,490269363757⟩⟩,
        ⟨⟨false,46376926958⟩,⟨false,46442745499⟩⟩, ⟨⟨true,4567192724⟩,⟨true,4558437275⟩⟩,
        ⟨⟨false,464684853⟩,⟨false,465808524⟩⟩, ⟨⟨true,48508534⟩,⟨true,48366771⟩⟩,
        ⟨⟨false,5119570⟩,⟨false,5137589⟩⟩, ⟨⟨true,551144⟩,⟨true,548507⟩⟩,
        ⟨⟨false,59206⟩,⟨false,59978⟩⟩, ⟨⟨true,6786⟩,⟨true,6229⟩⟩,
        ⟨⟨false,510⟩,⟨false,1047⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6172801332487⟩,⟨false,6174331792449⟩⟩,
        ⟨⟨true,493012893905⟩,⟨true,492556898511⟩⟩,
        ⟨⟨false,46610133408⟩,⟨false,46676070087⟩⟩, ⟨⟨true,4591493147⟩,⟨true,4582712207⟩⟩,
        ⟨⟨false,467254533⟩,⟨false,468382309⟩⟩, ⟨⟨true,48784560⟩,⟨true,48642211⟩⟩,
        ⟨⟨false,5149396⟩,⟨false,5167489⟩⟩, ⟨⟨true,554422⟩,⟨true,551763⟩⟩,
        ⟨⟨false,59564⟩,⟨false,60341⟩⟩, ⟨⟨true,6829⟩,⟨true,6266⟩⟩,
        ⟨⟨false,515⟩,⟨false,1053⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6208540809538⟩,⟨false,6210078040017⟩⟩, [
        ⟨⟨false,6185222477659⟩,⟨false,6186775227518⟩⟩,
        ⟨⟨true,488894319453⟩,⟨true,488436171781⟩⟩,
        ⟨⟨false,46471553661⟩,⟨false,46537566655⟩⟩, ⟨⟨true,4562267571⟩,⟨true,4553497608⟩⟩,
        ⟨⟨false,464942986⟩,⟨false,466067689⟩⟩, ⟨⟨true,48494933⟩,⟨true,48353057⟩⟩,
        ⟨⟨false,5120270⟩,⟨false,5138339⟩⟩, ⟨⟨true,551129⟩,⟨true,548444⟩⟩,
        ⟨⟨false,59190⟩,⟨false,60010⟩⟩, ⟨⟨true,6802⟩,⟨true,6197⟩⟩,
        ⟨⟨false,494⟩,⟨false,1079⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6208540809538⟩,⟨false,6210078040017⟩⟩,
        ⟨⟨true,491179261436⟩,⟨true,490721239581⟩⟩,
        ⟨⟨false,46704889522⟩,⟨false,46771020662⟩⟩, ⟨⟨true,4586561162⟩,⟨true,4577765704⟩⟩,
        ⟨⟨false,467513027⟩,⟨false,468641838⟩⟩, ⟨⟨true,48770938⟩,⟨true,48628480⟩⟩,
        ⟨⟨false,5150096⟩,⟨false,5168242⟩⟩, ⟨⟨true,554407⟩,⟨true,551700⟩⟩,
        ⟨⟨false,59548⟩,⟨false,60373⟩⟩, ⟨⟨true,6845⟩,⟨true,6234⟩⟩,
        ⟨⟨false,499⟩,⟨false,1085⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6232377218136⟩,⟨false,6233919987323⟩⟩, [
        ⟨⟨false,6209005840033⟩,⟨false,6210564197174⟩⟩,
        ⟨⟨true,487311330770⟩,⟨true,486851731240⟩⟩,
        ⟨⟨false,46577369491⟩,⟨false,46643558557⟩⟩, ⟨⟨true,4555163511⟩,⟨true,4546376658⟩⟩,
        ⟨⟨false,465421959⟩,⟨false,466548169⟩⟩, ⟨⟨true,48462524⟩,⟨true,48320478⟩⟩,
        ⟨⟨false,5122449⟩,⟨false,5140579⟩⟩, ⟨⟨true,551002⟩,⟨true,548269⟩⟩,
        ⟨⟨false,59176⟩,⟨false,60044⟩⟩, ⟨⟨true,6818⟩,⟨true,6165⟩⟩,
        ⟨⟨false,478⟩,⟨false,1111⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6232377218136⟩,⟨false,6233919987323⟩⟩,
        ⟨⟨true,489592711531⟩,⟨true,489133239635⟩⟩,
        ⟨⟨false,46810945476⟩,⟨false,46877252718⟩⟩, ⟨⟨true,4579440843⟩,⟨true,4570628484⟩⟩,
        ⟨⟨false,467993105⟩,⟨false,469123422⟩⟩, ⟨⟨true,48738453⟩,⟨true,48595825⟩⟩,
        ⟨⟨false,5152283⟩,⟨false,5170486⟩⟩, ⟨⟨true,554280⟩,⟨true,551525⟩⟩,
        ⟨⟨false,59534⟩,⟨false,60407⟩⟩, ⟨⟨true,6861⟩,⟨true,6202⟩⟩,
        ⟨⟨false,483⟩,⟨false,1117⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6248143508422⟩,⟨false,6249690622743⟩⟩, [
        ⟨⟨false,6224719157505⟩,⟨false,6226281911424⟩⟩,
        ⟨⟨true,486024785242⟩,⟨true,485564131719⟩⟩,
        ⟨⟨false,46683008020⟩,⟨false,46749347934⟩⟩, ⟨⟨true,4546464366⟩,⟨true,4537659916⟩⟩,
        ⟨⟨false,466140375⟩,⟨false,467268475⟩⟩, ⟨⟨true,48403046⟩,⟨true,48260764⟩⟩,
        ⟨⟨false,5127366⟩,⟨false,5145564⟩⟩, ⟨⟨true,550614⟩,⟨true,547832⟩⟩,
        ⟨⟨false,59187⟩,⟨false,60103⟩⟩, ⟨⟨true,6834⟩,⟨true,6133⟩⟩,
        ⟨⟨false,462⟩,⟨false,1143⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6248143508422⟩,⟨false,6249690622743⟩⟩,
        ⟨⟨true,488301803743⟩,⟨true,487841279518⟩⟩,
        ⟨⟨false,46916944264⟩,⟨false,46983402438⟩⟩, ⟨⟨true,4570711859⟩,⟨true,4561881882⟩⟩,
        ⟨⟨false,468714001⟩,⟨false,469846210⟩⟩, ⟨⟨true,48678767⟩,⟨true,48535904⟩⟩,
        ⟨⟨false,5157219⟩,⟨false,5175487⟩⟩, ⟨⟨true,553891⟩,⟨true,551085⟩⟩,
        ⟨⟨false,59545⟩,⟨false,60466⟩⟩, ⟨⟨true,6877⟩,⟨true,6170⟩⟩,
        ⟨⟨false,467⟩,⟨false,1149⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6258485740612⟩,⟨false,6260036155559⟩⟩, [
        ⟨⟨false,6235012443543⟩,⟨false,6236578534376⟩⟩,
        ⟨⟨true,485023703827⟩,⟨true,484562271137⟩⟩,
        ⟨⟨false,46780568022⟩,⟨false,46847032558⟩⟩, ⟨⟨true,4536937080⟩,⟨true,4528115603⟩⟩,
        ⟨⟨false,467072689⟩,⟨false,468202930⟩⟩, ⟨⟨true,48311646⟩,⟨true,48169067⟩⟩,
        ⟨⟨false,5136324⟩,⟨false,5154600⟩⟩, ⟨⟨true,549755⟩,⟨true,546918⟩⟩,
        ⟨⟨false,59250⟩,⟨false,60214⟩⟩, ⟨⟨true,6850⟩,⟨true,6101⟩⟩,
        ⟨⟨false,446⟩,⟨false,1175⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6258485740612⟩,⟨false,6260036155559⟩⟩,
        ⟨⟨true,487295942355⟩,⟨true,486834640188⟩⟩,
        ⟨⟨false,47014972022⟩,⟨false,47081554944⟩⟩, ⟨⟨true,4561138705⟩,⟨true,4552291668⟩⟩,
        ⟨⟨false,469650823⟩,⟨false,470785178⟩⟩, ⟨⟨true,48586922⟩,⟨true,48443761⟩⟩,
        ⟨⟨false,5166224⟩,⟨false,5184568⟩⟩, ⟨⟨true,553024⟩,⟨true,550168⟩⟩,
        ⟨⟨false,59608⟩,⟨false,60577⟩⟩, ⟨⟨true,6893⟩,⟨true,6138⟩⟩,
        ⟨⟨false,451⟩,⟨false,1181⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6265213882114⟩,⟨false,6266766739343⟩⟩, [
        ⟨⟨false,6241697891376⟩,⟨false,6243266448325⟩⟩,
        ⟨⟨true,484270271758⟩,⟨true,483808265556⟩⟩,
        ⟨⟨false,46865608484⟩,⟨false,46932173181⟩⟩, ⟨⟨true,4527323734⟩,⟨true,4518486634⟩⟩,
        ⟨⟨false,468161101⟩,⟨false,469293618⟩⟩, ⟨⟨true,48188242⟩,⟨true,48045315⟩⟩,
        ⟨⟨false,5150318⟩,⟨false,5168684⟩⟩, ⟨⟨true,548183⟩,⟨true,545294⟩⟩,
        ⟨⟨false,59407⟩,⟨false,60420⟩⟩, ⟨⟨true,6853⟩,⟨true,6056⟩⟩,
        ⟨⟨false,430⟩,⟨false,1207⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6265213882114⟩,⟨false,6266766739343⟩⟩,
        ⟨⟨true,486537683883⟩,⟨true,486075808893⟩⟩,
        ⟨⟨false,47100558925⟩,⟨false,47167242192⟩⟩, ⟨⟨true,4551463394⟩,⟨true,4542600688⟩⟩,
        ⟨⟨false,470746270⟩,⟨false,471882913⟩⟩, ⟨⟨true,48462721⟩,⟨true,48319208⟩⟩,
        ⟨⟨false,5180310⟩,⟨false,5198742⟩⟩, ⟨⟨true,551444⟩,⟨true,548533⟩⟩,
        ⟨⟨false,59769⟩,⟨false,60786⟩⟩, ⟨⟨true,6896⟩,⟨true,6093⟩⟩,
        ⟨⟨false,435⟩,⟨false,1213⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5587919782775⟩,⟨false,5594664514678⟩⟩, [
        ⟨⟨false,5552715062840⟩,⟨false,5559466094610⟩⟩,
        ⟨⟨true,624641421539⟩,⟨true,623396783925⟩⟩,
        ⟨⟨false,70082234583⟩,⟨false,70277612821⟩⟩, ⟨⟨true,7917460993⟩,⟨true,7889140239⟩⟩,
        ⟨⟨false,889248321⟩,⟨false,893163391⟩⟩, ⟨⟨true,100889165⟩,⟨true,100364592⟩⟩,
        ⟨⟨false,11342096⟩,⟨false,11410878⟩⟩, ⟨⟨true,1292261⟩,⟨true,1283359⟩⟩,
        ⟨⟨false,145377⟩,⟨false,146541⟩⟩, ⟨⟨true,16654⟩,⟨true,16472⟩⟩,
        ⟨⟨false,1845⟩,⟨false,1918⟩⟩, ⟨⟨true,241⟩,⟨true,186⟩⟩], [
        ⟨⟨false,5587919782775⟩,⟨false,5594664514678⟩⟩,
        ⟨⟨true,628606902750⟩,⟨true,627359802708⟩⟩,
        ⟨⟨false,70528941868⟩,⟨false,70724959870⟩⟩, ⟨⟨true,7967992439⟩,⟨true,7939558064⟩⟩,
        ⟨⟨false,894946043⟩,⟨false,898878688⟩⟩, ⟨⟨true,101536406⟩,⟨true,101009302⟩⟩,
        ⟨⟨false,11415137⟩,⟨false,11484266⟩⟩, ⟨⟨true,1300589⟩,⟨true,1291644⟩⟩,
        ⟨⟨false,146319⟩,⟨false,147491⟩⟩, ⟨⟨true,16762⟩,⟨true,16578⟩⟩,
        ⟨⟨false,1861⟩,⟨false,1929⟩⟩, ⟨⟨true,244⟩,⟨true,186⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9103097187517⟩,⟨false,9113562930505⟩⟩, [
        ⟨⟨false,9051052464125⟩,⟨false,9061531904728⟩⟩,
        ⟨⟨true,967555742777⟩,⟨true,965654621172⟩⟩,
        ⟨⟨false,103626874490⟩,⟨false,103915645846⟩⟩,
        ⟨⟨true,11223055758⟩,⟨true,11182667260⟩⟩, ⟨⟨false,1213182338⟩,⟨false,1218573940⟩⟩,
        ⟨⟨true,132978774⟩,⟨true,132279708⟩⟩, ⟨⟨false,14491767⟩,⟨false,14580709⟩⟩,
        ⟨⟨true,1605916⟩,⟨true,1594697⟩⟩, ⟨⟨false,176185⟩,⟨false,177643⟩⟩,
        ⟨⟨true,19762⟩,⟨true,19502⟩⟩, ⟨⟨false,2123⟩,⟨false,2249⟩⟩, ⟨⟨true,297⟩,⟨true,190⟩⟩], [
        ⟨⟨false,9103097187517⟩,⟨false,9113562930505⟩⟩,
        ⟨⟨true,973175371889⟩,⟨true,971271061769⟩⟩,
        ⟨⟨false,104236204948⟩,⟨false,104525832549⟩⟩,
        ⟨⟨true,11289645388⟩,⟨true,11249107429⟩⟩, ⟨⟨false,1220461306⟩,⟨false,1225875479⟩⟩,
        ⟨⟨true,133782964⟩,⟨true,133080730⟩⟩, ⟨⟨false,14580290⟩,⟨false,14669649⟩⟩,
        ⟨⟨true,1615788⟩,⟨true,1604518⟩⟩, ⟨⟨false,177281⟩,⟨false,178745⟩⟩,
        ⟨⟨true,19885⟩,⟨true,19626⟩⟩, ⟨⟨false,2141⟩,⟨false,2262⟩⟩, ⟨⟨true,300⟩,⟨true,190⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11294714307908⟩,⟨false,11307174785485⟩⟩, [
        ⟨⟨false,11235043802880⟩,⟨false,11247523632228⟩⟩,
        ⟨⟨true,1149853058481⟩,⟨true,1147612196118⟩⟩,
        ⟨⟨false,118824443434⟩,⟨false,119156326595⟩⟩,
        ⟨⟨true,12500387157⟩,⟨true,12455131446⟩⟩, ⟨⟨false,1319980653⟩,⟨false,1325888345⟩⟩,
        ⟨⟨true,142016227⟩,⟨true,141264485⟩⟩, ⟨⟨false,15249369⟩,⟨false,15343580⟩⟩,
        ⟨⟨true,1670472⟩,⟨true,1658706⟩⟩, ⟨⟨false,181586⟩,⟨false,183138⟩⟩,
        ⟨⟨true,20252⟩,⟨true,19938⟩⟩, ⟨⟨false,2136⟩,⟨false,2312⟩⟩, ⟨⟨true,329⟩,⟨true,174⟩⟩], [
        ⟨⟨false,11294714307908⟩,⟨false,11307174785485⟩⟩,
        ⟨⟨true,1156111341805⟩,⟨true,1153867133772⟩⟩,
        ⟨⟨false,119487363546⟩,⟨false,119820170038⟩⟩,
        ⟨⟨true,12571495502⟩,⟨true,12526080071⟩⟩, ⟨⟨false,1327639787⟩,⟨false,1333571314⟩⟩,
        ⟨⟨true,142852683⟩,⟨true,142097638⟩⟩, ⟨⟨false,15340613⟩,⟨false,15435254⟩⟩,
        ⟨⟨true,1680574⟩,⟨true,1668760⟩⟩, ⟨⟨false,182702⟩,⟨false,184259⟩⟩,
        ⟨⟨true,20377⟩,⟨true,20062⟩⟩, ⟨⟨false,2154⟩,⟨false,2325⟩⟩, ⟨⟨true,332⟩,⟨true,174⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12648975616985⟩,⟨false,12662467838570⟩⟩, [
        ⟨⟨false,12586093774322⟩,⟨false,12599608935428⟩⟩,
        ⟨⟨true,1242854518691⟩,⟨true,1240440618442⟩⟩,
        ⟨⟨false,125226250466⟩,⟨false,125577261414⟩⟩,
        ⟨⟨true,12945320487⟩,⟨true,12898231172⟩⟩, ⟨⟨false,1350758413⟩,⟨false,1356829719⟩⟩,
        ⟨⟨true,144175410⟩,⟨true,143409652⟩⟩, ⟨⟨false,15399366⟩,⟨false,15494775⟩⟩,
        ⟨⟨true,1681110⟩,⟨true,1669212⟩⟩, ⟨⟨false,182304⟩,⟨false,183908⟩⟩,
        ⟨⟨true,20329⟩,⟨true,19965⟩⟩, ⟨⟨false,2120⟩,⟨false,2344⟩⟩, ⟨⟨true,361⟩,⟨true,158⟩⟩], [
        ⟨⟨false,12648975616985⟩,⟨false,12662467838570⟩⟩,
        ⟨⟨true,1249335082950⟩,⟨true,1246917829392⟩⟩,
        ⟨⟨false,125904609804⟩,⟨false,126256562789⟩⟩,
        ⟨⟨true,13017507537⟩,⟨true,12970255902⟩⟩, ⟨⟨false,1358492799⟩,⟨false,1364588218⟩⟩,
        ⟨⟨true,145017170⟩,⟨true,144248085⟩⟩, ⟨⟨false,15490982⟩,⟨false,15586820⟩⟩,
        ⟨⟨true,1691235⟩,⟨true,1679294⟩⟩, ⟨⟨false,183421⟩,⟨false,185035⟩⟩,
        ⟨⟨true,20455⟩,⟨true,20089⟩⟩, ⟨⟨false,2138⟩,⟨false,2357⟩⟩, ⟨⟨true,364⟩,⟨true,158⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13478369077052⟩,⟨false,13492370221712⟩⟩, [
        ⟨⟨false,13414267727419⟩,⟨false,13428293778562⟩⟩,
        ⟨⟨true,1287677035732⟩,⟨true,1285176248727⟩⟩,
        ⟨⟨false,127657445680⟩,⟨false,128016497063⟩⟩,
        ⟨⟨true,13078850497⟩,⟨true,13031134885⟩⟩, ⟨⟨false,1358064880⟩,⟨false,1364181214⟩⟩,
        ⟨⟨true,144582370⟩,⟨true,143813490⟩⟩, ⟨⟨false,15421786⟩,⟨false,15517434⟩⟩,
        ⟨⟨true,1682399⟩,⟨true,1670441⟩⟩, ⟨⟨false,182352⟩,⟨false,184004⟩⟩,
        ⟨⟨true,20361⟩,⟨true,19949⟩⟩, ⟨⟨false,2104⟩,⟨false,2376⟩⟩, ⟨⟨true,393⟩,⟨true,142⟩⟩], [
        ⟨⟨false,13478369077052⟩,⟨false,13492370221712⟩⟩,
        ⟨⟨true,1294224252286⟩,⟨true,1291720125355⟩⟩,
        ⟨⟨false,128339470023⟩,⟨false,128699468021⟩⟩,
        ⟨⟨true,13151240681⟩,⟨true,13103362192⟩⟩, ⟨⟨false,1365810522⟩,⟨false,1371951014⟩⟩,
        ⟨⟨true,145424760⟩,⟨true,144652552⟩⟩, ⟨⟨false,15513439⟩,⟨false,15609516⟩⟩,
        ⟨⟨true,1692526⟩,⟨true,1680526⟩⟩, ⟨⟨false,183469⟩,⟨false,185131⟩⟩,
        ⟨⟨true,20487⟩,⟨true,20073⟩⟩, ⟨⟨false,2122⟩,⟨false,2389⟩⟩, ⟨⟨true,396⟩,⟨true,142⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13981799074471⟩,⟨false,13996034536475⟩⟩, [
        ⟨⟨false,13917304503549⟩,⟨false,13931565797601⟩⟩,
        ⟨⟨true,1307460030909⟩,⟨true,1304915946738⟩⟩,
        ⟨⟨false,128441081537⟩,⟨false,128803255826⟩⟩,
        ⟨⟨true,13110486750⟩,⟨true,13062587321⟩⟩, ⟨⟨false,1359340287⟩,⟨false,1365466560⟩⟩,
        ⟨⟨true,144635109⟩,⟨true,143865688⟩⟩, ⟨⟨false,15423921⟩,⟨false,15519639⟩⟩,
        ⟨⟨true,1682513⟩,⟨true,1670506⟩⟩, ⟨⟨false,182336⟩,⟨false,184036⟩⟩,
        ⟨⟨true,20393⟩,⟨true,19933⟩⟩, ⟨⟨false,2088⟩,⟨false,2408⟩⟩, ⟨⟨true,425⟩,⟨true,126⟩⟩], [
        ⟨⟨false,13981799074471⟩,⟨false,13996034536475⟩⟩,
        ⟨⟨true,1314023022462⟩,⟨true,1311475605737⟩⟩,
        ⟨⟨false,129123745865⟩,⟨false,129486867717⟩⟩,
        ⟨⟨true,13182903227⟩,⟨true,13134840827⟩⟩, ⟨⟨false,1367087013⟩,⟨false,1373237453⟩⟩,
        ⟨⟨true,145477547⟩,⟨true,144704795⟩⟩, ⟨⟨false,15515575⟩,⟨false,15611723⟩⟩,
        ⟨⟨true,1692641⟩,⟨true,1680591⟩⟩, ⟨⟨false,183453⟩,⟨false,185163⟩⟩,
        ⟨⟨true,20519⟩,⟨true,20057⟩⟩, ⟨⟨false,2106⟩,⟨false,2421⟩⟩, ⟨⟨true,428⟩,⟨true,126⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14284656286230⟩,⟨false,14298987859695⟩⟩, [
        ⟨⟨false,14220068534434⟩,⟨false,14234426287203⟩⟩,
        ⟨⟨true,1314863192121⟩,⟨true,1312297435875⟩⟩,
        ⟨⟨false,128626538637⟩,⟨false,128989764382⟩⟩,
        ⟨⟨true,13115312654⟩,⟨true,13067372416⟩⟩, ⟨⟨false,1359466599⟩,⟨false,1365594357⟩⟩,
        ⟨⟨true,144638577⟩,⟨true,143869070⟩⟩, ⟨⟨false,15423990⟩,⟨false,15519759⟩⟩,
        ⟨⟨true,1682545⟩,⟨true,1670490⟩⟩, ⟨⟨false,182320⟩,⟨false,184068⟩⟩,
        ⟨⟨true,20425⟩,⟨true,19917⟩⟩, ⟨⟨false,2072⟩,⟨false,2440⟩⟩, ⟨⟨true,457⟩,⟨true,110⟩⟩], [
        ⟨⟨false,14284656286230⟩,⟨false,14298987859695⟩⟩,
        ⟨⟨true,1321428585962⟩,⟨true,1318859498920⟩⟩,
        ⟨⟨false,129309266427⟩,⟨false,129673439887⟩⟩,
        ⟨⟨true,13187730847⟩,⟨true,13139627635⟩⟩, ⟨⟨false,1367213373⟩,⟨false,1373365295⟩⟩,
        ⟨⟨true,145481017⟩,⟨true,144708179⟩⟩, ⟨⟨false,15515644⟩,⟨false,15611843⟩⟩,
        ⟨⟨true,1692673⟩,⟨true,1680575⟩⟩, ⟨⟨false,183437⟩,⟨false,185195⟩⟩,
        ⟨⟨true,20551⟩,⟨true,20041⟩⟩, ⟨⟨false,2090⟩,⟨false,2453⟩⟩, ⟨⟨true,460⟩,⟨true,110⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14465231066370⟩,⟨false,14479593216687⟩⟩, [
        ⟨⟨false,14400633525562⟩,⟨false,14415021926477⟩⟩,
        ⟨⟨true,1316578000226⟩,⟨true,1314001144570⟩⟩,
        ⟨⟨false,128645925814⟩,⟨false,129009389105⟩⟩,
        ⟨⟨true,13115559879⟩,⟨true,13067615186⟩⟩, ⟨⟨false,1359469792⟩,⟨false,1365597667⟩⟩,
        ⟨⟨true,144638650⟩,⟨true,143869095⟩⟩, ⟨⟨false,15423974⟩,⟨false,15519791⟩⟩,
        ⟨⟨true,1682577⟩,⟨true,1670474⟩⟩, ⟨⟨false,182304⟩,⟨false,184100⟩⟩,
        ⟨⟨true,20457⟩,⟨true,19901⟩⟩, ⟨⟨false,2056⟩,⟨false,2472⟩⟩, ⟨⟨true,489⟩,⟨true,94⟩⟩], [
        ⟨⟨false,14465231066370⟩,⟨false,14479593216687⟩⟩,
        ⟨⟨true,1323143516563⟩,⟨true,1320563330124⟩⟩,
        ⟨⟨false,129328655226⟩,⟨false,129693066242⟩⟩,
        ⟨⟨true,13187978093⟩,⟨true,13139870428⟩⟩, ⟨⟨false,1367216566⟩,⟨false,1373368605⟩⟩,
        ⟨⟨true,145481090⟩,⟨true,144708204⟩⟩, ⟨⟨false,15515628⟩,⟨false,15611875⟩⟩,
        ⟨⟨true,1692705⟩,⟨true,1680559⟩⟩, ⟨⟨false,183421⟩,⟨false,185227⟩⟩,
        ⟨⟨true,20583⟩,⟨true,20025⟩⟩, ⟨⟨false,2074⟩,⟨false,2485⟩⟩, ⟨⟨true,492⟩,⟨true,94⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14571931583469⟩,⟨false,14586310801634⟩⟩, [
        ⟨⟨false,14507331382284⟩,⟨false,14521736879718⟩⟩,
        ⟨⟨true,1315987330707⟩,⟨true,1313404122379⟩⟩,
        ⟨⟨false,128651178485⟩,⟨false,129014720355⟩⟩,
        ⟨⟨true,13115507286⟩,⟨true,13067561438⟩⟩, ⟨⟨false,1359470339⟩,⟨false,1365598274⟩⟩,
        ⟨⟨true,144638663⟩,⟨true,143869060⟩⟩, ⟨⟨false,15423958⟩,⟨false,15519823⟩⟩,
        ⟨⟨true,1682594⟩,⟨true,1670443⟩⟩, ⟨⟨false,182288⟩,⟨false,184132⟩⟩,
        ⟨⟨true,20474⟩,⟨true,19870⟩⟩, ⟨⟨false,2040⟩,⟨false,2504⟩⟩, ⟨⟨true,506⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14571931583469⟩,⟨false,14586310801634⟩⟩,
        ⟨⟨true,1322552820338⟩,⟨true,1319966281470⟩⟩,
        ⟨⟨false,129333908186⟩,⟨false,129698397778⟩⟩,
        ⟨⟨true,13187925498⟩,⟨true,13139816678⟩⟩, ⟨⟨false,1367217113⟩,⟨false,1373369212⟩⟩,
        ⟨⟨true,145481103⟩,⟨true,144708169⟩⟩, ⟨⟨false,15515612⟩,⟨false,15611907⟩⟩,
        ⟨⟨true,1692722⟩,⟨true,1680528⟩⟩, ⟨⟨false,183405⟩,⟨false,185259⟩⟩,
        ⟨⟨true,20600⟩,⟨true,19994⟩⟩, ⟨⟨false,2058⟩,⟨false,2517⟩⟩, ⟨⟨true,509⟩,⟨true,63⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14634414291231⟩,⟨false,14648813413286⟩⟩, [
        ⟨⟨false,14569800105009⟩,⟨false,14584225579798⟩⟩,
        ⟨⟨true,1314697414048⟩,⟨true,1312110042698⟩⟩,
        ⟨⟨false,128678991050⟩,⟨false,129042693762⟩⟩,
        ⟨⟨true,13114883566⟩,⟨true,13066932371⟩⟩, ⟨⟨false,1359484801⟩,⟨false,1365612936⟩⟩,
        ⟨⟨true,144638340⟩,⟨true,143868687⟩⟩, ⟨⟨false,15423945⟩,⟨false,15519858⟩⟩,
        ⟨⟨true,1682610⟩,⟨true,1670411⟩⟩, ⟨⟨false,182272⟩,⟨false,184164⟩⟩,
        ⟨⟨true,20490⟩,⟨true,19838⟩⟩, ⟨⟨false,2024⟩,⟨false,2536⟩⟩, ⟨⟨true,522⟩,⟨true,31⟩⟩], [
        ⟨⟨false,14634414291231⟩,⟨false,14648813413286⟩⟩,
        ⟨⟨true,1321262590009⟩,⟨true,1318671888981⟩⟩,
        ⟨⟨false,129361728040⟩,⟨false,129726378459⟩⟩,
        ⟨⟨true,13187301604⟩,⟨true,13139187437⟩⟩, ⟨⟨false,1367231581⟩,⟨false,1373383879⟩⟩,
        ⟨⟨true,145480780⟩,⟨true,144707796⟩⟩, ⟨⟨false,15515599⟩,⟨false,15611942⟩⟩,
        ⟨⟨true,1692738⟩,⟨true,1680496⟩⟩, ⟨⟨false,183389⟩,⟨false,185291⟩⟩,
        ⟨⟨true,20616⟩,⟨true,19962⟩⟩, ⟨⟨false,2042⟩,⟨false,2549⟩⟩, ⟨⟨true,525⟩,⟨true,31⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14670678025200⟩,⟨false,14685094616789⟩⟩, [
        ⟨⟨false,14606040122260⟩,⟨false,14620483140669⟩⟩,
        ⟨⟨true,1313398397378⟩,⟨true,1310808180180⟩⟩,
        ⟨⟨false,128726241100⟩,⟨false,129090129731⟩⟩,
        ⟨⟨true,13113139948⟩,⟨true,13065179027⟩⟩, ⟨⟨false,1359550020⟩,⟨false,1365678667⟩⟩,
        ⟨⟨true,144635891⟩,⟨true,143866169⟩⟩, ⟨⟨false,15424015⟩,⟨false,15519977⟩⟩,
        ⟨⟨true,1682626⟩,⟨true,1670379⟩⟩, ⟨⟨false,182256⟩,⟨false,184196⟩⟩,
        ⟨⟨true,20506⟩,⟨true,19806⟩⟩, ⟨⟨false,2008⟩,⟨false,2568⟩⟩, ⟨⟨true,538⟩,⟨false,1⟩⟩], [
        ⟨⟨false,14670678025200⟩,⟨false,14685094616789⟩⟩,
        ⟨⟨true,1319962698223⟩,⟨true,1317369152487⟩⟩,
        ⟨⟨false,129409010839⟩,⟨false,129773847176⟩⟩,
        ⟨⟨true,13185556744⟩,⟨true,13137432849⟩⟩, ⟨⟨false,1367296847⟩,⟨false,1373449659⟩⟩,
        ⟨⟨true,145478329⟩,⟨true,144705275⟩⟩, ⟨⟨false,15515669⟩,⟨false,15612062⟩⟩,
        ⟨⟨true,1692754⟩,⟨true,1680464⟩⟩, ⟨⟨false,183373⟩,⟨false,185323⟩⟩,
        ⟨⟨true,20632⟩,⟨true,19930⟩⟩, ⟨⟨false,2026⟩,⟨false,2581⟩⟩, ⟨⟨true,541⟩,⟨false,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14691537557037⟩,⟨false,14705967697280⟩⟩, [
        ⟨⟨false,14626872142243⟩,⟨false,14641328766470⟩⟩,
        ⟨⟨true,1312333408780⟩,⟨true,1309741201981⟩⟩,
        ⟨⟨false,128781082416⟩,⟨false,129145147018⟩⟩,
        ⟨⟨true,13110295208⟩,⟨true,13062321498⟩⟩, ⟨⟨false,1359698631⟩,⟨false,1365828168⟩⟩,
        ⟨⟨true,144628095⟩,⟨true,143858272⟩⟩, ⟨⟨false,15424404⟩,⟨false,15520422⟩⟩,
        ⟨⟨true,1682628⟩,⟨true,1670333⟩⟩, ⟨⟨false,182240⟩,⟨false,184228⟩⟩,
        ⟨⟨true,20522⟩,⟨true,19774⟩⟩, ⟨⟨false,1992⟩,⟨false,2600⟩⟩, ⟨⟨true,554⟩,⟨false,33⟩⟩], [
        ⟨⟨false,14691537557037⟩,⟨false,14705967697280⟩⟩,
        ⟨⟨true,1318896282571⟩,⟨true,1316300748249⟩⟩,
        ⟨⟨false,129463926713⟩,⟨false,129828939063⟩⟩,
        ⟨⟨true,13182708079⟩,⟨true,13134571391⟩⟩, ⟨⟨false,1367445665⟩,⟨false,1373599367⟩⟩,
        ⟨⟨true,145470522⟩,⟨true,144697366⟩⟩, ⟨⟨false,15516059⟩,⟨false,15612507⟩⟩,
        ⟨⟨true,1692756⟩,⟨true,1680418⟩⟩, ⟨⟨false,183357⟩,⟨false,185355⟩⟩,
        ⟨⟨true,20648⟩,⟨true,19898⟩⟩, ⟨⟨false,2010⟩,⟨false,2613⟩⟩, ⟨⟨true,557⟩,⟨false,33⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14703429585816⟩,⟨false,14717869500135⟩⟩, [
        ⟨⟨false,14638737749706⟩,⟨false,14653204185316⟩⟩,
        ⟨⟨true,1311544572887⟩,⟨true,1308950943802⟩⟩,
        ⟨⟨false,128833752334⟩,⟨false,129197968484⟩⟩,
        ⟨⟨true,13106763066⟩,⟨true,13058775381⟩⟩, ⟨⟨false,1359936527⟩,⟨false,1366067283⟩⟩,
        ⟨⟨true,144612027⟩,⟨true,143842057⟩⟩, ⟨⟨false,15425475⟩,⟨false,15521547⟩⟩,
        ⟨⟨true,1682578⟩,⟨true,1670233⟩⟩, ⟨⟨false,182224⟩,⟨false,184260⟩⟩,
        ⟨⟨true,20538⟩,⟨true,19742⟩⟩, ⟨⟨false,1976⟩,⟨false,2632⟩⟩, ⟨⟨true,570⟩,⟨false,65⟩⟩], [
        ⟨⟨false,14703429585816⟩,⟨false,14717869500135⟩⟩,
        ⟨⟨true,1318105674768⟩,⟨true,1315508718818⟩⟩,
        ⟨⟨false,129516715974⟩,⟨false,129881879963⟩⟩,
        ⟨⟨true,13179167863⟩,⟨true,13131017189⟩⟩, ⟨⟨false,1367684109⟩,⟨false,1373839033⟩⟩,
        ⟨⟨true,145454414⟩,⟨true,144681114⟩⟩, ⟨⟨false,15517132⟩,⟨false,15613634⟩⟩,
        ⟨⟨true,1692706⟩,⟨true,1680318⟩⟩, ⟨⟨false,183341⟩,⟨false,185387⟩⟩,
        ⟨⟨true,20664⟩,⟨true,19866⟩⟩, ⟨⟨false,1994⟩,⟨false,2645⟩⟩, ⟨⟨true,573⟩,⟨false,65⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14710148927124⟩,⟨false,14724595553313⟩⟩, [
        ⟨⟨false,14645434476410⟩,⟨false,14659907644668⟩⟩,
        ⟨⟨true,1310995983543⟩,⟨true,1308401342701⟩⟩,
        ⟨⟨false,128878822289⟩,⟨false,129243161503⟩⟩,
        ⟨⟨true,13103049565⟩,⟨true,13055048256⟩⟩, ⟨⟨false,1360243383⟩,⟨false,1366375570⟩⟩,
        ⟨⟨true,144586620⟩,⟨true,143816463⟩⟩, ⟨⟨false,15427565⟩,⟨false,15523697⟩⟩,
        ⟨⟨true,1682426⟩,⟨true,1670032⟩⟩, ⟨⟨false,182214⟩,⟨false,184298⟩⟩,
        ⟨⟨true,20554⟩,⟨true,19710⟩⟩, ⟨⟨false,1960⟩,⟨false,2664⟩⟩, ⟨⟨true,586⟩,⟨false,97⟩⟩], [
        ⟨⟨false,14710148927124⟩,⟨false,14724595553313⟩⟩,
        ⟨⟨true,1317555222044⟩,⟨true,1314957254406⟩⟩,
        ⟨⟨false,129561939910⟩,⟨false,129927227107⟩⟩,
        ⟨⟨true,13175441601⟩,⟨true,13127277276⟩⟩, ⟨⟨false,1367992026⟩,⟨false,1374148383⟩⟩,
        ⟨⟨true,145428914⟩,⟨true,144655431⟩⟩, ⟨⟨false,15519228⟩,⟨false,15615793⟩⟩,
        ⟨⟨true,1692553⟩,⟨true,1680117⟩⟩, ⟨⟨false,183331⟩,⟨false,185425⟩⟩,
        ⟨⟨true,20680⟩,⟨true,19834⟩⟩, ⟨⟨false,1978⟩,⟨false,2677⟩⟩, ⟨⟨true,589⟩,⟨false,97⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14713911776258⟩,⟨false,14728362844417⟩⟩, [
        ⟨⟨false,14649179439881⟩,⟨false,14663657059480⟩⟩,
        ⟨⟨true,1310631086572⟩,⟨true,1308035739205⟩⟩,
        ⟨⟨false,128914450385⟩,⟨false,129278885846⟩⟩,
        ⟨⟨true,13099563733⟩,⟨true,13051550103⟩⟩, ⟨⟨false,1360585136⟩,⟨false,1366718839⟩⟩,
        ⟨⟨true,144553063⟩,⟨true,143782687⟩⟩, ⟨⟨false,15430846⟩,⟨false,15527046⟩⟩,
        ⟨⟨true,1682124⟩,⟨true,1669680⟩⟩, ⟨⟨false,182222⟩,⟨false,184354⟩⟩,
        ⟨⟨true,20570⟩,⟨true,19678⟩⟩, ⟨⟨false,1944⟩,⟨false,2696⟩⟩, ⟨⟨true,602⟩,⟨false,129⟩⟩], [
        ⟨⟨false,14713911776258⟩,⟨false,14728362844417⟩⟩,
        ⟨⟨true,1317188575085⟩,⟨true,1314589900478⟩⟩,
        ⟨⟨false,129597739587⟩,⟨false,129963123212⟩⟩,
        ⟨⟨true,13171938912⟩,⟨true,13123762231⟩⟩, ⟨⟨false,1368335438⟩,⟨false,1374493318⟩⟩,
        ⟨⟨true,145395194⟩,⟨true,144621490⟩⟩, ⟨⟨false,15522526⟩,⟨false,15619159⟩⟩,
        ⟨⟨true,1692249⟩,⟨true,1679764⟩⟩, ⟨⟨false,183339⟩,⟨false,185481⟩⟩,
        ⟨⟨true,20696⟩,⟨true,19802⟩⟩, ⟨⟨false,1962⟩,⟨false,2709⟩⟩, ⟨⟨true,605⟩,⟨false,129⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14716000236743⟩,⟨false,14730454159170⟩⟩, [
        ⟨⟨false,14651254560942⟩,⟨false,14665735037248⟩⟩,
        ⟨⟨true,1310396529076⟩,⟨true,1307800698777⟩⟩,
        ⟨⟨false,128941004405⟩,⟨false,129305513011⟩⟩,
        ⟨⟨true,13096552926⟩,⟨true,13048528786⟩⟩, ⟨⟨false,1360927029⟩,⟨false,1367062216⟩⟩,
        ⟨⟨true,144514196⟩,⟨true,143743581⟩⟩, ⟨⟨false,15435252⟩,⟨false,15531527⟩⟩,
        ⟨⟨true,1681643⟩,⟨true,1669147⟩⟩, ⟨⟨false,182256⟩,⟨false,184437⟩⟩,
        ⟨⟨true,20586⟩,⟨true,19646⟩⟩, ⟨⟨false,1928⟩,⟨false,2728⟩⟩, ⟨⟨true,618⟩,⟨false,161⟩⟩], [
        ⟨⟨false,14716000236743⟩,⟨false,14730454159170⟩⟩,
        ⟨⟨true,1316952505072⟩,⟨true,1314353346745⟩⟩,
        ⟨⟨false,129624465377⟩,⟨false,129989922360⟩⟩,
        ⟨⟨true,13168908572⟩,⟨true,13120721336⟩⟩, ⟨⟨false,1368679562⟩,⟨false,1374838926⟩⟩,
        ⟨⟨true,145356074⟩,⟨true,144582130⟩⟩, ⟨⟨false,15526962⟩,⟨false,15623667⟩⟩,
        ⟨⟨true,1691764⟩,⟨true,1679228⟩⟩, ⟨⟨false,183374⟩,⟨false,185564⟩⟩,
        ⟨⟨true,20712⟩,⟨true,19770⟩⟩, ⟨⟨false,1946⟩,⟨false,2741⟩⟩, ⟨⟨true,621⟩,⟨false,161⟩⟩,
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
        (hz : (⟨⟨true,559572881993⟩,⟨true,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,559572881993⟩,⟨true,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z27B1
