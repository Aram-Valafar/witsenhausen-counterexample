import Discharge.CalEarly.P3Z51D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z51B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z51D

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

private def midA : Iv := ⟨⟨false,22542244027809⟩,⟨false,22544281218538⟩⟩
private def halfA : Iv := ⟨⟨false,4010672390157⟩,⟨false,4010735483954⟩⟩
private def midB : Iv := ⟨⟨false,30662485823191⟩,⟨false,30663535965454⟩⟩
private def halfB : Iv := ⟨⟨false,4108519262962⟩,⟨false,4109569405225⟩⟩
private def midDiff : Iv := ⟨⟨true,8120241795384⟩,⟨true,8119254746914⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137020378635⟩,⟨true,4136967877478⟩⟩,
    ⟨⟨false,131983444250⟩,⟨false,131984363961⟩⟩, ⟨⟨false,1173390890⟩,⟨false,1173481667⟩⟩,
    ⟨⟨true,13621008⟩,⟨true,13620887⟩⟩, ⟨⟨true,1041751⟩,⟨true,1041659⟩⟩,
    ⟨⟨false,10945⟩,⟨false,10949⟩⟩, ⟨⟨false,1348⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136967541421⟩,⟨false,4137020750590⟩⟩,
    ⟨⟨false,130594371484⟩,⟨false,130630356301⟩⟩, ⟨⟨false,1433107371⟩,⟨false,1433773508⟩⟩,
    ⟨⟨true,12005561⟩,⟨true,11993291⟩⟩, ⟨⟨true,1264870⟩,⟨true,1263634⟩⟩,
    ⟨⟨false,5052⟩,⟨false,5072⟩⟩, ⟨⟨false,1906⟩,⟨false,1914⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1803332700765⟩,⟨false,1803924009466⟩⟩, [
        ⟨⟨false,1792023859724⟩,⟨false,1792620525067⟩⟩,
        ⟨⟨true,200939961891⟩,⟨true,200780611944⟩⟩,
        ⟨⟨false,22526674392⟩,⟨false,22555160494⟩⟩, ⟨⟨true,2535258760⟩,⟨true,2530840525⟩⟩,
        ⟨⟨false,284720678⟩,⟨false,285357720⟩⟩, ⟨⟨true,32161878⟩,⟨true,32073981⟩⟩,
        ⟨⟨false,3617907⟩,⟨false,3629707⟩⟩, ⟨⟨true,410189⟩,⟨true,408614⟩⟩,
        ⟨⟨false,46198⟩,⟨false,46427⟩⟩, ⟨⟨true,5281⟩,⟨true,5209⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1803332700765⟩,⟨false,1803924009466⟩⟩,
        ⟨⟨true,202210514582⟩,⟨true,202051154644⟩⟩,
        ⟨⟨false,22669612158⟩,⟨false,22698169664⟩⟩, ⟨⟨true,2551377060⟩,⟨true,2546942702⟩⟩,
        ⟨⟨false,286537004⟩,⟨false,287176801⟩⟩, ⟨⟨true,32367444⟩,⟨true,32279132⟩⟩,
        ⟨⟨false,3641107⟩,⟨false,3652966⟩⟩, ⟨⟨true,412824⟩,⟨true,411241⟩⟩,
        ⟨⟨false,46494⟩,⟨false,46728⟩⟩, ⟨⟨true,5315⟩,⟨true,5243⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3118732826268⟩,⟨false,3119705556464⟩⟩, [
        ⟨⟨false,3101165756589⟩,⟨false,3102147751311⟩⟩,
        ⟨⟨true,328717967035⟩,⟨true,328453524248⟩⟩,
        ⟨⟨false,35000693960⟩,⟨false,35046210684⟩⟩, ⟨⟨true,3758564120⟩,⟨true,3751800516⟩⟩,
        ⟨⟨false,404442664⟩,⟨false,405377856⟩⟩, ⟨⟨true,43958179⟩,⟨true,43834109⟩⟩,
        ⟨⟨false,4775082⟩,⟨false,4791159⟩⟩, ⟨⟨true,524754⟩,⟨true,522659⟩⟩,
        ⟨⟨false,57440⟩,⟨false,57764⟩⟩, ⟨⟨true,6425⟩,⟨true,6300⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3118732826268⟩,⟨false,3119705556464⟩⟩,
        ⟨⟨true,330601039671⟩,⟨true,330336628544⟩⟩,
        ⟨⟨false,35203697304⟩,⟨false,35249315565⟩⟩, ⟨⟨true,3780589036⟩,⟨true,3773802906⟩⟩,
        ⟨⟨false,406839566⟩,⟨false,407778499⟩⟩, ⟨⟨true,44221102⟩,⟨true,44096485⟩⟩,
        ⟨⟨false,4803929⟩,⟨false,4820088⟩⟩, ⟨⟨true,527953⟩,⟨true,525842⟩⟩,
        ⟨⟨false,57789⟩,⟨false,58123⟩⟩, ⟨⟨true,6465⟩,⟨true,6339⟩⟩,
        ⟨⟨false,663⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4070280863546⟩,⟨false,4071493461414⟩⟩, [
        ⟨⟨false,4049434544821⟩,⟨false,4050659078714⟩⟩,
        ⟨⟨true,407433815783⟩,⟨true,407100381490⟩⟩,
        ⟨⟨false,41540143692⟩,⟨false,41595579593⟩⟩, ⟨⟨true,4304874388⟩,⟨true,4296925270⟩⟩,
        ⟨⟨false,449996745⟩,⟨false,451061845⟩⟩, ⟨⟨true,47787786⟩,⟨true,47650147⟩⟩,
        ⟨⟨false,5095499⟩,⟨false,5112971⟩⟩, ⟨⟨true,551875⟩,⟨true,549613⟩⟩,
        ⟨⟨false,59693⟩,⟨false,60077⟩⟩, ⟨⟨true,6642⟩,⟨true,6468⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4070280863546⟩,⟨false,4071493461414⟩⟩,
        ⟨⟨true,409590204294⟩,⟨true,409256843996⟩⟩,
        ⟨⟨false,41765990750⟩,⟨false,41821540133⟩⟩, ⟨⟨true,4328815261⟩,⟨true,4320841288⟩⟩,
        ⟨⟨false,452554332⟩,⟨false,453623487⟩⟩, ⟨⟨true,48064267⟩,⟨true,47926053⟩⟩,
        ⟨⟨false,5125486⟩,⟨false,5143045⟩⟩, ⟨⟨true,555170⟩,⟨true,552893⟩⟩,
        ⟨⟨false,60049⟩,⟨false,60442⟩⟩, ⟨⟨true,6685⟩,⟨true,6508⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4752925015320⟩,⟨false,4754283865424⟩⟩, [
        ⟨⟨false,4730480874168⟩,⟨false,4731853369868⟩⟩,
        ⟨⟨true,453981626920⟩,⟨true,453602977419⟩⟩,
        ⟨⟨false,44727490384⟩,⟨false,44788514766⟩⟩, ⟨⟨true,4524717415⟩,⟨true,4516206795⟩⟩,
        ⟨⟨false,465137856⟩,⟨false,466254380⟩⟩, ⟨⟨true,48841456⟩,⟨true,48699324⟩⟩,
        ⟨⟨false,5168435⟩,⟨false,5186316⟩⟩, ⟨⟨true,557016⟩,⟨true,554682⟩⟩,
        ⟨⟨false,60024⟩,⟨false,60460⟩⟩, ⟨⟨true,6691⟩,⟨true,6469⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4752925015320⟩,⟨false,4754283865424⟩⟩,
        ⟨⟨true,456247913844⟩,⟨true,455869366722⟩⟩,
        ⟨⟨false,44960927800⟩,⟨false,45022070056⟩⟩, ⟨⟨true,4549185018⟩,⟨true,4540648785⟩⟩,
        ⟨⟨false,467732014⟩,⟨false,468852678⟩⟩, ⟨⟨true,49120500⟩,⟨true,48977781⟩⟩,
        ⟨⟨false,5198600⟩,⟨false,5216571⟩⟩, ⟨⟨true,560324⟩,⟨true,557972⟩⟩,
        ⟨⟨false,60382⟩,⟨false,60826⟩⟩, ⟨⟨true,6734⟩,⟨true,6509⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5238603479728⟩,⟨false,5240048029162⟩⟩, [
        ⟨⟨false,5215457704056⟩,⟨false,5216916909522⟩⟩,
        ⟨⟨true,479984649495⟩,⟨true,479576346047⟩⟩,
        ⟨⟨false,46127210874⟩,⟨false,46191237027⟩⟩, ⟨⟨true,4600849242⟩,⟨true,4592096684⟩⟩,
        ⟨⟨false,469276546⟩,⟨false,470410779⟩⟩, ⟨⟨true,49069673⟩,⟨true,48926281⟩⟩,
        ⟨⟨false,5180933⟩,⟨false,5198932⟩⟩, ⟨⟨true,557738⟩,⟨true,555351⟩⟩,
        ⟨⟨false,60038⟩,⟨false,60523⟩⟩, ⟨⟨true,6723⟩,⟨true,6453⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5238603479728⟩,⟨false,5240048029162⟩⟩,
        ⟨⟨true,482288962941⟩,⟨true,481880776543⟩⟩,
        ⟨⟨false,46362722900⟩,⟨false,46426868391⟩⟩, ⟨⟨true,4625430827⟩,⟨true,4616652454⟩⟩,
        ⟨⟨false,471876977⟩,⟨false,473015369⟩⟩, ⟨⟨true,49349065⟩,⟨true,49205087⟩⟩,
        ⟨⟨false,5211115⟩,⟨false,5229204⟩⟩, ⟨⟨true,561047⟩,⟨true,558642⟩⟩,
        ⟨⟨false,60397⟩,⟨false,60889⟩⟩, ⟨⟨true,6766⟩,⟨true,6493⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5581287722658⟩,⟨false,5582779805394⟩⟩, [
        ⟨⟨false,5557880860549⟩,⟨false,5559388133805⟩⟩,
        ⟨⟨true,493277207390⟩,⟨true,492849378955⟩⟩,
        ⟨⟨false,46647894488⟩,⟨false,46713414730⟩⟩, ⟨⟨true,4621598403⟩,⟨true,4612756246⟩⟩,
        ⟨⟨false,470105069⟩,⟨false,471244199⟩⟩, ⟨⟨true,49103500⟩,⟨true,48959825⟩⟩,
        ⟨⟨false,5182282⟩,⟨false,5200340⟩⟩, ⟨⟨true,557819⟩,⟨true,555382⟩⟩,
        ⟨⟨false,60022⟩,⟨false,60555⟩⟩, ⟨⟨true,6755⟩,⟨true,6437⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5581287722658⟩,⟨false,5582779805394⟩⟩,
        ⟨⟨true,495591874381⟩,⟨true,495164168656⟩⟩,
        ⟨⟨false,46883821959⟩,⟨false,46949461963⟩⟩, ⟨⟨true,4646196862⟩,⟨true,4637328839⟩⟩,
        ⟨⟨false,472706189⟩,⟨false,473849479⟩⟩, ⟨⟨true,49382920⟩,⟨true,49238659⟩⟩,
        ⟨⟨false,5212464⟩,⟨false,5230613⟩⟩, ⟨⟨true,561128⟩,⟨true,558674⟩⟩,
        ⟨⟨false,60381⟩,⟨false,60921⟩⟩, ⟨⟨true,6798⟩,⟨true,6477⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5821077265317⟩,⟨false,5822593569562⟩⟩, [
        ⟨⟨false,5797599462629⟩,⟨false,5799131189207⟩⟩,
        ⟨⟨true,499019454418⟩,⟨true,498578676027⟩⟩,
        ⟨⟨false,46789199406⟩,⟨false,46855361736⟩⟩, ⟨⟨true,4625207199⟩,⟨true,4616340099⟩⟩,
        ⟨⟨false,470198173⟩,⟨false,471338221⟩⟩, ⟨⟨true,49106020⟩,⟨true,48962275⟩⟩,
        ⟨⟨false,5182325⟩,⟨false,5200431⟩⟩, ⟨⟨true,557851⟩,⟨true,555366⟩⟩,
        ⟨⟨false,60006⟩,⟨false,60587⟩⟩, ⟨⟨true,6787⟩,⟨true,6421⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5821077265317⟩,⟨false,5822593569562⟩⟩,
        ⟨⟨true,501335919240⟩,⟨true,500895264830⟩⟩,
        ⟨⟨false,47025173619⟩,⟨false,47091455807⟩⟩, ⟨⟨true,4649806904⟩,⟨true,4640913930⟩⟩,
        ⟨⟨false,472799324⟩,⟨false,473943533⟩⟩, ⟨⟨true,49385440⟩,⟨true,49241110⟩⟩,
        ⟨⟨false,5212507⟩,⟨false,5230704⟩⟩, ⟨⟨true,561160⟩,⟨true,558658⟩⟩,
        ⟨⟨false,60365⟩,⟨false,60953⟩⟩, ⟨⟨true,6830⟩,⟨true,6461⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5987478735002⟩,⟨false,5989005582640⟩⟩, [
        ⟨⟨false,5963992633541⟩,⟨false,5965534957855⟩⟩,
        ⟨⟨true,500520751772⟩,⟨true,500071295145⟩⟩,
        ⟨⟨false,46805651629⟩,⟨false,46871994650⟩⟩, ⟨⟨true,4625411295⟩,⟨true,4616540874⟩⟩,
        ⟨⟨false,470200751⟩,⟨false,471340893⟩⟩, ⟨⟨true,49106083⟩,⟨true,48962289⟩⟩,
        ⟨⟨false,5182309⟩,⟨false,5200463⟩⟩, ⟨⟨true,557883⟩,⟨true,555350⟩⟩,
        ⟨⟨false,59990⟩,⟨false,60619⟩⟩, ⟨⟨true,6819⟩,⟨true,6405⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5987478735002⟩,⟨false,5989005582640⟩⟩,
        ⟨⟨true,502837317825⟩,⟨true,502387985163⟩⟩,
        ⟨⟨false,47041627148⟩,⟨false,47108090040⟩⟩, ⟨⟨true,4650011018⟩,⟨true,4641114723⟩⟩,
        ⟨⟨false,472801902⟩,⟨false,473946205⟩⟩, ⟨⟨true,49385503⟩,⟨true,49241124⟩⟩,
        ⟨⟨false,5212491⟩,⟨false,5230736⟩⟩, ⟨⟨true,561192⟩,⟨true,558642⟩⟩,
        ⟨⟨false,60349⟩,⟨false,60985⟩⟩, ⟨⟨true,6862⟩,⟨true,6445⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6101994902144⟩,⟨false,6103528963866⟩⟩, [
        ⟨⟨false,6078505657577⟩,⟨false,6080055223716⟩⟩,
        ⟨⟨true,499836536733⟩,⟨true,499381178902⟩⟩,
        ⟨⟨false,46811870056⟩,⟨false,46878292853⟩⟩, ⟨⟨true,4625347499⟩,⟨true,4616475864⟩⟩,
        ⟨⟨false,470201435⟩,⟨false,471341636⟩⟩, ⟨⟨true,49106096⟩,⟨true,48962254⟩⟩,
        ⟨⟨false,5182293⟩,⟨false,5200495⟩⟩, ⟨⟨true,557900⟩,⟨true,555319⟩⟩,
        ⟨⟨false,59974⟩,⟨false,60651⟩⟩, ⟨⟨true,6836⟩,⟨true,6374⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6101994902144⟩,⟨false,6103528963866⟩⟩,
        ⟨⟨true,502153070441⟩,⟨true,501697836861⟩⟩,
        ⟨⟨false,47047845928⟩,⟨false,47114388597⟩⟩, ⟨⟨true,4649947221⟩,⟨true,4641049709⟩⟩,
        ⟨⟨false,472802586⟩,⟨false,473946948⟩⟩, ⟨⟨true,49385516⟩,⟨true,49241089⟩⟩,
        ⟨⟨false,5212475⟩,⟨false,5230768⟩⟩, ⟨⟨true,561209⟩,⟨true,558611⟩⟩,
        ⟨⟨false,60333⟩,⟨false,61017⟩⟩, ⟨⟨true,6879⟩,⟨true,6414⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6180150136783⟩,⟨false,6181692405368⟩⟩, [
        ⟨⟨false,6156642781056⟩,⟨false,6158200631898⟩⟩,
        ⟨⟨true,498192612868⟩,⟨true,497733177437⟩⟩,
        ⟨⟨false,46847928280⟩,⟨false,46914513890⟩⟩, ⟨⟨true,4624526345⟩,⟨true,4615649012⟩⟩,
        ⟨⟨false,470220749⟩,⟨false,471361158⟩⟩, ⟨⟨true,49105652⟩,⟨true,48961759⟩⟩,
        ⟨⟨false,5182283⟩,⟨false,5200533⟩⟩, ⟨⟨true,557916⟩,⟨true,555287⟩⟩,
        ⟨⟨false,59958⟩,⟨false,60683⟩⟩, ⟨⟨true,6852⟩,⟨true,6342⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6180150136783⟩,⟨false,6181692405368⟩⟩,
        ⟨⟨true,500508733999⟩,⟨true,500049423858⟩⟩,
        ⟨⟨false,47083913862⟩,⟨false,47150619340⟩⟩, ⟨⟨true,4649125834⟩,⟨true,4640222622⟩⟩,
        ⟨⟨false,472821906⟩,⟨false,473966474⟩⟩, ⟨⟨true,49385072⟩,⟨true,49240594⟩⟩,
        ⟨⟨false,5212465⟩,⟨false,5230806⟩⟩, ⟨⟨true,561225⟩,⟨true,558579⟩⟩,
        ⟨⟨false,60317⟩,⟨false,61049⟩⟩, ⟨⟨true,6895⟩,⟨true,6382⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6233048239299⟩,⟨false,6234598301252⟩⟩, [
        ⟨⟨false,6209505698334⟩,⟨false,6211071433084⟩⟩,
        ⟨⟨true,496280617603⟩,⟨true,495818327267⟩⟩,
        ⟨⟨false,46918085806⟩,⟨false,46984866892⟩⟩, ⟨⟨true,4621915752⟩,⟨true,4613027751⟩⟩,
        ⟨⟨false,470319172⟩,⟨false,471460171⟩⟩, ⟨⟨true,49101916⟩,⟨true,48957951⟩⟩,
        ⟨⟨false,5182404⟩,⟨false,5200703⟩⟩, ⟨⟨true,557932⟩,⟨true,555255⟩⟩,
        ⟨⟨false,59942⟩,⟨false,60715⟩⟩, ⟨⟨true,6868⟩,⟨true,6310⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6233048239299⟩,⟨false,6234598301252⟩⟩,
        ⟨⟨true,498595429475⟩,⟨true,498133266086⟩⟩,
        ⟨⟨false,47154120769⟩,⟨false,47221021714⟩⟩, ⟨⟨true,4646513357⟩,⟨true,4637599471⟩⟩,
        ⟨⟨false,472920404⟩,⟨false,474065559⟩⟩, ⟨⟨true,49381334⟩,⟨true,49236785⟩⟩,
        ⟨⟨false,5212586⟩,⟨false,5230976⟩⟩, ⟨⟨true,561241⟩,⟨true,558547⟩⟩,
        ⟨⟨false,60301⟩,⟨false,61081⟩⟩, ⟨⟨true,6911⟩,⟨true,6350⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6268555148603⟩,⟨false,6270111955406⟩⟩, [
        ⟨⟨false,6244965370830⟩,⟨false,6246537934007⟩⟩,
        ⟨⟨true,494459258251⟩,⟨true,493994946268⟩⟩,
        ⟨⟨false,47012314236⟩,⟨false,47079289436⟩⟩, ⟨⟨true,4617005733⟩,⟨true,4608103227⟩⟩,
        ⟨⟨false,470576802⟩,⟨false,471718834⟩⟩, ⟨⟨true,49088329⟩,⟨true,48944250⟩⟩,
        ⟨⟨false,5183104⟩,⟨false,5201453⟩⟩, ⟨⟨true,557917⟩,⟨true,555192⟩⟩,
        ⟨⟨false,59926⟩,⟨false,60747⟩⟩, ⟨⟨true,6884⟩,⟨true,6278⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6268555148603⟩,⟨false,6270111955406⟩⟩,
        ⟨⟨true,496771608820⟩,⟨true,496307425705⟩⟩,
        ⟨⟨false,47248478360⟩,⟨false,47315573426⟩⟩, ⟨⟨true,4641596516⟩,⟨true,4632668118⟩⟩,
        ⟨⟨false,473178397⟩,⟨false,474324585⟩⟩, ⟨⟨true,49367725⟩,⟨true,49223064⟩⟩,
        ⟨⟨false,5213287⟩,⟨false,5231729⟩⟩, ⟨⟨true,561226⟩,⟨true,558484⟩⟩,
        ⟨⟨false,60285⟩,⟨false,61113⟩⟩, ⟨⟨true,6927⟩,⟨true,6318⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6292191280303⟩,⟨false,6293753591952⟩⟩, [
        ⟨⟨false,6268548798590⟩,⟨false,6270126934952⟩⟩,
        ⟨⟨true,492888031358⟩,⟨true,492422275527⟩⟩,
        ⟨⟨false,47117446633⟩,⟨false,47184597184⟩⟩, ⟨⟨true,4609940686⟩,⟨true,4601021339⟩⟩,
        ⟨⟨false,471053606⟩,⟨false,472197140⟩⟩, ⟨⟨true,49056036⟩,⟨true,48911787⟩⟩,
        ⟨⟨false,5185282⟩,⟨false,5203686⟩⟩, ⟨⟨true,557790⟩,⟨true,555017⟩⟩,
        ⟨⟨false,59912⟩,⟨false,60781⟩⟩, ⟨⟨true,6900⟩,⟨true,6246⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6292191280303⟩,⟨false,6293753591952⟩⟩,
        ⟨⟨true,495196840239⟩,⟨true,494731215086⟩⟩,
        ⟨⟨false,47353849786⟩,⟨false,47421120247⟩⟩, ⟨⟨true,4634515267⟩,⟨true,4625570016⟩⟩,
        ⟨⟨false,473656304⟩,⟨false,474803994⟩⟩, ⟨⟨true,49335356⟩,⟨true,49190526⟩⟩,
        ⟨⟨false,5215466⟩,⟨false,5233969⟩⟩, ⟨⟨true,561099⟩,⟨true,558309⟩⟩,
        ⟨⟨false,60271⟩,⟨false,61147⟩⟩, ⟨⟨true,6943⟩,⟨true,6286⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6307795091403⟩,⟨false,6309361712056⟩⟩, [
        ⟨⟨false,6284100091211⟩,⟨false,6285682587944⟩⟩,
        ⟨⟨true,491613638573⟩,⟨true,491146836216⟩⟩,
        ⟨⟨false,47222178476⟩,⟨false,47289478928⟩⟩, ⟨⟨true,4601308716⟩,⟨true,4592371865⟩⟩,
        ⟨⟨false,471767095⟩,⟨false,472912508⟩⟩, ⟨⟨true,48996914⟩,⟨true,48852433⟩⟩,
        ⟨⟨false,5190175⟩,⟨false,5208644⟩⟩, ⟨⟨true,557403⟩,⟨true,554581⟩⟩,
        ⟨⟨false,59922⟩,⟨false,60840⟩⟩, ⟨⟨true,6916⟩,⟨true,6214⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6307795091403⟩,⟨false,6309361712056⟩⟩,
        ⟨⟨true,493918118847⟩,⟨true,493451448838⟩⟩,
        ⟨⟨false,47458939418⟩,⟨false,47526359865⟩⟩, ⟨⟨true,4625853636⟩,⟨true,4616890860⟩⟩,
        ⟨⟨false,474372257⟩,⟨false,475521832⟩⟩, ⟨⟨true,49276030⟩,⟨true,49130963⟩⟩,
        ⟨⟨false,5220377⟩,⟨false,5238946⟩⟩, ⟨⟨true,560711⟩,⟨true,557872⟩⟩,
        ⟨⟨false,60282⟩,⟨false,61206⟩⟩, ⟨⟨true,6959⟩,⟨true,6254⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6318010969892⟩,⟨false,6319580856691⟩⟩, [
        ⟨⟨false,6294267544195⟩,⟨false,6295853343104⟩⟩,
        ⟨⟨true,490624003281⟩,⟨true,490156428835⟩⟩,
        ⟨⟨false,47318700079⟩,⟨false,47386124092⟩⟩, ⟨⟨true,4591875323⟩,⟨true,4582921570⟩⟩,
        ⟨⟨false,472690956⟩,⟨false,473838496⟩⟩, ⟨⟨true,48906271⟩,⟨true,48761492⟩⟩,
        ⟨⟨false,5199066⟩,⟨false,5217613⟩⟩, ⟨⟨true,556549⟩,⟨true,553678⟩⟩,
        ⟨⟨false,59984⟩,⟨false,60951⟩⟩, ⟨⟨true,6932⟩,⟨true,6182⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6318010969892⟩,⟨false,6319580856691⟩⟩,
        ⟨⟨true,492923750658⟩,⟨true,492456309778⟩⟩,
        ⟨⟨false,47555924537⟩,⟨false,47623468676⟩⟩, ⟨⟨true,4616374755⟩,⟨true,4607395040⟩⟩,
        ⟨⟨false,475300590⟩,⟨false,476452298⟩⟩, ⟨⟨true,49184945⟩,⟨true,49039581⟩⟩,
        ⟨⟨false,5229313⟩,⟨false,5247960⟩⟩, ⟨⟨true,559854⟩,⟨true,556962⟩⟩,
        ⟨⟨false,60345⟩,⟨false,61317⟩⟩, ⟨⟨true,6975⟩,⟨true,6222⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6324643992903⟩,⟨false,6326216291371⟩⟩, [
        ⟨⟨false,6300858414171⟩,⟨false,6302446648373⟩⟩,
        ⟨⟨true,489880673448⟩,⟨true,489412531909⟩⟩,
        ⟨⟨false,47402663072⟩,⟨false,47470186176⟩⟩, ⟨⟨true,4582376689⟩,⟨true,4573407467⟩⟩,
        ⟨⟨false,473767180⟩,⟨false,474916980⟩⟩, ⟨⟨true,48784157⟩,⟨true,48639034⟩⟩,
        ⟨⟨false,5212922⟩,⟨false,5231559⟩⟩, ⟨⟨true,554993⟩,⟨true,552070⟩⟩,
        ⟨⟨false,60140⟩,⟨false,61155⟩⟩, ⟨⟨true,6935⟩,⟨true,6137⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6324643992903⟩,⟨false,6326216291371⟩⟩,
        ⟨⟨true,492175651982⟩,⟨true,491707644693⟩⟩,
        ⟨⟨false,47640427858⟩,⟨false,47708071264⟩⟩, ⟨⟨true,4606814803⟩,⟨true,4597819574⟩⟩,
        ⟨⟨false,476383784⟩,⟨false,477537756⟩⟩, ⟨⟨true,49062040⟩,⟨true,48916326⟩⟩,
        ⟨⟨false,5243259⟩,⟨false,5261998⟩⟩, ⟨⟨true,558288⟩,⟨true,555341⟩⟩,
        ⟨⟨false,60501⟩,⟨false,61523⟩⟩, ⟨⟨true,6978⟩,⟨true,6177⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5397045734734⟩,⟨false,5403548935447⟩⟩, [
        ⟨⟨false,5363874620453⟩,⟨false,5370382503613⟩⟩,
        ⟨⟨true,595953885801⟩,⟨true,594780228688⟩⟩,
        ⟨⟨false,66041763020⟩,⟨false,66222970805⟩⟩, ⟨⟨true,7368641739⟩,⟨true,7342757553⟩⟩,
        ⟨⟨false,817469261⟩,⟨false,820998511⟩⟩, ⟨⟨true,91593798⟩,⟨true,91127164⟩⟩,
        ⟨⟨false,10171376⟩,⟨false,10231773⟩⟩, ⟨⟨true,1144439⟩,⟨true,1136717⟩⟩,
        ⟨⟨false,127180⟩,⟨false,128179⟩⟩, ⟨⟨true,14389⟩,⟨true,14228⟩⟩,
        ⟨⟨false,1573⟩,⟨false,1639⟩⟩, ⟨⟨true,208⟩,⟨true,152⟩⟩], [
        ⟨⟨false,5397045734734⟩,⟨false,5403548935447⟩⟩,
        ⟨⟨true,599644351856⟩,⟨true,598468340067⟩⟩,
        ⟨⟨false,66452363765⟩,⟨false,66634158137⟩⟩, ⟨⟨true,7414515767⟩,⟨true,7388529530⟩⟩,
        ⟨⟨false,822578260⟩,⟨false,826123041⟩⟩, ⟨⟨true,92166984⟩,⟨true,91698138⟩⟩,
        ⟨⟨false,10235266⟩,⟨false,10295963⟩⟩, ⟨⟨true,1151639⟩,⟨true,1143875⟩⟩,
        ⟨⟨false,127981⟩,⟨false,128990⟩⟩, ⟨⟨true,14483⟩,⟨true,14324⟩⟩,
        ⟨⟨false,1584⟩,⟨false,1650⟩⟩, ⟨⟨true,208⟩,⟨true,153⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8805485554533⟩,⟨false,8815589848826⟩⟩, [
        ⟨⟨false,8756384877756⟩,⟨false,8766500140146⟩⟩,
        ⟨⟨true,924395267422⟩,⟨true,922601595782⟩⟩,
        ⟨⟨false,97776235747⟩,⟨false,98044175820⟩⟩, ⟨⟨true,10457154689⟩,⟨true,10420226271⟩⟩,
        ⟨⟨false,1116429373⟩,⟨false,1121291564⟩⟩, ⟨⟨true,120841516⟩,⟨true,120219425⟩⟩,
        ⟨⟨false,13007143⟩,⟨false,13085275⟩⟩, ⟨⟨true,1423311⟩,⟨true,1413576⟩⟩,
        ⟨⟨false,154239⟩,⟨false,155491⟩⟩, ⟨⟨true,17087⟩,⟨true,16857⟩⟩,
        ⟨⟨false,1809⟩,⟨false,1927⟩⟩, ⟨⟨true,260⟩,⟨true,152⟩⟩], [
        ⟨⟨false,8805485554533⟩,⟨false,8815589848826⟩⟩,
        ⟨⟨true,929631233767⟩,⟨true,927834497507⟩⟩,
        ⟨⟨false,98336906028⟩,⟨false,98605631889⟩⟩, ⟨⟨true,10517664592⟩,⟨true,10480601866⟩⟩,
        ⟨⟨false,1122961877⟩,⟨false,1127844016⟩⟩, ⟨⟨true,121554246⟩,⟨true,120929383⟩⟩,
        ⟨⟨false,13084624⟩,⟨false,13163122⟩⟩, ⟨⟨true,1431852⟩,⟨true,1422065⟩⟩,
        ⟨⟨false,155173⟩,⟨false,156436⟩⟩, ⟨⟨true,17195⟩,⟨true,16962⟩⟩,
        ⟨⟨false,1823⟩,⟨false,1939⟩⟩, ⟨⟨true,260⟩,⟨true,154⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10939350521798⟩,⟨false,10951392709771⟩⟩, [
        ⟨⟨false,10883006274320⟩,⟨false,10895064409844⟩⟩,
        ⟨⟨true,1099719648196⟩,⟨true,1097604744655⟩⟩,
        ⟨⟨false,112213536912⟩,⟨false,112521555681⟩⟩,
        ⟨⟨true,11655584544⟩,⟨true,11614196330⟩⟩, ⟨⟨false,1215409527⟩,⟨false,1220738280⟩⟩,
        ⟨⟨true,129113351⟩,⟨true,128444253⟩⟩, ⟨⟨false,13692155⟩,⟨false,13774924⟩⟩,
        ⟨⟨true,1480954⟩,⟨true,1470741⟩⟩, ⟨⟨false,158999⟩,⟨false,160341⟩⟩,
        ⟨⟨true,17518⟩,⟨true,17232⟩⟩, ⟨⟨false,1817⟩,⟨false,1984⟩⟩, ⟨⟨true,292⟩,⟨true,136⟩⟩], [
        ⟨⟨false,10939350521798⟩,⟨false,10951392709771⟩⟩,
        ⟨⟨true,1105554827052⟩,⟨true,1103436696536⟩⟩,
        ⟨⟨false,112823868833⟩,⟨false,113132735355⟩⟩,
        ⟨⟨true,11720230409⟩,⟨true,11678698637⟩⟩, ⟨⟨false,1222285736⟩,⟨false,1227635556⟩⟩,
        ⟨⟨true,129854893⟩,⟨true,129182904⟩⟩, ⟨⟨false,13772035⟩,⟨false,13855188⟩⟩,
        ⟨⟨true,1489698⟩,⟨true,1479431⟩⟩, ⟨⟨false,159951⟩,⟨false,161302⟩⟩,
        ⟨⟨true,17626⟩,⟨true,17339⟩⟩, ⟨⟨false,1831⟩,⟨false,1996⟩⟩, ⟨⟨true,292⟩,⟨true,138⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12263661582554⟩,⟨false,12276710077531⟩⟩, [
        ⟨⟨false,12204253449907⟩,⟨false,12217321109404⟩⟩,
        ⟨⟨true,1189554487684⟩,⟨true,1187275880185⟩⟩,
        ⟨⟨false,118322008659⟩,⟨false,118647823768⟩⟩,
        ⟨⟨true,12074894260⟩,⟨true,12031823929⟩⟩, ⟨⟨false,1244063312⟩,⟨false,1249540208⟩⟩,
        ⟨⟨true,131098592⟩,⟨true,130416960⟩⟩, ⟨⟨false,13828406⟩,⟨false,13912233⟩⟩,
        ⟨⟨true,1490499⟩,⟨true,1480163⟩⟩, ⟨⟨false,159631⟩,⟨false,161027⟩⟩,
        ⟨⟨true,17588⟩,⟨true,17252⟩⟩, ⟨⟨false,1801⟩,⟨false,2016⟩⟩, ⟨⟨true,324⟩,⟨true,120⟩⟩], [
        ⟨⟨false,12263661582554⟩,⟨false,12276710077531⟩⟩,
        ⟨⟨true,1195599154954⟩,⟨true,1193317306750⟩⟩,
        ⟨⟨false,118946712909⟩,⟨false,119273393115⟩⟩,
        ⟨⟨true,12140531969⟩,⟨true,12097315732⟩⟩, ⟨⟨false,1251007874⟩,⟨false,1256506076⟩⟩,
        ⟨⟨true,131844898⟩,⟨true,131160345⟩⟩, ⟨⟨false,13908615⟩,⟨false,13992831⟩⟩,
        ⟨⟨true,1499264⟩,⟨true,1488877⟩⟩, ⟨⟨false,160586⟩,⟨false,161988⟩⟩,
        ⟨⟨true,17697⟩,⟨true,17359⟩⟩, ⟨⟨false,1815⟩,⟨false,2028⟩⟩, ⟨⟨true,324⟩,⟨true,122⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13078412480727⟩,⟨false,13091959322041⟩⟩, [
        ⟨⟨false,13017835344956⟩,⟨false,13031403133772⟩⟩,
        ⟨⟨true,1233051086543⟩,⟨true,1230690296449⟩⟩,
        ⟨⟨false,120652776165⟩,⟨false,120986076022⟩⟩,
        ⟨⟨true,12201336952⟩,⟨true,12157691372⟩⟩, ⟨⟨false,1250898961⟩,⟨false,1256416699⟩⟩,
        ⟨⟨true,131474619⟩,⟨true,130790189⟩⟩, ⟨⟨false,13848872⟩,⟨false,13932918⟩⟩,
        ⟨⟨true,1491665⟩,⟨true,1481271⟩⟩, ⟨⟨false,159669⟩,⟨false,161114⟩⟩,
        ⟨⟨true,17620⟩,⟨true,17236⟩⟩, ⟨⟨false,1785⟩,⟨false,2048⟩⟩, ⟨⟨true,356⟩,⟨true,104⟩⟩], [
        ⟨⟨false,13078412480727⟩,⟨false,13091959322041⟩⟩,
        ⟨⟨true,1239158873023⟩,⟨true,1236794852319⟩⟩,
        ⟨⟨false,121280908878⟩,⟨false,121615078098⟩⟩,
        ⟨⟨true,12267162368⟩,⟨true,12223370380⟩⟩, ⟨⟨false,1257853798⟩,⟨false,1263392882⟩⟩,
        ⟨⟨true,132221496⟩,⟨true,131534141⟩⟩, ⟨⟨false,13929114⟩,⟨false,14013548⟩⟩,
        ⟨⟨true,1500430⟩,⟨true,1489986⟩⟩, ⟨⟨false,160624⟩,⟨false,162075⟩⟩,
        ⟨⟨true,17729⟩,⟨true,17343⟩⟩, ⟨⟨false,1799⟩,⟨false,2060⟩⟩, ⟨⟨true,356⟩,⟨true,106⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13575315295695⟩,⟨false,13589092456150⟩⟩, [
        ⟨⟨false,13514359301158⟩,⟨false,13528158254115⟩⟩,
        ⟨⟨true,1252343467955⟩,⟨true,1249941769351⟩⟩,
        ⟨⟨false,121407893802⟩,⟨false,121744102039⟩⟩,
        ⟨⟨true,12231451215⟩,⟨true,12187636543⟩⟩, ⟨⟨false,1252098711⟩,⟨false,1257625489⟩⟩,
        ⟨⟨true,131523622⟩,⟨true,130838703⟩⟩, ⟨⟨false,13850831⟩,⟨false,13934944⟩⟩,
        ⟨⟨true,1491771⟩,⟨true,1481329⟩⟩, ⟨⟨false,159653⟩,⟨false,161146⟩⟩,
        ⟨⟨true,17652⟩,⟨true,17220⟩⟩, ⟨⟨false,1769⟩,⟨false,2080⟩⟩, ⟨⟨true,388⟩,⟨true,88⟩⟩], [
        ⟨⟨false,13575315295695⟩,⟨false,13589092456150⟩⟩,
        ⟨⟨true,1258466272270⟩,⟨true,1256061349208⟩⟩,
        ⟨⟨false,122036628454⟩,⟨false,122373706937⟩⟩,
        ⟨⟨true,12297301060⟩,⟨true,12253339899⟩⟩, ⟨⟨false,1259054540⟩,⟨false,1264602671⟩⟩,
        ⟨⟨true,132270539⟩,⟨true,131582695⟩⟩, ⟨⟨false,13931074⟩,⟨false,14015575⟩⟩,
        ⟨⟨true,1500536⟩,⟨true,1490044⟩⟩, ⟨⟨false,160608⟩,⟨false,162107⟩⟩,
        ⟨⟨true,17761⟩,⟨true,17327⟩⟩, ⟨⟨false,1783⟩,⟨false,2092⟩⟩, ⟨⟨true,388⟩,⟨true,90⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13875735981109⟩,⟨false,13889607905001⟩⟩, [
        ⟨⟨false,13814689691961⟩,⟨false,13828583726771⟩⟩,
        ⟨⟨true,1259601921554⟩,⟨true,1257179782358⟩⟩,
        ⟨⟨false,121587644510⟩,⟨false,121924833000⟩⟩,
        ⟨⟨true,12236072927⟩,⟨true,12192220608⟩⟩, ⟨⟨false,1252218311⟩,⟨false,1257746444⟩⟩,
        ⟨⟨true,131526868⟩,⟨true,130841867⟩⟩, ⟨⟨false,13850892⟩,⟨false,13935056⟩⟩,
        ⟨⟨true,1491803⟩,⟨true,1481313⟩⟩, ⟨⟨false,159637⟩,⟨false,161178⟩⟩,
        ⟨⟨true,17684⟩,⟨true,17204⟩⟩, ⟨⟨false,1753⟩,⟨false,2112⟩⟩, ⟨⟨true,420⟩,⟨true,72⟩⟩], [
        ⟨⟨false,13875735981109⟩,⟨false,13889607905001⟩⟩,
        ⟨⟨true,1265727026965⟩,⟨true,1263301664787⟩⟩,
        ⟨⟨false,122216439243⟩,⟨false,122554498116⟩⟩,
        ⟨⟨true,12301924379⟩,⟨true,12257925561⟩⟩, ⟨⟨false,1259174182⟩,⟨false,1264723673⟩⟩,
        ⟨⟨true,132273787⟩,⟨true,131585859⟩⟩, ⟨⟨false,13931135⟩,⟨false,14015687⟩⟩,
        ⟨⟨true,1500568⟩,⟨true,1490028⟩⟩, ⟨⟨false,160592⟩,⟨false,162139⟩⟩,
        ⟨⟨true,17793⟩,⟨true,17311⟩⟩, ⟨⟨false,1767⟩,⟨false,2124⟩⟩, ⟨⟨true,420⟩,⟨true,74⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14055788820048⟩,⟨false,14069690890901⟩⟩, [
        ⟨⟨false,13994732970148⟩,⟨false,14008657217238⟩⟩,
        ⟨⟨true,1261294966685⟩,⟨true,1258862375318⟩⟩,
        ⟨⟨false,121606588636⟩,⟨false,121943999752⟩⟩,
        ⟨⟨true,12236311764⟩,⟨true,12192455302⟩⟩, ⟨⟨false,1252221363⟩,⟨false,1257749610⟩⟩,
        ⟨⟨true,131526938⟩,⟨true,130841888⟩⟩, ⟨⟨false,13850876⟩,⟨false,13935088⟩⟩,
        ⟨⟨true,1491835⟩,⟨true,1481297⟩⟩, ⟨⟨false,159621⟩,⟨false,161210⟩⟩,
        ⟨⟨true,17716⟩,⟨true,17188⟩⟩, ⟨⟨false,1737⟩,⟨false,2144⟩⟩, ⟨⟨true,452⟩,⟨true,56⟩⟩], [
        ⟨⟨false,14055788820048⟩,⟨false,14069690890901⟩⟩,
        ⟨⟨true,1267420190489⟩,⟨true,1264984376127⟩⟩,
        ⟨⟨false,122235384917⟩,⟨false,122573666426⟩⟩,
        ⟨⟨true,12302163237⟩,⟨true,12258160275⟩⟩, ⟨⟨false,1259177234⟩,⟨false,1264726839⟩⟩,
        ⟨⟨true,132273857⟩,⟨true,131585880⟩⟩, ⟨⟨false,13931119⟩,⟨false,14015719⟩⟩,
        ⟨⟨true,1500600⟩,⟨true,1490012⟩⟩, ⟨⟨false,160576⟩,⟨false,162171⟩⟩,
        ⟨⟨true,17825⟩,⟨true,17295⟩⟩, ⟨⟨false,1751⟩,⟨false,2156⟩⟩, ⟨⟨true,452⟩,⟨true,58⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14162756305044⟩,⟨false,14176675286920⟩⟩, [
        ⟨⟨false,14101697873657⟩,⟨false,14115639058075⟩⟩,
        ⟨⟨true,1260713379481⟩,⟨true,1258274780256⟩⟩,
        ⟨⟨false,121611688438⟩,⟨false,121949173055⟩⟩,
        ⟨⟨true,12236261473⟩,⟨true,12192403947⟩⟩, ⟨⟨false,1252221875⟩,⟨false,1257750182⟩⟩,
        ⟨⟨true,131526953⟩,⟨true,130841854⟩⟩, ⟨⟨false,13850860⟩,⟨false,13935120⟩⟩,
        ⟨⟨true,1491852⟩,⟨true,1481266⟩⟩, ⟨⟨false,159605⟩,⟨false,161242⟩⟩,
        ⟨⟨true,17733⟩,⟨true,17157⟩⟩, ⟨⟨false,1721⟩,⟨false,2176⟩⟩, ⟨⟨true,469⟩,⟨true,25⟩⟩], [
        ⟨⟨false,14162756305044⟩,⟨false,14176675286920⟩⟩,
        ⟨⟨true,1266838577757⟩,⟨true,1264396755769⟩⟩,
        ⟨⟨false,122240484991⟩,⟨false,122578840002⟩⟩,
        ⟨⟨true,12302112940⟩,⟨true,12258108919⟩⟩, ⟨⟨false,1259177746⟩,⟨false,1264727411⟩⟩,
        ⟨⟨true,132273872⟩,⟨true,131585846⟩⟩, ⟨⟨false,13931103⟩,⟨false,14015751⟩⟩,
        ⟨⟨true,1500617⟩,⟨true,1489981⟩⟩, ⟨⟨false,160560⟩,⟨false,162203⟩⟩,
        ⟨⟨true,17842⟩,⟨true,17264⟩⟩, ⟨⟨false,1735⟩,⟨false,2188⟩⟩, ⟨⟨true,469⟩,⟨true,27⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14225747373093⟩,⟨false,14239686285630⟩⟩, [
        ⟨⟨false,14164675241022⟩,⟨false,14178636424892⟩⟩,
        ⟨⟨true,1259431386410⟩,⟨true,1256988804295⟩⟩,
        ⟨⟨false,121638941931⟩,⟨false,121976577804⟩⟩,
        ⟨⟨true,12235658828⟩,⟨true,12191796327⟩⟩, ⟨⟨false,1252235654⟩,⟨false,1257764147⟩⟩,
        ⟨⟨true,131526653⟩,⟨true,130841500⟩⟩, ⟨⟨false,13850847⟩,⟨false,13935155⟩⟩,
        ⟨⟨true,1491868⟩,⟨true,1481234⟩⟩, ⟨⟨false,159589⟩,⟨false,161274⟩⟩,
        ⟨⟨true,17749⟩,⟨true,17125⟩⟩, ⟨⟨false,1705⟩,⟨false,2208⟩⟩, ⟨⟨true,485⟩,⟨false,7⟩⟩], [
        ⟨⟨false,14225747373093⟩,⟨false,14239686285630⟩⟩,
        ⟨⟨true,1265556281683⟩,⟨true,1263110477602⟩⟩,
        ⟨⟨false,122267745420⟩,⟨false,122606251688⟩⟩,
        ⟨⟨true,12301510132⟩,⟨true,12257501137⟩⟩, ⟨⟨false,1259191528⟩,⟨false,1264741379⟩⟩,
        ⟨⟨true,132273572⟩,⟨true,131585492⟩⟩, ⟨⟨false,13931090⟩,⟨false,14015786⟩⟩,
        ⟨⟨true,1500633⟩,⟨true,1489949⟩⟩, ⟨⟨false,160544⟩,⟨false,162235⟩⟩,
        ⟨⟨true,17858⟩,⟨true,17232⟩⟩, ⟨⟨false,1719⟩,⟨false,2220⟩⟩, ⟨⟨true,485⟩,⟨false,5⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14262519347777⟩,⟨false,14276475883269⟩⟩, [
        ⟨⟨false,14201423819568⟩,⟨false,14215402696322⟩⟩,
        ⟨⟨true,1258132081519⟩,⟨true,1255686741956⟩⟩,
        ⟨⟨false,121685560070⟩,⟨false,122023372989⟩⟩,
        ⟨⟨true,12233961879⟩,⟨true,12190090251⟩⟩, ⟨⟨false,1252298264⟩,⟨false,1257827235⟩⟩,
        ⟨⟨true,131524335⟩,⟨true,130839113⟩⟩, ⟨⟨false,13850913⟩,⟨false,13935270⟩⟩,
        ⟨⟨true,1491884⟩,⟨true,1481202⟩⟩, ⟨⟨false,159573⟩,⟨false,161306⟩⟩,
        ⟨⟨true,17765⟩,⟨true,17093⟩⟩, ⟨⟨false,1689⟩,⟨false,2240⟩⟩, ⟨⟨true,501⟩,⟨false,39⟩⟩], [
        ⟨⟨false,14262519347777⟩,⟨false,14276475883269⟩⟩,
        ⟨⟨true,1264256125216⟩,⟨true,1261807564744⟩⟩,
        ⟨⟨false,122314394994⟩,⟨false,122653078308⟩⟩,
        ⟨⟨true,12299812006⟩,⟨true,12255793887⟩⟩, ⟨⟨false,1259254184⟩,⟨false,1264804512⟩⟩,
        ⟨⟨true,132271253⟩,⟨true,131583103⟩⟩, ⟨⟨false,13931156⟩,⟨false,14015901⟩⟩,
        ⟨⟨true,1500649⟩,⟨true,1489917⟩⟩, ⟨⟨false,160528⟩,⟨false,162267⟩⟩,
        ⟨⟨true,17874⟩,⟨true,17200⟩⟩, ⟨⟨false,1703⟩,⟨false,2252⟩⟩, ⟨⟨true,501⟩,⟨false,37⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14283799058727⟩,⟨false,14297769354373⟩⟩, [
        ⟨⟨false,14222676213954⟩,⟨false,14236668905093⟩⟩,
        ⟨⟨true,1257060171849⟩,⟨true,1254612880777⟩⟩,
        ⟨⟨false,121740018187⟩,⟨false,122078000675⟩⟩,
        ⟨⟨true,12231174843⟩,⟨true,12187291086⟩⟩, ⟨⟨false,1252441911⟩,⟨false,1257971716⟩⟩,
        ⟨⟨true,131516901⟩,⟨true,130831580⟩⟩, ⟨⟨false,13851279⟩,⟨false,13935687⟩⟩,
        ⟨⟨true,1491888⟩,⟨true,1481158⟩⟩, ⟨⟨false,159557⟩,⟨false,161338⟩⟩,
        ⟨⟨true,17781⟩,⟨true,17061⟩⟩, ⟨⟨false,1673⟩,⟨false,2272⟩⟩, ⟨⟨true,517⟩,⟨false,71⟩⟩], [
        ⟨⟨false,14283799058727⟩,⟨false,14297769354373⟩⟩,
        ⟨⟨true,1263182817608⟩,⟨true,1260732306538⟩⟩,
        ⟨⟨false,122368925167⟩,⟨false,122707778090⟩⟩,
        ⟨⟨true,12297021229⟩,⟨true,12252990974⟩⟩, ⟨⟨false,1259398024⟩,⟨false,1264949191⟩⟩,
        ⟨⟨true,132263809⟩,⟨true,131575562⟩⟩, ⟨⟨false,13931523⟩,⟨false,14016318⟩⟩,
        ⟨⟨true,1500653⟩,⟨true,1489873⟩⟩, ⟨⟨false,160512⟩,⟨false,162299⟩⟩,
        ⟨⟨true,17890⟩,⟨true,17168⟩⟩, ⟨⟨false,1687⟩,⟨false,2284⟩⟩, ⟨⟨true,517⟩,⟨false,69⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14296006518078⟩,⟨false,14309986806214⟩⟩, [
        ⟨⟨false,14234857269074⟩,⟨false,14248859988161⟩⟩,
        ⟨⟨true,1256261138954⟩,⟨true,1253812437883⟩⟩,
        ⟨⟨false,121792659339⟩,⟨false,122130789502⟩⟩,
        ⟨⟨true,12227691569⟩,⟨true,12183794407⟩⟩, ⟨⟨false,1252673396⟩,⟨false,1258204356⟩⟩,
        ⟨⟨true,131501472⟩,⟨true,130816015⟩⟩, ⟨⟨false,13852290⟩,⟨false,13936754⟩⟩,
        ⟨⟨true,1491843⟩,⟨true,1481065⟩⟩, ⟨⟨false,159541⟩,⟨false,161370⟩⟩,
        ⟨⟨true,17797⟩,⟨true,17029⟩⟩, ⟨⟨false,1657⟩,⟨false,2304⟩⟩, ⟨⟨true,533⟩,⟨false,103⟩⟩], [
        ⟨⟨false,14296006518078⟩,⟨false,14309986806214⟩⟩,
        ⟨⟨true,1262382037494⟩,⟨true,1259930117017⟩⟩,
        ⟨⟨false,122421682438⟩,⟨false,122760683121⟩⟩,
        ⟨⟨true,12293530202⟩,⟨true,12249486530⟩⟩, ⟨⟨false,1259630027⟩,⟨false,1265182350⟩⟩,
        ⟨⟨true,132248343⟩,⟨true,131559960⟩⟩, ⟨⟨false,13932538⟩,⟨false,14017387⟩⟩,
        ⟨⟨true,1500608⟩,⟨true,1489779⟩⟩, ⟨⟨false,160496⟩,⟨false,162331⟩⟩,
        ⟨⟨true,17906⟩,⟨true,17136⟩⟩, ⟨⟨false,1671⟩,⟨false,2316⟩⟩, ⟨⟨true,533⟩,⟨false,101⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14302948694370⟩,⟨false,14316935890132⟩⟩, [
        ⟨⟨false,14241776695927⟩,⟨false,14255786342315⟩⟩,
        ⟨⟨true,1255701814884⟩,⟨true,1253252100063⟩⟩,
        ⟨⟨false,121838002577⟩,⟨false,122176253935⟩⟩,
        ⟨⟨true,12224005022⟩,⟨true,12180094653⟩⟩, ⟨⟨false,1252973989⟩,⟨false,1258506318⟩⟩,
        ⟨⟨true,131476910⟩,⟨true,130791277⟩⟩, ⟨⟨false,13854284⟩,⟨false,13938807⟩⟩,
        ⟨⟨true,1491700⟩,⟨true,1480872⟩⟩, ⟨⟨false,159530⟩,⟨false,161407⟩⟩,
        ⟨⟨true,17813⟩,⟨true,16997⟩⟩, ⟨⟨false,1641⟩,⟨false,2336⟩⟩, ⟨⟨true,549⟩,⟨false,135⟩⟩], [
        ⟨⟨false,14302948694370⟩,⟨false,14316935890132⟩⟩,
        ⟨⟨true,1261820863755⟩,⟨true,1259367929551⟩⟩,
        ⟨⟨false,122467176500⟩,⟨false,122806298515⟩⟩,
        ⟨⟨true,12289831324⟩,⟨true,12245774421⟩⟩, ⟨⟨false,1259931632⟩,⟨false,1265485328⟩⟩,
        ⟨⟨true,132223700⟩,⟨true,131535139⟩⟩, ⟨⟨false,13934537⟩,⟨false,14019446⟩⟩,
        ⟨⟨true,1500463⟩,⟨true,1489586⟩⟩, ⟨⟨false,160485⟩,⟨false,162368⟩⟩,
        ⟨⟨true,17922⟩,⟨true,17104⟩⟩, ⟨⟨false,1655⟩,⟨false,2348⟩⟩, ⟨⟨true,549⟩,⟨false,133⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14306862297445⟩,⟨false,14320854095750⟩⟩, [
        ⟨⟨false,14245672184800⟩,⟨false,14259686442431⟩⟩,
        ⟨⟨true,1255327266356⟩,⟨true,1252876836643⟩⟩,
        ⟨⟨false,121874089878⟩,⟨false,122212436934⟩⟩,
        ⟨⟨true,12220520904⟩,⟨true,12176598470⟩⟩, ⟨⟨false,1253311063⟩,⟨false,1258844855⟩⟩,
        ⟨⟨true,131444252⟩,⟨true,130758410⟩⟩, ⟨⟨false,13857435⟩,⟨false,13942024⟩⟩,
        ⟨⟨true,1491415⟩,⟨true,1480537⟩⟩, ⟨⟨false,159536⟩,⟨false,161462⟩⟩,
        ⟨⟨true,17829⟩,⟨true,16965⟩⟩, ⟨⟨false,1625⟩,⟨false,2368⟩⟩, ⟨⟨true,565⟩,⟨false,167⟩⟩], [
        ⟨⟨false,14306862297445⟩,⟨false,14320854095750⟩⟩,
        ⟨⟨true,1261444566288⟩,⟨true,1258990916718⟩⟩,
        ⟨⟨false,122503433012⟩,⟨false,122842650906⟩⟩,
        ⟨⟨true,12286330804⟩,⟨true,12242261800⟩⟩, ⟨⟨false,1260270300⟩,⟨false,1265825463⟩⟩,
        ⟨⟨true,132190884⟩,⟨true,131502115⟩⟩, ⟨⟨false,13937703⟩,⟨false,14022679⟩⟩,
        ⟨⟨true,1500177⟩,⟨true,1489249⟩⟩, ⟨⟨false,160491⟩,⟨false,162423⟩⟩,
        ⟨⟨true,17938⟩,⟨true,17072⟩⟩, ⟨⟨false,1639⟩,⟨false,2380⟩⟩, ⟨⟨true,565⟩,⟨false,165⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14309049397750⟩,⟨false,14323044174013⟩⟩, [
        ⟨⟨false,14247845681208⟩,⟨false,14261862918800⟩⟩,
        ⟨⟨true,1255084830462⟩,⟨true,1252633907581⟩⟩,
        ⟨⟨false,121901173732⟩,⟨false,122239594203⟩⟩,
        ⟨⟨true,12217490534⟩,⟨true,12173557705⟩⟩, ⟨⟨false,1253650639⟩,⟨false,1259185877⟩⟩,
        ⟨⟨true,131406159⟩,⟨true,130720084⟩⟩, ⟨⟨false,13861697⟩,⟨false,13946354⟩⟩,
        ⟨⟨true,1490957⟩,⟨true,1480028⟩⟩, ⟨⟨false,159567⟩,⟨false,161541⟩⟩,
        ⟨⟨true,17845⟩,⟨true,16933⟩⟩, ⟨⟨false,1609⟩,⟨false,2400⟩⟩, ⟨⟨true,581⟩,⟨false,199⟩⟩], [
        ⟨⟨false,14309049397750⟩,⟨false,14323044174013⟩⟩,
        ⟨⟨true,1261200608237⟩,⟨true,1258746464681⟩⟩,
        ⟨⟨false,122530687447⟩,⟨false,122869978971⟩⟩,
        ⟨⟨true,12283281288⟩,⟨true,12239201851⟩⟩, ⟨⟨false,1260612030⟩,⟨false,1266168643⟩⟩,
        ⟨⟨true,132152549⟩,⟨true,131463545⟩⟩, ⟨⟨false,13941992⟩,⟨false,14027039⟩⟩,
        ⟨⟨true,1499716⟩,⟨true,1488736⟩⟩, ⟨⟨false,160522⟩,⟨false,162502⟩⟩,
        ⟨⟨true,17954⟩,⟨true,17040⟩⟩, ⟨⟨false,1623⟩,⟨false,2412⟩⟩, ⟨⟨true,581⟩,⟨false,197⟩⟩,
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
        (hz : (⟨⟨true,98170681051⟩,⟨true,88353612946⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,98170681051⟩,⟨true,88353612946⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z51B0
