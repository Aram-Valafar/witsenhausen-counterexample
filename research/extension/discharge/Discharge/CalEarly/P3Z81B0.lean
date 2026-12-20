import Discharge.CalEarly.P3Z81D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z81B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z81D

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

private def midA : Iv := ⟨⟨false,22664495750375⟩,⟨false,22666534243394⟩⟩
private def halfA : Iv := ⟨⟨false,4014460660991⟩,⟨false,4014523925229⟩⟩
private def midB : Iv := ⟨⟨false,30725505819891⟩,⟨false,30726556698520⟩⟩
private def halfB : Iv := ⟨⟨false,4045498529896⟩,⟨false,4046549408525⟩⟩
private def midDiff : Iv := ⟨⟨true,8061010069519⟩,⟨true,8060022455123⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140177076679⟩,⟨true,4140121093612⟩⟩,
    ⟨⟨false,132038711179⟩,⟨false,132039636341⟩⟩, ⟨⟨false,1178838363⟩,⟨false,1178929226⟩⟩,
    ⟨⟨true,13614526⟩,⟨true,13614396⟩⟩, ⟨⟨true,1046953⟩,⟨true,1046860⟩⟩,
    ⟨⟨false,10901⟩,⟨false,10905⟩⟩, ⟨⟨false,1360⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140122767033⟩,⟨false,4140175439115⟩⟩,
    ⟨⟨false,128436407179⟩,⟨false,128472417885⟩⟩, ⟨⟨false,1393319567⟩,⟨false,1393989844⟩⟩,
    ⟨⟨true,11286469⟩,⟨true,11273835⟩⟩, ⟨⟨true,1192608⟩,⟨true,1191337⟩⟩,
    ⟨⟨false,4204⟩,⟨false,4229⟩⟩, ⟨⟨false,1738⟩,⟨false,1747⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1835147005420⟩,⟨false,1835751011564⟩⟩, [
        ⟨⟨false,1823628903068⟩,⟨false,1824238990965⟩⟩,
        ⟨⟨true,204571142945⟩,⟨true,204402802864⟩⟩,
        ⟨⟨false,22942162849⟩,⟨false,22972509514⟩⟩, ⟨⟨true,2583265440⟩,⟨true,2578541073⟩⟩,
        ⟨⟨false,290201771⟩,⟨false,290884340⟩⟩, ⟨⟨true,32798638⟩,⟨true,32704347⟩⟩,
        ⟨⟨false,3690467⟩,⟨false,3703132⟩⟩, ⟨⟨true,418663⟩,⟨true,416972⟩⟩,
        ⟨⟨false,47159⟩,⟨false,47407⟩⟩, ⟨⟨true,5392⟩,⟨true,5321⟩⟩,
        ⟨⟨false,582⟩,⟨false,633⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1835147005420⟩,⟨false,1835751011564⟩⟩,
        ⟨⟨true,205865684977⟩,⟨true,205697368479⟩⟩,
        ⟨⟨false,23087860833⟩,⟨false,23118280593⟩⟩, ⟨⟨true,2599701980⟩,⟨true,2594960682⟩⟩,
        ⟨⟨false,292054637⟩,⟨false,292740118⟩⟩, ⟨⟨true,33008442⟩,⟨true,32913704⟩⟩,
        ⟨⟨false,3714151⟩,⟨false,3726885⟩⟩, ⟨⟨true,421354⟩,⟨true,419655⟩⟩,
        ⟨⟨false,47463⟩,⟨false,47712⟩⟩, ⟨⟨true,5430⟩,⟨true,5356⟩⟩,
        ⟨⟨false,585⟩,⟨false,637⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3170716832230⟩,⟨false,3171709643143⟩⟩, [
        ⟨⟨false,3152838882072⟩,⟨false,3153842144749⟩⟩,
        ⟨⟨true,334366035031⟩,⟨true,334086539002⟩⟩,
        ⟨⟨false,35617887459⟩,⟨false,35666382290⟩⟩, ⟨⟨true,3826987769⟩,⟨true,3819756477⟩⟩,
        ⟨⟨false,411960104⟩,⟨false,412961859⟩⟩, ⟨⟨true,44802473⟩,⟨true,44669426⟩⟩,
        ⟨⟨false,4868290⟩,⟨false,4885542⟩⟩, ⟨⟨true,535348⟩,⟨true,533101⟩⟩,
        ⟨⟨false,58608⟩,⟨false,58958⟩⟩, ⟨⟨true,6559⟩,⟨true,6431⟩⟩,
        ⟨⟨false,671⟩,⟨false,770⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3170716832230⟩,⟨false,3171709643143⟩⟩,
        ⟨⟨true,336283281138⟩,⟨true,336003869857⟩⟩,
        ⟨⟨false,35824676723⟩,⟨false,35873275434⟩⟩, ⟨⟨true,3849434465⟩,⟨true,3842179525⟩⟩,
        ⟨⟨false,414403948⟩,⟨false,415409653⟩⟩, ⟨⟨true,45070693⟩,⟨true,44937059⟩⟩,
        ⟨⟨false,4897731⟩,⟨false,4915068⟩⟩, ⟨⟨true,538613⟩,⟨true,536351⟩⟩,
        ⟨⟨false,58970⟩,⟨false,59319⟩⟩, ⟨⟨true,6602⟩,⟨true,6471⟩⟩,
        ⟨⟨false,674⟩,⟨false,774⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4134648702569⟩,⟨false,4135885528249⟩⟩, [
        ⟨⟨false,4113445696605⟩,⟨false,4114695928695⟩⟩,
        ⟨⟨true,414143843810⟩,⟨true,413791275015⟩⟩,
        ⟨⟨false,42248171789⟩,⟨false,42307238440⟩⟩, ⟨⟨true,4381189918⟩,⟨true,4372692202⟩⟩,
        ⟨⟨false,458186857⟩,⟨false,459327534⟩⟩, ⟨⟨true,48691043⟩,⟨true,48543483⟩⟩,
        ⟨⟨false,5193716⟩,⟨false,5212464⟩⟩, ⟨⟨true,562910⟩,⟨true,560489⟩⟩,
        ⟨⟨false,60900⟩,⟨false,61309⟩⟩, ⟨⟨true,6780⟩,⟨true,6603⟩⟩,
        ⟨⟨false,663⟩,⟨false,811⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4134648702569⟩,⟨false,4135885528249⟩⟩,
        ⟨⟨true,416338333544⟩,⟨true,415985902365⟩⟩,
        ⟨⟨false,42478143872⟩,⟨false,42537326576⟩⟩, ⟨⟨true,4405581925⟩,⟨true,4397058120⟩⟩,
        ⟨⟨false,460793915⟩,⟨false,461938866⟩⟩, ⟨⟨true,48973043⟩,⟨true,48824863⟩⟩,
        ⟨⟨false,5224313⟩,⟨false,5243153⟩⟩, ⟨⟨true,566273⟩,⟨true,563837⟩⟩,
        ⟨⟨false,61265⟩,⟨false,61675⟩⟩, ⟨⟨true,6824⟩,⟨true,6643⟩⟩,
        ⟨⟨false,666⟩,⟨false,815⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4824586726542⟩,⟨false,4825972042263⟩⟩, [
        ⟨⟨false,4801767199485⟩,⟨false,4803167796577⟩⟩,
        ⟨⟨true,461212714900⟩,⟨true,460812188170⟩⟩,
        ⟨⟨false,45472518967⟩,⟨false,45537541262⟩⟩, ⟨⟨true,4603717416⟩,⟨true,4594620436⟩⟩,
        ⟨⟨false,473517688⟩,⟨false,474713268⟩⟩, ⟨⟨true,49758644⟩,⟨true,49606289⟩⟩,
        ⟨⟨false,5267634⟩,⟨false,5286814⟩⟩, ⟨⟨true,568123⟩,⟨true,565628⟩⟩,
        ⟨⟨false,61238⟩,⟨false,61698⟩⟩, ⟨⟨true,6829⟩,⟨true,6604⟩⟩,
        ⟨⟨false,647⟩,⟨false,843⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4824586726542⟩,⟨false,4825972042263⟩⟩,
        ⟨⟨true,463518434951⟩,⟨true,463118079433⟩⟩,
        ⟨⟨false,45710177219⟩,⟨false,45775320035⟩⟩, ⟨⟨true,4628643071⟩,⟨true,4619519203⟩⟩,
        ⟨⟨false,476161811⟩,⟨false,477361756⟩⟩, ⟨⟨true,50043242⟩,⟨true,49890253⟩⟩,
        ⟨⟨false,5298412⟩,⟨false,5317687⟩⟩, ⟨⟨true,571501⟩,⟨true,568988⟩⟩,
        ⟨⟨false,61603⟩,⟨false,62064⟩⟩, ⟨⟨true,6873⟩,⟨true,6644⟩⟩,
        ⟨⟨false,650⟩,⟨false,847⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5314317980747⟩,⟨false,5315790148539⟩⟩, [
        ⟨⟨false,5290790188191⟩,⟨false,5292278738551⟩⟩,
        ⟨⟨true,487447146006⟩,⟨true,487015125743⟩⟩,
        ⟨⟨false,46885301971⟩,⟨false,46953521790⟩⟩, ⟨⟨true,4680610664⟩,⟨true,4671255834⟩⟩,
        ⟨⟨false,477699058⟩,⟨false,478913507⟩⟩, ⟨⟨true,49989390⟩,⟨true,49835700⟩⟩,
        ⟨⟨false,5280273⟩,⟨false,5299572⟩⟩, ⟨⟨true,568853⟩,⟨true,566306⟩⟩,
        ⟨⟨false,61253⟩,⟨false,61761⟩⟩, ⟨⟨true,6861⟩,⟨true,6588⟩⟩,
        ⟨⟨false,631⟩,⟨false,875⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5314317980747⟩,⟨false,5315790148539⟩⟩,
        ⟨⟨true,489791268469⟩,⟨true,489359436390⟩⟩,
        ⟨⟨false,47125056464⟩,⟨false,47193398295⟩⟩, ⟨⟨true,4705651553⟩,⟨true,4696269620⟩⟩,
        ⟨⟨false,480349524⟩,⟨false,481568363⟩⟩, ⟨⟨true,50274345⟩,⟨true,50120015⟩⟩,
        ⟨⟨false,5311070⟩,⟨false,5330469⟩⟩, ⟨⟨true,572233⟩,⟨true,569667⟩⟩,
        ⟨⟨false,61618⟩,⟨false,62127⟩⟩, ⟨⟨true,6905⟩,⟨true,6628⟩⟩,
        ⟨⟨false,634⟩,⟨false,879⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5659056300747⟩,⟨false,5660576565561⟩⟩, [
        ⟨⟨false,5635265531261⟩,⟨false,5636802758458⟩⟩,
        ⟨⟨true,500827721768⟩,⟨true,500374945858⟩⟩,
        ⟨⟨false,47409671636⟩,⟨false,47479481323⟩⟩, ⟨⟨true,4701522828⟩,⟨true,4692072709⟩⟩,
        ⟨⟨false,478534329⟩,⟨false,479753976⟩⟩, ⟨⟨true,50023522⟩,⟨true,49869535⟩⟩,
        ⟨⟨false,5281634⟩,⟨false,5300992⟩⟩, ⟨⟨true,568936⟩,⟨true,566338⟩⟩,
        ⟨⟨false,61237⟩,⟨false,61793⟩⟩, ⟨⟨true,6893⟩,⟨true,6572⟩⟩,
        ⟨⟨false,615⟩,⟨false,907⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5659056300747⟩,⟨false,5660576565561⟩⟩,
        ⟨⟨true,503182277469⟩,⟨true,502729696247⟩⟩,
        ⟨⟨false,47649845025⟩,⟨false,47719777148⟩⟩, ⟨⟨true,4726580744⟩,⟨true,4717103464⟩⟩,
        ⟨⟨false,481185489⟩,⟨false,482409530⟩⟩, ⟨⟨true,50308506⟩,⟨true,50153878⟩⟩,
        ⟨⟨false,5312434⟩,⟨false,5331892⟩⟩, ⟨⟨true,572316⟩,⟨true,569699⟩⟩,
        ⟨⟨false,61602⟩,⟨false,62159⟩⟩, ⟨⟨true,6937⟩,⟨true,6612⟩⟩,
        ⟨⟨false,618⟩,⟨false,911⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5899717069010⟩,⟨false,5901261817610⟩⟩, [
        ⟨⟨false,5875854992638⟩,⟨false,5877416954488⟩⟩,
        ⟨⟨true,506595308465⟩,⟨true,506128762273⟩⟩,
        ⟨⟨false,47551670117⟩,⟨false,47622161613⟩⟩, ⟨⟨true,4705152894⟩,⟨true,4695676337⟩⟩,
        ⟨⟨false,478628003⟩,⟨false,479848619⟩⟩, ⟨⟨true,50026060⟩,⟨true,49872001⟩⟩,
        ⟨⟨false,5281677⟩,⟨false,5301083⟩⟩, ⟨⟨true,568968⟩,⟨true,566322⟩⟩,
        ⟨⟨false,61221⟩,⟨false,61825⟩⟩, ⟨⟨true,6925⟩,⟨true,6556⟩⟩,
        ⟨⟨false,599⟩,⟨false,939⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5899717069010⟩,⟨false,5901261817610⟩⟩,
        ⟨⟨true,508951672148⟩,⟨true,508485322135⟩⟩,
        ⟨⟨false,47791890543⟩,⟨false,47862504572⟩⟩, ⟨⟨true,4730212064⟩,⟨true,4720708342⟩⟩,
        ⟨⟨false,481279195⟩,⟨false,482504208⟩⟩, ⟨⟨true,50311044⟩,⟨true,50156344⟩⟩,
        ⟨⟨false,5312477⟩,⟨false,5331983⟩⟩, ⟨⟨true,572348⟩,⟨true,569683⟩⟩,
        ⟨⟨false,61586⟩,⟨false,62191⟩⟩, ⟨⟨true,6969⟩,⟨true,6596⟩⟩,
        ⟨⟨false,602⟩,⟨false,943⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6066328591960⟩,⟨false,6067884003844⟩⟩, [
        ⟨⟨false,6042458186208⟩,⟨false,6044030870538⟩⟩,
        ⟨⟨true,508100612859⟩,⟨true,507624844399⟩⟩,
        ⟨⟨false,47568173676⟩,⟨false,47638855907⟩⟩, ⟨⟨true,4705357931⟩,⟨true,4695877880⟩⟩,
        ⟨⟨false,478630594⟩,⟨false,479851307⟩⟩, ⟨⟨true,50026123⟩,⟨true,49872015⟩⟩,
        ⟨⟨false,5281661⟩,⟨false,5301115⟩⟩, ⟨⟨true,569000⟩,⟨true,566306⟩⟩,
        ⟨⟨false,61205⟩,⟨false,61857⟩⟩, ⟨⟨true,6957⟩,⟨true,6540⟩⟩,
        ⟨⟨false,583⟩,⟨false,971⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6066328591960⟩,⟨false,6067884003844⟩⟩,
        ⟨⟨true,510457078182⟩,⟨true,509981505912⟩⟩,
        ⟨⟨false,47808395414⟩,⟨false,47879200195⟩⟩, ⟨⟨true,4730417119⟩,⟨true,4720909902⟩⟩,
        ⟨⟨false,481281786⟩,⟨false,482506896⟩⟩, ⟨⟨true,50311107⟩,⟨true,50156358⟩⟩,
        ⟨⟨false,5312461⟩,⟨false,5332015⟩⟩, ⟨⟨true,572380⟩,⟨true,569667⟩⟩,
        ⟨⟨false,61570⟩,⟨false,62223⟩⟩, ⟨⟨true,7001⟩,⟨true,6580⟩⟩,
        ⟨⟨false,586⟩,⟨false,975⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6180716643653⟩,⟨false,6182279334202⟩⟩, [
        ⟨⟨false,6156843099717⟩,⟨false,6158423092612⟩⟩,
        ⟨⟨true,507417899028⟩,⟨true,506935871047⟩⟩,
        ⟨⟨false,47574377968⟩,⟨false,47645144240⟩⟩, ⟨⟨true,4705294290⟩,⟨true,4695812967⟩⟩,
        ⟨⟨false,478631276⟩,⟨false,479852047⟩⟩, ⟨⟨true,50026136⟩,⟨true,49871980⟩⟩,
        ⟨⟨false,5281645⟩,⟨false,5301147⟩⟩, ⟨⟨true,569017⟩,⟨true,566275⟩⟩,
        ⟨⟨false,61189⟩,⟨false,61889⟩⟩, ⟨⟨true,6974⟩,⟨true,6509⟩⟩,
        ⟨⟨false,567⟩,⟨false,1003⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6180716643653⟩,⟨false,6182279334202⟩⟩,
        ⟨⟨true,509774332067⟩,⟨true,509292500566⟩⟩,
        ⟨⟨false,47814600060⟩,⟨false,47885488883⟩⟩, ⟨⟨true,4730353474⟩,⟨true,4720844983⟩⟩,
        ⟨⟨false,481282468⟩,⟨false,482507637⟩⟩, ⟨⟨true,50311120⟩,⟨true,50156323⟩⟩,
        ⟨⟨false,5312445⟩,⟨false,5332047⟩⟩, ⟨⟨true,572397⟩,⟨true,569636⟩⟩,
        ⟨⟨false,61554⟩,⟨false,62255⟩⟩, ⟨⟨true,7018⟩,⟨true,6549⟩⟩,
        ⟨⟨false,570⟩,⟨false,1007⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6258597562976⟩,⟨false,6260168490361⟩⟩, [
        ⟨⟨false,6234705965438⟩,⟨false,6236294277968⟩⟩,
        ⟨⟨true,505779735728⟩,⟨true,505293396362⟩⟩,
        ⟨⟨false,47610311207⟩,⟨false,47681250140⟩⟩, ⟨⟨true,4704475925⟩,⟨true,4694988579⟩⟩,
        ⟨⟨false,478650526⟩,⟨false,479871514⟩⟩, ⟨⟨true,50025694⟩,⟨true,49871487⟩⟩,
        ⟨⟨false,5281635⟩,⟨false,5301185⟩⟩, ⟨⟨true,569033⟩,⟨true,566243⟩⟩,
        ⟨⟨false,61173⟩,⟨false,61921⟩⟩, ⟨⟨true,6990⟩,⟨true,6477⟩⟩,
        ⟨⟨false,551⟩,⟨false,1035⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6258597562976⟩,⟨false,6260168490361⟩⟩,
        ⟨⟨true,508135757474⟩,⟨true,507649615683⟩⟩,
        ⟨⟨false,47850542980⟩,⟨false,47921604465⟩⟩, ⟨⟨true,4729534873⟩,⟨true,4720020362⟩⟩,
        ⟨⟨false,481301725⟩,⟨false,482527110⟩⟩, ⟨⟨true,50310678⟩,⟨true,50155829⟩⟩,
        ⟨⟨false,5312435⟩,⟨false,5332085⟩⟩, ⟨⟨true,572413⟩,⟨true,569604⟩⟩,
        ⟨⟨false,61538⟩,⟨false,62287⟩⟩, ⟨⟨true,7034⟩,⟨true,6517⟩⟩,
        ⟨⟨false,554⟩,⟨false,1039⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6311182991052⟩,⟨false,6312761711787⟩⟩, [
        ⟨⟨false,6287256396502⟩,⟨false,6288852598438⟩⟩,
        ⟨⟨true,503878675520⟩,⟨true,503389330648⟩⟩,
        ⟨⟨false,47680081370⟩,⟨false,47751226806⟩⟩, ⟨⟨true,4701879210⟩,⟨true,4692380588⟩⟩,
        ⟨⟨false,478748452⟩,⟨false,479970051⟩⟩, ⟨⟨true,50021975⟩,⟨true,49867694⟩⟩,
        ⟨⟨false,5281756⟩,⟨false,5301354⟩⟩, ⟨⟨true,569049⟩,⟨true,566211⟩⟩,
        ⟨⟨false,61157⟩,⟨false,61953⟩⟩, ⟨⟨true,7006⟩,⟨true,6445⟩⟩,
        ⟨⟨false,535⟩,⟨false,1067⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6311182991052⟩,⟨false,6312761711787⟩⟩,
        ⟨⟨true,506233394744⟩,⟨true,505744249205⟩⟩,
        ⟨⟨false,47920362280⟩,⟨false,47991630263⟩⟩, ⟨⟨true,4726936281⟩,⟨true,4717410491⟩⟩,
        ⟨⟨false,481399724⟩,⟨false,482625721⟩⟩, ⟨⟨true,50306955⟩,⟨true,50152033⟩⟩,
        ⟨⟨false,5312556⟩,⟨false,5332254⟩⟩, ⟨⟨true,572429⟩,⟨true,569572⟩⟩,
        ⟨⟨false,61522⟩,⟨false,62319⟩⟩, ⟨⟨true,7050⟩,⟨true,6485⟩⟩,
        ⟨⟨false,538⟩,⟨false,1071⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6346394423659⟩,⟨false,6347979868238⟩⟩, [
        ⟨⟨false,6322420953765⟩,⟨false,6324023968179⟩⟩,
        ⟨⟨true,502071976430⟩,⟨true,501580514480⟩⟩,
        ⟨⟨false,47773577277⟩,⟨false,47844926820⟩⟩, ⟨⟨true,4697005994⟩,⟨true,4687492085⟩⟩,
        ⟨⟨false,479004226⟩,⟨false,480226912⟩⟩, ⟨⟨true,50008482⟩,⟨true,49854084⟩⟩,
        ⟨⟨false,5282453⟩,⟨false,5302101⟩⟩, ⟨⟨true,569034⟩,⟨true,566148⟩⟩,
        ⟨⟨false,61141⟩,⟨false,61985⟩⟩, ⟨⟨true,7022⟩,⟨true,6413⟩⟩,
        ⟨⟨false,519⟩,⟨false,1099⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6346394423659⟩,⟨false,6347979868238⟩⟩,
        ⟨⟨true,504424252509⟩,⟨true,503932991938⟩⟩,
        ⟨⟨false,48013986428⟩,⟨false,48085458530⟩⟩, ⟨⟨true,4722056289⟩,⟨true,4712515204⟩⟩,
        ⟨⟨false,481655857⟩,⟨false,482882941⟩⟩, ⟨⟨true,50293440⟩,⟨true,50138403⟩⟩,
        ⟨⟨false,5313253⟩,⟨false,5333002⟩⟩, ⟨⟨true,572414⟩,⟨true,569509⟩⟩,
        ⟨⟨false,61506⟩,⟨false,62351⟩⟩, ⟨⟨true,7066⟩,⟨true,6453⟩⟩,
        ⟨⟨false,522⟩,⟨false,1103⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6369776652822⟩,⟨false,6371367569322⟩⟩, [
        ⟨⟨false,6345751006347⟩,⟨false,6347359565224⟩⟩,
        ⟨⟨true,500517125300⟩,⟨true,500024160304⟩⟩,
        ⟨⟨false,47877647810⟩,⟨false,47949180837⟩⟩, ⟨⟨true,4690010021⟩,⟨true,4680478442⟩⟩,
        ⟨⟨false,479476523⟩,⟨false,480700785⟩⟩, ⟨⟨true,49976483⟩,⟨true,49821909⟩⟩,
        ⟨⟨false,5284609⟩,⟨false,5304315⟩⟩, ⟨⟨true,568910⟩,⟨true,565973⟩⟩,
        ⟨⟨false,61127⟩,⟨false,62019⟩⟩, ⟨⟨true,7038⟩,⟨true,6381⟩⟩,
        ⟨⟨false,503⟩,⟨false,1131⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6369776652822⟩,⟨false,6371367569322⟩⟩,
        ⟨⟨true,502865893985⟩,⟨true,502373132325⟩⟩,
        ⟨⟨false,48118293757⟩,⟨false,48189949382⟩⟩, ⟨⟨true,4715044260⟩,⟨true,4705485492⟩⟩,
        ⟨⟨false,482129248⟩,⟨false,483357909⟩⟩, ⟨⟨true,50261368⟩,⟨true,50106154⟩⟩,
        ⟨⟨false,5315416⟩,⟨false,5335220⟩⟩, ⟨⟨true,572289⟩,⟨true,569334⟩⟩,
        ⟨⟨false,61492⟩,⟨false,62385⟩⟩, ⟨⟨true,7082⟩,⟨true,6421⟩⟩,
        ⟨⟨false,506⟩,⟨false,1135⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6385174927611⟩,⟨false,6386770115528⟩⟩, [
        ⟨⟨false,6361097413279⟩,⟨false,6362710298239⟩⟩,
        ⟨⟨true,499259070881⟩,⟨true,498765022958⟩⟩,
        ⟨⟨false,47981074123⟩,⟨false,48052763202⟩⟩, ⟨⟨true,4681482579⟩,⟨true,4671932729⟩⟩,
        ⟨⟨false,480181625⟩,⟨false,481407855⟩⟩, ⟨⟨true,49918034⟩,⟨true,49763220⟩⟩,
        ⟨⟨false,5289449⟩,⟨false,5309221⟩⟩, ⟨⟨true,568529⟩,⟨true,565540⟩⟩,
        ⟨⟨false,61137⟩,⟨false,62077⟩⟩, ⟨⟨true,7054⟩,⟨true,6349⟩⟩,
        ⟨⟨false,487⟩,⟨false,1163⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6385174927611⟩,⟨false,6386770115528⟩⟩,
        ⟨⟨true,501603563039⟩,⟨true,501109720274⟩⟩,
        ⟨⟨false,48222073680⟩,⟨false,48293885440⟩⟩, ⟨⟨true,4706487494⟩,⟨true,4696910431⟩⟩,
        ⟨⟨false,482836788⟩,⟨false,484067419⟩⟩, ⟨⟨true,50202718⟩,⟨true,50047260⟩⟩,
        ⟨⟨false,5320272⟩,⟨false,5340142⟩⟩, ⟨⟨true,571906⟩,⟨true,568900⟩⟩,
        ⟨⟨false,61502⟩,⟨false,62443⟩⟩, ⟨⟨true,7098⟩,⟨true,6389⟩⟩,
        ⟨⟨false,490⟩,⟨false,1167⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6395231318661⟩,⟨false,6396829735514⟩⟩, [
        ⟨⟨false,6371106095072⟩,⟨false,6372722247496⟩⟩,
        ⟨⟨true,498284513898⟩,⟨true,497789672693⟩⟩,
        ⟨⟨false,48076161792⟩,⟨false,48147978822⟩⟩, ⟨⟨true,4672185740⟩,⟨true,4662618324⟩⟩,
        ⟨⟨false,481092465⟩,⟨false,482320909⟩⟩, ⟨⟨true,49828632⟩,⟨true,49673511⟩⟩,
        ⟨⟨false,5298223⟩,⟨false,5318073⟩⟩, ⟨⟨true,567683⟩,⟨true,564644⟩⟩,
        ⟨⟨false,61198⟩,⟨false,62186⟩⟩, ⟨⟨true,7070⟩,⟨true,6317⟩⟩,
        ⟨⟨false,471⟩,⟨false,1195⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6395231318661⟩,⟨false,6396829735514⟩⟩,
        ⟨⟨true,500624341358⟩,⟨true,500129706662⟩⟩,
        ⟨⟨false,48317618360⟩,⟨false,48389558205⟩⟩, ⟨⟨true,4697145788⟩,⟨true,4687551120⟩⟩,
        ⟨⟨false,483752043⟩,⟨false,484984893⟩⟩, ⟨⟨true,50112883⟩,⟨true,49957116⟩⟩,
        ⟨⟨false,5329088⟩,⟨false,5349035⟩⟩, ⟨⟨true,571058⟩,⟨true,568002⟩⟩,
        ⟨⟨false,61563⟩,⟨false,62553⟩⟩, ⟨⟨true,7114⟩,⟨true,6357⟩⟩,
        ⟨⟨false,474⟩,⟨false,1199⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6401744545048⟩,⟨false,6403345339766⟩⟩, [
        ⟨⟨false,6377577893817⟩,⟨false,6379196449581⟩⟩,
        ⟨⟨true,497554315964⟩,⟨true,497058896078⟩⟩,
        ⟨⟨false,48158675089⟩,⟨false,48230594186⟩⟩, ⟨⟨true,4662847305⟩,⟨true,4653263886⟩⟩,
        ⟨⟨false,482150970⟩,⟨false,483381755⟩⟩, ⟨⟨true,49708482⟩,⟨true,49553000⟩⟩,
        ⟨⟨false,5311862⟩,⟨false,5331803⟩⟩, ⟨⟨true,566149⟩,⟨true,563058⟩⟩,
        ⟨⟨false,61352⟩,⟨false,62388⟩⟩, ⟨⟨true,7074⟩,⟨true,6273⟩⟩,
        ⟨⟨false,455⟩,⟨false,1227⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6401744545048⟩,⟨false,6403345339766⟩⟩,
        ⟨⟨true,499889454734⟩,⟨true,499394242158⟩⟩,
        ⟨⟨false,48400663123⟩,⟨false,48472705207⟩⟩, ⟨⟨true,4687747017⟩,⟨true,4678136298⟩⟩,
        ⟨⟨false,484817409⟩,⟨false,486052607⟩⟩, ⟨⟨true,49991953⟩,⟨true,49835824⟩⟩,
        ⟨⟨false,5342816⟩,⟨false,5362856⟩⟩, ⟨⟨true,569517⟩,⟨true,566406⟩⟩,
        ⟨⟨false,61717⟩,⟨false,62756⟩⟩, ⟨⟨true,7118⟩,⟨true,6313⟩⟩,
        ⟨⟨false,458⟩,⟨false,1231⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5160938747394⟩,⟨false,5167153979887⟩⟩, [
        ⟨⟨false,5130251246352⟩,⟨false,5136471332339⟩⟩,
        ⟨⟨true,560614741551⟩,⟨true,559507036238⟩⟩,
        ⟨⟨false,61102274066⟩,⟨false,61270778591⟩⟩, ⟨⟨true,6705416555⟩,⟨true,6681720280⟩⟩,
        ⟨⟨false,731630228⟩,⟨false,734809891⟩⟩, ⟨⟨true,80629455⟩,⟨true,80215795⟩⟩,
        ⟨⟨false,8806113⟩,⟨false,8858793⟩⟩, ⟨⟨true,974572⟩,⟨true,967943⟩⟩,
        ⟨⟨false,106509⟩,⟨false,107365⟩⟩, ⟨⟨true,11861⟩,⟨true,11716⟩⟩,
        ⟨⟨false,1267⟩,⟨false,1332⟩⟩, ⟨⟨true,170⟩,⟨true,118⟩⟩], [
        ⟨⟨false,5160938747394⟩,⟨false,5167153979887⟩⟩,
        ⟨⟨true,563972649382⟩,⟨true,562862833848⟩⟩,
        ⟨⟨false,61469727623⟩,⟨false,61638756275⟩⟩, ⟨⟨true,6745794437⟩,⟨true,6722008139⟩⟩,
        ⟨⟨false,736053084⟩,⟨false,739246251⟩⟩, ⟨⟨true,81117507⟩,⟨true,80701955⟩⟩,
        ⟨⟨false,8859621⟩,⟨false,8912548⟩⟩, ⟨⟨true,980501⟩,⟨true,973839⟩⟩,
        ⟨⟨false,107161⟩,⟨false,108018⟩⟩, ⟨⟨true,11934⟩,⟨true,11788⟩⟩,
        ⟨⟨false,1277⟩,⟨false,1340⟩⟩, ⟨⟨true,171⟩,⟨true,119⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8436815784856⟩,⟨false,8446489135815⟩⟩, [
        ⟨⟨false,8391318885011⟩,⟨false,8401003201873⟩⟩,
        ⟨⟨true,871113361629⟩,⟨true,869417459404⟩⟩,
        ⟨⟨false,90606987241⟩,⟨false,90856552612⟩⟩, ⟨⟨true,9529523803⟩,⟨true,9495667056⟩⟩,
        ⟨⟨false,1000473127⟩,⟨false,1004859441⟩⟩, ⟨⟨true,106497144⟩,⟨true,105945028⟩⟩,
        ⟨⟨false,11272636⟩,⟨false,11340850⟩⟩, ⟨⟨true,1213143⟩,⟨true,1204775⟩⟩,
        ⟨⟨false,129273⟩,⟨false,130350⟩⟩, ⟨⟨true,14101⟩,⟨true,13885⟩⟩,
        ⟨⟨false,1453⟩,⟨false,1571⟩⟩, ⟨⟨true,216⟩,⟨true,113⟩⟩], [
        ⟨⟨false,8436815784856⟩,⟨false,8446489135815⟩⟩,
        ⟨⟨true,875884327917⟩,⟨true,874185681137⟩⟩,
        ⟨⟨false,91109384024⟩,⟨false,91359652272⟩⟩, ⟨⟨true,9582844940⟩,⟨true,9548869569⟩⟩,
        ⟨⟨false,1006134058⟩,⟨false,1010537735⟩⟩, ⟨⟨true,107104559⟩,⟨true,106550075⟩⟩,
        ⟨⟨false,11337575⟩,⟨false,11406100⟩⟩, ⟨⟨true,1220179⟩,⟨true,1211769⟩⟩,
        ⟨⟨false,130030⟩,⟨false,131108⟩⟩, ⟨⟨true,14181⟩,⟨true,13968⟩⟩,
        ⟨⟨false,1464⟩,⟨false,1579⟩⟩, ⟨⟨true,217⟩,⟨true,114⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10498648753291⟩,⟨false,10510192286433⟩⟩, [
        ⟨⟨false,10446382826939⟩,⟨false,10457942112602⟩⟩,
        ⟨⟨true,1037725832863⟩,⟨true,1035723515027⟩⟩,
        ⟨⟨false,104098993310⟩,⟨false,104386216092⟩⟩,
        ⟨⟨true,10630918073⟩,⟨true,10592937297⟩⟩, ⟨⟨false,1089927039⟩,⟨false,1094737813⟩⟩,
        ⟨⟨true,113849094⟩,⟨true,113254913⟩⟩, ⟨⟨false,11871342⟩,⟨false,11943647⟩⟩,
        ⟨⟨true,1262693⟩,⟨true,1253906⟩⟩, ⟨⟨false,133295⟩,⟨false,134454⟩⟩,
        ⟨⟨true,14461⟩,⟨true,14193⟩⟩, ⟨⟨false,1454⟩,⟨false,1624⟩⟩, ⟨⟨true,248⟩,⟨true,97⟩⟩], [
        ⟨⟨false,10498648753291⟩,⟨false,10510192286433⟩⟩,
        ⟨⟨true,1043047453273⟩,⟨true,1041042248035⟩⟩,
        ⟨⟨false,104646270318⟩,⟨false,104934251824⟩⟩,
        ⟨⟨true,10687914951⟩,⟨true,10649807310⟩⟩, ⟨⟨false,1095888357⟩,⟨false,1100717480⟩⟩,
        ⟨⟨true,114481278⟩,⟨true,113884617⟩⟩, ⟨⟨false,11938306⟩,⟨false,12010938⟩⟩,
        ⟨⟨true,1269897⟩,⟨true,1261067⟩⟩, ⟨⟨false,134064⟩,⟨false,135225⟩⟩,
        ⟨⟨true,14542⟩,⟨true,14276⟩⟩, ⟨⟨false,1466⟩,⟨false,1632⟩⟩, ⟨⟨true,249⟩,⟨true,98⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11785434871805⟩,⟨false,11797954476417⟩⟩, [
        ⟨⟨false,11730290301135⟩,⟨false,11742828744313⟩⟩,
        ⟨⟨true,1123564684571⟩,⟨true,1121405305178⟩⟩,
        ⟨⟨false,109838262875⟩,⟨false,110142300361⟩⟩,
        ⟨⟨true,11018318600⟩,⟨true,10978774007⟩⟩, ⟨⟨false,1115957918⟩,⟨false,1120904165⟩⟩,
        ⟨⟨true,115622607⟩,⟨true,115017146⟩⟩, ⟨⟨false,11991024⟩,⟨false,12064270⟩⟩,
        ⟨⟨true,1270939⟩,⟨true,1262043⟩⟩, ⟨⟨false,133827⟩,⟨false,135042⟩⟩,
        ⟨⟨true,14524⟩,⟨true,14206⟩⟩, ⟨⟨false,1438⟩,⟨false,1656⟩⟩, ⟨⟨true,280⟩,⟨true,81⟩⟩], [
        ⟨⟨false,11785434871805⟩,⟨false,11797954476417⟩⟩,
        ⟨⟨true,1129079840187⟩,⟨true,1126917563255⟩⟩,
        ⟨⟨false,110398596345⟩,⟨false,110703408243⟩⟩,
        ⟨⟨true,11076201487⟩,⟨true,11036527927⟩⟩, ⟨⟨false,1121979277⟩,⟨false,1126944087⟩⟩,
        ⟨⟨true,116258901⟩,⟨true,115650944⟩⟩, ⟨⟨false,12058268⟩,⟨false,12131844⟩⟩,
        ⟨⟨true,1278164⟩,⟨true,1269223⟩⟩, ⟨⟨false,134597⟩,⟨false,135814⟩⟩,
        ⟨⟨true,14605⟩,⟨true,14289⟩⟩, ⟨⟨false,1450⟩,⟨false,1664⟩⟩, ⟨⟨true,281⟩,⟨true,82⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12581752359827⟩,⟨false,12594757789261⟩⟩, [
        ⟨⟨false,12525503295595⟩,⟨false,12538529276508⟩⟩,
        ⟨⟨true,1165364326739⟩,⟨true,1163125617089⟩⟩,
        ⟨⟨false,112040415919⟩,⟨false,112351566106⟩⟩,
        ⟨⟨true,11135779531⟩,⟨true,11095697217⟩⟩, ⟨⟨false,1122201154⟩,⟨false,1127184945⟩⟩,
        ⟨⟨true,115960297⟩,⟨true,115352303⟩⟩, ⟨⟨false,12009096⟩,⟨false,12082535⟩⟩,
        ⟨⟨true,1271955⟩,⟨true,1263000⟩⟩, ⟨⟨false,133855⟩,⟨false,135120⟩⟩,
        ⟨⟨true,14556⟩,⟨true,14190⟩⟩, ⟨⟨false,1422⟩,⟨false,1688⟩⟩, ⟨⟨true,312⟩,⟨true,65⟩⟩], [
        ⟨⟨false,12581752359827⟩,⟨false,12594757789261⟩⟩,
        ⟨⟨true,1170938115203⟩,⟨true,1168696518293⟩⟩,
        ⟨⟨false,112603880718⟩,⟨false,112915809189⟩⟩,
        ⟨⟨true,11193830982⟩,⟨true,11153619242⟩⟩, ⟨⟨false,1128231585⟩,⟨false,1133233975⟩⟩,
        ⟨⟨true,116597087⟩,⟨true,115986594⟩⟩, ⟨⟨false,12076366⟩,⟨false,12150135⟩⟩,
        ⟨⟨true,1279184⟩,⟨true,1270182⟩⟩, ⟨⟨false,134625⟩,⟨false,135892⟩⟩,
        ⟨⟨true,14637⟩,⟨true,14273⟩⟩, ⟨⟨false,1434⟩,⟨false,1696⟩⟩, ⟨⟨true,313⟩,⟨true,66⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13070396997599⟩,⟨false,13083628040744⟩⟩, [
        ⟨⟨false,13013787921235⟩,⟨false,13027040330262⟩⟩,
        ⟨⟨true,1184013931201⟩,⟨true,1181735480566⟩⟩,
        ⟨⟨false,112757959670⟩,⟨false,113071889861⟩⟩,
        ⟨⟨true,11163910471⟩,⟨true,11123669226⟩⟩, ⟨⟨false,1123302840⟩,⟨false,1128294989⟩⟩,
        ⟨⟨true,116004537⟩,⟨true,115396095⟩⟩, ⟨⟨false,12010831⟩,⟨false,12084335⟩⟩,
        ⟨⟨true,1272051⟩,⟨true,1263046⟩⟩, ⟨⟨false,133839⟩,⟨false,135152⟩⟩,
        ⟨⟨true,14588⟩,⟨true,14174⟩⟩, ⟨⟨false,1406⟩,⟨false,1720⟩⟩, ⟨⟨true,344⟩,⟨true,49⟩⟩], [
        ⟨⟨false,13070396997599⟩,⟨false,13083628040744⟩⟩,
        ⟨⟨true,1189601747854⟩,⟨true,1187320415981⟩⟩,
        ⟨⟨false,113321977215⟩,⟨false,113636686501⟩⟩,
        ⟨⟨true,11221983975⟩,⟨true,11181613229⟩⟩, ⟨⟨false,1129334154⟩,⟨false,1134344903⟩⟩,
        ⟨⟨true,116641361⟩,⟨true,116030422⟩⟩, ⟨⟨false,12078101⟩,⟨false,12151938⟩⟩,
        ⟨⟨true,1279280⟩,⟨true,1270228⟩⟩, ⟨⟨false,134609⟩,⟨false,135924⟩⟩,
        ⟨⟨true,14669⟩,⟨true,14257⟩⟩, ⟨⟨false,1418⟩,⟨false,1728⟩⟩, ⟨⟨true,345⟩,⟨true,50⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13367718978649⟩,⟨false,13381043204300⟩⟩, [
        ⟨⟨false,13311023612797⟩,⟨false,13324369512489⟩⟩,
        ⟨⟨true,1191072680596⟩,⟨true,1188774241565⟩⟩,
        ⟨⟨false,112929731633⟩,⟨false,113244604201⟩⟩,
        ⟨⟨true,11168250961⟩,⟨true,11127974148⟩⟩, ⟨⟨false,1123413220⟩,⟨false,1128406633⟩⟩,
        ⟨⟨true,116007483⟩,⟨true,115398962⟩⟩, ⟨⟨false,12010885⟩,⟨false,12084437⟩⟩,
        ⟨⟨true,1272083⟩,⟨true,1263030⟩⟩, ⟨⟨false,133823⟩,⟨false,135184⟩⟩,
        ⟨⟨true,14620⟩,⟨true,14158⟩⟩, ⟨⟨false,1390⟩,⟨false,1752⟩⟩, ⟨⟨true,376⟩,⟨true,33⟩⟩], [
        ⟨⟨false,13367718978649⟩,⟨false,13381043204300⟩⟩,
        ⟨⟨true,1196662658234⟩,⟨true,1194361339408⟩⟩,
        ⟨⟨false,113493804629⟩,⟨false,113809456418⟩⟩,
        ⟨⟨true,11226325927⟩,⟨true,11185919601⟩⟩, ⟨⟨false,1129444575⟩,⟨false,1134456586⟩⟩,
        ⟨⟨true,116644310⟩,⟨true,116033291⟩⟩, ⟨⟨false,12078155⟩,⟨false,12152040⟩⟩,
        ⟨⟨true,1279312⟩,⟨true,1270212⟩⟩, ⟨⟨false,134593⟩,⟨false,135956⟩⟩,
        ⟨⟨true,14701⟩,⟨true,14241⟩⟩, ⟨⟨false,1402⟩,⟨false,1760⟩⟩, ⟨⟨true,377⟩,⟨true,34⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13547104709308⟩,⟨false,13560458563690⟩⟩, [
        ⟨⟨false,13490400166114⟩,⟨false,13503775758022⟩⟩,
        ⟨⟨true,1192727621501⟩,⟨true,1190418892748⟩⟩,
        ⟨⟨false,112947914631⟩,⟨false,113263002220⟩⟩,
        ⟨⟨true,11168476158⟩,⟨true,11128195412⟩⟩, ⟨⟨false,1123416047⟩,⟨false,1128409566⟩⟩,
        ⟨⟨true,116007549⟩,⟨true,115398980⟩⟩, ⟨⟨false,12010869⟩,⟨false,12084469⟩⟩,
        ⟨⟨true,1272115⟩,⟨true,1263014⟩⟩, ⟨⟨false,133807⟩,⟨false,135216⟩⟩,
        ⟨⟨true,14652⟩,⟨true,14142⟩⟩, ⟨⟨false,1374⟩,⟨false,1784⟩⟩, ⟨⟨true,408⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13547104709308⟩,⟨false,13560458563690⟩⟩,
        ⟨⟨true,1198317710756⟩,⟨true,1196006102207⟩⟩,
        ⟨⟨false,113511989062⟩,⟨false,113827855882⟩⟩,
        ⟨⟨true,11226551143⟩,⟨true,11186140886⟩⟩, ⟨⟨false,1129447402⟩,⟨false,1134459520⟩⟩,
        ⟨⟨true,116644376⟩,⟨true,116033309⟩⟩, ⟨⟨false,12078139⟩,⟨false,12152072⟩⟩,
        ⟨⟨true,1279344⟩,⟨true,1270196⟩⟩, ⟨⟨false,134577⟩,⟨false,135988⟩⟩,
        ⟨⟨true,14733⟩,⟨true,14225⟩⟩, ⟨⟨false,1386⟩,⟨false,1792⟩⟩, ⟨⟨true,409⟩,⟨true,18⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13654416048354⟩,⟨false,13667786627358⟩⟩, [
        ⟨⟨false,13597708986832⟩,⟨false,13611101329197⟩⟩,
        ⟨⟨true,1192151410160⟩,⟨true,1189836721459⟩⟩,
        ⟨⟨false,112952889338⟩,⟨false,113268048947⟩⟩,
        ⟨⟨true,11168427844⟩,⟨true,11128146072⟩⟩, ⟨⟨false,1123416533⟩,⟨false,1128410109⟩⟩,
        ⟨⟨true,116007564⟩,⟨true,115398947⟩⟩, ⟨⟨false,12010853⟩,⟨false,12084501⟩⟩,
        ⟨⟨true,1272132⟩,⟨true,1262983⟩⟩, ⟨⟨false,133791⟩,⟨false,135248⟩⟩,
        ⟨⟨true,14669⟩,⟨true,14111⟩⟩, ⟨⟨false,1358⟩,⟨false,1816⟩⟩, ⟨⟨true,425⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13654416048354⟩,⟨false,13667786627358⟩⟩,
        ⟨⟨true,1197741474887⟩,⟨true,1195423906619⟩⟩,
        ⟨⟨false,113516964024⟩,⟨false,113832902862⟩⟩,
        ⟨⟨true,11226502825⟩,⟨true,11186091542⟩⟩, ⟨⟨false,1129447888⟩,⟨false,1134460063⟩⟩,
        ⟨⟨true,116644391⟩,⟨true,116033276⟩⟩, ⟨⟨false,12078123⟩,⟨false,12152104⟩⟩,
        ⟨⟨true,1279361⟩,⟨true,1270165⟩⟩, ⟨⟨false,134561⟩,⟨false,136020⟩⟩,
        ⟨⟨true,14750⟩,⟨true,14194⟩⟩, ⟨⟨false,1370⟩,⟨false,1824⟩⟩, ⟨⟨true,426⟩,⟨false,13⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13718065397010⟩,⟨false,13731455966639⟩⟩, [
        ⟨⟨false,13661344917069⟩,⟨false,13674757317867⟩⟩,
        ⟨⟨true,1190876041526⟩,⟨true,1188557368741⟩⟩,
        ⟨⟨false,112979580581⟩,⟨false,113294889212⟩⟩,
        ⟨⟨true,11167846861⟩,⟨true,11127560258⟩⟩, ⟨⟨false,1123429605⟩,⟨false,1128423363⟩⟩,
        ⟨⟨true,116007283⟩,⟨true,115398615⟩⟩, ⟨⟨false,12010839⟩,⟨false,12084535⟩⟩,
        ⟨⟨true,1272148⟩,⟨true,1262951⟩⟩, ⟨⟨false,133775⟩,⟨false,135280⟩⟩,
        ⟨⟨true,14685⟩,⟨true,14079⟩⟩, ⟨⟨false,1342⟩,⟨false,1848⟩⟩, ⟨⟨true,441⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13718065397010⟩,⟨false,13731455966639⟩⟩,
        ⟨⟨true,1196465814128⟩,⟨true,1194144262558⟩⟩,
        ⟨⟨false,113543661851⟩,⟨false,113859749709⟩⟩,
        ⟨⟨true,11225921691⟩,⟨true,11185505575⟩⟩, ⟨⟨false,1129460963⟩,⟨false,1134473321⟩⟩,
        ⟨⟨true,116644110⟩,⟨true,116032944⟩⟩, ⟨⟨false,12078109⟩,⟨false,12152138⟩⟩,
        ⟨⟨true,1279377⟩,⟨true,1270133⟩⟩, ⟨⟨false,134545⟩,⟨false,136052⟩⟩,
        ⟨⟨true,14766⟩,⟨true,14162⟩⟩, ⟨⟨false,1354⟩,⟨false,1856⟩⟩, ⟨⟨true,442⟩,⟨false,45⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13755499579336⟩,⟨false,13768907996257⟩⟩, [
        ⟨⟨false,13698756035557⟩,⟨false,13712186353150⟩⟩,
        ⟨⟨true,1189574420236⟩,⟨true,1187252967294⟩⟩,
        ⟨⟨false,113025535954⟩,⟨false,113341020249⟩⟩,
        ⟨⟨true,11166200789⟩,⟨true,11125905272⟩⟩, ⟨⟨false,1123489367⟩,⟨false,1128483584⟩⟩,
        ⟨⟨true,116005107⟩,⟨true,115396372⟩⟩, ⟨⟨false,12010896⟩,⟨false,12084640⟩⟩,
        ⟨⟨true,1272164⟩,⟨true,1262919⟩⟩, ⟨⟨false,133759⟩,⟨false,135312⟩⟩,
        ⟨⟨true,14701⟩,⟨true,14047⟩⟩, ⟨⟨false,1326⟩,⟨false,1880⟩⟩, ⟨⟨true,457⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13755499579336⟩,⟨false,13768907996257⟩⟩,
        ⟨⟨true,1195163366784⟩,⟨true,1192839036091⟩⟩,
        ⟨⟨false,113589647227⟩,⟨false,113905910756⟩⟩,
        ⟨⟨true,11224274515⟩,⟨true,11183849480⟩⟩, ⟨⟨false,1129520765⟩,⟨false,1134533584⟩⟩,
        ⟨⟨true,116641932⟩,⟨true,116030700⟩⟩, ⟨⟨false,12078166⟩,⟨false,12152243⟩⟩,
        ⟨⟨true,1279393⟩,⟨true,1270101⟩⟩, ⟨⟨false,134529⟩,⟨false,136084⟩⟩,
        ⟨⟨true,14782⟩,⟨true,14130⟩⟩, ⟨⟨false,1338⟩,⟨false,1888⟩⟩, ⟨⟨true,458⟩,⟨false,77⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13777330335331⟩,⟨false,13790752809607⟩⟩, [
        ⟨⟨false,13720559665907⟩,⟨false,13734004095270⟩⟩,
        ⟨⟨true,1188492497230⟩,⟨true,1186169062033⟩⟩,
        ⟨⟨false,113079613473⟩,⟨false,113395267303⟩⟩,
        ⟨⟨true,11163478028⟩,⟨true,11123170576⟩⟩, ⟨⟨false,1123627424⟩,⟨false,1128622452⟩⟩,
        ⟨⟨true,115998080⟩,⟨true,115389250⟩⟩, ⟨⟨false,12011235⟩,⟨false,12085029⟩⟩,
        ⟨⟨true,1272170⟩,⟨true,1262877⟩⟩, ⟨⟨false,133743⟩,⟨false,135344⟩⟩,
        ⟨⟨true,14717⟩,⟨true,14015⟩⟩, ⟨⟨false,1310⟩,⟨false,1912⟩⟩, ⟨⟨true,473⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13777330335331⟩,⟨false,13790752809607⟩⟩,
        ⟨⟨true,1194080078081⟩,⟨true,1191753766037⟩⟩,
        ⟨⟨false,113643794008⟩,⟨false,113960227103⟩⟩,
        ⟨⟨true,11221548219⟩,⟨true,11181111240⟩⟩, ⟨⟨false,1129659007⟩,⟨false,1134672639⟩⟩,
        ⟨⟨true,116634893⟩,⟨true,116023566⟩⟩, ⟨⟨false,12078505⟩,⟨false,12152633⟩⟩,
        ⟨⟨true,1279399⟩,⟨true,1270059⟩⟩, ⟨⟨false,134513⟩,⟨false,136116⟩⟩,
        ⟨⟨true,14798⟩,⟨true,14098⟩⟩, ⟨⟨false,1322⟩,⟨false,1920⟩⟩, ⟨⟨true,474⟩,⟨false,109⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13789954284449⟩,⟨false,13803387054257⟩⟩, [
        ⟨⟨false,13733157191793⟩,⟨false,13746611952690⟩⟩,
        ⟨⟨true,1187679619691⟩,⟨true,1185354743827⟩⟩,
        ⟨⟨false,113132293358⟩,⟨false,113448095979⟩⟩,
        ⟨⟨true,11160049036⟩,⟨true,11119728304⟩⟩, ⟨⟨false,1123851581⟩,⟨false,1128847739⟩⟩,
        ⟨⟨true,115983384⟩,⟨true,115374422⟩⟩, ⟨⟨false,12012183⟩,⟨false,12086028⟩⟩,
        ⟨⟨true,1272129⟩,⟨true,1262788⟩⟩, ⟨⟨false,133727⟩,⟨false,135376⟩⟩,
        ⟨⟨true,14733⟩,⟨true,13983⟩⟩, ⟨⟨false,1294⟩,⟨false,1944⟩⟩, ⟨⟨true,489⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13789954284449⟩,⟨false,13803387054257⟩⟩,
        ⟨⟨true,1193265480584⟩,⟨true,1190937728471⟩⟩,
        ⟨⟨false,113696586331⟩,⟨false,114013168302⟩⟩,
        ⟨⟨true,11218111848⟩,⟨true,11177661576⟩⟩, ⟨⟨false,1129883650⟩,⟨false,1134898414⟩⟩,
        ⟨⟨true,116620167⟩,⟨true,116008704⟩⟩, ⟨⟨false,12079454⟩,⟨false,12153635⟩⟩,
        ⟨⟨true,1279358⟩,⟨true,1269970⟩⟩, ⟨⟨false,134497⟩,⟨false,136148⟩⟩,
        ⟨⟨true,14814⟩,⟨true,14066⟩⟩, ⟨⟨false,1306⟩,⟨false,1952⟩⟩, ⟨⟨true,490⟩,⟨false,141⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13797192770292⟩,⟨false,13810632718231⟩⟩, [
        ⟨⟨false,13740372727134⟩,⟨false,13753834686442⟩⟩,
        ⟨⟨true,1187105923863⟩,⟨true,1184780004650⟩⟩,
        ⟨⟨false,113178038982⟩,⟨false,113493964679⟩⟩,
        ⟨⟨true,11156390766⟩,⟨true,11116056836⟩⟩, ⟨⟨false,1124144977⟩,⟨false,1129142482⟩⟩,
        ⟨⟨true,115959806⟩,⟨true,115350672⟩⟩, ⟨⟨false,12014064⟩,⟨false,12087966⟩⟩,
        ⟨⟨true,1271998⟩,⟨true,1262609⟩⟩, ⟨⟨false,133714⟩,⟨false,135411⟩⟩,
        ⟨⟨true,14749⟩,⟨true,13951⟩⟩, ⟨⟨false,1278⟩,⟨false,1976⟩⟩, ⟨⟨true,505⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13797192770292⟩,⟨false,13810632718231⟩⟩,
        ⟨⟨true,1192689949344⟩,⟨true,1190361153916⟩⟩,
        ⟨⟨false,113742479159⟩,⟨false,114059184346⟩⟩,
        ⟨⟨true,11214441736⟩,⟨true,11173978245⟩⟩, ⟨⟨false,1130177999⟩,⟨false,1135194115⟩⟩,
        ⟨⟨true,116596513⟩,⟨true,115984875⟩⟩, ⟨⟨false,12081339⟩,⟨false,12155582⟩⟩,
        ⟨⟨true,1279227⟩,⟨true,1269791⟩⟩, ⟨⟨false,134484⟩,⟨false,136183⟩⟩,
        ⟨⟨true,14830⟩,⟨true,14034⟩⟩, ⟨⟨false,1290⟩,⟨false,1984⟩⟩, ⟨⟨true,506⟩,⟨false,173⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13801308304884⟩,⟨false,13814753077245⟩⟩, [
        ⟨⟨false,13744469833425⟩,⟨false,13757936626345⟩⟩,
        ⟨⟨true,1186718477158⟩,⟨true,1184391816486⟩⟩,
        ⟨⟨false,113214754226⟩,⟨false,113530777827⟩⟩,
        ⟨⟨true,11152904404⟩,⟨true,11112558314⟩⟩, ⟨⟨false,1124476712⟩,⟨false,1129475669⟩⟩,
        ⟨⟨true,115928196⟩,⟨true,115318856⟩⟩, ⟨⟨false,12017063⟩,⟨false,12091030⟩⟩,
        ⟨⟨true,1271733⟩,⟨true,1262294⟩⟩, ⟨⟨false,133718⟩,⟨false,135464⟩⟩,
        ⟨⟨true,14765⟩,⟨true,13919⟩⟩, ⟨⟨false,1262⟩,⟨false,2008⟩⟩, ⟨⟨true,521⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13801308304884⟩,⟨false,13814753077245⟩⟩,
        ⟨⟨true,1192300752686⟩,⟨true,1189971215328⟩⟩,
        ⟨⟨false,113779360924⟩,⟨false,114096164191⟩⟩,
        ⟨⟨true,11210939494⟩,⟨true,11170463817⟩⟩, ⟨⟨false,1130511251⟩,⟨false,1135528822⟩⟩,
        ⟨⟨true,116564757⟩,⟨true,115952912⟩⟩, ⟨⟨false,12084352⟩,⟨false,12158659⟩⟩,
        ⟨⟨true,1278961⟩,⟨true,1269474⟩⟩, ⟨⟨false,134488⟩,⟨false,136236⟩⟩,
        ⟨⟨true,14846⟩,⟨true,14002⟩⟩, ⟨⟨false,1274⟩,⟨false,2016⟩⟩, ⟨⟨true,522⟩,⟨false,205⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13803628533689⟩,⟨false,13817076455327⟩⟩, [
        ⟨⟨false,13746776101686⟩,⟨false,13760246046201⟩⟩,
        ⟨⟨true,1186465482745⟩,⟨true,1184138306407⟩⟩,
        ⟨⟨false,113242550550⟩,⟨false,113558649850⟩⟩,
        ⟨⟨true,11149845719⟩,⟨true,11109489069⟩⟩, ⟨⟨false,1124813797⟩,⟨false,1129814200⟩⟩,
        ⟨⟨true,115891007⟩,⟨true,115281439⟩⟩, ⟨⟨false,12021152⟩,⟨false,12095192⟩⟩,
        ⟨⟨true,1271301⟩,⟨true,1261812⟩⟩, ⟨⟨false,133743⟩,⟨false,135538⟩⟩,
        ⟨⟨true,14781⟩,⟨true,13887⟩⟩, ⟨⟨false,1246⟩,⟨false,2040⟩⟩, ⟨⟨true,537⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13803628533689⟩,⟨false,13817076455327⟩⟩,
        ⟨⟨true,1192046222024⟩,⟨true,1189716168194⟩⟩,
        ⟨⟨false,113807326565⟩,⟨false,114124205737⟩⟩,
        ⟨⟨true,11207862119⟩,⟨true,11167375845⟩⟩, ⟨⟨false,1130850405⟩,⟨false,1135869424⟩⟩,
        ⟨⟨true,116527340⟩,⟨true,115915268⟩⟩, ⟨⟨false,12088468⟩,⟨false,12162845⟩⟩,
        ⟨⟨true,1278527⟩,⟨true,1268988⟩⟩, ⟨⟨false,134514⟩,⟨false,136311⟩⟩,
        ⟨⟨true,14862⟩,⟨true,13970⟩⟩, ⟨⟨false,1258⟩,⟨false,2048⟩⟩, ⟨⟨true,538⟩,⟨false,237⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,490853405257⟩,⟨false,500670473362⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,490853405257⟩,⟨false,500670473362⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z81B0
