import Discharge.CalEarly.P3Z79D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z79B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z79D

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

private def midA : Iv := ⟨⟨false,22658380467478⟩,⟨false,22660418865186⟩⟩
private def halfA : Iv := ⟨⟨false,4014270895757⟩,⟨false,4014334147513⟩⟩
private def midB : Iv := ⟨⟨false,30722353295826⟩,⟨false,30723404120558⟩⟩
private def halfB : Iv := ⟨⟨false,4048651107858⟩,⟨false,4049701932590⟩⟩
private def midDiff : Iv := ⟨⟨true,8063972828351⟩,⟨true,8062985255370⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140018916089⟩,⟨true,4139963173606⟩⟩,
    ⟨⟨false,132035936561⟩,⟨false,132036861326⟩⟩, ⟨⟨false,1178565812⟩,⟨false,1178656669⟩⟩,
    ⟨⟨true,13614832⟩,⟨true,13614705⟩⟩, ⟨⟨true,1046692⟩,⟨true,1046600⟩⟩,
    ⟨⟨false,10903⟩,⟨false,10908⟩⟩, ⟨⟨false,1360⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139964714221⟩,⟨false,4140017411335⟩⟩,
    ⟨⟨false,128544251496⟩,⟨false,128580260305⟩⟩, ⟨⟨false,1395300298⟩,⟨false,1395970272⟩⟩,
    ⟨⟨true,11321673⟩,⟨true,11309065⟩⟩, ⟨⟨true,1196151⟩,⟨true,1194884⟩⟩,
    ⟨⟨false,4244⟩,⟨false,4268⟩⟩, ⟨⟨false,1747⟩,⟨false,1755⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1833540789869⟩,⟨false,1834144141794⟩⟩, [
        ⟨⟨false,1822023473868⟩,⟨false,1822632859453⟩⟩,
        ⟨⟨true,204473928875⟩,⟨true,204306129228⟩⟩,
        ⟨⟨false,22940636032⟩,⟨false,22970879165⟩⟩, ⟨⟨true,2584123850⟩,⟨true,2579414907⟩⟩,
        ⟨⟨false,290417498⟩,⟨false,291098026⟩⟩, ⟨⟨true,32835899⟩,⟨true,32741856⟩⟩,
        ⟨⟨false,3696184⟩,⟨false,3708825⟩⟩, ⟨⟨true,419474⟩,⟨true,417785⟩⟩,
        ⟨⟨false,47270⟩,⟨false,47516⟩⟩, ⟨⟨true,5409⟩,⟨true,5336⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1833540789869⟩,⟨false,1834144141794⟩⟩,
        ⟨⟨true,205768909933⟩,⟨true,205601131335⟩⟩,
        ⟨⟨false,23086442073⟩,⟨false,23116758325⟩⟩, ⟨⟨true,2600579174⟩,⟨true,2595853318⟩⟩,
        ⟨⟨false,292273231⟩,⟨false,292956668⟩⟩, ⟨⟨true,33046109⟩,⟨true,32951621⟩⟩,
        ⟨⟨false,3719926⟩,⟨false,3732630⟩⟩, ⟨⟨true,422177⟩,⟨true,420475⟩⟩,
        ⟨⟨false,47575⟩,⟨false,47822⟩⟩, ⟨⟨true,5444⟩,⟨true,5370⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3168093394329⟩,⟨false,3169085170345⟩⟩, [
        ⟨⟨false,3150215149503⟩,⟨false,3151217299157⟩⟩,
        ⟨⟨true,334230075345⟩,⟨true,333951490236⟩⟩,
        ⟨⟨false,35618550037⟩,⟨false,35666879415⟩⟩, ⟨⟨true,3828632450⟩,⟨true,3821424500⟩⟩,
        ⟨⟨false,412310435⟩,⟨false,413309254⟩⟩, ⟨⟨true,44858421⟩,⟨true,44725717⟩⟩,
        ⟨⟨false,4876403⟩,⟨false,4893623⟩⟩, ⟨⟨true,536448⟩,⟨true,534200⟩⟩,
        ⟨⟨false,58755⟩,⟨false,59101⟩⟩, ⟨⟨true,6579⟩,⟨true,6449⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3168093394329⟩,⟨false,3169085170345⟩⟩,
        ⟨⟨true,336148158633⟩,⟨true,335869654353⟩⟩,
        ⟨⟨false,35825514731⟩,⟨false,35873948027⟩⟩, ⟨⟨true,3851107335⟩,⟨true,3843875753⟩⟩,
        ⟨⟨false,414758348⟩,⟨false,415761112⟩⟩, ⟨⟨true,45127192⟩,⟨true,44993904⟩⟩,
        ⟨⟨false,4905918⟩,⟨false,4923216⟩⟩, ⟨⟨true,539725⟩,⟨true,537462⟩⟩,
        ⟨⟨false,59116⟩,⟨false,59464⟩⟩, ⟨⟨true,6619⟩,⟨true,6490⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4131401381192⟩,⟨false,4132636958014⟩⟩, [
        ⟨⟨false,4110196572668⟩,⟨false,4111445459857⟩⟩,
        ⟨⟨true,414000022630⟩,⟨true,413648618357⟩⟩,
        ⟨⟨false,42251867977⟩,⟨false,42310733389⟩⟩, ⟨⟨true,4383388164⟩,⟨true,4374917583⟩⟩,
        ⟨⟨false,458609120⟩,⟨false,459746510⟩⟩, ⟨⟨true,48755104⟩,⟨true,48607915⟩⟩,
        ⟨⟨false,5202689⟩,⟨false,5221406⟩⟩, ⟨⟨true,564098⟩,⟨true,561673⟩⟩,
        ⟨⟨false,61052⟩,⟨false,61459⟩⟩, ⟨⟨true,6803⟩,⟨true,6621⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4131401381192⟩,⟨false,4132636958014⟩⟩,
        ⟨⟨true,416195628651⟩,⟨true,415844357362⟩⟩,
        ⟨⟨false,42482051475⟩,⟨false,42541032988⟩⟩, ⟨⟨true,4407812440⟩,⟨true,4399315782⟩⟩,
        ⟨⟨false,461220676⟩,⟨false,462362341⟩⟩, ⟨⟨true,49037700⟩,⟨true,48889892⟩⟩,
        ⟨⟨false,5233368⟩,⟨false,5252164⟩⟩, ⟨⟨true,567473⟩,⟨true,565034⟩⟩,
        ⟨⟨false,61422⟩,⟨false,61831⟩⟩, ⟨⟨true,6843⟩,⟨true,6662⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4820972346477⟩,⟨false,4822356297783⟩⟩, [
        ⟨⟨false,4798149705996⟩,⟨false,4799548832553⟩⟩,
        ⟨⟨true,461075452924⟩,⟨true,460676264050⟩⟩,
        ⟨⟨false,45478848584⟩,⟨false,45543649950⟩⟩, ⟨⟨true,4606243731⟩,⟨true,4597175525⟩⟩,
        ⟨⟨false,473972914⟩,⟨false,475165092⟩⟩, ⟨⟨true,49825684⟩,⟨true,49673708⟩⟩,
        ⟨⟨false,5276863⟩,⟨false,5296013⟩⟩, ⟨⟨true,569335⟩,⟨true,566833⟩⟩,
        ⟨⟨false,61391⟩,⟨false,61850⟩⟩, ⟨⟨true,6852⟩,⟨true,6622⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4820972346477⟩,⟨false,4822356297783⟩⟩,
        ⟨⟨true,463382454237⟩,⟨true,462983431623⟩⟩,
        ⟨⟨false,45716734742⟩,⟨false,45781656676⟩⟩, ⟨⟨true,4631203148⟩,⟨true,4622108068⟩⟩,
        ⟨⟨false,476621663⟩,⟨false,477818211⟩⟩, ⟨⟨true,50110888⟩,⟨true,49958280⟩⟩,
        ⟨⟨false,5307723⟩,⟨false,5326954⟩⟩, ⟨⟨true,572721⟩,⟨true,570206⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62222⟩⟩, ⟨⟨true,6892⟩,⟨true,6663⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5310499869298⟩,⟨false,5311970613104⟩⟩, [
        ⟨⟨false,5286968041165⟩,⟨false,5288455056139⟩⟩,
        ⟨⟨true,487321586679⟩,⟨true,486891022528⟩⟩,
        ⟨⟨false,46893483054⟩,⟨false,46961471901⟩⟩, ⟨⟨true,4683301924⟩,⟨true,4673976473⟩⟩,
        ⟨⟨false,478166833⟩,⟨false,479377854⟩⟩, ⟨⟨true,50057312⟩,⟨true,49903995⟩⟩,
        ⟨⟨false,5289559⟩,⟨false,5308831⟩⟩, ⟨⟨true,570068⟩,⟨true,567515⟩⟩,
        ⟨⟨false,61406⟩,⟨false,61913⟩⟩, ⟨⟨true,6884⟩,⟨true,6606⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5310499869298⟩,⟨false,5311970613104⟩⟩,
        ⟨⟨true,489667073207⟩,⟨true,489236692149⟩⟩,
        ⟨⟨false,47133471730⟩,⟨false,47201582631⟩⟩, ⟨⟨true,4708377017⟩,⟨true,4699024474⟩⟩,
        ⟨⟨false,480821955⟩,⟨false,482037365⟩⟩, ⟨⟨true,50342871⟩,⟨true,50188922⟩⟩,
        ⟨⟨false,5320439⟩,⟨false,5339791⟩⟩, ⟨⟨true,573456⟩,⟨true,570888⟩⟩,
        ⟨⟨false,61778⟩,⟨false,62285⟩⟩, ⟨⟨true,6924⟩,⟨true,6647⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5655135044911⟩,⟨false,5656653856608⟩⟩, [
        ⟨⟨false,5631339694185⟩,⟨false,5632875354494⟩⟩,
        ⟨⟨true,500714205547⟩,⟨true,500262966204⟩⟩,
        ⟨⟨false,47418947732⟩,⟨false,47488521992⟩⟩, ⟨⟨true,4704281470⟩,⟨true,4694860868⟩⟩,
        ⟨⟨false,479005763⟩,⟨false,480221979⟩⟩, ⟨⟨true,50091629⟩,⟨true,49938015⟩⟩,
        ⟨⟨false,5290929⟩,⟨false,5310260⟩⟩, ⟨⟨true,570151⟩,⟨true,567548⟩⟩,
        ⟨⟨false,61390⟩,⟨false,61945⟩⟩, ⟨⟨true,6916⟩,⟨true,6590⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5655135044911⟩,⟨false,5656653856608⟩⟩,
        ⟨⟨true,503070159081⟩,⟨true,502619109296⟩⟩,
        ⟨⟨false,47659357134⟩,⟨false,47729053871⟩⟩, ⟨⟨true,4729373673⟩,⟨true,4719925945⟩⟩,
        ⟨⟨false,481661581⟩,⟨false,482882192⟩⟩, ⟨⟨true,50377218⟩,⟨true,50222973⟩⟩,
        ⟨⟨false,5321811⟩,⟨false,5341222⟩⟩, ⟨⟨true,573539⟩,⟨true,570921⟩⟩,
        ⟨⟨false,61762⟩,⟨false,62317⟩⟩, ⟨⟨true,6956⟩,⟨true,6631⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5895752112617⟩,⟨false,5897295394592⟩⟩, [
        ⟨⟨false,5871885197107⟩,⟨false,5873445577782⟩⟩,
        ⟨⟨true,506492031607⟩,⟨true,506027076527⟩⟩,
        ⟨⟨false,47561463300⟩,⟨false,47631717995⟩⟩, ⟨⟨true,4707930989⟩,⟨true,4698483956⟩⟩,
        ⟨⟨false,479100099⟩,⟨false,480317288⟩⟩, ⟨⟨true,50094191⟩,⟨true,49940502⟩⟩,
        ⟨⟨false,5290972⟩,⟨false,5310352⟩⟩, ⟨⟨true,570183⟩,⟨true,567532⟩⟩,
        ⟨⟨false,61374⟩,⟨false,61977⟩⟩, ⟨⟨true,6948⟩,⟨true,6574⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5895752112617⟩,⟨false,5897295394592⟩⟩,
        ⟨⟨true,508849802857⟩,⟨true,508385038820⟩⟩,
        ⟨⟨false,47801920079⟩,⟨false,47872297340⟩⟩, ⟨⟨true,4733024459⟩,⟨true,4723550291⟩⟩,
        ⟨⟨false,481755952⟩,⟨false,482977534⟩⟩, ⟨⟨true,50379781⟩,⟨true,50225462⟩⟩,
        ⟨⟨false,5321854⟩,⟨false,5341314⟩⟩, ⟨⟨true,573571⟩,⟨true,570905⟩⟩,
        ⟨⟨false,61746⟩,⟨false,62349⟩⟩, ⟨⟨true,6988⟩,⟨true,6615⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6062353109918⟩,⟨false,6063907049069⟩⟩, [
        ⟨⟨false,6038477794348⟩,⟨false,6040048891430⟩⟩,
        ⟨⟨true,508005110856⟩,⟨true,507530970313⟩⟩,
        ⟨⟨false,47578108079⟩,⟨false,47648553706⟩⟩, ⟨⟨true,4708138386⟩,⟨true,4698687848⟩⟩,
        ⟨⟨false,479102727⟩,⟨false,480320015⟩⟩, ⟨⟨true,50094255⟩,⟨true,49940517⟩⟩,
        ⟨⟨false,5290956⟩,⟨false,5310384⟩⟩, ⟨⟨true,570215⟩,⟨true,567516⟩⟩,
        ⟨⟨false,61358⟩,⟨false,62009⟩⟩, ⟨⟨true,6980⟩,⟨true,6558⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6062353109918⟩,⟨false,6063907049069⟩⟩,
        ⟨⟨true,510362984923⟩,⟨true,509889035436⟩⟩,
        ⟨⟨false,47818566192⟩,⟨false,47889134392⟩⟩, ⟨⟨true,4733231874⟩,⟨true,4723754198⟩⟩,
        ⟨⟨false,481758580⟩,⟨false,482980261⟩⟩, ⟨⟨true,50379845⟩,⟨true,50225477⟩⟩,
        ⟨⟨false,5321838⟩,⟨false,5341346⟩⟩, ⟨⟨true,573603⟩,⟨true,570889⟩⟩,
        ⟨⟨false,61730⟩,⟨false,62381⟩⟩, ⟨⟨true,7020⟩,⟨true,6599⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6176747571831⟩,⟨false,6178308786360⟩⟩, [
        ⟨⟨false,6152869150708⟩,⟨false,6154447552665⟩⟩,
        ⟨⟨true,507327798699⟩,⟨true,506847423312⟩⟩,
        ⟨⟨false,47584247883⟩,⟨false,47654776814⟩⟩, ⟨⟨true,4708075623⟩,⟨true,4698623828⟩⟩,
        ⟨⟨false,479103396⟩,⟨false,480320746⟩⟩, ⟨⟨true,50094268⟩,⟨true,49940482⟩⟩,
        ⟨⟨false,5290940⟩,⟨false,5310416⟩⟩, ⟨⟨true,570232⟩,⟨true,567485⟩⟩,
        ⟨⟨false,61342⟩,⟨false,62041⟩⟩, ⟨⟨true,6997⟩,⟨true,6527⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6176747571831⟩,⟨false,6178308786360⟩⟩,
        ⟨⟨true,509685640925⟩,⟨true,509205456884⟩⟩,
        ⟨⟨false,47824706345⟩,⟨false,47895357852⟩⟩, ⟨⟨true,4733169107⟩,⟨true,4723690173⟩⟩,
        ⟨⟨false,481759249⟩,⟨false,482980992⟩⟩, ⟨⟨true,50379858⟩,⟨true,50225442⟩⟩,
        ⟨⟨false,5321822⟩,⟨false,5341378⟩⟩, ⟨⟨true,573620⟩,⟨true,570858⟩⟩,
        ⟨⟨false,61714⟩,⟨false,62413⟩⟩, ⟨⟨true,7037⟩,⟨true,6568⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6254642202697⟩,⟨false,6256211652460⟩⟩, [
        ⟨⟨false,6230745803752⟩,⟨false,6232332523200⟩⟩,
        ⟨⟨true,505693074549⟩,⟨true,505208404191⟩⟩,
        ⟨⟨false,47620030679⟩,⟨false,47690731198⟩⟩, ⟨⟨true,4707262268⟩,⟨true,4697804498⟩⟩,
        ⟨⟨false,479122494⟩,⟨false,480340057⟩⟩, ⟨⟨true,50093828⟩,⟨true,49939991⟩⟩,
        ⟨⟨false,5290930⟩,⟨false,5310454⟩⟩, ⟨⟨true,570248⟩,⟨true,567453⟩⟩,
        ⟨⟨false,61326⟩,⟨false,62073⟩⟩, ⟨⟨true,7013⟩,⟨true,6495⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6254642202697⟩,⟨false,6256211652460⟩⟩,
        ⟨⟨true,508050508006⟩,⟨true,507566030080⟩⟩,
        ⟨⟨false,47860498744⟩,⟨false,47931321840⟩⟩, ⟨⟨true,4732355523⟩,⟨true,4722870608⟩⟩,
        ⟨⟨false,481778350⟩,⟨false,483000308⟩⟩, ⟨⟨true,50379418⟩,⟨true,50224951⟩⟩,
        ⟨⟨false,5321812⟩,⟨false,5341416⟩⟩, ⟨⟨true,573636⟩,⟨true,570826⟩⟩,
        ⟨⟨false,61698⟩,⟨false,62445⟩⟩, ⟨⟨true,7053⟩,⟨true,6536⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6307243242220⟩,⟨false,6308820485210⟩⟩, [
        ⟨⟨false,6283311928092⟩,⟨false,6284906536325⟩⟩,
        ⟨⟨true,503793981940⟩,⟨true,503306316879⟩⟩,
        ⟨⟨false,47689638334⟩,⟨false,47760544294⟩⟩, ⟨⟨true,4704674869⟩,⟨true,4695205893⟩⟩,
        ⟨⟨false,479219948⟩,⟨false,480438117⟩⟩, ⟨⟨true,50090133⟩,⟨true,49936220⟩⟩,
        ⟨⟨false,5291050⟩,⟨false,5310623⟩⟩, ⟨⟨true,570264⟩,⟨true,567421⟩⟩,
        ⟨⟨false,61310⟩,⟨false,62105⟩⟩, ⟨⟨true,7029⟩,⟨true,6463⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6307243242220⟩,⟨false,6308820485210⟩⟩,
        ⟨⟨true,506150117557⟩,⟨true,505662646675⟩⟩,
        ⟨⟨false,47930155304⟩,⟨false,48001183826⟩⟩, ⟨⟨true,4729766258⟩,⟨true,4720270136⟩⟩,
        ⟨⟨false,481875876⟩,⟨false,483098443⟩⟩, ⟨⟨true,50375719⟩,⟨true,50221180⟩⟩,
        ⟨⟨false,5321932⟩,⟨false,5341585⟩⟩, ⟨⟨true,573652⟩,⟨true,570794⟩⟩,
        ⟨⟨false,61682⟩,⟨false,62477⟩⟩, ⟨⟨true,7069⟩,⟨true,6504⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6342469410785⟩,⟨false,6344053378559⟩⟩, [
        ⟨⟨false,6318491289978⟩,⟨false,6320092711196⟩⟩,
        ⟨⟨true,501988231622⟩,⟨true,501498456505⟩⟩,
        ⟨⟨false,47782998013⟩,⟨false,47854107167⟩⟩, ⟨⟨true,4699813231⟩,⟨true,4690329050⟩⟩,
        ⟨⟨false,479474880⟩,⟨false,480694132⟩⟩, ⟨⟨true,50076696⟩,⟨true,49922668⟩⟩,
        ⟨⟨false,5291744⟩,⟨false,5311368⟩⟩, ⟨⟨true,570249⟩,⟨true,567358⟩⟩,
        ⟨⟨false,61294⟩,⟨false,62137⟩⟩, ⟨⟨true,7045⟩,⟨true,6431⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6342469410785⟩,⟨false,6344053378559⟩⟩,
        ⟨⟨true,504341929914⟩,⟨true,503852351012⟩⟩,
        ⟨⟨false,48023642810⟩,⟨false,48094874526⟩⟩, ⟨⟨true,4724897869⟩,⟨true,4715386537⟩⟩,
        ⟨⟨false,482131169⟩,⟨false,483354814⟩⟩, ⟨⟨true,50362263⟩,⟨true,50207607⟩⟩,
        ⟨⟨false,5322627⟩,⟨false,5342330⟩⟩, ⟨⟨true,573637⟩,⟨true,570731⟩⟩,
        ⟨⟨false,61666⟩,⟨false,62509⟩⟩, ⟨⟨true,7085⟩,⟨true,6472⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6365864287927⟩,⟨false,6367453729167⟩⟩, [
        ⟨⟨false,6341834038872⟩,⟨false,6343441005754⟩⟩,
        ⟨⟨true,500433677361⟩,⟨true,499942403692⟩⟩,
        ⟨⟨false,47886972877⟩,⟨false,47958264775⟩⟩, ⟨⟨true,4692828740⟩,⟨true,4683326972⟩⟩,
        ⟨⟨false,479946065⟩,⟨false,481166885⟩⟩, ⟨⟨true,50044797⟩,⟨true,49890592⟩⟩,
        ⟨⟨false,5293891⟩,⟨false,5313575⟩⟩, ⟨⟨true,570126⟩,⟨true,567186⟩⟩,
        ⟨⟨false,61280⟩,⟨false,62171⟩⟩, ⟨⟨true,7061⟩,⟨true,6399⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6365864287927⟩,⟨false,6367453729167⟩⟩,
        ⟨⟨true,502783874041⟩,⟨true,502292798526⟩⟩,
        ⟨⟨false,48127853907⟩,⟨false,48199268410⟩⟩, ⟨⟨true,4717897369⟩,⟨true,4708368442⟩⟩,
        ⟨⟨false,482603443⟩,⟨false,483828658⟩⟩, ⟨⟨true,50330289⟩,⟨true,50175459⟩⟩,
        ⟨⟨false,5324779⟩,⟨false,5344542⟩⟩, ⟨⟨true,573513⟩,⟨true,570557⟩⟩,
        ⟨⟨false,61652⟩,⟨false,62543⟩⟩, ⟨⟨true,7101⟩,⟨true,6440⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6381272789454⟩,⟨false,6382866503909⟩⟩, [
        ⟨⟨false,6357190700529⟩,⟨false,6358801995030⟩⟩,
        ⟨⟨true,499175540211⟩,⟨true,498683186547⟩⟩,
        ⟨⟨false,47990344061⟩,⟨false,48061791452⟩⟩, ⟨⟨true,4684310916⟩,⟨true,4674790958⟩⟩,
        ⟨⟨false,480649953⟩,⟨false,481872730⟩⟩, ⟨⟨true,49986485⟩,⟨true,49832035⟩⟩,
        ⟨⟨false,5298718⟩,⟨false,5318466⟩⟩, ⟨⟨true,569747⟩,⟨true,566757⟩⟩,
        ⟨⟨false,61290⟩,⟨false,62229⟩⟩, ⟨⟨true,7077⟩,⟨true,6367⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6381272789454⟩,⟨false,6382866503909⟩⟩,
        ⟨⟨true,501521465217⟩,⟨true,501029311518⟩⟩,
        ⟨⟨false,48231578087⟩,⟨false,48303148173⟩⟩, ⟨⟨true,4709350292⟩,⟨true,4699803147⟩⟩,
        ⟨⟨false,483309764⟩,⟨false,484536940⟩⟩, ⟨⟨true,50271773⟩,⟨true,50116701⟩⟩,
        ⟨⟨false,5329620⟩,⟨false,5349450⟩⟩, ⟨⟨true,573132⟩,⟨true,570124⟩⟩,
        ⟨⟨false,61662⟩,⟨false,62601⟩⟩, ⟨⟨true,7117⟩,⟨true,6408⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6391337106711⟩,⟨false,6392934051901⟩⟩, [
        ⟨⟨false,6367207319695⟩,⟨false,6368821883257⟩⟩,
        ⟨⟨true,498200708781⟩,⟨true,497707563654⟩⟩,
        ⟨⟨false,48085410086⟩,⟨false,48156985026⟩⟩, ⟨⟨true,4675020907⟩,⟨true,4665483448⟩⟩,
        ⟨⟨false,481559665⟩,⟨false,482784646⟩⟩, ⟨⟨true,49897239⟩,⟨true,49742486⟩⟩,
        ⟨⟨false,5307471⟩,⟨false,5327297⟩⟩, ⟨⟨true,568906⟩,⟨true,565863⟩⟩,
        ⟨⟨false,61351⟩,⟨false,62338⟩⟩, ⟨⟨true,7093⟩,⟨true,6335⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6391337106711⟩,⟨false,6392934051901⟩⟩,
        ⟨⟨true,500541972553⟩,⟨true,500049028720⟩⟩,
        ⟨⟨false,48327100555⟩,⟨false,48398798317⟩⟩, ⟨⟨true,4700015496⟩,⟨true,4690450812⟩⟩,
        ⟨⟨false,484223878⟩,⟨false,485453269⟩⟩, ⟨⟨true,50182096⟩,⟨true,50026716⟩⟩,
        ⟨⟨false,5338417⟩,⟨false,5358324⟩⟩, ⟨⟨true,572285⟩,⟨true,569227⟩⟩,
        ⟨⟨false,61723⟩,⟨false,62710⟩⟩, ⟨⟨true,7133⟩,⟨true,6376⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6397856279720⟩,⟨false,6399455604413⟩⟩, [
        ⟨⟨false,6373685064090⟩,⟨false,6375302032489⟩⟩,
        ⟨⟨true,497470165076⟩,⟨true,496976442349⟩⟩,
        ⟨⟨false,48167925844⟩,⟨false,48239602562⟩⟩, ⟨⟨true,4665686323⟩,⟨true,4656132917⟩⟩,
        ⟨⟨false,482617267⟩,⟨false,483844579⟩⟩, ⟨⟨true,49777247⟩,⟨true,49622133⟩⟩,
        ⟨⟨false,5321088⟩,⟨false,5341003⟩⟩, ⟨⟨true,567378⟩,⟨true,564280⟩⟩,
        ⟨⟨false,61505⟩,⟨false,62540⟩⟩, ⟨⟨true,7097⟩,⟨true,6291⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6397856279720⟩,⟨false,6399455604413⟩⟩,
        ⟨⟨true,499806742119⟩,⟨true,499313221481⟩⟩,
        ⟨⟨false,48410147321⟩,⟨false,48481947036⟩⟩, ⟨⟨true,4690620652⟩,⟨true,4681039977⟩⟩,
        ⟨⟨false,485288329⟩,⟨false,486520057⟩⟩, ⟨⟨true,50061320⟩,⟨true,49905582⟩⟩,
        ⟨⟨false,5352123⟩,⟨false,5372118⟩⟩, ⟨⟨true,570746⟩,⟨true,567635⟩⟩,
        ⟨⟨false,61877⟩,⟨false,62912⟩⟩, ⟨⟨true,7137⟩,⟨true,6332⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5172545157031⟩,⟨false,5178774445911⟩⟩, [
        ⟨⟨false,5141764232088⟩,⟨false,5147998380384⟩⟩,
        ⟨⟨true,562096149245⟩,⟨true,560985538198⟩⟩,
        ⟨⟨false,61288156070⟩,⟨false,61457167788⟩⟩, ⟨⟨true,6728502609⟩,⟨true,6704725620⟩⟩,
        ⟨⟨false,734443442⟩,⟨false,737635209⟩⟩, ⟨⟨true,80971990⟩,⟨true,80556586⟩⟩,
        ⟨⟨false,8847088⟩,⟨false,8900007⟩⟩, ⟨⟨true,979500⟩,⟨true,972839⟩⟩,
        ⟨⟨false,107092⟩,⟨false,107950⟩⟩, ⟨⟨true,11930⟩,⟨true,11783⟩⟩,
        ⟨⟨false,1278⟩,⟨false,1341⟩⟩, ⟨⟨true,172⟩,⟨true,118⟩⟩], [
        ⟨⟨false,5172545157031⟩,⟨false,5178774445911⟩⟩,
        ⟨⟨true,565465626765⟩,⟨true,564352897398⟩⟩,
        ⟨⟨false,61657023361⟩,⟨false,61826561300⟩⟩, ⟨⟨true,6769052133⟩,⟨true,6745184729⟩⟩,
        ⟨⟨false,738886887⟩,⟨false,742092222⟩⟩, ⟨⟨true,81462509⟩,⟨true,81045207⟩⟩,
        ⟨⟨false,8900883⟩,⟨false,8954059⟩⟩, ⟨⟨true,985464⟩,⟨true,978771⟩⟩,
        ⟨⟨false,107748⟩,⟨false,108608⟩⟩, ⟨⟨true,12003⟩,⟨true,11857⟩⟩,
        ⟨⟨false,1284⟩,⟨false,1347⟩⟩, ⟨⟨true,173⟩,⟨true,119⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8454952814530⟩,⟨false,8464647209551⟩⟩, [
        ⟨⟨false,8409322993319⟩,⟨false,8419028373183⟩⟩,
        ⟨⟨true,873317351839⟩,⟨true,871617162417⟩⟩,
        ⟨⟨false,90871516568⟩,⟨false,91121807016⟩⟩, ⟨⟨true,9561098885⟩,⟨true,9527130616⟩⟩,
        ⟨⟨false,1004186368⟩,⟨false,1008588867⟩⟩, ⟨⟨true,106935172⟩,⟨true,106380795⟩⟩,
        ⟨⟨false,11323566⟩,⟨false,11392088⟩⟩, ⟨⟨true,1219116⟩,⟨true,1210707⟩⟩,
        ⟨⟨false,129961⟩,⟨false,131042⟩⟩, ⟨⟨true,14178⟩,⟨true,13964⟩⟩,
        ⟨⟨false,1465⟩,⟨false,1581⟩⟩, ⟨⟨true,218⟩,⟨true,113⟩⟩], [
        ⟨⟨false,8454952814530⟩,⟨false,8464647209551⟩⟩,
        ⟨⟨true,878104137675⟩,⟨true,876401193324⟩⟩,
        ⟨⟨false,91375779050⟩,⟨false,91626775107⟩⟩, ⟨⟨true,9614639468⟩,⟨true,9580552074⟩⟩,
        ⟨⟨false,1009872887⟩,⟨false,1014292828⟩⟩, ⟨⟨true,107545580⟩,⟨true,106988825⟩⟩,
        ⟨⟨false,11388846⟩,⟨false,11457688⟩⟩, ⟨⟨true,1226195⟩,⟨true,1217747⟩⟩,
        ⟨⟨false,130726⟩,⟨false,131805⟩⟩, ⟨⟨true,14263⟩,⟨true,14050⟩⟩,
        ⟨⟨false,1471⟩,⟨false,1589⟩⟩, ⟨⟨true,219⟩,⟨true,114⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10520342586609⟩,⟨false,10531910476888⟩⟩, [
        ⟨⟨false,10467928630660⟩,⟨false,10479512302434⟩⟩,
        ⟨⟨true,1040259036512⟩,⟨true,1038251800013⟩⟩,
        ⟨⟨false,104393623480⟩,⟨false,104681659240⟩⟩,
        ⟨⟨true,10665235060⟩,⟨true,10627132020⟩⟩, ⟨⟨false,1093886255⟩,⟨false,1098714442⟩⟩,
        ⟨⟨true,114309282⟩,⟨true,113712704⟩⟩, ⟨⟨false,11924232⟩,⟨false,11996864⟩⟩,
        ⟨⟨true,1268841⟩,⟨true,1260013⟩⟩, ⟨⟨false,133996⟩,⟨false,135160⟩⟩,
        ⟨⟨true,14540⟩,⟨true,14273⟩⟩, ⟨⟨false,1466⟩,⟨false,1634⟩⟩, ⟨⟨true,250⟩,⟨true,97⟩⟩], [
        ⟨⟨false,10520342586609⟩,⟨false,10531910476888⟩⟩,
        ⟨⟨true,1045597847743⟩,⟨true,1043587712977⟩⟩,
        ⟨⟨false,104942889641⟩,⟨false,105231687027⟩⟩,
        ⟨⟨true,10722462470⟩,⟨true,10684232029⟩⟩, ⟨⟨false,1099874153⟩,⟨false,1104720763⟩⟩,
        ⟨⟨true,114944542⟩,⟨true,114345482⟩⟩, ⟨⟨false,11991549⟩,⟨false,12064510⟩⟩,
        ⟨⟨true,1276090⟩,⟨true,1267220⟩⟩, ⟨⟨false,134776⟩,⟨false,135937⟩⟩,
        ⟨⟨true,14628⟩,⟨true,14359⟩⟩, ⟨⟨false,1474⟩,⟨false,1642⟩⟩, ⟨⟨true,251⟩,⟨true,98⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11808986137331⟩,⟨false,11821531579750⟩⟩, [
        ⟨⟨false,11753688612729⟩,⟨false,11766252928241⟩⟩,
        ⟨⟨true,1126233014655⟩,⟨true,1124068440003⟩⟩,
        ⟨⟨false,110142706873⟩,⟨false,110447589880⟩⟩,
        ⟨⟨true,11053353037⟩,⟨true,11013682893⟩⟩, ⟨⟨false,1119969110⟩,⟨false,1124933077⟩⟩,
        ⟨⟨true,116086605⟩,⟨true,115478721⟩⟩, ⟨⟨false,12044192⟩,⟨false,12117764⟩⟩,
        ⟨⟨true,1277111⟩,⟨true,1268170⟩⟩, ⟨⟨false,134530⟩,⟨false,135749⟩⟩,
        ⟨⟨true,14603⟩,⟨true,14286⟩⟩, ⟨⟨false,1450⟩,⟨false,1666⟩⟩, ⟨⟨true,282⟩,⟨true,81⟩⟩], [
        ⟨⟨false,11808986137331⟩,⟨false,11821531579750⟩⟩,
        ⟨⟨true,1131765719502⟩,⟨true,1129598236383⟩⟩,
        ⟨⟨false,110705055565⟩,⟨false,111010715938⟩⟩,
        ⟨⟨true,11111468363⟩,⟨true,11071668705⟩⟩, ⟨⟨false,1126017184⟩,⟨false,1130999787⟩⟩,
        ⟨⟨true,116725987⟩,⟨true,116115601⟩⟩, ⟨⟨false,12111788⟩,⟨false,12185693⟩⟩,
        ⟨⟨true,1284377⟩,⟨true,1275397⟩⟩, ⟨⟨false,135312⟩,⟨false,136526⟩⟩,
        ⟨⟨true,14691⟩,⟨true,14372⟩⟩, ⟨⟨false,1458⟩,⟨false,1674⟩⟩, ⟨⟨true,283⟩,⟨true,82⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12606218396543⟩,⟨false,12619250277254⟩⟩, [
        ⟨⟨false,12549815225222⟩,⟨false,12562867694292⟩⟩,
        ⟨⟨true,1168078276843⟩,⟨true,1165834256427⟩⟩,
        ⟨⟨false,112347157131⟩,⟨false,112659163295⟩⟩,
        ⟨⟨true,11170932339⟩,⟨true,11130723683⟩⟩, ⟨⟨false,1126218447⟩,⟨false,1131220015⟩⟩,
        ⟨⟨true,116424620⟩,⟨true,115814199⟩⟩, ⟨⟨false,12062281⟩,⟨false,12136048⟩⟩,
        ⟨⟨true,1278129⟩,⟨true,1269128⟩⟩, ⟨⟨false,134558⟩,⟨false,135827⟩⟩,
        ⟨⟨true,14635⟩,⟨true,14270⟩⟩, ⟨⟨false,1434⟩,⟨false,1698⟩⟩, ⟨⟨true,314⟩,⟨true,65⟩⟩], [
        ⟨⟨false,12606218396543⟩,⟨false,12619250277254⟩⟩,
        ⟨⟨true,1173669673568⟩,⟨true,1171422754959⟩⟩,
        ⟨⟨false,112912640215⟩,⟨false,113225427628⟩⟩,
        ⟨⟨true,11229216389⟩,⟨true,11188877765⟩⟩, ⟨⟨false,1132275600⟩,⟨false,1137295845⟩⟩,
        ⟨⟨true,117064496⟩,⟨true,116451573⟩⟩, ⟨⟨false,12129901⟩,⟨false,12204003⟩⟩,
        ⟨⟨true,1285397⟩,⟨true,1276357⟩⟩, ⟨⟨false,135340⟩,⟨false,136604⟩⟩,
        ⟨⟨true,14723⟩,⟨true,14356⟩⟩, ⟨⟨false,1442⟩,⟨false,1706⟩⟩, ⟨⟨true,315⟩,⟨true,66⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13095273953909⟩,⟨false,13108531678811⟩⟩, [
        ⟨⟨false,13038510739193⟩,⟨false,13051789867482⟩⟩,
        ⟨⟨true,1186736283816⟩,⟨true,1184452476539⟩⟩,
        ⟨⟨false,113064761734⟩,⟨false,113379550331⟩⟩,
        ⟨⟨true,11199056263⟩,⟨true,11158688586⟩⟩, ⟨⟨false,1127319506⟩,⟨false,1132329433⟩⟩,
        ⟨⟨true,116468822⟩,⟨true,115857953⟩⟩, ⟨⟨false,12064015⟩,⟨false,12137845⟩⟩,
        ⟨⟨true,1278225⟩,⟨true,1269174⟩⟩, ⟨⟨false,134542⟩,⟨false,135859⟩⟩,
        ⟨⟨true,14667⟩,⟨true,14254⟩⟩, ⟨⟨false,1418⟩,⟨false,1730⟩⟩, ⟨⟨true,346⟩,⟨true,49⟩⟩], [
        ⟨⟨false,13095273953909⟩,⟨false,13108531678811⟩⟩,
        ⟨⟨true,1192341705201⟩,⟨true,1190055005740⟩⟩,
        ⟨⟨false,113630797252⟩,⟨false,113946367906⟩⟩,
        ⟨⟨true,11257362347⟩,⟨true,11216864628⟩⟩, ⟨⟨false,1133377540⟩,⟨false,1138406147⟩⟩,
        ⟨⟨true,117108733⟩,⟨true,116495361⟩⟩, ⟨⟨false,12131635⟩,⟨false,12205804⟩⟩,
        ⟨⟨true,1285493⟩,⟨true,1276403⟩⟩, ⟨⟨false,135324⟩,⟨false,136636⟩⟩,
        ⟨⟨true,14755⟩,⟨true,14340⟩⟩, ⟨⟨false,1426⟩,⟨false,1738⟩⟩, ⟨⟨true,347⟩,⟨true,50⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13392750552831⟩,⟨false,13406101537685⟩⟩, [
        ⟨⟨false,13335901189553⟩,⟨false,13349273885843⟩⟩,
        ⟨⟨true,1193790698827⟩,⟨true,1191486885772⟩⟩,
        ⟨⟨false,113236252093⟩,⟨false,113551982989⟩⟩,
        ⟨⟨true,11203385666⟩,⟨true,11162982453⟩⟩, ⟨⟨false,1127429507⟩,⟨false,1132440697⟩⟩,
        ⟨⟨true,116471755⟩,⟨true,115860808⟩⟩, ⟨⟨false,12064069⟩,⟨false,12137947⟩⟩,
        ⟨⟨true,1278257⟩,⟨true,1269158⟩⟩, ⟨⟨false,134526⟩,⟨false,135891⟩⟩,
        ⟨⟨true,14699⟩,⟨true,14238⟩⟩, ⟨⟨false,1402⟩,⟨false,1762⟩⟩, ⟨⟨true,378⟩,⟨true,33⟩⟩], [
        ⟨⟨false,13392750552831⟩,⟨false,13406101537685⟩⟩,
        ⟨⟨true,1199398275661⟩,⟨true,1197091571857⟩⟩,
        ⟨⟨false,113802342870⟩,⟨false,114118855960⟩⟩,
        ⟨⟨true,11261693200⟩,⟨true,11221159939⟩⟩, ⟨⟨false,1133487579⟩,⟨false,1138517449⟩⟩,
        ⟨⟨true,117111667⟩,⟨true,116498216⟩⟩, ⟨⟨false,12131689⟩,⟨false,12205906⟩⟩,
        ⟨⟨true,1285525⟩,⟨true,1276387⟩⟩, ⟨⟨false,135308⟩,⟨false,136668⟩⟩,
        ⟨⟨true,14787⟩,⟨true,14324⟩⟩, ⟨⟨false,1410⟩,⟨false,1770⟩⟩, ⟨⟨true,379⟩,⟨true,34⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13572169659551⟩,⟨false,13585550298680⟩⟩, [
        ⟨⟨false,13515311179116⟩,⟨false,13528713592879⟩⟩,
        ⟨⟨true,1195438940722⟩,⟨true,1193124831603⟩⟩,
        ⟨⟨false,113254315327⟩,⟨false,113570260628⟩⟩,
        ⟨⟨true,11203608889⟩,⟨true,11163201768⟩⟩, ⟨⟨false,1127432303⟩,⟨false,1132443598⟩⟩,
        ⟨⟨true,116471821⟩,⟨true,115860824⟩⟩, ⟨⟨false,12064053⟩,⟨false,12137979⟩⟩,
        ⟨⟨true,1278289⟩,⟨true,1269142⟩⟩, ⟨⟨false,134510⟩,⟨false,135923⟩⟩,
        ⟨⟨true,14731⟩,⟨true,14222⟩⟩, ⟨⟨false,1386⟩,⟨false,1794⟩⟩, ⟨⟨true,410⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13572169659551⟩,⟨false,13585550298680⟩⟩,
        ⟨⟨true,1201046628199⟩,⟨true,1198729628320⟩⟩,
        ⟨⟨false,113820407525⟩,⟨false,114137135026⟩⟩,
        ⟨⟨true,11261916442⟩,⟨true,11221379275⟩⟩, ⟨⟨false,1133490375⟩,⟨false,1138520351⟩⟩,
        ⟨⟨true,117111733⟩,⟨true,116498232⟩⟩, ⟨⟨false,12131673⟩,⟨false,12205938⟩⟩,
        ⟨⟨true,1285557⟩,⟨true,1276371⟩⟩, ⟨⟨false,135292⟩,⟨false,136700⟩⟩,
        ⟨⟨true,14819⟩,⟨true,14308⟩⟩, ⟨⟨false,1394⟩,⟨false,1802⟩⟩, ⟨⟨true,411⟩,⟨true,18⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13679463724197⟩,⟨false,13692861097126⟩⟩, [
        ⟨⟨false,13622602694286⟩,⟨false,13636021867942⟩⟩,
        ⟨⟨true,1194857318413⟩,⟨true,1192537247215⟩⟩,
        ⟨⟨false,113259351836⟩,⟨false,113575369626⟩⟩,
        ⟨⟨true,11203559758⟩,⟨true,11163151597⟩⟩, ⟨⟨false,1127432799⟩,⟨false,1132444152⟩⟩,
        ⟨⟨true,116471836⟩,⟨true,115860791⟩⟩, ⟨⟨false,12064037⟩,⟨false,12138011⟩⟩,
        ⟨⟨true,1278306⟩,⟨true,1269111⟩⟩, ⟨⟨false,134494⟩,⟨false,135955⟩⟩,
        ⟨⟨true,14748⟩,⟨true,14191⟩⟩, ⟨⟨false,1370⟩,⟨false,1826⟩⟩, ⟨⟨true,427⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13679463724197⟩,⟨false,13692861097126⟩⟩,
        ⟨⟨true,1200464980951⟩,⟨true,1198142019221⟩⟩,
        ⟨⟨false,113825444296⟩,⟨false,114142244286⟩⟩,
        ⟨⟨true,11261867307⟩,⟨true,11221329100⟩⟩, ⟨⟨false,1133490871⟩,⟨false,1138520905⟩⟩,
        ⟨⟨true,117111748⟩,⟨true,116498199⟩⟩, ⟨⟨false,12131657⟩,⟨false,12205970⟩⟩,
        ⟨⟨true,1285574⟩,⟨true,1276340⟩⟩, ⟨⟨false,135276⟩,⟨false,136732⟩⟩,
        ⟨⟨true,14836⟩,⟨true,14277⟩⟩, ⟨⟨false,1378⟩,⟨false,1834⟩⟩, ⟨⟨true,428⟩,⟨false,13⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13743079907947⟩,⟨false,13756497268229⟩⟩, [
        ⟨⟨false,13686205384137⟩,⟨false,13699644613164⟩⟩,
        ⟨⟨true,1193578567386⟩,⟨true,1191254511858⟩⟩,
        ⟨⟨false,113286193554⟩,⟨false,113602360846⟩⟩,
        ⟨⟨true,11202973851⟩,⟨true,11162560832⟩⟩, ⟨⟨false,1127446017⟩,⟨false,1132457552⟩⟩,
        ⟨⟨true,116471552⟩,⟨true,115860456⟩⟩, ⟨⟨false,12064023⟩,⟨false,12138045⟩⟩,
        ⟨⟨true,1278322⟩,⟨true,1269079⟩⟩, ⟨⟨false,134478⟩,⟨false,135987⟩⟩,
        ⟨⟨true,14764⟩,⟨true,14159⟩⟩, ⟨⟨false,1354⟩,⟨false,1858⟩⟩, ⟨⟨true,443⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13743079907947⟩,⟨false,13756497268229⟩⟩,
        ⟨⟨true,1199185935332⟩,⟨true,1196858990053⟩⟩,
        ⟨⟨false,113852292673⟩,⟨false,114169242159⟩⟩,
        ⟨⟨true,11261281247⟩,⟨true,11220738180⟩⟩, ⟨⟨false,1133504096⟩,⟨false,1138534311⟩⟩,
        ⟨⟨true,117111464⟩,⟨true,116497863⟩⟩, ⟨⟨false,12131643⟩,⟨false,12206004⟩⟩,
        ⟨⟨true,1285590⟩,⟨true,1276308⟩⟩, ⟨⟨false,135260⟩,⟨false,136764⟩⟩,
        ⟨⟨true,14852⟩,⟨true,14245⟩⟩, ⟨⟨false,1362⟩,⟨false,1866⟩⟩, ⟨⟨true,444⟩,⟨false,45⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13780480617589⟩,⟨false,13793915813593⟩⟩, [
        ⟨⟨false,13723582950705⟩,⟨false,13737040085061⟩⟩,
        ⟨⟨true,1192275268227⟩,⟨true,1189948433229⟩⟩,
        ⟨⟨false,113332307015⟩,⟨false,113648650303⟩⟩,
        ⟨⟨true,11201318629⟩,⟨true,11160896658⟩⟩, ⟨⟨false,1127506235⟩,⟨false,1132518234⟩⟩,
        ⟨⟨true,116469353⟩,⟨true,115858191⟩⟩, ⟨⟨false,12064080⟩,⟨false,12138151⟩⟩,
        ⟨⟨true,1278338⟩,⟨true,1269047⟩⟩, ⟨⟨false,134462⟩,⟨false,136019⟩⟩,
        ⟨⟨true,14780⟩,⟨true,14127⟩⟩, ⟨⟨false,1338⟩,⟨false,1890⟩⟩, ⟨⟨true,459⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13780480617589⟩,⟨false,13793915813593⟩⟩,
        ⟨⟨true,1197881805530⟩,⟨true,1195552081818⟩⟩,
        ⟨⟨false,113898436367⟩,⟨false,114215561853⟩⟩,
        ⟨⟨true,11259624910⟩,⟨true,11219072890⟩⟩, ⟨⟨false,1133564356⟩,⟨false,1138595033⟩⟩,
        ⟨⟨true,117109265⟩,⟨true,116495596⟩⟩, ⟨⟨false,12131700⟩,⟨false,12206110⟩⟩,
        ⟨⟨true,1285606⟩,⟨true,1276276⟩⟩, ⟨⟨false,135244⟩,⟨false,136796⟩⟩,
        ⟨⟨true,14868⟩,⟨true,14213⟩⟩, ⟨⟨false,1346⟩,⟨false,1898⟩⟩, ⟨⟨true,460⟩,⟨false,77⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13802283423380⟩,⟨false,13815732661480⟩⟩, [
        ⟨⟨false,13745358569170⟩,⟨false,13758829800078⟩⟩,
        ⟨⟨true,1191192803788⟩,⟨true,1188863987644⟩⟩,
        ⟨⟨false,113386507551⟩,⟨false,113703020556⟩⟩,
        ⟨⟨true,11198584870⟩,⟨true,11158150931⟩⟩, ⟨⟨false,1127645095⟩,⟨false,1132657909⟩⟩,
        ⟨⟨true,116462272⟩,⟨true,115851013⟩⟩, ⟨⟨false,12064422⟩,⟨false,12138544⟩⟩,
        ⟨⟨true,1278344⟩,⟨true,1269005⟩⟩, ⟨⟨false,134446⟩,⟨false,136051⟩⟩,
        ⟨⟨true,14796⟩,⟨true,14095⟩⟩, ⟨⟨false,1322⟩,⟨false,1922⟩⟩, ⟨⟨true,475⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13802283423380⟩,⟨false,13815732661480⟩⟩,
        ⟨⟨true,1196797969882⟩,⟨true,1194466265924⟩⟩,
        ⟨⟨false,113952706564⟩,⟨false,114270001805⟩⟩,
        ⟨⟨true,11256887588⟩,⟨true,11216323592⟩⟩, ⟨⟨false,1133703397⟩,⟨false,1138734891⟩⟩,
        ⟨⟨true,117102175⟩,⟨true,116488408⟩⟩, ⟨⟨false,12132042⟩,⟨false,12206503⟩⟩,
        ⟨⟨true,1285612⟩,⟨true,1276234⟩⟩, ⟨⟨false,135228⟩,⟨false,136828⟩⟩,
        ⟨⟨true,14884⟩,⟨true,14181⟩⟩, ⟨⟨false,1330⟩,⟨false,1930⟩⟩, ⟨⟨true,476⟩,⟨false,109⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13814886171097⟩,⟨false,13828345689173⟩⟩, [
        ⟨⟨false,13757934855411⟩,⟨false,13771416402273⟩⟩,
        ⟨⟨true,1190380021918⟩,⟨true,1188049766201⟩⟩,
        ⟨⟨false,113439263656⟩,⟨false,113755925527⟩⟩,
        ⟨⟨true,11195145569⟩,⟨true,11154698322⟩⟩, ⟨⟨false,1127870276⟩,⟨false,1132884221⟩⟩,
        ⟨⟨true,116447486⟩,⟨true,115836095⟩⟩, ⟨⟨false,12065374⟩,⟨false,12139554⟩⟩,
        ⟨⟨true,1278303⟩,⟨true,1268916⟩⟩, ⟨⟨false,134430⟩,⟨false,136083⟩⟩,
        ⟨⟨true,14812⟩,⟨true,14063⟩⟩, ⟨⟨false,1306⟩,⟨false,1954⟩⟩, ⟨⟨true,491⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13814886171097⟩,⟨false,13828345689173⟩⟩,
        ⟨⟨true,1195983462881⟩,⟨true,1193650319946⟩⟩,
        ⟨⟨false,114005575622⟩,⟨false,114323019815⟩⟩,
        ⟨⟨true,11253440860⟩,⟨true,11212863543⟩⟩, ⟨⟨false,1133929067⟩,⟨false,1138961697⟩⟩,
        ⟨⟨true,117087357⟩,⟨true,116473458⟩⟩, ⟨⟨false,12132998⟩,⟨false,12207514⟩⟩,
        ⟨⟨true,1285571⟩,⟨true,1276145⟩⟩, ⟨⟨false,135212⟩,⟨false,136860⟩⟩,
        ⟨⟨true,14900⟩,⟨true,14149⟩⟩, ⟨⟨false,1314⟩,⟨false,1962⟩⟩, ⟨⟨true,492⟩,⟨false,141⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13822109516967⟩,⟨false,13835576199266⟩⟩, [
        ⟨⟨false,13765135233202⟩,⟨false,13778623964528⟩⟩,
        ⟨⟨true,1189806709289⟩,⟨true,1187475411403⟩⟩,
        ⟨⟨false,113485044210⟩,⟨false,113801829155⟩⟩,
        ⟨⟨true,11191479276⟩,⟨true,11151018814⟩⟩, ⟨⟨false,1128164736⟩,⟨false,1133180030⟩⟩,
        ⟨⟨true,116423790⟩,⟨true,115812222⟩⟩, ⟨⟨false,12067266⟩,⟨false,12141505⟩⟩,
        ⟨⟨true,1278172⟩,⟨true,1268737⟩⟩, ⟨⟨false,134417⟩,⟨false,136118⟩⟩,
        ⟨⟨true,14828⟩,⟨true,14031⟩⟩, ⟨⟨false,1290⟩,⟨false,1986⟩⟩, ⟨⟨true,507⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13822109516967⟩,⟨false,13835576199266⟩⟩,
        ⟨⟨true,1195408310809⟩,⟨true,1193074125743⟩⟩,
        ⟨⟨false,114051503912⟩,⟨false,114369071317⟩⟩,
        ⟨⟨true,11249762668⟩,⟨true,11209172112⟩⟩, ⟨⟨false,1134224488⟩,⟨false,1139258470⟩⟩,
        ⟨⟨true,117063582⟩,⟨true,116449509⟩⟩, ⟨⟨false,12134898⟩,⟨false,12209472⟩⟩,
        ⟨⟨true,1285440⟩,⟨true,1275965⟩⟩, ⟨⟨false,135199⟩,⟨false,136896⟩⟩,
        ⟨⟨true,14916⟩,⟨true,14117⟩⟩, ⟨⟨false,1298⟩,⟨false,1994⟩⟩, ⟨⟨true,508⟩,⟨false,173⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13826214693976⟩,⟨false,13839686189255⟩⟩, [
        ⟨⟨false,13769221979047⟩,⟨false,13782715532517⟩⟩,
        ⟨⟨true,1189419723145⟩,⟨true,1187087684936⟩⟩,
        ⟨⟨false,113521765001⟩,⟨false,113838647807⟩⟩,
        ⟨⟨true,11187987720⟩,⟨true,11147515088⟩⟩, ⟨⟨false,1128497411⟩,⟨false,1133514158⟩⟩,
        ⟨⟨true,116392048⟩,⟨true,115780274⟩⟩, ⟨⟨false,12070282⟩,⟨false,12144585⟩⟩,
        ⟨⟨true,1277905⟩,⟨true,1268419⟩⟩, ⟨⟨false,134422⟩,⟨false,136171⟩⟩,
        ⟨⟨true,14844⟩,⟨true,13999⟩⟩, ⟨⟨false,1274⟩,⟨false,2018⟩⟩, ⟨⟨true,523⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13826214693976⟩,⟨false,13839686189255⟩⟩,
        ⟨⟨true,1195019572090⟩,⟨true,1192684646239⟩⟩,
        ⟨⟨false,114088391696⟩,⟨false,114406057137⟩⟩,
        ⟨⟨true,11246255163⟩,⟨true,11205652411⟩⟩, ⟨⟨false,1134558687⟩,⟨false,1139594128⟩⟩,
        ⟨⟨true,117031694⟩,⟨true,116417410⟩⟩, ⟨⟨false,12137927⟩,⟨false,12212565⟩⟩,
        ⟨⟨true,1285171⟩,⟨true,1275646⟩⟩, ⟨⟨false,135204⟩,⟨false,136949⟩⟩,
        ⟨⟨true,14932⟩,⟨true,14085⟩⟩, ⟨⟨false,1282⟩,⟨false,2026⟩⟩, ⟨⟨true,524⟩,⟨false,205⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13828528067037⟩,⟨false,13842002702735⟩⟩, [
        ⟨⟨false,13771521397402⟩,⟨false,13785018093582⟩⟩,
        ⟨⟨true,1189167158174⟩,⟨true,1186834605308⟩⟩,
        ⟨⟨false,113549549525⟩,⟨false,113866507965⟩⟩,
        ⟨⟨true,11184926438⟩,⟨true,11144443243⟩⟩, ⟨⟨false,1128835216⟩,⟨false,1133853405⟩⟩,
        ⟨⟨true,116354734⟩,⟨true,115742730⟩⟩, ⟨⟨false,12074389⟩,⟨false,12148766⟩⟩,
        ⟨⟨true,1277471⟩,⟨true,1267934⟩⟩, ⟨⟨false,134448⟩,⟨false,136246⟩⟩,
        ⟨⟨true,14860⟩,⟨true,13967⟩⟩, ⟨⟨false,1258⟩,⟨false,2050⟩⟩, ⟨⟨true,539⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13828528067037⟩,⟨false,13842002702735⟩⟩,
        ⟨⟨true,1194765469555⟩,⟨true,1192430028239⟩⟩,
        ⟨⟨false,114116345897⟩,⟨false,114434087177⟩⟩,
        ⟨⟨true,11243175128⟩,⟨true,11202561777⟩⟩, ⟨⟨false,1134898567⟩,⟨false,1139935458⟩⟩,
        ⟨⟨true,116994150⟩,⟨true,116379635⟩⟩, ⟨⟨false,12142061⟩,⟨false,12216769⟩⟩,
        ⟨⟨true,1284734⟩,⟨true,1275158⟩⟩, ⟨⟨false,135231⟩,⟨false,137024⟩⟩,
        ⟨⟨true,14948⟩,⟨true,14053⟩⟩, ⟨⟨false,1266⟩,⟨false,2058⟩⟩, ⟨⟨true,540⟩,⟨false,237⟩⟩,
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
        (hz : (⟨⟨false,461402200942⟩,⟨false,471219269047⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,461402200942⟩,⟨false,471219269047⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z79B1
