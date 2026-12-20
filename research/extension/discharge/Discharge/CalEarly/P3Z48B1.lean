import Discharge.CalEarly.P3Z48D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z48B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z48D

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

private def midA : Iv := ⟨⟨false,22532061408611⟩,⟨false,22534098758122⟩⟩
private def halfA : Iv := ⟨⟨false,4010357357367⟩,⟨false,4010420471934⟩⟩
private def midB : Iv := ⟨⟨false,30657236997197⟩,⟨false,30658287229237⟩⟩
private def halfB : Iv := ⟨⟨false,4113767999179⟩,⟨false,4114818231219⟩⟩
private def midDiff : Iv := ⟨⟨true,8125175588588⟩,⟨true,8124188471112⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136757997472⟩,⟨true,4136705549549⟩⟩,
    ⟨⟨false,131978859687⟩,⟨false,131979780065⟩⟩, ⟨⟨false,1172937261⟩,⟨false,1173028048⟩⟩,
    ⟨⟨true,13621580⟩,⟨true,13621459⟩⟩, ⟨⟨true,1041319⟩,⟨true,1041228⟩⟩,
    ⟨⟨false,10949⟩,⟨false,10952⟩⟩, ⟨⟨false,1347⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136704980758⟩,⟨false,4136758602166⟩⟩,
    ⟨⟨false,130774301769⟩,⟨false,130810289740⟩⟩, ⟨⟨false,1436439002⟩,⟨false,1437105641⟩⟩,
    ⟨⟨true,12066954⟩,⟨true,12054639⟩⟩, ⟨⟨true,1271026⟩,⟨true,1269787⟩⟩,
    ⟨⟨false,5125⟩,⟨false,5148⟩⟩, ⟨⟨false,1921⟩,⟨false,1929⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1800710696616⟩,⟨false,1801301065064⟩⟩, [
        ⟨⟨false,1789409498085⟩,⟨false,1790005207315⟩⟩,
        ⟨⟨true,200725325681⟩,⟨true,200566280687⟩⟩,
        ⟨⟨false,22511422290⟩,⟨false,22539859748⟩⟩, ⟨⟨true,2534524686⟩,⟨true,2530112643⟩⟩,
        ⟨⟨false,284749407⟩,⟨false,285385786⟩⟩, ⟨⟨true,32177485⟩,⟨true,32089652⟩⟩,
        ⟨⟨false,3621073⟩,⟨false,3632869⟩⟩, ⟨⟨true,410705⟩,⟨true,409127⟩⟩,
        ⟨⟨false,46273⟩,⟨false,46504⟩⟩, ⟨⟨true,5292⟩,⟨true,5220⟩⟩,
        ⟨⟨false,571⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1800710696616⟩,⟨false,1801301065064⟩⟩,
        ⟨⟨true,201995515127⟩,⟨true,201836459591⟩⟩,
        ⟨⟨false,22654374663⟩,⟨false,22682883504⟩⟩, ⟨⟨true,2550650867⟩,⟨true,2546222707⟩⟩,
        ⟨⟨false,286567334⟩,⟨false,287206453⟩⟩, ⟨⟨true,32383311⟩,⟨true,32295057⟩⟩,
        ⟨⟨false,3644312⟩,⟨false,3656166⟩⟩, ⟨⟨true,413344⟩,⟨true,411762⟩⟩,
        ⟨⟨false,46569⟩,⟨false,46801⟩⟩, ⟨⟨true,5325⟩,⟨true,5254⟩⟩,
        ⟨⟨false,575⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3114446476818⟩,⟨false,3115417724809⟩⟩, [
        ⟨⟨false,3096889327516⟩,⟨false,3097869814583⟩⟩,
        ⟨⟨true,328398913706⟩,⟨true,328134963556⟩⟩,
        ⟨⟨false,34980892550⟩,⟨false,35026334957⟩⟩, ⟨⟨true,3757931766⟩,⟨true,3751176993⟩⟩,
        ⟨⟨false,404535346⟩,⟨false,405469666⟩⟩, ⟨⟨true,43985317⟩,⟨true,43861322⟩⟩,
        ⟨⟨false,4779896⟩,⟨false,4795977⟩⟩, ⟨⟨true,525486⟩,⟨true,523384⟩⟩,
        ⟨⟨false,57539⟩,⟨false,57867⟩⟩, ⟨⟨true,6439⟩,⟨true,6314⟩⟩,
        ⟨⟨false,659⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3114446476818⟩,⟨false,3115417724809⟩⟩,
        ⟨⟨true,330281676225⟩,⟨true,330017756859⟩⟩,
        ⟨⟨false,35183942626⟩,⟨false,35229486556⟩⟩, ⟨⟨true,3779970350⟩,⟨true,3773193069⟩⟩,
        ⟨⟨false,406934686⟩,⟨false,407872718⟩⟩, ⟨⟨true,44248608⟩,⟨true,44124061⟩⟩,
        ⟨⟨false,4808798⟩,⟨false,4824955⟩⟩, ⟨⟨true,528687⟩,⟨true,526579⟩⟩,
        ⟨⟨false,57892⟩,⟨false,58220⟩⟩, ⟨⟨true,6478⟩,⟨true,6352⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4064971373732⟩,⟨false,4066182187936⟩⟩, [
        ⟨⟨false,4044134997142⟩,⟨false,4045357716628⟩⟩,
        ⟨⟨true,407072057307⟩,⟨true,406739230358⟩⟩,
        ⟨⟨false,41520298351⟩,⟨false,41575647200⟩⟩, ⟨⟨true,4304527594⟩,⟨true,4296588265⟩⟩,
        ⟨⟨false,450137509⟩,⟨false,451201699⟩⟩, ⟨⟨true,47820968⟩,⟨true,47683402⟩⟩,
        ⟨⟨false,5100988⟩,⟨false,5118466⟩⟩, ⟨⟨true,552674⟩,⟨true,550407⟩⟩,
        ⟨⟨false,59797⟩,⟨false,60185⟩⟩, ⟨⟨true,6659⟩,⟨true,6483⟩⟩,
        ⟨⟨false,651⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4064971373732⟩,⟨false,4066182187936⟩⟩,
        ⟨⟨true,409228279558⟩,⟨true,408895525571⟩⟩,
        ⟨⟨false,41746216256⟩,⟨false,41801678578⟩⟩, ⟨⟨true,4328485168⟩,⟨true,4320520999⟩⟩,
        ⟨⟨false,452697876⟩,⟨false,453766090⟩⟩, ⟨⟨true,48097853⟩,⟨true,47959704⟩⟩,
        ⟨⟨false,5131030⟩,⟨false,5148594⟩⟩, ⟨⟨true,555973⟩,⟨true,553700⟩⟩,
        ⟨⟨false,60159⟩,⟨false,60546⟩⟩, ⟨⟨true,6698⟩,⟨true,6521⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4747012164184⟩,⟨false,4748369069741⟩⟩, [
        ⟨⟨false,4724577286666⟩,⟨false,4725947804419⟩⟩,
        ⟨⟨true,453609178706⟩,⟨true,453231206282⟩⟩,
        ⟨⟨false,44709001036⟩,⟨false,44769932657⟩⟩, ⟨⟨true,4524606041⟩,⟨true,4516105446⟩⟩,
        ⟨⟨false,465304653⟩,⟨false,466420281⟩⟩, ⟨⟨true,48877118⟩,⟨true,48735055⟩⟩,
        ⟨⟨false,5174146⟩,⟨false,5192029⟩⟩, ⟨⟨true,557834⟩,⟨true,555494⟩⟩,
        ⟨⟨false,60130⟩,⟨false,60571⟩⟩, ⟨⟨true,6708⟩,⟨true,6484⟩⟩,
        ⟨⟨false,635⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4747012164184⟩,⟨false,4748369069741⟩⟩,
        ⟨⟨true,455875417476⟩,⟨true,455497546341⟩⟩,
        ⟨⟨false,44942522339⟩,⟨false,45003571837⟩⟩, ⟨⟨true,4549091586⟩,⟨true,4540565389⟩⟩,
        ⟨⟨false,467901707⟩,⟨false,469021439⟩⟩, ⟨⟨true,49156572⟩,⟨true,49013917⟩⟩,
        ⟨⟨false,5204366⟩,⟨false,5222337⟩⟩, ⟨⟨true,561146⟩,⟨true,558800⟩⟩,
        ⟨⟨false,60493⟩,⟨false,60932⟩⟩, ⟨⟨true,6747⟩,⟨true,6522⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5232354956683⟩,⟨false,5233797479520⟩⟩, [
        ⟨⟨false,5209217750553⟩,⟨false,5210674894915⟩⟩,
        ⟨⟨true,479616157565⟩,⟨true,479208573377⟩⟩,
        ⟨⟨false,46110109111⟩,⟨false,46174040430⟩⟩, ⟨⟨true,4600875946⟩,⟨true,4592133397⟩⟩,
        ⟨⟨false,469454261⟩,⟨false,470587615⟩⟩, ⟨⟨true,49106120⟩,⟨true,48962797⟩⟩,
        ⟨⟨false,5186698⟩,⟨false,5204697⟩⟩, ⟨⟨true,558560⟩,⟨true,556167⟩⟩,
        ⟨⟨false,60145⟩,⟨false,60634⟩⟩, ⟨⟨true,6740⟩,⟨true,6468⟩⟩,
        ⟨⟨false,619⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5232354956683⟩,⟨false,5233797479520⟩⟩,
        ⟨⟨true,481920491997⟩,⟨true,481513023756⟩⟩,
        ⟨⟨false,46345710487⟩,⟨false,46409761153⟩⟩, ⟨⟨true,4625475868⟩,⟨true,4616707504⟩⟩,
        ⟨⟨false,472057615⟩,⟨false,473195091⟩⟩, ⟨⟨true,49385923⟩,⟨true,49242010⟩⟩,
        ⟨⟨false,5216937⟩,⟨false,5235025⟩⟩, ⟨⟨true,561873⟩,⟨true,559474⟩⟩,
        ⟨⟨false,60508⟩,⟨false,60995⟩⟩, ⟨⟨true,6779⟩,⟨true,6506⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5574868858087⟩,⟨false,5576358874274⟩⟩, [
        ⟨⟨false,5551470086576⟩,⟨false,5552975258521⟩⟩,
        ⟨⟨true,492917764719⟩,⟨true,492490680917⟩⟩,
        ⟨⟨false,46631750179⟩,⟨false,46697175270⟩⟩, ⟨⟨true,4621686529⟩,⟨true,4612854297⟩⟩,
        ⟨⟨false,470286159⟩,⟨false,471424421⟩⟩, ⟨⟨true,49140120⟩,⟨true,48996513⟩⟩,
        ⟨⟨false,5188057⟩,⟨false,5206114⟩⟩, ⟨⟨true,558641⟩,⟨true,556199⟩⟩,
        ⟨⟨false,60129⟩,⟨false,60666⟩⟩, ⟨⟨true,6772⟩,⟨true,6452⟩⟩,
        ⟨⟨false,603⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5574868858087⟩,⟨false,5576358874274⟩⟩,
        ⟨⟨true,495232483406⟩,⟨true,494805521216⟩⟩,
        ⟨⟨false,46867768691⟩,⟨false,46933313553⟩⟩, ⟨⟨true,4646303410⟩,⟨true,4637445317⟩⟩,
        ⟨⟨false,472890208⟩,⟨false,474032591⟩⟩, ⟨⟨true,49419950⟩,⟨true,49275758⟩⟩,
        ⟨⟨false,5218296⟩,⟨false,5236443⟩⟩, ⟨⟨true,561954⟩,⟨true,559506⟩⟩,
        ⟨⟨false,60492⟩,⟨false,61027⟩⟩, ⟨⟨true,6811⟩,⟨true,6490⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5814586061484⟩,⟨false,5816100280286⟩⟩, [
        ⟨⟨false,5791116105070⟩,⟨false,5792645711575⟩⟩,
        ⟨⟨true,498669363808⟩,⟨true,498229345188⟩⟩,
        ⟨⟨false,46773543247⟩,⟨false,46839610848⟩⟩, ⟨⟨true,4625313955⟩,⟨true,4616456713⟩⟩,
        ⟨⟨false,470379901⟩,⟨false,471519083⟩⟩, ⟨⟨true,49142662⟩,⟨true,48998983⟩⟩,
        ⟨⟨false,5188100⟩,⟨false,5206205⟩⟩, ⟨⟨true,558673⟩,⟨true,556183⟩⟩,
        ⟨⟨false,60113⟩,⟨false,60698⟩⟩, ⟨⟨true,6804⟩,⟨true,6436⟩⟩,
        ⟨⟨false,587⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5814586061484⟩,⟨false,5816100280286⟩⟩,
        ⟨⟨true,500985889627⟩,⟨true,500545993890⟩⟩,
        ⟨⟨false,47009608823⟩,⟨false,47075796286⟩⟩, ⟨⟨true,4649932092⟩,⟨true,4641048985⟩⟩,
        ⟨⟨false,472983984⟩,⟨false,474127288⟩⟩, ⟨⟨true,49422493⟩,⟨true,49278229⟩⟩,
        ⟨⟨false,5218339⟩,⟨false,5236535⟩⟩, ⟨⟨true,561986⟩,⟨true,559490⟩⟩,
        ⟨⟨false,60476⟩,⟨false,61059⟩⟩, ⟨⟨true,6843⟩,⟨true,6474⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5980970070078⟩,⟨false,5982494823017⟩⟩, [
        ⟨⟨false,5957491745497⟩,⟨false,5959031940746⟩⟩,
        ⟨⟨true,500178284366⟩,⟨true,499729596399⟩⟩,
        ⟨⟨false,46790133664⟩,⟨false,46856382599⟩⟩, ⟨⟨true,4625520369⟩,⟨true,4616659784⟩⟩,
        ⟨⟨false,470382517⟩,⟨false,471521793⟩⟩, ⟨⟨true,49142725⟩,⟨true,48998998⟩⟩,
        ⟨⟨false,5188084⟩,⟨false,5206237⟩⟩, ⟨⟨true,558705⟩,⟨true,556167⟩⟩,
        ⟨⟨false,60097⟩,⟨false,60730⟩⟩, ⟨⟨true,6836⟩,⟨true,6420⟩⟩,
        ⟨⟨false,571⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5980970070078⟩,⟨false,5982494823017⟩⟩,
        ⟨⟨true,502494912561⟩,⟨true,502046347472⟩⟩,
        ⟨⟨false,47026200566⟩,⟨false,47092569372⟩⟩, ⟨⟨true,4650138523⟩,⟨true,4641252073⟩⟩,
        ⟨⟨false,472986600⟩,⟨false,474129999⟩⟩, ⟨⟨true,49422556⟩,⟨true,49278244⟩⟩,
        ⟨⟨false,5218323⟩,⟨false,5236567⟩⟩, ⟨⟨true,562018⟩,⟨true,559474⟩⟩,
        ⟨⟨false,60460⟩,⟨false,61091⟩⟩, ⟨⟨true,6875⟩,⟨true,6458⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6095496904892⟩,⟨false,6097028866967⟩⟩, [
        ⟨⟨false,6072015469503⟩,⟨false,6073562901358⟩⟩,
        ⟨⟨true,499499420860⟩,⟨true,499044836762⟩⟩,
        ⟨⟨false,46796288006⟩,⟨false,46862616245⟩⟩, ⟨⟨true,4625457449⟩,⟨true,4616595660⟩⟩,
        ⟨⟨false,470383188⟩,⟨false,471522525⟩⟩, ⟨⟨true,49142738⟩,⟨true,48998963⟩⟩,
        ⟨⟨false,5188068⟩,⟨false,5206269⟩⟩, ⟨⟨true,558722⟩,⟨true,556136⟩⟩,
        ⟨⟨false,60081⟩,⟨false,60762⟩⟩, ⟨⟨true,6853⟩,⟨true,6389⟩⟩,
        ⟨⟨false,555⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6095496904892⟩,⟨false,6097028866967⟩⟩,
        ⟨⟨true,501816017154⟩,⟨true,501361556211⟩⟩,
        ⟨⟨false,47032355257⟩,⟨false,47098803370⟩⟩, ⟨⟨true,4650075598⟩,⟨true,4641187944⟩⟩,
        ⟨⟨false,472987271⟩,⟨false,474130731⟩⟩, ⟨⟨true,49422569⟩,⟨true,49278209⟩⟩,
        ⟨⟨false,5218307⟩,⟨false,5236599⟩⟩, ⟨⟨true,562035⟩,⟨true,559443⟩⟩,
        ⟨⟨false,60444⟩,⟨false,61123⟩⟩, ⟨⟨true,6892⟩,⟨true,6427⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6173675006758⟩,⟨false,6175215174093⟩⟩, [
        ⟨⟨false,6150175533790⟩,⟨false,6151731248505⟩⟩,
        ⟨⟨true,497858752795⟩,⟨true,497400093829⟩⟩,
        ⟨⟨false,46832199583⟩,⟨false,46898690158⟩⟩, ⟨⟨true,4624641226⟩,⟨true,4615773762⟩⟩,
        ⟨⟨false,470402350⟩,⟨false,471541894⟩⟩, ⟨⟨true,49142297⟩,⟨true,48998471⟩⟩,
        ⟨⟨false,5188058⟩,⟨false,5206307⟩⟩, ⟨⟨true,558738⟩,⟨true,556104⟩⟩,
        ⟨⟨false,60065⟩,⟨false,60794⟩⟩, ⟨⟨true,6869⟩,⟨true,6357⟩⟩,
        ⟨⟨false,539⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6173675006758⟩,⟨false,6175215174093⟩⟩,
        ⟨⟨true,500174938986⟩,⟨true,499716404206⟩⟩,
        ⟨⟨false,47068276470⟩,⟨false,47134886919⟩⟩, ⟨⟨true,4649259143⟩,⟨true,4640365815⟩⟩,
        ⟨⟨false,473006439⟩,⟨false,474150105⟩⟩, ⟨⟨true,49422128⟩,⟨true,49277717⟩⟩,
        ⟨⟨false,5218297⟩,⟨false,5236637⟩⟩, ⟨⟨true,562051⟩,⟨true,559411⟩⟩,
        ⟨⟨false,60428⟩,⟨false,61155⟩⟩, ⟨⟨true,6908⟩,⟨true,6395⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6226599207358⟩,⟨false,6228147169092⟩⟩, [
        ⟨⟨false,6203064624573⟩,⟨false,6204628224049⟩⟩,
        ⟨⟨true,495948370724⟩,⟨true,495486858157⟩⟩,
        ⟨⟨false,46902206738⟩,⟨false,46968892417⟩⟩, ⟨⟨true,4622039531⟩,⟨true,4613161429⟩⟩,
        ⟨⟨false,470500320⟩,⟨false,471640445⟩⟩, ⟨⟨true,49138581⟩,⟨true,48994685⟩⟩,
        ⟨⟨false,5188179⟩,⟨false,5206476⟩⟩, ⟨⟨true,558754⟩,⟨true,556072⟩⟩,
        ⟨⟨false,60049⟩,⟨false,60826⟩⟩, ⟨⟨true,6885⟩,⟨true,6325⟩⟩,
        ⟨⟨false,523⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6226599207358⟩,⟨false,6228147169092⟩⟩,
        ⟨⟨true,498263252113⟩,⟨true,497801865384⟩⟩,
        ⟨⟨false,47138332778⟩,⟨false,47205138322⟩⟩, ⟨⟨true,4646655571⟩,⟨true,4637751604⟩⟩,
        ⟨⟨false,473104482⟩,⟨false,474248730⟩⟩, ⟨⟨true,49418409⟩,⟨true,49273927⟩⟩,
        ⟨⟨false,5218418⟩,⟨false,5236806⟩⟩, ⟨⟨true,562067⟩,⟨true,559379⟩⟩,
        ⟨⟨false,60412⟩,⟨false,61187⟩⟩, ⟨⟨true,6924⟩,⟨true,6363⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6262130811329⟩,⟨false,6263685520636⟩⟩, [
        ⟨⟨false,6238549048336⟩,⟨false,6240119478858⟩⟩,
        ⟨⟨true,494127478642⟩,⟨true,493663944888⟩⟩,
        ⟨⟨false,46996322386⟩,⟨false,47063201940⟩⟩, ⟨⟨true,4617139941⟩,⟨true,4608247364⟩⟩,
        ⟨⟨false,470757168⟩,⟨false,471898322⟩⟩, ⟨⟨true,49125046⟩,⟨true,48981036⟩⟩,
        ⟨⟨false,5188876⟩,⟨false,5207225⟩⟩, ⟨⟨true,558739⟩,⟨true,556009⟩⟩,
        ⟨⟨false,60033⟩,⟨false,60858⟩⟩, ⟨⟨true,6901⟩,⟨true,6293⟩⟩,
        ⟨⟨false,507⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6262130811329⟩,⟨false,6263685520636⟩⟩,
        ⟨⟨true,496439903968⟩,⟨true,495976497957⟩⟩,
        ⟨⟨false,47232577194⟩,⟨false,47299576617⟩⟩, ⟨⟨true,4641749180⟩,⟨true,4632830733⟩⟩,
        ⟨⟨false,473361690⟩,⟨false,474506969⟩⟩, ⟨⟨true,49404855⟩,⟨true,49260262⟩⟩,
        ⟨⟨false,5219115⟩,⟨false,5237555⟩⟩, ⟨⟨true,562052⟩,⟨true,559316⟩⟩,
        ⟨⟨false,60396⟩,⟨false,61219⟩⟩, ⟨⟨true,6940⟩,⟨true,6331⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6285788190944⟩,⟨false,6287348408697⟩⟩, [
        ⟨⟨false,6262153754783⟩,⟨false,6263729762033⟩⟩,
        ⟨⟨true,492556005288⟩,⟨true,492091027657⟩⟩,
        ⟨⟨false,47101393615⟩,⟨false,47168448381⟩⟩, ⟨⟨true,4610084174⟩,⟨true,4601174788⟩⟩,
        ⟨⟨false,471232999⟩,⟨false,472375653⟩⟩, ⟨⟨true,49092843⟩,⟨true,48948662⟩⟩,
        ⟨⟨false,5191044⟩,⟨false,5209452⟩⟩, ⟨⟨true,558612⟩,⟨true,555834⟩⟩,
        ⟨⟨false,60019⟩,⟨false,60892⟩⟩, ⟨⟨true,6917⟩,⟨true,6261⟩⟩,
        ⟨⟨false,491⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6285788190944⟩,⟨false,6287348408697⟩⟩,
        ⟨⟨true,494864893589⟩,⟨true,494400045504⟩⟩,
        ⟨⟨false,47337886967⟩,⟨false,47405061647⟩⟩, ⟨⟨true,4634677259⟩,⟨true,4625741984⟩⟩,
        ⟨⟨false,473838620⟩,⟨false,474985399⟩⟩, ⟨⟨true,49372579⟩,⟨true,49227818⟩⟩,
        ⟨⟨false,5221289⟩,⟨false,5239783⟩⟩, ⟨⟨true,561925⟩,⟨true,559141⟩⟩,
        ⟨⟨false,60382⟩,⟨false,61253⟩⟩, ⟨⟨true,6956⟩,⟨true,6299⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6301409225171⟩,⟨false,6302973755760⟩⟩, [
        ⟨⟨false,6277722276775⟩,⟨false,6279302648205⟩⟩,
        ⟨⟨true,491280983083⟩,⟨true,490814958761⟩⟩,
        ⟨⟨false,47206113263⟩,⟨false,47273317868⟩⟩, ⟨⟨true,4601458446⟩,⟨true,4592531576⟩⟩,
        ⟨⟨false,471945541⟩,⟨false,473090073⟩⟩, ⟨⟨true,49033836⟩,⟨true,48889420⟩⟩,
        ⟨⟨false,5195925⟩,⟨false,5214398⟩⟩, ⟨⟨true,558226⟩,⟨true,555398⟩⟩,
        ⟨⟨false,60029⟩,⟨false,60951⟩⟩, ⟨⟨true,6933⟩,⟨true,6229⟩⟩,
        ⟨⟨false,475⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6301409225171⟩,⟨false,6302973755760⟩⟩,
        ⟨⟨true,493585545916⟩,⟨true,493119652816⟩⟩,
        ⟨⟨false,47442963929⟩,⟨false,47510288526⟩⟩, ⟨⟨true,4626021925⟩,⟨true,4617069148⟩⟩,
        ⟨⟨false,474553620⟩,⟨false,475702279⟩⟩, ⟨⟨true,49313367⟩,⟨true,49168372⟩⟩,
        ⟨⟨false,5226186⟩,⟨false,5244744⟩⟩, ⟨⟨true,561537⟩,⟨true,558705⟩⟩,
        ⟨⟨false,60392⟩,⟨false,61312⟩⟩, ⟨⟨true,6972⟩,⟨true,6267⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6311638485873⟩,⟨false,6313206286267⟩⟩, [
        ⟨⟨false,6287903099085⟩,⟨false,6289486776328⟩⟩,
        ⟨⟨true,490290565039⟩,⟨true,489823768316⟩⟩,
        ⟨⟨false,47302660852⟩,⟨false,47369989007⟩⟩, ⟨⟨true,4592027414⟩,⟨true,4583083652⟩⟩,
        ⟨⟨false,472868694⟩,⟨false,474015349⟩⟩, ⟨⟨true,48943307⟩,⟨true,48798596⟩⟩,
        ⟨⟨false,5204800⟩,⟨false,5223351⟩⟩, ⟨⟨true,557373⟩,⟨true,554496⟩⟩,
        ⟨⟨false,60091⟩,⟨false,61062⟩⟩, ⟨⟨true,6949⟩,⟨true,6197⟩⟩,
        ⟨⟨false,459⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6311638485873⟩,⟨false,6313206286267⟩⟩,
        ⟨⟨true,492590396168⟩,⟨true,492123731892⟩⟩,
        ⟨⟨false,47539974677⟩,⟨false,47607422955⟩⟩, ⟨⟨true,4616545461⟩,⟨true,4607575757⟩⟩,
        ⟨⟨false,475481237⟩,⟨false,476632027⟩⟩, ⟨⟨true,49222399⟩,⟨true,49077107⟩⟩,
        ⟨⟨false,5235106⟩,⟨false,5253742⟩⟩, ⟨⟨true,560682⟩,⟨true,557798⟩⟩,
        ⟨⟨false,60455⟩,⟨false,61423⟩⟩, ⟨⟨true,6988⟩,⟨true,6235⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6318281574214⟩,⟨false,6319851789522⟩⟩, [
        ⟨⟨false,6294504008916⟩,⟨false,6296090124689⟩⟩,
        ⟨⟨true,489546443696⟩,⟨true,489079079499⟩⟩,
        ⟨⟨false,47386674876⟩,⟨false,47454102147⟩⟩, ⟨⟨true,4582527334⟩,⟨true,4573568106⟩⟩,
        ⟨⟨false,473944595⟩,⟨false,475093505⟩⟩, ⟨⟨true,48821288⟩,⟨true,48676230⟩⟩,
        ⟨⟨false,5218640⟩,⟨false,5237281⟩⟩, ⟨⟨true,555819⟩,⟨true,552891⟩⟩,
        ⟨⟨false,60247⟩,⟨false,61266⟩⟩, ⟨⟨true,6953⟩,⟨true,6152⟩⟩,
        ⟨⟨false,443⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6318281574214⟩,⟨false,6319851789522⟩⟩,
        ⟨⟨true,491841505271⟩,⟨true,491374274206⟩⟩,
        ⟨⟨false,47624528867⟩,⟨false,47692076438⟩⟩, ⟨⟨true,4606984112⟩,⟨true,4597998893⟩⟩,
        ⟨⟨false,476564095⟩,⟨false,477717154⟩⟩, ⟨⟨true,49099588⟩,⟨true,48953947⟩⟩,
        ⟨⟨false,5249036⟩,⟨false,5267762⟩⟩, ⟨⟨true,559119⟩,⟨true,556178⟩⟩,
        ⟨⟨false,60611⟩,⟨false,61628⟩⟩, ⟨⟨true,6991⟩,⟨true,6190⟩⟩,
        ⟨⟨false,447⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5417101989150⟩,⟨false,5423630547146⟩⟩, [
        ⟨⟨false,5383744883537⟩,⟨false,5390278320506⟩⟩,
        ⟨⟨true,598726350468⟩,⟨true,597545411563⟩⟩,
        ⟨⟨false,66411308413⟩,⟨false,66593918363⟩⟩, ⟨⟨true,7416926618⟩,⟨true,7390809185⟩⟩,
        ⟨⟨false,823595718⟩,⟨false,827160842⟩⟩, ⟨⟨true,92368762⟩,⟨true,91896881⟩⟩,
        ⟨⟨false,10266990⟩,⟨false,10328132⟩⟩, ⟨⟨true,1156320⟩,⟨true,1148487⟩⟩,
        ⟨⟨false,128618⟩,⟨false,129634⟩⟩, ⟨⟨true,14570⟩,⟨true,14404⟩⟩,
        ⟨⟨false,1594⟩,⟨false,1662⟩⟩, ⟨⟨true,212⟩,⟨true,155⟩⟩], [
        ⟨⟨false,5417101989150⟩,⟨false,5423630547146⟩⟩,
        ⟨⟨true,602441000811⟩,⟨true,601257700375⟩⟩,
        ⟨⟨false,66824991074⟩,⟨false,67008192210⟩⟩, ⟨⟨true,7463188802⟩,⟨true,7436968305⟩⟩,
        ⟨⟨false,828752803⟩,⟨false,832333639⟩⟩, ⟨⟨true,92947896⟩,⟨true,92473773⟩⟩,
        ⟨⟨false,10331608⟩,⟨false,10393052⟩⟩, ⟨⟨true,1163607⟩,⟨true,1155734⟩⟩,
        ⟨⟨false,129433⟩,⟨false,130452⟩⟩, ⟨⟨true,14660⟩,⟨true,14495⟩⟩,
        ⟨⟨false,1603⟩,⟨false,1668⟩⟩, ⟨⟨true,212⟩,⟨true,155⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8836775029353⟩,⟨false,8846917288909⟩⟩, [
        ⟨⟨false,8787407564915⟩,⟨false,8797561117781⟩⟩,
        ⟨⟨true,928539549075⟩,⟨true,926734841894⟩⟩,
        ⟨⟨false,98306402618⟩,⟨false,98576401785⟩⟩, ⟨⟨true,10523853732⟩,⟨true,10486594971⟩⟩,
        ⟨⟨false,1124602172⟩,⟨false,1129513398⟩⟩, ⟨⟨true,121843347⟩,⟨true,121214316⟩⟩,
        ⟨⟨false,13127252⟩,⟨false,13206335⟩⟩, ⟨⟨true,1437865⟩,⟨true,1427986⟩⟩,
        ⟨⟨false,155960⟩,⟨false,157233⟩⟩, ⟨⟨true,17300⟩,⟨true,17062⟩⟩,
        ⟨⟨false,1833⟩,⟨false,1954⟩⟩, ⟨⟨true,264⟩,⟨true,156⟩⟩], [
        ⟨⟨false,8836775029353⟩,⟨false,8846917288909⟩⟩,
        ⟨⟨true,933808910780⟩,⟨true,932001132160⟩⟩,
        ⟨⟨false,98871183629⟩,⟨false,99141974634⟩⟩, ⟨⟨true,10584865291⟩,⟨true,10547470894⟩⟩,
        ⟨⟨false,1131195072⟩,⟨false,1136126485⟩⟩, ⟨⟨true,122563363⟩,⟨true,121931517⟩⟩,
        ⟨⟨false,13205600⟩,⟨false,13285061⟩⟩, ⟨⟨true,1446503⟩,⟨true,1436580⟩⟩,
        ⟨⟨false,156906⟩,⟨false,158184⟩⟩, ⟨⟨true,17403⟩,⟨true,17165⟩⟩,
        ⟨⟨false,1843⟩,⟨false,1962⟩⟩, ⟨⟨true,264⟩,⟨true,156⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10976728105735⟩,⟨false,10988814244183⟩⟩, [
        ⟨⟨false,10920084677756⟩,⟨false,10932187164549⟩⟩,
        ⟨⟨true,1104505097560⟩,⟨true,1102377243442⟩⟩,
        ⟨⟨false,112808113683⟩,⟨false,113118489306⟩⟩,
        ⟨⟨true,11728617692⟩,⟨true,11686860987⟩⟩, ⟨⟨false,1224184921⟩,⟨false,1229567159⟩⟩,
        ⟨⟨true,130172471⟩,⟨true,129495947⟩⟩, ⟨⟨false,13817556⟩,⟨false,13901333⟩⟩,
        ⟨⟨true,1496002⟩,⟨true,1485639⟩⟩, ⟨⟨false,160768⟩,⟨false,162128⟩⟩,
        ⟨⟨true,17735⟩,⟨true,17442⟩⟩, ⟨⟨false,1841⟩,⟨false,2012⟩⟩, ⟨⟨true,296⟩,⟨true,140⟩⟩], [
        ⟨⟨false,10976728105735⟩,⟨false,10988814244183⟩⟩,
        ⟨⟨true,1110376835851⟩,⟨true,1108245749083⟩⟩,
        ⟨⟨false,113422859200⟩,⟨false,113734089041⟩⟩,
        ⟨⟨true,11793793841⟩,⟨true,11751892168⟩⟩, ⟨⟨false,1231124187⟩,⟨false,1236527744⟩⟩,
        ⟨⟨true,130921551⟩,⟨true,130242085⟩⟩, ⟨⟨false,13898325⟩,⟨false,13982495⟩⟩,
        ⟨⟨true,1504846⟩,⟨true,1494436⟩⟩, ⟨⟨false,161727⟩,⟨false,163095⟩⟩,
        ⟨⟨true,17838⟩,⟨true,17547⟩⟩, ⟨⟨false,1851⟩,⟨false,2020⟩⟩, ⟨⟨true,296⟩,⟨true,140⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12304202060780⟩,⟨false,12317297189004⟩⟩, [
        ⟨⟨false,12244483168280⟩,⟨false,12257597902249⟩⟩,
        ⟨⟨true,1194616545405⟩,⟨true,1192324013861⟩⟩,
        ⟨⟨false,118939601616⟩,⟨false,119267903325⟩⟩,
        ⟨⟨true,12149806895⟩,⟨true,12106354172⟩⟩, ⟨⟨false,1252986880⟩,⟨false,1258518610⟩⟩,
        ⟨⟨true,132169437⟩,⟨true,131480254⟩⟩, ⟨⟨false,13954703⟩,⟨false,14039552⟩⟩,
        ⟨⟨true,1505616⟩,⟨true,1495132⟩⟩, ⟨⟨false,161406⟩,⟨false,162822⟩⟩,
        ⟨⟨true,17806⟩,⟨true,17462⟩⟩, ⟨⟨false,1825⟩,⟨false,2044⟩⟩, ⟨⟨true,328⟩,⟨true,124⟩⟩], [
        ⟨⟨false,12304202060780⟩,⟨false,12317297189004⟩⟩,
        ⟨⟨true,1200698709432⟩,⟨true,1198402932315⟩⟩,
        ⟨⟨false,119568793949⟩,⟨false,119897967322⟩⟩,
        ⟨⟨true,12215980739⟩,⟨true,12172380679⟩⟩, ⟨⟨false,1259994949⟩,⟨false,1265548246⟩⟩,
        ⟨⟨true,132923311⟩,⟨true,132231165⟩⟩, ⟨⟨false,14035805⟩,⟨false,14121047⟩⟩,
        ⟨⟨true,1514484⟩,⟨true,1503952⟩⟩, ⟨⟨false,162365⟩,⟨false,163789⟩⟩,
        ⟨⟨true,17909⟩,⟨true,17567⟩⟩, ⟨⟨false,1835⟩,⟨false,2052⟩⟩, ⟨⟨true,328⟩,⟨true,124⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13120502178182⟩,⟨false,13134096769863⟩⟩, [
        ⟨⟨false,13059610848556⟩,⟨false,13073226848445⟩⟩,
        ⟨⟨true,1238218126873⟩,⟨true,1235842916390⟩⟩,
        ⟨⟨false,121277184066⟩,⟨false,121613023949⟩⟩,
        ⟨⟨true,12276688469⟩,⟨true,12232655973⟩⟩, ⟨⟨false,1259849784⟩,⟨false,1265422699⟩⟩,
        ⟨⟨true,132547180⟩,⟨true,131855176⟩⟩, ⟨⟨false,13975276⟩,⟨false,14060340⟩⟩,
        ⟨⟨true,1506785⟩,⟨true,1496245⟩⟩, ⟨⟨false,161444⟩,⟨false,162909⟩⟩,
        ⟨⟨true,17838⟩,⟨true,17446⟩⟩, ⟨⟨false,1809⟩,⟨false,2076⟩⟩, ⟨⟨true,360⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13120502178182⟩,⟨false,13134096769863⟩⟩,
        ⟨⟨true,1244363628443⟩,⟨true,1241985182857⟩⟩,
        ⟨⟨false,121909818580⟩,⟨false,122246534412⟩⟩,
        ⟨⟨true,12343050873⟩,⟨true,12298870529⟩⟩, ⟨⟨false,1266868181⟩,⟨false,1272462705⟩⟩,
        ⟨⟨true,133301627⟩,⟨true,132606656⟩⟩, ⟨⟨false,14056409⟩,⟨false,14141870⟩⟩,
        ⟨⟨true,1515655⟩,⟨true,1505067⟩⟩, ⟨⟨false,162403⟩,⟨false,163876⟩⟩,
        ⟨⟨true,17941⟩,⟨true,17551⟩⟩, ⟨⟨false,1819⟩,⟨false,2084⟩⟩, ⟨⟨true,360⟩,⟨true,108⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13618096939195⟩,⟨false,13631922272881⟩⟩, [
        ⟨⟨false,13556826066122⟩,⟨false,13570673661210⟩⟩,
        ⟨⟨true,1257541120954⟩,⟨true,1255124745866⟩⟩,
        ⟨⟨false,122033652184⟩,⟨false,122372420481⟩⟩,
        ⟨⟨true,12306864569⟩,⟨true,12262661759⟩⟩, ⟨⟨false,1261052270⟩,⟨false,1266634292⟩⟩,
        ⟨⟨true,132596311⟩,⟨true,131903812⟩⟩, ⟨⟨false,13977239⟩,⟨false,14062372⟩⟩,
        ⟨⟨true,1506891⟩,⟨true,1496303⟩⟩, ⟨⟨false,161428⟩,⟨false,162941⟩⟩,
        ⟨⟨true,17870⟩,⟨true,17430⟩⟩, ⟨⟨false,1793⟩,⟨false,2108⟩⟩, ⟨⟨true,392⟩,⟨true,92⟩⟩], [
        ⟨⟨false,13618096939195⟩,⟨false,13631922272881⟩⟩,
        ⟨⟨true,1263701670925⟩,⟨true,1261282067008⟩⟩,
        ⟨⟨false,122666890020⟩,⟨false,123006535159⟩⟩,
        ⟨⟨true,12373251466⟩,⟨true,12328900725⟩⟩, ⟨⟨false,1268071661⟩,⟨false,1273675301⟩⟩,
        ⟨⟨true,133350798⟩,⟨true,132655333⟩⟩, ⟨⟨false,14058375⟩,⟨false,14143903⟩⟩,
        ⟨⟨true,1515761⟩,⟨true,1505125⟩⟩, ⟨⟨false,162387⟩,⟨false,163908⟩⟩,
        ⟨⟨true,17973⟩,⟨true,17535⟩⟩, ⟨⟨false,1803⟩,⟨false,2116⟩⟩, ⟨⟨true,392⟩,⟨true,92⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13918776445526⟩,⟨false,13932696685378⟩⟩, [
        ⟨⟨false,13857415283647⟩,⟨false,13871358105983⟩⟩,
        ⟨⟨true,1264802073285⟩,⟨true,1262365122831⟩⟩,
        ⟨⟨false,122213385570⟩,⟨false,122553140250⟩⟩,
        ⟨⟨true,12311484520⟩,⟨true,12267243845⟩⟩, ⟨⟨false,1261171782⟩,⟨false,1266755174⟩⟩,
        ⟨⟨true,132599555⟩,⟨true,131906972⟩⟩, ⟨⟨false,13977300⟩,⟨false,14062483⟩⟩,
        ⟨⟨true,1506923⟩,⟨true,1496287⟩⟩, ⟨⟨false,161412⟩,⟨false,162973⟩⟩,
        ⟨⟨true,17902⟩,⟨true,17414⟩⟩, ⟨⟨false,1777⟩,⟨false,2140⟩⟩, ⟨⟨true,424⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13918776445526⟩,⟨false,13932696685378⟩⟩,
        ⟨⟨true,1270964923400⟩,⟨true,1268524745622⟩⟩,
        ⟨⟨false,122846683444⟩,⟨false,123187315107⟩⟩,
        ⟨⟨true,12377873024⟩,⟨true,12333484407⟩⟩, ⟨⟨false,1268191217⟩,⟨false,1273796224⟩⟩,
        ⟨⟨true,133354044⟩,⟨true,132658496⟩⟩, ⟨⟨false,14058436⟩,⟨false,14144014⟩⟩,
        ⟨⟨true,1515793⟩,⟨true,1505109⟩⟩, ⟨⟨false,162371⟩,⟨false,163940⟩⟩,
        ⟨⟨true,18005⟩,⟨true,17519⟩⟩, ⟨⟨false,1787⟩,⟨false,2148⟩⟩, ⟨⟨true,424⟩,⟨true,76⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14098884836232⟩,⟨false,14112835268609⟩⟩, [
        ⟨⟨false,14037514161588⟩,⟨false,14051487242089⟩⟩,
        ⟨⟨true,1266489746130⟩,⟨true,1264042270918⟩⟩,
        ⟨⟨false,122232233035⟩,⟨false,122572211109⟩⟩,
        ⟨⟨true,12311721791⟩,⟨true,12267476964⟩⟩, ⟨⟨false,1261174811⟩,⟨false,1266758314⟩⟩,
        ⟨⟨true,132599624⟩,⟨true,131906993⟩⟩, ⟨⟨false,13977284⟩,⟨false,14062515⟩⟩,
        ⟨⟨true,1506955⟩,⟨true,1496271⟩⟩, ⟨⟨false,161396⟩,⟨false,163005⟩⟩,
        ⟨⟨true,17934⟩,⟨true,17398⟩⟩, ⟨⟨false,1761⟩,⟨false,2172⟩⟩, ⟨⟨true,456⟩,⟨true,60⟩⟩], [
        ⟨⟨false,14098884836232⟩,⟨false,14112835268609⟩⟩,
        ⟨⟨true,1272652713854⟩,⟨true,1270202011304⟩⟩,
        ⟨⟨false,122865532444⟩,⟨false,123206387512⟩⟩,
        ⟨⟨true,12378110315⟩,⟨true,12333717548⟩⟩, ⟨⟨false,1268194246⟩,⟨false,1273799364⟩⟩,
        ⟨⟨true,133354113⟩,⟨true,132658517⟩⟩, ⟨⟨false,14058420⟩,⟨false,14144046⟩⟩,
        ⟨⟨true,1515825⟩,⟨true,1505093⟩⟩, ⟨⟨false,162355⟩,⟨false,163972⟩⟩,
        ⟨⟨true,18037⟩,⟨true,17503⟩⟩, ⟨⟨false,1771⟩,⟨false,2180⟩⟩, ⟨⟨true,456⟩,⟨true,60⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14205823820996⟩,⟨false,14219791181046⟩⟩, [
        ⟨⟨false,14144450531322⟩,⟨false,14158440566289⟩⟩,
        ⟨⟨true,1265902629680⟩,⟨true,1263449106839⟩⟩,
        ⟨⟨false,122237398967⟩,⟨false,122577451470⟩⟩,
        ⟨⟨true,12311670599⟩,⟨true,12267424692⟩⟩, ⟨⟨false,1261175338⟩,⟨false,1266758900⟩⟩,
        ⟨⟨true,132599638⟩,⟨true,131906958⟩⟩, ⟨⟨false,13977268⟩,⟨false,14062547⟩⟩,
        ⟨⟨true,1506972⟩,⟨true,1496240⟩⟩, ⟨⟨false,161380⟩,⟨false,163037⟩⟩,
        ⟨⟨true,17951⟩,⟨true,17367⟩⟩, ⟨⟨false,1745⟩,⟨false,2204⟩⟩, ⟨⟨true,473⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14205823820996⟩,⟨false,14219791181046⟩⟩,
        ⟨⟨true,1272065571420⟩,⟨true,1269608821472⟩⟩,
        ⟨⟨false,122870698652⟩,⟨false,123211628151⟩⟩,
        ⟨⟨true,12378059121⟩,⟨true,12333665270⟩⟩, ⟨⟨false,1268194773⟩,⟨false,1273799950⟩⟩,
        ⟨⟨true,133354127⟩,⟨true,132658482⟩⟩, ⟨⟨false,14058404⟩,⟨false,14144078⟩⟩,
        ⟨⟨true,1515842⟩,⟨true,1505062⟩⟩, ⟨⟨false,162339⟩,⟨false,164004⟩⟩,
        ⟨⟨true,18054⟩,⟨true,17472⟩⟩, ⟨⟨false,1755⟩,⟨false,2212⟩⟩, ⟨⟨true,473⟩,⟨true,29⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14268760505281⟩,⟨false,14282747793104⟩⟩, [
        ⟨⟨false,14207373429748⟩,⟨false,14221383461963⟩⟩,
        ⟨⟨true,1264617103424⟩,⟨true,1262159576199⟩⟩,
        ⟨⟨false,122264821379⟩,⟨false,122605026556⟩⟩,
        ⟨⟨true,12311062230⟩,⟨true,12266811290⟩⟩, ⟨⟨false,1261189290⟩,⟨false,1266773039⟩⟩,
        ⟨⟨true,132599332⟩,⟨true,131906601⟩⟩, ⟨⟨false,13977255⟩,⟨false,14062582⟩⟩,
        ⟨⟨true,1506988⟩,⟨true,1496208⟩⟩, ⟨⟨false,161364⟩,⟨false,163069⟩⟩,
        ⟨⟨true,17967⟩,⟨true,17335⟩⟩, ⟨⟨false,1729⟩,⟨false,2236⟩⟩, ⟨⟨true,489⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14268760505281⟩,⟨false,14282747793104⟩⟩,
        ⟨⟨true,1270779739280⟩,⟨true,1268318985756⟩⟩,
        ⟨⟨false,122898128087⟩,⟨false,123239210263⟩⟩,
        ⟨⟨true,12377450585⟩,⟨true,12333051701⟩⟩, ⟨⟨false,1268208730⟩,⟨false,1273814096⟩⟩,
        ⟨⟨true,133353821⟩,⟨true,132658125⟩⟩, ⟨⟨false,14058391⟩,⟨false,14144113⟩⟩,
        ⟨⟨true,1515858⟩,⟨true,1505030⟩⟩, ⟨⟨false,162323⟩,⟨false,164036⟩⟩,
        ⟨⟨true,18070⟩,⟨true,17440⟩⟩, ⟨⟨false,1739⟩,⟨false,2244⟩⟩, ⟨⟨true,489⟩,⟨false,3⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14305477977573⟩,⟨false,14319482871912⟩⟩, [
        ⟨⟨false,14244067416080⟩,⟨false,14258095125298⟩⟩,
        ⟨⟨true,1263316258399⟩,⟨true,1260855962665⟩⟩,
        ⟨⟨false,122311617833⟩,⟨false,122652001314⟩⟩,
        ⟨⟨true,12309354361⟩,⟨true,12265094205⟩⟩, ⟨⟨false,1261252466⟩,⟨false,1266836699⟩⟩,
        ⟨⟨true,132596986⟩,⟨true,131904187⟩⟩, ⟨⟨false,13977322⟩,⟨false,14062697⟩⟩,
        ⟨⟨true,1507004⟩,⟨true,1496176⟩⟩, ⟨⟨false,161348⟩,⟨false,163101⟩⟩,
        ⟨⟨true,17983⟩,⟨true,17303⟩⟩, ⟨⟨false,1713⟩,⟨false,2268⟩⟩, ⟨⟨true,505⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14305477977573⟩,⟨false,14319482871912⟩⟩,
        ⟨⟨true,1269478037185⟩,⟨true,1267014516223⟩⟩,
        ⟨⟨false,122944956257⟩,⟨false,123286216741⟩⟩,
        ⟨⟨true,12375741527⟩,⟨true,12331333424⟩⟩, ⟨⟨false,1268271953⟩,⟨false,1273877801⟩⟩,
        ⟨⟨true,133351474⟩,⟨true,132655708⟩⟩, ⟨⟨false,14058458⟩,⟨false,14144228⟩⟩,
        ⟨⟨true,1515874⟩,⟨true,1504998⟩⟩, ⟨⟨false,162307⟩,⟨false,164068⟩⟩,
        ⟨⟨true,18086⟩,⟨true,17408⟩⟩, ⟨⟨false,1723⟩,⟨false,2276⟩⟩, ⟨⟨true,505⟩,⟨false,35⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14326712515039⟩,⟨false,14340731146821⟩⟩, [
        ⟨⟨false,14265274570121⟩,⟨false,14279316071395⟩⟩,
        ⟨⟨true,1262244179847⟩,⟨true,1259781927389⟩⟩,
        ⟨⟨false,122366208579⟩,⟨false,122706762548⟩⟩,
        ⟨⟨true,12306554211⟩,⟨true,12262281828⟩⟩, ⟨⟨false,1261397114⟩,⟨false,1266982189⟩⟩,
        ⟨⟨true,132589483⟩,⟨true,131896584⟩⟩, ⟨⟨false,13977692⟩,⟨false,14063118⟩⟩,
        ⟨⟨true,1507008⟩,⟨true,1496132⟩⟩, ⟨⟨false,161332⟩,⟨false,163133⟩⟩,
        ⟨⟨true,17999⟩,⟨true,17271⟩⟩, ⟨⟨false,1697⟩,⟨false,2300⟩⟩, ⟨⟨true,521⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14326712515039⟩,⟨false,14340731146821⟩⟩,
        ⟨⟨true,1268404554093⟩,⟨true,1265939077342⟩⟩,
        ⟨⟨false,122999619571⟩,⟨false,123341050575⟩⟩,
        ⟨⟨true,12372937601⟩,⟨true,12328517268⟩⟩, ⟨⟨false,1268416798⟩,⟨false,1274023492⟩⟩,
        ⟨⟨true,133343961⟩,⟨true,132648098⟩⟩, ⟨⟨false,14058828⟩,⟨false,14144650⟩⟩,
        ⟨⟨true,1515878⟩,⟨true,1504954⟩⟩, ⟨⟨false,162291⟩,⟨false,164100⟩⟩,
        ⟨⟨true,18102⟩,⟨true,17376⟩⟩, ⟨⟨false,1707⟩,⟨false,2308⟩⟩, ⟨⟨true,521⟩,⟨false,67⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14338885972623⟩,⟨false,14352914573383⟩⟩, [
        ⟨⟨false,14277421587240⟩,⟨false,14291473093180⟩⟩,
        ⟨⟨true,1261445719080⟩,⟨true,1258982054473⟩⟩,
        ⟨⟨false,122418921357⟩,⟨false,122759623580⟩⟩,
        ⟨⟨true,12303058968⟩,⟨true,12258773099⟩⟩, ⟨⟨false,1261629873⟩,⟨false,1267216113⟩⟩,
        ⟨⟨true,132573937⟩,⟨true,131880901⟩⟩, ⟨⟨false,13978714⟩,⟨false,14064194⟩⟩,
        ⟨⟨true,1506961⟩,⟨true,1496037⟩⟩, ⟨⟨false,161316⟩,⟨false,163165⟩⟩,
        ⟨⟨true,18015⟩,⟨true,17239⟩⟩, ⟨⟨false,1681⟩,⟨false,2332⟩⟩, ⟨⟨true,537⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14338885972623⟩,⟨false,14352914573383⟩⟩,
        ⟨⟨true,1267604340082⟩,⟨true,1265137451783⟩⟩,
        ⟨⟨false,123052449105⟩,⟨false,123394028452⟩⟩,
        ⟨⟨true,12369434549⟩,⟨true,12325000714⟩⟩, ⟨⟨false,1268650082⟩,⟨false,1274257941⟩⟩,
        ⟨⟨true,133328381⟩,⟨true,132632379⟩⟩, ⟨⟨false,14059851⟩,⟨false,14145732⟩⟩,
        ⟨⟨true,1515831⟩,⟨true,1504859⟩⟩, ⟨⟨false,162275⟩,⟨false,164132⟩⟩,
        ⟨⟨true,18118⟩,⟨true,17344⟩⟩, ⟨⟨false,1691⟩,⟨false,2340⟩⟩, ⟨⟨true,537⟩,⟨false,99⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14345804062478⟩,⟨false,14359839549734⟩⟩, [
        ⟨⟨false,14284316917934⟩,⟨false,14298375330179⟩⟩,
        ⟨⟨true,1260887253005⟩,⟨true,1258422574328⟩⟩,
        ⟨⟨false,122464283416⟩,⟨false,122805107154⟩⟩,
        ⟨⟨true,12299363706⟩,⟨true,12255064564⟩⟩, ⟨⟨false,1261931762⟩,⟨false,1267519381⟩⟩,
        ⟨⟨true,132549224⟩,⟨true,131856007⟩⟩, ⟨⟨false,13980724⟩,⟨false,14066264⟩⟩,
        ⟨⟨true,1506816⟩,⟨true,1495844⟩⟩, ⟨⟨false,161305⟩,⟨false,163202⟩⟩,
        ⟨⟨true,18031⟩,⟨true,17207⟩⟩, ⟨⟨false,1665⟩,⟨false,2364⟩⟩, ⟨⟨true,553⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14345804062478⟩,⟨false,14359839549734⟩⟩,
        ⟨⟨true,1267044019945⟩,⟨true,1264576117600⟩⟩,
        ⟨⟨false,123097962640⟩,⟨false,123439663641⟩⟩,
        ⟨⟨true,12365726874⟩,⟨true,12321279744⟩⟩, ⟨⟨false,1268952996⟩,⟨false,1274562234⟩⟩,
        ⟨⟨true,133303582⟩,⟨true,132607400⟩⟩, ⟨⟨false,14061867⟩,⟨false,14147809⟩⟩,
        ⟨⟨true,1515686⟩,⟨true,1504666⟩⟩, ⟨⟨false,162264⟩,⟨false,164169⟩⟩,
        ⟨⟨true,18134⟩,⟨true,17312⟩⟩, ⟨⟨false,1675⟩,⟨false,2372⟩⟩, ⟨⟨true,553⟩,⟨false,131⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14349701324082⟩,⟨false,14363741396497⟩⟩, [
        ⟨⟨false,14288196073640⟩,⟨false,14302259079826⟩⟩,
        ⟨⟨true,1260513578377⟩,⟨true,1258048185376⟩⟩,
        ⟨⟨false,122500353681⟩,⟨false,122841273262⟩⟩,
        ⟨⟨true,12295874744⟩,⟨true,12251563493⟩⟩, ⟨⟨false,1262269933⟩,⟨false,1267859022⟩⟩,
        ⟨⟨true,132516399⟩,⟨true,131822968⟩⟩, ⟨⟨false,13983899⟩,⟨false,14069504⟩⟩,
        ⟨⟨true,1506527⟩,⟨true,1495507⟩⟩, ⟨⟨false,161312⟩,⟨false,163257⟩⟩,
        ⟨⟨true,18047⟩,⟨true,17175⟩⟩, ⟨⟨false,1649⟩,⟨false,2396⟩⟩, ⟨⟨true,569⟩,⟨false,163⟩⟩], [
        ⟨⟨false,14349701324082⟩,⟨false,14363741396497⟩⟩,
        ⟨⟨true,1266668593924⟩,⟨true,1264199976783⟩⟩,
        ⟨⟨false,123134202669⟩,⟨false,123475999694⟩⟩,
        ⟨⟨true,12362221424⟩,⟨true,12317762151⟩⟩, ⟨⟨false,1269292771⟩,⟨false,1274903483⟩⟩,
        ⟨⟨true,133270601⟩,⟨true,132574207⟩⟩, ⟨⟨false,14065055⟩,⟨false,14151065⟩⟩,
        ⟨⟨true,1515397⟩,⟨true,1504327⟩⟩, ⟨⟨false,162271⟩,⟨false,164224⟩⟩,
        ⟨⟨true,18150⟩,⟨true,17280⟩⟩, ⟨⟨false,1659⟩,⟨false,2404⟩⟩, ⟨⟨true,569⟩,⟨false,163⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14351877700574⟩,⟨false,14365920737517⟩⟩, [
        ⟨⟨false,14290358864157⟩,⟨false,14304424836931⟩⟩,
        ⟨⟨true,1260271901418⟩,⟨true,1257806016148⟩⟩,
        ⟨⟨false,122527401421⟩,⟨false,122868394453⟩⟩,
        ⟨⟨true,12292842964⟩,⟨true,12248521292⟩⟩, ⟨⟨false,1262610282⟩,⟨false,1268200823⟩⟩,
        ⟨⟨true,132478150⟩,⟨true,131784488⟩⟩, ⟨⟨false,13988184⟩,⟨false,14073862⟩⟩,
        ⟨⟨true,1506065⟩,⟨true,1494994⟩⟩, ⟨⟨false,161343⟩,⟨false,163336⟩⟩,
        ⟨⟨true,18063⟩,⟨true,17143⟩⟩, ⟨⟨false,1633⟩,⟨false,2428⟩⟩, ⟨⟨true,585⟩,⟨false,195⟩⟩], [
        ⟨⟨false,14351877700574⟩,⟨false,14365920737517⟩⟩,
        ⟨⟨true,1266425394074⟩,⟨true,1263956283846⟩⟩,
        ⟨⟨false,123161421385⟩,⟨false,123503292068⟩⟩,
        ⟨⟨true,12359170419⟩,⟨true,12314700689⟩⟩, ⟨⟨false,1269635286⟩,⟨false,1275247452⟩⟩,
        ⟨⟨true,133232110⟩,⟨true,132535480⟩⟩, ⟨⟨false,14069368⟩,⟨false,14155452⟩⟩,
        ⟨⟨true,1514932⟩,⟨true,1503810⟩⟩, ⟨⟨false,162302⟩,⟨false,164303⟩⟩,
        ⟨⟨true,18166⟩,⟨true,17248⟩⟩, ⟨⟨false,1643⟩,⟨false,2436⟩⟩, ⟨⟨true,585⟩,⟨false,195⟩⟩,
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
        (hz : (⟨⟨true,147256021577⟩,⟨true,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,147256021577⟩,⟨true,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z48B1
