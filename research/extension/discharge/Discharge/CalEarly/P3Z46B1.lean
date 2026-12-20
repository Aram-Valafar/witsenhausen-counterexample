import Discharge.CalEarly.P3Z46D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z46B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z46D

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

private def midA : Iv := ⟨⟨false,22523915885072⟩,⟨false,22525953361615⟩⟩
private def halfA : Iv := ⟨⟨false,4010105406000⟩,⟨false,4010168537186⟩⟩
private def midB : Iv := ⟨⟨false,30653038259743⟩,⟨false,30654088563609⟩⟩
private def halfB : Iv := ⟨⟨false,4117966664807⟩,⟨false,4119016968673⟩⟩
private def midDiff : Iv := ⟨⟨true,8129122374674⟩,⟨true,8128135201991⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136548169094⟩,⟨true,4136495735056⟩⟩,
    ⟨⟨false,131975194433⟩,⟨false,131976115341⟩⟩, ⟨⟨false,1172574394⟩,⟨false,1172665191⟩⟩,
    ⟨⟨true,13622040⟩,⟨true,13621919⟩⟩, ⟨⟨true,1040975⟩,⟨true,1040883⟩⟩,
    ⟨⟨false,10952⟩,⟨false,10955⟩⟩, ⟨⟨false,1347⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136495008767⟩,⟨false,4136548931289⟩⟩,
    ⟨⟨false,130918257309⟩,⟨false,130954247803⟩⟩, ⟨⟨false,1439106104⟩,⟨false,1439773147⟩⟩,
    ⟨⟨true,12116227⟩,⟨true,12103879⟩⟩, ⟨⟨true,1275966⟩,⟨true,1274723⟩⟩,
    ⟨⟨false,5186⟩,⟨false,5208⟩⟩, ⟨⟨false,1932⟩,⟨false,1940⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1798616303888⟩,⟨false,1799205921612⟩⟩, [
        ⟨⟨false,1787328866084⟩,⟨false,1787923816604⟩⟩,
        ⟨⟨true,200486428401⟩,⟨true,200327602036⟩⟩,
        ⟨⟨false,22484019874⟩,⟨false,22512416961⟩⟩, ⟨⟨true,2531369612⟩,⟨true,2526963980⟩⟩,
        ⟨⟨false,284387313⟩,⟨false,285022740⟩⟩, ⟨⟨true,32135677⟩,⟨true,32047974⟩⟩,
        ⟨⟨false,3616272⟩,⟨false,3628050⟩⟩, ⟨⟨true,410148⟩,⟨true,408574⟩⟩,
        ⟨⟨false,46209⟩,⟨false,46439⟩⟩, ⟨⟨true,5284⟩,⟨true,5214⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1798616303888⟩,⟨false,1799205921612⟩⟩,
        ⟨⟨true,201755036691⟩,⟨true,201596199763⟩⟩,
        ⟨⟨false,22626790412⟩,⟨false,22655258774⟩⟩, ⟨⟨true,2547474837⟩,⟨true,2543053114⟩⟩,
        ⟨⟨false,286202819⟩,⟨false,286840994⟩⟩, ⟨⟨true,32341224⟩,⟨true,32253102⟩⟩,
        ⟨⟨false,3639479⟩,⟨false,3651318⟩⟩, ⟨⟨true,412784⟩,⟨true,411204⟩⟩,
        ⟨⟨false,46506⟩,⟨false,46739⟩⟩, ⟨⟨true,5319⟩,⟨true,5245⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3111022420802⟩,⟨false,3111992485172⟩⟩, [
        ⟨⟨false,3093485721756⟩,⟨false,3094465012083⟩⟩,
        ⟨⟨true,328027161026⟩,⟨true,327763559475⟩⟩,
        ⟨⟨false,34940160857⟩,⟨false,34985541114⟩⟩, ⟨⟨true,3753433576⟩,⟨true,3746688292⟩⟩,
        ⟨⟨false,404038389⟩,⟨false,404971356⟩⟩, ⟨⟨true,43929873⟩,⟨true,43806055⟩⟩,
        ⟨⟨false,4773729⟩,⟨false,4789781⟩⟩, ⟨⟨true,524788⟩,⟨true,522693⟩⟩,
        ⟨⟨false,57463⟩,⟨false,57789⟩⟩, ⟨⟨true,6429⟩,⟨true,6307⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3111022420802⟩,⟨false,3111992485172⟩⟩,
        ⟨⟨true,329907669930⟩,⟨true,329644099079⟩⟩,
        ⟨⟨false,35142961415⟩,⟨false,35188443047⟩⟩, ⟨⟨true,3775444378⟩,⟨true,3768676620⟩⟩,
        ⟨⟨false,406434620⟩,⟨false,407371305⟩⟩, ⟨⟨true,44192819⟩,⟨true,44068448⟩⟩,
        ⟨⟨false,4802588⟩,⟨false,4818721⟩⟩, ⟨⟨true,527988⟩,⟨true,525880⟩⟩,
        ⟨⟨false,57816⟩,⟨false,58143⟩⟩, ⟨⟨true,6470⟩,⟨true,6341⟩⟩,
        ⟨⟨false,662⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4060729780637⟩,⟨false,4061939170400⟩⟩, [
        ⟨⟨false,4039916872501⟩,⟨false,4041138151324⟩⟩,
        ⟨⟨true,406630272029⟩,⟨true,406297869594⟩⟩,
        ⟨⟨false,41473550215⟩,⟨false,41528825627⟩⟩, ⟨⟨true,4299509873⟩,⟨true,4291581424⟩⟩,
        ⟨⟨false,449595865⟩,⟨false,450658548⟩⟩, ⟨⟨true,47761648⟩,⟨true,47624278⟩⟩,
        ⟨⟨false,5094484⟩,⟨false,5111938⟩⟩, ⟨⟨true,551952⟩,⟨true,549689⟩⟩,
        ⟨⟨false,59718⟩,⟨false,60104⟩⟩, ⟨⟨true,6648⟩,⟨true,6476⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4060729780637⟩,⟨false,4061939170400⟩⟩,
        ⟨⟨true,408783980794⟩,⟨true,408451651177⟩⟩,
        ⟨⟨false,41699196187⟩,⟨false,41754584903⟩⟩, ⟨⟨true,4323437729⟩,⟨true,4315484473⟩⟩,
        ⟨⟨false,452152958⟩,⟨false,453219660⟩⟩, ⟨⟨true,48038173⟩,⟨true,47900218⟩⟩,
        ⟨⟨false,5124490⟩,⟨false,5142022⟩⟩, ⟨⟨true,555245⟩,⟨true,552971⟩⟩,
        ⟨⟨false,60081⟩,⟨false,60467⟩⟩, ⟨⟨true,6690⟩,⟨true,6510⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4742288374627⟩,⟨false,4743643727115⟩⟩, [
        ⟨⟨false,4719878198297⟩,⟨false,4721247145052⟩⟩,
        ⟨⟨true,453132998738⟩,⟨true,452755494311⟩⟩,
        ⟨⟨false,44659795080⟩,⟨false,44720647700⟩⟩, ⟨⟨true,4519411554⟩,⟨true,4510922416⟩⟩,
        ⟨⟨false,464750357⟩,⟨false,465864419⟩⟩, ⟨⟨true,48816882⟩,⟨true,48675019⟩⟩,
        ⟨⟨false,5167574⟩,⟨false,5185435⟩⟩, ⟨⟨true,557108⟩,⟨true,554771⟩⟩,
        ⟨⟨false,60051⟩,⟨false,60489⟩⟩, ⟨⟨true,6697⟩,⟨true,6477⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4742288374627⟩,⟨false,4743643727115⟩⟩,
        ⟨⟨true,455396635685⟩,⟨true,455019232374⟩⟩,
        ⟨⟨false,44893038110⟩,⟨false,44954008426⟩⟩, ⟨⟨true,4543866923⟩,⟨true,4535352224⟩⟩,
        ⟨⟨false,467344100⟩,⟨false,468462267⟩⟩, ⟨⟨true,49095972⟩,⟨true,48953520⟩⟩,
        ⟨⟨false,5197758⟩,⟨false,5215700⟩⟩, ⟨⟨true,560415⟩,⟨true,558066⟩⟩,
        ⟨⟨false,60415⟩,⟨false,60853⟩⟩, ⟨⟨true,6739⟩,⟨true,6511⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5227362857433⟩,⟨false,5228803761625⟩⟩, [
        ⟨⟨false,5204250789556⟩,⟨false,5205706296490⟩⟩,
        ⟨⟨true,479124694779⟩,⟨true,478717602903⟩⟩,
        ⟨⟨false,46060031872⟩,⟨false,46123881635⟩⟩, ⟨⟨true,4595631362⟩,⟨true,4586900478⟩⟩,
        ⟨⟨false,468897103⟩,⟨false,470028872⟩⟩, ⟨⟨true,49045717⟩,⟨true,48902594⟩⟩,
        ⟨⟨false,5180114⟩,⟨false,5198092⟩⟩, ⟨⟨true,557833⟩,⟨true,555443⟩⟩,
        ⟨⟨false,60066⟩,⟨false,60552⟩⟩, ⟨⟨true,6729⟩,⟨true,6461⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5227362857433⟩,⟨false,5228803761625⟩⟩,
        ⟨⟨true,481426402374⟩,⟨true,481019426266⟩⟩,
        ⟨⟨false,46295353541⟩,⟨false,46359322469⟩⟩, ⟨⟨true,4620201026⟩,⟨true,4611444374⟩⟩,
        ⟨⟨false,471497139⟩,⟨false,472633034⟩⟩, ⟨⟨true,49325157⟩,⟨true,49181444⟩⟩,
        ⟨⟨false,5210318⟩,⟨false,5228376⟩⟩, ⟨⟨true,561141⟩,⟨true,558739⟩⟩,
        ⟨⟨false,60430⟩,⟨false,60916⟩⟩, ⟨⟨true,6771⟩,⟨true,6495⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5569740577738⟩,⟨false,5571228943354⟩⟩, [
        ⟨⟨false,5546367068824⟩,⟨false,5547870571034⟩⟩,
        ⟨⟨true,492420493184⟩,⟨true,491993914864⟩⟩,
        ⟨⟨false,46581425294⟩,⟨false,46646767770⟩⟩, ⟨⟨true,4616431253⟩,⟨true,4607610757⟩⟩,
        ⟨⟨false,469728545⟩,⟨false,470865216⟩⟩, ⟨⟨true,49079696⟩,⟨true,48936290⟩⟩,
        ⟨⟨false,5181471⟩,⟨false,5199508⟩⟩, ⟨⟨true,557914⟩,⟨true,555475⟩⟩,
        ⟨⟨false,60050⟩,⟨false,60584⟩⟩, ⟨⟨true,6761⟩,⟨true,6445⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5569740577738⟩,⟨false,5571228943354⟩⟩,
        ⟨⟨true,494732579709⟩,⟨true,494306122808⟩⟩,
        ⟨⟨false,46817163866⟩,⟨false,46882625938⟩⟩, ⟨⟨true,4641017866⟩,⟨true,4632171555⟩⟩,
        ⟨⟨false,472329276⟩,⟨false,473470073⟩⟩, ⟨⟨true,49359165⟩,⟨true,49215170⟩⟩,
        ⟨⟨false,5211677⟩,⟨false,5229793⟩⟩, ⟨⟨true,561222⟩,⟨true,558771⟩⟩,
        ⟨⟨false,60414⟩,⟨false,60948⟩⟩, ⟨⟨true,6803⟩,⟨true,6479⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5809399938906⟩,⟨false,5810912492047⟩⟩, [
        ⟨⟨false,5785955268962⟩,⟨false,5787483190507⟩⟩,
        ⟨⟨true,498170429124⟩,⟨true,497730922760⟩⟩,
        ⟨⟨false,46723170937⟩,⟨false,46789155565⟩⟩, ⟨⟨true,4620057298⟩,⟨true,4611211813⟩⟩,
        ⟨⟨false,469822247⟩,⟨false,470959838⟩⟩, ⟨⟨true,49082235⟩,⟨true,48938759⟩⟩,
        ⟨⟨false,5181514⟩,⟨false,5199599⟩⟩, ⟨⟨true,557946⟩,⟨true,555459⟩⟩,
        ⟨⟨false,60034⟩,⟨false,60616⟩⟩, ⟨⟨true,6793⟩,⟨true,6429⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5809399938906⟩,⟨false,5810912492047⟩⟩,
        ⟨⟨true,500484322095⟩,⟨true,500044938420⟩⟩,
        ⟨⟨false,46958956548⟩,⟨false,47025060870⟩⟩, ⟨⟨true,4644645168⟩,⟨true,4635773858⟩⟩,
        ⟨⟨false,472423012⟩,⟨false,473564727⟩⟩, ⟨⟨true,49361707⟩,⟨true,49217640⟩⟩,
        ⟨⟨false,5211720⟩,⟨false,5229884⟩⟩, ⟨⟨true,561254⟩,⟨true,558755⟩⟩,
        ⟨⟨false,60398⟩,⟨false,60980⟩⟩, ⟨⟨true,6835⟩,⟨true,6463⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5975769983459⟩,⟨false,5977293063332⟩⟩, [
        ⟨⟨false,5952316947259⟩,⟨false,5953855450122⟩⟩,
        ⟨⟨true,499679097214⟩,⟨true,499230924668⟩⟩,
        ⟨⟨false,46739757588⟩,⟨false,46805923476⟩⟩, ⟨⟨true,4620263654⟩,⟨true,4611414827⟩⟩,
        ⟨⟨false,469824862⟩,⟨false,470962548⟩⟩, ⟨⟨true,49082298⟩,⟨true,48938774⟩⟩,
        ⟨⟨false,5181498⟩,⟨false,5199631⟩⟩, ⟨⟨true,557978⟩,⟨true,555443⟩⟩,
        ⟨⟨false,60018⟩,⟨false,60648⟩⟩, ⟨⟨true,6825⟩,⟨true,6413⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5975769983459⟩,⟨false,5977293063332⟩⟩,
        ⟨⟨true,501993092535⟩,⟨true,501545042672⟩⟩,
        ⟨⟨false,46975544524⟩,⟨false,47041830115⟩⟩, ⟨⟨true,4644851542⟩,⟨true,4635976890⟩⟩,
        ⟨⟨false,472425627⟩,⟨false,473567437⟩⟩, ⟨⟨true,49361770⟩,⟨true,49217655⟩⟩,
        ⟨⟨false,5211704⟩,⟨false,5229916⟩⟩, ⟨⟨true,561286⟩,⟨true,558739⟩⟩,
        ⟨⟨false,60382⟩,⟨false,61012⟩⟩, ⟨⟨true,6867⟩,⟨true,6447⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6090305351469⟩,⟨false,6091835636526⟩⟩, [
        ⟨⟨false,6066849204057⟩,⟨false,6068394939573⟩⟩,
        ⟨⟨true,499000143913⟩,⟨true,498546076413⟩⟩,
        ⟨⟨false,46745912745⟩,⟨false,46812157930⟩⟩, ⟨⟨true,4620200726⟩,⟨true,4611350696⟩⟩,
        ⟨⟨false,469825533⟩,⟨false,470963280⟩⟩, ⟨⟨true,49082311⟩,⟨true,48938739⟩⟩,
        ⟨⟨false,5181482⟩,⟨false,5199663⟩⟩, ⟨⟨true,557995⟩,⟨true,555412⟩⟩,
        ⟨⟨false,60002⟩,⟨false,60680⟩⟩, ⟨⟨true,6842⟩,⟨true,6382⟩⟩,
        ⟨⟨false,554⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6090305351469⟩,⟨false,6091835636526⟩⟩,
        ⟨⟨true,501314107332⟩,⟨true,500860162787⟩⟩,
        ⟨⟨false,46981700030⟩,⟨false,47048064919⟩⟩, ⟨⟨true,4644788608⟩,⟨true,4635912752⟩⟩,
        ⟨⟨false,472426298⟩,⟨false,473568169⟩⟩, ⟨⟨true,49361783⟩,⟨true,49217620⟩⟩,
        ⟨⟨false,5211688⟩,⟨false,5229948⟩⟩, ⟨⟨true,561303⟩,⟨true,558708⟩⟩,
        ⟨⟨false,60366⟩,⟨false,61044⟩⟩, ⟨⟨true,6884⟩,⟨true,6416⟩⟩,
        ⟨⟨false,558⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6168501748000⟩,⟨false,6170040237040⟩⟩, [
        ⟨⟨false,6145027559001⟩,⟨false,6146581576094⟩⟩,
        ⟨⟨true,497359099135⟩,⟨true,496900956861⟩⟩,
        ⟨⟨false,46781832345⟩,⟨false,46848239864⟩⟩, ⟨⟨true,4619384326⟩,⟨true,4610528626⟩⟩,
        ⟨⟨false,469844698⟩,⟨false,470982653⟩⟩, ⟨⟨true,49081870⟩,⟨true,48938247⟩⟩,
        ⟨⟨false,5181472⟩,⟨false,5199701⟩⟩, ⟨⟨true,558011⟩,⟨true,555380⟩⟩,
        ⟨⟨false,59986⟩,⟨false,60712⟩⟩, ⟨⟨true,6858⟩,⟨true,6350⟩⟩,
        ⟨⟨false,538⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6168501748000⟩,⟨false,6170040237040⟩⟩,
        ⟨⟨true,499672652362⟩,⟨true,499214634078⟩⟩,
        ⟨⟨false,47017629266⟩,⟨false,47084156488⟩⟩, ⟨⟨true,4643971976⟩,⟨true,4635090446⟩⟩,
        ⟨⟨false,472445470⟩,⟨false,473587551⟩⟩, ⟨⟨true,49361342⟩,⟨true,49217128⟩⟩,
        ⟨⟨false,5211678⟩,⟨false,5229986⟩⟩, ⟨⟨true,561319⟩,⟨true,558676⟩⟩,
        ⟨⟨false,60350⟩,⟨false,61076⟩⟩, ⟨⟨true,6900⟩,⟨true,6384⟩⟩,
        ⟨⟨false,542⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6221446831753⟩,⟨false,6222993116016⟩⟩, [
        ⟨⟨false,6197937520184⟩,⟨false,6199499422873⟩⟩,
        ⟨⟨true,495447992206⟩,⟨true,494986995879⟩⟩,
        ⟨⟨false,46851864977⟩,⟨false,46918467624⟩⟩, ⟨⟨true,4616781725⟩,⟨true,4607915385⟩⟩,
        ⟨⟨false,469942700⟩,⟨false,471081239⟩⟩, ⟨⟨true,49078152⟩,⟨true,48934459⟩⟩,
        ⟨⟨false,5181593⟩,⟨false,5199870⟩⟩, ⟨⟨true,558027⟩,⟨true,555348⟩⟩,
        ⟨⟨false,59970⟩,⟨false,60744⟩⟩, ⟨⟨true,6874⟩,⟨true,6318⟩⟩,
        ⟨⟨false,522⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6221446831753⟩,⟨false,6222993116016⟩⟩,
        ⟨⟨true,497760240178⟩,⟨true,497299369496⟩⟩,
        ⟨⟨false,47087711069⟩,⟨false,47154433410⟩⟩, ⟨⟨true,4641367501⟩,⟨true,4632475324⟩⟩,
        ⟨⟨false,472543543⟩,⟨false,473686208⟩⟩, ⟨⟨true,49357623⟩,⟨true,49213338⟩⟩,
        ⟨⟨false,5211799⟩,⟨false,5230155⟩⟩, ⟨⟨true,561335⟩,⟨true,558644⟩⟩,
        ⟨⟨false,60334⟩,⟨false,61108⟩⟩, ⟨⟨true,6916⟩,⟨true,6352⟩⟩,
        ⟨⟨false,526⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6256998199441⟩,⟨false,6258551233459⟩⟩, [
        ⟨⟨false,6233441683330⟩,⟨false,6235010419270⟩⟩,
        ⟨⟨true,493626123557⟩,⟨true,493163105350⟩⟩,
        ⟨⟨false,46946029213⟩,⟨false,47012825790⟩⟩, ⟨⟨true,4611879703⟩,⟨true,4602998886⟩⟩,
        ⟨⟨false,470199670⟩,⟨false,471339237⟩⟩, ⟨⟨true,49064609⟩,⟨true,48920806⟩⟩,
        ⟨⟨false,5182290⟩,⟨false,5200619⟩⟩, ⟨⟨true,558012⟩,⟨true,555285⟩⟩,
        ⟨⟨false,59954⟩,⟨false,60776⟩⟩, ⟨⟨true,6890⟩,⟨true,6286⟩⟩,
        ⟨⟨false,506⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6256998199441⟩,⟨false,6258551233459⟩⟩,
        ⟨⟨true,495935914245⟩,⟨true,495473023593⟩⟩,
        ⟨⟨false,47182004134⟩,⟨false,47248920412⟩⟩, ⟨⟨true,4636458680⟩,⟨true,4627552019⟩⟩,
        ⟨⟨false,472800873⟩,⟨false,473944569⟩⟩, ⟨⟨true,49344062⟩,⟨true,49199665⟩⟩,
        ⟨⟨false,5212496⟩,⟨false,5230904⟩⟩, ⟨⟨true,561320⟩,⟨true,558581⟩⟩,
        ⟨⟨false,60318⟩,⟨false,61140⟩⟩, ⟨⟨true,6932⟩,⟨true,6320⟩⟩,
        ⟨⟨false,510⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6280672587354⟩,⟨false,6282231132693⟩⟩, [
        ⟨⟨false,6257063362629⟩,⟨false,6258637678200⟩⟩,
        ⟨⟨true,492053556174⟩,⟨true,491589093324⟩⟩,
        ⟨⟨false,47051171187⟩,⟨false,47118143056⟩⟩, ⟨⟨true,4604819349⟩,⟨true,4595921712⟩⟩,
        ⟨⟨false,470675800⟩,⟨false,471816867⟩⟩, ⟨⟨true,49032387⟩,⟨true,48888416⟩⟩,
        ⟨⟨false,5184458⟩,⟨false,5202846⟩⟩, ⟨⟨true,557885⟩,⟨true,555110⟩⟩,
        ⟨⟨false,59940⟩,⟨false,60810⟩⟩, ⟨⟨true,6906⟩,⟨true,6254⟩⟩,
        ⟨⟨false,490⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6280672587354⟩,⟨false,6282231132693⟩⟩,
        ⟨⟨true,494359807538⟩,⟨true,493895474050⟩⟩,
        ⟨⟨false,47287384802⟩,⟨false,47354476416⟩⟩, ⟨⟨true,4629382162⟩,⟨true,4620458667⟩⟩,
        ⟨⟨false,473278103⟩,⟨false,474423299⟩⟩, ⟨⟨true,49311765⟩,⟨true,49167199⟩⟩,
        ⟨⟨false,5214672⟩,⟨false,5233135⟩⟩, ⟨⟨true,561193⟩,⟨true,558406⟩⟩,
        ⟨⟨false,60304⟩,⟨false,61174⟩⟩, ⟨⟨true,6948⟩,⟨true,6288⟩⟩,
        ⟨⟨false,494⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6296307410678⟩,⟨false,6297870271924⟩⟩, [
        ⟨⟨false,6272645629991⟩,⟨false,6274224312842⟩⟩,
        ⟨⟨true,490777439997⟩,⟨true,490311929764⟩⟩,
        ⟨⟨false,47155978076⟩,⟨false,47223099875⟩⟩, ⟨⟨true,4596186652⟩,⟨true,4587271518⟩⟩,
        ⟨⟨false,471388897⟩,⟨false,472531843⟩⟩, ⟨⟨true,48973334⟩,⟨true,48829130⟩⟩,
        ⟨⟨false,5189342⟩,⟨false,5207797⟩⟩, ⟨⟨true,557499⟩,⟨true,554674⟩⟩,
        ⟨⟨false,59950⟩,⟨false,60869⟩⟩, ⟨⟨true,6922⟩,⟨true,6222⟩⟩,
        ⟨⟨false,474⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6296307410678⟩,⟨false,6297870271924⟩⟩,
        ⟨⟨true,493079362398⟩,⟨true,492613983199⟩⟩,
        ⟨⟨false,47392549281⟩,⟨false,47459790911⟩⟩, ⟨⟨true,4620719836⟩,⟨true,4611778828⟩⟩,
        ⟨⟨false,473993663⟩,⟨false,475140742⟩⟩, ⟨⟨true,49252509⟩,⟨true,49107708⟩⟩,
        ⟨⟨false,5219572⟩,⟨false,5238100⟩⟩, ⟨⟨true,560805⟩,⟨true,557969⟩⟩,
        ⟨⟨false,60314⟩,⟨false,61233⟩⟩, ⟨⟨true,6964⟩,⟨true,6256⟩⟩,
        ⟨⟨false,478⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6306547387366⟩,⟨false,6308113521341⟩⟩, [
        ⟨⟨false,6282837120114⟩,⟨false,6284419111731⟩⟩,
        ⟨⟨true,489786010392⟩,⟨true,489319727113⟩⟩,
        ⟨⟨false,47252621713⟩,⟨false,47319867165⟩⟩, ⟨⟨true,4586746484⟩,⟨true,4577814449⟩⟩,
        ⟨⟨false,472312918⟩,⟨false,473457990⟩⟩, ⟨⟨true,48882724⟩,⟨true,48738223⟩⟩,
        ⟨⟨false,5198229⟩,⟨false,5216757⟩⟩, ⟨⟨true,556645⟩,⟨true,553771⟩⟩,
        ⟨⟨false,60012⟩,⟨false,60980⟩⟩, ⟨⟨true,6938⟩,⟨true,6190⟩⟩,
        ⟨⟨false,458⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6306547387366⟩,⟨false,6308113521341⟩⟩,
        ⟨⟨true,492083196514⟩,⟨true,491617045489⟩⟩,
        ⟨⟨false,47489656512⟩,⟨false,47557021924⟩⟩, ⟨⟨true,4611234195⟩,⟨true,4602276252⟩⟩,
        ⟨⟨false,474922152⟩,⟨false,476071363⟩⟩, ⟨⟨true,49161458⟩,⟨true,49016361⟩⟩,
        ⟨⟨false,5228500⟩,⟨false,5247104⟩⟩, ⟨⟨true,559949⟩,⟨true,557061⟩⟩,
        ⟨⟨false,60377⟩,⟨false,61344⟩⟩, ⟨⟨true,6980⟩,⟨true,6224⟩⟩,
        ⟨⟨false,462⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6313198537150⟩,⟨false,6314767088635⟩⟩, [
        ⟨⟨false,6289446042549⟩,⟨false,6291030475313⟩⟩,
        ⟨⟨true,489041006484⟩,⟨true,488574155157⟩⟩,
        ⟨⟨false,47336733040⟩,⟨false,47404077708⟩⟩, ⟨⟨true,4577235666⟩,⟨true,4568288150⟩⟩,
        ⟨⟨false,473390007⟩,⟨false,474537337⟩⟩, ⟨⟨true,48760573⟩,⟨true,48615723⟩⟩,
        ⟨⟨false,5212084⟩,⟨false,5230701⟩⟩, ⟨⟨true,555091⟩,⟨true,552164⟩⟩,
        ⟨⟨false,60168⟩,⟨false,61184⟩⟩, ⟨⟨true,6941⟩,⟨true,6145⟩⟩,
        ⟨⟨false,442⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6313198537150⟩,⟨false,6314767088635⟩⟩,
        ⟨⟨true,491333417666⟩,⟨true,490866699273⟩⟩,
        ⟨⟨false,47574308600⟩,⟨false,47641773406⟩⟩, ⟨⟨true,4601662039⟩,⟨true,4592688566⟩⟩,
        ⟨⟨false,476006206⟩,⟨false,477157683⟩⟩, ⟨⟨true,49038515⟩,⟨true,48893068⟩⟩,
        ⟨⟨false,5242444⟩,⟨false,5261139⟩⟩, ⟨⟨true,558384⟩,⟨true,555440⟩⟩,
        ⟨⟨false,60533⟩,⟨false,61550⟩⟩, ⟨⟨true,6983⟩,⟨true,6179⟩⟩,
        ⟨⟨false,446⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5433189565803⟩,⟨false,5439738467358⟩⟩, [
        ⟨⟨false,5399660108614⟩,⟨false,5406214019827⟩⟩,
        ⟨⟨true,601155844498⟩,⟨true,599968950754⟩⟩,
        ⟨⟨false,66753764265⟩,⟨false,66937560590⟩⟩, ⟨⟨true,7463385187⟩,⟨true,7437064231⟩⟩,
        ⟨⟨false,829658553⟩,⟨false,833255809⟩⟩, ⟨⟨true,93151528⟩,⟨true,92674828⟩⟩,
        ⟨⟨false,10365252⟩,⟨false,10427092⟩⟩, ⟨⟨true,1168676⟩,⟨true,1160749⟩⟩,
        ⟨⟨false,130135⟩,⟨false,131164⟩⟩, ⟨⟨true,14756⟩,⟨true,14591⟩⟩,
        ⟨⟨false,1617⟩,⟨false,1684⟩⟩, ⟨⟨true,213⟩,⟨true,158⟩⟩], [
        ⟨⟨false,5433189565803⟩,⟨false,5439738467358⟩⟩,
        ⟨⟨true,604893775741⟩,⟨true,603704510983⟩⟩,
        ⟨⟨false,67170496482⟩,⟨false,67354888482⟩⟩, ⟨⟨true,7510039573⟩,⟨true,7483614591⟩⟩,
        ⟨⟨false,834865047⟩,⟨false,838478190⟩⟩, ⟨⟨true,93736847⟩,⟨true,93257896⟩⟩,
        ⟨⟨false,10430629⟩,⟨false,10492772⟩⟩, ⟨⟨true,1176056⟩,⟨true,1168092⟩⟩,
        ⟨⟨false,130957⟩,⟨false,131997⟩⟩, ⟨⟨true,14850⟩,⟨true,14682⟩⟩,
        ⟨⟨false,1626⟩,⟨false,1694⟩⟩, ⟨⟨true,213⟩,⟨true,159⟩⟩, ⟨⟨true,6⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8861869990525⟩,⟨false,8872042705455⟩⟩, [
        ⟨⟨false,8812252665537⟩,⟨false,8822436895349⟩⟩,
        ⟨⟨true,932199071550⟩,⟨true,930385347217⟩⟩,
        ⟨⟨false,98802973655⟩,⟨false,99074717722⟩⟩, ⟨⟨true,10588779876⟩,⟨true,10551231930⟩⟩,
        ⟨⟨false,1132785464⟩,⟨false,1137740821⟩⟩, ⟨⟨true,122866708⟩,⟨true,122231273⟩⟩,
        ⟨⟨false,13252004⟩,⟨false,13331987⟩⟩, ⟨⟨true,1453143⟩,⟨true,1443147⟩⟩,
        ⟨⟨false,157790⟩,⟨false,159079⟩⟩, ⟨⟨true,17521⟩,⟨true,17280⟩⟩,
        ⟨⟨false,1859⟩,⟨false,1978⟩⟩, ⟨⟨true,265⟩,⟨true,159⟩⟩], [
        ⟨⟨false,8861869990525⟩,⟨false,8872042705455⟩⟩,
        ⟨⟨true,937500957327⟩,⟨true,935684150511⟩⟩,
        ⟨⟨false,99371870049⟩,⟨false,99644411903⟩⟩, ⟨⟨true,10650304054⟩,⟨true,10612619206⟩⟩,
        ⟨⟨false,1139441091⟩,⟨false,1144416841⟩⟩, ⟨⟨true,123594370⟩,⟨true,122956110⟩⟩,
        ⟨⟨false,13331272⟩,⟨false,13411627⟩⟩, ⟨⟨true,1461893⟩,⟨true,1451852⟩⟩,
        ⟨⟨false,158747⟩,⟨false,160048⟩⟩, ⟨⟨true,17628⟩,⟨true,17387⟩⟩,
        ⟨⟨false,1870⟩,⟨false,1988⟩⟩, ⟨⟨true,265⟩,⟨true,160⟩⟩, ⟨⟨true,22⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11006703081805⟩,⟨false,11018824474502⟩⟩, [
        ⟨⟨false,10949777058806⟩,⟨false,10961915077130⟩⟩,
        ⟨⟨true,1108760039487⟩,⟨true,1106621612696⟩⟩,
        ⟨⟨false,113369802691⟩,⟨false,113682178023⟩⟩,
        ⟨⟨true,11800300303⟩,⟨true,11758220225⟩⟩, ⟨⟨false,1233036609⟩,⟨false,1238467128⟩⟩,
        ⟨⟨true,131261104⟩,⟨true,130577701⟩⟩, ⟨⟨false,13948475⟩,⟨false,14033208⟩⟩,
        ⟨⟨true,1511866⟩,⟨true,1501380⟩⟩, ⟨⟨false,162651⟩,⟨false,164027⟩⟩,
        ⟨⟨true,17961⟩,⟨true,17666⟩⟩, ⟨⟨false,1867⟩,⟨false,2037⟩⟩, ⟨⟨true,297⟩,⟨true,143⟩⟩], [
        ⟨⟨false,11006703081805⟩,⟨false,11018824474502⟩⟩,
        ⟨⟨true,1114667679487⟩,⟨true,1112526009367⟩⟩,
        ⟨⟨false,113988999385⟩,⟨false,114302235316⟩⟩,
        ⟨⟨true,11866021706⟩,⟨true,11823795301⟩⟩, ⟨⟨false,1240041700⟩,⟨false,1245493757⟩⟩,
        ⟨⟨true,132018118⟩,⟨true,131331767⟩⟩, ⟨⟨false,14030195⟩,⟨false,14115310⟩⟩,
        ⟨⟨true,1520822⟩,⟨true,1510291⟩⟩, ⟨⟨false,163624⟩,⟨false,165013⟩⟩,
        ⟨⟨true,18069⟩,⟨true,17774⟩⟩, ⟨⟨false,1878⟩,⟨false,2047⟩⟩, ⟨⟨true,297⟩,⟨true,144⟩⟩,
        ⟨⟨true,38⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12336711339870⟩,⟨false,12349843872359⟩⟩, [
        ⟨⟨false,12276697115996⟩,⟨false,12289849562274⟩⟩,
        ⟨⟨true,1199143719950⟩,⟨true,1196839830699⟩⟩,
        ⟨⟨false,119526630494⟩,⟨false,119857044031⟩⟩,
        ⟨⟨true,12223703992⟩,⟨true,12179915138⟩⟩, ⟨⟨false,1262021898⟩,⟨false,1267603216⟩⟩,
        ⟨⟨true,133273042⟩,⟨true,132576859⟩⟩, ⟨⟨false,14086802⟩,⟨false,14172619⟩⟩,
        ⟨⟨true,1521573⟩,⟨true,1510966⟩⟩, ⟨⟨false,163297⟩,⟨false,164726⟩⟩,
        ⟨⟨true,18034⟩,⟨true,17688⟩⟩, ⟨⟨false,1851⟩,⟨false,2069⟩⟩, ⟨⟨true,329⟩,⟨true,127⟩⟩], [
        ⟨⟨false,12336711339870⟩,⟨false,12349843872359⟩⟩,
        ⟨⟨true,1205262891353⟩,⟨true,1202955746343⟩⟩,
        ⟨⟨false,120160366085⟩,⟨false,120491657782⟩⟩,
        ⟨⟨true,12290430566⟩,⟨true,12246492997⟩⟩, ⟨⟨false,1269096384⟩,⟨false,1274699487⟩⟩,
        ⟨⟨true,134034900⟩,⟨true,133335739⟩⟩, ⟨⟨false,14168857⟩,⟨false,14255060⟩⟩,
        ⟨⟨true,1530555⟩,⟨true,1519900⟩⟩, ⟨⟨false,164270⟩,⟨false,165715⟩⟩,
        ⟨⟨true,18142⟩,⟨true,17796⟩⟩, ⟨⟨false,1862⟩,⟨false,2079⟩⟩, ⟨⟨true,329⟩,⟨true,128⟩⟩,
        ⟨⟨true,54⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13154252288956⟩,⟨false,13167885180000⟩⟩, [
        ⟨⟨false,13093061207677⟩,⟨false,13106715830331⟩⟩,
        ⟨⟨true,1242860522217⟩,⟨true,1240473558120⟩⟩,
        ⟨⟨false,121873004358⟩,⟨false,122211003011⟩⟩,
        ⟨⟨true,12351206742⟩,⟨true,12306833794⟩⟩, ⟨⟨false,1268926030⟩,⟨false,1274548894⟩⟩,
        ⟨⟨true,133653487⟩,⟨true,132954453⟩⟩, ⟨⟨false,14107543⟩,⟨false,14193580⟩⟩,
        ⟨⟨true,1522755⟩,⟨true,1512088⟩⟩, ⟨⟨false,163336⟩,⟨false,164815⟩⟩,
        ⟨⟨true,18066⟩,⟨true,17672⟩⟩, ⟨⟨false,1835⟩,⟨false,2101⟩⟩, ⟨⟨true,361⟩,⟨true,111⟩⟩], [
        ⟨⟨false,13154252288956⟩,⟨false,13167885180000⟩⟩,
        ⟨⟨true,1249043340874⟩,⟨true,1246653131756⟩⟩,
        ⟨⟨false,122510202840⟩,⟨false,122849083969⟩⟩,
        ⟨⟨true,12418123221⟩,⟨true,12373601051⟩⟩, ⟨⟨false,1276010933⟩,⟨false,1281655616⟩⟩,
        ⟨⟨true,134415922⟩,⟨true,133713909⟩⟩, ⟨⟨false,14189631⟩,⟨false,14276053⟩⟩,
        ⟨⟨true,1531739⟩,⟨true,1521024⟩⟩, ⟨⟨false,164309⟩,⟨false,165804⟩⟩,
        ⟨⟨true,18174⟩,⟨true,17780⟩⟩, ⟨⟨false,1846⟩,⟨false,2111⟩⟩, ⟨⟨true,361⟩,⟨true,112⟩⟩,
        ⟨⟨true,70⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13652401024634⟩,⟨false,13666264996409⟩⟩, [
        ⟨⟨false,13590829112946⟩,⟨false,13604715676283⟩⟩,
        ⟨⟨true,1262227013019⟩,⟨true,1259798683169⟩⟩,
        ⟨⟨false,122632028820⟩,⟨false,122972974100⟩⟩,
        ⟨⟨true,12381519516⟩,⟨true,12336975004⟩⟩, ⟨⟨false,1270135308⟩,⟨false,1275767357⟩⟩,
        ⟨⟨true,133702953⟩,⟨true,133003420⟩⟩, ⟨⟨false,14109522⟩,⟨false,14195624⟩⟩,
        ⟨⟨true,1522862⟩,⟨true,1512146⟩⟩, ⟨⟨false,163320⟩,⟨false,164847⟩⟩,
        ⟨⟨true,18098⟩,⟨true,17656⟩⟩, ⟨⟨false,1819⟩,⟨false,2133⟩⟩, ⟨⟨true,393⟩,⟨true,95⟩⟩], [
        ⟨⟨false,13652401024634⟩,⟨false,13666264996409⟩⟩,
        ⟨⟨true,1268424948091⟩,⟨true,1265993379604⟩⟩,
        ⟨⟨false,123269834035⟩,⟨false,123611662688⟩⟩,
        ⟨⟨true,12448460656⟩,⟨true,12403766839⟩⟩, ⟨⟨false,1277221214⟩,⟨false,1282875087⟩⟩,
        ⟨⟨true,134465427⟩,⟨true,133762915⟩⟩, ⟨⟨false,14191612⟩,⟨false,14278100⟩⟩,
        ⟨⟨true,1531846⟩,⟨true,1521082⟩⟩, ⟨⟨false,164293⟩,⟨false,165836⟩⟩,
        ⟨⟨true,18206⟩,⟨true,17764⟩⟩, ⟨⟨false,1830⟩,⟨false,2143⟩⟩, ⟨⟨true,393⟩,⟨true,96⟩⟩,
        ⟨⟨true,86⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13953287653783⟩,⟨false,13967246646023⟩⟩, [
        ⟨⟨false,13891625180624⟩,⟨false,13905607087973⟩⟩,
        ⟨⟨true,1269501441044⟩,⟨true,1267052432077⟩⟩,
        ⟨⟨false,122812301853⟩,⟨false,123154239624⟩⟩,
        ⟨⟨true,12386158780⟩,⟨true,12341576132⟩⟩, ⟨⟨false,1270255455⟩,⟨false,1275888882⟩⟩,
        ⟨⟨true,133706219⟩,⟨true,133006600⟩⟩, ⟨⟨false,14109585⟩,⟨false,14195736⟩⟩,
        ⟨⟨true,1522894⟩,⟨true,1512130⟩⟩, ⟨⟨false,163304⟩,⟨false,164879⟩⟩,
        ⟨⟨true,18130⟩,⟨true,17640⟩⟩, ⟨⟨false,1803⟩,⟨false,2165⟩⟩, ⟨⟨true,425⟩,⟨true,79⟩⟩], [
        ⟨⟨false,13953287653783⟩,⟨false,13967246646023⟩⟩,
        ⟨⟨true,1275701685840⟩,⟨true,1273249439762⟩⟩,
        ⟨⟨false,123450167428⟩,⟨false,123792988713⟩⟩,
        ⟨⟨true,12453101537⟩,⟨true,12408369570⟩⟩, ⟨⟨false,1277341406⟩,⟨false,1282996659⟩⟩,
        ⟨⟨true,134468694⟩,⟨true,133766096⟩⟩, ⟨⟨false,14191675⟩,⟨false,14278212⟩⟩,
        ⟨⟨true,1531878⟩,⟨true,1521066⟩⟩, ⟨⟨false,164277⟩,⟨false,165868⟩⟩,
        ⟨⟨true,18238⟩,⟨true,17748⟩⟩, ⟨⟨false,1814⟩,⟨false,2175⟩⟩, ⟨⟨true,425⟩,⟨true,80⟩⟩,
        ⟨⟨true,102⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14133440481461⟩,⟨false,14147429702712⟩⟩, [
        ⟨⟨false,14071768469438⟩,⟨false,14085780671980⟩⟩,
        ⟨⟨true,1271191690682⟩,⟨true,1268732102391⟩⟩,
        ⟨⟨false,122831200290⟩,⟨false,123173362788⟩⟩,
        ⟨⟨true,12386396984⟩,⟨true,12341810158⟩⟩, ⟨⟨false,1270258499⟩,⟨false,1275892038⟩⟩,
        ⟨⟨true,133706289⟩,⟨true,133006621⟩⟩, ⟨⟨false,14109569⟩,⟨false,14195768⟩⟩,
        ⟨⟨true,1522926⟩,⟨true,1512114⟩⟩, ⟨⟨false,163288⟩,⟨false,164911⟩⟩,
        ⟨⟨true,18162⟩,⟨true,17624⟩⟩, ⟨⟨false,1787⟩,⟨false,2197⟩⟩, ⟨⟨true,457⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14133440481461⟩,⟨false,14147429702712⟩⟩,
        ⟨⟨true,1277392053542⟩,⟨true,1274929228130⟩⟩,
        ⟨⟨false,123469067409⟩,⟨false,123812113432⟩⟩,
        ⟨⟨true,12453339763⟩,⟨true,12408603618⟩⟩, ⟨⟨false,1277344450⟩,⟨false,1282999816⟩⟩,
        ⟨⟨true,134468764⟩,⟨true,133766117⟩⟩, ⟨⟨false,14191659⟩,⟨false,14278244⟩⟩,
        ⟨⟨true,1531910⟩,⟨true,1521050⟩⟩, ⟨⟨false,164261⟩,⟨false,165900⟩⟩,
        ⟨⟨true,18270⟩,⟨true,17732⟩⟩, ⟨⟨false,1798⟩,⟨false,2207⟩⟩, ⟨⟨true,457⟩,⟨true,64⟩⟩,
        ⟨⟨true,118⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14240356683114⟩,⟨false,14254362845369⟩⟩, [
        ⟨⟨false,14178682051754⟩,⟨false,14192711222275⟩⟩,
        ⟨⟨true,1270604234300⟩,⟨true,1268138569296⟩⟩,
        ⟨⟨false,122836374463⟩,⟨false,123178611789⟩⟩,
        ⟨⟨true,12386345664⟩,⟨true,12341757743⟩⟩, ⟨⟨false,1270259028⟩,⟨false,1275892624⟩⟩,
        ⟨⟨true,133706302⟩,⟨true,133006586⟩⟩, ⟨⟨false,14109553⟩,⟨false,14195800⟩⟩,
        ⟨⟨true,1522943⟩,⟨true,1512083⟩⟩, ⟨⟨false,163272⟩,⟨false,164943⟩⟩,
        ⟨⟨true,18179⟩,⟨true,17593⟩⟩, ⟨⟨false,1771⟩,⟨false,2229⟩⟩, ⟨⟨true,474⟩,⟨true,32⟩⟩], [
        ⟨⟨false,14240356683114⟩,⟨false,14254362845369⟩⟩,
        ⟨⟨true,1276804571108⟩,⟨true,1274335669218⟩⟩,
        ⟨⟨false,123474241860⟩,⟨false,123817362714⟩⟩,
        ⟨⟨true,12453288440⟩,⟨true,12408551200⟩⟩, ⟨⟨false,1277344979⟩,⟨false,1283000402⟩⟩,
        ⟨⟨true,134468777⟩,⟨true,133766082⟩⟩, ⟨⟨false,14191643⟩,⟨false,14278276⟩⟩,
        ⟨⟨true,1531927⟩,⟨true,1521019⟩⟩, ⟨⟨false,164245⟩,⟨false,165932⟩⟩,
        ⟨⟨true,18287⟩,⟨true,17701⟩⟩, ⟨⟨false,1782⟩,⟨false,2239⟩⟩, ⟨⟨true,474⟩,⟨true,33⟩⟩,
        ⟨⟨true,134⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14303249912513⟩,⟨false,14317276000244⟩⟩, [
        ⟨⟨false,14241561476323⟩,⟨false,14255610642172⟩⟩,
        ⟨⟨true,1269318285596⟩,⟨true,1266848601009⟩⟩,
        ⟨⟨false,122863834040⟩,⟨false,123206224820⟩⟩,
        ⟨⟨true,12385735837⟩,⟨true,12341142855⟩⟩, ⟨⟨false,1270273030⟩,⟨false,1275906815⟩⟩,
        ⟨⟨true,133705996⟩,⟨true,133006226⟩⟩, ⟨⟨false,14109540⟩,⟨false,14195835⟩⟩,
        ⟨⟨true,1522959⟩,⟨true,1512051⟩⟩, ⟨⟨false,163256⟩,⟨false,164975⟩⟩,
        ⟨⟨true,18195⟩,⟨true,17561⟩⟩, ⟨⟨false,1755⟩,⟨false,2261⟩⟩, ⟨⟨true,490⟩,⟨true,0⟩⟩], [
        ⟨⟨false,14303249912513⟩,⟨false,14317276000244⟩⟩,
        ⟨⟨true,1275518315782⟩,⟨true,1273045395120⟩⟩,
        ⟨⟨false,123501708487⟩,⟨false,123844982791⟩⟩,
        ⟨⟨true,12452678449⟩,⟨true,12407936147⟩⟩, ⟨⟨false,1277358985⟩,⟨false,1283014598⟩⟩,
        ⟨⟨true,134468471⟩,⟨true,133765722⟩⟩, ⟨⟨false,14191630⟩,⟨false,14278311⟩⟩,
        ⟨⟨true,1531943⟩,⟨true,1520987⟩⟩, ⟨⟨false,164229⟩,⟨false,165964⟩⟩,
        ⟨⟨true,18303⟩,⟨true,17669⟩⟩, ⟨⟨false,1766⟩,⟨false,2271⟩⟩, ⟨⟨true,490⟩,⟨true,1⟩⟩,
        ⟨⟨true,150⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14339923857744⟩,⟨false,14353967538860⟩⟩, [
        ⟨⟨false,14278211913513⟩,⟨false,14292278743574⟩⟩,
        ⟨⟨true,1268017610535⟩,⟨true,1265545149984⟩⟩,
        ⟨⟨false,122910673898⟩,⟨false,123253243712⟩⟩,
        ⟨⟨true,12384024570⟩,⟨true,12339422324⟩⟩, ⟨⟨false,1270336398⟩,⟨false,1275970671⟩⟩,
        ⟨⟨true,133703642⟩,⟨true,133003804⟩⟩, ⟨⟨false,14109607⟩,⟨false,14195950⟩⟩,
        ⟨⟨true,1522975⟩,⟨true,1512019⟩⟩, ⟨⟨false,163240⟩,⟨false,165007⟩⟩,
        ⟨⟨true,18211⟩,⟨true,17529⟩⟩, ⟨⟨false,1739⟩,⟨false,2293⟩⟩, ⟨⟨true,506⟩,⟨false,32⟩⟩], [
        ⟨⟨false,14339923857744⟩,⟨false,14353967538860⟩⟩,
        ⟨⟨true,1274216781938⟩,⟨true,1271741086389⟩⟩,
        ⟨⟨false,123548580163⟩,⟨false,123892033502⟩⟩,
        ⟨⟨true,12450965988⟩,⟨true,12406214421⟩⟩, ⟨⟨false,1277422401⟩,⟨false,1283078499⟩⟩,
        ⟨⟨true,134466115⟩,⟨true,133763298⟩⟩, ⟨⟨false,14191697⟩,⟨false,14278426⟩⟩,
        ⟨⟨true,1531959⟩,⟨true,1520955⟩⟩, ⟨⟨false,164213⟩,⟨false,165996⟩⟩,
        ⟨⟨true,18319⟩,⟨true,17637⟩⟩, ⟨⟨false,1750⟩,⟨false,2303⟩⟩, ⟨⟨true,506⟩,⟨false,31⟩⟩,
        ⟨⟨true,166⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14361122338184⟩,⟨false,14375179738615⟩⟩, [
        ⟨⟨false,14299382998105⟩,⟨false,14313463602331⟩⟩,
        ⟨⟨true,1266946206303⟩,⟨true,1264471785842⟩⟩,
        ⟨⟨false,122965288898⟩,⟨false,123308029720⟩⟩,
        ⟨⟨true,12381220168⟩,⟨true,12336605641⟩⟩, ⟨⟨false,1270481421⟩,⟨false,1276116541⟩⟩,
        ⟨⟨true,133696112⟩,⟨true,132996176⟩⟩, ⟨⟨false,14109978⟩,⟨false,14196372⟩⟩,
        ⟨⟨true,1522979⟩,⟨true,1511974⟩⟩, ⟨⟨false,163224⟩,⟨false,165039⟩⟩,
        ⟨⟨true,18227⟩,⟨true,17497⟩⟩, ⟨⟨false,1723⟩,⟨false,2325⟩⟩, ⟨⟨true,522⟩,⟨false,64⟩⟩], [
        ⟨⟨false,14361122338184⟩,⟨false,14375179738615⟩⟩,
        ⟨⟨true,1273143971026⟩,⟨true,1270666316491⟩⟩,
        ⟨⟨false,123603267917⟩,⟨false,123946892303⟩⟩,
        ⟨⟨true,12448157796⟩,⟨true,12403393944⟩⟩, ⟨⟨false,1277567621⟩,⟨false,1283224570⟩⟩,
        ⟨⟨true,134458575⟩,⟨true,133755657⟩⟩, ⟨⟨false,14192069⟩,⟨false,14278849⟩⟩,
        ⟨⟨true,1531963⟩,⟨true,1520910⟩⟩, ⟨⟨false,164197⟩,⟨false,166028⟩⟩,
        ⟨⟨true,18335⟩,⟨true,17605⟩⟩, ⟨⟨false,1734⟩,⟨false,2335⟩⟩, ⟨⟨true,522⟩,⟨false,63⟩⟩,
        ⟨⟨true,182⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14373268671364⟩,⟨false,14387336022012⟩⟩, [
        ⟨⟨false,14311502892444⟩,⟨false,14325593482729⟩⟩,
        ⟨⟨true,1266148665426⟩,⟨true,1263672831806⟩⟩,
        ⟨⟨false,123017997990⟩,⟨false,123360887385⟩⟩,
        ⟨⟨true,12377721381⟩,⟨true,12333093323⟩⟩, ⟨⟨false,1270714671⟩,⟨false,1276350960⟩⟩,
        ⟨⟨true,133680518⟩,⟨true,132980444⟩⟩, ⟨⟨false,14111003⟩,⟨false,14197454⟩⟩,
        ⟨⟨true,1522932⟩,⟨true,1511879⟩⟩, ⟨⟨false,163208⟩,⟨false,165071⟩⟩,
        ⟨⟨true,18243⟩,⟨true,17465⟩⟩, ⟨⟨false,1707⟩,⟨false,2357⟩⟩, ⟨⟨true,538⟩,⟨false,96⟩⟩], [
        ⟨⟨false,14373268671364⟩,⟨false,14387336022012⟩⟩,
        ⟨⟨true,1272344675113⟩,⟨true,1269865608024⟩⟩,
        ⟨⟨false,123656094014⟩,⟨false,123999867058⟩⟩,
        ⟨⟨true,12444651177⟩,⟨true,12399873779⟩⟩, ⟨⟨false,1277801395⟩,⟨false,1283459515⟩⟩,
        ⟨⟨true,134442943⟩,⟨true,133739887⟩⟩, ⟨⟨false,14193097⟩,⟨false,14279932⟩⟩,
        ⟨⟨true,1531916⟩,⟨true,1520815⟩⟩, ⟨⟨false,164181⟩,⟨false,166060⟩⟩,
        ⟨⟨true,18351⟩,⟨true,17573⟩⟩, ⟨⟨false,1718⟩,⟨false,2367⟩⟩, ⟨⟨true,538⟩,⟨false,95⟩⟩,
        ⟨⟨true,198⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14380167557992⟩,⟨false,14394241778280⟩⟩, [
        ⟨⟨false,14318379033550⟩,⟨false,14332476513387⟩⟩,
        ⟨⟨true,1265591146577⟩,⟨true,1263114299076⟩⟩,
        ⟨⟨false,123063332472⟩,⟨false,123406343536⟩⟩,
        ⟨⟨true,12374024339⟩,⟨true,12329382975⟩⟩, ⟨⟨false,1271017037⟩,⟨false,1276654710⟩⟩,
        ⟨⟨true,133655738⟩,⟨true,132955484⟩⟩, ⟨⟨false,14113019⟩,⟨false,14199531⟩⟩,
        ⟨⟨true,1522787⟩,⟨true,1511686⟩⟩, ⟨⟨false,163197⟩,⟨false,165108⟩⟩,
        ⟨⟨true,18259⟩,⟨true,17433⟩⟩, ⟨⟨false,1691⟩,⟨false,2389⟩⟩, ⟨⟨true,554⟩,⟨false,128⟩⟩], [
        ⟨⟨false,14380167557992⟩,⟨false,14394241778280⟩⟩,
        ⟨⟨true,1271785301287⟩,⟨true,1269305220353⟩⟩,
        ⟨⟨false,123701580213⟩,⟨false,124045475064⟩⟩,
        ⟨⟨true,12440941690⟩,⟨true,12396150962⟩⟩, ⟨⟨false,1278104784⟩,⟨false,1283764290⟩⟩,
        ⟨⟨true,134418078⟩,⟨true,133714842⟩⟩, ⟨⟨false,14195119⟩,⟨false,14282016⟩⟩,
        ⟨⟨true,1531771⟩,⟨true,1520621⟩⟩, ⟨⟨false,164170⟩,⟨false,166097⟩⟩,
        ⟨⟨true,18367⟩,⟨true,17541⟩⟩, ⟨⟨false,1702⟩,⟨false,2399⟩⟩, ⟨⟨true,554⟩,⟨false,127⟩⟩,
        ⟨⟨true,214⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14384051799131⟩,⟨false,14398130590722⟩⟩, [
        ⟨⟨false,14322245189754⟩,⟨false,14336347249740⟩⟩,
        ⟨⟨true,1265218316369⟩,⟨true,1262740755277⟩⟩,
        ⟨⟨false,123099360639⟩,⟨false,123442467585⟩⟩,
        ⟨⟨true,12370535634⟩,⟨true,12325882136⟩⟩, ⟨⟨false,1271355552⟩,⟨false,1276994702⟩⟩,
        ⟨⟨true,133622842⟩,⟨true,132922377⟩⟩, ⟨⟨false,14116201⟩,⟨false,14202782⟩⟩,
        ⟨⟨true,1522498⟩,⟨true,1511347⟩⟩, ⟨⟨false,163204⟩,⟨false,165163⟩⟩,
        ⟨⟨true,18275⟩,⟨true,17401⟩⟩, ⟨⟨false,1675⟩,⟨false,2421⟩⟩, ⟨⟨true,570⟩,⟨false,160⟩⟩], [
        ⟨⟨false,14384051799131⟩,⟨false,14398130590722⟩⟩,
        ⟨⟨true,1271410719800⟩,⟨true,1268929924799⟩⟩,
        ⟨⟨false,123737778319⟩,⟨false,124081769233⟩⟩,
        ⟨⟨true,12437436458⟩,⟨true,12392633568⟩⟩, ⟨⟨false,1278444910⟩,⟨false,1284105898⟩⟩,
        ⟨⟨true,134385025⟩,⟨true,133681577⟩⟩, ⟨⟨false,14198318⟩,⟨false,14285282⟩⟩,
        ⟨⟨true,1531482⟩,⟨true,1520279⟩⟩, ⟨⟨false,164177⟩,⟨false,166152⟩⟩,
        ⟨⟨true,18383⟩,⟨true,17509⟩⟩, ⟨⟨false,1686⟩,⟨false,2431⟩⟩, ⟨⟨true,570⟩,⟨false,159⟩⟩,
        ⟨⟨true,230⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14386219636581⟩,⟨false,14400301382006⟩⟩, [
        ⟨⟨false,14324399464819⟩,⟨false,14338504480731⟩⟩,
        ⟨⟨true,1264977326360⟩,⟨true,1262499273885⟩⟩,
        ⟨⟨false,123126361145⟩,⟨false,123469541514⟩⟩,
        ⟨⟨true,12367505822⟩,⟨true,12322841896⟩⟩, ⟨⟨false,1271696052⟩,⟨false,1277336657⟩⟩,
        ⟨⟨true,133584535⟩,⟨true,132883837⟩⟩, ⟨⟨false,14120498⟩,⟨false,14207153⟩⟩,
        ⟨⟨true,1522034⟩,⟨true,1510831⟩⟩, ⟨⟨false,163235⟩,⟨false,165242⟩⟩,
        ⟨⟨true,18291⟩,⟨true,17369⟩⟩, ⟨⟨false,1659⟩,⟨false,2453⟩⟩, ⟨⟨true,586⟩,⟨false,192⟩⟩], [
        ⟨⟨false,14386219636581⟩,⟨false,14400301382006⟩⟩,
        ⟨⟨true,1271168207872⟩,⟨true,1268686920674⟩⟩,
        ⟨⟨false,123764949877⟩,⟨false,124109014423⟩⟩,
        ⟨⟨true,12434387390⟩,⟨true,12389574033⟩⟩, ⟨⟨false,1278787581⟩,⟨false,1284450029⟩⟩,
        ⟨⟨true,134346473⟩,⟨true,133642790⟩⟩, ⟨⟨false,14202644⟩,⟨false,14289679⟩⟩,
        ⟨⟨true,1531014⟩,⟨true,1519761⟩⟩, ⟨⟨false,164208⟩,⟨false,166231⟩⟩,
        ⟨⟨true,18399⟩,⟨true,17477⟩⟩, ⟨⟨false,1670⟩,⟨false,2463⟩⟩, ⟨⟨true,586⟩,⟨false,191⟩⟩,
        ⟨⟨true,246⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,186524293998⟩,⟨true,176707225893⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,186524293998⟩,⟨true,176707225893⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z46B1
