import Discharge.CalEarly.P3Z72D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z72B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z72D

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

private def midA : Iv := ⟨⟨false,22627808332673⟩,⟨false,22629846253876⟩⟩
private def halfA : Iv := ⟨⟨false,4013322627016⟩,⟨false,4013385816391⟩⟩
private def midB : Iv := ⟨⟨false,30706593094053⟩,⟨false,30707643649342⟩⟩
private def halfB : Iv := ⟨⟨false,4064411579074⟩,⟨false,4065462134363⟩⟩
private def midDiff : Iv := ⟨⟨true,8078784761383⟩,⟨true,8077797395464⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139228680630⟩,⟨true,4139173926485⟩⟩,
    ⟨⟨false,132022081352⟩,⟨false,132023004121⟩⟩, ⟨⟨false,1177203340⟩,⟨false,1177294165⟩⟩,
    ⟨⟨true,13616397⟩,⟨true,13616272⟩⟩, ⟨⟨true,1045387⟩,⟨true,1045295⟩⟩,
    ⟨⟨false,10914⟩,⟨false,10918⟩⟩, ⟨⟨false,1357⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139175017556⟩,⟨false,4139227625433⟩⟩,
    ⟨⟨false,129083558892⟩,⟨false,129119558225⟩⟩, ⟨⟨false,1405217779⟩,⟨false,1405886237⟩⟩,
    ⟨⟨true,11498864⟩,⟨true,11486390⟩⟩, ⟨⟨true,1213980⟩,⟨true,1212724⟩⟩,
    ⟨⟨false,4450⟩,⟨false,4472⟩⟩, ⟨⟨false,1787⟩,⟨false,1795⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1825534326406⟩,⟨false,1826134419178⟩⟩, [
        ⟨⟨false,1814079493412⟩,⟨false,1814685414075⟩⟩,
        ⟨⟨true,203473611799⟩,⟨true,203308314967⟩⟩,
        ⟨⟨false,22816611919⟩,⟨false,22846324395⟩⟩, ⟨⟨true,2568746112⟩,⟨true,2564126314⟩⟩,
        ⟨⟨false,288545331⟩,⟨false,289212338⟩⟩, ⟨⟨true,32605939⟩,⟨true,32513832⟩⟩,
        ⟨⟨false,3668538⟩,⟨false,3680903⟩⟩, ⟨⟨true,416097⟩,⟨true,414446⟩⟩,
        ⟨⟨false,46867⟩,⟨false,47108⟩⟩, ⟨⟨true,5360⟩,⟨true,5290⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1825534326406⟩,⟨false,1826134419178⟩⟩,
        ⟨⟨true,204760902357⟩,⟨true,204595617050⟩⟩,
        ⟨⟨false,22961475292⟩,⟨false,22991260342⟩⟩, ⟨⟨true,2585086395⟩,⟨true,2580449932⟩⟩,
        ⟨⟨false,290387144⟩,⟨false,291057014⟩⟩, ⟨⟨true,32814459⟩,⟨true,32721915⟩⟩,
        ⟨⟨false,3692074⟩,⟨false,3704510⟩⟩, ⟨⟨true,418773⟩,⟨true,417111⟩⟩,
        ⟨⟨false,47169⟩,⟨false,47413⟩⟩, ⟨⟨true,5393⟩,⟨true,5322⟩⟩,
        ⟨⟨false,582⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3155014686676⟩,⟨false,3156001306764⟩⟩, [
        ⟨⟨false,3137230709182⟩,⟨false,3138227365584⟩⟩,
        ⟨⟨true,332659341820⟩,⟨true,332384954583⟩⟩,
        ⟨⟨false,35431437661⟩,⟨false,35478915620⟩⟩, ⟨⟨true,3806297357⟩,⟨true,3799226035⟩⟩,
        ⟨⟨false,409688812⟩,⟨false,410667792⟩⟩, ⟨⟨true,44547003⟩,⟨true,44417026⟩⟩,
        ⟨⟨false,4840126⟩,⟨false,4856973⟩⟩, ⟨⟨true,532141⟩,⟨true,529942⟩⟩,
        ⟨⟨false,58256⟩,⟨false,58594⟩⟩, ⟨⟨true,6518⟩,⟨true,6394⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3155014686676⟩,⟨false,3156001306764⟩⟩,
        ⟨⟨true,334566260447⟩,⟨true,334291938939⟩⟩,
        ⟨⟨false,35637082405⟩,⟨false,35684663517⟩⟩, ⟨⟨true,3828616503⟩,⟨true,3821521897⟩⟩,
        ⟨⟨false,412118464⟩,⟨false,413101318⟩⟩, ⟨⟨true,44813618⟩,⟨true,44683069⟩⟩,
        ⟨⟨false,4869385⟩,⟨false,4886322⟩⟩, ⟨⟨true,535385⟩,⟨true,533174⟩⟩,
        ⟨⟨false,58613⟩,⟨false,58956⟩⟩, ⟨⟨true,6557⟩,⟨true,6432⟩⟩,
        ⟨⟨false,671⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4115210699480⟩,⟨false,4116440053748⟩⟩, [
        ⟨⟨false,4094115497485⟩,⟨false,4095357743754⟩⟩,
        ⟨⟨true,412116633311⟩,⟨true,411770572252⟩⟩,
        ⟨⟨false,42034321714⟩,⟨false,42092147007⟩⟩, ⟨⟨true,4358115515⟩,⟨true,4349805615⟩⟩,
        ⟨⟨false,455712659⟩,⟨false,456827458⟩⟩, ⟨⟨true,48417748⟩,⟨true,48273583⟩⟩,
        ⟨⟨false,5164040⟩,⟨false,5182350⟩⟩, ⟨⟨true,559568⟩,⟨true,557198⟩⟩,
        ⟨⟨false,60534⟩,⟨false,60934⟩⟩, ⟨⟨true,6739⟩,⟨true,6564⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4115210699480⟩,⟨false,4116440053748⟩⟩,
        ⟨⟨true,414299610204⟩,⟨true,413953663991⟩⟩,
        ⟨⟨false,42263046894⟩,⟨false,42320987441⟩⟩, ⟨⟨true,4382371111⟩,⟨true,4374035520⟩⟩,
        ⟨⟨false,458304761⟩,⟨false,459423756⟩⟩, ⟨⟨true,48698077⟩,⟨true,48553305⟩⟩,
        ⟨⟨false,5194451⟩,⟨false,5212858⟩⟩, ⟨⟨true,562910⟩,⟨true,560527⟩⟩,
        ⟨⟨false,60899⟩,⟨false,61304⟩⟩, ⟨⟨true,6778⟩,⟨true,6604⟩⟩,
        ⟨⟨false,663⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4802950121494⟩,⟨false,4804327273948⟩⟩, [
        ⟨⟨false,4780244041388⟩,⟨false,4781635902978⟩⟩,
        ⟨⟨true,459028343908⟩,⟨true,458635270497⟩⟩,
        ⟨⟨false,45247518629⟩,⟨false,45311172730⟩⟩, ⟨⟨true,4579832442⟩,⟨true,4570936323⟩⟩,
        ⟨⟨false,470986323⟩,⟨false,472154827⟩⟩, ⟨⟨true,49481139⟩,⟨true,49332282⟩⟩,
        ⟨⟨false,5237662⟩,⟨false,5256397⟩⟩, ⟨⟨true,564759⟩,⟨true,562315⟩⟩,
        ⟨⟨false,60870⟩,⟨false,61322⟩⟩, ⟨⟨true,6788⟩,⟨true,6565⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4802950121494⟩,⟨false,4804327273948⟩⟩,
        ⟨⟨true,461322149499⟩,⟨true,460929222685⟩⟩,
        ⟨⟨false,45483901071⟩,⟨false,45547674873⟩⟩, ⟨⟨true,4604619598⟩,⟨true,4595697004⟩⟩,
        ⟨⟨false,473615344⟩,⟨false,474788132⟩⟩, ⟨⟨true,49764053⟩,⟨true,49614580⟩⟩,
        ⟨⟨false,5268257⟩,⟨false,5287086⟩⟩, ⟨⟨true,568116⟩,⟨true,565658⟩⟩,
        ⟨⟨false,61236⟩,⟨false,61692⟩⟩, ⟨⟨true,6827⟩,⟨true,6605⟩⟩,
        ⟨⟨false,647⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5291460718026⟩,⟨false,5292924365767⟩⟩, [
        ⟨⟨false,5268048372858⟩,⟨false,5269527799145⟩⟩,
        ⟨⟨true,485193016978⟩,⟨true,484769087685⟩⟩,
        ⟨⟨false,46656369753⟩,⟨false,46723153483⟩⟩, ⟨⟨true,4656495822⟩,⟨true,4647347369⟩⟩,
        ⟨⟨false,475154853⟩,⟨false,476341822⟩⟩, ⟨⟨true,49711120⟩,⟨true,49560955⟩⟩,
        ⟨⟨false,5250257⟩,⟨false,5269113⟩⟩, ⟨⟨true,565488⟩,⟨true,562989⟩⟩,
        ⟨⟨false,60885⟩,⟨false,61385⟩⟩, ⟨⟨true,6820⟩,⟨true,6549⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5291460718026⟩,⟨false,5292924365767⟩⟩,
        ⟨⟨true,487525111743⟩,⟨true,487101345200⟩⟩,
        ⟨⟨false,46894841916⟩,⟨false,46961746826⟩⟩, ⟨⟨true,4681397834⟩,⟨true,4672222698⟩⟩,
        ⟨⟨false,477790197⟩,⟨false,478981469⟩⟩, ⟨⟨true,49994389⟩,⟨true,49843605⟩⟩,
        ⟨⟨false,5280871⟩,⟨false,5299821⟩⟩, ⟨⟨true,568846⟩,⟨true,566333⟩⟩,
        ⟨⟨false,61251⟩,⟨false,61755⟩⟩, ⟨⟨true,6859⟩,⟨true,6589⟩⟩,
        ⟨⟨false,631⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5635580869615⟩,⟨false,5637092439889⟩⟩, [
        ⟨⟨false,5611906117916⟩,⟨false,5613434030657⟩⟩,
        ⟨⟨true,498547066765⟩,⟨true,498102810550⟩⟩,
        ⟨⟨false,47179631708⟩,⟨false,47247971952⟩⟩, ⟨⟨true,4677358759⟩,⟨true,4668116989⟩⟩,
        ⟨⟨false,475988101⟩,⟨false,477180158⟩⟩, ⟨⟨true,49745159⟩,⟨true,49594702⟩⟩,
        ⟨⟨false,5251615⟩,⟨false,5270530⟩⟩, ⟨⟨true,565569⟩,⟨true,563021⟩⟩,
        ⟨⟨false,60869⟩,⟨false,61417⟩⟩, ⟨⟨true,6852⟩,⟨true,6533⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5635580869615⟩,⟨false,5637092439889⟩⟩,
        ⟨⟨true,500889570783⟩,⟨true,500445483529⟩⟩,
        ⟨⟨false,47418521730⟩,⟨false,47486983575⟩⟩, ⟨⟨true,4702277746⟩,⟨true,4693009248⟩⟩,
        ⟨⟨false,478624132⟩,⟨false,479820503⟩⟩, ⟨⟨true,50028458⟩,⟨true,49877382⟩⟩,
        ⟨⟨false,5282231⟩,⟨false,5301239⟩⟩, ⟨⟨true,568927⟩,⟨true,566365⟩⟩,
        ⟨⟨false,61235⟩,⟨false,61787⟩⟩, ⟨⟨true,6891⟩,⟨true,6573⟩⟩,
        ⟨⟨false,615⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5875979655118⟩,⟨false,5877515628229⟩⟩, [
        ⟨⟨false,5852233707238⟩,⟨false,5853786266994⟩⟩,
        ⟨⟨true,504307010626⟩,⟨true,503849271255⟩⟩,
        ⟨⟨false,47321422442⟩,⟨false,47390430615⟩⟩, ⟨⟨true,4680982385⟩,⟨true,4671714703⟩⟩,
        ⟨⟨false,476081604⟩,⟨false,477274613⟩⟩, ⟨⟨true,49747693⟩,⟨true,49597162⟩⟩,
        ⟨⟨false,5251658⟩,⟨false,5270621⟩⟩, ⟨⟨true,565601⟩,⟨true,563005⟩⟩,
        ⟨⟨false,60853⟩,⟨false,61449⟩⟩, ⟨⟨true,6884⟩,⟨true,6517⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5875979655118⟩,⟨false,5877515628229⟩⟩,
        ⟨⟨true,506651319575⟩,⟨true,506193750583⟩⟩,
        ⟨⟨false,47560359417⟩,⟨false,47629489284⟩⟩, ⟨⟨true,4705902626⟩,⟨true,4696608205⟩⟩,
        ⟨⟨false,478717668⟩,⟨false,479914992⟩⟩, ⟨⟨true,50030992⟩,⟨true,49879844⟩⟩,
        ⟨⟨false,5282274⟩,⟨false,5301330⟩⟩, ⟨⟨true,568959⟩,⟨true,566349⟩⟩,
        ⟨⟨false,61219⟩,⟨false,61819⟩⟩, ⟨⟨true,6923⟩,⟨true,6557⟩⟩,
        ⟨⟨false,599⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6042528060562⟩,⟨false,6044074660395⟩⟩, [
        ⟨⟨false,6018773792636⟩,⟨false,6020337036595⟩⟩,
        ⟨⟨true,505811096619⟩,⟨true,505344326278⟩⟩,
        ⟨⟨false,47337910813⟩,⟨false,47407106201⟩⟩, ⟨⟨true,4681187134⟩,⟨true,4671916019⟩⟩,
        ⟨⟨false,476084192⟩,⟨false,477277297⟩⟩, ⟨⟨true,49747756⟩,⟨true,49597176⟩⟩,
        ⟨⟨false,5251642⟩,⟨false,5270653⟩⟩, ⟨⟨true,565633⟩,⟨true,562989⟩⟩,
        ⟨⟨false,60837⟩,⟨false,61481⟩⟩, ⟨⟨true,6916⟩,⟨true,6501⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6042528060562⟩,⟨false,6044074660395⟩⟩,
        ⟨⟨true,508155507084⟩,⟨true,507688907133⟩⟩,
        ⟨⟨false,47576849100⟩,⟨false,47646166191⟩⟩, ⟨⟨true,4706107394⟩,⟨true,4696809538⟩⟩,
        ⟨⟨false,478720256⟩,⟨false,479917676⟩⟩, ⟨⟨true,50031055⟩,⟨true,49879858⟩⟩,
        ⟨⟨false,5282258⟩,⟨false,5301362⟩⟩, ⟨⟨true,568991⟩,⟨true,566333⟩⟩,
        ⟨⟨false,61203⟩,⟨false,61851⟩⟩, ⟨⟨true,6955⟩,⟨true,6541⟩⟩,
        ⟨⟨false,583⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6156954566584⟩,⟨false,6158508425368⟩⟩, [
        ⟨⟨false,6133197159056⟩,⟨false,6134767691104⟩⟩,
        ⟨⟨true,505127922955⟩,⟨true,504655019705⟩⟩,
        ⟨⟨false,47344119457⟩,⟨false,47413397375⟩⟩, ⟨⟨true,4681123442⟩,⟨true,4671851078⟩⟩,
        ⟨⟨false,476084875⟩,⟨false,477278040⟩⟩, ⟨⟨true,49747769⟩,⟨true,49597141⟩⟩,
        ⟨⟨false,5251626⟩,⟨false,5270685⟩⟩, ⟨⟨true,565650⟩,⟨true,562958⟩⟩,
        ⟨⟨false,60821⟩,⟨false,61513⟩⟩, ⟨⟨true,6933⟩,⟨true,6470⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6156954566584⟩,⟨false,6158508425368⟩⟩,
        ⟨⟨true,507472301124⟩,⟨true,506999568541⟩⟩,
        ⟨⟨false,47583058097⟩,⟨false,47652457721⟩⟩, ⟨⟨true,4706043698⟩,⟨true,4696744591⟩⟩,
        ⟨⟨false,478720939⟩,⟨false,479918419⟩⟩, ⟨⟨true,50031068⟩,⟨true,49879823⟩⟩,
        ⟨⟨false,5282242⟩,⟨false,5301394⟩⟩, ⟨⟨true,569008⟩,⟨true,566302⟩⟩,
        ⟨⟨false,61187⟩,⟨false,61883⟩⟩, ⟨⟨true,6972⟩,⟨true,6510⟩⟩,
        ⟨⟨false,567⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6234917761946⟩,⟨false,6236479847960⟩⟩, [
        ⟨⟨false,6211142283695⟩,⟨false,6212721124014⟩⟩,
        ⟨⟨true,503488025823⟩,⟨true,503010894243⟩⟩,
        ⟨⟨false,47380090440⟩,⟨false,47449537517⟩⟩, ⟨⟨true,4680304232⟩,⟨true,4671025961⟩⟩,
        ⟨⟨false,476104142⟩,⟨false,477297524⟩⟩, ⟨⟨true,49747326⟩,⟨true,49596647⟩⟩,
        ⟨⟨false,5251616⟩,⟨false,5270723⟩⟩, ⟨⟨true,565666⟩,⟨true,562926⟩⟩,
        ⟨⟨false,60805⟩,⟨false,61545⟩⟩, ⟨⟨true,6949⟩,⟨true,6438⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6234917761946⟩,⟨false,6236479847960⟩⟩,
        ⟨⟨true,505831992315⟩,⟨true,505355032479⟩⟩,
        ⟨⟨false,47619038767⟩,⟨false,47688607550⟩⟩, ⟨⟨true,4705224254⟩,⟨true,4695919238⟩⟩,
        ⟨⟨false,478740213⟩,⟨false,479937911⟩⟩, ⟨⟨true,50030625⟩,⟨true,49879328⟩⟩,
        ⟨⟨false,5282232⟩,⟨false,5301432⟩⟩, ⟨⟨true,569024⟩,⟨true,566270⟩⟩,
        ⟨⟨false,61171⟩,⟨false,61915⟩⟩, ⟨⟨true,6988⟩,⟨true,6478⟩⟩,
        ⟨⟨false,551⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6287596893982⟩,⟨false,6289166772658⟩⟩, [
        ⟨⟨false,6263786362473⟩,⟨false,6265373089545⟩⟩,
        ⟨⟨true,501583684415⟩,⟨true,501103601180⟩⟩,
        ⟨⟨false,47449976988⟩,⟨false,47519626636⟩⟩, ⟨⟨true,4677703341⟩,⟨true,4668414012⟩⟩,
        ⟨⟨false,476202218⟩,⟨false,477396202⟩⟩, ⟨⟨true,49743603⟩,⟨true,49592850⟩⟩,
        ⟨⟨false,5251737⟩,⟨false,5270892⟩⟩, ⟨⟨true,565682⟩,⟨true,562894⟩⟩,
        ⟨⟨false,60789⟩,⟨false,61577⟩⟩, ⟨⟨true,6965⟩,⟨true,6406⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6287596893982⟩,⟨false,6289166772658⟩⟩,
        ⟨⟨true,503926346367⟩,⟨true,503446436598⟩⟩,
        ⟨⟨false,47688974528⟩,⟨false,47758745866⟩⟩, ⟨⟨true,4702621485⟩,⟨true,4693305406⟩⟩,
        ⟨⟨false,478838360⟩,⟨false,480036663⟩⟩, ⟨⟨true,50026899⟩,⟨true,49875528⟩⟩,
        ⟨⟨false,5282353⟩,⟨false,5301601⟩⟩, ⟨⟨true,569040⟩,⟨true,566238⟩⟩,
        ⟨⟨false,61155⟩,⟨false,61947⟩⟩, ⟨⟨true,7004⟩,⟨true,6446⟩⟩,
        ⟨⟨false,535⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6322896802231⟩,⟨false,6324473410395⟩⟩, [
        ⟨⟨false,6299039287292⟩,⟨false,6300632830674⟩⟩,
        ⟨⟨true,499772592624⟩,⟨true,499290426724⟩⟩,
        ⟨⟨false,47543692538⟩,⟨false,47613542702⟩⟩, ⟨⟨true,4672819082⟩,⟨true,4663514748⟩⟩,
        ⟨⟨false,476458546⟩,⟨false,477653598⟩⟩, ⟨⟨true,49730079⟩,⟨true,49579213⟩⟩,
        ⟨⟨false,5252434⟩,⟨false,5271640⟩⟩, ⟨⟨true,565667⟩,⟨true,562831⟩⟩,
        ⟨⟨false,60773⟩,⟨false,61609⟩⟩, ⟨⟨true,6981⟩,⟨true,6374⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6322896802231⟩,⟨false,6324473410395⟩⟩,
        ⟨⟨true,502112806000⟩,⟨true,501630815565⟩⟩,
        ⟨⟨false,47782818596⟩,⟨false,47852790457⟩⟩, ⟨⟨true,4697730438⟩,⟨true,4688399343⟩⟩,
        ⟨⟨false,479095052⟩,⟨false,480294421⟩⟩, ⟨⟨true,50013358⟩,⟨true,49861871⟩⟩,
        ⟨⟨false,5283050⟩,⟨false,5302350⟩⟩, ⟨⟨true,569025⟩,⟨true,566175⟩⟩,
        ⟨⟨false,61139⟩,⟨false,61979⟩⟩, ⟨⟨true,7020⟩,⟨true,6414⟩⟩,
        ⟨⟨false,519⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6346354993732⟩,⟨false,6347937083110⟩⟩, [
        ⟨⟨false,6322445144546⟩,⟨false,6324044240179⟩⟩,
        ⟨⟨true,498212840056⟩,⟨true,497729192702⟩⟩,
        ⟨⟨false,47648081042⟩,⟨false,47718111743⟩⟩, ⟨⟨true,4665802415⟩,⟨true,4656480710⟩⟩,
        ⟨⟨false,476932194⟩,⟨false,478128796⟩⟩, ⟨⟨true,49697994⟩,⟨true,49546953⟩⟩,
        ⟨⟨false,5254597⟩,⟨false,5273859⟩⟩, ⟨⟨true,565541⟩,⟨true,562656⟩⟩,
        ⟨⟨false,60759⟩,⟨false,61643⟩⟩, ⟨⟨true,6997⟩,⟨true,6342⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6346354993732⟩,⟨false,6347937083110⟩⟩,
        ⟨⟨true,500549535785⟩,⟨true,500066065794⟩⟩,
        ⟨⟨false,47887444568⟩,⟨false,47957597000⟩⟩, ⟨⟨true,4690697672⟩,⟨true,4681349194⟩⟩,
        ⟨⟨false,479569796⟩,⟨false,480770717⟩⟩, ⟨⟨true,49981197⟩,⟨true,49829534⟩⟩,
        ⟨⟨false,5285217⟩,⟨false,5304577⟩⟩, ⟨⟨true,568898⟩,⟨true,566000⟩⟩,
        ⟨⟨false,61125⟩,⟨false,62013⟩⟩, ⟨⟨true,7036⟩,⟨true,6382⟩⟩,
        ⟨⟨false,503⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6361814707969⟩,⟨false,6363401079554⟩⟩, [
        ⟨⟨false,6337852796517⟩,⟨false,6339456227830⟩⟩,
        ⟨⟨true,496949900109⟩,⟨true,496465183275⟩⟩,
        ⟨⟨false,47751897867⟩,⟨false,47822082369⟩⟩, ⟨⟨true,4657243693⟩,⟨true,4647903999⟩⟩,
        ⟨⟨false,477639805⟩,⟨false,478838343⟩⟩, ⟨⟨true,49639347⟩,⟨true,49488063⟩⟩,
        ⟨⟨false,5259453⟩,⟨false,5278781⟩⟩, ⟨⟨true,565159⟩,⟨true,562222⟩⟩,
        ⟨⟨false,60769⟩,⟨false,61701⟩⟩, ⟨⟨true,7013⟩,⟨true,6310⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6361814707969⟩,⟨false,6363401079554⟩⟩,
        ⟨⟨true,499282303748⟩,⟨true,498797766040⟩⟩,
        ⟨⟨false,47991616256⟩,⟨false,48061922567⟩⟩, ⟨⟨true,4682109526⟩,⟨true,4672743039⟩⟩,
        ⟨⟨false,480279853⟩,⟨false,481482714⟩⟩, ⟨⟨true,49922342⟩,⟨true,49770442⟩⟩,
        ⟨⟨false,5290089⟩,⟨false,5309515⟩⟩, ⟨⟨true,568512⟩,⟨true,565565⟩⟩,
        ⟨⟨false,61135⟩,⟨false,62072⟩⟩, ⟨⟨true,7052⟩,⟨true,6350⟩⟩,
        ⟨⟨false,487⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6371918732220⟩,⟨false,6373508343509⟩⟩, [
        ⟨⟨false,6347908897631⟩,⟨false,6349515606274⟩⟩,
        ⟨⟨true,495970838540⟩,⟨true,495485336428⟩⟩,
        ⟨⟨false,47847414040⟩,⟨false,47917724861⟩⟩, ⟨⟨true,4647906037⟩,⟨true,4638549019⟩⟩,
        ⟨⟨false,478554539⟩,⟨false,479755259⟩⟩, ⟨⟨true,49549575⟩,⟨true,49397987⟩⟩,
        ⟨⟨false,5268264⟩,⟨false,5287668⟩⟩, ⟨⟨true,564311⟩,⟨true,561325⟩⟩,
        ⟨⟨false,60830⟩,⟨false,61811⟩⟩, ⟨⟨true,7029⟩,⟨true,6278⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6371918732220⟩,⟨false,6373508343509⟩⟩,
        ⟨⟨true,498298557108⟩,⟨true,497813235430⟩⟩,
        ⟨⟨false,48087591384⟩,⟨false,48158024141⟩⟩, ⟨⟨true,4672726815⟩,⟨true,4663342970⟩⟩,
        ⟨⟨false,481199019⟩,⟨false,482404069⟩⟩, ⟨⟨true,49832134⟩,⟨true,49679929⟩⟩,
        ⟨⟨false,5298941⟩,⟨false,5318445⟩⟩, ⟨⟨true,567662⟩,⟨true,564663⟩⟩,
        ⟨⟨false,61197⟩,⟨false,62182⟩⟩, ⟨⟨true,7068⟩,⟨true,6318⟩⟩,
        ⟨⟨false,471⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6378467706427⟩,⟨false,6380059705410⟩⟩, [
        ⟨⟨false,6354416227748⟩,⟨false,6356025348891⟩⟩,
        ⟨⟨true,495236721042⟩,⟨true,494750644804⟩⟩,
        ⟨⟨false,47930360145⟩,⟨false,48000771898⟩⟩, ⟨⟨true,4638519765⟩,⟨true,4629146943⟩⟩,
        ⟨⟨false,479618339⟩,⟨false,480821365⟩⟩, ⟨⟨true,49428840⟩,⟨true,49276898⟩⟩,
        ⟨⟨false,5281968⟩,⟨false,5301461⟩⟩, ⟨⟨true,562772⟩,⟨true,559734⟩⟩,
        ⟨⟨false,60984⟩,⟨false,62014⟩⟩, ⟨⟨true,7033⟩,⟨true,6234⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6378467706427⟩,⟨false,6380059705410⟩⟩,
        ⟨⟨true,497559727000⟩,⟨true,497073831950⟩⟩,
        ⟨⟨false,48171071598⟩,⟨false,48241605466⟩⟩, ⟨⟨true,4663279912⟩,⟨true,4653880217⟩⟩,
        ⟨⟨false,482269710⟩,⟨false,483477080⟩⟩, ⟨⟨true,49710614⟩,⟨true,49558052⟩⟩,
        ⟨⟨false,5312738⟩,⟨false,5332327⟩⟩, ⟨⟨true,566111⟩,⟨true,563061⟩⟩,
        ⟨⟨false,61352⟩,⟨false,62386⟩⟩, ⟨⟨true,7072⟩,⟨true,6273⟩⟩,
        ⟨⟨false,455⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5230889752830⟩,⟨false,5237189702920⟩⟩, [
        ⟨⟨false,5199474346458⟩,⟨false,5205778987735⟩⟩,
        ⟨⟨true,571030287636⟩,⟨true,569904290160⟩⟩,
        ⟨⟨false,62550258984⟩,⟨false,62722245918⟩⟩, ⟨⟨true,6898701059⟩,⟨true,6874406061⟩⟩,
        ⟨⟨false,756507897⟩,⟨false,759783229⟩⟩, ⟨⟨true,83787913⟩,⟨true,83359758⟩⟩,
        ⟨⟨false,9197191⟩,⟨false,9251981⟩⟩, ⟨⟨true,1022932⟩,⟨true,1016003⟩⟩,
        ⟨⟨false,112359⟩,⟨false,113257⟩⟩, ⟨⟨true,12572⟩,⟨true,12425⟩⟩,
        ⟨⟨false,1355⟩,⟨false,1419⟩⟩, ⟨⟨true,182⟩,⟨true,127⟩⟩], [
        ⟨⟨false,5230889752830⟩,⟨false,5237189702920⟩⟩,
        ⟨⟨true,574485121406⟩,⟨true,573356936600⟩⟩,
        ⟨⟨false,62930215395⟩,⟨false,63102744497⟩⟩, ⟨⟨true,6940662275⟩,⟨true,6916273867⟩⟩,
        ⟨⟨false,761127275⟩,⟨false,764416669⟩⟩, ⟨⟨true,84300198⟩,⟨true,83870065⟩⟩,
        ⟨⟨false,9253641⟩,⟨false,9308689⟩⟩, ⟨⟨true,1029214⟩,⟨true,1022257⟩⟩,
        ⟨⟨false,113055⟩,⟨false,113954⟩⟩, ⟨⟨true,12650⟩,⟨true,12501⟩⟩,
        ⟨⟨false,1361⟩,⟨false,1428⟩⟩, ⟨⟨true,185⟩,⟨true,128⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8546103870723⟩,⟨false,8555904032517⟩⟩, [
        ⟨⟨false,8499550209836⟩,⟨false,8509361163545⟩⟩,
        ⟨⟨true,886825974879⟩,⟨true,885103103084⟩⟩,
        ⟨⟨false,92709734815⟩,⟨false,92964315431⟩⟩, ⟨⟨true,9799993652⟩,⟨true,9765298870⟩⟩,
        ⟨⟨false,1034094246⟩,⟨false,1038610522⟩⟩, ⟨⟨true,110630886⟩,⟨true,110059653⟩⟩,
        ⟨⟨false,11769662⟩,⟨false,11840587⟩⟩, ⟨⟨true,1272996⟩,⟨true,1264249⟩⟩,
        ⟨⟨false,136341⟩,⟨false,137467⟩⟩, ⟨⟨true,14941⟩,⟨true,14723⟩⟩,
        ⟨⟨false,1554⟩,⟨false,1671⟩⟩, ⟨⟨true,230⟩,⟨true,122⟩⟩], [
        ⟨⟨false,8546103870723⟩,⟨false,8555904032517⟩⟩,
        ⟨⟨true,891732534239⟩,⟨true,890006815832⟩⟩,
        ⟨⟨false,93229025092⟩,⟨false,93484332548⟩⟩, ⟨⟨true,9855386551⟩,⟨true,9820568741⟩⟩,
        ⟨⟨false,1040004898⟩,⟨false,1044539250⟩⟩, ⟨⟨true,111268290⟩,⟨true,110694577⟩⟩,
        ⟨⟨false,11838158⟩,⟨false,11909401⟩⟩, ⟨⟨true,1280450⟩,⟨true,1271671⟩⟩,
        ⟨⟨false,137149⟩,⟨false,138278⟩⟩, ⟨⟨true,15030⟩,⟨true,14811⟩⟩,
        ⟨⟨false,1560⟩,⟨false,1685⟩⟩, ⟨⟨true,233⟩,⟨true,124⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10629348185880⟩,⟨false,10641038476614⟩⟩, [
        ⟨⟨false,10575885931957⟩,⟨false,10587591824258⟩⟩,
        ⟨⟨true,1056014944617⟩,⟨true,1053981719511⟩⟩,
        ⟨⟨false,106479835123⟩,⟨false,106772714885⟩⟩,
        ⟨⟨true,10929765029⟩,⟨true,10890856530⟩⟩, ⟨⟨false,1126318813⟩,⟨false,1131270875⟩⟩,
        ⟨⟨true,118248726⟩,⟨true,117634095⟩⟩, ⟨⟨false,12393176⟩,⟨false,12468339⟩⟩,
        ⟨⟨true,1324855⟩,⟨true,1315681⟩⟩, ⟨⟨false,140572⟩,⟨false,141781⟩⟩,
        ⟨⟨true,15322⟩,⟨true,15050⟩⟩, ⟨⟨false,1558⟩,⟨false,1724⟩⟩, ⟨⟨true,262⟩,⟨true,106⟩⟩], [
        ⟨⟨false,10629348185880⟩,⟨false,10641038476614⟩⟩,
        ⟨⟨true,1061486360927⟩,⟨true,1059450139336⟩⟩,
        ⟨⟨false,107045396012⟩,⟨false,107339060228⟩⟩,
        ⟨⟨true,10988966712⟩,⟨true,10949926657⟩⟩, ⟨⟨false,1132542305⟩,⟨false,1137513463⟩⟩,
        ⟨⟨true,118912052⟩,⟨true,118294829⟩⟩, ⟨⟨false,12463806⟩,⟨false,12539300⟩⟩,
        ⟨⟨true,1332488⟩,⟨true,1323276⟩⟩, ⟨⟨false,141395⟩,⟨false,142604⟩⟩,
        ⟨⟨true,15413⟩,⟨true,15138⟩⟩, ⟨⟨false,1564⟩,⟨false,1738⟩⟩, ⟨⟨true,265⟩,⟨true,108⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11927308555572⟩,⟨false,11939983827612⟩⟩, [
        ⟨⟨false,11870913072977⟩,⟨false,11883607053700⟩⟩,
        ⟨⟨true,1143037824923⟩,⟨true,1140845844032⟩⟩,
        ⟨⟨false,112327934022⟩,⟨false,112637881699⟩⟩,
        ⟨⟨true,11326514612⟩,⟨true,11286011238⟩⟩, ⟨⟨false,1153114029⟩,⟨false,1158204938⟩⟩,
        ⟨⟨true,120083552⟩,⟨true,119457303⟩⟩, ⟨⟨false,12517631⟩,⟨false,12593765⟩⟩,
        ⟨⟨true,1333474⟩,⟨true,1324187⟩⟩, ⟨⟨false,141133⟩,⟨false,142397⟩⟩,
        ⟨⟨true,15388⟩,⟨true,15065⟩⟩, ⟨⟨false,1542⟩,⟨false,1756⟩⟩, ⟨⟨true,294⟩,⟨true,90⟩⟩], [
        ⟨⟨false,11927308555572⟩,⟨false,11939983827612⟩⟩,
        ⟨⟨true,1148707451660⟩,⟨true,1146512462523⟩⟩,
        ⟨⟨false,112906934740⟩,⟨false,113217683044⟩⟩,
        ⟨⟨true,11386632958⟩,⟨true,11345995855⟩⟩, ⟨⟨false,1159399957⟩,⟨false,1164510180⟩⟩,
        ⟨⟨true,120751174⟩,⟨true,120122316⟩⟩, ⟨⟨false,12588554⟩,⟨false,12665023⟩⟩,
        ⟨⟨true,1341126⟩,⟨true,1331801⟩⟩, ⟨⟨false,141958⟩,⟨false,143221⟩⟩,
        ⟨⟨true,15479⟩,⟨true,15153⟩⟩, ⟨⟨false,1548⟩,⟨false,1770⟩⟩, ⟨⟨true,297⟩,⟨true,92⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12729125562009⟩,⟨false,12742290348360⟩⟩, [
        ⟨⟨false,12671606538984⟩,⟨false,12684791759036⟩⟩,
        ⟨⟨true,1185341294503⟩,⟨true,1183069304270⟩⟩,
        ⟨⟨false,114568079096⟩,⟨false,114885231871⟩⟩,
        ⟨⟨true,11446612249⟩,⟨true,11405561515⟩⟩, ⟨⟨false,1159530254⟩,⟨false,1164659576⟩⟩,
        ⟨⟨true,120432364⟩,⟨true,119803511⟩⟩, ⟨⟨false,12536393⟩,⟨false,12612729⟩⟩,
        ⟨⟨true,1334531⟩,⟨true,1325187⟩⟩, ⟨⟨false,141164⟩,⟨false,142478⟩⟩,
        ⟨⟨true,15420⟩,⟨true,15049⟩⟩, ⟨⟨false,1526⟩,⟨false,1788⟩⟩, ⟨⟨true,326⟩,⟨true,74⟩⟩], [
        ⟨⟨false,12729125562009⟩,⟨false,12742290348360⟩⟩,
        ⟨⟨true,1191070871562⟩,⟨true,1188795883077⟩⟩,
        ⟨⟨false,115150297882⟩,⟨false,115468255276⟩⟩,
        ⟨⟨true,11506904711⟩,⟨true,11465719782⟩⟩, ⟨⟨false,1165825602⟩,⟨false,1170974272⟩⟩,
        ⟨⟨true,121100503⟩,⟨true,120469040⟩⟩, ⟨⟨false,12607343⟩,⟨false,12684014⟩⟩,
        ⟨⟨true,1342184⟩,⟨true,1332803⟩⟩, ⟨⟨false,141990⟩,⟨false,143302⟩⟩,
        ⟨⟨true,15511⟩,⟨true,15137⟩⟩, ⟨⟨false,1532⟩,⟨false,1802⟩⟩, ⟨⟨true,329⟩,⟨true,76⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13220238863661⟩,⟨false,13233630649314⟩⟩, [
        ⟨⟨false,13162354252454⟩,⟨false,13175767291429⟩⟩,
        ⟨⟨true,1204182144324⟩,⟨true,1201870167751⟩⟩,
        ⟨⟨false,115296747409⟩,⟨false,115616710426⟩⟩,
        ⟨⟨true,11475326570⟩,⟨true,11434114364⟩⟩, ⟨⟨false,1160660637⟩,⟨false,1165798494⟩⟩,
        ⟨⟨true,120477987⟩,⟨true,119848675⟩⟩, ⟨⟨false,12538193⟩,⟨false,12614592⟩⟩,
        ⟨⟨true,1334631⟩,⟨true,1325237⟩⟩, ⟨⟨false,141148⟩,⟨false,142510⟩⟩,
        ⟨⟨true,15452⟩,⟨true,15033⟩⟩, ⟨⟨false,1510⟩,⟨false,1820⟩⟩, ⟨⟨true,358⟩,⟨true,58⟩⟩], [
        ⟨⟨false,13220238863661⟩,⟨false,13233630649314⟩⟩,
        ⟨⟨true,1209926040819⟩,⟨true,1207611071976⟩⟩,
        ⟨⟨false,115879533335⟩,⟨false,116200301797⟩⟩,
        ⟨⟨true,11535641777⟩,⟨true,11494295296⟩⟩, ⟨⟨false,1166956901⟩,⟨false,1172114108⟩⟩,
        ⟨⟨true,121146163⟩,⟨true,120514241⟩⟩, ⟨⟨false,12609146⟩,⟨false,12685880⟩⟩,
        ⟨⟨true,1342284⟩,⟨true,1332853⟩⟩, ⟨⟨false,141974⟩,⟨false,143334⟩⟩,
        ⟨⟨true,15543⟩,⟨true,15121⟩⟩, ⟨⟨false,1516⟩,⟨false,1834⟩⟩, ⟨⟨true,361⟩,⟨true,60⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13518489055976⟩,⟨false,13531974489502⟩⟩, [
        ⟨⟨false,13460516967979⟩,⟨false,13474023964581⟩⟩,
        ⟨⟨true,1211300438817⟩,⟨true,1208968400605⟩⟩,
        ⟨⟨false,115470887561⟩,⟨false,115791801264⟩⟩,
        ⟨⟨true,11479749932⟩,⟨true,11438501651⟩⟩, ⟨⟨false,1160773721⟩,⟨false,1165912866⟩⟩,
        ⟨⟨true,120481021⟩,⟨true,119851630⟩⟩, ⟨⟨false,12538249⟩,⟨false,12614697⟩⟩,
        ⟨⟨true,1334663⟩,⟨true,1325221⟩⟩, ⟨⟨false,141132⟩,⟨false,142542⟩⟩,
        ⟨⟨true,15484⟩,⟨true,15017⟩⟩, ⟨⟨false,1494⟩,⟨false,1852⟩⟩, ⟨⟨true,390⟩,⟨true,42⟩⟩], [
        ⟨⟨false,13518489055976⟩,⟨false,13531974489502⟩⟩,
        ⟨⟨true,1217046537623⟩,⟨true,1214711508567⟩⟩,
        ⟨⟨false,116053730291⟩,⟨false,116375449575⟩⟩,
        ⟨⟨true,11540066639⟩,⟨true,11498684077⟩⟩, ⟨⟨false,1167070025⟩,⟨false,1172228520⟩⟩,
        ⟨⟨true,121149198⟩,⟨true,120517197⟩⟩, ⟨⟨false,12609202⟩,⟨false,12685985⟩⟩,
        ⟨⟨true,1342316⟩,⟨true,1332837⟩⟩, ⟨⟨false,141958⟩,⟨false,143366⟩⟩,
        ⟨⟨true,15575⟩,⟨true,15105⟩⟩, ⟨⟨false,1500⟩,⟨false,1866⟩⟩, ⟨⟨true,393⟩,⟨true,44⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13698075010891⟩,⟨false,13711590226587⟩⟩, [
        ⟨⟨false,13640093631777⟩,⟨false,13653630474241⟩⟩,
        ⟨⟨true,1212966755367⟩,⟨true,1210624415813⟩⟩,
        ⟨⟨false,115489297104⟩,⟨false,115810427403⟩⟩,
        ⟨⟨true,11479979152⟩,⟨true,11438726886⟩⟩, ⟨⟨false,1160776615⟩,⟨false,1165915866⟩⟩,
        ⟨⟨true,120481088⟩,⟨true,119851648⟩⟩, ⟨⟨false,12538233⟩,⟨false,12614729⟩⟩,
        ⟨⟨true,1334695⟩,⟨true,1325205⟩⟩, ⟨⟨false,141116⟩,⟨false,142574⟩⟩,
        ⟨⟨true,15516⟩,⟨true,15001⟩⟩, ⟨⟨false,1478⟩,⟨false,1884⟩⟩, ⟨⟨true,422⟩,⟨true,26⟩⟩], [
        ⟨⟨false,13698075010891⟩,⟨false,13711590226587⟩⟩,
        ⟨⟨true,1218712967794⟩,⟨true,1216367637387⟩⟩,
        ⟨⟨false,116072141301⟩,⟨false,116394077196⟩⟩,
        ⟨⟨true,11540295878⟩,⟨true,11498909332⟩⟩, ⟨⟨false,1167072919⟩,⟨false,1172231520⟩⟩,
        ⟨⟨true,121149265⟩,⟨true,120517215⟩⟩, ⟨⟨false,12609186⟩,⟨false,12686017⟩⟩,
        ⟨⟨true,1342348⟩,⟨true,1332821⟩⟩, ⟨⟨false,141942⟩,⟨false,143398⟩⟩,
        ⟨⟨true,15607⟩,⟨true,15089⟩⟩, ⟨⟨false,1484⟩,⟨false,1898⟩⟩, ⟨⟨true,425⟩,⟨true,28⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13805282832968⟩,⟨false,13818814828364⟩⟩, [
        ⟨⟨false,13747298916681⟩,⟨false,13760852564700⟩⟩,
        ⟨⟨true,1212388912306⟩,⟨true,1210040620479⟩⟩,
        ⟨⟨false,115494309378⟩,⟨false,115815511891⟩⟩,
        ⟨⟨true,11479930245⟩,⟨true,11438676947⟩⟩, ⟨⟨false,1160777110⟩,⟨false,1165916419⟩⟩,
        ⟨⟨true,120481103⟩,⟨true,119851615⟩⟩, ⟨⟨false,12538217⟩,⟨false,12614761⟩⟩,
        ⟨⟨true,1334712⟩,⟨true,1325174⟩⟩, ⟨⟨false,141100⟩,⟨false,142606⟩⟩,
        ⟨⟨true,15533⟩,⟨true,14970⟩⟩, ⟨⟨false,1462⟩,⟨false,1916⟩⟩, ⟨⟨true,439⟩,⟨false,5⟩⟩], [
        ⟨⟨false,13805282832968⟩,⟨false,13818814828364⟩⟩,
        ⟨⟨true,1218135099907⟩,⟨true,1215783817454⟩⟩,
        ⟨⟨false,116077153833⟩,⟨false,116399161947⟩⟩,
        ⟨⟨true,11540246969⟩,⟨true,11498859388⟩⟩, ⟨⟨false,1167073414⟩,⟨false,1172232073⟩⟩,
        ⟨⟨true,121149280⟩,⟨true,120517182⟩⟩, ⟨⟨false,12609170⟩,⟨false,12686049⟩⟩,
        ⟨⟨true,1342365⟩,⟨true,1332790⟩⟩, ⟨⟨false,141926⟩,⟨false,143430⟩⟩,
        ⟨⟨true,15624⟩,⟨true,15058⟩⟩, ⟨⟨false,1468⟩,⟨false,1930⟩⟩, ⟨⟨true,442⟩,⟨false,3⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13868733590221⟩,⟨false,13882285556682⟩⟩, [
        ⟨⟨false,13810736170952⟩,⟨false,13824309857879⟩⟩,
        ⟨⟨true,1211111527425⟩,⟨true,1208759264965⟩⟩,
        ⟨⟨false,115521169591⟩,⟨false,115842521269⟩⟩,
        ⟨⟨true,11479342795⟩,⟨true,11438084640⟩⟩, ⟨⟨false,1160790393⟩,⟨false,1165929882⟩⟩,
        ⟨⟨true,120480818⟩,⟨true,119851276⟩⟩, ⟨⟨false,12538203⟩,⟨false,12614795⟩⟩,
        ⟨⟨true,1334728⟩,⟨true,1325142⟩⟩, ⟨⟨false,141084⟩,⟨false,142638⟩⟩,
        ⟨⟨true,15549⟩,⟨true,14938⟩⟩, ⟨⟨false,1446⟩,⟨false,1948⟩⟩, ⟨⟨true,455⟩,⟨false,37⟩⟩], [
        ⟨⟨false,13868733590221⟩,⟨false,13882285556682⟩⟩,
        ⟨⟨true,1216857419656⟩,⟨true,1214502167355⟩⟩,
        ⟨⟨false,116104020731⟩,⟨false,116426178009⟩⟩,
        ⟨⟨true,11539659364⟩,⟨true,11498266925⟩⟩, ⟨⟨false,1167086700⟩,⟨false,1172245539⟩⟩,
        ⟨⟨true,121148995⟩,⟨true,120516843⟩⟩, ⟨⟨false,12609156⟩,⟨false,12686083⟩⟩,
        ⟨⟨true,1342381⟩,⟨true,1332758⟩⟩, ⟨⟨false,141910⟩,⟨false,143462⟩⟩,
        ⟨⟨true,15640⟩,⟨true,15026⟩⟩, ⟨⟨false,1452⟩,⟨false,1962⟩⟩, ⟨⟨true,458⟩,⟨false,35⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13905967512200⟩,⟨false,13919537256727⟩⟩, [
        ⟨⟨false,13847946929009⟩,⟨false,13861538463371⟩⟩,
        ⟨⟨true,1209810575068⟩,⟨true,1207455547022⟩⟩,
        ⟨⟨false,115567325107⟩,⟨false,115888852328⟩⟩,
        ⟨⟨true,11477681489⟩,⟨true,11436414383⟩⟩, ⟨⟨false,1160851001⟩,⟨false,1165990955⟩⟩,
        ⟨⟨true,120478599⟩,⟨true,119848992⟩⟩, ⟨⟨false,12538261⟩,⟨false,12614903⟩⟩,
        ⟨⟨true,1334744⟩,⟨true,1325110⟩⟩, ⟨⟨false,141068⟩,⟨false,142670⟩⟩,
        ⟨⟨true,15565⟩,⟨true,14906⟩⟩, ⟨⟨false,1430⟩,⟨false,1980⟩⟩, ⟨⟨true,471⟩,⟨false,69⟩⟩], [
        ⟨⟨false,13905967512200⟩,⟨false,13919537256727⟩⟩,
        ⟨⟨true,1215555633610⟩,⟨true,1213197616759⟩⟩,
        ⟨⟨false,116150206678⟩,⟨false,116472539504⟩⟩,
        ⟨⟨true,11537996933⟩,⟨true,11496595545⟩⟩, ⟨⟨false,1167147351⟩,⟨false,1172306655⟩⟩,
        ⟨⟨true,121146775⟩,⟨true,120514557⟩⟩, ⟨⟨false,12609214⟩,⟨false,12686191⟩⟩,
        ⟨⟨true,1342397⟩,⟨true,1332726⟩⟩, ⟨⟨false,141894⟩,⟨false,143494⟩⟩,
        ⟨⟨true,15656⟩,⟨true,14994⟩⟩, ⟨⟨false,1436⟩,⟨false,1994⟩⟩, ⟨⟨true,474⟩,⟨false,67⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13927631200413⟩,⟨false,13941214911087⟩⟩, [
        ⟨⟨false,13869583433416⟩,⟨false,13883188988077⟩⟩,
        ⟨⟨true,1208731647869⟩,⟨true,1206374651411⟩⟩,
        ⟨⟨false,115621519009⟩,⟨false,115943215325⟩⟩,
        ⟨⟨true,11474939396⟩,⟨true,11433660331⟩⟩, ⟨⟨false,1160990728⟩,⟨false,1166131497⟩⟩,
        ⟨⟨true,120471452⟩,⟨true,119841746⟩⟩, ⟨⟨false,12538606⟩,⟨false,12615301⟩⟩,
        ⟨⟨true,1334750⟩,⟨true,1325067⟩⟩, ⟨⟨false,141052⟩,⟨false,142702⟩⟩,
        ⟨⟨true,15581⟩,⟨true,14874⟩⟩, ⟨⟨false,1414⟩,⟨false,2012⟩⟩, ⟨⟨true,487⟩,⟨false,101⟩⟩], [
        ⟨⟨false,13927631200413⟩,⟨false,13941214911087⟩⟩,
        ⟨⟨true,1214475331032⟩,⟨true,1212115346661⟩⟩,
        ⟨⟨false,116204470672⟩,⟨false,116526972631⟩⟩,
        ⟨⟨true,11535251244⟩,⟨true,11493837889⟩⟩, ⟨⟨false,1167287263⟩,⟨false,1172447384⟩⟩,
        ⟨⟨true,121139614⟩,⟨true,120507301⟩⟩, ⟨⟨false,12609560⟩,⟨false,12686590⟩⟩,
        ⟨⟨true,1342403⟩,⟨true,1332683⟩⟩, ⟨⟨false,141878⟩,⟨false,143526⟩⟩,
        ⟨⟨true,15672⟩,⟨true,14962⟩⟩, ⟨⟨false,1420⟩,⟨false,2026⟩⟩, ⟨⟨true,490⟩,⟨false,99⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13940128542130⟩,⟨false,13953722455414⟩⟩, [
        ⟨⟨false,13882054356654⟩,⟨false,13895670149592⟩⟩,
        ⟨⟨true,1207922937606⟩,⟨true,1205564512417⟩⟩,
        ⟨⟨false,115674189511⟩,⟨false,115996033946⟩⟩,
        ⟨⟨true,11471493963⟩,⟨true,11430201615⟩⟩, ⟨⟨false,1161217080⟩,⟨false,1166358984⟩⟩,
        ⟨⟨true,120456537⟩,⟨true,119826697⟩⟩, ⟨⟨false,12539572⟩,⟨false,12616320⟩⟩,
        ⟨⟨true,1334709⟩,⟨true,1324977⟩⟩, ⟨⟨false,141036⟩,⟨false,142734⟩⟩,
        ⟨⟨true,15597⟩,⟨true,14842⟩⟩, ⟨⟨false,1398⟩,⟨false,2044⟩⟩, ⟨⟨true,503⟩,⟨false,133⟩⟩], [
        ⟨⟨false,13940128542130⟩,⟨false,13953722455414⟩⟩,
        ⟨⟨true,1213664892567⟩,⟨true,1211303480056⟩⟩,
        ⟨⟨false,116257254718⟩,⟨false,116579904879⟩⟩,
        ⟨⟨true,11531798316⟩,⟨true,11490371668⟩⟩, ⟨⟨false,1167514112⟩,⟨false,1172675368⟩⟩,
        ⟨⟨true,121124668⟩,⟨true,120492218⟩⟩, ⟨⟨false,12610528⟩,⟨false,12687613⟩⟩,
        ⟨⟨true,1342362⟩,⟨true,1332592⟩⟩, ⟨⟨false,141862⟩,⟨false,143558⟩⟩,
        ⟨⟨true,15688⟩,⟨true,14930⟩⟩, ⟨⟨false,1404⟩,⟨false,2058⟩⟩, ⟨⟨true,506⟩,⟨false,131⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13947276706466⟩,⟨false,13960877714871⟩⟩, [
        ⟨⟨false,13889179630203⟩,⟨false,13902802538235⟩⟩,
        ⟨⟨true,1207353585168⟩,⟨true,1204994127144⟩⟩,
        ⟨⟨false,115719815872⟩,⟨false,116041782579⟩⟩,
        ⟨⟨true,11467826980⟩,⟨true,11426521460⟩⟩, ⟨⟨false,1161512645⟩,⟨false,1166655898⟩⟩,
        ⟨⟨true,120432665⟩,⟨true,119802652⟩⟩, ⟨⟨false,12541487⟩,⟨false,12618293⟩⟩,
        ⟨⟨true,1334576⟩,⟨true,1324794⟩⟩, ⟨⟨false,141024⟩,⟨false,142770⟩⟩,
        ⟨⟨true,15613⟩,⟨true,14810⟩⟩, ⟨⟨false,1382⟩,⟨false,2076⟩⟩, ⟨⟨true,519⟩,⟨false,165⟩⟩], [
        ⟨⟨false,13947276706466⟩,⟨false,13960877714871⟩⟩,
        ⟨⟨true,1213093700335⟩,⟨true,1210731255017⟩⟩,
        ⟨⟨false,116303029373⟩,⟨false,116625801943⟩⟩,
        ⟨⟨true,11528119347⟩,⟨true,11486679504⟩⟩, ⟨⟨false,1167810650⟩,⟨false,1172973258⟩⟩,
        ⟨⟨true,121100717⟩,⟨true,120468090⟩⟩, ⟨⟨false,12612447⟩,⟨false,12689594⟩⟩,
        ⟨⟨true,1342229⟩,⟨true,1332407⟩⟩, ⟨⟨false,141850⟩,⟨false,143594⟩⟩,
        ⟨⟨true,15704⟩,⟨true,14898⟩⟩, ⟨⟨false,1388⟩,⟨false,2090⟩⟩, ⟨⟨true,522⟩,⟨false,163⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13951330513247⟩,⟨false,13964936277885⟩⟩, [
        ⟨⟨false,13893215102869⟩,⟨false,13906842776098⟩⟩,
        ⟨⟨true,1206970050213⟩,⟨true,1204609859696⟩⟩,
        ⟨⟨false,115756342985⟩,⟨false,116078406766⟩⟩,
        ⟨⟨true,11464341059⟩,⟨true,11423023430⟩⟩, ⟨⟨false,1161846003⟩,⟨false,1166990711⟩⟩,
        ⟨⟨true,120400740⟩,⟨true,119770518⟩⟩, ⟨⟨false,12544531⟩,⟨false,12621402⟩⟩,
        ⟨⟨true,1334305⟩,⟨true,1324472⟩⟩, ⟨⟨false,141029⟩,⟨false,142823⟩⟩,
        ⟨⟨true,15629⟩,⟨true,14778⟩⟩, ⟨⟨false,1366⟩,⟨false,2108⟩⟩, ⟨⟨true,535⟩,⟨false,197⟩⟩], [
        ⟨⟨false,13951330513247⟩,⟨false,13964936277885⟩⟩,
        ⟨⟨true,1212708415625⟩,⟨true,1210345237336⟩⟩,
        ⟨⟨false,116339723824⟩,⟨false,116662593645⟩⟩,
        ⟨⟨true,11524617392⟩,⟨true,11483165408⟩⟩, ⟨⟨false,1168145550⟩,⟨false,1173309612⟩⟩,
        ⟨⟨true,121068644⟩,⟨true,120435808⟩⟩, ⟨⟨false,12615507⟩,⟨false,12692717⟩⟩,
        ⟨⟨true,1341956⟩,⟨true,1332084⟩⟩, ⟨⟨false,141855⟩,⟨false,143647⟩⟩,
        ⟨⟨true,15720⟩,⟨true,14866⟩⟩, ⟨⟨false,1372⟩,⟨false,2122⟩⟩, ⟨⟨true,538⟩,⟨false,195⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13953609927156⟩,⟨false,13967218788312⟩⟩, [
        ⟨⟨false,13895480663746⟩,⟨false,13909111435666⟩⟩,
        ⟨⟨true,1206720268717⟩,⟨true,1204359569901⟩⟩,
        ⟨⟨false,115783924630⟩,⟨false,116106063311⟩⟩,
        ⟨⟨true,11461290699⟩,⟨true,11419962575⟩⟩, ⟨⟨false,1162183866⟩,⟨false,1167330017⟩⟩,
        ⟨⟨true,120363279⟩,⟨true,119732827⟩⟩, ⟨⟨false,12548670⟩,⟨false,12625615⟩⟩,
        ⟨⟨true,1333866⟩,⟨true,1323981⟩⟩, ⟨⟨false,141056⟩,⟨false,142898⟩⟩,
        ⟨⟨true,15645⟩,⟨true,14746⟩⟩, ⟨⟨false,1350⟩,⟨false,2140⟩⟩, ⟨⟨true,551⟩,⟨false,229⟩⟩], [
        ⟨⟨false,13953609927156⟩,⟨false,13967218788312⟩⟩,
        ⟨⟨true,1212457102029⟩,⟨true,1210093414626⟩⟩,
        ⟨⟨false,116367475181⟩,⟨false,116690420111⟩⟩,
        ⟨⟨true,11521548203⟩,⟨true,11480085686⟩⟩, ⟨⟨false,1168485505⟩,⟨false,1173651016⟩⟩,
        ⟨⟨true,121030951⟩,⟨true,120397884⟩⟩, ⟨⟨false,12619674⟩,⟨false,12696956⟩⟩,
        ⟨⟨true,1341514⟩,⟨true,1331591⟩⟩, ⟨⟨false,141882⟩,⟨false,143722⟩⟩,
        ⟨⟨true,15736⟩,⟨true,14834⟩⟩, ⟨⟨false,1356⟩,⟨false,2154⟩⟩, ⟨⟨true,554⟩,⟨false,227⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,314146179365⟩,⟨false,323963247470⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,314146179365⟩,⟨false,323963247470⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z72B0
