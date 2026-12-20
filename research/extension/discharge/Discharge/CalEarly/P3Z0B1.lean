import Discharge.CalEarly.P3Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z0B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z0D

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

private def midA : Iv := ⟨⟨false,22336709296213⟩,⟨false,22338749698478⟩⟩
private def halfA : Iv := ⟨⟨false,4004328967158⟩,⟨false,4004392482382⟩⟩
private def midB : Iv := ⟨⟨false,30556546745893⟩,⟨false,30557598704637⟩⟩
private def halfB : Iv := ⟨⟨false,4214456523779⟩,⟨false,4215508482523⟩⟩
private def midDiff : Iv := ⟨⟨true,8219837449684⟩,⟨true,8218849006157⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131737489484⟩,⟨true,4131685379230⟩⟩,
    ⟨⟨false,131891482346⟩,⟨false,131892415518⟩⟩, ⟨⟨false,1164237412⟩,⟨false,1164328403⟩⟩,
    ⟨⟨true,13633467⟩,⟨true,13633327⟩⟩, ⟨⟨true,1033103⟩,⟨true,1033010⟩⟩,
    ⟨⟨false,11017⟩,⟨false,11022⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131681019215⟩,⟨false,4131741885603⟩⟩,
    ⟨⟨false,134231990038⟩,⟨false,134268039018⟩⟩, ⟨⟨false,1500884278⟩,⟨false,1501560747⟩⟩,
    ⟨⟨true,13289309⟩,⟨true,13276132⟩⟩, ⟨⟨true,1393195⟩,⟨true,1391874⟩⟩,
    ⟨⟨false,6699⟩,⟨false,6725⟩⟩, ⟨⟨false,2221⟩,⟨false,2230⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1751222963476⟩,⟨false,1751795618411⟩⟩, [
        ⟨⟨false,1740246648779⟩,⟨false,1740824454934⟩⟩,
        ⟨⟨true,195082784534⟩,⟨true,194928902162⟩⟩,
        ⟨⟨false,21864463759⟩,⟨false,21891948065⟩⟩, ⟨⟨true,2460064585⟩,⟨true,2455803914⟩⟩,
        ⟨⟨false,276207187⟩,⟨false,276821287⟩⟩, ⟨⟨true,31191541⟩,⟨true,31106835⟩⟩,
        ⟨⟨false,3507901⟩,⟨false,3519270⟩⟩, ⟨⟨true,397604⟩,⟨true,396085⟩⟩,
        ⟨⟨false,44768⟩,⟨false,44992⟩⟩, ⟨⟨true,5118⟩,⟨true,5046⟩⟩,
        ⟨⟨false,548⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1751222963476⟩,⟨false,1751795618411⟩⟩,
        ⟨⟨true,196315658704⟩,⟨true,196161765311⟩⟩,
        ⟨⟨false,22003126459⟩,⟨false,22030679729⟩⟩, ⟨⟨true,2475696659⟩,⟨true,2471420431⟩⟩,
        ⟨⟨false,277968277⟩,⟨false,278585023⟩⟩, ⟨⟨true,31390802⟩,⟨true,31305693⟩⟩,
        ⟨⟨false,3530384⟩,⟨false,3541811⟩⟩, ⟨⟨true,400160⟩,⟨true,398630⟩⟩,
        ⟨⟨false,45056⟩,⟨false,45282⟩⟩, ⟨⟨true,5151⟩,⟨true,5079⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3033486534292⟩,⟨false,3034429840148⟩⟩, [
        ⟨⟨false,3016412469572⟩,⟨false,3017364702667⟩⟩,
        ⟨⟨true,319613137733⟩,⟨true,319357425354⟩⟩,
        ⟨⟨false,34018711576⟩,⟨false,34062685593⟩⟩, ⟨⟨true,3651721922⟩,⟨true,3645191290⟩⟩,
        ⟨⟨false,392806457⟩,⟨false,393709033⟩⟩, ⟨⟨true,42677278⟩,⟨true,42557583⟩⟩,
        ⟨⟨false,4634371⟩,⟨false,4649883⟩⟩, ⟨⟨true,509102⟩,⟨true,507075⟩⟩,
        ⟨⟨false,55705⟩,⟨false,56022⟩⟩, ⟨⟨true,6231⟩,⟨true,6106⟩⟩,
        ⟨⟨false,629⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3033486534292⟩,⟨false,3034429840148⟩⟩,
        ⟨⟨true,321442688836⟩,⟨true,321187005181⟩⟩,
        ⟨⟨false,34215872690⟩,⟨false,34259944875⟩⟩, ⟨⟨true,3673105140⟩,⟨true,3666552749⟩⟩,
        ⟨⟨false,395132714⟩,⟨false,396038891⟩⟩, ⟨⟨true,42932361⟩,⟨true,42812135⟩⟩,
        ⟨⟨false,4662354⟩,⟨false,4677934⟩⟩, ⟨⟨true,512202⟩,⟨true,510165⟩⟩,
        ⟨⟨false,56047⟩,⟨false,56366⟩⟩, ⟨⟨true,6270⟩,⟨true,6144⟩⟩,
        ⟨⟨false,639⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3964627390002⟩,⟨false,3965804564301⟩⟩, [
        ⟨⟨false,3944345593708⟩,⟨false,3945534288226⟩⟩,
        ⟨⟨true,396626562502⟩,⟨true,396303773112⟩⟩,
        ⟨⟨false,40415598218⟩,⟨false,40469210914⟩⟩, ⟨⟨true,4186016518⟩,⟨true,4178334211⟩⟩,
        ⟨⟨false,437351039⟩,⟨false,438379795⟩⟩, ⟨⟨true,46421236⟩,⟨true,46288370⟩⟩,
        ⟨⟨false,4947569⟩,⟨false,4964439⟩⟩, ⟨⟨true,535607⟩,⟨true,533415⟩⟩,
        ⟨⟨false,57904⟩,⟨false,58280⟩⟩, ⟨⟨true,6442⟩,⟨true,6269⟩⟩,
        ⟨⟨false,620⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3964627390002⟩,⟨false,3965804564301⟩⟩,
        ⟨⟨true,398723420122⟩,⟨true,398400700379⟩⟩,
        ⟨⟨false,40635096628⟩,⟨false,40688819101⟩⟩, ⟨⟨true,4209272860⟩,⟨true,4201566526⟩⟩,
        ⟨⟨false,439834362⟩,⟨false,440867023⟩⟩, ⟨⟨true,46689571⟩,⟨true,46556137⟩⟩,
        ⟨⟨false,4976668⟩,⟨false,4993608⟩⟩, ⟨⟨true,538799⟩,⟨true,536598⟩⟩,
        ⟨⟨false,58253⟩,⟨false,58633⟩⟩, ⟨⟨true,6484⟩,⟨true,6307⟩⟩,
        ⟨⟨false,630⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4635215236695⟩,⟨false,4636535456407⟩⟩, [
        ⟨⟨false,4613364189438⟩,⟨false,4614697595852⟩⟩,
        ⟨⟨true,442347170676⟩,⟨true,441980269152⟩⟩,
        ⟨⟨false,43545982757⟩,⟨false,43605045941⟩⟩, ⟨⟨true,4401902831⟩,⟨true,4393672948⟩⟩,
        ⟨⟨false,452218222⟩,⟨false,453297125⟩⟩, ⟨⟨true,47455699⟩,⟨true,47318444⟩⟩,
        ⟨⟨false,5019171⟩,⟨false,5036437⟩⟩, ⟨⟨true,540655⟩,⟨true,538389⟩⟩,
        ⟨⟨false,58228⟩,⟨false,58655⟩⟩, ⟨⟨true,6491⟩,⟨true,6269⟩⟩,
        ⟨⟨false,604⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4635215236695⟩,⟨false,4636535456407⟩⟩,
        ⟨⟨true,444551949818⟩,⟨true,444185145566⟩⟩,
        ⟨⟨false,43772934128⟩,⟨false,43832111373⟩⟩, ⟨⟨true,4425676302⟩,⟨true,4417421652⟩⟩,
        ⟨⟨false,454737448⟩,⟨false,455820334⟩⟩, ⟨⟨true,47726546⟩,⟨true,47588714⟩⟩,
        ⟨⟨false,5048444⟩,⟨false,5065783⟩⟩, ⟨⟨true,543859⟩,⟨true,541583⟩⟩,
        ⟨⟨false,58580⟩,⟨false,59008⟩⟩, ⟨⟨true,6533⟩,⟨true,6307⟩⟩,
        ⟨⟨false,614⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5114174073569⟩,⟨false,5115578355390⟩⟩, [
        ⟨⟨false,5091631085231⟩,⟨false,5093049542917⟩⟩,
        ⟨⟨true,467990728272⟩,⟨true,467594794444⟩⟩,
        ⟨⟨false,44926383450⟩,⟨false,44988385472⟩⟩, ⟨⟨true,4476982708⟩,⟨true,4468515943⟩⟩,
        ⟨⟨false,456299833⟩,⟨false,457396075⟩⟩, ⟨⟨true,47680757⟩,⟨true,47542273⟩⟩,
        ⟨⟨false,5031497⟩,⟨false,5048878⟩⟩, ⟨⟨true,541366⟩,⟨true,539050⟩⟩,
        ⟨⟨false,58242⟩,⟨false,58717⟩⟩, ⟨⟨true,6523⟩,⟨true,6253⟩⟩,
        ⟨⟨false,588⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5114174073569⟩,⟨false,5115578355390⟩⟩,
        ⟨⟨true,470233008995⟩,⟨true,469837186783⟩⟩,
        ⟨⟨false,45155380789⟩,⟨false,45217498305⟩⟩, ⟨⟨true,4500868590⟩,⟨true,4492376853⟩⟩,
        ⟨⟨false,458825244⟩,⟨false,459925490⟩⟩, ⟨⟨true,47951949⟩,⟨true,47812887⟩⟩,
        ⟨⟨false,5060787⟩,⟨false,5078241⟩⟩, ⟨⟨true,544573⟩,⟨true,542245⟩⟩,
        ⟨⟨false,58594⟩,⟨false,59070⟩⟩, ⟨⟨true,6565⟩,⟨true,6291⟩⟩,
        ⟨⟨false,598⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5453442089087⟩,⟨false,5454893106198⟩⟩, [
        ⟨⟨false,5430640494989⟩,⟨false,5432106213405⟩⟩,
        ⟨⟨true,481153974026⟩,⟨true,480738855282⟩⟩,
        ⟨⟨false,45442129370⟩,⟨false,45505600052⟩⟩, ⟨⟨true,4497538973⟩,⟨true,4488984101⟩⟩,
        ⟨⟨false,457120848⟩,⟨false,458221913⟩⟩, ⟨⟨true,47714281⟩,⟨true,47575519⟩⟩,
        ⟨⟨false,5032833⟩,⟨false,5050274⟩⟩, ⟨⟨true,541446⟩,⟨true,539081⟩⟩,
        ⟨⟨false,58226⟩,⟨false,58749⟩⟩, ⟨⟨true,6555⟩,⟨true,6237⟩⟩,
        ⟨⟨false,572⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5453442089087⟩,⟨false,5454893106198⟩⟩,
        ⟨⟨true,483406512235⟩,⟨true,482991510666⟩⟩,
        ⟨⟨false,45671538384⟩,⟨false,45735124975⟩⟩, ⟨⟨true,4521441579⟩,⟨true,4512861688⟩⟩,
        ⟨⟨false,459646941⟩,⟨false,460752010⟩⟩, ⟨⟨true,47985502⟩,⟨true,47846163⟩⟩,
        ⟨⟨false,5062124⟩,⟨false,5079637⟩⟩, ⟨⟨true,544653⟩,⟨true,542276⟩⟩,
        ⟨⟨false,58578⟩,⟨false,59102⟩⟩, ⟨⟨true,6597⟩,⟨true,6275⟩⟩,
        ⟨⟨false,582⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5691778207222⟩,⟨false,5693253068219⟩⟩, [
        ⟨⟨false,5668905997357⟩,⟨false,5670395788539⟩⟩,
        ⟨⟨true,486865893641⟩,⟨true,486438002642⟩⟩,
        ⟨⟨false,45582791730⟩,⟨false,45646896399⟩⟩, ⟨⟨true,4501133532⟩,⟨true,4492554005⟩⟩,
        ⟨⟨false,457213650⟩,⟨false,458315619⟩⟩, ⟨⟨true,47716796⟩,⟨true,47577963⟩⟩,
        ⟨⟨false,5032875⟩,⟨false,5050365⟩⟩, ⟨⟨true,541478⟩,⟨true,539065⟩⟩,
        ⟨⟨false,58210⟩,⟨false,58781⟩⟩, ⟨⟨true,6587⟩,⟨true,6221⟩⟩,
        ⟨⟨false,556⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5691778207222⟩,⟨false,5693253068219⟩⟩,
        ⟨⟨true,489120222645⟩,⟨true,488692450066⟩⟩,
        ⟨⟨false,45812247331⟩,⟨false,45876468005⟩⟩, ⟨⟨true,4525037377⟩,⟨true,4516432829⟩⟩,
        ⟨⟨false,459739774⟩,⟨false,460845753⟩⟩, ⟨⟨true,47988017⟩,⟨true,47848608⟩⟩,
        ⟨⟨false,5062166⟩,⟨false,5079728⟩⟩, ⟨⟨true,544685⟩,⟨true,542260⟩⟩,
        ⟨⟨false,58562⟩,⟨false,59134⟩⟩, ⟨⟨true,6629⟩,⟨true,6259⟩⟩,
        ⟨⟨false,566⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5857828260400⟩,⟨false,5859313479500⟩⟩, [
        ⟨⟨false,5834947728075⟩,⟨false,5836447931336⟩⟩,
        ⟨⟨true,488368780378⟩,⟨true,487932296578⟩⟩,
        ⟨⟨false,45599292257⟩,⟨false,45663576488⟩⟩, ⟨⟨true,4501338553⟩,⟨true,4492755714⟩⟩,
        ⟨⟨false,457216245⟩,⟨false,458318307⟩⟩, ⟨⟨true,47716859⟩,⟨true,47577978⟩⟩,
        ⟨⟨false,5032859⟩,⟨false,5050397⟩⟩, ⟨⟨true,541510⟩,⟨true,539049⟩⟩,
        ⟨⟨false,58194⟩,⟨false,58813⟩⟩, ⟨⟨true,6619⟩,⟨true,6205⟩⟩,
        ⟨⟨false,540⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5857828260400⟩,⟨false,5859313479500⟩⟩,
        ⟨⟨true,490623211072⟩,⟨true,490186845679⟩⟩,
        ⟨⟨false,45828749172⟩,⟨false,45893149421⟩⟩, ⟨⟨true,4525242415⟩,⟨true,4516634555⟩⟩,
        ⟨⟨false,459742370⟩,⟨false,460848441⟩⟩, ⟨⟨true,47988080⟩,⟨true,47848623⟩⟩,
        ⟨⟨false,5062150⟩,⟨false,5079760⟩⟩, ⟨⟨true,544717⟩,⟨true,542244⟩⟩,
        ⟨⟨false,58546⟩,⟨false,59166⟩⟩, ⟨⟨true,6661⟩,⟨true,6243⟩⟩,
        ⟨⟨false,550⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5972559662611⟩,⟨false,5974051996564⟩⟩, [
        ⟨⟨false,5949676009797⟩,⟨false,5951183355240⟩⟩,
        ⟨⟨true,487687760068⟩,⟨true,487245408844⟩⟩,
        ⟨⟨false,45605466193⟩,⟨false,45669829537⟩⟩, ⟨⟨true,4501275430⟩,⟨true,4492691388⟩⟩,
        ⟨⟨false,457216917⟩,⟨false,458319042⟩⟩, ⟨⟨true,47716872⟩,⟨true,47577943⟩⟩,
        ⟨⟨false,5032843⟩,⟨false,5050429⟩⟩, ⟨⟨true,541527⟩,⟨true,539018⟩⟩,
        ⟨⟨false,58178⟩,⟨false,58845⟩⟩, ⟨⟨true,6636⟩,⟨true,6174⟩⟩,
        ⟨⟨false,524⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5972559662611⟩,⟨false,5974051996564⟩⟩,
        ⟨⟨true,489942158766⟩,⟨true,489499926217⟩⟩,
        ⟨⟨false,45834923457⟩,⟨false,45899402821⟩⟩, ⟨⟨true,4525179287⟩,⟨true,4516570223⟩⟩,
        ⟨⟨false,459743042⟩,⟨false,460849176⟩⟩, ⟨⟨true,47988093⟩,⟨true,47848588⟩⟩,
        ⟨⟨false,5062134⟩,⟨false,5079792⟩⟩, ⟨⟨true,544734⟩,⟨true,542213⟩⟩,
        ⟨⟨false,58530⟩,⟨false,59198⟩⟩, ⟨⟨true,6678⟩,⟨true,6212⟩⟩,
        ⟨⟨false,534⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6051177051257⟩,⟨false,6052677559953⟩⟩, [
        ⟨⟨false,6028275264512⟩,⟨false,6029790862178⟩⟩,
        ⟨⟨true,486038040860⟩,⟨true,485591617583⟩⟩,
        ⟨⟨false,45641570624⟩,⟨false,45706096195⟩⟩, ⟨⟨true,4500454981⟩,⟨true,4491865265⟩⟩,
        ⟨⟨false,457236176⟩,⟨false,458338507⟩⟩, ⟨⟨true,47716430⟩,⟨true,47577449⟩⟩,
        ⟨⟨false,5032833⟩,⟨false,5050467⟩⟩, ⟨⟨true,541543⟩,⟨true,538986⟩⟩,
        ⟨⟨false,58162⟩,⟨false,58877⟩⟩, ⟨⟨true,6652⟩,⟨true,6142⟩⟩,
        ⟨⟨false,508⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6051177051257⟩,⟨false,6052677559953⟩⟩,
        ⟨⟨true,488292027342⟩,⟨true,487845723777⟩⟩,
        ⟨⟨false,45871037568⟩,⟨false,45935679159⟩⟩, ⟨⟨true,4524358604⟩,⟨true,4515743866⟩⟩,
        ⟨⟨false,459762305⟩,⟨false,460868646⟩⟩, ⟨⟨true,47987651⟩,⟨true,47848094⟩⟩,
        ⟨⟨false,5062124⟩,⟨false,5079830⟩⟩, ⟨⟨true,544750⟩,⟨true,542181⟩⟩,
        ⟨⟨false,58514⟩,⟨false,59230⟩⟩, ⟨⟨true,6694⟩,⟨true,6180⟩⟩,
        ⟨⟨false,518⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6104603595237⟩,⟨false,6106111918129⟩⟩, [
        ⟨⟨false,6081666391789⟩,⟨false,6083189894213⟩⟩,
        ⟨⟨true,484110219100⟩,⟨true,483660931841⟩⟩,
        ⟨⟨false,45712190900⟩,⟨false,45776912093⟩⟩, ⟨⟨true,4497831497⟩,⟨true,4489231108⟩⟩,
        ⟨⟨false,457334927⟩,⟨false,458437845⟩⟩, ⟨⟨true,47712687⟩,⟨true,47573635⟩⟩,
        ⟨⟨false,5032954⟩,⟨false,5050637⟩⟩, ⟨⟨true,541559⟩,⟨true,538954⟩⟩,
        ⟨⟨false,58146⟩,⟨false,58909⟩⟩, ⟨⟨true,6668⟩,⟨true,6110⟩⟩,
        ⟨⟨false,492⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6104603595237⟩,⟨false,6106111918129⟩⟩,
        ⟨⟨true,486362889877⟩,⟨true,485913723980⟩⟩,
        ⟨⟨false,45941707386⟩,⟨false,46006544592⟩⟩, ⟨⟨true,4521733230⟩,⟨true,4513107819⟩⟩,
        ⟨⟨false,459861127⟩,⟨false,460968056⟩⟩, ⟨⟨true,47983907⟩,⟨true,47844277⟩⟩,
        ⟨⟨false,5062245⟩,⟨false,5080000⟩⟩, ⟨⟨true,544766⟩,⟨true,542149⟩⟩,
        ⟨⟨false,58498⟩,⟨false,59262⟩⟩, ⟨⟨true,6710⟩,⟨true,6148⟩⟩,
        ⟨⟨false,502⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6140611487729⟩,⟨false,6142126610735⟩⟩, [
        ⟨⟨false,6117626517642⟩,⟨false,6119156904149⟩⟩,
        ⟨⟨true,482265792309⟩,⟨true,481814467511⟩⟩,
        ⟨⟨false,45807477521⟩,⟨false,45872393907⟩⟩, ⟨⟨true,4492873330⟩,⟨true,4484258380⟩⟩,
        ⟨⟨false,457594717⟩,⟨false,458698673⟩⟩, ⟨⟨true,47699003⟩,⟨true,47559839⟩⟩,
        ⟨⟨false,5033658⟩,⟨false,5051393⟩⟩, ⟨⟨true,541544⟩,⟨true,538891⟩⟩,
        ⟨⟨false,58130⟩,⟨false,58941⟩⟩, ⟨⟨true,6684⟩,⟨true,6078⟩⟩,
        ⟨⟨false,476⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6140611487729⟩,⟨false,6142126610735⟩⟩,
        ⟨⟨true,484515977686⟩,⟨true,484064776171⟩⟩,
        ⟨⟨false,46037124251⟩,⟨false,46102156657⟩⟩, ⟨⟨true,4516768191⟩,⟨true,4508128211⟩⟩,
        ⟨⟨false,460121281⟩,⟨false,461229248⟩⟩, ⟨⟨true,47970203⟩,⟨true,47830461⟩⟩,
        ⟨⟨false,5062951⟩,⟨false,5080757⟩⟩, ⟨⟨true,544751⟩,⟨true,542086⟩⟩,
        ⟨⟨false,58482⟩,⟨false,59294⟩⟩, ⟨⟨true,6726⟩,⟨true,6116⟩⟩,
        ⟨⟨false,486⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6164679514063⟩,⟨false,6166200214877⟩⟩, [
        ⟨⟨false,6141641015197⟩,⟨false,6143177048463⟩⟩,
        ⟨⟨true,480667907074⟩,⟨true,480215120183⟩⟩,
        ⟨⟨false,45914256521⟩,⟨false,45979350057⟩⟩, ⟨⟨true,4485706802⟩,⟨true,4477074870⟩⟩,
        ⟨⟨false,458077754⟩,⟨false,459183223⟩⟩, ⟨⟨true,47666331⟩,⟨true,47526997⟩⟩,
        ⟨⟨false,5035857⟩,⟨false,5053649⟩⟩, ⟨⟨true,541417⟩,⟨true,538715⟩⟩,
        ⟨⟨false,58116⟩,⟨false,58975⟩⟩, ⟨⟨true,6700⟩,⟨true,6046⟩⟩,
        ⟨⟨false,460⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6164679514063⟩,⟨false,6166200214877⟩⟩,
        ⟨⟨true,482914499934⟩,⟨true,482461838151⟩⟩,
        ⟨⟨false,46144145405⟩,⟨false,46209355004⟩⟩, ⟨⟨true,4509585272⟩,⟨true,4500928297⟩⟩,
        ⟨⟨false,460605430⟩,⟨false,461714911⟩⟩, ⟨⟨true,47937451⟩,⟨true,47797542⟩⟩,
        ⟨⟨false,5065154⟩,⟨false,5083018⟩⟩, ⟨⟨true,544624⟩,⟨true,541910⟩⟩,
        ⟨⟨false,58468⟩,⟨false,59328⟩⟩, ⟨⟨true,6742⟩,⟨true,6084⟩⟩,
        ⟨⟨false,470⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6180634095124⟩,⟨false,6182159182884⟩⟩, [
        ⟨⟨false,6157542026591⟩,⟨false,6159082498836⟩⟩,
        ⟨⟨true,479366426553⟩,⟨true,478912576203⟩⟩,
        ⟨⟨false,46021085808⟩,⟨false,46086331492⟩⟩, ⟨⟨true,4476912531⟩,⟨true,4468262860⟩⟩,
        ⟨⟨false,458803784⟩,⟨false,459911156⟩⟩, ⟨⟨true,47606241⟩,⟨true,47466672⟩⟩,
        ⟨⟨false,5040825⟩,⟨false,5058683⟩⟩, ⟨⟨true,541025⟩,⟨true,538274⟩⟩,
        ⟨⟨false,58127⟩,⟨false,59034⟩⟩, ⟨⟨true,6716⟩,⟨true,6014⟩⟩,
        ⟨⟨false,444⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6180634095124⟩,⟨false,6182159182884⟩⟩,
        ⟨⟨true,481608609474⟩,⟨true,481154885909⟩⟩,
        ⟨⟨false,46251338768⟩,⟨false,46316700595⟩⟩, ⟨⟨true,4500760858⟩,⟨true,4492086120⟩⟩,
        ⟨⟨false,461333963⟩,⟨false,462445352⟩⟩, ⟨⟨true,47877153⟩,⟨true,47737008⟩⟩,
        ⟨⟨false,5070139⟩,⟨false,5088069⟩⟩, ⟨⟨true,544231⟩,⟨true,541468⟩⟩,
        ⟨⟨false,58479⟩,⟨false,59388⟩⟩, ⟨⟨true,6758⟩,⟨true,6052⟩⟩,
        ⟨⟨false,454⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6191123056430⟩,⟨false,6192651484801⟩⟩, [
        ⟨⟨false,6167981382524⟩,⟨false,6169525232016⟩⟩,
        ⟨⟨true,478351498134⟩,⟨true,477896859871⟩⟩,
        ⟨⟨false,46119960233⟩,⟨false,46185331916⟩⟩, ⟨⟨true,4467260303⟩,⟨true,4458593429⟩⟩,
        ⟨⟨false,459747991⟩,⟨false,460857523⟩⟩, ⟨⟨true,47513708⟩,⟨true,47373840⟩⟩,
        ⟨⟨false,5049894⟩,⟨false,5067827⟩⟩, ⟨⟨true,540154⟩,⟨true,537351⟩⟩,
        ⟨⟨false,58191⟩,⟨false,59147⟩⟩, ⟨⟨true,6732⟩,⟨true,5982⟩⟩,
        ⟨⟨false,428⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6191123056430⟩,⟨false,6192651484801⟩⟩,
        ⟨⟨true,480588838426⟩,⟨true,480134328175⟩⟩,
        ⟨⟨false,46350686909⟩,⟨false,46416174864⟩⟩, ⟨⟨true,4491062192⟩,⟨true,4482370218⟩⟩,
        ⟨⟨false,462282729⟩,⟨false,463396287⟩⟩, ⟨⟨true,47784170⟩,⟨true,47643724⟩⟩,
        ⟨⟨false,5079249⟩,⟨false,5097260⟩⟩, ⟨⟨true,543356⟩,⟨true,540542⟩⟩,
        ⟨⟨false,58544⟩,⟨false,59501⟩⟩, ⟨⟨true,6774⟩,⟨true,6020⟩⟩,
        ⟨⟨false,438⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6197961884916⟩,⟨false,6199492791164⟩⟩, [
        ⟨⟨false,6174776847243⟩,⟨false,6176323198712⟩⟩,
        ⟨⟨true,477585952029⟩,⟨true,477130732423⟩⟩,
        ⟨⟨false,46206335869⟩,⟨false,46271809073⟩⟩, ⟨⟨true,4457499657⟩,⟨true,4448816959⟩⟩,
        ⟨⟨false,460852668⟩,⟨false,461964505⟩⟩, ⟨⟨true,47388509⟩,⟨true,47248285⟩⟩,
        ⟨⟨false,5064087⟩,⟨false,5082108⟩⟩, ⟨⟨true,538561⟩,⟨true,535706⟩⟩,
        ⟨⟨false,58352⟩,⟨false,59357⟩⟩, ⟨⟨true,6735⟩,⟨true,5937⟩⟩,
        ⟨⟨false,412⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6197961884916⟩,⟨false,6199492791164⟩⟩,
        ⟨⟨true,479818391988⟩,⟨true,479363301093⟩⟩,
        ⟨⟨false,46437617150⟩,⟨false,46503206809⟩⟩, ⟨⟨true,4481238674⟩,⟨true,4472530834⟩⟩,
        ⟨⟨false,463394542⟩,⟨false,464510418⟩⟩, ⟨⟨true,47658160⟩,⟨true,47517358⟩⟩,
        ⟨⟨false,5093533⟩,⟨false,5111634⟩⟩, ⟨⟨true,541754⟩,⟨true,538884⟩⟩,
        ⟨⟨false,58706⟩,⟨false,59711⟩⟩, ⟨⟨true,6777⟩,⟨true,5975⟩⟩,
        ⟨⟨false,422⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5813776958468⟩,⟨false,5820808079898⟩⟩, [
        ⟨⟨false,5776070219808⟩,⟨false,5783109637315⟩⟩,
        ⟨⟨true,659302418323⟩,⟨true,657971955058⟩⟩,
        ⟨⟨false,75052631760⟩,⟨false,75265476686⟩⟩, ⟨⟨true,8603774728⟩,⟨true,8572395642⟩⟩,
        ⟨⟨false,980413987⟩,⟨false,984821749⟩⟩, ⟨⟨true,112874069⟩,⟨true,112274270⟩⟩,
        ⟨⟨false,12873768⟩,⟨false,12953613⟩⟩, ⟨⟨true,1488479⟩,⟨true,1477997⟩⟩,
        ⟨⟨false,169879⟩,⟨false,171266⟩⟩, ⟨⟨true,19745⟩,⟨true,19534⟩⟩,
        ⟨⟨false,2228⟩,⟨false,2300⟩⟩, ⟨⟨true,289⟩,⟨true,233⟩⟩], [
        ⟨⟨false,5813776958468⟩,⟨false,5820808079898⟩⟩,
        ⟨⟨true,663611855439⟩,⟨true,662278795989⟩⟩,
        ⟨⟨false,75545203766⟩,⟨false,75758756080⟩⟩, ⟨⟨true,8660311783⟩,⟨true,8628804090⟩⟩,
        ⟨⟨false,986882042⟩,⟨false,991310075⟩⟩, ⟨⟨true,113619634⟩,⟨true,113016857⟩⟩,
        ⟨⟨false,12959128⟩,⟨false,13039390⟩⟩, ⟨⟨true,1498362⟩,⟨true,1487819⟩⟩,
        ⟨⟨false,171008⟩,⟨false,172405⟩⟩, ⟨⟨true,19877⟩,⟨true,19664⟩⟩,
        ⟨⟨false,2243⟩,⟨false,2318⟩⟩, ⟨⟨true,290⟩,⟨true,235⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9454783439494⟩,⟨false,9465677271088⟩⟩, [
        ⟨⟨false,9399117416688⟩,⟨false,9410028305827⟩⟩,
        ⟨⟨true,1019674724117⟩,⟨true,1017643833989⟩⟩,
        ⟨⟨false,110822407476⟩,⟨false,111136834722⟩⟩,
        ⟨⟨true,12180762149⟩,⟨true,12136032935⟩⟩, ⟨⟨false,1336067542⟩,⟨false,1342134986⟩⟩,
        ⟨⟨true,148628560⟩,⟨true,147829584⟩⟩, ⟨⟨false,16434265⟩,⟨false,16537461⟩⟩,
        ⟨⟨true,1848320⟩,⟨true,1835115⟩⟩, ⟨⟨false,205743⟩,⟨false,207469⟩⟩,
        ⟨⟨true,23414⟩,⟨true,23122⟩⟩, ⟨⟨false,2565⟩,⟨false,2692⟩⟩, ⟨⟨true,353⟩,⟨true,243⟩⟩], [
        ⟨⟨false,9454783439494⟩,⟨false,9465677271088⟩⟩,
        ⟨⟨true,1025774152062⟩,⟨true,1023739919678⟩⟩,
        ⟨⟨false,111493548834⟩,⟨false,111808921917⟩⟩,
        ⟨⟨true,12255191726⟩,⟨true,12210293430⟩⟩, ⟨⟨false,1344323313⟩,⟨false,1350416779⟩⟩,
        ⟨⟨true,149554193⟩,⟨true,148751491⟩⟩, ⟨⟨false,16537638⟩,⟨false,16641349⟩⟩,
        ⟨⟨true,1860025⟩,⟨true,1846752⟩⟩, ⟨⟨false,207054⟩,⟨false,208790⟩⟩,
        ⟨⟨true,23565⟩,⟨true,23270⟩⟩, ⟨⟨false,2583⟩,⟨false,2711⟩⟩, ⟨⟨true,354⟩,⟨true,245⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11714211946715⟩,⟨false,11727167437467⟩⟩, [
        ⟨⟨false,11650450097767⟩,⟨false,11663429123577⟩⟩,
        ⟨⟨true,1210376018122⟩,⟨true,1207983177280⟩⟩,
        ⟨⟨false,126954886229⟩,⟨false,127316144023⟩⟩,
        ⟨⟨true,13556831107⟩,⟨true,13506725099⟩⟩, ⟨⟨false,1452808949⟩,⟨false,1459455603⟩⟩,
        ⟨⟨true,158654856⟩,⟨true,157795857⟩⟩, ⟨⟨false,17287036⟩,⟨false,17396315⟩⟩,
        ⟨⟨true,1922072⟩,⟨true,1908231⟩⟩, ⟨⟨false,212009⟩,⟨false,213834⟩⟩,
        ⟨⟨true,23987⟩,⟨true,23638⟩⟩, ⟨⟨false,2586⟩,⟨false,2766⟩⟩, ⟨⟨true,385⟩,⟨true,227⟩⟩], [
        ⟨⟨false,11714211946715⟩,⟨false,11727167437467⟩⟩,
        ⟨⟨true,1217163461642⟩,⟨true,1214767127839⟩⟩,
        ⟨⟨false,127684613253⟩,⟨false,128046890489⟩⟩,
        ⟨⟨true,13636273781⟩,⟨true,13585987132⟩⟩, ⟨⟨false,1461492689⟩,⟨false,1468166816⟩⟩,
        ⟨⟨true,159617356⟩,⟨true,158754472⟩⟩, ⟨⟨false,17393564⟩,⟨false,17503376⟩⟩,
        ⟨⟨true,1934050⟩,⟨true,1920140⟩⟩, ⟨⟨false,213343⟩,⟨false,215180⟩⟩,
        ⟨⟨true,24139⟩,⟨true,23788⟩⟩, ⟨⟨false,2604⟩,⟨false,2785⟩⟩, ⟨⟨true,386⟩,⟨true,229⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13103492065900⟩,⟨false,13117509140624⟩⟩, [
        ⟨⟨false,13036337093478⟩,⟨false,13050381741604⟩⟩,
        ⟨⟨true,1307196961082⟩,⟨true,1304619938133⟩⟩,
        ⟨⟨false,133718319885⟩,⟨false,134100333094⟩⟩,
        ⟨⟨true,14033934815⟩,⟨true,13981805987⟩⟩, ⟨⟨false,1486297982⟩,⟨false,1493127963⟩⟩,
        ⟨⟨true,161039576⟩,⟨true,160164638⟩⟩, ⟨⟨false,17455127⟩,⟨false,17565784⟩⟩,
        ⟨⟨true,1934169⟩,⟨true,1920183⟩⟩, ⟨⟨false,212839⟩,⟨false,214720⟩⟩,
        ⟨⟨true,24074⟩,⟨true,23674⟩⟩, ⟨⟨false,2570⟩,⟨false,2798⟩⟩, ⟨⟨true,417⟩,⟨true,211⟩⟩], [
        ⟨⟨false,13103492065900⟩,⟨false,13117509140624⟩⟩,
        ⟨⟨true,1314222747706⟩,⟨true,1311642231691⟩⟩,
        ⟨⟨false,134464848105⟩,⟨false,134847901192⟩⟩,
        ⟨⟨true,14114568823⟩,⟨true,14062256431⟩⟩, ⟨⟨false,1495066060⟩,⟨false,1501923830⟩⟩,
        ⟨⟨true,162008110⟩,⟨true,161129254⟩⟩, ⟨⟨false,17562083⟩,⟨false,17673276⟩⟩,
        ⟨⟨true,1946178⟩,⟨true,1932121⟩⟩, ⟨⟨false,214177⟩,⟨false,216067⟩⟩,
        ⟨⟨true,24226⟩,⟨true,23826⟩⟩, ⟨⟨false,2588⟩,⟨false,2817⟩⟩, ⟨⟨true,418⟩,⟨true,213⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13949929967034⟩,⟨false,13964468327616⟩⟩, [
        ⟨⟨false,13881492800551⟩,⟨false,13896060924231⟩⟩,
        ⟨⟨true,1353625686897⟩,⟨true,1350956195766⟩⟩,
        ⟨⟨false,136274175736⟩,⟨false,136664906704⟩⟩,
        ⟨⟨true,14176432435⟩,⟨true,14123613569⟩⟩, ⟨⟨false,1494210456⟩,⟨false,1501090802⟩⟩,
        ⟨⟨true,161486980⟩,⟨true,160608503⟩⟩, ⟨⟨false,17480140⟩,⟨false,17591067⟩⟩,
        ⟨⟨true,1935625⟩,⟨true,1921577⟩⟩, ⟨⟨false,212895⟩,⟨false,214829⟩⟩,
        ⟨⟨true,24106⟩,⟨true,23658⟩⟩, ⟨⟨false,2554⟩,⟨false,2830⟩⟩, ⟨⟨true,449⟩,⟨true,195⟩⟩], [
        ⟨⟨false,13949929967034⟩,⟨false,13964468327616⟩⟩,
        ⟨⟨true,1360722596675⟩,⟨true,1358049629909⟩⟩,
        ⟨⟨false,137024673421⟩,⟨false,137416449253⟩⟩,
        ⟨⟨true,14257289748⟩,⟨true,14204286698⟩⟩, ⟨⟨false,1502991093⟩,⟨false,1509899278⟩⟩,
        ⟨⟨true,162456231⟩,⟨true,161573833⟩⟩, ⟨⟨false,17587135⟩,⟨false,17698601⟩⟩,
        ⟨⟨true,1947637⟩,⟨true,1933518⟩⟩, ⟨⟨false,214233⟩,⟨false,216176⟩⟩,
        ⟨⟨true,24258⟩,⟨true,23810⟩⟩, ⟨⟨false,2572⟩,⟨false,2849⟩⟩, ⟨⟨true,450⟩,⟨true,197⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14460922371453⟩,⟨false,14475699707238⟩⟩, [
        ⟨⟨false,14392073855748⟩,⟨false,14406881977471⟩⟩,
        ⟨⟨true,1374010847247⟩,⟨true,1371295247132⟩⟩,
        ⟨⟨false,137093814806⟩,⟨false,137487929640⟩⟩,
        ⟨⟨true,14210029054⟩,⟨true,14157007947⟩⟩, ⟨⟨false,1495585041⟩,⟨false,1502476483⟩⟩,
        ⟨⟨true,161544695⟩,⟨true,160665608⟩⟩, ⟨⟨false,17482515⟩,⟨false,17593512⟩⟩,
        ⟨⟨true,1935752⟩,⟨true,1921655⟩⟩, ⟨⟨false,212879⟩,⟨false,214861⟩⟩,
        ⟨⟨true,24138⟩,⟨true,23642⟩⟩, ⟨⟨false,2538⟩,⟨false,2862⟩⟩, ⟨⟨true,481⟩,⟨true,179⟩⟩], [
        ⟨⟨false,14460922371453⟩,⟨false,14475699707238⟩⟩,
        ⟨⟨true,1381124507463⟩,⟨true,1378405440580⟩⟩,
        ⟨⟨false,137845002341⟩,⟨false,138240163071⟩⟩,
        ⟨⟨true,14290915137⟩,⟨true,14237709745⟩⟩, ⟨⟨false,1504366880⟩,⟨false,1511286169⟩⟩,
        ⟨⟨true,162513998⟩,⟨true,161630989⟩⟩, ⟨⟨false,17589511⟩,⟨false,17701049⟩⟩,
        ⟨⟨true,1947764⟩,⟨true,1933596⟩⟩, ⟨⟨false,214217⟩,⟨false,216208⟩⟩,
        ⟨⟨true,24290⟩,⟨true,23794⟩⟩, ⟨⟨false,2556⟩,⟨false,2881⟩⟩, ⟨⟨true,482⟩,⟨true,181⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14766588874637⟩,⟨false,14781463888125⟩⟩, [
        ⟨⟨false,14697643364057⟩,⟨false,14712549545703⟩⟩,
        ⟨⟨true,1381599174097⟩,⟨true,1378860466453⟩⟩,
        ⟨⟨false,137286819230⟩,⟨false,137682072336⟩⟩,
        ⟨⟨true,14215130199⟩,⟨true,14162064286⟩⟩, ⟨⟨false,1495720559⟩,⟨false,1502613649⟩⟩,
        ⟨⟨true,161548474⟩,⟨true,160669295⟩⟩, ⟨⟨false,17482594⟩,⟨false,17593642⟩⟩,
        ⟨⟨true,1935784⟩,⟨true,1921639⟩⟩, ⟨⟨false,212863⟩,⟨false,214893⟩⟩,
        ⟨⟨true,24170⟩,⟨true,23626⟩⟩, ⟨⟨false,2522⟩,⟨false,2894⟩⟩, ⟨⟨true,513⟩,⟨true,163⟩⟩], [
        ⟨⟨false,14766588874637⟩,⟨false,14781463888125⟩⟩,
        ⟨⟨true,1388715373076⟩,⟨true,1385973200778⟩⟩,
        ⟨⟨false,138038074866⟩,⟨false,138434374030⟩⟩,
        ⟨⟨true,14296018153⟩,⟨true,14242767944⟩⟩, ⟨⟨false,1504502447⟩,⟨false,1511423389⟩⟩,
        ⟨⟨true,162517779⟩,⟨true,161634677⟩⟩, ⟨⟨false,17589590⟩,⟨false,17701179⟩⟩,
        ⟨⟨true,1947796⟩,⟨true,1933580⟩⟩, ⟨⟨false,214201⟩,⟨false,216240⟩⟩,
        ⟨⟨true,24322⟩,⟨true,23778⟩⟩, ⟨⟨false,2540⟩,⟨false,2913⟩⟩, ⟨⟨true,514⟩,⟨true,165⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14947762640746⟩,⟨false,14962668729387⟩⟩, [
        ⟨⟨false,14878806978377⟩,⟨false,14893744313977⟩⟩,
        ⟨⟨true,1383349126793⟩,⟨true,1380598574224⟩⟩,
        ⟨⟨false,137306915009⟩,⟨false,137702424433⟩⟩,
        ⟨⟨true,14215390678⟩,⟨true,14162319900⟩⟩, ⟨⟨false,1495723975⟩,⟨false,1502617191⟩⟩,
        ⟨⟨true,161548550⟩,⟨true,160669322⟩⟩, ⟨⟨false,17482578⟩,⟨false,17593674⟩⟩,
        ⟨⟨true,1935816⟩,⟨true,1921623⟩⟩, ⟨⟨false,212847⟩,⟨false,214925⟩⟩,
        ⟨⟨true,24202⟩,⟨true,23610⟩⟩, ⟨⟨false,2506⟩,⟨false,2926⟩⟩, ⟨⟨true,545⟩,⟨true,147⟩⟩], [
        ⟨⟨false,14947762640746⟩,⟨false,14962668729387⟩⟩,
        ⟨⟨true,1390465454777⟩,⟨true,1387711437597⟩⟩,
        ⟨⟨false,138058172373⟩,⟨false,138454727879⟩⟩,
        ⟨⟨true,14296278657⟩,⟨true,14243023582⟩⟩, ⟨⟨false,1504505863⟩,⟨false,1511426931⟩⟩,
        ⟨⟨true,162517855⟩,⟨true,161634704⟩⟩, ⟨⟨false,17589574⟩,⟨false,17701211⟩⟩,
        ⟨⟨true,1947828⟩,⟨true,1933564⟩⟩, ⟨⟨false,214185⟩,⟨false,216272⟩⟩,
        ⟨⟨true,24354⟩,⟨true,23762⟩⟩, ⟨⟨false,2524⟩,⟨false,2945⟩⟩, ⟨⟨true,546⟩,⟨true,149⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15054158995406⟩,⟨false,15069082332820⟩⟩, [
        ⟨⟨false,14985200614046⟩,⟨false,15000155229556⟩⟩,
        ⟨⟨true,1382753941259⟩,⟨true,1379996644354⟩⟩,
        ⟨⟨false,137312279724⟩,⟨false,137707873146⟩⟩,
        ⟨⟨true,14215336248⟩,⟨true,14162264233⟩⟩, ⟨⟨false,1495724550⟩,⟨false,1502617826⟩⟩,
        ⟨⟨true,161548563⟩,⟨true,160669287⟩⟩, ⟨⟨false,17482562⟩,⟨false,17593706⟩⟩,
        ⟨⟨true,1935833⟩,⟨true,1921592⟩⟩, ⟨⟨false,212831⟩,⟨false,214957⟩⟩,
        ⟨⟨true,24219⟩,⟨true,23579⟩⟩, ⟨⟨false,2490⟩,⟨false,2958⟩⟩, ⟨⟨true,562⟩,⟨true,116⟩⟩], [
        ⟨⟨false,15054158995406⟩,⟨false,15069082332820⟩⟩,
        ⟨⟨true,1389870241588⟩,⟨true,1387109480335⟩⟩,
        ⟨⟨false,138063537391⟩,⟨false,138460176892⟩⟩,
        ⟨⟨true,14296224222⟩,⟨true,14242967912⟩⟩, ⟨⟨false,1504506438⟩,⟨false,1511427566⟩⟩,
        ⟨⟨true,162517868⟩,⟨true,161634669⟩⟩, ⟨⟨false,17589558⟩,⟨false,17701243⟩⟩,
        ⟨⟨true,1947845⟩,⟨true,1933533⟩⟩, ⟨⟨false,214169⟩,⟨false,216304⟩⟩,
        ⟨⟨true,24371⟩,⟨true,23731⟩⟩, ⟨⟨false,2508⟩,⟨false,2977⟩⟩, ⟨⟨true,563⟩,⟨true,118⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15116065418296⟩,⟨false,15131008629756⟩⟩, [
        ⟨⟨false,15047092795943⟩,⟨false,15062067364127⟩⟩,
        ⟨⟨true,1381458524766⟩,⟨true,1378696863591⟩⟩,
        ⟨⟨false,137340593587⟩,⟨false,137736358423⟩⟩,
        ⟨⟨true,14214692529⟩,⟨true,14161614745⟩⟩, ⟨⟨false,1495739683⟩,⟨false,1502633176⟩⟩,
        ⟨⟨true,161548219⟩,⟨true,160668888⟩⟩, ⟨⟨false,17482550⟩,⟨false,17593742⟩⟩,
        ⟨⟨true,1935849⟩,⟨true,1921560⟩⟩, ⟨⟨false,212815⟩,⟨false,214989⟩⟩,
        ⟨⟨true,24235⟩,⟨true,23547⟩⟩, ⟨⟨false,2474⟩,⟨false,2990⟩⟩, ⟨⟨true,578⟩,⟨true,84⟩⟩], [
        ⟨⟨false,15116065418296⟩,⟨false,15131008629756⟩⟩,
        ⟨⟨true,1388574501288⟩,⟨true,1385809376693⟩⟩,
        ⟨⟨false,138091858874⟩,⟨false,138488669789⟩⟩,
        ⟨⟨true,14295580318⟩,⟨true,14242318240⟩⟩, ⟨⟨false,1504521578⟩,⟨false,1511442917⟩⟩,
        ⟨⟨true,162517524⟩,⟨true,161634270⟩⟩, ⟨⟨false,17589546⟩,⟨false,17701279⟩⟩,
        ⟨⟨true,1947861⟩,⟨true,1933501⟩⟩, ⟨⟨false,214153⟩,⟨false,216336⟩⟩,
        ⟨⟨true,24387⟩,⟨true,23699⟩⟩, ⟨⟨false,2492⟩,⟨false,3009⟩⟩, ⟨⟨true,579⟩,⟨true,86⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15151756337385⟩,⟨false,15166716845132⟩⟩, [
        ⟨⟨false,15082759705191⟩,⟨false,15097751648374⟩⟩,
        ⟨⟨true,1380161997016⟩,⟨true,1377397393369⟩⟩,
        ⟨⟨false,137388419701⟩,⟨false,137784380223⟩⟩,
        ⟨⟨true,14212902672⟩,⟨true,14159814490⟩⟩, ⟨⟨false,1495807579⟩,⟨false,1502701628⟩⟩,
        ⟨⟨true,161545633⟩,⟨true,160666230⟩⟩, ⟨⟨false,17482628⟩,⟨false,17593868⟩⟩,
        ⟨⟨true,1935865⟩,⟨true,1921528⟩⟩, ⟨⟨false,212799⟩,⟨false,215021⟩⟩,
        ⟨⟨true,24251⟩,⟨true,23515⟩⟩, ⟨⟨false,2458⟩,⟨false,3022⟩⟩, ⟨⟨true,594⟩,⟨true,52⟩⟩], [
        ⟨⟨false,15151756337385⟩,⟨false,15166716845132⟩⟩,
        ⟨⟨true,1387277075063⟩,⟨true,1384509009240⟩⟩,
        ⟨⟨false,138139719085⟩,⟨false,138536725694⟩⟩,
        ⟨⟨true,14293789152⟩,⟨true,14240516670⟩⟩, ⟨⟨false,1504589525⟩,⟨false,1511511420⟩⟩,
        ⟨⟨true,162514935⟩,⟨true,161631608⟩⟩, ⟨⟨false,17589624⟩,⟨false,17701405⟩⟩,
        ⟨⟨true,1947877⟩,⟨true,1933469⟩⟩, ⟨⟨false,214137⟩,⟨false,216368⟩⟩,
        ⟨⟨true,24403⟩,⟨true,23667⟩⟩, ⟨⟨false,2476⟩,⟨false,3041⟩⟩, ⟨⟨true,595⟩,⟨true,54⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15172145191191⟩,⟨false,15187119009982⟩⟩, [
        ⟨⟨false,15103120888585⟩,⟨false,15118126203228⟩⟩,
        ⟨⟨true,1379106151203⟩,⟨true,1376339517718⟩⟩,
        ⟨⟨false,137443570108⟩,⟨false,137839713558⟩⟩,
        ⟨⟨true,14210000846⟩,⟨true,14156899149⟩⟩, ⟨⟨false,1495961349⟩,⟨false,1502856350⟩⟩,
        ⟨⟨true,161537448⟩,⟨true,160657937⟩⟩, ⟨⟨false,17483045⟩,⟨false,17594337⟩⟩,
        ⟨⟨true,1935866⟩,⟨true,1921481⟩⟩, ⟨⟨false,212783⟩,⟨false,215053⟩⟩,
        ⟨⟨true,24267⟩,⟨true,23483⟩⟩, ⟨⟨false,2442⟩,⟨false,3054⟩⟩, ⟨⟨true,610⟩,⟨true,20⟩⟩], [
        ⟨⟨false,15172145191191⟩,⟨false,15187119009982⟩⟩,
        ⟨⟨true,1386219773382⟩,⟨true,1383449678821⟩⟩,
        ⟨⟨false,138194946651⟩,⟨false,138592136227⟩⟩,
        ⟨⟨true,14290883205⟩,⟨true,14237597204⟩⟩, ⟨⟨false,1504743515⟩,⟨false,1511666366⟩⟩,
        ⟨⟨true,162506737⟩,⟨true,161623306⟩⟩, ⟨⟨false,17590041⟩,⟨false,17701874⟩⟩,
        ⟨⟨true,1947878⟩,⟨true,1933421⟩⟩, ⟨⟨false,214121⟩,⟨false,216400⟩⟩,
        ⟨⟨true,24419⟩,⟨true,23635⟩⟩, ⟨⟨false,2460⟩,⟨false,3073⟩⟩, ⟨⟨true,611⟩,⟨true,22⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15183686124962⟩,⟨false,15198669473957⟩⟩, [
        ⟨⟨false,15114635432334⟩,⟨false,15129650316503⟩⟩,
        ⟨⟨true,1378329577619⟩,⟨true,1375561510230⟩⟩,
        ⟨⟨false,137496171705⟩,⟨false,137892470799⟩⟩,
        ⟨⟨true,14206422225⟩,⟨true,14153305935⟩⟩, ⟨⟨false,1496205865⟩,⟨false,1503102157⟩⟩,
        ⟨⟨true,161520690⟩,⟨true,160641029⟩⟩, ⟨⟨false,17484180⟩,⟨false,17595526⟩⟩,
        ⟨⟨true,1935809⟩,⟨true,1921376⟩⟩, ⟨⟨false,212767⟩,⟨false,215085⟩⟩,
        ⟨⟨true,24283⟩,⟨true,23451⟩⟩, ⟨⟨false,2426⟩,⟨false,3086⟩⟩, ⟨⟨true,626⟩,⟨false,12⟩⟩], [
        ⟨⟨false,15183686124962⟩,⟨false,15198669473957⟩⟩,
        ⟨⟨true,1385441404363⟩,⟨true,1382669876643⟩⟩,
        ⟨⟨false,138247670928⟩,⟨false,138645016240⟩⟩,
        ⟨⟨true,14287296165⟩,⟨true,14233995553⟩⟩, ⟨⟨false,1504988609⟩,⟨false,1511912754⟩⟩,
        ⟨⟨true,162489940⟩,⟨true,161606357⟩⟩, ⟨⟨false,17591176⟩,⟨false,17703066⟩⟩,
        ⟨⟨true,1947821⟩,⟨true,1933316⟩⟩, ⟨⟨false,214105⟩,⟨false,216432⟩⟩,
        ⟨⟨true,24435⟩,⟨true,23603⟩⟩, ⟨⟨false,2444⟩,⟨false,3105⟩⟩, ⟨⟨true,627⟩,⟨false,10⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15190159073298⟩,⟨false,15205148916999⟩⟩, [
        ⟨⟨false,15121085955948⟩,⟨false,15136107356791⟩⟩,
        ⟨⟨true,1377793463083⟩,⟨true,1375024387663⟩⟩,
        ⟨⟨false,137540858175⟩,⟨false,137937282201⟩⟩,
        ⟨⟨true,14202686705⟩,⟨true,14149556345⟩⟩, ⟨⟨false,1496519037⟩,⟨false,1503416830⟩⟩,
        ⟨⟨true,161494379⟩,⟨true,160614521⟩⟩, ⟨⟨false,17486377⟩,⟨false,17597785⟩⟩,
        ⟨⟨true,1935646⟩,⟨true,1921163⟩⟩, ⟨⟨false,212759⟩,⟨false,215125⟩⟩,
        ⟨⟨true,24299⟩,⟨true,23419⟩⟩, ⟨⟨false,2410⟩,⟨false,3118⟩⟩, ⟨⟨true,642⟩,⟨false,44⟩⟩], [
        ⟨⟨false,15190159073298⟩,⟨false,15205148916999⟩⟩,
        ⟨⟨true,1384903415187⟩,⟨true,1382130879557⟩⟩,
        ⟨⟨false,138292514565⟩,⟨false,138689984954⟩⟩,
        ⟨⟨true,14283547428⟩,⟨true,14230232721⟩⟩, ⟨⟨false,1505302896⟩,⟨false,1512228542⟩⟩,
        ⟨⟨true,162463535⟩,⟨true,161579756⟩⟩, ⟨⟨false,17593382⟩,⟨false,17705334⟩⟩,
        ⟨⟨true,1947657⟩,⟨true,1933103⟩⟩, ⟨⟨false,214097⟩,⟨false,216472⟩⟩,
        ⟨⟨true,24451⟩,⟨true,23571⟩⟩, ⟨⟨false,2428⟩,⟨false,3137⟩⟩, ⟨⟨true,643⟩,⟨false,42⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15193756371048⟩,⟨false,15208750479789⟩⟩, [
        ⟨⟨false,15124665651298⟩,⟨false,15139691327252⟩⟩,
        ⟨⟨true,1377439566760⟩,⟨true,1374669795109⟩⟩,
        ⟨⟨false,137575917703⟩,⟨false,137972438410⟩⟩,
        ⟨⟨true,14199206314⟩,⟨true,14146063371⟩⟩, ⟨⟨false,1496865250⟩,⟨false,1503764615⟩⟩,
        ⟨⟨true,161459890⟩,⟨true,160579800⟩⟩, ⟨⟨false,17489801⟩,⟨false,17601278⟩⟩,
        ⟨⟨true,1935325⟩,⟨true,1920792⟩⟩, ⟨⟨false,212769⟩,⟨false,215183⟩⟩,
        ⟨⟨true,24315⟩,⟨true,23387⟩⟩, ⟨⟨false,2394⟩,⟨false,3150⟩⟩, ⟨⟨true,658⟩,⟨false,76⟩⟩], [
        ⟨⟨false,15193756371048⟩,⟨false,15208750479789⟩⟩,
        ⟨⟨true,1384547771396⟩,⟨true,1381774539128⟩⟩,
        ⟨⟨false,138327747932⟩,⟨false,138725315188⟩⟩,
        ⟨⟨true,14280049708⟩,⟨true,14226722383⟩⟩, ⟨⟨false,1505650840⟩,⟨false,1512578063⟩⟩,
        ⟨⟨true,162428869⟩,⟨true,161544864⟩⟩, ⟨⟨false,17596822⟩,⟨false,17708843⟩⟩,
        ⟨⟨true,1947334⟩,⟨true,1932729⟩⟩, ⟨⟨false,214107⟩,⟨false,216530⟩⟩,
        ⟨⟨true,24467⟩,⟨true,23539⟩⟩, ⟨⟨false,2412⟩,⟨false,3169⟩⟩, ⟨⟨true,659⟩,⟨false,74⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15195737276208⟩,⟨false,15210734103868⟩⟩, [
        ⟨⟨false,15126633530327⟩,⟨false,15141661928095⟩⟩,
        ⟨⟨true,1377213864717⟩,⟨true,1374443622077⟩⟩,
        ⟨⟨false,137601844439⟩,⟨false,137998437844⟩⟩,
        ⟨⟨true,14196223458⟩,⟨true,14143069894⟩⟩, ⟨⟨false,1497208948⟩,⟨false,1504109832⟩⟩,
        ⟨⟨true,161420244⟩,⟨true,160539909⟩⟩, ⟨⟨false,17494363⟩,⟨false,17605914⟩⟩,
        ⟨⟨true,1934818⟩,⟨true,1920233⟩⟩, ⟨⟨false,212807⟩,⟨false,215270⟩⟩,
        ⟨⟨true,24331⟩,⟨true,23355⟩⟩, ⟨⟨false,2378⟩,⟨false,3182⟩⟩, ⟨⟨true,674⟩,⟨false,108⟩⟩], [
        ⟨⟨false,15195737276208⟩,⟨false,15210734103868⟩⟩,
        ⟨⟨true,1384320570666⟩,⟨true,1381546866656⟩⟩,
        ⟨⟨false,138353847365⟩,⟨false,138751487532⟩⟩,
        ⟨⟨true,14277046921⟩,⟨true,14223708930⟩⟩, ⟨⟨false,1505996841⟩,⟨false,1512925590⟩⟩,
        ⟨⟨true,162388957⟩,⟨true,161504703⟩⟩, ⟨⟨false,17601415⟩,⟨false,17713510⟩⟩,
        ⟨⟨true,1946822⟩,⟨true,1932167⟩⟩, ⟨⟨false,214146⟩,⟨false,216617⟩⟩,
        ⟨⟨true,24483⟩,⟨true,23507⟩⟩, ⟨⟨false,2396⟩,⟨false,3201⟩⟩, ⟨⟨true,675⟩,⟨false,106⟩⟩,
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
        (hz : (⟨⟨true,1089694559671⟩,⟨true,1079877491566⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1089694559671⟩,⟨true,1079877491566⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z0B1
