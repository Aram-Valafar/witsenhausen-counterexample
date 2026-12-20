import Discharge.CalEarly.P3Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z4B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z4D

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

private def midA : Iv := ⟨⟨false,22350943803974⟩,⟨false,22352983983105⟩⟩
private def halfA : Iv := ⟨⟨false,4004767231902⟩,⟨false,4004830717668⟩⟩
private def midB : Iv := ⟨⟨false,30563883132145⟩,⟨false,30564934964595⟩⟩
private def halfB : Iv := ⟨⟨false,4207120263821⟩,⟨false,4208172096271⟩⟩
private def midDiff : Iv := ⟨⟨true,8212939328175⟩,⟨true,8211950981488⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132102494992⟩,⟨true,4132050323984⟩⟩,
    ⟨⟨false,131897811994⟩,⟨false,131898744227⟩⟩, ⟨⟨false,1164871152⟩,⟨false,1164962128⟩⟩,
    ⟨⟨true,13632542⟩,⟨true,13632403⟩⟩, ⟨⟨true,1033698⟩,⟨true,1033605⟩⟩,
    ⟨⟨false,11012⟩,⟨false,11017⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132046277486⟩,⟨false,4132106577587⟩⟩,
    ⟨⟨false,133979673731⟩,⟨false,134015718202⟩⟩, ⟨⟨false,1496154860⟩,⟨false,1496830592⟩⟩,
    ⟨⟨true,13197341⟩,⟨true,13184229⟩⟩, ⟨⟨true,1384030⟩,⟨true,1382716⟩⟩,
    ⟨⟨false,6574⟩,⟨false,6601⟩⟩, ⟨⟨false,2198⟩,⟨false,2206⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1754777174479⟩,⟨false,1755351099470⟩⟩, [
        ⟨⟨false,1743786808991⟩,⟨false,1744365904536⟩⟩,
        ⟨⟨true,195406202125⟩,⟨true,195251918779⟩⟩,
        ⟨⟨false,21892475750⟩,⟨false,21920026731⟩⟩, ⟨⟨true,2462299785⟩,⟨true,2458030004⟩⟩,
        ⟨⟨false,276354396⟩,⟨false,276969605⟩⟩, ⟨⟨true,31196664⟩,⟨true,31111835⟩⟩,
        ⟨⟨false,3507159⟩,⟨false,3518543⟩⟩, ⟨⟨true,397374⟩,⟨true,395854⟩⟩,
        ⟨⟨false,44724⟩,⟨false,44948⟩⟩, ⟨⟨true,5110⟩,⟨true,5040⟩⟩,
        ⟨⟨false,547⟩,⟨false,603⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1754777174479⟩,⟨false,1755351099470⟩⟩,
        ⟨⟨true,196640191968⟩,⟨true,196485898156⟩⟩,
        ⟨⟨false,22031212208⟩,⟨false,22058832217⟩⟩, ⟨⟨true,2477934365⟩,⟨true,2473649016⟩⟩,
        ⟨⟨false,278115111⟩,⟨false,278732973⟩⟩, ⟨⟨true,31395810⟩,⟨true,31310576⟩⟩,
        ⟨⟨false,3529629⟩,⟨false,3541063⟩⟩, ⟨⟨true,399925⟩,⟨true,398394⟩⟩,
        ⟨⟨false,45013⟩,⟨false,45238⟩⟩, ⟨⟨true,5142⟩,⟨true,5071⟩⟩,
        ⟨⟨false,553⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3039304876258⟩,⟨false,3040250186537⟩⟩, [
        ⟨⟨false,3022211301293⟩,⟨false,3023165570055⟩⟩,
        ⟨⟨true,320102529481⟩,⟨true,319846170535⟩⟩,
        ⟨⟨false,34057611915⟩,⟨false,34101688186⟩⟩, ⟨⟨true,3654510268⟩,⟨true,3647966445⟩⟩,
        ⟨⟨false,392957072⟩,⟨false,393861168⟩⟩, ⟨⟨true,42677840⟩,⟨true,42557985⟩⟩,
        ⟨⟨false,4632694⟩,⟨false,4648221⟩⟩, ⟨⟨true,508734⟩,⟨true,506705⟩⟩,
        ⟨⟨false,55642⟩,⟨false,55959⟩⟩, ⟨⟨true,6223⟩,⟨true,6097⟩⟩,
        ⟨⟨false,629⟩,⟨false,734⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3039304876258⟩,⟨false,3040250186537⟩⟩,
        ⟨⟨true,321933471056⟩,⟨true,321677141742⟩⟩,
        ⟨⟨false,34254848466⟩,⟨false,34299022985⟩⟩, ⟨⟨true,3675893686⟩,⟨true,3669328093⟩⟩,
        ⟨⟨false,395282490⟩,⟨false,396190182⟩⟩, ⟨⟨true,42932738⟩,⟨true,42812353⟩⟩,
        ⟨⟨false,4660653⟩,⟨false,4676245⟩⟩, ⟨⟨true,511827⟩,⟨true,509790⟩⟩,
        ⟨⟨false,55984⟩,⟨false,56306⟩⟩, ⟨⟨true,6258⟩,⟨true,6135⟩⟩,
        ⟨⟨false,635⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3971842587229⟩,⟨false,3973022175627⟩⟩, [
        ⟨⟨false,3951539788428⟩,⟨false,3952730934998⟩⟩,
        ⟨⟨true,397191731228⟩,⟨true,396868146226⟩⟩,
        ⟨⟨false,40457473660⟩,⟨false,40511206592⟩⟩, ⟨⟨true,4188779997⟩,⟨true,4181082874⟩⟩,
        ⟨⟨false,437476643⟩,⟨false,438507031⟩⟩, ⟨⟨true,46417808⟩,⟨true,46284776⟩⟩,
        ⟨⟨false,4945397⟩,⟨false,4962283⟩⟩, ⟨⟨true,535183⟩,⟨true,532990⟩⟩,
        ⟨⟨false,57837⟩,⟨false,58213⟩⟩, ⟨⟨true,6434⟩,⟨true,6259⟩⟩,
        ⟨⟨false,620⟩,⟨false,774⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3971842587229⟩,⟨false,3973022175627⟩⟩,
        ⟨⟨true,399289965889⟩,⟨true,398966451621⟩⟩,
        ⟨⟨false,40677034965⟩,⟨false,40730877758⟩⟩, ⟨⟨true,4212034536⟩,⟨true,4204313378⟩⟩,
        ⟨⟨false,439958877⟩,⟨false,440993167⟩⟩, ⟨⟨true,46685933⟩,⟨true,46552334⟩⟩,
        ⟨⟨false,4974470⟩,⟨false,4991422⟩⟩, ⟨⟨true,538370⟩,⟨true,536169⟩⟩,
        ⟨⟨false,58187⟩,⟨false,58568⟩⟩, ⟨⟨true,6470⟩,⟨true,6297⟩⟩,
        ⟨⟨false,626⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4643257158439⟩,⟨false,4644580011502⟩⟩, [
        ⟨⟨false,4621385168692⟩,⟨false,4622721249865⟩⟩,
        ⟨⟨true,442939630704⟩,⟨true,442571843830⟩⟩,
        ⟨⟨false,43587735342⟩,⟨false,43646927128⟩⟩, ⟨⟨true,4404522831⟩,⟨true,4396277612⟩⟩,
        ⟨⟨false,452324601⟩,⟨false,453405154⟩⟩, ⟨⟨true,47450298⟩,⟨true,47312878⟩⟩,
        ⟨⟨false,5016816⟩,⟨false,5034098⟩⟩, ⟨⟨true,540214⟩,⟨true,537950⟩⟩,
        ⟨⟨false,58160⟩,⟨false,58588⟩⟩, ⟨⟨true,6483⟩,⟨true,6259⟩⟩,
        ⟨⟨false,604⟩,⟨false,806⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4643257158439⟩,⟨false,4644580011502⟩⟩,
        ⟨⟨true,445145714729⟩,⟨true,444778026297⟩⟩,
        ⟨⟨false,43814739977⟩,⟨false,43874045905⟩⟩, ⟨⟨true,4428293514⟩,⟨true,4420023521⟩⟩,
        ⟨⟨false,454842649⟩,⟨false,455927184⟩⟩, ⟨⟨true,47720928⟩,⟨true,47582933⟩⟩,
        ⟨⟨false,5046064⟩,⟨false,5063415⟩⟩, ⟨⟨true,543412⟩,⟨true,541140⟩⟩,
        ⟨⟨false,58510⟩,⟨false,58943⟩⟩, ⟨⟨true,6519⟩,⟨true,6297⟩⟩,
        ⟨⟨false,610⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5122677603238⟩,⟨false,5124084630501⟩⟩, [
        ⟨⟨false,5100114138448⟩,⟨false,5101535384469⟩⟩,
        ⟨⟨true,468586814336⟩,⟨true,468189941561⟩⟩,
        ⟨⟨false,44967203123⟩,⟨false,45029337067⟩⟩, ⟨⟨true,4479491999⟩,⟨true,4471009811⟩⟩,
        ⟨⟨false,456396926⟩,⟨false,457494812⟩⟩, ⟨⟨true,47674671⟩,⟨true,47536023⟩⟩,
        ⟨⟨false,5029090⟩,⟨false,5046488⟩⟩, ⟨⟨true,540924⟩,⟨true,538607⟩⟩,
        ⟨⟨false,58174⟩,⟨false,58650⟩⟩, ⟨⟨true,6515⟩,⟨true,6243⟩⟩,
        ⟨⟨false,588⟩,⟨false,838⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5122677603238⟩,⟨false,5124084630501⟩⟩,
        ⟨⟨true,470830344463⟩,⟨true,470433584508⟩⟩,
        ⟨⟨false,45196249077⟩,⟨false,45258498597⟩⟩, ⟨⟨true,4503374747⟩,⟨true,4494867585⟩⟩,
        ⟨⟨false,458921137⟩,⟨false,460023022⟩⟩, ⟨⟨true,47945644⟩,⟨true,47806418⟩⟩,
        ⟨⟨false,5058360⟩,⟨false,5075826⟩⟩, ⟨⟨true,544123⟩,⟨true,541800⟩⟩,
        ⟨⟨false,58524⟩,⟨false,59005⟩⟩, ⟨⟨true,6551⟩,⟨true,6281⟩⟩,
        ⟨⟨false,594⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5462180721582⟩,⟨false,5463634538815⟩⟩, [
        ⟨⟨false,5439359061017⟩,⟨false,5440827622884⟩⟩,
        ⟨⟨true,481744012224⟩,⟨true,481327922841⟩⟩,
        ⟨⟨false,45482128968⟩,⟨false,45545732433⟩⟩, ⟨⟨true,4499993149⟩,⟨true,4491422892⟩⟩,
        ⟨⟨false,457214850⟩,⟨false,458317547⟩⟩, ⟨⟨true,47708034⟩,⟨true,47569109⟩⟩,
        ⟨⟨false,5030421⟩,⟨false,5047873⟩⟩, ⟨⟨true,541003⟩,⟨true,538638⟩⟩,
        ⟨⟨false,58158⟩,⟨false,58682⟩⟩, ⟨⟨true,6547⟩,⟨true,6227⟩⟩,
        ⟨⟨false,572⟩,⟨false,870⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5462180721582⟩,⟨false,5463634538815⟩⟩,
        ⟨⟨true,483997772268⟩,⟨true,483581801266⟩⟩,
        ⟨⟨false,45711585049⟩,⟨false,45775304499⟩⟩, ⟨⟨true,4523892537⟩,⟨true,4515297266⟩⟩,
        ⟨⟨false,459739737⟩,⟨false,460846435⟩⟩, ⟨⟨true,47979035⟩,⟨true,47839533⟩⟩,
        ⟨⟨false,5059691⟩,⟨false,5077214⟩⟩, ⟨⟨true,544202⟩,⟨true,541831⟩⟩,
        ⟨⟨false,58508⟩,⟨false,59037⟩⟩, ⟨⟨true,6583⟩,⟨true,6265⟩⟩,
        ⟨⟨false,578⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5700617042936⟩,⟨false,5702094729957⟩⟩, [
        ⟨⟨false,5677724996008⟩,⟨false,5679217656478⟩⟩,
        ⟨⟨true,487447511887⟩,⟨true,487018631761⟩⟩,
        ⟨⟨false,45622332852⟩,⟨false,45686570085⟩⟩, ⟨⟨true,4503570018⟩,⟨true,4494975157⟩⟩,
        ⟨⟨false,457307042⟩,⟨false,458410642⟩⟩, ⟨⟨true,47710527⟩,⟨true,47571530⟩⟩,
        ⟨⟨false,5030463⟩,⟨false,5047964⟩⟩, ⟨⟨true,541035⟩,⟨true,538622⟩⟩,
        ⟨⟨false,58142⟩,⟨false,58714⟩⟩, ⟨⟨true,6579⟩,⟨true,6211⟩⟩,
        ⟨⟨false,556⟩,⟨false,902⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5700617042936⟩,⟨false,5702094729957⟩⟩,
        ⟨⟨true,489703053890⟩,⟨true,489274293396⟩⟩,
        ⟨⟨false,45851835212⟩,⟨false,45916188530⟩⟩, ⟨⟨true,4527470638⟩,⟨true,4518850761⟩⟩,
        ⟨⟨false,459831962⟩,⟨false,460939564⟩⟩, ⟨⟨true,47981530⟩,⟨true,47841956⟩⟩,
        ⟨⟨false,5059733⟩,⟨false,5077305⟩⟩, ⟨⟨true,544234⟩,⟨true,541815⟩⟩,
        ⟨⟨false,58492⟩,⟨false,59069⟩⟩, ⟨⟨true,6615⟩,⟨true,6249⟩⟩,
        ⟨⟨false,562⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5866691363877⟩,⟨false,5868179421740⟩⟩, [
        ⟨⟨false,5843791062233⟩,⟨false,5845294147278⟩⟩,
        ⟨⟨true,488942963012⟩,⟨true,488505479550⟩⟩,
        ⟨⟨false,45638698437⟩,⟨false,45703114646⟩⟩, ⟨⟨true,4503772773⟩,⟨true,4495174624⟩⟩,
        ⟨⟨false,457309601⟩,⟨false,458413294⟩⟩, ⟨⟨true,47710590⟩,⟨true,47571543⟩⟩,
        ⟨⟨false,5030447⟩,⟨false,5047996⟩⟩, ⟨⟨true,541067⟩,⟨true,538606⟩⟩,
        ⟨⟨false,58126⟩,⟨false,58746⟩⟩, ⟨⟨true,6611⟩,⟨true,6195⟩⟩,
        ⟨⟨false,540⟩,⟨false,934⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5866691363877⟩,⟨false,5868179421740⟩⟩,
        ⟨⟨true,491198605583⟩,⟨true,490761241735⟩⟩,
        ⟨⟨false,45868202098⟩,⟨false,45932734396⟩⟩, ⟨⟨true,4527673411⟩,⟨true,4519050245⟩⟩,
        ⟨⟨false,459834521⟩,⟨false,460942218⟩⟩, ⟨⟨true,47981593⟩,⟨true,47841969⟩⟩,
        ⟨⟨false,5059717⟩,⟨false,5077337⟩⟩, ⟨⟨true,544266⟩,⟨true,541799⟩⟩,
        ⟨⟨false,58476⟩,⟨false,59101⟩⟩, ⟨⟨true,6647⟩,⟨true,6233⟩⟩,
        ⟨⟨false,546⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5981407865925⟩,⟨false,5982903045472⟩⟩, [
        ⟨⟨false,5958504411809⟩,⟨false,5960014646138⟩⟩,
        ⟨⟨true,488256660984⟩,⟨true,487813304360⟩⟩,
        ⟨⟨false,45644935842⟩,⟨false,45709431622⟩⟩, ⟨⟨true,4503708782⟩,⟨true,4495109419⟩⟩,
        ⟨⟨false,457310288⟩,⟨false,458414039⟩⟩, ⟨⟨true,47710603⟩,⟨true,47571508⟩⟩,
        ⟨⟨false,5030431⟩,⟨false,5048028⟩⟩, ⟨⟨true,541084⟩,⟨true,538575⟩⟩,
        ⟨⟨false,58110⟩,⟨false,58778⟩⟩, ⟨⟨true,6628⟩,⟨true,6164⟩⟩,
        ⟨⟨false,524⟩,⟨false,966⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5981407865925⟩,⟨false,5982903045472⟩⟩,
        ⟨⟨true,490512271116⟩,⟨true,490069034384⟩⟩,
        ⟨⟨false,45874439856⟩,⟨false,45939051733⟩⟩, ⟨⟨true,4527609416⟩,⟨true,4518985036⟩⟩,
        ⟨⟨false,459835208⟩,⟨false,460942963⟩⟩, ⟨⟨true,47981606⟩,⟨true,47841934⟩⟩,
        ⟨⟨false,5059701⟩,⟨false,5077369⟩⟩, ⟨⟨true,544283⟩,⟨true,541768⟩⟩,
        ⟨⟨false,58460⟩,⟨false,59133⟩⟩, ⟨⟨true,6664⟩,⟨true,6202⟩⟩,
        ⟨⟨false,530⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6059993208237⟩,⟨false,6061496564746⟩⟩, [
        ⟨⟨false,6037071548709⟩,⟨false,6038590037722⟩⟩,
        ⟨⟨true,486603878717⟩,⟨true,486156447188⟩⟩,
        ⟨⟨false,45681182721⟩,⟨false,45745841201⟩⟩, ⟨⟨true,4502883498⟩,⟨true,4494278436⟩⟩,
        ⟨⟨false,457329693⟩,⟨false,458433653⟩⟩, ⟨⟨true,47710158⟩,⟨true,47571009⟩⟩,
        ⟨⟨false,5030421⟩,⟨false,5048066⟩⟩, ⟨⟨true,541100⟩,⟨true,538543⟩⟩,
        ⟨⟨false,58094⟩,⟨false,58810⟩⟩, ⟨⟨true,6644⟩,⟨true,6132⟩⟩,
        ⟨⟨false,508⟩,⟨false,998⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6059993208237⟩,⟨false,6061496564746⟩⟩,
        ⟨⟨true,488859074207⟩,⟨true,488411763606⟩⟩,
        ⟨⟨false,45910696491⟩,⟨false,45975471068⟩⟩, ⟨⟨true,4526783897⟩,⟨true,4518153814⟩⟩,
        ⟨⟨false,459854620⟩,⟨false,460962582⟩⟩, ⟨⟨true,47981160⟩,⟨true,47841435⟩⟩,
        ⟨⟨false,5059691⟩,⟨false,5077407⟩⟩, ⟨⟨true,544299⟩,⟨true,541736⟩⟩,
        ⟨⟨false,58444⟩,⟨false,59165⟩⟩, ⟨⟨true,6680⟩,⟨true,6170⟩⟩,
        ⟨⟨false,514⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6113383042214⟩,⟨false,6114894211469⟩⟩, [
        ⟨⟨false,6090425896815⟩,⟨false,6091952289308⟩⟩,
        ⟨⟨true,484674805063⟩,⟨true,484224508400⟩⟩,
        ⟨⟨false,45751940865⟩,⟨false,45816795329⟩⟩, ⟨⟨true,4500251558⟩,⟨true,4491635795⟩⟩,
        ⟨⟨false,457428883⟩,⟨false,458533434⟩⟩, ⟨⟨true,47706393⟩,⟨true,47567172⟩⟩,
        ⟨⟨false,5030542⟩,⟨false,5048237⟩⟩, ⟨⟨true,541116⟩,⟨true,538511⟩⟩,
        ⟨⟨false,58078⟩,⟨false,58842⟩⟩, ⟨⟨true,6660⟩,⟨true,6100⟩⟩,
        ⟨⟨false,492⟩,⟨false,1030⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6113383042214⟩,⟨false,6114894211469⟩⟩,
        ⟨⟨true,486928680601⟩,⟨true,486478506537⟩⟩,
        ⟨⟨false,45981504399⟩,⟨false,46046474950⟩⟩, ⟨⟨true,4524150060⟩,⟨true,4515509269⟩⟩,
        ⟨⟨false,459953883⟩,⟨false,461062436⟩⟩, ⟨⟨true,47977394⟩,⟨true,47837596⟩⟩,
        ⟨⟨false,5059813⟩,⟨false,5077578⟩⟩, ⟨⟨true,544315⟩,⟨true,541704⟩⟩,
        ⟨⟨false,58428⟩,⟨false,59197⟩⟩, ⟨⟨true,6696⟩,⟨true,6138⟩⟩,
        ⟨⟨false,498⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6149356067124⟩,⟨false,6150874032645⟩⟩, [
        ⟨⟨false,6126351110453⟩,⟨false,6127884383288⟩⟩,
        ⟨⟨true,482830402228⟩,⟨true,482378067871⟩⟩,
        ⟨⟨false,45847316349⟩,⟨false,45912366227⟩⟩, ⟨⟨true,4495284138⟩,⟨true,4486653784⟩⟩,
        ⟨⟨false,457689398⟩,⟨false,458794991⟩⟩, ⟨⟨true,47692658⟩,⟨true,47553325⟩⟩,
        ⟨⟨false,5031250⟩,⟨false,5048995⟩⟩, ⟨⟨true,541101⟩,⟨true,538448⟩⟩,
        ⟨⟨false,58062⟩,⟨false,58874⟩⟩, ⟨⟨true,6676⟩,⟨true,6068⟩⟩,
        ⟨⟨false,476⟩,⟨false,1062⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6149356067124⟩,⟨false,6150874032645⟩⟩,
        ⟨⟨true,485081787719⟩,⟨true,484629577891⟩⟩,
        ⟨⟨false,46077010490⟩,⟨false,46142176463⟩⟩, ⟨⟨true,4519175744⟩,⟨true,4510520354⟩⟩,
        ⟨⟨false,460214766⟩,⟨false,461324361⟩⟩, ⟨⟨true,47963640⟩,⟨true,47823730⟩⟩,
        ⟨⟨false,5060521⟩,⟨false,5078338⟩⟩, ⟨⟨true,544300⟩,⟨true,541641⟩⟩,
        ⟨⟨false,58412⟩,⟨false,59229⟩⟩, ⟨⟨true,6712⟩,⟨true,6106⟩⟩,
        ⟨⟨false,482⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6173393977550⟩,⟨false,6174917515806⟩⟩, [
        ⟨⟨false,6150335479033⟩,⟨false,6151874393597⟩⟩,
        ⟨⟨true,481233321603⟩,⟨true,480779525543⟩⟩,
        ⟨⟨false,45954121184⟩,⟨false,46019348314⟩⟩, ⟨⟨true,4488110575⟩,⟨true,4479463212⟩⟩,
        ⟨⟨false,458173264⟩,⟨false,459280371⟩⟩, ⟨⟨true,47659904⟩,⟨true,47520398⟩⟩,
        ⟨⟨false,5033455⟩,⟨false,5051259⟩⟩, ⟨⟨true,540973⟩,⟨true,538271⟩⟩,
        ⟨⟨false,58048⟩,⟨false,58908⟩⟩, ⟨⟨true,6692⟩,⟨true,6036⟩⟩,
        ⟨⟨false,460⟩,⟨false,1094⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6173393977550⟩,⟨false,6174917515806⟩⟩,
        ⟨⟨true,483481111040⟩,⟨true,483027441338⟩⟩,
        ⟨⟨false,46184057892⟩,⟨false,46249401161⟩⟩, ⟨⟨true,4511985747⟩,⟨true,4503313336⟩⟩,
        ⟨⟨false,460699748⟩,⟨false,461810862⟩⟩, ⟨⟨true,47930809⟩,⟨true,47790730⟩⟩,
        ⟨⟨false,5062731⟩,⟨false,5080608⟩⟩, ⟨⟨true,544172⟩,⟨true,541463⟩⟩,
        ⟨⟨false,58398⟩,⟨false,59263⟩⟩, ⟨⟨true,6728⟩,⟨true,6074⟩⟩,
        ⟨⟨false,466⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6189324052969⟩,⟨false,6190851972733⟩⟩, [
        ⟨⟨false,6166212000741⟩,⟨false,6167755348856⟩⟩,
        ⟨⟨true,479933036964⟩,⟨true,479478177960⟩⟩,
        ⟨⟨false,46060918372⟩,⟨false,46126297667⟩⟩, ⟨⟨true,4479313535⟩,⟨true,4470648418⟩⟩,
        ⟨⟨false,458899968⟩,⟨false,460008981⟩⟩, ⟨⟨true,47599724⟩,⟨true,47459981⟩⟩,
        ⟨⟨false,5038433⟩,⟨false,5056303⟩⟩, ⟨⟨true,540580⟩,⟨true,537830⟩⟩,
        ⟨⟨false,58059⟩,⟨false,58968⟩⟩, ⟨⟨true,6708⟩,⟨true,6004⟩⟩,
        ⟨⟨false,444⟩,⟨false,1126⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6189324052969⟩,⟨false,6190851972733⟩⟩,
        ⟨⟨true,482176415056⟩,⟨true,481721684095⟩⟩,
        ⟨⟨false,46291219495⟩,⟨false,46356715011⟩⟩, ⟨⟨true,4503158516⟩,⟨true,4494468328⟩⟩,
        ⟨⟨false,461428962⟩,⟨false,462541984⟩⟩, ⟨⟨true,47870420⟩,⟨true,47730104⟩⟩,
        ⟨⟨false,5067725⟩,⟨false,5085672⟩⟩, ⟨⟨true,543779⟩,⟨true,541020⟩⟩,
        ⟨⟨false,58409⟩,⟨false,59323⟩⟩, ⟨⟨true,6744⟩,⟨true,6042⟩⟩,
        ⟨⟨false,450⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6199793899501⟩,⟨false,6201325154672⟩⟩, [
        ⟨⟨false,6176632279656⟩,⟨false,6178178999809⟩⟩,
        ⟨⟨true,478919422865⟩,⟨true,478463776583⟩⟩,
        ⟨⟨false,46159717242⟩,⟨false,46225222484⟩⟩, ⟨⟨true,4469663577⟩,⟨true,4460981253⟩⟩,
        ⟨⟨false,459844449⟩,⟨false,460955626⟩⟩, ⟨⟨true,47507117⟩,⟨true,47367071⟩⟩,
        ⟨⟨false,5047514⟩,⟨false,5065460⟩⟩, ⟨⟨true,539709⟩,⟨true,536907⟩⟩,
        ⟨⟨false,58124⟩,⟨false,59081⟩⟩, ⟨⟨true,6724⟩,⟨true,5972⟩⟩,
        ⟨⟨false,428⟩,⟨false,1158⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6199793899501⟩,⟨false,6201325154672⟩⟩,
        ⟨⟨true,481157959448⟩,⟨true,480702442438⟩⟩,
        ⟨⟨false,46390492218⟩,⟨false,46456113822⟩⟩, ⟨⟨true,4493462085⟩,⟨true,4484754652⟩⟩,
        ⟨⟨false,462378012⟩,⟨false,463493204⟩⟩, ⟨⟨true,47777363⟩,⟨true,47636743⟩⟩,
        ⟨⟨false,5076849⟩,⟨false,5094874⟩⟩, ⟨⟨true,542903⟩,⟨true,540093⟩⟩,
        ⟨⟨false,58474⟩,⟨false,59436⟩⟩, ⟨⟨true,6760⟩,⟨true,6010⟩⟩,
        ⟨⟨false,434⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6206618294612⟩,⟨false,6208152023014⟩⟩, [
        ⟨⟨false,6183413362083⟩,⟨false,6184962579571⟩⟩,
        ⟨⟨true,478155138792⟩,⟨true,477698911854⟩⟩,
        ⟨⟨false,46245990813⟩,⟨false,46311597501⟩⟩, ⟨⟨true,4459909914⟩,⟨true,4451211774⟩⟩,
        ⟨⟨false,460948845⟩,⟨false,462062333⟩⟩, ⟨⟨true,47381889⟩,⟨true,47241490⟩⟩,
        ⟨⟨false,5061715⟩,⟨false,5079751⟩⟩, ⟨⟨true,538115⟩,⟨true,535260⟩⟩,
        ⟨⟨false,58285⟩,⟨false,59291⟩⟩, ⟨⟨true,6727⟩,⟨true,5927⟩⟩,
        ⟨⟨false,412⟩,⟨false,1190⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6206618294612⟩,⟨false,6208152023014⟩⟩,
        ⟨⟨true,480388778533⟩,⟨true,479932681562⟩⟩,
        ⟨⟨false,46477320257⟩,⟨false,46543043490⟩⟩, ⟨⟨true,4483645542⟩,⟨true,4474922243⟩⟩,
        ⟨⟨false,463489554⟩,⟨false,464607062⟩⟩, ⟨⟨true,47651323⟩,⟨true,47510349⟩⟩,
        ⟨⟨false,5091144⟩,⟨false,5109257⟩⟩, ⟨⟨true,541300⟩,⟨true,538433⟩⟩,
        ⟨⟨false,58636⟩,⟨false,59646⟩⟩, ⟨⟨true,6763⟩,⟨true,5965⟩⟩,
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
    ⟨true, ⟨⟨false,5784099321912⟩,⟨false,5791092775077⟩⟩, [
        ⟨⟨false,5746694144392⟩,⟨false,5753695586625⟩⟩,
        ⟨⟨true,654991918833⟩,⟨true,653672701573⟩⟩,
        ⟨⟨false,74453621558⟩,⟨false,74664214182⟩⟩, ⟨⟨true,8522572888⟩,⟨true,8491582746⟩⟩,
        ⟨⟨false,969755136⟩,⟨false,974100909⟩⟩, ⟨⟨true,111482000⟩,⟨true,110891588⟩⟩,
        ⟨⟨false,12696662⟩,⟨false,12775129⟩⟩, ⟨⟨true,1465820⟩,⟨true,1455531⟩⟩,
        ⟨⟨false,167051⟩,⟨false,168415⟩⟩, ⟨⟨true,19388⟩,⟨true,19181⟩⟩,
        ⟨⟨false,2183⟩,⟨false,2258⟩⟩, ⟨⟨true,283⟩,⟨true,230⟩⟩], [
        ⟨⟨false,5784099321912⟩,⟨false,5791092775077⟩⟩,
        ⟨⟨true,659260672412⟩,⟨true,657938871096⟩⟩,
        ⟨⟨false,74940830377⟩,⟨false,75152122386⟩⟩, ⟨⟨true,8578412521⟩,⟨true,8547295593⟩⟩,
        ⟨⟨false,976134101⟩,⟨false,980499823⟩⟩, ⟨⟨true,112216211⟩,⟨true,111622879⟩⟩,
        ⟨⟨false,12780599⟩,⟨false,12859481⟩⟩, ⟨⟨true,1475526⟩,⟨true,1465178⟩⟩,
        ⟨⟨false,168163⟩,⟨false,169530⟩⟩, ⟨⟨true,19518⟩,⟨true,19308⟩⟩,
        ⟨⟨false,2195⟩,⟨false,2271⟩⟩, ⟨⟨true,285⟩,⟨true,231⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9408600169315⟩,⟨false,9419437724569⟩⟩, [
        ⟨⟨false,9353367253329⟩,⟨false,9364221359136⟩⟩,
        ⟨⟨true,1013231088840⟩,⟨true,1011217202803⟩⟩,
        ⟨⟨false,109961933290⟩,⟨false,110273057691⟩⟩,
        ⟨⟨true,12068381026⟩,⟨true,12024202292⟩⟩, ⟨⟨false,1321817409⟩,⟨false,1327800125⟩⟩,
        ⟨⟨true,146824905⟩,⟨true,146038342⟩⟩, ⟨⟨false,16211286⟩,⟨false,16312718⟩⟩,
        ⟨⟨true,1820511⟩,⟨true,1807553⟩⟩, ⟨⟨false,202352⟩,⟨false,204050⟩⟩,
        ⟨⟨true,22995⟩,⟨true,22707⟩⟩, ⟨⟨false,2517⟩,⟨false,2643⟩⟩, ⟨⟨true,347⟩,⟨true,239⟩⟩], [
        ⟨⟨false,9408600169315⟩,⟨false,9419437724569⟩⟩,
        ⟨⟨true,1019274232482⟩,⟨true,1017257016702⟩⟩,
        ⟨⟨false,110625905639⟩,⟨false,110937965342⟩⟩,
        ⟨⟨true,12141907230⟩,⟨true,12097561784⟩⟩, ⟨⟨false,1329961037⟩,⟨false,1335969355⟩⟩,
        ⟨⟨true,147736603⟩,⟨true,146946394⟩⟩, ⟨⟨false,16312953⟩,⟨false,16414898⟩⟩,
        ⟨⟨true,1832012⟩,⟨true,1818980⟩⟩, ⟨⟨false,203645⟩,⟨false,205346⟩⟩,
        ⟨⟨true,23144⟩,⟨true,22852⟩⟩, ⟨⟨false,2530⟩,⟨false,2658⟩⟩, ⟨⟨true,349⟩,⟨true,240⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11659149768390⟩,⟨false,11672040208682⟩⟩, [
        ⟨⟨false,11595874288821⟩,⟨false,11608787640256⟩⟩,
        ⟨⟨true,1202931714064⟩,⟨true,1200558790965⟩⟩,
        ⟨⟨false,125988510807⟩,⟨false,126345991860⟩⟩,
        ⟨⟨true,13433575195⟩,⟨true,13384083034⟩⟩, ⟨⟨false,1437483491⟩,⟨false,1444037723⟩⟩,
        ⟨⟨true,156745322⟩,⟨true,155899624⟩⟩, ⟨⟨false,17053942⟩,⟨false,17161363⟩⟩,
        ⟨⟨true,1893287⟩,⟨true,1879704⟩⟩, ⟨⟨false,208524⟩,⟨false,210327⟩⟩,
        ⟨⟨true,23556⟩,⟨true,23215⟩⟩, ⟨⟨false,2537⟩,⟨false,2715⟩⟩, ⟨⟨true,379⟩,⟨true,223⟩⟩], [
        ⟨⟨false,11659149768390⟩,⟨false,11672040208682⟩⟩,
        ⟨⟨true,1209657439391⟩,⟨true,1207281034156⟩⟩,
        ⟨⟨false,126710528333⟩,⟨false,127069017562⟩⟩,
        ⟨⟨true,13512061583⟩,⟨true,13462391295⟩⟩, ⟨⟨false,1446050009⟩,⟨false,1452631268⟩⟩,
        ⟨⟨true,157693397⟩,⟨true,156843898⟩⟩, ⟨⟨false,17158718⟩,⟨false,17266666⟩⟩,
        ⟨⟨true,1905055⟩,⟨true,1891401⟩⟩, ⟨⟨false,209841⟩,⟨false,211640⟩⟩,
        ⟨⟨true,23708⟩,⟨true,23362⟩⟩, ⟨⟨false,2550⟩,⟨false,2731⟩⟩, ⟨⟨true,381⟩,⟨true,224⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13043853586356⟩,⟨false,13057801705008⟩⟩, [
        ⟨⟨false,12977204441960⟩,⟨false,12991179447801⟩⟩,
        ⟨⟨true,1299316106917⟩,⟨true,1296760467774⟩⟩,
        ⟨⟨false,132713260908⟩,⟨false,133091291915⟩⟩,
        ⟨⟨true,13907358966⟩,⟨true,13855867071⟩⟩, ⟨⟨false,1470699179⟩,⟨false,1477434400⟩⟩,
        ⟨⟨true,159107583⟩,⟨true,158246165⟩⟩, ⟨⟨false,17220251⟩,⟨false,17329027⟩⟩,
        ⟨⟨true,1905241⟩,⟨true,1891516⟩⟩, ⟨⟨false,209345⟩,⟨false,211203⟩⟩,
        ⟨⟨true,23642⟩,⟨true,23250⟩⟩, ⟨⟨false,2521⟩,⟨false,2747⟩⟩, ⟨⟨true,411⟩,⟨true,207⟩⟩], [
        ⟨⟨false,13043853586356⟩,⟨false,13057801705008⟩⟩,
        ⟨⟨true,1306278518980⟩,⟨true,1303719396354⟩⟩,
        ⟨⟨false,133451942245⟩,⟨false,133831001672⟩⟩,
        ⟨⟨true,13987025479⟩,⟨true,13935352569⟩⟩, ⟨⟨false,1479349144⟩,⟨false,1486111696⟩⟩,
        ⟨⟨true,160061619⟩,⟨true,159196375⟩⟩, ⟨⟨false,17325450⟩,⟨false,17434756⟩⟩,
        ⟨⟨true,1917038⟩,⟨true,1903241⟩⟩, ⟨⟨false,210664⟩,⟨false,212518⟩⟩,
        ⟨⟨true,23795⟩,⟨true,23398⟩⟩, ⟨⟨false,2534⟩,⟨false,2763⟩⟩, ⟨⟨true,413⟩,⟨true,208⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13888068669823⟩,⟨false,13902536458902⟩⟩, [
        ⟨⟨false,13820143406454⟩,⟨false,13834640242521⟩⟩,
        ⟨⟨true,1345574160356⟩,⟨true,1342926790949⟩⟩,
        ⟨⟨false,135257052202⟩,⟨false,135643716751⟩⟩,
        ⟨⟨true,14049029249⟩,⟨true,13996854862⟩⟩, ⟨⟨false,1478557459⟩,⟨false,1485342443⟩⟩,
        ⟨⟨true,159551428⟩,⟨true,158686515⟩⟩, ⟨⟨false,17245040⟩,⟨false,17354081⟩⟩,
        ⟨⟨true,1906682⟩,⟨true,1892898⟩⟩, ⟨⟨false,209400⟩,⟨false,211310⟩⟩,
        ⟨⟨true,23674⟩,⟨true,23234⟩⟩, ⟨⟨false,2505⟩,⟨false,2779⟩⟩, ⟨⟨true,443⟩,⟨true,191⟩⟩], [
        ⟨⟨false,13888068669823⟩,⟨false,13902536458902⟩⟩,
        ⟨⟨true,1352607283643⟩,⟨true,1349956447603⟩⟩,
        ⟨⟨false,135999675755⟩,⟨false,136387373658⟩⟩,
        ⟨⟨true,14128917291⟩,⟨true,14076561276⟩⟩, ⟨⟨false,1487219871⟩,⟨false,1494032233⟩⟩,
        ⟨⟨true,160506168⟩,⟨true,159637430⟩⟩, ⟨⟨false,17350277⟩,⟨false,17459852⟩⟩,
        ⟨⟨true,1918483⟩,⟨true,1904623⟩⟩, ⟨⟨false,210719⟩,⟨false,212625⟩⟩,
        ⟨⟨true,23827⟩,⟨true,23382⟩⟩, ⟨⟨false,2518⟩,⟨false,2795⟩⟩, ⟨⟨true,445⟩,⟨true,192⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14398076965602⟩,⟨false,14412783122170⟩⟩, [
        ⟨⟨false,14329741774930⟩,⟨false,14344477988804⟩⟩,
        ⟨⟨true,1365904712365⟩,⟨true,1363211608545⟩⟩,
        ⟨⟨false,136073877449⟩,⟨false,136463894320⟩⟩,
        ⟨⟨true,14082482834⟩,⟨true,14030108268⟩⟩, ⟨⟨false,1479925134⟩,⟨false,1486721090⟩⟩,
        ⟨⟨true,159608801⟩,⟨true,158743285⟩⟩, ⟨⟨false,17247397⟩,⟨false,17356508⟩⟩,
        ⟨⟨true,1906809⟩,⟨true,1892974⟩⟩, ⟨⟨false,209384⟩,⟨false,211342⟩⟩,
        ⟨⟨true,23706⟩,⟨true,23218⟩⟩, ⟨⟨false,2489⟩,⟨false,2811⟩⟩, ⟨⟨true,475⟩,⟨true,175⟩⟩], [
        ⟨⟨false,14398076965602⟩,⟨false,14412783122170⟩⟩,
        ⟨⟨true,1372954515141⟩,⟨true,1370257953367⟩⟩,
        ⟨⟨false,136817187367⟩,⟨false,137208238610⟩⟩,
        ⟨⟨true,14162399475⟩,⟨true,14109843181⟩⟩, ⟨⟨false,1488588738⟩,⟨false,1495412081⟩⟩,
        ⟨⟨true,160563594⟩,⟨true,159694251⟩⟩, ⟨⟨false,17352635⟩,⟨false,17462283⟩⟩,
        ⟨⟨true,1918610⟩,⟨true,1904699⟩⟩, ⟨⟨false,210703⟩,⟨false,212657⟩⟩,
        ⟨⟨true,23859⟩,⟨true,23366⟩⟩, ⟨⟨false,2502⟩,⟨false,2827⟩⟩, ⟨⟨true,477⟩,⟨true,176⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14703378711147⟩,⟨false,14718182341336⟩⟩, [
        ⟨⟨false,14634946667332⟩,⟨false,14649780732880⟩⟩,
        ⟨⟨true,1373483355136⟩,⟨true,1370767336975⟩⟩,
        ⟨⟨false,136266607543⟩,⟨false,136657752900⟩⟩,
        ⟨⟨true,14087575143⟩,⟨true,14035156164⟩⟩, ⟨⟨false,1480060385⟩,⟨false,1486857972⟩⟩,
        ⟨⟨true,159612571⟩,⟨true,158746964⟩⟩, ⟨⟨false,17247476⟩,⟨false,17356638⟩⟩,
        ⟨⟨true,1906841⟩,⟨true,1892958⟩⟩, ⟨⟨false,209368⟩,⟨false,211374⟩⟩,
        ⟨⟨true,23738⟩,⟨true,23202⟩⟩, ⟨⟨false,2473⟩,⟨false,2843⟩⟩, ⟨⟨true,507⟩,⟨true,159⟩⟩], [
        ⟨⟨false,14703378711147⟩,⟨false,14718182341336⟩⟩,
        ⟨⟨true,1380535692376⟩,⟨true,1377816218335⟩⟩,
        ⟨⟨false,137009985424⟩,⟨false,137402165316⟩⟩,
        ⟨⟨true,14167493649⟩,⟨true,14114892931⟩⟩, ⟨⟨false,1488724041⟩,⟨false,1495549016⟩⟩,
        ⟨⟨true,160567365⟩,⟨true,159697931⟩⟩, ⟨⟨false,17352714⟩,⟨false,17462413⟩⟩,
        ⟨⟨true,1918642⟩,⟨true,1904683⟩⟩, ⟨⟨false,210687⟩,⟨false,212689⟩⟩,
        ⟨⟨true,23891⟩,⟨true,23350⟩⟩, ⟨⟨false,2486⟩,⟨false,2859⟩⟩, ⟨⟨true,509⟩,⟨true,160⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14884474873393⟩,⟨false,14899309513872⟩⟩, [
        ⟨⟨false,14816032642400⟩,⟨false,14830897796435⟩⟩,
        ⟨⟨true,1375237322534⟩,⟨true,1372509561048⟩⟩,
        ⟨⟨false,136286775438⟩,⟨false,136678175643⟩⟩,
        ⟨⟨true,14087836767⟩,⟨true,14035412944⟩⟩, ⟨⟨false,1480063821⟩,⟨false,1486861532⟩⟩,
        ⟨⟨true,159612647⟩,⟨true,158746991⟩⟩, ⟨⟨false,17247460⟩,⟨false,17356670⟩⟩,
        ⟨⟨true,1906873⟩,⟨true,1892942⟩⟩, ⟨⟨false,209352⟩,⟨false,211406⟩⟩,
        ⟨⟨true,23770⟩,⟨true,23186⟩⟩, ⟨⟨false,2457⟩,⟨false,2875⟩⟩, ⟨⟨true,539⟩,⟨true,143⟩⟩], [
        ⟨⟨false,14884474873393⟩,⟨false,14899309513872⟩⟩,
        ⟨⟨true,1382289789358⟩,⟨true,1379558572029⟩⟩,
        ⟨⟨false,137030155063⟩,⟨false,137422589817⟩⟩,
        ⟨⟨true,14167755298⟩,⟨true,14115149734⟩⟩, ⟨⟨false,1488727477⟩,⟨false,1495552576⟩⟩,
        ⟨⟨true,160567441⟩,⟨true,159697958⟩⟩, ⟨⟨false,17352698⟩,⟨false,17462445⟩⟩,
        ⟨⟨true,1918674⟩,⟨true,1904667⟩⟩, ⟨⟨false,210671⟩,⟨false,212721⟩⟩,
        ⟨⟨true,23923⟩,⟨true,23334⟩⟩, ⟨⟨false,2470⟩,⟨false,2891⟩⟩, ⟨⟨true,541⟩,⟨true,144⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14990910502555⟩,⟨false,15005762368311⟩⟩, [
        ⟨⟨false,14922465588574⟩,⟨false,14937347998409⟩⟩,
        ⟨⟨true,1374647765867⟩,⟨true,1371913314209⟩⟩,
        ⟨⟨false,136292069361⟩,⟨false,136683552362⟩⟩,
        ⟨⟨true,14087783333⟩,⟨true,14035358294⟩⟩, ⟨⟨false,1480064383⟩,⟨false,1486862154⟩⟩,
        ⟨⟨true,159612660⟩,⟨true,158746956⟩⟩, ⟨⟨false,17247444⟩,⟨false,17356702⟩⟩,
        ⟨⟨true,1906890⟩,⟨true,1892911⟩⟩, ⟨⟨false,209336⟩,⟨false,211438⟩⟩,
        ⟨⟨true,23787⟩,⟨true,23155⟩⟩, ⟨⟨false,2441⟩,⟨false,2907⟩⟩, ⟨⟨true,556⟩,⟨true,112⟩⟩], [
        ⟨⟨false,14990910502555⟩,⟨false,15005762368311⟩⟩,
        ⟨⟨true,1381700205541⟩,⟨true,1378962298304⟩⟩,
        ⟨⟨false,137035449277⟩,⟨false,137427966832⟩⟩,
        ⟨⟨true,14167701860⟩,⟨true,14115095080⟩⟩, ⟨⟨false,1488728039⟩,⟨false,1495553199⟩⟩,
        ⟨⟨true,160567454⟩,⟨true,159697923⟩⟩, ⟨⟨false,17352682⟩,⟨false,17462477⟩⟩,
        ⟨⟨true,1918691⟩,⟨true,1904636⟩⟩, ⟨⟨false,210655⟩,⟨false,212753⟩⟩,
        ⟨⟨true,23940⟩,⟨true,23303⟩⟩, ⟨⟨false,2454⟩,⟨false,2923⟩⟩, ⟨⟨true,558⟩,⟨true,113⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15052891163762⟩,⟨false,15067762907376⟩⟩, [
        ⟨⟨false,14984432103508⟩,⟨false,14999334468944⟩⟩,
        ⟨⟨true,1373355990334⟩,⟨true,1370617202779⟩⟩,
        ⟨⟨false,136320195650⟩,⟨false,136711848201⟩⟩,
        ⟨⟨true,14087146232⟩,⟨true,14034715506⟩⟩, ⟨⟨false,1480079308⟩,⟨false,1486877290⟩⟩,
        ⟨⟨true,159612322⟩,⟨true,158746567⟩⟩, ⟨⟨false,17247431⟩,⟨false,17356737⟩⟩,
        ⟨⟨true,1906906⟩,⟨true,1892879⟩⟩, ⟨⟨false,209320⟩,⟨false,211470⟩⟩,
        ⟨⟨true,23803⟩,⟨true,23123⟩⟩, ⟨⟨false,2425⟩,⟨false,2939⟩⟩, ⟨⟨true,572⟩,⟨true,80⟩⟩], [
        ⟨⟨false,15052891163762⟩,⟨false,15067762907376⟩⟩,
        ⟨⟨true,1380408109540⟩,⟨true,1377665867314⟩⟩,
        ⟨⟨false,137063583083⟩,⟨false,137456270187⟩⟩,
        ⟨⟨true,14167064577⟩,⟨true,14114452111⟩⟩, ⟨⟨false,1488742970⟩,⟨false,1495568338⟩⟩,
        ⟨⟨true,160567116⟩,⟨true,159697534⟩⟩, ⟨⟨false,17352669⟩,⟨false,17462512⟩⟩,
        ⟨⟨true,1918707⟩,⟨true,1904604⟩⟩, ⟨⟨false,210639⟩,⟨false,212785⟩⟩,
        ⟨⟨true,23956⟩,⟨true,23271⟩⟩, ⟨⟨false,2438⟩,⟨false,2955⟩⟩, ⟨⟨true,574⟩,⟨true,81⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15088655674907⟩,⟨false,15103544737080⟩⟩, [
        ⟨⟨false,15020172704189⟩,⟨false,15035092466166⟩⟩,
        ⟨⟨true,1372060823958⟩,⟨true,1369319107964⟩⟩,
        ⟨⟨false,136367824726⟩,⟨false,136759671332⟩⟩,
        ⟨⟨true,14085369165⟩,⟨true,14032928163⟩⟩, ⟨⟨false,1480146518⟩,⟨false,1486945044⟩⟩,
        ⟨⟨true,159609767⟩,⟨true,158743943⟩⟩, ⟨⟨false,17247507⟩,⟨false,17356862⟩⟩,
        ⟨⟨true,1906922⟩,⟨true,1892847⟩⟩, ⟨⟨false,209304⟩,⟨false,211502⟩⟩,
        ⟨⟨true,23819⟩,⟨true,23091⟩⟩, ⟨⟨false,2409⟩,⟨false,2971⟩⟩, ⟨⟨true,588⟩,⟨true,48⟩⟩], [
        ⟨⟨false,15088655674907⟩,⟨false,15103544737080⟩⟩,
        ⟨⟨true,1379112051127⟩,⟨true,1376366881686⟩⟩,
        ⟨⟨false,137111245910⟩,⟨false,137504127074⟩⟩,
        ⟨⟨true,14165286216⟩,⟨true,14112663472⟩⟩, ⟨⟨false,1488810230⟩,⟨false,1495636143⟩⟩,
        ⟨⟨true,160564559⟩,⟨true,159694909⟩⟩, ⟨⟨false,17352745⟩,⟨false,17462637⟩⟩,
        ⟨⟨true,1918723⟩,⟨true,1904572⟩⟩, ⟨⟨false,210623⟩,⟨false,212817⟩⟩,
        ⟨⟨true,23972⟩,⟨true,23239⟩⟩, ⟨⟨false,2422⟩,⟨false,2987⟩⟩, ⟨⟨true,590⟩,⟨true,49⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15109104826511⟩,⟨false,15124007230210⟩⟩, [
        ⟨⟨false,15040594255724⟩,⟨false,15055527419146⟩⟩,
        ⟨⟨true,1371004757238⟩,⟨true,1368261017652⟩⟩,
        ⟨⟨false,136422835830⟩,⟨false,136814864206⟩⟩,
        ⟨⟨true,14082482546⟩,⟨true,14030028157⟩⟩, ⟨⟨false,1480299068⟩,⟨false,1487098535⟩⟩,
        ⟨⟨true,159601669⟩,⟨true,158735740⟩⟩, ⟨⟨false,17247919⟩,⟨false,17357325⟩⟩,
        ⟨⟨true,1906923⟩,⟨true,1892800⟩⟩, ⟨⟨false,209288⟩,⟨false,211534⟩⟩,
        ⟨⟨true,23835⟩,⟨true,23059⟩⟩, ⟨⟨false,2393⟩,⟨false,3003⟩⟩, ⟨⟨true,604⟩,⟨true,16⟩⟩], [
        ⟨⟨false,15109104826511⟩,⟨false,15124007230210⟩⟩,
        ⟨⟨true,1378054536193⟩,⟨true,1375307344242⟩⟩,
        ⟨⟨false,137166333555⟩,⟨false,137559396534⟩⟩,
        ⟨⟨true,14162395523⟩,⟨true,14109759385⟩⟩, ⟨⟨false,1488962997⟩,⟨false,1495789853⟩⟩,
        ⟨⟨true,160556452⟩,⟨true,159686693⟩⟩, ⟨⟨false,17353157⟩,⟨false,17463101⟩⟩,
        ⟨⟨true,1918724⟩,⟨true,1904525⟩⟩, ⟨⟨false,210607⟩,⟨false,212849⟩⟩,
        ⟨⟨true,23988⟩,⟨true,23207⟩⟩, ⟨⟨false,2406⟩,⟨false,3019⟩⟩, ⟨⟨true,606⟩,⟨true,17⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15120690604655⟩,⟨false,15135602569750⟩⟩, [
        ⟨⟨false,15052153676326⟩,⟨false,15067096440178⟩⟩,
        ⟨⟨true,1370227146960⟩,⟨true,1367481975728⟩⟩,
        ⟨⟨false,136475373506⟩,⟨false,136867556818⟩⟩,
        ⟨⟨true,14078917356⟩,⟨true,14026448480⟩⟩, ⟨⟨false,1480542047⟩,⟨false,1487342792⟩⟩,
        ⟨⟨true,159585058⟩,⟨true,158718981⟩⟩, ⟨⟨false,17249038⟩,⟨false,17358499⟩⟩,
        ⟨⟨true,1906868⟩,⟨true,1892696⟩⟩, ⟨⟨false,209272⟩,⟨false,211566⟩⟩,
        ⟨⟨true,23851⟩,⟨true,23027⟩⟩, ⟨⟨false,2377⟩,⟨false,3035⟩⟩, ⟨⟨true,620⟩,⟨false,16⟩⟩], [
        ⟨⟨false,15120690604655⟩,⟨false,15135602569750⟩⟩,
        ⟨⟨true,1377275137253⟩,⟨true,1374526514382⟩⟩,
        ⟨⟨false,137218993137⟩,⟨false,137612211145⟩⟩,
        ⟨⟨true,14158821987⟩,⟨true,14106171348⟩⟩, ⟨⟨false,1489206553⟩,⟨false,1496034688⟩⟩,
        ⟨⟨true,160539804⟩,⟨true,159669892⟩⟩, ⟨⟨false,17354278⟩,⟨false,17464280⟩⟩,
        ⟨⟨true,1918669⟩,⟨true,1904420⟩⟩, ⟨⟨false,210591⟩,⟨false,212881⟩⟩,
        ⟨⟨true,24004⟩,⟨true,23175⟩⟩, ⟨⟨false,2390⟩,⟨false,3051⟩⟩, ⟨⟨true,622⟩,⟨false,15⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15127194926629⟩,⟨false,15142113414124⟩⟩, [
        ⟨⟨false,15058635574250⟩,⟨false,15073584882303⟩⟩,
        ⟨⟨true,1369689734701⟩,⟨true,1366943555437⟩⟩,
        ⟨⟨false,136520059366⟩,⟨false,136912367249⟩⟩,
        ⟨⟨true,14075190946⟩,⟨true,14022708077⟩⟩, ⟨⟨false,1480853699⟩,⟨false,1487655930⟩⟩,
        ⟨⟨true,159558940⟩,⟨true,158692671⟩⟩, ⟨⟨false,17251214⟩,⟨false,17360735⟩⟩,
        ⟨⟨true,1906707⟩,⟨true,1892486⟩⟩, ⟨⟨false,209263⟩,⟨false,211605⟩⟩,
        ⟨⟨true,23867⟩,⟨true,22995⟩⟩, ⟨⟨false,2361⟩,⟨false,3067⟩⟩, ⟨⟨true,636⟩,⟨false,48⟩⟩], [
        ⟨⟨false,15127194926629⟩,⟨false,15142113414124⟩⟩,
        ⟨⟨true,1376735854956⟩,⟨true,1373986224171⟩⟩,
        ⟨⟨false,137263835399⟩,⟨false,137657178119⟩⟩,
        ⟨⟨true,14155082459⟩,⟨true,14102417800⟩⟩, ⟨⟨false,1489519307⟩,⟨false,1496348937⟩⟩,
        ⟨⟨true,160513590⟩,⟨true,159643484⟩⟩, ⟨⟨false,17356460⟩,⟨false,17466525⟩⟩,
        ⟨⟨true,1918508⟩,⟨true,1904210⟩⟩, ⟨⟨false,210582⟩,⟨false,212920⟩⟩,
        ⟨⟨true,24020⟩,⟨true,23143⟩⟩, ⟨⟨false,2374⟩,⟨false,3083⟩⟩, ⟨⟨true,638⟩,⟨false,47⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15130813236553⟩,⟨false,15145736011579⟩⟩, [
        ⟨⟨false,15062236261922⟩,⟨false,15077189867492⟩⟩,
        ⟨⟨true,1369334599304⟩,⟨true,1366587722779⟩⟩,
        ⟨⟨false,136555159060⟩,⟨false,136947563485⟩⟩,
        ⟨⟨true,14071714740⟩,⟨true,14019219338⟩⟩, ⟨⟨false,1481198686⟩,⟨false,1488002476⟩⟩,
        ⟨⟨true,159524649⟩,⟨true,158658156⟩⟩, ⟨⟨false,17254610⟩,⟨false,17364198⟩⟩,
        ⟨⟨true,1906390⟩,⟨true,1892117⟩⟩, ⟨⟨false,209272⟩,⟨false,211662⟩⟩,
        ⟨⟨true,23883⟩,⟨true,22963⟩⟩, ⟨⟨false,2345⟩,⟨false,3099⟩⟩, ⟨⟨true,652⟩,⟨false,80⟩⟩], [
        ⟨⟨false,15130813236553⟩,⟨false,15145736011579⟩⟩,
        ⟨⟨true,1376378974222⟩,⟨true,1373628645768⟩⟩,
        ⟨⟨false,137299108316⟩,⟨false,137692547757⟩⟩,
        ⟨⟨true,14151589027⟩,⟨true,14098911801⟩⟩, ⟨⟨false,1489866011⟩,⟨false,1496697206⟩⟩,
        ⟨⟨true,160479129⟩,⟨true,159608798⟩⟩, ⟨⟨false,17359873⟩,⟨false,17470007⟩⟩,
        ⟨⟨true,1918188⟩,⟨true,1903840⟩⟩, ⟨⟨false,210591⟩,⟨false,212978⟩⟩,
        ⟨⟨true,24036⟩,⟨true,23111⟩⟩, ⟨⟨false,2358⟩,⟨false,3115⟩⟩, ⟨⟨true,654⟩,⟨false,79⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15132807747392⟩,⟨false,15147733258494⟩⟩, [
        ⟨⟨false,15064217717030⟩,⟨false,15079174061509⟩⟩,
        ⟨⟨true,1369107860634⟩,⟨true,1366360511773⟩⟩,
        ⟨⟨false,136581145261⟩,⟨false,136973622383⟩⟩,
        ⟨⟨true,14068731886⟩,⟨true,14016225885⟩⟩, ⟨⟨false,1481541598⟩,⟨false,1488346899⟩⟩,
        ⟨⟨true,159485187⟩,⟨true,158618446⟩⟩, ⟨⟨false,17259141⟩,⟨false,17368803⟩⟩,
        ⟨⟨true,1905888⟩,⟨true,1891565⟩⟩, ⟨⟨false,209309⟩,⟨false,211747⟩⟩,
        ⟨⟨true,23899⟩,⟨true,22931⟩⟩, ⟨⟨false,2329⟩,⟨false,3131⟩⟩, ⟨⟨true,668⟩,⟨false,112⟩⟩], [
        ⟨⟨false,15132807747392⟩,⟨false,15147733258494⟩⟩,
        ⟨⟨true,1376150736900⟩,⟨true,1373399935344⟩⟩,
        ⟨⟨false,137325266815⟩,⟨false,137718779166⟩⟩,
        ⟨⟨true,14148586333⟩,⟨true,14095898469⟩⟩, ⟨⟨false,1490211208⟩,⟨false,1497043926⟩⟩,
        ⟨⟨true,160439400⟩,⟨true,159568822⟩⟩, ⟨⟨false,17364436⟩,⟨false,17474642⟩⟩,
        ⟨⟨true,1917684⟩,⟨true,1903284⟩⟩, ⟨⟨false,210628⟩,⟨false,213064⟩⟩,
        ⟨⟨true,24052⟩,⟨true,23079⟩⟩, ⟨⟨false,2342⟩,⟨false,3147⟩⟩, ⟨⟨true,670⟩,⟨false,111⟩⟩,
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
        (hz : (⟨⟨true,1020975082935⟩,⟨true,1011158014830⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1020975082935⟩,⟨true,1011158014830⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z4B0
