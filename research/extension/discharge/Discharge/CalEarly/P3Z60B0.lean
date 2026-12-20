import Discharge.CalEarly.P3Z60D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z60B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z60D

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

private def midA : Iv := ⟨⟨false,22578907760817⟩,⟨false,22580944919791⟩⟩
private def halfA : Iv := ⟨⟨false,4011807332884⟩,⟨false,4011870422527⟩⟩
private def midB : Iv := ⟨⟨false,30681385161058⟩,⟨false,30682435285367⟩⟩
private def halfB : Iv := ⟨⟨false,4089619943049⟩,⟨false,4090670067358⟩⟩
private def midDiff : Iv := ⟨⟨true,8102477400244⟩,⟨true,8101490365574⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137965875646⟩,⟨true,4137912760873⟩⟩,
    ⟨⟨false,131999975054⟩,⟨false,132000894633⟩⟩, ⟨⟨false,1175024361⟩,⟨false,1175115137⟩⟩,
    ⟨⟨true,13618991⟩,⟨true,13618870⟩⟩, ⟨⟨true,1043305⟩,⟨true,1043214⟩⟩,
    ⟨⟨false,10932⟩,⟨false,10936⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137913074325⟩,⟨false,4137965598080⟩⟩,
    ⟨⟨false,129946747396⟩,⟨false,129982731584⟩⟩, ⟨⟨false,1421133416⟩,⟨false,1421799451⟩⟩,
    ⟨⟨true,11786456⟩,⟨true,11774196⟩⟩, ⟨⟨true,1242881⟩,⟨true,1241646⟩⟩,
    ⟨⟨false,4787⟩,⟨false,4809⟩⟩, ⟨⟨false,1855⟩,⟨false,1863⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1812808859980⟩,⟨false,1813403779717⟩⟩, [
        ⟨⟨false,1801437752340⟩,⟨false,1802038165276⟩⟩,
        ⟨⟨true,202020954776⟩,⟨true,201859673028⟩⟩,
        ⟨⟨false,22650465614⟩,⟨false,22679341682⟩⟩, ⟨⟨true,2549536085⟩,⟨true,2545054164⟩⟩,
        ⟨⟨false,286354087⟩,⟨false,287000582⟩⟩, ⟨⟨true,32351078⟩,⟨true,32261853⟩⟩,
        ⟨⟨false,3639532⟩,⟨false,3651514⟩⟩, ⟨⟨true,412704⟩,⟨true,411106⟩⟩,
        ⟨⟨false,46483⟩,⟨false,46718⟩⟩, ⟨⟨true,5315⟩,⟨true,5242⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1812808859980⟩,⟨false,1813403779717⟩⟩,
        ⟨⟨true,203298651013⟩,⟨true,203137364889⟩⟩,
        ⟨⟨false,22794224927⟩,⟨false,22823172886⟩⟩, ⟨⟨true,2565749058⟩,⟨true,2561250829⟩⟩,
        ⟨⟨false,288181292⟩,⟨false,288830571⟩⟩, ⟨⟨true,32557904⟩,⟨true,32468256⟩⟩,
        ⟨⟨false,3662879⟩,⟨false,3674919⟩⟩, ⟨⟨true,415358⟩,⟨true,413748⟩⟩,
        ⟨⟨false,46782⟩,⟨false,47018⟩⟩, ⟨⟨true,5347⟩,⟨true,5275⟩⟩,
        ⟨⟨false,577⟩,⟨false,628⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3134221475072⟩,⟨false,3135199909240⟩⟩, [
        ⟨⟨false,3116561884225⟩,⟨false,3117549806760⟩⟩,
        ⟨⟨true,330399789565⟩,⟨true,330132145858⟩⟩,
        ⟨⟨false,35184639673⟩,⟨false,35230775888⟩⟩, ⟨⟨true,3778916417⟩,⟨true,3772056092⟩⟩,
        ⟨⟨false,406683595⟩,⟨false,407632544⟩⟩, ⟨⟨true,44209066⟩,⟨true,44083133⟩⟩,
        ⟨⟨false,4802865⟩,⟨false,4819196⟩⟩, ⟨⟨true,527901⟩,⟨true,525771⟩⟩,
        ⟨⟨false,57786⟩,⟨false,58119⟩⟩, ⟨⟨true,6465⟩,⟨true,6338⟩⟩,
        ⟨⟨false,662⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3134221475072⟩,⟨false,3135199909240⟩⟩,
        ⟨⟨true,332293040964⟩,⟨true,332025437912⟩⟩,
        ⟨⟨false,35388770082⟩,⟨false,35435008508⟩⟩, ⟨⟨true,3801066822⟩,⟨true,3794183726⟩⟩,
        ⟨⟨false,409094482⟩,⟨false,410047199⟩⟩, ⟨⟨true,44473562⟩,⟨true,44347079⟩⟩,
        ⟨⟨false,4831896⟩,⟨false,4848298⟩⟩, ⟨⟨true,531120⟩,⟨true,528972⟩⟩,
        ⟨⟨false,58141⟩,⟨false,58476⟩⟩, ⟨⟨true,6504⟩,⟨true,6377⟩⟩,
        ⟨⟨false,666⟩,⟨false,765⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4089464023112⟩,⟨false,4090683496084⟩⟩, [
        ⟨⟨false,4068511539047⟩,⟨false,4069743225255⟩⟩,
        ⟨⟨true,409432192745⟩,⟨true,409094725503⟩⟩,
        ⟨⟨false,41751208183⟩,⟨false,41807394917⟩⟩, ⟨⟨true,4327575638⟩,⟨true,4319513547⟩⟩,
        ⟨⟨false,452438620⟩,⟨false,453519296⟩⟩, ⟨⟨true,48056199⟩,⟨true,47916513⟩⟩,
        ⟨⟨false,5124778⟩,⟨false,5142523⟩⟩, ⟨⟨true,555151⟩,⟨true,552856⟩⟩,
        ⟨⟨false,60048⟩,⟨false,60442⟩⟩, ⟨⟨true,6685⟩,⟨true,6507⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4089464023112⟩,⟨false,4090683496084⟩⟩,
        ⟨⟨true,411599931687⟩,⟨true,411262549286⟩⟩,
        ⟨⟨false,41978283389⟩,⟨false,42034584342⟩⟩, ⟨⟨true,4351650745⟩,⟨true,4343563529⟩⟩,
        ⟨⟨false,455010950⟩,⟨false,456095702⟩⟩, ⟨⟨true,48334323⟩,⟨true,48194047⟩⟩,
        ⟨⟨false,5154956⟩,⟨false,5172780⟩⟩, ⟨⟨true,558467⟩,⟨true,556151⟩⟩,
        ⟨⟨false,60410⟩,⟨false,60807⟩⟩, ⟨⟨true,6724⟩,⟨true,6546⟩⟩,
        ⟨⟨false,658⟩,⟨false,806⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4774285928923⟩,⟨false,4775652283490⟩⟩, [
        ⟨⟨false,4751730051352⟩,⟨false,4753110359753⟩⟩,
        ⟨⟨true,456135403409⟩,⟨true,455752176203⟩⟩,
        ⟨⟨false,44949615566⟩,⟨false,45011463173⟩⟩, ⟨⟨true,4548217709⟩,⟨true,4539586660⟩⟩,
        ⟨⟨false,467636498⟩,⟨false,468769286⟩⟩, ⟨⟨true,49114009⟩,⟨true,48969768⟩⟩,
        ⟨⟨false,5198007⟩,⟨false,5216166⟩⟩, ⟨⟨true,560313⟩,⟨true,557945⟩⟩,
        ⟨⟨false,60381⟩,⟨false,60827⟩⟩, ⟨⟨true,6734⟩,⟨true,6508⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4774285928923⟩,⟨false,4775652283490⟩⟩,
        ⟨⟨true,458413438468⟩,⟨true,458030325419⟩⟩,
        ⟨⟨false,45184309708⟩,⟨false,45246275954⟩⟩, ⟨⟨true,4572821604⟩,⟨true,4564164667⟩⟩,
        ⟨⟨false,470245552⟩,⟨false,471382498⟩⟩, ⟨⟨true,49394705⟩,⟨true,49249863⟩⟩,
        ⟨⟨false,5228365⟩,⟨false,5246603⟩⟩, ⟨⟨true,563644⟩,⟨true,561254⟩⟩,
        ⟨⟨false,60744⟩,⟨false,61193⟩⟩, ⟨⟨true,6773⟩,⟨true,6547⟩⟩,
        ⟨⟨false,642⟩,⟨false,838⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5261175424038⟩,⟨false,5262627800866⟩⟩, [
        ⟨⟨false,5237915936681⟩,⟨false,5239383294649⟩⟩,
        ⟨⟨true,482207458639⟩,⟨true,481794221318⟩⟩,
        ⟨⟨false,46353247584⟩,⟨false,46418134784⟩⟩, ⟨⟨true,4624576049⟩,⟨true,4615699980⟩⟩,
        ⟨⟨false,471787990⟩,⟨false,472938714⟩⟩, ⟨⟨true,49342978⟩,⟨true,49197461⟩⟩,
        ⟨⟨false,5210548⟩,⟨false,5228824⟩⟩, ⟨⟨true,561037⟩,⟨true,558617⟩⟩,
        ⟨⟨false,60396⟩,⟨false,60890⟩⟩, ⟨⟨true,6766⟩,⟨true,6492⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5261175424038⟩,⟨false,5262627800866⟩⟩,
        ⟨⟨true,484523632592⟩,⟨true,484110524513⟩⟩,
        ⟨⟨false,46590022790⟩,⟨false,46655030102⟩⟩, ⟨⟨true,4649294298⟩,⟨true,4640392139⟩⟩,
        ⟨⟨false,474403339⟩,⟨false,475558235⟩⟩, ⟨⟨true,49624023⟩,⟨true,49477905⟩⟩,
        ⟨⟨false,5240922⟩,⟨false,5259280⟩⟩, ⟨⟨true,564369⟩,⟨true,561927⟩⟩,
        ⟨⟨false,60759⟩,⟨false,61256⟩⟩, ⟨⟨true,6805⟩,⟨true,6531⟩⟩,
        ⟨⟨false,626⟩,⟨false,870⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5604473950612⟩,⟨false,5605974018435⟩⟩, [
        ⟨⟨false,5580952814410⟩,⟨false,5582468406180⟩⟩,
        ⟨⟨true,495526262782⟩,⟨true,495093268068⟩⟩,
        ⟨⟨false,46875038116⟩,⟨false,46941437533⟩⟩, ⟨⟨true,4645373605⟩,⟨true,4636406850⟩⟩,
        ⟨⟨false,472618544⟩,⟨false,473774220⟩⟩, ⟨⟨true,49376893⟩,⟨true,49231092⟩⟩,
        ⟨⟨false,5211901⟩,⟨false,5230235⟩⟩, ⟨⟨true,561118⟩,⟨true,558649⟩⟩,
        ⟨⟨false,60380⟩,⟨false,60922⟩⟩, ⟨⟨true,6798⟩,⟨true,6476⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5604473950612⟩,⟨false,5605974018435⟩⟩,
        ⟨⟨true,497852814147⟩,⟨true,497419954479⟩⟩,
        ⟨⟨false,47112229794⟩,⟨false,47178749757⟩⟩, ⟨⟨true,4670108771⟩,⟨true,4661115882⟩⟩,
        ⟨⟨false,475234586⟩,⟨false,476394434⟩⟩, ⟨⟨true,49657969⟩,⟨true,49511566⟩⟩,
        ⟨⟨false,5242275⟩,⟨false,5260693⟩⟩, ⟨⟨true,564450⟩,⟨true,561959⟩⟩,
        ⟨⟨false,60743⟩,⟨false,61288⟩⟩, ⟨⟨true,6837⟩,⟨true,6515⟩⟩,
        ⟨⟨false,610⟩,⟨false,902⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5844524247792⟩,⟨false,5846048611001⟩⟩, [
        ⟨⟨false,5820932062586⟩,⟨false,5822472184994⟩⟩,
        ⟨⟨true,501276043843⟩,⟨true,500829948016⟩⟩,
        ⟨⟨false,47016552719⟩,⟨false,47083601593⟩⟩, ⟨⟨true,4648988679⟩,⟨true,4639996698⟩⟩,
        ⟨⟨false,472711822⟩,⟨false,473868425⟩⟩, ⟨⟨true,49379419⟩,⟨true,49233547⟩⟩,
        ⟨⟨false,5211944⟩,⟨false,5230326⟩⟩, ⟨⟨true,561150⟩,⟨true,558633⟩⟩,
        ⟨⟨false,60364⟩,⟨false,60954⟩⟩, ⟨⟨true,6830⟩,⟨true,6460⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5844524247792⟩,⟨false,5846048611001⟩⟩,
        ⟨⟨true,503604396091⟩,⟨true,503158436617⟩⟩,
        ⟨⟨false,47253791226⟩,⟨false,47320960745⟩⟩, ⟨⟨true,4673725090⟩,⟨true,4664706976⟩⟩,
        ⟨⟨false,475327898⟩,⟨false,476488673⟩⟩, ⟨⟨true,49660495⟩,⟨true,49514023⟩⟩,
        ⟨⟨false,5242318⟩,⟨false,5260784⟩⟩, ⟨⟨true,564482⟩,⟨true,561943⟩⟩,
        ⟨⟨false,60727⟩,⟨false,61320⟩⟩, ⟨⟨true,6869⟩,⟨true,6499⟩⟩,
        ⟨⟨false,594⟩,⟨false,934⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6010988632303⟩,⟨false,6012523573664⟩⟩, [
        ⟨⟨false,5987388139460⟩,⟨false,5988938895227⟩⟩,
        ⟨⟨true,502778508349⟩,⟨true,502323636514⟩⟩,
        ⟨⟨false,47033020887⟩,⟨false,47100252293⟩⟩, ⟨⟨true,4649193048⟩,⟨true,4640197715⟩⟩,
        ⟨⟨false,472714404⟩,⟨false,473871102⟩⟩, ⟨⟨true,49379482⟩,⟨true,49233561⟩⟩,
        ⟨⟨false,5211928⟩,⟨false,5230358⟩⟩, ⟨⟨true,561182⟩,⟨true,558617⟩⟩,
        ⟨⟨false,60348⟩,⟨false,60986⟩⟩, ⟨⟨true,6862⟩,⟨true,6444⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6010988632303⟩,⟨false,6012523573664⟩⟩,
        ⟨⟨true,505106961948⟩,⟨true,504652226459⟩⟩,
        ⟨⟨false,47270260705⟩,⟨false,47337612761⟩⟩, ⟨⟨true,4673929474⟩,⟨true,4664908009⟩⟩,
        ⟨⟨false,475330480⟩,⟨false,476491351⟩⟩, ⟨⟨true,49660558⟩,⟨true,49514037⟩⟩,
        ⟨⟨false,5242302⟩,⟨false,5260816⟩⟩, ⟨⟨true,564514⟩,⟨true,561927⟩⟩,
        ⟨⟨false,60711⟩,⟨false,61352⟩⟩, ⟨⟨true,6901⟩,⟨true,6483⟩⟩,
        ⟨⟨false,578⟩,⟨false,966⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6125466384699⟩,⟨false,6127008558812⟩⟩, [
        ⟨⟨false,6101862750370⟩,⟨false,6103420766998⟩⟩,
        ⟨⟨true,502094721358⟩,⟨true,501633885633⟩⟩,
        ⟨⟨false,47039235341⟩,⟨false,47106547257⟩⟩, ⟨⟨true,4649129296⟩,⟨true,4640132739⟩⟩,
        ⟨⟨false,472715087⟩,⟨false,473871845⟩⟩, ⟨⟨true,49379495⟩,⟨true,49233526⟩⟩,
        ⟨⟨false,5211912⟩,⟨false,5230390⟩⟩, ⟨⟨true,561199⟩,⟨true,558586⟩⟩,
        ⟨⟨false,60332⟩,⟨false,61018⟩⟩, ⟨⟨true,6879⟩,⟨true,6413⟩⟩,
        ⟨⟨false,558⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6125466384699⟩,⟨false,6127008558812⟩⟩,
        ⟨⟨true,504423142632⟩,⟨true,503962443533⟩⟩,
        ⟨⟨false,47276475515⟩,⟨false,47343908080⟩⟩, ⟨⟨true,4673865718⟩,⟨true,4664843029⟩⟩,
        ⟨⟨false,475331163⟩,⟨false,476492094⟩⟩, ⟨⟨true,49660571⟩,⟨true,49514002⟩⟩,
        ⟨⟨false,5242286⟩,⟨false,5260848⟩⟩, ⟨⟨true,564531⟩,⟨true,561896⟩⟩,
        ⟨⟨false,60695⟩,⟨false,61384⟩⟩, ⟨⟨true,6918⟩,⟨true,6452⟩⟩,
        ⟨⟨false,562⟩,⟨false,998⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6203539306650⟩,⟨false,6205089695187⟩⟩, [
        ⟨⟨false,6179917578764⟩,⟨false,6181483888504⟩⟩,
        ⟨⟨true,500452511221⟩,⟨true,499987558243⟩⟩,
        ⟨⟨false,47075256680⟩,⟨false,47142733087⟩⟩, ⟨⟨true,4648308958⟩,⟨true,4639306648⟩⟩,
        ⟨⟨false,472734381⟩,⟨false,473891348⟩⟩, ⟨⟨true,49379051⟩,⟨true,49233031⟩⟩,
        ⟨⟨false,5211902⟩,⟨false,5230428⟩⟩, ⟨⟨true,561215⟩,⟨true,558554⟩⟩,
        ⟨⟨false,60316⟩,⟨false,61050⟩⟩, ⟨⟨true,6895⟩,⟨true,6381⟩⟩,
        ⟨⟨false,542⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6203539306650⟩,⟨false,6205089695187⟩⟩,
        ⟨⟨true,502780520305⟩,⟨true,502315705004⟩⟩,
        ⟨⟨false,47312506560⟩,⟨false,47380103610⟩⟩, ⟨⟨true,4673045146⟩,⟨true,4664016700⟩⟩,
        ⟨⟨false,475350464⟩,⟨false,476511606⟩⟩, ⟨⟨true,49660127⟩,⟨true,49513507⟩⟩,
        ⟨⟨false,5242276⟩,⟨false,5260886⟩⟩, ⟨⟨true,564547⟩,⟨true,561864⟩⟩,
        ⟨⟨false,60679⟩,⟨false,61416⟩⟩, ⟨⟨true,6934⟩,⟨true,6420⟩⟩,
        ⟨⟨false,546⟩,⟨false,1030⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6256343508981⟩,⟨false,6257901689256⟩⟩, [
        ⟨⟨false,6232686652762⟩,⟨false,6234260845698⟩⟩,
        ⟨⟨true,498543789828⟩,⟨true,498075957359⟩⟩,
        ⟨⟨false,47145298607⟩,⟨false,47212972303⟩⟩, ⟨⟨true,4645702494⟩,⟨true,4636689414⟩⟩,
        ⟨⟨false,472832658⟩,⟨false,473990217⟩⟩, ⟨⟨true,49375320⟩,⟨true,49229227⟩⟩,
        ⟨⟨false,5212023⟩,⟨false,5230597⟩⟩, ⟨⟨true,561231⟩,⟨true,558522⟩⟩,
        ⟨⟨false,60300⟩,⟨false,61082⟩⟩, ⟨⟨true,6911⟩,⟨true,6349⟩⟩,
        ⟨⟨false,526⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6256343508981⟩,⟨false,6257901689256⟩⟩,
        ⟨⟨true,500870491681⟩,⟨true,500402798563⟩⟩,
        ⟨⟨false,47382597790⟩,⟨false,47450392129⟩⟩, ⟨⟨true,4670436798⟩,⟨true,4661397582⟩⟩,
        ⟨⟨false,475448812⟩,⟨false,476610547⟩⟩, ⟨⟨true,49656392⟩,⟨true,49509701⟩⟩,
        ⟨⟨false,5242397⟩,⟨false,5261055⟩⟩, ⟨⟨true,564563⟩,⟨true,561832⟩⟩,
        ⟨⟨false,60663⟩,⟨false,61448⟩⟩, ⟨⟨true,6950⟩,⟨true,6388⟩⟩,
        ⟨⟨false,530⟩,⟨false,1062⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6291761608348⟩,⟨false,6293326525627⟩⟩, [
        ⟨⟨false,6268057624315⟩,⟨false,6269638638648⟩⟩,
        ⟨⟨true,496726829915⟩,⟨true,496256960987⟩⟩,
        ⟨⟨false,47239307577⟩,⟨false,47307176967⟩⟩, ⟨⟨true,4640803481⟩,⟨true,4631775774⟩⟩,
        ⟨⟨false,473089735⟩,⟨false,474248333⟩⟩, ⟨⟨true,49361759⟩,⟨true,49215553⟩⟩,
        ⟨⟨false,5212721⟩,⟨false,5231346⟩⟩, ⟨⟨true,561216⟩,⟨true,558459⟩⟩,
        ⟨⟨false,60284⟩,⟨false,61114⟩⟩, ⟨⟨true,6927⟩,⟨true,6317⟩⟩,
        ⟨⟨false,510⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6291761608348⟩,⟨false,6293326525627⟩⟩,
        ⟨⟨true,499051075937⟩,⟨true,498581348297⟩⟩,
        ⟨⟨false,47476735642⟩,⟨false,47544725686⟩⟩, ⟨⟨true,4665530978⟩,⟨true,4656477123⟩⟩,
        ⟨⟨false,475706248⟩,⟨false,476869029⟩⟩, ⟨⟨true,49642812⟩,⟨true,49496008⟩⟩,
        ⟨⟨false,5243096⟩,⟨false,5261804⟩⟩, ⟨⟨true,564548⟩,⟨true,561769⟩⟩,
        ⟨⟨false,60647⟩,⟨false,61480⟩⟩, ⟨⟨true,6966⟩,⟨true,6356⟩⟩,
        ⟨⟨false,514⟩,⟨false,1094⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6315321361152⟩,⟨false,6316891772059⟩⟩, [
        ⟨⟨false,6291564832109⟩,⟨false,6293151409067⟩⟩,
        ⟨⟨true,495160524364⟩,⟨true,494689203033⟩⟩,
        ⟨⟨false,47344121181⟩,⟨false,47412167142⟩⟩, ⟨⟨true,4633759150⟩,⟨true,4624714474⟩⟩,
        ⟨⟨false,473565190⟩,⟨false,474725301⟩⟩, ⟨⟨true,49329553⟩,⟨true,49183177⟩⟩,
        ⟨⟨false,5214889⟩,⟨false,5233573⟩⟩, ⟨⟨true,561089⟩,⟨true,558284⟩⟩,
        ⟨⟨false,60270⟩,⟨false,61148⟩⟩, ⟨⟨true,6943⟩,⟨true,6285⟩⟩,
        ⟨⟨false,494⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6315321361152⟩,⟨false,6316891772059⟩⟩,
        ⟨⟨true,497481239022⟩,⟨true,497010060817⟩⟩,
        ⟨⟨false,47581787608⟩,⟨false,47649954264⟩⟩, ⟨⟨true,4658470487⟩,⟨true,4649399653⟩⟩,
        ⟨⟨false,476182802⟩,⟨false,477347099⟩⟩, ⟨⟨true,49610532⟩,⟨true,49463558⟩⟩,
        ⟨⟨false,5245272⟩,⟨false,5264036⟩⟩, ⟨⟨true,564421⟩,⟨true,561594⟩⟩,
        ⟨⟨false,60633⟩,⟨false,61514⟩⟩, ⟨⟨true,6982⟩,⟨true,6324⟩⟩,
        ⟨⟨false,498⟩,⟨false,1126⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6330863290048⟩,⟨false,6332437997573⟩⟩, [
        ⟨⟨false,6307054438630⟩,⟨false,6308645364079⟩⟩,
        ⟨⟨true,493891047299⟩,⟨true,493418674622⟩⟩,
        ⟨⟨false,47448460510⟩,⟨false,47516657228⟩⟩, ⟨⟨true,4625158584⟩,⟨true,4616096296⟩⟩,
        ⟨⟨false,474276160⟩,⟨false,475438163⟩⟩, ⟨⟨true,49270635⟩,⟨true,49124023⟩⟩,
        ⟨⟨false,5219765⟩,⟨false,5238516⟩⟩, ⟨⟨true,560703⟩,⟨true,557849⟩⟩,
        ⟨⟨false,60280⟩,⟨false,61207⟩⟩, ⟨⟨true,6959⟩,⟨true,6253⟩⟩,
        ⟨⟨false,478⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6330863290048⟩,⟨false,6332437997573⟩⟩,
        ⟨⟨true,496207449040⟩,⟨true,495735221180⟩⟩,
        ⟨⟨false,47686483468⟩,⟨false,47754800964⟩⟩, ⟨⟨true,4649840359⟩,⟨true,4640751895⟩⟩,
        ⟨⟨false,476896231⟩,⟨false,478062423⟩⟩, ⟨⟨true,49551410⟩,⟨true,49404199⟩⟩,
        ⟨⟨false,5250166⟩,⟨false,5268995⟩⟩, ⟨⟨true,564034⟩,⟨true,561158⟩⟩,
        ⟨⟨false,60643⟩,⟨false,61573⟩⟩, ⟨⟨true,6998⟩,⟨true,6292⟩⟩,
        ⟨⟨false,482⟩,⟨false,1158⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6341031109269⟩,⟨false,6342609070896⟩⟩, [
        ⟨⟨false,6317174048330⟩,⟨false,6318768264284⟩⟩,
        ⟨⟨true,492905953248⟩,⟨true,492432806133⟩⟩,
        ⟨⟨false,47544550485⟩,⟨false,47612871305⟩⟩, ⟨⟨true,4615766274⟩,⟨true,4606686994⟩⟩,
        ⟨⟨false,475196106⟩,⟨false,476360249⟩⟩, ⟨⟨true,49180364⟩,⟨true,49033454⟩⟩,
        ⟨⟨false,5228621⟩,⟨false,5247449⟩⟩, ⟨⟨true,559853⟩,⟨true,556947⟩⟩,
        ⟨⟨false,60342⟩,⟨false,61317⟩⟩, ⟨⟨true,6975⟩,⟨true,6221⟩⟩,
        ⟨⟨false,462⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6341031109269⟩,⟨false,6342609070896⟩⟩,
        ⟨⟨true,495217642645⟩,⟨true,494744641593⟩⟩,
        ⟨⟨false,47783034994⟩,⟨false,47851476733⟩⟩, ⟨⟨true,4640402746⟩,⟨true,4631297259⟩⟩,
        ⟨⟨false,477820633⟩,⟨false,478988970⟩⟩, ⟨⟨true,49460699⟩,⟨true,49313191⟩⟩,
        ⟨⟨false,5259067⟩,⟨false,5277971⟩⟩, ⟨⟨true,563180⟩,⟨true,560253⟩⟩,
        ⟨⟨false,60706⟩,⟨false,61684⟩⟩, ⟨⟨true,7014⟩,⟨true,6260⟩⟩,
        ⟨⟨false,466⟩,⟨false,1190⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6347628002022⟩,⟨false,6349208364491⟩⟩, [
        ⟨⟨false,6323729006920⟩,⟨false,6325325647615⟩⟩,
        ⟨⟨true,492166582253⟩,⟨true,491692867186⟩⟩,
        ⟨⟨false,47628076632⟩,⟨false,47696496858⟩⟩, ⟨⟨true,4606315895⟩,⟨true,4597221079⟩⟩,
        ⟨⟨false,476266997⟩,⟨false,477433408⟩⟩, ⟨⟨true,49058842⟩,⟨true,48911583⟩⟩,
        ⟨⟨false,5242413⟩,⟨false,5261329⟩⟩, ⟨⟨true,558302⟩,⟨true,555345⟩⟩,
        ⟨⟨false,60497⟩,⟨false,61521⟩⟩, ⟨⟨true,6979⟩,⟨true,6176⟩⟩,
        ⟨⟨false,446⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6347628002022⟩,⟨false,6349208364491⟩⟩,
        ⟨⟨true,494473526978⟩,⟨true,493999958679⟩⟩,
        ⟨⟨false,47867098800⟩,⟨false,47935640121⟩⟩, ⟨⟨true,4630891341⟩,⟨true,4621770275⟩⟩,
        ⟨⟨false,478898461⟩,⟨false,480069074⟩⟩, ⟨⟨true,49338391⟩,⟨true,49190531⟩⟩,
        ⟨⟨false,5272950⟩,⟨false,5291941⟩⟩, ⟨⟨true,561622⟩,⟨true,558641⟩⟩,
        ⟨⟨false,60862⟩,⟨false,61888⟩⟩, ⟨⟨true,7017⟩,⟨true,6215⟩⟩,
        ⟨⟨false,450⟩,⟨false,1222⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5325330313860⟩,⟨false,5331744649711⟩⟩, [
        ⟨⟨false,5292921663370⟩,⟨false,5299340462376⟩⟩,
        ⟨⟨true,585164223655⟩,⟨true,584013437790⟩⟩,
        ⟨⟨false,64525984889⟩,⟨false,64702711459⟩⟩, ⟨⟨true,7163911064⟩,⟨true,7138797228⟩⟩,
        ⟨⟨false,790837721⟩,⟨false,794244568⟩⟩, ⟨⟨true,88171316⟩,⟨true,87723124⟩⟩,
        ⟨⟨false,9743085⟩,⟨false,9800805⟩⟩, ⟨⟨true,1090826⟩,⟨true,1083477⟩⟩,
        ⟨⟨false,120625⟩,⟨false,121572⟩⟩, ⟨⟨true,13582⟩,⟨true,13429⟩⟩,
        ⟨⟨false,1476⟩,⟨false,1543⟩⟩, ⟨⟨true,196⟩,⟨true,140⟩⟩], [
        ⟨⟨false,5325330313860⟩,⟨false,5331744649711⟩⟩,
        ⟨⟨true,588752058839⟩,⟨true,587598979325⟩⟩,
        ⟨⟨false,64923195206⟩,⟨false,65100488857⟩⟩, ⟨⟨true,7208069792⟩,⟨true,7182857863⟩⟩,
        ⟨⟨false,795731423⟩,⟨false,799153121⟩⟩, ⟨⟨true,88717624⟩,⟨true,88267344⟩⟩,
        ⟨⟨false,9803680⟩,⟨false,9861686⟩⟩, ⟨⟨true,1097613⟩,⟨true,1090234⟩⟩,
        ⟨⟨false,121376⟩,⟨false,122333⟩⟩, ⟨⟨true,13669⟩,⟨true,13513⟩⟩,
        ⟨⟨false,1485⟩,⟨false,1550⟩⟩, ⟨⟨true,197⟩,⟨true,141⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8693568707980⟩,⟨false,8703540006956⟩⟩, [
        ⟨⟨false,8645573828021⟩,⟨false,8655555671952⟩⟩,
        ⟨⟨true,908136144442⟩,⟨true,906376744566⟩⟩,
        ⟨⟨false,95577365339⟩,⟨false,95838768097⟩⟩, ⟨⟨true,10170934328⟩,⟨true,10135094022⟩⟩,
        ⟨⟨false,1080469541⟩,⟨false,1085164388⟩⟩, ⟨⟨true,116365596⟩,⟨true,115767941⟩⟩,
        ⟨⟨false,12463204⟩,⟨false,12537892⟩⟩, ⟨⟨true,1356998⟩,⟨true,1347726⟩⟩,
        ⟨⟨false,146325⟩,⟨false,147512⟩⟩, ⟨⟨true,16135⟩,⟨true,15910⟩⟩,
        ⟨⟨false,1694⟩,⟨false,1815⟩⟩, ⟨⟨true,245⟩,⟨true,138⟩⟩], [
        ⟨⟨false,8693568707980⟩,⟨false,8703540006956⟩⟩,
        ⟨⟨true,913228674878⟩,⟨true,911466287679⟩⟩,
        ⟨⟨false,96119958479⟩,⟨false,96382121142⟩⟩, ⟨⟨true,10229201522⟩,⟨true,10193232076⟩⟩,
        ⟨⟨false,1086728657⟩,⟨false,1091442584⟩⟩, ⟨⟨true,117045092⟩,⟨true,116444816⟩⟩,
        ⟨⟨false,12536711⟩,⟨false,12611743⟩⟩, ⟨⟨true,1365050⟩,⟨true,1355742⟩⟩,
        ⟨⟨false,147198⟩,⟨false,148397⟩⟩, ⟨⟨true,16234⟩,⟨true,16007⟩⟩,
        ⟨⟨false,1704⟩,⟨false,1823⟩⟩, ⟨⟨true,246⟩,⟨true,139⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10805625573339⟩,⟨false,10817513853405⟩⟩, [
        ⟨⟨false,10750532322541⟩,⟨false,10762435986985⟩⟩,
        ⟨⟨true,1080809433847⟩,⟨true,1078734362573⟩⟩,
        ⟨⟨false,109725600611⟩,⟨false,110026172699⟩⟩,
        ⟨⟨true,11339508128⟩,⟨true,11299331900⟩⟩, ⟨⟨false,1176504389⟩,⟨false,1181650527⟩⟩,
        ⟨⟨true,124351197⟩,⟨true,123708307⟩⟩, ⟨⟨false,13121229⟩,⟨false,13200367⟩⟩,
        ⟨⟨true,1412095⟩,⟨true,1402365⟩⟩, ⟨⟨false,150853⟩,⟨false,152123⟩⟩,
        ⟨⟨true,16542⟩,⟨true,16263⟩⟩, ⟨⟨false,1699⟩,⟨false,1872⟩⟩, ⟨⟨true,277⟩,⟨true,122⟩⟩], [
        ⟨⟨false,10805625573339⟩,⟨false,10817513853405⟩⟩,
        ⟨⟨true,1086486242665⟩,⟨true,1084408024465⟩⟩,
        ⟨⟨false,110316376488⟩,⟨false,110617768540⟩⟩,
        ⟨⟨true,11401768126⟩,⟨true,11361453845⟩⟩, ⟨⟨false,1183093665⟩,⟨false,1188259955⟩⟩,
        ⟨⟨true,125058233⟩,⟨true,124412605⟩⟩, ⟨⟨false,13197021⟩,⟨false,13276513⟩⟩,
        ⟨⟨true,1420340⟩,⟨true,1410571⟩⟩, ⟨⟨false,151741⟩,⟨false,153025⟩⟩,
        ⟨⟨true,16644⟩,⟨true,16360⟩⟩, ⟨⟨false,1709⟩,⟨false,1880⟩⟩, ⟨⟨true,278⟩,⟨true,123⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12118595881207⟩,⟨false,12131481118722⟩⟩, [
        ⟨⟨false,12060495322594⟩,⟨false,12073399079607⟩⟩,
        ⟨⟨true,1169430477233⟩,⟨true,1167194366051⟩⟩,
        ⟨⟨false,115721395393⟩,⟨false,116039378060⟩⟩,
        ⟨⟨true,11749017247⟩,⟨true,11707203914⟩⟩, ⟨⟨false,1204348791⟩,⟨false,1209638373⟩⟩,
        ⟨⟨true,126270672⟩,⟨true,125615699⟩⟩, ⟨⟨false,13252309⟩,⟨false,13332463⟩⟩,
        ⟨⟨true,1421232⟩,⟨true,1411387⟩⟩, ⟨⟨false,151456⟩,⟨false,152780⟩⟩,
        ⟨⟨true,16611⟩,⟨true,16282⟩⟩, ⟨⟨false,1683⟩,⟨false,1904⟩⟩, ⟨⟨true,309⟩,⟨true,106⟩⟩], [
        ⟨⟨false,12118595881207⟩,⟨false,12131481118722⟩⟩,
        ⟨⟨true,1175311877370⟩,⟨true,1173072605248⟩⟩,
        ⟨⟨false,116326137346⟩,⟨false,116644956799⟩⟩,
        ⟨⟨true,11812236224⟩,⟨true,11770282575⟩⟩, ⟨⟨false,1211003823⟩,⟨false,1216313792⟩⟩,
        ⟨⟨true,126982262⟩,⟨true,126324531⟩⟩, ⟨⟨false,13328413⟩,⟨false,13408925⟩⟩,
        ⟨⟨true,1429500⟩,⟨true,1419613⟩⟩, ⟨⟨false,152345⟩,⟨false,153682⟩⟩,
        ⟨⟨true,16713⟩,⟨true,16379⟩⟩, ⟨⟨false,1693⟩,⟨false,1912⟩⟩, ⟨⟨true,310⟩,⟨true,107⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12927786267567⟩,⟨false,12941165971357⟩⟩, [
        ⟨⟨false,12868536371914⟩,⟨false,12881936336456⟩⟩,
        ⟨⟨true,1212412603728⟩,⟨true,1210095569213⟩⟩,
        ⟨⟨false,118012995660⟩,⟨false,118338308195⟩⟩,
        ⟨⟨true,11872706252⟩,⟨true,11830332489⟩⟩, ⟨⟨false,1211002012⟩,⟨false,1216331180⟩⟩,
        ⟨⟨true,126634813⟩,⟨true,125977135⟩⟩, ⟨⟨false,13272032⟩,⟨false,13352391⟩⟩,
        ⟨⟨true,1422349⟩,⟨true,1412446⟩⟩, ⟨⟨false,151492⟩,⟨false,152865⟩⟩,
        ⟨⟨true,16643⟩,⟨true,16266⟩⟩, ⟨⟨false,1667⟩,⟨false,1936⟩⟩, ⟨⟨true,341⟩,⟨true,90⟩⟩], [
        ⟨⟨false,12927786267567⟩,⟨false,12941165971357⟩⟩,
        ⟨⟨true,1218355748702⟩,⟨true,1216035562857⟩⟩,
        ⟨⟨false,118621074516⟩,⟨false,118947227982⟩⟩,
        ⟨⟨true,11936107003⟩,⟨true,11893592434⟩⟩, ⟨⟨false,1217666942⟩,⟨false,1223016539⟩⟩,
        ⟨⟨true,127346949⟩,⟨true,126686511⟩⟩, ⟨⟨false,13348165⟩,⟨false,13428884⟩⟩,
        ⟨⟨true,1430619⟩,⟨true,1420676⟩⟩, ⟨⟨false,152382⟩,⟨false,153767⟩⟩,
        ⟨⟨true,16745⟩,⟨true,16363⟩⟩, ⟨⟨false,1677⟩,⟨false,1944⟩⟩, ⟨⟨true,342⟩,⟨true,91⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13422202857273⟩,⟨false,13435811417780⟩⟩, [
        ⟨⟨false,13362579837682⟩,⟨false,13376209485556⟩⟩,
        ⟨⟨true,1231510493328⟩,⟨true,1229153142673⟩⟩,
        ⟨⟨false,118756698296⟩,⟨false,119084861815⟩⟩,
        ⟨⟨true,11902213524⟩,⟨true,11859674851⟩⟩, ⟨⟨false,1212171630⟩,⟨false,1217509576⟩⟩,
        ⟨⟨true,126682341⟩,⟨true,126024189⟩⟩, ⟨⟨false,13273922⟩,⟨false,13354346⟩⟩,
        ⟨⟨true,1422451⟩,⟨true,1412499⟩⟩, ⟨⟨false,151476⟩,⟨false,152897⟩⟩,
        ⟨⟨true,16675⟩,⟨true,16250⟩⟩, ⟨⟨false,1651⟩,⟨false,1968⟩⟩, ⟨⟨true,373⟩,⟨true,74⟩⟩], [
        ⟨⟨false,13422202857273⟩,⟨false,13435811417780⟩⟩,
        ⟨⟨true,1237468353611⟩,⟨true,1235107857567⟩⟩,
        ⟨⟨false,119365363965⟩,⟨false,119694369274⟩⟩,
        ⟨⟨true,11965637970⟩,⟨true,11922958409⟩⟩, ⟨⟨false,1218837520⟩,⟨false,1224195894⟩⟩,
        ⟨⟨true,127394517⟩,⟨true,126733604⟩⟩, ⟨⟨false,13350057⟩,⟨false,13430842⟩⟩,
        ⟨⟨true,1430721⟩,⟨true,1420729⟩⟩, ⟨⟨false,152366⟩,⟨false,153799⟩⟩,
        ⟨⟨true,16777⟩,⟨true,16347⟩⟩, ⟨⟨false,1661⟩,⟨false,1976⟩⟩, ⟨⟨true,374⟩,⟨true,75⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13721692539111⟩,⟨false,13735395370771⟩⟩, [
        ⟨⟨false,13661980441698⟩,⟨false,13675704672604⟩⟩,
        ⟨⟨true,1238708628081⟩,⟨true,1236331117311⟩⟩,
        ⟨⟨false,118934031856⟩,⟨false,119263157249⟩⟩,
        ⟨⟨true,11906749291⟩,⟨true,11864173863⟩⟩, ⟨⟨false,1212288404⟩,⟨false,1217627669⟩⟩,
        ⟨⟨true,126685495⟩,⟨true,126027263⟩⟩, ⟨⟨false,13273981⟩,⟨false,13354455⟩⟩,
        ⟨⟨true,1422483⟩,⟨true,1412483⟩⟩, ⟨⟨false,151460⟩,⟨false,152929⟩⟩,
        ⟨⟨true,16707⟩,⟨true,16234⟩⟩, ⟨⟨false,1635⟩,⟨false,2000⟩⟩, ⟨⟨true,405⟩,⟨true,58⟩⟩], [
        ⟨⟨false,13721692539111⟩,⟨false,13735395370771⟩⟩,
        ⟨⟨true,1244668746726⟩,⟨true,1242288091990⟩⟩,
        ⟨⟨false,119542756187⟩,⟨false,119872723502⟩⟩,
        ⟨⟨true,11970175298⟩,⟨true,11927458974⟩⟩, ⟨⟨false,1218954336⟩,⟨false,1224314029⟩⟩,
        ⟨⟨true,127397673⟩,⟨true,126736680⟩⟩, ⟨⟨false,13350116⟩,⟨false,13430951⟩⟩,
        ⟨⟨true,1430753⟩,⟨true,1420713⟩⟩, ⟨⟨false,152350⟩,⟨false,153831⟩⟩,
        ⟨⟨true,16809⟩,⟨true,16331⟩⟩, ⟨⟨false,1645⟩,⟨false,2008⟩⟩, ⟨⟨true,406⟩,⟨true,59⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13901545338749⟩,⟨false,13915278157962⟩⟩, [
        ⟨⟨false,13841823797086⟩,⟨false,13855578079504⟩⟩,
        ⟨⟨true,1240390161762⟩,⟨true,1238002333835⟩⟩,
        ⟨⟨false,118952746306⟩,⟨false,119282090416⟩⟩,
        ⟨⟨true,11906983958⟩,⟨true,11864404480⟩⟩, ⟨⟨false,1212291388⟩,⟨false,1217630763⟩⟩,
        ⟨⟨true,126685564⟩,⟨true,126027282⟩⟩, ⟨⟨false,13273965⟩,⟨false,13354487⟩⟩,
        ⟨⟨true,1422515⟩,⟨true,1412467⟩⟩, ⟨⟨false,151444⟩,⟨false,152961⟩⟩,
        ⟨⟨true,16739⟩,⟨true,16218⟩⟩, ⟨⟨false,1619⟩,⟨false,2032⟩⟩, ⟨⟨true,437⟩,⟨true,42⟩⟩], [
        ⟨⟨false,13901545338749⟩,⟨false,13915278157962⟩⟩,
        ⟨⟨true,1246350396737⟩,⟨true,1243959424829⟩⟩,
        ⟨⟨false,119561472150⟩,⟨false,119891658196⟩⟩,
        ⟨⟨true,11970409985⟩,⟨true,11927689610⟩⟩, ⟨⟨false,1218957320⟩,⟨false,1224317124⟩⟩,
        ⟨⟨true,127397742⟩,⟨true,126736699⟩⟩, ⟨⟨false,13350100⟩,⟨false,13430983⟩⟩,
        ⟨⟨true,1430785⟩,⟨true,1420697⟩⟩, ⟨⟨false,152334⟩,⟨false,153863⟩⟩,
        ⟨⟨true,16841⟩,⟨true,16315⟩⟩, ⟨⟨false,1629⟩,⟨false,2040⟩⟩, ⟨⟨true,438⟩,⟨true,43⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14008615620209⟩,⟨false,14022365292707⟩⟩, [
        ⟨⟨false,13948891516192⟩,⟨false,13962662677776⟩⟩,
        ⟨⟨true,1239810153781⟩,⟨true,1237416383617⟩⟩,
        ⟨⟨false,118957808780⟩,⟨false,119287225372⟩⟩,
        ⟨⟨true,11906934262⟩,⟨true,11864353737⟩⟩, ⟨⟨false,1212291893⟩,⟨false,1217631326⟩⟩,
        ⟨⟨true,126685579⟩,⟨true,126027249⟩⟩, ⟨⟨false,13273949⟩,⟨false,13354519⟩⟩,
        ⟨⟨true,1422532⟩,⟨true,1412436⟩⟩, ⟨⟨false,151428⟩,⟨false,152993⟩⟩,
        ⟨⟨true,16756⟩,⟨true,16187⟩⟩, ⟨⟨false,1603⟩,⟨false,2064⟩⟩, ⟨⟨true,454⟩,⟨true,11⟩⟩], [
        ⟨⟨false,14008615620209⟩,⟨false,14022365292707⟩⟩,
        ⟨⟨true,1245770363532⟩,⟨true,1243373449617⟩⟩,
        ⟨⟨false,119566534890⟩,⟨false,119896793420⟩⟩,
        ⟨⟨true,11970360285⟩,⟨true,11927638863⟩⟩, ⟨⟨false,1218957825⟩,⟨false,1224317687⟩⟩,
        ⟨⟨true,127397757⟩,⟨true,126736666⟩⟩, ⟨⟨false,13350084⟩,⟨false,13431015⟩⟩,
        ⟨⟨true,1430802⟩,⟨true,1420666⟩⟩, ⟨⟨false,152318⟩,⟨false,153895⟩⟩,
        ⟨⟨true,16858⟩,⟨true,16284⟩⟩, ⟨⟨false,1613⟩,⟨false,2072⟩⟩, ⟨⟨true,455⟩,⟨true,12⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14071803068897⟩,⟨false,14085572686635⟩⟩, [
        ⟨⟨false,14012065349167⟩,⟨false,14025856523879⟩⟩,
        ⟨⟨true,1238530110584⟩,⟨true,1236132387530⟩⟩,
        ⟨⟨false,118984894245⟩,⟨false,119314460188⟩⟩,
        ⟨⟨true,11906338136⟩,⟨true,11863752720⟩⟩, ⟨⟨false,1212305459⟩,⟨false,1217645072⟩⟩,
        ⟨⟨true,126685285⟩,⟨true,126026903⟩⟩, ⟨⟨false,13273936⟩,⟨false,13354554⟩⟩,
        ⟨⟨true,1422548⟩,⟨true,1412404⟩⟩, ⟨⟨false,151412⟩,⟨false,153025⟩⟩,
        ⟨⟨true,16772⟩,⟨true,16155⟩⟩, ⟨⟨false,1587⟩,⟨false,2096⟩⟩, ⟨⟨true,470⟩,⟨false,21⟩⟩], [
        ⟨⟨false,14071803068897⟩,⟨false,14085572686635⟩⟩,
        ⟨⟨true,1244490020618⟩,⟨true,1242089154601⟩⟩,
        ⟨⟨false,119593627182⟩,⟨false,119924035067⟩⟩,
        ⟨⟨true,11969764000⟩,⟨true,11927037685⟩⟩, ⟨⟨false,1218971393⟩,⟨false,1224331437⟩⟩,
        ⟨⟨true,127397463⟩,⟨true,126736320⟩⟩, ⟨⟨false,13350071⟩,⟨false,13431050⟩⟩,
        ⟨⟨true,1430818⟩,⟨true,1420634⟩⟩, ⟨⟨false,152302⟩,⟨false,153927⟩⟩,
        ⟨⟨true,16874⟩,⟨true,16252⟩⟩, ⟨⟨false,1597⟩,⟨false,2104⟩⟩, ⟨⟨true,471⟩,⟨false,20⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14108772114337⟩,⟨false,14122559418574⟩⟩, [
        ⟨⟨false,14049011097946⟩,⟨false,14062820028340⟩⟩,
        ⟨⟨true,1237230079879⟩,⟨true,1234829610459⟩⟩,
        ⟨⟨false,119031315227⟩,⟨false,119361056548⟩⟩,
        ⟨⟨true,11904656461⟩,⟨true,11862062048⟩⟩, ⟨⟨false,1212367209⟩,⟨false,1217707292⟩⟩,
        ⟨⟨true,126683011⟩,⟨true,126024560⟩⟩, ⟨⟨false,13274000⟩,⟨false,13354668⟩⟩,
        ⟨⟨true,1422564⟩,⟨true,1412372⟩⟩, ⟨⟨false,151396⟩,⟨false,153057⟩⟩,
        ⟨⟨true,16788⟩,⟨true,16123⟩⟩, ⟨⟨false,1571⟩,⟨false,2128⟩⟩, ⟨⟨true,486⟩,⟨false,53⟩⟩], [
        ⟨⟨false,14108772114337⟩,⟨false,14122559418574⟩⟩,
        ⟨⟨true,1243189146016⟩,⟨true,1240785534681⟩⟩,
        ⟨⟨false,119640079163⟩,⟨false,119970662431⟩⟩,
        ⟨⟨true,11968081172⟩,⟨true,11925345859⟩⟩, ⟨⟨false,1219033185⟩,⟨false,1224393700⟩⟩,
        ⟨⟨true,127395187⟩,⟨true,126733975⟩⟩, ⟨⟨false,13350135⟩,⟨false,13431164⟩⟩,
        ⟨⟨true,1430834⟩,⟨true,1420602⟩⟩, ⟨⟨false,152286⟩,⟨false,153959⟩⟩,
        ⟨⟨true,16890⟩,⟨true,16220⟩⟩, ⟨⟨false,1581⟩,⟨false,2136⟩⟩, ⟨⟨true,487⟩,⟨false,52⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14130215393183⟩,⟨false,14144016543177⟩⟩, [
        ⟨⟨false,14070427116776⟩,⟨false,14084249946703⟩⟩,
        ⟨⟨true,1236155155219⟩,⟨true,1233752735604⟩⟩,
        ⟨⟨false,119085661657⟩,⟨false,119415571491⟩⟩,
        ⟨⟨true,11901888638⟩,⟨true,11859282230⟩⟩, ⟨⟨false,1212509172⟩,⟨false,1217850078⟩⟩,
        ⟨⟨true,126675700⟩,⟨true,126017152⟩⟩, ⟨⟨false,13274357⟩,⟨false,13355075⟩⟩,
        ⟨⟨true,1422568⟩,⟨true,1412328⟩⟩, ⟨⟨false,151380⟩,⟨false,153089⟩⟩,
        ⟨⟨true,16804⟩,⟨true,16091⟩⟩, ⟨⟨false,1555⟩,⟨false,2160⟩⟩, ⟨⟨true,502⟩,⟨false,85⟩⟩], [
        ⟨⟨false,14130215393183⟩,⟨false,14144016543177⟩⟩,
        ⟨⟨true,1242112833077⟩,⟨true,1239707272454⟩⟩,
        ⟨⟨false,119694496806⟩,⟨false,120025248630⟩⟩,
        ⟨⟨true,11965309668⟩,⟨true,11922562357⟩⟩, ⟨⟨false,1219175339⟩,⟨false,1224536678⟩⟩,
        ⟨⟨true,127387865⟩,⟨true,126726557⟩⟩, ⟨⟨false,13350492⟩,⟨false,13431573⟩⟩,
        ⟨⟨true,1430838⟩,⟨true,1420558⟩⟩, ⟨⟨false,152270⟩,⟨false,153991⟩⟩,
        ⟨⟨true,16906⟩,⟨true,16188⟩⟩, ⟨⟨false,1565⟩,⟨false,2168⟩⟩, ⟨⟨true,503⟩,⟨false,84⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14142546148711⟩,⟨false,14156357378970⟩⟩, [
        ⟨⟨false,14082731461540⟩,⟨false,14096564406963⟩⟩,
        ⟨⟨true,1235351981199⟩,⟨true,1232948148552⟩⟩,
        ⟨⟨false,119138316879⟩,⟨false,119468373938⟩⟩,
        ⟨⟨true,11898421463⟩,⟨true,11855801775⟩⟩, ⟨⟨false,1212738458⟩,⟨false,1218080506⟩⟩,
        ⟨⟨true,126660493⟩,⟨true,126001810⟩⟩, ⟨⟨false,13275349⟩,⟨false,13356121⟩⟩,
        ⟨⟨true,1422524⟩,⟨true,1412235⟩⟩, ⟨⟨false,151364⟩,⟨false,153121⟩⟩,
        ⟨⟨true,16820⟩,⟨true,16059⟩⟩, ⟨⟨false,1539⟩,⟨false,2192⟩⟩, ⟨⟨true,518⟩,⟨false,117⟩⟩], [
        ⟨⟨false,14142546148711⟩,⟨false,14156357378970⟩⟩,
        ⟨⟨true,1241307919952⟩,⟨true,1238900946877⟩⟩,
        ⟨⟨false,119747267041⟩,⟨false,120078166173⟩⟩,
        ⟨⟨true,11961834854⟩,⟨true,11919074251⟩⟩, ⟨⟨false,1219405133⟩,⟨false,1224767613⟩⟩,
        ⟨⟨true,127372623⟩,⟨true,126711180⟩⟩, ⟨⟨false,13351489⟩,⟨false,13432622⟩⟩,
        ⟨⟨true,1430793⟩,⟨true,1420465⟩⟩, ⟨⟨false,152254⟩,⟨false,154023⟩⟩,
        ⟨⟨true,16922⟩,⟨true,16156⟩⟩, ⟨⟨false,1549⟩,⟨false,2200⟩⟩, ⟨⟨true,519⟩,⟨false,116⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14149575798977⟩,⟨false,14163394015355⟩⟩, [
        ⟨⟨false,14089738301519⟩,⟨false,14103578252655⟩⟩,
        ⟨⟨true,1234788376467⟩,⟨true,1232383524800⟩⟩,
        ⟨⟨false,119183782427⟩,⟨false,119513960689⟩⟩,
        ⟨⟨true,11894743152⟩,⟨true,11852110327⟩⟩, ⟨⟨false,1213036905⟩,⟨false,1218380310⟩⟩,
        ⟨⟨true,126636228⟩,⟨true,125977370⟩⟩, ⟨⟨false,13277307⟩,⟨false,13358142⟩⟩,
        ⟨⟨true,1422386⟩,⟨true,1412049⟩⟩, ⟨⟨false,151352⟩,⟨false,153157⟩⟩,
        ⟨⟨true,16836⟩,⟨true,16027⟩⟩, ⟨⟨false,1523⟩,⟨false,2224⟩⟩, ⟨⟨true,534⟩,⟨false,149⟩⟩], [
        ⟨⟨false,14149575798977⟩,⟨false,14163394015355⟩⟩,
        ⟨⟨true,1240742469728⟩,⟨true,1238334477649⟩⟩,
        ⟨⟨false,119792882326⟩,⟨false,120123902810⟩⟩,
        ⟨⟨true,11958144356⟩,⟨true,11915370595⟩⟩, ⟨⟨false,1219704575⟩,⟨false,1225068412⟩⟩,
        ⟨⟨true,127348278⟩,⟨true,126686659⟩⟩, ⟨⟨false,13353452⟩,⟨false,13434648⟩⟩,
        ⟨⟨true,1430655⟩,⟨true,1420279⟩⟩, ⟨⟨false,152242⟩,⟨false,154060⟩⟩,
        ⟨⟨true,16938⟩,⟨true,16124⟩⟩, ⟨⟨false,1533⟩,⟨false,2232⟩⟩, ⟨⟨true,535⟩,⟨false,148⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14153548842159⟩,⟨false,14167371725477⟩⟩, [
        ⟨⟨false,14093693136280⟩,⟨false,14107537763029⟩⟩,
        ⟨⟨true,1234410000092⟩,⟨true,1232004427696⟩⟩,
        ⟨⟨false,119220058454⟩,⟨false,119550332694⟩⟩,
        ⟨⟨true,11891258115⟩,⟨true,11848613251⟩⟩, ⟨⟨false,1213372401⟩,⟨false,1218717258⟩⟩,
        ⟨⟨true,126603883⟩,⟨true,125944816⟩⟩, ⟨⟨false,13280412⟩,⟨false,13361313⟩⟩,
        ⟨⟨true,1422107⟩,⟨true,1411720⟩⟩, ⟨⟨false,151358⟩,⟨false,153211⟩⟩,
        ⟨⟨true,16852⟩,⟨true,15995⟩⟩, ⟨⟨false,1507⟩,⟨false,2256⟩⟩, ⟨⟨true,550⟩,⟨false,181⟩⟩], [
        ⟨⟨false,14153548842159⟩,⟨false,14167371725477⟩⟩,
        ⟨⟨true,1240362344007⟩,⟨true,1237953630714⟩⟩,
        ⟨⟨false,119829326768⟩,⟨false,120160443408⟩⟩,
        ⟨⟨true,11954643072⟩,⟨true,11911857239⟩⟩, ⟨⟨false,1220041642⟩,⟨false,1225406936⟩⟩,
        ⟨⟨true,127315779⟩,⟨true,126653952⟩⟩, ⟨⟨false,13356572⟩,⟨false,13437835⟩⟩,
        ⟨⟨true,1430374⟩,⟨true,1419947⟩⟩, ⟨⟨false,152248⟩,⟨false,154114⟩⟩,
        ⟨⟨true,16954⟩,⟨true,16092⟩⟩, ⟨⟨false,1517⟩,⟨false,2264⟩⟩, ⟨⟨true,551⟩,⟨false,180⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14155775012464⟩,⟨false,14169600923431⟩⟩, [
        ⟨⟨false,14095905596249⟩,⟨false,14109753252628⟩⟩,
        ⟨⟨true,1234164441468⟩,⟨true,1231758370414⟩⟩,
        ⟨⟨false,119247355170⟩,⟨false,119577703261⟩⟩,
        ⟨⟨true,11888219073⟩,⟨true,11845563804⟩⟩, ⟨⟨false,1213711263⟩,⟨false,1219057558⟩⟩,
        ⟨⟨true,126566060⟩,⟨true,125906761⟩⟩, ⟨⟨false,13284623⟩,⟨false,13365594⟩⟩,
        ⟨⟨true,1421657⟩,⟨true,1411219⟩⟩, ⟨⟨false,151387⟩,⟨false,153288⟩⟩,
        ⟨⟨true,16868⟩,⟨true,15963⟩⟩, ⟨⟨false,1491⟩,⟨false,2288⟩⟩, ⟨⟨true,566⟩,⟨false,213⟩⟩], [
        ⟨⟨false,14155775012464⟩,⟨false,14169600923431⟩⟩,
        ⟨⟨true,1240115258920⟩,⟨true,1237706046152⟩⟩,
        ⟨⟨false,119856793700⟩,⟨false,120187984400⟩⟩,
        ⟨⟨true,11951585020⟩,⟨true,11908788744⟩⟩, ⟨⟨false,1220382631⟩,⟨false,1225749369⟩⟩,
        ⟨⟨true,127277717⟩,⟨true,126615658⟩⟩, ⟨⟨false,13360807⟩,⟨false,13442143⟩⟩,
        ⟨⟨true,1429920⟩,⟨true,1419443⟩⟩, ⟨⟨false,152277⟩,⟨false,154191⟩⟩,
        ⟨⟨true,16970⟩,⟨true,16060⟩⟩, ⟨⟨false,1501⟩,⟨false,2296⟩⟩, ⟨⟨true,567⟩,⟨false,212⟩⟩,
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
        (hz : (⟨⟨false,78536544841⟩,⟨false,88353612946⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,78536544841⟩,⟨false,88353612946⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z60B0
