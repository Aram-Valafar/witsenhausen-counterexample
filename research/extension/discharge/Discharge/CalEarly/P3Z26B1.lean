import Discharge.CalEarly.P3Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z26B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z26D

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

private def midA : Iv := ⟨⟨false,22442488621528⟩,⟨false,22444527368729⟩⟩
private def halfA : Iv := ⟨⟨false,4007589559769⟩,⟨false,4007652857296⟩⟩
private def midB : Iv := ⟨⟨false,30611066704857⟩,⟨false,30612117727221⟩⟩
private def halfB : Iv := ⟨⟨false,4159937501195⟩,⟨false,4160988523559⟩⟩
private def midDiff : Iv := ⟨⟨true,8168578083330⟩,⟨true,8167590358490⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134452936855⟩,⟨true,4134400643037⟩⟩,
    ⟨⟨false,131938659063⟩,⟨false,131939585290⟩⟩, ⟨⟨false,1168947528⟩,⟨false,1169038407⟩⟩,
    ⟨⟨true,13626813⟩,⟨true,13626682⟩⟩, ⟨⟨true,1037540⟩,⟨true,1037447⟩⟩,
    ⟨⟨false,10980⟩,⟨false,10985⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134398339816⟩,⟨false,4134455276001⟩⟩,
    ⟨⟨false,132358363755⟩,⟨false,132394379524⟩⟩, ⟨⟨false,1465864451⟩,⟨false,1466535539⟩⟩,
    ⟨⟨true,12616839⟩,⟨true,12604134⟩⟩, ⟨⟨true,1326082⟩,⟨true,1324805⟩⟩,
    ⟨⟨false,5812⟩,⟨false,5836⟩⟩, ⟨⟨false,2053⟩,⟨false,2062⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1777828372577⟩,⟨false,1778410543041⟩⟩, [
        ⟨⟨false,1766677463881⟩,⟨false,1767264887429⟩⟩,
        ⟨⟨true,198115710112⟩,⟨true,197959054002⟩⟩,
        ⟨⟨false,22212142638⟩,⟨false,22240138990⟩⟩, ⟨⟨true,2500072031⟩,⟨true,2495730049⟩⟩,
        ⟨⟨false,280796047⟩,⟨false,281422107⟩⟩, ⟨⟨true,31721087⟩,⟨true,31634703⟩⟩,
        ⟨⟨false,3568673⟩,⟨false,3580271⟩⟩, ⟨⟨true,404636⟩,⟨true,403089⟩⟩,
        ⟨⟨false,45575⟩,⟨false,45804⟩⟩, ⟨⟨true,5209⟩,⟨true,5141⟩⟩,
        ⟨⟨false,560⟩,⟨false,614⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1777828372577⟩,⟨false,1778410543041⟩⟩,
        ⟨⟨true,199368633776⟩,⟨true,199211966905⟩⟩,
        ⟨⟨false,22353109738⟩,⟨false,22381176347⟩⟩, ⟨⟨true,2515969485⟩,⟨true,2511611651⟩⟩,
        ⟨⟨false,282587652⟩,⟨false,283216421⟩⟩, ⟨⟨true,31923871⟩,⟨true,31837074⟩⟩,
        ⟨⟨false,3591563⟩,⟨false,3603219⟩⟩, ⟨⟨true,407238⟩,⟨true,405680⟩⟩,
        ⟨⟨false,45868⟩,⟨false,46096⟩⟩, ⟨⟨true,5244⟩,⟨true,5172⟩⟩,
        ⟨⟨false,566⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3077025998878⟩,⟨false,3077984318868⟩⟩, [
        ⟨⟨false,3059692253715⟩,⟨false,3060659668613⟩⟩,
        ⟨⟨true,324336969460⟩,⟨true,324076829647⟩⟩,
        ⟨⟨false,34535929386⟩,⟨false,34580692494⟩⟩, ⟨⟨true,3708802100⟩,⟨true,3702151036⟩⟩,
        ⟨⟨false,399108532⟩,⟨false,400028156⟩⟩, ⟨⟨true,43379953⟩,⟨true,43257950⟩⟩,
        ⟨⟨false,4712535⟩,⟨false,4728344⟩⟩, ⟨⟨true,517898⟩,⟨true,515834⟩⟩,
        ⟨⟨false,56690⟩,⟨false,57013⟩⟩, ⟨⟨true,6340⟩,⟨true,6217⟩⟩,
        ⟨⟨false,645⟩,⟨false,750⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3077025998878⟩,⟨false,3077984318868⟩⟩,
        ⟨⟨true,326195117846⟩,⟨true,325935007876⟩⟩,
        ⟨⟨false,34736254711⟩,⟨false,34781117777⟩⟩, ⟨⟨true,3730537380⟩,⟨true,3723864159⟩⟩,
        ⟨⟨false,401474036⟩,⟨false,402397331⟩⟩, ⟨⟨true,43639442⟩,⟨true,43516898⟩⟩,
        ⟨⟨false,4741008⟩,⟨false,4756893⟩⟩, ⟨⟨true,521053⟩,⟨true,518978⟩⟩,
        ⟨⟨false,57036⟩,⟨false,57359⟩⟩, ⟨⟨true,6381⟩,⟨true,6254⟩⟩,
        ⟨⟨false,651⟩,⟨false,755⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4018605433597⟩,⟨false,4019800687069⟩⟩, [
        ⟨⟨false,3998025472704⟩,⟨false,3999232453478⟩⟩,
        ⟨⟨true,402243974437⟩,⟨true,401915788836⟩⟩,
        ⟨⟨false,41009530195⟩,⟨false,41064076091⟩⟩, ⟨⟨true,4249716660⟩,⟨true,4241896230⟩⟩,
        ⟨⟨false,444222135⟩,⟨false,445269923⟩⟩, ⟨⟨true,47173236⟩,⟨true,47037845⟩⟩,
        ⟨⟨false,5029978⟩,⟨false,5047166⟩⟩, ⟨⟨true,544772⟩,⟨true,542541⟩⟩,
        ⟨⟨false,58922⟩,⟨false,59304⟩⟩, ⟨⟨true,6555⟩,⟨true,6382⟩⟩,
        ⟨⟨false,637⟩,⟨false,790⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4018605433597⟩,⟨false,4019800687069⟩⟩,
        ⟨⟨true,404372740720⟩,⟨true,404044626556⟩⟩,
        ⟨⟨false,41232478262⟩,⟨false,41287135910⟩⟩, ⟨⟨true,4273349736⟩,⟨true,4265504848⟩⟩,
        ⟨⟨false,446746836⟩,⟨false,447798599⟩⟩, ⟨⟨true,47446160⟩,⟨true,47310193⟩⟩,
        ⟨⟨false,5059583⟩,⟨false,5076850⟩⟩, ⟨⟨true,548019⟩,⟨true,545781⟩⟩,
        ⟨⟨false,59275⟩,⟨false,59659⟩⟩, ⟨⟨true,6598⟩,⟨true,6420⟩⟩,
        ⟨⟨false,643⟩,⟨false,796⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4695366038794⟩,⟨false,4696705977208⟩⟩, [
        ⟨⟨false,4673201069866⟩,⟨false,4674554423858⟩⟩,
        ⟨⟨true,448404547897⟩,⟨true,448031693368⟩⟩,
        ⟨⟨false,44171330969⟩,⟨false,44231398622⟩⟩, ⟨⟨true,4467860763⟩,⟨true,4459485382⟩⟩,
        ⟨⟨false,459250834⟩,⟨false,460349462⟩⟩, ⟨⟨true,48219373⟩,⟨true,48079536⟩⟩,
        ⟨⟨false,5102415⟩,⟨false,5120006⟩⟩, ⟨⟨true,549880⟩,⟨true,547573⟩⟩,
        ⟨⟨false,59250⟩,⟨false,59685⟩⟩, ⟨⟨true,6604⟩,⟨true,6383⟩⟩,
        ⟨⟨false,621⟩,⟨false,822⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4695366038794⟩,⟨false,4696705977208⟩⟩,
        ⟨⟨true,450642364019⟩,⟨true,450269608933⟩⟩,
        ⟨⟨false,44401813001⟩,⟨false,44461996754⟩⟩, ⟨⟨true,4492016803⟩,⟨true,4483616216⟩⟩,
        ⟨⟨false,461811857⟩,⟨false,462914544⟩⟩, ⟨⟨true,48494839⟩,⟨true,48354418⟩⟩,
        ⟨⟨false,5132197⟩,⟨false,5149868⟩⟩, ⟨⟨true,553139⟩,⟨true,550828⟩⟩,
        ⟨⟨false,59605⟩,⟨false,60040⟩⟩, ⟨⟨true,6647⟩,⟨true,6421⟩⟩,
        ⟨⟨false,627⟩,⟨false,828⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5177768522242⟩,⟨false,5179193360351⟩⟩, [
        ⟨⟨false,5154906011996⟩,⟨false,5156345265724⟩⟩,
        ⟨⟨true,474244089166⟩,⟨true,473841889739⟩⟩,
        ⟨⟨false,45562895642⟩,⟨false,45625934965⟩⟩, ⟨⟨true,4543582056⟩,⟨true,4534967058⟩⟩,
        ⟨⟨false,463369088⟩,⟨false,464485261⟩⟩, ⟨⟨true,48446555⟩,⟨true,48305475⟩⟩,
        ⟨⟨false,5114861⟩,⟨false,5132568⟩⟩, ⟨⟨true,550598⟩,⟨true,548240⟩⟩,
        ⟨⟨false,59264⟩,⟨false,59748⟩⟩, ⟨⟨true,6636⟩,⟨true,6367⟩⟩,
        ⟨⟨false,605⟩,⟨false,854⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5177768522242⟩,⟨false,5179193360351⟩⟩,
        ⟨⟨true,476519727069⟩,⟨true,476117641606⟩⟩,
        ⟨⟨false,45795442023⟩,⟨false,45858598896⟩⟩, ⟨⟨true,4567851567⟩,⟨true,4559211154⟩⟩,
        ⟨⟨false,465936358⟩,⟨false,467056608⟩⟩, ⟨⟨true,48722371⟩,⟨true,48580700⟩⟩,
        ⟨⟨false,5144663⟩,⟨false,5162449⟩⟩, ⟨⟨true,553859⟩,⟨true,551496⟩⟩,
        ⟨⟨false,59619⟩,⟨false,60103⟩⟩, ⟨⟨true,6679⟩,⟨true,6405⟩⟩,
        ⟨⟨false,611⟩,⟨false,860⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5518788921182⟩,⟨false,5520260903067⟩⟩, [
        ⟨⟨false,5495666208326⟩,⟨false,5497153136015⟩⟩,
        ⟨⟨true,487482009649⟩,⟨true,487060455325⟩⟩,
        ⟨⟨false,46081822261⟩,⟨false,46146343801⟩⟩, ⟨⟨true,4564275500⟩,⟨true,4555571542⟩⟩,
        ⟨⟨false,464195975⟩,⟨false,465317011⟩⟩, ⟨⟨true,48480334⟩,⟨true,48338975⟩⟩,
        ⟨⟨false,5116209⟩,⟨false,5133976⟩⟩, ⟨⟨true,550678⟩,⟨true,548271⟩⟩,
        ⟨⟨false,59248⟩,⟨false,59780⟩⟩, ⟨⟨true,6668⟩,⟨true,6351⟩⟩,
        ⟨⟨false,589⟩,⟨false,886⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5518788921182⟩,⟨false,5520260903067⟩⟩,
        ⟨⟨true,489767973420⟩,⟨true,489346538671⟩⟩,
        ⟨⟨false,46314783264⟩,⟨false,46379422772⟩⟩, ⟨⟨true,4588561859⟩,⟨true,4579832443⟩⟩,
        ⟨⟨false,466763930⟩,⟨false,467889051⟩⟩, ⟨⟨true,48756181⟩,⟨true,48614229⟩⟩,
        ⟨⟨false,5146012⟩,⟨false,5163857⟩⟩, ⟨⟨true,553939⟩,⟨true,551528⟩⟩,
        ⟨⟨false,59603⟩,⟨false,60135⟩⟩, ⟨⟨true,6711⟩,⟨true,6389⟩⟩,
        ⟨⟨false,595⟩,⟨false,892⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5757871283859⟩,⟨false,5759367303009⟩⟩, [
        ⟨⟨false,5734677647932⟩,⟨false,5736188843429⟩⟩,
        ⟨⟨true,493215361216⟩,⟨true,492780946684⟩⟩,
        ⟨⟨false,46223095131⟩,⟨false,46288255267⟩⟩, ⟨⟨true,4567887798⟩,⟨true,4559158999⟩⟩,
        ⟨⟨false,464289281⟩,⟨false,465411231⟩⟩, ⟨⟨true,48482863⟩,⟨true,48341431⟩⟩,
        ⟨⟨false,5116252⟩,⟨false,5134067⟩⟩, ⟨⟨true,550710⟩,⟨true,548255⟩⟩,
        ⟨⟨false,59232⟩,⟨false,59812⟩⟩, ⟨⟨true,6700⟩,⟨true,6335⟩⟩,
        ⟨⟨false,573⟩,⟨false,918⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5757871283859⟩,⟨false,5759367303009⟩⟩,
        ⟨⟨true,495503124600⟩,⟨true,495068830904⟩⟩,
        ⟨⟨false,46456102981⟩,⟨false,46521381173⟩⟩, ⟨⟨true,4592175406⟩,⟨true,4583421142⟩⟩,
        ⟨⟨false,466857270⟩,⟨false,467983307⟩⟩, ⟨⟨true,48758710⟩,⟨true,48616687⟩⟩,
        ⟨⟨false,5146055⟩,⟨false,5163948⟩⟩, ⟨⟨true,553971⟩,⟨true,551512⟩⟩,
        ⟨⟨false,59587⟩,⟨false,60167⟩⟩, ⟨⟨true,6743⟩,⟨true,6373⟩⟩,
        ⟨⟨false,579⟩,⟨false,924⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5924101923794⟩,⟨false,5925608396009⟩⟩, [
        ⟨⟨false,5900899940708⟩,⟨false,5902421643595⟩⟩,
        ⟨⟨true,494721509661⟩,⟨true,494278460812⟩⟩,
        ⟨⟨false,46239644225⟩,⟨false,46304984881⟩⟩, ⟨⟨true,4568093571⟩,⟨true,4559361443⟩⟩,
        ⟨⟨false,464291887⟩,⟨false,465413931⟩⟩, ⟨⟨true,48482926⟩,⟨true,48341446⟩⟩,
        ⟨⟨false,5116236⟩,⟨false,5134099⟩⟩, ⟨⟨true,550742⟩,⟨true,548239⟩⟩,
        ⟨⟨false,59216⟩,⟨false,59844⟩⟩, ⟨⟨true,6732⟩,⟨true,6319⟩⟩,
        ⟨⟨false,557⟩,⟨false,950⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5924101923794⟩,⟨false,5925608396009⟩⟩,
        ⟨⟨true,497009375105⟩,⟨true,496566447088⟩⟩,
        ⟨⟨false,46472653398⟩,⟨false,46538112119⟩⟩, ⟨⟨true,4592381197⟩,⟨true,4583623603⟩⟩,
        ⟨⟨false,466859877⟩,⟨false,467986008⟩⟩, ⟨⟨true,48758773⟩,⟨true,48616702⟩⟩,
        ⟨⟨false,5146039⟩,⟨false,5163980⟩⟩, ⟨⟨true,554003⟩,⟨true,551496⟩⟩,
        ⟨⟨false,59571⟩,⟨false,60199⟩⟩, ⟨⟨true,6775⟩,⟨true,6357⟩⟩,
        ⟨⟨false,563⟩,⟨false,956⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6038722578143⟩,⟨false,6040236216132⟩⟩, [
        ⟨⟨false,6015517479816⟩,⟨false,6017046375885⟩⟩,
        ⟨⟨true,494041658058⟩,⟨true,493592726150⟩⟩,
        ⟨⟨false,46245807534⟩,⟨false,46311227413⟩⟩, ⟨⟨true,4568030558⟩,⟨true,4559297227⟩⟩,
        ⟨⟨false,464292558⟩,⟨false,465414665⟩⟩, ⟨⟨true,48482939⟩,⟨true,48341411⟩⟩,
        ⟨⟨false,5116220⟩,⟨false,5134131⟩⟩, ⟨⟨true,550759⟩,⟨true,548208⟩⟩,
        ⟨⟨false,59200⟩,⟨false,59876⟩⟩, ⟨⟨true,6749⟩,⟨true,6288⟩⟩,
        ⟨⟨false,541⟩,⟨false,982⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6038722578143⟩,⟨false,6040236216132⟩⟩,
        ⟨⟨true,496329491557⟩,⟨true,495880680758⟩⟩,
        ⟨⟨false,46478817058⟩,⟨false,46544355000⟩⟩, ⟨⟨true,4592318181⟩,⟨true,4583559384⟩⟩,
        ⟨⟨false,466860548⟩,⟨false,467986742⟩⟩, ⟨⟨true,48758786⟩,⟨true,48616667⟩⟩,
        ⟨⟨false,5146023⟩,⟨false,5164012⟩⟩, ⟨⟨true,554020⟩,⟨true,551465⟩⟩,
        ⟨⟨false,59555⟩,⟨false,60231⟩⟩, ⟨⟨true,6792⟩,⟨true,6326⟩⟩,
        ⟨⟨false,547⟩,⟨false,988⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6117101964392⟩,⟨false,6118623793614⟩⟩, [
        ⟨⟨false,6093878784370⟩,⟨false,6095415949212⟩⟩,
        ⟨⟨true,492396844110⟩,⟨true,491943838542⟩⟩,
        ⟨⟨false,46281807419⟩,⟨false,46347389585⟩⟩, ⟨⟨true,4567212400⟩,⟨true,4558473396⟩⟩,
        ⟨⟨false,464311764⟩,⟨false,465434076⟩⟩, ⟨⟨true,48482497⟩,⟨true,48340918⟩⟩,
        ⟨⟨false,5116210⟩,⟨false,5134169⟩⟩, ⟨⟨true,550775⟩,⟨true,548176⟩⟩,
        ⟨⟨false,59184⟩,⟨false,59908⟩⟩, ⟨⟨true,6765⟩,⟨true,6256⟩⟩,
        ⟨⟨false,525⟩,⟨false,1014⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6117101964392⟩,⟨false,6118623793614⟩⟩,
        ⟨⟨true,494684266540⟩,⟨true,494231383112⟩⟩,
        ⟨⟨false,46514826598⟩,⟨false,46580526829⟩⟩, ⟨⟨true,4591499790⟩,⟨true,4582735319⟩⟩,
        ⟨⟨false,466879758⟩,⟨false,468006159⟩⟩, ⟨⟨true,48758344⟩,⟨true,48616174⟩⟩,
        ⟨⟨false,5146013⟩,⟨false,5164050⟩⟩, ⟨⟨true,554036⟩,⟨true,551433⟩⟩,
        ⟨⟨false,59539⟩,⟨false,60263⟩⟩, ⟨⟨true,6808⟩,⟨true,6294⟩⟩,
        ⟨⟨false,531⟩,⟨false,1020⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6170256108672⟩,⟨false,6171785741341⟩⟩, [
        ⟨⟨false,6146997678384⟩,⟨false,6148542737138⟩⟩,
        ⟨⟨true,490478479989⟩,⟨true,490022616000⟩⟩,
        ⟨⟨false,46352095163⟩,⟨false,46417872675⟩⟩, ⟨⟨true,4564600735⟩,⟨true,4555851074⟩⟩,
        ⟨⟨false,464410090⟩,⟨false,465532986⟩⟩, ⟨⟨true,48478769⟩,⟨true,48337118⟩⟩,
        ⟨⟨false,5116331⟩,⟨false,5134338⟩⟩, ⟨⟨true,550791⟩,⟨true,548144⟩⟩,
        ⟨⟨false,59168⟩,⟨false,59940⟩⟩, ⟨⟨true,6781⟩,⟨true,6224⟩⟩,
        ⟨⟨false,509⟩,⟨false,1046⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6170256108672⟩,⟨false,6171785741341⟩⟩,
        ⟨⟨true,492764592624⟩,⟨true,492308852433⟩⟩,
        ⟨⟨false,46585163674⟩,⟨false,46651059242⟩⟩, ⟨⟨true,4588886242⟩,⟨true,4580111115⟩⟩,
        ⟨⟨false,466978157⟩,⟨false,468105144⟩⟩, ⟨⟨true,48754612⟩,⟨true,48612368⟩⟩,
        ⟨⟨false,5146134⟩,⟨false,5164219⟩⟩, ⟨⟨true,554052⟩,⟨true,551401⟩⟩,
        ⟨⟨false,59523⟩,⟨false,60295⟩⟩, ⟨⟨true,6824⟩,⟨true,6262⟩⟩,
        ⟨⟨false,515⟩,⟨false,1052⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6206005503962⟩,⟨false,6207541908244⟩⟩, [
        ⟨⟨false,6182699625311⟩,⟨false,6184251539380⟩⟩,
        ⟨⟨true,488646826300⟩,⟨true,488188933601⟩⟩,
        ⟨⟨false,46446746250⟩,⟨false,46512718243⟩⟩, ⟨⟨true,4559674362⟩,⟨true,4550910186⟩⟩,
        ⟨⟨false,464668284⟩,⟨false,465792211⟩⟩, ⟨⟨true,48465165⟩,⟨true,48323403⟩⟩,
        ⟨⟨false,5117031⟩,⟨false,5135090⟩⟩, ⟨⟨true,550776⟩,⟨true,548081⟩⟩,
        ⟨⟨false,59152⟩,⟨false,59972⟩⟩, ⟨⟨true,6797⟩,⟨true,6192⟩⟩,
        ⟨⟨false,493⟩,⟨false,1078⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6206005503962⟩,⟨false,6207541908244⟩⟩,
        ⟨⟨true,490930469456⟩,⟨true,490472702469⟩⟩,
        ⟨⟨false,46679944201⟩,⟨false,46746034262⟩⟩, ⟨⟨true,4583953035⟩,⟨true,4575163389⟩⟩,
        ⟨⟨false,467236713⟩,⟨false,468364736⟩⟩, ⟨⟨true,48740987⟩,⟨true,48598633⟩⟩,
        ⟨⟨false,5146834⟩,⟨false,5164972⟩⟩, ⟨⟨true,554037⟩,⟨true,551338⟩⟩,
        ⟨⟨false,59507⟩,⟨false,60327⟩⟩, ⟨⟨true,6840⟩,⟨true,6230⟩⟩,
        ⟨⟨false,499⟩,⟨false,1084⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6229850462133⟩,⟨false,6231392406560⟩⟩, [
        ⟨⟨false,6206491519440⟩,⟨false,6208049042251⟩⟩,
        ⟨⟨true,487063287724⟩,⟨true,486603942789⟩⟩,
        ⟨⟨false,46552597638⟩,⟨false,46618745739⟩⟩, ⟨⟨true,4552567995⟩,⟨true,4543786926⟩⟩,
        ⟨⟨false,465147405⟩,⟨false,466272839⟩⟩, ⟨⟨true,48432748⟩,⟨true,48290815⟩⟩,
        ⟨⟨false,5119212⟩,⟨false,5137330⟩⟩, ⟨⟨true,550649⟩,⟨true,547906⟩⟩,
        ⟨⟨false,59138⟩,⟨false,60006⟩⟩, ⟨⟨true,6813⟩,⟨true,6160⟩⟩,
        ⟨⟨false,477⟩,⟨false,1110⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6229850462133⟩,⟨false,6231392406560⟩⟩,
        ⟨⟨true,489343368503⟩,⟨true,488884151097⟩⟩,
        ⟨⟨false,46786035783⟩,⟨false,46852301990⟩⟩, ⟨⟨true,4576830406⟩,⟨true,4568023853⟩⟩,
        ⟨⟨false,467716942⟩,⟨false,468846472⟩⟩, ⟨⟨true,48708491⟩,⟨true,48565969⟩⟩,
        ⟨⟨false,5149022⟩,⟨false,5167217⟩⟩, ⟨⟨true,553910⟩,⟨true,551163⟩⟩,
        ⟨⟨false,59493⟩,⟨false,60361⟩⟩, ⟨⟨true,6856⟩,⟨true,6198⟩⟩,
        ⟨⟨false,483⟩,⟨false,1116⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6245623695351⟩,⟨false,6247169986456⟩⟩, [
        ⟨⟨false,6222211757835⟩,⟨false,6223773678980⟩⟩,
        ⟨⟨true,485776191449⟩,⟨true,485315792165⟩⟩,
        ⟨⟨false,46658280080⟩,⟨false,46724579081⟩⟩, ⟨⟨true,4543865342⟩,⟨true,4535066671⟩⟩,
        ⟨⟨false,465866104⟩,⟨false,466993426⟩⟩, ⟨⟨true,48373247⟩,⟨true,48231078⟩⟩,
        ⟨⟨false,5124130⟩,⟨false,5142317⟩⟩, ⟨⟨true,550261⟩,⟨true,547469⟩⟩,
        ⟨⟨false,59149⟩,⟨false,60065⟩⟩, ⟨⟨true,6829⟩,⟨true,6128⟩⟩,
        ⟨⟨false,461⟩,⟨false,1142⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6245623695351⟩,⟨false,6247169986456⟩⟩,
        ⟨⟨true,488051908211⟩,⟨true,487591638121⟩⟩,
        ⟨⟨false,46892078625⟩,⟨false,46958495813⟩⟩, ⟨⟨true,4568097905⟩,⟨true,4559273727⟩⟩,
        ⟨⟨false,468438118⟩,⟨false,469569543⟩⟩, ⟨⟨true,48648783⟩,⟨true,48506026⟩⟩,
        ⟨⟨false,5153960⟩,⟨false,5172220⟩⟩, ⟨⟨true,553521⟩,⟨true,550723⟩⟩,
        ⟨⟨false,59504⟩,⟨false,60420⟩⟩, ⟨⟨true,6872⟩,⟨true,6166⟩⟩,
        ⟨⟨false,467⟩,⟨false,1148⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6255971332197⟩,⟨false,6257520925405⟩⟩, [
        ⟨⟨false,6232510424243⟩,⟨false,6234075683784⟩⟩,
        ⟨⟨true,484774599936⟩,⟨true,484313421161⟩⟩,
        ⟨⟨false,46755888506⟩,⟨false,46822312180⟩⟩, ⟨⟨true,4534333451⟩,⟨true,4525517747⟩⟩,
        ⟨⟨false,466798859⟩,⟨false,467928319⟩⟩, ⟨⟨true,48281807⟩,⟨true,48139340⟩⟩,
        ⟨⟨false,5133095⟩,⟨false,5151356⟩⟩, ⟨⟨true,549401⟩,⟨true,546555⟩⟩,
        ⟨⟨false,59212⟩,⟨false,60176⟩⟩, ⟨⟨true,6845⟩,⟨true,6096⟩⟩,
        ⟨⟨false,445⟩,⟨false,1174⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6255971332197⟩,⟨false,6257520925405⟩⟩,
        ⟨⟨true,487045534417⟩,⟨true,486584486061⟩⟩,
        ⟨⟨false,46990155026⟩,⟨false,47056697015⟩⟩, ⟨⟨true,4558520126⟩,⟨true,4549678880⟩⟩,
        ⟨⟨false,469375379⟩,⟨false,470508952⟩⟩, ⟨⟨true,48556897⟩,⟨true,48413840⟩⟩,
        ⟨⟨false,5162967⟩,⟨false,5181304⟩⟩, ⟨⟨true,552653⟩,⟨true,549806⟩⟩,
        ⟨⟨false,59567⟩,⟨false,60531⟩⟩, ⟨⟨true,6888⟩,⟨true,6134⟩⟩,
        ⟨⟨false,451⟩,⟨false,1180⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6262703546403⟩,⟨false,6264255583207⟩⟩, [
        ⟨⟨false,6239199920116⟩,⟨false,6240767647095⟩⟩,
        ⟨⟨true,484020722078⟩,⟨true,483558969499⟩⟩,
        ⟨⟨false,46840978107⟩,⟨false,46907501994⟩⟩, ⟨⟨true,4524714682⟩,⟨true,4515883350⟩⟩,
        ⟨⟨false,467887867⟩,⟨false,469019609⟩⟩, ⟨⟨true,48158339⟩,⟨true,48015520⟩⟩,
        ⟨⟨false,5147096⟩,⟨false,5165444⟩⟩, ⟨⟨true,547828⟩,⟨true,544930⟩⟩,
        ⟨⟨false,59369⟩,⟨false,60383⟩⟩, ⟨⟨true,6848⟩,⟨true,6051⟩⟩,
        ⟨⟨false,429⟩,⟨false,1206⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6262703546403⟩,⟨false,6264255583207⟩⟩,
        ⟨⟨true,486286827435⟩,⟨true,485825205968⟩⟩,
        ⟨⟨false,47075791371⟩,⟨false,47142433752⟩⟩, ⟨⟨true,4548839358⟩,⟨true,4539982436⟩⟩,
        ⟨⟨false,470471431⟩,⟨false,471607292⟩⟩, ⟨⟨true,48432628⟩,⟨true,48289219⟩⟩,
        ⟨⟨false,5177060⟩,⟨false,5195483⟩⟩, ⟨⟨true,551073⟩,⟨true,548170⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60740⟩⟩, ⟨⟨true,6891⟩,⟨true,6089⟩⟩,
        ⟨⟨false,435⟩,⟨false,1212⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5596159135654⟩,⟨false,5602914303639⟩⟩, [
        ⟨⟨false,5560864318679⟩,⟨false,5567625857025⟩⟩,
        ⟨⟨true,625898007413⟩,⟨true,624650271233⟩⟩,
        ⟨⟨false,70261231795⟩,⟨false,70457235444⟩⟩, ⟨⟨true,7942007901⟩,⟨true,7913578501⟩⟩,
        ⟨⟨false,892486567⟩,⟨false,896419002⟩⟩, ⟨⟨true,101311890⟩,⟨true,100784681⟩⟩,
        ⟨⟨false,11395740⟩,⟨false,11464914⟩⟩, ⟨⟨true,1299082⟩,⟨true,1290131⟩⟩,
        ⟨⟨false,146222⟩,⟨false,147397⟩⟩, ⟨⟨true,16761⟩,⟨true,16577⟩⟩,
        ⟨⟨false,1860⟩,⟨false,1930⟩⟩, ⟨⟨true,246⟩,⟨true,187⟩⟩], [
        ⟨⟨false,5596159135654⟩,⟨false,5602914303639⟩⟩,
        ⟨⟨true,629875790134⟩,⟨true,628625586663⟩⟩,
        ⟨⟨false,70709568087⟩,⟨false,70906213899⟩⟩, ⟨⟨true,7992751163⟩,⟨true,7964207616⟩⟩,
        ⟨⟨false,898211268⟩,⟨false,902161379⟩⟩, ⟨⟨true,101962554⟩,⟨true,101432794⟩⟩,
        ⟨⟨false,11469212⟩,⟨false,11538729⟩⟩, ⟨⟨true,1307468⟩,⟨true,1298467⟩⟩,
        ⟨⟨false,147171⟩,⟨false,148351⟩⟩, ⟨⟨true,16868⟩,⟨true,16684⟩⟩,
        ⟨⟨false,1874⟩,⟨false,1942⟩⟩, ⟨⟨true,247⟩,⟨true,187⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9115935672676⟩,⟨false,9126417024552⟩⟩, [
        ⟨⟨false,9063760464855⟩,⟨false,9074255633171⟩⟩,
        ⟨⟨true,969446511850⟩,⟨true,967540702568⟩⟩,
        ⟨⟨false,103886167705⟩,⟨false,104175858147⟩⟩,
        ⟨⟨true,11257329091⟩,⟨true,11216786318⟩⟩, ⟨⟨false,1217549554⟩,⟨false,1222964998⟩⟩,
        ⟨⟨true,133531020⟩,⟨true,132828456⟩⟩, ⟨⟨false,14559831⟩,⟨false,14649272⟩⟩,
        ⟨⟨true,1614344⟩,⟨true,1603066⟩⟩, ⟨⟨false,177206⟩,⟨false,178674⟩⟩,
        ⟨⟨true,19890⟩,⟨true,19629⟩⟩, ⟨⟨false,2141⟩,⟨false,2262⟩⟩, ⟨⟨true,302⟩,⟨true,192⟩⟩], [
        ⟨⟨false,9115935672676⟩,⟨false,9126417024552⟩⟩,
        ⟨⟨true,975083310822⟩,⟨true,973174307396⟩⟩,
        ⟨⟨false,104497694696⟩,⟨false,104788244566⟩⟩,
        ⟨⟨true,11324195361⟩,⟨true,11283502444⟩⟩, ⟨⟨false,1224862753⟩,⟨false,1230300885⟩⟩,
        ⟨⟨true,134339440⟩,⟨true,133633680⟩⟩, ⟨⟨false,14648865⟩,⟨false,14738732⟩⟩,
        ⟨⟨true,1624284⟩,⟨true,1612946⟩⟩, ⟨⟨false,178310⟩,⟨false,179784⟩⟩,
        ⟨⟨true,20012⟩,⟨true,19752⟩⟩, ⟨⟨false,2156⟩,⟨false,2276⟩⟩, ⟨⟨true,303⟩,⟨true,192⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11310036427139⟩,⟨false,11322514961221⟩⟩, [
        ⟨⟨false,11250218439678⟩,⟨false,11262716473808⟩⟩,
        ⟨⟨true,1152049771173⟩,⟨true,1149803416448⟩⟩,
        ⟨⟨false,119117547357⟩,⟨false,119450483202⟩⟩,
        ⟨⟨true,12538206819⟩,⟨true,12492778680⟩⟩, ⟨⟨false,1324702529⟩,⟨false,1330636300⟩⟩,
        ⟨⟨true,142603493⟩,⟨true,141847999⟩⟩, ⟨⟨false,15320780⟩,⟨false,15415518⟩⟩,
        ⟨⟨true,1679221⟩,⟨true,1667393⟩⟩, ⟨⟨false,182635⟩,⟨false,184199⟩⟩,
        ⟨⟨true,20382⟩,⟨true,20066⟩⟩, ⟨⟨false,2154⟩,⟨false,2327⟩⟩, ⟨⟨true,334⟩,⟨true,176⟩⟩], [
        ⟨⟨false,11310036427139⟩,⟨false,11322514961221⟩⟩,
        ⟨⟨true,1158326997242⟩,⟨true,1156077291430⟩⟩,
        ⟨⟨false,119782842201⟩,⟨false,120116704787⟩⟩,
        ⟨⟨true,12609609319⟩,⟨true,12564020727⟩⟩, ⟨⟨false,1332397579⟩,⟨false,1338355305⟩⟩,
        ⟨⟨true,143444341⟩,⟨true,142685513⟩⟩, ⟨⟨false,15412553⟩,⟨false,15507727⟩⟩,
        ⟨⟨true,1689393⟩,⟨true,1677509⟩⟩, ⟨⟨false,183763⟩,⟨false,185329⟩⟩,
        ⟨⟨true,20506⟩,⟨true,20191⟩⟩, ⟨⟨false,2169⟩,⟨false,2341⟩⟩, ⟨⟨true,335⟩,⟨true,176⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12665583111707⟩,⟨false,12679094483104⟩⟩, [
        ⟨⟨false,12602547197338⟩,⟨false,12616081672760⟩⟩,
        ⟨⟨true,1245190600605⟩,⟨true,1242770803351⟩⟩,
        ⟨⟨false,125532463048⟩,⟨false,125884585283⟩⟩,
        ⟨⟨true,12984298272⟩,⟨true,12937029773⟩⟩, ⟨⟨false,1355577220⟩,⟨false,1361675304⟩⟩,
        ⟨⟨true,144770680⟩,⟨true,144001103⟩⟩, ⟨⟨false,15471415⟩,⟨false,15567357⟩⟩,
        ⟨⟨true,1689911⟩,⟨true,1677951⟩⟩, ⟨⟨false,183354⟩,⟨false,184976⟩⟩,
        ⟨⟨true,20460⟩,⟨true,20093⟩⟩, ⟨⟨false,2138⟩,⟨false,2359⟩⟩, ⟨⟨true,366⟩,⟨true,160⟩⟩], [
        ⟨⟨false,12665583111707⟩,⟨false,12679094483104⟩⟩,
        ⟨⟨true,1251690685843⟩,⟨true,1249267530138⟩⟩,
        ⟨⟨false,126213245810⟩,⟨false,126566313548⟩⟩,
        ⟨⟨true,13056783476⟩,⟨true,13009351914⟩⟩, ⟨⟨false,1363347840⟩,⟨false,1369470161⟩⟩,
        ⟨⟨true,145616864⟩,⟨true,144843919⟩⟩, ⟨⟨false,15563561⟩,⟨false,15659941⟩⟩,
        ⟨⟨true,1700108⟩,⟨true,1688092⟩⟩, ⟨⟨false,184484⟩,⟨false,186107⟩⟩,
        ⟨⟨true,20584⟩,⟨true,20218⟩⟩, ⟨⟨false,2153⟩,⟨false,2373⟩⟩, ⟨⟨true,367⟩,⟨true,160⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13495603628898⟩,⟨false,13509624377192⟩⟩, [
        ⟨⟨false,13431345929632⟩,⟨false,13445391756958⟩⟩,
        ⟨⟨true,1290071872787⟩,⟨true,1287564985592⟩⟩,
        ⟨⟨false,127968188366⟩,⟨false,128328375468⟩⟩,
        ⟨⟨true,13118151904⟩,⟨true,13070254822⟩⟩, ⟨⟨false,1362905407⟩,⟨false,1369048703⟩⟩,
        ⟨⟨true,145179078⟩,⟨true,144406365⟩⟩, ⟨⟨false,15493930⟩,⟨false,15590107⟩⟩,
        ⟨⟨true,1691206⟩,⟨true,1679186⟩⟩, ⟨⟨false,183402⟩,⟨false,185072⟩⟩,
        ⟨⟨true,20492⟩,⟨true,20077⟩⟩, ⟨⟨false,2122⟩,⟨false,2391⟩⟩, ⟨⟨true,398⟩,⟨true,144⟩⟩], [
        ⟨⟨false,13495603628898⟩,⟨false,13509624377192⟩⟩,
        ⟨⟨true,1296638771671⟩,⟨true,1294128539545⟩⟩,
        ⟨⟨false,128652647043⟩,⟨false,129013784247⟩⟩,
        ⟨⟨true,13190840955⟩,⟨true,13142780261⟩⟩, ⟨⟨false,1370687325⟩,⟨false,1376854911⟩⟩,
        ⟨⟨true,146025898⟩,⟨true,145249815⟩⟩, ⟨⟨false,15586109⟩,⟨false,15682728⟩⟩,
        ⟨⟨true,1701403⟩,⟨true,1689330⟩⟩, ⟨⟨false,184532⟩,⟨false,186203⟩⟩,
        ⟨⟨true,20616⟩,⟨true,20202⟩⟩, ⟨⟨false,2137⟩,⟨false,2405⟩⟩, ⟨⟨true,399⟩,⟨true,144⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13999312513899⟩,⟨false,14013567750812⟩⟩, [
        ⟨⟨false,13934660932895⟩,⟨false,13948942177907⟩⟩,
        ⟨⟨true,1309876954393⟩,⟨true,1307326667343⟩⟩,
        ⟨⟨false,128753136016⟩,⟨false,129116455458⟩⟩,
        ⟨⟨true,13149859080⟩,⟨true,13101777520⟩⟩, ⟨⟨false,1364184378⟩,⟨false,1370337654⟩⟩,
        ⟨⟨true,145231994⟩,⟨true,144458736⟩⟩, ⟨⟨false,15496074⟩,⟨false,15592318⟩⟩,
        ⟨⟨true,1691320⟩,⟨true,1679251⟩⟩, ⟨⟨false,183386⟩,⟨false,185104⟩⟩,
        ⟨⟨true,20524⟩,⟨true,20061⟩⟩, ⟨⟨false,2106⟩,⟨false,2423⟩⟩, ⟨⟨true,430⟩,⟨true,128⟩⟩], [
        ⟨⟨false,13999312513899⟩,⟨false,14013567750812⟩⟩,
        ⟨⟨true,1316459663567⟩,⟨true,1313906039011⟩⟩,
        ⟨⟨false,129438236464⟩,⟨false,129802506963⟩⟩,
        ⟨⟨true,13222574511⟩,⟨true,13174329248⟩⟩, ⟨⟨false,1371967381⟩,⟨false,1378144956⟩⟩,
        ⟨⟨true,146078860⟩,⟨true,145302232⟩⟩, ⟨⟨false,15588254⟩,⟨false,15684941⟩⟩,
        ⟨⟨true,1701518⟩,⟨true,1689395⟩⟩, ⟨⟨false,184516⟩,⟨false,186235⟩⟩,
        ⟨⟨true,20648⟩,⟨true,20186⟩⟩, ⟨⟨false,2121⟩,⟨false,2437⟩⟩, ⟨⟨true,431⟩,⟨true,128⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14302273586057⟩,⟨false,14316624992114⟩⟩, [
        ⟨⟨false,14237528684844⟩,⟨false,14251906447533⟩⟩,
        ⟨⟨true,1317286926870⟩,⟨true,1314714915118⟩⟩,
        ⟨⟨false,128938868850⟩,⟨false,129303242903⟩⟩,
        ⟨⟨true,13154694968⟩,⟨true,13106572454⟩⟩, ⟨⟨false,1364311024⟩,⟨false,1370465790⟩⟩,
        ⟨⟨true,145235473⟩,⟨true,144462129⟩⟩, ⟨⟨false,15496143⟩,⟨false,15592438⟩⟩,
        ⟨⟨true,1691352⟩,⟨true,1679235⟩⟩, ⟨⟨false,183370⟩,⟨false,185136⟩⟩,
        ⟨⟨true,20556⟩,⟨true,20045⟩⟩, ⟨⟨false,2090⟩,⟨false,2455⟩⟩, ⟨⟨true,462⟩,⟨true,112⟩⟩], [
        ⟨⟨false,14302273586057⟩,⟨false,14316624992114⟩⟩,
        ⟨⟨true,1323872043278⟩,⟨true,1321296695795⟩⟩,
        ⟨⟨false,129624032930⟩,⟨false,129989358187⟩⟩,
        ⟨⟨true,13227412124⟩,⟨true,13179125896⟩⟩, ⟨⟨false,1372094070⟩,⟨false,1378273135⟩⟩,
        ⟨⟨true,146082340⟩,⟨true,145305626⟩⟩, ⟨⟨false,15588323⟩,⟨false,15685061⟩⟩,
        ⟨⟨true,1701550⟩,⟨true,1689379⟩⟩, ⟨⟨false,184500⟩,⟨false,186267⟩⟩,
        ⟨⟨true,20680⟩,⟨true,20170⟩⟩, ⟨⟨false,2105⟩,⟨false,2469⟩⟩, ⟨⟨true,463⟩,⟨true,112⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14482870564169⟩,⟨false,14497252565452⟩⟩, [
        ⟨⟨false,14418115860663⟩,⟨false,14432524290141⟩⟩,
        ⟨⟨true,1319003031480⟩,⟨true,1316419892857⟩⟩,
        ⟨⟨false,128958281977⟩,⟨false,129322894260⟩⟩,
        ⟨⟨true,13154942675⟩,⟨true,13106815691⟩⟩, ⟨⟨false,1364314225⟩,⟨false,1370469108⟩⟩,
        ⟨⟨true,145235546⟩,⟨true,144462154⟩⟩, ⟨⟨false,15496127⟩,⟨false,15592470⟩⟩,
        ⟨⟨true,1691384⟩,⟨true,1679219⟩⟩, ⟨⟨false,183354⟩,⟨false,185168⟩⟩,
        ⟨⟨true,20588⟩,⟨true,20029⟩⟩, ⟨⟨false,2074⟩,⟨false,2487⟩⟩, ⟨⟨true,494⟩,⟨true,96⟩⟩], [
        ⟨⟨false,14482870564169⟩,⟨false,14497252565452⟩⟩,
        ⟨⟨true,1325588270625⟩,⟨true,1323001796276⟩⟩,
        ⟨⟨false,129643447678⟩,⟨false,130009011183⟩⟩,
        ⟨⟨true,13227659855⟩,⟨true,13179369155⟩⟩, ⟨⟨false,1372097271⟩,⟨false,1378276453⟩⟩,
        ⟨⟨true,146082413⟩,⟨true,145305651⟩⟩, ⟨⟨false,15588307⟩,⟨false,15685093⟩⟩,
        ⟨⟨true,1701582⟩,⟨true,1689363⟩⟩, ⟨⟨false,184484⟩,⟨false,186299⟩⟩,
        ⟨⟨true,20712⟩,⟨true,20154⟩⟩, ⟨⟨false,2089⟩,⟨false,2501⟩⟩, ⟨⟨true,495⟩,⟨true,96⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14589559767194⟩,⟨false,14603958843006⟩⟩, [
        ⟨⟨false,14524802401143⟩,⟨false,14539227933920⟩⟩,
        ⟨⟨true,1318412193654⟩,⟨true,1315822687853⟩⟩,
        ⟨⟨false,128963538788⟩,⟨false,129328229850⟩⟩,
        ⟨⟨true,13154890014⟩,⟨true,13106761876⟩⟩, ⟨⟨false,1364314773⟩,⟨false,1370469716⟩⟩,
        ⟨⟨true,145235559⟩,⟨true,144462119⟩⟩, ⟨⟨false,15496111⟩,⟨false,15592502⟩⟩,
        ⟨⟨true,1691401⟩,⟨true,1679188⟩⟩, ⟨⟨false,183338⟩,⟨false,185200⟩⟩,
        ⟨⟨true,20605⟩,⟨true,19998⟩⟩, ⟨⟨false,2058⟩,⟨false,2519⟩⟩, ⟨⟨true,511⟩,⟨true,65⟩⟩], [
        ⟨⟨false,14589559767194⟩,⟨false,14603958843006⟩⟩,
        ⟨⟨true,1324997406062⟩,⟨true,1322404564778⟩⟩,
        ⟨⟨false,129648704777⟩,⟨false,130014347061⟩⟩,
        ⟨⟨true,13227607190⟩,⟨true,13179315336⟩⟩, ⟨⟨false,1372097819⟩,⟨false,1378277061⟩⟩,
        ⟨⟨true,146082426⟩,⟨true,145305616⟩⟩, ⟨⟨false,15588291⟩,⟨false,15685125⟩⟩,
        ⟨⟨true,1701599⟩,⟨true,1689332⟩⟩, ⟨⟨false,184468⟩,⟨false,186331⟩⟩,
        ⟨⟨true,20729⟩,⟨true,20123⟩⟩, ⟨⟨false,2073⟩,⟨false,2533⟩⟩, ⟨⟨true,512⟩,⟨true,65⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14652020983306⟩,⟨false,14666439961887⟩⟩, [
        ⟨⟨false,14587249622740⟩,⟨false,14601695131933⟩⟩,
        ⟨⟨true,1317122070406⟩,⟨true,1314528394087⟩⟩,
        ⟨⟨false,128991369928⟩,⟨false,129356222219⟩⟩,
        ⟨⟨true,13154265562⟩,⟨true,13106132058⟩⟩, ⟨⟨false,1364329259⟩,⟨false,1370484403⟩⟩,
        ⟨⟨true,145235236⟩,⟨true,144461746⟩⟩, ⟨⟨false,15496098⟩,⟨false,15592537⟩⟩,
        ⟨⟨true,1691417⟩,⟨true,1679156⟩⟩, ⟨⟨false,183322⟩,⟨false,185232⟩⟩,
        ⟨⟨true,20621⟩,⟨true,19966⟩⟩, ⟨⟨false,2042⟩,⟨false,2551⟩⟩, ⟨⟨true,527⟩,⟨true,33⟩⟩], [
        ⟨⟨false,14652020983306⟩,⟨false,14666439961887⟩⟩,
        ⟨⟨true,1323706968776⟩,⟨true,1321109957830⟩⟩,
        ⟨⟨false,129676543214⟩,⟨false,130042346721⟩⟩,
        ⟨⟨true,13226982561⟩,⟨true,13178685340⟩⟩, ⟨⟨false,1372112310⟩,⟨false,1378291752⟩⟩,
        ⟨⟨true,146082103⟩,⟨true,145305243⟩⟩, ⟨⟨false,15588278⟩,⟨false,15685160⟩⟩,
        ⟨⟨true,1701615⟩,⟨true,1689300⟩⟩, ⟨⟨false,184452⟩,⟨false,186363⟩⟩,
        ⟨⟨true,20745⟩,⟨true,20091⟩⟩, ⟨⟨false,2057⟩,⟨false,2565⟩⟩, ⟨⟨true,528⟩,⟨true,33⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14688263291356⟩,⟨false,14702699732996⟩⟩, [
        ⟨⟨false,14623468203146⟩,⟨false,14637931249656⟩⟩,
        ⟨⟨true,1315823143184⟩,⟨true,1313226617386⟩⟩,
        ⟨⟨false,129038641457⟩,⟨false,129403680027⟩⟩,
        ⟨⟨true,13152520237⟩,⟨true,13104376983⟩⟩, ⟨⟨false,1364394577⟩,⟨false,1370550233⟩⟩,
        ⟨⟨true,145232781⟩,⟨true,144459221⟩⟩, ⟨⟨false,15496168⟩,⟨false,15592657⟩⟩,
        ⟨⟨true,1691433⟩,⟨true,1679124⟩⟩, ⟨⟨false,183306⟩,⟨false,185264⟩⟩,
        ⟨⟨true,20637⟩,⟨true,19934⟩⟩, ⟨⟨false,2026⟩,⟨false,2583⟩⟩, ⟨⟨true,543⟩,⟨true,1⟩⟩], [
        ⟨⟨false,14688263291356⟩,⟨false,14702699732996⟩⟩,
        ⟨⟨true,1322407165568⟩,⟨true,1319807306292⟩⟩,
        ⟨⟨false,129723847539⟩,⟨false,130089837334⟩⟩,
        ⟨⟨true,13225235992⟩,⟨true,13176929018⟩⟩, ⟨⟨false,1372177676⟩,⟨false,1378357632⟩⟩,
        ⟨⟨true,146079646⟩,⟨true,145302715⟩⟩, ⟨⟨false,15588348⟩,⟨false,15685280⟩⟩,
        ⟨⟨true,1701631⟩,⟨true,1689268⟩⟩, ⟨⟨false,184436⟩,⟨false,186395⟩⟩,
        ⟨⟨true,20761⟩,⟨true,20059⟩⟩, ⟨⟨false,2041⟩,⟨false,2597⟩⟩, ⟨⟨true,544⟩,⟨true,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14709105162420⟩,⟨false,14723555143809⟩⟩, [
        ⟨⟨false,14644282556349⟩,⟨false,14658759199902⟩⟩,
        ⟨⟨true,1314758492699⟩,⟨true,1312159975769⟩⟩,
        ⟨⟨false,129093494479⟩,⟨false,129458709285⟩⟩,
        ⟨⟨true,13149673381⟩,⟨true,13101517309⟩⟩, ⟨⟨false,1364543378⟩,⟨false,1370699926⟩⟩,
        ⟨⟨true,145224972⟩,⟨true,144451310⟩⟩, ⟨⟨false,15496559⟩,⟨false,15593102⟩⟩,
        ⟨⟨true,1691435⟩,⟨true,1679078⟩⟩, ⟨⟨false,183290⟩,⟨false,185296⟩⟩,
        ⟨⟨true,20653⟩,⟨true,19902⟩⟩, ⟨⟨false,2010⟩,⟨false,2615⟩⟩, ⟨⟨true,559⟩,⟨false,31⟩⟩], [
        ⟨⟨false,14709105162420⟩,⟨false,14723555143809⟩⟩,
        ⟨⟨true,1321341086964⟩,⟨true,1318739237567⟩⟩,
        ⟨⟨false,129778775217⟩,⟨false,130144941285⟩⟩,
        ⟨⟨true,13222385203⟩,⟨true,13174065407⟩⟩, ⟨⟨false,1372326685⟩,⟨false,1378507535⟩⟩,
        ⟨⟨true,146071827⟩,⟨true,145294790⟩⟩, ⟨⟨false,15588739⟩,⟨false,15685725⟩⟩,
        ⟨⟨true,1701633⟩,⟨true,1689222⟩⟩, ⟨⟨false,184420⟩,⟨false,186427⟩⟩,
        ⟨⟨true,20777⟩,⟨true,20027⟩⟩, ⟨⟨false,2025⟩,⟨false,2629⟩⟩, ⟨⟨true,560⟩,⟨false,31⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14720983974349⟩,⟨false,14735443720653⟩⟩, [
        ⟨⟨false,14656134947991⟩,⟨false,14670621393837⟩⟩,
        ⟨⟨true,1313970113244⟩,⟨true,1311370173571⟩⟩,
        ⟨⟨false,129146162130⟩,⟨false,129511528637⟩⟩,
        ⟨⟨true,13146139497⟩,⟨true,13097969429⟩⟩, ⟨⟨false,1364781518⟩,⟨false,1370939287⟩⟩,
        ⟨⟨true,145208876⟩,⟨true,144435072⟩⟩, ⟨⟨false,15497632⟩,⟨false,15594229⟩⟩,
        ⟨⟨true,1691385⟩,⟨true,1678978⟩⟩, ⟨⟨false,183274⟩,⟨false,185328⟩⟩,
        ⟨⟨true,20669⟩,⟨true,19870⟩⟩, ⟨⟨false,1994⟩,⟨false,2647⟩⟩, ⟨⟨true,575⟩,⟨false,63⟩⟩], [
        ⟨⟨false,14720983974349⟩,⟨false,14735443720653⟩⟩,
        ⟨⟨true,1320550934718⟩,⟨true,1317947663240⟩⟩,
        ⟨⟨false,129831562332⟩,⟨false,130197880194⟩⟩,
        ⟨⟨true,13218843233⟩,⟨true,13170509426⟩⟩, ⟨⟨false,1372565374⟩,⟨false,1378747447⟩⟩,
        ⟨⟨true,146055693⟩,⟨true,145278511⟩⟩, ⟨⟨false,15589812⟩,⟨false,15686854⟩⟩,
        ⟨⟨true,1701581⟩,⟨true,1689122⟩⟩, ⟨⟨false,184404⟩,⟨false,186459⟩⟩,
        ⟨⟨true,20793⟩,⟨true,19995⟩⟩, ⟨⟨false,2009⟩,⟨false,2661⟩⟩, ⟨⟨true,576⟩,⟨false,63⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14727694008808⟩,⟨false,14742160458794⟩⟩, [
        ⟨⟨false,14662822374799⟩,⟨false,14677315545149⟩⟩,
        ⟨⟨true,1313421990418⟩,⟨true,1310821039104⟩⟩,
        ⟨⟨false,129191218037⟩,⟨false,129556707680⟩⟩,
        ⟨⟨true,13142425152⟩,⟨true,13094241441⟩⟩, ⟨⟨false,1365088609⟩,⟨false,1371247812⟩⟩,
        ⟨⟨true,145183435⟩,⟨true,144409444⟩⟩, ⟨⟨false,15499725⟩,⟨false,15596384⟩⟩,
        ⟨⟨true,1691233⟩,⟨true,1678777⟩⟩, ⟨⟨false,183264⟩,⟨false,185366⟩⟩,
        ⟨⟨true,20685⟩,⟨true,19838⟩⟩, ⟨⟨false,1978⟩,⟨false,2679⟩⟩, ⟨⟨true,591⟩,⟨false,95⟩⟩], [
        ⟨⟨false,14727694008808⟩,⟨false,14742160458794⟩⟩,
        ⟨⟨true,1320000948077⟩,⟨true,1317396665037⟩⟩,
        ⟨⟨false,129876772340⟩,⟨false,130243213480⟩⟩,
        ⟨⟨true,13215116114⟩,⟨true,13166768637⟩⟩, ⟨⟨false,1372873526⟩,⟨false,1379057037⟩⟩,
        ⟨⟨true,146030162⟩,⟨true,145252794⟩⟩, ⟨⟨false,15591913⟩,⟨false,15689016⟩⟩,
        ⟨⟨true,1701428⟩,⟨true,1688920⟩⟩, ⟨⟨false,184394⟩,⟨false,186497⟩⟩,
        ⟨⟨true,20809⟩,⟨true,19963⟩⟩, ⟨⟨false,1993⟩,⟨false,2693⟩⟩, ⟨⟨true,592⟩,⟨false,95⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14731450582700⟩,⟨false,14745921467961⟩⟩, [
        ⟨⟨false,14666561073520⟩,⟨false,14681058688539⟩⟩,
        ⟨⟨true,1313057506564⟩,⟨true,1310455849097⟩⟩,
        ⟨⟨false,129226825074⟩,⟨false,129592410980⟩⟩,
        ⟨⟨true,13138939492⟩,⟨true,13090743453⟩⟩, ⟨⟨false,1365430530⟩,⟨false,1371591251⟩⟩,
        ⟨⟨true,145149843⟩,⟨true,144375634⟩⟩, ⟨⟨false,15503012⟩,⟨false,15599739⟩⟩,
        ⟨⟨true,1690929⟩,⟨true,1678425⟩⟩, ⟨⟨false,183272⟩,⟨false,185422⟩⟩,
        ⟨⟨true,20701⟩,⟨true,19806⟩⟩, ⟨⟨false,1962⟩,⟨false,2711⟩⟩, ⟨⟨true,607⟩,⟨false,127⟩⟩], [
        ⟨⟨false,14731450582700⟩,⟨false,14745921467961⟩⟩,
        ⟨⟨true,1319634714312⟩,⟨true,1317029724684⟩⟩,
        ⟨⟨false,129912551039⟩,⟨false,130279088626⟩⟩,
        ⟨⟨true,13211613582⟩,⟨true,13163253738⟩⟩, ⟨⟨false,1373217109⟩,⟨false,1379402143⟩⟩,
        ⟨⟨true,145996409⟩,⟨true,145218817⟩⟩, ⟨⟨false,15595217⟩,⟨false,15692388⟩⟩,
        ⟨⟨true,1701124⟩,⟨true,1688567⟩⟩, ⟨⟨false,184402⟩,⟨false,186553⟩⟩,
        ⟨⟨true,20825⟩,⟨true,19931⟩⟩, ⟨⟨false,1977⟩,⟨false,2725⟩⟩, ⟨⟨true,608⟩,⟨false,127⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14733534951484⟩,⟨false,14748008685866⟩⟩, [
        ⟨⟨false,14668632114555⟩,⟨false,14683132581153⟩⟩,
        ⟨⟨true,1312823282980⟩,⟨true,1310221143020⟩⟩,
        ⟨⟨false,129253355710⟩,⟨false,129619014745⟩⟩,
        ⟨⟨true,13135929704⟩,⟨true,13087723148⟩⟩, ⟨⟨false,1365772497⟩,⟨false,1371934701⟩⟩,
        ⟨⟨true,145110947⟩,⟨true,144336500⟩⟩, ⟨⟨false,15507423⟩,⟨false,15604224⟩⟩,
        ⟨⟨true,1690446⟩,⟨true,1677891⟩⟩, ⟨⟨false,183307⟩,⟨false,185505⟩⟩,
        ⟨⟨true,20717⟩,⟨true,19774⟩⟩, ⟨⟨false,1946⟩,⟨false,2743⟩⟩, ⟨⟨true,623⟩,⟨false,159⟩⟩], [
        ⟨⟨false,14733534951484⟩,⟨false,14748008685866⟩⟩,
        ⟨⟨true,1319398978710⟩,⟨true,1316793505808⟩⟩,
        ⟨⟨false,129939253478⟩,⟨false,130305864410⟩⟩,
        ⟨⟨true,13208584242⟩,⟨true,13160213839⟩⟩, ⟨⟨false,1373561302⟩,⟨false,1379747826⟩⟩,
        ⟨⟨true,145957260⟩,⟨true,145179427⟩⟩, ⟨⟨false,15599656⟩,⟨false,15696904⟩⟩,
        ⟨⟨true,1700638⟩,⟨true,1688030⟩⟩, ⟨⟨false,184437⟩,⟨false,186636⟩⟩,
        ⟨⟨true,20841⟩,⟨true,19899⟩⟩, ⟨⟨false,1961⟩,⟨false,2757⟩⟩, ⟨⟨true,624⟩,⟨false,159⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,579207018204⟩,⟨true,569389950098⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,579207018204⟩,⟨true,569389950098⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z26B1
