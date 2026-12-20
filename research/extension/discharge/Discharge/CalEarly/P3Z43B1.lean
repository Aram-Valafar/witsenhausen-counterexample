import Discharge.CalEarly.P3Z43D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z43B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z43D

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

private def midA : Iv := ⟨⟨false,22511698552965⟩,⟨false,22513736220068⟩⟩
private def halfA : Iv := ⟨⟨false,4009727603800⟩,⟨false,4009790759920⟩⟩
private def midB : Iv := ⟨⟨false,30646740692590⟩,⟨false,30647791104202⟩⟩
private def halfB : Iv := ⟨⟨false,4124264124214⟩,⟨false,4125314535826⟩⟩
private def midDiff : Iv := ⟨⟨true,8135042139628⟩,⟨true,8134054884132⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136233530292⟩,⟨true,4136181117128⟩⟩,
    ⟨⟨false,131969700541⟩,⟨false,131970622246⟩⟩, ⟨⟨false,1172030157⟩,⟨false,1172120966⟩⟩,
    ⟨⟨true,13622737⟩,⟨true,13622612⟩⟩, ⟨⟨true,1040458⟩,⟨true,1040366⟩⟩,
    ⟨⟨false,10956⟩,⟨false,10960⟩⟩, ⟨⟨false,1345⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136180154525⟩,⟨false,4136234528805⟩⟩,
    ⟨⟨false,131134209445⟩,⟨false,131170203726⟩⟩, ⟨⟨false,1443109749⟩,⟨false,1443777397⟩⟩,
    ⟨⟨true,12190405⟩,⟨true,12178003⟩⟩, ⟨⟨true,1283401⟩,⟨true,1282152⟩⟩,
    ⟨⟨false,5277⟩,⟨false,5299⟩⟩, ⟨⟨false,1951⟩,⟨false,1959⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1795480055858⟩,⟨false,1796068549333⟩⟩, [
        ⟨⟨false,1784213222187⟩,⟨false,1784807036480⟩⟩,
        ⟨⟨true,200128707520⟩,⟨true,199970208570⟩⟩,
        ⟨⟨false,22442989767⟩,⟨false,22471326400⟩⟩, ⟨⟨true,2526645664⟩,⟨true,2522249638⟩⟩,
        ⟨⟨false,283845176⟩,⟨false,284479192⟩⟩, ⟨⟨true,32073081⟩,⟨true,31985574⟩⟩,
        ⟨⟨false,3609083⟩,⟨false,3620837⟩⟩, ⟨⟨true,409316⟩,⟨true,407746⟩⟩,
        ⟨⟨false,46113⟩,⟨false,46345⟩⟩, ⟨⟨true,5275⟩,⟨true,5203⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1795480055858⟩,⟨false,1796068549333⟩⟩,
        ⟨⟨true,201394948430⟩,⟨true,201236438885⟩⟩,
        ⟨⟨false,22585488061⟩,⟨false,22613895816⟩⟩, ⟨⟨true,2542719525⟩,⟨true,2538307436⟩⟩,
        ⟨⟨false,285657078⟩,⟨false,286293829⟩⟩, ⟨⟨true,32278210⟩,⟨true,32190289⟩⟩,
        ⟨⟨false,3632244⟩,⟨false,3644053⟩⟩, ⟨⟨true,411949⟩,⟨true,410369⟩⟩,
        ⟨⟨false,46410⟩,⟨false,46642⟩⟩, ⟨⟨true,5308⟩,⟨true,5236⟩⟩,
        ⟨⟨false,573⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3105894694419⟩,⟨false,3106862986238⟩⟩, [
        ⟨⟨false,3088388617763⟩,⟨false,3089366115842⟩⟩,
        ⟨⟨true,327470467857⟩,⟨true,327207388400⟩⟩,
        ⟨⟨false,34879168959⟩,⟨false,34924456146⟩⟩, ⟨⟨true,3746698283⟩,⟨true,3739967214⟩⟩,
        ⟨⟨false,403294301⟩,⟨false,404225259⟩⟩, ⟨⟨true,43846856⟩,⟨true,43723312⟩⟩,
        ⟨⟨false,4764487⟩,⟨false,4780506⟩⟩, ⟨⟨true,523749⟩,⟨true,521658⟩⟩,
        ⟨⟨false,57346⟩,⟨false,57673⟩⟩, ⟨⟨true,6418⟩,⟨true,6292⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3105894694419⟩,⟨false,3106862986238⟩⟩,
        ⟨⟨true,329347602354⟩,⟨true,329084553469⟩⟩,
        ⟨⟨false,35081595922⟩,⟨false,35126984268⟩⟩, ⟨⟨true,3768667499⟩,⟨true,3761913991⟩⟩,
        ⟨⟨false,405685898⟩,⟨false,406620560⟩⟩, ⟨⟨true,44109276⟩,⟨true,43985188⟩⟩,
        ⟨⟨false,4793290⟩,⟨false,4809386⟩⟩, ⟨⟨true,526943⟩,⟨true,524839⟩⟩,
        ⟨⟨false,57696⟩,⟨false,58028⟩⟩, ⟨⟨true,6458⟩,⟨true,6331⟩⟩,
        ⟨⟨false,661⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4054377371710⟩,⟨false,4055584628276⟩⟩, [
        ⟨⟨false,4033599606806⟩,⟨false,4034818728082⟩⟩,
        ⟨⟨true,405968674347⟩,⟨true,405636907725⟩⟩,
        ⟨⟨false,41403546521⟩,⟨false,41458711937⟩⟩, ⟨⟨true,4291996433⟩,⟨true,4284084278⟩⟩,
        ⟨⟨false,448784850⟩,⟨false,449845292⟩⟩, ⟨⟨true,47672824⟩,⟨true,47535755⟩⟩,
        ⟨⟨false,5084746⟩,⟨false,5102158⟩⟩, ⟨⟨true,550867⟩,⟨true,548609⟩⟩,
        ⟨⟨false,59599⟩,⟨false,59986⟩⟩, ⟨⟨true,6636⟩,⟨true,6460⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4054377371710⟩,⟨false,4055584628276⟩⟩,
        ⟨⟨true,408118619464⟩,⟨true,407786925455⟩⟩,
        ⟨⟨false,41628785319⟩,⟨false,41684063812⟩⟩, ⟨⟨true,4315879798⟩,⟨true,4307942873⟩⟩,
        ⟨⟨false,451337054⟩,⟨false,452401512⟩⟩, ⟨⟨true,47948806⟩,⟨true,47811154⟩⟩,
        ⟨⟨false,5114688⟩,⟨false,5132183⟩⟩, ⟨⟨true,554158⟩,⟨true,551887⟩⟩,
        ⟨⟨false,59956⟩,⟨false,60348⟩⟩, ⟨⟨true,6677⟩,⟨true,6500⟩⟩,
        ⟨⟨false,653⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4735213490720⟩,⟨false,4736566517474⟩⟩, [
        ⟨⟨false,4712840304421⟩,⟨false,4714206898551⟩⟩,
        ⟨⟨true,452419870359⟩,⟨true,452043066899⟩⟩,
        ⟨⟨false,44586109248⟩,⟨false,44646843524⟩⟩, ⟨⟨true,4511633318⟩,⟨true,4503161334⟩⟩,
        ⟨⟨false,463920387⟩,⟨false,465032127⟩⟩, ⟨⟨true,48726689⟩,⟨true,48585134⟩⟩,
        ⟨⟨false,5157736⟩,⟨false,5175556⟩⟩, ⟨⟨true,556017⟩,⟨true,553682⟩⟩,
        ⟨⟨false,59931⟩,⟨false,60369⟩⟩, ⟨⟨true,6685⟩,⟨true,6461⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4735213490720⟩,⟨false,4736566517474⟩⟩,
        ⟨⟨true,454679611324⟩,⟨true,454302908735⟩⟩,
        ⟨⟨false,44818935594⟩,⟨false,44879787334⟩⟩, ⟨⟨true,4536043507⟩,⟨true,4527546001⟩⟩,
        ⟨⟨false,466509190⟩,⟨false,467625032⟩⟩, ⟨⟨true,49005233⟩,⟨true,48863086⟩⟩,
        ⟨⟨false,5187858⟩,⟨false,5205761⟩⟩, ⟨⟨true,559319⟩,⟨true,556976⟩⟩,
        ⟨⟨false,60289⟩,⟨false,60734⟩⟩, ⟨⟨true,6726⟩,⟨true,6501⟩⟩,
        ⟨⟨false,637⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5219885888243⟩,⟨false,5221324368488⟩⟩, [
        ⟨⟨false,5196811465293⟩,⟨false,5198264520128⟩⟩,
        ⟨⟨true,478388665188⟩,⟨true,477982310732⟩⟩,
        ⟨⟨false,45985040506⟩,⟨false,46048768099⟩⟩, ⟨⟨true,4587778063⟩,⟨true,4579064654⟩⟩,
        ⟨⟨false,468062839⟩,⟨false,469192265⟩⟩, ⟨⟨true,48955277⟩,⟨true,48812462⟩⟩,
        ⟨⟨false,5170262⟩,⟨false,5188202⟩⟩, ⟨⟨true,556741⟩,⟨true,554353⟩⟩,
        ⟨⟨false,59946⟩,⟨false,60432⟩⟩, ⟨⟨true,6717⟩,⟨true,6445⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5219885888243⟩,⟨false,5221324368488⟩⟩,
        ⟨⟨true,480686439327⟩,⟨true,480280200376⟩⟩,
        ⟨⟨false,46219943339⟩,⟨false,46283789860⟩⟩, ⟨⟨true,4612302423⟩,⟨true,4603563283⟩⟩,
        ⟨⟨false,470657933⟩,⟨false,471791476⟩⟩, ⟨⟨true,49234170⟩,⟨true,49090764⟩⟩,
        ⟨⟨false,5200403⟩,⟨false,5218423⟩⟩, ⟨⟨true,560045⟩,⟨true,557649⟩⟩,
        ⟨⟨false,60304⟩,⟨false,60797⟩⟩, ⟨⟨true,6758⟩,⟨true,6485⟩⟩,
        ⟨⟨false,621⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5562059490240⟩,⟨false,5563545384081⟩⟩, [
        ⟨⟨false,5538723812567⟩,⟨false,5540224814311⟩⟩,
        ⟨⟨true,491675757630⟩,⟨true,491249936473⟩⟩,
        ⟨⟨false,46506062781⟩,⟨false,46571281517⟩⟩, ⟨⟨true,4608561936⟩,⟨true,4599759013⟩⟩,
        ⟨⟨false,468893596⟩,⟨false,470027919⟩⟩, ⟨⟨true,48989227⟩,⟨true,48846130⟩⟩,
        ⟨⟨false,5171617⟩,⟨false,5189617⟩⟩, ⟨⟨true,556822⟩,⟨true,554385⟩⟩,
        ⟨⟨false,59930⟩,⟨false,60464⟩⟩, ⟨⟨true,6749⟩,⟨true,6429⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5562059490240⟩,⟨false,5563545384081⟩⟩,
        ⟨⟨true,493983902713⟩,⟨true,493558202708⟩⟩,
        ⟨⟨false,46741382181⟩,⟨false,46806720263⟩⟩, ⟨⟨true,4633103229⟩,⟨true,4624274530⟩⟩,
        ⟨⟨false,471489384⟩,⟨false,472627822⟩⟩, ⟨⟨true,49268149⟩,⟨true,49124460⟩⟩,
        ⟨⟨false,5201761⟩,⟨false,5219838⟩⟩, ⟨⟨true,560126⟩,⟨true,557681⟩⟩,
        ⟨⟨false,60288⟩,⟨false,60829⟩⟩, ⟨⟨true,6790⟩,⟨true,6469⟩⟩,
        ⟨⟨false,605⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5801632136674⟩,⟨false,5803142195431⟩⟩, [
        ⟨⟨false,5778225333756⟩,⟨false,5779750732036⟩⟩,
        ⟨⟨true,497423200457⟩,⟨true,496984461418⟩⟩,
        ⟨⟨false,46647737328⟩,⟨false,46713597690⟩⟩, ⟨⟨true,4612185913⟩,⟨true,4603358024⟩⟩,
        ⟨⟨false,468987239⟩,⟨false,470122480⟩⟩, ⟨⟨true,48991764⟩,⟨true,48848597⟩⟩,
        ⟨⟨false,5171660⟩,⟨false,5189708⟩⟩, ⟨⟨true,556854⟩,⟨true,554369⟩⟩,
        ⟨⟨false,59914⟩,⟨false,60496⟩⟩, ⟨⟨true,6781⟩,⟨true,6413⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5801632136674⟩,⟨false,5803142195431⟩⟩,
        ⟨⟨true,499733150956⟩,⟨true,499294534342⟩⟩,
        ⟨⟨false,46883103745⟩,⟨false,46949083537⟩⟩, ⟨⟨true,4636728462⟩,⟨true,4627874786⟩⟩,
        ⟨⟨false,471583062⟩,⟨false,472722419⟩⟩, ⟨⟨true,49270686⟩,⟨true,49126928⟩⟩,
        ⟨⟨false,5201804⟩,⟨false,5219929⟩⟩, ⟨⟨true,560158⟩,⟨true,557665⟩⟩,
        ⟨⟨false,60272⟩,⟨false,60861⟩⟩, ⟨⟨true,6822⟩,⟨true,6453⟩⟩,
        ⟨⟨false,589⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5967981243204⟩,⟨false,5969501817618⟩⟩, [
        ⟨⟨false,5944566076904⟩,⟨false,5946102045380⟩⟩,
        ⟨⟨true,498931490014⟩,⟨true,498484089560⟩⟩,
        ⟨⟨false,46664318336⟩,⟨false,46730359845⟩⟩, ⟨⟨true,4612392182⟩,⟨true,4603560952⟩⟩,
        ⟨⟨false,468989853⟩,⟨false,470125187⟩⟩, ⟨⟨true,48991827⟩,⟨true,48848612⟩⟩,
        ⟨⟨false,5171644⟩,⟨false,5189740⟩⟩, ⟨⟨true,556886⟩,⟨true,554353⟩⟩,
        ⟨⟨false,59898⟩,⟨false,60528⟩⟩, ⟨⟨true,6813⟩,⟨true,6397⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5967981243204⟩,⟨false,5969501817618⟩⟩,
        ⟨⟨true,501241542824⟩,⟨true,500794264780⟩⟩,
        ⟨⟨false,46899686080⟩,⟨false,46965847024⟩⟩, ⟨⟨true,4636934749⟩,⟨true,4628077734⟩⟩,
        ⟨⟨false,471585676⟩,⟨false,472725126⟩⟩, ⟨⟨true,49270749⟩,⟨true,49126943⟩⟩,
        ⟨⟨false,5201788⟩,⟨false,5219961⟩⟩, ⟨⟨true,560190⟩,⟨true,557649⟩⟩,
        ⟨⟨false,60256⟩,⟨false,60893⟩⟩, ⟨⟨true,6854⟩,⟨true,6437⟩⟩,
        ⟨⟨false,573⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6082529409464⟩,⟨false,6084057183139⟩⟩, [
        ⟨⟨false,6059111131348⟩,⟨false,6060654326537⟩⟩,
        ⟨⟨true,498252402012⟩,⟨true,497799108371⟩⟩,
        ⟨⟨false,46670474714⟩,⟨false,46736595510⟩⟩, ⟨⟨true,4612329241⟩,⟨true,4603496808⟩⟩,
        ⟨⟨false,468990524⟩,⟨false,470125919⟩⟩, ⟨⟨true,48991840⟩,⟨true,48848577⟩⟩,
        ⟨⟨false,5171628⟩,⟨false,5189772⟩⟩, ⟨⟨true,556903⟩,⟨true,554322⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60560⟩⟩, ⟨⟨true,6830⟩,⟨true,6366⟩⟩,
        ⟨⟨false,554⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6082529409464⟩,⟨false,6084057183139⟩⟩,
        ⟨⟨true,500562422913⟩,⟨true,500109251954⟩⟩,
        ⟨⟨false,46905842807⟩,⟨false,46972083039⟩⟩, ⟨⟨true,4636871802⟩,⟨true,4628013584⟩⟩,
        ⟨⟨false,471586347⟩,⟨false,472725858⟩⟩, ⟨⟨true,49270762⟩,⟨true,49126908⟩⟩,
        ⟨⟨false,5201772⟩,⟨false,5219993⟩⟩, ⟨⟨true,560207⟩,⟨true,557618⟩⟩,
        ⟨⟨false,60240⟩,⟨false,60925⟩⟩, ⟨⟨true,6871⟩,⟨true,6406⟩⟩,
        ⟨⟨false,557⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6160753249470⟩,⟨false,6162289225206⟩⟩, [
        ⟨⟨false,6137316923751⟩,⟨false,6138868398592⟩⟩,
        ⟨⟨true,496610792088⟩,⟨true,496153423829⟩⟩,
        ⟨⟨false,46706406351⟩,⟨false,46772689472⟩⟩, ⟨⟨true,4611512579⟩,⟨true,4602674474⟩⟩,
        ⟨⟨false,469009697⟩,⟨false,470145300⟩⟩, ⟨⟨true,48991399⟩,⟨true,48848085⟩⟩,
        ⟨⟨false,5171618⟩,⟨false,5189810⟩⟩, ⟨⟨true,556919⟩,⟨true,554290⟩⟩,
        ⟨⟨false,59866⟩,⟨false,60592⟩⟩, ⟨⟨true,6846⟩,⟨true,6334⟩⟩,
        ⟨⟨false,538⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6160753249470⟩,⟨false,6162289225206⟩⟩,
        ⟨⟨true,498920402663⟩,⟨true,498463158124⟩⟩,
        ⟨⟨false,46941784078⟩,⟨false,47008186641⟩⟩, ⟨⟨true,4636054906⟩,⟨true,4627191012⟩⟩,
        ⟨⟨false,471605523⟩,⟨false,472745243⟩⟩, ⟨⟨true,49270320⟩,⟨true,49126416⟩⟩,
        ⟨⟨false,5201762⟩,⟨false,5220031⟩⟩, ⟨⟨true,560223⟩,⟨true,557586⟩⟩,
        ⟨⟨false,60224⟩,⟨false,60957⟩⟩, ⟨⟨true,6887⟩,⟨true,6374⟩⟩,
        ⟨⟨false,541⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6213729665768⟩,⟨false,6215273437960⟩⟩, [
        ⟨⟨false,6190258198345⟩,⟨false,6191817560028⟩⟩,
        ⟨⟨true,494698597576⟩,⟨true,494238374600⟩⟩,
        ⟨⟨false,46776477213⟩,⟨false,46842955495⟩⟩, ⟨⟨true,4608908619⟩,⟨true,4600059874⟩⟩,
        ⟨⟨false,469107748⟩,⟨false,470243931⟩⟩, ⟨⟨true,48987680⟩,⟨true,48844295⟩⟩,
        ⟨⟨false,5171739⟩,⟨false,5189979⟩⟩, ⟨⟨true,556935⟩,⟨true,554258⟩⟩,
        ⟨⟨false,59850⟩,⟨false,60624⟩⟩, ⟨⟨true,6862⟩,⟨true,6302⟩⟩,
        ⟨⟨false,522⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6213729665768⟩,⟨false,6215273437960⟩⟩,
        ⟨⟨true,497006902215⟩,⟨true,496546804618⟩⟩,
        ⟨⟨false,47011904133⟩,⟨false,47078501850⟩⟩, ⟨⟨true,4633449070⟩,⟨true,4624574530⟩⟩,
        ⟨⟨false,471703644⟩,⟨false,472843950⟩⟩, ⟨⟨true,49266599⟩,⟨true,49122624⟩⟩,
        ⟨⟨false,5201883⟩,⟨false,5220200⟩⟩, ⟨⟨true,560239⟩,⟨true,557554⟩⟩,
        ⟨⟨false,60208⟩,⟨false,60989⟩⟩, ⟨⟨true,6903⟩,⟨true,6342⟩⟩,
        ⟨⟨false,525⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6249310692339⟩,⟨false,6250861217564⟩⟩, [
        ⟨⟨false,6225791983860⟩,⟨false,6227358182098⟩⟩,
        ⟨⟨true,492875263411⟩,⟨true,492413017525⟩⟩,
        ⟨⟨false,46870714365⟩,⟨false,46937386659⟩⟩, ⟨⟨true,4604002951⟩,⟨true,4595139723⟩⟩,
        ⟨⟨false,469364901⟩,⟨false,470502114⟩⟩, ⟨⟨true,48974128⟩,⟨true,48830633⟩⟩,
        ⟨⟨false,5172436⟩,⟨false,5190728⟩⟩, ⟨⟨true,556920⟩,⟨true,554195⟩⟩,
        ⟨⟨false,59834⟩,⟨false,60656⟩⟩, ⟨⟨true,6878⟩,⟨true,6270⟩⟩,
        ⟨⟨false,506⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6249310692339⟩,⟨false,6250861217564⟩⟩,
        ⟨⟨true,495181108940⟩,⟨true,494718990345⟩⟩,
        ⟨⟨false,47106270207⟩,⟨false,47173061941⟩⟩, ⟨⟨true,4628536596⟩,⟨true,4619647567⟩⟩,
        ⟨⟨false,471961160⟩,⟨false,473102496⟩⟩, ⟨⟨true,49253029⟩,⟨true,49108941⟩⟩,
        ⟨⟨false,5202580⟩,⟨false,5220949⟩⟩, ⟨⟨true,560224⟩,⟨true,557491⟩⟩,
        ⟨⟨false,60192⟩,⟨false,61021⟩⟩, ⟨⟨true,6919⟩,⟨true,6310⟩⟩,
        ⟨⟨false,509⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6273010609300⟩,⟨false,6274566650160⟩⟩, [
        ⟨⟨false,6249439139003⟩,⟨false,6251010921233⟩⟩,
        ⟨⟨true,491301053927⟩,⟨true,490837362263⟩⟩,
        ⟨⟨false,46975962522⟩,⟨false,47042810234⟩⟩, ⟨⟨true,4596935711⟩,⟨true,4588055652⟩⟩,
        ⟨⟨false,469841478⟩,⟨false,470980193⟩⟩, ⟨⟨true,48941877⟩,⟨true,48798210⟩⟩,
        ⟨⟨false,5174605⟩,⟨false,5192955⟩⟩, ⟨⟨true,556793⟩,⟨true,554020⟩⟩,
        ⟨⟨false,59820⟩,⟨false,60690⟩⟩, ⟨⟨true,6894⟩,⟨true,6238⟩⟩,
        ⟨⟨false,490⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6273010609300⟩,⟨false,6274566650160⟩⟩,
        ⟨⟨true,493603356681⟩,⟨true,493139794115⟩⟩,
        ⟨⟨false,47211757285⟩,⟨false,47278724474⟩⟩, ⟨⟨true,4621453174⟩,⟨true,4612547301⟩⟩,
        ⟨⟨false,472438838⟩,⟨false,473581676⟩⟩, ⟨⟨true,49220702⟩,⟨true,49076445⟩⟩,
        ⟨⟨false,5204758⟩,⟨false,5223181⟩⟩, ⟨⟨true,560097⟩,⟨true,557316⟩⟩,
        ⟨⟨false,60178⟩,⟨false,61055⟩⟩, ⟨⟨true,6935⟩,⟨true,6278⟩⟩,
        ⟨⟨false,493⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6288666133943⟩,⟨false,6290226495313⟩⟩, [
        ⟨⟨false,6265042042038⟩,⟨false,6266618196195⟩⟩,
        ⟨⟨true,490023295418⟩,⟨true,489558555325⟩⟩,
        ⟨⟨false,47080900378⟩,⟨false,47147898166⟩⟩, ⟨⟨true,4588292550⟩,⟨true,4579394977⟩⟩,
        ⟨⟨false,470555415⟩,⟨false,471696009⟩⟩, ⟨⟨true,48882758⟩,⟨true,48738856⟩⟩,
        ⟨⟨false,5179494⟩,⟨false,5197911⟩⟩, ⟨⟨true,556406⟩,⟨true,553584⟩⟩,
        ⟨⟨false,59830⟩,⟨false,60749⟩⟩, ⟨⟨true,6910⟩,⟨true,6206⟩⟩,
        ⟨⟨false,474⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6288666133943⟩,⟨false,6290226495313⟩⟩,
        ⟨⟨true,492321263961⟩,⟨true,491856654644⟩⟩,
        ⟨⟨false,47317053152⟩,⟨false,47384170503⟩⟩, ⟨⟨true,4612780354⟩,⟨true,4603856948⟩⟩,
        ⟨⟨false,473155238⟩,⟨false,474299958⟩⟩, ⟨⟨true,49161377⟩,⟨true,49016886⟩⟩,
        ⟨⟨false,5209667⟩,⟨false,5228158⟩⟩, ⟨⟨true,559709⟩,⟨true,556879⟩⟩,
        ⟨⟨false,60189⟩,⟨false,61114⟩⟩, ⟨⟨true,6951⟩,⟨true,6246⟩⟩,
        ⟨⟨false,477⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6298922201641⟩,⟨false,6300485840123⟩⟩, [
        ⟨⟨false,6275249550832⟩,⟨false,6276829018190⟩⟩,
        ⟨⟨true,489030346892⟩,⟨true,488564832792⟩⟩,
        ⟨⟨false,47177688236⟩,⟨false,47244809827⟩⟩, ⟨⟨true,4578838670⟩,⟨true,4569924176⟩⟩,
        ⟨⟨false,471480740⟩,⟨false,472623463⟩⟩, ⟨⟨true,48792023⟩,⟨true,48647825⟩⟩,
        ⟨⟨false,5188390⟩,⟨false,5206883⟩⟩, ⟨⟨true,555552⟩,⟨true,552680⟩⟩,
        ⟨⟨false,59892⟩,⟨false,60860⟩⟩, ⟨⟨true,6926⟩,⟨true,6174⟩⟩,
        ⟨⟨false,458⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6298922201641⟩,⟨false,6300485840123⟩⟩,
        ⟨⟨true,491323572280⟩,⟨true,490858190176⟩⟩,
        ⟨⟨false,47414305259⟩,⟨false,47481546541⟩⟩, ⟨⟨true,4603280941⟩,⟨true,4594340579⟩⟩,
        ⟨⟨false,474085042⟩,⟨false,475231893⟩⟩, ⟨⟨true,49070201⟩,⟨true,48925413⟩⟩,
        ⟨⟨false,5218606⟩,⟨false,5237174⟩⟩, ⟨⟨true,558852⟩,⟨true,555969⟩⟩,
        ⟨⟨false,60252⟩,⟨false,61225⟩⟩, ⟨⟨true,6967⟩,⟨true,6214⟩⟩,
        ⟨⟨false,461⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6305585458898⟩,⟨false,6307151518784⟩⟩, [
        ⟨⟨false,6281870507400⟩,⟨false,6283452419830⟩⟩,
        ⟨⟨true,488284017497⟩,⟨true,487817934484⟩⟩,
        ⟨⟨false,47261945699⟩,⟨false,47329166657⟩⟩, ⟨⟨true,4569311725⟩,⟨true,4560381729⟩⟩,
        ⟨⟨false,472559606⟩,⟨false,473704593⟩⟩, ⟨⟨true,48669675⟩,⟨true,48525129⟩⟩,
        ⟨⟨false,5202268⟩,⟨false,5220847⟩⟩, ⟨⟨true,553995⟩,⟨true,551070⟩⟩,
        ⟨⟨false,60048⟩,⟨false,61064⟩⟩, ⟨⟨true,6929⟩,⟨true,6129⟩⟩,
        ⟨⟨false,442⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6305585458898⟩,⟨false,6307151518784⟩⟩,
        ⟨⟨true,490572459848⟩,⟨true,490106509517⟩⟩,
        ⟨⟨false,47499104375⟩,⟨false,47566445201⟩⟩, ⟨⟨true,4593692560⟩,⟨true,4584736650⟩⟩,
        ⟨⟨false,475170889⟩,⟨false,476320008⟩⟩, ⟨⟨true,48947060⟩,⟨true,48801924⟩⟩,
        ⟨⟨false,5232573⟩,⟨false,5251228⟩⟩, ⟨⟨true,557284⟩,⟨true,554348⟩⟩,
        ⟨⟨false,60409⟩,⟨false,61431⟩⟩, ⟨⟨true,6970⟩,⟨true,6169⟩⟩,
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
    ⟨true, ⟨⟨false,5457392015896⟩,⟨false,5463971529035⟩⟩, [
        ⟨⟨false,5423602619067⟩,⟨false,5430187339520⟩⟩,
        ⟨⟨true,604815226033⟩,⟨true,603619356243⟩⟩,
        ⟨⟨false,67270246702⟩,⟨false,67455834180⟩⟩, ⟨⟨true,7533545465⟩,⟨true,7506916766⟩⟩,
        ⟨⟨false,838826613⟩,⟨false,842472542⟩⟩, ⟨⟨true,94336801⟩,⟨true,93852807⟩⟩,
        ⟨⟨false,10514241⟩,⟨false,10577133⟩⟩, ⟨⟨true,1187442⟩,⟨true,1179372⟩⟩,
        ⟨⟨false,132438⟩,⟨false,133489⟩⟩, ⟨⟨true,15043⟩,⟨true,14874⟩⟩,
        ⟨⟨false,1652⟩,⟨false,1718⟩⟩, ⟨⟨true,215⟩,⟨true,162⟩⟩], [
        ⟨⟨false,5457392015896⟩,⟨false,5463971529035⟩⟩,
        ⟨⟨true,608588315636⟩,⟨true,607390060547⟩⟩,
        ⟨⟨false,67691590457⟩,⟨false,67877780381⟩⟩, ⟨⟨true,7580793737⟩,⟨true,7554059547⟩⟩,
        ⟨⟨false,844108025⟩,⟨false,847770098⟩⟩, ⟨⟨true,94931531⟩,⟨true,94445233⟩⟩,
        ⟨⟨false,10580778⟩,⟨false,10643985⟩⟩, ⟨⟨true,1194965⟩,⟨true,1186853⟩⟩,
        ⟨⟨false,133282⟩,⟨false,134337⟩⟩, ⟨⟨true,15138⟩,⟨true,14967⟩⟩,
        ⟨⟨false,1662⟩,⟨false,1730⟩⟩, ⟨⟨true,218⟩,⟨true,162⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8899618250195⟩,⟨false,8909836786939⟩⟩, [
        ⟨⟨false,8849624133215⟩,⟨false,8859854519934⟩⟩,
        ⟨⟨true,937710441196⟩,⟨true,935883126368⟩⟩,
        ⟨⟨false,99551796940⟩,⟨false,99826175136⟩⟩, ⟨⟨true,10686818392⟩,⟨true,10648833193⟩⟩,
        ⟨⟨false,1145158788⟩,⟨false,1150180963⟩⟩, ⟨⟨true,124416157⟩,⟨true,123771022⟩⟩,
        ⟨⟨false,13441143⟩,⟨false,13522486⟩⟩, ⟨⟨true,1476344⟩,⟨true,1466171⟩⟩,
        ⟨⟨false,160573⟩,⟨false,161888⟩⟩, ⟨⟨true,17861⟩,⟨true,17620⟩⟩,
        ⟨⟨false,1898⟩,⟨false,2017⟩⟩, ⟨⟨true,267⟩,⟨true,163⟩⟩], [
        ⟨⟨false,8899618250195⟩,⟨false,8909836786939⟩⟩,
        ⟨⟨true,943061438670⟩,⟨true,941231024743⟩⟩,
        ⟨⟨false,100126915977⟩,⟨false,100402100939⟩⟩,
        ⟨⟨true,10749118717⟩,⟨true,10710994705⟩⟩, ⟨⟨false,1151909499⟩,⟨false,1156952413⟩⟩,
        ⟨⟨true,125155451⟩,⟨true,124507431⟩⟩, ⟨⟨false,13521813⟩,⟨false,13603538⟩⟩,
        ⟨⟨true,1485264⟩,⟨true,1475038⟩⟩, ⟨⟨false,161553⟩,⟨false,162870⟩⟩,
        ⟨⟨true,17968⟩,⟨true,17724⟩⟩, ⟨⟨false,1911⟩,⟨false,2032⟩⟩, ⟨⟨true,270⟩,⟨true,163⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11051787261699⟩,⟨false,11063961691902⟩⟩, [
        ⟨⟨false,10994435117312⟩,⟨false,11006626592190⟩⟩,
        ⟨⟨true,1115167525742⟩,⟨true,1113013165437⟩⟩,
        ⟨⟨false,114216755068⟩,⟨false,114532148962⟩⟩,
        ⟨⟨true,11908533960⟩,⟨true,11865964963⟩⟩, ⟨⟨false,1246419851⟩,⟨false,1251923467⟩⟩,
        ⟨⟨true,132909309⟩,⟨true,132215492⟩⟩, ⟨⟨false,14146963⟩,⟨false,14233136⟩⟩,
        ⟨⟨true,1535955⟩,⟨true,1525284⟩⟩, ⟨⟨false,165516⟩,⟨false,166919⟩⟩,
        ⟨⟨true,18308⟩,⟨true,18014⟩⟩, ⟨⟨false,1907⟩,⟨false,2078⟩⟩, ⟨⟨true,299⟩,⟨true,147⟩⟩], [
        ⟨⟨false,11051787261699⟩,⟨false,11063961691902⟩⟩,
        ⟨⟨true,1121129374131⟩,⟨true,1118971754414⟩⟩,
        ⟨⟨false,114842681779⟩,⟨false,115158945910⟩⟩,
        ⟨⟨true,11975080882⟩,⟨true,11932363521⟩⟩, ⟨⟨false,1253524721⟩,⟨false,1259050238⟩⟩,
        ⟨⟨true,133678403⟩,⟨true,132981569⟩⟩, ⟨⟨false,14230124⟩,⟨false,14316687⟩⟩,
        ⟨⟨true,1545086⟩,⟨true,1534361⟩⟩, ⟨⟨false,166512⟩,⟨false,167920⟩⟩,
        ⟨⟨true,18418⟩,⟨true,18119⟩⟩, ⟨⟨false,1920⟩,⟨false,2093⟩⟩, ⟨⟨true,302⟩,⟨true,147⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12385603624867⟩,⟨false,12398792426716⟩⟩, [
        ⟨⟨false,12325144095102⟩,⟨false,12338353276177⟩⟩,
        ⟨⟨true,1205960737120⟩,⟨true,1203639732396⟩⟩,
        ⟨⟨false,120411751398⟩,⟨false,120745352579⟩⟩,
        ⟨⟨true,12335277697⟩,⟨true,12290980654⟩⟩, ⟨⟨false,1275682027⟩,⟨false,1281338406⟩⟩,
        ⟨⟨true,134943893⟩,⟨true,134237104⟩⟩, ⟨⟨false,14287075⟩,⟨false,14374354⟩⟩,
        ⟨⟨true,1545803⟩,⟨true,1535010⟩⟩, ⟨⟨false,166174⟩,⟨false,167631⟩⟩,
        ⟨⟨true,18382⟩,⟨true,18037⟩⟩, ⟨⟨false,1891⟩,⟨false,2110⟩⟩, ⟨⟨true,331⟩,⟨true,131⟩⟩], [
        ⟨⟨false,12385603624867⟩,⟨false,12398792426716⟩⟩,
        ⟨⟨true,1212135784573⟩,⟨true,1209811508740⟩⟩,
        ⟨⟨false,121052356080⟩,⟨false,121386845233⟩⟩,
        ⟨⟨true,12402841099⟩,⟨true,12358393272⟩⟩, ⟨⟨false,1282857189⟩,⟨false,1288535720⟩⟩,
        ⟨⟨true,135717899⟩,⟨true,135008067⟩⟩, ⟨⟨false,14370579⟩,⟨false,14458247⟩⟩,
        ⟨⟨true,1554960⟩,⟨true,1544108⟩⟩, ⟨⟨false,167170⟩,⟨false,168634⟩⟩,
        ⟨⟨true,18492⟩,⟨true,18143⟩⟩, ⟨⟨false,1904⟩,⟨false,2125⟩⟩, ⟨⟨true,334⟩,⟨true,131⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13205008249241⟩,⟨false,13218698754539⟩⟩, [
        ⟨⟨false,13143365207085⟩,⟨false,13157077932578⟩⟩,
        ⟨⟨true,1249850787225⟩,⟨true,1247446111891⟩⟩,
        ⟨⟨false,122771361087⟩,⟨false,123112618143⟩⟩,
        ⟨⟨true,12463716913⟩,⟨true,12418829249⟩⟩, ⟨⟨false,1282648404⟩,⟨false,1288346855⟩⟩,
        ⟨⟨true,135328420⟩,⟨true,134618741⟩⟩, ⟨⟨false,14308075⟩,⟨false,14395574⟩⟩,
        ⟨⟨true,1547003⟩,⟨true,1536149⟩⟩, ⟨⟨false,166214⟩,⟨false,167721⟩⟩,
        ⟨⟨true,18414⟩,⟨true,18021⟩⟩, ⟨⟨false,1875⟩,⟨false,2142⟩⟩, ⟨⟨true,363⟩,⟨true,115⟩⟩], [
        ⟨⟨false,13205008249241⟩,⟨false,13218698754539⟩⟩,
        ⟨⟨true,1256089948836⟩,⟨true,1253682013539⟩⟩,
        ⟨⟨false,123415459924⟩,⟨false,123757609312⟩⟩,
        ⟨⟨true,12531472260⟩,⟨true,12486433293⟩⟩, ⟨⟨false,1289834103⟩,⟨false,1295554757⟩⟩,
        ⟨⟨true,136103012⟩,⟨true,135390286⟩⟩, ⟨⟨false,14391613⟩,⟨false,14479501⟩⟩,
        ⟨⟨true,1556160⟩,⟨true,1545250⟩⟩, ⟨⟨false,167210⟩,⟨false,168724⟩⟩,
        ⟨⟨true,18524⟩,⟨true,18127⟩⟩, ⟨⟨false,1888⟩,⟨false,2157⟩⟩, ⟨⟨true,366⟩,⟨true,115⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13703988643017⟩,⟨false,13717910737860⟩⟩, [
        ⟨⟨false,13641962833842⟩,⟨false,13655908019053⟩⟩,
        ⟨⟨true,1269282646370⟩,⟨true,1266836302798⟩⟩,
        ⟨⟨false,123534232268⟩,⟨false,123878463391⟩⟩,
        ⟨⟨true,12494235645⟩,⟨true,12449174514⟩⟩, ⟨⟨false,1283867924⟩,⟨false,1289575680⟩⟩,
        ⟨⟨true,135378388⟩,⟨true,134668205⟩⟩, ⟨⟨false,14310077⟩,⟨false,14397643⟩⟩,
        ⟨⟨true,1547112⟩,⟨true,1536208⟩⟩, ⟨⟨false,166198⟩,⟨false,167753⟩⟩,
        ⟨⟨true,18446⟩,⟨true,18005⟩⟩, ⟨⟨false,1859⟩,⟨false,2174⟩⟩, ⟨⟨true,395⟩,⟨true,99⟩⟩], [
        ⟨⟨false,13703988643017⟩,⟨false,13717910737860⟩⟩,
        ⟨⟨true,1275537026887⟩,⟨true,1273087429883⟩⟩,
        ⟨⟨false,124178942992⟩,⟨false,124524067350⟩⟩,
        ⟨⟨true,12562015902⟩,⟨true,12516803385⟩⟩, ⟨⟨false,1291054643⟩,⟨false,1296784606⟩⟩,
        ⟨⟨true,136153027⟩,⟨true,135439790⟩⟩, ⟨⟨false,14393620⟩,⟨false,14481573⟩⟩,
        ⟨⟨true,1556269⟩,⟨true,1545309⟩⟩, ⟨⟨false,167194⟩,⟨false,168756⟩⟩,
        ⟨⟨true,18556⟩,⟨true,18111⟩⟩, ⟨⟨false,1872⟩,⟨false,2189⟩⟩, ⟨⟨true,398⟩,⟨true,99⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14005186066359⟩,⟨false,14019203353331⟩⟩, [
        ⟨⟨false,13943069285636⟩,⟨false,13957109990211⟩⟩,
        ⟨⟨true,1276577314762⟩,⟨true,1274110136166⟩⟩,
        ⟨⟨false,123715316922⟩,⟨false,124060549735⟩⟩,
        ⟨⟨true,12498903999⟩,⟨true,12453804314⟩⟩, ⟨⟨false,1283989028⟩,⟨false,1289698180⟩⟩,
        ⟨⟨true,135381683⟩,⟨true,134671418⟩⟩, ⟨⟨false,14310141⟩,⟨false,14397756⟩⟩,
        ⟨⟨true,1547144⟩,⟨true,1536192⟩⟩, ⟨⟨false,166182⟩,⟨false,167785⟩⟩,
        ⟨⟨true,18478⟩,⟨true,17989⟩⟩, ⟨⟨false,1843⟩,⟨false,2206⟩⟩, ⟨⟨true,427⟩,⟨true,83⟩⟩], [
        ⟨⟨false,14005186066359⟩,⟨false,14019203353331⟩⟩,
        ⟨⟨true,1282834019428⟩,⟨true,1280363588963⟩⟩,
        ⟨⟨false,124360088487⟩,⟨false,124706214675⟩⟩,
        ⟨⟨true,12566685888⟩,⟨true,12521434808⟩⟩, ⟨⟨false,1291175789⟩,⟨false,1296907152⟩⟩,
        ⟨⟨true,136156325⟩,⟨true,135443005⟩⟩, ⟨⟨false,14393684⟩,⟨false,14481686⟩⟩,
        ⟨⟨true,1556301⟩,⟨true,1545293⟩⟩, ⟨⟨false,167178⟩,⟨false,168788⟩⟩,
        ⟨⟨true,18588⟩,⟨true,18095⟩⟩, ⟨⟨false,1856⟩,⟨false,2221⟩⟩, ⟨⟨true,430⟩,⟨true,83⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14185405542070⟩,⟨false,14199453112822⟩⟩, [
        ⟨⟨false,14123279183269⟩,⟨false,14137350238602⟩⟩,
        ⟨⟨true,1278271432553⟩,⟨true,1275793592725⟩⟩,
        ⟨⟨false,123734291989⟩,⟨false,124079751531⟩⟩,
        ⟨⟨true,12499143609⟩,⟨true,12454039708⟩⟩, ⟨⟨false,1283992096⟩,⟨false,1289701359⟩⟩,
        ⟨⟨true,135381753⟩,⟨true,134671439⟩⟩, ⟨⟨false,14310125⟩,⟨false,14397788⟩⟩,
        ⟨⟨true,1547176⟩,⟨true,1536176⟩⟩, ⟨⟨false,166166⟩,⟨false,167817⟩⟩,
        ⟨⟨true,18510⟩,⟨true,17973⟩⟩, ⟨⟨false,1827⟩,⟨false,2238⟩⟩, ⟨⟨true,459⟩,⟨true,67⟩⟩], [
        ⟨⟨false,14185405542070⟩,⟨false,14199453112822⟩⟩,
        ⟨⟨true,1284528255974⟩,⟨true,1282047164275⟩⟩,
        ⟨⟨false,124379065110⟩,⟨false,124725418037⟩⟩,
        ⟨⟨true,12566925519⟩,⟨true,12521670224⟩⟩, ⟨⟨false,1291178857⟩,⟨false,1296910331⟩⟩,
        ⟨⟨true,136156395⟩,⟨true,135443026⟩⟩, ⟨⟨false,14393668⟩,⟨false,14481718⟩⟩,
        ⟨⟨true,1556333⟩,⟨true,1545277⟩⟩, ⟨⟨false,167162⟩,⟨false,168820⟩⟩,
        ⟨⟨true,18620⟩,⟨true,18079⟩⟩, ⟨⟨false,1840⟩,⟨false,2253⟩⟩, ⟨⟨true,462⟩,⟨true,67⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14292287597502⟩,⟨false,14306352129252⟩⟩, [
        ⟨⟨false,14230158612892⟩,⟨false,14244246656468⟩⟩,
        ⟨⟨true,1277683466887⟩,⟨true,1275199506732⟩⟩,
        ⟨⟨false,123739478540⟩,⟨false,124085013498⟩⟩,
        ⟨⟨true,12499092089⟩,⟨true,12453987083⟩⟩, ⟨⟨false,1283992628⟩,⟨false,1289701949⟩⟩,
        ⟨⟨true,135381766⟩,⟨true,134671404⟩⟩, ⟨⟨false,14310109⟩,⟨false,14397820⟩⟩,
        ⟨⟨true,1547193⟩,⟨true,1536145⟩⟩, ⟨⟨false,166150⟩,⟨false,167849⟩⟩,
        ⟨⟨true,18527⟩,⟨true,17942⟩⟩, ⟨⟨false,1811⟩,⟨false,2270⟩⟩, ⟨⟨true,476⟩,⟨true,36⟩⟩], [
        ⟨⟨false,14292287597502⟩,⟨false,14306352129252⟩⟩,
        ⟨⟨true,1283940264151⟩,⟨true,1281453052366⟩⟩,
        ⟨⟨false,124384251938⟩,⟨false,124730680286⟩⟩,
        ⟨⟨true,12566873995⟩,⟨true,12521617597⟩⟩, ⟨⟨false,1291179389⟩,⟨false,1296910921⟩⟩,
        ⟨⟨true,136156408⟩,⟨true,135442991⟩⟩, ⟨⟨false,14393652⟩,⟨false,14481750⟩⟩,
        ⟨⟨true,1556350⟩,⟨true,1545246⟩⟩, ⟨⟨false,167146⟩,⟨false,168852⟩⟩,
        ⟨⟨true,18637⟩,⟨true,18048⟩⟩, ⟨⟨false,1824⟩,⟨false,2285⟩⟩, ⟨⟨true,479⟩,⟨true,36⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14355115731317⟩,⟨false,14369200185104⟩⟩, [
        ⟨⟨false,14292972913419⟩,⟨false,14307080949452⟩⟩,
        ⟨⟨true,1276396886223⟩,⟨true,1273908883727⟩⟩,
        ⟨⟨false,123766993867⟩,⟨false,124112683434⟩⟩,
        ⟨⟨true,12498480081⟩,⟨true,12453369970⟩⟩, ⟨⟨false,1284006702⟩,⟨false,1289716214⟩⟩,
        ⟨⟨true,135381457⟩,⟨true,134671041⟩⟩, ⟨⟨false,14310096⟩,⟨false,14397855⟩⟩,
        ⟨⟨true,1547209⟩,⟨true,1536113⟩⟩, ⟨⟨false,166134⟩,⟨false,167881⟩⟩,
        ⟨⟨true,18543⟩,⟨true,17910⟩⟩, ⟨⟨false,1795⟩,⟨false,2302⟩⟩, ⟨⟨true,492⟩,⟨true,4⟩⟩], [
        ⟨⟨false,14355115731317⟩,⟨false,14369200185104⟩⟩,
        ⟨⟨true,1282653375755⟩,⟨true,1280162122446⟩⟩,
        ⟨⟨false,124411774350⟩,⟨false,124758357310⟩⟩,
        ⟨⟨true,12566261820⟩,⟨true,12521000313⟩⟩, ⟨⟨false,1291193467⟩,⟨false,1296925190⟩⟩,
        ⟨⟨true,136156099⟩,⟨true,135442628⟩⟩, ⟨⟨false,14393639⟩,⟨false,14481785⟩⟩,
        ⟨⟨true,1556366⟩,⟨true,1545214⟩⟩, ⟨⟨false,167130⟩,⟨false,168884⟩⟩,
        ⟨⟨true,18653⟩,⟨true,18016⟩⟩, ⟨⟨false,1808⟩,⟨false,2317⟩⟩, ⟨⟨true,495⟩,⟨true,4⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14391724510437⟩,⟨false,14405826537948⟩⟩, [
        ⟨⟨false,14329558151418⟩,⟨false,14343683832516⟩⟩,
        ⟨⟨true,1275096467769⟩,⟨true,1272605678162⟩⟩,
        ⟨⟨false,123813898763⟩,⟨false,124159768442⟩⟩,
        ⟨⟨true,12496763715⟩,⟨true,12451644268⟩⟩, ⟨⟨false,1284070363⟩,⟨false,1289780363⟩⟩,
        ⟨⟨true,135379086⟩,⟨true,134668602⟩⟩, ⟨⟨false,14310163⟩,⟨false,14397970⟩⟩,
        ⟨⟨true,1547225⟩,⟨true,1536081⟩⟩, ⟨⟨false,166118⟩,⟨false,167913⟩⟩,
        ⟨⟨true,18559⟩,⟨true,17878⟩⟩, ⟨⟨false,1779⟩,⟨false,2334⟩⟩, ⟨⟨true,508⟩,⟨false,28⟩⟩], [
        ⟨⟨false,14391724510437⟩,⟨false,14405826537948⟩⟩,
        ⟨⟨true,1281352095942⟩,⟨true,1278858056606⟩⟩,
        ⟨⟨false,124458711205⟩,⟨false,124805474285⟩⟩,
        ⟨⟨true,12564544253⟩,⟨true,12519273409⟩⟩, ⟨⟨false,1291257170⟩,⟨false,1296989387⟩⟩,
        ⟨⟨true,136153727⟩,⟨true,135440187⟩⟩, ⟨⟨false,14393706⟩,⟨false,14481900⟩⟩,
        ⟨⟨true,1556382⟩,⟨true,1545182⟩⟩, ⟨⟨false,167114⟩,⟨false,168916⟩⟩,
        ⟨⟨true,18669⟩,⟨true,17984⟩⟩, ⟨⟨false,1792⟩,⟨false,2349⟩⟩, ⟨⟨true,511⟩,⟨false,28⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14412869041236⟩,⟨false,14426984760916⟩⟩, [
        ⟨⟨false,14350675267801⟩,⟨false,14364814696294⟩⟩,
        ⟨⟨true,1274026075399⟩,⟨true,1271533321105⟩⟩,
        ⟨⟨false,123868549988⟩,⟨false,124214591462⟩⟩,
        ⟨⟨true,12493952935⟩,⟨true,12448821127⟩⟩, ⟨⟨false,1284215950⟩,⟨false,1289926806⟩⟩,
        ⟨⟨true,135371513⟩,⟨true,134660930⟩⟩, ⟨⟨false,14310537⟩,⟨false,14398398⟩⟩,
        ⟨⟨true,1547228⟩,⟨true,1536036⟩⟩, ⟨⟨false,166102⟩,⟨false,167945⟩⟩,
        ⟨⟨true,18575⟩,⟨true,17846⟩⟩, ⟨⟨false,1763⟩,⟨false,2366⟩⟩, ⟨⟨true,524⟩,⟨false,60⟩⟩], [
        ⟨⟨false,14412869041236⟩,⟨false,14426984760916⟩⟩,
        ⟨⟨true,1280280293671⟩,⟨true,1277784290593⟩⟩,
        ⟨⟨false,124513435466⟩,⟨false,124860370378⟩⟩,
        ⟨⟨true,12561729661⟩,⟨true,12516446448⟩⟩, ⟨⟨false,1291402956⟩,⟨false,1297136029⟩⟩,
        ⟨⟨true,136146146⟩,⟨true,135432503⟩⟩, ⟨⟨false,14394080⟩,⟨false,14482328⟩⟩,
        ⟨⟨true,1556385⟩,⟨true,1545137⟩⟩, ⟨⟨false,167098⟩,⟨false,168948⟩⟩,
        ⟨⟨true,18685⟩,⟨true,17952⟩⟩, ⟨⟨false,1776⟩,⟨false,2381⟩⟩, ⟨⟨true,527⟩,⟨false,60⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14424974815712⟩,⟨false,14439100457550⟩⟩, [
        ⟨⟨false,14362754605953⟩,⟨false,14376903992677⟩⟩,
        ⟨⟨true,1273229913087⟩,⟨true,1270735744138⟩⟩,
        ⟨⟨false,123921253395⟩,⟨false,124267443916⟩⟩,
        ⟨⟨true,12490448846⟩,⟨true,12445303436⟩⟩, ⟨⟨false,1284449930⟩,⟨false,1290161964⟩⟩,
        ⟨⟨true,135355843⟩,⟨true,134645121⟩⟩, ⟨⟨false,14311571⟩,⟨false,14399485⟩⟩,
        ⟨⟨true,1547181⟩,⟨true,1535941⟩⟩, ⟨⟨false,166086⟩,⟨false,167977⟩⟩,
        ⟨⟨true,18591⟩,⟨true,17814⟩⟩, ⟨⟨false,1747⟩,⟨false,2398⟩⟩, ⟨⟨true,540⟩,⟨false,92⟩⟩], [
        ⟨⟨false,14424974815712⟩,⟨false,14439100457550⟩⟩,
        ⟨⟨true,1279482373643⟩,⟨true,1276984956524⟩⟩,
        ⟨⟨false,124566256244⟩,⟨false,124913340297⟩⟩,
        ⟨⟨true,12558217701⟩,⟨true,12512920870⟩⟩, ⟨⟨false,1291637467⟩,⟨false,1297371720⟩⟩,
        ⟨⟨true,136130440⟩,⟨true,135416660⟩⟩, ⟨⟨false,14395115⟩,⟨false,14483418⟩⟩,
        ⟨⟨true,1556338⟩,⟨true,1545042⟩⟩, ⟨⟨false,167082⟩,⟨false,168980⟩⟩,
        ⟨⟨true,18701⟩,⟨true,17920⟩⟩, ⟨⟨false,1760⟩,⟨false,2413⟩⟩, ⟨⟨true,543⟩,⟨false,92⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14431845006919⟩,⟨false,14445977493207⟩⟩, [
        ⟨⟨false,14369602072157⟩,⟨false,14383758323374⟩⟩,
        ⟨⟨true,1272673812466⟩,⟨true,1270178629945⟩⟩,
        ⟨⟨false,123966546416⟩,⟨false,124312858832⟩⟩,
        ⟨⟨true,12486749152⟩,⟨true,12441590385⟩⟩, ⟨⟨false,1284753006⟩,⟨false,1290466432⟩⟩,
        ⟨⟨true,135330966⟩,⟨true,134620063⟩⟩, ⟨⟨false,14313599⟩,⟨false,14401572⟩⟩,
        ⟨⟨true,1547036⟩,⟨true,1535747⟩⟩, ⟨⟨false,166075⟩,⟨false,168014⟩⟩,
        ⟨⟨true,18607⟩,⟨true,17782⟩⟩, ⟨⟨false,1731⟩,⟨false,2430⟩⟩, ⟨⟨true,556⟩,⟨false,124⟩⟩], [
        ⟨⟨false,14431845006919⟩,⟨false,14445977493207⟩⟩,
        ⟨⟨true,1278924416691⟩,⟨true,1276425986045⟩⟩,
        ⟨⟨false,124611701337⟩,⟨false,124958907429⟩⟩,
        ⟨⟨true,12554505514⟩,⟨true,12509195300⟩⟩, ⟨⟨false,1291941574⟩,⟨false,1297677220⟩⟩,
        ⟨⟨true,136105477⟩,⟨true,135391514⟩⟩, ⟨⟨false,14397148⟩,⟨false,14485515⟩⟩,
        ⟨⟨true,1556192⟩,⟨true,1544847⟩⟩, ⟨⟨false,167071⟩,⟨false,169017⟩⟩,
        ⟨⟨true,18717⟩,⟨true,17888⟩⟩, ⟨⟨false,1744⟩,⟨false,2445⟩⟩, ⟨⟨true,559⟩,⟨false,124⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14435709804794⟩,⟨false,14449846841697⟩⟩, [
        ⟨⟨false,14373448816557⟩,⟨false,14387609627311⟩⟩,
        ⟨⟨true,1272302245535⟩,⟨true,1269806350529⟩⟩,
        ⟨⟨false,124002511428⟩,⟨false,124348919787⟩⟩,
        ⟨⟨true,12483260846⟩,⟨true,12438089916⟩⟩, ⟨⟨false,1285092036⟩,⟨false,1290806945⟩⟩,
        ⟨⟨true,135297969⟩,⟨true,134586851⟩⟩, ⟨⟨false,14316797⟩,⟨false,14404839⟩⟩,
        ⟨⟨true,1546745⟩,⟨true,1535405⟩⟩, ⟨⟨false,166082⟩,⟨false,168069⟩⟩,
        ⟨⟨true,18623⟩,⟨true,17750⟩⟩, ⟨⟨false,1715⟩,⟨false,2462⟩⟩, ⟨⟨true,572⟩,⟨false,156⟩⟩], [
        ⟨⟨false,14435709804794⟩,⟨false,14449846841697⟩⟩,
        ⟨⟨true,1278551098659⟩,⟨true,1276051955060⟩⟩,
        ⟨⟨false,124647836550⟩,⟨false,124995138765⟩⟩,
        ⟨⟨true,12551000628⟩,⟨true,12505678223⟩⟩, ⟨⟨false,1292282224⟩,⟨false,1298019358⟩⟩,
        ⟨⟨true,136072320⟩,⟨true,135358141⟩⟩, ⟨⟨false,14400363⟩,⟨false,14488796⟩⟩,
        ⟨⟨true,1555898⟩,⟨true,1544505⟩⟩, ⟨⟨false,167078⟩,⟨false,169072⟩⟩,
        ⟨⟨true,18733⟩,⟨true,17856⟩⟩, ⟨⟨false,1728⟩,⟨false,2477⟩⟩, ⟨⟨true,575⟩,⟨false,156⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14437864900008⟩,⟨false,14452004874778⟩⟩, [
        ⟨⟨false,14375590384722⟩,⟨false,14389754135496⟩⟩,
        ⟨⟨true,1272062282408⟩,⟨true,1269565897357⟩⟩,
        ⟨⟨false,124029441167⟩,⟨false,124375922902⟩⟩,
        ⟨⟨true,12480233997⟩,⟨true,12435052624⟩⟩, ⟨⟨false,1285432764⟩,⟨false,1291149131⟩⟩,
        ⟨⟨true,135259570⟩,⟨true,134548219⟩⟩, ⟨⟨false,14321111⟩,⟨false,14409226⟩⟩,
        ⟨⟨true,1546278⟩,⟨true,1534887⟩⟩, ⟨⟨false,166113⟩,⟨false,168149⟩⟩,
        ⟨⟨true,18639⟩,⟨true,17718⟩⟩, ⟨⟨false,1699⟩,⟨false,2494⟩⟩, ⟨⟨true,588⟩,⟨false,188⟩⟩], [
        ⟨⟨false,14437864900008⟩,⟨false,14452004874778⟩⟩,
        ⟨⟨true,1278309615077⟩,⟨true,1275809980625⟩⟩,
        ⟨⟨false,124674937456⟩,⟨false,125022313260⟩⟩,
        ⟨⟨true,12547954479⟩,⟨true,12502621595⟩⟩, ⟨⟨false,1292625130⟩,⟨false,1298363729⟩⟩,
        ⟨⟨true,136033677⟩,⟨true,135319263⟩⟩, ⟨⟨false,14404706⟩,⟨false,14493211⟩⟩,
        ⟨⟨true,1555428⟩,⟨true,1543984⟩⟩, ⟨⟨false,167109⟩,⟨false,169153⟩⟩,
        ⟨⟨true,18749⟩,⟨true,17824⟩⟩, ⟨⟨false,1712⟩,⟨false,2509⟩⟩, ⟨⟨true,591⟩,⟨false,188⟩⟩,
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
        (hz : (⟨⟨true,245426702628⟩,⟨true,235609634523⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,245426702628⟩,⟨true,235609634523⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z43B1
