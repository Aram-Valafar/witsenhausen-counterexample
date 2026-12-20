import Discharge.CalEarly.P3Z89D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z89B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z89D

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

private def midA : Iv := ⟨⟨false,22697115409094⟩,⟨false,22699154410498⟩⟩
private def halfA : Iv := ⟨⟨false,4015473368962⟩,⟨false,4015536699792⟩⟩
private def midB : Iv := ⟨⟨false,30742322003236⟩,⟨false,30743373169353⟩⟩
private def halfB : Iv := ⟨⟨false,4028682059063⟩,⟨false,4029733225180⟩⟩
private def midDiff : Iv := ⟨⟨true,8045206594145⟩,⟨true,8044218758852⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141021020937⟩,⟨true,4140963945942⟩⟩,
    ⟨⟨false,132053529245⟩,⟨false,132054456538⟩⟩, ⟨⟨false,1180292286⟩,⟨false,1180383182⟩⟩,
    ⟨⟨true,13612910⟩,⟨true,13612778⟩⟩, ⟨⟨true,1048349⟩,⟨true,1048256⟩⟩,
    ⟨⟨false,10889⟩,⟨false,10894⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140966136389⟩,⟨false,4141018866341⟩⟩,
    ⟨⟨false,127861334336⟩,⟨false,127897355167⟩⟩, ⟨⟨false,1382771317⟩,⟨false,1383443218⟩⟩,
    ⟨⟨true,11100027⟩,⟨true,11087251⟩⟩, ⟨⟨true,1173824⟩,⟨true,1172542⟩⟩,
    ⟨⟨false,3994⟩,⟨false,4018⟩⟩, ⟨⟨false,1696⟩,⟨false,1703⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1843741322202⟩,⟨false,1844348831070⟩⟩, [
        ⟨⟨false,1832166635587⟩,⟨false,1832780454016⟩⟩,
        ⟨⟨true,205552554213⟩,⟨true,205381485853⟩⟩,
        ⟨⟨false,23054446186⟩,⟨false,23085361576⟩⟩, ⟨⟨true,2596252604⟩,⟨true,2591434444⟩⟩,
        ⟨⟨false,291683595⟩,⟨false,292380133⟩⟩, ⟨⟨true,32971058⟩,⟨true,32874802⟩⟩,
        ⟨⟨false,3710091⟩,⟨false,3723024⟩⟩, ⟨⟨true,420960⟩,⟨true,419233⟩⟩,
        ⟨⟨false,47418⟩,⟨false,47674⟩⟩, ⟨⟨true,5426⟩,⟨true,5353⟩⟩,
        ⟨⟨false,584⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1843741322202⟩,⟨false,1844348831070⟩⟩,
        ⟨⟨true,206853582421⟩,⟨true,206682548487⟩⟩,
        ⟨⟨false,23200890816⟩,⟨false,23231879761⟩⟩, ⟨⟨true,2612775275⟩,⟨true,2607939922⟩⟩,
        ⟨⟨false,293546348⟩,⟨false,294245848⟩⟩, ⟨⟨true,33182005⟩,⟨true,33085303⟩⟩,
        ⟨⟨false,3733911⟩,⟨false,3746909⟩⟩, ⟨⟨true,423668⟩,⟨true,421931⟩⟩,
        ⟨⟨false,47726⟩,⟨false,47979⟩⟩, ⟨⟨true,5459⟩,⟨true,5387⟩⟩,
        ⟨⟨false,586⟩,⟨false,642⟩⟩, ⟨⟨true,94⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3184752010127⟩,⟨false,3185750361011⟩⟩, [
        ⟨⟨false,3166790033640⟩,⟨false,3167799208882⟩⟩,
        ⟨⟨true,335891814843⟩,⟨true,335607740588⟩⟩,
        ⟨⟨false,35784600287⟩,⟨false,35834006683⟩⟩, ⟨⟨true,3845491429⟩,⟨true,3838116704⟩⟩,
        ⟨⟨false,413991631⟩,⟨false,415013819⟩⟩, ⟨⟨true,45031026⟩,⟨true,44895216⟩⟩,
        ⟨⟨false,4893491⟩,⟨false,4911105⟩⟩, ⟨⟨true,538218⟩,⟨true,535921⟩⟩,
        ⟨⟨false,58928⟩,⟨false,59281⟩⟩, ⟨⟨true,6598⟩,⟨true,6469⟩⟩,
        ⟨⟨false,673⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3184752010127⟩,⟨false,3185750361011⟩⟩,
        ⟨⟨true,337818296811⟩,⟨true,337534324388⟩⟩,
        ⟨⟨false,35992413284⟩,⟨false,36041924189⟩⟩, ⟨⟨true,3868052240⟩,⟨true,3860653507⟩⟩,
        ⟨⟨false,416448177⟩,⟨false,417474376⟩⟩, ⟨⟨true,45300673⟩,⟨true,45164277⟩⟩,
        ⟨⟨false,4923097⟩,⟨false,4940790⟩⟩, ⟨⟨true,541501⟩,⟨true,539195⟩⟩,
        ⟨⟨false,59292⟩,⟨false,59648⟩⟩, ⟨⟨true,6636⟩,⟨true,6510⟩⟩,
        ⟨⟨false,675⟩,⟨false,781⟩⟩, ⟨⟨true,130⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4152019668157⟩,⟨false,4153263178701⟩⟩, [
        ⟨⟨false,4130720281378⟩,⟨false,4131977659469⟩⟩,
        ⟨⟨true,415955867909⟩,⟨true,415597469277⟩⟩,
        ⟨⟨false,42439358891⟩,⟨false,42499538003⟩⟩, ⟨⟨true,4401823386⟩,⟨true,4393157313⟩⟩,
        ⟨⟨false,460399687⟩,⟨false,461563567⟩⟩, ⟨⟨true,48935524⟩,⟨true,48784915⟩⟩,
        ⟨⟨false,5220267⟩,⟨false,5239407⟩⟩, ⟨⟨true,565900⟩,⟨true,563424⟩⟩,
        ⟨⟨false,61229⟩,⟨false,61642⟩⟩, ⟨⟨true,6821⟩,⟨true,6641⟩⟩,
        ⟨⟨false,665⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4152019668157⟩,⟨false,4153263178701⟩⟩,
        ⟨⟨true,418160652475⟩,⟨true,417802411887⟩⟩,
        ⟨⟨false,42670446195⟩,⟨false,42730742046⟩⟩, ⟨⟨true,4426337438⟩,⟨true,4417644877⟩⟩,
        ⟨⟨false,463020122⟩,⟨false,464188356⟩⟩, ⟨⟨true,49219013⟩,⟨true,49067776⟩⟩,
        ⟨⟨false,5251040⟩,⟨false,5270262⟩⟩, ⟨⟨true,569281⟩,⟨true,566798⟩⟩,
        ⟨⟨false,61599⟩,⟨false,62018⟩⟩, ⟨⟨true,6860⟩,⟨true,6682⟩⟩,
        ⟨⟨false,668⟩,⟨false,822⟩⟩, ⟨⟨true,162⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4843919573583⟩,⟨false,4845312192373⟩⟩, [
        ⟨⟨false,4820998628344⟩,⟨false,4822407041361⟩⟩,
        ⟨⟨true,463165005457⟩,⟨true,462757803820⟩⟩,
        ⟨⟨false,45673659461⟩,⟨false,45739907596⟩⟩, ⟨⟨true,4625074595⟩,⟨true,4615797591⟩⟩,
        ⟨⟨false,475781558⟩,⟨false,477001423⟩⟩, ⟨⟨true,50006890⟩,⟨true,49851384⟩⟩,
        ⟨⟨false,5294447⟩,⟨false,5314029⟩⟩, ⟨⟨true,571132⟩,⟨true,568583⟩⟩,
        ⟨⟨false,61568⟩,⟨false,62032⟩⟩, ⟨⟨true,6870⟩,⟨true,6642⟩⟩,
        ⟨⟨false,649⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4843919573583⟩,⟨false,4845312192373⟩⟩,
        ⟨⟨true,465481378913⟩,⟨true,465074370570⟩⟩,
        ⟨⟨false,45912458751⟩,⟨false,45978828112⟩⟩, ⟨⟨true,4650124157⟩,⟨true,4640819860⟩⟩,
        ⟨⟨false,478439198⟩,⟨false,479663502⟩⟩, ⟨⟨true,50292980⟩,⟨true,50136841⟩⟩,
        ⟨⟨false,5325403⟩,⟨false,5345069⟩⟩, ⟨⟨true,574528⟩,⟨true,571967⟩⟩,
        ⟨⟨false,61939⟩,⟨false,62410⟩⟩, ⟨⟨true,6909⟩,⟨true,6683⟩⟩,
        ⟨⟨false,652⟩,⟨false,854⟩⟩, ⟨⟨true,194⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5334739348498⟩,⟨false,5336219137996⟩⟩, [
        ⟨⟨false,5311108353119⟩,⟨false,5312605066403⟩⟩,
        ⟨⟨true,489461656672⟩,⟨true,489022392313⟩⟩,
        ⟨⟨false,47089950149⟩,⟨false,47159456438⟩⟩, ⟨⟨true,4702172952⟩,⟨true,4692633175⟩⟩,
        ⟨⟨false,479974389⟩,⟨false,481213482⟩⟩, ⟨⟨true,50238323⟩,⟨true,50081451⟩⟩,
        ⟨⟨false,5307126⟩,⟨false,5326828⟩⟩, ⟨⟨true,571865⟩,⟨true,569265⟩⟩,
        ⟨⟨false,61583⟩,⟨false,62095⟩⟩, ⟨⟨true,6902⟩,⟨true,6626⟩⟩,
        ⟨⟨false,633⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5334739348498⟩,⟨false,5336219137996⟩⟩,
        ⟨⟨true,491816533592⟩,⟨true,491377480211⟩⟩,
        ⟨⟨false,47330851505⟩,⟨false,47400480509⟩⟩, ⟨⟨true,4727338089⟩,⟨true,4717770796⟩⟩,
        ⟨⟨false,482638388⟩,⟨false,483881947⟩⟩, ⟨⟨true,50524764⟩,⟨true,50367262⟩⟩,
        ⟨⟨false,5338099⟩,⟨false,5357887⟩⟩, ⟨⟨true,575261⟩,⟨true,572649⟩⟩,
        ⟨⟨false,61954⟩,⟨false,62473⟩⟩, ⟨⟨true,6941⟩,⟨true,6667⟩⟩,
        ⟨⟨false,636⟩,⟨false,886⟩⟩, ⟨⟨true,226⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5680028559264⟩,⟨false,5681556601578⟩⟩, [
        ⟨⟨false,5656134078393⟩,⟨false,5657679638482⟩⟩,
        ⟨⟨true,502865877336⟩,⟨true,502405475096⟩⟩,
        ⟨⟨false,47615307433⟩,⟨false,47686433337⟩⟩, ⟨⟨true,4723129022⟩,⟨true,4713492185⟩⟩,
        ⟨⟨false,480811465⟩,⟨false,482055854⟩⟩, ⟨⟨true,50272539⟩,⟨true,50115364⟩⟩,
        ⟨⟨false,5308492⟩,⟨false,5328252⟩⟩, ⟨⟨true,571948⟩,⟨true,569297⟩⟩,
        ⟨⟨false,61567⟩,⟨false,62127⟩⟩, ⟨⟨true,6934⟩,⟨true,6610⟩⟩,
        ⟨⟨false,617⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5680028559264⟩,⟨false,5681556601578⟩⟩,
        ⟨⟨true,505231208877⟩,⟨true,504771024394⟩⟩,
        ⟨⟨false,47856628611⟩,⟨false,47927877657⟩⟩, ⟨⟨true,4748311224⟩,⟨true,4738646821⟩⟩,
        ⟨⟨false,483476162⟩,⟨false,484725016⟩⟩, ⟨⟨true,50559008⟩,⟨true,50401204⟩⟩,
        ⟨⟨false,5339465⟩,⟨false,5359311⟩⟩, ⟨⟨true,575344⟩,⟨true,572682⟩⟩,
        ⟨⟨false,61938⟩,⟨false,62505⟩⟩, ⟨⟨true,6973⟩,⟨true,6651⟩⟩,
        ⟨⟨false,620⟩,⟨false,918⟩⟩, ⟨⟨true,258⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5920922645869⟩,⟨false,5922475244206⟩⟩, [
        ⟨⟨false,5896956759450⟩,⟨false,5898527132406⟩⟩,
        ⟨⟨true,508640272626⟩,⟨true,508165844441⟩⟩,
        ⟨⟨false,47757491031⟩,⟨false,47829311118⟩⟩, ⟨⟨true,4726764827⟩,⟨true,4717101087⟩⟩,
        ⟨⟨false,480905290⟩,⟨false,482150665⟩⟩, ⟨⟨true,50275082⟩,⟨true,50117834⟩⟩,
        ⟨⟨false,5308535⟩,⟨false,5328344⟩⟩, ⟨⟨true,571980⟩,⟨true,569281⟩⟩,
        ⟨⟨false,61551⟩,⟨false,62159⟩⟩, ⟨⟨true,6966⟩,⟨true,6594⟩⟩,
        ⟨⟨false,601⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5920922645869⟩,⟨false,5922475244206⟩⟩,
        ⟨⟨true,511007414865⟩,⟨true,510533206004⟩⟩,
        ⟨⟨false,47998859331⟩,⟨false,48070802647⟩⟩, ⟨⟨true,4751948288⟩,⟨true,4742256973⟩⟩,
        ⟨⟨false,483570019⟩,⟨false,484819861⟩⟩, ⟨⟨true,50561552⟩,⟨true,50403674⟩⟩,
        ⟨⟨false,5339508⟩,⟨false,5359403⟩⟩, ⟨⟨true,575376⟩,⟨true,572666⟩⟩,
        ⟨⟨false,61922⟩,⟨false,62537⟩⟩, ⟨⟨true,7005⟩,⟨true,6635⟩⟩,
        ⟨⟨false,604⟩,⟨false,950⟩⟩, ⟨⟨true,290⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6087590346644⟩,⟨false,6089153640863⟩⟩, [
        ⟨⟨false,6063616122532⟩,⟨false,6065197252098⟩⟩,
        ⟨⟨true,510146661690⟩,⟨true,509662841133⟩⟩,
        ⟨⟨false,47774008121⟩,⟨false,47846022078⟩⟩, ⟨⟨true,4726970123⟩,⟨true,4717302832⟩⟩,
        ⟨⟨false,480907885⟩,⟨false,482153356⟩⟩, ⟨⟨true,50275145⟩,⟨true,50117848⟩⟩,
        ⟨⟨false,5308519⟩,⟨false,5328376⟩⟩, ⟨⟨true,572012⟩,⟨true,569265⟩⟩,
        ⟨⟨false,61535⟩,⟨false,62191⟩⟩, ⟨⟨true,6998⟩,⟨true,6578⟩⟩,
        ⟨⟨false,585⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6087590346644⟩,⟨false,6089153640863⟩⟩,
        ⟨⟨true,512513905677⟩,⟨true,512030304471⟩⟩,
        ⟨⟨false,48015377737⟩,⟨false,48087514934⟩⟩, ⟨⟨true,4752153600⟩,⟨true,4742458736⟩⟩,
        ⟨⟨false,483572614⟩,⟨false,484822552⟩⟩, ⟨⟨true,50561615⟩,⟨true,50403688⟩⟩,
        ⟨⟨false,5339492⟩,⟨false,5359435⟩⟩, ⟨⟨true,575408⟩,⟨true,572650⟩⟩,
        ⟨⟨false,61906⟩,⟨false,62569⟩⟩, ⟨⟨true,7037⟩,⟨true,6619⟩⟩,
        ⟨⟨false,588⟩,⟨false,982⟩⟩, ⟨⟨true,322⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6201944202677⟩,⟨false,6203514793113⟩⟩, [
        ⟨⟨false,6177966841642⟩,⟨false,6179555297998⟩⟩,
        ⟨⟨true,509464356470⟩,⟨true,508974163978⟩⟩,
        ⟨⟨false,47780208545⟩,⟨false,47852307888⟩⟩, ⟨⟨true,4726906522⟩,⟨true,4717237944⟩⟩,
        ⟨⟨false,480908567⟩,⟨false,482154096⟩⟩, ⟨⟨true,50275158⟩,⟨true,50117813⟩⟩,
        ⟨⟨false,5308503⟩,⟨false,5328408⟩⟩, ⟨⟨true,572029⟩,⟨true,569234⟩⟩,
        ⟨⟨false,61519⟩,⟨false,62223⟩⟩, ⟨⟨true,7015⟩,⟨true,6547⟩⟩,
        ⟨⟨false,569⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6201944202677⟩,⟨false,6203514793113⟩⟩,
        ⟨⟨true,511831568192⟩,⟨true,511341595337⟩⟩,
        ⟨⟨false,48021578515⟩,⟨false,48093801097⟩⟩, ⟨⟨true,4752089995⟩,⟨true,4742393843⟩⟩,
        ⟨⟨false,483573296⟩,⟨false,484823292⟩⟩, ⟨⟨true,50561628⟩,⟨true,50403653⟩⟩,
        ⟨⟨false,5339476⟩,⟨false,5359467⟩⟩, ⟨⟨true,575425⟩,⟨true,572619⟩⟩,
        ⟨⟨false,61890⟩,⟨false,62601⟩⟩, ⟨⟨true,7054⟩,⟨true,6588⟩⟩,
        ⟨⟨false,572⟩,⟨false,1014⟩⟩, ⟨⟨true,339⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6279752001427⟩,⟨false,6281330837249⟩⟩, [
        ⟨⟨false,6255756601999⟩,⟨false,6257353388095⟩⟩,
        ⟨⟨true,507827733686⟩,⟨true,507333156175⟩⟩,
        ⟨⟨false,47816108261⟩,⟨false,47888383365⟩⟩, ⟨⟨true,4726088909⟩,⟨true,4716414204⟩⟩,
        ⟨⟨false,480927799⟩,⟨false,482173550⟩⟩, ⟨⟨true,50274716⟩,⟨true,50117320⟩⟩,
        ⟨⟨false,5308493⟩,⟨false,5328446⟩⟩, ⟨⟨true,572045⟩,⟨true,569202⟩⟩,
        ⟨⟨false,61503⟩,⟨false,62255⟩⟩, ⟨⟨true,7031⟩,⟨true,6515⟩⟩,
        ⟨⟨false,553⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6279752001427⟩,⟨false,6281330837249⟩⟩,
        ⟨⟨true,510194534459⟩,⟨true,509700177691⟩⟩,
        ⟨⟨false,48057487904⟩,⟨false,48129886243⟩⟩, ⟨⟨true,4751272145⟩,⟨true,4741569868⟩⟩,
        ⟨⟨false,483592537⟩,⟨false,484842752⟩⟩, ⟨⟨true,50561186⟩,⟨true,50403160⟩⟩,
        ⟨⟨false,5339466⟩,⟨false,5359505⟩⟩, ⟨⟨true,575441⟩,⟨true,572587⟩⟩,
        ⟨⟨false,61874⟩,⟨false,62633⟩⟩, ⟨⟨true,7070⟩,⟨true,6556⟩⟩,
        ⟨⟨false,556⟩,⟨false,1046⟩⟩, ⟨⟨true,355⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6332254208254⟩,⟨false,6333840838030⟩⟩, [
        ⟨⟨false,6308223861758⟩,⟨false,6309828539611⟩⟩,
        ⟨⟨true,505929587385⟩,⟨true,505431956685⟩⟩,
        ⟨⟨false,47885775073⟩,⟨false,47958260173⟩⟩, ⟨⟨true,4723495898⟩,⟨true,4713809729⟩⟩,
        ⟨⟨false,481025590⟩,⟨false,482271961⟩⟩, ⟨⟨true,50271001⟩,⟨true,50113532⟩⟩,
        ⟨⟨false,5308614⟩,⟨false,5328615⟩⟩, ⟨⟨true,572061⟩,⟨true,569170⟩⟩,
        ⟨⟨false,61487⟩,⟨false,62287⟩⟩, ⟨⟨true,7047⟩,⟨true,6483⟩⟩,
        ⟨⟨false,537⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6332254208254⟩,⟨false,6333840838030⟩⟩,
        ⟨⟨true,508295087425⟩,⟨true,507797679264⟩⟩,
        ⟨⟨false,48127203793⟩,⟨false,48199812111⟩⟩, ⟨⟨true,4748677264⟩,⟨true,4738963515⟩⟩,
        ⟨⟨false,483690400⟩,⟨false,484941236⟩⟩, ⟨⟨true,50557469⟩,⟨true,50399368⟩⟩,
        ⟨⟨false,5339587⟩,⟨false,5359674⟩⟩, ⟨⟨true,575457⟩,⟨true,572555⟩⟩,
        ⟨⟨false,61858⟩,⟨false,62665⟩⟩, ⟨⟨true,7086⟩,⟨true,6524⟩⟩,
        ⟨⟨false,540⟩,⟨false,1078⟩⟩, ⟨⟨true,371⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6367387116512⟩,⟨false,6368980465116⟩⟩, [
        ⟨⟨false,6343309990602⟩,⟨false,6344921477519⟩⟩,
        ⟨⟨true,504126786890⟩,⟨true,503627008694⟩⟩,
        ⟨⟨false,47979076047⟩,⟨false,48051768430⟩⟩, ⟨⟨true,4718632487⟩,⟨true,4708930778⟩⟩,
        ⟨⟨false,481280865⟩,⟨false,482528341⟩⟩, ⟨⟨true,50257532⟩,⟨true,50099945⟩⟩,
        ⟨⟨false,5309309⟩,⟨false,5329362⟩⟩, ⟨⟨true,572046⟩,⟨true,569107⟩⟩,
        ⟨⟨false,61471⟩,⟨false,62319⟩⟩, ⟨⟨true,7063⟩,⟨true,6451⟩⟩,
        ⟨⟨false,521⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6367387116512⟩,⟨false,6368980465116⟩⟩,
        ⟨⟨true,506489848602⟩,⟨true,505990295041⟩⟩,
        ⟨⟨false,48220632768⟩,⟨false,48293448376⟩⟩, ⟨⟨true,4743807086⟩,⟨true,4734077792⟩⟩,
        ⟨⟨false,483946036⟩,⟨false,485197977⟩⟩, ⟨⟨true,50543980⟩,⟨true,50385761⟩⟩,
        ⟨⟨false,5340283⟩,⟨false,5360421⟩⟩, ⟨⟨true,575442⟩,⟨true,572492⟩⟩,
        ⟨⟨false,61842⟩,⟨false,62697⟩⟩, ⟨⟨true,7102⟩,⟨true,6492⟩⟩,
        ⟨⟨false,524⟩,⟨false,1110⟩⟩, ⟨⟨true,387⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6390701973580⟩,⟨false,6392300785846⟩⟩, [
        ⟨⟨false,6366572810934⟩,⟨false,6368189835383⟩⟩,
        ⟨⟨true,502576283033⟩,⟨true,502074982737⟩⟩,
        ⟨⟨false,48082864556⟩,⟨false,48155743019⟩⟩, ⟨⟨true,4711654869⟩,⟨true,4701935221⟩⟩,
        ⟨⟨false,481751965⟩,⟨false,483001044⟩⟩, ⟨⟨true,50225611⟩,⟨true,50067848⟩⟩,
        ⟨⟨false,5311458⟩,⟨false,5331572⟩⟩, ⟨⟨true,571923⟩,⟨true,568933⟩⟩,
        ⟨⟨false,61457⟩,⟨false,62353⟩⟩, ⟨⟨true,7079⟩,⟨true,6419⟩⟩,
        ⟨⟨false,505⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6390701973580⟩,⟨false,6392300785846⟩⟩,
        ⟨⟨true,504935846452⟩,⟨true,504434772789⟩⟩,
        ⟨⟨false,48324657476⟩,⟨false,48397659206⟩⟩, ⟨⟨true,4736813450⟩,⟨true,4727066208⟩⟩,
        ⟨⟨false,484418225⟩,⟨false,485671770⟩⟩, ⟨⟨true,50511987⟩,⟨true,50353587⟩⟩,
        ⟨⟨false,5342439⟩,⟨false,5362635⟩⟩, ⟨⟨true,575318⟩,⟨true,572317⟩⟩,
        ⟨⟨false,61828⟩,⟨false,62731⟩⟩, ⟨⟨true,7118⟩,⟨true,6460⟩⟩,
        ⟨⟨false,508⟩,⟨false,1142⟩⟩, ⟨⟨true,403⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6406045794634⟩,⟨false,6407648868737⟩⟩, [
        ⟨⟨false,6381864936461⟩,⟨false,6383486278460⟩⟩,
        ⟨⟨true,501322558867⟩,⟨true,500820163816⟩⟩,
        ⟨⟨false,48185944721⟩,⟨false,48258981224⟩⟩, ⟨⟨true,4703155153⟩,⟨true,4693416984⟩⟩,
        ⟨⟨false,482454843⟩,⟨false,483705914⟩⟩, ⟨⟨true,50167341⟩,⟨true,50009336⟩⟩,
        ⟨⟨false,5316283⟩,⟨false,5336464⟩⟩, ⟨⟨true,571543⟩,⟨true,568503⟩⟩,
        ⟨⟨false,61467⟩,⟨false,62411⟩⟩, ⟨⟨true,7095⟩,⟨true,6387⟩⟩,
        ⟨⟨false,489⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6406045794634⟩,⟨false,6407648868737⟩⟩,
        ⟨⟨true,503677859565⟩,⟨true,503175693003⟩⟩,
        ⟨⟨false,48428090144⟩,⟨false,48501250000⟩⟩, ⟨⟨true,4728284500⟩,⟨true,4718518713⟩⟩,
        ⟨⟨false,485123532⟩,⟨false,486379076⟩⟩, ⟨⟨true,50453519⟩,⟨true,50294868⟩⟩,
        ⟨⟨false,5347281⟩,⟨false,5367542⟩⟩, ⟨⟨true,574937⟩,⟨true,571884⟩⟩,
        ⟨⟨false,61838⟩,⟨false,62789⟩⟩, ⟨⟨true,7134⟩,⟨true,6428⟩⟩,
        ⟨⟨false,492⟩,⟨false,1174⟩⟩, ⟨⟨true,419⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6416059997921⟩,⟨false,6417666291413⟩⟩, [
        ⟨⟨false,6391831619947⟩,⟨false,6393456220659⟩⟩,
        ⟨⟨true,500351991778⟩,⟨true,499848796404⟩⟩,
        ⟨⟨false,48280652827⟩,⟨false,48353818716⟩⟩, ⟨⟨true,4693894474⟩,⟨true,4684138518⟩⟩,
        ⟨⟨false,483362233⟩,⟨false,484615548⟩⟩, ⟨⟨true,50078270⟩,⟨true,49919956⟩⟩,
        ⟨⟨false,5325024⟩,⟨false,5345284⟩⟩, ⟨⟨true,570703⟩,⟨true,567609⟩⟩,
        ⟨⟨false,61528⟩,⟨false,62520⟩⟩, ⟨⟨true,7111⟩,⟨true,6355⟩⟩,
        ⟨⟨false,473⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6416059997921⟩,⟨false,6417666291413⟩⟩,
        ⟨⟨true,502702645829⟩,⟨true,502199680333⟩⟩,
        ⟨⟨false,48523253536⟩,⟨false,48596542912⟩⟩, ⟨⟨true,4718979118⟩,⟨true,4709195508⟩⟩,
        ⟨⟨false,486035320⟩,⟨false,487293115⟩⟩, ⟨⟨true,50364015⟩,⟨true,50205052⟩⟩,
        ⟨⟨false,5356064⟩,⟨false,5376404⟩⟩, ⟨⟨true,574091⟩,⟨true,570987⟩⟩,
        ⟨⟨false,61899⟩,⟨false,62898⟩⟩, ⟨⟨true,7150⟩,⟨true,6396⟩⟩,
        ⟨⟨false,476⟩,⟨false,1206⟩⟩, ⟨⟨true,435⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6422541585474⟩,⟨false,6424150248115⟩⟩, [
        ⟨⟨false,6398271971460⟩,⟨false,6399898967384⟩⟩,
        ⟨⟨true,499625263152⟩,⟨true,499121485116⟩⟩,
        ⟨⟨false,48362783007⟩,⟨false,48436051952⟩⟩, ⟨⟨true,4684598392⟩,⟨true,4674826254⟩⟩,
        ⟨⟨false,484416051⟩,⟨false,485671734⟩⟩, ⟨⟨true,49958639⟩,⟨true,49799961⟩⟩,
        ⟨⟨false,5338606⟩,⟨false,5358959⟩⟩, ⟨⟨true,569178⟩,⟨true,566028⟩⟩,
        ⟨⟨false,61682⟩,⟨false,62722⟩⟩, ⟨⟨true,7115⟩,⟨true,6311⟩⟩,
        ⟨⟨false,457⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6422541585474⟩,⟨false,6424150248115⟩⟩,
        ⟨⟨true,501971249693⟩,⟨true,501467702369⟩⟩,
        ⟨⟨false,48605912838⟩,⟨false,48679305443⟩⟩, ⟨⟨true,4709622957⟩,⟨true,4699823121⟩⟩,
        ⟨⟨false,487095972⟩,⟨false,488356140⟩⟩, ⟨⟨true,50243605⟩,⟨true,50084279⟩⟩,
        ⟨⟨false,5369735⟩,⟨false,5390165⟩⟩, ⟨⟨true,572556⟩,⟨true,569399⟩⟩,
        ⟨⟨false,62053⟩,⟨false,63100⟩⟩, ⟨⟨true,7154⟩,⟨true,6352⟩⟩,
        ⟨⟨false,460⟩,⟨false,1238⟩⟩, ⟨⟨true,451⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5099388295224⟩,⟨false,5105528988424⟩⟩, [
        ⟨⟨false,5069335777110⟩,⟨false,5075481461793⟩⟩,
        ⟨⟨true,551487931837⟩,⟨true,550396273494⟩⟩,
        ⟨⟨false,59839092199⟩,⟨false,60004552476⟩⟩, ⟨⟨true,6537565502⟩,⟨true,6514390553⟩⟩,
        ⟨⟨false,710125676⟩,⟨false,713222384⟩⟩, ⟨⟨true,77911866⟩,⟨true,77510712⟩⟩,
        ⟨⟨false,8471192⟩,⟨false,8522059⟩⟩, ⟨⟨true,933353⟩,⟨true,926975⟩⟩,
        ⟨⟨false,101549⟩,⟨false,102365⟩⟩, ⟨⟨true,11259⟩,⟨true,11119⟩⟩,
        ⟨⟨false,1199⟩,⟨false,1260⟩⟩, ⟨⟨true,163⟩,⟨true,108⟩⟩], [
        ⟨⟨false,5099388295224⟩,⟨false,5105528988424⟩⟩,
        ⟨⟨true,554761671441⟩,⟨true,553667969546⟩⟩,
        ⟨⟨false,60195738473⟩,⟨false,60361707284⟩⟩, ⟨⟨true,6576581114⟩,⟨true,6553319048⟩⟩,
        ⟨⟨false,714380237⟩,⟨false,717489965⟩⟩, ⟨⟨true,78379253⟩,⟨true,77976289⟩⟩,
        ⟨⟨false,8522201⟩,⟨false,8573313⟩⟩, ⟨⟨true,938980⟩,⟨true,932573⟩⟩,
        ⟨⟨false,102162⟩,⟨false,102983⟩⟩, ⟨⟨true,11327⟩,⟨true,11185⟩⟩,
        ⟨⟨false,1204⟩,⟨false,1268⟩⟩, ⟨⟨true,164⟩,⟨true,108⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8340607425751⟩,⟨false,8350169157366⟩⟩, [
        ⟨⟨false,8296032777962⟩,⟨false,8305605621759⟩⟩,
        ⟨⟨true,857338636203⟩,⟨true,855666403567⟩⟩,
        ⟨⟨false,88771829077⟩,⟨false,89017008263⟩⟩, ⟨⟨true,9294552618⟩,⟨true,9261425872⟩⟩,
        ⟨⟨false,971400425⟩,⟨false,975674007⟩⟩, ⟨⟨true,102939281⟩,⟨true,102403666⟩⟩,
        ⟨⟨false,10846857⟩,⟨false,10912751⟩⟩, ⟨⟨true,1162113⟩,⟨true,1154057⟩⟩,
        ⟨⟨false,123277⟩,⟨false,124303⟩⟩, ⟨⟨true,13388⟩,⟨true,13180⟩⟩,
        ⟨⟨false,1373⟩,⟨false,1487⟩⟩, ⟨⟨true,207⟩,⟨true,101⟩⟩], [
        ⟨⟨false,8340607425751⟩,⟨false,8350169157366⟩⟩,
        ⟨⟨true,861991810635⟩,⟨true,860316921659⟩⟩,
        ⟨⟨false,89259618213⟩,⟨false,89505479564⟩⟩, ⟨⟨true,9346090674⟩,⟨true,9312849105⟩⟩,
        ⟨⟨false,976847444⟩,⟨false,981137767⟩⟩, ⟨⟨true,103521119⟩,⟨true,102983238⟩⟩,
        ⟨⟨false,10908781⟩,⟨false,10974973⟩⟩, ⟨⟨true,1168791⟩,⟨true,1160702⟩⟩,
        ⟨⟨false,123990⟩,⟨false,125026⟩⟩, ⟨⟨true,13465⟩,⟨true,13255⟩⟩,
        ⟨⟨false,1378⟩,⟨false,1496⟩⟩, ⟨⟨true,208⟩,⟨true,101⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10383549970025⟩,⟨false,10394964291195⟩⟩, [
        ⟨⟨false,10332328391810⟩,⟨false,10343758590949⟩⟩,
        ⟨⟨true,1021687082201⟩,⟨true,1019711897844⟩⟩,
        ⟨⟨false,102020547532⟩,⟨false,102302821453⟩⟩,
        ⟨⟨true,10371234401⟩,⟨true,10334061966⟩⟩, ⟨⟨false,1058452669⟩,⟨false,1063140869⟩⟩,
        ⟨⟨true,110061825⟩,⟨true,109485295⟩⟩, ⟨⟨false,11424257⟩,⟨false,11494116⟩⟩,
        ⟨⟨true,1209687⟩,⟨true,1201230⟩⟩, ⟨⟨false,127117⟩,⟨false,128224⟩⟩,
        ⟨⟨true,13734⟩,⟨true,13473⟩⟩, ⟨⟨false,1373⟩,⟨false,1537⟩⟩, ⟨⟨true,239⟩,⟨true,85⟩⟩], [
        ⟨⟨false,10383549970025⟩,⟨false,10394964291195⟩⟩,
        ⟨⟨true,1026878542421⟩,⟨true,1024900564963⟩⟩,
        ⟨⟨false,102552011695⟩,⟨false,102835022085⟩⟩,
        ⟨⟨true,10426333419⟩,⟨true,10389038161⟩⟩, ⟨⟨false,1064189391⟩,⟨false,1068895277⟩⟩,
        ⟨⟨true,110667440⟩,⟨true,110088546⟩⟩, ⟨⟨false,11488122⟩,⟨false,11558286⟩⟩,
        ⟨⟨true,1216524⟩,⟨true,1208032⟩⟩, ⟨⟨false,127845⟩,⟨false,128959⟩⟩,
        ⟨⟨true,13811⟩,⟨true,13549⟩⟩, ⟨⟨false,1378⟩,⟨false,1546⟩⟩, ⟨⟨true,240⟩,⟨true,85⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11660463119375⟩,⟨false,11672845644067⟩⟩, [
        ⟨⟨false,11606410723319⟩,⟨false,11618812193136⟩⟩,
        ⟨⟨true,1106483886193⟩,⟨true,1104353132806⟩⟩,
        ⟨⟨false,107664460572⟩,⟨false,107963326807⟩⟩,
        ⟨⟨true,10750480660⟩,⟨true,10711771572⟩⟩, ⟨⟨false,1083819996⟩,⟨false,1088640739⟩⟩,
        ⟨⟨true,111782361⟩,⟨true,111194844⟩⟩, ⟨⟨false,11539835⟩,⟨false,11610608⟩⟩,
        ⟨⟨true,1217618⟩,⟨true,1209051⟩⟩, ⟨⟨false,127627⟩,⟨false,128787⟩⟩,
        ⟨⟨true,13795⟩,⟨true,13485⟩⟩, ⟨⟨false,1357⟩,⟨false,1569⟩⟩, ⟨⟨true,271⟩,⟨true,69⟩⟩], [
        ⟨⟨false,11660463119375⟩,⟨false,11672845644067⟩⟩,
        ⟨⟨true,1111864803975⟩,⟨true,1109731248742⟩⟩,
        ⟨⟨false,108208648374⟩,⟨false,108508266360⟩⟩,
        ⟨⟨true,10806439202⟩,⟨true,10767605253⟩⟩, ⟨⟨false,1089614700⟩,⟨false,1094453334⟩⟩,
        ⟨⟨true,112391925⟩,⟨true,111802030⟩⟩, ⟨⟨false,11603968⟩,⟨false,11675047⟩⟩,
        ⟨⟨true,1224472⟩,⟨true,1215873⟩⟩, ⟨⟨false,128356⟩,⟨false,129525⟩⟩,
        ⟨⟨true,13872⟩,⟨true,13561⟩⟩, ⟨⟨false,1362⟩,⟨false,1578⟩⟩, ⟨⟨true,272⟩,⟨true,69⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12451914083027⟩,⟨false,12464779170599⟩⟩, [
        ⟨⟨false,12396773909930⟩,⟨false,12409659644749⟩⟩,
        ⟨⟨true,1147839377221⟩,⟨true,1145629892639⟩⟩,
        ⟨⟨false,109833269712⟩,⟨false,110139167357⟩⟩,
        ⟨⟨true,10865638109⟩,⟨true,10826399746⟩⟩, ⟨⟨false,1089912815⟩,⟨false,1094770347⟩⟩,
        ⟨⟨true,112110425⟩,⟨true,111520437⟩⟩, ⟨⟨false,11557309⟩,⟨false,11628273⟩⟩,
        ⟨⟨true,1218597⟩,⟨true,1209970⟩⟩, ⟨⟨false,127655⟩,⟨false,128863⟩⟩,
        ⟨⟨true,13827⟩,⟨true,13469⟩⟩, ⟨⟨false,1341⟩,⟨false,1601⟩⟩, ⟨⟨true,303⟩,⟨true,53⟩⟩], [
        ⟨⟨false,12451914083027⟩,⟨false,12464779170599⟩⟩,
        ⟨⟨true,1153277776905⟩,⟨true,1151065500996⟩⟩,
        ⟨⟨false,110380513419⟩,⟨false,110687166589⟩⟩,
        ⟨⟨true,10921760405⟩,⟨true,10882396738⟩⟩, ⟨⟨false,1095716290⟩,⟨false,1100591754⟩⟩,
        ⟨⟨true,112720465⟩,⟨true,112128096⟩⟩, ⟨⟨false,11621468⟩,⟨false,11692738⟩⟩,
        ⟨⟨true,1225453⟩,⟨true,1216795⟩⟩, ⟨⟨false,128384⟩,⟨false,129601⟩⟩,
        ⟨⟨true,13904⟩,⟨true,13545⟩⟩, ⟨⟨false,1346⟩,⟨false,1610⟩⟩, ⟨⟨true,304⟩,⟨true,53⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12938370694821⟩,⟨false,12951460169757⟩⟩, [
        ⟨⟨false,12882875412016⟩,⟨false,12895986343978⟩⟩,
        ⟨⟨true,1166320085800⟩,⟨true,1164071076917⟩⟩,
        ⟨⟨false,110541032829⟩,⟨false,110849683837⟩⟩,
        ⟨⟨true,10893258532⟩,⟨true,10853863471⟩⟩, ⟨⟨false,1090989511⟩,⟨false,1095855242⟩⟩,
        ⟨⟨true,112153465⟩,⟨true,111563034⟩⟩, ⟨⟨false,11558987⟩,⟨false,11630016⟩⟩,
        ⟨⟨true,1218691⟩,⟨true,1210014⟩⟩, ⟨⟨false,127639⟩,⟨false,128895⟩⟩,
        ⟨⟨true,13859⟩,⟨true,13453⟩⟩, ⟨⟨false,1325⟩,⟨false,1633⟩⟩, ⟨⟨true,335⟩,⟨true,37⟩⟩], [
        ⟨⟨false,12938370694821⟩,⟨false,12951460169757⟩⟩,
        ⟨⟨true,1171772258811⟩,⟨true,1169520464645⟩⟩,
        ⟨⟨false,111088816755⟩,⟨false,111398224074⟩⟩,
        ⟨⟨true,10949402279⟩,⟨true,10909881849⟩⟩, ⟨⟨false,1096793837⟩,⟨false,1101677508⟩⟩,
        ⟨⟨true,112763540⟩,⟨true,112170730⟩⟩, ⟨⟨false,11623148⟩,⟨false,11694483⟩⟩,
        ⟨⟨true,1225547⟩,⟨true,1216839⟩⟩, ⟨⟨false,128368⟩,⟨false,129633⟩⟩,
        ⟨⟨true,13936⟩,⟨true,13529⟩⟩, ⟨⟨false,1330⟩,⟨false,1642⟩⟩, ⟨⟨true,336⟩,⟨true,37⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13234868616423⟩,⟨false,13248050861709⟩⟩, [
        ⟨⟨false,13179288089883⟩,⟨false,13192492098947⟩⟩,
        ⟨⟨true,1173326146961⟩,⟨true,1171057214363⟩⟩,
        ⟨⟨false,110710718952⟩,⟨false,111020304999⟩⟩,
        ⟨⟨true,10897526385⟩,⟨true,10858096197⟩⟩, ⟨⟨false,1091097533⟩,⟨false,1095964508⟩⟩,
        ⟨⟨true,112156337⟩,⟨true,111565825⟩⟩, ⟨⟨false,11559037⟩,⟨false,11630118⟩⟩,
        ⟨⟨true,1218723⟩,⟨true,1209998⟩⟩, ⟨⟨false,127623⟩,⟨false,128927⟩⟩,
        ⟨⟨true,13891⟩,⟨true,13437⟩⟩, ⟨⟨false,1309⟩,⟨false,1665⟩⟩, ⟨⟨true,367⟩,⟨true,21⟩⟩], [
        ⟨⟨false,13234868616423⟩,⟨false,13248050861709⟩⟩,
        ⟨⟨true,1178780444733⟩,⟨true,1176508728304⟩⟩,
        ⟨⟨false,111258557144⟩,⟨false,111568899631⟩⟩,
        ⟨⟨true,10953671548⟩,⟨true,10914115989⟩⟩, ⟨⟨false,1096901897⟩,⟨false,1101786810⟩⟩,
        ⟨⟨true,112766414⟩,⟨true,112173522⟩⟩, ⟨⟨false,11623198⟩,⟨false,11694585⟩⟩,
        ⟨⟨true,1225579⟩,⟨true,1216823⟩⟩, ⟨⟨false,128352⟩,⟨false,129665⟩⟩,
        ⟨⟨true,13968⟩,⟨true,13513⟩⟩, ⟨⟨false,1314⟩,⟨false,1674⟩⟩, ⟨⟨true,368⟩,⟨true,21⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13414076305479⟩,⟨false,13427288043523⟩⟩, [
        ⟨⟨false,13358486701960⟩,⟨false,13371720267096⟩⟩,
        ⟨⟨true,1174971002978⟩,⟨true,1172691790821⟩⟩,
        ⟨⟨false,110728702110⟩,⟨false,111038501784⟩⟩,
        ⟨⟨true,10897748049⟩,⟨true,10858313978⟩⟩, ⟨⟨false,1091100302⟩,⟨false,1095967380⟩⟩,
        ⟨⟨true,112156403⟩,⟨true,111565841⟩⟩, ⟨⟨false,11559021⟩,⟨false,11630150⟩⟩,
        ⟨⟨true,1218755⟩,⟨true,1209982⟩⟩, ⟨⟨false,127607⟩,⟨false,128959⟩⟩,
        ⟨⟨true,13923⟩,⟨true,13421⟩⟩, ⟨⟨false,1293⟩,⟨false,1697⟩⟩, ⟨⟨true,399⟩,⟨true,5⟩⟩], [
        ⟨⟨false,13414076305479⟩,⟨false,13427288043523⟩⟩,
        ⟨⟨true,1180425410611⟩,⟨true,1178143414629⟩⟩,
        ⟨⟨false,111276541711⟩,⟨false,111587097830⟩⟩,
        ⟨⟨true,10953893230⟩,⟨true,10914333788⟩⟩, ⟨⟨false,1096904667⟩,⟨false,1101789683⟩⟩,
        ⟨⟨true,112766480⟩,⟨true,112173538⟩⟩, ⟨⟨false,11623182⟩,⟨false,11694617⟩⟩,
        ⟨⟨true,1225611⟩,⟨true,1216807⟩⟩, ⟨⟨false,128336⟩,⟨false,129697⟩⟩,
        ⟨⟨true,14000⟩,⟨true,13497⟩⟩, ⟨⟨false,1298⟩,⟨false,1706⟩⟩, ⟨⟨true,400⟩,⟨true,5⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13521479920635⟩,⟨false,13534708334455⟩⟩, [
        ⟨⟨false,13465887815513⟩,⟨false,13479138082232⟩⟩,
        ⟨⟨true,1174396247887⟩,⟨true,1172111068843⟩⟩,
        ⟨⟨false,110733643492⟩,⟨false,111043514997⟩⟩,
        ⟨⟨true,10897700255⟩,⟨true,10858265164⟩⟩, ⟨⟨false,1091100781⟩,⟨false,1095967915⟩⟩,
        ⟨⟨true,112156418⟩,⟨true,111565808⟩⟩, ⟨⟨false,11559005⟩,⟨false,11630182⟩⟩,
        ⟨⟨true,1218772⟩,⟨true,1209951⟩⟩, ⟨⟨false,127591⟩,⟨false,128991⟩⟩,
        ⟨⟨true,13940⟩,⟨true,13390⟩⟩, ⟨⟨false,1277⟩,⟨false,1729⟩⟩, ⟨⟨true,416⟩,⟨false,26⟩⟩], [
        ⟨⟨false,13521479920635⟩,⟨false,13534708334455⟩⟩,
        ⟨⟨true,1179850631254⟩,⟨true,1177562668614⟩⟩,
        ⟨⟨false,111281483343⟩,⟨false,111592111294⟩⟩,
        ⟨⟨true,10953845435⟩,⟨true,10914284974⟩⟩, ⟨⟨false,1096905146⟩,⟨false,1101790218⟩⟩,
        ⟨⟨true,112766495⟩,⟨true,112173505⟩⟩, ⟨⟨false,11623166⟩,⟨false,11694649⟩⟩,
        ⟨⟨true,1225628⟩,⟨true,1216776⟩⟩, ⟨⟨false,128320⟩,⟨false,129729⟩⟩,
        ⟨⟨true,14017⟩,⟨true,13466⟩⟩, ⟨⟨false,1282⟩,⟨false,1738⟩⟩, ⟨⟨true,417⟩,⟨false,26⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13585306598518⟩,⟨false,13598555020505⟩⟩, [
        ⟨⟨false,13529701150160⟩,⟨false,13542971492815⟩⟩,
        ⟨⟨true,1173122687840⟩,⟨true,1170833512652⟩⟩,
        ⟨⟨false,110760184521⟩,⟨false,111070204923⟩⟩,
        ⟨⟨true,10897124993⟩,⟨true,10857685093⟩⟩, ⟨⟨false,1091113671⟩,⟨false,1095980983⟩⟩,
        ⟨⟨true,112156142⟩,⟨true,111565481⟩⟩, ⟨⟨false,11558991⟩,⟨false,11630216⟩⟩,
        ⟨⟨true,1218788⟩,⟨true,1209919⟩⟩, ⟨⟨false,127575⟩,⟨false,129023⟩⟩,
        ⟨⟨true,13956⟩,⟨true,13358⟩⟩, ⟨⟨false,1261⟩,⟨false,1761⟩⟩, ⟨⟨true,432⟩,⟨false,58⟩⟩], [
        ⟨⟨false,13585306598518⟩,⟨false,13598555020505⟩⟩,
        ⟨⟨true,1178576781951⟩,⟨true,1176284823940⟩⟩,
        ⟨⟨false,111308030862⟩,⟨false,111618807706⟩⟩,
        ⟨⟨true,10953270023⟩,⟨true,10913704751⟩⟩, ⟨⟨false,1096918039⟩,⟨false,1101803291⟩⟩,
        ⟨⟨true,112766219⟩,⟨true,112173178⟩⟩, ⟨⟨false,11623152⟩,⟨false,11694683⟩⟩,
        ⟨⟨true,1225644⟩,⟨true,1216744⟩⟩, ⟨⟨false,128304⟩,⟨false,129761⟩⟩,
        ⟨⟨true,14033⟩,⟨true,13434⟩⟩, ⟨⟨false,1266⟩,⟨false,1770⟩⟩, ⟨⟨true,433⟩,⟨false,58⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13622919953318⟩,⟨false,13636186284513⟩⟩, [
        ⟨⟨false,13567291530453⟩,⟨false,13580579851947⟩⟩,
        ⟨⟨true,1171820488283⟩,⟨true,1169528519876⟩⟩,
        ⟨⟨false,110805961232⟩,⟨false,111116157407⟩⟩,
        ⟨⟨true,10895492430⟩,⟨true,10856043644⟩⟩, ⟨⟨false,1091172685⟩,⟨false,1096040457⟩⟩,
        ⟨⟨true,112154003⟩,⟨true,111563276⟩⟩, ⟨⟨false,11559048⟩,⟨false,11630321⟩⟩,
        ⟨⟨true,1218804⟩,⟨true,1209887⟩⟩, ⟨⟨false,127559⟩,⟨false,129055⟩⟩,
        ⟨⟨true,13972⟩,⟨true,13326⟩⟩, ⟨⟨false,1245⟩,⟨false,1793⟩⟩, ⟨⟨true,448⟩,⟨false,90⟩⟩], [
        ⟨⟨false,13622919953318⟩,⟨false,13636186284513⟩⟩,
        ⟨⟨true,1177273763101⟩,⟨true,1174979012913⟩⟩,
        ⟨⟨false,111353837202⟩,⟨false,111664789825⟩⟩,
        ⟨⟨true,10951636373⟩,⟨true,10912062214⟩⟩, ⟨⟨false,1096977092⟩,⟨false,1101862801⟩⟩,
        ⟨⟨true,112764077⟩,⟨true,112170972⟩⟩, ⟨⟨false,11623209⟩,⟨false,11694788⟩⟩,
        ⟨⟨true,1225660⟩,⟨true,1216712⟩⟩, ⟨⟨false,128288⟩,⟨false,129793⟩⟩,
        ⟨⟨true,14049⟩,⟨true,13402⟩⟩, ⟨⟨false,1250⟩,⟨false,1802⟩⟩, ⟨⟨true,449⟩,⟨false,90⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13644900494910⟩,⟨false,13658180965194⟩⟩, [
        ⟨⟨false,13589244998799⟩,⟨false,13602547514058⟩⟩,
        ⟨⟨true,1170735907015⟩,⟨true,1168441943933⟩⟩,
        ⟨⟨false,110859933864⟩,⟨false,111170299961⟩⟩,
        ⟨⟨true,10892786873⟩,⟨true,10853326173⟩⟩, ⟨⟨false,1091309270⟩,⟨false,1096177846⟩⟩,
        ⟨⟨true,112147081⟩,⟨true,111556261⟩⟩, ⟨⟨false,11559379⟩,⟨false,11630703⟩⟩,
        ⟨⟨true,1218810⟩,⟨true,1209845⟩⟩, ⟨⟨false,127543⟩,⟨false,129087⟩⟩,
        ⟨⟨true,13988⟩,⟨true,13294⟩⟩, ⟨⟨false,1229⟩,⟨false,1825⟩⟩, ⟨⟨true,464⟩,⟨false,122⟩⟩], [
        ⟨⟨false,13644900494910⟩,⟨false,13658180965194⟩⟩,
        ⟨⟨true,1176187824753⟩,⟨true,1173891080794⟩⟩,
        ⟨⟨false,111407878352⟩,⟨false,111719000934⟩⟩,
        ⟨⟨true,10948927332⟩,⟨true,10909341254⟩⟩, ⟨⟨false,1097113856⟩,⟨false,1102000371⟩⟩,
        ⟨⟨true,112757147⟩,⟨true,112163945⟩⟩, ⟨⟨false,11623540⟩,⟨false,11695170⟩⟩,
        ⟨⟨true,1225666⟩,⟨true,1216670⟩⟩, ⟨⟨false,128272⟩,⟨false,129825⟩⟩,
        ⟨⟨true,14065⟩,⟨true,13370⟩⟩, ⟨⟨false,1234⟩,⟨false,1834⟩⟩, ⟨⟨true,465⟩,⟨false,122⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13657638200149⟩,⟨false,13670929049419⟩⟩, [
        ⟨⟨false,13601956277346⟩,⟨false,13615269207883⟩⟩,
        ⟨⟨true,1169919314540⟩,⟨true,1167623900075⟩⟩,
        ⟨⟨false,110912620567⟩,⟨false,111223136056⟩⟩,
        ⟨⟨true,10889372600⟩,⟨true,10849898620⟩⟩, ⟨⟨false,1091531479⟩,⟨false,1096401177⟩⟩,
        ⟨⟨true,112132580⟩,⟨true,111541623⟩⟩, ⟨⟨false,11560309⟩,⟨false,11631686⟩⟩,
        ⟨⟨true,1218771⟩,⟨true,1209757⟩⟩, ⟨⟨false,127527⟩,⟨false,129119⟩⟩,
        ⟨⟨true,14004⟩,⟨true,13262⟩⟩, ⟨⟨false,1213⟩,⟨false,1857⟩⟩, ⟨⟨true,480⟩,⟨false,154⟩⟩], [
        ⟨⟨false,13657638200149⟩,⟨false,13670929049419⟩⟩,
        ⟨⟨true,1175369519696⟩,⟨true,1173071324964⟩⟩,
        ⟨⟨false,111460676521⟩,⟨false,111771948574⟩⟩,
        ⟨⟨true,10945505775⟩,⟨true,10905906401⟩⟩, ⟨⟨false,1097336543⟩,⟨false,1102224183⟩⟩,
        ⟨⟨true,112742612⟩,⟨true,112149277⟩⟩, ⟨⟨false,11624471⟩,⟨false,11696155⟩⟩,
        ⟨⟨true,1225626⟩,⟨true,1216582⟩⟩, ⟨⟨false,128256⟩,⟨false,129857⟩⟩,
        ⟨⟨true,14081⟩,⟨true,13338⟩⟩, ⟨⟨false,1218⟩,⟨false,1866⟩⟩, ⟨⟨true,481⟩,⟨false,154⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13664958021581⟩,⟨false,13678256123692⟩⟩, [
        ⟨⟨false,13609253095695⟩,⟨false,13622573299621⟩⟩,
        ⟨⟨true,1169341734438⟩,⟨true,1167045267174⟩⟩,
        ⟨⟨false,110958471206⟩,⟨false,111269110497⟩⟩,
        ⟨⟨true,10885722232⟩,⟨true,10846235029⟩⟩, ⟨⟨false,1091822938⟩,⟨false,1096693981⟩⟩,
        ⟨⟨true,112109261⟩,⟨true,111518132⟩⟩, ⟨⟨false,11562159⟩,⟨false,11633597⟩⟩,
        ⟨⟨true,1218645⟩,⟨true,1209581⟩⟩, ⟨⟨false,127514⟩,⟨false,129154⟩⟩,
        ⟨⟨true,14020⟩,⟨true,13230⟩⟩, ⟨⟨false,1197⟩,⟨false,1889⟩⟩, ⟨⟨true,496⟩,⟨false,186⟩⟩], [
        ⟨⟨false,13664958021581⟩,⟨false,13678256123692⟩⟩,
        ⟨⟨true,1174790108156⟩,⟨true,1172490860669⟩⟩,
        ⟨⟨false,111506673393⟩,⟨false,111818069383⟩⟩,
        ⟨⟨true,10941843694⟩,⟨true,10902231079⟩⟩, ⟨⟨false,1097628944⟩,⟨false,1102517932⟩⟩,
        ⟨⟨true,112719217⟩,⟨true,112125711⟩⟩, ⟨⟨false,11626327⟩,⟨false,11698071⟩⟩,
        ⟨⟨true,1225499⟩,⟨true,1216404⟩⟩, ⟨⟨false,128243⟩,⟨false,129892⟩⟩,
        ⟨⟨true,14097⟩,⟨true,13306⟩⟩, ⟨⟨false,1202⟩,⟨false,1898⟩⟩, ⟨⟨true,497⟩,⟨false,186⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13669129271992⟩,⟨false,13682432260039⟩⟩, [
        ⟨⟨false,13613405834165⟩,⟨false,13626730933425⟩⟩,
        ⟨⟨true,1168950779607⟩,⟨true,1166653562806⟩⟩,
        ⟨⟨false,110995353518⟩,⟨false,111306091462⟩⟩,
        ⟨⟨true,10882235637⟩,⟨true,10842736232⟩⟩, ⟨⟨false,1092153213⟩,⟨false,1097025708⟩⟩,
        ⟨⟨true,112077930⟩,⟨true,111486596⟩⟩, ⟨⟨false,11565118⟩,⟨false,11636620⟩⟩,
        ⟨⟨true,1218385⟩,⟨true,1209271⟩⟩, ⟨⟨false,127518⟩,⟨false,129206⟩⟩,
        ⟨⟨true,14036⟩,⟨true,13198⟩⟩, ⟨⟨false,1181⟩,⟨false,1921⟩⟩, ⟨⟨true,512⟩,⟨false,218⟩⟩], [
        ⟨⟨false,13669129271992⟩,⟨false,13682432260039⟩⟩,
        ⟨⟨true,1174397403273⟩,⟨true,1172097405792⟩⟩,
        ⟨⟨false,111543721494⟩,⟨false,111855216308⟩⟩,
        ⟨⟨true,10938341361⟩,⟨true,10898716516⟩⟩, ⟨⟨false,1097960717⟩,⟨false,1102851161⟩⟩,
        ⟨⟨true,112687745⟩,⟨true,112094029⟩⟩, ⟨⟨false,11629301⟩,⟨false,11701110⟩⟩,
        ⟨⟨true,1225237⟩,⟨true,1216093⟩⟩, ⟨⟨false,128247⟩,⟨false,129944⟩⟩,
        ⟨⟨true,14113⟩,⟨true,13274⟩⟩, ⟨⟨false,1186⟩,⟨false,1930⟩⟩, ⟨⟨true,513⟩,⟨false,218⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13671486429057⟩,⟨false,13684792614084⟩⟩, [
        ⟨⟨false,13615748934774⟩,⟨false,13629077233458⟩⟩,
        ⟨⟨true,1168694895975⟩,⟨true,1166397156858⟩⟩,
        ⟨⟨false,111023341356⟩,⟨false,111334155714⟩⟩,
        ⟨⟨true,10879169674⟩,⟨true,10839659647⟩⟩, ⟨⟨false,1092489589⟩,⟨false,1097363529⟩⟩,
        ⟨⟨true,112040989⟩,⟨true,111449423⟩⟩, ⟨⟨false,11569161⟩,⟨false,11640737⟩⟩,
        ⟨⟨true,1217958⟩,⟨true,1208796⟩⟩, ⟨⟨false,127543⟩,⟨false,129279⟩⟩,
        ⟨⟨true,14052⟩,⟨true,13166⟩⟩, ⟨⟨false,1165⟩,⟨false,1953⟩⟩, ⟨⟨true,528⟩,⟨false,250⟩⟩], [
        ⟨⟨false,13671486429057⟩,⟨false,13684792614084⟩⟩,
        ⟨⟨true,1174139979768⟩,⟨true,1171839459168⟩⟩,
        ⟨⟨false,111571878289⟩,⟨false,111883449726⟩⟩,
        ⟨⟨true,10935256834⟩,⟨true,10895621331⟩⟩, ⟨⟨false,1098299137⟩,⟨false,1103191030⟩⟩,
        ⟨⟨true,112650575⟩,⟨true,112056631⟩⟩, ⟨⟨false,11633372⟩,⟨false,11705249⟩⟩,
        ⟨⟨true,1224810⟩,⟨true,1215615⟩⟩, ⟨⟨false,128272⟩,⟨false,130017⟩⟩,
        ⟨⟨true,14129⟩,⟨true,13242⟩⟩, ⟨⟨false,1170⟩,⟨false,1962⟩⟩, ⟨⟨true,529⟩,⟨false,250⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,647926494939⟩,⟨false,657743563044⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,647926494939⟩,⟨false,657743563044⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z89B0
