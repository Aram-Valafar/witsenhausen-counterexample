import Discharge.CalEarly.P3Z70D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z70B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z70D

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

private def midA : Iv := ⟨⟨false,22619656968367⟩,⟨false,22621694762518⟩⟩
private def halfA : Iv := ⟨⟨false,4013069912404⟩,⟨false,4013133085150⟩⟩
private def midB : Iv := ⟨⟨false,30702391054593⟩,⟨false,30703441538042⟩⟩
private def halfB : Iv := ⟨⟨false,4068613690374⟩,⟨false,4069664173823⟩⟩
private def midDiff : Iv := ⟨⟨true,8082734086229⟩,⟨true,8081746775523⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139018076142⟩,⟨true,4138963595160⟩⟩,
    ⟨⟨false,132018391663⟩,⟨false,132019313900⟩⟩, ⟨⟨false,1176840093⟩,⟨false,1176930911⟩⟩,
    ⟨⟨true,13616822⟩,⟨true,13616698⟩⟩, ⟨⟨true,1045039⟩,⟨true,1044948⟩⟩,
    ⟨⟨false,10917⟩,⟨false,10921⟩⟩, ⟨⟨false,1356⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138964556716⟩,⟨false,4139017150459⟩⟩,
    ⟨⟨false,129227398320⟩,⟨false,129263395128⟩⟩, ⟨⟨false,1407866324⟩,⟨false,1408534377⟩⟩,
    ⟨⟨true,11546446⟩,⟨true,11534008⟩⟩, ⟨⟨true,1218764⟩,⟨true,1217512⟩⟩,
    ⟨⟨false,4505⟩,⟨false,4527⟩⟩, ⟨⟨false,1799⟩,⟨false,1807⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1823406178530⟩,⟨false,1824005405675⟩⟩, [
        ⟨⟨false,1811965349938⟩,⟨false,1812570348923⟩⟩,
        ⟨⟨true,203230654120⟩,⟨true,203066029827⟩⟩,
        ⟨⟨false,22788821561⟩,⟨false,22818393914⟩⟩, ⟨⟨true,2565532643⟩,⟨true,2560935952⟩⟩,
        ⟨⟨false,288178751⟩,⟨false,288842320⟩⟩, ⟨⟨true,32563301⟩,⟨true,32471673⟩⟩,
        ⟨⟨false,3663684⟩,⟨false,3675989⟩⟩, ⟨⟨true,415527⟩,⟨true,413888⟩⟩,
        ⟨⟨false,46804⟩,⟨false,47045⟩⟩, ⟨⟨true,5353⟩,⟨true,5280⟩⟩,
        ⟨⟨false,577⟩,⟨false,629⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1823406178530⟩,⟨false,1824005405675⟩⟩,
        ⟨⟨true,204516339743⟩,⟨true,204351724302⟩⟩,
        ⟨⟨false,22933500232⟩,⟨false,22963145039⟩⟩, ⟨⟨true,2581851628⟩,⟨true,2577238329⟩⟩,
        ⟨⟨false,290018122⟩,⟨false,290684535⟩⟩, ⟨⟨true,32771536⟩,⟨true,32679475⟩⟩,
        ⟨⟨false,3687188⟩,⟨false,3699559⟩⟩, ⟨⟨true,418201⟩,⟨true,416550⟩⟩,
        ⟨⟨false,47107⟩,⟨false,47347⟩⟩, ⟨⟨true,5387⟩,⟨true,5315⟩⟩,
        ⟨⟨false,582⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3151537834134⟩,⟨false,3152523084567⟩⟩, [
        ⟨⟨false,3133774659757⟩,⟨false,3134769854792⟩⟩,
        ⟨⟨true,332281480410⟩,⟨true,332008222465⟩⟩,
        ⟨⟨false,35390162074⟩,⟨false,35437415299⟩⟩, ⟨⟨true,3801717543⟩,⟨true,3794681572⟩⟩,
        ⟨⟨false,409186106⟩,⟨false,410160054⟩⟩, ⟨⟨true,44490473⟩,⟨true,44361165⟩⟩,
        ⟨⟨false,4833892⟩,⟨false,4850657⟩⟩, ⟨⟨true,531430⟩,⟨true,529245⟩⟩,
        ⟨⟨false,58178⟩,⟨false,58516⟩⟩, ⟨⟨true,6511⟩,⟨true,6383⟩⟩,
        ⟨⟨false,666⟩,⟨false,766⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3151537834134⟩,⟨false,3152523084567⟩⟩,
        ⟨⟨true,334186113031⟩,⟨true,333912916617⟩⟩,
        ⟨⟨false,35595553498⟩,⟨false,35642909718⟩⟩, ⟨⟨true,3824008463⟩,⟨true,3816949291⟩⟩,
        ⟨⟨false,411612621⟩,⟨false,412590422⟩⟩, ⟨⟨true,44756729⟩,⟨true,44626858⟩⟩,
        ⟨⟨false,4863116⟩,⟨false,4879958⟩⟩, ⟨⟨true,534670⟩,⟨true,532473⟩⟩,
        ⟨⟨false,58536⟩,⟨false,58877⟩⟩, ⟨⟨true,6550⟩,⟨true,6423⟩⟩,
        ⟨⟨false,671⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4110906077654⟩,⟨false,4112133778755⟩⟩, [
        ⟨⟨false,4089834742722⟩,⟨false,4091075222236⟩⟩,
        ⟨⟨true,411667761764⟩,⟨true,411323139549⟩⟩,
        ⟨⟨false,41986976262⟩,⟨false,42044527158⟩⟩, ⟨⟨true,4353007652⟩,⟨true,4344739261⟩⟩,
        ⟨⟨false,455165011⟩,⟨false,456274095⟩⟩, ⟨⟨true,48357271⟩,⟨true,48213848⟩⟩,
        ⟨⟨false,5157470⟩,⟨false,5175692⟩⟩, ⟨⟨true,558829⟩,⟨true,556473⟩⟩,
        ⟨⟨false,60452⟩,⟨false,60853⟩⟩, ⟨⟨true,6732⟩,⟨true,6553⟩⟩,
        ⟨⟨false,658⟩,⟨false,807⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4110906077654⟩,⟨false,4112133778755⟩⟩,
        ⟨⟨true,413848190084⟩,⟨true,413503677701⟩⟩,
        ⟨⟨false,42215425445⟩,⟨false,42273091422⟩⟩, ⟨⟨true,4377233054⟩,⟨true,4368939070⟩⟩,
        ⟨⟨false,457753810⟩,⟨false,458867064⟩⟩, ⟨⟨true,48637225⟩,⟨true,48493200⟩⟩,
        ⟨⟨false,5187847⟩,⟨false,5206150⟩⟩, ⟨⟨true,562164⟩,⟨true,559796⟩⟩,
        ⟨⟨false,60818⟩,⟨false,61218⟩⟩, ⟨⟨true,6771⟩,⟨true,6594⟩⟩,
        ⟨⟨false,663⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4798158141743⟩,⟨false,4799533487766⟩⟩, [
        ⟨⟨false,4775477179258⟩,⟨false,4776867108030⟩⟩,
        ⟨⟨true,458544639418⟩,⟨true,458153214242⟩⟩,
        ⟨⟨false,45197702119⟩,⟨false,45261053740⟩⟩, ⟨⟨true,4574544972⟩,⟨true,4565693245⟩⟩,
        ⟨⟨false,470426011⟩,⟨false,471588532⟩⟩, ⟨⟨true,49419729⟩,⟨true,49271635⟩⟩,
        ⟨⟨false,5231028⟩,⟨false,5249672⟩⟩, ⟨⟨true,564017⟩,⟨true,561586⟩⟩,
        ⟨⟨false,60787⟩,⟨false,61240⟩⟩, ⟨⟨true,6781⟩,⟨true,6554⟩⟩,
        ⟨⟨false,642⟩,⟨false,839⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4798158141743⟩,⟨false,4799533487766⟩⟩,
        ⟨⟨true,460835807435⟩,⟨true,460444523442⟩⟩,
        ⟨⟨false,45433802159⟩,⟨false,45497273304⟩⟩, ⟨⟨true,4599301468⟩,⟨true,4590423369⟩⟩,
        ⟨⟨false,473051695⟩,⟨false,474218475⟩⟩, ⟨⟨true,49702266⟩,⟨true,49553563⟩⟩,
        ⟨⟨false,5261583⟩,⟨false,5280311⟩⟩, ⟨⟨true,567365⟩,⟨true,564920⟩⟩,
        ⟨⟨false,61155⟩,⟨false,61606⟩⟩, ⟨⟨true,6820⟩,⟨true,6595⟩⟩,
        ⟨⟨false,647⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5286398044236⟩,⟨false,5287859806517⟩⟩, [
        ⟨⟨false,5263011260182⟩,⟨false,5264488667584⟩⟩,
        ⟨⟨true,484693845055⟩,⟨true,484271705309⟩⟩,
        ⟨⟨false,46605681542⟩,⟨false,46672147741⟩⟩, ⟨⟨true,4651157394⟩,⟨true,4642054564⟩⟩,
        ⟨⟨false,474591693⟩,⟨false,475772592⟩⟩, ⟨⟨true,49649542⟩,⟨true,49500143⟩⟩,
        ⟨⟨false,5243615⟩,⟨false,5262378⟩⟩, ⟨⟨true,564745⟩,⟨true,562260⟩⟩,
        ⟨⟨false,60802⟩,⟨false,61303⟩⟩, ⟨⟨true,6813⟩,⟨true,6538⟩⟩,
        ⟨⟨false,626⟩,⟨false,871⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5286398044236⟩,⟨false,5287859806517⟩⟩,
        ⟨⟨true,487023277146⟩,⟨true,486601294551⟩⟩,
        ⟨⟨false,46843869854⟩,⟨false,46910457059⟩⟩, ⟨⟨true,4676028665⟩,⟨true,4666899246⟩⟩,
        ⟨⟨false,477223696⟩,⟨false,478408871⟩⟩, ⟨⟨true,49932432⟩,⟨true,49782423⟩⟩,
        ⟨⟨false,5274190⟩,⟨false,5293037⟩⟩, ⟨⟨true,568095⟩,⟨true,565595⟩⟩,
        ⟨⟨false,61170⟩,⟨false,61669⟩⟩, ⟨⟨true,6852⟩,⟨true,6579⟩⟩,
        ⟨⟨false,631⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5630381052283⟩,⟨false,5631890698411⟩⟩, [
        ⟨⟨false,5606731988207⟩,⟨false,5608257839859⟩⟩,
        ⟨⟨true,498042010877⟩,⟨true,497599639292⟩⟩,
        ⟨⟨false,47128697825⟩,⟨false,47196713140⟩⟩, ⟨⟨true,4672009413⟩,⟨true,4662813705⟩⟩,
        ⟨⟨false,475424489⟩,⟨false,476610459⟩⟩, ⟨⟨true,49683559⟩,⟨true,49533873⟩⟩,
        ⟨⟨false,5244972⟩,⟨false,5263794⟩⟩, ⟨⟨true,564826⟩,⟨true,562292⟩⟩,
        ⟨⟨false,60786⟩,⟨false,61335⟩⟩, ⟨⟨true,6845⟩,⟨true,6522⟩⟩,
        ⟨⟨false,610⟩,⟨false,903⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5630381052283⟩,⟨false,5631890698411⟩⟩,
        ⟨⟨true,500381846907⟩,⟨true,499939638609⟩⟩,
        ⟨⟨false,47367303759⟩,⟨false,47435440505⟩⟩, ⟨⟨true,4696897648⟩,⟨true,4687675308⟩⟩,
        ⟨⟨false,478057186⟩,⟨false,479247431⟩⟩, ⟨⟨true,49966479⟩,⟨true,49816180⟩⟩,
        ⟨⟨false,5275548⟩,⟨false,5294455⟩⟩, ⟨⟨true,568176⟩,⟨true,565627⟩⟩,
        ⟨⟨false,61154⟩,⟨false,61701⟩⟩, ⟨⟨true,6884⟩,⟨true,6563⟩⟩,
        ⟨⟨false,615⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5870721691226⟩,⟨false,5872255722229⟩⟩, [
        ⟨⟨false,5847001455538⟩,⟨false,5848551934746⟩⟩,
        ⟨⟨true,503800258746⟩,⟨true,503344467746⟩⟩,
        ⟨⟨false,47270442471⟩,⟨false,47339122633⟩⟩, ⟨⟨true,4675631613⟩,⟨true,4666410104⟩⟩,
        ⟨⟨false,475517953⟩,⟨false,476704869⟩⟩, ⟨⟨true,49686091⟩,⟨true,49536333⟩⟩,
        ⟨⟨false,5245015⟩,⟨false,5263885⟩⟩, ⟨⟨true,564858⟩,⟨true,562276⟩⟩,
        ⟨⟨false,60770⟩,⟨false,61367⟩⟩, ⟨⟨true,6877⟩,⟨true,6506⟩⟩,
        ⟨⟨false,594⟩,⟨false,935⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5870721691226⟩,⟨false,5872255722229⟩⟩,
        ⟨⟨true,506141899033⟩,⟨true,505686272713⟩⟩,
        ⟨⟨false,47509095337⟩,⟨false,47577897021⟩⟩, ⟨⟨true,4700521100⟩,⟨true,4691272953⟩⟩,
        ⟨⟨false,478150684⟩,⟨false,479341877⟩⟩, ⟨⟨true,49969013⟩,⟨true,49818640⟩⟩,
        ⟨⟨false,5275591⟩,⟨false,5294546⟩⟩, ⟨⟨true,568208⟩,⟨true,565611⟩⟩,
        ⟨⟨false,61138⟩,⟨false,61733⟩⟩, ⟨⟨true,6916⟩,⟨true,6547⟩⟩,
        ⟨⟨false,599⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6037256082414⟩,⟨false,6038800732027⟩⟩, [
        ⟨⟨false,6013527528752⟩,⟨false,6015088683670⟩⟩,
        ⟨⟨true,505304074248⟩,⟨true,504839294788⟩⟩,
        ⟨⟨false,47286927470⟩,⟨false,47355794070⟩⟩, ⟨⟨true,4675836299⟩,⟨true,4666611368⟩⟩,
        ⟨⟨false,475520539⟩,⟨false,476707553⟩⟩, ⟨⟨true,49686154⟩,⟨true,49536347⟩⟩,
        ⟨⟨false,5244999⟩,⟨false,5263917⟩⟩, ⟨⟨true,564890⟩,⟨true,562260⟩⟩,
        ⟨⟨false,60754⟩,⟨false,61399⟩⟩, ⟨⟨true,6909⟩,⟨true,6490⟩⟩,
        ⟨⟨false,578⟩,⟨false,967⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6037256082414⟩,⟨false,6038800732027⟩⟩,
        ⟨⟨true,507645816028⟩,⟨true,507181201242⟩⟩,
        ⟨⟨false,47525581650⟩,⟨false,47594569774⟩⟩, ⟨⟨true,4700725805⟩,⟨true,4691474237⟩⟩,
        ⟨⟨false,478153271⟩,⟨false,479344561⟩⟩, ⟨⟨true,49969076⟩,⟨true,49818654⟩⟩,
        ⟨⟨false,5275575⟩,⟨false,5294578⟩⟩, ⟨⟨true,568240⟩,⟨true,565595⟩⟩,
        ⟨⟨false,61122⟩,⟨false,61765⟩⟩, ⟨⟨true,6948⟩,⟨true,6531⟩⟩,
        ⟨⟨false,583⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6151691131565⟩,⟨false,6153243035759⟩⟩, [
        ⟨⟨false,6127959437988⟩,⟨false,6129527876455⟩⟩,
        ⟨⟨true,504620798386⟩,⟨true,504149914161⟩⟩,
        ⟨⟨false,47293137082⟩,⟨false,47362085873⟩⟩, ⟨⟨true,4675772597⟩,⟨true,4666546420⟩⟩,
        ⟨⟨false,475521222⟩,⟨false,476708296⟩⟩, ⟨⟨true,49686167⟩,⟨true,49536312⟩⟩,
        ⟨⟨false,5244983⟩,⟨false,5263949⟩⟩, ⟨⟨true,564907⟩,⟨true,562229⟩⟩,
        ⟨⟨false,60738⟩,⟨false,61431⟩⟩, ⟨⟨true,6926⟩,⟨true,6459⟩⟩,
        ⟨⟨false,562⟩,⟨false,999⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6151691131565⟩,⟨false,6153243035759⟩⟩,
        ⟨⟨true,506962507860⟩,⟨true,506491788595⟩⟩,
        ⟨⟨false,47531791615⟩,⟨false,47600861935⟩⟩, ⟨⟨true,4700662100⟩,⟨true,4691409286⟩⟩,
        ⟨⟨false,478153954⟩,⟨false,479345304⟩⟩, ⟨⟨true,49969089⟩,⟨true,49818619⟩⟩,
        ⟨⟨false,5275559⟩,⟨false,5294610⟩⟩, ⟨⟨true,568257⟩,⟨true,565564⟩⟩,
        ⟨⟨false,61106⟩,⟨false,61797⟩⟩, ⟨⟨true,6965⟩,⟨true,6500⟩⟩,
        ⟨⟨false,567⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6229672612694⟩,⟨false,6231232741984⟩⟩, [
        ⟨⟨false,6205922844591⟩,⟨false,6207499588805⟩⟩,
        ⟨⟨true,502980515853⟩,⟨true,502505421777⟩⟩,
        ⟨⟨false,47329116454⟩,⟨false,47398233628⟩⟩, ⟨⟨true,4674953199⟩,⟨true,4665721141⟩⟩,
        ⟨⟨false,475540494⟩,⟨false,476727783⟩⟩, ⟨⟨true,49685724⟩,⟨true,49535817⟩⟩,
        ⟨⟨false,5244973⟩,⟨false,5263987⟩⟩, ⟨⟨true,564923⟩,⟨true,562197⟩⟩,
        ⟨⟨false,60722⟩,⟨false,61463⟩⟩, ⟨⟨true,6942⟩,⟨true,6427⟩⟩,
        ⟨⟨false,546⟩,⟨false,1031⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6229672612694⟩,⟨false,6231232741984⟩⟩,
        ⟨⟨true,505321813565⟩,⟨true,504846885525⟩⟩,
        ⟨⟨false,47567780678⟩,⟨false,47637019380⟩⟩, ⟨⟨true,4699842467⟩,⟨true,4690583769⟩⟩,
        ⟨⟨false,478173233⟩,⟨false,479364797⟩⟩, ⟨⟨true,49968645⟩,⟨true,49818124⟩⟩,
        ⟨⟨false,5275549⟩,⟨false,5294648⟩⟩, ⟨⟨true,568273⟩,⟨true,565532⟩⟩,
        ⟨⟨false,61090⟩,⟨false,61829⟩⟩, ⟨⟨true,6981⟩,⟨true,6468⟩⟩,
        ⟨⟨false,551⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6282372579331⟩,⟨false,6283940501133⟩⟩, [
        ⟨⟨false,6258587745462⟩,⟨false,6260172375845⟩⟩,
        ⟨⟨true,501075444847⟩,⟨true,500597411113⟩⟩,
        ⟨⟨false,47399028882⟩,⟨false,47468347749⟩⟩, ⟨⟨true,4672351380⟩,⟨true,4663108313⟩⟩,
        ⟨⟨false,475638604⟩,⟨false,476826491⟩⟩, ⟨⟨true,49681999⟩,⟨true,49532018⟩⟩,
        ⟨⟨false,5245094⟩,⟨false,5264156⟩⟩, ⟨⟨true,564939⟩,⟨true,562165⟩⟩,
        ⟨⟨false,60706⟩,⟨false,61495⟩⟩, ⟨⟨true,6958⟩,⟨true,6395⟩⟩,
        ⟨⟨false,530⟩,⟨false,1063⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6282372579331⟩,⟨false,6283940501133⟩⟩,
        ⟨⟨true,503415437572⟩,⟨true,502937571589⟩⟩,
        ⟨⟨false,47637742336⟩,⟨false,47707182714⟩⟩, ⟨⟨true,4697238770⟩,⟨true,4687969057⟩⟩,
        ⟨⟨false,478271416⟩,⟨false,479463579⟩⟩, ⟨⟨true,49964919⟩,⟨true,49814323⟩⟩,
        ⟨⟨false,5275670⟩,⟨false,5294817⟩⟩, ⟨⟨true,568289⟩,⟨true,565500⟩⟩,
        ⟨⟨false,61074⟩,⟨false,61861⟩⟩, ⟨⟨true,6997⟩,⟨true,6436⟩⟩,
        ⟨⟨false,535⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6317692168352⟩,⟨false,6319266820898⟩⟩, [
        ⟨⟨false,6293860327013⟩,⟨false,6295451774552⟩⟩,
        ⟨⟨true,499263375919⟩,⟨true,498783267200⟩⟩,
        ⟨⟨false,47492793286⟩,⟨false,47562311872⟩⟩, ⟨⟨true,4667464666⟩,⟨true,4658206656⟩⟩,
        ⟨⟨false,475895056⟩,⟨false,477084011⟩⟩, ⟨⟨true,49668470⟩,⟨true,49518375⟩⟩,
        ⟨⟨false,5245791⟩,⟨false,5264905⟩⟩, ⟨⟨true,564924⟩,⟨true,562102⟩⟩,
        ⟨⟨false,60690⟩,⟨false,61527⟩⟩, ⟨⟨true,6974⟩,⟨true,6363⟩⟩,
        ⟨⟨false,514⟩,⟨false,1095⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6317692168352⟩,⟨false,6319266820898⟩⟩,
        ⟨⟨true,501600918860⟩,⟨true,501120979881⟩⟩,
        ⟨⟨false,47731635322⟩,⟨false,47801275425⟩⟩, ⟨⟨true,4692345261⟩,⟨true,4683060598⟩⟩,
        ⟨⟨false,478528231⟩,⟨false,479721459⟩⟩, ⟨⟨true,49951368⟩,⟨true,49800660⟩⟩,
        ⟨⟨false,5276367⟩,⟨false,5295566⟩⟩, ⟨⟨true,568274⟩,⟨true,565437⟩⟩,
        ⟨⟨false,61058⟩,⟨false,61893⟩⟩, ⟨⟨true,7013⟩,⟨true,6404⟩⟩,
        ⟨⟨false,519⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6341167264648⟩,⟨false,6342747400480⟩⟩, [
        ⟨⟨false,6317283053982⟩,⟨false,6318880055499⟩⟩,
        ⟨⟨true,497702532597⟩,⟨true,497220947241⟩⟩,
        ⟨⟨false,47597252548⟩,⟨false,47666951014⟩⟩, ⟨⟨true,4660443393⟩,⟨true,4651168080⟩⟩,
        ⟨⟨false,476369004⟩,⟨false,477559506⟩⟩, ⟨⟨true,49636365⟩,⟨true,49486096⟩⟩,
        ⟨⟨false,5247954⟩,⟨false,5267126⟩⟩, ⟨⟨true,564798⟩,⟨true,561927⟩⟩,
        ⟨⟨false,60676⟩,⟨false,61561⟩⟩, ⟨⟨true,6990⟩,⟨true,6331⟩⟩,
        ⟨⟨false,498⟩,⟨false,1127⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6341167264648⟩,⟨false,6342747400480⟩⟩,
        ⟨⟨true,500036555607⟩,⟨true,499555141882⟩⟩,
        ⟨⟨false,47836332200⟩,⟨false,47906152221⟩⟩, ⟨⟨true,4685307880⟩,⟨true,4676005901⟩⟩,
        ⟨⟨false,479003278⟩,⟨false,480198050⟩⟩, ⟨⟨true,49919187⟩,⟨true,49768304⟩⟩,
        ⟨⟨false,5278535⟩,⟨false,5297793⟩⟩, ⟨⟨true,568147⟩,⟨true,565262⟩⟩,
        ⟨⟨false,61044⟩,⟨false,61927⟩⟩, ⟨⟨true,7029⟩,⟨true,6372⟩⟩,
        ⟨⟨false,503⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6356640657867⟩,⟨false,6358225078307⟩⟩, [
        ⟨⟨false,6332704341654⟩,⟨false,6334305680987⟩⟩,
        ⟨⟨true,496438504966⟩,⟨true,495955853134⟩⟩,
        ⟨⟨false,47701156316⟩,⟨false,47771008072⟩⟩, ⟨⟨true,4651877714⟩,⟨true,4642584468⟩⟩,
        ⟨⟨false,477077174⟩,⟨false,478269606⟩⟩, ⟨⟨true,49577671⟩,⟨true,49427165⟩⟩,
        ⟨⟨false,5252810⟩,⟨false,5272052⟩⟩, ⟨⟨true,564414⟩,⟨true,561493⟩⟩,
        ⟨⟨false,60686⟩,⟨false,61619⟩⟩, ⟨⟨true,7006⟩,⟨true,6299⟩⟩,
        ⟨⟨false,482⟩,⟨false,1159⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6356640657867⟩,⟨false,6358225078307⟩⟩,
        ⟨⟨true,498768232417⟩,⟨true,498285753968⟩⟩,
        ⟨⟨false,47940591106⟩,⟨false,48010564499⟩⟩, ⟨⟨true,4676712748⟩,⟨true,4667392822⟩⟩,
        ⟨⟨false,479713894⟩,⟨false,480910603⟩⟩, ⟨⟨true,49860290⟩,⟨true,49709166⟩⟩,
        ⟨⟨false,5283410⟩,⟨false,5302735⟩⟩, ⟨⟨true,567761⟩,⟨true,564827⟩⟩,
        ⟨⟨false,61054⟩,⟨false,61986⟩⟩, ⟨⟨true,7045⟩,⟨true,6340⟩⟩,
        ⟨⟨false,487⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6366755292043⟩,⟨false,6368342954588⟩⟩, [
        ⟨⟨false,6342771005062⟩,⟨false,6344375623920⟩⟩,
        ⟨⟨true,495458440072⟩,⟨true,494975004767⟩⟩,
        ⟨⟨false,47796767928⟩,⟨false,47866745635⟩⟩, ⟨⟨true,4642530969⟩,⟨true,4633220453⟩⟩,
        ⟨⟨false,477992776⟩,⟨false,479187381⟩⟩, ⟨⟨true,49487816⟩,⟨true,49337006⟩⟩,
        ⟨⟨false,5261624⟩,⟨false,5280947⟩⟩, ⟨⟨true,563566⟩,⟨true,560595⟩⟩,
        ⟨⟨false,60747⟩,⟨false,61729⟩⟩, ⟨⟨true,7022⟩,⟨true,6267⟩⟩,
        ⟨⟨false,466⟩,⟨false,1191⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6366755292043⟩,⟨false,6368342954588⟩⟩,
        ⟨⟨true,497783477923⟩,⟨true,497300217289⟩⟩,
        ⟨⟨false,48036662105⟩,⟨false,48106761577⟩⟩, ⟨⟨true,4667320908⟩,⟨true,4657983676⟩⟩,
        ⟨⟨false,480633931⟩,⟨false,481832821⟩⟩, ⟨⟨true,49769997⟩,⟨true,49618570⟩⟩,
        ⟨⟨false,5292269⟩,⟨false,5311671⟩⟩, ⟨⟨true,566911⟩,⟨true,563925⟩⟩,
        ⟨⟨false,61116⟩,⟨false,62096⟩⟩, ⟨⟨true,7061⟩,⟨true,6308⟩⟩,
        ⟨⟨false,471⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6373312232426⟩,⟨false,6374902284848⟩⟩, [
        ⟨⟨false,6349286253126⟩,⟨false,6350893286519⟩⟩,
        ⟨⟨true,494723449172⟩,⟨true,494239440755⟩⟩,
        ⟨⟨false,47879810472⟩,⟨false,47949888859⟩⟩, ⟨⟨true,4633134037⟩,⟨true,4623807763⟩⟩,
        ⟨⟨false,479057756⟩,⟨false,480254663⟩⟩, ⟨⟨true,49366950⟩,⟨true,49215785⟩⟩,
        ⟨⟨false,5275344⟩,⟨false,5294754⟩⟩, ⟨⟨true,562026⟩,⟨true,559001⟩⟩,
        ⟨⟨false,60901⟩,⟨false,61932⟩⟩, ⟨⟨true,7026⟩,⟨true,6223⟩⟩,
        ⟨⟨false,450⟩,⟨false,1223⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6373312232426⟩,⟨false,6374902284848⟩⟩,
        ⟨⟨true,497043769081⟩,⟨true,496559936087⟩⟩,
        ⟨⟨false,48120239346⟩,⟨false,48190439678⟩⟩, ⟨⟨true,4657863279⟩,⟨true,4648510244⟩⟩,
        ⟨⟨false,481705809⟩,⟨false,482907010⟩⟩, ⟨⟨true,49648344⟩,⟨true,49496562⟩⟩,
        ⟨⟨false,5306078⟩,⟨false,5325571⟩⟩, ⟨⟨true,565358⟩,⟨true,562321⟩⟩,
        ⟨⟨false,61271⟩,⟨false,62300⟩⟩, ⟨⟨true,7065⟩,⟨true,6263⟩⟩,
        ⟨⟨false,455⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5246536530875⟩,⟨false,5252855431499⟩⟩, [
        ⟨⟨false,5214957397458⟩,⟨false,5221280952315⟩⟩,
        ⟨⟨true,573366287359⟩,⟨true,572236190247⟩⟩,
        ⟨⟨false,62875945750⟩,⟨false,63048714934⟩⟩, ⟨⟨true,6942302703⟩,⟨true,6917872878⟩⟩,
        ⟨⟨false,762136554⟩,⟨false,765433483⟩⟩, ⟨⟨true,84504650⟩,⟨true,84073214⟩⟩,
        ⟨⟨false,9286205⟩,⟨false,9341475⟩⟩, ⟨⟨true,1033971⟩,⟨true,1026977⟩⟩,
        ⟨⟨false,113700⟩,⟨false,114604⟩⟩, ⟨⟨true,12735⟩,⟨true,12589⟩⟩,
        ⟨⟨false,1373⟩,⟨false,1437⟩⟩, ⟨⟨true,184⟩,⟨true,129⟩⟩], [
        ⟨⟨false,5246536530875⟩,⟨false,5252855431499⟩⟩,
        ⟨⟨true,576842986542⟩,⟨true,575710684674⟩⟩,
        ⟨⟨false,63258731024⟩,⟨false,63432046463⟩⟩, ⟨⟨true,6984623225⟩,⟨true,6960099231⟩⟩,
        ⟨⟨false,766800659⟩,⟨false,770111789⟩⟩, ⟨⟨true,85022472⟩,⟨true,84589034⟩⟩,
        ⟨⟨false,9343324⟩,⟨false,9398860⟩⟩, ⟨⟨true,1040337⟩,⟨true,1033310⟩⟩,
        ⟨⟨false,114403⟩,⟨false,115312⟩⟩, ⟨⟨true,12813⟩,⟨true,12665⟩⟩,
        ⟨⟨false,1381⟩,⟨false,1447⟩⟩, ⟨⟨true,185⟩,⟨true,131⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8570542303622⟩,⟨false,8580370824814⟩⟩, [
        ⟨⟨false,8523751011655⟩,⟨false,8533590285000⟩⟩,
        ⟨⟨true,890348970889⟩,⟨true,888620056334⟩⟩,
        ⟨⟨false,93182564437⟩,⟨false,93438271305⟩⟩, ⟨⟨true,9860991760⟩,⟨true,9826108312⟩⟩,
        ⟨⟨false,1041699423⟩,⟨false,1046245032⟩⟩, ⟨⟨true,111568748⟩,⟨true,110993189⟩⟩,
        ⟨⟨false,11882770⟩,⟨false,11954311⟩⟩, ⟨⟨true,1286656⟩,⟨true,1277831⟩⟩,
        ⟨⟨false,137960⟩,⟨false,139096⟩⟩, ⟨⟨true,15136⟩,⟨true,14919⟩⟩,
        ⟨⟨false,1577⟩,⟨false,1695⟩⟩, ⟨⟨true,232⟩,⟨true,125⟩⟩], [
        ⟨⟨false,8570542303622⟩,⟨false,8580370824814⟩⟩,
        ⟨⟨true,895286110874⟩,⟨true,893554326642⟩⟩,
        ⟨⟨false,93705676127⟩,⟨false,93962115256⟩⟩, ⟨⟨true,9916854709⟩,⟨true,9881847243⟩⟩,
        ⟨⟨false,1047666899⟩,⟨false,1052230760⟩⟩, ⟨⟨true,112213009⟩,⟨true,111634932⟩⟩,
        ⟨⟨false,11952070⟩,⟨false,12023944⟩⟩, ⟨⟨true,1294209⟩,⟨true,1285343⟩⟩,
        ⟨⟨false,138776⟩,⟨false,139918⟩⟩, ⟨⟨true,15223⟩,⟨true,15005⟩⟩,
        ⟨⟨false,1585⟩,⟨false,1705⟩⟩, ⟨⟨true,233⟩,⟨true,127⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10658567715585⟩,⟨false,10670290820695⟩⟩, [
        ⟨⟨false,10604836495273⟩,⟨false,10616575167233⟩⟩,
        ⟨⟨true,1060114759068⟩,⟨true,1058074610247⟩⟩,
        ⟨⟨false,107015101383⟩,⟨false,107309251268⟩⟩,
        ⟨⟨true,10997152965⟩,⟨true,10958035642⟩⟩, ⟨⟨false,1134549742⟩,⟨false,1139533684⟩⟩,
        ⟨⟨true,119246821⟩,⟨true,118627560⟩⟩, ⟨⟨false,12511918⟩,⟨false,12587734⟩⟩,
        ⟨⟨true,1339042⟩,⟨true,1329782⟩⟩, ⟨⟨false,142238⟩,⟨false,143457⟩⟩,
        ⟨⟨true,15521⟩,⟨true,15252⟩⟩, ⟨⟨false,1581⟩,⟨false,1749⟩⟩, ⟨⟨true,264⟩,⟨true,109⟩⟩], [
        ⟨⟨false,10658567715585⟩,⟨false,10670290820695⟩⟩,
        ⟨⟨true,1065619954194⟩,⟨true,1063576784228⟩⟩,
        ⟨⟨false,107584797702⟩,⟨false,107879737868⟩⟩,
        ⟨⟨true,11056854834⟩,⟨true,11017604905⟩⟩, ⟨⟨false,1140832888⟩,⟨false,1145836109⟩⟩,
        ⟨⟨true,119917263⟩,⟨true,119295379⟩⟩, ⟨⟨false,12583378⟩,⟨false,12659537⟩⟩,
        ⟨⟨true,1346777⟩,⟨true,1337474⟩⟩, ⟨⟨false,143070⟩,⟨false,144297⟩⟩,
        ⟨⟨true,15612⟩,⟨true,15339⟩⟩, ⟨⟨false,1589⟩,⟨false,1759⟩⟩, ⟨⟨true,265⟩,⟨true,111⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11959020927641⟩,⟨false,11971731002442⟩⟩, [
        ⟨⟨false,11902344235852⟩,⟨false,11915072989263⟩⟩,
        ⟨⟨true,1147402451168⟩,⟨true,1145203167877⟩⟩,
        ⟨⟨false,112887609736⟩,⟨false,113198884244⟩⟩,
        ⟨⟨true,11396005639⟩,⟨true,11355286472⟩⟩, ⟨⟨false,1161517416⟩,⟨false,1166640964⟩⟩,
        ⟨⟨true,121095522⟩,⟨true,120464570⟩⟩, ⟨⟨false,12637454⟩,⟨false,12714252⟩⟩,
        ⟨⟨true,1347743⟩,⟨true,1338372⟩⟩, ⟨⟨false,142805⟩,⟨false,144081⟩⟩,
        ⟨⟨true,15587⟩,⟨true,15268⟩⟩, ⟨⟨false,1565⟩,⟨false,1781⟩⟩, ⟨⟨true,296⟩,⟨true,93⟩⟩], [
        ⟨⟨false,11959020927641⟩,⟨false,11971731002442⟩⟩,
        ⟨⟨true,1153106908443⟩,⟨true,1150904591865⟩⟩,
        ⟨⟨false,113470832385⟩,⟨false,113782913455⟩⟩,
        ⟨⟨true,11456631107⟩,⟨true,11415777144⟩⟩, ⟨⟨false,1167863542⟩,⟨false,1173006588⟩⟩,
        ⟨⟨true,121770302⟩,⟨true,121136705⟩⟩, ⟨⟨false,12709212⟩,⟨false,12786355⟩⟩,
        ⟨⟨true,1355501⟩,⟨true,1346084⟩⟩, ⟨⟨false,143638⟩,⟨false,144921⟩⟩,
        ⟨⟨true,15678⟩,⟨true,15355⟩⟩, ⟨⟨false,1573⟩,⟨false,1791⟩⟩, ⟨⟨true,297⟩,⟨true,95⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12762063600267⟩,⟨false,12775264012108⟩⟩, [
        ⟨⟨false,12704259100551⟩,⟨false,12717479918740⟩⟩,
        ⟨⟨true,1189818482460⟩,⟨true,1187539038168⟩⟩,
        ⟨⟨false,115136266999⟩,⟨false,115454767273⟩⟩,
        ⟨⟨true,11516695791⟩,⟨true,11475427098⟩⟩, ⟨⟨false,1167972632⟩,⟨false,1173134786⟩⟩,
        ⟨⟨true,121446848⟩,⟨true,120813278⟩⟩, ⟨⟨false,12656374⟩,⟨false,12733371⟩⟩,
        ⟨⟨true,1348811⟩,⟨true,1339382⟩⟩, ⟨⟨false,142837⟩,⟨false,144162⟩⟩,
        ⟨⟨true,15619⟩,⟨true,15252⟩⟩, ⟨⟨false,1549⟩,⟨false,1813⟩⟩, ⟨⟨true,328⟩,⟨true,77⟩⟩], [
        ⟨⟨false,12762063600267⟩,⟨false,12775264012108⟩⟩,
        ⟨⟨true,1195583186115⟩,⟨true,1193300718469⟩⟩,
        ⟨⟨false,115722727266⟩,⟨false,116042038118⟩⟩,
        ⟨⟨true,11577496629⟩,⟨true,11536092679⟩⟩, ⟨⟨false,1174328255⟩,⟨false,1179509948⟩⟩,
        ⟨⟨true,122122149⟩,⟨true,121485932⟩⟩, ⟨⟨false,12728159⟩,⟨false,12805505⟩⟩,
        ⟨⟨true,1356571⟩,⟨true,1347094⟩⟩, ⟨⟨false,143670⟩,⟨false,145002⟩⟩,
        ⟨⟨true,15710⟩,⟨true,15339⟩⟩, ⟨⟨false,1557⟩,⟨false,1823⟩⟩, ⟨⟨true,329⟩,⟨true,79⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13253726518947⟩,⟨false,13267154238879⟩⟩, [
        ⟨⟨false,13195555183124⟩,⟨false,13209004130209⟩⟩,
        ⟨⟨true,1208702009638⟩,⟨true,1206382524246⟩⟩,
        ⟨⟨false,115867424983⟩,⟨false,116188742258⟩⟩,
        ⟨⟨true,11545541063⟩,⟨true,11504110331⟩⟩, ⟨⟨false,1169109477⟩,⟨false,1174280206⟩⟩,
        ⟨⟨true,121492784⟩,⟨true,120858752⟩⟩, ⟨⟨false,12658188⟩,⟨false,12735252⟩⟩,
        ⟨⟨true,1348911⟩,⟨true,1339432⟩⟩, ⟨⟨false,142821⟩,⟨false,144194⟩⟩,
        ⟨⟨true,15651⟩,⟨true,15236⟩⟩, ⟨⟨false,1533⟩,⟨false,1845⟩⟩, ⟨⟨true,360⟩,⟨true,61⟩⟩], [
        ⟨⟨false,13253726518947⟩,⟨false,13267154238879⟩⟩,
        ⟨⟨true,1214481098102⟩,⟨true,1212158595335⟩⟩,
        ⟨⟨false,116454455627⟩,⟨false,116776584315⟩⟩,
        ⟨⟨true,11606364805⟩,⟨true,11564798735⟩⟩, ⟨⟨false,1175466021⟩,⟨false,1180656293⟩⟩,
        ⟨⟨true,122168123⟩,⟨true,121531442⟩⟩, ⟨⟨false,12729974⟩,⟨false,12807387⟩⟩,
        ⟨⟨true,1356671⟩,⟨true,1347144⟩⟩, ⟨⟨false,143654⟩,⟨false,145034⟩⟩,
        ⟨⟨true,15742⟩,⟨true,15323⟩⟩, ⟨⟨false,1541⟩,⟨false,1855⟩⟩, ⟨⟨true,361⟩,⟨true,63⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13552183144384⟩,⟨false,13565704615862⟩⟩, [
        ⟨⟨false,13493924066352⟩,⟨false,13507467075097⟩⟩,
        ⟨⟨true,1215833575363⟩,⟨true,1213494011981⟩⟩,
        ⟨⟨false,116042094519⟩,⟨false,116364364337⟩⟩,
        ⟨⟨true,11549983006⟩,⟨true,11508516087⟩⟩, ⟨⟨false,1169223170⟩,⟨false,1174395191⟩⟩,
        ⟨⟨true,121495837⟩,⟨true,120861726⟩⟩, ⟨⟨false,12658244⟩,⟨false,12735358⟩⟩,
        ⟨⟨true,1348943⟩,⟨true,1339416⟩⟩, ⟨⟨false,142805⟩,⟨false,144226⟩⟩,
        ⟨⟨true,15683⟩,⟨true,15220⟩⟩, ⟨⟨false,1517⟩,⟨false,1877⟩⟩, ⟨⟨true,392⟩,⟨true,45⟩⟩], [
        ⟨⟨false,13552183144384⟩,⟨false,13565704615862⟩⟩,
        ⟨⟨true,1221614875399⟩,⟨true,1219272296073⟩⟩,
        ⟨⟨false,116629182276⟩,⟨false,116952263644⟩⟩,
        ⟨⟨true,11610808260⟩,⟨true,11569205995⟩⟩, ⟨⟨false,1175579756⟩,⟨false,1180771317⟩⟩,
        ⟨⟨true,122171178⟩,⟨true,121534418⟩⟩, ⟨⟨false,12730030⟩,⟨false,12807493⟩⟩,
        ⟨⟨true,1356703⟩,⟨true,1347128⟩⟩, ⟨⟨false,143638⟩,⟨false,145066⟩⟩,
        ⟨⟨true,15774⟩,⟨true,15307⟩⟩, ⟨⟨false,1525⟩,⟨false,1887⟩⟩, ⟨⟨true,393⟩,⟨true,47⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13731813583064⟩,⟨false,13745364870878⟩⟩, [
        ⟨⟨false,13673545188504⟩,⟨false,13687118077321⟩⟩,
        ⟨⟨true,1217502424172⟩,⟨true,1215152556829⟩⟩,
        ⟨⟨false,116060554651⟩,⟨false,116383041422⟩⟩,
        ⟨⟨true,11550213126⟩,⟨true,11508742213⟩⟩, ⟨⟨false,1169226078⟩,⟨false,1174398207⟩⟩,
        ⟨⟨true,121495904⟩,⟨true,120861744⟩⟩, ⟨⟨false,12658228⟩,⟨false,12735390⟩⟩,
        ⟨⟨true,1348975⟩,⟨true,1339400⟩⟩, ⟨⟨false,142789⟩,⟨false,144258⟩⟩,
        ⟨⟨true,15715⟩,⟨true,15204⟩⟩, ⟨⟨false,1501⟩,⟨false,1909⟩⟩, ⟨⟨true,424⟩,⟨true,29⟩⟩], [
        ⟨⟨false,13731813583064⟩,⟨false,13745364870878⟩⟩,
        ⟨⟨true,1223283838276⟩,⟨true,1220930954981⟩⟩,
        ⟨⟨false,116647643883⟩,⟨false,116970942214⟩⟩,
        ⟨⟨true,11611038401⟩,⟨true,11569432141⟩⟩, ⟨⟨false,1175582665⟩,⟨false,1180774333⟩⟩,
        ⟨⟨true,122171245⟩,⟨true,121534436⟩⟩, ⟨⟨false,12730014⟩,⟨false,12807525⟩⟩,
        ⟨⟨true,1356735⟩,⟨true,1347112⟩⟩, ⟨⟨false,143622⟩,⟨false,145098⟩⟩,
        ⟨⟨true,15806⟩,⟨true,15291⟩⟩, ⟨⟨false,1509⟩,⟨false,1919⟩⟩, ⟨⟨true,425⟩,⟨true,31⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13838998443505⟩,⟨false,13852566523264⟩⟩, [
        ⟨⟨false,13780727507578⟩,⟨false,13794317214203⟩⟩,
        ⟨⟨true,1216924219441⟩,⟨true,1214568401516⟩⟩,
        ⟨⟨false,116065575286⟩,⟨false,116388134310⟩⟩,
        ⟨⟨true,11550164089⟩,⟨true,11508692140⟩⟩, ⟨⟨false,1169226574⟩,⟨false,1174398760⟩⟩,
        ⟨⟨true,121495919⟩,⟨true,120861711⟩⟩, ⟨⟨false,12658212⟩,⟨false,12735422⟩⟩,
        ⟨⟨true,1348992⟩,⟨true,1339369⟩⟩, ⟨⟨false,142773⟩,⟨false,144290⟩⟩,
        ⟨⟨true,15732⟩,⟨true,15173⟩⟩, ⟨⟨false,1485⟩,⟨false,1941⟩⟩, ⟨⟨true,441⟩,⟨false,2⟩⟩], [
        ⟨⟨false,13838998443505⟩,⟨false,13852566523264⟩⟩,
        ⟨⟨true,1222705608654⟩,⟨true,1220346775005⟩⟩,
        ⟨⟨false,116652664777⟩,⟨false,116976035368⟩⟩,
        ⟨⟨true,11610989362⟩,⟨true,11569382066⟩⟩, ⟨⟨false,1175583161⟩,⟨false,1180774886⟩⟩,
        ⟨⟨true,122171260⟩,⟨true,121534403⟩⟩, ⟨⟨false,12729998⟩,⟨false,12807557⟩⟩,
        ⟨⟨true,1356752⟩,⟨true,1347081⟩⟩, ⟨⟨false,143606⟩,⟨false,145130⟩⟩,
        ⟨⟨true,15823⟩,⟨true,15260⟩⟩, ⟨⟨false,1493⟩,⟨false,1951⟩⟩, ⟨⟨true,442⟩,⟨true,0⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13902405198810⟩,⟨false,13915993245304⟩⟩, [
        ⟨⟨false,13844120741111⟩,⟨false,13857730482321⟩⟩,
        ⟨⟨true,1215646389129⟩,⟨true,1213286603551⟩⟩,
        ⟨⟨false,116092473040⟩,⟨false,116415181266⟩⟩,
        ⟨⟨true,11549575198⟩,⟨true,11508098386⟩⟩, ⟨⟨false,1169239904⟩,⟨false,1174412271⟩⟩,
        ⟨⟨true,121495631⟩,⟨true,120861371⟩⟩, ⟨⟨false,12658198⟩,⟨false,12735457⟩⟩,
        ⟨⟨true,1349008⟩,⟨true,1339337⟩⟩, ⟨⟨false,142757⟩,⟨false,144322⟩⟩,
        ⟨⟨true,15748⟩,⟨true,15141⟩⟩, ⟨⟨false,1469⟩,⟨false,1973⟩⟩, ⟨⟨true,457⟩,⟨false,34⟩⟩], [
        ⟨⟨false,13902405198810⟩,⟨false,13915993245304⟩⟩,
        ⟨⟨true,1221427482257⟩,⟨true,1219064681729⟩⟩,
        ⟨⟨false,116679569247⟩,⟨false,117003089027⟩⟩,
        ⟨⟨true,11610400314⟩,⟨true,11568788157⟩⟩, ⟨⟨false,1175596493⟩,⟨false,1180788400⟩⟩,
        ⟨⟨true,122170972⟩,⟨true,121534063⟩⟩, ⟨⟨false,12729984⟩,⟨false,12807592⟩⟩,
        ⟨⟨true,1356768⟩,⟨true,1347049⟩⟩, ⟨⟨false,143590⟩,⟨false,145162⟩⟩,
        ⟨⟨true,15839⟩,⟨true,15228⟩⟩, ⟨⟨false,1477⟩,⟨false,1983⟩⟩, ⟨⟨true,458⟩,⟨false,32⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13939594805620⟩,⟨false,13953200614866⟩⟩, [
        ⟨⟨false,13881287161822⟩,⟨false,13894914735122⟩⟩,
        ⟨⟨true,1214345588037⟩,⟨true,1211983040084⟩⟩,
        ⟨⟨false,116138672912⟩,⟨false,116461556654⟩⟩,
        ⟨⟨true,11547910502⟩,⟨true,11506424736⟩⟩, ⟨⟨false,1169300701⟩,⟨false,1174473535⟩⟩,
        ⟨⟨true,121493402⟩,⟨true,120859076⟩⟩, ⟨⟨false,12658257⟩,⟨false,12735565⟩⟩,
        ⟨⟨true,1349024⟩,⟨true,1339305⟩⟩, ⟨⟨false,142741⟩,⟨false,144354⟩⟩,
        ⟨⟨true,15764⟩,⟨true,15109⟩⟩, ⟨⟨false,1453⟩,⟨false,2005⟩⟩, ⟨⟨true,473⟩,⟨false,66⟩⟩], [
        ⟨⟨false,13939594805620⟩,⟨false,13953200614866⟩⟩,
        ⟨⟨true,1220125845780⟩,⟨true,1217760283918⟩⟩,
        ⟨⟨false,116725799642⟩,⟨false,117049494947⟩⟩,
        ⟨⟨true,11608734489⟩,⟨true,11567113373⟩⟩, ⟨⟨false,1175657334⟩,⟨false,1180849706⟩⟩,
        ⟨⟨true,122168741⟩,⟨true,121531767⟩⟩, ⟨⟨false,12730043⟩,⟨false,12807700⟩⟩,
        ⟨⟨true,1356784⟩,⟨true,1347017⟩⟩, ⟨⟨false,143574⟩,⟨false,145194⟩⟩,
        ⟨⟨true,15855⟩,⟨true,15196⟩⟩, ⟨⟨false,1461⟩,⟨false,2015⟩⟩, ⟨⟨true,474⟩,⟨false,64⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13961221573385⟩,⟨false,13974841328616⟩⟩, [
        ⟨⟨false,13902886732976⟩,⟨false,13916528306347⟩⟩,
        ⟨⟨true,1213267327293⟩,⟨true,1210902813992⟩⟩,
        ⟨⟨false,116192892445⟩,⟨false,116515945183⟩⟩,
        ⟨⟨true,11545164120⟩,⟨true,11503666387⟩⟩, ⟨⟨false,1169440798⟩,⟨false,1174614450⟩⟩,
        ⟨⟨true,121486226⟩,⟨true,120851803⟩⟩, ⟨⟨false,12658604⟩,⟨false,12735967⟩⟩,
        ⟨⟨true,1349029⟩,⟨true,1339262⟩⟩, ⟨⟨false,142725⟩,⟨false,144386⟩⟩,
        ⟨⟨true,15780⟩,⟨true,15077⟩⟩, ⟨⟨false,1437⟩,⟨false,2037⟩⟩, ⟨⟨true,489⟩,⟨false,98⟩⟩], [
        ⟨⟨false,13961221573385⟩,⟨false,13974841328616⟩⟩,
        ⟨⟨true,1219046207504⟩,⟨true,1216678681189⟩⟩,
        ⟨⟨false,116780089453⟩,⟨false,117103953796⟩⟩,
        ⟨⟨true,11605984494⟩,⟨true,11564351407⟩⟩, ⟨⟨false,1175797619⟩,⟨false,1180990809⟩⟩,
        ⟨⟨true,122161555⟩,⟨true,121524487⟩⟩, ⟨⟨false,12730391⟩,⟨false,12808102⟩⟩,
        ⟨⟨true,1356789⟩,⟨true,1346974⟩⟩, ⟨⟨false,143558⟩,⟨false,145226⟩⟩,
        ⟨⟨true,15871⟩,⟨true,15164⟩⟩, ⟨⟨false,1445⟩,⟨false,2047⟩⟩, ⟨⟨true,490⟩,⟨false,96⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13973690975149⟩,⟨false,13987320912479⟩⟩, [
        ⟨⟨false,13915329717438⟩,⟨false,13928981508497⟩⟩,
        ⟨⟨true,1212459541347⟩,⟨true,1210093601944⟩⟩,
        ⟨⟨false,116245560620⟩,⟨false,116568761329⟩⟩,
        ⟨⟨true,11541715049⟩,⟨true,11500204032⟩⟩, ⟨⟨false,1169667640⟩,⟨false,1174842428⟩⟩,
        ⟨⟨true,121471263⟩,⟨true,120836706⟩⟩, ⟨⟨false,12659574⟩,⟨false,12736993⟩⟩,
        ⟨⟨true,1348987⟩,⟨true,1339171⟩⟩, ⟨⟨false,142709⟩,⟨false,144418⟩⟩,
        ⟨⟨true,15796⟩,⟨true,15045⟩⟩, ⟨⟨false,1421⟩,⟨false,2069⟩⟩, ⟨⟨true,505⟩,⟨false,130⟩⟩], [
        ⟨⟨false,13973690975149⟩,⟨false,13987320912479⟩⟩,
        ⟨⟨true,1218236691532⟩,⟨true,1215867739703⟩⟩,
        ⟨⟨false,116832871416⟩,⟨false,117156883811⟩⟩,
        ⟨⟨true,11602527906⟩,⟨true,11560881526⟩⟩, ⟨⟨false,1176024960⟩,⟨false,1181219285⟩⟩,
        ⟨⟨true,122146560⟩,⟨true,121509356⟩⟩, ⟨⟨false,12731362⟩,⟨false,12809130⟩⟩,
        ⟨⟨true,1356747⟩,⟨true,1346883⟩⟩, ⟨⟨false,143542⟩,⟨false,145258⟩⟩,
        ⟨⟨true,15887⟩,⟨true,15132⟩⟩, ⟨⟨false,1429⟩,⟨false,2079⟩⟩, ⟨⟨true,506⟩,⟨false,128⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13980819236100⟩,⟨false,13994456250250⟩⟩, [
        ⟨⟨false,13922435100945⟩,⟨false,13936093988744⟩⟩,
        ⟨⟨true,1211891150309⟩,⟨true,1209524180391⟩⟩,
        ⟨⟨false,116291160321⟩,⟨false,116614483121⟩⟩,
        ⟨⟨true,11538046157⟩,⟨true,11496521974⟩⟩, ⟨⟨false,1169963686⟩,⟨false,1175139828⟩⟩,
        ⟨⟨true,121447326⟩,⟨true,120812595⟩⟩, ⟨⟨false,12661493⟩,⟨false,12738974⟩⟩,
        ⟨⟨true,1348854⟩,⟨true,1338986⟩⟩, ⟨⟨false,142697⟩,⟨false,144454⟩⟩,
        ⟨⟨true,15812⟩,⟨true,15013⟩⟩, ⟨⟨false,1405⟩,⟨false,2101⟩⟩, ⟨⟨true,521⟩,⟨false,162⟩⟩], [
        ⟨⟨false,13980819236100⟩,⟨false,13994456250250⟩⟩,
        ⟨⟨true,1217666459740⟩,⟨true,1215296477418⟩⟩,
        ⟨⟨false,116878619653⟩,⟨false,117202754274⟩⟩,
        ⟨⟨true,11598846993⟩,⟨true,11557187424⟩⟩, ⟨⟨false,1176321982⟩,⟨false,1181517661⟩⟩,
        ⟨⟨true,122122542⟩,⟨true,121485165⟩⟩, ⟨⟨false,12733288⟩,⟨false,12811117⟩⟩,
        ⟨⟨true,1356612⟩,⟨true,1346698⟩⟩, ⟨⟨false,143530⟩,⟨false,145294⟩⟩,
        ⟨⟨true,15903⟩,⟨true,15100⟩⟩, ⟨⟨false,1413⟩,⟨false,2111⟩⟩, ⟨⟨true,522⟩,⟨false,160⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13984859460904⟩,⟨false,13998501216277⟩⟩, [
        ⟨⟨false,13926457012574⟩,⟨false,13940120650510⟩⟩,
        ⟨⟨true,1211508479636⟩,⟨true,1209140779201⟩⟩,
        ⟨⟨false,116327645605⟩,⟨false,116651065293⟩⟩,
        ⟨⟨true,11534560361⟩,⟨true,11493024080⟩⟩, ⟨⟨false,1170297405⟩,⟨false,1175474998⟩⟩,
        ⟨⟨true,121415330⟩,⟨true,120780392⟩⟩, ⟨⟨false,12664548⟩,⟨false,12742094⟩⟩,
        ⟨⟨true,1348581⟩,⟨true,1338663⟩⟩, ⟨⟨false,142702⟩,⟨false,144507⟩⟩,
        ⟨⟨true,15828⟩,⟨true,14981⟩⟩, ⟨⟨false,1389⟩,⟨false,2133⟩⟩, ⟨⟨true,537⟩,⟨false,194⟩⟩], [
        ⟨⟨false,13984859460904⟩,⟨false,13998501216277⟩⟩,
        ⟨⟨true,1217282039370⟩,⟨true,1214911326051⟩⟩,
        ⟨⟨false,116915272455⟩,⟨false,117239504146⟩⟩,
        ⟨⟨true,11595345126⟩,⟨true,11553673429⟩⟩, ⟨⟨false,1176657245⟩,⟨false,1181854378⟩⟩,
        ⟨⟨true,122090398⟩,⟨true,121452811⟩⟩, ⟨⟨false,12736357⟩,⟨false,12814251⟩⟩,
        ⟨⟨true,1356337⟩,⟨true,1346375⟩⟩, ⟨⟨false,143535⟩,⟨false,145347⟩⟩,
        ⟨⟨true,15919⟩,⟨true,15068⟩⟩, ⟨⟨false,1397⟩,⟨false,2143⟩⟩, ⟨⟨true,538⟩,⟨false,192⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13987129908271⟩,⟨false,14000774748569⟩⟩, [
        ⟨⟨false,13928713630745⟩,⟨false,13942380355746⟩⟩,
        ⟨⟨true,1211259406772⟩,⟨true,1208891199662⟩⟩,
        ⟨⟨false,116355179659⟩,⟨false,116678674072⟩⟩,
        ⟨⟨true,11531511871⟩,⟨true,11489965109⟩⟩, ⟨⟨false,1170635440⟩,⟨false,1175814473⟩⟩,
        ⟨⟨true,121377807⟩,⟨true,120742640⟩⟩, ⟨⟨false,12668701⟩,⟨false,12746319⟩⟩,
        ⟨⟨true,1348140⟩,⟨true,1338171⟩⟩, ⟨⟨false,142729⟩,⟨false,144582⟩⟩,
        ⟨⟨true,15844⟩,⟨true,14949⟩⟩, ⟨⟨false,1373⟩,⟨false,2165⟩⟩, ⟨⟨true,553⟩,⟨false,226⟩⟩], [
        ⟨⟨false,13987129908271⟩,⟨false,14000774748569⟩⟩,
        ⟨⟨true,1217031435339⟩,⟨true,1214660214525⟩⟩,
        ⟨⟨false,116942976303⟩,⟨false,117267282926⟩⟩,
        ⟨⟨true,11592277777⟩,⟨true,11550595565⟩⟩, ⟨⟨false,1176997376⟩,⟨false,1182195956⟩⟩,
        ⟨⟨true,122052643⟩,⟨true,121414824⟩⟩, ⟨⟨false,12740537⟩,⟨false,12818500⟩⟩,
        ⟨⟨true,1355892⟩,⟨true,1345880⟩⟩, ⟨⟨false,143562⟩,⟨false,145423⟩⟩,
        ⟨⟨true,15935⟩,⟨true,15036⟩⟩, ⟨⟨false,1381⟩,⟨false,2175⟩⟩, ⟨⟨true,554⟩,⟨false,224⟩⟩,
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
        (hz : (⟨⟨false,274877906944⟩,⟨false,284694975049⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,274877906944⟩,⟨false,284694975049⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z70B0
