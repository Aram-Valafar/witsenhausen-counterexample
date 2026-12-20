import Discharge.CalEarly.P3Z36D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z36B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z36D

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

private def midA : Iv := ⟨⟨false,22483195894255⟩,⟨false,22485234006050⟩⟩
private def halfA : Iv := ⟨⟨false,4008846648551⟩,⟨false,4008909862874⟩⟩
private def midB : Iv := ⟨⟨false,30632048885611⟩,⟨false,30633099548670⟩⟩
private def halfB : Iv := ⟨⟨false,4138955679746⟩,⟨false,4140006342805⟩⟩
private def midDiff : Iv := ⟨⟨true,8148852991358⟩,⟨true,8147865542617⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135499858198⟩,⟨true,4135447493959⟩⟩,
    ⟨⟨false,131956900099⟩,⟨false,131957823668⟩⟩, ⟨⟨false,1170760554⟩,⟨false,1170851392⟩⟩,
    ⟨⟨true,13624389⟩,⟨true,13624262⟩⟩, ⟨⟨true,1039254⟩,⟨true,1039161⟩⟩,
    ⟨⟨false,10966⟩,⟨false,10970⟩⟩, ⟨⟨false,1342⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135445979646⟩,⟨false,4135501408425⟩⟩,
    ⟨⟨false,131638185496⟩,⟨false,131674188619⟩⟩, ⟨⟨false,1452465501⟩,⟨false,1453134566⟩⟩,
    ⟨⟨true,12364738⟩,⟨true,12352211⟩⟩, ⟨⟨true,1300860⟩,⟨true,1299600⟩⟩,
    ⟨⟨false,5493⟩,⟨false,5516⟩⟩, ⟨⟨false,1992⟩,⟨false,2000⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1788186992493⟩,⟨false,1788772872719⟩⟩, [
        ⟨⟨false,1776968063490⟩,⟨false,1777559236565⟩⟩,
        ⟨⟨true,199296933388⟩,⟨true,199139195812⟩⟩,
        ⟨⟨false,22347594866⟩,⟨false,22375790916⟩⟩, ⟨⟨true,2515663461⟩,⟨true,2511289767⟩⟩,
        ⟨⟨false,282584940⟩,⟨false,283215672⟩⟩, ⟨⟨true,31927588⟩,⟨true,31840544⟩⟩,
        ⟨⟨false,3592380⟩,⟨false,3604067⟩⟩, ⟨⟨true,407383⟩,⟨true,405824⟩⟩,
        ⟨⟨false,45891⟩,⟨false,46121⟩⟩, ⟨⟨true,5247⟩,⟨true,5176⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1788186992493⟩,⟨false,1788772872719⟩⟩,
        ⟨⟨true,200557670619⟩,⟨true,200399922375⟩⟩,
        ⟨⟨false,22489460305⟩,⟨false,22517727113⟩⟩, ⟨⟨true,2531664409⟩,⟨true,2527274733⟩⟩,
        ⟨⟨false,284388452⟩,⟨false,285021903⟩⟩, ⟨⟨true,32131748⟩,⟨true,32044289⟩⟩,
        ⟨⟨false,3615427⟩,⟨false,3627175⟩⟩, ⟨⟨true,409999⟩,⟨true,408430⟩⟩,
        ⟨⟨false,46186⟩,⟨false,46418⟩⟩, ⟨⟨true,5281⟩,⟨true,5208⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3093968886692⟩,⟨false,3094933057724⟩⟩, [
        ⟨⟨false,3076534015541⟩,⟨false,3077507346930⟩⟩,
        ⟨⟨true,326175871390⟩,⟨true,325914006236⟩⟩,
        ⟨⟨false,34737346045⟩,⟨false,34782416749⟩⟩, ⟨⟨true,3731038434⟩,⟨true,3724340422⟩⟩,
        ⟨⟨false,401564446⟩,⟨false,402490723⟩⟩, ⟨⟨true,43653885⟩,⟨true,43530974⟩⟩,
        ⟨⟨false,4743014⟩,⟨false,4758941⟩⟩, ⟨⟨true,521329⟩,⟨true,519255⟩⟩,
        ⟨⟨false,57075⟩,⟨false,57402⟩⟩, ⟨⟨true,6389⟩,⟨true,6261⟩⟩,
        ⟨⟨false,650⟩,⟨false,755⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3093968886692⟩,⟨false,3094933057724⟩⟩,
        ⟨⟨true,328045160249⟩,⟨true,327783325363⟩⟩,
        ⟨⟨false,34938904465⟩,⟨false,34984075826⟩⟩, ⟨⟨true,3752910966⟩,⟨true,3746190623⟩⟩,
        ⟨⟨false,403945257⟩,⟨false,404875221⟩⟩, ⟨⟨true,43915096⟩,⟨true,43791636⟩⟩,
        ⟨⟨false,4771682⟩,⟨false,4787690⟩⟩, ⟨⟨true,524504⟩,⟨true,522418⟩⟩,
        ⟨⟨false,57425⟩,⟨false,57751⟩⟩, ⟨⟨true,6425⟩,⟨true,6298⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4039601527013⟩,⟨false,4040803823806⟩⟩, [
        ⟨⟨false,4018905486203⟩,⟨false,4020119591043⟩⟩,
        ⟨⟨true,404429972713⟩,⟨true,404099685120⟩⟩,
        ⟨⟨false,41240755931⟩,⟨false,41295665476⟩⟩, ⟨⟨true,4274526253⟩,⟨true,4266651994⟩⟩,
        ⟨⟨false,446899310⟩,⟨false,447954523⟩⟩, ⟨⟨true,47466352⟩,⟨true,47329974⟩⟩,
        ⟨⟨false,5062109⟩,⟨false,5079423⟩⟩, ⟨⟨true,548345⟩,⟨true,546107⟩⟩,
        ⟨⟨false,59319⟩,⟨false,59704⟩⟩, ⟨⟨true,6606⟩,⟨true,6427⟩⟩,
        ⟨⟨false,642⟩,⟨false,796⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4039601527013⟩,⟨false,4040803823806⟩⟩,
        ⟨⟨true,406571166646⟩,⟨true,406240951176⟩⟩,
        ⟨⟨false,41465048089⟩,⟨false,41520070154⟩⟩, ⟨⟨true,4298306181⟩,⟨true,4290407273⟩⟩,
        ⟨⟨false,449440147⟩,⟨false,450499352⟩⟩, ⟨⟨true,47741072⟩,⟨true,47604106⟩⟩,
        ⟨⟨false,5091914⟩,⟨false,5109313⟩⟩, ⟨⟨true,551617⟩,⟨true,549367⟩⟩,
        ⟨⟨false,59678⟩,⟨false,60064⟩⟩, ⟨⟨true,6642⟩,⟨true,6466⟩⟩,
        ⟨⟨false,649⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4718755688881⟩,⟨false,4720103307734⟩⟩, [
        ⟨⟨false,4696468525207⟩,⟨false,4697829648816⟩⟩,
        ⟨⟨true,450761216039⟩,⟨true,450386043377⟩⟩,
        ⟨⟨false,44414748347⟩,⟨false,44475207324⟩⟩, ⟨⟨true,4493546868⟩,⟨true,4485114792⟩⟩,
        ⟨⟨false,461990735⟩,⟨false,463097058⟩⟩, ⟨⟨true,48517025⟩,⟨true,48376177⟩⟩,
        ⟨⟨false,5134873⟩,⟨false,5152591⟩⟩, ⟨⟨true,553478⟩,⟨true,551165⟩⟩,
        ⟨⟨false,59650⟩,⟨false,60086⟩⟩, ⟨⟨true,6655⟩,⟨true,6428⟩⟩,
        ⟨⟨false,626⟩,⟨false,828⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4718755688881⟩,⟨false,4720103307734⟩⟩,
        ⟨⟨true,453011897849⟩,⟨true,452636825455⟩⟩,
        ⟨⟨false,44646605932⟩,⟨false,44707181797⟩⟩, ⟨⟨true,4517852029⟩,⟨true,4509394552⟩⟩,
        ⟨⟨false,464568059⟩,⟨false,465678458⟩⟩, ⟨⟨true,48794300⟩,⟨true,48652859⟩⟩,
        ⟨⟨false,5164855⟩,⟨false,5182659⟩⟩, ⟨⟨true,556763⟩,⟨true,554436⟩⟩,
        ⟨⟨false,60010⟩,⟨false,60447⟩⟩, ⟨⟨true,6691⟩,⟨true,6467⟩⟩,
        ⟨⟨false,633⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5202491654272⟩,⟨false,5203924497982⟩⟩, [
        ⟨⟨false,5179504778789⟩,⟨false,5180952131520⟩⟩,
        ⟨⟨true,476676681926⟩,⟨true,476272043227⟩⟩,
        ⟨⟨false,45810639845⟩,⟨false,45874083212⟩⟩, ⟨⟨true,4569516858⟩,⟨true,4560844103⟩⟩,
        ⟨⟨false,466123196⟩,⟨false,467247154⟩⟩, ⟨⟨true,48745034⟩,⟨true,48602931⟩⟩,
        ⟨⟨false,5147366⟩,⟨false,5165200⟩⟩, ⟨⟨true,554201⟩,⟨true,551834⟩⟩,
        ⟨⟨false,59664⟩,⟨false,60149⟩⟩, ⟨⟨true,6687⟩,⟨true,6412⟩⟩,
        ⟨⟨false,610⟩,⟨false,860⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5202491654272⟩,⟨false,5203924497982⟩⟩,
        ⟨⟨true,478965309674⟩,⟨true,478560785829⟩⟩,
        ⟨⟨false,46044568904⟩,⟨false,46108130621⟩⟩, ⟨⟨true,4593935898⟩,⟨true,4585237537⟩⟩,
        ⟨⟨false,468706794⟩,⟨false,469834841⟩⟩, ⟨⟨true,49022659⟩,⟨true,48879961⟩⟩,
        ⟨⟨false,5177370⟩,⟨false,5195288⟩⟩, ⟨⟨true,557487⟩,⟨true,555106⟩⟩,
        ⟨⟨false,60024⟩,⟨false,60510⟩⟩, ⟨⟨true,6723⟩,⟨true,6451⟩⟩,
        ⟨⟨false,617⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5544189694954⟩,⟨false,5545669840881⟩⟩, [
        ⟨⟨false,5520941998743⟩,⟨false,5522437185710⟩⟩,
        ⟨⟨true,489943493813⟩,⟨true,489519434469⟩⟩,
        ⟨⟨false,46330797663⟩,⟨false,46395728497⟩⟩, ⟨⟨true,4590263422⟩,⟨true,4581501387⟩⟩,
        ⟨⟨false,466952356⟩,⟨false,468081197⟩⟩, ⟨⟨true,48778915⟩,⟨true,48636531⟩⟩,
        ⟨⟨false,5148718⟩,⟨false,5166610⟩⟩, ⟨⟨true,554282⟩,⟨true,551866⟩⟩,
        ⟨⟨false,59648⟩,⟨false,60181⟩⟩, ⟨⟨true,6719⟩,⟨true,6396⟩⟩,
        ⟨⟨false,594⟩,⟨false,892⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5544189694954⟩,⟨false,5545669840881⟩⟩,
        ⟨⟨true,492242473912⟩,⟨true,491818535049⟩⟩,
        ⟨⟨false,46565142486⟩,⟨false,46630192088⟩⟩, ⟨⟨true,4614699364⟩,⟨true,4605911672⟩⟩,
        ⟨⟨false,469536646⟩,⟨false,470669577⟩⟩, ⟨⟨true,49056567⟩,⟨true,48913588⟩⟩,
        ⟨⟨false,5178723⟩,⟨false,5196701⟩⟩, ⟨⟨true,557568⟩,⟨true,555138⟩⟩,
        ⟨⟨false,60008⟩,⟨false,60542⟩⟩, ⟨⟨true,6755⟩,⟨true,6435⟩⟩,
        ⟨⟨false,601⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5783560233630⟩,⟨false,5785064491809⟩⟩, [
        ⟨⟨false,5760241495537⟩,⟨false,5761761025937⟩⟩,
        ⟨⟨true,495685126870⟩,⟨true,495248173380⟩⟩,
        ⟨⟨false,46472306572⟩,⟨false,46537877784⟩⟩, ⟨⟨true,4593882583⟩,⟨true,4585095632⟩⟩,
        ⟨⟨false,467045860⟩,⟨false,468175620⟩⟩, ⟨⟨true,48781449⟩,⟨true,48638992⟩⟩,
        ⟨⟨false,5148761⟩,⟨false,5166701⟩⟩, ⟨⟨true,554314⟩,⟨true,551850⟩⟩,
        ⟨⟨false,59632⟩,⟨false,60213⟩⟩, ⟨⟨true,6751⟩,⟨true,6380⟩⟩,
        ⟨⟨false,578⟩,⟨false,924⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5783560233630⟩,⟨false,5785064491809⟩⟩,
        ⟨⟨true,497985909993⟩,⟨true,497549078247⟩⟩,
        ⟨⟨false,46706698341⟩,⟨false,46772388408⟩⟩, ⟨⟨true,4618319775⟩,⟨true,4609507165⟩⟩,
        ⟨⟨false,469630184⟩,⟨false,470764033⟩⟩, ⟨⟨true,49059102⟩,⟨true,48916052⟩⟩,
        ⟨⟨false,5178766⟩,⟨false,5196792⟩⟩, ⟨⟨true,557600⟩,⟨true,555122⟩⟩,
        ⟨⟨false,59992⟩,⟨false,60574⟩⟩, ⟨⟨true,6787⟩,⟨true,6419⟩⟩,
        ⟨⟨false,585⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5949860522304⟩,⟨false,5951375270335⟩⟩, [
        ⟨⟨false,5926533427516⟩,⟨false,5928063502216⟩⟩,
        ⟨⟨true,497192533995⟩,⟨true,496746930218⟩⟩,
        ⟨⟨false,46488874422⟩,⟨false,46554626526⟩⟩, ⟨⟨true,4594088647⟩,⟨true,4585298359⟩⟩,
        ⟨⟨false,467048469⟩,⟨false,468178325⟩⟩, ⟨⟨true,48781512⟩,⟨true,48639007⟩⟩,
        ⟨⟨false,5148745⟩,⟨false,5166733⟩⟩, ⟨⟨true,554346⟩,⟨true,551834⟩⟩,
        ⟨⟨false,59616⟩,⟨false,60245⟩⟩, ⟨⟨true,6783⟩,⟨true,6364⟩⟩,
        ⟨⟨false,562⟩,⟨false,956⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5949860522304⟩,⟨false,5951375270335⟩⟩,
        ⟨⟨true,499493419322⟩,⟨true,499047937284⟩⟩,
        ⟨⟨false,46723267515⟩,⟨false,46789138482⟩⟩, ⟨⟨true,4618525858⟩,⟨true,4609709911⟩⟩,
        ⟨⟨false,469632793⟩,⟨false,470766738⟩⟩, ⟨⟨true,49059165⟩,⟨true,48916067⟩⟩,
        ⟨⟨false,5178750⟩,⟨false,5196824⟩⟩, ⟨⟨true,557632⟩,⟨true,555106⟩⟩,
        ⟨⟨false,59976⟩,⟨false,60606⟩⟩, ⟨⟨true,6819⟩,⟨true,6403⟩⟩,
        ⟨⟨false,569⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6064438543872⟩,⟨false,6065960477353⟩⟩, [
        ⟨⟨false,6041108335856⟩,⟨false,6042645623446⟩⟩,
        ⟨⟨true,496513131633⟩,⟨true,496061638807⟩⟩,
        ⟨⟨false,46495033652⟩,⟨false,46560865016⟩⟩, ⟨⟨true,4594025676⟩,⟨true,4585234185⟩⟩,
        ⟨⟨false,467049140⟩,⟨false,468179058⟩⟩, ⟨⟨true,48781525⟩,⟨true,48638972⟩⟩,
        ⟨⟨false,5148729⟩,⟨false,5166765⟩⟩, ⟨⟨true,554363⟩,⟨true,551803⟩⟩,
        ⟨⟨false,59600⟩,⟨false,60277⟩⟩, ⟨⟨true,6800⟩,⟨true,6333⟩⟩,
        ⟨⟨false,546⟩,⟨false,988⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6064438543872⟩,⟨false,6065960477353⟩⟩,
        ⟨⟨true,498813985032⟩,⟨true,498362614228⟩⟩,
        ⟨⟨false,46729427096⟩,⟨false,46795377320⟩⟩, ⟨⟨true,4618462884⟩,⟨true,4609645732⟩⟩,
        ⟨⟨false,469633464⟩,⟨false,470767471⟩⟩, ⟨⟨true,49059178⟩,⟨true,48916032⟩⟩,
        ⟨⟨false,5178734⟩,⟨false,5196856⟩⟩, ⟨⟨true,557649⟩,⟨true,555075⟩⟩,
        ⟨⟨false,59960⟩,⟨false,60638⟩⟩, ⟨⟨true,6836⟩,⟨true,6372⟩⟩,
        ⟨⟨false,553⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6142726425503⟩,⟨false,6144256556582⟩⟩, [
        ⟨⟨false,6119378155849⟩,⟨false,6120923718611⟩⟩,
        ⟨⟨true,494870202726⟩,⟨true,494414635650⟩⟩,
        ⟨⟨false,46530993378⟩,⟨false,46596987058⟩⟩, ⟨⟨true,4593208401⟩,⟨true,4584411232⟩⟩,
        ⟨⟨false,467068328⟩,⟨false,468198450⟩⟩, ⟨⟨true,48781083⟩,⟨true,48638480⟩⟩,
        ⟨⟨false,5148719⟩,⟨false,5166803⟩⟩, ⟨⟨true,554379⟩,⟨true,551771⟩⟩,
        ⟨⟨false,59584⟩,⟨false,60309⟩⟩, ⟨⟨true,6816⟩,⟨true,6301⟩⟩,
        ⟨⟨false,530⟩,⟨false,1020⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6142726425503⟩,⟨false,6144256556582⟩⟩,
        ⟨⟨true,497170645492⟩,⟨true,496715201476⟩⟩,
        ⟨⟨false,46765396468⟩,⟨false,46831509007⟩⟩, ⟨⟨true,4617645375⟩,⟨true,4608822545⟩⟩,
        ⟨⟨false,469652657⟩,⟨false,470786869⟩⟩, ⟨⟨true,49058736⟩,⟨true,48915540⟩⟩,
        ⟨⟨false,5178724⟩,⟨false,5196894⟩⟩, ⟨⟨true,557665⟩,⟨true,555043⟩⟩,
        ⟨⟨false,59944⟩,⟨false,60670⟩⟩, ⟨⟨true,6852⟩,⟨true,6340⟩⟩,
        ⟨⟨false,537⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6195775987513⟩,⟨false,6197313917919⟩⟩, [
        ⟨⟨false,6172392531477⟩,⟨false,6173945983990⟩⟩,
        ⟨⟨true,492955469150⟩,⟨true,492497045822⟩⟩,
        ⟨⟨false,46601153492⟩,⟨false,46667342413⟩⟩, ⟨⟨true,4590601269⟩,⟨true,4581793453⟩⟩,
        ⟨⟨false,467166493⟩,⟨false,468297197⟩⟩, ⟨⟨true,48777360⟩,⟨true,48634687⟩⟩,
        ⟨⟨false,5148840⟩,⟨false,5166972⟩⟩, ⟨⟨true,554395⟩,⟨true,551739⟩⟩,
        ⟨⟨false,59568⟩,⟨false,60341⟩⟩, ⟨⟨true,6832⟩,⟨true,6269⟩⟩,
        ⟨⟨false,514⟩,⟨false,1052⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6195775987513⟩,⟨false,6197313917919⟩⟩,
        ⟨⟨true,495254604397⟩,⟨true,494796305779⟩⟩,
        ⟨⟨false,46835605833⟩,⟨false,46901913599⟩⟩, ⟨⟨true,4615036366⟩,⟨true,4606202886⟩⟩,
        ⟨⟨false,469750892⟩,⟨false,470885690⟩⟩, ⟨⟨true,49055012⟩,⟨true,48911745⟩⟩,
        ⟨⟨false,5178845⟩,⟨false,5197063⟩⟩, ⟨⟨true,557681⟩,⟨true,555011⟩⟩,
        ⟨⟨false,59928⟩,⟨false,60702⟩⟩, ⟨⟨true,6868⟩,⟨true,6308⟩⟩,
        ⟨⟨false,521⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6231426280268⟩,⟨false,6232970971348⟩⟩, [
        ⟨⟨false,6207995497889⟩,⟨false,6209555794680⟩⟩,
        ⟨⟨true,491128712374⟩,⟨true,490668263739⟩⟩,
        ⟨⟨false,46695560935⟩,⟨false,46761944060⟩⟩, ⟨⟨true,4585687082⟩,⟨true,4576864770⟩⟩,
        ⟨⟨false,467424075⟩,⟨false,468555810⟩⟩, ⟨⟨true,48763789⟩,⟨true,48621002⟩⟩,
        ⟨⟨false,5149537⟩,⟨false,5167721⟩⟩, ⟨⟨true,554380⟩,⟨true,551676⟩⟩,
        ⟨⟨false,59552⟩,⟨false,60373⟩⟩, ⟨⟨true,6848⟩,⟨true,6237⟩⟩,
        ⟨⟨false,498⟩,⟨false,1084⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6231426280268⟩,⟨false,6232970971348⟩⟩,
        ⟨⟨true,493425384249⟩,⟨true,492965062232⟩⟩,
        ⟨⟨false,46930142410⟩,⟨false,46996644388⟩⟩, ⟨⟨true,4610115366⟩,⟨true,4601267380⟩⟩,
        ⟨⟨false,470008835⟩,⟨false,471144666⟩⟩, ⟨⟨true,49041419⟩,⟨true,48898040⟩⟩,
        ⟨⟨false,5179544⟩,⟨false,5197812⟩⟩, ⟨⟨true,557666⟩,⟨true,554948⟩⟩,
        ⟨⟨false,59912⟩,⟨false,60734⟩⟩, ⟨⟨true,6884⟩,⟨true,6276⟩⟩,
        ⟨⟨false,505⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6255185842515⟩,⟨false,6256736059313⟩⟩, [
        ⟨⟨false,6231702174027⟩,⟨false,6233268064994⟩⟩,
        ⟨⟨true,489550666417⟩,⟨true,489088769340⟩⟩,
        ⟨⟨false,46801057170⟩,⟨false,46867615993⟩⟩, ⟨⟨true,4578603750⟩,⟨true,4569764583⟩⟩,
        ⟨⟨false,467901698⟩,⟨false,469034936⟩⟩, ⟨⟨true,48731467⟩,⟨true,48588511⟩⟩,
        ⟨⟨false,5151715⟩,⟨false,5169953⟩⟩, ⟨⟨true,554253⟩,⟨true,551501⟩⟩,
        ⟨⟨false,59538⟩,⟨false,60407⟩⟩, ⟨⟨true,6864⟩,⟨true,6205⟩⟩,
        ⟨⟨false,482⟩,⟨false,1116⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6255185842515⟩,⟨false,6256736059313⟩⟩,
        ⟨⟨true,491843787455⟩,⟨true,491382018806⟩⟩,
        ⟨⟨false,47035878088⟩,⟨false,47102555806⟩⟩, ⟨⟨true,4603015820⟩,⟨true,4594150965⟩⟩,
        ⟨⟨false,470487564⟩,⟨false,471624897⟩⟩, ⟨⟨true,49009023⟩,⟨true,48865476⟩⟩,
        ⟨⟨false,5181723⟩,⟨false,5200052⟩⟩, ⟨⟨true,557539⟩,⟨true,554773⟩⟩,
        ⟨⟨false,59898⟩,⟨false,60768⟩⟩, ⟨⟨true,6900⟩,⟨true,6244⟩⟩,
        ⟨⟨false,489⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6270889752761⟩,⟨false,6272444300829⟩⟩, [
        ⟨⟨false,6247353309237⟩,⟨false,6248923582987⟩⟩,
        ⟨⟨true,488269069378⟩,⟨true,487806121437⟩⟩,
        ⟨⟨false,46906301117⟩,⟨false,46973010354⟩⟩, ⟨⟨true,4569936132⟩,⟨true,4561079415⟩⟩,
        ⟨⟨false,468617594⟩,⟨false,469752712⟩⟩, ⟨⟨true,48672190⟩,⟨true,48529000⟩⟩,
        ⟨⟨false,5156616⟩,⟨false,5174918⟩⟩, ⟨⟨true,553865⟩,⟨true,551064⟩⟩,
        ⟨⟨false,59548⟩,⟨false,60466⟩⟩, ⟨⟨true,6880⟩,⟨true,6173⟩⟩,
        ⟨⟨false,466⟩,⟨false,1148⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6270889752761⟩,⟨false,6272444300829⟩⟩,
        ⟨⟨true,490557843948⟩,⟨true,490095026111⟩⟩,
        ⟨⟨false,47141481028⟩,⟨false,47208309245⟩⟩, ⟨⟨true,4594318463⟩,⟨true,4585436037⟩⟩,
        ⟨⟨false,471205928⟩,⟨false,472345150⟩⟩, ⟨⟨true,48949540⟩,⟨true,48805759⟩⟩,
        ⟨⟨false,5186640⟩,⟨false,5205038⟩⟩, ⟨⟨true,557151⟩,⟨true,554336⟩⟩,
        ⟨⟨false,59909⟩,⟨false,60827⟩⟩, ⟨⟨true,6916⟩,⟨true,6212⟩⟩,
        ⟨⟨false,473⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6281183445689⟩,⟨false,6282741281143⟩⟩, [
        ⟨⟨false,6257598274153⟩,⟨false,6259171871460⟩⟩,
        ⟨⟨true,487272569354⟩,⟨true,486808845145⟩⟩,
        ⟨⟨false,47003426176⟩,⟨false,47070259566⟩⟩, ⟨⟨true,4560450197⟩,⟨true,4551576510⟩⟩,
        ⟨⟨false,469545972⟩,⟨false,470683223⟩⟩, ⟨⟨true,48581164⟩,⟨true,48437679⟩⟩,
        ⟨⟨false,5165541⟩,⟨false,5183920⟩⟩, ⟨⟨true,553010⟩,⟨true,550156⟩⟩,
        ⟨⟨false,59611⟩,⟨false,60577⟩⟩, ⟨⟨true,6896⟩,⟨true,6141⟩⟩,
        ⟨⟨false,450⟩,⟨false,1180⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6281183445689⟩,⟨false,6282741281143⟩⟩,
        ⟨⟨true,489556584684⟩,⟨true,489092991809⟩⟩,
        ⟨⟨false,47239071858⟩,⟨false,47306024368⟩⟩, ⟨⟨true,4584786848⟩,⟨true,4575887415⟩⟩,
        ⟨⟨false,472138796⟩,⟨false,473280156⟩⟩, ⟨⟨true,48858073⟩,⟨true,48713993⟩⟩,
        ⟨⟨false,5195608⟩,⟨false,5214083⟩⟩, ⟨⟨true,556290⟩,⟨true,553421⟩⟩,
        ⟨⟨false,59972⟩,⟨false,60938⟩⟩, ⟨⟨true,6932⟩,⟨true,6180⟩⟩,
        ⟨⟨false,457⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6287875025258⟩,⟨false,6289435291233⟩⟩, [
        ⟨⟨false,6264247381476⟩,⟨false,6265823433051⟩⟩,
        ⟨⟨true,486523139471⟩,⟨true,486058844339⟩⟩,
        ⟨⟨false,47088025449⟩,⟨false,47154958556⟩⟩, ⟨⟨true,4550885533⟩,⟨true,4541996290⟩⟩,
        ⟨⟨false,470629005⟩,⟨false,471768527⟩⟩, ⟨⟨true,48458357⟩,⟨true,48314522⟩⟩,
        ⟨⟨false,5179468⟩,⟨false,5197937⟩⟩, ⟨⟨true,551447⟩,⟨true,548538⟩⟩,
        ⟨⟨false,59767⟩,⟨false,60782⟩⟩, ⟨⟨true,6899⟩,⟨true,6096⟩⟩,
        ⟨⟨false,434⟩,⟨false,1212⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6287875025258⟩,⟨false,6289435291233⟩⟩,
        ⟨⟨true,488802352832⟩,⟨true,488338189719⟩⟩,
        ⟨⟨false,47324214878⟩,⟨false,47391267281⟩⟩, ⟨⟨true,4575160517⟩,⟨true,4566245480⟩⟩,
        ⟨⟨false,473228834⟩,⟨false,474372472⟩⟩, ⟨⟨true,48734467⟩,⟨true,48590038⟩⟩,
        ⟨⟨false,5209627⟩,⟨false,5228190⟩⟩, ⟨⟨true,554716⟩,⟨true,551796⟩⟩,
        ⟨⟨false,60130⟩,⟨false,61145⟩⟩, ⟨⟨true,6935⟩,⟨true,6135⟩⟩,
        ⟨⟨false,441⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5514197101979⟩,⟨false,5520848491332⟩⟩, [
        ⟨⟨false,5479794541425⟩,⟨false,5486451608386⟩⟩,
        ⟨⟨true,613424786386⟩,⟨true,612207767171⟩⟩,
        ⟨⟨false,68488524076⟩,⟨false,68678345363⟩⟩, ⟨⟨true,7699477472⟩,⟨true,7672119111⟩⟩,
        ⟨⟨false,860567064⟩,⟨false,864328741⟩⟩, ⟨⟨true,97155087⟩,⟨true,96653681⟩⟩,
        ⟨⟨false,10869452⟩,⟨false,10934863⟩⟩, ⟨⟨true,1232302⟩,⟨true,1223882⟩⟩,
        ⟨⟨false,137964⟩,⟨false,139062⟩⟩, ⟨⟨true,15729⟩,⟨true,15553⟩⟩,
        ⟨⟨false,1737⟩,⟨false,1803⟩⟩, ⟨⟨true,227⟩,⟨true,173⟩⟩], [
        ⟨⟨false,5514197101979⟩,⟨false,5520848491332⟩⟩,
        ⟨⟨true,617281028288⟩,⟨true,616061590257⟩⟩,
        ⟨⟨false,68920803593⟩,⟨false,69111243411⟩⟩, ⟨⟨true,7748137877⟩,⟨true,7720670531⟩⟩,
        ⟨⟨false,866027097⟩,⟨false,869805531⟩⟩, ⟨⟨true,97772286⟩,⟨true,97268482⟩⟩,
        ⟨⟨false,10938763⟩,⟨false,11004502⟩⟩, ⟨⟨true,1240175⟩,⟨true,1231702⟩⟩,
        ⟨⟨false,138846⟩,⟨false,139952⟩⟩, ⟨⟨true,15830⟩,⟨true,15656⟩⟩,
        ⟨⟨false,1745⟩,⟨false,1814⟩⟩, ⟨⟨true,229⟩,⟨true,174⟩⟩, ⟨⟨true,5⟩,⟨false,50⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8988192697683⟩,⟨false,8998518800550⟩⟩, [
        ⟨⟨false,8937309995370⟩,⟨false,8947648744175⟩⟩,
        ⟨⟨true,950673860480⟩,⟨true,948814530865⟩⟩,
        ⟨⟨false,101317688811⟩,⟨false,101598292148⟩⟩,
        ⟨⟨true,10918631995⟩,⟨true,10879610261⟩⟩, ⟨⟨false,1174494023⟩,⟨false,1179675099⟩⟩,
        ⟨⟨true,128099687⟩,⟨true,127431413⟩⟩, ⟨⟨false,13892007⟩,⟨false,13976595⟩⟩,
        ⟨⟨true,1531805⟩,⟨true,1521190⟩⟩, ⟨⟨false,167240⟩,⟨false,168614⟩⟩,
        ⟨⟨true,18671⟩,⟨true,18421⟩⟩, ⟨⟨false,1996⟩,⟨false,2117⟩⟩, ⟨⟨true,282⟩,⟨true,174⟩⟩], [
        ⟨⟨false,8988192697683⟩,⟨false,8998518800550⟩⟩,
        ⟨⟨true,956140984976⟩,⟨true,954278517336⟩⟩,
        ⟨⟨false,101907561180⟩,⟨false,102188992615⟩⟩,
        ⟨⟨true,10982777508⟩,⟨true,10943612381⟩⟩, ⟨⟨false,1181471419⟩,⟨false,1186674025⟩⟩,
        ⟨⟨true,128866757⟩,⟨true,128195477⟩⟩, ⟨⟨false,13976023⟩,⟨false,14061016⟩⟩,
        ⟨⟨true,1541137⟩,⟨true,1530460⟩⟩, ⟨⟨false,168268⟩,⟨false,169650⟩⟩,
        ⟨⟨true,18786⟩,⟨true,18537⟩⟩, ⟨⟨false,2004⟩,⟨false,2132⟩⟩, ⟨⟨true,284⟩,⟨true,175⟩⟩,
        ⟨⟨true,21⟩,⟨false,82⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11157553178124⟩,⟨false,11169852093170⟩⟩, [
        ⟨⟨false,11099196277240⟩,⟨false,11111513231362⟩⟩,
        ⟨⟨true,1130235877334⟩,⟨true,1128043989519⟩⟩,
        ⟨⟨false,116213736910⟩,⟨false,116536263447⟩⟩,
        ⟨⟨true,12164420482⟩,⟨true,12120692600⟩⟩, ⟨⟨false,1278146074⟩,⟨false,1283823517⟩⟩,
        ⟨⟨true,136827289⟩,⟨true,136108621⟩⟩, ⟨⟨false,14620079⟩,⟨false,14709679⟩⟩,
        ⟨⟨true,1593535⟩,⟨true,1582404⟩⟩, ⟨⟨false,172378⟩,⟨false,173841⟩⟩,
        ⟨⟨true,19137⟩,⟨true,18833⟩⟩, ⟨⟨false,2007⟩,⟨false,2179⟩⟩, ⟨⟨true,314⟩,⟨true,158⟩⟩], [
        ⟨⟨false,11157553178124⟩,⟨false,11169852093170⟩⟩,
        ⟨⟨true,1136325887162⟩,⟨true,1134130702332⟩⟩,
        ⟨⟨false,116855618192⟩,⟨false,117179037858⟩⟩,
        ⟨⟨true,12232929805⟩,⟨true,12189048673⟩⟩, ⟨⟨false,1285488806⟩,⟨false,1291188977⟩⟩,
        ⟨⟨true,137625217⟩,⟨true,136903405⟩⟩, ⟨⟨false,14706683⟩,⟨false,14796703⟩⟩,
        ⟨⟨true,1603085⟩,⟨true,1591892⟩⟩, ⟨⟨false,173424⟩,⟨false,174897⟩⟩,
        ⟨⟨true,19253⟩,⟨true,18949⟩⟩, ⟨⟨false,2015⟩,⟨false,2194⟩⟩, ⟨⟨true,316⟩,⟨true,159⟩⟩,
        ⟨⟨true,37⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12500286191165⟩,⟨false,12513607050053⟩⟩, [
        ⟨⟨false,12438776766063⟩,⟨false,12452119108138⟩⟩,
        ⟨⟨true,1221990193763⟩,⟨true,1219628883038⟩⟩,
        ⟨⟨false,122498537578⟩,⟨false,122839670221⟩⟩,
        ⟨⟨true,12599043784⟩,⟨true,12553542259⟩⟩, ⟨⟨false,1308063202⟩,⟨false,1313898081⟩⟩,
        ⟨⟨true,138915584⟩,⟨true,138183496⟩⟩, ⟨⟨false,14764445⟩,⟨false,14855183⟩⟩,
        ⟨⟨true,1603722⟩,⟨true,1592464⟩⟩, ⟨⟨false,173058⟩,⟨false,174576⟩⟩,
        ⟨⟨true,19211⟩,⟨true,18858⟩⟩, ⟨⟨false,1991⟩,⟨false,2211⟩⟩, ⟨⟨true,346⟩,⟨true,142⟩⟩], [
        ⟨⟨false,12500286191165⟩,⟨false,12513607050053⟩⟩,
        ⟨⟨true,1228297336841⟩,⟨true,1225932719152⟩⟩,
        ⟨⟨false,123155425796⟩,⟨false,123497469726⟩⟩,
        ⟨⟨true,12668596414⟩,⟨true,12622939139⟩⟩, ⟨⟨false,1315478358⟩,⟨false,1321336231⟩⟩,
        ⟨⟨true,139718593⟩,⟨true,138983335⟩⟩, ⟨⟨false,14851401⟩,⟨false,14942566⟩⟩,
        ⟨⟨true,1613299⟩,⟨true,1601979⟩⟩, ⟨⟨false,174108⟩,⟨false,175636⟩⟩,
        ⟨⟨true,19327⟩,⟨true,18974⟩⟩, ⟨⟨false,1999⟩,⟨false,2226⟩⟩, ⟨⟨true,348⟩,⟨true,143⟩⟩,
        ⟨⟨true,53⟩,⟨false,146⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13324050724937⟩,⟨false,13337876436133⟩⟩, [
        ⟨⟨false,13261342144058⟩,⟨false,13275191234024⟩⟩,
        ⟨⟨true,1266286437693⟩,⟨true,1263840057346⟩⟩,
        ⟨⟨false,124889259114⟩,⟨false,125238214387⟩⟩,
        ⟨⟨true,12729690154⟩,⟨true,12683582588⟩⟩, ⟨⟨false,1315176671⟩,⟨false,1321054895⟩⟩,
        ⟨⟨true,139309789⟩,⟨true,138574710⟩⟩, ⟨⟨false,14786060⟩,⟨false,14877022⟩⟩,
        ⟨⟨true,1604959⟩,⟨true,1593642⟩⟩, ⟨⟨false,173099⟩,⟨false,174669⟩⟩,
        ⟨⟨true,19243⟩,⟨true,18842⟩⟩, ⟨⟨false,1975⟩,⟨false,2243⟩⟩, ⟨⟨true,378⟩,⟨true,126⟩⟩], [
        ⟨⟨false,13324050724937⟩,⟨false,13337876436133⟩⟩,
        ⟨⟨true,1272658795369⟩,⟨true,1270209120165⟩⟩,
        ⟨⟨false,125549715383⟩,⟨false,125899586392⟩⟩,
        ⟨⟨true,12799439557⟩,⟨true,12753175705⟩⟩, ⟨⟨false,1322602674⟩,⟨false,1328503941⟩⟩,
        ⟨⟨true,140113405⟩,⟨true,139375151⟩⟩, ⟨⟨false,14873048⟩,⟨false,14964439⟩⟩,
        ⟨⟨true,1614537⟩,⟨true,1603158⟩⟩, ⟨⟨false,174149⟩,⟨false,175729⟩⟩,
        ⟨⟨true,19359⟩,⟨true,18958⟩⟩, ⟨⟨false,1983⟩,⟨false,2258⟩⟩, ⟨⟨true,380⟩,⟨true,127⟩⟩,
        ⟨⟨true,69⟩,⟨false,178⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13824974900994⟩,⟨false,13839033392200⟩⟩, [
        ⟨⟨false,13761879005468⟩,⟨false,13775961769659⟩⟩,
        ⟨⟨true,1285871399097⟩,⟨true,1283382641107⟩⟩,
        ⟨⟨false,125661163120⟩,⟨false,126013157068⟩⟩,
        ⟨⟨true,12760693822⟩,⟨true,12714408310⟩⟩, ⟨⟨false,1316420384⟩,⟨false,1322308189⟩⟩,
        ⟨⟨true,139360955⟩,⟨true,138625354⟩⟩, ⟨⟨false,14788118⟩,⟨false,14879151⟩⟩,
        ⟨⟨true,1605070⟩,⟨true,1593704⟩⟩, ⟨⟨false,173083⟩,⟨false,174701⟩⟩,
        ⟨⟨true,19275⟩,⟨true,18826⟩⟩, ⟨⟨false,1959⟩,⟨false,2275⟩⟩, ⟨⟨true,410⟩,⟨true,110⟩⟩], [
        ⟨⟨false,13824974900994⟩,⟨false,13839033392200⟩⟩,
        ⟨⟨true,1292259216992⟩,⟨true,1289767171041⟩⟩,
        ⟨⟨false,126322243442⟩,⟨false,126675154041⟩⟩,
        ⟨⟨true,12830468732⟩,⟨true,12784026849⟩⟩, ⟨⟨false,1323847432⟩,⟨false,1329758284⟩⟩,
        ⟨⟨true,140164615⟩,⟨true,139425834⟩⟩, ⟨⟨false,14875108⟩,⟨false,14966568⟩⟩,
        ⟨⟨true,1614648⟩,⟨true,1603220⟩⟩, ⟨⟨false,174133⟩,⟨false,175761⟩⟩,
        ⟨⟨true,19391⟩,⟨true,18942⟩⟩, ⟨⟨false,1967⟩,⟨false,2290⟩⟩, ⟨⟨true,412⟩,⟨true,111⟩⟩,
        ⟨⟨true,85⟩,⟨false,210⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14126898022730⟩,⟨false,14141052107474⟩⟩, [
        ⟨⟨false,14063710193692⟩,⟨false,14077888887358⟩⟩,
        ⟨⟨true,1293213420263⟩,⟨true,1290703462187⟩⟩,
        ⟨⟨false,125844151625⟩,⟨false,126197168889⟩⟩,
        ⟨⟨true,12765430603⟩,⟨true,12719105559⟩⟩, ⟨⟨false,1316543745⟩,⟨false,1322432983⟩⟩,
        ⟨⟨true,139364327⟩,⟨true,138628640⟩⟩, ⟨⟨false,14788183⟩,⟨false,14879265⟩⟩,
        ⟨⟨true,1605102⟩,⟨true,1593688⟩⟩, ⟨⟨false,173067⟩,⟨false,174733⟩⟩,
        ⟨⟨true,19307⟩,⟨true,18810⟩⟩, ⟨⟨false,1943⟩,⟨false,2307⟩⟩, ⟨⟨true,442⟩,⟨true,94⟩⟩], [
        ⟨⟨false,14126898022730⟩,⟨false,14141052107474⟩⟩,
        ⟨⟨true,1299603596242⟩,⟨true,1297090351860⟩⟩,
        ⟨⟨false,126505293921⟩,⟨false,126859227986⟩⟩,
        ⟨⟨true,12835207184⟩,⟨true,12788725757⟩⟩, ⟨⟨false,1323970837⟩,⟨false,1329883125⟩⟩,
        ⟨⟨true,140167987⟩,⟨true,139429121⟩⟩, ⟨⟨false,14875173⟩,⟨false,14966682⟩⟩,
        ⟨⟨true,1614680⟩,⟨true,1603204⟩⟩, ⟨⟨false,174117⟩,⟨false,175793⟩⟩,
        ⟨⟨true,19423⟩,⟨true,18926⟩⟩, ⟨⟨false,1951⟩,⟨false,2322⟩⟩, ⟨⟨true,444⟩,⟨true,95⟩⟩,
        ⟨⟨true,101⟩,⟨false,242⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14307272975703⟩,⟨false,14321457472234⟩⟩, [
        ⟨⟨false,14244075476674⟩,⟨false,14258284650978⟩⟩,
        ⟨⟨true,1294916577604⟩,⟨true,1292395766875⟩⟩,
        ⟨⟨false,125863306274⟩,⟨false,126216554981⟩⟩,
        ⟨⟨true,12765673526⟩,⟨true,12719344154⟩⟩, ⟨⟨false,1316546868⟩,⟨false,1322436217⟩⟩,
        ⟨⟨true,139364397⟩,⟨true,138628662⟩⟩, ⟨⟨false,14788167⟩,⟨false,14879297⟩⟩,
        ⟨⟨true,1605134⟩,⟨true,1593672⟩⟩, ⟨⟨false,173051⟩,⟨false,174765⟩⟩,
        ⟨⟨true,19339⟩,⟨true,18794⟩⟩, ⟨⟨false,1927⟩,⟨false,2339⟩⟩, ⟨⟨true,474⟩,⟨true,78⟩⟩], [
        ⟨⟨false,14307272975703⟩,⟨false,14321457472234⟩⟩,
        ⟨⟨true,1301306873966⟩,⟨true,1298782776928⟩⟩,
        ⟨⟨false,126524450157⟩,⟨false,126878615670⟩⟩,
        ⟨⟨true,12835450129⟩,⟨true,12788964375⟩⟩, ⟨⟨false,1323973960⟩,⟨false,1329886359⟩⟩,
        ⟨⟨true,140168057⟩,⟨true,139429143⟩⟩, ⟨⟨false,14875157⟩,⟨false,14966714⟩⟩,
        ⟨⟨true,1614712⟩,⟨true,1603188⟩⟩, ⟨⟨false,174101⟩,⟨false,175825⟩⟩,
        ⟨⟨true,19455⟩,⟨true,18910⟩⟩, ⟨⟨false,1935⟩,⟨false,2354⟩⟩, ⟨⟨true,476⟩,⟨true,79⟩⟩,
        ⟨⟨true,117⟩,⟨false,274⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14414075489117⟩,⟨false,14428276993362⟩⟩, [
        ⟨⟨false,14350875349170⟩,⟨false,14365101559053⟩⟩,
        ⟨⟨true,1294327426455⟩,⟨true,1291800393698⟩⟩,
        ⟨⟨false,125868521727⟩,⟨false,126221847228⟩⟩,
        ⟨⟨true,12765621539⟩,⟨true,12719291040⟩⟩, ⟨⟨false,1316547406⟩,⟨false,1322436815⟩⟩,
        ⟨⟨true,139364410⟩,⟨true,138628627⟩⟩, ⟨⟨false,14788151⟩,⟨false,14879329⟩⟩,
        ⟨⟨true,1605151⟩,⟨true,1593641⟩⟩, ⟨⟨false,173035⟩,⟨false,174797⟩⟩,
        ⟨⟨true,19356⟩,⟨true,18763⟩⟩, ⟨⟨false,1911⟩,⟨false,2371⟩⟩, ⟨⟨true,491⟩,⟨true,47⟩⟩], [
        ⟨⟨false,14414075489117⟩,⟨false,14428276993362⟩⟩,
        ⟨⟨true,1300717696422⟩,⟨true,1298187377596⟩⟩,
        ⟨⟨false,126529665893⟩,⟨false,126883908204⟩⟩,
        ⟨⟨true,12835398138⟩,⟨true,12788911258⟩⟩, ⟨⟨false,1323974498⟩,⟨false,1329886957⟩⟩,
        ⟨⟨true,140168070⟩,⟨true,139429108⟩⟩, ⟨⟨false,14875141⟩,⟨false,14966746⟩⟩,
        ⟨⟨true,1614729⟩,⟨true,1603157⟩⟩, ⟨⟨false,174085⟩,⟨false,175857⟩⟩,
        ⟨⟨true,19472⟩,⟨true,18879⟩⟩, ⟨⟨false,1919⟩,⟨false,2386⟩⟩, ⟨⟨true,493⟩,⟨true,48⟩⟩,
        ⟨⟨true,133⟩,⟨false,306⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14476752137041⟩,⟨false,14490973555342⟩⟩, [
        ⟨⟨false,14413538097411⟩,⟨false,14427784293103⟩⟩,
        ⟨⟨true,1293039379177⟩,⟨true,1290508251131⟩⟩,
        ⟨⟨false,125896167108⟩,⟨false,126249649949⟩⟩,
        ⟨⟨true,12765004421⟩,⟨true,12718668707⟩⟩, ⟨⟨false,1316561650⟩,⟨false,1322451253⟩⟩,
        ⟨⟨true,139364095⟩,⟨true,138628258⟩⟩, ⟨⟨false,14788138⟩,⟨false,14879364⟩⟩,
        ⟨⟨true,1605167⟩,⟨true,1593609⟩⟩, ⟨⟨false,173019⟩,⟨false,174829⟩⟩,
        ⟨⟨true,19372⟩,⟨true,18731⟩⟩, ⟨⟨false,1895⟩,⟨false,2403⟩⟩, ⟨⟨true,507⟩,⟨true,15⟩⟩], [
        ⟨⟨false,14476752137041⟩,⟨false,14490973555342⟩⟩,
        ⟨⟨true,1299429338820⟩,⟨true,1296894925544⟩⟩,
        ⟨⟨false,126557318450⟩,⟨false,126911718088⟩⟩,
        ⟨⟨true,12834780849⟩,⟨true,12788288755⟩⟩, ⟨⟨false,1323988747⟩,⟨false,1329901399⟩⟩,
        ⟨⟨true,140167755⟩,⟨true,139428739⟩⟩, ⟨⟨false,14875128⟩,⟨false,14966781⟩⟩,
        ⟨⟨true,1614745⟩,⟨true,1603125⟩⟩, ⟨⟨false,174069⟩,⟨false,175889⟩⟩,
        ⟨⟨true,19488⟩,⟨true,18847⟩⟩, ⟨⟨false,1903⟩,⟨false,2418⟩⟩, ⟨⟨true,509⟩,⟨true,16⟩⟩,
        ⟨⟨true,149⟩,⟨false,338⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14513209440788⟩,⟨false,14527448387088⟩⟩, [
        ⟨⟨false,14449971783039⟩,⟨false,14464235579274⟩⟩,
        ⟨⟨true,1291739567163⟩,⟨true,1289205626158⟩⟩,
        ⟨⟨false,125943223355⟩,⟨false,126296888854⟩⟩,
        ⟨⟨true,12763276146⟩,⟨true,12716930927⟩⟩, ⟨⟨false,1316625988⟩,⟨false,1322516091⟩⟩,
        ⟨⟨true,139361690⟩,⟨true,138625784⟩⟩, ⟨⟨false,14788205⟩,⟨false,14879480⟩⟩,
        ⟨⟨true,1605183⟩,⟨true,1593577⟩⟩, ⟨⟨false,173003⟩,⟨false,174861⟩⟩,
        ⟨⟨true,19388⟩,⟨true,18699⟩⟩, ⟨⟨false,1879⟩,⟨false,2435⟩⟩, ⟨⟨true,523⟩,⟨false,17⟩⟩], [
        ⟨⟨false,14513209440788⟩,⟨false,14527448387088⟩⟩,
        ⟨⟨true,1298128659433⟩,⟨true,1295591434310⟩⟩,
        ⟨⟨false,126604407002⟩,⟨false,126958989299⟩⟩,
        ⟨⟨true,12833051357⟩,⟨true,12786549752⟩⟩, ⟨⟨false,1324053132⟩,⟨false,1329966286⟩⟩,
        ⟨⟨true,140165348⟩,⟨true,139426263⟩⟩, ⟨⟨false,14875195⟩,⟨false,14966897⟩⟩,
        ⟨⟨true,1614761⟩,⟨true,1603093⟩⟩, ⟨⟨false,174053⟩,⟨false,175921⟩⟩,
        ⟨⟨true,19504⟩,⟨true,18815⟩⟩, ⟨⟨false,1887⟩,⟨false,2450⟩⟩, ⟨⟨true,525⟩,⟨false,16⟩⟩,
        ⟨⟨true,165⟩,⟨false,370⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14534228720387⟩,⟨false,14548481295825⟩⟩, [
        ⟨⟨false,14470963605274⟩,⟨false,14485241086720⟩⟩,
        ⟨⟨true,1290671537495⟩,⟨true,1288135620798⟩⟩,
        ⟨⟨false,125997958384⟩,⟨false,126351797510⟩⟩,
        ⟨⟨true,12760450497⟩,⟨true,12714092730⟩⟩, ⟨⟨false,1316772896⟩,⟨false,1322663868⟩⟩,
        ⟨⟨true,139354020⟩,⟨true,138618016⟩⟩, ⟨⟨false,14788587⟩,⟨false,14879913⟩⟩,
        ⟨⟨true,1605186⟩,⟨true,1593532⟩⟩, ⟨⟨false,172987⟩,⟨false,174893⟩⟩,
        ⟨⟨true,19404⟩,⟨true,18667⟩⟩, ⟨⟨false,1863⟩,⟨false,2467⟩⟩, ⟨⟨true,539⟩,⟨false,49⟩⟩], [
        ⟨⟨false,14534228720387⟩,⟨false,14548481295825⟩⟩,
        ⟨⟨true,1297059212360⟩,⟨true,1294520012512⟩⟩,
        ⟨⟨false,126659215731⟩,⟨false,127013971699⟩⟩,
        ⟨⟨true,12830221848⟩,⟨true,12783707689⟩⟩, ⟨⟨false,1324200242⟩,⟨false,1330114267⟩⟩,
        ⟨⟨true,140157667⟩,⟨true,139418482⟩⟩, ⟨⟨false,14875578⟩,⟨false,14967330⟩⟩,
        ⟨⟨true,1614764⟩,⟨true,1603048⟩⟩, ⟨⟨false,174037⟩,⟨false,175953⟩⟩,
        ⟨⟨true,19520⟩,⟨true,18783⟩⟩, ⟨⟨false,1871⟩,⟨false,2482⟩⟩, ⟨⟨true,541⟩,⟨false,48⟩⟩,
        ⟨⟨true,181⟩,⟨false,402⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14546240451505⟩,⟨false,14560502883985⟩⟩, [
        ⟨⟨false,14482948906305⟩,⟨false,14497236281409⟩⟩,
        ⟨⟨true,1289878585894⟩,⟨true,1287341251129⟩⟩,
        ⟨⟨false,126050647791⟩,⟨false,126404637068⟩⟩,
        ⟨⟨true,12756934089⟩,⟨true,12710562554⟩⟩, ⟨⟨false,1317008587⟩,⟨false,1322900758⟩⟩,
        ⟨⟨true,139338176⟩,⟨true,138602030⟩⟩, ⟨⟨false,14789636⟩,⟨false,14881017⟩⟩,
        ⟨⟨true,1605137⟩,⟨true,1593435⟩⟩, ⟨⟨false,172971⟩,⟨false,174925⟩⟩,
        ⟨⟨true,19420⟩,⟨true,18635⟩⟩, ⟨⟨false,1847⟩,⟨false,2499⟩⟩, ⟨⟨true,555⟩,⟨false,81⟩⟩], [
        ⟨⟨false,14546240451505⟩,⟨false,14560502883985⟩⟩,
        ⟨⟨true,1296264496808⟩,⟨true,1293723879524⟩⟩,
        ⟨⟨false,126712023370⟩,⟨false,127066929582⟩⟩,
        ⟨⟨true,12826697479⟩,⟨true,12780169540⟩⟩, ⟨⟨false,1324436472⟩,⟨false,1330351693⟩⟩,
        ⟨⟨true,140141786⟩,⟨true,139402459⟩⟩, ⟨⟨false,14876630⟩,⟨false,14968436⟩⟩,
        ⟨⟨true,1614715⟩,⟨true,1602950⟩⟩, ⟨⟨false,174021⟩,⟨false,175985⟩⟩,
        ⟨⟨true,19536⟩,⟨true,18751⟩⟩, ⟨⟨false,1855⟩,⟨false,2514⟩⟩, ⟨⟨true,557⟩,⟨false,80⟩⟩,
        ⟨⟨true,197⟩,⟨false,434⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14553044194019⟩,⟨false,14567313412585⟩⟩, [
        ⟨⟨false,14489729971909⟩,⟨false,14504024153473⟩⟩,
        ⟨⟨true,1289325782356⟩,⟨true,1286787434777⟩⟩,
        ⟨⟨false,126095843619⟩,⟨false,126449955308⟩⟩,
        ⟨⟨true,12753228285⟩,⟨true,12706843273⟩⟩, ⟨⟨false,1317313320⟩,⟨false,1323206899⟩⟩,
        ⟨⟨true,139313064⟩,⟨true,138576737⟩⟩, ⟨⟨false,14791690⟩,⟨false,14883134⟩⟩,
        ⟨⟨true,1604989⟩,⟨true,1593238⟩⟩, ⟨⟨false,172961⟩,⟨false,174963⟩⟩,
        ⟨⟨true,19436⟩,⟨true,18603⟩⟩, ⟨⟨false,1831⟩,⟨false,2531⟩⟩, ⟨⟨true,571⟩,⟨false,113⟩⟩], [
        ⟨⟨false,14553044194019⟩,⟨false,14567313412585⟩⟩,
        ⟨⟨true,1295709833824⟩,⟨true,1293168203773⟩⟩,
        ⟨⟨false,126757372105⟩,⟨false,127112400874⟩⟩,
        ⟨⟨true,12822979062⟩,⟨true,12776437627⟩⟩, ⟨⟨false,1324742249⟩,⟨false,1330658881⟩⟩,
        ⟨⟨true,140116587⟩,⟨true,139377080⟩⟩, ⟨⟨false,14878692⟩,⟨false,14970559⟩⟩,
        ⟨⟨true,1614566⟩,⟨true,1602750⟩⟩, ⟨⟨false,174011⟩,⟨false,176023⟩⟩,
        ⟨⟨true,19552⟩,⟨true,18719⟩⟩, ⟨⟨false,1839⟩,⟨false,2546⟩⟩, ⟨⟨true,573⟩,⟨false,112⟩⟩,
        ⟨⟨true,213⟩,⟨false,466⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14556864029228⟩,⟨false,14571137750525⟩⟩, [
        ⟨⟨false,14493531827052⟩,⟨false,14507830520463⟩⟩,
        ⟨⟨true,1288957147493⟩,⟨true,1286418090019⟩⟩,
        ⟨⟨false,126131661243⟩,⟨false,126485869016⟩⟩,
        ⟨⟨true,12749740990⟩,⟨true,12703343747⟩⟩, ⟨⟨false,1317653550⟩,⟨false,1323548627⟩⟩,
        ⟨⟨true,139279822⟩,⟨true,138543278⟩⟩, ⟨⟨false,14794925⟩,⟨false,14886437⟩⟩,
        ⟨⟨true,1604693⟩,⟨true,1592891⟩⟩, ⟨⟨false,172968⟩,⟨false,175019⟩⟩,
        ⟨⟨true,19452⟩,⟨true,18571⟩⟩, ⟨⟨false,1815⟩,⟨false,2563⟩⟩, ⟨⟨true,587⟩,⟨false,145⟩⟩], [
        ⟨⟨false,14556864029228⟩,⟨false,14571137750525⟩⟩,
        ⟨⟨true,1295339448310⟩,⟨true,1292797107912⟩⟩,
        ⟨⟨false,126793360541⟩,⟨false,127148485566⟩⟩,
        ⟨⟨true,12819475067⟩,⟨true,12772921369⟩⟩, ⟨⟨false,1325084115⟩,⟨false,1331002249⟩⟩,
        ⟨⟨true,140083184⟩,⟨true,139343461⟩⟩, ⟨⟨false,14881942⟩,⟨false,14973878⟩⟩,
        ⟨⟨true,1614267⟩,⟨true,1602402⟩⟩, ⟨⟨false,174018⟩,⟨false,176079⟩⟩,
        ⟨⟨true,19568⟩,⟨true,18687⟩⟩, ⟨⟨false,1823⟩,⟨false,2578⟩⟩, ⟨⟨true,589⟩,⟨false,144⟩⟩,
        ⟨⟨true,229⟩,⟨false,498⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14558989699384⟩,⟨false,14573266321654⟩⟩, [
        ⟨⟨false,14495644052421⟩,⟨false,14509945649086⟩⟩,
        ⟨⟨true,1288719564001⟩,⟨true,1286180019599⟩⟩,
        ⟨⟨false,126158426243⟩,⟨false,126512707300⟩⟩,
        ⟨⟨true,12746721112⟩,⟨true,12700313394⟩⟩, ⟨⟨false,1317994798⟩,⟨false,1323891344⟩⟩,
        ⟨⟨true,139241220⟩,⟨true,138504439⟩⟩, ⟨⟨false,14799281⟩,⟨false,14890862⟩⟩,
        ⟨⟨true,1604220⟩,⟨true,1592367⟩⟩, ⟨⟨false,173001⟩,⟨false,175100⟩⟩,
        ⟨⟨true,19468⟩,⟨true,18539⟩⟩, ⟨⟨false,1799⟩,⟨false,2595⟩⟩, ⟨⟨true,603⟩,⟨false,177⟩⟩], [
        ⟨⟨false,14558989699384⟩,⟨false,14573266321654⟩⟩,
        ⟨⟨true,1295100347810⟩,⟨true,1292557519686⟩⟩,
        ⟨⟨false,126820296981⟩,⟨false,127175495496⟩⟩,
        ⟨⟨true,12816435784⟩,⟨true,12769871571⟩⟩, ⟨⟨false,1325427565⟩,⟨false,1331347170⟩⟩,
        ⟨⟨true,140044330⟩,⟨true,139304370⟩⟩, ⟨⟨false,14886326⟩,⟨false,14978334⟩⟩,
        ⟨⟨true,1613791⟩,⟨true,1601874⟩⟩, ⟨⟨false,174051⟩,⟨false,176160⟩⟩,
        ⟨⟨true,19584⟩,⟨true,18655⟩⟩, ⟨⟨false,1807⟩,⟨false,2610⟩⟩, ⟨⟨true,605⟩,⟨false,176⟩⟩,
        ⟨⟨true,245⟩,⟨false,530⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,382865656100⟩,⟨true,373048587995⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,382865656100⟩,⟨true,373048587995⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z36B1
