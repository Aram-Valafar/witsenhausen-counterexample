import Discharge.CalEarly.P3Z54D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z54B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z54D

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

private def midA : Iv := ⟨⟨false,22554464218992⟩,⟨false,22556501219195⟩⟩
private def halfA : Iv := ⟨⟨false,4011050566671⟩,⟨false,4011113635550⟩⟩
private def midB : Iv := ⟨⟨false,30668785007039⟩,⟨false,30669835041580⟩⟩
private def halfB : Iv := ⟨⟨false,4102220186836⟩,⟨false,4103270221377⟩⟩
private def midDiff : Iv := ⟨⟨true,8114320788050⟩,⟨true,8113333822383⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137335328355⟩,⟨true,4137282806477⟩⟩,
    ⟨⟨false,131988950111⟩,⟨false,131989869025⟩⟩, ⟨⟨false,1173935312⟩,⟨false,1174026077⟩⟩,
    ⟨⟨true,13620328⟩,⟨true,13620209⟩⟩, ⟨⟨true,1042269⟩,⟨true,1042178⟩⟩,
    ⟨⟨false,10941⟩,⟨false,10944⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137282706524⟩,⟨false,4137335464207⟩⟩,
    ⟨⟨false,130378475896⟩,⟨false,130414456931⟩⟩, ⟨⟨false,1429112721⟩,⟨false,1429778253⟩⟩,
    ⟨⟨true,11932183⟩,⟨true,11919967⟩⟩, ⟨⟨true,1257509⟩,⟨true,1256278⟩⟩,
    ⟨⟨false,4963⟩,⟨false,4983⟩⟩, ⟨⟨false,1889⟩,⟨false,1897⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1806485003506⟩,⟨false,1807077442538⟩⟩, [
        ⟨⟨false,1795155468180⟩,⟨false,1795753275924⟩⟩,
        ⟨⟨true,201299380840⟩,⟨true,201139701822⟩⟩,
        ⟨⟨false,22567883921⟩,⟨false,22596430761⟩⟩, ⟨⟨true,2540001619⟩,⟨true,2535573737⟩⟩,
        ⟨⟨false,285264779⟩,⟨false,285903247⟩⟩, ⟨⟨true,32224680⟩,⟨true,32136583⟩⟩,
        ⟨⟨false,3625114⟩,⟨false,3636942⟩⟩, ⟨⟨true,411022⟩,⟨true,409443⟩⟩,
        ⟨⟨false,46292⟩,⟨false,46523⟩⟩, ⟨⟨true,5291⟩,⟨true,5220⟩⟩,
        ⟨⟨false,571⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1806485003506⟩,⟨false,1807077442538⟩⟩,
        ⟨⟨true,202572310396⟩,⟨true,202412621416⟩⟩,
        ⟨⟨false,22711094922⟩,⟨false,22739713325⟩⟩, ⟨⟨true,2556151391⟩,⟨true,2551707349⟩⟩,
        ⟨⟨false,287084726⟩,⟨false,287725952⟩⟩, ⟨⟨true,32430664⟩,⟨true,32342147⟩⟩,
        ⟨⟨false,3648364⟩,⟨false,3660246⟩⟩, ⟨⟨true,413665⟩,⟨true,412079⟩⟩,
        ⟨⟨false,46591⟩,⟨false,46822⟩⟩, ⟨⟨true,5326⟩,⟨true,5254⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3123885672751⟩,⟨false,3124860184937⟩⟩, [
        ⟨⟨false,3106287854039⟩,⟨false,3107271650613⟩⟩,
        ⟨⟨true,329277173861⟩,⟨true,329012206463⟩⟩,
        ⟨⟨false,35061938072⟩,⟨false,35107548286⟩⟩, ⟨⟨true,3765324765⟩,⟨true,3758546887⟩⟩,
        ⟨⟨false,405189273⟩,⟨false,406126497⟩⟩, ⟨⟨true,44041447⟩,⟨true,43917103⟩⟩,
        ⟨⟨false,4784343⟩,⟨false,4800462⟩⟩, ⟨⟨true,525797⟩,⟨true,523695⟩⟩,
        ⟨⟨false,57555⟩,⟨false,57882⟩⟩, ⟨⟨true,6438⟩,⟨true,6312⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3123885672751⟩,⟨false,3124860184937⟩⟩,
        ⟨⟨true,331163633601⟩,⟨true,330898697993⟩⟩,
        ⟨⟨false,35265316280⟩,⟨false,35311028257⟩⟩, ⟨⟨true,3787391398⟩,⟨true,3780590947⟩⟩,
        ⟨⟨false,407590832⟩,⟨false,408531790⟩⟩, ⟨⟨true,44304893⟩,⟨true,44180000⟩⟩,
        ⟨⟨false,4813252⟩,⟨false,4829446⟩⟩, ⟨⟨true,529004⟩,⟨true,526889⟩⟩,
        ⟨⟨false,57909⟩,⟨false,58236⟩⟩, ⟨⟨true,6478⟩,⟨true,6352⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4076663269252⟩,⟨false,4077878011440⟩⟩, [
        ⟨⟨false,4055781667790⟩,⟨false,4057008370481⟩⟩,
        ⟨⟨true,408098285133⟩,⟨true,407764212095⟩⟩,
        ⟨⟨false,41610425280⟩,⟨false,41665971650⟩⟩, ⟨⟨true,4312414965⟩,⟨true,4304449489⟩⟩,
        ⟨⟨false,450810398⟩,⟨false,451877765⟩⟩, ⟨⟨true,47876865⟩,⟨true,47738931⟩⟩,
        ⟨⟨false,5105259⟩,⟨false,5122776⟩⟩, ⟨⟨true,552961⟩,⟨true,550691⟩⟩,
        ⟨⟨false,59810⟩,⟨false,60197⟩⟩, ⟨⟨true,6657⟩,⟨true,6481⟩⟩,
        ⟨⟨false,649⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4076663269252⟩,⟨false,4077878011440⟩⟩,
        ⟨⟨true,410258450886⟩,⟨true,409924452039⟩⟩,
        ⟨⟨false,41836680838⟩,⟨false,41892340934⟩⟩, ⟨⟨true,4336400468⟩,⟨true,4328410079⟩⟩,
        ⟨⟨false,453372896⟩,⟨false,454444303⟩⟩, ⟨⟨true,48153891⟩,⟨true,48015375⟩⟩,
        ⟨⟨false,5135309⟩,⟨false,5152910⟩⟩, ⟨⟨true,556264⟩,⟨true,553981⟩⟩,
        ⟨⟨false,60172⟩,⟨false,60559⟩⟩, ⟨⟨true,6698⟩,⟨true,6521⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4760032358734⟩,⟨false,4761393546540⟩⟩, [
        ⟨⟨false,4737551084497⟩,⟨false,4738925944912⟩⟩,
        ⟨⟨true,454697764119⟩,⟨true,454318410534⟩⟩,
        ⟨⟨false,44801461228⟩,⟨false,44862604434⟩⟩, ⟨⟨true,4532523117⟩,⟨true,4523995274⟩⟩,
        ⟨⟨false,465970474⟩,⟨false,467089348⟩⟩, ⟨⟨true,48931907⟩,⟨true,48789470⟩⟩,
        ⟨⟨false,5178294⟩,⟨false,5196220⟩⟩, ⟨⟨true,558110⟩,⟨true,555766⟩⟩,
        ⟨⟨false,60142⟩,⟨false,60580⟩⟩, ⟨⟨true,6706⟩,⟨true,6482⟩⟩,
        ⟨⟨false,633⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4760032358734⟩,⟨false,4761393546540⟩⟩,
        ⟨⟨true,456967960776⟩,⟨true,456588709815⟩⟩,
        ⟨⟨false,45035316651⟩,⟨false,45096577988⟩⟩, ⟨⟨true,4557036036⟩,⟨true,4548482515⟩⟩,
        ⟨⟨false,468569596⟩,⟨false,469692589⟩⟩, ⟨⟨true,49211496⟩,⟨true,49068469⟩⟩,
        ⟨⟨false,5208523⟩,⟨false,5226534⟩⟩, ⟨⟨true,561426⟩,⟨true,559069⟩⟩,
        ⟨⟨false,60505⟩,⟨false,60944⟩⟩, ⟨⟨true,6747⟩,⟨true,6522⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5246114047584⟩,⟨false,5247561033301⟩⟩, [
        ⟨⟨false,5222930483421⟩,⟨false,5224392153460⟩⟩,
        ⟨⟨true,480723728775⟩,⟨true,480314684724⟩⟩,
        ⟨⟨false,46202488270⟩,⟨false,46266637083⟩⟩, ⟨⟨true,4608729989⟩,⟨true,4599959897⟩⟩,
        ⟨⟨false,470113449⟩,⟨false,471250061⟩⟩, ⟨⟨true,49160371⟩,⟨true,49016675⟩⟩,
        ⟨⟨false,5190805⟩,⟨false,5208850⟩⟩, ⟨⟨true,558833⟩,⟨true,556435⟩⟩,
        ⟨⟨false,60156⟩,⟨false,60643⟩⟩, ⟨⟨true,6738⟩,⟨true,6466⟩⟩,
        ⟨⟨false,617⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5246114047584⟩,⟨false,5247561033301⟩⟩,
        ⟨⟨true,483031989418⟩,⟨true,482623062687⟩⟩,
        ⟨⟨false,46438420450⟩,⟨false,46502688858⟩⟩, ⟨⟨true,4633357018⟩,⟨true,4624561035⟩⟩,
        ⟨⟨false,472718854⟩,⟨false,473859596⟩⟩, ⟨⟨true,49440309⟩,⟨true,49296022⟩⟩,
        ⟨⟨false,5221055⟩,⟨false,5239181⟩⟩, ⟨⟨true,562150⟩,⟨true,559740⟩⟩,
        ⟨⟨false,60520⟩,⟨false,61007⟩⟩, ⟨⟨true,6779⟩,⟨true,6506⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5589002869356⟩,⟨false,5590497436379⟩⟩, [
        ⟨⟨false,5565558032597⟩,⟨false,5567067818976⟩⟩,
        ⟨⟨true,494024997951⟩,⟨true,493596409159⟩⟩,
        ⟨⟨false,46723542688⟩,⟨false,46789187168⟩⟩, ⟨⟨true,4629495133⟩,⟨true,4620635339⟩⟩,
        ⟨⟨false,470942655⟩,⟨false,472084168⟩⟩, ⟨⟨true,49194226⟩,⟨true,49050248⟩⟩,
        ⟨⟨false,5192155⟩,⟨false,5210259⟩⟩, ⟨⟨true,558914⟩,⟨true,556466⟩⟩,
        ⟨⟨false,60140⟩,⟨false,60675⟩⟩, ⟨⟨true,6770⟩,⟨true,6450⟩⟩,
        ⟨⟨false,601⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5589002869356⟩,⟨false,5590497436379⟩⟩,
        ⟨⟨true,496343620106⟩,⟨true,495915154301⟩⟩,
        ⟨⟨false,46959890659⟩,⟨false,47025655153⟩⟩, ⟨⟨true,4654139046⟩,⟨true,4645253321⟩⟩,
        ⟨⟨false,473548749⟩,⟨false,474694394⟩⟩, ⟨⟨true,49474194⟩,⟨true,49329624⟩⟩,
        ⟨⟨false,5222406⟩,⟨false,5240590⟩⟩, ⟨⟨true,562231⟩,⟨true,559772⟩⟩,
        ⟨⟨false,60504⟩,⟨false,61039⟩⟩, ⟨⟨true,6811⟩,⟨true,6490⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5828879272666⟩,⟨false,5830398083889⟩⟩, [
        ⟨⟨false,5805363459702⟩,⟨false,5806897722279⟩⟩,
        ⟨⟨true,499769734268⟩,⟨true,499328185367⟩⟩,
        ⟨⟨false,46864918398⟩,⟨false,46931205503⟩⟩, ⟨⟨true,4633105982⟩,⟨true,4624221222⟩⟩,
        ⟨⟨false,471035819⟩,⟨false,472178251⟩⟩, ⟨⟨true,49196748⟩,⟨true,49052699⟩⟩,
        ⟨⟨false,5192198⟩,⟨false,5210350⟩⟩, ⟨⟨true,558946⟩,⟨true,556450⟩⟩,
        ⟨⟨false,60124⟩,⟨false,60707⟩⟩, ⟨⟨true,6802⟩,⟨true,6434⟩⟩,
        ⟨⟨false,585⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5828879272666⟩,⟨false,5830398083889⟩⟩,
        ⟨⟨true,502090155273⟩,⟨true,501648730637⟩⟩,
        ⟨⟨false,47101313144⟩,⟨false,47167720352⟩⟩, ⟨⟨true,4657751144⟩,⟨true,4648840445⟩⟩,
        ⟨⟨false,473641946⟩,⟨false,474788510⟩⟩, ⟨⟨true,49476716⟩,⟨true,49332076⟩⟩,
        ⟨⟨false,5222449⟩,⟨false,5240681⟩⟩, ⟨⟨true,562263⟩,⟨true,559756⟩⟩,
        ⟨⟨false,60488⟩,⟨false,61071⟩⟩, ⟨⟨true,6843⟩,⟨true,6474⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5995301704516⟩,⟨false,5996831070238⟩⟩, [
        ⟨⟨false,5971777589950⟩,⟨false,5973322461409⟩⟩,
        ⟨⟨true,501271406535⟩,⟨true,500821174654⟩⟩,
        ⟨⟨false,46881376184⟩,⟨false,46947844091⟩⟩, ⟨⟨true,4633310165⟩,⟨true,4624422082⟩⟩,
        ⟨⟨false,471038400⟩,⟨false,472180924⟩⟩, ⟨⟨true,49196811⟩,⟨true,49052713⟩⟩,
        ⟨⟨false,5192182⟩,⟨false,5210382⟩⟩, ⟨⟨true,558978⟩,⟨true,556434⟩⟩,
        ⟨⟨false,60108⟩,⟨false,60739⟩⟩, ⟨⟨true,6834⟩,⟨true,6418⟩⟩,
        ⟨⟨false,569⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5995301704516⟩,⟨false,5996831070238⟩⟩,
        ⟨⟨true,503591928810⟩,⟨true,503141821183⟩⟩,
        ⟨⟨false,47117772239⟩,⟨false,47184360257⟩⟩, ⟨⟨true,4657955345⟩,⟨true,4649041323⟩⟩,
        ⟨⟨false,473644527⟩,⟨false,474791184⟩⟩, ⟨⟨true,49476779⟩,⟨true,49332090⟩⟩,
        ⟨⟨false,5222433⟩,⟨false,5240713⟩⟩, ⟨⟨true,562295⟩,⟨true,559740⟩⟩,
        ⟨⟨false,60472⟩,⟨false,61103⟩⟩, ⟨⟨true,6875⟩,⟨true,6458⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6109805068748⟩,⟨false,6111341654491⟩⟩, [
        ⟨⟨false,6086277811677⟩,⟨false,6087829930900⟩⟩,
        ⟨⟨true,500587324610⟩,⟨true,500131189785⟩⟩,
        ⟨⟨false,46887593400⟩,⟨false,46954141096⟩⟩, ⟨⟨true,4633246382⟩,⟨true,4624357084⟩⟩,
        ⟨⟨false,471039083⟩,⟨false,472181667⟩⟩, ⟨⟨true,49196824⟩,⟨true,49052678⟩⟩,
        ⟨⟨false,5192166⟩,⟨false,5210414⟩⟩, ⟨⟨true,558995⟩,⟨true,556403⟩⟩,
        ⟨⟨false,60092⟩,⟨false,60771⟩⟩, ⟨⟨true,6851⟩,⟨true,6387⟩⟩,
        ⟨⟨false,553⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6109805068748⟩,⟨false,6111341654491⟩⟩,
        ⟨⟨true,502907814553⟩,⟨true,502451804254⟩⟩,
        ⟨⟨false,47123989811⟩,⟨false,47190657618⟩⟩, ⟨⟨true,4657891559⟩,⟨true,4648976321⟩⟩,
        ⟨⟨false,473645210⟩,⟨false,474791927⟩⟩, ⟨⟨true,49476792⟩,⟨true,49332055⟩⟩,
        ⟨⟨false,5222417⟩,⟨false,5240745⟩⟩, ⟨⟨true,562312⟩,⟨true,559709⟩⟩,
        ⟨⟨false,60456⟩,⟨false,61135⟩⟩, ⟨⟨true,6892⟩,⟨true,6427⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6187932864347⟩,⟨false,6189477658867⟩⟩, [
        ⟨⟨false,6164387502119⟩,⟨false,6165947907972⟩⟩,
        ⟨⟨true,498943965523⟩,⟨true,498483752961⟩⟩,
        ⟨⟨false,46923639604⟩,⟨false,46990350116⟩⟩, ⟨⟨true,4632425492⟩,⟨true,4623530494⟩⟩,
        ⟨⟨false,471058391⟩,⟨false,472201181⟩⟩, ⟨⟨true,49196380⟩,⟨true,49052183⟩⟩,
        ⟨⟨false,5192156⟩,⟨false,5210452⟩⟩, ⟨⟨true,559011⟩,⟨true,556371⟩⟩,
        ⟨⟨false,60076⟩,⟨false,60803⟩⟩, ⟨⟨true,6867⟩,⟨true,6355⟩⟩,
        ⟨⟨false,537⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6187932864347⟩,⟨false,6189477658867⟩⟩,
        ⟨⟨true,501264043019⟩,⟨true,500803956024⟩⟩,
        ⟨⟨false,47160045721⟩,⟨false,47226876347⟩⟩, ⟨⟨true,4657070434⟩,⟨true,4648149496⟩⟩,
        ⟨⟨false,473664524⟩,⟨false,474811449⟩⟩, ⟨⟨true,49476348⟩,⟨true,49331560⟩⟩,
        ⟨⟨false,5222407⟩,⟨false,5240783⟩⟩, ⟨⟨true,562328⟩,⟨true,559677⟩⟩,
        ⟨⟨false,60440⟩,⟨false,61167⟩⟩, ⟨⟨true,6908⟩,⟨true,6395⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6240799657759⟩,⟨false,6242352244417⟩⟩, [
        ⟨⟨false,6217219129430⟩,⟨false,6218787417939⟩⟩,
        ⟨⟨true,497033057464⟩,⟨true,496569990667⟩⟩,
        ⟨⟨false,46993758904⟩,⟨false,47060664857⟩⟩, ⟨⟨true,4629816260⟩,⟨true,4620910595⟩⟩,
        ⟨⟨false,471156769⟩,⟨false,472300144⟩⟩, ⟨⟨true,49192644⟩,⟨true,49048376⟩⟩,
        ⟨⟨false,5192277⟩,⟨false,5210621⟩⟩, ⟨⟨true,559027⟩,⟨true,556339⟩⟩,
        ⟨⟨false,60060⟩,⟨false,60835⟩⟩, ⟨⟨true,6883⟩,⟨true,6323⟩⟩,
        ⟨⟨false,521⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6240799657759⟩,⟨false,6242352244417⟩⟩,
        ⟨⟨true,499351826374⟩,⟨true,498888886811⟩⟩,
        ⟨⟨false,47230214379⟩,⟨false,47297240436⟩⟩, ⟨⟨true,4654459318⟩,⟨true,4645527709⟩⟩,
        ⟨⟨false,473762973⟩,⟨false,474910483⟩⟩, ⟨⟨true,49472611⟩,⟨true,49327752⟩⟩,
        ⟨⟨false,5222528⟩,⟨false,5240953⟩⟩, ⟨⟨true,562344⟩,⟨true,559645⟩⟩,
        ⟨⟨false,60424⟩,⟨false,61199⟩⟩, ⟨⟨true,6924⟩,⟨true,6363⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6276276948110⟩,⟨false,6277836276344⟩⟩, [
        ⟨⟨false,6252649219477⟩,⟨false,6254224333105⟩⟩,
        ⟨⟨true,495213162390⟩,⟨true,494748074985⟩⟩,
        ⟨⟨false,47087914445⟩,⟨false,47155014432⟩⟩, ⟨⟨true,4624909888⟩,⟨true,4615989725⟩⟩,
        ⟨⟨false,471414214⟩,⟨false,472558623⟩⟩, ⟨⟨true,49179066⟩,⟨true,49034684⟩⟩,
        ⟨⟨false,5192976⟩,⟨false,5211370⟩⟩, ⟨⟨true,559012⟩,⟨true,556276⟩⟩,
        ⟨⟨false,60044⟩,⟨false,60867⟩⟩, ⟨⟨true,6899⟩,⟨true,6291⟩⟩,
        ⟨⟨false,505⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6276276948110⟩,⟨false,6277836276344⟩⟩,
        ⟨⟨true,497529471830⟩,⟨true,497064513573⟩⟩,
        ⟨⟨false,47324498988⟩,⟨false,47391719085⟩⟩, ⟨⟨true,4649546128⟩,⟨true,4640600013⟩⟩,
        ⟨⟨false,474020782⟩,⟨false,475169325⟩⟩, ⟨⟨true,49459009⟩,⟨true,49314039⟩⟩,
        ⟨⟨false,5223229⟩,⟨false,5241706⟩⟩, ⟨⟨true,562329⟩,⟨true,559582⟩⟩,
        ⟨⟨false,60408⟩,⟨false,61231⟩⟩, ⟨⟨true,6940⟩,⟨true,6331⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6299887600558⟩,⟨false,6301452429326⟩⟩, [
        ⟨⟨false,6276207221134⟩,⟨false,6277787903594⟩⟩,
        ⟨⟨true,493643575207⟩,⟨true,493177045098⟩⟩,
        ⟨⟨false,47192940759⟩,⟨false,47260215980⟩⟩, ⟨⟨true,4617851724⟩,⟨true,4608914731⟩⟩,
        ⟨⟨false,471890570⟩,⟨false,473036479⟩⟩, ⟨⟨true,49146802⟩,⟨true,49002251⟩⟩,
        ⟨⟨false,5195150⟩,⟨false,5213599⟩⟩, ⟨⟨true,558885⟩,⟨true,556101⟩⟩,
        ⟨⟨false,60030⟩,⟨false,60901⟩⟩, ⟨⟨true,6915⟩,⟨true,6259⟩⟩,
        ⟨⟨false,489⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6299887600558⟩,⟨false,6301452429326⟩⟩,
        ⟨⟨true,495956346409⟩,⟨true,495489947257⟩⟩,
        ⟨⟨false,47429764110⟩,⟨false,47497159480⟩⟩, ⟨⟨true,4642471777⟩,⟨true,4633508821⟩⟩,
        ⟨⟨false,474498241⟩,⟨false,475648286⟩⟩, ⟨⟨true,49426670⟩,⟨true,49281531⟩⟩,
        ⟨⟨false,5225408⟩,⟨false,5243945⟩⟩, ⟨⟨true,562202⟩,⟨true,559407⟩⟩,
        ⟨⟨false,60394⟩,⟨false,61265⟩⟩, ⟨⟨true,6956⟩,⟨true,6299⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6315470763317⟩,⟨false,6317039896501⟩⟩, [
        ⟨⟨false,6291737930956⟩,⟨false,6293322969150⟩⟩,
        ⟨⟨true,492370821314⟩,⟨true,491903245728⟩⟩,
        ⟨⟨false,47297541852⟩,⟨false,47364966824⟩⟩, ⟨⟨true,4609230205⟩,⟨true,4600275726⟩⟩,
        ⟨⟨false,472603220⟩,⟨false,473751008⟩⟩, ⟨⟨true,49087748⟩,⟨true,48942962⟩⟩,
        ⟨⟨false,5200038⟩,⟨false,5218553⟩⟩, ⟨⟨true,558498⟩,⟨true,555665⟩⟩,
        ⟨⟨false,60040⟩,⟨false,60960⟩⟩, ⟨⟨true,6931⟩,⟨true,6227⟩⟩,
        ⟨⟨false,473⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6315470763317⟩,⟨false,6317039896501⟩⟩,
        ⟨⟨true,494679269149⟩,⟨true,494211826185⟩⟩,
        ⟨⟨false,47534722569⟩,⟨false,47602267782⟩⟩, ⟨⟨true,4633820631⟩,⟨true,4624840170⟩⟩,
        ⟨⟨false,475213356⟩,⟨false,476365281⟩⟩, ⟨⟨true,49367410⟩,⟨true,49222037⟩⟩,
        ⟨⟨false,5230313⟩,⟨false,5248919⟩⟩, ⟨⟨true,561814⟩,⟨true,558970⟩⟩,
        ⟨⟨false,60405⟩,⟨false,61324⟩⟩, ⟨⟨true,6972⟩,⟨true,6267⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6325670601848⟩,⟨false,6327242996799⟩⟩, [
        ⟨⟨false,6301889416149⟩,⟨false,6303477752097⟩⟩,
        ⟨⟨true,491382700778⟩,⟨true,490914354075⟩⟩,
        ⟨⟨false,47393919575⟩,⟨false,47461467949⟩⟩, ⟨⟨true,4599810496⟩,⟨true,4590839135⟩⟩,
        ⟨⟨false,473525778⟩,⟨false,474675692⟩⟩, ⟨⟨true,48997228⟩,⟨true,48852145⟩⟩,
        ⟨⟨false,5208919⟩,⟨false,5227508⟩⟩, ⟨⟨true,557645⟩,⟨true,554762⟩⟩,
        ⟨⟨false,60102⟩,⟨false,61071⟩⟩, ⟨⟨true,6947⟩,⟨true,6195⟩⟩,
        ⟨⟨false,457⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6325670601848⟩,⟨false,6327242996799⟩⟩,
        ⟨⟨true,493686422577⟩,⟨true,493218209716⟩⟩,
        ⟨⟨false,47631563149⟩,⟨false,47699231900⟩⟩, ⟨⟨true,4624355495⟩,⟨true,4615358117⟩⟩,
        ⟨⟨false,476140381⟩,⟨false,477294437⟩⟩, ⟨⟨true,49276450⟩,⟨true,49130781⟩⟩,
        ⟨⟨false,5239239⟩,⟨false,5257921⟩⟩, ⟨⟨true,560958⟩,⟨true,558062⟩⟩,
        ⟨⟨false,60468⟩,⟨false,61435⟩⟩, ⟨⟨true,6988⟩,⟨true,6235⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6332291563268⟩,⟨false,6333866366000⟩⟩, [
        ⟨⟨false,6308468297661⟩,⟨false,6310059064981⟩⟩,
        ⟨⟨true,490640691947⟩,⟨true,490171779014⟩⟩,
        ⟨⟨false,47477736866⟩,⟨false,47545384184⟩⟩, ⟨⟨true,4590327950⟩,⟨true,4581341137⟩⟩,
        ⟨⟨false,474600225⟩,⟨false,475752398⟩⟩, ⟨⟨true,48875314⟩,⟨true,48729883⟩⟩,
        ⟨⟨false,5222753⟩,⟨false,5241429⟩⟩, ⟨⟨true,556091⟩,⟨true,553157⟩⟩,
        ⟨⟨false,60258⟩,⟨false,61275⟩⟩, ⟨⟨true,6950⟩,⟨true,6150⟩⟩,
        ⟨⟨false,441⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6332291563268⟩,⟨false,6333866366000⟩⟩,
        ⟨⟨true,492939652977⟩,⟨true,492470874567⟩⟩,
        ⟨⟨false,47715919880⟩,⟨false,47783687751⟩⟩, ⟨⟨true,4614811729⟩,⟨true,4605798854⟩⟩,
        ⟨⟨false,477221785⟩,⟨false,478378107⟩⟩, ⟨⟨true,49153742⟩,⟨true,49007725⟩⟩,
        ⟨⟨false,5253165⟩,⟨false,5271934⟩⟩, ⟨⟨true,559395⟩,⟨true,556442⟩⟩,
        ⟨⟨false,60624⟩,⟨false,61641⟩⟩, ⟨⟨true,6991⟩,⟨true,6190⟩⟩,
        ⟨⟨false,447⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5373056137541⟩,⟨false,5379529014201⟩⟩, [
        ⟨⟨false,5340140905778⟩,⟨false,5346618272795⟩⟩,
        ⟨⟨true,592338771598⟩,⟨true,591173960213⟩⟩,
        ⟨⟨false,65533319976⟩,⟨false,65712770617⟩⟩, ⟨⟨true,7299821601⟩,⟨true,7274238021⟩⟩,
        ⟨⟨false,808508568⟩,⟨false,811990472⟩⟩, ⟨⟨true,90439563⟩,⟨true,89980002⟩⟩,
        ⟨⟨false,10026809⟩,⟨false,10086193⟩⟩, ⟨⟨true,1126296⟩,⟨true,1118719⟩⟩,
        ⟨⟨false,124957⟩,⟨false,125943⟩⟩, ⟨⟨true,14118⟩,⟨true,13958⟩⟩,
        ⟨⟨false,1539⟩,⟨false,1605⟩⟩, ⟨⟨true,205⟩,⟨true,149⟩⟩], [
        ⟨⟨false,5373056137541⟩,⟨false,5379529014201⟩⟩,
        ⟨⟨true,595994751516⟩,⟨true,594827599628⟩⟩,
        ⟨⟨false,65939413681⟩,⟨false,66119444292⟩⟩, ⟨⟨true,7345117304⟩,⟨true,7319433102⟩⟩,
        ⟨⟨false,813544875⟩,⟨false,817042066⟩⟩, ⟨⟨true,91003659⟩,⟨true,90541927⟩⟩,
        ⟨⟨false,10089586⟩,⟨false,10149260⟩⟩, ⟨⟨true,1133358⟩,⟨true,1125743⟩⟩,
        ⟨⟨false,125745⟩,⟨false,126732⟩⟩, ⟨⟨true,14204⟩,⟨true,14046⟩⟩,
        ⟨⟨false,1549⟩,⟨false,1617⟩⟩, ⟨⟨true,205⟩,⟨true,151⟩⟩, ⟨⟨true,7⟩,⟨false,47⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8768054184618⟩,⟨false,8778113071662⟩⟩, [
        ⟨⟨false,8719324564279⟩,⟨false,8729394093259⟩⟩,
        ⟨⟨true,918948380199⟩,⟨true,917168106262⟩⟩,
        ⟨⟨false,97038780702⟩,⟨false,97304135863⟩⟩, ⟨⟨true,10360953069⟩,⟨true,10324451881⟩⟩,
        ⟨⟨false,1104331664⟩,⟨false,1109128830⟩⟩, ⟨⟨true,119332149⟩,⟨true,118719459⟩⟩,
        ⟨⟨false,12823560⟩,⟨false,12900386⟩⟩, ⟨⟨true,1400876⟩,⟨true,1391317⟩⟩,
        ⟨⟨false,151557⟩,⟨false,152791⟩⟩, ⟨⟨true,16770⟩,⟨true,16537⟩⟩,
        ⟨⟨false,1766⟩,⟨false,1891⟩⟩, ⟨⟨true,256⟩,⟨true,147⟩⟩], [
        ⟨⟨false,8768054184618⟩,⟨false,8778113071662⟩⟩,
        ⟨⟨true,924136155832⟩,⟨true,922352833817⟩⟩,
        ⟨⟨false,97593367200⟩,⟨false,97859499364⟩⟩, ⟨⟨true,10420706912⟩,⟨true,10384073276⟩⟩,
        ⟨⟨false,1110771871⟩,⟨false,1115588675⟩⟩, ⟨⟨true,120033642⟩,⟨true,119418230⟩⟩,
        ⟨⟨false,12899700⟩,⟨false,12976877⟩⟩, ⟨⟨true,1409249⟩,⟨true,1399646⟩⟩,
        ⟨⟨false,152472⟩,⟨false,153708⟩⟩, ⟨⟨true,16866⟩,⟨true,16636⟩⟩,
        ⟨⟨false,1779⟩,⟨false,1904⟩⟩, ⟨⟨true,256⟩,⟨true,150⟩⟩, ⟨⟨true,23⟩,⟨false,79⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10894630868981⟩,⟨false,10906620486752⟩⟩, [
        ⟨⟨false,10838706365290⟩,⟨false,10850711522332⟩⟩,
        ⟨⟨true,1093385283513⟩,⟨true,1091286091541⟩⟩,
        ⟨⟨false,111379226642⟩,⟨false,111684282587⟩⟩,
        ⟨⟨true,11549355133⟩,⟨true,11508444723⟩⟩, ⟨⟨false,1202321922⟩,⟨false,1207579528⟩⟩,
        ⟨⟨true,127507526⟩,⟨true,126848531⟩⟩, ⟨⟨false,13499472⟩,⟨false,13580866⟩⟩,
        ⟨⟨true,1457656⟩,⟨true,1447629⟩⟩, ⟨⟨false,156240⟩,⟨false,157557⟩⟩,
        ⟨⟨true,17193⟩,⟨true,16906⟩⟩, ⟨⟨false,1773⟩,⟨false,1948⟩⟩, ⟨⟨true,288⟩,⟨true,131⟩⟩], [
        ⟨⟨false,10894630868981⟩,⟨false,10906620486752⟩⟩,
        ⟨⟨true,1099167258637⟩,⟨true,1097064855741⟩⟩,
        ⟨⟨false,111982977486⟩,⟨false,112288871752⟩⟩,
        ⟨⟨true,11613196719⟩,⟨true,11572144729⟩⟩, ⟨⟨false,1209101266⟩,⟨false,1214379610⟩⟩,
        ⟨⟨true,128237406⟩,⟨true,127575562⟩⟩, ⟨⟨false,13577975⟩,⟨false,13659728⟩⟩,
        ⟨⟨true,1466226⟩,⟨true,1456156⟩⟩, ⟨⟨false,157171⟩,⟨false,158492⟩⟩,
        ⟨⟨true,17290⟩,⟨true,17007⟩⟩, ⟨⟨false,1787⟩,⟨false,1961⟩⟩, ⟨⟨true,288⟩,⟨true,134⟩⟩,
        ⟨⟨true,39⟩,⟨false,111⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12215153761749⟩,⟨false,12228146474835⟩⟩, [
        ⟨⟨false,12156184335946⟩,⟨false,12169195759699⟩⟩,
        ⟨⟨true,1182813977529⟩,⟨true,1180552250385⟩⟩,
        ⟨⟨false,117449969312⟩,⟨false,117772655172⟩⟩,
        ⟨⟨true,11965374450⟩,⟨true,11922800808⟩⟩, ⟨⟨false,1230703859⟩,⟨false,1236107686⟩⟩,
        ⟨⟨true,129470613⟩,⟨true,128799266⟩⟩, ⟨⟨false,13633978⟩,⟨false,13716418⟩⟩,
        ⟨⟨true,1467065⟩,⟨true,1456917⟩⟩, ⟨⟨false,156861⟩,⟨false,158233⟩⟩,
        ⟨⟨true,17262⟩,⟨true,16926⟩⟩, ⟨⟨false,1757⟩,⟨false,1980⟩⟩, ⟨⟨true,320⟩,⟨true,115⟩⟩], [
        ⟨⟨false,12215153761749⟩,⟨false,12228146474835⟩⟩,
        ⟨⟨true,1188803798186⟩,⟨true,1186538845685⟩⟩,
        ⟨⟨false,118067955952⟩,⟨false,118391497300⟩⟩,
        ⟨⟨true,12030196816⟩,⟨true,11987479280⟩⟩, ⟨⟨false,1237550679⟩,⟨false,1242975483⟩⟩,
        ⟨⟨true,130205184⟩,⟨true,129530964⟩⟩, ⟨⟨false,13712807⟩,⟨false,13795605⟩⟩,
        ⟨⟨true,1475654⟩,⟨true,1465464⟩⟩, ⟨⟨false,157793⟩,⟨false,159171⟩⟩,
        ⟨⟨true,17359⟩,⟨true,17027⟩⟩, ⟨⟨false,1771⟩,⟨false,1993⟩⟩, ⟨⟨true,320⟩,⟨true,118⟩⟩,
        ⟨⟨true,55⟩,⟨false,143⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13028048266121⟩,⟨false,13041537987484⟩⟩, [
        ⟨⟨false,12967916426127⟩,⟨false,12981426618356⟩⟩,
        ⟨⟨true,1226138504128⟩,⟨true,1223795184448⟩⟩,
        ⟨⟨false,119767631994⟩,⟨false,120097732850⟩⟩,
        ⟨⟨true,12090892967⟩,⟨true,12047750485⟩⟩, ⟨⟨false,1237478283⟩,⟨false,1242922426⟩⟩,
        ⟨⟨true,129842636⟩,⟨true,129168531⟩⟩, ⟨⟨false,13654194⟩,⟨false,13736847⟩⟩,
        ⟨⟨true,1468215⟩,⟨true,1458008⟩⟩, ⟨⟨false,156898⟩,⟨false,158319⟩⟩,
        ⟨⟨true,17294⟩,⟨true,16910⟩⟩, ⟨⟨false,1741⟩,⟨false,2012⟩⟩, ⟨⟨true,352⟩,⟨true,99⟩⟩], [
        ⟨⟨false,13028048266121⟩,⟨false,13041537987484⟩⟩,
        ⟨⟨true,1232190983217⟩,⟨true,1229844447873⟩⟩,
        ⟨⟨false,120389016344⟩,⟨false,120719976907⟩⟩,
        ⟨⟨true,12155901042⟩,⟨true,12112614171⟩⟩, ⟨⟨false,1244335248⟩,⟨false,1249800413⟩⟩,
        ⟨⟨true,130577769⟩,⟨true,129900790⟩⟩, ⟨⟨false,13733055⟩,⟨false,13816067⟩⟩,
        ⟨⟨true,1476805⟩,⟨true,1466558⟩⟩, ⟨⟨false,157830⟩,⟨false,159257⟩⟩,
        ⟨⟨true,17391⟩,⟨true,17011⟩⟩, ⟨⟨false,1755⟩,⟨false,2025⟩⟩, ⟨⟨true,352⟩,⟨true,102⟩⟩,
        ⟨⟨true,71⟩,⟨false,175⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13524121512142⟩,⟨false,13537841045913⟩⟩, [
        ⟨⟨false,13463612734272⟩,⟨false,13477353573856⟩⟩,
        ⟨⟨true,1245365856614⟩,⟨true,1242981928595⟩⟩,
        ⟨⟨false,120518934000⟩,⟨false,120851916129⟩⟩,
        ⟨⟨true,12120803563⟩,⟨true,12077493854⟩⟩, ⟨⟨false,1238667927⟩,⟨false,1244121000⟩⟩,
        ⟨⟨true,129891141⟩,⟨true,129216551⟩⟩, ⟨⟨false,13656127⟩,⟨false,13738848⟩⟩,
        ⟨⟨true,1468321⟩,⟨true,1458064⟩⟩, ⟨⟨false,156882⟩,⟨false,158351⟩⟩,
        ⟨⟨true,17326⟩,⟨true,16894⟩⟩, ⟨⟨false,1725⟩,⟨false,2044⟩⟩, ⟨⟨true,384⟩,⟨true,83⟩⟩], [
        ⟨⟨false,13524121512142⟩,⟨false,13537841045913⟩⟩,
        ⟨⟨true,1251433252184⟩,⟨true,1249046114505⟩⟩,
        ⟨⟨false,121140915207⟩,⟨false,121474757925⟩⟩,
        ⟨⟨true,12185835819⟩,⟨true,12142381640⟩⟩, ⟨⟨false,1245525874⟩,⟨false,1250999977⟩⟩,
        ⟨⟨true,130626317⟩,⟨true,129948852⟩⟩, ⟨⟨false,13734992⟩,⟨false,13818069⟩⟩,
        ⟨⟨true,1476911⟩,⟨true,1466615⟩⟩, ⟨⟨false,157814⟩,⟨false,159289⟩⟩,
        ⟨⟨true,17423⟩,⟨true,16995⟩⟩, ⟨⟨false,1739⟩,⟨false,2057⟩⟩, ⟨⟨true,384⟩,⟨true,86⟩⟩,
        ⟨⟨true,87⟩,⟨false,207⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13824231733765⟩,⟨false,13838045859885⟩⟩, [
        ⟨⟨false,13763633068913⟩,⟨false,13777468815601⟩⟩,
        ⟨⟨true,1252604141169⟩,⟨true,1250199927635⟩⟩,
        ⟨⟨false,120697877893⟩,⟨false,121031831166⟩⟩,
        ⟨⟨true,12125396431⟩,⟨true,12082049483⟩⟩, ⟨⟨false,1238786579⟩,⟨false,1244240998⟩⟩,
        ⟨⟨true,129894356⟩,⟨true,129219685⟩⟩, ⟨⟨false,13656188⟩,⟨false,13738957⟩⟩,
        ⟨⟨true,1468353⟩,⟨true,1458048⟩⟩, ⟨⟨false,156866⟩,⟨false,158383⟩⟩,
        ⟨⟨true,17358⟩,⟨true,16878⟩⟩, ⟨⟨false,1709⟩,⟨false,2076⟩⟩, ⟨⟨true,416⟩,⟨true,67⟩⟩], [
        ⟨⟨false,13824231733765⟩,⟨false,13838045859885⟩⟩,
        ⟨⟨true,1258673823528⟩,⟨true,1256266401774⟩⟩,
        ⟨⟨false,121319918699⟩,⟨false,121654732707⟩⟩,
        ⟨⟨true,12190430282⟩,⟨true,12146938853⟩⟩, ⟨⟨false,1245644569⟩,⟨false,1251120015⟩⟩,
        ⟨⟨true,130629533⟩,⟨true,129951987⟩⟩, ⟨⟨false,13735053⟩,⟨false,13818178⟩⟩,
        ⟨⟨true,1476943⟩,⟨true,1466599⟩⟩, ⟨⟨false,157798⟩,⟨false,159321⟩⟩,
        ⟨⟨true,17455⟩,⟨true,16979⟩⟩, ⟨⟨false,1723⟩,⟨false,2089⟩⟩, ⟨⟨true,416⟩,⟨true,70⟩⟩,
        ⟨⟨true,103⟩,⟨false,239⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14004217902467⟩,⟨false,14018062120914⟩⟩, [
        ⟨⟨false,13943609715974⟩,⟨false,13957475619510⟩⟩,
        ⟨⟨true,1254293327278⟩,⟨true,1251878743272⟩⟩,
        ⟨⟨false,120716745599⟩,⟨false,121050919507⟩⟩,
        ⟨⟨true,12125633866⟩,⟨true,12082282814⟩⟩, ⟨⟨false,1238789611⟩,⟨false,1244244138⟩⟩,
        ⟨⟨true,129894426⟩,⟨true,129219706⟩⟩, ⟨⟨false,13656172⟩,⟨false,13738989⟩⟩,
        ⟨⟨true,1468385⟩,⟨true,1458032⟩⟩, ⟨⟨false,156850⟩,⟨false,158415⟩⟩,
        ⟨⟨true,17390⟩,⟨true,16862⟩⟩, ⟨⟨false,1693⟩,⟨false,2108⟩⟩, ⟨⟨true,448⟩,⟨true,51⟩⟩], [
        ⟨⟨false,14004217902467⟩,⟨false,14018062120914⟩⟩,
        ⟨⟨true,1260363127336⟩,⟨true,1257945335102⟩⟩,
        ⟨⟨false,121338787941⟩,⟨false,121673822592⟩⟩,
        ⟨⟨true,12190667742⟩,⟨true,12147172205⟩⟩, ⟨⟨false,1245647601⟩,⟨false,1251123155⟩⟩,
        ⟨⟨true,130629603⟩,⟨true,129952008⟩⟩, ⟨⟨false,13735037⟩,⟨false,13818210⟩⟩,
        ⟨⟨true,1476975⟩,⟨true,1466583⟩⟩, ⟨⟨false,157782⟩,⟨false,159353⟩⟩,
        ⟨⟨true,17487⟩,⟨true,16963⟩⟩, ⟨⟨false,1707⟩,⟨false,2121⟩⟩, ⟨⟨true,448⟩,⟨true,54⟩⟩,
        ⟨⟨true,119⟩,⟨false,271⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14111219619080⟩,⟨false,14125080728574⟩⟩, [
        ⟨⟨false,14050608857547⟩,⟨false,14064491678166⟩⟩,
        ⟨⟨true,1253712254848⟩,⟨true,1251291706630⟩⟩,
        ⟨⟨false,120721833070⟩,⟨false,121056079899⟩⟩,
        ⟨⟨true,12125583770⟩,⟨true,12082231664⟩⟩, ⟨⟨false,1238790122⟩,⟨false,1244244709⟩⟩,
        ⟨⟨true,129894441⟩,⟨true,129219673⟩⟩, ⟨⟨false,13656156⟩,⟨false,13739021⟩⟩,
        ⟨⟨true,1468402⟩,⟨true,1458001⟩⟩, ⟨⟨false,156834⟩,⟨false,158447⟩⟩,
        ⟨⟨true,17407⟩,⟨true,16831⟩⟩, ⟨⟨false,1677⟩,⟨false,2140⟩⟩, ⟨⟨true,465⟩,⟨true,20⟩⟩], [
        ⟨⟨false,14111219619080⟩,⟨false,14125080728574⟩⟩,
        ⟨⟨true,1259782029479⟩,⟨true,1257358273266⟩⟩,
        ⟨⟨false,121343875681⟩,⟨false,121678983256⟩⟩,
        ⟨⟨true,12190617644⟩,⟨true,12147121051⟩⟩, ⟨⟨false,1245648112⟩,⟨false,1251123726⟩⟩,
        ⟨⟨true,130629618⟩,⟨true,129951975⟩⟩, ⟨⟨false,13735021⟩,⟨false,13818242⟩⟩,
        ⟨⟨true,1476992⟩,⟨true,1466552⟩⟩, ⟨⟨false,157766⟩,⟨false,159385⟩⟩,
        ⟨⟨true,17504⟩,⟨true,16932⟩⟩, ⟨⟨false,1691⟩,⟨false,2153⟩⟩, ⟨⟨true,465⟩,⟨true,23⟩⟩,
        ⟨⟨true,135⟩,⟨false,303⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14174276043363⟩,⟨false,14188157086986⟩⟩, [
        ⟨⟨false,14113651609599⟩,⟨false,14127554432582⟩⟩,
        ⟨⟨true,1252430903198⟩,⟨true,1250006394964⟩⟩,
        ⟨⟨false,120749030816⟩,⟨false,121083427744⟩⟩,
        ⟨⟨true,12124983293⟩,⟨true,12081626258⟩⟩, ⟨⟨false,1238803830⟩,⟨false,1244258602⟩⟩,
        ⟨⟨true,129894142⟩,⟨true,129219323⟩⟩, ⟨⟨false,13656143⟩,⟨false,13739056⟩⟩,
        ⟨⟨true,1468418⟩,⟨true,1457969⟩⟩, ⟨⟨false,156818⟩,⟨false,158479⟩⟩,
        ⟨⟨true,17423⟩,⟨true,16799⟩⟩, ⟨⟨false,1661⟩,⟨false,2172⟩⟩, ⟨⟨true,481⟩,⟨false,12⟩⟩], [
        ⟨⟨false,14174276043363⟩,⟨false,14188157086986⟩⟩,
        ⟨⟨true,1258500375924⟩,⟨true,1256072660486⟩⟩,
        ⟨⟨false,121371080332⟩,⟨false,121706338002⟩⟩,
        ⟨⟨true,12190017005⟩,⟨true,12146515482⟩⟩, ⟨⟨false,1245661825⟩,⟨false,1251137622⟩⟩,
        ⟨⟨true,130629319⟩,⟨true,129951625⟩⟩, ⟨⟨false,13735008⟩,⟨false,13818277⟩⟩,
        ⟨⟨true,1477008⟩,⟨true,1466520⟩⟩, ⟨⟨false,157750⟩,⟨false,159417⟩⟩,
        ⟨⟨true,17520⟩,⟨true,16900⟩⟩, ⟨⟨false,1675⟩,⟨false,2185⟩⟩, ⟨⟨true,481⟩,⟨false,9⟩⟩,
        ⟨⟨true,151⟩,⟨false,335⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14211113558449⟩,⟨false,14225012244791⟩⟩, [
        ⟨⟨false,14150465761787⟩,⟨false,14164386296908⟩⟩,
        ⟨⟨true,1251131350530⟩,⟨true,1248704096107⟩⟩,
        ⟨⟨false,120795583602⟩,⟨false,121130156484⟩⟩,
        ⟨⟨true,12123291425⟩,⟨true,12079925338⟩⟩, ⟨⟨false,1238866153⟩,⟨false,1244321401⟩⟩,
        ⟨⟨true,129891838⟩,⟨true,129216950⟩⟩, ⟨⟨false,13656209⟩,⟨false,13739170⟩⟩,
        ⟨⟨true,1468434⟩,⟨true,1457937⟩⟩, ⟨⟨false,156802⟩,⟨false,158511⟩⟩,
        ⟨⟨true,17439⟩,⟨true,16767⟩⟩, ⟨⟨false,1645⟩,⟨false,2204⟩⟩, ⟨⟨true,497⟩,⟨false,44⟩⟩], [
        ⟨⟨false,14211113558449⟩,⟨false,14225012244791⟩⟩,
        ⟨⟨true,1257199974244⟩,⟨true,1254769513668⟩⟩,
        ⟨⟨false,121417664404⟩,⟨false,121753098039⟩⟩,
        ⟨⟨true,12188323968⟩,⟨true,12144813390⟩⟩, ⟨⟨false,1245724192⟩,⟨false,1251200464⟩⟩,
        ⟨⟨true,130627013⟩,⟨true,129949251⟩⟩, ⟨⟨false,13735074⟩,⟨false,13818391⟩⟩,
        ⟨⟨true,1477024⟩,⟨true,1466488⟩⟩, ⟨⟨false,157734⟩,⟨false,159449⟩⟩,
        ⟨⟨true,17536⟩,⟨true,16868⟩⟩, ⟨⟨false,1659⟩,⟨false,2217⟩⟩, ⟨⟨true,497⟩,⟨false,41⟩⟩,
        ⟨⟨true,167⟩,⟨false,367⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14232447627900⟩,⟨false,14246360101723⟩⟩, [
        ⟨⟨false,14171772533542⟩,⟨false,14185706910000⟩⟩,
        ⟨⟨true,1250058433146⟩,⟨true,1247629232069⟩⟩,
        ⟨⟨false,120850004895⟩,⟨false,121184746553⟩⟩,
        ⟨⟨true,12120510773⟩,⟨true,12077132635⟩⟩, ⟨⟨false,1239009237⟩,⟨false,1244465317⟩⟩,
        ⟨⟨true,129884446⟩,⟨true,129209460⟩⟩, ⟨⟨false,13656574⟩,⟨false,13739585⟩⟩,
        ⟨⟨true,1468438⟩,⟨true,1457893⟩⟩, ⟨⟨false,156786⟩,⟨false,158543⟩⟩,
        ⟨⟨true,17455⟩,⟨true,16735⟩⟩, ⟨⟨false,1629⟩,⟨false,2236⟩⟩, ⟨⟨true,513⟩,⟨false,76⟩⟩], [
        ⟨⟨false,14232447627900⟩,⟨false,14246360101723⟩⟩,
        ⟨⟨true,1256125662143⟩,⟨true,1253693255815⟩⟩,
        ⟨⟨false,121472157476⟩,⟨false,121807759928⟩⟩,
        ⟨⟨true,12185539596⟩,⟨true,12142016964⟩⟩, ⟨⟨false,1245867470⟩,⟨false,1251344574⟩⟩,
        ⟨⟨true,130619611⟩,⟨true,129941751⟩⟩, ⟨⟨false,13735440⟩,⟨false,13818806⟩⟩,
        ⟨⟨true,1477028⟩,⟨true,1466444⟩⟩, ⟨⟨false,157718⟩,⟨false,159481⟩⟩,
        ⟨⟨true,17552⟩,⟨true,16836⟩⟩, ⟨⟨false,1643⟩,⟨false,2249⟩⟩, ⟨⟨true,513⟩,⟨false,73⟩⟩,
        ⟨⟨true,183⟩,⟨false,399⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14244696031037⟩,⟨false,14258618525654⟩⟩, [
        ⟨⟨false,14183994530253⟩,⟨false,14197938962724⟩⟩,
        ⟨⟨true,1249258020075⟩,⟨true,1246827410556⟩⟩,
        ⟨⟨false,120902651096⟩,⟨false,121237539947⟩⟩,
        ⟨⟨true,12117032834⟩,⟨true,12073641366⟩⟩, ⟨⟨false,1239239991⟩,⟨false,1244697215⟩⟩,
        ⟨⟨true,129869091⟩,⟨true,129193969⟩⟩, ⟨⟨false,13657578⟩,⟨false,13740644⟩⟩,
        ⟨⟨true,1468393⟩,⟨true,1457800⟩⟩, ⟨⟨false,156770⟩,⟨false,158575⟩⟩,
        ⟨⟨true,17471⟩,⟨true,16703⟩⟩, ⟨⟨false,1613⟩,⟨false,2268⟩⟩, ⟨⟨true,529⟩,⟨false,108⟩⟩], [
        ⟨⟨false,14244696031037⟩,⟨false,14258618525654⟩⟩,
        ⟨⟨true,1255323504552⟩,⟨true,1252889690363⟩⟩,
        ⟨⟨false,121524919426⟩,⟨false,121860669158⟩⟩,
        ⟨⟨true,12182053942⟩,⟨true,12138517968⟩⟩, ⟨⟨false,1246098739⟩,⟨false,1251576992⟩⟩,
        ⟨⟨true,130604221⟩,⟨true,129926224⟩⟩, ⟨⟨false,13736447⟩,⟨false,13819869⟩⟩,
        ⟨⟨true,1476983⟩,⟨true,1466351⟩⟩, ⟨⟨false,157702⟩,⟨false,159513⟩⟩,
        ⟨⟨true,17568⟩,⟨true,16804⟩⟩, ⟨⟨false,1627⟩,⟨false,2281⟩⟩, ⟨⟨true,529⟩,⟨false,105⟩⟩,
        ⟨⟨true,199⟩,⟨false,431⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14251667232405⟩,⟨false,14265596660098⟩⟩, [
        ⟨⟨false,14190942961892⟩,⟨false,14204894346979⟩⟩,
        ⟨⟨true,1248697271482⟩,⟨true,1246265647943⟩⟩,
        ⟨⟨false,120948035343⟩,⟨false,121283045158⟩⟩,
        ⟨⟨true,12113348999⟩,⟨true,12069944373⟩⟩, ⟨⟨false,1239539871⟩,⟨false,1244998458⟩⟩,
        ⟨⟨true,129844629⟩,⟨true,129169331⟩⟩, ⟨⟨false,13659557⟩,⟨false,13742686⟩⟩,
        ⟨⟨true,1468253⟩,⟨true,1457610⟩⟩, ⟨⟨false,156759⟩,⟨false,158612⟩⟩,
        ⟨⟨true,17487⟩,⟨true,16671⟩⟩, ⟨⟨false,1597⟩,⟨false,2300⟩⟩, ⟨⟨true,545⟩,⟨false,140⟩⟩], [
        ⟨⟨false,14251667232405⟩,⟨false,14265596660098⟩⟩,
        ⟨⟨true,1254760907680⟩,⟨true,1252326079480⟩⟩,
        ⟨⟨false,121570454134⟩,⟨false,121906324973⟩⟩,
        ⟨⟨true,12178357822⟩,⟨true,12134808670⟩⟩, ⟨⟨false,1246399625⟩,⟨false,1251879242⟩⟩,
        ⟨⟨true,130579677⟩,⟨true,129901502⟩⟩, ⟨⟨false,13738436⟩,⟨false,13821916⟩⟩,
        ⟨⟨true,1476843⟩,⟨true,1466159⟩⟩, ⟨⟨false,157691⟩,⟨false,159550⟩⟩,
        ⟨⟨true,17584⟩,⟨true,16772⟩⟩, ⟨⟨false,1611⟩,⟨false,2313⟩⟩, ⟨⟨true,545⟩,⟨false,137⟩⟩,
        ⟨⟨true,215⟩,⟨false,463⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14255600542351⟩,⟨false,14269534593535⟩⟩, [
        ⟨⟨false,14194858126260⟩,⟨false,14208814143454⟩⟩,
        ⟨⟨true,1248321450615⟩,⟨true,1245889111096⟩⟩,
        ⟨⟨false,120984185644⟩,⟨false,121319291090⟩⟩,
        ⟨⟨true,12109864545⟩,⟨true,12066447882⟩⟩, ⟨⟨false,1239876423⟩,⟨false,1245336465⟩⟩,
        ⟨⟨true,129812076⟩,⟨true,129136565⟩⟩, ⟨⟨false,13662693⟩,⟨false,13745887⟩⟩,
        ⟨⟨true,1467969⟩,⟨true,1457277⟩⟩, ⟨⟨false,156765⟩,⟨false,158666⟩⟩,
        ⟨⟨true,17503⟩,⟨true,16639⟩⟩, ⟨⟨false,1581⟩,⟨false,2332⟩⟩, ⟨⟨true,561⟩,⟨false,172⟩⟩], [
        ⟨⟨false,14255600542351⟩,⟨false,14269534593535⟩⟩,
        ⟨⟨true,1254383337733⟩,⟨true,1251947793065⟩⟩,
        ⟨⟨false,121606773378⟩,⟨false,121942740031⟩⟩,
        ⟨⟨true,12174857016⟩,⟨true,12131295797⟩⟩, ⟨⟨false,1246737762⟩,⟨false,1252218839⟩⟩,
        ⟨⟨true,130546970⟩,⟨true,129868583⟩⟩, ⟨⟨false,13741586⟩,⟨false,13825133⟩⟩,
        ⟨⟨true,1476558⟩,⟨true,1465825⟩⟩, ⟨⟨false,157697⟩,⟨false,159604⟩⟩,
        ⟨⟨true,17600⟩,⟨true,16740⟩⟩, ⟨⟨false,1595⟩,⟨false,2345⟩⟩, ⟨⟨true,561⟩,⟨false,169⟩⟩,
        ⟨⟨true,231⟩,⟨false,495⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14257800584990⟩,⟨false,14271737630326⟩⟩, [
        ⟨⟨false,14197044529589⟩,⟨false,14211003542895⟩⟩,
        ⟨⟨true,1248077977853⟩,⟨true,1245645143824⟩⟩,
        ⟨⟨false,121011340405⟩,⟨false,121346519311⟩⟩,
        ⟨⟨true,12106831262⟩,⟨true,12063404217⟩⟩, ⟨⟨false,1240215766⟩,⟨false,1245677247⟩⟩,
        ⟨⟨true,129774070⟩,⟨true,129098332⟩⟩, ⟨⟨false,13666937⟩,⟨false,13750201⟩⟩,
        ⟨⟨true,1467513⟩,⟨true,1456771⟩⟩, ⟨⟨false,156794⟩,⟨false,158745⟩⟩,
        ⟨⟨true,17519⟩,⟨true,16607⟩⟩, ⟨⟨false,1565⟩,⟨false,2364⟩⟩, ⟨⟨true,577⟩,⟨false,204⟩⟩], [
        ⟨⟨false,14257800584990⟩,⟨false,14271737630326⟩⟩,
        ⟨⟨true,1254138341369⟩,⟨true,1251702301373⟩⟩,
        ⟨⟨false,121634098602⟩,⟨false,121970138923⟩⟩,
        ⟨⟨true,12171804632⟩,⟨true,12128232995⟩⟩, ⟨⟨false,1247079249⟩,⟨false,1252561773⟩⟩,
        ⟨⟨true,130508725⟩,⟨true,129830107⟩⟩, ⟨⟨false,13745858⟩,⟨false,13829476⟩⟩,
        ⟨⟨true,1476100⟩,⟨true,1465316⟩⟩, ⟨⟨false,157728⟩,⟨false,159683⟩⟩,
        ⟨⟨true,17616⟩,⟨true,16708⟩⟩, ⟨⟨false,1579⟩,⟨false,2377⟩⟩, ⟨⟨true,577⟩,⟨false,201⟩⟩,
        ⟨⟨true,247⟩,⟨false,527⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,39268272421⟩,⟨true,29451204316⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,39268272421⟩,⟨true,29451204316⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z54B0
