import Discharge.CalEarly.P3Z41D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z41B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z41D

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

private def midA : Iv := ⟨⟨false,22501518316799⟩,⟨false,22503556142712⟩⟩
private def halfA : Iv := ⟨⟨false,4009412883151⟩,⟨false,4009476060055⟩⟩
private def midB : Iv := ⟨⟨false,30641493214183⟩,⟨false,30642543715592⟩⟩
private def halfB : Iv := ⟨⟨false,4129511512824⟩,⟨false,4130562014233⟩⟩
private def midDiff : Iv := ⟨⟨true,8139974897387⟩,⟨true,8138987572877⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135971444491⟩,⟨true,4135919012815⟩⟩,
    ⟨⟨false,131965125958⟩,⟨false,131966048330⟩⟩, ⟨⟨false,1171576681⟩,⟨false,1171667501⟩⟩,
    ⟨⟨true,13623323⟩,⟨true,13623197⟩⟩, ⟨⟨true,1040028⟩,⟨true,1039935⟩⟩,
    ⟨⟨false,10959⟩,⟨false,10963⟩⟩, ⟨⟨false,1344⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135917889171⟩,⟨false,4135972604044⟩⟩,
    ⟨⟨false,131314186803⟩,⟨false,131350184241⟩⟩, ⟨⟨false,1446448857⟩,⟨false,1447117011⟩⟩,
    ⟨⟨true,12252466⟩,⟨true,12240019⟩⟩, ⟨⟨true,1289617⟩,⟨true,1288365⟩⟩,
    ⟨⟨false,5353⟩,⟨false,5376⟩⟩, ⟨⟨false,1965⟩,⟨false,1973⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1792871402330⟩,⟨false,1793458960968⟩⟩, [
        ⟨⟨false,1781631221718⟩,⟨false,1782224096978⟩⟩,
        ⟨⟨true,199747323831⟩,⟨true,199589066051⟩⟩,
        ⟨⟨false,22389947127⟩,⟨false,22418231639⟩⟩, ⟨⟨true,2519524426⟩,⟨true,2515138204⟩⟩,
        ⟨⟨false,282915828⟩,⟨false,283548164⟩⟩, ⟨⟨true,31953588⟩,⟨true,31866353⟩⟩,
        ⟨⟨false,3594003⟩,⟨false,3605709⟩⟩, ⟨⟨true,407423⟩,⟨true,405857⟩⟩,
        ⟨⟨false,45878⟩,⟨false,46109⟩⟩, ⟨⟨true,5244⟩,⟨true,5172⟩⟩,
        ⟨⟨false,565⟩,⟨false,618⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1792871402330⟩,⟨false,1793458960968⟩⟩,
        ⟨⟨true,201009991359⟩,⟨true,200851723490⟩⟩,
        ⟨⟨false,22531978550⟩,⟨false,22560333950⟩⟩, ⟨⟨true,2535538341⟩,⟨true,2531136113⟩⟩,
        ⟨⟨false,284720150⟩,⟨false,285355218⟩⟩, ⟨⟨true,32157769⟩,⟨true,32070116⟩⟩,
        ⟨⟨false,3617041⟩,⟨false,3628812⟩⟩, ⟨⟨true,410037⟩,⟨true,408467⟩⟩,
        ⟨⟨false,46175⟩,⟨false,46403⟩⟩, ⟨⟨true,5279⟩,⟨true,5206⟩⟩,
        ⟨⟨false,569⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3101629236003⟩,⟨false,3102596053719⟩⟩, [
        ⟨⟨false,3084164202759⟩,⟨false,3085140219240⟩⟩,
        ⟨⟨true,326862066193⟩,⟨true,326599364920⟩⟩,
        ⟨⟨false,34797463357⟩,⟨false,34842669729⟩⟩, ⟨⟨true,3736132701⟩,⟨true,3729416472⟩⟩,
        ⟨⟨false,401965760⟩,⟨false,402894255⟩⟩, ⟨⟨true,43681975⟩,⟨true,43558811⟩⟩,
        ⟨⟨false,4744356⟩,⟨false,4760309⟩⟩, ⟨⟨true,521296⟩,⟨true,519214⟩⟩,
        ⟨⟨false,57049⟩,⟨false,57375⟩⟩, ⟨⟨true,6381⟩,⟨true,6254⟩⟩,
        ⟨⟨false,649⟩,⟨false,754⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3101629236003⟩,⟨false,3102596053719⟩⟩,
        ⟨⟨true,328733900641⟩,⟨true,328471230598⟩⟩,
        ⟨⟨false,34999223074⟩,⟨false,35044530270⟩⟩, ⟨⟨true,3758019229⟩,⟨true,3751280631⟩⟩,
        ⟨⟨false,404347242⟩,⟨false,405279438⟩⟩, ⟨⟨true,43943168⟩,⟨true,43819456⟩⟩,
        ⟨⟨false,4773008⟩,⟨false,4789046⟩⟩, ⟨⟨true,524468⟩,⟨true,522380⟩⟩,
        ⟨⟨false,57399⟩,⟨false,57725⟩⟩, ⟨⟨true,6422⟩,⟨true,6294⟩⟩,
        ⟨⟨false,656⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4049092829999⟩,⟨false,4050298312396⟩⟩, [
        ⟨⟨false,4028363604128⟩,⟨false,4029580941386⟩⟩,
        ⟨⟨true,405228292181⟩,⟨true,404896978695⟩⟩,
        ⟨⟨false,41306899641⟩,⟨false,41361968781⟩⟩, ⟨⟨true,4279853139⟩,⟨true,4271958317⟩⟩,
        ⟨⟨false,447297247⟩,⟨false,448354871⟩⟩, ⟨⟨true,47492287⟩,⟨true,47355643⟩⟩,
        ⟨⟨false,5063110⟩,⟨false,5080451⟩⟩, ⟨⟨true,548270⟩,⟨true,546024⟩⟩,
        ⟨⟨false,59286⟩,⟨false,59675⟩⟩, ⟨⟨true,6598⟩,⟨true,6420⟩⟩,
        ⟨⟨false,640⟩,⟨false,795⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4049092829999⟩,⟨false,4050298312396⟩⟩,
        ⟨⟨true,407372147047⟩,⟨true,407040906858⟩⟩,
        ⟨⟨false,41531391406⟩,⟨false,41586573250⟩⟩, ⟨⟨true,4303645975⟩,⟨true,4295726468⟩⟩,
        ⟨⟨false,449838579⟩,⟨false,450900218⟩⟩, ⟨⟨true,47766969⟩,⟨true,47629737⟩⟩,
        ⟨⟨false,5092898⟩,⟨false,5110328⟩⟩, ⟨⟨true,551537⟩,⟨true,549286⟩⟩,
        ⟨⟨false,59647⟩,⟨false,60032⟩⟩, ⟨⟨true,6639⟩,⟨true,6461⟩⟩,
        ⟨⟨false,647⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4729327637063⟩,⟨false,4730678729386⟩⟩, [
        ⟨⟨false,4707006736738⟩,⟨false,4708371385017⟩⟩,
        ⟨⟨true,451604409049⟩,⟨true,451228097644⟩⟩,
        ⟨⟨false,44481988561⟩,⟨false,44542618384⟩⟩, ⟨⟨true,4498815394⟩,⟨true,4490361952⟩⟩,
        ⟨⟨false,462375357⟩,⟨false,463484141⟩⟩, ⟨⟨true,48541407⟩,⟨true,48400287⟩⟩,
        ⟨⟨false,5135722⟩,⟨false,5153468⟩⟩, ⟨⟨true,553387⟩,⟨true,551070⟩⟩,
        ⟨⟨false,59616⟩,⟨false,60056⟩⟩, ⟨⟨true,6647⟩,⟨true,6421⟩⟩,
        ⟨⟨false,624⟩,⟨false,827⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4729327637063⟩,⟨false,4730678729386⟩⟩,
        ⟨⟨true,453857722166⟩,⟨true,453481512297⟩⟩,
        ⟨⟨false,44714039090⟩,⟨false,44774785986⟩⟩, ⟨⟨true,4523132684⟩,⟨true,4514653800⟩⟩,
        ⟨⟨false,464953102⟩,⟨false,466065978⟩⟩, ⟨⟨true,48818636⟩,⟨true,48676925⟩⟩,
        ⟨⟨false,5165685⟩,⟨false,5183522⟩⟩, ⟨⟨true,556667⟩,⟨true,554343⟩⟩,
        ⟨⟨false,59977⟩,⟨false,60414⟩⟩, ⟨⟨true,6688⟩,⟨true,6462⟩⟩,
        ⟨⟨false,631⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5213665310807⟩,⟨false,5215101774878⟩⟩, [
        ⟨⟨false,5190644954608⟩,⟨false,5192095980850⟩⟩,
        ⟨⟨true,477531157559⟩,⟨true,477125313750⟩⟩,
        ⟨⟨false,45877365939⟩,⟨false,45940984773⟩⟩, ⟨⟨true,4574697787⟩,⟨true,4566003478⟩⟩,
        ⟨⟨false,466499801⟩,⟨false,467626218⟩⟩, ⟨⟨true,48768800⟩,⟨true,48626428⟩⟩,
        ⟨⟨false,5148170⟩,⟨false,5166034⟩⟩, ⟨⟨true,554105⟩,⟨true,551737⟩⟩,
        ⟨⟨false,59630⟩,⟨false,60119⟩⟩, ⟨⟨true,6679⟩,⟨true,6405⟩⟩,
        ⟨⟨false,608⟩,⟨false,859⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5213665310807⟩,⟨false,5215101774878⟩⟩,
        ⟨⟨true,479822372676⟩,⟨true,479416645014⟩⟩,
        ⟨⟨false,46111483925⟩,⟨false,46175221298⟩⟩, ⟨⟨true,4599128651⟩,⟨true,4590408688⟩⟩,
        ⟨⟨false,469083794⟩,⟨false,470214323⟩⟩, ⟨⟨true,49046376⟩,⟨true,48903409⟩⟩,
        ⟨⟨false,5178157⟩,⟨false,5196107⟩⟩, ⟨⟨true,557388⟩,⟨true,555010⟩⟩,
        ⟨⟨false,59991⟩,⟨false,60477⟩⟩, ⟨⟨true,6720⟩,⟨true,6446⟩⟩,
        ⟨⟨false,615⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5555668954700⟩,⟨false,5557152792534⟩⟩, [
        ⟨⟨false,5532388131153⟩,⟨false,5533887063807⟩⟩,
        ⟨⟨true,490794739900⟩,⟨true,490369436917⟩⟩,
        ⟨⟨false,46396816396⟩,⟨false,46461924074⟩⟩, ⟨⟨true,4595393805⟩,⟨true,4586610223⟩⟩,
        ⟨⟨false,467326050⟩,⟨false,468457347⟩⟩, ⟨⟨true,48802526⟩,⟨true,48659874⟩⟩,
        ⟨⟨false,5149515⟩,⟨false,5167436⟩⟩, ⟨⟨true,554185⟩,⟨true,551768⟩⟩,
        ⟨⟨false,59614⟩,⟨false,60151⟩⟩, ⟨⟨true,6711⟩,⟨true,6389⟩⟩,
        ⟨⟨false,592⟩,⟨false,891⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5555668954700⟩,⟨false,5557152792534⟩⟩,
        ⟨⟨true,493096282072⟩,⟨true,492671100880⟩⟩,
        ⟨⟨false,46631348688⟩,⟨false,46696575324⟩⟩, ⟨⟨true,4619841495⟩,⟨true,4611032209⟩⟩,
        ⟨⟨false,469910730⟩,⟨false,471046141⟩⟩, ⟨⟨true,49080130⟩,⟨true,48936883⟩⟩,
        ⟨⟨false,5179502⟩,⟨false,5197512⟩⟩, ⟨⟨true,557468⟩,⟨true,555041⟩⟩,
        ⟨⟨false,59975⟩,⟨false,60509⟩⟩, ⟨⟨true,6752⟩,⟨true,6430⟩⟩,
        ⟨⟨false,599⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5795169383398⟩,⟨false,5796677367306⟩⟩, [
        ⟨⟨false,5771817737832⟩,⟨false,5773341047726⟩⟩,
        ⟨⟨true,496528703247⟩,⟨true,496090484179⟩⟩,
        ⟨⟨false,46537885780⟩,⟨false,46603633780⟩⟩, ⟨⟨true,4598995769⟩,⟨true,4590187316⟩⟩,
        ⟨⟨false,467418959⟩,⟨false,468551172⟩⟩, ⟨⟨true,48805041⟩,⟨true,48662318⟩⟩,
        ⟨⟨false,5149557⟩,⟨false,5167527⟩⟩, ⟨⟨true,554217⟩,⟨true,551752⟩⟩,
        ⟨⟨false,59598⟩,⟨false,60183⟩⟩, ⟨⟨true,6743⟩,⟨true,6373⟩⟩,
        ⟨⟨false,576⟩,⟨false,923⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5795169383398⟩,⟨false,5796677367306⟩⟩,
        ⟨⟨true,498832039855⟩,⟨true,498393943842⟩⟩,
        ⟨⟨false,46772464718⟩,⟨false,46838331765⟩⟩, ⟨⟨true,4623444698⟩,⟨true,4614610539⟩⟩,
        ⟨⟨false,470003673⟩,⟨false,471139998⟩⟩, ⟨⟨true,49082645⟩,⟨true,48939331⟩⟩,
        ⟨⟨false,5179544⟩,⟨false,5197603⟩⟩, ⟨⟨true,557500⟩,⟨true,555025⟩⟩,
        ⟨⟨false,59959⟩,⟨false,60541⟩⟩, ⟨⟨true,6784⟩,⟨true,6414⟩⟩,
        ⟨⟨false,583⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5961501048957⟩,⟨false,5963019539291⟩⟩, [
        ⟨⟨false,5938141114031⟩,⟨false,5939674984563⟩⟩,
        ⟨⟨true,498028752406⟩,⟨true,497581870956⟩⟩,
        ⟨⟨false,46554319490⟩,⟨false,46620247817⟩⟩, ⟨⟨true,4599199578⟩,⟨true,4590387811⟩⟩,
        ⟨⟨false,467421534⟩,⟨false,468553840⟩⟩, ⟨⟨true,48805104⟩,⟨true,48662332⟩⟩,
        ⟨⟨false,5149541⟩,⟨false,5167559⟩⟩, ⟨⟨true,554249⟩,⟨true,551736⟩⟩,
        ⟨⟨false,59582⟩,⟨false,60215⟩⟩, ⟨⟨true,6775⟩,⟨true,6357⟩⟩,
        ⟨⟨false,560⟩,⟨false,955⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5961501048957⟩,⟨false,5963019539291⟩⟩,
        ⟨⟨true,500332190099⟩,⟨true,499885431692⟩⟩,
        ⟨⟨false,46788899733⟩,⟨false,46854947119⟩⟩, ⟨⟨true,4623648527⟩,⟨true,4614811051⟩⟩,
        ⟨⟨false,470006248⟩,⟨false,471142667⟩⟩, ⟨⟨true,49082708⟩,⟨true,48939345⟩⟩,
        ⟨⟨false,5179528⟩,⟨false,5197635⟩⟩, ⟨⟨true,557532⟩,⟨true,555009⟩⟩,
        ⟨⟨false,59943⟩,⟨false,60573⟩⟩, ⟨⟨true,6816⟩,⟨true,6398⟩⟩,
        ⟨⟨false,567⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6076059878991⟩,⟨false,6077585563651⟩⟩, [
        ⟨⟨false,6052696798967⟩,⟨false,6054237891539⟩⟩,
        ⟨⟨true,497344093557⟩,⟨true,496891316775⟩⟩,
        ⟨⟨false,46560541949⟩,⟨false,46626550005⟩⟩, ⟨⟨true,4599135741⟩,⟨true,4590322757⟩⟩,
        ⟨⟨false,467422218⟩,⟨false,468554583⟩⟩, ⟨⟨true,48805117⟩,⟨true,48662297⟩⟩,
        ⟨⟨false,5149525⟩,⟨false,5167591⟩⟩, ⟨⟨true,554266⟩,⟨true,551705⟩⟩,
        ⟨⟨false,59566⟩,⟨false,60247⟩⟩, ⟨⟨true,6792⟩,⟨true,6326⟩⟩,
        ⟨⟨false,544⟩,⟨false,987⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6076059878991⟩,⟨false,6077585563651⟩⟩,
        ⟨⟨true,499647498886⟩,⟨true,499194845432⟩⟩,
        ⟨⟨false,46795122546⟩,⟨false,46861249666⟩⟩, ⟨⟨true,4623584687⟩,⟨true,4614745994⟩⟩,
        ⟨⟨false,470006932⟩,⟨false,471143410⟩⟩, ⟨⟨true,49082721⟩,⟨true,48939310⟩⟩,
        ⟨⟨false,5179512⟩,⟨false,5197667⟩⟩, ⟨⟨true,557549⟩,⟨true,554978⟩⟩,
        ⟨⟨false,59927⟩,⟨false,60605⟩⟩, ⟨⟨true,6833⟩,⟨true,6367⟩⟩,
        ⟨⟨false,551⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6154306589906⟩,⟨false,6155840475030⟩⟩, [
        ⟨⟨false,6130925378691⟩,⟨false,6132474749545⟩⟩,
        ⟨⟨true,495698286532⟩,⟨true,495241432645⟩⟩,
        ⟨⟨false,46596640259⟩,⟨false,46662811108⟩⟩, ⟨⟨true,4598313713⟩,⟨true,4589495026⟩⟩,
        ⟨⟨false,467441552⟩,⟨false,468574124⟩⟩, ⟨⟨true,48804673⟩,⟨true,48661801⟩⟩,
        ⟨⟨false,5149515⟩,⟨false,5167629⟩⟩, ⟨⟨true,554282⟩,⟨true,551673⟩⟩,
        ⟨⟨false,59550⟩,⟨false,60279⟩⟩, ⟨⟨true,6808⟩,⟨true,6294⟩⟩,
        ⟨⟨false,528⟩,⟨false,1019⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6154306589906⟩,⟨false,6155840475030⟩⟩,
        ⟨⟨true,498001278839⟩,⟨true,497544549327⟩⟩,
        ⟨⟨false,46831230578⟩,⟨false,46897520487⟩⟩, ⟨⟨true,4622762422⟩,⟨true,4613918027⟩⟩,
        ⟨⟨false,470026271⟩,⟨false,471162956⟩⟩, ⟨⟨true,49082277⟩,⟨true,48938814⟩⟩,
        ⟨⟨false,5179502⟩,⟨false,5197705⟩⟩, ⟨⟨true,557565⟩,⟨true,554946⟩⟩,
        ⟨⟨false,59911⟩,⟨false,60637⟩⟩, ⟨⟨true,6849⟩,⟨true,6335⟩⟩,
        ⟨⟨false,535⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6207309123822⟩,⟨false,6208850806421⟩⟩, [
        ⟨⟨false,6183892663540⟩,⟨false,6185449922450⟩⟩,
        ⟨⟨true,493782664736⟩,⟨true,493322953718⟩⟩,
        ⟨⟨false,46666925303⟩,⟨false,46733291740⟩⟩, ⟨⟨true,4595698592⟩,⟨true,4586869228⟩⟩,
        ⟨⟨false,467540140⟩,⟨false,468673298⟩⟩, ⟨⟨true,48800931⟩,⟨true,48657987⟩⟩,
        ⟨⟨false,5149636⟩,⟨false,5167799⟩⟩, ⟨⟨true,554298⟩,⟨true,551641⟩⟩,
        ⟨⟨false,59534⟩,⟨false,60311⟩⟩, ⟨⟨true,6824⟩,⟨true,6262⟩⟩,
        ⟨⟨false,512⟩,⟨false,1051⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6207309123822⟩,⟨false,6208850806421⟩⟩,
        ⟨⟨true,496084345513⟩,⟨true,495624760527⟩⟩,
        ⟨⟨false,46901565086⟩,⟨false,46968050574⟩⟩, ⟨⟨true,4620145411⟩,⟨true,4611290337⟩⟩,
        ⟨⟨false,470124931⟩,⟨false,471262202⟩⟩, ⟨⟨true,49078532⟩,⟨true,48934996⟩⟩,
        ⟨⟨false,5179623⟩,⟨false,5197875⟩⟩, ⟨⟨true,557581⟩,⟨true,554914⟩⟩,
        ⟨⟨false,59895⟩,⟨false,60669⟩⟩, ⟨⟨true,6865⟩,⟨true,6303⟩⟩,
        ⟨⟨false,519⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6242914878333⟩,⟨false,6244463316695⟩⟩, [
        ⟨⟨false,6219451059421⟩,⟨false,6221015157776⟩⟩,
        ⟨⟨true,491956418748⟩,⟨true,491494682637⟩⟩,
        ⟨⟨false,46761396976⟩,⟨false,46827957808⟩⟩, ⟨⟨true,4590776402⟩,⟨true,4581932513⟩⟩,
        ⟨⟨false,467798383⟩,⟨false,468932577⟩⟩, ⟨⟨true,48787311⟩,⟨true,48644254⟩⟩,
        ⟨⟨false,5150337⟩,⟨false,5168552⟩⟩, ⟨⟨true,554283⟩,⟨true,551578⟩⟩,
        ⟨⟨false,59518⟩,⟨false,60343⟩⟩, ⟨⟨true,6840⟩,⟨true,6230⟩⟩,
        ⟨⟨false,496⟩,⟨false,1083⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6242914878333⟩,⟨false,6244463316695⟩⟩,
        ⟨⟨true,494255632128⟩,⟨true,493794023970⟩⟩,
        ⟨⟨false,46996166227⟩,⟨false,47062846113⟩⟩, ⟨⟨true,4615216381⟩,⟨true,4606346775⟩⟩,
        ⟨⟨false,470383538⟩,⟨false,471521842⟩⟩, ⟨⟨true,49064892⟩,⟨true,48921243⟩⟩,
        ⟨⟨false,5180324⟩,⟨false,5198631⟩⟩, ⟨⟨true,557566⟩,⟨true,554851⟩⟩,
        ⟨⟨false,59879⟩,⟨false,60701⟩⟩, ⟨⟨true,6881⟩,⟨true,6271⟩⟩,
        ⟨⟨false,503⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6266636084722⟩,⟨false,6268190042320⟩⟩, [
        ⟨⟨false,6243119384419⟩,⟨false,6244689070493⟩⟩,
        ⟨⟨true,490379717046⟩,⟨true,489916533275⟩⟩,
        ⟨⟨false,46866883552⟩,⟨false,46933620143⟩⟩, ⟨⟨true,4583688372⟩,⟨true,4574827608⟩⟩,
        ⟨⟨false,468276681⟩,⟨false,469412381⟩⟩, ⟨⟨true,48754922⟩,⟨true,48611696⟩⟩,
        ⟨⟨false,5152516⟩,⟨false,5170792⟩⟩, ⟨⟨true,554156⟩,⟨true,551403⟩⟩,
        ⟨⟨false,59504⟩,⟨false,60377⟩⟩, ⟨⟨true,6856⟩,⟨true,6198⟩⟩,
        ⟨⟨false,480⟩,⟨false,1115⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6266636084722⟩,⟨false,6268190042320⟩⟩,
        ⟨⟨true,492675377226⟩,⟨true,492212323222⟩⟩,
        ⟨⟨false,47101892586⟩,⟨false,47168748269⟩⟩, ⟨⟨true,4608112100⟩,⟨true,4599225605⟩⟩,
        ⟨⟨false,470862944⟩,⟨false,472002754⟩⟩, ⟨⟨true,49032426⟩,⟨true,48888607⟩⟩,
        ⟨⟨false,5182511⟩,⟨false,5200876⟩⟩, ⟨⟨true,557439⟩,⟨true,554675⟩⟩,
        ⟨⟨false,59865⟩,⟨false,60735⟩⟩, ⟨⟨true,6897⟩,⟨true,6239⟩⟩,
        ⟨⟨false,487⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6282308876668⟩,⟨false,6283867158619⟩⟩, [
        ⟨⟨false,6258739438960⟩,⟨false,6260313500893⟩⟩,
        ⟨⟨true,489099849370⟩,⟨true,488635615589⟩⟩,
        ⟨⟨false,46972052170⟩,⟨false,47038939141⟩⟩, ⟨⟨true,4575021489⟩,⟨true,4566143169⟩⟩,
        ⟨⟨false,468992963⟩,⟨false,470130550⟩⟩, ⟨⟨true,48695576⟩,⟨true,48552115⟩⟩,
        ⟨⟨false,5157427⟩,⟨false,5175769⟩⟩, ⟨⟨true,553768⟩,⟨true,550966⟩⟩,
        ⟨⟨false,59515⟩,⟨false,60436⟩⟩, ⟨⟨true,6872⟩,⟨true,6166⟩⟩,
        ⟨⟨false,464⟩,⟨false,1147⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6282308876668⟩,⟨false,6283867158619⟩⟩,
        ⟨⟨true,491391163438⟩,⟨true,490927061107⟩⟩,
        ⟨⟨false,47207420393⟩,⟨false,47274426543⟩⟩, ⟨⟨true,4599415445⟩,⟨true,4590511371⟩⟩,
        ⟨⟨false,471581702⟩,⟨false,472723401⟩⟩, ⟨⟨true,48972872⟩,⟨true,48828820⟩⟩,
        ⟨⟨false,5187440⟩,⟨false,5205870⟩⟩, ⟨⟨true,557050⟩,⟨true,554235⟩⟩,
        ⟨⟨false,59876⟩,⟨false,60794⟩⟩, ⟨⟨true,6913⟩,⟨true,6207⟩⟩,
        ⟨⟨false,471⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6292578369154⟩,⟨false,6294139931887⟩⟩, [
        ⟨⟨false,6268960264758⟩,⟨false,6270537643634⟩⟩,
        ⟨⟨true,488105151233⟩,⟨true,487640142143⟩⟩,
        ⟨⟨false,47069054668⟩,⟨false,47136065706⟩⟩, ⟨⟨true,4565542358⟩,⟨true,4556647069⟩⟩,
        ⟨⟨false,469921178⟩,⟨false,471060900⟩⟩, ⟨⟨true,48604517⟩,⟨true,48460759⟩⟩,
        ⟨⟨false,5166359⟩,⟨false,5184777⟩⟩, ⟨⟨true,552911⟩,⟨true,550057⟩⟩,
        ⟨⟨false,59578⟩,⟨false,60547⟩⟩, ⟨⟨true,6888⟩,⟨true,6134⟩⟩,
        ⟨⟨false,448⟩,⟨false,1179⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6292578369154⟩,⟨false,6294139931887⟩⟩,
        ⟨⟨true,490391709461⟩,⟨true,489926833046⟩⟩,
        ⟨⟨false,47304888592⟩,⟨false,47372018932⟩⟩, ⟨⟨true,4589890613⟩,⟨true,4580969539⟩⟩,
        ⟨⟨false,472514414⟩,⟨false,473658251⟩⟩, ⟨⟨true,48881371⟩,⟨true,48737020⟩⟩,
        ⟨⟨false,5196413⟩,⟨false,5214921⟩⟩, ⟨⟨true,556188⟩,⟨true,553319⟩⟩,
        ⟨⟨false,59939⟩,⟨false,60905⟩⟩, ⟨⟨true,6929⟩,⟨true,6175⟩⟩,
        ⟨⟨false,455⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6299251730015⟩,⟨false,6300815717408⟩⟩, [
        ⟨⟨false,6275591228062⟩,⟨false,6277171055323⟩⟩,
        ⟨⟨true,487357403812⟩,⟨true,486891824761⟩⟩,
        ⟨⟨false,47153504866⟩,⟨false,47220615492⟩⟩, ⟨⟨true,4555989940⟩,⟨true,4547079107⟩⟩,
        ⟨⟨false,471003343⟩,⟨false,472145339⟩⟩, ⟨⟨true,48481750⟩,⟨true,48337643⟩⟩,
        ⟨⟨false,5180289⟩,⟨false,5198797⟩⟩, ⟨⟨true,551347⟩,⟨true,548438⟩⟩,
        ⟨⟨false,59734⟩,⟨false,60752⟩⟩, ⟨⟨true,6891⟩,⟨true,6089⟩⟩,
        ⟨⟨false,432⟩,⟨false,1211⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6299251730015⟩,⟨false,6300815717408⟩⟩,
        ⟨⟨true,489639166201⟩,⟨true,489173720512⟩⟩,
        ⟨⟨false,47389882101⟩,⟨false,47457112211⟩⟩, ⟨⟨true,4580276550⟩,⟨true,4571339883⟩⟩,
        ⟨⟨false,473603587⟩,⟨false,474749702⟩⟩, ⟨⟨true,48757804⟩,⟨true,48613102⟩⟩,
        ⟨⟨false,5210435⟩,⟨false,5229030⟩⟩, ⟨⟨true,554614⟩,⟨true,551693⟩⟩,
        ⟨⟨false,60097⟩,⟨false,61114⟩⟩, ⟨⟨true,6932⟩,⟨true,6130⟩⟩,
        ⟨⟨false,439⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5477626005411⟩,⟨false,5484231116146⟩⟩, [
        ⟨⟨false,5443589755975⟩,⟨false,5450200205847⟩⟩,
        ⟨⟨true,608135101791⟩,⟨true,606931581124⟩⟩,
        ⟨⟨false,67760733128⟩,⟨false,67947897900⟩⟩, ⟨⟨true,7602116487⟩,⟨true,7575209104⟩⟩,
        ⟨⟨false,847974191⟩,⟨false,851665224⟩⟩, ⟨⟨true,95537048⟩,⟨true,95046163⟩⟩,
        ⟨⟨false,10666986⟩,⟨false,10730889⟩⟩, ⟨⟨true,1206856⟩,⟨true,1198646⟩⟩,
        ⟨⟨false,134844⟩,⟨false,135915⟩⟩, ⟨⟨true,15342⟩,⟨true,15171⟩⟩,
        ⟨⟨false,1685⟩,⟨false,1753⟩⟩, ⟨⟨true,224⟩,⟨true,164⟩⟩], [
        ⟨⟨false,5477626005411⟩,⟨false,5484231116146⟩⟩,
        ⟨⟨true,611942565649⟩,⟨true,610736642729⟩⟩,
        ⟨⟨false,68186677797⟩,⟨false,68374451700⟩⟩, ⟨⟨true,7649966293⟩,⟨true,7622951993⟩⟩,
        ⟨⟨false,853332406⟩,⟨false,857039827⟩⟩, ⟨⟨true,96141508⟩,⟨true,95648273⟩⟩,
        ⟨⟨false,10734733⟩,⟨false,10798948⟩⟩, ⟨⟨true,1214532⟩,⟨true,1206278⟩⟩,
        ⟨⟨false,135704⟩,⟨false,136784⟩⟩, ⟨⟨true,15441⟩,⟨true,15268⟩⟩,
        ⟨⟨false,1698⟩,⟨false,1767⟩⟩, ⟨⟨true,224⟩,⟨true,164⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8931172299989⟩,⟨false,8941429148987⟩⟩, [
        ⟨⟨false,8880817488775⟩,⟨false,8891086418994⟩⟩,
        ⟨⟨true,942742432631⟩,⟨true,940903543190⟩⟩,
        ⟨⟨false,100268666705⟩,⟨false,100545367758⟩⟩,
        ⟨⟨true,10783427057⟩,⟨true,10745044777⟩⟩, ⟨⟨false,1157602783⟩,⟨false,1162687119⟩⟩,
        ⟨⟨true,125996804⟩,⟨true,125342465⟩⟩, ⟨⟨false,13636375⟩,⟨false,13719027⟩⟩,
        ⟨⟨true,1500495⟩,⟨true,1490146⟩⟩, ⟨⟨false,163491⟩,⟨false,164830⟩⟩,
        ⟨⟨true,18214⟩,⟨true,17969⟩⟩, ⟨⟨false,1937⟩,⟨false,2060⟩⟩, ⟨⟨true,278⟩,⟨true,165⟩⟩], [
        ⟨⟨false,8931172299989⟩,⟨false,8941429148987⟩⟩,
        ⟨⟨true,948141843043⟩,⟨true,946299833577⟩⟩,
        ⟨⟨false,100850043348⟩,⟨false,101127560086⟩⟩,
        ⟨⟨true,10846519353⟩,⟨true,10807996384⟩⟩, ⟨⟨false,1164451650⟩,⟨false,1169557029⟩⟩,
        ⟨⟨true,126748196⟩,⟨true,126090923⟩⟩, ⟨⟨false,13718510⟩,⟨false,13801549⟩⟩,
        ⟨⟨true,1509599⟩,⟨true,1499195⟩⟩, ⟨⟨false,164495⟩,⟨false,165843⟩⟩,
        ⟨⟨true,18328⟩,⟨true,18080⟩⟩, ⟨⟨false,1952⟩,⟨false,2075⟩⟩, ⟨⟨true,278⟩,⟨true,165⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11089469167423⟩,⟨false,11101687939133⟩⟩, [
        ⟨⟨false,11031706525634⟩,⟨false,11043942637067⟩⟩,
        ⟨⟨true,1121050906015⟩,⟨true,1118882987433⟩⟩,
        ⟨⟨false,115032724945⟩,⟨false,115350783681⟩⟩,
        ⟨⟨true,12015804606⟩,⟨true,11972790673⟩⟩, ⟨⟨false,1259945755⟩,⟨false,1265517548⟩⟩,
        ⟨⟨true,134597476⟩,⟨true,133893748⟩⟩, ⟨⟨false,14352511⟩,⟨false,14440070⟩⟩,
        ⟨⟨true,1561092⟩,⟨true,1550241⟩⟩, ⟨⟨false,168526⟩,⟨false,169955⟩⟩,
        ⟨⟨true,18667⟩,⟨true,18372⟩⟩, ⟨⟨false,1947⟩,⟨false,2122⟩⟩, ⟨⟨true,310⟩,⟨true,149⟩⟩], [
        ⟨⟨false,11089469167423⟩,⟨false,11101687939133⟩⟩,
        ⟨⟨true,1127066499896⟩,⟨true,1124895300722⟩⟩,
        ⟨⟨false,115665452674⟩,⟨false,115984391251⟩⟩,
        ⟨⟨true,12083197268⟩,⟨true,12040032970⟩⟩, ⟨⟨false,1267153964⟩,⟨false,1272747977⟩⟩,
        ⟨⟨true,135379162⟩,⟨true,134672368⟩⟩, ⟨⟨false,14437183⟩,⟨false,14525143⟩⟩,
        ⟨⟨true,1570415⟩,⟨true,1559503⟩⟩, ⟨⟨false,169547⟩,⟨false,170984⟩⟩,
        ⟨⟨true,18784⟩,⟨true,18484⟩⟩, ⟨⟨false,1962⟩,⟨false,2137⟩⟩, ⟨⟨true,310⟩,⟨true,149⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12426465052186⟩,⟨false,12439700894907⟩⟩, [
        ⟨⟨false,12365574623868⟩,⟨false,12378831177564⟩⟩,
        ⟨⟨true,1212249789347⟩,⟨true,1209914232814⟩⟩,
        ⟨⟨false,121268332231⟩,⟨false,121604749962⟩⟩,
        ⟨⟨true,12446240574⟩,⟨true,12401480400⟩⟩, ⟨⟨false,1289521990⟩,⟨false,1295248481⟩⟩,
        ⟨⟨true,136658169⟩,⟨true,135941277⟩⟩, ⟨⟨false,14494716⟩,⟨false,14583391⟩⟩,
        ⟨⟨true,1571109⟩,⟨true,1560132⟩⟩, ⟨⟨false,169194⟩,⟨false,170678⟩⟩,
        ⟨⟨true,18741⟩,⟨true,18397⟩⟩, ⟨⟨false,1931⟩,⟨false,2154⟩⟩, ⟨⟨true,342⟩,⟨true,133⟩⟩], [
        ⟨⟨false,12426465052186⟩,⟨false,12439700894907⟩⟩,
        ⟨⟨true,1218480426911⟩,⟨true,1216141578486⟩⟩,
        ⟨⟨false,121915895606⟩,⟨false,122253211111⟩⟩,
        ⟨⟨true,12514662757⟩,⟨true,12469749770⟩⟩, ⟨⟨false,1296801540⟩,⟨false,1302550505⟩⟩,
        ⟨⟨true,137444848⟩,⟨true,136724869⟩⟩, ⟨⟨false,14579737⟩,⟨false,14668815⟩⟩,
        ⟨⟨true,1580457⟩,⟨true,1569419⟩⟩, ⟨⟨false,170217⟩,⟨false,171709⟩⟩,
        ⟨⟨true,18858⟩,⟨true,18509⟩⟩, ⟨⟨false,1946⟩,⟨false,2169⟩⟩, ⟨⟨true,342⟩,⟨true,133⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13247424965234⟩,⟨false,13261163634315⟩⟩, [
        ⟨⟨false,13185343358430⟩,⟨false,13199104598444⟩⟩,
        ⟨⟨true,1256323568319⟩,⟨true,1253903845883⟩⟩,
        ⟨⟨false,123643203675⟩,⟨false,123987341697⟩⟩,
        ⟨⟨true,12575804460⟩,⟨true,12530447321⟩⟩, ⟨⟨false,1296565149⟩,⟨false,1302334257⟩⟩,
        ⟨⟨true,137047811⟩,⟨true,136327986⟩⟩, ⟨⟨false,14516044⟩,⟨false,14604942⟩⟩,
        ⟨⟨true,1572330⟩,⟨true,1561292⟩⟩, ⟨⟨false,169235⟩,⟨false,170769⟩⟩,
        ⟨⟨true,18773⟩,⟨true,18381⟩⟩, ⟨⟨false,1915⟩,⟨false,2186⟩⟩, ⟨⟨true,374⟩,⟨true,117⟩⟩], [
        ⟨⟨false,13247424965234⟩,⟨false,13261163634315⟩⟩,
        ⟨⟨true,1262618881275⟩,⟨true,1260195878391⟩⟩,
        ⟨⟨false,124294299751⟩,⟨false,124639339950⟩⟩,
        ⟨⟨true,12644421142⟩,⟨true,12598910666⟩⟩, ⟨⟨false,1303855398⟩,⟨false,1309647034⟩⟩,
        ⟨⟨true,137835090⟩,⟨true,137112168⟩⟩, ⟨⟨false,14601095⟩,⟨false,14690400⟩⟩,
        ⟨⟨true,1581680⟩,⟨true,1570580⟩⟩, ⟨⟨false,170258⟩,⟨false,171800⟩⟩,
        ⟨⟨true,18890⟩,⟨true,18493⟩⟩, ⟨⟨false,1930⟩,⟨false,2201⟩⟩, ⟨⟨true,374⟩,⟨true,117⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13747099045310⟩,⟨false,13761069728569⟩⟩, [
        ⟨⟨false,13684632123422⟩,⟨false,13698626256584⟩⟩,
        ⟨⟨true,1275833780046⟩,⟨true,1273372141876⟩⟩,
        ⟨⟨false,124411145695⟩,⟨false,124758283488⟩⟩,
        ⟨⟨true,12606605692⟩,⟨true,12561073145⟩⟩, ⟨⟨false,1297799094⟩,⟨false,1303577630⟩⟩,
        ⟨⟨true,137098499⟩,⟨true,136378161⟩⟩, ⟨⟨false,14518082⟩,⟨false,14607047⟩⟩,
        ⟨⟨true,1572440⟩,⟨true,1561353⟩⟩, ⟨⟨false,169219⟩,⟨false,170801⟩⟩,
        ⟨⟨true,18805⟩,⟨true,18365⟩⟩, ⟨⟨false,1899⟩,⟨false,2218⟩⟩, ⟨⟨true,406⟩,⟨true,101⟩⟩], [
        ⟨⟨false,13747099045310⟩,⟨false,13761069728569⟩⟩,
        ⟨⟨true,1282144452696⟩,⟨true,1279679540740⟩⟩,
        ⟨⟨false,125062860903⟩,⟨false,125410901781⟩⟩,
        ⟨⟨true,12675247642⟩,⟨true,12629561674⟩⟩, ⟨⟨false,1305090377⟩,⟨false,1310891447⟩⟩,
        ⟨⟨true,137885825⟩,⟨true,137162386⟩⟩, ⟨⟨false,14603133⟩,⟨false,14692508⟩⟩,
        ⟨⟨true,1581790⟩,⟨true,1570641⟩⟩, ⟨⟨false,170242⟩,⟨false,171832⟩⟩,
        ⟨⟨true,18922⟩,⟨true,18477⟩⟩, ⟨⟨false,1914⟩,⟨false,2233⟩⟩, ⟨⟨true,406⟩,⟨true,101⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14048555564447⟩,⟨false,14062621583061⟩⟩, [
        ⟨⟨false,13985996979715⟩,⟨false,14000086778960⟩⟩,
        ⟨⟨true,1283159696069⟩,⟨true,1280677098017⟩⟩,
        ⟨⟨false,124593604421⟩,⟨false,124941753116⟩⟩,
        ⟨⟨true,12611324566⟩,⟨true,12565752991⟩⟩, ⟨⟨false,1297921889⟩,⟨false,1303701842⟩⟩,
        ⟨⟨true,137101850⟩,⟨true,136381428⟩⟩, ⟨⟨false,14518147⟩,⟨false,14607161⟩⟩,
        ⟨⟨true,1572472⟩,⟨true,1561337⟩⟩, ⟨⟨false,169203⟩,⟨false,170833⟩⟩,
        ⟨⟨true,18837⟩,⟨true,18349⟩⟩, ⟨⟨false,1883⟩,⟨false,2250⟩⟩, ⟨⟨true,438⟩,⟨true,85⟩⟩], [
        ⟨⟨false,14048555564447⟩,⟨false,14062621583061⟩⟩,
        ⟨⟨true,1289472718005⟩,⟨true,1286986847759⟩⟩,
        ⟨⟨false,125245381316⟩,⟨false,125594433244⟩⟩,
        ⟨⟨true,12679968179⟩,⟨true,12634243169⟩⟩, ⟨⟨false,1305213217⟩,⟨false,1311015704⟩⟩,
        ⟨⟨true,137889177⟩,⟨true,137165655⟩⟩, ⟨⟨false,14603198⟩,⟨false,14692622⟩⟩,
        ⟨⟨true,1581822⟩,⟨true,1570625⟩⟩, ⟨⟨false,170226⟩,⟨false,171864⟩⟩,
        ⟨⟨true,18954⟩,⟨true,18461⟩⟩, ⟨⟨false,1898⟩,⟨false,2265⟩⟩, ⟨⟨true,438⟩,⟨true,85⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14228830573362⟩,⟨false,14242926921430⟩⟩, [
        ⟨⟨false,14166262296764⟩,⟨false,14180382493448⟩⟩,
        ⟨⟨true,1284865630325⟩,⟨true,1282372307173⟩⟩,
        ⟨⟨false,124612804742⟩,⟨false,124961182757⟩⟩,
        ⟨⟨true,12611568122⟩,⟨true,12565992259⟩⟩, ⟨⟨false,1297925024⟩,⟨false,1303705086⟩⟩,
        ⟨⟨true,137101922⟩,⟨true,136381450⟩⟩, ⟨⟨false,14518131⟩,⟨false,14607193⟩⟩,
        ⟨⟨true,1572504⟩,⟨true,1561321⟩⟩, ⟨⟨false,169187⟩,⟨false,170865⟩⟩,
        ⟨⟨true,18869⟩,⟨true,18333⟩⟩, ⟨⟨false,1867⟩,⟨false,2282⟩⟩, ⟨⟨true,470⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14228830573362⟩,⟨false,14242926921430⟩⟩,
        ⟨⟨true,1291178772971⟩,⟨true,1288682177624⟩⟩,
        ⟨⟨false,125264583225⟩,⟨false,125613864485⟩⟩,
        ⟨⟨true,12680211755⟩,⟨true,12634482459⟩⟩, ⟨⟨false,1305216352⟩,⟨false,1311018948⟩⟩,
        ⟨⟨true,137889249⟩,⟨true,137165677⟩⟩, ⟨⟨false,14603182⟩,⟨false,14692654⟩⟩,
        ⟨⟨true,1581854⟩,⟨true,1570609⟩⟩, ⟨⟨false,170210⟩,⟨false,171896⟩⟩,
        ⟨⟨true,18986⟩,⟨true,18445⟩⟩, ⟨⟨false,1882⟩,⟨false,2297⟩⟩, ⟨⟨true,470⟩,⟨true,69⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14335684199645⟩,⟨false,14349797525393⟩⟩, [
        ⟨⟨false,14273113320055⟩,⟨false,14287250521608⟩⟩,
        ⟨⟨true,1284282332528⟩,⟨true,1281782856127⟩⟩,
        ⟨⟨false,124617945694⟩,⟨false,124966399164⟩⟩,
        ⟨⟨true,12611517176⟩,⟨true,12565940210⟩⟩, ⟨⟨false,1297925549⟩,⟨false,1303705670⟩⟩,
        ⟨⟨true,137101936⟩,⟨true,136381415⟩⟩, ⟨⟨false,14518115⟩,⟨false,14607225⟩⟩,
        ⟨⟨true,1572521⟩,⟨true,1561290⟩⟩, ⟨⟨false,169171⟩,⟨false,170897⟩⟩,
        ⟨⟨true,18886⟩,⟨true,18302⟩⟩, ⟨⟨false,1851⟩,⟨false,2314⟩⟩, ⟨⟨true,487⟩,⟨true,38⟩⟩], [
        ⟨⟨false,14335684199645⟩,⟨false,14349797525393⟩⟩,
        ⟨⟨true,1290595449308⟩,⟨true,1288092700946⟩⟩,
        ⟨⟨false,125269724450⟩,⟨false,125619081171⟩⟩,
        ⟨⟨true,12680160804⟩,⟨true,12634430407⟩⟩, ⟨⟨false,1305216877⟩,⟨false,1311019532⟩⟩,
        ⟨⟨true,137889263⟩,⟨true,137165642⟩⟩, ⟨⟨false,14603166⟩,⟨false,14692686⟩⟩,
        ⟨⟨true,1581871⟩,⟨true,1570578⟩⟩, ⟨⟨false,170194⟩,⟨false,171928⟩⟩,
        ⟨⟨true,19003⟩,⟨true,18414⟩⟩, ⟨⟨false,1866⟩,⟨false,2329⟩⟩, ⟨⟨true,487⟩,⟨true,38⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14398458166532⟩,⟨false,14412591411463⟩⟩, [
        ⟨⟨false,14335873491422⟩,⟨false,14350030682848⟩⟩,
        ⟨⟨true,1282998216311⟩,⟨true,1280494681093⟩⟩,
        ⟨⟨false,124645384974⟩,⟨false,124993993568⟩⟩,
        ⟨⟨true,12610907276⟩,⟨true,12565325189⟩⟩, ⟨⟨false,1297939568⟩,⟨false,1303719879⟩⟩,
        ⟨⟨true,137101630⟩,⟨true,136381054⟩⟩, ⟨⟨false,14518102⟩,⟨false,14607260⟩⟩,
        ⟨⟨true,1572537⟩,⟨true,1561258⟩⟩, ⟨⟨false,169155⟩,⟨false,170929⟩⟩,
        ⟨⟨true,18902⟩,⟨true,18270⟩⟩, ⟨⟨false,1835⟩,⟨false,2346⟩⟩, ⟨⟨true,503⟩,⟨true,6⟩⟩], [
        ⟨⟨false,14398458166532⟩,⟨false,14412591411463⟩⟩,
        ⟨⟨true,1289311026408⟩,⟨true,1286804220052⟩⟩,
        ⟨⟨false,125297170788⟩,⟨false,125646682631⟩⟩,
        ⟨⟨true,12679550736⟩,⟨true,12633815219⟩⟩, ⟨⟨false,1305230899⟩,⟨false,1311033744⟩⟩,
        ⟨⟨true,137888957⟩,⟨true,137165281⟩⟩, ⟨⟨false,14603153⟩,⟨false,14692721⟩⟩,
        ⟨⟨true,1581887⟩,⟨true,1570546⟩⟩, ⟨⟨false,170178⟩,⟨false,171960⟩⟩,
        ⟨⟨true,19019⟩,⟨true,18382⟩⟩, ⟨⟨false,1850⟩,⟨false,2361⟩⟩, ⟨⟨true,503⟩,⟨true,6⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14435012754417⟩,⟨false,14449163556721⟩⟩, [
        ⟨⟨false,14372404572721⟩,⟨false,14386579393161⟩⟩,
        ⟨⟨true,1281699751859⟩,⟨true,1279193421979⟩⟩,
        ⟨⟨false,124692220238⟩,⟨false,125041009506⟩⟩,
        ⟨⟨true,12609193361⟩,⟨true,12563601908⟩⟩, ⟨⟨false,1298003143⟩,⟨false,1303783946⟩⟩,
        ⟨⟨true,137099261⟩,⟨true,136378619⟩⟩, ⟨⟨false,14518169⟩,⟨false,14607375⟩⟩,
        ⟨⟨true,1572553⟩,⟨true,1561226⟩⟩, ⟨⟨false,169139⟩,⟨false,170961⟩⟩,
        ⟨⟨true,18918⟩,⟨true,18238⟩⟩, ⟨⟨false,1819⟩,⟨false,2378⟩⟩, ⟨⟨true,519⟩,⟨false,26⟩⟩], [
        ⟨⟨false,14435012754417⟩,⟨false,14449163556721⟩⟩,
        ⟨⟨true,1288011701812⟩,⟨true,1285502101890⟩⟩,
        ⟨⟨false,125344037974⟩,⟨false,125693730490⟩⟩,
        ⟨⟨true,12677835623⟩,⟨true,12632090736⟩⟩, ⟨⟨false,1305294519⟩,⟨false,1311097855⟩⟩,
        ⟨⟨true,137886586⟩,⟨true,137162842⟩⟩, ⟨⟨false,14603220⟩,⟨false,14692836⟩⟩,
        ⟨⟨true,1581903⟩,⟨true,1570514⟩⟩, ⟨⟨false,170162⟩,⟨false,171992⟩⟩,
        ⟨⟨true,19035⟩,⟨true,18350⟩⟩, ⟨⟨false,1834⟩,⟨false,2393⟩⟩, ⟨⟨true,519⟩,⟨false,26⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14456112451394⟩,⟨false,14470276923311⟩⟩, [
        ⟨⟨false,14393476890926⟩,⟨false,14407665436437⟩⟩,
        ⟨⟨true,1280631204630⟩,⟨true,1278122907285⟩⟩,
        ⟨⟨false,124746799759⟩,⟨false,125095761224⟩⟩,
        ⟨⟨true,12606385073⟩,⟨true,12560781217⟩⟩, ⟨⟨false,1298148664⟩,⟨false,1303930325⟩⟩,
        ⟨⟨true,137091687⟩,⟨true,136370946⟩⟩, ⟨⟨false,14518543⟩,⟨false,14607803⟩⟩,
        ⟨⟨true,1572556⟩,⟨true,1561181⟩⟩, ⟨⟨false,169123⟩,⟨false,170993⟩⟩,
        ⟨⟨true,18934⟩,⟨true,18206⟩⟩, ⟨⟨false,1803⟩,⟨false,2410⟩⟩, ⟨⟨true,535⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14456112451394⟩,⟨false,14470276923311⟩⟩,
        ⟨⟨true,1286941745911⟩,⟨true,1284430179476⟩⟩,
        ⟨⟨false,125398690498⟩,⟨false,125748555252⟩⟩,
        ⟨⟨true,12675023522⟩,⟨true,12629266230⟩⟩, ⟨⟨false,1305440239⟩,⟨false,1311244434⟩⟩,
        ⟨⟨true,137879003⟩,⟨true,137155157⟩⟩, ⟨⟨false,14603595⟩,⟨false,14693264⟩⟩,
        ⟨⟨true,1581906⟩,⟨true,1570469⟩⟩, ⟨⟨false,170146⟩,⟨false,172024⟩⟩,
        ⟨⟨true,19051⟩,⟨true,18318⟩⟩, ⟨⟨false,1818⟩,⟨false,2425⟩⟩, ⟨⟨true,535⟩,⟨false,58⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14468184543796⟩,⟨false,14482358914556⟩⟩, [
        ⟨⟨false,14405522587106⟩,⟨false,14419721067690⟩⟩,
        ⟨⟨true,1279836761429⟩,⟨true,1277327049066⟩⟩,
        ⟨⟨false,124799422708⟩,⟨false,125148533434⟩⟩,
        ⟨⟨true,12602884095⟩,⟨true,12557266603⟩⟩, ⟨⟨false,1298382588⟩,⟨false,1304165432⟩⟩,
        ⟨⟨true,137076007⟩,⟨true,136355129⟩⟩, ⟨⟨false,14519577⟩,⟨false,14608892⟩⟩,
        ⟨⟨true,1572509⟩,⟨true,1561086⟩⟩, ⟨⟨false,169107⟩,⟨false,171025⟩⟩,
        ⟨⟨true,18950⟩,⟨true,18174⟩⟩, ⟨⟨false,1787⟩,⟨false,2442⟩⟩, ⟨⟨true,551⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14468184543796⟩,⟨false,14482358914556⟩⟩,
        ⟨⟨true,1286145546535⟩,⟨true,1283632565699⟩⟩,
        ⟨⟨false,125451430795⟩,⟨false,125801444899⟩⟩,
        ⟨⟨true,12671514667⟩,⟨true,12625743728⟩⟩, ⟨⟨false,1305674697⟩,⟨false,1311480070⟩⟩,
        ⟨⟨true,137863292⟩,⟨true,137139304⟩⟩, ⟨⟨false,14604631⟩,⟨false,14694355⟩⟩,
        ⟨⟨true,1581859⟩,⟨true,1570373⟩⟩, ⟨⟨false,170130⟩,⟨false,172056⟩⟩,
        ⟨⟨true,19067⟩,⟨true,18286⟩⟩, ⟨⟨false,1802⟩,⟨false,2457⟩⟩, ⟨⟨true,551⟩,⟨false,90⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14475030922039⟩,⟨false,14489212116342⟩⟩, [
        ⟨⟨false,14412346283964⟩,⟨false,14426551608236⟩⟩,
        ⟨⟨true,1279282163279⟩,⟨true,1276771438158⟩⟩,
        ⟨⟨false,124844628395⟩,⟨false,125193861074⟩⟩,
        ⟨⟨true,12599188659⟩,⟨true,12553557787⟩⟩, ⟨⟨false,1298685552⟩,⟨false,1304469791⟩⟩,
        ⟨⟨true,137051118⟩,⟨true,136330059⟩⟩, ⟨⟨false,14521609⟩,⟨false,14610983⟩⟩,
        ⟨⟨true,1572363⟩,⟨true,1560892⟩⟩, ⟨⟨false,169096⟩,⟨false,171062⟩⟩,
        ⟨⟨true,18966⟩,⟨true,18142⟩⟩, ⟨⟨false,1771⟩,⟨false,2474⟩⟩, ⟨⟨true,567⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14475030922039⟩,⟨false,14489212116342⟩⟩,
        ⟨⟨true,1285589094178⟩,⟨true,1283075100621⟩⟩,
        ⟨⟨false,125496788499⟩,⟨false,125846924698⟩⟩,
        ⟨⟨true,12667806729⟩,⟨true,12622022390⟩⟩, ⟨⟨false,1305978692⟩,⟨false,1311785463⟩⟩,
        ⟨⟨true,137838316⟩,⟨true,137114148⟩⟩, ⟨⟨false,14606669⟩,⟨false,14696453⟩⟩,
        ⟨⟨true,1581713⟩,⟨true,1570178⟩⟩, ⟨⟨false,170119⟩,⟨false,172094⟩⟩,
        ⟨⟨true,19083⟩,⟨true,18254⟩⟩, ⟨⟨false,1786⟩,⟨false,2489⟩⟩, ⟨⟨true,567⟩,⟨false,122⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14478879596969⟩,⟨false,14493065324714⟩⟩, [
        ⟨⟨false,14416176949308⟩,⟨false,14430386816014⟩⟩,
        ⟨⟨true,1278911826839⟩,⟨true,1276400390495⟩⟩,
        ⟨⟨false,124880505639⟩,⟨false,125229834215⟩⟩,
        ⟨⟨true,12595705815⟩,⟨true,12550062777⟩⟩, ⟨⟨false,1299024349⟩,⟨false,1304810073⟩⟩,
        ⟨⟨true,137018112⟩,⟨true,136296840⟩⟩, ⟨⟨false,14524813⟩,⟨false,14614252⟩⟩,
        ⟨⟨true,1572071⟩,⟨true,1560550⟩⟩, ⟨⟨false,169103⟩,⟨false,171117⟩⟩,
        ⟨⟨true,18982⟩,⟨true,18110⟩⟩, ⟨⟨false,1755⟩,⟨false,2506⟩⟩, ⟨⟨true,583⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14478879596969⟩,⟨false,14493065324714⟩⟩,
        ⟨⟨true,1285217009362⟩,⟨true,1282702304121⟩⟩,
        ⟨⟨false,125532835823⟩,⟨false,125883068110⟩⟩,
        ⟨⟨true,12664307307⟩,⟨true,12618510766⟩⟩, ⟨⟨false,1306319112⟩,⟨false,1312127368⟩⟩,
        ⟨⟨true,137805151⟩,⟨true,137080771⟩⟩, ⟨⟨false,14609887⟩,⟨false,14699739⟩⟩,
        ⟨⟨true,1581419⟩,⟨true,1569834⟩⟩, ⟨⟨false,170126⟩,⟨false,172149⟩⟩,
        ⟨⟨true,19099⟩,⟨true,18222⟩⟩, ⟨⟨false,1770⟩,⟨false,2521⟩⟩, ⟨⟨true,583⟩,⟨false,154⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14481024134123⟩,⟨false,14495212786497⟩⟩, [
        ⟨⟨false,14418308000227⟩,⟨false,14432520793763⟩⟩,
        ⟨⟨true,1278672816477⟩,⟨true,1276160891413⟩⟩,
        ⟨⟨false,124907353840⟩,⟨false,125256755704⟩⟩,
        ⟨⟨true,12592685269⟩,⟨true,12547031791⟩⟩, ⟨⟨false,1299364690⟩,⟨false,1305151874⟩⟩,
        ⟨⟨true,136979723⟩,⟨true,136258216⟩⟩, ⟨⟨false,14529130⟩,⟨false,14618642⟩⟩,
        ⟨⟨true,1571603⟩,⟨true,1560032⟩⟩, ⟨⟨false,169134⟩,⟨false,171198⟩⟩,
        ⟨⟨true,18998⟩,⟨true,18078⟩⟩, ⟨⟨false,1739⟩,⟨false,2538⟩⟩, ⟨⟨true,599⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14481024134123⟩,⟨false,14495212786497⟩⟩,
        ⟨⟨true,1284976481701⟩,⟨true,1282461286932⟩⟩,
        ⟨⟨false,125559855001⟩,⟨false,125910160783⟩⟩,
        ⟨⟨true,12661267466⟩,⟨true,12615460447⟩⟩, ⟨⟨false,1306661636⟩,⟨false,1312471357⟩⟩,
        ⟨⟨true,137766517⟩,⟨true,137041899⟩⟩, ⟨⟨false,14614232⟩,⟨false,14704159⟩⟩,
        ⟨⟨true,1580948⟩,⟨true,1569312⟩⟩, ⟨⟨false,170159⟩,⟨false,172230⟩⟩,
        ⟨⟨true,19115⟩,⟨true,18190⟩⟩, ⟨⟨false,1754⟩,⟨false,2553⟩⟩, ⟨⟨true,599⟩,⟨false,186⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,294512043154⟩,⟨true,284694975049⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,294512043154⟩,⟨true,284694975049⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z41B0
