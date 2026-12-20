import Discharge.CalEarly.P3Z80D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z80B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z80D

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

private def midA : Iv := ⟨⟨false,22660418863415⟩,⟨false,22662457292893⟩⟩
private def halfA : Iv := ⟨⟨false,4014334146709⟩,⟨false,4014397402625⟩⟩
private def midB : Iv := ⟨⟨false,30723404119270⟩,⟨false,30724454961967⟩⟩
private def halfB : Iv := ⟨⟨false,4047600266449⟩,⟨false,4048651109146⟩⟩
private def midDiff : Iv := ⟨⟨true,8062985255858⟩,⟨true,8061997669072⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140071644815⟩,⟨true,4140015798270⟩⟩,
    ⟨⟨false,132036861301⟩,⟨false,132037786198⟩⟩, ⟨⟨false,1178656660⟩,⟨false,1178747518⟩⟩,
    ⟨⟨true,13614729⟩,⟨true,13614601⟩⟩, ⟨⟨true,1046779⟩,⟨true,1046686⟩⟩,
    ⟨⟨false,10903⟩,⟨false,10907⟩⟩, ⟨⟨false,1360⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140017407022⟩,⟨false,4140070071921⟩⟩,
    ⟨⟨false,128508302753⟩,⟨false,128544312195⟩⟩, ⟨⟨false,1394639951⟩,⟨false,1395310027⟩⟩,
    ⟨⟨true,11309930⟩,⟨true,11297314⟩⟩, ⟨⟨true,1194969⟩,⟨true,1193701⟩⟩,
    ⟨⟨false,4231⟩,⟨false,4254⟩⟩, ⟨⟨false,1744⟩,⟨false,1752⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1834076012306⟩,⟨false,1834679582270⟩⟩, [
        ⟨⟨false,1822564960094⟩,⟨false,1823174583508⟩⟩,
        ⟨⟨true,204448853018⟩,⟨true,204280852425⟩⟩,
        ⟨⟨false,22928172692⟩,⟨false,22958448601⟩⟩, ⟨⟨true,2581647422⟩,⟨true,2576934727⟩⟩,
        ⟨⟨false,290017168⟩,⟨false,290698003⟩⟩, ⟨⟨true,32777163⟩,⟨true,32683114⟩⟩,
        ⟨⟨false,3688025⟩,⟨false,3700656⟩⟩, ⟨⟨true,418375⟩,⟨true,416691⟩⟩,
        ⟨⟨false,47127⟩,⟨false,47375⟩⟩, ⟨⟨true,5389⟩,⟨true,5318⟩⟩,
        ⟨⟨false,581⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1834076012306⟩,⟨false,1834679582270⟩⟩,
        ⟨⟨true,205742586959⟩,⟨true,205574608605⟩⟩,
        ⟨⟨false,23073777665⟩,⟨false,23104126607⟩⟩, ⟨⟨true,2598073235⟩,⟨true,2593343633⟩⟩,
        ⟨⟨false,291868798⟩,⟨false,292552544⟩⟩, ⟨⟨true,32986818⟩,⟨true,32892331⟩⟩,
        ⟨⟨false,3711692⟩,⟨false,3724388⟩⟩, ⟨⟨true,421070⟩,⟨true,419372⟩⟩,
        ⟨⟨false,47428⟩,⟨false,47679⟩⟩, ⟨⟨true,5424⟩,⟨true,5354⟩⟩,
        ⟨⟨false,584⟩,⟨false,637⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3168967587942⟩,⟨false,3169959708844⟩⟩, [
        ⟨⟨false,3151100108194⟩,⟨false,3152102634552⟩⟩,
        ⟨⟨true,334175890717⟩,⟨true,333896964497⟩⟩,
        ⟨⟨false,35597113318⟩,⟨false,35645494716⟩⟩, ⟨⟨true,3824682251⟩,⟨true,3817468809⟩⟩,
        ⟨⟨false,411706999⟩,⟨false,412706215⟩⟩, ⟨⟨true,44774003⟩,⟨true,44641300⟩⟩,
        ⟨⟨false,4865154⟩,⟨false,4882359⟩⟩, ⟨⟨true,534990⟩,⟨true,532748⟩⟩,
        ⟨⟨false,58572⟩,⟨false,58920⟩⟩, ⟨⟨true,6554⟩,⟨true,6428⟩⟩,
        ⟨⟨false,670⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3168967587942⟩,⟨false,3169959708844⟩⟩,
        ⟨⟨true,336091986045⟩,⟨true,335813142459⟩⟩,
        ⟨⟨false,35803775045⟩,⟨false,35852260235⟩⟩, ⟨⟨true,3847114732⟩,⟨true,3839877677⟩⟩,
        ⟨⟨false,414149258⟩,⟨false,415152418⟩⟩, ⟨⟨true,45042039⟩,⟨true,44908757⟩⟩,
        ⟨⟨false,4894575⟩,⟨false,4911862⟩⟩, ⟨⟨true,538254⟩,⟨true,535997⟩⟩,
        ⟨⟨false,58927⟩,⟨false,59280⟩⟩, ⟨⟨true,6596⟩,⟨true,6469⟩⟩,
        ⟨⟨false,673⟩,⟨false,774⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4132483480756⟩,⟨false,4133719473736⟩⟩, [
        ⟨⟨false,4111292485535⟩,⟨false,4112541827589⟩⟩,
        ⟨⟨true,413918007782⟩,⟨true,413566164715⟩⟩,
        ⟨⟨false,42224346217⟩,⟨false,42283274413⟩⟩, ⟨⟨true,4378618884⟩,⟨true,4370142120⟩⟩,
        ⟨⟨false,457911153⟩,⟨false,459048944⟩⟩, ⟨⟨true,48660589⟩,⟨true,48513407⟩⟩,
        ⟨⟨false,5190410⟩,⟨false,5209107⟩⟩, ⟨⟨true,562536⟩,⟨true,560121⟩⟩,
        ⟨⟨false,60863⟩,⟨false,61271⟩⟩, ⟨⟨true,6775⟩,⟨true,6600⟩⟩,
        ⟨⟨false,662⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4132483480756⟩,⟨false,4133719473736⟩⟩,
        ⟨⟨true,416111214719⟩,⟨true,415759506733⟩⟩,
        ⟨⟨false,42454179362⟩,⟨false,42513223512⟩⟩, ⟨⟨true,4402995692⟩,⟨true,4394492878⟩⟩,
        ⟨⟨false,460516541⟩,⟨false,461658601⟩⟩, ⟨⟨true,48942398⟩,⟨true,48794601⟩⟩,
        ⟨⟨false,5220991⟩,⟨false,5239776⟩⟩, ⟨⟨true,565899⟩,⟨true,563467⟩⟩,
        ⟨⟨false,61221⟩,⟨false,61635⟩⟩, ⟨⟨true,6818⟩,⟨true,6641⟩⟩,
        ⟨⟨false,665⟩,⟨false,815⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4822176771106⟩,⟨false,4823561177078⟩⟩, [
        ⟨⟨false,4799369883050⟩,⟨false,4800769506623⟩⟩,
        ⟨⟨true,460969383221⟩,⟨true,460569687556⟩⟩,
        ⟨⟨false,45447452007⟩,⟨false,45512321717⟩⟩, ⟨⟨true,4601056132⟩,⟨true,4591981555⟩⟩,
        ⟨⟨false,473235616⟩,⟨false,474428181⟩⟩, ⟨⟨true,49727719⟩,⟨true,49575753⟩⟩,
        ⟨⟨false,5264295⟩,⟨false,5283426⟩⟩, ⟨⟨true,567749⟩,⟨true,565256⟩⟩,
        ⟨⟨false,61201⟩,⟨false,61660⟩⟩, ⟨⟨true,6824⟩,⟨true,6601⟩⟩,
        ⟨⟨false,646⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4822176771106⟩,⟨false,4823561177078⟩⟩,
        ⟨⟨true,463273775759⟩,⟨true,462874248557⟩⟩,
        ⟨⟨false,45684968108⟩,⟨false,45749958232⟩⟩, ⟨⟨true,4625966356⟩,⟨true,4616864929⟩⟩,
        ⟨⟨false,475878054⟩,⟨false,477074977⟩⟩, ⟨⟨true,50012127⟩,⟨true,49859533⟩⟩,
        ⟨⟨false,5295056⟩,⟨false,5314278⟩⟩, ⟨⟨true,571125⟩,⟨true,568615⟩⟩,
        ⟨⟨false,61559⟩,⟨false,62024⟩⟩, ⟨⟨true,6867⟩,⟨true,6642⟩⟩,
        ⟨⟨false,649⟩,⟨false,847⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5311772191570⟩,⟨false,5313243409879⟩⟩, [
        ⟨⟨false,5288257260669⟩,⟨false,5289744794236⟩⟩,
        ⟨⟨true,487196050922⟩,⟨true,486764932719⟩⟩,
        ⟨⟨false,46859797389⟩,⟨false,46927857065⟩⟩, ⟨⟨true,4677923794⟩,⟨true,4668591980⟩⟩,
        ⟨⟨false,477415556⟩,⟨false,478626946⟩⟩, ⟨⟨true,49958382⟩,⟨true,49805079⟩⟩,
        ⟨⟨false,5276930⟩,⟨false,5296181⟩⟩, ⟨⟨true,568479⟩,⟨true,565933⟩⟩,
        ⟨⟨false,61216⟩,⟨false,61723⟩⟩, ⟨⟨true,6856⟩,⟨true,6585⟩⟩,
        ⟨⟨false,630⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5311772191570⟩,⟨false,5313243409879⟩⟩,
        ⟨⟨true,489538833270⟩,⟨true,489107900402⟩⟩,
        ⟨⟨false,47099409004⟩,⟨false,47167590585⟩⟩, ⟨⟨true,4702949209⟩,⟨true,4693590333⟩⟩,
        ⟨⟨false,480064336⟩,⟨false,481280105⟩⟩, ⟨⟨true,50243145⟩,⟨true,50089212⟩⟩,
        ⟨⟨false,5307710⟩,⟨false,5327052⟩⟩, ⟨⟨true,571856⟩,⟨true,569294⟩⟩,
        ⟨⟨false,61574⟩,⟨false,62087⟩⟩, ⟨⟨true,6899⟩,⟨true,6626⟩⟩,
        ⟨⟨false,633⟩,⟨false,879⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5656441743461⟩,⟨false,5657961039387⟩⟩, [
        ⟨⟨false,5632663899097⟩,⟨false,5634200088336⟩⟩,
        ⟨⟨true,500573675457⟩,⟨true,500121849316⟩⟩,
        ⟨⟨false,47384043797⟩,⟨false,47453689632⟩⟩, ⟨⟨true,4698830481⟩,⟨true,4689403595⟩⟩,
        ⟨⟨false,478250600⟩,⟨false,479467179⟩⟩, ⟨⟨true,49992506⟩,⟨true,49838903⟩⟩,
        ⟨⟨false,5278291⟩,⟨false,5297600⟩⟩, ⟨⟨true,568561⟩,⟨true,565965⟩⟩,
        ⟨⟨false,61200⟩,⟨false,61755⟩⟩, ⟨⟨true,6888⟩,⟨true,6569⟩⟩,
        ⟨⟨false,614⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5656441743461⟩,⟨false,5657961039387⟩⟩,
        ⟨⟨true,502926888378⟩,⟨true,502475254038⟩⟩,
        ⟨⟨false,47624074192⟩,⟨false,47693842359⟩⟩, ⟨⟨true,4723872918⟩,⟨true,4714418915⟩⟩,
        ⟨⟨false,480900076⟩,⟨false,482121034⟩⟩, ⟨⟨true,50277296⟩,⟨true,50123066⟩⟩,
        ⟨⟨false,5309072⟩,⟨false,5328475⟩⟩, ⟨⟨true,571938⟩,⟨true,569326⟩⟩,
        ⟨⟨false,61558⟩,⟨false,62119⟩⟩, ⟨⟨true,6931⟩,⟨true,6610⟩⟩,
        ⟨⟨false,617⟩,⟨false,911⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5897073376384⟩,⟨false,5898617147087⟩⟩, [
        ⟨⟨false,5873224237443⟩,⟨false,5874785151590⟩⟩,
        ⟨⟨true,506340412069⟩,⟨true,505874847578⟩⟩,
        ⟨⟨false,47526019166⟩,⟨false,47596345270⟩⟩, ⟨⟨true,4702459832⟩,⟨true,4693006564⟩⟩,
        ⟨⟨false,478344251⟩,⟨false,479561800⟩⟩, ⟨⟨true,49995044⟩,⟨true,49841368⟩⟩,
        ⟨⟨false,5278334⟩,⟨false,5297691⟩⟩, ⟨⟨true,568593⟩,⟨true,565949⟩⟩,
        ⟨⟨false,61184⟩,⟨false,61787⟩⟩, ⟨⟨true,6920⟩,⟨true,6553⟩⟩,
        ⟨⟨false,598⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5897073376384⟩,⟨false,5898617147087⟩⟩,
        ⟨⟨true,508695432634⟩,⟨true,508230061423⟩⟩,
        ⟨⟨false,47766096594⟩,⟨false,47836545117⟩⟩, ⟨⟨true,4727503524⟩,⟨true,4718023132⟩⟩,
        ⟨⟨false,480993765⟩,⟨false,482215691⟩⟩, ⟨⟨true,50279834⟩,⟨true,50125532⟩⟩,
        ⟨⟨false,5309115⟩,⟨false,5328566⟩⟩, ⟨⟨true,571970⟩,⟨true,569310⟩⟩,
        ⟨⟨false,61542⟩,⟨false,62151⟩⟩, ⟨⟨true,6963⟩,⟨true,6594⟩⟩,
        ⟨⟨false,601⟩,⟨false,943⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6063677881961⟩,⟨false,6065232311881⟩⟩, [
        ⟨⟨false,6039820414679⟩,⟨false,6041392047047⟩⟩,
        ⟨⟨true,507845580985⟩,⟨true,507370815492⟩⟩,
        ⟨⟨false,47542521036⟩,⟨false,47613037487⟩⟩, ⟨⟨true,4702664839⟩,⟨true,4693208081⟩⟩,
        ⟨⟨false,478346841⟩,⟨false,479564488⟩⟩, ⟨⟨true,49995107⟩,⟨true,49841382⟩⟩,
        ⟨⟨false,5278318⟩,⟨false,5297723⟩⟩, ⟨⟨true,568625⟩,⟨true,565933⟩⟩,
        ⟨⟨false,61168⟩,⟨false,61819⟩⟩, ⟨⟨true,6952⟩,⟨true,6537⟩⟩,
        ⟨⟨false,582⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6063677881961⟩,⟨false,6065232311881⟩⟩,
        ⟨⟨true,510200703181⟩,⟨true,509726130970⟩⟩,
        ⟨⟨false,47782599779⟩,⟨false,47853238654⟩⟩, ⟨⟨true,4727708550⟩,⟨true,4718224666⟩⟩,
        ⟨⟨false,480996356⟩,⟨false,482218379⟩⟩, ⟨⟨true,50279897⟩,⟨true,50125546⟩⟩,
        ⟨⟨false,5309099⟩,⟨false,5328598⟩⟩, ⟨⟨true,572002⟩,⟨true,569294⟩⟩,
        ⟨⟨false,61526⟩,⟨false,62183⟩⟩, ⟨⟨true,6995⟩,⟨true,6578⟩⟩,
        ⟨⟨false,585⟩,⟨false,975⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6178070207189⟩,⟨false,6179631913576⟩⟩, [
        ⟨⟨false,6154209601564⟩,⟨false,6155788540215⟩⟩,
        ⟨⟨true,507162816069⟩,⟨true,506681805114⟩⟩,
        ⟨⟨false,47548725812⟩,⟨false,47619326135⟩⟩, ⟨⟨true,4702601193⟩,⟨true,4693143163⟩⟩,
        ⟨⟨false,478347523⟩,⟨false,479565228⟩⟩, ⟨⟨true,49995120⟩,⟨true,49841347⟩⟩,
        ⟨⟨false,5278302⟩,⟨false,5297755⟩⟩, ⟨⟨true,568642⟩,⟨true,565902⟩⟩,
        ⟨⟨false,61152⟩,⟨false,61851⟩⟩, ⟨⟨true,6969⟩,⟨true,6506⟩⟩,
        ⟨⟨false,566⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6178070207189⟩,⟨false,6179631913576⟩⟩,
        ⟨⟨true,509517905979⟩,⟨true,509037088597⟩⟩,
        ⟨⟨false,47788804909⟩,⟨false,47859527660⟩⟩, ⟨⟨true,4727644898⟩,⟨true,4718159743⟩⟩,
        ⟨⟨false,480997038⟩,⟨false,482219121⟩⟩, ⟨⟨true,50279910⟩,⟨true,50125511⟩⟩,
        ⟨⟨false,5309083⟩,⟨false,5328630⟩⟩, ⟨⟨true,572019⟩,⟨true,569263⟩⟩,
        ⟨⟨false,61510⟩,⟨false,62215⟩⟩, ⟨⟨true,7012⟩,⟨true,6547⟩⟩,
        ⟨⟨false,569⟩,⟨false,1007⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6255960267493⟩,⟨false,6257530209644⟩⟩, [
        ⟨⟨false,6232081606364⟩,⟨false,6233668863383⟩⟩,
        ⟨⟨true,505524460163⟩,⟨true,505039147035⟩⟩,
        ⟨⟨false,47584663242⟩,⟨false,47655435841⟩⟩, ⟨⟨true,4701782736⟩,⟨true,4692318693⟩⟩,
        ⟨⟨false,478366776⟩,⟨false,479584696⟩⟩, ⟨⟨true,49994678⟩,⟨true,49840853⟩⟩,
        ⟨⟨false,5278292⟩,⟨false,5297793⟩⟩, ⟨⟨true,568658⟩,⟨true,565870⟩⟩,
        ⟨⟨false,61136⟩,⟨false,61883⟩⟩, ⟨⟨true,6985⟩,⟨true,6474⟩⟩,
        ⟨⟨false,550⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6255960267493⟩,⟨false,6257530209644⟩⟩,
        ⟨⟨true,507879138737⟩,⟨true,507394020276⟩⟩,
        ⟨⟨false,47824752023⟩,⟨false,47895647047⟩⟩, ⟨⟨true,4726826206⟩,⟨true,4717335038⟩⟩,
        ⟨⟨false,481016296⟩,⟨false,482238595⟩⟩, ⟨⟨true,50279468⟩,⟨true,50125017⟩⟩,
        ⟨⟨false,5309073⟩,⟨false,5328668⟩⟩, ⟨⟨true,572035⟩,⟨true,569231⟩⟩,
        ⟨⟨false,61494⟩,⟨false,62247⟩⟩, ⟨⟨true,7028⟩,⟨true,6515⟩⟩,
        ⟨⟨false,553⟩,⟨false,1039⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6308556102938⟩,⟨false,6310133838358⟩⟩, [
        ⟨⟨false,6284642438546⟩,⟨false,6286237584677⟩⟩,
        ⟨⟨true,503623035540⟩,⟨true,503134722875⟩⟩,
        ⟨⟨false,47654446331⟩,⟨false,47725424997⟩⟩, ⟨⟨true,4699185555⟩,⟨true,4689710264⟩⟩,
        ⟨⟨false,478464716⟩,⟨false,479683247⟩⟩, ⟨⟨true,49990959⟩,⟨true,49837059⟩⟩,
        ⟨⟨false,5278413⟩,⟨false,5297962⟩⟩, ⟨⟨true,568674⟩,⟨true,565838⟩⟩,
        ⟨⟨false,61120⟩,⟨false,61915⟩⟩, ⟨⟨true,7001⟩,⟨true,6442⟩⟩,
        ⟨⟨false,534⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6308556102938⟩,⟨false,6310133838358⟩⟩,
        ⟨⟨true,505976411369⟩,⟨true,505488295126⟩⟩,
        ⟨⟨false,47894584257⟩,⟨false,47965685344⟩⟩, ⟨⟨true,4724227151⟩,⟨true,4714724726⟩⟩,
        ⟨⟨false,481114311⟩,⟨false,482337221⟩⟩, ⟨⟨true,50275745⟩,⟨true,50121221⟩⟩,
        ⟨⟨false,5309194⟩,⟨false,5328837⟩⟩, ⟨⟨true,572051⟩,⟨true,569199⟩⟩,
        ⟨⟨false,61478⟩,⟨false,62279⟩⟩, ⟨⟨true,7044⟩,⟨true,6483⟩⟩,
        ⟨⟨false,537⟩,⟨false,1071⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6343777359072⟩,⟨false,6345361818965⟩⟩, [
        ⟨⟨false,6319816807337⟩,⟨false,6321418766369⟩⟩,
        ⟨⟨true,501815848725⟩,⟨true,501325422798⟩⟩,
        ⟨⟨false,47747966625⟩,⟨false,47819149000⟩⟩, ⟨⟨true,4694311117⟩,⟨true,4684820566⟩⟩,
        ⟨⟨false,478720549⟩,⟨false,479940166⟩⟩, ⟨⟨true,49977461⟩,⟨true,49823444⟩⟩,
        ⟨⟨false,5279110⟩,⟨false,5298710⟩⟩, ⟨⟨true,568659⟩,⟨true,565775⟩⟩,
        ⟨⟨false,61104⟩,⟨false,61947⟩⟩, ⟨⟨true,7017⟩,⟨true,6410⟩⟩,
        ⟨⟨false,518⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6343777359072⟩,⟨false,6345361818965⟩⟩,
        ⟨⟨true,504166780810⟩,⟨true,503676553343⟩⟩,
        ⟨⟨false,47988232823⟩,⟨false,48059537629⟩⟩, ⟨⟨true,4719345932⟩,⟨true,4709828241⟩⟩,
        ⟨⟨false,481370506⟩,⟨false,482594499⟩⟩, ⟨⟨true,50262228⟩,⟨true,50107589⟩⟩,
        ⟨⟨false,5309891⟩,⟨false,5329585⟩⟩, ⟨⟨true,572036⟩,⟨true,569136⟩⟩,
        ⟨⟨false,61462⟩,⟨false,62311⟩⟩, ⟨⟨true,7060⟩,⟨true,6451⟩⟩,
        ⟨⟨false,521⟩,⟨false,1103⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6367168019672⟩,⟨false,6368757952515⟩⟩, [
        ⟨⟨false,6343155273854⟩,⟨false,6344762778211⟩⟩,
        ⟨⟨true,500260453554⟩,⟨true,499768526968⟩⟩,
        ⟨⟨false,47852072451⟩,⟨false,47923437983⟩⟩, ⟨⟨true,4687312846⟩,⟨true,4677804658⟩⟩,
        ⟨⟨false,479192997⟩,⟨false,480414186⟩⟩, ⟨⟨true,49945454⟩,⟨true,49791262⟩⟩,
        ⟨⟨false,5281268⟩,⟨false,5300925⟩⟩, ⟨⟨true,568535⟩,⟨true,565600⟩⟩,
        ⟨⟨false,61090⟩,⟨false,61981⟩⟩, ⟨⟨true,7033⟩,⟨true,6378⟩⟩,
        ⟨⟨false,502⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6367168019672⟩,⟨false,6368757952515⟩⟩,
        ⟨⟨true,502607877111⟩,⟨true,502116150927⟩⟩,
        ⟨⟨false,48092575521⟩,⟨false,48164063522⟩⟩, ⟨⟨true,4712331602⟩,⟨true,4702796260⟩⟩,
        ⟨⟨false,481844047⟩,⟨false,483069617⟩⟩, ⟨⟨true,50230144⟩,⟨true,50075330⟩⟩,
        ⟨⟨false,5312054⟩,⟨false,5331804⟩⟩, ⟨⟨true,571910⟩,⟨true,568961⟩⟩,
        ⟨⟨false,61448⟩,⟨false,62345⟩⟩, ⟨⟨true,7076⟩,⟨true,6419⟩⟩,
        ⟨⟨false,505⟩,⟨false,1135⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6382573111703⟩,⟨false,6384167317159⟩⟩, [
        ⟨⟨false,6358508476454⟩,⟨false,6360120307960⟩⟩,
        ⟨⟨true,499001857029⟩,⟨true,498508849006⟩⟩,
        ⟨⟨false,47955542095⟩,⟨false,48027063430⟩⟩, ⟨⟨true,4678781932⟩,⟨true,4669255505⟩⟩,
        ⟨⟨false,479898376⟩,⟨false,481121530⟩⟩, ⟨⟨true,49886982⟩,⟨true,49732548⟩⟩,
        ⟨⟨false,5286110⟩,⟨false,5305831⟩⟩, ⟨⟨true,568154⟩,⟨true,565167⟩⟩,
        ⟨⟨false,61100⟩,⟨false,62039⟩⟩, ⟨⟨true,7049⟩,⟨true,6346⟩⟩,
        ⟨⟨false,486⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6382573111703⟩,⟨false,6384167317159⟩⟩,
        ⟨⟨true,501345002336⟩,⟨true,500852196522⟩⟩,
        ⟨⟨false,48196398915⟩,⟨false,48268042805⟩⟩, ⟨⟨true,4703771353⟩,⟨true,4694217749⟩⟩,
        ⟨⟨false,482551868⟩,⟨false,483779401⟩⟩, ⟨⟨true,50171470⟩,⟨true,50016414⟩⟩,
        ⟨⟨false,5316910⟩,⟨false,5336728⟩⟩, ⟨⟨true,571526⟩,⟨true,568527⟩⟩,
        ⟨⟨false,61458⟩,⟨false,62403⟩⟩, ⟨⟨true,7092⟩,⟨true,6387⟩⟩,
        ⟨⟨false,489⟩,⟨false,1167⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6392634786328⟩,⟨false,6394232221919⟩⟩, [
        ⟨⟨false,6368522418103⟩,⟨false,6370137518164⟩⟩,
        ⟨⟨true,498026800369⟩,⟨true,497532999954⟩⟩,
        ⟨⟨false,48050677299⟩,⟨false,48122326408⟩⟩, ⟨⟨true,4669480565⟩,⟨true,4659936596⟩⟩,
        ⟨⟨false,480809649⟩,⟨false,482035013⟩⟩, ⟨⟨true,49797540⟩,⟨true,49642798⟩⟩,
        ⟨⟨false,5294887⟩,⟨false,5314688⟩⟩, ⟨⟨true,567308⟩,⟨true,564271⟩⟩,
        ⟨⟨false,61161⟩,⟨false,62148⟩⟩, ⟨⟨true,7065⟩,⟨true,6314⟩⟩,
        ⟨⟨false,470⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6392634786328⟩,⟨false,6394232221919⟩⟩,
        ⟨⟨true,500365278722⟩,⟨true,499871681855⟩⟩,
        ⟨⟨false,48291991343⟩,⟨false,48363763139⟩⟩, ⟨⟨true,4694425100⟩,⟨true,4684853917⟩⟩,
        ⟨⟨false,483467555⟩,⟨false,484697307⟩⟩, ⟨⟨true,50081594⟩,⟨true,49926230⟩⟩,
        ⟨⟨false,5325731⟩,⟨false,5345628⟩⟩, ⟨⟨true,570677⟩,⟨true,567629⟩⟩,
        ⟨⟨false,61519⟩,⟨false,62513⟩⟩, ⟨⟨true,7108⟩,⟨true,6355⟩⟩,
        ⟨⟨false,473⟩,⟨false,1199⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6399151976626⟩,⟨false,6400751791173⟩⟩, [
        ⟨⟨false,6374998156757⟩,⟨false,6376615661177⟩⟩,
        ⟨⟨true,497296167795⟩,⟨true,496801789203⟩⟩,
        ⟨⟨false,48133238594⟩,⟨false,48204989643⟩⟩, ⟨⟨true,4660136825⟩,⟨true,4650576874⟩⟩,
        ⟨⟨false,481868738⟩,⟨false,483096441⟩⟩, ⟨⟨true,49677325⟩,⟨true,49522222⟩⟩,
        ⟨⟨false,5308534⟩,⟨false,5328425⟩⟩, ⟨⟨true,565773⟩,⟨true,562685⟩⟩,
        ⟨⟨false,61315⟩,⟨false,62350⟩⟩, ⟨⟨true,7069⟩,⟨true,6270⟩⟩,
        ⟨⟨false,454⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6399151976626⟩,⟨false,6400751791173⟩⟩,
        ⟨⟨true,499629954810⟩,⟨true,499135780554⟩⟩,
        ⟨⟨false,48375084395⟩,⟨false,48446958306⟩⟩, ⟨⟨true,4685020991⟩,⟨true,4675433780⟩⟩,
        ⟨⟨false,484533511⟩,⟨false,485765611⟩⟩, ⟨⟨true,49960600⟩,⟨true,49804874⟩⟩,
        ⟨⟨false,5339466⟩,⟨false,5359453⟩⟩, ⟨⟨true,569135⟩,⟨true,566032⟩⟩,
        ⟨⟨false,61673⟩,⟨false,62716⟩⟩, ⟨⟨true,7112⟩,⟨true,6310⟩⟩,
        ⟨⟨false,457⟩,⟨false,1231⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5168674043406⟩,⟨false,5174898643876⟩⟩, [
        ⟨⟨false,5137906376226⟩,⟨false,5144135812581⟩⟩,
        ⟨⟨true,561764262764⟩,⟨true,560654537546⟩⟩,
        ⟨⟨false,61261746976⟩,⟨false,61430635408⟩⟩, ⟨⟨true,6726658220⟩,⟨true,6702896058⟩⟩,
        ⟨⟨false,734358289⟩,⟨false,737548457⟩⟩, ⟨⟨true,80975055⟩,⟨true,80559804⟩⟩,
        ⟨⟨false,8848811⟩,⟨false,8901717⟩⟩, ⟨⟨true,979840⟩,⟨true,973178⟩⟩,
        ⟨⟨false,107148⟩,⟨false,108005⟩⟩, ⟨⟨true,11937⟩,⟨true,11794⟩⟩,
        ⟨⟨false,1280⟩,⟨false,1342⟩⟩, ⟨⟨true,172⟩,⟨true,118⟩⟩], [
        ⟨⟨false,5168674043406⟩,⟨false,5174898643876⟩⟩,
        ⟨⟨true,565132822380⟩,⟨true,564020978495⟩⟩,
        ⟨⟨false,61630571566⟩,⟨false,61799986103⟩⟩, ⟨⟨true,6767209345⟩,⟨true,6743356790⟩⟩,
        ⟨⟨false,738802601⟩,⟨false,742006336⟩⟩, ⟨⟨true,81465742⟩,⟨true,81048597⟩⟩,
        ⟨⟨false,8902631⟩,⟨false,8955802⟩⟩, ⟨⟨true,985808⟩,⟨true,979113⟩⟩,
        ⟨⟨false,107801⟩,⟨false,108664⟩⟩, ⟨⟨true,12010⟩,⟨true,11867⟩⟩,
        ⟨⟨false,1288⟩,⟨false,1350⟩⟩, ⟨⟨true,173⟩,⟨true,119⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8448903693475⟩,⟨false,8458591069554⟩⟩, [
        ⟨⟨false,8403290386410⟩,⟨false,8412988709507⟩⟩,
        ⟨⟨true,872847869930⟩,⟨true,871148989019⟩⟩,
        ⟨⟨false,90838618393⟩,⟨false,91088736767⟩⟩, ⟨⟨true,9559253465⟩,⟨true,9525304472⟩⟩,
        ⟨⟨false,1004160596⟩,⟨false,1008561186⟩⟩, ⟨⟨true,106949525⟩,⟨true,106395310⟩⟩,
        ⟨⟨false,11326906⟩,⟨false,11395415⟩⟩, ⟨⟨true,1219661⟩,⟨true,1211252⟩⟩,
        ⟨⟨false,130042⟩,⟨false,131120⟩⟩, ⟨⟨true,14189⟩,⟨true,13979⟩⟩,
        ⟨⟨false,1468⟩,⟨false,1582⟩⟩, ⟨⟨true,218⟩,⟨true,113⟩⟩], [
        ⟨⟨false,8448903693475⟩,⟨false,8458591069554⟩⟩,
        ⟨⟨true,877633740115⟩,⟨true,875932103462⟩⟩,
        ⟨⟨false,91342867984⟩,⟨false,91593691860⟩⟩, ⟨⟨true,9612801317⟩,⟨true,9578733229⟩⟩,
        ⟨⟨false,1009848799⟩,⟨false,1014266826⟩⟩, ⟨⟨true,107560204⟩,⟨true,107003615⟩⟩,
        ⟨⟨false,11392224⟩,⟨false,11461063⟩⟩, ⟨⟨true,1226746⟩,⟨true,1218294⟩⟩,
        ⟨⟨false,130804⟩,⟨false,131888⟩⟩, ⟨⟨true,14274⟩,⟨true,14063⟩⟩,
        ⟨⟨false,1476⟩,⟨false,1592⟩⟩, ⟨⟨true,219⟩,⟨true,114⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10513107342678⟩,⟨false,10524667109100⟩⟩, [
        ⟨⟨false,10460709617769⟩,⟨false,10472285120275⟩⟩,
        ⟨⟨true,1039745073438⟩,⟨true,1037739341552⟩⟩,
        ⟨⟨false,104361292980⟩,⟨false,104649139606⟩⟩,
        ⟨⟨true,10663770471⟩,⟨true,10625687567⟩⟩, ⟨⟨false,1093918732⟩,⟨false,1098745031⟩⟩,
        ⟨⟨true,114330607⟩,⟨true,113734179⟩⟩, ⟨⟨false,11928319⟩,⟨false,12000942⟩⟩,
        ⟨⟨true,1269464⟩,⟨true,1260634⟩⟩, ⟨⟨false,134087⟩,⟨false,135247⟩⟩,
        ⟨⟨true,14553⟩,⟨true,14288⟩⟩, ⟨⟨false,1469⟩,⟨false,1635⟩⟩, ⟨⟨true,250⟩,⟨true,97⟩⟩], [
        ⟨⟨false,10513107342678⟩,⟨false,10524667109100⟩⟩,
        ⟨⟨true,1045083160663⟩,⟨true,1043074529412⟩⟩,
        ⟨⟨false,104910575465⟩,⟨false,105199183631⟩⟩,
        ⟨⟨true,10721008643⟩,⟨true,10682798371⟩⟩, ⟨⟨false,1099908688⟩,⟨false,1104753413⟩⟩,
        ⟨⟨true,114966179⟩,⟨true,114367270⟩⟩, ⟨⟨false,11995680⟩,⟨false,12068639⟩⟩,
        ⟨⟨true,1276717⟩,⟨true,1267846⟩⟩, ⟨⟨false,134863⟩,⟨false,136025⟩⟩,
        ⟨⟨true,14641⟩,⟨true,14372⟩⟩, ⟨⟨false,1479⟩,⟨false,1645⟩⟩, ⟨⟨true,251⟩,⟨true,98⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11801131529772⟩,⟨false,11813668354611⟩⟩, [
        ⟨⟨false,11745849136599⟩,⟨false,11758404785792⟩⟩,
        ⟨⟨true,1125714869362⟩,⟨true,1123551888477⟩⟩,
        ⟨⟨false,110112573168⟩,⟨false,110417262468⟩⟩,
        ⟨⟨true,11052200557⟩,⟨true,11012550408⟩⟩, ⟨⟨false,1120033599⟩,⟨false,1124995743⟩⟩,
        ⟨⟨true,116110841⟩,⟨true,115503098⟩⟩, ⟨⟨false,12048525⟩,⟨false,12122090⟩⟩,
        ⟨⟨true,1277752⟩,⟨true,1268810⟩⟩, ⟨⟨false,134625⟩,⟨false,135836⟩⟩,
        ⟨⟨true,14616⟩,⟨true,14302⟩⟩, ⟨⟨false,1453⟩,⟨false,1667⟩⟩, ⟨⟨true,282⟩,⟨true,81⟩⟩], [
        ⟨⟨false,11801131529772⟩,⟨false,11813668354611⟩⟩,
        ⟨⟨true,1131247006646⟩,⟨true,1129081116076⟩⟩,
        ⟨⟨false,110674954231⟩,⟨false,110980420830⟩⟩,
        ⟨⟨true,11110328098⟩,⟨true,11070548472⟩⟩, ⟨⟨false,1126083857⟩,⟨false,1131064638⟩⟩,
        ⟨⟨true,116750545⟩,⟨true,116140301⟩⟩, ⟨⟨false,12116167⟩,⟨false,12190069⟩⟩,
        ⟨⟨true,1285024⟩,⟨true,1276042⟩⟩, ⟨⟨false,135401⟩,⟨false,136616⟩⟩,
        ⟨⟨true,14704⟩,⟨true,14386⟩⟩, ⟨⟨false,1463⟩,⟨false,1677⟩⟩, ⟨⟨true,283⟩,⟨true,82⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12598058784598⟩,⟨false,12611081843191⟩⟩, [
        ⟨⟨false,12541669794175⟩,⟨false,12554713391391⟩⟩,
        ⟨⟨true,1167570274586⟩,⟨true,1165327888261⟩⟩,
        ⟨⟨false,112318922364⟩,⟨false,112630734577⟩⟩,
        ⟨⟨true,11169952079⟩,⟨true,11129763137⟩⟩, ⟨⟨false,1126295858⟩,⟨false,1131295640⟩⟩,
        ⟨⟨true,116449750⟩,⟨true,115839468⟩⟩, ⟨⟨false,12066672⟩,⟨false,12140433⟩⟩,
        ⟨⟨true,1278772⟩,⟨true,1269772⟩⟩, ⟨⟨false,134654⟩,⟨false,135915⟩⟩,
        ⟨⟨true,14648⟩,⟨true,14286⟩⟩, ⟨⟨false,1437⟩,⟨false,1699⟩⟩, ⟨⟨true,314⟩,⟨true,65⟩⟩], [
        ⟨⟨false,12598058784598⟩,⟨false,12611081843191⟩⟩,
        ⟨⟨true,1173161189911⟩,⟨true,1170915904152⟩⟩,
        ⟨⟨false,112884444288⟩,⟨false,113197037698⟩⟩,
        ⟨⟨true,11228248788⟩,⟨true,11187929919⟩⟩, ⟨⟨false,1132355223⟩,⟨false,1137373687⟩⟩,
        ⟨⟨true,117089952⟩,⟨true,116477167⟩⟩, ⟨⟨false,12134340⟩,⟨false,12208436⟩⟩,
        ⟨⟨true,1286045⟩,⟨true,1277006⟩⟩, ⟨⟨false,135430⟩,⟨false,136695⟩⟩,
        ⟨⟨true,14736⟩,⟨true,14370⟩⟩, ⟨⟨false,1447⟩,⟨false,1709⟩⟩, ⟨⟨true,315⟩,⟨true,66⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13086977345413⟩,⟨false,13100226171370⟩⟩, [
        ⟨⟨false,13030227726484⟩,⟨false,13043497906059⟩⟩,
        ⟨⟨true,1186241063748⟩,⟨true,1183958909263⟩⟩,
        ⟨⟨false,113037695815⟩,⟨false,113352291380⟩⟩,
        ⟨⟨true,11198147360⟩,⟨true,11157799211⟩⟩, ⟨⟨false,1127400703⟩,⟨false,1132408862⟩⟩,
        ⟨⟨true,116494140⟩,⟨true,115883408⟩⟩, ⟨⟨false,12068414⟩,⟨false,12142238⟩⟩,
        ⟨⟨true,1278868⟩,⟨true,1269818⟩⟩, ⟨⟨false,134638⟩,⟨false,135947⟩⟩,
        ⟨⟨true,14680⟩,⟨true,14270⟩⟩, ⟨⟨false,1421⟩,⟨false,1731⟩⟩, ⟨⟨true,346⟩,⟨true,49⟩⟩], [
        ⟨⟨false,13086977345413⟩,⟨false,13100226171370⟩⟩,
        ⟨⟨true,1191846039385⟩,⟨true,1189560991482⟩⟩,
        ⟨⟨false,113603772069⟩,⟨false,113919149644⟩⟩,
        ⟨⟨true,11256466200⟩,⟨true,11215988046⟩⟩, ⟨⟨false,1133460954⟩,⟨false,1138487797⟩⟩,
        ⟨⟨true,117134379⟩,⟨true,116521143⟩⟩, ⟨⟨false,12136083⟩,⟨false,12210243⟩⟩,
        ⟨⟨true,1286141⟩,⟨true,1277052⟩⟩, ⟨⟨false,135414⟩,⟨false,136727⟩⟩,
        ⟨⟨true,14768⟩,⟨true,14354⟩⟩, ⟨⟨false,1431⟩,⟨false,1741⟩⟩, ⟨⟨true,347⟩,⟨true,50⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13384402401305⟩,⟨false,13397744461401⟩⟩, [
        ⟨⟨false,13327566361532⟩,⟨false,13340930083585⟩⟩,
        ⟨⟨true,1193306415096⟩,⟨true,1191004264107⟩⟩,
        ⟨⟨false,113209729775⟩,⟨false,113525268642⟩⟩,
        ⟨⟨true,11202496999⟩,⟨true,11162113225⟩⟩, ⟨⟨false,1127511382⟩,⟨false,1132520807⟩⟩,
        ⟨⟨true,116497097⟩,⟨true,115886283⟩⟩, ⟨⟨false,12068468⟩,⟨false,12142340⟩⟩,
        ⟨⟨true,1278900⟩,⟨true,1269802⟩⟩, ⟨⟨false,134622⟩,⟨false,135979⟩⟩,
        ⟨⟨true,14712⟩,⟨true,14254⟩⟩, ⟨⟨false,1405⟩,⟨false,1763⟩⟩, ⟨⟨true,378⟩,⟨true,33⟩⟩], [
        ⟨⟨false,13384402401305⟩,⟨false,13397744461401⟩⟩,
        ⟨⟨true,1198913556281⟩,⟨true,1196608513308⟩⟩,
        ⟨⟨false,113775861631⟩,⟨false,114092182633⟩⟩,
        ⟨⟨true,11260817300⟩,⟨true,11220303515⟩⟩, ⟨⟨false,1133571671⟩,⟨false,1138599778⟩⟩,
        ⟨⟨true,117137336⟩,⟨true,116524018⟩⟩, ⟨⟨false,12136137⟩,⟨false,12210345⟩⟩,
        ⟨⟨true,1286173⟩,⟨true,1277036⟩⟩, ⟨⟨false,135398⟩,⟨false,136759⟩⟩,
        ⟨⟨true,14800⟩,⟨true,14338⟩⟩, ⟨⟨false,1415⟩,⟨false,1773⟩⟩, ⟨⟨true,379⟩,⟨true,34⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13563810382906⟩,⟨false,13577182088760⟩⟩, [
        ⟨⟨false,13506965153188⟩,⟨false,13520358584514⟩⟩,
        ⟨⟨true,1194962618384⟩,⟨true,1192650176394⟩⟩,
        ⟨⟨false,113227937857⟩,⟨false,113543691917⟩⟩,
        ⟨⟨true,11202722640⟩,⟨true,11162334928⟩⟩, ⟨⟨false,1127514217⟩,⟨false,1132523747⟩⟩,
        ⟨⟨true,116497163⟩,⟨true,115886301⟩⟩, ⟨⟨false,12068452⟩,⟨false,12142372⟩⟩,
        ⟨⟨true,1278932⟩,⟨true,1269786⟩⟩, ⟨⟨false,134606⟩,⟨false,136011⟩⟩,
        ⟨⟨true,14744⟩,⟨true,14238⟩⟩, ⟨⟨false,1389⟩,⟨false,1795⟩⟩, ⟨⟨true,410⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13563810382906⟩,⟨false,13577182088760⟩⟩,
        ⟨⟨true,1200569871413⟩,⟨true,1198254537428⟩⟩,
        ⟨⟨false,113794071149⟩,⟨false,114110607358⟩⟩,
        ⟨⟨true,11261042959⟩,⟨true,11220525237⟩⟩, ⟨⟨false,1133574506⟩,⟨false,1138602718⟩⟩,
        ⟨⟨true,117137402⟩,⟨true,116524036⟩⟩, ⟨⟨false,12136121⟩,⟨false,12210377⟩⟩,
        ⟨⟨true,1286205⟩,⟨true,1277020⟩⟩, ⟨⟨false,135382⟩,⟨false,136791⟩⟩,
        ⟨⟨true,14832⟩,⟨true,14322⟩⟩, ⟨⟨false,1399⟩,⟨false,1805⟩⟩, ⟨⟨true,411⟩,⟨true,18⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13671110204726⟩,⟨false,13684498641323⟩⟩, [
        ⟨⟨false,13614262454593⟩,⟨false,13627672642489⟩⟩,
        ⟨⟨true,1194386225395⟩,⟨true,1192067824319⟩⟩,
        ⟨⟨false,113232916735⟩,⟨false,113548742832⟩⟩,
        ⟨⟨true,11202674257⟩,⟨true,11162285522⟩⟩, ⟨⟨false,1127514703⟩,⟨false,1132524292⟩⟩,
        ⟨⟨true,116497178⟩,⟨true,115886268⟩⟩, ⟨⟨false,12068436⟩,⟨false,12142404⟩⟩,
        ⟨⟨true,1278949⟩,⟨true,1269755⟩⟩, ⟨⟨false,134590⟩,⟨false,136043⟩⟩,
        ⟨⟨true,14761⟩,⟨true,14207⟩⟩, ⟨⟨false,1373⟩,⟨false,1827⟩⟩, ⟨⟨true,427⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13671110204726⟩,⟨false,13684498641323⟩⟩,
        ⟨⟨true,1199993453869⟩,⟨true,1197672161020⟩⟩,
        ⟨⟨false,113799050283⟩,⟨false,114115658531⟩⟩,
        ⟨⟨true,11260994573⟩,⟨true,11220475828⟩⟩, ⟨⟨false,1133574992⟩,⟨false,1138603263⟩⟩,
        ⟨⟨true,117137417⟩,⟨true,116524003⟩⟩, ⟨⟨false,12136105⟩,⟨false,12210409⟩⟩,
        ⟨⟨true,1286222⟩,⟨true,1276989⟩⟩, ⟨⟨false,135366⟩,⟨false,136823⟩⟩,
        ⟨⟨true,14849⟩,⟨true,14291⟩⟩, ⟨⟨false,1383⟩,⟨false,1837⟩⟩, ⟨⟨true,428⟩,⟨false,13⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13734737440491⟩,⟨false,13748145865534⟩⟩, [
        ⟨⟨false,13677876262544⟩,⟨false,13691306506694⟩⟩,
        ⟨⟨true,1193110631771⟩,⟨true,1190788248119⟩⟩,
        ⟨⟨false,113259626753⟩,⟨false,113575601889⟩⟩,
        ⟨⟨true,11202092559⟩,⟨true,11161698990⟩⟩, ⟨⟨false,1127527801⟩,⟨false,1132537569⟩⟩,
        ⟨⟨true,116496896⟩,⟨true,115885936⟩⟩, ⟨⟨false,12068422⟩,⟨false,12142438⟩⟩,
        ⟨⟨true,1278965⟩,⟨true,1269723⟩⟩, ⟨⟨false,134574⟩,⟨false,136075⟩⟩,
        ⟨⟨true,14777⟩,⟨true,14175⟩⟩, ⟨⟨false,1357⟩,⟨false,1859⟩⟩, ⟨⟨true,443⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13734737440491⟩,⟨false,13748145865534⟩⟩,
        ⟨⟨true,1198717567763⟩,⟨true,1196392293112⟩⟩,
        ⟨⟨false,113825766894⟩,⟨false,114142524181⟩⟩,
        ⟨⟨true,11260412722⟩,⟨true,11219889143⟩⟩, ⟨⟨false,1133588095⟩,⟨false,1138616545⟩⟩,
        ⟨⟨true,117137135⟩,⟨true,116523671⟩⟩, ⟨⟨false,12136091⟩,⟨false,12210443⟩⟩,
        ⟨⟨true,1286238⟩,⟨true,1276957⟩⟩, ⟨⟨false,135350⟩,⟨false,136855⟩⟩,
        ⟨⟨true,14865⟩,⟨true,14259⟩⟩, ⟨⟨false,1367⟩,⟨false,1869⟩⟩, ⟨⟨true,444⟩,⟨false,45⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13772149303423⟩,⟨false,13785575568040⟩⟩, [
        ⟨⟨false,13715265050493⟩,⟨false,13728713203707⟩⟩,
        ⟨⟨true,1191809083851⟩,⟨true,1189483921668⟩⟩,
        ⟨⟨false,113305604408⟩,⟨false,113621755198⟩⟩,
        ⟨⟨true,11200444797⟩,⟨true,11160042310⟩⟩, ⟨⟨false,1127587654⟩,⟨false,1132597886⟩⟩,
        ⟨⟨true,116494715⟩,⟨true,115883689⟩⟩, ⟨⟨false,12068479⟩,⟨false,12142543⟩⟩,
        ⟨⟨true,1278981⟩,⟨true,1269691⟩⟩, ⟨⟨false,134558⟩,⟨false,136107⟩⟩,
        ⟨⟨true,14793⟩,⟨true,14143⟩⟩, ⟨⟨false,1341⟩,⟨false,1891⟩⟩, ⟨⟨true,459⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13772149303423⟩,⟨false,13785575568040⟩⟩,
        ⟨⟨true,1197415192940⟩,⟨true,1195087140794⟩⟩,
        ⟨⟨false,113871774599⟩,⟨false,114188707546⟩⟩,
        ⟨⟨true,11258763853⟩,⟨true,11218231353⟩⟩, ⟨⟨false,1133647989⟩,⟨false,1138676905⟩⟩,
        ⟨⟨true,117134953⟩,⟨true,116521422⟩⟩, ⟨⟨false,12136148⟩,⟨false,12210548⟩⟩,
        ⟨⟨true,1286254⟩,⟨true,1276925⟩⟩, ⟨⟨false,135334⟩,⟨false,136887⟩⟩,
        ⟨⟨true,14881⟩,⟨true,14227⟩⟩, ⟨⟨false,1351⟩,⟨false,1901⟩⟩, ⟨⟨true,460⟩,⟨false,77⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13793961421244⟩,⟨false,13807401733037⟩⟩, [
        ⟨⟨false,13737050036157⟩,⟨false,13750512290944⟩⟩,
        ⟨⟨true,1190727493443⟩,⟨true,1188400350548⟩⟩,
        ⟨⟨false,113359694945⟩,⟨false,113676015217⟩⟩,
        ⟨⟨true,11197719888⟩,⟨true,11157305460⟩⟩, ⟨⟨false,1127725899⟩,⟨false,1132736941⟩⟩,
        ⟨⟨true,116487674⟩,⟨true,115876551⟩⟩, ⟨⟨false,12068818⟩,⟨false,12142933⟩⟩,
        ⟨⟨true,1278987⟩,⟨true,1269649⟩⟩, ⟨⟨false,134542⟩,⟨false,136139⟩⟩,
        ⟨⟨true,14809⟩,⟨true,14111⟩⟩, ⟨⟨false,1325⟩,⟨false,1923⟩⟩, ⟨⟨true,475⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13793961421244⟩,⟨false,13807401733037⟩⟩,
        ⟨⟨true,1196332235761⟩,⟨true,1194002203802⟩⟩,
        ⟨⟨false,113925934485⟩,⟨false,114243036953⟩⟩,
        ⟨⟨true,11256035399⟩,⟨true,11215490955⟩⟩, ⟨⟨false,1133786416⟩,⟨false,1138816144⟩⟩,
        ⟨⟨true,117127901⟩,⟨true,116514275⟩⟩, ⟨⟨false,12136488⟩,⟨false,12210938⟩⟩,
        ⟨⟨true,1286260⟩,⟨true,1276883⟩⟩, ⟨⟨false,135318⟩,⟨false,136919⟩⟩,
        ⟨⟨true,14897⟩,⟨true,14195⟩⟩, ⟨⟨false,1335⟩,⟨false,1933⟩⟩, ⟨⟨true,476⟩,⟨false,109⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13806571231627⟩,⟨false,13820021828581⟩⟩, [
        ⟨⟨false,13749633423793⟩,⟨false,13763105999699⟩⟩,
        ⟨⟨true,1189915079567⟩,⟨true,1187586497337⟩⟩,
        ⟨⟨false,113412373878⟩,⟨false,113728842867⟩⟩,
        ⟨⟨true,11194289064⟩,⟨true,11153861355⟩⟩, ⟨⟨false,1127950300⟩,⟨false,1132962472⟩⟩,
        ⟨⟨true,116472953⟩,⟨true,115861699⟩⟩, ⟨⟨false,12069767⟩,⟨false,12143936⟩⟩,
        ⟨⟨true,1278946⟩,⟨true,1269560⟩⟩, ⟨⟨false,134526⟩,⟨false,136171⟩⟩,
        ⟨⟨true,14825⟩,⟨true,14079⟩⟩, ⟨⟨false,1309⟩,⟨false,1955⟩⟩, ⟨⟨true,491⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13806571231627⟩,⟨false,13820021828581⟩⟩,
        ⟨⟨true,1195518101007⟩,⟨true,1193186630315⟩⟩,
        ⟨⟨false,113978725978⟩,⟨false,114295977247⟩⟩,
        ⟨⟨true,11252597182⟩,⟨true,11212039444⟩⟩, ⟨⟨false,1134011306⟩,⟨false,1139042164⟩⟩,
        ⟨⟨true,117113149⟩,⟨true,116499389⟩⟩, ⟨⟨false,12137438⟩,⟨false,12211944⟩⟩,
        ⟨⟨true,1286219⟩,⟨true,1276794⟩⟩, ⟨⟨false,135302⟩,⟨false,136951⟩⟩,
        ⟨⟨true,14913⟩,⟨true,14163⟩⟩, ⟨⟨false,1319⟩,⟨false,1965⟩⟩, ⟨⟨true,492⟩,⟨false,141⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13813799620296⟩,⟨false,13827257386109⟩⟩, [
        ⟨⟨false,13756838868569⟩,⟨false,13770318633577⟩⟩,
        ⟨⟨true,1189341867720⟩,⟨true,1187012243311⟩⟩,
        ⟨⟨false,113458106311⟩,⟨false,113774698287⟩⟩,
        ⟨⟨true,11190629817⟩,⟨true,11150188913⟩⟩, ⟨⟨false,1128243933⟩,⟨false,1133257458⟩⟩,
        ⟨⟨true,116449341⟩,⟨true,115837916⟩⟩, ⟨⟨false,12071650⟩,⟨false,12145882⟩⟩,
        ⟨⟨true,1278815⟩,⟨true,1269381⟩⟩, ⟨⟨false,134513⟩,⟨false,136206⟩⟩,
        ⟨⟨true,14841⟩,⟨true,14047⟩⟩, ⟨⟨false,1293⟩,⟨false,1987⟩⟩, ⟨⟨true,507⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13813799620296⟩,⟨false,13827257386109⟩⟩,
        ⟨⟨true,1194943053256⟩,⟨true,1192610540421⟩⟩,
        ⟨⟨false,114024605735⟩,⟨false,114341980131⟩⟩,
        ⟨⟨true,11248926078⟩,⟨true,11208355121⟩⟩, ⟨⟨false,1134305900⟩,⟨false,1139338107⟩⟩,
        ⟨⟨true,117089462⟩,⟨true,116475528⟩⟩, ⟨⟨false,12139327⟩,⟨false,12213893⟩⟩,
        ⟨⟨true,1286088⟩,⟨true,1276615⟩⟩, ⟨⟨false,135289⟩,⟨false,136986⟩⟩,
        ⟨⟨true,14929⟩,⟨true,14131⟩⟩, ⟨⟨false,1303⟩,⟨false,1997⟩⟩, ⟨⟨true,508⟩,⟨false,173⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13817908246720⟩,⟨false,13831370829328⟩⟩, [
        ⟨⟨false,13760929077156⟩,⟨false,13774413668125⟩⟩,
        ⟨⟨true,1188954857475⟩,⟨true,1186624492611⟩⟩,
        ⟨⟨false,113494800659⟩,⟨false,113811490448⟩⟩,
        ⟨⟨true,11187143495⟩,⟨true,11146690436⟩⟩, ⟨⟨false,1128575850⟩,⟨false,1133590825⟩⟩,
        ⟨⟨true,116417695⟩,⟨true,115806064⟩⟩, ⟨⟨false,12074656⟩,⟨false,12148953⟩⟩,
        ⟨⟨true,1278550⟩,⟨true,1269066⟩⟩, ⟨⟨false,134517⟩,⟨false,136259⟩⟩,
        ⟨⟨true,14857⟩,⟨true,14015⟩⟩, ⟨⟨false,1277⟩,⟨false,2019⟩⟩, ⟨⟨true,523⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13817908246720⟩,⟨false,13831370829328⟩⟩,
        ⟨⟨true,1194554293073⟩,⟨true,1192221039317⟩⟩,
        ⟨⟨false,114061466698⟩,⟨false,114378939081⟩⟩,
        ⟨⟨true,11245423860⟩,⟨true,11204840720⟩⟩, ⟨⟨false,1134639334⟩,⟨false,1139672999⟩⟩,
        ⟨⟨true,117057672⟩,⟨true,116443530⟩⟩, ⟨⟨false,12142344⟩,⟨false,12216978⟩⟩,
        ⟨⟨true,1285821⟩,⟨true,1276298⟩⟩, ⟨⟨false,135294⟩,⟨false,137039⟩⟩,
        ⟨⟨true,14945⟩,⟨true,14099⟩⟩, ⟨⟨false,1287⟩,⟨false,2029⟩⟩, ⟨⟨true,524⟩,⟨false,205⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13820223902650⟩,⟨false,13833689628625⟩⟩, [
        ⟨⟨false,13763230784507⟩,⟨false,13776718521144⟩⟩,
        ⟨⟨true,1188702222006⟩,⟨true,1186371342300⟩⟩,
        ⟨⟨false,113522573088⟩,⟨false,113839338486⟩⟩,
        ⟨⟨true,11184085727⟩,⟨true,11143622117⟩⟩, ⟨⟨false,1128913024⟩,⟨false,1133929445⟩⟩,
        ⟨⟨true,116380476⟩,⟨true,115768616⟩⟩, ⟨⟨false,12078751⟩,⟨false,12153121⟩⟩,
        ⟨⟨true,1278118⟩,⟨true,1268583⟩⟩, ⟨⟨false,134542⟩,⟨false,136333⟩⟩,
        ⟨⟨true,14873⟩,⟨true,13983⟩⟩, ⟨⟨false,1261⟩,⟨false,2051⟩⟩, ⟨⟨true,539⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13820223902650⟩,⟨false,13833689628625⟩⟩,
        ⟨⟨true,1194300121814⟩,⟨true,1191966352407⟩⟩,
        ⟨⟨false,114089408490⟩,⟨false,114406956687⟩⟩,
        ⟨⟨true,11242347388⟩,⟨true,11201753657⟩⟩, ⟨⟨false,1134978577⟩,⟨false,1140013691⟩⟩,
        ⟨⟨true,117020224⟩,⟨true,116405852⟩⟩, ⟨⟨false,12146465⟩,⟨false,12221171⟩⟩,
        ⟨⟨true,1285386⟩,⟨true,1275812⟩⟩, ⟨⟨false,135320⟩,⟨false,137114⟩⟩,
        ⟨⟨true,14961⟩,⟨true,14067⟩⟩, ⟨⟨false,1271⟩,⟨false,2061⟩⟩, ⟨⟨true,540⟩,⟨false,237⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,471219269047⟩,⟨false,481036337152⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,471219269047⟩,⟨false,481036337152⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z80B0
