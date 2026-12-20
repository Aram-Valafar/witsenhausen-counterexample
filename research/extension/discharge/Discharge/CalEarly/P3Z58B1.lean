import Discharge.CalEarly.P3Z58D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z58B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z58D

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

private def midA : Iv := ⟨⟨false,22572796474552⟩,⟨false,22574833538262⟩⟩
private def halfA : Iv := ⟨⟨false,4011618088938⟩,⟨false,4011681166123⟩⟩
private def midB : Iv := ⟨⟨false,30678234895953⟩,⟨false,30679284966401⟩⟩
private def halfB : Iv := ⟨⟨false,4092770262015⟩,⟨false,4093820332463⟩⟩
private def midDiff : Iv := ⟨⟨true,8105438421404⟩,⟨true,8104451428137⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137808146038⟩,⟨true,4137755272134⟩⟩,
    ⟨⟨false,131997217141⟩,⟨false,131998136321⟩⟩, ⟨⟨false,1174752072⟩,⟨false,1174842843⟩⟩,
    ⟨⟨true,13619322⟩,⟨true,13619203⟩⟩, ⟨⟨true,1043046⟩,⟨true,1042955⟩⟩,
    ⟨⟨false,10934⟩,⟨false,10938⟩⟩, ⟨⟨false,1351⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137755452412⟩,⟨false,4137808001654⟩⟩,
    ⟨⟨false,130054671560⟩,⟨false,130090653855⟩⟩, ⟨⟨false,1423126971⟩,⟨false,1423792705⟩⟩,
    ⟨⟨true,11822762⟩,⟨true,11810528⟩⟩, ⟨⟨true,1246527⟩,⟨true,1245294⟩⟩,
    ⟨⟨false,4831⟩,⟨false,4852⟩⟩, ⟨⟨false,1864⟩,⟨false,1872⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1811225482570⟩,⟨false,1811819759201⟩⟩, [
        ⟨⟨false,1799855151394⟩,⟨false,1800454873932⟩⟩,
        ⟨⟨true,201925136925⟩,⟨true,201764384930⟩⟩,
        ⟨⟨false,22648957868⟩,⟨false,22677732120⟩⟩, ⟨⟨true,2550380962⟩,⟨true,2545914269⟩⟩,
        ⟨⟨false,286566423⟩,⟨false,287210893⟩⟩, ⟨⟨true,32387739⟩,⟨true,32298768⟩⟩,
        ⟨⟨false,3645160⟩,⟨false,3657111⟩⟩, ⟨⟨true,413500⟩,⟨true,411905⟩⟩,
        ⟨⟨false,46592⟩,⟨false,46824⟩⟩, ⟨⟨true,5329⟩,⟨true,5258⟩⟩,
        ⟨⟨false,574⟩,⟨false,626⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1811225482570⟩,⟨false,1811819759201⟩⟩,
        ⟨⟨true,203203265269⟩,⟨true,203042506400⟩⟩,
        ⟨⟨false,22792823531⟩,⟨false,22821669698⟩⟩, ⟨⟨true,2566612419⟩,⟨true,2562129441⟩⟩,
        ⟨⟨false,288396451⟩,⟨false,289043702⟩⟩, ⟨⟨true,32594969⟩,⟨true,32505568⟩⟩,
        ⟨⟨false,3668564⟩,⟨false,3680572⟩⟩, ⟨⟨true,416162⟩,⟨true,414557⟩⟩,
        ⟨⟨false,46893⟩,⟨false,47129⟩⟩, ⟨⟨true,5364⟩,⟨true,5293⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3131633750190⟩,⟨false,3132611166489⟩⟩, [
        ⟨⟨false,3113973870264⟩,⟨false,3114960697979⟩⟩,
        ⟨⟨true,330265717413⟩,⟨true,329998967513⟩⟩,
        ⟨⟨false,35185290048⟩,⟨false,35231263338⟩⟩, ⟨⟨true,3780536553⟩,⟨true,3773699315⟩⟩,
        ⟨⟨false,407028635⟩,⟨false,407974662⟩⟩, ⟨⟨true,44264143⟩,⟨true,44138561⟩⟩,
        ⟨⟨false,4810853⟩,⟨false,4827143⟩⟩, ⟨⟨true,528981⟩,⟨true,526854⟩⟩,
        ⟨⟨false,57929⟩,⟨false,58259⟩⟩, ⟨⟨true,6483⟩,⟨true,6357⟩⟩,
        ⟨⟨false,663⟩,⟨false,763⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3131633750190⟩,⟨false,3132611166489⟩⟩,
        ⟨⟨true,332159793523⟩,⟨true,331893080392⟩⟩,
        ⟨⟨false,35389593221⟩,⟨false,35435668762⟩⟩, ⟨⟨true,3802714711⟩,⟨true,3795854725⟩⟩,
        ⟨⟨false,409443521⟩,⟨false,410393322⟩⟩, ⟨⟨true,44529189⟩,⟨true,44403045⟩⟩,
        ⟨⟨false,4839957⟩,⟨false,4856317⟩⟩, ⟨⟨true,532206⟩,⟨true,530070⟩⟩,
        ⟨⟨false,58285⟩,⟨false,58617⟩⟩, ⟨⟨true,6522⟩,⟨true,6399⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4086259329202⟩,⟨false,4087477573368⟩⟩, [
        ⟨⟨false,4065305066585⟩,⟨false,4066535429273⟩⟩,
        ⟨⟨true,409290340687⟩,⟨true,408954017085⟩⟩,
        ⟨⟨false,41754855266⟩,⟨false,41810843619⟩⟩, ⟨⟨true,4329742484⟩,⟨true,4321707267⟩⟩,
        ⟨⟨false,452854688⟩,⟨false,453932086⟩⟩, ⟨⟨true,48119282⟩,⟨true,47979979⟩⟩,
        ⟨⟨false,5133613⟩,⟨false,5151323⟩⟩, ⟨⟨true,556317⟩,⟨true,554025⟩⟩,
        ⟨⟨false,60199⟩,⟨false,60591⟩⟩, ⟨⟨true,6703⟩,⟨true,6527⟩⟩,
        ⟨⟨false,655⟩,⟨false,804⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4086259329202⟩,⟨false,4087477573368⟩⟩,
        ⟨⟨true,411459179999⟩,⟨true,411122936649⟩⟩,
        ⟨⟨false,41982138762⟩,⟨false,42038241383⟩⟩, ⟨⟨true,4353849366⟩,⟨true,4345789048⟩⟩,
        ⟨⟨false,455431442⟩,⟨false,456512923⟩⟩, ⟨⟨true,48398000⟩,⟨true,48258089⟩⟩,
        ⟨⟨false,5163867⟩,⟨false,5181651⟩⟩, ⟨⟨true,559640⟩,⟨true,557340⟩⟩,
        ⟨⟨false,60564⟩,⟨false,60957⟩⟩, ⟨⟨true,6742⟩,⟨true,6571⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4770717662315⟩,⟨false,4772082674006⟩⟩, [
        ⟨⟨false,4748158709109⟩,⟨false,4749537569823⟩⟩,
        ⟨⟨true,456000040259⟩,⟨true,455618127918⟩⟩,
        ⟨⟨false,44955868533⟩,⟨false,45017498160⟩⟩, ⟨⟨true,4550709075⟩,⟨true,4542106559⟩⟩,
        ⟨⟨false,468085167⟩,⟨false,469214560⟩⟩, ⟨⟨true,49180038⟩,⟨true,49036187⟩⟩,
        ⟨⟨false,5207096⟩,⟨false,5225219⟩⟩, ⟨⟨true,561503⟩,⟨true,559134⟩⟩,
        ⟨⟨false,60534⟩,⟨false,60978⟩⟩, ⟨⟨true,6752⟩,⟨true,6528⟩⟩,
        ⟨⟨false,639⟩,⟨false,836⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4770717662315⟩,⟨false,4772082674006⟩⟩,
        ⟨⟨true,458279338894⟩,⟨true,457897535796⟩⟩,
        ⟨⟨false,45190787267⟩,⟨false,45252535583⟩⟩, ⟨⟨true,4575346224⟩,⟨true,4566717839⟩⟩,
        ⟨⟨false,470698768⟩,⟨false,471832328⟩⟩, ⟨⟨true,49461339⟩,⟨true,49316870⟩⟩,
        ⟨⟨false,5237531⟩,⟨false,5255729⟩⟩, ⟨⟨true,564838⟩,⟨true,562462⟩⟩,
        ⟨⟨false,60901⟩,⟨false,61345⟩⟩, ⟨⟨true,6791⟩,⟨true,6572⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5257405035709⟩,⟨false,5258856010786⟩⟩, [
        ⟨⟨false,5234141558762⟩,⟨false,5235607404879⟩⟩,
        ⟨⟨true,482083697520⟩,⟨true,481671892207⟩⟩,
        ⟨⟨false,46361335671⟩,⟨false,46425994829⟩⟩, ⟨⟨true,4627230833⟩,⟨true,4618383917⟩⟩,
        ⟨⟨false,472249087⟩,⟨false,473396383⟩⟩, ⟨⟨true,49409876⟩,⟨true,49264752⟩⟩,
        ⟨⟨false,5219694⟩,⟨false,5237934⟩⟩, ⟨⟨true,562232⟩,⟨true,559809⟩⟩,
        ⟨⟨false,60549⟩,⟨false,61041⟩⟩, ⟨⟨true,6784⟩,⟨true,6512⟩⟩,
        ⟨⟨false,623⟩,⟨false,868⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5257405035709⟩,⟨false,5258856010786⟩⟩,
        ⟨⟨true,484401217087⟩,⟨true,483989535970⟩⟩,
        ⟨⟨false,46598341684⟩,⟨false,46663121003⟩⟩, ⟨⟨true,4651982776⟩,⟨true,4643109779⟩⟩,
        ⟨⟨false,474869012⟩,⟨false,476020496⟩⟩, ⟨⟨true,49691528⟩,⟨true,49545784⟩⟩,
        ⟨⟨false,5250148⟩,⟨false,5268466⟩⟩, ⟨⟨true,565568⟩,⟨true,563139⟩⟩,
        ⟨⟨false,60916⟩,⟨false,61408⟩⟩, ⟨⟨true,6823⟩,⟨true,6556⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5600601067462⟩,⟨false,5602099704710⟩⟩, [
        ⟨⟨false,5577075400005⟩,⟨false,5578589448683⟩⟩,
        ⟨⟨true,495414461790⟩,⟨true,494982979018⟩⟩,
        ⟨⟨false,46884213299⟩,⟨false,46950380169⟩⟩, ⟨⟨true,4648095242⟩,⟨true,4639157806⟩⟩,
        ⟨⟨false,473083271⟩,⟨false,474235514⟩⟩, ⟨⟨true,49443978⟩,⟨true,49298568⟩⟩,
        ⟨⟨false,5221055⟩,⟨false,5239353⟩⟩, ⟨⟨true,562314⟩,⟨true,559841⟩⟩,
        ⟨⟨false,60533⟩,⟨false,61073⟩⟩, ⟨⟨true,6816⟩,⟨true,6496⟩⟩,
        ⟨⟨false,607⟩,⟨false,900⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5600601067462⟩,⟨false,5602099704710⟩⟩,
        ⟨⟨true,497742392276⟩,⟨true,497311039469⟩⟩,
        ⟨⟨false,47121637601⟩,⟨false,47187925058⟩⟩, ⟨⟨true,4672864196⟩,⟨true,4663900633⟩⟩,
        ⟨⟨false,475703891⟩,⟨false,476860324⟩⟩, ⟨⟨true,49725657⟩,⟨true,49579630⟩⟩,
        ⟨⟨false,5251511⟩,⟨false,5269889⟩⟩, ⟨⟨true,565651⟩,⟨true,563171⟩⟩,
        ⟨⟨false,60900⟩,⟨false,61440⟩⟩, ⟨⟨true,6855⟩,⟨true,6540⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5840607869537⟩,⟨false,5842130788757⟩⟩, [
        ⟨⟨false,5817010896679⟩,⟨false,5818549461772⟩⟩,
        ⟨⟨true,501174428559⟩,⟨true,500729899033⟩⟩,
        ⟨⟨false,47026242059⟩,⟨false,47093056956⟩⟩, ⟨⟨true,4651729647⟩,⟨true,4642766993⟩⟩,
        ⟨⟨false,473177206⟩,⟨false,474330383⟩⟩, ⟨⟨true,49446525⟩,⟨true,49301042⟩⟩,
        ⟨⟨false,5221098⟩,⟨false,5239445⟩⟩, ⟨⟨true,562346⟩,⟨true,559825⟩⟩,
        ⟨⟨false,60517⟩,⟨false,61105⟩⟩, ⟨⟨true,6848⟩,⟨true,6480⟩⟩,
        ⟨⟨false,591⟩,⟨false,932⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5840607869537⟩,⟨false,5842130788757⟩⟩,
        ⟨⟨true,503504169599⟩,⟨true,503059771337⟩⟩,
        ⟨⟨false,47263713524⟩,⟨false,47330649100⟩⟩, ⟨⟨true,4676499857⟩,⟨true,4667511075⟩⟩,
        ⟨⟨false,475797861⟩,⟨false,476955225⟩⟩, ⟨⟨true,49728205⟩,⟨true,49582108⟩⟩,
        ⟨⟨false,5251554⟩,⟨false,5269981⟩⟩, ⟨⟨true,565683⟩,⟨true,563155⟩⟩,
        ⟨⟨false,60884⟩,⟨false,61472⟩⟩, ⟨⟨true,6887⟩,⟨true,6524⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6007061762324⟩,⟨false,6008595253638⟩⟩, [
        ⟨⟨false,5983456411472⟩,⟨false,5985005603885⟩⟩,
        ⟨⟨true,502684639866⟩,⟨true,502231371121⟩⟩,
        ⟨⟨false,47042850841⟩,⟨false,47109848413⟩⟩, ⟨⟨true,4651936365⟩,⟨true,4642970341⟩⟩,
        ⟨⟨false,473179825⟩,⟨false,474333099⟩⟩, ⟨⟨true,49446588⟩,⟨true,49301057⟩⟩,
        ⟨⟨false,5221082⟩,⟨false,5239477⟩⟩, ⟨⟨true,562378⟩,⟨true,559809⟩⟩,
        ⟨⟨false,60501⟩,⟨false,61137⟩⟩, ⟨⟨true,6880⟩,⟨true,6464⟩⟩,
        ⟨⟨false,575⟩,⟨false,964⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6007061762324⟩,⟨false,6008595253638⟩⟩,
        ⟨⟨true,505014483433⟩,⟨true,504561345939⟩⟩,
        ⟨⟨false,47280323635⟩,⟨false,47347441896⟩⟩, ⟨⟨true,4676706591⟩,⟨true,4667714441⟩⟩,
        ⟨⟨false,475800480⟩,⟨false,476957942⟩⟩, ⟨⟨true,49728268⟩,⟨true,49582123⟩⟩,
        ⟨⟨false,5251538⟩,⟨false,5270013⟩⟩, ⟨⟨true,565715⟩,⟨true,563139⟩⟩,
        ⟨⟨false,60868⟩,⟨false,61504⟩⟩, ⟨⟨true,6919⟩,⟨true,6508⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6121545918423⟩,⟨false,6123086639217⟩⟩, [
        ⟨⟨false,6097937458659⟩,⟨false,6099493908279⟩⟩,
        ⟨⟨true,502006243810⟩,⟨true,501547035923⟩⟩,
        ⟨⟨false,47049000890⟩,⟨false,47116078253⟩⟩, ⟨⟨true,4651873489⟩,⟨true,4642906257⟩⟩,
        ⟨⟨false,473180495⟩,⟨false,474333830⟩⟩, ⟨⟨true,49446601⟩,⟨true,49301022⟩⟩,
        ⟨⟨false,5221066⟩,⟨false,5239509⟩⟩, ⟨⟨true,562395⟩,⟨true,559778⟩⟩,
        ⟨⟨false,60485⟩,⟨false,61169⟩⟩, ⟨⟨true,6897⟩,⟨true,6433⟩⟩,
        ⟨⟨false,559⟩,⟨false,996⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6121545918423⟩,⟨false,6123086639217⟩⟩,
        ⟨⟨true,504336055500⟩,⟨true,503876979139⟩⟩,
        ⟨⟨false,47286474033⟩,⟨false,47353672085⟩⟩, ⟨⟨true,4676643712⟩,⟨true,4667650352⟩⟩,
        ⟨⟨false,475801150⟩,⟨false,476958673⟩⟩, ⟨⟨true,49728281⟩,⟨true,49582088⟩⟩,
        ⟨⟨false,5251522⟩,⟨false,5270045⟩⟩, ⟨⟨true,565732⟩,⟨true,563108⟩⟩,
        ⟨⟨false,60852⟩,⟨false,61536⟩⟩, ⟨⟨true,6936⟩,⟨true,6477⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6199632558210⟩,⟨false,6201181491830⟩⟩, [
        ⟨⟨false,6176006080628⟩,⟨false,6177570821237⟩⟩,
        ⟨⟨true,500367471491⟩,⟨true,499904162869⟩⟩,
        ⟨⟨false,47084871840⟩,⟨false,47152112633⟩⟩, ⟨⟨true,4651058162⟩,⟨true,4642085220⟩⟩,
        ⟨⟨false,473199636⟩,⟨false,474353180⟩⟩, ⟨⟨true,49446160⟩,⟨true,49300530⟩⟩,
        ⟨⟨false,5221056⟩,⟨false,5239547⟩⟩, ⟨⟨true,562411⟩,⟨true,559746⟩⟩,
        ⟨⟨false,60469⟩,⟨false,61201⟩⟩, ⟨⟨true,6913⟩,⟨true,6401⟩⟩,
        ⟨⟨false,543⟩,⟨false,1028⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6199632558210⟩,⟨false,6201181491830⟩⟩,
        ⟨⟨true,502696873516⟩,⟨true,502233697460⟩⟩,
        ⟨⟨false,47322354608⟩,⟨false,47389716088⟩⟩, ⟨⟨true,4675828154⟩,⟨true,4666829082⟩⟩,
        ⟨⟨false,475820297⟩,⟨false,476978029⟩⟩, ⟨⟨true,49727840⟩,⟨true,49581596⟩⟩,
        ⟨⟨false,5251512⟩,⟨false,5270083⟩⟩, ⟨⟨true,565748⟩,⟨true,563076⟩⟩,
        ⟨⟨false,60836⟩,⟨false,61568⟩⟩, ⟨⟨true,6952⟩,⟨true,6445⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6252452404894⟩,⟨false,6254009130144⟩⟩, [
        ⟨⟨false,6228790880908⟩,⟨false,6230363504087⟩⟩,
        ⟨⟨true,498460719996⟩,⟨true,497994542790⟩⟩,
        ⟨⟨false,47154751068⟩,⟨false,47222188102⟩⟩, ⟨⟨true,4648461021⟩,⟨true,4639477381⟩⟩,
        ⟨⟨false,473297442⟩,⟨false,474451570⟩⟩, ⟨⟨true,49442452⟩,⟨true,49296748⟩⟩,
        ⟨⟨false,5221177⟩,⟨false,5239716⟩⟩, ⟨⟨true,562427⟩,⟨true,559714⟩⟩,
        ⟨⟨false,60453⟩,⟨false,61233⟩⟩, ⟨⟨true,6929⟩,⟨true,6369⟩⟩,
        ⟨⟨false,527⟩,⟨false,1060⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6252452404894⟩,⟨false,6254009130144⟩⟩,
        ⟨⟨true,500788819478⟩,⟨true,500322776505⟩⟩,
        ⟨⟨false,47392282912⟩,⟨false,47459840618⟩⟩, ⟨⟨true,4673229145⟩,⟨true,4664219369⟩⟩,
        ⟨⟨false,475918174⟩,⟨false,477076492⟩⟩, ⟨⟨true,49724130⟩,⟨true,49577812⟩⟩,
        ⟨⟨false,5251633⟩,⟨false,5270252⟩⟩, ⟨⟨true,565764⟩,⟨true,563044⟩⟩,
        ⟨⟨false,60820⟩,⟨false,61600⟩⟩, ⟨⟨true,6968⟩,⟨true,6413⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6287885296117⟩,⟨false,6289448759314⟩⟩, [
        ⟨⟨false,6264176713165⟩,⟨false,6265756158249⟩⟩,
        ⟨⟨true,496644711302⟩,⟨true,496176504754⟩⟩,
        ⟨⟨false,47248623446⟩,⟨false,47316255259⟩⟩, ⟨⟨true,4643573615⟩,⟨true,4634575428⟩⟩,
        ⟨⟨false,473553675⟩,⟨false,474708839⟩⟩, ⟨⟨true,49428946⟩,⟨true,49283131⟩⟩,
        ⟨⟨false,5221874⟩,⟨false,5240462⟩⟩, ⟨⟨true,562412⟩,⟨true,559651⟩⟩,
        ⟨⟨false,60437⟩,⟨false,61265⟩⟩, ⟨⟨true,6945⟩,⟨true,6337⟩⟩,
        ⟨⟨false,511⟩,⟨false,1092⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6287885296117⟩,⟨false,6289448759314⟩⟩,
        ⟨⟨true,498970360789⟩,⟨true,498502290398⟩⟩,
        ⟨⟨false,47486283754⟩,⟨false,47554036242⟩⟩, ⟨⟨true,4668334956⟩,⟨true,4659310627⟩⟩,
        ⟨⟨false,476174768⟩,⟨false,477334123⟩⟩, ⟨⟨true,49710606⟩,⟨true,49564178⟩⟩,
        ⟨⟨false,5252330⟩,⟨false,5271000⟩⟩, ⟨⟨true,565749⟩,⟨true,562981⟩⟩,
        ⟨⟨false,60804⟩,⟨false,61632⟩⟩, ⟨⟨true,6984⟩,⟨true,6381⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6311457766457⟩,⟨false,6313026724835⟩⟩, [
        ⟨⟨false,6287696687032⟩,⟨false,6289281695946⟩⟩,
        ⟨⟨true,495078703571⟩,⟨true,494609049196⟩⟩,
        ⟨⟨false,47353340977⟩,⟨false,47421148621⟩⟩, ⟨⟨true,4636540810⟩,⟨true,4627525745⟩⟩,
        ⟨⟨false,474028010⟩,⟨false,475184680⟩⟩, ⟨⟨true,49396837⟩,⟨true,49250855⟩⟩,
        ⟨⟨false,5224036⟩,⟨false,5242680⟩⟩, ⟨⟨true,562287⟩,⟨true,559476⟩⟩,
        ⟨⟨false,60423⟩,⟨false,61299⟩⟩, ⟨⟨true,6961⟩,⟨true,6305⟩⟩,
        ⟨⟨false,495⟩,⟨false,1124⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6311457766457⟩,⟨false,6313026724835⟩⟩,
        ⟨⟨true,497400827501⟩,⟨true,496931311102⟩⟩,
        ⟨⟨false,47591239082⟩,⟨false,47659167443⟩⟩, ⟨⟨true,4661286044⟩,⟨true,4652244822⟩⟩,
        ⟨⟨false,476650200⟩,⟨false,477811063⟩⟩, ⟨⟨true,49678425⟩,⟨true,49531827⟩⟩,
        ⟨⟨false,5254496⟩,⟨false,5273227⟩⟩, ⟨⟨true,565623⟩,⟨true,562806⟩⟩,
        ⟨⟨false,60790⟩,⟨false,61666⟩⟩, ⟨⟨true,7000⟩,⟨true,6349⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6327009995958⟩,⟨false,6328583252760⟩⟩, [
        ⟨⟨false,6303196622303⟩,⟨false,6304785981246⟩⟩,
        ⟨⟨true,493809142812⟩,⟨true,493338440070⟩⟩,
        ⟨⟨false,47457624871⟩,⟨false,47525582707⟩⟩, ⟨⟨true,4627949919⟩,⟨true,4618917320⟩⟩,
        ⟨⟨false,474737759⟩,⟨false,475896313⟩⟩, ⟨⟨true,49338055⟩,⟨true,49191836⟩⟩,
        ⟨⟨false,5228899⟩,⟨false,5247609⟩⟩, ⟨⟨true,561903⟩,⟨true,559042⟩⟩,
        ⟨⟨false,60433⟩,⟨false,61357⟩⟩, ⟨⟨true,6977⟩,⟨true,6273⟩⟩,
        ⟨⟨false,479⟩,⟨false,1156⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6327009995958⟩,⟨false,6328583252760⟩⟩,
        ⟨⟨true,496126958697⟩,⟨true,495656395625⟩⟩,
        ⟨⟨false,47695878894⟩,⟨false,47763957526⟩⟩, ⟨⟨true,4652665658⟩,⟨true,4643606888⟩⟩,
        ⟨⟨false,477362402⟩,⟨false,478525154⟩⟩, ⟨⟨true,49619438⟩,⟨true,49472604⟩⟩,
        ⟨⟨false,5259376⟩,⟨false,5278172⟩⟩, ⟨⟨true,565237⟩,⟨true,562370⟩⟩,
        ⟨⟨false,60800⟩,⟨false,61725⟩⟩, ⟨⟨true,7016⟩,⟨true,6317⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6337185812424⟩,⟨false,6338762325130⟩⟩, [
        ⟨⟨false,6313324240481⟩,⟨false,6314916891538⟩⟩,
        ⟨⟨true,492823771683⟩,⟨true,492352296357⟩⟩,
        ⟨⟨false,47553693068⟩,⟨false,47621774595⟩⟩, ⟨⟨true,4618564484⟩,⟨true,4609514964⟩⟩,
        ⟨⟨false,475656569⟩,⟨false,476817251⟩⟩, ⟨⟨true,49247942⟩,⟨true,49101424⟩⟩,
        ⟨⟨false,5237736⟩,⟨false,5256522⟩⟩, ⟨⟨true,561054⟩,⟨true,558142⟩⟩,
        ⟨⟨false,60494⟩,⟨false,61467⟩⟩, ⟨⟨true,6993⟩,⟨true,6241⟩⟩,
        ⟨⟨false,463⟩,⟨false,1188⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6337185812424⟩,⟨false,6338762325130⟩⟩,
        ⟨⟨true,495136878703⟩,⟨true,494665544286⟩⟩,
        ⟨⟨false,47792408070⟩,⟨false,47860610530⟩⟩, ⟨⟨true,4643235001⟩,⟨true,4634159276⟩⟩,
        ⟨⟨false,478285656⟩,⟨false,479450542⟩⟩, ⟨⟨true,49528888⟩,⟨true,49381756⟩⟩,
        ⟨⟨false,5268254⟩,⟨false,5287129⟩⟩, ⟨⟨true,564384⟩,⟨true,561467⟩⟩,
        ⟨⟨false,60862⟩,⟨false,61836⟩⟩, ⟨⟨true,7032⟩,⟨true,6285⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6343788715525⟩,⟨false,6345367630723⟩⟩, [
        ⟨⟨false,6319885208419⟩,⟨false,6321480285724⟩⟩,
        ⟨⟨true,492084051148⟩,⟨true,491612008985⟩⟩,
        ⟨⟨false,47637221738⟩,⟨false,47705402378⟩⟩, ⟨⟨true,4609117985⟩,⟨true,4600052991⟩⟩,
        ⟨⟨false,476726548⟩,⟨false,477889489⟩⟩, ⟨⟨true,49126576⟩,⟨true,48979712⟩⟩,
        ⟨⟨false,5251504⟩,⟨false,5270377⟩⟩, ⟨⟨true,559510⟩,⟨true,556541⟩⟩,
        ⟨⟨false,60648⟩,⟨false,61670⟩⟩, ⟨⟨true,6997⟩,⟨true,6197⟩⟩,
        ⟨⟨false,447⟩,⟨false,1220⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6343788715525⟩,⟨false,6345367630723⟩⟩,
        ⟨⟨true,494392415474⟩,⟨true,493920514920⟩⟩,
        ⟨⟨false,47876473937⟩,⟨false,47944775683⟩⟩, ⟨⟨true,4633727560⟩,⟨true,4624636310⟩⟩,
        ⟨⟨false,479362560⟩,⟨false,480529714⟩⟩, ⟨⟨true,49406739⟩,⟨true,49259257⟩⟩,
        ⟨⟨false,5282112⟩,⟨false,5301075⟩⟩, ⟨⟨true,562828⟩,⟨true,559859⟩⟩,
        ⟨⟨false,61018⟩,⟨false,62040⟩⟩, ⟨⟨true,7035⟩,⟨true,6240⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5337230136380⟩,⟨false,5343658885552⟩⟩, [
        ⟨⟨false,5304723473693⟩,⟨false,5311156690742⟩⟩,
        ⟨⟨true,586700400398⟩,⟨true,585546611665⟩⟩,
        ⟨⟨false,64720981526⟩,⟨false,64898237354⟩⟩, ⟨⟨true,7188410568⟩,⟨true,7163211626⟩⟩,
        ⟨⟨false,793858038⟩,⟨false,797277785⟩⟩, ⟨⟨true,88543336⟩,⟨true,88093270⟩⟩,
        ⟨⟨false,9788106⟩,⟨false,9846092⟩⟩, ⟨⟨true,1096301⟩,⟨true,1088922⟩⟩,
        ⟨⟨false,121276⟩,⟨false,122235⟩⟩, ⟨⟨true,13664⟩,⟨true,13506⟩⟩,
        ⟨⟨false,1485⟩,⟨false,1550⟩⟩, ⟨⟨true,197⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5337230136380⟩,⟨false,5343658885552⟩⟩,
        ⟨⟨true,590300514891⟩,⟨true,589144423811⟩⟩,
        ⟨⟨false,65119709757⟩,⟨false,65297534912⟩⟩, ⟨⟨true,7232755730⟩,⟨true,7207458284⟩⟩,
        ⟨⟨false,798774362⟩,⟨false,802209035⟩⟩, ⟨⟨true,89092399⟩,⟨true,88640226⟩⟩,
        ⟨⟨false,9849031⟩,⟨false,9907304⟩⟩, ⟨⟨true,1103132⟩,⟨true,1095715⟩⟩,
        ⟨⟨false,122034⟩,⟨false,122998⟩⟩, ⟨⟨true,13747⟩,⟨true,13591⟩⟩,
        ⟨⟨false,1495⟩,⟨false,1561⟩⟩, ⟨⟨true,199⟩,⟨true,142⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8712142969354⟩,⟨false,8722135826060⟩⟩, [
        ⟨⟨false,8664008755307⟩,⟨false,8674012174693⟩⟩,
        ⟨⟨true,910419424946⟩,⟨true,908655599124⟩⟩,
        ⟨⟨false,95854637599⟩,⟨false,96116796286⟩⟩, ⟨⟨true,10204418869⟩,⟨true,10168461070⟩⟩,
        ⟨⟨false,1084453707⟩,⟨false,1089165789⟩⟩, ⟨⟨true,116841081⟩,⟨true,116240997⟩⟩,
        ⟨⟨false,12519143⟩,⟨false,12594163⟩⟩, ⟨⟨true,1363632⟩,⟨true,1354324⟩⟩,
        ⟨⟨false,147096⟩,⟨false,148298⟩⟩, ⟨⟨true,16230⟩,⟨true,16000⟩⟩,
        ⟨⟨false,1705⟩,⟨false,1825⟩⟩, ⟨⟨true,246⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8712142969354⟩,⟨false,8722135826060⟩⟩,
        ⟨⟨true,915528733243⟩,⟨true,913761908965⟩⟩,
        ⟨⟨false,96399232692⟩,⟨false,96662154216⟩⟩, ⟨⟨true,10262924293⟩,⟨true,10226836824⟩⟩,
        ⟨⟨false,1090740928⟩,⟨false,1095472187⟩⟩, ⟨⟨true,117523910⟩,⟨true,116921183⟩⟩,
        ⟨⟨false,12593034⟩,⟨false,12668406⟩⟩, ⟨⟨true,1371735⟩,⟨true,1362383⟩⟩,
        ⟨⟨false,147976⟩,⟨false,149184⟩⟩, ⟨⟨true,16324⟩,⟨true,16098⟩⟩,
        ⟨⟨false,1715⟩,⟨false,1837⟩⟩, ⟨⟨true,248⟩,⟨true,140⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10827822698267⟩,⟨false,10839735913342⟩⟩, [
        ⟨⟨false,10772574349044⟩,⟨false,10784502976356⟩⟩,
        ⟨⟨true,1083432100306⟩,⟨true,1081351954795⟩⟩,
        ⟨⟨false,110034279861⟩,⟨false,110335699038⟩⟩,
        ⟨⟨true,11375887910⟩,⟨true,11335582920⟩⟩, ⟨⟨false,1180751406⟩,⟨false,1185916076⟩⟩,
        ⟨⟨true,124850642⟩,⟨true,124205180⟩⟩, ⟨⟨false,13179317⟩,⟨false,13258801⟩⟩,
        ⟨⟨true,1418922⟩,⟨true,1409158⟩⟩, ⟨⟨false,151639⟩,⟨false,152927⟩⟩,
        ⟨⟨true,16640⟩,⟨true,16355⟩⟩, ⟨⟨false,1710⟩,⟨false,1882⟩⟩, ⟨⟨true,278⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10827822698267⟩,⟨false,10839735913342⟩⟩,
        ⟨⟨true,1089127135045⟩,⟨true,1087043830940⟩⟩,
        ⟨⟨false,110627189618⟩,⟨false,110929431878⟩⟩,
        ⟨⟨true,11438398121⟩,⟨true,11397954519⟩⟩, ⟨⟨false,1187369869⟩,⟨false,1192554789⟩⟩,
        ⟨⟨true,125561110⟩,⟨true,124912885⟩⟩, ⟨⟨false,13255501⟩,⟨false,13335344⟩⟩,
        ⟨⟨true,1427219⟩,⟨true,1417407⟩⟩, ⟨⟨false,152535⟩,⟨false,153828⟩⟩,
        ⟨⟨true,16737⟩,⟨true,16455⟩⟩, ⟨⟨false,1720⟩,⟨false,1894⟩⟩, ⟨⟨true,280⟩,⟨true,124⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12142678182629⟩,⟨false,12155589859895⟩⟩, [
        ⟨⟨false,12084417397417⟩,⟨false,12097347627766⟩⟩,
        ⟨⟨true,1172192072542⟩,⟨true,1169950604135⟩⟩,
        ⟨⟨false,116040294508⟩,⟨false,116359157931⟩⟩,
        ⟨⟨true,11786153606⟩,⟨true,11744208076⟩⟩, ⟨⟨false,1208651307⟩,⟨false,1213959744⟩⟩,
        ⟨⟨true,126774234⟩,⟨true,126116661⟩⟩, ⟨⟨false,13310700⟩,⟨false,13391201⟩⟩,
        ⟨⟨true,1428083⟩,⟨true,1418200⟩⟩, ⟨⟨false,152243⟩,⟨false,153585⟩⟩,
        ⟨⟨true,16709⟩,⟨true,16374⟩⟩, ⟨⟨false,1694⟩,⟨false,1914⟩⟩, ⟨⟨true,310⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12142678182629⟩,⟨false,12155589859895⟩⟩,
        ⟨⟨true,1178092076584⟩,⟨true,1175847435496⟩⟩,
        ⟨⟨false,116647198183⟩,⟨false,116966901564⟩⟩,
        ⟨⟨true,11849624859⟩,⟨true,11807538443⟩⟩, ⟨⟨false,1215335676⟩,⟨false,1220664600⟩⟩,
        ⟨⟨true,127489267⟩,⟨true,126828914⟩⟩, ⟨⟨false,13387200⟩,⟨false,13468062⟩⟩,
        ⟨⟨true,1436398⟩,⟨true,1426471⟩⟩, ⟨⟨false,153140⟩,⟨false,154487⟩⟩,
        ⟨⟨true,16806⟩,⟨true,16474⟩⟩, ⟨⟨false,1704⟩,⟨false,1926⟩⟩, ⟨⟨true,312⟩,⟨true,108⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12952793513595⟩,⟨false,12966200278781⟩⟩, [
        ⟨⟨false,12893382188858⟩,⟨false,12906809250841⟩⟩,
        ⟨⟨true,1215221036705⟩,⟨true,1212898527182⟩⟩,
        ⟨⟨false,118334290235⟩,⟨false,118660494333⟩⟩,
        ⟨⟨true,11909967981⟩,⟨true,11867461189⟩⟩, ⟨⟨false,1215311095⟩,⟨false,1220659173⟩⟩,
        ⟨⟨true,127138729⟩,⟨true,126478450⟩⟩, ⟨⟨false,13330440⟩,⟨false,13411149⟩⟩,
        ⟨⟨true,1429201⟩,⟨true,1419261⟩⟩, ⟨⟨false,152280⟩,⟨false,153670⟩⟩,
        ⟨⟨true,16741⟩,⟨true,16358⟩⟩, ⟨⟨false,1678⟩,⟨false,1946⟩⟩, ⟨⟨true,342⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12952793513595⟩,⟨false,12966200278781⟩⟩,
        ⟨⟨true,1221182848105⟩,⟨true,1218857175513⟩⟩,
        ⟨⟨false,118944534111⟩,⟨false,119271582314⟩⟩,
        ⟨⟨true,11973621183⟩,⟨true,11930973021⟩⟩, ⟨⟨false,1222005372⟩,⟨false,1227373981⟩⟩,
        ⟨⟨true,127854308⟩,⟨true,127191244⟩⟩, ⟨⟨false,13406971⟩,⟨false,13488039⟩⟩,
        ⟨⟨true,1437517⟩,⟨true,1427535⟩⟩, ⟨⟨false,153177⟩,⟨false,154572⟩⟩,
        ⟨⟨true,16838⟩,⟨true,16458⟩⟩, ⟨⟨false,1688⟩,⟨false,1958⟩⟩, ⟨⟨true,344⟩,⟨true,92⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13447623956444⟩,⟨false,13461259811299⟩⟩, [
        ⟨⟨false,13387839470188⟩,⟨false,13401496449121⟩⟩,
        ⟨⟨true,1234327630317⟩,⟨true,1231964758012⟩⟩,
        ⟨⟨false,119078066274⟩,⟨false,119407123876⟩⟩,
        ⟨⟨true,11939468550⟩,⟨true,11896796746⟩⟩, ⟨⟨false,1216480083⟩,⟨false,1221836937⟩⟩,
        ⟨⟨true,127186216⟩,⟨true,126525464⟩⟩, ⟨⟨false,13332324⟩,⟨false,13413101⟩⟩,
        ⟨⟨true,1429303⟩,⟨true,1419314⟩⟩, ⟨⟨false,152264⟩,⟨false,153702⟩⟩,
        ⟨⟨true,16773⟩,⟨true,16342⟩⟩, ⟨⟨false,1662⟩,⟨false,1978⟩⟩, ⟨⟨true,374⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13447623956444⟩,⟨false,13461259811299⟩⟩,
        ⟨⟨true,1240304153652⟩,⟨true,1237938124205⟩⟩,
        ⟨⟨false,119688896641⟩,⟨false,120018799212⟩⟩,
        ⟨⟨true,12003145424⟩,⟨true,11960332173⟩⟩, ⟨⟨false,1223175319⟩,⟨false,1228552707⟩⟩,
        ⟨⟨true,127901836⟩,⟨true,127238297⟩⟩, ⟨⟨false,13408859⟩,⟨false,13489992⟩⟩,
        ⟨⟨true,1437619⟩,⟨true,1427588⟩⟩, ⟨⟨false,153161⟩,⟨false,154604⟩⟩,
        ⟨⟨true,16870⟩,⟨true,16442⟩⟩, ⟨⟨false,1672⟩,⟨false,1990⟩⟩, ⟨⟨true,376⟩,⟨true,76⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13747268724453⟩,⟨false,13760998928587⟩⟩, [
        ⟨⟨false,13687395302548⟩,⟨false,13701146942529⟩⟩,
        ⟨⟨true,1241521478088⟩,⟨true,1239138428025⟩⟩,
        ⟨⟨false,119255115733⟩,⟨false,119585135153⟩⟩,
        ⟨⟨true,11943992974⟩,⟨true,11901284449⟩⟩, ⟨⟨false,1216596468⟩,⟨false,1221954633⟩⟩,
        ⟨⟨true,127189356⟩,⟨true,126528522⟩⟩, ⟨⟨false,13332383⟩,⟨false,13413210⟩⟩,
        ⟨⟨true,1429335⟩,⟨true,1419298⟩⟩, ⟨⟨false,152248⟩,⟨false,153734⟩⟩,
        ⟨⟨true,16805⟩,⟨true,16326⟩⟩, ⟨⟨false,1646⟩,⟨false,2010⟩⟩, ⟨⟨true,406⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13747268724453⟩,⟨false,13760998928587⟩⟩,
        ⟨⟨true,1247500254121⟩,⟨true,1245114048333⟩⟩,
        ⟨⟨false,119866004562⟩,⟨false,120196869086⟩⟩,
        ⟨⟨true,12007671405⟩,⟨true,11964821422⟩⟩, ⟨⟨false,1223291743⟩,⟨false,1228670448⟩⟩,
        ⟨⟨true,127904977⟩,⟨true,127241355⟩⟩, ⟨⟨false,13408918⟩,⟨false,13490101⟩⟩,
        ⟨⟨true,1437651⟩,⟨true,1427572⟩⟩, ⟨⟨false,153145⟩,⟨false,154636⟩⟩,
        ⟨⟨true,16902⟩,⟨true,16426⟩⟩, ⟨⟨false,1656⟩,⟨false,2022⟩⟩, ⟨⟨true,408⟩,⟨true,60⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13927154869871⟩,⟨false,13940915087292⟩⟩, [
        ⟨⟨false,13867272064600⟩,⟨false,13881053781538⟩⟩,
        ⟨⟨true,1243196326341⟩,⟨true,1240802952679⟩⟩,
        ⟨⟨false,119273709020⟩,⟨false,119603946546⟩⟩,
        ⟨⟨true,11944225622⟩,⟨true,11901513067⟩⟩, ⟨⟨false,1216599420⟩,⟨false,1221957694⟩⟩,
        ⟨⟨true,127189424⟩,⟨true,126528541⟩⟩, ⟨⟨false,13332367⟩,⟨false,13413242⟩⟩,
        ⟨⟨true,1429367⟩,⟨true,1419282⟩⟩, ⟨⟨false,152232⟩,⟨false,153766⟩⟩,
        ⟨⟨true,16837⟩,⟨true,16310⟩⟩, ⟨⟨false,1630⟩,⟨false,2042⟩⟩, ⟨⟨true,438⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13927154869871⟩,⟨false,13940915087292⟩⟩,
        ⟨⟨true,1249175217704⟩,⟨true,1246778688299⟩⟩,
        ⟨⟨false,119884599345⟩,⟨false,120215681989⟩⟩,
        ⟨⟨true,12007904077⟩,⟨true,11965050059⟩⟩, ⟨⟨false,1223294696⟩,⟨false,1228673509⟩⟩,
        ⟨⟨true,127905045⟩,⟨true,127241374⟩⟩, ⟨⟨false,13408902⟩,⟨false,13490133⟩⟩,
        ⟨⟨true,1437683⟩,⟨true,1427556⟩⟩, ⟨⟨false,153129⟩,⟨false,154668⟩⟩,
        ⟨⟨true,16934⟩,⟨true,16410⟩⟩, ⟨⟨false,1640⟩,⟨false,2054⟩⟩, ⟨⟨true,440⟩,⟨true,44⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14034207997384⟩,⟨false,14047985077301⟩⟩, [
        ⟨⟨false,13974322598491⟩,⟨false,13988121204066⟩⟩,
        ⟨⟨true,1242610935609⟩,⟨true,1240211617536⟩⟩,
        ⟨⟨false,119278833533⟩,⟨false,119609144014⟩⟩,
        ⟨⟨true,11944175093⟩,⟨true,11901461482⟩⟩, ⟨⟨false,1216599936⟩,⟨false,1221958270⟩⟩,
        ⟨⟨true,127189439⟩,⟨true,126528506⟩⟩, ⟨⟨false,13332351⟩,⟨false,13413274⟩⟩,
        ⟨⟨true,1429384⟩,⟨true,1419251⟩⟩, ⟨⟨false,152216⟩,⟨false,153798⟩⟩,
        ⟨⟨true,16854⟩,⟨true,16279⟩⟩, ⟨⟨false,1614⟩,⟨false,2074⟩⟩, ⟨⟨true,455⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14034207997384⟩,⟨false,14047985077301⟩⟩,
        ⟨⟨true,1248589801325⟩,⟨true,1246187327746⟩⟩,
        ⟨⟨false,119889724128⟩,⟨false,120220879730⟩⟩,
        ⟨⟨true,12007853546⟩,⟨true,11964998472⟩⟩, ⟨⟨false,1223295212⟩,⟨false,1228674085⟩⟩,
        ⟨⟨true,127905060⟩,⟨true,127241339⟩⟩, ⟨⟨false,13408886⟩,⟨false,13490165⟩⟩,
        ⟨⟨true,1437700⟩,⟨true,1427525⟩⟩, ⟨⟨false,153113⟩,⟨false,154700⟩⟩,
        ⟨⟨true,16951⟩,⟨true,16379⟩⟩, ⟨⟨false,1624⟩,⟨false,2086⟩⟩, ⟨⟨true,457⟩,⟨true,13⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14097362650871⟩,⟨false,14111159672820⟩⟩, [
        ⟨⟨false,14037463560738⟩,⟨false,14051282176437⟩⟩,
        ⟨⟨true,1241327547899⟩,⟨true,1238924276663⟩⟩,
        ⟨⟨false,119306069574⟩,⟨false,119636529882⟩⟩,
        ⟨⟨true,11943573984⟩,⟨true,11900855457⟩⟩, ⟨⟨false,1216613652⟩,⟨false,1221972172⟩⟩,
        ⟨⟨true,127189140⟩,⟨true,126528156⟩⟩, ⟨⟨false,13332338⟩,⟨false,13413309⟩⟩,
        ⟨⟨true,1429400⟩,⟨true,1419219⟩⟩, ⟨⟨false,152200⟩,⟨false,153830⟩⟩,
        ⟨⟨true,16870⟩,⟨true,16247⟩⟩, ⟨⟨false,1598⟩,⟨false,2106⟩⟩, ⟨⟨true,471⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14097362650871⟩,⟨false,14111159672820⟩⟩,
        ⟨⟨true,1247306111397⟩,⟨true,1244899685446⟩⟩,
        ⟨⟨false,119916967069⟩,⟨false,120248272502⟩⟩,
        ⟨⟨true,12007252275⟩,⟨true,11964392284⟩⟩, ⟨⟨false,1223308933⟩,⟨false,1228687987⟩⟩,
        ⟨⟨true,127904761⟩,⟨true,127240989⟩⟩, ⟨⟨false,13408873⟩,⟨false,13490200⟩⟩,
        ⟨⟨true,1437716⟩,⟨true,1427493⟩⟩, ⟨⟨false,153097⟩,⟨false,154732⟩⟩,
        ⟨⟨true,16967⟩,⟨true,16347⟩⟩, ⟨⟨false,1608⟩,⟨false,2118⟩⟩, ⟨⟨true,473⟩,⟨false,19⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14134298757362⟩,⟨false,14148113454419⟩⟩, [
        ⟨⟨false,14074376291751⟩,⟨false,14088212651851⟩⟩,
        ⟨⟨true,1240025873842⟩,⟨true,1237619856911⟩⟩,
        ⟨⟨false,119352647797⟩,⟨false,119683283814⟩⟩,
        ⟨⟨true,11941883095⟩,⟨true,11899155537⟩⟩, ⟨⟨false,1216675869⟩,⟨false,1222034861⟩⟩,
        ⟨⟨true,127186841⟩,⟨true,126525791⟩⟩, ⟨⟨false,13332404⟩,⟨false,13413423⟩⟩,
        ⟨⟨true,1429416⟩,⟨true,1419187⟩⟩, ⟨⟨false,152184⟩,⟨false,153862⟩⟩,
        ⟨⟨true,16886⟩,⟨true,16215⟩⟩, ⟨⟨false,1582⟩,⟨false,2138⟩⟩, ⟨⟨true,487⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14134298757362⟩,⟨false,14148113454419⟩⟩,
        ⟨⟨true,1246003588829⟩,⟨true,1243594418221⟩⟩,
        ⟨⟨false,119963576527⟩,⟨false,120295057675⟩⟩,
        ⟨⟨true,12005560220⟩,⟨true,11962691199⟩⟩, ⟨⟨false,1223371194⟩,⟨false,1228750720⟩⟩,
        ⟨⟨true,127902462⟩,⟨true,127238624⟩⟩, ⟨⟨false,13408939⟩,⟨false,13490314⟩⟩,
        ⟨⟨true,1437732⟩,⟨true,1427461⟩⟩, ⟨⟨false,153081⟩,⟨false,154764⟩⟩,
        ⟨⟨true,16983⟩,⟨true,16315⟩⟩, ⟨⟨false,1592⟩,⟨false,2150⟩⟩, ⟨⟨true,489⟩,⟨false,51⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14155714672104⟩,⟨false,14169543199962⟩⟩, [
        ⟨⟨false,14095764885613⟩,⟨false,14109615130320⟩⟩,
        ⟨⟨true,1238950431112⟩,⟨true,1236542465045⟩⟩,
        ⟨⟨false,119407115628⟩,⟨false,119737920341⟩⟩,
        ⟨⟨true,11939104267⟩,⟨true,11896364683⟩⟩, ⟨⟨false,1216818643⟩,⟨false,1222178459⟩⟩,
        ⟨⟨true,127179476⟩,⟨true,126518327⟩⟩, ⟨⟨false,13332764⟩,⟨false,13413837⟩⟩,
        ⟨⟨true,1429420⟩,⟨true,1419143⟩⟩, ⟨⟨false,152168⟩,⟨false,153894⟩⟩,
        ⟨⟨true,16902⟩,⟨true,16183⟩⟩, ⟨⟨false,1566⟩,⟨false,2170⟩⟩, ⟨⟨true,503⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14155714672104⟩,⟨false,14169543199962⟩⟩,
        ⟨⟨true,1244926752301⟩,⟨true,1242515633463⟩⟩,
        ⟨⟨false,120018115982⟩,⟨false,120349765864⟩⟩,
        ⟨⟨true,12002777687⟩,⟨true,11959896632⟩⟩, ⟨⟨false,1223514161⟩,⟨false,1228894512⟩⟩,
        ⟨⟨true,127895089⟩,⟨true,127231152⟩⟩, ⟨⟨false,13409302⟩,⟨false,13490728⟩⟩,
        ⟨⟨true,1437736⟩,⟨true,1427417⟩⟩, ⟨⟨false,153065⟩,⟨false,154796⟩⟩,
        ⟨⟨true,16999⟩,⟨true,16283⟩⟩, ⟨⟨false,1576⟩,⟨false,2182⟩⟩, ⟨⟨true,505⟩,⟨false,83⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14168024781205⟩,⟨false,14181863374156⟩⟩, [
        ⟨⟨false,14108048546618⟩,⟨false,14121908891628⟩⟩,
        ⟨⟨true,1238147363329⟩,⟨true,1235737985292⟩⟩,
        ⟨⟨false,119459845234⟩,⟨false,119790797245⟩⟩,
        ⟨⟨true,11935626851⟩,⟨true,11892873961⟩⟩, ⟨⟨false,1217048959⟩,⟨false,1222409920⟩⟩,
        ⟨⟨true,127164177⟩,⟨true,126502893⟩⟩, ⟨⟨false,13333764⟩,⟨false,13414891⟩⟩,
        ⟨⟨true,1429375⟩,⟨true,1419050⟩⟩, ⟨⟨false,152152⟩,⟨false,153926⟩⟩,
        ⟨⟨true,16918⟩,⟨true,16151⟩⟩, ⟨⟨false,1550⟩,⟨false,2202⟩⟩, ⟨⟨true,519⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14168024781205⟩,⟨false,14181863374156⟩⟩,
        ⟨⟨true,1244121940274⟩,⟨true,1241709410050⟩⟩,
        ⟨⟨false,120070961118⟩,⟨false,120402758384⟩⟩,
        ⟨⟨true,11999292585⟩,⟨true,11956398213⟩⟩, ⟨⟨false,1223744990⟩,⟨false,1229126488⟩⟩,
        ⟨⟨true,127879755⟩,⟨true,127215683⟩⟩, ⟨⟨false,13410304⟩,⟨false,13491785⟩⟩,
        ⟨⟨true,1437691⟩,⟨true,1427324⟩⟩, ⟨⟨false,153049⟩,⟨false,154828⟩⟩,
        ⟨⟨true,17015⟩,⟨true,16251⟩⟩, ⟨⟨false,1560⟩,⟨false,2214⟩⟩, ⟨⟨true,521⟩,⟨false,115⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14175039769177⟩,⟨false,14188885334761⟩⟩, [
        ⟨⟨false,14115040707506⟩,⟨false,14128908044707⟩⟩,
        ⟨⟨true,1237584141791⟩,⟨true,1235173745887⟩⟩,
        ⟨⟨false,119505344150⟩,⟨false,119836417360⟩⟩,
        ⟨⟨true,11931940644⟩,⟨true,11889174599⟩⟩, ⟨⟨false,1217348466⟩,⟨false,1222710786⟩⟩,
        ⟨⟨true,127139793⟩,⟨true,126478330⟩⟩, ⟨⟨false,13335737⟩,⟨false,13416920⟩⟩,
        ⟨⟨true,1429237⟩,⟨true,1418862⟩⟩, ⟨⟨false,152140⟩,⟨false,153963⟩⟩,
        ⟨⟨true,16934⟩,⟨true,16119⟩⟩, ⟨⟨false,1534⟩,⟨false,2234⟩⟩, ⟨⟨true,535⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14175039769177⟩,⟨false,14188885334761⟩⟩,
        ⟨⟨true,1243556869277⟩,⟨true,1241143321203⟩⟩,
        ⟨⟨false,120116610308⟩,⟨false,120448528913⟩⟩,
        ⟨⟨true,11995594135⟩,⟨true,11952686581⟩⟩, ⟨⟨false,1224045500⟩,⟨false,1229428358⟩⟩,
        ⟨⟨true,127855288⟩,⟨true,127191040⟩⟩, ⟨⟨false,13412282⟩,⟨false,13493823⟩⟩,
        ⟨⟨true,1437553⟩,⟨true,1427136⟩⟩, ⟨⟨false,153038⟩,⟨false,154865⟩⟩,
        ⟨⟨true,17031⟩,⟨true,16219⟩⟩, ⟨⟨false,1544⟩,⟨false,2246⟩⟩, ⟨⟨true,537⟩,⟨false,147⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14179002838909⟩,⟨false,14192853060401⟩⟩, [
        ⟨⟨false,14118985566464⟩,⟨false,14132857568216⟩⟩,
        ⟨⟨true,1237206219006⟩,⟨true,1234795103471⟩⟩,
        ⟨⟨false,119541624701⟩,⟨false,119872793844⟩⟩,
        ⟨⟨true,11928450562⟩,⟨true,11885672465⟩⟩, ⟨⟨false,1217684890⟩,⟨false,1223048669⟩⟩,
        ⟨⟨true,127107317⟩,⟨true,126445642⟩⟩, ⟨⟨false,13338859⟩,⟨false,13420108⟩⟩,
        ⟨⟨true,1428956⟩,⟨true,1418530⟩⟩, ⟨⟨false,152146⟩,⟨false,154017⟩⟩,
        ⟨⟨true,16950⟩,⟨true,16087⟩⟩, ⟨⟨false,1518⟩,⟨false,2266⟩⟩, ⟨⟨true,551⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14179002838909⟩,⟨false,14192853060401⟩⟩,
        ⟨⟨true,1243177194602⟩,⟨true,1240762926416⟩⟩,
        ⟨⟨false,120153059741⟩,⟨false,120485074457⟩⟩,
        ⟨⟨true,11992087740⟩,⟨true,11949168104⟩⟩, ⟨⟨false,1224383507⟩,⟨false,1229767824⟩⟩,
        ⟨⟨true,127822659⟩,⟨true,127158199⟩⟩, ⟨⟨false,13415418⟩,⟨false,13497027⟩⟩,
        ⟨⟨true,1437269⟩,⟨true,1426803⟩⟩, ⟨⟨false,153044⟩,⟨false,154919⟩⟩,
        ⟨⟨true,17047⟩,⟨true,16187⟩⟩, ⟨⟨false,1528⟩,⟨false,2278⟩⟩, ⟨⟨true,553⟩,⟨false,179⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14181222446749⟩,⟨false,14195075687394⟩⟩, [
        ⟨⟨false,14121191470027⟩,⟨false,14135066492893⟩⟩,
        ⟨⟨true,1236961079329⟩,⟨true,1234549466114⟩⟩,
        ⟨⟨false,119568909173⟩,⟨false,119900152099⟩⟩,
        ⟨⟨true,11925409059⟩,⟨true,11882620555⟩⟩, ⟨⟨false,1218024453⟩,⟨false,1223389671⟩⟩,
        ⟨⟨true,127069370⟩,⟨true,126407460⟩⟩, ⟨⟨false,13343089⟩,⟨false,13424406⟩⟩,
        ⟨⟨true,1428503⟩,⟨true,1418026⟩⟩, ⟨⟨false,152175⟩,⟨false,154094⟩⟩,
        ⟨⟨true,16966⟩,⟨true,16055⟩⟩, ⟨⟨false,1502⟩,⟨false,2298⟩⟩, ⟨⟨true,567⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14181222446749⟩,⟨false,14195075687394⟩⟩,
        ⟨⟨true,1242930527219⟩,⟨true,1240515760530⟩⟩,
        ⟨⟨false,120180514784⟩,⟨false,120512603495⟩⟩,
        ⟨⟨true,11989027161⟩,⟨true,11946097083⟩⟩, ⟨⟨false,1224725207⟩,⟨false,1230110969⟩⟩,
        ⟨⟨true,127784467⟩,⟨true,127119779⟩⟩, ⟨⟨false,13419675⟩,⟨false,13501355⟩⟩,
        ⟨⟨true,1436813⟩,⟨true,1426297⟩⟩, ⟨⟨false,153073⟩,⟨false,154997⟩⟩,
        ⟨⟨true,17063⟩,⟨true,16155⟩⟩, ⟨⟨false,1512⟩,⟨false,2310⟩⟩, ⟨⟨true,569⟩,⟨false,211⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,49085340526⟩,⟨false,58902408631⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,49085340526⟩,⟨false,58902408631⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z58B1
