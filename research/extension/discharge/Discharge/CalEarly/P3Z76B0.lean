import Discharge.CalEarly.P3Z76D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z76B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z76D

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

private def midA : Iv := ⟨⟨false,22644112583489⟩,⟨false,22646150758818⟩⟩
private def halfA : Iv := ⟨⟨false,4013828254681⟩,⟨false,4013891477321⟩⟩
private def midB : Iv := ⟨⟨false,30714998033293⟩,⟨false,30716048732277⟩⟩
private def halfB : Iv := ⟨⟨false,4056006496139⟩,⟨false,4057057195123⟩⟩
private def midDiff : Iv := ⟨⟨true,8070885449807⟩,⟨true,8069897973458⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139650053586⟩,⟨true,4139594753189⟩⟩,
    ⟨⟨false,132029467090⟩,⟨false,132030390921⟩⟩, ⟨⟨false,1177929932⟩,⟨false,1178020775⟩⟩,
    ⟨⟨true,13615557⟩,⟨true,13615430⟩⟩, ⟨⟨true,1046082⟩,⟨true,1045990⟩⟩,
    ⟨⟨false,10908⟩,⟨false,10913⟩⟩, ⟨⟨false,1358⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139596103172⟩,⟨false,4139648739468⟩⟩,
    ⟨⟨false,128795910495⟩,⟨false,128831914880⟩⟩, ⟨⟨false,1399925591⟩,⟨false,1400594857⟩⟩,
    ⟨⟨true,11404118⟩,⟨true,11391573⟩⟩, ⟨⟨true,1204448⟩,⟨true,1203187⟩⟩,
    ⟨⟨false,4339⟩,⟨false,4362⟩⟩, ⟨⟨false,1766⟩,⟨false,1773⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1829799341595⟩,⟨false,1830401170114⟩⟩, [
        ⟨⟨false,1818316439409⟩,⟨false,1818924208336⟩⟩,
        ⟨⟨true,203960549263⟩,⟨true,203793903265⟩⟩,
        ⟨⟨false,22872312312⟩,⟨false,22902305919⟩⟩, ⟨⟨true,2575187265⟩,⟨true,2570521116⟩⟩,
        ⟨⟨false,289280143⟩,⟨false,289954047⟩⟩, ⟨⟨true,32691418⟩,⟨true,32598342⟩⟩,
        ⟨⟨false,3678263⟩,⟨false,3690766⟩⟩, ⟨⟨true,417233⟩,⟨true,415566⟩⟩,
        ⟨⟨false,46997⟩,⟨false,47241⟩⟩, ⟨⟨true,5377⟩,⟨true,5303⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1829799341595⟩,⟨false,1830401170114⟩⟩,
        ⟨⟨true,205251056773⟩,⟨true,205084427648⟩⟩,
        ⟨⟨false,23017545923⟩,⟨false,23047612337⟩⟩, ⟨⟨true,2591570243⟩,⟨true,2586887312⟩⟩,
        ⟨⟨false,291126858⟩,⟨false,291803650⟩⟩, ⟨⟨true,32900510⟩,⟨true,32806990⟩⟩,
        ⟨⟨false,3701868⟩,⟨false,3714435⟩⟩, ⟨⟨true,419920⟩,⟨true,418239⟩⟩,
        ⟨⟨false,47301⟩,⟨false,47545⟩⟩, ⟨⟨true,5409⟩,⟨true,5339⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3161982025796⟩,⟨false,3162971391938⟩⟩, [
        ⟨⟨false,3144156355208⟩,⟨false,3145155941848⟩⟩,
        ⟨⟨true,333416594112⟩,⟨true,333139941731⟩⟩,
        ⟨⟨false,35514160652⟩,⟨false,35562089435⟩⟩, ⟨⟨true,3815476660⟩,⟨true,3808334418⟩⟩,
        ⟨⟨false,410696425⟩,⟨false,411685502⟩⟩, ⟨⟨true,44660332⟩,⟨true,44528994⟩⟩,
        ⟨⟨false,4852618⟩,⟨false,4869651⟩⟩, ⟨⟨true,533562⟩,⟨true,531342⟩⟩,
        ⟨⟨false,58414⟩,⟨false,58756⟩⟩, ⟨⟨true,6538⟩,⟨true,6411⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3161982025796⟩,⟨false,3162971391938⟩⟩,
        ⟨⟨true,335328094539⟩,⟨true,335051516318⟩⟩,
        ⟨⟨false,35720313139⟩,⟨false,35768345398⟩⟩, ⟨⟨true,3837852382⟩,⟨true,3830686702⟩⟩,
        ⟨⟨false,413132374⟩,⟨false,414125359⟩⟩, ⟨⟨true,44927663⟩,⟨true,44795739⟩⟩,
        ⟨⟨false,4881962⟩,⟨false,4899072⟩⟩, ⟨⟨true,536819⟩,⟨true,534582⟩⟩,
        ⟨⟨false,58774⟩,⟨false,59116⟩⟩, ⟨⟨true,6577⟩,⟨true,6451⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4123836215919⟩,⟨false,4125068884453⟩⟩, [
        ⟨⟨false,4102693182402⟩,⟨false,4103938970966⟩⟩,
        ⟨⟨true,413016141202⟩,⟨true,412667194438⟩⟩,
        ⟨⟨false,42129205234⟩,⟨false,42187580923⟩⟩, ⟨⟨true,4368352798⟩,⟨true,4359959630⟩⟩,
        ⟨⟨false,456810316⟩,⟨false,457936588⟩⟩, ⟨⟨true,48538989⟩,⟨true,48393315⟩⟩,
        ⟨⟨false,5177201⟩,⟨false,5195715⟩⟩, ⟨⟨true,561050⟩,⟨true,558657⟩⟩,
        ⟨⟨false,60696⟩,⟨false,61097⟩⟩, ⟨⟨true,6759⟩,⟨true,6582⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4123836215919⟩,⟨false,4125068884453⟩⟩,
        ⟨⟨true,415204225944⟩,⟨true,414855404120⟩⟩,
        ⟨⟨false,42358483587⟩,⟨false,42416974892⟩⟩, ⟨⟨true,4392668901⟩,⟨true,4384249873⟩⟩,
        ⟨⟨false,459409052⟩,⟨false,460539555⟩⟩, ⟨⟨true,48820059⟩,⟨true,48673768⟩⟩,
        ⟨⟨false,5207702⟩,⟨false,5226294⟩⟩, ⟨⟨true,564406⟩,⟨true,561995⟩⟩,
        ⟨⟨false,61066⟩,⟨false,61469⟩⟩, ⟨⟨true,6798⟩,⟨true,6623⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4812551683850⟩,⟨false,4813932457621⟩⟩, [
        ⟨⟨false,4789795267354⟩,⟨false,4791191003969⟩⟩,
        ⟨⟨true,459997617543⟩,⟨true,459601238829⟩⟩,
        ⟨⟨false,45347351651⟩,⟨false,45411612428⟩⟩, ⟨⟨true,4590429511⟩,⟨true,4581444332⟩⟩,
        ⟨⟨false,472109352⟩,⟨false,473289863⟩⟩, ⟨⟨true,49604247⟩,⟨true,49453835⟩⟩,
        ⟨⟨false,5250953⟩,⟨false,5269898⟩⟩, ⟨⟨true,566254⟩,⟨true,563785⟩⟩,
        ⟨⟨false,61033⟩,⟨false,61486⟩⟩, ⟨⟨true,6808⟩,⟨true,6583⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4812551683850⟩,⟨false,4813932457621⟩⟩,
        ⟨⟨true,462296709245⟩,⟨true,461900488044⟩⟩,
        ⟨⟨false,45584300100⟩,⟨false,45648680947⟩⟩, ⟨⟨true,4615278099⟩,⟨true,4606266273⟩⟩,
        ⟨⟨false,474745074⟩,⟨false,475929902⟩⟩, ⟨⟨true,49887906⟩,⟨true,49736870⟩⟩,
        ⟨⟨false,5281636⟩,⟨false,5300657⟩⟩, ⟨⟨true,569619⟩,⟨true,567135⟩⟩,
        ⟨⟨false,61404⟩,⟨false,61858⟩⟩, ⟨⟨true,6847⟩,⟨true,6624⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5301604282407⟩,⟨false,5303071709823⟩⟩, [
        ⟨⟨false,5278140712713⟩,⟨false,5279624186497⟩⟩,
        ⟨⟨true,486193262929⟩,⟨true,485765745285⟩⟩,
        ⟨⟨false,46757948418⟩,⟨false,46825368957⟩⟩, ⟨⟨true,4667194937⟩,⟨true,4657954980⟩⟩,
        ⟨⟨false,476283579⟩,⟨false,477482738⟩⟩, ⟨⟨true,49834569⟩,⟨true,49682836⟩⟩,
        ⟨⟨false,5263567⟩,⟨false,5282634⟩⟩, ⟨⟨true,566984⟩,⟨true,564460⟩⟩,
        ⟨⟨false,61048⟩,⟨false,61549⟩⟩, ⟨⟨true,6840⟩,⟨true,6567⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5301604282407⟩,⟨false,5303071709823⟩⟩,
        ⟨⟨true,488530694072⟩,⟨true,488103350458⟩⟩,
        ⟨⟨false,46996989480⟩,⟨false,47064531575⟩⟩, ⟨⟨true,4692158553⟩,⟨true,4682891730⟩⟩,
        ⟨⟨false,478925633⟩,⟨false,480129129⟩⟩, ⟨⟨true,50118580⟩,⟨true,49966220⟩⟩,
        ⟨⟨false,5294274⟩,⟨false,5313413⟩⟩, ⟨⟨true,570349⟩,⟨true,567812⟩⟩,
        ⟨⟨false,61419⟩,⟨false,61921⟩⟩, ⟨⟨true,6879⟩,⟨true,6608⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5645998968810⟩,⟨false,5647514396221⟩⟩, [
        ⟨⟨false,5622272739307⟩,⟨false,5623804784065⟩⟩,
        ⟨⟨true,499559092314⟩,⟨true,499111057367⟩⟩,
        ⟨⟨false,47281702246⟩,⟨false,47350694112⟩⟩, ⟨⟨true,4688079733⟩,⟨true,4678745581⟩⟩,
        ⟨⟨false,477117723⟩,⟨false,478322022⟩⟩, ⟨⟨true,49868650⟩,⟨true,49716625⟩⟩,
        ⟨⟨false,5264927⟩,⟨false,5284052⟩⟩, ⟨⟨true,567065⟩,⟨true,564492⟩⟩,
        ⟨⟨false,61032⟩,⟨false,61581⟩⟩, ⟨⟨true,6872⟩,⟨true,6551⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5645998968810⟩,⟨false,5647514396221⟩⟩,
        ⟨⟨true,501906943359⟩,⟨true,501459088782⟩⟩,
        ⟨⟨false,47521161630⟩,⟨false,47590275474⟩⟩, ⟨⟨true,4713060344⟩,⟨true,4703699284⟩⟩,
        ⟨⟨false,479760471⟩,⟨false,480969113⟩⟩, ⟨⟨true,50152692⟩,⟨true,50000034⟩⟩,
        ⟨⟨false,5295635⟩,⟨false,5314832⟩⟩, ⟨⟨true,570431⟩,⟨true,567844⟩⟩,
        ⟨⟨false,61403⟩,⟨false,61953⟩⟩, ⟨⟨true,6911⟩,⟨true,6592⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5886514125767⟩,⟨false,5888053991949⟩⟩, [
        ⟨⟨false,5862716650916⟩,⟨false,5864273381597⟩⟩,
        ⟨⟨true,505322430796⟩,⟨true,504860785144⟩⟩,
        ⟨⟨false,47423585246⟩,⟨false,47493251205⟩⟩, ⟨⟨true,4691706219⟩,⟨true,4682345920⟩⟩,
        ⟨⟨false,477211301⟩,⟨false,478416560⟩⟩, ⟨⟨true,49871185⟩,⟨true,49719088⟩⟩,
        ⟨⟨false,5264970⟩,⟨false,5284143⟩⟩, ⟨⟨true,567097⟩,⟨true,564476⟩⟩,
        ⟨⟨false,61016⟩,⟨false,61613⟩⟩, ⟨⟨true,6904⟩,⟨true,6535⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5886514125767⟩,⟨false,5888053991949⟩⟩,
        ⟨⟨true,507672088126⟩,⟨true,507210624295⟩⟩,
        ⟨⟨false,47663091620⟩,⟨false,47732879651⟩⟩, ⟨⟨true,4716688086⟩,⟨true,4707300870⟩⟩,
        ⟨⟨false,479854082⟩,⟨false,481063686⟩⟩, ⟨⟨true,50155228⟩,⟨true,50002497⟩⟩,
        ⟨⟨false,5295678⟩,⟨false,5314923⟩⟩, ⟨⟨true,570463⟩,⟨true,567828⟩⟩,
        ⟨⟨false,61387⟩,⟨false,61985⟩⟩, ⟨⟨true,6943⟩,⟨true,6576⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6053090572653⟩,⟨false,6054641081790⟩⟩, [
        ⟨⟨false,6029284773603⟩,⟨false,6030852205490⟩⟩,
        ⟨⟨true,506827058054⟩,⟨true,506356296427⟩⟩,
        ⟨⟨false,47440080364⟩,⟨false,47509935104⟩⟩, ⟨⟨true,4691911097⟩,⟨true,4682547337⟩⟩,
        ⟨⟨false,477213891⟩,⟨false,478419244⟩⟩, ⟨⟨true,49871248⟩,⟨true,49719102⟩⟩,
        ⟨⟨false,5264954⟩,⟨false,5284175⟩⟩, ⟨⟨true,567129⟩,⟨true,564460⟩⟩,
        ⟨⟨false,61000⟩,⟨false,61645⟩⟩, ⟨⟨true,6936⟩,⟨true,6519⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6053090572653⟩,⟨false,6054641081790⟩⟩,
        ⟨⟨true,509176816960⟩,⟨true,508706237157⟩⟩,
        ⟨⟨false,47679588048⟩,⟨false,47749564874⟩⟩, ⟨⟨true,4716892981⟩,⟨true,4707502304⟩⟩,
        ⟨⟨false,479856672⟩,⟨false,481066371⟩⟩, ⟨⟨true,50155291⟩,⟨true,50002511⟩⟩,
        ⟨⟨false,5295662⟩,⟨false,5314955⟩⟩, ⟨⟨true,570495⟩,⟨true,567812⟩⟩,
        ⟨⟨false,61371⟩,⟨false,62017⟩⟩, ⟨⟨true,6975⟩,⟨true,6560⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6167499989931⟩,⟨false,6169057766778⟩⟩, [
        ⟨⟨false,6143691051912⟩,⟨false,6145265780983⟩⟩,
        ⟨⟨true,506144088777⟩,⟨true,505667137952⟩⟩,
        ⟨⟨false,47446287075⟩,⟨false,47516225014⟩⟩, ⟨⟨true,4691847429⟩,⟨true,4682482409⟩⟩,
        ⟨⟨false,477214574⟩,⟨false,478419986⟩⟩, ⟨⟨true,49871261⟩,⟨true,49719067⟩⟩,
        ⟨⟨false,5264938⟩,⟨false,5284207⟩⟩, ⟨⟨true,567146⟩,⟨true,564429⟩⟩,
        ⟨⟨false,60984⟩,⟨false,61677⟩⟩, ⟨⟨true,6953⟩,⟨true,6488⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6167499989931⟩,⟨false,6169057766778⟩⟩,
        ⟨⟨true,508493815394⟩,⟨true,508017046675⟩⟩,
        ⟨⟨false,47685795111⟩,⟨false,47755855140⟩⟩, ⟨⟨true,4716829310⟩,⟨true,4707437370⟩⟩,
        ⟨⟨false,479857355⟩,⟨false,481067113⟩⟩, ⟨⟨true,50155304⟩,⟨true,50002476⟩⟩,
        ⟨⟨false,5295646⟩,⟨false,5314987⟩⟩, ⟨⟨true,570512⟩,⟨true,567781⟩⟩,
        ⟨⟨false,61355⟩,⟨false,62049⟩⟩, ⟨⟨true,6992⟩,⟨true,6529⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6245426616159⟩,⟨false,6246992624505⟩⟩, [
        ⟨⟨false,6221599615027⟩,⟨false,6223182657415⟩⟩,
        ⟨⟨true,504504962337⟩,⟨true,504023746235⟩⟩,
        ⟨⟨false,47482241273⟩,⟨false,47552349939⟩⟩, ⟨⟨true,4691028595⟩,⟨true,4681657617⟩⟩,
        ⟨⟨false,477233834⟩,⟨false,478439463⟩⟩, ⟨⟨true,49870819⟩,⟨true,49718573⟩⟩,
        ⟨⟨false,5264928⟩,⟨false,5284245⟩⟩, ⟨⟨true,567162⟩,⟨true,564397⟩⟩,
        ⟨⟨false,60968⟩,⟨false,61709⟩⟩, ⟨⟨true,6969⟩,⟨true,6456⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6245426616159⟩,⟨false,6246992624505⟩⟩,
        ⟨⟨true,506854277448⟩,⟨true,506373244539⟩⟩,
        ⟨⟨false,47721759001⟩,⟨false,47791989746⟩⟩, ⟨⟨true,4716010242⟩,⟨true,4706612343⟩⟩,
        ⟨⟨false,479876620⟩,⟨false,481086597⟩⟩, ⟨⟨true,50154861⟩,⟨true,50001982⟩⟩,
        ⟨⟨false,5295636⟩,⟨false,5315025⟩⟩, ⟨⟨true,570528⟩,⟨true,567749⟩⟩,
        ⟨⟨false,61339⟩,⟨false,62081⟩⟩, ⟨⟨true,7008⟩,⟨true,6497⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6298064091534⟩,⟨false,6299637892844⟩⟩, [
        ⟨⟨false,6274202062143⟩,⟨false,6275792992468⟩⟩,
        ⟨⟨true,502602079641⟩,⟨true,502117887924⟩⟩,
        ⟨⟨false,47552076079⟩,⟨false,47622389066⟩⟩, ⟨⟨true,4688429561⟩,⟨true,4679047429⟩⟩,
        ⟨⟨false,477331842⟩,⟨false,478538077⟩⟩, ⟨⟨true,49867096⟩,⟨true,49714777⟩⟩,
        ⟨⟨false,5265049⟩,⟨false,5284414⟩⟩, ⟨⟨true,567178⟩,⟨true,564365⟩⟩,
        ⟨⟨false,60952⟩,⟨false,61741⟩⟩, ⟨⟨true,6985⟩,⟨true,6424⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6298064091534⟩,⟨false,6299637892844⟩⟩,
        ⟨⟨true,504950091107⟩,⟨true,504466084323⟩⟩,
        ⟨⟨false,47791642985⟩,⟨false,47862078040⟩⟩, ⟨⟨true,4713409328⟩,⟨true,4704000272⟩⟩,
        ⟨⟨false,479974703⟩,⟨false,481185284⟩⟩, ⟨⟨true,50151138⟩,⟨true,49998185⟩⟩,
        ⟨⟨false,5295757⟩,⟨false,5315194⟩⟩, ⟨⟨true,570544⟩,⟨true,567717⟩⟩,
        ⟨⟨false,61323⟩,⟨false,62113⟩⟩, ⟨⟨true,7024⟩,⟨true,6465⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6333324659530⟩,⟨false,6334905187819⟩⟩, [
        ⟨⟨false,6309415694764⟩,⟨false,6311013439704⟩⟩,
        ⟨⟨true,500792941048⟩,⟨true,500306651347⟩⟩,
        ⟨⟨false,47645693963⟩,⟨false,47716209064⟩⟩, ⟨⟨true,4683550216⟩,⟨true,4674152950⟩⟩,
        ⟨⟨false,477587924⟩,⟨false,478795237⟩⟩, ⟨⟨true,49853587⟩,⟨true,49701148⟩⟩,
        ⟨⟨false,5265746⟩,⟨false,5285162⟩⟩, ⟨⟨true,567163⟩,⟨true,564302⟩⟩,
        ⟨⟨false,60936⟩,⟨false,61773⟩⟩, ⟨⟨true,7001⟩,⟨true,6392⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6333324659530⟩,⟨false,6334905187819⟩⟩,
        ⟨⟨true,503138506354⟩,⟨true,502652403606⟩⟩,
        ⟨⟨false,47885389267⟩,⟨false,47956026446⟩⟩, ⟨⟨true,4708523196⟩,⟨true,4699099000⟩⟩,
        ⟨⟨false,480231144⟩,⟨false,481442804⟩⟩, ⟨⟨true,50137607⟩,⟨true,49984541⟩⟩,
        ⟨⟨false,5296454⟩,⟨false,5315943⟩⟩, ⟨⟨true,570529⟩,⟨true,567654⟩⟩,
        ⟨⟨false,61307⟩,⟨false,62145⟩⟩, ⟨⟨true,7040⟩,⟨true,6433⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6356749067925⟩,⟨false,6358335073298⟩⟩, [
        ⟨⟨false,6332787839033⟩,⟨false,6334391132761⟩⟩,
        ⟨⟨true,499235368305⟩,⟨true,498747587530⟩⟩,
        ⟨⟨false,47749941057⟩,⟨false,47820638007⟩⟩, ⟨⟨true,4676542752⟩,⟨true,4667127982⟩⟩,
        ⟨⟨false,478060972⟩,⟨false,479269845⟩⟩, ⟨⟨true,49821538⟩,⟨true,49668925⟩⟩,
        ⟨⟨false,5267906⟩,⟨false,5287379⟩⟩, ⟨⟨true,567039⟩,⟨true,564127⟩⟩,
        ⟨⟨false,60922⟩,⟨false,61807⟩⟩, ⟨⟨true,7017⟩,⟨true,6360⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6356749067925⟩,⟨false,6358335073298⟩⟩,
        ⟨⟨true,501577420521⟩,⟨true,501089828628⟩⟩,
        ⟨⟨false,47989873532⟩,⟨false,48060692592⟩⟩, ⟨⟨true,4701499653⟩,⟨true,4692057940⟩⟩,
        ⟨⟨false,480705287⟩,⟨false,481918509⟩⟩, ⟨⟨true,50105485⟩,⟨true,49952246⟩⟩,
        ⟨⟨false,5298619⟩,⟨false,5318168⟩⟩, ⟨⟨true,570403⟩,⟨true,567479⟩⟩,
        ⟨⟨false,61293⟩,⟨false,62179⟩⟩, ⟨⟨true,7056⟩,⟨true,6401⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6372181452317⟩,⟨false,6373771735109⟩⟩, [
        ⟨⟨false,6348168247639⟩,⟨false,6349775872781⟩⟩,
        ⟨⟨true,497974601533⟩,⟨true,497485745288⟩⟩,
        ⟨⟨false,47853584177⟩,⟨false,47924435933⟩⟩, ⟨⟨true,4667997944⟩,⟨true,4658565060⟩⟩,
        ⟨⟨false,478767466⟩,⟨false,479978288⟩⟩, ⟨⟨true,49762980⟩,⟨true,49610124⟩⟩,
        ⟨⟨false,5272753⟩,⟨false,5292294⟩⟩, ⟨⟨true,566658⟩,⟨true,563693⟩⟩,
        ⟨⟨false,60932⟩,⟨false,61865⟩⟩, ⟨⟨true,7033⟩,⟨true,6328⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6372181452317⟩,⟨false,6373771735109⟩⟩,
        ⟨⟨true,500312368582⟩,⟨true,499823703005⟩⟩,
        ⟨⟨false,48093870959⟩,⟨false,48164844903⟩⟩, ⟨⟨true,4692925466⟩,⟨true,4683465615⟩⟩,
        ⟨⟨false,481414225⟩,⟨false,482629402⟩⟩, ⟨⟨true,50046721⟩,⟨true,49893240⟩⟩,
        ⟨⟨false,5303484⟩,⟨false,5323099⟩⟩, ⟨⟨true,570018⟩,⟨true,567044⟩⟩,
        ⟨⟨false,61303⟩,⟨false,62237⟩⟩, ⟨⟨true,7072⟩,⟨true,6369⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6382264283748⟩,⟨false,6383857801457⟩⟩, [
        ⟨⟨false,6358203251088⟩,⟨false,6359814149173⟩⟩,
        ⟨⟨true,496997544088⟩,⟨true,496507899002⟩⟩,
        ⟨⟨false,47948909708⟩,⟨false,48019888515⟩⟩, ⟨⟨true,4658678446⟩,⟨true,4649228132⟩⟩,
        ⟨⟨false,479680467⟩,⟨false,480893485⟩⟩, ⟨⟨true,49673374⟩,⟨true,49520212⟩⟩,
        ⟨⟨false,5281546⟩,⟨false,5301165⟩⟩, ⟨⟨true,565812⟩,⟨true,562796⟩⟩,
        ⟨⟨false,60993⟩,⟨false,61974⟩⟩, ⟨⟨true,7049⟩,⟨true,6296⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6382264283748⟩,⟨false,6383857801457⟩⟩,
        ⟨⟨true,499330635137⟩,⟨true,498841182035⟩⟩,
        ⟨⟨false,48189654581⟩,⟨false,48260755702⟩⟩, ⟨⟨true,4683560998⟩,⟨true,4674083679⟩⟩,
        ⟨⟨false,482331649⟩,⟨false,483549031⟩⟩, ⟨⟨true,49956678⟩,⟨true,49802891⟩⟩,
        ⟨⟨false,5312321⟩,⟨false,5332012⟩⟩, ⟨⟨true,569169⟩,⟨true,566143⟩⟩,
        ⟨⟨false,61365⟩,⟨false,62347⟩⟩, ⟨⟨true,7088⟩,⟨true,6337⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6388797349853⟩,⟨false,6390393250883⟩⟩, [
        ⟨⟨false,6364694769422⟩,⟨false,6366308075928⟩⟩,
        ⟨⟨true,496265170791⟩,⟨true,495774949543⟩⟩,
        ⟨⟨false,48031663219⟩,⟨false,48102743463⟩⟩, ⟨⟨true,4649313459⟩,⟨true,4639847253⟩⟩,
        ⟨⟨false,480741911⟩,⟨false,481957252⟩⟩, ⟨⟨true,49552899⟩,⟨true,49399378⟩⟩,
        ⟨⟨false,5295221⟩,⟨false,5314931⟩⟩, ⟨⟨true,564277⟩,⟨true,561208⟩⟩,
        ⟨⟨false,61147⟩,⟨false,62176⟩⟩, ⟨⟨true,7053⟩,⟨true,6252⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6388797349853⟩,⟨false,6390393250883⟩⟩,
        ⟨⟨true,498593559871⟩,⟨true,498103531388⟩⟩,
        ⟨⟨false,48272941022⟩,⟨false,48344143763⟩⟩, ⟨⟨true,4674135512⟩,⟨true,4664642254⟩⟩,
        ⟨⟨false,483399972⟩,⟨false,484619685⟩⟩, ⟨⟨true,49835419⟩,⟨true,49681274⟩⟩,
        ⟨⟨false,5326086⟩,⟨false,5345866⟩⟩, ⟨⟨true,567624⟩,⟨true,564541⟩⟩,
        ⟨⟨false,61519⟩,⟨false,62551⟩⟩, ⟨⟨true,7092⟩,⟨true,6292⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5199707729186⟩,⟨false,5205969914217⟩⟩, [
        ⟨⟨false,5168617621225⟩,⟨false,5174884570575⟩⟩,
        ⟨⟨true,566381719430⟩,⟨true,565263883233⟩⟩,
        ⟨⟨false,61903166022⟩,⟨false,62073597640⟩⟩, ⟨⟨true,6812209055⟩,⟨true,6788181768⟩⟩,
        ⟨⟨false,745360507⟩,⟨false,748593001⟩⟩, ⟨⟨true,82370739⟩,⟨true,81949077⟩⟩,
        ⟨⟨false,9021477⟩,⟨false,9075320⟩⟩, ⟨⟨true,1001175⟩,⟨true,994377⟩⟩,
        ⟨⟨false,109727⟩,⟨false,110600⟩⟩, ⟨⟨true,12251⟩,⟨true,12106⟩⟩,
        ⟨⟨false,1315⟩,⟨false,1379⟩⟩, ⟨⟨true,176⟩,⟨true,120⟩⟩], [
        ⟨⟨false,5199707729186⟩,⟨false,5205969914217⟩⟩,
        ⟨⟨true,569793179689⟩,⟨true,568673190717⟩⟩,
        ⟨⟨false,62277520004⟩,⟨false,62448485701⟩⟩, ⟨⟨true,6853459830⟩,⟨true,6829340652⟩⟩,
        ⟨⟨false,749891583⟩,⟨false,753137897⟩⟩, ⟨⟨true,82872119⟩,⟨true,82448524⟩⟩,
        ⟨⟨false,9076601⟩,⟨false,9130699⟩⟩, ⟨⟨true,1007300⟩,⟨true,1000469⟩⟩,
        ⟨⟨false,110398⟩,⟨false,111279⟩⟩, ⟨⟨true,12324⟩,⟨true,12179⟩⟩,
        ⟨⟨false,1324⟩,⟨false,1387⟩⟩, ⟨⟨true,177⟩,⟨true,123⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8497393227672⟩,⟨false,8507136866620⟩⟩, [
        ⟨⟨false,8451311770780⟩,⟨false,8461066280256⟩⟩,
        ⟨⟨true,879814201557⟩,⟨true,878103361077⟩⟩,
        ⟨⟨false,91770150103⟩,⟨false,92022491094⟩⟩, ⟨⟨true,9678976029⟩,⟨true,9644655918⟩⟩,
        ⟨⟨false,1019030555⟩,⟨false,1023488651⟩⟩, ⟨⟨true,108776279⟩,⟨true,108213608⟩⟩,
        ⟨⟨false,11546365⟩,⟨false,11616074⟩⟩, ⟨⟨true,1246070⟩,⟨true,1237490⟩⟩,
        ⟨⟨false,133159⟩,⟨false,134258⟩⟩, ⟨⟨true,14560⟩,⟨true,14345⟩⟩,
        ⟨⟨false,1507⟩,⟨false,1626⟩⟩, ⟨⟨true,222⟩,⟨true,115⟩⟩], [
        ⟨⟨false,8497393227672⟩,⟨false,8507136866620⟩⟩,
        ⟨⟨true,884660091112⟩,⟨true,882946449751⟩⟩,
        ⟨⟨false,92281871318⟩,⟨false,92534928404⟩⟩, ⟨⟨true,9733439416⟩,⟨true,9698998255⟩⟩,
        ⟨⟨false,1024829016⟩,⟨false,1029304870⟩⟩, ⟨⟨true,109400190⟩,⟨true,108835097⟩⟩,
        ⟨⟨false,11613255⟩,⟨false,11683282⟩⟩, ⟨⟨true,1253339⟩,⟨true,1244718⟩⟩,
        ⟨⟨false,133941⟩,⟨false,135047⟩⟩, ⟨⟨true,14645⟩,⟨true,14432⟩⟩,
        ⟨⟨false,1518⟩,⟨false,1636⟩⟩, ⟨⟨true,223⟩,⟨true,118⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10571100481153⟩,⟨false,10582725363547⟩⟩, [
        ⟨⟨false,10518172751336⟩,⟨false,10529813303693⟩⟩,
        ⟨⟨true,1047854192587⟩,⟨true,1045834754244⟩⟩,
        ⟨⟨false,105416074735⟩,⟨false,105706428509⟩⟩,
        ⟨⟨true,10796059472⟩,⟨true,10757565714⟩⟩, ⟨⟨false,1110014630⟩,⟨false,1114903447⟩⟩,
        ⟨⟨true,116274914⟩,⟨true,115669437⟩⟩, ⟨⟨false,12158739⟩,⟨false,12232625⟩⟩,
        ⟨⟨true,1296893⟩,⟨true,1287888⟩⟩, ⟨⟨false,137298⟩,⟨false,138478⟩⟩,
        ⟨⟨true,14931⟩,⟨true,14665⟩⟩, ⟨⟨false,1511⟩,⟨false,1679⟩⟩, ⟨⟨true,254⟩,⟨true,99⟩⟩], [
        ⟨⟨false,10571100481153⟩,⟨false,10582725363547⟩⟩,
        ⟨⟨true,1053258588691⟩,⟨true,1051236202741⟩⟩,
        ⟨⟨false,105973444047⟩,⟨false,106264570739⟩⟩,
        ⟨⟨true,10854271996⟩,⟨true,10815648791⟩⟩, ⟨⟨false,1116120342⟩,⟨false,1121027919⟩⟩,
        ⟨⟨true,116924224⟩,⟨true,116316220⟩⟩, ⟨⟨false,12227719⟩,⟨false,12301928⟩⟩,
        ⟨⟨true,1304336⟩,⟨true,1295287⟩⟩, ⟨⟨false,138092⟩,⟨false,139280⟩⟩,
        ⟨⟨true,15017⟩,⟨true,14752⟩⟩, ⟨⟨false,1522⟩,⟨false,1689⟩⟩, ⟨⟨true,255⟩,⟨true,102⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11864085726358⟩,⟨false,11876691622505⟩⟩, [
        ⟨⟨false,11808249130066⟩,⟨false,11820873793891⟩⟩,
        ⟨⟨true,1134349300073⟩,⟨true,1132171860925⟩⟩,
        ⟨⟨false,111215600876⟩,⟨false,111522909626⟩⟩,
        ⟨⟨true,11188630797⟩,⟨true,11148556033⟩⟩, ⟨⟨false,1136467786⟩,⟨false,1141493938⟩⟩,
        ⟨⟨true,118082264⟩,⟨true,117465323⟩⟩, ⟨⟨false,12281051⟩,⟨false,12355896⟩⟩,
        ⟨⟨true,1305345⟩,⟨true,1296228⟩⟩, ⟨⟨false,137847⟩,⟨false,139081⟩⟩,
        ⟨⟨true,14994⟩,⟨true,14679⟩⟩, ⟨⟨false,1495⟩,⟨false,1711⟩⟩, ⟨⟨true,286⟩,⟨true,83⟩⟩], [
        ⟨⟨false,11864085726358⟩,⟨false,11876691622505⟩⟩,
        ⟨⟨true,1139949817156⟩,⟨true,1137769419367⟩⟩,
        ⟨⟨false,111786238446⟩,⟨false,112094336073⟩⟩,
        ⟨⟨true,11247746246⟩,⟨true,11207539897⟩⟩, ⟨⟨false,1142634857⟩,⟨false,1147679988⟩⟩,
        ⟨⟨true,118735786⟩,⟨true,118116301⟩⟩, ⟨⟨false,12350319⟩,⟨false,12425488⟩⟩,
        ⟨⟨true,1312809⟩,⟨true,1303646⟩⟩, ⟨⟨false,138643⟩,⟨false,139884⟩⟩,
        ⟨⟨true,15081⟩,⟨true,14766⟩⟩, ⟨⟨false,1506⟩,⟨false,1721⟩⟩, ⟨⟨true,287⟩,⟨true,86⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12663455274942⟩,⟨false,12676549043074⟩⟩, [
        ⟨⟨false,12606503635111⟩,⟨false,12619617890571⟩⟩,
        ⟨⟨true,1176428301502⟩,⟨true,1174171155502⟩⟩,
        ⟨⟨false,113438797545⟩,⟨false,113753270201⟩⟩,
        ⟨⟨true,11307550599⟩,⟨true,11266932780⟩⟩, ⟨⟨false,1142806630⟩,⟨false,1147870806⟩⟩,
        ⟨⟨true,118426095⟩,⟨true,117806583⟩⟩, ⟨⟨false,12299501⟩,⟨false,12374547⟩⟩,
        ⟨⟨true,1306383⟩,⟨true,1297208⟩⟩, ⟨⟨false,137876⟩,⟨false,139160⟩⟩,
        ⟨⟨true,15026⟩,⟨true,14663⟩⟩, ⟨⟨false,1479⟩,⟨false,1743⟩⟩, ⟨⟨true,318⟩,⟨true,67⟩⟩], [
        ⟨⟨false,12663455274942⟩,⟨false,12676549043074⟩⟩,
        ⟨⟨true,1182088180381⟩,⟨true,1179828085866⟩⟩,
        ⟨⟨false,114012614381⟩,⟨false,114327879854⟩⟩,
        ⟨⟨true,11366837679⟩,⟨true,11326087810⟩⟩, ⟨⟨false,1148982963⟩,⟨false,1154066155⟩⟩,
        ⟨⟨true,119080122⟩,⟨true,118458067⟩⟩, ⟨⟨false,12368797⟩,⟨false,12444166⟩⟩,
        ⟨⟨true,1313848⟩,⟨true,1304628⟩⟩, ⟨⟨false,138672⟩,⟨false,139963⟩⟩,
        ⟨⟨true,15113⟩,⟨true,14750⟩⟩, ⟨⟨false,1490⟩,⟨false,1753⟩⟩, ⟨⟨true,319⟩,⟨true,70⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13153470460531⟩,⟨false,13166790611370⟩⟩, [
        ⟨⟨false,13096155718739⟩,⟨false,13109497174237⟩⟩,
        ⟨⟨true,1195183991344⟩,⟨true,1192886968264⟩⟩,
        ⟨⟨false,114162505686⟩,⟨false,114479775109⟩⟩,
        ⟨⟨true,11336004450⟩,⟨true,11295226291⟩⟩, ⟨⟨false,1143924182⟩,⟨false,1148996814⟩⟩,
        ⟨⟨true,118471098⟩,⟨true,117851134⟩⟩, ⟨⟨false,12301271⟩,⟨false,12376382⟩⟩,
        ⟨⟨true,1306481⟩,⟨true,1297255⟩⟩, ⟨⟨false,137860⟩,⟨false,139192⟩⟩,
        ⟨⟨true,15058⟩,⟨true,14647⟩⟩, ⟨⟨false,1463⟩,⟨false,1775⟩⟩, ⟨⟨true,350⟩,⟨true,51⟩⟩], [
        ⟨⟨false,13153470460531⟩,⟨false,13166790611370⟩⟩,
        ⟨⟨true,1200858059623⟩,⟨true,1198558094022⟩⟩,
        ⟨⟨false,114736883224⟩,⟨false,115054946287⟩⟩,
        ⟨⟨true,11395313964⟩,⟨true,11354403677⟩⟩, ⟨⟨false,1150101415⟩,⟨false,1155193067⟩⟩,
        ⟨⟨true,119125163⟩,⟨true,118502653⟩⟩, ⟨⟨false,12370570⟩,⟨false,12446004⟩⟩,
        ⟨⟨true,1313946⟩,⟨true,1304676⟩⟩, ⟨⟨false,138656⟩,⟨false,139995⟩⟩,
        ⟨⟨true,15145⟩,⟨true,14734⟩⟩, ⟨⟨false,1474⟩,⟨false,1785⟩⟩, ⟨⟨true,351⟩,⟨true,54⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13451307965269⟩,⟨false,13464721556944⟩⟩, [
        ⟨⟨false,13393906275790⟩,⟨false,13407341481177⟩⟩,
        ⟨⟨true,1202275785918⟩,⟨true,1199958733819⟩⟩,
        ⟨⟨false,114335590473⟩,⟨false,114653806886⟩⟩,
        ⟨⟨true,11340390831⟩,⟨true,11299576820⟩⟩, ⟨⟨false,1144036056⟩,⟨false,1149109967⟩⟩,
        ⟨⟨true,118474093⟩,⟨true,117854048⟩⟩, ⟨⟨false,12301325⟩,⟨false,12376486⟩⟩,
        ⟨⟨true,1306513⟩,⟨true,1297239⟩⟩, ⟨⟨false,137844⟩,⟨false,139224⟩⟩,
        ⟨⟨true,15090⟩,⟨true,14631⟩⟩, ⟨⟨false,1447⟩,⟨false,1807⟩⟩, ⟨⟨true,382⟩,⟨true,35⟩⟩], [
        ⟨⟨false,13451307965269⟩,⟨false,13464721556944⟩⟩,
        ⟨⟨true,1207952038064⟩,⟨true,1205632044876⟩⟩,
        ⟨⟨false,114910024217⟩,⟨false,115229034393⟩⟩,
        ⟨⟨true,11399701826⟩,⟨true,11358755683⟩⟩, ⟨⟨false,1150213329⟩,⟨false,1155306261⟩⟩,
        ⟨⟨true,119128161⟩,⟨true,118505569⟩⟩, ⟨⟨false,12370624⟩,⟨false,12446108⟩⟩,
        ⟨⟨true,1313978⟩,⟨true,1304660⟩⟩, ⟨⟨false,138640⟩,⟨false,140027⟩⟩,
        ⟨⟨true,15177⟩,⟨true,14718⟩⟩, ⟨⟨false,1458⟩,⟨false,1817⟩⟩, ⟨⟨true,383⟩,⟨true,38⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13630804941155⟩,⟨false,13644248246748⟩⟩, [
        ⟨⟨false,13573394011231⟩,⟨false,13586858994151⟩⟩,
        ⟨⟨true,1203937042684⟩,⟨true,1201609694435⟩⟩,
        ⟨⟨false,114353899104⟩,⟨false,114672331413⟩⟩,
        ⟨⟨true,11340618257⟩,⟨true,11299800285⟩⟩, ⟨⟨false,1144038918⟩,⟨false,1149112936⟩⟩,
        ⟨⟨true,118474159⟩,⟨true,117854066⟩⟩, ⟨⟨false,12301309⟩,⟨false,12376518⟩⟩,
        ⟨⟨true,1306545⟩,⟨true,1297223⟩⟩, ⟨⟨false,137828⟩,⟨false,139256⟩⟩,
        ⟨⟨true,15122⟩,⟨true,14615⟩⟩, ⟨⟨false,1431⟩,⟨false,1839⟩⟩, ⟨⟨true,414⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13630804941155⟩,⟨false,13644248246748⟩⟩,
        ⟨⟨true,1209613407563⟩,⟨true,1207283118212⟩⟩,
        ⟨⟨false,114928334301⟩,⟨false,115247560384⟩⟩,
        ⟨⟨true,11399929271⟩,⟨true,11358979166⟩⟩, ⟨⟨false,1150216192⟩,⟨false,1155309231⟩⟩,
        ⟨⟨true,119128227⟩,⟨true,118505587⟩⟩, ⟨⟨false,12370608⟩,⟨false,12446140⟩⟩,
        ⟨⟨true,1314010⟩,⟨true,1304644⟩⟩, ⟨⟨false,138624⟩,⟨false,140059⟩⟩,
        ⟨⟨true,15209⟩,⟨true,14702⟩⟩, ⟨⟨false,1442⟩,⟨false,1849⟩⟩, ⟨⟨true,415⟩,⟨true,22⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13738058732447⟩,⟨false,13751518793251⟩⟩, [
        ⟨⟨false,13680645273730⟩,⟨false,13694127037701⟩⟩,
        ⟨⟨true,1203359923978⟩,⟨true,1201026620058⟩⟩,
        ⟨⟨false,114358894672⟩,⟨false,114677399108⟩⟩,
        ⟨⟨true,11340569613⟩,⟨true,11299750613⟩⟩, ⟨⟨false,1144039408⟩,⟨false,1149113483⟩⟩,
        ⟨⟨true,118474174⟩,⟨true,117854033⟩⟩, ⟨⟨false,12301293⟩,⟨false,12376550⟩⟩,
        ⟨⟨true,1306562⟩,⟨true,1297192⟩⟩, ⟨⟨false,137812⟩,⟨false,139288⟩⟩,
        ⟨⟨true,15139⟩,⟨true,14584⟩⟩, ⟨⟨false,1415⟩,⟨false,1871⟩⟩, ⟨⟨true,431⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13738058732447⟩,⟨false,13751518793251⟩⟩,
        ⟨⟨true,1209036264167⟩,⟨true,1206700019370⟩⟩,
        ⟨⟨false,114933330128⟩,⟨false,115252628336⟩⟩,
        ⟨⟨true,11399880626⟩,⟨true,11358929490⟩⟩, ⟨⟨false,1150216682⟩,⟨false,1155309778⟩⟩,
        ⟨⟨true,119128242⟩,⟨true,118505554⟩⟩, ⟨⟨false,12370592⟩,⟨false,12446172⟩⟩,
        ⟨⟨true,1314027⟩,⟨true,1304613⟩⟩, ⟨⟨false,138608⟩,⟨false,140091⟩⟩,
        ⟨⟨true,15226⟩,⟨true,14671⟩⟩, ⟨⟨false,1426⟩,⟨false,1881⟩⟩, ⟨⟨true,432⟩,⟨false,9⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13801597634696⟩,⟨false,13815077675239⟩⟩, [
        ⟨⟨false,13744170710583⟩,⟨false,13757672522115⟩⟩,
        ⟨⟨true,1202083432808⟩,⟨true,1199746152297⟩⟩,
        ⟨⟨false,114385679789⟩,⟨false,114704333325⟩⟩,
        ⟨⟨true,11339985042⟩,⟨true,11299161198⟩⟩, ⟨⟨false,1144052596⟩,⟨false,1149126854⟩⟩,
        ⟨⟨true,118473890⟩,⟨true,117853699⟩⟩, ⟨⟨false,12301279⟩,⟨false,12376584⟩⟩,
        ⟨⟨true,1306578⟩,⟨true,1297160⟩⟩, ⟨⟨false,137796⟩,⟨false,139320⟩⟩,
        ⟨⟨true,15155⟩,⟨true,14552⟩⟩, ⟨⟨false,1399⟩,⟨false,1903⟩⟩, ⟨⟨true,447⟩,⟨false,44⟩⟩], [
        ⟨⟨false,13801597634696⟩,⟨false,13815077675239⟩⟩,
        ⟨⟨true,1207759479075⟩,⟨true,1205419258464⟩⟩,
        ⟨⟨false,114960121888⟩,⟨false,115279569192⟩⟩,
        ⟨⟨true,11399295900⟩,⟨true,11358339918⟩⟩, ⟨⟨false,1150229875⟩,⟨false,1155323154⟩⟩,
        ⟨⟨true,119127958⟩,⟨true,118505219⟩⟩, ⟨⟨false,12370578⟩,⟨false,12446206⟩⟩,
        ⟨⟨true,1314043⟩,⟨true,1304581⟩⟩, ⟨⟨false,138592⟩,⟨false,140123⟩⟩,
        ⟨⟨true,15242⟩,⟨true,14639⟩⟩, ⟨⟨false,1410⟩,⟨false,1913⟩⟩, ⟨⟨true,448⟩,⟨false,41⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13838920390855⟩,⟨false,13852418240174⟩⟩, [
        ⟨⟨false,13781470347248⟩,⟨false,13794990036982⟩⟩,
        ⟨⟨true,1200782180765⟩,⟨true,1198442128204⟩⟩,
        ⟨⟨false,114431746465⟩,⟨false,114750575598⟩⟩,
        ⟨⟨true,11338330511⟩,⟨true,11297497733⟩⟩, ⟨⟨false,1144112827⟩,⟨false,1149187547⟩⟩,
        ⟨⟨true,118471690⟩,⟨true,117851432⟩⟩, ⟨⟨false,12301336⟩,⟨false,12376690⟩⟩,
        ⟨⟨true,1306594⟩,⟨true,1297128⟩⟩, ⟨⟨false,137780⟩,⟨false,139352⟩⟩,
        ⟨⟨true,15171⟩,⟨true,14520⟩⟩, ⟨⟨false,1383⟩,⟨false,1935⟩⟩, ⟨⟨true,463⟩,⟨false,76⟩⟩], [
        ⟨⟨false,13838920390855⟩,⟨false,13852418240174⟩⟩,
        ⟨⟨true,1206457396738⟩,⟨true,1204114405115⟩⟩,
        ⟨⟨false,115006218802⟩,⟨false,115325841711⟩⟩,
        ⟨⟨true,11397640254⟩,⟨true,11356675337⟩⟩, ⟨⟨false,1150290145⟩,⟨false,1155383891⟩⟩,
        ⟨⟨true,119125757⟩,⟨true,118502951⟩⟩, ⟨⟨false,12370635⟩,⟨false,12446312⟩⟩,
        ⟨⟨true,1314059⟩,⟨true,1304549⟩⟩, ⟨⟨false,138576⟩,⟨false,140155⟩⟩,
        ⟨⟨true,15258⟩,⟨true,14607⟩⟩, ⟨⟨false,1394⟩,⟨false,1945⟩⟩, ⟨⟨true,464⟩,⟨false,73⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13860658143969⟩,⟨false,13874169999874⟩⟩, [
        ⟨⟨false,13803180942298⟩,⟨false,13816714692891⟩⟩,
        ⟨⟨true,1199701921425⟩,⟨true,1197359894324⟩⟩,
        ⟨⟨false,114485888854⟩,⟨false,114804887273⟩⟩,
        ⟨⟨true,11335597008⟩,⟨true,11294752279⟩⟩, ⟨⟨false,1144251811⟩,⟨false,1149327346⟩⟩,
        ⟨⟨true,118464595⟩,⟨true,117844243⟩⟩, ⟨⟨false,12301678⟩,⟨false,12377083⟩⟩,
        ⟨⟨true,1306600⟩,⟨true,1297086⟩⟩, ⟨⟨false,137764⟩,⟨false,139384⟩⟩,
        ⟨⟨true,15187⟩,⟨true,14488⟩⟩, ⟨⟨false,1367⟩,⟨false,1967⟩⟩, ⟨⟨true,479⟩,⟨false,108⟩⟩], [
        ⟨⟨false,13860658143969⟩,⟨false,13874169999874⟩⟩,
        ⟨⟨true,1205375766322⟩,⟨true,1203030801048⟩⟩,
        ⟨⟨false,115060430913⟩,⟨false,115380223145⟩⟩,
        ⟨⟨true,11394903179⟩,⟨true,11353926306⟩⟩, ⟨⟨false,1150429314⟩,⟨false,1155523875⟩⟩,
        ⟨⟨true,119118656⟩,⟨true,118495753⟩⟩, ⟨⟨false,12370977⟩,⟨false,12446705⟩⟩,
        ⟨⟨true,1314065⟩,⟨true,1304507⟩⟩, ⟨⟨false,138560⟩,⟨false,140187⟩⟩,
        ⟨⟨true,15274⟩,⟨true,14575⟩⟩, ⟨⟨false,1378⟩,⟨false,1977⟩⟩, ⟨⟨true,480⟩,⟨false,105⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13873211577855⟩,⟨false,13886733677547⟩⟩, [
        ⟨⟨false,13815707955486⟩,⟨false,13829251985678⟩⟩,
        ⟨⟨true,1198891360623⟩,⟨true,1196547899504⟩⟩,
        ⟨⟨false,114538563750⟩,⟨false,114857710584⟩⟩,
        ⟨⟨true,11332158867⟩,⟨true,11291300860⟩⟩, ⟨⟨false,1144477187⟩,⟨false,1149553853⟩⟩,
        ⟨⟨true,118449780⟩,⟨true,117829293⟩⟩, ⟨⟨false,12302634⟩,⟨false,12378094⟩⟩,
        ⟨⟨true,1306559⟩,⟨true,1296997⟩⟩, ⟨⟨false,137748⟩,⟨false,139416⟩⟩,
        ⟨⟨true,15203⟩,⟨true,14456⟩⟩, ⟨⟨false,1351⟩,⟨false,1999⟩⟩, ⟨⟨true,495⟩,⟨false,140⟩⟩], [
        ⟨⟨false,13873211577855⟩,⟨false,13886733677547⟩⟩,
        ⟨⟨true,1204563480974⟩,⟨true,1202217082274⟩⟩,
        ⟨⟨false,115113218861⟩,⟨false,115433159591⟩⟩,
        ⟨⟨true,11391457595⟩,⟨true,11350467428⟩⟩, ⟨⟨false,1150655184⟩,⟨false,1155750877⟩⟩,
        ⟨⟨true,119103805⟩,⟨true,118480769⟩⟩, ⟨⟨false,12371937⟩,⟨false,12447719⟩⟩,
        ⟨⟨true,1314024⟩,⟨true,1304418⟩⟩, ⟨⟨false,138544⟩,⟨false,140219⟩⟩,
        ⟨⟨true,15290⟩,⟨true,14543⟩⟩, ⟨⟨false,1362⟩,⟨false,2009⟩⟩, ⟨⟨true,496⟩,⟨false,137⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13880399731798⟩,⟨false,13893928963372⟩⟩, [
        ⟨⟨false,13822873192028⟩,⟨false,13836424374213⟩⟩,
        ⟨⟨true,1198320081241⟩,⟨true,1195975582628⟩⟩,
        ⟨⟨false,114584243263⟩,⟨false,114903512724⟩⟩,
        ⟨⟨true,11328495738⟩,⟨true,11287624542⟩⟩, ⟨⟨false,1144771790⟩,⟨false,1149849806⟩⟩,
        ⟨⟨true,118426040⟩,⟨true,117805377⟩⟩, ⟨⟨false,12304533⟩,⟨false,12380052⟩⟩,
        ⟨⟨true,1306428⟩,⟨true,1296817⟩⟩, ⟨⟨false,137735⟩,⟨false,139452⟩⟩,
        ⟨⟨true,15219⟩,⟨true,14424⟩⟩, ⟨⟨false,1335⟩,⟨false,2031⟩⟩, ⟨⟨true,511⟩,⟨false,172⟩⟩], [
        ⟨⟨false,13880399731798⟩,⟨false,13893928963372⟩⟩,
        ⟨⟨true,1203990363734⟩,⟨true,1201642927574⟩⟩,
        ⟨⟨false,115159046183⟩,⟨false,115479109683⟩⟩,
        ⟨⟨true,11387782539⟩,⟨true,11346779168⟩⟩, ⟨⟨false,1150950749⟩,⟨false,1156047797⟩⟩,
        ⟨⟨true,119079986⟩,⟨true,118456778⟩⟩, ⟨⟨false,12373840⟩,⟨false,12449684⟩⟩,
        ⟨⟨true,1313893⟩,⟨true,1304237⟩⟩, ⟨⟨false,138531⟩,⟨false,140255⟩⟩,
        ⟨⟨true,15306⟩,⟨true,14511⟩⟩, ⟨⟨false,1346⟩,⟨false,2041⟩⟩, ⟨⟨true,512⟩,⟨false,169⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13884480849680⟩,⟨false,13898014867664⟩⟩, [
        ⟨⟨false,13826935933919⟩,⟨false,13840491911585⟩⟩,
        ⟨⟨true,1197934812281⟩,⟨true,1195589577199⟩⟩,
        ⟨⟨false,114620854012⟩,⟨false,114940220914⟩⟩,
        ⟨⟨true,11325009598⟩,⟨true,11284126270⟩⟩, ⟨⟨false,1145104431⟩,⟨false,1150183899⟩⟩,
        ⟨⟨true,118394253⟩,⟨true,117773386⟩⟩, ⟨⟨false,12307557⟩,⟨false,12383141⟩⟩,
        ⟨⟨true,1306160⟩,⟨true,1296498⟩⟩, ⟨⟨false,137740⟩,⟨false,139505⟩⟩,
        ⟨⟨true,15235⟩,⟨true,14392⟩⟩, ⟨⟨false,1319⟩,⟨false,2063⟩⟩, ⟨⟨true,527⟩,⟨false,204⟩⟩], [
        ⟨⟨false,13884480849680⟩,⟨false,13898014867664⟩⟩,
        ⟨⟨true,1203603344917⟩,⟨true,1201255171821⟩⟩,
        ⟨⟨false,115195823908⟩,⟨false,115515985025⟩⟩,
        ⟨⟨true,11384280432⟩,⟨true,11343264900⟩⟩, ⟨⟨false,1151284917⟩,⟨false,1156383420⟩⟩,
        ⟨⟨true,119048055⟩,⟨true,118424638⟩⟩, ⟨⟨false,12376878⟩,⟨false,12452788⟩⟩,
        ⟨⟨true,1313623⟩,⟨true,1303917⟩⟩, ⟨⟨false,138536⟩,⟨false,140308⟩⟩,
        ⟨⟨true,15322⟩,⟨true,14479⟩⟩, ⟨⟨false,1330⟩,⟨false,2073⟩⟩, ⟨⟨true,528⟩,⟨false,201⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13886778309096⟩,⟨false,13900315446931⟩⟩, [
        ⟨⟨false,13829219492574⟩,⟨false,13842778592325⟩⟩,
        ⟨⟨true,1197683607694⟩,⟨true,1195337861053⟩⟩,
        ⟨⟨false,114648530970⟩,⟨false,114967973125⟩⟩,
        ⟨⟨true,11321955523⟩,⟨true,11281061670⟩⟩, ⟨⟨false,1145441952⟩,⟨false,1150522863⟩⟩,
        ⟨⟨true,118356912⟩,⟨true,117735817⟩⟩, ⟨⟨false,12311676⟩,⟨false,12387327⟩⟩,
        ⟨⟨true,1305724⟩,⟨true,1296011⟩⟩, ⟨⟨false,137766⟩,⟨false,139580⟩⟩,
        ⟨⟨true,15251⟩,⟨true,14360⟩⟩, ⟨⟨false,1303⟩,⟨false,2095⟩⟩, ⟨⟨true,543⟩,⟨false,236⟩⟩], [
        ⟨⟨false,13886778309096⟩,⟨false,13900315446931⟩⟩,
        ⟨⟨true,1203350606377⟩,⟨true,1201001920908⟩⟩,
        ⟨⟨false,115223670399⟩,⟨false,115543906980⟩⟩,
        ⟨⟨true,11381207587⟩,⟨true,11340181495⟩⟩, ⟨⟨false,1151624520⟩,⟨false,1156724470⟩⟩,
        ⟨⟨true,119010483⟩,⟨true,118386838⟩⟩, ⟨⟨false,12381022⟩,⟨false,12457003⟩⟩,
        ⟨⟨true,1313184⟩,⟨true,1303428⟩⟩, ⟨⟨false,138563⟩,⟨false,140383⟩⟩,
        ⟨⟨true,15338⟩,⟨true,14447⟩⟩, ⟨⟨false,1314⟩,⟨false,2105⟩⟩, ⟨⟨true,544⟩,⟨false,233⟩⟩,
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
        (hz : (⟨⟨false,392682724206⟩,⟨false,402499792311⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,392682724206⟩,⟨false,402499792311⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z76B0
