import Discharge.CalEarly.P3Z10D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z10B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z10D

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

private def midA : Iv := ⟨⟨false,22375349449924⟩,⟨false,22377389246682⟩⟩
private def halfA : Iv := ⟨⟨false,4005519022123⟩,⟨false,4005582457457⟩⟩
private def midB : Iv := ⟨⟨false,30576461850231⟩,⟨false,30577513466277⟩⟩
private def halfB : Iv := ⟨⟨false,4194541762139⟩,⟨false,4195593378185⟩⟩
private def midDiff : Iv := ⟨⟨true,8201112400311⟩,⟨true,8200124219594⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132728589301⟩,⟨true,4132676376104⟩⟩,
    ⟨⟨false,131908678076⟩,⟨false,131909608704⟩⟩, ⟨⟨false,1165957791⟩,⟨false,1166048740⟩⟩,
    ⟨⟨true,13630976⟩,⟨true,13630842⟩⟩, ⟨⟨true,1034720⟩,⟨true,1034627⟩⟩,
    ⟨⟨false,11003⟩,⟨false,11008⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132672804845⟩,⟨false,4132732196636⟩⟩,
    ⟨⟨false,133547201819⟩,⟨false,133583238577⟩⟩, ⟨⟨false,1488058245⟩,⟨false,1488732718⟩⟩,
    ⟨⟨true,13040729⟩,⟨true,13027728⟩⟩, ⟨⟨true,1368413⟩,⟨true,1367111⟩⟩,
    ⟨⟨false,6366⟩,⟨false,6390⟩⟩, ⟨⟨false,2158⟩,⟨false,2167⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1760889775229⟩,⟨false,1761465885312⟩⟩, [
        ⟨⟨false,1749859346621⟩,⟨false,1750440650597⟩⟩,
        ⟨⟨true,196102586202⟩,⟨true,195947666193⟩⟩,
        ⟨⟨false,21972256100⟩,⟨false,21999924545⟩⟩, ⟨⟨true,2471474476⟩,⟨true,2467186051⟩⟩,
        ⟨⟨false,277406095⟩,⟨false,278024044⟩⟩, ⟨⟨true,31317955⟩,⟨true,31232737⟩⟩,
        ⟨⟨false,3521076⟩,⟨false,3532507⟩⟩, ⟨⟨true,398984⟩,⟨true,397457⟩⟩,
        ⟨⟨false,44909⟩,⟨false,45136⟩⟩, ⟨⟨true,5133⟩,⟨true,5060⟩⟩,
        ⟨⟨false,552⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1760889775229⟩,⟨false,1761465885312⟩⟩,
        ⟨⟨true,197341173869⟩,⟨true,197186243448⟩⟩,
        ⟨⟨false,22111520690⟩,⟨false,22139258460⟩⟩, ⟨⟨true,2487169840⟩,⟨true,2482865778⟩⟩,
        ⟨⟨false,279173794⟩,⟨false,279794414⟩⟩, ⟨⟨true,31517902⟩,⟨true,31432285⟩⟩,
        ⟨⟨false,3543626⟩,⟨false,3555122⟩⟩, ⟨⟨true,401547⟩,⟨true,400010⟩⟩,
        ⟨⟨false,45199⟩,⟨false,45426⟩⟩, ⟨⟨true,5166⟩,⟨true,5094⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3049309987664⟩,⟨false,3050258746187⟩⟩, [
        ⟨⟨false,3032156819393⟩,⟨false,3033114574862⟩⟩,
        ⟨⟨true,321187311281⟩,⟨true,320929935942⟩⟩,
        ⟨⟨false,34176307208⟩,⟨false,34220564521⟩⟩, ⟨⟨true,3667600967⟩,⟨true,3661029528⟩⟩,
        ⟨⟨false,394401461⟩,⟨false,395309466⟩⟩, ⟨⟨true,42838791⟩,⟨true,42718398⟩⟩,
        ⟨⟨false,4650592⟩,⟨false,4666184⟩⟩, ⟨⟨true,510745⟩,⟨true,508711⟩⟩,
        ⟨⟨false,55870⟩,⟨false,56188⟩⟩, ⟨⟨true,6248⟩,⟨true,6123⟩⟩,
        ⟨⟨false,635⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3049309987664⟩,⟨false,3050258746187⟩⟩,
        ⟨⟨true,323024811299⟩,⟨true,322767465845⟩⟩,
        ⟨⟨false,34374268968⟩,⟨false,34418624941⟩⟩, ⟨⟨true,3689065024⟩,⟨true,3682471722⟩⟩,
        ⟨⟨false,396735859⟩,⟨false,397647482⟩⟩, ⟨⟨true,43094687⟩,⟨true,42973774⟩⟩,
        ⟨⟨false,4678651⟩,⟨false,4694322⟩⟩, ⟨⟨true,513856⟩,⟨true,511807⟩⟩,
        ⟨⟨false,56213⟩,⟨false,56535⟩⟩, ⟨⟨true,6285⟩,⟨true,6161⟩⟩,
        ⟨⟨false,640⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3984248322781⟩,⟨false,3985432063817⟩⟩, [
        ⟨⟨false,3963877095277⟩,⟨false,3965072442056⟩⟩,
        ⟨⟨true,398481839547⟩,⟨true,398157015609⟩⟩,
        ⟨⟨false,40593781427⟩,⟨false,40647728481⟩⟩, ⟨⟨true,4203389282⟩,⟨true,4195660489⟩⟩,
        ⟨⟨false,439051454⟩,⟨false,440086209⟩⟩, ⟨⟨true,46590056⟩,⟨true,46456436⟩⟩,
        ⟨⟨false,4964269⟩,⟨false,4981222⟩⟩, ⟨⟨true,537279⟩,⟨true,535081⟩⟩,
        ⟨⟨false,58072⟩,⟨false,58449⟩⟩, ⟨⟨true,6460⟩,⟨true,6286⟩⟩,
        ⟨⟨false,626⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3984248322781⟩,⟨false,3985432063817⟩⟩,
        ⟨⟨true,400587392265⟩,⟨true,400262639466⟩⟩,
        ⟨⟨false,40814133364⟩,⟨false,40868190738⟩⟩, ⟨⟨true,4226730112⟩,⟨true,4218977179⟩⟩,
        ⟨⟨false,441543155⟩,⟨false,442581834⟩⟩, ⟨⟨true,46859222⟩,⟨true,46725044⟩⟩,
        ⟨⟨false,4993442⟩,⟨false,5010479⟩⟩, ⟨⟨true,540484⟩,⟨true,538271⟩⟩,
        ⟨⟨false,58420⟩,⟨false,58804⟩⟩, ⟨⟨true,6498⟩,⟨true,6324⟩⟩,
        ⟨⟨false,631⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4657083184372⟩,⟨false,4658410566992⟩⟩, [
        ⟨⟨false,4635139147990⟩,⟨false,4636479811284⟩⟩,
        ⟨⟨true,444330863355⟩,⟨true,443961709602⟩⟩,
        ⟨⟨false,43731256530⟩,⟨false,43790678799⟩⟩, ⟨⟨true,4419649997⟩,⟨true,4411371423⟩⟩,
        ⟨⟨false,453936422⟩,⟨false,455021503⟩⟩, ⟨⟨true,47625219⟩,⟨true,47487199⟩⟩,
        ⟨⟨false,5035879⟩,⟨false,5053231⟩⟩, ⟨⟨true,542326⟩,⟨true,540052⟩⟩,
        ⟨⟨false,58396⟩,⟨false,58824⟩⟩, ⟨⟨true,6509⟩,⟨true,6286⟩⟩,
        ⟨⟨false,610⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4657083184372⟩,⟨false,4658410566992⟩⟩,
        ⟨⟨true,446544524254⟩,⟨true,446175469417⟩⟩,
        ⟨⟨false,43959070357⟩,⟨false,44018607248⟩⟩, ⟨⟨true,4443508306⟩,⟨true,4435204847⟩⟩,
        ⟨⟨false,456464033⟩,⟨false,457553116⟩⟩, ⟨⟨true,47896899⟩,⟨true,47758309⟩⟩,
        ⟨⟨false,5065225⟩,⟨false,5082665⟩⟩, ⟨⟨true,545542⟩,⟨true,543256⟩⟩,
        ⟨⟨false,58746⟩,⟨false,59180⟩⟩, ⟨⟨true,6547⟩,⟨true,6324⟩⟩,
        ⟨⟨false,615⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5137296372220⟩,⟨false,5138708121638⟩⟩, [
        ⟨⟨false,5114659575138⟩,⟨false,5116085598373⟩⟩,
        ⟨⟨true,470023100162⟩,⟨true,469624788659⟩⟩,
        ⟨⟨false,45113287264⟩,⟨false,45175659232⟩⟩, ⟨⟨true,4494766224⟩,⟨true,4486250057⟩⟩,
        ⟨⟨false,458017138⟩,⟨false,459119599⟩⟩, ⟨⟨true,47850076⟩,⟨true,47710825⟩⟩,
        ⟨⟨false,5048184⟩,⟨false,5065650⟩⟩, ⟨⟨true,543037⟩,⟨true,540712⟩⟩,
        ⟨⟨false,58410⟩,⟨false,58886⟩⟩, ⟨⟨true,6541⟩,⟨true,6270⟩⟩,
        ⟨⟨false,594⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5137296372220⟩,⟨false,5138708121638⟩⟩,
        ⟨⟨true,472274280581⟩,⟨true,471876082405⟩⟩,
        ⟨⟨false,45343146617⟩,⟨false,45405634644⟩⟩, ⟨⟨true,4518736842⟩,⟨true,4510195585⟩⟩,
        ⟨⟨false,460550921⟩,⟨false,461657412⟩⟩, ⟨⟨true,48122100⟩,⟨true,47982278⟩⟩,
        ⟨⟨false,5077548⟩,⟨false,5095104⟩⟩, ⟨⟨true,546253⟩,⟨true,543916⟩⟩,
        ⟨⟨false,58760⟩,⟨false,59242⟩⟩, ⟨⟨true,6579⟩,⟨true,6308⟩⟩,
        ⟨⟨false,599⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5477203098248⟩,⟨false,5478661731612⟩⟩, [
        ⟨⟨false,5454307739063⟩,⟨false,5455781173210⟩⟩,
        ⟨⟨true,483197461712⟩,⟨true,482779894513⟩⟩,
        ⟨⟨false,45628942788⟩,⟨false,45692787385⟩⟩, ⟨⟨true,4515298785⟩,⟨true,4506694358⟩⟩,
        ⟨⟨false,458836403⟩,⟨false,459943688⟩⟩, ⟨⟨true,47883499⟩,⟨true,47743968⟩⟩,
        ⟨⟨false,5049516⟩,⟨false,5067040⟩⟩, ⟨⟨true,543116⟩,⟨true,540743⟩⟩,
        ⟨⟨false,58394⟩,⟨false,58918⟩⟩, ⟨⟨true,6573⟩,⟨true,6254⟩⟩,
        ⟨⟨false,578⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5477203098248⟩,⟨false,5478661731612⟩⟩,
        ⟨⟨true,485458887707⟩,⟨true,485041439407⟩⟩,
        ⟨⟨false,45859212936⟩,⟨false,45923174014⟩⟩, ⟨⟨true,4539286079⟩,⟨true,4530656513⟩⟩,
        ⟨⟨false,461370865⟩,⟨false,462482180⟩⟩, ⟨⟨true,48155549⟩,⟨true,48015449⟩⟩,
        ⟨⟨false,5078881⟩,⟨false,5096496⟩⟩, ⟨⟨true,546332⟩,⟨true,543947⟩⟩,
        ⟨⟨false,58744⟩,⟨false,59274⟩⟩, ⟨⟨true,6611⟩,⟨true,6292⟩⟩,
        ⟨⟨false,583⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5715811379247⟩,⟨false,5717293926899⟩⟩, [
        ⟨⟨false,5692845563365⟩,⟨false,5694343141006⟩⟩,
        ⟨⟨true,488905881571⟩,⟨true,488475503401⟩⟩,
        ⟨⟨false,45769286390⟩,⟨false,45833765811⟩⟩, ⟨⟨true,4518879703⟩,⟨true,4510250631⟩⟩,
        ⟨⟨false,458928710⟩,⟨false,460036900⟩⟩, ⟨⟨true,47885996⟩,⟨true,47746395⟩⟩,
        ⟨⟨false,5049558⟩,⟨false,5067131⟩⟩, ⟨⟨true,543148⟩,⟨true,540727⟩⟩,
        ⟨⟨false,58378⟩,⟨false,58950⟩⟩, ⟨⟨true,6605⟩,⟨true,6238⟩⟩,
        ⟨⟨false,562⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5715811379247⟩,⟨false,5717293926899⟩⟩,
        ⟨⟨true,491169091538⟩,⟨true,490738833520⟩⟩,
        ⟨⟨false,45999602877⟩,⟨false,46064198875⟩⟩, ⟨⟨true,4542868228⟩,⟨true,4534214015⟩⟩,
        ⟨⟨false,461463205⟩,⟨false,462575427⟩⟩, ⟨⟨true,48158046⟩,⟨true,48017877⟩⟩,
        ⟨⟨false,5078923⟩,⟨false,5096587⟩⟩, ⟨⟨true,546364⟩,⟨true,543931⟩⟩,
        ⟨⟨false,58728⟩,⟨false,59306⟩⟩, ⟨⟨true,6643⟩,⟨true,6276⟩⟩,
        ⟨⟨false,567⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5881927332443⟩,⟨false,5883420272790⟩⟩, [
        ⟨⟨false,5858953256245⟩,⟨false,5860461280389⟩⟩,
        ⟨⟨true,490402076123⟩,⟨true,489963085074⟩⟩,
        ⟨⟨false,45785662983⟩,⟨false,45850321599⟩⟩, ⟨⟨true,4519082631⟩,⟨true,4510450267⟩⟩,
        ⟨⟨false,458931272⟩,⟨false,460039555⟩⟩, ⟨⟨true,47886059⟩,⟨true,47746409⟩⟩,
        ⟨⟨false,5049542⟩,⟨false,5067163⟩⟩, ⟨⟨true,543180⟩,⟨true,540711⟩⟩,
        ⟨⟨false,58362⟩,⟨false,58982⟩⟩, ⟨⟨true,6637⟩,⟨true,6222⟩⟩,
        ⟨⟨false,546⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5881927332443⟩,⟨false,5883420272790⟩⟩,
        ⟨⟨true,492665386737⟩,⟨true,492226515829⟩⟩,
        ⟨⟨false,46015980769⟩,⟨false,46080755970⟩⟩, ⟨⟨true,4543071172⟩,⟨true,4534413667⟩⟩,
        ⟨⟨false,461465767⟩,⟨false,462578082⟩⟩, ⟨⟨true,48158109⟩,⟨true,48017891⟩⟩,
        ⟨⟨false,5078907⟩,⟨false,5096619⟩⟩, ⟨⟨true,546396⟩,⟨true,543915⟩⟩,
        ⟨⟨false,58712⟩,⟨false,59338⟩⟩, ⟨⟨true,6675⟩,⟨true,6260⟩⟩,
        ⟨⟨false,551⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5996618285410⟩,⟨false,5998118359178⟩⟩, [
        ⟨⟨false,5973641057940⟩,⟨false,5975156243114⟩⟩,
        ⟨⟨true,489716040649⟩,⟨true,489271172844⟩⟩,
        ⟨⟨false,45791897958⟩,⟨false,45856636177⟩⟩, ⟨⟨true,4519018665⟩,⟨true,4510385086⟩⟩,
        ⟨⟨false,458931959⟩,⟨false,460040300⟩⟩, ⟨⟨true,47886072⟩,⟨true,47746374⟩⟩,
        ⟨⟨false,5049526⟩,⟨false,5067195⟩⟩, ⟨⟨true,543197⟩,⟨true,540680⟩⟩,
        ⟨⟨false,58346⟩,⟨false,59014⟩⟩, ⟨⟨true,6654⟩,⟨true,6191⟩⟩,
        ⟨⟨false,530⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,5996618285410⟩,⟨false,5998118359178⟩⟩,
        ⟨⟨true,491979318835⟩,⟨true,491534571451⟩⟩,
        ⟨⟨false,46022216102⟩,⟨false,46087070904⟩⟩, ⟨⟨true,4543007199⟩,⟨true,4534348482⟩⟩,
        ⟨⟨false,461466454⟩,⟨false,462578827⟩⟩, ⟨⟨true,48158122⟩,⟨true,48017856⟩⟩,
        ⟨⟨false,5078891⟩,⟨false,5096651⟩⟩, ⟨⟨true,546413⟩,⟨true,543884⟩⟩,
        ⟨⟨false,58696⟩,⟨false,59370⟩⟩, ⟨⟨true,6692⟩,⟨true,6229⟩⟩,
        ⟨⟨false,535⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6075148696600⟩,⟨false,6076656951124⟩⟩, [
        ⟨⟨false,6052153275764⟩,⟨false,6053676719435⟩⟩,
        ⟨⟨true,488064390295⟩,⟨true,487615447219⟩⟩,
        ⟨⟨false,45828120723⟩,⟨false,45893021650⟩⟩, ⟨⟨true,4518193908⟩,⟨true,4509554630⟩⟩,
        ⟨⟨false,458951355⟩,⟨false,460059903⟩⟩, ⟨⟨true,47885627⟩,⟨true,47745875⟩⟩,
        ⟨⟨false,5049516⟩,⟨false,5067233⟩⟩, ⟨⟨true,543213⟩,⟨true,540648⟩⟩,
        ⟨⟨false,58330⟩,⟨false,59046⟩⟩, ⟨⟨true,6670⟩,⟨true,6159⟩⟩,
        ⟨⟨false,514⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6075148696600⟩,⟨false,6076656951124⟩⟩,
        ⟨⟨true,490327254102⟩,⟨true,489878432486⟩⟩,
        ⟨⟨false,46058448613⟩,⟨false,46123466129⟩⟩, ⟨⟨true,4542182207⟩,⟨true,4533517790⟩⟩,
        ⟨⟨false,461485853⟩,⟨false,462598435⟩⟩, ⟨⟨true,48157677⟩,⟨true,48017357⟩⟩,
        ⟨⟨false,5078881⟩,⟨false,5096689⟩⟩, ⟨⟨true,546429⟩,⟨true,543852⟩⟩,
        ⟨⟨false,58680⟩,⟨false,59402⟩⟩, ⟨⟨true,6708⟩,⟨true,6197⟩⟩,
        ⟨⟨false,519⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6128475628660⟩,⟨false,6129991693449⟩⟩, [
        ⟨⟨false,6105444760425⟩,⟨false,6106976105066⟩⟩,
        ⟨⟨true,486137501615⟩,⟨true,485685694702⟩⟩,
        ⟨⟨false,45898802012⟩,⟨false,45963898857⟩⟩, ⟨⟨true,4515564701⟩,⟨true,4506914725⟩⟩,
        ⟨⟨false,459050447⟩,⟨false,460159585⟩⟩, ⟨⟨true,47881867⟩,⟨true,47742041⟩⟩,
        ⟨⟨false,5049637⟩,⟨false,5067404⟩⟩, ⟨⟨true,543229⟩,⟨true,540616⟩⟩,
        ⟨⟨false,58314⟩,⟨false,59078⟩⟩, ⟨⟨true,6686⟩,⟨true,6127⟩⟩,
        ⟨⟨false,498⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6128475628660⟩,⟨false,6129991693449⟩⟩,
        ⟨⟨true,488399046836⟩,⟨true,487947363053⟩⟩,
        ⟨⟨false,46129179619⟩,⟨false,46194393042⟩⟩, ⟨⟨true,4539551101⟩,⟨true,4530875984⟩⟩,
        ⟨⟨false,461585018⟩,⟨false,462698191⟩⟩, ⟨⟨true,48153912⟩,⟨true,48013521⟩⟩,
        ⟨⟨false,5079002⟩,⟨false,5096860⟩⟩, ⟨⟨true,546445⟩,⟨true,543820⟩⟩,
        ⟨⟨false,58664⟩,⟨false,59434⟩⟩, ⟨⟨true,6724⟩,⟨true,6165⟩⟩,
        ⟨⟨false,503⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6164388931145⟩,⟨false,6165911785629⟩⟩, [
        ⟨⟨false,6141310325252⟩,⟨false,6142848543585⟩⟩,
        ⟨⟨true,484296051290⟩,⟨true,483842208725⟩⟩,
        ⟨⟨false,45994030525⟩,⟨false,46059322618⟩⟩, ⟨⟨true,4510604635⟩,⟨true,4501940077⟩⟩,
        ⟨⟨false,459310594⟩,⟨false,460420770⟩⟩, ⟨⟨true,47868152⟩,⟨true,47728213⟩⟩,
        ⟨⟨false,5050344⟩,⟨false,5068162⟩⟩, ⟨⟨true,543214⟩,⟨true,540553⟩⟩,
        ⟨⟨false,58298⟩,⟨false,59110⟩⟩, ⟨⟨true,6702⟩,⟨true,6095⟩⟩,
        ⟨⟨false,482⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6164388931145⟩,⟨false,6165911785629⟩⟩,
        ⟨⟨true,486555110147⟩,⟨true,486101392645⟩⟩,
        ⟨⟨false,46224538551⟩,⟨false,46289947232⟩⟩, ⟨⟨true,4534584149⟩,⟨true,4525894442⟩⟩,
        ⟨⟨false,461845531⟩,⟨false,462959743⟩⟩, ⟨⟨true,48140177⟩,⟨true,47999673⟩⟩,
        ⟨⟨false,5079710⟩,⟨false,5097618⟩⟩, ⟨⟨true,546430⟩,⟨true,543757⟩⟩,
        ⟨⟨false,58648⟩,⟨false,59466⟩⟩, ⟨⟨true,6740⟩,⟨true,6133⟩⟩,
        ⟨⟨false,487⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6188375277682⟩,⟨false,6189903696193⟩⟩, [
        ⟨⟨false,6165243237464⟩,⟨false,6166787088733⟩⟩,
        ⟨⟨true,482702288434⟩,⟨true,482246986452⟩⟩,
        ⟨⟨false,46100620751⟩,⟨false,46166089859⟩⟩, ⟨⟨true,4503444994⟩,⟨true,4494763453⟩⟩,
        ⟨⟨false,459793554⟩,⟨false,460905243⟩⟩, ⟨⟨true,47835458⟩,⟨true,47695350⟩⟩,
        ⟨⟨false,5052546⟩,⟨false,5070420⟩⟩, ⟨⟨true,543086⟩,⟨true,540376⟩⟩,
        ⟨⟨false,58284⟩,⟨false,59144⟩⟩, ⟨⟨true,6718⟩,⟨true,6063⟩⟩,
        ⟨⟨false,466⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6188375277682⟩,⟨false,6189903696193⟩⟩,
        ⟨⟨true,484957758218⟩,⟨true,484502583116⟩⟩,
        ⟨⟨false,46331370892⟩,⟨false,46396956629⟩⟩, ⟨⟨true,4527408106⟩,⟨true,4518701399⟩⟩,
        ⟨⟨false,462329608⟩,⟨false,463445335⟩⟩, ⟨⟨true,48107404⟩,⟨true,47966731⟩⟩,
        ⟨⟨false,5081916⟩,⟨false,5099884⟩⟩, ⟨⟨true,546302⟩,⟨true,543580⟩⟩,
        ⟨⟨false,58634⟩,⟨false,59500⟩⟩, ⟨⟨true,6756⟩,⟨true,6101⟩⟩,
        ⟨⟨false,471⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6204263411131⟩,⟨false,6205796201842⟩⟩, [
        ⟨⟨false,6181077950248⟩,⟨false,6182626225668⟩⟩,
        ⟨⟨true,481405331798⟩,⟨true,480948968981⟩⟩,
        ⟨⟨false,46207152508⟩,⟨false,46272773486⟩⟩, ⟨⟨true,4494669170⟩,⟨true,4485969902⟩⟩,
        ⟨⟨false,460518559⟩,⟨false,461632149⟩⟩, ⟨⟨true,47775412⟩,⟨true,47635069⟩⟩,
        ⟨⟨false,5057514⟩,⟨false,5075453⟩⟩, ⟨⟨true,542694⟩,⟨true,539935⟩⟩,
        ⟨⟨false,58295⟩,⟨false,59203⟩⟩, ⟨⟨true,6734⟩,⟨true,6031⟩⟩,
        ⟨⟨false,450⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6204263411131⟩,⟨false,6205796201842⟩⟩,
        ⟨⟨true,483656400870⟩,⟨true,483200166612⟩⟩,
        ⟨⟨false,46438266210⟩,⟨false,46504003904⟩⟩, ⟨⟨true,4518602155⟩,⟨true,4509877702⟩⟩,
        ⟨⟨false,463057116⟩,⟨false,464174751⟩⟩, ⟨⟨true,48047149⟩,⟨true,47906241⟩⟩,
        ⟨⟨false,5086900⟩,⟨false,5104935⟩⟩, ⟨⟨true,545909⟩,⟨true,543138⟩⟩,
        ⟨⟨false,58645⟩,⟨false,59560⟩⟩, ⟨⟨true,6772⟩,⟨true,6069⟩⟩,
        ⟨⟨false,455⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6214700554963⟩,⟨false,6216236672170⟩⟩, [
        ⟨⟨false,6191465673478⟩,⟨false,6193017311951⟩⟩,
        ⟨⟨true,480394804844⟩,⟨true,479937656704⟩⟩,
        ⟨⟨false,46305658238⟩,⟨false,46371404861⟩⟩, ⟨⟨true,4485047085⟩,⟨true,4476330647⟩⟩,
        ⟨⟨false,461460390⟩,⟨false,462576136⟩⟩, ⟨⟨true,47683054⟩,⟨true,47542413⟩⟩,
        ⟨⟨false,5066568⟩,⟨false,5084586⟩⟩, ⟨⟨true,541823⟩,⟨true,539013⟩⟩,
        ⟨⟨false,58359⟩,⟨false,59316⟩⟩, ⟨⟨true,6750⟩,⟨true,5999⟩⟩,
        ⟨⟨false,434⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6214700554963⟩,⟨false,6216236672170⟩⟩,
        ⟨⟨true,482641046388⟩,⟨true,482184028036⟩⟩,
        ⟨⟨false,46537244467⟩,⟨false,46603107941⟩⟩, ⟨⟨true,4508933722⟩,⟨true,4500192065⟩⟩,
        ⟨⟨false,464003501⟩,⟨false,465123301⟩⟩, ⟨⟨true,47954345⟩,⟨true,47813136⟩⟩,
        ⟨⟨false,5096000⟩,⟨false,5114112⟩⟩, ⟨⟨true,545034⟩,⟨true,542213⟩⟩,
        ⟨⟨false,58710⟩,⟨false,59673⟩⟩, ⟨⟨true,6788⟩,⟨true,6037⟩⟩,
        ⟨⟨false,439⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6221500266216⟩,⟨false,6223038848729⟩⟩, [
        ⟨⟨false,6198222221569⟩,⟨false,6199776349379⟩⟩,
        ⟨⟨true,479633222987⟩,⟨true,479175495930⟩⟩,
        ⟨⟨false,46391633901⟩,⟨false,46457481667⟩⟩, ⟨⟨true,4475326298⟩,⟨true,4466594088⟩⟩,
        ⟨⟨false,462561157⟩,⟨false,463679207⟩⟩, ⟨⟨true,47558228⟩,⟨true,47417235⟩⟩,
        ⟨⟨false,5080726⟩,⟨false,5098832⟩⟩, ⟨⟨true,540231⟩,⟨true,537371⟩⟩,
        ⟨⟨false,58520⟩,⟨false,59526⟩⟩, ⟨⟨true,6753⟩,⟨true,5954⟩⟩,
        ⟨⟨false,418⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6221500266216⟩,⟨false,6223038848729⟩⟩,
        ⟨⟨true,481874584190⟩,⟨true,481416987618⟩⟩,
        ⟨⟨false,46623772777⟩,⟨false,46689737575⟩⟩, ⟨⟨true,4499150255⟩,⟨true,4490392779⟩⟩,
        ⟨⟨false,465111389⟩,⟨false,466233501⟩⟩, ⟨⟨true,47828711⟩,⟨true,47687146⟩⟩,
        ⟨⟨false,5110250⟩,⟨false,5128448⟩⟩, ⟨⟨true,543435⟩,⟨true,540561⟩⟩,
        ⟨⟨false,58872⟩,⟨false,59883⟩⟩, ⟨⟨true,6791⟩,⟨true,5992⟩⟩,
        ⟨⟨false,423⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5733501617290⟩,⟨false,5740430874608⟩⟩, [
        ⟨⟨false,5696661142986⟩,⟨false,5703597934370⟩⟩,
        ⟨⟨true,647199262895⟩,⟨true,645899380979⟩⟩,
        ⟨⟨false,73331858594⟩,⟨false,73538498213⟩⟩, ⟨⟨true,8367068185⟩,⟨true,8336773262⟩⟩,
        ⟨⟨false,949017123⟩,⟨false,953250419⟩⟩, ⟨⟨true,108744783⟩,⟨true,108171615⟩⟩,
        ⟨⟨false,12345453⟩,⟨false,12421381⟩⟩, ⟨⟨true,1420650⟩,⟨true,1410724⟩⟩,
        ⟨⟨false,161389⟩,⟨false,162697⟩⟩, ⟨⟨true,18668⟩,⟨true,18471⟩⟩,
        ⟨⟨false,2092⟩,⟨false,2167⟩⟩, ⟨⟨true,273⟩,⟨true,216⟩⟩], [
        ⟨⟨false,5733501617290⟩,⟨false,5740430874608⟩⟩,
        ⟨⟨true,651390081064⟩,⟨true,650087645121⟩⟩,
        ⟨⟨false,73808633841⟩,⟨false,74015957443⟩⟩, ⟨⟨true,8421536178⟩,⟨true,8391117886⟩⟩,
        ⟨⟨false,955219449⟩,⟨false,959472072⟩⟩, ⟨⟨true,109456358⟩,⟨true,108880375⟩⟩,
        ⟨⟨false,12426544⟩,⟨false,12502866⟩⟩, ⟨⟨true,1429990⟩,⟨true,1420014⟩⟩,
        ⟨⟨false,162452⟩,⟨false,163771⟩⟩, ⟨⟨true,18795⟩,⟨true,18592⟩⟩,
        ⟨⟨false,2110⟩,⟨false,2180⟩⟩, ⟨⟨true,275⟩,⟨true,218⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9329842305521⟩,⟨false,9340583932222⟩⟩, [
        ⟨⟨false,9275426461693⟩,⟨false,9286183874177⟩⟩,
        ⟨⟨true,1001517473590⟩,⟨true,999532814035⟩⟩,
        ⟨⟨false,108338478879⟩,⟨false,108643798349⟩⟩,
        ⟨⟨true,11851441348⟩,⟨true,11808249141⟩⟩, ⟨⟨false,1293870184⟩,⟨false,1299698633⟩⟩,
        ⟨⟨true,143251327⟩,⟨true,142487667⟩⟩, ⟨⟨false,15765944⟩,⟨false,15864102⟩⟩,
        ⟨⟨true,1764717⟩,⟨true,1752213⟩⟩, ⟨⟨false,195523⟩,⟨false,197153⟩⟩,
        ⟨⟨true,22143⟩,⟨true,21866⟩⟩, ⟨⟨false,2411⟩,⟨false,2539⟩⟩, ⟨⟨true,335⟩,⟨true,225⟩⟩], [
        ⟨⟨false,9329842305521⟩,⟨false,9340583932222⟩⟩,
        ⟨⟨true,1007451930634⟩,⟨true,1005463975753⟩⟩,
        ⟨⟨false,108988393278⟩,⟨false,109294627648⟩⟩,
        ⟨⟨true,11923177292⟩,⟨true,11879822852⟩⟩, ⟨⟨false,1301789861⟩,⟨false,1307643119⟩⟩,
        ⟨⟨true,144135073⟩,⟨true,143367893⟩⟩, ⟨⟨false,15864182⟩,⟨false,15962823⟩⟩,
        ⟨⟨true,1775784⟩,⟨true,1763221⟩⟩, ⟨⟨false,196759⟩,⟨false,198400⟩⟩,
        ⟨⟨true,22291⟩,⟨true,22006⟩⟩, ⟨⟨false,2430⟩,⟨false,2554⟩⟩, ⟨⟨true,337⟩,⟨true,227⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11565232434520⟩,⟨false,11578011973499⟩⟩, [
        ⟨⟨false,11502879898369⟩,⟨false,11515681397151⟩⟩,
        ⟨⟨true,1189332701369⟩,⟨true,1186993999120⟩⟩,
        ⟨⟨false,124154487556⟩,⟨false,124505323428⟩⟩,
        ⟨⟨true,13194305897⟩,⟨true,13145915938⟩⟩, ⟨⟨false,1407278379⟩,⟨false,1413663946⟩⟩,
        ⟨⟨true,152946255⟩,⟨true,152125140⟩⟩, ⟨⟨false,16586809⟩,⟨false,16690770⟩⟩,
        ⟨⟨true,1835381⟩,⟨true,1822272⟩⟩, ⟨⟨false,201495⟩,⟨false,203224⟩⟩,
        ⟨⟨true,22687⟩,⟨true,22355⟩⟩, ⟨⟨false,2430⟩,⟨false,2608⟩⟩, ⟨⟨true,367⟩,⟨true,209⟩⟩], [
        ⟨⟨false,11565232434520⟩,⟨false,11578011973499⟩⟩,
        ⟨⟨true,1195938576869⟩,⟨true,1193596425387⟩⟩,
        ⟨⟨false,124861312592⟩,⟨false,125213134759⟩⟩,
        ⟨⟨true,13270889289⟩,⟨true,13222325983⟩⟩, ⟨⟨false,1415610000⟩,⟨false,1422021761⟩⟩,
        ⟨⟨true,153865326⟩,⟨true,153040533⟩⟩, ⟨⟨false,16688057⟩,⟨false,16792515⟩⟩,
        ⟨⟨true,1846706⟩,⟨true,1833539⟩⟩, ⟨⟨false,202754⟩,⟨false,204494⟩⟩,
        ⟨⟨true,22837⟩,⟨true,22498⟩⟩, ⟨⟨false,2449⟩,⟨false,2623⟩⟩, ⟨⟨true,369⟩,⟨true,211⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12942116725081⟩,⟨false,12955947273097⟩⟩, [
        ⟨⟨false,12876431423745⟩,⟨false,12890287805746⟩⟩,
        ⟨⟨true,1284861226931⟩,⟨true,1282342311802⟩⟩,
        ⟨⟨false,130797878356⟩,⟨false,131168896768⟩⟩,
        ⟨⟨true,13660821386⟩,⟨true,13610474610⟩⟩, ⟨⟨false,1439878912⟩,⟨false,1446440974⟩⟩,
        ⟨⟨true,155257122⟩,⟨true,154420729⟩⟩, ⟨⟨false,16748975⟩,⟨false,16854252⟩⟩,
        ⟨⟨true,1846999⟩,⟨true,1833748⟩⟩, ⟨⟨false,202287⟩,⟨false,204074⟩⟩,
        ⟨⟨true,22770⟩,⟨true,22389⟩⟩, ⟨⟨false,2414⟩,⟨false,2640⟩⟩, ⟨⟨true,399⟩,⟨true,193⟩⟩], [
        ⟨⟨false,12942116725081⟩,⟨false,12955947273097⟩⟩,
        ⟨⟨true,1291700160228⟩,⟨true,1289177792790⟩⟩,
        ⟨⟨false,131521058175⟩,⟨false,131893082740⟩⟩,
        ⟨⟨true,13738559239⟩,⟨true,13688036303⟩⟩, ⟨⟨false,1448291894⟩,⟨false,1454880456⟩⟩,
        ⟨⟨true,156181989⟩,⟨true,155341889⟩⟩, ⟨⟨false,16850637⟩,⟨false,16956407⟩⟩,
        ⟨⟨true,1858353⟩,⟨true,1845046⟩⟩, ⟨⟨false,203549⟩,⟨false,205346⟩⟩,
        ⟨⟨true,22920⟩,⟨true,22532⟩⟩, ⟨⟨false,2433⟩,⟨false,2655⟩⟩, ⟨⟨true,401⟩,⟨true,195⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13782530522000⟩,⟨false,13796877980049⟩⟩, [
        ⟨⟨false,13715583189631⟩,⟨false,13729958591200⟩⟩,
        ⟨⟨true,1330759822326⟩,⟨true,1328150428900⟩⟩,
        ⟨⟨false,133313654931⟩,⟨false,133693154148⟩⟩,
        ⟨⟨true,13800467495⟩,⟨true,13749452671⟩⟩, ⟨⟨false,1447599802⟩,⟨false,1454210404⟩⟩,
        ⟨⟨true,155691752⟩,⟨true,154851962⟩⟩, ⟨⟨false,16773172⟩,⟨false,16878705⟩⟩,
        ⟨⟨true,1848401⟩,⟨true,1835092⟩⟩, ⟨⟨false,202340⟩,⟨false,204176⟩⟩,
        ⟨⟨true,22802⟩,⟨true,22373⟩⟩, ⟨⟨false,2398⟩,⟨false,2672⟩⟩, ⟨⟨true,431⟩,⟨true,177⟩⟩], [
        ⟨⟨false,13782530522000⟩,⟨false,13796877980049⟩⟩,
        ⟨⟨true,1337668457688⟩,⟨true,1335055627880⟩⟩,
        ⟨⟨false,134040707936⟩,⟨false,134421218150⟩⟩,
        ⟨⟨true,13878422283⟩,⟨true,13827230704⟩⟩, ⟨⟨false,1456024928⟩,⟨false,1462662085⟩⟩,
        ⟨⟨true,156617308⟩,⟨true,155773806⟩⟩, ⟨⟨false,16874870⟩,⟨false,16980898⟩⟩,
        ⟨⟨true,1859757⟩,⟨true,1846392⟩⟩, ⟨⟨false,203602⟩,⟨false,205448⟩⟩,
        ⟨⟨true,22952⟩,⟨true,22516⟩⟩, ⟨⟨false,2417⟩,⟨false,2687⟩⟩, ⟨⟨true,433⟩,⟨true,179⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14290854403032⟩,⟨false,14305439189506⟩⟩, [
        ⟨⟨false,14223501212870⟩,⟨false,14238114931239⟩⟩,
        ⟨⟨true,1350955801208⟩,⟨true,1348301303047⟩⟩,
        ⟨⟨false,134122398127⟩,⟨false,134505190888⟩⟩,
        ⟨⟨true,13833478918⟩,⟨true,13782268085⟩⟩, ⟨⟨false,1448945001⟩,⟨false,1455566312⟩⟩,
        ⟨⟨true,155747994⟩,⟨true,154907614⟩⟩, ⟨⟨false,16775474⟩,⟨false,16881078⟩⟩,
        ⟨⟨true,1848523⟩,⟨true,1835166⟩⟩, ⟨⟨false,202324⟩,⟨false,204208⟩⟩,
        ⟨⟨true,22834⟩,⟨true,22357⟩⟩, ⟨⟨false,2382⟩,⟨false,2704⟩⟩, ⟨⟨true,463⟩,⟨true,161⟩⟩], [
        ⟨⟨false,14290854403032⟩,⟨false,14305439189506⟩⟩,
        ⟨⟨true,1357880896055⟩,⟨true,1355222969846⟩⟩,
        ⟨⟨false,134850126194⟩,⟨false,135233930956⟩⟩,
        ⟨⟨true,13911461742⟩,⟨true,13860074057⟩⟩, ⟨⟨false,1457371292⟩,⟨false,1464019167⟩⟩,
        ⟨⟨true,156673599⟩,⟨true,155829505⟩⟩, ⟨⟨false,16877174⟩,⟨false,16983274⟩⟩,
        ⟨⟨true,1859879⟩,⟨true,1846466⟩⟩, ⟨⟨false,203586⟩,⟨false,205480⟩⟩,
        ⟨⟨true,22984⟩,⟨true,22500⟩⟩, ⟨⟨false,2401⟩,⟨false,2719⟩⟩, ⟨⟨true,465⟩,⟨true,163⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14595531257349⟩,⟨false,14610213168302⟩⟩, [
        ⟨⟨false,14528082069499⟩,⟨false,14542793282546⟩⟩,
        ⟨⟨true,1358493127160⟩,⟨true,1355816035461⟩⟩,
        ⟨⟨false,134313435445⟩,⟨false,134697337163⟩⟩,
        ⟨⟨true,13838509158⟩,⟨true,13787254810⟩⟩, ⟨⟨false,1449078165⟩,⟨false,1455701069⟩⟩,
        ⟨⟨true,155751695⟩,⟨true,154911222⟩⟩, ⟨⟨false,16775550⟩,⟨false,16881205⟩⟩,
        ⟨⟨true,1848555⟩,⟨true,1835150⟩⟩, ⟨⟨false,202308⟩,⟨false,204240⟩⟩,
        ⟨⟨true,22866⟩,⟨true,22341⟩⟩, ⟨⟨false,2366⟩,⟨false,2736⟩⟩, ⟨⟨true,495⟩,⟨true,145⟩⟩], [
        ⟨⟨false,14595531257349⟩,⟨false,14610213168302⟩⟩,
        ⟨⟨true,1365420725693⟩,⟨true,1362740207941⟩⟩,
        ⟨⟨false,135041230425⟩,⟨false,135426144300⟩⟩,
        ⟨⟨true,13916493812⟩,⟨true,13865062606⟩⟩, ⟨⟨false,1457504505⟩,⟨false,1464153976⟩⟩,
        ⟨⟨true,156677300⟩,⟨true,155833117⟩⟩, ⟨⟨false,16877250⟩,⟨false,16983401⟩⟩,
        ⟨⟨true,1859911⟩,⟨true,1846450⟩⟩, ⟨⟨false,203570⟩,⟨false,205512⟩⟩,
        ⟨⟨true,23016⟩,⟨true,22484⟩⟩, ⟨⟨false,2385⟩,⟨false,2751⟩⟩, ⟨⟨true,497⟩,⟨true,147⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14776494354770⟩,⟨false,14791207165015⟩⟩, [
        ⟨⟨false,14709035061155⟩,⟨false,14723777250003⟩⟩,
        ⟨⟨true,1360239268657⟩,⟨true,1357550599829⟩⟩,
        ⟨⟨false,134333444327⟩,⟨false,134717596665⟩⟩,
        ⟨⟨true,13838767785⟩,⟨true,13787508686⟩⟩, ⟨⟨false,1449081550⟩,⟨false,1455704575⟩⟩,
        ⟨⟨true,155751771⟩,⟨true,154911249⟩⟩, ⟨⟨false,16775534⟩,⟨false,16881237⟩⟩,
        ⟨⟨true,1848587⟩,⟨true,1835134⟩⟩, ⟨⟨false,202292⟩,⟨false,204272⟩⟩,
        ⟨⟨true,22898⟩,⟨true,22325⟩⟩, ⟨⟨false,2350⟩,⟨false,2768⟩⟩, ⟨⟨true,527⟩,⟨true,129⟩⟩], [
        ⟨⟨false,14776494354770⟩,⟨false,14791207165015⟩⟩,
        ⟨⟨true,1367166995300⟩,⟨true,1364474900454⟩⟩,
        ⟨⟨false,135061241022⟩,⟨false,135446405532⟩⟩,
        ⟨⟨true,13916752464⟩,⟨true,13865316507⟩⟩, ⟨⟨false,1457507890⟩,⟨false,1464157482⟩⟩,
        ⟨⟨true,156677376⟩,⟨true,155833144⟩⟩, ⟨⟨false,16877234⟩,⟨false,16983433⟩⟩,
        ⟨⟨true,1859943⟩,⟨true,1846434⟩⟩, ⟨⟨false,203554⟩,⟨false,205544⟩⟩,
        ⟨⟨true,23048⟩,⟨true,22468⟩⟩, ⟨⟨false,2369⟩,⟨false,2783⟩⟩, ⟨⟨true,529⟩,⟨true,131⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14882997418130⟩,⟨false,14897727413395⟩⟩, [
        ⟨⟨false,14815535454542⟩,⟨false,14830294858399⟩⟩,
        ⟨⟨true,1359650719455⟩,⟨true,1356955447522⟩⟩,
        ⟨⟨false,134338713368⟩,⟨false,134722947300⟩⟩,
        ⟨⟨true,13838714761⟩,⟨true,13787454466⟩⟩, ⟨⟨false,1449082105⟩,⟨false,1455705190⟩⟩,
        ⟨⟨true,155751784⟩,⟨true,154911214⟩⟩, ⟨⟨false,16775518⟩,⟨false,16881269⟩⟩,
        ⟨⟨true,1848604⟩,⟨true,1835103⟩⟩, ⟨⟨false,202276⟩,⟨false,204304⟩⟩,
        ⟨⟨true,22915⟩,⟨true,22294⟩⟩, ⟨⟨false,2334⟩,⟨false,2800⟩⟩, ⟨⟨true,544⟩,⟨true,98⟩⟩], [
        ⟨⟨false,14882997418130⟩,⟨false,14897727413395⟩⟩,
        ⟨⟨true,1366578419157⟩,⟨true,1363879721465⟩⟩,
        ⟨⟨false,135066510351⟩,⟨false,135451756461⟩⟩,
        ⟨⟨true,13916699436⟩,⟨true,13865262283⟩⟩, ⟨⟨false,1457508445⟩,⟨false,1464158097⟩⟩,
        ⟨⟨true,156677389⟩,⟨true,155833109⟩⟩, ⟨⟨false,16877218⟩,⟨false,16983465⟩⟩,
        ⟨⟨true,1859960⟩,⟨true,1846403⟩⟩, ⟨⟨false,203538⟩,⟨false,205576⟩⟩,
        ⟨⟨true,23065⟩,⟨true,22437⟩⟩, ⟨⟨false,2353⟩,⟨false,2815⟩⟩, ⟨⟨true,546⟩,⟨true,100⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14945105666298⟩,⟨false,14959855545993⟩⟩, [
        ⟨⟨false,14877629613298⟩,⟨false,14892408978180⟩⟩,
        ⟨⟨true,1358360165243⟩,⟨true,1355660601998⟩⟩,
        ⟨⟨false,134366728297⟩,⟨false,134751129427⟩⟩,
        ⟨⟨true,13838082107⟩,⟨true,13786816222⟩⟩, ⟨⟨false,1449096879⟩,⟨false,1455720174⟩⟩,
        ⟨⟨true,155751451⟩,⟨true,154910828⟩⟩, ⟨⟨false,16775505⟩,⟨false,16881304⟩⟩,
        ⟨⟨true,1848620⟩,⟨true,1835071⟩⟩, ⟨⟨false,202260⟩,⟨false,204336⟩⟩,
        ⟨⟨true,22931⟩,⟨true,22262⟩⟩, ⟨⟨false,2318⟩,⟨false,2832⟩⟩, ⟨⟨true,560⟩,⟨true,66⟩⟩], [
        ⟨⟨false,14945105666298⟩,⟨false,14959855545993⟩⟩,
        ⟨⟨true,1365287546732⟩,⟨true,1362584558624⟩⟩,
        ⟨⟨false,135094532723⟩,⟨false,135479946027⟩⟩,
        ⟨⟨true,13916066603⟩,⟨true,13864623858⟩⟩, ⟨⟨false,1457523225⟩,⟨false,1464173085⟩⟩,
        ⟨⟨true,156677056⟩,⟨true,155832723⟩⟩, ⟨⟨false,16877205⟩,⟨false,16983500⟩⟩,
        ⟨⟨true,1859976⟩,⟨true,1846371⟩⟩, ⟨⟨false,203522⟩,⟨false,205608⟩⟩,
        ⟨⟨true,23081⟩,⟨true,22405⟩⟩, ⟨⟨false,2337⟩,⟨false,2847⟩⟩, ⟨⟨true,562⟩,⟨true,68⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14980996791493⟩,⟨false,14995764028066⟩⟩, [
        ⟨⟨false,14913496893019⟩,⟨false,14928293691725⟩⟩,
        ⟨⟨true,1357064444380⟩,⟨true,1354361974009⟩⟩,
        ⟨⟨false,134414229668⟩,⟨false,134798822683⟩⟩,
        ⟨⟨true,13836315322⟩,⟨true,13785039309⟩⟩, ⟨⟨false,1449163492⟩,⟨false,1455787322⟩⟩,
        ⟨⟨true,155748929⟩,⟨true,154908235⟩⟩, ⟨⟨false,16775581⟩,⟨false,16881428⟩⟩,
        ⟨⟨true,1848636⟩,⟨true,1835039⟩⟩, ⟨⟨false,202244⟩,⟨false,204368⟩⟩,
        ⟨⟨true,22947⟩,⟨true,22230⟩⟩, ⟨⟨false,2302⟩,⟨false,2864⟩⟩, ⟨⟨true,576⟩,⟨true,34⟩⟩], [
        ⟨⟨false,14980996791493⟩,⟨false,14995764028066⟩⟩,
        ⟨⟨true,1363990939024⟩,⟨true,1361285044998⟩⟩,
        ⟨⟨false,135142067542⟩,⟨false,135527672739⟩⟩,
        ⟨⟨true,13914298540⟩,⟨true,13862845665⟩⟩, ⟨⟨false,1457589884⟩,⟨false,1464240284⟩⟩,
        ⟨⟨true,156674534⟩,⟨true,155830130⟩⟩, ⟨⟨false,16877281⟩,⟨false,16983624⟩⟩,
        ⟨⟨true,1859992⟩,⟨true,1846339⟩⟩, ⟨⟨false,203506⟩,⟨false,205640⟩⟩,
        ⟨⟨true,23097⟩,⟨true,22373⟩⟩, ⟨⟨false,2321⟩,⟨false,2879⟩⟩, ⟨⟨true,578⟩,⟨true,36⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15001549803715⟩,⟨false,15016330434284⟩⟩, [
        ⟨⟨false,14934022340120⟩,⟨false,14948832592026⟩⟩,
        ⟨⟨true,1356006350070⟩,⟨true,1353301864920⟩⟩,
        ⟨⟨false,134469172648⟩,⟨false,134853945895⟩⟩,
        ⟨⟨true,13833441369⟩,⟨true,13782152131⟩⟩, ⟨⟨false,1449314891⟩,⟨false,1455939650⟩⟩,
        ⟨⟨true,155740919⟩,⟨true,154900119⟩⟩, ⟨⟨false,16775986⟩,⟨false,16881886⟩⟩,
        ⟨⟨true,1848637⟩,⟨true,1834992⟩⟩, ⟨⟨false,202228⟩,⟨false,204400⟩⟩,
        ⟨⟨true,22963⟩,⟨true,22198⟩⟩, ⟨⟨false,2286⟩,⟨false,2896⟩⟩, ⟨⟨true,592⟩,⟨true,2⟩⟩], [
        ⟨⟨false,15001549803715⟩,⟨false,15016330434284⟩⟩,
        ⟨⟨true,1362931402891⟩,⟨true,1360223495156⟩⟩,
        ⟨⟨false,135197086489⟩,⟨false,135582871959⟩⟩,
        ⟨⟨true,13911420556⟩,⟨true,13859954449⟩⟩, ⟨⟨false,1457741499⟩,⟨false,1464392828⟩⟩,
        ⟨⟨true,156666513⟩,⟨true,155822004⟩⟩, ⟨⟨false,16877687⟩,⟨false,16984082⟩⟩,
        ⟨⟨true,1859993⟩,⟨true,1846292⟩⟩, ⟨⟨false,203490⟩,⟨false,205672⟩⟩,
        ⟨⟨true,23113⟩,⟨true,22341⟩⟩, ⟨⟨false,2305⟩,⟨false,2911⟩⟩, ⟨⟨true,594⟩,⟨true,4⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15013212917114⟩,⟨false,15028003162844⟩⟩, [
        ⟨⟨false,14945659088756⟩,⟨false,14960478994410⟩⟩,
        ⟨⟨true,1355226026333⟩,⟨true,1352520112045⟩⟩,
        ⟨⟨false,134521726029⟩,⟨false,134906653310⟩⟩,
        ⟨⟨true,13829886452⟩,⟨true,13778582868⟩⟩, ⟨⟨false,1449556402⟩,⟨false,1456182422⟩⟩,
        ⟨⟨true,155724462⟩,⟨true,154883513⟩⟩, ⟨⟨false,16777090⟩,⟨false,16883047⟩⟩,
        ⟨⟨true,1848584⟩,⟨true,1834889⟩⟩, ⟨⟨false,202212⟩,⟨false,204432⟩⟩,
        ⟨⟨true,22979⟩,⟨true,22166⟩⟩, ⟨⟨false,2270⟩,⟨false,2928⟩⟩, ⟨⟨true,608⟩,⟨false,30⟩⟩], [
        ⟨⟨false,15013212917114⟩,⟨false,15028003162844⟩⟩,
        ⟨⟨true,1362149295691⟩,⟨true,1359439959524⟩⟩,
        ⟨⟨false,135249761038⟩,⟨false,135635700634⟩⟩,
        ⟨⟨true,13907857373⟩,⟨true,13856376901⟩⟩, ⟨⟨false,1457983575⟩,⟨false,1464636171⟩⟩,
        ⟨⟨true,156650018⟩,⟨true,155805359⟩⟩, ⟨⟨false,16878795⟩,⟨false,16985249⟩⟩,
        ⟨⟨true,1859938⟩,⟨true,1846189⟩⟩, ⟨⟨false,203474⟩,⟨false,205704⟩⟩,
        ⟨⟨true,23129⟩,⟨true,22309⟩⟩, ⟨⟨false,2289⟩,⟨false,2943⟩⟩, ⟨⟨true,610⟩,⟨false,28⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15019771411109⟩,⟨false,15034568227031⟩⟩, [
        ⟨⟨false,14952195116403⟩,⟨false,14967021613788⟩⟩,
        ⟨⟨true,1354685859187⟩,⟨true,1351978935999⟩⟩,
        ⟨⟨false,134566497297⟩,⟨false,134951548744⟩⟩,
        ⟨⟨true,13826164859⟩,⟨true,13774847383⟩⟩, ⟨⟨false,1449866654⟩,⟨false,1456494146⟩⟩,
        ⟨⟨true,155698544⟩,⟨true,154857401⟩⟩, ⟨⟨false,16779241⟩,⟨false,16885262⟩⟩,
        ⟨⟨true,1848424⟩,⟨true,1834680⟩⟩, ⟨⟨false,202203⟩,⟨false,204471⟩⟩,
        ⟨⟨true,22995⟩,⟨true,22134⟩⟩, ⟨⟨false,2254⟩,⟨false,2960⟩⟩, ⟨⟨true,624⟩,⟨false,62⟩⟩], [
        ⟨⟨false,15019771411109⟩,⟨false,15034568227031⟩⟩,
        ⟨⟨true,1361607260972⟩,⟨true,1358896916007⟩⟩,
        ⟨⟨false,135294688002⟩,⟨false,135680751909⟩⟩,
        ⟨⟨true,13904122764⟩,⟨true,13852628373⟩⟩, ⟨⟨false,1458294916⟩,⟨false,1464948990⟩⟩,
        ⟨⟨true,156624009⟩,⟨true,155779157⟩⟩, ⟨⟨false,16880954⟩,⟨false,16987470⟩⟩,
        ⟨⟨true,1859778⟩,⟨true,1845980⟩⟩, ⟨⟨false,203465⟩,⟨false,205743⟩⟩,
        ⟨⟨true,23145⟩,⟨true,22277⟩⟩, ⟨⟨false,2273⟩,⟨false,2975⟩⟩, ⟨⟨true,626⟩,⟨false,60⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15023426049063⟩,⟨false,15038227191378⟩⟩, [
        ⟨⟨false,14955832069294⟩,⟨false,14970662902897⟩⟩,
        ⟨⟨true,1354328299366⟩,⟨true,1351620676616⟩⟩,
        ⟨⟨false,134601723073⟩,⟨false,134986870967⟩⟩,
        ⟨⟨true,13822687377⟩,⟨true,13771357425⟩⟩, ⟨⟨false,1450210659⟩,⟨false,1456839698⟩⟩,
        ⟨⟨true,155664464⟩,⟨true,154823094⟩⟩, ⟨⟨false,16782604⟩,⟨false,16888694⟩⟩,
        ⟨⟨true,1848110⟩,⟨true,1834316⟩⟩, ⟨⟨false,202212⟩,⟨false,204528⟩⟩,
        ⟨⟨true,23011⟩,⟨true,22102⟩⟩, ⟨⟨false,2238⟩,⟨false,2992⟩⟩, ⟨⟨true,640⟩,⟨false,94⟩⟩], [
        ⟨⟨false,15023426049063⟩,⟨false,15038227191378⟩⟩,
        ⟨⟨true,1361247955219⟩,⟨true,1358536910278⟩⟩,
        ⟨⟨false,135330086499⟩,⟨false,135716247040⟩⟩,
        ⟨⟨true,13900628159⟩,⟨true,13849121257⟩⟩, ⟨⟨false,1458640620⟩,⟨false,1465296249⟩⟩,
        ⟨⟨true,156589758⟩,⟨true,155744679⟩⟩, ⟨⟨false,16884336⟩,⟨false,16990919⟩⟩,
        ⟨⟨true,1859463⟩,⟨true,1845615⟩⟩, ⟨⟨false,203474⟩,⟨false,205800⟩⟩,
        ⟨⟨true,23161⟩,⟨true,22245⟩⟩, ⟨⟨false,2257⟩,⟨false,3007⟩⟩, ⟨⟨true,642⟩,⟨false,92⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15025444114296⟩,⟨false,15040248022352⟩⟩, [
        ⟨⟨false,14957837009515⟩,⟨false,14972670611602⟩⟩,
        ⟨⟨true,1354099613072⟩,⟨true,1351391515340⟩⟩,
        ⟨⟨false,134627847974⟩,⟨false,135013068664⟩⟩,
        ⟨⟨true,13819698271⟩,⟨true,13768357746⟩⟩, ⟨⟨false,1450553181⟩,⟨false,1457183724⟩⟩,
        ⟨⟨true,155625171⟩,⟨true,154783556⟩⟩, ⟨⟨false,16787099⟩,⟨false,16893262⟩⟩,
        ⟨⟨true,1847613⟩,⟨true,1833768⟩⟩, ⟨⟨false,202249⟩,⟨false,204613⟩⟩,
        ⟨⟨true,23027⟩,⟨true,22070⟩⟩, ⟨⟨false,2222⟩,⟨false,3024⟩⟩, ⟨⟨true,656⟩,⟨false,126⟩⟩], [
        ⟨⟨false,15025444114296⟩,⟨false,15040248022352⟩⟩,
        ⟨⟨true,1361017767177⟩,⟨true,1358306246491⟩⟩,
        ⟨⟨false,135356383498⟩,⟨false,135742617049⟩⟩,
        ⟨⟨true,13897619301⟩,⟨true,13846101783⟩⟩, ⟨⟨false,1458985410⟩,⟨false,1465642553⟩⟩,
        ⟨⟨true,156550204⟩,⟨true,155704880⟩⟩, ⟨⟨false,16888863⟩,⟨false,16995517⟩⟩,
        ⟨⟨true,1858963⟩,⟨true,1845063⟩⟩, ⟨⟨false,203511⟩,⟨false,205885⟩⟩,
        ⟨⟨true,23177⟩,⟨true,22213⟩⟩, ⟨⟨false,2241⟩,⟨false,3039⟩⟩, ⟨⟨true,658⟩,⟨false,124⟩⟩,
        ⟨⟨true,239⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,903170265673⟩,⟨true,893353197568⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,903170265673⟩,⟨true,893353197568⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z10B0
