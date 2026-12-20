import Discharge.CalEarly.P3Z84D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z84B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z84D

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

private def midA : Iv := ⟨⟨false,22676727171855⟩,⟨false,22678765855508⟩⟩
private def halfA : Iv := ⟨⟨false,4014840302832⟩,⟨false,4014903592037⟩⟩
private def midB : Iv := ⟨⟨false,30731811351552⟩,⟨false,30732862337980⟩⟩
private def halfB : Iv := ⟨⟨false,4039192890436⟩,⟨false,4040243876864⟩⟩
private def midDiff : Iv := ⟨⟨true,8055084179699⟩,⟨true,8054096482471⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140493453893⟩,⟨true,4140437061305⟩⟩,
    ⟨⟨false,132044263987⟩,⟨false,132045189947⟩⟩, ⟨⟨false,1179383521⟩,⟨false,1179474396⟩⟩,
    ⟨⟨true,13613914⟩,⟨true,13613784⟩⟩, ⟨⟨true,1047475⟩,⟨true,1047383⟩⟩,
    ⟨⟨false,10897⟩,⟨false,10901⟩⟩, ⟨⟨false,1362⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140438928679⟩,⟨false,4140491622373⟩⟩,
    ⟨⟨false,128220735737⟩,⟨false,128256750239⟩⟩, ⟨⟨false,1389360881⟩,⟨false,1390031766⟩⟩,
    ⟨⟨true,11216293⟩,⟨true,11203608⟩⟩, ⟨⟨true,1185539⟩,⟨true,1184264⟩⟩,
    ⟨⟨false,4125⟩,⟨false,4149⟩⟩, ⟨⟨false,1723⟩,⟨false,1731⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1838364374370⟩,⟨false,1838969691360⟩⟩, [
        ⟨⟨false,1826825091113⟩,⟨false,1827436575047⟩⟩,
        ⟨⟨true,204938527361⟩,⟨true,204769166746⟩⟩,
        ⟨⟨false,22984193586⟩,⟨false,23014752963⟩⟩, ⟨⟨true,2588126654⟩,⟨true,2583367206⟩⟩,
        ⟨⟨false,290756413⟩,⟨false,291444204⟩⟩, ⟨⟨true,32863171⟩,⟨true,32768147⟩⟩,
        ⟨⟨false,3697809⟩,⟨false,3710579⟩⟩, ⟨⟨true,419525⟩,⟨true,417817⟩⟩,
        ⟨⟨false,47259⟩,⟨false,47506⟩⟩, ⟨⟨true,5404⟩,⟨true,5333⟩⟩,
        ⟨⟨false,582⟩,⟨false,635⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1838364374370⟩,⟨false,1838969691360⟩⟩,
        ⟨⟨true,206235497234⟩,⟨true,206066164253⟩⟩,
        ⟨⟨false,23130171032⟩,⟨false,23160803681⟩⟩, ⟨⟨true,2604595431⟩,⟨true,2599818954⟩⟩,
        ⟨⟨false,292612982⟩,⟨false,293303701⟩⟩, ⟨⟨true,33073401⟩,⟨true,32977929⟩⟩,
        ⟨⟨false,3721547⟩,⟨false,3734377⟩⟩, ⟨⟨true,422221⟩,⟨true,420507⟩⟩,
        ⟨⟨false,47563⟩,⟨false,47811⟩⟩, ⟨⟨true,5439⟩,⟨true,5366⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3175971427132⟩,⟨false,3176966311455⟩⟩, [
        ⟨⟨false,3158062021926⟩,⟨false,3159067497322⟩⟩,
        ⟨⟨true,334937237866⟩,⟨true,334656029122⟩⟩,
        ⟨⟨false,35680296386⟩,⟨false,35729132198⟩⟩, ⟨⟨true,3833914230⟩,⟨true,3826629285⟩⟩,
        ⟨⟨false,412720532⟩,⟨false,413729930⟩⟩, ⟨⟨true,44888022⟩,⟨true,44753942⟩⟩,
        ⟨⟨false,4877719⟩,⟨false,4895111⟩⟩, ⟨⟨true,536423⟩,⟨true,534153⟩⟩,
        ⟨⟨false,58729⟩,⟨false,59078⟩⟩, ⟨⟨true,6572⟩,⟨true,6444⟩⟩,
        ⟨⟨false,671⟩,⟨false,772⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3175971427132⟩,⟨false,3176966311455⟩⟩,
        ⟨⟨true,336857941239⟩,⟨true,336576823624⟩⟩,
        ⟨⟨false,35887468842⟩,⟨false,35936408776⟩⟩, ⟨⟨true,3856403640⟩,⟨true,3849094912⟩⟩,
        ⟨⟨false,415169133⟩,⟨false,416182501⟩⟩, ⟨⟨true,45156770⟩,⟨true,45022105⟩⟩,
        ⟨⟨false,4907227⟩,⟨false,4924695⟩⟩, ⟨⟨true,539694⟩,⟨true,537415⟩⟩,
        ⟨⟨false,59092⟩,⟨false,59442⟩⟩, ⟨⟨true,6611⟩,⟨true,6484⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4141152556583⟩,⟨false,4142391884332⟩⟩, [
        ⟨⟨false,4119913469284⟩,⟨false,4121166375872⟩⟩,
        ⟨⟨true,414822240081⟩,⟨true,414467490120⟩⟩,
        ⟨⟨false,42319745466⟩,⟨false,42379228286⟩⟩, ⟨⟨true,4388913872⟩,⟨true,4380353176⟩⟩,
        ⟨⟨false,459015171⟩,⟨false,460164526⟩⟩, ⟨⟨true,48782555⟩,⟨true,48633855⟩⟩,
        ⟨⟨false,5203649⟩,⟨false,5222549⟩⟩, ⟨⟨true,564029⟩,⟨true,561582⟩⟩,
        ⟨⟨false,61021⟩,⟨false,61432⟩⟩, ⟨⟨true,6794⟩,⟨true,6616⟩⟩,
        ⟨⟨false,663⟩,⟨false,813⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4141152556583⟩,⟨false,4142391884332⟩⟩,
        ⟨⟨true,417020583611⟩,⟨true,416665978892⟩⟩,
        ⟨⟨false,42550134999⟩,⟨false,42609734135⟩⟩, ⟨⟨true,4413351564⟩,⟨true,4404764627⟩⟩,
        ⟨⟨false,461627239⟩,⟨false,462780896⟩⟩, ⟨⟨true,49065108⟩,⟨true,48915784⟩⟩,
        ⟨⟨false,5234319⟩,⟨false,5253298⟩⟩, ⟨⟨true,567398⟩,⟨true,564943⟩⟩,
        ⟨⟨false,61394⟩,⟨false,61804⟩⟩, ⟨⟨true,6834⟩,⟨true,6656⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4831825449540⟩,⟨false,4833213498844⟩⟩, [
        ⟨⟨false,4808967954496⟩,⟨false,4810371476969⟩⟩,
        ⟨⟨true,461943648280⟩,⟨true,461540623989⟩⟩,
        ⟨⟨false,45547820514⟩,⟨false,45613301428⟩⟩, ⟨⟨true,4611712408⟩,⟨true,4602548080⟩⟩,
        ⟨⟨false,474365116⟩,⟨false,475569780⟩⟩, ⟨⟨true,49851566⟩,⟨true,49698031⟩⟩,
        ⟨⟨false,5277665⟩,⟨false,5297004⟩⟩, ⟨⟨true,569253⟩,⟨true,566726⟩⟩,
        ⟨⟨false,61359⟩,⟨false,61821⟩⟩, ⟨⟨true,6843⟩,⟨true,6617⟩⟩,
        ⟨⟨false,647⟩,⟨false,845⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4831825449540⟩,⟨false,4833213498844⟩⟩,
        ⟨⟨true,464253356421⟩,⟨true,463850511578⟩⟩,
        ⟨⟨false,45785905891⟩,⟨false,45851507589⟩⟩, ⟨⟨true,4636684444⟩,⟨true,4627493074⟩⟩,
        ⟨⟨false,477014297⟩,⟨false,478223358⟩⟩, ⟨⟨true,50136719⟩,⟨true,49982552⟩⟩,
        ⟨⟨false,5308515⟩,⟨false,5327935⟩⟩, ⟨⟨true,572631⟩,⟨true,570106⟩⟩,
        ⟨⟨false,61732⟩,⟨false,62194⟩⟩, ⟨⟨true,6883⟩,⟨true,6657⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5321964513215⟩,⟨false,5323439533907⟩⟩, [
        ⟨⟨false,5298398084149⟩,⟨false,5299889689833⟩⟩,
        ⟨⟨true,488201388388⟩,⟨true,487766657395⟩⟩,
        ⟨⟨false,46961917499⟩,⟨false,47030618642⟩⟩, ⟨⟨true,4688682489⟩,⟨true,4679258461⟩⟩,
        ⟨⟨false,478550779⟩,⟨false,479774447⟩⟩, ⟨⟨true,50082570⟩,⟨true,49927685⟩⟩,
        ⟨⟨false,5290318⟩,⟨false,5309778⟩⟩, ⟨⟨true,569983⟩,⟨true,567404⟩⟩,
        ⟨⟨false,61374⟩,⟨false,61884⟩⟩, ⟨⟨true,6875⟩,⟨true,6601⟩⟩,
        ⟨⟨false,631⟩,⟨false,877⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5321964513215⟩,⟨false,5323439533907⟩⟩,
        ⟨⟨true,490549536797⟩,⟨true,490115002479⟩⟩,
        ⟨⟨false,47202101297⟩,⟨false,47270924717⟩⟩, ⟨⟨true,4713769883⟩,⟨true,4704318600⟩⟩,
        ⟨⟨false,481206313⟩,⟨false,482434397⟩⟩, ⟨⟨true,50368075⟩,⟨true,50212558⟩⟩,
        ⟨⟨false,5321187⟩,⟨false,5340728⟩⟩, ⟨⟨true,573364⟩,⟨true,570788⟩⟩,
        ⟨⟨false,61747⟩,⟨false,62257⟩⟩, ⟨⟨true,6915⟩,⟨true,6641⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5666909261755⟩,⟨false,5668432437838⟩⟩, [
        ⟨⟨false,5643079665225⟩,⟨false,5644620011418⟩⟩,
        ⟨⟨true,501590823672⟩,⟨true,501135193816⟩⟩,
        ⟨⟨false,47486657188⟩,⟨false,47556959346⟩⟩, ⟨⟨true,4709611110⟩,⟨true,4700091116⟩⟩,
        ⟨⟨false,479386729⟩,⟨false,480615630⟩⟩, ⟨⟨true,50116734⟩,⟨true,49961550⟩⟩,
        ⟨⟨false,5291682⟩,⟨false,5311201⟩⟩, ⟨⟨true,570066⟩,⟨true,567436⟩⟩,
        ⟨⟨false,61358⟩,⟨false,61916⟩⟩, ⟨⟨true,6907⟩,⟨true,6585⟩⟩,
        ⟨⟨false,615⟩,⟨false,909⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5666909261755⟩,⟨false,5668432437838⟩⟩,
        ⟨⟨true,503949413331⟩,⟨true,503493986757⟩⟩,
        ⟨⟨false,47727260229⟩,⟨false,47797685092⟩⟩, ⟨⟨true,4734715533⟩,⟨true,4725168248⟩⟩,
        ⟨⟨false,482042957⟩,⟨false,483276279⟩⟩, ⟨⟨true,50402267⟩,⟨true,50246449⟩⟩,
        ⟨⟨false,5322552⟩,⟨false,5342152⟩⟩, ⟨⟨true,573447⟩,⟨true,570820⟩⟩,
        ⟨⟨false,61731⟩,⟨false,62289⟩⟩, ⟨⟨true,6947⟩,⟨true,6625⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5907657475289⟩,⟨false,5909205162231⟩⟩, [
        ⟨⟨false,5883756534901⟩,⟨false,5885321645057⟩⟩,
        ⟨⟨true,507360961942⟩,⟨true,506891465971⟩⟩,
        ⟨⟨false,47628725036⟩,⟨false,47699713642⟩⟩, ⟨⟨true,4713243326⟩,⟨true,4703696721⟩⟩,
        ⟨⟨false,479480458⟩,⟨false,480710335⟩⟩, ⟨⟨true,50119274⟩,⟨true,49964018⟩⟩,
        ⟨⟨false,5291725⟩,⟨false,5311292⟩⟩, ⟨⟨true,570098⟩,⟨true,567420⟩⟩,
        ⟨⟨false,61342⟩,⟨false,61948⟩⟩, ⟨⟨true,6939⟩,⟨true,6569⟩⟩,
        ⟨⟨false,599⟩,⟨false,941⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5907657475289⟩,⟨false,5909205162231⟩⟩,
        ⟨⟨true,509721360602⟩,⟨true,509252069434⟩⟩,
        ⟨⟨false,47869375147⟩,⟨false,47940486550⟩⟩, ⟨⟨true,4738349004⟩,⟨true,4728775102⟩⟩,
        ⟨⟨false,482136718⟩,⟨false,483371017⟩⟩, ⟨⟨true,50404808⟩,⟨true,50248918⟩⟩,
        ⟨⟨false,5322595⟩,⟨false,5342243⟩⟩, ⟨⟨true,573479⟩,⟨true,570804⟩⟩,
        ⟨⟨false,61715⟩,⟨false,62321⟩⟩, ⟨⟨true,6979⟩,⟨true,6609⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6074290056824⟩,⟨false,6075848419269⟩⟩, [
        ⟨⟨false,6050380783941⟩,⟨false,6051956629370⟩⟩,
        ⟨⟨true,508866672905⟩,⟨true,508387890884⟩⟩,
        ⟨⟨false,47645233668⟩,⟨false,47716414183⟩⟩, ⟨⟨true,4713448463⟩,⟨true,4703898339⟩⟩,
        ⟨⟨false,479483049⟩,⟨false,480713025⟩⟩, ⟨⟨true,50119337⟩,⟨true,49964032⟩⟩,
        ⟨⟨false,5291709⟩,⟨false,5311324⟩⟩, ⟨⟨true,570130⟩,⟨true,567404⟩⟩,
        ⟨⟨false,61326⟩,⟨false,61980⟩⟩, ⟨⟨true,6971⟩,⟨true,6553⟩⟩,
        ⟨⟨false,583⟩,⟨false,973⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6074290056824⟩,⟨false,6075848419269⟩⟩,
        ⟨⟨true,511227173246⟩,⟨true,510748596045⟩⟩,
        ⟨⟨false,47885885089⟩,⟨false,47957188418⟩⟩, ⟨⟨true,4738554157⟩,⟨true,4728976739⟩⟩,
        ⟨⟨false,482139309⟩,⟨false,483373707⟩⟩, ⟨⟨true,50404871⟩,⟨true,50248932⟩⟩,
        ⟨⟨false,5322579⟩,⟨false,5342275⟩⟩, ⟨⟨true,573511⟩,⟨true,570788⟩⟩,
        ⟨⟨false,61699⟩,⟨false,62353⟩⟩, ⟨⟨true,7011⟩,⟨true,6593⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6188665286694⟩,⟨false,6190230934380⟩⟩, [
        ⟨⟨false,6164752876099⟩,⟨false,6166336036925⟩⟩,
        ⟨⟨true,508184112315⟩,⟨true,507699028606⟩⟩,
        ⟨⟨false,47651436510⟩,⟨false,47722701571⟩⟩, ⟨⟨true,4713384837⟩,⟨true,4703833433⟩⟩,
        ⟨⟨false,479483731⟩,⟨false,480713765⟩⟩, ⟨⟨true,50119350⟩,⟨true,49963997⟩⟩,
        ⟨⟨false,5291693⟩,⟨false,5311356⟩⟩, ⟨⟨true,570147⟩,⟨true,567373⟩⟩,
        ⟨⟨false,61310⟩,⟨false,62012⟩⟩, ⟨⟨true,6988⟩,⟨true,6522⟩⟩,
        ⟨⟨false,567⟩,⟨false,1005⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6188665286694⟩,⟨false,6190230934380⟩⟩,
        ⟨⟨true,510544580378⟩,⟨true,510059701781⟩⟩,
        ⟨⟨false,47892088285⟩,⟨false,47963476159⟩⟩, ⟨⟨true,4738490527⟩,⟨true,4728911830⟩⟩,
        ⟨⟨false,482139991⟩,⟨false,483374447⟩⟩, ⟨⟨true,50404884⟩,⟨true,50248897⟩⟩,
        ⟨⟨false,5322563⟩,⟨false,5342307⟩⟩, ⟨⟨true,573528⟩,⟨true,570757⟩⟩,
        ⟨⟨false,61683⟩,⟨false,62385⟩⟩, ⟨⟨true,7028⟩,⟨true,6562⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6266518784285⟩,⟨false,6268092672015⟩⟩, [
        ⟨⟨false,6242588325794⟩,⟨false,6244179810044⟩⟩,
        ⟨⟨true,506546526783⟩,⟨true,506057104053⟩⟩,
        ⟨⟨false,47687357178⟩,⟨false,47758796061⟩⟩, ⟨⟨true,4712566756⟩,⟨true,4703009288⟩⟩,
        ⟨⟨false,479502974⟩,⟨false,480733227⟩⟩, ⟨⟨true,50118908⟩,⟨true,49963504⟩⟩,
        ⟨⟨false,5291683⟩,⟨false,5311394⟩⟩, ⟨⟨true,570163⟩,⟨true,567341⟩⟩,
        ⟨⟨false,61294⟩,⟨false,62044⟩⟩, ⟨⟨true,7004⟩,⟨true,6490⟩⟩,
        ⟨⟨false,551⟩,⟨false,1037⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6266518784285⟩,⟨false,6268092672015⟩⟩,
        ⟨⟨true,508906583684⟩,⟨true,508417367161⟩⟩,
        ⟨⟨false,47928018627⟩,⟨false,47999580328⟩⟩, ⟨⟨true,4737672209⟩,⟨true,4728087450⟩⟩,
        ⟨⟨false,482159241⟩,⟨false,483393914⟩⟩, ⟨⟨true,50404442⟩,⟨true,50248403⟩⟩,
        ⟨⟨false,5322553⟩,⟨false,5342345⟩⟩, ⟨⟨true,573544⟩,⟨true,570725⟩⟩,
        ⟨⟨false,61667⟩,⟨false,62417⟩⟩, ⟨⟨true,7044⟩,⟨true,6530⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6319072996539⟩,⟨false,6320654677843⟩⟩, [
        ⟨⟨false,6295107559766⟩,⟨false,6296706934312⟩⟩,
        ⟨⟨true,504646559591⟩,⟨true,504154113455⟩⟩,
        ⟨⟨false,47757088575⟩,⟨false,47828735271⟩⟩, ⟨⟨true,4709971431⟩,⟨true,4700402618⟩⟩,
        ⟨⟨false,479600850⟩,⟨false,480831715⟩⟩, ⟨⟨true,50115191⟩,⟨true,49959713⟩⟩,
        ⟨⟨false,5291804⟩,⟨false,5311563⟩⟩, ⟨⟨true,570179⟩,⟨true,567309⟩⟩,
        ⟨⟨false,61278⟩,⟨false,62076⟩⟩, ⟨⟨true,7020⟩,⟨true,6458⟩⟩,
        ⟨⟨false,535⟩,⟨false,1069⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6319072996539⟩,⟨false,6320654677843⟩⟩,
        ⟨⟨true,507005314639⟩,⟨true,506513076482⟩⟩,
        ⟨⟨false,47997799136⟩,⟨false,48069568643⟩⟩, ⟨⟨true,4735075009⟩,⟨true,4725478897⟩⟩,
        ⟨⟨false,482257187⟩,⟨false,483492477⟩⟩, ⟨⟨true,50400723⟩,⟨true,50244609⟩⟩,
        ⟨⟨false,5322674⟩,⟨false,5342514⟩⟩, ⟨⟨true,573560⟩,⟨true,570693⟩⟩,
        ⟨⟨false,61651⟩,⟨false,62449⟩⟩, ⟨⟨true,7060⟩,⟨true,6498⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6354254969205⟩,⟨false,6355843372475⟩⟩, [
        ⟨⟨false,6330242693076⟩,⟨false,6331848878825⟩⟩,
        ⟨⟨true,502841323138⟩,⟨true,502346748504⟩⟩,
        ⟨⟨false,47850511348⟩,⟨false,47922363346⟩⟩, ⟨⟨true,4705101895⟩,⟨true,4695517698⟩⟩,
        ⟨⟨false,479856434⟩,⟨false,481088394⟩⟩, ⟨⟨true,50101705⟩,⟨true,49946111⟩⟩,
        ⟨⟨false,5292500⟩,⟨false,5312310⟩⟩, ⟨⟨true,570164⟩,⟨true,567246⟩⟩,
        ⟨⟨false,61262⟩,⟨false,62108⟩⟩, ⟨⟨true,7036⟩,⟨true,6426⟩⟩,
        ⟨⟨false,519⟩,⟨false,1101⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6354254969205⟩,⟨false,6355843372475⟩⟩,
        ⟨⟨true,505197636850⟩,⟨true,504703272254⟩⟩,
        ⟨⟨false,48091350065⟩,⟨false,48163324875⟩⟩, ⟨⟨true,4730198699⟩,⟨true,4720587199⟩⟩,
        ⟨⟨false,482513134⟩,⟨false,483749516⟩⟩, ⟨⟨true,50387218⟩,⟨true,50230991⟩⟩,
        ⟨⟨false,5323371⟩,⟨false,5343262⟩⟩, ⟨⟨true,573545⟩,⟨true,570630⟩⟩,
        ⟨⟨false,61635⟩,⟨false,62481⟩⟩, ⟨⟨true,7076⟩,⟨true,6466⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6377611917303⟩,⟨false,6379205789387⟩⟩, [
        ⟨⟨false,6353547517065⟩,⟨false,6355159244672⟩⟩,
        ⟨⟨true,501288103291⟩,⟨true,500792018445⟩⟩,
        ⟨⟨false,47954476054⟩,⟨false,48026512510⟩⟩, ⟨⟨true,4698112811⟩,⟨true,4688510840⟩⟩,
        ⟨⟨false,480328281⟩,⟨false,481561829⟩⟩, ⟨⟨true,50069736⟩,⟨true,49913965⟩⟩,
        ⟨⟨false,5294654⟩,⟨false,5314521⟩⟩, ⟨⟨true,570040⟩,⟨true,567071⟩⟩,
        ⟨⟨false,61248⟩,⟨false,62142⟩⟩, ⟨⟨true,7052⟩,⟨true,6394⟩⟩,
        ⟨⟨false,503⟩,⟨false,1133⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6377611917303⟩,⟨false,6379205789387⟩⟩,
        ⟨⟨true,503640913021⟩,⟨true,503145040191⟩⟩,
        ⟨⟨false,48195551344⟩,⟨false,48267710654⟩⟩, ⟨⟨true,4723193571⟩,⟨true,4713564291⟩⟩,
        ⟨⟨false,482986073⟩,⟨false,484224043⟩⟩, ⟨⟨true,50355176⟩,⟨true,50198771⟩⟩,
        ⟨⟨false,5325531⟩,⟨false,5345479⟩⟩, ⟨⟨true,573421⟩,⟨true,570455⟩⟩,
        ⟨⟨false,61621⟩,⟨false,62515⟩⟩, ⟨⟨true,7092⟩,⟨true,6434⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6392989754408⟩,⟨false,6394587894315⟩⟩, [
        ⟨⟨false,6368873550989⟩,⟨false,6370489601480⟩⟩,
        ⟨⟨true,500031674089⟩,⟨true,499534501865⟩⟩,
        ⟨⟨false,48057772454⟩,⟨false,48129965710⟩⟩, ⟨⟨true,4689595774⟩,⟨true,4679975438⟩⟩,
        ⟨⟨false,481032547⟩,⟨false,482268074⟩⟩, ⟨⟨true,50011356⟩,⟨true,49855342⟩⟩,
        ⟨⟨false,5299487⟩,⟨false,5319422⟩⟩, ⟨⟨true,569659⟩,⟨true,566640⟩⟩,
        ⟨⟨false,61258⟩,⟨false,62200⟩⟩, ⟨⟨true,7068⟩,⟨true,6362⟩⟩,
        ⟨⟨false,487⟩,⟨false,1165⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6392989754408⟩,⟨false,6394587894315⟩⟩,
        ⟨⟨true,502380212473⟩,⟨true,501883254101⟩⟩,
        ⟨⟨false,48299200943⟩,⟨false,48371517132⟩⟩, ⟨⟨true,4714647244⟩,⟨true,4704999575⟩⟩,
        ⟨⟨false,483692774⟩,⟨false,484932727⟩⟩, ⟨⟨true,50296594⟩,⟨true,50139944⟩⟩,
        ⟨⟨false,5330381⟩,⟨false,5350397⟩⟩, ⟨⟨true,573039⟩,⟨true,570021⟩⟩,
        ⟨⟨false,61631⟩,⟨false,62573⟩⟩, ⟨⟨true,7108⟩,⟨true,6402⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6403030308210⟩,⟨false,6404631673466⟩⟩, [
        ⟨⟨false,6378866466652⟩,⟨false,6380485781319⟩⟩,
        ⟨⟨true,499058614879⟩,⟨true,498560646723⟩⟩,
        ⟨⟨false,48152717643⟩,⟨false,48225039386⟩⟩, ⟨⟨true,4680312510⟩,⟨true,4670674523⟩⟩,
        ⟨⟨false,481942093⟩,⟨false,483179846⟩⟩, ⟨⟨true,49922079⟩,⟨true,49765757⟩⟩,
        ⟨⟨false,5308249⟩,⟨false,5328262⟩⟩, ⟨⟨true,568816⟩,⟨true,565746⟩⟩,
        ⟨⟨false,61319⟩,⟨false,62309⟩⟩, ⟨⟨true,7084⟩,⟨true,6330⟩⟩,
        ⟨⟨false,471⟩,⟨false,1197⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6403030308210⟩,⟨false,6404631673466⟩⟩,
        ⟨⟨true,501402495338⟩,⟨true,500904742404⟩⟩,
        ⟨⟨false,48394602492⟩,⟨false,48467047309⟩⟩, ⟨⟨true,4705319174⟩,⟨true,4695653817⟩⟩,
        ⟨⟨false,484606727⟩,⟨false,485848911⟩⟩, ⟨⟨true,50206884⟩,⟨true,50049925⟩⟩,
        ⟨⟨false,5339185⟩,⟨false,5359281⟩⟩, ⟨⟨true,572191⟩,⟨true,569124⟩⟩,
        ⟨⟨false,61692⟩,⟨false,62683⟩⟩, ⟨⟨true,7124⟩,⟨true,6370⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6409531654946⟩,⟨false,6411135394796⟩⟩, [
        ⟨⟨false,6385326457686⟩,⟨false,6386948172640⟩⟩,
        ⟨⟨true,498329719561⟩,⟨true,497831171221⟩⟩,
        ⟨⟨false,48235087095⟩,⟨false,48307511274⟩⟩, ⟨⟨true,4670989977⟩,⟨true,4661335922⟩⟩,
        ⟨⟨false,482998838⟩,⟨false,484238944⟩⟩, ⟨⟨true,49802124⟩,⟨true,49645441⟩⟩,
        ⟨⟨false,5321866⟩,⟨false,5341972⟩⟩, ⟨⟨true,567286⟩,⟨true,564163⟩⟩,
        ⟨⟨false,61473⟩,⟨false,62511⟩⟩, ⟨⟨true,7088⟩,⟨true,6286⟩⟩,
        ⟨⟨false,455⟩,⟨false,1229⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6409531654946⟩,⟨false,6411135394796⟩⟩,
        ⟨⟨true,500668919280⟩,⟨true,500170586980⟩⟩,
        ⟨⟨false,48477502531⟩,⟨false,48550049959⟩⟩, ⟨⟨true,4695936401⟩,⟨true,4686254930⟩⟩,
        ⟨⟨false,485670325⟩,⟨false,486914865⟩⟩, ⟨⟨true,50086149⟩,⟨true,49928829⟩⟩,
        ⟨⟨false,5352892⟩,⟨false,5373078⟩⟩, ⟨⟨true,570652⟩,⟨true,567532⟩⟩,
        ⟨⟨false,61846⟩,⟨false,62886⟩⟩, ⟨⟨true,7128⟩,⟨true,6326⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5137788248452⟩,⟨false,5143975444667⟩⟩, [
        ⟨⟨false,5107340184940⟩,⟨false,5113532287062⟩⟩,
        ⟨⟨true,557177762133⟩,⟨true,556076097784⟩⟩,
        ⟨⟨false,60625961787⟩,⟨false,60793319102⟩⟩, ⟨⟨true,6642039939⟩,⟨true,6618540354⟩⟩,
        ⟨⟨false,723499623⟩,⟨false,726647943⟩⟩, ⟨⟨true,79600575⟩,⟨true,79191651⟩⟩,
        ⟨⟨false,8679135⟩,⟨false,8731131⟩⟩, ⟨⟨true,958922⟩,⟨true,952391⟩⟩,
        ⟨⟨false,104623⟩,⟨false,105466⟩⟩, ⟨⟨true,11630⟩,⟨true,11492⟩⟩,
        ⟨⟨false,1240⟩,⟨false,1305⟩⟩, ⟨⟨true,168⟩,⟨true,114⟩⟩], [
        ⟨⟨false,5137788248452⟩,⟨false,5143975444667⟩⟩,
        ⟨⟨true,560503889617⟩,⟨true,559400140255⟩⟩,
        ⟨⟨false,60989329206⟩,⟨false,61157204753⟩⟩, ⟨⟨true,6681902066⟩,⟨true,6658313548⟩⟩,
        ⟨⟨false,727858672⟩,⟨false,731020318⟩⟩, ⟨⟨true,80080779⟩,⟨true,79669990⟩⟩,
        ⟨⟨false,8731694⟩,⟨false,8783937⟩⟩, ⟨⟨true,964736⟩,⟨true,958170⟩⟩,
        ⟨⟨false,105258⟩,⟨false,106105⟩⟩, ⟨⟨true,11704⟩,⟨true,11560⟩⟩,
        ⟨⟨false,1250⟩,⟨false,1314⟩⟩, ⟨⟨true,168⟩,⟨true,114⟩⟩, ⟨⟨true,11⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8400634641722⟩,⟨false,8410266014325⟩⟩, [
        ⟨⟨false,8355485458564⟩,⟨false,8365127852667⟩⟩,
        ⟨⟨true,865926760984⟩,⟨true,864239768191⟩⟩,
        ⟨⟨false,89915084240⟩,⟨false,90162996913⟩⟩, ⟨⟨true,9440814310⟩,⟨true,9407232946⟩⟩,
        ⟨⟨false,989482227⟩,⟨false,993825954⟩⟩, ⟨⟨true,105150257⟩,⟨true,104604393⟩⟩,
        ⟨⟨false,11111227⟩,⟨false,11178564⟩⟩, ⟨⟨true,1193768⟩,⟨true,1185522⟩⟩,
        ⟨⟨false,126993⟩,⟨false,128052⟩⟩, ⟨⟨true,13827⟩,⟨true,13622⟩⟩,
        ⟨⟨false,1423⟩,⟨false,1540⟩⟩, ⟨⟨true,214⟩,⟨true,109⟩⟩], [
        ⟨⟨false,8400634641722⟩,⟨false,8410266014325⟩⟩,
        ⟨⟨true,870653256364⟩,⟨true,868963552352⟩⟩,
        ⟨⟨false,90411958570⟩,⟨false,90660566293⟩⟩, ⟨⟨true,9493460435⟩,⟨true,9459761879⟩⟩,
        ⟨⟨false,995062063⟩,⟨false,999422924⟩⟩, ⟨⟨true,105747964⟩,⟨true,105199757⟩⟩,
        ⟨⟨false,11175021⟩,⟨false,11242662⟩⟩, ⟨⟨true,1200671⟩,⟨true,1192379⟩⟩,
        ⟨⟨false,127729⟩,⟨false,128794⟩⟩, ⟨⟨true,13910⟩,⟨true,13700⟩⟩,
        ⟨⟨false,1434⟩,⟨false,1549⟩⟩, ⟨⟨true,214⟩,⟨true,109⟩⟩, ⟨⟨true,27⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10455368081423⟩,⟨false,10466863023874⟩⟩, [
        ⟨⟨false,10403495873081⟩,⟨false,10415006615877⟩⟩,
        ⟨⟨true,1031687344581⟩,⟨true,1029695239116⟩⟩,
        ⟨⟨false,103315429021⟩,⟨false,103600787250⟩⟩,
        ⟨⟨true,10532885413⟩,⟨true,10495209554⟩⟩, ⟨⟨false,1078028836⟩,⟨false,1082793310⟩⟩,
        ⟨⟨true,112415428⟩,⟨true,111827927⟩⟩, ⟨⟨false,11701864⟩,⟨false,11773239⟩⟩,
        ⟨⟨true,1242569⟩,⟨true,1233910⟩⟩, ⟨⟨false,130944⟩,⟨false,132087⟩⟩,
        ⟨⟨true,14181⟩,⟨true,13925⟩⟩, ⟨⟨false,1424⟩,⟨false,1593⟩⟩, ⟨⟨true,246⟩,⟨true,93⟩⟩], [
        ⟨⟨false,10455368081423⟩,⟨false,10466863023874⟩⟩,
        ⟨⟨true,1036959827894⟩,⟨true,1034964870670⟩⟩,
        ⟨⟨false,103856728277⟩,⟨false,104142836816⟩⟩,
        ⟨⟨true,10589163860⟩,⟨true,10551362656⟩⟩, ⟨⟨false,1083905011⟩,⟨false,1088687592⟩⟩,
        ⟨⟨true,113037522⟩,⟨true,112447582⟩⟩, ⟨⟨false,11767654⟩,⟨false,11839343⟩⟩,
        ⟨⟨true,1249634⟩,⟨true,1240933⟩⟩, ⟨⟨false,131695⟩,⟨false,132843⟩⟩,
        ⟨⟨true,14265⟩,⟨true,14004⟩⟩, ⟨⟨false,1435⟩,⟨false,1602⟩⟩, ⟨⟨true,246⟩,⟨true,93⟩⟩,
        ⟨⟨true,43⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11738445260039⟩,⟨false,11750913317780⟩⟩, [
        ⟨⟨false,11683712418346⟩,⟨false,11696199355378⟩⟩,
        ⟨⟨true,1117134282500⟩,⟨true,1114985676663⟩⟩,
        ⟨⟨false,109018788390⟩,⟨false,109320877633⟩⟩,
        ⟨⟨true,10917211008⟩,⟨true,10877981565⟩⟩, ⟨⟨false,1103809150⟩,⟨false,1108707990⟩⟩,
        ⟨⟨true,114168907⟩,⟨true,113570240⟩⟩, ⟨⟨false,11819992⟩,⟨false,11892296⟩⟩,
        ⟨⟨true,1250697⟩,⟨true,1241926⟩⟩, ⟨⟨false,131469⟩,⟨false,132665⟩⟩,
        ⟨⟨true,14243⟩,⟨true,13938⟩⟩, ⟨⟨false,1408⟩,⟨false,1625⟩⟩, ⟨⟨true,278⟩,⟨true,77⟩⟩], [
        ⟨⟨false,11738445260039⟩,⟨false,11750913317780⟩⟩,
        ⟨⟨true,1122598763353⟩,⟨true,1120447296144⟩⟩,
        ⟨⟨false,109573018427⟩,⟨false,109875873519⟩⟩,
        ⟨⟨true,10974365448⟩,⟨true,10935008582⟩⟩, ⟨⟨false,1109744585⟩,⟨false,1114661745⟩⟩,
        ⟨⟨true,114795054⟩,⟨true,114193927⟩⟩, ⟨⟨false,11886056⟩,⟨false,11958681⟩⟩,
        ⟨⟨true,1257782⟩,⟨true,1248969⟩⟩, ⟨⟨false,132221⟩,⟨false,133422⟩⟩,
        ⟨⟨true,14327⟩,⟨true,14017⟩⟩, ⟨⟨false,1419⟩,⟨false,1634⟩⟩, ⟨⟨true,278⟩,⟨true,77⟩⟩,
        ⟨⟨true,59⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12532935383004⟩,⟨false,12545888040403⟩⟩, [
        ⟨⟨false,12477104339913⟩,⟨false,12490077585493⟩⟩,
        ⟨⟨true,1158766961377⟩,⟨true,1156539250436⟩⟩,
        ⟨⟨false,111208390605⟩,⟨false,111517561965⟩⟩,
        ⟨⟨true,11033803722⟩,⟨true,10994039737⟩⟩, ⟨⟨false,1109995614⟩,⟨false,1114931713⟩⟩,
        ⟨⟨true,114502962⟩,⟨true,113901779⟩⟩, ⟨⟨false,11837836⟩,⟨false,11910333⟩⟩,
        ⟨⟨true,1251696⟩,⟨true,1242870⟩⟩, ⟨⟨false,131497⟩,⟨false,132742⟩⟩,
        ⟨⟨true,14275⟩,⟨true,13922⟩⟩, ⟨⟨false,1392⟩,⟨false,1657⟩⟩, ⟨⟨true,310⟩,⟨true,61⟩⟩], [
        ⟨⟨false,12532935383004⟩,⟨false,12545888040403⟩⟩,
        ⟨⟨true,1164289641264⟩,⟨true,1162059079325⟩⟩,
        ⟨⟨false,111765723497⟩,⟨false,112075664555⟩⟩,
        ⟨⟨true,11091124906⟩,⟨true,11051233051⟩⟩, ⟨⟨false,1115940007⟩,⟨false,1120894464⟩⟩,
        ⟨⟨true,115129594⟩,⟨true,114525953⟩⟩, ⟨⟨false,11903926⟩,⟨false,11976745⟩⟩,
        ⟨⟨true,1258784⟩,⟨true,1249914⟩⟩, ⟨⟨false,132249⟩,⟨false,133499⟩⟩,
        ⟨⟨true,14359⟩,⟨true,14001⟩⟩, ⟨⟨false,1403⟩,⟨false,1666⟩⟩, ⟨⟨true,310⟩,⟨true,61⟩⟩,
        ⟨⟨true,75⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13020758811204⟩,⟨false,13033936621808⟩⟩, [
        ⟨⟨false,12964569600330⟩,⟨false,12977768811789⟩⟩,
        ⟨⟨true,1177353108746⟩,⟨true,1175085738240⟩⟩,
        ⟨⟨false,111922254765⟩,⟨false,112234196113⟩⟩,
        ⟨⟨true,11061742336⟩,⟨true,11021820258⟩⟩, ⟨⟨false,1111087872⟩,⟨false,1116032272⟩⟩,
        ⟨⟨true,114546748⟩,⟨true,113945119⟩⟩, ⟨⟨false,11839551⟩,⟨false,11912110⟩⟩,
        ⟨⟨true,1251790⟩,⟨true,1242916⟩⟩, ⟨⟨false,131481⟩,⟨false,132774⟩⟩,
        ⟨⟨true,14307⟩,⟨true,13906⟩⟩, ⟨⟨false,1376⟩,⟨false,1689⟩⟩, ⟨⟨true,342⟩,⟨true,45⟩⟩], [
        ⟨⟨false,13020758811204⟩,⟨false,13033936621808⟩⟩,
        ⟨⟨true,1182889720812⟩,⟨true,1180619505331⟩⟩,
        ⟨⟨false,112480135673⟩,⟨false,112792847523⟩⟩,
        ⟨⟨true,11119085345⟩,⟨true,11079035325⟩⟩, ⟨⟨false,1117033138⟩,⟨false,1121995896⟩⟩,
        ⟨⟨true,115173417⟩,⟨true,114569330⟩⟩, ⟨⟨false,11905643⟩,⟨false,11978525⟩⟩,
        ⟨⟨true,1258878⟩,⟨true,1249960⟩⟩, ⟨⟨false,132233⟩,⟨false,133531⟩⟩,
        ⟨⟨true,14391⟩,⟨true,13985⟩⟩, ⟨⟨false,1387⟩,⟨false,1698⟩⟩, ⟨⟨true,342⟩,⟨true,45⟩⟩,
        ⟨⟨true,91⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13317771657513⟩,⟨false,13331042495891⟩⟩, [
        ⟨⟨false,13261496550364⟩,⟨false,13274789097237⟩⟩,
        ⟨⟨true,1184392073516⟩,⟨true,1182104738921⟩⟩,
        ⟨⟨false,112093242426⟩,⟨false,112406123393⟩⟩,
        ⟨⟨true,11066055476⟩,⟨true,11026097998⟩⟩, ⟨⟨false,1111197362⟩,⟨false,1116143019⟩⟩,
        ⟨⟨true,114549666⟩,⟨true,113947958⟩⟩, ⟨⟨false,11839605⟩,⟨false,11912212⟩⟩,
        ⟨⟨true,1251822⟩,⟨true,1242900⟩⟩, ⟨⟨false,131465⟩,⟨false,132806⟩⟩,
        ⟨⟨true,14339⟩,⟨true,13890⟩⟩, ⟨⟨false,1360⟩,⟨false,1721⟩⟩, ⟨⟨true,374⟩,⟨true,29⟩⟩], [
        ⟨⟨false,13317771657513⟩,⟨false,13331042495891⟩⟩,
        ⟨⟨true,1189930832927⟩,⟨true,1187640654800⟩⟩,
        ⟨⟨false,112651178334⟩,⟨false,112964829934⟩⟩,
        ⟨⟨true,11123399929⟩,⟨true,11083314498⟩⟩, ⟨⟨false,1117142665⟩,⟨false,1122106685⟩⟩,
        ⟨⟨true,115176336⟩,⟨true,114572170⟩⟩, ⟨⟨false,11905697⟩,⟨false,11978627⟩⟩,
        ⟨⟨true,1258910⟩,⟨true,1249944⟩⟩, ⟨⟨false,132217⟩,⟨false,133563⟩⟩,
        ⟨⟨true,14423⟩,⟨true,13969⟩⟩, ⟨⟨false,1371⟩,⟨false,1730⟩⟩, ⟨⟨true,374⟩,⟨true,29⟩⟩,
        ⟨⟨true,107⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13497090629648⟩,⟨false,13510391045717⟩⟩, [
        ⟨⟨false,13440806382880⟩,⟨false,13454128570860⟩⟩,
        ⟨⟨true,1186043229629⟩,⟨true,1183745609142⟩⟩,
        ⟨⟨false,112111350315⟩,⟨false,112424445780⟩⟩,
        ⟨⟨true,11066279342⟩,⟨true,11026317952⟩⟩, ⟨⟨false,1111200166⟩,⟨false,1116145929⟩⟩,
        ⟨⟨true,114549732⟩,⟨true,113947975⟩⟩, ⟨⟨false,11839589⟩,⟨false,11912244⟩⟩,
        ⟨⟨true,1251854⟩,⟨true,1242884⟩⟩, ⟨⟨false,131449⟩,⟨false,132838⟩⟩,
        ⟨⟨true,14371⟩,⟨true,13874⟩⟩, ⟨⟨false,1344⟩,⟨false,1753⟩⟩, ⟨⟨true,406⟩,⟨true,13⟩⟩], [
        ⟨⟨false,13497090629648⟩,⟨false,13510391045717⟩⟩,
        ⟨⟨true,1191582099999⟩,⟨true,1189281635976⟩⟩,
        ⟨⟨false,112669287649⟩,⟨false,112983153751⟩⟩,
        ⟨⟨true,11123623814⟩,⟨true,11083534469⟩⟩, ⟨⟨false,1117145469⟩,⟨false,1122109595⟩⟩,
        ⟨⟨true,115176402⟩,⟨true,114572187⟩⟩, ⟨⟨false,11905681⟩,⟨false,11978659⟩⟩,
        ⟨⟨true,1258942⟩,⟨true,1249928⟩⟩, ⟨⟨false,132201⟩,⟨false,133595⟩⟩,
        ⟨⟨true,14455⟩,⟨true,13953⟩⟩, ⟨⟨false,1355⟩,⟨false,1762⟩⟩, ⟨⟨true,406⟩,⟨true,13⟩⟩,
        ⟨⟨true,123⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13604436543405⟩,⟨false,13617753665770⟩⟩, [
        ⟨⟨false,13548149784580⟩,⟨false,13561488704689⟩⟩,
        ⟨⟨true,1185467563736⟩,⟨true,1183163980712⟩⟩,
        ⟨⟨false,112116312515⟩,⟨false,112429479932⟩⟩,
        ⟨⟨true,11066231225⟩,⟨true,11026268809⟩⟩, ⟨⟨false,1111200648⟩,⟨false,1116146470⟩⟩,
        ⟨⟨true,114549747⟩,⟨true,113947942⟩⟩, ⟨⟨false,11839573⟩,⟨false,11912276⟩⟩,
        ⟨⟨true,1251871⟩,⟨true,1242853⟩⟩, ⟨⟨false,131433⟩,⟨false,132870⟩⟩,
        ⟨⟨true,14388⟩,⟨true,13843⟩⟩, ⟨⟨false,1328⟩,⟨false,1785⟩⟩, ⟨⟨true,423⟩,⟨false,18⟩⟩], [
        ⟨⟨false,13604436543405⟩,⟨false,13617753665770⟩⟩,
        ⟨⟨true,1191006409677⟩,⟨true,1188699983342⟩⟩,
        ⟨⟨false,112674250103⟩,⟨false,112988188157⟩⟩,
        ⟨⟨true,11123575694⟩,⟨true,11083485324⟩⟩, ⟨⟨false,1117145951⟩,⟨false,1122110136⟩⟩,
        ⟨⟨true,115176417⟩,⟨true,114572154⟩⟩, ⟨⟨false,11905665⟩,⟨false,11978691⟩⟩,
        ⟨⟨true,1258959⟩,⟨true,1249897⟩⟩, ⟨⟨false,132185⟩,⟨false,133627⟩⟩,
        ⟨⟨true,14472⟩,⟨true,13922⟩⟩, ⟨⟨false,1339⟩,⟨false,1794⟩⟩, ⟨⟨true,423⟩,⟨false,18⟩⟩,
        ⟨⟨true,139⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13668152301672⟩,⟨false,13681489421227⟩⟩, [
        ⟨⟨false,13611852152622⟩,⟨false,13625211137710⟩⟩,
        ⟨⟨true,1184192871508⟩,⟨true,1181885299893⟩⟩,
        ⟨⟨false,112142947430⟩,⟨false,112456263821⟩⟩,
        ⟨⟨true,11065652391⟩,⟨true,11025685154⟩⟩, ⟨⟨false,1111213651⟩,⟨false,1116159654⟩⟩,
        ⟨⟨true,114549469⟩,⟨true,113947611⟩⟩, ⟨⟨false,11839559⟩,⟨false,11912310⟩⟩,
        ⟨⟨true,1251887⟩,⟨true,1242821⟩⟩, ⟨⟨false,131417⟩,⟨false,132902⟩⟩,
        ⟨⟨true,14404⟩,⟨true,13811⟩⟩, ⟨⟨false,1312⟩,⟨false,1817⟩⟩, ⟨⟨true,439⟩,⟨false,50⟩⟩], [
        ⟨⟨false,13668152301672⟩,⟨false,13681489421227⟩⟩,
        ⟨⟨true,1189731426402⟩,⟨true,1187421012252⟩⟩,
        ⟨⟨false,112700891566⟩,⟨false,113014978593⟩⟩,
        ⟨⟨true,11122996706⟩,⟨true,11082901515⟩⟩, ⟨⟨false,1117158960⟩,⟨false,1122123326⟩⟩,
        ⟨⟨true,115176139⟩,⟨true,114571823⟩⟩, ⟨⟨false,11905651⟩,⟨false,11978725⟩⟩,
        ⟨⟨true,1258975⟩,⟨true,1249865⟩⟩, ⟨⟨false,132169⟩,⟨false,133659⟩⟩,
        ⟨⟨true,14488⟩,⟨true,13890⟩⟩, ⟨⟨false,1323⟩,⟨false,1826⟩⟩, ⟨⟨true,439⟩,⟨false,50⟩⟩,
        ⟨⟨true,155⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13705653544923⟩,⟨false,13719008534945⟩⟩, [
        ⟨⟨false,13649330365495⟩,⟨false,13662707290597⟩⟩,
        ⟨⟨true,1182891031556⟩,⟨true,1180580674895⟩⟩,
        ⟨⟨false,112188835888⟩,⟨false,112502327984⟩⟩,
        ⟨⟨true,11064011386⟩,⟨true,11024035247⟩⟩, ⟨⟨false,1111273131⟩,⟨false,1116219592⟩⟩,
        ⟨⟨true,114547306⟩,⟨true,113945382⟩⟩, ⟨⟨false,11839616⟩,⟨false,11912415⟩⟩,
        ⟨⟨true,1251903⟩,⟨true,1242789⟩⟩, ⟨⟨false,131401⟩,⟨false,132934⟩⟩,
        ⟨⟨true,14420⟩,⟨true,13779⟩⟩, ⟨⟨false,1296⟩,⟨false,1849⟩⟩, ⟨⟨true,455⟩,⟨false,82⟩⟩], [
        ⟨⟨false,13705653544923⟩,⟨false,13719008534945⟩⟩,
        ⟨⟨true,1188428762929⟩,⟨true,1186115564775⟩⟩,
        ⟨⟨false,112746809886⟩,⟨false,113061072624⟩⟩,
        ⟨⟨true,11121354604⟩,⟨true,11081250510⟩⟩, ⟨⟨false,1117218480⟩,⟨false,1122183307⟩⟩,
        ⟨⟨true,115173974⟩,⟨true,114569593⟩⟩, ⟨⟨false,11905708⟩,⟨false,11978830⟩⟩,
        ⟨⟨true,1258991⟩,⟨true,1249833⟩⟩, ⟨⟨false,132153⟩,⟨false,133691⟩⟩,
        ⟨⟨true,14504⟩,⟨true,13858⟩⟩, ⟨⟨false,1307⟩,⟨false,1858⟩⟩, ⟨⟨true,455⟩,⟨false,82⟩⟩,
        ⟨⟨true,171⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13727540328607⟩,⟨false,13740909406553⟩⟩, [
        ⟨⟨false,13671190043096⟩,⟨false,13684581110649⟩⟩,
        ⟨⟨true,1181808111172⟩,⟨true,1179495767611⟩⟩,
        ⟨⟨false,112242874232⟩,⟨false,112556536010⟩⟩,
        ⟨⟨true,11061295075⟩,⟨true,11021307006⟩⟩, ⟨⟨false,1111410637⟩,⟨false,1116357907⟩⟩,
        ⟨⟨true,114540319⟩,⟨true,113938298⟩⟩, ⟨⟨false,11839952⟩,⟨false,11912802⟩⟩,
        ⟨⟨true,1251909⟩,⟨true,1242747⟩⟩, ⟨⟨false,131385⟩,⟨false,132966⟩⟩,
        ⟨⟨true,14436⟩,⟨true,13747⟩⟩, ⟨⟨false,1280⟩,⟨false,1881⟩⟩, ⟨⟨true,471⟩,⟨false,114⟩⟩], [
        ⟨⟨false,13727540328607⟩,⟨false,13740909406553⟩⟩,
        ⟨⟨true,1187344480080⟩,⟨true,1185029295930⟩⟩,
        ⟨⟨false,112800917213⟩,⟨false,113115349664⟩⟩,
        ⟨⟨true,11118634775⟩,⟨true,11078518747⟩⟩, ⟨⟨false,1117356167⟩,⟨false,1122321802⟩⟩,
        ⟨⟨true,115166977⟩,⟨true,114562501⟩⟩, ⟨⟨false,11906045⟩,⟨false,11979217⟩⟩,
        ⟨⟨true,1258997⟩,⟨true,1249791⟩⟩, ⟨⟨false,132137⟩,⟨false,133723⟩⟩,
        ⟨⟨true,14520⟩,⟨true,13826⟩⟩, ⟨⟨false,1291⟩,⟨false,1890⟩⟩, ⟨⟨true,471⟩,⟨false,114⟩⟩,
        ⟨⟨true,187⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13740206801387⟩,⟨false,13753586206065⟩⟩, [
        ⟨⟨false,13683830091264⟩,⟨false,13697231521658⟩⟩,
        ⟨⟨true,1180993841701⟩,⟨true,1178680053472⟩⟩,
        ⟨⟨false,112295556841⟩,⟨false,112609367636⟩⟩,
        ⟨⟨true,11057871594⟩,⟨true,11017870244⟩⟩, ⟨⟨false,1111634065⟩,⟨false,1116582462⟩⟩,
        ⟨⟨true,114525696⟩,⟨true,113923542⟩⟩, ⟨⟨false,11840890⟩,⟨false,11913798⟩⟩,
        ⟨⟨true,1251869⟩,⟨true,1242658⟩⟩, ⟨⟨false,131369⟩,⟨false,132998⟩⟩,
        ⟨⟨true,14452⟩,⟨true,13715⟩⟩, ⟨⟨false,1264⟩,⟨false,1913⟩⟩, ⟨⟨true,487⟩,⟨false,146⟩⟩], [
        ⟨⟨false,13740206801387⟩,⟨false,13753586206065⟩⟩,
        ⟨⟨true,1186528493413⟩,⟨true,1184211865193⟩⟩,
        ⟨⟨false,112853711896⟩,⟨false,113168293448⟩⟩,
        ⟨⟨true,11115203948⟩,⟨true,11075074626⟩⟩, ⟨⟨false,1117580078⟩,⟨false,1122546841⟩⟩,
        ⟨⟨true,115152320⟩,⟨true,114547712⟩⟩, ⟨⟨false,11906987⟩,⟨false,11980214⟩⟩,
        ⟨⟨true,1258956⟩,⟨true,1249702⟩⟩, ⟨⟨false,132121⟩,⟨false,133755⟩⟩,
        ⟨⟨true,14536⟩,⟨true,13794⟩⟩, ⟨⟨false,1275⟩,⟨false,1922⟩⟩, ⟨⟨true,487⟩,⟨false,146⟩⟩,
        ⟨⟨true,203⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13747475671526⟩,⟨false,13760862282251⟩⟩, [
        ⟨⟨false,13691075991133⟩,⟨false,13704484647945⟩⟩,
        ⟨⟨true,1180418691860⟩,⟨true,1178103856749⟩⟩,
        ⟨⟨false,112341341956⟩,⟨false,112655276098⟩⟩,
        ⟨⟨true,11054216268⟩,⟨true,11014201712⟩⟩, ⟨⟨false,1111926736⟩,⟨false,1116876479⟩⟩,
        ⟨⟨true,114502214⟩,⟨true,113899889⟩⟩, ⟨⟨false,11842758⟩,⟨false,11915727⟩⟩,
        ⟨⟨true,1251739⟩,⟨true,1242479⟩⟩, ⟨⟨false,131356⟩,⟨false,133033⟩⟩,
        ⟨⟨true,14468⟩,⟨true,13683⟩⟩, ⟨⟨false,1248⟩,⟨false,1945⟩⟩, ⟨⟨true,503⟩,⟨false,178⟩⟩], [
        ⟨⟨false,13747475671526⟩,⟨false,13760862282251⟩⟩,
        ⟨⟨true,1185951509641⟩,⟨true,1183633834580⟩⟩,
        ⟨⟨false,112899643848⟩,⟨false,113214348889⟩⟩,
        ⟨⟨true,11111536830⟩,⟨true,11071394283⟩⟩, ⟨⟨false,1117873698⟩,⟨false,1122841811⟩⟩,
        ⟨⟨true,115128761⟩,⟨true,114523982⟩⟩, ⟨⟨false,11908862⟩,⟨false,11982149⟩⟩,
        ⟨⟨true,1258826⟩,⟨true,1249523⟩⟩, ⟨⟨false,132108⟩,⟨false,133790⟩⟩,
        ⟨⟨true,14552⟩,⟨true,13762⟩⟩, ⟨⟨false,1259⟩,⟨false,1954⟩⟩, ⟨⟨true,503⟩,⟨false,178⟩⟩,
        ⟨⟨true,219⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13751612005454⟩,⟨false,13765003463567⟩⟩, [
        ⟨⟨false,13695193865387⟩,⟨false,13708607378857⟩⟩,
        ⟨⟨true,1180029933037⟩,⟨true,1177714353454⟩⟩,
        ⟨⟨false,112378119872⟩,⟨false,112692152193⟩⟩,
        ⟨⟨true,11050729801⟩,⟨true,11010703070⟩⟩, ⟨⟨false,1112257925⟩,⟨false,1117209120⟩⟩,
        ⟨⟨true,114470708⟩,⟨true,113868177⟩⟩, ⟨⟨false,11845741⟩,⟨false,11918775⟩⟩,
        ⟨⟨true,1251476⟩,⟨true,1242166⟩⟩, ⟨⟨false,131360⟩,⟨false,133085⟩⟩,
        ⟨⟨true,14484⟩,⟨true,13651⟩⟩, ⟨⟨false,1232⟩,⟨false,1977⟩⟩, ⟨⟨true,519⟩,⟨false,210⟩⟩], [
        ⟨⟨false,13751612005454⟩,⟨false,13765003463567⟩⟩,
        ⟨⟨true,1185561000819⟩,⟨true,1183242580819⟩⟩,
        ⟨⟨false,112936588007⟩,⟨false,113251391410⟩⟩,
        ⟨⟨true,11108034537⟩,⟨true,11067879785⟩⟩, ⟨⟨false,1118206397⟩,⟨false,1123175966⟩⟩,
        ⟨⟨true,115097111⟩,⟨true,114492121⟩⟩, ⟨⟨false,11911862⟩,⟨false,11985212⟩⟩,
        ⟨⟨true,1258561⟩,⟨true,1249209⟩⟩, ⟨⟨false,132112⟩,⟨false,133842⟩⟩,
        ⟨⟨true,14568⟩,⟨true,13730⟩⟩, ⟨⟨false,1243⟩,⟨false,1986⟩⟩, ⟨⟨true,519⟩,⟨false,210⟩⟩,
        ⟨⟨true,235⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13753946010221⟩,⟨false,13767340635411⟩⟩, [
        ⟨⟨false,13697513873682⟩,⟨false,13710930556591⟩⟩,
        ⟨⟨true,1179775858858⟩,⟨true,1177459761125⟩⟩,
        ⟨⟨false,112405987940⟩,⟨false,112720096224⟩⟩,
        ⟨⟨true,11047668374⟩,⟨true,11007631060⟩⟩, ⟨⟨false,1112594748⟩,⟨false,1117547387⟩⟩,
        ⟨⟨true,114433611⟩,⟨true,113830850⟩⟩, ⟨⟨false,11849814⟩,⟨false,11922920⟩⟩,
        ⟨⟨true,1251048⟩,⟨true,1241686⟩⟩, ⟨⟨false,131385⟩,⟨false,133158⟩⟩,
        ⟨⟨true,14500⟩,⟨true,13619⟩⟩, ⟨⟨false,1216⟩,⟨false,2009⟩⟩, ⟨⟨true,535⟩,⟨false,242⟩⟩], [
        ⟨⟨false,13753946010221⟩,⟨false,13767340635411⟩⟩,
        ⟨⟨true,1185305389023⟩,⟨true,1182986450072⟩⟩,
        ⟨⟨false,112964625257⟩,⟨false,113279504834⟩⟩,
        ⟨⟨true,11104954466⟩,⟨true,11064789093⟩⟩, ⟨⟨false,1118545277⟩,⟨false,1123516296⟩⟩,
        ⟨⟨true,115059787⟩,⟨true,114454568⟩⟩, ⟨⟨false,11915961⟩,⟨false,11989382⟩⟩,
        ⟨⟨true,1258129⟩,⟨true,1248727⟩⟩, ⟨⟨false,132137⟩,⟨false,133916⟩⟩,
        ⟨⟨true,14584⟩,⟨true,13698⟩⟩, ⟨⟨false,1227⟩,⟨false,2018⟩⟩, ⟨⟨true,535⟩,⟨false,242⟩⟩,
        ⟨⟨true,251⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,549755813888⟩,⟨false,559572881993⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,549755813888⟩,⟨false,559572881993⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z84B0
