import Discharge.CalEarly.P3Z91D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z91B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z91D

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

private def midA : Iv := ⟨⟨false,22705271590942⟩,⟨false,22707310719456⟩⟩
private def halfA : Iv := ⟨⟨false,4015726710720⟩,⟨false,4015790058204⟩⟩
private def midB : Iv := ⟨⟨false,30746526765039⟩,⟨false,30747578003039⟩⟩
private def halfB : Iv := ⟨⟨false,4024477225377⟩,⟨false,4025528463377⟩⟩
private def midDiff : Iv := ⟨⟨true,8041255174099⟩,⟨true,8040267283579⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141232142686⟩,⟨true,4141174794777⟩⟩,
    ⟨⟨false,132057239052⟩,⟨false,132058166876⟩⟩, ⟨⟨false,1180655851⟩,⟨false,1180746755⟩⟩,
    ⟨⟨true,13612512⟩,⟨true,13612381⟩⟩, ⟨⟨true,1048698⟩,⟨true,1048606⟩⟩,
    ⟨⟨false,10887⟩,⟨false,10891⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141177114384⟩,⟨false,4141229858923⟩⟩,
    ⟨⟨false,127717591650⟩,⟨false,127753615012⟩⟩, ⟨⟨false,1380138387⟩,⟨false,1380810693⟩⟩,
    ⟨⟨true,11053760⟩,⟨true,11040948⟩⟩, ⟨⟨true,1169160⟩,⟨true,1167874⟩⟩,
    ⟨⟨false,3944⟩,⟨false,3967⟩⟩, ⟨⟨false,1685⟩,⟨false,1693⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1845897247528⟩,⟨false,1846505635690⟩⟩, [
        ⟨⟨false,1834308363995⟩,⟨false,1834923118889⟩⟩,
        ⟨⟨true,205798768339⟩,⟨true,205627014508⟩⟩,
        ⟨⟨false,23082617900⟩,⟨false,23113676205⟩⟩, ⟨⟨true,2599511381⟩,⟨true,2594669649⟩⟩,
        ⟨⟨false,292055453⟩,⟨false,292755493⟩⟩, ⟨⟨true,33014326⟩,⟨true,32917584⟩⟩,
        ⟨⟨false,3715016⟩,⟨false,3728015⟩⟩, ⟨⟨true,421538⟩,⟨true,419798⟩⟩,
        ⟨⟨false,47485⟩,⟨false,47739⟩⟩, ⟨⟨true,5433⟩,⟨true,5357⟩⟩,
        ⟨⟨false,584⟩,⟨false,638⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1845897247528⟩,⟨false,1846505635690⟩⟩,
        ⟨⟨true,207101424069⟩,⟨true,206929707370⟩⟩,
        ⟨⟨false,23229249896⟩,⟨false,23260381874⟩⟩, ⟨⟨true,2616055666⟩,⟨true,2611196685⟩⟩,
        ⟨⟨false,293920681⟩,⟨false,294623704⟩⟩, ⟨⟨true,33225568⟩,⟨true,33128363⟩⟩,
        ⟨⟨false,3738868⟩,⟨false,3751933⟩⟩, ⟨⟨true,424247⟩,⟨true,422504⟩⟩,
        ⟨⟨false,47792⟩,⟨false,48044⟩⟩, ⟨⟨true,5469⟩,⟨true,5394⟩⟩,
        ⟨⟨false,587⟩,⟨false,643⟩⟩, ⟨⟨true,94⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3188272286504⟩,⟨false,3189272027935⟩⟩, [
        ⟨⟨false,3170289230399⟩,⟨false,3171299889712⟩⟩,
        ⟨⟨true,336274548172⟩,⟨true,335989323905⟩⟩,
        ⟨⟨false,35826423276⟩,⟨false,35876058691⟩⟩, ⟨⟨true,3850133921⟩,⟨true,3842723154⟩⟩,
        ⟨⟨false,414501382⟩,⟨false,415528699⟩⟩, ⟨⟨true,45088372⟩,⟨true,44951882⟩⟩,
        ⟨⟨false,4899816⟩,⟨false,4917517⟩⟩, ⟨⟨true,538942⟩,⟨true,536628⟩⟩,
        ⟨⟨false,59007⟩,⟨false,59361⟩⟩, ⟨⟨true,6606⟩,⟨true,6475⟩⟩,
        ⟨⟨false,673⟩,⟨false,776⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3188272286504⟩,⟨false,3189272027935⟩⟩,
        ⟨⟨true,338203347369⟩,⟨true,337918229202⟩⟩,
        ⟨⟨false,36034493145⟩,⟨false,36084233233⟩⟩, ⟨⟨true,3872723370⟩,⟨true,3865288516⟩⟩,
        ⟨⟨false,416961112⟩,⟨false,417992461⟩⟩, ⟨⟨true,45358390⟩,⟨true,45221289⟩⟩,
        ⟨⟨false,4929461⟩,⟨false,4947245⟩⟩, ⟨⟨true,542226⟩,⟨true,539908⟩⟩,
        ⟨⟨false,59370⟩,⟨false,59726⟩⟩, ⟨⟨true,6650⟩,⟨true,6518⟩⟩,
        ⟨⟨false,676⟩,⟨false,782⟩⟩, ⟨⟨true,130⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4156376109563⟩,⟨false,4157621297876⟩⟩, [
        ⟨⟨false,4135052545705⟩,⟨false,4136311717285⟩⟩,
        ⟨⟨true,416410360156⟩,⟨true,416050497411⟩⟩,
        ⟨⟨false,42487317944⟩,⟨false,42547776494⟩⟩, ⟨⟨true,4406999912⟩,⟨true,4398291538⟩⟩,
        ⟨⟨false,460954895⟩,⟨false,462124609⟩⟩, ⟨⟨true,48996867⟩,⟨true,48845502⟩⟩,
        ⟨⟨false,5226930⟩,⟨false,5246163⟩⟩, ⟨⟨true,566654⟩,⟨true,564162⟩⟩,
        ⟨⟨false,61310⟩,⟨false,61724⟩⟩, ⟨⟨true,6829⟩,⟨true,6647⟩⟩,
        ⟨⟨false,665⟩,⟨false,817⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4156376109563⟩,⟨false,4157621297876⟩⟩,
        ⟨⟨true,418617727478⟩,⟨true,418258027885⟩⟩,
        ⟨⟨false,42718685062⟩,⟨false,42779260529⟩⟩, ⟨⟨true,4431544593⟩,⟨true,4422809637⟩⟩,
        ⟨⟨false,463578693⟩,⟨false,464752774⟩⟩, ⟨⟨true,49280741⟩,⟨true,49128727⟩⟩,
        ⟨⟨false,5257742⟩,⟨false,5277062⟩⟩, ⟨⟨true,570037⟩,⟨true,567542⟩⟩,
        ⟨⟨false,61680⟩,⟨false,62099⟩⟩, ⟨⟨true,6875⟩,⟨true,6690⟩⟩,
        ⟨⟨false,669⟩,⟨false,823⟩⟩, ⟨⟨true,162⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4848767602084⟩,⟨false,4850162053680⟩⟩, [
        ⟨⟨false,4825821217283⟩,⟨false,4827231591793⟩⟩,
        ⟨⟨true,463654648169⟩,⟨true,463245770489⟩⟩,
        ⟨⟨false,45724113067⟩,⟨false,45790669081⟩⟩, ⟨⟨true,4630432523⟩,⟨true,4621110287⟩⟩,
        ⟨⟨false,476349561⟩,⟨false,477575533⟩⟩, ⟨⟨true,50069175⟩,⟨true,49912893⟩⟩,
        ⟨⟨false,5301178⟩,⟨false,5320857⟩⟩, ⟨⟨true,571893⟩,⟨true,569326⟩⟩,
        ⟨⟨false,61649⟩,⟨false,62115⟩⟩, ⟨⟨true,6878⟩,⟨true,6648⟩⟩,
        ⟨⟨false,649⟩,⟨false,849⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4848767602084⟩,⟨false,4850162053680⟩⟩,
        ⟨⟨true,465973694265⟩,⟨true,465565015389⟩⟩,
        ⟨⟨false,45963198648⟩,⟨false,46029876063⟩⟩, ⟨⟨true,4655513179⟩,⟨true,4646163558⟩⟩,
        ⟨⟨false,479010595⟩,⟨false,480241021⟩⟩, ⟨⟨true,50355654⟩,⟨true,50198716⟩⟩,
        ⟨⟨false,5332170⟩,⟨false,5351937⟩⟩, ⟨⟨true,575290⟩,⟨true,572717⟩⟩,
        ⟨⟨false,62021⟩,⟨false,62491⟩⟩, ⟨⟨true,6924⟩,⟨true,6691⟩⟩,
        ⟨⟨false,653⟩,⟨false,855⟩⟩, ⟨⟨true,194⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5339860022097⟩,⟨false,5341341724265⟩⟩, [
        ⟨⟨false,5316203140046⟩,⟨false,5317701901797⟩⟩,
        ⟨⟨true,489966885824⟩,⟨true,489525802772⟩⟩,
        ⟨⟨false,47141282549⟩,⟨false,47211111910⟩⟩, ⟨⟨true,4707582278⟩,⟨true,4697996028⟩⟩,
        ⟨⟨false,480545264⟩,⟨false,481790555⟩⟩, ⟨⟨true,50300776⟩,⟨true,50143125⟩⟩,
        ⟨⟨false,5313866⟩,⟨false,5333666⟩⟩, ⟨⟨true,572626⟩,⟨true,570008⟩⟩,
        ⟨⟨false,61664⟩,⟨false,62178⟩⟩, ⟨⟨true,6910⟩,⟨true,6632⟩⟩,
        ⟨⟨false,633⟩,⟨false,881⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5339860022097⟩,⟨false,5341341724265⟩⟩,
        ⟨⟨true,492324460697⟩,⟨true,491883594316⟩⟩,
        ⟨⟨false,47382471655⟩,⟨false,47452423909⟩⟩, ⟨⟨true,4732778589⟩,⟨true,4723164738⟩⟩,
        ⟨⟨false,483212665⟩,⟨false,484462432⟩⟩, ⟨⟨true,50587611⟩,⟨true,50429299⟩⟩,
        ⟨⟨false,5344876⟩,⟨false,5364767⟩⟩, ⟨⟨true,576023⟩,⟨true,573399⟩⟩,
        ⟨⟨false,62036⟩,⟨false,62554⟩⟩, ⟨⟨true,6956⟩,⟨true,6675⟩⟩,
        ⟨⟨false,637⟩,⟨false,887⟩⟩, ⟨⟨true,226⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5685287163054⟩,⟨false,5686817157056⟩⟩, [
        ⟨⟨false,5661366668131⟩,⟨false,5662914319270⟩⟩,
        ⟨⟨true,503377027476⟩,⟨true,502914710823⟩⟩,
        ⟨⟨false,47666887178⟩,⟨false,47738343604⟩⟩, ⟨⟨true,4728549351⟩,⟨true,4718865588⟩⟩,
        ⟨⟨false,481382799⟩,⟨false,482633400⟩⟩, ⟨⟨true,50335013⟩,⟨true,50177058⟩⟩,
        ⟨⟨false,5315232⟩,⟨false,5335090⟩⟩, ⟨⟨true,572709⟩,⟨true,570041⟩⟩,
        ⟨⟨false,61648⟩,⟨false,62210⟩⟩, ⟨⟨true,6942⟩,⟨true,6616⟩⟩,
        ⟨⟨false,617⟩,⟨false,913⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5685287163054⟩,⟨false,5686817157056⟩⟩,
        ⟨⟨true,505745062328⟩,⟨true,505282969186⟩⟩,
        ⟨⟨false,47908496341⟩,⟨false,47980076084⟩⟩, ⟨⟨true,4753762734⟩,⟨true,4744051326⟩⟩,
        ⟨⟨false,484050890⟩,⟨false,485305980⟩⟩, ⟨⟨true,50621874⟩,⟨true,50463261⟩⟩,
        ⟨⟨false,5346243⟩,⟨false,5366193⟩⟩, ⟨⟨true,576106⟩,⟨true,573432⟩⟩,
        ⟨⟨false,62020⟩,⟨false,62586⟩⟩, ⟨⟨true,6988⟩,⟨true,6659⟩⟩,
        ⟨⟨false,621⟩,⟨false,919⟩⟩, ⟨⟨true,258⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5926239644769⟩,⟨false,5927794212881⟩⟩, [
        ⟨⟨false,5902247719599⟩,⟨false,5903820203178⟩⟩,
        ⟨⟨true,509153127119⟩,⟨true,508676720538⟩⟩,
        ⟨⟨false,47809117124⟩,⟨false,47881270826⟩⟩, ⟨⟨true,4732186592⟩,⟨true,4722475812⟩⟩,
        ⟨⟨false,481476660⟩,⟨false,482728251⟩⟩, ⟨⟨true,50337557⟩,⟨true,50179528⟩⟩,
        ⟨⟨false,5315275⟩,⟨false,5335182⟩⟩, ⟨⟨true,572741⟩,⟨true,570025⟩⟩,
        ⟨⟨false,61632⟩,⟨false,62242⟩⟩, ⟨⟨true,6974⟩,⟨true,6600⟩⟩,
        ⟨⟨false,601⟩,⟨false,945⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5926239644769⟩,⟨false,5927794212881⟩⟩,
        ⟨⟨true,511522973351⟩,⟨true,511046791867⟩⟩,
        ⟨⟨false,48050773428⟩,⟨false,48123050538⟩⟩, ⟨⟨true,4757401235⟩,⟨true,4747662799⟩⟩,
        ⟨⟨false,484144784⟩,⟨false,485400867⟩⟩, ⟨⟨true,50624418⟩,⟨true,50465732⟩⟩,
        ⟨⟨false,5346286⟩,⟨false,5366285⟩⟩, ⟨⟨true,576138⟩,⟨true,573416⟩⟩,
        ⟨⟨false,62004⟩,⟨false,62618⟩⟩, ⟨⟨true,7020⟩,⟨true,6643⟩⟩,
        ⟨⟨false,605⟩,⟨false,951⟩⟩, ⟨⟨true,290⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6092921400807⟩,⟨false,6094486672969⟩⟩, [
        ⟨⟨false,6068921135867⟩,⟨false,6070504384599⟩⟩,
        ⟨⟨true,510659787591⟩,⟨true,510173946108⟩⟩,
        ⟨⟨false,47825637599⟩,⟨false,47897985955⟩⟩, ⟨⟨true,4732391948⟩,⟨true,4722677608⟩⟩,
        ⟨⟨false,481479255⟩,⟨false,482730943⟩⟩, ⟨⟨true,50337620⟩,⟨true,50179543⟩⟩,
        ⟨⟨false,5315259⟩,⟨false,5335214⟩⟩, ⟨⟨true,572773⟩,⟨true,570009⟩⟩,
        ⟨⟨false,61616⟩,⟨false,62274⟩⟩, ⟨⟨true,7006⟩,⟨true,6584⟩⟩,
        ⟨⟨false,585⟩,⟨false,977⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6092921400807⟩,⟨false,6094486672969⟩⟩,
        ⟨⟨true,513029735602⟩,⟨true,512544119238⟩⟩,
        ⟨⟨false,48067295222⟩,⟨false,48139766993⟩⟩, ⟨⟨true,4757606610⟩,⟨true,4747864612⟩⟩,
        ⟨⟨false,484147380⟩,⟨false,485403560⟩⟩, ⟨⟨true,50624481⟩,⟨true,50465747⟩⟩,
        ⟨⟨false,5346270⟩,⟨false,5366317⟩⟩, ⟨⟨true,576170⟩,⟨true,573400⟩⟩,
        ⟨⟨false,61988⟩,⟨false,62650⟩⟩, ⟨⟨true,7052⟩,⟨true,6627⟩⟩,
        ⟨⟨false,589⟩,⟨false,983⟩⟩, ⟨⟨true,322⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6207266705860⟩,⟨false,6208839278630⟩⟩, [
        ⟨⟨false,6183263304310⟩,⟨false,6184853884398⟩⟩,
        ⟨⟨true,509977584509⟩,⟨true,509485343004⟩⟩,
        ⟨⟨false,47831837058⟩,⟨false,47904271132⟩⟩, ⟨⟨true,4732328356⟩,⟨true,4722612725⟩⟩,
        ⟨⟨false,481479937⟩,⟨false,482731683⟩⟩, ⟨⟨true,50337633⟩,⟨true,50179508⟩⟩,
        ⟨⟨false,5315243⟩,⟨false,5335246⟩⟩, ⟨⟨true,572790⟩,⟨true,569978⟩⟩,
        ⟨⟨false,61600⟩,⟨false,62306⟩⟩, ⟨⟨true,7023⟩,⟨true,6553⟩⟩,
        ⟨⟨false,569⟩,⟨false,1009⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6207266705860⟩,⟨false,6208839278630⟩⟩,
        ⟨⟨true,512347500256⟩,⟨true,511855484158⟩⟩,
        ⟨⟨false,48073495037⟩,⟨false,48146052528⟩⟩, ⟨⟨true,4757543016⟩,⟨true,4747799724⟩⟩,
        ⟨⟨false,484148062⟩,⟨false,485404300⟩⟩, ⟨⟨true,50624494⟩,⟨true,50465712⟩⟩,
        ⟨⟨false,5346254⟩,⟨false,5366349⟩⟩, ⟨⟨true,576187⟩,⟨true,573369⟩⟩,
        ⟨⟨false,61972⟩,⟨false,62682⟩⟩, ⟨⟨true,7069⟩,⟨true,6596⟩⟩,
        ⟨⟨false,573⟩,⟨false,1015⟩⟩, ⟨⟨true,339⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6285056226490⟩,⟨false,6286637046778⟩⟩, [
        ⟨⟨false,6261034790344⟩,⟨false,6262633702703⟩⟩,
        ⟨⟨true,508341346761⟩,⟨true,507844701845⟩⟩,
        ⟨⟨false,47867728396⟩,⟨false,47940339003⟩⟩, ⟨⟨true,4731510926⟩,⟨true,4721789149⟩⟩,
        ⟨⟨false,481499164⟩,⟨false,482751134⟩⟩, ⟨⟨true,50337191⟩,⟨true,50179015⟩⟩,
        ⟨⟨false,5315233⟩,⟨false,5335284⟩⟩, ⟨⟨true,572806⟩,⟨true,569946⟩⟩,
        ⟨⟨false,61584⟩,⟨false,62338⟩⟩, ⟨⟨true,7039⟩,⟨true,6521⟩⟩,
        ⟨⟨false,553⟩,⟨false,1041⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6285056226490⟩,⟨false,6286637046778⟩⟩,
        ⟨⟨true,510710851640⟩,⟨true,510214433250⟩⟩,
        ⟨⟨false,48109396045⟩,⟨false,48182130071⟩⟩, ⟨⟨true,4756725354⟩,⟨true,4746975910⟩⟩,
        ⟨⟨false,484167296⟩,⟨false,485423756⟩⟩, ⟨⟨true,50624052⟩,⟨true,50465219⟩⟩,
        ⟨⟨false,5346244⟩,⟨false,5366387⟩⟩, ⟨⟨true,576203⟩,⟨true,573337⟩⟩,
        ⟨⟨false,61956⟩,⟨false,62714⟩⟩, ⟨⟨true,7085⟩,⟨true,6564⟩⟩,
        ⟨⟨false,557⟩,⟨false,1047⟩⟩, ⟨⟨true,355⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6337537638479⟩,⟨false,6339126252867⟩⟩, [
        ⟨⟨false,6313481267741⟩,⟨false,6315088072450⟩⟩,
        ⟨⟨true,506443928529⟩,⟨true,505944218546⟩⟩,
        ⟨⟨false,47937369386⟩,⟨false,48010190856⟩⟩, ⟨⟨true,4728918843⟩,⟨true,4719185555⟩⟩,
        ⟨⟨false,481596920⟩,⟨false,482849515⟩⟩, ⟨⟨true,50333478⟩,⟨true,50175229⟩⟩,
        ⟨⟨false,5315354⟩,⟨false,5335453⟩⟩, ⟨⟨true,572822⟩,⟨true,569914⟩⟩,
        ⟨⟨false,61568⟩,⟨false,62370⟩⟩, ⟨⟨true,7055⟩,⟨true,6489⟩⟩,
        ⟨⟨false,537⟩,⟨false,1073⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6337537638479⟩,⟨false,6339126252867⟩⟩,
        ⟨⟨true,508812133128⟩,⟨true,508312651462⟩⟩,
        ⟨⟨false,48179086096⟩,⟨false,48252030971⟩⟩, ⟨⟨true,4754131396⟩,⟨true,4744370435⟩⟩,
        ⟨⟨false,484265127⟩,⟨false,485522208⟩⟩, ⟨⟨true,50620337⟩,⟨true,50461429⟩⟩,
        ⟨⟨false,5346365⟩,⟨false,5366556⟩⟩, ⟨⟨true,576219⟩,⟨true,573305⟩⟩,
        ⟨⟨false,61940⟩,⟨false,62746⟩⟩, ⟨⟨true,7101⟩,⟨true,6532⟩⟩,
        ⟨⟨false,541⟩,⟨false,1079⟩⟩, ⟨⟨true,371⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6372650933394⟩,⟨false,6374246265353⟩⟩, [
        ⟨⟨false,6348547807203⟩,⟨false,6350161420122⟩⟩,
        ⟨⟨true,504642101793⟩,⟨true,504140236739⟩⟩,
        ⟨⟨false,48030621674⟩,⟨false,48103651215⟩⟩, ⟨⟨true,4724057878⟩,⟨true,4714308992⟩⟩,
        ⟨⟨false,481852070⟩,⟨false,483105777⟩⟩, ⟨⟨true,50320016⟩,⟨true,50161647⟩⟩,
        ⟨⟨false,5316049⟩,⟨false,5336199⟩⟩, ⟨⟨true,572807⟩,⟨true,569851⟩⟩,
        ⟨⟨false,61552⟩,⟨false,62402⟩⟩, ⟨⟨true,7071⟩,⟨true,6457⟩⟩,
        ⟨⟨false,521⟩,⟨false,1105⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6372650933394⟩,⟨false,6374246265353⟩⟩,
        ⟨⟨true,507007869273⟩,⟨true,506506234635⟩⟩,
        ⟨⟨false,48272466323⟩,⟨false,48345619279⟩⟩, ⟨⟨true,4749263669⟩,⟨true,4739487101⟩⟩,
        ⟨⟨false,484520639⟩,⟨false,485778830⟩⟩, ⟨⟨true,50606854⟩,⟨true,50447831⟩⟩,
        ⟨⟨false,5347061⟩,⟨false,5367303⟩⟩, ⟨⟨true,576204⟩,⟨true,573242⟩⟩,
        ⟨⟨false,61924⟩,⟨false,62778⟩⟩, ⟨⟨true,7117⟩,⟨true,6500⟩⟩,
        ⟨⟨false,525⟩,⟨false,1111⟩⟩, ⟨⟨true,387⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6395948969480⟩,⟨false,6397549763032⟩⟩, [
        ⟨⟨false,6371793841470⟩,⟨false,6373412990191⟩⟩,
        ⟨⟨true,503092683349⟩,⟨true,502589291452⟩⟩,
        ⟨⟨false,48134339763⟩,⟨false,48207556035⟩⟩, ⟨⟨true,4717084843⟩,⟨true,4707317956⟩⟩,
        ⟨⟨false,482322869⟩,⟨false,483578186⟩⟩, ⟨⟨true,50288117⟩,⟨true,50129569⟩⟩,
        ⟨⟨false,5318198⟩,⟨false,5338409⟩⟩, ⟨⟨true,572684⟩,⟨true,569678⟩⟩,
        ⟨⟨false,61538⟩,⟨false,62436⟩⟩, ⟨⟨true,7087⟩,⟨true,6425⟩⟩,
        ⟨⟨false,505⟩,⟨false,1137⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6395948969480⟩,⟨false,6397549763032⟩⟩,
        ⟨⟨true,505454954805⟩,⟨true,504951795340⟩⟩,
        ⟨⟨false,48376420464⟩,⟨false,48449760191⟩⟩, ⟨⟨true,4742274627⟩,⟨true,4732480045⟩⟩,
        ⟨⟨false,484992528⟩,⟨false,486252328⟩⟩, ⟨⟨true,50574880⟩,⟨true,50415679⟩⟩,
        ⟨⟨false,5349216⟩,⟨false,5369516⟩⟩, ⟨⟨true,576080⟩,⟨true,573067⟩⟩,
        ⟨⟨false,61910⟩,⟨false,62812⟩⟩, ⟨⟨true,7133⟩,⟨true,6468⟩⟩,
        ⟨⟨false,509⟩,⟨false,1143⟩⟩, ⟨⟨true,403⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6411279200468⟩,⟨false,6412884253468⟩⟩, [
        ⟨⟨false,6387072419943⟩,⟨false,6388695884084⟩⟩,
        ⟨⟨true,501840039926⟩,⟨true,501335550324⟩⟩,
        ⟨⟨false,48237333534⟩,⟨false,48310708340⟩⟩, ⟨⟨true,4708592047⟩,⟨true,4698806578⟩⟩,
        ⟨⟨false,483025189⟩,⟨false,484282508⟩⟩, ⟨⟨true,50229892⟩,⟨true,50071098⟩⟩,
        ⟨⟨false,5323017⟩,⟨false,5343298⟩⟩, ⟨⟨true,572305⟩,⟨true,569248⟩⟩,
        ⟨⟨false,61548⟩,⟨false,62494⟩⟩, ⟨⟨true,7103⟩,⟨true,6393⟩⟩,
        ⟨⟨false,489⟩,⟨false,1169⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6411279200468⟩,⟨false,6412884253468⟩⟩,
        ⟨⟨true,504198052100⟩,⟨true,503693796807⟩⟩,
        ⟨⟨false,48479766462⟩,⟨false,48553264807⟩⟩, ⟨⟨true,4733752618⟩,⟨true,4723939431⟩⟩,
        ⟨⟨false,485697278⟩,⟨false,486959084⟩⟩, ⟨⟨true,50516454⟩,⟨true,50357005⟩⟩,
        ⟨⟨false,5354053⟩,⟨false,5374421⟩⟩, ⟨⟨true,575699⟩,⟨true,572634⟩⟩,
        ⟨⟨false,61920⟩,⟨false,62870⟩⟩, ⟨⟨true,7149⟩,⟨true,6436⟩⟩,
        ⟨⟨false,493⟩,⟨false,1175⟩⟩, ⟨⟨true,419⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6421282879253⟩,⟨false,6422891149257⟩⟩, [
        ⟨⟨false,6397028626199⟩,⟨false,6398655346857⟩⟩,
        ⟨⟨true,500870468225⟩,⟨true,500365176558⟩⟩,
        ⟨⟨false,48331946939⟩,⟨false,48405451491⟩⟩, ⟨⟨true,4699340390⟩,⟨true,4689537081⟩⟩,
        ⟨⟨false,483931715⟩,⟨false,485191290⟩⟩, ⟨⟨true,50140903⟩,⟨true,49981797⟩⟩,
        ⟨⟨false,5331750⟩,⟨false,5352111⟩⟩, ⟨⟨true,571465⟩,⟨true,568354⟩⟩,
        ⟨⟨false,61609⟩,⟨false,62603⟩⟩, ⟨⟨true,7119⟩,⟨true,6361⟩⟩,
        ⟨⟨false,473⟩,⟨false,1201⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6421282879253⟩,⟨false,6422891149257⟩⟩,
        ⟨⟨true,503223838251⟩,⟨true,502718782298⟩⟩,
        ⟨⟨false,48574834729⟩,⟨false,48648462947⟩⟩, ⟨⟨true,4724456299⟩,⟨true,4714625236⟩⟩,
        ⟨⟨false,486608200⟩,⟨false,487872267⟩⟩, ⟨⟨true,50427031⟩,⟨true,50267270⟩⟩,
        ⟨⟨false,5362830⟩,⟨false,5383279⟩⟩, ⟨⟨true,574853⟩,⟨true,571738⟩⟩,
        ⟨⟨false,61981⟩,⟨false,62979⟩⟩, ⟨⟨true,7165⟩,⟨true,6404⟩⟩,
        ⟨⟨false,477⟩,⟨false,1207⟩⟩, ⟨⟨true,435⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6427756577193⟩,⟨false,6429367214177⟩⟩, [
        ⟨⟨false,6403461135883⟩,⟨false,6405090249728⟩⟩,
        ⟨⟨true,500144604762⟩,⟨true,499638729451⟩⟩,
        ⟨⟨false,48413981574⟩,⟨false,48487589429⟩⟩, ⟨⟨true,4690054869⟩,⟨true,4680235336⟩⟩,
        ⟨⟨false,484984365⟩,⟨false,486246314⟩⟩, ⟨⟨true,50021401⟩,⟨true,49861932⟩⟩,
        ⟨⟨false,5345318⟩,⟨false,5365771⟩⟩, ⟨⟨true,569942⟩,⟨true,566775⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62805⟩⟩, ⟨⟨true,7123⟩,⟨true,6317⟩⟩,
        ⟨⟨false,457⟩,⟨false,1233⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6427756577193⟩,⟨false,6429367214177⟩⟩,
        ⟨⟨true,502493312560⟩,⟨true,501987673803⟩⟩,
        ⟨⟨false,48657397900⟩,⟨false,48731129593⟩⟩, ⟨⟨true,4715110766⟩,⟨true,4705263432⟩⟩,
        ⟨⟨false,487667673⟩,⟨false,488934126⟩⟩, ⟨⟨true,50306751⟩,⟨true,50146625⟩⟩,
        ⟨⟨false,5376487⟩,⟨false,5397027⟩⟩, ⟨⟨true,573318⟩,⟨true,570151⟩⟩,
        ⟨⟨false,62135⟩,⟨false,63181⟩⟩, ⟨⟨true,7169⟩,⟨true,6360⟩⟩,
        ⟨⟨false,461⟩,⟨false,1239⟩⟩, ⟨⟨true,451⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5084092624701⟩,⟨false,5090214795101⟩⟩, [
        ⟨⟨false,5054197100900⟩,⟨false,5060324296447⟩⟩,
        ⟨⟨true,549225407345⟩,⟨true,548137729681⟩⟩,
        ⟨⟨false,59526774389⟩,⟨false,59691481060⟩⟩, ⟨⟨true,6496176271⟩,⟨true,6473130079⟩⟩,
        ⟨⟨false,704837493⟩,⟨false,707913759⟩⟩, ⟨⟨true,77245411⟩,⟨true,76847332⟩⟩,
        ⟨⟨false,8389287⟩,⟨false,8439706⟩⟩, ⟨⟨true,923297⟩,⟨true,916987⟩⟩,
        ⟨⟨false,100340⟩,⟨false,101151⟩⟩, ⟨⟨true,11113⟩,⟨true,10972⟩⟩,
        ⟨⟨false,1181⟩,⟨false,1246⟩⟩, ⟨⟨true,160⟩,⟨true,106⟩⟩], [
        ⟨⟨false,5084092624701⟩,⟨false,5090214795101⟩⟩,
        ⟨⟨true,552478393026⟩,⟨true,551388688214⟩⟩,
        ⟨⟨false,59880763092⟩,⟨false,60045974460⟩⟩, ⟨⟨true,6534857814⟩,⟨true,6511725218⟩⟩,
        ⟨⟨false,709050893⟩,⟨false,712140067⟩⟩, ⟨⟨true,77707758⟩,⟨true,77307891⟩⟩,
        ⟨⟨false,8439688⟩,⟨false,8490349⟩⟩, ⟨⟨true,928852⟩,⟨true,922507⟩⟩,
        ⟨⟨false,100946⟩,⟨false,101760⟩⟩, ⟨⟨true,11179⟩,⟨true,11042⟩⟩,
        ⟨⟨false,1188⟩,⟨false,1251⟩⟩, ⟨⟨true,161⟩,⟨true,107⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8316692451462⟩,⟨false,8326226439438⟩⟩, [
        ⟨⟨false,8272345880736⟩,⟨false,8281891016321⟩⟩,
        ⟨⟨true,853922980149⟩,⟨true,852256620605⟩⟩,
        ⟨⟨false,88317977785⟩,⟨false,88562070885⟩⟩, ⟨⟨true,9236599369⟩,⟨true,9203652959⟩⟩,
        ⟨⟨false,964249671⟩,⟨false,968495465⟩⟩, ⟨⟨true,102066593⟩,⟨true,101535042⟩⟩,
        ⟨⟨false,10742715⟩,⟨false,10808033⟩⟩, ⟨⟨true,1149664⟩,⟨true,1141690⟩⟩,
        ⟨⟨false,121815⟩,⟨false,122836⟩⟩, ⟨⟨true,13215⟩,⟨true,13004⟩⟩,
        ⟨⟨false,1354⟩,⟨false,1473⟩⟩, ⟨⟨true,204⟩,⟨true,99⟩⟩], [
        ⟨⟨false,8316692451462⟩,⟨false,8326226439438⟩⟩,
        ⟨⟨true,858547103127⟩,⟨true,856878108950⟩⟩,
        ⟨⟨false,88802174066⟩,⟨false,89046944233⟩⟩, ⟨⟨true,9287700079⟩,⟨true,9254639780⟩⟩,
        ⟨⟨false,969644363⟩,⟨false,973906759⟩⟩, ⟨⟨true,102642192⟩,⟨true,102108399⟩⟩,
        ⟨⟨false,10803905⟩,⟨false,10869519⟩⟩, ⟨⟨true,1156257⟩,⟨true,1148246⟩⟩,
        ⟨⟨false,122519⟩,⟨false,123547⟩⟩, ⟨⟨true,13290⟩,⟨true,13087⟩⟩,
        ⟨⟨false,1361⟩,⟨false,1478⟩⟩, ⟨⟨true,205⟩,⟨true,100⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10354933192996⟩,⟨false,10366315392704⟩⟩, [
        ⟨⟨false,10303969929905⟩,⟨false,10315368037667⟩⟩,
        ⟨⟨true,1017709248846⟩,⟨true,1015740798241⟩⟩,
        ⟨⟨false,101506443634⟩,⟨false,101787491926⟩⟩,
        ⟨⟨true,10307177332⟩,⟨true,10270204607⟩⟩, ⟨⟨false,1050710350⟩,⟨false,1055368322⟩⟩,
        ⟨⟨true,109132785⟩,⟨true,108560610⟩⟩, ⟨⟨false,11314899⟩,⟨false,11384147⟩⟩,
        ⟨⟨true,1196756⟩,⟨true,1188382⟩⟩, ⟨⟨false,125612⟩,⟨false,126714⟩⟩,
        ⟨⟨true,13557⟩,⟨true,13294⟩⟩, ⟨⟨false,1354⟩,⟨false,1522⟩⟩, ⟨⟨true,236⟩,⟨true,83⟩⟩], [
        ⟨⟨false,10354933192996⟩,⟨false,10366315392704⟩⟩,
        ⟨⟨true,1022868602767⟩,⟨true,1020897382254⟩⟩,
        ⟨⟨false,102034018085⟩,⟨false,102315797373⟩⟩,
        ⟨⟨true,10361810807⟩,⟨true,10324716259⟩⟩, ⟨⟨false,1056392123⟩,⟨false,1061067644⟩⟩,
        ⟨⟨true,109731920⟩,⟨true,109157401⟩⟩, ⟨⟨false,11378003⟩,⟨false,11447560⟩⟩,
        ⟨⟨true,1203506⟩,⟨true,1195096⟩⟩, ⟨⟨false,126331⟩,⟨false,127437⟩⟩,
        ⟨⟨true,13634⟩,⟨true,13378⟩⟩, ⟨⟨false,1361⟩,⟨false,1527⟩⟩, ⟨⟨true,237⟩,⟨true,84⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11629386862542⟩,⟨false,11641735306400⟩⟩, [
        ⟨⟨false,11575604637187⟩,⟨false,11587972051536⟩⟩,
        ⟨⟨true,1102247065971⟩,⟨true,1100123417493⟩⟩,
        ⟨⟨false,107126718933⟩,⟨false,107424304338⟩⟩,
        ⟨⟨true,10684407707⟩,⟨true,10645905059⟩⟩, ⟨⟨false,1075914086⟩,⟨false,1080703878⟩⟩,
        ⟨⟨true,110840296⟩,⟨true,110257205⟩⟩, ⟨⟨false,11429473⟩,⟨false,11499626⟩⟩,
        ⟨⟨true,1204610⟩,⟨true,1196125⟩⟩, ⟨⟨false,126113⟩,⟨false,127272⟩⟩,
        ⟨⟨true,13618⟩,⟨true,13306⟩⟩, ⟨⟨false,1338⟩,⟨false,1554⟩⟩, ⟨⟨true,268⟩,⟨true,67⟩⟩], [
        ⟨⟨false,11629386862542⟩,⟨false,11641735306400⟩⟩,
        ⟨⟨true,1107594869397⟩,⟨true,1105468442611⟩⟩,
        ⟨⟨false,107666934973⟩,⟨false,107965266552⟩⟩,
        ⟨⟨true,10739894194⟩,⟨true,10701267695⟩⟩, ⟨⟨false,1081653336⟩,⟨false,1086460879⟩⟩,
        ⟨⟨true,111443346⟩,⟨true,110857892⟩⟩, ⟨⟨false,11492840⟩,⟨false,11563306⟩⟩,
        ⟨⟨true,1211376⟩,⟨true,1202859⟩⟩, ⟨⟨false,126833⟩,⟨false,127996⟩⟩,
        ⟨⟨true,13695⟩,⟨true,13390⟩⟩, ⟨⟨false,1345⟩,⟨false,1559⟩⟩, ⟨⟨true,269⟩,⟨true,68⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12419624418837⟩,⟨false,12432454612612⟩⟩, [
        ⟨⟨false,12364758564325⟩,⟨false,12377609427990⟩⟩,
        ⟨⟨true,1143492060602⟩,⟨true,1141289830033⟩⟩,
        ⟨⟨false,109287254429⟩,⟨false,109591851040⟩⟩,
        ⟨⟨true,10798995149⟩,⟨true,10759965314⟩⟩, ⟨⟨false,1081969789⟩,⟨false,1086796182⟩⟩,
        ⟨⟨true,111165992⟩,⟨true,110580445⟩⟩, ⟨⟨false,11446800⟩,⟨false,11517145⟩⟩,
        ⟨⟨true,1205577⟩,⟨true,1197035⟩⟩, ⟨⟨false,126139⟩,⟨false,127348⟩⟩,
        ⟨⟨true,13650⟩,⟨true,13290⟩⟩, ⟨⟨false,1322⟩,⟨false,1586⟩⟩, ⟨⟨true,300⟩,⟨true,51⟩⟩], [
        ⟨⟨false,12419624418837⟩,⟨false,12432454612612⟩⟩,
        ⟨⟨true,1148897061126⟩,⟨true,1146692062821⟩⟩,
        ⟨⟨false,109830507757⟩,⟨false,110135854304⟩⟩,
        ⟨⟨true,10854644202⟩,⟨true,10815490089⟩⟩, ⟨⟨false,1087717735⟩,⟨false,1092561920⟩⟩,
        ⟨⟨true,111769513⟩,⟨true,111181600⟩⟩, ⟨⟨false,11510193⟩,⟨false,11580848⟩⟩,
        ⟨⟨true,1212345⟩,⟨true,1203773⟩⟩, ⟨⟨false,126859⟩,⟨false,128072⟩⟩,
        ⟨⟨true,13727⟩,⟨true,13374⟩⟩, ⟨⟨false,1329⟩,⟨false,1591⟩⟩, ⟨⟨true,301⟩,⟨true,52⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12905534957543⟩,⟨false,12918589232898⟩⟩, [
        ⟨⟨false,12850315211026⟩,⟨false,12863390964892⟩⟩,
        ⟨⟨true,1161930706573⟩,⟨true,1159689005665⟩⟩,
        ⟨⟨false,109992588165⟩,⟨false,110299931511⟩⟩,
        ⟨⟨true,10826489113⟩,⟨true,10787303135⟩⟩, ⟨⟨false,1083040310⟩,⟨false,1087874868⟩⟩,
        ⟨⟨true,111208738⟩,⟨true,110622750⟩⟩, ⟨⟨false,11448466⟩,⟨false,11518875⟩⟩,
        ⟨⟨true,1205669⟩,⟨true,1197079⟩⟩, ⟨⟨false,126123⟩,⟨false,127380⟩⟩,
        ⟨⟨true,13682⟩,⟨true,13274⟩⟩, ⟨⟨false,1306⟩,⟨false,1618⟩⟩, ⟨⟨true,332⟩,⟨true,35⟩⟩], [
        ⟨⟨false,12905534957543⟩,⟨false,12918589232898⟩⟩,
        ⟨⟨true,1167349417294⟩,⟨true,1165104954702⟩⟩,
        ⟨⟨false,110536378613⟩,⟨false,110844472677⟩⟩,
        ⟨⟨true,10882159473⟩,⟨true,10842849146⟩⟩, ⟨⟨false,1088789105⟩,⟨false,1093641457⟩⟩,
        ⟨⟨true,111812292⟩,⟨true,111223940⟩⟩, ⟨⟨false,11511862⟩,⟨false,11582580⟩⟩,
        ⟨⟨true,1212438⟩,⟨true,1203817⟩⟩, ⟨⟨false,126843⟩,⟨false,128104⟩⟩,
        ⟨⟨true,13759⟩,⟨true,13358⟩⟩, ⟨⟨false,1313⟩,⟨false,1623⟩⟩, ⟨⟨true,333⟩,⟨true,36⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13201827014404⟩,⟨false,13214973957286⟩⟩, [
        ⟨⟨false,13146522284182⟩,⟨false,13159691011978⟩⟩,
        ⟨⟨true,1168923631046⟩,⟨true,1166662022528⟩⟩,
        ⟨⟨false,110161755644⟩,⟨false,110470032202⟩⟩,
        ⟨⟨true,10830738951⟩,⟨true,10791517964⟩⟩, ⟨⟨false,1083147750⟩,⟨false,1087983544⟩⟩,
        ⟨⟨true,111211590⟩,⟨true,110625524⟩⟩, ⟨⟨false,11448516⟩,⟨false,11518976⟩⟩,
        ⟨⟨true,1205701⟩,⟨true,1197063⟩⟩, ⟨⟨false,126107⟩,⟨false,127412⟩⟩,
        ⟨⟨true,13714⟩,⟨true,13258⟩⟩, ⟨⟨false,1290⟩,⟨false,1650⟩⟩, ⟨⟨true,364⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13201827014404⟩,⟨false,13214973957286⟩⟩,
        ⟨⟨true,1174344457549⟩,⟨true,1172080088795⟩⟩,
        ⟨⟨false,110705600064⟩,⟨false,111014627470⟩⟩,
        ⟨⟨true,10886410725⟩,⟨true,10847065375⟩⟩, ⟨⟨false,1088896581⟩,⟨false,1093750173⟩⟩,
        ⟨⟨true,111815145⟩,⟨true,111226715⟩⟩, ⟨⟨false,11511912⟩,⟨false,11582681⟩⟩,
        ⟨⟨true,1212470⟩,⟨true,1203801⟩⟩, ⟨⟨false,126827⟩,⟨false,128136⟩⟩,
        ⟨⟨true,13791⟩,⟨true,13342⟩⟩, ⟨⟨false,1297⟩,⟨false,1655⟩⟩, ⟨⟨true,365⟩,⟨true,20⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13380990183654⟩,⟨false,13394166585371⟩⟩, [
        ⟨⟨false,13325676401432⟩,⟨false,13338874651332⟩⟩,
        ⟨⟨true,1170565969786⟩,⟨true,1168294084226⟩⟩,
        ⟨⟨false,110179689068⟩,⟨false,110488178904⟩⟩,
        ⟨⟨true,10830959735⟩,⟨true,10791734880⟩⟩, ⟨⟨false,1083150504⟩,⟨false,1087986404⟩⟩,
        ⟨⟨true,111211654⟩,⟨true,110625540⟩⟩, ⟨⟨false,11448500⟩,⟨false,11519008⟩⟩,
        ⟨⟨true,1205733⟩,⟨true,1197047⟩⟩, ⟨⟨false,126091⟩,⟨false,127444⟩⟩,
        ⟨⟨true,13746⟩,⟨true,13242⟩⟩, ⟨⟨false,1274⟩,⟨false,1682⟩⟩, ⟨⟨true,396⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13380990183654⟩,⟨false,13394166585371⟩⟩,
        ⟨⟨true,1175986905716⟩,⟨true,1173712259923⟩⟩,
        ⟨⟨false,110723534886⟩,⟨false,111032775580⟩⟩,
        ⟨⟨true,10886631529⟩,⟨true,10847282310⟩⟩, ⟨⟨false,1088899335⟩,⟨false,1093753033⟩⟩,
        ⟨⟨true,111815209⟩,⟨true,111226731⟩⟩, ⟨⟨false,11511896⟩,⟨false,11582713⟩⟩,
        ⟨⟨true,1212502⟩,⟨true,1203785⟩⟩, ⟨⟨false,126811⟩,⟨false,128168⟩⟩,
        ⟨⟨true,13823⟩,⟨true,13326⟩⟩, ⟨⟨false,1281⟩,⟨false,1687⟩⟩, ⟨⟨true,397⟩,⟨true,4⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13488416906317⟩,⟨false,13501609971602⟩⟩, [
        ⟨⟨false,13433100626662⟩,⟨false,13446315565941⟩⟩,
        ⟨⟨true,1169991579617⟩,⟨true,1167713725422⟩⟩,
        ⟨⟨false,110184622120⟩,⟨false,110493183753⟩⟩,
        ⟨⟨true,10830912071⟩,⟨true,10791686200⟩⟩, ⟨⟨false,1083150980⟩,⟨false,1087986939⟩⟩,
        ⟨⟨true,111211669⟩,⟨true,110625507⟩⟩, ⟨⟨false,11448484⟩,⟨false,11519040⟩⟩,
        ⟨⟨true,1205750⟩,⟨true,1197016⟩⟩, ⟨⟨false,126075⟩,⟨false,127476⟩⟩,
        ⟨⟨true,13763⟩,⟨true,13211⟩⟩, ⟨⟨false,1258⟩,⟨false,1714⟩⟩, ⟨⟨true,413⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13488416906317⟩,⟨false,13501609971602⟩⟩,
        ⟨⟨true,1175412491350⟩,⟨true,1173131877141⟩⟩,
        ⟨⟨false,110728468190⟩,⟨false,111037780680⟩⟩,
        ⟨⟨true,10886583861⟩,⟨true,10847233626⟩⟩, ⟨⟨false,1088899811⟩,⟨false,1093753568⟩⟩,
        ⟨⟨true,111815224⟩,⟨true,111226698⟩⟩, ⟨⟨false,11511880⟩,⟨false,11582745⟩⟩,
        ⟨⟨true,1212519⟩,⟨true,1203754⟩⟩, ⟨⟨false,126795⟩,⟨false,128200⟩⟩,
        ⟨⟨true,13840⟩,⟨true,13295⟩⟩, ⟨⟨false,1265⟩,⟨false,1719⟩⟩, ⟨⟨true,414⟩,⟨false,27⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13552288035136⟩,⟨false,13565501112994⟩⟩, [
        ⟨⟨false,13496958431041⟩,⟨false,13510193450659⟩⟩,
        ⟨⟨true,1168718474135⟩,⟨true,1166436620774⟩⟩,
        ⟨⟨false,110211125592⟩,⟨false,110519836091⟩⟩,
        ⟨⟨true,10830338235⟩,⟨true,10791107561⟩⟩, ⟨⟨false,1083163825⟩,⟨false,1087999961⟩⟩,
        ⟨⟨true,111211397⟩,⟨true,110625182⟩⟩, ⟨⟨false,11448470⟩,⟨false,11519074⟩⟩,
        ⟨⟨true,1205766⟩,⟨true,1196984⟩⟩, ⟨⟨false,126059⟩,⟨false,127508⟩⟩,
        ⟨⟨true,13779⟩,⟨true,13179⟩⟩, ⟨⟨false,1242⟩,⟨false,1746⟩⟩, ⟨⟨true,429⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13552288035136⟩,⟨false,13565501112994⟩⟩,
        ⟨⟨true,1174139097324⟩,⟨true,1171854484726⟩⟩,
        ⟨⟨false,110754978131⟩,⟨false,111064439482⟩⟩,
        ⟨⟨true,10886009876⟩,⟨true,10846654837⟩⟩, ⟨⟨false,1088912658⟩,⟨false,1093766593⟩⟩,
        ⟨⟨true,111814952⟩,⟨true,111226373⟩⟩, ⟨⟨false,11511866⟩,⟨false,11582779⟩⟩,
        ⟨⟨true,1212535⟩,⟨true,1203722⟩⟩, ⟨⟨false,126779⟩,⟨false,128232⟩⟩,
        ⟨⟨true,13856⟩,⟨true,13263⟩⟩, ⟨⟨false,1249⟩,⟨false,1751⟩⟩, ⟨⟨true,430⟩,⟨false,59⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13589946355074⟩,⟨false,13603177357684⟩⟩, [
        ⟨⟨false,13534593798863⟩,⟨false,13547846812891⟩⟩,
        ⟨⟨true,1167416132439⟩,⟨true,1165131482580⟩⟩,
        ⟨⟨false,110256857527⟩,⟨false,110565743827⟩⟩,
        ⟨⟨true,10828709044⟩,⟨true,10789469493⟩⟩, ⟨⟨false,1083222651⟩,⟨false,1088059245⟩⟩,
        ⟨⟨true,111209267⟩,⟨true,110622987⟩⟩, ⟨⟨false,11448526⟩,⟨false,11519179⟩⟩,
        ⟨⟨true,1205782⟩,⟨true,1196952⟩⟩, ⟨⟨false,126043⟩,⟨false,127540⟩⟩,
        ⟨⟨true,13795⟩,⟨true,13147⟩⟩, ⟨⟨false,1226⟩,⟨false,1778⟩⟩, ⟨⟨true,445⟩,⟨false,92⟩⟩], [
        ⟨⟨false,13589946355074⟩,⟨false,13603177357684⟩⟩,
        ⟨⟨true,1172835938026⟩,⟨true,1170548529970⟩⟩,
        ⟨⟨false,110800739599⟩,⟨false,111110376757⟩⟩,
        ⟨⟨true,10884379603⟩,⟨true,10845015685⟩⟩, ⟨⟨false,1088971525⟩,⟨false,1093825918⟩⟩,
        ⟨⟨true,111812820⟩,⟨true,111224175⟩⟩, ⟨⟨false,11511922⟩,⟨false,11582884⟩⟩,
        ⟨⟨true,1212551⟩,⟨true,1203690⟩⟩, ⟨⟨false,126763⟩,⟨false,128264⟩⟩,
        ⟨⟨true,13872⟩,⟨true,13231⟩⟩, ⟨⟨false,1233⟩,⟨false,1783⟩⟩, ⟨⟨true,446⟩,⟨false,91⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13611964532786⟩,⟨false,13625209695012⟩⟩, [
        ⟨⟨false,13556584916534⟩,⟨false,13569852144921⟩⟩,
        ⟨⟨true,1166330887318⟩,⟨true,1164044239671⟩⟩,
        ⟨⟨false,110310803725⟩,⟨false,110619860045⟩⟩,
        ⟨⟨true,10826007791⟩,⟨true,10786756332⟩⟩, ⟨⟨false,1083358867⟩,⟨false,1088196267⟩⟩,
        ⟨⟨true,111202370⟩,⟨true,110615997⟩⟩, ⟨⟨false,11448856⟩,⟨false,11519559⟩⟩,
        ⟨⟨true,1205788⟩,⟨true,1196910⟩⟩, ⟨⟨false,126027⟩,⟨false,127572⟩⟩,
        ⟨⟨true,13811⟩,⟨true,13115⟩⟩, ⟨⟨false,1210⟩,⟨false,1810⟩⟩, ⟨⟨true,461⟩,⟨false,124⟩⟩], [
        ⟨⟨false,13611964532786⟩,⟨false,13625209695012⟩⟩,
        ⟨⟨true,1171749337984⟩,⟨true,1169459933044⟩⟩,
        ⟨⟨false,110854754133⟩,⟨false,111164561344⟩⟩,
        ⟨⟨true,10881674878⟩,⟨true,10842299048⟩⟩, ⟨⟨false,1089107918⟩,⟨false,1093963118⟩⟩,
        ⟨⟨true,111805917⟩,⟨true,111217176⟩⟩, ⟨⟨false,11512252⟩,⟨false,11583265⟩⟩,
        ⟨⟨true,1212557⟩,⟨true,1203648⟩⟩, ⟨⟨false,126747⟩,⟨false,128296⟩⟩,
        ⟨⟨true,13888⟩,⟨true,13199⟩⟩, ⟨⟨false,1217⟩,⟨false,1815⟩⟩, ⟨⟨true,462⟩,⟨false,123⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13624730857487⟩,⟨false,13637986419683⟩⟩, [
        ⟨⟨false,13569324813788⟩,⟨false,13582602478513⟩⟩,
        ⟨⟨true,1165513364552⟩,⟨true,1163225262827⟩⟩,
        ⟨⟨false,110363491908⟩,⟨false,110672697770⟩⟩,
        ⟨⟨true,10822597215⟩,⟨true,10783332474⟩⟩, ⟨⟨false,1083580588⟩,⟨false,1088419111⟩⟩,
        ⟨⟨true,111187914⟩,⟨true,110601411⟩⟩, ⟨⟨false,11449782⟩,⟨false,11520538⟩⟩,
        ⟨⟨true,1205750⟩,⟨true,1196822⟩⟩, ⟨⟨false,126011⟩,⟨false,127604⟩⟩,
        ⟨⟨true,13827⟩,⟨true,13083⟩⟩, ⟨⟨false,1194⟩,⟨false,1842⟩⟩, ⟨⟨true,477⟩,⟨false,156⟩⟩], [
        ⟨⟨false,13624730857487⟩,⟨false,13637986419683⟩⟩,
        ⟨⟨true,1170930104494⟩,⟨true,1168639246084⟩⟩,
        ⟨⟨false,110907553535⟩,⟨false,111217510373⟩⟩,
        ⟨⟨true,10878257039⟩,⟨true,10838867914⟩⟩, ⟨⟨false,1089330115⟩,⟨false,1094186439⟩⟩,
        ⟨⟨true,111791431⟩,⟨true,111202556⟩⟩, ⟨⟨false,11513181⟩,⟨false,11584247⟩⟩,
        ⟨⟨true,1212519⟩,⟨true,1203560⟩⟩, ⟨⟨false,126731⟩,⟨false,128328⟩⟩,
        ⟨⟨true,13904⟩,⟨true,13167⟩⟩, ⟨⟨false,1201⟩,⟨false,1847⟩⟩, ⟨⟨true,478⟩,⟨false,155⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13632071168811⟩,⟨false,13645334002664⟩⟩, [
        ⟨⟨false,13576642108964⟩,⟨false,13589927065953⟩⟩,
        ⟨⟨true,1164934809929⟩,⟨true,1162645653023⟩⟩,
        ⟨⟨false,110409368651⟩,⟨false,110718698495⟩⟩,
        ⟨⟨true,10818948844⟩,⟨true,10779670874⟩⟩, ⟨⟨false,1083871562⟩,⟨false,1088711430⟩⟩,
        ⟨⟨true,111164659⟩,⟨true,110577986⟩⟩, ⟨⟨false,11451627⟩,⟨false,11522440⟩⟩,
        ⟨⟨true,1205624⟩,⟨true,1196647⟩⟩, ⟨⟨false,125998⟩,⟨false,127639⟩⟩,
        ⟨⟨true,13843⟩,⟨true,13051⟩⟩, ⟨⟨false,1178⟩,⟨false,1874⟩⟩, ⟨⟨true,493⟩,⟨false,188⟩⟩], [
        ⟨⟨false,13632071168811⟩,⟨false,13645334002664⟩⟩,
        ⟨⟨true,1170349719439⟩,⟨true,1168057805892⟩⟩,
        ⟨⟨false,110953576268⟩,⟨false,111263657222⟩⟩,
        ⟨⟨true,10874596987⟩,⟨true,10835194616⟩⟩, ⟨⟨false,1089622027⟩,⟨false,1094479699⟩⟩,
        ⟨⟨true,111768102⟩,⟨true,111179056⟩⟩, ⟨⟨false,11515030⟩,⟨false,11586158⟩⟩,
        ⟨⟨true,1212393⟩,⟨true,1203385⟩⟩, ⟨⟨false,126718⟩,⟨false,128363⟩⟩,
        ⟨⟨true,13920⟩,⟨true,13135⟩⟩, ⟨⟨false,1185⟩,⟨false,1879⟩⟩, ⟨⟨true,494⟩,⟨false,187⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13636256474202⟩,⟨false,13649524209503⟩⟩, [
        ⟨⟨false,13580808881520⟩,⟨false,13594098749400⟩⟩,
        ⟨⟨true,1164542973482⟩,⟨true,1162253065010⟩⟩,
        ⟨⟨false,110446292706⟩,⟨false,110755721387⟩⟩,
        ⟨⟨true,10815462217⟩,⟨true,10776172031⟩⟩, ⟨⟨false,1084201469⟩,⟨false,1089042790⟩⟩,
        ⟨⟨true,111133399⟩,⟨true,110546518⟩⟩, ⟨⟨false,11454575⟩,⟨false,11525454⟩⟩,
        ⟨⟨true,1205365⟩,⟨true,1196337⟩⟩, ⟨⟨false,126002⟩,⟨false,127691⟩⟩,
        ⟨⟨true,13859⟩,⟨true,13019⟩⟩, ⟨⟨false,1162⟩,⟨false,1906⟩⟩, ⟨⟨true,509⟩,⟨false,220⟩⟩], [
        ⟨⟨false,13636256474202⟩,⟨false,13649524209503⟩⟩,
        ⟨⟨true,1169956132929⟩,⟨true,1167663467360⟩⟩,
        ⟨⟨false,110990665925⟩,⟨false,111300845895⟩⟩,
        ⟨⟨true,10871094656⟩,⟨true,10831680042⟩⟩, ⟨⟨false,1089953429⟩,⟨false,1094812553⟩⟩,
        ⟨⟨true,111736698⟩,⟨true,111147449⟩⟩, ⟨⟨false,11517992⟩,⟨false,11589187⟩⟩,
        ⟨⟨true,1212133⟩,⟨true,1203075⟩⟩, ⟨⟨false,126722⟩,⟨false,128415⟩⟩,
        ⟨⟨true,13936⟩,⟨true,13103⟩⟩, ⟨⟨false,1169⟩,⟨false,1911⟩⟩, ⟨⟨true,510⟩,⟨false,219⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13638622960005⟩,⟨false,13651893904328⟩⟩, [
        ⟨⟨false,13583161286838⟩,⟨false,13596454366226⟩⟩,
        ⟨⟨true,1164286362612⟩,⟨true,1161995930148⟩⟩,
        ⟨⟨false,110474328521⟩,⟨false,110783833800⟩⟩,
        ⟨⟨true,10812394453⟩,⟨true,10773093630⟩⟩, ⟨⟨false,1084537662⟩,⟨false,1089380429⟩⟩,
        ⟨⟨true,111096518⟩,⟨true,110509409⟩⟩, ⟨⟨false,11458610⟩,⟨false,11529559⟩⟩,
        ⟨⟨true,1204944⟩,⟨true,1195862⟩⟩, ⟨⟨false,126027⟩,⟨false,127764⟩⟩,
        ⟨⟨true,13875⟩,⟨true,12987⟩⟩, ⟨⟨false,1146⟩,⟨false,1938⟩⟩, ⟨⟨true,525⟩,⟨false,252⟩⟩], [
        ⟨⟨false,13638622960005⟩,⟨false,13651893904328⟩⟩,
        ⟨⟨true,1169697981290⟩,⟨true,1167404790925⟩⟩,
        ⟨⟨false,111018870604⟩,⟨false,111329127378⟩⟩,
        ⟨⟨true,10868008357⟩,⟨true,10828583068⟩⟩, ⟨⟨false,1090291661⟩,⟨false,1095152235⟩⟩,
        ⟨⟨true,111699593⟩,⟨true,111110114⟩⟩, ⟨⟨false,11522049⟩,⟨false,11593316⟩⟩,
        ⟨⟨true,1211706⟩,⟨true,1202599⟩⟩, ⟨⟨false,126747⟩,⟨false,128488⟩⟩,
        ⟨⟨true,13952⟩,⟨true,13071⟩⟩, ⟨⟨false,1153⟩,⟨false,1943⟩⟩, ⟨⟨true,526⟩,⟨false,251⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,687194767360⟩,⟨false,697011835465⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,687194767360⟩,⟨false,697011835465⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z91B0
