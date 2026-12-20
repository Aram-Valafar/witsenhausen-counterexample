import Discharge.CalEarly.P3Z59D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z59B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z59D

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

private def midA : Iv := ⟨⟨false,22574833538230⟩,⟨false,22576870633694⟩⟩
private def halfA : Iv := ⟨⟨false,4011681166106⟩,⟨false,4011744247443⟩⟩
private def midB : Iv := ⟨⟨false,30679284966375⟩,⟨false,30680335054776⟩⟩
private def halfB : Iv := ⟨⟨false,4091720173640⟩,⟨false,4092770262041⟩⟩
private def midDiff : Iv := ⟨⟨true,8104451428149⟩,⟨true,8103464421080⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137860731097⟩,⟨true,4137807752980⟩⟩,
    ⟨⟨false,131998136313⟩,⟨false,131999055625⟩⟩, ⟨⟨false,1174842834⟩,⟨false,1174933605⟩⟩,
    ⟨⟨true,13619211⟩,⟨true,13619092⟩⟩, ⟨⟨true,1043133⟩,⟨true,1043041⟩⟩,
    ⟨⟨false,10933⟩,⟨false,10937⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137808001573⟩,⟨false,4137860518394⟩⟩,
    ⟨⟨false,130018696208⟩,⟨false,130054679134⟩⟩, ⟨⟨false,1422462353⟩,⟨false,1423128185⟩⟩,
    ⟨⟨true,11810651⟩,⟨true,11798409⟩⟩, ⟨⟨true,1245310⟩,⟨true,1244078⟩⟩,
    ⟨⟨false,4817⟩,⟨false,4837⟩⟩, ⟨⟨false,1861⟩,⟨false,1869⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1811753095274⟩,⟨false,1812347586123⟩⟩, [
        ⟨⟨false,1800388932222⟩,⟨false,1800988888638⟩⟩,
        ⟨⟨true,201900449766⟩,⟨true,201739500432⟩⟩,
        ⟨⟨false,22636684451⟩,⟨false,22665491289⟩⟩, ⟨⟨true,2547942896⟩,⟨true,2543472382⟩⟩,
        ⟨⟨false,286172371⟩,⟨false,286817171⟩⟩, ⟨⟨true,32329946⟩,⟨true,32240958⟩⟩,
        ⟨⟨false,3637130⟩,⟨false,3649076⟩⟩, ⟨⟨true,412423⟩,⟨true,410828⟩⟩,
        ⟨⟨false,46451⟩,⟨false,46685⟩⟩, ⟨⟨true,5311⟩,⟨true,5240⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1811753095274⟩,⟨false,1812347586123⟩⟩,
        ⟨⟨true,203177350280⟩,⟨true,203016395268⟩⟩,
        ⟨⟨false,22780352206⟩,⟨false,22809230877⟩⟩, ⟨⟨true,2564145312⟩,⟨true,2559658521⟩⟩,
        ⟨⟨false,287998364⟩,⟨false,288645941⟩⟩, ⟨⟨true,32536630⟩,⟨true,32447222⟩⟩,
        ⟨⟨false,3660460⟩,⟨false,3672464⟩⟩, ⟨⟨true,415073⟩,⟨true,413472⟩⟩,
        ⟨⟨false,46750⟩,⟨false,46987⟩⟩, ⟨⟨true,5344⟩,⟨true,5273⟩⟩,
        ⟨⟨false,576⟩,⟨false,627⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3132496043953⟩,⟨false,3133473799370⟩⟩, [
        ⟨⟨false,3114846771935⟩,⟨false,3115833970406⟩⟩,
        ⟨⟨true,330212316358⟩,⟨true,329945231122⟩⟩,
        ⟨⟨false,35164165594⟩,⟨false,35210190723⟩⟩, ⟨⟨true,3776645251⟩,⟨true,3769802391⟩⟩,
        ⟨⟨false,406434352⟩,⟨false,407380808⟩⟩, ⟨⟨true,44181042⟩,⟨true,44055442⟩⟩,
        ⟨⟨false,4799780⟩,⟨false,4816062⟩⟩, ⟨⟨true,527550⟩,⟨true,525420⟩⟩,
        ⟨⟨false,57747⟩,⟨false,58081⟩⟩, ⟨⟨true,6461⟩,⟨true,6336⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3132496043953⟩,⟨false,3133473799370⟩⟩,
        ⟨⟨true,332104434089⟩,⟨true,331837387442⟩⟩,
        ⟨⟨false,35368170406⟩,⟨false,35414297664⟩⟩, ⟨⟨true,3798781662⟩,⟨true,3791916075⟩⟩,
        ⟨⟨false,408843676⟩,⟨false,409793903⟩⟩, ⟨⟨true,44445361⟩,⟨true,44319212⟩⟩,
        ⟨⟨false,4828790⟩,⟨false,4845145⟩⟩, ⟨⟨true,530762⟩,⟨true,528630⟩⟩,
        ⟨⟨false,58102⟩,⟨false,58437⟩⟩, ⟨⟨true,6501⟩,⟨true,6375⟩⟩,
        ⟨⟨false,665⟩,⟨false,764⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4087327224779⟩,⟨false,4088545878354⟩⟩, [
        ⟨⟨false,4066386581487⟩,⟨false,4067617392136⟩⟩,
        ⟨⟨true,409209438917⟩,⟨true,408872683568⟩⟩,
        ⟨⟨false,41727719015⟩,⟨false,41783770047⟩⟩, ⟨⟨true,4325042239⟩,⟨true,4317000664⟩⟩,
        ⟨⟨false,452167067⟩,⟨false,453244906⟩⟩, ⟨⟨true,48026214⟩,⟨true,47886896⟩⟩,
        ⟨⟨false,5121528⟩,⟨false,5139223⟩⟩, ⟨⟨true,554784⟩,⟨true,552488⟩⟩,
        ⟨⟨false,60008⟩,⟨false,60402⟩⟩, ⟨⟨true,6681⟩,⟨true,6505⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4087327224779⟩,⟨false,4088545878354⟩⟩,
        ⟨⟨true,411375913796⟩,⟨true,411039240817⟩⟩,
        ⟨⟨false,41954657363⟩,⟨false,42010822525⟩⟩, ⟨⟨true,4349102377⟩,⟨true,4341035724⟩⟩,
        ⟨⟨false,454737745⟩,⟨false,455819670⟩⟩, ⟨⟨true,48304150⟩,⟨true,48164250⟩⟩,
        ⟨⟨false,5151681⟩,⟨false,5169456⟩⟩, ⟨⟨true,558096⟩,⟨true,555796⟩⟩,
        ⟨⟨false,60371⟩,⟨false,60767⟩⟩, ⟨⟨true,6721⟩,⟨true,6544⟩⟩,
        ⟨⟨false,657⟩,⟨false,805⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4771906721281⟩,⟨false,4773272180351⟩⟩, [
        ⟨⟨false,4749363306182⟩,⟨false,4750742656559⟩⟩,
        ⟨⟨true,455895328401⟩,⟨true,455512917025⟩⟩,
        ⟨⟨false,44924897918⟩,⟨false,44986595891⟩⟩, ⟨⟨true,4545595043⟩,⟨true,4536985941⟩⟩,
        ⟨⟨false,467358652⟩,⟨false,468488472⟩⟩, ⟨⟨true,49083562⟩,⟨true,48939697⟩⟩,
        ⟨⟨false,5194725⟩,⟨false,5212834⟩⟩, ⟨⟨true,559946⟩,⟨true,557576⟩⟩,
        ⟨⟨false,60341⟩,⟨false,60787⟩⟩, ⟨⟨true,6730⟩,⟨true,6506⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4771906721281⟩,⟨false,4773272180351⟩⟩,
        ⟨⟨true,458172055164⟩,⟨true,457789755271⟩⟩,
        ⟨⟨false,45159452018⟩,⟨false,45221268540⟩⟩, ⟨⟨true,4570183734⟩,⟨true,4561548801⟩⟩,
        ⟨⟨false,469966035⟩,⟨false,471100024⟩⟩, ⟨⟨true,49364067⟩,⟨true,49219616⟩⟩,
        ⟨⟨false,5225060⟩,⟨false,5243245⟩⟩, ⟨⟨true,563270⟩,⟨true,560895⟩⟩,
        ⟨⟨false,60705⟩,⟨false,61153⟩⟩, ⟨⟨true,6770⟩,⟨true,6545⟩⟩,
        ⟨⟨false,641⟩,⟨false,837⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5258661455860⟩,⟨false,5260112897939⟩⟩, [
        ⟨⟨false,5235414651629⟩,⟨false,5236881008831⟩⟩,
        ⟨⟨true,481959685676⟩,⟨true,481547334438⟩⟩,
        ⟨⟨false,46328096216⟩,⟨false,46392826303⟩⟩, ⟨⟨true,4621928035⟩,⟨true,4613074527⟩⟩,
        ⟨⟨false,471508727⟩,⟨false,472656438⟩⟩, ⟨⟨true,49312446⟩,⟨true,49167310⟩⟩,
        ⟨⟨false,5207261⟩,⟨false,5225488⟩⟩, ⟨⟨true,560670⟩,⟨true,558248⟩⟩,
        ⟨⟨false,60356⟩,⟨false,60850⟩⟩, ⟨⟨true,6762⟩,⟨true,6490⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5258661455860⟩,⟨false,5260112897939⟩⟩,
        ⟨⟨true,484274538843⟩,⟨true,483862314086⟩⟩,
        ⟨⟨false,46564730659⟩,⟨false,46629580768⟩⟩, ⟨⟨true,4646631041⟩,⟨true,4637751494⟩⟩,
        ⟨⟨false,474122403⟩,⟨false,475274302⟩⟩, ⟨⟨true,49593300⟩,⟨true,49447580⟩⟩,
        ⟨⟨false,5237616⟩,⟨false,5255917⟩⟩, ⟨⟨true,563995⟩,⟨true,561568⟩⟩,
        ⟨⟨false,60720⟩,⟨false,61216⟩⟩, ⟨⟨true,6802⟩,⟨true,6529⟩⟩,
        ⟨⟨false,625⟩,⟨false,869⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5601891647409⟩,⟨false,5603390761279⟩⟩, [
        ⟨⟨false,5578383257329⟩,⟨false,5579897827374⟩⟩,
        ⟨⟨true,495275558979⟩,⟨true,494843497694⟩⟩,
        ⟨⟨false,46849764412⟩,⟨false,46916003037⟩⟩, ⟨⟨true,4642720157⟩,⟨true,4633776183⟩⟩,
        ⟨⟨false,472339061⟩,⟨false,473491710⟩⟩, ⟨⟨true,49346354⟩,⟨true,49200931⟩⟩,
        ⟨⟨false,5208612⟩,⟨false,5226897⟩⟩, ⟨⟨true,560751⟩,⟨true,558280⟩⟩,
        ⟨⟨false,60340⟩,⟨false,60882⟩⟩, ⟨⟨true,6794⟩,⟨true,6474⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5601891647409⟩,⟨false,5603390761279⟩⟩,
        ⟨⟨true,497600786904⟩,⟨true,497168857882⟩⟩,
        ⟨⟨false,47086815213⟩,⟨false,47153174290⟩⟩, ⟨⟨true,4667440075⟩,⟨true,4658470018⟩⟩,
        ⟨⟨false,474953425⟩,⟨false,476110266⟩⟩, ⟨⟨true,49627234⟩,⟨true,49481230⟩⟩,
        ⟨⟨false,5238969⟩,⟨false,5257329⟩⟩, ⟨⟨true,564076⟩,⟨true,561600⟩⟩,
        ⟨⟨false,60704⟩,⟨false,61248⟩⟩, ⟨⟨true,6834⟩,⟨true,6513⟩⟩,
        ⟨⟨false,609⟩,⟨false,901⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5841912946219⟩,⟨false,5843436346539⟩⟩, [
        ⟨⟨false,5818333519382⟩,⟨false,5819872610379⟩⟩,
        ⟨⟨true,501024494561⟩,⟨true,500579363963⟩⟩,
        ⟨⟨false,46991256042⟩,⟨false,47058142599⟩⟩, ⟨⟨true,4646334517⟩,⟨true,4637365376⟩⟩,
        ⟨⟨false,472432319⟩,⟨false,473585893⟩⟩, ⟨⟨true,49348879⟩,⟨true,49203386⟩⟩,
        ⟨⟨false,5208655⟩,⟨false,5226988⟩⟩, ⟨⟨true,560783⟩,⟨true,558264⟩⟩,
        ⟨⟨false,60324⟩,⟨false,60914⟩⟩, ⟨⟨true,6826⟩,⟨true,6458⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5841912946219⟩,⟨false,5843436346539⟩⟩,
        ⟨⟨true,503351523033⟩,⟨true,502906525991⟩⟩,
        ⟨⟨false,47228353667⟩,⟨false,47295360763⟩⟩, ⟨⟨true,4671055683⟩,⟨true,4662060454⟩⟩,
        ⟨⟨false,475046720⟩,⟨false,476204482⟩⟩, ⟨⟨true,49629760⟩,⟨true,49483686⟩⟩,
        ⟨⟨false,5239012⟩,⟨false,5257420⟩⟩, ⟨⟨true,564108⟩,⟨true,561584⟩⟩,
        ⟨⟨false,60688⟩,⟨false,61280⟩⟩, ⟨⟨true,6866⟩,⟨true,6497⟩⟩,
        ⟨⟨false,593⟩,⟨false,933⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6008370335983⟩,⟨false,6009904310408⟩⟩, [
        ⟨⟨false,5984782602541⟩,⟨false,5986332322668⟩⟩,
        ⟨⟨true,502526824102⟩,⟨true,502072938734⟩⟩,
        ⟨⟨false,47007722529⟩,⟨false,47074791228⟩⟩, ⟨⟨true,4646538853⟩,⟨true,4637566366⟩⟩,
        ⟨⟨false,472434901⟩,⟨false,473588570⟩⟩, ⟨⟨true,49348942⟩,⟨true,49203400⟩⟩,
        ⟨⟨false,5208639⟩,⟨false,5227020⟩⟩, ⟨⟨true,560815⟩,⟨true,558248⟩⟩,
        ⟨⟨false,60308⟩,⟨false,60946⟩⟩, ⟨⟨true,6858⟩,⟨true,6442⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6008370335983⟩,⟨false,6009904310408⟩⟩,
        ⟨⟨true,504853953910⟩,⟨true,504400202090⟩⟩,
        ⟨⟨false,47244821467⟩,⟨false,47312010710⟩⟩, ⟨⟨true,4671260038⟩,⟨true,4662261461⟩⟩,
        ⟨⟨false,475049302⟩,⟨false,476207159⟩⟩, ⟨⟨true,49629823⟩,⟨true,49483700⟩⟩,
        ⟨⟨false,5238996⟩,⟨false,5257452⟩⟩, ⟨⟨true,564140⟩,⟨true,561568⟩⟩,
        ⟨⟨false,60672⟩,⟨false,61312⟩⟩, ⟨⟨true,6898⟩,⟨true,6481⟩⟩,
        ⟨⟨false,577⟩,⟨false,965⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6122852357566⟩,⟨false,6124393562562⟩⟩, [
        ⟨⟨false,6099261482474⟩,⟨false,6100818461202⟩⟩,
        ⟨⟨true,501842985985⟩,⟨true,501383150829⟩⟩,
        ⟨⟨false,47013937468⟩,⟨false,47081086509⟩⟩, ⟨⟨true,4646475095⟩,⟨true,4637501387⟩⟩,
        ⟨⟨false,472435584⟩,⟨false,473589313⟩⟩, ⟨⟨true,49348955⟩,⟨true,49203365⟩⟩,
        ⟨⟨false,5208623⟩,⟨false,5227052⟩⟩, ⟨⟨true,560832⟩,⟨true,558217⟩⟩,
        ⟨⟨false,60292⟩,⟨false,60978⟩⟩, ⟨⟨true,6875⟩,⟨true,6411⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6122852357566⟩,⟨false,6124393562562⟩⟩,
        ⟨⟨true,504170083470⟩,⟨true,503710382139⟩⟩,
        ⟨⟨false,47251036761⟩,⟨false,47318306345⟩⟩, ⟨⟨true,4671196275⟩,⟨true,4662196478⟩⟩,
        ⟨⟨false,475049985⟩,⟨false,476207902⟩⟩, ⟨⟨true,49629836⟩,⟨true,49483665⟩⟩,
        ⟨⟨false,5238980⟩,⟨false,5257484⟩⟩, ⟨⟨true,564157⟩,⟨true,561537⟩⟩,
        ⟨⟨false,60656⟩,⟨false,61344⟩⟩, ⟨⟨true,6915⟩,⟨true,6450⟩⟩,
        ⟨⟨false,561⟩,⟨false,997⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6200934424692⟩,⟨false,6202483843045⟩⟩, [
        ⟨⟨false,6177325454133⟩,⟨false,6178890724717⟩⟩,
        ⟨⟨true,500200583030⟩,⟨true,499736639898⟩⟩,
        ⟨⟨false,47049963009⟩,⟨false,47117276145⟩⟩, ⟨⟨true,4645654663⟩,⟨true,4636675215⟩⟩,
        ⟨⟨false,472454883⟩,⟨false,473608818⟩⟩, ⟨⟨true,49348511⟩,⟨true,49202870⟩⟩,
        ⟨⟨false,5208613⟩,⟨false,5227090⟩⟩, ⟨⟨true,560848⟩,⟨true,558185⟩⟩,
        ⟨⟨false,60276⟩,⟨false,61010⟩⟩, ⟨⟨true,6891⟩,⟨true,6379⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6200934424692⟩,⟨false,6202483843045⟩⟩,
        ⟨⟨true,502527268283⟩,⟨true,502063460025⟩⟩,
        ⟨⟨false,47287072005⟩,⟨false,47354505682⟩⟩, ⟨⟨true,4670375609⟩,⟨true,4661370070⟩⟩,
        ⟨⟨false,475069289⟩,⟨false,476227415⟩⟩, ⟨⟨true,49629392⟩,⟨true,49483170⟩⟩,
        ⟨⟨false,5238970⟩,⟨false,5257522⟩⟩, ⟨⟨true,564173⟩,⟨true,561505⟩⟩,
        ⟨⟨false,60640⟩,⟨false,61376⟩⟩, ⟨⟨true,6931⟩,⟨true,6418⟩⟩,
        ⟨⟨false,545⟩,⟨false,1029⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6253749056331⟩,⟨false,6255306266349⟩⟩, [
        ⟨⟨false,6230104951179⟩,⟨false,6231678104661⟩⟩,
        ⟨⟨true,498291496377⟩,⟨true,497824679787⟩⟩,
        ⟨⟨false,47120017893⟩,⟨false,47187527878⟩⟩, ⟨⟨true,4643047737⟩,⟨true,4634057539⟩⟩,
        ⟨⟨false,472553176⟩,⟨false,473707700⟩⟩, ⟨⟨true,49344779⟩,⟨true,49199066⟩⟩,
        ⟨⟨false,5208734⟩,⟨false,5227259⟩⟩, ⟨⟨true,560864⟩,⟨true,558153⟩⟩,
        ⟨⟨false,60260⟩,⟨false,61042⟩⟩, ⟨⟨true,6907⟩,⟨true,6347⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6253749056331⟩,⟨false,6255306266349⟩⟩,
        ⟨⟨true,500616874176⟩,⟨true,500150194129⟩⟩,
        ⟨⟨false,47357176204⟩,⟨false,47424806726⟩⟩, ⟨⟨true,4667766797⟩,⟨true,4658750508⟩⟩,
        ⟨⟨false,475167654⟩,⟨false,476326370⟩⟩, ⟨⟨true,49625657⟩,⟨true,49479363⟩⟩,
        ⟨⟨false,5239091⟩,⟨false,5257691⟩⟩, ⟨⟨true,564189⟩,⟨true,561473⟩⟩,
        ⟨⟨false,60624⟩,⟨false,61408⟩⟩, ⟨⟨true,6947⟩,⟨true,6386⟩⟩,
        ⟨⟨false,529⟩,⟨false,1061⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6289177016492⟩,⟨false,6290740964143⟩⟩, [
        ⟨⟨false,6265485771478⟩,⟨false,6267065746784⟩⟩,
        ⟨⟨true,496474046871⟩,⟨true,496005197700⟩⟩,
        ⟨⟨false,47214051343⟩,⟨false,47281756621⟩⟩, ⟨⟨true,4638147497⟩,⟨true,4629142701⟩⟩,
        ⟨⟨false,472810315⟩,⟨false,473965877⟩⟩, ⟨⟨true,49331215⟩,⟨true,49185389⟩⟩,
        ⟨⟨false,5209432⟩,⟨false,5228008⟩⟩, ⟨⟨true,560849⟩,⟨true,558090⟩⟩,
        ⟨⟨false,60244⟩,⟨false,61074⟩⟩, ⟨⟨true,6923⟩,⟨true,6315⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6289177016492⟩,⟨false,6290740964143⟩⟩,
        ⟨⟨true,498796968240⟩,⟨true,498328257531⟩⟩,
        ⟨⟨false,47451338569⟩,⟨false,47519164392⟩⟩, ⟨⟨true,4662859743⟩,⟨true,4653828847⟩⟩,
        ⟨⟨false,475425152⟩,⟨false,476584909⟩⟩, ⟨⟨true,49612073⟩,⟨true,49465668⟩⟩,
        ⟨⟨false,5239791⟩,⟨false,5258440⟩⟩, ⟨⟨true,564174⟩,⟨true,561410⟩⟩,
        ⟨⟨false,60608⟩,⟨false,61440⟩⟩, ⟨⟨true,6963⟩,⟨true,6354⟩⟩,
        ⟨⟨false,513⟩,⟨false,1093⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6312745247103⟩,⟨false,6314314689410⟩⟩, [
        ⟨⟨false,6289001439486⟩,⟨false,6290586978279⟩⟩,
        ⟨⟨true,494907194321⟩,⟨true,494436895186⟩⟩,
        ⟨⟨false,47318900434⟩,⟨false,47386781949⟩⟩, ⟨⟨true,4631100854⟩,⟨true,4622079128⟩⟩,
        ⟨⟨false,473285920⟩,⟨false,474442992⟩⟩, ⟨⟨true,49298999⟩,⟨true,49153004⟩⟩,
        ⟨⟨false,5211601⟩,⟨false,5230235⟩⟩, ⟨⟨true,560722⟩,⟨true,557915⟩⟩,
        ⟨⟨false,60230⟩,⟨false,61108⟩⟩, ⟨⟨true,6939⟩,⟨true,6283⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6312745247103⟩,⟨false,6314314689410⟩⟩,
        ⟨⟨true,497226583185⟩,⟨true,496756424335⟩⟩,
        ⟨⟨false,47556426090⟩,⟨false,47624428195⟩⟩, ⟨⟨true,4655796937⟩,⟨true,4646749098⟩⟩,
        ⟨⟨false,475901857⟩,⟨false,477063126⟩⟩, ⟨⟨true,49579782⟩,⟨true,49433208⟩⟩,
        ⟨⟨false,5241968⟩,⟨false,5260673⟩⟩, ⟨⟨true,564047⟩,⟨true,561235⟩⟩,
        ⟨⟨false,60594⟩,⟨false,61474⟩⟩, ⟨⟨true,6979⟩,⟨true,6322⟩⟩,
        ⟨⟨false,497⟩,⟨false,1125⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6328294042479⟩,⟨false,6329867782612⟩⟩, [
        ⟨⟨false,6304497890766⟩,⟨false,6306087779121⟩⟩,
        ⟨⟨true,493637171307⟩,⟨true,493165822342⟩⟩,
        ⟨⟨false,47423283397⟩,⟨false,47491315412⟩⟩, ⟨⟨true,4622496795⟩,⟨true,4613457486⟩⟩,
        ⟨⟨false,473997171⟩,⟨false,475156130⟩⟩, ⟨⟨true,49240058⟩,⟨true,49093829⟩⟩,
        ⟨⟨false,5216480⟩,⟨false,5235180⟩⟩, ⟨⟨true,560336⟩,⟨true,557480⟩⟩,
        ⟨⟨false,60240⟩,⟨false,61167⟩⟩, ⟨⟨true,6955⟩,⟨true,6251⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6328294042479⟩,⟨false,6329867782612⟩⟩,
        ⟨⟨true,495952245510⟩,⟨true,495481038522⟩⟩,
        ⟨⟨false,47661165725⟩,⟨false,47729318412⟩⟩, ⟨⟨true,4647163305⟩,⟨true,4638097868⟩⟩,
        ⟨⟨false,476615566⟩,⟨false,477778726⟩⟩, ⟨⟨true,49520635⟩,⟨true,49373824⟩⟩,
        ⟨⟨false,5246862⟩,⟨false,5265634⟩⟩, ⟨⟨true,563660⟩,⟨true,560799⟩⟩,
        ⟨⟨false,60605⟩,⟨false,61533⟩⟩, ⟨⟨true,6995⟩,⟨true,6290⟩⟩,
        ⟨⟨false,481⟩,⟨false,1157⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6338467192630⟩,⟨false,6340044188068⟩⟩, [
        ⟨⟨false,6314622807470⟩,⟨false,6316215987430⟩⟩,
        ⟨⟨true,492651573187⟩,⟨true,492179450692⟩⟩,
        ⟨⟨false,47519421314⟩,⟨false,47587577247⟩⟩, ⟨⟨true,4613099917⟩,⟨true,4604043644⟩⟩,
        ⟨⟨false,474917552⟩,⟨false,476078645⟩⟩, ⟨⟨true,49149748⟩,⟨true,49003218⟩⟩,
        ⟨⟨false,5225340⟩,⟨false,5244117⟩⟩, ⟨⟨true,559486⟩,⟨true,556578⟩⟩,
        ⟨⟨false,60302⟩,⟨false,61277⟩⟩, ⟨⟨true,6971⟩,⟨true,6219⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6338467192630⟩,⟨false,6340044188068⟩⟩,
        ⟨⟨true,494961932767⟩,⟨true,494489953490⟩⟩,
        ⟨⟨false,47757765410⟩,⟨false,47826042154⟩⟩, ⟨⟨true,4637721103⟩,⟨true,4628638671⟩⟩,
        ⟨⟨false,477540405⟩,⟨false,478705708⟩⟩, ⟨⟨true,49429884⟩,⟨true,49282776⟩⟩,
        ⟨⟨false,5255766⟩,⟨false,5274614⟩⟩, ⟨⟨true,562806⟩,⟨true,559893⟩⟩,
        ⟨⟨false,60668⟩,⟨false,61644⟩⟩, ⟨⟨true,7011⟩,⟨true,6258⟩⟩,
        ⟨⟨false,465⟩,⟨false,1189⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6345068091769⟩,⟨false,6346647489158⟩⟩, [
        ⟨⟨false,6321181748202⟩,⟨false,6322777353930⟩⟩,
        ⟨⟨true,491911762982⟩,⟨true,491439073053⟩⟩,
        ⟨⟨false,47602995953⟩,⟨false,47671251162⟩⟩, ⟨⟨true,4603644179⟩,⟨true,4594572395⟩⟩,
        ⟨⟨false,475989035⟩,⟨false,477152392⟩⟩, ⟨⟨true,49028160⟩,⟨true,48881282⟩⟩,
        ⟨⟨false,5239140⟩,⟨false,5258003⟩⟩, ⟨⟨true,557935⟩,⟨true,554976⟩⟩,
        ⟨⟨false,60457⟩,⟨false,61481⟩⟩, ⟨⟨true,6975⟩,⟨true,6174⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6345068091769⟩,⟨false,6346647489158⟩⟩,
        ⟨⟨true,494217375212⟩,⟨true,493744829201⟩⟩,
        ⟨⟨false,47841878002⟩,⟨false,47910254198⟩⟩, ⟨⟨true,4628204307⟩,⟨true,4619106317⟩⟩,
        ⟨⟨false,478618828⟩,⟨false,479786403⟩⟩, ⟨⟨true,49307508⟩,⟨true,49160049⟩⟩,
        ⟨⟨false,5269654⟩,⟨false,5288592⟩⟩, ⟨⟨true,561248⟩,⟨true,558280⟩⟩,
        ⟨⟨false,60824⟩,⟨false,61848⟩⟩, ⟨⟨true,7014⟩,⟨true,6213⟩⟩,
        ⟨⟨false,449⟩,⟨false,1221⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5333261181570⟩,⟨false,5339685123435⟩⟩, [
        ⟨⟨false,5300768574198⟩,⟨false,5307196959667⟩⟩,
        ⟨⟨true,586354886602⟩,⟨true,585202014324⟩⟩,
        ⟨⟨false,64692984444⟩,⟨false,64870111005⟩⟩, ⟨⟨true,7186405188⟩,⟨true,7161222041⟩⟩,
        ⟨⟨false,793759609⟩,⟨false,797177622⟩⟩, ⟨⟨true,88545698⟩,⟨true,88095802⟩⟩,
        ⟨⟨false,9789875⟩,⟨false,9847843⟩⟩, ⟨⟨true,1096662⟩,⟨true,1089283⟩⟩,
        ⟨⟨false,121336⟩,⟨false,122295⟩⟩, ⟨⟨true,13669⟩,⟨true,13515⟩⟩,
        ⟨⟨false,1485⟩,⟨false,1549⟩⟩, ⟨⟨true,197⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5333261181570⟩,⟨false,5339685123435⟩⟩,
        ⟨⟨true,589954002843⟩,⟨true,588798827878⟩⟩,
        ⟨⟨false,65091663307⟩,⟨false,65269359076⟩⟩, ⟨⟨true,7230751610⟩,⟨true,7205469970⟩⟩,
        ⟨⟨false,798676819⟩,⟨false,802109757⟩⟩, ⟨⟨true,89094939⟩,⟨true,88642936⟩⟩,
        ⟨⟨false,9850827⟩,⟨false,9909086⟩⟩, ⟨⟨true,1103499⟩,⟨true,1096085⟩⟩,
        ⟨⟨false,122093⟩,⟨false,123058⟩⟩, ⟨⟨true,13757⟩,⟨true,13602⟩⟩,
        ⟨⟨false,1497⟩,⟨false,1563⟩⟩, ⟨⟨true,199⟩,⟨true,142⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8705948052633⟩,⟨false,8715933719485⟩⟩, [
        ⟨⟨false,8657831388626⟩,⟨false,8667827579043⟩⟩,
        ⟨⟨true,909930728367⟩,⟨true,908168254951⟩⟩,
        ⟨⟨false,95819676229⟩,⟨false,96081654542⟩⟩, ⟨⟨true,10202386945⟩,⟨true,10166449704⟩⟩,
        ⟨⟨false,1084415605⟩,⟨false,1089125607⟩⟩, ⟨⟨true,116855277⟩,⟨true,116255373⟩⟩,
        ⟨⟨false,12522637⟩,⟨false,12597639⟩⟩, ⟨⟨true,1364218⟩,⟨true,1354909⟩⟩,
        ⟨⟨false,147183⟩,⟨false,148387⟩⟩, ⟨⟨true,16238⟩,⟨true,16011⟩⟩,
        ⟨⟨false,1705⟩,⟨false,1824⟩⟩, ⟨⟨true,247⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8705948052633⟩,⟨false,8715933719485⟩⟩,
        ⟨⟨true,915039028072⟩,⟨true,913273555360⟩⟩,
        ⟨⟨false,96364252241⟩,⟨false,96626993279⟩⟩, ⟨⟨true,10260899578⟩,⟨true,10224832680⟩⟩,
        ⟨⟨false,1090704578⟩,⟨false,1095433756⟩⟩, ⟨⟨true,117538397⟩,⟨true,116935855⟩⟩,
        ⟨⟨false,12596571⟩,⟨false,12671934⟩⟩, ⟨⟨true,1372328⟩,⟨true,1362976⟩⟩,
        ⟨⟨false,148064⟩,⟨false,149271⟩⟩, ⟨⟨true,16337⟩,⟨true,16111⟩⟩,
        ⟨⟨false,1717⟩,⟨false,1839⟩⟩, ⟨⟨true,249⟩,⟨true,140⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10820419633457⟩,⟨false,10832324532468⟩⟩, [
        ⟨⟨false,10765188591463⟩,⟨false,10777108855871⟩⟩,
        ⟨⟨true,1082896922546⟩,⟨true,1080818331036⟩⟩,
        ⟨⟨false,109999805580⟩,⟨false,110301026502⟩⟩,
        ⟨⟨true,11374244851⟩,⟨true,11333961372⟩⟩, ⟨⟨false,1180774076⟩,⟨false,1185936682⟩⟩,
        ⟨⟨true,124872223⟩,⟨true,124226928⟩⟩, ⟨⟨false,13183616⟩,⟨false,13263084⟩⟩,
        ⟨⟨true,1419594⟩,⟨true,1409824⟩⟩, ⟨⟨false,151737⟩,⟨false,153024⟩⟩,
        ⟨⟨true,16650⟩,⟨true,16365⟩⟩, ⟨⟨false,1710⟩,⟨false,1881⟩⟩, ⟨⟨true,279⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10820419633457⟩,⟨false,10832324532468⟩⟩,
        ⟨⟨true,1088591144431⟩,⟨true,1086509393199⟩⟩,
        ⟨⟨false,110592726736⟩,⟨false,110894770648⟩⟩,
        ⟨⟨true,11436765977⟩,⟨true,11396343886⟩⟩, ⟨⟨false,1187394687⟩,⟨false,1192577552⟩⟩,
        ⟨⟨true,125583027⟩,⟨true,124934971⟩⟩, ⟨⟨false,13259844⟩,⟨false,13339684⟩⟩,
        ⟨⟨true,1427893⟩,⟨true,1418083⟩⟩, ⟨⟨false,152633⟩,⟨false,153925⟩⟩,
        ⟨⟨true,16750⟩,⟨true,16468⟩⟩, ⟨⟨false,1722⟩,⟨false,1896⟩⟩, ⟨⟨true,281⟩,⟨true,124⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12134646504788⟩,⟨false,12147549364217⟩⟩, [
        ⟨⟨false,12076401914040⟩,⟨false,12089323276320⟩⟩,
        ⟨⟨true,1171652155730⟩,⟨true,1169412332670⟩⟩,
        ⟨⟨false,116008043224⟩,⟨false,116326703540⟩⟩,
        ⟨⟨true,11784832636⟩,⟨true,11742908495⟩⟩, ⟨⟨false,1208707488⟩,⟨false,1214013928⟩⟩,
        ⟨⟨true,126798905⟩,⟨true,126141487⟩⟩, ⟨⟨false,13315262⟩,⟨false,13395750⟩⟩,
        ⟨⟨true,1428774⟩,⟨true,1418889⟩⟩, ⟨⟨false,152342⟩,⟨false,153683⟩⟩,
        ⟨⟨true,16719⟩,⟨true,16384⟩⟩, ⟨⟨false,1694⟩,⟨false,1913⟩⟩, ⟨⟨true,311⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12134646504788⟩,⟨false,12147549364217⟩⟩,
        ⟨⟨true,1177551508376⟩,⟨true,1175308511385⟩⟩,
        ⟨⟨false,116614975098⟩,⟨false,116934475292⟩⟩,
        ⟨⟨true,11848316348⟩,⟨true,11806251319⟩⟩, ⟨⟨false,1215394140⟩,⟨false,1220721074⟩⟩,
        ⟨⟨true,127514281⟩,⟨true,126854089⟩⟩, ⟨⟨false,13391807⟩,⟨false,13472667⟩⟩,
        ⟨⟨true,1437097⟩,⟨true,1427168⟩⟩, ⟨⟨false,153240⟩,⟨false,154586⟩⟩,
        ⟨⟨true,16819⟩,⟨true,16487⟩⟩, ⟨⟨false,1706⟩,⟨false,1928⟩⟩, ⟨⟨true,313⟩,⟨true,108⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12944453440047⟩,⟨false,12957851180106⟩⟩, [
        ⟨⟨false,12885057341741⟩,⟨false,12898475327202⟩⟩,
        ⟨⟨true,1214691193797⟩,⟨true,1212370370797⟩⟩,
        ⟨⟨false,118303972975⟩,⟨false,118629973641⟩⟩,
        ⟨⟨true,11908824881⟩,⟨true,11866339198⟩⟩, ⟨⟨false,1215380789⟩,⟨false,1220726917⟩⟩,
        ⟨⟨true,127164347⟩,⟨true,126504219⟩⟩, ⟨⟨false,13335067⟩,⟨false,13415762⟩⟩,
        ⟨⟨true,1429896⟩,⟨true,1419954⟩⟩, ⟨⟨false,152379⟩,⟨false,153768⟩⟩,
        ⟨⟨true,16751⟩,⟨true,16368⟩⟩, ⟨⟨false,1678⟩,⟨false,1945⟩⟩, ⟨⟨true,343⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12944453440047⟩,⟨false,12957851180106⟩⟩,
        ⟨⟨true,1220652442799⟩,⟨true,1218328455451⟩⟩,
        ⟨⟨false,118914251825⟩,⟨false,119241096521⟩⟩,
        ⟨⟨true,11972491016⟩,⟨true,11929863959⟩⟩, ⟨⟨false,1222077383⟩,⟨false,1227444045⟩⟩,
        ⟨⟨true,127880272⟩,⟨true,127217369⟩⟩, ⟨⟨false,13411641⟩,⟨false,13492710⟩⟩,
        ⟨⟨true,1438222⟩,⟨true,1428234⟩⟩, ⟨⟨false,153277⟩,⟨false,154671⟩⟩,
        ⟨⟨true,16851⟩,⟨true,16471⟩⟩, ⟨⟨false,1690⟩,⟨false,1960⟩⟩, ⟨⟨true,345⟩,⟨true,92⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13439145908614⟩,⟨false,13452772660655⟩⟩, [
        ⟨⟨false,13379376053138⟩,⟨false,13393023877774⟩⟩,
        ⟨⟨true,1233810609220⟩,⟨true,1231449442469⟩⟩,
        ⟨⟨false,119048938940⟩,⟨false,119377794004⟩⟩,
        ⟨⟨true,11938399021⟩,⟨true,11895748138⟩⟩, ⟨⟨false,1216553730⟩,⟨false,1221908650⟩⟩,
        ⟨⟨true,127212035⟩,⟨true,126551432⟩⟩, ⟨⟨false,13336964⟩,⟨false,13417724⟩⟩,
        ⟨⟨true,1429999⟩,⟨true,1420008⟩⟩, ⟨⟨false,152363⟩,⟨false,153800⟩⟩,
        ⟨⟨true,16783⟩,⟨true,16352⟩⟩, ⟨⟨false,1662⟩,⟨false,1977⟩⟩, ⟨⟨true,375⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13439145908614⟩,⟨false,13452772660655⟩⟩,
        ⟨⟨true,1239786606920⟩,⟨true,1237422281747⟩⟩,
        ⟨⟨false,119659806261⟩,⟨false,119989506227⟩⟩,
        ⟨⟨true,12002088932⟩,⟨true,11959296594⟩⟩, ⟨⟨false,1223251288⟩,⟨false,1228626746⟩⟩,
        ⟨⟨true,127928002⟩,⟨true,127264623⟩⟩, ⟨⟨false,13413539⟩,⟨false,13494674⟩⟩,
        ⟨⟨true,1438325⟩,⟨true,1428288⟩⟩, ⟨⟨false,153261⟩,⟨false,154703⟩⟩,
        ⟨⟨true,16883⟩,⟨true,16455⟩⟩, ⟨⟨false,1674⟩,⟨false,1992⟩⟩, ⟨⟨true,377⟩,⟨true,76⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13738738977538⟩,⟨false,13752460052818⟩⟩, [
        ⟨⟨false,13678879909891⟩,⟨false,13692622369824⟩⟩,
        ⟨⟨true,1241015420399⟩,⟨true,1238634085294⟩⟩,
        ⟨⟨false,119226540480⟩,⟨false,119556358345⟩⟩,
        ⟨⟨true,11942944258⟩,⟨true,11900256557⟩⟩, ⟨⟨false,1216670816⟩,⟨false,1222027059⟩⟩,
        ⟨⟨true,127215199⟩,⟨true,126554513⟩⟩, ⟨⟨false,13337023⟩,⟨false,13417833⟩⟩,
        ⟨⟨true,1430031⟩,⟨true,1419992⟩⟩, ⟨⟨false,152347⟩,⟨false,153832⟩⟩,
        ⟨⟨true,16815⟩,⟨true,16336⟩⟩, ⟨⟨false,1646⟩,⟨false,2009⟩⟩, ⟨⟨true,407⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13738738977538⟩,⟨false,13752460052818⟩⟩,
        ⟨⟨true,1246993681185⟩,⟨true,1244609189075⟩⟩,
        ⟨⟨false,119837466614⟩,⟨false,120168129520⟩⟩,
        ⟨⟨true,12006635732⟩,⟨true,11963806571⟩⟩, ⟨⟨false,1223368416⟩,⟨false,1228745197⟩⟩,
        ⟨⟨true,127931166⟩,⟨true,127267706⟩⟩, ⟨⟨false,13413598⟩,⟨false,13494783⟩⟩,
        ⟨⟨true,1438357⟩,⟨true,1428272⟩⟩, ⟨⟨false,153245⟩,⟨false,154735⟩⟩,
        ⟨⟨true,16915⟩,⟨true,16439⟩⟩, ⟨⟨false,1658⟩,⟨false,2024⟩⟩, ⟨⟨true,409⟩,⟨true,60⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13918614007944⟩,⟨false,13932365087925⟩⟩, [
        ⟨⟨false,13858745483219⟩,⟨false,13872518011831⟩⟩,
        ⟨⟨true,1242698224728⟩,⟨true,1240306571134⟩⟩,
        ⟨⟨false,119245280484⟩,⟨false,119575317247⟩⟩,
        ⟨⟨true,11943179384⟩,⟨true,11900487627⟩⟩, ⟨⟨false,1216673808⟩,⟨false,1222030160⟩⟩,
        ⟨⟨true,127215268⟩,⟨true,126554532⟩⟩, ⟨⟨false,13337007⟩,⟨false,13417865⟩⟩,
        ⟨⟨true,1430063⟩,⟨true,1419976⟩⟩, ⟨⟨false,152331⟩,⟨false,153864⟩⟩,
        ⟨⟨true,16847⟩,⟨true,16320⟩⟩, ⟨⟨false,1630⟩,⟨false,2041⟩⟩, ⟨⟨true,439⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13918614007944⟩,⟨false,13932365087925⟩⟩,
        ⟨⟨true,1248676602075⟩,⟨true,1246281791458⟩⟩,
        ⟨⟨false,119856208139⟩,⟨false,120187089950⟩⟩,
        ⟨⟨true,12006870876⟩,⟨true,11964037660⟩⟩, ⟨⟨false,1223371409⟩,⟨false,1228748298⟩⟩,
        ⟨⟨true,127931235⟩,⟨true,127267725⟩⟩, ⟨⟨false,13413582⟩,⟨false,13494815⟩⟩,
        ⟨⟨true,1438389⟩,⟨true,1428256⟩⟩, ⟨⟨false,153229⟩,⟨false,154767⟩⟩,
        ⟨⟨true,16947⟩,⟨true,16423⟩⟩, ⟨⟨false,1642⟩,⟨false,2056⟩⟩, ⟨⟨true,441⟩,⟨true,44⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14025672852488⟩,⟨false,14039440791899⟩⟩, [
        ⟨⟨false,13965801763310⟩,⟨false,13979591177228⟩⟩,
        ⟨⟨true,1242118036886⟩,⟨true,1239720441883⟩⟩,
        ⟨⟨false,119250347149⟩,⟨false,119580456415⟩⟩,
        ⟨⟨true,11943129620⟩,⟨true,11900436815⟩⟩, ⟨⟨false,1216674315⟩,⟨false,1222030724⟩⟩,
        ⟨⟨true,127215283⟩,⟨true,126554499⟩⟩, ⟨⟨false,13336991⟩,⟨false,13417897⟩⟩,
        ⟨⟨true,1430080⟩,⟨true,1419945⟩⟩, ⟨⟨false,152315⟩,⟨false,153896⟩⟩,
        ⟨⟨true,16864⟩,⟨true,16289⟩⟩, ⟨⟨false,1614⟩,⟨false,2073⟩⟩, ⟨⟨true,456⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14025672852488⟩,⟨false,14039440791899⟩⟩,
        ⟨⟨true,1248096388974⟩,⟨true,1245695637178⟩⟩,
        ⟨⟨false,119861275069⟩,⟨false,120192229386⟩⟩,
        ⟨⟨true,12006821109⟩,⟨true,11963986844⟩⟩, ⟨⟨false,1223371916⟩,⟨false,1228748862⟩⟩,
        ⟨⟨true,127931250⟩,⟨true,127267692⟩⟩, ⟨⟨false,13413566⟩,⟨false,13494847⟩⟩,
        ⟨⟨true,1438406⟩,⟨true,1428225⟩⟩, ⟨⟨false,153213⟩,⟨false,154799⟩⟩,
        ⟨⟨true,16964⟩,⟨true,16392⟩⟩, ⟨⟨false,1626⟩,⟨false,2088⟩⟩, ⟨⟨true,458⟩,⟨true,13⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14088838434796⟩,⟨false,14102626317306⟩⟩, [
        ⟨⟨false,14028953720514⟩,⟨false,14042763145416⟩⟩,
        ⟨⟨true,1240837773701⟩,⟨true,1238436227276⟩⟩,
        ⟨⟨false,119277451378⟩,⟨false,119607710019⟩⟩,
        ⟨⟨true,11942532767⟩,⟨true,11899835069⟩⟩, ⟨⟨false,1216687904⟩,⟨false,1222044497⟩⟩,
        ⟨⟨true,127214989⟩,⟨true,126554152⟩⟩, ⟨⟨false,13336978⟩,⟨false,13417932⟩⟩,
        ⟨⟨true,1430096⟩,⟨true,1419913⟩⟩, ⟨⟨false,152299⟩,⟨false,153928⟩⟩,
        ⟨⟨true,16880⟩,⟨true,16257⟩⟩, ⟨⟨false,1598⟩,⟨false,2105⟩⟩, ⟨⟨true,472⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14088838434796⟩,⟨false,14102626317306⟩⟩,
        ⟨⟨true,1246815825705⟩,⟨true,1244411123280⟩⟩,
        ⟨⟨false,119888386143⟩,⟨false,120219489828⟩⟩,
        ⟨⟨true,12006224095⟩,⟨true,11963384937⟩⟩, ⟨⟨false,1223385509⟩,⟨false,1228762639⟩⟩,
        ⟨⟨true,127930955⟩,⟨true,127267345⟩⟩, ⟨⟨false,13413553⟩,⟨false,13494882⟩⟩,
        ⟨⟨true,1438422⟩,⟨true,1428193⟩⟩, ⟨⟨false,153197⟩,⟨false,154831⟩⟩,
        ⟨⟨true,16980⟩,⟨true,16360⟩⟩, ⟨⟨false,1610⟩,⟨false,2120⟩⟩, ⟨⟨true,474⟩,⟨false,19⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14125785516735⟩,⟨false,14139591078156⟩⟩, [
        ⟨⟨false,14065877494768⟩,⟨false,14079704667745⟩⟩,
        ⟨⟨true,1239537821310⟩,⟨true,1237133530118⟩⟩,
        ⟨⟨false,119323894409⟩,⟨false,119654328416⟩⟩,
        ⟨⟨true,11940849392⟩,⟨true,11898142693⟩⟩, ⟨⟨false,1216749749⟩,⟨false,1222106814⟩⟩,
        ⟨⟨true,127212707⟩,⟨true,126551804⟩⟩, ⟨⟨false,13337042⟩,⟨false,13418046⟩⟩,
        ⟨⟨true,1430112⟩,⟨true,1419881⟩⟩, ⟨⟨false,152283⟩,⟨false,153960⟩⟩,
        ⟨⟨true,16896⟩,⟨true,16225⟩⟩, ⟨⟨false,1582⟩,⟨false,2137⟩⟩, ⟨⟨true,488⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14125785516735⟩,⟨false,14139591078156⟩⟩,
        ⟨⟨true,1245515028568⟩,⟨true,1243107582420⟩⟩,
        ⟨⟨false,119934860223⟩,⟨false,120266139279⟩⟩,
        ⟨⟨true,12004539565⟩,⟨true,11961691403⟩⟩, ⟨⟨false,1223447399⟩,⟨false,1228824999⟩⟩,
        ⟨⟨true,127928673⟩,⟨true,127264995⟩⟩, ⟨⟨false,13413618⟩,⟨false,13494996⟩⟩,
        ⟨⟨true,1438438⟩,⟨true,1428161⟩⟩, ⟨⟨false,153181⟩,⟨false,154863⟩⟩,
        ⟨⟨true,16996⟩,⟨true,16328⟩⟩, ⟨⟨false,1594⟩,⟨false,2152⟩⟩, ⟨⟨true,490⟩,⟨false,51⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14147210548251⟩,⟨false,14161029945454⟩⟩, [
        ⟨⟨false,14087275259982⟩,⟨false,14101116322487⟩⟩,
        ⟨⟨true,1238463230595⟩,⟨true,1236056990713⟩⟩,
        ⟨⟨false,119378253416⟩,⟨false,119708855886⟩⟩,
        ⟨⟨true,11938079427⟩,⟨true,11895360731⟩⟩, ⟨⟨false,1216891898⟩,⟨false,1222249788⟩⟩,
        ⟨⟨true,127205383⟩,⟨true,126544384⟩⟩, ⟨⟨false,13337400⟩,⟨false,13418456⟩⟩,
        ⟨⟨true,1430116⟩,⟨true,1419837⟩⟩, ⟨⟨false,152267⟩,⟨false,153992⟩⟩,
        ⟨⟨true,16912⟩,⟨true,16193⟩⟩, ⟨⟨false,1566⟩,⟨false,2169⟩⟩, ⟨⟨true,504⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14147210548251⟩,⟨false,14161029945454⟩⟩,
        ⟨⟨true,1244439048500⟩,⟨true,1242029654565⟩⟩,
        ⟨⟨false,119989290539⟩,⟨false,120320738099⟩⟩,
        ⟨⟨true,12001765912⟩,⟨true,11958905748⟩⟩, ⟨⟨false,1223589739⟩,⟨false,1228968166⟩⟩,
        ⟨⟨true,127921339⟩,⟨true,127257563⟩⟩, ⟨⟨false,13413976⟩,⟨false,13495407⟩⟩,
        ⟨⟨true,1438442⟩,⟨true,1428117⟩⟩, ⟨⟨false,153165⟩,⟨false,154895⟩⟩,
        ⟨⟨true,17012⟩,⟨true,16296⟩⟩, ⟨⟨false,1578⟩,⟨false,2184⟩⟩, ⟨⟨true,506⟩,⟨false,83⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14159527535156⟩,⟨false,14173357002504⟩⟩, [
        ⟨⟨false,14099565836835⟩,⟨false,14113417004679⟩⟩,
        ⟨⟨true,1237660516876⟩,⟨true,1235252865261⟩⟩,
        ⟨⟨false,119430907223⟩,⟨false,119761656846⟩⟩,
        ⟨⟨true,11934610451⟩,⟨true,11891878474⟩⟩, ⟨⟨false,1217121428⟩,⟨false,1222480461⟩⟩,
        ⟨⟨true,127190151⟩,⟨true,126529015⟩⟩, ⟨⟨false,13338396⟩,⟨false,13419505⟩⟩,
        ⟨⟨true,1430071⟩,⟨true,1419744⟩⟩, ⟨⟨false,152251⟩,⟨false,154024⟩⟩,
        ⟨⟨true,16928⟩,⟨true,16161⟩⟩, ⟨⟨false,1550⟩,⟨false,2201⟩⟩, ⟨⟨true,520⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14159527535156⟩,⟨false,14173357002504⟩⟩,
        ⟨⟨true,1243634594771⟩,⟨true,1241223789684⟩⟩,
        ⟨⟨false,120042059480⟩,⟨false,120373654275⟩⟩,
        ⟨⟨true,11998289284⟩,⟨true,11955415826⟩⟩, ⟨⟨false,1223819782⟩,⟨false,1229199349⟩⟩,
        ⟨⟨true,127906074⟩,⟨true,127242162⟩⟩, ⟨⟨false,13414974⟩,⟨false,13496458⟩⟩,
        ⟨⟨true,1438397⟩,⟨true,1428024⟩⟩, ⟨⟨false,153149⟩,⟨false,154927⟩⟩,
        ⟨⟨true,17028⟩,⟨true,16264⟩⟩, ⟨⟨false,1562⟩,⟨false,2216⟩⟩, ⟨⟨true,522⟩,⟨false,115⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14166547406834⟩,⟨false,14180383851310⟩⟩, [
        ⟨⟨false,14106562904986⟩,⟨false,14120421069506⟩⟩,
        ⟨⟨true,1237097388874⟩,⟨true,1234688719387⟩⟩,
        ⟨⟨false,119476359282⟩,⟨false,119807230016⟩⟩,
        ⟨⟨true,11930931211⟩,⟨true,11888186099⟩⟩, ⟨⟨false,1217420116⟩,⟨false,1222780501⟩⟩,
        ⟨⟨true,127165852⟩,⟨true,126504541⟩⟩, ⟨⟨false,13340356⟩,⟨false,13421526⟩⟩,
        ⟨⟨true,1429933⟩,⟨true,1419558⟩⟩, ⟨⟨false,152239⟩,⟨false,154061⟩⟩,
        ⟨⟨true,16944⟩,⟨true,16129⟩⟩, ⟨⟨false,1534⟩,⟨false,2233⟩⟩, ⟨⟨true,536⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14166547406834⟩,⟨false,14180383851310⟩⟩,
        ⟨⟨true,1243069620812⟩,⟨true,1240657797861⟩⟩,
        ⟨⟨false,120087661395⟩,⟨false,120419377451⟩⟩,
        ⟨⟨true,11994597840⟩,⟨true,11951711227⟩⟩, ⟨⟨false,1224119465⟩,⟨false,1229500389⟩⟩,
        ⟨⟨true,127881695⟩,⟨true,127217606⟩⟩, ⟨⟨false,13416944⟩,⟨false,13498485⟩⟩,
        ⟨⟨true,1438259⟩,⟨true,1427837⟩⟩, ⟨⟨false,153137⟩,⟨false,154964⟩⟩,
        ⟨⟨true,17044⟩,⟨true,16232⟩⟩, ⟨⟨false,1546⟩,⟨false,2248⟩⟩, ⟨⟨true,538⟩,⟨false,147⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14170513798060⟩,⟨false,14184354902123⟩⟩, [
        ⟨⟨false,14110511098273⟩,⟨false,14124373931021⟩⟩,
        ⟨⟨true,1236719439454⟩,⟨true,1234310050204⟩⟩,
        ⟨⟨false,119512614377⟩,⟨false,119843580995⟩⟩,
        ⟨⟨true,11927446262⟩,⟨true,11884689116⟩⟩, ⟨⟨false,1217755787⟩,⟨false,1223117629⟩⟩,
        ⟨⟨true,127133473⟩,⟨true,126471952⟩⟩, ⟨⟨false,13343465⟩,⟨false,13424703⟩⟩,
        ⟨⟨true,1429654⟩,⟨true,1419229⟩⟩, ⟨⟨false,152245⟩,⟨false,154115⟩⟩,
        ⟨⟨true,16960⟩,⟨true,16097⟩⟩, ⟨⟨false,1518⟩,⟨false,2265⟩⟩, ⟨⟨true,552⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14170513798060⟩,⟨false,14184354902123⟩⟩,
        ⟨⟨true,1242689922088⟩,⟨true,1240277378891⟩⟩,
        ⟨⟨false,120124084992⟩,⟨false,120455897112⟩⟩,
        ⟨⟨true,11991096627⟩,⟨true,11948197948⟩⟩, ⟨⟨false,1224456710⟩,⟨false,1229839092⟩⟩,
        ⟨⟨true,127849163⟩,⟨true,127184864⟩⟩, ⟨⟨false,13420070⟩,⟨false,13501677⟩⟩,
        ⟨⟨true,1437978⟩,⟨true,1427505⟩⟩, ⟨⟨false,153143⟩,⟨false,155018⟩⟩,
        ⟨⟨true,17060⟩,⟨true,16200⟩⟩, ⟨⟨false,1530⟩,⟨false,2280⟩⟩, ⟨⟨true,554⟩,⟨false,179⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14172735591111⟩,⟨false,14186579717160⟩⟩, [
        ⟨⟨false,14112719192848⟩,⟨false,14126585049546⟩⟩,
        ⟨⟨true,1236474229615⟩,⟨true,1234064342505⟩⟩,
        ⟨⟨false,119539887420⟩,⟨false,119870927799⟩⟩,
        ⟨⟨true,11924408172⟩,⟨true,11881640631⟩⟩, ⟨⟨false,1218094729⟩,⟨false,1223458010⟩⟩,
        ⟨⟨true,127095621⟩,⟨true,126433869⟩⟩, ⟨⟨false,13347680⟩,⟨false,13428991⟩⟩,
        ⟨⟨true,1429203⟩,⟨true,1418726⟩⟩, ⟨⟨false,152274⟩,⟨false,154192⟩⟩,
        ⟨⟨true,16976⟩,⟨true,16065⟩⟩, ⟨⟨false,1502⟩,⟨false,2297⟩⟩, ⟨⟨true,568⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14172735591111⟩,⟨false,14186579717160⟩⟩,
        ⟨⟨true,1242443186261⟩,⟨true,1240030144387⟩⟩,
        ⟨⟨false,120151528293⟩,⟨false,120483414387⟩⟩,
        ⟨⟨true,11988039513⟩,⟨true,11945130398⟩⟩, ⟨⟨false,1224797782⟩,⟨false,1230181610⟩⟩,
        ⟨⟨true,127811069⟩,⟨true,127146540⟩⟩, ⟨⟨false,13424313⟩,⟨false,13505989⟩⟩,
        ⟨⟨true,1437523⟩,⟨true,1427000⟩⟩, ⟨⟨false,153172⟩,⟨false,155095⟩⟩,
        ⟨⟨true,17076⟩,⟨true,16168⟩⟩, ⟨⟨false,1514⟩,⟨false,2312⟩⟩, ⟨⟨true,570⟩,⟨false,211⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,58902408631⟩,⟨false,68719476736⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,58902408631⟩,⟨false,68719476736⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z59B0
