import Discharge.CalEarly.P3Z99D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z99B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z99D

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

private def midA : Iv := ⟨⟨false,22737901384496⟩,⟨false,22739941021983⟩⟩
private def halfA : Iv := ⟨⟨false,4016740735688⟩,⟨false,4016804150031⟩⟩
private def midB : Iv := ⟨⟨false,30763348674300⟩,⟨false,30764400200215⟩⟩
private def halfB : Iv := ⟨⟨false,4007655028201⟩,⟨false,4008706554116⟩⟩
private def midDiff : Iv := ⟨⟨true,8025447289806⟩,⟨true,8024459178229⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142077171044⟩,⟨true,4142018731258⟩⟩,
    ⟨⟨false,132072099405⟩,⟨false,132073029364⟩⟩, ⟨⟨false,1182110451⟩,⟨false,1182201389⟩⟩,
    ⟨⟨true,13610958⟩,⟨true,13610823⟩⟩, ⟨⟨true,1050098⟩,⟨true,1050005⟩⟩,
    ⟨⟨false,10874⟩,⟨false,10878⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142021566761⟩,⟨false,4142074371261⟩⟩,
    ⟨⟨false,127142723219⟩,⟨false,127178756769⟩⟩, ⟨⟨false,1369623258⟩,⟨false,1370297211⟩⟩,
    ⟨⟨true,10870067⟩,⟨true,10857112⟩⟩, ⟨⟨true,1150631⟩,⟨true,1149332⟩⟩,
    ⟨⟨false,3742⟩,⟨false,3765⟩⟩, ⟨⟨false,1643⟩,⟨false,1651⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1854550468182⟩,⟨false,1855162388356⟩⟩, [
        ⟨⟨false,1842904591734⟩,⟨false,1843523109012⟩⟩,
        ⟨⟨true,206787086768⟩,⟨true,206612576294⟩⟩,
        ⟨⟨false,23195710108⟩,⟨false,23227343259⟩⟩, ⟨⟨true,2612594697⟩,⟨true,2607658134⟩⟩,
        ⟨⟨false,293548466⟩,⟨false,294262626⟩⟩, ⟨⟨true,33188087⟩,⟨true,33089349⟩⟩,
        ⟨⟨false,3734799⟩,⟨false,3748065⟩⟩, ⟨⟨true,423853⟩,⟨true,422081⟩⟩,
        ⟨⟨false,47748⟩,⟨false,48005⟩⟩, ⟨⟨true,5463⟩,⟨true,5389⟩⟩,
        ⟨⟨false,587⟩,⟨false,643⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1854550468182⟩,⟨false,1855162388356⟩⟩,
        ⟨⟨true,208096276595⟩,⟨true,207921814220⟩⟩,
        ⟨⟨false,23343094400⟩,⟨false,23374801694⟩⟩, ⟨⟨true,2629225773⟩,⟨true,2624271713⟩⟩,
        ⟨⟨false,295423664⟩,⟨false,296140853⟩⟩, ⟨⟨true,33400478⟩,⟨true,33301282⟩⟩,
        ⟨⟨false,3758781⟩,⟨false,3772114⟩⟩, ⟨⟨true,426575⟩,⟨true,424798⟩⟩,
        ⟨⟨false,48059⟩,⟨false,48315⟩⟩, ⟨⟨true,5500⟩,⟨true,5425⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3202399522985⟩,⟨false,3203404849320⟩⟩, [
        ⟨⟨false,3184331853926⟩,⟨false,3185348474723⟩⟩,
        ⟨⟨true,337810659291⟩,⟨true,337520811302⟩⟩,
        ⟨⟨false,35994296900⟩,⟨false,36044853276⟩⟩, ⟨⟨true,3868770566⟩,⟨true,3861214843⟩⟩,
        ⟨⟨false,416547851⟩,⟨false,417595825⟩⟩, ⟨⟨true,45318662⟩,⟨true,45179373⟩⟩,
        ⟨⟨false,4925217⟩,⟨false,4943279⟩⟩, ⟨⟨true,541833⟩,⟨true,539478⟩⟩,
        ⟨⟨false,59325⟩,⟨false,59688⟩⟩, ⟨⟨true,6644⟩,⟨true,6513⟩⟩,
        ⟨⟨false,676⟩,⟨false,782⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3202399522985⟩,⟨false,3203404849320⟩⟩,
        ⟨⟨true,339748760583⟩,⟨true,339459035970⟩⟩,
        ⟨⟨false,36203398045⟩,⟨false,36254059746⟩⟩, ⟨⟨true,3891474985⟩,⟨true,3883894836⟩⟩,
        ⟨⟨false,419020378⟩,⟨false,420072451⟩⟩, ⟨⟨true,45590117⟩,⟨true,45450219⟩⟩,
        ⟨⟨false,4955019⟩,⟨false,4973167⟩⟩, ⟨⟨true,545134⟩,⟨true,542772⟩⟩,
        ⟨⟨false,59696⟩,⟨false,60056⟩⟩, ⟨⟨true,6684⟩,⟨true,6556⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4173856910995⟩,⟨false,4175108837050⟩⟩, [
        ⟨⟨false,4152436308629⟩,⟨false,4153702683895⟩⟩,
        ⟨⟨true,418234301561⟩,⟨true,417868553424⟩⟩,
        ⟨⟨false,42679806034⟩,⟨false,42741388113⟩⟩, ⟨⟨true,4427779050⟩,⟨true,4418900579⟩⟩,
        ⟨⟨false,463183775⟩,⟨false,464376943⟩⟩, ⟨⟨true,49243187⟩,⟨true,49088732⟩⟩,
        ⟨⟨false,5253694⟩,⟨false,5273317⟩⟩, ⟨⟨true,569667⟩,⟨true,567127⟩⟩,
        ⟨⟨false,61636⟩,⟨false,62062⟩⟩, ⟨⟨true,6869⟩,⟨true,6685⟩⟩,
        ⟨⟨false,669⟩,⟨false,823⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4173856910995⟩,⟨false,4175108837050⟩⟩,
        ⟨⟨true,420452036233⟩,⟨true,420086471901⟩⟩,
        ⟨⟨false,42912296471⟩,⟨false,42973996180⟩⟩, ⟨⟨true,4452446672⟩,⟨true,4443541251⟩⟩,
        ⟨⟨false,465821056⟩,⟨false,467018660⟩⟩, ⟨⟨true,49528562⟩,⟨true,49373452⟩⟩,
        ⟨⟨false,5284669⟩,⟨false,5304379⟩⟩, ⟨⟨true,573067⟩,⟨true,570521⟩⟩,
        ⟨⟨false,62017⟩,⟨false,62438⟩⟩, ⟨⟨true,6910⟩,⟨true,6731⟩⟩,
        ⟨⟨false,676⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4868219232976⟩,⟨false,4869621044402⟩⟩, [
        ⟨⟨false,4845170747079⟩,⟨false,4846588999426⟩⟩,
        ⟨⟨true,465619528137⟩,⟨true,465203914310⟩⟩,
        ⟨⟨false,45926604262⟩,⟨false,45994397976⟩⟩, ⟨⟨true,4651939162⟩,⟨true,4642435079⟩⟩,
        ⟨⟨false,478629762⟩,⟨false,479880270⟩⟩, ⟨⟨true,50319274⟩,⟨true,50159809⟩⟩,
        ⟨⟨false,5328209⟩,⟨false,5348283⟩⟩, ⟨⟨true,574926⟩,⟨true,572309⟩⟩,
        ⟨⟨false,61977⟩,⟨false,62455⟩⟩, ⟨⟨true,6918⟩,⟨true,6686⟩⟩,
        ⟨⟨false,653⟩,⟨false,855⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4868219232976⟩,⟨false,4869621044402⟩⟩,
        ⟨⟨true,467949302028⟩,⟨true,467533909318⟩⟩,
        ⟨⟨false,46166839114⟩,⟨false,46234754967⟩⟩, ⟨⟨true,4677144634⟩,⟨true,4667612786⟩⟩,
        ⟨⟨false,481304415⟩,⟨false,482559446⟩⟩, ⟨⟨true,50607266⟩,⟨true,50447139⟩⟩,
        ⟨⟨false,5359365⟩,⟨false,5379528⟩⟩, ⟨⟨true,578339⟩,⟨true,575714⟩⟩,
        ⟨⟨false,62360⟩,⟨false,62831⟩⟩, ⟨⟨true,6959⟩,⟨true,6732⟩⟩,
        ⟨⟨false,660⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5360404298540⟩,⟨false,5361893680964⟩⟩, [
        ⟨⟨false,5336643523089⟩,⟨false,5338150511627⟩⟩,
        ⟨⟨true,491994237667⟩,⟨true,491545846223⟩⟩,
        ⟨⟨false,47347296408⟩,⟨false,47418424442⟩⟩, ⟨⟨true,4729294959⟩,⟨true,4719521905⟩⟩,
        ⟨⟨false,482836977⟩,⟨false,484107169⟩⟩, ⟨⟨true,50551562⟩,⟨true,50390700⟩⟩,
        ⟨⟨false,5340933⟩,⟨false,5361132⟩⟩, ⟨⟨true,575662⟩,⟨true,572991⟩⟩,
        ⟨⟨false,61992⟩,⟨false,62518⟩⟩, ⟨⟨true,6950⟩,⟨true,6670⟩⟩,
        ⟨⟨false,637⟩,⟨false,887⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5360404298540⟩,⟨false,5361893680964⟩⟩,
        ⟨⟨true,494362641835⟩,⟨true,493914490104⟩⟩,
        ⟨⟨false,47589640632⟩,⟨false,47660892303⟩⟩, ⟨⟨true,4754616429⟩,⟨true,4744815383⟩⟩,
        ⟨⟨false,485518019⟩,⟨false,486792752⟩⟩, ⟨⟨true,50839911⟩,⟨true,50678385⟩⟩,
        ⟨⟨false,5372108⟩,⟨false,5392396⟩⟩, ⟨⟨true,579076⟩,⟨true,576397⟩⟩,
        ⟨⟨false,62375⟩,⟨false,62894⟩⟩, ⟨⟨true,6991⟩,⟨true,6716⟩⟩,
        ⟨⟨false,644⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5706383991971⟩,⟨false,5707921822801⟩⟩, [
        ⟨⟨false,5682359093261⟩,⟨false,5683915141991⟩⟩,
        ⟨⟨true,505428102519⟩,⟨true,504958093752⟩⟩,
        ⟨⟨false,47873892186⟩,⟨false,47946677158⟩⟩, ⟨⟨true,4750306106⟩,⟨true,4740433764⟩⟩,
        ⟨⟨false,483676319⟩,⟨false,484951925⟩⟩, ⟨⟨true,50585880⟩,⟨true,50424713⟩⟩,
        ⟨⟨false,5342302⟩,⟨false,5362559⟩⟩, ⟨⟨true,575745⟩,⟨true,573024⟩⟩,
        ⟨⟨false,61976⟩,⟨false,62550⟩⟩, ⟨⟨true,6982⟩,⟨true,6654⟩⟩,
        ⟨⟨false,621⟩,⟨false,919⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5706383991971⟩,⟨false,5707921822801⟩⟩,
        ⟨⟨true,507806988139⟩,⟨true,507337226185⟩⟩,
        ⟨⟨false,48116657395⟩,⟨false,48189566430⟩⟩, ⟨⟨true,4775644686⟩,⟨true,4765744308⟩⟩,
        ⟨⟨false,486358061⟩,⟨false,487638212⟩⟩, ⟨⟨true,50874258⟩,⟨true,50712424⟩⟩,
        ⟨⟨false,5373480⟩,⟨false,5393825⟩⟩, ⟨⟨true,579159⟩,⟨true,576430⟩⟩,
        ⟨⟨false,62359⟩,⟨false,62926⟩⟩, ⟨⟨true,7023⟩,⟨true,6700⟩⟩,
        ⟨⟨false,628⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5947570316607⟩,⟨false,5949132794083⟩⟩, [
        ⟨⟨false,5923473888706⟩,⟨false,5925054848398⟩⟩,
        ⟨⟨true,511211028461⟩,⟨true,510726673488⟩⟩,
        ⟨⟨false,48016307795⟩,⟨false,48089802441⟩⟩, ⟨⟨true,4753949103⟩,⟨true,4744049279⟩⟩,
        ⟨⟨false,483770332⟩,⟨false,485046945⟩⟩, ⟨⟨true,50588429⟩,⟨true,50427189⟩⟩,
        ⟨⟨false,5342345⟩,⟨false,5362651⟩⟩, ⟨⟨true,575777⟩,⟨true,573008⟩⟩,
        ⟨⟨false,61960⟩,⟨false,62582⟩⟩, ⟨⟨true,7014⟩,⟨true,6638⟩⟩,
        ⟨⟨false,605⟩,⟨false,951⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5947570316607⟩,⟨false,5949132794083⟩⟩,
        ⟨⟨true,513591728185⟩,⟨true,513107621686⟩⟩,
        ⟨⟨false,48259120227⟩,⟨false,48332739025⟩⟩, ⟨⟨true,4779288942⟩,⟨true,4769361077⟩⟩,
        ⟨⟨false,486452109⟩,⟨false,487733267⟩⟩, ⟨⟨true,50876808⟩,⟨true,50714901⟩⟩,
        ⟨⟨false,5373523⟩,⟨false,5393917⟩⟩, ⟨⟨true,579191⟩,⟨true,576414⟩⟩,
        ⟨⟨false,62343⟩,⟨false,62958⟩⟩, ⟨⟨true,7055⟩,⟨true,6684⟩⟩,
        ⟨⟨false,612⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6114308336927⟩,⟨false,6115881551181⟩⟩, [
        ⟨⟨false,6090203560927⟩,⟨false,6091795320025⟩⟩,
        ⟨⟨true,512718775584⟩,⟨true,512224815464⟩⟩,
        ⟨⟨false,48032841834⟩,⟨false,48106534271⟩⟩, ⟨⟨true,4754154716⟩,⟨true,4744251279⟩⟩,
        ⟨⟨false,483772931⟩,⟨false,485049643⟩⟩, ⟨⟨true,50588492⟩,⟨true,50427204⟩⟩,
        ⟨⟨false,5342329⟩,⟨false,5362683⟩⟩, ⟨⟨true,575809⟩,⟨true,572992⟩⟩,
        ⟨⟨false,61944⟩,⟨false,62614⟩⟩, ⟨⟨true,7046⟩,⟨true,6622⟩⟩,
        ⟨⟨false,589⟩,⟨false,983⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6114308336927⟩,⟨false,6115881551181⟩⟩,
        ⟨⟨true,515099577198⟩,⟨true,514605865582⟩⟩,
        ⟨⟨false,48275655585⟩,⟨false,48349472178⟩⟩, ⟨⟨true,4779494572⟩,⟨true,4769563097⟩⟩,
        ⟨⟨false,486454708⟩,⟨false,487735965⟩⟩, ⟨⟨true,50876871⟩,⟨true,50714916⟩⟩,
        ⟨⟨false,5373507⟩,⟨false,5393949⟩⟩, ⟨⟨true,579223⟩,⟨true,576398⟩⟩,
        ⟨⟨false,62327⟩,⟨false,62990⟩⟩, ⟨⟨true,7087⟩,⟨true,6668⟩⟩,
        ⟨⟨false,596⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6228619429809⟩,⟨false,6230199962272⟩⟩, [
        ⟨⟨false,6204511518456⟩,⟨false,6206110627188⟩⟩,
        ⟨⟨true,512036981002⟩,⟨true,511536508526⟩⟩,
        ⟨⟨false,48039037431⟩,⟨false,48112816928⟩⟩, ⟨⟨true,4754091168⟩,⟨true,4744186419⟩⟩,
        ⟨⟨false,483773611⟩,⟨false,485050383⟩⟩, ⟨⟨true,50588505⟩,⟨true,50427169⟩⟩,
        ⟨⟨false,5342313⟩,⟨false,5362715⟩⟩, ⟨⟨true,575826⟩,⟨true,572961⟩⟩,
        ⟨⟨false,61928⟩,⟨false,62646⟩⟩, ⟨⟨true,7063⟩,⟨true,6591⟩⟩,
        ⟨⟨false,573⟩,⟨false,1015⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6228619429809⟩,⟨false,6230199962272⟩⟩,
        ⟨⟨true,514417750364⟩,⟨true,513917526690⟩⟩,
        ⟨⟨false,48281851532⟩,⟨false,48355755190⟩⟩, ⟨⟨true,4779431021⟩,⟨true,4769498232⟩⟩,
        ⟨⟨false,486455388⟩,⟨false,487736705⟩⟩, ⟨⟨true,50876884⟩,⟨true,50714881⟩⟩,
        ⟨⟨false,5373491⟩,⟨false,5393981⟩⟩, ⟨⟨true,579240⟩,⟨true,576367⟩⟩,
        ⟨⟨false,62311⟩,⟨false,63022⟩⟩, ⟨⟨true,7104⟩,⟨true,6637⟩⟩,
        ⟨⟨false,580⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6306335846069⟩,⟨false,6307924634618⟩⟩, [
        ⟨⟨false,6282209915325⟩,⟨false,6283817366445⟩⟩,
        ⟨⟨true,510402283003⟩,⟨true,509897333669⟩⟩,
        ⟨⟨false,48074895266⟩,⟨false,48148854398⟩⟩, ⟨⟨true,4753274491⟩,⟨true,4743363485⟩⟩,
        ⟨⟨false,483792823⟩,⟨false,485069818⟩⟩, ⟨⟨true,50588063⟩,⟨true,50426676⟩⟩,
        ⟨⟨false,5342303⟩,⟨false,5362753⟩⟩, ⟨⟨true,575842⟩,⟨true,572929⟩⟩,
        ⟨⟨false,61912⟩,⟨false,62678⟩⟩, ⟨⟨true,7079⟩,⟨true,6559⟩⟩,
        ⟨⟨false,557⟩,⟨false,1047⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6306335846069⟩,⟨false,6307924634618⟩⟩,
        ⟨⟨true,512782641843⟩,⟨true,512277942437⟩⟩,
        ⟨⟨false,48317719032⟩,⟨false,48391802322⟩⟩, ⟨⟨true,4778614111⟩,⟨true,4768675068⟩⟩,
        ⟨⟨false,486474605⟩,⟨false,487756147⟩⟩, ⟨⟨true,50876442⟩,⟨true,50714388⟩⟩,
        ⟨⟨false,5373481⟩,⟨false,5394019⟩⟩, ⟨⟨true,579256⟩,⟨true,576335⟩⟩,
        ⟨⟨false,62295⟩,⟨false,63054⟩⟩, ⟨⟨true,7120⟩,⟨true,6605⟩⟩,
        ⟨⟨false,564⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6358734120631⟩,⟨false,6360330703882⟩⟩, [
        ⟨⟨false,6334573305187⟩,⟨false,6336188650995⟩⟩,
        ⟨⟨true,508507775484⟩,⟨true,507999713607⟩⟩,
        ⟨⟨false,48144433034⟩,⟨false,48218606499⟩⟩, ⟨⟨true,4750686110⟩,⟨true,4740763401⟩⟩,
        ⟨⟨false,483890448⟩,⟨false,485168072⟩⟩, ⟨⟨true,50584356⟩,⟨true,50422894⟩⟩,
        ⟨⟨false,5342424⟩,⟨false,5362922⟩⟩, ⟨⟨true,575858⟩,⟨true,572897⟩⟩,
        ⟨⟨false,61896⟩,⟨false,62710⟩⟩, ⟨⟨true,7095⟩,⟨true,6527⟩⟩,
        ⟨⟨false,541⟩,⟨false,1079⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6358734120631⟩,⟨false,6360330703882⟩⟩,
        ⟨⟨true,510886835829⟩,⟨true,510379025710⟩⟩,
        ⟨⟨false,48387305794⟩,⟨false,48461603406⟩⟩, ⟨⟨true,4776023859⟩,⟨true,4766073109⟩⟩,
        ⟨⟨false,486572299⟩,⟨false,487854474⟩⟩, ⟨⟨true,50872731⟩,⟨true,50710603⟩⟩,
        ⟨⟨false,5373602⟩,⟨false,5394188⟩⟩, ⟨⟨true,579272⟩,⟨true,576303⟩⟩,
        ⟨⟨false,62279⟩,⟨false,63086⟩⟩, ⟨⟨true,7136⟩,⟨true,6573⟩⟩,
        ⟨⟨false,548⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6393769033155⟩,⟨false,6395372328951⟩⟩, [
        ⟨⟨false,6369561558022⟩,⟨false,6371183708607⟩⟩,
        ⟨⟨true,506709840254⟩,⟨true,506199593082⟩⟩,
        ⟨⟨false,48237490747⟩,⟨false,48311875437⟩⟩, ⟨⟨true,4745834930⟩,⟨true,4735896372⟩⟩,
        ⟨⟨false,484145106⟩,⟨false,485423858⟩⟩, ⟨⟨true,50570918⟩,⟨true,50409337⟩⟩,
        ⟨⟨false,5343118⟩,⟨false,5363667⟩⟩, ⟨⟨true,575843⟩,⟨true,572834⟩⟩,
        ⟨⟨false,61880⟩,⟨false,62742⟩⟩, ⟨⟨true,7111⟩,⟨true,6495⟩⟩,
        ⟨⟨false,525⟩,⟨false,1111⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6393769033155⟩,⟨false,6395372328951⟩⟩,
        ⟨⟨true,509086468296⟩,⟨true,508576475015⟩⟩,
        ⟨⟨false,48480491205⟩,⟨false,48555000047⟩⟩, ⟨⟨true,4771165926⟩,⟨true,4761199323⟩⟩,
        ⟨⟨false,486827316⟩,⟨false,488110618⟩⟩, ⟨⟨true,50859272⟩,⟨true,50697027⟩⟩,
        ⟨⟨false,5374297⟩,⟨false,5394933⟩⟩, ⟨⟨true,579257⟩,⟨true,576240⟩⟩,
        ⟨⟨false,62263⟩,⟨false,63118⟩⟩, ⟨⟨true,7152⟩,⟨true,6541⟩⟩,
        ⟨⟨false,532⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6416999873416⟩,⟨false,6418608622547⟩⟩, [
        ⟨⟨false,6392740535959⟩,⟨false,6394368215411⟩⟩,
        ⟨⟨true,505164757854⟩,⟨true,504652964950⟩⟩,
        ⟨⟨false,48340927527⟩,⟨false,48415501532⟩⟩, ⟨⟨true,4738880202⟩,⟨true,4728923378⟩⟩,
        ⟨⟨false,484614711⟩,⟨false,485895093⟩⟩, ⟨⟨true,50539095⟩,⟨true,50377334⟩⟩,
        ⟨⟨false,5345262⟩,⟨false,5365871⟩⟩, ⟨⟨true,575720⟩,⟨true,572662⟩⟩,
        ⟨⟨false,61866⟩,⟨false,62776⟩⟩, ⟨⟨true,7127⟩,⟨true,6463⟩⟩,
        ⟨⟨false,509⟩,⟨false,1143⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6416999873416⟩,⟨false,6418608622547⟩⟩,
        ⟨⟨true,507537898946⟩,⟨true,507026361994⟩⟩,
        ⟨⟨false,48584163448⟩,⟨false,48658861644⟩⟩, ⟨⟨true,4764195231⟩,⟨true,4754210350⟩⟩,
        ⟨⟨false,487298008⟩,⟨false,488582943⟩⟩, ⟨⟨true,50827376⟩,⟨true,50664949⟩⟩,
        ⟨⟨false,5376446⟩,⟨false,5397143⟩⟩, ⟨⟨true,579134⟩,⟨true,576067⟩⟩,
        ⟨⟨false,62249⟩,⟨false,63152⟩⟩, ⟨⟨true,7168⟩,⟨true,6509⟩⟩,
        ⟨⟨false,516⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6432275837503⟩,⟨false,6433888836520⟩⟩, [
        ⟨⟨false,6407965019297⟩,⟨false,6409597005643⟩⟩,
        ⟨⟨true,503916430098⟩,⟨true,503403527771⟩⟩,
        ⟨⟨false,48443576297⟩,⟨false,48518310804⟩⟩, ⟨⟨true,4730415042⟩,⟨true,4720439390⟩⟩,
        ⟨⟨false,485314814⟩,⟨false,486597227⟩⟩, ⟨⟨true,50481051⟩,⟨true,50319039⟩⟩,
        ⟨⟨false,5350070⟩,⟨false,5370746⟩⟩, ⟨⟨true,575342⟩,⟨true,572233⟩⟩,
        ⟨⟨false,61876⟩,⟨false,62834⟩⟩, ⟨⟨true,7143⟩,⟨true,6431⟩⟩,
        ⟨⟨false,493⟩,⟨false,1175⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6432275837503⟩,⟨false,6433888836520⟩⟩,
        ⟨⟨true,506285325660⟩,⟨true,505772681214⟩⟩,
        ⟨⟨false,48687163341⟩,⟨false,48762022122⟩⟩, ⟨⟨true,4755700948⟩,⟨true,4745697214⟩⟩,
        ⟨⟨false,488000532⟩,⟨false,489287501⟩⟩, ⟨⟨true,50769129⟩,⟨true,50606450⟩⟩,
        ⟨⟨false,5381271⟩,⟨false,5402035⟩⟩, ⟨⟨true,578754⟩,⟨true,575637⟩⟩,
        ⟨⟨false,62259⟩,⟨false,63210⟩⟩, ⟨⟨true,7184⟩,⟨true,6477⟩⟩,
        ⟨⟨false,500⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6442237507870⟩,⟨false,6443853714369⟩⟩, [
        ⟨⟨false,6417879405821⟩,⟨false,6419514639953⟩⟩,
        ⟨⟨true,502950831647⟩,⟨true,502437120317⟩⟩,
        ⟨⟨false,48537811688⟩,⟨false,48612677362⟩⟩, ⟨⟨true,4721199401⟩,⟨true,4711205692⟩⟩,
        ⟨⟨false,486217908⟩,⟨false,487502599⟩⟩, ⟨⟨true,50392390⟩,⟨true,50230064⟩⟩,
        ⟨⟨false,5358774⟩,⟨false,5379529⟩⟩, ⟨⟨true,574507⟩,⟨true,571345⟩⟩,
        ⟨⟨false,61937⟩,⟨false,62943⟩⟩, ⟨⟨true,7159⟩,⟨true,6399⟩⟩,
        ⟨⟨false,477⟩,⟨false,1207⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6442237507870⟩,⟨false,6443853714369⟩⟩,
        ⟨⟨true,505315103035⟩,⟨true,504801651025⟩⟩,
        ⟨⟨false,48781851880⟩,⟨false,48856841953⟩⟩, ⟨⟨true,4746440808⟩,⟨true,4736418982⟩⟩,
        ⟨⟨false,488908007⟩,⟨false,490197261⟩⟩, ⟨⟨true,50680035⟩,⟨true,50517042⟩⟩,
        ⟨⟨false,5390017⟩,⟨false,5410859⟩⟩, ⟨⟨true,577913⟩,⟨true,574743⟩⟩,
        ⟨⟨false,62320⟩,⟨false,63319⟩⟩, ⟨⟨true,7200⟩,⟨true,6445⟩⟩,
        ⟨⟨false,484⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6448679727581⟩,⟨false,6450298292378⟩⟩, [
        ⟨⟨false,6424280627951⟩,⟨false,6425918247167⟩⟩,
        ⟨⟨true,502228420217⟩,⟨true,501714121314⟩⟩,
        ⟨⟨false,48619465079⟩,⟨false,48694435026⟩⟩, ⟨⟨true,4711956027⟩,⟨true,4701945924⟩⟩,
        ⟨⟨false,487265897⟩,⟨false,488552987⟩⟩, ⟨⟨true,50273407⟩,⟨true,50110712⟩⟩,
        ⟨⟨false,5372287⟩,⟨false,5393130⟩⟩, ⟨⟨true,572989⟩,⟨true,569775⟩⟩,
        ⟨⟨false,62088⟩,⟨false,63145⟩⟩, ⟨⟨true,7163⟩,⟨true,6355⟩⟩,
        ⟨⟨false,461⟩,⟨false,1239⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6448679727581⟩,⟨false,6450298292378⟩⟩,
        ⟨⟨true,504588050451⟩,⟨true,504074011751⟩⟩,
        ⟨⟨false,48864031475⟩,⟨false,48939125996⟩⟩, ⟨⟨true,4737137678⟩,⟨true,4727099410⟩⟩,
        ⟨⟨false,489962788⟩,⟨false,491254454⟩⟩, ⟨⟨true,50560276⟩,⟨true,50396914⟩⟩,
        ⟨⟨false,5403617⟩,⟨false,5424549⟩⟩, ⟨⟨true,576386⟩,⟨true,573160⟩⟩,
        ⟨⟨false,62474⟩,⟨false,63521⟩⟩, ⟨⟨true,7204⟩,⟨true,6401⟩⟩,
        ⟨⟨false,468⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5023276032725⟩,⟨false,5029324559477⟩⟩, [
        ⟨⟨false,4994001556035⟩,⟨false,5000055239190⟩⟩,
        ⟨⟨true,540251445142⟩,⟨true,539179561163⟩⟩,
        ⟨⟨false,58291265199⟩,⟨false,58452988208⟩⟩, ⟨⟨true,6332882014⟩,⟨true,6310344411⟩⟩,
        ⟨⟨false,684030580⟩,⟨false,687026326⟩⟩, ⟨⟨true,74630324⟩,⟨true,74244339⟩⟩,
        ⟨⟨false,8068779⟩,⟨false,8117450⟩⟩, ⟨⟨true,884067⟩,⟨true,877997⟩⟩,
        ⟨⟨false,95641⟩,⟨false,96418⟩⟩, ⟨⟨true,10548⟩,⟨true,10414⟩⟩,
        ⟨⟨false,1113⟩,⟨false,1176⟩⟩, ⟨⟨true,152⟩,⟨true,98⟩⟩], [
        ⟨⟨false,5023276032725⟩,⟨false,5029324559477⟩⟩,
        ⟨⟨true,543422551696⟩,⟨true,542348705127⟩⟩,
        ⟨⟨false,58634797597⟩,⟨false,58797010225⟩⟩, ⟨⟨true,6370252729⟩,⟨true,6347631536⟩⟩,
        ⟨⟨false,688082935⟩,⟨false,691091116⟩⟩, ⟨⟨true,75073008⟩,⟨true,74685303⟩⟩,
        ⟨⟨false,8116820⟩,⟨false,8165726⟩⟩, ⟨⟨true,889336⟩,⟨true,883239⟩⟩,
        ⟨⟨false,96214⟩,⟨false,96996⟩⟩, ⟨⟨true,10610⟩,⟨true,10475⟩⟩,
        ⟨⟨false,1121⟩,⟨false,1184⟩⟩, ⟨⟨true,152⟩,⟨true,100⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8221578659709⟩,⟨false,8231002318141⟩⟩, [
        ⟨⟨false,8178134556760⟩,⟨false,8187569500573⟩⟩,
        ⟨⟨true,840371646298⟩,⟨true,838728593821⟩⟩,
        ⟨⟨false,86522119811⟩,⟨false,86761911880⟩⟩, ⟨⟨true,9007902035⟩,⟨true,8975668144⟩⟩,
        ⟨⟨false,936108440⟩,⟨false,940244764⟩⟩, ⟨⟨true,98641649⟩,⟨true,98126060⟩⟩,
        ⟨⟨false,10335128⟩,⟨false,10398203⟩⟩, ⟨⟨true,1101084⟩,⟨true,1093413⟩⟩,
        ⟨⟨false,116135⟩,⟨false,117114⟩⟩, ⟨⟨true,12546⟩,⟨true,12344⟩⟩,
        ⟨⟨false,1274⟩,⟨false,1389⟩⟩, ⟨⟨true,196⟩,⟨true,91⟩⟩], [
        ⟨⟨false,8221578659709⟩,⟨false,8231002318141⟩⟩,
        ⟨⟨true,844881128006⟩,⟨true,843235526334⟩⟩,
        ⟨⟨false,86992176940⟩,⟨false,87232626040⟩⟩, ⟨⟨true,9057286361⟩,⟨true,9024942248⟩⟩,
        ⟨⟨false,941298363⟩,⟨false,945450685⟩⟩, ⟨⟨true,99192905⟩,⟨true,98675159⟩⟩,
        ⟨⟨false,10393463⟩,⟨false,10456827⟩⟩, ⟨⟨true,1107341⟩,⟨true,1099636⟩⟩,
        ⟨⟨false,116801⟩,⟨false,117786⟩⟩, ⟨⟨true,12618⟩,⟨true,12414⟩⟩,
        ⟨⟨false,1283⟩,⟨false,1398⟩⟩, ⟨⟨true,196⟩,⟨true,93⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10241095168157⟩,⟨false,10252349607316⟩⟩, [
        ⟨⟨false,10191154190903⟩,⟨false,10202424654577⟩⟩,
        ⟨⟨true,1001924434855⟩,⟨true,999982710694⟩⟩,
        ⟨⟨false,99471832298⟩,⟨false,99748026234⟩⟩, ⟨⟨true,10054358384⟩,⟨true,10018174868⟩⟩,
        ⟨⟨false,1020237704⟩,⟨false,1024776626⟩⟩, ⟨⟨true,105486369⟩,⟨true,104931272⟩⟩,
        ⟨⟨false,10886859⟩,⟨false,10953739⟩⟩, ⟨⟨true,1146290⟩,⟨true,1138230⟩⟩,
        ⟨⟨false,119765⟩,⟨false,120822⟩⟩, ⟨⟨true,12873⟩,⟨true,12616⟩⟩,
        ⟨⟨false,1274⟩,⟨false,1438⟩⟩, ⟨⟨true,228⟩,⟨true,75⟩⟩], [
        ⟨⟨false,10241095168157⟩,⟨false,10252349607316⟩⟩,
        ⟨⟨true,1006957075290⟩,⟨true,1005012672543⟩⟩,
        ⟨⟨false,99984097668⟩,⟨false,100261001081⟩⟩,
        ⟨⟨true,10107164666⟩,⟨true,10070863227⟩⟩, ⟨⟨false,1025704451⟩,⟨false,1030260274⟩⟩,
        ⟨⟨true,106060218⟩,⟨true,105502864⟩⟩, ⟨⟨false,10947024⟩,⟨false,11014208⟩⟩,
        ⟨⟨true,1152698⟩,⟨true,1144604⟩⟩, ⟨⟨false,120441⟩,⟨false,121505⟩⟩,
        ⟨⟨true,12946⟩,⟨true,12686⟩⟩, ⟨⟨false,1283⟩,⟨false,1447⟩⟩, ⟨⟨true,228⟩,⟨true,77⟩⟩,
        ⟨⟨true,45⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11505745904517⟩,⟨false,11517958780858⟩⟩, [
        ⟨⟨false,11453032985905⟩,⟨false,11465264930338⟩⟩,
        ⟨⟨true,1085432376627⟩,⟨true,1083336930012⟩⟩,
        ⟨⟨false,104998355928⟩,⟨false,105290867897⟩⟩,
        ⟨⟨true,10423614964⟩,⟨true,10385928177⟩⟩, ⟨⟨false,1044796147⟩,⟨false,1049464020⟩⟩,
        ⟨⟨true,107142642⟩,⟨true,106576918⟩⟩, ⟨⟨false,10997489⟩,⟨false,11065246⟩⟩,
        ⟨⟨true,1153840⟩,⟨true,1145671⟩⟩, ⟨⟨false,120248⟩,⟨false,121355⟩⟩,
        ⟨⟨true,12931⟩,⟨true,12625⟩⟩, ⟨⟨false,1258⟩,⟨false,1470⟩⟩, ⟨⟨true,260⟩,⟨true,59⟩⟩], [
        ⟨⟨false,11505745904517⟩,⟨false,11517958780858⟩⟩,
        ⟨⟨true,1090649479276⟩,⟨true,1088551347012⟩⟩,
        ⟨⟨false,105522939226⟩,⟨false,105816175455⟩⟩,
        ⟨⟨true,10477248649⟩,⟨true,10439441961⟩⟩, ⟨⟨false,1050318389⟩,⟨false,1055003366⟩⟩,
        ⟨⟨true,107720253⟩,⟨true,107152251⟩⟩, ⟨⟨false,11057903⟩,⟨false,11125968⟩⟩,
        ⟨⟨true,1160265⟩,⟨true,1152064⟩⟩, ⟨⟨false,120924⟩,⟨false,122042⟩⟩,
        ⟨⟨true,13005⟩,⟨true,12695⟩⟩, ⟨⟨false,1267⟩,⟨false,1479⟩⟩, ⟨⟨true,260⟩,⟨true,61⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12291142717515⟩,⟨false,12303834102633⟩⟩, [
        ⟨⟨false,12237362636978⟩,⟨false,12250074778882⟩⟩,
        ⟨⟨true,1126237543905⟩,⟨true,1124064108059⟩⟩,
        ⟨⟨false,107126044493⟩,⟨false,107425487456⟩⟩,
        ⟨⟨true,10535945582⟩,⟨true,10497739914⟩⟩, ⟨⟨false,1050705295⟩,⟨false,1055409035⟩⟩,
        ⟨⟨true,107459011⟩,⟨true,106890894⟩⟩, ⟨⟨false,11014241⟩,⟨false,11082185⟩⟩,
        ⟨⟨true,1154771⟩,⟨true,1146548⟩⟩, ⟨⟨false,120272⟩,⟨false,121427⟩⟩,
        ⟨⟨true,12963⟩,⟨true,12609⟩⟩, ⟨⟨false,1242⟩,⟨false,1502⟩⟩, ⟨⟨true,292⟩,⟨true,43⟩⟩], [
        ⟨⟨false,12291142717515⟩,⟨false,12303834102633⟩⟩,
        ⟨⟨true,1131510716043⟩,⟨true,1129334605344⟩⟩,
        ⟨⟨false,107653591598⟩,⟨false,107953762482⟩⟩,
        ⟨⟨true,10589737182⟩,⟨true,10551411180⟩⟩, ⟨⟨false,1056235951⟩,⟨false,1060956824⟩⟩,
        ⟨⟨true,108037077⟩,⟨true,107466678⟩⟩, ⟨⟨false,11074680⟩,⟨false,11142932⟩⟩,
        ⟨⟨true,1161197⟩,⟨true,1152942⟩⟩, ⟨⟨false,120948⟩,⟨false,122114⟩⟩,
        ⟨⟨true,13037⟩,⟨true,12679⟩⟩, ⟨⟨false,1251⟩,⟨false,1511⟩⟩, ⟨⟨true,292⟩,⟨true,45⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12774872700285⟩,⟨false,12787786946983⟩⟩, [
        ⟨⟨false,12720743567094⟩,⟨false,12733679374566⟩⟩,
        ⟨⟨true,1144508583639⟩,⟨true,1142295891953⟩⟩,
        ⟨⟨false,107821723455⟩,⟨false,108123886807⟩⟩,
        ⟨⟨true,10562938373⟩,⟨true,10524578765⟩⟩, ⟨⟨false,1051751419⟩,⟨false,1056463172⟩⟩,
        ⟨⟨true,107500590⟩,⟨true,106932047⟩⟩, ⟨⟨false,11015853⟩,⟨false,11083860⟩⟩,
        ⟨⟨true,1154859⟩,⟨true,1146588⟩⟩, ⟨⟨false,120256⟩,⟨false,121459⟩⟩,
        ⟨⟨true,12995⟩,⟨true,12593⟩⟩, ⟨⟨false,1226⟩,⟨false,1534⟩⟩, ⟨⟨true,324⟩,⟨true,27⟩⟩], [
        ⟨⟨false,12774872700285⟩,⟨false,12787786946983⟩⟩,
        ⟨⟨true,1149795215782⟩,⟨true,1147579855320⟩⟩,
        ⟨⟨false,108349795445⟩,⟨false,108652687482⟩⟩,
        ⟨⟨true,10616750703⟩,⟨true,10578270681⟩⟩, ⟨⟨false,1057282895⟩,⟨false,1062011786⟩⟩,
        ⟨⟨true,108078690⟩,⟨true,107507862⟩⟩, ⟨⟨false,11076292⟩,⟨false,11144607⟩⟩,
        ⟨⟨true,1161285⟩,⟨true,1152982⟩⟩, ⟨⟨false,120932⟩,⟨false,122146⟩⟩,
        ⟨⟨true,13069⟩,⟨true,12663⟩⟩, ⟨⟨false,1235⟩,⟨false,1543⟩⟩, ⟨⟨true,324⟩,⟨true,29⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13070341900748⟩,⟨false,13083348404602⟩⟩, [
        ⟨⟨false,13016128818344⟩,⟨false,13029157187978⟩⟩,
        ⟨⟨true,1151449102848⟩,⟨true,1149216567406⟩⟩,
        ⟨⟨false,107988827556⟩,⟨false,108291916856⟩⟩,
        ⟨⟨true,10567116761⟩,⟨true,10528722576⟩⟩, ⟨⟨false,1051856552⟩,⟨false,1056569520⟩⟩,
        ⟨⟨true,107503367⟩,⟨true,106934749⟩⟩, ⟨⟨false,11015899⟩,⟨false,11083957⟩⟩,
        ⟨⟨true,1154891⟩,⟨true,1146572⟩⟩, ⟨⟨false,120240⟩,⟨false,121491⟩⟩,
        ⟨⟨true,13027⟩,⟨true,12577⟩⟩, ⟨⟨false,1210⟩,⟨false,1566⟩⟩, ⟨⟨true,356⟩,⟨true,11⟩⟩], [
        ⟨⟨false,13070341900748⟩,⟨false,13083348404602⟩⟩,
        ⟨⟨true,1156737815140⟩,⟨true,1154502612381⟩⟩,
        ⟨⟨false,108516952366⟩,⟨false,108820770472⟩⟩,
        ⟨⟨true,10620930465⟩,⟨true,10582415859⟩⟩, ⟨⟨false,1057388062⟩,⟨false,1062118170⟩⟩,
        ⟨⟨true,108081467⟩,⟨true,107510564⟩⟩, ⟨⟨false,11076338⟩,⟨false,11144704⟩⟩,
        ⟨⟨true,1161317⟩,⟨true,1152966⟩⟩, ⟨⟨false,120916⟩,⟨false,122178⟩⟩,
        ⟨⟨true,13101⟩,⟨true,12647⟩⟩, ⟨⟨false,1219⟩,⟨false,1575⟩⟩, ⟨⟨true,356⟩,⟨true,13⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13249326953433⟩,⟨false,13262362780655⟩⟩, [
        ⟨⟨false,13195104918493⟩,⟨false,13208162674585⟩⟩,
        ⟨⟨true,1153081388376⟩,⟨true,1150838585674⟩⟩,
        ⟨⟨false,108006562933⟩,⟨false,108309864126⟩⟩,
        ⟨⟨true,10567334071⟩,⟨true,10528936055⟩⟩, ⟨⟨false,1051859250⟩,⟨false,1056572320⟩⟩,
        ⟨⟨true,107503431⟩,⟨true,106934764⟩⟩, ⟨⟨false,11015883⟩,⟨false,11083989⟩⟩,
        ⟨⟨true,1154923⟩,⟨true,1146556⟩⟩, ⟨⟨false,120224⟩,⟨false,121523⟩⟩,
        ⟨⟨true,13059⟩,⟨true,12561⟩⟩, ⟨⟨false,1194⟩,⟨false,1598⟩⟩, ⟨⟨true,388⟩,⟨false,5⟩⟩], [
        ⟨⟨false,13249326953433⟩,⟨false,13262362780655⟩⟩,
        ⟨⟨true,1158370208367⟩,⟨true,1156124738347⟩⟩,
        ⟨⟨false,108534689113⟩,⟨false,108838719124⟩⟩,
        ⟨⟨true,10621147792⟩,⟨true,10582629355⟩⟩, ⟨⟨false,1057390760⟩,⟨false,1062120970⟩⟩,
        ⟨⟨true,108081531⟩,⟨true,107510579⟩⟩, ⟨⟨false,11076322⟩,⟨false,11144736⟩⟩,
        ⟨⟨true,1161349⟩,⟨true,1152950⟩⟩, ⟨⟨false,120900⟩,⟨false,122210⟩⟩,
        ⟨⟨true,13133⟩,⟨true,12631⟩⟩, ⟨⟨false,1203⟩,⟨false,1607⟩⟩, ⟨⟨true,388⟩,⟨false,3⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13356846260336⟩,⟨false,13369898702387⟩⟩, [
        ⟨⟨false,13302621744656⟩,⟨false,13315696141354⟩⟩,
        ⟨⟨true,1152508461426⟩,⟨true,1150259682912⟩⟩,
        ⟨⟨false,108011462724⟩,⟨false,108314835540⟩⟩,
        ⟨⟨true,10567286926⟩,⟨true,10528887895⟩⟩, ⟨⟨false,1051859719⟩,⟨false,1056572847⟩⟩,
        ⟨⟨true,107503446⟩,⟨true,106934731⟩⟩, ⟨⟨false,11015867⟩,⟨false,11084021⟩⟩,
        ⟨⟨true,1154940⟩,⟨true,1146525⟩⟩, ⟨⟨false,120208⟩,⟨false,121555⟩⟩,
        ⟨⟨true,13076⟩,⟨true,12530⟩⟩, ⟨⟨false,1178⟩,⟨false,1630⟩⟩, ⟨⟨true,405⟩,⟨false,36⟩⟩], [
        ⟨⟨false,13356846260336⟩,⟨false,13369898702387⟩⟩,
        ⟨⟨true,1157797257484⟩,⟨true,1155545811865⟩⟩,
        ⟨⟨false,108539589153⟩,⟨false,108843690786⟩⟩,
        ⟨⟨true,10621100644⟩,⟨true,10582581194⟩⟩, ⟨⟨false,1057391229⟩,⟨false,1062121497⟩⟩,
        ⟨⟨true,108081546⟩,⟨true,107510546⟩⟩, ⟨⟨false,11076306⟩,⟨false,11144768⟩⟩,
        ⟨⟨true,1161366⟩,⟨true,1152919⟩⟩, ⟨⟨false,120884⟩,⟨false,122242⟩⟩,
        ⟨⟨true,13150⟩,⟨true,12600⟩⟩, ⟨⟨false,1187⟩,⟨false,1639⟩⟩, ⟨⟨true,405⟩,⟨false,34⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13420895669252⟩,⟨false,13433968141584⟩⟩, [
        ⟨⟨false,13366657904314⟩,⟨false,13379752399031⟩⟩,
        ⟨⟨true,1151237184007⟩,⟨true,1148984394072⟩⟩,
        ⟨⟨false,108037815961⟩,⟨false,108341337516⟩⟩,
        ⟨⟨true,10566718773⟩,⟨true,10528314963⟩⟩, ⟨⟨false,1051872380⟩,⟨false,1056585687⟩⟩,
        ⟨⟨true,107503178⟩,⟨true,106934411⟩⟩, ⟨⟨false,11015853⟩,⟨false,11084055⟩⟩,
        ⟨⟨true,1154956⟩,⟨true,1146493⟩⟩, ⟨⟨false,120192⟩,⟨false,121587⟩⟩,
        ⟨⟨true,13092⟩,⟨true,12498⟩⟩, ⟨⟨false,1162⟩,⟨false,1662⟩⟩, ⟨⟨true,421⟩,⟨false,68⟩⟩], [
        ⟨⟨false,13420895669252⟩,⟨false,13433968141584⟩⟩,
        ⟨⟨true,1156525694377⟩,⟨true,1154270238106⟩⟩,
        ⟨⟨false,108565948765⟩,⟨false,108870199136⟩⟩,
        ⟨⟨true,10620532347⟩,⟨true,10582008117⟩⟩, ⟨⟨false,1057403894⟩,⟨false,1062134338⟩⟩,
        ⟨⟨true,108081278⟩,⟨true,107510226⟩⟩, ⟨⟨false,11076292⟩,⟨false,11144802⟩⟩,
        ⟨⟨true,1161382⟩,⟨true,1152887⟩⟩, ⟨⟨false,120868⟩,⟨false,122274⟩⟩,
        ⟨⟨true,13166⟩,⟨true,12568⟩⟩, ⟨⟨false,1171⟩,⟨false,1671⟩⟩, ⟨⟨true,421⟩,⟨false,66⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13458734541481⟩,⟨false,13471825000964⟩⟩, [
        ⟨⟨false,13404473914208⟩,⟨false,13417586465860⟩⟩,
        ⟨⟨true,1149934283607⟩,⟨true,1147678683951⟩⟩,
        ⟨⟨false,108083368341⟩,⟨false,108387065809⟩⟩,
        ⟨⟨true,10565103053⟩,⟨true,10526690393⟩⟩, ⟨⟨false,1051930465⟩,⟨false,1056644226⟩⟩,
        ⟨⟨true,107501085⟩,⟨true,106932250⟩⟩, ⟨⟨false,11015908⟩,⟨false,11084159⟩⟩,
        ⟨⟨true,1154972⟩,⟨true,1146461⟩⟩, ⟨⟨false,120176⟩,⟨false,121619⟩⟩,
        ⟨⟨true,13108⟩,⟨true,12466⟩⟩, ⟨⟨false,1146⟩,⟨false,1694⟩⟩, ⟨⟨true,437⟩,⟨false,100⟩⟩], [
        ⟨⟨false,13458734541481⟩,⟨false,13471825000964⟩⟩,
        ⟨⟨true,1155221983127⟩,⟨true,1152963718163⟩⟩,
        ⟨⟨false,108611530311⟩,⟨false,108915956596⟩⟩,
        ⟨⟨true,10618915565⟩,⟨true,10580382482⟩⟩, ⟨⟨false,1057462018⟩,⟨false,1062192916⟩⟩,
        ⟨⟨true,108079184⟩,⟨true,107508064⟩⟩, ⟨⟨false,11076347⟩,⟨false,11144906⟩⟩,
        ⟨⟨true,1161398⟩,⟨true,1152855⟩⟩, ⟨⟨false,120852⟩,⟨false,122306⟩⟩,
        ⟨⟨true,13182⟩,⟨true,12536⟩⟩, ⟨⟨false,1155⟩,⟨false,1703⟩⟩, ⟨⟨true,437⟩,⟨false,98⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13480904027699⟩,⟨false,13494008729330⟩⟩, [
        ⟨⟨false,13426616393646⟩,⟨false,13439743242432⟩⟩,
        ⟨⟨true,1148846386078⟩,⟨true,1146588776052⟩⟩,
        ⟨⟨false,108137207949⟩,⟨false,108441075821⟩⟩,
        ⟨⟨true,10562419031⟩,⟨true,10523994483⟩⟩, ⟨⟨false,1052065214⟩,⟨false,1056779777⟩⟩,
        ⟨⟨true,107494295⟩,⟨true,106925366⟩⟩, ⟨⟨false,11016232⟩,⟨false,11084535⟩⟩,
        ⟨⟨true,1154980⟩,⟨true,1146420⟩⟩, ⟨⟨false,120160⟩,⟨false,121651⟩⟩,
        ⟨⟨true,13124⟩,⟨true,12434⟩⟩, ⟨⟨false,1130⟩,⟨false,1726⟩⟩, ⟨⟨true,453⟩,⟨false,132⟩⟩], [
        ⟨⟨false,13480904027699⟩,⟨false,13494008729330⟩⟩,
        ⟨⟨true,1154132739305⟩,⟨true,1151872464885⟩⟩,
        ⟨⟨false,108665437522⟩,⟨false,108970034245⟩⟩,
        ⟨⟨true,10616228123⟩,⟨true,10577683148⟩⟩, ⟨⟨false,1057596941⟩,⟨false,1062328642⟩⟩,
        ⟨⟨true,108072385⟩,⟨true,107501169⟩⟩, ⟨⟨false,11076671⟩,⟨false,11145282⟩⟩,
        ⟨⟨true,1161405⟩,⟨true,1152814⟩⟩, ⟨⟨false,120836⟩,⟨false,122338⟩⟩,
        ⟨⟨true,13198⟩,⟨true,12504⟩⟩, ⟨⟨false,1139⟩,⟨false,1735⟩⟩, ⟨⟨true,453⟩,⟨false,130⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13493785557968⟩,⟨false,13506900744032⟩⟩, [
        ⟨⟨false,13439471493911⟩,⟨false,13452608863792⟩⟩,
        ⟨⟨true,1148025136022⟩,⟨true,1145766061053⟩⟩,
        ⟨⟨false,108189901144⟩,⟨false,108493919157⟩⟩,
        ⟨⟨true,10559023289⟩,⟨true,10520585462⟩⟩, ⟨⟨false,1052284989⟩,⟨false,1057000670⟩⟩,
        ⟨⟨true,107480030⟩,⟨true,106910968⟩⟩, ⟨⟨false,11017139⟩,⟨false,11085498⟩⟩,
        ⟨⟨true,1154943⟩,⟨true,1146335⟩⟩, ⟨⟨false,120144⟩,⟨false,121683⟩⟩,
        ⟨⟨true,13140⟩,⟨true,12402⟩⟩, ⟨⟨false,1114⟩,⟨false,1758⟩⟩, ⟨⟨true,469⟩,⟨false,164⟩⟩], [
        ⟨⟨false,13493785557968⟩,⟨false,13506900744032⟩⟩,
        ⟨⟨true,1153309785961⟩,⟨true,1151048047215⟩⟩,
        ⟨⟨false,108718240958⟩,⟨false,109022987906⟩⟩,
        ⟨⟨true,10612825217⟩,⟨true,10574266947⟩⟩, ⟨⟨false,1057817185⟩,⟨false,1062550004⟩⟩,
        ⟨⟨true,108058092⟩,⟨true,107486742⟩⟩, ⟨⟨false,11077583⟩,⟨false,11146246⟩⟩,
        ⟨⟨true,1161368⟩,⟨true,1152729⟩⟩, ⟨⟨false,120820⟩,⟨false,122370⟩⟩,
        ⟨⟨true,13214⟩,⟨true,12472⟩⟩, ⟨⟨false,1123⟩,⟨false,1767⟩⟩, ⟨⟨true,469⟩,⟨false,162⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13501208459036⟩,⟨false,13514330992576⟩⟩, [
        ⟨⟨false,13446871326855⟩,⟨false,13460016065088⟩⟩,
        ⟨⟨true,1147442669509⟩,⟨true,1145182529761⟩⟩,
        ⟨⟨false,108235881697⟩,⟨false,108540024418⟩⟩,
        ⟨⟨true,10555383002⟩,⟨true,10516931925⟩⟩, ⟨⟨false,1052574020⟩,⟨false,1057291042⟩⟩,
        ⟨⟨true,107457036⟩,⟨true,106887802⟩⟩, ⟨⟨false,11018953⟩,⟨false,11087374⟩⟩,
        ⟨⟨true,1154819⟩,⟨true,1146163⟩⟩, ⟨⟨false,120130⟩,⟨false,121717⟩⟩,
        ⟨⟨true,13156⟩,⟨true,12370⟩⟩, ⟨⟨false,1098⟩,⟨false,1790⟩⟩, ⟨⟨true,485⟩,⟨false,196⟩⟩], [
        ⟨⟨false,13501208459036⟩,⟨false,13514330992576⟩⟩,
        ⟨⟨true,1152725493078⟩,⟨true,1150462689611⟩⟩,
        ⟨⟨false,108764366529⟩,⟨false,109069238314⟩⟩,
        ⟨⟨true,10609173381⟩,⟨true,10570601840⟩⟩, ⟨⟨false,1058107140⟩,⟨false,1062841303⟩⟩,
        ⟨⟨true,108035025⟩,⟨true,107463503⟩⟩, ⟨⟨false,11079402⟩,⟨false,11148126⟩⟩,
        ⟨⟨true,1161244⟩,⟨true,1152557⟩⟩, ⟨⟨false,120806⟩,⟨false,122404⟩⟩,
        ⟨⟨true,13230⟩,⟨true,12440⟩⟩, ⟨⟨false,1107⟩,⟨false,1799⟩⟩, ⟨⟨true,485⟩,⟨false,194⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13505450494254⟩,⟨false,13518577991830⟩⟩, [
        ⟨⟨false,13451094745698⟩,⟨false,13464244457627⟩⟩,
        ⟨⟨true,1147047288210⟩,⟨true,1144786388690⟩⟩,
        ⟨⟨false,108272972607⟩,⟨false,108577214923⟩⟩,
        ⟨⟨true,10551896336⟩,⟨true,10513432999⟩⟩, ⟨⟨false,1052902452⟩,⟨false,1057620924⟩⟩,
        ⟨⟨true,107426054⟩,⟨true,106856618⟩⟩, ⟨⟨false,11021862⟩,⟨false,11090349⟩⟩,
        ⟨⟨true,1154565⟩,⟨true,1145859⟩⟩, ⟨⟨false,120133⟩,⟨false,121768⟩⟩,
        ⟨⟨true,13172⟩,⟨true,12338⟩⟩, ⟨⟨false,1082⟩,⟨false,1822⟩⟩, ⟨⟨true,501⟩,⟨false,228⟩⟩], [
        ⟨⟨false,13505450494254⟩,⟨false,13518577991830⟩⟩,
        ⟨⟨true,1152328361713⟩,⟨true,1150064798031⟩⟩,
        ⟨⟨false,108801622298⟩,⟨false,109106593850⟩⟩,
        ⟨⟨true,10605671153⟩,⟨true,10567087325⟩⟩, ⟨⟨false,1058437044⟩,⟨false,1063172660⟩⟩,
        ⟨⟨true,108003905⟩,⟨true,107432177⟩⟩, ⟨⟨false,11082324⟩,⟨false,11151114⟩⟩,
        ⟨⟨true,1160988⟩,⟨true,1152252⟩⟩, ⟨⟨false,120809⟩,⟨false,122455⟩⟩,
        ⟨⟨true,13246⟩,⟨true,12408⟩⟩, ⟨⟨false,1091⟩,⟨false,1831⟩⟩, ⟨⟨true,501⟩,⟨false,226⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13507854686813⟩,⟨false,13520985442083⟩⟩, [
        ⟨⟨false,13453484761464⟩,⟨false,13466637733702⟩⟩,
        ⟨⟨true,1146787748524⟩,⟨true,1144526318252⟩⟩,
        ⟨⟨false,108301200728⟩,⟨false,108605520367⟩⟩,
        ⟨⟨true,10548821439⟩,⟨true,10510347407⟩⟩, ⟨⟨false,1053237912⟩,⟨false,1057957832⟩⟩,
        ⟨⟨true,107389418⟩,⟨true,106819753⟩⟩, ⟨⟨false,11025852⟩,⟨false,11094406⟩⟩,
        ⟨⟨true,1154149⟩,⟨true,1145394⟩⟩, ⟨⟨false,120157⟩,⟨false,121840⟩⟩,
        ⟨⟨true,13188⟩,⟨true,12306⟩⟩, ⟨⟨false,1066⟩,⟨false,1854⟩⟩, ⟨⟨true,517⟩,⟨false,260⟩⟩], [
        ⟨⟨false,13507854686813⟩,⟨false,13520985442083⟩⟩,
        ⟨⟨true,1152067277705⟩,⟨true,1149803182468⟩⟩,
        ⟨⟨false,108830018909⟩,⟨false,109135067994⟩⟩,
        ⟨⟨true,10602577845⟩,⟨true,10563983286⟩⟩, ⟨⟨false,1058774518⟩,⟨false,1063511588⟩⟩,
        ⟨⟨true,107967050⟩,⟨true,107395093⟩⟩, ⟨⟨false,11086335⟩,⟨false,11155198⟩⟩,
        ⟨⟨true,1160570⟩,⟨true,1151783⟩⟩, ⟨⟨false,120833⟩,⟨false,122527⟩⟩,
        ⟨⟨true,13262⟩,⟨true,12376⟩⟩, ⟨⟨false,1075⟩,⟨false,1863⟩⟩, ⟨⟨true,517⟩,⟨false,258⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,844267857042⟩,⟨false,854084925148⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,844267857042⟩,⟨false,854084925148⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z99B0
