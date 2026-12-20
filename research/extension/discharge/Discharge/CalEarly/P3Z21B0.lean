import Discharge.CalEarly.P3Z21D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z21B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z21D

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

private def midA : Iv := ⟨⟨false,22420105045871⟩,⟨false,22422144142608⟩⟩
private def halfA : Iv := ⟨⟨false,4006898873694⟩,⟨false,4006962217013⟩⟩
private def midB : Iv := ⟨⟨false,30599529573991⟩,⟨false,30600580794018⟩⟩
private def halfB : Iv := ⟨⟨false,4171474434398⟩,⟨false,4172525654425⟩⟩
private def midDiff : Iv := ⟨⟨true,8179424528122⟩,⟨true,8178436651408⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133877742659⟩,⟨true,4133825451803⟩⟩,
    ⟨⟨false,131928649238⟩,⟨false,131929576930⟩⟩, ⟨⟨false,1167950705⟩,⟨false,1168041608⟩⟩,
    ⟨⟨true,13628178⟩,⟨true,13628047⟩⟩, ⟨⟨true,1036597⟩,⟨true,1036505⟩⟩,
    ⟨⟨false,10988⟩,⟨false,10993⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133822750343⟩,⟨false,4133880480059⟩⟩,
    ⟨⟨false,132754568020⟩,⟨false,132790590750⟩⟩, ⟨⟨false,1473250606⟩,⟨false,1473922810⟩⟩,
    ⟨⟨true,12757036⟩,⟨true,12744232⟩⟩, ⟨⟨true,1340092⟩,⟨true,1338807⟩⟩,
    ⟨⟨false,5993⟩,⟨false,6017⟩⟩, ⟨⟨false,2088⟩,⟨false,2096⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1772161069588⟩,⟨false,1772741211426⟩⟩, [
        ⟨⟨false,1761056744377⟩,⟨false,1761642123358⟩⟩,
        ⟨⟨true,197386873357⟩,⟨true,197230777903⟩⟩,
        ⟨⟨false,22119410749⟩,⟨false,22147296122⟩⟩, ⟨⟨true,2488399721⟩,⟨true,2484076863⟩⟩,
        ⟨⟨false,279346522⟩,⟨false,279969537⟩⟩, ⟨⟨true,31541774⟩,⟨true,31455849⟩⟩,
        ⟨⟨false,3546744⟩,⟨false,3558283⟩⟩, ⟨⟨true,401954⟩,⟨true,400415⟩⟩,
        ⟨⟨false,45250⟩,⟨false,45479⟩⟩, ⟨⟨true,5171⟩,⟨true,5099⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1772161069588⟩,⟨false,1772741211426⟩⟩,
        ⟨⟨true,198633942972⟩,⟨true,198477837233⟩⟩,
        ⟨⟨false,22259649768⟩,⟨false,22287605014⟩⟩, ⟨⟨true,2504207251⟩,⟨true,2499868630⟩⟩,
        ⟨⟨false,281127114⟩,⟨false,281752821⟩⟩, ⟨⟨true,31743212⟩,⟨true,31656879⟩⟩,
        ⟨⟨false,3569477⟩,⟨false,3581064⟩⟩, ⟨⟨true,404534⟩,⟨true,402984⟩⟩,
        ⟨⟨false,45542⟩,⟨false,45770⟩⟩, ⟨⟨true,5205⟩,⟨true,5133⟩⟩,
        ⟨⟨false,557⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3067754280701⟩,⟨false,3068709400534⟩⟩, [
        ⟨⟨false,3050491214710⟩,⟨false,3051455402545⟩⟩,
        ⟨⟨true,323187441306⟩,⟨true,322928189820⟩⟩,
        ⟨⟨false,34395196040⟩,⟨false,34439787624⟩⟩, ⟨⟨true,3691745969⟩,⟨true,3685123538⟩⟩,
        ⟨⟨false,397065987⟩,⟨false,397981199⟩⟩, ⟨⟨true,43135743⟩,⟨true,43014380⟩⟩,
        ⟨⟨false,4683601⟩,⟨false,4699330⟩⟩, ⟨⟨true,514461⟩,⟨true,512407⟩⟩,
        ⟨⟨false,56285⟩,⟨false,56607⟩⟩, ⟨⟨true,6293⟩,⟨true,6167⟩⟩,
        ⟨⟨false,640⟩,⟨false,739⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3067754280701⟩,⟨false,3068709400534⟩⟩,
        ⟨⟨true,325037037974⟩,⟨true,324777816853⟩⟩,
        ⟨⟨false,34594495628⟩,⟨false,34639186636⟩⟩, ⟨⟨true,3713358812⟩,⟨true,3706714344⟩⟩,
        ⟨⟨false,399416960⟩,⟨false,400335826⟩⟩, ⟨⟨true,43393505⟩,⟨true,43271609⟩⟩,
        ⟨⟨false,4711882⟩,⟨false,4727675⟩⟩, ⟨⟨true,517590⟩,⟨true,515528⟩⟩,
        ⟨⟨false,56630⟩,⟨false,56952⟩⟩, ⟨⟨true,6334⟩,⟨true,6207⟩⟩,
        ⟨⟨false,641⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4007113575559⟩,⟨false,4008304976240⟩⟩, [
        ⟨⟨false,3986616173563⟩,⟨false,3987819267703⟩⟩,
        ⟨⟨true,400860162219⟩,⟨true,400533051698⟩⟩,
        ⟨⟨false,40845116314⟩,⟨false,40899458664⟩⟩, ⟨⟨true,4230332339⟩,⟨true,4222545063⟩⟩,
        ⟨⟨false,441956328⟩,⟨false,442999130⟩⟩, ⟨⟨true,46907832⟩,⟨true,46773145⟩⟩,
        ⟨⟨false,4999068⟩,⟨false,5016167⟩⟩, ⟨⟨true,541150⟩,⟨true,538933⟩⟩,
        ⟨⟨false,58500⟩,⟨false,58881⟩⟩, ⟨⟨true,6506⟩,⟨true,6330⟩⟩,
        ⟨⟨false,631⟩,⟨false,779⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4007113575559⟩,⟨false,4008304976240⟩⟩,
        ⟨⟨true,402979211203⟩,⟨true,402652172582⟩⟩,
        ⟨⟨false,41066926654⟩,⟨false,41121380162⟩⟩, ⟨⟨true,4253832366⟩,⟨true,4246020764⟩⟩,
        ⟨⟨false,444465504⟩,⟨false,445512268⟩⟩, ⟨⟨true,47178939⟩,⟨true,47043684⟩⟩,
        ⟨⟨false,5028470⟩,⟨false,5045637⟩⟩, ⟨⟨true,544374⟩,⟨true,542148⟩⟩,
        ⟨⟨false,58852⟩,⟨false,59236⟩⟩, ⟨⟨true,6549⟩,⟨true,6371⟩⟩,
        ⟨⟨false,632⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4682562339557⟩,⟨false,4683898076277⟩⟩, [
        ⟨⟨false,4660485467705⟩,⟨false,4661834582046⟩⟩,
        ⟨⟨true,446895330772⟩,⟨true,446523654566⟩⟩,
        ⟨⟨false,43995871963⟩,⟨false,44055719697⟩⟩, ⟨⟨true,4447546705⟩,⟨true,4439206517⟩⟩,
        ⟨⟨false,456909463⟩,⟨false,458002882⟩⟩, ⟨⟨true,47947919⟩,⟨true,47808805⟩⟩,
        ⟨⟨false,5071032⟩,⟨false,5088533⟩⟩, ⟨⟨true,546221⟩,⟨true,543929⟩⟩,
        ⟨⟨false,58827⟩,⟨false,59257⟩⟩, ⟨⟨true,6555⟩,⟨true,6330⟩⟩,
        ⟨⟨false,615⟩,⟨false,811⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4682562339557⟩,⟨false,4683898076277⟩⟩,
        ⟨⟨true,449122964510⟩,⟨true,448751388148⟩⟩,
        ⟨⟨false,44225178384⟩,⟨false,44285141598⟩⟩, ⟨⟨true,4471566668⟩,⟨true,4463201411⟩⟩,
        ⟨⟨false,459454724⟩,⟨false,460552187⟩⟩, ⟨⟨true,48221550⟩,⟨true,48081860⟩⟩,
        ⟨⟨false,5100609⟩,⟨false,5118178⟩⟩, ⟨⟨true,549457⟩,⟨true,547159⟩⟩,
        ⟨⟨false,59179⟩,⟨false,59614⟩⟩, ⟨⟨true,6598⟩,⟨true,6372⟩⟩,
        ⟨⟨false,616⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5164233546255⟩,⟨false,5165654004495⟩⟩, [
        ⟨⟨false,5141461548106⟩,⟨false,5142896381730⟩⟩,
        ⟨⟨true,472670447438⟩,⟨true,472269481091⟩⟩,
        ⟨⟨false,45382618457⟩,⟨false,45445429778⟩⟩, ⟨⟨true,4522933577⟩,⟨true,4514354642⟩⟩,
        ⟨⟨false,461005621⟩,⟨false,462116513⟩⟩, ⟨⟨true,48173671⟩,⟨true,48033320⟩⟩,
        ⟨⟨false,5083388⟩,⟨false,5101005⟩⟩, ⟨⟨true,546935⟩,⟨true,544591⟩⟩,
        ⟨⟨false,58841⟩,⟨false,59319⟩⟩, ⟨⟨true,6587⟩,⟨true,6314⟩⟩,
        ⟨⟨false,599⟩,⟨false,843⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5164233546255⟩,⟨false,5165654004495⟩⟩,
        ⟨⟨true,474935735808⟩,⟨true,474534883782⟩⟩,
        ⟨⟨false,45613978149⟩,⟨false,45676906401⟩⟩, ⟨⟨true,4547066296⟩,⟨true,4538462085⟩⟩,
        ⟨⟨false,463557087⟩,⟨false,464672036⟩⟩, ⟨⟨true,48447645⟩,⟨true,48306719⟩⟩,
        ⟨⟨false,5112985⟩,⟨false,5130670⟩⟩, ⟨⟨true,550173⟩,⟨true,547822⟩⟩,
        ⟨⟨false,59193⟩,⟨false,59676⟩⟩, ⟨⟨true,6630⟩,⟨true,6356⟩⟩,
        ⟨⟨false,600⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5504882108248⟩,⟨false,5506349623429⟩⟩, [
        ⟨⟨false,5481850874352⟩,⟨false,5483333293887⟩⟩,
        ⟨⟨true,485876363864⟩,⟨true,485456069839⟩⟩,
        ⟨⟨false,45899615772⟩,⟨false,45963905457⟩⟩, ⟨⟨true,4543523922⟩,⟨true,4534856366⟩⟩,
        ⟨⟨false,461827355⟩,⟨false,462943088⟩⟩, ⟨⟨true,48207202⟩,⟨true,48066570⟩⟩,
        ⟨⟨false,5084724⟩,⟨false,5102399⟩⟩, ⟨⟨true,547014⟩,⟨true,544622⟩⟩,
        ⟨⟨false,58825⟩,⟨false,59351⟩⟩, ⟨⟨true,6619⟩,⟨true,6298⟩⟩,
        ⟨⟨false,583⟩,⟨false,875⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5504882108248⟩,⟨false,5506349623429⟩⟩,
        ⟨⟨true,488151926611⟩,⟨true,487731752505⟩⟩,
        ⟨⟨false,46131387503⟩,⟨false,46195794539⟩⟩, ⟨⟨true,4567673362⟩,⟨true,4558980486⟩⟩,
        ⟨⟨false,464379500⟩,⟨false,465499297⟩⟩, ⟨⟨true,48481203⟩,⟨true,48339998⟩⟩,
        ⟨⟨false,5114321⟩,⟨false,5132064⟩⟩, ⟨⟨true,550252⟩,⟨true,547853⟩⟩,
        ⟨⟨false,59177⟩,⟨false,59708⟩⟩, ⟨⟨true,6662⟩,⟨true,6340⟩⟩,
        ⟨⟨false,584⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5743806249043⟩,⟨false,5745297760410⟩⟩, [
        ⟨⟨false,5720704429196⟩,⟨false,5722211074810⟩⟩,
        ⟨⟨true,491593824038⟩,⟨true,491160681812⟩⟩,
        ⟨⟨false,46040216158⟩,⟨false,46105142613⟩⟩, ⟨⟨true,4547112285⟩,⟨true,4538420002⟩⟩,
        ⟨⟨false,461919874⟩,⟨false,463036518⟩⟩, ⟨⟨true,48209706⟩,⟨true,48069003⟩⟩,
        ⟨⟨false,5084766⟩,⟨false,5102490⟩⟩, ⟨⟨true,547046⟩,⟨true,544606⟩⟩,
        ⟨⟨false,58809⟩,⟨false,59383⟩⟩, ⟨⟨true,6651⟩,⟨true,6282⟩⟩,
        ⟨⟨false,567⟩,⟨false,907⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5743806249043⟩,⟨false,5745297760410⟩⟩,
        ⟨⟨true,493871174463⟩,⟨true,493438153404⟩⟩,
        ⟨⟨false,46272034340⟩,⟨false,46337078237⟩⟩, ⟨⟨true,4571262964⟩,⟨true,4562545350⟩⟩,
        ⟨⟨false,464472056⟩,⟨false,465592759⟩⟩, ⟨⟨true,48483707⟩,⟨true,48342431⟩⟩,
        ⟨⟨false,5114363⟩,⟨false,5132155⟩⟩, ⟨⟨true,550284⟩,⟨true,547837⟩⟩,
        ⟨⟨false,59161⟩,⟨false,59740⟩⟩, ⟨⟨true,6694⟩,⟨true,6324⟩⟩,
        ⟨⟨false,568⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5909998627752⟩,⟨false,5911500572028⟩⟩, [
        ⟨⟨false,5886888537308⟩,⟨false,5888405669784⟩⟩,
        ⟨⟨true,493091383767⟩,⟨true,492649611096⟩⟩,
        ⟨⟨false,46056612971⟩,⟨false,46121719020⟩⟩, ⟨⟨true,4547315521⟩,⟨true,4538619942⟩⟩,
        ⟨⟨false,461922440⟩,⟨false,463039179⟩⟩, ⟨⟨true,48209769⟩,⟨true,48069017⟩⟩,
        ⟨⟨false,5084750⟩,⟨false,5102522⟩⟩, ⟨⟨true,547078⟩,⟨true,544590⟩⟩,
        ⟨⟨false,58793⟩,⟨false,59415⟩⟩, ⟨⟨true,6683⟩,⟨true,6266⟩⟩,
        ⟨⟨false,551⟩,⟨false,939⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5909998627752⟩,⟨false,5911500572028⟩⟩,
        ⟨⟨true,495368834997⟩,⟨true,494927183477⟩⟩,
        ⟨⟨false,46288432455⟩,⟨false,46353655956⟩⟩, ⟨⟨true,4571466219⟩,⟨true,4562745305⟩⟩,
        ⟨⟨false,464474622⟩,⟨false,465595421⟩⟩, ⟨⟨true,48483770⟩,⟨true,48342445⟩⟩,
        ⟨⟨false,5114347⟩,⟨false,5132187⟩⟩, ⟨⟨true,550316⟩,⟨true,547821⟩⟩,
        ⟨⟨false,59145⟩,⟨false,59772⟩⟩, ⟨⟨true,6726⟩,⟨true,6308⟩⟩,
        ⟨⟨false,552⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6024642721266⟩,⟨false,6026151820517⟩⟩, [
        ⟨⟨false,6001529481739⟩,⟨false,6003053796841⟩⟩,
        ⟨⟨true,492405836891⟩,⟨true,491958180858⟩⟩,
        ⟨⟨false,46062843503⟩,⟨false,46128029198⟩⟩, ⟨⟨true,4547251600⟩,⟨true,4538554806⟩⟩,
        ⟨⟨false,461923126⟩,⟨false,463039923⟩⟩, ⟨⟨true,48209782⟩,⟨true,48068982⟩⟩,
        ⟨⟨false,5084734⟩,⟨false,5102554⟩⟩, ⟨⟨true,547095⟩,⟨true,544559⟩⟩,
        ⟨⟨false,58777⟩,⟨false,59447⟩⟩, ⟨⟨true,6700⟩,⟨true,6235⟩⟩,
        ⟨⟨false,535⟩,⟨false,971⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6024642721266⟩,⟨false,6026151820517⟩⟩,
        ⟨⟨true,494683255720⟩,⟨true,494235721111⟩⟩,
        ⟨⟨false,46294663340⟩,⟨false,46359966492⟩⟩, ⟨⟨true,4571402293⟩,⟨true,4562680165⟩⟩,
        ⟨⟨false,464475308⟩,⟨false,465596165⟩⟩, ⟨⟨true,48483783⟩,⟨true,48342410⟩⟩,
        ⟨⟨false,5114331⟩,⟨false,5132219⟩⟩, ⟨⟨true,550333⟩,⟨true,547790⟩⟩,
        ⟨⟨false,59129⟩,⟨false,59804⟩⟩, ⟨⟨true,6743⟩,⟨true,6277⟩⟩,
        ⟨⟨false,536⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6103072443329⟩,⟨false,6104589730313⟩⟩, [
        ⟨⟨false,6079941032517⟩,⟨false,6081473613118⟩⟩,
        ⟨⟨true,490756260921⟩,⟨true,490304528942⟩⟩,
        ⟨⟨false,46099022071⟩,⟨false,46164370513⟩⟩, ⟨⟨true,4546427813⟩,⟨true,4537725318⟩⟩,
        ⟨⟨false,461942500⟩,⟨false,463059505⟩⟩, ⟨⟨true,48209337⟩,⟨true,48068485⟩⟩,
        ⟨⟨false,5084724⟩,⟨false,5102592⟩⟩, ⟨⟨true,547111⟩,⟨true,544527⟩⟩,
        ⟨⟨false,58761⟩,⟨false,59479⟩⟩, ⟨⟨true,6716⟩,⟨true,6203⟩⟩,
        ⟨⟨false,519⟩,⟨false,1003⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6103072443329⟩,⟨false,6104589730313⟩⟩,
        ⟨⟨true,493033265850⟩,⟨true,492581656343⟩⟩,
        ⟨⟨false,46330851650⟩,⟨false,46396317545⟩⟩, ⟨⟨true,4570578269⟩,⟨true,4561850442⟩⟩,
        ⟨⟨false,464494686⟩,⟨false,465615752⟩⟩, ⟨⟨true,48483338⟩,⟨true,48341912⟩⟩,
        ⟨⟨false,5114321⟩,⟨false,5132257⟩⟩, ⟨⟨true,550349⟩,⟨true,547758⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59836⟩⟩, ⟨⟨true,6759⟩,⟨true,6245⟩⟩,
        ⟨⟨false,520⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6156284152143⟩,⟨false,6157809244846⟩⟩, [
        ⟨⟨false,6133117364387⟩,⟨false,6134657841370⟩⟩,
        ⟨⟨true,488833374426⟩,⟨true,488378780972⟩⟩,
        ⟨⟨false,46169562595⟩,⟨false,46235106841⟩⟩, ⟨⟨true,4543803610⟩,⟨true,4535090424⟩⟩,
        ⟨⟨false,462041413⟩,⟨false,463159006⟩⟩, ⟨⟨true,48205580⟩,⟨true,48064657⟩⟩,
        ⟨⟨false,5084845⟩,⟨false,5102762⟩⟩, ⟨⟨true,547127⟩,⟨true,544495⟩⟩,
        ⟨⟨false,58745⟩,⟨false,59511⟩⟩, ⟨⟨true,6732⟩,⟨true,6171⟩⟩,
        ⟨⟨false,503⟩,⟨false,1035⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6156284152143⟩,⟨false,6157809244846⟩⟩,
        ⟨⟨true,491109063275⟩,⟨true,490654593958⟩⟩,
        ⟨⟨false,46401441803⟩,⟨false,46467103489⟩⟩, ⟨⟨true,4567952170⟩,⟨true,4559213648⟩⟩,
        ⟨⟨false,464593671⟩,⟨false,465715326⟩⟩, ⟨⟨true,48479579⟩,⟨true,48338083⟩⟩,
        ⟨⟨false,5114442⟩,⟨false,5132427⟩⟩, ⟨⟨true,550365⟩,⟨true,547726⟩⟩,
        ⟨⟨false,59097⟩,⟨false,59868⟩⟩, ⟨⟨true,6775⟩,⟨true,6213⟩⟩,
        ⟨⟨false,504⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6192088129480⟩,⟨false,6193619999814⟩⟩, [
        ⟨⟨false,6168873738797⟩,⟨false,6170421077299⟩⟩,
        ⟨⟨true,486997328834⟩,⟨true,486540703477⟩⟩,
        ⟨⟨false,46264522070⟩,⟨false,46330261261⟩⟩, ⟨⟨true,4538857009⟩,⟨true,4530129263⟩⟩,
        ⟨⟨false,462300883⟩,⟨false,463419512⟩⟩, ⟨⟨true,48191900⟩,⟨true,48050863⟩⟩,
        ⟨⟨false,5085550⟩,⟨false,5103518⟩⟩, ⟨⟨true,547112⟩,⟨true,544432⟩⟩,
        ⟨⟨false,58729⟩,⟨false,59543⟩⟩, ⟨⟨true,6748⟩,⟨true,6139⟩⟩,
        ⟨⟨false,487⟩,⟨false,1067⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6192088129480⟩,⟨false,6193619999814⟩⟩,
        ⟨⟨true,489270538069⟩,⟨true,488814038763⟩⟩,
        ⟨⟨false,46496531357⟩,⟨false,46562387995⟩⟩, ⟨⟨true,4562998698⟩,⟨true,4554245608⟩⟩,
        ⟨⟨false,464853506⟩,⟨false,465976198⟩⟩, ⟨⟨true,48465878⟩,⟨true,48324268⟩⟩,
        ⟨⟨false,5115148⟩,⟨false,5133185⟩⟩, ⟨⟨true,550350⟩,⟨true,547663⟩⟩,
        ⟨⟨false,59081⟩,⟨false,59900⟩⟩, ⟨⟨true,6791⟩,⟨true,6181⟩⟩,
        ⟨⟨false,488⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6215980149950⟩,⟨false,6217517568384⟩⟩, [
        ⟨⟨false,6192712521633⟩,⟨false,6194265476999⟩⟩,
        ⟨⟨true,485409635400⟩,⟨true,484951554797⟩⟩,
        ⟨⟨false,46370719690⟩,⟨false,46436635455⟩⟩, ⟨⟨true,4531722841⟩,⟨true,4522978149⟩⟩,
        ⟨⟨false,462782184⟩,⟨false,463902325⟩⟩, ⟨⟨true,48159310⟩,⟨true,48018107⟩⟩,
        ⟨⟨false,5087745⟩,⟨false,5105771⟩⟩, ⟨⟨true,546985⟩,⟨true,544256⟩⟩,
        ⟨⟨false,58715⟩,⟨false,59577⟩⟩, ⟨⟨true,6764⟩,⟨true,6107⟩⟩,
        ⟨⟨false,471⟩,⟨false,1099⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6215980149950⟩,⟨false,6217517568384⟩⟩,
        ⟨⟨true,487679268321⟩,⟨true,487221315586⟩⟩,
        ⟨⟨false,46602970263⟩,⟨false,46669003515⟩⟩, ⟨⟨true,4555848182⟩,⟨true,4547078133⟩⟩,
        ⟨⟨false,465335920⟩,⟨false,466460124⟩⟩, ⟨⟨true,48433214⟩,⟨true,48291436⟩⟩,
        ⟨⟨false,5117349⟩,⟨false,5135442⟩⟩, ⟨⟨true,550223⟩,⟨true,547487⟩⟩,
        ⟨⟨false,59067⟩,⟨false,59934⟩⟩, ⟨⟨true,6807⟩,⟨true,6149⟩⟩,
        ⟨⟨false,472⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6231791611596⟩,⟨false,6233333385196⟩⟩, [
        ⟨⟨false,6208470805852⟩,⟨false,6210028168185⟩⟩,
        ⟨⟨true,484118762844⟩,⟨true,483659625260⟩⟩,
        ⟨⟨false,46476766166⟩,⟨false,46542833273⟩⟩, ⟨⟨true,4522985797⟩,⟨true,4514223440⟩⟩,
        ⟨⟨false,463504084⟩,⟨false,464626123⟩⟩, ⟨⟨true,48099513⟩,⟨true,47958074⟩⟩,
        ⟨⟨false,5092690⟩,⟨false,5110785⟩⟩, ⟨⟨true,546595⟩,⟨true,543816⟩⟩,
        ⟨⟨false,58726⟩,⟨false,59636⟩⟩, ⟨⟨true,6780⟩,⟨true,6075⟩⟩,
        ⟨⟨false,455⟩,⟨false,1131⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6231791611596⟩,⟨false,6233333385196⟩⟩,
        ⟨⟨true,486384014489⟩,⟨true,485925006454⟩⟩,
        ⟨⟨false,46709378746⟩,⟨false,46775563423⟩⟩, ⟨⟨true,4547081141⟩,⟨true,4538293405⟩⟩,
        ⟨⟨false,466060314⟩,⟨false,467186417⟩⟩, ⟨⟨true,48373208⟩,⟨true,48231196⟩⟩,
        ⟨⟨false,5122312⟩,⟨false,5140474⟩⟩, ⟨⟨true,549831⟩,⟨true,547046⟩⟩,
        ⟨⟨false,59078⟩,⟨false,59993⟩⟩, ⟨⟨true,6823⟩,⟨true,6117⟩⟩,
        ⟨⟨false,456⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6242169014886⟩,⟨false,6243714098703⟩⟩, [
        ⟨⟨false,6218799057146⟩,⟨false,6220359766107⟩⟩,
        ⟨⟨true,483113875829⟩,⟨true,482653956482⟩⟩,
        ⟨⟨false,46574736327⟩,⟨false,46640928518⟩⟩, ⟨⟨true,4513414639⟩,⟨true,4504635187⟩⟩,
        ⟨⟨false,464441065⟩,⟨false,465565254⟩⟩, ⟨⟨true,48007618⟩,⟨true,47865881⟩⟩,
        ⟨⟨false,5101700⟩,⟨false,5119873⟩⟩, ⟨⟨true,545727⟩,⟨true,542898⟩⟩,
        ⟨⟨false,58789⟩,⟨false,59748⟩⟩, ⟨⟨true,6796⟩,⟨true,6043⟩⟩,
        ⟨⟨false,439⟩,⟨false,1163⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6242169014886⟩,⟨false,6243714098703⟩⟩,
        ⟨⟨true,485374325485⟩,⟨true,484914536915⟩⟩,
        ⟨⟨false,46807818998⟩,⟨false,46874128896⟩⟩, ⟨⟨true,4537463866⟩,⟨true,4528658999⟩⟩,
        ⟨⟨false,467001828⟩,⟨false,468130087⟩⟩, ⟨⟨true,48280867⟩,⟨true,48138556⟩⟩,
        ⟨⟨false,5131367⟩,⟨false,5149607⟩⟩, ⟨⟨true,548960⟩,⟨true,546123⟩⟩,
        ⟨⟨false,59142⟩,⟨false,60106⟩⟩, ⟨⟨true,6839⟩,⟨true,6085⟩⟩,
        ⟨⟨false,440⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6248923665736⟩,⟨false,6250471200366⟩⟩, [
        ⟨⟨false,6225510817815⟩,⟨false,6227074001515⟩⟩,
        ⟨⟨true,482357227274⟩,⟨true,481896732200⟩⟩,
        ⟨⟨false,46660168067⟩,⟨false,46726460849⟩⟩, ⟨⟨true,4503753881⟩,⟨true,4494958737⟩⟩,
        ⟨⟨false,465535200⟩,⟨false,466661682⟩⟩, ⟨⟨true,47883523⟩,⟨true,47741437⟩⟩,
        ⟨⟨false,5115776⟩,⟨false,5134039⟩⟩, ⟨⟨true,544149⟩,⟨true,541265⟩⟩,
        ⟨⟨false,58949⟩,⟨false,59957⟩⟩, ⟨⟨true,6799⟩,⟨true,5998⟩⟩,
        ⟨⟨false,423⟩,⟨false,1195⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6248923665736⟩,⟨false,6250471200366⟩⟩,
        ⟨⟨true,484612826717⟩,⟨true,484152463112⟩⟩,
        ⟨⟨false,46893800060⟩,⟨false,46960210728⟩⟩, ⟨⟨true,4527740795⟩,⟨true,4518920189⟩⟩,
        ⟨⟨false,468103044⟩,⟨false,469233602⟩⟩, ⟨⟨true,48155968⟩,⟨true,48013306⟩⟩,
        ⟨⟨false,5145535⟩,⟨false,5163864⟩⟩, ⟨⟨true,547367⟩,⟨true,544478⟩⟩,
        ⟨⟨false,59303⟩,⟨false,60316⟩⟩, ⟨⟨true,6842⟩,⟨true,6040⟩⟩,
        ⟨⟨false,424⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5641647610895⟩,⟨false,5648460411640⟩⟩, [
        ⟨⟨false,5605823723848⟩,⟨false,5612643250851⟩⟩,
        ⟨⟨true,633109596963⟩,⟨true,631844577529⟩⟩,
        ⟨⟨false,71312336760⟩,⟨false,71511886730⟩⟩, ⟨⟨true,8088344560⟩,⟨true,8059290162⟩⟩,
        ⟨⟨false,912010697⟩,⟨false,916044269⟩⟩, ⟨⟨true,103882236⟩,⟨true,103339545⟩⟩,
        ⟨⟨false,11724325⟩,⟨false,11795774⟩⟩, ⟨⟨true,1341122⟩,⟨true,1331836⟩⟩,
        ⟨⟨false,151465⟩,⟨false,152683⟩⟩, ⟨⟨true,17420⟩,⟨true,17232⟩⟩,
        ⟨⟨false,1940⟩,⟨false,2012⟩⟩, ⟨⟨true,253⟩,⟨true,196⟩⟩], [
        ⟨⟨false,5641647610895⟩,⟨false,5648460411640⟩⟩,
        ⟨⟨true,637160728915⟩,⟨true,635893209988⟩⟩,
        ⟨⟨false,71770494511⟩,⟨false,71970701017⟩⟩, ⟨⟨true,8140375938⟩,⟨true,8111204260⟩⟩,
        ⟨⟨false,917900634⟩,⟨false,921952445⟩⟩, ⟨⟨true,104553964⟩,⟨true,104008629⟩⟩,
        ⟨⟨false,11800426⟩,⟨false,11872241⟩⟩, ⟨⟨true,1349834⟩,⟨true,1340501⟩⟩,
        ⟨⟨false,152454⟩,⟨false,153677⟩⟩, ⟨⟨true,17534⟩,⟨true,17345⟩⟩,
        ⟨⟨false,1954⟩,⟨false,2024⟩⟩, ⟨⟨true,254⟩,⟨true,199⟩⟩, ⟨⟨true,1⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9186803197308⟩,⟨false,9197370734845⟩⟩, [
        ⟨⟨false,9133858857746⟩,⟨false,9144440820427⟩⟩,
        ⟨⟨true,980329266539⟩,⟨true,978397322467⟩⟩,
        ⟨⟨false,105414573702⟩,⟨false,105709478821⟩⟩,
        ⟨⟨true,11462459214⟩,⟨true,11421027841⟩⟩, ⟨⟨false,1243982409⟩,⟨false,1249536871⟩⟩,
        ⟨⟨true,136901121⟩,⟨true,136177946⟩⟩, ⟨⟨false,14978129⟩,⟨false,15070509⟩⟩,
        ⟨⟨true,1666457⟩,⟨true,1654757⟩⟩, ⟨⟨false,183550⟩,⟨false,185071⟩⟩,
        ⟨⟨true,20671⟩,⟨true,20405⟩⟩, ⟨⟨false,2235⟩,⟨false,2358⟩⟩, ⟨⟨true,312⟩,⟨true,201⟩⟩], [
        ⟨⟨false,9186803197308⟩,⟨false,9197370734845⟩⟩,
        ⟨⟨true,986068848503⟩,⟨true,984133671833⟩⟩,
        ⟨⟨false,106039394884⟩,⟨false,106335178540⟩⟩,
        ⟨⟨true,11531013942⟩,⟨true,11489428304⟩⟩, ⟨⟨false,1251505925⟩,⟨false,1257083801⟩⟩,
        ⟨⟨true,137735648⟩,⟨true,137009164⟩⟩, ⟨⟨false,15070344⟩,⟨false,15163180⟩⟩,
        ⟨⟨true,1676783⟩,⟨true,1665026⟩⟩, ⟨⟨false,184698⟩,⟨false,186226⟩⟩,
        ⟨⟨true,20801⟩,⟨true,20532⟩⟩, ⟨⟨false,2249⟩,⟨false,2373⟩⟩, ⟨⟨true,313⟩,⟨true,204⟩⟩,
        ⟨⟨true,17⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11394602186395⟩,⟨false,11407180410454⟩⟩, [
        ⟨⟨false,11333912266338⟩,⟨false,11346510755580⟩⟩,
        ⟨⟨true,1164726393360⟩,⟨true,1162449431826⟩⟩,
        ⟨⟨false,120850462072⟩,⟨false,121189373449⟩⟩,
        ⟨⟨true,12765192391⟩,⟨true,12718770092⟩⟩, ⟨⟨false,1353350637⟩,⟨false,1359436618⟩⟩,
        ⟨⟨true,146194420⟩,⟨true,145416771⟩⟩, ⟨⟨false,15760357⟩,⟨false,15858204⟩⟩,
        ⟨⟨true,1733390⟩,⟨true,1721119⟩⟩, ⟨⟨false,189172⟩,⟨false,190791⟩⟩,
        ⟨⟨true,21181⟩,⟨true,20865⟩⟩, ⟨⟨false,2250⟩,⟨false,2426⟩⟩, ⟨⟨true,344⟩,⟨true,185⟩⟩], [
        ⟨⟨false,11394602186395⟩,⟨false,11407180410454⟩⟩,
        ⟨⟨true,1171117331051⟩,⟨true,1168836980430⟩⟩,
        ⟨⟨false,121530163984⟩,⟨false,121870022644⟩⟩,
        ⟨⟨true,12838393772⟩,⟨true,12791806616⟩⟩, ⟨⟨false,1361266686⟩,⟨false,1367377396⟩⟩,
        ⟨⟨true,147062403⟩,⟨true,146281297⟩⟩, ⟨⟨false,15855407⟩,⟨false,15953721⟩⟩,
        ⟨⟨true,1743957⟩,⟨true,1731630⟩⟩, ⟨⟨false,190342⟩,⟨false,191967⟩⟩,
        ⟨⟨true,21313⟩,⟨true,20992⟩⟩, ⟨⟨false,2264⟩,⟨false,2441⟩⟩, ⟨⟨true,345⟩,⟨true,188⟩⟩,
        ⟨⟨true,33⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12757234380450⟩,⟨false,12770851471655⟩⟩, [
        ⟨⟨false,12693285636288⟩,⟨false,12706926683960⟩⟩,
        ⟨⟨true,1258700959454⟩,⟨true,1256248314671⟩⟩,
        ⟨⟨false,127346760878⟩,⟨false,127705193630⟩⟩,
        ⟨⟨true,13218625698⟩,⟨true,13170323404⟩⟩, ⟨⟨false,1384848869⟩,⟨false,1391103347⟩⟩,
        ⟨⟨true,148413617⟩,⟨true,147621471⟩⟩, ⟨⟨false,15915171⟩,⟨false,16014260⟩⟩,
        ⟨⟨true,1744415⟩,⟨true,1732008⟩⟩, ⟨⟨false,189918⟩,⟨false,191594⟩⟩,
        ⟨⟨true,21262⟩,⟨true,20895⟩⟩, ⟨⟨false,2234⟩,⟨false,2458⟩⟩, ⟨⟨true,376⟩,⟨true,169⟩⟩], [
        ⟨⟨false,12757234380450⟩,⟨false,12770851471655⟩⟩,
        ⟨⟨true,1265318423176⟩,⟨true,1262862383189⟩⟩,
        ⟨⟨false,128042263858⟩,⟨false,128401663042⟩⟩,
        ⟨⟨true,13292935757⟩,⟨true,13244465931⟩⟩, ⟨⟨false,1392842591⟩,⟨false,1399122079⟩⟩,
        ⟨⟨true,149287099⟩,⟨true,148491468⟩⟩, ⟨⟨false,16010607⟩,⟨false,16110166⟩⟩,
        ⟨⟨true,1755010⟩,⟨true,1742549⟩⟩, ⟨⟨false,191090⟩,⟨false,192772⟩⟩,
        ⟨⟨true,21394⟩,⟨true,21022⟩⟩, ⟨⟨false,2248⟩,⟨false,2473⟩⟩, ⟨⟨true,377⟩,⟨true,172⟩⟩,
        ⟨⟨true,49⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13590709508899⟩,⟨false,13604838478607⟩⟩, [
        ⟨⟨false,13525524243837⟩,⟨false,13539679189068⟩⟩,
        ⟨⟨true,1303945848484⟩,⟨true,1301404994660⟩⟩,
        ⟨⟨false,129811807163⟩,⟨false,130178445463⟩⟩,
        ⟨⟨true,13354622763⟩,⟨true,13305678319⟩⟩, ⟨⟨false,1392323180⟩,⟨false,1398624033⟩⟩,
        ⟨⟨true,148831792⟩,⟨true,148036421⟩⟩, ⟨⟨false,15938310⟩,⟨false,16037647⟩⟩,
        ⟨⟨true,1745749⟩,⟨true,1733283⟩⟩, ⟨⟨false,189967⟩,⟨false,191691⟩⟩,
        ⟨⟨true,21294⟩,⟨true,20879⟩⟩, ⟨⟨false,2218⟩,⟨false,2490⟩⟩, ⟨⟨true,408⟩,⟨true,153⟩⟩], [
        ⟨⟨false,13590709508899⟩,⟨false,13604838478607⟩⟩,
        ⟨⟨true,1310631195014⟩,⟨true,1308086960258⟩⟩,
        ⟨⟨false,130511059445⟩,⟨false,130878668862⟩⟩,
        ⟨⟨true,13429141554⟩,⟨true,13380028999⟩⟩, ⟨⟨false,1400328518⟩,⟨false,1406654425⟩⟩,
        ⟨⟨true,149705928⟩,⟨true,148907068⟩⟩, ⟨⟨false,16033786⟩,⟨false,16133590⟩⟩,
        ⟨⟨true,1756347⟩,⟨true,1743825⟩⟩, ⟨⟨false,191139⟩,⟨false,192869⟩⟩,
        ⟨⟨true,21426⟩,⟨true,21006⟩⟩, ⟨⟨false,2232⟩,⟨false,2505⟩⟩, ⟨⟨true,409⟩,⟨true,156⟩⟩,
        ⟨⟨true,65⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14095953929529⟩,⟨false,14110318331605⟩⟩, [
        ⟨⟨false,14030370188232⟩,⟨false,14044761514654⟩⟩,
        ⟨⟨true,1323896667270⟩,⟨true,1321311852323⟩⟩,
        ⟨⟨false,130605890009⟩,⟨false,130975715744⟩⟩,
        ⟨⟨true,13386835784⟩,⟨true,13337702821⟩⟩, ⟨⟨false,1393627973⟩,⟨false,1399939076⟩⟩,
        ⟨⟨true,148886006⟩,⟨true,148090075⟩⟩, ⟨⟨false,15940515⟩,⟨false,16039921⟩⟩,
        ⟨⟨true,1745867⟩,⟨true,1733352⟩⟩, ⟨⟨false,189951⟩,⟨false,191723⟩⟩,
        ⟨⟨true,21326⟩,⟨true,20863⟩⟩, ⟨⟨false,2202⟩,⟨false,2522⟩⟩, ⟨⟨true,440⟩,⟨true,137⟩⟩], [
        ⟨⟨false,14095953929529⟩,⟨false,14110318331605⟩⟩,
        ⟨⟨true,1330598076016⟩,⟨true,1328009887858⟩⟩,
        ⟨⟨false,131305797044⟩,⟨false,131676594860⟩⟩,
        ⟨⟨true,13461381598⟩,⟨true,13412080433⟩⟩, ⟨⟨false,1401634430⟩,⟨false,1407970588⟩⟩,
        ⟨⟨true,149760190⟩,⟨true,148960771⟩⟩, ⟨⟨false,16035992⟩,⟨false,16135864⟩⟩,
        ⟨⟨true,1756465⟩,⟨true,1743894⟩⟩, ⟨⟨false,191123⟩,⟨false,192901⟩⟩,
        ⟨⟨true,21458⟩,⟨true,20990⟩⟩, ⟨⟨false,2216⟩,⟨false,2537⟩⟩, ⟨⟨true,441⟩,⟨true,140⟩⟩,
        ⟨⟨true,81⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14399486492665⟩,⟨false,14413947381541⟩⟩, [
        ⟨⟨false,14333808308111⟩,⟨false,14348296477294⟩⟩,
        ⟨⟨true,1331358582043⟩,⟨true,1328751757643⟩⟩,
        ⟨⟨false,130793851306⟩,⟨false,131164750672⟩⟩,
        ⟨⟨true,13391753759⟩,⟨true,13342578914⟩⟩, ⟨⟨false,1393757378⟩,⟨false,1400070012⟩⟩,
        ⟨⟨true,148889577⟩,⟨true,148093560⟩⟩, ⟨⟨false,15940587⟩,⟨false,16040043⟩⟩,
        ⟨⟨true,1745899⟩,⟨true,1733336⟩⟩, ⟨⟨false,189935⟩,⟨false,191755⟩⟩,
        ⟨⟨true,21358⟩,⟨true,20847⟩⟩, ⟨⟨false,2186⟩,⟨false,2554⟩⟩, ⟨⟨true,472⟩,⟨true,121⟩⟩], [
        ⟨⟨false,14399486492665⟩,⟨false,14413947381541⟩⟩,
        ⟨⟨true,1338062438807⟩,⟨true,1335452243046⟩⟩,
        ⟨⟨false,131493823363⟩,⟨false,131865694959⟩⟩,
        ⟨⟨true,13466301345⟩,⟨true,13416958283⟩⟩, ⟨⟨false,1401763886⟩,⟨false,1408101573⟩⟩,
        ⟨⟨true,149763763⟩,⟨true,148964257⟩⟩, ⟨⟨false,16036064⟩,⟨false,16135986⟩⟩,
        ⟨⟨true,1756497⟩,⟨true,1743878⟩⟩, ⟨⟨false,191107⟩,⟨false,192933⟩⟩,
        ⟨⟨true,21490⟩,⟨true,20974⟩⟩, ⟨⟨false,2200⟩,⟨false,2569⟩⟩, ⟨⟨true,473⟩,⟨true,124⟩⟩,
        ⟨⟨true,97⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14580205541474⟩,⟨false,14594697126733⟩⟩, [
        ⟨⟨false,14514517399316⟩,⟨false,14529036338328⟩⟩,
        ⟨⟨true,1333090413008⟩,⟨true,1330472314998⟩⟩,
        ⟨⟨false,130813570783⟩,⟨false,131184713116⟩⟩,
        ⟨⟨true,13392006957⟩,⟨true,13342827534⟩⟩, ⟨⟨false,1393760671⟩,⟨false,1400073425⟩⟩,
        ⟨⟨true,148889651⟩,⟨true,148093586⟩⟩, ⟨⟨false,15940571⟩,⟨false,16040075⟩⟩,
        ⟨⟨true,1745931⟩,⟨true,1733320⟩⟩, ⟨⟨false,189919⟩,⟨false,191787⟩⟩,
        ⟨⟨true,21390⟩,⟨true,20831⟩⟩, ⟨⟨false,2170⟩,⟨false,2586⟩⟩, ⟨⟨true,504⟩,⟨true,105⟩⟩], [
        ⟨⟨false,14580205541474⟩,⟨false,14594697126733⟩⟩,
        ⟨⟨true,1339794395218⟩,⟨true,1337172925870⟩⟩,
        ⟨⟨false,131513544512⟩,⟨false,131885659087⟩⟩,
        ⟨⟨true,13466554565⟩,⟨true,13417206927⟩⟩, ⟨⟨false,1401767179⟩,⟨false,1408104986⟩⟩,
        ⟨⟨true,149763837⟩,⟨true,148964283⟩⟩, ⟨⟨false,16036048⟩,⟨false,16136018⟩⟩,
        ⟨⟨true,1756529⟩,⟨true,1743862⟩⟩, ⟨⟨false,191091⟩,⟨false,192965⟩⟩,
        ⟨⟨true,21522⟩,⟨true,20958⟩⟩, ⟨⟨false,2184⟩,⟨false,2601⟩⟩, ⟨⟨true,505⟩,⟨true,108⟩⟩,
        ⟨⟨true,113⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14686832584351⟩,⟨false,14701341280940⟩⟩, [
        ⟨⟨false,14621141796038⟩,⟨false,14635677875367⟩⟩,
        ⟨⟨true,1332503718338⟩,⟨true,1329879176793⟩⟩,
        ⟨⟨false,130818794281⟩,⟨false,131190016020⟩⟩,
        ⟨⟨true,13391954673⟩,⟨true,13342774089⟩⟩, ⟨⟨false,1393761216⟩,⟨false,1400074029⟩⟩,
        ⟨⟨true,148889664⟩,⟨true,148093551⟩⟩, ⟨⟨false,15940555⟩,⟨false,16040107⟩⟩,
        ⟨⟨true,1745948⟩,⟨true,1733289⟩⟩, ⟨⟨false,189903⟩,⟨false,191819⟩⟩,
        ⟨⟨true,21407⟩,⟨true,20800⟩⟩, ⟨⟨false,2154⟩,⟨false,2618⟩⟩, ⟨⟨true,521⟩,⟨true,74⟩⟩], [
        ⟨⟨false,14686832584351⟩,⟨false,14701341280940⟩⟩,
        ⟨⟨true,1339207673994⟩,⟨true,1336579761354⟩⟩,
        ⟨⟨false,131518768295⟩,⟨false,131890962279⟩⟩,
        ⟨⟨true,13466502280⟩,⟨true,13417153478⟩⟩, ⟨⟨false,1401767724⟩,⟨false,1408105590⟩⟩,
        ⟨⟨true,149763850⟩,⟨true,148964248⟩⟩, ⟨⟨false,16036032⟩,⟨false,16136050⟩⟩,
        ⟨⟨true,1756546⟩,⟨true,1743831⟩⟩, ⟨⟨false,191075⟩,⟨false,192997⟩⟩,
        ⟨⟨true,21539⟩,⟨true,20927⟩⟩, ⟨⟨false,2168⟩,⟨false,2633⟩⟩, ⟨⟨true,522⟩,⟨true,77⟩⟩,
        ⟨⟨true,129⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14749175800431⟩,⟨false,14763704393632⟩⟩, [
        ⟨⟨false,14683471026973⟩,⟨false,14698027077401⟩⟩,
        ⟨⟨true,1331215423929⟩,⟨true,1328586673124⟩⟩,
        ⟨⟨false,130846605005⟩,⟨false,131217989640⟩⟩,
        ⟨⟨true,13391330140⟩,⟨true,13342144133⟩⟩, ⟨⟨false,1393775719⟩,⟨false,1400088733⟩⟩,
        ⟨⟨true,148889340⟩,⟨true,148093176⟩⟩, ⟨⟨false,15940542⟩,⟨false,16040142⟩⟩,
        ⟨⟨true,1745964⟩,⟨true,1733257⟩⟩, ⟨⟨false,189887⟩,⟨false,191851⟩⟩,
        ⟨⟨true,21423⟩,⟨true,20768⟩⟩, ⟨⟨false,2138⟩,⟨false,2650⟩⟩, ⟨⟨true,537⟩,⟨true,42⟩⟩], [
        ⟨⟨false,14749175800431⟩,⟨false,14763704393632⟩⟩,
        ⟨⟨true,1337919065483⟩,⟨true,1335286944459⟩⟩,
        ⟨⟨false,131546586322⟩,⟨false,131918943200⟩⟩,
        ⟨⟨true,13465877573⟩,⟨true,13416523344⟩⟩, ⟨⟨false,1401782232⟩,⟨false,1408120299⟩⟩,
        ⟨⟨true,149763526⟩,⟨true,148963873⟩⟩, ⟨⟨false,16036019⟩,⟨false,16136085⟩⟩,
        ⟨⟨true,1756562⟩,⟨true,1743799⟩⟩, ⟨⟨false,191059⟩,⟨false,193029⟩⟩,
        ⟨⟨true,21555⟩,⟨true,20895⟩⟩, ⟨⟨false,2152⟩,⟨false,2665⟩⟩, ⟨⟨true,538⟩,⟨true,45⟩⟩,
        ⟨⟨true,145⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14785300557167⟩,⟨false,14799846577900⟩⟩, [
        ⟨⟨false,14719572057878⟩,⟨false,14734145610905⟩⟩,
        ⟨⟨true,1329918706038⟩,⟨true,1327287087548⟩⟩,
        ⟨⟨false,130893871224⟩,⟨false,131265443768⟩⟩,
        ⟨⟨true,13389582162⟩,⟨true,13340386302⟩⟩, ⟨⟨false,1393841244⟩,⟨false,1400154781⟩⟩,
        ⟨⟨true,148886874⟩,⟨true,148090638⟩⟩, ⟨⟨false,15940613⟩,⟨false,16040264⟩⟩,
        ⟨⟨true,1745980⟩,⟨true,1733225⟩⟩, ⟨⟨false,189871⟩,⟨false,191883⟩⟩,
        ⟨⟨true,21439⟩,⟨true,20736⟩⟩, ⟨⟨false,2122⟩,⟨false,2682⟩⟩, ⟨⟨true,553⟩,⟨true,10⟩⟩], [
        ⟨⟨false,14785300557167⟩,⟨false,14799846577900⟩⟩,
        ⟨⟨true,1336621470246⟩,⟨true,1333986482703⟩⟩,
        ⟨⟨false,131593885443⟩,⟨false,131966430236⟩⟩,
        ⟨⟨true,13464128346⟩,⟨true,13414764257⟩⟩, ⟨⟨false,1401847806⟩,⟨false,1408186393⟩⟩,
        ⟨⟨true,149761058⟩,⟨true,148961333⟩⟩, ⟨⟨false,16036091⟩,⟨false,16136207⟩⟩,
        ⟨⟨true,1756578⟩,⟨true,1743767⟩⟩, ⟨⟨false,191043⟩,⟨false,193061⟩⟩,
        ⟨⟨true,21571⟩,⟨true,20863⟩⟩, ⟨⟨false,2136⟩,⟨false,2697⟩⟩, ⟨⟨true,554⟩,⟨true,13⟩⟩,
        ⟨⟨true,161⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14806045610235⟩,⟨false,14820605121896⟩⟩, [
        ⟨⟨false,14740289610835⟩,⟨false,14754876712669⟩⟩,
        ⟨⟨true,1328856897971⟩,⟨true,1326223281161⟩⟩,
        ⟨⟨false,130948687448⟩,⟨false,131320437394⟩⟩,
        ⟨⟨true,13386731468⟩,⟨true,13337522677⟩⟩, ⟨⟨false,1393990546⟩,⟨false,1400304988⟩⟩,
        ⟨⟨true,148879019⟩,⟨true,148082683⟩⟩, ⟨⟨false,15941010⟩,⟨false,16040710⟩⟩,
        ⟨⟨true,1745982⟩,⟨true,1733179⟩⟩, ⟨⟨false,189855⟩,⟨false,191915⟩⟩,
        ⟨⟨true,21455⟩,⟨true,20704⟩⟩, ⟨⟨false,2106⟩,⟨false,2714⟩⟩, ⟨⟨true,569⟩,⟨false,22⟩⟩], [
        ⟨⟨false,14806045610235⟩,⟨false,14820605121896⟩⟩,
        ⟨⟨true,1335558232100⟩,⟨true,1332921247265⟩⟩,
        ⟨⟨false,131648776578⟩,⟨false,132021498811⟩⟩,
        ⟨⟨true,13461273701⟩,⟨true,13411896673⟩⟩, ⟨⟨false,1401997318⟩,⟨false,1408336809⟩⟩,
        ⟨⟨true,149753195⟩,⟨true,148953364⟩⟩, ⟨⟨false,16036488⟩,⟨false,16136653⟩⟩,
        ⟨⟨true,1756580⟩,⟨true,1743721⟩⟩, ⟨⟨false,191027⟩,⟨false,193093⟩⟩,
        ⟨⟨true,21587⟩,⟨true,20831⟩⟩, ⟨⟨false,2120⟩,⟨false,2729⟩⟩, ⟨⟨true,570⟩,⟨false,19⟩⟩,
        ⟨⟨true,177⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14817852025579⟩,⟨false,14832421251930⟩⟩, [
        ⟨⟨false,14752069649131⟩,⟨false,14766666503404⟩⟩,
        ⟨⟨true,1328071583141⟩,⟨true,1325436541966⟩⟩,
        ⟨⟨false,131001267756⟩,⟨false,131373170064⟩⟩,
        ⟨⟨true,13383195525⟩,⟨true,13333972642⟩⟩, ⟨⟨false,1394229362⟩,⟨false,1400545037⟩⟩,
        ⟨⟨true,148862842⟩,⟨true,148066358⟩⟩, ⟨⟨false,15942089⟩,⟨false,16041844⟩⟩,
        ⟨⟨true,1745930⟩,⟨true,1733079⟩⟩, ⟨⟨false,189839⟩,⟨false,191947⟩⟩,
        ⟨⟨true,21471⟩,⟨true,20672⟩⟩, ⟨⟨false,2090⟩,⟨false,2746⟩⟩, ⟨⟨true,585⟩,⟨false,54⟩⟩], [
        ⟨⟨false,14817852025579⟩,⟨false,14832421251930⟩⟩,
        ⟨⟨true,1334771143406⟩,⟨true,1332132734884⟩⟩,
        ⟨⟨false,131701476696⟩,⟨false,132074351381⟩⟩,
        ⟨⟨true,13457729633⟩,⟨true,13408338495⟩⟩, ⟨⟨false,1402236686⟩,⟨false,1408577411⟩⟩,
        ⟨⟨true,149736980⟩,⟨true,148937003⟩⟩, ⟨⟨false,16037569⟩,⟨false,16137794⟩⟩,
        ⟨⟨true,1756528⟩,⟨true,1743621⟩⟩, ⟨⟨false,191011⟩,⟨false,193125⟩⟩,
        ⟨⟨true,21603⟩,⟨true,20799⟩⟩, ⟨⟨false,2104⟩,⟨false,2761⟩⟩, ⟨⟨true,586⟩,⟨false,51⟩⟩,
        ⟨⟨true,193⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14824511124280⟩,⟨false,14839087009472⟩⟩, [
        ⟨⟨false,14758706204500⟩,⟨false,14773309738664⟩⟩,
        ⟨⟨true,1327526333225⟩,⟨true,1324890281650⟩⟩,
        ⟨⟨false,131046194517⟩,⟨false,131418220226⟩⟩,
        ⟨⟨true,13379482974⟩,⟨true,13330246375⟩⟩, ⟨⟨false,1394537039⟩,⟨false,1400854159⟩⟩,
        ⟨⟨true,148837290⟩,⟨true,148040618⟩⟩, ⟨⟨false,15944198⟩,⟨false,16044013⟩⟩,
        ⟨⟨true,1745777⟩,⟨true,1732876⟩⟩, ⟨⟨false,189829⟩,⟨false,191986⟩⟩,
        ⟨⟨true,21487⟩,⟨true,20640⟩⟩, ⟨⟨false,2074⟩,⟨false,2778⟩⟩, ⟨⟨true,601⟩,⟨false,86⟩⟩], [
        ⟨⟨false,14824511124280⟩,⟨false,14839087009472⟩⟩,
        ⟨⟨true,1334224030534⟩,⟨true,1331584611702⟩⟩,
        ⟨⟨false,131746557851⟩,⟨false,132119556081⟩⟩,
        ⟨⟨true,13454004245⟩,⟨true,13404599373⟩⟩, ⟨⟨false,1402545433⟩,⟨false,1408887606⟩⟩,
        ⟨⟨true,149711339⟩,⟨true,148911173⟩⟩, ⟨⟨false,16039683⟩,⟨false,16139971⟩⟩,
        ⟨⟨true,1756373⟩,⟨true,1743418⟩⟩, ⟨⟨false,191001⟩,⟨false,193164⟩⟩,
        ⟨⟨true,21619⟩,⟨true,20767⟩⟩, ⟨⟨false,2088⟩,⟨false,2793⟩⟩, ⟨⟨true,602⟩,⟨false,83⟩⟩,
        ⟨⟨true,209⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14828233384504⟩,⟨false,14842813668348⟩⟩, [
        ⟨⟨false,14762410664493⟩,⟨false,14777018606841⟩⟩,
        ⟨⟨true,1327164288006⟩,⟨true,1324527532694⟩⟩,
        ⟨⟨false,131081651469⟩,⟨false,131453773445⟩⟩,
        ⟨⟨true,13376003349⟩,⟨true,13326754382⟩⟩, ⟨⟨false,1394879221⟩,⟨false,1401197866⟩⟩,
        ⟨⟨true,148803589⟩,⟨true,148006698⟩⟩, ⟨⟨false,15947505⟩,⟨false,16047387⟩⟩,
        ⟨⟨true,1745472⟩,⟨true,1732521⟩⟩, ⟨⟨false,189837⟩,⟨false,192042⟩⟩,
        ⟨⟨true,21503⟩,⟨true,20608⟩⟩, ⟨⟨false,2058⟩,⟨false,2810⟩⟩, ⟨⟨true,617⟩,⟨false,118⟩⟩], [
        ⟨⟨false,14828233384504⟩,⟨false,14842813668348⟩⟩,
        ⟨⟨true,1333860238398⟩,⟨true,1331220115388⟩⟩,
        ⟨⟨false,131782186597⟩,⟨false,132155281281⟩⟩,
        ⟨⟨true,13450507691⟩,⟨true,13401090418⟩⟩, ⟨⟨false,1402889286⟩,⟨false,1409232990⟩⟩,
        ⟨⟨true,149677473⟩,⟨true,148877087⟩⟩, ⟨⟨false,16043005⟩,⟨false,16143361⟩⟩,
        ⟨⟨true,1756066⟩,⟨true,1743060⟩⟩, ⟨⟨false,191009⟩,⟨false,193221⟩⟩,
        ⟨⟨true,21635⟩,⟨true,20735⟩⟩, ⟨⟨false,2072⟩,⟨false,2825⟩⟩, ⟨⟨true,618⟩,⟨false,115⟩⟩,
        ⟨⟨true,225⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14830295399859⟩,⟨false,14844878504735⟩⟩, [
        ⟨⟨false,14764459427286⟩,⟨false,14779070193222⟩⟩,
        ⟨⟨true,1326931988805⟩,⟨true,1324294753646⟩⟩,
        ⟨⟨false,131108031754⟩,⟨false,131480226711⟩⟩,
        ⟨⟨true,13373002920⟩,⟨true,13323743427⟩⟩, ⟨⟨false,1395221002⟩,⟨false,1401541134⟩⟩,
        ⟨⟨true,148764615⟩,⟨true,147967484⟩⟩, ⟨⟨false,15951939⟩,⟨false,16051892⟩⟩,
        ⟨⟨true,1744986⟩,⟨true,1731984⟩⟩, ⟨⟨false,189872⟩,⟨false,192125⟩⟩,
        ⟨⟨true,21519⟩,⟨true,20576⟩⟩, ⟨⟨false,2042⟩,⟨false,2842⟩⟩, ⟨⟨true,633⟩,⟨false,150⟩⟩], [
        ⟨⟨false,14830295399859⟩,⟨false,14844878504735⟩⟩,
        ⟨⟨true,1333626431846⟩,⟨true,1330985828210⟩⟩,
        ⟨⟨false,131808738598⟩,⟨false,132181906474⟩⟩,
        ⟨⟨true,13447487670⟩,⟨true,13398059830⟩⟩, ⟨⟨false,1403233302⟩,⟨false,1409578506⟩⟩,
        ⟨⟨true,149638243⟩,⟨true,148837613⟩⟩, ⟨⟨false,16047467⟩,⟨false,16147895⟩⟩,
        ⟨⟨true,1755577⟩,⟨true,1742520⟩⟩, ⟨⟨false,191044⟩,⟨false,193304⟩⟩,
        ⟨⟨true,21651⟩,⟨true,20703⟩⟩, ⟨⟨false,2056⟩,⟨false,2857⟩⟩, ⟨⟨true,634⟩,⟨false,147⟩⟩,
        ⟨⟨true,241⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,687194767360⟩,⟨true,677377699255⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,687194767360⟩,⟨true,677377699255⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z21B0
