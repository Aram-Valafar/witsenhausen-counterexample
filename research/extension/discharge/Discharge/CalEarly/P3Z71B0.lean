import Discharge.CalEarly.P3Z71D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z71B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z71D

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

private def midA : Iv := ⟨⟨false,22623732587087⟩,⟨false,22625770444764⟩⟩
private def halfA : Iv := ⟨⟨false,4013196261438⟩,⟨false,4013259442499⟩⟩
private def midB : Iv := ⟨⟨false,30704492038471⟩,⟨false,30705542557839⟩⟩
private def halfB : Iv := ⟨⟨false,4066512670577⟩,⟨false,4067563189945⟩⟩
private def midDiff : Iv := ⟨⟨true,8080759451387⟩,⟨true,8079772113073⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139123371548⟩,⟨true,4139068753980⟩⟩,
    ⟨⟨false,132020236242⟩,⟨false,132021158746⟩⟩, ⟨⟨false,1177021713⟩,⟨false,1177112535⟩⟩,
    ⟨⟨true,13616610⟩,⟨true,13616485⟩⟩, ⟨⟨true,1045213⟩,⟨true,1045121⟩⟩,
    ⟨⟨false,10916⟩,⟨false,10920⟩⟩, ⟨⟨false,1356⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139069780298⟩,⟨false,4139122381103⟩⟩,
    ⟨⟨false,129155477337⟩,⟨false,129191475407⟩⟩, ⟨⟨false,1406541847⟩,⟨false,1407210103⟩⟩,
    ⟨⟨true,11522638⟩,⟨true,11510181⟩⟩, ⟨⟨true,1216370⟩,⟨true,1215117⟩⟩,
    ⟨⟨false,4477⟩,⟨false,4500⟩⟩, ⟨⟨false,1793⟩,⟨false,1801⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1824469889663⟩,⟨false,1825069549349⟩⟩, [
        ⟨⟨false,1813022061419⟩,⟨false,1813627520916⟩⟩,
        ⟨⟨true,203352090426⟩,⟨true,203187130039⟩⟩,
        ⟨⟨false,22802711758⟩,⟨false,22832354137⟩⟩, ⟨⟨true,2567138787⟩,⟨true,2562530546⟩⟩,
        ⟨⟨false,288361970⟩,⟨false,289027260⟩⟩, ⟨⟨true,32584609⟩,⟨true,32492745⟩⟩,
        ⟨⟨false,3666108⟩,⟨false,3678446⟩⟩, ⟨⟨true,415813⟩,⟨true,414168⟩⟩,
        ⟨⟨false,46836⟩,⟨false,47077⟩⟩, ⟨⟨true,5358⟩,⟨true,5283⟩⟩,
        ⟨⟨false,577⟩,⟨false,629⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1824469889663⟩,⟨false,1825069549349⟩⟩,
        ⟨⟨true,204638578215⟩,⟨true,204473628018⟩⟩,
        ⟨⟨false,22947482744⟩,⟨false,22977197638⟩⟩, ⟨⟨true,2583468415⟩,⟨true,2578843541⟩⟩,
        ⟨⟨false,290202566⟩,⟨false,290870705⟩⟩, ⟨⟨true,32792988⟩,⟨true,32700690⟩⟩,
        ⟨⟨false,3689630⟩,⟨false,3702033⟩⟩, ⟨⟨true,418485⟩,⟨true,416830⟩⟩,
        ⟨⟨false,47138⟩,⟨false,47379⟩⟩, ⟨⟨true,5389⟩,⟨true,5317⟩⟩,
        ⟨⟨false,582⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3153275693083⟩,⟨false,3154261627923⟩⟩, [
        ⟨⟨false,3135502120783⟩,⟨false,3136498046018⟩⟩,
        ⟨⟨true,332470347464⟩,⟨true,332196525150⟩⟩,
        ⟨⟨false,35410792713⟩,⟨false,35458158251⟩⟩, ⟨⟨true,3804006633⟩,⟨true,3796952990⟩⟩,
        ⟨⟨false,409437366⟩,⟨false,410413830⟩⟩, ⟨⟨true,44518724⟩,⟨true,44389087⟩⟩,
        ⟨⟨false,4837006⟩,⟨false,4853815⟩⟩, ⟨⟨true,531787⟩,⟨true,529595⟩⟩,
        ⟨⟨false,58215⟩,⟨false,58558⟩⟩, ⟨⟨true,6516⟩,⟨true,6387⟩⟩,
        ⟨⟨false,666⟩,⟨false,766⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3153275693083⟩,⟨false,3154261627923⟩⟩,
        ⟨⟨true,334376122676⟩,⟨true,334102363990⟩⟩,
        ⟨⟨false,35616310752⟩,⟨false,35663779365⟩⟩, ⟨⟨true,3826311655⟩,⟨true,3819234782⟩⟩,
        ⟨⟨false,411865451⟩,⟨false,412845780⟩⟩, ⟨⟨true,44785160⟩,⟨true,44654958⟩⟩,
        ⟨⟨false,4866247⟩,⟨false,4883139⟩⟩, ⟨⟨true,535028⟩,⟨true,532822⟩⟩,
        ⟨⟨false,58574⟩,⟨false,58915⟩⟩, ⟨⟨true,6553⟩,⟨true,6427⟩⟩,
        ⟨⟨false,671⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4113057711419⟩,⟨false,4114286238629⟩⟩, [
        ⟨⟨false,4091974447039⟩,⟨false,4093215809366⟩⟩,
        ⟨⟨true,411892124093⟩,⟨true,411546782791⟩⟩,
        ⟨⟨false,42010640966⟩,⟨false,42068328998⟩⟩, ⟨⟨true,4355560687⟩,⟨true,4347271553⟩⟩,
        ⟨⟨false,455438735⟩,⟨false,456550678⟩⟩, ⟨⟨true,48387494⟩,⟨true,48243706⟩⟩,
        ⟨⟨false,5160749⟩,⟨false,5179021⟩⟩, ⟨⟨true,559199⟩,⟨true,556837⟩⟩,
        ⟨⟨false,60490⟩,⟨false,60898⟩⟩, ⟨⟨true,6737⟩,⟨true,6557⟩⟩,
        ⟨⟨false,658⟩,⟨false,807⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4113057711419⟩,⟨false,4114286238629⟩⟩,
        ⟨⟨true,414073826251⟩,⟨true,413728597285⟩⟩,
        ⟨⟨false,42239228101⟩,⟨false,42297031299⟩⟩, ⟨⟨true,4379801178⟩,⟨true,4371486406⟩⟩,
        ⟨⟨false,458029186⟩,⟨false,459145311⟩⟩, ⟨⟨true,48667638⟩,⟨true,48523244⟩⟩,
        ⟨⟨false,5191147⟩,⟨false,5209502⟩⟩, ⟨⟨true,562538⟩,⟨true,560162⟩⟩,
        ⟨⟨false,60858⟩,⟨false,61259⟩⟩, ⟨⟨true,6774⟩,⟨true,6599⟩⟩,
        ⟨⟨false,663⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4800553399091⟩,⟨false,4801929647869⟩⟩, [
        ⟨⟨false,4777859882036⟩,⟨false,4779250776667⟩⟩,
        ⟨⟨true,458786414064⟩,⟨true,458394165138⟩⟩,
        ⟨⟨false,45222602041⟩,⟨false,45286104841⟩⟩, ⟨⟨true,4577187787⟩,⟨true,4568313876⟩⟩,
        ⟨⟨false,470706066⟩,⟨false,471871579⟩⟩, ⟨⟨true,49450422⟩,⟨true,49301947⟩⟩,
        ⟨⟨false,5234337⟩,⟨false,5253033⟩⟩, ⟨⟨true,564390⟩,⟨true,561951⟩⟩,
        ⟨⟨false,60825⟩,⟨false,61285⟩⟩, ⟨⟨true,6786⟩,⟨true,6558⟩⟩,
        ⟨⟨false,642⟩,⟨false,839⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4800553399091⟩,⟨false,4801929647869⟩⟩,
        ⟨⟨true,461078900410⟩,⟨true,460686795364⟩⟩,
        ⟨⟨false,45458843237⟩,⟨false,45522465643⟩⟩, ⟨⟨true,4601959603⟩,⟨true,4593059276⟩⟩,
        ⟨⟨false,473333414⟩,⟨false,474503205⟩⟩, ⟨⟨true,49733144⟩,⟨true,49584062⟩⟩,
        ⟨⟨false,5264916⟩,⟨false,5283697⟩⟩, ⟨⟨true,567742⟩,⟨true,565290⟩⟩,
        ⟨⟨false,61195⟩,⟨false,61647⟩⟩, ⟨⟨true,6823⟩,⟨true,6600⟩⟩,
        ⟨⟨false,647⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5288928623043⟩,⟨false,5290391327543⟩⟩, [
        ⟨⟨false,5265529062703⟩,⟨false,5267007478972⟩⟩,
        ⟨⟨true,484943351860⟩,⟨true,484520317723⟩⟩,
        ⟨⟨false,46631017222⟩,⟨false,46697642126⟩⟩, ⟨⟨true,4653825683⟩,⟨true,4644700052⟩⟩,
        ⟨⟨false,474873170⟩,⟨false,476057104⟩⟩, ⟨⟨true,49680320⟩,⟨true,49530538⟩⟩,
        ⟨⟨false,5246930⟩,⟨false,5265745⟩⟩, ⟨⟨true,565119⟩,⟨true,562625⟩⟩,
        ⟨⟨false,60840⟩,⟨false,61348⟩⟩, ⟨⟨true,6818⟩,⟨true,6542⟩⟩,
        ⟨⟨false,626⟩,⟨false,871⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5288928623043⟩,⟨false,5290391327543⟩⟩,
        ⟨⟨true,487274114823⟩,⟨true,486851240632⟩⟩,
        ⟨⟨false,46869347414⟩,⟨false,46936093399⟩⟩, ⟨⟨true,4678712319⟩,⟨true,4669560052⟩⟩,
        ⟨⟨false,477506840⟩,⟨false,478695072⟩⟩, ⟨⟨true,49963394⟩,⟨true,49813002⟩⟩,
        ⟨⟨false,5277528⟩,⟨false,5296426⟩⟩, ⟨⟨true,568472⟩,⟨true,565965⟩⟩,
        ⟨⟨false,61210⟩,⟨false,61710⟩⟩, ⟨⟨true,6855⟩,⟨true,6584⟩⟩,
        ⟨⟨false,631⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5632980192558⟩,⟨false,5634490800229⟩⟩, [
        ⟨⟨false,5609318288955⟩,⟨false,5610845170553⟩⟩,
        ⟨⟨true,498294459179⟩,⟨true,497851145672⟩⟩,
        ⟨⟨false,47154156318⟩,⟨false,47222334037⟩⟩, ⟨⟨true,4674683158⟩,⟨true,4665464432⟩⟩,
        ⟨⟨false,475706192⟩,⟨false,476895207⟩⟩, ⟨⟨true,49714350⟩,⟨true,49564276⟩⟩,
        ⟨⟨false,5248288⟩,⟨false,5267161⟩⟩, ⟨⟨true,565200⟩,⟨true,562657⟩⟩,
        ⟨⟨false,60824⟩,⟨false,61380⟩⟩, ⟨⟨true,6850⟩,⟨true,6526⟩⟩,
        ⟨⟨false,610⟩,⟨false,903⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5632980192558⟩,⟨false,5634490800229⟩⟩,
        ⟨⟨true,500635628737⟩,⟨true,500192481351⟩⟩,
        ⟨⟨false,47392904251⟩,⟨false,47461203474⟩⟩, ⟨⟨true,4699586767⟩,⟨true,4690341360⟩⟩,
        ⟨⟨false,478340551⟩,⟨false,479533867⟩⟩, ⟨⟨true,49997453⟩,⟨true,49846769⟩⟩,
        ⟨⟨false,5278887⟩,⟨false,5297844⟩⟩, ⟨⟨true,568553⟩,⟨true,565997⟩⟩,
        ⟨⟨false,61194⟩,⟨false,61742⟩⟩, ⟨⟨true,6887⟩,⟨true,6568⟩⟩,
        ⟨⟨false,615⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5873349901513⟩,⟨false,5874884903041⟩⟩, [
        ⟨⟨false,5849616814017⟩,⟨false,5851168332901⟩⟩,
        ⟨⟨true,504053554936⟩,⟨true,503596790145⟩⟩,
        ⟨⟨false,47295924003⟩,⟨false,47364768113⟩⟩, ⟨⟨true,4678306073⟩,⟨true,4669061489⟩⟩,
        ⟨⟨false,475799677⟩,⟨false,476989641⟩⟩, ⟨⟨true,49716883⟩,⟨true,49566736⟩⟩,
        ⟨⟨false,5248331⟩,⟨false,5267252⟩⟩, ⟨⟨true,565232⟩,⟨true,562641⟩⟩,
        ⟨⟨false,60808⟩,⟨false,61412⟩⟩, ⟨⟨true,6882⟩,⟨true,6510⟩⟩,
        ⟨⟨false,594⟩,⟨false,935⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5873349901513⟩,⟨false,5874884903041⟩⟩,
        ⟨⟨true,506396529088⟩,⟨true,505939931826⟩⟩,
        ⟨⟨false,47534718881⟩,⟨false,47603684582⟩⟩, ⟨⟨true,4703210930⟩,⟨true,4693939660⟩⟩,
        ⟨⟨false,478434067⟩,⟨false,479628335⟩⟩, ⟨⟨true,49999987⟩,⟨true,49849230⟩⟩,
        ⟨⟨false,5278930⟩,⟨false,5297935⟩⟩, ⟨⟨true,568585⟩,⟨true,565981⟩⟩,
        ⟨⟨false,61178⟩,⟨false,61774⟩⟩, ⟨⟨true,6919⟩,⟨true,6552⟩⟩,
        ⟨⟨false,599⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6039891299290⟩,⟨false,6041436923479⟩⟩, [
        ⟨⟨false,6016149892780⟩,⟨false,6017712091618⟩⟩,
        ⟨⟨true,505557505672⟩,⟨true,505091731164⟩⟩,
        ⟨⟨false,47312410687⟩,⟨false,47381441623⟩⟩, ⟨⟨true,4678510793⟩,⟨true,4669262782⟩⟩,
        ⟨⟨false,475802265⟩,⟨false,476992325⟩⟩, ⟨⟨true,49716946⟩,⟨true,49566750⟩⟩,
        ⟨⟨false,5248315⟩,⟨false,5267284⟩⟩, ⟨⟨true,565264⟩,⟨true,562625⟩⟩,
        ⟨⟨false,60792⟩,⟨false,61444⟩⟩, ⟨⟨true,6914⟩,⟨true,6494⟩⟩,
        ⟨⟨false,578⟩,⟨false,967⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6039891299290⟩,⟨false,6041436923479⟩⟩,
        ⟨⟨true,507900581328⟩,⟨true,507434974354⟩⟩,
        ⟨⟨false,47551206880⟩,⟨false,47620359414⟩⟩, ⟨⟨true,4703415665⟩,⟨true,4694140970⟩⟩,
        ⟨⟨false,478436655⟩,⟨false,479631019⟩⟩, ⟨⟨true,50000050⟩,⟨true,49849244⟩⟩,
        ⟨⟨false,5278914⟩,⟨false,5297967⟩⟩, ⟨⟨true,568617⟩,⟨true,565965⟩⟩,
        ⟨⟨false,61162⟩,⟨false,61806⟩⟩, ⟨⟨true,6951⟩,⟨true,6536⟩⟩,
        ⟨⟨false,583⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6154322076981⟩,⟨false,6155874957940⟩⟩, [
        ⟨⟨false,6130577530713⟩,⟨false,6132147015370⟩⟩,
        ⟨⟨true,504874280911⟩,⟨true,504402387563⟩⟩,
        ⟨⟨false,47318619815⟩,⟨false,47387733113⟩⟩, ⟨⟨true,4678447097⟩,⟨true,4669197838⟩⟩,
        ⟨⟨false,475802948⟩,⟨false,476993068⟩⟩, ⟨⟨true,49716959⟩,⟨true,49566715⟩⟩,
        ⟨⟨false,5248299⟩,⟨false,5267316⟩⟩, ⟨⟨true,565281⟩,⟨true,562594⟩⟩,
        ⟨⟨false,60776⟩,⟨false,61476⟩⟩, ⟨⟨true,6931⟩,⟨true,6463⟩⟩,
        ⟨⟨false,562⟩,⟨false,999⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6154322076981⟩,⟨false,6155874957940⟩⟩,
        ⟨⟨true,507217324267⟩,⟨true,506745598735⟩⟩,
        ⟨⟨false,47557416361⟩,⟨false,47626651261⟩⟩, ⟨⟨true,4703351966⟩,⟨true,4694076022⟩⟩,
        ⟨⟨false,478437338⟩,⟨false,479631762⟩⟩, ⟨⟨true,50000063⟩,⟨true,49849209⟩⟩,
        ⟨⟨false,5278898⟩,⟨false,5297999⟩⟩, ⟨⟨true,568634⟩,⟨true,565934⟩⟩,
        ⟨⟨false,61146⟩,⟨false,61838⟩⟩, ⟨⟨true,6968⟩,⟨true,6505⟩⟩,
        ⟨⟨false,567⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6232294415130⟩,⟨false,6233855522245⟩⟩, [
        ⟨⟨false,6208531796239⟩,⟨false,6210109587896⟩⟩,
        ⟨⟨true,503234191082⟩,⟨true,502758078643⟩⟩,
        ⟨⟨false,47354594991⟩,⟨false,47423877062⟩⟩, ⟨⟨true,4677627793⟩,⟨true,4668372639⟩⟩,
        ⟨⟨false,475822218⟩,⟨false,477012553⟩⟩, ⟨⟨true,49716516⟩,⟨true,49566221⟩⟩,
        ⟨⟨false,5248289⟩,⟨false,5267354⟩⟩, ⟨⟨true,565297⟩,⟨true,562562⟩⟩,
        ⟨⟨false,60760⟩,⟨false,61508⟩⟩, ⟨⟨true,6947⟩,⟨true,6431⟩⟩,
        ⟨⟨false,546⟩,⟨false,1031⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6232294415130⟩,⟨false,6233855522245⟩⟩,
        ⟨⟨true,505576822720⟩,⟨true,505100879170⟩⟩,
        ⟨⟨false,47593401228⟩,⟨false,47662804900⟩⟩, ⟨⟨true,4702532430⟩,⟨true,4693250588⟩⟩,
        ⟨⟨false,478456614⟩,⟨false,479651255⟩⟩, ⟨⟨true,49999619⟩,⟨true,49848714⟩⟩,
        ⟨⟨false,5278888⟩,⟨false,5298037⟩⟩, ⟨⟨true,568650⟩,⟨true,565902⟩⟩,
        ⟨⟨false,61130⟩,⟨false,61870⟩⟩, ⟨⟨true,6984⟩,⟨true,6473⟩⟩,
        ⟨⟨false,551⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6284983963944⟩,⟨false,6286552863646⟩⟩, [
        ⟨⟨false,6261186285541⟩,⟨false,6262771963664⟩⟩,
        ⟨⟨true,501329484891⟩,⟨true,500850426801⟩⟩,
        ⟨⟨false,47424494477⟩,⟨false,47493978683⟩⟩, ⟨⟨true,4675026439⟩,⟨true,4665760252⟩⟩,
        ⟨⟨false,475920310⟩,⟨false,477111246⟩⟩, ⟨⟨true,49712793⟩,⟨true,49562423⟩⟩,
        ⟨⟨false,5248410⟩,⟨false,5267523⟩⟩, ⟨⟨true,565313⟩,⟨true,562530⟩⟩,
        ⟨⟨false,60744⟩,⟨false,61540⟩⟩, ⟨⟨true,6963⟩,⟨true,6399⟩⟩,
        ⟨⟨false,530⟩,⟨false,1063⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6284983963944⟩,⟨false,6286552863646⟩⟩,
        ⟨⟨true,503670811766⟩,⟨true,503191924282⟩⟩,
        ⟨⟨false,47663349935⟩,⟨false,47732955727⟩⟩, ⟨⟨true,4699929197⟩,⟨true,4690636314⟩⟩,
        ⟨⟨false,478554782⟩,⟨false,479750020⟩⟩, ⟨⟨true,49995893⟩,⟨true,49844914⟩⟩,
        ⟨⟨false,5279009⟩,⟨false,5298206⟩⟩, ⟨⟨true,568666⟩,⟨true,565870⟩⟩,
        ⟨⟨false,61114⟩,⟨false,61902⟩⟩, ⟨⟨true,7000⟩,⟨true,6441⟩⟩,
        ⟨⟨false,535⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6320293711693⟩,⟨false,6321869341506⟩⟩, [
        ⟨⟨false,6296449037837⟩,⟨false,6298041532698⟩⟩,
        ⟨⟨true,499517904574⟩,⟨true,499036767661⟩⟩,
        ⟨⟨false,47518234451⟩,⟨false,47587918772⟩⟩, ⟨⟨true,4670140954⟩,⟨true,4660859790⟩⟩,
        ⟨⟨false,476176703⟩,⟨false,477368705⟩⟩, ⟨⟨true,49699266⟩,⟨true,49548782⟩⟩,
        ⟨⟨false,5249107⟩,⟨false,5268271⟩⟩, ⟨⟨true,565298⟩,⟨true,562467⟩⟩,
        ⟨⟨false,60728⟩,⟨false,61572⟩⟩, ⟨⟨true,6979⟩,⟨true,6367⟩⟩,
        ⟨⟨false,514⟩,⟨false,1095⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6320293711693⟩,⟨false,6321869341506⟩⟩,
        ⟨⟨true,501856782272⟩,⟨true,501375817953⟩⟩,
        ⟨⟨false,47757218457⟩,⟨false,47827024375⟩⟩, ⟨⟨true,4695036920⟩,⟨true,4685729052⟩⟩,
        ⟨⟨false,478811535⟩,⟨false,480007840⟩⟩, ⟨⟨true,49982345⟩,⟨true,49831252⟩⟩,
        ⟨⟨false,5279706⟩,⟨false,5298955⟩⟩, ⟨⟨true,568651⟩,⟨true,565807⟩⟩,
        ⟨⟨false,61098⟩,⟨false,61934⟩⟩, ⟨⟨true,7016⟩,⟨true,6409⟩⟩,
        ⟨⟨false,519⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6343760354487⟩,⟨false,6345341466551⟩⟩, [
        ⟨⟨false,6319863328847⟩,⟨false,6321461376820⟩⟩,
        ⟨⟨true,497957606701⟩,⟨true,497474990740⟩⟩,
        ⟨⟨false,47622658329⟩,⟨false,47692522861⟩⟩, ⟨⟨true,4663121987⟩,⟨true,4653823483⟩⟩,
        ⟨⟨false,476650502⟩,⟨false,477844052⟩⟩, ⟨⟨true,49667168⟩,⟨true,49516512⟩⟩,
        ⟨⟨false,5251270⟩,⟨false,5270492⟩⟩, ⟨⟨true,565172⟩,⟨true,562292⟩⟩,
        ⟨⟨false,60714⟩,⟨false,61606⟩⟩, ⟨⟨true,6995⟩,⟨true,6335⟩⟩,
        ⟨⟨false,498⟩,⟨false,1127⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6343760354487⟩,⟨false,6345341466551⟩⟩,
        ⟨⟨true,500292965609⟩,⟨true,499810524141⟩⟩,
        ⟨⟨false,47861879875⟩,⟨false,47931866041⟩⟩, ⟨⟨true,4688001849⟩,⟨true,4678676629⟩⟩,
        ⟨⟨false,479286428⟩,⟨false,480484285⟩⟩, ⟨⟨true,49950175⟩,⟨true,49798908⟩⟩,
        ⟨⟨false,5281873⟩,⟨false,5301182⟩⟩, ⟨⟨true,568524⟩,⟨true,565632⟩⟩,
        ⟨⟨false,61084⟩,⟨false,61968⟩⟩, ⟨⟨true,7032⟩,⟨true,6377⟩⟩,
        ⟨⟨false,503⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6359226907042⟩,⟨false,6360812302516⟩⟩, [
        ⟨⟨false,6335277797501⟩,⟨false,6336880182223⟩⟩,
        ⟨⟨true,496694123007⟩,⟨true,496210439061⟩⟩,
        ⟨⟨false,47726518619⟩,⟨false,47796536696⟩⟩, ⟨⟨true,4654559786⟩,⟨true,4645243323⟩⟩,
        ⟨⟨false,477358393⟩,⟨false,478553875⟩⟩, ⟨⟨true,49608496⟩,⟨true,49457601⟩⟩,
        ⟨⟨false,5256126⟩,⟨false,5275414⟩⟩, ⟨⟨true,564788⟩,⟨true,561858⟩⟩,
        ⟨⟨false,60724⟩,⟨false,61664⟩⟩, ⟨⟨true,7011⟩,⟨true,6303⟩⟩,
        ⟨⟨false,482⟩,⟨false,1159⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6359226907042⟩,⟨false,6360812302516⟩⟩,
        ⟨⟨true,499025188083⟩,⟨true,498541680402⟩⟩,
        ⟨⟨false,47966095165⟩,⟨false,48036234957⟩⟩, ⟨⟨true,4679410212⟩,⟨true,4670067013⟩⟩,
        ⟨⟨false,479996765⟩,⟨false,481196559⟩⟩, ⟨⟨true,49891298⟩,⟨true,49739794⟩⟩,
        ⟨⟨false,5286747⟩,⟨false,5306122⟩⟩, ⟨⟨true,568138⟩,⟨true,565197⟩⟩,
        ⟨⟨false,61094⟩,⟨false,62027⟩⟩, ⟨⟨true,7048⟩,⟨true,6345⟩⟩,
        ⟨⟨false,487⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6369336235128⟩,⟨false,6370924871506⟩⟩, [
        ⟨⟨false,6345339178640⟩,⟨false,6346944841792⟩⟩,
        ⟨⟨true,495714559883⟩,⟨true,495230091555⟩⟩,
        ⟨⟨false,47822082500⟩,⟨false,47892226712⟩⟩, ⟨⟨true,4645217585⟩,⟨true,4635883825⟩⟩,
        ⟨⟨false,478273558⟩,⟨false,479471219⟩⟩, ⟨⟨true,49518682⟩,⟨true,49367485⟩⟩,
        ⟨⟨false,5264939⟩,⟨false,5284304⟩⟩, ⟨⟨true,563940⟩,⟨true,560961⟩⟩,
        ⟨⟨false,60785⟩,⟨false,61774⟩⟩, ⟨⟨true,7027⟩,⟨true,6271⟩⟩,
        ⟨⟨false,466⟩,⟨false,1191⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6369336235128⟩,⟨false,6370924871506⟩⟩,
        ⟨⟨true,498040937619⟩,⟨true,497556646864⟩⟩,
        ⟨⟨false,48062118219⟩,⟨false,48132384272⟩⟩, ⟨⟨true,4670022937⟩,⟨true,4660662406⟩⟩,
        ⟨⟨false,480916365⟩,⟨false,482118343⟩⟩, ⟨⟨true,49801046⟩,⟨true,49649239⟩⟩,
        ⟨⟨false,5295603⟩,⟨false,5315057⟩⟩, ⟨⟨true,567288⟩,⟨true,564295⟩⟩,
        ⟨⟨false,61156⟩,⟨false,62137⟩⟩, ⟨⟨true,7064⟩,⟨true,6313⟩⟩,
        ⟨⟨false,471⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6375889191410⟩,⟨false,6377480216576⟩⟩, [
        ⟨⟨false,6351850466726⟩,⟨false,6353458543395⟩⟩,
        ⟨⟨true,494980005794⟩,⟨true,494494963846⟩⟩,
        ⟨⟨false,47905076812⟩,⟨false,47975321833⟩⟩, ⟨⟨true,4635825982⟩,⟨true,4626476441⟩⟩,
        ⟨⟨false,479337945⟩,⟨false,480537914⟩⟩, ⟨⟨true,49397881⟩,⟨true,49246330⟩⟩,
        ⟨⟨false,5278651⟩,⟨false,5298106⟩⟩, ⟨⟨true,562401⟩,⟨true,559368⟩⟩,
        ⟨⟨false,60939⟩,⟨false,61977⟩⟩, ⟨⟨true,7031⟩,⟨true,6227⟩⟩,
        ⟨⟨false,450⟩,⟨false,1223⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6375889191410⟩,⟨false,6377480216576⟩⟩,
        ⟨⟨true,497301668256⟩,⟨true,496816804631⟩⟩,
        ⟨⟨false,48145646935⟩,⟨false,48216013974⟩⟩, ⟨⟨true,4660570673⟩,⟨true,4651194313⟩⟩,
        ⟨⟨false,481987650⟩,⟨false,483191944⟩⟩, ⟨⟨true,49679459⟩,⟨true,49527295⟩⟩,
        ⟨⟨false,5309403⟩,⟨false,5328947⟩⟩, ⟨⟨true,565735⟩,⟨true,562691⟩⟩,
        ⟨⟨false,61311⟩,⟨false,62341⟩⟩, ⟨⟨true,7068⟩,⟨true,6268⟩⟩,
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
    ⟨true, ⟨⟨false,5238708488979⟩,⟨false,5245017908859⟩⟩, [
        ⟨⟨false,5207211309012⟩,⟨false,5213525401802⟩⟩,
        ⟨⟨true,572197309208⟩,⟨true,571069263448⟩⟩,
        ⟨⟨false,62712923486⟩,⟨false,62885301164⟩⟩, ⟨⟨true,6920472134⟩,⟨true,6896109798⟩⟩,
        ⟨⟨false,759317625⟩,⟨false,762603738⟩⟩, ⟨⟨true,84145599⟩,⟨true,83715803⟩⟩,
        ⟨⟨false,9241602⟩,⟨false,9296633⟩⟩, ⟨⟨true,1028435⟩,⟨true,1021479⟩⟩,
        ⟨⟨false,113027⟩,⟨false,113928⟩⟩, ⟨⟨true,12653⟩,⟨true,12504⟩⟩,
        ⟨⟨false,1363⟩,⟨false,1428⟩⟩, ⟨⟨true,183⟩,⟨true,127⟩⟩], [
        ⟨⟨false,5238708488979⟩,⟨false,5245017908859⟩⟩,
        ⟨⟨true,575663060736⟩,⟨true,574532818966⟩⟩,
        ⟨⟨false,63094292013⟩,⟨false,63267213904⟩⟩, ⟨⟨true,6962612660⟩,⟨true,6938156534⟩⟩,
        ⟨⟨false,763959316⟩,⟨false,767259563⟩⟩, ⟨⟨true,84660644⟩,⟨true,84228862⟩⟩,
        ⟨⟨false,9298380⟩,⟨false,9353680⟩⟩, ⟨⟨true,1034763⟩,⟨true,1027771⟩⟩,
        ⟨⟨false,113726⟩,⟨false,114629⟩⟩, ⟨⟨true,12733⟩,⟨true,12580⟩⟩,
        ⟨⟨false,1373⟩,⟨false,1436⟩⟩, ⟨⟨true,185⟩,⟨true,128⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8558316153161⟩,⟨false,8568130486798⟩⟩, [
        ⟨⟨false,8511643804349⟩,⟨false,8521468910212⟩⟩,
        ⟨⟨true,888586044298⟩,⟨true,886860153314⟩⟩,
        ⟨⟨false,92945895793⟩,⟨false,93201039006⟩⟩, ⟨⟨true,9830451780⟩,⟨true,9795662772⟩⟩,
        ⟨⟨false,1037890696⟩,⟨false,1042421615⟩⟩, ⟨⟨true,111098932⟩,⟨true,110525536⟩⟩,
        ⟨⟨false,11826094⟩,⟨false,11897334⟩⟩, ⟨⟨true,1279806⟩,⟨true,1271026⟩⟩,
        ⟨⟨false,137148⟩,⟨false,138281⟩⟩, ⟨⟨true,15036⟩,⟨true,14818⟩⟩,
        ⟨⟨false,1564⟩,⟨false,1682⟩⟩, ⟨⟨true,231⟩,⟨true,123⟩⟩], [
        ⟨⟨false,8558316153161⟩,⟨false,8568130486798⟩⟩,
        ⟨⟨true,893507873416⟩,⟨true,891779124325⟩⟩,
        ⟨⟨false,93467093689⟩,⟨false,93722966451⟩⟩, ⟨⟨true,9886079264⟩,⟨true,9851166729⟩⟩,
        ⟨⟨false,1043829697⟩,⟨false,1048378783⟩⟩, ⟨⟨true,111739753⟩,⟨true,111163864⟩⟩,
        ⟨⟨false,11894986⟩,⟨false,11966553⟩⟩, ⟨⟨true,1287314⟩,⟨true,1278490⟩⟩,
        ⟨⟨false,137959⟩,⟨false,139094⟩⟩, ⟨⟨true,15129⟩,⟨true,14903⟩⟩,
        ⟨⟨false,1575⟩,⟨false,1693⟩⟩, ⟨⟨true,233⟩,⟨true,124⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10643949968675⟩,⟨false,10655656657862⟩⟩, [
        ⟨⟨false,10590353373877⟩,⟨false,10602075647467⟩⟩,
        ⟨⟨true,1058063228870⟩,⟨true,1056026544355⟩⟩,
        ⟨⟨false,106747185284⟩,⟨false,107040699522⟩⟩,
        ⟨⟨true,10963414238⟩,⟨true,10924401442⟩⟩, ⟨⟨false,1130427679⟩,⟨false,1135395654⟩⟩,
        ⟨⟨true,118746836⟩,⟨true,118129888⟩⟩, ⟨⟨false,12452419⟩,⟨false,12527918⟩⟩,
        ⟨⟨true,1331930⟩,⟨true,1322716⟩⟩, ⟨⟨false,141401⟩,⟨false,142619⟩⟩,
        ⟨⟨true,15420⟩,⟨true,15146⟩⟩, ⟨⟨false,1568⟩,⟨false,1735⟩⟩, ⟨⟨true,263⟩,⟨true,107⟩⟩], [
        ⟨⟨false,10643949968675⟩,⟨false,10655656657862⟩⟩,
        ⟨⟨true,1063551512108⟩,⟨true,1061511818816⟩⟩,
        ⟨⟨false,107314810569⟩,⟨false,107609112172⟩⟩,
        ⟨⟨true,11022865549⟩,⟨true,10983720668⟩⟩, ⟨⟨false,1136680930⟩,⟨false,1141668100⟩⟩,
        ⟨⟨true,119413713⟩,⟨true,118794156⟩⟩, ⟨⟨false,12523460⟩,⟨false,12599294⟩⟩,
        ⟨⟨true,1339618⟩,⟨true,1330356⟩⟩, ⟨⟨false,142229⟩,⟨false,143446⟩⟩,
        ⟨⟨true,15513⟩,⟨true,15232⟩⟩, ⟨⟨false,1579⟩,⟨false,1746⟩⟩, ⟨⟨true,265⟩,⟨true,108⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11943156319322⟩,⟨false,11955848983611⟩⟩, [
        ⟨⟨false,11886620379586⟩,⟨false,11899331737733⟩⟩,
        ⟨⟨true,1145218437855⟩,⟨true,1143022808311⟩⟩,
        ⟨⟨false,112607478631⟩,⟨false,112918089119⟩⟩,
        ⟨⟨true,11361214200⟩,⟨true,11320603047⟩⟩, ⟨⟨false,1157309009⟩,⟨false,1162416203⟩⟩,
        ⟨⟨true,120588588⟩,⟨true,119959985⟩⟩, ⟨⟨false,12577414⟩,⟨false,12653887⟩⟩,
        ⟨⟨true,1340591⟩,⟨true,1331263⟩⟩, ⟨⟨false,141967⟩,⟨false,143239⟩⟩,
        ⟨⟨true,15486⟩,⟨true,15162⟩⟩, ⟨⟨false,1552⟩,⟨false,1767⟩⟩, ⟨⟨true,295⟩,⟨true,91⟩⟩], [
        ⟨⟨false,11943156319322⟩,⟨false,11955848983611⟩⟩,
        ⟨⟨true,1150905456797⟩,⟨true,1148706806530⟩⟩,
        ⟨⟨false,113188586935⟩,⟨false,113500001020⟩⟩,
        ⟨⟨true,11421585635⟩,⟨true,11380840217⟩⟩, ⟨⟨false,1163624963⟩,⟨false,1168751575⟩⟩,
        ⟨⟨true,121259781⟩,⟨true,120628551⟩⟩, ⟨⟨false,12648748⟩,⟨false,12725564⟩⟩,
        ⟨⟨true,1348299⟩,⟨true,1338922⟩⟩, ⟨⟨false,142795⟩,⟨false,144069⟩⟩,
        ⟨⟨true,15579⟩,⟨true,15248⟩⟩, ⟨⟨false,1563⟩,⟨false,1778⟩⟩, ⟨⟨true,297⟩,⟨true,92⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12745585997386⟩,⟨false,12758768587239⟩⟩, [
        ⟨⟨false,12687924385045⟩,⟨false,12701127395163⟩⟩,
        ⟨⟨true,1187578160968⟩,⟨true,1185302446279⟩⟩,
        ⟨⟨false,114851876630⟩,⟨false,115169702541⟩⟩,
        ⟨⟨true,11481607794⟩,⟨true,11440448201⟩⟩, ⟨⟨false,1163744706⟩,⟨false,1168890406⟩⟩,
        ⟨⟨true,120938656⟩,⟨true,120307441⟩⟩, ⟨⟨false,12596256⟩,⟨false,12672929⟩⟩,
        ⟨⟨true,1341653⟩,⟨true,1332266⟩⟩, ⟨⟨false,141999⟩,⟨false,143320⟩⟩,
        ⟨⟨true,15518⟩,⟨true,15146⟩⟩, ⟨⟨false,1536⟩,⟨false,1799⟩⟩, ⟨⟨true,327⟩,⟨true,75⟩⟩], [
        ⟨⟨false,12745585997386⟩,⟨false,12758768587239⟩⟩,
        ⟨⟨true,1193325278104⟩,⟨true,1191046552662⟩⟩,
        ⟨⟨false,115436212766⟩,⟨false,115754846277⟩⟩,
        ⟨⟨true,11542153972⟩,⟨true,11500859645⟩⟩, ⟨⟨false,1170070119⟩,⟨false,1175235275⟩⟩,
        ⟨⟨true,121610366⟩,⟨true,120976521⟩⟩, ⟨⟨false,12667616⟩,⟨false,12744636⟩⟩,
        ⟨⟨true,1349365⟩,⟨true,1339927⟩⟩, ⟨⟨false,142827⟩,⟨false,144150⟩⟩,
        ⟨⟨true,15611⟩,⟨true,15232⟩⟩, ⟨⟨false,1547⟩,⟨false,1810⟩⟩, ⟨⟨true,329⟩,⟨true,76⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13236974060968⟩,⟨false,13250383804500⟩⟩, [
        ⟨⟨false,13178946236885⟩,⟨false,13192377220885⟩⟩,
        ⟨⟨true,1206440341350⟩,⟨true,1204124612950⟩⟩,
        ⟨⟨false,115581788980⟩,⟨false,115902428511⟩⟩,
        ⟨⟨true,11510387531⟩,⟨true,11469066182⟩⟩, ⟨⟨false,1164878316⟩,⟨false,1170032570⟩⟩,
        ⟨⟨true,120984437⟩,⟨true,120352758⟩⟩, ⟨⟨false,12598061⟩,⟨false,12674801⟩⟩,
        ⟨⟨true,1341753⟩,⟨true,1332316⟩⟩, ⟨⟨false,141983⟩,⟨false,143352⟩⟩,
        ⟨⟨true,15550⟩,⟨true,15130⟩⟩, ⟨⟨false,1520⟩,⟨false,1831⟩⟩, ⟨⟨true,359⟩,⟨true,59⟩⟩], [
        ⟨⟨false,13236974060968⟩,⟨false,13250383804500⟩⟩,
        ⟨⟨true,1212201810579⟩,⟨true,1209883077408⟩⟩,
        ⟨⟨false,116166693874⟩,⟨false,116488141830⟩⟩,
        ⟨⟨true,11570956531⟩,⟨true,11529500372⟩⟩, ⟨⟨false,1171204648⟩,⟨false,1176378364⟩⟩,
        ⟨⟨true,121656184⟩,⟨true,121021877⟩⟩, ⟨⟨false,12669423⟩,⟨false,12746511⟩⟩,
        ⟨⟨true,1349465⟩,⟨true,1339977⟩⟩, ⟨⟨false,142811⟩,⟨false,144182⟩⟩,
        ⟨⟨true,15643⟩,⟨true,15216⟩⟩, ⟨⟨false,1531⟩,⟨false,1842⟩⟩, ⟨⟨true,361⟩,⟨true,60⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13535327462403⟩,⟨false,13548830905637⟩⟩, [
        ⟨⟨false,13477212028893⟩,⟨false,13490737022525⟩⟩,
        ⟨⟨true,1213565269687⟩,⟨true,1211229471473⟩⟩,
        ⟨⟨false,115756193683⟩,⟨false,116077784828⟩⟩,
        ⟨⟨true,11514820175⟩,⟨true,11473462698⟩⟩, ⟨⟨false,1164991705⟩,⟨false,1170147249⟩⟩,
        ⟨⟨true,120987481⟩,⟨true,120355722⟩⟩, ⟨⟨false,12598117⟩,⟨false,12674906⟩⟩,
        ⟨⟨true,1341785⟩,⟨true,1332300⟩⟩, ⟨⟨false,141967⟩,⟨false,143384⟩⟩,
        ⟨⟨true,15582⟩,⟨true,15114⟩⟩, ⟨⟨false,1504⟩,⟨false,1863⟩⟩, ⟨⟨true,391⟩,⟨true,43⟩⟩], [
        ⟨⟨false,13535327462403⟩,⟨false,13548830905637⟩⟩,
        ⟨⟨true,1219328945853⟩,⟨true,1216990144301⟩⟩,
        ⟨⟨false,116341155537⟩,⟨false,116663555238⟩⟩,
        ⟨⟨true,11575390682⟩,⟨true,11533898384⟩⟩, ⟨⟨false,1171318076⟩,⟨false,1176493083⟩⟩,
        ⟨⟨true,121659228⟩,⟨true,121024842⟩⟩, ⟨⟨false,12669479⟩,⟨false,12746617⟩⟩,
        ⟨⟨true,1349497⟩,⟨true,1339961⟩⟩, ⟨⟨false,142795⟩,⟨false,144214⟩⟩,
        ⟨⟨true,15675⟩,⟨true,15200⟩⟩, ⟨⟨false,1515⟩,⟨false,1874⟩⟩, ⟨⟨true,393⟩,⟨true,44⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13714935659672⟩,⟨false,13728468902175⟩⟩, [
        ⟨⟨false,13656810922350⟩,⟨false,13670365778954⟩⟩,
        ⟨⟨true,1215232852170⟩,⟨true,1212886751306⟩⟩,
        ⟨⟨false,115774628507⟩,⟨false,116096436430⟩⟩,
        ⟨⟨true,11515049845⟩,⟨true,11473688381⟩⟩, ⟨⟨false,1164994605⟩,⟨false,1170150257⟩⟩,
        ⟨⟨true,120987548⟩,⟨true,120355740⟩⟩, ⟨⟨false,12598101⟩,⟨false,12674938⟩⟩,
        ⟨⟨true,1341817⟩,⟨true,1332284⟩⟩, ⟨⟨false,141951⟩,⟨false,143416⟩⟩,
        ⟨⟨true,15614⟩,⟨true,15098⟩⟩, ⟨⟨false,1488⟩,⟨false,1895⟩⟩, ⟨⟨true,423⟩,⟨true,27⟩⟩], [
        ⟨⟨false,13714935659672⟩,⟨false,13728468902175⟩⟩,
        ⟨⟨true,1220996642185⟩,⟨true,1218647537966⟩⟩,
        ⟨⟨false,116359591838⟩,⟨false,116682208319⟩⟩,
        ⟨⟨true,11575620370⟩,⟨true,11534124086⟩⟩, ⟨⟨false,1171320976⟩,⟨false,1176496091⟩⟩,
        ⟨⟨true,121659295⟩,⟨true,121024860⟩⟩, ⟨⟨false,12669463⟩,⟨false,12746649⟩⟩,
        ⟨⟨true,1349529⟩,⟨true,1339945⟩⟩, ⟨⟨false,142779⟩,⟨false,144246⟩⟩,
        ⟨⟨true,15707⟩,⟨true,15184⟩⟩, ⟨⟨false,1499⟩,⟨false,1906⟩⟩, ⟨⟨true,425⟩,⟨true,28⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13822131999018⟩,⟨false,13835682027345⟩⟩, [
        ⟨⟨false,13764004722432⟩,⟨false,13777576390707⟩⟩,
        ⟨⟨true,1214654828230⟩,⟨true,1212302775941⟩⟩,
        ⟨⟨false,115779644961⟩,⟨false,116101525120⟩⟩,
        ⟨⟨true,11515000875⟩,⟨true,11473638374⟩⟩, ⟨⟨false,1164995100⟩,⟨false,1170150810⟩⟩,
        ⟨⟨true,120987563⟩,⟨true,120355707⟩⟩, ⟨⟨false,12598085⟩,⟨false,12674970⟩⟩,
        ⟨⟨true,1341834⟩,⟨true,1332253⟩⟩, ⟨⟨false,141935⟩,⟨false,143448⟩⟩,
        ⟨⟨true,15631⟩,⟨true,15067⟩⟩, ⟨⟨false,1472⟩,⟨false,1927⟩⟩, ⟨⟨true,440⟩,⟨false,4⟩⟩], [
        ⟨⟨false,13822131999018⟩,⟨false,13835682027345⟩⟩,
        ⟨⟨true,1220418593386⟩,⟨true,1218063537971⟩⟩,
        ⟨⟨false,116364608549⟩,⟨false,116687297271⟩⟩,
        ⟨⟨true,11575571396⟩,⟨true,11534074076⟩⟩, ⟨⟨false,1171321471⟩,⟨false,1176496644⟩⟩,
        ⟨⟨true,121659310⟩,⟨true,121024827⟩⟩, ⟨⟨false,12669447⟩,⟨false,12746681⟩⟩,
        ⟨⟨true,1349546⟩,⟨true,1339914⟩⟩, ⟨⟨false,142763⟩,⟨false,144278⟩⟩,
        ⟨⟨true,15724⟩,⟨true,15153⟩⟩, ⟨⟨false,1483⟩,⟨false,1938⟩⟩, ⟨⟨true,442⟩,⟨false,3⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13885560749423⟩,⟨false,13899130746651⟩⟩, [
        ⟨⟨false,13827419960459⟩,⟨false,13841011665482⟩⟩,
        ⟨⟨true,1213377220513⟩,⟨true,1211021199083⟩⟩,
        ⟨⟨false,115806523945⟩,⟨false,116128553282⟩⟩,
        ⟨⟨true,11514412704⟩,⟨true,11473045345⟩⟩, ⟨⟨false,1165008406⟩,⟨false,1170164299⟩⟩,
        ⟨⟨true,120987277⟩,⟨true,120355367⟩⟩, ⟨⟨false,12598071⟩,⟨false,12675004⟩⟩,
        ⟨⟨true,1341850⟩,⟨true,1332221⟩⟩, ⟨⟨false,141919⟩,⟨false,143480⟩⟩,
        ⟨⟨true,15647⟩,⟨true,15035⟩⟩, ⟨⟨false,1456⟩,⟨false,1959⟩⟩, ⟨⟨true,456⟩,⟨false,36⟩⟩], [
        ⟨⟨false,13885560749423⟩,⟨false,13899130746651⟩⟩,
        ⟨⟨true,1219140689946⟩,⟨true,1216781666161⟩⟩,
        ⟨⟨false,116391494236⟩,⟨false,116714332133⟩⟩,
        ⟨⟨true,11574983069⟩,⟨true,11533480891⟩⟩, ⟨⟨false,1171334779⟩,⟨false,1176510137⟩⟩,
        ⟨⟨true,121659024⟩,⟨true,121024487⟩⟩, ⟨⟨false,12669433⟩,⟨false,12746715⟩⟩,
        ⟨⟨true,1349562⟩,⟨true,1339882⟩⟩, ⟨⟨false,142747⟩,⟨false,144310⟩⟩,
        ⟨⟨true,15740⟩,⟨true,15121⟩⟩, ⟨⟨false,1467⟩,⟨false,1970⟩⟩, ⟨⟨true,458⟩,⟨false,35⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13922772505338⟩,⟨false,13936360272971⟩⟩, [
        ⟨⟨false,13864608541360⟩,⟨false,13878218086141⟩⟩,
        ⟨⟨true,1212076343669⟩,⟨true,1209717558265⟩⟩,
        ⟨⟨false,115852701645⟩,⟨false,116174906513⟩⟩,
        ⟨⟨true,11512749704⟩,⟨true,11471373389⟩⟩, ⟨⟨false,1165069110⟩,⟨false,1170225469⟩⟩,
        ⟨⟨true,120985055⟩,⟨true,120353079⟩⟩, ⟨⟨false,12598130⟩,⟨false,12675112⟩⟩,
        ⟨⟨true,1341866⟩,⟨true,1332189⟩⟩, ⟨⟨false,141903⟩,⟨false,143512⟩⟩,
        ⟨⟨true,15663⟩,⟨true,15003⟩⟩, ⟨⟨false,1440⟩,⟨false,1991⟩⟩, ⟨⟨true,472⟩,⟨false,68⟩⟩], [
        ⟨⟨false,13922772505338⟩,⟨false,13936360272971⟩⟩,
        ⟨⟨true,1217838978568⟩,⟨true,1215477191842⟩⟩,
        ⟨⟨false,116437702411⟩,⟨false,116760715845⟩⟩,
        ⟨⟨true,11573318940⟩,⟨true,11531807807⟩⟩, ⟨⟨false,1171395524⟩,⟨false,1176571350⟩⟩,
        ⟨⟨true,121656801⟩,⟨true,121022197⟩⟩, ⟨⟨false,12669492⟩,⟨false,12746823⟩⟩,
        ⟨⟨true,1349578⟩,⟨true,1339850⟩⟩, ⟨⟨false,142731⟩,⟨false,144342⟩⟩,
        ⟨⟨true,15756⟩,⟨true,15089⟩⟩, ⟨⟨false,1451⟩,⟨false,2002⟩⟩, ⟨⟨true,474⟩,⟨false,67⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13944417724012⟩,⟨false,13958019447705⟩⟩, [
        ⟨⟨false,13886226569824⟩,⟨false,13899850124778⟩⟩,
        ⟨⟨true,1210997749666⟩,⟨true,1208636997379⟩⟩,
        ⟨⟨false,115906908371⟩,⟨false,116229282289⟩⟩,
        ⟨⟨true,11510005466⟩,⟨true,11468617188⟩⟩, ⟨⟨false,1165209021⟩,⟨false,1170366196⟩⟩,
        ⟨⟨true,120977893⟩,⟨true,120345821⟩⟩, ⟨⟨false,12598476⟩,⟨false,12675512⟩⟩,
        ⟨⟨true,1341872⟩,⟨true,1332146⟩⟩, ⟨⟨false,141887⟩,⟨false,143544⟩⟩,
        ⟨⟨true,15679⟩,⟨true,14971⟩⟩, ⟨⟨false,1424⟩,⟨false,2023⟩⟩, ⟨⟨true,488⟩,⟨false,100⟩⟩], [
        ⟨⟨false,13944417724012⟩,⟨false,13958019447705⟩⟩,
        ⟨⟨true,1216759008112⟩,⟨true,1214395255393⟩⟩,
        ⟨⟨false,116491979324⟩,⟨false,116815161844⟩⟩,
        ⟨⟨true,11570571100⟩,⟨true,11529047994⟩⟩, ⟨⟨false,1171535624⟩,⟨false,1176712266⟩⟩,
        ⟨⟨true,121649629⟩,⟨true,121014931⟩⟩, ⟨⟨false,12669839⟩,⟨false,12747223⟩⟩,
        ⟨⟨true,1349583⟩,⟨true,1339807⟩⟩, ⟨⟨false,142715⟩,⟨false,144374⟩⟩,
        ⟨⟨true,15772⟩,⟨true,15057⟩⟩, ⟨⟨false,1435⟩,⟨false,2034⟩⟩, ⟨⟨true,490⟩,⟨false,99⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13956901086928⟩,⟨false,13970513002970⟩⟩, [
        ⟨⟨false,13898683514846⟩,⟨false,13912317297774⟩⟩,
        ⟨⟨true,1210189501641⟩,⟨true,1207827321939⟩⟩,
        ⟨⟨false,115959577723⟩,⟨false,116282099683⟩⟩,
        ⟨⟨true,11506558213⟩,⟨true,11465156654⟩⟩, ⟨⟨false,1165435618⟩,⟨false,1170593929⟩⟩,
        ⟨⟨true,120962955⟩,⟨true,120330750⟩⟩, ⟨⟨false,12599444⟩,⟨false,12676535⟩⟩,
        ⟨⟨true,1341831⟩,⟨true,1332055⟩⟩, ⟨⟨false,141871⟩,⟨false,143576⟩⟩,
        ⟨⟨true,15695⟩,⟨true,14939⟩⟩, ⟨⟨false,1408⟩,⟨false,2055⟩⟩, ⟨⟨true,504⟩,⟨false,132⟩⟩], [
        ⟨⟨false,13956901086928⟩,⟨false,13970513002970⟩⟩,
        ⟨⟨true,1215949030977⟩,⟨true,1213583851423⟩⟩,
        ⟨⟨false,116544762338⟩,⟨false,116868092987⟩⟩,
        ⟨⟨true,11567116342⟩,⟨true,11525579941⟩⟩, ⟨⟨false,1171762718⟩,⟨false,1176940498⟩⟩,
        ⟨⟨true,121634656⟩,⟨true,120999826⟩⟩, ⟨⟨false,12670809⟩,⟨false,12748249⟩⟩,
        ⟨⟨true,1349541⟩,⟨true,1339716⟩⟩, ⟨⟨false,142699⟩,⟨false,144406⟩⟩,
        ⟨⟨true,15788⟩,⟨true,15025⟩⟩, ⟨⟨false,1419⟩,⟨false,2066⟩⟩, ⟨⟨true,506⟩,⟨false,131⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13964039291974⟩,⟨false,13977658293985⟩⟩, [
        ⟨⟨false,13905798835771⟩,⟨false,13919439724614⟩⟩,
        ⟨⟨true,1209620630077⟩,⟨true,1207257418695⟩⟩,
        ⟨⟨false,116005190759⟩,⟨false,116327834905⟩⟩,
        ⟨⟨true,11502890274⟩,⟨true,11461475545⟩⟩, ⟨⟨false,1165731423⟩,⟨false,1170891085⟩⟩,
        ⟨⟨true,120939050⟩,⟨true,120306671⟩⟩, ⟨⟨false,12601361⟩,⟨false,12678512⟩⟩,
        ⟨⟨true,1341698⟩,⟨true,1331872⟩⟩, ⟨⟨false,141859⟩,⟨false,143612⟩⟩,
        ⟨⟨true,15711⟩,⟨true,14907⟩⟩, ⟨⟨false,1392⟩,⟨false,2087⟩⟩, ⟨⟨true,520⟩,⟨false,164⟩⟩], [
        ⟨⟨false,13964039291974⟩,⟨false,13977658293985⟩⟩,
        ⟨⟨true,1215378319137⟩,⟨true,1213012107932⟩⟩,
        ⟨⟨false,116590523792⟩,⟨false,116913976761⟩⟩,
        ⟨⟨true,11563436400⟩,⟨true,11521886807⟩⟩, ⟨⟨false,1172059496⟩,⟨false,1177238632⟩⟩,
        ⟨⟨true,121610671⟩,⟨true,120975666⟩⟩, ⟨⟨false,12672731⟩,⟨false,12750234⟩⟩,
        ⟨⟨true,1349407⟩,⟨true,1339531⟩⟩, ⟨⟨false,142687⟩,⟨false,144442⟩⟩,
        ⟨⟨true,15804⟩,⟨true,14993⟩⟩, ⟨⟨false,1403⟩,⟨false,2098⟩⟩, ⟨⟨true,522⟩,⟨false,163⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13968086301657⟩,⟨false,13981710052386⟩⟩, [
        ⟨⟨false,13909827521806⟩,⟨false,13923473168308⟩⟩,
        ⟨⟨true,1209237527491⟩,⟨true,1206873584604⟩⟩,
        ⟨⟨false,116041696957⟩,⟨false,116364438086⟩⟩,
        ⟨⟨true,11499404415⟩,⟨true,11457977581⟩⟩, ⟨⟨false,1166064961⟩,⟨false,1171226075⟩⟩,
        ⟨⟨true,120907090⟩,⟨true,120274505⟩⟩, ⟨⟨false,12604409⟩,⟨false,12681629⟩⟩,
        ⟨⟨true,1341426⟩,⟨true,1331549⟩⟩, ⟨⟨false,141864⟩,⟨false,143665⟩⟩,
        ⟨⟨true,15727⟩,⟨true,14875⟩⟩, ⟨⟨false,1376⟩,⟨false,2119⟩⟩, ⟨⟨true,536⟩,⟨false,196⟩⟩], [
        ⟨⟨false,13968086301657⟩,⟨false,13981710052386⟩⟩,
        ⟨⟨true,1214993466818⟩,⟨true,1212626523638⟩⟩,
        ⟨⟨false,116627197422⟩,⟨false,116950747548⟩⟩,
        ⟨⟨true,11559934484⟩,⟨true,11518372759⟩⟩, ⟨⟨false,1172394575⟩,⟨false,1177575170⟩⟩,
        ⟨⟨true,121578564⟩,⟨true,120943348⟩⟩, ⟨⟨false,12675795⟩,⟨false,12753364⟩⟩,
        ⟨⟨true,1349133⟩,⟨true,1339208⟩⟩, ⟨⟨false,142692⟩,⟨false,144495⟩⟩,
        ⟨⟨true,15820⟩,⟨true,14961⟩⟩, ⟨⟨false,1387⟩,⟨false,2130⟩⟩, ⟨⟨true,538⟩,⟨false,195⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13970361227626⟩,⟨false,13983988069073⟩⟩, [
        ⟨⟨false,13912088606665⟩,⟨false,13925737346039⟩⟩,
        ⟨⟨true,1208988100553⟩,⟨true,1206623650183⟩⟩,
        ⟨⟨false,116069254801⟩,⟨false,116392070742⟩⟩,
        ⟨⟨true,11496354987⟩,⟨true,11454917668⟩⟩, ⟨⟨false,1166402906⟩,⟨false,1171565465⟩⟩,
        ⟨⟨true,120869597⟩,⟨true,120236782⟩⟩, ⟨⟨false,12608558⟩,⟨false,12685847⟩⟩,
        ⟨⟨true,1340986⟩,⟨true,1331057⟩⟩, ⟨⟨false,141891⟩,⟨false,143740⟩⟩,
        ⟨⟨true,15743⟩,⟨true,14843⟩⟩, ⟨⟨false,1360⟩,⟨false,2151⟩⟩, ⟨⟨true,552⟩,⟨false,228⟩⟩], [
        ⟨⟨false,13970361227626⟩,⟨false,13983988069073⟩⟩,
        ⟨⟨true,1214742508243⟩,⟨true,1212375056761⟩⟩,
        ⟨⟨false,116654925020⟩,⟨false,116978550169⟩⟩,
        ⟨⟨true,11556866215⟩,⟨true,11515293968⟩⟩, ⟨⟨false,1172734618⟩,⟨false,1177916659⟩⟩,
        ⟨⟨true,121540840⟩,⟨true,120905392⟩⟩, ⟨⟨false,12679967⟩,⟨false,12757609⟩⟩,
        ⟨⟨true,1348689⟩,⟨true,1338714⟩⟩, ⟨⟨false,142719⟩,⟨false,144571⟩⟩,
        ⟨⟨true,15836⟩,⟨true,14929⟩⟩, ⟨⟨false,1371⟩,⟨false,2162⟩⟩, ⟨⟨true,554⟩,⟨false,227⟩⟩,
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
        (hz : (⟨⟨false,294512043154⟩,⟨false,304329111260⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,294512043154⟩,⟨false,304329111260⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z71B0
