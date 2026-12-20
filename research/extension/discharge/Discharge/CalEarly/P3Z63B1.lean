import Discharge.CalEarly.P3Z63D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z63B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z63D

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

private def midA : Iv := ⟨⟨false,22593168539678⟩,⟨false,22595205920947⟩⟩
private def halfA : Iv := ⟨⟨false,4012249047222⟩,⟨false,4012312165945⟩⟩
private def midB : Iv := ⟨⟨false,30688736407659⟩,⟨false,30689786657654⟩⟩
private def halfB : Iv := ⟨⟨false,4082268570762⟩,⟨false,4083318820757⟩⟩
private def midDiff : Iv := ⟨⟨true,8095567867983⟩,⟨true,8094580736705⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138333971848⟩,⟨true,4138280414691⟩⟩,
    ⟨⟨false,132006414830⟩,⟨false,132007335340⟩⟩, ⟨⟨false,1175659773⟩,⟨false,1175750563⟩⟩,
    ⟨⟨true,13618223⟩,⟨true,13618102⟩⟩, ⟨⟨true,1043911⟩,⟨true,1043820⟩⟩,
    ⟨⟨false,10927⟩,⟨false,10931⟩⟩, ⟨⟨false,1353⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138280919220⟩,⟨false,4138333503201⟩⟩,
    ⟨⟨false,129694946448⟩,⟨false,129730935049⟩⟩, ⟨⟨false,1416485325⟩,⟨false,1417152065⟩⟩,
    ⟨⟨true,11702054⟩,⟨true,11689731⟩⟩, ⟨⟨true,1234404⟩,⟨true,1233163⟩⟩,
    ⟨⟨false,4688⟩,⟨false,4709⟩⟩, ⟨⟨false,1835⟩,⟨false,1843⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1816509707433⟩,⟨false,1817106130737⟩⟩, [
        ⟨⟨false,1805104580657⟩,⟨false,1805706588571⟩⟩,
        ⟨⟨true,202528598173⟩,⟨true,202366181627⟩⟩,
        ⟨⟨false,22718007482⟩,⟨false,22747128560⟩⟩, ⟨⟨true,2558367732⟩,⟨true,2553843856⟩⟩,
        ⟨⟨false,287477848⟩,⟨false,288130826⟩⟩, ⟨⟨true,32493788⟩,⟨true,32403616⟩⟩,
        ⟨⟨false,3657236⟩,⟨false,3669346⟩⟩, ⟨⟨true,414912⟩,⟨true,413297⟩⟩,
        ⟨⟨false,46755⟩,⟨false,46990⟩⟩, ⟨⟨true,5348⟩,⟨true,5276⟩⟩,
        ⟨⟨false,577⟩,⟨false,629⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1816509707433⟩,⟨false,1817106130737⟩⟩,
        ⟨⟨true,203810715520⟩,⟨true,203648298684⟩⟩,
        ⟨⟨false,22862332362⟩,⟨false,22891525642⟩⟩, ⟨⟨true,2574652167⟩,⟨true,2570111848⟩⟩,
        ⟨⟨false,289313956⟩,⟨false,289969746⟩⟩, ⟨⟨true,32701718⟩,⟨true,32611122⟩⟩,
        ⟨⟨false,3680716⟩,⟨false,3692888⟩⟩, ⟨⟨true,417584⟩,⟨true,415958⟩⟩,
        ⟨⟨false,47055⟩,⟨false,47293⟩⟩, ⟨⟨true,5383⟩,⟨true,5309⟩⟩,
        ⟨⟨false,580⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3140269354133⟩,⟨false,3141250167817⟩⟩, [
        ⟨⟨false,3122557770941⟩,⟨false,3123548223269⟩⟩,
        ⟨⟨true,331204532633⟩,⟨true,330934986380⟩⟩,
        ⟨⟨false,35287876317⟩,⟨false,35334406116⟩⟩, ⟨⟨true,3791922569⟩,⟨true,3784997796⟩⟩,
        ⟨⟨false,408278857⟩,⟨false,409237350⟩⟩, ⟨⟨true,44404785⟩,⟨true,44277523⟩⟩,
        ⟨⟨false,4826367⟩,⟨false,4842873⟩⟩, ⟨⟨true,530747⟩,⟨true,528592⟩⟩,
        ⟨⟨false,58127⟩,⟨false,58461⟩⟩, ⟨⟨true,6505⟩,⟨true,6379⟩⟩,
        ⟨⟨false,666⟩,⟨false,766⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3140269354133⟩,⟨false,3141250167817⟩⟩,
        ⟨⟨true,333104292173⟩,⟨true,332834793089⟩⟩,
        ⟨⟨false,35492809472⟩,⟨false,35539441917⟩⟩, ⟨⟨true,3814170954⟩,⟨true,3807223217⟩⟩,
        ⟨⟨false,410701561⟩,⟨false,411663861⟩⟩, ⟨⟨true,44670705⟩,⟨true,44542883⟩⟩,
        ⟨⟨false,4855565⟩,⟨false,4872144⟩⟩, ⟨⟨true,533986⟩,⟨true,531820⟩⟩,
        ⟨⟨false,58482⟩,⟨false,58819⟩⟩, ⟨⟨true,6547⟩,⟨true,6418⟩⟩,
        ⟨⟨false,669⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4096953406685⟩,⟨false,4098175752252⟩⟩, [
        ⟨⟨false,4075939813670⟩,⟨false,4077174559319⟩⟩,
        ⟨⟨true,410405831872⟩,⟨true,410065943917⟩⟩,
        ⟨⟨false,41872551579⟩,⟨false,41929219691⟩⟩, ⟨⟨true,4342443619⟩,⟨true,4334305580⟩⟩,
        ⟨⟨false,454216894⟩,⟨false,455308460⟩⟩, ⟨⟨true,48269766⟩,⟨true,48128601⟩⟩,
        ⟨⟨false,5149963⟩,⟨false,5167904⟩⟩, ⟨⟨true,558158⟩,⟨true,555834⟩⟩,
        ⟨⟨false,60405⟩,⟨false,60800⟩⟩, ⟨⟨true,6725⟩,⟨true,6549⟩⟩,
        ⟨⟨false,658⟩,⟨false,807⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4096953406685⟩,⟨false,4098175752252⟩⟩,
        ⟨⟨true,412581008543⟩,⟨true,412241213292⟩⟩,
        ⟨⟨false,42100521562⟩,⟨false,42157304377⟩⟩, ⟨⟨true,4366625625⟩,⟨true,4358462245⟩⟩,
        ⟨⟨false,456801888⟩,⟨false,457897574⟩⟩, ⟨⟨true,48549394⟩,⟨true,48407626⟩⟩,
        ⟨⟨false,5180314⟩,⟨false,5198333⟩⟩, ⟨⟨true,561494⟩,⟨true,559158⟩⟩,
        ⟨⟨false,60769⟩,⟨false,61165⟩⟩, ⟨⟨true,6768⟩,⟨true,6590⟩⟩,
        ⟨⟨false,661⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4782624612545⟩,⟨false,4783994106347⟩⟩, [
        ⟨⟨false,4760003212540⟩,⟨false,4761386868741⟩⟩,
        ⟨⟨true,457202278127⟩,⟨true,456816281269⟩⟩,
        ⟨⟨false,45079722966⟩,⟨false,45142102135⟩⟩, ⟨⟨true,4563858093⟩,⟨true,4555145575⟩⟩,
        ⟨⟨false,469478977⟩,⟨false,470623200⟩⟩, ⟨⟨true,49332851⟩,⟨true,49187081⟩⟩,
        ⟨⟨false,5223611⟩,⟨false,5241969⟩⟩, ⟨⟨true,563355⟩,⟨true,560957⟩⟩,
        ⟨⟨false,60742⟩,⟨false,61189⟩⟩, ⟨⟨true,6774⟩,⟨true,6550⟩⟩,
        ⟨⟨false,642⟩,⟨false,839⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4782624612545⟩,⟨false,4783994106347⟩⟩,
        ⟨⟨true,459488136049⟩,⟨true,459102261895⟩⟩,
        ⟨⟨false,45315344167⟩,⟨false,45377842479⟩⟩, ⟨⟨true,4588571521⟩,⟨true,4579832886⟩⟩,
        ⟨⟨false,472100902⟩,⟨false,473249331⟩⟩, ⟨⟨true,49615066⟩,⟨true,49468685⟩⟩,
        ⟨⟨false,5254141⟩,⟨false,5272581⟩⟩, ⟨⟨true,566705⟩,⟨true,564291⟩⟩,
        ⟨⟨false,61107⟩,⟨false,61554⟩⟩, ⟨⟨true,6817⟩,⟨true,6591⟩⟩,
        ⟨⟨false,645⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5269986170342⟩,⟨false,5271441824066⟩⟩, [
        ⟨⟨false,5246659139929⟩,⟨false,5248129995596⟩⟩,
        ⟨⟨true,483324495664⟩,⟨true,482908254307⟩⟩,
        ⟨⟨false,46487365377⟩,⟨false,46552811522⟩⟩, ⟨⟨true,4640507113⟩,⟨true,4631547149⟩⟩,
        ⟨⟨false,473650013⟩,⟨false,474812362⟩⟩, ⟨⟨true,49563115⟩,⟨true,49416054⟩⟩,
        ⟨⟨false,5236234⟩,⟨false,5254708⟩⟩, ⟨⟨true,564085⟩,⟨true,561634⟩⟩,
        ⟨⟨false,60757⟩,⟨false,61252⟩⟩, ⟨⟨true,6806⟩,⟨true,6534⟩⟩,
        ⟨⟨false,626⟩,⟨false,871⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5269986170342⟩,⟨false,5271441824066⟩⟩,
        ⟨⟨true,485648637215⟩,⟨true,485232533958⟩⟩,
        ⟨⟨false,46725077471⟩,⟨false,46790644240⟩⟩, ⟨⟨true,4665335545⟩,⟨true,4656349253⟩⟩,
        ⟨⟨false,476278274⟩,⟨false,477444847⟩⟩, ⟨⟨true,49845680⟩,⟨true,49698011⟩⟩,
        ⟨⟨false,5266782⟩,⟨false,5285338⟩⟩, ⟨⟨true,567436⟩,⟨true,564970⟩⟩,
        ⟨⟨false,61122⟩,⟨false,61617⟩⟩, ⟨⟨true,6849⟩,⟨true,6575⟩⟩,
        ⟨⟨false,629⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5613524031302⟩,⟨false,5615027443410⟩⟩, [
        ⟨⟨false,5589934494115⟩,⟨false,5591453657360⟩⟩,
        ⟨⟨true,496669948407⟩,⟨true,496233792711⟩⟩,
        ⟨⟨false,47010857218⟩,⟨false,47077829514⟩⟩, ⟨⟨true,4661398851⟩,⟨true,4652347270⟩⟩,
        ⟨⟨false,474485322⟩,⟨false,475652678⟩⟩, ⟨⟨true,49597268⟩,⟨true,49449918⟩⟩,
        ⟨⟨false,5237598⟩,⟨false,5256132⟩⟩, ⟨⟨true,564168⟩,⟨true,561666⟩⟩,
        ⟨⟨false,60741⟩,⟨false,61284⟩⟩, ⟨⟨true,6838⟩,⟨true,6518⟩⟩,
        ⟨⟨false,610⟩,⟨false,903⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5613524031302⟩,⟨false,5615027443410⟩⟩,
        ⟨⟨true,499004514196⟩,⟨true,498568502525⟩⟩,
        ⟨⟨false,47248988178⟩,⟨false,47316081525⟩⟩, ⟨⟨true,4686244319⟩,⟨true,4677166362⟩⟩,
        ⟨⟨false,477114276⟩,⟨false,478285864⟩⟩, ⟨⟨true,49879862⟩,⟨true,49731906⟩⟩,
        ⟨⟨false,5268147⟩,⟨false,5286762⟩⟩, ⟨⟨true,567519⟩,⟨true,565002⟩⟩,
        ⟨⟨false,61106⟩,⟨false,61649⟩⟩, ⟨⟨true,6881⟩,⟨true,6559⟩⟩,
        ⟨⟨false,613⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5853675874020⟩,⟨false,5855203612791⟩⟩, [
        ⟨⟨false,5830014969809⟩,⟨false,5831558697889⟩⟩,
        ⟨⟨true,502434158621⟩,⟨true,501984797143⟩⟩,
        ⟨⟨false,47153001612⟩,⟨false,47220629640⟩⟩, ⟨⟨true,4665036842⟩,⟨true,4655959761⟩⟩,
        ⟨⟨false,474579353⟩,⟨false,475747648⟩⟩, ⟨⟨true,49599819⟩,⟨true,49452398⟩⟩,
        ⟨⟨false,5237641⟩,⟨false,5256224⟩⟩, ⟨⟨true,564200⟩,⟨true,561650⟩⟩,
        ⟨⟨false,60725⟩,⟨false,61316⟩⟩, ⟨⟨true,6870⟩,⟨true,6502⟩⟩,
        ⟨⟨false,594⟩,⟨false,935⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5853675874020⟩,⟨false,5855203612791⟩⟩,
        ⟨⟨true,504770536668⟩,⟨true,504321320555⟩⟩,
        ⟨⟨false,47391179786⟩,⟨false,47458928958⟩⟩, ⟨⟨true,4689883572⟩,⟨true,4680780106⟩⟩,
        ⟨⟨false,477208340⟩,⟨false,478380869⟩⟩, ⟨⟨true,49882414⟩,⟨true,49734386⟩⟩,
        ⟨⟨false,5268190⟩,⟨false,5286854⟩⟩, ⟨⟨true,567551⟩,⟨true,564986⟩⟩,
        ⟨⟨false,61090⟩,⟨false,61681⟩⟩, ⟨⟨true,6913⟩,⟨true,6543⟩⟩,
        ⟨⟨false,597⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6020164748628⟩,⟨false,6021703079694⟩⟩, [
        ⟨⟨false,5996495461180⟩,⟨false,5998049837733⟩⟩,
        ⟨⟨true,503945051820⟩,⟨true,503486844906⟩⟩,
        ⟨⟨false,47169618947⟩,⟨false,47237431615⟩⟩, ⟨⟨true,4665243721⟩,⟨true,4656163239⟩⟩,
        ⟨⟨false,474581976⟩,⟨false,475750367⟩⟩, ⟨⟨true,49599882⟩,⟨true,49452413⟩⟩,
        ⟨⟨false,5237625⟩,⟨false,5256256⟩⟩, ⟨⟨true,564232⟩,⟨true,561634⟩⟩,
        ⟨⟨false,60709⟩,⟨false,61348⟩⟩, ⟨⟨true,6902⟩,⟨true,6486⟩⟩,
        ⟨⟨false,578⟩,⟨false,967⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6020164748628⟩,⟨false,6021703079694⟩⟩,
        ⟨⟨true,506281532460⟩,⟨true,505823470908⟩⟩,
        ⟨⟨false,47407798447⟩,⟨false,47475732277⟩⟩, ⟨⟨true,4690090469⟩,⟨true,4680983598⟩⟩,
        ⟨⟨false,477210963⟩,⟨false,478383589⟩⟩, ⟨⟨true,49882477⟩,⟨true,49734401⟩⟩,
        ⟨⟨false,5268174⟩,⟨false,5286886⟩⟩, ⟨⟨true,567583⟩,⟨true,564970⟩⟩,
        ⟨⟨false,61074⟩,⟨false,61713⟩⟩, ⟨⟨true,6945⟩,⟨true,6527⟩⟩,
        ⟨⟨false,581⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6134627557240⟩,⟨false,6136173128697⟩⟩, [
        ⟨⟨false,6110955161683⟩,⟨false,6112516806768⟩⟩,
        ⟨⟨true,503266913925⟩,⟨true,502802697391⟩⟩,
        ⟨⟨false,47175766554⟩,⟨false,47243659853⟩⟩, ⟨⟨true,4665180874⟩,⟨true,4656099168⟩⟩,
        ⟨⟨false,474582646⟩,⟨false,475751098⟩⟩, ⟨⟨true,49599895⟩,⟨true,49452378⟩⟩,
        ⟨⟨false,5237609⟩,⟨false,5256288⟩⟩, ⟨⟨true,564249⟩,⟨true,561603⟩⟩,
        ⟨⟨false,60693⟩,⟨false,61380⟩⟩, ⟨⟨true,6919⟩,⟨true,6455⟩⟩,
        ⟨⟨false,562⟩,⟨false,999⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6134627557240⟩,⟨false,6136173128697⟩⟩,
        ⟨⟨true,505603362696⟩,⟨true,505139291804⟩⟩,
        ⟨⟨false,47413946402⟩,⟨false,47481960866⟩⟩, ⟨⟨true,4690027619⟩,⟨true,4680919524⟩⟩,
        ⟨⟨false,477211633⟩,⟨false,478384320⟩⟩, ⟨⟨true,49882490⟩,⟨true,49734366⟩⟩,
        ⟨⟨false,5268158⟩,⟨false,5286918⟩⟩, ⟨⟨true,567600⟩,⟨true,564939⟩⟩,
        ⟨⟨false,61058⟩,⟨false,61745⟩⟩, ⟨⟨true,6962⟩,⟨true,6496⟩⟩,
        ⟨⟨false,565⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6212668472637⟩,⟨false,6214222262258⟩⟩, [
        ⟨⟨false,6188978068794⟩,⟨false,6190548011175⟩⟩,
        ⟨⟨true,501629105861⟩,⟨true,501160742239⟩⟩,
        ⟨⟨false,47211616503⟩,⟨false,47279675173⟩⟩, ⟨⟨true,4664366016⟩,⟨true,4655278538⟩⟩,
        ⟨⟨false,474601777⟩,⟨false,475770438⟩⟩, ⟨⟨true,49599455⟩,⟨true,49451886⟩⟩,
        ⟨⟨false,5237599⟩,⟨false,5256326⟩⟩, ⟨⟨true,564265⟩,⟨true,561571⟩⟩,
        ⟨⟨false,60677⟩,⟨false,61412⟩⟩, ⟨⟨true,6935⟩,⟨true,6423⟩⟩,
        ⟨⟨false,546⟩,⟨false,1031⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6212668472637⟩,⟨false,6214222262258⟩⟩,
        ⟨⟨true,503965145180⟩,⟨true,503496928248⟩⟩,
        ⟨⟨false,47449805969⟩,⟨false,47517985811⟩⟩, ⟨⟨true,4689212529⟩,⟨true,4680098662⟩⟩,
        ⟨⟨false,477230772⟩,⟨false,478403667⟩⟩, ⟨⟨true,49882050⟩,⟨true,49733874⟩⟩,
        ⟨⟨false,5268148⟩,⟨false,5286956⟩⟩, ⟨⟨true,567616⟩,⟨true,564907⟩⟩,
        ⟨⟨false,61042⟩,⟨false,61777⟩⟩, ⟨⟨true,6978⟩,⟨true,6464⟩⟩,
        ⟨⟨false,549⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6265436180595⟩,⟨false,6266997762230⟩⟩, [
        ⟨⟨false,6241710761616⟩,⟨false,6243288588056⟩⟩,
        ⟨⟨true,499724179521⟩,⟨true,499252917174⟩⟩,
        ⟨⟨false,47281431010⟩,⟨false,47349688113⟩⟩, ⟨⟨true,4661771197⟩,⟨true,4652672900⟩⟩,
        ⟨⟨false,474699500⟩,⟨false,475868749⟩⟩, ⟨⟨true,49595749⟩,⟨true,49448108⟩⟩,
        ⟨⟨false,5237720⟩,⟨false,5256495⟩⟩, ⟨⟨true,564281⟩,⟨true,561539⟩⟩,
        ⟨⟨false,60661⟩,⟨false,61444⟩⟩, ⟨⟨true,6951⟩,⟨true,6391⟩⟩,
        ⟨⟨false,530⟩,⟨false,1063⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6265436180595⟩,⟨false,6266997762230⟩⟩,
        ⟨⟨true,502058917417⟩,⟨true,501587803445⟩⟩,
        ⟨⟨false,47519669508⟩,⟨false,47588047775⟩⟩, ⟨⟨true,4686615839⟩,⟨true,4677491150⟩⟩,
        ⟨⟨false,477328566⟩,⟨false,478502052⟩⟩, ⟨⟨true,49878342⟩,⟨true,49730092⟩⟩,
        ⟨⟨false,5268269⟩,⟨false,5287125⟩⟩, ⟨⟨true,567632⟩,⟨true,564875⟩⟩,
        ⟨⟨false,61026⟩,⟨false,61809⟩⟩, ⟨⟨true,6994⟩,⟨true,6432⟩⟩,
        ⟨⟨false,533⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6300819781157⟩,⟨false,6302388097606⟩⟩, [
        ⟨⟨false,6277047363366⟩,⟨false,6278632009590⟩⟩,
        ⟨⟨true,497910616854⟩,⟨true,497437305845⟩⟩,
        ⟨⟨false,47375181137⟩,⟨false,47443635034⟩⟩, ⟨⟨true,4656889933⟩,⟨true,4647776936⟩⟩,
        ⟨⟨false,474955423⟩,⟨false,476125720⟩⟩, ⟨⟨true,49582260⟩,⟨true,49434506⟩⟩,
        ⟨⟨false,5238416⟩,⟨false,5257241⟩⟩, ⟨⟨true,564266⟩,⟨true,561476⟩⟩,
        ⟨⟨false,60645⟩,⟨false,61476⟩⟩, ⟨⟨true,6967⟩,⟨true,6359⟩⟩,
        ⟨⟨false,514⟩,⟨false,1095⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6300819781157⟩,⟨false,6302388097606⟩⟩,
        ⟨⟨true,500242907778⟩,⟨true,499769747093⟩⟩,
        ⟨⟨false,47613547944⟩,⟨false,47682123013⟩⟩, ⟨⟨true,4681727803⟩,⟨true,4672588403⟩⟩,
        ⟨⟨false,477584850⟩,⟨false,478759382⟩⟩, ⟨⟨true,49864835⟩,⟨true,49716471⟩⟩,
        ⟨⟨false,5268966⟩,⟨false,5287871⟩⟩, ⟨⟨true,567617⟩,⟨true,564812⟩⟩,
        ⟨⟨false,61010⟩,⟨false,61841⟩⟩, ⟨⟨true,7010⟩,⟨true,6400⟩⟩,
        ⟨⟨false,517⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6324349879049⟩,⟨false,6325923685507⟩⟩, [
        ⟨⟨false,6300525052636⟩,⟨false,6302115258364⟩⟩,
        ⟨⟨true,496347341778⟩,⟨true,495872570778⟩⟩,
        ⟨⟨false,47479721476⟩,⟨false,47548352869⟩⟩, ⟨⟨true,4649868653⟩,⟨true,4640738610⟩⟩,
        ⟨⟨false,475429006⟩,⟨false,476600824⟩⟩, ⟨⟨true,49550201⟩,⟨true,49402279⟩⟩,
        ⟨⟨false,5240574⟩,⟨false,5259457⟩⟩, ⟨⟨true,564142⟩,⟨true,561301⟩⟩,
        ⟨⟨false,60631⟩,⟨false,61510⟩⟩, ⟨⟨true,6983⟩,⟨true,6327⟩⟩,
        ⟨⟨false,498⟩,⟨false,1127⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6324349879049⟩,⟨false,6325923685507⟩⟩,
        ⟨⟨true,498676112858⟩,⟨true,498201494031⟩⟩,
        ⟨⟨false,47718325709⟩,⟨false,47787078312⟩⟩, ⟨⟨true,4674690443⟩,⟨true,4665533981⟩⟩,
        ⟨⟨false,478059528⟩,⟨false,479235583⟩⟩, ⟨⟨true,49832704⟩,⟨true,49684168⟩⟩,
        ⟨⟨false,5271130⟩,⟨false,5290092⟩⟩, ⟨⟨true,567492⟩,⟨true,564637⟩⟩,
        ⟨⟨false,60996⟩,⟨false,61875⟩⟩, ⟨⟨true,7026⟩,⟨true,6368⟩⟩,
        ⟨⟨false,501⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6339867793757⟩,⟨false,6341445892625⟩⟩, [
        ⟨⟨false,6315990781575⟩,⟨false,6317585331997⟩⟩,
        ⟨⟨true,495080508258⟩,⟨true,494604681298⟩⟩,
        ⟨⟨false,47583787480⟩,⟨false,47652570338⟩⟩, ⟨⟨true,4641295203⟩,⟨true,4632147469⟩⟩,
        ⟨⟨false,476137357⟩,⟨false,477311078⟩⟩, ⟨⟨true,49491529⟩,⟨true,49343372⟩⟩,
        ⟨⟨false,5245428⟩,⟨false,5264378⟩⟩, ⟨⟨true,563761⟩,⟨true,560867⟩⟩,
        ⟨⟨false,60641⟩,⟨false,61568⟩⟩, ⟨⟨true,6999⟩,⟨true,6295⟩⟩,
        ⟨⟨false,482⟩,⟨false,1159⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6339867793757⟩,⟨false,6341445892625⟩⟩,
        ⟨⟨true,497404979980⟩,⟨true,496929306909⟩⟩,
        ⟨⟨false,47822746935⟩,⟨false,47891651085⟩⟩, ⟨⟨true,4666087558⟩,⟨true,4656913387⟩⟩,
        ⟨⟨false,478770325⟩,⟨false,479948285⟩⟩, ⟨⟨true,49773829⟩,⟨true,49625057⟩⟩,
        ⟨⟨false,5276000⟩,⟨false,5295029⟩⟩, ⟨⟨true,567106⟩,⟨true,564202⟩⟩,
        ⟨⟨false,61006⟩,⟨false,61933⟩⟩, ⟨⟨true,7042⟩,⟨true,6336⟩⟩,
        ⟨⟨false,485⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6350016972520⟩,⟨false,6351598321289⟩⟩, [
        ⟨⟨false,6326091881531⟩,⟨false,6327689718570⟩⟩,
        ⟨⟨true,494097654961⟩,⟨true,493621050870⟩⟩,
        ⟨⟨false,47679616284⟩,⟨false,47748523757⟩⟩, ⟨⟨true,4631932561⟩,⟨true,4622767766⟩⟩,
        ⟨⟨false,477053994⟩,⟨false,478229860⟩⟩, ⟨⟨true,49401623⟩,⟨true,49253167⟩⟩,
        ⟨⟨false,5254245⟩,⟨false,5273271⟩⟩, ⟨⟨true,562913⟩,⟨true,559969⟩⟩,
        ⟨⟨false,60702⟩,⟨false,61678⟩⟩, ⟨⟨true,7015⟩,⟨true,6263⟩⟩,
        ⟨⟨false,466⟩,⟨false,1191⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6350016972520⟩,⟨false,6351598321289⟩⟩,
        ⟨⟨true,496417429195⟩,⟨true,495940980252⟩⟩,
        ⟨⟨false,47919035634⟩,⟨false,47988064535⟩⟩, ⟨⟨true,4656679798⟩,⟨true,4647488529⟩⟩,
        ⟨⟨false,479691394⟩,⟨false,480871511⟩⟩, ⟨⟨true,49683487⟩,⟨true,49534414⟩⟩,
        ⟨⟨false,5284860⟩,⟨false,5303965⟩⟩, ⟨⟨true,566256⟩,⟨true,563300⟩⟩,
        ⟨⟨false,61068⟩,⟨false,62043⟩⟩, ⟨⟨true,7058⟩,⟨true,6304⟩⟩,
        ⟨⟨false,469⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6356599858883⟩,⟨false,6358183604654⟩⟩, [
        ⟨⟨false,6332632953806⟩,⟨false,6334233211986⟩⟩,
        ⟨⟨true,493360128100⟩,⟨true,492882954576⟩⟩,
        ⟨⟨false,47762902838⟩,⟨false,47831910070⟩⟩, ⟨⟨true,4622512812⟩,⟨true,4613332425⟩⟩,
        ⟨⟨false,478121014⟩,⟨false,479299159⟩⟩, ⟨⟨true,49280586⟩,⟨true,49131779⟩⟩,
        ⟨⟨false,5267976⟩,⟨false,5287094⟩⟩, ⟨⟨true,561373⟩,⟨true,558375⟩⟩,
        ⟨⟨false,60856⟩,⟨false,61881⟩⟩, ⟨⟨true,7019⟩,⟨true,6219⟩⟩,
        ⟨⟨false,450⟩,⟨false,1223⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6356599858883⟩,⟨false,6358183604654⟩⟩,
        ⟨⟨true,495675173018⟩,⟨true,495198155364⟩⟩,
        ⟨⟨false,48002857908⟩,⟨false,48071986739⟩⟩, ⟨⟨true,4647199270⟩,⟨true,4637992362⟩⟩,
        ⟨⟨false,480765322⟩,⟨false,481947724⟩⟩, ⟨⟨true,49561662⟩,⟨true,49412239⟩⟩,
        ⟨⟨false,5298682⟩,⟨false,5317875⟩⟩, ⟨⟨true,564702⟩,⟨true,561695⟩⟩,
        ⟨⟨false,61223⟩,⟨false,62247⟩⟩, ⟨⟨true,7062⟩,⟨true,6259⟩⟩,
        ⟨⟨false,453⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5297646118951⟩,⟨false,5304026922758⟩⟩, [
        ⟨⟨false,5265557599715⟩,⟨false,5271942968359⟩⟩,
        ⟨⟨true,580763615876⟩,⟨true,579620234709⟩⟩,
        ⟨⟨false,63889240275⟩,⟨false,64064502426⟩⟩, ⟨⟨true,7076509394⟩,⟨true,7051655586⟩⟩,
        ⟨⟨false,779339989⟩,⟨false,782704184⟩⟩, ⟨⟨true,86685367⟩,⟨true,86243782⟩⟩,
        ⟨⟨false,9556191⟩,⟨false,9612933⟩⟩, ⟨⟨true,1067393⟩,⟨true,1060193⟩⟩,
        ⟨⟨false,117751⟩,⟨false,118682⟩⟩, ⟨⟨true,13231⟩,⟨true,13075⟩⟩,
        ⟨⟨false,1433⟩,⟨false,1496⟩⟩, ⟨⟨true,191⟩,⟨true,135⟩⟩], [
        ⟨⟨false,5297646118951⟩,⟨false,5304026922758⟩⟩,
        ⟨⟨true,584307611312⟩,⟨true,583161972755⟩⟩,
        ⟨⟨false,64280671731⟩,⟨false,64456492672⟩⟩, ⟨⟨true,7119923090⟩,⟨true,7094972753⟩⟩,
        ⟨⟨false,784139766⟩,⟨false,787518557⟩⟩, ⟨⟨true,87219936⟩,⟨true,86776291⟩⟩,
        ⟨⟨false,9615344⟩,⟨false,9672364⟩⟩, ⟨⟨true,1074011⟩,⟨true,1066765⟩⟩,
        ⟨⟨false,118483⟩,⟨false,119419⟩⟩, ⟨⟨true,13312⟩,⟨true,13156⟩⟩,
        ⟨⟨false,1444⟩,⟨false,1509⟩⟩, ⟨⟨true,191⟩,⟨true,136⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8650350994042⟩,⟨false,8660272134223⟩⟩, [
        ⟨⟨false,8602823350872⟩,⟨false,8612755159101⟩⟩,
        ⟨⟨true,901470796897⟩,⟨true,899722303868⟩⟩,
        ⟨⟨false,94647747761⟩,⟨false,94907037532⟩⟩, ⟨⟨true,10047947305⟩,⟨true,10012472214⟩⟩,
        ⟨⟨false,1064846584⟩,⟨false,1069483255⟩⟩, ⟨⟨true,114410920⟩,⟨true,113822022⟩⟩,
        ⟨⟨false,12224567⟩,⟨false,12297988⟩⟩, ⟨⟨true,1327873⟩,⟨true,1318789⟩⟩,
        ⟨⟨false,142837⟩,⟨false,144007⟩⟩, ⟨⟨true,15721⟩,⟨true,15490⟩⟩,
        ⟨⟨false,1646⟩,⟨false,1761⟩⟩, ⟨⟨true,240⟩,⟨true,133⟩⟩], [
        ⟨⟨false,8650350994042⟩,⟨false,8660272134223⟩⟩,
        ⟨⟨true,906501656600⟩,⟨true,904750224598⟩⟩,
        ⟨⟨false,95182490434⟩,⟨false,95442529054⟩⟩, ⟨⟨true,10105234690⟩,⟨true,10069632505⟩⟩,
        ⟨⟨false,1070985790⟩,⟨false,1075641218⟩⟩, ⟨⟨true,115075827⟩,⟨true,114484340⟩⟩,
        ⟨⟨false,12296320⟩,⟨false,12370085⟩⟩, ⟨⟨true,1335724⟩,⟨true,1326584⟩⟩,
        ⟨⟨false,143686⟩,⟨false,144863⟩⟩, ⟨⟨true,15809⟩,⟨true,15586⟩⟩,
        ⟨⟨false,1659⟩,⟨false,1776⟩⟩, ⟨⟨true,240⟩,⟨true,134⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10753972937782⟩,⟨false,10765803196841⟩⟩, [
        ⟨⟨false,10699410908124⟩,⟨false,10711256672383⟩⟩,
        ⟨⟨true,1073022392164⟩,⟨true,1070959808836⟩⟩,
        ⟨⟨false,108668491124⟩,⟨false,108966675991⟩⟩,
        ⟨⟨true,11203075911⟩,⟨true,11163305047⟩⟩, ⟨⟨false,1159536225⟩,⟨false,1164618947⟩⟩,
        ⟨⟨true,122264939⟩,⟨true,121631438⟩⟩, ⟨⟨false,12870110⟩,⟨false,12947908⟩⟩,
        ⟨⟨true,1381789⟩,⟨true,1372256⟩⟩, ⟨⟨false,147256⟩,⟨false,148509⟩⟩,
        ⟨⟨true,16119⟩,⟨true,15835⟩⟩, ⟨⟨false,1651⟩,⟨false,1818⟩⟩, ⟨⟨true,272⟩,⟨true,117⟩⟩], [
        ⟨⟨false,10753972937782⟩,⟨false,10765803196841⟩⟩,
        ⟨⟨true,1078630799483⟩,⟨true,1076565121138⟩⟩,
        ⟨⟨false,109250741478⟩,⟨false,109549734408⟩⟩,
        ⟨⟨true,11264290255⟩,⟨true,11224383512⟩⟩, ⟨⟨false,1165999330⟩,⟨false,1171101858⟩⟩,
        ⟨⟨true,122956797⟩,⟨true,122320590⟩⟩, ⟨⟨false,12944092⟩,⟨false,13022246⟩⟩,
        ⟨⟨true,1389827⟩,⟨true,1380239⟩⟩, ⟨⟨false,148119⟩,⟨false,149384⟩⟩,
        ⟨⟨true,16209⟩,⟨true,15932⟩⟩, ⟨⟨false,1664⟩,⟨false,1833⟩⟩, ⟨⟨true,272⟩,⟨true,118⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12062552227799⟩,⟨false,12075375939860⟩⟩, [
        ⟨⟨false,12005008859384⟩,⟨false,12017851205773⟩⟩,
        ⟨⟨true,1161112837621⟩,⟨true,1158889888159⟩⟩,
        ⟨⟨false,114612505812⟩,⟨false,114927991174⟩⟩,
        ⟨⟨true,11607974418⟩,⟨true,11566580766⟩⟩, ⟨⟨false,1186993882⟩,⟨false,1192218435⟩⟩,
        ⟨⟨true,124152776⟩,⟨true,123507362⟩⟩, ⟨⟨false,12998686⟩,⟨false,13077488⟩⟩,
        ⟨⟨true,1390729⟩,⟨true,1381081⟩⟩, ⟨⟨false,147840⟩,⟨false,149150⟩⟩,
        ⟨⟨true,16186⟩,⟨true,15853⟩⟩, ⟨⟨false,1635⟩,⟨false,1850⟩⟩, ⟨⟨true,304⟩,⟨true,101⟩⟩], [
        ⟨⟨false,12062552227799⟩,⟨false,12075375939860⟩⟩,
        ⟨⟨true,1166923530155⟩,⟨true,1164697472534⟩⟩,
        ⟨⟨false,115208528264⟩,⟨false,115524838292⟩⟩,
        ⟨⟨true,11670131931⟩,⟨true,11628600158⟩⟩, ⟨⟨false,1193521487⟩,⟨false,1198766077⟩⟩,
        ⟨⟨true,124849092⟩,⟨true,124200954⟩⟩, ⟨⟨false,13072976⟩,⟨false,13152133⟩⟩,
        ⟨⟨true,1398789⟩,⟨true,1389082⟩⟩, ⟨⟨false,148705⟩,⟨false,150025⟩⟩,
        ⟨⟨true,16276⟩,⟨true,15950⟩⟩, ⟨⟨false,1648⟩,⟨false,1865⟩⟩, ⟨⟨true,304⟩,⟨true,102⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12869587238586⟩,⟨false,12882903968777⟩⟩, [
        ⟨⟨false,12810904147130⟩,⟨false,12824241248547⟩⟩,
        ⟨⟨true,1203857776854⟩,⟨true,1201554168836⟩⟩,
        ⟨⟨false,116884926581⟩,⟨false,117207700321⟩⟩,
        ⟨⟨true,11730280083⟩,⟨true,11688330660⟩⟩, ⟨⟨false,1193553915⟩,⟨false,1198817621⟩⟩,
        ⟨⟨true,124510806⟩,⟨true,123862727⟩⟩, ⟨⟨false,13018021⟩,⟨false,13097028⟩⟩,
        ⟨⟨true,1391824⟩,⟨true,1382118⟩⟩, ⟨⟨false,147874⟩,⟨false,149233⟩⟩,
        ⟨⟨true,16218⟩,⟨true,15837⟩⟩, ⟨⟨false,1619⟩,⟨false,1882⟩⟩, ⟨⟨true,336⟩,⟨true,85⟩⟩], [
        ⟨⟨false,12869587238586⟩,⟨false,12882903968777⟩⟩,
        ⟨⟨true,1209729522869⟩,⟨true,1207422816474⟩⟩,
        ⟨⟨false,117484239211⟩,⟨false,117807841707⟩⟩,
        ⟨⟨true,11792616316⟩,⟨true,11750528293⟩⟩, ⟨⟨false,1200091228⟩,⟨false,1205375009⟩⟩,
        ⟨⟨true,125207656⟩,⟨true,124556852⟩⟩, ⟨⟨false,13092338⟩,⟨false,13171703⟩⟩,
        ⟨⟨true,1399885⟩,⟨true,1390120⟩⟩, ⟨⟨false,148740⟩,⟨false,150108⟩⟩,
        ⟨⟨true,16308⟩,⟨true,15934⟩⟩, ⟨⟨false,1632⟩,⟨false,1897⟩⟩, ⟨⟨true,336⟩,⟨true,86⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13363038984821⟩,⟨false,13376584028843⟩⟩, [
        ⟨⟨false,13303985887354⟩,⟨false,13317552126955⟩⟩,
        ⟨⟨true,1222856913628⟩,⟨true,1220513080786⟩⟩,
        ⟨⟨false,117622407155⟩,⟨false,117948017343⟩⟩,
        ⟨⟨true,11759448064⟩,⟨true,11717335071⟩⟩, ⟨⟨false,1194706415⟩,⟨false,1199978800⟩⟩,
        ⟨⟨true,124557493⟩,⟨true,123908947⟩⟩, ⟨⟨false,13019871⟩,⟨false,13098943⟩⟩,
        ⟨⟨true,1391925⟩,⟨true,1382171⟩⟩, ⟨⟨false,147858⟩,⟨false,149265⟩⟩,
        ⟨⟨true,16250⟩,⟨true,15821⟩⟩, ⟨⟨false,1603⟩,⟨false,1914⟩⟩, ⟨⟨true,368⟩,⟨true,69⟩⟩], [
        ⟨⟨false,13363038984821⟩,⟨false,13376584028843⟩⟩,
        ⟨⟨true,1228743205529⟩,⟨true,1226396280265⟩⟩,
        ⟨⟨false,118222298015⟩,⟨false,118548737807⟩⟩,
        ⟨⟨true,11821807568⟩,⟨true,11779555903⟩⟩, ⟨⟨false,1201244670⟩,⟨false,1206537131⟩⟩,
        ⟨⟨true,125254382⟩,⟨true,124603110⟩⟩, ⟨⟨false,13094189⟩,⟨false,13173619⟩⟩,
        ⟨⟨true,1399986⟩,⟨true,1390173⟩⟩, ⟨⟨false,148724⟩,⟨false,150140⟩⟩,
        ⟨⟨true,16340⟩,⟨true,15918⟩⟩, ⟨⟨false,1616⟩,⟨false,1929⟩⟩, ⟨⟨true,368⟩,⟨true,70⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13662166928322⟩,⟨false,13675806061389⟩⟩, [
        ⟨⟨false,13603025564502⟩,⟨false,13616686204038⟩⟩,
        ⟨⟨true,1230017421137⟩,⟨true,1227653451743⟩⟩,
        ⟨⟨false,117798121622⟩,⟨false,118124688950⟩⟩,
        ⟨⟨true,11763925448⟩,⟨true,11721776016⟩⟩, ⟨⟨false,1194821251⟩,⟨false,1200094938⟩⟩,
        ⟨⟨true,124560583⟩,⟨true,123911957⟩⟩, ⟨⟨false,13019929⟩,⟨false,13099050⟩⟩,
        ⟨⟨true,1391957⟩,⟨true,1382155⟩⟩, ⟨⟨false,147842⟩,⟨false,149297⟩⟩,
        ⟨⟨true,16282⟩,⟨true,15805⟩⟩, ⟨⟨false,1587⟩,⟨false,1946⟩⟩, ⟨⟨true,400⟩,⟨true,53⟩⟩], [
        ⟨⟨false,13662166928322⟩,⟨false,13675806061389⟩⟩,
        ⟨⟨true,1235905942276⟩,⟨true,1233538881885⟩⟩,
        ⟨⟨false,118398070167⟩,⟨false,118725467234⟩⟩,
        ⟨⟨true,11826286479⟩,⟨true,11783998367⟩⟩, ⟨⟨false,1201359549⟩,⟨false,1206653311⟩⟩,
        ⟨⟨true,125257474⟩,⟨true,124606120⟩⟩, ⟨⟨false,13094247⟩,⟨false,13173726⟩⟩,
        ⟨⟨true,1400018⟩,⟨true,1390157⟩⟩, ⟨⟨false,148708⟩,⟨false,150172⟩⟩,
        ⟨⟨true,16372⟩,⟨true,15902⟩⟩, ⟨⟨false,1600⟩,⟨false,1961⟩⟩, ⟨⟨true,400⟩,⟨true,54⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13841941912631⟩,⟨false,13855610973255⟩⟩, [
        ⟨⟨false,13782791229280⟩,⟨false,13796481859937⟩⟩,
        ⟨⟨true,1231685918772⟩,⟨true,1229311632437⟩⟩,
        ⟨⟨false,117816587799⟩,⟨false,118143372349⟩⟩,
        ⟨⟨true,11764155825⟩,⟨true,11722002392⟩⟩, ⟨⟨false,1194824165⟩,⟨false,1200097961⟩⟩,
        ⟨⟨true,124560650⟩,⟨true,123911975⟩⟩, ⟨⟨false,13019913⟩,⟨false,13099082⟩⟩,
        ⟨⟨true,1391989⟩,⟨true,1382139⟩⟩, ⟨⟨false,147826⟩,⟨false,149329⟩⟩,
        ⟨⟨true,16314⟩,⟨true,15789⟩⟩, ⟨⟨false,1571⟩,⟨false,1978⟩⟩, ⟨⟨true,432⟩,⟨true,37⟩⟩], [
        ⟨⟨false,13841941912631⟩,⟨false,13855610973255⟩⟩,
        ⟨⟨true,1237574554114⟩,⟨true,1235197176761⟩⟩,
        ⟨⟨false,118416537824⟩,⟨false,118744152121⟩⟩,
        ⟨⟨true,11826516878⟩,⟨true,11784224764⟩⟩, ⟨⟨false,1201362463⟩,⟨false,1206656334⟩⟩,
        ⟨⟨true,125257541⟩,⟨true,124606138⟩⟩, ⟨⟨false,13094231⟩,⟨false,13173758⟩⟩,
        ⟨⟨true,1400050⟩,⟨true,1390141⟩⟩, ⟨⟨false,148692⟩,⟨false,150204⟩⟩,
        ⟨⟨true,16404⟩,⟨true,15886⟩⟩, ⟨⟨false,1584⟩,⟨false,1993⟩⟩, ⟨⟨true,432⟩,⟨true,38⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13949052253318⟩,⟨false,13962738145748⟩⟩, [
        ⟨⟨false,13889898986872⟩,⟨false,13903606475465⟩⟩,
        ⟨⟨true,1231101421892⟩,⟨true,1228721187006⟩⟩,
        ⟨⟨false,117821691326⟩,⟨false,118148548719⟩⟩,
        ⟨⟨true,11764105634⟩,⟨true,11721951143⟩⟩, ⟨⟨false,1194824677⟩,⟨false,1200098532⟩⟩,
        ⟨⟨true,124560665⟩,⟨true,123911942⟩⟩, ⟨⟨false,13019897⟩,⟨false,13099114⟩⟩,
        ⟨⟨true,1392006⟩,⟨true,1382108⟩⟩, ⟨⟨false,147810⟩,⟨false,149361⟩⟩,
        ⟨⟨true,16331⟩,⟨true,15758⟩⟩, ⟨⟨false,1555⟩,⟨false,2010⟩⟩, ⟨⟨true,449⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13949052253318⟩,⟨false,13962738145748⟩⟩,
        ⟨⟨true,1236990031761⟩,⟨true,1234606706086⟩⟩,
        ⟨⟨false,118421641617⟩,⟨false,118749328759⟩⟩,
        ⟨⟨true,11826466684⟩,⟨true,11784173513⟩⟩, ⟨⟨false,1201362975⟩,⟨false,1206656905⟩⟩,
        ⟨⟨true,125257556⟩,⟨true,124606105⟩⟩, ⟨⟨false,13094215⟩,⟨false,13173790⟩⟩,
        ⟨⟨true,1400067⟩,⟨true,1390110⟩⟩, ⟨⟨false,148676⟩,⟨false,150236⟩⟩,
        ⟨⟨true,16421⟩,⟨true,15855⟩⟩, ⟨⟨false,1568⟩,⟨false,2025⟩⟩, ⟨⟨true,449⟩,⟨true,7⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14012316326254⟩,⟨false,14026022171424⟩⟩, [
        ⟨⟨false,13953149415547⟩,⟨false,13966876924955⟩⟩,
        ⟨⟨true,1229819128688⟩,⟨true,1227434933282⟩⟩,
        ⟨⟨false,117848833494⟩,⟨false,118175840638⟩⟩,
        ⟨⟨true,11763508161⟩,⟨true,11721348767⟩⟩, ⟨⟨false,1194838273⟩,⟨false,1200112310⟩⟩,
        ⟨⟨true,124560371⟩,⟨true,123911595⟩⟩, ⟨⟨false,13019884⟩,⟨false,13099149⟩⟩,
        ⟨⟨true,1392022⟩,⟨true,1382076⟩⟩, ⟨⟨false,147794⟩,⟨false,149393⟩⟩,
        ⟨⟨true,16347⟩,⟨true,15726⟩⟩, ⟨⟨false,1539⟩,⟨false,2042⟩⟩, ⟨⟨true,465⟩,⟨false,26⟩⟩], [
        ⟨⟨false,14012316326254⟩,⟨false,14026022171424⟩⟩,
        ⟨⟨true,1235707438164⟩,⟨true,1233320152754⟩⟩,
        ⟨⟨false,118448790628⟩,⟨false,118776627523⟩⟩,
        ⟨⟨true,11825869054⟩,⟨true,11783570977⟩⟩, ⟨⟨false,1201376574⟩,⟨false,1206670691⟩⟩,
        ⟨⟨true,125257262⟩,⟨true,124605758⟩⟩, ⟨⟨false,13094202⟩,⟨false,13173825⟩⟩,
        ⟨⟨true,1400083⟩,⟨true,1390078⟩⟩, ⟨⟨false,148660⟩,⟨false,150268⟩⟩,
        ⟨⟨true,16437⟩,⟨true,15823⟩⟩, ⟨⟨false,1552⟩,⟨false,2057⟩⟩, ⟨⟨true,465⟩,⟨false,25⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14049362376326⟩,⟨false,14063085934618⟩⟩, [
        ⟨⟨false,13990172145257⟩,⟨false,14003917437145⟩⟩,
        ⟨⟨true,1228517058368⟩,⟨true,1226130109283⟩⟩,
        ⟨⟨false,117895301506⟩,⟨false,118222484425⟩⟩,
        ⟨⟨true,11761825783⟩,⟨true,11719657377⟩⟩, ⟨⟨false,1194900009⟩,⟨false,1200174516⟩⟩,
        ⟨⟨true,124558097⟩,⟨true,123909254⟩⟩, ⟨⟨false,13019946⟩,⟨false,13099263⟩⟩,
        ⟨⟨true,1392038⟩,⟨true,1382044⟩⟩, ⟨⟨false,147778⟩,⟨false,149425⟩⟩,
        ⟨⟨true,16363⟩,⟨true,15694⟩⟩, ⟨⟨false,1523⟩,⟨false,2074⟩⟩, ⟨⟨true,481⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14049362376326⟩,⟨false,14063085934618⟩⟩,
        ⟨⟨true,1234404523594⟩,⟨true,1232014485547⟩⟩,
        ⟨⟨false,118495289634⟩,⟨false,118823302307⟩⟩,
        ⟨⟨true,11824185525⟩,⟨true,11781878431⟩⟩, ⟨⟨false,1201438354⟩,⟨false,1206732941⟩⟩,
        ⟨⟨true,125254987⟩,⟨true,124603415⟩⟩, ⟨⟨false,13094264⟩,⟨false,13173939⟩⟩,
        ⟨⟨true,1400099⟩,⟨true,1390046⟩⟩, ⟨⟨false,148644⟩,⟨false,150300⟩⟩,
        ⟨⟨true,16453⟩,⟨true,15791⟩⟩, ⟨⟨false,1536⟩,⟨false,2089⟩⟩, ⟨⟨true,481⟩,⟨false,57⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14070869665900⟩,⟨false,14084607104922⟩⟩, [
        ⟨⟨false,14011652145334⟩,⟨false,14025411371909⟩⟩,
        ⟨⟨true,1227439941327⟩,⟨true,1225051035568⟩⟩,
        ⟨⟨false,117949706531⟩,⟨false,118277058393⟩⟩,
        ⟨⟨true,11759057673⟩,⟨true,11716877252⟩⟩, ⟨⟨false,1195041845⟩,⟨false,1200317178⟩⟩,
        ⟨⟨true,124550801⟩,⟨true,123901860⟩⟩, ⟨⟨false,13020302⟩,⟨false,13099669⟩⟩,
        ⟨⟨true,1392042⟩,⟨true,1382000⟩⟩, ⟨⟨false,147762⟩,⟨false,149457⟩⟩,
        ⟨⟨true,16379⟩,⟨true,15662⟩⟩, ⟨⟨false,1507⟩,⟨false,2106⟩⟩, ⟨⟨true,497⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14070869665900⟩,⟨false,14084607104922⟩⟩,
        ⟨⟨true,1233326018128⟩,⟨true,1230934024309⟩⟩,
        ⟨⟨false,118549765814⟩,⟨false,118877947465⟩⟩,
        ⟨⟨true,11821413743⟩,⟨true,11779094630⟩⟩, ⟨⟨false,1201580383⟩,⟨false,1206875791⟩⟩,
        ⟨⟨true,125247678⟩,⟨true,124596012⟩⟩, ⟨⟨false,13094621⟩,⟨false,13174345⟩⟩,
        ⟨⟨true,1400103⟩,⟨true,1390002⟩⟩, ⟨⟨false,148628⟩,⟨false,150332⟩⟩,
        ⟨⟨true,16469⟩,⟨true,15759⟩⟩, ⟨⟨false,1520⟩,⟨false,2121⟩⟩, ⟨⟨true,497⟩,⟨false,89⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14083248748661⟩,⟨false,14096996303449⟩⟩, [
        ⟨⟨false,14024004776377⟩,⟨false,14037774154107⟩⟩,
        ⟨⟨true,1226634567136⟩,⟨true,1224244242902⟩⟩,
        ⟨⟨false,118002443323⟩,⟨false,118329942853⟩⟩,
        ⟨⟨true,11755589274⟩,⟨true,11713395546⟩⟩, ⟨⟨false,1195270937⟩,⟨false,1200547411⟩⟩,
        ⟨⟨true,124535627⟩,⟨true,123886549⟩⟩, ⟨⟨false,13021289⟩,⟨false,13100715⟩⟩,
        ⟨⟨true,1391998⟩,⟨true,1381907⟩⟩, ⟨⟨false,147746⟩,⟨false,149489⟩⟩,
        ⟨⟨true,16395⟩,⟨true,15630⟩⟩, ⟨⟨false,1491⟩,⟨false,2138⟩⟩, ⟨⟨true,513⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14083248748661⟩,⟨false,14096996303449⟩⟩,
        ⟨⟨true,1232518904217⟩,⟨true,1230125492505⟩⟩,
        ⟨⟨false,118602617519⟩,⟨false,118930946929⟩⟩,
        ⟨⟨true,11817937719⟩,⟨true,11775605286⟩⟩, ⟨⟨false,1201809983⟩,⟨false,1207106534⟩⟩,
        ⟨⟨true,125232469⟩,⟨true,124580668⟩⟩, ⟨⟨false,13095612⟩,⟨false,13175391⟩⟩,
        ⟨⟨true,1400059⟩,⟨true,1389909⟩⟩, ⟨⟨false,148612⟩,⟨false,150364⟩⟩,
        ⟨⟨true,16485⟩,⟨true,15727⟩⟩, ⟨⟨false,1504⟩,⟨false,2153⟩⟩, ⟨⟨true,513⟩,⟨false,121⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14090312741655⟩,⟨false,14104067314165⟩⟩, [
        ⟨⟨false,14031045908439⟩,⟨false,14044822323605⟩⟩,
        ⟨⟨true,1226068956790⟩,⟨true,1223677608967⟩⟩,
        ⟨⟨false,118048009852⟩,⟨false,118375631034⟩⟩,
        ⟨⟨true,11751907720⟩,⟨true,11709700821⟩⟩, ⟨⟨false,1195569247⟩,⟨false,1200847078⟩⟩,
        ⟨⟨true,124511408⟩,⟨true,123862152⟩⟩, ⟨⟨false,13023242⟩,⟨false,13102726⟩⟩,
        ⟨⟨true,1391860⟩,⟨true,1381721⟩⟩, ⟨⟨false,147734⟩,⟨false,149525⟩⟩,
        ⟨⟨true,16411⟩,⟨true,15598⟩⟩, ⟨⟨false,1475⟩,⟨false,2170⟩⟩, ⟨⟨true,529⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14090312741655⟩,⟨false,14104067314165⟩⟩,
        ⟨⟨true,1231951446751⟩,⟨true,1229557011471⟩⟩,
        ⟨⟨false,118648333723⟩,⟨false,118976784921⟩⟩,
        ⟨⟨true,11814244000⟩,⟨true,11771898374⟩⟩, ⟨⟨false,1202109284⟩,⟨false,1207407193⟩⟩,
        ⟨⟨true,125208169⟩,⟨true,124556192⟩⟩, ⟨⟨false,13097570⟩,⟨false,13177412⟩⟩,
        ⟨⟨true,1399921⟩,⟨true,1389723⟩⟩, ⟨⟨false,148600⟩,⟨false,150400⟩⟩,
        ⟨⟨true,16501⟩,⟨true,15695⟩⟩, ⟨⟨false,1488⟩,⟨false,2185⟩⟩, ⟨⟨true,529⟩,⟨false,153⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14094309161081⟩,⟨false,14108068426385⟩⟩, [
        ⟨⟨false,14035024064585⟩,⟨false,14048805181307⟩⟩,
        ⟨⟨true,1225688894159⟩,⟨true,1223296821843⟩⟩,
        ⟨⟨false,118084395290⟩,⟨false,118412112861⟩⟩,
        ⟨⟨true,11748417193⟩,⟨true,11706198214⟩⟩, ⟨⟨false,1195904789⟩,⟨false,1201184074⟩⟩,
        ⟨⟨true,124479104⟩,⟨true,123829641⟩⟩, ⟨⟨false,13026339⟩,⟨false,13105888⟩⟩,
        ⟨⟨true,1391581⟩,⟨true,1381394⟩⟩, ⟨⟨false,147740⟩,⟨false,149579⟩⟩,
        ⟨⟨true,16427⟩,⟨true,15566⟩⟩, ⟨⟨false,1459⟩,⟨false,2202⟩⟩, ⟨⟨true,545⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14094309161081⟩,⟨false,14108068426385⟩⟩,
        ⟨⟨true,1231569632025⟩,⟨true,1229174471765⟩⟩,
        ⟨⟨false,118684887597⟩,⟨false,119013435365⟩⟩,
        ⟨⟨true,11810737247⟩,⟨true,11768379514⟩⟩, ⟨⟨false,1202446392⟩,⟨false,1207745759⟩⟩,
        ⟨⟨true,125175715⟩,⟨true,124523530⟩⟩, ⟨⟨false,13100681⟩,⟨false,13180588⟩⟩,
        ⟨⟨true,1399642⟩,⟨true,1389394⟩⟩, ⟨⟨false,148606⟩,⟨false,150454⟩⟩,
        ⟨⟨true,16517⟩,⟨true,15663⟩⟩, ⟨⟨false,1472⟩,⟨false,2217⟩⟩, ⟨⟨true,545⟩,⟨false,185⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14096550723670⟩,⟨false,14110313036532⟩⟩, [
        ⟨⟨false,14037251863478⟩,⟨false,14051036029805⟩⟩,
        ⟨⟨true,1225442005858⟩,⟨true,1223049431879⟩⟩,
        ⟨⟨false,118111798402⟩,⟨false,118439590194⟩⟩,
        ⟨⟨true,11745370913⟩,⟨true,11703141490⟩⟩, ⟨⟨false,1196243944⟩,⟨false,1201524671⟩⟩,
        ⟨⟨true,124441305⟩,⟨true,123791612⟩⟩, ⟨⟨false,13030539⟩,⟨false,13110161⟩⟩,
        ⟨⟨true,1391132⟩,⟨true,1380895⟩⟩, ⟨⟨false,147769⟩,⟨false,149656⟩⟩,
        ⟨⟨true,16443⟩,⟨true,15534⟩⟩, ⟨⟨false,1443⟩,⟨false,2234⟩⟩, ⟨⟨true,561⟩,⟨false,218⟩⟩], [
        ⟨⟨false,14096550723670⟩,⟨false,14110313036532⟩⟩,
        ⟨⟨true,1231321213639⟩,⟨true,1228925550892⟩⟩,
        ⟨⟨false,118712461073⟩,⟨false,119041083269⟩⟩,
        ⟨⟨true,11807671968⟩,⟨true,11765303754⟩⟩, ⟨⟨false,1202787670⟩,⟨false,1208088484⟩⟩,
        ⟨⟨true,125137677⟩,⟨true,124485262⟩⟩, ⟨⟨false,13104909⟩,⟨false,13184886⟩⟩,
        ⟨⟨true,1399191⟩,⟨true,1388891⟩⟩, ⟨⟨false,148635⟩,⟨false,150531⟩⟩,
        ⟨⟨true,16533⟩,⟨true,15631⟩⟩, ⟨⟨false,1456⟩,⟨false,2249⟩⟩, ⟨⟨true,561⟩,⟨false,217⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,147256021577⟩,⟨false,157073089682⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,147256021577⟩,⟨false,157073089682⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z63B1
