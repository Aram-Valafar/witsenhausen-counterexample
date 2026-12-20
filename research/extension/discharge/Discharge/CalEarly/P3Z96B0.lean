import Discharge.CalEarly.P3Z96D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z96B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z96D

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

private def midA : Iv := ⟨⟨false,22725664262225⟩,⟨false,22727703708626⟩⟩
private def halfA : Iv := ⟨⟨false,4016360353060⟩,⟨false,4016423742231⟩⟩
private def midB : Iv := ⟨⟨false,30757039921851⟩,⟨false,30758091339636⟩⟩
private def halfB : Iv := ⟨⟨false,4013963888780⟩,⟨false,4015015306565⟩⟩
private def midDiff : Iv := ⟨⟨true,8031375659628⟩,⟨true,8030387631008⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141760183968⟩,⟨true,4141702153804⟩⟩,
    ⟨⟨false,132066522812⟩,⟨false,132067451969⟩⟩, ⟨⟨false,1181564912⟩,⟨false,1181655838⟩⟩,
    ⟨⟨true,13611537⟩,⟨true,13611401⟩⟩, ⟨⟨true,1049572⟩,⟨true,1049480⟩⟩,
    ⟨⟨false,10878⟩,⟨false,10883⟩⟩, ⟨⟨false,1367⟩,⟨false,1371⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141704796047⟩,⟨false,4141757577459⟩⟩,
    ⟨⟨false,127358279687⟩,⟨false,127394309391⟩⟩, ⟨⟨false,1373563316⟩,⟨false,1374236643⟩⟩,
    ⟨⟨true,10938696⟩,⟨true,10925795⟩⟩, ⟨⟨true,1157556⟩,⟨true,1156262⟩⟩,
    ⟨⟨false,3816⟩,⟨false,3840⟩⟩, ⟨⟨false,1659⟩,⟨false,1667⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1851299965682⟩,⟨false,1851910558423⟩⟩, [
        ⟨⟨false,1839675500022⟩,⟨false,1840292603259⟩⟩,
        ⟨⟨true,206415816954⟩,⟨true,206242343194⟩⟩,
        ⟨⟨false,23153224411⟩,⟨false,23184641348⟩⟩, ⟨⟨true,2607679396⟩,⟨true,2602778502⟩⟩,
        ⟨⟨false,292987532⟩,⟨false,293696383⟩⟩, ⟨⟨true,33122800⟩,⟨true,33024813⟩⟩,
        ⟨⟨false,3727366⟩,⟨false,3740531⟩⟩, ⟨⟨true,422984⟩,⟨true,421224⟩⟩,
        ⟨⟨false,47651⟩,⟨false,47905⟩⟩, ⟨⟨true,5451⟩,⟨true,5378⟩⟩,
        ⟨⟨false,587⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1851299965682⟩,⟨false,1851910558423⟩⟩,
        ⟨⟨true,207722551986⟩,⟨true,207549122201⟩⟩,
        ⟨⟨false,23300326059⟩,⟨false,23331816964⟩⟩, ⟨⟨true,2624277857⟩,⟨true,2619359567⟩⟩,
        ⟨⟨false,294858989⟩,⟨false,295570841⟩⟩, ⟨⟨true,33334755⟩,⟨true,33236316⟩⟩,
        ⟨⟨false,3751298⟩,⟨false,3764531⟩⟩, ⟨⟨true,425700⟩,⟨true,423936⟩⟩,
        ⟨⟨false,47958⟩,⟨false,48213⟩⟩, ⟨⟨true,5488⟩,⟨true,5414⟩⟩,
        ⟨⟨false,591⟩,⟨false,645⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3197093144938⟩,⟨false,3198096372490⟩⟩, [
        ⟨⟨false,3179057260968⟩,⟨false,3180071641346⟩⟩,
        ⟨⟨true,337233644897⟩,⟨true,336945535607⟩⟩,
        ⟨⟨false,35931235078⟩,⟨false,35981445091⟩⟩, ⟨⟨true,3861769295⟩,⟨true,3854268095⟩⟩,
        ⟨⟨false,415779020⟩,⟨false,416819221⟩⟩, ⟨⟨true,45232142⟩,⟨true,45093901⟩⟩,
        ⟨⟨false,4915674⟩,⟨false,4933601⟩⟩, ⟨⟨true,540746⟩,⟨true,538409⟩⟩,
        ⟨⟨false,59210⟩,⟨false,59568⟩⟩, ⟨⟨true,6628⟩,⟨true,6501⟩⟩,
        ⟨⟨false,676⟩,⟨false,780⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3197093144938⟩,⟨false,3198096372490⟩⟩,
        ⟨⟨true,339168251676⟩,⟨true,338880259259⟩⟩,
        ⟨⟨false,36139948782⟩,⟨false,36190263877⟩⟩, ⟨⟨true,3884430515⟩,⟨true,3876905017⟩⟩,
        ⟨⟨false,418246739⟩,⟨false,419291013⟩⟩, ⟨⟨true,45503046⟩,⟨true,45364216⟩⟩,
        ⟨⟨false,4945416⟩,⟨false,4963427⟩⟩, ⟨⟨true,544039⟩,⟨true,541696⟩⟩,
        ⟨⟨false,59573⟩,⟨false,59931⟩⟩, ⟨⟨true,6671⟩,⟨true,6539⟩⟩,
        ⟨⟨false,680⟩,⟨false,785⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4167291274093⟩,⟨false,4168540668256⟩⟩, [
        ⟨⟨false,4145907123087⟩,⟨false,4147170791242⟩⟩,
        ⟨⟨true,417549201553⟩,⟨true,417185666346⟩⟩,
        ⟨⟨false,42607500614⟩,⟨false,42668660183⟩⟩, ⟨⟨true,4419973154⟩,⟨true,4411158650⟩⟩,
        ⟨⟨false,462346437⟩,⟨false,463530780⟩⟩, ⟨⟨true,49150646⟩,⟨true,48997348⟩⟩,
        ⟨⟨false,5243639⟩,⟨false,5263115⟩⟩, ⟨⟨true,568534⟩,⟨true,566016⟩⟩,
        ⟨⟨false,61517⟩,⟨false,61939⟩⟩, ⟨⟨true,6852⟩,⟨true,6673⟩⟩,
        ⟨⟨false,669⟩,⟨false,821⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4167291274093⟩,⟨false,4168540668256⟩⟩,
        ⟨⟨true,419763041649⟩,⟨true,419399682473⟩⟩,
        ⟨⟨false,42839569037⟩,⟨false,42900845977⟩⟩, ⟨⟨true,4444594579⟩,⟨true,4435753268⟩⟩,
        ⟨⟨false,464978648⟩,⟨false,466167404⟩⟩, ⟨⟨true,49435444⟩,⟨true,49281514⟩⟩,
        ⟨⟨false,5274551⟩,⟨false,5294114⟩⟩, ⟨⟨true,571925⟩,⟨true,569402⟩⟩,
        ⟨⟨false,61889⟩,⟨false,62309⟩⟩, ⟨⟨true,6897⟩,⟨true,6712⟩⟩,
        ⟨⟨false,673⟩,⟨false,826⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4860913693813⟩,⟨false,4862312739660⟩⟩, [
        ⟨⟨false,4837903560123⟩,⟨false,4839318852113⟩⟩,
        ⟨⟨true,464881512925⟩,⟨true,464468431705⟩⟩,
        ⟨⟨false,45850543013⟩,⟨false,45917871311⟩⟩, ⟨⟨true,4643860093⟩,⟨true,4634424397⟩⟩,
        ⟨⟨false,477773157⟩,⟨false,479014425⟩⟩, ⟨⟨true,50225314⟩,⟨true,50067042⟩⟩,
        ⟨⟨false,5318050⟩,⟨false,5337979⟩⟩, ⟨⟨true,573786⟩,⟨true,571190⟩⟩,
        ⟨⟨false,61858⟩,⟨false,62331⟩⟩, ⟨⟨true,6901⟩,⟨true,6674⟩⟩,
        ⟨⟨false,653⟩,⟨false,853⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4860913693813⟩,⟨false,4862312739660⟩⟩,
        ⟨⟨true,467207256893⟩,⟨true,466794388398⟩⟩,
        ⟨⟨false,46090346104⟩,⟨false,46157796273⟩⟩, ⟨⟨true,4669018669⟩,⟨true,4659555346⟩⟩,
        ⟨⟨false,480442683⟩,⟨false,481688461⟩⟩, ⟨⟨true,50512723⟩,⟨true,50353813⟩⟩,
        ⟨⟨false,5349145⟩,⟨false,5369160⟩⟩, ⟨⟨true,577190⟩,⟨true,574588⟩⟩,
        ⟨⟨false,62230⟩,⟨false,62701⟩⟩, ⟨⟨true,6946⟩,⟨true,6713⟩⟩,
        ⟨⟨false,657⟩,⟨false,858⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5352688629694⟩,⟨false,5354175126184⟩⟩, [
        ⟨⟨false,5328966879296⟩,⟨false,5330470776400⟩⟩,
        ⟨⟨true,491232771801⟩,⟨true,490787127927⟩⟩,
        ⟨⟨false,47269912754⟩,⟨false,47340552471⟩⟩, ⟨⟨true,4721138536⟩,⟨true,4711435735⟩⟩,
        ⟨⟨false,481976049⟩,⟨false,483236865⟩⟩, ⟨⟨true,50457345⟩,⟨true,50297687⟩⟩,
        ⟨⟨false,5330762⟩,⟨false,5350814⟩⟩, ⟨⟨true,574520⟩,⟨true,571872⟩⟩,
        ⟨⟨false,61873⟩,⟨false,62394⟩⟩, ⟨⟨true,6933⟩,⟨true,6658⟩⟩,
        ⟨⟨false,637⟩,⟨false,885⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5352688629694⟩,⟨false,5354175126184⟩⟩,
        ⟨⟨true,493597107945⟩,⟨true,493151695113⟩⟩,
        ⟨⟨false,47511823025⟩,⟨false,47582586102⟩⟩, ⟨⟨true,4746412980⟩,⟨true,4736682327⟩⟩,
        ⟨⟨false,484651959⟩,⟨false,485917302⟩⟩, ⟨⟨true,50745110⟩,⟨true,50584811⟩⟩,
        ⟨⟨false,5361875⟩,⟨false,5382014⟩⟩, ⟨⟨true,577926⟩,⟨true,575270⟩⟩,
        ⟨⟨false,62245⟩,⟨false,62764⟩⟩, ⟨⟨true,6978⟩,⟨true,6697⟩⟩,
        ⟨⟨false,641⟩,⟨false,890⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5698460959869⟩,⟨false,5699995845965⟩⟩, [
        ⟨⟨false,5674475277779⟩,⟨false,5676028170932⟩⟩,
        ⟨⟨true,504657733071⟩,⟨true,504190615966⟩⟩,
        ⟨⟨false,47796136522⟩,⟨false,47868421958⟩⟩, ⟨⟨true,4742133137⟩,⟨true,4732331719⟩⟩,
        ⟨⟨false,482814712⟩,⟨false,484080905⟩⟩, ⟨⟨true,50491631⟩,⟨true,50331666⟩⟩,
        ⟨⟨false,5332129⟩,⟨false,5352241⟩⟩, ⟨⟨true,574603⟩,⟨true,571905⟩⟩,
        ⟨⟨false,61857⟩,⟨false,62426⟩⟩, ⟨⟨true,6965⟩,⟨true,6642⟩⟩,
        ⟨⟨false,621⟩,⟨false,917⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5698460959869⟩,⟨false,5699995845965⟩⟩,
        ⟨⟨true,507032542606⟩,⟨true,506565663547⟩⟩,
        ⟨⟨false,48038467428⟩,⟨false,48110876653⟩⟩, ⟨⟨true,4767424679⟩,⟨true,4757595363⟩⟩,
        ⟨⟨false,485491321⟩,⟨false,486762046⟩⟩, ⟨⟨true,50779427⟩,⟨true,50618822⟩⟩,
        ⟨⟨false,5363244⟩,⟨false,5383441⟩⟩, ⟨⟨true,578009⟩,⟨true,575303⟩⟩,
        ⟨⟨false,62229⟩,⟨false,62796⟩⟩, ⟨⟨true,7010⟩,⟨true,6681⟩⟩,
        ⟨⟨false,625⟩,⟨false,922⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5939559544165⟩,⟨false,5941119049665⟩⟩, [
        ⟨⟨false,5915502370017⟩,⟨false,5917080144647⟩⟩,
        ⟨⟨true,510438097471⟩,⟨true,509956730361⟩⟩,
        ⟨⟨false,47938482459⟩,⟨false,48011472913⟩⟩, ⟨⟨true,4745773977⟩,⟨true,4735945246⟩⟩,
        ⟨⟨false,482908669⟩,⟨false,484175863⟩⟩, ⟨⟨true,50494178⟩,⟨true,50334139⟩⟩,
        ⟨⟨false,5332172⟩,⟨false,5352333⟩⟩, ⟨⟨true,574635⟩,⟨true,571889⟩⟩,
        ⟨⟨false,61841⟩,⟨false,62458⟩⟩, ⟨⟨true,6997⟩,⟨true,6626⟩⟩,
        ⟨⟨false,605⟩,⟨false,949⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5939559544165⟩,⟨false,5941119049665⟩⟩,
        ⟨⟨true,512814720088⟩,⟨true,512333592653⟩⟩,
        ⟨⟨false,48180860554⟩,⟨false,48253974894⟩⟩, ⟨⟨true,4771066776⟩,⟨true,4761210144⟩⟩,
        ⟨⟨false,485585312⟩,⟨false,486857039⟩⟩, ⟨⟨true,50781974⟩,⟨true,50621297⟩⟩,
        ⟨⟨false,5363287⟩,⟨false,5383533⟩⟩, ⟨⟨true,578041⟩,⟨true,575287⟩⟩,
        ⟨⟨false,62213⟩,⟨false,62828⟩⟩, ⟨⟨true,7042⟩,⟨true,6665⟩⟩,
        ⟨⟨false,609⟩,⟨false,954⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6106276457269⟩,⟨false,6107846687256⟩⟩, [
        ⟨⟨false,6082210938145⟩,⟨false,6083799499322⟩⟩,
        ⟨⟨true,511945436901⟩,⟨true,511454528525⟩⟩,
        ⟨⟨false,47955011408⟩,⟨false,48028198477⟩⟩, ⟨⟨true,4745979495⟩,⟨true,4736147174⟩⟩,
        ⟨⟨false,482911265⟩,⟨false,484178559⟩⟩, ⟨⟨true,50494241⟩,⟨true,50334154⟩⟩,
        ⟨⟨false,5332156⟩,⟨false,5352365⟩⟩, ⟨⟨true,574667⟩,⟨true,571873⟩⟩,
        ⟨⟨false,61825⟩,⟨false,62490⟩⟩, ⟨⟨true,7029⟩,⟨true,6610⟩⟩,
        ⟨⟨false,589⟩,⟨false,981⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6106276457269⟩,⟨false,6107846687256⟩⟩,
        ⟨⟨true,514322161370⟩,⟨true,513831492690⟩⟩,
        ⟨⟨false,48197390821⟩,⟨false,48270701785⟩⟩, ⟨⟨true,4771272313⟩,⟨true,4761412087⟩⟩,
        ⟨⟨false,485587908⟩,⟨false,486859735⟩⟩, ⟨⟨true,50782037⟩,⟨true,50621312⟩⟩,
        ⟨⟨false,5363271⟩,⟨false,5383565⟩⟩, ⟨⟨true,578073⟩,⟨true,575271⟩⟩,
        ⟨⟨false,62197⟩,⟨false,62860⟩⟩, ⟨⟨true,7074⟩,⟨true,6649⟩⟩,
        ⟨⟨false,593⟩,⟨false,986⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6220600381260⟩,⟨false,6222177922850⟩⟩, [
        ⟨⟨false,6196531726312⟩,⟨false,6198127630260⟩⟩,
        ⟨⟨true,511263489138⟩,⟨true,510766110533⟩⟩,
        ⟨⟨false,47961208451⟩,⟨false,48034482078⟩⟩, ⟨⟨true,4745915930⟩,⟨true,4736082304⟩⟩,
        ⟨⟨false,482911946⟩,⟨false,484179299⟩⟩, ⟨⟨true,50494254⟩,⟨true,50334119⟩⟩,
        ⟨⟨false,5332140⟩,⟨false,5352397⟩⟩, ⟨⟨true,574684⟩,⟨true,571842⟩⟩,
        ⟨⟨false,61809⟩,⟨false,62522⟩⟩, ⟨⟨true,7046⟩,⟨true,6579⟩⟩,
        ⟨⟨false,573⟩,⟨false,1013⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6220600381260⟩,⟨false,6222177922850⟩⟩,
        ⟨⟨true,513640181346⟩,⟨true,513143042742⟩⟩,
        ⟨⟨false,48203588218⟩,⟨false,48276985743⟩⟩, ⟨⟨true,4771208745⟩,⟨true,4761347212⟩⟩,
        ⟨⟨false,485588589⟩,⟨false,486860475⟩⟩, ⟨⟨true,50782050⟩,⟨true,50621277⟩⟩,
        ⟨⟨false,5363255⟩,⟨false,5383597⟩⟩, ⟨⟨true,578090⟩,⟨true,575240⟩⟩,
        ⟨⟨false,62181⟩,⟨false,62892⟩⟩, ⟨⟨true,7091⟩,⟨true,6618⟩⟩,
        ⟨⟨false,577⟩,⟨false,1018⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6298344210131⟩,⟨false,6299930004592⟩⟩, [
        ⟨⟨false,6274257530096⟩,⟨false,6275861772632⟩⟩,
        ⟨⟨true,509628213799⟩,⟨true,509126385872⟩⟩,
        ⟨⟨false,47997078847⟩,⟨false,48070530947⟩⟩, ⟨⟨true,4745098972⟩,⟨true,4735259130⟩⟩,
        ⟨⟨false,482931164⟩,⟨false,484198739⟩⟩, ⟨⟨true,50493812⟩,⟨true,50333626⟩⟩,
        ⟨⟨false,5332130⟩,⟨false,5352435⟩⟩, ⟨⟨true,574700⟩,⟨true,571810⟩⟩,
        ⟨⟨false,61793⟩,⟨false,62554⟩⟩, ⟨⟨true,7062⟩,⟨true,6547⟩⟩,
        ⟨⟨false,557⟩,⟨false,1045⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6298344210131⟩,⟨false,6299930004592⟩⟩,
        ⟨⟨true,512004495354⟩,⟨true,511502908554⟩⟩,
        ⟨⟨false,48239468283⟩,⟨false,48313044277⟩⟩, ⟨⟨true,4770391552⟩,⟨true,4760523803⟩⟩,
        ⟨⟨false,485607813⟩,⟨false,486879922⟩⟩, ⟨⟨true,50781608⟩,⟨true,50620784⟩⟩,
        ⟨⟨false,5363245⟩,⟨false,5383635⟩⟩, ⟨⟨true,578106⟩,⟨true,575208⟩⟩,
        ⟨⟨false,62165⟩,⟨false,62924⟩⟩, ⟨⟨true,7107⟩,⟨true,6586⟩⟩,
        ⟨⟨false,561⟩,⟨false,1050⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6350773653367⟩,⟨false,6352367242302⟩⟩, [
        ⟨⟨false,6326652069925⟩,⟨false,6328264206273⟩⟩,
        ⟨⟨true,507732615062⟩,⟨true,507227692378⟩⟩,
        ⟨⟨false,48066655309⟩,⟨false,48140320443⟩⟩, ⟨⟨true,4742509203⟩,⟨true,4732657728⟩⟩,
        ⟨⟨false,483028837⟩,⟨false,484297041⟩⟩, ⟨⟨true,50490104⟩,⟨true,50329842⟩⟩,
        ⟨⟨false,5332251⟩,⟨false,5352604⟩⟩, ⟨⟨true,574716⟩,⟨true,571778⟩⟩,
        ⟨⟨false,61777⟩,⟨false,62586⟩⟩, ⟨⟨true,7078⟩,⟨true,6515⟩⟩,
        ⟨⟨false,541⟩,⟨false,1077⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6350773653367⟩,⟨false,6352367242302⟩⟩,
        ⟨⟨true,510107597448⟩,⟨true,509602917713⟩⟩,
        ⟨⟨false,48309093766⟩,⟨false,48382882781⟩⟩, ⟨⟨true,4767799911⟩,⟨true,4757920526⟩⟩,
        ⟨⟨false,485705560⟩,⟨false,486978296⟩⟩, ⟨⟨true,50777895⟩,⟨true,50616997⟩⟩,
        ⟨⟨false,5363366⟩,⟨false,5383804⟩⟩, ⟨⟨true,578122⟩,⟨true,575176⟩⟩,
        ⟨⟨false,62149⟩,⟨false,62956⟩⟩, ⟨⟨true,7123⟩,⟨true,6554⟩⟩,
        ⟨⟨false,545⟩,⟨false,1082⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6385837945981⟩,⟨false,6387438249345⟩⟩, [
        ⟨⟨false,6361669666954⟩,⟨false,6363288609365⟩⟩,
        ⟨⟨true,505933221182⟩,⟨true,505426124521⟩⟩,
        ⟨⟨false,48159785954⟩,⟨false,48233661131⟩⟩, ⟨⟨true,4737654354⟩,⟨true,4727787126⟩⟩,
        ⟨⟨false,483283681⟩,⟨false,484553004⟩⟩, ⟨⟨true,50476657⟩,⟨true,50316276⟩⟩,
        ⟨⟨false,5332945⟩,⟨false,5353349⟩⟩, ⟨⟨true,574701⟩,⟨true,571715⟩⟩,
        ⟨⟨false,61761⟩,⟨false,62618⟩⟩, ⟨⟨true,7094⟩,⟨true,6483⟩⟩,
        ⟨⟨false,525⟩,⟨false,1109⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6385837945981⟩,⟨false,6387438249345⟩⟩,
        ⟨⟨true,508305769456⟩,⟨true,507798917867⟩⟩,
        ⟨⟨false,48402352202⟩,⟨false,48476351263⟩⟩, ⟨⟨true,4762938308⟩,⟨true,4753043162⟩⟩,
        ⟨⟨false,485960762⟩,⟨false,487234621⟩⟩, ⟨⟨true,50764431⟩,⟨true,50603412⟩⟩,
        ⟨⟨false,5364061⟩,⟨false,5384551⟩⟩, ⟨⟨true,578107⟩,⟨true,575113⟩⟩,
        ⟨⟨false,62133⟩,⟨false,62988⟩⟩, ⟨⟨true,7139⟩,⟨true,6522⟩⟩,
        ⟨⟨false,529⟩,⟨false,1114⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6409093968162⟩,⟨false,6410699727956⟩⟩, [
        ⟨⟨false,6384873774535⟩,⟨false,6386498248407⟩⟩,
        ⟨⟨true,504386513815⟩,⟨true,503877878496⟩⟩,
        ⟨⟨false,48263328158⟩,⟨false,48337391681⟩⟩, ⟨⟨true,4730692764⟩,⟨true,4720807372⟩⟩,
        ⟨⟨false,483753735⟩,⟨false,485024677⟩⟩, ⟨⟨true,50444807⟩,⟨true,50284246⟩⟩,
        ⟨⟨false,5335091⟩,⟨false,5355556⟩⟩, ⟨⟨true,574578⟩,⟨true,571543⟩⟩,
        ⟨⟨false,61747⟩,⟨false,62652⟩⟩, ⟨⟨true,7110⟩,⟨true,6451⟩⟩,
        ⟨⟨false,509⟩,⟨false,1141⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6409093968162⟩,⟨false,6410699727956⟩⟩,
        ⟨⟨true,506755571741⟩,⟨true,506247183535⟩⟩,
        ⟨⟨false,48506130089⟩,⟨false,48580317537⟩⟩, ⟨⟨true,4755960737⟩,⟨true,4746047413⟩⟩,
        ⟨⟨false,486431902⟩,⟨false,487707385⟩⟩, ⟨⟨true,50732507⟩,⟨true,50571308⟩⟩,
        ⟨⟨false,5366210⟩,⟨false,5386762⟩⟩, ⟨⟨true,577984⟩,⟨true,574938⟩⟩,
        ⟨⟨false,62119⟩,⟨false,63022⟩⟩, ⟨⟨true,7155⟩,⟨true,6490⟩⟩,
        ⟨⟨false,513⟩,⟨false,1146⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6424390264838⟩,⟨false,6426000278104⟩⟩, [
        ⟨⟨false,6400118526103⟩,⟨false,6401747310069⟩⟩,
        ⟨⟨true,503136569050⟩,⟨true,502626828691⟩⟩,
        ⟨⟨false,48366106197⟩,⟨false,48440329485⟩⟩, ⟨⟨true,4722217249⟩,⟨true,4712313120⟩⟩,
        ⟨⟨false,484454667⟩,⟨false,485727629⟩⟩, ⟨⟨true,50386695⟩,⟨true,50225886⟩⟩,
        ⟨⟨false,5339902⟩,⟨false,5360434⟩⟩, ⟨⟨true,574200⟩,⟨true,571114⟩⟩,
        ⟨⟨false,61757⟩,⟨false,62710⟩⟩, ⟨⟨true,7126⟩,⟨true,6419⟩⟩,
        ⟨⟨false,493⟩,⟨false,1173⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6424390264838⟩,⟨false,6426000278104⟩⟩,
        ⟨⟨true,505501376290⟩,⟨true,504991884959⟩⟩,
        ⟨⟨false,48609259664⟩,⟨false,48683606958⟩⟩, ⟨⟨true,4747456066⟩,⟨true,4737523981⟩⟩,
        ⟨⟨false,487135261⟩,⟨false,488412767⟩⟩, ⟨⟨true,50674191⟩,⟨true,50512744⟩⟩,
        ⟨⟨false,5371040⟩,⟨false,5391658⟩⟩, ⟨⟨true,577603⟩,⟨true,574508⟩⟩,
        ⟨⟨false,62129⟩,⟨false,63080⟩⟩, ⟨⟨true,7171⟩,⟨true,6458⟩⟩,
        ⟨⟨false,497⟩,⟨false,1178⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6434367671578⟩,⟨false,6435980895887⟩⟩, [
        ⟨⟨false,6410048578316⟩,⟨false,6411680613333⟩⟩,
        ⟨⟨true,502169482187⟩,⟨true,501658935419⟩⟩,
        ⟨⟨false,48460483197⟩,⟨false,48534837120⟩⟩, ⟨⟨true,4712988115⟩,⟨true,4703066013⟩⟩,
        ⟨⟨false,485359047⟩,⟨false,486634279⟩⟩, ⟨⟨true,50297912⟩,⟨true,50136789⟩⟩,
        ⟨⟨false,5348617⟩,⟨false,5369226⟩⟩, ⟨⟨true,573364⟩,⟨true,570224⟩⟩,
        ⟨⟨false,61818⟩,⟨false,62819⟩⟩, ⟨⟨true,7142⟩,⟨true,6387⟩⟩,
        ⟨⟨false,477⟩,⟨false,1205⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6434367671578⟩,⟨false,6435980895887⟩⟩,
        ⟨⟨true,504529658518⟩,⟨true,504019362204⟩⟩,
        ⟨⟨false,48704090454⟩,⟨false,48778568512⟩⟩, ⟨⟨true,4738182372⟩,⟨true,4728232277⟩⟩,
        ⟨⟨false,488044027⟩,⟨false,489323809⟩⟩, ⟨⟨true,50584975⟩,⟨true,50423216⟩⟩,
        ⟨⟨false,5379798⟩,⟨false,5400495⟩⟩, ⟨⟨true,576761⟩,⟨true,573614⟩⟩,
        ⟨⟨false,62190⟩,⟨false,63189⟩⟩, ⟨⟨true,7187⟩,⟨true,6426⟩⟩,
        ⟨⟨false,481⟩,⟨false,1210⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6440821680601⟩,⟨false,6442437266454⟩⟩, [
        ⟨⟨false,6416461518340⟩,⟨false,6418095941476⟩⟩,
        ⟨⟨true,501445777862⟩,⟨true,500934644987⟩⟩,
        ⟨⟨false,48542279379⟩,⟨false,48616737213⟩⟩, ⟨⟨true,4703728954⟩,⟨true,4693790519⟩⟩,
        ⟨⟨false,486408781⟩,⟨false,487686403⟩⟩, ⟨⟨true,50178733⟩,⟨true,50017243⟩⟩,
        ⟨⟨false,5362149⟩,⟨false,5382851⟩⟩, ⟨⟨true,571844⟩,⟨true,568651⟩⟩,
        ⟨⟨false,61971⟩,⟨false,63021⟩⟩, ⟨⟨true,7146⟩,⟨true,6343⟩⟩,
        ⟨⟨false,461⟩,⟨false,1237⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6440821680601⟩,⟨false,6442437266454⟩⟩,
        ⟨⟨true,503801305146⟩,⟨true,503290423592⟩⟩,
        ⟨⟨false,48786413712⟩,⟨false,48860995852⟩⟩, ⟨⟨true,4728863358⟩,⟨true,4718896887⟩⟩,
        ⟨⟨false,489100570⟩,⟨false,490382749⟩⟩, ⟨⟨true,50465021⟩,⟨true,50302892⟩⟩,
        ⟨⟨false,5393418⟩,⟨false,5414209⟩⟩, ⟨⟨true,575231⟩,⟨true,572031⟩⟩,
        ⟨⟨false,62344⟩,⟨false,63391⟩⟩, ⟨⟨true,7191⟩,⟨true,6382⟩⟩,
        ⟨⟨false,465⟩,⟨false,1242⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5046013735629⟩,⟨false,5052089794635⟩⟩, [
        ⟨⟨false,5016507660449⟩,⟨false,5022588827148⟩⟩,
        ⟨⟨true,543602447009⟩,⟨true,542524666001⟩⟩,
        ⟨⟨false,58752011679⟩,⟨false,58914847498⟩⟩, ⟨⟨true,6393695378⟩,⟨true,6370968303⟩⟩,
        ⟨⟨false,691768765⟩,⟨false,694794467⟩⟩, ⟨⟨true,75601543⟩,⟨true,75211063⟩⟩,
        ⟨⟨false,8187643⟩,⟨false,8236967⟩⟩, ⟨⟨true,898594⟩,⟨true,892437⟩⟩,
        ⟨⟨false,97380⟩,⟨false,98170⟩⟩, ⟨⟨true,10757⟩,⟨true,10621⟩⟩,
        ⟨⟨false,1139⟩,⟨false,1200⟩⟩, ⟨⟨true,152⟩,⟨true,102⟩⟩], [
        ⟨⟨false,5046013735629⟩,⟨false,5052089794635⟩⟩,
        ⟨⟨true,546804046263⟩,⟨true,545724278656⟩⟩,
        ⟨⟨false,59099432782⟩,⟨false,59262763830⟩⟩, ⟨⟨true,6431552918⟩,⟨true,6408741208⟩⟩,
        ⟨⟨false,695880844⟩,⟨false,698919162⟩⟩, ⟨⟨true,76051514⟩,⟨true,75659283⟩⟩,
        ⟨⟨false,8236558⟩,⟨false,8286117⟩⟩, ⟨⟨true,903965⟩,⟨true,897781⟩⟩,
        ⟨⟨false,97964⟩,⟨false,98757⟩⟩, ⟨⟨true,10818⟩,⟨true,10685⟩⟩,
        ⟨⟨false,1146⟩,⟨false,1207⟩⟩, ⟨⟨true,154⟩,⟨true,103⟩⟩, ⟨⟨true,12⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8257144109136⟩,⟨false,8266609019814⟩⟩, [
        ⟨⟨false,8213363418454⟩,⟨false,8222839563539⟩⟩,
        ⟨⟨true,845432587873⟩,⟨true,843780832292⟩⟩,
        ⟨⟨false,87191916604⟩,⟨false,87433312974⟩⟩, ⟨⟨true,9093082406⟩,⟨true,9060583050⟩⟩,
        ⟨⟨false,946575389⟩,⟨false,950752445⟩⟩, ⟨⟨true,99913760⟩,⟨true,99392240⟩⟩,
        ⟨⟨false,10486300⟩,⟨false,10550210⟩⟩, ⟨⟨true,1119076⟩,⟨true,1111294⟩⟩,
        ⟨⟨false,118238⟩,⟨false,119231⟩⟩, ⟨⟨true,12794⟩,⟨true,12591⟩⟩,
        ⟨⟨false,1302⟩,⟨false,1418⟩⟩, ⟨⟨true,196⟩,⟨true,95⟩⟩], [
        ⟨⟨false,8257144109136⟩,⟨false,8266609019814⟩⟩,
        ⟨⟨true,849984768248⟩,⟨true,848330431698⟩⟩,
        ⟨⟨false,87667232645⟩,⟨false,87909293502⟩⟩, ⟨⟨true,9143104240⟩,⟨true,9110493296⟩⟩,
        ⟨⟨false,951841256⟩,⟨false,956034538⟩⟩, ⟨⟨true,100474041⟩,⟨true,99950319⟩⟩,
        ⟨⟨false,10545695⟩,⟨false,10609890⟩⟩, ⟨⟨true,1125454⟩,⟨true,1117639⟩⟩,
        ⟨⟨false,118917⟩,⟨false,119916⟩⟩, ⟨⟨true,12864⟩,⟨true,12664⟩⟩,
        ⟨⟨false,1311⟩,⟨false,1427⟩⟩, ⟨⟨true,198⟩,⟨true,96⟩⟩, ⟨⟨true,28⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10283666664102⟩,⟨false,10294968876720⟩⟩, [
        ⟨⟨false,10233344379249⟩,⟨false,10244662573359⟩⟩,
        ⟨⟨true,1007820082182⟩,⟨true,1005868377606⟩⟩,
        ⟨⟨false,100230739905⟩,⟨false,100508744643⟩⟩,
        ⟨⟨true,10148529544⟩,⟨true,10112051973⟩⟩, ⟨⟨false,1031572437⟩,⟨false,1036155658⟩⟩,
        ⟨⟨true,106840802⟩,⟨true,106279353⟩⟩, ⟨⟨false,11045620⟩,⟨false,11113386⟩⟩,
        ⟨⟨true,1164981⟩,⟨true,1156806⟩⟩, ⟨⟨false,121930⟩,⟨false,123000⟩⟩,
        ⟨⟨true,13124⟩,⟨true,12870⟩⟩, ⟨⟨false,1302⟩,⟨false,1467⟩⟩, ⟨⟨true,228⟩,⟨true,79⟩⟩], [
        ⟨⟨false,10283666664102⟩,⟨false,10294968876720⟩⟩,
        ⟨⟨true,1012899920907⟩,⟨true,1010945503775⟩⟩,
        ⟨⟨false,100748699648⟩,⟨false,101027421870⟩⟩,
        ⟨⟨true,10202014521⟩,⟨true,10165417577⟩⟩, ⟨⟨false,1037118931⟩,⟨false,1041719303⟩⟩,
        ⟨⟨true,107424021⟩,⟨true,106860277⟩⟩, ⟨⟨false,11106880⟩,⟨false,11174940⟩⟩,
        ⟨⟨true,1171511⟩,⟨true,1163306⟩⟩, ⟨⟨false,122621⟩,⟨false,123698⟩⟩,
        ⟨⟨true,13196⟩,⟨true,12944⟩⟩, ⟨⟨false,1311⟩,⟨false,1476⟩⟩, ⟨⟨true,230⟩,⟨true,80⟩⟩,
        ⟨⟨true,44⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11551986945246⟩,⟨false,11564250516856⟩⟩, [
        ⟨⟨false,11498875161216⟩,⟨false,11511157764910⟩⟩,
        ⟨⟨true,1091713090627⟩,⟨true,1089607112404⟩⟩,
        ⟨⟨false,105792271024⟩,⟨false,106086675573⟩⟩,
        ⟨⟨true,10520759535⟩,⟨true,10482768752⟩⟩, ⟨⟨false,1056371178⟩,⟨false,1061084415⟩⟩,
        ⟨⟨true,108516129⟩,⟨true,107943944⟩⟩, ⟨⟨false,11157710⟩,⟨false,11226366⟩⟩,
        ⟨⟨true,1172643⟩,⟨true,1164361⟩⟩, ⟨⟨false,122421⟩,⟨false,123544⟩⟩,
        ⟨⟨true,13184⟩,⟨true,12880⟩⟩, ⟨⟨false,1286⟩,⟨false,1499⟩⟩, ⟨⟨true,260⟩,⟨true,63⟩⟩], [
        ⟨⟨false,11551986945246⟩,⟨false,11564250516856⟩⟩,
        ⟨⟨true,1096978878408⟩,⟨true,1094870180076⟩⟩,
        ⟨⟨false,106322669216⟩,⟨false,106617806187⟩⟩,
        ⟨⟨true,10575081435⟩,⟨true,10536969292⟩⟩, ⟨⟨false,1061973902⟩,⟨false,1066704495⟩⟩,
        ⟨⟨true,109103163⟩,⟨true,108528669⟩⟩, ⟨⟨false,11219227⟩,⟨false,11288179⟩⟩,
        ⟨⟨true,1179190⟩,⟨true,1170876⟩⟩, ⟨⟨false,123112⟩,⟨false,124242⟩⟩,
        ⟨⟨true,13256⟩,⟨true,12954⟩⟩, ⟨⟨false,1295⟩,⟨false,1508⟩⟩, ⟨⟨true,262⟩,⟨true,64⟩⟩,
        ⟨⟨true,60⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12339196621488⟩,⟨false,12351939915321⟩⟩, [
        ⟨⟨false,12285011523565⟩,⟨false,12297775542179⟩⟩,
        ⟨⟨true,1132682788971⟩,⟨true,1130498600073⟩⟩,
        ⟨⟨false,107932230882⟩,⟨false,108233596377⟩⟩,
        ⟨⟨true,10633932124⟩,⟨true,10595419361⟩⟩, ⟨⟨false,1062334926⟩,⟨false,1067084304⟩⟩,
        ⟨⟨true,108835970⟩,⟨true,108261367⟩⟩, ⟨⟨false,11174676⟩,⟨false,11243520⟩⟩,
        ⟨⟨true,1173590⟩,⟨true,1165252⟩⟩, ⟨⟨false,122445⟩,⟨false,123618⟩⟩,
        ⟨⟨true,13216⟩,⟨true,12864⟩⟩, ⟨⟨false,1270⟩,⟨false,1531⟩⟩, ⟨⟨true,292⟩,⟨true,47⟩⟩], [
        ⟨⟨false,12339196621488⟩,⟨false,12351939915321⟩⟩,
        ⟨⟨true,1138005066925⟩,⟨true,1135818168634⟩⟩,
        ⟨⟨false,108465620260⟩,⟨false,108767721874⟩⟩,
        ⟨⟨true,10688413666⟩,⟨true,10649779119⟩⟩, ⟨⟨false,1067946168⟩,⟨false,1072712937⟩⟩,
        ⟨⟨true,109423467⟩,⟨true,108846548⟩⟩, ⟨⟨false,11236219⟩,⟨false,11305357⟩⟩,
        ⟨⟨true,1180138⟩,⟨true,1171768⟩⟩, ⟨⟨false,123136⟩,⟨false,124316⟩⟩,
        ⟨⟨true,13288⟩,⟨true,12938⟩⟩, ⟨⟨false,1279⟩,⟨false,1540⟩⟩, ⟨⟨true,294⟩,⟨true,48⟩⟩,
        ⟨⟨true,76⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12823743611952⟩,⟨false,12836710224271⟩⟩, [
        ⟨⟨false,12769207652500⟩,⟨false,12782195795322⟩⟩,
        ⟨⟨true,1151016560314⟩,⟨true,1148793035522⟩⟩,
        ⟨⟨false,108631518649⟩,⟨false,108935614371⟩⟩,
        ⟨⟨true,10661111984⟩,⟨true,10622444458⟩⟩, ⟨⟨false,1063390144⟩,⟨false,1068147592⟩⟩,
        ⟨⟨true,108877983⟩,⟨true,108302947⟩⟩, ⟨⟨false,11176305⟩,⟨false,11245214⟩⟩,
        ⟨⟨true,1173681⟩,⟨true,1165292⟩⟩, ⟨⟨false,122429⟩,⟨false,123650⟩⟩,
        ⟨⟨true,13248⟩,⟨true,12848⟩⟩, ⟨⟨false,1254⟩,⟨false,1563⟩⟩, ⟨⟨true,324⟩,⟨true,31⟩⟩], [
        ⟨⟨false,12823743611952⟩,⟨false,12836710224271⟩⟩,
        ⟨⟨true,1156352391659⟩,⟨true,1154126163543⟩⟩,
        ⟨⟨false,109165437472⟩,⟨false,109470270083⟩⟩,
        ⟨⟨true,10715614471⟩,⟨true,10676825088⟩⟩, ⟨⟨false,1069002216⟩,⟨false,1073777056⟩⟩,
        ⟨⟨true,109465513⟩,⟨true,108888164⟩⟩, ⟨⟨false,11237850⟩,⟨false,11307055⟩⟩,
        ⟨⟨true,1180229⟩,⟨true,1171808⟩⟩, ⟨⟨false,123120⟩,⟨false,124348⟩⟩,
        ⟨⟨true,13320⟩,⟨true,12922⟩⟩, ⟨⟨false,1263⟩,⟨false,1572⟩⟩, ⟨⟨true,326⟩,⟨true,32⟩⟩,
        ⟨⟨true,92⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13119521270444⟩,⟨false,13132580293648⟩⟩, [
        ⟨⟨false,13064900974893⟩,⟨false,13077981834124⟩⟩,
        ⟨⟨true,1157976704943⟩,⟨true,1155733312632⟩⟩,
        ⟨⟨false,108799394419⟩,⟨false,109104418804⟩⟩,
        ⟨⟨true,10665317057⟩,⟨true,10626614792⟩⟩, ⟨⟨false,1063496136⟩,⟨false,1068254809⟩⟩,
        ⟨⟨true,108880791⟩,⟨true,108305675⟩⟩, ⟨⟨false,11176352⟩,⟨false,11245313⟩⟩,
        ⟨⟨true,1173713⟩,⟨true,1165276⟩⟩, ⟨⟨false,122413⟩,⟨false,123682⟩⟩,
        ⟨⟨true,13280⟩,⟨true,12832⟩⟩, ⟨⟨false,1238⟩,⟨false,1595⟩⟩, ⟨⟨true,356⟩,⟨true,15⟩⟩], [
        ⟨⟨false,13119521270444⟩,⟨false,13132580293648⟩⟩,
        ⟨⟨true,1163314629743⟩,⟨true,1161068535570⟩⟩,
        ⟨⟨false,109333366493⟩,⟨false,109639127888⟩⟩,
        ⟨⟨true,10719820930⟩,⟨true,10680996800⟩⟩, ⟨⟨false,1069108246⟩,⟨false,1073884309⟩⟩,
        ⟨⟨true,109468321⟩,⟨true,108890892⟩⟩, ⟨⟨false,11237898⟩,⟨false,11307154⟩⟩,
        ⟨⟨true,1180261⟩,⟨true,1171792⟩⟩, ⟨⟨false,123104⟩,⟨false,124380⟩⟩,
        ⟨⟨true,13352⟩,⟨true,12906⟩⟩, ⟨⟨false,1247⟩,⟨false,1604⟩⟩, ⟨⟨true,358⟩,⟨true,16⟩⟩,
        ⟨⟨true,108⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13298573123828⟩,⟨false,13311661521141⟩⟩, [
        ⟨⟨false,13243943838526⟩,⟨false,13257054135022⟩⟩,
        ⟨⟨true,1159612757424⟩,⟨true,1157359094287⟩⟩,
        ⟨⟨false,108817203898⟩,⟨false,109122440692⟩⟩,
        ⟨⟨true,10665535665⟩,⟨true,10626829555⟩⟩, ⟨⟨false,1063498856⟩,⟨false,1068257630⟩⟩,
        ⟨⟨true,108880855⟩,⟨true,108305690⟩⟩, ⟨⟨false,11176336⟩,⟨false,11245345⟩⟩,
        ⟨⟨true,1173745⟩,⟨true,1165260⟩⟩, ⟨⟨false,122397⟩,⟨false,123714⟩⟩,
        ⟨⟨true,13312⟩,⟨true,12816⟩⟩, ⟨⟨false,1222⟩,⟨false,1627⟩⟩, ⟨⟨true,388⟩,⟨false,1⟩⟩], [
        ⟨⟨false,13298573123828⟩,⟨false,13311661521141⟩⟩,
        ⟨⟨true,1164950790567⟩,⟨true,1162694425571⟩⟩,
        ⟨⟨false,109351177350⟩,⟨false,109657151169⟩⟩,
        ⟨⟨true,10720039556⟩,⟨true,10681211583⟩⟩, ⟨⟨false,1069110966⟩,⟨false,1073887131⟩⟩,
        ⟨⟨true,109468385⟩,⟨true,108890907⟩⟩, ⟨⟨false,11237882⟩,⟨false,11307186⟩⟩,
        ⟨⟨true,1180293⟩,⟨true,1171776⟩⟩, ⟨⟨false,123088⟩,⟨false,124412⟩⟩,
        ⟨⟨true,13384⟩,⟨true,12890⟩⟩, ⟨⟨false,1231⟩,⟨false,1636⟩⟩, ⟨⟨true,390⟩,⟨true,0⟩⟩,
        ⟨⟨true,124⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13406057682699⟩,⟨false,13419162713109⟩⟩, [
        ⟨⟨false,13351425910397⟩,⟨false,13364552865783⟩⟩,
        ⟨⟨true,1159039281090⟩,⟨true,1156779644896⟩⟩,
        ⟨⟨false,108822116159⟩,⟨false,109127424634⟩⟩,
        ⟨⟨true,10665488326⟩,⟨true,10626781199⟩⟩, ⟨⟨false,1063499329⟩,⟨false,1068258159⟩⟩,
        ⟨⟨true,108880870⟩,⟨true,108305657⟩⟩, ⟨⟨false,11176320⟩,⟨false,11245377⟩⟩,
        ⟨⟨true,1173762⟩,⟨true,1165229⟩⟩, ⟨⟨false,122381⟩,⟨false,123746⟩⟩,
        ⟨⟨true,13329⟩,⟨true,12785⟩⟩, ⟨⟨false,1206⟩,⟨false,1659⟩⟩, ⟨⟨true,405⟩,⟨false,32⟩⟩], [
        ⟨⟨false,13406057682699⟩,⟨false,13419162713109⟩⟩,
        ⟨⟨true,1164377290203⟩,⟨true,1162114952366⟩⟩,
        ⟨⟨false,109356089860⟩,⟨false,109662135362⟩⟩,
        ⟨⟨true,10719992212⟩,⟨true,10681163226⟩⟩, ⟨⟨false,1069111439⟩,⟨false,1073887660⟩⟩,
        ⟨⟨true,109468400⟩,⟨true,108890874⟩⟩, ⟨⟨false,11237866⟩,⟨false,11307218⟩⟩,
        ⟨⟨true,1180310⟩,⟨true,1171745⟩⟩, ⟨⟨false,123072⟩,⟨false,124444⟩⟩,
        ⟨⟨true,13401⟩,⟨true,12859⟩⟩, ⟨⟨false,1215⟩,⟨false,1668⟩⟩, ⟨⟨true,407⟩,⟨false,31⟩⟩,
        ⟨⟨true,140⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13470040147143⟩,⟨false,13483165201170⟩⟩, [
        ⟨⟨false,13415395097389⟩,⟨false,13428542144139⟩⟩,
        ⟨⟨true,1157767316298⟩,⟨true,1155503673324⟩⟩,
        ⟨⟨false,108848525737⟩,⟨false,109153982995⟩⟩,
        ⟨⟨true,10664918048⟩,⟨true,10626206132⟩⟩, ⟨⟨false,1063512060⟩,⟨false,1068271065⟩⟩,
        ⟨⟨true,108880601⟩,⟨true,108305336⟩⟩, ⟨⟨false,11176306⟩,⟨false,11245411⟩⟩,
        ⟨⟨true,1173778⟩,⟨true,1165197⟩⟩, ⟨⟨false,122365⟩,⟨false,123778⟩⟩,
        ⟨⟨true,13345⟩,⟨true,12753⟩⟩, ⟨⟨false,1190⟩,⟨false,1691⟩⟩, ⟨⟨true,421⟩,⟨false,64⟩⟩], [
        ⟨⟨false,13470040147143⟩,⟨false,13483165201170⟩⟩,
        ⟨⟨true,1163105038656⟩,⟨true,1160838694804⟩⟩,
        ⟨⟨false,109382505847⟩,⟨false,109688700135⟩⟩,
        ⟨⟨true,10719421785⟩,⟨true,10680588011⟩⟩, ⟨⟨false,1069124175⟩,⟨false,1073900571⟩⟩,
        ⟨⟨true,109468131⟩,⟨true,108890553⟩⟩, ⟨⟨false,11237852⟩,⟨false,11307252⟩⟩,
        ⟨⟨true,1180326⟩,⟨true,1171713⟩⟩, ⟨⟨false,123056⟩,⟨false,124476⟩⟩,
        ⟨⟨true,13417⟩,⟨true,12827⟩⟩, ⟨⟨false,1199⟩,⟨false,1700⟩⟩, ⟨⟨true,423⟩,⟨false,63⟩⟩,
        ⟨⟨true,156⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13507811182298⟩,⟨false,13520954200032⟩⟩, [
        ⟨⟨false,13453143236501⟩,⟨false,13466308316688⟩⟩,
        ⟨⟨true,1156464623555⟩,⟨true,1154198175844⟩⟩,
        ⟨⟨false,108894145534⟩,⟨false,109199778661⟩⟩,
        ⟨⟨true,10663297280⟩,⟨true,10624576505⟩⟩, ⟨⟨false,1063570421⟩,⟨false,1068329882⟩⟩,
        ⟨⟨true,108878493⟩,⟨true,108303165⟩⟩, ⟨⟨false,11176362⟩,⟨false,11245515⟩⟩,
        ⟨⟨true,1173794⟩,⟨true,1165165⟩⟩, ⟨⟨false,122349⟩,⟨false,123810⟩⟩,
        ⟨⟨true,13361⟩,⟨true,12721⟩⟩, ⟨⟨false,1174⟩,⟨false,1723⟩⟩, ⟨⟨true,437⟩,⟨false,96⟩⟩], [
        ⟨⟨false,13507811182298⟩,⟨false,13520954200032⟩⟩,
        ⟨⟨true,1161801532530⟩,⟨true,1159532384978⟩⟩,
        ⟨⟨false,109428154947⟩,⟨false,109734525109⟩⟩,
        ⟨⟨true,10717799946⟩,⟨true,10678957313⟩⟩, ⟨⟨false,1069182577⟩,⟨false,1073959427⟩⟩,
        ⟨⟨true,109466022⟩,⟨true,108888377⟩⟩, ⟨⟨false,11237908⟩,⟨false,11307356⟩⟩,
        ⟨⟨true,1180342⟩,⟨true,1171681⟩⟩, ⟨⟨false,123040⟩,⟨false,124508⟩⟩,
        ⟨⟨true,13433⟩,⟨true,12795⟩⟩, ⟨⟨false,1183⟩,⟨false,1732⟩⟩, ⟨⟨true,439⟩,⟨false,95⟩⟩,
        ⟨⟨true,172⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13529923784190⟩,⟨false,13543081013049⟩⟩, [
        ⟨⟨false,13475228811559⟩,⟨false,13488408157768⟩⟩,
        ⟨⟨true,1155377720107⟩,⟨true,1153109266769⟩⟩,
        ⟨⟨false,108948025277⟩,⟨false,109253828658⟩⟩,
        ⟨⟨true,10660606793⟩,⟨true,10621874123⟩⟩, ⟨⟨false,1063705720⟩,⟨false,1068465985⟩⟩,
        ⟨⟨true,108871664⟩,⟨true,108296241⟩⟩, ⟨⟨false,11176690⟩,⟨false,11245891⟩⟩,
        ⟨⟨true,1173801⟩,⟨true,1165123⟩⟩, ⟨⟨false,122333⟩,⟨false,123842⟩⟩,
        ⟨⟨true,13377⟩,⟨true,12689⟩⟩, ⟨⟨false,1158⟩,⟨false,1755⟩⟩, ⟨⟨true,453⟩,⟨false,128⟩⟩], [
        ⟨⟨false,13529923784190⟩,⟨false,13543081013049⟩⟩,
        ⟨⟨true,1160713279553⟩,⟨true,1158442127281⟩⟩,
        ⟨⟨false,109482102564⟩,⟨false,109788643019⟩⟩,
        ⟨⟨true,10715106022⟩,⟨true,10676251488⟩⟩, ⟨⟨false,1069318051⟩,⟨false,1074095706⟩⟩,
        ⟨⟨true,109459184⟩,⟨true,108881444⟩⟩, ⟨⟨false,11238236⟩,⟨false,11307733⟩⟩,
        ⟨⟨true,1180349⟩,⟨true,1171639⟩⟩, ⟨⟨false,123024⟩,⟨false,124540⟩⟩,
        ⟨⟨true,13449⟩,⟨true,12763⟩⟩, ⟨⟨false,1167⟩,⟨false,1764⟩⟩, ⟨⟨true,455⟩,⟨false,127⟩⟩,
        ⟨⟨true,188⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13542761975481⟩,⟨false,13555929657003⟩⟩, [
        ⟨⟨false,13488040573719⟩,⟨false,13501230409140⟩⟩,
        ⟨⟨true,1154557868926⟩,⟨true,1152287954747⟩⟩,
        ⟨⟨false,109000716762⟩,⟨false,109306670060⟩⟩,
        ⟨⟨true,10657205478⟩,⟨true,10618459527⟩⟩, ⟨⟨false,1063926225⟩,⟨false,1068687610⟩⟩,
        ⟨⟨true,108857328⟩,⟨true,108281772⟩⟩, ⟨⟨false,11177605⟩,⟨false,11246858⟩⟩,
        ⟨⟨true,1173764⟩,⟨true,1165038⟩⟩, ⟨⟨false,122317⟩,⟨false,123874⟩⟩,
        ⟨⟨true,13393⟩,⟨true,12657⟩⟩, ⟨⟨false,1142⟩,⟨false,1787⟩⟩, ⟨⟨true,469⟩,⟨false,160⟩⟩], [
        ⟨⟨false,13542761975481⟩,⟨false,13555929657003⟩⟩,
        ⟨⟨true,1159891722292⟩,⟨true,1157619109784⟩⟩,
        ⟨⟨false,109534904657⟩,⟨false,109841595115⟩⟩,
        ⟨⟨true,10711697505⟩,⟨true,10672829678⟩⟩, ⟨⟨false,1069539028⟩,⟨false,1074317803⟩⟩,
        ⟨⟨true,109444817⟩,⟨true,108866944⟩⟩, ⟨⟨false,11239152⟩,⟨false,11308705⟩⟩,
        ⟨⟨true,1180312⟩,⟨true,1171553⟩⟩, ⟨⟨false,123008⟩,⟨false,124572⟩⟩,
        ⟨⟨true,13465⟩,⟨true,12731⟩⟩, ⟨⟨false,1151⟩,⟨false,1796⟩⟩, ⟨⟨true,471⟩,⟨false,159⟩⟩,
        ⟨⟨true,204⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13550153786785⟩,⟨false,13563328787242⟩⟩, [
        ⟨⟨false,13495409336332⟩,⟨false,13508606511465⟩⟩,
        ⟨⟨true,1153976871963⟩,⟨true,1151705896616⟩⟩,
        ⟨⟨false,109046658503⟩,⟨false,109352736235⟩⟩,
        ⟨⟨true,10653562145⟩,⟨true,10614802949⟩⟩, ⟨⟨false,1064215988⟩,⟨false,1068978714⟩⟩,
        ⟨⟨true,108834237⟩,⟨true,108258511⟩⟩, ⟨⟨false,11179433⟩,⟨false,11248741⟩⟩,
        ⟨⟨true,1173640⟩,⟨true,1164864⟩⟩, ⟨⟨false,122303⟩,⟨false,123908⟩⟩,
        ⟨⟨true,13409⟩,⟨true,12625⟩⟩, ⟨⟨false,1126⟩,⟨false,1819⟩⟩, ⟨⟨true,485⟩,⟨false,192⟩⟩], [
        ⟨⟨false,13550153786785⟩,⟨false,13563328787242⟩⟩,
        ⟨⟨true,1159308897423⟩,⟨true,1157035223806⟩⟩,
        ⟨⟨false,109580991776⟩,⟨false,109887806807⟩⟩,
        ⟨⟨true,10708042572⟩,⟨true,10669161484⟩⟩, ⟨⟨false,1069829717⟩,⟨false,1074609837⟩⟩,
        ⟨⟨true,109421651⟩,⟨true,108843607⟩⟩, ⟨⟨false,11240983⟩,⟨false,11310598⟩⟩,
        ⟨⟨true,1180188⟩,⟨true,1171379⟩⟩, ⟨⟨false,122994⟩,⟨false,124607⟩⟩,
        ⟨⟨true,13481⟩,⟨true,12699⟩⟩, ⟨⟨false,1135⟩,⟨false,1828⟩⟩, ⟨⟨true,487⟩,⟨false,191⟩⟩,
        ⟨⟨true,220⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13554374452285⟩,⟨false,13567554393201⟩⟩, [
        ⟨⟨false,13499611416775⟩,⟨false,13512813541942⟩⟩,
        ⟨⟨true,1153582823437⟩,⟨true,1151311091411⟩⟩,
        ⟨⟨false,109083686866⟩,⟨false,109389863905⟩⟩,
        ⟨⟨true,10650075475⟩,⟨true,10611304037⟩⟩, ⟨⟨false,1064544974⟩,⟨false,1069309150⟩⟩,
        ⟨⟨true,108803152⟩,⟨true,108227217⟩⟩, ⟨⟨false,11182357⟩,⟨false,11251731⟩⟩,
        ⟨⟨true,1173384⟩,⟨true,1164558⟩⟩, ⟨⟨false,122306⟩,⟨false,123960⟩⟩,
        ⟨⟨true,13425⟩,⟨true,12593⟩⟩, ⟨⟨false,1110⟩,⟨false,1851⟩⟩, ⟨⟨true,501⟩,⟨false,224⟩⟩], [
        ⟨⟨false,13554374452285⟩,⟨false,13567554393201⟩⟩,
        ⟨⟨true,1158913098827⟩,⟨true,1156638668077⟩⟩,
        ⟨⟨false,109618185276⟩,⟨false,109925099791⟩⟩,
        ⟨⟨true,10704540288⟩,⟨true,10665646929⟩⟩, ⟨⟨false,1070160184⟩,⟨false,1074941758⟩⟩,
        ⟨⟨true,109390425⟩,⟨true,108812175⟩⟩, ⟨⟨false,11243920⟩,⟨false,11313599⟩⟩,
        ⟨⟨true,1179930⟩,⟨true,1171072⟩⟩, ⟨⟨false,122997⟩,⟨false,124659⟩⟩,
        ⟨⟨true,13497⟩,⟨true,12667⟩⟩, ⟨⟨false,1119⟩,⟨false,1860⟩⟩, ⟨⟨true,503⟩,⟨false,223⟩⟩,
        ⟨⟨true,236⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13556764430971⟩,⟨false,13569947611241⟩⟩, [
        ⟨⟨false,13501987254821⟩,⟨false,13515192621905⟩⟩,
        ⟨⟨true,1153324385789⟩,⟨true,1151052125562⟩⟩,
        ⟨⟨false,109111842800⟩,⟨false,109418096885⟩⟩,
        ⟨⟨true,10647003239⟩,⟨true,10608221125⟩⟩, ⟨⟨false,1064880710⟩,⟨false,1069646336⟩⟩,
        ⟨⟨true,108766422⟩,⟨true,108190261⟩⟩, ⟨⟨false,11186363⟩,⟨false,11255806⟩⟩,
        ⟨⟨true,1172968⟩,⟨true,1164089⟩⟩, ⟨⟨false,122330⟩,⟨false,124032⟩⟩,
        ⟨⟨true,13441⟩,⟨true,12561⟩⟩, ⟨⟨false,1094⟩,⟨false,1883⟩⟩, ⟨⟨true,517⟩,⟨false,256⟩⟩], [
        ⟨⟨false,13556764430971⟩,⟨false,13569947611241⟩⟩,
        ⟨⟨true,1158653118183⟩,⟨true,1156378158428⟩⟩,
        ⟨⟨false,109646509844⟩,⟨false,109953501611⟩⟩,
        ⟨⟨true,10701449594⟩,⟨true,10662545524⟩⟩, ⟨⟨false,1070497945⟩,⟨false,1075280973⟩⟩,
        ⟨⟨true,109353473⟩,⟨true,108774997⟩⟩, ⟨⟨false,11247947⟩,⟨false,11317700⟩⟩,
        ⟨⟨true,1179509⟩,⟨true,1170601⟩⟩, ⟨⟨false,123021⟩,⟨false,124732⟩⟩,
        ⟨⟨true,13513⟩,⟨true,12635⟩⟩, ⟨⟨false,1103⟩,⟨false,1892⟩⟩, ⟨⟨true,519⟩,⟨false,255⟩⟩,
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
        (hz : (⟨⟨false,785365448411⟩,⟨false,795182516516⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,785365448411⟩,⟨false,795182516516⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z96B0
