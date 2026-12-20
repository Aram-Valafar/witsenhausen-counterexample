import Discharge.CalEarly.P3Z51D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z51B1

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

private def midA : Iv := ⟨⟨false,22544280646940⟩,⟨false,22546317805914⟩⟩
private def halfA : Iv := ⟨⟨false,4010735409187⟩,⟨false,4010798498830⟩⟩
private def midB : Iv := ⟨⟨false,30663535642272⟩,⟨false,30664585766580⟩⟩
private def halfB : Iv := ⟨⟨false,4107469461836⟩,⟨false,4108519586144⟩⟩
private def midDiff : Iv := ⟨⟨true,8119254995334⟩,⟨true,8118267960664⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137072843678⟩,⟨true,4137020374972⟩⟩,
    ⟨⟨false,131984361561⟩,⟨false,131985281140⟩⟩, ⟨⟨false,1173481621⟩,⟨false,1173572397⟩⟩,
    ⟨⟨true,13620894⟩,⟨true,13620773⟩⟩, ⟨⟨true,1041837⟩,⟨true,1041746⟩⟩,
    ⟨⟨false,10944⟩,⟨false,10948⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137020042362⟩,⟨false,4137073212186⟩⟩,
    ⟨⟨false,130558387312⟩,⟨false,130594371500⟩⟩, ⟨⟨false,1432441346⟩,⟨false,1433107381⟩⟩,
    ⟨⟨true,11993309⟩,⟨true,11981049⟩⟩, ⟨⟨true,1263641⟩,⟨true,1262406⟩⟩,
    ⟨⟨false,5036⟩,⟨false,5058⟩⟩, ⟨⟨false,1904⟩,⟨false,1912⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1803857637513⟩,⟨false,1804449134395⟩⟩, [
        ⟨⟨false,1792535760922⟩,⟨false,1793132610583⟩⟩,
        ⟨⟨true,201084297994⟩,⟨true,200924924479⟩⟩,
        ⟨⟨false,22552599592⟩,⟨false,22581097714⟩⟩, ⟨⟨true,2539265995⟩,⟨true,2534844315⟩⟩,
        ⟨⟨false,285293581⟩,⟨false,285931375⟩⟩, ⟨⟨true,32240322⟩,⟨true,32152288⟩⟩,
        ⟨⟨false,3628289⟩,⟨false,3640114⟩⟩, ⟨⟨true,411540⟩,⟨true,409961⟩⟩,
        ⟨⟨false,46368⟩,⟨false,46601⟩⟩, ⟨⟨true,5303⟩,⟨true,5231⟩⟩,
        ⟨⟨false,572⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1803857637513⟩,⟨false,1804449134395⟩⟩,
        ⟨⟨true,202356863535⟩,⟨true,202197479493⟩⟩,
        ⟨⟨false,22695825239⟩,⟨false,22724394892⟩⟩, ⟨⟨true,2555423671⟩,⟨true,2550985826⟩⟩,
        ⟨⟨false,287115130⟩,⟨false,287755674⟩⟩, ⟨⟨true,32446569⟩,⟨true,32358112⟩⟩,
        ⟨⟨false,3651577⟩,⟨false,3663458⟩⟩, ⟨⟨true,414187⟩,⟨true,412598⟩⟩,
        ⟨⟨false,46668⟩,⟨false,46899⟩⟩, ⟨⟨true,5339⟩,⟨true,5264⟩⟩,
        ⟨⟨false,576⟩,⟨false,626⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3119590934511⟩,⟨false,3120563961423⟩⟩, [
        ⟨⟨false,3102003056647⟩,⟨false,3102985342382⟩⟩,
        ⟨⟨true,328957480491⟩,⟨true,328693006574⟩⟩,
        ⟨⟨false,35042095945⟩,⟨false,35087631744⟩⟩, ⟨⟨true,3764691082⟩,⟨true,3757922055⟩⟩,
        ⟨⟨false,405282159⟩,⟨false,406218495⟩⟩, ⟨⟨true,44068647⟩,⟨true,43944376⟩⟩,
        ⟨⟨false,4789173⟩,⟨false,4805290⟩⟩, ⟨⟨true,526529⟩,⟨true,524426⟩⟩,
        ⟨⟨false,57655⟩,⟨false,57987⟩⟩, ⟨⟨true,6453⟩,⟨true,6326⟩⟩,
        ⟨⟨false,660⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3119590934511⟩,⟨false,3120563961423⟩⟩,
        ⟨⟨true,330843629466⟩,⟨true,330579186444⟩⟩,
        ⟨⟨false,35245521001⟩,⟨false,35291158518⟩⟩, ⟨⟨true,3786771428⟩,⟨true,3779979824⟩⟩,
        ⟨⟨false,407686156⟩,⟨false,408626215⟩⟩, ⟨⟨true,44332459⟩,⟨true,44207640⟩⟩,
        ⟨⟨false,4818134⟩,⟨false,4834325⟩⟩, ⟨⟨true,529741⟩,⟨true,527623⟩⟩,
        ⟨⟨false,58013⟩,⟨false,58338⟩⟩, ⟨⟨true,6494⟩,⟨true,6365⟩⟩,
        ⟨⟨false,665⟩,⟨false,763⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4071343762618⟩,⟨false,4072556717502⟩⟩, [
        ⟨⟨false,4050472123755⟩,⟨false,4051697008235⟩⟩,
        ⟨⟨true,407735817581⟩,⟨true,407402352877⟩⟩,
        ⟨⟨false,41590539282⟩,⟨false,41645998492⟩⟩, ⟨⟨true,4312067352⟩,⟨true,4304111692⟩⟩,
        ⟨⟨false,450951451⟩,⟨false,452017894⟩⟩, ⟨⟨true,47910120⟩,⟨true,47772257⟩⟩,
        ⟨⟨false,5110765⟩,⟨false,5128284⟩⟩, ⟨⟨true,553763⟩,⟨true,551494⟩⟩,
        ⟨⟨false,59918⟩,⟨false,60310⟩⟩, ⟨⟨true,6673⟩,⟨true,6495⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4071343762618⟩,⟨false,4072556717502⟩⟩,
        ⟨⟨true,409895816683⟩,⟨true,409562425119⟩⟩,
        ⟨⟨false,41816865844⟩,⟨false,41872438740⟩⟩, ⟨⟨true,4336069602⟩,⟨true,4328089025⟩⟩,
        ⟨⟨false,453516728⟩,⟨false,454587203⟩⟩, ⟨⟨true,48187548⟩,⟨true,48049105⟩⟩,
        ⟨⟨false,5140870⟩,⟨false,5158471⟩⟩, ⟨⟨true,557073⟩,⟨true,554787⟩⟩,
        ⟨⟨false,60282⟩,⟨false,60670⟩⟩, ⟨⟨true,6714⟩,⟨true,6534⟩⟩,
        ⟨⟨false,657⟩,⟨false,804⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4754108668821⟩,⟨false,4755467908123⟩⟩, [
        ⟨⟨false,4731636677634⟩,⟨false,4733009555980⟩⟩,
        ⟨⟨true,454324592436⟩,⟨true,453945916984⟩⟩,
        ⟨⟨false,44782933287⟩,⟨false,44843983626⟩⟩, ⟨⟨true,4532411288⟩,⟨true,4523893494⟩⟩,
        ⟨⟨false,466137603⟩,⟨false,467255564⟩⟩, ⟨⟨true,48967644⟩,⟨true,48825276⟩⟩,
        ⟨⟨false,5184018⟩,⟨false,5201948⟩⟩, ⟨⟨true,558933⟩,⟨true,556587⟩⟩,
        ⟨⟨false,60252⟩,⟨false,60696⟩⟩, ⟨⟨true,6722⟩,⟨true,6496⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4754108668821⟩,⟨false,4755467908123⟩⟩,
        ⟨⟨true,456594740734⟩,⟨true,456216166789⟩⟩,
        ⟨⟨false,45016872787⟩,⟨false,45078041213⟩⟩, ⟨⟨true,4556942196⟩,⟨true,4548398724⟩⟩,
        ⟨⟨false,468739614⟩,⟨false,469861686⟩⟩, ⟨⟨true,49247646⟩,⟨true,49104690⟩⟩,
        ⟨⟨false,5214304⟩,⟨false,5232314⟩⟩, ⟨⟨true,562252⟩,⟨true,559892⟩⟩,
        ⟨⟨false,60617⟩,⟨false,61057⟩⟩, ⟨⟨true,6763⟩,⟨true,6535⟩⟩,
        ⟨⟨false,641⟩,⟨false,836⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5239854305632⟩,⟨false,5241299260675⟩⟩, [
        ⟨⟨false,5216679329538⟩,⟨false,5218138934228⟩⟩,
        ⟨⟨true,480354518570⟩,⟨true,479946194859⟩⟩,
        ⟨⟨false,46185349680⟩,⟨false,46249403553⟩⟩, ⟨⟨true,4608756424⟩,⟨true,4599996352⟩⟩,
        ⟨⟨false,470291512⟩,⟨false,471427226⟩⟩, ⟨⟨true,49196895⟩,⟨true,49053264⟩⟩,
        ⟨⟨false,5196585⟩,⟨false,5214629⟩⟩, ⟨⟨true,559659⟩,⟨true,557261⟩⟩,
        ⟨⟨false,60267⟩,⟨false,60759⟩⟩, ⟨⟨true,6754⟩,⟨true,6480⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5239854305632⟩,⟨false,5241299260675⟩⟩,
        ⟨⟨true,482662800086⟩,⟨true,482254592558⟩⟩,
        ⟨⟨false,46421371414⟩,⟨false,46485544845⟩⟩, ⟨⟨true,4633401833⟩,⟨true,4624615879⟩⟩,
        ⟨⟨false,472899830⟩,⟨false,474039670⟩⟩, ⟨⟨true,49477247⟩,⟨true,49333028⟩⟩,
        ⟨⟨false,5226889⟩,⟨false,5245015⟩⟩, ⟨⟨true,562980⟩,⟨true,560566⟩⟩,
        ⟨⟨false,60632⟩,⟨false,61120⟩⟩, ⟨⟨true,6795⟩,⟨true,6519⟩⟩,
        ⟨⟨false,625⟩,⟨false,868⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5582572632240⟩,⟨false,5584065128568⟩⟩, [
        ⟨⟨false,5559135904112⟩,⟨false,5560643584861⟩⟩,
        ⟨⟨true,493664846010⟩,⟨true,493237002937⟩⟩,
        ⟨⟨false,46707362555⟩,⟨false,46772911770⟩⟩, ⟨⟨true,4629583057⟩,⟨true,4620733203⟩⟩,
        ⟨⟨false,471124101⟩,⟨false,472264725⟩⟩, ⟨⟨true,49230925⟩,⟨true,49087013⟩⟩,
        ⟨⟨false,5197944⟩,⟨false,5216047⟩⟩, ⟨⟨true,559741⟩,⟨true,557293⟩⟩,
        ⟨⟨false,60251⟩,⟨false,60791⟩⟩, ⟨⟨true,6786⟩,⟨true,6464⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5582572632240⟩,⟨false,5584065128568⟩⟩,
        ⟨⟨true,495983519779⟩,⟨true,495555798565⟩⟩,
        ⟨⟨false,46943801770⟩,⟨false,47009470970⟩⟩, ⟨⟨true,4654245439⟩,⟨true,4645369658⟩⟩,
        ⟨⟨false,473733112⟩,⟨false,474877863⟩⟩, ⟨⟨true,49511306⟩,⟨true,49366805⟩⟩,
        ⟨⟨false,5228250⟩,⟨false,5246433⟩⟩, ⟨⟨true,563062⟩,⟨true,560598⟩⟩,
        ⟨⟨false,60616⟩,⟨false,61152⟩⟩, ⟨⟨true,6827⟩,⟨true,6503⟩⟩,
        ⟨⟨false,609⟩,⟨false,900⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5822376647620⟩,⟨false,5823893369230⟩⟩, [
        ⟨⟨false,5798868698760⟩,⟨false,5800400836917⟩⟩,
        ⟨⟨true,499418941430⟩,⟨true,498978153387⟩⟩,
        ⟨⟨false,46849226819⟩,⟨false,46915419078⟩⟩, ⟨⟨true,4633212553⟩,⟨true,4624337669⟩⟩,
        ⟨⟨false,471217902⟩,⟨false,472359448⟩⟩, ⟨⟨true,49233468⟩,⟨true,49089484⟩⟩,
        ⟨⟨false,5197987⟩,⟨false,5216139⟩⟩, ⟨⟨true,559773⟩,⟨true,557277⟩⟩,
        ⟨⟨false,60235⟩,⟨false,60823⟩⟩, ⟨⟨true,6818⟩,⟨true,6448⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5822376647620⟩,⟨false,5823893369230⟩⟩,
        ⟨⟨true,501739423361⟩,⟨true,501298758445⟩⟩,
        ⟨⟨false,47085713129⟩,⟨false,47152025462⟩⟩, ⟨⟨true,4657876189⟩,⟨true,4648975380⟩⟩,
        ⟨⟨false,473826944⟩,⟨false,474972618⟩⟩, ⟨⟨true,49513849⟩,⟨true,49369277⟩⟩,
        ⟨⟨false,5228293⟩,⟨false,5246525⟩⟩, ⟨⟨true,563094⟩,⟨true,560582⟩⟩,
        ⟨⟨false,60600⟩,⟨false,61184⟩⟩, ⟨⟨true,6859⟩,⟨true,6487⟩⟩,
        ⟨⟨false,593⟩,⟨false,932⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5988781610323⟩,⟨false,5990308877177⟩⟩, [
        ⟨⟨false,5965265290426⟩,⟨false,5966808028473⟩⟩,
        ⟨⟨true,500928240865⟩,⟨true,500478778721⟩⟩,
        ⟨⟨false,46865822885⟩,⟨false,46932196590⟩⟩, ⟨⟨true,4633419054⟩,⟨true,4624540825⟩⟩,
        ⟨⟨false,471220518⟩,⟨false,472362159⟩⟩, ⟨⟨true,49233531⟩,⟨true,49089499⟩⟩,
        ⟨⟨false,5197971⟩,⟨false,5216171⟩⟩, ⟨⟨true,559805⟩,⟨true,557261⟩⟩,
        ⟨⟨false,60219⟩,⟨false,60855⟩⟩, ⟨⟨true,6850⟩,⟨true,6432⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5988781610323⟩,⟨false,5990308877177⟩⟩,
        ⟨⟨true,503248825214⟩,⟨true,502799486192⟩⟩,
        ⟨⟨false,47102310524⟩,⟨false,47168804308⟩⟩, ⟨⟨true,4658082708⟩,⟨true,4649178554⟩⟩,
        ⟨⟨false,473829560⟩,⟨false,474975329⟩⟩, ⟨⟨true,49513912⟩,⟨true,49369292⟩⟩,
        ⟨⟨false,5228277⟩,⟨false,5246557⟩⟩, ⟨⟨true,563126⟩,⟨true,560566⟩⟩,
        ⟨⟨false,60584⟩,⟨false,61216⟩⟩, ⟨⟨true,6891⟩,⟨true,6471⟩⟩,
        ⟨⟨false,577⟩,⟨false,964⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6103295643780⟩,⟨false,6104830125706⟩⟩, [
        ⟨⟨false,6079776213676⟩,⟨false,6081326194270⟩⟩,
        ⟨⟨true,500249512031⟩,⟨true,499794152004⟩⟩,
        ⟨⟨false,46871976005⟩,⟨false,46938429028⟩⟩, ⟨⟨true,4633356148⟩,⟨true,4624476715⟩⟩,
        ⟨⟨false,471221189⟩,⟨false,472362891⟩⟩, ⟨⟨true,49233544⟩,⟨true,49089464⟩⟩,
        ⟨⟨false,5197955⟩,⟨false,5216203⟩⟩, ⟨⟨true,559822⟩,⟨true,557230⟩⟩,
        ⟨⟨false,60203⟩,⟨false,60887⟩⟩, ⟨⟨true,6867⟩,⟨true,6401⟩⟩,
        ⟨⟨false,556⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6103295643780⟩,⟨false,6104830125706⟩⟩,
        ⟨⟨true,502570064491⟩,⟨true,502114827856⟩⟩,
        ⟨⟨false,47108463994⟩,⟨false,47175037096⟩⟩, ⟨⟨true,4658019796⟩,⟨true,4649114438⟩⟩,
        ⟨⟨false,473830231⟩,⟨false,474976061⟩⟩, ⟨⟨true,49513925⟩,⟨true,49369257⟩⟩,
        ⟨⟨false,5228261⟩,⟨false,5246589⟩⟩, ⟨⟨true,563143⟩,⟨true,560535⟩⟩,
        ⟨⟨false,60568⟩,⟨false,61248⟩⟩, ⟨⟨true,6908⟩,⟨true,6440⟩⟩,
        ⟨⟨false,561⟩,⟨false,996⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6181446305125⟩,⟨false,6182988994224⟩⟩, [
        ⟨⟨false,6157908843450⟩,⟨false,6159467108828⟩⟩,
        ⟨⟨true,498609408978⟩,⟨true,498149973935⟩⟩,
        ⟨⟨false,46907875551⟩,⟨false,46974490919⟩⟩, ⟨⟨true,4632540188⟩,⟨true,4623655083⟩⟩,
        ⟨⟨false,471240344⟩,⟨false,472382253⟩⟩, ⟨⟨true,49233103⟩,⟨true,49088972⟩⟩,
        ⟨⟨false,5197945⟩,⟨false,5216241⟩⟩, ⟨⟨true,559838⟩,⟨true,557198⟩⟩,
        ⟨⟨false,60187⟩,⟨false,60919⟩⟩, ⟨⟨true,6883⟩,⟨true,6369⟩⟩,
        ⟨⟨false,540⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6181446305125⟩,⟨false,6182988994224⟩⟩,
        ⟨⟨true,500929551464⟩,⟨true,500470240849⟩⟩,
        ⟨⟨false,47144373172⟩,⟨false,47211108618⟩⟩, ⟨⟨true,4657203603⟩,⟨true,4648292572⟩⟩,
        ⟨⟨false,473849393⟩,⟨false,474995429⟩⟩, ⟨⟨true,49513484⟩,⟨true,49368765⟩⟩,
        ⟨⟨false,5228251⟩,⟨false,5246627⟩⟩, ⟨⟨true,563159⟩,⟨true,560503⟩⟩,
        ⟨⟨false,60552⟩,⟨false,61280⟩⟩, ⟨⟨true,6924⟩,⟨true,6408⟩⟩,
        ⟨⟨false,545⟩,⟨false,1028⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6234339188805⟩,⟨false,6235889671069⟩⟩, [
        ⟨⟨false,6210766636435⟩,⟨false,6212332785332⟩⟩,
        ⟨⟨true,496700113907⟩,⟨true,496237825929⟩⟩,
        ⟨⟨false,46977844499⟩,⟨false,47044654941⟩⟩, ⟨⟨true,4629939848⟩,⟨true,4621044107⟩⟩,
        ⟨⟨false,471338265⟩,⟨false,472480756⟩⟩, ⟨⟨true,49229392⟩,⟨true,49085188⟩⟩,
        ⟨⟨false,5198066⟩,⟨false,5216410⟩⟩, ⟨⟨true,559854⟩,⟨true,557166⟩⟩,
        ⟨⟨false,60171⟩,⟨false,60951⟩⟩, ⟨⟨true,6899⟩,⟨true,6337⟩⟩,
        ⟨⟨false,524⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6234339188805⟩,⟨false,6235889671069⟩⟩,
        ⟨⟨true,499018952269⟩,⟨true,498556790377⟩⟩,
        ⟨⟨false,47214391250⟩,⟨false,47281321754⟩⟩, ⟨⟨true,4654601392⟩,⟨true,4645679721⟩⟩,
        ⟨⟨false,473947384⟩,⟨false,475094005⟩⟩, ⟨⟨true,49509766⟩,⟨true,49364977⟩⟩,
        ⟨⟨false,5228372⟩,⟨false,5246796⟩⟩, ⟨⟨true,563175⟩,⟨true,560471⟩⟩,
        ⟨⟨false,60536⟩,⟨false,61312⟩⟩, ⟨⟨true,6940⟩,⟨true,6376⟩⟩,
        ⟨⟨false,529⟩,⟨false,1060⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6269841160511⟩,⟨false,6271398387075⟩⟩, [
        ⟨⟨false,6246221464414⟩,⟨false,6247794441060⟩⟩,
        ⟨⟨true,494880686023⟩,⟨true,494416377892⟩⟩,
        ⟨⟨false,47071887297⟩,⟨false,47138891532⟩⟩, ⟨⟨true,4625043900⟩,⟨true,4616133692⟩⟩,
        ⟨⟨false,471594928⟩,⟨false,472738450⟩⟩, ⟨⟨true,49215868⟩,⟨true,49071550⟩⟩,
        ⟨⟨false,5198763⟩,⟨false,5217158⟩⟩, ⟨⟨true,559839⟩,⟨true,557103⟩⟩,
        ⟨⟨false,60155⟩,⟨false,60983⟩⟩, ⟨⟨true,6915⟩,⟨true,6305⟩⟩,
        ⟨⟨false,508⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6269841160511⟩,⟨false,6271398387075⟩⟩,
        ⟨⟨true,497197070145⟩,⟨true,496732890004⟩⟩,
        ⟨⟨false,47308562726⟩,⟨false,47375687025⟩⟩, ⟨⟨true,4649698655⟩,⟨true,4640762505⟩⟩,
        ⟨⟨false,474204409⟩,⟨false,475352061⟩⟩, ⟨⟨true,49496221⟩,⟨true,49351319⟩⟩,
        ⟨⟨false,5229069⟩,⟨false,5247545⟩⟩, ⟨⟨true,563160⟩,⟨true,560408⟩⟩,
        ⟨⟨false,60520⟩,⟨false,61344⟩⟩, ⟨⟨true,6956⟩,⟨true,6344⟩⟩,
        ⟨⟨false,513⟩,⟨false,1092⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6293473044286⟩,⟨false,6295035774979⟩⟩, [
        ⟨⟨false,6269800728149⟩,⟨false,6271379277167⟩⟩,
        ⟨⟨true,493310852665⟩,⟨true,492845101797⟩⟩,
        ⟨⟨false,47176852477⟩,⟨false,47244031803⟩⟩, ⟨⟨true,4617995013⟩,⟨true,4609068005⟩⟩,
        ⟨⟨false,472070313⟩,⟨false,473215333⟩⟩, ⟨⟨true,49183693⟩,⟨true,49039207⟩⟩,
        ⟨⟨false,5200929⟩,⟨false,5219384⟩⟩, ⟨⟨true,559713⟩,⟨true,556928⟩⟩,
        ⟨⟨false,60141⟩,⟨false,61017⟩⟩, ⟨⟨true,6931⟩,⟨true,6273⟩⟩,
        ⟨⟨false,492⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6293473044286⟩,⟨false,6295035774979⟩⟩,
        ⟨⟨true,495623703206⟩,⟨true,495158082134⟩⟩,
        ⟨⟨false,47413766225⟩,⟨false,47481065658⟩⟩, ⟨⟨true,4642633628⟩,⟨true,4633680663⟩⟩,
        ⟨⟨false,474680891⟩,⟨false,475830043⟩⟩, ⟨⟨true,49463972⟩,⟨true,49318899⟩⟩,
        ⟨⟨false,5231238⟩,⟨false,5249772⟩⟩, ⟨⟨true,563033⟩,⟨true,560233⟩⟩,
        ⟨⟨false,60506⟩,⟨false,61378⟩⟩, ⟨⟨true,6972⟩,⟨true,6312⟩⟩,
        ⟨⟨false,497⟩,⟨false,1124⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6309073412524⟩,⟨false,6310640451458⟩⟩, [
        ⟨⟨false,6285348649688⟩,⟨false,6286931558247⟩⟩,
        ⟨⟨true,492037470042⟩,⟨true,491570673529⟩⟩,
        ⟨⟨false,47281441373⟩,⟨false,47348770396⟩⟩, ⟨⟨true,4609379731⟩,⟨true,4600435257⟩⟩,
        ⟨⟨false,472782016⟩,⟨false,473928914⟩⟩, ⟨⟨true,49124751⟩,⟨true,48980032⟩⟩,
        ⟨⟨false,5205803⟩,⟨false,5224325⟩⟩, ⟨⟨true,559327⟩,⟨true,556493⟩⟩,
        ⟨⟨false,60151⟩,⟨false,61075⟩⟩, ⟨⟨true,6947⟩,⟨true,6241⟩⟩,
        ⟨⟨false,476⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6309073412524⟩,⟨false,6310640451458⟩⟩,
        ⟨⟨true,494346000351⟩,⟨true,493879335306⟩⟩,
        ⟨⟨false,47518712015⟩,⟨false,47586161225⟩⟩, ⟨⟨true,4633988775⟩,⟨true,4625018326⟩⟩,
        ⟨⟨false,475395054⟩,⟨false,476546084⟩⟩, ⟨⟨true,49404827⟩,⟨true,49259520⟩⟩,
        ⟨⟨false,5236130⟩,⟨false,5254731⟩⟩, ⟨⟨true,562646⟩,⟨true,559797⟩⟩,
        ⟨⟨false,60516⟩,⟨false,61437⟩⟩, ⟨⟨true,6988⟩,⟨true,6280⟩⟩,
        ⟨⟨false,481⟩,⟨false,1156⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6319286616270⟩,⟨false,6320856920617⟩⟩, [
        ⟨⟨false,6295513487220⟩,⟨false,6297099697173⟩⟩,
        ⟨⟨true,491048567764⟩,⟨true,490580999815⟩⟩,
        ⟨⟨false,47377845035⟩,⟨false,47445297458⟩⟩, ⟨⟨true,4599962382⟩,⟨true,4591001036⟩⟩,
        ⟨⟨false,473703865⟩,⟨false,474852886⟩⟩, ⟨⟨true,49034346⟩,⟨true,48889335⟩⟩,
        ⟨⟨false,5214667⟩,⟨false,5233264⟩⟩, ⟨⟨true,558477⟩,⟨true,555591⟩⟩,
        ⟨⟨false,60213⟩,⟨false,61185⟩⟩, ⟨⟨true,6963⟩,⟨true,6209⟩⟩,
        ⟨⟨false,460⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6319286616270⟩,⟨false,6320856920617⟩⟩,
        ⟨⟨true,493352373233⟩,⟨true,492884937974⟩⟩,
        ⟨⟨false,47615578183⟩,⟨false,47683150920⟩⟩, ⟨⟨true,4624526057⟩,⟨true,4615538704⟩⟩,
        ⟨⟨false,476321359⟩,⟨false,477474519⟩⟩, ⟨⟨true,49313986⟩,⟨true,49168383⟩⟩,
        ⟨⟨false,5245039⟩,⟨false,5263715⟩⟩, ⟨⟨true,561792⟩,⟨true,558892⟩⟩,
        ⟨⟨false,60579⟩,⟨false,61548⟩⟩, ⟨⟨true,7004⟩,⟨true,6248⟩⟩,
        ⟨⟨false,465⟩,⟨false,1188⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6325917627744⟩,⟨false,6327490343110⟩⟩, [
        ⟨⟨false,6302102393343⟩,⟨false,6303691037908⟩⟩,
        ⟨⟨true,490305768626⟩,⟨true,489837634058⟩⟩,
        ⟨⟨false,47461713277⟩,⟨false,47529264669⟩⟩, ⟨⟨true,4590478391⟩,⟨true,4581501602⟩⟩,
        ⟨⟨false,474777990⟩,⟨false,475929263⟩⟩, ⟨⟨true,48912523⟩,⟨true,48767166⟩⟩,
        ⟨⟨false,5228485⟩,⟨false,5247169⟩⟩, ⟨⟨true,556924⟩,⟨true,553987⟩⟩,
        ⟨⟨false,60368⟩,⟨false,61389⟩⟩, ⟨⟨true,6967⟩,⟨true,6164⟩⟩,
        ⟨⟨false,444⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6325917627744⟩,⟨false,6327490343110⟩⟩,
        ⟨⟨true,492604812613⟩,⟨true,492136811425⟩⟩,
        ⟨⟨false,47699985700⟩,⟨false,47767657580⟩⟩, ⟨⟨true,4614980893⟩,⟨true,4605978049⟩⟩,
        ⟨⟨false,477402433⟩,⟨false,478557855⟩⟩, ⟨⟨true,49191374⟩,⟨true,49045419⟩⟩,
        ⟨⟨false,5258948⟩,⟨false,5277710⟩⟩, ⟨⟨true,560232⟩,⟨true,557278⟩⟩,
        ⟨⟨false,60735⟩,⟨false,61753⟩⟩, ⟨⟨true,7007⟩,⟨true,6203⟩⟩,
        ⟨⟨false,449⟩,⟨false,1220⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5393041570664⟩,⟨false,5399539709437⟩⟩, [
        ⟨⟨false,5359941586475⟩,⟨false,5366444410089⟩⟩,
        ⟨⟨true,595097200347⟩,⟨true,593925150102⟩⟩,
        ⟨⟨false,65900410333⟩,⟨false,66081252232⟩⟩, ⟨⟨true,7347708341⟩,⟨true,7321893759⟩⟩,
        ⟨⟨false,814574735⟩,⟨false,818092099⟩⟩, ⟨⟨true,91205650⟩,⟨true,90740905⟩⟩,
        ⟨⟨false,10121180⟩,⟨false,10181292⟩⟩, ⟨⟨true,1137999⟩,⟨true,1130320⟩⟩,
        ⟨⟨false,126372⟩,⟨false,127374⟩⟩, ⟨⟨true,14291⟩,⟨true,14128⟩⟩,
        ⟨⟨false,1559⟩,⟨false,1626⟩⟩, ⟨⟨true,207⟩,⟨true,152⟩⟩], [
        ⟨⟨false,5393041570664⟩,⟨false,5399539709437⟩⟩,
        ⟨⟨true,598777164931⟩,⟨true,597602767328⟩⟩,
        ⟨⟨false,66309555571⟩,⟨false,66490981992⟩⟩, ⟨⟨true,7393387757⟩,⟨true,7367471540⟩⟩,
        ⟨⟨false,819658500⟩,⟨false,823191329⟩⟩, ⟨⟨true,91775604⟩,⟨true,91308666⟩⟩,
        ⟨⟨false,10184665⟩,⟨false,10245079⟩⟩, ⟨⟨true,1145147⟩,⟨true,1137425⟩⟩,
        ⟨⟨false,127171⟩,⟨false,128173⟩⟩, ⟨⟨true,14381⟩,⟨true,14218⟩⟩,
        ⟨⟨false,1572⟩,⟨false,1636⟩⟩, ⟨⟨true,208⟩,⟨true,153⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8799238211087⟩,⟨false,8809334925792⟩⟩, [
        ⟨⟨false,8750243545037⟩,⟨false,8760351223659⟩⟩,
        ⟨⟨true,923072281459⟩,⟨true,921281035582⟩⟩,
        ⟨⟨false,97565494867⟩,⟨false,97832893352⟩⟩, ⟨⟨true,10427109958⟩,⟨true,10390281564⟩⟩,
        ⟨⟨false,1112424891⟩,⟨false,1117270538⟩⟩, ⟨⟨true,120322597⟩,⟨true,119703052⟩⟩,
        ⟨⟨false,12942118⟩,⟨false,13019871⟩⟩, ⟨⟨true,1415204⟩,⟨true,1405524⟩⟩,
        ⟨⟨false,153248⟩,⟨false,154502⟩⟩, ⟨⟨true,16969⟩,⟨true,16736⟩⟩,
        ⟨⟨false,1790⟩,⟨false,1913⟩⟩, ⟨⟨true,258⟩,⟨true,150⟩⟩], [
        ⟨⟨false,8799238211087⟩,⟨false,8809334925792⟩⟩,
        ⟨⟨true,928293180751⟩,⟨true,926498879943⟩⟩,
        ⟨⟨false,98124151999⟩,⟨false,98392333485⟩⟩, ⟨⟨true,10487359750⟩,⟨true,10450397602⟩⟩,
        ⟨⟨false,1118924715⟩,⟨false,1123790223⟩⟩, ⟨⟨true,121031261⟩,⟨true,120408968⟩⟩,
        ⟨⟨false,13019101⟩,⟨false,13097227⟩⟩, ⟨⟨true,1423682⟩,⟨true,1413946⟩⟩,
        ⟨⟨false,154179⟩,⟨false,155434⟩⟩, ⟨⟨true,17075⟩,⟨true,16838⟩⟩,
        ⟨⟨false,1808⟩,⟨false,1924⟩⟩, ⟨⟨true,259⟩,⟨true,152⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10931887143354⟩,⟨false,10943920556515⟩⟩, [
        ⟨⟨false,10875665388330⟩,⟨false,10887714737746⟩⟩,
        ⟨⟨true,1098147680747⟩,⟨true,1096035611449⟩⟩,
        ⟨⟨false,111969979369⟩,⟨false,112277374339⟩⟩,
        ⟨⟨true,11621799343⟩,⟨true,11580523913⟩⟩, ⟨⟨false,1211012321⟩,⟨false,1216322815⟩⟩,
        ⟨⟨true,128554658⟩,⟨true,127888322⟩⟩, ⟨⟨false,13623258⟩,⟨false,13705627⟩⟩,
        ⟨⟨true,1472472⟩,⟨true,1462317⟩⟩, ⟨⟨false,157975⟩,⟨false,159315⟩⟩,
        ⟨⟨true,17394⟩,⟨true,17109⟩⟩, ⟨⟨false,1798⟩,⟨false,1970⟩⟩, ⟨⟨true,290⟩,⟨true,134⟩⟩], [
        ⟨⟨false,10931887143354⟩,⟨false,10943920556515⟩⟩,
        ⟨⟨true,1103965920219⟩,⟨true,1101850634274⟩⟩,
        ⟨⟨false,112578100985⟩,⟨false,112886340682⟩⟩,
        ⟨⟨true,11686165196⟩,⟨true,11644746803⟩⟩, ⟨⟨false,1217853907⟩,⟨false,1223185374⟩⟩,
        ⟨⟨true,129291951⟩,⟨true,128622742⟩⟩, ⟨⟨false,13702625⟩,⟨false,13785377⟩⟩,
        ⟨⟨true,1481151⟩,⟨true,1470938⟩⟩, ⟨⟨false,158922⟩,⟨false,160263⟩⟩,
        ⟨⟨true,17502⟩,⟨true,17213⟩⟩, ⟨⟨false,1816⟩,⟨false,1981⟩⟩, ⟨⟨true,291⟩,⟨true,136⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12255566289527⟩,⟨false,12268605473931⟩⟩, [
        ⟨⟨false,12196288094802⟩,⟨false,12209346427020⟩⟩,
        ⟨⟨true,1187851959231⟩,⟨true,1185576385675⟩⟩,
        ⟨⟨false,118063615676⟩,⟨false,118388769485⟩⟩,
        ⟨⟨true,12039685060⟩,⟨true,11996732612⟩⟩, ⟨⟨false,1239541162⟩,⟨false,1244999210⟩⟩,
        ⟨⟨true,130529345⟩,⟨true,129850543⟩⟩, ⟨⟨false,13758651⟩,⟨false,13842078⟩⟩,
        ⟨⟨true,1481947⟩,⟨true,1471672⟩⟩, ⟨⟨false,158602⟩,⟨false,159997⟩⟩,
        ⟨⟨true,17464⟩,⟨true,17129⟩⟩, ⟨⟨false,1782⟩,⟨false,2002⟩⟩, ⟨⟨true,322⟩,⟨true,118⟩⟩], [
        ⟨⟨false,12255566289527⟩,⟨false,12268605473931⟩⟩,
        ⟨⟨true,1193878975025⟩,⟨true,1191600171196⟩⟩,
        ⟨⟨false,118686046933⟩,⟨false,119012062733⟩⟩,
        ⟨⟨true,12105037480⟩,⟨true,12061939730⟩⟩, ⟨⟨false,1246450666⟩,⟨false,1251929933⟩⟩,
        ⟨⟨true,131271367⟩,⟨true,130589663⟩⟩, ⟨⟨false,13838348⟩,⟨false,13922157⟩⟩,
        ⟨⟨true,1490652⟩,⟨true,1480317⟩⟩, ⟨⟨false,159549⟩,⟨false,160948⟩⟩,
        ⟨⟨true,17572⟩,⟨true,17233⟩⟩, ⟨⟨false,1800⟩,⟨false,2013⟩⟩, ⟨⟨true,323⟩,⟨true,120⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13070007586539⟩,⟨false,13083544894070⟩⟩, [
        ⟨⟨false,13009563560637⟩,⟨false,13023121795579⟩⟩,
        ⟨⟨true,1231281125489⟩,⟨true,1228923464959⟩⟩,
        ⟨⟨false,120388059569⟩,⟨false,120720681491⟩⟩,
        ⟨⟨true,12165639550⟩,⟨true,12122113770⟩⟩, ⟨⟨false,1246342613⟩,⟨false,1251841320⟩⟩,
        ⟨⟨true,130903066⟩,⟨true,130221483⟩⟩, ⟨⟨false,13778971⟩,⟨false,13862613⟩⟩,
        ⟨⟨true,1483105⟩,⟨true,1472770⟩⟩, ⟨⟨false,158639⟩,⟨false,160083⟩⟩,
        ⟨⟨true,17496⟩,⟨true,17113⟩⟩, ⟨⟨false,1766⟩,⟨false,2034⟩⟩, ⟨⟨true,354⟩,⟨true,102⟩⟩], [
        ⟨⟨false,13070007586539⟩,⟨false,13083544894070⟩⟩,
        ⟨⟨true,1237371016593⟩,⟨true,1235010135865⟩⟩,
        ⟨⟨false,121013902135⟩,⟨false,121347390294⟩⟩,
        ⟨⟨true,12231178528⟩,⟨true,12187506939⟩⟩, ⟨⟨false,1253262316⟩,⟨false,1258782286⟩⟩,
        ⟨⟨true,131645655⟩,⟨true,130961166⟩⟩, ⟨⟨false,13858696⟩,⟨false,13942721⟩⟩,
        ⟨⟨true,1491811⟩,⟨true,1481416⟩⟩, ⟨⟨false,159586⟩,⟨false,161034⟩⟩,
        ⟨⟨true,17604⟩,⟨true,17217⟩⟩, ⟨⟨false,1784⟩,⟨false,2045⟩⟩, ⟨⟨true,355⟩,⟨true,104⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13566772081955⟩,⟨false,13580539624117⟩⟩, [
        ⟨⟨false,13505950436887⟩,⟨false,13519739749550⟩⟩,
        ⟨⟨true,1250538997630⟩,⟨true,1248140473441⟩⟩,
        ⟨⟨false,121140705352⟩,⟨false,121476228488⟩⟩,
        ⟨⟨true,12195611562⟩,⟨true,12151917340⟩⟩, ⟨⟨false,1247534969⟩,⟨false,1253042675⟩⟩,
        ⟨⟨true,130951696⟩,⟨true,130269627⟩⟩, ⟨⟨false,13780912⟩,⟨false,13864620⟩⟩,
        ⟨⟨true,1483211⟩,⟨true,1472827⟩⟩, ⟨⟨false,158623⟩,⟨false,160115⟩⟩,
        ⟨⟨true,17528⟩,⟨true,17097⟩⟩, ⟨⟨false,1750⟩,⟨false,2066⟩⟩, ⟨⟨true,386⟩,⟨true,86⟩⟩], [
        ⟨⟨false,13566772081955⟩,⟨false,13580539624117⟩⟩,
        ⟨⟨true,1256643835573⟩,⟨true,1254242097313⟩⟩,
        ⟨⟨false,121767146151⟩,⟨false,122103536404⟩⟩,
        ⟨⟨true,12261174783⟩,⟨true,12217334672⟩⟩, ⟨⟨false,1254455657⟩,⟨false,1259984632⟩⟩,
        ⟨⟨true,131694328⟩,⟨true,131009351⟩⟩, ⟨⟨false,13860638⟩,⟨false,13944729⟩⟩,
        ⟨⟨true,1491917⟩,⟨true,1481473⟩⟩, ⟨⟨false,159570⟩,⟨false,161066⟩⟩,
        ⟨⟨true,17636⟩,⟨true,17201⟩⟩, ⟨⟨false,1768⟩,⟨false,2077⟩⟩, ⟨⟨true,387⟩,⟨true,88⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13867141014204⟩,⟨false,13881003291270⟩⟩, [
        ⟨⟨false,13806229488223⟩,⟨false,13820113853205⟩⟩,
        ⟨⟨true,1257779763230⟩,⟨true,1255360819033⟩⟩,
        ⟨⟨false,121319631411⟩,⟨false,121656131806⟩⟩,
        ⟨⟨true,12200202661⟩,⟨true,12156470983⟩⟩, ⟨⟨false,1247653537⟩,⟨false,1253162593⟩⟩,
        ⟨⟨true,130954908⟩,⟨true,130272757⟩⟩, ⟨⟨false,13780973⟩,⟨false,13864729⟩⟩,
        ⟨⟨true,1483243⟩,⟨true,1472811⟩⟩, ⟨⟨false,158607⟩,⟨false,160147⟩⟩,
        ⟨⟨true,17560⟩,⟨true,17081⟩⟩, ⟨⟨false,1734⟩,⟨false,2098⟩⟩, ⟨⟨true,418⟩,⟨true,70⟩⟩], [
        ⟨⟨false,13867141014204⟩,⟨false,13881003291270⟩⟩,
        ⟨⟨true,1263886887012⟩,⟨true,1261464730207⟩⟩,
        ⟨⟨false,121946131776⟩,⟨false,122283499424⟩⟩,
        ⟨⟨true,12265767469⟩,⟨true,12221889897⟩⟩, ⟨⟨false,1254574268⟩,⟨false,1260104593⟩⟩,
        ⟨⟨true,131697542⟩,⟨true,131012485⟩⟩, ⟨⟨false,13860699⟩,⟨false,13944838⟩⟩,
        ⟨⟨true,1491949⟩,⟨true,1481457⟩⟩, ⟨⟨false,159554⟩,⟨false,161098⟩⟩,
        ⟨⟨true,17668⟩,⟨true,17185⟩⟩, ⟨⟨false,1752⟩,⟨false,2109⟩⟩, ⟨⟨true,419⟩,⟨true,72⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14047182742050⟩,⟨false,14061075156966⟩⟩, [
        ⟨⟨false,13986261742335⟩,⟨false,14000176310020⟩⟩,
        ⟨⟨true,1259463573870⟩,⟨true,1257034186681⟩⟩,
        ⟨⟨false,121338402584⟩,⟨false,121675124382⟩⟩,
        ⟨⟨true,12200438533⟩,⟨true,12156702750⟩⟩, ⟨⟨false,1247656541⟩,⟨false,1253165707⟩⟩,
        ⟨⟨true,130954977⟩,⟨true,130272777⟩⟩, ⟨⟨false,13780957⟩,⟨false,13864761⟩⟩,
        ⟨⟨true,1483275⟩,⟨true,1472795⟩⟩, ⟨⟨false,158591⟩,⟨false,160179⟩⟩,
        ⟨⟨true,17592⟩,⟨true,17065⟩⟩, ⟨⟨false,1718⟩,⟨false,2130⟩⟩, ⟨⟨true,450⟩,⟨true,54⟩⟩], [
        ⟨⟨false,14047182742050⟩,⟨false,14061075156966⟩⟩,
        ⟨⟨true,1265570814572⟩,⟨true,1263138214761⟩⟩,
        ⟨⟨false,121964904473⟩,⟨false,122302493535⟩⟩,
        ⟨⟨true,12266003362⟩,⟨true,12222121683⟩⟩, ⟨⟨false,1254577272⟩,⟨false,1260107707⟩⟩,
        ⟨⟨true,131697611⟩,⟨true,131012505⟩⟩, ⟨⟨false,13860683⟩,⟨false,13944870⟩⟩,
        ⟨⟨true,1491981⟩,⟨true,1481441⟩⟩, ⟨⟨false,159538⟩,⟨false,161130⟩⟩,
        ⟨⟨true,17700⟩,⟨true,17169⟩⟩, ⟨⟨false,1736⟩,⟨false,2141⟩⟩, ⟨⟨true,451⟩,⟨true,56⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14154155929941⟩,⟨false,14168065252547⟩⟩, [
        ⟨⟨false,14093232321660⟩,⟨false,14107163823559⟩⟩,
        ⟨⟨true,1258876967927⟩,⟨true,1256441576747⟩⟩,
        ⟨⟨false,121343556152⟩,⟨false,121680351793⟩⟩,
        ⟨⟨true,12200387540⟩,⟨true,12156650688⟩⟩, ⟨⟨false,1247657064⟩,⟨false,1253166288⟩⟩,
        ⟨⟨true,130954991⟩,⟨true,130272742⟩⟩, ⟨⟨false,13780941⟩,⟨false,13864793⟩⟩,
        ⟨⟨true,1483292⟩,⟨true,1472764⟩⟩, ⟨⟨false,158575⟩,⟨false,160211⟩⟩,
        ⟨⟨true,17609⟩,⟨true,17034⟩⟩, ⟨⟨false,1702⟩,⟨false,2162⟩⟩, ⟨⟨true,467⟩,⟨true,23⟩⟩], [
        ⟨⟨false,14154155929941⟩,⟨false,14168065252547⟩⟩,
        ⟨⟨true,1264984182750⟩,⟨true,1262545579181⟩⟩,
        ⟨⟨false,121970058316⟩,⟨false,122307721221⟩⟩,
        ⟨⟨true,12265952367⟩,⟨true,12222069617⟩⟩, ⟨⟨false,1254577795⟩,⟨false,1260108288⟩⟩,
        ⟨⟨true,131697625⟩,⟨true,131012470⟩⟩, ⟨⟨false,13860667⟩,⟨false,13944902⟩⟩,
        ⟨⟨true,1491998⟩,⟨true,1481410⟩⟩, ⟨⟨false,159522⟩,⟨false,161162⟩⟩,
        ⟨⟨true,17717⟩,⟨true,17138⟩⟩, ⟨⟨false,1720⟩,⟨false,2173⟩⟩, ⟨⟨true,468⟩,⟨true,25⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14217157883440⟩,⟨false,14231087137286⟩⟩, [
        ⟨⟨false,14156220517757⟩,⟨false,14170172019805⟩⟩,
        ⟨⟨true,1257592077060⟩,⟨true,1255152704332⟩⟩,
        ⟨⟨false,121370922807⟩,⟨false,121707869965⟩⟩,
        ⟨⟨true,12199781347⟩,⟨true,12156039506⟩⟩, ⟨⟨false,1247670946⟩,⟨false,1253180359⟩⟩,
        ⟨⟨true,130954687⟩,⟨true,130272388⟩⟩, ⟨⟨false,13780928⟩,⟨false,13864828⟩⟩,
        ⟨⟨true,1483308⟩,⟨true,1472732⟩⟩, ⟨⟨false,158559⟩,⟨false,160243⟩⟩,
        ⟨⟨true,17625⟩,⟨true,17002⟩⟩, ⟨⟨false,1686⟩,⟨false,2194⟩⟩, ⟨⟨true,483⟩,⟨false,9⟩⟩], [
        ⟨⟨false,14217157883440⟩,⟨false,14231087137286⟩⟩,
        ⟨⟨true,1263698987101⟩,⟨true,1261256402783⟩⟩,
        ⟨⟨false,121997431961⟩,⟨false,122335246381⟩⟩,
        ⟨⟨true,12265346010⟩,⟨true,12221458270⟩⟩, ⟨⟨false,1254591682⟩,⟨false,1260122362⟩⟩,
        ⟨⟨true,131697320⟩,⟨true,131012116⟩⟩, ⟨⟨false,13860654⟩,⟨false,13944937⟩⟩,
        ⟨⟨true,1492014⟩,⟨true,1481378⟩⟩, ⟨⟨false,159506⟩,⟨false,161194⟩⟩,
        ⟨⟨true,17733⟩,⟨true,17106⟩⟩, ⟨⟨false,1704⟩,⟨false,2205⟩⟩, ⟨⟨true,484⟩,⟨false,7⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14253940771096⟩,⟨false,14267887651185⟩⟩, [
        ⟨⟨false,14192979952620⟩,⟨false,14206949150882⟩⟩,
        ⟨⟨true,1256290978760⟩,⟨true,1253848848740⟩⟩,
        ⟨⟨false,121417654059⟩,⟨false,121754778435⟩⟩,
        ⟨⟨true,12198078567⟩,⟨true,12154327583⟩⟩, ⟨⟨false,1247733833⟩,⟨false,1253243726⟩⟩,
        ⟨⟨true,130952355⟩,⟨true,130269992⟩⟩, ⟨⟨false,13780994⟩,⟨false,13864943⟩⟩,
        ⟨⟨true,1483324⟩,⟨true,1472700⟩⟩, ⟨⟨false,158543⟩,⟨false,160275⟩⟩,
        ⟨⟨true,17641⟩,⟨true,16970⟩⟩, ⟨⟨false,1670⟩,⟨false,2226⟩⟩, ⟨⟨true,499⟩,⟨false,41⟩⟩], [
        ⟨⟨false,14253940771096⟩,⟨false,14267887651185⟩⟩,
        ⟨⟨true,1262397034305⟩,⟨true,1259951693752⟩⟩,
        ⟨⟨false,122044194791⟩,⟨false,122382186426⟩⟩,
        ⟨⟨true,12263642048⟩,⟨true,12219745165⟩⟩, ⟨⟨false,1254654616⟩,⟨false,1260185773⟩⟩,
        ⟨⟨true,131694987⟩,⟨true,131009717⟩⟩, ⟨⟨false,13860720⟩,⟨false,13945052⟩⟩,
        ⟨⟨true,1492030⟩,⟨true,1481346⟩⟩, ⟨⟨false,159490⟩,⟨false,161226⟩⟩,
        ⟨⟨true,17749⟩,⟨true,17074⟩⟩, ⟨⟨false,1688⟩,⟨false,2237⟩⟩, ⟨⟨true,500⟩,⟨false,39⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14275229530393⟩,⟨false,14289190175189⟩⟩, [
        ⟨⟨false,14214241347211⟩,⟨false,14228224364424⟩⟩,
        ⟨⟨true,1255217889104⟩,⟨true,1252773807191⟩⟩,
        ⟨⟨false,121472208276⟩,⟨false,121809502347⟩⟩,
        ⟨⟨true,12195284799⟩,⟨true,12151521671⟩⟩, ⟨⟨false,1247877918⟩,⟨false,1253388648⟩⟩,
        ⟨⟨true,130944894⟩,⟨true,130262433⟩⟩, ⟨⟨false,13781361⟩,⟨false,13865361⟩⟩,
        ⟨⟨true,1483328⟩,⟨true,1472656⟩⟩, ⟨⟨false,158527⟩,⟨false,160307⟩⟩,
        ⟨⟨true,17657⟩,⟨true,16938⟩⟩, ⟨⟨false,1654⟩,⟨false,2258⟩⟩, ⟨⟨true,515⟩,⟨false,73⟩⟩], [
        ⟨⟨false,14275229530393⟩,⟨false,14289190175189⟩⟩,
        ⟨⟨true,1261322543331⟩,⟨true,1258875251807⟩⟩,
        ⟨⟨false,122098821290⟩,⟨false,122436982656⟩⟩,
        ⟨⟨true,12260844525⟩,⟨true,12216935492⟩⟩, ⟨⟨false,1254798896⟩,⟨false,1260330892⟩⟩,
        ⟨⟨true,131687516⟩,⟨true,131002147⟩⟩, ⟨⟨false,13861087⟩,⟨false,13945470⟩⟩,
        ⟨⟨true,1492034⟩,⟨true,1481302⟩⟩, ⟨⟨false,159474⟩,⟨false,161258⟩⟩,
        ⟨⟨true,17765⟩,⟨true,17042⟩⟩, ⟨⟨false,1672⟩,⟨false,2269⟩⟩, ⟨⟨true,516⟩,⟨false,71⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14287443802963⟩,⟨false,14301414444960⟩⟩, [
        ⟨⟨false,14226429176960⟩,⟨false,14240422226823⟩⟩,
        ⟨⟨true,1254418047240⟩,⟨true,1251972554707⟩⟩,
        ⟨⟨false,121524926423⟩,⟨false,121862368269⟩⟩,
        ⟨⟨true,12191794880⟩,⟨true,12148018335⟩⟩, ⟨⟨false,1248109945⟩,⟨false,1253621831⟩⟩,
        ⟨⟨true,130929424⟩,⟨true,130246823⟩⟩, ⟨⟨false,13782377⟩,⟨false,13866431⟩⟩,
        ⟨⟨true,1483283⟩,⟨true,1472561⟩⟩, ⟨⟨false,158511⟩,⟨false,160339⟩⟩,
        ⟨⟨true,17673⟩,⟨true,16906⟩⟩, ⟨⟨false,1638⟩,⟨false,2290⟩⟩, ⟨⟨true,531⟩,⟨false,105⟩⟩], [
        ⟨⟨false,14287443802963⟩,⟨false,14301414444960⟩⟩,
        ⟨⟨true,1260520950918⟩,⟨true,1258072249365⟩⟩,
        ⟨⟨false,122151655824⟩,⟨false,122489965055⟩⟩,
        ⟨⟨true,12257346835⟩,⟨true,12213424370⟩⟩, ⟨⟨false,1255031446⟩,⟨false,1260564599⟩⟩,
        ⟨⟨true,131672011⟩,⟨true,130986503⟩⟩, ⟨⟨false,13862106⟩,⟨false,13946541⟩⟩,
        ⟨⟨true,1491989⟩,⟨true,1481207⟩⟩, ⟨⟨false,159458⟩,⟨false,161290⟩⟩,
        ⟨⟨true,17781⟩,⟨true,17010⟩⟩, ⟨⟨false,1656⟩,⟨false,2301⟩⟩, ⟨⟨true,532⟩,⟨false,103⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14294390807559⟩,⟨false,14308368361417⟩⟩, [
        ⟨⟨false,14233353401982⟩,⟨false,14247353383375⟩⟩,
        ⟨⟨true,1253858157737⟩,⟨true,1251411650844⟩⟩,
        ⟨⟨false,121570329749⟩,⟨false,121907892877⟩⟩,
        ⟨⟨true,12188102302⟩,⟨true,12144312537⟩⟩, ⟨⟨false,1248411123⟩,⟨false,1253924380⟩⟩,
        ⟨⟨true,130904808⟩,⟨true,130222030⟩⟩, ⟨⟨false,13784373⟩,⟨false,13868489⟩⟩,
        ⟨⟨true,1483139⟩,⟨true,1472368⟩⟩, ⟨⟨false,158500⟩,⟨false,160376⟩⟩,
        ⟨⟨true,17689⟩,⟨true,16874⟩⟩, ⟨⟨false,1622⟩,⟨false,2322⟩⟩, ⟨⟨true,547⟩,⟨false,137⟩⟩], [
        ⟨⟨false,14294390807559⟩,⟨false,14308368361417⟩⟩,
        ⟨⟨true,1259959208720⟩,⟨true,1257509492833⟩⟩,
        ⟨⟨false,122197210262⟩,⟨false,122535640920⟩⟩,
        ⟨⟨true,12253641894⟩,⟨true,12209706187⟩⟩, ⟨⟨false,1255333638⟩,⟨false,1260868164⟩⟩,
        ⟨⟨true,131647310⟩,⟨true,130961626⟩⟩, ⟨⟨false,13864109⟩,⟨false,13948605⟩⟩,
        ⟨⟨true,1491844⟩,⟨true,1481014⟩⟩, ⟨⟨false,159447⟩,⟨false,161327⟩⟩,
        ⟨⟨true,17797⟩,⟨true,16978⟩⟩, ⟨⟨false,1640⟩,⟨false,2333⟩⟩, ⟨⟨true,548⟩,⟨false,135⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14298307687745⟩,⟨false,14312289847624⟩⟩, [
        ⟨⟨false,14237252144821⟩,⟨false,14251256740936⟩⟩,
        ⟨⟨true,1253483213125⟩,⟨true,1251035990807⟩⟩,
        ⟨⟨false,121606463159⟩,⟨false,121944122065⟩⟩,
        ⟨⟨true,12184612974⟩,⟨true,12140811131⟩⟩, ⟨⟨false,1248748772⟩,⟨false,1254263493⟩⟩,
        ⟨⟨true,130872086⟩,⟨true,130189099⟩⟩, ⟨⟨false,13787532⟩,⟨false,13871713⟩⟩,
        ⟨⟨true,1482854⟩,⟨true,1472032⟩⟩, ⟨⟨false,158506⟩,⟨false,160431⟩⟩,
        ⟨⟨true,17705⟩,⟨true,16842⟩⟩, ⟨⟨false,1606⟩,⟨false,2354⟩⟩, ⟨⟨true,563⟩,⟨false,169⟩⟩], [
        ⟨⟨false,14298307687745⟩,⟨false,14312289847624⟩⟩,
        ⟨⟨true,1259582512557⟩,⟨true,1257132080766⟩⟩,
        ⟨⟨false,122233513171⟩,⟨false,122572039790⟩⟩,
        ⟨⟨true,12250136130⟩,⟨true,12206188313⟩⟩, ⟨⟨false,1255672886⟩,⟨false,1261208879⟩⟩,
        ⟨⟨true,131614431⟩,⟨true,130928537⟩⟩, ⟨⟨false,13867281⟩,⟨false,13951845⟩⟩,
        ⟨⟨true,1491556⟩,⟨true,1480677⟩⟩, ⟨⟨false,159454⟩,⟨false,161382⟩⟩,
        ⟨⟨true,17813⟩,⟨true,16946⟩⟩, ⟨⟨false,1624⟩,⟨false,2365⟩⟩, ⟨⟨true,564⟩,⟨false,167⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14300496939507⟩,⟨false,14314482080035⟩⟩, [
        ⟨⟨false,14239427775187⟩,⟨false,14253435353955⟩⟩,
        ⟨⟨true,1253240502197⟩,⟨true,1250792786275⟩⟩,
        ⟨⟨false,121633581838⟩,⟨false,121971314228⟩⟩,
        ⟨⟨true,12181578254⟩,⟨true,12137766007⟩⟩, ⟨⟨false,1249088887⟩,⟨false,1254605055⟩⟩,
        ⟨⟨true,130833925⟩,⟨true,130150707⟩⟩, ⟨⟨false,13791799⟩,⟨false,13876054⟩⟩,
        ⟨⟨true,1482395⟩,⟨true,1471521⟩⟩, ⟨⟨false,158537⟩,⟨false,160510⟩⟩,
        ⟨⟨true,17721⟩,⟨true,16810⟩⟩, ⟨⟨false,1590⟩,⟨false,2386⟩⟩, ⟨⟨true,579⟩,⟨false,201⟩⟩], [
        ⟨⟨false,14300496939507⟩,⟨false,14314482080035⟩⟩,
        ⟨⟨true,1259338277287⟩,⟨true,1256887351070⟩⟩,
        ⟨⟨false,122260802702⟩,⟨false,122599403020⟩⟩,
        ⟨⟨true,12247082230⟩,⟨true,12203123971⟩⟩, ⟨⟨false,1256015159⟩,⟨false,1261552604⟩⟩,
        ⟨⟨true,131576029⟩,⟨true,130889901⟩⟩, ⟨⟨false,13871576⟩,⟨false,13956215⟩⟩,
        ⟨⟨true,1491093⟩,⟨true,1480164⟩⟩, ⟨⟨false,159485⟩,⟨false,161461⟩⟩,
        ⟨⟨true,17829⟩,⟨true,16914⟩⟩, ⟨⟨false,1608⟩,⟨false,2397⟩⟩, ⟨⟨true,580⟩,⟨false,199⟩⟩,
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
        (hz : (⟨⟨true,88353612946⟩,⟨true,78536544841⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,88353612946⟩,⟨true,78536544841⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z51B1
