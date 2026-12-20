import Discharge.CalEarly.P3Z1D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z1B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z1D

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

private def midA : Iv := ⟨⟨false,22338742701706⟩,⟨false,22340783072091⟩⟩
private def halfA : Iv := ⟨⟨false,4004391563787⟩,⟨false,4004455074800⟩⟩
private def midB : Iv := ⟨⟨false,30557594746954⟩,⟨false,30558646687654⟩⟩
private def halfB : Iv := ⟨⟨false,4213408540762⟩,⟨false,4214460481462⟩⟩
private def midDiff : Iv := ⟨⟨true,8218852045252⟩,⟨true,8217863615560⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131789638022⟩,⟨true,4131737488140⟩⟩,
    ⟨⟨false,131892386180⟩,⟨false,131893319218⟩⟩, ⟨⟨false,1164327940⟩,⟨false,1164418928⟩⟩,
    ⟨⟨true,13633334⟩,⟨true,13633193⟩⟩, ⟨⟨true,1033188⟩,⟨true,1033094⟩⟩,
    ⟨⟨false,11016⟩,⟨false,11021⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131733203870⟩,⟨false,4131793958395⟩⟩,
    ⟨⟨false,134195943004⟩,⟨false,134231991338⟩⟩, ⟨⟨false,1500208360⟩,⟨false,1500884723⟩⟩,
    ⟨⟨true,13276143⟩,⟨true,13262975⟩⟩, ⟨⟨true,1391882⟩,⟨true,1390564⟩⟩,
    ⟨⟨false,6682⟩,⟨false,6707⟩⟩, ⟨⟨false,2217⟩,⟨false,2227⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1751730191447⟩,⟨false,1752303027723⟩⟩, [
        ⟨⟨false,1740759793232⟩,⟨false,1741337788420⟩⟩,
        ⟨⟨true,195059099235⟩,⟨true,194905133147⟩⟩,
        ⟨⟨false,21852713505⟩,⟨false,21880205958⟩⟩, ⟨⟨true,2457727515⟩,⟨true,2453467023⟩⟩,
        ⟨⟨false,275830315⟩,⟨false,276444159⟩⟩, ⟨⟨true,31136227⟩,⟨true,31051587⟩⟩,
        ⟨⟨false,3500231⟩,⟨false,3511586⟩⟩, ⟨⟨true,396575⟩,⟨true,395056⟩⟩,
        ⟨⟨false,44632⟩,⟨false,44859⟩⟩, ⟨⟨true,5100⟩,⟨true,5029⟩⟩,
        ⟨⟨false,546⟩,⟨false,600⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1751730191447⟩,⟨false,1752303027723⟩⟩,
        ⟨⟨true,196290797724⟩,⟨true,196136821147⟩⟩,
        ⟨⟨false,21991186790⟩,⟨false,22018748119⟩⟩, ⟨⟨true,2473331808⟩,⟨true,2469055778⟩⟩,
        ⟨⟨false,277587549⟩,⟨false,278204042⟩⟩, ⟨⟨true,31334967⟩,⟨true,31249930⟩⟩,
        ⟨⟨false,3522646⟩,⟨false,3534058⟩⟩, ⟨⟨true,399120⟩,⟨true,397591⟩⟩,
        ⟨⟨false,44919⟩,⟨false,45147⟩⟩, ⟨⟨true,5134⟩,⟨true,5062⟩⟩,
        ⟨⟨false,552⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3034316916897⟩,⟨false,3035260508911⟩⟩, [
        ⟨⟨false,3017253046140⟩,⟨false,3018205577461⟩⟩,
        ⟨⟨true,319561770964⟩,⟨true,319305918572⟩⟩,
        ⟨⟨false,33998448264⟩,⟨false,34042434316⟩⟩, ⟨⟨true,3647985798⟩,⟨true,3641455736⟩⟩,
        ⟨⟨false,392237241⟩,⟨false,393139399⟩⟩, ⟨⟨true,42597638⟩,⟨true,42478042⟩⟩,
        ⟨⟨false,4623783⟩,⟨false,4639271⟩⟩, ⟨⟨true,507734⟩,⟨true,505708⟩⟩,
        ⟨⟨false,55531⟩,⟨false,55849⟩⟩, ⟨⟨true,6212⟩,⟨true,6085⟩⟩,
        ⟨⟨false,627⟩,⟨false,731⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3034316916897⟩,⟨false,3035260508911⟩⟩,
        ⟨⟨true,321389443785⟩,⟨true,321133620904⟩⟩,
        ⟨⟨false,34195323402⟩,⟨false,34239407495⟩⟩, ⟨⟨true,3669329033⟩,⟨true,3662777245⟩⟩,
        ⟨⟨false,394558184⟩,⟨false,395463929⟩⟩, ⟨⟨true,42852027⟩,⟨true,42731910⟩⟩,
        ⟨⟨false,4651676⟩,⟨false,4667238⟩⟩, ⟨⟨true,510822⟩,⟨true,508785⟩⟩,
        ⟨⟨false,55871⟩,⟨false,56195⟩⟩, ⟨⟨true,6249⟩,⟨true,6124⟩⟩,
        ⟨⟨false,633⟩,⟨false,737⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3965657165355⟩,⟨false,3966834684295⟩⟩, [
        ⟨⟨false,3945388477146⟩,⟨false,3946577530566⟩⟩,
        ⟨⟨true,396548562579⟩,⟨true,396225595122⟩⟩,
        ⟨⟨false,40389526286⟩,⟨false,40443152496⟩⟩, ⟨⟨true,4181498240⟩,⟨true,4173816901⟩⟩,
        ⟨⟨false,436691776⟩,⟨false,437719999⟩⟩, ⟨⟨true,46331976⟩,⟨true,46199227⟩⟩,
        ⟨⟨false,4936002⟩,⟨false,4952845⟩⟩, ⟨⟨true,534141⟩,⟨true,531951⟩⟩,
        ⟨⟨false,57724⟩,⟨false,58099⟩⟩, ⟨⟨true,6423⟩,⟨true,6247⟩⟩,
        ⟨⟨false,618⟩,⟨false,771⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3965657165355⟩,⟨false,3966834684295⟩⟩,
        ⟨⟨true,398643149689⟩,⟨true,398320252763⟩⟩,
        ⟨⟨false,40608693550⟩,⟨false,40662429401⟩⟩, ⟨⟨true,4204709780⟩,⟨true,4197004453⟩⟩,
        ⟨⟨false,439169294⟩,⟨false,440201406⟩⟩, ⟨⟨true,46599568⟩,⟨true,46466260⟩⟩,
        ⟨⟨false,4965006⟩,⟨false,4981926⟩⟩, ⟨⟨true,537323⟩,⟨true,535121⟩⟩,
        ⟨⟨false,58070⟩,⟨false,58450⟩⟩, ⟨⟨true,6461⟩,⟨true,6286⟩⟩,
        ⟨⟨false,624⟩,⟨false,777⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4636363035472⟩,⟨false,4637683631121⟩⟩, [
        ⟨⟨false,4614526961240⟩,⟨false,4615860758827⟩⟩,
        ⟨⟨true,442246007775⟩,⟨true,441878902291⟩⟩,
        ⟨⟨false,43516189309⟩,⟨false,43575266203⟩⟩, ⟨⟨true,4396982734⟩,⟨true,4388754147⟩⟩,
        ⟨⟨false,451521275⟩,⟨false,452599579⟩⟩, ⟨⟨true,47363133⟩,⟨true,47226005⟩⟩,
        ⟨⟨false,5007326⟩,⟨false,5024567⟩⟩, ⟨⟨true,539166⟩,⟨true,536903⟩⟩,
        ⟨⟨false,58047⟩,⟨false,58474⟩⟩, ⟨⟨true,6472⟩,⟨true,6247⟩⟩,
        ⟨⟨false,602⟩,⟨false,803⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4636363035472⟩,⟨false,4637683631121⟩⟩,
        ⟨⟨true,444448315154⟩,⟨true,444081307848⟩⟩,
        ⟨⟨false,43742790642⟩,⟨false,43801981461⟩⟩, ⟨⟨true,4420709751⟩,⟨true,4412456436⟩⟩,
        ⟨⟨false,454034554⟩,⟨false,455116837⟩⟩, ⟨⟨true,47633227⟩,⟨true,47495529⟩⟩,
        ⟨⟨false,5036505⟩,⟨false,5053822⟩⟩, ⟨⟨true,542360⟩,⟨true,540085⟩⟩,
        ⟨⟨false,58393⟩,⟨false,58825⟩⟩, ⟨⟨true,6510⟩,⟨true,6286⟩⟩,
        ⟨⟨false,608⟩,⟨false,809⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5115387779127⟩,⟨false,5116792452888⟩⟩, [
        ⟨⟨false,5092860871464⟩,⟨false,5094279736554⟩⟩,
        ⟨⟨true,467870705438⟩,⟨true,467474549929⟩⟩,
        ⟨⟨false,44894378064⟩,⟨false,44956393358⟩⟩, ⟨⟨true,4471878517⟩,⟨true,4463413277⟩⟩,
        ⟨⟨false,455589413⟩,⟨false,456685028⟩⟩, ⟨⟨true,47587263⟩,⟨true,47448910⟩⟩,
        ⟨⟨false,5019589⟩,⟨false,5036947⟩⟩, ⟨⟨true,539876⟩,⟨true,537559⟩⟩,
        ⟨⟨false,58061⟩,⟨false,58536⟩⟩, ⟨⟨true,6504⟩,⟨true,6231⟩⟩,
        ⟨⟨false,586⟩,⟨false,835⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5115387779127⟩,⟨false,5116792452888⟩⟩,
        ⟨⟨true,470110422290⟩,⟨true,469714379311⟩⟩,
        ⟨⟨false,45123018611⟩,⟨false,45185149269⟩⟩, ⟨⟨true,4495717480⟩,⟨true,4487227308⟩⟩,
        ⟨⟨false,458108851⟩,⟨false,459208460⟩⟩, ⟨⟨true,47857702⟩,⟨true,47718777⟩⟩,
        ⟨⟨false,5048788⟩,⟨false,5066219⟩⟩, ⟨⟨true,543070⟩,⟨true,540743⟩⟩,
        ⟨⟨false,58407⟩,⟨false,58887⟩⟩, ⟨⟨true,6542⟩,⟨true,6270⟩⟩,
        ⟨⟨false,592⟩,⟨false,841⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5454689365660⟩,⟨false,5456140782520⟩⟩, [
        ⟨⟨false,5431904445097⟩,⟨false,5433370578612⟩⟩,
        ⟨⟨true,481019334180⟩,⟨true,480603981585⟩⟩,
        ⟨⟨false,45408939655⟩,⟨false,45472422912⟩⟩, ⟨⟨true,4492363988⟩,⟨true,4483810776⟩⟩,
        ⟨⟨false,456406668⟩,⟨false,457507087⟩⟩, ⟨⟨true,47620595⟩,⟨true,47481969⟩⟩,
        ⟨⟨false,5020917⟩,⟨false,5038332⟩⟩, ⟨⟨true,539955⟩,⟨true,537590⟩⟩,
        ⟨⟨false,58045⟩,⟨false,58568⟩⟩, ⟨⟨true,6536⟩,⟨true,6215⟩⟩,
        ⟨⟨false,570⟩,⟨false,867⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5454689365660⟩,⟨false,5456140782520⟩⟩,
        ⟨⟨true,483269273131⟩,⟨true,482854038622⟩⟩,
        ⟨⟨false,45637989990⟩,⟨false,45701589029⟩⟩, ⟨⟨true,4516219576⟩,⟨true,4507641392⟩⟩,
        ⟨⟨false,458926781⟩,⟨false,460031198⟩⟩, ⟨⟨true,47891065⟩,⟨true,47751863⟩⟩,
        ⟨⟨false,5050119⟩,⟨false,5067604⟩⟩, ⟨⟨true,543149⟩,⟨true,540774⟩⟩,
        ⟨⟨false,58391⟩,⟨false,58919⟩⟩, ⟨⟨true,6574⟩,⟨true,6254⟩⟩,
        ⟨⟨false,576⟩,⟨false,873⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5693039793745⟩,⟨false,5694515058177⟩⟩, [
        ⟨⟨false,5670184521930⟩,⟨false,5671674731646⟩⟩,
        ⟨⟨true,486720376613⟩,⟨true,486292243385⟩⟩,
        ⟨⟨false,45549073770⟩,⟨false,45613190265⟩⟩, ⟨⟨true,4495938836⟩,⟨true,4487361044⟩⟩,
        ⟨⟨false,456498800⟩,⟨false,457600125⟩⟩, ⟨⟨true,47623088⟩,⟨true,47484389⟩⟩,
        ⟨⟨false,5020959⟩,⟨false,5038422⟩⟩, ⟨⟨true,539987⟩,⟨true,537574⟩⟩,
        ⟨⟨false,58029⟩,⟨false,58600⟩⟩, ⟨⟨true,6568⟩,⟨true,6199⟩⟩,
        ⟨⟨false,554⟩,⟨false,899⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5693039793745⟩,⟨false,5694515058177⟩⟩,
        ⟨⟨true,488972096520⟩,⟨true,488544082622⟩⟩,
        ⟨⟨false,45778170362⟩,⟨false,45842402728⟩⟩, ⟨⟨true,4519795653⟩,⟨true,4511192887⟩⟩,
        ⟨⟨false,459018947⟩,⟨false,460124269⟩⟩, ⟨⟨true,47893558⟩,⟨true,47754283⟩⟩,
        ⟨⟨false,5050161⟩,⟨false,5067695⟩⟩, ⟨⟨true,543181⟩,⟨true,540758⟩⟩,
        ⟨⟨false,58375⟩,⟨false,58951⟩⟩, ⟨⟨true,6606⟩,⟨true,6238⟩⟩,
        ⟨⟨false,560⟩,⟨false,905⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5859093312945⟩,⟨false,5860578937305⟩⟩, [
        ⟨⟨false,5836229789211⟩,⟨false,5837730412546⟩⟩,
        ⟨⟨true,488215456338⟩,⟨true,487778724552⟩⟩,
        ⟨⟨false,45565433858⟩,⟨false,45629729220⟩⟩, ⟨⟨true,4496141507⟩,⟨true,4487560428⟩⟩,
        ⟨⟨false,456501357⟩,⟨false,457602777⟩⟩, ⟨⟨true,47623151⟩,⟨true,47484402⟩⟩,
        ⟨⟨false,5020943⟩,⟨false,5038454⟩⟩, ⟨⟨true,540019⟩,⟨true,537558⟩⟩,
        ⟨⟨false,58013⟩,⟨false,58632⟩⟩, ⟨⟨true,6600⟩,⟨true,6183⟩⟩,
        ⟨⟨false,538⟩,⟨false,931⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5859093312945⟩,⟨false,5860578937305⟩⟩,
        ⟨⟨true,490467276771⟩,⟨true,490030664297⟩⟩,
        ⟨⟨false,45794531744⟩,⟨false,45858942989⟩⟩, ⟨⟨true,4519998342⟩,⟨true,4511392287⟩⟩,
        ⟨⟨false,459021504⟩,⟨false,460126921⟩⟩, ⟨⟨true,47893621⟩,⟨true,47754296⟩⟩,
        ⟨⟨false,5050145⟩,⟨false,5067727⟩⟩, ⟨⟨true,543213⟩,⟨true,540742⟩⟩,
        ⟨⟨false,58359⟩,⟨false,58983⟩⟩, ⟨⟨true,6638⟩,⟨true,6222⟩⟩,
        ⟨⟨false,544⟩,⟨false,937⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5973822586713⟩,⟨false,5975315326909⟩⟩, [
        ⟨⟨false,5950955909908⟩,⟨false,5952463676669⟩⟩,
        ⟨⟨true,487529021016⟩,⟨true,487086417867⟩⟩,
        ⟨⟨false,45571672476⟩,⟨false,45636047397⟩⟩, ⟨⟨true,4496077501⟩,⟨true,4487495211⟩⟩,
        ⟨⟨false,456502044⟩,⟨false,457603522⟩⟩, ⟨⟨true,47623164⟩,⟨true,47484367⟩⟩,
        ⟨⟨false,5020927⟩,⟨false,5038486⟩⟩, ⟨⟨true,540036⟩,⟨true,537527⟩⟩,
        ⟨⟨false,57997⟩,⟨false,58664⟩⟩, ⟨⟨true,6617⟩,⟨true,6152⟩⟩,
        ⟨⟨false,522⟩,⟨false,963⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5973822586713⟩,⟨false,5975315326909⟩⟩,
        ⟨⟨true,489780809004⟩,⟨true,489338325446⟩⟩,
        ⟨⟨false,45800770718⟩,⟨false,45865261528⟩⟩, ⟨⟨true,4519934334⟩,⟨true,4511327065⟩⟩,
        ⟨⟨false,459022191⟩,⟨false,460127666⟩⟩, ⟨⟨true,47893634⟩,⟨true,47754261⟩⟩,
        ⟨⟨false,5050129⟩,⟨false,5067759⟩⟩, ⟨⟨true,543230⟩,⟨true,540711⟩⟩,
        ⟨⟨false,58343⟩,⟨false,59015⟩⟩, ⟨⟨true,6655⟩,⟨true,6191⟩⟩,
        ⟨⟨false,528⟩,⟨false,969⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6052435397166⟩,⟨false,6053936312423⟩⟩, [
        ⟨⟨false,6029550508920⟩,⟨false,6031066528464⟩⟩,
        ⟨⟨true,485875672682⟩,⟨true,485428994804⟩⟩,
        ⟨⟨false,45607931419⟩,⟨false,45672469032⟩⟩, ⟨⟨true,4495251953⟩,⟨true,4486663962⟩⟩,
        ⟨⟨false,456521456⟩,⟨false,457623142⟩⟩, ⟨⟨true,47622719⟩,⟨true,47483868⟩⟩,
        ⟨⟨false,5020917⟩,⟨false,5038524⟩⟩, ⟨⟨true,540052⟩,⟨true,537495⟩⟩,
        ⟨⟨false,57981⟩,⟨false,58696⟩⟩, ⟨⟨true,6633⟩,⟨true,6120⟩⟩,
        ⟨⟨false,506⟩,⟨false,995⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6052435397166⟩,⟨false,6053936312423⟩⟩,
        ⟨⟨true,488127045892⟩,⟨true,487680488650⟩⟩,
        ⟨⟨false,45837039420⟩,⟨false,45901692922⟩⟩, ⟨⟨true,4519108549⟩,⟨true,4510495582⟩⟩,
        ⟨⟨false,459041610⟩,⟨false,460147292⟩⟩, ⟨⟨true,47893188⟩,⟨true,47753762⟩⟩,
        ⟨⟨false,5050119⟩,⟨false,5067797⟩⟩, ⟨⟨true,543246⟩,⟨true,540679⟩⟩,
        ⟨⟨false,58327⟩,⟨false,59047⟩⟩, ⟨⟨true,6671⟩,⟨true,6159⟩⟩,
        ⟨⟨false,512⟩,⟨false,1001⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6105856696081⟩,⟨false,6107365425329⟩⟩, [
        ⟨⟨false,6082936302725⟩,⟨false,6084460227003⟩⟩,
        ⟨⟨true,483945506017⟩,⟨true,483495962363⟩⟩,
        ⟨⟨false,45678728008⟩,⟨false,45743461639⟩⟩, ⟨⟨true,4492618647⟩,⟨true,4484019954⟩⟩,
        ⟨⟨false,456620696⟩,⟨false,457722974⟩⟩, ⟨⟨true,47618954⟩,⟨true,47480029⟩⟩,
        ⟨⟨false,5021039⟩,⟨false,5038695⟩⟩, ⟨⟨true,540068⟩,⟨true,537463⟩⟩,
        ⟨⟨false,57965⟩,⟨false,58728⟩⟩, ⟨⟨true,6649⟩,⟨true,6088⟩⟩,
        ⟨⟨false,490⟩,⟨false,1027⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6105856696081⟩,⟨false,6107365425329⟩⟩,
        ⟨⟨true,486195558590⟩,⟨true,485746137240⟩⟩,
        ⟨⟨false,45907885801⟩,⟨false,45972735308⟩⟩, ⟨⟨true,4516473344⟩,⟨true,4507849667⟩⟩,
        ⟨⟨false,459140924⟩,⟨false,460247197⟩⟩, ⟨⟨true,47889422⟩,⟨true,47749921⟩⟩,
        ⟨⟨false,5050241⟩,⟨false,5067968⟩⟩, ⟨⟨true,543262⟩,⟨true,540647⟩⟩,
        ⟨⟨false,58311⟩,⟨false,59079⟩⟩, ⟨⟨true,6687⟩,⟨true,6127⟩⟩,
        ⟨⟨false,496⟩,⟨false,1033⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6141859606158⟩,⟨false,6143375134973⟩⟩, [
        ⟨⟨false,6118891364702⟩,⟨false,6120422172646⟩⟩,
        ⟨⟨true,482099625741⟩,⟨true,481648043371⟩⟩,
        ⟨⟨false,45774177036⟩,⟨false,45839106164⟩⟩, ⟨⟨true,4487647546⟩,⟨true,4479034255⟩⟩,
        ⟨⟨false,456881396⟩,⟨false,457984715⟩⟩, ⟨⟨true,47605212⟩,⟨true,47466173⟩⟩,
        ⟨⟨false,5021747⟩,⟨false,5039455⟩⟩, ⟨⟨true,540053⟩,⟨true,537400⟩⟩,
        ⟨⟨false,57949⟩,⟨false,58760⟩⟩, ⟨⟨true,6665⟩,⟨true,6056⟩⟩,
        ⟨⟨false,474⟩,⟨false,1059⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6141859606158⟩,⟨false,6143375134973⟩⟩,
        ⟨⟨true,484347186424⟩,⟨true,483895728290⟩⟩,
        ⟨⟨false,46003465528⟩,⟨false,46068510538⟩⟩, ⟨⟨true,4511495341⟩,⟨true,4502857060⟩⟩,
        ⟨⟨false,459401990⟩,⟨false,460509306⟩⟩, ⟨⟨true,47875658⟩,⟨true,47736046⟩⟩,
        ⟨⟨false,5050950⟩,⟨false,5068728⟩⟩, ⟨⟨true,543247⟩,⟨true,540584⟩⟩,
        ⟨⟨false,58295⟩,⟨false,59111⟩⟩, ⟨⟨true,6703⟩,⟨true,6095⟩⟩,
        ⟨⟨false,480⟩,⟨false,1065⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6165923328546⟩,⟨false,6167444434451⟩⟩, [
        ⟨⟨false,6142901491431⟩,⟨false,6144437945490⟩⟩,
        ⟨⟨true,480500884328⟩,⟨true,480047839112⟩⟩,
        ⟨⟨false,45881089296⟩,⟨false,45946195796⟩⟩, ⟨⟨true,4480467012⟩,⟨true,4471836704⟩⟩,
        ⟨⟨false,457365717⟩,⟨false,458470552⟩⟩, ⟨⟨true,47572428⟩,⟨true,47433219⟩⟩,
        ⟨⟨false,5023955⟩,⟨false,5041721⟩⟩, ⟨⟨true,539925⟩,⟨true,537223⟩⟩,
        ⟨⟨false,57935⟩,⟨false,58794⟩⟩, ⟨⟨true,6681⟩,⟨true,6024⟩⟩,
        ⟨⟨false,458⟩,⟨false,1091⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6165923328546⟩,⟨false,6167444434451⟩⟩,
        ⟨⟨true,482744845466⟩,⟨true,482291926315⟩⟩,
        ⟨⟨false,46110620585⟩,⟨false,46175843009⟩⟩, ⟨⟨true,4504298360⟩,⟨true,4495643047⟩⟩,
        ⟨⟨false,459887428⟩,⟨false,460996265⟩⟩, ⟨⟨true,47842798⟩,⟨true,47703016⟩⟩,
        ⟨⟨false,5053163⟩,⟨false,5071000⟩⟩, ⟨⟨true,543119⟩,⟨true,540406⟩⟩,
        ⟨⟨false,58281⟩,⟨false,59145⟩⟩, ⟨⟨true,6719⟩,⟨true,6063⟩⟩,
        ⟨⟨false,464⟩,⟨false,1097⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6181874407015⟩,⟨false,6183399899091⟩⟩, [
        ⟨⟨false,6158798949568⟩,⟨false,6160339841886⟩⟩,
        ⟨⟨true,479198933191⟩,⟨true,478744823977⟩⟩,
        ⟨⟨false,45988019398⟩,⟨false,46053278205⟩⟩, ⟨⟨true,4471659349⟩,⟨true,4463011273⟩⟩,
        ⟨⟨false,458093273⟩,⟨false,459200015⟩⟩, ⟨⟨true,47512178⟩,⟨true,47372731⟩⟩,
        ⟨⟨false,5028938⟩,⟨false,5046771⟩⟩, ⟨⟨true,539532⟩,⟨true,536781⟩⟩,
        ⟨⟨false,57946⟩,⟨false,58854⟩⟩, ⟨⟨true,6697⟩,⟨true,5992⟩⟩,
        ⟨⟨false,442⟩,⟨false,1123⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6181874407015⟩,⟨false,6183399899091⟩⟩,
        ⟨⟨true,481438477663⟩,⟨true,480984496194⟩⟩,
        ⟨⟨false,46217915528⟩,⟨false,46283290343⟩⟩, ⟨⟨true,4495460474⟩,⟨true,4486787369⟩⟩,
        ⟨⟨false,460617494⟩,⟨false,461728242⟩⟩, ⟨⟨true,47782341⟩,⟨true,47642320⟩⟩,
        ⟨⟨false,5058165⟩,⟨false,5076066⟩⟩, ⟨⟨true,542725⟩,⟨true,539962⟩⟩,
        ⟨⟨false,58293⟩,⟨false,59205⟩⟩, ⟨⟨true,6735⟩,⟨true,6031⟩⟩,
        ⟨⟨false,448⟩,⟨false,1129⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6192360635914⟩,⟨false,6193889467859⟩⟩, [
        ⟨⟨false,6169235537208⟩,⟨false,6170779806063⟩⟩,
        ⟨⟨true,478183772642⟩,⟨true,477728875177⟩⟩,
        ⟨⟨false,46086965097⟩,⟨false,46152350018⟩⟩, ⟨⟨true,4461995432⟩,⟨true,4453330127⟩⟩,
        ⟨⟨false,459039082⟩,⟨false,460147989⟩⟩, ⟨⟨true,47419441⟩,⟨true,47279694⟩⟩,
        ⟨⟨false,5038029⟩,⟨false,5055941⟩⟩, ⟨⟨true,538658⟩,⟨true,535857⟩⟩,
        ⟨⟨false,58011⟩,⟨false,58967⟩⟩, ⟨⟨true,6713⟩,⟨true,5960⟩⟩,
        ⟨⟨false,426⟩,⟨false,1155⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6192360635914⟩,⟨false,6193889467859⟩⟩,
        ⟨⟨true,480418468607⟩,⟨true,479963700114⟩⟩,
        ⟨⟨false,46317335753⟩,⟨false,46382836811⟩⟩, ⟨⟨true,4485750016⟩,⟨true,4477059649⟩⟩,
        ⟨⟨false,461567880⟩,⟨false,462680799⟩⟩, ⟨⟨true,47689154⟩,⟨true,47548830⟩⟩,
        ⟨⟨false,5067300⟩,⟨false,5085278⟩⟩, ⟨⟨true,541849⟩,⟨true,539033⟩⟩,
        ⟨⟨false,58358⟩,⟨false,59318⟩⟩, ⟨⟨true,6751⟩,⟨true,5999⟩⟩,
        ⟨⟨false,432⟩,⟨false,1161⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6199197400932⟩,⟨false,6200728710093⟩⟩, [
        ⟨⟨false,6176028914623⟩,⟨false,6177575684821⟩⟩,
        ⟨⟨true,477418134460⟩,⟨true,476962655463⟩⟩,
        ⟨⟨false,46173387945⟩,⟨false,46238874465⟩⟩, ⟨⟨true,4452225295⟩,⟨true,4443544152⟩⟩,
        ⟨⟨false,460145300⟩,⟨false,461256519⟩⟩, ⟨⟨true,47294013⟩,⟨true,47153911⟩⟩,
        ⟨⟨false,5052255⟩,⟨false,5070253⟩⟩, ⟨⟨true,537061⟩,⟨true,534209⟩⟩,
        ⟨⟨false,58173⟩,⟨false,59177⟩⟩, ⟨⟨true,6716⟩,⟨true,5915⟩⟩,
        ⟨⟨false,410⟩,⟨false,1187⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6199197400932⟩,⟨false,6200728710093⟩⟩,
        ⟨⟨true,479647925318⟩,⟨true,479192575983⟩⟩,
        ⟨⟨false,46404313989⟩,⟨false,46469916822⟩⟩, ⟨⟨true,4475916898⟩,⟨true,4467210645⟩⟩,
        ⟨⟨false,462681253⟩,⟨false,463796490⟩⟩, ⟨⟨true,47562911⟩,⟨true,47422232⟩⟩,
        ⟨⟨false,5081616⟩,⟨false,5099685⟩⟩, ⟨⟨true,540242⟩,⟨true,537371⟩⟩,
        ⟨⟨false,58520⟩,⟨false,59528⟩⟩, ⟨⟨true,6754⟩,⟨true,5954⟩⟩,
        ⟨⟨false,416⟩,⟨false,1193⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5809529958285⟩,⟨false,5816555688779⟩⟩, [
        ⟨⟨false,5771839698110⟩,⟨false,5778873648807⟩⟩,
        ⟨⟨true,658916899353⟩,⟨true,657587930095⟩⟩,
        ⟨⟨false,75019912800⟩,⟨false,75232504753⟩⟩, ⟨⟨true,8601258391⟩,⟨true,8569915695⟩⟩,
        ⟨⟨false,980273128⟩,⟨false,984676097⟩⟩, ⟨⟨true,112873585⟩,⟨true,112274368⟩⟩,
        ⟨⟨false,12875630⟩,⟨false,12955403⟩⟩, ⟨⟨true,1488895⟩,⟨true,1478420⟩⟩,
        ⟨⟨false,169953⟩,⟨false,171338⟩⟩, ⟨⟨true,19757⟩,⟨true,19546⟩⟩,
        ⟨⟨false,2227⟩,⟨false,2302⟩⟩, ⟨⟨true,290⟩,⟨true,233⟩⟩], [
        ⟨⟨false,5809529958285⟩,⟨false,5816555688779⟩⟩,
        ⟨⟨true,663225088877⟩,⟨true,661893520469⟩⟩,
        ⟨⟨false,75512413507⟩,⟨false,75725712653⟩⟩, ⟨⟨true,8657795369⟩,⟨true,8626324135⟩⟩,
        ⟨⟨false,986742114⟩,⟨false,991165345⟩⟩, ⟨⟨true,113619355⟩,⟨true,113017176⟩⟩,
        ⟨⟨false,12961028⟩,⟨false,13041221⟩⟩, ⟨⟨true,1498784⟩,⟨true,1488250⟩⟩,
        ⟨⟨false,171085⟩,⟨false,172480⟩⟩, ⟨⟨true,19889⟩,⟨true,19678⟩⟩,
        ⟨⟨false,2243⟩,⟨false,2318⟩⟩, ⟨⟨true,290⟩,⟨true,235⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9448174927252⟩,⟨false,9459060705272⟩⟩, [
        ⟨⟨false,9392529611907⟩,⟨false,9403432328643⟩⟩,
        ⟨⟨true,1019129618938⟩,⟨true,1017100995079⟩⟩,
        ⟨⟨false,110781314834⟩,⟨false,111095374704⟩⟩,
        ⟨⟨true,12178131295⟩,⟨true,12133452352⟩⟩, ⟨⟨false,1335989301⟩,⟨false,1342050449⟩⟩,
        ⟨⟨true,148641400⟩,⟨true,147843153⟩⟩, ⟨⟨false,16438193⟩,⟨false,16541300⟩⟩,
        ⟨⟨true,1849012⟩,⟨true,1835819⟩⟩, ⟨⟨false,205850⟩,⟨false,207574⟩⟩,
        ⟨⟨true,23428⟩,⟨true,23135⟩⟩, ⟨⟨false,2566⟩,⟨false,2696⟩⟩, ⟨⟨true,354⟩,⟨true,243⟩⟩], [
        ⟨⟨false,9448174927252⟩,⟨false,9459060705272⟩⟩,
        ⟨⟨true,1025227748102⟩,⟨true,1023195777227⟩⟩,
        ⟨⟨false,111452416085⟩,⟨false,111767421603⟩⟩,
        ⟨⟨true,12252567522⟩,⟨true,12207719577⟩⟩, ⟨⟨false,1344247041⟩,⟨false,1350334190⟩⟩,
        ⟨⟨true,149567376⟩,⟨true,148765421⟩⟩, ⟨⟨false,16541620⟩,⟨false,16645251⟩⟩,
        ⟨⟨true,1860727⟩,⟨true,1847461⟩⟩, ⟨⟨false,207168⟩,⟨false,208902⟩⟩,
        ⟨⟨true,23581⟩,⟨true,23287⟩⟩, ⟨⟨false,2583⟩,⟨false,2714⟩⟩, ⟨⟨true,354⟩,⟨true,245⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11706333398173⟩,⟨false,11719279580102⟩⟩, [
        ⟨⟨false,11642592148537⟩,⟨false,11655561724195⟩⟩,
        ⟨⟨true,1209778529839⟩,⟨true,1207388353053⟩⟩,
        ⟨⟨false,126914039989⟩,⟨false,127274880996⟩⟩,
        ⟨⟨true,13554608176⟩,⟨true,13504557207⟩⟩, ⟨⟨false,1452798930⟩,⟨false,1459438902⟩⟩,
        ⟨⟨true,158676296⟩,⟨true,157818049⟩⟩, ⟨⟨false,17291941⟩,⟨false,17401131⟩⟩,
        ⟨⟨true,1922865⟩,⟨true,1909041⟩⟩, ⟨⟨false,212123⟩,⟨false,213949⟩⟩,
        ⟨⟨true,24002⟩,⟨true,23651⟩⟩, ⟨⟨false,2587⟩,⟨false,2770⟩⟩, ⟨⟨true,386⟩,⟨true,227⟩⟩], [
        ⟨⟨false,11706333398173⟩,⟨false,11719279580102⟩⟩,
        ⟨⟨true,1216564881256⟩,⟨true,1214171205859⟩⟩,
        ⟨⟨false,127643761029⟩,⟨false,128005621316⟩⟩,
        ⟨⟨true,13634061820⟩,⟨true,13583830285⟩⟩, ⟨⟨false,1461485129⟩,⟨false,1468152549⟩⟩,
        ⟨⟨true,159639187⟩,⟨true,158777079⟩⟩, ⟨⟨false,17398529⟩,⟨false,17508257⟩⟩,
        ⟨⟨true,1934856⟩,⟨true,1920953⟩⟩, ⟨⟨false,213466⟩,⟨false,215304⟩⟩,
        ⟨⟨true,24156⟩,⟨true,23807⟩⟩, ⟨⟨false,2604⟩,⟨false,2788⟩⟩, ⟨⟨true,386⟩,⟨true,229⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13094959086838⟩,⟨false,13108966294107⟩⟩, [
        ⟨⟨false,13027823570867⟩,⟨false,13041858199442⟩⟩,
        ⟨⟨true,1306593051783⟩,⟨true,1304018898972⟩⟩,
        ⟨⟨false,133679770628⟩,⟨false,134061347074⟩⟩,
        ⟨⟨true,14032061580⟩,⟨true,13979989154⟩⟩, ⟨⟨false,1486325934⟩,⟨false,1493149173⟩⟩,
        ⟨⟨true,161064628⟩,⟨true,160190437⟩⟩, ⟨⟨false,17460355⟩,⟨false,17570922⟩⟩,
        ⟨⟨true,1934989⟩,⟨true,1921020⟩⟩, ⟨⟨false,212957⟩,⟨false,214836⟩⟩,
        ⟨⟨true,24090⟩,⟨true,23687⟩⟩, ⟨⟨false,2571⟩,⟨false,2802⟩⟩, ⟨⟨true,418⟩,⟨true,211⟩⟩], [
        ⟨⟨false,13094959086838⟩,⟨false,13108966294107⟩⟩,
        ⟨⟨true,1313617922128⟩,⟨true,1311040270237⟩⟩,
        ⟨⟨false,134426311870⟩,⟨false,134808928042⟩⟩,
        ⟨⟨true,14112708374⟩,⟨true,14060452450⟩⟩, ⟨⟨false,1495096637⟩,⟨false,1501947636⟩⟩,
        ⟨⟨true,162033566⟩,⟨true,161155488⟩⟩, ⟨⟨false,17567372⟩,⟨false,17678479⟩⟩,
        ⟨⟨true,1947012⟩,⟨true,1932962⟩⟩, ⟨⟨false,214302⟩,⟨false,216196⟩⟩,
        ⟨⟨true,24244⟩,⟨true,23845⟩⟩, ⟨⟨false,2588⟩,⟨false,2820⟩⟩, ⟨⟨true,418⟩,⟨true,213⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13941079198899⟩,⟨false,13955607461032⟩⟩, [
        ⟨⟨false,13872660473793⟩,⟨false,13887218342418⟩⟩,
        ⟨⟨true,1353031602328⟩,⟨true,1350365089640⟩⟩,
        ⟨⟨false,136237660897⟩,⟨false,136627947924⟩⟩,
        ⟨⟨true,14174752983⟩,⟨true,14121990761⟩⟩, ⟨⟨false,1494253692⟩,⟨false,1501127303⟩⟩,
        ⟨⟨true,161513140⟩,⟨true,160635409⟩⟩, ⟨⟨false,17485443⟩,⟨false,17596281⟩⟩,
        ⟨⟨true,1936450⟩,⟨true,1922419⟩⟩, ⟨⟨false,213015⟩,⟨false,214945⟩⟩,
        ⟨⟨true,24122⟩,⟨true,23671⟩⟩, ⟨⟨false,2555⟩,⟨false,2834⟩⟩, ⟨⟨true,450⟩,⟨true,195⟩⟩], [
        ⟨⟨false,13941079198899⟩,⟨false,13955607461032⟩⟩,
        ⟨⟨true,1360127692976⟩,⟨true,1357457698524⟩⟩,
        ⟨⟨false,136988179256⟩,⟨false,137379511001⟩⟩,
        ⟨⟨true,14255623638⟩,⟨true,14202677294⟩⟩, ⟨⟨false,1503036989⟩,⟨false,1509938416⟩⟩,
        ⟨⟨true,162482795⟩,⟨true,161601175⟩⟩, ⟨⟨false,17592501⟩,⟨false,17703879⟩⟩,
        ⟨⟨true,1948475⟩,⟨true,1934365⟩⟩, ⟨⟨false,214360⟩,⟨false,216305⟩⟩,
        ⟨⟨true,24276⟩,⟨true,23829⟩⟩, ⟨⟨false,2572⟩,⟨false,2852⟩⟩, ⟨⟨true,450⟩,⟨true,197⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14451930947233⟩,⟨false,14466698097663⟩⟩, [
        ⟨⟨false,14383100248595⟩,⟨false,14397898026863⟩⟩,
        ⟨⟨true,1373429666255⟩,⟨true,1370717102853⟩⟩,
        ⟨⟨false,137058549934⟩,⟨false,137452218901⟩⟩,
        ⟨⟨true,14208429429⟩,⟨true,14155464921⟩⟩, ⟨⟨false,1495632720⟩,⟨false,1502517440⟩⟩,
        ⟨⟨true,161571089⟩,⟨true,160692746⟩⟩, ⟨⟨false,17487826⟩,⟨false,17598738⟩⟩,
        ⟨⟨true,1936578⟩,⟨true,1922497⟩⟩, ⟨⟨false,212999⟩,⟨false,214977⟩⟩,
        ⟨⟨true,24154⟩,⟨true,23655⟩⟩, ⟨⟨false,2539⟩,⟨false,2866⟩⟩, ⟨⟨true,482⟩,⟨true,179⟩⟩], [
        ⟨⟨false,14451930947233⟩,⟨false,14466698097663⟩⟩,
        ⟨⟨true,1380542547285⟩,⟨true,1377826510960⟩⟩,
        ⟨⟨false,137809760369⟩,⟨false,138204475083⟩⟩,
        ⟨⟨true,14289328968⟩,⟨true,14236180236⟩⟩, ⟨⟨false,1504417226⟩,⟨false,1511329766⟩⟩,
        ⟨⟨true,162540794⟩,⟨true,161658563⟩⟩, ⟨⟨false,17594888⟩,⟨false,17706338⟩⟩,
        ⟨⟨true,1948603⟩,⟨true,1934443⟩⟩, ⟨⟨false,214344⟩,⟨false,216337⟩⟩,
        ⟨⟨true,24308⟩,⟨true,23813⟩⟩, ⟨⟨false,2556⟩,⟨false,2884⟩⟩, ⟨⟨true,482⟩,⟨true,181⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14757545331485⟩,⟨false,14772410130434⟩⟩, [
        ⟨⟨false,14688617349945⟩,⟨false,14703513158756⟩⟩,
        ⟨⟨true,1381029016013⟩,⟨true,1378293377339⟩⟩,
        ⟨⟨false,137252130389⟩,⟨false,137646937675⟩⟩,
        ⟨⟨true,14213552997⟩,⟨true,14160543615⟩⟩, ⟨⟨false,1495769021⟩,⟨false,1502655400⟩⟩,
        ⟨⟨true,161574893⟩,⟨true,160696456⟩⟩, ⟨⟨false,17487908⟩,⟨false,17598868⟩⟩,
        ⟨⟨true,1936610⟩,⟨true,1922481⟩⟩, ⟨⟨false,212983⟩,⟨false,215009⟩⟩,
        ⟨⟨true,24186⟩,⟨true,23639⟩⟩, ⟨⟨false,2523⟩,⟨false,2898⟩⟩, ⟨⟨true,514⟩,⟨true,163⟩⟩], [
        ⟨⟨false,14757545331485⟩,⟨false,14772410130434⟩⟩,
        ⟨⟨true,1388144447006⟩,⟨true,1385405337527⟩⟩,
        ⟨⟨false,138003409322⟩,⟨false,138399262517⟩⟩,
        ⟨⟨true,14294454419⟩,⟨true,14241260807⟩⟩, ⟨⟨false,1504553579⟩,⟨false,1511467778⟩⟩,
        ⟨⟨true,162544600⟩,⟨true,161662277⟩⟩, ⟨⟨false,17594970⟩,⟨false,17706468⟩⟩,
        ⟨⟨true,1948635⟩,⟨true,1934427⟩⟩, ⟨⟨false,214328⟩,⟨false,216369⟩⟩,
        ⟨⟨true,24340⟩,⟨true,23797⟩⟩, ⟨⟨false,2540⟩,⟨false,2916⟩⟩, ⟨⟨true,514⟩,⟨true,165⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14938708012108⟩,⟨false,14953603876940⟩⟩, [
        ⟨⟨false,14869769802515⟩,⟨false,14884696756263⟩⟩,
        ⟨⟨true,1382786901676⟩,⟨true,1380039436436⟩⟩,
        ⟨⟨false,137272378098⟩,⟨false,137667442361⟩⟩,
        ⟨⟨true,14213816129⟩,⟨true,14160801857⟩⟩, ⟨⟨false,1495772482⟩,⟨false,1502658986⟩⟩,
        ⟨⟨true,161574969⟩,⟨true,160696484⟩⟩, ⟨⟨false,17487892⟩,⟨false,17598900⟩⟩,
        ⟨⟨true,1936642⟩,⟨true,1922465⟩⟩, ⟨⟨false,212967⟩,⟨false,215041⟩⟩,
        ⟨⟨true,24218⟩,⟨true,23623⟩⟩, ⟨⟨false,2507⟩,⟨false,2930⟩⟩, ⟨⟨true,546⟩,⟨true,147⟩⟩], [
        ⟨⟨false,14938708012108⟩,⟨false,14953603876940⟩⟩,
        ⟨⟨true,1389902462996⟩,⟨true,1387151526990⟩⟩,
        ⟨⟨false,138023658787⟩,⟨false,138419768970⟩⟩,
        ⟨⟨true,14294717575⟩,⟨true,14241519074⟩⟩, ⟨⟨false,1504557040⟩,⟨false,1511471365⟩⟩,
        ⟨⟨true,162544676⟩,⟨true,161662305⟩⟩, ⟨⟨false,17594954⟩,⟨false,17706500⟩⟩,
        ⟨⟨true,1948667⟩,⟨true,1934411⟩⟩, ⟨⟨false,214312⟩,⟨false,216401⟩⟩,
        ⟨⟨true,24372⟩,⟨true,23781⟩⟩, ⟨⟨false,2524⟩,⟨false,2948⟩⟩, ⟨⟨true,546⟩,⟨true,149⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15045109974614⟩,⟨false,15060023084859⟩⟩, [
        ⟨⟨false,14976169075517⟩,⟨false,14991113305482⟩⟩,
        ⟨⟨true,1382196842347⟩,⟨true,1379442643409⟩⟩,
        ⟨⟨false,137277684470⟩,⟨false,137672832137⟩⟩,
        ⟨⟨true,14213762492⟩,⟨true,14160746996⟩⟩, ⟨⟨false,1495773047⟩,⟨false,1502659612⟩⟩,
        ⟨⟨true,161574982⟩,⟨true,160696449⟩⟩, ⟨⟨false,17487876⟩,⟨false,17598932⟩⟩,
        ⟨⟨true,1936659⟩,⟨true,1922434⟩⟩, ⟨⟨false,212951⟩,⟨false,215073⟩⟩,
        ⟨⟨true,24235⟩,⟨true,23592⟩⟩, ⟨⟨false,2491⟩,⟨false,2962⟩⟩, ⟨⟨true,563⟩,⟨true,116⟩⟩], [
        ⟨⟨false,15045109974614⟩,⟨false,15060023084859⟩⟩,
        ⟨⟨true,1389312376411⟩,⟨true,1386554706976⟩⟩,
        ⟨⟨false,138028965456⟩,⟨false,138425159045⟩⟩,
        ⟨⟨true,14294663935⟩,⟨true,14241464208⟩⟩, ⟨⟨false,1504557605⟩,⟨false,1511471991⟩⟩,
        ⟨⟨true,162544689⟩,⟨true,161662270⟩⟩, ⟨⟨false,17594938⟩,⟨false,17706532⟩⟩,
        ⟨⟨true,1948684⟩,⟨true,1934380⟩⟩, ⟨⟨false,214296⟩,⟨false,216433⟩⟩,
        ⟨⟨true,24389⟩,⟨true,23750⟩⟩, ⟨⟨false,2508⟩,⟨false,2980⟩⟩, ⟨⟨true,563⟩,⟨true,118⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15107026994541⟩,⟨false,15121959979374⟩⟩, [
        ⟨⟨false,15038071920745⟩,⟨false,15053036103609⟩⟩,
        ⟨⟨true,1380904459119⟩,⟨true,1378145902045⟩⟩,
        ⟨⟨false,137305866426⟩,⟨false,137701184830⟩⟩,
        ⟨⟨true,14213123162⟩,⟨true,14160101931⟩⟩, ⟨⟨false,1495788049⟩,⟨false,1502674825⟩⟩,
        ⟨⟨true,161574641⟩,⟨true,160696057⟩⟩, ⟨⟨false,17487863⟩,⟨false,17598968⟩⟩,
        ⟨⟨true,1936675⟩,⟨true,1922402⟩⟩, ⟨⟨false,212935⟩,⟨false,215105⟩⟩,
        ⟨⟨true,24251⟩,⟨true,23560⟩⟩, ⟨⟨false,2475⟩,⟨false,2994⟩⟩, ⟨⟨true,579⟩,⟨true,84⟩⟩], [
        ⟨⟨false,15107026994541⟩,⟨false,15121959979374⟩⟩,
        ⟨⟨true,1388019671581⟩,⟨true,1385257644930⟩⟩,
        ⟨⟨false,138057154970⟩,⟨false,138453519292⟩⟩,
        ⟨⟨true,14294024422⟩,⟨true,14240818960⟩⟩, ⟨⟨false,1504572611⟩,⟨false,1511487208⟩⟩,
        ⟨⟨true,162544348⟩,⟨true,161661878⟩⟩, ⟨⟨false,17594925⟩,⟨false,17706568⟩⟩,
        ⟨⟨true,1948700⟩,⟨true,1934348⟩⟩, ⟨⟨false,214280⟩,⟨false,216465⟩⟩,
        ⟨⟨true,24405⟩,⟨true,23718⟩⟩, ⟨⟨false,2492⟩,⟨false,3012⟩⟩, ⟨⟨true,579⟩,⟨true,86⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15142728414805⟩,⟨false,15157678699107⟩⟩, [
        ⟨⟨false,15073749398134⟩,⟨false,15088730958954⟩⟩,
        ⟨⟨true,1379609572767⟩,⟨true,1376848076651⟩⟩,
        ⟨⟨false,137353559206⟩,⟨false,137749072752⟩⟩,
        ⟨⟨true,14211340949⟩,⟨true,14158309367⟩⟩, ⟨⟨false,1495855560⟩,⟨false,1502742885⟩⟩,
        ⟨⟨true,161572072⟩,⟨true,160693415⟩⟩, ⟨⟨false,17487940⟩,⟨false,17599094⟩⟩,
        ⟨⟨true,1936691⟩,⟨true,1922370⟩⟩, ⟨⟨false,212919⟩,⟨false,215137⟩⟩,
        ⟨⟨true,24267⟩,⟨true,23528⟩⟩, ⟨⟨false,2459⟩,⟨false,3026⟩⟩, ⟨⟨true,595⟩,⟨true,52⟩⟩], [
        ⟨⟨false,15142728414805⟩,⟨false,15157678699107⟩⟩,
        ⟨⟨true,1386723890597⟩,⟨true,1383958926137⟩⟩,
        ⟨⟨false,138104881649⟩,⟨false,138501441122⟩⟩,
        ⟨⟨true,14292240907⟩,⟨true,14239025091⟩⟩, ⟨⟨false,1504640172⟩,⟨false,1511555319⟩⟩,
        ⟨⟨true,162541778⟩,⟨true,161659235⟩⟩, ⟨⟨false,17595002⟩,⟨false,17706694⟩⟩,
        ⟨⟨true,1948716⟩,⟨true,1934316⟩⟩, ⟨⟨false,214264⟩,⟨false,216497⟩⟩,
        ⟨⟨true,24421⟩,⟨true,23686⟩⟩, ⟨⟨false,2476⟩,⟨false,3044⟩⟩, ⟨⟨true,595⟩,⟨true,54⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15163125869653⟩,⟨false,15178089469349⟩⟩, [
        ⟨⟨false,15094119235571⟩,⟨false,15109114172066⟩⟩,
        ⟨⟨true,1378554520311⟩,⟨true,1375790996238⟩⟩,
        ⟨⟨false,137408604101⟩,⟨false,137804300187⟩⟩,
        ⟨⟨true,14208448003⟩,⟨true,14155402953⟩⟩, ⟨⟨false,1496008685⟩,⟨false,1502896958⟩⟩,
        ⟨⟨true,161563932⟩,⟨true,160685168⟩⟩, ⟨⟨false,17488354⟩,⟨false,17599559⟩⟩,
        ⟨⟨true,1936692⟩,⟨true,1922323⟩⟩, ⟨⟨false,212903⟩,⟨false,215169⟩⟩,
        ⟨⟨true,24283⟩,⟨true,23496⟩⟩, ⟨⟨false,2443⟩,⟨false,3058⟩⟩, ⟨⟨true,611⟩,⟨true,20⟩⟩], [
        ⟨⟨false,15163125869653⟩,⟨false,15178089469349⟩⟩,
        ⟨⟨true,1385667386729⟩,⟨true,1382900395414⟩⟩,
        ⟨⟨false,138160003378⟩,⟨false,138556745430⟩⟩,
        ⟨⟨true,14289343864⟩,⟨true,14236114574⟩⟩, ⟨⟨false,1504793517⟩,⟨false,1511709613⟩⟩,
        ⟨⟨true,162533625⟩,⟨true,161650976⟩⟩, ⟨⟨false,17595417⟩,⟨false,17707159⟩⟩,
        ⟨⟨true,1948717⟩,⟨true,1934269⟩⟩, ⟨⟨false,214248⟩,⟨false,216529⟩⟩,
        ⟨⟨true,24437⟩,⟨true,23654⟩⟩, ⟨⟨false,2460⟩,⟨false,3076⟩⟩, ⟨⟨true,611⟩,⟨true,22⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15174673197730⟩,⟨false,15189646332076⟩⟩, [
        ⟨⟨false,15105640209848⟩,⟨false,15120644720248⟩⟩,
        ⟨⟨true,1377778264370⟩,⟨true,1375013307429⟩⟩,
        ⟨⟨false,137461133654⟩,⟨false,137856985128⟩⟩,
        ⟨⟨true,14204877697⟩,⟨true,14151818091⟩⟩, ⟨⟨false,1496252401⟩,⟨false,1503141962⟩⟩,
        ⟨⟨true,161547244⟩,⟨true,160668331⟩⟩, ⟨⟨false,17489479⟩,⟨false,17600742⟩⟩,
        ⟨⟨true,1936636⟩,⟨true,1922218⟩⟩, ⟨⟨false,212887⟩,⟨false,215201⟩⟩,
        ⟨⟨true,24299⟩,⟨true,23464⟩⟩, ⟨⟨false,2427⟩,⟨false,3090⟩⟩, ⟨⟨true,627⟩,⟨false,12⟩⟩], [
        ⟨⟨false,15174673197730⟩,⟨false,15189646332076⟩⟩,
        ⟨⟨true,1384889339534⟩,⟨true,1382120916087⟩⟩,
        ⟨⟨false,138212655210⟩,⟨false,138609552739⟩⟩,
        ⟨⟨true,14285765175⟩,⟨true,14232521313⟩⟩, ⟨⟨false,1505037812⟩,⟨false,1511955195⟩⟩,
        ⟨⟨true,162516899⟩,⟨true,161634098⟩⟩, ⟨⟨false,17596546⟩,⟨false,17708344⟩⟩,
        ⟨⟨true,1948660⟩,⟨true,1934164⟩⟩, ⟨⟨false,214232⟩,⟨false,216561⟩⟩,
        ⟨⟨true,24453⟩,⟨true,23622⟩⟩, ⟨⟨false,2444⟩,⟨false,3108⟩⟩, ⟨⟨true,627⟩,⟨false,10⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15181150617836⟩,⟨false,15196130250836⟩⟩, [
        ⟨⟨false,15112095227131⟩,⟨false,15127106258116⟩⟩,
        ⟨⟨true,1377242224925⟩,⟨true,1374476260393⟩⟩,
        ⟨⟨false,137505776654⟩,⟨false,137901752896⟩⟩,
        ⟨⟨true,14201148906⟩,⟨true,14148075259⟩⟩, ⟨⟨false,1496564750⟩,⟨false,1503455806⟩⟩,
        ⟨⟨true,161521024⟩,⟨true,160641918⟩⟩, ⟨⟨false,17491666⟩,⟨false,17602992⟩⟩,
        ⟨⟨true,1936474⟩,⟨true,1922007⟩⟩, ⟨⟨false,212878⟩,⟨false,215241⟩⟩,
        ⟨⟨true,24315⟩,⟨true,23432⟩⟩, ⟨⟨false,2411⟩,⟨false,3122⟩⟩, ⟨⟨true,643⟩,⟨false,44⟩⟩], [
        ⟨⟨false,15181150617836⟩,⟨false,15196130250836⟩⟩,
        ⟨⟨true,1384351428827⟩,⟨true,1381581997917⟩⟩,
        ⟨⟨false,138257454961⟩,⟨false,138654477408⟩⟩,
        ⟨⟨true,14282023216⟩,⟨true,14228765287⟩⟩, ⟨⟨false,1505351270⟩,⟨false,1512270154⟩⟩,
        ⟨⟨true,162490584⟩,⟨true,161607590⟩⟩, ⟨⟨false,17598741⟩,⟨false,17710601⟩⟩,
        ⟨⟨true,1948498⟩,⟨true,1933951⟩⟩, ⟨⟨false,214223⟩,⟨false,216601⟩⟩,
        ⟨⟨true,24469⟩,⟨true,23590⟩⟩, ⟨⟨false,2428⟩,⟨false,3140⟩⟩, ⟨⟨true,643⟩,⟨false,42⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15184750909290⟩,⟨false,15199734810535⟩⟩, [
        ⟨⟨false,15115677927738⟩,⟨false,15130693237027⟩⟩,
        ⟨⟨true,1376888295908⟩,⟨true,1374121635268⟩⟩,
        ⟨⟨false,137540813316⟩,⟨false,137936886142⟩⟩,
        ⟨⟨true,14197673368⟩,⟨true,14144587157⟩⟩, ⟨⟨false,1496910224⟩,⟨false,1503802848⟩⟩,
        ⟨⟨true,161486632⟩,⟨true,160607295⟩⟩, ⟨⟨false,17495077⟩,⟨false,17606473⟩⟩,
        ⟨⟨true,1936153⟩,⟨true,1921637⟩⟩, ⟨⟨false,212887⟩,⟨false,215299⟩⟩,
        ⟨⟨true,24331⟩,⟨true,23400⟩⟩, ⟨⟨false,2395⟩,⟨false,3154⟩⟩, ⟨⟨true,659⟩,⟨false,76⟩⟩], [
        ⟨⟨false,15184750909290⟩,⟨false,15199734810535⟩⟩,
        ⟨⟨true,1383995754786⟩,⟨true,1381225627360⟩⟩,
        ⟨⟨false,138292665092⟩,⟨false,138689784306⟩⟩,
        ⟨⟨true,14278530396⟩,⟨true,14225259873⟩⟩, ⟨⟨false,1505698468⟩,⟨false,1512618926⟩⟩,
        ⟨⟨true,162456018⟩,⟨true,161572796⟩⟩, ⟨⟨false,17602169⟩,⟨false,17714100⟩⟩,
        ⟨⟨true,1948177⟩,⟨true,1933579⟩⟩, ⟨⟨false,214233⟩,⟨false,216659⟩⟩,
        ⟨⟨true,24485⟩,⟨true,23558⟩⟩, ⟨⟨false,2412⟩,⟨false,3172⟩⟩, ⟨⟨true,659⟩,⟨false,74⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15186733752092⟩,⟨false,15201720374707⟩⟩, [
        ⟨⟨false,15117647749364⟩,⟨false,15132665782907⟩⟩,
        ⟨⟨true,1376662524998⟩,⟨true,1373895393339⟩⟩,
        ⟨⟨false,137566730328⟩,⟨false,137962875798⟩⟩,
        ⟨⟨true,14194693656⟩,⟨true,14141596836⟩⟩, ⟨⟨false,1497253328⟩,⟨false,1504147468⟩⟩,
        ⟨⟨true,161447081⟩,⟨true,160567499⟩⟩, ⟨⟨false,17499625⟩,⟨false,17611095⟩⟩,
        ⟨⟨true,1935649⟩,⟨true,1921081⟩⟩, ⟨⟨false,212924⟩,⟨false,215385⟩⟩,
        ⟨⟨true,24347⟩,⟨true,23368⟩⟩, ⟨⟨false,2379⟩,⟨false,3186⟩⟩, ⟨⟨true,675⟩,⟨false,108⟩⟩], [
        ⟨⟨false,15186733752092⟩,⟨false,15201720374707⟩⟩,
        ⟨⟨true,1383768486777⟩,⟨true,1380997887575⟩⟩,
        ⟨⟨false,138318754499⟩,⟨false,138715946572⟩⟩,
        ⟨⟨true,14275530802⟩,⟨true,14222249630⟩⟩, ⟨⟨false,1506043869⟩,⟨false,1512965847⟩⟩,
        ⟨⟨true,162416203⟩,⟨true,161532731⟩⟩, ⟨⟨false,17606748⟩,⟨false,17718754⟩⟩,
        ⟨⟨true,1947669⟩,⟨true,1933019⟩⟩, ⟨⟨false,214271⟩,⟨false,216746⟩⟩,
        ⟨⟨true,24501⟩,⟨true,23526⟩⟩, ⟨⟨false,2396⟩,⟨false,3204⟩⟩, ⟨⟨true,675⟩,⟨false,106⟩⟩,
        ⟨⟨true,237⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,1079877491566⟩,⟨true,1070060423460⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1079877491566⟩,⟨true,1070060423460⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z1B0
