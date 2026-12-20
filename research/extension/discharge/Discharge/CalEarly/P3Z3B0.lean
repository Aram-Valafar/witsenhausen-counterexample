import Discharge.CalEarly.P3Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z3B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z3D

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

private def midA : Iv := ⟨⟨false,22346876642403⟩,⟨false,22348916885283⟩⟩
private def halfA : Iv := ⟨⟨false,4004641992373⟩,⟨false,4004705486554⟩⟩
private def midB : Iv := ⟨⟨false,30561786931596⟩,⟨false,30562838800126⟩⟩
private def halfB : Iv := ⟨⟨false,4209216428290⟩,⟨false,4210268296820⟩⟩
private def midDiff : Iv := ⟨⟨true,8214910289196⟩,⟨true,8213921914842⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131998195236⟩,⟨true,4131946031266⟩⟩,
    ⟨⟨false,131896002852⟩,⟨false,131896935355⟩⟩, ⟨⟨false,1164690073⟩,⟨false,1164781054⟩⟩,
    ⟨⟨true,13632805⟩,⟨true,13632666⟩⟩, ⟨⟨true,1033528⟩,⟨true,1033434⟩⟩,
    ⟨⟨false,11013⟩,⟨false,11018⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131941905521⟩,⟨false,4132002357077⟩⟩,
    ⟨⟨false,134051761022⟩,⟨false,134087806782⟩⟩, ⟨⟨false,1497505643⟩,⟨false,1498181585⟩⟩,
    ⟨⟨true,13223571⟩,⟨true,13210440⟩⟩, ⟨⟨true,1386643⟩,⟨true,1385329⟩⟩,
    ⟨⟨false,6611⟩,⟨false,6636⟩⟩, ⟨⟨false,2204⟩,⟨false,2213⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1753760824507⟩,⟨false,1754334386349⟩⟩, [
        ⟨⟨false,1742777119556⟩,⟨false,1743355848035⟩⟩,
        ⟨⟨true,195290420640⟩,⟨true,195136243114⟩⟩,
        ⟨⟨false,21879212207⟩,⟨false,21906743671⟩⟩, ⟨⟨true,2460774580⟩,⟨true,2456507899⟩⟩,
        ⟨⟨false,276179572⟩,⟨false,276794324⟩⟩, ⟨⟨true,31176498⟩,⟨true,31091739⟩⟩,
        ⟨⟨false,3504851⟩,⟨false,3516224⟩⟩, ⟨⟨true,397109⟩,⟨true,395589⟩⟩,
        ⟨⟨false,44691⟩,⟨false,44917⟩⟩, ⟨⟨true,5108⟩,⟨true,5036⟩⟩,
        ⟨⟨false,547⟩,⟨false,602⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1753760824507⟩,⟨false,1754334386349⟩⟩,
        ⟨⟨true,196523646138⟩,⟨true,196369458140⟩⟩,
        ⟨⟨false,22017860873⟩,⟨false,22045461318⟩⟩, ⟨⟨true,2476399059⟩,⟨true,2472116815⟩⟩,
        ⟨⟨false,277939123⟩,⟨false,278556532⟩⟩, ⟨⟨true,31375511⟩,⟨true,31290344⟩⟩,
        ⟨⟨false,3527298⟩,⟨false,3538724⟩⟩, ⟨⟨true,399656⟩,⟨true,398127⟩⟩,
        ⟨⟨false,44982⟩,⟨false,45206⟩⟩, ⟨⟨true,5140⟩,⟨true,5069⟩⟩,
        ⟨⟨false,553⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3037641143739⟩,⟨false,3038585880910⟩⟩, [
        ⟨⟨false,3020557477045⟩,⟨false,3021511166240⟩⟩,
        ⟨⟨true,319922155950⟩,⟨true,319665965957⟩⟩,
        ⟨⟨false,34037877093⟩,⟨false,34081923273⟩⟩, ⟨⟨true,3652333899⟩,⟨true,3645794668⟩⟩,
        ⟨⟨false,392716953⟩,⟨false,393620402⟩⟩, ⟨⟨true,42651081⟩,⟨true,42531320⟩⟩,
        ⟨⟨false,4629724⟩,⟨false,4645240⟩⟩, ⟨⟨true,508401⟩,⟨true,506375⟩⟩,
        ⟨⟨false,55601⟩,⟨false,55926⟩⟩, ⟨⟨true,6221⟩,⟨true,6092⟩⟩,
        ⟨⟨false,629⟩,⟨false,733⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3037641143739⟩,⟨false,3038585880910⟩⟩,
        ⟨⟨true,321752007170⟩,⟨true,321495846766⟩⟩,
        ⟨⟨false,34234993084⟩,⟨false,34279137446⟩⟩, ⟨⟨true,3673703917⟩,⟨true,3667142923⟩⟩,
        ⟨⟨false,395040874⟩,⟨false,395947927⟩⟩, ⟨⟨true,42905811⟩,⟨true,42785517⟩⟩,
        ⟨⟨false,4657657⟩,⟨false,4673235⟩⟩, ⟨⟨true,511490⟩,⟨true,509456⟩⟩,
        ⟨⟨false,55947⟩,⟨false,56265⟩⟩, ⟨⟨true,6255⟩,⟨true,6132⟩⟩,
        ⟨⟨false,635⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3969779489743⟩,⟨false,3970958387883⟩⟩, [
        ⟨⟨false,3949488068831⟩,⟨false,3950678517210⟩⟩,
        ⟨⟨true,396977202265⟩,⟨true,396653823231⟩⟩,
        ⟨⟨false,40434809268⟩,⟨false,40488506604⟩⟩, ⟨⟨true,4186351050⟩,⟨true,4178659196⟩⟩,
        ⟨⟨false,437214827⟩,⟨false,438244501⟩⟩, ⟨⟨true,46389172⟩,⟨true,46256241⟩⟩,
        ⟨⟨false,4942269⟩,⟨false,4959139⟩⟩, ⟨⟨true,534835⟩,⟨true,532646⟩⟩,
        ⟨⟨false,57795⟩,⟨false,58180⟩⟩, ⟨⟨true,6432⟩,⟨true,6254⟩⟩,
        ⟨⟨false,620⟩,⟨false,773⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3969779489743⟩,⟨false,3970958387883⟩⟩,
        ⟨⟨true,399074220231⟩,⟨true,398750911860⟩⟩,
        ⟨⟨false,40654239125⟩,⟨false,40708046255⟩⟩, ⟨⟨true,4209591249⟩,⟨true,4201875368⟩⟩,
        ⟨⟨false,439695487⟩,⟨false,440729066⟩⟩, ⟨⟨true,46657122⟩,⟨true,46523620⟩⟩,
        ⟨⟨false,4971311⟩,⟨false,4988249⟩⟩, ⟨⟨true,538018⟩,⟨true,535820⟩⟩,
        ⟨⟨false,58148⟩,⟨false,58526⟩⟩, ⟨⟨true,6467⟩,⟨true,6294⟩⟩,
        ⟨⟨false,626⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4640957720414⟩,⟨false,4642279820539⟩⟩, [
        ⟨⟨false,4619097710507⟩,⟨false,4620433029964⟩⟩,
        ⟨⟨true,442708275668⟩,⟨true,442340716052⟩⟩,
        ⟨⟨false,43563870802⟩,⟨false,43623024267⟩⟩, ⟨⟨true,4402007727⟩,⟨true,4393768059⟩⟩,
        ⟨⟨false,452056629⟩,⟨false,453136439⟩⟩, ⟨⟨true,47421218⟩,⟨true,47283902⟩⟩,
        ⟨⟨false,5013657⟩,⟨false,5030925⟩⟩, ⟨⟨true,539865⟩,⟨true,537601⟩⟩,
        ⟨⟨false,58118⟩,⟨false,58555⟩⟩, ⟨⟨true,6481⟩,⟨true,6254⟩⟩,
        ⟨⟨false,604⟩,⟨false,805⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4640957720414⟩,⟨false,4642279820539⟩⟩,
        ⟨⟨true,444913099948⟩,⟨true,444545638679⟩⟩,
        ⟨⟨false,43790740900⟩,⟨false,43850008441⟩⟩, ⟨⟨true,4425763847⟩,⟨true,4417499412⟩⟩,
        ⟨⟨false,454573086⟩,⟨false,455656882⟩⟩, ⟨⟨true,47691673⟩,⟨true,47553777⟩⟩,
        ⟨⟨false,5042873⟩,⟨false,5060209⟩⟩, ⟨⟨true,543059⟩,⟨true,540789⟩⟩,
        ⟨⟨false,58471⟩,⟨false,58901⟩⟩, ⟨⟨true,6516⟩,⟨true,6294⟩⟩,
        ⟨⟨false,610⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5120246215235⟩,⟨false,5121652457524⟩⟩, [
        ⟨⟨false,5097694944248⟩,⟨false,5099115396100⟩⟩,
        ⟨⟨true,468347960971⟩,⟨true,467951327417⟩⟩,
        ⟨⟨false,44942912057⟩,⟨false,45005006433⟩⟩, ⟨⟨true,4476952422⟩,⟨true,4468475891⟩⟩,
        ⟨⟨false,456127560⟩,⟨false,457224694⟩⟩, ⟨⟨true,47645510⟩,⟨true,47506968⟩⟩,
        ⟨⟨false,5025928⟩,⟨false,5043312⟩⟩, ⟨⟨true,540575⟩,⟨true,538258⟩⟩,
        ⟨⟨false,58132⟩,⟨false,58617⟩⟩, ⟨⟨true,6513⟩,⟨true,6238⟩⟩,
        ⟨⟨false,588⟩,⟨false,837⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5120246215235⟩,⟨false,5121652457524⟩⟩,
        ⟨⟨true,470590219142⟩,⟨true,470193698298⟩⟩,
        ⟨⟨false,45171822774⟩,⟨false,45234032657⟩⟩, ⟨⟨true,4500820568⟩,⟨true,4492319066⟩⟩,
        ⟨⟨false,458650175⟩,⟨false,459751314⟩⟩, ⟨⟨true,47916307⟩,⟨true,47777182⟩⟩,
        ⟨⟨false,5055166⟩,⟨false,5072615⟩⟩, ⟨⟨true,543770⟩,⟨true,541448⟩⟩,
        ⟨⟨false,58485⟩,⟨false,58963⟩⟩, ⟨⟨true,6548⟩,⟨true,6278⟩⟩,
        ⟨⟨false,594⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5459682136173⟩,⟨false,5461135152800⟩⟩, [
        ⟨⟨false,5436872730392⟩,⟨false,5438340482274⟩⟩,
        ⟨⟨true,481502301540⟩,⟨true,481086457882⟩⟩,
        ⟨⟨false,45457716442⟩,⟨false,45521279818⟩⟩, ⟨⟨true,4497448343⟩,⟨true,4488883776⟩⟩,
        ⟨⟨false,456945260⟩,⟨false,458047203⟩⟩, ⟨⟨true,47678866⟩,⟨true,47540044⟩⟩,
        ⟨⟨false,5027259⟩,⟨false,5044697⟩⟩, ⟨⟨true,540654⟩,⟨true,538289⟩⟩,
        ⟨⟨false,58116⟩,⟨false,58649⟩⟩, ⟨⟨true,6545⟩,⟨true,6222⟩⟩,
        ⟨⟨false,572⟩,⟨false,869⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5459682136173⟩,⟨false,5461135152800⟩⟩,
        ⟨⟨true,483754787020⟩,⟨true,483339061633⟩⟩,
        ⟨⟨false,45687037170⟩,⟨false,45750716469⟩⟩, ⟨⟨true,4521333125⟩,⟨true,4512743546⟩⟩,
        ⟨⟨false,459468552⟩,⟨false,460574503⟩⟩, ⟨⟨true,47949688⟩,⟨true,47810285⟩⟩,
        ⟨⟨false,5056497⟩,⟨false,5074003⟩⟩, ⟨⟨true,543849⟩,⟨true,541479⟩⟩,
        ⟨⟨false,58469⟩,⟨false,58995⟩⟩, ⟨⟨true,6580⟩,⟨true,6262⟩⟩,
        ⟨⟨false,578⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5698089820021⟩,⟨false,5699566699040⟩⟩, [
        ⟨⟨false,5675210039579⟩,⟨false,5676701882612⟩⟩,
        ⟨⟨true,487204981914⟩,⟨true,486776350884⟩⟩,
        ⟨⟨false,45597897061⟩,⟨false,45662094028⟩⟩, ⟨⟨true,4501024537⟩,⟨true,4492435378⟩⟩,
        ⟨⟨false,457037432⟩,⟨false,458140278⟩⟩, ⟨⟨true,47681359⟩,⟨true,47542465⟩⟩,
        ⟨⟨false,5027301⟩,⟨false,5044787⟩⟩, ⟨⟨true,540686⟩,⟨true,538273⟩⟩,
        ⟨⟨false,58100⟩,⟨false,58681⟩⟩, ⟨⟨true,6577⟩,⟨true,6206⟩⟩,
        ⟨⟨false,556⟩,⟨false,901⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5698089820021⟩,⟨false,5699566699040⟩⟩,
        ⟨⟨true,489459249020⟩,⟨true,489030737508⟩⟩,
        ⟨⟨false,45827264066⟩,⟨false,45891577046⟩⟩, ⟨⟨true,4524910552⟩,⟨true,4516296371⟩⟩,
        ⟨⟨false,459560759⟩,⟨false,460667613⟩⟩, ⟨⟨true,47952181⟩,⟨true,47812706⟩⟩,
        ⟨⟨false,5056539⟩,⟨false,5074094⟩⟩, ⟨⟨true,543881⟩,⟨true,541463⟩⟩,
        ⟨⟨false,58453⟩,⟨false,59027⟩⟩, ⟨⟨true,6612⟩,⟨true,6246⟩⟩,
        ⟨⟨false,562⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5864157205988⟩,⟨false,5865644452205⟩⟩, [
        ⟨⟨false,5841269171761⟩,⟨false,5842771435710⟩⟩,
        ⟨⟨true,488700309215⟩,⟨true,488263076443⟩⟩,
        ⟨⟨false,45614260815⟩,⟨false,45678636717⟩⟩, ⟨⟨true,4501227265⟩,⟨true,4492634818⟩⟩,
        ⟨⟨false,457039991⟩,⟨false,458142930⟩⟩, ⟨⟨true,47681422⟩,⟨true,47542478⟩⟩,
        ⟨⟨false,5027285⟩,⟨false,5044819⟩⟩, ⟨⟨true,540718⟩,⟨true,538257⟩⟩,
        ⟨⟨false,58084⟩,⟨false,58713⟩⟩, ⟨⟨true,6609⟩,⟨true,6190⟩⟩,
        ⟨⟨false,540⟩,⟨false,933⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5864157205988⟩,⟨false,5865644452205⟩⟩,
        ⟨⟨true,490954676876⟩,⟨true,490517563606⟩⟩,
        ⟨⟨false,45843629117⟩,⟨false,45908121042⟩⟩, ⟨⟨true,4525113296⟩,⟨true,4516495828⟩⟩,
        ⟨⟨false,459563318⟩,⟨false,460670265⟩⟩, ⟨⟨true,47952244⟩,⟨true,47812719⟩⟩,
        ⟨⟨false,5056523⟩,⟨false,5074126⟩⟩, ⟨⟨true,543913⟩,⟨true,541447⟩⟩,
        ⟨⟨false,58437⟩,⟨false,59059⟩⟩, ⟨⟨true,6644⟩,⟨true,6230⟩⟩,
        ⟨⟨false,546⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5978877965480⟩,⟨false,5980372331444⟩⟩, [
        ⟨⟨false,5955986778582⟩,⟨false,5957496189869⟩⟩,
        ⟨⟨true,488013962758⟩,⟨true,487570857418⟩⟩,
        ⟨⟨false,45620498624⟩,⟨false,45684954095⟩⟩, ⟨⟨true,4501163269⟩,⟨true,4492569609⟩⟩,
        ⟨⟨false,457040678⟩,⟨false,458143675⟩⟩, ⟨⟨true,47681435⟩,⟨true,47542443⟩⟩,
        ⟨⟨false,5027269⟩,⟨false,5044851⟩⟩, ⟨⟨true,540735⟩,⟨true,538226⟩⟩,
        ⟨⟨false,58068⟩,⟨false,58745⟩⟩, ⟨⟨true,6626⟩,⟨true,6159⟩⟩,
        ⟨⟨false,524⟩,⟨false,965⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5978877965480⟩,⟨false,5980372331444⟩⟩,
        ⟨⟨true,490268297978⟩,⟨true,489825312419⟩⟩,
        ⟨⟨false,45849867280⟩,⟨false,45914438779⟩⟩, ⟨⟨true,4525049297⟩,⟨true,4516430614⟩⟩,
        ⟨⟨false,459564005⟩,⟨false,460671010⟩⟩, ⟨⟨true,47952257⟩,⟨true,47812684⟩⟩,
        ⟨⟨false,5056507⟩,⟨false,5074158⟩⟩, ⟨⟨true,543930⟩,⟨true,541416⟩⟩,
        ⟨⟨false,58421⟩,⟨false,59091⟩⟩, ⟨⟨true,6661⟩,⟨true,6199⟩⟩,
        ⟨⟨false,530⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6057472463647⟩,⟨false,6058975005943⟩⟩, [
        ⟨⟨false,6034563069326⟩,⟨false,6036080734665⟩⟩,
        ⟨⟨true,486360991812⟩,⟨true,485913811622⟩⟩,
        ⟨⟨false,45656749524⟩,⟨false,45721367691⟩⟩, ⟨⟨true,4500337895⟩,⟨true,4491738537⟩⟩,
        ⟨⟨false,457060086⟩,⟨false,458163291⟩⟩, ⟨⟨true,47680990⟩,⟨true,47541944⟩⟩,
        ⟨⟨false,5027259⟩,⟨false,5044889⟩⟩, ⟨⟨true,540751⟩,⟨true,538194⟩⟩,
        ⟨⟨false,58052⟩,⟨false,58777⟩⟩, ⟨⟨true,6642⟩,⟨true,6127⟩⟩,
        ⟨⟨false,508⟩,⟨false,997⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6057472463647⟩,⟨false,6058975005943⟩⟩,
        ⟨⟨true,488614912342⟩,⟨true,488167852979⟩⟩,
        ⟨⟨false,45886127937⟩,⟨false,45950862133⟩⟩, ⟨⟨true,4524223687⟩,⟨true,4515599302⟩⟩,
        ⟨⟨false,459583420⟩,⟨false,460690632⟩⟩, ⟨⟨true,47951811⟩,⟨true,47812185⟩⟩,
        ⟨⟨false,5056497⟩,⟨false,5074196⟩⟩, ⟨⟨true,543946⟩,⟨true,541384⟩⟩,
        ⟨⟨false,58405⟩,⟨false,59123⟩⟩, ⟨⟨true,6677⟩,⟨true,6167⟩⟩,
        ⟨⟨false,514⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6110872784902⟩,⟨false,6112383140359⟩⟩, [
        ⟨⟨false,6087927898300⟩,⟨false,6089453467533⟩⟩,
        ⟨⟨true,484431553856⟩,⟨true,483981508326⟩⟩,
        ⟨⟨false,45727520483⟩,⟨false,45792334643⟩⟩, ⟨⟨true,4497705500⟩,⟨true,4489095439⟩⟩,
        ⟨⟨false,457159292⟩,⟨false,458263088⟩⟩, ⟨⟨true,47677225⟩,⟨true,47538106⟩⟩,
        ⟨⟨false,5027380⟩,⟨false,5045060⟩⟩, ⟨⟨true,540767⟩,⟨true,538162⟩⟩,
        ⟨⟨false,58036⟩,⟨false,58809⟩⟩, ⟨⟨true,6658⟩,⟨true,6095⟩⟩,
        ⟨⟨false,492⟩,⟨false,1029⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6110872784902⟩,⟨false,6112383140359⟩⟩,
        ⟨⟨true,486684154211⟩,⟨true,486234231166⟩⟩,
        ⟨⟨false,45956948669⟩,⟨false,46021878848⟩⟩, ⟨⟨true,4521589392⟩,⟨true,4512954300⟩⟩,
        ⟨⟨false,459682701⟩,⟨false,460790501⟩⟩, ⟨⟨true,47948045⟩,⟨true,47808344⟩⟩,
        ⟨⟨false,5056619⟩,⟨false,5074367⟩⟩, ⟨⟨true,543962⟩,⟨true,541352⟩⟩,
        ⟨⟨false,58389⟩,⟨false,59155⟩⟩, ⟨⟨true,6693⟩,⟨true,6135⟩⟩,
        ⟨⟨false,498⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6146855769759⟩,⟨false,6148372922585⟩⟩, [
        ⟨⟨false,6123863059613⟩,⟨false,6125395510295⟩⟩,
        ⟨⟨true,482586658626⟩,⟨true,482134575067⟩⟩,
        ⟨⟨false,45822920478⟩,⟨false,45887930078⟩⟩, ⟨⟨true,4492736854⟩,⟨true,4484112197⟩⟩,
        ⟨⟨false,457419870⟩,⟨false,458524706⟩⟩, ⟨⟨true,47663486⟩,⟨true,47524256⟩⟩,
        ⟨⟨false,5028088⟩,⟨false,5045818⟩⟩, ⟨⟨true,540752⟩,⟨true,538099⟩⟩,
        ⟨⟨false,58020⟩,⟨false,58841⟩⟩, ⟨⟨true,6674⟩,⟨true,6063⟩⟩,
        ⟨⟨false,476⟩,⟨false,1061⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6146855769759⟩,⟨false,6148372922585⟩⟩,
        ⟨⟨true,484836768326⟩,⟨true,484384809172⟩⟩,
        ⟨⟨false,46052479299⟩,⟨false,46117604927⟩⟩, ⟨⟨true,4516613847⟩,⟨true,4507964156⟩⟩,
        ⟨⟨false,459943644⟩,⟨false,461052487⟩⟩, ⟨⟨true,47934287⟩,⟨true,47794473⟩⟩,
        ⟨⟨false,5057327⟩,⟨false,5075127⟩⟩, ⟨⟨true,543947⟩,⟨true,541289⟩⟩,
        ⟨⟨false,58373⟩,⟨false,59187⟩⟩, ⟨⟨true,6709⟩,⟨true,6103⟩⟩,
        ⟨⟨false,482⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6170902281948⟩,⟨false,6172425008958⟩⟩, [
        ⟨⟨false,6147856012026⟩,⟨false,6149394105897⟩⟩,
        ⟨⟨true,480989024545⟩,⟨true,480535478904⟩⟩,
        ⟨⟨false,45929761110⟩,⟨false,45994948005⟩⟩, ⟨⟨true,4485560965⟩,⟨true,4476919298⟩⟩,
        ⟨⟨false,457903889⟩,⟨false,459010239⟩⟩, ⟨⟨true,47630722⟩,⟨true,47491323⟩⟩,
        ⟨⟨false,5030293⟩,⟨false,5048083⟩⟩, ⟨⟨true,540624⟩,⟨true,537922⟩⟩,
        ⟨⟨false,58006⟩,⟨false,58875⟩⟩, ⟨⟨true,6690⟩,⟨true,6031⟩⟩,
        ⟨⟨false,460⟩,⟨false,1093⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6170902281948⟩,⟨false,6172425008958⟩⟩,
        ⟨⟨true,483235537029⟩,⟨true,482782117617⟩⟩,
        ⟨⟨false,46159562576⟩,⟨false,46224865540⟩⟩, ⟨⟨true,4509421522⟩,⟨true,4500754807⟩⟩,
        ⟨⟨false,460428778⟩,⟨false,461539140⟩⟩, ⟨⟨true,47901446⟩,⟨true,47761464⟩⟩,
        ⟨⟨false,5059537⟩,⟨false,5077398⟩⟩, ⟨⟨true,543819⟩,⟨true,541111⟩⟩,
        ⟨⟨false,58359⟩,⟨false,59221⟩⟩, ⟨⟨true,6725⟩,⟨true,6071⟩⟩,
        ⟨⟨false,466⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6186839356004⟩,⟨false,6188366466079⟩⟩, [
        ⟨⟨false,6163739510172⟩,⟨false,6165282039165⟩⟩,
        ⟨⟨true,479688184592⟩,⟨true,479233575656⟩⟩,
        ⟨⟨false,46036602589⟩,⟨false,46101941696⟩⟩, ⟨⟨true,4476760387⟩,⟨true,4468100960⟩⟩,
        ⟨⟨false,458630878⟩,⟨false,459739132⟩⟩, ⟨⟨true,47570516⟩,⟨true,47430884⟩⟩,
        ⟨⟨false,5035272⟩,⟨false,5053130⟩⟩, ⟨⟨true,540231⟩,⟨true,537481⟩⟩,
        ⟨⟨false,58017⟩,⟨false,58935⟩⟩, ⟨⟨true,6706⟩,⟨true,5999⟩⟩,
        ⟨⟨false,444⟩,⟨false,1125⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6186839356004⟩,⟨false,6188366466079⟩⟩,
        ⟨⟨true,481930283962⟩,⟨true,481475802929⟩⟩,
        ⟨⟨false,46266768611⟩,⟨false,46332223868⟩⟩, ⟨⟨true,4500590738⟩,⟨true,4491906244⟩⟩,
        ⟨⟨false,461158275⟩,⟨false,462270545⟩⟩, ⟨⟨true,47841033⟩,⟨true,47700814⟩⟩,
        ⟨⟨false,5064534⟩,⟨false,5082463⟩⟩, ⟨⟨true,543426⟩,⟨true,540667⟩⟩,
        ⟨⟨false,58371⟩,⟨false,59281⟩⟩, ⟨⟨true,6741⟩,⟨true,6039⟩⟩,
        ⟨⟨false,450⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6197314661024⟩,⟨false,6198845107996⟩⟩, [
        ⟨⟨false,6174165223036⟩,⟨false,6175711125570⟩⟩,
        ⟨⟨true,478674055224⟩,⟨true,478218658681⟩⟩,
        ⟨⟨false,46135450382⟩,⟨false,46200915494⟩⟩, ⟨⟨true,4467105779⟩,⟨true,4458429135⟩⟩,
        ⟨⟨false,459575802⟩,⟨false,460686221⟩⟩, ⟨⟨true,47477863⟩,⟨true,47337930⟩⟩,
        ⟨⟨false,5044357⟩,⟨false,5062290⟩⟩, ⟨⟨true,539360⟩,⟨true,536558⟩⟩,
        ⟨⟨false,58082⟩,⟨false,59048⟩⟩, ⟨⟨true,6722⟩,⟨true,5967⟩⟩,
        ⟨⟨false,428⟩,⟨false,1157⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6197314661024⟩,⟨false,6198845107996⟩⟩,
        ⟨⟨true,480911310746⟩,⟨true,480456043347⟩⟩,
        ⟨⟨false,46366090481⟩,⟨false,46431671881⟩⟩, ⟨⟨true,4490889633⟩,⟨true,4482187889⟩⟩,
        ⟨⟨false,462107770⟩,⟨false,463222210⟩⟩, ⟨⟨true,47747931⟩,⟨true,47607410⟩⟩,
        ⟨⟨false,5073662⟩,⟨false,5091670⟩⟩, ⟨⟨true,542550⟩,⟨true,539739⟩⟩,
        ⟨⟨false,58436⟩,⟨false,59394⟩⟩, ⟨⟨true,6757⟩,⟨true,6007⟩⟩,
        ⟨⟨false,434⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6204143177360⟩,⟨false,6205676098894⟩⟩, [
        ⟨⟨false,6180950401730⟩,⟨false,6182498802936⟩⟩,
        ⟨⟨true,477909320005⟩,⟨true,477453342512⟩⟩,
        ⟨⟨false,46221773688⟩,⟨false,46287340296⟩⟩, ⟨⟨true,4457346626⟩,⟨true,4448654160⟩⟩,
        ⟨⟨false,460680806⟩,⟨false,461793537⟩⟩, ⟨⟨true,47352568⟩,⟨true,47212283⟩⟩,
        ⟨⟨false,5058567⟩,⟨false,5076587⟩⟩, ⟨⟨true,537765⟩,⟨true,534911⟩⟩,
        ⟨⟨false,58244⟩,⟨false,59258⟩⟩, ⟨⟨true,6725⟩,⟨true,5922⟩⟩,
        ⟨⟨false,412⟩,⟨false,1189⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6204143177360⟩,⟨false,6205676098894⟩⟩,
        ⟨⟨true,480141675933⟩,⟨true,479685828277⟩⟩,
        ⟨⟨false,46452968561⟩,⟨false,46518651639⟩⟩, ⟨⟨true,4481067569⟩,⟨true,4472349952⟩⟩,
        ⟨⟨false,463219922⟩,⟨false,464336678⟩⟩, ⟨⟨true,47621825⟩,⟨true,47480949⟩⟩,
        ⟨⟨false,5087965⟩,⟨false,5106061⟩⟩, ⟨⟨true,540947⟩,⟨true,538078⟩⟩,
        ⟨⟨false,58598⟩,⟨false,59604⟩⟩, ⟨⟨true,6760⟩,⟨true,5962⟩⟩,
        ⟨⟨false,418⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5792566423051⟩,⟨false,5799570621814⟩⟩, [
        ⟨⟨false,5755066421157⟩,⟨false,5762078685777⟩⟩,
        ⟨⟨true,656298117340⟩,⟨true,654975655694⟩⟩,
        ⟨⟨false,74641982984⟩,⟨false,74853240363⟩⟩, ⟨⟨true,8548731905⟩,⟨true,8517624621⟩⟩,
        ⟨⟨false,973250025⟩,⟨false,977614795⟩⟩, ⟨⟨true,111944147⟩,⟨true,111350817⟩⟩,
        ⟨⟨false,12756065⟩,⟨false,12834967⟩⟩, ⟨⟨true,1473478⟩,⟨true,1463125⟩⟩,
        ⟨⟨false,168012⟩,⟨false,169383⟩⟩, ⟨⟨true,19511⟩,⟨true,19301⟩⟩,
        ⟨⟨false,2196⟩,⟨false,2272⟩⟩, ⟨⟨true,288⟩,⟨true,230⟩⟩], [
        ⟨⟨false,5792566423051⟩,⟨false,5799570621814⟩⟩,
        ⟨⟨true,660579981361⟩,⟨true,659254930633⟩⟩,
        ⟨⟨false,75130950174⟩,⟨false,75342909518⟩⟩, ⟨⟨true,8604803130⟩,⟨true,8573568471⟩⟩,
        ⟨⟨false,979658873⟩,⟨false,984043692⟩⟩, ⟨⟨true,112682195⟩,⟨true,112085923⟩⟩,
        ⟨⟨false,12840488⟩,⟨false,12919806⟩⟩, ⟨⟨true,1483237⟩,⟨true,1472833⟩⟩,
        ⟨⟨false,169130⟩,⟨false,170506⟩⟩, ⟨⟨true,19640⟩,⟨true,19432⟩⟩,
        ⟨⟨false,2212⟩,⟨false,2286⟩⟩, ⟨⟨true,290⟩,⟨true,232⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9421777227302⟩,⟨false,9432630837590⟩⟩, [
        ⟨⟨false,9366407132245⟩,⟨false,9377277421955⟩⟩,
        ⟨⟨true,1015194166654⟩,⟨true,1013175377279⟩⟩,
        ⟨⟨false,110234491276⟩,⟨false,110546591723⟩⟩,
        ⟨⟨true,12104869115⟩,⟨true,12060524169⟩⟩, ⟨⟨false,1326526594⟩,⟨false,1332535357⟩⟩,
        ⟨⟨true,147428182⟩,⟨true,146637752⟩⟩, ⟨⟨false,16286603⟩,⟨false,16388595⟩⟩,
        ⟨⟨true,1829970⟩,⟨true,1816932⟩⟩, ⟨⟨false,203509⟩,⟨false,205216⟩⟩,
        ⟨⟨true,23137⟩,⟨true,22847⟩⟩, ⟨⟨false,2532⟩,⟨false,2661⟩⟩, ⟨⟨true,352⟩,⟨true,239⟩⟩], [
        ⟨⟨false,9421777227302⟩,⟨false,9432630837590⟩⟩,
        ⟨⟨true,1021255590992⟩,⟨true,1019233466106⟩⟩,
        ⟨⟨false,110900832487⟩,⟨false,111213871654⟩⟩,
        ⟨⟨true,12178697553⟩,⟨true,12134185130⟩⟩, ⟨⟨false,1334708098⟩,⟨false,1340742597⟩⟩,
        ⟨⟨true,148344623⟩,⟨true,147550509⟩⟩, ⟨⟨false,16388859⟩,⟨false,16491357⟩⟩,
        ⟨⟨true,1841535⟩,⟨true,1828431⟩⟩, ⟨⟨false,204809⟩,⟨false,206522⟩⟩,
        ⟨⟨true,23288⟩,⟨true,22997⟩⟩, ⟨⟨false,2548⟩,⟨false,2677⟩⟩, ⟨⟨true,354⟩,⟨true,241⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11674860956465⟩,⟨false,11687769955771⟩⟩, [
        ⟨⟨false,11611430539933⟩,⟨false,11624362610588⟩⟩,
        ⟨⟨true,1205210472374⟩,⟨true,1202831808692⟩⟩,
        ⟨⟨false,126296387186⟩,⟨false,126654985459⟩⟩,
        ⟨⟨true,13473815412⟩,⟨true,13424137565⟩⟩, ⟨⟨false,1442572773⟩,⟨false,1449155476⟩⟩,
        ⟨⟨true,157386626⟩,⟨true,156536778⟩⟩, ⟨⟨false,17132941⟩,⟨false,17240953⟩⟩,
        ⟨⟨true,1903103⟩,⟨true,1889441⟩⟩, ⟨⟨false,209715⟩,⟨false,211525⟩⟩,
        ⟨⟨true,23704⟩,⟨true,23356⟩⟩, ⟨⟨false,2553⟩,⟨false,2733⟩⟩, ⟨⟨true,384⟩,⟨true,223⟩⟩], [
        ⟨⟨false,11674860956465⟩,⟨false,11687769955771⟩⟩,
        ⟨⟨true,1211956354197⟩,⟨true,1209574202879⟩⟩,
        ⟨⟨false,127020964564⟩,⟨false,127380574681⟩⟩,
        ⟨⟨true,13552623046⟩,⟨true,13502766264⟩⟩, ⟨⟨false,1451179016⟩,⟨false,1457788887⟩⟩,
        ⟨⟨true,158339626⟩,⟨true,157485933⟩⟩, ⟨⟨false,17238326⟩,⟨false,17346858⟩⟩,
        ⟨⟨true,1914940⟩,⟨true,1901210⟩⟩, ⟨⟨false,211038⟩,⟨false,212853⟩⟩,
        ⟨⟨true,23857⟩,⟨true,23508⟩⟩, ⟨⟨false,2569⟩,⟨false,2750⟩⟩, ⟨⟨true,386⟩,⟨true,225⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13060871167251⟩,⟨false,13074838959708⟩⟩, [
        ⟨⟨false,12994060229988⟩,⟨false,13008055086986⟩⟩,
        ⟨⟨true,1301738078677⟩,⟨true,1299176279585⟩⟩,
        ⟨⟨false,133034775116⟩,⟨false,133413985033⟩⟩,
        ⟨⟨true,13948819756⟩,⟨true,13897134951⟩⟩, ⟨⟨false,1475891956⟩,⟨false,1482656401⟩⟩,
        ⟨⟨true,159757546⟩,⟨true,158891907⟩⟩, ⟨⟨false,17299948⟩,⟨false,17409321⟩⟩,
        ⟨⟨true,1915112⟩,⟨true,1901307⟩⟩, ⟨⟨false,210540⟩,⟨false,212407⟩⟩,
        ⟨⟨true,23791⟩,⟨true,23392⟩⟩, ⟨⟨false,2537⟩,⟨false,2765⟩⟩, ⟨⟨true,416⟩,⟨true,207⟩⟩], [
        ⟨⟨false,13060871167251⟩,⟨false,13074838959708⟩⟩,
        ⟨⟨true,1308721256654⟩,⟨true,1306155968862⟩⟩,
        ⟨⟨false,133776068289⟩,⟨false,134156310372⟩⟩,
        ⟨⟨true,14028811839⟩,⟨true,13976945206⟩⟩, ⟨⟨false,1484581995⟩,⟨false,1491373923⟩⟩,
        ⟨⟨true,160716538⟩,⟨true,159847025⟩⟩, ⟨⟨false,17405759⟩,⟨false,17515656⟩⟩,
        ⟨⟨true,1926982⟩,⟨true,1913103⟩⟩, ⟨⟨false,211866⟩,⟨false,213737⟩⟩,
        ⟨⟨true,23944⟩,⟨true,23544⟩⟩, ⟨⟨false,2553⟩,⟨false,2782⟩⟩, ⟨⟨true,418⟩,⟨true,209⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13905720935324⟩,⟨false,13920208859397⟩⟩, [
        ⟨⟨false,13837631519130⟩,⟨false,13852148675992⟩⟩,
        ⟨⟨true,1348056240847⟩,⟨true,1345402501889⟩⟩,
        ⟨⟨false,135583259269⟩,⟨false,135971128352⟩⟩,
        ⟨⟨true,14090829743⟩,⟨true,14038460012⟩⟩, ⟨⟨false,1483773335⟩,⟨false,1490587748⟩⟩,
        ⟨⟨true,160202940⟩,⟨true,159333793⟩⟩, ⟨⟨false,17324836⟩,⟨false,17434477⟩⟩,
        ⟨⟨true,1916562⟩,⟨true,1902694⟩⟩, ⟨⟨false,210595⟩,⟨false,212514⟩⟩,
        ⟨⟨true,23823⟩,⟨true,23376⟩⟩, ⟨⟨false,2521⟩,⟨false,2797⟩⟩, ⟨⟨true,448⟩,⟨true,191⟩⟩], [
        ⟨⟨false,13905720935324⟩,⟨false,13920208859397⟩⟩,
        ⟨⟨true,1355110299408⟩,⟨true,1352453088751⟩⟩,
        ⟨⟨false,136328506259⟩,⟨false,136717412466⟩⟩,
        ⟨⟨true,14171044130⟩,⟨true,14118491959⟩⟩, ⟨⟨false,1492475871⟩,⟨false,1499317815⟩⟩,
        ⟨⟨true,161162644⟩,⟨true,160289619⟩⟩, ⟨⟨false,17430688⟩,⟨false,17540852⟩⟩,
        ⟨⟨true,1928433⟩,⟨true,1914493⟩⟩, ⟨⟨false,211921⟩,⟨false,213845⟩⟩,
        ⟨⟨true,23976⟩,⟨true,23528⟩⟩, ⟨⟨false,2537⟩,⟨false,2814⟩⟩, ⟨⟨true,450⟩,⟨true,193⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14416010289740⟩,⟨false,14430736754835⟩⟩, [
        ⟨⟨false,14347510265030⟩,⟨false,14362266976898⟩⟩,
        ⟨⟨true,1368409280120⟩,⟨true,1365709701425⟩⟩,
        ⟨⟨false,136401437425⟩,⟨false,136792668683⟩⟩,
        ⟨⟨true,14124357480⟩,⟨true,14071786872⟩⟩, ⟨⟨false,1485144784⟩,⟨false,1491970218⟩⟩,
        ⟨⟨true,160260506⟩,⟨true,159390753⟩⟩, ⟨⟨false,17327200⟩,⟨false,17436915⟩⟩,
        ⟨⟨true,1916689⟩,⟨true,1902772⟩⟩, ⟨⟨false,210579⟩,⟨false,212546⟩⟩,
        ⟨⟨true,23855⟩,⟨true,23360⟩⟩, ⟨⟨false,2505⟩,⟨false,2829⟩⟩, ⟨⟨true,480⟩,⟨true,175⟩⟩], [
        ⟨⟨false,14416010289740⟩,⟨false,14430736754835⟩⟩,
        ⟨⟨true,1375480055074⟩,⟨true,1372777013407⟩⟩,
        ⟨⟨false,137147372679⟩,⟨false,137539642083⟩⟩,
        ⟨⟨true,14204600566⟩,⟨true,14151847411⟩⟩, ⟨⟨false,1493848517⟩,⟨false,1500701490⟩⟩,
        ⟨⟨true,161220262⟩,⟨true,160346630⟩⟩, ⟨⟨false,17433058⟩,⟨false,17543293⟩⟩,
        ⟨⟨true,1928560⟩,⟨true,1914571⟩⟩, ⟨⟨false,211905⟩,⟨false,213877⟩⟩,
        ⟨⟨true,24008⟩,⟨true,23512⟩⟩, ⟨⟨false,2521⟩,⟨false,2846⟩⟩, ⟨⟨true,482⟩,⟨true,177⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14721416233903⟩,⟨false,14736240230884⟩⟩, [
        ⟨⟨false,14652819212946⟩,⟨false,14667673836078⟩⟩,
        ⟨⟨true,1375994821619⟩,⟨true,1373272274982⟩⟩,
        ⟨⟨false,136594450678⟩,⟨false,136986813695⟩⟩,
        ⟨⟨true,14129460189⟩,⟨true,14076845019⟩⟩, ⟨⟨false,1485280385⟩,⟨false,1492107459⟩⟩,
        ⟨⟨true,160264289⟩,⟨true,159394442⟩⟩, ⟨⟨false,17327279⟩,⟨false,17437045⟩⟩,
        ⟨⟨true,1916721⟩,⟨true,1902756⟩⟩, ⟨⟨false,210563⟩,⟨false,212578⟩⟩,
        ⟨⟨true,23887⟩,⟨true,23344⟩⟩, ⟨⟨false,2489⟩,⟨false,2861⟩⟩, ⟨⟨true,512⟩,⟨true,159⟩⟩], [
        ⟨⟨false,14721416233903⟩,⟨false,14736240230884⟩⟩,
        ⟨⟨true,1383068136196⟩,⟨true,1380342128675⟩⟩,
        ⟨⟨false,137340454075⟩,⟨false,137733855401⟩⟩,
        ⟨⟨true,14209705149⟩,⟨true,14156907421⟩⟩, ⟨⟨false,1493984172⟩,⟨false,1500838780⟩⟩,
        ⟨⟨true,161224046⟩,⟨true,160350319⟩⟩, ⟨⟨false,17433138⟩,⟨false,17543423⟩⟩,
        ⟨⟨true,1928592⟩,⟨true,1914555⟩⟩, ⟨⟨false,211889⟩,⟨false,213909⟩⟩,
        ⟨⟨true,24040⟩,⟨true,23496⟩⟩, ⟨⟨false,2505⟩,⟨false,2878⟩⟩, ⟨⟨true,514⟩,⟨true,161⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14902534569974⟩,⟨false,14917389595779⟩⟩, [
        ⟨⟨false,14833927348229⟩,⟨false,14848813078662⟩⟩,
        ⟨⟨true,1377750094712⟩,⟨true,1375015777010⟩⟩,
        ⟨⟨false,136614645154⟩,⟨false,137007263729⟩⟩,
        ⟨⟨true,14129722315⟩,⟨true,14077102286⟩⟩, ⟨⟨false,1485283829⟩,⟨false,1492111027⟩⟩,
        ⟨⟨true,160264365⟩,⟨true,159394470⟩⟩, ⟨⟨false,17327263⟩,⟨false,17437077⟩⟩,
        ⟨⟨true,1916753⟩,⟨true,1902740⟩⟩, ⟨⟨false,210547⟩,⟨false,212610⟩⟩,
        ⟨⟨true,23919⟩,⟨true,23328⟩⟩, ⟨⟨false,2473⟩,⟨false,2893⟩⟩, ⟨⟨true,544⟩,⟨true,143⟩⟩], [
        ⟨⟨false,14902534569974⟩,⟨false,14917389595779⟩⟩,
        ⟨⟨true,1384823539121⟩,⟨true,1382085760574⟩⟩,
        ⟨⟨false,137360650297⟩,⟨false,137754307196⟩⟩,
        ⟨⟨true,14209967299⟩,⟨true,14157164713⟩⟩, ⟨⟨false,1493987617⟩,⟨false,1500842348⟩⟩,
        ⟨⟨true,161224122⟩,⟨true,160350347⟩⟩, ⟨⟨false,17433122⟩,⟨false,17543455⟩⟩,
        ⟨⟨true,1928624⟩,⟨true,1914539⟩⟩, ⟨⟨false,211873⟩,⟨false,213941⟩⟩,
        ⟨⟨true,24072⟩,⟨true,23480⟩⟩, ⟨⟨false,2489⟩,⟨false,2910⟩⟩, ⟨⟨true,546⟩,⟨true,145⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15008958973187⟩,⟨false,15023831230973⟩⟩, [
        ⟨⟨false,14940349066282⟩,⟨false,14955252059316⟩⟩,
        ⟨⟨true,1377160370412⟩,⟨true,1374419348029⟩⟩,
        ⟨⟨false,136619943225⟩,⟨false,137012644799⟩⟩,
        ⟨⟨true,14129668814⟩,⟨true,14077047565⟩⟩, ⟨⟨false,1485284391⟩,⟨false,1492111650⟩⟩,
        ⟨⟨true,160264378⟩,⟨true,159394435⟩⟩, ⟨⟨false,17327247⟩,⟨false,17437109⟩⟩,
        ⟨⟨true,1916770⟩,⟨true,1902709⟩⟩, ⟨⟨false,210531⟩,⟨false,212642⟩⟩,
        ⟨⟨true,23936⟩,⟨true,23297⟩⟩, ⟨⟨false,2457⟩,⟨false,2925⟩⟩, ⟨⟨true,561⟩,⟨true,112⟩⟩], [
        ⟨⟨false,15008958973187⟩,⟨false,15023831230973⟩⟩,
        ⟨⟨true,1384233787633⟩,⟨true,1381489304673⟩⟩,
        ⟨⟨false,137365948660⟩,⟨false,137759688563⟩⟩,
        ⟨⟨true,14209913796⟩,⟨true,14157109989⟩⟩, ⟨⟨false,1493988179⟩,⟨false,1500842971⟩⟩,
        ⟨⟨true,161224135⟩,⟨true,160350312⟩⟩, ⟨⟨false,17433106⟩,⟨false,17543487⟩⟩,
        ⟨⟨true,1928641⟩,⟨true,1914508⟩⟩, ⟨⟨false,211857⟩,⟨false,213973⟩⟩,
        ⟨⟨true,24089⟩,⟨true,23449⟩⟩, ⟨⟨false,2473⟩,⟨false,2942⟩⟩, ⟨⟨true,563⟩,⟨true,114⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15070918409380⟩,⟨false,15085810543926⟩⟩, [
        ⟨⟨false,15002294346724⟩,⟨false,15017217294454⟩⟩,
        ⟨⟨true,1375868392094⟩,⟨true,1373123026397⟩⟩,
        ⟨⟨false,136648088071⟩,⟨false,137040959591⟩⟩,
        ⟨⟨true,14129030970⟩,⟨true,14076404022⟩⟩, ⟨⟨false,1485299341⟩,⟨false,1492126812⟩⟩,
        ⟨⟨true,160264038⟩,⟨true,159394045⟩⟩, ⟨⟨false,17327234⟩,⟨false,17437144⟩⟩,
        ⟨⟨true,1916786⟩,⟨true,1902677⟩⟩, ⟨⟨false,210515⟩,⟨false,212674⟩⟩,
        ⟨⟨true,23952⟩,⟨true,23265⟩⟩, ⟨⟨false,2441⟩,⟨false,2957⟩⟩, ⟨⟨true,577⟩,⟨true,80⟩⟩], [
        ⟨⟨false,15070918409380⟩,⟨false,15085810543926⟩⟩,
        ⟨⟨true,1382941488470⟩,⟨true,1380192663108⟩⟩,
        ⟨⟨false,137394101035⟩,⟨false,137788010879⟩⟩,
        ⟨⟨true,14209275771⟩,⟨true,14156466260⟩⟩, ⟨⟨false,1494003134⟩,⟨false,1500858138⟩⟩,
        ⟨⟨true,161223795⟩,⟨true,160349922⟩⟩, ⟨⟨false,17433093⟩,⟨false,17543522⟩⟩,
        ⟨⟨true,1928657⟩,⟨true,1914476⟩⟩, ⟨⟨false,211841⟩,⟨false,214005⟩⟩,
        ⟨⟨true,24105⟩,⟨true,23417⟩⟩, ⟨⟨false,2457⟩,⟨false,2974⟩⟩, ⟨⟨true,579⟩,⟨true,82⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15106661874256⟩,⟨false,15121571320987⟩⟩, [
        ⟨⟨false,15038013890326⟩,⟨false,15052954228393⟩⟩,
        ⟨⟨true,1374573318852⟩,⟨true,1371825021180⟩⟩,
        ⟨⟨false,136695738392⟩,⟨false,137088804330⟩⟩,
        ⟨⟨true,14127252188⟩,⟨true,14074614939⟩⟩, ⟨⟨false,1485366652⟩,⟨false,1492194668⟩⟩,
        ⟨⟨true,160261480⟩,⟨true,159391414⟩⟩, ⟨⟨false,17327310⟩,⟨false,17437269⟩⟩,
        ⟨⟨true,1916802⟩,⟨true,1902645⟩⟩, ⟨⟨false,210499⟩,⟨false,212706⟩⟩,
        ⟨⟨true,23968⟩,⟨true,23233⟩⟩, ⟨⟨false,2425⟩,⟨false,2989⟩⟩, ⟨⟨true,593⟩,⟨true,48⟩⟩], [
        ⟨⟨false,15106661874256⟩,⟨false,15121571320987⟩⟩,
        ⟨⟨true,1381645522327⟩,⟨true,1378893766216⟩⟩,
        ⟨⟨false,137441785156⟩,⟨false,137835889422⟩⟩,
        ⟨⟨true,14207495694⟩,⟨true,14154675879⟩⟩, ⟨⟨false,1494070495⟩,⟨false,1500926045⟩⟩,
        ⟨⟨true,161221232⟩,⟨true,160347288⟩⟩, ⟨⟨false,17433169⟩,⟨false,17543648⟩⟩,
        ⟨⟨true,1928673⟩,⟨true,1914444⟩⟩, ⟨⟨false,211825⟩,⟨false,214037⟩⟩,
        ⟨⟨true,24121⟩,⟨true,23385⟩⟩, ⟨⟨false,2441⟩,⟨false,3006⟩⟩, ⟨⟨true,595⟩,⟨true,50⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15127093776354⟩,⟨false,15142016555892⟩⟩, [
        ⟨⟨false,15058418186563⟩,⟨false,15073371917479⟩⟩,
        ⟨⟨true,1373517590188⟩,⟨true,1370767267459⟩⟩,
        ⟨⟨false,136750760778⟩,⟨false,137144008747⟩⟩,
        ⟨⟨true,14124363462⟩,⟨true,14071712796⟩⟩, ⟨⟨false,1485519392⟩,⟨false,1492348353⟩⟩,
        ⟨⟨true,160253367⟩,⟨true,159383195⟩⟩, ⟨⟨false,17327722⟩,⟨false,17437733⟩⟩,
        ⟨⟨true,1916803⟩,⟨true,1902598⟩⟩, ⟨⟨false,210483⟩,⟨false,212738⟩⟩,
        ⟨⟨true,23984⟩,⟨true,23201⟩⟩, ⟨⟨false,2409⟩,⟨false,3021⟩⟩, ⟨⟨true,609⟩,⟨true,16⟩⟩], [
        ⟨⟨false,15127093776354⟩,⟨false,15142016555892⟩⟩,
        ⟨⟨true,1380588344381⟩,⟨true,1377834564308⟩⟩,
        ⟨⟨false,137496884185⟩,⟨false,137891170518⟩⟩,
        ⟨⟨true,14204602886⟩,⟨true,14151769647⟩⟩, ⟨⟨false,1494223452⟩,⟨false,1501079952⟩⟩,
        ⟨⟨true,161213109⟩,⟨true,160339057⟩⟩, ⟨⟨false,17433582⟩,⟨false,17544113⟩⟩,
        ⟨⟨true,1928674⟩,⟨true,1914397⟩⟩, ⟨⟨false,211809⟩,⟨false,214069⟩⟩,
        ⟨⟨true,24137⟩,⟨true,23353⟩⟩, ⟨⟨false,2425⟩,⟨false,3038⟩⟩, ⟨⟨true,611⟩,⟨true,18⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15138666721746⟩,⟨false,15153599053754⟩⟩, [
        ⟨⟨false,15069964775652⟩,⟨false,15084928098140⟩⟩,
        ⟨⟨true,1372740431532⟩,⟨true,1369988676752⟩⟩,
        ⟨⟨false,136803295765⟩,⟨false,137196698820⟩⟩,
        ⟨⟨true,14120796563⟩,⟨true,14068131389⟩⟩, ⟨⟨false,1485762617⟩,⟨false,1492592860⟩⟩,
        ⟨⟨true,160236727⟩,⟨true,159366408⟩⟩, ⟨⟨false,17328843⟩,⟨false,17438912⟩⟩,
        ⟨⟨true,1916748⟩,⟨true,1902493⟩⟩, ⟨⟨false,210467⟩,⟨false,212770⟩⟩,
        ⟨⟨true,24000⟩,⟨true,23169⟩⟩, ⟨⟨false,2393⟩,⟨false,3053⟩⟩, ⟨⟨true,625⟩,⟨false,16⟩⟩], [
        ⟨⟨false,15138666721746⟩,⟨false,15153599053754⟩⟩,
        ⟨⟨true,1379809396201⟩,⟨true,1377054184800⟩⟩,
        ⟨⟨false,137549541204⟩,⟨false,137943982715⟩⟩,
        ⟨⟨true,14201027631⟩,⟨true,14148179868⟩⟩, ⟨⟨false,1494467252⟩,⟨false,1501325034⟩⟩,
        ⟨⟨true,161196432⟩,⟨true,160322230⟩⟩, ⟨⟨false,17434705⟩,⟨false,17545296⟩⟩,
        ⟨⟨true,1928619⟩,⟨true,1914292⟩⟩, ⟨⟨false,211793⟩,⟨false,214101⟩⟩,
        ⟨⟨true,24153⟩,⟨true,23321⟩⟩, ⟨⟨false,2409⟩,⟨false,3070⟩⟩, ⟨⟨true,627⟩,⟨false,14⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15145162062842⟩,⟨false,15160100909323⟩⟩, [
        ⟨⟨false,15076437699771⟩,⟨false,15091407558575⟩⟩,
        ⟨⟨true,1372203477223⟩,⟨true,1369450714551⟩⟩,
        ⟨⟨false,136847967349⟩,⟨false,137241495040⟩⟩,
        ⟨⟨true,14117069356⟩,⟨true,14064390177⟩⟩, ⟨⟨false,1486074500⟩,⟨false,1492906235⟩⟩,
        ⟨⟨true,160210575⟩,⟨true,159340062⟩⟩, ⟨⟨false,17331022⟩,⟨false,17441154⟩⟩,
        ⟨⟨true,1916587⟩,⟨true,1902283⟩⟩, ⟨⟨false,210458⟩,⟨false,212809⟩⟩,
        ⟨⟨true,24016⟩,⟨true,23137⟩⟩, ⟨⟨false,2377⟩,⟨false,3085⟩⟩, ⟨⟨true,641⟩,⟨false,48⟩⟩], [
        ⟨⟨false,15145162062842⟩,⟨false,15160100909323⟩⟩,
        ⟨⟨true,1379270571443⟩,⟨true,1376514352276⟩⟩,
        ⟨⟨false,137594369306⟩,⟨false,137988935599⟩⟩,
        ⟨⟨true,14197287287⟩,⟨true,14144425491⟩⟩, ⟨⟨false,1494780241⟩,⟨false,1501639518⟩⟩,
        ⟨⟨true,161170184⟩,⟨true,160295791⟩⟩, ⟨⟨false,17436892⟩,⟨false,17547545⟩⟩,
        ⟨⟨true,1928457⟩,⟨true,1914081⟩⟩, ⟨⟨false,211784⟩,⟨false,214141⟩⟩,
        ⟨⟨true,24169⟩,⟨true,23289⟩⟩, ⟨⟨false,2393⟩,⟨false,3102⟩⟩, ⟨⟨true,643⟩,⟨false,46⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15148774355873⟩,⟨false,15163717483450⟩⟩, [
        ⟨⟨false,15080032381024⟩,⟨false,15095006530926⟩⟩,
        ⟨⟨true,1371848744386⟩,⟨true,1369095284832⟩⟩,
        ⟨⟨false,136883046031⟩,⟨false,137276670280⟩⟩,
        ⟨⟨true,14113593370⟩,⟨true,14060901649⟩⟩, ⟨⟨false,1486419649⟩,⟨false,1493252948⟩⟩,
        ⟨⟨true,160176250⟩,⟨true,159305513⟩⟩, ⟨⟨false,17334422⟩,⟨false,17444623⟩⟩,
        ⟨⟨true,1916269⟩,⟨true,1901914⟩⟩, ⟨⟨false,210467⟩,⟨false,212867⟩⟩,
        ⟨⟨true,24032⟩,⟨true,23105⟩⟩, ⟨⟨false,2361⟩,⟨false,3117⟩⟩, ⟨⟨true,657⟩,⟨false,80⟩⟩], [
        ⟨⟨false,15148774355873⟩,⟨false,15163717483450⟩⟩,
        ⟨⟨true,1378914093373⟩,⟨true,1376157176916⟩⟩,
        ⟨⟨false,137629621295⟩,⟨false,138024284322⟩⟩,
        ⟨⟨true,14193794056⟩,⟨true,14140919684⟩⟩, ⟨⟨false,1495127110⟩,⟨false,1501987956⟩⟩,
        ⟨⟨true,161135689⟩,⟨true,160261070⟩⟩, ⟨⟨false,17440310⟩,⟨false,17551032⟩⟩,
        ⟨⟨true,1928136⟩,⟨true,1913711⟩⟩, ⟨⟨false,211793⟩,⟨false,214199⟩⟩,
        ⟨⟨true,24185⟩,⟨true,23257⟩⟩, ⟨⟨false,2377⟩,⟨false,3134⟩⟩, ⟨⟨true,659⟩,⟨false,78⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15150764969324⟩,⟨false,15165710828061⟩⟩, [
        ⟨⟨false,15082009950269⟩,⟨false,15096986834181⟩⟩,
        ⟨⟨true,1371622328749⟩,⟨true,1368868397298⟩⟩,
        ⟨⟨false,136909009154⟩,⟨false,137302706084⟩⟩,
        ⟨⟨true,14110611560⟩,⟨true,14057909238⟩⟩, ⟨⟨false,1486762623⟩,⟨false,1493597439⟩⟩,
        ⟨⟨true,160136758⟩,⟨true,159265775⟩⟩, ⟨⟨false,17338956⟩,⟨false,17449233⟩⟩,
        ⟨⟨true,1915765⟩,⟨true,1901359⟩⟩, ⟨⟨false,210504⟩,⟨false,212953⟩⟩,
        ⟨⟨true,24048⟩,⟨true,23073⟩⟩, ⟨⟨false,2345⟩,⟨false,3149⟩⟩, ⟨⟨true,673⟩,⟨false,112⟩⟩], [
        ⟨⟨false,15150764969324⟩,⟨false,15165710828061⟩⟩,
        ⟨⟨true,1378686179604⟩,⟨true,1375928790484⟩⟩,
        ⟨⟨false,137655756755⟩,⟨false,138050492671⟩⟩,
        ⟨⟨true,14190792391⟩,⟨true,14137907379⟩⟩, ⟨⟨false,1495472376⟩,⟨false,1502334742⟩⟩,
        ⟨⟨true,161095929⟩,⟨true,160221066⟩⟩, ⟨⟨false,17444876⟩,⟨false,17555673⟩⟩,
        ⟨⟨true,1927628⟩,⟨true,1913153⟩⟩, ⟨⟨false,211831⟩,⟨false,214285⟩⟩,
        ⟨⟨true,24201⟩,⟨true,23225⟩⟩, ⟨⟨false,2361⟩,⟨false,3166⟩⟩, ⟨⟨true,675⟩,⟨false,110⟩⟩,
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
        (hz : (⟨⟨true,1040609219145⟩,⟨true,1030792151040⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1040609219145⟩,⟨true,1030792151040⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z3B0
