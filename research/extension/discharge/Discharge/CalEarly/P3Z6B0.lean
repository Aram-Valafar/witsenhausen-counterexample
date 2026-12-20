import Discharge.CalEarly.P3Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z6B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z6D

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

private def midA : Iv := ⟨⟨false,22359078509510⟩,⟨false,22361118561164⟩⟩
private def halfA : Iv := ⟨⟨false,4005017761412⟩,⟨false,4005081230359⟩⟩
private def midB : Iv := ⟨⟨false,30568075749669⟩,⟨false,30569127509968⟩⟩
private def halfB : Iv := ⟨⟨false,4202927718448⟩,⟨false,4203979478747⟩⟩
private def midDiff : Iv := ⟨⟨true,8208997240162⟩,⟨true,8208008948804⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132311136783⟩,⟨true,4132258951704⟩⟩,
    ⟨⟨false,131901431881⟩,⟨false,131902363577⟩⟩, ⟨⟨false,1165233335⟩,⟨false,1165324300⟩⟩,
    ⟨⟨true,13632017⟩,⟨true,13631880⟩⟩, ⟨⟨true,1034038⟩,⟨true,1033945⟩⟩,
    ⟨⟨false,11009⟩,⟨false,11014⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132255063664⟩,⟨false,4132315060911⟩⟩,
    ⟨⟨false,133835506550⟩,⟨false,133871548446⟩⟩, ⟨⟨false,1493454449⟩,⟨false,1494129759⟩⟩,
    ⟨⟨true,13144991⟩,⟨true,13131915⟩⟩, ⟨⟨true,1378811⟩,⟨true,1377502⟩⟩,
    ⟨⟨false,6505⟩,⟨false,6529⟩⟩, ⟨⟨false,2185⟩,⟨false,2194⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1756811943779⟩,⟨false,1757386596182⟩⟩, [
        ⟨⟨false,1745808242982⟩,⟨false,1746388073713⟩⟩,
        ⟨⟨true,195638007032⟩,⟨true,195483511765⟩⟩,
        ⟨⟨false,21919031243⟩,⟨false,21946621322⟩⟩, ⟨⟨true,2465353542⟩,⟨true,2461077559⟩⟩,
        ⟨⟨false,276704437⟩,⟨false,277320557⟩⟩, ⟨⟨true,31237030⟩,⟨true,31152076⟩⟩,
        ⟨⟨false,3511796⟩,⟨false,3523189⟩⟩, ⟨⟨true,397913⟩,⟨true,396388⟩⟩,
        ⟨⟨false,44787⟩,⟨false,45011⟩⟩, ⟨⟨true,5119⟩,⟨true,5047⟩⟩,
        ⟨⟨false,548⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1756811943779⟩,⟨false,1757386596182⟩⟩,
        ⟨⟨true,196873527235⟩,⟨true,196719021528⟩⟩,
        ⟨⟨false,22057943479⟩,⟨false,22085602690⟩⟩, ⟨⟨true,2481008355⟩,⟨true,2476716776⟩⟩,
        ⟨⟨false,278467478⟩,⟨false,279086256⟩⟩, ⟨⟨true,31436443⟩,⟨true,31351082⟩⟩,
        ⟨⟨false,3534286⟩,⟨false,3545746⟩⟩, ⟨⟨true,400464⟩,⟨true,398934⟩⟩,
        ⟨⟨false,45075⟩,⟨false,45301⟩⟩, ⟨⟨true,5149⟩,⟨true,5079⟩⟩,
        ⟨⟨false,555⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3042635583126⟩,⟨false,3043582041327⟩⟩, [
        ⟨⟨false,3025522171135⟩,⟨false,3026477600660⟩⟩,
        ⟨⟨true,320463639151⟩,⟨true,320206941868⟩⟩,
        ⟨⟨false,34097122425⟩,⟨false,34141258956⟩⟩, ⟨⟨true,3658867640⟩,⟨true,3652314623⟩⟩,
        ⟨⟨false,393437832⟩,⟨false,394343226⟩⟩, ⟨⟨true,42731404⟩,⟨true,42611378⟩⟩,
        ⟨⟨false,4638655⟩,⟨false,4654199⟩⟩, ⟨⟨true,509405⟩,⟨true,507375⟩⟩,
        ⟨⟨false,55719⟩,⟨false,56037⟩⟩, ⟨⟨true,6232⟩,⟨true,6104⟩⟩,
        ⟨⟨false,630⟩,⟨false,736⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3042635583126⟩,⟨false,3043582041327⟩⟩,
        ⟨⟨true,322296763761⟩,⟨true,322040096206⟩⟩,
        ⟨⟨false,34294600354⟩,⟨false,34338835281⟩⟩, ⟨⟨true,3680277901⟩,⟨true,3673703079⟩⟩,
        ⟨⟨false,395766241⟩,⟨false,396675241⟩⟩, ⟨⟨true,42986639⟩,⟨true,42866076⟩⟩,
        ⟨⟨false,4666641⟩,⟨false,4682264⟩⟩, ⟨⟨true,512502⟩,⟨true,510463⟩⟩,
        ⟨⟨false,56060⟩,⟨false,56383⟩⟩, ⟨⟨true,6266⟩,⟨true,6144⟩⟩,
        ⟨⟨false,637⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3975972656999⟩,⟨false,3977153627815⟩⟩, [
        ⟨⟨false,3955647079395⟩,⟨false,3956839624227⟩⟩,
        ⟨⟨true,397621207989⟩,⟨true,397297210563⟩⟩,
        ⟨⟨false,40502848320⟩,⟨false,40556652524⟩⟩, ⟨⟨true,4193642969⟩,⟨true,4185935303⟩⟩,
        ⟨⟨false,438000823⟩,⟨false,439032663⟩⟩, ⟨⟨true,46475132⟩,⟨true,46341913⟩⟩,
        ⟨⟨false,4951683⟩,⟨false,4968586⟩⟩, ⟨⟨true,535881⟩,⟨true,533688⟩⟩,
        ⟨⟨false,57917⟩,⟨false,58291⟩⟩, ⟨⟨true,6443⟩,⟨true,6266⟩⟩,
        ⟨⟨false,621⟩,⟨false,776⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3975972656999⟩,⟨false,3977153627815⟩⟩,
        ⟨⟨true,399721878596⟩,⟨true,399397952045⟩⟩,
        ⟨⟨false,40722672783⟩,⟨false,40776587013⟩⟩, ⟨⟨true,4216926231⟩,⟨true,4209194491⟩⟩,
        ⟨⟨false,440486209⟩,⟨false,441521963⟩⟩, ⟨⟨true,46743609⟩,⟨true,46609815⟩⟩,
        ⟨⟨false,4980782⟩,⟨false,4997767⟩⟩, ⟨⟨true,539072⟩,⟨true,536873⟩⟩,
        ⟨⟨false,58264⟩,⟨false,58647⟩⟩, ⟨⟨true,6478⟩,⟨true,6306⟩⟩,
        ⟨⟨false,628⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4647860230055⟩,⟨false,4649184591083⟩⟩, [
        ⟨⟨false,4625964256734⟩,⟨false,4627301863364⟩⟩,
        ⟨⟨true,443402783580⟩,⟨true,443034541678⟩⟩,
        ⟨⟨false,43635512089⟩,⟨false,43694780596⟩⟩, ⟨⟨true,4409558253⟩,⟨true,4401301928⟩⟩,
        ⟨⟨false,452861105⟩,⟨false,453943161⟩⟩, ⟨⟨true,47508513⟩,⟨true,47370902⟩⟩,
        ⟨⟨false,5023167⟩,⟨false,5040469⟩⟩, ⟨⟨true,540915⟩,⟨true,538650⟩⟩,
        ⟨⟨false,58240⟩,⟨false,58666⟩⟩, ⟨⟨true,6492⟩,⟨true,6266⟩⟩,
        ⟨⟨false,605⟩,⟨false,808⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4647860230055⟩,⟨false,4649184591083⟩⟩,
        ⟨⟨true,445611389735⟩,⟨true,445243246437⟩⟩,
        ⟨⟨false,43862786061⟩,⟨false,43922168880⟩⟩, ⟨⟨true,4433358101⟩,⟨true,4425076965⟩⟩,
        ⟨⟨false,455382336⟩,⟨false,456468386⟩⟩, ⟨⟨true,47779499⟩,⟨true,47641303⟩⟩,
        ⟨⟨false,5052440⟩,⟨false,5069825⟩⟩, ⟨⟨true,544122⟩,⟨true,541847⟩⟩,
        ⟨⟨false,58588⟩,⟨false,59022⟩⟩, ⟨⟨true,6527⟩,⟨true,6306⟩⟩,
        ⟨⟨false,612⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5127544723776⟩,⟨false,5128953323135⟩⟩, [
        ⟨⟨false,5104956847224⟩,⟨false,5106379683668⟩⟩,
        ⟨⟨true,469064972890⟩,⟨true,468667621157⟩⟩,
        ⟨⟨false,45015833463⟩,⟨false,45078046636⟩⟩, ⟨⟨true,4484576394⟩,⟨true,4476082898⟩⟩,
        ⟨⟨false,456936224⟩,⟨false,458035630⟩⟩, ⟨⟨true,47733048⟩,⟨true,47594207⟩⟩,
        ⟨⟨false,5035455⟩,⟨false,5052872⟩⟩, ⟨⟨true,541625⟩,⟨true,539309⟩⟩,
        ⟨⟨false,58254⟩,⟨false,58728⟩⟩, ⟨⟨true,6524⟩,⟨true,6250⟩⟩,
        ⟨⟨false,589⟩,⟨false,840⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5127544723776⟩,⟨false,5128953323135⟩⟩,
        ⟨⟨true,471311049598⟩,⟨true,470913810858⟩⟩,
        ⟨⟨false,45245150150⟩,⟨false,45307479082⟩⟩, ⟨⟨true,4508488391⟩,⟨true,4499969874⟩⟩,
        ⟨⟨false,459463621⟩,⟨false,460567043⟩⟩, ⟨⟨true,48004375⟩,⟨true,47864949⟩⟩,
        ⟨⟨false,5064747⟩,⟨false,5082244⟩⟩, ⟨⟨true,544833⟩,⟨true,542507⟩⟩,
        ⟨⟨false,58602⟩,⟨false,59084⟩⟩, ⟨⟨true,6559⟩,⟨true,6290⟩⟩,
        ⟨⟨false,596⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5467182297370⟩,⟨false,5468637718004⟩⟩, [
        ⟨⟨false,5444336103019⟩,⟨false,5445806286972⟩⟩,
        ⟨⟨true,482227888238⟩,⟨true,481811306876⟩⟩,
        ⟨⟨false,45531002361⟩,⟨false,45594686089⟩⟩, ⟨⟨true,4505088006⟩,⟨true,4496506377⟩⟩,
        ⟨⟨false,457754594⟩,⟨false,458858816⟩⟩, ⟨⟨true,47766431⟩,⟨true,47627313⟩⟩,
        ⟨⟨false,5036786⟩,⟨false,5054260⟩⟩, ⟨⟨true,541704⟩,⟨true,539340⟩⟩,
        ⟨⟨false,58238⟩,⟨false,58760⟩⟩, ⟨⟨true,6556⟩,⟨true,6234⟩⟩,
        ⟨⟨false,573⟩,⟨false,872⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5467182297370⟩,⟨false,5468637718004⟩⟩,
        ⟨⟨true,484484200078⟩,⟨true,484067737275⟩⟩,
        ⟨⟨false,45760729396⟩,⟨false,45824529301⟩⟩, ⟨⟨true,4529016653⟩,⟨true,4520409963⟩⟩,
        ⟨⟨false,460282669⟩,⟨false,461390910⟩⟩, ⟨⟨true,48037786⟩,⟨true,47898084⟩⟩,
        ⟨⟨false,5066079⟩,⟨false,5083633⟩⟩, ⟨⟨true,544912⟩,⟨true,542538⟩⟩,
        ⟨⟨false,58586⟩,⟨false,59116⟩⟩, ⟨⟨true,6591⟩,⟨true,6274⟩⟩,
        ⟨⟨false,580⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5705675912960⟩,⟨false,5707155218201⟩⟩, [
        ⟨⟨false,5682759308809⟩,⟨false,5684253606319⟩⟩,
        ⟨⟨true,487933027114⟩,⟨true,487503648272⟩⟩,
        ⟨⟨false,45671252793⟩,⟨false,45735570636⟩⟩, ⟨⟨true,4508666223⟩,⟨true,4500059978⟩⟩,
        ⟨⟨false,457846823⟩,⟨false,458951952⟩⟩, ⟨⟨true,47768926⟩,⟨true,47629736⟩⟩,
        ⟨⟨false,5036828⟩,⟨false,5054351⟩⟩, ⟨⟨true,541736⟩,⟨true,539324⟩⟩,
        ⟨⟨false,58222⟩,⟨false,58792⟩⟩, ⟨⟨true,6588⟩,⟨true,6218⟩⟩,
        ⟨⟨false,557⟩,⟨false,904⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5705675912960⟩,⟨false,5707155218201⟩⟩,
        ⟨⟨true,490191121589⟩,⟨true,489761862551⟩⟩,
        ⟨⟨false,45901026128⟩,⟨false,45965460247⟩⟩, ⟨⟨true,4532596104⟩,⟨true,4523964791⟩⟩,
        ⟨⟨false,460374933⟩,⟨false,461484078⟩⟩, ⟨⟨true,48040282⟩,⟨true,47900509⟩⟩,
        ⟨⟨false,5066121⟩,⟨false,5083724⟩⟩, ⟨⟨true,544944⟩,⟨true,542522⟩⟩,
        ⟨⟨false,58570⟩,⟨false,59148⟩⟩, ⟨⟨true,6623⟩,⟨true,6258⟩⟩,
        ⟨⟨false,564⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5871764107056⟩,⟨false,5873253790415⟩⟩, [
        ⟨⟨false,5848839246324⟩,⟨false,5850343975708⟩⟩,
        ⟨⟨true,489428725953⟩,⟨true,488990740593⟩⟩,
        ⟨⟨false,45687622049⟩,⟨false,45752118937⟩⟩, ⟨⟨true,4508869035⟩,⟨true,4500259501⟩⟩,
        ⟨⟨false,457849383⟩,⟨false,458954606⟩⟩, ⟨⟨true,47768989⟩,⟨true,47629749⟩⟩,
        ⟨⟨false,5036812⟩,⟨false,5054383⟩⟩, ⟨⟨true,541768⟩,⟨true,539308⟩⟩,
        ⟨⟨false,58206⟩,⟨false,58824⟩⟩, ⟨⟨true,6620⟩,⟨true,6202⟩⟩,
        ⟨⟨false,541⟩,⟨false,936⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5871764107056⟩,⟨false,5873253790415⟩⟩,
        ⟨⟨true,491686921022⟩,⟨true,491249055453⟩⟩,
        ⟨⟨false,45917396680⟩,⟨false,45982009856⟩⟩, ⟨⟨true,4532798935⟩,⟨true,4524164331⟩⟩,
        ⟨⟨false,460377493⟩,⟨false,461486732⟩⟩, ⟨⟨true,48040345⟩,⟨true,47900522⟩⟩,
        ⟨⟨false,5066105⟩,⟨false,5083756⟩⟩, ⟨⟨true,544976⟩,⟨true,542506⟩⟩,
        ⟨⟨false,58554⟩,⟨false,59180⟩⟩, ⟨⟨true,6655⟩,⟨true,6242⟩⟩,
        ⟨⟨false,548⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5986472093578⟩,⟨false,5987968902531⟩⟩, [
        ⟨⟨false,5963544080771⟩,⟨false,5965055963356⟩⟩,
        ⟨⟨true,488742512780⟩,⟨true,488298653061⟩⟩,
        ⟨⟨false,45693858645⟩,⟨false,45758435111⟩⟩, ⟨⟨true,4508805050⟩,⟨true,4500194303⟩⟩,
        ⟨⟨false,457850070⟩,⟨false,458955351⟩⟩, ⟨⟨true,47769002⟩,⟨true,47629714⟩⟩,
        ⟨⟨false,5036796⟩,⟨false,5054415⟩⟩, ⟨⟨true,541785⟩,⟨true,539277⟩⟩,
        ⟨⟨false,58190⟩,⟨false,58856⟩⟩, ⟨⟨true,6637⟩,⟨true,6171⟩⟩,
        ⟨⟨false,525⟩,⟨false,968⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5986472093578⟩,⟨false,5987968902531⟩⟩,
        ⟨⟨true,491000675418⟩,⟨true,490556935761⟩⟩,
        ⟨⟨false,45923633631⟩,⟨false,45988326390⟩⟩, ⟨⟨true,4532734947⟩,⟨true,4524099127⟩⟩,
        ⟨⟨false,460378180⟩,⟨false,461487477⟩⟩, ⟨⟨true,48040358⟩,⟨true,47900487⟩⟩,
        ⟨⟨false,5066089⟩,⟨false,5083788⟩⟩, ⟨⟨true,544993⟩,⟨true,542475⟩⟩,
        ⟨⟨false,58538⟩,⟨false,59212⟩⟩, ⟨⟨true,6672⟩,⟨true,6211⟩⟩,
        ⟨⟨false,532⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6065039124754⟩,⟨false,6066544111925⟩⟩, [
        ⟨⟨false,6042092910545⟩,⟨false,6043613049086⟩⟩,
        ⟨⟨true,487090107852⟩,⟨true,486642173106⟩⟩,
        ⟨⟨false,45730097484⟩,⟨false,45794836656⟩⟩, ⟨⟨true,4507979942⟩,⟨true,4499363494⟩⟩,
        ⟨⟨false,457869471⟩,⟨false,458974960⟩⟩, ⟨⟨true,47768557⟩,⟨true,47629215⟩⟩,
        ⟨⟨false,5036786⟩,⟨false,5054453⟩⟩, ⟨⟨true,541801⟩,⟨true,539245⟩⟩,
        ⟨⟨false,58174⟩,⟨false,58888⟩⟩, ⟨⟨true,6653⟩,⟨true,6139⟩⟩,
        ⟨⟨false,509⟩,⟨false,1000⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6065039124754⟩,⟨false,6066544111925⟩⟩,
        ⟨⟨true,489347855938⟩,⟨true,488900042288⟩⟩,
        ⟨⟨false,45959882226⟩,⟨false,46024737687⟩⟩, ⟨⟨true,4531909603⟩,⟨true,4523268082⟩⟩,
        ⟨⟨false,460397588⟩,⟨false,461507093⟩⟩, ⟨⟨true,48039913⟩,⟨true,47899988⟩⟩,
        ⟨⟨false,5066079⟩,⟨false,5083826⟩⟩, ⟨⟨true,545009⟩,⟨true,542443⟩⟩,
        ⟨⟨false,58522⟩,⟨false,59244⟩⟩, ⟨⟨true,6688⟩,⟨true,6179⟩⟩,
        ⟨⟨false,516⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6118407987283⟩,⟨false,6119920786372⟩⟩, [
        ⟨⟨false,6095426300032⟩,⟨false,6096954341212⟩⟩,
        ⟨⟨true,485161762680⟩,⟨true,484710963230⟩⟩,
        ⟨⟨false,45800830004⟩,⟨false,45865765138⟩⟩, ⟨⟨true,4505348912⟩,⟨true,4496721765⟩⟩,
        ⟨⟨false,457968628⟩,⟨false,459074707⟩⟩, ⟨⟨true,47764793⟩,⟨true,47625379⟩⟩,
        ⟨⟨false,5036907⟩,⟨false,5054624⟩⟩, ⟨⟨true,541817⟩,⟨true,539213⟩⟩,
        ⟨⟨false,58158⟩,⟨false,58920⟩⟩, ⟨⟨true,6669⟩,⟨true,6107⟩⟩,
        ⟨⟨false,493⟩,⟨false,1032⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6118407987283⟩,⟨false,6119920786372⟩⟩,
        ⟨⟨true,487418191266⟩,⟨true,486967514582⟩⟩,
        ⟨⟨false,46030664497⟩,⟨false,46095715907⟩⟩, ⟨⟨true,4529276675⟩,⟨true,4520624449⟩⟩,
        ⟨⟨false,460496817⟩,⟨false,461606915⟩⟩, ⟨⟨true,48036148⟩,⟨true,47896149⟩⟩,
        ⟨⟨false,5066201⟩,⟨false,5083997⟩⟩, ⟨⟨true,545025⟩,⟨true,542411⟩⟩,
        ⟨⟨false,58506⟩,⟨false,59276⟩⟩, ⟨⟨true,6704⟩,⟨true,6147⟩⟩,
        ⟨⟨false,500⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6154361097618⟩,⟨false,6155880690785⟩⟩, [
        ⟨⟨false,6131331623646⟩,⟨false,6132866542946⟩⟩,
        ⟨⟨true,483318344363⟩,⟨true,482865507904⟩⟩,
        ⟨⟨false,45896156479⟩,⟨false,45961286972⟩⟩, ⟨⟨true,4500383945⟩,⟨true,4491742209⟩⟩,
        ⟨⟨false,458229021⟩,⟨false,459336140⟩⟩, ⟨⟨true,47751064⟩,⟨true,47611537⟩⟩,
        ⟨⟨false,5037615⟩,⟨false,5055382⟩⟩, ⟨⟨true,541802⟩,⟨true,539150⟩⟩,
        ⟨⟨false,58142⟩,⟨false,58952⟩⟩, ⟨⟨true,6685⟩,⟨true,6075⟩⟩,
        ⟨⟨false,477⟩,⟨false,1064⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6154361097618⟩,⟨false,6155880690785⟩⟩,
        ⟨⟨true,485572284140⟩,⟨true,485119572366⟩⟩,
        ⟨⟨false,46126121516⟩,⟨false,46191368293⟩⟩, ⟨⟨true,4524304813⟩,⟨true,4515637990⟩⟩,
        ⟨⟨false,460757576⟩,⟨false,461868715⟩⟩, ⟨⟨true,48022401⟩,⟨true,47882288⟩⟩,
        ⟨⟨false,5066909⟩,⟨false,5084757⟩⟩, ⟨⟨true,545010⟩,⟨true,542348⟩⟩,
        ⟨⟨false,58490⟩,⟨false,59308⟩⟩, ⟨⟨true,6720⟩,⟨true,6115⟩⟩,
        ⟨⟨false,484⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6178381811190⟩,⟨false,6179906974182⟩⟩, [
        ⟨⟨false,6155298831230⟩,⟨false,6156839389324⟩⟩,
        ⟨⟨true,481722370227⟩,⟨true,481268072822⟩⟩,
        ⟨⟨false,46002889742⟩,⟨false,46068197407⟩⟩, ⟨⟨true,4493215022⟩,⟨true,4484556288⟩⟩,
        ⟨⟨false,458712585⟩,⟨false,459821218⟩⟩, ⟨⟨true,47718330⟩,⟨true,47578632⟩⟩,
        ⟨⟨false,5039819⟩,⟨false,5057644⟩⟩, ⟨⟨true,541674⟩,⟨true,538973⟩⟩,
        ⟨⟨false,58128⟩,⟨false,58986⟩⟩, ⟨⟨true,6701⟩,⟨true,6043⟩⟩,
        ⟨⟨false,461⟩,⟨false,1096⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6178381811190⟩,⟨false,6179906974182⟩⟩,
        ⟨⟨true,483972716274⟩,⟨true,483518545386⟩⟩,
        ⟨⟨false,46233097196⟩,⟨false,46298521189⟩⟩, ⟨⟨true,4517119470⟩,⟨true,4508435635⟩⟩,
        ⟨⟨false,461242257⟩,⟨false,462354912⟩⟩, ⟨⟨true,47989590⟩,⟨true,47849308⟩⟩,
        ⟨⟨false,5069119⟩,⟨false,5087025⟩⟩, ⟨⟨true,544882⟩,⟨true,542170⟩⟩,
        ⟨⟨false,58476⟩,⟨false,59342⟩⟩, ⟨⟨true,6736⟩,⟨true,6083⟩⟩,
        ⟨⟨false,468⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6194297896454⟩,⟨false,6195827437847⟩⟩, [
        ⟨⟨false,6171161407158⟩,⟨false,6172706395670⟩⟩,
        ⟨⟨true,480423195661⟩,⟨true,479967836014⟩⟩,
        ⟨⟨false,46109598398⟩,⟨false,46175058126⟩⟩, ⟨⟨true,4484425055⟩,⟨true,4475748580⟩⟩,
        ⟨⟨false,459438722⟩,⟨false,460549262⟩⟩, ⟨⟨true,47658194⟩,⟨true,47518261⟩⟩,
        ⟨⟨false,5044794⟩,⟨false,5062685⟩⟩, ⟨⟨true,541281⟩,⟨true,538532⟩⟩,
        ⟨⟨false,58139⟩,⟨false,59046⟩⟩, ⟨⟨true,6717⟩,⟨true,6011⟩⟩,
        ⟨⟨false,445⟩,⟨false,1128⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6194297896454⟩,⟨false,6195827437847⟩⟩,
        ⟨⟨true,482669133911⟩,⟨true,482213902464⟩⟩,
        ⟨⟨false,46340169979⟩,⟨false,46405746123⟩⟩, ⟨⟨true,4508299337⟩,⟨true,4499597736⟩⟩,
        ⟨⟨false,461970903⟩,⟨false,463085464⟩⟩, ⟨⟨true,47929245⟩,⟨true,47788725⟩⟩,
        ⟨⟨false,5074110⟩,⟨false,5092083⟩⟩, ⟨⟨true,544489⟩,⟨true,541727⟩⟩,
        ⟨⟨false,58487⟩,⟨false,59402⟩⟩, ⟨⟨true,6752⟩,⟨true,6051⟩⟩,
        ⟨⟨false,452⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6204756832898⟩,⟨false,6206289706732⟩⟩, [
        ⟨⟨false,6181570825032⟩,⟨false,6183119182585⟩⟩,
        ⟨⟨true,479410611461⟩,⟨true,478954465185⟩⟩,
        ⟨⟨false,46208299475⟩,⟨false,46273885053⟩⟩, ⟨⟨true,4474784395⟩,⟨true,4466090726⟩⟩,
        ⟨⟨false,460382318⟩,⟨false,461495021⟩⟩, ⟨⟨true,47565669⟩,⟨true,47425435⟩⟩,
        ⟨⟨false,5053865⟩,⟨false,5071834⟩⟩, ⟨⟨true,540410⟩,⟨true,537609⟩⟩,
        ⟨⟨false,58204⟩,⟨false,59159⟩⟩, ⟨⟨true,6733⟩,⟨true,5979⟩⟩,
        ⟨⟨false,429⟩,⟨false,1160⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6204756832898⟩,⟨false,6206289706732⟩⟩,
        ⟨⟨true,481651712864⟩,⟨true,481195696024⟩⟩,
        ⟨⟨false,46439344465⟩,⟨false,46505046598⟩⟩, ⟨⟨true,4498612245⟩,⟨true,4489893413⟩⟩,
        ⟨⟨false,462919063⟩,⟨false,464035791⟩⟩, ⟨⟨true,47836270⟩,⟨true,47695449⟩⟩,
        ⟨⟨false,5083225⟩,⟨false,5101276⟩⟩, ⟨⟨true,543613⟩,⟨true,540800⟩⟩,
        ⟨⟨false,58552⟩,⟨false,59515⟩⟩, ⟨⟨true,6768⟩,⟨true,6019⟩⟩,
        ⟨⟨false,436⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6211572991769⟩,⟨false,6213108336194⟩⟩, [
        ⟨⟨false,6188343721108⟩,⟨false,6189894573328⟩⟩,
        ⟨⟨true,478647229018⟩,⟨true,478190502664⟩⟩,
        ⟨⟨false,46294473647⟩,⟨false,46360160568⟩⟩, ⟨⟨true,4465041699⟩,⟨true,4456332232⟩⟩,
        ⟨⟨false,461485506⟩,⟨false,462600517⟩⟩, ⟨⟨true,47440578⟩,⟨true,47299989⟩⟩,
        ⟨⟨false,5068051⟩,⟨false,5086109⟩⟩, ⟨⟨true,538817⟩,⟨true,535964⟩⟩,
        ⟨⟨false,58365⟩,⟨false,59369⟩⟩, ⟨⟨true,6736⟩,⟨true,5934⟩⟩,
        ⟨⟨false,413⟩,⟨false,1192⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6211572991769⟩,⟨false,6213108336194⟩⟩,
        ⟨⟨true,480883439084⟩,⟨true,480426842861⟩⟩,
        ⟨⟨false,46526072498⟩,⟨false,46591876158⟩⟩, ⟨⟨true,4488806736⟩,⟨true,4480072055⟩⟩,
        ⟨⟨false,464029386⟩,⟨false,465148425⟩⟩, ⟨⟨true,47710366⟩,⟨true,47569188⟩⟩,
        ⟨⟨false,5097506⟩,⟨false,5115644⟩⟩, ⟨⟨true,542010⟩,⟨true,539142⟩⟩,
        ⟨⟨false,58714⟩,⟨false,59725⟩⟩, ⟨⟨true,6771⟩,⟨true,5974⟩⟩,
        ⟨⟨false,420⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5767194418829⟩,⟨false,5774166420280⟩⟩, [
        ⟨⟨false,5729978282684⟩,⟨false,5736958120517⟩⟩,
        ⟨⟨true,652385894122⟩,⟨true,651073146939⟩⟩,
        ⟨⟨false,74078102226⟩,⟨false,74287370437⟩⟩, ⟨⟨true,8470462513⟩,⟨true,8439705578⟩⟩,
        ⟨⟨false,962798518⟩,⟨false,967106522⟩⟩, ⟨⟨true,110562827⟩,⟨true,109978207⟩⟩,
        ⟨⟨false,12578598⟩,⟨false,12656215⟩⟩, ⟨⟨true,1450617⟩,⟨true,1440457⟩⟩,
        ⟨⟨false,165148⟩,⟨false,166488⟩⟩, ⟨⟨true,19146⟩,⟨true,18941⟩⟩,
        ⟨⟨false,2153⟩,⟨false,2227⟩⟩, ⟨⟨true,280⟩,⟨true,223⟩⟩], [
        ⟨⟨false,5767194418829⟩,⟨false,5774166420280⟩⟩,
        ⟨⟨true,656628530989⟩,⟨true,655313209795⟩⟩,
        ⟨⟨false,74561811037⟩,⟨false,74771773464⟩⟩, ⟨⟨true,8525841540⟩,⟨true,8494958963⟩⟩,
        ⟨⟨false,969118107⟩,⟨false,973445846⟩⟩, ⟨⟨true,111289417⟩,⟨true,110701917⟩⟩,
        ⟨⟨false,12661579⟩,⟨false,12739595⟩⟩, ⟨⟨true,1460199⟩,⟨true,1449980⟩⟩,
        ⟨⟨false,166241⟩,⟨false,167589⟩⟩, ⟨⟨true,19272⟩,⟨true,19067⟩⟩,
        ⟨⟨false,2167⟩,⟨false,2239⟩⟩, ⟨⟨true,281⟩,⟨true,224⟩⟩, ⟨⟨false,2⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9382289589222⟩,⟨false,9393095091794⟩⟩, [
        ⟨⟨false,9327330172264⟩,⟨false,9338151968688⟩⟩,
        ⟨⟨true,1009314211961⟩,⟨true,1007310104990⟩⟩,
        ⟨⟨false,109418520151⟩,⟨false,109727699811⟩⟩,
        ⟨⟨true,11995689781⟩,⟨true,11951841955⟩⟩, ⟨⟨false,1312443177⟩,⟨false,1318374096⟩⟩,
        ⟨⟨true,145624958⟩,⟨true,144846097⟩⟩, ⟨⟨false,16061588⟩,⟨false,16161924⟩⟩,
        ⟨⟨true,1801735⟩,⟨true,1788937⟩⟩, ⟨⟨false,200057⟩,⟨false,201724⟩⟩,
        ⟨⟨true,22709⟩,⟨true,22423⟩⟩, ⟨⟨false,2478⟩,⟨false,2610⟩⟩, ⟨⟨true,343⟩,⟨true,232⟩⟩], [
        ⟨⟨false,9382289589222⟩,⟨false,9393095091794⟩⟩,
        ⟨⟨true,1015320937132⟩,⟨true,1013313511905⟩⟩,
        ⟨⟨false,110077777042⟩,⟨false,110387885160⟩⟩,
        ⟨⟨true,12068614847⟩,⟨true,12024601803⟩⟩, ⟨⟨false,1320511530⟩,⟨false,1326467778⟩⟩,
        ⟨⟨true,146527246⟩,⟨true,145744784⟩⟩, ⟨⟨false,16162103⟩,⟨false,16262932⟩⟩,
        ⟨⟨true,1813087⟩,⟨true,1800216⟩⟩, ⟨⟨false,201325⟩,⟨false,203006⟩⟩,
        ⟨⟨true,22853⟩,⟨true,22567⟩⟩, ⟨⟨false,2495⟩,⟨false,2623⟩⟩, ⟨⟨true,344⟩,⟨true,233⟩⟩,
        ⟨⟨true,14⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11627777404587⟩,⟨false,11640630791642⟩⟩, [
        ⟨⟨false,11564810843152⟩,⟨false,11577686821979⟩⟩,
        ⟨⟨true,1198384718485⟩,⟨true,1196023244779⟩⟩,
        ⟨⟨false,125374652883⟩,⟨false,125729907823⟩⟩,
        ⟨⟨true,13353405917⟩,⟨true,13304283450⟩⟩, ⟨⟨false,1427352323⟩,⟨false,1433849924⟩⟩,
        ⟨⟨true,155469701⟩,⟨true,154632268⟩⟩, ⟨⟨false,16896926⟩,⟨false,17003184⟩⟩,
        ⟨⟨true,1873800⟩,⟨true,1860383⟩⟩, ⟨⟨false,206164⟩,⟨false,207930⟩⟩,
        ⟨⟨true,23267⟩,⟨true,22925⟩⟩, ⟨⟨false,2497⟩,⟨false,2681⟩⟩, ⟨⟨true,375⟩,⟨true,216⟩⟩], [
        ⟨⟨false,11627777404587⟩,⟨false,11640630791642⟩⟩,
        ⟨⟨true,1205070286847⟩,⟨true,1202705341987⟩⟩,
        ⟨⟨false,126091574604⟩,⟨false,126447830382⟩⟩,
        ⟨⟨true,13431253335⟩,⟨true,13381954335⟩⟩, ⟨⟨false,1435839886⟩,⟨false,1442364231⟩⟩,
        ⟨⟨true,156408016⟩,⟨true,155566820⟩⟩, ⟨⟨false,17000515⟩,⟨false,17107286⟩⟩,
        ⟨⟨true,1885418⟩,⟨true,1871927⟩⟩, ⟨⟨false,207452⟩,⟨false,209237⟩⟩,
        ⟨⟨true,23412⟩,⟨true,23071⟩⟩, ⟨⟨false,2514⟩,⟨false,2694⟩⟩, ⟨⟨true,376⟩,⟨true,217⟩⟩,
        ⟨⟨true,30⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13009871127728⟩,⟨false,13023779966387⟩⟩, [
        ⟨⟨false,12943544579487⟩,⟨false,12957479951886⟩⟩,
        ⟨⟨true,1294483172548⟩,⟨true,1291939819673⟩⟩,
        ⟨⟨false,132072194248⟩,⟨false,132447876142⟩⟩,
        ⟨⟨true,13824756443⟩,⟨true,13773648625⟩⟩, ⟨⟨false,1460361858⟩,⟨false,1467038938⟩⟩,
        ⟨⟨true,157814720⟩,⟨true,156961716⟩⟩, ⟨⟨false,17061845⟩,⟨false,17169443⟩⟩,
        ⟨⟨true,1885642⟩,⟨true,1872081⟩⟩, ⟨⟨false,206974⟩,⟨false,208800⟩⟩,
        ⟨⟨true,23351⟩,⟨true,22960⟩⟩, ⟨⟨false,2481⟩,⟨false,2713⟩⟩, ⟨⟨true,407⟩,⟨true,200⟩⟩], [
        ⟨⟨false,13009871127728⟩,⟨false,13023779966387⟩⟩,
        ⟨⟨true,1301404212762⟩,⟨true,1298857386813⟩⟩,
        ⟨⟨false,132805676216⟩,⟨false,133182379067⟩⟩,
        ⟨⟨true,13903775374⟩,⟨true,13852488166⟩⟩, ⟨⟨false,1468932166⟩,⟨false,1475636299⟩⟩,
        ⟨⟨true,158758943⟩,⟨true,157902143⟩⟩, ⟨⟨false,17165852⟩,⟨false,17273967⟩⟩,
        ⟨⟨true,1897289⟩,⟨true,1883656⟩⟩, ⟨⟨false,208263⟩,⟨false,210109⟩⟩,
        ⟨⟨true,23496⟩,⟨true,23106⟩⟩, ⟨⟨false,2498⟩,⟨false,2726⟩⟩, ⟨⟨true,408⟩,⟨true,201⟩⟩,
        ⟨⟨true,46⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13852817816477⟩,⟨false,13867245404177⟩⟩, [
        ⟨⟨false,13785219858901⟩,⟨false,13799676123328⟩⟩,
        ⟨⟨true,1340621179270⟩,⟨true,1337986514535⟩⟩,
        ⟨⟨false,134606620209⟩,⟨false,134990884525⟩⟩,
        ⟨⟨true,13965749330⟩,⟨true,13913963862⟩⟩, ⟨⟨false,1468174111⟩,⟨false,1474900543⟩⟩,
        ⟨⟨true,158255474⟩,⟨true,157399008⟩⟩, ⟨⟨false,17086433⟩,⟨false,17194292⟩⟩,
        ⟨⟨true,1887072⟩,⟨true,1873448⟩⟩, ⟨⟨false,207027⟩,⟨false,208905⟩⟩,
        ⟨⟨true,23383⟩,⟨true,22944⟩⟩, ⟨⟨false,2465⟩,⟨false,2745⟩⟩, ⟨⟨true,439⟩,⟨true,184⟩⟩], [
        ⟨⟨false,13852817816477⟩,⟨false,13867245404177⟩⟩,
        ⟨⟨true,1347612592994⟩,⟨true,1344974471721⟩⟩,
        ⟨⟨false,135344021261⟩,⟨false,135729311446⟩⟩,
        ⟨⟨true,14044988248⟩,⟨true,13993022786⟩⟩, ⟨⟨false,1476756767⟩,⟨false,1483510297⟩⟩,
        ⟨⟨true,159200399⟩,⟨true,158340131⟩⟩, ⟨⟨false,17190481⟩,⟨false,17298859⟩⟩,
        ⟨⟨true,1898720⟩,⟨true,1885026⟩⟩, ⟨⟨false,208316⟩,⟨false,210214⟩⟩,
        ⟨⟨true,23528⟩,⟨true,23090⟩⟩, ⟨⟨false,2482⟩,⟨false,2758⟩⟩, ⟨⟨true,440⟩,⟨true,185⟩⟩,
        ⟨⟨true,62⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14362264271631⟩,⟨false,14376929880092⟩⟩, [
        ⟨⟨false,14294257746662⟩,⟨false,14308953034842⟩⟩,
        ⟨⟨true,1360906806837⟩,⟨true,1358226618021⟩⟩,
        ⟨⟨false,135420744704⟩,⟨false,135808341681⟩⟩,
        ⟨⟨true,13999054999⟩,⟨true,13947070752⟩⟩, ⟨⟨false,1469534260⟩,⟨false,1476271574⟩⟩,
        ⟨⟨true,158312470⟩,⟨true,157455404⟩⟩, ⟨⟨false,17088771⟩,⟨false,17196702⟩⟩,
        ⟨⟨true,1887198⟩,⟨true,1873523⟩⟩, ⟨⟨false,207011⟩,⟨false,208937⟩⟩,
        ⟨⟨true,23415⟩,⟨true,22928⟩⟩, ⟨⟨false,2449⟩,⟨false,2777⟩⟩, ⟨⟨true,471⟩,⟨true,168⟩⟩], [
        ⟨⟨false,14362264271631⟩,⟨false,14376929880092⟩⟩,
        ⟨⟨true,1367914826455⟩,⟨true,1365231189665⟩⟩,
        ⟨⟨false,136158828336⟩,⟨false,136547452195⟩⟩,
        ⟨⟨true,14078322328⟩,⟨true,14026157987⟩⟩, ⟨⟨false,1478118099⟩,⟨false,1484882521⟩⟩,
        ⟨⟨true,159257444⟩,⟨true,158396578⟩⟩, ⟨⟨false,17192822⟩,⟨false,17301272⟩⟩,
        ⟨⟨true,1898846⟩,⟨true,1885101⟩⟩, ⟨⟨false,208300⟩,⟨false,210246⟩⟩,
        ⟨⟨true,23560⟩,⟨true,23074⟩⟩, ⟨⟨false,2466⟩,⟨false,2790⟩⟩, ⟨⟨true,472⟩,⟨true,169⟩⟩,
        ⟨⟨true,78⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14667357662836⟩,⟨false,14682120628421⟩⟩, [
        ⟨⟨false,14599254570467⟩,⟨false,14614047591198⟩⟩,
        ⟨⟨true,1368471662942⟩,⟨true,1365768666882⟩⟩,
        ⟨⟨false,135612909361⟩,⟨false,136001628299⟩⟩,
        ⟨⟨true,14004126555⟩,⟨true,13952098189⟩⟩, ⟨⟨false,1469668812⟩,⟨false,1476407747⟩⟩,
        ⟨⟨true,158316216⟩,⟨true,157459059⟩⟩, ⟨⟨false,17088848⟩,⟨false,17196831⟩⟩,
        ⟨⟨true,1887230⟩,⟨true,1873507⟩⟩, ⟨⟨false,206995⟩,⟨false,208969⟩⟩,
        ⟨⟨true,23447⟩,⟨true,22912⟩⟩, ⟨⟨false,2433⟩,⟨false,2809⟩⟩, ⟨⟨true,503⟩,⟨true,152⟩⟩], [
        ⟨⟨false,14667357662836⟩,⟨false,14682120628421⟩⟩,
        ⟨⟨true,1375482206734⟩,⟨true,1372775764744⟩⟩,
        ⟨⟨false,136351060610⟩,⟨false,136740806581⟩⟩,
        ⟨⟨true,14083395738⟩,⟨true,14031187271⟩⟩, ⟨⟨false,1478252702⟩,⟨false,1485018746⟩⟩,
        ⟨⟨true,159261191⟩,⟨true,158400236⟩⟩, ⟨⟨false,17192899⟩,⟨false,17301401⟩⟩,
        ⟨⟨true,1898878⟩,⟨true,1885085⟩⟩, ⟨⟨false,208284⟩,⟨false,210278⟩⟩,
        ⟨⟨true,23592⟩,⟨true,23058⟩⟩, ⟨⟨false,2450⟩,⟨false,2822⟩⟩, ⟨⟨true,504⟩,⟨true,153⟩⟩,
        ⟨⟨true,94⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14848409474286⟩,⟨false,14863203413145⟩⟩, [
        ⟨⟨false,14780296221927⟩,⟨false,14795120293558⟩⟩,
        ⟨⟨true,1370223020131⟩,⟨true,1367508336186⟩⟩,
        ⟨⟨false,135633024161⟩,⟨false,136021996535⟩⟩,
        ⟨⟨true,14004387180⟩,⟨true,13952353996⟩⟩, ⟨⟨false,1469672228⟩,⟨false,1476411292⟩⟩,
        ⟨⟨true,158316292⟩,⟨true,157459086⟩⟩, ⟨⟨false,17088832⟩,⟨false,17196863⟩⟩,
        ⟨⟨true,1887262⟩,⟨true,1873491⟩⟩, ⟨⟨false,206979⟩,⟨false,209001⟩⟩,
        ⟨⟨true,23479⟩,⟨true,22896⟩⟩, ⟨⟨false,2417⟩,⟨false,2841⟩⟩, ⟨⟨true,535⟩,⟨true,136⟩⟩], [
        ⟨⟨false,14848409474286⟩,⟨false,14863203413145⟩⟩,
        ⟨⟨true,1377233693015⟩,⟨true,1374515563176⟩⟩,
        ⟨⟨false,136371177140⟩,⟨false,136761176563⟩⟩,
        ⟨⟨true,14083656387⟩,⟨true,14031443102⟩⟩, ⟨⟨false,1478256120⟩,⟨false,1485022291⟩⟩,
        ⟨⟨true,159261267⟩,⟨true,158400263⟩⟩, ⟨⟨false,17192883⟩,⟨false,17301433⟩⟩,
        ⟨⟨true,1898910⟩,⟨true,1885069⟩⟩, ⟨⟨false,208268⟩,⟨false,210310⟩⟩,
        ⟨⟨true,23624⟩,⟨true,23042⟩⟩, ⟨⟨false,2434⟩,⟨false,2854⟩⟩, ⟨⟨true,536⟩,⟨true,137⟩⟩,
        ⟨⟨true,110⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14954867566561⟩,⟨false,14969678717268⟩⟩, [
        ⟨⟨false,14886751635551⟩,⟨false,14901592949386⟩⟩,
        ⟨⟨true,1369633798969⟩,⟨true,1366912453872⟩⟩,
        ⟨⟨false,135638309788⟩,⟨false,136027364554⟩⟩,
        ⟨⟨true,14004333881⟩,⟨true,13952299491⟩⟩, ⟨⟨false,1469672787⟩,⟨false,1476411911⟩⟩,
        ⟨⟨true,158316305⟩,⟨true,157459051⟩⟩, ⟨⟨false,17088816⟩,⟨false,17196895⟩⟩,
        ⟨⟨true,1887279⟩,⟨true,1873460⟩⟩, ⟨⟨false,206963⟩,⟨false,209033⟩⟩,
        ⟨⟨true,23496⟩,⟨true,22865⟩⟩, ⟨⟨false,2401⟩,⟨false,2873⟩⟩, ⟨⟨true,552⟩,⟨true,105⟩⟩], [
        ⟨⟨false,14954867566561⟩,⟨false,14969678717268⟩⟩,
        ⟨⟨true,1376644444772⟩,⟨true,1373919654040⟩⟩,
        ⟨⟨false,136376463059⟩,⟨false,136766544878⟩⟩,
        ⟨⟨true,14083603084⟩,⟨true,14031388592⟩⟩, ⟨⟨false,1478256679⟩,⟨false,1485022910⟩⟩,
        ⟨⟨true,159261280⟩,⟨true,158400228⟩⟩, ⟨⟨false,17192867⟩,⟨false,17301465⟩⟩,
        ⟨⟨true,1898927⟩,⟨true,1885038⟩⟩, ⟨⟨false,208252⟩,⟨false,210342⟩⟩,
        ⟨⟨true,23641⟩,⟨true,23011⟩⟩, ⟨⟨false,2418⟩,⟨false,2886⟩⟩, ⟨⟨true,553⟩,⟨true,106⟩⟩,
        ⟨⟨true,126⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15016890711613⟩,⟨false,15031721742359⟩⟩, [
        ⟨⟨false,14948760653286⟩,⟨false,14963621924513⟩⟩,
        ⟨⟨true,1368342429664⟩,⟨true,1365616763511⟩⟩,
        ⟨⟨false,135666398957⟩,⟨false,136055622495⟩⟩,
        ⟨⟨true,14003698265⟩,⟨true,13951658218⟩⟩, ⟨⟨false,1469687660⟩,⟨false,1476426997⟩⟩,
        ⟨⟨true,158315970⟩,⟨true,157458662⟩⟩, ⟨⟨false,17088803⟩,⟨false,17196930⟩⟩,
        ⟨⟨true,1887295⟩,⟨true,1873428⟩⟩, ⟨⟨false,206947⟩,⟨false,209065⟩⟩,
        ⟨⟨true,23512⟩,⟨true,22833⟩⟩, ⟨⟨false,2385⟩,⟨false,2905⟩⟩, ⟨⟨true,568⟩,⟨true,73⟩⟩], [
        ⟨⟨false,15016890711613⟩,⟨false,15031721742359⟩⟩,
        ⟨⟨true,1375352755751⟩,⟨true,1372623644870⟩⟩,
        ⟨⟨false,136404559721⟩,⟨false,136794810307⟩⟩,
        ⟨⟨true,14082967289⟩,⟨true,14030747138⟩⟩, ⟨⟨false,1478271560⟩,⟨false,1485037999⟩⟩,
        ⟨⟨true,159260945⟩,⟨true,158399839⟩⟩, ⟨⟨false,17192854⟩,⟨false,17301500⟩⟩,
        ⟨⟨true,1898943⟩,⟨true,1885006⟩⟩, ⟨⟨false,208236⟩,⟨false,210374⟩⟩,
        ⟨⟨true,23657⟩,⟨true,22979⟩⟩, ⟨⟨false,2402⟩,⟨false,2918⟩⟩, ⟨⟨true,569⟩,⟨true,74⟩⟩,
        ⟨⟨true,142⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15052697363300⟩,⟨false,15067545725366⟩⟩, [
        ⟨⟨false,14984543416154⟩,⟨false,14999422096333⟩⟩,
        ⟨⟨true,1367047077630⟩,⟨true,1364318490128⟩⟩,
        ⟨⟨false,135713985508⟩,⟨false,136103402377⟩⟩,
        ⟨⟨true,14001924627⟩,⟨true,13949874353⟩⟩, ⟨⟨false,1469754668⟩,⟨false,1476494549⟩⟩,
        ⟨⟨true,158313427⟩,⟨true,157456048⟩⟩, ⟨⟨false,17088879⟩,⟨false,17197054⟩⟩,
        ⟨⟨true,1887311⟩,⟨true,1873396⟩⟩, ⟨⟨false,206931⟩,⟨false,209097⟩⟩,
        ⟨⟨true,23528⟩,⟨true,22801⟩⟩, ⟨⟨false,2369⟩,⟨false,2937⟩⟩, ⟨⟨true,584⟩,⟨true,41⟩⟩], [
        ⟨⟨false,15052697363300⟩,⟨false,15067545725366⟩⟩,
        ⟨⟨true,1374056513416⟩,⟨true,1371324482399⟩⟩,
        ⟨⟨false,136452179918⟩,⟨false,136842623849⟩⟩,
        ⟨⟨true,14081192363⟩,⟨true,14028961982⟩⟩, ⟨⟨false,1478338622⟩,⟨false,1485105602⟩⟩,
        ⟨⟨true,159258401⟩,⟨true,158397224⟩⟩, ⟨⟨false,17192930⟩,⟨false,17301624⟩⟩,
        ⟨⟨true,1898959⟩,⟨true,1884974⟩⟩, ⟨⟨false,208220⟩,⟨false,210406⟩⟩,
        ⟨⟨true,23673⟩,⟨true,22947⟩⟩, ⟨⟨false,2386⟩,⟨false,2950⟩⟩, ⟨⟨true,585⟩,⟨true,42⟩⟩,
        ⟨⟨true,158⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15073181065777⟩,⟨false,15088042786833⟩⟩, [
        ⟨⟨false,15004999530175⟩,⟨false,15019891629020⟩⟩,
        ⟨⟨true,1365990334909⟩,⟨true,1363259726733⟩⟩,
        ⟨⟨false,135768973983⟩,⟨false,136158572110⟩⟩,
        ⟨⟨true,13999042229⟩,⟨true,13946978621⟩⟩, ⟨⟨false,1469906833⟩,⟨false,1476647653⟩⟩,
        ⟨⟨true,158305359⟩,⟨true,157447875⟩⟩, ⟨⟨false,17089289⟩,⟨false,17197514⟩⟩,
        ⟨⟨true,1887312⟩,⟨true,1873349⟩⟩, ⟨⟨false,206915⟩,⟨false,209129⟩⟩,
        ⟨⟨true,23544⟩,⟨true,22769⟩⟩, ⟨⟨false,2353⟩,⟨false,2969⟩⟩, ⟨⟨true,600⟩,⟨true,9⟩⟩], [
        ⟨⟨false,15073181065777⟩,⟨false,15088042786833⟩⟩,
        ⟨⟨true,1372998324607⟩,⟨true,1370264274000⟩⟩,
        ⟨⟨false,136507244746⟩,⟨false,136897869971⟩⟩,
        ⟨⟨true,14078305907⟩,⟨true,14026062183⟩⟩, ⟨⟨false,1478491007⟩,⟨false,1485258922⟩⟩,
        ⟨⟨true,159250321⟩,⟨true,158389038⟩⟩, ⟨⟨false,17193341⟩,⟨false,17302085⟩⟩,
        ⟨⟨true,1898960⟩,⟨true,1884927⟩⟩, ⟨⟨false,208204⟩,⟨false,210438⟩⟩,
        ⟨⟨true,23689⟩,⟨true,22915⟩⟩, ⟨⟨false,2370⟩,⟨false,2982⟩⟩, ⟨⟨true,601⟩,⟨true,10⟩⟩,
        ⟨⟨true,174⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15084792557731⟩,⟨false,15099663858066⟩⟩, [
        ⟨⟨false,15016584662140⟩,⟨false,15031486379145⟩⟩,
        ⟨⟨true,1365211820854⟩,⟨true,1362479781858⟩⟩,
        ⟨⟨false,135821516975⟩,⟨false,136211269736⟩⟩,
        ⟨⟨true,13995480458⟩,⟨true,13943402411⟩⟩, ⟨⟨false,1470149322⟩,⟨false,1476891418⟩⟩,
        ⟨⟨true,158288801⟩,⟨true,157431168⟩⟩, ⟨⟨false,17090404⟩,⟨false,17198683⟩⟩,
        ⟨⟨true,1887257⟩,⟨true,1873246⟩⟩, ⟨⟨false,206899⟩,⟨false,209161⟩⟩,
        ⟨⟨true,23560⟩,⟨true,22737⟩⟩, ⟨⟨false,2337⟩,⟨false,3001⟩⟩, ⟨⟨true,616⟩,⟨false,23⟩⟩], [
        ⟨⟨false,15084792557731⟩,⟨false,15099663858066⟩⟩,
        ⟨⟨true,1372218023616⟩,⟨true,1369482542911⟩⟩,
        ⟨⟨false,136559909395⟩,⟨false,136950689350⟩⟩,
        ⟨⟨true,14074735819⟩,⟨true,14022477636⟩⟩, ⟨⟨false,1478734068⟩,⟨false,1485503258⟩⟩,
        ⟨⟨true,159233723⟩,⟨true,158372291⟩⟩, ⟨⟨false,17194460⟩,⟨false,17303257⟩⟩,
        ⟨⟨true,1898905⟩,⟨true,1884824⟩⟩, ⟨⟨false,208188⟩,⟨false,210470⟩⟩,
        ⟨⟨true,23705⟩,⟨true,22883⟩⟩, ⟨⟨false,2354⟩,⟨false,3014⟩⟩, ⟨⟨true,617⟩,⟨false,22⟩⟩,
        ⟨⟨true,190⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15091314882335⟩,⟨false,15106192720959⟩⟩, [
        ⟨⟨false,15023084548572⟩,⟨false,15037992825580⟩⟩,
        ⟨⟨true,1364673491674⟩,⟨true,1361940444352⟩⟩,
        ⟨⟨false,135866231351⟩,⟨false,136256108544⟩⟩,
        ⟨⟨true,13991755646⟩,⟨true,13939663641⟩⟩, ⟨⟨false,1470460507⟩,⟨false,1477204087⟩⟩,
        ⟨⟨true,158262749⟩,⟨true,157404922⟩⟩, ⟨⟨false,17092572⟩,⟨false,17200912⟩⟩,
        ⟨⟨true,1887096⟩,⟨true,1873037⟩⟩, ⟨⟨false,206890⟩,⟨false,209200⟩⟩,
        ⟨⟨true,23576⟩,⟨true,22705⟩⟩, ⟨⟨false,2321⟩,⟨false,3033⟩⟩, ⟨⟨true,632⟩,⟨false,55⟩⟩], [
        ⟨⟨false,15091314882335⟩,⟨false,15106192720959⟩⟩,
        ⟨⟨true,1371677825213⟩,⟨true,1368941336295⟩⟩,
        ⟨⟨false,136604779935⟩,⟨false,136995684473⟩⟩,
        ⟨⟨true,14070997920⟩,⟨true,14018725753⟩⟩, ⟨⟨false,1479046353⟩,⟨false,1485817029⟩⟩,
        ⟨⟨true,159207578⟩,⟨true,158345953⟩⟩, ⟨⟨false,17196635⟩,⟨false,17305494⟩⟩,
        ⟨⟨true,1898744⟩,⟨true,1884614⟩⟩, ⟨⟨false,208179⟩,⟨false,210509⟩⟩,
        ⟨⟨true,23721⟩,⟨true,22851⟩⟩, ⟨⟨false,2338⟩,⟨false,3046⟩⟩, ⟨⟨true,633⟩,⟨false,54⟩⟩,
        ⟨⟨true,206⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15094945258338⟩,⟨false,15109827397411⟩⟩, [
        ⟨⟨false,15026697281392⟩,⟨false,15041609868771⟩⟩,
        ⟨⟨true,1364317549864⟩,⟨true,1361583804517⟩⟩,
        ⟨⟨false,135901373073⟩,⟨false,136291346771⟩⟩,
        ⟨⟨true,13988279006⟩,⟨true,13936174487⟩⟩, ⟨⟨false,1470805165⟩,⟨false,1477550303⟩⟩,
        ⟨⟨true,158228530⟩,⟨true,157370479⟩⟩, ⟨⟨false,17095956⟩,⟨false,17204364⟩⟩,
        ⟨⟨true,1886780⟩,⟨true,1872671⟩⟩, ⟨⟨false,206899⟩,⟨false,209257⟩⟩,
        ⟨⟨true,23592⟩,⟨true,22673⟩⟩, ⟨⟨false,2305⟩,⟨false,3065⟩⟩, ⟨⟨true,648⟩,⟨false,87⟩⟩], [
        ⟨⟨false,15094945258338⟩,⟨false,15109827397411⟩⟩,
        ⟨⟨true,1371320137866⟩,⟨true,1368582950509⟩⟩,
        ⟨⟨false,136640094710⟩,⟨false,137031095941⟩⟩,
        ⟨⟨true,14067504086⟩,⟨true,14015219374⟩⟩, ⟨⟨false,1479392724⟩,⟨false,1486164963⟩⟩,
        ⟨⟨true,159173188⟩,⟨true,158311334⟩⟩, ⟨⟨false,17200037⟩,⟨false,17308964⟩⟩,
        ⟨⟨true,1898427⟩,⟨true,1884245⟩⟩, ⟨⟨false,208188⟩,⟨false,210566⟩⟩,
        ⟨⟨true,23737⟩,⟨true,22819⟩⟩, ⟨⟨false,2322⟩,⟨false,3078⟩⟩, ⟨⟨true,649⟩,⟨false,86⟩⟩,
        ⟨⟨true,222⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15096947588184⟩,⟨false,15111832473178⟩⟩, [
        ⟨⟨false,15028686532434⟩,⟨false,15043601868543⟩⟩,
        ⟨⟨true,1364090163784⟩,⟨true,1361355945221⟩⟩,
        ⟨⟨false,135927405460⟩,⟨false,136317451886⟩⟩,
        ⟨⟨true,13985294060⟩,⟨true,13933178953⟩⟩, ⟨⟨false,1471147948⟩,⟨false,1477894596⟩⟩,
        ⟨⟨true,158189125⟩,⟨true,157330825⟩⟩, ⟨⟨false,17100474⟩,⟨false,17208958⟩⟩,
        ⟨⟨true,1886280⟩,⟨true,1872119⟩⟩, ⟨⟨false,206936⟩,⟨false,209342⟩⟩,
        ⟨⟨true,23608⟩,⟨true,22641⟩⟩, ⟨⟨false,2289⟩,⟨false,3097⟩⟩, ⟨⟨true,664⟩,⟨false,119⟩⟩], [
        ⟨⟨false,15096947588184⟩,⟨false,15111832473178⟩⟩,
        ⟨⟨true,1371091252100⟩,⟨true,1368353590759⟩⟩,
        ⟨⟨false,136666299328⟩,⟨false,137057373502⟩⟩,
        ⟨⟨true,14064499328⟩,⟨true,14012203988⟩⟩, ⟨⟨false,1479737789⟩,⟨false,1486511544⟩⟩,
        ⟨⟨true,159133519⟩,⟨true,158271418⟩⟩, ⟨⟨false,17204587⟩,⟨false,17313588⟩⟩,
        ⟨⟨true,1897923⟩,⟨true,1883689⟩⟩, ⟨⟨false,208225⟩,⟨false,210652⟩⟩,
        ⟨⟨true,23753⟩,⟨true,22787⟩⟩, ⟨⟨false,2306⟩,⟨false,3110⟩⟩, ⟨⟨true,665⟩,⟨false,118⟩⟩,
        ⟨⟨true,238⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,981706810514⟩,⟨true,971889742409⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,981706810514⟩,⟨true,971889742409⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z6B0
