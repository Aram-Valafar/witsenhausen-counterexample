import Discharge.CalEarly.P3Z42D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z42B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z42D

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

private def midA : Iv := ⟨⟨false,22507626363152⟩,⟨false,22509664093777⟩⟩
private def halfA : Iv := ⟨⟨false,4009601703043⟩,⟨false,4009664867476⟩⟩
private def midB : Iv := ⟨⟨false,30644641647306⟩,⟨false,30645692094835⟩⟩
private def halfB : Iv := ⟨⟨false,4126363133581⟩,⟨false,4127413581110⟩⟩
private def midDiff : Iv := ⟨⟨true,8137015284156⟩,⟨true,8136028001055⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136128678386⟩,⟨true,4136076272194⟩⟩,
    ⟨⟨false,131967870309⟩,⟨false,131968792280⟩⟩, ⟨⟨false,1171848761⟩,⟨false,1171939574⟩⟩,
    ⟨⟨true,13622971⟩,⟨true,13622847⟩⟩, ⟨⟨true,1040285⟩,⟨true,1040194⟩⟩,
    ⟨⟨false,10957⟩,⟨false,10961⟩⟩, ⟨⟨false,1345⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136075230801⟩,⟨false,4136129755690⟩⟩,
    ⟨⟨false,131206198509⟩,⟨false,131242194052⟩⟩, ⟨⟨false,1444445095⟩,⟨false,1445112944⟩⟩,
    ⟨⟨true,12215203⟩,⟨true,12202783⟩⟩, ⟨⟨true,1285885⟩,⟨true,1284635⟩⟩,
    ⟨⟨false,5307⟩,⟨false,5329⟩⟩, ⟨⟨false,1956⟩,⟨false,1965⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1794436061861⟩,⟨false,1795024181256⟩⟩, [
        ⟨⟨false,1783176086407⟩,⟨false,1783769522617⟩⟩,
        ⟨⟨true,200009633655⟩,⟨true,199851243685⟩⟩,
        ⟨⟨false,22429332642⟩,⟨false,22457649145⟩⟩, ⟨⟨true,2525073322⟩,⟨true,2520680495⟩⟩,
        ⟨⟨false,283664736⟩,⟨false,284298283⟩⟩, ⟨⟨true,32052250⟩,⟨true,31964810⟩⟩,
        ⟨⟨false,3606693⟩,⟨false,3618437⟩⟩, ⟨⟨true,409042⟩,⟨true,407471⟩⟩,
        ⟨⟨false,46080⟩,⟨false,46312⟩⟩, ⟨⟨true,5270⟩,⟨true,5198⟩⟩,
        ⟨⟨false,567⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1794436061861⟩,⟨false,1795024181256⟩⟩,
        ⟨⟨true,201275086591⟩,⟨true,201116686024⟩⟩,
        ⟨⟨false,22571740323⟩,⟨false,22600127905⟩⟩, ⟨⟨true,2541136744⟩,⟨true,2536727867⟩⟩,
        ⟨⟨false,285475437⟩,⟨false,286111716⟩⟩, ⟨⟨true,32257240⟩,⟨true,32169385⟩⟩,
        ⟨⟨false,3629838⟩,⟨false,3641638⟩⟩, ⟨⟨true,411666⟩,⟨true,410092⟩⟩,
        ⟨⟨false,46379⟩,⟨false,46609⟩⟩, ⟨⟨true,5304⟩,⟨true,5231⟩⟩,
        ⟨⟨false,573⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3104187677568⟩,⟨false,3105155379519⟩⟩, [
        ⟨⟨false,3086691794280⟩,⟨false,3087668695883⟩⟩,
        ⟨⟨true,327285152657⟩,⟨true,327022247001⟩⟩,
        ⟨⟨false,34858866458⟩,⟨false,34904122655⟩⟩, ⟨⟨true,3744456376⟩,⟨true,3737730048⟩⟩,
        ⟨⟨false,403046637⟩,⟨false,403976923⟩⟩, ⟨⟨true,43819230⟩,⟨true,43695776⟩⟩,
        ⟨⟨false,4761415⟩,⟨false,4777419⟩⟩, ⟨⟨true,523405⟩,⟨true,521314⟩⟩,
        ⟨⟨false,57305⟩,⟨false,57634⟩⟩, ⟨⟨true,6412⟩,⟨true,6286⟩⟩,
        ⟨⟨false,655⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3104187677568⟩,⟨false,3105155379519⟩⟩,
        ⟨⟨true,329161163951⟩,⟨true,328898288827⟩⟩,
        ⟨⟨false,35061169070⟩,⟨false,35106526365⟩⟩, ⟨⟨true,3766411752⟩,⟨true,3759662998⟩⟩,
        ⟨⟨false,405436688⟩,⟨false,406370679⟩⟩, ⟨⟨true,44081474⟩,⟨true,43957475⟩⟩,
        ⟨⟨false,4790196⟩,⟨false,4806283⟩⟩, ⟨⟨true,526591⟩,⟨true,524494⟩⟩,
        ⟨⟨false,57661⟩,⟨false,57985⟩⟩, ⟨⟨true,6453⟩,⟨true,6326⟩⟩,
        ⟨⟨false,661⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4052262559602⟩,⟨false,4053469106198⟩⟩, [
        ⟨⟨false,4031496493276⟩,⟨false,4032714896462⟩⟩,
        ⟨⟨true,405748429424⟩,⟨true,405416874476⟩⟩,
        ⟨⟨false,41380243512⟩,⟨false,41435372303⟩⟩, ⟨⟨true,4289495449⟩,⟨true,4281588730⟩⟩,
        ⟨⟨false,448514907⟩,⟨false,449574595⟩⟩, ⟨⟨true,47643268⟩,⟨true,47506295⟩⟩,
        ⟨⟨false,5081506⟩,⟨false,5098903⟩⟩, ⟨⟨true,550508⟩,⟨true,548251⟩⟩,
        ⟨⟨false,59557⟩,⟨false,59947⟩⟩, ⟨⟨true,6630⟩,⟨true,6454⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4052262559602⟩,⟨false,4053469106198⟩⟩,
        ⟨⟨true,407897121744⟩,⟨true,407565639348⟩⟩,
        ⟨⟨false,41605346782⟩,⟨false,41660588579⟩⟩, ⟨⟨true,4313364007⟩,⟨true,4305432534⟩⟩,
        ⟨⟨false,451065484⟩,⟨false,452129183⟩⟩, ⟨⟨true,47919064⟩,⟨true,47781509⟩⟩,
        ⟨⟨false,5111425⟩,⟨false,5128911⟩⟩, ⟨⟨true,553790⟩,⟨true,551528⟩⟩,
        ⟨⟨false,59920⟩,⟨false,60303⟩⟩, ⟨⟨true,6672⟩,⟨true,6495⟩⟩,
        ⟨⟨false,653⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4732858072048⟩,⟨false,4734210324667⟩⟩, [
        ⟨⟨false,4710497199328⟩,⟨false,4711863010345⟩⟩,
        ⟨⟨true,452182464874⟩,⟨true,451805894801⟩⟩,
        ⟨⟨false,44561580080⟩,⟨false,44622274955⟩⟩, ⟨⟨true,4509044156⟩,⟨true,4500577898⟩⟩,
        ⟨⟨false,463644133⟩,⟨false,464755091⟩⟩, ⟨⟨true,48696676⟩,⟨true,48555218⟩⟩,
        ⟨⟨false,5154466⟩,⟨false,5172269⟩⟩, ⟨⟨true,555655⟩,⟨true,553323⟩⟩,
        ⟨⟨false,59889⟩,⟨false,60330⟩⟩, ⟨⟨true,6679⟩,⟨true,6455⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4732858072048⟩,⟨false,4734210324667⟩⟩,
        ⟨⟨true,454440908979⟩,⟨true,454064439694⟩⟩,
        ⟨⟨false,44794267733⟩,⟨false,44855079997⟩⟩, ⟨⟨true,4533439314⟩,⟨true,4524947545⟩⟩,
        ⟨⟨false,466231293⟩,⟨false,467346349⟩⟩, ⟨⟨true,48975033⟩,⟨true,48832985⟩⟩,
        ⟨⟨false,5184562⟩,⟨false,5202456⟩⟩, ⟨⟨true,558949⟩,⟨true,556612⟩⟩,
        ⟨⟨false,60253⟩,⟨false,60688⟩⟩, ⟨⟨true,6721⟩,⟨true,6496⟩⟩,
        ⟨⟨false,637⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5217396542198⟩,⟨false,5218834215591⟩⟩, [
        ⟨⟨false,5194334650933⟩,⟨false,5195786889518⟩⟩,
        ⟨⟨true,478143632097⟩,⟨true,477737523178⟩⟩,
        ⟨⟨false,45960076528⟩,⟨false,46023763446⟩⟩, ⟨⟨true,4585163902⟩,⟨true,4576456328⟩⟩,
        ⟨⟨false,467785155⟩,⟨false,468913792⟩⟩, ⟨⟨true,48925179⟩,⟨true,48782463⟩⟩,
        ⟨⟨false,5166989⟩,⟨false,5184907⟩⟩, ⟨⟨true,556379⟩,⟨true,553993⟩⟩,
        ⟨⟨false,59904⟩,⟨false,60393⟩⟩, ⟨⟨true,6711⟩,⟨true,6439⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5217396542198⟩,⟨false,5218834215591⟩⟩,
        ⟨⟨true,480440096900⟩,⟨true,480034103388⟩⟩,
        ⟨⟨false,46194839955⟩,⟨false,46258645720⟩⟩, ⟨⟨true,4609673190⟩,⟨true,4600939896⟩⟩,
        ⟨⟨false,470378602⟩,⟨false,471511354⟩⟩, ⟨⟨true,49203887⟩,⟨true,49060581⟩⟩,
        ⟨⟨false,5197104⟩,⟨false,5215115⟩⟩, ⟨⟨true,559674⟩,⟨true,557285⟩⟩,
        ⟨⟨false,60268⟩,⟨false,60751⟩⟩, ⟨⟨true,6753⟩,⟨true,6480⟩⟩,
        ⟨⟨false,621⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5559502145638⟩,⟨false,5560987216683⟩⟩, [
        ⟨⟨false,5536179061715⟩,⟨false,5537679231086⟩⟩,
        ⟨⟨true,491427824461⟩,⟨true,491002255419⟩⟩,
        ⟨⟨false,46480975178⟩,⟨false,46546152714⟩⟩, ⟨⟨true,4605942441⟩,⟨true,4597145381⟩⟩,
        ⟨⟨false,468615686⟩,⟨false,469749213⟩⟩, ⟨⟨true,48959119⟩,⟨true,48816121⟩⟩,
        ⟨⟨false,5168343⟩,⟨false,5186321⟩⟩, ⟨⟨true,556460⟩,⟨true,554025⟩⟩,
        ⟨⟨false,59888⟩,⟨false,60425⟩⟩, ⟨⟨true,6743⟩,⟨true,6423⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5559502145638⟩,⟨false,5560987216683⟩⟩,
        ⟨⟨true,493734657546⟩,⟨true,493309209561⟩⟩,
        ⟨⟨false,46716155054⟩,⟨false,46781451859⟩⟩, ⟨⟨true,4630468655⟩,⟨true,4621645833⟩⟩,
        ⟨⟨false,471209823⟩,⟨false,472347471⟩⟩, ⟨⟨true,49237852⟩,⟨true,49094269⟩⟩,
        ⟨⟨false,5198460⟩,⟨false,5216530⟩⟩, ⟨⟨true,559755⟩,⟨true,557317⟩⟩,
        ⟨⟨false,60252⟩,⟨false,60783⟩⟩, ⟨⟨true,6785⟩,⟨true,6464⟩⟩,
        ⟨⟨false,605⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5799045900125⟩,⟨false,5800555128535⟩⟩, [
        ⟨⟨false,5775651702877⟩,⟨false,5777176261172⟩⟩,
        ⟨⟨true,497174436676⟩,⟨true,496735953145⟩⟩,
        ⟨⟨false,46622626046⟩,⟨false,46688445023⟩⟩, ⟨⟨true,4609565729⟩,⟨true,4600743709⟩⟩,
        ⟨⟨false,468709309⟩,⟨false,469843756⟩⟩, ⟨⟨true,48961656⟩,⟨true,48818588⟩⟩,
        ⟨⟨false,5168386⟩,⟨false,5186412⟩⟩, ⟨⟨true,556492⟩,⟨true,554009⟩⟩,
        ⟨⟨false,59872⟩,⟨false,60457⟩⟩, ⟨⟨true,6775⟩,⟨true,6407⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5799045900125⟩,⟨false,5800555128535⟩⟩,
        ⟨⟨true,499483074839⟩,⟨true,499044713629⟩⟩,
        ⟨⟨false,46857852924⟩,⟨false,46923791263⟩⟩, ⟨⟨true,4634093200⟩,⟨true,4625245408⟩⟩,
        ⟨⟨false,471303480⟩,⟨false,472442045⟩⟩, ⟨⟨true,49240389⟩,⟨true,49096736⟩⟩,
        ⟨⟨false,5198503⟩,⟨false,5216621⟩⟩, ⟨⟨true,559787⟩,⟨true,557301⟩⟩,
        ⟨⟨false,60236⟩,⟨false,60815⟩⟩, ⟨⟨true,6817⟩,⟨true,6448⟩⟩,
        ⟨⟨false,589⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5965388029463⟩,⟨false,5966907769833⟩⟩, [
        ⟨⟨false,5941985469792⟩,⟨false,5943520594569⟩⟩,
        ⟨⟨true,498682600101⟩,⟨true,498235456748⟩⟩,
        ⟨⟨false,46639205171⟩,⟨false,46705205262⟩⟩, ⟨⟨true,4609771969⟩,⟨true,4600946608⟩⟩,
        ⟨⟨false,468711922⟩,⟨false,469846463⟩⟩, ⟨⟨true,48961719⟩,⟨true,48818603⟩⟩,
        ⟨⟨false,5168370⟩,⟨false,5186444⟩⟩, ⟨⟨true,556524⟩,⟨true,553993⟩⟩,
        ⟨⟨false,59856⟩,⟨false,60489⟩⟩, ⟨⟨true,6807⟩,⟨true,6391⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5965388029463⟩,⟨false,5966907769833⟩⟩,
        ⟨⟨true,500991340560⟩,⟨true,500544319507⟩⟩,
        ⟨⟨false,46874433376⟩,⟨false,46940552834⟩⟩, ⟨⟨true,4634299457⟩,⟨true,4625448325⟩⟩,
        ⟨⟨false,471306093⟩,⟨false,472444752⟩⟩, ⟨⟨true,49240452⟩,⟨true,49096751⟩⟩,
        ⟨⟨false,5198487⟩,⟨false,5216653⟩⟩, ⟨⟨true,559819⟩,⟨true,557285⟩⟩,
        ⟨⟨false,60220⟩,⟨false,60847⟩⟩, ⟨⟨true,6849⟩,⟨true,6432⟩⟩,
        ⟨⟨false,573⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6079940461386⟩,⟨false,6081467399041⟩⟩, [
        ⟨⟨false,6056534789697⟩,⟨false,6058077139214⟩⟩,
        ⟨⟨true,498003467195⟩,⟨true,497550431243⟩⟩,
        ⟨⟨false,46645361957⟩,⟨false,46711441329⟩⟩, ⟨⟨true,4609709022⟩,⟨true,4600882458⟩⟩,
        ⟨⟨false,468712593⟩,⟨false,469847195⟩⟩, ⟨⟨true,48961732⟩,⟨true,48818568⟩⟩,
        ⟨⟨false,5168354⟩,⟨false,5186476⟩⟩, ⟨⟨true,556541⟩,⟨true,553962⟩⟩,
        ⟨⟨false,59840⟩,⟨false,60521⟩⟩, ⟨⟨true,6824⟩,⟨true,6360⟩⟩,
        ⟨⟨false,551⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6079940461386⟩,⟨false,6081467399041⟩⟩,
        ⟨⟨true,500312175742⟩,⟨true,499859262367⟩⟩,
        ⟨⟨false,46880590509⟩,⟨false,46946789254⟩⟩, ⟨⟨true,4634236506⟩,⟨true,4625384171⟩⟩,
        ⟨⟨false,471306764⟩,⟨false,472445484⟩⟩, ⟨⟨true,49240465⟩,⟨true,49096716⟩⟩,
        ⟨⟨false,5198471⟩,⟨false,5216685⟩⟩, ⟨⟨true,559836⟩,⟨true,557254⟩⟩,
        ⟨⟨false,60204⟩,⟨false,60879⟩⟩, ⟨⟨true,6866⟩,⟨true,6401⟩⟩,
        ⟨⟨false,557⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6158173449606⟩,⟨false,6159708588687⟩⟩, [
        ⟨⟨false,6134749728312⟩,⟨false,6136300356842⟩⟩,
        ⟨⟨true,496361668871⟩,⟨true,495904558352⟩⟩,
        ⟨⟨false,46681297605⟩,⟨false,46747539297⟩⟩, ⟨⟨true,4608892272⟩,⟨true,4600060035⟩⟩,
        ⟨⟨false,468731767⟩,⟨false,469866577⟩⟩, ⟨⟨true,48961291⟩,⟨true,48818076⟩⟩,
        ⟨⟨false,5168344⟩,⟨false,5186514⟩⟩, ⟨⟨true,556557⟩,⟨true,553930⟩⟩,
        ⟨⟨false,59824⟩,⟨false,60553⟩⟩, ⟨⟨true,6840⟩,⟨true,6328⟩⟩,
        ⟨⟨false,535⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6158173449606⟩,⟨false,6159708588687⟩⟩,
        ⟨⟨true,498669967049⟩,⟨true,498212980146⟩⟩,
        ⟨⟨false,46916535796⟩,⟨false,46982896867⟩⟩, ⟨⟨true,4633419524⟩,⟨true,4624561512⟩⟩,
        ⟨⟨false,471325942⟩,⟨false,472464870⟩⟩, ⟨⟨true,49240023⟩,⟨true,49096224⟩⟩,
        ⟨⟨false,5198461⟩,⟨false,5216723⟩⟩, ⟨⟨true,559852⟩,⟨true,557222⟩⟩,
        ⟨⟨false,60188⟩,⟨false,60911⟩⟩, ⟨⟨true,6882⟩,⟨true,6369⟩⟩,
        ⟨⟨false,541⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6211160312169⟩,⟨false,6212703248118⟩⟩, [
        ⟨⟨false,6187701442795⟩,⟨false,6189259958571⟩⟩,
        ⟨⟨true,494449111750⟩,⟨true,493989146300⟩⟩,
        ⟨⟨false,46751381212⟩,⟨false,46817818077⟩⟩, ⟨⟨true,4606287858⟩,⟨true,4597444982⟩⟩,
        ⟨⟨false,468829834⟩,⟨false,469965228⟩⟩, ⟨⟨true,48957572⟩,⟨true,48814286⟩⟩,
        ⟨⟨false,5168465⟩,⟨false,5186683⟩⟩, ⟨⟨true,556573⟩,⟨true,553898⟩⟩,
        ⟨⟨false,59808⟩,⟨false,60585⟩⟩, ⟨⟨true,6856⟩,⟨true,6296⟩⟩,
        ⟨⟨false,519⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6211160312169⟩,⟨false,6212703248118⟩⟩,
        ⟨⟨true,496756103768⟩,⟨true,496296263587⟩⟩,
        ⟨⟨false,46986668600⟩,⟨false,47053224841⟩⟩, ⟨⟨true,4630813234⟩,⟨true,4621944578⟩⟩,
        ⟨⟨false,471424082⟩,⟨false,472563595⟩⟩, ⟨⟨true,49236301⟩,⟨true,49092432⟩⟩,
        ⟨⟨false,5198582⟩,⟨false,5216892⟩⟩, ⟨⟨true,559868⟩,⟨true,557190⟩⟩,
        ⟨⟨false,60172⟩,⟨false,60943⟩⟩, ⟨⟨true,6898⟩,⟨true,6337⟩⟩,
        ⟨⟨false,525⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6246751228586⟩,⟨false,6248300918661⟩⟩, [
        ⟨⟨false,6223245105974⟩,⟨false,6224810459414⟩⟩,
        ⟨⟨true,492625288904⟩,⟨true,492163300197⟩⟩,
        ⟨⟨false,46845642678⟩,⟨false,46912273584⟩⟩, ⟨⟨true,4601380973⟩,⟨true,4592523611⟩⟩,
        ⟨⟨false,469087047⟩,⟨false,470223472⟩⟩, ⟨⟨true,48944018⟩,⟨true,48800621⟩⟩,
        ⟨⟨false,5169162⟩,⟨false,5187432⟩⟩, ⟨⟨true,556558⟩,⟨true,553835⟩⟩,
        ⟨⟨false,59792⟩,⟨false,60617⟩⟩, ⟨⟨true,6872⟩,⟨true,6264⟩⟩,
        ⟨⟨false,503⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6246751228586⟩,⟨false,6248300918661⟩⟩,
        ⟨⟨true,494929821203⟩,⟨true,494467959681⟩⟩,
        ⟨⟨false,47081059018⟩,⟨false,47147809306⟩⟩, ⟨⟨true,4625899544⟩,⟨true,4617016394⟩⟩,
        ⟨⟨false,471681659⟩,⟨false,472822202⟩⟩, ⟨⟨true,49222730⟩,⟨true,49078747⟩⟩,
        ⟨⟨false,5199279⟩,⟨false,5217641⟩⟩, ⟨⟨true,559853⟩,⟨true,557127⟩⟩,
        ⟨⟨false,60156⟩,⟨false,60975⟩⟩, ⟨⟨true,6914⟩,⟨true,6305⟩⟩,
        ⟨⟨false,509⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6270459659655⟩,⟨false,6272014866810⟩⟩, [
        ⟨⟨false,6246900757487⟩,⟨false,6248471696369⟩⟩,
        ⟨⟨true,491050531773⟩,⟨true,490587096905⟩⟩,
        ⟨⟨false,46950926248⟩,⟨false,47017732610⟩⟩, ⟨⟨true,4594311435⟩,⟨true,4585437241⟩⟩,
        ⟨⟨false,469563777⟩,⟨false,470701700⟩⟩, ⟨⟨true,48911756⟩,⟨true,48768188⟩⟩,
        ⟨⟨false,5171331⟩,⟨false,5189659⟩⟩, ⟨⟨true,556431⟩,⟨true,553660⟩⟩,
        ⟨⟨false,59778⟩,⟨false,60651⟩⟩, ⟨⟨true,6888⟩,⟨true,6232⟩⟩,
        ⟨⟨false,487⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6270459659655⟩,⟨false,6272014866810⟩⟩,
        ⟨⟨true,493351520149⟩,⟨true,492888214272⟩⟩,
        ⟨⟨false,47186581582⟩,⟨false,47253507368⟩⟩, ⟨⟨true,4618813823⟩,⟨true,4609913822⟩⟩,
        ⟨⟨false,472159487⟩,⟨false,473301533⟩⟩, ⟨⟨true,49190393⟩,⟨true,49046239⟩⟩,
        ⟨⟨false,5201457⟩,⟨false,5219875⟩⟩, ⟨⟨true,559726⟩,⟨true,556952⟩⟩,
        ⟨⟨false,60142⟩,⟨false,61009⟩⟩, ⟨⟨true,6930⟩,⟨true,6273⟩⟩,
        ⟨⟨false,493⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6286122089454⟩,⟨false,6287681618653⟩⟩, [
        ⟨⟨false,6262510543780⟩,⟨false,6264085856136⟩⟩,
        ⟨⟨true,489772225454⟩,⟨true,489307741808⟩⟩,
        ⟨⟨false,47055907789⟩,⟨false,47122864273⟩⟩, ⟨⟨true,4585664783⟩,⟨true,4576773069⟩⟩,
        ⟨⟨false,470277995⟩,⟨false,471417795⟩⟩, ⟨⟨true,48852614⟩,⟨true,48708812⟩⟩,
        ⟨⟨false,5176222⟩,⟨false,5194617⟩⟩, ⟨⟨true,556044⟩,⟨true,553224⟩⟩,
        ⟨⟨false,59788⟩,⟨false,60710⟩⟩, ⟨⟨true,6904⟩,⟨true,6200⟩⟩,
        ⟨⟨false,471⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6286122089454⟩,⟨false,6287681618653⟩⟩,
        ⟨⟨true,492068877873⟩,⟨true,491604524891⟩⟩,
        ⟨⟨false,47291921272⟩,⟨false,47358997269⟩⟩, ⟨⟨true,4610137497⟩,⟨true,4601219964⟩⟩,
        ⟨⟨false,472876167⟩,⟨false,474020100⟩⟩, ⟨⟨true,49131047⟩,⟨true,48986656⟩⟩,
        ⟨⟨false,5206368⟩,⟨false,5224852⟩⟩, ⟨⟨true,559338⟩,⟨true,556515⟩⟩,
        ⟨⟨false,60153⟩,⟨false,61068⟩⟩, ⟨⟨true,6946⟩,⟨true,6241⟩⟩,
        ⟨⟨false,477⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6296383525361⟩,⟨false,6297946333141⟩⟩, [
        ⟨⟨false,6272723396655⟩,⟨false,6274302023693⟩⟩,
        ⟨⟨true,488778770205⟩,⟨true,488313512226⟩⟩,
        ⟨⟨false,47152743758⟩,⟨false,47219824097⟩⟩, ⟨⟨true,4576206331⟩,⟨true,4567297688⟩⟩,
        ⟨⟨false,471203759⟩,⟨false,472345686⟩⟩, ⟨⟨true,48761838⟩,⟨true,48617739⟩⟩,
        ⟨⟨false,5185122⟩,⟨false,5203593⟩⟩, ⟨⟨true,555190⟩,⟨true,552319⟩⟩,
        ⟨⟨false,59850⟩,⟨false,60821⟩⟩, ⟨⟨true,6920⟩,⟨true,6168⟩⟩,
        ⟨⟨false,455⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6296383525361⟩,⟨false,6297946333141⟩⟩,
        ⟨⟨true,491070677172⟩,⟨true,490605551078⟩⟩,
        ⟨⟨false,47389221711⟩,⟨false,47456421690⟩⟩, ⟨⟨true,4600633489⟩,⟨true,4591698991⟩⟩,
        ⟨⟨false,473806407⟩,⟨false,474952475⟩⟩, ⟨⟨true,49039830⟩,⟨true,48895142⟩⟩,
        ⟨⟨false,5215311⟩,⟨false,5233872⟩⟩, ⟨⟨true,558480⟩,⟨true,555605⟩⟩,
        ⟨⟨false,60216⟩,⟨false,61179⟩⟩, ⟨⟨true,6962⟩,⟨true,6209⟩⟩,
        ⟨⟨false,461⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6303050822527⟩,⟨false,6304616053013⟩⟩, [
        ⟨⟨false,6279348368659⟩,⟨false,6280929442080⟩⟩,
        ⟨⟨true,488031998543⟩,⟨true,487566171363⟩⟩,
        ⟨⟨false,47237049979⟩,⟨false,47304229733⟩⟩, ⟨⟨true,4566674005⟩,⟨true,4557749851⟩⟩,
        ⟨⟨false,472283219⟩,⟨false,473427412⟩⟩, ⟨⟨true,48639425⟩,⟨true,48494976⟩⟩,
        ⟨⟨false,5199005⟩,⟨false,5217566⟩⟩, ⟨⟨true,553633⟩,⟨true,550708⟩⟩,
        ⟨⟨false,60006⟩,⟨false,61025⟩⟩, ⟨⟨true,6923⟩,⟨true,6123⟩⟩,
        ⟨⟨false,439⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6303050822527⟩,⟨false,6304616053013⟩⟩,
        ⟨⟨true,490319119770⟩,⟨true,489853425165⟩⟩,
        ⟨⟨false,47474069885⟩,⟨false,47541369459⟩⟩, ⟨⟨true,4591039697⟩,⟨true,4582089639⟩⟩,
        ⟨⟨false,474892852⟩,⟨false,476041190⟩⟩, ⟨⟨true,48916623⟩,⟨true,48771585⟩⟩,
        ⟨⟨false,5229285⟩,⟨false,5247935⟩⟩, ⟨⟨true,556908⟩,⟨true,553984⟩⟩,
        ⟨⟨false,60373⟩,⟨false,61385⟩⟩, ⟨⟨true,6965⟩,⟨true,6164⟩⟩,
        ⟨⟨false,445⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5465478483392⟩,⟨false,5472068225682⟩⟩, [
        ⟨⟨false,5431602061964⟩,⟨false,5438197078090⟩⟩,
        ⟨⟨true,606039067260⟩,⟨true,604840193789⟩⟩,
        ⟨⟨false,67443156430⟩,⟨false,67629344054⟩⟩, ⟨⟨true,7557058775⟩,⟨true,7530326841⟩⟩,
        ⟨⟨false,841902429⟩,⟨false,845564701⟩⟩, ⟨⟨true,94734881⟩,⟨true,94248432⟩⟩,
        ⟨⟨false,10564333⟩,⟨false,10627580⟩⟩, ⟨⟨true,1193759⟩,⟨true,1185638⟩⟩,
        ⟨⟨false,133213⟩,⟨false,134275⟩⟩, ⟨⟨true,15137⟩,⟨true,14970⟩⟩,
        ⟨⟨false,1665⟩,⟨false,1731⟩⟩, ⟨⟨true,220⟩,⟨true,163⟩⟩], [
        ⟨⟨false,5465478483392⟩,⟨false,5472068225682⟩⟩,
        ⟨⟨true,609823939805⟩,⟨true,608622676274⟩⟩,
        ⟨⟨false,67866047334⟩,⟨false,68052839681⟩⟩, ⟨⟨true,7604506508⟩,⟨true,7577668585⟩⟩,
        ⟨⟨false,847209030⟩,⟨false,850887532⟩⟩, ⟨⟨true,95332772⟩,⟨true,94844007⟩⟩,
        ⟨⟨false,10631262⟩,⟨false,10694820⟩⟩, ⟨⟨true,1201328⟩,⟨true,1193171⟩⟩,
        ⟨⟨false,134063⟩,⟨false,135129⟩⟩, ⟨⟨true,15235⟩,⟨true,15065⟩⟩,
        ⟨⟨false,1673⟩,⟨false,1742⟩⟩, ⟨⟨true,223⟩,⟨true,163⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8912229260515⟩,⟨false,8922463108095⟩⟩, [
        ⟨⟨false,8862109010596⟩,⟨false,8872354820795⟩⟩,
        ⟨⟨true,939553467961⟩,⟨true,937721605671⟩⟩,
        ⟨⟨false,99802466094⟩,⟨false,100077726822⟩⟩,
        ⟨⟨true,10719671812⟩,⟨true,10681539946⟩⟩, ⟨⟨false,1149309605⟩,⟨false,1154354225⟩⟩,
        ⟨⟨true,124936505⟩,⟨true,124288114⟩⟩, ⟨⟨false,13504731⟩,⟨false,13586530⟩⟩,
        ⟨⟨true,1484151⟩,⟨true,1473917⟩⟩, ⟨⟨false,161507⟩,⟨false,162835⟩⟩,
        ⟨⟨true,17972⟩,⟨true,17730⟩⟩, ⟨⟨false,1913⟩,⟨false,2033⟩⟩, ⟨⟨true,272⟩,⟨true,164⟩⟩], [
        ⟨⟨false,8912229260515⟩,⟨false,8922463108095⟩⟩,
        ⟨⟨true,944920923205⟩,⟨true,943085956289⟩⟩,
        ⟨⟨false,100379672630⟩,⟨false,100655743143⟩⟩,
        ⟨⟨true,10782232796⟩,⟨true,10743961459⟩⟩, ⟨⟨false,1156092289⟩,⟨false,1161157755⟩⟩,
        ⟨⟨true,125679709⟩,⟨true,125028409⟩⟩, ⟨⟨false,13585873⟩,⟨false,13668053⟩⟩,
        ⟨⟨true,1493130⟩,⟨true,1482849⟩⟩, ⟨⟨false,162493⟩,⟨false,163828⟩⟩,
        ⟨⟨true,18081⟩,⟨true,17839⟩⟩, ⟨⟨false,1922⟩,⟨false,2045⟩⟩, ⟨⟨true,275⟩,⟨true,164⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11066847821887⟩,⟨false,11079039972907⟩⟩, [
        ⟨⟨false,11009353040555⟩,⟨false,11021562376988⟩⟩,
        ⟨⟨true,1117310056189⟩,⟨true,1115150364809⟩⟩,
        ⟨⟨false,114500254833⟩,⟨false,114816660005⟩⟩,
        ⟨⟨true,11944801940⟩,⟨true,11902068955⟩⟩, ⟨⟨false,1250909267⟩,⟨false,1256437440⟩⟩,
        ⟨⟨true,133462808⟩,⟨true,132765486⟩⟩, ⟨⟨false,14213692⟩,⟨false,14300344⟩⟩,
        ⟨⟨true,1544060⟩,⟨true,1533327⟩⟩, ⟨⟨false,166479⟩,⟨false,167893⟩⟩,
        ⟨⟨true,18423⟩,⟨true,18125⟩⟩, ⟨⟨false,1922⟩,⟨false,2094⟩⟩, ⟨⟨true,304⟩,⟨true,148⟩⟩], [
        ⟨⟨false,11066847821887⟩,⟨false,11079039972907⟩⟩,
        ⟨⟨true,1123290069328⟩,⟨true,1121127113197⟩⟩,
        ⟨⟨false,115128439154⟩,⟨false,115445717804⟩⟩,
        ⟨⟨true,12011626093⟩,⟨true,11968744040⟩⟩, ⟨⟨false,1258047687⟩,⟨false,1263597872⟩⟩,
        ⟨⟨true,134235957⟩,⟨true,133535601⟩⟩, ⟨⟨false,14297341⟩,⟨false,14384385⟩⟩,
        ⟨⟨true,1553252⟩,⟨true,1542469⟩⟩, ⟨⟨false,167480⟩,⟨false,168905⟩⟩,
        ⟨⟨true,18532⟩,⟨true,18237⟩⟩, ⟨⟨false,1931⟩,⟨false,2107⟩⟩, ⟨⟨true,307⟩,⟨true,148⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12401935327945⟩,⟨false,12415142929587⟩⟩, [
        ⟨⟨false,12341326745037⟩,⟨false,12354554882237⟩⟩,
        ⟨⟨true,1208240093555⟩,⟨true,1205913362601⟩⟩,
        ⟨⟨false,120708016440⟩,⟨false,121042685503⟩⟩,
        ⟨⟨true,12372663932⟩,⟨true,12328196441⟩⟩, ⟨⟨false,1280264244⟩,⟨false,1285945840⟩⟩,
        ⟨⟨true,135504987⟩,⟨true,134794634⟩⟩, ⟨⟨false,14354408⟩,⟨false,14442166⟩⟩,
        ⟨⟨true,1553960⟩,⟨true,1543099⟩⟩, ⟨⟨false,167139⟩,⟨false,168608⟩⟩,
        ⟨⟨true,18497⟩,⟨true,18149⟩⟩, ⟨⟨false,1906⟩,⟨false,2126⟩⟩, ⟨⟨true,336⟩,⟨true,132⟩⟩], [
        ⟨⟨false,12401935327945⟩,⟨false,12415142929587⟩⟩,
        ⟨⟨true,1214433864087⟩,⟨true,1212103856932⟩⟩,
        ⟨⟨false,121350925341⟩,⟨false,121686485679⟩⟩,
        ⟨⟨true,12440508358⟩,⟨true,12395889369⟩⟩, ⟨⟨false,1287473259⟩,⟨false,1293177117⟩⟩,
        ⟨⟨true,136283071⟩,⟨true,135569662⟩⟩, ⟨⟨false,14438401⟩,⟨false,14526551⟩⟩,
        ⟨⟨true,1563173⟩,⟨true,1552265⟩⟩, ⟨⟨false,168141⟩,⟨false,169621⟩⟩,
        ⟨⟨true,18606⟩,⟨true,18261⟩⟩, ⟨⟨false,1915⟩,⟨false,2139⟩⟩, ⟨⟨true,339⟩,⟨true,132⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13221961824909⟩,⟨false,13235671578977⟩⟩, [
        ⟨⟨false,13160167504711⟩,⟨false,13173899643058⟩⟩,
        ⟨⟨true,1252188004174⟩,⟨true,1249777403514⟩⟩,
        ⟨⟨false,123072051089⟩,⟨false,123414399707⟩⟩,
        ⟨⟨true,12501416559⟩,⟨true,12456356264⟩⟩, ⟨⟨false,1287251471⟩,⟨false,1292975323⟩⟩,
        ⟨⟨true,135890883⟩,⟨true,135177626⟩⟩, ⟨⟨false,14375493⟩,⟨false,14463476⟩⟩,
        ⟨⟨true,1555164⟩,⟨true,1544245⟩⟩, ⟨⟨false,167179⟩,⟨false,168698⟩⟩,
        ⟨⟨true,18529⟩,⟨true,18133⟩⟩, ⟨⟨false,1890⟩,⟨false,2158⟩⟩, ⟨⟨true,368⟩,⟨true,116⟩⟩], [
        ⟨⟨false,13221961824909⟩,⟨false,13235671578977⟩⟩,
        ⟨⟨true,1258446045128⟩,⟨true,1256032179545⟩⟩,
        ⟨⟨false,123718464623⟩,⟨false,124061708884⟩⟩,
        ⟨⟨true,12569453611⟩,⟨true,12524241298⟩⟩, ⟨⟨false,1294471070⟩,⟨false,1300217233⟩⟩,
        ⟨⟨true,136669556⟩,⟨true,135953241⟩⟩, ⟨⟨false,14459521⟩,⟨false,14547893⟩⟩,
        ⟨⟨true,1564378⟩,⟨true,1553413⟩⟩, ⟨⟨false,168181⟩,⟨false,169711⟩⟩,
        ⟨⟨true,18638⟩,⟨true,18245⟩⟩, ⟨⟨false,1899⟩,⟨false,2171⟩⟩, ⟨⟨true,371⟩,⟨true,116⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13721219623630⟩,⟨false,13735161137034⟩⟩, [
        ⟨⟨false,13659041889231⟩,⟨false,13673006660485⟩⟩,
        ⟨⟨true,1271641685666⟩,⟨true,1269189315731⟩⟩,
        ⟨⟨false,123836207768⟩,⟨false,124181539637⟩⟩,
        ⟨⟨true,12532004187⟩,⟨true,12486769798⟩⟩, ⟨⟨false,1288474424⟩,⟨false,1294207619⟩⟩,
        ⟨⟨true,135941022⟩,⟨true,135227258⟩⟩, ⟨⟨false,14377504⟩,⟨false,14465556⟩⟩,
        ⟨⟨true,1555273⟩,⟨true,1544306⟩⟩, ⟨⟨false,167163⟩,⟨false,168730⟩⟩,
        ⟨⟨true,18561⟩,⟨true,18117⟩⟩, ⟨⟨false,1874⟩,⟨false,2190⟩⟩, ⟨⟨true,400⟩,⟨true,100⟩⟩], [
        ⟨⟨false,13721219623630⟩,⟨false,13735161137034⟩⟩,
        ⟨⟨true,1277914979808⟩,⟨true,1275459351538⟩⟩,
        ⟨⟨false,124483234915⟩,⟨false,124829463331⟩⟩,
        ⟨⟨true,12600066238⟩,⟨true,12554679736⟩⟩, ⟨⟨false,1295695044⟩,⟨false,1301450553⟩⟩,
        ⟨⟨true,136719738⟩,⟨true,136002915⟩⟩, ⟨⟨false,14461533⟩,⟨false,14549974⟩⟩,
        ⟨⟨true,1564487⟩,⟨true,1553474⟩⟩, ⟨⟨false,168165⟩,⟨false,169743⟩⟩,
        ⟨⟨true,18670⟩,⟨true,18229⟩⟩, ⟨⟨false,1883⟩,⟨false,2203⟩⟩, ⟨⟨true,403⟩,⟨true,100⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14022520674315⟩,⟨false,14036557437123⟩⟩, [
        ⟨⟨false,13960251831371⟩,⟨false,13974312180516⟩⟩,
        ⟨⟨true,1278943108000⟩,⟨true,1276469851000⟩⟩,
        ⟨⟨false,124017563537⟩,⟨false,124363900172⟩⟩,
        ⟨⟨true,12536682270⟩,⟨true,12491409187⟩⟩, ⟨⟨false,1288595848⟩,⟨false,1294330446⟩⟩,
        ⟨⟨true,135944328⟩,⟨true,135230482⟩⟩, ⟨⟨false,14377568⟩,⟨false,14465669⟩⟩,
        ⟨⟨true,1555305⟩,⟨true,1544290⟩⟩, ⟨⟨false,167147⟩,⟨false,168762⟩⟩,
        ⟨⟨true,18593⟩,⟨true,18101⟩⟩, ⟨⟨false,1858⟩,⟨false,2222⟩⟩, ⟨⟨true,432⟩,⟨true,84⟩⟩], [
        ⟨⟨false,14022520674315⟩,⟨false,14036557437123⟩⟩,
        ⟨⟨true,1285218731119⟩,⟨true,1282742217356⟩⟩,
        ⟨⟨false,124664651685⟩,⟨false,125011885009⟩⟩,
        ⟨⟨true,12604745956⟩,⟨true,12559320754⟩⟩, ⟨⟨false,1295816512⟩,⟨false,1301573422⟩⟩,
        ⟨⟨true,136723046⟩,⟨true,136006140⟩⟩, ⟨⟨false,14461597⟩,⟨false,14550087⟩⟩,
        ⟨⟨true,1564519⟩,⟨true,1553458⟩⟩, ⟨⟨false,168149⟩,⟨false,169775⟩⟩,
        ⟨⟨true,18702⟩,⟨true,18213⟩⟩, ⟨⟨false,1867⟩,⟨false,2235⟩⟩, ⟨⟨true,435⟩,⟨true,84⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14202762364056⟩,⟨false,14216829428902⟩⟩, [
        ⟨⟨false,14140483929936⟩,⟨false,14154574648370⟩⟩,
        ⟨⟨true,1280638515968⟩,⟨true,1278154570417⟩⟩,
        ⟨⟨false,124036564190⟩,⟨false,124383128223⟩⟩,
        ⟨⟨true,12536922353⟩,⟨true,12491645033⟩⟩, ⟨⟨false,1288598924⟩,⟨false,1294333634⟩⟩,
        ⟨⟨true,135944398⟩,⟨true,135230503⟩⟩, ⟨⟨false,14377552⟩,⟨false,14465701⟩⟩,
        ⟨⟨true,1555337⟩,⟨true,1544274⟩⟩, ⟨⟨false,167131⟩,⟨false,168794⟩⟩,
        ⟨⟨true,18625⟩,⟨true,18085⟩⟩, ⟨⟨false,1842⟩,⟨false,2254⟩⟩, ⟨⟨true,464⟩,⟨true,68⟩⟩], [
        ⟨⟨false,14202762364056⟩,⟨false,14216829428902⟩⟩,
        ⟨⟨true,1286914258074⟩,⟨true,1284427055755⟩⟩,
        ⟨⟨false,124683653899⟩,⟨false,125031114632⟩⟩,
        ⟨⟨true,12604986059⟩,⟨true,12559556624⟩⟩, ⟨⟨false,1295819588⟩,⟨false,1301576610⟩⟩,
        ⟨⟨true,136723116⟩,⟨true,136006161⟩⟩, ⟨⟨false,14461581⟩,⟨false,14550119⟩⟩,
        ⟨⟨true,1564551⟩,⟨true,1553442⟩⟩, ⟨⟨false,168133⟩,⟨false,169807⟩⟩,
        ⟨⟨true,18734⟩,⟨true,18197⟩⟩, ⟨⟨false,1851⟩,⟨false,2267⟩⟩, ⟨⟨true,467⟩,⟨true,68⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14309633044985⟩,⟨false,14323717077506⟩⟩, [
        ⟨⟨false,14247351982898⟩,⟨false,14261459696341⟩⟩,
        ⟨⟨true,1280050380701⟩,⟨true,1277560300293⟩⟩,
        ⟨⟨false,124041754869⟩,⟨false,124388394512⟩⟩,
        ⟨⟨true,12536870767⟩,⟨true,12491592338⟩⟩, ⟨⟨false,1288599456⟩,⟨false,1294334225⟩⟩,
        ⟨⟨true,135944411⟩,⟨true,135230468⟩⟩, ⟨⟨false,14377536⟩,⟨false,14465733⟩⟩,
        ⟨⟨true,1555354⟩,⟨true,1544243⟩⟩, ⟨⟨false,167115⟩,⟨false,168826⟩⟩,
        ⟨⟨true,18642⟩,⟨true,18054⟩⟩, ⟨⟨false,1826⟩,⟨false,2286⟩⟩, ⟨⟨true,481⟩,⟨true,37⟩⟩], [
        ⟨⟨false,14309633044985⟩,⟨false,14323717077506⟩⟩,
        ⟨⟨true,1286326096621⟩,⟨true,1283832759682⟩⟩,
        ⟨⟨false,124688844855⟩,⟨false,125036381199⟩⟩,
        ⟨⟨true,12604934471⟩,⟨true,12559503926⟩⟩, ⟨⟨false,1295820120⟩,⟨false,1301577201⟩⟩,
        ⟨⟨true,136723129⟩,⟨true,136006126⟩⟩, ⟨⟨false,14461565⟩,⟨false,14550151⟩⟩,
        ⟨⟨true,1564568⟩,⟨true,1553411⟩⟩, ⟨⟨false,168117⟩,⟨false,169839⟩⟩,
        ⟨⟨true,18751⟩,⟨true,18166⟩⟩, ⟨⟨false,1835⟩,⟨false,2299⟩⟩, ⟨⟨true,484⟩,⟨true,37⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14372439503375⟩,⟨false,14386543456790⟩⟩, [
        ⟨⟨false,14310144598515⟩,⟨false,14324272303459⟩⟩,
        ⟨⟨true,1278763589838⟩,⟨true,1276269459511⟩⟩,
        ⟨⟨false,124069288775⟩,⟨false,124416083419⟩⟩,
        ⟨⟨true,12536258028⟩,⟨true,12490974480⟩⟩, ⟨⟨false,1288613553⟩,⟨false,1294348516⟩⟩,
        ⟨⟨true,135944101⟩,⟨true,135230105⟩⟩, ⟨⟨false,14377523⟩,⟨false,14465768⟩⟩,
        ⟨⟨true,1555370⟩,⟨true,1544211⟩⟩, ⟨⟨false,167099⟩,⟨false,168858⟩⟩,
        ⟨⟨true,18658⟩,⟨true,18022⟩⟩, ⟨⟨false,1810⟩,⟨false,2318⟩⟩, ⟨⟨true,497⟩,⟨true,5⟩⟩], [
        ⟨⟨false,14372439503375⟩,⟨false,14386543456790⟩⟩,
        ⟨⟨true,1285038997658⟩,⟨true,1282541611620⟩⟩,
        ⟨⟨false,124716385861⟩,⟨false,125064077199⟩⟩,
        ⟨⟨true,12604321566⟩,⟨true,12558885896⟩⟩, ⟨⟨false,1295834219⟩,⟨false,1301591495⟩⟩,
        ⟨⟨true,136722819⟩,⟨true,136005763⟩⟩, ⟨⟨false,14461552⟩,⟨false,14550186⟩⟩,
        ⟨⟨true,1564584⟩,⟨true,1553379⟩⟩, ⟨⟨false,168101⟩,⟨false,169871⟩⟩,
        ⟨⟨true,18767⟩,⟨true,18134⟩⟩, ⟨⟨false,1819⟩,⟨false,2331⟩⟩, ⟨⟨true,500⟩,⟨true,5⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14409026593592⟩,⟨false,14423148114189⟩⟩, [
        ⟨⟨false,14346708136597⟩,⟨false,14360853480233⟩⟩,
        ⟨⟨true,1277463257358⟩,⟨true,1274966336213⟩⟩,
        ⟨⟨false,124116215322⟩,⟨false,124463190452⟩⟩,
        ⟨⟨true,12534539963⟩,⟨true,12489247055⟩⟩, ⟨⟨false,1288677311⟩,⟨false,1294412763⟩⟩,
        ⟨⟨true,135941727⟩,⟨true,135227661⟩⟩, ⟨⟨false,14377590⟩,⟨false,14465883⟩⟩,
        ⟨⟨true,1555386⟩,⟨true,1544179⟩⟩, ⟨⟨false,167083⟩,⟨false,168890⟩⟩,
        ⟨⟨true,18674⟩,⟨true,17990⟩⟩, ⟨⟨false,1794⟩,⟨false,2350⟩⟩, ⟨⟨true,513⟩,⟨false,27⟩⟩], [
        ⟨⟨false,14409026593592⟩,⟨false,14423148114189⟩⟩,
        ⟨⟨true,1283737802964⟩,⟨true,1281237627198⟩⟩,
        ⟨⟨false,124763344418⟩,⟨false,125111216242⟩⟩,
        ⟨⟨true,12602602297⟩,⟨true,12557157263⟩⟩, ⟨⟨false,1295898021⟩,⟨false,1301655791⟩⟩,
        ⟨⟨true,136720443⟩,⟨true,136003318⟩⟩, ⟨⟨false,14461619⟩,⟨false,14550301⟩⟩,
        ⟨⟨true,1564600⟩,⟨true,1553347⟩⟩, ⟨⟨false,168085⟩,⟨false,169903⟩⟩,
        ⟨⟨true,18783⟩,⟨true,18102⟩⟩, ⟨⟨false,1803⟩,⟨false,2363⟩⟩, ⟨⟨true,516⟩,⟨false,27⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14430153177330⟩,⟨false,14444288381074⟩⟩, [
        ⟨⟨false,14367807299754⟩,⟨false,14381966381881⟩⟩,
        ⟨⟨true,1276393202375⟩,⟨true,1273894314961⟩⟩,
        ⟨⟨false,124170878579⟩,⟨false,124518025768⟩⟩,
        ⟨⟨true,12531727056⟩,⟨true,12486421763⟩⟩, ⟨⟨false,1288823086⟩,⟨false,1294559397⟩⟩,
        ⟨⟨true,135934141⟩,⟨true,135219974⟩⟩, ⟨⟨false,14377965⟩,⟨false,14466311⟩⟩,
        ⟨⟨true,1555389⟩,⟨true,1544134⟩⟩, ⟨⟨false,167067⟩,⟨false,168922⟩⟩,
        ⟨⟨true,18690⟩,⟨true,17958⟩⟩, ⟨⟨false,1778⟩,⟨false,2382⟩⟩, ⟨⟨true,529⟩,⟨false,59⟩⟩], [
        ⟨⟨false,14430153177330⟩,⟨false,14444288381074⟩⟩,
        ⟨⟨true,1282666337006⟩,⟨true,1280164195915⟩⟩,
        ⟨⟨false,124818080808⟩,⟨false,125166124732⟩⟩,
        ⟨⟨true,12599785574⟩,⟨true,12554328145⟩⟩, ⟨⟨false,1296043997⟩,⟨false,1301802625⟩⟩,
        ⟨⟨true,136712846⟩,⟨true,135995622⟩⟩, ⟨⟨false,14461994⟩,⟨false,14550729⟩⟩,
        ⟨⟨true,1564603⟩,⟨true,1553302⟩⟩, ⟨⟨false,168069⟩,⟨false,169935⟩⟩,
        ⟨⟨true,18799⟩,⟨true,18070⟩⟩, ⟨⟨false,1787⟩,⟨false,2395⟩⟩, ⟨⟨true,532⟩,⟨false,59⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14442245466255⟩,⟨false,14456390582821⟩⟩, [
        ⟨⟨false,14379873153213⟩,⟨false,14394042184313⟩⟩,
        ⟨⟨true,1275597499248⟩,⟨true,1273097196685⟩⟩,
        ⟨⟨false,124223580046⟩,⟨false,124570876444⟩⟩,
        ⟨⟨true,12528221206⟩,⟨true,12482902284⟩⟩, ⟨⟨false,1289057311⟩,⟨false,1294794803⟩⟩,
        ⟨⟨true,135918445⟩,⟨true,135204139⟩⟩, ⟨⟨false,14379000⟩,⟨false,14467401⟩⟩,
        ⟨⟨true,1555342⟩,⟨true,1544039⟩⟩, ⟨⟨false,167051⟩,⟨false,168954⟩⟩,
        ⟨⟨true,18706⟩,⟨true,17926⟩⟩, ⟨⟨false,1762⟩,⟨false,2414⟩⟩, ⟨⟨true,545⟩,⟨false,91⟩⟩], [
        ⟨⟨false,14442245466255⟩,⟨false,14456390582821⟩⟩,
        ⟨⟨true,1281868875269⟩,⟨true,1279365319646⟩⟩,
        ⟨⟨false,124870899771⟩,⟨false,125219092994⟩⟩,
        ⟨⟨true,12596271837⟩,⟨true,12550800767⟩⟩, ⟨⟨false,1296278753⟩,⟨false,1302038562⟩⟩,
        ⟨⟨true,136697117⟩,⟨true,135979752⟩⟩, ⟨⟨false,14463032⟩,⟨false,14551821⟩⟩,
        ⟨⟨true,1564556⟩,⟨true,1553206⟩⟩, ⟨⟨false,168053⟩,⟨false,169967⟩⟩,
        ⟨⟨true,18815⟩,⟨true,18038⟩⟩, ⟨⟨false,1771⟩,⟨false,2427⟩⟩, ⟨⟨true,548⟩,⟨false,91⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14449106121403⟩,⟨false,14463258074046⟩⟩, [
        ⟨⟨false,14386711090208⟩,⟨false,14400886977479⟩⟩,
        ⟨⟨true,1275041870677⟩,⟨true,1272540554647⟩⟩,
        ⟨⟨false,124268859221⟩,⟨false,124616277587⟩⟩,
        ⟨⟨true,12524520630⟩,⟨true,12479188339⟩⟩, ⟨⟨false,1289360624⟩,⟨false,1295099511⟩⟩,
        ⟨⟨true,135893534⟩,⟨true,135179046⟩⟩, ⟨⟨false,14381032⟩,⟨false,14469496⟩⟩,
        ⟨⟨true,1555196⟩,⟨true,1543845⟩⟩, ⟨⟨false,167040⟩,⟨false,168991⟩⟩,
        ⟨⟨true,18722⟩,⟨true,17894⟩⟩, ⟨⟨false,1746⟩,⟨false,2446⟩⟩, ⟨⟨true,561⟩,⟨false,123⟩⟩], [
        ⟨⟨false,14449106121403⟩,⟨false,14463258074046⟩⟩,
        ⟨⟨true,1281311389924⟩,⟨true,1278806820870⟩⟩,
        ⟨⟨false,124916331137⟩,⟨false,125264646474⟩⟩,
        ⟨⟨true,12592558750⟩,⟨true,12547074284⟩⟩, ⟨⟨false,1296583100⟩,⟨false,1302344304⟩⟩,
        ⟨⟨true,136672119⟩,⟨true,135954573⟩⟩, ⟨⟨false,14465070⟩,⟨false,14553921⟩⟩,
        ⟨⟨true,1564410⟩,⟨true,1553011⟩⟩, ⟨⟨false,168042⟩,⟨false,170005⟩⟩,
        ⟨⟨true,18831⟩,⟨true,18006⟩⟩, ⟨⟨false,1755⟩,⟨false,2459⟩⟩, ⟨⟨true,564⟩,⟨false,123⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14452964461422⟩,⟨false,14467120957805⟩⟩, [
        ⟨⟨false,14390551387235⟩,⟨false,14404731827195⟩⟩,
        ⟨⟨true,1274670723948⟩,⟨true,1272168695802⟩⟩,
        ⟨⟨false,124304803181⟩,⟨false,124652317507⟩⟩,
        ⟨⟨true,12521032460⟩,⟨true,12475688000⟩⟩, ⟨⟨false,1289699828⟩,⟨false,1295440201⟩⟩,
        ⟨⟨true,135860501⟩,⟨true,135145799⟩⟩, ⟨⟨false,14384236⟩,⟨false,14472767⟩⟩,
        ⟨⟨true,1554904⟩,⟨true,1543503⟩⟩, ⟨⟨false,167047⟩,⟨false,169046⟩⟩,
        ⟨⟨true,18738⟩,⟨true,17862⟩⟩, ⟨⟨false,1730⟩,⟨false,2478⟩⟩, ⟨⟨true,577⟩,⟨false,155⟩⟩], [
        ⟨⟨false,14452964461422⟩,⟨false,14467120957805⟩⟩,
        ⟨⟨true,1280938492154⟩,⟨true,1278433210520⟩⟩,
        ⟨⟨false,124952445381⟩,⟨false,125300856864⟩⟩,
        ⟨⟨true,12589053990⟩,⟨true,12543557318⟩⟩, ⟨⟨false,1296923925⟩,⟨false,1302686616⟩⟩,
        ⟨⟨true,136638925⟩,⟨true,135921165⟩⟩, ⟨⟨false,14468290⟩,⟨false,14557207⟩⟩,
        ⟨⟨true,1564116⟩,⟨true,1552667⟩⟩, ⟨⟨false,168049⟩,⟨false,170060⟩⟩,
        ⟨⟨true,18847⟩,⟨true,17974⟩⟩, ⟨⟨false,1739⟩,⟨false,2491⟩⟩, ⟨⟨true,580⟩,⟨false,155⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14455115326834⟩,⟨false,14469274755784⟩⟩, [
        ⟨⟨false,14392688737365⟩,⟨false,14406872112065⟩⟩,
        ⟨⟨true,1274431102174⟩,⟨true,1271928584430⟩⟩,
        ⟨⟨false,124331709349⟩,⟨false,124679297044⟩⟩,
        ⟨⟨true,12518006601⟩,⟨true,12472651693⟩⟩, ⟨⟨false,1290040631⟩,⟨false,1295782466⟩⟩,
        ⟨⟨true,135822074⟩,⟨true,135107139⟩⟩, ⟨⟨false,14388558⟩,⟨false,14477160⟩⟩,
        ⟨⟨true,1554436⟩,⟨true,1542985⟩⟩, ⟨⟨false,167078⟩,⟨false,169127⟩⟩,
        ⟨⟨true,18754⟩,⟨true,17830⟩⟩, ⟨⟨false,1714⟩,⟨false,2510⟩⟩, ⟨⟨true,593⟩,⟨false,187⟩⟩], [
        ⟨⟨false,14455115326834⟩,⟨false,14469274755784⟩⟩,
        ⟨⟨true,1280697350417⟩,⟨true,1278191578374⟩⟩,
        ⟨⟨false,124979522757⟩,⟨false,125328007819⟩⟩,
        ⟨⟨true,12586008816⟩,⟨true,12540501659⟩⟩, ⟨⟨false,1297266910⟩,⟨false,1303031068⟩⟩,
        ⟨⟨true,136600252⟩,⟨true,135882256⟩⟩, ⟨⟨false,14472637⟩,⟨false,14561628⟩⟩,
        ⟨⟨true,1563645⟩,⟨true,1552145⟩⟩, ⟨⟨false,168082⟩,⟨false,170141⟩⟩,
        ⟨⟨true,18863⟩,⟨true,17942⟩⟩, ⟨⟨false,1723⟩,⟨false,2523⟩⟩, ⟨⟨true,596⟩,⟨false,187⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,265060838839⟩,⟨true,255243770734⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,265060838839⟩,⟨true,255243770734⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z42B1
