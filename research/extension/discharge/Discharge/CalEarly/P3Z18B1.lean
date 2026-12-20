import Discharge.CalEarly.P3Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z18B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z18D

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

private def midA : Iv := ⟨⟨false,22409931966409⟩,⟨false,22411971222042⟩⟩
private def halfA : Iv := ⟨⟨false,4006585092939⟩,⟨false,4006648457081⟩⟩
private def midB : Iv := ⟨⟨false,30594286143882⟩,⟨false,30595337453769⟩⟩
private def halfB : Iv := ⟨⟨false,4176717774647⟩,⟨false,4177769084534⟩⟩
private def midDiff : Iv := ⟨⟨true,8184354177475⟩,⟨true,8183366231725⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133616404395⟩,⟨true,4133564167352⟩⟩,
    ⟨⟨false,131924104659⟩,⟨false,131925033016⟩⟩, ⟨⟨false,1167497686⟩,⟨false,1167588600⟩⟩,
    ⟨⟨true,13628807⟩,⟨true,13628674⟩⟩, ⟨⟨true,1036170⟩,⟨true,1036078⟩⟩,
    ⟨⟨false,10992⟩,⟨false,10996⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133561232380⟩,⟨false,4133619375309⟩⟩,
    ⟨⟨false,132934685725⟩,⟨false,132970711620⟩⟩, ⟨⟨false,1476611854⟩,⟨false,1477284567⟩⟩,
    ⟨⟨true,12821124⟩,⟨true,12808276⟩⟩, ⟨⟨true,1346494⟩,⟨true,1345205⟩⟩,
    ⟨⟨false,6076⟩,⟨false,6100⟩⟩, ⟨⟨false,2104⟩,⟨false,2111⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1769592014263⟩,⟨false,1770171236790⟩⟩, [
        ⟨⟨false,1758495172653⟩,⟨false,1759079616683⟩⟩,
        ⟨⟨true,197176644024⟩,⟨true,197020847814⟩⟩,
        ⟨⟨false,22104476055⟩,⟨false,22132313626⟩⟩, ⟨⟨true,2487680850⟩,⟨true,2483364092⟩⟩,
        ⟨⟨false,279374561⟩,⟨false,279996912⟩⟩, ⟨⟨true,31557021⟩,⟨true,31471161⟩⟩,
        ⟨⟨false,3549840⟩,⟨false,3561373⟩⟩, ⟨⟨true,402459⟩,⟨true,400917⟩⟩,
        ⟨⟨false,45325⟩,⟨false,45551⟩⟩, ⟨⟨true,5180⟩,⟨true,5112⟩⟩,
        ⟨⟨false,557⟩,⟨false,609⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1769592014263⟩,⟨false,1770171236790⟩⟩,
        ⟨⟨true,198423357924⟩,⟨true,198267550877⟩⟩,
        ⟨⟨false,22244729325⟩,⟨false,22272636752⟩⟩, ⟨⟨true,2503496086⟩,⟨true,2499163563⟩⟩,
        ⟨⟨false,281156712⟩,⟨false,281781748⟩⟩, ⟨⟨true,31758718⟩,⟨true,31672442⟩⟩,
        ⟨⟨false,3572606⟩,⟨false,3584190⟩⟩, ⟨⟨true,405043⟩,⟨true,403499⟩⟩,
        ⟨⟨false,45615⟩,⟨false,45845⟩⟩, ⟨⟨true,5216⟩,⟨true,5145⟩⟩,
        ⟨⟨false,559⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3063550810822⟩,⟨false,3064504480309⟩⟩, [
        ⟨⟨false,3046297464558⟩,⟨false,3047260177015⟩⟩,
        ⟨⟨true,322874704620⟩,⟨true,322615937104⟩⟩,
        ⟨⟨false,34375795467⟩,⟨false,34420313934⟩⟩, ⟨⟨true,3691126516⟩,⟨true,3684512803⟩⟩,
        ⟨⟨false,397156679⟩,⟨false,398071020⟩⟩, ⟨⟨true,43162285⟩,⟨true,43040996⟩⟩,
        ⟨⟨false,4688315⟩,⟨false,4704037⟩⟩, ⟨⟨true,515175⟩,⟨true,513119⟩⟩,
        ⟨⟨false,56384⟩,⟨false,56705⟩⟩, ⟨⟨true,6306⟩,⟨true,6183⟩⟩,
        ⟨⟨false,640⟩,⟨false,744⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3063550810822⟩,⟨false,3064504480309⟩⟩,
        ⟨⟨true,324723997504⟩,⟨true,324465259495⟩⟩,
        ⟨⟨false,34575140786⟩,⟨false,34619758654⟩⟩, ⟨⟨true,3712752736⟩,⟨true,3706116989⟩⟩,
        ⟨⟨false,399510029⟩,⟨false,400428012⟩⟩, ⟨⟨true,43420410⟩,⟨true,43298582⟩⟩,
        ⟨⟨false,4716642⟩,⟨false,4732430⟩⟩, ⟨⟨true,518310⟩,⟨true,516251⟩⟩,
        ⟨⟨false,56731⟩,⟨false,57055⟩⟩, ⟨⟨true,6346⟩,⟨true,6221⟩⟩,
        ⟨⟨false,643⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4001903083813⟩,⟨false,4003092738203⟩⟩, [
        ⟨⟨false,3981415423838⟩,⟨false,3982616741355⟩⟩,
        ⟨⟨true,400505402125⟩,⟨true,400178888845⟩⟩,
        ⟨⟨false,40825670956⟩,⟨false,40879927579⟩⟩, ⟨⟨true,4229993354⟩,⟨true,4222215758⟩⟩,
        ⟨⟨false,442094240⟩,⟨false,443136130⟩⟩, ⟨⟨true,46940305⟩,⟨true,46805693⟩⟩,
        ⟨⟨false,5004446⟩,⟨false,5021537⟩⟩, ⟨⟨true,541933⟩,⟨true,539712⟩⟩,
        ⟨⟨false,58605⟩,⟨false,58986⟩⟩, ⟨⟨true,6521⟩,⟨true,6347⟩⟩,
        ⟨⟨false,632⟩,⟨false,784⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4001903083813⟩,⟨false,4003092738203⟩⟩,
        ⟨⟨true,402624288616⟩,⟨true,402297846230⟩⟩,
        ⟨⟨false,41047550706⟩,⟨false,41101918465⟩⟩, ⟨⟨true,4253509736⟩,⟨true,4245707817⟩⟩,
        ⟨⟨false,444606126⟩,⟨false,445651963⟩⟩, ⟨⟨true,47211810⟩,⟨true,47076625⟩⟩,
        ⟨⟨false,5033899⟩,⟨false,5051060⟩⟩, ⟨⟨true,545164⟩,⟨true,542940⟩⟩,
        ⟨⟨false,58960⟩,⟨false,59343⟩⟩, ⟨⟨true,6561⟩,⟨true,6386⟩⟩,
        ⟨⟨false,635⟩,⟨false,791⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4676756635656⟩,⟨false,4678090467871⟩⟩, [
        ⟨⟨false,4654688837679⟩,⟨false,4656036014544⟩⟩,
        ⟨⟨true,446530022457⟩,⟨true,446159012589⟩⟩,
        ⟨⟨false,43977761970⟩,⟨false,44037518285⟩⟩, ⟨⟨true,4447439510⟩,⟨true,4439109246⟩⟩,
        ⟨⟨false,457073000⟩,⟨false,458165519⟩⟩, ⟨⟨true,47982832⟩,⟨true,47843790⟩⟩,
        ⟨⟨false,5076624⟩,⟨false,5094117⟩⟩, ⟨⟨true,547024⟩,⟨true,544727⟩⟩,
        ⟨⟨false,58932⟩,⟨false,59365⟩⟩, ⟨⟨true,6570⟩,⟨true,6348⟩⟩,
        ⟨⟨false,616⟩,⟨false,816⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4676756635656⟩,⟨false,4678090467871⟩⟩,
        ⟨⟨true,448757609990⟩,⟨true,448386698902⟩⟩,
        ⟨⟨false,44207150638⟩,⟨false,44267022421⟩⟩, ⟨⟨true,4471477048⟩,⟨true,4463121720⟩⟩,
        ⟨⟨false,459621080⟩,⟨false,460717625⟩⟩, ⟨⟨true,48256871⟩,⟨true,48117251⟩⟩,
        ⟨⟨false,5106252⟩,⟨false,5123817⟩⟩, ⟨⟨true,550266⟩,⟨true,547968⟩⟩,
        ⟨⟨false,59288⟩,⟨false,59722⟩⟩, ⟨⟨true,6610⟩,⟨true,6387⟩⟩,
        ⟨⟨false,619⟩,⟨false,823⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5158095944125⟩,⟨false,5159514417061⟩⟩, [
        ⟨⟨false,5135332334586⟩,⟨false,5136765148828⟩⟩,
        ⟨⟨true,472309043067⟩,⟨true,471908785012⟩⟩,
        ⟨⟨false,45365878426⟩,⟨false,45428596249⟩⟩, ⟨⟨true,4522962647⟩,⟨true,4514393610⟩⟩,
        ⟨⟨false,461179929⟩,⟨false,462289932⟩⟩, ⟨⟨true,48209359⟩,⟨true,48069075⟩⟩,
        ⟨⟨false,5089033⟩,⟨false,5106643⟩⟩, ⟨⟨true,547741⟩,⟨true,545390⟩⟩,
        ⟨⟨false,58946⟩,⟨false,59427⟩⟩, ⟨⟨true,6602⟩,⟨true,6332⟩⟩,
        ⟨⟨false,600⟩,⟨false,848⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5158095944125⟩,⟨false,5159514417061⟩⟩,
        ⟨⟨true,474574353463⟩,⟨true,474174208650⟩⟩,
        ⟨⟨false,45597325764⟩,⟨false,45660160501⟩⟩, ⟨⟨true,4547113326⟩,⟨true,4538519023⟩⟩,
        ⟨⟨false,463734240⟩,⟨false,464848285⟩⟩, ⟨⟨true,48483743⟩,⟨true,48342883⟩⟩,
        ⟨⟨false,5118679⟩,⟨false,5136358⟩⟩, ⟨⟨true,550983⟩,⟨true,548633⟩⟩,
        ⟨⟨false,59302⟩,⟨false,59785⟩⟩, ⟨⟨true,6642⟩,⟨true,6371⟩⟩,
        ⟨⟨false,603⟩,⟨false,855⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5498575692063⟩,⟨false,5500041182527⟩⟩, [
        ⟨⟨false,5475552372828⟩,⟨false,5477032733313⟩⟩,
        ⟨⟨true,485523918667⟩,⟨true,485104358279⟩⟩,
        ⟨⟨false,45883823237⟩,⟨false,45948019084⟩⟩, ⟨⟨true,4543613737⟩,⟨true,4534956003⟩⟩,
        ⟨⟨false,462005003⟩,⟨false,463119857⟩⟩, ⟨⟨true,48243060⟩,⟨true,48102498⟩⟩,
        ⟨⟨false,5090378⟩,⟨false,5108045⟩⟩, ⟨⟨true,547821⟩,⟨true,545421⟩⟩,
        ⟨⟨false,58930⟩,⟨false,59459⟩⟩, ⟨⟨true,6634⟩,⟨true,6316⟩⟩,
        ⟨⟨false,584⟩,⟨false,880⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5498575692063⟩,⟨false,5500041182527⟩⟩,
        ⟨⟨true,487799533814⟩,⟨true,487380092267⟩⟩,
        ⟨⟨false,46115684285⟩,⟨false,46179997468⟩⟩, ⟨⟨true,4567781226⟩,⟨true,4559098179⟩⟩,
        ⟨⟨false,464559998⟩,⟨false,465678898⟩⟩, ⟨⟨true,48517474⟩,⟨true,48376334⟩⟩,
        ⟨⟨false,5120025⟩,⟨false,5137762⟩⟩, ⟨⟨true,551063⟩,⟨true,548664⟩⟩,
        ⟨⟨false,59286⟩,⟨false,59817⟩⟩, ⟨⟨true,6674⟩,⟨true,6355⟩⟩,
        ⟨⟨false,587⟩,⟨false,887⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5737427978222⟩,⟨false,5738917446223⟩⟩, [
        ⟨⟨false,5714333830723⟩,⟨false,5715838398760⟩⟩,
        ⟨⟨true,491250660401⟩,⟨true,490818266990⟩⟩,
        ⟨⟨false,46024907769⟩,⟨false,46089740789⟩⟩, ⟨⟨true,4547220562⟩,⟨true,4538538039⟩⟩,
        ⟨⟨false,462098153⟩,⟨false,463213922⟩⟩, ⟨⟨true,48245584⟩,⟨true,48104950⟩⟩,
        ⟨⟨false,5090421⟩,⟨false,5108136⟩⟩, ⟨⟨true,547853⟩,⟨true,545405⟩⟩,
        ⟨⟨false,58914⟩,⟨false,59491⟩⟩, ⟨⟨true,6666⟩,⟨true,6300⟩⟩,
        ⟨⟨false,568⟩,⟨false,912⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5737427978222⟩,⟨false,5738917446223⟩⟩,
        ⟨⟨true,493528072434⟩,⟨true,493095799130⟩⟩,
        ⟨⟨false,46256815585⟩,⟨false,46321766028⟩⟩, ⟨⟨true,4571389297⟩,⟨true,4562681459⟩⟩,
        ⟨⟨false,464653182⟩,⟨false,465772998⟩⟩, ⟨⟨true,48519999⟩,⟨true,48378788⟩⟩,
        ⟨⟨false,5120068⟩,⟨false,5137853⟩⟩, ⟨⟨true,551095⟩,⟨true,548648⟩⟩,
        ⟨⟨false,59270⟩,⟨false,59849⟩⟩, ⟨⟨true,6706⟩,⟨true,6339⟩⟩,
        ⟨⟨false,571⟩,⟨false,919⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5903602976152⟩,⟨false,5905102867910⟩⟩, [
        ⟨⟨false,5880500489110⟩,⟨false,5882015535122⟩⟩,
        ⟨⟨true,492755803545⟩,⟨true,492314788655⟩⟩,
        ⟨⟨false,46041441889⟩,⟨false,46106455137⟩⟩, ⟨⟨true,4547426103⟩,⟨true,4538740256⟩⟩,
        ⟨⟨false,462100757⟩,⟨false,463216619⟩⟩, ⟨⟨true,48245647⟩,⟨true,48104965⟩⟩,
        ⟨⟨false,5090405⟩,⟨false,5108168⟩⟩, ⟨⟨true,547885⟩,⟨true,545389⟩⟩,
        ⟨⟨false,58898⟩,⟨false,59523⟩⟩, ⟨⟨true,6698⟩,⟨true,6284⟩⟩,
        ⟨⟨false,552⟩,⟨false,944⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5903602976152⟩,⟨false,5905102867910⟩⟩,
        ⟨⟨true,495033317524⟩,⟨true,494592422732⟩⟩,
        ⟨⟨false,46273351023⟩,⟨false,46338481705⟩⟩, ⟨⟨true,4571594856⟩,⟨true,4562883691⟩⟩,
        ⟨⟨false,464655786⟩,⟨false,465775695⟩⟩, ⟨⟨true,48520062⟩,⟨true,48378803⟩⟩,
        ⟨⟨false,5120052⟩,⟨false,5137885⟩⟩, ⟨⟨true,551127⟩,⟨true,548632⟩⟩,
        ⟨⟨false,59254⟩,⟨false,59881⟩⟩, ⟨⟨true,6738⟩,⟨true,6323⟩⟩,
        ⟨⟨false,555⟩,⟨false,951⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6018257721754⟩,⟨false,6019764763579⟩⟩, [
        ⟨⟨false,5995152117857⟩,⟨false,5996674341318⟩⟩,
        ⟨⟨true,492075592426⟩,⟨true,491628699315⟩⟩,
        ⟨⟨false,46047608464⟩,⟨false,46112700900⟩⟩, ⟨⟨true,4547363055⟩,⟨true,4538676006⟩⟩,
        ⟨⟨false,462101428⟩,⟨false,463217354⟩⟩, ⟨⟨true,48245660⟩,⟨true,48104930⟩⟩,
        ⟨⟨false,5090389⟩,⟨false,5108200⟩⟩, ⟨⟨true,547902⟩,⟨true,545358⟩⟩,
        ⟨⟨false,58882⟩,⟨false,59555⟩⟩, ⟨⟨true,6715⟩,⟨true,6253⟩⟩,
        ⟨⟨false,536⟩,⟨false,976⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6018257721754⟩,⟨false,6019764763579⟩⟩,
        ⟨⟨true,494353074445⟩,⟨true,493906301706⟩⟩,
        ⟨⟨false,46279517948⟩,⟨false,46344727816⟩⟩, ⟨⟨true,4571531803⟩,⟨true,4562819437⟩⟩,
        ⟨⟨false,464656457⟩,⟨false,465776430⟩⟩, ⟨⟨true,48520075⟩,⟨true,48378768⟩⟩,
        ⟨⟨false,5120036⟩,⟨false,5137917⟩⟩, ⟨⟨true,551144⟩,⟨true,548601⟩⟩,
        ⟨⟨false,59238⟩,⟨false,59913⟩⟩, ⟨⟨true,6755⟩,⟨true,6292⟩⟩,
        ⟨⟨false,539⟩,⟨false,983⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6096710325666⟩,⟨false,6098225553638⟩⟩, [
        ⟨⟨false,6073586624011⟩,⟨false,6075117111140⟩⟩,
        ⟨⟨true,490429269796⟩,⟨true,489978303529⟩⟩,
        ⟨⟨false,46083640497⟩,⟨false,46148895203⟩⟩, ⟨⟨true,4546544194⟩,⟨true,4537851472⟩⟩,
        ⟨⟨false,462120649⟩,⟨false,463236783⟩⟩, ⟨⟨true,48245218⟩,⟨true,48104437⟩⟩,
        ⟨⟨false,5090379⟩,⟨false,5108238⟩⟩, ⟨⟨true,547918⟩,⟨true,545326⟩⟩,
        ⟨⟨false,58866⟩,⟨false,59587⟩⟩, ⟨⟨true,6731⟩,⟨true,6221⟩⟩,
        ⟨⟨false,520⟩,⟨false,1008⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6096710325666⟩,⟨false,6098225553638⟩⟩,
        ⟨⟨true,492706340389⟩,⟨true,492255495535⟩⟩,
        ⟨⟨false,46315559645⟩,⟨false,46380931778⟩⟩, ⟨⟨true,4570712707⟩,⟨true,4561994667⟩⟩,
        ⟨⟨false,464675684⟩,⟨false,465795866⟩⟩, ⟨⟨true,48519633⟩,⟨true,48378275⟩⟩,
        ⟨⟨false,5120026⟩,⟨false,5137955⟩⟩, ⟨⟨true,551160⟩,⟨true,548569⟩⟩,
        ⟨⟨false,59222⟩,⟨false,59945⟩⟩, ⟨⟨true,6771⟩,⟨true,6260⟩⟩,
        ⟨⟨false,523⟩,⟨false,1015⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6149948210566⟩,⟨false,6151471245279⟩⟩, [
        ⟨⟨false,6126789207483⟩,⟨false,6128327591850⟩⟩,
        ⟨⟨true,488507998428⟩,⟨true,488054172031⟩⟩,
        ⟨⟨false,46154030452⟩,⟨false,46219480589⟩⟩, ⟨⟨true,4543928895⟩,⟨true,4535225516⟩⟩,
        ⟨⟨false,462219107⟩,⟨false,463335826⟩⟩, ⟨⟨true,48241486⟩,⟨true,48100630⟩⟩,
        ⟨⟨false,5090500⟩,⟨false,5108407⟩⟩, ⟨⟨true,547934⟩,⟨true,545294⟩⟩,
        ⟨⟨false,58850⟩,⟨false,59619⟩⟩, ⟨⟨true,6747⟩,⟨true,6189⟩⟩,
        ⟨⟨false,504⟩,⟨false,1040⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6149948210566⟩,⟨false,6151471245279⟩⟩,
        ⟨⟨true,490783757407⟩,⟨true,490330054087⟩⟩,
        ⟨⟨false,46385998996⟩,⟨false,46451566553⟩⟩, ⟨⟨true,4568095524⟩,⟨true,4559366823⟩⟩,
        ⟨⟨false,464774213⟩,⟨false,465894980⟩⟩, ⟨⟨true,48515898⟩,⟨true,48374467⟩⟩,
        ⟨⟨false,5120147⟩,⟨false,5138124⟩⟩, ⟨⟨true,551176⟩,⟨true,548537⟩⟩,
        ⟨⟨false,59206⟩,⟨false,59977⟩⟩, ⟨⟨true,6787⟩,⟨true,6228⟩⟩,
        ⟨⟨false,507⟩,⟨false,1047⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6185777015670⟩,⟨false,6187306830752⟩⟩, [
        ⟨⟨false,6162570466448⟩,⟨false,6164115714974⟩⟩,
        ⟨⟨true,486672420879⟩,⟨true,486216563060⟩⟩,
        ⟨⟨false,46248876772⟩,⟨false,46314521606⟩⟩, ⟨⟨true,4538992755⟩,⟨true,4530274848⟩⟩,
        ⟨⟨false,462477790⟩,⟨false,463595545⟩⟩, ⟨⟨true,48227860⟩,⟨true,48086888⟩⟩,
        ⟨⟨false,5091201⟩,⟨false,5109161⟩⟩, ⟨⟨true,547919⟩,⟨true,545231⟩⟩,
        ⟨⟨false,58834⟩,⟨false,59651⟩⟩, ⟨⟨true,6763⟩,⟨true,6157⟩⟩,
        ⟨⟨false,488⟩,⟨false,1072⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6185777015670⟩,⟨false,6187306830752⟩⟩,
        ⟨⟨true,488945705486⟩,⟨true,488489972665⟩⟩,
        ⟨⟨false,46480975003⟩,⟨false,46546737267⟩⟩, ⟨⟨true,4563152538⟩,⟨true,4554409303⟩⟩,
        ⟨⟨false,465033261⟩,⟨false,466155063⟩⟩, ⟨⟨true,48502249⟩,⟨true,48360705⟩⟩,
        ⟨⟨false,5120848⟩,⟨false,5138879⟩⟩, ⟨⟨true,551161⟩,⟨true,548474⟩⟩,
        ⟨⟨false,59190⟩,⟨false,60009⟩⟩, ⟨⟨true,6803⟩,⟨true,6196⟩⟩,
        ⟨⟨false,491⟩,⟨false,1079⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6209690450287⟩,⟨false,6211225817085⟩⟩, [
        ⟨⟨false,6186430694355⟩,⟨false,6187981563294⟩⟩,
        ⟨⟨true,485084478078⟩,⟨true,484627165000⟩⟩,
        ⟨⟨false,46355012931⟩,⟨false,46420834197⟩⟩, ⟨⟨true,4531867919⟩,⟨true,4523133093⟩⟩,
        ⟨⟨false,462958116⟩,⟨false,464077377⟩⟩, ⟨⟨true,48195361⟩,⟨true,48054222⟩⟩,
        ⟨⟨false,5093389⟩,⟨false,5111405⟩⟩, ⟨⟨true,547792⟩,⟨true,545056⟩⟩,
        ⟨⟨false,58820⟩,⟨false,59685⟩⟩, ⟨⟨true,6779⟩,⟨true,6125⟩⟩,
        ⟨⟨false,472⟩,⟨false,1104⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6209690450287⟩,⟨false,6211225817085⟩⟩,
        ⟨⟨true,487354191055⟩,⟨true,486897004791⟩⟩,
        ⟨⟨false,46587351960⟩,⟨false,46653290691⟩⟩, ⟨⟨true,4556011398⟩,⟨true,4547251231⟩⟩,
        ⟨⟨false,465514693⟩,⟨false,466638006⟩⟩, ⟨⟨true,48469677⟩,⟨true,48327961⟩⟩,
        ⟨⟨false,5123040⟩,⟨false,5141129⟩⟩, ⟨⟨true,551034⟩,⟨true,548298⟩⟩,
        ⟨⟨false,59176⟩,⟨false,60043⟩⟩, ⟨⟨true,6819⟩,⟨true,6164⟩⟩,
        ⟨⟨false,475⟩,⟨false,1111⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6225519312160⟩,⟨false,6227059037993⟩⟩, [
        ⟨⟨false,6202206385051⟩,⟨false,6203761664794⟩⟩,
        ⟨⟨true,483792969163⟩,⟨true,483334598945⟩⟩,
        ⟨⟨false,46461047212⟩,⟨false,46527019752⟩⟩, ⟨⟨true,4523137160⟩,⟨true,4514384689⟩⟩,
        ⟨⟨false,463679065⟩,⟨false,464800221⟩⟩, ⟨⟨true,48135681⟩,⟨true,47994302⟩⟩,
        ⟨⟨false,5098324⟩,⟨false,5116406⟩⟩, ⟨⟨true,547403⟩,⟨true,544616⟩⟩,
        ⟨⟨false,58831⟩,⟨false,59744⟩⟩, ⟨⟨true,6795⟩,⟨true,6093⟩⟩,
        ⟨⟨false,456⟩,⟨false,1136⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6225519312160⟩,⟨false,6227059037993⟩⟩,
        ⟨⟨true,486058304034⟩,⟨true,485600062298⟩⟩,
        ⟨⟨false,46693747766⟩,⟨false,46759837861⟩⟩, ⟨⟨true,4547250699⟩,⟨true,4538472862⟩⟩,
        ⟨⟨false,466238129⟩,⟨false,467363339⟩⟩, ⟨⟨true,48409787⟩,⟨true,48267836⟩⟩,
        ⟨⟨false,5127992⟩,⟨false,5146146⟩⟩, ⟨⟨true,550643⟩,⟨true,547857⟩⟩,
        ⟨⟨false,59187⟩,⟨false,60102⟩⟩, ⟨⟨true,6835⟩,⟨true,6132⟩⟩,
        ⟨⟨false,459⟩,⟨false,1143⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6235910268516⟩,⟨false,6237453308260⟩⟩, [
        ⟨⟨false,6212548176315⟩,⟨false,6214106806369⟩⟩,
        ⟨⟨true,482787289246⟩,⟨true,482328136959⟩⟩,
        ⟨⟨false,46559043760⟩,⟨false,46625141373⟩⟩, ⟨⟨true,4513568375⟩,⟨true,4504798817⟩⟩,
        ⟨⟨false,464615331⟩,⟨false,465738633⟩⟩, ⟨⟨true,48043904⟩,⟨true,47902228⟩⟩,
        ⟨⟨false,5107319⟩,⟨false,5125478⟩⟩, ⟨⟨true,546538⟩,⟨true,543699⟩⟩,
        ⟨⟨false,58894⟩,⟨false,59855⟩⟩, ⟨⟨true,6811⟩,⟨true,6061⟩⟩,
        ⟨⟨false,440⟩,⟨false,1168⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6235910268516⟩,⟨false,6237453308260⟩⟩,
        ⟨⟨true,485047823332⟩,⟨true,484588800756⟩⟩,
        ⟨⟨false,46792214050⟩,⟨false,46858429348⟩⟩, ⟨⟨true,4537635857⟩,⟨true,4528840902⟩⟩,
        ⟨⟨false,467178920⟩,⟨false,468306283⟩⟩, ⟨⟨true,48317563⟩,⟨true,48175311⟩⟩,
        ⟨⟨false,5137031⟩,⟨false,5155263⟩⟩, ⟨⟨true,549774⟩,⟨true,546938⟩⟩,
        ⟨⟨false,59250⟩,⟨false,60215⟩⟩, ⟨⟨true,6851⟩,⟨true,6100⟩⟩,
        ⟨⟨false,443⟩,⟨false,1175⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6242675138436⟩,⟨false,6244220632285⟩⟩, [
        ⟨⟨false,6219270130176⟩,⟨false,6220831238252⟩⟩,
        ⟨⟨true,482029837114⟩,⟨true,481570108722⟩⟩,
        ⟨⟨false,46644527337⟩,⟨false,46710725565⟩⟩, ⟨⟨true,4503906136⟩,⟨true,4495120890⟩⟩,
        ⟨⟨false,465709142⟩,⟨false,466834731⟩⟩, ⟨⟨true,47919906⟩,⟨true,47777877⟩⟩,
        ⟨⟨false,5121378⟩,⟨false,5139626⟩⟩, ⟨⟨true,544961⟩,⟨true,542068⟩⟩,
        ⟨⟨false,59053⟩,⟨false,60064⟩⟩, ⟨⟨true,6814⟩,⟨true,6016⟩⟩,
        ⟨⟨false,424⟩,⟨false,1200⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6242675138436⟩,⟨false,6244220632285⟩⟩,
        ⟨⟨true,484285520266⟩,⟨true,483825922267⟩⟩,
        ⟨⟨false,46878246784⟩,⟨false,46944562875⟩⟩, ⟨⟨true,4527911355⟩,⟨true,4519100664⟩⟩,
        ⟨⟨false,468279799⟩,⟨false,469409463⟩⟩, ⟨⟨true,48192760⟩,⟨true,48050155⟩⟩,
        ⟨⟨false,5151181⟩,⟨false,5169504⟩⟩, ⟨⟨true,548184⟩,⟨true,545297⟩⟩,
        ⟨⟨false,59411⟩,⟨false,60424⟩⟩, ⟨⟨true,6854⟩,⟨true,6055⟩⟩,
        ⟨⟨false,427⟩,⟨false,1207⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5662420641286⟩,⟨false,5669259768973⟩⟩, [
        ⟨⟨false,5626398004042⟩,⟨false,5633244074491⟩⟩,
        ⟨⟨true,636025345942⟩,⟨true,634752604544⟩⟩,
        ⟨⟨false,71707164522⟩,⟨false,71908229544⟩⟩, ⟨⟨true,8140765865⟩,⟨true,8111454844⟩⟩,
        ⟨⟨false,918769119⟩,⟨false,922842866⟩⟩, ⟨⟨true,104751117⟩,⟨true,104202443⟩⟩,
        ⟨⟨false,11833266⟩,⟨false,11905571⟩⟩, ⟨⟨true,1354869⟩,⟨true,1345469⟩⟩,
        ⟨⟨false,153156⟩,⟨false,154392⟩⟩, ⟨⟨true,17630⟩,⟨true,17440⟩⟩,
        ⟨⟨false,1969⟩,⟨false,2040⟩⟩, ⟨⟨true,255⟩,⟨true,202⟩⟩], [
        ⟨⟨false,5662420641286⟩,⟨false,5669259768973⟩⟩,
        ⟨⟨true,640102736377⟩,⟨true,638827488426⟩⟩,
        ⟨⟨false,72168722675⟩,⟨false,72370449336⟩⟩, ⟨⟨true,8193232478⟩,⟨true,8163803019⟩⟩,
        ⟨⟨false,924713855⟩,⟨false,928806043⟩⟩, ⟨⟨true,105429730⟩,⟨true,104878389⟩⟩,
        ⟨⟨false,11910219⟩,⟨false,11982893⟩⟩, ⟨⟨true,1363692⟩,⟨true,1354240⟩⟩,
        ⟨⟨false,154158⟩,⟨false,155401⟩⟩, ⟨⟨true,17744⟩,⟨true,17555⟩⟩,
        ⟨⟨false,1979⟩,⟨false,2050⟩⟩, ⟨⟨true,257⟩,⟨true,204⟩⟩, ⟨⟨false,0⟩,⟨false,53⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9219159134411⟩,⟨false,9229766035429⟩⟩, [
        ⟨⟨false,9165930079022⟩,⟨false,9176551761993⟩⟩,
        ⟨⟨true,984681457117⟩,⟨true,982737826311⟩⟩,
        ⟨⟨false,105980274267⟩,⟨false,106277401488⟩⟩,
        ⟨⟨true,11534787578⟩,⟨true,11492993159⟩⟩, ⟨⟨false,1252988830⟩,⟨false,1258598153⟩⟩,
        ⟨⟨true,138023319⟩,⟨true,137292240⟩⟩, ⟨⟨false,15114860⟩,⟨false,15208346⟩⟩,
        ⟨⟨true,1683279⟩,⟨true,1671434⟩⟩, ⟨⟨false,185572⟩,⟨false,187115⟩⟩,
        ⟨⟨true,20915⟩,⟨true,20649⟩⟩, ⟨⟨false,2264⟩,⟨false,2391⟩⟩, ⟨⟨true,314⟩,⟨true,207⟩⟩], [
        ⟨⟨false,9219159134411⟩,⟨false,9229766035429⟩⟩,
        ⟨⟨true,990457255945⟩,⟨true,988510385710⟩⟩,
        ⟨⟨false,106609626216⟩,⟨false,106907638670⟩⟩,
        ⟨⟨true,11603904276⟩,⟨true,11561954087⟩⟩, ⟨⟨false,1260581112⟩,⟨false,1266214111⟩⟩,
        ⟨⟨true,138866270⟩,⟨true,138131847⟩⟩, ⟨⟨false,15208096⟩,⟨false,15302031⟩⟩,
        ⟨⟨true,1693736⟩,⟨true,1681829⟩⟩, ⟨⟨false,186737⟩,⟨false,188286⟩⟩,
        ⟨⟨true,21046⟩,⟨true,20780⟩⟩, ⟨⟨false,2276⟩,⟨false,2403⟩⟩, ⟨⟨true,316⟩,⟨true,209⟩⟩,
        ⟨⟨true,16⟩,⟨false,85⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11433206018650⟩,⟨false,11445829768422⟩⟩, [
        ⟨⟨false,11372197071206⟩,⟨false,11384841524613⟩⟩,
        ⟨⟨true,1169746901563⟩,⟨true,1167456239851⟩⟩,
        ⟨⟨false,121484379065⟩,⟨false,121825831584⟩⟩,
        ⟨⟨true,12844338733⟩,⟨true,12797511753⟩⟩, ⟨⟨false,1363016224⟩,⟨false,1369162009⟩⟩,
        ⟨⟨true,147380323⟩,⟨true,146594217⟩⟩, ⟨⟨false,15903072⟩,⟨false,16002079⟩⟩,
        ⟨⟨true,1750776⟩,⟨true,1738359⟩⟩, ⟨⟨false,191248⟩,⟨false,192887⟩⟩,
        ⟨⟨true,21431⟩,⟨true,21110⟩⟩, ⟨⟨false,2279⟩,⟨false,2459⟩⟩, ⟨⟨true,346⟩,⟨true,191⟩⟩], [
        ⟨⟨false,11433206018650⟩,⟨false,11445829768422⟩⟩,
        ⟨⟨true,1176177461969⟩,⟨true,1173883405652⟩⟩,
        ⟨⟨false,122168943089⟩,⟨false,122511350034⟩⟩,
        ⟨⟨true,12918133914⟩,⟨true,12871140480⟩⟩, ⟨⟨false,1371004045⟩,⟨false,1377174832⟩⟩,
        ⟨⟨true,148257015⟩,⟨true,147467415⟩⟩, ⟨⟨false,15999165⟩,⟨false,16098643⟩⟩,
        ⟨⟨true,1761481⟩,⟨true,1748998⟩⟩, ⟨⟨false,192434⟩,⟨false,194078⟩⟩,
        ⟨⟨true,21563⟩,⟨true,21242⟩⟩, ⟨⟨false,2291⟩,⟨false,2471⟩⟩, ⟨⟨true,348⟩,⟨true,193⟩⟩,
        ⟨⟨true,32⟩,⟨false,117⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12799067826131⟩,⟨false,12812733192844⟩⟩, [
        ⟨⟨false,12734787843441⟩,⟨false,12748477648338⟩⟩,
        ⟨⟨true,1264008454435⟩,⟨true,1261541091509⟩⟩,
        ⟨⟨false,128004947249⟩,⟨false,128366059412⟩⟩,
        ⟨⟨true,13299786616⟩,⟨true,13251064556⟩⟩, ⟨⟨false,1394675882⟩,⟨false,1400991655⟩⟩,
        ⟨⟨true,149612505⟩,⟨true,148811760⟩⟩, ⟨⟨false,16058899⟩,⟨false,16159157⟩⟩,
        ⟨⟨true,1761881⟩,⟨true,1749328⟩⟩, ⟨⟨false,191999⟩,⟨false,193697⟩⟩,
        ⟨⟨true,21512⟩,⟨true,21140⟩⟩, ⟨⟨false,2263⟩,⟨false,2491⟩⟩, ⟨⟨true,378⟩,⟨true,175⟩⟩], [
        ⟨⟨false,12799067826131⟩,⟨false,12812733192844⟩⟩,
        ⟨⟨true,1270666545555⟩,⟨true,1268195782797⟩⟩,
        ⟨⟨false,128705393496⟩,⟨false,129067479346⟩⟩,
        ⟨⟨true,13374696956⟩,⟨true,13325805739⟩⟩, ⟨⟨false,1402741885⟩,⟨false,1409082942⟩⟩,
        ⟨⟨true,150494735⟩,⟨true,149690469⟩⟩, ⟨⟨false,16155379⟩,⟨false,16256116⟩⟩,
        ⟨⟨true,1772614⟩,⟨true,1759993⟩⟩, ⟨⟨false,193190⟩,⟨false,194890⟩⟩,
        ⟨⟨true,21644⟩,⟨true,21272⟩⟩, ⟨⟨false,2275⟩,⟨false,2503⟩⟩, ⟨⟨true,380⟩,⟨true,177⟩⟩,
        ⟨⟨true,48⟩,⟨false,149⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13634116476417⟩,⟨false,13648294861819⟩⟩, [
        ⟨⟨false,13568596365044⟩,⟨false,13582801228380⟩⟩,
        ⟨⟨true,1309361793368⟩,⟨true,1306805705731⟩⟩,
        ⟨⟨false,130477152695⟩,⟨false,130846526964⟩⟩,
        ⟨⟨true,13436252550⟩,⟨true,13386883452⟩⟩, ⟨⟨false,1402179797⟩,⟨false,1408542319⟩⟩,
        ⟨⟨true,150032576⟩,⟨true,149228578⟩⟩, ⟨⟨false,16082157⟩,⟨false,16182663⟩⟩,
        ⟨⟨true,1763225⟩,⟨true,1750611⟩⟩, ⟨⟨false,192048⟩,⟨false,193795⟩⟩,
        ⟨⟨true,21544⟩,⟨true,21124⟩⟩, ⟨⟨false,2247⟩,⟨false,2523⟩⟩, ⟨⟨true,410⟩,⟨true,159⟩⟩], [
        ⟨⟨false,13634116476417⟩,⟨false,13648294861819⟩⟩,
        ⟨⟨true,1316088000534⟩,⟨true,1313528527752⟩⟩,
        ⟨⟨false,131181363138⟩,⟨false,131551715809⟩⟩,
        ⟨⟨true,13511372562⟩,⟨true,13461833733⟩⟩, ⟨⟨false,1410257473⟩,⟨false,1416645334⟩⟩,
        ⟨⟨true,150915462⟩,⟨true,150107942⟩⟩, ⟨⟨false,16178671⟩,⟨false,16279656⟩⟩,
        ⟨⟨true,1773960⟩,⟨true,1761277⟩⟩, ⟨⟨false,193239⟩,⟨false,194988⟩⟩,
        ⟨⟨true,21676⟩,⟨true,21256⟩⟩, ⟨⟨false,2259⟩,⟨false,2535⟩⟩, ⟨⟨true,412⟩,⟨true,161⟩⟩,
        ⟨⟨true,64⟩,⟨false,181⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14140059792618⟩,⟨false,14154474040294⟩⟩, [
        ⟨⟨false,14074140485678⟩,⟨false,14088582168708⟩⟩,
        ⟨⟨true,1329344163050⟩,⟨true,1326743850327⟩⟩,
        ⟨⟨false,131272654344⟩,⟨false,131645237088⟩⟩,
        ⟨⟨true,13468531736⟩,⟨true,13418972818⟩⟩, ⟨⟨false,1403487573⟩,⟨false,1409860411⟩⟩,
        ⟨⟨true,150086933⟩,⟨true,149282370⟩⟩, ⟨⟨false,16084368⟩,⟨false,16184944⟩⟩,
        ⟨⟨true,1763343⟩,⟨true,1750681⟩⟩, ⟨⟨false,192032⟩,⟨false,193827⟩⟩,
        ⟨⟨true,21576⟩,⟨true,21108⟩⟩, ⟨⟨false,2231⟩,⟨false,2555⟩⟩, ⟨⟨true,442⟩,⟨true,143⟩⟩], [
        ⟨⟨false,14140059792618⟩,⟨false,14154474040294⟩⟩,
        ⟨⟨true,1336086465135⟩,⟨true,1333482775122⟩⟩,
        ⟨⟨false,131977521047⟩,⟨false,132351083159⟩⟩,
        ⟨⟨true,13543678842⟩,⟨true,13493950101⟩⟩, ⟨⟨false,1411566372⟩,⟨false,1417964553⟩⟩,
        ⟨⟨true,150969865⟩,⟨true,150161779⟩⟩, ⟨⟨false,16180884⟩,⟨false,16281940⟩⟩,
        ⟨⟨true,1774078⟩,⟨true,1761347⟩⟩, ⟨⟨false,193223⟩,⟨false,195020⟩⟩,
        ⟨⟨true,21708⟩,⟨true,21240⟩⟩, ⟨⟨false,2243⟩,⟨false,2567⟩⟩, ⟨⟨true,444⟩,⟨true,145⟩⟩,
        ⟨⟨true,80⟩,⟨false,213⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14443852268899⟩,⟨false,14458363148031⟩⟩, [
        ⟨⟨false,14377838521782⟩,⟨false,14392377195006⟩⟩,
        ⟨⟨true,1336808754832⟩,⟨true,1334186295069⟩⟩,
        ⟨⟨false,131460603546⟩,⟨false,131834266273⟩⟩,
        ⟨⟨true,13473448064⟩,⟨true,13423847037⟩⟩, ⟨⟨false,1403616897⟩,⟨false,1409991272⟩⟩,
        ⟨⟨true,150090503⟩,⟨true,149285853⟩⟩, ⟨⟨false,16084440⟩,⟨false,16185066⟩⟩,
        ⟨⟨true,1763375⟩,⟨true,1750665⟩⟩, ⟨⟨false,192016⟩,⟨false,193859⟩⟩,
        ⟨⟨true,21608⟩,⟨true,21092⟩⟩, ⟨⟨false,2215⟩,⟨false,2587⟩⟩, ⟨⟨true,474⟩,⟨true,127⟩⟩], [
        ⟨⟨false,14443852268899⟩,⟨false,14458363148031⟩⟩,
        ⟨⟨true,1343553504044⟩,⟨true,1340927668865⟩⟩,
        ⟨⟨false,132165535228⟩,⟨false,132540177477⟩⟩,
        ⟨⟨true,13548596940⟩,⟨true,13498826076⟩⟩, ⟨⟨false,1411695742⟩,⟨false,1418095461⟩⟩,
        ⟨⟨true,150973437⟩,⟨true,150165263⟩⟩, ⟨⟨false,16180956⟩,⟨false,16282062⟩⟩,
        ⟨⟨true,1774110⟩,⟨true,1761331⟩⟩, ⟨⟨false,193207⟩,⟨false,195052⟩⟩,
        ⟨⟨true,21740⟩,⟨true,21224⟩⟩, ⟨⟨false,2227⟩,⟨false,2599⟩⟩, ⟨⟨true,476⟩,⟨true,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,245⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14624626794200⟩,⟨false,14639168415762⟩⟩, [
        ⟨⟨false,14558603138099⟩,⟨false,14573172627522⟩⟩,
        ⟨⟨true,1338535245703⟩,⟨true,1335901439054⟩⟩,
        ⟨⟨false,131480225081⟩,⟨false,131854131542⟩⟩,
        ⟨⟨true,13473699648⟩,⟨true,13424094033⟩⟩, ⟨⟨false,1403620162⟩,⟨false,1409994658⟩⟩,
        ⟨⟨true,150090577⟩,⟨true,149285878⟩⟩, ⟨⟨false,16084424⟩,⟨false,16185098⟩⟩,
        ⟨⟨true,1763407⟩,⟨true,1750649⟩⟩, ⟨⟨false,192000⟩,⟨false,193891⟩⟩,
        ⟨⟨true,21640⟩,⟨true,21076⟩⟩, ⟨⟨false,2199⟩,⟨false,2619⟩⟩, ⟨⟨true,506⟩,⟨true,111⟩⟩], [
        ⟨⟨false,14624626794200⟩,⟨false,14639168415762⟩⟩,
        ⟨⟨true,1345280119550⟩,⟨true,1342642937513⟩⟩,
        ⟨⟨false,132185158424⟩,⟨false,132560044410⟩⟩,
        ⟨⟨true,13548848547⟩,⟨true,13499073094⟩⟩, ⟨⟨false,1411699008⟩,⟨false,1418098847⟩⟩,
        ⟨⟨true,150973511⟩,⟨true,150165288⟩⟩, ⟨⟨false,16180940⟩,⟨false,16282094⟩⟩,
        ⟨⟨true,1774142⟩,⟨true,1761315⟩⟩, ⟨⟨false,193191⟩,⟨false,195084⟩⟩,
        ⟨⟨true,21772⟩,⟨true,21208⟩⟩, ⟨⟨false,2211⟩,⟨false,2631⟩⟩, ⟨⟨true,508⟩,⟨true,113⟩⟩,
        ⟨⟨true,112⟩,⟨false,277⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14731225620054⟩,⟨false,14745784369681⟩⟩, [
        ⟨⟨false,14665199284076⟩,⟨false,14679785931056⟩⟩,
        ⟨⟨true,1337943064318⟩,⟨true,1335302774493⟩⟩,
        ⟨⟨false,131485515041⟩,⟨false,131859501869⟩⟩,
        ⟨⟨true,13473646449⟩,⟨true,13424039650⟩⟩, ⟨⟨false,1403620719⟩,⟨false,1409995274⟩⟩,
        ⟨⟨true,150090590⟩,⟨true,149285843⟩⟩, ⟨⟨false,16084408⟩,⟨false,16185130⟩⟩,
        ⟨⟨true,1763424⟩,⟨true,1750618⟩⟩, ⟨⟨false,191984⟩,⟨false,193923⟩⟩,
        ⟨⟨true,21657⟩,⟨true,21045⟩⟩, ⟨⟨false,2183⟩,⟨false,2651⟩⟩, ⟨⟨true,523⟩,⟨true,80⟩⟩], [
        ⟨⟨false,14731225620054⟩,⟨false,14745784369681⟩⟩,
        ⟨⟨true,1344687911146⟩,⟨true,1342044246183⟩⟩,
        ⟨⟨false,132190448672⟩,⟨false,132565415032⟩⟩,
        ⟨⟨true,13548795344⟩,⟨true,13499018709⟩⟩, ⟨⟨false,1411699565⟩,⟨false,1418099464⟩⟩,
        ⟨⟨true,150973524⟩,⟨true,150165253⟩⟩, ⟨⟨false,16180924⟩,⟨false,16282126⟩⟩,
        ⟨⟨true,1774159⟩,⟨true,1761284⟩⟩, ⟨⟨false,193175⟩,⟨false,195116⟩⟩,
        ⟨⟨true,21789⟩,⟨true,21177⟩⟩, ⟨⟨false,2195⟩,⟨false,2663⟩⟩, ⟨⟨true,525⟩,⟨true,82⟩⟩,
        ⟨⟨true,128⟩,⟨false,309⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14793515313695⟩,⟨false,14808093957148⟩⟩, [
        ⟨⟨false,14727474907344⟩,⟨false,14742081523329⟩⟩,
        ⟨⟨true,1336651296415⟩,⟨true,1334006776219⟩⟩,
        ⟨⟨false,131513494749⟩,⟨false,131887645931⟩⟩,
        ⟨⟨true,13473016096⟩,⟨true,13423403809⟩⟩, ⟨⟨false,1403635404⟩,⟨false,1410010160⟩⟩,
        ⟨⟨true,150090261⟩,⟨true,149285458⟩⟩, ⟨⟨false,16084395⟩,⟨false,16185165⟩⟩,
        ⟨⟨true,1763440⟩,⟨true,1750586⟩⟩, ⟨⟨false,191968⟩,⟨false,193955⟩⟩,
        ⟨⟨true,21673⟩,⟨true,21013⟩⟩, ⟨⟨false,2167⟩,⟨false,2683⟩⟩, ⟨⟨true,539⟩,⟨true,48⟩⟩], [
        ⟨⟨false,14793515313695⟩,⟨false,14808093957148⟩⟩,
        ⟨⟨true,1343395826215⟩,⟨true,1340747931756⟩⟩,
        ⟨⟨false,132218435781⟩,⟨false,132593566482⟩⟩,
        ⟨⟨true,13548164815⟩,⟨true,13498382690⟩⟩, ⟨⟨false,1411714254⟩,⟨false,1418114357⟩⟩,
        ⟨⟨true,150973195⟩,⟨true,150164868⟩⟩, ⟨⟨false,16180911⟩,⟨false,16282161⟩⟩,
        ⟨⟨true,1774175⟩,⟨true,1761252⟩⟩, ⟨⟨false,193159⟩,⟨false,195148⟩⟩,
        ⟨⟨true,21805⟩,⟨true,21145⟩⟩, ⟨⟨false,2179⟩,⟨false,2695⟩⟩, ⟨⟨true,541⟩,⟨true,50⟩⟩,
        ⟨⟨true,144⟩,⟨false,341⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14829586800523⟩,⟨false,14844182855398⟩⟩, [
        ⟨⟨false,14763522579300⟩,⟨false,14778146682336⟩⟩,
        ⟨⟨true,1335353092415⟩,⟨true,1332705693860⟩⟩,
        ⟨⟨false,131560937714⟩,⟨false,131935278068⟩⟩,
        ⟨⟨true,13471257099⟩,⟨true,13421634862⟩⟩, ⟨⟨false,1403701509⟩,⟨false,1410076789⟩⟩,
        ⟨⟨true,150087768⟩,⟨true,149282892⟩⟩, ⟨⟨false,16084470⟩,⟨false,16185289⟩⟩,
        ⟨⟨true,1763456⟩,⟨true,1750554⟩⟩, ⟨⟨false,191952⟩,⟨false,193987⟩⟩,
        ⟨⟨true,21689⟩,⟨true,20981⟩⟩, ⟨⟨false,2151⟩,⟨false,2715⟩⟩, ⟨⟨true,555⟩,⟨true,16⟩⟩], [
        ⟨⟨false,14829586800523⟩,⟨false,14844182855398⟩⟩,
        ⟨⟨true,1342096739328⟩,⟨true,1339445967683⟩⟩,
        ⟨⟨false,132265911937⟩,⟨false,132641231819⟩⟩,
        ⟨⟨true,13546404554⟩,⟨true,13496612478⟩⟩, ⟨⟨false,1411780409⟩,⟨false,1418181037⟩⟩,
        ⟨⟨true,150970699⟩,⟨true,150162300⟩⟩, ⟨⟨false,16180986⟩,⟨false,16282285⟩⟩,
        ⟨⟨true,1774191⟩,⟨true,1761220⟩⟩, ⟨⟨false,193143⟩,⟨false,195180⟩⟩,
        ⟨⟨true,21821⟩,⟨true,21113⟩⟩, ⟨⟨false,2163⟩,⟨false,2727⟩⟩, ⟨⟨true,557⟩,⟨true,18⟩⟩,
        ⟨⟨true,160⟩,⟨false,373⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14850288021745⟩,⟨false,14864897545433⟩⟩, [
        ⟨⟨false,14784196234997⟩,⟨false,14798833865107⟩⟩,
        ⟨⟨true,1334291148336⟩,⟨true,1331641746525⟩⟩,
        ⟨⟨false,131615883679⟩,⟨false,131990402336⟩⟩,
        ⟨⟨true,13468393300⟩,⟨true,13418758031⟩⟩, ⟨⟨false,1403851831⟩,⟨false,1410228023⟩⟩,
        ⟨⟨true,150079844⟩,⟨true,149274863⟩⟩, ⟨⟨false,16084869⟩,⟨false,16185738⟩⟩,
        ⟨⟨true,1763458⟩,⟨true,1750508⟩⟩, ⟨⟨false,191936⟩,⟨false,194019⟩⟩,
        ⟨⟨true,21705⟩,⟨true,20949⟩⟩, ⟨⟨false,2135⟩,⟨false,2747⟩⟩, ⟨⟨true,571⟩,⟨false,16⟩⟩], [
        ⟨⟨false,14850288021745⟩,⟨false,14864897545433⟩⟩,
        ⟨⟨true,1341033358579⟩,⟨true,1338380584717⟩⟩,
        ⟨⟨false,132320933325⟩,⟨false,132696431547⟩⟩,
        ⟨⟨true,13543536767⟩,⟨true,13493731654⟩⟩, ⟨⟨false,1411930945⟩,⟨false,1418332483⟩⟩,
        ⟨⟨true,150962764⟩,⟨true,150154262⟩⟩, ⟨⟨false,16181385⟩,⟨false,16282735⟩⟩,
        ⟨⟨true,1774193⟩,⟨true,1761173⟩⟩, ⟨⟨false,193127⟩,⟨false,195212⟩⟩,
        ⟨⟨true,21837⟩,⟨true,21081⟩⟩, ⟨⟨false,2147⟩,⟨false,2759⟩⟩, ⟨⟨true,573⟩,⟨false,14⟩⟩,
        ⟨⟨true,176⟩,⟨false,405⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14862061694517⟩,⟨false,14876680910164⟩⟩, [
        ⟨⟨false,14795943496067⟩,⟨false,14810590856118⟩⟩,
        ⟨⟨true,1333506414116⟩,⟨true,1330855585984⟩⟩,
        ⟨⟨false,131668532451⟩,⟨false,132043204036⟩⟩,
        ⟨⟨true,13464845545⟩,⟨true,13415196094⟩⟩, ⟨⟨false,1404091932⟩,⟨false,1410469366⟩⟩,
        ⟨⟨true,150063546⟩,⟨true,149258418⟩⟩, ⟨⟨false,16085961⟩,⟨false,16186883⟩⟩,
        ⟨⟨true,1763406⟩,⟨true,1750408⟩⟩, ⟨⟨false,191920⟩,⟨false,194051⟩⟩,
        ⟨⟨true,21721⟩,⟨true,20917⟩⟩, ⟨⟨false,2119⟩,⟨false,2779⟩⟩, ⟨⟨true,587⟩,⟨false,48⟩⟩], [
        ⟨⟨false,14862061694517⟩,⟨false,14876680910164⟩⟩,
        ⟨⟨true,1340246844546⟩,⟨true,1337592645052⟩⟩,
        ⟨⟨false,132373702552⟩,⟨false,132749353794⟩⟩,
        ⟨⟨true,13539980821⟩,⟨true,13490161514⟩⟩, ⟨⟨false,1412171603⟩,⟨false,1418574387⟩⟩,
        ⟨⟨true,150946428⟩,⟨true,150137778⟩⟩, ⟨⟨false,16182480⟩,⟨false,16283882⟩⟩,
        ⟨⟨true,1774141⟩,⟨true,1761073⟩⟩, ⟨⟨false,193111⟩,⟨false,195244⟩⟩,
        ⟨⟨true,21853⟩,⟨true,21049⟩⟩, ⟨⟨false,2131⟩,⟨false,2791⟩⟩, ⟨⟨true,589⟩,⟨false,46⟩⟩,
        ⟨⟨true,192⟩,⟨false,437⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14868697780838⟩,⟨false,14883323635058⟩⟩, [
        ⟨⟨false,14802557030588⟩,⟨false,14817211050401⟩⟩,
        ⟨⟨true,1332962010970⟩,⟨true,1330310172237⟩⟩,
        ⟨⟨false,131713475537⟩,⟨false,132088270824⟩⟩,
        ⟨⟨true,13461124529⟩,⟨true,13411461301⟩⟩, ⟨⟨false,1404400902⟩,⟨false,1410779790⟩⟩,
        ⟨⟨true,150037838⟩,⟨true,149232522⟩⟩, ⟨⟨false,16088088⟩,⟨false,16189070⟩⟩,
        ⟨⟨true,1763251⟩,⟨true,1750203⟩⟩, ⟨⟨false,191911⟩,⟨false,194090⟩⟩,
        ⟨⟨true,21737⟩,⟨true,20885⟩⟩, ⟨⟨false,2103⟩,⟨false,2811⟩⟩, ⟨⟨true,603⟩,⟨false,80⟩⟩], [
        ⟨⟨false,14868697780838⟩,⟨false,14883323635058⟩⟩,
        ⟨⟨true,1339700574175⟩,⟨true,1337045364173⟩⟩,
        ⟨⟨false,132418800682⟩,⟨false,132794575776⟩⟩,
        ⟨⟨true,13536246892⟩,⟨true,13486413786⟩⟩, ⟨⟨false,1412481651⟩,⟨false,1418885893⟩⟩,
        ⟨⟨true,150920628⟩,⟨true,150111790⟩⟩, ⟨⟨false,16184613⟩,⟨false,16286076⟩⟩,
        ⟨⟨true,1773985⟩,⟨true,1760867⟩⟩, ⟨⟨false,193102⟩,⟨false,195283⟩⟩,
        ⟨⟨true,21869⟩,⟨true,21017⟩⟩, ⟨⟨false,2115⟩,⟨false,2823⟩⟩, ⟨⟨true,605⟩,⟨false,78⟩⟩,
        ⟨⟨true,208⟩,⟨false,469⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14872404555288⟩,⟨false,14887034791621⟩⟩, [
        ⟨⟨false,14806246013799⟩,⟨false,14820904425336⟩⟩,
        ⟨⟨true,1332600816222⟩,⟨true,1329948274365⟩⟩,
        ⟨⟨false,131748914090⟩,⟨false,132123805777⟩⟩,
        ⟨⟨true,13457640335⟩,⟨true,13407964696⟩⟩, ⟨⟨false,1404744161⟩,⟨false,1411124584⟩⟩,
        ⟨⟨true,150003971⟩,⟨true,149198430⟩⟩, ⟨⟨false,16091417⟩,⟨false,16192467⟩⟩,
        ⟨⟨true,1762942⟩,⟨true,1749845⟩⟩, ⟨⟨false,191919⟩,⟨false,194147⟩⟩,
        ⟨⟨true,21753⟩,⟨true,20853⟩⟩, ⟨⟨false,2087⟩,⟨false,2843⟩⟩, ⟨⟨true,619⟩,⟨false,112⟩⟩], [
        ⟨⟨false,14872404555288⟩,⟨false,14887034791621⟩⟩,
        ⟨⟨true,1339337630188⟩,⟨true,1336681716636⟩⟩,
        ⟨⟨false,132454411579⟩,⟨false,132830283256⟩⟩,
        ⟨⟨true,13532745684⟩,⟨true,13482900135⟩⟩, ⟨⟨false,1412826594⟩,⟨false,1419232373⟩⟩,
        ⟨⟨true,150886593⟩,⟨true,150077530⟩⟩, ⟨⟨false,16187959⟩,⟨false,16289490⟩⟩,
        ⟨⟨true,1773675⟩,⟨true,1760507⟩⟩, ⟨⟨false,193111⟩,⟨false,195340⟩⟩,
        ⟨⟨true,21885⟩,⟨true,20985⟩⟩, ⟨⟨false,2099⟩,⟨false,2855⟩⟩, ⟨⟨true,621⟩,⟨false,110⟩⟩,
        ⟨⟨true,224⟩,⟨false,501⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14874456493891⟩,⟨false,14889089538591⟩⟩, [
        ⟨⟨false,14808284717881⟩,⟨false,14822945940374⟩⟩,
        ⟨⟨true,1332369247364⟩,⟨true,1329716226570⟩⟩,
        ⟨⟨false,131775258064⟩,⟨false,132150222752⟩⟩,
        ⟨⟨true,13454638725⟩,⟨true,13404952538⟩⟩, ⟨⟨false,1405086682⟩,⟨false,1411468599⟩⟩,
        ⟨⟨true,149964841⟩,⟨true,149159058⟩⟩, ⟨⟨false,16095874⟩,⟨false,16197000⟩⟩,
        ⟨⟨true,1762452⟩,⟨true,1749304⟩⟩, ⟨⟨false,191954⟩,⟨false,194230⟩⟩,
        ⟨⟨true,21769⟩,⟨true,20821⟩⟩, ⟨⟨false,2071⟩,⟨false,2875⟩⟩, ⟨⟨true,635⟩,⟨false,144⟩⟩], [
        ⟨⟨false,14874456493891⟩,⟨false,14889089538591⟩⟩,
        ⟨⟨true,1339104553363⟩,⟨true,1336448160096⟩⟩,
        ⟨⟨false,132480927641⟩,⟨false,132856872532⟩⟩,
        ⟨⟨true,13529724404⟩,⟨true,13479868266⟩⟩, ⟨⟨false,1413171366⟩,⟨false,1419578645⟩⟩,
        ⟨⟨true,150847206⟩,⟨true,150037901⟩⟩, ⟨⟨false,16192446⟩,⟨false,16294052⟩⟩,
        ⟨⟨true,1773182⟩,⟨true,1759963⟩⟩, ⟨⟨false,193146⟩,⟨false,195424⟩⟩,
        ⟨⟨true,21901⟩,⟨true,20953⟩⟩, ⟨⟨false,2083⟩,⟨false,2887⟩⟩, ⟨⟨true,637⟩,⟨false,142⟩⟩,
        ⟨⟨true,240⟩,⟨false,533⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,736280107886⟩,⟨true,726463039781⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,736280107886⟩,⟨true,726463039781⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z18B1
