import Discharge.CalEarly.P3Z103D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z103B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z103D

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

private def midA : Iv := ⟨⟨false,22756259204234⟩,⟨false,22758299128430⟩⟩
private def halfA : Iv := ⟨⟨false,4017311586769⟩,⟨false,4017375038905⟩⟩
private def midB : Iv := ⟨⟨false,30772813009710⟩,⟨false,30773864697876⟩⟩
private def halfB : Iv := ⟨⟨false,3998190530540⟩,⟨false,3999242218706⟩⟩
private def midDiff : Iv := ⟨⟨true,8016553805478⟩,⟨true,8015565569442⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142552861358⟩,⟨true,4142493842902⟩⟩,
    ⟨⟨false,132080473201⟩,⟨false,132081404364⟩⟩, ⟨⟨false,1182928902⟩,⟨false,1183019859⟩⟩,
    ⟨⟨true,13610104⟩,⟨true,13609967⟩⟩, ⟨⟨true,1050888⟩,⟨true,1050794⟩⟩,
    ⟨⟨false,10867⟩,⟨false,10872⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142496932395⟩,⟨false,4142549807561⟩⟩,
    ⟨⟨false,126819431801⟩,⟨false,126855471127⟩⟩, ⟨⟨false,1363720218⟩,⟨false,1364395110⟩⟩,
    ⟨⟨true,10767700⟩,⟨true,10754663⟩⟩, ⟨⟨true,1140296⟩,⟨true,1138991⟩⟩,
    ⟨⟨false,3631⟩,⟨false,3655⟩⟩, ⟨⟨false,1620⟩,⟨false,1629⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1859438737318⟩,⟨false,1860052654708⟩⟩, [
        ⟨⟨false,1847750698613⟩,⟨false,1848371338105⟩⟩,
        ⟨⟨true,207433134143⟩,⟨true,207257094031⟩⟩,
        ⟨⟨false,23279406985⟩,⟨false,23311368993⟩⟩, ⟨⟨true,2623332047⟩,⟨true,2618339454⟩⟩,
        ⟨⟨false,294893796⟩,⟨false,295616571⟩⟩, ⟨⟨true,33357061⟩,⟨true,33257076⟩⟩,
        ⟨⟨false,3755540⟩,⟨false,3768983⟩⟩, ⟨⟨true,426425⟩,⟨true,424628⟩⟩,
        ⟨⟨false,48061⟩,⟨false,48321⟩⟩, ⟨⟨true,5503⟩,⟨true,5427⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1859438737318⟩,⟨false,1860052654708⟩⟩,
        ⟨⟨true,208747696868⟩,⟨true,208571710566⟩⟩,
        ⟨⟨false,23427468512⟩,⟨false,23459505046⟩⟩, ⟨⟨true,2640047705⟩,⟨true,2635037447⟩⟩,
        ⟨⟨false,296779434⟩,⟨false,297505268⟩⟩, ⟨⟨true,33570743⟩,⟨true,33470292⟩⟩,
        ⟨⟨false,3779681⟩,⟨false,3793189⟩⟩, ⟨⟨true,429170⟩,⟨true,427366⟩⟩,
        ⟨⟨false,48371⟩,⟨false,48633⟩⟩, ⟨⟨true,5537⟩,⟨true,5462⟩⟩,
        ⟨⟨false,598⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3210378644681⟩,⟨false,3211387128580⟩⟩, [
        ⟨⟨false,3192246905621⟩,⟨false,3193266888870⟩⟩,
        ⟨⟨true,338830040835⟩,⟨true,338537631781⟩⟩,
        ⟨⟨false,36121490938⟩,⟨false,36172574630⟩⟩, ⟨⟨true,3884491366⟩,⟨true,3876849745⟩⟩,
        ⟨⟨false,418447066⟩,⟨false,419507691⟩⟩, ⟨⟨true,45549241⟩,⟨true,45408190⟩⟩,
        ⟨⟨false,4952629⟩,⟨false,4970928⟩⟩, ⟨⟨true,545135⟩,⟨true,542748⟩⟩,
        ⟨⟨false,59720⟩,⟨false,60081⟩⟩, ⟨⟨true,6690⟩,⟨true,6561⟩⟩,
        ⟨⟨false,684⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3210378644681⟩,⟨false,3211387128580⟩⟩,
        ⟨⟨true,340776005286⟩,⟨true,340483728668⟩⟩,
        ⟨⟨false,36331548034⟩,⟨false,36382737582⟩⟩, ⟨⟨true,3907311170⟩,⟨true,3899644882⟩⟩,
        ⟨⟨false,420933386⟩,⟨false,421998151⟩⟩, ⟨⟨true,45822353⟩,⟨true,45680684⟩⟩,
        ⟨⟨false,4982627⟩,⟨false,5001014⟩⟩, ⟨⟨true,548461⟩,⟨true,546065⟩⟩,
        ⟨⟨false,60086⟩,⟨false,60454⟩⟩, ⟨⟨true,6729⟩,⟨true,6599⟩⟩,
        ⟨⟨false,688⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4183728692511⟩,⟨false,4184984427484⟩⟩, [
        ⟨⟨false,4162233134448⟩,⟨false,4163503572777⟩⟩,
        ⟨⟨true,419462434945⟩,⟨true,419093432100⟩⟩,
        ⟨⟨false,42828611013⟩,⟨false,42890837056⟩⟩, ⟨⟨true,4445674895⟩,⟨true,4436695356⟩⟩,
        ⟨⟨false,465293355⟩,⟨false,466500943⟩⟩, ⟨⟨true,49494082⟩,⟨true,49337665⟩⟩,
        ⟨⟨false,5283005⟩,⟨false,5302884⟩⟩, ⟨⟨true,573149⟩,⟨true,570575⟩⟩,
        ⟨⟨false,62049⟩,⟨false,62472⟩⟩, ⟨⟨true,6916⟩,⟨true,6736⟩⟩,
        ⟨⟨false,677⟩,⟨false,829⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4183728692511⟩,⟨false,4184984427484⟩⟩,
        ⟨⟨true,421689118113⟩,⟨true,421320309974⟩⟩,
        ⟨⟨false,43062163232⟩,⟨false,43124507499⟩⟩, ⟨⟨true,4470468040⟩,⟨true,4461461290⟩⟩,
        ⟨⟨false,467945386⟩,⟨false,469157450⟩⟩, ⟨⟨true,49781198⟩,⟨true,49624124⟩⟩,
        ⟨⟨false,5314182⟩,⟨false,5334154⟩⟩, ⟨⟨true,576575⟩,⟨true,573991⟩⟩,
        ⟨⟨false,62424⟩,⟨false,62852⟩⟩, ⟨⟨true,6955⟩,⟨true,6777⟩⟩,
        ⟨⟨false,681⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4879202764832⟩,⟨false,4880608736502⟩⟩, [
        ⟨⟨false,4856074186238⟩,⟨false,4857496882040⟩⟩,
        ⟨⟨true,466960359105⟩,⟨true,466541025247⟩⟩,
        ⟨⟨false,46085602924⟩,⟨false,46154106863⟩⟩, ⟨⟨true,4670714784⟩,⟨true,4661102405⟩⟩,
        ⟨⟨false,480811364⟩,⟨false,482076996⟩⟩, ⟨⟨true,50576037⟩,⟨true,50414546⟩⟩,
        ⟨⟨false,5357977⟩,⟨false,5378315⟩⟩, ⟨⟨true,578446⟩,⟨true,575792⟩⟩,
        ⟨⟨false,62393⟩,⟨false,62867⟩⟩, ⟨⟨true,6965⟩,⟨true,6737⟩⟩,
        ⟨⟨false,661⟩,⟨false,861⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4879202764832⟩,⟨false,4880608736502⟩⟩,
        ⟨⟨true,469299519838⟩,⟨true,468880418927⟩⟩,
        ⟨⟨false,46326935790⟩,⟨false,46395562483⟩⟩, ⟨⟨true,4696048707⟩,⟨true,4686408294⟩⟩,
        ⟨⟨false,483500997⟩,⟨false,484771194⟩⟩, ⟨⟨true,50865789⟩,⟨true,50703631⟩⟩,
        ⟨⟨false,5389339⟩,⟨false,5409768⟩⟩, ⟨⟨true,581883⟩,⟨true,579221⟩⟩,
        ⟨⟨false,62770⟩,⟨false,63248⟩⟩, ⟨⟨true,7004⟩,⟨true,6778⟩⟩,
        ⟨⟨false,665⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5372003898688⟩,⟨false,5373497622240⟩⟩, [
        ⟨⟨false,5348160750703⟩,⟨false,5349672379809⟩⟩,
        ⟨⟨true,493393873128⟩,⟨true,492941450369⟩⟩,
        ⟨⟨false,47510815222⟩,⟨false,47582689363⟩⟩, ⟨⟨true,4748392309⟩,⟨true,4738507808⟩⟩,
        ⟨⟨false,485039931⟩,⟨false,486325488⟩⟩, ⟨⟨true,50809730⟩,⟨true,50646827⟩⟩,
        ⟨⟨false,5370791⟩,⟨false,5391252⟩⟩, ⟨⟨true,579189⟩,⟨true,576480⟩⟩,
        ⟨⟨false,62408⟩,⟨false,62931⟩⟩, ⟨⟨true,6997⟩,⟨true,6721⟩⟩,
        ⟨⟨false,645⟩,⟨false,893⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5372003898688⟩,⟨false,5373497622240⟩⟩,
        ⟨⟨true,495771824179⟩,⟨true,495319653383⟩⟩,
        ⟨⟨false,47754268205⟩,⟨false,47826266606⟩⟩, ⟨⟨true,4773842924⟩,⟨true,4763930170⟩⟩,
        ⟨⟨false,487735998⟩,⟨false,489026139⟩⟩, ⟨⟨true,51099840⟩,⟨true,50936271⟩⟩,
        ⟨⟨false,5402170⟩,⟨false,5422725⟩⟩, ⟨⟨true,582626⟩,⟨true,579910⟩⟩,
        ⟨⟨false,62785⟩,⟨false,63312⟩⟩, ⟨⟨true,7036⟩,⟨true,6762⟩⟩,
        ⟨⟨false,649⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5718294988732⟩,⟨false,5719837249020⟩⟩, [
        ⟨⟨false,5694186783492⟩,⟨false,5695747569487⟩⟩,
        ⟨⟨true,506857709683⟩,⟨true,506383462065⟩⟩,
        ⟨⟨false,48039260309⟩,⟨false,48112809467⟩⟩, ⟨⟨true,4769504573⟩,⟨true,4759519594⟩⟩,
        ⟨⟨false,485884329⟩,⟨false,487175371⟩⟩, ⟨⟨true,50844301⟩,⟨true,50681084⟩⟩,
        ⟨⟨false,5372171⟩,⟨false,5392692⟩⟩, ⟨⟨true,579273⟩,⟨true,576515⟩⟩,
        ⟨⟨false,62392⟩,⟨false,62963⟩⟩, ⟨⟨true,7029⟩,⟨true,6705⟩⟩,
        ⟨⟨false,629⟩,⟨false,925⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5718294988732⟩,⟨false,5719837249020⟩⟩,
        ⟨⟨true,509246192396⟩,⟨true,508772204008⟩⟩,
        ⟨⟨false,48283136820⟩,⟨false,48356810670⟩⟩, ⟨⟨true,4794972425⟩,⟨true,4784959147⟩⟩,
        ⟨⟨false,488581100⟩,⟨false,489876733⟩⟩, ⟨⟨true,51134436⟩,⟨true,50970560⟩⟩,
        ⟨⟨false,5403552⟩,⟨false,5424168⟩⟩, ⟨⟨true,582710⟩,⟨true,579945⟩⟩,
        ⟨⟨false,62769⟩,⟨false,63344⟩⟩, ⟨⟨true,7068⟩,⟨true,6746⟩⟩,
        ⟨⟨false,633⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5959613034820⟩,⟨false,5961179982647⟩⟩, [
        ⟨⟨false,5935432966423⟩,⟨false,5937018708037⟩⟩,
        ⟨⟨true,512656065263⟩,⟨true,512167333673⟩⟩,
        ⟨⟨false,48182335889⟩,⟨false,48256602735⟩⟩, ⟨⟨true,4773171494⟩,⟨true,4763158679⟩⟩,
        ⟨⟨false,485979127⟩,⟨false,487271191⟩⟩, ⟨⟨true,50846876⟩,⟨true,50683584⟩⟩,
        ⟨⟨false,5372214⟩,⟨false,5392784⟩⟩, ⟨⟨true,579305⟩,⟨true,576499⟩⟩,
        ⟨⟨false,62376⟩,⟨false,62995⟩⟩, ⟨⟨true,7061⟩,⟨true,6689⟩⟩,
        ⟨⟨false,613⟩,⟨false,957⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5959613034820⟩,⟨false,5961179982647⟩⟩,
        ⟨⟨true,515046373934⟩,⟨true,514557903273⟩⟩,
        ⟨⟨false,48426260017⟩,⟨false,48500651645⟩⟩, ⟨⟨true,4798640618⟩,⟨true,4788599500⟩⟩,
        ⟨⟨false,488675931⟩,⟨false,489972584⟩⟩, ⟨⟨true,51137011⟩,⟨true,50973061⟩⟩,
        ⟨⟨false,5403596⟩,⟨false,5424260⟩⟩, ⟨⟨true,582742⟩,⟨true,579929⟩⟩,
        ⟨⟨false,62753⟩,⟨false,63376⟩⟩, ⟨⟨true,7100⟩,⟨true,6730⟩⟩,
        ⟨⟨false,617⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6126382734234⟩,⟨false,6127960437288⟩⟩, [
        ⟨⟨false,6102194240431⟩,⟨false,6103790801101⟩⟩,
        ⟨⟨true,514172435129⟩,⟨true,513674007446⟩⟩,
        ⟨⟨false,48199022030⟩,⟨false,48273489267⟩⟩, ⟨⟨true,4773379672⟩,⟨true,4763363192⟩⟩,
        ⟨⟨false,485981764⟩,⟨false,487273929⟩⟩, ⟨⟨true,50846940⟩,⟨true,50683599⟩⟩,
        ⟨⟨false,5372198⟩,⟨false,5392816⟩⟩, ⟨⟨true,579337⟩,⟨true,576483⟩⟩,
        ⟨⟨false,62360⟩,⟨false,63027⟩⟩, ⟨⟨true,7093⟩,⟨true,6673⟩⟩,
        ⟨⟨false,597⟩,⟨false,989⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6126382734234⟩,⟨false,6127960437288⟩⟩,
        ⟨⟨true,516562846958⟩,⟨true,516064680238⟩⟩,
        ⟨⟨false,48442947495⟩,⟨false,48517539527⟩⟩, ⟨⟨true,4798848815⟩,⟨true,4788804031⟩⟩,
        ⟨⟨false,488678568⟩,⟨false,489975323⟩⟩, ⟨⟨true,51137075⟩,⟨true,50973076⟩⟩,
        ⟨⟨false,5403580⟩,⟨false,5424292⟩⟩, ⟨⟨true,582774⟩,⟨true,579913⟩⟩,
        ⟨⟨false,62737⟩,⟨false,63408⟩⟩, ⟨⟨true,7132⟩,⟨true,6714⟩⟩,
        ⟨⟨false,601⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6240674576974⟩,⟨false,6242259608152⟩⟩, [
        ⟨⟨false,6216482981455⟩,⟨false,6218086901758⟩⟩,
        ⟨⟨true,513496360579⟩,⟨true,512991360943⟩⟩,
        ⟨⟨false,48205150155⟩,⟨false,48279704696⟩⟩, ⟨⟨true,4773317037⟩,⟨true,4763299245⟩⟩,
        ⟨⟨false,485982432⟩,⟨false,487274660⟩⟩, ⟨⟨true,50846953⟩,⟨true,50683564⟩⟩,
        ⟨⟨false,5372182⟩,⟨false,5392848⟩⟩, ⟨⟨true,579354⟩,⟨true,576452⟩⟩,
        ⟨⟨false,62344⟩,⟨false,63059⟩⟩, ⟨⟨true,7110⟩,⟨true,6642⟩⟩,
        ⟨⟨false,581⟩,⟨false,1021⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6240674576974⟩,⟨false,6242259608152⟩⟩,
        ⟨⟨true,515886740617⟩,⟨true,515382002236⟩⟩,
        ⟨⟨false,48449075967⟩,⟨false,48523755304⟩⟩, ⟨⟨true,4798786177⟩,⟨true,4788740080⟩⟩,
        ⟨⟨false,488679236⟩,⟨false,489976054⟩⟩, ⟨⟨true,51137088⟩,⟨true,50973041⟩⟩,
        ⟨⟨false,5403564⟩,⟨false,5424324⟩⟩, ⟨⟨true,582791⟩,⟨true,579882⟩⟩,
        ⟨⟨false,62721⟩,⟨false,63440⟩⟩, ⟨⟨true,7149⟩,⟨true,6683⟩⟩,
        ⟨⟨false,585⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6318349877754⟩,⟨false,6319943169837⟩⟩, [
        ⟨⟨false,6294140350057⟩,⟨false,6295752618176⟩⟩,
        ⟨⟨true,511866257471⟩,⟨true,511356742285⟩⟩,
        ⟨⟨false,48240832386⟩,⟨false,48315567784⟩⟩, ⟨⟨true,4772505933⟩,⟨true,4762481862⟩⟩,
        ⟨⟨false,486001477⟩,⟨false,487293930⟩⟩, ⟨⟨true,50846516⟩,⟨true,50683074⟩⟩,
        ⟨⟨false,5372172⟩,⟨false,5392886⟩⟩, ⟨⟨true,579370⟩,⟨true,576420⟩⟩,
        ⟨⟨false,62328⟩,⟨false,63091⟩⟩, ⟨⟨true,7126⟩,⟨true,6610⟩⟩,
        ⟨⟨false,565⟩,⟨false,1053⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6318349877754⟩,⟨false,6319943169837⟩⟩,
        ⟨⟨true,514256229766⟩,⟨true,513746976970⟩⟩,
        ⟨⟨false,48484767778⟩,⟨false,48559627971⟩⟩, ⟨⟨true,4797974842⟩,⟨true,4787922462⟩⟩,
        ⟨⟨false,488698286⟩,⟨false,489995330⟩⟩, ⟨⟨true,51136650⟩,⟨true,50972551⟩⟩,
        ⟨⟨false,5403554⟩,⟨false,5424362⟩⟩, ⟨⟨true,582807⟩,⟨true,579850⟩⟩,
        ⟨⟨false,62705⟩,⟨false,63472⟩⟩, ⟨⟨true,7165⟩,⟨true,6651⟩⟩,
        ⟨⟨false,569⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6370701417008⟩,⟨false,6372302504135⟩⟩, [
        ⟨⟨false,6346457123732⟩,⟨false,6348077287657⟩⟩,
        ⟨⟨true,509975896148⟩,⟨true,509463243608⟩⟩,
        ⟨⟨false,48310130512⟩,⟨false,48385081768⟩⟩, ⟨⟨true,4769929628⟩,⟨true,4759893782⟩⟩,
        ⟨⟨false,486098533⟩,⟨false,487391615⟩⟩, ⟨⟨true,50842835⟩,⟨true,50679318⟩⟩,
        ⟨⟨false,5372291⟩,⟨false,5393055⟩⟩, ⟨⟨true,579386⟩,⟨true,576388⟩⟩,
        ⟨⟨false,62312⟩,⟨false,63123⟩⟩, ⟨⟨true,7142⟩,⟨true,6578⟩⟩,
        ⟨⟨false,549⟩,⟨false,1085⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6370701417008⟩,⟨false,6372302504135⟩⟩,
        ⟨⟨true,512364575959⟩,⟨true,511852187658⟩⟩,
        ⟨⟨false,48554114614⟩,⟨false,48629190651⟩⟩, ⟨⟨true,4795396680⟩,⟨true,4785332521⟩⟩,
        ⟨⟨false,488795410⟩,⟨false,490093086⟩⟩, ⟨⟨true,51132965⟩,⟨true,50968791⟩⟩,
        ⟨⟨false,5403674⟩,⟨false,5424531⟩⟩, ⟨⟨true,582823⟩,⟨true,579818⟩⟩,
        ⟨⟨false,62689⟩,⟨false,63504⟩⟩, ⟨⟨true,7181⟩,⟨true,6619⟩⟩,
        ⟨⟨false,553⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6405692289334⟩,⟨false,6407300086193⟩⟩, [
        ⟨⟨false,6381401476559⟩,⟨false,6383028443191⟩⟩,
        ⟨⟨true,508181821715⟩,⟨true,507666968232⟩⟩,
        ⟨⟨false,48402906684⟩,⟨false,48478070605⟩⟩, ⟨⟨true,4765097315⟩,⟨true,4755045521⟩⟩,
        ⟨⟨false,486351984⟩,⟨false,487646200⟩⟩, ⟨⟨true,50829472⟩,⟨true,50665835⟩⟩,
        ⟨⟨false,5372978⟩,⟨false,5393797⟩⟩, ⟨⟨true,579371⟩,⟨true,576325⟩⟩,
        ⟨⟨false,62296⟩,⟨false,63155⟩⟩, ⟨⟨true,7158⟩,⟨true,6546⟩⟩,
        ⟨⟨false,533⟩,⟨false,1117⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6405692289334⟩,⟨false,6407300086193⟩⟩,
        ⟨⟨true,510568078633⟩,⟨true,510053491539⟩⟩,
        ⟨⟨false,48647017878⟩,⟨false,48722306591⟩⟩, ⟨⟨true,4790557655⟩,⟨true,4780477542⟩⟩,
        ⟨⟨false,489049218⟩,⟨false,490348029⟩⟩, ⟨⟨true,51119583⟩,⟨true,50955290⟩⟩,
        ⟨⟨false,5404362⟩,⟨false,5425274⟩⟩, ⟨⟨true,582808⟩,⟨true,579755⟩⟩,
        ⟨⟨false,62673⟩,⟨false,63536⟩⟩, ⟨⟨true,7197⟩,⟨true,6587⟩⟩,
        ⟨⟨false,537⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6428885393859⟩,⟨false,6430498639418⟩⟩, [
        ⟨⟨false,6404542871298⟩,⟨false,6406175362795⟩⟩,
        ⟨⟨true,506640281183⟩,⟨true,506123872290⟩⟩,
        ⟨⟨false,48506037657⟩,⟨false,48581392086⟩⟩, ⟨⟨true,4758167721⟩,⟨true,4748097553⟩⟩,
        ⟨⟨false,486819585⟩,⟨false,488115441⟩⟩, ⟨⟨true,50797806⟩,⟨true,50633988⟩⟩,
        ⟨⟨false,5375109⟩,⟨false,5395987⟩⟩, ⟨⟨true,579249⟩,⟨true,576154⟩⟩,
        ⟨⟨false,62282⟩,⟨false,63189⟩⟩, ⟨⟨true,7174⟩,⟨true,6514⟩⟩,
        ⟨⟨false,517⟩,⟨false,1149⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6428885393859⟩,⟨false,6430498639418⟩⟩,
        ⟨⟨true,509023063702⟩,⟨true,508506923277⟩⟩,
        ⟨⟨false,48750383310⟩,⟨false,48825862572⟩⟩, ⟨⟨true,4783612172⟩,⟨true,4773513670⟩⟩,
        ⟨⟨false,489517903⟩,⟨false,490818354⟩⟩, ⟨⟨true,51087843⟩,⟨true,50923370⟩⟩,
        ⟨⟨false,5406500⟩,⟨false,5427471⟩⟩, ⟨⟨true,582685⟩,⟨true,579584⟩⟩,
        ⟨⟨false,62659⟩,⟨false,63570⟩⟩, ⟨⟨true,7213⟩,⟨true,6555⟩⟩,
        ⟨⟨false,521⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6444130898394⟩,⟨false,6445748388465⟩⟩, [
        ⟨⟨false,6419737051415⟩,⟨false,6421373844959⟩⟩,
        ⟨⟨true,505395100867⟩,⟨true,504877576687⟩⟩,
        ⟨⟨false,48608373502⟩,⟨false,48683889344⟩⟩, ⟨⟨true,4749732798⟩,⟨true,4739643696⟩⟩,
        ⟨⟨false,487516823⟩,⟨false,488814720⟩⟩, ⟨⟨true,50740028⟩,⟨true,50575958⟩⟩,
        ⟨⟨false,5379891⟩,⟨false,5400834⟩⟩, ⟨⟨true,578872⟩,⟨true,575728⟩⟩,
        ⟨⟨false,62292⟩,⟨false,63247⟩⟩, ⟨⟨true,7190⟩,⟨true,6482⟩⟩,
        ⟨⟨false,501⟩,⟨false,1181⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6444130898394⟩,⟨false,6445748388465⟩⟩,
        ⟨⟨true,507773652965⟩,⟨true,507256399215⟩⟩,
        ⟨⟨false,48853068843⟩,⟨false,48928709603⟩⟩, ⟨⟨true,4775148260⟩,⟨true,4765030796⟩⟩,
        ⟨⟨false,490217549⟩,⟨false,491520045⟩⟩, ⟨⟨true,51029866⟩,⟨true,50865142⟩⟩,
        ⟨⟨false,5411296⟩,⟨false,5432336⟩⟩, ⟨⟨true,582308⟩,⟨true,579157⟩⟩,
        ⟨⟨false,62669⟩,⟨false,63628⟩⟩, ⟨⟨true,7229⟩,⟨true,6523⟩⟩,
        ⟨⟨false,505⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6454069001935⟩,⟨false,6455689694137⟩⟩, [
        ⟨⟨false,6429628023309⟩,⟨false,6431268059677⟩⟩,
        ⟨⟨true,504432202164⟩,⟨true,503913865589⟩⟩,
        ⟨⟨false,48702304708⟩,⟨false,48777952374⟩⟩, ⟨⟨true,4740550864⟩,⟨true,4730443617⟩⟩,
        ⟨⟨false,488416227⟩,⟨false,489716416⟩⟩, ⟨⟨true,50651766⟩,⟨true,50487382⟩⟩,
        ⟨⟨false,5388550⟩,⟨false,5409572⟩⟩, ⟨⟨true,578041⟩,⟨true,574845⟩⟩,
        ⟨⟨false,62353⟩,⟨false,63356⟩⟩, ⟨⟨true,7206⟩,⟨true,6450⟩⟩,
        ⟨⟨false,485⟩,⟨false,1213⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6454069001935⟩,⟨false,6455689694137⟩⟩,
        ⟨⟨true,506806146962⟩,⟨true,506288082272⟩⟩,
        ⟨⟨false,48947451349⟩,⟨false,49023224060⟩⟩, ⟨⟨true,4765922027⟩,⟨true,4755786381⟩⟩,
        ⟨⟨false,491121310⟩,⟨false,492426104⟩⟩, ⟨⟨true,50941177⟩,⟨true,50776135⟩⟩,
        ⟨⟨false,5419998⟩,⟨false,5441118⟩⟩, ⟨⟨true,581474⟩,⟨true,578269⟩⟩,
        ⟨⟨false,62730⟩,⟨false,63737⟩⟩, ⟨⟨true,7245⟩,⟨true,6491⟩⟩,
        ⟨⟨false,489⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6460493571439⟩,⟨false,6462116617066⟩⟩, [
        ⟨⟨false,6436011736799⟩,⟨false,6437654153677⟩⟩,
        ⟨⟨true,503712029195⟩,⟨true,503193103190⟩⟩,
        ⟨⟨false,48783675534⟩,⟨false,48859427920⟩⟩, ⟨⟨true,4731342810⟩,⟨true,4721219094⟩⟩,
        ⟨⟨false,489459833⟩,⟨false,490762432⟩⟩, ⟨⟨true,50533322⟩,⟨true,50368569⟩⟩,
        ⟨⟨false,5401993⟩,⟨false,5423107⟩⟩, ⟨⟨true,576533⟩,⟨true,573279⟩⟩,
        ⟨⟨false,62503⟩,⟨false,63554⟩⟩, ⟨⟨true,7210⟩,⟨true,6406⟩⟩,
        ⟨⟨false,469⟩,⟨false,1245⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6460493571439⟩,⟨false,6462116617066⟩⟩,
        ⟨⟨true,506081350539⟩,⟨true,505562697318⟩⟩,
        ⟨⟨false,49029346187⟩,⟨false,49105223789⟩⟩, ⟨⟨true,4756654488⟩,⟨true,4746502328⟩⟩,
        ⟨⟨false,492171681⟩,⟨false,493478892⟩⟩, ⟨⟨true,50821963⟩,⟨true,50656547⟩⟩,
        ⟨⟨false,5433530⟩,⟨false,5454741⟩⟩, ⟨⟨true,579954⟩,⟨true,576697⟩⟩,
        ⟨⟨false,62882⟩,⟨false,63939⟩⟩, ⟨⟨true,7249⟩,⟨true,6447⟩⟩,
        ⟨⟨false,473⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4989323154284⟩,⟨false,4995330570660⟩⟩, [
        ⟨⟨false,4960418861114⟩,⟨false,4966431536236⟩⟩,
        ⟨⟨true,535020988550⟩,⟨true,533958020124⟩⟩,
        ⟨⟨false,57554835454⟩,⟨false,57714835063⟩⟩, ⟨⟨true,6234313236⟩,⟨true,6212074573⟩⟩,
        ⟨⟨false,671374731⟩,⟨false,674322573⟩⟩, ⟨⟨true,73032701⟩,⟨true,72653956⟩⟩,
        ⟨⟨false,7872459⟩,⟨false,7920090⟩⟩, ⟨⟨true,860010⟩,⟨true,854091⟩⟩,
        ⟨⟨false,92760⟩,⟨false,93518⟩⟩, ⟨⟨true,10200⟩,⟨true,10068⟩⟩,
        ⟨⟨false,1073⟩,⟨false,1137⟩⟩, ⟨⟨true,149⟩,⟨true,93⟩⟩], [
        ⟨⟨false,4989323154284⟩,⟨false,4995330570660⟩⟩,
        ⟨⟨true,538142665788⟩,⟨true,537077774656⟩⟩,
        ⟨⟨false,57892007850⟩,⟨false,58052487968⟩⟩, ⟨⟨true,6270883104⟩,⟨true,6248562540⟩⟩,
        ⟨⟨false,675328444⟩,⟨false,678288440⟩⟩, ⟨⟨true,73463335⟩,⟨true,73082911⟩⟩,
        ⟨⟨false,7919057⟩,⟨false,7966911⟩⟩, ⟨⟨true,865107⟩,⟨true,859158⟩⟩,
        ⟨⟨false,93312⟩,⟨false,94075⟩⟩, ⟨⟨true,10259⟩,⟨true,10128⟩⟩,
        ⟨⟨false,1079⟩,⟨false,1141⟩⟩, ⟨⟨true,149⟩,⟨true,93⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8168459795646⟩,⟨false,8177821846277⟩⟩, [
        ⟨⟨false,8125556421146⟩,⟨false,8134929876853⟩⟩,
        ⟨⟨true,832440134906⟩,⟨true,830810240834⟩⟩,
        ⟨⟨false,85446108179⟩,⟨false,85683409801⟩⟩, ⟨⟨true,8869116703⟩,⟨true,8837303158⟩⟩,
        ⟨⟨false,918903468⟩,⟨false,922974390⟩⟩, ⟨⟨true,96539228⟩,⟨true,96033239⟩⟩,
        ⟨⟨false,10084370⟩,⟨false,10146102⟩⟩, ⟨⟨true,1071174⟩,⟨true,1063691⟩⟩,
        ⟨⟨false,112640⟩,⟨false,113597⟩⟩, ⟨⟨true,12134⟩,⟨true,11934⟩⟩,
        ⟨⟨false,1229⟩,⟨false,1346⟩⟩, ⟨⟨true,192⟩,⟨true,84⟩⟩], [
        ⟨⟨false,8168459795646⟩,⟨false,8177821846277⟩⟩,
        ⟨⟨true,836880039679⟩,⟨true,835247649546⟩⟩,
        ⟨⟨false,85907521057⟩,⟨false,86145467556⟩⟩, ⟨⟨true,8917447383⟩,⟨true,8885525827⟩⟩,
        ⟨⟨false,923967418⟩,⟨false,928053977⟩⟩, ⟨⟨true,97075506⟩,⟨true,96567410⟩⟩,
        ⟨⟨false,10140954⟩,⟨false,10202965⟩⟩, ⟨⟨true,1077226⟩,⟨true,1069707⟩⟩,
        ⟨⟨false,113284⟩,⟨false,114244⟩⟩, ⟨⟨true,12201⟩,⟨true,12002⟩⟩,
        ⟨⟨false,1235⟩,⟨false,1350⟩⟩, ⟨⟨true,192⟩,⟨true,84⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10177502132306⟩,⟨false,10188685215778⟩⟩, [
        ⟨⟨false,10128176180712⟩,⟨false,10139375402228⟩⟩,
        ⟨⟨true,992651574284⟩,⟨true,990724937032⟩⟩,
        ⟨⟨false,98247767744⟩,⟨false,98521145409⟩⟩, ⟨⟨true,9900361908⟩,⟨true,9864645221⟩⟩,
        ⟨⟨false,1001548131⟩,⟨false,1006015724⟩⟩, ⟨⟨true,103242148⟩,⟨true,102697351⟩⟩,
        ⟨⟨false,10622965⟩,⟨false,10688422⟩⟩, ⟨⟨true,1115166⟩,⟨true,1107307⟩⟩,
        ⟨⟨false,116159⟩,⟨false,117192⟩⟩, ⟨⟨true,12448⟩,⟨true,12198⟩⟩,
        ⟨⟨false,1227⟩,⟨false,1393⟩⟩, ⟨⟨true,224⟩,⟨true,68⟩⟩], [
        ⟨⟨false,10177502132306⟩,⟨false,10188685215778⟩⟩,
        ⟨⟨true,997607024198⟩,⟨true,995677765362⟩⟩,
        ⟨⟨false,98750643902⟩,⟨false,99024717953⟩⟩, ⟨⟨true,9952043595⟩,⟨true,9916211342⟩⟩,
        ⟨⟨false,1006882306⟩,⟨false,1011366434⟩⟩, ⟨⟨true,103800415⟩,⟨true,103253410⟩⟩,
        ⟨⟨false,10681325⟩,⟨false,10747071⟩⟩, ⟨⟨true,1121364⟩,⟨true,1113463⟩⟩,
        ⟨⟨false,116815⟩,⟨false,117851⟩⟩, ⟨⟨true,12516⟩,⟨true,12267⟩⟩,
        ⟨⟨false,1233⟩,⟨false,1399⟩⟩, ⟨⟨true,224⟩,⟨true,68⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11436663281801⟩,⟨false,11448800432541⟩⟩, [
        ⟨⟨false,11384595537048⟩,⟨false,11396751860808⟩⟩,
        ⟨⟨true,1075524324586⟩,⟨true,1073444792993⟩⟩,
        ⟨⟨false,103714176150⟩,⟨false,104003740581⟩⟩,
        ⟨⟨true,10264406246⟩,⟨true,10227202877⟩⟩, ⟨⟨false,1025680189⟩,⟨false,1030274904⟩⟩,
        ⟨⟨true,104864371⟩,⟨true,104309127⟩⟩, ⟨⟨false,10730961⟩,⟨false,10797278⟩⟩,
        ⟨⟨true,1122513⟩,⟨true,1114548⟩⟩, ⟨⟨false,116624⟩,⟨false,117710⟩⟩,
        ⟨⟨true,12506⟩,⟨true,12206⟩⟩, ⟨⟨false,1211⟩,⟨false,1425⟩⟩, ⟨⟨true,256⟩,⟨true,52⟩⟩], [
        ⟨⟨false,11436663281801⟩,⟨false,11448800432541⟩⟩,
        ⟨⟨true,1080661630024⟩,⟨true,1078579470721⟩⟩,
        ⟨⟨false,104229156383⟩,⟨false,104519431728⟩⟩,
        ⟨⟨true,10316898310⟩,⟨true,10279577439⟩⟩, ⟨⟨false,1031068534⟩,⟨false,1035679989⟩⟩,
        ⟨⟨true,105426296⟩,⟨true,104868829⟩⟩, ⟨⟨false,10789569⟩,⟨false,10856174⟩⟩,
        ⟨⟨true,1128727⟩,⟨true,1120718⟩⟩, ⟨⟨false,117282⟩,⟨false,118370⟩⟩,
        ⟨⟨true,12574⟩,⟨true,12275⟩⟩, ⟨⟨false,1217⟩,⟨false,1431⟩⟩, ⟨⟨true,256⟩,⟨true,52⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12219346232303⟩,⟨false,12231960075961⟩⟩, [
        ⟨⟨false,12166222447771⟩,⟨false,12178857147399⟩⟩,
        ⟨⟨true,1116046131920⟩,⟨true,1113888939499⟩⟩,
        ⟨⟨false,105819676602⟩,⟨false,106116122495⟩⟩,
        ⟨⟨true,10375179169⟩,⟨true,10337462320⟩⟩, ⟨⟨false,1031487019⟩,⟨false,1036117113⟩⟩,
        ⟨⟨true,105174196⟩,⟨true,104616591⟩⟩, ⟨⟨false,10747311⟩,⟨false,10813807⟩⟩,
        ⟨⟨true,1123420⟩,⟨true,1115400⟩⟩, ⟨⟨false,116647⟩,⟨false,117781⟩⟩,
        ⟨⟨true,12538⟩,⟨true,12190⟩⟩, ⟨⟨false,1195⟩,⟨false,1457⟩⟩, ⟨⟨true,288⟩,⟨true,36⟩⟩], [
        ⟨⟨false,12219346232303⟩,⟨false,12231960075961⟩⟩,
        ⟨⟨true,1121238728453⟩,⟨true,1119078919282⟩⟩,
        ⟨⟨false,106337569338⟩,⟨false,106634729742⟩⟩,
        ⟨⟨true,10427825878⟩,⟨true,10389991102⟩⟩, ⟨⟨false,1036883575⟩,⟨false,1041530439⟩⟩,
        ⟨⟨true,105736560⟩,⟨true,105176734⟩⟩, ⟨⟨false,10805942⟩,⟨false,10872728⟩⟩,
        ⟨⟨true,1129638⟩,⟨true,1121571⟩⟩, ⟨⟨false,117305⟩,⟨false,118441⟩⟩,
        ⟨⟨true,12606⟩,⟨true,12259⟩⟩, ⟨⟨false,1201⟩,⟨false,1463⟩⟩, ⟨⟨true,288⟩,⟨true,36⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12701852281141⟩,⟨false,12714688302364⟩⟩, [
        ⟨⟨false,12648383016198⟩,⟨false,12661240694520⟩⟩,
        ⟨⟨true,1134200205166⟩,⟨true,1132003871573⟩⟩,
        ⟨⟨false,106508227215⟩,⟨false,106807376228⟩⟩,
        ⟨⟨true,10401793608⟩,⟨true,10363924354⟩⟩, ⟨⟨false,1032514528⟩,⟨false,1037152527⟩⟩,
        ⟨⟨true,105214883⟩,⟨true,104656855⟩⟩, ⟨⟨false,10748881⟩,⟨false,10815441⟩⟩,
        ⟨⟨true,1123508⟩,⟨true,1115439⟩⟩, ⟨⟨false,116631⟩,⟨false,117813⟩⟩,
        ⟨⟨true,12570⟩,⟨true,12174⟩⟩, ⟨⟨false,1179⟩,⟨false,1489⟩⟩, ⟨⟨true,320⟩,⟨true,20⟩⟩], [
        ⟨⟨false,12701852281141⟩,⟨false,12714688302364⟩⟩,
        ⟨⟨true,1139406072790⟩,⟨true,1137207128542⟩⟩,
        ⟨⟨false,107026635502⟩,⟨false,107326499780⟩⟩,
        ⟨⟨true,10454460593⟩,⟨true,10416473349⟩⟩, ⟨⟨false,1037911884⟩,⟨false,1042566656⟩⟩,
        ⟨⟨true,105777277⟩,⟨true,105217034⟩⟩, ⟨⟨false,10807512⟩,⟨false,10874362⟩⟩,
        ⟨⟨true,1129726⟩,⟨true,1121610⟩⟩, ⟨⟨false,117289⟩,⟨false,118473⟩⟩,
        ⟨⟨true,12638⟩,⟨true,12243⟩⟩, ⟨⟨false,1185⟩,⟨false,1495⟩⟩, ⟨⟨true,320⟩,⟨true,20⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12996859049673⟩,⟨false,13009787097862⟩⟩, [
        ⟨⟨false,12943306744976⟩,⟨false,12956256754098⟩⟩,
        ⟨⟨true,1141097181489⟩,⟨true,1138881034481⟩⟩,
        ⟨⟨false,106673516846⟩,⟨false,106973586295⟩⟩,
        ⟨⟨true,10405908220⟩,⟨true,10368004752⟩⟩, ⟨⟨false,1032617597⟩,⟨false,1037256793⟩⟩,
        ⟨⟨true,105217599⟩,⟨true,104659491⟩⟩, ⟨⟨false,10748926⟩,⟨false,10815535⟩⟩,
        ⟨⟨true,1123540⟩,⟨true,1115423⟩⟩, ⟨⟨false,116615⟩,⟨false,117845⟩⟩,
        ⟨⟨true,12602⟩,⟨true,12158⟩⟩, ⟨⟨false,1163⟩,⟨false,1521⟩⟩, ⟨⟨true,352⟩,⟨true,4⟩⟩], [
        ⟨⟨false,12996859049673⟩,⟨false,13009787097862⟩⟩,
        ⟨⟨true,1146305097461⟩,⟨true,1144086341253⟩⟩,
        ⟨⟨false,107191976914⟩,⟨false,107492761751⟩⟩,
        ⟨⟨true,10458576547⟩,⟨true,10420555080⟩⟩, ⟨⟨false,1038014985⟩,⟨false,1042670954⟩⟩,
        ⟨⟨true,105779993⟩,⟨true,105219670⟩⟩, ⟨⟨false,10807557⟩,⟨false,10874456⟩⟩,
        ⟨⟨true,1129758⟩,⟨true,1121594⟩⟩, ⟨⟨false,117273⟩,⟨false,118505⟩⟩,
        ⟨⟨true,12670⟩,⟨true,12227⟩⟩, ⟨⟨false,1169⟩,⟨false,1527⟩⟩, ⟨⟨true,352⟩,⟨true,4⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13175743885701⟩,⟨false,13188701181243⟩⟩, [
        ⟨⟨false,13122182761984⟩,⟨false,13135162081117⟩⟩,
        ⟨⟨true,1142715229657⟩,⟨true,1140488816266⟩⟩,
        ⟨⟨false,106690986467⟩,⟨false,106991266163⟩⟩,
        ⟨⟨true,10406121032⟩,⟨true,10368213789⟩⟩, ⟨⟨false,1032620223⟩,⟨false,1037259519⟩⟩,
        ⟨⟨true,105217662⟩,⟨true,104659505⟩⟩, ⟨⟨false,10748910⟩,⟨false,10815567⟩⟩,
        ⟨⟨true,1123572⟩,⟨true,1115407⟩⟩, ⟨⟨false,116599⟩,⟨false,117877⟩⟩,
        ⟨⟨true,12634⟩,⟨true,12142⟩⟩, ⟨⟨false,1147⟩,⟨false,1553⟩⟩, ⟨⟨true,384⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13175743885701⟩,⟨false,13188701181243⟩⟩,
        ⟨⟨true,1147923251091⟩,⟨true,1145694228500⟩⟩,
        ⟨⟨false,107209447871⟩,⟨false,107510442959⟩⟩,
        ⟨⟨true,10458789379⟩,⟨true,10420764130⟩⟩, ⟨⟨false,1038017611⟩,⟨false,1042673681⟩⟩,
        ⟨⟨true,105780056⟩,⟨true,105219684⟩⟩, ⟨⟨false,10807541⟩,⟨false,10874488⟩⟩,
        ⟨⟨true,1129790⟩,⟨true,1121578⟩⟩, ⟨⟨false,117257⟩,⟨false,118537⟩⟩,
        ⟨⟨true,12702⟩,⟨true,12211⟩⟩, ⟨⟨false,1153⟩,⟨false,1559⟩⟩, ⟨⟨true,384⟩,⟨false,12⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13283315379872⟩,⟨false,13296289262857⟩⟩, [
        ⟨⟨false,13229751756889⟩,⟨false,13242747689505⟩⟩,
        ⟨⟨true,1142137960538⟩,⟨true,1139905563728⟩⟩,
        ⟨⟨false,106695922875⟩,⟨false,106996274536⟩⟩,
        ⟨⟨true,10406073469⟩,⟨true,10368165206⟩⟩, ⟨⟨false,1032620697⟩,⟨false,1037260050⟩⟩,
        ⟨⟨true,105217677⟩,⟨true,104659472⟩⟩, ⟨⟨false,10748894⟩,⟨false,10815599⟩⟩,
        ⟨⟨true,1123589⟩,⟨true,1115376⟩⟩, ⟨⟨false,116583⟩,⟨false,117909⟩⟩,
        ⟨⟨true,12651⟩,⟨true,12111⟩⟩, ⟨⟨false,1131⟩,⟨false,1585⟩⟩, ⟨⟨true,401⟩,⟨false,43⟩⟩], [
        ⟨⟨false,13283315379872⟩,⟨false,13296289262857⟩⟩,
        ⟨⟨true,1147345957825⟩,⟨true,1145110952036⟩⟩,
        ⟨⟨false,107214384531⟩,⟨false,107515451583⟩⟩,
        ⟨⟨true,10458741813⟩,⟨true,10420715544⟩⟩, ⟨⟨false,1038018085⟩,⟨false,1042674212⟩⟩,
        ⟨⟨true,105780071⟩,⟨true,105219651⟩⟩, ⟨⟨false,10807525⟩,⟨false,10874520⟩⟩,
        ⟨⟨true,1129807⟩,⟨true,1121547⟩⟩, ⟨⟨false,117241⟩,⟨false,118569⟩⟩,
        ⟨⟨true,12719⟩,⟨true,12180⟩⟩, ⟨⟨false,1137⟩,⟨false,1591⟩⟩, ⟨⟨true,401⟩,⟨false,43⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13347465407264⟩,⟨false,13360459330550⟩⟩, [
        ⟨⟨false,13293888516005⟩,⟨false,13306904556849⟩⟩,
        ⟨⟨true,1140864638242⟩,⟨true,1138628220507⟩⟩,
        ⟨⟨false,106722313765⟩,⟨false,107022814557⟩⟩,
        ⟨⟨true,10405504708⟩,⟨true,10367591658⟩⟩, ⟨⟨false,1032633365⟩,⟨false,1037272896⟩⟩,
        ⟨⟨true,105217409⟩,⟨true,104659153⟩⟩, ⟨⟨false,10748880⟩,⟨false,10815633⟩⟩,
        ⟨⟨true,1123605⟩,⟨true,1115344⟩⟩, ⟨⟨false,116567⟩,⟨false,117941⟩⟩,
        ⟨⟨true,12667⟩,⟨true,12079⟩⟩, ⟨⟨false,1115⟩,⟨false,1617⟩⟩, ⟨⟨true,417⟩,⟨false,75⟩⟩], [
        ⟨⟨false,13347465407264⟩,⟨false,13360459330550⟩⟩,
        ⟨⟨true,1146072349536⟩,⟨true,1143833323584⟩⟩,
        ⟨⟨false,107240781802⟩,⟨false,107541997981⟩⟩,
        ⟨⟨true,10458172906⟩,⟨true,10420141848⟩⟩, ⟨⟨false,1038030757⟩,⟨false,1042687063⟩⟩,
        ⟨⟨true,105779803⟩,⟨true,105219332⟩⟩, ⟨⟨false,10807511⟩,⟨false,10874554⟩⟩,
        ⟨⟨true,1129823⟩,⟨true,1121515⟩⟩, ⟨⟨false,117225⟩,⟨false,118601⟩⟩,
        ⟨⟨true,12735⟩,⟨true,12148⟩⟩, ⟨⟨false,1121⟩,⟨false,1623⟩⟩, ⟨⟨true,417⟩,⟨false,75⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13385406328603⟩,⟨false,13398418274309⟩⟩, [
        ⟨⟨false,13331806562865⟩,⟨false,13344840696110⟩⟩,
        ⟨⟨true,1139559611034⟩,⟨true,1137320374276⟩⟩,
        ⟨⟨false,106767890054⟩,⟨false,107068567175⟩⟩,
        ⟨⟨true,10403889995⟩,⟨true,10365968082⟩⟩, ⟨⟨false,1032691344⟩,⟨false,1037331331⟩⟩,
        ⟨⟨true,105215322⟩,⟨true,104656999⟩⟩, ⟨⟨false,10748934⟩,⟨false,10815736⟩⟩,
        ⟨⟨true,1123621⟩,⟨true,1115312⟩⟩, ⟨⟨false,116551⟩,⟨false,117973⟩⟩,
        ⟨⟨true,12683⟩,⟨true,12047⟩⟩, ⟨⟨false,1099⟩,⟨false,1649⟩⟩, ⟨⟨true,433⟩,⟨false,107⟩⟩], [
        ⟨⟨false,13385406328603⟩,⟨false,13398418274309⟩⟩,
        ⟨⟨true,1144766511972⟩,⟨true,1142524668043⟩⟩,
        ⟨⟨false,107286387201⟩,⟨false,107587779719⟩⟩,
        ⟨⟨true,10456557132⟩,⟨true,10418517212⟩⟩, ⟨⟨false,1038088778⟩,⟨false,1042745538⟩⟩,
        ⟨⟨true,105777714⟩,⟨true,105217177⟩⟩, ⟨⟨false,10807565⟩,⟨false,10874657⟩⟩,
        ⟨⟨true,1129839⟩,⟨true,1121483⟩⟩, ⟨⟨false,117209⟩,⟨false,118633⟩⟩,
        ⟨⟨true,12751⟩,⟨true,12116⟩⟩, ⟨⟨false,1105⟩,⟨false,1655⟩⟩, ⟨⟨true,433⟩,⟨false,107⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13407661466016⟩,⟨false,13420687700575⟩⟩, [
        ⟨⟨false,13354034671291⟩,⟨false,13367083148597⟩⟩,
        ⟨⟨true,1138469158367⟩,⟨true,1136227902868⟩⟩,
        ⟨⟨false,106821773689⟩,⟨false,107122621698⟩⟩,
        ⟨⟨true,10401207921⟩,⟨true,10363274104⟩⟩, ⟨⟨false,1032825788⟩,⟨false,1037466576⟩⟩,
        ⟨⟨true,105208557⟩,⟨true,104650139⟩⟩, ⟨⟨false,10749253⟩,⟨false,10816109⟩⟩,
        ⟨⟨true,1123629⟩,⟨true,1115271⟩⟩, ⟨⟨false,116535⟩,⟨false,118005⟩⟩,
        ⟨⟨true,12699⟩,⟨true,12015⟩⟩, ⟨⟨false,1083⟩,⟨false,1681⟩⟩, ⟨⟨true,449⟩,⟨false,139⟩⟩], [
        ⟨⟨false,13407661466016⟩,⟨false,13420687700575⟩⟩,
        ⟨⟨true,1143674713988⟩,⟨true,1141430852228⟩⟩,
        ⟨⟨false,107340338283⟩,⟨false,107641901728⟩⟩,
        ⟨⟨true,10453871652⟩,⟨true,10415819821⟩⟩, ⟨⟨false,1038223394⟩,⟨false,1042880956⟩⟩,
        ⟨⟨true,105770941⟩,⟨true,105210311⟩⟩, ⟨⟨false,10807884⟩,⟨false,10875033⟩⟩,
        ⟨⟨true,1129847⟩,⟨true,1121442⟩⟩, ⟨⟨false,117193⟩,⟨false,118665⟩⟩,
        ⟨⟨true,12767⟩,⟨true,12084⟩⟩, ⟨⟨false,1089⟩,⟨false,1687⟩⟩, ⟨⟨true,449⟩,⟨false,139⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13420608314542⟩,⟨false,13433645081404⟩⟩, [
        ⟨⟨false,13366955049056⟩,⟨false,13380014095538⟩⟩,
        ⟨⟨true,1137645189283⟩,⟨true,1135402461749⟩⟩,
        ⟨⟨false,106874548026⟩,⟨false,107175546714⟩⟩,
        ⟨⟨true,10397812977⟩,⟨true,10359865851⟩⟩, ⟨⟨false,1033045121⟩,⟨false,1037687027⟩⟩,
        ⟨⟨true,105194347⟩,⟨true,104635797⟩⟩, ⟨⟨false,10750155⟩,⟨false,10817068⟩⟩,
        ⟨⟨true,1123592⟩,⟨true,1115186⟩⟩, ⟨⟨false,116519⟩,⟨false,118037⟩⟩,
        ⟨⟨true,12715⟩,⟨true,11983⟩⟩, ⟨⟨false,1067⟩,⟨false,1713⟩⟩, ⟨⟨true,465⟩,⟨false,171⟩⟩], [
        ⟨⟨false,13420608314542⟩,⟨false,13433645081404⟩⟩,
        ⟨⟨true,1142849042011⟩,⟨true,1140603708837⟩⟩,
        ⟨⟨false,107393222642⟩,⟨false,107694936847⟩⟩,
        ⟨⟨true,10450469569⟩,⟨true,10412404417⟩⟩, ⟨⟨false,1038443193⟩,⟨false,1043101873⟩⟩,
        ⟨⟨true,105756701⟩,⟨true,105195938⟩⟩, ⟨⟨false,10808789⟩,⟨false,10875995⟩⟩,
        ⟨⟨true,1129810⟩,⟨true,1121357⟩⟩, ⟨⟨false,117177⟩,⟨false,118697⟩⟩,
        ⟨⟨true,12783⟩,⟨true,12052⟩⟩, ⟨⟨false,1073⟩,⟨false,1719⟩⟩, ⟨⟨true,465⟩,⟨false,171⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13428078118977⟩,⟨false,13441122276346⟩⟩, [
        ⟨⟨false,13374401728201⟩,⟨false,13387468186242⟩⟩,
        ⟨⟨true,1137060157103⟩,⟨true,1134816358746⟩⟩,
        ⟨⟨false,106920642557⟩,⟨false,107221766500⟩⟩,
        ⟨⟨true,10394170679⟩,⟨true,10356210268⟩⟩, ⟨⟨false,1033333757⟩,⟨false,1037977004⟩⟩,
        ⟨⟨true,105171430⟩,⟨true,104612710⟩⟩, ⟨⟨false,10751959⟩,⟨false,10818931⟩⟩,
        ⟨⟨true,1123469⟩,⟨true,1115014⟩⟩, ⟨⟨false,116505⟩,⟨false,118071⟩⟩,
        ⟨⟨true,12731⟩,⟨true,11951⟩⟩, ⟨⟨false,1051⟩,⟨false,1745⟩⟩, ⟨⟨true,481⟩,⟨false,203⟩⟩], [
        ⟨⟨false,13428078118977⟩,⟨false,13441122276346⟩⟩,
        ⟨⟨true,1142262182454⟩,⟨true,1140015778518⟩⟩,
        ⟨⟨false,107439461987⟩,⟨false,107741301585⟩⟩,
        ⟨⟨true,10446815760⟩,⟨true,10408737303⟩⟩, ⟨⟨false,1038732746⟩,⟨false,1043392771⟩⟩,
        ⟨⟨true,105733710⟩,⟨true,105172774⟩⟩, ⟨⟨false,10810601⟩,⟨false,10877864⟩⟩,
        ⟨⟨true,1129686⟩,⟨true,1121185⟩⟩, ⟨⟨false,117163⟩,⟨false,118731⟩⟩,
        ⟨⟨true,12799⟩,⟨true,12020⟩⟩, ⟨⟨false,1057⟩,⟨false,1751⟩⟩, ⟨⟨true,481⟩,⟨false,203⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13432352426586⟩,⟨false,13445401583577⟩⟩, [
        ⟨⟨false,13378657353367⟩,⟨false,13391728820816⟩⟩,
        ⟨⟨true,1136662566197⟩,⟨true,1134418003031⟩⟩,
        ⟨⟨false,106957865260⟩,⟨false,107259089320⟩⟩,
        ⟨⟨true,10390678714⟩,⟨true,10352706001⟩⟩, ⟨⟨false,1033662021⟩,⟨false,1038306719⟩⟩,
        ⟨⟨true,105140528⟩,⟨true,104581603⟩⟩, ⟨⟨false,10754854⟩,⟨false,10821892⟩⟩,
        ⟨⟨true,1123216⟩,⟨true,1114712⟩⟩, ⟨⟨false,116508⟩,⟨false,118122⟩⟩,
        ⟨⟨true,12747⟩,⟨true,11919⟩⟩, ⟨⟨false,1035⟩,⟨false,1777⟩⟩, ⟨⟨true,497⟩,⟨false,235⟩⟩], [
        ⟨⟨false,13432352426586⟩,⟨false,13445401583577⟩⟩,
        ⟨⟨true,1141862838830⟩,⟨true,1139615669644⟩⟩,
        ⟨⟨false,107476849464⟩,⟨false,107778789352⟩⟩,
        ⟨⟨true,10443308270⟩,⟨true,10405217481⟩⟩, ⟨⟨false,1039062476⟩,⟨false,1043723957⟩⟩,
        ⟨⟨true,105702668⟩,⟨true,105141530⟩⟩, ⟨⟨false,10813510⟩,⟨false,10880838⟩⟩,
        ⟨⟨true,1129433⟩,⟨true,1120881⟩⟩, ⟨⟨false,117166⟩,⟨false,118782⟩⟩,
        ⟨⟨true,12815⟩,⟨true,11988⟩⟩, ⟨⟨false,1041⟩,⟨false,1783⟩⟩, ⟨⟨true,497⟩,⟨false,235⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13434778107612⟩,⟨false,13447830550025⟩⟩, [
        ⟨⟨false,13381068790723⟩,⟨false,13394143546283⟩⟩,
        ⟨⟨true,1136401250529⟩,⟨true,1134156152527⟩⟩,
        ⟨⟨false,106986226779⟩,⟨false,107287528642⟩⟩,
        ⟨⟨true,10387595783⟩,⟨true,10349612330⟩⟩, ⟨⟨false,1033997646⟩,⟨false,1038643799⟩⟩,
        ⟨⟨true,105103952⟩,⟨true,104544800⟩⟩, ⟨⟨false,10758828⟩,⟨false,10825935⟩⟩,
        ⟨⟨true,1122804⟩,⟨true,1114248⟩⟩, ⟨⟨false,116532⟩,⟨false,118194⟩⟩,
        ⟨⟨true,12763⟩,⟨true,11887⟩⟩, ⟨⟨false,1019⟩,⟨false,1809⟩⟩, ⟨⟨true,513⟩,⟨false,267⟩⟩], [
        ⟨⟨false,13434778107612⟩,⟨false,13447830550025⟩⟩,
        ⟨⟨true,1141599974818⟩,⟨true,1139352269997⟩⟩,
        ⟨⟨false,107505379556⟩,⟨false,107807397451⟩⟩,
        ⟨⟨true,10440206958⟩,⟨true,10402105390⟩⟩, ⟨⟨false,1039400109⟩,⟨false,1044063050⟩⟩,
        ⟨⟨true,105665873⟩,⟨true,105104504⟩⟩, ⟨⟨false,10817505⟩,⟨false,10884907⟩⟩,
        ⟨⟨true,1129017⟩,⟨true,1120415⟩⟩, ⟨⟨false,117190⟩,⟨false,118854⟩⟩,
        ⟨⟨true,12831⟩,⟨true,11956⟩⟩, ⟨⟨false,1025⟩,⟨false,1815⟩⟩, ⟨⟨true,513⟩,⟨false,267⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,932621469988⟩,⟨false,942438538094⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,932621469988⟩,⟨false,942438538094⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z103B1
