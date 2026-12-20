import Discharge.CalEarly.P3Z95D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z95B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z95D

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

private def midA : Iv := ⟨⟨false,22721585474711⟩,⟨false,22723624857467⟩⟩
private def halfA : Iv := ⟨⟨false,4016233591718⟩,⟨false,4016296972521⟩⟩
private def midB : Iv := ⟨⟨false,30754937147423⟩,⟨false,30755988529203⟩⟩
private def halfB : Iv := ⟨⟨false,4016066699213⟩,⟨false,4017118080993⟩⟩
private def midDiff : Iv := ⟨⟨true,8033351672714⟩,⟨true,8032363671732⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141654548624⟩,⟨true,4141596654964⟩⟩,
    ⟨⟨false,132064665003⟩,⟨false,132065593893⟩⟩, ⟨⟨false,1181383084⟩,⟨false,1181474006⟩⟩,
    ⟨⟨true,13611731⟩,⟨true,13611596⟩⟩, ⟨⟨true,1049397⟩,⟨true,1049305⟩⟩,
    ⟨⟨false,10881⟩,⟨false,10885⟩⟩, ⟨⟨false,1366⟩,⟨false,1370⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141599232787⟩,⟨false,4141652006643⟩⟩,
    ⟨⟨false,127430136962⟩,⟨false,127466165390⟩⟩, ⟨⟨false,1374877501⟩,⟨false,1375550620⟩⟩,
    ⟨⟨true,10961641⟩,⟨true,10948757⟩⟩, ⟨⟨true,1159871⟩,⟨true,1158579⟩⟩,
    ⟨⟨false,3841⟩,⟨false,3866⟩⟩, ⟨⟨false,1664⟩,⟨false,1672⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1850217944963⟩,⟨false,1850828096074⟩⟩, [
        ⟨⟨false,1838600605964⟩,⟨false,1839217238795⟩⟩,
        ⟨⟨true,206292233948⟩,⟨true,206119104972⟩⟩,
        ⟨⟨false,23139082828⟩,⟨false,23170427867⟩⟩, ⟨⟨true,2606043380⟩,⟨true,2601154347⟩⟩,
        ⟨⟨false,292800834⟩,⟨false,293507921⟩⟩, ⟨⟨true,33101074⟩,⟨true,33003334⟩⟩,
        ⟨⟨false,3724892⟩,⟨false,3738025⟩⟩, ⟨⟨true,422694⟩,⟨true,420937⟩⟩,
        ⟨⟨false,47620⟩,⟨false,47872⟩⟩, ⟨⟨true,5450⟩,⟨true,5373⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1850217944963⟩,⟨false,1850828096074⟩⟩,
        ⟨⟨true,207598151913⟩,⟨true,207425065545⟩⟩,
        ⟨⟨false,23286090400⟩,⟨false,23317509351⟩⟩, ⟨⟨true,2622630990⟩,⟨true,2617724586⟩⟩,
        ⟨⟨false,294671047⟩,⟨false,295381128⟩⟩, ⟨⟨true,33312887⟩,⟨true,33214688⟩⟩,
        ⟨⟨false,3748808⟩,⟨false,3762006⟩⟩, ⟨⟨true,425411⟩,⟨true,423649⟩⟩,
        ⟨⟨false,47924⟩,⟨false,48179⟩⟩, ⟨⟨true,5482⟩,⟨true,5408⟩⟩,
        ⟨⟨false,591⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3195326665023⟩,⟨false,3196329194264⟩⟩, [
        ⟨⟨false,3177301361343⟩,⟨false,3178314996360⟩⟩,
        ⟨⟨true,337041566376⟩,⟨true,336754035385⟩⟩,
        ⟨⟨false,35910243615⟩,⟨false,35960338440⟩⟩, ⟨⟨true,3859438885⟩,⟨true,3851955809⟩⟩,
        ⟨⟨false,415523114⟩,⟨false,416560740⟩⟩, ⟨⟨true,45203346⟩,⟨true,45065454⟩⟩,
        ⟨⟨false,4912497⟩,⟨false,4930382⟩⟩, ⟨⟨true,540385⟩,⟨true,538049⟩⟩,
        ⟨⟨false,59171⟩,⟨false,59526⟩⟩, ⟨⟨true,6625⟩,⟨true,6493⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3195326665023⟩,⟨false,3196329194264⟩⟩,
        ⟨⟨true,338975009968⟩,⟨true,338687593699⟩⟩,
        ⟨⟨false,36118828360⟩,⟨false,36169028193⟩⟩, ⟨⟨true,3882085729⟩,⟨true,3874578397⟩⟩,
        ⟨⟨false,417989239⟩,⟨false,419030920⟩⟩, ⟨⟨true,45474074⟩,⟨true,45335584⟩⟩,
        ⟨⟨false,4942218⟩,⟨false,4960186⟩⟩, ⟨⟨true,543679⟩,⟨true,541336⟩⟩,
        ⟨⟨false,59532⟩,⟨false,59890⟩⟩, ⟨⟨true,6664⟩,⟨true,6532⟩⟩,
        ⟨⟨false,680⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4165105487463⟩,⟨false,4166354039127⟩⟩, [
        ⟨⟨false,4143733470407⟩,⟨false,4144996237802⟩⟩,
        ⟨⟨true,417321134306⟩,⟨true,416958335199⟩⟩,
        ⟨⟨false,42583431465⟩,⟨false,42644450514⟩⟩, ⟨⟨true,4417374852⟩,⟨true,4408581620⟩⟩,
        ⟨⟨false,462067724⟩,⟨false,463249142⟩⟩, ⟨⟨true,49119850⟩,⟨true,48966932⟩⟩,
        ⟨⟨false,5240293⟩,⟨false,5259723⟩⟩, ⟨⟨true,568157⟩,⟨true,565641⟩⟩,
        ⟨⟨false,61477⟩,⟨false,61895⟩⟩, ⟨⟨true,6849⟩,⟨true,6665⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4165105487463⟩,⟨false,4166354039127⟩⟩,
        ⟨⟨true,419533678024⟩,⟨true,419171052368⟩⟩,
        ⟨⟨false,42815359418⟩,⟨false,42876495757⟩⟩, ⟨⟨true,4441980903⟩,⟨true,4433160909⟩⟩,
        ⟨⟨false,464698256⟩,⟨false,465884064⟩⟩, ⟨⟨true,49404461⟩,⟨true,49250908⟩⟩,
        ⟨⟨false,5271182⟩,⟨false,5290701⟩⟩, ⟨⟨true,571551⟩,⟨true,569027⟩⟩,
        ⟨⟨false,61847⟩,⟨false,62267⟩⟩, ⟨⟨true,6890⟩,⟨true,6705⟩⟩,
        ⟨⟨false,673⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4858481497599⟩,⟨false,4859879623148⟩⟩, [
        ⟨⟨false,4835484130849⟩,⟨false,4836898437758⟩⟩,
        ⟨⟨true,464635824142⟩,⟨true,464223585415⟩⟩,
        ⟨⟨false,45825223164⟩,⟨false,45892396666⟩⟩, ⟨⟨true,4641170829⟩,⟨true,4631757876⟩⟩,
        ⟨⟨false,477488027⟩,⟨false,478726235⟩⟩, ⟨⟨true,50194043⟩,⟨true,50036164⟩⟩,
        ⟨⟨false,5314672⟩,⟨false,5334553⟩⟩, ⟨⟨true,573406⟩,⟨true,570812⟩⟩,
        ⟨⟨false,61817⟩,⟨false,62286⟩⟩, ⟨⟨true,6898⟩,⟨true,6666⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4858481497599⟩,⟨false,4859879623148⟩⟩,
        ⟨⟨true,466960226663⟩,⟨true,466548197875⟩⟩,
        ⟨⟨false,46064882538⟩,⟨false,46132177829⟩⟩, ⟨⟨true,4666313794⟩,⟨true,4656873267⟩⟩,
        ⟨⟨false,480155859⟩,⟨false,481398554⟩⟩, ⟨⟨true,50481266⟩,⟨true,50322745⟩⟩,
        ⟨⟨false,5345745⟩,⟨false,5365712⟩⟩, ⟨⟨true,576813⟩,⟨true,574212⟩⟩,
        ⟨⟨false,62188⟩,⟨false,62659⟩⟩, ⟨⟨true,6939⟩,⟨true,6706⟩⟩,
        ⟨⟨false,657⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5350119827002⟩,⟨false,5351605363123⟩⟩, [
        ⟨⟨false,5326411067634⟩,⟨false,5327913936010⟩⟩,
        ⟨⟨true,490979272455⟩,⟨true,490534542623⟩⟩,
        ⟨⟨false,47244152480⟩,⟨false,47314629770⟩⟩, ⟨⟨true,4718423512⟩,⟨true,4708744069⟩⟩,
        ⟨⟨false,481689478⟩,⟨false,482947192⟩⟩, ⟨⟨true,50425988⟩,⟨true,50266724⟩⟩,
        ⟨⟨false,5327377⟩,⟨false,5347384⟩⟩, ⟨⟨true,574139⟩,⟨true,571494⟩⟩,
        ⟨⟨false,61832⟩,⟨false,62349⟩⟩, ⟨⟨true,6930⟩,⟨true,6650⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5350119827002⟩,⟨false,5351605363123⟩⟩,
        ⟨⟨true,493342254454⟩,⟨true,492897752800⟩⟩,
        ⟨⟨false,47485918299⟩,⟨false,47556518878⟩⟩, ⟨⟨true,4743682303⟩,⟨true,4733975063⟩⟩,
        ⟨⟨false,484363690⟩,⟨false,485625908⟩⟩, ⟨⟨true,50713568⟩,⟨true,50553660⟩⟩,
        ⟨⟨false,5358471⟩,⟨false,5378559⟩⟩, ⟨⟨true,577548⟩,⟨true,574894⟩⟩,
        ⟨⟨false,62203⟩,⟨false,62722⟩⟩, ⟨⟨true,6971⟩,⟨true,6690⟩⟩,
        ⟨⟨false,641⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5695823077739⟩,⟨false,5697356983892⟩⟩, [
        ⟨⟨false,5671850450487⟩,⟨false,5673402293562⟩⟩,
        ⟨⟨true,504401267829⟩,⟨true,503935112748⟩⟩,
        ⟨⟨false,47770252330⟩,⟨false,47842371607⟩⟩, ⟨⟨true,4739412603⟩,⟨true,4729634765⟩⟩,
        ⟨⟨false,482527913⟩,⟨false,483790994⟩⟩, ⟨⟨true,50460264⟩,⟨true,50300696⟩⟩,
        ⟨⟨false,5328744⟩,⟨false,5348811⟩⟩, ⟨⟨true,574222⟩,⟨true,571527⟩⟩,
        ⟨⟨false,61816⟩,⟨false,62381⟩⟩, ⟨⟨true,6962⟩,⟨true,6634⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5695823077739⟩,⟨false,5697356983892⟩⟩,
        ⟨⟨true,506774720536⟩,⟨true,506308800603⟩⟩,
        ⟨⟨false,48012438671⟩,⟨false,48084681660⟩⟩, ⟨⟨true,4764688489⟩,⟨true,4754882801⟩⟩,
        ⟨⟨false,485202823⟩,⟨false,486470412⟩⟩, ⟨⟨true,50747872⟩,⟨true,50587660⟩⟩,
        ⟨⟨false,5359838⟩,⟨false,5379986⟩⟩, ⟨⟨true,577631⟩,⟨true,574927⟩⟩,
        ⟨⟨false,62187⟩,⟨false,62754⟩⟩, ⟨⟨true,7003⟩,⟨true,6674⟩⟩,
        ⟨⟨false,625⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5936892428391⟩,⟨false,5938450944879⟩⟩, [
        ⟨⟨false,5912848321448⟩,⟨false,5914425036191⟩⟩,
        ⟨⟨true,510180778827⟩,⟨true,509700405784⟩⟩,
        ⟨⟨false,47912575054⟩,⟨false,47985397801⟩⟩, ⟨⟨true,4743052721⟩,⟨true,4733247631⟩⟩,
        ⟨⟨false,482621849⟩,⟨false,483885932⟩⟩, ⟨⟨true,50462808⟩,⟨true,50303169⟩⟩,
        ⟨⟨false,5328787⟩,⟨false,5348903⟩⟩, ⟨⟨true,574254⟩,⟨true,571511⟩⟩,
        ⟨⟨false,61800⟩,⟨false,62413⟩⟩, ⟨⟨true,6994⟩,⟨true,6618⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5936892428391⟩,⟨false,5938450944879⟩⟩,
        ⟨⟨true,512556044273⟩,⟨true,512075908003⟩⟩,
        ⟨⟨false,48154808578⟩,⟨false,48227755124⟩⟩, ⟨⟨true,4768329868⟩,⟨true,4758496919⟩⟩,
        ⟨⟨false,485296794⟩,⟨false,486565381⟩⟩, ⟨⟨true,50750419⟩,⟨true,50590135⟩⟩,
        ⟨⟨false,5359881⟩,⟨false,5380078⟩⟩, ⟨⟨true,577663⟩,⟨true,574911⟩⟩,
        ⟨⟨false,62171⟩,⟨false,62786⟩⟩, ⟨⟨true,7035⟩,⟨true,6658⟩⟩,
        ⟨⟨false,609⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6103602307922⟩,⟨false,6105171544806⟩⟩, [
        ⟨⟨false,6079549857045⟩,⟨false,6081137354052⟩⟩,
        ⟨⟨true,511687982413⟩,⟨true,511198089384⟩⟩,
        ⟨⟨false,47929102306⟩,⟨false,48002121275⟩⟩, ⟨⟨true,4743258205⟩,⟨true,4733449530⟩⟩,
        ⟨⟨false,482624445⟩,⟨false,483888626⟩⟩, ⟨⟨true,50462871⟩,⟨true,50303184⟩⟩,
        ⟨⟨false,5328771⟩,⟨false,5348935⟩⟩, ⟨⟨true,574286⟩,⟨true,571495⟩⟩,
        ⟨⟨false,61784⟩,⟨false,62445⟩⟩, ⟨⟨true,7026⟩,⟨true,6602⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6103602307922⟩,⟨false,6105171544806⟩⟩,
        ⟨⟨true,514063349693⟩,⟨true,513573693466⟩⟩,
        ⟨⟨false,48171337149⟩,⟨false,48244479927⟩⟩, ⟨⟨true,4768535371⟩,⟨true,4758698836⟩⟩,
        ⟨⟨false,485299390⟩,⟨false,486568076⟩⟩, ⟨⟨true,50750482⟩,⟨true,50590150⟩⟩,
        ⟨⟨false,5359865⟩,⟨false,5380110⟩⟩, ⟨⟨true,577695⟩,⟨true,574895⟩⟩,
        ⟨⟨false,62155⟩,⟨false,62818⟩⟩, ⟨⟨true,7067⟩,⟨true,6642⟩⟩,
        ⟨⟨false,593⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6217930508542⟩,⟨false,6219507054821⟩⟩, [
        ⟨⟨false,6193874921682⟩,⟨false,6195469759171⟩⟩,
        ⟨⟨true,511005983584⟩,⟨true,510509634373⟩⟩,
        ⟨⟨false,47935299832⟩,⟨false,48008405191⟩⟩, ⟨⟨true,4743194636⟩,⟨true,4733384657⟩⟩,
        ⟨⟨false,482625126⟩,⟨false,483889366⟩⟩, ⟨⟨true,50462884⟩,⟨true,50303149⟩⟩,
        ⟨⟨false,5328755⟩,⟨false,5348967⟩⟩, ⟨⟨true,574303⟩,⟨true,571464⟩⟩,
        ⟨⟨false,61768⟩,⟨false,62477⟩⟩, ⟨⟨true,7043⟩,⟨true,6571⟩⟩,
        ⟨⟨false,572⟩,⟨false,1013⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6217930508542⟩,⟨false,6219507054821⟩⟩,
        ⟨⟨true,513381318606⟩,⟨true,512885206493⟩⟩,
        ⟨⟨false,48177535029⟩,⟨false,48250764201⟩⟩, ⟨⟨true,4768471798⟩,⟨true,4758633958⟩⟩,
        ⟨⟨false,485300072⟩,⟨false,486568816⟩⟩, ⟨⟨true,50750495⟩,⟨true,50590115⟩⟩,
        ⟨⟨false,5359849⟩,⟨false,5380142⟩⟩, ⟨⟨true,577712⟩,⟨true,574864⟩⟩,
        ⟨⟨false,62139⟩,⟨false,62850⟩⟩, ⟨⟨true,7084⟩,⟨true,6611⟩⟩,
        ⟨⟨false,577⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6295683475357⟩,⟨false,6297268273441⟩⟩, [
        ⟨⟨false,6271609861507⟩,⟨false,6273213036325⟩⟩,
        ⟨⟨true,509370515778⟩,⟨true,508869726427⟩⟩,
        ⟨⟨false,47971174416⟩,⟨false,48044457861⟩⟩, ⟨⟨true,4742377582⟩,⟨true,4732561401⟩⟩,
        ⟨⟨false,482644347⟩,⟨false,483908810⟩⟩, ⟨⟨true,50462442⟩,⟨true,50302656⟩⟩,
        ⟨⟨false,5328745⟩,⟨false,5349005⟩⟩, ⟨⟨true,574319⟩,⟨true,571432⟩⟩,
        ⟨⟨false,61752⟩,⟨false,62509⟩⟩, ⟨⟨true,7059⟩,⟨true,6539⟩⟩,
        ⟨⟨false,556⟩,⟨false,1045⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6295683475357⟩,⟨false,6297268273441⟩⟩,
        ⟨⟨true,511745440110⟩,⟨true,511244888975⟩⟩,
        ⟨⟨false,48213419283⟩,⟨false,48286826536⟩⟩, ⟨⟨true,4767654511⟩,⟨true,4757810469⟩⟩,
        ⟨⟨false,485319298⟩,⟨false,486588264⟩⟩, ⟨⟨true,50750053⟩,⟨true,50589622⟩⟩,
        ⟨⟨false,5359839⟩,⟨false,5380180⟩⟩, ⟨⟨true,577728⟩,⟨true,574832⟩⟩,
        ⟨⟨false,62123⟩,⟨false,62882⟩⟩, ⟨⟨true,7100⟩,⟨true,6579⟩⟩,
        ⟨⟨false,561⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6348123310248⟩,⟨false,6349715902729⟩⟩, [
        ⟨⟨false,6324014786755⟩,⟨false,6325625855089⟩⟩,
        ⟨⟨true,507474553218⟩,⟨true,506970675047⟩⟩,
        ⟨⟨false,48040763785⟩,⟨false,48114259825⟩⟩, ⟨⟨true,4739787348⟩,⟨true,4729959561⟩⟩,
        ⟨⟨false,482742038⟩,⟨false,484007128⟩⟩, ⟨⟨true,50458733⟩,⟨true,50298871⟩⟩,
        ⟨⟨false,5328866⟩,⟨false,5349174⟩⟩, ⟨⟨true,574335⟩,⟨true,571400⟩⟩,
        ⟨⟨false,61736⟩,⟨false,62541⟩⟩, ⟨⟨true,7075⟩,⟨true,6507⟩⟩,
        ⟨⟨false,540⟩,⟨false,1077⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6348123310248⟩,⟨false,6349715902729⟩⟩,
        ⟨⟨true,509848178155⟩,⟨true,509344540020⟩⟩,
        ⟨⟨false,48283057677⟩,⟨false,48356677519⟩⟩, ⟨⟨true,4765062407⟩,⟨true,4755206751⟩⟩,
        ⟨⟨false,485417059⟩,⟨false,486686654⟩⟩, ⟨⟨true,50746340⟩,⟨true,50585835⟩⟩,
        ⟨⟨false,5359960⟩,⟨false,5380349⟩⟩, ⟨⟨true,577744⟩,⟨true,574800⟩⟩,
        ⟨⟨false,62107⟩,⟨false,62914⟩⟩, ⟨⟨true,7116⟩,⟨true,6547⟩⟩,
        ⟨⟨false,545⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6383197399772⟩,⟨false,6384796707315⟩⟩, [
        ⟨⟨false,6359042168728⟩,⟨false,6360660043556⟩⟩,
        ⟨⟨true,505674672940⟩,⟨true,505168624574⟩⟩,
        ⟨⟨false,48133918752⟩,⟨false,48207624439⟩⟩, ⟨⟨true,4734931277⟩,⟨true,4725087765⟩⟩,
        ⟨⟨false,482996944⟩,⟨false,484263151⟩⟩, ⟨⟨true,50445282⟩,⟨true,50285302⟩⟩,
        ⟨⟨false,5329561⟩,⟨false,5349919⟩⟩, ⟨⟨true,574320⟩,⟨true,571337⟩⟩,
        ⟨⟨false,61720⟩,⟨false,62573⟩⟩, ⟨⟨true,7091⟩,⟨true,6475⟩⟩,
        ⟨⟨false,524⟩,⟨false,1109⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6383197399772⟩,⟨false,6384796707315⟩⟩,
        ⟨⟨true,508045863164⟩,⟨true,507540056955⟩⟩,
        ⟨⟨false,48376340461⟩,⟨false,48450169958⟩⟩, ⟨⟨true,4760199580⟩,⟨true,4750328194⟩⟩,
        ⟨⟨false,485672323⟩,⟨false,486943035⟩⟩, ⟨⟨true,50732869⟩,⟨true,50572248⟩⟩,
        ⟨⟨false,5360655⟩,⟨false,5381096⟩⟩, ⟨⟨true,577729⟩,⟨true,574737⟩⟩,
        ⟨⟨false,62091⟩,⟨false,62946⟩⟩, ⟨⟨true,7132⟩,⟨true,6515⟩⟩,
        ⟨⟨false,529⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6406461820330⟩,⟨false,6408066585334⟩⟩, [
        ⟨⟨false,6382254657252⟩,⟨false,6383878064406⟩⟩,
        ⟨⟨true,504127423634⟩,⟨true,503619838977⟩⟩,
        ⟨⟨false,48237496114⟩,⟨false,48311389826⟩⟩, ⟨⟨true,4727967400⟩,⟨true,4718105755⟩⟩,
        ⟨⟨false,483467146⟩,⟨false,484734973⟩⟩, ⟨⟨true,50413421⟩,⟨true,50253260⟩⟩,
        ⟨⟨false,5331708⟩,⟨false,5352126⟩⟩, ⟨⟨true,574197⟩,⟨true,571164⟩⟩,
        ⟨⟨false,61706⟩,⟨false,62607⟩⟩, ⟨⟨true,7107⟩,⟨true,6443⟩⟩,
        ⟨⟨false,508⟩,⟨false,1141⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6406461820330⟩,⟨false,6408066585334⟩⟩,
        ⟨⟨true,506495122377⟩,⟨true,505987781906⟩⟩,
        ⟨⟨false,48480153581⟩,⟨false,48554171145⟩⟩, ⟨⟨true,4753219715⟩,⟨true,4743330184⟩⟩,
        ⟨⟨false,486143616⟩,⟨false,487415947⟩⟩, ⟨⟨true,50700933⟩,⟨true,50540135⟩⟩,
        ⟨⟨false,5362804⟩,⟨false,5383307⟩⟩, ⟨⟨true,577605⟩,⟨true,574562⟩⟩,
        ⟨⟨false,62077⟩,⟨false,62980⟩⟩, ⟨⟨true,7148⟩,⟨true,6483⟩⟩,
        ⟨⟨false,513⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6421764899204⟩,⟨false,6423373918873⟩⟩, [
        ⟨⟨false,6397506169551⟩,⟨false,6399133887861⟩⟩,
        ⟨⟨true,502876939498⟩,⟨true,502368251271⟩⟩,
        ⟨⟨false,48340317269⟩,⟨false,48414370501⟩⟩, ⟨⟨true,4719488432⟩,⟨true,4709608079⟩⟩,
        ⟨⟨false,484168357⟩,⟨false,485438199⟩⟩, ⟨⟨true,50355287⟩,⟨true,50194877⟩⟩,
        ⟨⟨false,5336519⟩,⟨false,5357006⟩⟩, ⟨⟨true,573818⟩,⟨true,570735⟩⟩,
        ⟨⟨false,61716⟩,⟨false,62665⟩⟩, ⟨⟨true,7123⟩,⟨true,6411⟩⟩,
        ⟨⟨false,492⟩,⟨false,1173⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6421764899204⟩,⟨false,6423373918873⟩⟩,
        ⟨⟨true,505240385845⟩,⟨true,504731943699⟩⟩,
        ⟨⟨false,48583326413⟩,⟨false,48657503577⟩⟩, ⟨⟨true,4744711577⟩,⟨true,4734803316⟩⟩,
        ⟨⟨false,486847254⟩,⟨false,488121603⟩⟩, ⟨⟨true,50642595⟩,⟨true,50481549⟩⟩,
        ⟨⟨false,5367634⟩,⟨false,5388204⟩⟩, ⟨⟨true,577224⟩,⟨true,574131⟩⟩,
        ⟨⟨false,62087⟩,⟨false,63038⟩⟩, ⟨⟨true,7164⟩,⟨true,6451⟩⟩,
        ⟨⟨false,497⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6431747555874⟩,⟨false,6433359787778⟩⟩, [
        ⟨⟨false,6407441448111⟩,⟨false,6409072418567⟩⟩,
        ⟨⟨true,501909356085⟩,⟨true,501399862312⟩⟩,
        ⟨⟨false,48434741512⟩,⟨false,48508925202⟩⟩, ⟨⟨true,4710254797⟩,⟨true,4700356497⟩⟩,
        ⟨⟨false,485073169⟩,⟨false,486345274⟩⟩, ⟨⟨true,50266462⟩,⟨true,50105739⟩⟩,
        ⟨⟨false,5345238⟩,⟨false,5365803⟩⟩, ⟨⟨true,572982⟩,⟨true,569845⟩⟩,
        ⟨⟨false,61777⟩,⟨false,62774⟩⟩, ⟨⟨true,7139⟩,⟨true,6379⟩⟩,
        ⟨⟨false,476⟩,⟨false,1205⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6431747555874⟩,⟨false,6433359787778⟩⟩,
        ⟨⟨true,504268169276⟩,⟨true,503758923010⟩⟩,
        ⟨⟨false,48678204659⟩,⟨false,48752512409⟩⟩, ⟨⟨true,4735433360⟩,⟨true,4725507116⟩⟩,
        ⟨⟨false,487756451⟩,⟨false,489033070⟩⟩, ⟨⟨true,50553337⟩,⟨true,50391978⟩⟩,
        ⟨⟨false,5376394⟩,⟨false,5397045⟩⟩, ⟨⟨true,576381⟩,⟨true,573236⟩⟩,
        ⟨⟨false,62148⟩,⟨false,63147⟩⟩, ⟨⟨true,7180⟩,⟨true,6419⟩⟩,
        ⟨⟨false,481⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6438205498664⟩,⟨false,6439820093212⟩⟩, [
        ⟨⟨false,6413858298080⟩,⟨false,6415491657672⟩⟩,
        ⟨⟨true,501185220365⟩,⟨true,500675140974⟩⟩,
        ⟨⟨false,48516585340⟩,⟨false,48590872815⟩⟩, ⟨⟨true,4700990366⟩,⟨true,4691075763⟩⟩,
        ⟨⟨false,486123488⟩,⟨false,487397978⟩⟩, ⟨⟨true,50147220⟩,⟨true,49986130⟩⟩,
        ⟨⟨false,5358776⟩,⟨false,5379433⟩⟩, ⟨⟨true,571461⟩,⟨true,568272⟩⟩,
        ⟨⟨false,61931⟩,⟨false,62976⟩⟩, ⟨⟨true,7143⟩,⟨true,6335⟩⟩,
        ⟨⟨false,460⟩,⟨false,1237⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6438205498664⟩,⟨false,6439820093212⟩⟩,
        ⟨⟨true,503539381873⟩,⟨true,503029550856⟩⟩,
        ⟨⟨false,48760575856⟩,⟨false,48834987568⟩⟩, ⟨⟨true,4726109050⟩,⟨true,4716166449⟩⟩,
        ⟨⟨false,488813579⟩,⟨false,490092593⟩⟩, ⟨⟨true,50433319⟩,⟨true,50271592⟩⟩,
        ⟨⟨false,5390024⟩,⟨false,5410763⟩⟩, ⟨⟨true,574848⟩,⟨true,571653⟩⟩,
        ⟨⟨false,62302⟩,⟨false,63349⟩⟩, ⟨⟨true,7184⟩,⟨true,6375⟩⟩,
        ⟨⟨false,465⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5053611223116⟩,⟨false,5059696481612⟩⟩, [
        ⟨⟨false,5024027604266⟩,⟨false,5030117953810⟩⟩,
        ⟨⟨true,544723236683⟩,⟨true,543643483355⟩⟩,
        ⟨⟨false,58906277375⟩,⟨false,59069485713⟩⟩, ⟨⟨true,6414078672⟩,⟨true,6391288115⟩⟩,
        ⟨⟨false,694365265⟩,⟨false,697401023⟩⟩, ⟨⟨true,75927788⟩,⟨true,75535802⟩⟩,
        ⟨⟨false,8227616⟩,⟨false,8277157⟩⟩, ⟨⟨true,903487⟩,⟨true,897297⟩⟩,
        ⟨⟨false,97964⟩,⟨false,98760⟩⟩, ⟨⟨true,10825⟩,⟨true,10690⟩⟩,
        ⟨⟨false,1145⟩,⟨false,1210⟩⟩, ⟨⟨true,155⟩,⟨true,103⟩⟩], [
        ⟨⟨false,5053611223116⟩,⟨false,5059696481612⟩⟩,
        ⟨⟨true,547935056543⟩,⟨true,546853308524⟩⟩,
        ⟨⟨false,59255003322⟩,⟨false,59418708775⟩⟩, ⟨⟨true,6452099743⟩,⟨true,6429224197⟩⟩,
        ⟨⟨false,698497434⟩,⟨false,701545859⟩⟩, ⟨⟨true,76380209⟩,⟨true,75986461⟩⟩,
        ⟨⟨false,8276826⟩,⟨false,8326604⟩⟩, ⟨⟨true,908896⟩,⟨true,902680⟩⟩,
        ⟨⟨false,98552⟩,⟨false,99356⟩⟩, ⟨⟨true,10891⟩,⟨true,10753⟩⟩,
        ⟨⟨false,1153⟩,⟨false,1218⟩⟩, ⟨⟨true,158⟩,⟨true,104⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8269026492118⟩,⟨false,8278505185619⟩⟩, [
        ⟨⟨false,8225133116748⟩,⟨false,8234623027152⟩⟩,
        ⟨⟨true,847125107930⟩,⟨true,845470441684⟩⟩,
        ⟨⟨false,87416153220⟩,⟨false,87658086598⟩⟩, ⟨⟨true,9121630348⟩,⟨true,9089042052⟩⟩,
        ⟨⟨false,950087219⟩,⟨false,954277943⟩⟩, ⟨⟨true,100341049⟩,⟨true,99817536⟩⟩,
        ⟨⟨false,10537135⟩,⟨false,10601325⟩⟩, ⟨⟨true,1125133⟩,⟨true,1117312⟩⟩,
        ⟨⟨false,118946⟩,⟨false,119944⟩⟩, ⟨⟨true,12876⟩,⟨true,12671⟩⟩,
        ⟨⟨false,1310⟩,⟨false,1429⟩⟩, ⟨⟨true,199⟩,⟨true,96⟩⟩], [
        ⟨⟨false,8269026492118⟩,⟨false,8278505185619⟩⟩,
        ⟨⟨true,851691598795⟩,⟨true,850034340883⟩⟩,
        ⟨⟨false,87893233728⟩,⟨false,88135834100⟩⟩, ⟨⟨true,9171866310⟩,⟨true,9139165970⟩⟩,
        ⟨⟨false,955378629⟩,⟨false,959585649⟩⟩, ⟨⟨true,100904362⟩,⟨true,100378639⟩⟩,
        ⟨⟨false,10596880⟩,⟨false,10661368⟩⟩, ⟨⟨true,1131555⟩,⟨true,1123701⟩⟩,
        ⟨⟨false,119627⟩,⟨false,120639⟩⟩, ⟨⟨true,12950⟩,⟨true,12744⟩⟩,
        ⟨⟨false,1320⟩,⟨false,1438⟩⟩, ⟨⟨true,202⟩,⟨true,97⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10297888537554⟩,⟨false,10309206710818⟩⟩, [
        ⟨⟨false,10247438605049⟩,⟨false,10258772744951⟩⟩,
        ⟨⟨true,1009791596249⟩,⟨true,1007836553951⟩⟩,
        ⟨⟨false,100484792351⟩,⟨false,100763403187⟩⟩,
        ⟨⟨true,10180088995⟩,⟨true,10143512908⟩⟩, ⟨⟨false,1035375257⟩,⟨false,1039973341⟩⟩,
        ⟨⟨true,107295724⟩,⟨true,106732149⟩⟩, ⟨⟨false,11099006⟩,⟨false,11167068⟩⟩,
        ⟨⟨true,1171274⟩,⟨true,1163057⟩⟩, ⟨⟨false,122658⟩,⟨false,123736⟩⟩,
        ⟨⟨true,13210⟩,⟨true,12951⟩⟩, ⟨⟨false,1310⟩,⟨false,1478⟩⟩, ⟨⟨true,231⟩,⟨true,80⟩⟩], [
        ⟨⟨false,10297888537554⟩,⟨false,10309206710818⟩⟩,
        ⟨⟨true,1014887252631⟩,⟨true,1012929486352⟩⟩,
        ⟨⟨false,101004662580⟩,⟨false,101283993596⟩⟩,
        ⟨⟨true,10233801925⟩,⟨true,10197105977⟩⟩, ⟨⟨false,1040948576⟩,⟨false,1045563881⟩⟩,
        ⟨⟨true,107882096⟩,⟨true,107316210⟩⟩, ⟨⟨false,11160627⟩,⟨false,11228995⟩⟩,
        ⟨⟨true,1177849⟩,⟨true,1169601⟩⟩, ⟨⟨false,123353⟩,⟨false,124443⟩⟩,
        ⟨⟨true,13287⟩,⟨true,13024⟩⟩, ⟨⟨false,1320⟩,⟨false,1487⟩⟩, ⟨⟨true,234⟩,⟨true,81⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11567433747614⟩,⟨false,11579714255371⟩⟩, [
        ⟨⟨false,11514188443346⟩,⟨false,11526487970687⟩⟩,
        ⟨⟨true,1093813262970⟩,⟨true,1091703762761⟩⟩,
        ⟨⟨false,106058032397⟩,⟨false,106353070401⟩⟩,
        ⟨⟨true,10553314586⟩,⟨true,10515221955⟩⟩, ⟨⟨false,1060254544⟩,⟨false,1064983004⟩⟩,
        ⟨⟨true,108977442⟩,⟨true,108403102⟩⟩, ⟨⟨false,11211591⟩,⟨false,11280546⟩⟩,
        ⟨⟨true,1178975⟩,⟨true,1170650⟩⟩, ⟨⟨false,123150⟩,⟨false,124280⟩⟩,
        ⟨⟨true,13270⟩,⟨true,12961⟩⟩, ⟨⟨false,1294⟩,⟨false,1510⟩⟩, ⟨⟨true,263⟩,⟨true,64⟩⟩], [
        ⟨⟨false,11567433747614⟩,⟨false,11579714255371⟩⟩,
        ⟨⟨true,1099095366259⟩,⟨true,1096983134337⟩⟩,
        ⟨⟨false,106590381476⟩,⟨false,106886154648⟩⟩,
        ⟨⟨true,10607867634⟩,⟨true,10569653144⟩⟩, ⟨⟨false,1065884340⟩,⟨false,1070630228⟩⟩,
        ⟨⟨true,109567653⟩,⟨true,108990979⟩⟩, ⟨⟨false,11273471⟩,⟨false,11342733⟩⟩,
        ⟨⟨true,1185565⟩,⟨true,1177211⟩⟩, ⟨⟨false,123848⟩,⟨false,124989⟩⟩,
        ⟨⟨true,13347⟩,⟨true,13034⟩⟩, ⟨⟨false,1304⟩,⟨false,1519⟩⟩, ⟨⟨true,266⟩,⟨true,65⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12355248355626⟩,⟨false,12368008990612⟩⟩, [
        ⟨⟨false,12300927680623⟩,⟨false,12313709029217⟩⟩,
        ⟨⟨true,1134837912668⟩,⟨true,1132650127751⟩⟩,
        ⟨⟨false,108202095017⟩,⟨false,108504103980⟩⟩,
        ⟨⟨true,10666768988⟩,⟨true,10628153343⟩⟩, ⟨⟨false,1066236587⟩,⟨false,1071001277⟩⟩,
        ⟨⟨true,109298446⟩,⟨true,108721679⟩⟩, ⟨⟨false,11228628⟩,⟨false,11297773⟩⟩,
        ⟨⟨true,1179925⟩,⟨true,1171545⟩⟩, ⟨⟨false,123174⟩,⟨false,124354⟩⟩,
        ⟨⟨true,13302⟩,⟨true,12945⟩⟩, ⟨⟨false,1278⟩,⟨false,1542⟩⟩, ⟨⟨true,295⟩,⟨true,48⟩⟩], [
        ⟨⟨false,12355248355626⟩,⟨false,12368008990612⟩⟩,
        ⟨⟨true,1140176646932⟩,⟨true,1137986140994⟩⟩,
        ⟨⟨false,108737444449⟩,⟨false,109040192294⟩⟩,
        ⟨⟨true,10721482256⟩,⟨true,10682744325⟩⟩, ⟨⟨false,1071874936⟩,⟨false,1076657096⟩⟩,
        ⟨⟨true,109889120⟩,⟨true,109310018⟩⟩, ⟨⟨false,11290535⟩,⟨false,11359983⟩⟩,
        ⟨⟨true,1186517⟩,⟨true,1178107⟩⟩, ⟨⟨false,123872⟩,⟨false,125063⟩⟩,
        ⟨⟨true,13379⟩,⟨true,13018⟩⟩, ⟨⟨false,1288⟩,⟨false,1551⟩⟩, ⟨⟨true,298⟩,⟨true,49⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12840067868900⟩,⟨false,12853051974792⟩⟩, [
        ⟨⟨false,12785395727851⟩,⟨false,12798401353636⟩⟩,
        ⟨⟨true,1153192626700⟩,⟨true,1150965479120⟩⟩,
        ⟨⟨false,108902588843⟩,⟨false,109207331321⟩⟩,
        ⟨⟨true,10694011440⟩,⟨true,10655240752⟩⟩, ⟨⟨false,1067294850⟩,⟨false,1072067628⟩⟩,
        ⟨⟨true,109340601⟩,⟨true,108763404⟩⟩, ⟨⟨false,11230269⟩,⟨false,11299476⟩⟩,
        ⟨⟨true,1180017⟩,⟨true,1171585⟩⟩, ⟨⟨false,123158⟩,⟨false,124386⟩⟩,
        ⟨⟨true,13334⟩,⟨true,12929⟩⟩, ⟨⟨false,1262⟩,⟨false,1574⟩⟩, ⟨⟨true,327⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12840067868900⟩,⟨false,12853051974792⟩⟩,
        ⟨⟨true,1158544945606⟩,⟨true,1156315083060⟩⟩,
        ⟨⟨false,109438469249⟩,⟨false,109743951385⟩⟩,
        ⟨⟨true,10748745724⟩,⟨true,10709852679⟩⟩, ⟨⟨false,1072934033⟩,⟨false,1077724285⟩⟩,
        ⟨⟨true,109931311⟩,⟨true,109351777⟩⟩, ⟨⟨false,11292176⟩,⟨false,11361686⟩⟩,
        ⟨⟨true,1186609⟩,⟨true,1178147⟩⟩, ⟨⟨false,123856⟩,⟨false,125095⟩⟩,
        ⟨⟨true,13411⟩,⟨true,13002⟩⟩, ⟨⟨false,1272⟩,⟨false,1583⟩⟩, ⟨⟨true,330⟩,⟨true,33⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13135948376926⟩,⟨false,13149024944980⟩⟩, [
        ⟨⟨false,13081191770544⟩,⟨false,13094290164181⟩⟩,
        ⟨⟨true,1160159320202⟩,⟨true,1157912297146⟩⟩,
        ⟨⟨false,109070722396⟩,⟨false,109376394441⟩⟩,
        ⟨⟨true,10698225435⟩,⟨true,10659419956⟩⟩, ⟨⟨false,1067401131⟩,⟨false,1072175134⟩⟩,
        ⟨⟨true,109343418⟩,⟨true,108766140⟩⟩, ⟨⟨false,11230318⟩,⟨false,11299575⟩⟩,
        ⟨⟨true,1180049⟩,⟨true,1171569⟩⟩, ⟨⟨false,123142⟩,⟨false,124418⟩⟩,
        ⟨⟨true,13366⟩,⟨true,12913⟩⟩, ⟨⟨false,1246⟩,⟨false,1606⟩⟩, ⟨⟨true,359⟩,⟨true,16⟩⟩], [
        ⟨⟨false,13135948376926⟩,⟨false,13149024944980⟩⟩,
        ⟨⟨true,1165513737015⟩,⟨true,1163264000445⟩⟩,
        ⟨⟨false,109606656197⟩,⟨false,109913068024⟩⟩,
        ⟨⟨true,10752961114⟩,⟨true,10714033264⟩⟩, ⟨⟨false,1073040352⟩,⟨false,1077831830⟩⟩,
        ⟨⟨true,109934129⟩,⟨true,109354513⟩⟩, ⟨⟨false,11292225⟩,⟨false,11361785⟩⟩,
        ⟨⟨true,1186641⟩,⟨true,1178131⟩⟩, ⟨⟨false,123840⟩,⟨false,125127⟩⟩,
        ⟨⟨true,13443⟩,⟨true,12986⟩⟩, ⟨⟨false,1256⟩,⟨false,1615⟩⟩, ⟨⟨true,362⟩,⟨true,17⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13315022495346⟩,⟨false,13328128454444⟩⟩, [
        ⟨⟨false,13260256886791⟩,⟨false,13273384734642⟩⟩,
        ⟨⟨true,1161796629128⟩,⟨true,1159539334032⟩⟩,
        ⟨⟨false,109088556617⟩,⟨false,109394441248⟩⟩,
        ⟨⟨true,10698444479⟩,⟨true,10659635147⟩⟩, ⟨⟨false,1067403856⟩,⟨false,1072177962⟩⟩,
        ⟨⟨true,109343482⟩,⟨true,108766155⟩⟩, ⟨⟨false,11230302⟩,⟨false,11299607⟩⟩,
        ⟨⟨true,1180081⟩,⟨true,1171553⟩⟩, ⟨⟨false,123126⟩,⟨false,124450⟩⟩,
        ⟨⟨true,13398⟩,⟨true,12897⟩⟩, ⟨⟨false,1230⟩,⟨false,1638⟩⟩, ⟨⟨true,391⟩,⟨true,0⟩⟩], [
        ⟨⟨false,13315022495346⟩,⟨false,13328128454444⟩⟩,
        ⟨⟨true,1167151154501⟩,⟨true,1164891145895⟩⟩,
        ⟨⟨false,109624491802⟩,⟨false,109931116223⟩⟩,
        ⟨⟨true,10753180176⟩,⟨true,10714248474⟩⟩, ⟨⟨false,1073043077⟩,⟨false,1077834658⟩⟩,
        ⟨⟨true,109934193⟩,⟨true,109354528⟩⟩, ⟨⟨false,11292209⟩,⟨false,11361817⟩⟩,
        ⟨⟨true,1186673⟩,⟨true,1178115⟩⟩, ⟨⟨false,123824⟩,⟨false,125159⟩⟩,
        ⟨⟨true,13475⟩,⟨true,12970⟩⟩, ⟨⟨false,1240⟩,⟨false,1647⟩⟩, ⟨⟨true,394⟩,⟨true,1⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13422495479263⟩,⟨false,13435618077546⟩⟩, [
        ⟨⟨false,13367727381623⟩,⟨false,13380871894454⟩⟩,
        ⟨⟨true,1161222969844⟩,⟨true,1158959702593⟩⟩,
        ⟨⟨false,109093473035⟩,⟨false,109399429372⟩⟩,
        ⟨⟨true,10698397075⟩,⟨true,10659586727⟩⟩, ⟨⟨false,1067404330⟩,⟨false,1072178492⟩⟩,
        ⟨⟨true,109343497⟩,⟨true,108766122⟩⟩, ⟨⟨false,11230286⟩,⟨false,11299639⟩⟩,
        ⟨⟨true,1180098⟩,⟨true,1171522⟩⟩, ⟨⟨false,123110⟩,⟨false,124482⟩⟩,
        ⟨⟨true,13415⟩,⟨true,12866⟩⟩, ⟨⟨false,1214⟩,⟨false,1670⟩⟩, ⟨⟨true,408⟩,⟨false,31⟩⟩], [
        ⟨⟨false,13422495479263⟩,⟨false,13435618077546⟩⟩,
        ⟨⟨true,1166577471151⟩,⟨true,1164311490609⟩⟩,
        ⟨⟨false,109629408468⟩,⟨false,109936104596⟩⟩,
        ⟨⟨true,10753132769⟩,⟨true,10714200052⟩⟩, ⟨⟨false,1073043551⟩,⟨false,1077835188⟩⟩,
        ⟨⟨true,109934208⟩,⟨true,109354495⟩⟩, ⟨⟨false,11292193⟩,⟨false,11361849⟩⟩,
        ⟨⟨true,1186690⟩,⟨true,1178084⟩⟩, ⟨⟨false,123808⟩,⟨false,125191⟩⟩,
        ⟨⟨true,13492⟩,⟨true,12939⟩⟩, ⟨⟨false,1224⟩,⟨false,1679⟩⟩, ⟨⟨true,411⟩,⟨false,30⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13486455652749⟩,⟨false,13499598272441⟩⟩, [
        ⟨⟨false,13431674268260⟩,⟨false,13444838870247⟩⟩,
        ⟨⟨true,1159950776420⟩,⟨true,1157683503924⟩⟩,
        ⟨⟨false,109119901392⟩,⟨false,109426006530⟩⟩,
        ⟨⟨true,10697826084⟩,⟨true,10659010943⟩⟩, ⟨⟨false,1067417081⟩,⟨false,1072191422⟩⟩,
        ⟨⟨true,109343228⟩,⟨true,108765799⟩⟩, ⟨⟨false,11230272⟩,⟨false,11299673⟩⟩,
        ⟨⟨true,1180114⟩,⟨true,1171490⟩⟩, ⟨⟨false,123094⟩,⟨false,124514⟩⟩,
        ⟨⟨true,13431⟩,⟨true,12834⟩⟩, ⟨⟨false,1198⟩,⟨false,1702⟩⟩, ⟨⟨true,424⟩,⟨false,63⟩⟩], [
        ⟨⟨false,13486455652749⟩,⟨false,13499598272441⟩⟩,
        ⟨⟨true,1165304990616⟩,⟨true,1163035005594⟩⟩,
        ⟨⟨false,109655843248⟩,⟨false,109962688174⟩⟩,
        ⟨⟨true,10752561631⟩,⟨true,10713624123⟩⟩, ⟨⟨false,1073056305⟩,⟨false,1077848120⟩⟩,
        ⟨⟨true,109933939⟩,⟨true,109354172⟩⟩, ⟨⟨false,11292179⟩,⟨false,11361883⟩⟩,
        ⟨⟨true,1186706⟩,⟨true,1178052⟩⟩, ⟨⟨false,123792⟩,⟨false,125223⟩⟩,
        ⟨⟨true,13508⟩,⟨true,12907⟩⟩, ⟨⟨false,1208⟩,⟨false,1711⟩⟩, ⟨⟨true,427⟩,⟨false,62⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13524204110245⟩,⟨false,13537364685835⟩⟩, [
        ⟨⟨false,13469399818487⟩,⟨false,13482582446096⟩⟩,
        ⟨⟨true,1158648153391⟩,⟨true,1156378077816⟩⟩,
        ⟨⟨false,109165543642⟩,⟨false,109471824630⟩⟩,
        ⟨⟨true,10696203630⟩,⟨true,10657379626⟩⟩, ⟨⟨false,1067475537⟩,⟨false,1072250335⟩⟩,
        ⟨⟨true,109341115⟩,⟨true,108763623⟩⟩, ⟨⟨false,11230328⟩,⟨false,11299777⟩⟩,
        ⟨⟨true,1180130⟩,⟨true,1171458⟩⟩, ⟨⟨false,123078⟩,⟨false,124546⟩⟩,
        ⟨⟨true,13447⟩,⟨true,12802⟩⟩, ⟨⟨false,1182⟩,⟨false,1734⟩⟩, ⟨⟨true,440⟩,⟨false,95⟩⟩], [
        ⟨⟨false,13524204110245⟩,⟨false,13537364685835⟩⟩,
        ⟨⟨true,1164001553360⟩,⟨true,1161728766294⟩⟩,
        ⟨⟨false,109701514842⟩,⟨false,110008535633⟩⟩,
        ⟨⟨true,10750938108⟩,⟨true,10711991733⟩⟩, ⟨⟨false,1073114799⟩,⟨false,1077907071⟩⟩,
        ⟨⟨true,109931824⟩,⟨true,109351992⟩⟩, ⟨⟨false,11292235⟩,⟨false,11361987⟩⟩,
        ⟨⟨true,1186722⟩,⟨true,1178020⟩⟩, ⟨⟨false,123776⟩,⟨false,125255⟩⟩,
        ⟨⟨true,13524⟩,⟨true,12875⟩⟩, ⟨⟨false,1192⟩,⟨false,1743⟩⟩, ⟨⟨true,443⟩,⟨false,94⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13546297789059⟩,⟨false,13559472565449⟩⟩, [
        ⟨⟨false,13491466463802⟩,⟨false,13504663347080⟩⟩,
        ⟨⟨true,1157561581456⟩,⟨true,1155289501827⟩⟩,
        ⟨⟨false,109219436718⟩,⟨false,109525887914⟩⟩,
        ⟨⟨true,10693510990⟩,⟨true,10654675088⟩⟩, ⟨⟨false,1067611019⟩,⟨false,1072386622⟩⟩,
        ⟨⟨true,109334273⟩,⟨true,108756686⟩⟩, ⟨⟨false,11230656⟩,⟨false,11300154⟩⟩,
        ⟨⟨true,1180137⟩,⟨true,1171416⟩⟩, ⟨⟨false,123062⟩,⟨false,124578⟩⟩,
        ⟨⟨true,13463⟩,⟨true,12770⟩⟩, ⟨⟨false,1166⟩,⟨false,1766⟩⟩, ⟨⟨true,456⟩,⟨false,127⟩⟩], [
        ⟨⟨false,13546297789059⟩,⟨false,13559472565449⟩⟩,
        ⟨⟨true,1162913630822⟩,⟨true,1160638840604⟩⟩,
        ⟨⟨false,109755475889⟩,⟨false,110062666920⟩⟩,
        ⟨⟨true,10748242024⟩,⟨true,10709283743⟩⟩, ⟨⟨false,1073250454⟩,⟨false,1078043535⟩⟩,
        ⟨⟨true,109924971⟩,⟨true,109345044⟩⟩, ⟨⟨false,11292563⟩,⟨false,11362364⟩⟩,
        ⟨⟨true,1186728⟩,⟨true,1177978⟩⟩, ⟨⟨false,123760⟩,⟨false,125287⟩⟩,
        ⟨⟨true,13540⟩,⟨true,12843⟩⟩, ⟨⟨false,1176⟩,⟨false,1775⟩⟩, ⟨⟨true,459⟩,⟨false,126⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13559121570594⟩,⟨false,13572306789086⟩⟩, [
        ⟨⟨false,13504263816521⟩,⟨false,13517471178412⟩⟩,
        ⟨⟨true,1156742196265⟩,⟨true,1154468657151⟩⟩,
        ⟨⟨false,109272127589⟩,⟨false,109578728625⟩⟩,
        ⟨⟨true,10690107819⟩,⟨true,10651258635⟩⟩, ⟨⟨false,1067831767⟩,⟨false,1072608489⟩⟩,
        ⟨⟨true,109319913⟩,⟨true,108742195⟩⟩, ⟨⟨false,11231572⟩,⟨false,11301126⟩⟩,
        ⟨⟨true,1180100⟩,⟨true,1171330⟩⟩, ⟨⟨false,123046⟩,⟨false,124610⟩⟩,
        ⟨⟨true,13479⟩,⟨true,12738⟩⟩, ⟨⟨false,1150⟩,⟨false,1798⟩⟩, ⟨⟨true,472⟩,⟨false,159⟩⟩], [
        ⟨⟨false,13559121570594⟩,⟨false,13572306789086⟩⟩,
        ⟨⟨true,1162092538619⟩,⟨true,1159816289524⟩⟩,
        ⟨⟨false,109808277488⟩,⟨false,110115618445⟩⟩,
        ⟨⟨true,10744831640⟩,⟨true,10705860063⟩⟩, ⟨⟨false,1073471675⟩,⟨false,1078265877⟩⟩,
        ⟨⟨true,109910580⟩,⟨true,109330522⟩⟩, ⟨⟨false,11293481⟩,⟨false,11363338⟩⟩,
        ⟨⟨true,1186691⟩,⟨true,1177892⟩⟩, ⟨⟨false,123744⟩,⟨false,125319⟩⟩,
        ⟨⟨true,13556⟩,⟨true,12811⟩⟩, ⟨⟨false,1160⟩,⟨false,1807⟩⟩, ⟨⟨true,475⟩,⟨false,158⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13566503050341⟩,⟨false,13579695578283⟩⟩, [
        ⟨⟨false,13511622254071⟩,⟨false,13524836946159⟩⟩,
        ⟨⟨true,1156161688457⟩,⟨true,1153887089382⟩⟩,
        ⟨⟨false,109318056363⟩,⟨false,109624781737⟩⟩,
        ⟨⟨true,10686463469⟩,⟨true,10647601049⟩⟩, ⟨⟨false,1068121771⟩,⟨false,1072899835⟩⟩,
        ⟨⟨true,109296791⟩,⟨true,108718900⟩⟩, ⟨⟨false,11233402⟩,⟨false,11303013⟩⟩,
        ⟨⟨true,1179976⟩,⟨true,1171156⟩⟩, ⟨⟨false,123032⟩,⟨false,124645⟩⟩,
        ⟨⟨true,13495⟩,⟨true,12706⟩⟩, ⟨⟨false,1134⟩,⟨false,1830⟩⟩, ⟨⟨true,488⟩,⟨false,191⟩⟩], [
        ⟨⟨false,13566503050341⟩,⟨false,13579695578283⟩⟩,
        ⟨⟨true,1161510202402⟩,⟨true,1159232893395⟩⟩,
        ⟨⟨false,109854351762⟩,⟨false,110161817196⟩⟩,
        ⟨⟨true,10741175677⟩,⟨true,10702190843⟩⟩, ⟨⟨false,1073762609⟩,⟨false,1078558158⟩⟩,
        ⟨⟨true,109887381⟩,⟨true,109307151⟩⟩, ⟨⟨false,11295315⟩,⟨false,11365234⟩⟩,
        ⟨⟨true,1186567⟩,⟨true,1177718⟩⟩, ⟨⟨false,123730⟩,⟨false,125354⟩⟩,
        ⟨⟨true,13572⟩,⟨true,12779⟩⟩, ⟨⟨false,1144⟩,⟨false,1839⟩⟩, ⟨⟨true,491⟩,⟨false,190⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13570716618272⟩,⟨false,13583914078847⟩⟩, [
        ⟨⟨false,13515817247390⟩,⟨false,13529036881658⟩⟩,
        ⟨⟨true,1155768083270⟩,⟨true,1153492728536⟩⟩,
        ⟨⟨false,109355063869⟩,⟨false,109661888455⟩⟩,
        ⟨⟨true,10682976802⟩,⟨true,10644102147⟩⟩, ⟨⟨false,1068450943⟩,⟨false,1073230457⟩⟩,
        ⟨⟨true,109265671⟩,⟨true,108687573⟩⟩, ⟨⟨false,11236331⟩,⟨false,11306007⟩⟩,
        ⟨⟨true,1179720⟩,⟨true,1170850⟩⟩, ⟨⟨false,123035⟩,⟨false,124697⟩⟩,
        ⟨⟨true,13511⟩,⟨true,12674⟩⟩, ⟨⟨false,1118⟩,⟨false,1862⟩⟩, ⟨⟨true,504⟩,⟨false,223⟩⟩], [
        ⟨⟨false,13570716618272⟩,⟨false,13583914078847⟩⟩,
        ⟨⟨true,1161114847138⟩,⟨true,1158836782028⟩⟩,
        ⟨⟨false,109891524499⟩,⟨false,110199089323⟩⟩,
        ⟨⟨true,10737673379⟩,⟨true,10698676277⟩⟩, ⟨⟨false,1074093262⟩,⟨false,1078890266⟩⟩,
        ⟨⟨true,109856121⟩,⟨true,109275686⟩⟩, ⟨⟨false,11298257⟩,⟨false,11368241⟩⟩,
        ⟨⟨true,1186309⟩,⟨true,1177410⟩⟩, ⟨⟨false,123734⟩,⟨false,125406⟩⟩,
        ⟨⟨true,13588⟩,⟨true,12747⟩⟩, ⟨⟨false,1128⟩,⟨false,1871⟩⟩, ⟨⟨true,507⟩,⟨false,222⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13573101878751⟩,⟨false,13586302572584⟩⟩, [
        ⟨⟨false,13518188379267⟩,⟨false,13531411249346⟩⟩,
        ⟨⟨true,1155510011973⟩,⟨true,1153234129882⟩⟩,
        ⟨⟨false,109383195760⟩,⟨false,109690097302⟩⟩,
        ⟨⟨true,10679905457⟩,⟨true,10641020137⟩⟩, ⟨⟨false,1068786770⟩,⟨false,1073567735⟩⟩,
        ⟨⟨true,109228910⟩,⟨true,108650586⟩⟩, ⟨⟨false,11240341⟩,⟨false,11310090⟩⟩,
        ⟨⟨true,1179299⟩,⟨true,1170381⟩⟩, ⟨⟨false,123059⟩,⟨false,124770⟩⟩,
        ⟨⟨true,13527⟩,⟨true,12642⟩⟩, ⟨⟨false,1102⟩,⟨false,1894⟩⟩, ⟨⟨true,520⟩,⟨false,255⟩⟩], [
        ⟨⟨false,13573101878751⟩,⟨false,13586302572584⟩⟩,
        ⟨⟨true,1160855233286⟩,⟨true,1158576640018⟩⟩,
        ⟨⟨false,109919825067⟩,⟨false,110227467058⟩⟩,
        ⟨⟨true,10734583560⟩,⟨true,10695575755⟩⟩, ⟨⟨false,1074431118⟩,⟨false,1079229574⟩⟩,
        ⟨⟨true,109819140⟩,⟨true,109238476⟩⟩, ⟨⟨false,11302292⟩,⟨false,11372347⟩⟩,
        ⟨⟨true,1185888⟩,⟨true,1176936⟩⟩, ⟨⟨false,123759⟩,⟨false,125479⟩⟩,
        ⟨⟨true,13604⟩,⟨true,12715⟩⟩, ⟨⟨false,1112⟩,⟨false,1903⟩⟩, ⟨⟨true,523⟩,⟨false,254⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,765731312201⟩,⟨false,775548380306⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,765731312201⟩,⟨false,775548380306⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z95B0
