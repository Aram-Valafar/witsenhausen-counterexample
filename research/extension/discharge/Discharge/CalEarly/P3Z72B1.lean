import Discharge.CalEarly.P3Z72D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z72B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z72D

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

private def midA : Iv := ⟨⟨false,22629846253038⟩,⟨false,22631884206006⟩⟩
private def halfA : Iv := ⟨⟨false,4013385816007⟩,⟨false,4013449009539⟩⟩
private def midB : Iv := ⟨⟨false,30707643648730⟩,⟨false,30708694221981⟩⟩
private def halfB : Iv := ⟨⟨false,4063361006435⟩,⟨false,4064411579686⟩⟩
private def midDiff : Iv := ⟨⟨true,8077797395696⟩,⟨true,8076810015973⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139281322385⟩,⟨true,4139226535778⟩⟩,
    ⟨⟨false,132023004104⟩,⟨false,132023927007⟩⟩, ⟨⟨false,1177294157⟩,⟨false,1177384985⟩⟩,
    ⟨⟨true,13616292⟩,⟨true,13616167⟩⟩, ⟨⟨true,1045473⟩,⟨true,1045382⟩⟩,
    ⟨⟨false,10914⟩,⟨false,10918⟩⟩, ⟨⟨false,1357⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139227623395⟩,⟨false,4139280270642⟩⟩,
    ⟨⟨false,129047600622⟩,⟨false,129083600585⟩⟩, ⟨⟨false,1404555900⟩,⟨false,1405224458⟩⟩,
    ⟨⟨true,11486990⟩,⟨true,11474507⟩⟩, ⟨⟨true,1212785⟩,⟨true,1211530⟩⟩,
    ⟨⟨false,4435⟩,⟨false,4458⟩⟩, ⟨⟨false,1785⟩,⟨false,1793⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1826066817056⟩,⟨false,1826667126613⟩⟩, [
        ⟨⟨false,1814598742630⟩,⟨false,1815204888403⟩⟩,
        ⟨⟨true,203620164196⟩,⟨true,203454730298⟩⟩,
        ⟨⟨false,22842921785⟩,⟨false,22872671730⟩⟩, ⟨⟨true,2572818195⟩,⟨true,2568190611⟩⟩,
        ⟨⟨false,289127057⟩,⟨false,289795470⟩⟩, ⟨⟨true,32685705⟩,⟨true,32593365⟩⟩,
        ⟨⟨false,3679087⟩,⟨false,3691489⟩⟩, ⟨⟨true,417472⟩,⟨true,415817⟩⟩,
        ⟨⟨false,47045⟩,⟨false,47284⟩⟩, ⟨⟨true,5383⟩,⟨true,5309⟩⟩,
        ⟨⟨false,579⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1826066817056⟩,⟨false,1826667126613⟩⟩,
        ⟨⟨true,204909498758⟩,⟨true,204744076520⟩⟩,
        ⟨⟨false,22988077626⟩,⟨false,23017900282⟩⟩, ⟨⟨true,2589198497⟩,⟨true,2584554203⟩⟩,
        ⟨⟨false,290974172⟩,⟨false,291645452⟩⟩, ⟨⟨true,32894915⟩,⟨true,32802139⟩⟩,
        ⟨⟨false,3702709⟩,⟨false,3715182⟩⟩, ⟨⟨true,420159⟩,⟨true,418489⟩⟩,
        ⟨⟨false,47347⟩,⟨false,47590⟩⟩, ⟨⟨true,5417⟩,⟨true,5342⟩⟩,
        ⟨⟨false,584⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3155884609334⟩,⟨false,3156871572267⟩⟩, [
        ⟨⟨false,3138079507001⟩,⟨false,3139076520433⟩⟩,
        ⟨⟨true,332902386176⟩,⟨true,332627772620⟩⟩,
        ⟨⟨false,35473429086⟩,⟨false,35520967631⟩⟩, ⟨⟨true,3812520195⟩,⟨true,3805436706⟩⟩,
        ⟨⟨false,410540813⟩,⟨false,411521905⟩⟩, ⟨⟨true,44659283⟩,⟨true,44528971⟩⟩,
        ⟨⟨false,4854438⟩,⟨false,4871339⟩⟩, ⟨⟨true,533946⟩,⟨true,531742⟩⟩,
        ⟨⟨false,58479⟩,⟨false,58818⟩⟩, ⟨⟨true,6548⟩,⟨true,6419⟩⟩,
        ⟨⟨false,668⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3155884609334⟩,⟨false,3156871572267⟩⟩,
        ⟨⟨true,334812427079⟩,⟨true,334537879542⟩⟩,
        ⟨⟨false,35679502054⟩,⟨false,35727143953⟩⟩, ⟨⟨true,3834895647⟩,⟨true,3827788826⟩⟩,
        ⟨⟨false,412977657⟩,⟨false,413962632⟩⟩, ⟨⟨true,44926805⟩,⟨true,44795915⟩⟩,
        ⟨⟨false,4883812⟩,⟨false,4900796⟩⟩, ⟨⟨true,537203⟩,⟨true,534982⟩⟩,
        ⟨⟨false,58839⟩,⟨false,59181⟩⟩, ⟨⟨true,6589⟩,⟨true,6457⟩⟩,
        ⟨⟨false,673⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4116287701803⟩,⟨false,4117517469846⟩⟩, [
        ⟨⟨false,4095166805766⟩,⟨false,4096409484049⟩⟩,
        ⟨⟨true,412422932206⟩,⟨true,412076587117⟩⟩,
        ⟨⟨false,42085411213⟩,⟨false,42143311169⟩⟩, ⟨⟨true,4365418301⟩,⟨true,4357093862⟩⟩,
        ⟨⟨false,456681280⟩,⟨false,457798530⟩⟩, ⟨⟨true,48542059⟩,⟨true,48397516⟩⟩,
        ⟨⟨false,5179540⟩,⟨false,5197915⟩⟩, ⟨⟨true,561488⟩,⟨true,559116⟩⟩,
        ⟨⟨false,60771⟩,⟨false,61169⟩⟩, ⟨⟨true,6769⟩,⟨true,6591⟩⟩,
        ⟨⟨false,660⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4116287701803⟩,⟨false,4117517469846⟩⟩,
        ⟨⟨true,414609572194⟩,⟨true,414263342367⟩⟩,
        ⟨⟨false,42314623150⟩,⟨false,42372638585⟩⟩, ⟨⟨true,4389736226⟩,⟨true,4381386035⟩⟩,
        ⟨⟨false,459281176⟩,⟨false,460402629⟩⟩, ⟨⟨true,48823351⟩,⟨true,48678196⟩⟩,
        ⟨⟨false,5210078⟩,⟨false,5228535⟩⟩, ⟨⟨true,564843⟩,⟨true,562455⟩⟩,
        ⟨⟨false,61134⟩,⟨false,61536⟩⟩, ⟨⟨true,6813⟩,⟨true,6629⟩⟩,
        ⟨⟨false,665⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4804149032543⟩,⟨false,4805526637121⟩⟩, [
        ⟨⟨false,4781414700340⟩,⟨false,4782807035041⟩⟩,
        ⟨⟨true,459376044822⟩,⟨true,458982650346⟩⟩,
        ⟨⟨false,45303705876⟩,⟨false,45367443099⟩⟩, ⟨⟨true,4587641911⟩,⟨true,4578730004⟩⟩,
        ⟨⟨false,472000465⟩,⟨false,473171573⟩⟩, ⟨⟨true,49609352⟩,⟨true,49460101⟩⟩,
        ⟨⟨false,5253483⟩,⟨false,5272283⟩⟩, ⟨⟨true,566704⟩,⟨true,564259⟩⟩,
        ⟨⟨false,61109⟩,⟨false,61558⟩⟩, ⟨⟨true,6818⟩,⟨true,6592⟩⟩,
        ⟨⟨false,644⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4804149032543⟩,⟨false,4805526637121⟩⟩,
        ⟨⟨true,461673766979⟩,⟨true,461280519599⟩⟩,
        ⟨⟨false,45540597911⟩,⟨false,45604455068⟩⟩, ⟨⟨true,4612493344⟩,⟨true,4603554902⟩⟩,
        ⟨⟨false,474637441⟩,⟨false,475812837⟩⟩, ⟨⟨true,49893241⟩,⟨true,49743370⟩⟩,
        ⟨⟨false,5284201⟩,⟨false,5303090⟩⟩, ⟨⟨true,570075⟩,⟨true,567611⟩⟩,
        ⟨⟨false,61473⟩,⟨false,61925⟩⟩, ⟨⟨true,6862⟩,⟨true,6630⟩⟩,
        ⟨⟨false,649⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5292727334543⟩,⟨false,5294191454176⟩⟩, [
        ⟨⟨false,5269285373972⟩,⟨false,5270765294933⟩⟩,
        ⟨⟨true,485567866894⟩,⟨true,485143592962⟩⟩,
        ⟨⟨false,46715275460⟩,⟨false,46782147317⟩⟩, ⟨⟨true,4664520729⟩,⟨true,4655355872⟩⟩,
        ⟨⟨false,476184351⟩,⟨false,477373986⟩⟩, ⟨⟨true,49840379⟩,⟨true,49689812⟩⟩,
        ⟨⟨false,5266148⟩,⟨false,5285067⟩⟩, ⟨⟨true,567436⟩,⟨true,564939⟩⟩,
        ⟨⟨false,61124⟩,⟨false,61621⟩⟩, ⟨⟨true,6850⟩,⟨true,6576⟩⟩,
        ⟨⟨false,628⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5292727334543⟩,⟨false,5294191454176⟩⟩,
        ⟨⟨true,487903985894⟩,⟨true,487479875260⟩⟩,
        ⟨⟨false,46954264920⟩,⟨false,47021258190⟩⟩, ⟨⟨true,4689487540⟩,⟨true,4680295937⟩⟩,
        ⟨⟨false,478827687⟩,⟨false,480021627⟩⟩, ⟨⟨true,50124624⟩,⟨true,49973433⟩⟩,
        ⟨⟨false,5296884⟩,⟨false,5315898⟩⟩, ⟨⟨true,570808⟩,⟨true,568293⟩⟩,
        ⟨⟨false,61488⟩,⟨false,61988⟩⟩, ⟨⟨true,6894⟩,⟨true,6614⟩⟩,
        ⟨⟨false,633⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5636881784922⟩,⟨false,5638393836749⟩⟩, [
        ⟨⟨false,5613176746889⟩,⟨false,5614705165108⟩⟩,
        ⟨⟨true,498939819965⟩,⟨true,498495204239⟩⟩,
        ⟨⟨false,47239875639⟩,⟨false,47308306937⟩⟩, ⟨⟨true,4685461792⟩,⟨true,4676203336⟩⟩,
        ⟨⟨false,477021691⟩,⟨false,478216440⟩⟩, ⟨⟨true,49874625⟩,⟨true,49723766⟩⟩,
        ⟨⟨false,5267516⟩,⟨false,5286492⟩⟩, ⟨⟨true,567519⟩,⟨true,564972⟩⟩,
        ⟨⟨false,61108⟩,⟨false,61653⟩⟩, ⟨⟨true,6882⟩,⟨true,6560⟩⟩,
        ⟨⟨false,612⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5636881784922⟩,⟨false,5638393836749⟩⟩,
        ⟨⟨true,501286387225⟩,⟨true,500841941033⟩⟩,
        ⟨⟨false,47479285009⟩,⟨false,47547838144⟩⟩, ⟨⟨true,4710445680⟩,⟨true,4701160433⟩⟩,
        ⟨⟨false,479665725⟩,⟨false,480864783⟩⟩, ⟨⟨true,50158901⟩,⟨true,50007414⟩⟩,
        ⟨⟨false,5298254⟩,⟨false,5317327⟩⟩, ⟨⟨true,570891⟩,⟨true,568326⟩⟩,
        ⟨⟨false,61472⟩,⟨false,62020⟩⟩, ⟨⟨true,6926⟩,⟨true,6598⟩⟩,
        ⟨⟨false,617⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5877295111139⟩,⟨false,5878831570284⟩⟩, [
        ⟨⟨false,5853518594959⟩,⟨false,5855071665360⟩⟩,
        ⟨⟨true,504711682178⟩,⟨true,504253574024⟩⟩,
        ⟨⟨false,47382228603⟩,⟨false,47451329523⟩⟩, ⟨⟨true,4689106262⟩,⟨true,4679821779⟩⟩,
        ⟨⟨false,477115893⟩,⟨false,478311601⟩⟩, ⟨⟨true,49877180⟩,⟨true,49726251⟩⟩,
        ⟨⟨false,5267559⟩,⟨false,5286584⟩⟩, ⟨⟨true,567551⟩,⟨true,564956⟩⟩,
        ⟨⟨false,61092⟩,⟨false,61685⟩⟩, ⟨⟨true,6914⟩,⟨true,6544⟩⟩,
        ⟨⟨false,596⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5877295111139⟩,⟨false,5878831570284⟩⟩,
        ⟨⟨true,507060064763⟩,⟨true,506602127562⟩⟩,
        ⟨⟨false,47621685279⟩,⟨false,47690908121⟩⟩, ⟨⟨true,4714091416⟩,⟨true,4704780132⟩⟩,
        ⟨⟨false,479759962⟩,⟨false,480959979⟩⟩, ⟨⟨true,50161457⟩,⟨true,50009900⟩⟩,
        ⟨⟨false,5298297⟩,⟨false,5317419⟩⟩, ⟨⟨true,570923⟩,⟨true,568310⟩⟩,
        ⟨⟨false,61456⟩,⟨false,62052⟩⟩, ⟨⟨true,6958⟩,⟨true,6582⟩⟩,
        ⟨⟨false,601⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6043847020825⟩,⟨false,6045394108712⟩⟩, [
        ⟨⟨false,6020062111950⟩,⟨false,6021625868986⟩⟩,
        ⟨⟨true,506223804279⟩,⟨true,505756659451⟩⟩,
        ⟨⟨false,47398861361⟩,⟨false,47468150462⟩⟩, ⟨⟨true,4689313431⟩,⟨true,4680025487⟩⟩,
        ⟨⟨false,477118519⟩,⟨false,478314325⟩⟩, ⟨⟨true,49877244⟩,⟨true,49726266⟩⟩,
        ⟨⟨false,5267543⟩,⟨false,5286616⟩⟩, ⟨⟨true,567583⟩,⟨true,564940⟩⟩,
        ⟨⟨false,61076⟩,⟨false,61717⟩⟩, ⟨⟨true,6946⟩,⟨true,6528⟩⟩,
        ⟨⟨false,580⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6043847020825⟩,⟨false,6045394108712⟩⟩,
        ⟨⟨true,508572289583⟩,⟨true,508105315714⟩⟩,
        ⟨⟨false,47638319372⟩,⟨false,47707730401⟩⟩, ⟨⟨true,4714298602⟩,⟨true,4704983861⟩⟩,
        ⟨⟨false,479762589⟩,⟨false,480962703⟩⟩, ⟨⟨true,50161521⟩,⟨true,50009915⟩⟩,
        ⟨⟨false,5298281⟩,⟨false,5317451⟩⟩, ⟨⟨true,570955⟩,⟨true,568294⟩⟩,
        ⟨⟨false,61440⟩,⟨false,62084⟩⟩, ⟨⟨true,6990⟩,⟨true,6566⟩⟩,
        ⟨⟨false,585⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6158271390934⟩,⟨false,6159825738875⟩⟩, [
        ⟨⟨false,6134483375389⟩,⟨false,6136054421380⟩⟩,
        ⟨⟨true,505546130927⟩,⟨true,505072849741⟩⟩,
        ⟨⟨false,47405004576⟩,⟨false,47474375813⟩⟩, ⟨⟨true,4689250631⟩,⟨true,4679961445⟩⟩,
        ⟨⟨false,477119188⟩,⟨false,478315056⟩⟩, ⟨⟨true,49877257⟩,⟨true,49726231⟩⟩,
        ⟨⟨false,5267527⟩,⟨false,5286648⟩⟩, ⟨⟨true,567600⟩,⟨true,564909⟩⟩,
        ⟨⟨false,61060⟩,⟨false,61749⟩⟩, ⟨⟨true,6963⟩,⟨true,6497⟩⟩,
        ⟨⟨false,564⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6158271390934⟩,⟨false,6159825738875⟩⟩,
        ⟨⟨true,507894584381⟩,⟨true,507421474432⟩⟩,
        ⟨⟨false,47644462933⟩,⟨false,47713956103⟩⟩, ⟨⟨true,4714235798⟩,⟨true,4704919817⟩⟩,
        ⟨⟨false,479763258⟩,⟨false,480963434⟩⟩, ⟨⟨true,50161534⟩,⟨true,50009880⟩⟩,
        ⟨⟨false,5298265⟩,⟨false,5317483⟩⟩, ⟨⟨true,570972⟩,⟨true,568263⟩⟩,
        ⟨⟨false,61424⟩,⟨false,62116⟩⟩, ⟨⟨true,7007⟩,⟨true,6535⟩⟩,
        ⟨⟨false,569⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6236230014983⟩,⟨false,6237792590680⟩⟩, [
        ⟨⟨false,6212424008291⟩,⟨false,6214003362928⟩⟩,
        ⟨⟨true,503910057886⟩,⟨true,503432546339⟩⟩,
        ⟨⟨false,47440816739⟩,⟨false,47510356851⟩⟩, ⟨⟨true,4688436619⟩,⟨true,4679141547⟩⟩,
        ⟨⟨false,477138298⟩,⟨false,478334380⟩⟩, ⟨⟨true,49876817⟩,⟨true,49725739⟩⟩,
        ⟨⟨false,5267517⟩,⟨false,5286686⟩⟩, ⟨⟨true,567616⟩,⟨true,564877⟩⟩,
        ⟨⟨false,61044⟩,⟨false,61781⟩⟩, ⟨⟨true,6979⟩,⟨true,6465⟩⟩,
        ⟨⟨false,548⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6236230014983⟩,⟨false,6237792590680⟩⟩,
        ⟨⟨true,506258102270⟩,⟨true,505780763033⟩⟩,
        ⟨⟨false,47680284708⟩,⟨false,47749946751⟩⟩, ⟨⟨true,4713421555⟩,⟨true,4704099686⟩⟩,
        ⟨⟨false,479782376⟩,⟨false,480982767⟩⟩, ⟨⟨true,50161094⟩,⟨true,50009388⟩⟩,
        ⟨⟨false,5298255⟩,⟨false,5317521⟩⟩, ⟨⟨true,570988⟩,⟨true,568231⟩⟩,
        ⟨⟨false,61408⟩,⟨false,62148⟩⟩, ⟨⟨true,7023⟩,⟨true,6503⟩⟩,
        ⟨⟨false,553⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6288903939018⟩,⟨false,6290474307421⟩⟩, [
        ⟨⟨false,6265062973435⟩,⟨false,6266650214797⟩⟩,
        ⟨⟨true,502008414286⟩,⟨true,501527949938⟩⟩,
        ⟨⟨false,47510514841⟩,⟨false,47580257337⟩⟩, ⟨⟨true,4685845975⟩,⟨true,4676539867⟩⟩,
        ⟨⟨false,477235870⟩,⟨false,478432551⟩⟩, ⟨⟨true,49873116⟩,⟨true,49721967⟩⟩,
        ⟨⟨false,5267638⟩,⟨false,5286855⟩⟩, ⟨⟨true,567632⟩,⟨true,564845⟩⟩,
        ⟨⟨false,61028⟩,⟨false,61813⟩⟩, ⟨⟨true,6995⟩,⟨true,6433⟩⟩,
        ⟨⟨false,532⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6288903939018⟩,⟨false,6290474307421⟩⟩,
        ⟨⟨true,504355159266⟩,⟨true,503874868948⟩⟩,
        ⟨⟨false,47750031768⟩,⟨false,47819896185⟩⟩, ⟨⟨true,4710829044⟩,⟨true,4701496136⟩⟩,
        ⟨⟨false,479880021⟩,⟨false,481081009⟩⟩, ⟨⟨true,50157389⟩,⟨true,50005614⟩⟩,
        ⟨⟨false,5298376⟩,⟨false,5317690⟩⟩, ⟨⟨true,571004⟩,⟨true,568199⟩⟩,
        ⟨⟨false,61392⟩,⟨false,62180⟩⟩, ⟨⟨true,7039⟩,⟨true,6471⟩⟩,
        ⟨⟨false,537⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6324198928181⟩,⟨false,6325776025759⟩⟩, [
        ⟨⟨false,6300311071930⟩,⟨false,6301905129255⟩⟩,
        ⟨⟨true,500199248863⟩,⟨true,499716701242⟩⟩,
        ⟨⟨false,47604045199⟩,⟨false,47673988098⟩⟩, ⟨⟨true,4680975759⟩,⟨true,4671654661⟩⟩,
        ⟨⟨false,477491234⟩,⟨false,478688984⟩⟩, ⟨⟨true,49859655⟩,⟨true,49708391⟩⟩,
        ⟨⟨false,5268333⟩,⟨false,5287600⟩⟩, ⟨⟨true,567617⟩,⟨true,564782⟩⟩,
        ⟨⟨false,61012⟩,⟨false,61845⟩⟩, ⟨⟨true,7011⟩,⟨true,6401⟩⟩,
        ⟨⟨false,516⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6324198928181⟩,⟨false,6325776025759⟩⟩,
        ⟨⟨true,502543552304⟩,⟨true,502061180706⟩⟩,
        ⟨⟨false,47843690164⟩,⟨false,47913754985⟩⟩, ⟨⟨true,4705952067⟩,⟨true,4696604165⟩⟩,
        ⟨⟨false,480135745⟩,⟨false,481337800⟩⟩, ⟨⟨true,50143911⟩,⟨true,49992017⟩⟩,
        ⟨⟨false,5299071⟩,⟨false,5318435⟩⟩, ⟨⟨true,570989⟩,⟨true,568136⟩⟩,
        ⟨⟨false,61376⟩,⟨false,62212⟩⟩, ⟨⟨true,7055⟩,⟨true,6439⟩⟩,
        ⟨⟨false,521⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6347652894858⟩,⟨false,6349235473141⟩⟩, [
        ⟨⟨false,6323712787833⟩,⟨false,6325312396883⟩⟩,
        ⟨⟨true,498640883682⟩,⟨true,498156854310⟩⟩,
        ⟨⟨false,47708267174⟩,⟨false,47778390530⟩⟩, ⟨⟨true,4673975189⟩,⟨true,4664636743⟩⟩,
        ⟨⟨false,477963468⟩,⟨false,479162767⟩⟩, ⟨⟨true,49827688⟩,⟨true,49676247⟩⟩,
        ⟨⟨false,5270484⟩,⟨false,5289811⟩⟩, ⟨⟨true,567494⟩,⟨true,564608⟩⟩,
        ⟨⟨false,60998⟩,⟨false,61879⟩⟩, ⟨⟨true,7027⟩,⟨true,6369⟩⟩,
        ⟨⟨false,500⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6347652894858⟩,⟨false,6349235473141⟩⟩,
        ⟨⟨true,500981677542⟩,⟨true,500497826096⟩⟩,
        ⟨⟨false,47948148896⟩,⟨false,48018394208⟩⟩, ⟨⟨true,4698935460⟩,⟨true,4689570193⟩⟩,
        ⟨⟨false,480609068⟩,⟨false,481812675⟩⟩, ⟨⟨true,50111868⟩,⟨true,49959800⟩⟩,
        ⟨⟨false,5301228⟩,⟨false,5320650⟩⟩, ⟨⟨true,570865⟩,⟨true,567961⟩⟩,
        ⟨⟨false,61362⟩,⟨false,62246⟩⟩, ⟨⟨true,7071⟩,⟨true,6407⟩⟩,
        ⟨⟨false,505⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6363109190815⟩,⟨false,6364696050707⟩⟩, [
        ⟨⟨false,6339117092814⟩,⟨false,6340721036952⟩⟩,
        ⟨⟨true,497378947643⟩,⟨true,496893848737⟩⟩,
        ⟨⟨false,47811941889⟩,⟨false,47882218984⟩⟩, ⟨⟨true,4665433064⟩,⟨true,4656076648⟩⟩,
        ⟨⟨false,478669304⟩,⟨false,479870539⟩⟩, ⟨⟨true,49769219⟩,⟨true,49617537⟩⟩,
        ⟨⟨false,5275322⟩,⟨false,5294715⟩⟩, ⟨⟨true,567113⟩,⟨true,564177⟩⟩,
        ⟨⟨false,61008⟩,⟨false,61937⟩⟩, ⟨⟨true,7043⟩,⟨true,6337⟩⟩,
        ⟨⟨false,484⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6363109190815⟩,⟨false,6364696050707⟩⟩,
        ⟨⟨true,499715457736⟩,⟨true,499230538517⟩⟩,
        ⟨⟨false,48052177580⟩,⟨false,48122576714⟩⟩, ⟨⟨true,4690364000⟩,⟨true,4680980740⟩⟩,
        ⟨⟨false,481317343⟩,⟨false,482522886⟩⟩, ⟨⟨true,50053195⟩,⟨true,49900888⟩⟩,
        ⟨⟨false,5306082⟩,⟨false,5325571⟩⟩, ⟨⟨true,570484⟩,⟨true,567527⟩⟩,
        ⟨⟨false,61372⟩,⟨false,62304⟩⟩, ⟨⟨true,7087⟩,⟨true,6375⟩⟩,
        ⟨⟨false,489⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6373210563991⟩,⟨false,6374800662990⟩⟩, [
        ⟨⟨false,6349170601637⟩,⟨false,6350777822513⟩⟩,
        ⟨⟨true,496400613237⟩,⟨true,495914729097⟩⟩,
        ⟨⟨false,47907341015⟩,⟨false,47977744382⟩⟩, ⟨⟨true,4656111335⟩,⟨true,4646737611⟩⟩,
        ⟨⟨false,479582038⟩,⟨false,480785455⟩⟩, ⟨⟨true,49679685⟩,⟨true,49527701⟩⟩,
        ⟨⟨false,5284103⟩,⟨false,5303575⟩⟩, ⟨⟨true,566267⟩,⟨true,563281⟩⟩,
        ⟨⟨false,61069⟩,⟨false,62046⟩⟩, ⟨⟨true,7059⟩,⟨true,6305⟩⟩,
        ⟨⟨false,468⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6373210563991⟩,⟨false,6374800662990⟩⟩,
        ⟨⟨true,498732446265⟩,⟨true,498246743107⟩⟩,
        ⟨⟨false,48148034657⟩,⟨false,48218560196⟩⟩, ⟨⟨true,4680997338⟩,⟨true,4671596733⟩⟩,
        ⟨⟨false,482234496⟩,⟨false,483442225⟩⟩, ⟨⟨true,49963228⟩,⟨true,49810616⟩⟩,
        ⟨⟨false,5314907⟩,⟨false,5334472⟩⟩, ⟨⟨true,569635⟩,⟨true,566629⟩⟩,
        ⟨⟨false,61433⟩,⟨false,62414⟩⟩, ⟨⟨true,7103⟩,⟨true,6343⟩⟩,
        ⟨⟨false,473⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6379757547914⟩,⟨false,6381350034063⟩⟩, [
        ⟨⟨false,6355675988674⟩,⟨false,6357285621507⟩⟩,
        ⟨⟨true,495667021256⟩,⟨true,495180563055⟩⟩,
        ⟨⟨false,47990193256⟩,⟨false,48060697518⟩⟩, ⟨⟨true,4646739571⟩,⟨true,4637350056⟩⟩,
        ⟨⟨false,480643752⟩,⟨false,481849477⟩⟩, ⟨⟨true,49559236⟩,⟨true,49406896⟩⟩,
        ⟨⟨false,5297770⟩,⟨false,5317330⟩⟩, ⟨⟨true,564732⟩,⟨true,561694⟩⟩,
        ⟨⟨false,61223⟩,⟨false,62248⟩⟩, ⟨⟨true,7063⟩,⟨true,6261⟩⟩,
        ⟨⟨false,452⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6379757547914⟩,⟨false,6381350034063⟩⟩,
        ⟨⟨true,497994148962⟩,⟨true,497507872510⟩⟩,
        ⟨⟨false,48231419962⟩,⟨false,48302046575⟩⟩, ⟨⟨true,4671565089⟩,⟨true,4662148645⟩⟩,
        ⟨⟨false,483303084⟩,⟨false,484513128⟩⟩, ⟨⟨true,49841995⟩,⟨true,49689029⟩⟩,
        ⟨⟨false,5328662⟩,⟨false,5348319⟩⟩, ⟨⟨true,568091⟩,⟨true,565029⟩⟩,
        ⟨⟨false,61587⟩,⟨false,62617⟩⟩, ⟨⟨true,7107⟩,⟨true,6299⟩⟩,
        ⟨⟨false,457⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5226983872302⟩,⟨false,5233279092137⟩⟩, [
        ⟨⟨false,5195636539807⟩,⟨false,5201936493041⟩⟩,
        ⟨⟨true,570201604617⟩,⟨true,569076756235⟩⟩,
        ⟨⟨false,62414882016⟩,⟨false,62586604233⟩⟩, ⟨⟨true,6878886243⟩,⟨true,6854643269⟩⟩,
        ⟨⟨false,753796791⟩,⟨false,757063002⟩⟩, ⟨⟨true,83428745⟩,⟨true,83002064⟩⟩,
        ⟨⟨false,9151236⟩,⟨false,9205803⟩⟩, ⟨⟨true,1017108⟩,⟨true,1010211⟩⟩,
        ⟨⟨false,111641⟩,⟨false,112531⟩⟩, ⟨⟨true,12484⟩,⟨true,12333⟩⟩,
        ⟨⟨false,1343⟩,⟨false,1408⟩⟩, ⟨⟨true,181⟩,⟨true,126⟩⟩], [
        ⟨⟨false,5226983872302⟩,⟨false,5233279092137⟩⟩,
        ⟨⟨true,573646494557⟩,⟨true,572519467881⟩⟩,
        ⟨⟨false,62793475779⟩,⟨false,62965738253⟩⟩, ⟨⟨true,6920667331⟩,⟨true,6896331317⟩⟩,
        ⟨⟨false,758393072⟩,⟨false,761673292⟩⟩, ⟨⟨true,83938113⟩,⟨true,83509462⟩⟩,
        ⟨⟨false,9207316⟩,⟨false,9262150⟩⟩, ⟨⟨true,1023346⟩,⟨true,1016420⟩⟩,
        ⟨⟨false,112328⟩,⟨false,113224⟩⟩, ⟨⟨true,12561⟩,⟨true,12411⟩⟩,
        ⟨⟨false,1353⟩,⟨false,1416⟩⟩, ⟨⟨true,183⟩,⟨true,126⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8540002926903⟩,⟨false,8549796009557⟩⟩, [
        ⟨⟨false,8493550844378⟩,⟨false,8503354776962⟩⟩,
        ⟨⟨true,885544584207⟩,⟨true,883823403952⟩⟩,
        ⟨⟨false,92507655928⟩,⟨false,92761849852⟩⟩, ⟨⟨true,9771523357⟩,⟨true,9736902872⟩⟩,
        ⟨⟨false,1030339773⟩,⟨false,1034843395⟩⟩, ⟨⟨true,110150290⟩,⟨true,109581037⟩⟩,
        ⟨⟨false,11710081⟩,⟨false,11780710⟩⟩, ⟨⟨true,1265657⟩,⟨true,1256952⟩⟩,
        ⟨⟨false,135458⟩,⟨false,136578⟩⟩, ⟨⟨true,14835⟩,⟨true,14615⟩⟩,
        ⟨⟨false,1541⟩,⟨false,1660⟩⟩, ⟨⟨true,228⟩,⟨true,121⟩⟩], [
        ⟨⟨false,8540002926903⟩,⟨false,8549796009557⟩⟩,
        ⟨⟨true,890436860750⟩,⟨true,888712846198⟩⟩,
        ⟨⟨false,93025059622⟩,⟨false,93279977791⟩⟩, ⟨⟨true,9826675293⟩,⟨true,9791932270⟩⟩,
        ⟨⟨false,1036220491⟩,⟨false,1040742113⟩⟩, ⟨⟨true,110784018⟩,⟨true,110212299⟩⟩,
        ⟨⟨false,11778125⟩,⟨false,11849084⟩⟩, ⟨⟨true,1273059⟩,⟨true,1264319⟩⟩,
        ⟨⟨false,136256⟩,⟨false,137383⟩⟩, ⟨⟨true,14924⟩,⟨true,14705⟩⟩,
        ⟨⟨false,1552⟩,⟨false,1668⟩⟩, ⟨⟨true,230⟩,⟨true,121⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10622053277547⟩,⟨false,10633735376662⟩⟩, [
        ⟨⟨false,10568708495854⟩,⟨false,10580406259531⟩⟩,
        ⟨⟨true,1054490869314⟩,⟨true,1052459577520⟩⟩,
        ⟨⟨false,106246083764⟩,⟨false,106538522394⟩⟩,
        ⟨⟨true,10897727777⟩,⟨true,10858902730⟩⟩, ⟨⟨false,1122193763⟩,⟨false,1127131876⟩⟩,
        ⟨⟨true,117731065⟩,⟨true,117118573⟩⟩, ⟨⟨false,12330025⟩,⟨false,12404877⟩⟩,
        ⟨⟨true,1317178⟩,⟨true,1308042⟩⟩, ⟨⟨false,139659⟩,⟨false,140860⟩⟩,
        ⟨⟨true,15213⟩,⟨true,14939⟩⟩, ⟨⟨false,1545⟩,⟨false,1713⟩⟩, ⟨⟨true,260⟩,⟨true,105⟩⟩], [
        ⟨⟨false,10622053277547⟩,⟨false,10633735376662⟩⟩,
        ⟨⟨true,1059946216453⟩,⟨true,1057911941549⟩⟩,
        ⟨⟨false,106809572116⟩,⟨false,107102792393⟩⟩,
        ⟨⟨true,10956669944⟩,⟨true,10917713870⟩⟩, ⟨⟨false,1128385535⟩,⟨false,1133342659⟩⟩,
        ⟨⟨true,118390544⟩,⟨true,117775477⟩⟩, ⟨⟨false,12400189⟩,⟨false,12475380⟩⟩,
        ⟨⟨true,1324755⟩,⟨true,1315586⟩⟩, ⟨⟨false,140469⟩,⟨false,141681⟩⟩,
        ⟨⟨true,15304⟩,⟨true,15032⟩⟩, ⟨⟨false,1556⟩,⟨false,1721⟩⟩, ⟨⟨true,262⟩,⟨true,105⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11919390986865⟩,⟨false,11932057570696⟩⟩, [
        ⟨⟨false,11863120186559⟩,⟨false,11875805543027⟩⟩,
        ⟨⟨true,1141385941180⟩,⟨true,1139195992774⟩⟩,
        ⟨⟨false,112079803104⟩,⟨false,112389286019⟩⟩,
        ⟨⟨true,11293113892⟩,⟨true,11252697580⟩⟩, ⟨⟨false,1148870600⟩,⟨false,1153947118⟩⟩,
        ⟨⟨true,119556017⟩,⟨true,118931957⟩⟩, ⟨⟨false,12453687⟩,⟨false,12529508⟩⟩,
        ⟨⟨true,1325734⟩,⟨true,1316482⟩⟩, ⟨⟨false,140216⟩,⟨false,141471⟩⟩,
        ⟨⟨true,15278⟩,⟨true,14953⟩⟩, ⟨⟨false,1529⟩,⟨false,1745⟩⟩, ⟨⟨true,292⟩,⟨true,89⟩⟩], [
        ⟨⟨false,11919390986865⟩,⟨false,11932057570696⟩⟩,
        ⟨⟨true,1147038816540⟩,⟨true,1144845873554⟩⟩,
        ⟨⟨false,112656671917⟩,⟨false,112966952585⟩⟩,
        ⟨⟨true,11352967785⟩,⟨true,11312418285⟩⟩, ⟨⟨false,1155124411⟩,⟨false,1160220160⟩⟩,
        ⟨⟨true,120219761⟩,⟨true,119593106⟩⟩, ⟨⟨false,12524143⟩,⟨false,12600305⟩⟩,
        ⟨⟨true,1333332⟩,⟨true,1324050⟩⟩, ⟨⟨false,141026⟩,⟨false,142295⟩⟩,
        ⟨⟨true,15369⟩,⟨true,15046⟩⟩, ⟨⟨false,1540⟩,⟨false,1753⟩⟩, ⟨⟨true,294⟩,⟨true,89⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12720901778636⟩,⟨false,12734057671230⟩⟩, [
        ⟨⟨false,12663510523235⟩,⟨false,12676686913219⟩⟩,
        ⟨⟨true,1183623091326⟩,⟨true,1181353168699⟩⟩,
        ⟨⟨false,114313790964⟩,⟨false,114630468927⟩⟩,
        ⟨⟨true,11412742087⟩,⟨true,11371779767⟩⟩, ⟨⟨false,1155254290⟩,⟨false,1160369077⟩⟩,
        ⟨⟨true,119902665⟩,⟨true,119276016⟩⟩, ⟨⟨false,12472310⟩,⟨false,12548332⟩⟩,
        ⟨⟨true,1326784⟩,⟨true,1317472⟩⟩, ⟨⟨false,140246⟩,⟨false,141551⟩⟩,
        ⟨⟨true,15310⟩,⟨true,14937⟩⟩, ⟨⟨false,1513⟩,⟨false,1777⟩⟩, ⟨⟨true,324⟩,⟨true,73⟩⟩], [
        ⟨⟨false,12720901778636⟩,⟨false,12734057671230⟩⟩,
        ⟨⟨true,1189335682321⟩,⟨true,1187062775173⟩⟩,
        ⟨⟨false,114893861536⟩,⟨false,115211341218⟩⟩,
        ⟨⟨true,11472769014⟩,⟨true,11431673042⟩⟩, ⟨⟨false,1161517448⟩,⟨false,1166651509⟩⟩,
        ⟨⟨true,120566921⟩,⟨true,119937671⟩⟩, ⟨⟨false,12542794⟩,⟨false,12619158⟩⟩,
        ⟨⟨true,1334382⟩,⟨true,1325042⟩⟩, ⟨⟨false,141056⟩,⟨false,142375⟩⟩,
        ⟨⟨true,15401⟩,⟨true,15030⟩⟩, ⟨⟨false,1524⟩,⟨false,1785⟩⟩, ⟨⟨true,326⟩,⟨true,73⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13211877734238⟩,⟨false,13225260549023⟩⟩, [
        ⟨⟨false,13154122102020⟩,⟨false,13167526233303⟩⟩,
        ⟨⟨true,1202429831248⟩,⟨true,1200119930810⟩⟩,
        ⟨⟨false,115040040979⟩,⟨false,115359524898⟩⟩,
        ⟨⟨true,11441319017⟩,⟨true,11400195698⟩⟩, ⟨⟨false,1156377613⟩,⟨false,1161500897⟩⟩,
        ⟨⟨true,119947940⟩,⟨true,119320834⟩⟩, ⟨⟨false,12474092⟩,⟨false,12550181⟩⟩,
        ⟨⟨true,1326882⟩,⟨true,1317521⟩⟩, ⟨⟨false,140230⟩,⟨false,141583⟩⟩,
        ⟨⟨true,15342⟩,⟨true,14921⟩⟩, ⟨⟨false,1497⟩,⟨false,1809⟩⟩, ⟨⟨true,356⟩,⟨true,57⟩⟩], [
        ⟨⟨false,13211877734238⟩,⟨false,13225260549023⟩⟩,
        ⟨⟨true,1208156673054⟩,⟨true,1205843794085⟩⟩,
        ⟨⟨false,115620675146⟩,⟨false,115940961610⟩⟩,
        ⟨⟨true,11501368514⟩,⟨true,11460111471⟩⟩, ⟨⟨false,1162641678⟩,⟨false,1167784238⟩⟩,
        ⟨⟨true,120612232⟩,⟨true,119982527⟩⟩, ⟨⟨false,12544576⟩,⟨false,12621009⟩⟩,
        ⟨⟨true,1334480⟩,⟨true,1325092⟩⟩, ⟨⟨false,141040⟩,⟨false,142407⟩⟩,
        ⟨⟨true,15433⟩,⟨true,15014⟩⟩, ⟨⟨false,1508⟩,⟨false,1817⟩⟩, ⟨⟨true,358⟩,⟨true,57⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13510076327572⟩,⟨false,13523552764336⟩⟩, [
        ⟨⟨false,13452233624747⟩,⟨false,13465731687292⟩⟩,
        ⟨⟨true,1209530549999⟩,⟨true,1207200586765⟩⟩,
        ⟨⟨false,115213370436⟩,⟨false,115533803125⟩⟩,
        ⟨⟨true,11445712683⟩,⟨true,11404553439⟩⟩, ⟨⟨false,1156489709⟩,⟨false,1161614273⟩⟩,
        ⟨⟨true,119950944⟩,⟨true,119323755⟩⟩, ⟨⟨false,12474146⟩,⟨false,12550285⟩⟩,
        ⟨⟨true,1326914⟩,⟨true,1317505⟩⟩, ⟨⟨false,140214⟩,⟨false,141615⟩⟩,
        ⟨⟨true,15374⟩,⟨true,14905⟩⟩, ⟨⟨false,1481⟩,⟨false,1841⟩⟩, ⟨⟨true,388⟩,⟨true,41⟩⟩], [
        ⟨⟨false,13510076327572⟩,⟨false,13523552764336⟩⟩,
        ⟨⟨true,1215259579297⟩,⟨true,1212926638967⟩⟩,
        ⟨⟨false,115794060914⟩,⟨false,116115296282⟩⟩,
        ⟨⟨true,11505763665⟩,⟨true,11464470691⟩⟩, ⟨⟨false,1162753813⟩,⟨false,1167897656⟩⟩,
        ⟨⟨true,120615236⟩,⟨true,119985449⟩⟩, ⟨⟨false,12544630⟩,⟨false,12621113⟩⟩,
        ⟨⟨true,1334512⟩,⟨true,1325076⟩⟩, ⟨⟨false,141024⟩,⟨false,142439⟩⟩,
        ⟨⟨true,15465⟩,⟨true,14998⟩⟩, ⟨⟨false,1492⟩,⟨false,1849⟩⟩, ⟨⟨true,390⟩,⟨true,41⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13689651160942⟩,⟨false,13703157371348⟩⟩, [
        ⟨⟨false,13631799252776⟩,⟨false,13645327152322⟩⟩,
        ⟨⟨true,1211187641353⟩,⟨true,1208847372999⟩⟩,
        ⟨⟨false,115231609244⟩,⟨false,115552257571⟩⟩,
        ⟨⟨true,11445939018⟩,⟨true,11404775820⟩⟩, ⟨⟨false,1156492557⟩,⟨false,1161617227⟩⟩,
        ⟨⟨true,119951010⟩,⟨true,119323773⟩⟩, ⟨⟨false,12474130⟩,⟨false,12550317⟩⟩,
        ⟨⟨true,1326946⟩,⟨true,1317489⟩⟩, ⟨⟨false,140198⟩,⟨false,141647⟩⟩,
        ⟨⟨true,15406⟩,⟨true,14889⟩⟩, ⟨⟨false,1465⟩,⟨false,1873⟩⟩, ⟨⟨true,420⟩,⟨true,25⟩⟩], [
        ⟨⟨false,13689651160942⟩,⟨false,13703157371348⟩⟩,
        ⟨⟨true,1216916782838⟩,⟨true,1214573537379⟩⟩,
        ⟨⟨false,115812301170⟩,⟨false,116133752178⟩⟩,
        ⟨⟨true,11505990020⟩,⟨true,11464693091⟩⟩, ⟨⟨false,1162756661⟩,⟨false,1167900610⟩⟩,
        ⟨⟨true,120615302⟩,⟨true,119985467⟩⟩, ⟨⟨false,12544614⟩,⟨false,12621145⟩⟩,
        ⟨⟨true,1334544⟩,⟨true,1325060⟩⟩, ⟨⟨false,141008⟩,⟨false,142471⟩⟩,
        ⟨⟨true,15497⟩,⟨true,14982⟩⟩, ⟨⟨false,1476⟩,⟨false,1881⟩⟩, ⟨⟨true,422⟩,⟨true,25⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13796864725819⟩,⟨false,13810387712865⟩⟩, [
        ⟨⟨false,13739010253487⟩,⟨false,13752554955774⟩⟩,
        ⟨⟨true,1210604758741⟩,⟨true,1208258534273⟩⟩,
        ⟨⟨false,115236675044⟩,⟨false,115557396013⟩⟩,
        ⟨⟨true,11445889423⟩,⟨true,11404725180⟩⟩, ⟨⟨false,1156493061⟩,⟨false,1161617788⟩⟩,
        ⟨⟨true,119951025⟩,⟨true,119323740⟩⟩, ⟨⟨false,12474114⟩,⟨false,12550349⟩⟩,
        ⟨⟨true,1326963⟩,⟨true,1317458⟩⟩, ⟨⟨false,140182⟩,⟨false,141679⟩⟩,
        ⟨⟨true,15423⟩,⟨true,14858⟩⟩, ⟨⟨false,1449⟩,⟨false,1905⟩⟩, ⟨⟨true,437⟩,⟨false,6⟩⟩], [
        ⟨⟨false,13796864725819⟩,⟨false,13810387712865⟩⟩,
        ⟨⟨true,1216333875053⟩,⟨true,1213984673711⟩⟩,
        ⟨⟨false,115817367235⟩,⟨false,116138890888⟩⟩,
        ⟨⟨true,11505940423⟩,⟨true,11464642446⟩⟩, ⟨⟨false,1162757165⟩,⟨false,1167901171⟩⟩,
        ⟨⟨true,120615317⟩,⟨true,119985434⟩⟩, ⟨⟨false,12544598⟩,⟨false,12621177⟩⟩,
        ⟨⟨true,1334561⟩,⟨true,1325029⟩⟩, ⟨⟨false,140992⟩,⟨false,142503⟩⟩,
        ⟨⟨true,15514⟩,⟨true,14951⟩⟩, ⟨⟨false,1460⟩,⟨false,1913⟩⟩, ⟨⟨true,439⟩,⟨false,6⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13860326490902⟩,⟨false,13873869450096⟩⟩, [
        ⟨⟨false,13802458458885⟩,⟨false,13816023201359⟩⟩,
        ⟨⟨true,1209324450521⟩,⟨true,1206974252188⟩⟩,
        ⟨⟨false,115263648220⟩,⟨false,115584518800⟩⟩,
        ⟨⟨true,11445298470⟩,⟨true,11404129350⟩⟩, ⟨⟨false,1156506447⟩,⟨false,1161631354⟩⟩,
        ⟨⟨true,119950736⟩,⟨true,119323399⟩⟩, ⟨⟨false,12474100⟩,⟨false,12550384⟩⟩,
        ⟨⟨true,1326979⟩,⟨true,1317426⟩⟩, ⟨⟨false,140166⟩,⟨false,141711⟩⟩,
        ⟨⟨true,15439⟩,⟨true,14826⟩⟩, ⟨⟨false,1433⟩,⟨false,1937⟩⟩, ⟨⟨true,453⟩,⟨false,38⟩⟩], [
        ⟨⟨false,13860326490902⟩,⟨false,13873869450096⟩⟩,
        ⟨⟨true,1215053269711⟩,⟨true,1212700095285⟩⟩,
        ⟨⟨false,115844347150⟩,⟨false,116166020414⟩⟩,
        ⟨⟨true,11505349315⟩,⟨true,11464046459⟩⟩, ⟨⟨false,1162770552⟩,⟨false,1167914740⟩⟩,
        ⟨⟨true,120615028⟩,⟨true,119985092⟩⟩, ⟨⟨false,12544584⟩,⟨false,12621212⟩⟩,
        ⟨⟨true,1334577⟩,⟨true,1324997⟩⟩, ⟨⟨false,140976⟩,⟨false,142535⟩⟩,
        ⟨⟨true,15530⟩,⟨true,14919⟩⟩, ⟨⟨false,1444⟩,⟨false,1945⟩⟩, ⟨⟨true,455⟩,⟨false,38⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13897571502280⟩,⟨false,13911132243373⟩⟩, [
        ⟨⟨false,13839680249449⟩,⟨false,13853262843325⟩⟩,
        ⟨⟨true,1208021681562⟩,⟨true,1205668715094⟩⟩,
        ⟨⟨false,115309917145⟩,⟨false,115630963626⟩⟩,
        ⟨⟨true,11443631383⟩,⟨true,11402453282⟩⟩, ⟨⟨false,1156567329⟩,⟨false,1161692699⟩⟩,
        ⟨⟨true,119948504⟩,⟨true,119321103⟩⟩, ⟨⟨false,12474159⟩,⟨false,12550492⟩⟩,
        ⟨⟨true,1326995⟩,⟨true,1317394⟩⟩, ⟨⟨false,140150⟩,⟨false,141743⟩⟩,
        ⟨⟨true,15455⟩,⟨true,14794⟩⟩, ⟨⟨false,1417⟩,⟨false,1969⟩⟩, ⟨⟨true,469⟩,⟨false,70⟩⟩], [
        ⟨⟨false,13897571502280⟩,⟨false,13911132243373⟩⟩,
        ⟨⟨true,1213749664164⟩,⟨true,1211393722642⟩⟩,
        ⟨⟨false,115890646641⟩,⟨false,116212495811⟩⟩,
        ⟨⟨true,11503681096⟩,⟨true,11462369260⟩⟩, ⟨⟨false,1162831474⟩,⟨false,1167976129⟩⟩,
        ⟨⟨true,120612796⟩,⟨true,119982792⟩⟩, ⟨⟨false,12544643⟩,⟨false,12621320⟩⟩,
        ⟨⟨true,1334593⟩,⟨true,1324965⟩⟩, ⟨⟨false,140960⟩,⟨false,142567⟩⟩,
        ⟨⟨true,15546⟩,⟨true,14887⟩⟩, ⟨⟨false,1428⟩,⟨false,1977⟩⟩, ⟨⟨true,471⟩,⟨false,70⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13919244432254⟩,⟨false,13932819144544⟩⟩, [
        ⟨⟨false,13861325947073⟩,⟨false,13874922566375⟩⟩,
        ⟨⟨true,1206941554598⟩,⟨true,1204586617751⟩⟩,
        ⟨⟨false,115364207806⟩,⟨false,115685423667⟩⟩,
        ⟨⟨true,11440882586⟩,⟨true,11399692494⟩⟩, ⟨⟨false,1156707487⟩,⟨false,1161833677⟩⟩,
        ⟨⟨true,119941327⟩,⟨true,119313830⟩⟩, ⟨⟨false,12474506⟩,⟨false,12550893⟩⟩,
        ⟨⟨true,1327000⟩,⟨true,1317351⟩⟩, ⟨⟨false,140134⟩,⟨false,141775⟩⟩,
        ⟨⟨true,15471⟩,⟨true,14762⟩⟩, ⟨⟨false,1401⟩,⟨false,2001⟩⟩, ⟨⟨true,485⟩,⟨false,102⟩⟩], [
        ⟨⟨false,13919244432254⟩,⟨false,13932819144544⟩⟩,
        ⟨⟨true,1212668158453⟩,⟨true,1210310247453⟩⟩,
        ⟨⟨false,115945007614⟩,⟨false,116267026201⟩⟩,
        ⟨⟨true,11500928689⟩,⟨true,11459604858⟩⟩, ⟨⟨false,1162971819⟩,⟨false,1168117292⟩⟩,
        ⟨⟨true,120605611⟩,⟨true,119975512⟩⟩, ⟨⟨false,12544991⟩,⟨false,12621722⟩⟩,
        ⟨⟨true,1334598⟩,⟨true,1324922⟩⟩, ⟨⟨false,140944⟩,⟨false,142599⟩⟩,
        ⟨⟨true,15562⟩,⟨true,14855⟩⟩, ⟨⟨false,1412⟩,⟨false,2009⟩⟩, ⟨⟨true,487⟩,⟨false,102⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13931748769997⟩,⟨false,13945333690037⟩⟩, [
        ⟨⟨false,13873803827265⟩,⟨false,13887410690033⟩⟩,
        ⟨⟨true,1206132018648⟩,⟨true,1203775651508⟩⟩,
        ⟨⟨false,115416956154⟩,⟨false,115738320358⟩⟩,
        ⟨⟨true,11437430508⟩,⟨true,11396227106⟩⟩, ⟨⟨false,1156934378⟩,⟨false,1162061705⟩⟩,
        ⟨⟨true,119926372⟩,⟨true,119298740⟩⟩, ⟨⟨false,12475474⟩,⟨false,12551917⟩⟩,
        ⟨⟨true,1326958⟩,⟨true,1317260⟩⟩, ⟨⟨false,140118⟩,⟨false,141807⟩⟩,
        ⟨⟨true,15487⟩,⟨true,14730⟩⟩, ⟨⟨false,1385⟩,⟨false,2033⟩⟩, ⟨⟨true,501⟩,⟨false,134⟩⟩], [
        ⟨⟨false,13931748769997⟩,⟨false,13945333690037⟩⟩,
        ⟨⟨true,1211856890967⟩,⟨true,1209497550257⟩⟩,
        ⟨⟨false,115997869775⟩,⟨false,116320036787⟩⟩,
        ⟨⟨true,11497469095⟩,⟨true,11456131946⟩⟩, ⟨⟨false,1163199206⟩,⟨false,1168345819⟩⟩,
        ⟨⟨true,120590622⟩,⟨true,119960388⟩⟩, ⟨⟨false,12545962⟩,⟨false,12622750⟩⟩,
        ⟨⟨true,1334556⟩,⟨true,1324831⟩⟩, ⟨⟨false,140928⟩,⟨false,142631⟩⟩,
        ⟨⟨true,15578⟩,⟨true,14823⟩⟩, ⟨⟨false,1396⟩,⟨false,2041⟩⟩, ⟨⟨true,503⟩,⟨false,134⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13938901919683⟩,⟨false,13952493939428⟩⟩, [
        ⟨⟨false,13880934055523⟩,⟨false,13894548038012⟩⟩,
        ⟨⟨true,1205562086663⟩,⟨true,1203204685534⟩⟩,
        ⟨⟨false,115462643522⟩,⟨false,115784130174⟩⟩,
        ⟨⟨true,11433757467⟩,⟨true,11392540866⟩⟩, ⟨⟨false,1157230525⟩,⟨false,1162359206⟩⟩,
        ⟨⟨true,119902448⟩,⟨true,119274640⟩⟩, ⟨⟨false,12477392⟩,⟨false,12553898⟩⟩,
        ⟨⟨true,1326825⟩,⟨true,1317077⟩⟩, ⟨⟨false,140106⟩,⟨false,141843⟩⟩,
        ⟨⟨true,15503⟩,⟨true,14698⟩⟩, ⟨⟨false,1369⟩,⟨false,2065⟩⟩, ⟨⟨true,517⟩,⟨false,166⟩⟩], [
        ⟨⟨false,13938901919683⟩,⟨false,13952493939428⟩⟩,
        ⟨⟨true,1211285116148⟩,⟨true,1208924741476⟩⟩,
        ⟨⟨false,116043705727⟩,⟨false,116365995328⟩⟩,
        ⟨⟨true,11493784038⟩,⟨true,11452433671⟩⟩, ⟨⟨false,1163496326⟩,⟨false,1168644295⟩⟩,
        ⟨⟨true,120566616⟩,⟨true,119936207⟩⟩, ⟨⟨false,12547885⟩,⟨false,12624735⟩⟩,
        ⟨⟨true,1334422⟩,⟨true,1324646⟩⟩, ⟨⟨false,140916⟩,⟨false,142667⟩⟩,
        ⟨⟨true,15594⟩,⟨true,14791⟩⟩, ⟨⟨false,1380⟩,⟨false,2073⟩⟩, ⟨⟨true,519⟩,⟨false,166⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13942959129610⟩,⟨false,13956555909343⟩⟩, [
        ⟨⟨false,13884972907702⟩,⟨false,13898591659166⟩⟩,
        ⟨⟨true,1205178143857⟩,⟨true,1202820009377⟩⟩,
        ⟨⟨false,115499217656⟩,⟨false,115820801524⟩⟩,
        ⟨⟨true,11430266284⟩,⟨true,11389037557⟩⟩, ⟨⟨false,1157564462⟩,⟨false,1162694598⟩⟩,
        ⟨⟨true,119870461⟩,⟨true,119242444⟩⟩, ⟨⟨false,12480444⟩,⟨false,12557015⟩⟩,
        ⟨⟨true,1326553⟩,⟨true,1316754⟩⟩, ⟨⟨false,140111⟩,⟨false,141896⟩⟩,
        ⟨⟨true,15519⟩,⟨true,14666⟩⟩, ⟨⟨false,1353⟩,⟨false,2097⟩⟩, ⟨⟨true,533⟩,⟨false,198⟩⟩], [
        ⟨⟨false,13942959129610⟩,⟨false,13956555909343⟩⟩,
        ⟨⟨true,1210899420939⟩,⟨true,1208538312445⟩⟩,
        ⟨⟨false,116080447491⟩,⟨false,116402834484⟩⟩,
        ⟨⟨true,11490276790⟩,⟨true,11448914264⟩⟩, ⟨⟨false,1163831806⟩,⟨false,1168981235⟩⟩,
        ⟨⟨true,120534479⟩,⟨true,119903863⟩⟩, ⟨⟨false,12550951⟩,⟨false,12627865⟩⟩,
        ⟨⟨true,1334148⟩,⟨true,1324323⟩⟩, ⟨⟨false,140921⟩,⟨false,142720⟩⟩,
        ⟨⟨true,15610⟩,⟨true,14759⟩⟩, ⟨⟨false,1364⟩,⟨false,2105⟩⟩, ⟨⟨true,535⟩,⟨false,198⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13945240790995⟩,⟨false,13958840670153⟩⟩, [
        ⟨⟨false,13887240698114⟩,⟨false,13900862551186⟩⟩,
        ⟨⟨true,1204928077714⟩,⟨true,1202569434304⟩⟩,
        ⟨⟨false,115526834985⟩,⟨false,115848493866⟩⟩,
        ⟨⟨true,11427211511⟩,⟨true,11385972275⟩⟩, ⟨⟨false,1157902864⟩,⟨false,1163034443⟩⟩,
        ⟨⟨true,119832934⟩,⟨true,119204687⟩⟩, ⟨⟨false,12484594⟩,⟨false,12561233⟩⟩,
        ⟨⟨true,1326113⟩,⟨true,1316262⟩⟩, ⟨⟨false,140138⟩,⟨false,141971⟩⟩,
        ⟨⟨true,15535⟩,⟨true,14634⟩⟩, ⟨⟨false,1337⟩,⟨false,2129⟩⟩, ⟨⟨true,549⟩,⟨false,230⟩⟩], [
        ⟨⟨false,13945240790995⟩,⟨false,13958840670153⟩⟩,
        ⟨⟨true,1210647820475⟩,⟨true,1208286202241⟩⟩,
        ⟨⟨false,116108234803⟩,⟨false,116430697014⟩⟩,
        ⟨⟨true,11487203158⟩,⟨true,11445830081⟩⟩, ⟨⟨false,1164172305⟩,⟨false,1169323186⟩⟩,
        ⟨⟨true,120496717⟩,⟨true,119865874⟩⟩, ⟨⟨false,12555126⟩,⟨false,12632112⟩⟩,
        ⟨⟨true,1333704⟩,⟨true,1323829⟩⟩, ⟨⟨false,140948⟩,⟨false,142796⟩⟩,
        ⟨⟨true,15626⟩,⟨true,14727⟩⟩, ⟨⟨false,1348⟩,⟨false,2137⟩⟩, ⟨⟨true,551⟩,⟨false,230⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,323963247470⟩,⟨false,333780315575⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,323963247470⟩,⟨false,333780315575⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z72B1
