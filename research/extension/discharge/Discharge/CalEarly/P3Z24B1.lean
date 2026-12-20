import Discharge.CalEarly.P3Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z24B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z24D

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

private def midA : Iv := ⟨⟨false,22434348693946⟩,⟨false,22436387568244⟩⟩
private def halfA : Iv := ⟨⟨false,4007338342613⟩,⟨false,4007401656790⟩⟩
private def midB : Iv := ⟨⟨false,30606871132488⟩,⟨false,30607922226725⟩⟩
private def halfB : Iv := ⟨⟨false,4164133001691⟩,⟨false,4165184095928⟩⟩
private def midDiff : Iv := ⟨⟨true,8172522438544⟩,⟨true,8171534658478⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134243719876⟩,⟨true,4134191440213⟩⟩,
    ⟨⟨false,131935017259⟩,⟨false,131935944019⟩⟩, ⟨⟨false,1168585019⟩,⟨false,1168675907⟩⟩,
    ⟨⟨true,13627307⟩,⟨true,13627177⟩⟩, ⟨⟨true,1037196⟩,⟨true,1037104⟩⟩,
    ⟨⟨false,10983⟩,⟨false,10988⟩⟩, ⟨⟨false,1338⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134188979110⟩,⟨false,4134246216912⟩⟩,
    ⟨⟨false,132502429326⟩,⟨false,132538447626⟩⟩, ⟨⟨false,1468548957⟩,⟨false,1469220451⟩⟩,
    ⟨⟨true,12667693⟩,⟨true,12654952⟩⟩, ⟨⟨true,1331165⟩,⟨true,1329886⟩⟩,
    ⟨⟨false,5878⟩,⟨false,5901⟩⟩, ⟨⟨false,2066⟩,⟨false,2074⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1775765084360⟩,⟨false,1776346516221⟩⟩, [
        ⟨⟨false,1764627721428⟩,⟨false,1765214398500⟩⟩,
        ⟨⟨true,197880452417⟩,⟨true,197724011719⟩⟩,
        ⟨⟨false,22185168241⟩,⟨false,22213124819⟩⟩, ⟨⟨true,2496967426⟩,⟨true,2492631767⟩⟩,
        ⟨⟨false,280439876⟩,⟨false,281065008⟩⟩, ⟨⟨true,31679977⟩,⟨true,31593722⟩⟩,
        ⟨⟨false,3563955⟩,⟨false,3575534⟩⟩, ⟨⟨true,404090⟩,⟨true,402545⟩⟩,
        ⟨⟨false,45513⟩,⟨false,45742⟩⟩, ⟨⟨true,5203⟩,⟨true,5131⟩⟩,
        ⟨⟨false,557⟩,⟨false,613⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1775765084360⟩,⟨false,1776346516221⟩⟩,
        ⟨⟨true,199131820231⟩,⟨true,198975368746⟩⟩,
        ⟨⟨false,22325956485⟩,⟨false,22353983219⟩⟩, ⟨⟨true,2512844280⟩,⟨true,2508492785⟩⟩,
        ⟨⟨false,282229112⟩,⟨false,282856945⟩⟩, ⟨⟨true,31882488⟩,⟨true,31795819⟩⟩,
        ⟨⟨false,3586811⟩,⟨false,3598454⟩⟩, ⟨⟨true,406686⟩,⟨true,405132⟩⟩,
        ⟨⟨false,45807⟩,⟨false,46033⟩⟩, ⟨⟨true,5236⟩,⟨true,5165⟩⟩,
        ⟨⟨false,564⟩,⟨false,617⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3073650627747⟩,⟨false,3074607782571⟩⟩, [
        ⟨⟨false,3056337023983⟩,⟨false,3057303260736⟩⟩,
        ⟨⟨true,323970667418⟩,⟨true,323710871348⟩⟩,
        ⟨⟨false,34495812874⟩,⟨false,34540514706⟩⟩, ⟨⟨true,3704373774⟩,⟨true,3697732075⟩⟩,
        ⟨⟨false,398619500⟩,⟨false,399537802⟩⟩, ⟨⟨true,43325417⟩,⟨true,43203588⟩⟩,
        ⟨⟨false,4706465⟩,⟨false,4722253⟩⟩, ⟨⟨true,517214⟩,⟨true,515154⟩⟩,
        ⟨⟨false,56613⟩,⟨false,56937⟩⟩, ⟨⟨true,6333⟩,⟨true,6205⟩⟩,
        ⟨⟨false,642⟩,⟨false,749⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3073650627747⟩,⟨false,3074607782571⟩⟩,
        ⟨⟨true,325826597212⟩,⟨true,325566830891⟩⟩,
        ⟨⟨false,34695892666⟩,⟨false,34740694319⟩⟩, ⟨⟨true,3726081728⟩,⟨true,3719417895⟩⟩,
        ⟨⟨false,400981959⟩,⟨false,401903922⟩⟩, ⟨⟨true,43584565⟩,⟨true,43462191⟩⟩,
        ⟨⟨false,4734901⟩,⟨false,4750768⟩⟩, ⟨⟨true,520364⟩,⟨true,518296⟩⟩,
        ⟨⟨false,56961⟩,⟨false,57285⟩⟩, ⟨⟨true,6373⟩,⟨true,6247⟩⟩,
        ⟨⟨false,649⟩,⟨false,753⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4014421991547⟩,⟨false,4015615842319⟩⟩, [
        ⟨⟨false,3993865152649⟩,⟨false,3995070714692⟩⟩,
        ⟨⟨true,401808481679⟩,⟨true,401480714933⟩⟩,
        ⟨⟨false,40963472215⟩,⟨false,41017945666⟩⟩, ⟨⟨true,4244775499⟩,⟨true,4236965807⟩⟩,
        ⟨⟨false,443689013⟩,⟨false,444735321⟩⟩, ⟨⟨true,47114878⟩,⟨true,46979680⟩⟩,
        ⟨⟨false,5023578⟩,⟨false,5040743⟩⟩, ⟨⟨true,544057⟩,⟨true,541835⟩⟩,
        ⟨⟨false,58842⟩,⟨false,59224⟩⟩, ⟨⟨true,6548⟩,⟨true,6369⟩⟩,
        ⟨⟨false,634⟩,⟨false,789⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4014421991547⟩,⟨false,4015615842319⟩⟩,
        ⟨⟨true,403934772847⟩,⟨true,403607077391⟩⟩,
        ⟨⟨false,41186152631⟩,⟨false,41240737682⟩⟩, ⟨⟨true,4268379336⟩,⟨true,4260545214⟩⟩,
        ⟨⟨false,446210500⟩,⟨false,447260781⟩⟩, ⟨⟨true,47387444⟩,⟨true,47251668⟩⟩,
        ⟨⟨false,5053144⟩,⟨false,5070395⟩⟩, ⟨⟨true,547302⟩,⟨true,545071⟩⟩,
        ⟨⟨false,59197⟩,⟨false,59582⟩⟩, ⟨⟨true,6590⟩,⟨true,6413⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4690705185436⟩,⟨false,4692043594147⟩⟩, [
        ⟨⟨false,4668564557824⟩,⟨false,4669916364402⟩⟩,
        ⟨⟨true,447935018402⟩,⟨true,447562625856⟩⟩,
        ⟨⟨false,44122841929⟩,⟨false,44182831615⟩⟩, ⟨⟨true,4462744843⟩,⟨true,4454380771⟩⟩,
        ⟨⟨false,458705211⟩,⟨false,459802299⟩⟩, ⟨⟨true,48160110⟩,⟨true,48020470⟩⟩,
        ⟨⟨false,5095950⟩,⟨false,5113517⟩⟩, ⟨⟨true,549161⟩,⟨true,546863⟩⟩,
        ⟨⟨false,59170⟩,⟨false,59604⟩⟩, ⟨⟨true,6597⟩,⟨true,6370⟩⟩,
        ⟨⟨false,618⟩,⟨false,821⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4690705185436⟩,⟨false,4692043594147⟩⟩,
        ⟨⟨true,450170272071⟩,⟨true,449797978799⟩⟩,
        ⟨⟨false,44353050037⟩,⟨false,44413155667⟩⟩, ⟨⟨true,4486871197⟩,⟨true,4478481942⟩⟩,
        ⟨⟨false,461262984⟩,⟨false,462364136⟩⟩, ⟨⟨true,48435219⟩,⟨true,48294990⟩⟩,
        ⟨⟨false,5125695⟩,⟨false,5143348⟩⟩, ⟨⟨true,552418⟩,⟨true,550114⟩⟩,
        ⟨⟨false,59527⟩,⟨false,59963⟩⟩, ⟨⟨true,6639⟩,⟨true,6414⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5172841574788⟩,⟨false,5174264818358⟩⟩, [
        ⟨⟨false,5150003838849⟩,⟨false,5151441479477⟩⟩,
        ⟨⟨true,473759411289⟩,⟨true,473357698036⟩⟩,
        ⟨⟨false,45513543450⟩,⟨false,45576502258⟩⟩, ⟨⟨true,4538416531⟩,⟨true,4529813054⟩⟩,
        ⟨⟨false,462820629⟩,⟨false,463935248⟩⟩, ⟨⟨true,48387129⟩,⟨true,48246244⟩⟩,
        ⟨⟨false,5108388⟩,⟨false,5126070⟩⟩, ⟨⟨true,549878⟩,⟨true,547529⟩⟩,
        ⟨⟨false,59184⟩,⟨false,59667⟩⟩, ⟨⟨true,6629⟩,⟨true,6354⟩⟩,
        ⟨⟨false,602⟩,⟨false,853⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5172841574788⟩,⟨false,5174264818358⟩⟩,
        ⟨⟨true,476032461975⟩,⟨true,475630862503⟩⟩,
        ⟨⟨false,45745814480⟩,⟨false,45808890687⟩⟩, ⟨⟨true,4562656273⟩,⟨true,4554027407⟩⟩,
        ⟨⟨false,465384644⟩,⟨false,466503347⟩⟩, ⟨⟨true,48662586⟩,⟨true,48521110⟩⟩,
        ⟨⟨false,5138153⟩,⟨false,5155918⟩⟩, ⟨⟨true,553138⟩,⟨true,550782⟩⟩,
        ⟨⟨false,59541⟩,⟨false,60026⟩⟩, ⟨⟨true,6671⟩,⟨true,6398⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5513726689285⟩,⟨false,5515197045010⟩⟩, [
        ⟨⟨false,5490628874100⟩,⟨false,5492114156693⟩⟩,
        ⟨⟨true,486991564872⟩,⟨true,486570509867⟩⟩,
        ⟨⟨false,46032224356⟩,⟨false,46096664329⟩⟩, ⟨⟨true,4559099375⟩,⟨true,4550407005⟩⟩,
        ⟨⟨false,463647061⟩,⟨false,464766541⟩⟩, ⟨⟨true,48420888⟩,⟨true,48279725⟩⟩,
        ⟨⟨false,5109734⟩,⟨false,5127476⟩⟩, ⟨⟨true,549958⟩,⟨true,547560⟩⟩,
        ⟨⟨false,59168⟩,⟨false,59699⟩⟩, ⟨⟨true,6661⟩,⟨true,6338⟩⟩,
        ⟨⟨false,586⟩,⟨false,885⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5513726689285⟩,⟨false,5515197045010⟩⟩,
        ⟨⟨true,489274936141⟩,⟨true,488854000521⟩⟩,
        ⟨⟨false,46264909776⟩,⟨false,46329467573⟩⟩, ⟨⟨true,4583355956⟩,⟨true,4574638151⟩⟩,
        ⟨⟨false,466211764⟩,⟨false,467335330⟩⟩, ⟨⟨true,48696375⟩,⟨true,48554620⟩⟩,
        ⟨⟨false,5139502⟩,⟨false,5157326⟩⟩, ⟨⟨true,553218⟩,⟨true,550813⟩⟩,
        ⟨⟨false,59525⟩,⟨false,60058⟩⟩, ⟨⟨true,6703⟩,⟨true,6382⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5752751494176⟩,⟨false,5754245872224⟩⟩, [
        ⟨⟨false,5729582779647⟩,⟨false,5731092314970⟩⟩,
        ⟨⟨true,492723262700⟩,⟨true,492289354283⟩⟩,
        ⟨⟨false,46173450100⟩,⟨false,46238528312⟩⟩, ⟨⟨true,4562710301⟩,⟨true,4553993108⟩⟩,
        ⟨⟨false,463740327⟩,⟨false,464860723⟩⟩, ⟨⟨true,48423416⟩,⟨true,48282181⟩⟩,
        ⟨⟨false,5109777⟩,⟨false,5127567⟩⟩, ⟨⟨true,549990⟩,⟨true,547544⟩⟩,
        ⟨⟨false,59152⟩,⟨false,59731⟩⟩, ⟨⟨true,6693⟩,⟨true,6322⟩⟩,
        ⟨⟨false,570⟩,⟨false,917⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5752751494176⟩,⟨false,5754245872224⟩⟩,
        ⟨⟨true,495008432904⟩,⟨true,494574645127⟩⟩,
        ⟨⟨false,46406182345⟩,⟨false,46471378474⟩⟩, ⟨⟨true,4586968133⟩,⟨true,4578225497⟩⟩,
        ⟨⟨false,466305065⟩,⟨false,467429550⟩⟩, ⟨⟨true,48698904⟩,⟨true,48557076⟩⟩,
        ⟨⟨false,5139545⟩,⟨false,5157417⟩⟩, ⟨⟨true,553250⟩,⟨true,550797⟩⟩,
        ⟨⟨false,59509⟩,⟨false,60090⟩⟩, ⟨⟨true,6735⟩,⟨true,6366⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5918968217192⟩,⟨false,5920473040978⟩⟩, [
        ⟨⟨false,5895791157409⟩,⟨false,5897311192767⟩⟩,
        ⟨⟨true,494229159681⟩,⟨true,493786620157⟩⟩,
        ⟨⟨false,46189995448⟩,⟨false,46255254108⟩⟩, ⟨⟨true,4562916017⟩,⟨true,4554195495⟩⟩,
        ⟨⟨false,463742933⟩,⟨false,464863422⟩⟩, ⟨⟨true,48423479⟩,⟨true,48282196⟩⟩,
        ⟨⟨false,5109761⟩,⟨false,5127599⟩⟩, ⟨⟨true,550022⟩,⟨true,547528⟩⟩,
        ⟨⟨false,59136⟩,⟨false,59763⟩⟩, ⟨⟨true,6725⟩,⟨true,6306⟩⟩,
        ⟨⟨false,554⟩,⟨false,949⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5918968217192⟩,⟨false,5920473040978⟩⟩,
        ⟨⟨true,496514431919⟩,⟨true,496072013022⟩⟩,
        ⟨⟨false,46422729016⟩,⟨false,46488105600⟩⟩, ⟨⟨true,4587173869⟩,⟨true,4578427902⟩⟩,
        ⟨⟨false,466307671⟩,⟨false,467432249⟩⟩, ⟨⟨true,48698967⟩,⟨true,48557091⟩⟩,
        ⟨⟨false,5139529⟩,⟨false,5157449⟩⟩, ⟨⟨true,553282⟩,⟨true,550781⟩⟩,
        ⟨⟨false,59493⟩,⟨false,60122⟩⟩, ⟨⟨true,6767⟩,⟨true,6350⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6033597395603⟩,⟨false,6035109381231⟩⟩, [
        ⟨⟨false,6010417220175⟩,⟨false,6011944444778⟩⟩,
        ⟨⟨true,493549218208⟩,⟨true,493100796833⟩⟩,
        ⟨⟨false,46196159572⟩,⟨false,46261497446⟩⟩, ⟨⟨true,4562852994⟩,⟨true,4554131271⟩⟩,
        ⟨⟨false,463743604⟩,⟨false,464864156⟩⟩, ⟨⟨true,48423492⟩,⟨true,48282161⟩⟩,
        ⟨⟨false,5109745⟩,⟨false,5127631⟩⟩, ⟨⟨true,550039⟩,⟨true,547497⟩⟩,
        ⟨⟨false,59120⟩,⟨false,59795⟩⟩, ⟨⟨true,6742⟩,⟨true,6275⟩⟩,
        ⟨⟨false,538⟩,⟨false,981⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6033597395603⟩,⟨false,6035109381231⟩⟩,
        ⟨⟨true,495834458496⟩,⟨true,495386158023⟩⟩,
        ⟨⟨false,46428893494⟩,⟨false,46494349289⟩⟩, ⟨⟨true,4587110842⟩,⟨true,4578363672⟩⟩,
        ⟨⟨false,466308342⟩,⟨false,467432983⟩⟩, ⟨⟨true,48698980⟩,⟨true,48557056⟩⟩,
        ⟨⟨false,5139513⟩,⟨false,5157481⟩⟩, ⟨⟨true,553299⟩,⟨true,550750⟩⟩,
        ⟨⟨false,59477⟩,⟨false,60154⟩⟩, ⟨⟨true,6784⟩,⟨true,6319⟩⟩,
        ⟨⟨false,545⟩,⟨false,986⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6111995085108⟩,⟨false,6113515260694⟩⟩, [
        ⟨⟨false,6088796823968⟩,⟨false,6090332316069⟩⟩,
        ⟨⟨true,491904027143⟩,⟨true,491451532234⟩⟩,
        ⟨⟨false,46232167493⟩,⟨false,46297667650⟩⟩, ⟨⟨true,4562034662⟩,⟨true,4553307263⟩⟩,
        ⟨⟨false,463762814⟩,⟨false,464883571⟩⟩, ⟨⟨true,48423050⟩,⟨true,48281668⟩⟩,
        ⟨⟨false,5109735⟩,⟨false,5127669⟩⟩, ⟨⟨true,550055⟩,⟨true,547465⟩⟩,
        ⟨⟨false,59104⟩,⟨false,59827⟩⟩, ⟨⟨true,6758⟩,⟨true,6243⟩⟩,
        ⟨⟨false,522⟩,⟨false,1013⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6111995085108⟩,⟨false,6113515260694⟩⟩,
        ⟨⟨true,494188856271⟩,⟨true,493736483298⟩⟩,
        ⟨⟨false,46464911070⟩,⟨false,46530529151⟩⟩, ⟨⟨true,4586292275⟩,⟨true,4577539429⟩⟩,
        ⟨⟨false,466327556⟩,⟨false,467452405⟩⟩, ⟨⟨true,48698538⟩,⟨true,48556563⟩⟩,
        ⟨⟨false,5139503⟩,⟨false,5157519⟩⟩, ⟨⟨true,553315⟩,⟨true,550718⟩⟩,
        ⟨⟨false,59461⟩,⟨false,60186⟩⟩, ⟨⟨true,6800⟩,⟨true,6287⟩⟩,
        ⟨⟨false,529⟩,⟨false,1018⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6165170158311⟩,⟨false,6166698138174⟩⟩, [
        ⟨⟨false,6141936634118⟩,⟨false,6143480020965⟩⟩,
        ⟨⟨true,489984936439⟩,⟨true,489529582686⟩⟩,
        ⟨⟨false,46302480781⟩,⟨false,46368176304⟩⟩, ⟨⟨true,4559422085⟩,⟨true,4550684034⟩⟩,
        ⟨⟨false,463861174⟩,⟨false,464982513⟩⟩, ⟨⟨true,48419319⟩,⟨true,48277865⟩⟩,
        ⟨⟨false,5109856⟩,⟨false,5127838⟩⟩, ⟨⟨true,550071⟩,⟨true,547433⟩⟩,
        ⟨⟨false,59088⟩,⟨false,59859⟩⟩, ⟨⟨true,6774⟩,⟨true,6211⟩⟩,
        ⟨⟨false,506⟩,⟨false,1045⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6165170158311⟩,⟨false,6166698138174⟩⟩,
        ⟨⟨true,492268455321⟩,⟨true,491813225160⟩⟩,
        ⟨⟨false,46535273707⟩,⟨false,46601087143⟩⟩, ⟨⟨true,4583677820⟩,⟨true,4574914314⟩⟩,
        ⟨⟨false,466425989⟩,⟨false,467551422⟩⟩, ⟨⟨true,48694806⟩,⟨true,48552756⟩⟩,
        ⟨⟨false,5139624⟩,⟨false,5157688⟩⟩, ⟨⟨true,553331⟩,⟨true,550686⟩⟩,
        ⟨⟨false,59445⟩,⟨false,60218⟩⟩, ⟨⟨true,6816⟩,⟨true,6255⟩⟩,
        ⟨⟨false,513⟩,⟨false,1050⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6200939395403⟩,⟨false,6202474149073⟩⟩, [
        ⟨⟨false,6177658398420⟩,⟨false,6179208642794⟩⟩,
        ⟨⟨true,488152302313⟩,⟨true,487694919167⟩⟩,
        ⟨⟨false,46397180650⟩,⟨false,46463070709⟩⟩, ⟨⟨true,4554493271⟩,⟨true,4545740701⟩⟩,
        ⟨⟨false,464119492⟩,⟨false,465241863⟩⟩, ⟨⟨true,48405710⟩,⟨true,48264144⟩⟩,
        ⟨⟨false,5110556⟩,⟨false,5128590⟩⟩, ⟨⟨true,550056⟩,⟨true,547370⟩⟩,
        ⟨⟨false,59072⟩,⟨false,59891⟩⟩, ⟨⟨true,6790⟩,⟨true,6179⟩⟩,
        ⟨⟨false,490⟩,⟨false,1077⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6200939395403⟩,⟨false,6202474149073⟩⟩,
        ⟨⟨true,490433350493⟩,⟨true,489976092856⟩⟩,
        ⟨⟨false,46630103077⟩,⟨false,46696111058⟩⟩, ⟨⟨true,4578742169⟩,⟨true,4569964142⟩⟩,
        ⟨⟨false,466684669⟩,⟨false,467811135⟩⟩, ⟨⟨true,48681177⟩,⟨true,48539014⟩⟩,
        ⟨⟨false,5140325⟩,⟨false,5158442⟩⟩, ⟨⟨true,553316⟩,⟨true,550623⟩⟩,
        ⟨⟨false,59429⟩,⟨false,60250⟩⟩, ⟨⟨true,6832⟩,⟨true,6223⟩⟩,
        ⟨⟨false,497⟩,⟨false,1082⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6224801459370⟩,⟨false,6226341756081⟩⟩, [
        ⟨⟨false,6201467362705⟩,⟨false,6203023218739⟩⟩,
        ⟨⟨true,486567663527⟩,⟨true,486108827386⟩⟩,
        ⟨⟨false,46503103179⟩,⟨false,46569169426⟩⟩, ⟨⟨true,4547382291⟩,⟨true,4538612825⟩⟩,
        ⟨⟨false,464598916⟩,⟨false,465722792⟩⟩, ⟨⟨true,48373272⟩,⟨true,48231536⟩⟩,
        ⟨⟨false,5112738⟩,⟨false,5130831⟩⟩, ⟨⟨true,549929⟩,⟨true,547195⟩⟩,
        ⟨⟨false,59058⟩,⟨false,59925⟩⟩, ⟨⟨true,6806⟩,⟨true,6147⟩⟩,
        ⟨⟨false,474⟩,⟨false,1109⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6224801459370⟩,⟨false,6226341756081⟩⟩,
        ⟨⟨true,488845147014⟩,⟨true,488386438203⟩⟩,
        ⟨⟨false,46736265949⟩,⟨false,46802450160⟩⟩, ⟨⟨true,4571614916⟩,⟨true,4562819977⟩⟩,
        ⟨⟨false,467165200⟩,⟨false,468293174⟩⟩, ⟨⟨true,48648663⟩,⟨true,48506331⟩⟩,
        ⟨⟨false,5142513⟩,⟨false,5160690⟩⟩, ⟨⟨true,553189⟩,⟨true,550448⟩⟩,
        ⟨⟨false,59415⟩,⟨false,60284⟩⟩, ⟨⟨true,6848⟩,⟨true,6191⟩⟩,
        ⟨⟨false,481⟩,⟨false,1114⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6240588585552⟩,⟨false,6242133232026⟩⟩, [
        ⟨⟨false,6217201450014⟩,⟨false,6218761707501⟩⟩,
        ⟨⟨true,485279465196⟩,⟨true,484819574014⟩⟩,
        ⟨⟨false,46608873496⟩,⟨false,46675090735⟩⟩, ⟨⟨true,4538672619⟩,⟨true,4529885539⟩⟩,
        ⟨⟨false,465318176⟩,⟨false,466443942⟩⟩, ⟨⟨true,48313725⟩,⟨true,48171755⟩⟩,
        ⟨⟨false,5117663⟩,⟨false,5135820⟩⟩, ⟨⟨true,549540⟩,⟨true,546757⟩⟩,
        ⟨⟨false,59069⟩,⟨false,59984⟩⟩, ⟨⟨true,6822⟩,⟨true,6115⟩⟩,
        ⟨⟨false,458⟩,⟨false,1141⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6240588585552⟩,⟨false,6242133232026⟩⟩,
        ⟨⟨true,487552581147⟩,⟨true,487092818960⟩⟩,
        ⟨⟨false,46842396947⟩,⟨false,46908732231⟩⟩, ⟨⟨true,4562875370⟩,⟨true,4554062796⟩⟩,
        ⟨⟨false,467886939⟩,⟨false,469016811⟩⟩, ⟨⟨true,48588911⟩,⟨true,48446343⟩⟩,
        ⟨⟨false,5147453⟩,⟨false,5165698⟩⟩, ⟨⟨true,552800⟩,⟨true,550008⟩⟩,
        ⟨⟨false,59426⟩,⟨false,60343⟩⟩, ⟨⟨true,6864⟩,⟨true,6159⟩⟩,
        ⟨⟨false,465⟩,⟨false,1146⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6250947038564⟩,⟨false,6252494990086⟩⟩, [
        ⟨⟨false,6227510883981⟩,⟨false,6229074482843⟩⟩,
        ⟨⟨true,484276852851⟩,⟨true,483816181537⟩⟩,
        ⟨⟨false,46706578835⟩,⟨false,46772920845⟩⟩, ⟨⟨true,4529131516⟩,⟨true,4520327390⟩⟩,
        ⟨⟨false,466251805⟩,⟨false,467379716⟩⟩, ⟨⟨true,48222199⟩,⟨true,48079929⟩⟩,
        ⟨⟨false,5126634⟩,⟨false,5144868⟩⟩, ⟨⟨true,548679⟩,⟨true,545842⟩⟩,
        ⟨⟨false,59132⟩,⟨false,60095⟩⟩, ⟨⟨true,6838⟩,⟨true,6083⟩⟩,
        ⟨⟨false,442⟩,⟨false,1173⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6250947038564⟩,⟨false,6252494990086⟩⟩,
        ⟨⟨true,486545181902⟩,⟨true,486084640803⟩⟩,
        ⟨⟨false,46940570702⟩,⟨false,47007030884⟩⟩, ⟨⟨true,4553288336⟩,⟨true,4544458681⟩⟩,
        ⟨⟨false,468825082⟩,⟨false,469957101⟩⟩, ⟨⟨true,48496942⟩,⟨true,48354075⟩⟩,
        ⟨⟨false,5156469⟩,⟨false,5174791⟩⟩, ⟨⟨true,551932⟩,⟨true,549090⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60455⟩⟩, ⟨⟨true,6880⟩,⟨true,6127⟩⟩,
        ⟨⟨false,449⟩,⟨false,1178⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6257687404342⟩,⟨false,6259237802086⟩⟩, [
        ⟨⟨false,6234208482070⟩,⟨false,6235774551012⟩⟩,
        ⟨⟨true,483522082752⟩,⟨true,483060837060⟩⟩,
        ⟨⟨false,46791766787⟩,⟨false,46858209110⟩⟩, ⟨⟨true,4519501896⟩,⟨true,4510682125⟩⟩,
        ⟨⟨false,467342011⟩,⟨false,468472204⟩⟩, ⟨⟨true,48098599⟩,⟨true,47955976⟩⟩,
        ⟨⟨false,5140650⟩,⟨false,5158972⟩⟩, ⟨⟨true,547106⟩,⟨true,544217⟩⟩,
        ⟨⟨false,59290⟩,⟨false,60302⟩⟩, ⟨⟨true,6841⟩,⟨true,6038⟩⟩,
        ⟨⟨false,426⟩,⟨false,1205⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6257687404342⟩,⟨false,6259237802086⟩⟩,
        ⟨⟨true,485785577231⟩,⟨true,485324462450⟩⟩,
        ⟨⟨false,47026305999⟩,⟨false,47092866674⟩⟩, ⟨⟨true,4543596651⟩,⟨true,4534751307⟩⟩,
        ⟨⟨false,469922339⟩,⟨false,471056648⟩⟩, ⟨⟨true,48372539⟩,⟨true,48229322⟩⟩,
        ⟨⟨false,5170578⟩,⟨false,5188986⟩⟩, ⟨⟨true,550350⟩,⟨true,547451⟩⟩,
        ⟨⟨false,59650⟩,⟨false,60664⟩⟩, ⟨⟨true,6883⟩,⟨true,6082⟩⟩,
        ⟨⟨false,433⟩,⟨false,1210⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5612666689574⟩,⟨false,5619442769496⟩⟩, [
        ⟨⟨false,5577191093640⟩,⟨false,5583973685403⟩⟩,
        ⟨⟨true,628417384997⟩,⟨true,627163433674⟩⟩,
        ⟨⟨false,70620385128⟩,⟨false,70817644421⟩⟩, ⟨⟨true,7991299381⟩,⟨true,7962651669⟩⟩,
        ⟨⟨false,898994273⟩,⟨false,902961638⟩⟩, ⟨⟨true,102162086⟩,⟨true,101629583⟩⟩,
        ⟨⟨false,11503730⟩,⟨false,11573670⟩⟩, ⟨⟨true,1312830⟩,⟨true,1303764⟩⟩,
        ⟨⟨false,147930⟩,⟨false,149116⟩⟩, ⟨⟨true,16974⟩,⟨true,16791⟩⟩,
        ⟨⟨false,1887⟩,⟨false,1956⟩⟩, ⟨⟨true,248⟩,⟨true,191⟩⟩], [
        ⟨⟨false,5612666689574⟩,⟨false,5619442769496⟩⟩,
        ⟨⟨true,632419869947⟩,⟨true,631163441547⟩⟩,
        ⟨⟨false,71071995171⟩,⟨false,71269901441⟩⟩, ⟨⟨true,8042468666⟩,⟨true,8013705741⟩⟩,
        ⟨⟨false,904773279⟩,⟨false,908758509⟩⟩, ⟨⟨true,102819640⟩,⟨true,102284554⟩⟩,
        ⟨⟨false,11578052⟩,⟨false,11648352⟩⟩, ⟨⟨true,1321324⟩,⟨true,1312208⟩⟩,
        ⟨⟨false,148887⟩,⟨false,150085⟩⟩, ⟨⟨true,17084⟩,⟨true,16900⟩⟩,
        ⟨⟨false,1899⟩,⟨false,1968⟩⟩, ⟨⟨true,249⟩,⟨true,192⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9141655549558⟩,⟨false,9152168176150⟩⟩, [
        ⟨⟨false,9089218544665⟩,⟨false,9099745226560⟩⟩,
        ⟨⟨true,973237094792⟩,⟨true,971321883580⟩⟩,
        ⟨⟨false,104406395333⟩,⟨false,104697930937⟩⟩,
        ⟨⟨true,11326147199⟩,⟨true,11285294455⟩⟩, ⟨⟨false,1226325567⟩,⟨false,1231788936⟩⟩,
        ⟨⟨true,134641661⟩,⟨true,133932063⟩⟩, ⟨⟨false,14696834⟩,⟨false,14787268⟩⟩,
        ⟨⟨true,1631331⟩,⟨true,1619911⟩⟩, ⟨⟨false,179270⟩,⟨false,180748⟩⟩,
        ⟨⟨true,20139⟩,⟨true,19880⟩⟩, ⟨⟨false,2171⟩,⟨false,2295⟩⟩, ⟨⟨true,305⟩,⟨true,196⟩⟩], [
        ⟨⟨false,9141655549558⟩,⟨false,9152168176150⟩⟩,
        ⟨⟨true,978908369645⟩,⟨true,976989952988⟩⟩,
        ⟨⟨false,105022336336⟩,⟨false,105314737751⟩⟩,
        ⟨⟨true,11393569850⟩,⟨true,11352565561⟩⟩, ⟨⟨false,1233707653⟩,⟨false,1239193954⟩⟩,
        ⟨⟨true,135458597⟩,⟨true,134745761⟩⟩, ⟨⟨false,14786900⟩,⟨false,14877773⟩⟩,
        ⟨⟨true,1641400⟩,⟨true,1629917⟩⟩, ⟨⟨false,180381⟩,⟨false,181874⟩⟩,
        ⟨⟨true,20267⟩,⟨true,20006⟩⟩, ⟨⟨false,2184⟩,⟨false,2309⟩⟩, ⟨⟨true,306⟩,⟨true,197⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11340729988101⟩,⟨false,11353244699236⟩⟩, [
        ⟨⟨false,11280616113891⟩,⟨false,11293150622932⟩⟩,
        ⟨⟨true,1156453458789⟩,⟨true,1154196088789⟩⟩,
        ⟨⟨false,119705582506⟩,⟨false,120040631618⟩⟩,
        ⟨⟨true,12614142727⟩,⟨true,12568368138⟩⟩, ⟨⟨false,1334190947⟩,⟨false,1340177129⟩⟩,
        ⟨⟨true,143784540⟩,⟨true,143021491⟩⟩, ⟨⟨false,15464518⟩,⟨false,15560305⟩⟩,
        ⟨⟨true,1696852⟩,⟨true,1684882⟩⟩, ⟨⟨false,184761⟩,⟨false,186334⟩⟩,
        ⟨⟨true,20637⟩,⟨true,20325⟩⟩, ⟨⟨false,2185⟩,⟨false,2361⟩⟩, ⟨⟨true,337⟩,⟨true,180⟩⟩], [
        ⟨⟨false,11340729988101⟩,⟨false,11353244699236⟩⟩,
        ⟨⟨true,1162768719072⟩,⟨true,1160507987114⟩⟩,
        ⟨⟨false,120375649290⟩,⟨false,120711632000⟩⟩,
        ⟨⟨true,12686136807⟩,⟨true,12640200272⟩⟩, ⟨⟨false,1341958262⟩,⟨false,1347968657⟩⟩,
        ⟨⟨true,144634224⟩,⟨true,143867803⟩⟩, ⟨⟨false,15557351⟩,⟨false,15653591⟩⟩,
        ⟨⟨true,1707161⟩,⟨true,1695121⟩⟩, ⟨⟨false,185892⟩,⟨false,187481⟩⟩,
        ⟨⟨true,20766⟩,⟨true,20452⟩⟩, ⟨⟨false,2198⟩,⟨false,2375⟩⟩, ⟨⟨true,338⟩,⟨true,181⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12698850098686⟩,⟨false,12712399836652⟩⟩, [
        ⟨⟨false,12635505086333⟩,⟨false,12649078258590⟩⟩,
        ⟨⟨true,1249873506744⟩,⟨true,1247441883141⟩⟩,
        ⟨⟨false,126146780633⟩,⟨false,126501133687⟩⟩,
        ⟨⟨true,13062558021⟩,⟨true,13014929506⟩⟩, ⟨⟨false,1365260285⟩,⟨false,1371412189⟩⟩,
        ⟨⟨true,145967820⟩,⟨true,145190547⟩⟩, ⟨⟨false,15616437⟩,⟨false,15713439⟩⟩,
        ⟨⟨true,1707643⟩,⟨true,1695540⟩⟩, ⟨⟨false,185491⟩,⟨false,187118⟩⟩,
        ⟨⟨true,20716⟩,⟨true,20352⟩⟩, ⟨⟨false,2169⟩,⟨false,2393⟩⟩, ⟨⟨true,369⟩,⟨true,164⟩⟩], [
        ⟨⟨false,12698850098686⟩,⟨false,12712399836652⟩⟩,
        ⟨⟨true,1256412786459⟩,⟨true,1253977794063⟩⟩,
        ⟨⟨false,126832433108⟩,⟨false,127187738649⟩⟩,
        ⟨⟨true,13135642841⟩,⟨true,13087849748⟩⟩, ⟨⟨false,1373103819⟩,⟨false,1379280215⟩⟩,
        ⟨⟨true,146822886⟩,⟨true,146042218⟩⟩, ⟨⟨false,15709645⟩,⟨false,15807105⟩⟩,
        ⟨⟨true,1717978⟩,⟨true,1705806⟩⟩, ⟨⟨false,186622⟩,⟨false,188269⟩⟩,
        ⟨⟨true,20845⟩,⟨true,20479⟩⟩, ⟨⟨false,2182⟩,⟨false,2407⟩⟩, ⟨⟨true,370⟩,⟨true,165⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13530125702941⟩,⟨false,13544185726434⟩⟩, [
        ⟨⟨false,13465554339888⟩,⟨false,13479639788743⟩⟩,
        ⟨⟨true,1294872457824⟩,⟨true,1292353337135⟩⟩,
        ⟨⟨false,128591586056⟩,⟨false,128954052996⟩⟩,
        ⟨⟨true,13197060829⟩,⟨true,13148799154⟩⟩, ⟨⟨false,1372632070⟩,⟨false,1378829569⟩⟩,
        ⟨⟨true,146379108⟩,⟨true,145598674⟩⟩, ⟨⟨false,15639136⟩,⟨false,15736376⟩⟩,
        ⟨⟨true,1708952⟩,⟨true,1696787⟩⟩, ⟨⟨false,185539⟩,⟨false,187214⟩⟩,
        ⟨⟨true,20748⟩,⟨true,20336⟩⟩, ⟨⟨false,2153⟩,⟨false,2425⟩⟩, ⟨⟨true,401⟩,⟨true,148⟩⟩], [
        ⟨⟨false,13530125702941⟩,⟨false,13544185726434⟩⟩,
        ⟨⟨true,1301478874840⟩,⟨true,1298956399172⟩⟩,
        ⟨⟨false,129280936349⟩,⟨false,129644360403⟩⟩,
        ⟨⟨true,13270350942⟩,⟨true,13221924128⟩⟩, ⟨⟨false,1380486997⟩,⟨false,1386709038⟩⟩,
        ⟨⟨true,147234815⟩,⟨true,146450982⟩⟩, ⟨⟨false,15732376⟩,⟨false,15830078⟩⟩,
        ⟨⟨true,1719287⟩,⟨true,1707054⟩⟩, ⟨⟨false,186670⟩,⟨false,188366⟩⟩,
        ⟨⟨true,20877⟩,⟨true,20463⟩⟩, ⟨⟨false,2166⟩,⟨false,2439⟩⟩, ⟨⟨true,402⟩,⟨true,149⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14034392640749⟩,⟨false,14048687495696⟩⟩, [
        ⟨⟨false,13969426072528⟩,⟨false,13983747288939⟩⟩,
        ⟨⟨true,1314721761973⟩,⟨true,1312159035746⟩⟩,
        ⟨⟨false,129379162247⟩,⟨false,129744780460⟩⟩,
        ⟨⟨true,13228910237⟩,⟨true,13180462759⟩⟩, ⟨⟨false,1373918193⟩,⟨false,1380125756⟩⟩,
        ⟨⟨true,146432383⟩,⟨true,145651399⟩⟩, ⟨⟨false,15641295⟩,⟨false,15738606⟩⟩,
        ⟨⟨true,1709069⟩,⟨true,1696852⟩⟩, ⟨⟨false,185523⟩,⟨false,187246⟩⟩,
        ⟨⟨true,20780⟩,⟨true,20320⟩⟩, ⟨⟨false,2137⟩,⟨false,2457⟩⟩, ⟨⟨true,433⟩,⟨true,132⟩⟩], [
        ⟨⟨false,14034392640749⟩,⟨false,14048687495696⟩⟩,
        ⟨⟨true,1321344060056⟩,⟨true,1318777986379⟩⟩,
        ⟨⟨false,130069157910⟩,⟨false,130435734194⟩⟩,
        ⟨⟨true,13302226907⟩,⟨true,13253614197⟩⟩, ⟨⟨false,1381774215⟩,⟨false,1388006326⟩⟩,
        ⟨⟨true,147288133⟩,⟨true,146503753⟩⟩, ⟨⟨false,15734538⟩,⟨false,15832312⟩⟩,
        ⟨⟨true,1719404⟩,⟨true,1707119⟩⟩, ⟨⟨false,186654⟩,⟨false,188398⟩⟩,
        ⟨⟨true,20909⟩,⟨true,20447⟩⟩, ⟨⟨false,2150⟩,⟨false,2471⟩⟩, ⟨⟨true,434⟩,⟨true,133⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14337561477172⟩,⟨false,14351952616683⟩⟩, [
        ⟨⟨false,14272501309633⟩,⟨false,14286919161681⟩⟩,
        ⟨⟨true,1322145367744⟩,⟨true,1319560811449⟩⟩,
        ⟨⟨false,129565447425⟩,⟨false,129932126567⟩⟩,
        ⟨⟨true,13233766140⟩,⟨true,13185277418⟩⟩, ⟨⟨false,1374045503⟩,⟨false,1380254567⟩⟩,
        ⟨⟨true,146435885⟩,⟨true,145654814⟩⟩, ⟨⟨false,15641366⟩,⟨false,15738726⟩⟩,
        ⟨⟨true,1709101⟩,⟨true,1696836⟩⟩, ⟨⟨false,185507⟩,⟨false,187278⟩⟩,
        ⟨⟨true,20812⟩,⟨true,20304⟩⟩, ⟨⟨false,2121⟩,⟨false,2489⟩⟩, ⟨⟨true,465⟩,⟨true,116⟩⟩], [
        ⟨⟨false,14337561477172⟩,⟨false,14351952616683⟩⟩,
        ⟨⟨true,1328770082981⟩,⟨true,1326182181044⟩⟩,
        ⟨⟨false,130255507056⟩,⟨false,130623144417⟩⟩,
        ⟨⟨true,13307084541⟩,⟨true,13258430582⟩⟩, ⟨⟨false,1381901570⟩,⟨false,1388135188⟩⟩,
        ⟨⟨true,147291636⟩,⟨true,146507169⟩⟩, ⟨⟨false,15734609⟩,⟨false,15832432⟩⟩,
        ⟨⟨true,1719436⟩,⟨true,1707103⟩⟩, ⟨⟨false,186638⟩,⟨false,188430⟩⟩,
        ⟨⟨true,20941⟩,⟨true,20431⟩⟩, ⟨⟨false,2134⟩,⟨false,2503⟩⟩, ⟨⟨true,466⟩,⟨true,117⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14518202848192⟩,⟨false,14532624619684⟩⟩, [
        ⟨⟨false,14453132851753⟩,⟨false,14467581407900⟩⟩,
        ⟨⟨true,1323864066548⟩,⟨true,1321268328433⟩⟩,
        ⟨⟨false,129584912515⟩,⟨false,129951831261⟩⟩,
        ⟨⟨true,13234014810⟩,⟨true,13185521590⟩⟩, ⟨⟨false,1374048720⟩,⟨false,1380257902⟩⟩,
        ⟨⟨true,146435958⟩,⟨true,145654839⟩⟩, ⟨⟨false,15641350⟩,⟨false,15738758⟩⟩,
        ⟨⟨true,1709133⟩,⟨true,1696820⟩⟩, ⟨⟨false,185491⟩,⟨false,187310⟩⟩,
        ⟨⟨true,20844⟩,⟨true,20288⟩⟩, ⟨⟨false,2105⟩,⟨false,2521⟩⟩, ⟨⟨true,497⟩,⟨true,100⟩⟩], [
        ⟨⟨false,14518202848192⟩,⟨false,14532624619684⟩⟩,
        ⟨⟨true,1330488904991⟩,⟨true,1327889821253⟩⟩,
        ⟨⟨false,130274973777⟩,⟨false,130642850758⟩⟩,
        ⟨⟨true,13307333236⟩,⟨true,13258674777⟩⟩, ⟨⟨false,1381904787⟩,⟨false,1388138523⟩⟩,
        ⟨⟨true,147291709⟩,⟨true,146507194⟩⟩, ⟨⟨false,15734593⟩,⟨false,15832464⟩⟩,
        ⟨⟨true,1719468⟩,⟨true,1707087⟩⟩, ⟨⟨false,186622⟩,⟨false,188462⟩⟩,
        ⟨⟨true,20973⟩,⟨true,20415⟩⟩, ⟨⟨false,2118⟩,⟨false,2535⟩⟩, ⟨⟨true,498⟩,⟨true,101⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14624869434363⟩,⟨false,14639308293757⟩⟩, [
        ⟨⟨false,14559796771048⟩,⟨false,14574262444050⟩⟩,
        ⟨⟨true,1323272892356⟩,⟨true,1320670758052⟩⟩,
        ⟨⟨false,129590177608⟩,⟨false,129957175529⟩⟩,
        ⟨⟨true,13233962015⟩,⟨true,13185467632⟩⟩, ⟨⟨false,1374049270⟩,⟨false,1380258512⟩⟩,
        ⟨⟨true,146435971⟩,⟨true,145654804⟩⟩, ⟨⟨false,15641334⟩,⟨false,15738790⟩⟩,
        ⟨⟨true,1709150⟩,⟨true,1696789⟩⟩, ⟨⟨false,185475⟩,⟨false,187342⟩⟩,
        ⟨⟨true,20861⟩,⟨true,20257⟩⟩, ⟨⟨false,2089⟩,⟨false,2553⟩⟩, ⟨⟨true,514⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14624869434363⟩,⟨false,14639308293757⟩⟩,
        ⟨⟨true,1329897703988⟩,⟨true,1327292224309⟩⟩,
        ⟨⟨false,130280239158⟩,⟨false,130648195316⟩⟩,
        ⟨⟨true,13307280438⟩,⟨true,13258620815⟩⟩, ⟨⟨false,1381905337⟩,⟨false,1388139133⟩⟩,
        ⟨⟨true,147291722⟩,⟨true,146507159⟩⟩, ⟨⟨false,15734577⟩,⟨false,15832496⟩⟩,
        ⟨⟨true,1719485⟩,⟨true,1707056⟩⟩, ⟨⟨false,186606⟩,⟨false,188494⟩⟩,
        ⟨⟨true,20990⟩,⟨true,20384⟩⟩, ⟨⟨false,2102⟩,⟨false,2567⟩⟩, ⟨⟨true,515⟩,⟨true,70⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14687287701450⟩,⟨false,14701746461366⟩⟩, [
        ⟨⟨false,14622201024653⟩,⟨false,14636686672208⟩⟩,
        ⟨⟨true,1321982356605⟩,⟨true,1319376036794⟩⟩,
        ⟨⟨false,129618045896⟩,⟨false,129985205820⟩⟩,
        ⟨⟨true,13233336089⟩,⟨true,13184836310⟩⟩, ⟨⟨false,1374063805⟩,⟨false,1380273249⟩⟩,
        ⟨⟨true,146435647⟩,⟨true,145654428⟩⟩, ⟨⟨false,15641321⟩,⟨false,15738825⟩⟩,
        ⟨⟨true,1709166⟩,⟨true,1696757⟩⟩, ⟨⟨false,185459⟩,⟨false,187374⟩⟩,
        ⟨⟨true,20877⟩,⟨true,20225⟩⟩, ⟨⟨false,2073⟩,⟨false,2585⟩⟩, ⟨⟨true,530⟩,⟨true,37⟩⟩], [
        ⟨⟨false,14687287701450⟩,⟨false,14701746461366⟩⟩,
        ⟨⟨true,1328606853453⟩,⟨true,1325997189127⟩⟩,
        ⟨⟨false,130308114766⟩,⟨false,130676232926⟩⟩,
        ⟨⟨true,13306654336⟩,⟨true,13257989319⟩⟩, ⟨⟨false,1381919879⟩,⟨false,1388153875⟩⟩,
        ⟨⟨true,147291398⟩,⟨true,146506783⟩⟩, ⟨⟨false,15734564⟩,⟨false,15832531⟩⟩,
        ⟨⟨true,1719501⟩,⟨true,1707024⟩⟩, ⟨⟨false,186590⟩,⟨false,188526⟩⟩,
        ⟨⟨true,21006⟩,⟨true,20352⟩⟩, ⟨⟨false,2086⟩,⟨false,2599⟩⟩, ⟨⟨true,531⟩,⟨true,38⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14723487206593⟩,⟨false,14737963416632⟩⟩, [
        ⟨⟨false,14658376780311⟩,⟨false,14672879952590⟩⟩,
        ⟨⟨true,1320683608915⟩,⟨true,1318074432379⟩⟩,
        ⟨⟨false,129665360351⟩,⟨false,130032707278⟩⟩,
        ⟨⟨true,13231587348⟩,⟨true,13183077768⟩⟩, ⟨⟨false,1374129318⟩,⟨false,1380339281⟩⟩,
        ⟨⟨true,146433183⟩,⟨true,145651892⟩⟩, ⟨⟨false,15641392⟩,⟨false,15738947⟩⟩,
        ⟨⟨true,1709182⟩,⟨true,1696725⟩⟩, ⟨⟨false,185443⟩,⟨false,187406⟩⟩,
        ⟨⟨true,20893⟩,⟨true,20193⟩⟩, ⟨⟨false,2057⟩,⟨false,2617⟩⟩, ⟨⟨true,546⟩,⟨true,5⟩⟩], [
        ⟨⟨false,14723487206593⟩,⟨false,14737963416632⟩⟩,
        ⟨⟨true,1327307228057⟩,⟨true,1324694708154⟩⟩,
        ⟨⟨false,130355462112⟩,⟨false,130723767286⟩⟩,
        ⟨⟨true,13304904347⟩,⟨true,13256229526⟩⟩, ⟨⟨false,1381985441⟩,⟨false,1388219955⟩⟩,
        ⟨⟨true,147288933⟩,⟨true,146504246⟩⟩, ⟨⟨false,15734635⟩,⟨false,15832653⟩⟩,
        ⟨⟨true,1719517⟩,⟨true,1706992⟩⟩, ⟨⟨false,186574⟩,⟨false,188558⟩⟩,
        ⟨⟨true,21022⟩,⟨true,20320⟩⟩, ⟨⟨false,2070⟩,⟨false,2631⟩⟩, ⟨⟨true,547⟩,⟨true,6⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14744293809260⟩,⟨false,14758783541265⟩⟩, [
        ⟨⟨false,14679155853142⟩,⟨false,14693672604921⟩⟩,
        ⟨⟨true,1319619634788⟩,⟨true,1317008464070⟩⟩,
        ⟨⟨false,129720236729⟩,⟨false,130087760409⟩⟩,
        ⟨⟨true,13228736252⟩,⟨true,13180213801⟩⟩, ⟨⟨false,1374278496⟩,⟨false,1380489357⟩⟩,
        ⟨⟨true,146425344⟩,⟨true,145643950⟩⟩, ⟨⟨false,15641787⟩,⟨false,15739392⟩⟩,
        ⟨⟨true,1709184⟩,⟨true,1696679⟩⟩, ⟨⟨false,185427⟩,⟨false,187438⟩⟩,
        ⟨⟨true,20909⟩,⟨true,20161⟩⟩, ⟨⟨false,2041⟩,⟨false,2649⟩⟩, ⟨⟨true,562⟩,⟨false,27⟩⟩], [
        ⟨⟨false,14744293809260⟩,⟨false,14758783541265⟩⟩,
        ⟨⟨true,1326241823671⟩,⟨true,1323627310607⟩⟩,
        ⟨⟨false,130410413337⟩,⟨false,130778895301⟩⟩,
        ⟨⟨true,13302049305⟩,⟨true,13253361609⟩⟩, ⟨⟨false,1382134829⟩,⟨false,1388370243⟩⟩,
        ⟨⟨true,147281082⟩,⟨true,146496294⟩⟩, ⟨⟨false,15735031⟩,⟨false,15833098⟩⟩,
        ⟨⟨true,1719519⟩,⟨true,1706946⟩⟩, ⟨⟨false,186558⟩,⟨false,188590⟩⟩,
        ⟨⟨true,21038⟩,⟨true,20288⟩⟩, ⟨⟨false,2054⟩,⟨false,2663⟩⟩, ⟨⟨true,563⟩,⟨false,26⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14756146237263⟩,⟨false,14770645715882⟩⟩, [
        ⟨⟨false,14690981862944⟩,⟨false,14705508398865⟩⟩,
        ⟨⟨true,1318832167687⟩,⟨true,1316219573320⟩⟩,
        ⟨⟨false,129772899781⟩,⟨false,130140575472⟩⟩,
        ⟨⟨true,13225198890⟩,⟨true,13176662397⟩⟩, ⟨⟨false,1374517125⟩,⟨false,1380729213⟩⟩,
        ⟨⟨true,146409198⟩,⟨true,145627657⟩⟩, ⟨⟨false,15642863⟩,⟨false,15740523⟩⟩,
        ⟨⟨true,1709132⟩,⟨true,1696579⟩⟩, ⟨⟨false,185411⟩,⟨false,187470⟩⟩,
        ⟨⟨true,20925⟩,⟨true,20129⟩⟩, ⟨⟨false,2025⟩,⟨false,2681⟩⟩, ⟨⟨true,578⟩,⟨false,59⟩⟩], [
        ⟨⟨false,14756146237263⟩,⟨false,14770645715882⟩⟩,
        ⟨⟨true,1325452582016⟩,⟨true,1322836645976⟩⟩,
        ⟨⟨false,130463196101⟩,⟨false,130831830168⟩⟩,
        ⟨⟨true,13298503832⟩,⟨true,13249802080⟩⟩, ⟨⟨false,1382374010⟩,⟨false,1388610655⟩⟩,
        ⟨⟨true,147264898⟩,⟨true,146479965⟩⟩, ⟨⟨false,15736110⟩,⟨false,15834231⟩⟩,
        ⟨⟨true,1719467⟩,⟨true,1706846⟩⟩, ⟨⟨false,186542⟩,⟨false,188622⟩⟩,
        ⟨⟨true,21054⟩,⟨true,20256⟩⟩, ⟨⟨false,2038⟩,⟨false,2695⟩⟩, ⟨⟨true,579⟩,⟨false,58⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14762837700385⟩,⟨false,14777343866340⟩⟩, [
        ⟨⟨false,14697650732340⟩,⟨false,14712183976509⟩⟩,
        ⟨⟨true,1318284976851⟩,⟨true,1315671371099⟩⟩,
        ⟨⟨false,129817927553⟩,⟨false,130185726526⟩⟩,
        ⟨⟨true,13221482866⟩,⟨true,13172932695⟩⟩, ⟨⟨false,1374824687⟩,⟨false,1381038214⟩⟩,
        ⟨⟨true,146383689⟩,⟨true,145601963⟩⟩, ⟨⟨false,15644965⟩,⟨false,15742685⟩⟩,
        ⟨⟨true,1708979⟩,⟨true,1696376⟩⟩, ⟨⟨false,185401⟩,⟨false,187508⟩⟩,
        ⟨⟨true,20941⟩,⟨true,20097⟩⟩, ⟨⟨false,2009⟩,⟨false,2713⟩⟩, ⟨⟨true,594⟩,⟨false,91⟩⟩], [
        ⟨⟨false,14762837700385⟩,⟨false,14777343866340⟩⟩,
        ⟨⟨true,1324903526512⟩,⟨true,1322286579160⟩⟩,
        ⟨⟨false,130508378209⟩,⟨false,130877135702⟩⟩,
        ⟨⟨true,13294774993⟩,⟨true,13246059543⟩⟩, ⟨⟨false,1382682638⟩,⟨false,1388920725⟩⟩,
        ⟨⟨true,147239300⟩,⟨true,146454179⟩⟩, ⟨⟨false,15738220⟩,⟨false,15836401⟩⟩,
        ⟨⟨true,1719314⟩,⟨true,1706643⟩⟩, ⟨⟨false,186532⟩,⟨false,188660⟩⟩,
        ⟨⟨true,21070⟩,⟨true,20224⟩⟩, ⟨⟨false,2022⟩,⟨false,2727⟩⟩, ⟨⟨true,595⟩,⟨false,90⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14766581757460⟩,⟨false,14781092345332⟩⟩, [
        ⟨⟨false,14701376935229⟩,⟨false,14715914610763⟩⟩,
        ⟨⟨true,1317921317905⟩,⟨true,1315307006760⟩⟩,
        ⟨⟨false,129853492468⟩,⟨false,130221387740⟩⟩,
        ⟨⟨true,13217997560⟩,⟨true,13169435038⟩⟩, ⟨⟨false,1375166945⟩,⟨false,1381381993⟩⟩,
        ⟨⟨true,146350030⟩,⟨true,145568084⟩⟩, ⟨⟨false,15648263⟩,⟨false,15746050⟩⟩,
        ⟨⟨true,1708675⟩,⟨true,1696022⟩⟩, ⟨⟨false,185409⟩,⟨false,187564⟩⟩,
        ⟨⟨true,20957⟩,⟨true,20065⟩⟩, ⟨⟨false,1993⟩,⟨false,2745⟩⟩, ⟨⟨true,610⟩,⟨false,123⟩⟩], [
        ⟨⟨false,14766581757460⟩,⟨false,14781092345332⟩⟩,
        ⟨⟨true,1324538117820⟩,⟨true,1321920464631⟩⟩,
        ⟨⟨false,130544114961⟩,⟨false,130912968935⟩⟩,
        ⟨⟨true,13291272778⟩,⟨true,13242544941⟩⟩, ⟨⟨false,1383026564⟩,⟨false,1389266176⟩⟩,
        ⟨⟨true,147205474⟩,⟨true,146420136⟩⟩, ⟨⟨false,15741534⟩,⟨false,15839782⟩⟩,
        ⟨⟨true,1719009⟩,⟨true,1706286⟩⟩, ⟨⟨false,186540⟩,⟨false,188716⟩⟩,
        ⟨⟨true,21086⟩,⟨true,20192⟩⟩, ⟨⟨false,2006⟩,⟨false,2759⟩⟩, ⟨⟨true,611⟩,⟨false,122⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14768657968227⟩,⟨false,14783171394976⟩⟩, [
        ⟨⟨false,14703439841589⟩,⟨false,14717980358493⟩⟩,
        ⟨⟨true,1317687760753⟩,⟨true,1315072968009⟩⟩,
        ⟨⟨false,129879976366⟩,⟨false,130247944740⟩⟩,
        ⟨⟨true,13214989804⟩,⟨true,13166416758⟩⟩, ⟨⟨false,1375509052⟩,⟨false,1381725586⟩⟩,
        ⟨⟨true,146311076⟩,⟨true,145528890⟩⟩, ⟨⟨false,15652687⟩,⟨false,15750548⟩⟩,
        ⟨⟨true,1708190⟩,⟨true,1695487⟩⟩, ⟨⟨false,185444⟩,⟨false,187647⟩⟩,
        ⟨⟨true,20973⟩,⟨true,20033⟩⟩, ⟨⟨false,1977⟩,⟨false,2777⟩⟩, ⟨⟨true,626⟩,⟨false,155⟩⟩], [
        ⟨⟨false,14768657968227⟩,⟨false,14783171394976⟩⟩,
        ⟨⟨true,1324303049662⟩,⟨true,1321684914087⟩⟩,
        ⟨⟨false,130570770738⟩,⟨false,130939698023⟩⟩,
        ⟨⟨true,13288245442⟩,⟨true,13239507042⟩⟩, ⟨⟨false,1383370907⟩,⟨false,1389612008⟩⟩,
        ⟨⟨true,147166266⟩,⟨true,146380685⟩⟩, ⟨⟨false,15745986⟩,⟨false,15844308⟩⟩,
        ⟨⟨true,1718521⟩,⟨true,1705747⟩⟩, ⟨⟨false,186575⟩,⟨false,188799⟩⟩,
        ⟨⟨true,21102⟩,⟨true,20160⟩⟩, ⟨⟨false,1990⟩,⟨false,2791⟩⟩, ⟨⟨true,627⟩,⟨false,154⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,618475290624⟩,⟨true,608658222519⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,618475290624⟩,⟨true,608658222519⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z24B1
