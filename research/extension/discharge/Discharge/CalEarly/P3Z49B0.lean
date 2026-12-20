import Discharge.CalEarly.P3Z49D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z49B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z49D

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

private def midA : Iv := ⟨⟨false,22534097868919⟩,⟨false,22536135186673⟩⟩
private def halfA : Iv := ⟨⟨false,4010420355608⟩,⟨false,4010483466021⟩⟩
private def midB : Iv := ⟨⟨false,30658286726472⟩,⟨false,30659336940555⟩⟩
private def halfB : Iv := ⟨⟨false,4112718287861⟩,⟨false,4113768501944⟩⟩
private def midDiff : Iv := ⟨⟨true,8124188857555⟩,⟨true,8123201753880⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136810481166⟩,⟨true,4136757993855⟩⟩,
    ⟨⟨false,131979776335⟩,⟨false,131980696577⟩⟩, ⟨⟨false,1173027983⟩,⟨false,1173118768⟩⟩,
    ⟨⟨true,13621465⟩,⟨true,13621344⟩⟩, ⟨⟨true,1041406⟩,⟨true,1041314⟩⟩,
    ⟨⟨false,10948⟩,⟨false,10952⟩⟩, ⟨⟨false,1348⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136757500353⟩,⟨false,4136811010570⟩⟩,
    ⟨⟨false,130738314455⟩,⟨false,130774301795⟩⟩, ⟨⟨false,1435772475⟩,⟨false,1436439015⟩⟩,
    ⟨⟨true,12054657⟩,⟨true,12042353⟩⟩, ⟨⟨true,1269794⟩,⟨true,1268554⟩⟩,
    ⟨⟨false,5110⟩,⟨false,5132⟩⟩, ⟨⟨false,1918⟩,⟨false,1926⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1801234740504⟩,⟨false,1801825296873⟩⟩, [
        ⟨⟨false,1789939670917⟩,⟨false,1790535575897⟩⟩,
        ⟨⟨true,200700767435⟩,⟨true,200541636524⟩⟩,
        ⟨⟨false,22499250537⟩,⟨false,22527696219⟩⟩, ⟨⟨true,2532102651⟩,⟨true,2527690835⟩⟩,
        ⟨⟨false,284358618⟩,⟨false,284994724⟩⟩, ⟨⟨true,32120094⟩,⟨true,32032326⟩⟩,
        ⟨⟨false,3613112⟩,⟨false,3624892⟩⟩, ⟨⟨true,409636⟩,⟨true,408059⟩⟩,
        ⟨⟨false,46132⟩,⟨false,46366⟩⟩, ⟨⟨true,5276⟩,⟨true,5203⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1801234740504⟩,⟨false,1801825296873⟩⟩,
        ⟨⟨true,201969738462⟩,⟨true,201810597542⟩⟩,
        ⟨⟨false,22642006495⟩,⟨false,22670523470⟩⟩, ⟨⟨true,2548200007⟩,⟨true,2543772094⟩⟩,
        ⟨⟨false,286172541⟩,⟨false,286811388⟩⟩, ⟨⟨true,32325379⟩,⟨true,32237200⟩⟩,
        ⟨⟨false,3636280⟩,⟨false,3648122⟩⟩, ⟨⟨true,412264⟩,⟨true,410684⟩⟩,
        ⟨⟨false,46431⟩,⟨false,46662⟩⟩, ⟨⟨true,5310⟩,⟨true,5236⟩⟩,
        ⟨⟨false,573⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3115303188268⟩,⟨false,3116274732373⟩⟩, [
        ⟨⟨false,3097756582440⟩,⟨false,3098737377883⟩⟩,
        ⟨⟨true,328345788486⟩,⟨true,328081694926⟩⟩,
        ⟨⟨false,34959935190⟩,⟨false,35005389689⟩⟩, ⟨⟨true,3754065049⟩,⟨true,3747310937⟩⟩,
        ⟨⟨false,403945827⟩,⟨false,404879688⟩⟩, ⟨⟨true,43902771⟩,⟨true,43778881⟩⟩,
        ⟨⟨false,4768917⟩,⟨false,4784970⟩⟩, ⟨⟨true,524063⟩,⟨true,521964⟩⟩,
        ⟨⟨false,57357⟩,⟨false,57690⟩⟩, ⟨⟨true,6418⟩,⟨true,6291⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3115303188268⟩,⟨false,3116274732373⟩⟩,
        ⟨⟨true,330226607075⟩,⟨true,329962545086⟩⟩,
        ⟨⟨false,35162689083⟩,⟨false,35208244972⟩⟩, ⟨⟨true,3776062196⟩,⟨true,3769285603⟩⟩,
        ⟨⟨false,406339641⟩,⟨false,407277220⟩⟩, ⟨⟨true,44165349⟩,⟨true,44040911⟩⟩,
        ⟨⟨false,4797726⟩,⟨false,4813864⟩⟩, ⟨⟨true,527255⟩,⟨true,525149⟩⟩,
        ⟨⟨false,57716⟩,⟨false,58041⟩⟩, ⟨⟨true,6459⟩,⟨true,6330⟩⟩,
        ⟨⟨false,661⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4066032604821⟩,⟨false,4067243775394⟩⟩, [
        ⟨⟨false,4045209768105⟩,⟨false,4046432858436⟩⟩,
        ⟨⟨true,406991558709⟩,⟨true,406658549646⟩⟩,
        ⟨⟨false,41493368523⟩,⟨false,41548730905⟩⟩, ⟨⟨true,4299856128⟩,⟨true,4291917888⟩⟩,
        ⟨⟨false,449455277⟩,⟨false,450518899⟩⟩, ⟨⟨true,47728512⟩,⟨true,47591067⟩⟩,
        ⟨⟨false,5088999⟩,⟨false,5106448⟩⟩, ⟨⟨true,551152⟩,⟨true,548888⟩⟩,
        ⟨⟨false,59607⟩,⟨false,59999⟩⟩, ⟨⟨true,6635⟩,⟨true,6458⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4066032604821⟩,⟨false,4067243775394⟩⟩,
        ⟨⟨true,409145433472⟩,⟨true,408812498258⟩⟩,
        ⟨⟨false,41718943747⟩,⟨false,41774419438⟩⟩, ⟨⟨true,4323767298⟩,⟨true,4315804249⟩⟩,
        ⟨⟨false,452009616⟩,⟨false,453077252⟩⟩, ⟨⟨true,48004632⟩,⟨true,47866610⟩⟩,
        ⟨⟨false,5118948⟩,⟨false,5136486⟩⟩, ⟨⟨true,554443⟩,⟨true,552169⟩⟩,
        ⟨⟨false,59973⟩,⟨false,60358⟩⟩, ⟨⟨true,6679⟩,⟨true,6498⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4748194012807⟩,⟨false,4749551306865⟩⟩, [
        ⟨⟨false,4725774585713⟩,⟨false,4727145507394⟩⟩,
        ⟨⟨true,453504965589⟩,⟨true,453126784837⟩⟩,
        ⟨⟨false,44678258773⟩,⟨false,44739204072⟩⟩, ⟨⟨true,4519522635⟩,⟨true,4511023469⟩⟩,
        ⟨⟨false,464583761⟩,⟨false,465698754⟩⟩, ⟨⟨true,48781271⟩,⟨true,48639335⟩⟩,
        ⟨⟨false,5161870⟩,⟨false,5179726⟩⟩, ⟨⟨true,556289⟩,⟨true,553950⟩⟩,
        ⟨⟨false,59937⟩,⟨false,60381⟩⟩, ⟨⟨true,6684⟩,⟨true,6459⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4748194012807⟩,⟨false,4749551306865⟩⟩,
        ⟨⟨true,455768650548⟩,⟨true,455390572005⟩⟩,
        ⟨⟨false,44911418024⟩,⟨false,44972481017⟩⟩, ⟨⟨true,4543960077⟩,⟨true,4535435347⟩⟩,
        ⟨⟨false,467174641⟩,⟨false,468293729⟩⟩, ⟨⟨true,49059946⟩,⟨true,48917428⟩⟩,
        ⟨⟨false,5191998⟩,⟨false,5209945⟩⟩, ⟨⟨true,559593⟩,⟨true,557244⟩⟩,
        ⟨⟨false,60305⟩,⟨false,60742⟩⟩, ⟨⟨true,6728⟩,⟨true,6499⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5233603914382⟩,⟨false,5235046842110⟩⟩, [
        ⟨⟨false,5210483289237⟩,⟨false,5211940854189⟩⟩,
        ⟨⟨true,479492708813⟩,⟨true,479084898442⟩⟩,
        ⟨⟨false,46077109158⟩,⟨false,46141053678⟩⟩, ⟨⟨true,4595604482⟩,⟨true,4586863602⟩⟩,
        ⟨⟨false,468719599⟩,⟨false,469852283⟩⟩, ⟨⟨true,49009322⟩,⟨true,48866130⟩⟩,
        ⟨⟨false,5174357⟩,⟨false,5192331⟩⟩, ⟨⟨true,557011⟩,⟨true,554619⟩⟩,
        ⟨⟨false,59951⟩,⟨false,60444⟩⟩, ⟨⟨true,6716⟩,⟨true,6443⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5233603914382⟩,⟨false,5235046842110⟩⟩,
        ⟨⟨true,481794395342⟩,⟨true,481386701845⟩⟩,
        ⟨⟨false,46312341583⟩,⟨false,46376405260⟩⟩, ⟨⟨true,4620155827⟩,⟨true,4611389170⟩⟩,
        ⟨⟨false,471316745⟩,⟨false,472453546⟩⟩, ⟨⟨true,49288346⟩,⟨true,49144569⟩⟩,
        ⟨⟨false,5204506⟩,⟨false,5222568⟩⟩, ⟨⟨true,560315⟩,⟨true,557913⟩⟩,
        ⟨⟨false,60319⟩,⟨false,60805⟩⟩, ⟨⟨true,6760⟩,⟨true,6483⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5576151873856⟩,⟨false,5577642302921⟩⟩, [
        ⟨⟨false,5552770286271⟩,⟨false,5554275886679⟩⟩,
        ⟨⟨true,492779463969⟩,⟨true,492352141773⟩⟩,
        ⟨⟨false,46597545783⟩,⟨false,46662983350⟩⟩, ⟨⟨true,4616342997⟩,⟨true,4607512583⟩⟩,
        ⟨⟨false,469547665⟩,⟨false,470685242⟩⟩, ⟨⟨true,49043127⟩,⟨true,48899653⟩⟩,
        ⟨⟨false,5175705⟩,⟨false,5193738⟩⟩, ⟨⟨true,557091⟩,⟨true,554650⟩⟩,
        ⟨⟨false,59935⟩,⟨false,60476⟩⟩, ⟨⟨true,6748⟩,⟨true,6427⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5576151873856⟩,⟨false,5577642302921⟩⟩,
        ⟨⟨true,495091498732⟩,⟨true,494664299073⟩⟩,
        ⟨⟨false,46833193428⟩,⟨false,46898750569⟩⟩, ⟨⟨true,4640911203⟩,⟨true,4632054972⟩⟩,
        ⟨⟨false,472145501⟩,⟨false,473287194⟩⟩, ⟨⟨true,49322180⟩,⟨true,49178121⟩⟩,
        ⟨⟨false,5205855⟩,⟨false,5223976⟩⟩, ⟨⟨true,560396⟩,⟨true,557944⟩⟩,
        ⟨⟨false,60303⟩,⟨false,60837⟩⟩, ⟨⟨true,6792⟩,⟨true,6467⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5815883541856⟩,⟨false,5817398177318⟩⟩, [
        ⟨⟨false,5792431037441⟩,⟨false,5793961075918⟩⟩,
        ⟨⟨true,498520052545⟩,⟨true,498079787163⟩⟩,
        ⟨⟨false,46738803534⟩,⟨false,46804882847⟩⟩, ⟨⟨true,4619950423⟩,⟨true,4611095082⟩⟩,
        ⟨⟨false,469640733⟩,⟨false,470779222⟩⟩, ⟨⟨true,49045646⟩,⟨true,48902102⟩⟩,
        ⟨⟨false,5175748⟩,⟨false,5193829⟩⟩, ⟨⟨true,557123⟩,⟨true,554634⟩⟩,
        ⟨⟨false,59919⟩,⟨false,60508⟩⟩, ⟨⟨true,6780⟩,⟨true,6411⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5815883541856⟩,⟨false,5817398177318⟩⟩,
        ⟨⟨true,500833884454⟩,⟨true,500393742884⟩⟩,
        ⟨⟨false,46974497906⟩,⟨false,47040696880⟩⟩, ⟨⟨true,4644519876⟩,⟨true,4635638711⟩⟩,
        ⟨⟨false,472238600⟩,⟨false,473381212⟩⟩, ⟨⟨true,49324699⟩,⟨true,49180571⟩⟩,
        ⟨⟨false,5205898⟩,⟨false,5224067⟩⟩, ⟨⟨true,560428⟩,⟨true,557928⟩⟩,
        ⟨⟨false,60287⟩,⟨false,60869⟩⟩, ⟨⟨true,6824⟩,⟨true,6451⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5982271042135⟩,⟨false,5983796213580⟩⟩, [
        ⟨⟨false,5958810240830⟩,⟨false,5960350869609⟩⟩,
        ⟨⟨true,500021100079⟩,⟨true,499572159618⟩⟩,
        ⟨⟨false,46755252049⟩,⟨false,46821511983⟩⟩, ⟨⟨true,4620154465⟩,⟨true,4611295801⟩⟩,
        ⟨⟨false,469643310⟩,⟨false,470781894⟩⟩, ⟨⟨true,49045709⟩,⟨true,48902116⟩⟩,
        ⟨⟨false,5175732⟩,⟨false,5193861⟩⟩, ⟨⟨true,557155⟩,⟨true,554618⟩⟩,
        ⟨⟨false,59903⟩,⟨false,60540⟩⟩, ⟨⟨true,6812⟩,⟨true,6395⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5982271042135⟩,⟨false,5983796213580⟩⟩,
        ⟨⟨true,502335033181⟩,⟨true,501886216531⟩⟩,
        ⟨⟨false,46990947731⟩,⟨false,47057327333⟩⟩, ⟨⟨true,4644723933⟩,⟨true,4635839449⟩⟩,
        ⟨⟨false,472241177⟩,⟨false,473383884⟩⟩, ⟨⟨true,49324762⟩,⟨true,49180585⟩⟩,
        ⟨⟨false,5205882⟩,⟨false,5224099⟩⟩, ⟨⟨true,560460⟩,⟨true,557912⟩⟩,
        ⟨⟨false,60271⟩,⟨false,60901⟩⟩, ⟨⟨true,6856⟩,⟨true,6435⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6096795743516⟩,⟨false,6098328125085⟩⟩, [
        ⟨⟨false,6073331798703⟩,⟨false,6074879665350⟩⟩,
        ⟨⟨true,499336796284⟩,⟨true,498881955795⟩⟩,
        ⟨⟨false,46761471281⟩,⟨false,46827810983⟩⟩, ⟨⟨true,4620090659⟩,⟨true,4611230782⟩⟩,
        ⟨⟨false,469643994⟩,⟨false,470782637⟩⟩, ⟨⟨true,49045722⟩,⟨true,48902081⟩⟩,
        ⟨⟨false,5175716⟩,⟨false,5193893⟩⟩, ⟨⟨true,557172⟩,⟨true,554587⟩⟩,
        ⟨⟨false,59887⟩,⟨false,60572⟩⟩, ⟨⟨true,6829⟩,⟨true,6364⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6096795743516⟩,⟨false,6098328125085⟩⟩,
        ⟨⟨true,501650697042⟩,⟨true,501195980642⟩⟩,
        ⟨⟨false,46997167319⟩,⟨false,47063626690⟩⟩, ⟨⟨true,4644660124⟩,⟨true,4635774426⟩⟩,
        ⟨⟨false,472241861⟩,⟨false,473384627⟩⟩, ⟨⟨true,49324775⟩,⟨true,49180550⟩⟩,
        ⟨⟨false,5205866⟩,⟨false,5224131⟩⟩, ⟨⟨true,560477⟩,⟨true,557881⟩⟩,
        ⟨⟨false,60255⟩,⟨false,60933⟩⟩, ⟨⟨true,6873⟩,⟨true,6404⟩⟩,
        ⟨⟨false,556⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6174969271841⟩,⟨false,6176509858985⟩⟩, [
        ⟨⟨false,6151487211858⟩,⟨false,6153043361926⟩⟩,
        ⟨⟨true,497692495858⟩,⟨true,497233577862⟩⟩,
        ⟨⟨false,46797537520⟩,⟨false,46864040030⟩⟩, ⟨⟨true,4619269330⟩,⟨true,4610403753⟩⟩,
        ⟨⟨false,469663312⟩,⟨false,470802163⟩⟩, ⟨⟨true,49045278⟩,⟨true,48901586⟩⟩,
        ⟨⟨false,5175706⟩,⟨false,5193931⟩⟩, ⟨⟨true,557188⟩,⟨true,554555⟩⟩,
        ⟨⟨false,59871⟩,⟨false,60604⟩⟩, ⟨⟨true,6845⟩,⟨true,6332⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6174969271841⟩,⟨false,6176509858985⟩⟩,
        ⟨⟨true,500005983951⟩,⟨true,499547191084⟩⟩,
        ⟨⟨false,47033243269⟩,⟨false,47099865448⟩⟩, ⟨⟨true,4643838560⟩,⟨true,4634947161⟩⟩,
        ⟨⟨false,472261185⟩,⟨false,473404158⟩⟩, ⟨⟨true,49324331⟩,⟨true,49180055⟩⟩,
        ⟨⟨false,5205856⟩,⟨false,5224169⟩⟩, ⟨⟨true,560493⟩,⟨true,557849⟩⟩,
        ⟨⟨false,60239⟩,⟨false,60965⟩⟩, ⟨⟨true,6889⟩,⟨true,6372⟩⟩,
        ⟨⟨false,540⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6227888252301⟩,⟨false,6229436633638⟩⟩, [
        ⟨⟨false,6204370994324⟩,⟨false,6205935029123⟩⟩,
        ⟨⟨true,495779775600⟩,⟨true,495318002246⟩⟩,
        ⟨⟨false,46867720538⟩,⟨false,46934418548⟩⟩, ⟨⟨true,4616657834⟩,⟨true,4607781585⟩⟩,
        ⟨⟨false,469761768⟩,⟨false,470901207⟩⟩, ⟨⟨true,49041541⟩,⟨true,48897778⟩⟩,
        ⟨⟨false,5175827⟩,⟨false,5194101⟩⟩, ⟨⟨true,557204⟩,⟨true,554523⟩⟩,
        ⟨⟨false,59855⟩,⟨false,60636⟩⟩, ⟨⟨true,6861⟩,⟨true,6300⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6227888252301⟩,⟨false,6229436633638⟩⟩,
        ⟨⟨true,498091953975⟩,⟨true,497630307415⟩⟩,
        ⟨⟨false,47103475685⟩,⟨false,47170293354⟩⟩, ⟨⟨true,4641225177⟩,⟨true,4632323104⟩⟩,
        ⟨⟨false,472359716⟩,⟨false,473503275⟩⟩, ⟨⟨true,49320590⟩,⟨true,49176246⟩⟩,
        ⟨⟨false,5205977⟩,⟨false,5224339⟩⟩, ⟨⟨true,560509⟩,⟨true,557817⟩⟩,
        ⟨⟨false,60223⟩,⟨false,60997⟩⟩, ⟨⟨true,6905⟩,⟨true,6340⟩⟩,
        ⟨⟨false,524⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6263414916451⟩,⟨false,6264970044817⟩⟩, [
        ⟨⟨false,6239850397317⟩,⟨false,6241421262746⟩⟩,
        ⟨⟨true,493957439621⟩,⟨true,493493643928⟩⟩,
        ⟨⟨false,46961997580⟩,⟨false,47028889761⟩⟩, ⟨⟨true,4611745382⟩,⟨true,4602854624⟩⟩,
        ⟨⟨false,470019522⟩,⟨false,471159992⟩⟩, ⟨⟨true,49027944⟩,⟨true,48884070⟩⟩,
        ⟨⟨false,5176527⟩,⟨false,5194853⟩⟩, ⟨⟨true,557189⟩,⟨true,554460⟩⟩,
        ⟨⟨false,59839⟩,⟨false,60668⟩⟩, ⟨⟨true,6877⟩,⟨true,6268⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6263414916451⟩,⟨false,6264970044817⟩⟩,
        ⟨⟨true,496267155478⟩,⟨true,495803488500⟩⟩,
        ⟨⟨false,47197881951⟩,⟨false,47264893796⟩⟩, ⟨⟨true,4636305899⟩,⟨true,4627389310⟩⟩,
        ⟨⟨false,472617831⟩,⟨false,473762426⟩⟩, ⟨⟨true,49306977⟩,⟨true,49162522⟩⟩,
        ⟨⟨false,5206678⟩,⟨false,5225092⟩⟩, ⟨⟨true,560494⟩,⟨true,557754⟩⟩,
        ⟨⟨false,60207⟩,⟨false,61029⟩⟩, ⟨⟨true,6921⟩,⟨true,6308⟩⟩,
        ⟨⟨false,508⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6287068045382⟩,⟨false,6288628681467⟩⟩, [
        ⟨⟨false,6263450786852⟩,⟨false,6265027228374⟩⟩,
        ⟨⟨true,492385118890⟩,⟨true,491919878582⟩⟩,
        ⟨⟨false,47067200743⟩,⟨false,47134268353⟩⟩, ⟨⟨true,4604675743⟩,⟨true,4595768136⟩⟩,
        ⟨⟨false,470496627⟩,⟨false,471638600⟩⟩, ⟨⟨true,48995633⟩,⟨true,48851588⟩⟩,
        ⟨⟨false,5178706⟩,⟨false,5197087⟩⟩, ⟨⟨true,557062⟩,⟨true,554285⟩⟩,
        ⟨⟨false,59825⟩,⟨false,60702⟩⟩, ⟨⟨true,6893⟩,⟨true,6236⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6287068045382⟩,⟨false,6288628681467⟩⟩,
        ⟨⟨true,494691290757⟩,⟨true,494226180977⟩⟩,
        ⟨⟨false,47303324293⟩,⟨false,47370511612⟩⟩, ⟨⟨true,4629220048⟩,⟨true,4620286601⟩⟩,
        ⟨⟨false,473096036⟩,⟨false,474242137⟩⟩, ⟨⟨true,49274589⟩,⟨true,49129963⟩⟩,
        ⟨⟨false,5208857⟩,⟨false,5227332⟩⟩, ⟨⟨true,560367⟩,⟨true,557579⟩⟩,
        ⟨⟨false,60193⟩,⟨false,61063⟩⟩, ⟨⟨true,6937⟩,⟨true,6276⟩⟩,
        ⟨⟨false,492⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6302685633804⟩,⟨false,6304250581964⟩⟩, [
        ⟨⟨false,6279015813065⟩,⟨false,6280596618059⟩⟩,
        ⟨⟨true,491109632592⟩,⟨true,490643345062⟩⟩,
        ⟨⟨false,47172019827⟩,⟨false,47239237435⟩⟩, ⟨⟨true,4596036802⟩,⟨true,4587111678⟩⟩,
        ⟨⟨false,471210673⟩,⟨false,472354527⟩⟩, ⟨⟨true,48936467⟩,⟨true,48792189⟩⟩,
        ⟨⟨false,5183600⟩,⟨false,5202049⟩⟩, ⟨⟨true,556675⟩,⟨true,553849⟩⟩,
        ⟨⟨false,59835⟩,⟨false,60761⟩⟩, ⟨⟨true,6909⟩,⟨true,6204⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6302685633804⟩,⟨false,6304250581964⟩⟩,
        ⟨⟨true,493411472356⟩,⟨true,492945317025⟩⟩,
        ⟨⟨false,47408501445⟩,⟨false,47475838842⟩⟩, ⟨⟨true,4620551422⟩,⟨true,4611600440⟩⟩,
        ⟨⟨false,473812547⟩,⟨false,474960537⟩⟩, ⟨⟨true,49215218⟩,⟨true,49070355⟩⟩,
        ⟨⟨false,5213770⟩,⟨false,5232309⟩⟩, ⟨⟨true,559979⟩,⟨true,557142⟩⟩,
        ⟨⟨false,60204⟩,⟨false,61122⟩⟩, ⟨⟨true,6953⟩,⟨true,6244⟩⟩,
        ⟨⟨false,476⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6312912216933⟩,⟨false,6314480434160⟩⟩, [
        ⟨⟨false,6289193922534⟩,⟨false,6290778032649⟩⟩,
        ⟨⟨true,490118986410⟩,⟨true,489651926149⟩⟩,
        ⟨⟨false,47268637453⟩,⟨false,47335978723⟩⟩, ⟨⟨true,4586594274⟩,⟨true,4577652237⟩⟩,
        ⟨⟨false,472135404⟩,⟨false,473281386⟩⟩, ⟨⟨true,48845740⟩,⟨true,48701164⟩⟩,
        ⟨⟨false,5192502⟩,⟨false,5211027⟩⟩, ⟨⟨true,555821⟩,⟨true,552944⟩⟩,
        ⟨⟨false,59897⟩,⟨false,60872⟩⟩, ⟨⟨true,6925⟩,⟨true,6172⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6312912216933⟩,⟨false,6314480434160⟩⟩,
        ⟨⟨true,492416088693⟩,⟨true,491949161856⟩⟩,
        ⟨⟨false,47505583024⟩,⟨false,47573044212⟩⟩, ⟨⟨true,4611063362⟩,⟨true,4602095434⟩⟩,
        ⟨⟨false,474741756⟩,⟨false,475891878⟩⟩, ⟨⟨true,49124051⟩,⟨true,48978890⟩⟩,
        ⟨⟨false,5222714⟩,⟨false,5241329⟩⟩, ⟨⟨true,559120⟩,⟨true,556231⟩⟩,
        ⟨⟨false,60267⟩,⟨false,61233⟩⟩, ⟨⟨true,6969⟩,⟨true,6212⟩⟩,
        ⟨⟨false,460⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6319553291190⟩,⟨false,6321123922679⟩⟩, [
        ⟨⟨false,6295792794948⟩,⟨false,6297379342965⟩⟩,
        ⟨⟨true,489374774811⟩,⟨true,488907146882⟩⟩,
        ⟨⟨false,47352697695⟩,⟨false,47420138158⟩⟩, ⟨⟨true,4577084905⟩,⟨true,4568127380⟩⟩,
        ⟨⟨false,473212813⟩,⟨false,474361059⟩⟩, ⟨⟨true,48723500⟩,⟨true,48578573⟩⟩,
        ⟨⟨false,5206373⟩,⟨false,5224987⟩⟩, ⟨⟨true,554264⟩,⟨true,551335⟩⟩,
        ⟨⟨false,60053⟩,⟨false,61076⟩⟩, ⟨⟨true,6928⟩,⟨true,6127⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6319553291190⟩,⟨false,6321123922679⟩⟩,
        ⟨⟨true,491667102862⟩,⟨true,491199609042⟩⟩,
        ⟨⟨false,47590184192⟩,⟨false,47657744748⟩⟩, ⟨⟨true,4601492610⟩,⟨true,4592509149⟩⟩,
        ⟨⟨false,475826142⟩,⟨false,476978533⟩⟩, ⟨⟨true,49001013⟩,⟨true,48855503⟩⟩,
        ⟨⟨false,5236675⟩,⟨false,5255380⟩⟩, ⟨⟨true,557550⟩,⟨true,554610⟩⟩,
        ⟨⟨false,60424⟩,⟨false,61439⟩⟩, ⟨⟨true,6972⟩,⟨true,6167⟩⟩,
        ⟨⟨false,444⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5413086010701⟩,⟨false,5419609491045⟩⟩, [
        ⟨⟨false,5379743374452⟩,⟨false,5386271666440⟩⟩,
        ⟨⟨true,598373993134⟩,⟨true,597194409943⟩⟩,
        ⟨⟨false,66382574868⟩,⟨false,66564961720⟩⟩, ⟨⟨true,7414833344⟩,⟨true,7388747137⟩⟩,
        ⟨⟨false,823491612⟩,⟨false,827052725⟩⟩, ⟨⟨true,92370588⟩,⟨true,91899191⟩⟩,
        ⟨⟨false,10268793⟩,⟨false,10329881⟩⟩, ⟨⟨true,1156686⟩,⟨true,1148862⟩⟩,
        ⟨⟨false,128679⟩,⟨false,129694⟩⟩, ⟨⟨true,14575⟩,⟨true,14413⟩⟩,
        ⟨⟨false,1596⟩,⟨false,1663⟩⟩, ⟨⟨true,212⟩,⟨true,155⟩⟩], [
        ⟨⟨false,5413086010701⟩,⟨false,5419609491045⟩⟩,
        ⟨⟨true,602087606243⟩,⟨true,600905658892⟩⟩,
        ⟨⟨false,66796204773⟩,⟨false,66979182665⟩⟩, ⟨⟨true,7461096581⟩,⟨true,7434907367⟩⟩,
        ⟨⟨false,828649598⟩,⟨false,832226415⟩⟩, ⟨⟨true,92949906⟩,⟨true,92476276⟩⟩,
        ⟨⟨false,10333442⟩,⟨false,10394826⟩⟩, ⟨⟨true,1163975⟩,⟨true,1156113⟩⟩,
        ⟨⟨false,129494⟩,⟨false,130514⟩⟩, ⟨⟨true,14671⟩,⟨true,14505⟩⟩,
        ⟨⟨false,1603⟩,⟨false,1671⟩⟩, ⟨⟨true,212⟩,⟨true,155⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8830510096001⟩,⟨false,8840644753347⟩⟩, [
        ⟨⟨false,8781160725022⟩,⟨false,8791306569831⟩⟩,
        ⟨⟨true,928041161723⟩,⟨true,926238515493⟩⟩,
        ⟨⟨false,98270494924⟩,⟨false,98540169331⟩⟩, ⟨⟨true,10521717340⟩,⟨true,10484501831⟩⟩,
        ⟨⟨false,1124559241⟩,⟨false,1129465185⟩⟩, ⟨⟨true,121857218⟩,⟨true,121228791⟩⟩,
        ⟨⟨false,13130843⟩,⟨false,13209863⟩⟩, ⟨⟨true,1438460⟩,⟨true,1428591⟩⟩,
        ⟨⟨false,156048⟩,⟨false,157323⟩⟩, ⟨⟨true,17308⟩,⟨true,17073⟩⟩,
        ⟨⟨false,1836⟩,⟨false,1955⟩⟩, ⟨⟨true,264⟩,⟨true,156⟩⟩], [
        ⟨⟨false,8830510096001⟩,⟨false,8840644753347⟩⟩,
        ⟨⟨true,933309469968⟩,⟨true,931503748065⟩⟩,
        ⟨⟨false,98835253670⟩,⟨false,99105719774⟩⟩, ⟨⟨true,10582736025⟩,⟨true,10545384950⟩⟩,
        ⟨⟨false,1131153939⟩,⟨false,1136080059⟩⟩, ⟨⟨true,122577530⟩,⟨true,121946308⟩⟩,
        ⟨⟨false,13209239⟩,⟨false,13288626⟩⟩, ⟨⟨true,1447106⟩,⟨true,1437191⟩⟩,
        ⟨⟨false,156998⟩,⟨false,158276⟩⟩, ⟨⟨true,17419⟩,⟨true,17181⟩⟩,
        ⟨⟨false,1844⟩,⟨false,1965⟩⟩, ⟨⟨true,264⟩,⟨true,156⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10969244492250⟩,⟨false,10981321830324⟩⟩, [
        ⟨⟨false,10912618941395⟩,⟨false,10924712501631⟩⟩,
        ⟨⟨true,1103959176429⟩,⟨true,1101833749247⟩⟩,
        ⟨⟨false,112772665573⟩,⟨false,113082672095⟩⟩,
        ⟨⟨true,11726872311⟩,⟨true,11685163041⟩⟩, ⟨⟨false,1224204151⟩,⟨false,1229580776⟩⟩,
        ⟨⟨true,130193912⟩,⟨true,129518013⟩⟩, ⟨⟨false,13821981⟩,⟨false,13905694⟩⟩,
        ⟨⟨true,1496680⟩,⟨true,1486332⟩⟩, ⟨⟨false,160862⟩,⟨false,162224⟩⟩,
        ⟨⟨true,17743⟩,⟨true,17454⟩⟩, ⟨⟨false,1844⟩,⟨false,2013⟩⟩, ⟨⟨true,296⟩,⟨true,140⟩⟩], [
        ⟨⟨false,10969244492250⟩,⟨false,10981321830324⟩⟩,
        ⟨⟨true,1109830059165⟩,⟨true,1107701394291⟩⟩,
        ⟨⟨false,113387419921⟩,⟨false,113698280538⟩⟩,
        ⟨⟨true,11792059388⟩,⟨true,11750205215⟩⟩, ⟨⟨false,1231145632⟩,⟨false,1236543563⟩⟩,
        ⟨⟨true,130943328⟩,⟨true,130264510⟩⟩, ⟨⟨false,13902803⟩,⟨false,13986896⟩⟩,
        ⟨⟨true,1505533⟩,⟨true,1495137⟩⟩, ⟨⟨false,161831⟩,⟨false,163196⟩⟩,
        ⟨⟨true,17854⟩,⟨true,17565⟩⟩, ⟨⟨false,1852⟩,⟨false,2023⟩⟩, ⟨⟨true,296⟩,⟨true,140⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12296085425479⟩,⟨false,12309171216306⟩⟩, [
        ⟨⟨false,12236383294438⟩,⟨false,12249488554946⟩⟩,
        ⟨⟨true,1194065564538⟩,⟨true,1191775651279⟩⟩,
        ⟨⟨false,118906395215⟩,⟨false,119234309638⟩⟩,
        ⟨⟨true,12148387741⟩,⟨true,12104983674⟩⟩, ⟨⟨false,1253040415⟩,⟨false,1258566475⟩⟩,
        ⟨⟨true,132194047⟩,⟨true,131505487⟩⟩, ⟨⟨false,13959405⟩,⟨false,14044189⟩⟩,
        ⟨⟨true,1506319⟩,⟨true,1495849⟩⟩, ⟨⟨false,161500⟩,⟨false,162918⟩⟩,
        ⟨⟨true,17815⟩,⟨true,17474⟩⟩, ⟨⟨false,1828⟩,⟨false,2045⟩⟩, ⟨⟨true,328⟩,⟨true,124⟩⟩], [
        ⟨⟨false,12296085425479⟩,⟨false,12309171216306⟩⟩,
        ⟨⟨true,1200147036990⟩,⟨true,1197853872790⟩⟩,
        ⟨⟨false,119535613545⟩,⟨false,119864399518⟩⟩,
        ⟨⟨true,12214574100⟩,⟨true,12171022759⟩⟩, ⟨⟨false,1260050834⟩,⟨false,1265598447⟩⟩,
        ⟨⟨true,132948269⟩,⟨true,132256770⟩⟩, ⟨⟨false,14040560⟩,⟨false,14125726⟩⟩,
        ⟨⟨true,1515193⟩,⟨true,1504674⟩⟩, ⟨⟨false,162470⟩,⟨false,163890⟩⟩,
        ⟨⟨true,17926⟩,⟨true,17585⟩⟩, ⟨⟨false,1836⟩,⟨false,2055⟩⟩, ⟨⟨true,328⟩,⟨true,124⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13112075537235⟩,⟨false,13125660567930⟩⟩, [
        ⟨⟨false,13051199994174⟩,⟨false,13064806292792⟩⟩,
        ⟨⟨true,1237677155180⟩,⟨true,1235304664693⟩⟩,
        ⟨⟨false,121245931574⟩,⟨false,121581377483⟩⟩,
        ⟨⟨true,12275449658⟩,⟨true,12231466049⟩⟩, ⟨⟨false,1259917143⟩,⟨false,1265484395⟩⟩,
        ⟨⟨true,132572765⟩,⟨true,131881378⟩⟩, ⟨⟨false,13980044⟩,⟨false,14065043⟩⟩,
        ⟨⟨true,1507495⟩,⟨true,1496967⟩⟩, ⟨⟨false,161538⟩,⟨false,163006⟩⟩,
        ⟨⟨true,17847⟩,⟨true,17458⟩⟩, ⟨⟨false,1812⟩,⟨false,2077⟩⟩, ⟨⟨true,360⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13112075537235⟩,⟨false,13125660567930⟩⟩,
        ⟨⟨true,1243822055582⟩,⟨true,1241446324511⟩⟩,
        ⟨⟨false,121878599005⟩,⟨false,122214920755⟩⟩,
        ⟨⟨true,12341825063⟩,⟨true,12297693673⟩⟩, ⟨⟨false,1266937922⟩,⟨false,1272526769⟩⟩,
        ⟨⟨true,133327564⟩,⟨true,132633232⟩⟩, ⟨⟨false,14061231⟩,⟨false,14146613⟩⟩,
        ⟨⟨true,1516372⟩,⟨true,1505792⟩⟩, ⟨⟨false,162508⟩,⟨false,163978⟩⟩,
        ⟨⟨true,17958⟩,⟨true,17569⟩⟩, ⟨⟨false,1820⟩,⟨false,2087⟩⟩, ⟨⟨true,360⟩,⟨true,108⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13609531862631⟩,⟨false,13623347550694⟩⟩, [
        ⟨⟨false,13548276176126⟩,⟨false,13562113983839⟩⟩,
        ⟨⟨true,1257012971220⟩,⟨true,1254599371596⟩⟩,
        ⟨⟨false,122003601071⟩,⟨false,122341973505⟩⟩,
        ⟨⟨true,12305700318⟩,⟨true,12261546367⟩⟩, ⟨⟨false,1261123665⟩,⟨false,1266700038⟩⟩,
        ⟨⟨true,132622099⟩,⟨true,131930218⟩⟩, ⟨⟨false,13982017⟩,⟨false,14067083⟩⟩,
        ⟨⟨true,1507602⟩,⟨true,1497025⟩⟩, ⟨⟨false,161522⟩,⟨false,163038⟩⟩,
        ⟨⟨true,17879⟩,⟨true,17442⟩⟩, ⟨⟨false,1796⟩,⟨false,2109⟩⟩, ⟨⟨true,392⟩,⟨true,92⟩⟩], [
        ⟨⟨false,13609531862631⟩,⟨false,13623347550694⟩⟩,
        ⟨⟨true,1263172957334⟩,⟨true,1260756123382⟩⟩,
        ⟨⟨false,122636873847⟩,⟨false,122976123011⟩⟩,
        ⟨⟨true,12372100320⟩,⟨true,12327798503⟩⟩, ⟨⟨false,1268145443⟩,⟨false,1273743418⟩⟩,
        ⟨⟨true,133376942⟩,⟨true,132682113⟩⟩, ⟨⟨false,14063207⟩,⟨false,14148656⟩⟩,
        ⟨⟨true,1516479⟩,⟨true,1505850⟩⟩, ⟨⟨false,162492⟩,⟨false,164010⟩⟩,
        ⟨⟨true,17990⟩,⟨true,17553⟩⟩, ⟨⟨false,1804⟩,⟨false,2119⟩⟩, ⟨⟨true,392⟩,⟨true,92⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13910159597435⟩,⟨false,13924070163109⟩⟩, [
        ⟨⟨false,13848813343839⟩,⟨false,13862746350023⟩⟩,
        ⟨⟨true,1264284888707⟩,⟨true,1261850744926⟩⟩,
        ⟨⟨false,122183891087⟩,⟨false,122523249869⟩⟩,
        ⟨⟨true,12310341337⟩,⟨true,12266149464⟩⟩, ⟨⟨false,1261243895⟩,⟨false,1266821642⟩⟩,
        ⟨⟨true,132625365⟩,⟨true,131933402⟩⟩, ⟨⟨false,13982080⟩,⟨false,14067195⟩⟩,
        ⟨⟨true,1507634⟩,⟨true,1497009⟩⟩, ⟨⟨false,161506⟩,⟨false,163070⟩⟩,
        ⟨⟨true,17911⟩,⟨true,17426⟩⟩, ⟨⟨false,1780⟩,⟨false,2141⟩⟩, ⟨⟨true,424⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13910159597435⟩,⟨false,13924070163109⟩⟩,
        ⟨⟨true,1270447185491⟩,⟨true,1268009808882⟩⟩,
        ⟨⟨false,122817224263⟩,⟨false,123157459912⟩⟩,
        ⟨⟨true,12376742955⟩,⟨true,12332403211⟩⟩, ⟨⟨false,1268265718⟩,⟨false,1273865062⟩⟩,
        ⟨⟨true,133380209⟩,⟨true,132685297⟩⟩, ⟨⟨false,14063270⟩,⟨false,14148768⟩⟩,
        ⟨⟨true,1516511⟩,⟨true,1505834⟩⟩, ⟨⟨false,162476⟩,⟨false,164042⟩⟩,
        ⟨⟨true,18022⟩,⟨true,17537⟩⟩, ⟨⟨false,1788⟩,⟨false,2151⟩⟩, ⟨⟨true,424⟩,⟨true,76⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14090256878276⟩,⟨false,14104197627359⟩⟩, [
        ⟨⟨false,14028901037804⟩,⟨false,14042864293237⟩⟩,
        ⟨⟨true,1265980508501⟩,⟨true,1263535858034⟩⟩,
        ⟨⟨false,122202886273⟩,⟨false,122542469012⟩⟩,
        ⟨⟨true,12310581111⟩,⟨true,12266385068⟩⟩, ⟨⟨false,1261246965⟩,⟨false,1266824822⟩⟩,
        ⟨⟨true,132625435⟩,⟨true,131933423⟩⟩, ⟨⟨false,13982064⟩,⟨false,14067227⟩⟩,
        ⟨⟨true,1507666⟩,⟨true,1496993⟩⟩, ⟨⟨false,161490⟩,⟨false,163102⟩⟩,
        ⟨⟨true,17943⟩,⟨true,17410⟩⟩, ⟨⟨false,1764⟩,⟨false,2173⟩⟩, ⟨⟨true,456⟩,⟨true,60⟩⟩], [
        ⟨⟨false,14090256878276⟩,⟨false,14104197627359⟩⟩,
        ⟨⟨true,1272142924135⟩,⟨true,1269695040834⟩⟩,
        ⟨⟨false,122836221005⟩,⟨false,123176680622⟩⟩,
        ⟨⟨true,12376982750⟩,⟨true,12332638836⟩⟩, ⟨⟨false,1268268788⟩,⟨false,1273868242⟩⟩,
        ⟨⟨true,133380279⟩,⟨true,132685318⟩⟩, ⟨⟨false,14063254⟩,⟨false,14148800⟩⟩,
        ⟨⟨true,1516543⟩,⟨true,1505818⟩⟩, ⟨⟨false,162460⟩,⟨false,164074⟩⟩,
        ⟨⟨true,18054⟩,⟨true,17521⟩⟩, ⟨⟨false,1772⟩,⟨false,2183⟩⟩, ⟨⟨true,456⟩,⟨true,60⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14197201561188⟩,⟨false,14211159234613⟩⟩, [
        ⟨⟨false,14135843134933⟩,⟨false,14149823341188⟩⟩,
        ⟨⟨true,1265398578524⟩,⟨true,1262947891108⟩⟩,
        ⟨⟨false,122207994298⟩,⟨false,122547650931⟩⟩,
        ⟨⟨true,12310530687⟩,⟨true,12266333574⟩⟩, ⟨⟨false,1261247481⟩,⟨false,1266825397⟩⟩,
        ⟨⟨true,132625450⟩,⟨true,131933388⟩⟩, ⟨⟨false,13982048⟩,⟨false,14067259⟩⟩,
        ⟨⟨true,1507683⟩,⟨true,1496962⟩⟩, ⟨⟨false,161474⟩,⟨false,163134⟩⟩,
        ⟨⟨true,17960⟩,⟨true,17379⟩⟩, ⟨⟨false,1748⟩,⟨false,2205⟩⟩, ⟨⟨true,473⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14197201561188⟩,⟨false,14211159234613⟩⟩,
        ⟨⟨true,1271560968566⟩,⟨true,1269107048545⟩⟩,
        ⟨⟨false,122841329301⟩,⟨false,123181862810⟩⟩,
        ⟨⟨true,12376932324⟩,⟨true,12332587340⟩⟩, ⟨⟨false,1268269304⟩,⟨false,1273868817⟩⟩,
        ⟨⟨true,133380294⟩,⟨true,132685283⟩⟩, ⟨⟨false,14063238⟩,⟨false,14148832⟩⟩,
        ⟨⟨true,1516560⟩,⟨true,1505787⟩⟩, ⟨⟨false,162444⟩,⟨false,164106⟩⟩,
        ⟨⟨true,18071⟩,⟨true,17490⟩⟩, ⟨⟨false,1756⟩,⟨false,2215⟩⟩, ⟨⟨true,473⟩,⟨true,29⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14260149116433⟩,⟨false,14274126718204⟩⟩, [
        ⟨⟨false,14198776970526⟩,⟨false,14212777174303⟩⟩,
        ⟨⟨true,1264116158989⟩,⟨true,1261661473464⟩⟩,
        ⟨⟨false,122235284951⟩,⟨false,122575093613⟩⟩,
        ⟨⟨true,12309926593⟩,⟨true,12265724480⟩⟩, ⟨⟨false,1261261306⟩,⟨false,1266839411⟩⟩,
        ⟨⟨true,132625149⟩,⟨true,131933034⟩⟩, ⟨⟨false,13982035⟩,⟨false,14067294⟩⟩,
        ⟨⟨true,1507699⟩,⟨true,1496930⟩⟩, ⟨⟨false,161458⟩,⟨false,163166⟩⟩,
        ⟨⟨true,17976⟩,⟨true,17347⟩⟩, ⟨⟨false,1732⟩,⟨false,2237⟩⟩, ⟨⟨true,489⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14260149116433⟩,⟨false,14274126718204⟩⟩,
        ⟨⟨true,1270278245293⟩,⟨true,1267820327967⟩⟩,
        ⟨⟨false,122868626918⟩,⟨false,123209312450⟩⟩,
        ⟨⟨true,12376328065⟩,⟨true,12331978081⟩⟩, ⟨⟨false,1268283133⟩,⟨false,1273882834⟩⟩,
        ⟨⟨true,133379993⟩,⟨true,132684929⟩⟩, ⟨⟨false,14063225⟩,⟨false,14148867⟩⟩,
        ⟨⟨true,1516576⟩,⟨true,1505755⟩⟩, ⟨⟨false,162428⟩,⟨false,164138⟩⟩,
        ⟨⟨true,18087⟩,⟨true,17458⟩⟩, ⟨⟨false,1740⟩,⟨false,2247⟩⟩, ⟨⟨true,489⟩,⟨false,3⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14296877480881⟩,⟨false,14310872692452⟩⟩, [
        ⟨⟨false,14235481916699⟩,⟨false,14249499800555⟩⟩,
        ⟨⟨true,1262817020401⟩,⟨true,1260359569952⟩⟩,
        ⟨⟨false,122281946602⟩,⟨false,122621933035⟩⟩,
        ⟨⟨true,12308226254⟩,⟨true,12264014969⟩⟩, ⟨⟨false,1261324110⟩,⟨false,1266902697⟩⟩,
        ⟨⟨true,132622820⟩,⟨true,131930639⟩⟩, ⟨⟨false,13982101⟩,⟨false,14067409⟩⟩,
        ⟨⟨true,1507715⟩,⟨true,1496898⟩⟩, ⟨⟨false,161442⟩,⟨false,163198⟩⟩,
        ⟨⟨true,17992⟩,⟨true,17315⟩⟩, ⟨⟨false,1716⟩,⟨false,2269⟩⟩, ⟨⟨true,505⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14296877480881⟩,⟨false,14310872692452⟩⟩,
        ⟨⟨true,1268978253420⟩,⟨true,1266517572229⟩⟩,
        ⟨⟨false,122915320096⟩,⟨false,123256183411⟩⟩,
        ⟨⟨true,12374626548⟩,⟨true,12330267387⟩⟩, ⟨⟨false,1268345982⟩,⟨false,1273946160⟩⟩,
        ⟨⟨true,133377662⟩,⟨true,132682532⟩⟩, ⟨⟨false,14063291⟩,⟨false,14148982⟩⟩,
        ⟨⟨true,1516592⟩,⟨true,1505723⟩⟩, ⟨⟨false,162412⟩,⟨false,164170⟩⟩,
        ⟨⟨true,18103⟩,⟨true,17426⟩⟩, ⟨⟨false,1724⟩,⟨false,2279⟩⟩, ⟨⟨true,505⟩,⟨false,35⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14318121043947⟩,⟨false,14332129997505⟩⟩, [
        ⟨⟨false,14256698150680⟩,⟨false,14270729830994⟩⟩,
        ⟨⟨true,1261745782808⟩,⟨true,1259286377628⟩⟩,
        ⟨⟨false,122336429164⟩,⟨false,122676585691⟩⟩,
        ⟨⟨true,12305434964⟩,⟨true,12261211500⟩⟩, ⟨⟨false,1261468130⟩,⟨false,1267047558⟩⟩,
        ⟨⟨true,132615358⟩,⟨true,131923079⟩⟩, ⟨⟨false,13982468⟩,⟨false,14067827⟩⟩,
        ⟨⟨true,1507719⟩,⟨true,1496854⟩⟩, ⟨⟨false,161426⟩,⟨false,163230⟩⟩,
        ⟨⟨true,18008⟩,⟨true,17283⟩⟩, ⟨⟨false,1700⟩,⟨false,2301⟩⟩, ⟨⟨true,521⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14318121043947⟩,⟨false,14332129997505⟩⟩,
        ⟨⟨true,1267905615737⟩,⟨true,1265442980744⟩⟩,
        ⟨⟨false,122969874905⟩,⟨false,123310908354⟩⟩,
        ⟨⟨true,12371831502⟩,⟨true,12327460155⟩⟩, ⟨⟨false,1268490197⟩,⟨false,1274091217⟩⟩,
        ⟨⟨true,133370189⟩,⟨true,132674962⟩⟩, ⟨⟨false,14063658⟩,⟨false,14149400⟩⟩,
        ⟨⟨true,1516596⟩,⟨true,1505679⟩⟩, ⟨⟨false,162396⟩,⟨false,164202⟩⟩,
        ⟨⟨true,18119⟩,⟨true,17394⟩⟩, ⟨⟨false,1708⟩,⟨false,2311⟩⟩, ⟨⟨true,521⟩,⟨false,67⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14330301293318⟩,⟨false,14344320220554⟩⟩, [
        ⟨⟨false,14268851997336⟩,⟨false,14282893686937⟩⟩,
        ⟨⟨true,1260947669195⟩,⟨true,1258486852992⟩⟩,
        ⟨⟨false,122389066845⟩,⟨false,122729371362⟩⟩,
        ⟨⟨true,12301948135⟩,⟨true,12257711220⟩⟩, ⟨⟨false,1261700102⟩,⟨false,1267280691⟩⟩,
        ⟨⟨true,132599879⟩,⟨true,131907463⟩⟩, ⟨⟨false,13983486⟩,⟨false,14068898⟩⟩,
        ⟨⟨true,1507674⟩,⟨true,1496759⟩⟩, ⟨⟨false,161410⟩,⟨false,163262⟩⟩,
        ⟨⟨true,18024⟩,⟨true,17251⟩⟩, ⟨⟨false,1684⟩,⟨false,2333⟩⟩, ⟨⟨true,537⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14330301293318⟩,⟨false,14344320220554⟩⟩,
        ⟨⟨true,1267105753108⟩,⟨true,1264641707687⟩⟩,
        ⟨⟨false,123022628948⟩,⟨false,123363810479⟩⟩,
        ⟨⟨true,12368336895⟩,⟨true,12323952087⟩⟩, ⟨⟨false,1268722689⟩,⟨false,1274324873⟩⟩,
        ⟨⟨true,133354675⟩,⟨true,132659312⟩⟩, ⟨⟨false,14064677⟩,⟨false,14150473⟩⟩,
        ⟨⟨true,1516551⟩,⟨true,1505584⟩⟩, ⟨⟨false,162380⟩,⟨false,164234⟩⟩,
        ⟨⟨true,18135⟩,⟨true,17362⟩⟩, ⟨⟨false,1692⟩,⟨false,2343⟩⟩, ⟨⟨true,537⟩,⟨false,99⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14337224193126⟩,⟨false,14351250011078⟩⟩, [
        ⟨⟨false,14275752161264⟩,⟨false,14289800761351⟩⟩,
        ⟨⟨true,1260389293075⟩,⟨true,1257927463307⟩⟩,
        ⟨⟨false,122434382681⟩,⟨false,122774808543⟩⟩,
        ⟨⟨true,12298259792⟩,⟨true,12254009637⟩⟩, ⟨⟨false,1262001170⟩,⟨false,1267583134⟩⟩,
        ⟨⟨true,132575251⟩,⟨true,131882658⟩⟩, ⟨⟨false,13985486⟩,⟨false,14070957⟩⟩,
        ⟨⟨true,1507529⟩,⟨true,1496566⟩⟩, ⟨⟨false,161399⟩,⟨false,163299⟩⟩,
        ⟨⟨true,18040⟩,⟨true,17219⟩⟩, ⟨⟨false,1668⟩,⟨false,2365⟩⟩, ⟨⟨true,553⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14337224193126⟩,⟨false,14351250011078⟩⟩,
        ⟨⟨true,1266545526404⟩,⟨true,1264080467443⟩⟩,
        ⟨⟨false,123068095842⟩,⟨false,123409398862⟩⟩,
        ⟨⟨true,12364636188⟩,⟨true,12320238113⟩⟩, ⟨⟨false,1269024775⟩,⟨false,1274628333⟩⟩,
        ⟨⟨true,133329966⟩,⟨true,132634423⟩⟩, ⟨⟨false,14066686⟩,⟨false,14152540⟩⟩,
        ⟨⟨true,1516406⟩,⟨true,1505391⟩⟩, ⟨⟨false,162369⟩,⟨false,164271⟩⟩,
        ⟨⟨true,18151⟩,⟨true,17330⟩⟩, ⟨⟨false,1676⟩,⟨false,2375⟩⟩, ⟨⟨true,553⟩,⟨false,131⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14341124717161⟩,⟨false,14355155123741⟩⟩, [
        ⟨⟨false,14279634592010⟩,⟨false,14293687789491⟩⟩,
        ⟨⟨true,1260015590536⟩,⟨true,1257553046604⟩⟩,
        ⟨⟨false,122470427981⟩,⟨false,122810949578⟩⟩,
        ⟨⟨true,12294775911⟩,⟨true,12250513670⟩⟩, ⟨⟨false,1262338590⟩,⟨false,1267922021⟩⟩,
        ⟨⟨true,132542524⟩,⟨true,131849719⟩⟩, ⟨⟨false,13988647⟩,⟨false,14074186⟩⟩,
        ⟨⟨true,1507243⟩,⟨true,1496229⟩⟩, ⟨⟨false,161405⟩,⟨false,163354⟩⟩,
        ⟨⟨true,18056⟩,⟨true,17187⟩⟩, ⟨⟨false,1652⟩,⟨false,2397⟩⟩, ⟨⟨true,569⟩,⟨false,163⟩⟩], [
        ⟨⟨false,14341124717161⟩,⟨false,14355155123741⟩⟩,
        ⟨⟨true,1266170075029⟩,⟨true,1263704301434⟩⟩,
        ⟨⟨false,123104310525⟩,⟨false,123445709462⟩⟩,
        ⟨⟨true,12361135870⟩,⟨true,12316725673⟩⟩, ⟨⟨false,1269363794⟩,⟨false,1274968823⟩⟩,
        ⟨⟨true,133297083⟩,⟨true,132601327⟩⟩, ⟨⟨false,14069864⟩,⟨false,14155783⟩⟩,
        ⟨⟨true,1516118⟩,⟨true,1505054⟩⟩, ⟨⟨false,162376⟩,⟨false,164326⟩⟩,
        ⟨⟨true,18167⟩,⟨true,17298⟩⟩, ⟨⟨false,1660⟩,⟨false,2407⟩⟩, ⟨⟨true,569⟩,⟨false,163⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14343303233961⟩,⟨false,14357336607753⟩⟩, [
        ⟨⟨false,14281799528486⟩,⟨false,14295855695229⟩⟩,
        ⟨⟨true,1259773843520⟩,⟨true,1257310807311⟩⟩,
        ⟨⟨false,122497464615⟩,⟨false,122838059602⟩⟩,
        ⟨⟨true,12291747496⟩,⟨true,12247474848⟩⟩, ⟨⟨false,1262678326⟩,⟨false,1268263200⟩⟩,
        ⟨⟨true,132504371⟩,⟨true,131811333⟩⟩, ⟨⟨false,13992921⟩,⟨false,14078530⟩⟩,
        ⟨⟨true,1506782⟩,⟨true,1495718⟩⟩, ⟨⟨false,161436⟩,⟨false,163433⟩⟩,
        ⟨⟨true,18072⟩,⟨true,17155⟩⟩, ⟨⟨false,1636⟩,⟨false,2429⟩⟩, ⟨⟨true,585⟩,⟨false,195⟩⟩], [
        ⟨⟨false,14343303233961⟩,⟨false,14357336607753⟩⟩,
        ⟨⟨true,1265926806823⟩,⟨true,1263460540128⟩⟩,
        ⟨⟨false,123131517822⟩,⟨false,123472990362⟩⟩,
        ⟨⟨true,12358088278⟩,⟨true,12313667637⟩⟩, ⟨⟨false,1269705685⟩,⟨false,1275312169⟩⟩,
        ⟨⟨true,133258687⟩,⟨true,132562697⟩⟩, ⟨⟨false,14074163⟩,⟨false,14160155⟩⟩,
        ⟨⟨true,1515655⟩,⟨true,1504538⟩⟩, ⟨⟨false,162407⟩,⟨false,164405⟩⟩,
        ⟨⟨true,18183⟩,⟨true,17266⟩⟩, ⟨⟨false,1644⟩,⟨false,2439⟩⟩, ⟨⟨true,585⟩,⟨false,195⟩⟩,
        ⟨⟨true,247⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,137438953472⟩,⟨true,127621885367⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,137438953472⟩,⟨true,127621885367⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z49B0
