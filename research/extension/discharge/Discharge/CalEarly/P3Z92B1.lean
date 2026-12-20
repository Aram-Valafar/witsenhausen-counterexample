import Discharge.CalEarly.P3Z92D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z92B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z92D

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

private def midA : Iv := ⟨⟨false,22711389059864⟩,⟨false,22713428283717⟩⟩
private def halfA : Iv := ⟨⟨false,4015916760247⟩,⟨false,4015980120224⟩⟩
private def midB : Iv := ⟨⟨false,30749680524264⟩,⟨false,30750731816180⟩⟩
private def halfB : Iv := ⟨⟨false,4021323412236⟩,⟨false,4022374704152⟩⟩
private def midDiff : Iv := ⟨⟨true,8038291464402⟩,⟨true,8037303532459⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141390501672⟩,⟨true,4141332984839⟩⟩,
    ⟨⟨false,132060022794⟩,⟨false,132060951017⟩⟩, ⟨⟨false,1180928548⟩,⟨false,1181019459⟩⟩,
    ⟨⟨true,13612218⟩,⟨true,13612085⟩⟩, ⟨⟨true,1048960⟩,⟨true,1048868⟩⟩,
    ⟨⟨false,10884⟩,⟨false,10889⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141335365551⟩,⟨false,4141388156808⟩⟩,
    ⟨⟨false,127609791345⟩,⟨false,127645816606⟩⟩, ⟨⟨false,1378164775⟩,⟨false,1378837387⟩⟩,
    ⟨⟨true,11019152⟩,⟨true,11006313⟩⟩, ⟨⟨true,1165672⟩,⟨true,1164383⟩⟩,
    ⟨⟨false,3905⟩,⟨false,3929⟩⟩, ⟨⟨false,1677⟩,⟨false,1685⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1847516125481⟩,⟨false,1848125174104⟩⟩, [
        ⟨⟨false,1835906700847⟩,⟨false,1836522153687⟩⟩,
        ⟨⟨true,206070646409⟩,⟨true,205898408893⟩⟩,
        ⟨⟨false,23123412298⟩,⟨false,23154580933⟩⟩, ⟨⟨true,2605275424⟩,⟨true,2600413778⟩⟩,
        ⟨⟨false,292832129⟩,⟨false,293535396⟩⟩, ⟨⟨true,33116995⟩,⟨true,33019754⟩⟩,
        ⟨⟨false,3728193⟩,⟨false,3741268⟩⟩, ⟨⟨true,423222⟩,⟨true,421477⟩⟩,
        ⟨⟨false,47697⟩,⟨false,47951⟩⟩, ⟨⟨true,5459⟩,⟨true,5385⟩⟩,
        ⟨⟨false,587⟩,⟨false,642⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1847516125481⟩,⟨false,1848125174104⟩⟩,
        ⟨⟨true,207376191251⟩,⟨true,207203992408⟩⟩,
        ⟨⟨false,23270434995⟩,⟨false,23301677503⟩⟩, ⟨⟨true,2621871165⟩,⟨true,2616992196⟩⟩,
        ⟨⟨false,294703989⟩,⟨false,295410250⟩⟩, ⟨⟨true,33329076⟩,⟨true,33231378⟩⟩,
        ⟨⟨false,3752154⟩,⟨false,3765290⟩⟩, ⟨⟨true,425945⟩,⟨true,424190⟩⟩,
        ⟨⟨false,48006⟩,⟨false,48260⟩⟩, ⟨⟨true,5495⟩,⟨true,5420⟩⟩,
        ⟨⟨false,594⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3190915516283⟩,⟨false,3191916302130⟩⟩, [
        ⟨⟨false,3172900487646⟩,⟨false,3173912253277⟩⟩,
        ⟨⟨true,336712471896⟩,⟨true,336426440084⟩⟩,
        ⟨⟨false,35889936413⟩,⟨false,35939749171⟩⟩, ⟨⟨true,3858770139⟩,⟨true,3851328668⟩⟩,
        ⟨⟨false,415621045⟩,⟨false,416653138⟩⟩, ⟨⟨true,45231064⟩,⟨true,45093861⟩⟩,
        ⟨⟨false,4917514⟩,⟨false,4935316⟩⟩, ⟨⟨true,541130⟩,⟨true,538811⟩⟩,
        ⟨⟨false,59274⟩,⟨false,59632⟩⟩, ⟨⟨true,6641⟩,⟨true,6509⟩⟩,
        ⟨⟨false,676⟩,⟨false,780⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3190915516283⟩,⟨false,3191916302130⟩⟩,
        ⟨⟨true,338645598115⟩,⟨true,338359674911⟩⟩,
        ⟨⟨false,36098569390⟩,⟨false,36148487108⟩⟩, ⟨⟨true,3881431079⟩,⟨true,3873965415⟩⟩,
        ⟨⟨false,418089669⟩,⟨false,419125821⟩⟩, ⟨⟨true,45502168⟩,⟨true,45364372⟩⟩,
        ⟨⟨false,4947293⟩,⟨false,4965176⟩⟩, ⟨⟨true,544433⟩,⟨true,542100⟩⟩,
        ⟨⟨false,59641⟩,⟨false,59998⟩⟩, ⟨⟨true,6679⟩,⟨true,6551⟩⟩,
        ⟨⟨false,683⟩,⟨false,787⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4159647046706⟩,⟨false,4160893495122⟩⟩, [
        ⟨⟨false,4138285338031⟩,⟨false,4139545847070⟩⟩,
        ⟨⟨true,416948157777⟩,⟨true,416587271376⟩⟩,
        ⟨⟨false,42563104919⟩,⟨false,42623780605⟩⟩, ⟨⟨true,4416996214⟩,⟨true,4408251529⟩⟩,
        ⟨⟨false,462215354⟩,⟨false,463390544⟩⟩, ⟨⟨true,49153741⟩,⟨true,49001580⟩⟩,
        ⟨⟨false,5246004⟩,⟨false,5265350⟩⟩, ⟨⟨true,568975⟩,⟨true,566476⟩⟩,
        ⟨⟨false,61588⟩,⟨false,62007⟩⟩, ⟨⟨true,6867⟩,⟨true,6683⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4159647046706⟩,⟨false,4160893495122⟩⟩,
        ⟨⟨true,419160532256⟩,⟨true,418799812066⟩⟩,
        ⟨⟨false,42795105868⟩,⟨false,42855898801⟩⟩, ⟨⟨true,4441619474⟩,⟨true,4432848097⟩⟩,
        ⟨⟨false,464848735⟩,⟨false,466028317⟩⟩, ⟨⟨true,49438766⟩,⟨true,49285974⟩⟩,
        ⟨⟨false,5276958⟩,⟨false,5296385⟩⟩, ⟨⟨true,572377⟩,⟨true,569862⟩⟩,
        ⟨⟨false,61965⟩,⟨false,62382⟩⟩, ⟨⟨true,6905⟩,⟨true,6725⟩⟩,
        ⟨⟨false,676⟩,⟨false,828⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4852407523297⟩,⟨false,4853803351390⟩⟩, [
        ⟨⟨false,4829419778175⟩,⟨false,4830831615857⟩⟩,
        ⟨⟨true,464251837119⟩,⟨true,463841792020⟩⟩,
        ⟨⟨false,45806297119⟩,⟨false,45873093241⟩⟩, ⟨⟨true,4641031558⟩,⟨true,4631670250⟩⟩,
        ⟨⟨false,477662436⟩,⟨false,478894165⟩⟩, ⟨⟨true,50230464⟩,⟨true,50073361⟩⟩,
        ⟨⟨false,5320610⟩,⟨false,5340402⟩⟩, ⟨⟨true,574244⟩,⟨true,571666⟩⟩,
        ⟨⟨false,61931⟩,⟨false,62400⟩⟩, ⟨⟨true,6916⟩,⟨true,6684⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4852407523297⟩,⟨false,4853803351390⟩⟩,
        ⟨⟨true,466576191446⟩,⟨true,466166348511⟩⟩,
        ⟨⟨false,46046042844⟩,⟨false,46112960717⟩⟩, ⟨⟨true,4666192997⟩,⟨true,4656804191⟩⟩,
        ⟨⟨false,480333225⟩,⟨false,481569446⟩⟩, ⟨⟨true,50518108⟩,⟨true,50360368⟩⟩,
        ⟨⟨false,5351745⟩,⟨false,5371622⟩⟩, ⟨⟨true,577657⟩,⟨true,575066⟩⟩,
        ⟨⟨false,62308⟩,⟨false,62776⟩⟩, ⟨⟨true,6954⟩,⟨true,6726⟩⟩,
        ⟨⟨false,660⟩,⟨false,860⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5343704562532⟩,⟨false,5345187701161⟩⟩, [
        ⟨⟨false,5320004721512⟩,⟨false,5321505011827⟩⟩,
        ⟨⟨true,490599243093⟩,⟨true,490156897312⟩⟩,
        ⟨⟨false,47226647830⟩,⟨false,47296730085⟩⟩, ⟨⟨true,4718424384⟩,⟨true,4708797806⟩⟩,
        ⟨⟨false,481875072⟩,⟨false,483126230⟩⟩, ⟨⟨true,50463207⟩,⟨true,50304725⟩⟩,
        ⟨⟨false,5333370⟩,⟨false,5353285⟩⟩, ⟨⟨true,574981⟩,⟨true,572351⟩⟩,
        ⟨⟨false,61946⟩,⟨false,62464⟩⟩, ⟨⟨true,6948⟩,⟨true,6668⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5343704562532⟩,⟨false,5345187701161⟩⟩,
        ⟨⟨true,492962247489⟩,⟨true,492520121886⟩⟩,
        ⟨⟨false,47468505578⟩,⟨false,47538711088⟩⟩, ⟨⟨true,4743702051⟩,⟨true,4734047754⟩⟩,
        ⟨⟨false,484552268⟩,⟨false,485807937⟩⟩, ⟨⟨true,50751208⟩,⟨true,50592090⟩⟩,
        ⟨⟨false,5364524⟩,⟨false,5384524⟩⟩, ⟨⟨true,578395⟩,⟨true,575751⟩⟩,
        ⟨⟨false,62323⟩,⟨false,62840⟩⟩, ⟨⟨true,6986⟩,⟨true,6710⟩⟩,
        ⟨⟨false,644⟩,⟨false,892⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5689235205673⟩,⟨false,5690766665447⟩⟩, [
        ⟨⟨false,5665271012427⟩,⟨false,5666820224413⟩⟩,
        ⟨⟨true,504030368093⟩,⟨true,503566725781⟩⟩,
        ⟨⟨false,47753723745⟩,⟨false,47825439819⟩⟩, ⟨⟨true,4739475666⟩,⟨true,4729751060⟩⟩,
        ⟨⟨false,482716956⟩,⟨false,483973465⟩⟩, ⟨⟨true,50497660⟩,⟨true,50338871⟩⟩,
        ⟨⟨false,5334746⟩,⟨false,5354720⟩⟩, ⟨⟨true,575065⟩,⟨true,572385⟩⟩,
        ⟨⟨false,61930⟩,⟨false,62496⟩⟩, ⟨⟨true,6980⟩,⟨true,6652⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5689235205673⟩,⟨false,5690766665447⟩⟩,
        ⟨⟨true,506403874442⟩,⟨true,505940459206⟩⟩,
        ⟨⟨false,47996003729⟩,⟨false,48067843496⟩⟩, ⟨⟨true,4764770510⟩,⟨true,4755018146⟩⟩,
        ⟨⟨false,485394852⟩,⟨false,486655879⟩⟩, ⟨⟨true,50785689⟩,⟨true,50626268⟩⟩,
        ⟨⟨false,5365900⟩,⟨false,5385960⟩⟩, ⟨⟨true,578479⟩,⟨true,575786⟩⟩,
        ⟨⟨false,62307⟩,⟨false,62872⟩⟩, ⟨⟨true,7018⟩,⟨true,6694⟩⟩,
        ⟨⟨false,628⟩,⟨false,924⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5930231500936⟩,⟨false,5931787548398⟩⟩, [
        ⟨⟨false,5906195581545⟩,⟨false,5907769641033⟩⟩,
        ⟨⟨true,509819298465⟩,⟨true,509341524877⟩⟩,
        ⟨⟨false,47896542170⟩,⟨false,47968958820⟩⟩, ⟨⟨true,4743134596⟩,⟨true,4733382796⟩⟩,
        ⟨⟨false,482811543⟩,⟨false,484069048⟩⟩, ⟨⟨true,50500227⟩,⟨true,50341366⟩⟩,
        ⟨⟨false,5334789⟩,⟨false,5354812⟩⟩, ⟨⟨true,575097⟩,⟨true,572369⟩⟩,
        ⟨⟨false,61914⟩,⟨false,62528⟩⟩, ⟨⟨true,7012⟩,⟨true,6636⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5930231500936⟩,⟨false,5931787548398⟩⟩,
        ⟨⟨true,512194626988⟩,⟨true,511717082076⟩⟩,
        ⟨⟨false,48138869659⟩,⟨false,48211410096⟩⟩, ⟨⟨true,4768430708⟩,⟨true,4758651147⟩⟩,
        ⟨⟨false,485489471⟩,⟨false,486751496⟩⟩, ⟨⟨true,50788257⟩,⟨true,50628764⟩⟩,
        ⟨⟨false,5365943⟩,⟨false,5386052⟩⟩, ⟨⟨true,578511⟩,⟨true,575770⟩⟩,
        ⟨⟨false,62291⟩,⟨false,62904⟩⟩, ⟨⟨true,7050⟩,⟨true,6678⟩⟩,
        ⟨⟨false,612⟩,⟨false,956⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6096923801253⟩,⟨false,6098490558896⟩⟩, [
        ⟨⟨false,6072879468088⟩,⟨false,6074464299479⟩⟩,
        ⟨⟨true,511334158377⟩,⟨true,510846922884⟩⟩,
        ⟨⟨false,47913209323⟩,⟨false,47985822025⟩⟩, ⟨⟨true,4743342417⟩,⟨true,4733587022⟩⟩,
        ⟨⟨false,482814177⟩,⟨false,484071780⟩⟩, ⟨⟨true,50500291⟩,⟨true,50341381⟩⟩,
        ⟨⟨false,5334773⟩,⟨false,5354844⟩⟩, ⟨⟨true,575129⟩,⟨true,572353⟩⟩,
        ⟨⟨false,61898⟩,⟨false,62560⟩⟩, ⟨⟨true,7044⟩,⟨true,6620⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6096923801253⟩,⟨false,6098490558896⟩⟩,
        ⟨⟨true,513709589898⟩,⟨true,513222583111⟩⟩,
        ⟨⟨false,48155538149⟩,⟨false,48228274648⟩⟩, ⟨⟨true,4768638548⟩,⟨true,4758855391⟩⟩,
        ⟨⟨false,485492105⟩,⟨false,486754228⟩⟩, ⟨⟨true,50788321⟩,⟨true,50628779⟩⟩,
        ⟨⟨false,5365927⟩,⟨false,5386084⟩⟩, ⟨⟨true,578543⟩,⟨true,575754⟩⟩,
        ⟨⟨false,62275⟩,⟨false,62936⟩⟩, ⟨⟨true,7082⟩,⟨true,6662⟩⟩,
        ⟨⟨false,596⟩,⟨false,988⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6211262692530⟩,⟨false,6212836754076⟩⟩, [
        ⟨⟨false,6187215255887⟩,⟨false,6188807421776⟩⟩,
        ⟨⟨true,510657516713⟩,⟨true,510163863711⟩⟩,
        ⟨⟨false,47919342797⟩,⟨false,47992040965⟩⟩, ⟨⟨true,4743279723⟩,⟨true,4733523041⟩⟩,
        ⟨⟨false,482814846⟩,⟨false,484072511⟩⟩, ⟨⟨true,50500304⟩,⟨true,50341346⟩⟩,
        ⟨⟨false,5334757⟩,⟨false,5354876⟩⟩, ⟨⟨true,575146⟩,⟨true,572322⟩⟩,
        ⟨⟨false,61882⟩,⟨false,62592⟩⟩, ⟨⟨true,7061⟩,⟨true,6589⟩⟩,
        ⟨⟨false,572⟩,⟨false,1013⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6211262692530⟩,⟨false,6212836754076⟩⟩,
        ⟨⟨true,513032916422⟩,⟨true,512539492415⟩⟩,
        ⟨⟨false,48161671973⟩,⟨false,48234493940⟩⟩, ⟨⟨true,4768575850⟩,⟨true,4758791407⟩⟩,
        ⟨⟨false,485492774⟩,⟨false,486754959⟩⟩, ⟨⟨true,50788334⟩,⟨true,50628744⟩⟩,
        ⟨⟨false,5365911⟩,⟨false,5386116⟩⟩, ⟨⟨true,578560⟩,⟨true,575723⟩⟩,
        ⟨⟨false,62259⟩,⟨false,62968⟩⟩, ⟨⟨true,7099⟩,⟨true,6631⟩⟩,
        ⟨⟨false,580⟩,⟨false,1020⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6289038505093⟩,⟨false,6290620815771⟩⟩, [
        ⟨⟨false,6264973115363⟩,⟨false,6266573615164⟩⟩,
        ⟨⟨true,509025296329⟩,⟨true,508527228726⟩⟩,
        ⟨⟨false,47955071094⟩,⟨false,48027945880⟩⟩, ⟨⟨true,4742467588⟩,⟨true,4732704766⟩⟩,
        ⟨⟨false,482833914⟩,⟨false,484091801⟩⟩, ⟨⟨true,50499866⟩,⟨true,50340856⟩⟩,
        ⟨⟨false,5334747⟩,⟨false,5354914⟩⟩, ⟨⟨true,575162⟩,⟨true,572290⟩⟩,
        ⟨⟨false,61866⟩,⟨false,62624⟩⟩, ⟨⟨true,7077⟩,⟨true,6557⟩⟩,
        ⟨⟨false,556⟩,⟨false,1045⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6289038505093⟩,⟨false,6290620815771⟩⟩,
        ⟨⟨true,511400287827⟩,⟨true,510902450324⟩⟩,
        ⟨⟨false,48197409863⟩,⟨false,48270408449⟩⟩, ⟨⟨true,4767763481⟩,⟨true,4757972900⟩⟩,
        ⟨⟨false,485511850⟩,⟨false,486774252⟩⟩, ⟨⟨true,50787895⟩,⟨true,50628254⟩⟩,
        ⟨⟨false,5365901⟩,⟨false,5386154⟩⟩, ⟨⟨true,578576⟩,⟨true,575691⟩⟩,
        ⟨⟨false,62243⟩,⟨false,63000⟩⟩, ⟨⟨true,7115⟩,⟨true,6599⟩⟩,
        ⟨⟨false,564⟩,⟨false,1052⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6341504323705⟩,⟨false,6343094428598⟩⟩, [
        ⟨⟨false,6317404099876⟩,⟨false,6319012492272⟩⟩,
        ⟨⟨true,507130936031⟩,⟨true,506629796283⟩⟩,
        ⟨⟨false,48024510979⟩,⟨false,48097596855⟩⟩, ⟨⟨true,4739886199⟩,⟨true,4730111868⟩⟩,
        ⟨⟨false,482931151⟩,⟨false,484189657⟩⟩, ⟨⟨true,50496178⟩,⟨true,50337093⟩⟩,
        ⟨⟨false,5334867⟩,⟨false,5355083⟩⟩, ⟨⟨true,575178⟩,⟨true,572258⟩⟩,
        ⟨⟨false,61850⟩,⟨false,62656⟩⟩, ⟨⟨true,7093⟩,⟨true,6525⟩⟩,
        ⟨⟨false,540⟩,⟨false,1077⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6341504323705⟩,⟨false,6343094428598⟩⟩,
        ⟨⟨true,509504632593⟩,⟨true,509003724748⟩⟩,
        ⟨⟨false,48266898542⟩,⟨false,48340108212⟩⟩, ⟨⟨true,4765180231⟩,⟨true,4755378135⟩⟩,
        ⟨⟨false,485609157⟩,⟨false,486872181⟩⟩, ⟨⟨true,50784205⟩,⟨true,50624489⟩⟩,
        ⟨⟨false,5366021⟩,⟨false,5386323⟩⟩, ⟨⟨true,578592⟩,⟨true,575659⟩⟩,
        ⟨⟨false,62227⟩,⟨false,63032⟩⟩, ⟨⟨true,7131⟩,⟨true,6567⟩⟩,
        ⟨⟨false,548⟩,⟨false,1084⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6376602913272⟩,⟨false,6378199734795⟩⟩, [
        ⟨⟨false,6352456038470⟩,⟨false,6354071238291⟩⟩,
        ⟨⟨true,505331516490⟩,⟨true,504828217293⟩⟩,
        ⟨⟨false,48117554271⟩,⟨false,48190848489⟩⟩, ⟨⟨true,4735040461⟩,⟨true,4725250524⟩⟩,
        ⟨⟨false,483185279⟩,⟨false,484444897⟩⟩, ⟨⟨true,50482782⟩,⟨true,50323579⟩⟩,
        ⟨⟨false,5335557⟩,⟨false,5355826⟩⟩, ⟨⟨true,575163⟩,⟨true,572195⟩⟩,
        ⟨⟨false,61834⟩,⟨false,62688⟩⟩, ⟨⟨true,7109⟩,⟨true,6493⟩⟩,
        ⟨⟨false,524⟩,⟨false,1109⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6376602913272⟩,⟨false,6378199734795⟩⟩,
        ⟨⟨true,507702783550⟩,⟨true,507199718358⟩⟩,
        ⟨⟨false,48360069263⟩,⟨false,48433487275⟩⟩, ⟨⟨true,4760327764⟩,⟨true,4750510052⟩⟩,
        ⟨⟨false,485863642⟩,⟨false,487127777⟩⟩, ⟨⟨true,50770790⟩,⟨true,50610955⟩⟩,
        ⟨⟨false,5366713⟩,⟨false,5387067⟩⟩, ⟨⟨true,578577⟩,⟨true,575596⟩⟩,
        ⟨⟨false,62211⟩,⟨false,63064⟩⟩, ⟨⟨true,7147⟩,⟨true,6535⟩⟩,
        ⟨⟨false,532⟩,⟨false,1116⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6399888339409⟩,⟨false,6401490620971⟩⟩, [
        ⟨⟨false,6375689563334⟩,⟨false,6377310297556⟩⟩,
        ⟨⟨true,503784021369⟩,⟨true,503279192684⟩⟩,
        ⟨⟨false,48221071382⟩,⟨false,48294552566⟩⟩, ⟨⟨true,4728085748⟩,⟨true,4718277795⟩⟩,
        ⟨⟨false,483654519⟩,⟨false,484915745⟩⟩, ⟨⟨true,50451011⟩,⟨true,50291628⟩⟩,
        ⟨⟨false,5337697⟩,⟨false,5358023⟩⟩, ⟨⟨true,575040⟩,⟨true,572024⟩⟩,
        ⟨⟨false,61820⟩,⟨false,62722⟩⟩, ⟨⟨true,7125⟩,⟨true,6461⟩⟩,
        ⟨⟨false,508⟩,⟨false,1141⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6399888339409⟩,⟨false,6401490620971⟩⟩,
        ⟨⟨true,506151801574⟩,⟨true,505647208914⟩⟩,
        ⟨⟨false,48463821643⟩,⟨false,48537426668⟩⟩, ⟨⟨true,4753357108⟩,⟨true,4743521367⟩⟩,
        ⟨⟨false,486333969⟩,⟨false,487599711⟩⟩, ⟨⟨true,50738942⟩,⟨true,50578927⟩⟩,
        ⟨⟨false,5368857⟩,⟨false,5389271⟩⟩, ⟨⟨true,578454⟩,⟨true,575424⟩⟩,
        ⟨⟨false,62197⟩,⟨false,63098⟩⟩, ⟨⟨true,7163⟩,⟨true,6503⟩⟩,
        ⟨⟨false,516⟩,⟨false,1148⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6415208383977⟩,⟨false,6416814923192⟩⟩, [
        ⟨⟨false,6390958047742⟩,⟨false,6392583095722⟩⟩,
        ⟨⟨true,502532915536⟩,⟨true,502026987641⟩⟩,
        ⟨⟨false,48323880733⟩,⟨false,48397520636⟩⟩, ⟨⟨true,4719612909⟩,⟨true,4709786362⟩⟩,
        ⟨⟨false,484354801⟩,⟨false,485618029⟩⟩, ⟨⟨true,50392989⟩,⟨true,50233357⟩⟩,
        ⟨⟨false,5342497⟩,⟨false,5362891⟩⟩, ⟨⟨true,574662⟩,⟨true,571597⟩⟩,
        ⟨⟨false,61830⟩,⟨false,62780⟩⟩, ⟨⟨true,7141⟩,⟨true,6429⟩⟩,
        ⟨⟨false,492⟩,⟨false,1173⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6415208383977⟩,⟨false,6416814923192⟩⟩,
        ⟨⟨true,504896446459⟩,⟨true,504390756467⟩⟩,
        ⟨⟨false,48566982198⟩,⟨false,48640746026⟩⟩, ⟨⟨true,4744855161⟩,⟨true,4735000797⟩⟩,
        ⟨⟨false,487036668⟩,⟨false,488304418⟩⟩, ⟨⟨true,50680718⟩,⟨true,50520455⟩⟩,
        ⟨⟨false,5373673⟩,⟨false,5394156⟩⟩, ⟨⟨true,578075⟩,⟨true,574995⟩⟩,
        ⟨⟨false,62207⟩,⟨false,63156⟩⟩, ⟨⟨true,7179⟩,⟨true,6471⟩⟩,
        ⟨⟨false,500⟩,⟨false,1180⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6425204175267⟩,⟨false,6426813929699⟩⟩, [
        ⟨⟨false,6400906448450⟩,⟨false,6402534751267⟩⟩,
        ⟨⟨true,501564562533⟩,⟨true,501057831748⟩⟩,
        ⟨⟨false,48418330680⟩,⟨false,48492100456⟩⟩, ⟨⟨true,4710381569⟩,⟨true,4700537169⟩⟩,
        ⟨⟨false,485258916⟩,⟨false,486524397⟩⟩, ⟨⟨true,50304279⟩,⟨true,50144336⟩⟩,
        ⟨⟨false,5351200⟩,⟨false,5371671⟩⟩, ⟨⟨true,573827⟩,⟨true,570709⟩⟩,
        ⟨⟨false,61891⟩,⟨false,62889⟩⟩, ⟨⟨true,7157⟩,⟨true,6397⟩⟩,
        ⟨⟨false,476⟩,⟨false,1205⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6425204175267⟩,⟨false,6426813929699⟩⟩,
        ⟨⟨true,503923461499⟩,⟨true,503416970018⟩⟩,
        ⟨⟨false,48661885796⟩,⟨false,48735779628⟩⟩, ⟨⟨true,4735579299⟩,⟨true,4725707048⟩⟩,
        ⟨⟨false,487945161⟩,⟨false,489215171⟩⟩, ⟨⟨true,50591576⟩,⟨true,50431001⟩⟩,
        ⟨⟨false,5382419⟩,⟨false,5402980⟩⟩, ⟨⟨true,577235⟩,⟨true,574101⟩⟩,
        ⟨⟨false,62268⟩,⟨false,63265⟩⟩, ⟨⟨true,7195⟩,⟨true,6439⟩⟩,
        ⟨⟨false,484⟩,⟨false,1212⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6431671961266⟩,⟨false,6433284081048⟩⟩, [
        ⟨⟨false,6407333116825⟩,⟨false,6408963811282⟩⟩,
        ⟨⟨true,500839651742⟩,⟨true,500332336893⟩⟩,
        ⟨⟨false,48500224596⟩,⟨false,48574097756⟩⟩, ⟨⟨true,4701115702⟩,⟨true,4691255072⟩⟩,
        ⟨⟨false,486308921⟩,⟨false,487576775⟩⟩, ⟨⟨true,50185128⟩,⟨true,50024817⟩⟩,
        ⟨⟨false,5364722⟩,⟨false,5385284⟩⟩, ⟨⟨true,572309⟩,⟨true,569139⟩⟩,
        ⟨⟨false,62042⟩,⟨false,63091⟩⟩, ⟨⟨true,7161⟩,⟨true,6353⟩⟩,
        ⟨⟨false,460⟩,⟨false,1237⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6431671961266⟩,⟨false,6433284081048⟩⟩,
        ⟨⟨true,503193898347⟩,⟨true,502686823648⟩⟩,
        ⟨⟨false,48744306919⟩,⟨false,48818304309⟩⟩, ⟨⟨true,4726253595⟩,⟨true,4716365066⟩⟩,
        ⟨⟨false,489001965⟩,⟨false,490274357⟩⟩, ⟨⟨true,50471649⟩,⟨true,50310709⟩⟩,
        ⟨⟨false,5396030⟩,⟨false,5416682⟩⟩, ⟨⟨true,575707⟩,⟨true,572518⟩⟩,
        ⟨⟨false,62422⟩,⟨false,63467⟩⟩, ⟨⟨true,7199⟩,⟨true,6395⟩⟩,
        ⟨⟨false,468⟩,⟨false,1244⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5072644936185⟩,⟨false,5078753243978⟩⟩, [
        ⟨⟨false,5042892929307⟩,⟨false,5049006318521⟩⟩,
        ⟨⟨true,547294166270⟩,⟨true,546209589661⟩⟩,
        ⟨⟨false,59241299621⟩,⟨false,59405375355⟩⟩, ⟨⟨true,6456764235⟩,⟨true,6433831915⟩⟩,
        ⟨⟨false,699661635⟩,⟨false,702719101⟩⟩, ⟨⟨true,76580624⟩,⟨true,76185457⟩⟩,
        ⟨⟨false,8306401⟩,⟨false,8356393⟩⟩, ⟨⟨true,913018⟩,⟨true,906766⟩⟩,
        ⟨⟨false,99093⟩,⟨false,99897⟩⟩, ⟨⟨true,10963⟩,⟨true,10825⟩⟩,
        ⟨⟨false,1162⟩,⟨false,1224⟩⟩, ⟨⟨true,157⟩,⟨true,104⟩⟩], [
        ⟨⟨false,5072644936185⟩,⟨false,5078753243978⟩⟩,
        ⟨⟨true,550527382947⟩,⟨true,549440795836⟩⟩,
        ⟨⟨false,59592687130⟩,⟨false,59757263866⟩⟩, ⟨⟨true,6495112479⟩,⟨true,6472094452⟩⟩,
        ⟨⟨false,703833387⟩,⟨false,706903643⟩⟩, ⟨⟨true,77037819⟩,⟨true,76640879⟩⟩,
        ⟨⟨false,8356181⟩,⟨false,8406409⟩⟩, ⟨⟨true,918494⟩,⟨true,912215⟩⟩,
        ⟨⟨false,99692⟩,⟨false,100500⟩⟩, ⟨⟨true,11027⟩,⟨true,10888⟩⟩,
        ⟨⟨false,1170⟩,⟨false,1235⟩⟩, ⟨⟨true,159⟩,⟨true,106⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8298792114634⟩,⟨false,8308305337332⟩⟩, [
        ⟨⟨false,8254656736870⟩,⟨false,8264181179169⟩⟩,
        ⟨⟨true,850976345056⟩,⟨true,849314559067⟩⟩,
        ⟨⟨false,87897756388⟩,⟨false,88140934659⟩⟩, ⟨⟨true,9180695411⟩,⟨true,9147909957⟩⟩,
        ⟨⟨false,957164174⟩,⟨false,961384157⟩⟩, ⟨⟨true,101186133⟩,⟨true,100658468⟩⟩,
        ⟨⟨false,10636225⟩,⟨false,10700996⟩⟩, ⟨⟨true,1136817⟩,⟨true,1128918⟩⟩,
        ⟨⟨false,120296⟩,⟨false,121305⟩⟩, ⟨⟨true,13036⟩,⟨true,12830⟩⟩,
        ⟨⟨false,1331⟩,⟨false,1448⟩⟩, ⟨⟨true,201⟩,⟨true,97⟩⟩], [
        ⟨⟨false,8298792114634⟩,⟨false,8308305337332⟩⟩,
        ⟨⟨true,855572435026⟩,⟨true,853908036789⟩⟩,
        ⟨⟨false,88378392571⟩,⟨false,88622242955⟩⟩, ⟨⟨true,9231354802⟩,⟨true,9198456375⟩⟩,
        ⟨⟨false,962505365⟩,⟨false,966741801⟩⟩, ⟨⟨true,101755301⟩,⟨true,101225403⟩⟩,
        ⟨⟨false,10696659⟩,⟨false,10761717⟩⟩, ⟨⟨true,1143322⟩,⟨true,1135385⟩⟩,
        ⟨⟨false,120992⟩,⟨false,122010⟩⟩, ⟨⟨true,13107⟩,⟨true,12902⟩⟩,
        ⟨⟨false,1339⟩,⟨false,1459⟩⟩, ⟨⟨true,203⟩,⟨true,99⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10333511955346⟩,⟨false,10344870111354⟩⟩, [
        ⟨⟨false,10282790316124⟩,⟨false,10294164454177⟩⟩,
        ⟨⟨true,1014245232521⟩,⟨true,1012282021306⟩⟩,
        ⟨⟨false,101025581456⟩,⟨false,101305592378⟩⟩,
        ⟨⟨true,10244823286⟩,⟨true,10208030005⟩⟩, ⟨⟨false,1042980070⟩,⟨false,1047609790⟩⟩,
        ⟨⟨true,108189642⟩,⟨true,107621646⟩⟩, ⟨⟨false,11202517⟩,⟨false,11271182⟩⟩,
        ⟨⟨true,1183358⟩,⟨true,1175061⟩⟩, ⟨⟨false,124044⟩,⟨false,125131⟩⟩,
        ⟨⟨true,13374⟩,⟨true,13113⟩⟩, ⟨⟨false,1331⟩,⟨false,1497⟩⟩, ⟨⟨true,233⟩,⟨true,81⟩⟩], [
        ⟨⟨false,10333511955346⟩,⟨false,10344870111354⟩⟩,
        ⟨⟨true,1019373324307⟩,⟨true,1017407367329⟩⟩,
        ⟨⟨false,101549272265⟩,⟨false,101830008832⟩⟩,
        ⟨⟨true,10298984074⟩,⟨true,10262069948⟩⟩, ⟨⟨false,1048605385⟩,⟨false,1053252496⟩⟩,
        ⟨⟨true,108782073⟩,⟨true,108211739⟩⟩, ⟨⟨false,11264840⟩,⟨false,11333805⟩⟩,
        ⟨⟨true,1190018⟩,⟨true,1181685⟩⟩, ⟨⟨false,124752⟩,⟨false,125852⟩⟩,
        ⟨⟨true,13446⟩,⟨true,13188⟩⟩, ⟨⟨false,1339⟩,⟨false,1508⟩⟩, ⟨⟨true,235⟩,⟨true,83⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11606123312557⟩,⟨false,11618446245137⟩⟩, [
        ⟨⟨false,11552595617606⟩,⟨false,11564937593133⟩⟩,
        ⟨⟨true,1098528516906⟩,⟨true,1096410390384⟩⟩,
        ⟨⟨false,106620119072⟩,⟨false,106916616461⟩⟩,
        ⟨⟨true,10619740774⟩,⟨true,10581424420⟩⟩, ⟨⟨false,1067990017⟩,⟨false,1072750773⟩⟩,
        ⟨⟨true,109881404⟩,⟨true,109302581⟩⟩, ⟨⟨false,11315857⟩,⟨false,11385418⟩⟩,
        ⟨⟨true,1191115⟩,⟨true,1182708⟩⟩, ⟨⟨false,124540⟩,⟨false,125680⟩⟩,
        ⟨⟨true,13434⟩,⟨true,13123⟩⟩, ⟨⟨false,1315⟩,⟨false,1529⟩⟩, ⟨⟨true,265⟩,⟨true,65⟩⟩], [
        ⟨⟨false,11606123312557⟩,⟨false,11618446245137⟩⟩,
        ⟨⟨true,1103843901279⟩,⟨true,1101723021042⟩⟩,
        ⟨⟨false,107156354277⟩,⟨false,107453592382⟩⟩,
        ⟨⟨true,10674746704⟩,⟨true,10636307495⟩⟩, ⟨⟨false,1073672192⟩,⟨false,1078450537⟩⟩,
        ⟨⟨true,110477703⟩,⟨true,109896517⟩⟩, ⟨⟨false,11378443⟩,⟨false,11448306⟩⟩,
        ⟨⟨true,1197793⟩,⟨true,1189351⟩⟩, ⟨⟨false,125249⟩,⟨false,126402⟩⟩,
        ⟨⟨true,13506⟩,⟨true,13198⟩⟩, ⟨⟨false,1323⟩,⟨false,1540⟩⟩, ⟨⟨true,267⟩,⟨true,67⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12395451659194⟩,⟨false,12408255732722⟩⟩, [
        ⟨⟨false,12340845410143⟩,⟨false,12353670224350⟩⟩,
        ⟨⟨true,1139653047814⟩,⟨true,1137456448224⟩⟩,
        ⟨⟨false,108770528501⟩,⟨false,109074017138⟩⟩,
        ⟨⟨true,10733591763⟩,⟨true,10694750584⟩⟩, ⟨⟨false,1073996230⟩,⟨false,1078793365⟩⟩,
        ⟨⟨true,110203882⟩,⟨true,109622623⟩⟩, ⟨⟨false,11332981⟩,⟨false,11402733⟩⟩,
        ⟨⟨true,1192070⟩,⟨true,1183607⟩⟩, ⟨⟨false,124566⟩,⟨false,125754⟩⟩,
        ⟨⟨true,13466⟩,⟨true,13107⟩⟩, ⟨⟨false,1299⟩,⟨false,1561⟩⟩, ⟨⟨true,297⟩,⟨true,49⟩⟩], [
        ⟨⟨false,12395451659194⟩,⟨false,12408255732722⟩⟩,
        ⟨⟨true,1145025261204⟩,⟨true,1142825918557⟩⟩,
        ⟨⟨false,109309776185⟩,⟨false,109614009269⟩⟩,
        ⟨⟨true,10788758654⟩,⟨true,10749794186⟩⟩, ⟨⟨false,1079687003⟩,⟨false,1084501765⟩⟩,
        ⟨⟨true,110800646⟩,⟨true,110217022⟩⟩, ⟨⟨false,11395594⟩,⟨false,11465646⟩⟩,
        ⟨⟨true,1198751⟩,⟨true,1190251⟩⟩, ⟨⟨false,125275⟩,⟨false,126476⟩⟩,
        ⟨⟨true,13538⟩,⟨true,13182⟩⟩, ⟨⟨false,1307⟩,⟨false,1572⟩⟩, ⟨⟨true,299⟩,⟨true,51⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12880952888221⟩,⟨false,12893980814187⟩⟩, [
        ⟨⟨false,12825994540322⟩,⟨false,12839044014441⟩⟩,
        ⟨⟨true,1158036938778⟩,⟨true,1155800904218⟩⟩,
        ⟨⟨false,109472283298⟩,⟨false,109778511121⟩⟩,
        ⟨⟨true,10760889731⟩,⟨true,10721893146⟩⟩, ⟨⟨false,1075056920⟩,⟨false,1079862166⟩⟩,
        ⟨⟨true,110246148⟩,⟨true,109664455⟩⟩, ⟨⟨false,11334625⟩,⟨false,11404441⟩⟩,
        ⟨⟨true,1192162⟩,⟨true,1183648⟩⟩, ⟨⟨false,124550⟩,⟨false,125786⟩⟩,
        ⟨⟨true,13498⟩,⟨true,13091⟩⟩, ⟨⟨false,1283⟩,⟨false,1593⟩⟩, ⟨⟨true,329⟩,⟨true,33⟩⟩], [
        ⟨⟨false,12880952888221⟩,⟨false,12893980814187⟩⟩,
        ⟨⟨true,1163422764489⟩,⟨true,1161183992924⟩⟩,
        ⟨⟨false,110012063173⟩,⟨false,110319036221⟩⟩,
        ⟨⟨true,10816077691⟩,⟨true,10776957747⟩⟩, ⟨⟨false,1080748532⟩,⟨false,1085571407⟩⟩,
        ⟨⟨true,110842947⟩,⟨true,110258889⟩⟩, ⟨⟨false,11397239⟩,⟨false,11467355⟩⟩,
        ⟨⟨true,1198843⟩,⟨true,1190292⟩⟩, ⟨⟨false,125259⟩,⟨false,126508⟩⟩,
        ⟨⟨true,13570⟩,⟨true,13166⟩⟩, ⟨⟨false,1291⟩,⟨false,1604⟩⟩, ⟨⟨true,331⟩,⟨true,35⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13177090586027⟩,⟨false,13190211102463⟩⟩, [
        ⟨⟨false,13122047783550⟩,⟨false,13135190153899⟩⟩,
        ⟨⟨true,1165005821512⟩,⟨true,1162749886226⟩⟩,
        ⟨⟨false,109640394889⟩,⟨false,109947553099⟩⟩,
        ⟨⟨true,10765101734⟩,⟨true,10726070331⟩⟩, ⟨⟨false,1075163120⟩,⟨false,1079969592⟩⟩,
        ⟨⟨true,110248961⟩,⟨true,109667189⟩⟩, ⟨⟨false,11334673⟩,⟨false,11404540⟩⟩,
        ⟨⟨true,1192194⟩,⟨true,1183632⟩⟩, ⟨⟨false,124534⟩,⟨false,125818⟩⟩,
        ⟨⟨true,13530⟩,⟨true,13075⟩⟩, ⟨⟨false,1267⟩,⟨false,1625⟩⟩, ⟨⟨true,361⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13177090586027⟩,⟨false,13190211102463⟩⟩,
        ⟨⟨true,1170393744136⟩,⟨true,1168135073285⟩⟩,
        ⟨⟨false,110180228116⟩,⟨false,110488131675⟩⟩,
        ⟨⟨true,10820291081⟩,⟨true,10781136316⟩⟩, ⟨⟨false,1080854769⟩,⟨false,1085678870⟩⟩,
        ⟨⟨true,110845761⟩,⟨true,110261623⟩⟩, ⟨⟨false,11397287⟩,⟨false,11467454⟩⟩,
        ⟨⟨true,1198875⟩,⟨true,1190276⟩⟩, ⟨⟨false,125243⟩,⟨false,126540⟩⟩,
        ⟨⟨true,13602⟩,⟨true,13150⟩⟩, ⟨⟨false,1275⟩,⟨false,1636⟩⟩, ⟨⟨true,363⟩,⟨true,19⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13356220362969⟩,⟨false,13369370312796⟩⟩, [
        ⟨⟨false,13301168605630⟩,⟨false,13314340472273⟩⟩,
        ⟨⟨true,1166637680060⟩,⟨true,1164371465203⟩⟩,
        ⟨⟨false,109658134981⟩,⟨false,109965505331⟩⟩,
        ⟨⟨true,10765319272⟩,⟨true,10726284032⟩⟩, ⟨⟨false,1075165821⟩,⟨false,1079972397⟩⟩,
        ⟨⟨true,110249025⟩,⟨true,109667204⟩⟩, ⟨⟨false,11334657⟩,⟨false,11404572⟩⟩,
        ⟨⟨true,1192226⟩,⟨true,1183616⟩⟩, ⟨⟨false,124518⟩,⟨false,125850⟩⟩,
        ⟨⟨true,13562⟩,⟨true,13059⟩⟩, ⟨⟨false,1251⟩,⟨false,1657⟩⟩, ⟨⟨true,393⟩,⟨true,1⟩⟩], [
        ⟨⟨false,13356220362969⟩,⟨false,13369370312796⟩⟩,
        ⟨⟨true,1172025710495⟩,⟨true,1169756760074⟩⟩,
        ⟨⟨false,110197969579⟩,⟨false,110506085291⟩⟩,
        ⟨⟨true,10820508639⟩,⟨true,10781350035⟩⟩, ⟨⟨false,1080857472⟩,⟨false,1085681675⟩⟩,
        ⟨⟨true,110845825⟩,⟨true,110261638⟩⟩, ⟨⟨false,11397271⟩,⟨false,11467486⟩⟩,
        ⟨⟨true,1198907⟩,⟨true,1190260⟩⟩, ⟨⟨false,125227⟩,⟨false,126572⟩⟩,
        ⟨⟨true,13634⟩,⟨true,13134⟩⟩, ⟨⟨false,1259⟩,⟨false,1668⟩⟩, ⟨⟨true,395⟩,⟨true,3⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13463664426374⟩,⟨false,13476831030618⟩⟩, [
        ⟨⟨false,13408610146787⟩,⟨false,13421798693915⟩⟩,
        ⟨⟨true,1166058409468⟩,⟨true,1163786221234⟩⟩,
        ⟨⟨false,109663117206⟩,⟨false,109970559758⟩⟩,
        ⟨⟨true,10765270992⟩,⟨true,10726234725⟩⟩, ⟨⟨false,1075166303⟩,⟨false,1079972939⟩⟩,
        ⟨⟨true,110249040⟩,⟨true,109667171⟩⟩, ⟨⟨false,11334641⟩,⟨false,11404604⟩⟩,
        ⟨⟨true,1192243⟩,⟨true,1183585⟩⟩, ⟨⟨false,124502⟩,⟨false,125882⟩⟩,
        ⟨⟨true,13579⟩,⟨true,13028⟩⟩, ⟨⟨false,1235⟩,⟨false,1689⟩⟩, ⟨⟨true,410⟩,⟨false,30⟩⟩], [
        ⟨⟨false,13463664426374⟩,⟨false,13476831030618⟩⟩,
        ⟨⟨true,1171446415391⟩,⟨true,1169171491822⟩⟩,
        ⟨⟨false,110202952060⟩,⟨false,110511139975⟩⟩,
        ⟨⟨true,10820460356⟩,⟨true,10781300726⟩⟩, ⟨⟨false,1080857954⟩,⟨false,1085682217⟩⟩,
        ⟨⟨true,110845840⟩,⟨true,110261605⟩⟩, ⟨⟨false,11397255⟩,⟨false,11467518⟩⟩,
        ⟨⟨true,1198924⟩,⟨true,1190229⟩⟩, ⟨⟨false,125211⟩,⟨false,126604⟩⟩,
        ⟨⟨true,13651⟩,⟨true,13103⟩⟩, ⟨⟨false,1243⟩,⟨false,1700⟩⟩, ⟨⟨true,412⟩,⟨false,28⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13527568924621⟩,⟨false,13540755544747⟩⟩, [
        ⟨⟨false,13472501273339⟩,⟨false,13485709904309⟩⟩,
        ⟨⟨true,1164782581600⟩,⟨true,1162506389407⟩⟩,
        ⟨⟨false,109689714748⟩,⟨false,109997306596⟩⟩,
        ⟨⟨true,10764694404⟩,⟨true,10725653315⟩⟩, ⟨⟨false,1075179224⟩,⟨false,1079986040⟩⟩,
        ⟨⟨true,110248764⟩,⟨true,109666844⟩⟩, ⟨⟨false,11334627⟩,⟨false,11404638⟩⟩,
        ⟨⟨true,1192259⟩,⟨true,1183553⟩⟩, ⟨⟨false,124486⟩,⟨false,125914⟩⟩,
        ⟨⟨true,13595⟩,⟨true,12996⟩⟩, ⟨⟨false,1219⟩,⟨false,1721⟩⟩, ⟨⟨true,426⟩,⟨false,62⟩⟩], [
        ⟨⟨false,13527568924621⟩,⟨false,13540755544747⟩⟩,
        ⟨⟨true,1170170297599⟩,⟨true,1167891370849⟩⟩,
        ⟨⟨false,110229556108⟩,⟨false,110537893317⟩⟩,
        ⟨⟨true,10819883619⟩,⟨true,10780719166⟩⟩, ⟨⟨false,1080870879⟩,⟨false,1085695320⟩⟩,
        ⟨⟨true,110845564⟩,⟨true,110261278⟩⟩, ⟨⟨false,11397241⟩,⟨false,11467552⟩⟩,
        ⟨⟨true,1198940⟩,⟨true,1190197⟩⟩, ⟨⟨false,125195⟩,⟨false,126636⟩⟩,
        ⟨⟨true,13667⟩,⟨true,13071⟩⟩, ⟨⟨false,1227⟩,⟨false,1732⟩⟩, ⟨⟨true,428⟩,⟨false,60⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13565261013719⟩,⟨false,13578465570276⟩⟩, [
        ⟨⟨false,13510170364457⟩,⟨false,13523397001659⟩⟩,
        ⟨⟨true,1163478328932⟩,⟨true,1161199336012⟩⟩,
        ⟨⟨false,109735538038⟩,⟨false,110043306063⟩⟩,
        ⟨⟨true,10763061157⟩,⟨true,10724011167⟩⟩, ⟨⟨false,1075238225⟩,⟨false,1080045500⟩⟩,
        ⟨⟨true,110246627⟩,⟨true,109664639⟩⟩, ⟨⟨false,11334684⟩,⟨false,11404743⟩⟩,
        ⟨⟨true,1192275⟩,⟨true,1183521⟩⟩, ⟨⟨false,124470⟩,⟨false,125946⟩⟩,
        ⟨⟨true,13611⟩,⟨true,12964⟩⟩, ⟨⟨false,1203⟩,⟨false,1753⟩⟩, ⟨⟨true,442⟩,⟨false,94⟩⟩], [
        ⟨⟨false,13565261013719⟩,⟨false,13578465570276⟩⟩,
        ⟨⟨true,1168865225294⟩,⟨true,1166583498855⟩⟩,
        ⟨⟨false,110275409019⟩,⟨false,110583922413⟩⟩,
        ⟨⟨true,10818249288⟩,⟨true,10779075931⟩⟩, ⟨⟨false,1080929920⟩,⟨false,1085754819⟩⟩,
        ⟨⟨true,110843424⟩,⟨true,110259072⟩⟩, ⟨⟨false,11397298⟩,⟨false,11467657⟩⟩,
        ⟨⟨true,1198956⟩,⟨true,1190165⟩⟩, ⟨⟨false,125179⟩,⟨false,126668⟩⟩,
        ⟨⟨true,13683⟩,⟨true,13039⟩⟩, ⟨⟨false,1211⟩,⟨false,1764⟩⟩, ⟨⟨true,444⟩,⟨false,92⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13587307468535⟩,⟨false,13600526200138⟩⟩, [
        ⟨⟨false,13532189716958⟩,⟨false,13545430584061⟩⟩,
        ⟨⟨true,1162391532319⟩,⟨true,1160110538035⟩⟩,
        ⟨⟨false,109789568445⟩,⟨false,110097506823⟩⟩,
        ⟨⟨true,10760355371⟩,⟨true,10721293448⟩⟩, ⟨⟨false,1075374685⟩,⟨false,1080182769⟩⟩,
        ⟨⟨true,110239716⟩,⟨true,109657635⟩⟩, ⟨⟨false,11335014⟩,⟨false,11405124⟩⟩,
        ⟨⟨true,1192281⟩,⟨true,1183479⟩⟩, ⟨⟨false,124454⟩,⟨false,125978⟩⟩,
        ⟨⟨true,13627⟩,⟨true,12932⟩⟩, ⟨⟨false,1187⟩,⟨false,1785⟩⟩, ⟨⟨true,458⟩,⟨false,126⟩⟩], [
        ⟨⟨false,13587307468535⟩,⟨false,13600526200138⟩⟩,
        ⟨⟨true,1167777071483⟩,⟨true,1165493344589⟩⟩,
        ⟨⟨false,110329507881⟩,⟨false,110638191669⟩⟩,
        ⟨⟨true,10815540023⟩,⟨true,10776354728⟩⟩, ⟨⟨false,1081066555⟩,⟨false,1085892265⟩⟩,
        ⟨⟨true,110836507⟩,⟨true,110252059⟩⟩, ⟨⟨false,11397629⟩,⟨false,11468039⟩⟩,
        ⟨⟨true,1198962⟩,⟨true,1190123⟩⟩, ⟨⟨false,125163⟩,⟨false,126700⟩⟩,
        ⟨⟨true,13699⟩,⟨true,13007⟩⟩, ⟨⟨false,1195⟩,⟨false,1796⟩⟩, ⟨⟨true,460⟩,⟨false,124⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13600095305445⟩,⟨false,13613324452791⟩⟩, [
        ⟨⟨false,13544951086551⟩,⟨false,13558202405863⟩⟩,
        ⟨⟨true,1161572701784⟩,⟨true,1159290250478⟩⟩,
        ⟨⟨false,109842336048⟩,⟨false,110150424272⟩⟩,
        ⟨⟨true,10756939989⟩,⟨true,10717864760⟩⟩, ⟨⟨false,1075596695⟩,⟨false,1080405904⟩⟩,
        ⟨⟨true,110225243⟩,⟨true,109643033⟩⟩, ⟨⟨false,11335942⟩,⟨false,11406105⟩⟩,
        ⟨⟨true,1192243⟩,⟨true,1183391⟩⟩, ⟨⟨false,124438⟩,⟨false,126010⟩⟩,
        ⟨⟨true,13643⟩,⟨true,12900⟩⟩, ⟨⟨false,1171⟩,⟨false,1817⟩⟩, ⟨⟨true,474⟩,⟨false,158⟩⟩], [
        ⟨⟨false,13600095305445⟩,⟨false,13613324452791⟩⟩,
        ⟨⟨true,1166956527811⟩,⟨true,1164671344504⟩⟩,
        ⟨⟨false,110382386849⟩,⟨false,110691220564⟩⟩,
        ⟨⟨true,10812117373⟩,⟨true,10772918757⟩⟩, ⟨⟨false,1081289042⟩,⟨false,1086115879⟩⟩,
        ⟨⟨true,110822003⟩,⟨true,110237422⟩⟩, ⟨⟨false,11398559⟩,⟨false,11469022⟩⟩,
        ⟨⟨true,1198923⟩,⟨true,1190035⟩⟩, ⟨⟨false,125147⟩,⟨false,126732⟩⟩,
        ⟨⟨true,13715⟩,⟨true,12975⟩⟩, ⟨⟨false,1179⟩,⟨false,1828⟩⟩, ⟨⟨true,476⟩,⟨false,156⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13607451025394⟩,⟨false,13620687458548⟩⟩, [
        ⟨⟨false,13552283752731⟩,⟨false,13565542378524⟩⟩,
        ⟨⟨true,1160993065812⟩,⟨true,1158709556948⟩⟩,
        ⟨⟨false,109888287751⟩,⟨false,110196500230⟩⟩,
        ⟨⟨true,10753286528⟩,⟨true,10714198045⟩⟩, ⟨⟨false,1075888005⟩,⟨false,1080698561⟩⟩,
        ⟨⟨true,110201970⟩,⟨true,109619585⟩⟩, ⟨⟨false,11337788⟩,⟨false,11408009⟩⟩,
        ⟨⟨true,1192117⟩,⟨true,1183216⟩⟩, ⟨⟨false,124425⟩,⟨false,126045⟩⟩,
        ⟨⟨true,13659⟩,⟨true,12868⟩⟩, ⟨⟨false,1155⟩,⟨false,1849⟩⟩, ⟨⟨true,490⟩,⟨false,190⟩⟩], [
        ⟨⟨false,13607451025394⟩,⟨false,13620687458548⟩⟩,
        ⟨⟨true,1166375058850⟩,⟨true,1164088818029⟩⟩,
        ⟨⟨false,110428484710⟩,⟨false,110737442813⟩⟩,
        ⟨⟨true,10808452223⟩,⟨true,10769240333⟩⟩, ⟨⟨false,1081581292⟩,⟨false,1086409475⟩⟩,
        ⟨⟨true,110798655⟩,⟨true,110213898⟩⟩, ⟨⟨false,11400409⟩,⟨false,11470933⟩⟩,
        ⟨⟨true,1198797⟩,⟨true,1189860⟩⟩, ⟨⟨false,125134⟩,⟨false,126767⟩⟩,
        ⟨⟨true,13731⟩,⟨true,12943⟩⟩, ⟨⟨false,1163⟩,⟨false,1860⟩⟩, ⟨⟨true,492⟩,⟨false,188⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13611646905342⟩,⟨false,13624888251615⟩⟩, [
        ⟨⟨false,13556461065315⟩,⟨false,13569724613714⟩⟩,
        ⟨⟨true,1160600368334⟩,⟨true,1158316106001⟩⟩,
        ⟨⟨false,109925280607⟩,⟨false,110233592163⟩⟩,
        ⟨⟨true,10749794576⟩,⟨true,10710693852⟩⟩, ⟨⟨false,1076218306⟩,⟨false,1081030316⟩⟩,
        ⟨⟨true,110170681⟩,⟨true,109588090⟩⟩, ⟨⟨false,11340738⟩,⟨false,11411024⟩⟩,
        ⟨⟨true,1191857⟩,⟨true,1182906⟩⟩, ⟨⟨false,124429⟩,⟨false,126097⟩⟩,
        ⟨⟨true,13675⟩,⟨true,12836⟩⟩, ⟨⟨false,1139⟩,⟨false,1881⟩⟩, ⟨⟨true,506⟩,⟨false,222⟩⟩], [
        ⟨⟨false,13611646905342⟩,⟨false,13624888251615⟩⟩,
        ⟨⟨true,1165980608636⟩,⟨true,1163693613890⟩⟩,
        ⟨⟨false,110465643364⟩,⟨false,110774700717⟩⟩,
        ⟨⟨true,10804944555⟩,⟨true,10765720394⟩⟩, ⟨⟨false,1081913085⟩,⟨false,1086742725⟩⟩,
        ⟨⟨true,110767224⟩,⟨true,110182260⟩⟩, ⟨⟨false,11403374⟩,⟨false,11473964⟩⟩,
        ⟨⟨true,1198537⟩,⟨true,1189550⟩⟩, ⟨⟨false,125138⟩,⟨false,126819⟩⟩,
        ⟨⟨true,13747⟩,⟨true,12911⟩⟩, ⟨⟨false,1147⟩,⟨false,1892⟩⟩, ⟨⟨true,508⟩,⟨false,220⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13614020413287⟩,⟨false,13627264977655⟩⟩, [
        ⟨⟨false,13558820462388⟩,⟨false,13572087231385⟩⟩,
        ⟨⟨true,1160343098899⟩,⟨true,1158058311085⟩⟩,
        ⟨⟨false,109953376961⟩,⟨false,110261765320⟩⟩,
        ⟨⟨true,10746721440⟩,⟨true,10707610055⟩⟩, ⟨⟨false,1076554950⟩,⟨false,1081368412⟩⟩,
        ⟨⟨true,110133766⟩,⟨true,109550944⟩⟩, ⟨⟨false,11344776⟩,⟨false,11415130⟩⟩,
        ⟨⟨true,1191436⟩,⟨true,1182431⟩⟩, ⟨⟨false,124454⟩,⟨false,126170⟩⟩,
        ⟨⟨true,13691⟩,⟨true,12804⟩⟩, ⟨⟨false,1123⟩,⟨false,1913⟩⟩, ⟨⟨true,522⟩,⟨false,254⟩⟩], [
        ⟨⟨false,13614020413287⟩,⟨false,13627264977655⟩⟩,
        ⟨⟨true,1165721795732⟩,⟨true,1163434274702⟩⟩,
        ⟨⟨false,110493908812⟩,⟨false,110803043169⟩⟩,
        ⟨⟨true,10801852866⟩,⟨true,10762618005⟩⟩, ⟨⟨false,1082251769⟩,⟨false,1087082863⟩⟩,
        ⟨⟨true,110730084⟩,⟨true,110144892⟩⟩, ⟨⟨false,11407433⟩,⟨false,11478097⟩⟩,
        ⟨⟨true,1198110⟩,⟨true,1189074⟩⟩, ⟨⟨false,125163⟩,⟨false,126892⟩⟩,
        ⟨⟨true,13763⟩,⟨true,12879⟩⟩, ⟨⟨false,1131⟩,⟨false,1924⟩⟩, ⟨⟨true,524⟩,⟨false,252⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,716645971676⟩,⟨false,726463039781⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,716645971676⟩,⟨false,726463039781⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z92B1
