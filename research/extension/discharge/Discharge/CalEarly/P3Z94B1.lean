import Discharge.CalEarly.P3Z94D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z94B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z94D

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

private def midA : Iv := ⟨⟨false,22719546128416⟩,⟨false,22721585479391⟩⟩
private def halfA : Iv := ⟨⟨false,4016170217200⟩,⟨false,4016233593838⟩⟩
private def midB : Iv := ⟨⟨false,30753885787016⟩,⟨false,30754937150822⟩⟩
private def halfB : Iv := ⟨⟨false,4017118077594⟩,⟨false,4018169441400⟩⟩
private def midDiff : Iv := ⟨⟨true,8034339658603⟩,⟨true,8033351671429⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141601718180⟩,⟨true,4141543928467⟩⟩,
    ⟨⟨false,132063736297⟩,⟨false,132064665054⟩⟩, ⟨⟨false,1181292172⟩,⟨false,1181383091⟩⟩,
    ⟨⟨true,13611827⟩,⟨true,13611693⟩⟩, ⟨⟨true,1049310⟩,⟨true,1049218⟩⟩,
    ⟨⟨false,10881⟩,⟨false,10886⟩⟩, ⟨⟨false,1366⟩,⟨false,1370⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141546438287⟩,⟨false,4141599244206⟩⟩,
    ⟨⟨false,127466066559⟩,⟨false,127502094354⟩⟩, ⟨⟨false,1375534747⟩,⟨false,1376207765⟩⟩,
    ⟨⟨true,10973126⟩,⟨true,10960251⟩⟩, ⟨⟨true,1161030⟩,⟨true,1159737⟩⟩,
    ⟨⟨false,3854⟩,⟨false,3878⟩⟩, ⟨⟨false,1667⟩,⟨false,1674⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1849677211781⟩,⟨false,1850287142201⟩⟩, [
        ⟨⟨false,1838053539971⟩,⟨false,1838669932148⟩⟩,
        ⟨⟨true,206317589725⟩,⟨true,206144664297⟩⟩,
        ⟨⟨false,23151683412⟩,⟨false,23182995542⟩⟩, ⟨⟨true,2608547550⟩,⟨true,2603662219⟩⟩,
        ⟨⟨false,293205709⟩,⟨false,293912505⟩⟩, ⟨⟨true,33160489⟩,⟨true,33062756⟩⟩,
        ⟨⟨false,3733152⟩,⟨false,3746288⟩⟩, ⟨⟨true,423802⟩,⟨true,422049⟩⟩,
        ⟨⟨false,47763⟩,⟨false,48017⟩⟩, ⟨⟨true,5469⟩,⟨true,5392⟩⟩,
        ⟨⟨false,588⟩,⟨false,643⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1849677211781⟩,⟨false,1850287142201⟩⟩,
        ⟨⟨true,207624768745⟩,⟨true,207451884735⟩⟩,
        ⟨⟨false,23298894346⟩,⟨false,23330280468⟩⟩, ⟨⟨true,2625165015⟩,⟨true,2620262305⟩⟩,
        ⟨⟨false,295080065⟩,⟨false,295789868⟩⟩, ⟨⟨true,33372862⟩,⟨true,33274669⟩⟩,
        ⟨⟨false,3757140⟩,⟨false,3770344⟩⟩, ⟨⟨true,426532⟩,⟨true,424769⟩⟩,
        ⟨⟨false,48070⟩,⟨false,48328⟩⟩, ⟨⟨true,5504⟩,⟨true,5427⟩⟩,
        ⟨⟨false,594⟩,⟨false,649⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3194443858203⟩,⟨false,3195446038416⟩⟩, [
        ⟨⟨false,3176407675928⟩,⟨false,3177420929996⟩⟩,
        ⟨⟨true,337096315323⟩,⟨true,336809129600⟩⟩,
        ⟨⟨false,35931905867⟩,⟨false,35981948541⟩⟩, ⟨⟨true,3863431652⟩,⟨true,3855953978⟩⟩,
        ⟨⟨false,416133172⟩,⟨false,417170430⟩⟩, ⟨⟨true,45288715⟩,⟨true,45150823⟩⟩,
        ⟨⟨false,4923879⟩,⟨false,4941765⟩⟩, ⟨⟨true,541858⟩,⟨true,539526⟩⟩,
        ⟨⟨false,59357⟩,⟨false,59714⟩⟩, ⟨⟨true,6651⟩,⟨true,6517⟩⟩,
        ⟨⟨false,677⟩,⟨false,782⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3194443858203⟩,⟨false,3195446038416⟩⟩,
        ⟨⟨true,339031768248⟩,⟨true,338744695462⟩⟩,
        ⟨⟨false,36140796914⟩,⟨false,36190944718⟩⟩, ⟨⟨true,3886121374⟩,⟨true,3878619432⟩⟩,
        ⟨⟨false,418605006⟩,⟨false,419646333⟩⟩, ⟨⟨true,45560185⟩,⟨true,45421692⟩⟩,
        ⟨⟨false,4953694⟩,⟨false,4971670⟩⟩, ⟨⟨true,545165⟩,⟨true,542822⟩⟩,
        ⟨⟨false,59719⟩,⟨false,60082⟩⟩, ⟨⟨true,6690⟩,⟨true,6559⟩⟩,
        ⟨⟨false,683⟩,⟨false,789⟩⟩, ⟨⟨true,131⟩,⟨true,33⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4164013110847⟩,⟨false,4165261241465⟩⟩, [
        ⟨⟨false,4142627140389⟩,⟨false,4143889448023⟩⟩,
        ⟨⟨true,417403950595⟩,⟨true,417041595343⟩⟩,
        ⟨⟨false,42611231534⟩,⟨false,42672187732⟩⟩, ⟨⟨true,4422194008⟩,⟨true,4413406838⟩⟩,
        ⟨⟨false,462773172⟩,⟨false,463954223⟩⟩, ⟨⟨true,49215409⟩,⟨true,49062488⟩⟩,
        ⟨⟨false,5252714⟩,⟨false,5272147⟩⟩, ⟨⟨true,569733⟩,⟨true,567220⟩⟩,
        ⟨⟨false,61672⟩,⟨false,62092⟩⟩, ⟨⟨true,6877⟩,⟨true,6692⟩⟩,
        ⟨⟨false,670⟩,⟨false,823⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4164013110847⟩,⟨false,4165261241465⟩⟩,
        ⟨⟨true,419618918421⟩,⟨true,419256734559⟩⟩,
        ⟨⟨false,42843513609⟩,⟨false,42904587235⟩⟩, ⟨⟨true,4446848049⟩,⟨true,4438034097⟩⟩,
        ⟨⟨false,465409934⟩,⟨false,466595393⟩⟩, ⟨⟨true,49500817⟩,⟨true,49347253⟩⟩,
        ⟨⟨false,5283703⟩,⟨false,5303230⟩⟩, ⟨⟨true,573140⟩,⟨true,570617⟩⟩,
        ⟨⟨false,62044⟩,⟨false,62469⟩⟩, ⟨⟨true,6916⟩,⟨true,6734⟩⟩,
        ⟨⟨false,676⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,17⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4857265958244⟩,⟨false,4858663623872⟩⟩, [
        ⟨⟨false,4834252684361⟩,⟨false,4835666488996⟩⟩,
        ⟨⟨true,464742871177⟩,⟨true,464331144820⟩⟩,
        ⟨⟨false,45856927154⟩,⟨false,45924032320⟩⟩, ⟨⟨true,4646411564⟩,⟨true,4637004836⟩⟩,
        ⟨⟨false,478233117⟩,⟨false,479470981⟩⟩, ⟨⟨true,50293079⟩,⟨true,50135194⟩⟩,
        ⟨⟨false,5327386⟩,⟨false,5347267⟩⟩, ⟨⟨true,575006⟩,⟨true,572416⟩⟩,
        ⟨⟨false,62015⟩,⟨false,62485⟩⟩, ⟨⟨true,6926⟩,⟨true,6693⟩⟩,
        ⟨⟨false,654⟩,⟨false,855⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4857265958244⟩,⟨false,4858663623872⟩⟩,
        ⟨⟨true,467069909133⟩,⟨true,466658390534⟩⟩,
        ⟨⟨false,46096960514⟩,⟨false,46164187609⟩⟩, ⟨⟨true,4671604261⟩,⟨true,4662169936⟩⟩,
        ⟨⟨false,480907325⟩,⟨false,482149693⟩⟩, ⟨⟨true,50581111⟩,⟨true,50422573⟩⟩,
        ⟨⟨false,5358556⟩,⟨false,5378536⟩⟩, ⟨⟨true,578426⟩,⟨true,575826⟩⟩,
        ⟨⟨false,62388⟩,⟨false,62863⟩⟩, ⟨⟨true,6965⟩,⟨true,6735⟩⟩,
        ⟨⟨false,660⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5348836003765⟩,⟨false,5350321059957⟩⟩, [
        ⟨⟨false,5325110185135⟩,⟨false,5326612529542⟩⟩,
        ⟨⟨true,491105904687⟩,⟨true,490661734751⟩⟩,
        ⟨⟨false,47278160098⟩,⟨false,47348566640⟩⟩, ⟨⟨true,4723856050⟩,⟨true,4714182807⟩⟩,
        ⟨⟨false,482448642⟩,⟨false,483706026⟩⟩, ⟨⟨true,50525995⟩,⟨true,50366725⟩⟩,
        ⟨⟨false,5340155⟩,⟨false,5360160⟩⟩, ⟨⟨true,575743⟩,⟨true,573101⟩⟩,
        ⟨⟨false,62030⟩,⟨false,62549⟩⟩, ⟨⟨true,6958⟩,⟨true,6677⟩⟩,
        ⟨⟨false,638⟩,⟨false,887⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5348836003765⟩,⟨false,5350321059957⟩⟩,
        ⟨⟨true,493471618159⟩,⟨true,493027674176⟩⟩,
        ⟨⟨false,47520306954⟩,⟨false,47590836925⟩⟩, ⟨⟨true,4749165060⟩,⟨true,4739463998⟩⟩,
        ⟨⟨false,485129262⟩,⟨false,486391169⟩⟩, ⟨⟨true,50814386⟩,⟨true,50654461⟩⟩,
        ⟨⟨false,5371345⟩,⟨false,5391449⟩⟩, ⟨⟨true,579166⟩,⟨true,576511⟩⟩,
        ⟨⟨false,62403⟩,⟨false,62927⟩⟩, ⟨⟨true,6997⟩,⟨true,6719⟩⟩,
        ⟨⟨false,644⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,15⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5694504722582⟩,⟨false,5696038139029⟩⟩, [
        ⟨⟨false,5670514423746⟩,⟨false,5672065732484⟩⟩,
        ⟨⟨true,504542968381⟩,⟨true,504077406070⟩⟩,
        ⟨⟨false,47805484556⟩,⟨false,47877532390⟩⟩, ⟨⟨true,4744918399⟩,⟨true,4735146689⟩⟩,
        ⟨⟨false,483290982⟩,⟨false,484553744⟩⟩, ⟨⟨true,50560470⟩,⟨true,50400891⟩⟩,
        ⟨⟨false,5341531⟩,⟨false,5361595⟩⟩, ⟨⟨true,575827⟩,⟨true,573136⟩⟩,
        ⟨⟨false,62014⟩,⟨false,62581⟩⟩, ⟨⟨true,6990⟩,⟨true,6661⟩⟩,
        ⟨⟨false,622⟩,⟨false,919⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5694504722582⟩,⟨false,5696038139029⟩⟩,
        ⟨⟨true,506919189197⟩,⟨true,506453859804⟩⟩,
        ⟨⟨false,48048053884⟩,⟨false,48120225582⟩⟩, ⟨⟨true,4770244600⟩,⟨true,4760445023⟩⟩,
        ⟨⟨false,485972302⟩,⟨false,487239594⟩⟩, ⟨⟨true,50848889⟩,⟨true,50688659⟩⟩,
        ⟨⟨false,5372723⟩,⟨false,5392885⟩⟩, ⟨⟨true,579250⟩,⟨true,576546⟩⟩,
        ⟨⟨false,62387⟩,⟨false,62959⟩⟩, ⟨⟨true,7029⟩,⟨true,6703⟩⟩,
        ⟨⟨false,628⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,31⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5935559458885⟩,⟨false,5937117481123⟩⟩, [
        ⟨⟨false,5911497409024⟩,⟨false,5913073584872⟩⟩,
        ⟨⟨true,510333610413⟩,⟨true,509853852806⟩⟩,
        ⟨⟨false,47948349678⟩,⟨false,48021101189⟩⟩, ⟨⟨true,4748578777⟩,⟨true,4738779760⟩⟩,
        ⟨⟨false,483385607⟩,⟨false,484649371⟩⟩, ⟨⟨true,50563038⟩,⟨true,50403387⟩⟩,
        ⟨⟨false,5341574⟩,⟨false,5361687⟩⟩, ⟨⟨true,575859⟩,⟨true,573120⟩⟩,
        ⟨⟨false,61998⟩,⟨false,62613⟩⟩, ⟨⟨true,7022⟩,⟨true,6645⟩⟩,
        ⟨⟨false,606⟩,⟨false,951⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5935559458885⟩,⟨false,5937117481123⟩⟩,
        ⟨⟨true,512711654092⟩,⟨true,512232131018⟩⟩,
        ⟨⟨false,48190966526⟩,⟨false,48263842005⟩⟩, ⟨⟨true,4773906254⟩,⟨true,4764079358⟩⟩,
        ⟨⟨false,486066962⟩,⟨false,487335253⟩⟩, ⟨⟨true,50851458⟩,⟨true,50691155⟩⟩,
        ⟨⟨false,5372766⟩,⟨false,5392977⟩⟩, ⟨⟨true,579282⟩,⟨true,576530⟩⟩,
        ⟨⟨false,62371⟩,⟨false,62991⟩⟩, ⟨⟨true,7061⟩,⟨true,6687⟩⟩,
        ⟨⟨false,612⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,47⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6102265822024⟩,⟨false,6103834562624⟩⟩, [
        ⟨⟨false,6078195356277⟩,⟨false,6079782312592⟩⟩,
        ⟨⟨true,511848744631⟩,⟨true,511359482575⟩⟩,
        ⟨⟨false,47965020281⟩,⟨false,48037968632⟩⟩, ⟨⟨true,4748786662⟩,⟨true,4738984039⟩⟩,
        ⟨⟨false,483388241⟩,⟨false,484652104⟩⟩, ⟨⟨true,50563102⟩,⟨true,50403402⟩⟩,
        ⟨⟨false,5341558⟩,⟨false,5361719⟩⟩, ⟨⟨true,575891⟩,⟨true,573104⟩⟩,
        ⟨⟨false,61982⟩,⟨false,62645⟩⟩, ⟨⟨true,7054⟩,⟨true,6629⟩⟩,
        ⟨⟨false,590⟩,⟨false,983⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6102265822024⟩,⟨false,6103834562624⟩⟩,
        ⟨⟨true,514226891340⟩,⟨true,513737863846⟩⟩,
        ⟨⟨false,48207638467⟩,⟨false,48280710794⟩⟩, ⟨⟨true,4774114157⟩,⟨true,4764283656⟩⟩,
        ⟨⟨false,486069596⟩,⟨false,487337986⟩⟩, ⟨⟨true,50851522⟩,⟨true,50691170⟩⟩,
        ⟨⟨false,5372750⟩,⟨false,5393009⟩⟩, ⟨⟨true,579314⟩,⟨true,576514⟩⟩,
        ⟨⟨false,62355⟩,⟨false,63023⟩⟩, ⟨⟨true,7093⟩,⟨true,6671⟩⟩,
        ⟨⟨false,596⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,63⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6216596160874⟩,⟨false,6218172209781⟩⟩, [
        ⟨⟨false,6192522591968⟩,⟨false,6194116887350⟩⟩,
        ⟨⟨true,511172206089⟩,⟨true,510676498449⟩⟩,
        ⟨⟨false,47971152783⟩,⟨false,48044186937⟩⟩, ⟨⟨true,4748723979⟩,⟨true,4738920065⟩⟩,
        ⟨⟨false,483388910⟩,⟨false,484652835⟩⟩, ⟨⟨true,50563115⟩,⟨true,50403367⟩⟩,
        ⟨⟨false,5341542⟩,⟨false,5361751⟩⟩, ⟨⟨true,575908⟩,⟨true,573073⟩⟩,
        ⟨⟨false,61966⟩,⟨false,62677⟩⟩, ⟨⟨true,7071⟩,⟨true,6598⟩⟩,
        ⟨⟨false,574⟩,⟨false,1015⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6216596160874⟩,⟨false,6218172209781⟩⟩,
        ⟨⟨true,513550320990⟩,⟨true,513054848200⟩⟩,
        ⟨⟨false,48213771317⟩,⟨false,48286929448⟩⟩, ⟨⟨true,4774051470⟩,⟨true,4764219677⟩⟩,
        ⟨⟨false,486070265⟩,⟨false,487338717⟩⟩, ⟨⟨true,50851535⟩,⟨true,50691135⟩⟩,
        ⟨⟨false,5372734⟩,⟨false,5393041⟩⟩, ⟨⟨true,579331⟩,⟨true,576483⟩⟩,
        ⟨⟨false,62339⟩,⟨false,63055⟩⟩, ⟨⟨true,7110⟩,⟨true,6640⟩⟩,
        ⟨⟨false,580⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,94⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6294353696738⟩,⟨false,6295937996914⟩⟩, [
        ⟨⟨false,6270262178546⟩,⟨false,6271864810366⟩⟩,
        ⟨⟨true,509540370753⟩,⟨true,509040230139⟩⟩,
        ⟨⟨false,48006872704⟩,⟨false,48080084245⟩⟩, ⟨⟨true,4747912031⟩,⟨true,4738101950⟩⟩,
        ⟨⟨false,483407973⟩,⟨false,484672121⟩⟩, ⟨⟨true,50562677⟩,⟨true,50402877⟩⟩,
        ⟨⟨false,5341532⟩,⟨false,5361789⟩⟩, ⟨⟨true,575924⟩,⟨true,573041⟩⟩,
        ⟨⟨false,61950⟩,⟨false,62709⟩⟩, ⟨⟨true,7087⟩,⟨true,6566⟩⟩,
        ⟨⟨false,558⟩,⟨false,1047⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6294353696738⟩,⟨false,6295937996914⟩⟩,
        ⟨⟨true,511918077523⟩,⟨true,511418172878⟩⟩,
        ⟨⟨false,48249500825⟩,⟨false,48322836344⟩⟩, ⟨⟨true,4773239291⟩,⟨true,4763401332⟩⟩,
        ⟨⟨false,486089336⟩,⟨false,487358009⟩⟩, ⟨⟨true,50851096⟩,⟨true,50690645⟩⟩,
        ⟨⟨false,5372724⟩,⟨false,5393079⟩⟩, ⟨⟨true,579347⟩,⟨true,576451⟩⟩,
        ⟨⟨false,62323⟩,⟨false,63087⟩⟩, ⟨⟨true,7126⟩,⟨true,6608⟩⟩,
        ⟨⟨false,564⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,126⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6346798727851⟩,⟨false,6348390822387⟩⟩, [
        ⟨⟨false,6322672388025⟩,⟨false,6324282913021⟩⟩,
        ⟨⟨true,507646737900⟩,⟨true,507143513265⟩⟩,
        ⟨⟨false,48076286798⟩,⟨false,48149710301⟩⟩, ⟨⟨true,4745331569⟩,⟨true,4735509929⟩⟩,
        ⟨⟨false,483505176⟩,⟨false,484769947⟩⟩, ⟨⟨true,50558989⟩,⟨true,50399116⟩⟩,
        ⟨⟨false,5341652⟩,⟨false,5361958⟩⟩, ⟨⟨true,575940⟩,⟨true,573009⟩⟩,
        ⟨⟨false,61934⟩,⟨false,62741⟩⟩, ⟨⟨true,7103⟩,⟨true,6534⟩⟩,
        ⟨⟨false,542⟩,⟨false,1079⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6346798727851⟩,⟨false,6348390822387⟩⟩,
        ⟨⟨true,510023150178⟩,⟨true,509520163326⟩⟩,
        ⟨⟨false,48318963702⟩,⟨false,48392511168⟩⟩, ⟨⟨true,4770656967⟩,⟨true,4760807445⟩⟩,
        ⟨⟨false,486186612⟩,⟨false,487455907⟩⟩, ⟨⟨true,50847407⟩,⟨true,50686881⟩⟩,
        ⟨⟨false,5372844⟩,⟨false,5393248⟩⟩, ⟨⟨true,579363⟩,⟨true,576419⟩⟩,
        ⟨⟨false,62307⟩,⟨false,63119⟩⟩, ⟨⟨true,7142⟩,⟨true,6576⟩⟩,
        ⟨⟨false,548⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,158⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6381877716496⟩,⟨false,6383476526408⟩⟩, [
        ⟨⟨false,6357704749620⟩,⟨false,6359322081184⟩⟩,
        ⟨⟨true,505848290996⟩,⟨true,505342899347⟩⟩,
        ⟨⟨false,48169281482⟩,⟨false,48242914117⟩⟩, ⟨⟨true,4740488273⟩,⟨true,4730650967⟩⟩,
        ⟨⟨false,483759182⟩,⟨false,485025067⟩⟩, ⟨⟨true,50545597⟩,⟨true,50385607⟩⟩,
        ⟨⟨false,5342341⟩,⟨false,5362701⟩⟩, ⟨⟨true,575925⟩,⟨true,572946⟩⟩,
        ⟨⟨false,61918⟩,⟨false,62773⟩⟩, ⟨⟨true,7119⟩,⟨true,6502⟩⟩,
        ⟨⟨false,526⟩,⟨false,1111⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6381877716496⟩,⟨false,6383476526408⟩⟩,
        ⟨⟨true,508222274973⟩,⟨true,507717123220⟩⟩,
        ⟨⟨false,48412085755⟩,⟨false,48485842353⟩⟩, ⟨⟨true,4765806945⟩,⟨true,4755941746⟩⟩,
        ⟨⟨false,486440974⟩,⟨false,487711383⟩⟩, ⟨⟨true,50833995⟩,⟨true,50673352⟩⟩,
        ⟨⟨false,5373534⟩,⟨false,5393992⟩⟩, ⟨⟨true,579348⟩,⟨true,576356⟩⟩,
        ⟨⟨false,62291⟩,⟨false,63151⟩⟩, ⟨⟨true,7158⟩,⟨true,6544⟩⟩,
        ⟨⟨false,532⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,190⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6405146337069⟩,⟨false,6406750604957⟩⟩, [
        ⟨⟨false,6380921503776⟩,⟨false,6382544368007⟩⟩,
        ⟨⟨true,504301879787⟩,⟨true,503794953926⟩⟩,
        ⟨⟨false,48272728303⟩,⟨false,48346548552⟩⟩, ⟨⟨true,4733538130⟩,⟨true,4723682745⟩⟩,
        ⟨⟨false,484228124⟩,⟨false,485495622⟩⟩, ⟨⟨true,50513844⟩,⟨true,50353674⟩⟩,
        ⟨⟨false,5344481⟩,⟨false,5364898⟩⟩, ⟨⟨true,575802⟩,⟨true,572775⟩⟩,
        ⟨⟨false,61904⟩,⟨false,62807⟩⟩, ⟨⟨true,7135⟩,⟨true,6470⟩⟩,
        ⟨⟨false,510⟩,⟨false,1143⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6405146337069⟩,⟨false,6406750604957⟩⟩,
        ⟨⟨true,506672379179⟩,⟨true,506165695243⟩⟩,
        ⟨⟨false,48515767701⟩,⟨false,48589711957⟩⟩, ⟨⟨true,4758840870⟩,⟨true,4748957576⟩⟩,
        ⟨⟨false,486911003⟩,⟨false,488183024⟩⟩, ⟨⟨true,50802167⟩,⟨true,50641346⟩⟩,
        ⟨⟨false,5375678⟩,⟨false,5396194⟩⟩, ⟨⟨true,579225⟩,⟨true,576184⟩⟩,
        ⟨⟨false,62277⟩,⟨false,63185⟩⟩, ⟨⟨true,7174⟩,⟨true,6512⟩⟩,
        ⟨⟨false,516⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,222⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6420452807915⟩,⟨false,6422061331064⟩⟩, [
        ⟨⟨false,6396176457387⟩,⟨false,6397803633245⟩⟩,
        ⟨⟨true,503051852960⟩,⟨true,502543824955⟩⟩,
        ⟨⟨false,48375451434⟩,⟨false,48449430894⟩⟩, ⟨⟨true,4725072196⟩,⟨true,4715198152⟩⟩,
        ⟨⟨false,484927849⟩,⟨false,486197357⟩⟩, ⟨⟨true,50455866⟩,⟨true,50295448⟩⟩,
        ⟨⟨false,5349277⟩,⟨false,5369763⟩⟩, ⟨⟨true,575425⟩,⟨true,572348⟩⟩,
        ⟨⟨false,61914⟩,⟨false,62865⟩⟩, ⟨⟨true,7151⟩,⟨true,6438⟩⟩,
        ⟨⟨false,494⟩,⟨false,1175⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6420452807915⟩,⟨false,6422061331064⟩⟩,
        ⟨⟨true,505418106504⟩,⟨true,504910322317⟩⟩,
        ⟨⟨false,48618841760⟩,⟨false,48692945309⟩⟩, ⟨⟨true,4750345850⟩,⟨true,4740443870⟩⟩,
        ⟨⟨false,487613145⟩,⟨false,488887182⟩⟩, ⟨⟨true,50743987⟩,⟨true,50582919⟩⟩,
        ⟨⟨false,5380492⟩,⟨false,5401075⟩⟩, ⟨⟨true,578847⟩,⟨true,575755⟩⟩,
        ⟨⟨false,62287⟩,⟨false,63243⟩⟩, ⟨⟨true,7190⟩,⟨true,6480⟩⟩,
        ⟨⟨false,500⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,254⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6430438090392⟩,⟨false,6432049826369⟩⟩, [
        ⟨⟨false,6406114396443⟩,⟨false,6407744824953⟩⟩,
        ⟨⟨true,502084493513⟩,⟨true,501575660884⟩⟩,
        ⟨⟨false,48469806889⟩,⟨false,48543916580⟩⟩, ⟨⟨true,4715849857⟩,⟨true,4705957905⟩⟩,
        ⟨⟨false,485831107⟩,⟨false,487102874⟩⟩, ⟨⟨true,50367237⟩,⟨true,50206506⟩⟩,
        ⟨⟨false,5357971⟩,⟨false,5378537⟩⟩, ⟨⟨true,574592⟩,⟨true,571462⟩⟩,
        ⟨⟨false,61975⟩,⟨false,62974⟩⟩, ⟨⟨true,7167⟩,⟨true,6406⟩⟩,
        ⟨⟨false,478⟩,⟨false,1207⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6430438090392⟩,⟨false,6432049826369⟩⟩,
        ⟨⟨true,504446119590⟩,⟨true,503937532194⟩⟩,
        ⟨⟨false,48713650439⟩,⟨false,48787884347⟩⟩, ⟨⟨true,4741079025⟩,⟨true,4731159106⟩⟩,
        ⟨⟨false,488520779⟩,⟨false,489797082⟩⟩, ⟨⟨true,50654927⟩,⟨true,50493546⟩⟩,
        ⟨⟨false,5389228⟩,⟨false,5409891⟩⟩, ⟨⟨true,578008⟩,⟨true,574861⟩⟩,
        ⟨⟨false,62348⟩,⟨false,63352⟩⟩, ⟨⟨true,7206⟩,⟨true,6448⟩⟩,
        ⟨⟨false,484⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,286⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6436898000825⟩,⟨false,6438512099978⟩⟩, [
        ⟨⟨false,6412533236927⟩,⟨false,6414166055041⟩⟩,
        ⟨⟨true,501360446081⟩,⟨true,500851028406⟩⟩,
        ⟨⟨false,48551605490⟩,⟨false,48625818807⟩⟩, ⟨⟨true,4706594523⟩,⟨true,4696686298⟩⟩,
        ⟨⟨false,486879943⟩,⟨false,488154092⟩⟩, ⟨⟨true,50248213⟩,⟨true,50087116⟩⟩,
        ⟨⟨false,5371478⟩,⟨false,5392135⟩⟩, ⟨⟨true,573074⟩,⟨true,569892⟩⟩,
        ⟨⟨false,62126⟩,⟨false,63176⟩⟩, ⟨⟨true,7171⟩,⟨true,6362⟩⟩,
        ⟨⟨false,462⟩,⟨false,1239⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6436898000825⟩,⟨false,6438512099978⟩⟩,
        ⟨⟨true,503717425064⟩,⟨true,503208253480⟩⟩,
        ⟨⟨false,48795975664⟩,⟨false,48870313371⟩⟩, ⟨⟨true,4731763921⟩,⟨true,4721827676⟩⟩,
        ⟨⟨false,489576409⟩,⟨false,490855104⟩⟩, ⟨⟨true,50535130⟩,⟨true,50373381⟩⟩,
        ⟨⟨false,5402826⟩,⟨false,5423578⟩⟩, ⟨⟨true,576482⟩,⟨true,573279⟩⟩,
        ⟨⟨false,62502⟩,⟨false,63554⟩⟩, ⟨⟨true,7210⟩,⟨true,6404⟩⟩,
        ⟨⟨false,468⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,318⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5057413393017⟩,⟨false,5063503256005⟩⟩, [
        ⟨⟨false,5027817063968⟩,⟨false,5033912041070⟩⟩,
        ⟨⟨true,545045634028⟩,⟨true,543965016252⟩⟩,
        ⟨⟨false,58931595901⟩,⟨false,59094923406⟩⟩, ⟨⟨true,6415814365⟩,⟨true,6393009635⟩⟩,
        ⟨⟨false,694441680⟩,⟨false,697478945⟩⟩, ⟨⟨true,75924296⟩,⟨true,75532164⟩⟩,
        ⟨⟨false,8225931⟩,⟨false,8275482⟩⟩, ⟨⟨true,903164⟩,⟨true,896974⟩⟩,
        ⟨⟨false,97913⟩,⟨false,98709⟩⟩, ⟨⟨true,10818⟩,⟨true,10683⟩⟩,
        ⟨⟨false,1146⟩,⟨false,1210⟩⟩, ⟨⟨true,153⟩,⟨true,102⟩⟩], [
        ⟨⟨false,5057413393017⟩,⟨false,5063503256005⟩⟩,
        ⟨⟨true,548258317552⟩,⟨true,547175705453⟩⟩,
        ⟨⟨false,59280360165⟩,⟨false,59444184892⟩⟩, ⟨⟨true,6453833620⟩,⟨true,6430943888⟩⟩,
        ⟨⟨false,698572997⟩,⟨false,701622932⟩⟩, ⟨⟨true,76376554⟩,⟨true,75982663⟩⟩,
        ⟨⟨false,8275112⟩,⟨false,8324901⟩⟩, ⟨⟨true,908567⟩,⟨true,902353⟩⟩,
        ⟨⟨false,98503⟩,⟨false,99301⟩⟩, ⟨⟨true,10883⟩,⟨true,10747⟩⟩,
        ⟨⟨false,1152⟩,⟨false,1217⟩⟩, ⟨⟨true,158⟩,⟨true,103⟩⟩, ⟨⟨true,12⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8274972795200⟩,⟨false,8284458386759⟩⟩, [
        ⟨⟨false,8231063616401⟩,⟨false,8240560461901⟩⟩,
        ⟨⟨true,847581204765⟩,⟨true,845925260683⟩⟩,
        ⟨⟨false,87447635446⟩,⟨false,87689735180⟩⟩, ⟨⟨true,9123350312⟩,⟨true,9090743597⟩⟩,
        ⟨⟨false,950105009⟩,⟨false,954297525⟩⟩, ⟨⟨true,100326652⟩,⟨true,99802988⟩⟩,
        ⟨⟨false,10533908⟩,⟨false,10598104⟩⟩, ⟨⟨true,1124615⟩,⟨true,1116795⟩⟩,
        ⟨⟨false,118871⟩,⟨false,119872⟩⟩, ⟨⟨true,12866⟩,⟨true,12662⟩⟩,
        ⟨⟨false,1310⟩,⟨false,1429⟩⟩, ⟨⟨true,197⟩,⟨true,95⟩⟩], [
        ⟨⟨false,8274972795200⟩,⟨false,8284458386759⟩⟩,
        ⟨⟨true,852148548766⟩,⟨true,850490013841⟩⟩,
        ⟨⟨false,87924724838⟩,⟨false,88167491665⟩⟩, ⟨⟨true,9173578977⟩,⟨true,9140860206⟩⟩,
        ⟨⟨false,955394795⟩,⟨false,959603607⟩⟩, ⟨⟨true,100889704⟩,⟨true,100363829⟩⟩,
        ⟨⟨false,10593613⟩,⟨false,10658108⟩⟩, ⟨⟨true,1131030⟩,⟨true,1123179⟩⟩,
        ⟨⟨false,119555⟩,⟨false,120560⟩⟩, ⟨⟨true,12938⟩,⟨true,12736⟩⟩,
        ⟨⟨false,1318⟩,⟨false,1437⟩⟩, ⟨⟨true,202⟩,⟨true,96⟩⟩, ⟨⟨true,28⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10305005362866⟩,⟨false,10316331523976⟩⟩, [
        ⟨⟨false,10254539937050⟩,⟨false,10265882109068⟩⟩,
        ⟨⟨true,1010290778992⟩,⟨true,1008334266639⟩⟩,
        ⟨⟨false,100515652996⟩,⟨false,100794446664⟩⟩,
        ⟨⟨true,10181434000⟩,⟨true,10144838695⟩⟩, ⟨⟨false,1035336562⟩,⟨false,1039936409⟩⟩,
        ⟨⟨true,107274635⟩,⟨true,106710926⟩⟩, ⟨⟨false,11095070⟩,⟨false,11163132⟩⟩,
        ⟨⟨true,1170684⟩,⟨true,1162467⟩⟩, ⟨⟨false,122576⟩,⟨false,123657⟩⟩,
        ⟨⟨true,13198⟩,⟨true,12942⟩⟩, ⟨⟨false,1310⟩,⟨false,1478⟩⟩, ⟨⟨true,229⟩,⟨true,79⟩⟩], [
        ⟨⟨false,10305005362866⟩,⟨false,10316331523976⟩⟩,
        ⟨⟨true,1015387099865⟩,⟨true,1013427864610⟩⟩,
        ⟨⟨false,101035503783⟩,⟨false,101315017709⟩⟩,
        ⟨⟨true,10235136281⟩,⟨true,10198421104⟩⟩, ⟨⟨false,1040907897⟩,⟨false,1045524970⟩⟩,
        ⟨⟨true,107860714⟩,⟨true,107294689⟩⟩, ⟨⟨false,11156646⟩,⟨false,11225016⟩⟩,
        ⟨⟨true,1177252⟩,⟨true,1169008⟩⟩, ⟨⟨false,123273⟩,⟨false,124357⟩⟩,
        ⟨⟨true,13273⟩,⟨true,13016⟩⟩, ⟨⟨false,1318⟩,⟨false,1486⟩⟩, ⟨⟨true,234⟩,⟨true,80⟩⟩,
        ⟨⟨true,44⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11575163365188⟩,⟨false,11587452348783⟩⟩, [
        ⟨⟨false,11521903657556⟩,⟨false,11534211708215⟩⟩,
        ⟨⟨true,1094316240602⟩,⟨true,1092205182734⟩⟩,
        ⟨⟨false,106086715554⟩,⟨false,106381940774⟩⟩,
        ⟨⟨true,10554354518⟩,⟨true,10516242819⟩⟩, ⟨⟨false,1060184876⟩,⟨false,1064915034⟩⟩,
        ⟨⟨true,108953561⟩,⟨true,108379096⟩⟩, ⟨⟨false,11207420⟩,⟨false,11276375⟩⟩,
        ⟨⟨true,1178364⟩,⟨true,1170038⟩⟩, ⟨⟨false,123067⟩,⟨false,124201⟩⟩,
        ⟨⟨true,13258⟩,⟨true,12952⟩⟩, ⟨⟨false,1294⟩,⟨false,1510⟩⟩, ⟨⟨true,261⟩,⟨true,63⟩⟩], [
        ⟨⟨false,11575163365188⟩,⟨false,11587452348783⟩⟩,
        ⟨⟨true,1099598855476⟩,⟨true,1097485067090⟩⟩,
        ⟨⟨false,106619029665⟩,⟨false,106914990115⟩⟩,
        ⟨⟨true,10608895522⟩,⟨true,10570661955⟩⟩, ⟨⟨false,1065812572⟩,⟨false,1070560161⟩⟩,
        ⟨⟨true,109543471⟩,⟨true,108966668⟩⟩, ⟨⟨false,11269254⟩,⟨false,11338519⟩⟩,
        ⟨⟨true,1184948⟩,⟨true,1176600⟩⟩, ⟨⟨false,123765⟩,⟨false,124901⟩⟩,
        ⟨⟨true,13333⟩,⟨true,13026⟩⟩, ⟨⟨false,1302⟩,⟨false,1518⟩⟩, ⟨⟨true,266⟩,⟨true,64⟩⟩,
        ⟨⟨true,60⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12363280559870⟩,⟨false,12376049873302⟩⟩, [
        ⟨⟨false,12308946419480⟩,⟨false,12321736494990⟩⟩,
        ⟨⟨true,1135330700892⟩,⟨true,1133141318592⟩⟩,
        ⟨⟨false,108228904266⟩,⟨false,108531100629⟩⟩,
        ⟨⟨true,10667640670⟩,⟨true,10629006233⟩⟩, ⟨⟨false,1066154412⟩,⟨false,1070920761⟩⟩,
        ⟨⟨true,109273707⟩,⟨true,108696818⟩⟩, ⟨⟨false,11224402⟩,⟨false,11293546⟩⟩,
        ⟨⟨true,1179312⟩,⟨true,1170928⟩⟩, ⟨⟨false,123091⟩,⟨false,124275⟩⟩,
        ⟨⟨true,13290⟩,⟨true,12936⟩⟩, ⟨⟨false,1278⟩,⟨false,1542⟩⟩, ⟨⟨true,293⟩,⟨true,47⟩⟩], [
        ⟨⟨false,12363280559870⟩,⟨false,12376049873302⟩⟩,
        ⟨⟨true,1140669862568⟩,⟨true,1138477760463⟩⟩,
        ⟨⟨false,108764212470⟩,⟨false,109067147762⟩⟩,
        ⟨⟨true,10722341473⟩,⟨true,10683584728⟩⟩, ⟨⟨false,1071790631⟩,⟨false,1076574453⟩⟩,
        ⟨⟨true,109864077⟩,⟨true,109284849⟩⟩, ⟨⟨false,11286261⟩,⟨false,11355714⟩⟩,
        ⟨⟨true,1185896⟩,⟨true,1177494⟩⟩, ⟨⟨false,123789⟩,⟨false,124975⟩⟩,
        ⟨⟨true,13365⟩,⟨true,13010⟩⟩, ⟨⟨false,1286⟩,⟨false,1550⟩⟩, ⟨⟨true,298⟩,⟨true,48⟩⟩,
        ⟨⟨true,76⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12848236369579⟩,⟨false,12861229230199⟩⟩, [
        ⟨⟨false,12793551340745⟩,⟨false,12806565769765⟩⟩,
        ⟨⟨true,1153672662034⟩,⟨true,1151443898589⟩⟩,
        ⟨⟨false,108928244244⟩,⟨false,109233173189⟩⟩,
        ⟨⟨true,10694813320⟩,⟨true,10656024027⟩⟩, ⟨⟨false,1067209007⟩,⟨false,1071983422⟩⟩,
        ⟨⟨true,109315681⟩,⟨true,108738364⟩⟩, ⟨⟨false,11226031⟩,⟨false,11295239⟩⟩,
        ⟨⟨true,1179403⟩,⟨true,1170968⟩⟩, ⟨⟨false,123075⟩,⟨false,124307⟩⟩,
        ⟨⟨true,13322⟩,⟨true,12920⟩⟩, ⟨⟨false,1262⟩,⟨false,1574⟩⟩, ⟨⟨true,325⟩,⟨true,31⟩⟩], [
        ⟨⟨false,12848236369579⟩,⟨false,12861229230199⟩⟩,
        ⟨⟨true,1159025373470⟩,⟨true,1156793896285⟩⟩,
        ⟨⟨false,109464081579⟩,⟨false,109769750228⟩⟩,
        ⟨⟨true,10749535046⟩,⟨true,10710623375⟩⟩, ⟨⟨false,1072846053⟩,⟨false,1077637950⟩⟩,
        ⟨⟨true,109906084⟩,⟨true,109326427⟩⟩, ⟨⟨false,11287890⟩,⟨false,11357408⟩⟩,
        ⟨⟨true,1185987⟩,⟨true,1177534⟩⟩, ⟨⟨false,123773⟩,⟨false,125007⟩⟩,
        ⟨⟨true,13397⟩,⟨true,12994⟩⟩, ⟨⟨false,1270⟩,⟨false,1582⟩⟩, ⟨⟨true,330⟩,⟨true,32⟩⟩,
        ⟨⟨true,92⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13144168308033⟩,⟨false,13157253656444⟩⟩, [
        ⟨⟨false,13089399083126⟩,⟨false,13102506305338⟩⟩,
        ⟨⟨true,1160628439019⟩,⟨true,1158379790905⟩⟩,
        ⟨⟨false,109095840241⟩,⟨false,109401697749⟩⟩,
        ⟨⟨true,10699007480⟩,⟨true,10660183483⟩⟩, ⟨⟨false,1067314632⟩,⟨false,1072090270⟩⟩,
        ⟨⟨true,109318476⟩,⟨true,108741079⟩⟩, ⟨⟨false,11226078⟩,⟨false,11295337⟩⟩,
        ⟨⟨true,1179435⟩,⟨true,1170952⟩⟩, ⟨⟨false,123059⟩,⟨false,124339⟩⟩,
        ⟨⟨true,13354⟩,⟨true,12904⟩⟩, ⟨⟨false,1246⟩,⟨false,1606⟩⟩, ⟨⟨true,357⟩,⟨true,15⟩⟩], [
        ⟨⟨false,13144168308033⟩,⟨false,13157253656444⟩⟩,
        ⟨⟨true,1165983238466⟩,⟨true,1163731878062⟩⟩,
        ⟨⟨false,109631730637⟩,⟨false,109938327976⟩⟩,
        ⟨⟨true,10753730588⟩,⟨true,10714784209⟩⟩, ⟨⟨false,1072951714⟩,⟨false,1077744832⟩⟩,
        ⟨⟨true,109908880⟩,⟨true,109329143⟩⟩, ⟨⟨false,11287937⟩,⟨false,11357506⟩⟩,
        ⟨⟨true,1186019⟩,⟨true,1177518⟩⟩, ⟨⟨false,123757⟩,⟨false,125039⟩⟩,
        ⟨⟨true,13429⟩,⟨true,12978⟩⟩, ⟨⟨false,1254⟩,⟨false,1614⟩⟩, ⟨⟨true,362⟩,⟨true,16⟩⟩,
        ⟨⟨true,108⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13323253558618⟩,⟨false,13336368306544⟩⟩, [
        ⟨⟨false,13268475403652⟩,⟨false,13281612088232⟩⟩,
        ⟨⟨true,1162257782980⟩,⟨true,1159998857802⟩⟩,
        ⟨⟨false,109113530957⟩,⟨false,109419600255⟩⟩,
        ⟨⟨true,10699224153⟩,⟨true,10660396328⟩⟩, ⟨⟨false,1067317320⟩,⟨false,1072093061⟩⟩,
        ⟨⟨true,109318539⟩,⟨true,108741094⟩⟩, ⟨⟨false,11226062⟩,⟨false,11295369⟩⟩,
        ⟨⟨true,1179467⟩,⟨true,1170936⟩⟩, ⟨⟨false,123043⟩,⟨false,124371⟩⟩,
        ⟨⟨true,13386⟩,⟨true,12888⟩⟩, ⟨⟨false,1230⟩,⟨false,1638⟩⟩, ⟨⟨true,389⟩,⟨false,1⟩⟩], [
        ⟨⟨false,13323253558618⟩,⟨false,13336368306544⟩⟩,
        ⟨⟨true,1167612689812⟩,⟨true,1165351052339⟩⟩,
        ⟨⟨false,109649422719⟩,⟨false,109956231855⟩⟩,
        ⟨⟨true,10753947280⟩,⟨true,10714997074⟩⟩, ⟨⟨false,1072954405⟩,⟨false,1077747623⟩⟩,
        ⟨⟨true,109908943⟩,⟨true,109329158⟩⟩, ⟨⟨false,11287921⟩,⟨false,11357538⟩⟩,
        ⟨⟨true,1186051⟩,⟨true,1177502⟩⟩, ⟨⟨false,123741⟩,⟨false,125071⟩⟩,
        ⟨⟨true,13461⟩,⟨true,12962⟩⟩, ⟨⟨false,1238⟩,⟨false,1646⟩⟩, ⟨⟨true,394⟩,⟨true,0⟩⟩,
        ⟨⟨true,124⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13430720756506⟩,⟨false,13443852146660⟩⟩, [
        ⟨⟨false,13375940083474⟩,⟨false,13389093436345⟩⟩,
        ⟨⟨true,1161678875484⟩,⟨true,1159413975166⟩⟩,
        ⟨⟨false,109118504845⟩,⟨false,109424646299⟩⟩,
        ⟨⟨true,10699176005⟩,⟨true,10660347151⟩⟩, ⟨⟨false,1067317802⟩,⟨false,1072093601⟩⟩,
        ⟨⟨true,109318554⟩,⟨true,108741061⟩⟩, ⟨⟨false,11226046⟩,⟨false,11295401⟩⟩,
        ⟨⟨true,1179484⟩,⟨true,1170905⟩⟩, ⟨⟨false,123027⟩,⟨false,124403⟩⟩,
        ⟨⟨true,13403⟩,⟨true,12857⟩⟩, ⟨⟨false,1214⟩,⟨false,1670⟩⟩, ⟨⟨true,406⟩,⟨false,32⟩⟩], [
        ⟨⟨false,13430720756506⟩,⟨false,13443852146660⟩⟩,
        ⟨⟨true,1167033757874⟩,⟨true,1164766145486⟩⟩,
        ⟨⟨false,109654396858⟩,⟨false,109961278154⟩⟩,
        ⟨⟨true,10753899128⟩,⟨true,10714947895⟩⟩, ⟨⟨false,1072954887⟩,⟨false,1077748163⟩⟩,
        ⟨⟨true,109908958⟩,⟨true,109329125⟩⟩, ⟨⟨false,11287905⟩,⟨false,11357570⟩⟩,
        ⟨⟨true,1186068⟩,⟨true,1177471⟩⟩, ⟨⟨false,123725⟩,⟨false,125103⟩⟩,
        ⟨⟨true,13478⟩,⟨true,12931⟩⟩, ⟨⟨false,1222⟩,⟨false,1678⟩⟩, ⟨⟨true,411⟩,⟨false,31⟩⟩,
        ⟨⟨true,140⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13494669788986⟩,⟨false,13507821199445⟩⟩, [
        ⟨⟨false,13439875763065⟩,⟨false,13453049204188⟩⟩,
        ⟨⟨true,1160403500962⟩,⟨true,1158134593646⟩⟩,
        ⟨⟨false,109145064817⟩,⟨false,109451355539⟩⟩,
        ⟨⟨true,10698600846⟩,⟨true,10659767175⟩⟩, ⟨⟨false,1067330677⟩,⟨false,1072106655⟩⟩,
        ⟨⟨true,109318279⟩,⟨true,108740734⟩⟩, ⟨⟨false,11226032⟩,⟨false,11295435⟩⟩,
        ⟨⟨true,1179500⟩,⟨true,1170873⟩⟩, ⟨⟨false,123011⟩,⟨false,124435⟩⟩,
        ⟨⟨true,13419⟩,⟨true,12825⟩⟩, ⟨⟨false,1198⟩,⟨false,1702⟩⟩, ⟨⟨true,422⟩,⟨false,64⟩⟩], [
        ⟨⟨false,13494669788986⟩,⟨false,13507821199445⟩⟩,
        ⟨⟨true,1165758094144⟩,⟨true,1163486475533⟩⟩,
        ⟨⟨false,109680963313⟩,⟨false,109987993873⟩⟩,
        ⟨⟨true,10753323816⟩,⟨true,10714367769⟩⟩, ⟨⟨false,1072967763⟩,⟨false,1077761219⟩⟩,
        ⟨⟨true,109908683⟩,⟨true,109328798⟩⟩, ⟨⟨false,11287891⟩,⟨false,11357604⟩⟩,
        ⟨⟨true,1186084⟩,⟨true,1177439⟩⟩, ⟨⟨false,123709⟩,⟨false,125135⟩⟩,
        ⟨⟨true,13494⟩,⟨true,12899⟩⟩, ⟨⟨false,1206⟩,⟨false,1710⟩⟩, ⟨⟨true,427⟩,⟨false,63⟩⟩,
        ⟨⟨true,156⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13532406964148⟩,⟨false,13545576326610⟩⟩, [
        ⟨⟨false,13477589962648⟩,⟨false,13490781425614⟩⟩,
        ⟨⟨true,1159099105241⟩,⟨true,1156827393905⟩⟩,
        ⟨⟨false,109190843301⟩,⟨false,109497310222⟩⟩,
        ⟨⟨true,10696970973⟩,⟨true,10658128409⟩⟩, ⟨⟨false,1067389490⟩,⟨false,1072165927⟩⟩,
        ⟨⟨true,109316151⟩,⟨true,108738541⟩⟩, ⟨⟨false,11226088⟩,⟨false,11295540⟩⟩,
        ⟨⟨true,1179516⟩,⟨true,1170841⟩⟩, ⟨⟨false,122995⟩,⟨false,124467⟩⟩,
        ⟨⟨true,13435⟩,⟨true,12793⟩⟩, ⟨⟨false,1182⟩,⟨false,1734⟩⟩, ⟨⟨true,438⟩,⟨false,96⟩⟩], [
        ⟨⟨false,13532406964148⟩,⟨false,13545576326610⟩⟩,
        ⟨⟨true,1164452880478⟩,⟨true,1162178458883⟩⟩,
        ⟨⟨false,109726771326⟩,⟨false,110033978091⟩⟩,
        ⟨⟨true,10751692863⟩,⟨true,10712727918⟩⟩, ⟨⟨false,1073026616⟩,⟨false,1077820531⟩⟩,
        ⟨⟨true,109906555⟩,⟨true,109326604⟩⟩, ⟨⟨false,11287947⟩,⟨false,11357709⟩⟩,
        ⟨⟨true,1186100⟩,⟨true,1177407⟩⟩, ⟨⟨false,123693⟩,⟨false,125167⟩⟩,
        ⟨⟨true,13510⟩,⟨true,12867⟩⟩, ⟨⟨false,1190⟩,⟨false,1742⟩⟩, ⟨⟨true,443⟩,⟨false,95⟩⟩,
        ⟨⟨true,172⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13554491188602⟩,⟨false,13567674746706⟩⟩, [
        ⟨⟨false,13499647098016⟩,⟨false,13512852811554⟩⟩,
        ⟨⟨true,1158011643210⟩,⟨true,1155737927377⟩⟩,
        ⟨⟨false,109244847214⟩,⟨false,109551484585⟩⟩,
        ⟨⟨true,10694269497⟩,⟨true,10655415004⟩⟩, ⟨⟨false,1067525583⟩,⟨false,1072302823⟩⟩,
        ⟨⟨true,109309270⟩,⟨true,108731562⟩⟩, ⟨⟨false,11226417⟩,⟨false,11295919⟩⟩,
        ⟨⟨true,1179522⟩,⟨true,1170799⟩⟩, ⟨⟨false,122979⟩,⟨false,124499⟩⟩,
        ⟨⟨true,13451⟩,⟨true,12761⟩⟩, ⟨⟨false,1166⟩,⟨false,1766⟩⟩, ⟨⟨true,454⟩,⟨false,128⟩⟩], [
        ⟨⟨false,13554491188602⟩,⟨false,13567674746706⟩⟩,
        ⟨⟨true,1163364063407⟩,⟨true,1161087638226⟩⟩,
        ⟨⟨false,109780843516⟩,⟨false,110088220764⟩⟩,
        ⟨⟨true,10748987921⟩,⟨true,10710011040⟩⟩, ⟨⟨false,1073162884⟩,⟨false,1077957606⟩⟩,
        ⟨⟨true,109899664⟩,⟨true,109319618⟩⟩, ⟨⟨false,11288276⟩,⟨false,11358089⟩⟩,
        ⟨⟨true,1186106⟩,⟨true,1177365⟩⟩, ⟨⟨false,123677⟩,⟨false,125199⟩⟩,
        ⟨⟨true,13526⟩,⟨true,12835⟩⟩, ⟨⟨false,1174⟩,⟨false,1774⟩⟩, ⟨⟨true,459⟩,⟨false,127⟩⟩,
        ⟨⟨true,188⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13567307772100⟩,⟨false,13580501767029⟩⟩, [
        ⟨⟨false,13512437213475⟩,⟨false,13525653400366⟩⟩,
        ⟨⟨true,1157191879770⟩,⟨true,1154916704210⟩⟩,
        ⟨⟨false,109297616250⟩,⟨false,109604403613⟩⟩,
        ⟨⟨true,10690857821⟩,⟨true,10651990019⟩⟩, ⟨⟨false,1067747108⟩,⟨false,1072525471⟩⟩,
        ⟨⟨true,109294848⟩,⟨true,108717003⟩⟩, ⟨⟨false,11227341⟩,⟨false,11296897⟩⟩,
        ⟨⟨true,1179484⟩,⟨true,1170712⟩⟩, ⟨⟨false,122963⟩,⟨false,124531⟩⟩,
        ⟨⟨true,13467⟩,⟨true,12729⟩⟩, ⟨⟨false,1150⟩,⟨false,1798⟩⟩, ⟨⟨true,470⟩,⟨false,160⟩⟩], [
        ⟨⟨false,13567307772100⟩,⟨false,13580501767029⟩⟩,
        ⟨⟨true,1162542588689⟩,⟨true,1160264704387⟩⟩,
        ⟨⟨false,109833723668⟩,⟨false,110141250994⟩⟩,
        ⟨⟨true,10745568997⟩,⟨true,10706578795⟩⟩, ⟨⟨false,1073384880⟩,⟨false,1078180727⟩⟩,
        ⟨⟨true,109885209⟩,⟨true,109305032⟩⟩, ⟨⟨false,11289201⟩,⟨false,11359068⟩⟩,
        ⟨⟨true,1186068⟩,⟨true,1177278⟩⟩, ⟨⟨false,123661⟩,⟨false,125231⟩⟩,
        ⟨⟨true,13542⟩,⟨true,12803⟩⟩, ⟨⟨false,1158⟩,⟨false,1806⟩⟩, ⟨⟨true,475⟩,⟨false,159⟩⟩,
        ⟨⟨true,204⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13574684091998⟩,⟨false,13587885391643⟩⟩, [
        ⟨⟨false,13519790466527⟩,⟨false,13533013978883⟩⟩,
        ⟨⟨true,1156611265786⟩,⟨true,1154335030270⟩⟩,
        ⟨⟨false,109343594060⟩,⟨false,109650505857⟩⟩,
        ⟨⟨true,10687206367⟩,⟨true,10648325307⟩⟩, ⟨⟨false,1068037936⟩,⟨false,1072817642⟩⟩,
        ⟨⟨true,109271639⟩,⟨true,108693620⟩⟩, ⟨⟨false,11229177⟩,⟨false,11298793⟩⟩,
        ⟨⟨true,1179358⟩,⟨true,1170538⟩⟩, ⟨⟨false,122949⟩,⟨false,124566⟩⟩,
        ⟨⟨true,13483⟩,⟨true,12697⟩⟩, ⟨⟨false,1134⟩,⟨false,1830⟩⟩, ⟨⟨true,486⟩,⟨false,192⟩⟩], [
        ⟨⟨false,13574684091998⟩,⟨false,13587885391643⟩⟩,
        ⟨⟨true,1161960142723⟩,⟨true,1159681198518⟩⟩,
        ⟨⟨false,109879847393⟩,⟨false,110187499289⟩⟩,
        ⟨⟨true,10741905886⟩,⟨true,10702902404⟩⟩, ⟨⟨false,1073676640⟩,⟨false,1078473834⟩⟩,
        ⟨⟨true,109861925⟩,⟨true,109281576⟩⟩, ⟨⟨false,11291046⟩,⟨false,11360969⟩⟩,
        ⟨⟨true,1185942⟩,⟨true,1177104⟩⟩, ⟨⟨false,123648⟩,⟨false,125266⟩⟩,
        ⟨⟨true,13558⟩,⟨true,12771⟩⟩, ⟨⟨false,1142⟩,⟨false,1838⟩⟩, ⟨⟨true,491⟩,⟨false,191⟩⟩,
        ⟨⟨true,220⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13578894115950⟩,⟨false,13592100344315⟩⟩, [
        ⟨⟨false,13523981902174⟩,⟨false,13537210352795⟩⟩,
        ⟨⟨true,1156217682747⟩,⟨true,1153940691719⟩⟩,
        ⟨⟨false,109380628734⟩,⟨false,109687639790⟩⟩,
        ⟨⟨true,10683714390⟩,⟨true,10644821079⟩⟩, ⟨⟨false,1068367869⟩,⟨false,1073149027⟩⟩,
        ⟨⟨true,109240421⟩,⟨true,108662197⟩⟩, ⟨⟨false,11232117⟩,⟨false,11301798⟩⟩,
        ⟨⟨true,1179100⟩,⟨true,1170230⟩⟩, ⟨⟨false,122953⟩,⟨false,124618⟩⟩,
        ⟨⟨true,13499⟩,⟨true,12665⟩⟩, ⟨⟨false,1118⟩,⟨false,1862⟩⟩, ⟨⟨true,502⟩,⟨false,224⟩⟩], [
        ⟨⟨false,13578894115950⟩,⟨false,13592100344315⟩⟩,
        ⟨⟨true,1161564806940⟩,⟨true,1159285106772⟩⟩,
        ⟨⟨false,109917047680⟩,⟨false,110224799014⟩⟩,
        ⟨⟨true,10738398227⟩,⟨true,10699382464⟩⟩, ⟨⟨false,1074008061⟩,⟨false,1078806714⟩⟩,
        ⟨⟨true,109830566⟩,⟨true,109250011⟩⟩, ⟨⟨false,11293999⟩,⟨false,11363986⟩⟩,
        ⟨⟨true,1185682⟩,⟨true,1176795⟩⟩, ⟨⟨false,123652⟩,⟨false,125318⟩⟩,
        ⟨⟨true,13574⟩,⟨true,12739⟩⟩, ⟨⟨false,1126⟩,⟨false,1870⟩⟩, ⟨⟨true,507⟩,⟨false,223⟩⟩,
        ⟨⟨true,236⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13581277021014⟩,⟨false,13594486479600⟩⟩, [
        ⟨⟨false,13526350672263⟩,⟨false,13539582355643⟩⟩,
        ⟨⟨true,1155959682127⟩,⟨true,1153682163928⟩⟩,
        ⟨⟨false,109408773213⟩,⟨false,109715861249⟩⟩,
        ⟨⟨true,10680639456⟩,⟨true,10641735472⟩⟩, ⟨⟨false,1068704333⟩,⟨false,1073486941⟩⟩,
        ⟨⟨true,109203566⟩,⟨true,108625114⟩⟩, ⟨⟨false,11236141⟩,⟨false,11305892⟩⟩,
        ⟨⟨true,1178679⟩,⟨true,1169759⟩⟩, ⟨⟨false,122977⟩,⟨false,124691⟩⟩,
        ⟨⟨true,13515⟩,⟨true,12633⟩⟩, ⟨⟨false,1102⟩,⟨false,1894⟩⟩, ⟨⟨true,518⟩,⟨false,256⟩⟩], [
        ⟨⟨false,13581277021014⟩,⟨false,13594486479600⟩⟩,
        ⟨⟨true,1161305261958⟩,⟨true,1159025033820⟩⟩,
        ⟨⟨false,109945361156⟩,⟨false,110253189678⟩⟩,
        ⟨⟨true,10735304771⟩,⟨true,10696278299⟩⟩, ⟨⟨false,1074346557⟩,⟨false,1079146666⟩⟩,
        ⟨⟨true,109793488⟩,⟨true,109212704⟩⟩, ⟨⟨false,11298048⟩,⟨false,11368106⟩⟩,
        ⟨⟨true,1185259⟩,⟨true,1176320⟩⟩, ⟨⟨false,123677⟩,⟨false,125391⟩⟩,
        ⟨⟨true,13590⟩,⟨true,12707⟩⟩, ⟨⟨false,1110⟩,⟨false,1902⟩⟩, ⟨⟨true,523⟩,⟨false,255⟩⟩,
        ⟨⟨true,252⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,755914244096⟩,⟨false,765731312201⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,755914244096⟩,⟨false,765731312201⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z94B1
