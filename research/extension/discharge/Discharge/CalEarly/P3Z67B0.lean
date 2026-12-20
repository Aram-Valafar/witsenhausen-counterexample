import Discharge.CalEarly.P3Z67D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z67B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z67D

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

private def midA : Iv := ⟨⟨false,22607430873494⟩,⟨false,22609468477075⟩⟩
private def halfA : Iv := ⟨⟨false,4012690964606⟩,⟨false,4012754112414⟩⟩
private def midB : Iv := ⟨⟨false,30696088533257⟩,⟨false,30697138908952⟩⟩
private def halfB : Iv := ⟨⟨false,4074916319464⟩,⟨false,4075966695159⟩⟩
private def midDiff : Iv := ⟨⟨true,8088657659767⟩,⟨true,8087670431875⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138702272036⟩,⟨true,4138648200849⟩⟩,
    ⟨⟨false,132012861109⟩,⟨false,132013782549⟩⟩, ⟨⟨false,1176295286⟩,⟨false,1176386092⟩⟩,
    ⟨⟨true,13617466⟩,⟨true,13617342⟩⟩, ⟨⟨true,1044519⟩,⟨true,1044427⟩⟩,
    ⟨⟨false,10922⟩,⟨false,10926⟩⟩, ⟨⟨false,1355⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138648968067⟩,⟨false,4138701540693⟩⟩,
    ⟨⟨false,129443176471⟩,⟨false,129479169490⟩⟩, ⟨⟨false,1411842194⟩,⟨false,1412509639⟩⟩,
    ⟨⟨true,11618081⟩,⟨true,11605696⟩⟩, ⟨⟨true,1225966⟩,⟨true,1224719⟩⟩,
    ⟨⟨false,4589⟩,⟨false,4611⟩⟩, ⟨⟨false,1815⟩,⟨false,1823⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1820219394046⟩,⟨false,1820817325244⟩⟩, [
        ⟨⟨false,1808799534322⟩,⟨false,1809403153479⟩⟩,
        ⟨⟨true,202866854891⟩,⟨true,202703236879⟩⟩,
        ⟨⟨false,22747210645⟩,⟨false,22776573351⟩⟩, ⟨⟨true,2560721306⟩,⟨true,2556159176⟩⟩,
        ⟨⟨false,287629911⟩,⟨false,288288340⟩⟩, ⟨⟨true,32499460⟩,⟨true,32408560⟩⟩,
        ⟨⟨false,3656421⟩,⟨false,3668627⟩⟩, ⟨⟨true,414678⟩,⟨true,413050⟩⟩,
        ⟨⟨false,46708⟩,⟨false,46946⟩⟩, ⟨⟨true,5341⟩,⟨true,5269⟩⟩,
        ⟨⟨false,576⟩,⟨false,627⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1820219394046⟩,⟨false,1820817325244⟩⟩,
        ⟨⟨true,204150137527⟩,⟨true,203986524397⟩⟩,
        ⟨⟨false,22891612778⟩,⟨false,22921047775⟩⟩, ⟨⟨true,2577008402⟩,⟨true,2572429751⟩⟩,
        ⟨⟨false,289465626⟩,⟨false,290126880⟩⟩, ⟨⟨true,32707271⟩,⟨true,32615940⟩⟩,
        ⟨⟨false,3679877⟩,⟨false,3692144⟩⟩, ⟨⟨true,417343⟩,⟨true,415707⟩⟩,
        ⟨⟨false,47010⟩,⟨false,47251⟩⟩, ⟨⟨true,5375⟩,⟨true,5303⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3146331057908⟩,⟨false,3147314257751⟩⟩, [
        ⟨⟨false,3128599034128⟩,⟨false,3129592041196⟩⟩,
        ⟨⟨true,331715641990⟩,⟨true,331444073961⟩⟩,
        ⟨⟨false,35328355830⟩,⟨false,35375272784⟩⟩, ⟨⟨true,3794860090⟩,⟨true,3787876998⟩⟩,
        ⟨⟨false,408433429⟩,⟨false,409399852⟩⟩, ⟨⟨true,44405822⟩,⟨true,44277543⟩⟩,
        ⟨⟨false,4824560⟩,⟨false,4841194⟩⟩, ⟨⟨true,530367⟩,⟨true,528199⟩⟩,
        ⟨⟨false,58061⟩,⟨false,58397⟩⟩, ⟨⟨true,6497⟩,⟨true,6371⟩⟩,
        ⟨⟨false,665⟩,⟨false,764⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3146331057908⟩,⟨false,3147314257751⟩⟩,
        ⟨⟨true,333616851716⟩,⟨true,333345338944⟩⟩,
        ⟨⟨false,35533367977⟩,⟨false,35580387691⟩⟩, ⟨⟨true,3817108742⟩,⟨true,3810102582⟩⟩,
        ⟨⟨false,410855247⟩,⟨false,411825496⟩⟩, ⟨⟨true,44671551⟩,⟨true,44542704⟩⟩,
        ⟨⟨false,4853726⟩,⟨false,4870431⟩⟩, ⟨⟨true,533599⟩,⟨true,531420⟩⟩,
        ⟨⟨false,58418⟩,⟨false,58759⟩⟩, ⟨⟨true,6534⟩,⟨true,6410⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4104459293687⟩,⟨false,4105684519626⟩⟩, [
        ⟨⟨false,4083423698739⟩,⟨false,4084661532915⟩⟩,
        ⟨⟨true,410995554907⟩,⟨true,410653086073⟩⟩,
        ⟨⟨false,41916078197⟩,⟨false,41973218469⟩⟩, ⟨⟨true,4345359293⟩,⟨true,4337153010⟩⟩,
        ⟨⟨false,454345032⟩,⟨false,455445558⟩⟩, ⟨⟨true,48266706⟩,⟨true,48124423⟩⟩,
        ⟨⟨false,5147638⟩,⟨false,5165717⟩⟩, ⟨⟨true,557722⟩,⟨true,555383⟩⟩,
        ⟨⟨false,60331⟩,⟨false,60729⟩⟩, ⟨⟨true,6717⟩,⟨true,6540⟩⟩,
        ⟨⟨false,657⟩,⟨false,805⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4104459293687⟩,⟨false,4105684519626⟩⟩,
        ⟨⟨true,413172167075⟩,⟨true,412829800556⟩⟩,
        ⟨⟨false,42144114145⟩,⟨false,42201369238⟩⟩, ⟨⟨true,4369539489⟩,⟨true,4361307748⟩⟩,
        ⟨⟨false,456928875⟩,⟨false,458033550⟩⟩, ⟨⟨true,48546115⟩,⟨true,48403221⟩⟩,
        ⟨⟨false,5177954⟩,⟨false,5196110⟩⟩, ⟨⟨true,561051⟩,⟨true,558699⟩⟩,
        ⟨⟨false,60698⟩,⟨false,61099⟩⟩, ⟨⟨true,6755⟩,⟨true,6581⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4790981150775⟩,⟨false,4792353792176⟩⟩, [
        ⟨⟨false,4768337801748⟩,⟨false,4769724836539⟩⟩,
        ⟨⟨true,457820245438⟩,⟨true,457431287234⟩⟩,
        ⟨⟨false,45123102071⟩,⟨false,45186001018⟩⟩, ⟨⟨true,4566627547⟩,⟨true,4557842255⟩⟩,
        ⟨⟨false,469587059⟩,⟨false,470740625⟩⟩, ⟨⟨true,49327765⟩,⟨true,49180847⟩⟩,
        ⟨⟨false,5221097⟩,⟨false,5239594⟩⟩, ⟨⟨true,562902⟩,⟨true,560487⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61116⟩⟩, ⟨⟨true,6766⟩,⟨true,6541⟩⟩,
        ⟨⟨false,641⟩,⟨false,837⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4790981150775⟩,⟨false,4792353792176⟩⟩,
        ⟨⟨true,460107463986⟩,⟨true,459718638840⟩⟩,
        ⟨⟨false,45358779286⟩,⟨false,45421797487⟩⟩, ⟨⟨true,4591338143⟩,⟨true,4582526618⟩⟩,
        ⟨⟨false,472207741⟩,⟨false,473365539⟩⟩, ⟨⟨true,49609754⟩,⟨true,49462216⟩⟩,
        ⟨⟨false,5251592⟩,⟨false,5270168⟩⟩, ⟨⟨true,566243⟩,⟨true,563815⟩⟩,
        ⟨⟨false,61034⟩,⟨false,61487⟩⟩, ⟨⟨true,6804⟩,⟨true,6582⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5278815395473⟩,⟨false,5280274334707⟩⟩, [
        ⟨⟨false,5255466889408⟩,⟨false,5256941273864⟩⟩,
        ⟨⟨true,483946273297⟩,⟨true,483526812223⟩⟩,
        ⟨⟨false,46529775325⟩,⟨false,46595766317⟩⟩, ⟨⟨true,4643163627⟩,⟨true,4634129055⟩⟩,
        ⟨⟨false,473748478⟩,⟨false,474920287⟩⟩, ⟨⟨true,49557324⟩,⟨true,49409109⟩⟩,
        ⟨⟨false,5233669⟩,⟨false,5252283⟩⟩, ⟨⟨true,563629⟩,⟨true,561161⟩⟩,
        ⟨⟨false,60681⟩,⟨false,61179⟩⟩, ⟨⟨true,6798⟩,⟨true,6525⟩⟩,
        ⟨⟨false,625⟩,⟨false,869⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5278815395473⟩,⟨false,5280274334707⟩⟩,
        ⟨⟨true,486271718302⟩,⟨true,485852405995⟩⟩,
        ⟨⟨false,46767538649⟩,⟨false,46833650372⟩⟩, ⟨⟨true,4667988872⟩,⟨true,4658927857⟩⟩,
        ⟨⟨false,476375470⟩,⟨false,477551533⟩⟩, ⟨⟨true,49839664⟩,⟨true,49690830⟩⟩,
        ⟨⟨false,5264185⟩,⟨false,5282879⟩⟩, ⟨⟨true,566972⟩,⟨true,564489⟩⟩,
        ⟨⟨false,61049⟩,⟨false,61550⟩⟩, ⟨⟨true,6836⟩,⟨true,6566⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5622592842875⟩,⟨false,5624099608004⟩⟩, [
        ⟨⟨false,5598982246384⟩,⟨false,5600505011843⟩⟩,
        ⟨⟨true,497285620439⟩,⟨true,496846070043⟩⟩,
        ⟨⟨false,47052423422⟩,⟨false,47119952445⟩⟩, ⟨⟨true,4663999289⟩,⟨true,4654872490⟩⟩,
        ⟨⟨false,474580601⟩,⟨false,475757442⟩⟩, ⟨⟨true,49591312⟩,⟨true,49442809⟩⟩,
        ⟨⟨false,5235026⟩,⟨false,5253699⟩⟩, ⟨⟨true,563710⟩,⟨true,561193⟩⟩,
        ⟨⟨false,60665⟩,⟨false,61211⟩⟩, ⟨⟨true,6830⟩,⟨true,6509⟩⟩,
        ⟨⟨false,609⟩,⟨false,901⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5622592842875⟩,⟨false,5624099608004⟩⟩,
        ⟨⟨true,499621461419⟩,⟨true,499182065820⟩⟩,
        ⟨⟨false,47290604026⟩,⟨false,47358254204⟩⟩, ⟨⟨true,4688841483⟩,⟨true,4679688203⟩⟩,
        ⟨⟨false,477208284⟩,⟨false,478389382⟩⟩, ⟨⟨true,49873682⟩,⟨true,49724560⟩⟩,
        ⟨⟨false,5265542⟩,⟨false,5284295⟩⟩, ⟨⟨true,567053⟩,⟨true,564521⟩⟩,
        ⟨⟨false,61033⟩,⟨false,61582⟩⟩, ⟨⟨true,6868⟩,⟨true,6550⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5862846310886⟩,⟨false,5864377434011⟩⟩, [
        ⟨⟨false,5839164579604⟩,⟨false,5840711943508⟩⟩,
        ⟨⟨true,503041325969⟩,⟨true,502588451707⟩⟩,
        ⟨⟨false,47194098982⟩,⟨false,47262288234⟩⟩, ⟨⟨true,4667619350⟩,⟨true,4658466921⟩⟩,
        ⟨⟨false,474674009⟩,⟨false,475851792⟩⟩, ⟨⟨true,49593841⟩,⟨true,49445267⟩⟩,
        ⟨⟨false,5235069⟩,⟨false,5253790⟩⟩, ⟨⟨true,563742⟩,⟨true,561177⟩⟩,
        ⟨⟨false,60649⟩,⟨false,61243⟩⟩, ⟨⟨true,6862⟩,⟨true,6493⟩⟩,
        ⟨⟨false,593⟩,⟨false,933⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5862846310886⟩,⟨false,5864377434011⟩⟩,
        ⟨⟨true,505378970189⟩,⟨true,504926252101⟩⟩,
        ⟨⟨false,47432326489⟩,⟨false,47500636985⟩⟩, ⟨⟨true,4692462793⟩,⟨true,4683283878⟩⟩,
        ⟨⟨false,477301728⟩,⟨false,478483766⟩⟩, ⟨⟨true,49876213⟩,⟨true,49727018⟩⟩,
        ⟨⟨false,5265585⟩,⟨false,5284386⟩⟩, ⟨⟨true,567085⟩,⟨true,564505⟩⟩,
        ⟨⟨false,61017⟩,⟨false,61614⟩⟩, ⟨⟨true,6900⟩,⟨true,6534⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6029359688771⟩,⟨false,6030901418350⟩⟩, [
        ⟨⟨false,6005669642612⟩,⟨false,6007227669506⟩⟩,
        ⟨⟨true,504544735918⟩,⟨true,504082936940⟩⟩,
        ⟨⟨false,47210578930⟩,⟨false,47278953444⟩⟩, ⟨⟨true,4667823939⟩,⟨true,4658668112⟩⟩,
        ⟨⟨false,474676594⟩,⟨false,475854472⟩⟩, ⟨⟨true,49593904⟩,⟨true,49445281⟩⟩,
        ⟨⟨false,5235053⟩,⟨false,5253822⟩⟩, ⟨⟨true,563774⟩,⟨true,561161⟩⟩,
        ⟨⟨false,60633⟩,⟨false,61275⟩⟩, ⟨⟨true,6894⟩,⟨true,6477⟩⟩,
        ⟨⟨false,577⟩,⟨false,965⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6029359688771⟩,⟨false,6030901418350⟩⟩,
        ⟨⟨true,506882481590⟩,⟨true,506420838778⟩⟩,
        ⟨⟨false,47448807749⟩,⟨false,47517303512⟩⟩, ⟨⟨true,4692667401⟩,⟨true,4683485088⟩⟩,
        ⟨⟨false,477304313⟩,⟨false,478486446⟩⟩, ⟨⟨true,49876276⟩,⟨true,49727032⟩⟩,
        ⟨⟨false,5265569⟩,⟨false,5284418⟩⟩, ⟨⟨true,567117⟩,⟨true,564489⟩⟩,
        ⟨⟨false,61001⟩,⟨false,61646⟩⟩, ⟨⟨true,6932⟩,⟨true,6518⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6143807551072⟩,⟨false,6145356528678⟩⟩, [
        ⟨⟨false,6120114364521⟩,⟨false,6121679668162⟩⟩,
        ⟨⟨true,503861306733⟩,⟨true,503393445238⟩⟩,
        ⟨⟨false,47216789994⟩,⟨false,47285246198⟩⟩, ⟨⟨true,4667760224⟩,⟨true,4658603156⟩⟩,
        ⟨⟨false,474677277⟩,⟨false,475855215⟩⟩, ⟨⟨true,49593917⟩,⟨true,49445246⟩⟩,
        ⟨⟨false,5235037⟩,⟨false,5253854⟩⟩, ⟨⟨true,563791⟩,⟨true,561130⟩⟩,
        ⟨⟨false,60617⟩,⟨false,61307⟩⟩, ⟨⟨true,6911⟩,⟨true,6446⟩⟩,
        ⟨⟨false,561⟩,⟨false,997⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6143807551072⟩,⟨false,6145356528678⟩⟩,
        ⟨⟨true,506199020093⟩,⟨true,505731315049⟩⟩,
        ⟨⟨false,47455019167⟩,⟨false,47523596620⟩⟩, ⟨⟨true,4692603682⟩,⟨true,4683420128⟩⟩,
        ⟨⟨false,477304996⟩,⟨false,478487189⟩⟩, ⟨⟨true,49876289⟩,⟨true,49726997⟩⟩,
        ⟨⟨false,5265553⟩,⟨false,5284450⟩⟩, ⟨⟨true,567134⟩,⟨true,564458⟩⟩,
        ⟨⟨false,60985⟩,⟨false,61678⟩⟩, ⟨⟨true,6949⟩,⟨true,6487⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6221816462364⟩,⟨false,6223373661852⟩⟩, [
        ⟨⟨false,6198105195575⟩,⟨false,6199678801163⟩⟩,
        ⟨⟨true,502220446020⟩,⟨true,501748402429⟩⟩,
        ⟨⟨false,47252781953⟩,⟨false,47321405370⟩⟩, ⟨⟨true,4666940546⟩,⟨true,4657777632⟩⟩,
        ⟨⟨false,474696557⟩,⟨false,475874708⟩⟩, ⟨⟨true,49593473⟩,⟨true,49444751⟩⟩,
        ⟨⟨false,5235027⟩,⟨false,5253892⟩⟩, ⟨⟨true,563807⟩,⟨true,561098⟩⟩,
        ⟨⟨false,60601⟩,⟨false,61339⟩⟩, ⟨⟨true,6927⟩,⟨true,6414⟩⟩,
        ⟨⟨false,545⟩,⟨false,1029⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6221816462364⟩,⟨false,6223373661852⟩⟩,
        ⟨⟨true,504557747493⟩,⟨true,504085861412⟩⟩,
        ⟨⟨false,47491020819⟩,⟨false,47559765490⟩⟩, ⟨⟨true,4691783770⟩,⟨true,4682594369⟩⟩,
        ⟨⟨false,477324280⟩,⟨false,478506686⟩⟩, ⟨⟨true,49875845⟩,⟨true,49726502⟩⟩,
        ⟨⟨false,5265543⟩,⟨false,5284488⟩⟩, ⟨⟨true,567150⟩,⟨true,564426⟩⟩,
        ⟨⟨false,60969⟩,⟨false,61710⟩⟩, ⟨⟨true,6965⟩,⟨true,6455⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6274547688743⟩,⟨false,6276112680517⟩⟩, [
        ⟨⟨false,6250801337429⟩,⟨false,6252382828293⟩⟩,
        ⟨⟨true,500314280318⟩,⟨true,499839315088⟩⟩,
        ⟨⟨false,47322733214⟩,⟨false,47391557005⟩⟩, ⟨⟨true,4664337335⟩,⟨true,4655163482⟩⟩,
        ⟨⟨false,474794717⟩,⟨false,475973463⟩⟩, ⟨⟨true,49589747⟩,⟨true,49440951⟩⟩,
        ⟨⟨false,5235148⟩,⟨false,5254061⟩⟩, ⟨⟨true,563823⟩,⟨true,561066⟩⟩,
        ⟨⟨false,60585⟩,⟨false,61371⟩⟩, ⟨⟨true,6943⟩,⟨true,6382⟩⟩,
        ⟨⟨false,529⟩,⟨false,1061⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6274547688743⟩,⟨false,6276112680517⟩⟩,
        ⟨⟨true,502650276133⟩,⟨true,502175470116⟩⟩,
        ⟨⟨false,47561021335⟩,⟨false,47629966369⟩⟩, ⟨⟨true,4689178679⟩,⟨true,4679978336⟩⟩,
        ⟨⟨false,477422512⟩,⟨false,478605516⟩⟩, ⟨⟨true,49872116⟩,⟨true,49722699⟩⟩,
        ⟨⟨false,5265664⟩,⟨false,5284657⟩⟩, ⟨⟨true,567166⟩,⟨true,564394⟩⟩,
        ⟨⟨false,60953⟩,⟨false,61742⟩⟩, ⟨⟨true,6981⟩,⟨true,6423⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6309896812238⟩,⟨false,6311468536627⟩⟩, [
        ⟨⟨false,6286103417367⟩,⟨false,6287691726667⟩⟩,
        ⟨⟨true,498500745029⟩,⟨true,498023716343⟩⟩,
        ⟨⟨false,47416570941⟩,⟨false,47485593243⟩⟩, ⟨⟨true,4659446933⟩,⟨true,4650258230⟩⟩,
        ⟨⟨false,475051357⟩,⟨false,476231161⟩⟩, ⟨⟨true,49576210⟩,⟨true,49427296⟩⟩,
        ⟨⟨false,5235845⟩,⟨false,5254810⟩⟩, ⟨⟨true,563808⟩,⟨true,561003⟩⟩,
        ⟨⟨false,60569⟩,⟨false,61403⟩⟩, ⟨⟨true,6959⟩,⟨true,6350⟩⟩,
        ⟨⟨false,513⟩,⟨false,1093⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6309896812238⟩,⟨false,6311468536627⟩⟩,
        ⟨⟨true,500834289244⟩,⟨true,500357421747⟩⟩,
        ⟨⟨false,47654987734⟩,⟨false,47724131289⟩⟩, ⟨⟨true,4684281481⟩,⟨true,4675066278⟩⟩,
        ⟨⟨false,477679514⟩,⟨false,478863574⟩⟩, ⟨⟨true,49858559⟩,⟨true,49709030⟩⟩,
        ⟨⟨false,5266362⟩,⟨false,5285406⟩⟩, ⟨⟨true,567151⟩,⟨true,564331⟩⟩,
        ⟨⟨false,60937⟩,⟨false,61774⟩⟩, ⟨⟨true,6997⟩,⟨true,6391⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6333397282290⟩,⟨false,6334974493063⟩⟩, [
        ⟨⟨false,6309551465433⟩,⟨false,6311145331306⟩⟩,
        ⟨⟨true,496938264516⟩,⟨true,496459766446⟩⟩,
        ⟨⟨false,47521136411⟩,⟨false,47590337604⟩⟩, ⟨⟨true,4652418748⟩,⟨true,4643212843⟩⟩,
        ⟨⟨false,475525757⟩,⟨false,476707095⟩⟩, ⟨⟨true,49544074⟩,⟨true,49394986⟩⟩,
        ⟨⟨false,5238010⟩,⟨false,5257035⟩⟩, ⟨⟨true,563681⟩,⟨true,560828⟩⟩,
        ⟨⟨false,60555⟩,⟨false,61437⟩⟩, ⟨⟨true,6975⟩,⟨true,6318⟩⟩,
        ⟨⟨false,497⟩,⟨false,1125⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6333397282290⟩,⟨false,6334974493063⟩⟩,
        ⟨⟨true,499268285373⟩,⟨true,498789950367⟩⟩,
        ⟨⟨false,47759791041⟩,⟨false,47829113527⟩⟩, ⟨⟨true,4677237173⟩,⟨true,4668004755⟩⟩,
        ⟨⟨false,478155012⟩,⟨false,479340608⟩⟩, ⟨⟨true,49826349⟩,⟨true,49676647⟩⟩,
        ⟨⟨false,5268530⟩,⟨false,5287633⟩⟩, ⟨⟨true,567024⟩,⟨true,564156⟩⟩,
        ⟨⟨false,60923⟩,⟨false,61808⟩⟩, ⟨⟨true,7013⟩,⟨true,6359⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6348891211569⟩,⟨false,6350472710555⟩⟩, [
        ⟨⟨false,6324993224191⟩,⟨false,6326591431083⟩⟩,
        ⟨⟨true,495672603982⟩,⟨true,495193043955⟩⟩,
        ⟨⟨false,47625170696⟩,⟨false,47694524424⟩⟩, ⟨⟨true,4643842614⟩,⟨true,4634618871⟩⟩,
        ⟨⟨false,476234768⟩,⟨false,477418023⟩⟩, ⟨⟨true,49485313⟩,⟨true,49335986⟩⟩,
        ⟨⟨false,5242875⟩,⟨false,5261965⟩⟩, ⟨⟨true,563296⟩,⟨true,560393⟩⟩,
        ⟨⟨false,60565⟩,⟨false,61495⟩⟩, ⟨⟨true,6991⟩,⟨true,6286⟩⟩,
        ⟨⟨false,481⟩,⟨false,1157⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6348891211569⟩,⟨false,6350472710555⟩⟩,
        ⟨⟨true,497998324075⟩,⟨true,497518928852⟩⟩,
        ⟨⟨false,47864180878⟩,⟨false,47933655985⟩⟩, ⟨⟨true,4668631555⟩,⟨true,4659381285⟩⟩,
        ⟨⟨false,478866471⟩,⟨false,480053990⟩⟩, ⟨⟨true,49767382⟩,⟨true,49617442⟩⟩,
        ⟨⟨false,5273412⟩,⟨false,5292581⟩⟩, ⟨⟨true,566638⟩,⟨true,563720⟩⟩,
        ⟨⟨false,60933⟩,⟨false,61867⟩⟩, ⟨⟨true,7029⟩,⟨true,6327⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6359021777552⟩,⟨false,6360606522239⟩⟩, [
        ⟨⟨false,6335075747884⟩,⟨false,6336677237590⟩⟩,
        ⟨⟨true,494691032542⟩,⟨true,494210691739⟩⟩,
        ⟨⟨false,47720925610⟩,⟨false,47790404736⟩⟩, ⟨⟨true,4634482216⟩,⟨true,4625241288⟩⟩,
        ⟨⟨false,477151671⟩,⟨false,478337089⟩⟩, ⟨⟨true,49395333⟩,⟨true,49245705⟩⟩,
        ⟨⟨false,5251703⟩,⟨false,5270870⟩⟩, ⟨⟨true,562447⟩,⟨true,559495⟩⟩,
        ⟨⟨false,60626⟩,⟨false,61605⟩⟩, ⟨⟨true,7007⟩,⟨true,6254⟩⟩,
        ⟨⟨false,465⟩,⟨false,1189⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6359021777552⟩,⟨false,6360606522239⟩⟩,
        ⟨⟨true,497012056222⟩,⟨true,496531881493⟩⟩,
        ⟨⟨false,47960395830⟩,⟨false,48029996463⟩⟩, ⟨⟨true,4659226000⟩,⟨true,4649958509⟩⟩,
        ⟨⟨false,479787814⟩,⟨false,480977503⟩⟩, ⟨⟨true,49676964⟩,⟨true,49526723⟩⟩,
        ⟨⟨false,5282284⟩,⟨false,5301532⟩⟩, ⟨⟨true,565785⟩,⟨true,562817⟩⟩,
        ⟨⟨false,60995⟩,⟨false,61978⟩⟩, ⟨⟨true,7045⟩,⟨true,6295⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6365590682368⟩,⟨false,6367177820222⟩⟩, [
        ⟨⟨false,6341602887952⟩,⟨false,6343206795260⟩⟩,
        ⟨⟨true,493954729904⟩,⟨true,493473817526⟩⟩,
        ⟨⟨false,47804112986⟩,⟨false,47873692412⟩⟩, ⟨⟨true,4625069275⟩,⟨true,4615812656⟩⟩,
        ⟨⟨false,478218420⟩,⟨false,479406131⟩⟩, ⟨⟨true,49274271⟩,⟨true,49124289⟩⟩,
        ⟨⟨false,5265444⟩,⟨false,5284699⟩⟩, ⟨⟨true,560904⟩,⟨true,557896⟩⟩,
        ⟨⟨false,60780⟩,⟨false,61808⟩⟩, ⟨⟨true,7011⟩,⟨true,6210⟩⟩,
        ⟨⟨false,449⟩,⟨false,1221⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6365590682368⟩,⟨false,6367177820222⟩⟩,
        ⟨⟨true,496271027633⟩,⟨true,495790282074⟩⟩,
        ⟨⟨false,48044118790⟩,⟨false,48113819901⟩⟩, ⟨⟨true,4649752267⟩,⟨true,4640469040⟩⟩,
        ⟨⟨false,480861472⟩,⟨false,482053463⟩⟩, ⟨⟨true,49555114⟩,⟨true,49404518⟩⟩,
        ⟨⟨false,5296113⟩,⟨false,5315451⟩⟩, ⟨⟨true,564231⟩,⟨true,561212⟩⟩,
        ⟨⟨false,61151⟩,⟨false,62182⟩⟩, ⟨⟨true,7048⟩,⟨true,6250⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5270076562762⟩,⟨false,5276423974329⟩⟩, [
        ⟨⟨false,5238250483921⟩,⟨false,5244602493572⟩⟩,
        ⟨⟨true,576884986318⟩,⟨true,575748716000⟩⟩,
        ⟨⟨false,63367165466⟩,⟨false,63541113763⟩⟩, ⟨⟨true,7008152790⟩,⟨true,6983519493⟩⟩,
        ⟨⟨false,770648812⟩,⟨false,773978384⟩⟩, ⟨⟨true,85590048⟩,⟨true,85153647⟩⟩,
        ⟨⟨false,9421188⟩,⟨false,9477185⟩⟩, ⟨⟨true,1050735⟩,⟨true,1043639⟩⟩,
        ⟨⟨false,115740⟩,⟨false,116656⟩⟩, ⟨⟨true,12983⟩,⟨true,12832⟩⟩,
        ⟨⟨false,1406⟩,⟨false,1467⟩⟩, ⟨⟨true,187⟩,⟨true,134⟩⟩], [
        ⟨⟨false,5270076562762⟩,⟨false,5276423974329⟩⟩,
        ⟨⟨true,580394708538⟩,⟨true,579256207126⟩⟩,
        ⟨⟨false,63754228902⟩,⟨false,63928729623⟩⟩, ⟨⟨true,7051017449⟩,⟨true,7026288811⟩⟩,
        ⟨⟨false,775380750⟩,⟨false,778724712⟩⟩, ⟨⟨true,86116269⟩,⟨true,85677840⟩⟩,
        ⟨⟨false,9479333⟩,⟨false,9535598⟩⟩, ⟨⟨true,1057226⟩,⟨true,1050096⟩⟩,
        ⟨⟨false,116456⟩,⟨false,117377⟩⟩, ⟨⟨true,13064⟩,⟨true,12913⟩⟩,
        ⟨⟨false,1411⟩,⟨false,1478⟩⟩, ⟨⟨true,188⟩,⟨true,135⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8607304062325⟩,⟨false,8617175244799⟩⟩, [
        ⟨⟨false,8560154402239⟩,⟨false,8570036276092⟩⟩,
        ⟨⟨true,895654928751⟩,⟨true,893916916257⟩⟩,
        ⟨⟨false,93895625113⟩,⟨false,94153029401⟩⟩, ⟨⟨true,9953104689⟩,⟨true,9917936558⟩⟩,
        ⟨⟨false,1053199609⟩,⟨false,1057789547⟩⟩, ⟨⟨true,112988885⟩,⟨true,112406775⟩⟩,
        ⟨⟨false,12054280⟩,⟨false,12126751⟩⟩, ⟨⟨true,1307398⟩,⟨true,1298445⟩⟩,
        ⟨⟨false,140423⟩,⟨false,141573⟩⟩, ⟨⟨true,15428⟩,⟨true,15205⟩⟩,
        ⟨⟨false,1615⟩,⟨false,1728⟩⟩, ⟨⟨true,236⟩,⟨true,132⟩⟩], [
        ⟨⟨false,8607304062325⟩,⟨false,8617175244799⟩⟩,
        ⟨⟨true,900638248980⟩,⟨true,898897331928⟩⟩,
        ⟨⟨false,94424515429⟩,⟨false,94682660159⟩⟩, ⟨⟨true,10009679428⟩,⟨true,9974385744⟩⟩,
        ⟨⟨false,1059253261⟩,⟨false,1063861690⟩⟩, ⟨⟨true,113643528⟩,⟨true,113058880⟩⟩,
        ⟨⟨false,12124822⟩,⟨false,12197625⟩⟩, ⟨⟨true,1315100⟩,⟨true,1306106⟩⟩,
        ⟨⟨false,141256⟩,⟨false,142415⟩⟩, ⟨⟨true,15520⟩,⟨true,15298⟩⟩,
        ⟨⟨false,1620⟩,⟨false,1740⟩⟩, ⟨⟨true,237⟩,⟨true,133⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10702516848679⟩,⟨false,10714289312846⟩⟩, [
        ⟨⟨false,10648380037279⟩,⟨false,10660168015058⟩⟩,
        ⟨⟨true,1066288864239⟩,⟨true,1064238292010⟩⟩,
        ⟨⟨false,107822254920⟩,⟨false,108118318901⟩⟩,
        ⟨⟨true,11098908301⟩,⟨true,11059475899⟩⟩, ⟨⟨false,1146995483⟩,⟨false,1152027612⟩⟩,
        ⟨⟨true,120758096⟩,⟨true,120131827⟩⟩, ⟨⟨false,12691973⟩,⟨false,12768766⟩⟩,
        ⟨⟨true,1360586⟩,⟨true,1351189⟩⟩, ⟨⟨false,144777⟩,⟨false,146009⟩⟩,
        ⟨⟨true,15820⟩,⟨true,15544⟩⟩, ⟨⟨false,1620⟩,⟨false,1782⟩⟩, ⟨⟨true,268⟩,⟨true,116⟩⟩], [
        ⟨⟨false,10702516848679⟩,⟨false,10714289312846⟩⟩,
        ⟨⟨true,1071845065797⟩,⟨true,1069791435130⟩⟩,
        ⟨⟨false,108398204376⟩,⟨false,108695067424⟩⟩,
        ⟨⟨true,11159367564⟩,⟨true,11119800923⟩⟩, ⟨⟨false,1153369093⟩,⟨false,1158420748⟩⟩,
        ⟨⟨true,121439324⟩,⟨true,120810403⟩⟩, ⟨⟨false,12764706⟩,⟨false,12841847⟩⟩,
        ⟨⟨true,1368470⟩,⟨true,1359034⟩⟩, ⟨⟨false,145624⟩,⟨false,146865⟩⟩,
        ⟨⟨true,15914⟩,⟨true,15639⟩⟩, ⟨⟨false,1625⟩,⟨false,1795⟩⟩, ⟨⟨true,269⟩,⟨true,117⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12006715930173⟩,⟨false,12019478352343⟩⟩, [
        ⟨⟨false,11949615205436⟩,⟨false,11962396260018⟩⟩,
        ⟨⟨true,1153974933453⟩,⟨true,1151764657216⟩⟩,
        ⟨⟨false,113731531890⟩,⟨false,114044805856⟩⟩,
        ⟨⟨true,11500933161⟩,⟨true,11459888405⟩⟩, ⟨⟨false,1174223641⟩,⟨false,1179396516⟩⟩,
        ⟨⟨true,122627780⟩,⟨true,121989710⟩⟩, ⟨⟨false,12819150⟩,⟨false,12896933⟩⟩,
        ⟨⟨true,1369416⟩,⟨true,1359905⟩⟩, ⟨⟨false,145354⟩,⟨false,146640⟩⟩,
        ⟨⟨true,15887⟩,⟨true,15562⟩⟩, ⟨⟨false,1604⟩,⟨false,1814⟩⟩, ⟨⟨true,300⟩,⟨true,100⟩⟩], [
        ⟨⟨false,12006715930173⟩,⟨false,12019478352343⟩⟩,
        ⟨⟨true,1159731983522⟩,⟨true,1157518636158⟩⟩,
        ⟨⟨false,114321138323⟩,⟨false,114635227806⟩⟩,
        ⟨⟨true,11562326518⟩,⟨true,11521145310⟩⟩, ⟨⟨false,1180661049⟩,⟨false,1185853678⟩⟩,
        ⟨⟨true,123313413⟩,⟨true,122672666⟩⟩, ⟨⟨false,12892183⟩,⟨false,12970320⟩⟩,
        ⟨⟨true,1377323⟩,⟨true,1367768⟩⟩, ⟨⟨false,146201⟩,⟨false,147498⟩⟩,
        ⟨⟨true,15981⟩,⟨true,15657⟩⟩, ⟨⟨false,1609⟩,⟨false,1827⟩⟩, ⟨⟨true,301⟩,⟨true,101⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12811599524316⟩,⟨false,12824853519593⟩⟩, [
        ⟨⟨false,12753364566494⟩,⟨false,12766638926010⟩⟩,
        ⟨⟨true,1196560217575⟩,⟨true,1194269552344⟩⟩,
        ⟨⟨false,115993005072⟩,⟨false,116313535904⟩⟩,
        ⟨⟨true,11622516601⟩,⟨true,11580919071⟩⟩, ⟨⟨false,1180737726⟩,⟨false,1185949497⟩⟩,
        ⟨⟨true,122982909⟩,⟨true,122342196⟩⟩, ⟨⟨false,12838308⟩,⟨false,12916293⟩⟩,
        ⟨⟨true,1370498⟩,⟨true,1360930⟩⟩, ⟨⟨false,145387⟩,⟨false,146723⟩⟩,
        ⟨⟨true,15919⟩,⟨true,15546⟩⟩, ⟨⟨false,1588⟩,⟨false,1846⟩⟩, ⟨⟨true,332⟩,⟨true,84⟩⟩], [
        ⟨⟨false,12811599524316⟩,⟨false,12824853519593⟩⟩,
        ⟨⟨true,1202377960373⟩,⟨true,1200084233859⟩⟩,
        ⟨⟨false,116585878644⟩,⟨false,116907229045⟩⟩,
        ⟨⟨true,11684087229⟩,⟨true,11642352770⟩⟩, ⟨⟨false,1187184750⟩,⟨false,1192416314⟩⟩,
        ⟨⟨true,123669071⟩,⟨true,123025677⟩⟩, ⟨⟨false,12911369⟩,⟨false,12989709⟩⟩,
        ⟨⟨true,1378407⟩,⟨true,1368793⟩⟩, ⟨⟨false,146234⟩,⟨false,147581⟩⟩,
        ⟨⟨true,16013⟩,⟨true,15641⟩⟩, ⟨⟨false,1593⟩,⟨false,1859⟩⟩, ⟨⟨true,333⟩,⟨true,85⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13304087566979⟩,⟨false,13317569334130⟩⟩, [
        ⟨⟨false,13245483895148⟩,⟨false,13258986849089⟩⟩,
        ⟨⟨true,1215507882628⟩,⟨true,1213177094009⟩⟩,
        ⟨⟨false,116727909576⟩,⟨false,117051267566⟩⟩,
        ⟨⟨true,11651559207⟩,⟨true,11609798778⟩⟩, ⟨⟨false,1181884322⟩,⟨false,1187104726⟩⟩,
        ⟨⟨true,123029318⟩,⟨true,122388139⟩⟩, ⟨⟨false,12840146⟩,⟨false,12918194⟩⟩,
        ⟨⟨true,1370599⟩,⟨true,1360982⟩⟩, ⟨⟨false,145371⟩,⟨false,146755⟩⟩,
        ⟨⟨true,15951⟩,⟨true,15530⟩⟩, ⟨⟨false,1572⟩,⟨false,1878⟩⟩, ⟨⟨true,364⟩,⟨true,68⟩⟩], [
        ⟨⟨false,13304087566979⟩,⟨false,13317569334130⟩⟩,
        ⟨⟨true,1221340108756⟩,⟨true,1219006264818⟩⟩,
        ⟨⟨false,117321358410⟩,⟨false,117645536823⟩⟩,
        ⟨⟨true,11713152971⟩,⟨true,11671255534⟩⟩, ⟨⟨false,1188332274⟩,⟨false,1193572482⟩⟩,
        ⟨⟨true,123715520⟩,⟨true,123071658⟩⟩, ⟨⟨false,12913207⟩,⟨false,12991611⟩⟩,
        ⟨⟨true,1378508⟩,⟨true,1368845⟩⟩, ⟨⟨false,146218⟩,⟨false,147613⟩⟩,
        ⟨⟨true,16045⟩,⟨true,15625⟩⟩, ⟨⟨false,1577⟩,⟨false,1891⟩⟩, ⟨⟨true,365⟩,⟨true,69⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13602853953607⟩,⟨false,13616429627955⟩⟩, [
        ⟨⟨false,13544162140389⟩,⟨false,13557759312158⟩⟩,
        ⟨⟨true,1222659381797⟩,⟨true,1220308490617⟩⟩,
        ⟨⟨false,116903375325⟩,⟨false,117227688646⟩⟩,
        ⟨⟨true,11656029136⟩,⟨true,11614232349⟩⟩, ⟨⟨false,1181998935⟩,⟨false,1187220634⟩⟩,
        ⟨⟨true,123032400⟩,⟨true,122391140⟩⟩, ⟨⟨false,12840204⟩,⟨false,12918301⟩⟩,
        ⟨⟨true,1370631⟩,⟨true,1360966⟩⟩, ⟨⟨false,145355⟩,⟨false,146787⟩⟩,
        ⟨⟨true,15983⟩,⟨true,15514⟩⟩, ⟨⟨false,1556⟩,⟨false,1910⟩⟩, ⟨⟨true,396⟩,⟨true,52⟩⟩], [
        ⟨⟨false,13602853953607⟩,⟨false,13616429627955⟩⟩,
        ⟨⟨true,1228493833456⟩,⟨true,1226139888387⟩⟩,
        ⟨⟨false,117496881731⟩,⟨false,117822015609⟩⟩,
        ⟨⟨true,11717624427⟩,⟨true,11675690626⟩⟩, ⟨⟨false,1188446927⟩,⟨false,1193688434⟩⟩,
        ⟨⟨true,123718603⟩,⟨true,123074661⟩⟩, ⟨⟨false,12913265⟩,⟨false,12991718⟩⟩,
        ⟨⟨true,1378540⟩,⟨true,1368829⟩⟩, ⟨⟨false,146202⟩,⟨false,147645⟩⟩,
        ⟨⟨true,16077⟩,⟨true,15609⟩⟩, ⟨⟨false,1561⟩,⟨false,1923⟩⟩, ⟨⟨true,397⟩,⟨true,53⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13782551110717⟩,⟨false,13796156652707⟩⟩, [
        ⟨⟨false,13723849942772⟩,⟨false,13737477045988⟩⟩,
        ⟨⟨true,1224332031932⟩,⟨true,1221970832865⟩⟩,
        ⟨⟨false,116921911513⟩,⟨false,117246442316⟩⟩,
        ⟨⟨true,11656260612⟩,⟨true,11614459815⟩⟩, ⟨⟨false,1182001866⟩,⟨false,1187223672⟩⟩,
        ⟨⟨true,123032467⟩,⟨true,122391159⟩⟩, ⟨⟨false,12840188⟩,⟨false,12918333⟩⟩,
        ⟨⟨true,1370663⟩,⟨true,1360950⟩⟩, ⟨⟨false,145339⟩,⟨false,146819⟩⟩,
        ⟨⟨true,16015⟩,⟨true,15498⟩⟩, ⟨⟨false,1540⟩,⟨false,1942⟩⟩, ⟨⟨true,428⟩,⟨true,36⟩⟩], [
        ⟨⟨false,13782551110717⟩,⟨false,13796156652707⟩⟩,
        ⟨⟨true,1230166598339⟩,⟨true,1227802345368⟩⟩,
        ⟨⟨false,117515419410⟩,⟨false,117840770776⟩⟩,
        ⟨⟨true,11717855924⟩,⟨true,11675918113⟩⟩, ⟨⟨false,1188449858⟩,⟨false,1193691472⟩⟩,
        ⟨⟨true,123718670⟩,⟨true,123074680⟩⟩, ⟨⟨false,12913249⟩,⟨false,12991750⟩⟩,
        ⟨⟨true,1378572⟩,⟨true,1368813⟩⟩, ⟨⟨false,146186⟩,⟨false,147677⟩⟩,
        ⟨⟨true,16109⟩,⟨true,15593⟩⟩, ⟨⟨false,1545⟩,⟨false,1955⟩⟩, ⟨⟨true,429⟩,⟨true,37⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13889701557372⟩,⟨false,13903323909692⟩⟩, [
        ⟨⟨false,13830997841771⟩,⟨false,13844641781182⟩⟩,
        ⟨⟨true,1223753285338⟩,⟨true,1221386138208⟩⟩,
        ⟨⟨false,116926944686⟩,⟨false,117251547819⟩⟩,
        ⟨⟨true,11656211379⟩,⟨true,11614409542⟩⟩, ⟨⟨false,1182002365⟩,⟨false,1187224228⟩⟩,
        ⟨⟨true,123032482⟩,⟨true,122391126⟩⟩, ⟨⟨false,12840172⟩,⟨false,12918365⟩⟩,
        ⟨⟨true,1370680⟩,⟨true,1360919⟩⟩, ⟨⟨false,145323⟩,⟨false,146851⟩⟩,
        ⟨⟨true,16032⟩,⟨true,15467⟩⟩, ⟨⟨false,1524⟩,⟨false,1974⟩⟩, ⟨⟨true,445⟩,⟨true,5⟩⟩], [
        ⟨⟨false,13889701557372⟩,⟨false,13903323909692⟩⟩,
        ⟨⟨true,1229587826755⟩,⟨true,1227217625951⟩⟩,
        ⟨⟨false,117520452843⟩,⟨false,117845876543⟩⟩,
        ⟨⟨true,11717806687⟩,⟨true,11675867837⟩⟩, ⟨⟨false,1188450357⟩,⟨false,1193692028⟩⟩,
        ⟨⟨true,123718685⟩,⟨true,123074647⟩⟩, ⟨⟨false,12913233⟩,⟨false,12991782⟩⟩,
        ⟨⟨true,1378589⟩,⟨true,1368782⟩⟩, ⟨⟨false,146170⟩,⟨false,147709⟩⟩,
        ⟨⟨true,16126⟩,⟨true,15562⟩⟩, ⟨⟨false,1529⟩,⟨false,1987⟩⟩, ⟨⟨true,446⟩,⟨true,6⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13953042397773⟩,⟨false,13966684710358⟩⟩, [
        ⟨⟨false,13894325132215⟩,⟨false,13907989099753⟩⟩,
        ⟨⟨true,1222474788674⟩,⟨true,1220103678332⟩⟩,
        ⟨⟨false,116953898756⟩,⟨false,117278651135⟩⟩,
        ⟨⟨true,11655620320⟩,⟨true,11613813615⟩⟩, ⟨⟨false,1182015766⟩,⟨false,1187237810⟩⟩,
        ⟨⟨true,123032193⟩,⟨true,122390784⟩⟩, ⟨⟨false,12840158⟩,⟨false,12918400⟩⟩,
        ⟨⟨true,1370696⟩,⟨true,1360887⟩⟩, ⟨⟨false,145307⟩,⟨false,146883⟩⟩,
        ⟨⟨true,16048⟩,⟨true,15435⟩⟩, ⟨⟨false,1508⟩,⟨false,2006⟩⟩, ⟨⟨true,461⟩,⟨false,27⟩⟩], [
        ⟨⟨false,13953042397773⟩,⟨false,13966684710358⟩⟩,
        ⟨⟨true,1228309032917⟩,⟨true,1225934869685⟩⟩,
        ⟨⟨false,117547413662⟩,⟨false,117872986604⟩⟩,
        ⟨⟨true,11717215470⟩,⟨true,11675271751⟩⟩, ⟨⟨false,1188463760⟩,⟨false,1193705615⟩⟩,
        ⟨⟨true,123718395⟩,⟨true,123074305⟩⟩, ⟨⟨false,12913219⟩,⟨false,12991817⟩⟩,
        ⟨⟨true,1378605⟩,⟨true,1368750⟩⟩, ⟨⟨false,146154⟩,⟨false,147741⟩⟩,
        ⟨⟨true,16142⟩,⟨true,15530⟩⟩, ⟨⟨false,1513⟩,⟨false,2019⟩⟩, ⟨⟨true,462⟩,⟨false,26⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13990165658899⟩,⟨false,14003825711300⟩⟩, [
        ⟨⟨false,13931425174015⟩,⟨false,13945106950655⟩⟩,
        ⟨⟨true,1221174216241⟩,⟨true,1218800348350⟩⟩,
        ⟨⟨false,117000165078⟩,⟨false,117325092931⟩⟩,
        ⟨⟨true,11653950536⟩,⟨true,11612134858⟩⟩, ⟨⟨false,1182076848⟩,⟨false,1187299360⟩⟩,
        ⟨⟨true,123029953⟩,⟨true,122388476⟩⟩, ⟨⟨false,12840218⟩,⟨false,12918509⟩⟩,
        ⟨⟨true,1370712⟩,⟨true,1360855⟩⟩, ⟨⟨false,145291⟩,⟨false,146915⟩⟩,
        ⟨⟨true,16064⟩,⟨true,15403⟩⟩, ⟨⟨false,1492⟩,⟨false,2038⟩⟩, ⟨⟨true,477⟩,⟨false,59⟩⟩], [
        ⟨⟨false,13990165658899⟩,⟨false,14003825711300⟩⟩,
        ⟨⟨true,1227007622549⟩,⟨true,1224630702804⟩⟩,
        ⟨⟨false,117593710650⟩,⟨false,117919459071⟩⟩,
        ⟨⟨true,11715544548⟩,⟨true,11673591857⟩⟩, ⟨⟨false,1188524887⟩,⟨false,1193767207⟩⟩,
        ⟨⟨true,123716153⟩,⟨true,123071994⟩⟩, ⟨⟨false,12913279⟩,⟨false,12991926⟩⟩,
        ⟨⟨true,1378621⟩,⟨true,1368718⟩⟩, ⟨⟨false,146138⟩,⟨false,147773⟩⟩,
        ⟨⟨true,16158⟩,⟨true,15498⟩⟩, ⟨⟨false,1497⟩,⟨false,2051⟩⟩, ⟨⟨true,478⟩,⟨false,58⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14011737185528⟩,⟨false,14025411153736⟩⟩, [
        ⟨⟨false,13952969484896⟩,⟨false,13966665231345⟩⟩,
        ⟨⟨true,1220096955667⟩,⟨true,1217721127001⟩⟩,
        ⟨⟨false,117054422896⟩,⟨false,117379519606⟩⟩,
        ⟨⟨true,11651197717⟩,⟨true,11609370066⟩⟩, ⟨⟨false,1182217507⟩,⟨false,1187440837⟩⟩,
        ⟨⟨true,123022739⟩,⟨true,122381164⟩⟩, ⟨⟨false,12840571⟩,⟨false,12918911⟩⟩,
        ⟨⟨true,1370717⟩,⟨true,1360812⟩⟩, ⟨⟨false,145275⟩,⟨false,146947⟩⟩,
        ⟨⟨true,16080⟩,⟨true,15371⟩⟩, ⟨⟨false,1476⟩,⟨false,2070⟩⟩, ⟨⟨true,493⟩,⟨false,91⟩⟩], [
        ⟨⟨false,14011737185528⟩,⟨false,14025411153736⟩⟩,
        ⟨⟨true,1225928981220⟩,⟨true,1223550101593⟩⟩,
        ⟨⟨false,117648039030⟩,⟨false,117973956347⟩⟩,
        ⟨⟨true,11712788097⟩,⟨true,11670823429⟩⟩, ⟨⟨false,1188665733⟩,⟨false,1193908873⟩⟩,
        ⟨⟨true,123708926⟩,⟨true,123064673⟩⟩, ⟨⟨false,12913633⟩,⟨false,12992329⟩⟩,
        ⟨⟨true,1378626⟩,⟨true,1368675⟩⟩, ⟨⟨false,146122⟩,⟨false,147805⟩⟩,
        ⟨⟨true,16174⟩,⟨true,15466⟩⟩, ⟨⟨false,1481⟩,⟨false,2083⟩⟩, ⟨⟨true,494⟩,⟨false,90⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14024164809478⟩,⟨false,14037848929104⟩⟩, [
        ⟨⟨false,13965370693389⟩,⟨false,13979076626745⟩⟩,
        ⟨⟨true,1219290554990⟩,⟨true,1216913304162⟩⟩,
        ⟨⟨false,117107087415⟩,⟨false,117432331869⟩⟩,
        ⟨⟨true,11647743198⟩,⟨true,11605902270⟩⟩, ⟨⟨false,1182445082⟩,⟨false,1187669548⟩⟩,
        ⟨⟨true,123007703⟩,⟨true,122365994⟩⟩, ⟨⟨false,12841549⟩,⟨false,12919942⟩⟩,
        ⟨⟨true,1370674⟩,⟨true,1360721⟩⟩, ⟨⟨false,145259⟩,⟨false,146979⟩⟩,
        ⟨⟨true,16096⟩,⟨true,15339⟩⟩, ⟨⟨false,1460⟩,⟨false,2102⟩⟩, ⟨⟨true,509⟩,⟨false,123⟩⟩], [
        ⟨⟨false,14024164809478⟩,⟨false,14037848929104⟩⟩,
        ⟨⟨true,1225120847786⟩,⟨true,1222740546581⟩⟩,
        ⟨⟨false,117700817703⟩,⟨false,118026882850⟩⟩,
        ⟨⟨true,11709326025⟩,⟨true,11667348062⟩⟩, ⟨⟨false,1188893811⟩,⟨false,1194138090⟩⟩,
        ⟨⟨true,123693858⟩,⟨true,123049467⟩⟩, ⟨⟨false,12914613⟩,⟨false,12993362⟩⟩,
        ⟨⟨true,1378583⟩,⟨true,1368583⟩⟩, ⟨⟨false,146106⟩,⟨false,147837⟩⟩,
        ⟨⟨true,16190⟩,⟨true,15434⟩⟩, ⟨⟨false,1465⟩,⟨false,2115⟩⟩, ⟨⟨true,510⟩,⟨false,122⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14031263329069⟩,⟨false,14044954498165⟩⟩, [
        ⟨⟨false,13972446355608⟩,⟨false,13986159358257⟩⟩,
        ⟨⟨true,1218723603467⟩,⟨true,1216345325585⟩⟩,
        ⟨⟨false,117152647014⟩,⟨false,117478013298⟩⟩,
        ⟨⟨true,11644071456⟩,⟨true,11602217370⟩⟩, ⟨⟨false,1182741847⟩,⟨false,1187967667⟩⟩,
        ⟨⟨true,122983669⟩,⟨true,122341783⟩⟩, ⟨⟨false,12843482⟩,⟨false,12921932⟩⟩,
        ⟨⟨true,1370537⟩,⟨true,1360536⟩⟩, ⟨⟨false,145247⟩,⟨false,147015⟩⟩,
        ⟨⟨true,16112⟩,⟨true,15307⟩⟩, ⟨⟨false,1444⟩,⟨false,2134⟩⟩, ⟨⟨true,525⟩,⟨false,155⟩⟩], [
        ⟨⟨false,14031263329069⟩,⟨false,14044954498165⟩⟩,
        ⟨⟨true,1224552054074⟩,⟨true,1222170725840⟩⟩,
        ⟨⟨false,117746526201⟩,⟨false,118072713316⟩⟩,
        ⟨⟨true,11705642212⟩,⟨true,11663651068⟩⟩, ⟨⟨false,1189191560⟩,⟨false,1194437194⟩⟩,
        ⟨⟨true,123669745⟩,⟨true,123025176⟩⟩, ⟨⟨false,12916551⟩,⟨false,12995363⟩⟩,
        ⟨⟨true,1378446⟩,⟨true,1368398⟩⟩, ⟨⟨false,146094⟩,⟨false,147873⟩⟩,
        ⟨⟨true,16206⟩,⟨true,15402⟩⟩, ⟨⟨false,1449⟩,⟨false,2147⟩⟩, ⟨⟨true,526⟩,⟨false,154⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14035283272343⟩,⟨false,14048979160243⟩⟩, [
        ⟨⟨false,13976448017125⟩,⟨false,13990165747417⟩⟩,
        ⟨⟨true,1218342225824⟩,⟨true,1215963220374⟩⟩,
        ⟨⟨false,117189069538⟩,⟨false,117514532439⟩⟩,
        ⟨⟨true,11640585867⟩,⟨true,11598719695⟩⟩, ⟨⟨false,1183076100⟩,⟨false,1188303375⟩⟩,
        ⟨⟨true,122951569⟩,⟨true,122309474⟩⟩, ⟨⟨false,12846552⟩,⟨false,12925067⟩⟩,
        ⟨⟨true,1370262⟩,⟨true,1360212⟩⟩, ⟨⟨false,145252⟩,⟨false,147068⟩⟩,
        ⟨⟨true,16128⟩,⟨true,15275⟩⟩, ⟨⟨false,1428⟩,⟨false,2166⟩⟩, ⟨⟨true,541⟩,⟨false,187⟩⟩], [
        ⟨⟨false,14035283272343⟩,⟨false,14048979160243⟩⟩,
        ⟨⟨true,1224168926824⟩,⟨true,1221786870547⟩⟩,
        ⟨⟨false,117783116514⟩,⟨false,118109400424⟩⟩,
        ⟨⟨true,11702140494⟩,⟨true,11660137240⟩⟩, ⟨⟨false,1189527366⟩,⟨false,1194774456⟩⟩,
        ⟨⟨true,123637495⟩,⟨true,122992718⟩⟩, ⟨⟨false,12919635⟩,⟨false,12998513⟩⟩,
        ⟨⟨true,1378171⟩,⟨true,1368071⟩⟩, ⟨⟨false,146099⟩,⟨false,147927⟩⟩,
        ⟨⟨true,16222⟩,⟨true,15370⟩⟩, ⟨⟨false,1433⟩,⟨false,2179⟩⟩, ⟨⟨true,542⟩,⟨false,186⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14037540339708⟩,⟨false,14051239295229⟩⟩, [
        ⟨⟨false,13978691291006⟩,⟨false,13992412091011⟩⟩,
        ⟨⟨true,1218094212286⟩,⟨true,1215714702582⟩⟩,
        ⟨⟨false,117216532280⟩,⟨false,117542069643⟩⟩,
        ⟨⟨true,11637540194⟩,⟨true,11595663564⟩⟩, ⟨⟨false,1183414387⟩,⟨false,1188643100⟩⟩,
        ⟨⟨true,122913954⟩,⟨true,122271631⟩⟩, ⟨⟨false,12850721⟩,⟨false,12929309⟩⟩,
        ⟨⟨true,1369818⟩,⟨true,1359718⟩⟩, ⟨⟨false,145279⟩,⟨false,147144⟩⟩,
        ⟨⟨true,16144⟩,⟨true,15243⟩⟩, ⟨⟨false,1412⟩,⟨false,2198⟩⟩, ⟨⟨true,557⟩,⟨false,219⟩⟩], [
        ⟨⟨false,14037540339708⟩,⟨false,14051239295229⟩⟩,
        ⟨⟨true,1223919383522⟩,⟨true,1221536822167⟩⟩,
        ⟨⟨false,117810749179⟩,⟨false,118137107762⟩⟩,
        ⟨⟨true,11699075915⟩,⟨true,11657062165⟩⟩, ⟨⟨false,1189867756⟩,⟨false,1195116295⟩⟩,
        ⟨⟨true,123599646⟩,⟨true,122954639⟩⟩, ⟨⟨false,12923832⟩,⟨false,13002780⟩⟩,
        ⟨⟨true,1377725⟩,⟨true,1367573⟩⟩, ⟨⟨false,146127⟩,⟨false,148004⟩⟩,
        ⟨⟨true,16238⟩,⟨true,15338⟩⟩, ⟨⟨false,1417⟩,⟨false,2211⟩⟩, ⟨⟨true,558⟩,⟨false,218⟩⟩,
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
        (hz : (⟨⟨false,215975498313⟩,⟨false,225792566418⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,215975498313⟩,⟨false,225792566418⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z67B0
