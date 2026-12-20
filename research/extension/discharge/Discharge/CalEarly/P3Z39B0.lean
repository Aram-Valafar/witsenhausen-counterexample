import Discharge.CalEarly.P3Z39D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z39B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z39D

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

private def midA : Iv := ⟨⟨false,22493374699991⟩,⟨false,22495412652959⟩⟩
private def halfA : Iv := ⟨⟨false,4009161181636⟩,⟨false,4009224375168⟩⟩
private def midB : Iv := ⟨⟨false,30637295555021⟩,⟨false,30638346128272⟩⟩
private def halfB : Iv := ⟨⟨false,4133709100144⟩,⟨false,4134759673395⟩⟩
private def midDiff : Iv := ⟨⟨true,8143920855033⟩,⟨true,8142933475310⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135761823872⟩,⟨true,4135709406168⟩⟩,
    ⟨⟨false,131961468689⟩,⟨false,131962391592⟩⟩, ⟨⟨false,1171213938⟩,⟨false,1171304766⟩⟩,
    ⟨⟨true,13623795⟩,⟨true,13623670⟩⟩, ⟨⟨true,1039683⟩,⟨true,1039592⟩⟩,
    ⟨⟨false,10962⟩,⟨false,10966⟩⟩, ⟨⟨false,1344⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135708124902⟩,⟨false,4135763141051⟩⟩,
    ⟨⟨false,131458179964⟩,⟨false,131494179927⟩⟩, ⟨⟨false,1449121930⟩,⟨false,1449790488⟩⟩,
    ⟨⟨true,12302275⟩,⟨true,12289792⟩⟩, ⟨⟨true,1294605⟩,⟨true,1293350⟩⟩,
    ⟨⟨false,5415⟩,⟨false,5438⟩⟩, ⟨⟨false,1978⟩,⟨false,1986⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1790787671927⟩,⟨false,1791374484006⟩⟩, [
        ⟨⟨false,1779561164482⟩,⟨false,1780153285229⟩⟩,
        ⟨⟨true,199509793890⟩,⟨true,199351753647⟩⟩,
        ⟨⟨false,22362718959⟩,⟨false,22390963310⟩⟩, ⟨⟨true,2516391385⟩,⟨true,2512011539⟩⟩,
        ⟨⟨false,282556483⟩,⟨false,283187883⟩⟩, ⟨⟨true,31912120⟩,⟨true,31825021⟩⟩,
        ⟨⟨false,3589244⟩,⟨false,3600935⟩⟩, ⟨⟨true,406872⟩,⟨true,405310⟩⟩,
        ⟨⟨false,45815⟩,⟨false,46045⟩⟩, ⟨⟨true,5236⟩,⟨true,5164⟩⟩,
        ⟨⟨false,564⟩,⟨false,617⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1790787671927⟩,⟨false,1791374484006⟩⟩,
        ⟨⟨true,200770891305⟩,⟨true,200612840974⟩⟩,
        ⟨⟨false,22504569931⟩,⟨false,22532885070⟩⟩, ⟨⟨true,2532384518⟩,⟨true,2527988691⟩⟩,
        ⟨⟨false,284358413⟩,⟨false,284992541⟩⟩, ⟨⟨true,32116025⟩,⟨true,32028506⟩⟩,
        ⟨⟨false,3612252⟩,⟨false,3624001⟩⟩, ⟨⟨true,409485⟩,⟨true,407914⟩⟩,
        ⟨⟨false,46112⟩,⟨false,46340⟩⟩, ⟨⟨true,5270⟩,⟨true,5201⟩⟩,
        ⟨⟨false,567⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3098221865355⟩,⟨false,3099187505819⟩⟩, [
        ⟨⟨false,3080777154785⟩,⟨false,3081751980912⟩⟩,
        ⟨⟨true,326492379826⟩,⟨true,326230025510⟩⟩,
        ⟨⟨false,34756985767⟩,⟨false,34802130305⟩⟩, ⟨⟨true,3731665555⟩,⟨true,3724958755⟩⟩,
        ⟨⟨false,401472555⟩,⟨false,402399714⟩⟩, ⟨⟨true,43626979⟩,⟨true,43504001⟩⟩,
        ⟨⟨false,4738242⟩,⟨false,4754172⟩⟩, ⟨⟨true,520607⟩,⟨true,518528⟩⟩,
        ⟨⟨false,56973⟩,⟨false,57298⟩⟩, ⟨⟨true,6372⟩,⟨true,6246⟩⟩,
        ⟨⟨false,648⟩,⟨false,753⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3098221865355⟩,⟨false,3099187505819⟩⟩,
        ⟨⟨true,328361976215⟩,⟨true,328099653061⟩⟩,
        ⟨⟨false,34958497859⟩,⟨false,35003743073⟩⟩, ⟨⟨true,3753524526⟩,⟨true,3746795400⟩⟩,
        ⟨⟨false,403850960⟩,⟨false,404781817⟩⟩, ⟨⟨true,43887825⟩,⟨true,43764301⟩⟩,
        ⟨⟨false,4766854⟩,⟨false,4782862⟩⟩, ⟨⟨true,523775⟩,⟨true,521688⟩⟩,
        ⟨⟨false,57325⟩,⟨false,57647⟩⟩, ⟨⟨true,6412⟩,⟨true,6287⟩⟩,
        ⟨⟨false,654⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4044871163547⟩,⟨false,4046075228995⟩⟩, [
        ⟨⟨false,4024165261357⟩,⟨false,4025381165473⟩⟩,
        ⟨⟨true,404788911737⟩,⟨true,404458020855⟩⟩,
        ⟨⟨false,41260439876⟩,⟨false,41315435935⟩⟩, ⟨⟨true,4274869857⟩,⟨true,4266985850⟩⟩,
        ⟨⟨false,446759682⟩,⟨false,447815819⟩⟩, ⟨⟨true,47433447⟩,⟨true,47297004⟩⟩,
        ⟨⟨false,5056666⟩,⟨false,5073985⟩⟩, ⟨⟨true,547552⟩,⟨true,545309⟩⟩,
        ⟨⟨false,59209⟩,⟨false,59594⟩⟩, ⟨⟨true,6589⟩,⟨true,6411⟩⟩,
        ⟨⟨false,639⟩,⟨false,794⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4044871163547⟩,⟨false,4046075228995⟩⟩,
        ⟨⟨true,406930270369⟩,⟨true,406599452658⟩⟩,
        ⟨⟨false,41484661764⟩,⟨false,41539770361⟩⟩, ⟨⟨true,4298633215⟩,⟨true,4290724564⟩⟩,
        ⟨⟨false,449297777⟩,⟨false,450357917⟩⟩, ⟨⟨true,47707767⟩,⟨true,47570739⟩⟩,
        ⟨⟨false,5086412⟩,⟨false,5103809⟩⟩, ⟨⟨true,550817⟩,⟨true,548568⟩⟩,
        ⟨⟨false,59570⟩,⟨false,59950⟩⟩, ⟨⟨true,6629⟩,⟨true,6454⟩⟩,
        ⟨⟨false,645⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4724625411663⟩,⟨false,4725974959013⟩⟩, [
        ⟨⟨false,4702329060948⟩,⟨false,4703692146374⟩⟩,
        ⟨⟨true,451130787679⟩,⟨true,450754942251⟩⟩,
        ⟨⟨false,44433084559⟩,⟨false,44493635753⟩⟩, ⟨⟨true,4493656508⟩,⟨true,4485214449⟩⟩,
        ⟨⟨false,461825235⟩,⟨false,462932475⟩⟩, ⟨⟨true,48481659⟩,⟨true,48340747⟩⟩,
        ⟨⟨false,5129212⟩,⟨false,5146934⟩⟩, ⟨⟨true,552667⟩,⟨true,550348⟩⟩,
        ⟨⟨false,59539⟩,⟨false,59975⟩⟩, ⟨⟨true,6638⟩,⟨true,6412⟩⟩,
        ⟨⟨false,623⟩,⟨false,826⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4724625411663⟩,⟨false,4725974959013⟩⟩,
        ⟨⟨true,453381516804⟩,⟨true,453005772755⟩⟩,
        ⟨⟨false,44664858913⟩,⟨false,44725527003⟩⟩, ⟨⟨true,4517943866⟩,⟨true,4509476409⟩⟩,
        ⟨⟨false,464399709⟩,⟨false,465511031⟩⟩, ⟨⟨true,48758521⟩,⟨true,48617019⟩⟩,
        ⟨⟨false,5159135⟩,⟨false,5176938⟩⟩, ⟨⟨true,555943⟩,⟨true,553623⟩⟩,
        ⟨⟨false,59900⟩,⟨false,60332⟩⟩, ⟨⟨true,6678⟩,⟨true,6455⟩⟩,
        ⟨⟨false,629⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5208695533461⟩,⟨false,5210130387224⟩⟩, [
        ⟨⟨false,5185700161484⟩,⟨false,5187149558698⟩⟩,
        ⟨⟨true,477042318129⟩,⟨true,476636964575⟩⟩,
        ⟨⟨false,45827595531⟩,⟨false,45891133192⟩⟩, ⟨⟨true,4569489146⟩,⟨true,4560806432⟩⟩,
        ⟨⟨false,465946839⟩,⟨false,467071695⟩⟩, ⟨⟨true,48708888⟩,⟨true,48566723⟩⟩,
        ⟨⟨false,5141652⟩,⟨false,5159491⟩⟩, ⟨⟨true,553385⟩,⟨true,551014⟩⟩,
        ⟨⟨false,59553⟩,⟨false,60038⟩⟩, ⟨⟨true,6670⟩,⟨true,6396⟩⟩,
        ⟨⟨false,607⟩,⟨false,858⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5208695533461⟩,⟨false,5210130387224⟩⟩,
        ⟨⟨true,479330924414⟩,⟨true,478925686834⟩⟩,
        ⟨⟨false,46061435920⟩,⟨false,46125091939⟩⟩, ⟨⟨true,4593889997⟩,⟨true,4585181676⟩⟩,
        ⟨⟨false,468527558⟩,⟨false,469656513⟩⟩, ⟨⟨true,48986096⟩,⟨true,48843340⟩⟩,
        ⟨⟨false,5171596⟩,⟨false,5189513⟩⟩, ⟨⟨true,556663⟩,⟨true,554290⟩⟩,
        ⟨⟨false,59914⟩,⟨false,60395⟩⟩, ⟨⟨true,6710⟩,⟨true,6439⟩⟩,
        ⟨⟨false,613⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5550563302714⟩,⟨false,5552045498429⟩⟩, [
        ⟨⟨false,5527307586948⟩,⟨false,5528804858393⟩⟩,
        ⟨⟨true,490300116792⟩,⟨true,489875317225⟩⟩,
        ⟨⟨false,46346799886⟩,⟨false,46411825339⟩⟩, ⟨⟨true,4590174561⟩,⟨true,4581402639⟩⟩,
        ⟨⟨false,466772635⟩,⟨false,467902367⟩⟩, ⟨⟨true,48742596⟩,⟨true,48600151⟩⟩,
        ⟨⟨false,5142997⟩,⟨false,5160892⟩⟩, ⟨⟨true,553465⟩,⟨true,551045⟩⟩,
        ⟨⟨false,59537⟩,⟨false,60070⟩⟩, ⟨⟨true,6702⟩,⟨true,6380⟩⟩,
        ⟨⟨false,591⟩,⟨false,890⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5550563302714⟩,⟨false,5552045498429⟩⟩,
        ⟨⟨true,492599044847⟩,⟨true,492174366888⟩⟩,
        ⟨⟨false,46581054351⟩,⟨false,46646198585⟩⟩, ⟨⟨true,4614592224⟩,⟨true,4605794651⟩⟩,
        ⟨⟨false,469354039⟩,⟨false,470487875⟩⟩, ⟨⟨true,49019831⟩,⟨true,48876795⟩⟩,
        ⟨⟨false,5172941⟩,⟨false,5190916⟩⟩, ⟨⟨true,556743⟩,⟨true,554321⟩⟩,
        ⟨⟨false,59898⟩,⟨false,60427⟩⟩, ⟨⟨true,6742⟩,⟨true,6423⟩⟩,
        ⟨⟨false,597⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5790005986349⟩,⟨false,5791512313092⟩⟩, [
        ⟨⟨false,5766679472228⟩,⟨false,5768201105745⟩⟩,
        ⟨⟨true,496032425975⟩,⟨true,495594717102⟩⟩,
        ⟨⟨false,46487822247⟩,⟨false,46553487666⟩⟩, ⟨⟨true,4593775157⟩,⟨true,4584978382⟩⟩,
        ⟨⟨false,466865503⟩,⟨false,467996151⟩⟩, ⟨⟨true,48745111⟩,⟨true,48602594⟩⟩,
        ⟨⟨false,5143039⟩,⟨false,5160983⟩⟩, ⟨⟨true,553497⟩,⟨true,551029⟩⟩,
        ⟨⟨false,59521⟩,⟨false,60102⟩⟩, ⟨⟨true,6734⟩,⟨true,6364⟩⟩,
        ⟨⟨false,575⟩,⟨false,922⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5790005986349⟩,⟨false,5791512313092⟩⟩,
        ⟨⟨true,498333147786⟩,⟨true,497895561785⟩⟩,
        ⟨⟨false,46722123335⟩,⟨false,46787907631⟩⟩, ⟨⟨true,4618194066⟩,⟨true,4609371631⟩⟩,
        ⟨⟨false,469446943⟩,⟨false,470581692⟩⟩, ⟨⟨true,49022346⟩,⟨true,48879239⟩⟩,
        ⟨⟨false,5172983⟩,⟨false,5191007⟩⟩, ⟨⟨true,556775⟩,⟨true,554305⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60459⟩⟩, ⟨⟨true,6774⟩,⟨true,6407⟩⟩,
        ⟨⟨false,581⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5956323703949⟩,⟨false,5957840529745⟩⟩, [
        ⟨⟨false,5932988902354⟩,⟨false,5934521089104⟩⟩,
        ⟨⟨true,497532225775⟩,⟨true,497085857699⟩⟩,
        ⟨⟨false,46504252260⟩,⟨false,46570097936⟩⟩, ⟨⟨true,4593978909⟩,⟨true,4585178823⟩⟩,
        ⟨⟨false,466868077⟩,⟨false,467998818⟩⟩, ⟨⟨true,48745174⟩,⟨true,48602608⟩⟩,
        ⟨⟨false,5143023⟩,⟨false,5161015⟩⟩, ⟨⟨true,553529⟩,⟨true,551013⟩⟩,
        ⟨⟨false,59505⟩,⟨false,60134⟩⟩, ⟨⟨true,6766⟩,⟨true,6348⟩⟩,
        ⟨⟨false,559⟩,⟨false,954⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5956323703949⟩,⟨false,5957840529745⟩⟩,
        ⟨⟨true,499833048641⟩,⟨true,499386803427⟩⟩,
        ⟨⟨false,46738554651⟩,⟨false,46804519213⟩⟩, ⟨⟨true,4618397837⟩,⟨true,4609572089⟩⟩,
        ⟨⟨false,469449518⟩,⟨false,470584359⟩⟩, ⟨⟨true,49022409⟩,⟨true,48879253⟩⟩,
        ⟨⟨false,5172967⟩,⟨false,5191039⟩⟩, ⟨⟨true,556807⟩,⟨true,554289⟩⟩,
        ⟨⟨false,59866⟩,⟨false,60491⟩⟩, ⟨⟨true,6806⟩,⟨true,6391⟩⟩,
        ⟨⟨false,565⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6070891064065⟩,⟨false,6072415080251⟩⟩, [
        ⟨⟨false,6047553116980⟩,⟨false,6049092521817⟩⟩,
        ⟨⟨true,496847478144⟩,⟨true,496395215926⟩⟩,
        ⟨⟨false,46510475525⟩,⟨false,46576400925⟩⟩, ⟨⟨true,4593915063⟩,⟨true,4585113762⟩⟩,
        ⟨⟨false,466868761⟩,⟨false,467999562⟩⟩, ⟨⟨true,48745187⟩,⟨true,48602573⟩⟩,
        ⟨⟨false,5143007⟩,⟨false,5161047⟩⟩, ⟨⟨true,553546⟩,⟨true,550982⟩⟩,
        ⟨⟨false,59489⟩,⟨false,60166⟩⟩, ⟨⟨true,6783⟩,⟨true,6317⟩⟩,
        ⟨⟨false,543⟩,⟨false,986⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6070891064065⟩,⟨false,6072415080251⟩⟩,
        ⟨⟨true,499148268646⟩,⟨true,498696129565⟩⟩,
        ⟨⟨false,46744778271⟩,⟨false,46810822558⟩⟩, ⟨⟨true,4618333987⟩,⟨true,4609507023⟩⟩,
        ⟨⟨false,469450202⟩,⟨false,470585103⟩⟩, ⟨⟨true,49022422⟩,⟨true,48879218⟩⟩,
        ⟨⟨false,5172951⟩,⟨false,5191071⟩⟩, ⟨⟨true,556824⟩,⟨true,554258⟩⟩,
        ⟨⟨false,59850⟩,⟨false,60523⟩⟩, ⟨⟨true,6823⟩,⟨true,6360⟩⟩,
        ⟨⟨false,549⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6149156072584⟩,⟨false,6150688287964⟩⟩, [
        ⟨⟨false,6125799990299⟩,⟨false,6127347672148⟩⟩,
        ⟨⟨true,495201294379⟩,⟨true,494744955165⟩⟩,
        ⟨⟨false,46546581854⟩,⟨false,46612670045⟩⟩, ⟨⟨true,4593092856⟩,⟨true,4584285855⟩⟩,
        ⟨⟨false,466888098⟩,⟨false,468019106⟩⟩, ⟨⟨true,48744743⟩,⟨true,48602077⟩⟩,
        ⟨⟨false,5142997⟩,⟨false,5161085⟩⟩, ⟨⟨true,553562⟩,⟨true,550950⟩⟩,
        ⟨⟨false,59473⟩,⟨false,60198⟩⟩, ⟨⟨true,6799⟩,⟨true,6285⟩⟩,
        ⟨⟨false,527⟩,⟨false,1018⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6149156072584⟩,⟨false,6150688287964⟩⟩,
        ⟨⟨true,497501671778⟩,⟨true,497045456739⟩⟩,
        ⟨⟨false,46780894322⟩,⟨false,46847101398⟩⟩, ⟨⟨true,4617511546⟩,⟨true,4608678878⟩⟩,
        ⟨⟨false,469469542⟩,⟨false,470604651⟩⟩, ⟨⟨true,49021978⟩,⟨true,48878722⟩⟩,
        ⟨⟨false,5172941⟩,⟨false,5191109⟩⟩, ⟨⟨true,556840⟩,⟨true,554226⟩⟩,
        ⟨⟨false,59834⟩,⟨false,60555⟩⟩, ⟨⟨true,6839⟩,⟨true,6328⟩⟩,
        ⟨⟨false,533⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6202179505272⟩,⟨false,6203719518954⟩⟩, [
        ⟨⟨false,6178788161145⟩,⟨false,6180343731884⟩⟩,
        ⟨⟨true,493284946812⟩,⟨true,492825750021⟩⟩,
        ⟨⟨false,46616892421⟩,⟨false,46683176218⟩⟩, ⟨⟨true,4590476827⟩,⟨true,4581659147⟩⟩,
        ⟨⟨false,466986721⟩,⟨false,468118313⟩⟩, ⟨⟨true,48740999⟩,⟨true,48598259⟩⟩,
        ⟨⟨false,5143118⟩,⟨false,5161255⟩⟩, ⟨⟨true,553578⟩,⟨true,550918⟩⟩,
        ⟨⟨false,59457⟩,⟨false,60230⟩⟩, ⟨⟨true,6815⟩,⟨true,6253⟩⟩,
        ⟨⟨false,511⟩,⟨false,1050⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6202179505272⟩,⟨false,6203719518954⟩⟩,
        ⟨⟨true,495584012229⟩,⟨true,495124941272⟩⟩,
        ⟨⟨false,46851254368⟩,⟨false,46917657044⟩⟩, ⟨⟨true,4614893626⟩,⟨true,4606050277⟩⟩,
        ⟨⟨false,469568233⟩,⟨false,470703933⟩⟩, ⟨⟨true,49018232⟩,⟨true,48874904⟩⟩,
        ⟨⟨false,5173062⟩,⟨false,5191279⟩⟩, ⟨⟨true,556856⟩,⟨true,554194⟩⟩,
        ⟨⟨false,59818⟩,⟨false,60587⟩⟩, ⟨⟨true,6855⟩,⟨true,6296⟩⟩,
        ⟨⟨false,517⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6237805050119⟩,⟨false,6239351821752⟩⟩, [
        ⟨⟨false,6214366322972⟩,⟨false,6215928735365⟩⟩,
        ⟨⟨true,491457722442⟩,⟨true,490996499873⟩⟩,
        ⟨⟨false,46711412794⟩,⟨false,46777891042⟩⟩, ⟨⟨true,4585552200⟩,⟨true,4576719993⟩⟩,
        ⟨⟨false,467245086⟩,⟨false,468377712⟩⟩, ⟨⟨true,48727373⟩,⟨true,48584522⟩⟩,
        ⟨⟨false,5143819⟩,⟨false,5162010⟩⟩, ⟨⟨true,553563⟩,⟨true,550855⟩⟩,
        ⟨⟨false,59441⟩,⟨false,60262⟩⟩, ⟨⟨true,6831⟩,⟨true,6221⟩⟩,
        ⟨⟨false,495⟩,⟨false,1082⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6237805050119⟩,⟨false,6239351821752⟩⟩,
        ⟨⟨true,493754319243⟩,⟨true,493293224434⟩⟩,
        ⟨⟨false,46945904269⟩,⟨false,47012501404⟩⟩, ⟨⟨true,4609962157⟩,⟨true,4601104273⟩⟩,
        ⟨⟨false,469826960⟩,⟨false,470963695⟩⟩, ⟨⟨true,49004588⟩,⟨true,48861145⟩⟩,
        ⟨⟨false,5173763⟩,⟨false,5192035⟩⟩, ⟨⟨true,556841⟩,⟨true,554131⟩⟩,
        ⟨⟨false,59802⟩,⟨false,60619⟩⟩, ⟨⟨true,6871⟩,⟨true,6264⟩⟩,
        ⟨⟨false,501⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6261543298013⟩,⟨false,6263095591771⟩⟩, [
        ⟨⟨false,6238051653937⟩,⟨false,6239619656956⟩⟩,
        ⟨⟨true,489879924094⟩,⟨true,489417253107⟩⟩,
        ⟨⟨false,46816970314⟩,⟨false,46883624400⟩⟩, ⟨⟨true,4578459566⟩,⟨true,4569610478⟩⟩,
        ⟨⟨false,467723685⟩,⟨false,468857817⟩⟩, ⟨⟨true,48694963⟩,⟨true,48551943⟩⟩,
        ⟨⟨false,5146002⟩,⟨false,5164252⟩⟩, ⟨⟨true,553436⟩,⟨true,550680⟩⟩,
        ⟨⟨false,59427⟩,⟨false,60296⟩⟩, ⟨⟨true,6847⟩,⟨true,6189⟩⟩,
        ⟨⟨false,479⟩,⟨false,1114⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6261543298013⟩,⟨false,6263095591771⟩⟩,
        ⟨⟨true,492172965388⟩,⟨true,491710423977⟩⟩,
        ⟨⟨false,47051701721⟩,⟨false,47118474736⟩⟩, ⟨⟨true,4602853264⟩,⟨true,4593978484⟩⟩,
        ⟨⟨false,470306667⟩,⟨false,471444910⟩⟩, ⟨⟨true,48972100⟩,⟨true,48828489⟩⟩,
        ⟨⟨false,5175951⟩,⟨false,5194282⟩⟩, ⟨⟨true,556714⟩,⟨true,553955⟩⟩,
        ⟨⟨false,59788⟩,⟨false,60653⟩⟩, ⟨⟨true,6887⟩,⟨true,6232⟩⟩,
        ⟨⟨false,485⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6277229914417⟩,⟨false,6278786535601⟩⟩, [
        ⟨⟨false,6253685489059⟩,⟨false,6255257871045⟩⟩,
        ⟨⟨true,488598959238⟩,⟨true,488135237541⟩⟩,
        ⟨⟨false,46922226458⟩,⟨false,46989031023⟩⟩, ⟨⟨true,4569785689⟩,⟨true,4560919033⟩⟩,
        ⟨⟨false,468440529⟩,⟨false,469576548⟩⟩, ⟨⟨true,48635574⟩,⟨true,48492317⟩⟩,
        ⟨⟨false,5150915⟩,⟨false,5169231⟩⟩, ⟨⟨true,553048⟩,⟨true,550243⟩⟩,
        ⟨⟨false,59438⟩,⟨false,60355⟩⟩, ⟨⟨true,6863⟩,⟨true,6157⟩⟩,
        ⟨⟨false,463⟩,⟨false,1146⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6277229914417⟩,⟨false,6278786535601⟩⟩,
        ⟨⟨true,490887650911⟩,⟨true,490424060478⟩⟩,
        ⟨⟨false,47157317337⟩,⟨false,47224240911⟩⟩, ⟨⟨true,4594149588⟩,⟨true,4585257222⟩⟩,
        ⟨⟨false,471025989⟩,⟨false,472166120⟩⟩, ⟨⟨true,48912504⟩,⟨true,48768657⟩⟩,
        ⟨⟨false,5180882⟩,⟨false,5199281⟩⟩, ⟨⟨true,556325⟩,⟨true,553515⟩⟩,
        ⟨⟨false,59799⟩,⟨false,60712⟩⟩, ⟨⟨true,6903⟩,⟨true,6200⟩⟩,
        ⟨⟨false,469⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6287510156968⟩,⟨false,6289070061867⟩⟩, [
        ⟨⟨false,6263917016570⟩,⟨false,6265492718456⟩⟩,
        ⟨⟨true,487603246007⟩,⟨true,487138748358⟩⟩,
        ⟨⟨false,47019325368⟩,⟨false,47086254101⟩⟩, ⟨⟨true,4560297386⟩,⟨true,4551413750⟩⟩,
        ⟨⟨false,469369619⟩,⟨false,470507774⟩⟩, ⟨⟨true,48544433⟩,⟨true,48400878⟩⟩,
        ⟨⟨false,5159855⟩,⟨false,5178248⟩⟩, ⟨⟨true,552191⟩,⟨true,549332⟩⟩,
        ⟨⟨false,59501⟩,⟨false,60466⟩⟩, ⟨⟨true,6879⟩,⟨true,6125⟩⟩,
        ⟨⟨false,447⟩,⟨false,1178⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6287510156968⟩,⟨false,6289070061867⟩⟩,
        ⟨⟨true,489887177247⟩,⟨true,489422812081⟩⟩,
        ⟨⟨false,47254882386⟩,⟨false,47321930258⟩⟩, ⟨⟨true,4584615546⟩,⟨true,4575706166⟩⟩,
        ⟨⟨false,471959578⟩,⟨false,473101848⟩⟩, ⟨⟨true,48820919⟩,⟨true,48676773⟩⟩,
        ⟨⟨false,5189866⟩,⟨false,5208342⟩⟩, ⟨⟨true,555461⟩,⟨true,552598⟩⟩,
        ⟨⟨false,59862⟩,⟨false,60823⟩⟩, ⟨⟨true,6919⟩,⟨true,6168⟩⟩,
        ⟨⟨false,453⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6294191609915⟩,⟨false,6295753942081⟩⟩, [
        ⟨⟨false,6270556022915⟩,⟨false,6272134175806⟩⟩,
        ⟨⟨true,486854612436⟩,⟨true,486389544252⟩⟩,
        ⟨⟨false,47103873293⟩,⟨false,47170901715⟩⟩, ⟨⟨true,4550734179⟩,⟨true,4541834988⟩⟩,
        ⟨⟨false,470452977⟩,⟨false,471593407⟩⟩, ⟨⟨true,48421532⟩,⟨true,48277627⟩⟩,
        ⟨⟨false,5173799⟩,⟨false,5192282⟩⟩, ⟨⟨true,550626⟩,⟨true,547711⟩⟩,
        ⟨⟨false,59657⟩,⟨false,60672⟩⟩, ⟨⟨true,6882⟩,⟨true,6080⟩⟩,
        ⟨⟨false,431⟩,⟨false,1210⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6294191609915⟩,⟨false,6295753942081⟩⟩,
        ⟨⟨true,489133742422⟩,⟨true,488668807411⟩⟩,
        ⟨⟨false,47339974218⟩,⟨false,47407121960⟩⟩, ⟨⟨true,4574990627⟩,⟨true,4566065642⟩⟩,
        ⟨⟨false,473049951⟩,⟨false,474194498⟩⟩, ⟨⟨true,48697220⟩,⟨true,48552723⟩⟩,
        ⟨⟨false,5203904⟩,⟨false,5222465⟩⟩, ⟨⟨true,553884⟩,⟨true,550971⟩⟩,
        ⟨⟨false,60021⟩,⟨false,61032⟩⟩, ⟨⟨true,6922⟩,⟨true,6123⟩⟩,
        ⟨⟨false,437⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5493856004218⟩,⟨false,5500481650865⟩⟩, [
        ⟨⟨false,5459644457151⟩,⟨false,5466275576927⟩⟩,
        ⟨⟨true,610595648030⟩,⟨true,609386084464⟩⟩,
        ⟨⟨false,68109026440⟩,⟨false,68297401224⟩⟩, ⟨⟨true,7649572166⟩,⟨true,7622456182⟩⟩,
        ⟨⟨false,854194227⟩,⟨false,857918367⟩⟩, ⟨⟨true,96343682⟩,⟨true,95847818⟩⟩,
        ⟨⟨false,10768693⟩,⟨false,10833314⟩⟩, ⟨⟨true,1219705⟩,⟨true,1211395⟩⟩,
        ⟨⟨false,136427⟩,⟨false,137509⟩⟩, ⟨⟨true,15539⟩,⟨true,15366⟩⟩,
        ⟨⟨false,1711⟩,⟨false,1781⟩⟩, ⟨⟨true,225⟩,⟨true,170⟩⟩], [
        ⟨⟨false,5493856004218⟩,⟨false,5500481650865⟩⟩,
        ⟨⟨true,614426893132⟩,⟨true,613214917677⟩⟩,
        ⟨⟨false,68538099891⟩,⟨false,68727088404⟩⟩, ⟨⟨true,7697826148⟩,⟨true,7670602246⟩⟩,
        ⟨⟨false,859603587⟩,⟨false,863344292⟩⟩, ⟨⟨true,96954579⟩,⟨true,96456338⟩⟩,
        ⟨⟨false,10837233⟩,⟨false,10902179⟩⟩, ⟨⟨true,1227479⟩,⟨true,1219125⟩⟩,
        ⟨⟨false,137296⟩,⟨false,138389⟩⟩, ⟨⟨true,15639⟩,⟨true,15465⟩⟩,
        ⟨⟨false,1723⟩,⟨false,1790⟩⟩, ⟨⟨true,227⟩,⟨true,172⟩⟩, ⟨⟨true,5⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8956479248889⟩,⟨false,8966766830703⟩⟩, [
        ⟨⟨false,8905870393663⟩,⟨false,8916170283689⟩⟩,
        ⟨⟨true,946447313386⟩,⟨true,944599276595⟩⟩,
        ⟨⟨false,100773529409⟩,⟨false,101052009607⟩⟩,
        ⟨⟨true,10849726976⟩,⟨true,10811048358⟩⟩, ⟨⟨false,1165996129⟩,⟨false,1171125910⟩⟩,
        ⟨⟨true,127051140⟩,⟨true,126390192⟩⟩, ⟨⟨false,13765475⟩,⟨false,13849057⟩⟩,
        ⟨⟨true,1516383⟩,⟨true,1505906⟩⟩, ⟨⟨false,165402⟩,⟨false,166756⟩⟩,
        ⟨⟨true,18445⟩,⟨true,18201⟩⟩, ⟨⟨false,1969⟩,⟨false,2090⟩⟩, ⟨⟨true,280⟩,⟨true,171⟩⟩], [
        ⟨⟨false,8956479248889⟩,⟨false,8966766830703⟩⟩,
        ⟨⟨true,951879936901⟩,⟨true,950028768901⟩⟩,
        ⟨⟨false,101359127263⟩,⟨false,101638429250⟩⟩,
        ⟨⟨true,10913347422⟩,⟨true,10874526808⟩⟩, ⟨⟨false,1172909906⟩,⟨false,1178060964⟩⟩,
        ⟨⟨true,127810495⟩,⟨true,127146569⟩⟩, ⟨⟨false,13848571⟩,⟨false,13932549⟩⟩,
        ⟨⟨true,1525602⟩,⟨true,1515070⟩⟩, ⟨⟨false,166415⟩,⟨false,167778⟩⟩,
        ⟨⟨true,18562⟩,⟨true,18313⟩⟩, ⟨⟨false,1981⟩,⟨false,2101⟩⟩, ⟨⟨true,282⟩,⟨true,173⟩⟩,
        ⟨⟨true,21⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11119687961087⟩,⟨false,11131942299376⟩⟩, [
        ⟨⟨false,11061638057184⟩,⟨false,11073910018983⟩⟩,
        ⟨⟨true,1125357397075⟩,⟨true,1123178756069⟩⟩,
        ⟨⟨false,115603665425⟩,⟨false,115923762687⟩⟩,
        ⟨⟨true,12088991326⟩,⟨true,12045646073⟩⟩, ⟨⟨false,1269023479⟩,⟨false,1274644976⟩⟩,
        ⟨⟨true,135718953⟩,⟨true,135008129⟩⟩, ⟨⟨false,14487988⟩,⟨false,14576527⟩⟩,
        ⟨⟨true,1577590⟩,⟨true,1566600⟩⟩, ⟨⟨false,170495⟩,⟨false,171936⟩⟩,
        ⟨⟨true,18905⟩,⟨true,18606⟩⟩, ⟨⟨false,1980⟩,⟨false,2152⟩⟩, ⟨⟨true,312⟩,⟨true,155⟩⟩], [
        ⟨⟨false,11119687961087⟩,⟨false,11131942299376⟩⟩,
        ⟨⟨true,1131409646899⟩,⟨true,1129227714487⟩⟩,
        ⟨⟨false,116240958198⟩,⟨false,116561941848⟩⟩,
        ⟨⟨true,12156945712⟩,⟨true,12113448690⟩⟩, ⟨⟨false,1276299795⟩,⟨false,1281943763⟩⟩,
        ⟨⟨true,136508908⟩,⟨true,135794965⟩⟩, ⟨⟨false,14573647⟩,⟨false,14662597⟩⟩,
        ⟨⟨true,1587026⟩,⟨true,1575983⟩⟩, ⟨⟨false,171524⟩,⟨false,172977⟩⟩,
        ⟨⟨true,19024⟩,⟨true,18720⟩⟩, ⟨⟨false,1992⟩,⟨false,2163⟩⟩, ⟨⟨true,314⟩,⟨true,157⟩⟩,
        ⟨⟨true,37⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12459231459233⟩,⟨false,12472505031918⟩⟩, [
        ⟨⟨false,12398040860115⟩,⟨false,12411335458863⟩⟩,
        ⟨⟨true,1216830984242⟩,⟨true,1214483911444⟩⟩,
        ⟨⟨false,121864954703⟩,⟨false,122203524963⟩⟩,
        ⟨⟨true,12521682020⟩,⟨true,12476577490⟩⟩, ⟨⟨false,1298787247⟩,⟨false,1304564777⟩⟩,
        ⟨⟨true,137795036⟩,⟨true,137070918⟩⟩, ⟨⟨false,14631411⟩,⟨false,14721078⟩⟩,
        ⟨⟨true,1587705⟩,⟨true,1576588⟩⟩, ⟨⟨false,171172⟩,⟨false,172667⟩⟩,
        ⟨⟨true,18979⟩,⟨true,18631⟩⟩, ⟨⟨false,1964⟩,⟨false,2184⟩⟩, ⟨⟨true,344⟩,⟨true,139⟩⟩], [
        ⟨⟨false,12459231459233⟩,⟨false,12472505031918⟩⟩,
        ⟨⟨true,1223099403512⟩,⟨true,1220749028511⟩⟩,
        ⟨⟨false,122517177317⟩,⟨false,122856652010⟩⟩,
        ⟨⟨true,12590673617⟩,⟨true,12545414836⟩⟩, ⟨⟨false,1306135512⟩,⟨false,1311935777⟩⟩,
        ⟨⟨true,138590031⟩,⟨true,137862773⟩⟩, ⟨⟨false,14717423⟩,⟨false,14807502⟩⟩,
        ⟨⟨true,1597163⟩,⟨true,1585995⟩⟩, ⟨⟨false,172202⟩,⟨false,173710⟩⟩,
        ⟨⟨true,19098⟩,⟨true,18745⟩⟩, ⟨⟨false,1976⟩,⟨false,2195⟩⟩, ⟨⟨true,346⟩,⟨true,141⟩⟩,
        ⟨⟨true,53⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13281437060582⟩,⟨false,13295214359298⟩⟩, [
        ⟨⟨false,13219050808432⟩,⟨false,13232851008857⟩⟩,
        ⟨⟨true,1261020866891⟩,⟨true,1258589228482⟩⟩,
        ⟨⟨false,124248725110⟩,⟨false,124595063334⟩⟩,
        ⟨⟨true,12651877702⟩,⟨true,12606171799⟩⟩, ⟨⟨false,1305872538⟩,⟨false,1311693061⟩⟩,
        ⟨⟨true,138187458⟩,⟨true,137460372⟩⟩, ⟨⟨false,14652913⟩,⟨false,14742808⟩⟩,
        ⟨⟨true,1588934⟩,⟨true,1577761⟩⟩, ⟨⟨false,171213⟩,⟨false,172758⟩⟩,
        ⟨⟨true,19011⟩,⟨true,18615⟩⟩, ⟨⟨false,1948⟩,⟨false,2216⟩⟩, ⟨⟨true,376⟩,⟨true,123⟩⟩], [
        ⟨⟨false,13281437060582⟩,⟨false,13295214359298⟩⟩,
        ⟨⟨true,1267354276554⟩,⟨true,1264919347662⟩⟩,
        ⟨⟨false,124904501592⟩,⟨false,125251748683⟩⟩,
        ⟨⟨true,12721065184⟩,⟨true,12675204497⟩⟩, ⟨⟨false,1313231601⟩,⟨false,1319074897⟩⟩,
        ⟨⟨true,138983056⟩,⟨true,138252827⟩⟩, ⟨⟨false,14738960⟩,⟨false,14829265⟩⟩,
        ⟨⟨true,1598393⟩,⟨true,1587171⟩⟩, ⟨⟨false,172243⟩,⟨false,173802⟩⟩,
        ⟨⟨true,19130⟩,⟨true,18729⟩⟩, ⟨⟨false,1960⟩,⟨false,2227⟩⟩, ⟨⟨true,378⟩,⟨true,125⟩⟩,
        ⟨⟨true,69⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13781666507081⟩,⟨false,13795676160104⟩⟩, [
        ⟨⟨false,13718893638696⟩,⟨false,13732927079286⟩⟩,
        ⟨⟨true,1280574842088⟩,⟨true,1278101085269⟩⟩,
        ⟨⟨false,125019251588⟩,⟨false,125368608055⟩⟩,
        ⟨⟨true,12682817831⟩,⟨true,12636935233⟩⟩, ⟨⟨false,1307113422⟩,⟨false,1312943449⟩⟩,
        ⟨⟨true,138238489⟩,⟨true,137510885⟩⟩, ⟨⟨false,14654966⟩,⟨false,14744931⟩⟩,
        ⟨⟨true,1589045⟩,⟨true,1577823⟩⟩, ⟨⟨false,171197⟩,⟨false,172790⟩⟩,
        ⟨⟨true,19043⟩,⟨true,18599⟩⟩, ⟨⟨false,1932⟩,⟨false,2248⟩⟩, ⟨⟨true,408⟩,⟨true,107⟩⟩], [
        ⟨⟨false,13781666507081⟩,⟨false,13795676160104⟩⟩,
        ⟨⟨true,1286923680561⟩,⟨true,1284446640024⟩⟩,
        ⟨⟨false,125675650686⟩,⟨false,126025916935⟩⟩,
        ⟨⟨true,12752030752⟩,⟨true,12705993286⟩⟩, ⟨⟨false,1314473523⟩,⟨false,1320326338⟩⟩,
        ⟨⟨true,139034131⟩,⟨true,138303385⟩⟩, ⟨⟨false,14741015⟩,⟨false,14831391⟩⟩,
        ⟨⟨true,1598504⟩,⟨true,1587233⟩⟩, ⟨⟨false,172227⟩,⟨false,173834⟩⟩,
        ⟨⟨true,19162⟩,⟨true,18713⟩⟩, ⟨⟨false,1944⟩,⟨false,2259⟩⟩, ⟨⟨true,410⟩,⟨true,109⟩⟩,
        ⟨⟨true,85⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14083330368666⟩,⟨false,14097435471722⟩⟩, [
        ⟨⟨false,14020465562041⟩,⟨false,14034594785880⟩⟩,
        ⟨⟨true,1287914293513⟩,⟨true,1285419472513⟩⟩,
        ⟨⟨false,125202255364⟩,⟨false,125552628923⟩⟩,
        ⟨⟨true,12687556326⟩,⟨true,12641634424⟩⟩, ⟨⟨false,1307236866⟩,⟨false,1313068321⟩⟩,
        ⟨⟨true,138241864⟩,⟨true,137514174⟩⟩, ⟨⟨false,14655031⟩,⟨false,14745045⟩⟩,
        ⟨⟨true,1589077⟩,⟨true,1577807⟩⟩, ⟨⟨false,171181⟩,⟨false,172822⟩⟩,
        ⟨⟨true,19075⟩,⟨true,18583⟩⟩, ⟨⟨false,1916⟩,⟨false,2280⟩⟩, ⟨⟨true,440⟩,⟨true,91⟩⟩], [
        ⟨⟨false,14083330368666⟩,⟨false,14097435471722⟩⟩,
        ⟨⟨true,1294265491003⟩,⟨true,1291767387903⟩⟩,
        ⟨⟨false,125858716475⟩,⟨false,126209999965⟩⟩,
        ⟨⟨true,12756770916⟩,⟨true,12710694140⟩⟩, ⟨⟨false,1314597011⟩,⟨false,1320451254⟩⟩,
        ⟨⟨true,139037506⟩,⟨true,138306676⟩⟩, ⟨⟨false,14741080⟩,⟨false,14831505⟩⟩,
        ⟨⟨true,1598536⟩,⟨true,1587217⟩⟩, ⟨⟨false,172211⟩,⟨false,173866⟩⟩,
        ⟨⟨true,19194⟩,⟨true,18697⟩⟩, ⟨⟨false,1928⟩,⟨false,2291⟩⟩, ⟨⟨true,442⟩,⟨true,93⟩⟩,
        ⟨⟨true,101⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14263649799661⟩,⟨false,14277785268748⟩⟩, [
        ⟨⟨false,14200775274801⟩,⟨false,14214934933202⟩⟩,
        ⟨⟨true,1289622810335⟩,⟨true,1287117209545⟩⟩,
        ⟨⟨false,125221507195⟩,⟨false,125572111423⟩⟩,
        ⟨⟨true,12687800833⟩,⟨true,12641874615⟩⟩, ⟨⟨false,1307240014⟩,⟨false,1313071582⟩⟩,
        ⟨⟨true,138241937⟩,⟨true,137514196⟩⟩, ⟨⟨false,14655015⟩,⟨false,14745077⟩⟩,
        ⟨⟨true,1589109⟩,⟨true,1577791⟩⟩, ⟨⟨false,171165⟩,⟨false,172854⟩⟩,
        ⟨⟨true,19107⟩,⟨true,18567⟩⟩, ⟨⟨false,1900⟩,⟨false,2312⟩⟩, ⟨⟨true,472⟩,⟨true,75⟩⟩], [
        ⟨⟨false,14263649799661⟩,⟨false,14277785268748⟩⟩,
        ⟨⟨true,1295974129004⟩,⟨true,1293465246113⟩⟩,
        ⟨⟨false,125877969903⟩,⟨false,126229484071⟩⟩,
        ⟨⟨true,12757015447⟩,⟨true,12710934350⟩⟩, ⟨⟨false,1314600159⟩,⟨false,1320454515⟩⟩,
        ⟨⟨true,139037579⟩,⟨true,138306698⟩⟩, ⟨⟨false,14741064⟩,⟨false,14831537⟩⟩,
        ⟨⟨true,1598568⟩,⟨true,1587201⟩⟩, ⟨⟨false,172195⟩,⟨false,173898⟩⟩,
        ⟨⟨true,19226⟩,⟨true,18681⟩⟩, ⟨⟨false,1912⟩,⟨false,2323⟩⟩, ⟨⟨true,474⟩,⟨true,77⟩⟩,
        ⟨⟨true,117⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14370480699661⟩,⟨false,14384633159771⟩⟩, [
        ⟨⟨false,14307603567496⟩,⟨false,14321780244296⟩⟩,
        ⟨⟨true,1289039171400⟩,⟨true,1286527388297⟩⟩,
        ⟨⟨false,125226656387⟩,⟨false,125577336466⟩⟩,
        ⟨⟨true,12687749751⟩,⟨true,12641822427⟩⟩, ⟨⟨false,1307240540⟩,⟨false,1313072166⟩⟩,
        ⟨⟨true,138241950⟩,⟨true,137514161⟩⟩, ⟨⟨false,14654999⟩,⟨false,14745109⟩⟩,
        ⟨⟨true,1589126⟩,⟨true,1577760⟩⟩, ⟨⟨false,171149⟩,⟨false,172886⟩⟩,
        ⟨⟨true,19124⟩,⟨true,18536⟩⟩, ⟨⟨false,1884⟩,⟨false,2344⟩⟩, ⟨⟨true,489⟩,⟨true,44⟩⟩], [
        ⟨⟨false,14370480699661⟩,⟨false,14384633159771⟩⟩,
        ⟨⟨true,1295390464134⟩,⟨true,1292875399168⟩⟩,
        ⟨⟨false,125883119371⟩,⟨false,126234709390⟩⟩,
        ⟨⟨true,12756964364⟩,⟨true,12710882159⟩⟩, ⟨⟨false,1314600685⟩,⟨false,1320455099⟩⟩,
        ⟨⟨true,139037592⟩,⟨true,138306663⟩⟩, ⟨⟨false,14741048⟩,⟨false,14831569⟩⟩,
        ⟨⟨true,1598585⟩,⟨true,1587170⟩⟩, ⟨⟨false,172179⟩,⟨false,173930⟩⟩,
        ⟨⟨true,19243⟩,⟨true,18650⟩⟩, ⟨⟨false,1896⟩,⟨false,2355⟩⟩, ⟨⟨true,491⟩,⟨true,46⟩⟩,
        ⟨⟨true,133⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14433211384897⟩,⟨false,14447383761902⟩⟩, [
        ⟨⟨false,14370320438243⟩,⟨false,14384517103006⟩⟩,
        ⟨⟨true,1287754633294⟩,⟨true,1285238776245⟩⟩,
        ⟨⟨false,125254132818⟩,⟨false,125604968801⟩⟩,
        ⟨⟨true,12687138395⟩,⟨true,12641205922⟩⟩, ⟨⟨false,1307254606⟩,⟨false,1313086426⟩⟩,
        ⟨⟨true,138241641⟩,⟨true,137513798⟩⟩, ⟨⟨false,14654986⟩,⟨false,14745144⟩⟩,
        ⟨⟨true,1589142⟩,⟨true,1577728⟩⟩, ⟨⟨false,171133⟩,⟨false,172918⟩⟩,
        ⟨⟨true,19140⟩,⟨true,18504⟩⟩, ⟨⟨false,1868⟩,⟨false,2376⟩⟩, ⟨⟨true,505⟩,⟨true,12⟩⟩], [
        ⟨⟨false,14433211384897⟩,⟨false,14447383761902⟩⟩,
        ⟨⟨true,1294105618610⟩,⟨true,1291586480525⟩⟩,
        ⟨⟨false,125910602889⟩,⟨false,126262348802⟩⟩,
        ⟨⟨true,12756352841⟩,⟨true,12710265484⟩⟩, ⟨⟨false,1314614753⟩,⟨false,1320469361⟩⟩,
        ⟨⟨true,139037283⟩,⟨true,138306300⟩⟩, ⟨⟨false,14741035⟩,⟨false,14831604⟩⟩,
        ⟨⟨true,1598601⟩,⟨true,1587138⟩⟩, ⟨⟨false,172163⟩,⟨false,173962⟩⟩,
        ⟨⟨true,19259⟩,⟨true,18618⟩⟩, ⟨⟨false,1880⟩,⟨false,2387⟩⟩, ⟨⟨true,507⟩,⟨true,14⟩⟩,
        ⟨⟨true,149⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14469722694156⟩,⟨false,14483912615472⟩⟩, [
        ⟨⟨false,14406808218895⟩,⟨false,14421022499951⟩⟩,
        ⟨⟨true,1286456339586⟩,⟨true,1283937680491⟩⟩,
        ⟨⟨false,125301011376⟩,⟨false,125652028756⟩⟩,
        ⟨⟨true,12685421081⟩,⟨true,12639479195⟩⟩, ⟨⟨false,1307318376⟩,⟨false,1313150689⟩⟩,
        ⟨⟨true,138239264⟩,⟨true,137511353⟩⟩, ⟨⟨false,14655053⟩,⟨false,14745259⟩⟩,
        ⟨⟨true,1589158⟩,⟨true,1577696⟩⟩, ⟨⟨false,171117⟩,⟨false,172950⟩⟩,
        ⟨⟨true,19156⟩,⟨true,18472⟩⟩, ⟨⟨false,1852⟩,⟨false,2408⟩⟩, ⟨⟨true,521⟩,⟨false,20⟩⟩], [
        ⟨⟨false,14469722694156⟩,⟨false,14483912615472⟩⟩,
        ⟨⟨true,1292806463043⟩,⟨true,1290284524010⟩⟩,
        ⟨⟨false,125957513462⟩,⟨false,126309440783⟩⟩,
        ⟨⟨true,12754634323⟩,⟨true,12708537550⟩⟩, ⟨⟨false,1314678566⟩,⟨false,1320533669⟩⟩,
        ⟨⟨true,139034904⟩,⟨true,138303852⟩⟩, ⟨⟨false,14741102⟩,⟨false,14831719⟩⟩,
        ⟨⟨true,1598617⟩,⟨true,1587106⟩⟩, ⟨⟨false,172147⟩,⟨false,173994⟩⟩,
        ⟨⟨true,19275⟩,⟨true,18586⟩⟩, ⟨⟨false,1864⟩,⟨false,2419⟩⟩, ⟨⟨true,523⟩,⟨false,18⟩⟩,
        ⟨⟨true,165⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14490786605152⟩,⟨false,14504990178070⟩⟩, [
        ⟨⟨false,14427844738803⟩,⟨false,14442072727160⟩⟩,
        ⟨⟨true,1285388465441⟩,⟨true,1282867835739⟩⟩,
        ⟨⟨false,125355614930⟩,⟨false,125706805032⟩⟩,
        ⟨⟨true,12682608541⟩,⟨true,12636654208⟩⟩, ⟨⟨false,1307464272⟩,⟨false,1313297450⟩⟩,
        ⟨⟨true,138231664⟩,⟨true,137503652⟩⟩, ⟨⟨false,14655431⟩,⟨false,14745687⟩⟩,
        ⟨⟨true,1589161⟩,⟨true,1577651⟩⟩, ⟨⟨false,171101⟩,⟨false,172982⟩⟩,
        ⟨⟨true,19172⟩,⟨true,18440⟩⟩, ⟨⟨false,1836⟩,⟨false,2440⟩⟩, ⟨⟨true,537⟩,⟨false,52⟩⟩], [
        ⟨⟨false,14490786605152⟩,⟨false,14504990178070⟩⟩,
        ⟨⟨true,1291737178084⟩,⟨true,1289213269402⟩⟩,
        ⟨⟨false,126012190214⟩,⟨false,126364290293⟩⟩,
        ⟨⟨true,12751817961⟩,⟨true,12705708731⟩⟩, ⟨⟨false,1314824664⟩,⟨false,1320680631⟩⟩,
        ⟨⟨true,139027294⟩,⟨true,138296142⟩⟩, ⟨⟨false,14741482⟩,⟨false,14832147⟩⟩,
        ⟨⟨true,1598620⟩,⟨true,1587061⟩⟩, ⟨⟨false,172131⟩,⟨false,174026⟩⟩,
        ⟨⟨true,19291⟩,⟨true,18554⟩⟩, ⟨⟨false,1848⟩,⟨false,2451⟩⟩, ⟨⟨true,539⟩,⟨false,50⟩⟩,
        ⟨⟨true,181⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14502831828114⟩,⟨false,14517045281267⟩⟩, [
        ⟨⟨false,14439863567271⟩,⟨false,14454101472244⟩⟩,
        ⟨⟨true,1284594938156⟩,⟨true,1282072892458⟩⟩,
        ⟨⟨false,125408233987⟩,⟨false,125759573665⟩⟩,
        ⟨⟨true,12679104039⟩,⟨true,12633136023⟩⟩, ⟨⟨false,1307698686⟩,⟨false,1313533050⟩⟩,
        ⟨⟨true,138215937⟩,⟨true,137487786⟩⟩, ⟨⟨false,14656470⟩,⟨false,14746781⟩⟩,
        ⟨⟨true,1589114⟩,⟨true,1577555⟩⟩, ⟨⟨false,171085⟩,⟨false,173014⟩⟩,
        ⟨⟨true,19188⟩,⟨true,18408⟩⟩, ⟨⟨false,1820⟩,⟨false,2472⟩⟩, ⟨⟨true,553⟩,⟨false,84⟩⟩], [
        ⟨⟨false,14502831828114⟩,⟨false,14517045281267⟩⟩,
        ⟨⟨true,1290941892840⟩,⟨true,1288416568789⟩⟩,
        ⟨⟨false,126064926863⟩,⟨false,126417176607⟩⟩,
        ⟨⟨true,12748305558⟩,⟨true,12702182631⟩⟩, ⟨⟨false,1315059609⟩,⟨false,1320916764⟩⟩,
        ⟨⟨true,139011532⟩,⟨true,138280237⟩⟩, ⟨⟨false,14742523⟩,⟨false,14833243⟩⟩,
        ⟨⟨true,1598573⟩,⟨true,1586965⟩⟩, ⟨⟨false,172115⟩,⟨false,174058⟩⟩,
        ⟨⟨true,19307⟩,⟨true,18522⟩⟩, ⟨⟨false,1832⟩,⟨false,2483⟩⟩, ⟨⟨true,555⟩,⟨false,82⟩⟩,
        ⟨⟨true,197⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14509659221104⟩,⟨false,14523879481128⟩⟩, [
        ⟨⟨false,14446668292567⟩,⟨false,14460913024641⟩⟩,
        ⟨⟨true,1284041281041⟩,⟨true,1281518222797⟩⟩,
        ⟨⟨false,125453412006⟩,⟨false,125804873786⟩⟩,
        ⟨⟨true,12675406848⟩,⟨true,12629425422⟩⟩, ⟨⟨false,1308002124⟩,⟨false,1313837887⟩⟩,
        ⟨⟨true,138190982⟩,⟨true,137462651⟩⟩, ⟨⟨false,14658508⟩,⟨false,14748879⟩⟩,
        ⟨⟨true,1588968⟩,⟨true,1577360⟩⟩, ⟨⟨false,171074⟩,⟨false,173052⟩⟩,
        ⟨⟨true,19204⟩,⟨true,18376⟩⟩, ⟨⟨false,1804⟩,⟨false,2504⟩⟩, ⟨⟨true,569⟩,⟨false,116⟩⟩], [
        ⟨⟨false,14509659221104⟩,⟨false,14523879481128⟩⟩,
        ⟨⟨true,1290386380623⟩,⟨true,1287860044074⟩⟩,
        ⟨⟨false,126110257137⟩,⟨false,126462629128⟩⟩,
        ⟨⟨true,12744595838⟩,⟨true,12698459475⟩⟩, ⟨⟨false,1315364083⟩,⟨false,1321222641⟩⟩,
        ⟨⟨true,138986490⟩,⟨true,138255016⟩⟩, ⟨⟨false,14744569⟩,⟨false,14835348⟩⟩,
        ⟨⟨true,1598426⟩,⟨true,1586769⟩⟩, ⟨⟨false,172105⟩,⟨false,174096⟩⟩,
        ⟨⟨true,19323⟩,⟨true,18490⟩⟩, ⟨⟨false,1816⟩,⟨false,2515⟩⟩, ⟨⟨true,571⟩,⟨false,114⟩⟩,
        ⟨⟨true,213⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14513495049640⟩,⟨false,14527719829428⟩⟩, [
        ⟨⟨false,14450486132448⟩,⟨false,14464735393330⟩⟩,
        ⟨⟨true,1283671781674⟩,⟨true,1281148012949⟩⟩,
        ⟨⟨false,125489247225⟩,⟨false,125840804949⟩⟩,
        ⟨⟨true,12671924287⟩,⟨true,12625930673⟩⟩, ⟨⟨false,1308341264⟩,⟨false,1314178518⟩⟩,
        ⟨⟨true,138157906⟩,⟨true,137429361⟩⟩, ⟨⟨false,14661721⟩,⟨false,14752158⟩⟩,
        ⟨⟨true,1588674⟩,⟨true,1577017⟩⟩, ⟨⟨false,171081⟩,⟨false,173107⟩⟩,
        ⟨⟨true,19220⟩,⟨true,18344⟩⟩, ⟨⟨false,1788⟩,⟨false,2536⟩⟩, ⟨⟨true,585⟩,⟨false,148⟩⟩], [
        ⟨⟨false,14513495049640⟩,⟨false,14527719829428⟩⟩,
        ⟨⟨true,1290015133006⟩,⟨true,1287488085512⟩⟩,
        ⟨⟨false,126146262616⟩,⟨false,126498730728⟩⟩,
        ⟨⟨true,12741096665⟩,⟨true,12694948078⟩⟩, ⟨⟨false,1315704849⟩,⟨false,1321564898⟩⟩,
        ⟨⟨true,138953256⟩,⟨true,138221564⟩⟩, ⟨⟨false,14747798⟩,⟨false,14838642⟩⟩,
        ⟨⟨true,1598132⟩,⟨true,1586424⟩⟩, ⟨⟨false,172112⟩,⟨false,174151⟩⟩,
        ⟨⟨true,19339⟩,⟨true,18458⟩⟩, ⟨⟨false,1800⟩,⟨false,2547⟩⟩, ⟨⟨true,587⟩,⟨false,146⟩⟩,
        ⟨⟨true,229⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14515631179706⟩,⟨false,14529858873581⟩⟩, [
        ⟨⟨false,14452608799744⟩,⟨false,14466860976954⟩⟩,
        ⟨⟨true,1283433450785⟩,⟨true,1280909194227⟩⟩,
        ⟨⟨false,125516048430⟩,⟨false,125867679409⟩⟩,
        ⟨⟨true,12668905726⟩,⟨true,12622901662⟩⟩, ⟨⟨false,1308681755⟩,⟨false,1314520472⟩⟩,
        ⟨⟨true,138119459⟩,⟨true,137390678⟩⟩, ⟨⟨false,14666049⟩,⟨false,14756561⟩⟩,
        ⟨⟨true,1588204⟩,⟨true,1576497⟩⟩, ⟨⟨false,171113⟩,⟨false,173188⟩⟩,
        ⟨⟨true,19236⟩,⟨true,18312⟩⟩, ⟨⟨false,1772⟩,⟨false,2568⟩⟩, ⟨⟨true,601⟩,⟨false,180⟩⟩], [
        ⟨⟨false,14515631179706⟩,⟨false,14529858873581⟩⟩,
        ⟨⟨true,1289775285793⟩,⟨true,1287247749665⟩⟩,
        ⟨⟨false,126173234875⟩,⟨false,126525776452⟩⟩,
        ⟨⟨true,12738058779⟩,⟨true,12691899700⟩⟩, ⟨⟨false,1316047526⟩,⟨false,1321909044⟩⟩,
        ⟨⟨true,138914560⟩,⟨true,138182629⟩⟩, ⟨⟨false,14752157⟩,⟨false,14843072⟩⟩,
        ⟨⟨true,1597659⟩,⟨true,1585901⟩⟩, ⟨⟨false,172145⟩,⟨false,174232⟩⟩,
        ⟨⟨true,19355⟩,⟨true,18426⟩⟩, ⟨⟨false,1784⟩,⟨false,2579⟩⟩, ⟨⟨true,603⟩,⟨false,178⟩⟩,
        ⟨⟨true,245⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,333780315575⟩,⟨true,323963247470⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,333780315575⟩,⟨true,323963247470⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z39B0
