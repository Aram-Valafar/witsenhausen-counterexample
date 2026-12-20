import Discharge.CalEarly.P3Z102D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z102B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z102D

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

private def midA : Iv := ⟨⟨false,22752179467226⟩,⟨false,22754219327702⟩⟩
private def halfA : Iv := ⟨⟨false,4017184702249⟩,⟨false,4017248145983⟩⟩
private def midB : Iv := ⟨⟨false,30770709698946⟩,⟨false,30771761351050⟩⟩
private def halfB : Iv := ⟨⟨false,4000293877366⟩,⟨false,4001345529470⟩⟩
private def midDiff : Iv := ⟨⟨true,8018530231721⟩,⟨true,8017542023345⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142447124857⟩,⟨true,4142388242926⟩⟩,
    ⟨⟨false,132078611435⟩,⟨false,132079542330⟩⟩, ⟨⟨false,1182747009⟩,⟨false,1182837962⟩⟩,
    ⟨⟨true,13610292⟩,⟨true,13610156⟩⟩, ⟨⟨true,1050712⟩,⟨true,1050618⟩⟩,
    ⟨⟨false,10869⟩,⟨false,10873⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142391268062⟩,⟨false,4142444135428⟩⟩,
    ⟨⟨false,126891269845⟩,⟨false,126927307889⟩⟩, ⟨⟨false,1365031273⟩,⟨false,1365705955⟩⟩,
    ⟨⟨true,10790390⟩,⟨true,10777370⟩⟩, ⟨⟨true,1142587⟩,⟨true,1141283⟩⟩,
    ⟨⟨false,3656⟩,⟨false,3679⟩⟩, ⟨⟨false,1626⟩,⟨false,1633⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1858351155229⟩,⟨false,1858964628065⟩⟩, [
        ⟨⟨false,1846670289058⟩,⟨false,1847290454965⟩⟩,
        ⟨⟨true,207308836480⟩,⟨true,207133143884⟩⟩,
        ⟨⟨false,23265174666⟩,⟨false,23297064152⟩⟩, ⟨⟨true,2621684470⟩,⟨true,2616703847⟩⟩,
        ⟨⟨false,294705666⟩,⟨false,295426657⟩⟩, ⟨⟨true,33335151⟩,⟨true,33235419⟩⟩,
        ⟨⟨false,3753045⟩,⟨false,3766455⟩⟩, ⟨⟨true,426133⟩,⟨true,424342⟩⟩,
        ⟨⟨false,48028⟩,⟨false,48286⟩⟩, ⟨⟨true,5498⟩,⟨true,5422⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1858351155229⟩,⟨false,1858964628065⟩⟩,
        ⟨⟨true,208622576368⟩,⟨true,208446936204⟩⟩,
        ⟨⟨false,23413141401⟩,⟨false,23445105347⟩⟩, ⟨⟨true,2638389187⟩,⟨true,2633390926⟩⟩,
        ⟨⟨false,296590044⟩,⟨false,297314092⟩⟩, ⟨⟨true,33548687⟩,⟨true,33448487⟩⟩,
        ⟨⟨false,3777167⟩,⟨false,3790640⟩⟩, ⟨⟨true,428874⟩,⟨true,427076⟩⟩,
        ⟨⟨false,48335⟩,⟨false,48598⟩⟩, ⟨⟨true,5534⟩,⟨true,5458⟩⟩,
        ⟨⟨false,597⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3208603475452⟩,⟨false,3209611256581⟩⟩, [
        ⟨⟨false,3190482383466⟩,⟨false,3191501616471⟩⟩,
        ⟨⟨true,338636883863⟩,⟨true,338345057482⟩⟩,
        ⟨⟨false,36100367372⟩,⟨false,36151334922⟩⟩, ⟨⟨true,3882144685⟩,⟨true,3874521356⟩⟩,
        ⟨⟨false,418189210⟩,⟨false,419247230⟩⟩, ⟨⟨true,45520207⟩,⟨true,45379509⟩⟩,
        ⟨⟨false,4949420⟩,⟨false,4967681⟩⟩, ⟨⟨true,544771⟩,⟨true,542391⟩⟩,
        ⟨⟨false,59679⟩,⟨false,60041⟩⟩, ⟨⟨true,6684⟩,⟨true,6555⟩⟩,
        ⟨⟨false,684⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3208603475452⟩,⟨false,3209611256581⟩⟩,
        ⟨⟨true,340581677016⟩,⟨true,340289980899⟩⟩,
        ⟨⟨false,36310294530⟩,⟨false,36361367846⟩⟩, ⟨⟨true,3904949994⟩,⟨true,3897302038⟩⟩,
        ⟨⟨false,420673915⟩,⟨false,421736068⟩⟩, ⟨⟨true,45793132⟩,⟨true,45651819⟩⟩,
        ⟨⟨false,4979400⟩,⟨false,4997743⟩⟩, ⟨⟨true,548092⟩,⟨true,545703⟩⟩,
        ⟨⟨false,60042⟩,⟨false,60408⟩⟩, ⟨⟨true,6726⟩,⟨true,6595⟩⟩,
        ⟨⟨false,687⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4181532540588⟩,⟨false,4182787427849⟩⟩, [
        ⟨⟨false,4160049192152⟩,⟨false,4161318724066⟩⟩,
        ⟨⟨true,419233113803⟩,⟨true,418864852391⟩⟩,
        ⟨⟨false,42804392116⟩,⟨false,42866476507⟩⟩, ⟨⟨true,4443058556⟩,⟨true,4434100475⟩⟩,
        ⟨⟨false,465012526⟩,⟨false,466217152⟩⟩, ⟨⟨true,49463028⟩,⟨true,49307001⟩⟩,
        ⟨⟨false,5279623⟩,⟨false,5299461⟩⟩, ⟨⟨true,572769⟩,⟨true,570205⟩⟩,
        ⟨⟨false,62008⟩,⟨false,62432⟩⟩, ⟨⟨true,6910⟩,⟨true,6730⟩⟩,
        ⟨⟨false,677⟩,⟨false,829⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4181532540588⟩,⟨false,4182787427849⟩⟩,
        ⟨⟨true,421458491597⟩,⟨true,421090422294⟩⟩,
        ⟨⟨false,43037802800⟩,⟨false,43100005320⟩⟩, ⟨⟨true,4467836204⟩,⟨true,4458850955⟩⟩,
        ⟨⟨false,467662847⟩,⟨false,468871953⟩⟩, ⟨⟨true,49749948⟩,⟨true,49593267⟩⟩,
        ⟨⟨false,5310781⟩,⟨false,5330705⟩⟩, ⟨⟨true,576188⟩,⟨true,573615⟩⟩,
        ⟨⟨false,62378⟩,⟨false,62806⟩⟩, ⟨⟨true,6952⟩,⟨true,6772⟩⟩,
        ⟨⟨false,680⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4876759360336⟩,⟨false,4878164406132⟩⟩, [
        ⟨⟨false,4853643627869⟩,⟨false,4855065332567⟩⟩,
        ⟨⟨true,466713337080⟩,⟨true,466294851602⟩⟩,
        ⟨⟨false,46060126385⟩,⟨false,46128474298⟩⟩, ⟨⟨true,4668006883⟩,⟨true,4658417444⟩⟩,
        ⟨⟨false,480524072⟩,⟨false,481786599⟩⟩, ⟨⟨true,50544504⟩,⟨true,50383416⟩⟩,
        ⟨⟨false,5354564⟩,⟨false,5374856⟩⟩, ⟨⟨true,578062⟩,⟨true,575421⟩⟩,
        ⟨⟨false,62352⟩,⟨false,62827⟩⟩, ⟨⟨true,6959⟩,⟨true,6731⟩⟩,
        ⟨⟨false,661⟩,⟨false,861⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4876759360336⟩,⟨false,4878164406132⟩⟩,
        ⟨⟨true,469051147076⟩,⟨true,468632891736⟩⟩,
        ⟨⟨false,46301314443⟩,⟨false,46369785018⟩⟩, ⟨⟨true,4693325072⟩,⟨true,4683707642⟩⟩,
        ⟨⟨false,483211975⟩,⟨false,484479079⟩⟩, ⟨⟨true,50834063⟩,⟨true,50672309⟩⟩,
        ⟨⟨false,5385904⟩,⟨false,5406285⟩⟩, ⟨⟨true,581495⟩,⟨true,578844⟩⟩,
        ⟨⟨false,62722⟩,⟨false,63202⟩⟩, ⟨⟨true,7001⟩,⟨true,6773⟩⟩,
        ⟨⟨false,664⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5369423499440⟩,⟨false,5370916256875⟩⟩, [
        ⟨⟨false,5345593422925⟩,⟨false,5347104017093⟩⟩,
        ⟨⟨true,493139007280⟩,⟨true,492687504752⟩⟩,
        ⟨⟨false,47484895776⟩,⟨false,47556606233⟩⟩, ⟨⟨true,4745658468⟩,⟨true,4735797531⟩⟩,
        ⟨⟨false,484751187⟩,⟨false,486033595⟩⟩, ⟨⟨true,50778110⟩,⟨true,50615613⟩⟩,
        ⟨⟨false,5367372⟩,⟨false,5387790⟩⟩, ⟨⟨true,578805⟩,⟨true,576108⟩⟩,
        ⟨⟨false,62367⟩,⟨false,62891⟩⟩, ⟨⟨true,6991⟩,⟨true,6715⟩⟩,
        ⟨⟨false,645⟩,⟨false,893⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5369423499440⟩,⟨false,5370916256875⟩⟩,
        ⟨⟨true,495515594812⟩,⟨true,495064341355⟩⟩,
        ⟨⟨false,47728203219⟩,⟨false,47800037834⟩⟩, ⟨⟨true,4771093308⟩,⟨true,4761204156⟩⟩,
        ⟨⟨false,487445522⟩,⟨false,488732524⟩⟩, ⟨⟨true,51068029⟩,⟨true,50904864⟩⟩,
        ⟨⟨false,5398733⟩,⟨false,5419239⟩⟩, ⟨⟨true,582238⟩,⟨true,579532⟩⟩,
        ⟨⟨false,62737⟩,⟨false,63266⟩⟩, ⟨⟨true,7033⟩,⟨true,6757⟩⟩,
        ⟨⟨false,648⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5715645353744⟩,⟨false,5717186628266⟩⟩, [
        ⟨⟨false,5691550284182⟩,⟨false,5693110013797⟩⟩,
        ⟨⟨true,506599865139⟩,⟨true,506126585885⟩⟩,
        ⟨⟨false,48013216172⟩,⟨false,48086597891⟩⟩, ⟨⟨true,4766765177⟩,⟨true,4756803986⟩⟩,
        ⟨⟨false,485595354⟩,⟨false,486883236⟩⟩, ⟨⟨true,50812669⟩,⟨true,50649862⟩⟩,
        ⟨⟨false,5368751⟩,⟨false,5389230⟩⟩, ⟨⟨true,578889⟩,⟨true,576143⟩⟩,
        ⟨⟨false,62351⟩,⟨false,62923⟩⟩, ⟨⟨true,7023⟩,⟨true,6699⟩⟩,
        ⟨⟨false,629⟩,⟨false,925⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5715645353744⟩,⟨false,5717186628266⟩⟩,
        ⟨⟨true,508986981629⟩,⟨true,508513958674⟩⟩,
        ⟨⟨false,48256947027⟩,⟨false,48330453338⟩⟩, ⟨⟨true,4792217248⟩,⟨true,4782227798⟩⟩,
        ⟨⟨false,488290396⟩,⟨false,489582875⟩⟩, ⟨⟨true,51102616⟩,⟨true,50939139⟩⟩,
        ⟨⟨false,5400113⟩,⟨false,5420681⟩⟩, ⟨⟨true,582322⟩,⟨true,579567⟩⟩,
        ⟨⟨false,62721⟩,⟨false,63298⟩⟩, ⟨⟨true,7065⟩,⟨true,6741⟩⟩,
        ⟨⟨false,632⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5956934116879⟩,⟨false,5958500069863⟩⟩, [
        ⟨⟨false,5932767196641⟩,⟨false,5934351872032⟩⟩,
        ⟨⟨true,512397362771⟩,⟨true,511909631648⟩⟩,
        ⟨⟨false,48156268339⟩,⟨false,48230366189⟩⟩, ⟨⟨true,4770431372⟩,⟨true,4760442402⟩⟩,
        ⟨⟨false,485690133⟩,⟨false,486979031⟩⟩, ⟨⟨true,50815243⟩,⟨true,50652361⟩⟩,
        ⟨⟨false,5368794⟩,⟨false,5389322⟩⟩, ⟨⟨true,578921⟩,⟨true,576127⟩⟩,
        ⟨⟨false,62335⟩,⟨false,62955⟩⟩, ⟨⟨true,7055⟩,⟨true,6683⟩⟩,
        ⟨⟨false,613⟩,⟨false,957⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5956934116879⟩,⟨false,5958500069863⟩⟩,
        ⟨⟨true,514786304874⟩,⟨true,514298831745⟩⟩,
        ⟨⟨false,48400046802⟩,⟨false,48474269333⟩⟩, ⟨⟨true,4795884714⟩,⟨true,4785867480⟩⟩,
        ⟨⟨false,488385210⟩,⟨false,489678706⟩⟩, ⟨⟨true,51105191⟩,⟨true,50941640⟩⟩,
        ⟨⟨false,5400156⟩,⟨false,5420773⟩⟩, ⟨⟨true,582354⟩,⟨true,579551⟩⟩,
        ⟨⟨false,62705⟩,⟨false,63330⟩⟩, ⟨⟨true,7097⟩,⟨true,6725⟩⟩,
        ⟨⟨false,616⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6123696774608⟩,⟨false,6125273478710⟩⟩, [
        ⟨⟨false,6099521430016⟩,⟨false,6101116920170⟩⟩,
        ⟨⟨true,513913595242⟩,⟨true,513416189331⟩⟩,
        ⟨⟨false,48172952752⟩,⟨false,48247250598⟩⟩, ⟨⟨true,4770639517⟩,⟨true,4760646889⟩⟩,
        ⟨⟨false,485692770⟩,⟨false,486981769⟩⟩, ⟨⟨true,50815307⟩,⟨true,50652376⟩⟩,
        ⟨⟨false,5368778⟩,⟨false,5389354⟩⟩, ⟨⟨true,578953⟩,⟨true,576111⟩⟩,
        ⟨⟨false,62319⟩,⟨false,62987⟩⟩, ⟨⟨true,7087⟩,⟨true,6667⟩⟩,
        ⟨⟨false,597⟩,⟨false,989⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6123696774608⟩,⟨false,6125273478710⟩⟩,
        ⟨⟨true,516302640491⟩,⟨true,515805492603⟩⟩,
        ⟨⟨false,48416732550⟩,⟨false,48491155090⟩⟩, ⟨⟨true,4796092877⟩,⟨true,4786071985⟩⟩,
        ⟨⟨false,488387847⟩,⟨false,489681444⟩⟩, ⟨⟨true,51105255⟩,⟨true,50941655⟩⟩,
        ⟨⟨false,5400140⟩,⟨false,5420805⟩⟩, ⟨⟨true,582386⟩,⟨true,579535⟩⟩,
        ⟨⟨false,62689⟩,⟨false,63362⟩⟩, ⟨⟨true,7129⟩,⟨true,6709⟩⟩,
        ⟨⟨false,600⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6237992895521⟩,⟨false,6239576925545⟩⟩, [
        ⟨⟨false,6213814449052⟩,⟨false,6215417296554⟩⟩,
        ⟨⟨true,513237469149⟩,⟨true,512733505316⟩⟩,
        ⟨⟨false,48179081364⟩,⟨false,48253466343⟩⟩, ⟨⟨true,4770576876⟩,⟨true,4760582941⟩⟩,
        ⟨⟨false,485693438⟩,⟨false,486982500⟩⟩, ⟨⟨true,50815320⟩,⟨true,50652341⟩⟩,
        ⟨⟨false,5368762⟩,⟨false,5389386⟩⟩, ⟨⟨true,578970⟩,⟨true,576080⟩⟩,
        ⟨⟨false,62303⟩,⟨false,63019⟩⟩, ⟨⟨true,7104⟩,⟨true,6636⟩⟩,
        ⟨⟨false,581⟩,⟨false,1021⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6237992895521⟩,⟨false,6239576925545⟩⟩,
        ⟨⟨true,515626482602⟩,⟨true,515122777088⟩⟩,
        ⟨⟨false,48422861506⟩,⟨false,48497371189⟩⟩, ⟨⟨true,4796030231⟩,⟨true,4786008033⟩⟩,
        ⟨⟨false,488388515⟩,⟨false,489682175⟩⟩, ⟨⟨true,51105268⟩,⟨true,50941620⟩⟩,
        ⟨⟨false,5400124⟩,⟨false,5420837⟩⟩, ⟨⟨true,582403⟩,⟨true,579504⟩⟩,
        ⟨⟨false,62673⟩,⟨false,63394⟩⟩, ⟨⟨true,7146⟩,⟨true,6678⟩⟩,
        ⟨⟨false,584⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6315677332715⟩,⟨false,6317269622574⟩⟩, [
        ⟨⟨false,6291480952167⟩,⟨false,6293092146223⟩⟩,
        ⟨⟨true,511607173616⟩,⟨true,511098703393⟩⟩,
        ⟨⟨false,48214767781⟩,⟨false,48289333231⟩⟩, ⟨⟨true,4769765679⟩,⟨true,4759765476⟩⟩,
        ⟨⟨false,485712486⟩,⟨false,487001771⟩⟩, ⟨⟨true,50814882⟩,⟨true,50651851⟩⟩,
        ⟨⟨false,5368752⟩,⟨false,5389424⟩⟩, ⟨⟨true,578986⟩,⟨true,576048⟩⟩,
        ⟨⟨false,62287⟩,⟨false,63051⟩⟩, ⟨⟨true,7120⟩,⟨true,6604⟩⟩,
        ⟨⟨false,565⟩,⟨false,1053⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6315677332715⟩,⟨false,6317269622574⟩⟩,
        ⟨⟨true,513995779280⟩,⟨true,513487568513⟩⟩,
        ⟨⟨false,48458557508⟩,⟨false,48533247657⟩⟩, ⟨⟨true,4795218804⟩,⟨true,4785190337⟩⟩,
        ⟨⟨false,488407568⟩,⟨false,489701453⟩⟩, ⟨⟨true,51104830⟩,⟨true,50941130⟩⟩,
        ⟨⟨false,5400114⟩,⟨false,5420875⟩⟩, ⟨⟨true,582419⟩,⟨true,579472⟩⟩,
        ⟨⟨false,62657⟩,⟨false,63426⟩⟩, ⟨⟨true,7162⟩,⟨true,6646⟩⟩,
        ⟨⟨false,568⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6368039255763⟩,⟨false,6369639340579⟩⟩, [
        ⟨⟨false,6343808103405⟩,⟨false,6345427192979⟩⟩,
        ⟨⟨true,509716448948⟩,⟨true,509204847290⟩⟩,
        ⟨⟨false,48284078786⟩,⟨false,48358859663⟩⟩, ⟨⟨true,4767188912⟩,⟨true,4757176958⟩⟩,
        ⟨⟨false,485809557⟩,⟨false,487099473⟩⟩, ⟨⟨true,50811201⟩,⟨true,50648095⟩⟩,
        ⟨⟨false,5368871⟩,⟨false,5389593⟩⟩, ⟨⟨true,579002⟩,⟨true,576016⟩⟩,
        ⟨⟨false,62271⟩,⟨false,63083⟩⟩, ⟨⟨true,7136⟩,⟨true,6572⟩⟩,
        ⟨⟨false,549⟩,⟨false,1085⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6368039255763⟩,⟨false,6369639340579⟩⟩,
        ⟨⟨true,512103761908⟩,⟨true,511592421545⟩⟩,
        ⟨⟨false,48527917232⟩,⟨false,48602822793⟩⟩, ⟨⟨true,4792640178⟩,⟨true,4782599958⟩⟩,
        ⟨⟨false,488504711⟩,⟨false,489799227⟩⟩, ⟨⟨true,51101145⟩,⟨true,50937370⟩⟩,
        ⟨⟨false,5400234⟩,⟨false,5421044⟩⟩, ⟨⟨true,582435⟩,⟨true,579440⟩⟩,
        ⟨⟨false,62641⟩,⟨false,63458⟩⟩, ⟨⟨true,7178⟩,⟨true,6614⟩⟩,
        ⟨⟨false,552⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6403039911696⟩,⟨false,6404646706867⟩⟩, [
        ⟨⟨false,6378762227892⟩,⟨false,6380388120603⟩⟩,
        ⟨⟨true,507921889042⟩,⟨true,507408090200⟩⟩,
        ⟨⟨false,48376879217⟩,⟨false,48451872370⟩⟩, ⟨⟨true,4762355379⟩,⟨true,4752327510⟩⟩,
        ⟨⟨false,486063070⟩,⟨false,487354116⟩⟩, ⟨⟨true,50797834⟩,⟨true,50634610⟩⟩,
        ⟨⟨false,5369558⟩,⟨false,5390335⟩⟩, ⟨⟨true,578987⟩,⟨true,575953⟩⟩,
        ⟨⟨false,62255⟩,⟨false,63115⟩⟩, ⟨⟨true,7152⟩,⟨true,6540⟩⟩,
        ⟨⟨false,533⟩,⟨false,1117⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6403039911696⟩,⟨false,6404646706867⟩⟩,
        ⟨⟨true,510306778502⟩,⟨true,509793243109⟩⟩,
        ⟨⟨false,48620844787⟩,⟨false,48695962632⟩⟩, ⟨⟨true,4787799930⟩,⟨true,4777743788⟩⟩,
        ⟨⟨false,488758579⟩,⟨false,490054227⟩⟩, ⟨⟨true,51087762⟩,⟨true,50923866⟩⟩,
        ⟨⟨false,5400922⟩,⟨false,5421787⟩⟩, ⟨⟨true,582420⟩,⟨true,579377⟩⟩,
        ⟨⟨false,62625⟩,⟨false,63490⟩⟩, ⟨⟨true,7194⟩,⟨true,6582⟩⟩,
        ⟨⟨false,536⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6426241398091⟩,⟨false,6427853642988⟩⟩, [
        ⟨⟨false,6401911987110⟩,⟨false,6403543405557⟩⟩,
        ⟨⟨true,506379807885⟩,⟨true,505864455982⟩⟩,
        ⟨⟨false,48480045248⟩,⟨false,48555228586⟩⟩, ⟨⟨true,4755423503⟩,⟨true,4745377294⟩⟩,
        ⟨⟨false,486530822⟩,⟨false,487823503⟩⟩, ⟨⟨true,50766157⟩,⟨true,50602754⟩⟩,
        ⟨⟨false,5371692⟩,⟨false,5392525⟩⟩, ⟨⟨true,578865⟩,⟨true,575782⟩⟩,
        ⟨⟨false,62241⟩,⟨false,63149⟩⟩, ⟨⟨true,7168⟩,⟨true,6508⟩⟩,
        ⟨⟨false,517⟩,⟨false,1149⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6426241398091⟩,⟨false,6427853642988⟩⟩,
        ⟨⟨true,508761221813⟩,⟨true,508246135435⟩⟩,
        ⟨⟨false,48724245351⟩,⟨false,48799553423⟩⟩, ⟨⟨true,4780852160⟩,⟨true,4770777661⟩⟩,
        ⟨⟨false,489227411⟩,⟨false,490524697⟩⟩, ⟨⟨true,51056013⟩,⟨true,50891936⟩⟩,
        ⟨⟨false,5403062⟩,⟨false,5423984⟩⟩, ⟨⟨true,582297⟩,⟨true,579206⟩⟩,
        ⟨⟨false,62611⟩,⟨false,63524⟩⟩, ⟨⟨true,7210⟩,⟨true,6550⟩⟩,
        ⟨⟨false,520⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6441493667338⟩,⟨false,6443110157942⟩⟩, [
        ⟨⟨false,6417112910544⟩,⟨false,6418748632099⟩⟩,
        ⟨⟨true,505134089795⟩,⟨true,504617624060⟩⟩,
        ⟨⟨false,48582424066⟩,⟨false,48657768575⟩⟩, ⟨⟨true,4746985140⟩,⟨true,4736920023⟩⟩,
        ⟨⟨false,487228334⟩,⟨false,488523052⟩⟩, ⟨⟨true,50708357⟩,⟨true,50544703⟩⟩,
        ⟨⟨false,5376476⟩,⟨false,5397377⟩⟩, ⟨⟨true,578488⟩,⟨true,575356⟩⟩,
        ⟨⟨false,62251⟩,⟨false,63207⟩⟩, ⟨⟨true,7184⟩,⟨true,6476⟩⟩,
        ⟨⟨false,501⟩,⟨false,1181⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6441493667338⟩,⟨false,6443110157942⟩⟩,
        ⟨⟨true,507511271591⟩,⟨true,506995073334⟩⟩,
        ⟨⟨false,48826973996⟩,⟨false,48902443325⟩⟩, ⟨⟨true,4772384797⟩,⟨true,4762291367⟩⟩,
        ⟨⟨false,489927335⟩,⟨false,491226662⟩⟩, ⟨⟨true,50998011⟩,⟨true,50833685⟩⟩,
        ⟨⟨false,5407861⟩,⟨false,5428850⟩⟩, ⟨⟨true,581919⟩,⟨true,578779⟩⟩,
        ⟨⟨false,62621⟩,⟨false,63582⟩⟩, ⟨⟨true,7226⟩,⟨true,6518⟩⟩,
        ⟨⟨false,504⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6451437004043⟩,⟨false,6453056697965⟩⟩, [
        ⟨⟨false,6427009092106⟩,⟨false,6428648057582⟩⟩,
        ⟨⟨true,504170696285⟩,⟨true,503653419011⟩⟩,
        ⟨⟨false,48676402333⟩,⟨false,48751878492⟩⟩, ⟨⟨true,4737798723⟩,⟨true,4727715488⟩⟩,
        ⟨⟨false,488128166⟩,⟨false,489425170⟩⟩, ⟨⟨true,50620057⟩,⟨true,50456087⟩⟩,
        ⟨⟨false,5385139⟩,⟨false,5406118⟩⟩, ⟨⟨true,577656⟩,⟨true,574473⟩⟩,
        ⟨⟨false,62312⟩,⟨false,63316⟩⟩, ⟨⟨true,7200⟩,⟨true,6444⟩⟩,
        ⟨⟨false,485⟩,⟨false,1213⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6451437004043⟩,⟨false,6453056697965⟩⟩,
        ⟨⟨true,506543268542⟩,⟨true,506026260202⟩⟩,
        ⟨⟨false,48921403777⟩,⟨false,48997004880⟩⟩, ⟨⟨true,4763154060⟩,⟨true,4753042475⟩⟩,
        ⟨⟨false,490831526⟩,⟨false,492133147⟩⟩, ⟨⟨true,50909279⟩,⟨true,50744638⟩⟩,
        ⟨⟨false,5416567⟩,⟨false,5437635⟩⟩, ⟨⟨true,581084⟩,⟨true,577891⟩⟩,
        ⟨⟨false,62682⟩,⟨false,63691⟩⟩, ⟨⟨true,7242⟩,⟨true,6486⟩⟩,
        ⟨⟨false,488⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6457865492318⟩,⟨false,6459487540747⟩⟩, [
        ⟨⟨false,6433396700645⟩,⟨false,6435038047637⟩⟩,
        ⟨⟨true,503450093683⟩,⟨true,502932227461⟩⟩,
        ⟨⟨false,48757820598⟩,⟨false,48833401356⟩⟩, ⟨⟨true,4728585425⟩,⟨true,4718485744⟩⟩,
        ⟨⟨false,489172351⟩,⟨false,490471764⟩⟩, ⟨⟨true,50501548⟩,⟨true,50337210⟩⟩,
        ⟨⟨false,5398591⟩,⟨false,5419662⟩⟩, ⟨⟨true,576147⟩,⟨true,572907⟩⟩,
        ⟨⟨false,62462⟩,⟨false,63515⟩⟩, ⟨⟨true,7204⟩,⟨true,6400⟩⟩,
        ⟨⟨false,469⟩,⟨false,1245⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6457865492318⟩,⟨false,6459487540747⟩⟩,
        ⟨⟨true,505818039864⟩,⟨true,505300443471⟩⟩,
        ⟨⟨false,49003346342⟩,⟨false,49079052214⟩⟩, ⟨⟨true,4753881247⟩,⟨true,4743753169⟩⟩,
        ⟨⟨false,491882479⟩,⟨false,493186515⟩⟩, ⟨⟨true,50790001⟩,⟨true,50624986⟩⟩,
        ⟨⟨false,5430107⟩,⟨false,5451265⟩⟩, ⟨⟨true,579564⟩,⟨true,576317⟩⟩,
        ⟨⟨false,62836⟩,⟨false,63893⟩⟩, ⟨⟨true,7246⟩,⟨true,6442⟩⟩,
        ⟨⟨false,472⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4996852328205⟩,⟨false,5002868860827⟩⟩, [
        ⟨⟨false,4967871826013⟩,⟨false,4973893601555⟩⟩,
        ⟨⟨true,536127294748⟩,⟨true,535062377797⟩⟩,
        ⟨⟨false,57706450731⟩,⟨false,57866817126⟩⟩, ⟨⟨true,6254257668⟩,⟨true,6231956728⟩⟩,
        ⟨⟨false,673903880⟩,⟨false,676861539⟩⟩, ⟨⟨true,73349045⟩,⟨true,72968837⟩⟩,
        ⟨⟨false,7911046⟩,⟨false,7958885⟩⟩, ⟨⟨true,864707⟩,⟨true,858761⟩⟩,
        ⟨⟨false,93320⟩,⟨false,94082⟩⟩, ⟨⟨true,10269⟩,⟨true,10135⟩⟩,
        ⟨⟨false,1080⟩,⟨false,1145⟩⟩, ⟨⟨true,149⟩,⟨true,94⟩⟩], [
        ⟨⟨false,4996852328205⟩,⟨false,5002868860827⟩⟩,
        ⟨⟨true,539258972113⟩,⟨true,538192124593⟩⟩,
        ⟨⟨false,58044894082⟩,⟨false,58205742824⟩⟩, ⟨⟨true,6290986097⟩,⟨true,6268602917⟩⟩,
        ⟨⟨false,677876980⟩,⟨false,680846850⟩⟩, ⟨⟨true,73782029⟩,⟨true,73400136⟩⟩,
        ⟨⟨false,7957927⟩,⟨false,8005983⟩⟩, ⟨⟨true,869843⟩,⟨true,863857⟩⟩,
        ⟨⟨false,93878⟩,⟨false,94642⟩⟩, ⟨⟨true,10329⟩,⟨true,10194⟩⟩,
        ⟨⟨false,1088⟩,⟨false,1151⟩⟩, ⟨⟨true,149⟩,⟨true,94⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8180240244588⟩,⟨false,8189615957977⟩⟩, [
        ⟨⟨false,8137226085294⟩,⟨false,8146613187275⟩⟩,
        ⟨⟨true,834111446115⟩,⟨true,832478675503⟩⟩,
        ⟨⟨false,85666570479⟩,⟨false,85904401034⟩⟩, ⟨⟨true,8897058609⟩,⟨true,8865157783⟩⟩,
        ⟨⟨false,922325099⟩,⟨false,926409372⟩⟩, ⟨⟨true,96953639⟩,⟨true,96445719⟩⟩,
        ⟨⟨false,10133447⟩,⟨false,10195450⟩⟩, ⟨⟨true,1076990⟩,⟨true,1069475⟩⟩,
        ⟨⟨false,113318⟩,⟨false,114277⟩⟩, ⟨⟨true,12212⟩,⟨true,12016⟩⟩,
        ⟨⟨false,1236⟩,⟨false,1354⟩⟩, ⟨⟨true,193⟩,⟨true,85⟩⟩], [
        ⟨⟨false,8180240244588⟩,⟨false,8189615957977⟩⟩,
        ⟨⟨true,838565357031⟩,⟨true,836930079954⟩⟩,
        ⟨⟨false,86129702456⟩,⟨false,86368180327⟩⟩, ⟨⟨true,8945596958⟩,⟨true,8913587681⟩⟩,
        ⟨⟨false,927413700⟩,⟨false,931513692⟩⟩, ⟨⟨true,97492829⟩,⟨true,96982788⟩⟩,
        ⟨⟨false,10190379⟩,⟨false,10252647⟩⟩, ⟨⟨true,1083090⟩,⟨true,1075527⟩⟩,
        ⟨⟨false,113965⟩,⟨false,114930⟩⟩, ⟨⟨true,12282⟩,⟨true,12084⟩⟩,
        ⟨⟨false,1244⟩,⟨false,1360⟩⟩, ⟨⟨true,193⟩,⟨true,85⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10191606559588⟩,⟨false,10202805468583⟩⟩, [
        ⟨⟨false,10142155083135⟩,⟨false,10153370116431⟩⟩,
        ⟨⟨true,994598943937⟩,⟨true,992669007331⟩⟩,
        ⟨⟨false,98497602141⟩,⟨false,98771576934⟩⟩, ⟨⟨true,9931256948⟩,⟨true,9895443561⟩⟩,
        ⟨⟨false,1005253775⟩,⟨false,1009735894⟩⟩, ⟨⟨true,103683408⟩,⟨true,103136539⟩⟩,
        ⟨⟨false,10674509⟩,⟨false,10740251⟩⟩, ⟨⟨true,1121210⟩,⟨true,1113314⟩⟩,
        ⟨⟨false,116856⟩,⟨false,117896⟩⟩, ⟨⟨true,12529⟩,⟨true,12281⟩⟩,
        ⟨⟨false,1234⟩,⟨false,1403⟩⟩, ⟨⟨true,225⟩,⟨true,69⟩⟩], [
        ⟨⟨false,10191606559588⟩,⟨false,10202805468583⟩⟩,
        ⟨⟨true,999569877912⟩,⟨true,997637308601⟩⟩,
        ⟨⟨false,99002339918⟩,⟨false,99277013717⟩⟩, ⟨⟨true,9983159730⟩,⟨true,9947230316⟩⟩,
        ⟨⟨false,1010613842⟩,⟨false,1015112571⟩⟩, ⟨⟨true,104244691⟩,⟨true,103695613⟩⟩,
        ⟨⟨false,10733228⟩,⟨false,10799246⟩⟩, ⟨⟨true,1127452⟩,⟨true,1119511⟩⟩,
        ⟨⟨false,117518⟩,⟨false,118559⟩⟩, ⟨⟨true,12600⟩,⟨true,12349⟩⟩,
        ⟨⟨false,1242⟩,⟨false,1409⟩⟩, ⟨⟨true,225⟩,⟨true,69⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11451986090711⟩,⟨false,11464140036767⟩⟩, [
        ⟨⟨false,11399787028761⟩,⟨false,11411960136398⟩⟩,
        ⟨⟨true,1077599169626⟩,⟨true,1075516156070⟩⟩,
        ⟨⟨false,103975559633⟩,⟨false,104265748230⟩⟩,
        ⟨⟨true,10296278679⟩,⟨true,10258975337⟩⟩, ⟨⟨false,1029464523⟩,⟨false,1034074119⟩⟩,
        ⟨⟨true,105311846⟩,⟨true,104754499⟩⟩, ⟨⟨false,10782981⟩,⟨false,10849588⟩⟩,
        ⟨⟨true,1128593⟩,⟨true,1120592⟩⟩, ⟨⟨false,117324⟩,⟨false,118417⟩⟩,
        ⟨⟨true,12587⟩,⟨true,12289⟩⟩, ⟨⟨false,1218⟩,⟨false,1435⟩⟩, ⟨⟨true,257⟩,⟨true,53⟩⟩], [
        ⟨⟨false,11451986090711⟩,⟨false,11464140036767⟩⟩,
        ⟨⟨true,1082752447867⟩,⟨true,1080666795305⟩⟩,
        ⟨⟨false,104492440957⟩,⟨false,104783343134⟩⟩,
        ⟨⟨true,10348994945⟩,⟨true,10311573634⟩⟩, ⟨⟨false,1034879005⟩,⟨false,1039505408⟩⟩,
        ⟨⟨true,105876809⟩,⟨true,105317233⟩⟩, ⟨⟨false,10841946⟩,⟨false,10908833⟩⟩,
        ⟨⟨true,1134851⟩,⟨true,1126804⟩⟩, ⟨⟨false,117986⟩,⟨false,119082⟩⟩,
        ⟨⟨true,12658⟩,⟨true,12357⟩⟩, ⟨⟨false,1226⟩,⟨false,1441⟩⟩, ⟨⟨true,257⟩,⟨true,53⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12235271558526⟩,⟨false,12247902600601⟩⟩, [
        ⟨⟨false,12182014425439⟩,⟨false,12194666313383⟩⟩,
        ⟨⟨true,1118175501336⟩,⟨true,1116014753528⟩⟩,
        ⟨⟨false,106085111998⟩,⟨false,106382191967⟩⟩,
        ⟨⟨true,10407328564⟩,⟨true,10369510712⟩⟩, ⟨⟨false,1035289244⟩,⟨false,1039934305⟩⟩,
        ⟨⟨true,105622800⟩,⟨true,105063092⟩⟩, ⟨⟨false,10799400⟩,⟨false,10866187⟩⟩,
        ⟨⟨true,1129505⟩,⟨true,1121447⟩⟩, ⟨⟨false,117347⟩,⟨false,118488⟩⟩,
        ⟨⟨true,12619⟩,⟨true,12273⟩⟩, ⟨⟨false,1202⟩,⟨false,1467⟩⟩, ⟨⟨true,289⟩,⟨true,37⟩⟩], [
        ⟨⟨false,12235271558526⟩,⟨false,12247902600601⟩⟩,
        ⟨⟨true,1123384209051⟩,⟨true,1121220833162⟩⟩,
        ⟨⟨false,106604914797⟩,⟨false,106902711960⟩⟩,
        ⟨⟨true,10460200034⟩,⟨true,10422263796⟩⟩, ⟨⟨false,1040711968⟩,⟨false,1045373875⟩⟩,
        ⟨⟨true,106188208⟩,⟨true,105626266⟩⟩, ⟨⟨false,10858389⟩,⟨false,10925458⟩⟩,
        ⟨⟨true,1135765⟩,⟨true,1127661⟩⟩, ⟨⟨false,118009⟩,⟨false,119154⟩⟩,
        ⟨⟨true,12690⟩,⟨true,12341⟩⟩, ⟨⟨false,1210⟩,⟨false,1473⟩⟩, ⟨⟨true,289⟩,⟨true,37⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12718049429025⟩,⟨false,12730902800534⟩⟩, [
        ⟨⟨false,12664446217771⟩,⟨false,12677321236839⟩⟩,
        ⟨⟨true,1136350386791⟩,⟨true,1134150471258⟩⟩,
        ⟨⟨false,106774855198⟩,⟨false,107074641544⟩⟩,
        ⟨⟨true,10434004567⟩,⟨true,10396034038⟩⟩, ⟨⟨false,1036319732⟩,⟨false,1040972719⟩⟩,
        ⟨⟨true,105663627⟩,⟨true,105103499⟩⟩, ⟨⟨false,10800975⟩,⟨false,10867829⟩⟩,
        ⟨⟨true,1129593⟩,⟨true,1121486⟩⟩, ⟨⟨false,117331⟩,⟨false,118520⟩⟩,
        ⟨⟨true,12651⟩,⟨true,12257⟩⟩, ⟨⟨false,1186⟩,⟨false,1499⟩⟩, ⟨⟨true,321⟩,⟨true,21⟩⟩], [
        ⟨⟨false,12718049429025⟩,⟨false,12730902800534⟩⟩,
        ⟨⟨true,1141572396333⟩,⟨true,1139369858807⟩⟩,
        ⟨⟨false,107295175044⟩,⟨false,107595679336⟩⟩,
        ⟨⟨true,10486896386⟩,⟨true,10448807405⟩⟩, ⟨⟨false,1041743259⟩,⟨false,1046413095⟩⟩,
        ⟨⟨true,106229067⟩,⟨true,105666704⟩⟩, ⟨⟨false,10859965⟩,⟨false,10927101⟩⟩,
        ⟨⟨true,1135853⟩,⟨true,1127701⟩⟩, ⟨⟨false,117993⟩,⟨false,119186⟩⟩,
        ⟨⟨true,12722⟩,⟨true,12325⟩⟩, ⟨⟨false,1194⟩,⟨false,1505⟩⟩, ⟨⟨true,321⟩,⟨true,21⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13013158933729⟩,⟨false,13026104383312⟩⟩, [
        ⟨⟨false,12959472554795⟩,⟨false,12972439955944⟩⟩,
        ⟨⟨true,1143253882389⟩,⟨true,1141034145571⟩⟩,
        ⟨⟨false,106940399978⟩,⟨false,107241107660⟩⟩,
        ⟨⟨true,10438127959⟩,⟨true,10400123161⟩⟩, ⟨⟨false,1036423080⟩,⟨false,1041077269⟩⟩,
        ⟨⟨true,105666352⟩,⟨true,105106145⟩⟩, ⟨⟨false,10801021⟩,⟨false,10867923⟩⟩,
        ⟨⟨true,1129625⟩,⟨true,1121470⟩⟩, ⟨⟨false,117315⟩,⟨false,118552⟩⟩,
        ⟨⟨true,12683⟩,⟨true,12241⟩⟩, ⟨⟨false,1170⟩,⟨false,1531⟩⟩, ⟨⟨true,353⟩,⟨true,5⟩⟩], [
        ⟨⟨false,13013158933729⟩,⟨false,13026104383312⟩⟩,
        ⟨⟨true,1148477944661⟩,⟨true,1146255587296⟩⟩,
        ⟨⟨false,107460771744⟩,⟨false,107762197496⟩⟩,
        ⟨⟨true,10491021125⟩,⟨true,10452897866⟩⟩, ⟨⟨false,1041846642⟩,⟨false,1046517680⟩⟩,
        ⟨⟨true,106231792⟩,⟨true,105669350⟩⟩, ⟨⟨false,10860011⟩,⟨false,10927195⟩⟩,
        ⟨⟨true,1135885⟩,⟨true,1127685⟩⟩, ⟨⟨false,117977⟩,⟨false,119218⟩⟩,
        ⟨⟨true,12754⟩,⟨true,12309⟩⟩, ⟨⟨false,1178⟩,⟨false,1537⟩⟩, ⟨⟨true,353⟩,⟨true,5⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13192066041742⟩,⟨false,13205040755553⟩⟩, [
        ⟨⟨false,13138370831496⟩,⟨false,13151367559552⟩⟩,
        ⟨⟨true,1144873184058⟩,⟨true,1142643179688⟩⟩,
        ⟨⟨false,106957894083⟩,⟨false,107258812172⟩⟩,
        ⟨⟨true,10438341195⟩,⟨true,10400332615⟩⟩, ⟨⟨false,1036425712⟩,⟨false,1041080001⟩⟩,
        ⟨⟨true,105666415⟩,⟨true,105106159⟩⟩, ⟨⟨false,10801005⟩,⟨false,10867955⟩⟩,
        ⟨⟨true,1129657⟩,⟨true,1121454⟩⟩, ⟨⟨false,117299⟩,⟨false,118584⟩⟩,
        ⟨⟨true,12715⟩,⟨true,12225⟩⟩, ⟨⟨false,1154⟩,⟨false,1563⟩⟩, ⟨⟨true,385⟩,⟨false,11⟩⟩], [
        ⟨⟨false,13192066041742⟩,⟨false,13205040755553⟩⟩,
        ⟨⟨true,1150097352003⟩,⟨true,1147864727089⟩⟩,
        ⟨⟨false,107478267182⟩,⟨false,107779903355⟩⟩,
        ⟨⟨true,10491234380⟩,⟨true,10453107339⟩⟩, ⟨⟨false,1041849274⟩,⟨false,1046520412⟩⟩,
        ⟨⟨true,106231855⟩,⟨true,105669364⟩⟩, ⟨⟨false,10859995⟩,⟨false,10927227⟩⟩,
        ⟨⟨true,1135917⟩,⟨true,1127669⟩⟩, ⟨⟨false,117961⟩,⟨false,119250⟩⟩,
        ⟨⟨true,12786⟩,⟨true,12293⟩⟩, ⟨⟨false,1162⟩,⟨false,1569⟩⟩, ⟨⟨true,385⟩,⟨false,11⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13299625931975⟩,⟨false,13312617239316⟩⟩, [
        ⟨⟨false,13245928220379⟩,⟨false,13258941568001⟩⟩,
        ⟨⟨true,1144295732547⟩,⟨true,1142059745687⟩⟩,
        ⟨⟨false,106962834652⟩,⟨false,107263824726⟩⟩,
        ⟨⟨true,10438293569⟩,⟨true,10400283967⟩⟩, ⟨⟨false,1036426187⟩,⟨false,1041080533⟩⟩,
        ⟨⟨true,105666430⟩,⟨true,105106126⟩⟩, ⟨⟨false,10800989⟩,⟨false,10867987⟩⟩,
        ⟨⟨true,1129674⟩,⟨true,1121423⟩⟩, ⟨⟨false,117283⟩,⟨false,118616⟩⟩,
        ⟨⟨true,12732⟩,⟨true,12194⟩⟩, ⟨⟨false,1138⟩,⟨false,1595⟩⟩, ⟨⟨true,402⟩,⟨false,42⟩⟩], [
        ⟨⟨false,13299625931975⟩,⟨false,13312617239316⟩⟩,
        ⟨⟨true,1149519876311⟩,⟨true,1147281269132⟩⟩,
        ⟨⟨false,107483208000⟩,⟨false,107784916161⟩⟩,
        ⟨⟨true,10491186750⟩,⟨true,10453058689⟩⟩, ⟨⟨false,1041849749⟩,⟨false,1046520944⟩⟩,
        ⟨⟨true,106231870⟩,⟨true,105669331⟩⟩, ⟨⟨false,10859979⟩,⟨false,10927259⟩⟩,
        ⟨⟨true,1135934⟩,⟨true,1127638⟩⟩, ⟨⟨false,117945⟩,⟨false,119282⟩⟩,
        ⟨⟨true,12803⟩,⟨true,12262⟩⟩, ⟨⟨false,1146⟩,⟨false,1601⟩⟩, ⟨⟨true,402⟩,⟨false,42⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13363753578751⟩,⟨false,13376764924166⟩⟩, [
        ⟨⟨false,13310042589475⟩,⟨false,13323076043102⟩⟩,
        ⟨⟨true,1143022181245⟩,⟨true,1140782175017⟩⟩,
        ⟨⟨false,106989244328⟩,⟨false,107290383550⟩⟩,
        ⟨⟨true,10437724100⟩,⟨true,10399709704⟩⟩, ⟨⟨false,1036438880⟩,⟨false,1041093402⟩⟩,
        ⟨⟨true,105666161⟩,⟨true,105105805⟩⟩, ⟨⟨false,10800975⟩,⟨false,10868021⟩⟩,
        ⟨⟨true,1129690⟩,⟨true,1121391⟩⟩, ⟨⟨false,117267⟩,⟨false,118648⟩⟩,
        ⟨⟨true,12748⟩,⟨true,12162⟩⟩, ⟨⟨false,1122⟩,⟨false,1627⟩⟩, ⟨⟨true,418⟩,⟨false,74⟩⟩], [
        ⟨⟨false,13363753578751⟩,⟨false,13376764924166⟩⟩,
        ⟨⟨true,1148246038658⟩,⟨true,1146003412876⟩⟩,
        ⟨⟨false,107509624069⟩,⟨false,107811481372⟩⟩,
        ⟨⟨true,10490617134⟩,⟨true,10452484281⟩⟩, ⟨⟨false,1041862442⟩,⟨false,1046533814⟩⟩,
        ⟨⟨true,106231601⟩,⟨true,105669010⟩⟩, ⟨⟨false,10859965⟩,⟨false,10927293⟩⟩,
        ⟨⟨true,1135950⟩,⟨true,1127606⟩⟩, ⟨⟨false,117929⟩,⟨false,119314⟩⟩,
        ⟨⟨true,12819⟩,⟨true,12230⟩⟩, ⟨⟨false,1130⟩,⟨false,1633⟩⟩, ⟨⟨true,418⟩,⟨false,74⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13401671792017⟩,⟨false,13414701152002⟩⟩, [
        ⟨⟨false,13347937917005⟩,⟨false,13360989455165⟩⟩,
        ⟨⟨true,1141717223212⟩,⟨true,1139474399635⟩⟩,
        ⟨⟨false,107034843129⟩,⟨false,107336158664⟩⟩,
        ⟨⟨true,10436107705⟩,⟨true,10398084441⟩⟩, ⟨⟨false,1036496951⟩,⟨false,1041151929⟩⟩,
        ⟨⟨true,105664069⟩,⟨true,105103648⟩⟩, ⟨⟨false,10801029⟩,⟨false,10868125⟩⟩,
        ⟨⟨true,1129706⟩,⟨true,1121359⟩⟩, ⟨⟨false,117251⟩,⟨false,118680⟩⟩,
        ⟨⟨true,12764⟩,⟨true,12130⟩⟩, ⟨⟨false,1106⟩,⟨false,1659⟩⟩, ⟨⟨true,434⟩,⟨false,106⟩⟩], [
        ⟨⟨false,13401671792017⟩,⟨false,13414701152002⟩⟩,
        ⟨⟨true,1146940269427⟩,⟨true,1144694827336⟩⟩,
        ⟨⟨false,107555252025⟩,⟨false,107857285650⟩⟩,
        ⟨⟨true,10488999675⟩,⟨true,10450857953⟩⟩, ⟨⟨false,1041920555⟩,⟨false,1046592380⟩⟩,
        ⟨⟨true,106229508⟩,⟨true,105666849⟩⟩, ⟨⟨false,10860019⟩,⟨false,10927397⟩⟩,
        ⟨⟨true,1135966⟩,⟨true,1127574⟩⟩, ⟨⟨false,117913⟩,⟨false,119346⟩⟩,
        ⟨⟨true,12835⟩,⟨true,12198⟩⟩, ⟨⟨false,1114⟩,⟨false,1665⟩⟩, ⟨⟨true,434⟩,⟨false,106⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13423907862077⟩,⟨false,13436951500516⟩⟩, [
        ⟨⟨false,13370146951355⟩,⟨false,13383212823148⟩⟩,
        ⟨⟨true,1140627102530⟩,⟨true,1138382261805⟩⟩,
        ⟨⟨false,107088740215⟩,⟨false,107390226591⟩⟩,
        ⟨⟨true,10433423474⟩,⟨true,10395388302⟩⟩, ⟨⟨false,1036631576⟩,⟨false,1041287356⟩⟩,
        ⟨⟨true,105657291⟩,⟨true,105096774⟩⟩, ⟨⟨false,10801350⟩,⟨false,10868501⟩⟩,
        ⟨⟨true,1129714⟩,⟨true,1121318⟩⟩, ⟨⟨false,117235⟩,⟨false,118712⟩⟩,
        ⟨⟨true,12780⟩,⟨true,12098⟩⟩, ⟨⟨false,1090⟩,⟨false,1691⟩⟩, ⟨⟨true,450⟩,⟨false,138⟩⟩], [
        ⟨⟨false,13423907862077⟩,⟨false,13436951500516⟩⟩,
        ⟨⟨true,1145848802349⟩,⟨true,1143601344018⟩⟩,
        ⟨⟨false,107609216652⟩,⟨false,107911421150⟩⟩,
        ⟨⟨true,10486312031⟩,⟨true,10448158396⟩⟩, ⟨⟨false,1042055355⟩,⟨false,1046727981⟩⟩,
        ⟨⟨true,106222721⟩,⟨true,105659967⟩⟩, ⟨⟨false,10860341⟩,⟨false,10927773⟩⟩,
        ⟨⟨true,1135974⟩,⟨true,1127533⟩⟩, ⟨⟨false,117897⟩,⟨false,119378⟩⟩,
        ⟨⟨true,12851⟩,⟨true,12166⟩⟩, ⟨⟨false,1098⟩,⟨false,1697⟩⟩, ⟨⟨true,450⟩,⟨false,138⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13436840163210⟩,⟨false,13449894323297⟩⟩, [
        ⟨⟨false,13383052781986⟩,⟨false,13396129212257⟩⟩,
        ⟨⟨true,1139803601349⟩,⟨true,1137557289966⟩⟩,
        ⟨⟨false,107141514056⟩,⟨false,107443151033⟩⟩,
        ⟨⟨true,10430026666⟩,⟨true,10391978185⟩⟩, ⟨⟨false,1036851152⟩,⟨false,1041508051⟩⟩,
        ⟨⟨true,105643058⟩,⟨true,105082408⟩⟩, ⟨⟨false,10802255⟩,⟨false,10869463⟩⟩,
        ⟨⟨true,1129677⟩,⟨true,1121233⟩⟩, ⟨⟨false,117219⟩,⟨false,118744⟩⟩,
        ⟨⟨true,12796⟩,⟨true,12066⟩⟩, ⟨⟨false,1074⟩,⟨false,1723⟩⟩, ⟨⟨true,466⟩,⟨false,170⟩⟩], [
        ⟨⟨false,13436840163210⟩,⟨false,13449894323297⟩⟩,
        ⟨⟨true,1145023597344⟩,⟨true,1142774668968⟩⟩,
        ⟨⟨false,107662100635⟩,⟨false,107964455816⟩⟩,
        ⟨⟨true,10482908070⟩,⟨true,10444741116⟩⟩, ⟨⟨false,1042275397⟩,⟨false,1046949142⟩⟩,
        ⟨⟨true,106208458⟩,⟨true,105645571⟩⟩, ⟨⟨false,10861247⟩,⟨false,10928736⟩⟩,
        ⟨⟨true,1135937⟩,⟨true,1127448⟩⟩, ⟨⟨false,117881⟩,⟨false,119410⟩⟩,
        ⟨⟨true,12867⟩,⟨true,12134⟩⟩, ⟨⟨false,1082⟩,⟨false,1729⟩⟩, ⟨⟨true,466⟩,⟨false,170⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13444299516707⟩,⟨false,13457361057716⟩⟩, [
        ⟨⟨false,13390489016656⟩,⟨false,13403572848868⟩⟩,
        ⟨⟨true,1139219061463⟩,⟨true,1136971680473⟩⟩,
        ⟨⟨false,107187595682⟩,⟨false,107489357821⟩⟩,
        ⟨⟨true,10426383340⟩,⟨true,10388321578⟩⟩, ⟨⟨false,1037140032⟩,⟨false,1041798274⟩⟩,
        ⟨⟨true,105620107⟩,⟨true,105059289⟩⟩, ⟨⟨false,10804064⟩,⟨false,10871330⟩⟩,
        ⟨⟨true,1129553⟩,⟨true,1121061⟩⟩, ⟨⟨false,117205⟩,⟨false,118778⟩⟩,
        ⟨⟨true,12812⟩,⟨true,12034⟩⟩, ⟨⟨false,1058⟩,⟨false,1755⟩⟩, ⟨⟨true,482⟩,⟨false,202⟩⟩], [
        ⟨⟨false,13444299516707⟩,⟨false,13457361057716⟩⟩,
        ⟨⟨true,1144437229563⟩,⟨true,1142187231643⟩⟩,
        ⟨⟨false,107708327197⟩,⟨false,108010807678⟩⟩,
        ⟨⟨true,10479253216⟩,⟨true,10441072961⟩⟩, ⟨⟨false,1042565196⟩,⟨false,1047240284⟩⟩,
        ⟨⟨true,106185433⟩,⟨true,105622375⟩⟩, ⟨⟨false,10863062⟩,⟨false,10930612⟩⟩,
        ⟨⟨true,1135813⟩,⟨true,1127276⟩⟩, ⟨⟨false,117867⟩,⟨false,119444⟩⟩,
        ⟨⟨true,12883⟩,⟨true,12102⟩⟩, ⟨⟨false,1066⟩,⟨false,1761⟩⟩, ⟨⟨true,482⟩,⟨false,202⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13448566629994⟩,⟨false,13461633162691⟩⟩, [
        ⟨⟨false,13394737457956⟩,⟨false,13407826291612⟩⟩,
        ⟨⟨true,1138821917724⟩,⟨true,1136573772966⟩⟩,
        ⟨⟨false,107224797506⟩,⟨false,107526659666⟩⟩,
        ⟨⟨true,10422891362⟩,⟨true,10384817305⟩⟩, ⟨⟨false,1037468482⟩,⟨false,1042128177⟩⟩,
        ⟨⟨true,105589168⟩,⟨true,105028146⟩⟩, ⟨⟨false,10806964⟩,⟨false,10874295⟩⟩,
        ⟨⟨true,1129300⟩,⟨true,1120758⟩⟩, ⟨⟨false,117208⟩,⟨false,118829⟩⟩,
        ⟨⟨true,12828⟩,⟨true,12002⟩⟩, ⟨⟨false,1042⟩,⟨false,1787⟩⟩, ⟨⟨true,498⟩,⟨false,234⟩⟩], [
        ⟨⟨false,13448566629994⟩,⟨false,13461633162691⟩⟩,
        ⟨⟨true,1144038333102⟩,⟨true,1141787570969⟩⟩,
        ⟨⟨false,107745693888⟩,⟨false,108048274564⟩⟩,
        ⟨⟨true,10475745700⟩,⟨true,10437553116⟩⟩, ⟨⟨false,1042895115⟩,⟨false,1047571658⟩⟩,
        ⟨⟨true,106154357⟩,⟨true,105591093⟩⟩, ⟨⟨false,10865975⟩,⟨false,10933590⟩⟩,
        ⟨⟨true,1135559⟩,⟨true,1126972⟩⟩, ⟨⟨false,117870⟩,⟨false,119495⟩⟩,
        ⟨⟨true,12899⟩,⟨true,12070⟩⟩, ⟨⟨false,1050⟩,⟨false,1793⟩⟩, ⟨⟨true,498⟩,⟨false,234⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13450987518338⟩,⟨false,13464057330266⟩⟩, [
        ⟨⟨false,13397144114724⟩,⟨false,13410236230293⟩⟩,
        ⟨⟨true,1138560972401⟩,⟨true,1136312293664⟩⟩,
        ⟨⟨false,107253134871⟩,⟨false,107555074741⟩⟩,
        ⟨⟨true,10419809315⟩,⟨true,10381724523⟩⟩, ⟨⟨false,1037804204⟩,⟨false,1042465350⟩⟩,
        ⟨⟨true,105552561⟩,⟨true,104991310⟩⟩, ⟨⟨false,10810942⟩,⟨false,10878346⟩⟩,
        ⟨⟨true,1128884⟩,⟨true,1120294⟩⟩, ⟨⟨false,117232⟩,⟨false,118901⟩⟩,
        ⟨⟨true,12844⟩,⟨true,11970⟩⟩, ⟨⟨false,1026⟩,⟨false,1819⟩⟩, ⟨⟨true,514⟩,⟨false,266⟩⟩], [
        ⟨⟨false,13450987518338⟩,⟨false,13464057330266⟩⟩,
        ⟨⟨true,1143775839874⟩,⟨true,1141524542963⟩⟩,
        ⟨⟨false,107774199875⟩,⟨false,108076858468⟩⟩,
        ⟨⟨true,10472645254⟩,⟨true,10434441899⟩⟩, ⟨⟨false,1043232844⟩,⟨false,1047910847⟩⟩,
        ⟨⟨true,106117531⟩,⟨true,105554035⟩⟩, ⟨⟨false,10869979⟩,⟨false,10937664⟩⟩,
        ⟨⟨true,1135143⟩,⟨true,1126503⟩⟩, ⟨⟨false,117894⟩,⟨false,119567⟩⟩,
        ⟨⟨true,12915⟩,⟨true,12038⟩⟩, ⟨⟨false,1034⟩,⟨false,1825⟩⟩, ⟨⟨true,514⟩,⟨false,266⟩⟩,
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
        (hz : (⟨⟨false,912987333778⟩,⟨false,922804401883⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,912987333778⟩,⟨false,922804401883⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z102B1
