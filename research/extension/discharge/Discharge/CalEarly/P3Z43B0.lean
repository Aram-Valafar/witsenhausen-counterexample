import Discharge.CalEarly.P3Z43D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z43B0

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

private def midA : Iv := ⟨⟨false,22509662442168⟩,⟨false,22511700141032⟩⟩
private def halfA : Iv := ⟨⟨false,4009664651339⟩,⟨false,4009727811615⟩⟩
private def midB : Iv := ⟨⟨false,30645691160961⟩,⟨false,30646741590531⟩⟩
private def halfB : Iv := ⟨⟨false,4125313637885⟩,⟨false,4126364067455⟩⟩
private def midDiff : Iv := ⟨⟨true,8136028718796⟩,⟨true,8135041449497⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136181120579⟩,⟨true,4136128674957⟩⟩,
    ⟨⟨false,131968785358⟩,⟨false,131969707197⟩⟩, ⟨⟨false,1171939458⟩,⟨false,1172030269⟩⟩,
    ⟨⟨true,13622854⟩,⟨true,13622729⟩⟩, ⟨⟨true,1040372⟩,⟨true,1040280⟩⟩,
    ⟨⟨false,10957⟩,⟨false,10961⟩⟩, ⟨⟨false,1345⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136127708903⟩,⟨false,4136182122542⟩⟩,
    ⟨⟨false,131170203664⟩,⟨false,131206198576⟩⟩, ⟨⟨false,1443777372⟩,⟨false,1444445121⟩⟩,
    ⟨⟨true,12202800⟩,⟨true,12190388⟩⟩, ⟨⟨true,1284641⟩,⟨true,1283392⟩⟩,
    ⟨⟨false,5292⟩,⟨false,5314⟩⟩, ⟨⟨false,1954⟩,⟨false,1962⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1794957970030⟩,⟨false,1795546276379⟩⟩, [
        ⟨⟨false,1783704096644⟩,⟨false,1784297727607⟩⟩,
        ⟨⟨true,199985185635⟩,⟨true,199826710016⟩⟩,
        ⟨⟨false,22417214307⟩,⟨false,22445539027⟩⟩, ⟨⟨true,2522662062⟩,⟨true,2518269461⟩⟩,
        ⟨⟨false,283275709⟩,⟨false,283908994⟩⟩, ⟨⟨true,31995116⟩,⟨true,31907754⟩⟩,
        ⟨⟨false,3598768⟩,⟨false,3610494⟩⟩, ⟨⟨true,407973⟩,⟨true,406405⟩⟩,
        ⟨⟨false,45940⟩,⟨false,46169⟩⟩, ⟨⟨true,5253⟩,⟨true,5182⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1794957970030⟩,⟨false,1795546276379⟩⟩,
        ⟨⟨true,201249425568⟩,⟨true,201090939882⟩⟩,
        ⟨⟨false,22559426455⟩,⟨false,22587822167⟩⟩, ⟨⟨true,2538696794⟩,⟨true,2534288159⟩⟩,
        ⟨⟨false,285082430⟩,⟨false,285718444⟩⟩, ⟨⟨true,32199577⟩,⟨true,32111791⟩⟩,
        ⟨⟨false,3621840⟩,⟨false,3633627⟩⟩, ⟨⟨true,410593⟩,⟨true,409019⟩⟩,
        ⟨⟨false,46237⟩,⟨false,46469⟩⟩, ⟨⟨true,5286⟩,⟨true,5213⟩⟩,
        ⟨⟨false,571⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3105041047071⟩,⟨false,3106009043770⟩⟩, [
        ⟨⟨false,3087555663027⟩,⟨false,3088532871603⟩⟩,
        ⟨⟨true,327232249486⟩,⟨true,326969200813⟩⟩,
        ⟨⟨false,34837997003⟩,⟨false,34883265286⟩⟩, ⟨⟨true,3740606216⟩,⟨true,3733880535⟩⟩,
        ⟨⟨false,402459687⟩,⟨false,403389529⟩⟩, ⟨⟨true,43737046⟩,⟨true,43613709⟩⟩,
        ⟨⟨false,4750481⟩,⟨false,4766465⟩⟩, ⟨⟨true,521985⟩,⟨true,519899⟩⟩,
        ⟨⟨false,57126⟩,⟨false,57452⟩⟩, ⟨⟨true,6393⟩,⟨true,6264⟩⟩,
        ⟨⟨false,650⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3105041047071⟩,⟨false,3106009043770⟩⟩,
        ⟨⟨true,329106325167⟩,⟨true,328843307815⟩⟩,
        ⟨⟨false,35040004721⟩,⟨false,35085373969⟩⟩, ⟨⟨true,3762520340⟩,⟨true,3755772257⟩⟩,
        ⟨⟨false,404844252⟩,⟨false,405777790⟩⟩, ⟨⟨true,43998586⟩,⟨true,43874697⟩⟩,
        ⟨⟨false,4779175⟩,⟨false,4795235⟩⟩, ⟨⟨true,525163⟩,⟨true,523068⟩⟩,
        ⟨⟨false,57477⟩,⟨false,57804⟩⟩, ⟨⟨true,6430⟩,⟨true,6302⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4053319799736⟩,⟨false,4054526701107⟩⟩, [
        ⟨⟨false,4032567218632⟩,⟨false,4033785991082⟩⟩,
        ⟨⟨true,405668246242⟩,⟨true,405336509642⟩⟩,
        ⟨⟨false,41353422289⟩,⟨false,41408564602⟩⟩, ⟨⟨true,4284843399⟩,⟨true,4276937742⟩⟩,
        ⟨⟨false,447835583⟩,⟨false,448894711⟩⟩, ⟨⟨true,47551207⟩,⟨true,47414372⟩⟩,
        ⟨⟨false,5069568⟩,⟨false,5086941⟩⟩, ⟨⟨true,548987⟩,⟨true,546736⟩⟩,
        ⟨⟨false,59366⟩,⟨false,59753⟩⟩, ⟨⟨true,6610⟩,⟨true,6431⟩⟩,
        ⟨⟨false,641⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4053319799736⟩,⟨false,4054526701107⟩⟩,
        ⟨⟨true,407814600821⟩,⟨true,407482937663⟩⟩,
        ⟨⟨false,41578184333⟩,⟨false,41633439499⟩⟩, ⟨⟨true,4308665755⟩,⟨true,4300735378⟩⟩,
        ⟨⟨false,450380167⟩,⟨false,451443304⟩⟩, ⟨⟨true,47826249⟩,⟨true,47688829⟩⟩,
        ⟨⟨false,5099396⟩,⟨false,5116852⟩⟩, ⟨⟨true,552261⟩,⟨true,550003⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60113⟩⟩, ⟨⟨true,6647⟩,⟨true,6470⟩⟩,
        ⟨⟨false,649⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4734035601827⟩,⟨false,4735388241284⟩⟩, [
        ⟨⟨false,4711690119119⟩,⟨false,4713056332441⟩⟩,
        ⟨⟨true,452078636631⟩,⟨true,451701858716⟩⟩,
        ⟨⟨false,44530957886⟩,⟨false,44591666430⟩⟩, ⟨⟨true,4503981444⟩,⟨true,4495516589⟩⟩,
        ⟨⟨false,462926270⟩,⟨false,464036603⟩⟩, ⟨⟨true,48601233⟩,⟨true,48459922⟩⟩,
        ⟨⟨false,5142242⟩,⟨false,5160024⟩⟩, ⟨⟨true,554110⟩,⟨true,551785⟩⟩,
        ⟨⟨false,59696⟩,⟨false,60135⟩⟩, ⟨⟨true,6659⟩,⟨true,6432⟩⟩,
        ⟨⟨false,625⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4734035601827⟩,⟨false,4735388241284⟩⟩,
        ⟨⟨true,454334537308⟩,⟨true,453957861110⟩⟩,
        ⟨⟨false,44763284998⟩,⟨false,44824110766⟩⟩, ⟨⟨true,4528328708⟩,⟨true,4519838376⟩⟩,
        ⟨⟨false,465507294⟩,⟨false,466621724⟩⟩, ⟨⟨true,48878825⟩,⟨true,48736923⟩⟩,
        ⟨⟨false,5172249⟩,⟨false,5190111⟩⟩, ⟨⟨true,557398⟩,⟨true,555063⟩⟩,
        ⟨⟨false,60058⟩,⟨false,60495⟩⟩, ⟨⟨true,6696⟩,⟨true,6471⟩⟩,
        ⟨⟨false,633⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5218641029359⟩,⟨false,5220079105930⟩⟩, [
        ⟨⟨false,5195595655788⟩,⟨false,5197048313285⟩⟩,
        ⟨⟨true,478020615438⟩,⟨true,477614280831⟩⟩,
        ⟨⟨false,45927202405⟩,⟨false,45990902511⟩⟩, ⟨⟨true,4579913635⟩,⟨true,4571207697⟩⟩,
        ⟨⟨false,467053560⟩,⟨false,468181541⟩⟩, ⟨⟨true,48828787⟩,⟨true,48686224⟩⟩,
        ⟨⟨false,5154704⟩,⟨false,5172599⟩⟩, ⟨⟨true,554830⟩,⟨true,552452⟩⟩,
        ⟨⟨false,59710⟩,⟨false,60198⟩⟩, ⟨⟨true,6691⟩,⟨true,6416⟩⟩,
        ⟨⟨false,609⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5218641029359⟩,⟨false,5220079105930⟩⟩,
        ⟨⟨true,480314442972⟩,⟨true,479908224706⟩⟩,
        ⟨⟨false,46161598403⟩,⟨false,46225417197⟩⟩, ⟨⟨true,4604374552⟩,⟨true,4595642933⟩⟩,
        ⟨⟨false,469640838⟩,⟨false,470772932⟩⟩, ⟨⟨true,49106730⟩,⟨true,48963572⟩⟩,
        ⟨⟨false,5184727⟩,⟨false,5202704⟩⟩, ⟨⟨true,558119⟩,⟨true,555731⟩⟩,
        ⟨⟨false,60072⟩,⟨false,60558⟩⟩, ⟨⟨true,6728⟩,⟨true,6455⟩⟩,
        ⟨⟨false,617⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5560780629525⟩,⟨false,5562266111718⟩⟩, [
        ⟨⟨false,5537474664968⟩,⟨false,5538975261098⟩⟩,
        ⟨⟨true,491289985264⟩,⟨true,490864178326⟩⟩,
        ⟨⟨false,46446899142⟩,⟨false,46512089141⟩⟩, ⟨⟨true,4600620267⟩,⟨true,4591824988⟩⟩,
        ⟨⟨false,467880262⟩,⟨false,469013124⟩⟩, ⟨⟨true,48862533⟩,⟨true,48719690⟩⟩,
        ⟨⟨false,5156049⟩,⟨false,5174003⟩⟩, ⟨⟨true,554910⟩,⟨true,552483⟩⟩,
        ⟨⟨false,59694⟩,⟨false,60230⟩⟩, ⟨⟨true,6723⟩,⟨true,6400⟩⟩,
        ⟨⟨false,593⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5560780629525⟩,⟨false,5562266111718⟩⟩,
        ⟨⟨true,493594145143⟩,⟨true,493168460188⟩⟩,
        ⟨⟨false,46681709671⟩,⟨false,46747018781⟩⟩, ⟨⟨true,4625098017⟩,⟨true,4616277011⟩⟩,
        ⟨⟨false,470468229⟩,⟨false,471605207⟩⟩, ⟨⟨true,49140504⟩,⟨true,48997067⟩⟩,
        ⟨⟨false,5186074⟩,⟨false,5204111⟩⟩, ⟨⟨true,558199⟩,⟨true,555762⟩⟩,
        ⟨⟨false,60056⟩,⟨false,60590⟩⟩, ⟨⟨true,6760⟩,⟨true,6439⟩⟩,
        ⟨⟨false,601⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5800338829177⟩,⟨false,5801848472512⟩⟩, [
        ⟨⟨false,5776962018912⟩,⟨false,5778487007484⟩⟩,
        ⟨⟨true,497025603631⟩,⟨true,496586873831⟩⟩,
        ⟨⟨false,46588015578⟩,⟨false,46653846251⟩⟩, ⟨⟨true,4604223594⟩,⟨true,4595403432⟩⟩,
        ⟨⟨false,467973209⟩,⟨false,469106989⟩⟩, ⟨⟨true,48865049⟩,⟨true,48722138⟩⟩,
        ⟨⟨false,5156091⟩,⟨false,5174094⟩⟩, ⟨⟨true,554942⟩,⟨true,552467⟩⟩,
        ⟨⟨false,59678⟩,⟨false,60262⟩⟩, ⟨⟨true,6755⟩,⟨true,6384⟩⟩,
        ⟨⟨false,577⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5800338829177⟩,⟨false,5801848472512⟩⟩,
        ⟨⟨true,499331558623⟩,⟨true,498892952073⟩⟩,
        ⟨⟨false,46822872773⟩,⟨false,46888822647⟩⟩, ⟨⟨true,4628702590⟩,⟨true,4619856693⟩⟩,
        ⟨⟨false,470561211⟩,⟨false,471699105⟩⟩, ⟨⟨true,49143021⟩,⟨true,48999515⟩⟩,
        ⟨⟨false,5186116⟩,⟨false,5204202⟩⟩, ⟨⟨true,558231⟩,⟨true,555746⟩⟩,
        ⟨⟨false,60040⟩,⟨false,60622⟩⟩, ⟨⟨true,6792⟩,⟨true,6423⟩⟩,
        ⟨⟨false,585⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5966684446978⟩,⟨false,5968204604127⟩⟩, [
        ⟨⟨false,5943299345473⟩,⟨false,5944834902097⟩⟩,
        ⟨⟨true,498525902245⟩,⟨true,498078506883⟩⟩,
        ⟨⟨false,46604452987⟩,⟨false,46670464060⟩⟩, ⟨⟨true,4604427463⟩,⟨true,4595603985⟩⟩,
        ⟨⟨false,467975785⟩,⟨false,469109659⟩⟩, ⟨⟨true,48865112⟩,⟨true,48722152⟩⟩,
        ⟨⟨false,5156075⟩,⟨false,5174126⟩⟩, ⟨⟨true,554974⟩,⟨true,552451⟩⟩,
        ⟨⟨false,59662⟩,⟨false,60294⟩⟩, ⟨⟨true,6787⟩,⟨true,6368⟩⟩,
        ⟨⟨false,561⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5966684446978⟩,⟨false,5968204604127⟩⟩,
        ⟨⟨true,500831958351⟩,⟨true,500384686225⟩⟩,
        ⟨⟨false,46839311490⟩,⟨false,46905441772⟩⟩, ⟨⟨true,4628906477⟩,⟨true,4620057264⟩⟩,
        ⟨⟨false,470563787⟩,⟨false,471701775⟩⟩, ⟨⟨true,49143084⟩,⟨true,48999529⟩⟩,
        ⟨⟨false,5186100⟩,⟨false,5204234⟩⟩, ⟨⟨true,558263⟩,⟨true,555730⟩⟩,
        ⟨⟨false,60024⟩,⟨false,60654⟩⟩, ⟨⟨true,6824⟩,⟨true,6407⟩⟩,
        ⟨⟨false,569⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6081234746092⟩,⟨false,6082762101518⟩⟩, [
        ⟨⟨false,6057846499895⟩,⟨false,6059389282506⟩⟩,
        ⟨⟨true,497841332167⟩,⟨true,497388040296⟩⟩,
        ⟨⟨false,46610674641⟩,⟨false,46676765451⟩⟩, ⟨⟨true,4604363637⟩,⟨true,4595538940⟩⟩,
        ⟨⟨false,467976469⟩,⟨false,469110402⟩⟩, ⟨⟨true,48865125⟩,⟨true,48722117⟩⟩,
        ⟨⟨false,5156059⟩,⟨false,5174158⟩⟩, ⟨⟨true,554991⟩,⟨true,552420⟩⟩,
        ⟨⟨false,59646⟩,⟨false,60326⟩⟩, ⟨⟨true,6804⟩,⟨true,6337⟩⟩,
        ⟨⟨false,545⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6081234746092⟩,⟨false,6082762101518⟩⟩,
        ⟨⟨true,500147355917⟩,⟨true,499694187558⟩⟩,
        ⟨⟨false,46845533496⟩,⟨false,46911743520⟩⟩, ⟨⟨true,4628842647⟩,⟨true,4619992217⟩⟩,
        ⟨⟨false,470564471⟩,⟨false,471702518⟩⟩, ⟨⟨true,49143097⟩,⟨true,48999494⟩⟩,
        ⟨⟨false,5186084⟩,⟨false,5204266⟩⟩, ⟨⟨true,558280⟩,⟨true,555699⟩⟩,
        ⟨⟨false,60008⟩,⟨false,60686⟩⟩, ⟨⟨true,6841⟩,⟨true,6376⟩⟩,
        ⟨⟨false,553⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6159463160177⟩,⟨false,6160998717353⟩⟩, [
        ⟨⟨false,6136056786797⟩,⟨false,6137607848980⟩⟩,
        ⟨⟨true,496195901843⟩,⟨true,495738532765⟩⟩,
        ⟨⟨false,46646764932⟩,⟨false,46713018539⟩⟩, ⟨⟨true,4603541782⟩,⟨true,4594711384⟩⟩,
        ⟨⟨false,467995800⟩,⟨false,469129939⟩⟩, ⟨⟨true,48864681⟩,⟨true,48721621⟩⟩,
        ⟨⟨false,5156049⟩,⟨false,5174196⟩⟩, ⟨⟨true,555007⟩,⟨true,552388⟩⟩,
        ⟨⟨false,59630⟩,⟨false,60358⟩⟩, ⟨⟨true,6820⟩,⟨true,6305⟩⟩,
        ⟨⟨false,529⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6159463160177⟩,⟨false,6160998717353⟩⟩,
        ⟨⟨true,498501512662⟩,⟨true,498044268137⟩⟩,
        ⟨⟨false,46881633504⟩,⟨false,46948006324⟩⟩, ⟨⟨true,4628020557⟩,⟨true,4619164425⟩⟩,
        ⟨⟨false,470583806⟩,⟨false,471722060⟩⟩, ⟨⟨true,49142653⟩,⟨true,48998998⟩⟩,
        ⟨⟨false,5186074⟩,⟨false,5204304⟩⟩, ⟨⟨true,558296⟩,⟨true,555667⟩⟩,
        ⟨⟨false,59992⟩,⟨false,60718⟩⟩, ⟨⟨true,6857⟩,⟨true,6344⟩⟩,
        ⟨⟨false,537⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6212444799478⟩,⟨false,6213988153313⟩⟩, [
        ⟨⟨false,6189003189807⟩,⟨false,6190562139215⟩⟩,
        ⟨⟨true,494281005665⟩,⟨true,493820779896⟩⟩,
        ⟨⟨false,46717024461⟩,⟨false,46783473633⟩⟩, ⟨⟨true,4600927563⟩,⟨true,4592086493⟩⟩,
        ⟨⟨false,468094357⟩,⟨false,469229080⟩⟩, ⟨⟨true,48860939⟩,⟨true,48717809⟩⟩,
        ⟨⟨false,5156170⟩,⟨false,5174366⟩⟩, ⟨⟨true,555023⟩,⟨true,552356⟩⟩,
        ⟨⟨false,59614⟩,⟨false,60390⟩⟩, ⟨⟨true,6836⟩,⟨true,6273⟩⟩,
        ⟨⟨false,513⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6212444799478⟩,⟨false,6213988153313⟩⟩,
        ⟨⟨true,496585305404⟩,⟨true,496125205854⟩⟩,
        ⟨⟨false,46951942483⟩,⟨false,47018510853⟩⟩, ⟨⟨true,4625404454⟩,⟨true,4616537643⟩⟩,
        ⟨⟨false,470682434⟩,⟨false,471821275⟩⟩, ⟨⟨true,49138909⟩,⟨true,48995180⟩⟩,
        ⟨⟨false,5186195⟩,⟨false,5204474⟩⟩, ⟨⟨true,558312⟩,⟨true,555635⟩⟩,
        ⟨⟨false,59976⟩,⟨false,60750⟩⟩, ⟨⟨true,6873⟩,⟨true,6312⟩⟩,
        ⟨⟨false,521⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6248030770746⟩,⟨false,6249580878168⟩⟩, [
        ⟨⟨false,6224541826828⟩,⟨false,6226107613480⟩⟩,
        ⟨⟨true,492455737704⟩,⟨true,491993487532⟩⟩,
        ⟨⟨false,46811447447⟩,⟨false,46878090963⟩⟩, ⟨⟨true,4596007809⟩,⟨true,4587152218⟩⟩,
        ⟨⟨false,468352478⟩,⟨false,469488234⟩⟩, ⟨⟨true,48847325⟩,⟨true,48704085⟩⟩,
        ⟨⟨false,5156871⟩,⟨false,5175119⟩⟩, ⟨⟨true,555008⟩,⟨true,552293⟩⟩,
        ⟨⟨false,59598⟩,⟨false,60422⟩⟩, ⟨⟨true,6852⟩,⟨true,6241⟩⟩,
        ⟨⟨false,497⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6248030770746⟩,⟨false,6249580878168⟩⟩,
        ⟨⟨true,494757571270⟩,⟨true,494295449232⟩⟩,
        ⟨⟨false,47046494881⟩,⟨false,47113257593⟩⟩, ⟨⟨true,4620477863⟩,⟨true,4611596525⟩⟩,
        ⟨⟨false,470940918⟩,⟨false,472080792⟩⟩, ⟨⟨true,49125275⟩,⟨true,48981434⟩⟩,
        ⟨⟨false,5186896⟩,⟨false,5205230⟩⟩, ⟨⟨true,558297⟩,⟨true,555572⟩⟩,
        ⟨⟨false,59960⟩,⟨false,60782⟩⟩, ⟨⟨true,6889⟩,⟨true,6280⟩⟩,
        ⟨⟨false,505⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6271734944482⟩,⟨false,6273290568261⟩⟩, [
        ⟨⟨false,6248193154700⟩,⟨false,6249764526166⟩⟩,
        ⟨⟨true,490880132086⟩,⟨true,490416435015⟩⟩,
        ⟨⟨false,46916863116⟩,⟨false,46983682304⟩⟩, ⟨⟨true,4588924379⟩,⟨true,4580051922⟩⟩,
        ⟨⟨false,468830478⟩,⟨false,469967740⟩⟩, ⟨⟨true,48814954⟩,⟨true,48671544⟩⟩,
        ⟨⟨false,5159050⟩,⟨false,5177359⟩⟩, ⟨⟨true,554881⟩,⟨true,552118⟩⟩,
        ⟨⟨false,59584⟩,⟨false,60456⟩⟩, ⟨⟨true,6868⟩,⟨true,6209⟩⟩,
        ⟨⟨false,481⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6271734944482⟩,⟨false,6273290568261⟩⟩,
        ⟨⟨true,493178414756⟩,⟨true,492714847634⟩⟩,
        ⟨⟨false,47152150183⟩,⟨false,47219088611⟩⟩, ⟨⟨true,4613378193⟩,⟨true,4604479973⟩⟩,
        ⟨⟨false,471420024⟩,⟨false,472561404⟩⟩, ⟨⟨true,49092828⟩,⟨true,48948818⟩⟩,
        ⟨⟨false,5189080⟩,⟨false,5207474⟩⟩, ⟨⟨true,558170⟩,⟨true,555396⟩⟩,
        ⟨⟨false,59946⟩,⟨false,60816⟩⟩, ⟨⟨true,6905⟩,⟨true,6248⟩⟩,
        ⟨⟨false,489⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6287393921409⟩,⟨false,6288953866465⟩⟩, [
        ⟨⟨false,6263799438060⟩,⟨false,6265375182291⟩⟩,
        ⟨⟨true,489601360853⟩,⟨true,489136614471⟩⟩,
        ⟨⟨false,47021944268⟩,⟨false,47088913736⟩⟩, ⟨⟨true,4580264489⟩,⟨true,4571374486⟩⟩,
        ⟨⟨false,469546199⟩,⟨false,470685348⟩⟩, ⟨⟨true,48755654⟩,⟨true,48612010⟩⟩,
        ⟨⟨false,5163958⟩,⟨false,5182335⟩⟩, ⟨⟨true,554493⟩,⟨true,551681⟩⟩,
        ⟨⟨false,59595⟩,⟨false,60515⟩⟩, ⟨⟨true,6884⟩,⟨true,6177⟩⟩,
        ⟨⟨false,465⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6287393921409⟩,⟨false,6288953866465⟩⟩,
        ⟨⟨true,491895300920⟩,⟨true,491430686161⟩⟩,
        ⟨⟨false,47257590239⟩,⟨false,47324679038⟩⟩, ⟨⟨true,4604688553⟩,⟨true,4595772768⟩⟩,
        ⟨⟨false,472138219⟩,⟨false,473281491⟩⟩, ⟨⟨true,49033322⟩,⟨true,48889076⟩⟩,
        ⟨⟨false,5194008⟩,⟨false,5212465⟩⟩, ⟨⟨true,557781⟩,⟨true,554958⟩⟩,
        ⟨⟨false,59957⟩,⟨false,60875⟩⟩, ⟨⟨true,6921⟩,⟨true,6216⟩⟩,
        ⟨⟨false,473⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6297652672925⟩,⟨false,6299215895831⟩⟩, [
        ⟨⟨false,6274009571205⟩,⟨false,6275588629419⟩⟩,
        ⟨⟨true,488607676964⟩,⟨true,488142155920⟩⟩,
        ⟨⟨false,47118850429⟩,⟨false,47185943864⟩⟩, ⟨⟨true,4570794521⟩,⟨true,4561887562⟩⟩,
        ⟨⟨false,470473543⟩,⟨false,471614827⟩⟩, ⟨⟨true,48664678⟩,⟨true,48520736⟩⟩,
        ⟨⟨false,5172882⟩,⟨false,5191335⟩⟩, ⟨⟨true,553638⟩,⟨true,550773⟩⟩,
        ⟨⟨false,59658⟩,⟨false,60626⟩⟩, ⟨⟨true,6900⟩,⟨true,6145⟩⟩,
        ⟨⟨false,449⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6297652672925⟩,⟨false,6299215895831⟩⟩,
        ⟨⟨true,490896865792⟩,⟨true,490431477589⟩⟩,
        ⟨⟨false,47354961663⟩,⟨false,47422174556⟩⟩, ⟨⟨true,4595172929⟩,⟨true,4586240154⟩⟩,
        ⟨⟨false,473070053⟩,⟨false,474215463⟩⟩, ⟨⟨true,48941904⟩,⟨true,48797358⟩⟩,
        ⟨⟨false,5202976⟩,⟨false,5221512⟩⟩, ⟨⟨true,556919⟩,⟨true,554043⟩⟩,
        ⟨⟨false,60020⟩,⟨false,60986⟩⟩, ⟨⟨true,6937⟩,⟨true,6184⟩⟩,
        ⟨⟨false,457⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6304317949882⟩,⟨false,6305883594842⟩⟩, [
        ⟨⟨false,6280632499602⟩,⟨false,6282214003579⟩⟩,
        ⟨⟨true,487860814815⟩,⟨true,487394724382⟩⟩,
        ⟨⟨false,47203202996⟩,⟨false,47270395922⟩⟩, ⟨⟨true,4561252882⟩,⟨true,4552330391⟩⟩,
        ⟨⟨false,471554518⟩,⟨false,472698070⟩⟩, ⟨⟨true,48542040⟩,⟨true,48397750⟩⟩,
        ⟨⟨false,5186798⟩,⟨false,5205339⟩⟩, ⟨⟨true,552076⟩,⟨true,549155⟩⟩,
        ⟨⟨false,59814⟩,⟨false,60831⟩⟩, ⟨⟨true,6903⟩,⟨true,6100⟩⟩,
        ⟨⟨false,433⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6304317949882⟩,⟨false,6305883594842⟩⟩,
        ⟨⟨true,490145213214⟩,⟨true,489679256308⟩⟩,
        ⟨⟨false,47439856943⟩,⟨false,47507169508⟩⟩, ⟨⟨true,4585569709⟩,⟨true,4576621357⟩⟩,
        ⟨⟨false,474158028⟩,⟨false,475305714⟩⟩, ⟨⟨true,48818469⟩,⟨true,48673573⟩⟩,
        ⟨⟨false,5216982⟩,⟨false,5235606⟩⟩, ⟨⟨true,555346⟩,⟨true,552418⟩⟩,
        ⟨⟨false,60178⟩,⟨false,61193⟩⟩, ⟨⟨true,6940⟩,⟨true,6139⟩⟩,
        ⟨⟨false,441⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5461434062325⟩,⟨false,5468018688268⟩⟩, [
        ⟨⟨false,5427572350296⟩,⟨false,5434162181861⟩⟩,
        ⟨⟨true,605682683023⟩,⟨true,604485181878⟩⟩,
        ⟨⟨false,67413946535⟩,⟨false,67599907524⟩⟩, ⟨⟨true,7554915911⟩,⟨true,7528215800⟩⟩,
        ⟨⟨false,841794131⟩,⟨false,845452309⟩⟩, ⟨⟨true,94736464⟩,⟨true,94250512⟩⟩,
        ⟨⟨false,10566146⟩,⟨false,10629335⟩⟩, ⟨⟨true,1194131⟩,⟨true,1186019⟩⟩,
        ⟨⟨false,133277⟩,⟨false,134334⟩⟩, ⟨⟨true,15149⟩,⟨true,14978⟩⟩,
        ⟨⟨false,1663⟩,⟨false,1732⟩⟩, ⟨⟨true,220⟩,⟨true,163⟩⟩], [
        ⟨⟨false,5461434062325⟩,⟨false,5468018688268⟩⟩,
        ⟨⟨true,609466493666⟩,⟨true,608266599812⟩⟩,
        ⟨⟨false,67836782576⟩,⟨false,68023348126⟩⟩, ⟨⟨true,7602364580⟩,⟨true,7575558537⟩⟩,
        ⟨⟨false,847101640⟩,⟨false,850776039⟩⟩, ⟨⟨true,95334542⟩,⟨true,94846275⟩⟩,
        ⟨⟨false,10633107⟩,⟨false,10696608⟩⟩, ⟨⟨true,1201706⟩,⟨true,1193553⟩⟩,
        ⟨⟨false,134125⟩,⟨false,135187⟩⟩, ⟨⟨true,15245⟩,⟨true,15072⟩⟩,
        ⟨⟨false,1674⟩,⟨false,1742⟩⟩, ⟨⟨true,223⟩,⟨true,163⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8905921988242⟩,⟨false,8916148177988⟩⟩, [
        ⟨⟨false,8855820143919⟩,⟨false,8866058188989⟩⟩,
        ⟨⟨true,939049405008⟩,⟨true,937219628340⟩⟩,
        ⟨⟨false,99765939122⟩,⟨false,100040870047⟩⟩,
        ⟨⟨true,10717477680⟩,⟨true,10679389873⟩⟩, ⟨⟨false,1149262711⟩,⟨false,1154301941⟩⟩,
        ⟨⟨true,124950287⟩,⟨true,124302518⟩⟩, ⟨⟨false,13508365⟩,⟨false,13590095⟩⟩,
        ⟨⟨true,1484764⟩,⟨true,1474535⟩⟩, ⟨⟨false,161600⟩,⟨false,162925⟩⟩,
        ⟨⟨true,17987⟩,⟨true,17743⟩⟩, ⟨⟨false,1911⟩,⟨false,2035⟩⟩, ⟨⟨true,272⟩,⟨true,164⟩⟩], [
        ⟨⟨false,8905921988242⟩,⟨false,8916148177988⟩⟩,
        ⟨⟨true,944415778141⟩,⟨true,942582892559⟩⟩,
        ⟨⟨false,100343121401⟩,⟨false,100618861952⟩⟩,
        ⟨⟨true,10780045753⟩,⟨true,10741818552⟩⟩, ⟨⟨false,1156047218⟩,⟨false,1161107278⟩⟩,
        ⟨⟨true,125693800⟩,⟨true,125043122⟩⟩, ⟨⟨false,13589554⟩,⟨false,13671664⟩⟩,
        ⟨⟨true,1493747⟩,⟨true,1483469⟩⟩, ⟨⟨false,162588⟩,⟨false,163915⟩⟩,
        ⟨⟨true,18097⟩,⟨true,17849⟩⟩, ⟨⟨false,1923⟩,⟨false,2046⟩⟩, ⟨⟨true,275⟩,⟨true,164⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11059315509384⟩,⟨false,11071498797179⟩⟩, [
        ⟨⟨false,11001838929935⟩,⟨false,11014039275137⟩⟩,
        ⟨⟨true,1116757869303⟩,⟨true,1114600633374⟩⟩,
        ⟨⟨false,114464162633⟩,⟨false,114780193053⟩⟩,
        ⟨⟨true,11943001016⟩,⟨true,11900316339⟩⟩, ⟨⟨false,1250925278⟩,⟨false,1256447719⟩⟩,
        ⟨⟨true,133484284⟩,⟨true,132787604⟩⟩, ⟨⟨false,14218176⟩,⟨false,14304758⟩⟩,
        ⟨⟨true,1544761⟩,⟨true,1534033⟩⟩, ⟨⟨false,166576⟩,⟨false,167993⟩⟩,
        ⟨⟨true,18438⟩,⟨true,18139⟩⟩, ⟨⟨false,1920⟩,⟨false,2096⟩⟩, ⟨⟨true,304⟩,⟨true,148⟩⟩], [
        ⟨⟨false,11059315509384⟩,⟨false,11071498797179⟩⟩,
        ⟨⟨true,1122736999381⟩,⟨true,1120576493594⟩⟩,
        ⟨⟨false,115092354164⟩,⟨false,115409257918⟩⟩,
        ⟨⟨true,12009836124⟩,⟨true,11967002455⟩⟩, ⟨⟨false,1258065947⟩,⟨false,1263610386⟩⟩,
        ⟨⟨true,134257785⟩,⟨true,133558075⟩⟩, ⟨⟨false,14301874⟩,⟨false,14388850⟩⟩,
        ⟨⟨true,1553959⟩,⟨true,1543178⟩⟩, ⟨⟨false,167585⟩,⟨false,169002⟩⟩,
        ⟨⟨true,18549⟩,⟨true,18247⟩⟩, ⟨⟨false,1932⟩,⟨false,2108⟩⟩, ⟨⟨true,307⟩,⟨true,148⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12393767333018⟩,⟨false,12406965531913⟩⟩, [
        ⟨⟨false,12333175832773⟩,⟨false,12346394429150⟩⟩,
        ⟨⟨true,1207682681774⟩,⟨true,1205358599395⟩⟩,
        ⟨⟨false,120674173169⟩,⟨false,121008449080⟩⟩,
        ⟨⟨true,12371192126⟩,⟨true,12326774181⟩⟩, ⟨⟨false,1280315003⟩,⟨false,1285990810⟩⟩,
        ⟨⟨true,135529686⟩,⟨true,134819974⟩⟩, ⟨⟨false,14359172⟩,⟨false,14446860⟩⟩,
        ⟨⟨true,1554682⟩,⟨true,1543828⟩⟩, ⟨⟨false,167237⟩,⟨false,168709⟩⟩,
        ⟨⟨true,18512⟩,⟨true,18162⟩⟩, ⟨⟨false,1904⟩,⟨false,2128⟩⟩, ⟨⟨true,336⟩,⟨true,132⟩⟩], [
        ⟨⟨false,12393767333018⟩,⟨false,12406965531913⟩⟩,
        ⟨⟨true,1213875734699⟩,⟨true,1211548370657⟩⟩,
        ⟨⟨false,121317106668⟩,⟨false,121652273725⟩⟩,
        ⟨⟨true,12439049124⟩,⟨true,12394479752⟩⟩, ⟨⟨false,1287526403⟩,⟨false,1293224461⟩⟩,
        ⟨⟨true,136308134⟩,⟨true,135595368⟩⟩, ⟨⟨false,14443213⟩,⟨false,14531297⟩⟩,
        ⟨⟨true,1563905⟩,⟨true,1552999⟩⟩, ⟨⟨false,168249⟩,⟨false,169720⟩⟩,
        ⟨⟨true,18623⟩,⟨true,18271⟩⟩, ⟨⟨false,1916⟩,⟨false,2140⟩⟩, ⟨⟨true,339⟩,⟨true,132⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13213482853237⟩,⟨false,13227182980001⟩⟩, [
        ⟨⟨false,13151704635777⟩,⟨false,13165427004491⟩⟩,
        ⟨⟨true,1251640579960⟩,⟨true,1249232730379⟩⟩,
        ⟨⟨false,123040171776⟩,⟨false,123382120505⟩⟩,
        ⟨⟨true,12500126744⟩,⟨true,12455116223⟩⟩, ⟨⟨false,1287316232⟩,⟨false,1293034305⟩⟩,
        ⟨⟨true,135916573⟩,⟨true,135203954⟩⟩, ⟨⟨false,14380324⟩,⟨false,14468235⟩⟩,
        ⟨⟨true,1555890⟩,⟨true,1544977⟩⟩, ⟨⟨false,167277⟩,⟨false,168799⟩⟩,
        ⟨⟨true,18544⟩,⟨true,18146⟩⟩, ⟨⟨false,1888⟩,⟨false,2160⟩⟩, ⟨⟨true,368⟩,⟨true,116⟩⟩], [
        ⟨⟨false,13213482853237⟩,⟨false,13227182980001⟩⟩,
        ⟨⟨true,1257897994541⟩,⟨true,1255486874454⟩⟩,
        ⟨⟨false,123686616919⟩,⟨false,124029461165⟩⟩,
        ⟨⟨true,12568176866⟩,⟨true,12523014396⟩⟩, ⟨⟨false,1294538250⟩,⟨false,1300278619⟩⟩,
        ⟨⟨true,136695612⟩,⟨true,135979935⟩⟩, ⟨⟨false,14464398⟩,⟨false,14552706⟩⟩,
        ⟨⟨true,1565115⟩,⟨true,1554151⟩⟩, ⟨⟨false,168290⟩,⟨false,169810⟩⟩,
        ⟨⟨true,18655⟩,⟨true,18255⟩⟩, ⟨⟨false,1900⟩,⟨false,2172⟩⟩, ⟨⟨true,371⟩,⟨true,116⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13712601937874⟩,⟨false,13726533739069⟩⟩, [
        ⟨⟨false,13650439703196⟩,⟨false,13664394618458⟩⟩,
        ⟨⟨true,1271107094088⟩,⟨true,1268657531039⟩⟩,
        ⟨⟨false,123805535879⟩,⟨false,124150465975⟩⟩,
        ⟨⟨true,12530789583⟩,⟨true,12485604924⟩⟩, ⟨⟨false,1288543272⟩,⟨false,1294270699⟩⟩,
        ⟨⟨true,135966922⟩,⟨true,135253793⟩⟩, ⟨⟨false,14382345⟩,⟨false,14470323⟩⟩,
        ⟨⟨true,1555999⟩,⟨true,1545038⟩⟩, ⟨⟨false,167261⟩,⟨false,168831⟩⟩,
        ⟨⟨true,18576⟩,⟨true,18130⟩⟩, ⟨⟨false,1872⟩,⟨false,2192⟩⟩, ⟨⟨true,400⟩,⟨true,100⟩⟩], [
        ⟨⟨false,13712601937874⟩,⟨false,13726533739069⟩⟩,
        ⟨⟨true,1277379799495⟩,⟨true,1274926972498⟩⟩,
        ⟨⟨false,124452596681⟩,⟨false,124798423199⟩⟩,
        ⟨⟨true,12598864803⟩,⟨true,12553528116⟩⟩, ⟨⟨false,1295766317⟩,⟨false,1301516041⟩⟩,
        ⟨⟨true,136746001⟩,⟨true,136029814⟩⟩, ⟨⟨false,14466420⟩,⟨false,14554797⟩⟩,
        ⟨⟨true,1565224⟩,⟨true,1554212⟩⟩, ⟨⟨false,168274⟩,⟨false,169842⟩⟩,
        ⟨⟨true,18687⟩,⟨true,18239⟩⟩, ⟨⟨false,1884⟩,⟨false,2204⟩⟩, ⟨⟨true,403⟩,⟨true,100⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14013851173055⟩,⟨false,14027878195011⟩⟩, [
        ⟨⟨false,13951597550340⟩,⟨false,13965648014613⟩⟩,
        ⟨⟨true,1278419489020⟩,⟨true,1275949070242⟩⟩,
        ⟨⟨false,123987450700⟩,⟨false,124333385537⟩⟩,
        ⟨⟨true,12535488896⟩,⟨true,12490265495⟩⟩, ⟨⟨false,1288665423⟩,⟨false,1294394257⟩⟩,
        ⟨⟨true,135970253⟩,⟨true,135257040⟩⟩, ⟨⟨false,14382410⟩,⟨false,14470436⟩⟩,
        ⟨⟨true,1556031⟩,⟨true,1545022⟩⟩, ⟨⟨false,167245⟩,⟨false,168863⟩⟩,
        ⟨⟨true,18608⟩,⟨true,18114⟩⟩, ⟨⟨false,1856⟩,⟨false,2224⟩⟩, ⟨⟨true,432⟩,⟨true,84⟩⟩], [
        ⟨⟨false,14013851173055⟩,⟨false,14027878195011⟩⟩,
        ⟨⟨true,1284694534011⟩,⟨true,1282220852852⟩⟩,
        ⟨⟨false,124634572869⟩,⟨false,124981404269⟩⟩,
        ⟨⟨true,12603565767⟩,⟨true,12558190324⟩⟩, ⟨⟨false,1295888511⟩,⟨false,1301639640⟩⟩,
        ⟨⟨true,136749335⟩,⟨true,136033061⟩⟩, ⟨⟨false,14466485⟩,⟨false,14554910⟩⟩,
        ⟨⟨true,1565256⟩,⟨true,1554196⟩⟩, ⟨⟨false,168258⟩,⟨false,169874⟩⟩,
        ⟨⟨true,18719⟩,⟨true,18223⟩⟩, ⟨⟨false,1868⟩,⟨false,2236⟩⟩, ⟨⟨true,435⟩,⟨true,84⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14194081755906⟩,⟨false,14208139070770⟩⟩, [
        ⟨⟨false,14131818467644⟩,⟨false,14145899292269⟩⟩,
        ⟨⟨true,1280122842290⟩,⟨true,1277641753066⟩⟩,
        ⟨⟨false,124006599602⟩,⟨false,124352762412⟩⟩,
        ⟨⟨true,12535731503⟩,⟨true,12490503842⟩⟩, ⟨⟨false,1288668540⟩,⟨false,1294397486⟩⟩,
        ⟨⟨true,135970323⟩,⟨true,135257062⟩⟩, ⟨⟨false,14382394⟩,⟨false,14470468⟩⟩,
        ⟨⟨true,1556063⟩,⟨true,1545006⟩⟩, ⟨⟨false,167229⟩,⟨false,168895⟩⟩,
        ⟨⟨true,18640⟩,⟨true,18098⟩⟩, ⟨⟨false,1840⟩,⟨false,2256⟩⟩, ⟨⟨true,464⟩,⟨true,68⟩⟩], [
        ⟨⟨false,14194081755906⟩,⟨false,14208139070770⟩⟩,
        ⟨⟨true,1286398007518⟩,⟨true,1283913655919⟩⟩,
        ⟨⟨false,124653723355⟩,⟨false,125000782733⟩⟩,
        ⟨⟨true,12603808393⟩,⟨true,12558428693⟩⟩, ⟨⟨false,1295891629⟩,⟨false,1301642869⟩⟩,
        ⟨⟨true,136749405⟩,⟨true,136033083⟩⟩, ⟨⟨false,14466469⟩,⟨false,14554942⟩⟩,
        ⟨⟨true,1565288⟩,⟨true,1554180⟩⟩, ⟨⟨false,168242⟩,⟨false,169906⟩⟩,
        ⟨⟨true,18751⟩,⟨true,18207⟩⟩, ⟨⟨false,1852⟩,⟨false,2268⟩⟩, ⟨⟨true,467⟩,⟨true,68⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14300958123616⟩,⟨false,14315032402812⟩⟩, [
        ⟨⟨false,14238692236664⟩,⟨false,14252790052636⟩⟩,
        ⟨⟨true,1279539885961⟩,⟨true,1277052672548⟩⟩,
        ⟨⟨false,124011732316⟩,⟨false,124357970195⟩⟩,
        ⟨⟨true,12535680686⟩,⟨true,12490451932⟩⟩, ⟨⟨false,1288669061⟩,⟨false,1294398066⟩⟩,
        ⟨⟨true,135970337⟩,⟨true,135257027⟩⟩, ⟨⟨false,14382378⟩,⟨false,14470500⟩⟩,
        ⟨⟨true,1556080⟩,⟨true,1544975⟩⟩, ⟨⟨false,167213⟩,⟨false,168927⟩⟩,
        ⟨⟨true,18657⟩,⟨true,18067⟩⟩, ⟨⟨false,1824⟩,⟨false,2288⟩⟩, ⟨⟨true,481⟩,⟨true,37⟩⟩], [
        ⟨⟨false,14300958123616⟩,⟨false,14315032402812⟩⟩,
        ⟨⟨true,1285815025389⟩,⟨true,1283324549838⟩⟩,
        ⟨⟨false,124658856342⟩,⟨false,125005990791⟩⟩,
        ⟨⟨true,12603757573⟩,⟨true,12558376781⟩⟩, ⟨⟨false,1295892150⟩,⟨false,1301643449⟩⟩,
        ⟨⟨true,136749419⟩,⟨true,136033048⟩⟩, ⟨⟨false,14466453⟩,⟨false,14554974⟩⟩,
        ⟨⟨true,1565305⟩,⟨true,1554149⟩⟩, ⟨⟨false,168226⟩,⟨false,169938⟩⟩,
        ⟨⟨true,18768⟩,⟨true,18176⟩⟩, ⟨⟨false,1836⟩,⟨false,2300⟩⟩, ⟨⟨true,484⟩,⟨true,37⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14363775418274⟩,⟨false,14377869618935⟩⟩, [
        ⟨⟨false,14301495754770⟩,⟨false,14315613562514⟩⟩,
        ⟨⟨true,1278256192543⟩,⟨true,1275764935461⟩⟩,
        ⟨⟨false,124039134440⟩,⟨false,124385526675⟩⟩,
        ⟨⟨true,12535072239⟩,⟨true,12489838395⟩⟩, ⟨⟨false,1288683029⟩,⟨false,1294412225⟩⟩,
        ⟨⟨true,135970031⟩,⟨true,135256669⟩⟩, ⟨⟨false,14382365⟩,⟨false,14470535⟩⟩,
        ⟨⟨true,1556096⟩,⟨true,1544943⟩⟩, ⟨⟨false,167197⟩,⟨false,168959⟩⟩,
        ⟨⟨true,18673⟩,⟨true,18035⟩⟩, ⟨⟨false,1808⟩,⟨false,2320⟩⟩, ⟨⟨true,497⟩,⟨true,5⟩⟩], [
        ⟨⟨false,14363775418274⟩,⟨false,14377869618935⟩⟩,
        ⟨⟨true,1284531026025⟩,⟨true,1282036507624⟩⟩,
        ⟨⟨false,124686265502⟩,⟨false,125033554297⟩⟩,
        ⟨⟨true,12603148962⟩,⟨true,12557763077⟩⟩, ⟨⟨false,1295906125⟩,⟨false,1301657614⟩⟩,
        ⟨⟨true,136749113⟩,⟨true,136032690⟩⟩, ⟨⟨false,14466440⟩,⟨false,14555009⟩⟩,
        ⟨⟨true,1565321⟩,⟨true,1554117⟩⟩, ⟨⟨false,168210⟩,⟨false,169970⟩⟩,
        ⟨⟨true,18784⟩,⟨true,18144⟩⟩, ⟨⟨false,1820⟩,⟨false,2332⟩⟩, ⟨⟨true,500⟩,⟨true,5⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14400373350876⟩,⟨false,14414485121985⟩⟩, [
        ⟨⟨false,14338070202829⟩,⟨false,14352205652326⟩⟩,
        ⟨⟨true,1276957558227⟩,⟨true,1274463513890⟩⟩,
        ⟨⟨false,124085926369⟩,⟨false,124432498547⟩⟩,
        ⟨⟨true,12533361720⟩,⟨true,12488118562⟩⟩, ⟨⟨false,1288746411⟩,⟨false,1294476096⟩⟩,
        ⟨⟨true,135967675⟩,⟨true,135254244⟩⟩, ⟨⟨false,14382432⟩,⟨false,14470650⟩⟩,
        ⟨⟨true,1556112⟩,⟨true,1544911⟩⟩, ⟨⟨false,167181⟩,⟨false,168991⟩⟩,
        ⟨⟨true,18689⟩,⟨true,18003⟩⟩, ⟨⟨false,1792⟩,⟨false,2352⟩⟩, ⟨⟨true,513⟩,⟨false,27⟩⟩], [
        ⟨⟨false,14400373350876⟩,⟨false,14414485121985⟩⟩,
        ⟨⟨true,1283231533280⟩,⟨true,1280734228714⟩⟩,
        ⟨⟨false,124733089250⟩,⟨false,125080557999⟩⟩,
        ⟨⟨true,12601437249⟩,⟨true,12556042043⟩⟩, ⟨⟨false,1295969554⟩,⟨false,1301721531⟩⟩,
        ⟨⟨true,136746755⟩,⟨true,136030263⟩⟩, ⟨⟨false,14466507⟩,⟨false,14555124⟩⟩,
        ⟨⟨true,1565337⟩,⟨true,1554085⟩⟩, ⟨⟨false,168194⟩,⟨false,170002⟩⟩,
        ⟨⟨true,18800⟩,⟨true,18112⟩⟩, ⟨⟨false,1804⟩,⟨false,2364⟩⟩, ⟨⟨true,516⟩,⟨false,27⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14421508905887⟩,⟨false,14435634364654⟩⟩, [
        ⟨⟨false,14359178391428⟩,⟨false,14373327583795⟩⟩,
        ⟨⟨true,1275888338100⟩,⟨true,1273392329465⟩⟩,
        ⟨⟨false,124140481773⟩,⟨false,124487225621⟩⟩,
        ⟨⟨true,12530557678⟩,⟨true,12485302175⟩⟩, ⟨⟨false,1288891556⟩,⟨false,1294622095⟩⟩,
        ⟨⟨true,135960133⟩,⟨true,135246601⟩⟩, ⟨⟨false,14382805⟩,⟨false,14471073⟩⟩,
        ⟨⟨true,1556116⟩,⟨true,1544866⟩⟩, ⟨⟨false,167165⟩,⟨false,169023⟩⟩,
        ⟨⟨true,18705⟩,⟨true,17971⟩⟩, ⟨⟨false,1776⟩,⟨false,2384⟩⟩, ⟨⟨true,529⟩,⟨false,59⟩⟩], [
        ⟨⟨false,14421508905887⟩,⟨false,14435634364654⟩⟩,
        ⟨⟨true,1282160906632⟩,⟨true,1279661638705⟩⟩,
        ⟨⟨false,124787717472⟩,⟨false,125135357927⟩⟩,
        ⟨⟨true,12598629412⟩,⟨true,12553221855⟩⟩, ⟨⟨false,1296114897⟩,⟨false,1301867731⟩⟩,
        ⟨⟨true,136739199⟩,⟨true,136022608⟩⟩, ⟨⟨false,14466881⟩,⟨false,14555550⟩⟩,
        ⟨⟨true,1565341⟩,⟨true,1554040⟩⟩, ⟨⟨false,168178⟩,⟨false,170034⟩⟩,
        ⟨⟨true,18816⟩,⟨true,18080⟩⟩, ⟨⟨false,1788⟩,⟨false,2396⟩⟩, ⟨⟨true,532⟩,⟨false,59⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14433607935467⟩,⟨false,14447743311718⟩⟩, [
        ⟨⟨false,14371251023098⟩,⟨false,14385410169027⟩⟩,
        ⟨⟨true,1275092978306⟩,⟨true,1272595555639⟩⟩,
        ⟨⟨false,124193108531⟩,⟨false,124540001326⟩⟩,
        ⟨⟨true,12527060227⟩,⟨true,12481791136⟩⟩, ⟨⟨false,1289124994⟩,⟨false,1294856707⟩⟩,
        ⟨⟨true,135944507⟩,⟨true,135230834⟩⟩, ⟨⟨false,14383835⟩,⟨false,14472158⟩⟩,
        ⟨⟨true,1556069⟩,⟨true,1544771⟩⟩, ⟨⟨false,167149⟩,⟨false,169055⟩⟩,
        ⟨⟨true,18721⟩,⟨true,17939⟩⟩, ⟨⟨false,1760⟩,⟨false,2416⟩⟩, ⟨⟨true,545⟩,⟨false,91⟩⟩], [
        ⟨⟨false,14433607935467⟩,⟨false,14447743311718⟩⟩,
        ⟨⟨true,1281363792449⟩,⟨true,1278863111104⟩⟩,
        ⟨⟨false,124840461332⟩,⟨false,125188250821⟩⟩,
        ⟨⟨true,12595124110⟩,⟨true,12549702949⟩⟩, ⟨⟨false,1296348861⟩,⟨false,1302102873⟩⟩,
        ⟨⟨true,136723535⟩,⟨true,136006805⟩⟩, ⟨⟨false,14467915⟩,⟨false,14556637⟩⟩,
        ⟨⟨true,1565294⟩,⟨true,1553945⟩⟩, ⟨⟨false,168162⟩,⟨false,170066⟩⟩,
        ⟨⟨true,18832⟩,⟨true,18048⟩⟩, ⟨⟨false,1772⟩,⟨false,2428⟩⟩, ⟨⟨true,548⟩,⟨false,91⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14440473356826⟩,⟨false,14454615573347⟩⟩, [
        ⟨⟨false,14378093749408⟩,⟨false,14392259755656⟩⟩,
        ⟨⟨true,1274537437738⟩,⟨true,1272039002101⟩⟩,
        ⟨⟨false,124238341830⟩,⟨false,124585356429⟩⟩,
        ⟨⟨true,12523366551⟩,⟨true,12478084116⟩⟩, ⟨⟨false,1289427485⟩,⟨false,1295160586⟩⟩,
        ⟨⟨true,135919683⟩,⟨true,135205828⟩⟩, ⟨⟨false,14385858⟩,⟨false,14474241⟩⟩,
        ⟨⟨true,1555924⟩,⟨true,1544577⟩⟩, ⟨⟨false,167138⟩,⟨false,169092⟩⟩,
        ⟨⟨true,18737⟩,⟨true,17907⟩⟩, ⟨⟨false,1744⟩,⟨false,2448⟩⟩, ⟨⟨true,561⟩,⟨false,123⟩⟩], [
        ⟨⟨false,14440473356826⟩,⟨false,14454615573347⟩⟩,
        ⟨⟨true,1280806398574⟩,⟨true,1278304704297⟩⟩,
        ⟨⟨false,124885846412⟩,⟨false,125233757847⟩⟩,
        ⟨⟨true,12591417966⟩,⟨true,12545983441⟩⟩, ⟨⟨false,1296652381⟩,⟨false,1302407782⟩⟩,
        ⟨⟨true,136698625⟩,⟨true,135981716⟩⟩, ⟨⟨false,14469946⟩,⟨false,14558727⟩⟩,
        ⟨⟨true,1565149⟩,⟨true,1553751⟩⟩, ⟨⟨false,168151⟩,⟨false,170103⟩⟩,
        ⟨⟨true,18848⟩,⟨true,18016⟩⟩, ⟨⟨false,1756⟩,⟨false,2460⟩⟩, ⟨⟨true,564⟩,⟨false,123⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14444334924325⟩,⟨false,14458481688019⟩⟩, [
        ⟨⟨false,14381937286393⟩,⟨false,14396107848750⟩⟩,
        ⟨⟨true,1274166262443⟩,⟨true,1271667114847⟩⟩,
        ⟨⟨false,124274261091⟩,⟨false,124621371552⟩⟩,
        ⟨⟨true,12519883437⟩,⟨true,12474588851⟩⟩, ⟨⟨false,1289765942⟩,⟨false,1295500521⟩⟩,
        ⟨⟨true,135886748⟩,⟨true,135172679⟩⟩, ⟨⟨false,14389050⟩,⟨false,14477499⟩⟩,
        ⟨⟨true,1555635⟩,⟨true,1544235⟩⟩, ⟨⟨false,167145⟩,⟨false,169147⟩⟩,
        ⟨⟨true,18753⟩,⟨true,17875⟩⟩, ⟨⟨false,1728⟩,⟨false,2480⟩⟩, ⟨⟨true,577⟩,⟨false,155⟩⟩], [
        ⟨⟨false,14444334924325⟩,⟨false,14458481688019⟩⟩,
        ⟨⟨true,1280433474786⟩,⟨true,1277931068079⟩⟩,
        ⟨⟨false,124921935581⟩,⟨false,125269943062⟩⟩,
        ⟨⟨true,12587918304⟩,⟨true,12542471599⟩⟩, ⟨⟨false,1296992449⟩,⟨false,1302749337⟩⟩,
        ⟨⟨true,136665531⟩,⟨true,135948407⟩⟩, ⟨⟨false,14473154⟩,⟨false,14562001⟩⟩,
        ⟨⟨true,1564857⟩,⟨true,1553409⟩⟩, ⟨⟨false,168158⟩,⟨false,170158⟩⟩,
        ⟨⟨true,18864⟩,⟨true,17984⟩⟩, ⟨⟨false,1740⟩,⟨false,2492⟩⟩, ⟨⟨true,580⟩,⟨false,155⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14446487903541⟩,⟨false,14460637602450⟩⟩, [
        ⟨⟨false,14384076755887⟩,⟨false,14398250255619⟩⟩,
        ⟨⟨true,1273926570739⟩,⟨true,1271426933532⟩⟩,
        ⟨⟨false,124301156335⟩,⟨false,124648340103⟩⟩,
        ⟨⟨true,12516860913⟩,⟨true,12471555894⟩⟩, ⟨⟨false,1290106134⟩,⟨false,1295842167⟩⟩,
        ⟨⟨true,135848417⟩,⟨true,135134115⟩⟩, ⟨⟨false,14393358⟩,⟨false,14481876⟩⟩,
        ⟨⟨true,1555169⟩,⟨true,1543717⟩⟩, ⟨⟨false,167176⟩,⟨false,169226⟩⟩,
        ⟨⟨true,18769⟩,⟨true,17843⟩⟩, ⟨⟨false,1712⟩,⟨false,2512⟩⟩, ⟨⟨true,593⟩,⟨false,187⟩⟩], [
        ⟨⟨false,14446487903541⟩,⟨false,14460637602450⟩⟩,
        ⟨⟨true,1280192264803⟩,⟨true,1277689367678⟩⟩,
        ⟨⟨false,124949001721⟩,⟨false,125297082724⟩⟩,
        ⟨⟨true,12584876517⟩,⟨true,12539419340⟩⟩, ⟨⟨false,1297334816⟩,⟨false,1303093167⟩⟩,
        ⟨⟨true,136626955⟩,⟨true,135909597⟩⟩, ⟨⟨false,14477488⟩,⟨false,14566407⟩⟩,
        ⟨⟨true,1564387⟩,⟨true,1552889⟩⟩, ⟨⟨false,168189⟩,⟨false,170239⟩⟩,
        ⟨⟨true,18880⟩,⟨true,17952⟩⟩, ⟨⟨false,1724⟩,⟨false,2524⟩⟩, ⟨⟨true,596⟩,⟨false,187⟩⟩,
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
        (hz : (⟨⟨true,255243770734⟩,⟨true,245426702628⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,255243770734⟩,⟨true,245426702628⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z43B0
