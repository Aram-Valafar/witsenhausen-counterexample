import Discharge.CalEarly.P3Z105D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z105B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z105D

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

private def midA : Iv := ⟨⟨false,22762379047040⟩,⟨false,22764419066828⟩⟩
private def halfA : Iv := ⟨⟨false,4017501944309⟩,⟨false,4017565409052⟩⟩
private def midB : Iv := ⟨⟨false,30775968109883⟩,⟨false,30777019852147⟩⟩
private def halfB : Iv := ⟨⟨false,3995035376269⟩,⟨false,3996087118533⟩⟩
private def midDiff : Iv := ⟨⟨true,8013589062845⟩,⟨true,8012600785318⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142711509180⟩,⟨true,4142652250251⟩⟩,
    ⟨⟨false,132083266841⟩,⟨false,132084198404⟩⟩, ⟨⟨false,1183201757⟩,⟨false,1183292721⟩⟩,
    ⟨⟨true,13609820⟩,⟨true,13609684⟩⟩, ⟨⟨true,1051152⟩,⟨true,1051059⟩⟩,
    ⟨⟨false,10865⟩,⟨false,10870⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142655471954⟩,⟨false,4142708323168⟩⟩,
    ⟨⟨false,126711679551⟩,⟨false,126747720804⟩⟩, ⟨⟨false,1361754420⟩,⟨false,1362429625⟩⟩,
    ⟨⟨true,10733732⟩,⟨true,10720666⟩⟩, ⟨⟨true,1136867⟩,⟨true,1135558⟩⟩,
    ⟨⟨false,3594⟩,⟨false,3618⟩⟩, ⟨⟨false,1611⟩,⟨false,1620⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1861071505552⟩,⟨false,1861686090245⟩⟩, [
        ⟨⟨false,1849382668449⟩,⟨false,1850004024430⟩⟩,
        ⟨⟨true,207531975755⟩,⟨true,207355382334⟩⟩,
        ⟨⟨false,23280956706⟩,⟨false,23313024329⟩⟩, ⟨⟨true,2622458019⟩,⟨true,2617449764⟩⟩,
        ⟨⟨false,294674138⟩,⟨false,295398975⟩⟩, ⟨⟨true,33319109⟩,⟨true,33218873⟩⟩,
        ⟨⟨false,3749715⟩,⟨false,3763187⟩⟩, ⟨⟨true,425598⟩,⟨true,423801⟩⟩,
        ⟨⟨false,47947⟩,⟨false,48208⟩⟩, ⟨⟨true,5488⟩,⟨true,5411⟩⟩,
        ⟨⟨false,592⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1861071505552⟩,⟨false,1861686090245⟩⟩,
        ⟨⟨true,208846091477⟩,⟨true,208669554453⟩⟩,
        ⟨⟨false,23428908204⟩,⟨false,23461050322⟩⟩, ⟨⟨true,2639154542⟩,⟨true,2634128604⟩⟩,
        ⟨⟨false,296556852⟩,⟨false,297284751⟩⟩, ⟨⟨true,33532375⟩,⟨true,33431671⟩⟩,
        ⟨⟨false,3773797⟩,⟨false,3787334⟩⟩, ⟨⟨true,428339⟩,⟨true,426528⟩⟩,
        ⟨⟨false,48258⟩,⟨false,48520⟩⟩, ⟨⟨true,5524⟩,⟨true,5447⟩⟩,
        ⟨⟨false,595⟩,⟨false,651⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3213043578083⟩,⟨false,3214053116987⟩⟩, [
        ⟨⟨false,3194912139329⟩,⟨false,3195933257322⟩⟩,
        ⟨⟨true,338968201192⟩,⟨true,338674860555⟩⟩,
        ⟨⟨false,36120815393⟩,⟨false,36172067633⟩⟩, ⟨⟨true,3882818351⟩,⟨true,3875153068⟩⟩,
        ⟨⟨false,418090600⟩,⟨false,419154182⟩⟩, ⟨⟨true,45492288⟩,⟨true,45350892⟩⟩,
        ⟨⟨false,4944366⟩,⟨false,4962708⟩⟩, ⟨⟨true,544015⟩,⟨true,541625⟩⟩,
        ⟨⟨false,59569⟩,⟨false,59936⟩⟩, ⟨⟨true,6672⟩,⟨true,6538⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,131⟩,⟨true,33⟩⟩], [
        ⟨⟨false,3213043578083⟩,⟨false,3214053116987⟩⟩,
        ⟨⟨true,340913314059⟩,⟨true,340620109846⟩⟩,
        ⟨⟨false,36330693984⟩,⟨false,36382052030⟩⟩, ⟨⟨true,3905609458⟩,⟨true,3897919490⟩⟩,
        ⟨⟨false,420572776⟩,⟨false,421640505⟩⟩, ⟨⟨true,45764834⟩,⟨true,45622823⟩⟩,
        ⟨⟨false,4974289⟩,⟨false,4992716⟩⟩, ⟨⟨true,547336⟩,⟨true,544930⟩⟩,
        ⟨⟨false,59936⟩,⟨false,60306⟩⟩, ⟨⟨true,6716⟩,⟨true,6581⟩⟩,
        ⟨⟨false,685⟩,⟨false,791⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4187025520090⟩,⟨false,4188282527680⟩⟩, [
        ⟨⟨false,4165531791413⟩,⟨false,4166803600192⟩⟩,
        ⟨⟨true,419608553280⟩,⟨true,419238360691⟩⟩,
        ⟨⟨false,42824859353⟩,⟨false,42887290140⟩⟩, ⟨⟨true,4443440401⟩,⟨true,4434433396⟩⟩,
        ⟨⟨false,464863918⟩,⟨false,466074803⟩⟩, ⟨⟨true,49428891⟩,⟨true,49272108⟩⟩,
        ⟨⟨false,5273865⟩,⟨false,5293791⟩⟩, ⟨⟨true,571941⟩,⟨true,569364⟩⟩,
        ⟨⟨false,61887⟩,⟨false,62317⟩⟩, ⟨⟨true,6898⟩,⟨true,6712⟩⟩,
        ⟨⟨false,674⟩,⟨false,828⟩⟩, ⟨⟨true,163⟩,⟨true,17⟩⟩], [
        ⟨⟨false,4187025520090⟩,⟨false,4188282527680⟩⟩,
        ⟨⟨true,421834101786⟩,⟨true,421464108597⟩⟩,
        ⟨⟨false,43058196557⟩,⟨false,43120745511⟩⟩, ⟨⟨true,4468200722⟩,⟨true,4459166474⟩⟩,
        ⟨⟨false,467511362⟩,⟨false,468726740⟩⟩, ⟨⟨true,49715400⟩,⟨true,49557955⟩⟩,
        ⟨⟨false,5304966⟩,⟨false,5324977⟩⟩, ⟨⟨true,575359⟩,⟨true,572769⟩⟩,
        ⟨⟨false,62265⟩,⟨false,62696⟩⟩, ⟨⟨true,6942⟩,⟨true,6756⟩⟩,
        ⟨⟨false,678⟩,⟨false,833⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4882870682503⟩,⟨false,4884278044094⟩⟩, [
        ⟨⟨false,4859745260000⟩,⟨false,4861169453750⟩⟩,
        ⟨⟨true,467099838311⟩,⟨true,466679138792⟩⟩,
        ⟨⟨false,46079186118⟩,⟨false,46147914614⟩⟩, ⟨⟨true,4668148135⟩,⟨true,4658506663⟩⟩,
        ⟨⟨false,480348544⟩,⟨false,481617583⟩⟩, ⟨⟨true,50507825⟩,⟨true,50345963⟩⟩,
        ⟨⟨false,5348577⟩,⟨false,5368963⟩⟩, ⟨⟨true,577216⟩,⟨true,574560⟩⟩,
        ⟨⟨false,62230⟩,⟨false,62710⟩⟩, ⟨⟨true,6947⟩,⟨true,6713⟩⟩,
        ⟨⟨false,658⟩,⟨false,860⟩⟩, ⟨⟨true,195⟩,⟨true,1⟩⟩], [
        ⟨⟨false,4882870682503⟩,⟨false,4884278044094⟩⟩,
        ⟨⟨true,469437697355⟩,⟨true,469017235807⟩⟩,
        ⟨⟨false,46320287274⟩,⟨false,46389138467⟩⟩, ⟨⟨true,4693447726⟩,⟨true,4683778176⟩⟩,
        ⟨⟨false,483033460⟩,⟨false,484307084⟩⟩, ⟨⟨true,50796960⟩,⟨true,50634427⟩⟩,
        ⟨⟨false,5379862⟩,⟨false,5400332⟩⟩, ⟨⟨true,580646⟩,⟨true,577978⟩⟩,
        ⟨⟨false,62608⟩,⟨false,63090⟩⟩, ⟨⟨true,6991⟩,⟨true,6757⟩⟩,
        ⟨⟨false,662⟩,⟨false,865⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5375877405782⟩,⟨false,5377372579655⟩⟩, [
        ⟨⟨false,5352038345462⟩,⟨false,5353551538166⟩⟩,
        ⟨⟨true,493521534483⟩,⟨true,493067626438⟩⟩,
        ⟨⟨false,47502528149⟩,⟨false,47574636890⟩⟩, ⟨⟨true,4745658955⟩,⟨true,4735744776⟩⟩,
        ⟨⟨false,484564424⟩,⟨false,485853418⟩⟩, ⟨⟨true,50740630⟩,⟨true,50577355⟩⟩,
        ⟨⟨false,5361330⟩,⟨false,5381842⟩⟩, ⟨⟨true,577953⟩,⟨true,575244⟩⟩,
        ⟨⟨false,62245⟩,⟨false,62773⟩⟩, ⟨⟨true,6979⟩,⟨true,6697⟩⟩,
        ⟨⟨false,642⟩,⟨false,892⟩⟩, ⟨⟨true,227⟩,⟨false,15⟩⟩], [
        ⟨⟨false,5375877405782⟩,⟨false,5377372579655⟩⟩,
        ⟨⟨true,495898100168⟩,⟨true,495444449238⟩⟩,
        ⟨⟨false,47745743083⟩,⟨false,47817976021⟩⟩, ⟨⟨true,4771074797⟩,⟨true,4761132312⟩⟩,
        ⟨⟨false,487255742⟩,⟨false,488549341⟩⟩, ⟨⟨true,51030122⟩,⟨true,50866173⟩⟩,
        ⟨⟨false,5392636⟩,⟨false,5413232⟩⟩, ⟨⟨true,581383⟩,⟨true,578663⟩⟩,
        ⟨⟨false,62623⟩,⟨false,63153⟩⟩, ⟨⟨true,7023⟩,⟨true,6741⟩⟩,
        ⟨⟨false,646⟩,⟨false,897⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5722272388583⟩,⟨false,5723816128695⟩⟩, [
        ⟨⟨false,5698168821238⟩,⟨false,5699731202689⟩⟩,
        ⟨⟨true,506973233006⟩,⟨true,506497418979⟩⟩,
        ⟨⟨false,48029869139⟩,⟨false,48103657294⟩⟩, ⟨⟨true,4766703246⟩,⟨true,4756688445⟩⟩,
        ⟨⟨false,485405133⟩,⟨false,486699611⟩⟩, ⟨⟨true,50775012⟩,⟨true,50611426⟩⟩,
        ⟨⟨false,5362703⟩,⟨false,5383274⟩⟩, ⟨⟨true,578036⟩,⟨true,575277⟩⟩,
        ⟨⟨false,62229⟩,⟨false,62805⟩⟩, ⟨⟨true,7011⟩,⟨true,6681⟩⟩,
        ⟨⟨false,626⟩,⟨false,924⟩⟩, ⟨⟨true,259⟩,⟨false,31⟩⟩], [
        ⟨⟨false,5722272388583⟩,⟨false,5723816128695⟩⟩,
        ⟨⟨true,509360296292⟩,⟨true,508884746678⟩⟩,
        ⟨⟨false,48273505757⟩,⟨false,48347418544⟩⟩, ⟨⟨true,4792136229⟩,⟨true,4782093077⟩⟩,
        ⟨⟨false,488097150⟩,⟨false,489396241⟩⟩, ⟨⟨true,51064531⟩,⟨true,50900271⟩⟩,
        ⟨⟨false,5394010⟩,⟨false,5414665⟩⟩, ⟨⟨true,581466⟩,⟨true,578696⟩⟩,
        ⟨⟨false,62607⟩,⟨false,63185⟩⟩, ⟨⟨true,7055⟩,⟨true,6725⟩⟩,
        ⟨⟨false,630⟩,⟨false,929⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5963634371412⟩,⟨false,5965202812739⟩⟩, [
        ⟨⟨false,5939459200515⟩,⟨false,5941046552006⟩⟩,
        ⟨⟨true,512761288008⟩,⟨true,512270935195⟩⟩,
        ⟨⟨false,48172424275⟩,⟨false,48246931434⟩⟩, ⟨⟨true,4770350569⟩,⟨true,4760307935⟩⟩,
        ⟨⟨false,485499261⟩,⟨false,486794758⟩⟩, ⟨⟨true,50777564⟩,⟨true,50613903⟩⟩,
        ⟨⟨false,5362746⟩,⟨false,5383366⟩⟩, ⟨⟨true,578068⟩,⟨true,575261⟩⟩,
        ⟨⟨false,62213⟩,⟨false,62837⟩⟩, ⟨⟨true,7043⟩,⟨true,6665⟩⟩,
        ⟨⟨false,610⟩,⟨false,956⟩⟩, ⟨⟨true,291⟩,⟨false,47⟩⟩], [
        ⟨⟨false,5963634371412⟩,⟨false,5965202812739⟩⟩,
        ⟨⟨true,515150167454⟩,⟨true,514660080758⟩⟩,
        ⟨⟨false,48416108175⟩,⟨false,48490740057⟩⟩, ⟨⟨true,4795784819⟩,⟨true,4785713825⟩⟩,
        ⟨⟨false,488191312⟩,⟨false,489491423⟩⟩, ⟨⟨true,51067083⟩,⟨true,50902752⟩⟩,
        ⟨⟨false,5394053⟩,⟨false,5414757⟩⟩, ⟨⟨true,581498⟩,⟨true,578680⟩⟩,
        ⟨⟨false,62591⟩,⟨false,63217⟩⟩, ⟨⟨true,7087⟩,⟨true,6709⟩⟩,
        ⟨⟨false,614⟩,⟨false,961⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6130414635402⟩,⟨false,6131993838108⟩⟩, [
        ⟨⟨false,6106231110146⟩,⟨false,6107829286793⟩⟩,
        ⟨⟨true,514269851179⟩,⟨true,513769765421⟩⟩,
        ⟨⟨false,48188968497⟩,⟨false,48263675815⟩⟩, ⟨⟨true,4770556376⟩,⟨true,4760510089⟩⟩,
        ⟨⟨false,485501861⟩,⟨false,486797456⟩⟩, ⟨⟨true,50777627⟩,⟨true,50613918⟩⟩,
        ⟨⟨false,5362730⟩,⟨false,5383398⟩⟩, ⟨⟨true,578100⟩,⟨true,575245⟩⟩,
        ⟨⟨false,62197⟩,⟨false,62869⟩⟩, ⟨⟨true,7075⟩,⟨true,6649⟩⟩,
        ⟨⟨false,594⟩,⟨false,988⟩⟩, ⟨⟨true,323⟩,⟨false,63⟩⟩], [
        ⟨⟨false,6130414635402⟩,⟨false,6131993838108⟩⟩,
        ⟨⟨true,516658832598⟩,⟨true,516159012992⟩⟩,
        ⟨⟨false,48432653719⟩,⟨false,48507485762⟩⟩, ⟨⟨true,4795990644⟩,⟨true,4785915998⟩⟩,
        ⟨⟨false,488193912⟩,⟨false,489494121⟩⟩, ⟨⟨true,51067146⟩,⟨true,50902767⟩⟩,
        ⟨⟨false,5394037⟩,⟨false,5414789⟩⟩, ⟨⟨true,581530⟩,⟨true,578664⟩⟩,
        ⟨⟨false,62575⟩,⟨false,63249⟩⟩, ⟨⟨true,7119⟩,⟨true,6693⟩⟩,
        ⟨⟨false,598⟩,⟨false,993⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6244700060505⟩,⟨false,6246286594639⟩⟩, [
        ⟨⟨false,6220513400839⟩,⟨false,6222118940846⟩⟩,
        ⟨⟨true,513588362923⟩,⟨true,513081680584⟩⟩,
        ⟨⟨false,48195161196⟩,⟨false,48269956581⟩⟩, ⟨⟨true,4770492860⟩,⟨true,4760445246⟩⟩,
        ⟨⟨false,485502541⟩,⟨false,486798196⟩⟩, ⟨⟨true,50777640⟩,⟨true,50613883⟩⟩,
        ⟨⟨false,5362714⟩,⟨false,5383430⟩⟩, ⟨⟨true,578117⟩,⟨true,575214⟩⟩,
        ⟨⟨false,62181⟩,⟨false,62901⟩⟩, ⟨⟨true,7092⟩,⟨true,6618⟩⟩,
        ⟨⟨false,578⟩,⟨false,1020⟩⟩, ⟨⟨true,340⟩,⟨false,94⟩⟩], [
        ⟨⟨false,6244700060505⟩,⟨false,6246286594639⟩⟩,
        ⟨⟨true,515977312103⟩,⟨true,515470896215⟩⟩,
        ⟨⟨false,48438846774⟩,⟨false,48513766882⟩⟩, ⟨⟨true,4795927122⟩,⟨true,4785851150⟩⟩,
        ⟨⟨false,488194592⟩,⟨false,489494861⟩⟩, ⟨⟨true,51067159⟩,⟨true,50902732⟩⟩,
        ⟨⟨false,5394021⟩,⟨false,5414821⟩⟩, ⟨⟨true,581547⟩,⟨true,578633⟩⟩,
        ⟨⟨false,62559⟩,⟨false,63281⟩⟩, ⟨⟨true,7136⟩,⟨true,6662⟩⟩,
        ⟨⟨false,582⟩,⟨false,1025⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6322361657044⟩,⟨false,6323956453694⟩⟩, [
        ⟨⟨false,6298156989385⟩,⟨false,6299770879370⟩⟩,
        ⟨⟨true,511954819345⟩,⟨true,511443605136⟩⟩,
        ⟨⟨false,48230993922⟩,⟨false,48305971254⟩⟩, ⟨⟨true,4769676744⟩,⟨true,4759622801⟩⟩,
        ⟨⟨false,485521740⟩,⟨false,486817621⟩⟩, ⟨⟨true,50777198⟩,⟨true,50613390⟩⟩,
        ⟨⟨false,5362704⟩,⟨false,5383468⟩⟩, ⟨⟨true,578133⟩,⟨true,575182⟩⟩,
        ⟨⟨false,62165⟩,⟨false,62933⟩⟩, ⟨⟨true,7108⟩,⟨true,6586⟩⟩,
        ⟨⟨false,562⟩,⟨false,1052⟩⟩, ⟨⟨true,356⟩,⟨false,126⟩⟩], [
        ⟨⟨false,6322361657044⟩,⟨false,6323956453694⟩⟩,
        ⟨⟨true,514343358257⟩,⟨true,513832411640⟩⟩,
        ⟨⟨false,48474689158⟩,⟨false,48549791211⟩⟩, ⟨⟨true,4795110771⟩,⟨true,4785028469⟩⟩,
        ⟨⟨false,488213797⟩,⟨false,489514291⟩⟩, ⟨⟨true,51066717⟩,⟨true,50902239⟩⟩,
        ⟨⟨false,5394011⟩,⟨false,5414859⟩⟩, ⟨⟨true,581563⟩,⟨true,578601⟩⟩,
        ⟨⟨false,62543⟩,⟨false,63313⟩⟩, ⟨⟨true,7152⟩,⟨true,6630⟩⟩,
        ⟨⟨false,566⟩,⟨false,1057⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6374697622592⟩,⟨false,6376300214393⟩⟩, [
        ⟨⟨false,6350458107619⟩,⟨false,6352079894045⟩⟩,
        ⟨⟨true,510062493191⟩,⟨true,509548130929⟩⟩,
        ⟨⟨false,48300454339⟩,⟨false,48375648593⟩⟩, ⟨⟨true,4767091137⟩,⟨true,4757025343⟩⟩,
        ⟨⟨false,485619265⟩,⟨false,486915781⟩⟩, ⟨⟨true,50773495⟩,⟨true,50609611⟩⟩,
        ⟨⟨false,5362825⟩,⟨false,5383637⟩⟩, ⟨⟨true,578149⟩,⟨true,575150⟩⟩,
        ⟨⟨false,62149⟩,⟨false,62965⟩⟩, ⟨⟨true,7124⟩,⟨true,6554⟩⟩,
        ⟨⟨false,546⟩,⟨false,1084⟩⟩, ⟨⟨true,372⟩,⟨false,158⟩⟩], [
        ⟨⟨false,6374697622592⟩,⟨false,6376300214393⟩⟩,
        ⟨⟨true,512449734943⟩,⟨true,511935642130⟩⟩,
        ⟨⟨false,48544198516⟩,⟨false,48619517487⟩⟩, ⟨⟨true,4792523293⟩,⟨true,4782429141⟩⟩,
        ⟨⟨false,488311393⟩,⟨false,489612525⟩⟩, ⟨⟨true,51063010⟩,⟨true,50898457⟩⟩,
        ⟨⟨false,5394132⟩,⟨false,5415028⟩⟩, ⟨⟨true,581579⟩,⟨true,578569⟩⟩,
        ⟨⟨false,62527⟩,⟨false,63345⟩⟩, ⟨⟨true,7168⟩,⟨true,6598⟩⟩,
        ⟨⟨false,550⟩,⟨false,1089⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6409673822838⟩,⟨false,6411283123430⟩⟩, [
        ⟨⟨false,6385387719910⟩,⟨false,6387016308545⟩⟩,
        ⟨⟨true,508267472877⟩,⟨true,507750902743⟩⟩,
        ⟨⟨false,48393366308⟩,⟨false,48468774144⟩⟩, ⟨⟨true,4762247282⟩,⟨true,4752165457⟩⟩,
        ⟨⟨false,485873551⟩,⟨false,487171209⟩⟩, ⟨⟨true,50760074⟩,⟨true,50596071⟩⟩,
        ⟨⟨false,5363518⟩,⟨false,5384382⟩⟩, ⟨⟨true,578134⟩,⟨true,575087⟩⟩,
        ⟨⟨false,62133⟩,⟨false,62997⟩⟩, ⟨⟨true,7140⟩,⟨true,6522⟩⟩,
        ⟨⟨false,530⟩,⟨false,1116⟩⟩, ⟨⟨true,388⟩,⟨false,190⟩⟩], [
        ⟨⟨false,6409673822838⟩,⟨false,6411283123430⟩⟩,
        ⟨⟨true,510652285929⟩,⟨true,510135987410⟩⟩,
        ⟨⟨false,48637238000⟩,⟨false,48712770559⟩⟩, ⟨⟨true,4787672698⟩,⟨true,4777562507⟩⟩,
        ⟨⟨false,488566039⟩,⟨false,489868311⟩⟩, ⟨⟨true,51049571⟩,⟨true,50884899⟩⟩,
        ⟨⟨false,5394826⟩,⟨false,5415773⟩⟩, ⟨⟨true,581564⟩,⟨true,578506⟩⟩,
        ⟨⟨false,62511⟩,⟨false,63377⟩⟩, ⟨⟨true,7184⟩,⟨true,6566⟩⟩,
        ⟨⟨false,534⟩,⟨false,1121⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6432854358688⟩,⟨false,6434469106428⟩⟩, [
        ⟨⟨false,6408516497876⟩,⟨false,6410150610175⟩⟩,
        ⟨⟨true,506725636624⟩,⟨true,506207506663⟩⟩,
        ⟨⟨false,48496592486⟩,⟨false,48572191561⟩⟩, ⟨⟨true,4755306263⟩,⟨true,4745205975⟩⟩,
        ⟨⟨false,486342261⟩,⟨false,487641569⟩⟩, ⟨⟨true,50728311⟩,⟨true,50564127⟩⟩,
        ⟨⟨false,5365659⟩,⟨false,5386579⟩⟩, ⟨⟨true,578011⟩,⟨true,574916⟩⟩,
        ⟨⟨false,62119⟩,⟨false,63031⟩⟩, ⟨⟨true,7156⟩,⟨true,6490⟩⟩,
        ⟨⟨false,514⟩,⟨false,1148⟩⟩, ⟨⟨true,404⟩,⟨false,222⟩⟩], [
        ⟨⟨false,6432854358688⟩,⟨false,6434469106428⟩⟩,
        ⟨⟨true,509106969522⟩,⟨true,508589113270⟩⟩,
        ⟨⟨false,48740699194⟩,⟨false,48816423033⟩⟩, ⟨⟨true,4780715739⟩,⟨true,4770587077⟩⟩,
        ⟨⟨false,489035835⟩,⟨false,490339759⟩⟩, ⟨⟨true,51017732⟩,⟨true,50852880⟩⟩,
        ⟨⟨false,5396971⟩,⟨false,5417980⟩⟩, ⟨⟨true,581441⟩,⟨true,578334⟩⟩,
        ⟨⟨false,62497⟩,⟨false,63411⟩⟩, ⟨⟨true,7200⟩,⟨true,6534⟩⟩,
        ⟨⟨false,518⟩,⟨false,1153⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6448089720520⟩,⟨false,6449708710983⟩⟩, [
        ⟨⟨false,6423700507482⟩,⟨false,6425338920300⟩⟩,
        ⟨⟨true,505480537978⟩,⟨true,504961289856⟩⟩,
        ⟨⟨false,48598983105⟩,⟨false,48674744146⟩⟩, ⟨⟨true,4746861783⟩,⟨true,4736742481⟩⟩,
        ⟨⟨false,487040704⟩,⟨false,488342062⟩⟩, ⟨⟨true,50670398⟩,⟨true,50505964⟩⟩,
        ⟨⟨false,5370455⟩,⟨false,5391441⟩⟩, ⟨⟨true,577633⟩,⟨true,574489⟩⟩,
        ⟨⟨false,62129⟩,⟨false,63089⟩⟩, ⟨⟨true,7172⟩,⟨true,6458⟩⟩,
        ⟨⟨false,498⟩,⟨false,1180⟩⟩, ⟨⟨true,420⟩,⟨false,254⟩⟩], [
        ⟨⟨false,6448089720520⟩,⟨false,6449708710983⟩⟩,
        ⟨⟨true,507857635635⟩,⟨true,507338663196⟩⟩,
        ⟨⟨false,48843440109⟩,⟨false,48919325999⟩⟩, ⟨⟨true,4772242203⟩,⟨true,4762094500⟩⟩,
        ⟨⟨false,489736694⟩,⟨false,491042670⟩⟩, ⟨⟨true,50959617⟩,⟨true,50794513⟩⟩,
        ⟨⟨false,5401782⟩,⟨false,5422860⟩⟩, ⟨⟨true,581063⟩,⟨true,577905⟩⟩,
        ⟨⟨false,62507⟩,⟨false,63469⟩⟩, ⟨⟨true,7216⟩,⟨true,6502⟩⟩,
        ⟨⟨false,502⟩,⟨false,1185⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6458019978505⟩,⟨false,6459642169317⟩⟩, [
        ⟨⟨false,6433583622738⟩,⟨false,6435225276794⟩⟩,
        ⟨⟨true,504517910750⟩,⟨true,503997848465⟩⟩,
        ⟨⟨false,48692935795⟩,⟨false,48768829065⟩⟩, ⟨⟨true,4737673074⟩,⟨true,4727535562⟩⟩,
        ⟨⟨false,487941228⟩,⟨false,489244887⟩⟩, ⟨⟨true,50581982⟩,⟨true,50417231⟩⟩,
        ⟨⟨false,5379133⟩,⟨false,5400198⟩⟩, ⟨⟨true,576800⟩,⟨true,573605⟩⟩,
        ⟨⟨false,62190⟩,⟨false,63198⟩⟩, ⟨⟨true,7188⟩,⟨true,6426⟩⟩,
        ⟨⟨false,482⟩,⟨false,1212⟩⟩, ⟨⟨true,436⟩,⟨false,286⟩⟩], [
        ⟨⟨false,6458019978505⟩,⟨false,6459642169317⟩⟩,
        ⟨⟨true,506890397678⟩,⟨true,506370612543⟩⟩,
        ⟨⟨false,48937844669⟩,⟨false,49013862907⟩⟩, ⟨⟨true,4763009119⟩,⟨true,4752843166⟩⟩,
        ⟨⟨false,490641584⟩,⟨false,491949868⟩⟩, ⟨⟨true,50870772⟩,⟨true,50705348⟩⟩,
        ⟨⟨false,5410503⟩,⟨false,5431661⟩⟩, ⟨⟨true,580225⟩,⟨true,577014⟩⟩,
        ⟨⟨false,62568⟩,⟨false,63578⟩⟩, ⟨⟨true,7232⟩,⟨true,6470⟩⟩,
        ⟨⟨false,486⟩,⟨false,1217⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6464438673597⟩,⟨false,6466063216214⟩⟩, [
        ⟨⟨false,6439961462766⟩,⟨false,6441605495845⟩⟩,
        ⟨⟨true,503798079295⟩,⟨true,503277426537⟩⟩,
        ⟨⟨false,48774304231⟩,⟨false,48850302497⟩⟩, ⟨⟨true,4728461204⟩,⟨true,4718307169⟩⟩,
        ⟨⟨false,488985729⟩,⟨false,490291809⟩⟩, ⟨⟨true,50463383⟩,⟨true,50298260⟩⟩,
        ⟨⟨false,5392601⟩,⟨false,5413758⟩⟩, ⟨⟨true,575286⟩,⟨true,572039⟩⟩,
        ⟨⟨false,62340⟩,⟨false,63399⟩⟩, ⟨⟨true,7192⟩,⟨true,6382⟩⟩,
        ⟨⟨false,466⟩,⟨false,1244⟩⟩, ⟨⟨true,452⟩,⟨false,318⟩⟩], [
        ⟨⟨false,6464438673597⟩,⟨false,6466063216214⟩⟩,
        ⟨⟨true,506165940824⟩,⟨true,505645566127⟩⟩,
        ⟨⟨false,49019737566⟩,⟨false,49095860976⟩⟩, ⟨⟨true,4753737688⟩,⟨true,4743555164⟩⟩,
        ⟨⟨false,491692857⟩,⟨false,493003573⟩⟩, ⟨⟨true,50751402⟩,⟨true,50585605⟩⟩,
        ⟨⟨false,5424059⟩,⟨false,5445307⟩⟩, ⟨⟨true,578703⟩,⟨true,575437⟩⟩,
        ⟨⟨false,62722⟩,⟨false,63780⟩⟩, ⟨⟨true,7236⟩,⟨true,6426⟩⟩,
        ⟨⟨false,470⟩,⟨false,1249⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4978046414018⟩,⟨false,4984040176691⟩⟩, [
        ⟨⟨false,4949230514886⟩,⟨false,4955229529234⟩⟩,
        ⟨⟨true,533600377435⟩,⟨true,532540203921⟩⟩,
        ⟨⟨false,57378946337⟩,⟨false,57538463618⟩⟩, ⟨⟨true,6212757945⟩,⟨true,6190595117⟩⟩,
        ⟨⟨false,668783041⟩,⟨false,671719651⟩⟩, ⟨⟨true,72721327⟩,⟨true,72344182⟩⟩,
        ⟨⟨false,7835713⟩,⟨false,7883121⟩⟩, ⟨⟨true,855649⟩,⟨true,849758⟩⟩,
        ⟨⟨false,92253⟩,⟨false,93006⟩⟩, ⟨⟨true,10141⟩,⟨true,10008⟩⟩,
        ⟨⟨false,1067⟩,⟨false,1128⟩⟩, ⟨⟨true,146⟩,⟨true,93⟩⟩], [
        ⟨⟨false,4978046414018⟩,⟨false,4984040176691⟩⟩,
        ⟨⟨true,536711253366⟩,⟨true,535649164593⟩⟩,
        ⟨⟨false,57714816429⟩,⟨false,57874812282⟩⟩, ⟨⟨true,6249171804⟩,⟨true,6226927427⟩⟩,
        ⟨⟨false,672718288⟩,⟨false,675666999⟩⟩, ⟨⟨true,73149775⟩,⟨true,72770956⟩⟩,
        ⟨⟨false,7882053⟩,⟨false,7929684⟩⟩, ⟨⟨true,860714⟩,⟨true,854796⟩⟩,
        ⟨⟨false,92801⟩,⟨false,93557⟩⟩, ⟨⟨true,10200⟩,⟨true,10068⟩⟩,
        ⟨⟨false,1073⟩,⟨false,1136⟩⟩, ⟨⟨true,147⟩,⟨true,93⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8150814524523⟩,⟨false,8160156110855⟩⟩, [
        ⟨⟨false,8108037035887⟩,⟨false,8117390007196⟩⟩,
        ⟨⟨true,830324241691⟩,⟨true,828698475919⟩⟩,
        ⟨⟨false,85195560949⟩,⟨false,85432172361⟩⟩, ⟨⟨true,8839611045⟩,⟨true,8807902362⟩⟩,
        ⟨⟨false,915480197⟩,⟨false,919536089⟩⟩, ⟨⟨true,96140801⟩,⟨true,95636891⟩⟩,
        ⟨⟨false,10038670⟩,⟨false,10100119⟩⟩, ⟨⟨true,1065885⟩,⟨true,1058437⟩⟩,
        ⟨⟨false,112037⟩,⟨false,112991⟩⟩, ⟨⟨true,12065⟩,⟨true,11865⟩⟩,
        ⟨⟨false,1221⟩,⟨false,1335⟩⟩, ⟨⟨true,188⟩,⟨true,84⟩⟩], [
        ⟨⟨false,8150814524523⟩,⟨false,8160156110855⟩⟩,
        ⟨⟨true,834749365331⟩,⟨true,833121113026⟩⟩,
        ⟨⟨false,85655253956⟩,⟨false,85892507717⟩⟩, ⟨⟨true,8887742139⟩,⟨true,8855925903⟩⟩,
        ⟨⟨false,920521181⟩,⟨false,924592647⟩⟩, ⟨⟨true,96674428⟩,⟨true,96168414⟩⟩,
        ⟨⟨false,10094949⟩,⟨false,10156672⟩⟩, ⟨⟨true,1071902⟩,⟨true,1064419⟩⟩,
        ⟨⟨false,112675⟩,⟨false,113630⟩⟩, ⟨⟨true,12132⟩,⟨true,11933⟩⟩,
        ⟨⟨false,1229⟩,⟨false,1345⟩⟩, ⟨⟨true,189⟩,⟨true,84⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10156374763440⟩,⟨false,10167534142217⟩⟩, [
        ⟨⟨false,10107189082595⟩,⟨false,10118364569442⟩⟩,
        ⟨⟨true,990217828558⟩,⟨true,988295931204⟩⟩,
        ⟨⟨false,97968559786⟩,⟨false,98241163129⟩⟩, ⟨⟨true,9868281290⟩,⟨true,9832679623⟩⟩,
        ⟨⟨false,997897022⟩,⟨false,1002348446⟩⟩, ⟨⟨true,102823474⟩,⟨true,102280879⟩⟩,
        ⟨⟨false,10575495⟩,⟨false,10640658⟩⟩, ⟨⟨true,1109721⟩,⟨true,1101896⟩⟩,
        ⟨⟨false,115544⟩,⟨false,116574⟩⟩, ⟨⟨true,12378⟩,⟨true,12127⟩⟩,
        ⟨⟨false,1219⟩,⟨false,1382⟩⟩, ⟨⟨true,220⟩,⟨true,68⟩⟩], [
        ⟨⟨false,10156374763440⟩,⟨false,10167534142217⟩⟩,
        ⟨⟨true,995157209653⟩,⟨true,993232700687⟩⟩,
        ⟨⟨false,98469601731⟩,⟨false,98742898766⟩⟩, ⟨⟨true,9919753267⟩,⟨true,9884036519⟩⟩,
        ⟨⟨false,1003207344⟩,⟨false,1007675233⟩⟩, ⟨⟨true,103379011⟩,⟨true,102834213⟩⟩,
        ⟨⟨false,10633546⟩,⟨false,10698992⟩⟩, ⟨⟨true,1115882⟩,⟨true,1108023⟩⟩,
        ⟨⟨false,116193⟩,⟨false,117224⟩⟩, ⟨⟨true,12446⟩,⟨true,12197⟩⟩,
        ⟨⟨false,1227⟩,⟨false,1394⟩⟩, ⟨⟨true,221⟩,⟨true,68⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11413709975105⟩,⟨false,11425821967930⟩⟩, [
        ⟨⟨false,11361787200189⟩,⟨false,11373918330599⟩⟩,
        ⟨⟨true,1072959712632⟩,⟨true,1070885189714⟩⟩,
        ⟨⟨false,103425603139⟩,⟨false,103714362034⟩⟩,
        ⟨⟨true,10231650862⟩,⟨true,10194565626⟩⟩, ⟨⟨false,1021980896⟩,⟨false,1026559160⟩⟩,
        ⟨⟨true,104442215⟩,⟨true,103889198⟩⟩, ⟨⟨false,10683241⟩,⟨false,10749266⟩⟩,
        ⟨⟨true,1117049⟩,⟨true,1109118⟩⟩, ⟨⟨false,116007⟩,⟨false,117091⟩⟩,
        ⟨⟨true,12436⟩,⟨true,12135⟩⟩, ⟨⟨false,1203⟩,⟨false,1414⟩⟩, ⟨⟨true,252⟩,⟨true,52⟩⟩], [
        ⟨⟨false,11413709975105⟩,⟨false,11425821967930⟩⟩,
        ⟨⟨true,1078080612190⟩,⟨true,1076003471578⟩⟩,
        ⟨⟨false,103938724984⟩,⟨false,104228192060⟩⟩,
        ⟨⟨true,10283931473⟩,⟨true,10246729229⟩⟩, ⟨⟨false,1027345267⟩,⟨false,1031940195⟩⟩,
        ⟨⟨true,105001402⟩,⟨true,104446165⟩⟩, ⟨⟨false,10741539⟩,⟨false,10807846⟩⟩,
        ⟨⟨true,1123229⟩,⟨true,1115264⟩⟩, ⟨⟨false,116657⟩,⟨false,117741⟩⟩,
        ⟨⟨true,12504⟩,⟨true,12205⟩⟩, ⟨⟨false,1211⟩,⟨false,1426⟩⟩, ⟨⟨true,253⟩,⟨true,52⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12195489752870⟩,⟨false,12208077834520⟩⟩, [
        ⟨⟨false,12142512036815⟩,⟨false,12155120936708⟩⟩,
        ⟨⟨true,1113437268198⟩,⟨true,1111285196999⟩⟩,
        ⟨⟨false,105528915027⟩,⟨false,105824545355⟩⟩,
        ⟨⟨true,10342313039⟩,⟨true,10304715063⟩⟩, ⟨⟨false,1027782122⟩,⟨false,1032395711⟩⟩,
        ⟨⟨true,104751746⟩,⟨true,104196375⟩⟩, ⟨⟨false,10699575⟩,⟨false,10765780⟩⟩,
        ⟨⟨true,1117956⟩,⟨true,1109967⟩⟩, ⟨⟨false,116030⟩,⟨false,117162⟩⟩,
        ⟨⟨true,12468⟩,⟨true,12119⟩⟩, ⟨⟨false,1187⟩,⟨false,1446⟩⟩, ⟨⟨true,284⟩,⟨true,36⟩⟩], [
        ⟨⟨false,12195489752870⟩,⟨false,12208077834520⟩⟩,
        ⟨⟨true,1118613403627⟩,⟨true,1116458725688⟩⟩,
        ⟨⟨false,106044946560⟩,⟨false,106341288666⟩⟩,
        ⟨⟨true,10394748144⟩,⟨true,10357032739⟩⟩, ⟨⟨false,1033154695⟩,⟨false,1037784983⟩⟩,
        ⟨⟨true,105311375⟩,⟨true,104753780⟩⟩, ⟨⟨false,10757896⟩,⟨false,10824386⟩⟩,
        ⟨⟨true,1124138⟩,⟨true,1116116⟩⟩, ⟨⟨false,116680⟩,⟨false,117812⟩⟩,
        ⟨⟨true,12536⟩,⟨true,12189⟩⟩, ⟨⟨false,1195⟩,⟨false,1458⟩⟩, ⟨⟨true,285⟩,⟨true,36⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12677588244572⟩,⟨false,12690398276125⟩⟩, [
        ⟨⟨false,12624265072498⟩,⟨false,12637096722815⟩⟩,
        ⟨⟨true,1131583278211⟩,⟨true,1129392110615⟩⟩,
        ⟨⟨false,106217418480⟩,⟨false,106515749626⟩⟩,
        ⟨⟨true,10368934801⟩,⟨true,10331184510⟩⟩, ⟨⟨false,1028810254⟩,⟨false,1033431747⟩⟩,
        ⟨⟨true,104792470⟩,⟨true,104236679⟩⟩, ⟨⟨false,10701146⟩,⟨false,10767417⟩⟩,
        ⟨⟨true,1118044⟩,⟨true,1110006⟩⟩, ⟨⟨false,116014⟩,⟨false,117194⟩⟩,
        ⟨⟨true,12500⟩,⟨true,12103⟩⟩, ⟨⟨false,1171⟩,⟨false,1478⟩⟩, ⟨⟨true,316⟩,⟨true,20⟩⟩], [
        ⟨⟨false,12677588244572⟩,⟨false,12690398276125⟩⟩,
        ⟨⟨true,1136772688420⟩,⟨true,1134578920175⟩⟩,
        ⟨⟨false,106733965877⟩,⟨false,107033009555⟩⟩,
        ⟨⟨true,10421390207⟩,⟨true,10383522414⟩⟩, ⟨⟨false,1034183629⟩,⟨false,1038821823⟩⟩,
        ⟨⟨true,105352129⟩,⟨true,104794113⟩⟩, ⟨⟨false,10759469⟩,⟨false,10826024⟩⟩,
        ⟨⟨true,1124226⟩,⟨true,1116155⟩⟩, ⟨⟨false,116664⟩,⟨false,117844⟩⟩,
        ⟨⟨true,12568⟩,⟨true,12173⟩⟩, ⟨⟨false,1179⟩,⟨false,1490⟩⟩, ⟨⟨true,317⟩,⟨true,20⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12972440937275⟩,⟨false,12985342919169⟩⟩, [
        ⟨⟨false,12919034585978⟩,⟨false,12931958490594⟩⟩,
        ⟨⟨true,1138484641896⟩,⟨true,1136273677829⟩⟩,
        ⟨⟨false,106382986778⟩,⟨false,106682238468⟩⟩,
        ⟨⟨true,10373060218⟩,⟨true,10335275674⟩⟩, ⟨⟨false,1028913685⟩,⟨false,1033536379⟩⟩,
        ⟨⟨true,104795197⟩,⟨true,104239324⟩⟩, ⟨⟨false,10701192⟩,⟨false,10767511⟩⟩,
        ⟨⟨true,1118076⟩,⟨true,1109990⟩⟩, ⟨⟨false,115998⟩,⟨false,117226⟩⟩,
        ⟨⟨true,12532⟩,⟨true,12087⟩⟩, ⟨⟨false,1155⟩,⟨false,1510⟩⟩, ⟨⟨true,348⟩,⟨true,4⟩⟩], [
        ⟨⟨false,12972440937275⟩,⟨false,12985342919169⟩⟩,
        ⟨⟨true,1143676105842⟩,⟨true,1141462542591⟩⟩,
        ⟨⟨false,106899586140⟩,⟨false,107199550479⟩⟩,
        ⟨⟨true,10425516970⟩,⟨true,10387614918⟩⟩, ⟨⟨false,1034287098⟩,⟨false,1038926488⟩⟩,
        ⟨⟨true,105354856⟩,⟨true,104796760⟩⟩, ⟨⟨false,10759515⟩,⟨false,10826118⟩⟩,
        ⟨⟨true,1124258⟩,⟨true,1116139⟩⟩, ⟨⟨false,116648⟩,⟨false,117876⟩⟩,
        ⟨⟨true,12600⟩,⟨true,12157⟩⟩, ⟨⟨false,1163⟩,⟨false,1522⟩⟩, ⟨⟨true,349⟩,⟨true,4⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13151292363598⟩,⟨false,13164223567539⟩⟩, [
        ⟨⟨false,13097877133892⟩,⟨false,13110830323515⟩⟩,
        ⟨⟨true,1140109404209⟩,⟨true,1137888179906⟩⟩,
        ⟨⟨false,106400574559⟩,⟨false,106700037114⟩⟩,
        ⟨⟨true,10373274945⟩,⟨true,10335486605⟩⟩, ⟨⟨false,1028916340⟩,⟨false,1033539135⟩⟩,
        ⟨⟨true,104795260⟩,⟨true,104239339⟩⟩, ⟨⟨false,10701176⟩,⟨false,10767543⟩⟩,
        ⟨⟨true,1118108⟩,⟨true,1109974⟩⟩, ⟨⟨false,115982⟩,⟨false,117258⟩⟩,
        ⟨⟨true,12564⟩,⟨true,12071⟩⟩, ⟨⟨false,1139⟩,⟨false,1542⟩⟩, ⟨⟨true,380⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13151292363598⟩,⟨false,13164223567539⟩⟩,
        ⟨⟨true,1145300974571⟩,⟨true,1143077151084⟩⟩,
        ⟨⟨false,106917175267⟩,⟨false,107217350484⟩⟩,
        ⟨⟨true,10425731715⟩,⟨true,10387825867⟩⟩, ⟨⟨false,1034289755⟩,⟨false,1038929244⟩⟩,
        ⟨⟨true,105354919⟩,⟨true,104796775⟩⟩, ⟨⟨false,10759499⟩,⟨false,10826150⟩⟩,
        ⟨⟨true,1124290⟩,⟨true,1116123⟩⟩, ⟨⟨false,116632⟩,⟨false,117908⟩⟩,
        ⟨⟨true,12632⟩,⟨true,12141⟩⟩, ⟨⟨false,1147⟩,⟨false,1554⟩⟩, ⟨⟨true,381⟩,⟨false,12⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13258881270938⟩,⟨false,13271829053199⟩⟩, [
        ⟨⟨false,13205463572975⟩,⟨false,13218433366701⟩⟩,
        ⟨⟨true,1139537578389⟩,⟨true,1137310372691⟩⟩,
        ⟨⟨false,106405449447⟩,⟨false,106704983488⟩⟩,
        ⟨⟨true,10373228185⟩,⟨true,10335438838⟩⟩, ⟨⟨false,1028916803⟩,⟨false,1033539657⟩⟩,
        ⟨⟨true,104795275⟩,⟨true,104239306⟩⟩, ⟨⟨false,10701160⟩,⟨false,10767575⟩⟩,
        ⟨⟨true,1118125⟩,⟨true,1109943⟩⟩, ⟨⟨false,115966⟩,⟨false,117290⟩⟩,
        ⟨⟨true,12581⟩,⟨true,12040⟩⟩, ⟨⟨false,1123⟩,⟨false,1574⟩⟩, ⟨⟨true,397⟩,⟨false,43⟩⟩], [
        ⟨⟨false,13258881270938⟩,⟨false,13271829053199⟩⟩,
        ⟨⟨true,1144729125006⟩,⟨true,1142499320350⟩⟩,
        ⟨⟨false,106922050400⟩,⟨false,107222297103⟩⟩,
        ⟨⟨true,10425684952⟩,⟨true,10387778097⟩⟩, ⟨⟨false,1034290218⟩,⟨false,1038929766⟩⟩,
        ⟨⟨true,105354934⟩,⟨true,104796742⟩⟩, ⟨⟨false,10759483⟩,⟨false,10826182⟩⟩,
        ⟨⟨true,1124307⟩,⟨true,1116092⟩⟩, ⟨⟨false,116616⟩,⟨false,117940⟩⟩,
        ⟨⟨true,12649⟩,⟨true,12110⟩⟩, ⟨⟨false,1131⟩,⟨false,1586⟩⟩, ⟨⟨true,398⟩,⟨false,43⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13323064891723⟩,⟨false,13336032717643⟩⟩, [
        ⟨⟨false,13269634000901⟩,⟨false,13282623905995⟩⟩,
        ⟨⟨true,1138267682345⟩,⟨true,1136036455899⟩⟩,
        ⟨⟨false,106431689991⟩,⟨false,106731372687⟩⟩,
        ⟨⟨true,10372664280⟩,⟨true,10334870170⟩⟩, ⟨⟨false,1028929328⟩,⟨false,1033552359⟩⟩,
        ⟨⟨true,104795011⟩,⟨true,104238992⟩⟩, ⟨⟨false,10701146⟩,⟨false,10767609⟩⟩,
        ⟨⟨true,1118141⟩,⟨true,1109911⟩⟩, ⟨⟨false,115950⟩,⟨false,117322⟩⟩,
        ⟨⟨true,12597⟩,⟨true,12008⟩⟩, ⟨⟨false,1107⟩,⟨false,1606⟩⟩, ⟨⟨true,413⟩,⟨false,75⟩⟩], [
        ⟨⟨false,13323064891723⟩,⟨false,13336032717643⟩⟩,
        ⟨⟨true,1143458945401⟩,⟨true,1141225120765⟩⟩,
        ⟨⟨false,106948297255⟩,⟨false,107248692610⟩⟩,
        ⟨⟨true,10425120902⟩,⟨true,10387209285⟩⟩, ⟨⟨false,1034302747⟩,⟨false,1038942475⟩⟩,
        ⟨⟨true,105354670⟩,⟨true,104796428⟩⟩, ⟨⟨false,10759469⟩,⟨false,10826216⟩⟩,
        ⟨⟨true,1124323⟩,⟨true,1116060⟩⟩, ⟨⟨false,116600⟩,⟨false,117972⟩⟩,
        ⟨⟨true,12665⟩,⟨true,12078⟩⟩, ⟨⟨false,1115⟩,⟨false,1618⟩⟩, ⟨⟨true,414⟩,⟨false,75⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13361039907907⟩,⟨false,13374025768029⟩⟩, [
        ⟨⟨false,13307586222315⟩,⟨false,13320594231491⟩⟩,
        ⟨⟨true,1136964373355⟩,⟨true,1134730327155⟩⟩,
        ⟨⟨false,106477107238⟩,⟨false,106776965931⟩⟩,
        ⟨⟨true,10371058642⟩,⟨true,10333255705⟩⟩, ⟨⟨false,1028986863⟩,⟨false,1033610342⟩⟩,
        ⟨⟨true,104792943⟩,⟨true,104236861⟩⟩, ⟨⟨false,10701200⟩,⟨false,10767711⟩⟩,
        ⟨⟨true,1118157⟩,⟨true,1109879⟩⟩, ⟨⟨false,115934⟩,⟨false,117354⟩⟩,
        ⟨⟨true,12613⟩,⟨true,11976⟩⟩, ⟨⟨false,1091⟩,⟨false,1638⟩⟩, ⟨⟨true,429⟩,⟨false,107⟩⟩], [
        ⟨⟨false,13361039907907⟩,⟨false,13374025768029⟩⟩,
        ⟨⟨true,1142154830607⟩,⟨true,1139918187249⟩⟩,
        ⟨⟨false,106993743391⟩,⟨false,107294314746⟩⟩,
        ⟨⟨true,10423514216⟩,⟨true,10385593768⟩⟩, ⟨⟨false,1034360320⟩,⟨false,1039000499⟩⟩,
        ⟨⟨true,105352602⟩,⟨true,104794294⟩⟩, ⟨⟨false,10759523⟩,⟨false,10826318⟩⟩,
        ⟨⟨true,1124339⟩,⟨true,1116028⟩⟩, ⟨⟨false,116584⟩,⟨false,118004⟩⟩,
        ⟨⟨true,12681⟩,⟨true,12046⟩⟩, ⟨⟨false,1099⟩,⟨false,1650⟩⟩, ⟨⟨true,430⟩,⟨false,107⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13383323682603⟩,⟨false,13396323847187⟩⟩, [
        ⟨⟨false,13329843030617⟩,⟨false,13342865399442⟩⟩,
        ⟨⟨true,1135874489761⟩,⟨true,1133638423659⟩⟩,
        ⟨⟨false,106530865999⟩,⟨false,106830895394⟩⟩,
        ⟨⟨true,10368387555⟩,⟨true,10330572746⟩⟩, ⟨⟨false,1029120517⟩,⟨false,1033744795⟩⟩,
        ⟨⟨true,104786232⟩,⟨true,104230053⟩⟩, ⟨⟨false,10701516⟩,⟨false,10768078⟩⟩,
        ⟨⟨true,1118165⟩,⟨true,1109839⟩⟩, ⟨⟨false,115918⟩,⟨false,117386⟩⟩,
        ⟨⟨true,12629⟩,⟨true,11944⟩⟩, ⟨⟨false,1075⟩,⟨false,1670⟩⟩, ⟨⟨true,445⟩,⟨false,139⟩⟩], [
        ⟨⟨false,13383323682603⟩,⟨false,13396323847187⟩⟩,
        ⟨⟨true,1141063607207⟩,⟨true,1138824944850⟩⟩,
        ⟨⟨false,107047569205⟩,⟨false,107348311296⟩⟩,
        ⟨⟨true,10420839747⟩,⟨true,10382907424⟩⟩, ⟨⟨false,1034494147⟩,⟨false,1039135123⟩⟩,
        ⟨⟨true,105345880⟩,⟨true,104787478⟩⟩, ⟨⟨false,10759840⟩,⟨false,10826685⟩⟩,
        ⟨⟨true,1124347⟩,⟨true,1115988⟩⟩, ⟨⟨false,116568⟩,⟨false,118036⟩⟩,
        ⟨⟨true,12697⟩,⟨true,12014⟩⟩, ⟨⟨false,1083⟩,⟨false,1682⟩⟩, ⟨⟨true,446⟩,⟨false,139⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13396292386835⟩,⟨false,13409303099739⟩⟩, [
        ⟨⟨false,13342785303403⟩,⟨false,13355818257437⟩⟩,
        ⟨⟨true,1135050437853⟩,⟨true,1132812898578⟩⟩,
        ⟨⟨false,106583561983⟩,⟨false,106883741977⟩⟩,
        ⟨⟨true,10365003003⟩,⟨true,10327174914⟩⟩, ⟨⟨false,1029338835⟩,⟨false,1033964227⟩⟩,
        ⟨⟨true,104772108⟩,⟨true,104215800⟩⟩, ⟨⟨false,10702413⟩,⟨false,10769028⟩⟩,
        ⟨⟨true,1118128⟩,⟨true,1109754⟩⟩, ⟨⟨false,115902⟩,⟨false,117418⟩⟩,
        ⟨⟨true,12645⟩,⟨true,11912⟩⟩, ⟨⟨false,1059⟩,⟨false,1702⟩⟩, ⟨⟨true,461⟩,⟨false,171⟩⟩], [
        ⟨⟨false,13396292386835⟩,⟨false,13409303099739⟩⟩,
        ⟨⟨true,1140237857619⟩,⟨true,1137997722712⟩⟩,
        ⟨⟨false,107100374701⟩,⟨false,107401267472⟩⟩,
        ⟨⟨true,10417448103⟩,⟨true,10379502484⟩⟩, ⟨⟨false,1034712926⟩,⟨false,1039355019⟩⟩,
        ⟨⟨true,105331727⟩,⟨true,104773194⟩⟩, ⟨⟨false,10760739⟩,⟨false,10827638⟩⟩,
        ⟨⟨true,1124310⟩,⟨true,1115903⟩⟩, ⟨⟨false,116552⟩,⟨false,118068⟩⟩,
        ⟨⟨true,12713⟩,⟨true,11982⟩⟩, ⟨⟨false,1067⟩,⟨false,1714⟩⟩, ⟨⟨true,462⟩,⟨false,171⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13403777897736⟩,⟨false,13416796015555⟩⟩, [
        ⟨⟨false,13350247707513⟩,⟨false,13363288087556⟩⟩,
        ⟨⟨true,1134465022915⟩,⟨true,1132226411595⟩⟩,
        ⟨⟨false,106629619745⟩,⟨false,106929924994⟩⟩,
        ⟨⟨true,10361368876⟩,⟨true,10323527520⟩⟩, ⟨⟨false,1029626409⟩,⟨false,1034253137⟩⟩,
        ⟨⟨true,104749307⟩,⟨true,104192828⟩⟩, ⟨⟨false,10704209⟩,⟨false,10770878⟩⟩,
        ⟨⟨true,1118007⟩,⟨true,1109583⟩⟩, ⟨⟨false,115888⟩,⟨false,117452⟩⟩,
        ⟨⟨true,12661⟩,⟨true,11880⟩⟩, ⟨⟨false,1043⟩,⟨false,1734⟩⟩, ⟨⟨true,477⟩,⟨false,203⟩⟩], [
        ⟨⟨false,13403777897736⟩,⟨false,13416796015555⟩⟩,
        ⟨⟨true,1139650619410⟩,⟨true,1137409412521⟩⟩,
        ⟨⟨false,107146576744⟩,⟨false,107447594907⟩⟩,
        ⟨⟨true,10413802523⟩,⟨true,10375843618⟩⟩, ⟨⟨false,1035001409⟩,⟨false,1039644844⟩⟩,
        ⟨⟨true,105308852⟩,⟨true,104750149⟩⟩, ⟨⟨false,10762537⟩,⟨false,10829498⟩⟩,
        ⟨⟨true,1124189⟩,⟨true,1115731⟩⟩, ⟨⟨false,116538⟩,⟨false,118102⟩⟩,
        ⟨⟨true,12729⟩,⟨true,11950⟩⟩, ⟨⟨false,1051⟩,⟨false,1746⟩⟩, ⟨⟨true,478⟩,⟨false,203⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13408063021221⟩,⟨false,13421086150596⟩⟩, [
        ⟨⟨false,13354514152043⟩,⟨false,13367559553452⟩⟩,
        ⟨⟨true,1134066963585⟩,⟨true,1131827586269⟩⟩,
        ⟨⟨false,106666835670⟩,⟨false,106967241079⟩⟩,
        ⟨⟨true,10357882281⟩,⟨true,10320028636⟩⟩, ⟨⟨false,1029953724⟩,⟨false,1034581900⟩⟩,
        ⟨⟨true,104718536⟩,⟨true,104161852⟩⟩, ⟨⟨false,10707088⟩,⟨false,10773822⟩⟩,
        ⟨⟨true,1117758⟩,⟨true,1109282⟩⟩, ⟨⟨false,115891⟩,⟨false,117503⟩⟩,
        ⟨⟨true,12677⟩,⟨true,11848⟩⟩, ⟨⟨false,1027⟩,⟨false,1766⟩⟩, ⟨⟨true,493⟩,⟨false,235⟩⟩], [
        ⟨⟨false,13408063021221⟩,⟨false,13421086150596⟩⟩,
        ⟨⟨true,1139250810067⟩,⟨true,1137008836748⟩⟩,
        ⟨⟨false,107183956964⟩,⟨false,107485075464⟩⟩,
        ⟨⟨true,10410300472⟩,⟨true,10372329247⟩⟩, ⟨⟨false,1035330181⟩,⟨false,1039975069⟩⟩,
        ⟨⟨true,105277943⟩,⟨true,104719035⟩⟩, ⟨⟨false,10765429⟩,⟨false,10832456⟩⟩,
        ⟨⟨true,1123937⟩,⟨true,1115430⟩⟩, ⟨⟨false,116541⟩,⟨false,118153⟩⟩,
        ⟨⟨true,12745⟩,⟨true,11918⟩⟩, ⟨⟨false,1035⟩,⟨false,1778⟩⟩, ⟨⟨true,494⟩,⟨false,235⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13410495910071⟩,⟨false,13423522334168⟩⟩, [
        ⟨⟨false,13356932791668⟩,⟨false,13369981490511⟩⟩,
        ⟨⟨true,1133805206306⟩,⟨true,1131565293098⟩⟩,
        ⟨⟨false,106695208428⟩,⟨false,106995691707⟩⟩,
        ⟨⟨true,10354802108⟩,⟨true,10316937724⟩⟩, ⟨⟨false,1030288618⟩,⟨false,1034918244⟩⟩,
        ⟨⟨true,104682087⟩,⟨true,104125176⟩⟩, ⟨⟨false,10711043⟩,⟨false,10777847⟩⟩,
        ⟨⟨true,1117347⟩,⟨true,1108821⟩⟩, ⟨⟨false,115915⟩,⟨false,117575⟩⟩,
        ⟨⟨true,12693⟩,⟨true,11816⟩⟩, ⟨⟨false,1011⟩,⟨false,1798⟩⟩, ⟨⟨true,509⟩,⟨false,267⟩⟩], [
        ⟨⟨false,13410495910071⟩,⟨false,13423522334168⟩⟩,
        ⟨⟨true,1138987505837⟩,⟨true,1136744995830⟩⟩,
        ⟨⟨false,107212497928⟩,⟨false,107513694501⟩⟩,
        ⟨⟨true,10407201984⟩,⟨true,10369219980⟩⟩, ⟨⟨false,1035667071⟩,⟨false,1040313416⟩⟩,
        ⟨⟨true,105241275⟩,⟨true,104682139⟩⟩, ⟨⟨false,10769407⟩,⟨false,10836505⟩⟩,
        ⟨⟨true,1123525⟩,⟨true,1114966⟩⟩, ⟨⟨false,116565⟩,⟨false,118225⟩⟩,
        ⟨⟨true,12761⟩,⟨true,11886⟩⟩, ⟨⟨false,1019⟩,⟨false,1810⟩⟩, ⟨⟨true,510⟩,⟨false,267⟩⟩,
        ⟨⟨true,253⟩,⟨false,519⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,962072674304⟩,⟨false,971889742409⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,962072674304⟩,⟨false,971889742409⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z105B0
