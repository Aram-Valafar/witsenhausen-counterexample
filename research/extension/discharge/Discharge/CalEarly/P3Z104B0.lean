import Discharge.CalEarly.P3Z104D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z104B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z104D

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

private def midA : Iv := ⟨⟨false,22758299120198⟩,⟨false,22760339076257⟩⟩
private def halfA : Iv := ⟨⟨false,4017375035182⟩,⟨false,4017438491520⟩⟩
private def midB : Iv := ⟨⟨false,30773864691898⟩,⟨false,30774916398096⟩⟩
private def halfB : Iv := ⟨⟨false,3997138830320⟩,⟨false,3998190536518⟩⟩
private def midDiff : Iv := ⟨⟨true,8015565571701⟩,⟨true,8014577321837⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142605752502⟩,⟨true,4142546630088⟩⟩,
    ⟨⟨false,132081404283⟩,⟨false,132082335579⟩⟩, ⟨⟨false,1183019852⟩,⟨false,1183110811⟩⟩,
    ⟨⟨true,13610009⟩,⟨true,13609872⟩⟩, ⟨⟨true,1050976⟩,⟨true,1050882⟩⟩,
    ⟨⟨false,10866⟩,⟨false,10871⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142549787453⟩,⟨false,4142602630831⟩⟩,
    ⟨⟨false,126783513741⟩,⟨false,126819553712⟩⟩, ⟨⟨false,1363064847⟩,⟨false,1363739844⟩⟩,
    ⟨⟨true,10756369⟩,⟨true,10743323⟩⟩, ⟨⟨true,1139152⟩,⟨true,1137845⟩⟩,
    ⟨⟨false,3618⟩,⟨false,3643⟩⟩, ⟨⟨false,1617⟩,⟨false,1627⟩⟩, ⟨⟨false,16⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1859982807343⟩,⟨false,1860596946975⟩⟩, [
        ⟨⟨false,1848301143270⟩,⟨false,1848922025083⟩⟩,
        ⟨⟨true,207407609595⟩,⟨true,207231364224⟩⟩,
        ⟨⟨false,23266723404⟩,⟨false,23298718423⟩⟩, ⟨⟨true,2620811094⟩,⟨true,2615814823⟩⟩,
        ⟨⟨false,294486175⟩,⟨false,295209224⟩⟩, ⟨⟨true,33297230⟩,⟨true,33197248⟩⟩,
        ⟨⟨false,3747223⟩,⟨false,3760660⟩⟩, ⟨⟨true,425305⟩,⟨true,423514⟩⟩,
        ⟨⟨false,47913⟩,⟨false,48176⟩⟩, ⟨⟨true,5483⟩,⟨true,5407⟩⟩,
        ⟨⟨false,592⟩,⟨false,646⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1859982807343⟩,⟨false,1860596946975⟩⟩,
        ⟨⟨true,208720902825⟩,⟨true,208544712456⟩⟩,
        ⟨⟨false,23414580185⟩,⟨false,23446649648⟩⟩, ⟨⟨true,2637496690⟩,⟨true,2632482766⟩⟩,
        ⟨⟨false,296367630⟩,⟨false,297093741⟩⟩, ⟨⟨true,33510347⟩,⟨true,33409900⟩⟩,
        ⟨⟨false,3771291⟩,⟨false,3784789⟩⟩, ⟨⟨true,428045⟩,⟨true,426242⟩⟩,
        ⟨⟨false,48223⟩,⟨false,48484⟩⟩, ⟨⟨true,5517⟩,⟨true,5443⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3211266665181⟩,⟨false,3212275500461⟩⟩, [
        ⟨⟨false,3193145873235⟩,⟨false,3194166240064⟩⟩,
        ⟨⟨true,338774951593⟩,⟨true,338482194487⟩⟩,
        ⟨⟨false,36099692344⟩,⟨false,36150828312⟩⟩, ⟨⟨true,3880472854⟩,⟨true,3872825883⟩⟩,
        ⟨⟨false,417833008⟩,⟨false,418893975⟩⟩, ⟨⟨true,45463297⟩,⟨true,45322255⟩⟩,
        ⟨⟨false,4941166⟩,⟨false,4959462⟩⟩, ⟨⟨true,543649⟩,⟨true,541267⟩⟩,
        ⟨⟨false,59528⟩,⟨false,59895⟩⟩, ⟨⟨true,6666⟩,⟨true,6533⟩⟩,
        ⟨⟨false,681⟩,⟨false,786⟩⟩, ⟨⟨true,131⟩,⟨true,33⟩⟩], [
        ⟨⟨false,3211266665181⟩,⟨false,3212275500461⟩⟩,
        ⟨⟨true,340718893770⟩,⟨true,340426270912⟩⟩,
        ⟨⟨false,36309441117⟩,⟨false,36360682824⟩⟩, ⟨⟨true,3903249490⟩,⟨true,3895577869⟩⟩,
        ⟨⟨false,420313568⟩,⟨false,421378680⟩⟩, ⟨⟨true,45735653⟩,⟨true,45594005⟩⟩,
        ⟨⟨false,4971075⟩,⟨false,4989448⟩⟩, ⟨⟨true,546967⟩,⟨true,544573⟩⟩,
        ⟨⟨false,59897⟩,⟨false,60261⟩⟩, ⟨⟨true,6708⟩,⟨true,6577⟩⟩,
        ⟨⟨false,684⟩,⟨false,790⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4184827288371⟩,⟨false,4186083447227⟩⟩, [
        ⟨⟨false,4163345768154⟩,⟨false,4164616669434⟩⟩,
        ⟨⟨true,419379135428⟩,⟨true,419009685312⟩⟩,
        ⟨⟨false,42800642749⟩,⟨false,42862931740⟩⟩, ⟨⟨true,4440825578⟩,⟨true,4431840049⟩⟩,
        ⟨⟨false,464583390⟩,⟨false,465791315⟩⟩, ⟨⟨true,49397887⟩,⟨true,49241488⟩⟩,
        ⟨⟨false,5270496⟩,⟨false,5290370⟩⟩, ⟨⟨true,571557⟩,⟨true,568991⟩⟩,
        ⟨⟨false,61845⟩,⟨false,62275⟩⟩, ⟨⟨true,6892⟩,⟨true,6706⟩⟩,
        ⟨⟨false,674⟩,⟨false,827⟩⟩, ⟨⟨true,163⟩,⟨true,17⟩⟩], [
        ⟨⟨false,4184827288371⟩,⟨false,4186083447227⟩⟩,
        ⟨⟨true,421603379337⟩,⟨true,421234126017⟩⟩,
        ⟨⟨false,43033838565⟩,⟨false,43096245648⟩⟩, ⟨⟨true,4465570421⟩,⟨true,4456557697⟩⟩,
        ⟨⟨false,467229127⟩,⟨false,468441546⟩⟩, ⟨⟨true,49684196⟩,⟨true,49527151⟩⟩,
        ⟨⟨false,5301580⟩,⟨false,5321536⟩⟩, ⟨⟨true,574979⟩,⟨true,572394⟩⟩,
        ⟨⟨false,62225⟩,⟨false,62650⟩⟩, ⟨⟨true,6934⟩,⟨true,6752⟩⟩,
        ⟨⟨false,677⟩,⟨false,832⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4880425029212⟩,⟨false,4881831463857⟩⟩, [
        ⟨⟨false,4857312451006⟩,⟨false,4858735652507⟩⟩,
        ⟨⟨true,466852722909⟩,⟨true,466432872907⟩⟩,
        ⟨⟨false,46053713195⟩,⟨false,46122285524⟩⟩, ⟨⟨true,4665441926⟩,⟨true,4655823404⟩⟩,
        ⟨⟨false,480061566⟩,⟨false,481327513⟩⟩, ⟨⟨true,50476345⟩,⟨true,50314879⟩⟩,
        ⟨⟨false,5345174⟩,⟨false,5365507⟩⟩, ⟨⟨true,576828⟩,⟨true,574184⟩⟩,
        ⟨⟨false,62187⟩,⟨false,62668⟩⟩, ⟨⟨true,6941⟩,⟨true,6707⟩⟩,
        ⟨⟨false,658⟩,⟨false,859⟩⟩, ⟨⟨true,195⟩,⟨true,1⟩⟩], [
        ⟨⟨false,4880425029212⟩,⟨false,4881831463857⟩⟩,
        ⟨⟨true,469189232076⟩,⟨true,468769617231⟩⟩,
        ⟨⟨false,46294669699⟩,⟨false,46363364647⟩⟩, ⟨⟨true,4690725795⟩,⟨true,4681079255⟩⟩,
        ⟨⟨false,482744755⟩,⟨false,484015288⟩⟩, ⟨⟨true,50765277⟩,⟨true,50603157⟩⟩,
        ⟨⟨false,5376443⟩,⟨false,5396857⟩⟩, ⟨⟨true,580263⟩,⟨true,577601⟩⟩,
        ⟨⟨false,62568⟩,⟨false,63044⟩⟩, ⟨⟨true,6983⟩,⟨true,6753⟩⟩,
        ⟨⟨false,661⟩,⟨false,864⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5373294679903⟩,⟨false,5374788886545⟩⟩, [
        ⟨⟨false,5349468688836⟩,⟨false,5350980845422⟩⟩,
        ⟨⟨true,493266580062⟩,⟨true,492813593442⟩⟩,
        ⟨⟨false,47476613110⟩,⟨false,47548558015⟩⟩, ⟨⟨true,4742926878⟩,⟨true,4733036276⟩⟩,
        ⟨⟨false,484276001⟩,⟨false,485561858⟩⟩, ⟨⟨true,50709066⟩,⟨true,50546186⟩⟩,
        ⟨⟨false,5357924⟩,⟨false,5378381⟩⟩, ⟨⟨true,577565⟩,⟨true,574867⟩⟩,
        ⟨⟨false,62202⟩,⟨false,62731⟩⟩, ⟨⟨true,6973⟩,⟨true,6691⟩⟩,
        ⟨⟨false,642⟩,⟨false,891⟩⟩, ⟨⟨true,227⟩,⟨false,15⟩⟩], [
        ⟨⟨false,5373294679903⟩,⟨false,5374788886545⟩⟩,
        ⟨⟨true,495641783128⟩,⟨true,495189050723⟩⟩,
        ⟨⟨false,47719682655⟩,⟨false,47791751681⟩⟩, ⟨⟨true,4768326956⟩,⟨true,4758408110⟩⟩,
        ⟨⟨false,486965590⟩,⟨false,488256051⟩⟩, ⟨⟨true,50998352⟩,⟨true,50834820⟩⟩,
        ⟨⟨false,5389212⟩,⟨false,5409751⟩⟩, ⟨⟨true,581000⟩,⟨true,578286⟩⟩,
        ⟨⟨false,62583⟩,⟨false,63107⟩⟩, ⟨⟨true,7015⟩,⟨true,6737⟩⟩,
        ⟨⟨false,645⟩,⟨false,896⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5719620395660⟩,⟨false,5721163148848⟩⟩, [
        ⟨⟨false,5695529961583⟩,⟨false,5697091285444⟩⟩,
        ⟨⟨true,506715303848⟩,⟨true,506240459405⟩⟩,
        ⟨⟨false,48003829789⟩,⟨false,48077450358⟩⟩, ⟨⟨true,4763965640⟩,⟨true,4753974637⟩⟩,
        ⟨⟨false,485116481⟩,⟨false,486407812⟩⟩, ⟨⟨true,50743433⟩,⟨true,50580246⟩⟩,
        ⟨⟨false,5359296⟩,⟨false,5379813⟩⟩, ⟨⟨true,577648⟩,⟨true,574900⟩⟩,
        ⟨⟨false,62186⟩,⟨false,62763⟩⟩, ⟨⟨true,7005⟩,⟨true,6675⟩⟩,
        ⟨⟨false,626⟩,⟨false,923⟩⟩, ⟨⟨true,259⟩,⟨false,31⟩⟩], [
        ⟨⟨false,5719620395660⟩,⟨false,5721163148848⟩⟩,
        ⟨⟨true,509101001819⟩,⟨true,508626418853⟩⟩,
        ⟨⟨false,48247320899⟩,⟨false,48321066022⟩⟩, ⟨⟨true,4789382856⟩,⟨true,4779363562⟩⟩,
        ⟨⟨false,487806769⟩,⟨false,489102709⟩⟩, ⟨⟨true,51032751⟩,⟨true,50868911⟩⟩,
        ⟨⟨false,5390586⟩,⟨false,5411184⟩⟩, ⟨⟨true,581083⟩,⟨true,578319⟩⟩,
        ⟨⟨false,62567⟩,⟨false,63139⟩⟩, ⟨⟨true,7047⟩,⟨true,6721⟩⟩,
        ⟨⟨false,629⟩,⟨false,928⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5960953085671⟩,⟨false,5962520530973⟩⟩, [
        ⟨⟨false,5936791060439⟩,⟨false,5938377344489⟩⟩,
        ⟨⟨true,512502503452⟩,⟨true,512013152341⟩⟩,
        ⟨⟨false,48146361656⟩,⟨false,48220699671⟩⟩, ⟨⟨true,4767612244⟩,⟨true,4757593463⟩⟩,
        ⟨⟨false,485210591⟩,⟨false,486502938⟩⟩, ⟨⟨true,50745985⟩,⟨true,50582723⟩⟩,
        ⟨⟨false,5359339⟩,⟨false,5379905⟩⟩, ⟨⟨true,577680⟩,⟨true,574884⟩⟩,
        ⟨⟨false,62170⟩,⟨false,62795⟩⟩, ⟨⟨true,7037⟩,⟨true,6659⟩⟩,
        ⟨⟨false,610⟩,⟨false,955⟩⟩, ⟨⟨true,291⟩,⟨false,47⟩⟩], [
        ⟨⟨false,5960953085671⟩,⟨false,5962520530973⟩⟩,
        ⟨⟨true,514890017240⟩,⟨true,514400929300⟩⟩,
        ⟨⟨false,48389900038⟩,⟨false,48464362698⟩⟩, ⟨⟨true,4793030723⟩,⟨true,4782983647⟩⟩,
        ⟨⟨false,487900912⟩,⟨false,489197868⟩⟩, ⟨⟨true,51035303⟩,⟨true,50871390⟩⟩,
        ⟨⟨false,5390629⟩,⟨false,5411276⟩⟩, ⟨⟨true,581115⟩,⟨true,578303⟩⟩,
        ⟨⟨false,62551⟩,⟨false,63171⟩⟩, ⟨⟨true,7079⟩,⟨true,6705⟩⟩,
        ⟨⟨false,613⟩,⟨false,960⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6127726306340⟩,⟨false,6129304508923⟩⟩, [
        ⟨⟨false,6103555927800⟩,⟨false,6105153032703⟩⟩,
        ⟨⟨true,514010930554⟩,⟨true,513511867799⟩⟩,
        ⟨⟨false,48162904182⟩,⟨false,48237441958⟩⟩, ⟨⟨true,4767818019⟩,⟨true,4757795592⟩⟩,
        ⟨⟨false,485213191⟩,⟨false,486505636⟩⟩, ⟨⟨true,50746048⟩,⟨true,50582738⟩⟩,
        ⟨⟨false,5359323⟩,⟨false,5379937⟩⟩, ⟨⟨true,577712⟩,⟨true,574868⟩⟩,
        ⟨⟨false,62154⟩,⟨false,62827⟩⟩, ⟨⟨true,7069⟩,⟨true,6643⟩⟩,
        ⟨⟨false,594⟩,⟨false,987⟩⟩, ⟨⟨true,323⟩,⟨false,63⟩⟩], [
        ⟨⟨false,6127726306340⟩,⟨false,6129304508923⟩⟩,
        ⟨⟨true,516398546297⟩,⟨true,515899746755⟩⟩,
        ⟨⟨false,48406443880⟩,⟨false,48481106313⟩⟩, ⟨⟨true,4793236515⟩,⟨true,4783185792⟩⟩,
        ⟨⟨false,487903512⟩,⟨false,489200566⟩⟩, ⟨⟨true,51035366⟩,⟨true,50871405⟩⟩,
        ⟨⟨false,5390613⟩,⟨false,5411308⟩⟩, ⟨⟨true,581147⟩,⟨true,578287⟩⟩,
        ⟨⟨false,62535⟩,⟨false,63203⟩⟩, ⟨⟨true,7111⟩,⟨true,6689⟩⟩,
        ⟨⟨false,597⟩,⟨false,992⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6242016009921⟩,⟨false,6243601541729⟩⟩, [
        ⟨⟨false,6217842496812⟩,⟨false,6219446962787⟩⟩,
        ⟨⟨true,513329391247⟩,⟨true,512823745945⟩⟩,
        ⟨⟨false,48169097366⟩,⟨false,48243723037⟩⟩, ⟨⟨true,4767754497⟩,⟨true,4757730745⟩⟩,
        ⟨⟨false,485213871⟩,⟨false,486506376⟩⟩, ⟨⟨true,50746061⟩,⟨true,50582703⟩⟩,
        ⟨⟨false,5359307⟩,⟨false,5379969⟩⟩, ⟨⟨true,577729⟩,⟨true,574837⟩⟩,
        ⟨⟨false,62138⟩,⟨false,62859⟩⟩, ⟨⟨true,7086⟩,⟨true,6612⟩⟩,
        ⟨⟨false,578⟩,⟨false,1019⟩⟩, ⟨⟨true,340⟩,⟨false,94⟩⟩], [
        ⟨⟨false,6242016009921⟩,⟨false,6243601541729⟩⟩,
        ⟨⟨true,515716974754⟩,⟨true,515211592956⟩⟩,
        ⟨⟨false,48412637415⟩,⟨false,48487387747⟩⟩, ⟨⟨true,4793172990⟩,⟨true,4783120940⟩⟩,
        ⟨⟨false,487904192⟩,⟨false,489201306⟩⟩, ⟨⟨true,51035379⟩,⟨true,50871370⟩⟩,
        ⟨⟨false,5390597⟩,⟨false,5411340⟩⟩, ⟨⟨true,581164⟩,⟨true,578256⟩⟩,
        ⟨⟨false,62519⟩,⟨false,63235⟩⟩, ⟨⟨true,7128⟩,⟨true,6658⟩⟩,
        ⟨⟨false,581⟩,⟨false,1024⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6319686742568⟩,⟨false,6321280535818⟩⟩, [
        ⟨⟨false,6295495219567⟩,⟨false,6297108034254⟩⟩,
        ⟨⟨true,511695655290⟩,⟨true,511185487278⟩⟩,
        ⟨⟨false,48204934274⟩,⟨false,48279741509⟩⟩, ⟨⟨true,4766938286⟩,⟨true,4756908220⟩⟩,
        ⟨⟨false,485233071⟩,⟨false,486525803⟩⟩, ⟨⟨true,50745619⟩,⟨true,50582210⟩⟩,
        ⟨⟨false,5359297⟩,⟨false,5380007⟩⟩, ⟨⟨true,577745⟩,⟨true,574805⟩⟩,
        ⟨⟨false,62122⟩,⟨false,62891⟩⟩, ⟨⟨true,7102⟩,⟨true,6580⟩⟩,
        ⟨⟨false,562⟩,⟨false,1051⟩⟩, ⟨⟨true,356⟩,⟨false,126⟩⟩], [
        ⟨⟨false,6319686742568⟩,⟨false,6321280535818⟩⟩,
        ⟨⟨true,514082828488⟩,⟨true,513572925121⟩⟩,
        ⟨⟨false,48448483985⟩,⟨false,48523415878⟩⟩, ⟨⟨true,4792356547⟩,⟨true,4782298181⟩⟩,
        ⟨⟨false,487923398⟩,⟨false,489220737⟩⟩, ⟨⟨true,51034937⟩,⟨true,50870877⟩⟩,
        ⟨⟨false,5390587⟩,⟨false,5411378⟩⟩, ⟨⟨true,581180⟩,⟨true,578224⟩⟩,
        ⟨⟨false,62503⟩,⟨false,63267⟩⟩, ⟨⟨true,7144⟩,⟨true,6626⟩⟩,
        ⟨⟨false,565⟩,⟨false,1056⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6372033090328⟩,⟨false,6373634678653⟩⟩, [
        ⟨⟨false,6347806713785⟩,⟨false,6349427424618⟩⟩,
        ⟨⟨true,509802965671⟩,⟨true,509289655524⟩⟩,
        ⟨⟨false,48274407577⟩,⟨false,48349431306⟩⟩, ⟨⟨true,4764352216⟩,⟨true,4754310326⟩⟩,
        ⟨⟨false,485330613⟩,⟨false,486623977⟩⟩, ⟨⟨true,50741914⟩,⟨true,50578431⟩⟩,
        ⟨⟨false,5359418⟩,⟨false,5380176⟩⟩, ⟨⟨true,577761⟩,⟨true,574773⟩⟩,
        ⟨⟨false,62106⟩,⟨false,62923⟩⟩, ⟨⟨true,7118⟩,⟨true,6548⟩⟩,
        ⟨⟨false,546⟩,⟨false,1083⟩⟩, ⟨⟨true,372⟩,⟨false,158⟩⟩], [
        ⟨⟨false,6372033090328⟩,⟨false,6373634678653⟩⟩,
        ⟨⟨true,512188841488⟩,⟨true,511675797838⟩⟩,
        ⟨⟨false,48518006241⟩,⟨false,48593154616⟩⟩, ⟨⟨true,4789768609⟩,⟨true,4779698414⟩⟩,
        ⟨⟨false,488021011⟩,⟨false,489318987⟩⟩, ⟨⟨true,51031230⟩,⟨true,50867095⟩⟩,
        ⟨⟨false,5390708⟩,⟨false,5411547⟩⟩, ⟨⟨true,581196⟩,⟨true,578192⟩⟩,
        ⟨⟨false,62487⟩,⟨false,63299⟩⟩, ⟨⟨true,7160⟩,⟨true,6594⟩⟩,
        ⟨⟨false,549⟩,⟨false,1088⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6407019071520⟩,⟨false,6408627369261⟩⟩, [
        ⟨⟨false,6382746095076⟩,⟨false,6384373608536⟩⟩,
        ⟨⟨true,508007459759⟩,⟨true,507491945494⟩⟩,
        ⟨⟨false,48367343826⟩,⟨false,48442580744⟩⟩, ⟨⟨true,4759507141⟩,⟨true,4749449251⟩⟩,
        ⟨⟨false,485584961⟩,⟨false,486879463⟩⟩, ⟨⟨true,50728491⟩,⟨true,50564889⟩⟩,
        ⟨⟨false,5360111⟩,⟨false,5380921⟩⟩, ⟨⟨true,577746⟩,⟨true,574710⟩⟩,
        ⟨⟨false,62090⟩,⟨false,62955⟩⟩, ⟨⟨true,7134⟩,⟨true,6516⟩⟩,
        ⟨⟨false,530⟩,⟨false,1115⟩⟩, ⟨⟨true,388⟩,⟨false,190⟩⟩], [
        ⟨⟨false,6407019071520⟩,⟨false,6408627369261⟩⟩,
        ⟨⟨true,510390906274⟩,⟨true,509875660670⟩⟩,
        ⟨⟨false,48611070038⟩,⟨false,48686431606⟩⟩, ⟨⟨true,4784916792⟩,⟨true,4774830590⟩⟩,
        ⟨⟨false,488275719⟩,⟨false,489574832⟩⟩, ⟨⟨true,51017788⟩,⟨true,50853533⟩⟩,
        ⟨⟨false,5391402⟩,⟨false,5412292⟩⟩, ⟨⟨true,581181⟩,⟨true,578129⟩⟩,
        ⟨⟨false,62471⟩,⟨false,63331⟩⟩, ⟨⟨true,7176⟩,⟨true,6562⟩⟩,
        ⟨⟨false,533⟩,⟨false,1120⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6430207985935⟩,⟨false,6431821731860⟩⟩, [
        ⟨⟨false,6405883234210⟩,⟨false,6407516272203⟩⟩,
        ⟨⟨true,506465082829⟩,⟨true,505948011090⟩⟩,
        ⟨⟨false,48470605082⟩,⟨false,48546032916⟩⟩, ⟨⟨true,4752563837⟩,⟨true,4742487519⟩⟩,
        ⟨⟨false,486053821⟩,⟨false,487349969⟩⟩, ⟨⟨true,50696716⟩,⟨true,50532932⟩⟩,
        ⟨⟨false,5362252⟩,⟨false,5383120⟩⟩, ⟨⟨true,577623⟩,⟨true,574538⟩⟩,
        ⟨⟨false,62076⟩,⟨false,62989⟩⟩, ⟨⟨true,7150⟩,⟨true,6484⟩⟩,
        ⟨⟨false,514⟩,⟨false,1147⟩⟩, ⟨⟨true,404⟩,⟨false,222⟩⟩], [
        ⟨⟨false,6430207985935⟩,⟨false,6431821731860⟩⟩,
        ⟨⟨true,508845048061⟩,⟨true,508328247062⟩⟩,
        ⟨⟨false,48714566387⟩,⟨false,48790118913⟩⟩, ⟨⟨true,4777957545⟩,⟨true,4767852901⟩⟩,
        ⟨⟨false,488745665⟩,⟨false,490046425⟩⟩, ⟨⟨true,50985940⟩,⟨true,50821503⟩⟩,
        ⟨⟨false,5393548⟩,⟨false,5414499⟩⟩, ⟨⟨true,581058⟩,⟨true,577957⟩⟩,
        ⟨⟨false,62457⟩,⟨false,63365⟩⟩, ⟨⟨true,7192⟩,⟨true,6530⟩⟩,
        ⟨⟨false,517⟩,⟨false,1152⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6445450108986⟩,⟨false,6447068098829⟩⟩, [
        ⟨⟨false,6421073983634⟩,⟨false,6422711323205⟩⟩,
        ⟨⟨true,505219446452⟩,⟨true,504701258007⟩⟩,
        ⟨⟨false,48573038692⟩,⟨false,48648628248⟩⟩, ⟨⟨true,4744115914⟩,⟨true,4734020612⟩⟩,
        ⟨⟨false,486752539⟩,⟨false,488050735⟩⟩, ⟨⟨true,50638781⟩,⟨true,50474746⟩⟩,
        ⟨⟨false,5367050⟩,⟨false,5387984⟩⟩, ⟨⟨true,577245⟩,⟨true,574110⟩⟩,
        ⟨⟨false,62086⟩,⟨false,63047⟩⟩, ⟨⟨true,7166⟩,⟨true,6452⟩⟩,
        ⟨⟨false,498⟩,⟨false,1179⟩⟩, ⟨⟨true,420⟩,⟨false,254⟩⟩], [
        ⟨⟨false,6445450108986⟩,⟨false,6447068098829⟩⟩,
        ⟨⟨true,507595174735⟩,⟨true,507077258985⟩⟩,
        ⟨⟨false,48817350429⟩,⟨false,48893064762⟩⟩, ⟨⟨true,4769480554⟩,⟨true,4759356899⟩⟩,
        ⟨⟨false,489446801⟩,⟨false,490749614⟩⟩, ⟨⟨true,50927805⟩,⟨true,50763117⟩⟩,
        ⟨⟨false,5398360⟩,⟨false,5419379⟩⟩, ⟨⟨true,580679⟩,⟨true,577528⟩⟩,
        ⟨⟨false,62467⟩,⟨false,63423⟩⟩, ⟨⟨true,7208⟩,⟨true,6498⟩⟩,
        ⟨⟨false,501⟩,⟨false,1184⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6455385596784⟩,⟨false,6457006788167⟩⟩, [
        ⟨⟨false,6430962305207⟩,⟨false,6432602887106⟩⟩,
        ⟨⟨true,504256324535⟩,⟨true,503737322786⟩⟩,
        ⟨⟨false,48667038452⟩,⟨false,48742760058⟩⟩, ⟨⟨true,4734922723⟩,⟨true,4724809234⟩⟩,
        ⟨⟨false,487653492⟩,⟨false,488953983⟩⟩, ⟨⟨true,50550324⟩,⟨true,50385972⟩⟩,
        ⟨⟨false,5375733⟩,⟨false,5396746⟩⟩, ⟨⟨true,576412⟩,⟨true,573225⟩⟩,
        ⟨⟨false,62147⟩,⟨false,63156⟩⟩, ⟨⟨true,7182⟩,⟨true,6420⟩⟩,
        ⟨⟨false,482⟩,⟨false,1211⟩⟩, ⟨⟨true,436⟩,⟨false,286⟩⟩], [
        ⟨⟨false,6455385596784⟩,⟨false,6457006788167⟩⟩,
        ⟨⟨true,506627439850⟩,⟨true,506108712264⟩⟩,
        ⟨⟨false,48911802269⟩,⟨false,48987648779⟩⟩, ⟨⟨true,4760242968⟩,⟨true,4750101086⟩⟩,
        ⟨⟨false,490352121⟩,⟨false,491657240⟩⟩, ⟨⟨true,50838919⟩,⟨true,50673911⟩⟩,
        ⟨⟨false,5407085⟩,⟨false,5428183⟩⟩, ⟨⟨true,579841⟩,⟨true,576636⟩⟩,
        ⟨⟨false,62528⟩,⟨false,63532⟩⟩, ⟨⟨true,7224⟩,⟨true,6466⟩⟩,
        ⟨⟨false,485⟩,⟨false,1216⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6461808207652⟩,⟨false,6463431751921⟩⟩, [
        ⟨⟨false,6437344037283⟩,⟨false,6438986999217⟩⟩,
        ⟨⟨true,503536063621⟩,⟨true,503016471885⟩⟩,
        ⟨⟨false,48748454321⟩,⟨false,48824280805⟩⟩, ⟨⟨true,4725705608⟩,⟨true,4715575618⟩⟩,
        ⟨⟨false,488698575⟩,⟨false,490001480⟩⟩, ⟨⟨true,50431661⟩,⟨true,50266939⟩⟩,
        ⟨⟨false,5389207⟩,⟨false,5410311⟩⟩, ⟨⟨true,574897⟩,⟨true,571658⟩⟩,
        ⟨⟨false,62297⟩,⟨false,63357⟩⟩, ⟨⟨true,7186⟩,⟨true,6376⟩⟩,
        ⟨⟨false,466⟩,⟨false,1243⟩⟩, ⟨⟨true,452⟩,⟨false,318⟩⟩], [
        ⟨⟨false,6461808207652⟩,⟨false,6463431751921⟩⟩,
        ⟨⟨true,505902550914⟩,⟨true,505383234246⟩⟩,
        ⟨⟨false,48993742891⟩,⟨false,49069694449⟩⟩, ⟨⟨true,4750966259⟩,⟨true,4740807830⟩⟩,
        ⟨⟨false,491403981⟩,⟨false,492711526⟩⟩, ⟨⟨true,50719485⟩,⟨true,50554102⟩⟩,
        ⟨⟨false,5420648⟩,⟨false,5441838⟩⟩, ⟨⟨true,578318⟩,⟨true,575058⟩⟩,
        ⟨⟨false,62682⟩,⟨false,63734⟩⟩, ⟨⟨true,7228⟩,⟨true,6422⟩⟩,
        ⟨⟨false,469⟩,⟨false,1248⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4985561972443⟩,⟨false,4991564834636⟩⟩, [
        ⟨⟨false,4956670069315⟩,⟨false,4962678167595⟩⟩,
        ⟨⟨true,534704188397⟩,⟨true,533642070836⟩⟩,
        ⟨⟨false,57530154079⟩,⟨false,57690037153⟩⟩, ⟨⟨true,6232640348⟩,⟨true,6210415442⟩⟩,
        ⟨⟨false,671303273⟩,⟨false,674249666⟩⟩, ⟨⟨true,73036426⟩,⟨true,72657820⟩⟩,
        ⟨⟨false,7874129⟩,⟨false,7921747⟩⟩, ⟨⟨true,860324⟩,⟨true,854405⟩⟩,
        ⟨⟨false,92808⟩,⟨false,93565⟩⟩, ⟨⟨true,10208⟩,⟨true,10075⟩⟩,
        ⟨⟨false,1075⟩,⟨false,1137⟩⟩, ⟨⟨true,149⟩,⟨true,93⟩⟩], [
        ⟨⟨false,4985561972443⟩,⟨false,4991564834636⟩⟩,
        ⟨⟨true,537825033305⟩,⟨true,536760992679⟩⟩,
        ⟨⟨false,57867290645⟩,⟨false,58027654119⟩⟩, ⟨⟨true,6269212141⟩,⟨true,6246905352⟩⟩,
        ⟨⟨false,675257826⟩,⟨false,678216369⟩⟩, ⟨⟨true,73467215⟩,⟨true,73086931⟩⟩,
        ⟨⟨false,7920748⟩,⟨false,7968591⟩⟩, ⟨⟨true,865427⟩,⟨true,859475⟩⟩,
        ⟨⟨false,93362⟩,⟨false,94125⟩⟩, ⟨⟨true,10267⟩,⟨true,10137⟩⟩,
        ⟨⟨false,1079⟩,⟨false,1143⟩⟩, ⟨⟨true,149⟩,⟨true,93⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8162574653053⟩,⟨false,8171929878020⟩⟩, [
        ⟨⟨false,8119686666720⟩,⟨false,8129053260245⟩⟩,
        ⟨⟨true,831991935493⟩,⟨true,830363299618⟩⟩,
        ⟨⟨false,85415452791⟩,⟨false,85652591740⟩⟩, ⟨⟨true,8867469059⟩,⟨true,8835673374⟩⟩,
        ⟨⟨false,918890150⟩,⟨false,922959349⟩⟩, ⟨⟨true,96553628⟩,⟨true,96047786⟩⟩,
        ⟨⟨false,10087539⟩,⟨false,10149260⟩⟩, ⟨⟨true,1071677⟩,⟨true,1064196⟩⟩,
        ⟨⟨false,112709⟩,⟨false,113665⟩⟩, ⟨⟨true,12145⟩,⟨true,11945⟩⟩,
        ⟨⟨false,1231⟩,⟨false,1346⟩⟩, ⟨⟨true,192⟩,⟨true,84⟩⟩], [
        ⟨⟨false,8162574653053⟩,⟨false,8171929878020⟩⟩,
        ⟨⟨true,836431023167⟩,⟨true,834799890401⟩⟩,
        ⟨⟨false,85876859023⟩,⟨false,86114642755⟩⟩, ⟨⟨true,8915807029⟩,⟨true,8883903345⟩⟩,
        ⟨⟨false,923955691⟩,⟨false,928040531⟩⟩, ⟨⟨true,97090157⟩,⟨true,96582206⟩⟩,
        ⟨⟨false,10144156⟩,⟨false,10206152⟩⟩, ⟨⟨true,1077735⟩,⟨true,1070215⟩⟩,
        ⟨⟨false,113356⟩,⟨false,114316⟩⟩, ⟨⟨true,12210⟩,⟨true,12017⟩⟩,
        ⟨⟨false,1235⟩,⟨false,1352⟩⟩, ⟨⟨true,192⟩,⟨true,84⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10170455774602⟩,⟨false,10181630951830⟩⟩, [
        ⟨⟨false,10121144885575⟩,⟨false,10132336157180⟩⟩,
        ⟨⟨true,992161113073⟩,⟨true,990235923591⟩⟩,
        ⟨⟨false,98217764822⟩,⟨false,98490963748⟩⟩, ⟨⟨true,9899085657⟩,⟨true,9863387590⟩⟩,
        ⟨⟨false,1001590257⟩,⟨false,1006056154⟩⟩, ⟨⟨true,103263071⟩,⟨true,102718408⟩⟩,
        ⟨⟨false,10626824⟩,⟨false,10692272⟩⟩, ⟨⟨true,1115736⟩,⟨true,1107879⟩⟩,
        ⟨⟨false,116234⟩,⟨false,117268⟩⟩, ⟨⟨true,12460⟩,⟨true,12209⟩⟩,
        ⟨⟨false,1229⟩,⟨false,1394⟩⟩, ⟨⟨true,224⟩,⟨true,68⟩⟩], [
        ⟨⟨false,10170455774602⟩,⟨false,10181630951830⟩⟩,
        ⟨⟨true,997115932726⟩,⟨true,995188120554⟩⟩,
        ⟨⟨false,98720662146⟩,⟨false,98994557372⟩⟩, ⟨⟨true,9950777900⟩,⟨true,9914964280⟩⟩,
        ⟨⟨false,1006926370⟩,⟨false,1011408804⟩⟩, ⟨⟨true,103821624⟩,⟨true,103274751⟩⟩,
        ⟨⟨false,10685223⟩,⟨false,10750956⟩⟩, ⟨⟨true,1121940⟩,⟨true,1114043⟩⟩,
        ⟨⟨false,116892⟩,⟨false,117933⟩⟩, ⟨⟨true,12528⟩,⟨true,12282⟩⟩,
        ⟨⟨false,1233⟩,⟨false,1401⟩⟩, ⟨⟨true,224⟩,⟨true,68⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11429008060204⟩,⟨false,11441136820153⟩⟩, [
        ⟨⟨false,11376954293992⟩,⟨false,11389102180168⟩⟩,
        ⟨⟨true,1075030296858⟩,⟨true,1072952299497⟩⟩,
        ⟨⟨false,103686338883⟩,⟨false,103975720343⟩⟩,
        ⟨⟨true,10263430885⟩,⟨true,10226245977⟩⟩, ⟨⟨false,1025752671⟩,⟨false,1030345759⟩⟩,
        ⟨⟨true,104888012⟩,⟨true,104332895⟩⟩, ⟨⟨false,10735046⟩,⟨false,10801358⟩⟩,
        ⟨⟨true,1123103⟩,⟨true,1115138⟩⟩, ⟨⟨false,116701⟩,⟨false,117786⟩⟩,
        ⟨⟨true,12518⟩,⟨true,12217⟩⟩, ⟨⟨false,1213⟩,⟨false,1426⟩⟩, ⟨⟨true,256⟩,⟨true,52⟩⟩], [
        ⟨⟨false,11429008060204⟩,⟨false,11441136820153⟩⟩,
        ⟨⟨true,1080167122837⟩,⟨true,1078086496551⟩⟩,
        ⟨⟨false,104201355502⟩,⟨false,104491447798⟩⟩,
        ⟨⟨true,10315934865⟩,⟨true,10278632467⟩⟩, ⟨⟨false,1031143075⟩,⟨false,1035752895⟩⟩,
        ⟨⟨true,105450234⟩,⟨true,104892891⟩⟩, ⟨⟨false,10793696⟩,⟨false,10860289⟩⟩,
        ⟨⟨true,1129321⟩,⟨true,1121319⟩⟩, ⟨⟨false,117360⟩,⟨false,118454⟩⟩,
        ⟨⟨true,12586⟩,⟨true,12290⟩⟩, ⟨⟨false,1217⟩,⟨false,1433⟩⟩, ⟨⟨true,256⟩,⟨true,52⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12211389872690⟩,⟨false,12223995124124⟩⟩, [
        ⟨⟨false,12158279136235⟩,⟨false,12170905195868⟩⟩,
        ⟨⟨true,1115562320295⟩,⟨true,1113406701341⟩⟩,
        ⟨⟨false,105793698230⟩,⟨false,106089961022⟩⟩,
        ⟨⟨true,10374369709⟩,⟨true,10336671035⟩⟩, ⟨⟨false,1031571765⟩,⟨false,1036200271⟩⟩,
        ⟨⟨true,105198674⟩,⟨true,104641197⟩⟩, ⟨⟨false,10751451⟩,⟨false,10817941⟩⟩,
        ⟨⟨true,1124015⟩,⟨true,1115993⟩⟩, ⟨⟨false,116724⟩,⟨false,117857⟩⟩,
        ⟨⟨true,12550⟩,⟨true,12201⟩⟩, ⟨⟨false,1197⟩,⟨false,1458⟩⟩, ⟨⟨true,288⟩,⟨true,36⟩⟩], [
        ⟨⟨false,12211389872690⟩,⟨false,12223995124124⟩⟩,
        ⟨⟨true,1120754520367⟩,⟨true,1118596283421⟩⟩,
        ⟨⟨false,106311633505⟩,⟨false,106608610732⟩⟩,
        ⟨⟨true,10427028748⟩,⟨true,10389212170⟩⟩, ⟨⟨false,1036970408⟩,⟨false,1041615673⟩⟩,
        ⟨⟨true,105761339⟩,⟨true,105201631⟩⟩, ⟨⟨false,10810123⟩,⟨false,10876898⟩⟩,
        ⟨⟨true,1130234⟩,⟨true,1122176⟩⟩, ⟨⟨false,117383⟩,⟨false,118525⟩⟩,
        ⟨⟨true,12618⟩,⟨true,12274⟩⟩, ⟨⟨false,1201⟩,⟨false,1465⟩⟩, ⟨⟨true,288⟩,⟨true,36⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12693760045744⟩,⟨false,12706587398847⟩⟩, [
        ⟨⟨false,12640303255781⟩,⟨false,12653152218181⟩⟩,
        ⟨⟨true,1133729128500⟩,⟨true,1131534386636⟩⟩,
        ⟨⟨false,106483393711⟩,⟨false,106782360577⟩⟩,
        ⟨⟨true,10401053024⟩,⟨true,10363201761⟩⟩, ⟨⟨false,1032602878⟩,⟨false,1037239305⟩⟩,
        ⟨⟨true,105239539⟩,⟨true,104681639⟩⟩, ⟨⟨false,10753029⟩,⟨false,10819584⟩⟩,
        ⟨⟨true,1124103⟩,⟨true,1116033⟩⟩, ⟨⟨false,116708⟩,⟨false,117889⟩⟩,
        ⟨⟨true,12582⟩,⟨true,12185⟩⟩, ⟨⟨false,1181⟩,⟨false,1490⟩⟩, ⟨⟨true,320⟩,⟨true,20⟩⟩], [
        ⟨⟨false,12693760045744⟩,⟨false,12706587398847⟩⟩,
        ⟨⟨true,1138934634078⟩,⟨true,1136737280317⟩⟩,
        ⟨⟨false,107001846347⟩,⟨false,107301528400⟩⟩,
        ⟨⟨true,10453732434⟩,⟨true,10415763198⟩⟩, ⟨⟨false,1038002325⟩,⟨false,1042655515⟩⟩,
        ⟨⟨true,105802236⟩,⟨true,105242106⟩⟩, ⟨⟨false,10811704⟩,⟨false,10878543⟩⟩,
        ⟨⟨true,1130322⟩,⟨true,1122216⟩⟩, ⟨⟨false,117367⟩,⟨false,118557⟩⟩,
        ⟨⟨true,12650⟩,⟨true,12258⟩⟩, ⟨⟨false,1185⟩,⟨false,1497⟩⟩, ⟨⟨true,320⟩,⟨true,20⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12988715451869⟩,⟨false,13001634806398⟩⟩, [
        ⟨⟨false,12935175354703⟩,⟨false,12948116622654⟩⟩,
        ⟨⟨true,1140637009285⟩,⟨true,1138422463090⟩⟩,
        ⟨⟨false,106649217277⟩,⟨false,106949105589⟩⟩,
        ⟨⟨true,10405187230⟩,⟨true,10367301666⟩⟩, ⟨⟨false,1032706588⟩,⟨false,1037344221⟩⟩,
        ⟨⟨true,105242271⟩,⟨true,104684294⟩⟩, ⟨⟨false,10753075⟩,⟨false,10819678⟩⟩,
        ⟨⟨true,1124135⟩,⟨true,1116017⟩⟩, ⟨⟨false,116692⟩,⟨false,117921⟩⟩,
        ⟨⟨true,12614⟩,⟨true,12169⟩⟩, ⟨⟨false,1165⟩,⟨false,1522⟩⟩, ⟨⟨true,352⟩,⟨true,4⟩⟩], [
        ⟨⟨false,12988715451869⟩,⟨false,13001634806398⟩⟩,
        ⟨⟨true,1145844572984⟩,⟨true,1143627416354⟩⟩,
        ⟨⟨false,107167722018⟩,⟨false,107468325638⟩⟩,
        ⟨⟨true,10457867995⟩,⟨true,10419864447⟩⟩, ⟨⟨false,1038106073⟩,⟨false,1042760468⟩⟩,
        ⟨⟨true,105804971⟩,⟨true,105244761⟩⟩, ⟨⟨false,10811750⟩,⟨false,10878637⟩⟩,
        ⟨⟨true,1130354⟩,⟨true,1122200⟩⟩, ⟨⟨false,117351⟩,⟨false,118589⟩⟩,
        ⟨⟨true,12682⟩,⟨true,12242⟩⟩, ⟨⟨false,1169⟩,⟨false,1529⟩⟩, ⟨⟨true,352⟩,⟨true,4⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13167589151557⟩,⟨false,13180537745002⟩⟩, [
        ⟨⟨false,13114040163655⟩,⟨false,13127010733504⟩⟩,
        ⟨⟨true,1142263024479⟩,⟨true,1140038216885⟩⟩,
        ⟨⟨false,106666829600⟩,⟨false,106966928952⟩⟩,
        ⟨⟨true,10405402384⟩,⟨true,10367513018⟩⟩, ⟨⟨false,1032709252⟩,⟨false,1037346984⟩⟩,
        ⟨⟨true,105242334⟩,⟨true,104684309⟩⟩, ⟨⟨false,10753059⟩,⟨false,10819710⟩⟩,
        ⟨⟨true,1124167⟩,⟨true,1116001⟩⟩, ⟨⟨false,116676⟩,⟨false,117953⟩⟩,
        ⟨⟨true,12646⟩,⟨true,12153⟩⟩, ⟨⟨false,1149⟩,⟨false,1554⟩⟩, ⟨⟨true,384⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13167589151557⟩,⟨false,13180537745002⟩⟩,
        ⟨⟨true,1147470694804⟩,⟨true,1145243276780⟩⟩,
        ⟨⟨false,107185335694⟩,⟨false,107486150362⟩⟩,
        ⟨⟨true,10458083166⟩,⟨true,10420075819⟩⟩, ⟨⟨false,1038108737⟩,⟨false,1042763233⟩⟩,
        ⟨⟨true,105805034⟩,⟨true,105244776⟩⟩, ⟨⟨false,10811734⟩,⟨false,10878669⟩⟩,
        ⟨⟨true,1130386⟩,⟨true,1122184⟩⟩, ⟨⟨false,117335⟩,⟨false,118621⟩⟩,
        ⟨⟨true,12714⟩,⟨true,12226⟩⟩, ⟨⟨false,1153⟩,⟨false,1561⟩⟩, ⟨⟨true,384⟩,⟨false,12⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13275166449152⟩,⟨false,13288131626999⟩⟩, [
        ⟨⟨false,13221614990913⟩,⟨false,13234602170947⟩⟩,
        ⟨⟨true,1141691014917⟩,⟨true,1139460226864⟩⟩,
        ⟨⟨false,106671708636⟩,⟨false,106971879498⟩⟩,
        ⟨⟨true,10405355561⟩,⟨true,10367465183⟩⟩, ⟨⟨false,1032709715⟩,⟨false,1037347506⟩⟩,
        ⟨⟨true,105242349⟩,⟨true,104684276⟩⟩, ⟨⟨false,10753043⟩,⟨false,10819742⟩⟩,
        ⟨⟨true,1124184⟩,⟨true,1115970⟩⟩, ⟨⟨false,116660⟩,⟨false,117985⟩⟩,
        ⟨⟨true,12663⟩,⟨true,12122⟩⟩, ⟨⟨false,1133⟩,⟨false,1586⟩⟩, ⟨⟨true,401⟩,⟨false,43⟩⟩], [
        ⟨⟨false,13275166449152⟩,⟨false,13288131626999⟩⟩,
        ⟨⟨true,1146898661468⟩,⟨true,1144665263207⟩⟩,
        ⟨⟨false,107190214976⟩,⟨false,107491101155⟩⟩,
        ⟨⟨true,10458036340⟩,⟨true,10420027981⟩⟩, ⟨⟨false,1038109200⟩,⟨false,1042763755⟩⟩,
        ⟨⟨true,105805049⟩,⟨true,105244743⟩⟩, ⟨⟨false,10811718⟩,⟨false,10878701⟩⟩,
        ⟨⟨true,1130403⟩,⟨true,1122153⟩⟩, ⟨⟨false,117319⟩,⟨false,118653⟩⟩,
        ⟨⟨true,12731⟩,⟨true,12195⟩⟩, ⟨⟨false,1137⟩,⟨false,1593⟩⟩, ⟨⟨true,401⟩,⟨false,43⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13339327671342⟩,⟨false,13352312890610⟩⟩, [
        ⟨⟨false,13285763010844⟩,⟨false,13298770300016⟩⟩,
        ⟨⟨true,1140420888027⟩,⟨true,1138186080786⟩⟩,
        ⟨⟨false,106697967966⟩,⟨false,106998287493⟩⟩,
        ⟨⟨true,10404790947⟩,⟨true,10366895808⟩⟩, ⟨⟨false,1032722265⟩,⟨false,1037360231⟩⟩,
        ⟨⟨true,105242084⟩,⟨true,104683960⟩⟩, ⟨⟨false,10753029⟩,⟨false,10819776⟩⟩,
        ⟨⟨true,1124200⟩,⟨true,1115938⟩⟩, ⟨⟨false,116644⟩,⟨false,118017⟩⟩,
        ⟨⟨true,12679⟩,⟨true,12090⟩⟩, ⟨⟨false,1117⟩,⟨false,1618⟩⟩, ⟨⟨true,417⟩,⟨false,75⟩⟩], [
        ⟨⟨false,13339327671342⟩,⟨false,13352312890610⟩⟩,
        ⟨⟨true,1145628250665⟩,⟨true,1143390833979⟩⟩,
        ⟨⟨false,107216480626⟩,⟨false,107517515472⟩⟩,
        ⟨⟨true,10457471584⟩,⟨true,10419458459⟩⟩, ⟨⟨false,1038121754⟩,⟨false,1042776484⟩⟩,
        ⟨⟨true,105804784⟩,⟨true,105244427⟩⟩, ⟨⟨false,10811704⟩,⟨false,10878735⟩⟩,
        ⟨⟨true,1130419⟩,⟨true,1122121⟩⟩, ⟨⟨false,117303⟩,⟨false,118685⟩⟩,
        ⟨⟨true,12747⟩,⟨true,12163⟩⟩, ⟨⟨false,1121⟩,⟨false,1625⟩⟩, ⟨⟨true,417⟩,⟨false,75⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13377279953264⟩,⟨false,13390283198879⟩⟩, [
        ⟨⟨false,13323692486724⟩,⟨false,13336717872103⟩⟩,
        ⟨⟨true,1139117646512⟩,⟨true,1136880021190⟩⟩,
        ⟨⟨false,106743407765⟩,⟨false,107043903273⟩⟩,
        ⟨⟨true,10403183631⟩,⟨true,10365279662⟩⟩, ⟨⟨false,1032779890⟩,⟨false,1037418307⟩⟩,
        ⟨⟨true,105240012⟩,⟨true,104681822⟩⟩, ⟨⟨false,10753083⟩,⟨false,10819878⟩⟩,
        ⟨⟨true,1124216⟩,⟨true,1115906⟩⟩, ⟨⟨false,116628⟩,⟨false,118049⟩⟩,
        ⟨⟨true,12695⟩,⟨true,12058⟩⟩, ⟨⟨false,1101⟩,⟨false,1650⟩⟩, ⟨⟨true,433⟩,⟨false,107⟩⟩], [
        ⟨⟨false,13377279953264⟩,⟨false,13390283198879⟩⟩,
        ⟨⟨true,1144324202506⟩,⟨true,1142083968775⟩⟩,
        ⟨⟨false,107261949353⟩,⟨false,107563160191⟩⟩,
        ⟨⟨true,10455863213⟩,⟨true,10417841258⟩⟩, ⟨⟨false,1038179418⟩,⟨false,1042834600⟩⟩,
        ⟨⟨true,105802712⟩,⟨true,105242288⟩⟩, ⟨⟨false,10811758⟩,⟨false,10878837⟩⟩,
        ⟨⟨true,1130435⟩,⟨true,1122089⟩⟩, ⟨⟨false,117287⟩,⟨false,118717⟩⟩,
        ⟨⟨true,12763⟩,⟨true,12131⟩⟩, ⟨⟨false,1105⟩,⟨false,1657⟩⟩, ⟨⟨true,433⟩,⟨false,107⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13399544631604⟩,⟨false,13412562171268⟩⟩, [
        ⟨⟨false,13345930191908⟩,⟨false,13358969926495⟩⟩,
        ⟨⟨true,1138028093726⟩,⟨true,1135788450106⟩⟩,
        ⟨⟨false,106797180055⟩,⟨false,107097846214⟩⟩,
        ⟨⟨true,10400510385⟩,⟨true,10362594544⟩⟩, ⟨⟨false,1032913727⟩,⟨false,1037552941⟩⟩,
        ⟨⟨true,105233288⟩,⟨true,104675003⟩⟩, ⟨⟨false,10753401⟩,⟨false,10820245⟩⟩,
        ⟨⟨true,1124224⟩,⟨true,1115866⟩⟩, ⟨⟨false,116612⟩,⟨false,118081⟩⟩,
        ⟨⟨true,12711⟩,⟨true,12026⟩⟩, ⟨⟨false,1085⟩,⟨false,1682⟩⟩, ⟨⟨true,449⟩,⟨false,139⟩⟩], [
        ⟨⟨false,13399544631604⟩,⟨false,13412562171268⟩⟩,
        ⟨⟨true,1143233308840⟩,⟨true,1140991057703⟩⟩,
        ⟨⟨false,107315788784⟩,⟨false,107617170314⟩⟩,
        ⟨⟨true,10453186581⟩,⟨true,10415152749⟩⟩, ⟨⟨false,1038313426⟩,⟨false,1042969408⟩⟩,
        ⟨⟨true,105795978⟩,⟨true,105235459⟩⟩, ⟨⟨false,10812076⟩,⟨false,10879206⟩⟩,
        ⟨⟨true,1130443⟩,⟨true,1122049⟩⟩, ⟨⟨false,117271⟩,⟨false,118749⟩⟩,
        ⟨⟨true,12779⟩,⟨true,12099⟩⟩, ⟨⟨false,1089⟩,⟨false,1689⟩⟩, ⟨⟨true,449⟩,⟨false,139⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13412498760746⟩,⟨false,13425526838050⟩⟩, [
        ⟨⟨false,13358857889816⟩,⟨false,13371908198898⟩⟩,
        ⟨⟨true,1137204509166⟩,⟨true,1134963393757⟩⟩,
        ⟨⟨false,106849875634⟩,⟨false,107150692313⟩⟩,
        ⟨⟨true,10397123968⟩,⟨true,10359194842⟩⟩, ⟨⟨false,1033132286⟩,⟨false,1037772616⟩⟩,
        ⟨⟨true,105219143⟩,⟨true,104660726⟩⟩, ⟨⟨false,10754300⟩,⟨false,10821198⟩⟩,
        ⟨⟨true,1124187⟩,⟨true,1115781⟩⟩, ⟨⟨false,116596⟩,⟨false,118113⟩⟩,
        ⟨⟨true,12727⟩,⟨true,11994⟩⟩, ⟨⟨false,1069⟩,⟨false,1714⟩⟩, ⟨⟨true,465⟩,⟨false,171⟩⟩], [
        ⟨⟨false,13412498760746⟩,⟨false,13425526838050⟩⟩,
        ⟨⟨true,1142408025667⟩,⟨true,1140164303355⟩⟩,
        ⟨⟨false,107368593995⟩,⟨false,107670126129⟩⟩,
        ⟨⟨true,10449793054⟩,⟨true,10411745927⟩⟩, ⟨⟨false,1038532450⟩,⟨false,1043189548⟩⟩,
        ⟨⟨true,105781802⟩,⟨true,105221153⟩⟩, ⟨⟨false,10812977⟩,⟨false,10880159⟩⟩,
        ⟨⟨true,1130406⟩,⟨true,1121964⟩⟩, ⟨⟨false,117255⟩,⟨false,118781⟩⟩,
        ⟨⟨true,12795⟩,⟨true,12067⟩⟩, ⟨⟨false,1073⟩,⟨false,1721⟩⟩, ⟨⟨true,465⟩,⟨false,171⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13419973796660⟩,⟨false,13433009269265⟩⟩, [
        ⟨⟨false,13366309825358⟩,⟨false,13379367550807⟩⟩,
        ⟨⟨true,1136619586494⟩,⟨true,1134377400260⟩⟩,
        ⟨⟨false,106895920567⟩,⟨false,107196862410⟩⟩,
        ⟨⟨true,10393488807⟩,⟨true,10355546420⟩⟩, ⟨⟨false,1033420102⟩,⟨false,1038061770⟩⟩,
        ⟨⟨true,105196310⟩,⟨true,104637722⟩⟩, ⟨⟨false,10756097⟩,⟨false,10823054⟩⟩,
        ⟨⟨true,1124066⟩,⟨true,1115609⟩⟩, ⟨⟨false,116582⟩,⟨false,118147⟩⟩,
        ⟨⟨true,12743⟩,⟨true,11962⟩⟩, ⟨⟨false,1053⟩,⟨false,1746⟩⟩, ⟨⟨true,481⟩,⟨false,203⟩⟩], [
        ⟨⟨false,13419973796660⟩,⟨false,13433009269265⟩⟩,
        ⟨⟨true,1141821279208⟩,⟨true,1139576486125⟩⟩,
        ⟨⟨false,107414783333⟩,⟨false,107716440766⟩⟩,
        ⟨⟨true,10446146425⟩,⟨true,10408086015⟩⟩, ⟨⟨false,1038821178⟩,⟨false,1043479618⟩⟩,
        ⟨⟨true,105758895⟩,⟨true,105198074⟩⟩, ⟨⟨false,10814778⟩,⟨false,10882022⟩⟩,
        ⟨⟨true,1130284⟩,⟨true,1121792⟩⟩, ⟨⟨false,117241⟩,⟨false,118815⟩⟩,
        ⟨⟨true,12811⟩,⟨true,12035⟩⟩, ⟨⟨false,1057⟩,⟨false,1753⟩⟩, ⟨⟨true,481⟩,⟨false,203⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13424251706303⟩,⟨false,13437292182510⟩⟩, [
        ⟨⟨false,13370569066473⟩,⟨false,13383631805305⟩⟩,
        ⟨⟨true,1136221974660⟩,⟨true,1133979023474⟩⟩,
        ⟨⟨false,106933115663⟩,⟨false,107234157570⟩⟩,
        ⟨⟨true,10390002195⟩,⟨true,10352047519⟩⟩, ⟨⟨false,1033747603⟩,⟨false,1038390721⟩⟩,
        ⟨⟨true,105165504⟩,⟨true,104606712⟩⟩, ⟨⟨false,10758981⟩,⟨false,10826003⟩⟩,
        ⟨⟨true,1123815⟩,⟨true,1115308⟩⟩, ⟨⟨false,116585⟩,⟨false,118198⟩⟩,
        ⟨⟨true,12759⟩,⟨true,11930⟩⟩, ⟨⟨false,1037⟩,⟨false,1778⟩⟩, ⟨⟨true,497⟩,⟨false,235⟩⟩], [
        ⟨⟨false,13424251706303⟩,⟨false,13437292182510⟩⟩,
        ⟨⟨true,1141421917352⟩,⟨true,1139176358874⟩⟩,
        ⟨⟨false,107452142821⟩,⟨false,107753900491⟩⟩,
        ⟨⟨true,10442644340⟩,⟨true,10404571615⟩⟩, ⟨⟨false,1039150140⟩,⟨false,1043810033⟩⟩,
        ⟨⟨true,105727950⟩,⟨true,105166927⟩⟩, ⟨⟨false,10817675⟩,⟨false,10884984⟩⟩,
        ⟨⟨true,1130031⟩,⟨true,1121490⟩⟩, ⟨⟨false,117244⟩,⟨false,118866⟩⟩,
        ⟨⟨true,12827⟩,⟨true,12003⟩⟩, ⟨⟨false,1041⟩,⟨false,1785⟩⟩, ⟨⟨true,497⟩,⟨false,235⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13426679787430⟩,⟨false,13439723552152⟩⟩, [
        ⟨⟨false,13372982910454⟩,⟨false,13386048940504⟩⟩,
        ⟨⟨true,1135960588236⟩,⟨true,1133717102017⟩⟩,
        ⟨⟨false,106961464291⟩,⟨false,107262583976⟩⟩,
        ⟨⟨true,10386922897⟩,⟨true,10348957489⟩⟩, ⟨⟨false,1034082591⟩,⟨false,1038727159⟩⟩,
        ⟨⟨true,105129023⟩,⟨true,104570006⟩⟩, ⟨⟨false,10762940⟩,⟨false,10830030⟩⟩,
        ⟨⟨true,1123404⟩,⟨true,1114844⟩⟩, ⟨⟨false,116609⟩,⟨false,118270⟩⟩,
        ⟨⟨true,12775⟩,⟨true,11898⟩⟩, ⟨⟨false,1021⟩,⟨false,1810⟩⟩, ⟨⟨true,513⟩,⟨false,267⟩⟩], [
        ⟨⟨false,13426679787430⟩,⟨false,13439723552152⟩⟩,
        ⟨⟨true,1141158984411⟩,⟨true,1138912890106⟩⟩,
        ⟨⟨false,107480659702⟩,⟨false,107782495359⟩⟩,
        ⟨⟨true,10439546711⟩,⟨true,10401463214⟩⟩, ⟨⟨false,1039487133⟩,⟨false,1044148478⟩⟩,
        ⟨⟨true,105691252⟩,⟨true,105129999⟩⟩, ⟨⟨false,10821659⟩,⟨false,10889039⟩⟩,
        ⟨⟨true,1129615⟩,⟨true,1121026⟩⟩, ⟨⟨false,117268⟩,⟨false,118938⟩⟩,
        ⟨⟨true,12843⟩,⟨true,11971⟩⟩, ⟨⟨false,1025⟩,⟨false,1817⟩⟩, ⟨⟨true,513⟩,⟨false,267⟩⟩,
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
        (hz : (⟨⟨false,942438538094⟩,⟨false,952255606199⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,942438538094⟩,⟨false,952255606199⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z104B0
