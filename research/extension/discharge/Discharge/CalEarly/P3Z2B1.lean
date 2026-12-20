import Discharge.CalEarly.P3Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z2B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z2D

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

private def midA : Iv := ⟨⟨false,22344843109423⟩,⟨false,22346883384176⟩⟩
private def halfA : Iv := ⟨⟨false,4004579378917⟩,⟨false,4004642877305⟩⟩
private def midB : Iv := ⟨⟨false,30560738858378⟩,⟨false,30561790744948⟩⟩
private def halfB : Iv := ⟨⟨false,4210264483468⟩,⟨false,4211316370038⟩⟩
private def midDiff : Iv := ⟨⟨true,8215895748958⟩,⟨true,8214907360771⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131946032595⟩,⟨true,4131893908244⟩⟩,
    ⟨⟨false,131895098483⟩,⟨false,131896031119⟩⟩, ⟨⟨false,1164599537⟩,⟨false,1164690519⟩⟩,
    ⟨⟨true,13632937⟩,⟨true,13632797⟩⟩, ⟨⟨true,1033443⟩,⟨true,1033350⟩⟩,
    ⟨⟨false,11014⟩,⟨false,11019⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131889706773⟩,⟨false,4131950270161⟩⟩,
    ⟨⟨false,134087805593⟩,⟨false,134123851996⟩⟩, ⟨⟨false,1498181177⟩,⟨false,1498857226⟩⟩,
    ⟨⟨true,13236700⟩,⟨true,13223559⟩⟩, ⟨⟨true,1387952⟩,⟨true,1386636⟩⟩,
    ⟨⟨false,6629⟩,⟨false,6653⟩⟩, ⟨⟨false,2207⟩,⟨false,2216⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1753252907968⟩,⟨false,1753826288320⟩⟩, [
        ⟨⟨false,1742263277708⟩,⟨false,1742841817044⟩⟩,
        ⟨⟨true,195314141901⟩,⟨true,195160048168⟩⟩,
        ⟨⟨false,21890979754⟩,⟨false,21918503071⟩⟩, ⟨⟨true,2463115137⟩,⟨true,2458848270⟩⟩,
        ⟨⟨false,276557011⟩,⟨false,277172026⟩⟩, ⟨⟨true,31231901⟩,⟨true,31147068⟩⟩,
        ⟨⟨false,3512532⟩,⟨false,3523920⟩⟩, ⟨⟨true,398140⟩,⟨true,396619⟩⟩,
        ⟨⟨false,44827⟩,⟨false,45054⟩⟩, ⟨⟨true,5125⟩,⟨true,5053⟩⟩,
        ⟨⟨false,550⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1753252907968⟩,⟨false,1753826288320⟩⟩,
        ⟨⟨true,196548544840⟩,⟨true,196394440111⟩⟩,
        ⟨⟨false,22029818130⟩,⟨false,22057410506⟩⟩, ⟨⟨true,2478767435⟩,⟨true,2474484993⟩⟩,
        ⟨⟨false,278320425⟩,⟨false,278938093⟩⟩, ⟨⟨true,31431432⟩,⟨true,31346192⟩⟩,
        ⟨⟨false,3535044⟩,⟨false,3546490⟩⟩, ⟨⟨true,400697⟩,⟨true,399165⟩⟩,
        ⟨⟨false,45118⟩,⟨false,45344⟩⟩, ⟨⟨true,5158⟩,⟨true,5087⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3036809682414⟩,⟨false,3037754133121⟩⟩, [
        ⟨⟨false,3019715807263⟩,⟨false,3020669198033⟩⟩,
        ⟨⟨true,319973595170⟩,⟨true,319717545313⟩⟩,
        ⟨⟨false,34058168901⟩,⟨false,34102203050⟩⟩, ⟨⟨true,3656075384⟩,⟨true,3649535576⟩⟩,
        ⟨⟨false,393286997⟩,⟨false,394190875⟩⟩, ⟨⟨true,42730845⟩,⟨true,42610975⟩⟩,
        ⟨⟨false,4640329⟩,⟨false,4655864⟩⟩, ⟨⟨true,509772⟩,⟨true,507743⟩⟩,
        ⟨⟨false,55779⟩,⟨false,56100⟩⟩, ⟨⟨true,6240⟩,⟨true,6116⟩⟩,
        ⟨⟨false,632⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3036809682414⟩,⟨false,3037754133121⟩⟩,
        ⟨⟨true,321805327367⟩,⟨true,321549306334⟩⟩,
        ⟨⟨false,34255571291⟩,⟨false,34299703742⟩⟩, ⟨⟨true,3677485438⟩,⟨true,3670923848⟩⟩,
        ⟨⟨false,395616247⟩,⟨false,396523729⟩⟩, ⟨⟨true,42986264⟩,⟨true,42865861⟩⟩,
        ⟨⟨false,4668347⟩,⟨false,4683952⟩⟩, ⟨⟨true,512875⟩,⟨true,510836⟩⟩,
        ⟨⟨false,56122⟩,⟨false,56445⟩⟩, ⟨⟨true,6277⟩,⟨true,6154⟩⟩,
        ⟨⟨false,640⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3968748425037⟩,⟨false,3969926978171⟩⟩, [
        ⟨⟨false,3948443878183⟩,⟨false,3949633967349⟩⟩,
        ⟨⟨true,397055305175⟩,⟨true,396732104367⟩⟩,
        ⟨⟨false,40460916447⟩,⟨false,40514600270⟩⟩, ⟨⟨true,4190875618⟩,⟨true,4183182785⟩⟩,
        ⟨⟨false,437875033⟩,⟨false,438905239⟩⟩, ⟨⟨true,46478567⟩,⟨true,46345512⟩⟩,
        ⟨⟨false,4953850⟩,⟨false,4970747⟩⟩, ⟨⟨true,536301⟩,⟨true,534113⟩⟩,
        ⟨⟨false,57981⟩,⟨false,58364⟩⟩, ⟨⟨true,6453⟩,⟨true,6279⟩⟩,
        ⟨⟨false,623⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3968748425037⟩,⟨false,3969926978171⟩⟩,
        ⟨⟨true,399154596818⟩,⟨true,398831465803⟩⟩,
        ⟨⟨false,40680677927⟩,⟨false,40734471680⟩⟩, ⟨⟨true,4214160678⟩,⟨true,4206443795⟩⟩,
        ⟨⟨false,440361512⟩,⟨false,441395624⟩⟩, ⟨⟨true,46747254⟩,⟨true,46613629⟩⟩,
        ⟨⟨false,4982985⟩,⟨false,4999955⟩⟩, ⟨⟨true,539500⟩,⟨true,537299⟩⟩,
        ⟨⟨false,58329⟩,⟨false,58714⟩⟩, ⟨⟨true,6491⟩,⟨true,6317⟩⟩,
        ⟨⟨false,631⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4639808525519⟩,⟨false,4641130249276⟩⟩, [
        ⟨⟨false,4617933522830⟩,⟨false,4619268450783⟩⟩,
        ⟨⟨true,442809564349⟩,⟨true,442442208869⟩⟩,
        ⟨⟨false,43593703251⟩,⟨false,43652843006⟩⟩, ⟨⟨true,4406934532⟩,⟨true,4398693558⟩⟩,
        ⟨⟨false,452754560⟩,⟨false,453834966⟩⟩, ⟨⟨true,47513924⟩,⟨true,47376475⟩⟩,
        ⟨⟨false,5025516⟩,⟨false,5042811⟩⟩, ⟨⟨true,541356⟩,⟨true,539091⟩⟩,
        ⟨⟨false,58306⟩,⟨false,58739⟩⟩, ⟨⟨true,6502⟩,⟨true,6279⟩⟩,
        ⟨⟨false,607⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4639808525519⟩,⟨false,4641130249276⟩⟩,
        ⟨⟨true,445016863766⟩,⟨true,444649605737⟩⟩,
        ⟨⟨false,43820923880⟩,⟨false,43880177861⟩⟩, ⟨⟨true,4430737165⟩,⟨true,4422471405⟩⟩,
        ⟨⟨false,455276974⟩,⟨false,456361365⟩⟩, ⟨⟨true,47785126⟩,⟨true,47647096⟩⟩,
        ⟨⟨false,5054823⟩,⟨false,5072194⟩⟩, ⟨⟨true,544564⟩,⟨true,542289⟩⟩,
        ⟨⟨false,58656⟩,⟨false,59090⟩⟩, ⟨⟨true,6540⟩,⟨true,6317⟩⟩,
        ⟨⟨false,615⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5119031063955⟩,⟨false,5120436913861⟩⟩, [
        ⟨⟨false,5096463691588⟩,⟨false,5097883735675⟩⟩,
        ⟨⟨true,468468125147⟩,⟨true,468071713450⟩⟩,
        ⟨⟨false,44974958338⟩,⟨false,45037039444⟩⟩, ⟨⟨true,4482063481⟩,⟨true,4473585420⟩⟩,
        ⟨⟨false,456838974⟩,⟨false,457936736⟩⟩, ⟨⟨true,47739145⟩,⟨true,47600467⟩⟩,
        ⟨⟨false,5037850⟩,⟨false,5055258⟩⟩, ⟨⟨true,542067⟩,⟨true,539753⟩⟩,
        ⟨⟨false,58320⟩,⟨false,58801⟩⟩, ⟨⟨true,6534⟩,⟨true,6263⟩⟩,
        ⟨⟨false,591⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5119031063955⟩,⟨false,5120436913861⟩⟩,
        ⟨⟨true,470712950642⟩,⟨true,470316650759⟩⟩,
        ⟨⟨false,45204226343⟩,⟨false,45266423105⟩⟩, ⟨⟨true,4505978610⟩,⟨true,4497475554⟩⟩,
        ⟨⟨false,459367575⟩,⟨false,460469346⟩⟩, ⟨⟨true,48010692⟩,⟨true,47871431⟩⟩,
        ⟨⟨false,5067175⟩,⟨false,5084660⟩⟩, ⟨⟨true,545278⟩,⟨true,542951⟩⟩,
        ⟨⟨false,58670⟩,⟨false,59152⟩⟩, ⟨⟨true,6572⟩,⟨true,6301⟩⟩,
        ⟨⟨false,599⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5458433393748⟩,⟨false,5459886010189⟩⟩, [
        ⟨⟨false,5435607293308⟩,⟨false,5437074629721⟩⟩,
        ⟨⟨true,481637092483⟩,⟨true,481221482862⟩⟩,
        ⟨⟨false,45490947883⟩,⟨false,45554498687⟩⟩, ⟨⟨true,4502630253⟩,⟨true,4494064015⟩⟩,
        ⟨⟨false,457660439⟩,⟨false,458763025⟩⟩, ⟨⟨true,47772689⟩,⟨true,47633732⟩⟩,
        ⟨⟨false,5039187⟩,⟨false,5056654⟩⟩, ⟨⟨true,542147⟩,⟨true,539784⟩⟩,
        ⟨⟨false,58304⟩,⟨false,58833⟩⟩, ⟨⟨true,6566⟩,⟨true,6247⟩⟩,
        ⟨⟨false,575⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5458433393748⟩,⟨false,5459886010189⟩⟩,
        ⟨⟨true,483892180700⟩,⟨true,483476688454⟩⟩,
        ⟨⟨false,45720627789⟩,⟨false,45784294663⟩⟩, ⟨⟨true,4526562114⟩,⟨true,4517970833⟩⟩,
        ⟨⟨false,460189721⟩,⟨false,461296319⟩⟩, ⟨⟨true,48044265⟩,⟨true,47904726⟩⟩,
        ⟨⟨false,5068512⟩,⟨false,5086057⟩⟩, ⟨⟨true,545358⟩,⟨true,542982⟩⟩,
        ⟨⟨false,58654⟩,⟨false,59184⟩⟩, ⟨⟨true,6604⟩,⟨true,6285⟩⟩,
        ⟨⟨false,583⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5696826761261⟩,⟨false,5698303236377⟩⟩, [
        ⟨⟨false,5673930021496⟩,⟨false,5675421445594⟩⟩,
        ⟨⟨true,487350655594⟩,⟨true,486922266979⟩⟩,
        ⟨⟨false,45631657043⟩,⟨false,45695842187⟩⟩, ⟨⟨true,4506226170⟩,⟨true,4497635265⟩⟩,
        ⟨⟨false,457753278⟩,⟨false,458856769⟩⟩, ⟨⟨true,47775204⟩,⟨true,47636177⟩⟩,
        ⟨⟨false,5039229⟩,⟨false,5056745⟩⟩, ⟨⟨true,542179⟩,⟨true,539768⟩⟩,
        ⟨⟨false,58288⟩,⟨false,58865⟩⟩, ⟨⟨true,6598⟩,⟨true,6231⟩⟩,
        ⟨⟨false,559⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5696826761261⟩,⟨false,5698303236377⟩⟩,
        ⟨⟨true,489607535279⟩,⟨true,489179265292⟩⟩,
        ⟨⟨false,45861383556⟩,⟨false,45925684863⟩⟩, ⟨⟨true,4530159273⟩,⟨true,4521543320⟩⟩,
        ⟨⟨false,460282593⟩,⟨false,461390099⟩⟩, ⟨⟨true,48046781⟩,⟨true,47907171⟩⟩,
        ⟨⟨false,5068554⟩,⟨false,5086148⟩⟩, ⟨⟨true,545390⟩,⟨true,542966⟩⟩,
        ⟨⟨false,58638⟩,⟨false,59216⟩⟩, ⟨⟨true,6636⟩,⟨true,6269⟩⟩,
        ⟨⟨false,567⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5862890680139⟩,⟨false,5864377520636⟩⟩, [
        ⟨⟨false,5839985616017⟩,⟨false,5841487459501⟩⟩,
        ⟨⟨true,488853792672⟩,⟨true,488416808067⟩⟩,
        ⟨⟨false,45648161294⟩,⟨false,45712526075⟩⟩, ⟨⟨true,4506431247⟩,⟨true,4497837030⟩⟩,
        ⟨⟨false,457755874⟩,⟨false,458859458⟩⟩, ⟨⟨true,47775267⟩,⟨true,47636192⟩⟩,
        ⟨⟨false,5039213⟩,⟨false,5056777⟩⟩, ⟨⟨true,542211⟩,⟨true,539752⟩⟩,
        ⟨⟨false,58272⟩,⟨false,58897⟩⟩, ⟨⟨true,6630⟩,⟨true,6215⟩⟩,
        ⟨⟨false,543⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5862890680139⟩,⟨false,5864377520636⟩⟩,
        ⟨⟨true,491110774074⟩,⟨true,490673908089⟩⟩,
        ⟨⟨false,45877889122⟩,⟨false,45942370078⟩⟩, ⟨⟨true,4530364366⟩,⟨true,4521745104⟩⟩,
        ⟨⟨false,460285189⟩,⟨false,461392789⟩⟩, ⟨⟨true,48046844⟩,⟨true,47907186⟩⟩,
        ⟨⟨false,5068538⟩,⟨false,5086180⟩⟩, ⟨⟨true,545422⟩,⟨true,542950⟩⟩,
        ⟨⟨false,58622⟩,⟨false,59248⟩⟩, ⟨⟨true,6668⟩,⟨true,6253⟩⟩,
        ⟨⟨false,551⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5977613568280⟩,⟨false,5979107527539⟩⟩, [
        ⟨⟨false,5954705384076⟩,⟨false,5956214373653⟩⟩,
        ⟨⟨true,488172862295⟩,⟨true,487730009064⟩⟩,
        ⟨⟨false,45654334413⟩,⟨false,45718778313⟩⟩, ⟨⟨true,4506368131⟩,⟨true,4497772711⟩⟩,
        ⟨⟨false,457756546⟩,⟨false,458860193⟩⟩, ⟨⟨true,47775280⟩,⟨true,47636157⟩⟩,
        ⟨⟨false,5039197⟩,⟨false,5056809⟩⟩, ⟨⟨true,542228⟩,⟨true,539721⟩⟩,
        ⟨⟨false,58256⟩,⟨false,58929⟩⟩, ⟨⟨true,6647⟩,⟨true,6184⟩⟩,
        ⟨⟨false,527⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5977613568280⟩,⟨false,5979107527539⟩⟩,
        ⟨⟨true,490429811699⟩,⟨true,489987077368⟩⟩,
        ⟨⟨false,45884062590⟩,⟨false,45948622668⟩⟩, ⟨⟨true,4530301246⟩,⟨true,4521680783⟩⟩,
        ⟨⟨false,460285861⟩,⟨false,461393524⟩⟩, ⟨⟨true,48046857⟩,⟨true,47907151⟩⟩,
        ⟨⟨false,5068522⟩,⟨false,5086212⟩⟩, ⟨⟨true,545439⟩,⟨true,542919⟩⟩,
        ⟨⟨false,58606⟩,⟨false,59280⟩⟩, ⟨⟨true,6685⟩,⟨true,6222⟩⟩,
        ⟨⟨false,535⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6056212644445⟩,⟨false,6057714779717⟩⟩, [
        ⟨⟨false,6033286330336⟩,⟨false,6034803573404⟩⟩,
        ⟨⟨true,486523520629⟩,⟨true,486076595219⟩⟩,
        ⟨⟨false,45690430796⟩,⟨false,45755036926⟩⟩, ⟨⟨true,4505547859⟩,⟨true,4496946769⟩⟩,
        ⟨⟨false,457775800⟩,⟨false,458879653⟩⟩, ⟨⟨true,47774838⟩,⟨true,47635663⟩⟩,
        ⟨⟨false,5039187⟩,⟨false,5056847⟩⟩, ⟨⟨true,542244⟩,⟨true,539689⟩⟩,
        ⟨⟨false,58240⟩,⟨false,58961⟩⟩, ⟨⟨true,6663⟩,⟨true,6152⟩⟩,
        ⟨⟨false,511⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6056212644445⟩,⟨false,6057714779717⟩⟩,
        ⟨⟨true,488780057902⟩,⟨true,488333252428⟩⟩,
        ⟨⟨false,45920168650⟩,⟨false,45984890964⟩⟩, ⟨⟨true,4529480741⟩,⟨true,4520854605⟩⟩,
        ⟨⟨false,460305121⟩,⟨false,461412991⟩⟩, ⟨⟨true,48046415⟩,⟨true,47906657⟩⟩,
        ⟨⟨false,5068512⟩,⟨false,5086250⟩⟩, ⟨⟨true,545455⟩,⟨true,542887⟩⟩,
        ⟨⟨false,58590⟩,⟨false,59312⟩⟩, ⟨⟨true,6701⟩,⟨true,6190⟩⟩,
        ⟨⟨false,519⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6109618209726⟩,⟨false,6111128158367⟩⟩, [
        ⟨⟨false,6086656491737⟩,⟨false,6088181638724⟩⟩,
        ⟨⟨true,484596427317⟩,⟨true,484146638346⟩⟩,
        ⟨⟨false,45761025456⟩,⟨false,45825827186⟩⟩, ⟨⟨true,4502925283⟩,⟨true,4494313525⟩⟩,
        ⟨⟨false,457874515⟩,⟨false,458978959⟩⟩, ⟨⟨true,47771095⟩,⟨true,47631850⟩⟩,
        ⟨⟨false,5039308⟩,⟨false,5057017⟩⟩, ⟨⟨true,542260⟩,⟨true,539657⟩⟩,
        ⟨⟨false,58224⟩,⟨false,58993⟩⟩, ⟨⟨true,6679⟩,⟨true,6120⟩⟩,
        ⟨⟨false,495⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6109618209726⟩,⟨false,6111128158367⟩⟩,
        ⟨⟨true,486851649339⟩,⟨true,486401981956⟩⟩,
        ⟨⟨false,45990812840⟩,⟨false,46055730743⟩⟩, ⟨⟨true,4526856280⟩,⟨true,4518219470⟩⟩,
        ⟨⟨false,460403910⟩,⟨false,461512368⟩⟩, ⟨⟨true,48042671⟩,⟨true,47902843⟩⟩,
        ⟨⟨false,5068633⟩,⟨false,5086420⟩⟩, ⟨⟨true,545471⟩,⟨true,542855⟩⟩,
        ⟨⟨false,58574⟩,⟨false,59344⟩⟩, ⟨⟨true,6717⟩,⟨true,6158⟩⟩,
        ⟨⟨false,503⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6145606175221⟩,⟨false,6147122921782⟩⟩, [
        ⟨⟨false,6122596715128⟩,⟨false,6124128743983⟩⟩,
        ⟨⟨true,482752985182⟩,⟨true,482301159350⟩⟩,
        ⟨⟨false,45856263086⟩,⟨false,45921259954⟩⟩, ⟨⟨true,4497969568⟩,⟨true,4489343250⟩⟩,
        ⟨⟨false,458134183⟩,⟨false,459239665⟩⟩, ⟨⟨true,47757416⟩,⟨true,47618060⟩⟩,
        ⟨⟨false,5040011⟩,⟨false,5057773⟩⟩, ⟨⟨true,542245⟩,⟨true,539594⟩⟩,
        ⟨⟨false,58208⟩,⟨false,59025⟩⟩, ⟨⟨true,6695⟩,⟨true,6088⟩⟩,
        ⟨⟨false,479⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6145606175221⟩,⟨false,6147122921782⟩⟩,
        ⟨⟨true,485005723029⟩,⟨true,484554020711⟩⟩,
        ⟨⟨false,46086180650⟩,⟨false,46151293696⟩⟩, ⟨⟨true,4521893698⟩,⟨true,4513242324⟩⟩,
        ⟨⟨false,460663941⟩,⟨false,461773440⟩⟩, ⟨⟨true,48028974⟩,⟨true,47889032⟩⟩,
        ⟨⟨false,5069339⟩,⟨false,5087177⟩⟩, ⟨⟨true,545456⟩,⟨true,542792⟩⟩,
        ⟨⟨false,58558⟩,⟨false,59376⟩⟩, ⟨⟨true,6733⟩,⟨true,6126⟩⟩,
        ⟨⟨false,487⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6169656989128⟩,⟨false,6171179310598⟩⟩, [
        ⟨⟨false,6146594036115⟩,⟨false,6148131708800⟩⟩,
        ⟨⟨true,481156206919⟩,⟨true,480702919750⟩⟩,
        ⟨⟨false,45962970514⟩,⟨false,46028144456⟩⟩, ⟨⟨true,4490807681⟩,⟨true,4482164388⟩⟩,
        ⟨⟨false,458616917⟩,⟨false,459723912⟩⟩, ⟨⟨true,47724763⟩,⟨true,47585236⟩⟩,
        ⟨⟨false,5042209⟩,⟨false,5060027⟩⟩, ⟨⟨true,542118⟩,⟨true,539418⟩⟩,
        ⟨⟨false,58194⟩,⟨false,59059⟩⟩, ⟨⟨true,6711⟩,⟨true,6056⟩⟩,
        ⟨⟨false,463⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6169656989128⟩,⟨false,6171179310598⟩⟩,
        ⟨⟨true,483405354574⟩,⟨true,482952192743⟩⟩,
        ⟨⟨false,46193130080⟩,⟨false,46258420240⟩⟩, ⟨⟨true,4514715429⟩,⟨true,4506047067⟩⟩,
        ⟨⟨false,461147788⟩,⟨false,462258800⟩⟩, ⟨⟨true,47996246⟩,⟨true,47856133⟩⟩,
        ⟨⟨false,5071542⟩,⟨false,5089436⟩⟩, ⟨⟨true,545329⟩,⟨true,542616⟩⟩,
        ⟨⟨false,58544⟩,⟨false,59410⟩⟩, ⟨⟨true,6749⟩,⟨true,6094⟩⟩,
        ⟨⟨false,471⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6185597563399⟩,⟨false,6187124268706⟩⟩, [
        ⟨⟨false,6162481085112⟩,⟨false,6164023193640⟩⟩,
        ⟨⟨true,479855837313⟩,⟨true,479401487389⟩⟩,
        ⟨⟨false,46069711234⟩,⟨false,46135037228⟩⟩, ⟨⟨true,4482020487⟩,⟨true,4473359466⟩⟩,
        ⟨⟨false,459342382⟩,⟨false,460451278⟩⟩, ⟨⟨true,47664720⟩,⟨true,47524954⟩⟩,
        ⟨⟨false,5047170⟩,⟨false,5065057⟩⟩, ⟨⟨true,541726⟩,⟨true,538977⟩⟩,
        ⟨⟨false,58205⟩,⟨false,59118⟩⟩, ⟨⟨true,6727⟩,⟨true,6024⟩⟩,
        ⟨⟨false,447⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6185597563399⟩,⟨false,6187124268706⟩⟩,
        ⟨⟨true,482100578573⟩,⟨true,481646355663⟩⟩,
        ⟨⟨false,46300234593⟩,⟨false,46365676885⟩⟩, ⟨⟨true,4505898112⟩,⟨true,4497211997⟩⟩,
        ⟨⟨false,461875754⟩,⟨false,462988670⟩⟩, ⟨⟨true,47935994⟩,⟨true,47795644⟩⟩,
        ⟨⟨false,5076523⟩,⟨false,5094484⟩⟩, ⟨⟨true,544936⟩,⟨true,542175⟩⟩,
        ⟨⟨false,58555⟩,⟨false,59470⟩⟩, ⟨⟨true,6765⟩,⟨true,6062⟩⟩,
        ⟨⟨false,455⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6196075598527⟩,⟨false,6197605641471⟩⟩, [
        ⟨⟨false,6172909563947⟩,⟨false,6174455046721⟩⟩,
        ⟨⟨true,478841939907⟩,⟨true,478386802720⟩⟩,
        ⟨⟨false,46168487800⟩,⟨false,46233939689⟩⟩, ⟨⟨true,4472377561⟩,⟨true,4463699347⟩⟩,
        ⟨⟨false,460285704⟩,⟨false,461396757⟩⟩, ⟨⟨true,47572272⟩,⟨true,47432205⟩⟩,
        ⟨⟨false,5056227⟩,⟨false,5074192⟩⟩, ⟨⟨true,540855⟩,⟨true,538056⟩⟩,
        ⟨⟨false,58269⟩,⟨false,59231⟩⟩, ⟨⟨true,6743⟩,⟨true,5992⟩⟩,
        ⟨⟨false,431⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6196075598527⟩,⟨false,6197605641471⟩⟩,
        ⟨⟨true,481081843196⟩,⟨true,480626834258⟩⟩,
        ⟨⟨false,46399484430⟩,⟨false,46465052751⟩⟩, ⟨⟨true,4496208791⟩,⟨true,4487505449⟩⟩,
        ⟨⟨false,462823634⟩,⟨false,463938715⟩⟩, ⟨⟨true,47843097⟩,⟨true,47702445⟩⟩,
        ⟨⟨false,5085627⟩,⟨false,5103664⟩⟩, ⟨⟨true,544061⟩,⟨true,541251⟩⟩,
        ⟨⟨false,58620⟩,⟨false,59583⟩⟩, ⟨⟨true,6781⟩,⟨true,6030⟩⟩,
        ⟨⟨false,439⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6202906176257⟩,⟨false,6204438694425⟩⟩, [
        ⟨⟨false,6179696827846⟩,⟨false,6181244809924⟩⟩,
        ⟨⟨true,478077296687⟩,⟨true,477621578746⟩⟩,
        ⟨⟨false,46254763933⟩,⟨false,46320317243⟩⟩, ⟨⟨true,4462627886⟩,⟨true,4453933867⟩⟩,
        ⟨⟨false,461389168⟩,⟨false,462502530⟩⟩, ⟨⟨true,47447204⟩,⟨true,47306785⟩⟩,
        ⟨⟨false,5070405⟩,⟨false,5088457⟩⟩, ⟨⟨true,539262⟩,⟨true,536411⟩⟩,
        ⟨⟨false,58430⟩,⟨false,59441⟩⟩, ⟨⟨true,6746⟩,⟨true,5947⟩⟩,
        ⟨⟨false,415⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6202906176257⟩,⟨false,6204438694425⟩⟩,
        ⟨⟨true,480312305153⟩,⟨true,479856716153⟩⟩,
        ⟨⟨false,46486314562⟩,⟨false,46551984483⟩⟩, ⟨⟨true,4486396317⟩,⟨true,4477677123⟩⟩,
        ⟨⟨false,463934229⟩,⟨false,465051621⟩⟩, ⟨⟨true,47717221⟩,⟨true,47576214⟩⟩,
        ⟨⟨false,5099896⟩,⟨false,5118023⟩⟩, ⟨⟨true,542460⟩,⟨true,539596⟩⟩,
        ⟨⟨false,58782⟩,⟨false,59793⟩⟩, ⟨⟨true,6784⟩,⟨true,5985⟩⟩,
        ⟨⟨false,423⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5796803638866⟩,⟨false,5803813215861⟩⟩, [
        ⟨⟨false,5759287246394⟩,⟨false,5766304964542⟩⟩,
        ⟨⟨true,656682211039⟩,⟨true,655358261321⟩⟩,
        ⟨⟨false,74674527760⟩,⟨false,74886036798⟩⟩, ⟨⟨true,8551229377⟩,⟨true,8520085936⟩⟩,
        ⟨⟨false,973389199⟩,⟨false,977758720⟩⟩, ⟨⟨true,111944525⟩,⟨true,111350597⟩⟩,
        ⟨⟨false,12754204⟩,⟨false,12833182⟩⟩, ⟨⟨true,1473061⟩,⟨true,1462702⟩⟩,
        ⟨⟨false,167942⟩,⟨false,169310⟩⟩, ⟨⟨true,19497⟩,⟨true,19292⟩⟩,
        ⟨⟨false,2197⟩,⟨false,2268⟩⟩, ⟨⟨true,287⟩,⟨true,231⟩⟩], [
        ⟨⟨false,5796803638866⟩,⟨false,5803813215861⟩⟩,
        ⟨⟨true,660965313280⟩,⟨true,659638777418⟩⟩,
        ⟨⟨false,75163565389⟩,⟨false,75375776600⟩⟩, ⟨⟨true,8607300624⟩,⟨true,8576029738⟩⟩,
        ⟨⟨false,979797117⟩,⟨false,984186704⟩⟩, ⟨⟨true,112682358⟩,⟨true,112085498⟩⟩,
        ⟨⟨false,12838590⟩,⟨false,12917979⟩⟩, ⟨⟨true,1482819⟩,⟨true,1472405⟩⟩,
        ⟨⟨false,169058⟩,⟨false,170434⟩⟩, ⟨⟨true,19629⟩,⟨true,19421⟩⟩,
        ⟨⟨false,2212⟩,⟨false,2285⟩⟩, ⟨⟨true,288⟩,⟨true,232⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9428371202443⟩,⟨false,9439232847827⟩⟩, [
        ⟨⟨false,9372980514267⟩,⟨false,9383858957200⟩⟩,
        ⟨⟨true,1015737264874⟩,⟨true,1013716218046⟩⟩,
        ⟨⟨false,110275357136⟩,⟨false,110587823086⟩⟩,
        ⟨⟨true,12107477839⟩,⟨true,12063082937⟩⟩, ⟨⟨false,1326603187⟩,⟨false,1332618200⟩⟩,
        ⟨⟨true,147415294⟩,⟨true,146624116⟩⟩, ⟨⟨false,16282688⟩,⟨false,16384768⟩⟩,
        ⟨⟨true,1829280⟩,⟨true,1816230⟩⟩, ⟨⟨false,203406⟩,⟨false,205111⟩⟩,
        ⟨⟨true,23122⟩,⟨true,22836⟩⟩, ⟨⟨false,2532⟩,⟨false,2655⟩⟩, ⟨⟨true,351⟩,⟨true,240⟩⟩], [
        ⟨⟨false,9428371202443⟩,⟨false,9439232847827⟩⟩,
        ⟨⟨true,1021799977024⟩,⟨true,1019775599420⟩⟩,
        ⟨⟨false,110941737616⟩,⟨false,111255142495⟩⟩,
        ⟨⟨true,12181299596⟩,⟨true,12136737139⟩⟩, ⟨⟨false,1334782734⟩,⟨false,1340823502⟩⟩,
        ⟨⟨true,148331382⟩,⟨true,147536531⟩⟩, ⟨⟨false,16384891⟩,⟨false,16487470⟩⟩,
        ⟨⟨true,1840840⟩,⟨true,1827723⟩⟩, ⟨⟨false,204702⟩,⟨false,206416⟩⟩,
        ⟨⟨true,23272⟩,⟨true,22981⟩⟩, ⟨⟨false,2548⟩,⟨false,2675⟩⟩, ⟨⟨true,352⟩,⟨true,241⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11682722806767⟩,⟨false,11695641093964⟩⟩, [
        ⟨⟨false,11619271910102⟩,⟨false,11632213409208⟩⟩,
        ⟨⟨true,1205805745763⟩,⟨true,1203424428223⟩⟩,
        ⟨⟨false,126336997077⟩,⟨false,126696010039⟩⟩,
        ⟨⟨true,13476016892⟩,⟨true,13426284338⟩⟩, ⟨⟨false,1442581399⟩,⟨false,1449170743⟩⟩,
        ⟨⟨true,157365186⟩,⟨true,156514564⟩⟩, ⟨⟨false,17128059⟩,⟨false,17236160⟩⟩,
        ⟨⟨true,1902312⟩,⟨true,1888631⟩⟩, ⟨⟨false,209601⟩,⟨false,211405⟩⟩,
        ⟨⟨true,23687⟩,⟨true,23345⟩⟩, ⟨⟨false,2553⟩,⟨false,2727⟩⟩, ⟨⟨true,383⟩,⟨true,224⟩⟩], [
        ⟨⟨false,11682722806767⟩,⟨false,11695641093964⟩⟩,
        ⟨⟨true,1212552709070⟩,⟨true,1210167909516⟩⟩,
        ⟨⟨false,127061579732⟩,⟨false,127421604719⟩⟩,
        ⟨⟨true,13554813548⟩,⟨true,13504901983⟩⟩, ⟨⟨false,1451185200⟩,⟨false,1457801729⟩⟩,
        ⟨⟨true,158317781⟩,⟨true,157463323⟩⟩, ⟨⟨false,17233384⟩,⟨false,17341996⟩⟩,
        ⟨⟨true,1914141⟩,⟨true,1900397⟩⟩, ⟨⟨false,210919⟩,⟨false,212736⟩⟩,
        ⟨⟨true,23839⟩,⟨true,23492⟩⟩, ⟨⟨false,2569⟩,⟨false,2748⟩⟩, ⟨⟨true,384⟩,⟨true,225⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13069386550514⟩,⟨false,13083364188550⟩⟩, [
        ⟨⟨false,13002556274917⟩,⟨false,13016561128771⟩⟩,
        ⟨⟨true,1302339714533⟩,⟨true,1299775056130⟩⟩,
        ⟨⟨false,133073090203⟩,⟨false,133452734718⟩⟩,
        ⟨⟨true,13950672532⟩,⟨true,13898931665⟩⟩, ⟨⟨false,1475862766⟩,⟨false,1482633918⟩⟩,
        ⟨⟨true,159732514⟩,⟨true,158866105⟩⟩, ⟨⟨false,17294746⟩,⟨false,17404211⟩⟩,
        ⟨⟨true,1914294⟩,⟨true,1900469⟩⟩, ⟨⟨false,210424⟩,⟨false,212283⟩⟩,
        ⟨⟨true,23774⟩,⟨true,23381⟩⟩, ⟨⟨false,2537⟩,⟨false,2759⟩⟩, ⟨⟨true,415⟩,⟨true,208⟩⟩], [
        ⟨⟨false,13069386550514⟩,⟨false,13083364188550⟩⟩,
        ⟨⟨true,1309323798664⟩,⟨true,1306755657556⟩⟩,
        ⟨⟨false,133814369732⟩,⟨false,134195046576⟩⟩,
        ⟨⟨true,14030651838⟩,⟨true,13978729064⟩⟩, ⟨⟨false,1484550203⟩,⟨false,1491348851⟩⟩,
        ⟨⟨true,160691089⟩,⟨true,159820811⟩⟩, ⟨⟨false,17400498⟩,⟨false,17510473⟩⟩,
        ⟨⟨true,1926153⟩,⟨true,1912265⟩⟩, ⟨⟨false,211744⟩,⟨false,213618⟩⟩,
        ⟨⟨true,23926⟩,⟨true,23528⟩⟩, ⟨⟨false,2553⟩,⟨false,2780⟩⟩, ⟨⟨true,416⟩,⟨true,209⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13914553782761⟩,⟨false,13929051783111⟩⟩, [
        ⟨⟨false,13846446041643⟩,⟨false,13860973430545⟩⟩,
        ⟨⟨true,1348648043762⟩,⟨true,1345991337464⟩⟩,
        ⟨⟨false,135619543289⟩,⟨false,136007854136⟩⟩,
        ⟨⟨true,14092489302⟩,⟨true,14040063278⟩⟩, ⟨⟨false,1483728928⟩,⟨false,1490550034⟩⟩,
        ⟨⟨true,160176805⟩,⟨true,159306893⟩⟩, ⟨⟨false,17319560⟩,⟨false,17429292⟩⟩,
        ⟨⟨true,1915738⟩,⟨true,1901851⟩⟩, ⟨⟨false,210479⟩,⟨false,212390⟩⟩,
        ⟨⟨true,23806⟩,⟨true,23365⟩⟩, ⟨⟨false,2521⟩,⟨false,2791⟩⟩, ⟨⟨true,447⟩,⟨true,192⟩⟩], [
        ⟨⟨false,13914553782761⟩,⟨false,13929051783111⟩⟩,
        ⟨⟨true,1355702911613⟩,⟨true,1353042739731⟩⟩,
        ⟨⟨false,136364769015⟩,⟨false,136754117144⟩⟩,
        ⟨⟨true,14172690361⟩,⟨true,14120081816⟩⟩, ⟨⟨false,1492428821⟩,⟨false,1499277475⟩⟩,
        ⟨⟨true,161136091⟩,⟨true,160262304⟩⟩, ⟨⟨false,17425352⟩,⟨false,17535594⟩⟩,
        ⟨⟨true,1927599⟩,⟨true,1913650⟩⟩, ⟨⟨false,211799⟩,⟨false,213726⟩⟩,
        ⟨⟨true,23958⟩,⟨true,23512⟩⟩, ⟨⟨false,2537⟩,⟨false,2812⟩⟩, ⟨⟨true,448⟩,⟨true,193⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14424983701088⟩,⟨false,14439720329250⟩⟩, [
        ⟨⟨false,14356465974740⟩,⟨false,14371233006938⟩⟩,
        ⟨⟨true,1368988182684⟩,⟨true,1366285578502⟩⟩,
        ⟨⟨false,136436473507⟩,⟨false,136828148460⟩⟩,
        ⟨⟨true,14125937436⟩,⟨true,14073310578⟩⟩, ⟨⟨false,1485095951⟩,⟨false,1491928065⟩⟩,
        ⟨⟨true,160234139⟩,⟨true,159363622⟩⟩, ⟨⟨false,17321915⟩,⟨false,17431719⟩⟩,
        ⟨⟨true,1915864⟩,⟨true,1901927⟩⟩, ⟨⟨false,210463⟩,⟨false,212422⟩⟩,
        ⟨⟨true,23838⟩,⟨true,23349⟩⟩, ⟨⟨false,2505⟩,⟨false,2823⟩⟩, ⟨⟨true,479⟩,⟨true,176⟩⟩], [
        ⟨⟨false,14424983701088⟩,⟨false,14439720329250⟩⟩,
        ⟨⟨true,1376059727092⟩,⟨true,1373353666082⟩⟩,
        ⟨⟨false,137182385284⟩,⟨false,137575098535⟩⟩,
        ⟨⟨true,14206167071⟩,⟨true,14153357595⟩⟩, ⟨⟨false,1493797037⟩,⟨false,1500656704⟩⟩,
        ⟨⟨true,161193477⟩,⟨true,160319082⟩⟩, ⟨⟨false,17427709⟩,⟨false,17538022⟩⟩,
        ⟨⟨true,1927725⟩,⟨true,1913726⟩⟩, ⟨⟨false,211783⟩,⟨false,213758⟩⟩,
        ⟨⟨true,23990⟩,⟨true,23496⟩⟩, ⟨⟨false,2521⟩,⟨false,2844⟩⟩, ⟨⟨true,480⟩,⟨true,177⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14730441749936⟩,⟨false,14745275939122⟩⟩, [
        ⟨⟨false,14661827314956⟩,⟨false,14676692287762⟩⟩,
        ⟨⟨true,1376562703600⟩,⟨true,1373837099262⟩⟩,
        ⟨⟨false,136628911536⟩,⟨false,137021718208⟩⟩,
        ⟨⟨true,14131017780⟩,⟨true,14078346426⟩⟩, ⟨⟨false,1485230770⟩,⟨false,1492064519⟩⟩,
        ⟨⟨true,160237893⟩,⟨true,159367286⟩⟩, ⟨⟨false,17321994⟩,⟨false,17431848⟩⟩,
        ⟨⟨true,1915896⟩,⟨true,1901911⟩⟩, ⟨⟨false,210447⟩,⟨false,212454⟩⟩,
        ⟨⟨true,23870⟩,⟨true,23333⟩⟩, ⟨⟨false,2489⟩,⟨false,2855⟩⟩, ⟨⟨true,511⟩,⟨true,160⟩⟩], [
        ⟨⟨false,14730441749936⟩,⟨false,14745275939122⟩⟩,
        ⟨⟨true,1383636776461⟩,⟨true,1380907717382⟩⟩,
        ⟨⟨false,137374891064⟩,⟨false,137768736194⟩⟩,
        ⟨⟨true,14211249277⟩,⟨true,14158395290⟩⟩, ⟨⟨false,1493931905⟩,⟨false,1500793209⟩⟩,
        ⟨⟨true,161197233⟩,⟨true,160322747⟩⟩, ⟨⟨false,17427788⟩,⟨false,17538151⟩⟩,
        ⟨⟨true,1927757⟩,⟨true,1913710⟩⟩, ⟨⟨false,211767⟩,⟨false,213790⟩⟩,
        ⟨⟨true,24022⟩,⟨true,23480⟩⟩, ⟨⟨false,2505⟩,⟨false,2876⟩⟩, ⟨⟨true,512⟩,⟨true,161⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14911571172543⟩,⟨false,14926436399813⟩⟩, [
        ⟨⟨false,14842946612934⟩,⟨false,14857842702072⟩⟩,
        ⟨⟨true,1378310043105⟩,⟨true,1375572649357⟩⟩,
        ⟨⟨false,136648954254⟩,⟨false,137042015836⟩⟩,
        ⟨⟨true,14131277260⟩,⟨true,14078601069⟩⟩, ⟨⟨false,1485234168⟩,⟨false,1492068044⟩⟩,
        ⟨⟨true,160237969⟩,⟨true,159367313⟩⟩, ⟨⟨false,17321978⟩,⟨false,17431880⟩⟩,
        ⟨⟨true,1915928⟩,⟨true,1901895⟩⟩, ⟨⟨false,210431⟩,⟨false,212486⟩⟩,
        ⟨⟨true,23902⟩,⟨true,23317⟩⟩, ⟨⟨false,2473⟩,⟨false,2887⟩⟩, ⟨⟨true,543⟩,⟨true,144⟩⟩], [
        ⟨⟨false,14911571172543⟩,⟨false,14926436399813⟩⟩,
        ⟨⟨true,1385384244483⟩,⟨true,1382643396030⟩⟩,
        ⟨⟨false,137394935507⟩,⟨false,137789035558⟩⟩,
        ⟨⟨true,14211508782⟩,⟨true,14158649958⟩⟩, ⟨⟨false,1493935304⟩,⟨false,1500796734⟩⟩,
        ⟨⟨true,161197309⟩,⟨true,160322774⟩⟩, ⟨⟨false,17427772⟩,⟨false,17538183⟩⟩,
        ⟨⟨true,1927789⟩,⟨true,1913694⟩⟩, ⟨⟨false,211751⟩,⟨false,213822⟩⟩,
        ⟨⟨true,24054⟩,⟨true,23464⟩⟩, ⟨⟨false,2489⟩,⟨false,2908⟩⟩, ⟨⟨true,544⟩,⟨true,145⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15017989964179⟩,⟨false,15032872426788⟩⟩, [
        ⟨⟨false,14949362689934⟩,⟨false,14964276045366⟩⟩,
        ⟨⟨true,1377715190094⟩,⟨true,1374971081021⟩⟩,
        ⟨⟨false,136654310653⟩,⟨false,137047455821⟩⟩,
        ⟨⟨true,14131222967⟩,⟨true,14078545545⟩⟩, ⟨⟨false,1485234739⟩,⟨false,1492068676⟩⟩,
        ⟨⟨true,160237982⟩,⟨true,159367278⟩⟩, ⟨⟨false,17321962⟩,⟨false,17431912⟩⟩,
        ⟨⟨true,1915945⟩,⟨true,1901864⟩⟩, ⟨⟨false,210415⟩,⟨false,212518⟩⟩,
        ⟨⟨true,23919⟩,⟨true,23286⟩⟩, ⟨⟨false,2457⟩,⟨false,2919⟩⟩, ⟨⟨true,560⟩,⟨true,113⟩⟩], [
        ⟨⟨false,15017989964179⟩,⟨false,15032872426788⟩⟩,
        ⟨⟨true,1384789363883⟩,⟨true,1382041800373⟩⟩,
        ⟨⟨false,137400292204⟩,⟨false,137794475845⟩⟩,
        ⟨⟨true,14211454484⟩,⟨true,14158594431⟩⟩, ⟨⟨false,1493935875⟩,⟨false,1500797366⟩⟩,
        ⟨⟨true,161197322⟩,⟨true,160322739⟩⟩, ⟨⟨false,17427756⟩,⟨false,17538215⟩⟩,
        ⟨⟨true,1927806⟩,⟨true,1913663⟩⟩, ⟨⟨false,211735⟩,⟨false,213854⟩⟩,
        ⟨⟨true,24071⟩,⟨true,23433⟩⟩, ⟨⟨false,2473⟩,⟨false,2940⟩⟩, ⟨⟨true,561⟩,⟨true,114⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15079938792084⟩,⟨false,15094841130909⟩⟩, [
        ⟨⟨false,15011297295799⟩,⟨false,15026230605697⟩⟩,
        ⟨⟨true,1376420175485⟩,⟨true,1373671716960⟩⟩,
        ⟨⟨false,136682587394⟩,⟨false,137075903193⟩⟩,
        ⟨⟨true,14130580741⟩,⟨true,14077897581⟩⟩, ⟨⟨false,1485249821⟩,⟨false,1492083973⟩⟩,
        ⟨⟨true,160237641⟩,⟨true,159366883⟩⟩, ⟨⟨false,17321949⟩,⟨false,17431948⟩⟩,
        ⟨⟨true,1915961⟩,⟨true,1901832⟩⟩, ⟨⟨false,210399⟩,⟨false,212550⟩⟩,
        ⟨⟨true,23935⟩,⟨true,23254⟩⟩, ⟨⟨false,2441⟩,⟨false,2951⟩⟩, ⟨⟨true,576⟩,⟨true,81⟩⟩], [
        ⟨⟨false,15079938792084⟩,⟨false,15094841130909⟩⟩,
        ⟨⟨true,1383494026222⟩,⟨true,1380742114183⟩⟩,
        ⟨⟨false,137428576543⟩,⟨false,137822930811⟩⟩,
        ⟨⟨true,14210812074⟩,⟨true,14157946282⟩⟩, ⟨⟨false,1493950965⟩,⟨false,1500812669⟩⟩,
        ⟨⟨true,161196981⟩,⟨true,160322344⟩⟩, ⟨⟨false,17427743⟩,⟨false,17538251⟩⟩,
        ⟨⟨true,1927822⟩,⟨true,1913631⟩⟩, ⟨⟨false,211719⟩,⟨false,213886⟩⟩,
        ⟨⟨true,24087⟩,⟨true,23401⟩⟩, ⟨⟨false,2457⟩,⟨false,2972⟩⟩, ⟨⟨true,577⟩,⟨true,82⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15115671739815⟩,⟨false,15130591387650⟩⟩, [
        ⟨⟨false,15047006255266⟩,⟨false,15061956952537⟩⟩,
        ⟨⟨true,1375123458186⟩,⟨true,1372372064250⟩⟩,
        ⟨⟨false,136730371111⟩,⟨false,137123881874⟩⟩,
        ⟨⟨true,14128794319⟩,⟨true,14076100810⟩⟩, ⟨⟨false,1485317519⟩,⟨false,1492152222⟩⟩,
        ⟨⟨true,160235064⟩,⟨true,159364235⟩⟩, ⟨⟨false,17322026⟩,⟨false,17432074⟩⟩,
        ⟨⟨true,1915977⟩,⟨true,1901800⟩⟩, ⟨⟨false,210383⟩,⟨false,212582⟩⟩,
        ⟨⟨true,23951⟩,⟨true,23222⟩⟩, ⟨⟨false,2425⟩,⟨false,2983⟩⟩, ⟨⟨true,592⟩,⟨true,49⟩⟩], [
        ⟨⟨false,15115671739815⟩,⟨false,15130591387650⟩⟩,
        ⟨⟨true,1382196412185⟩,⟨true,1379441565968⟩⟩,
        ⟨⟨false,137476394254⟩,⟨false,137870943495⟩⟩,
        ⟨⟨true,14209024347⟩,⟨true,14156148204⟩⟩, ⟨⟨false,1494018714⟩,⟨false,1500880967⟩⟩,
        ⟨⟨true,161194403⟩,⟨true,160319694⟩⟩, ⟨⟨false,17427820⟩,⟨false,17538377⟩⟩,
        ⟨⟨true,1927838⟩,⟨true,1913599⟩⟩, ⟨⟨false,211703⟩,⟨false,213918⟩⟩,
        ⟨⟨true,24103⟩,⟨true,23369⟩⟩, ⟨⟨false,2441⟩,⟨false,3004⟩⟩, ⟨⟨true,593⟩,⟨true,50⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15136095023628⟩,⟨false,15151027999922⟩⟩, [
        ⟨⟨false,15067401880166⟩,⟨false,15082365966066⟩⟩,
        ⟨⟨true,1374066934234⟩,⟨true,1371313513362⟩⟩,
        ⟨⟨false,136785499119⟩,⟨false,137179192299⟩⟩,
        ⟨⟨true,14125896709⟩,⟨true,14073189742⟩⟩, ⟨⟨false,1485470905⟩,⟨false,1492306554⟩⟩,
        ⟨⟨true,160226909⟩,⟨true,159355973⟩⟩, ⟨⟨false,17322442⟩,⟨false,17432540⟩⟩,
        ⟨⟨true,1915978⟩,⟨true,1901753⟩⟩, ⟨⟨false,210367⟩,⟨false,212614⟩⟩,
        ⟨⟨true,23967⟩,⟨true,23190⟩⟩, ⟨⟨false,2409⟩,⟨false,3015⟩⟩, ⟨⟨true,608⟩,⟨true,17⟩⟩], [
        ⟨⟨false,15136095023628⟩,⟨false,15151027999922⟩⟩,
        ⟨⟨true,1381138434491⟩,⟨true,1378381562440⟩⟩,
        ⟨⟨false,137531599225⟩,⟨false,137926330926⟩⟩,
        ⟨⟨true,14206122634⟩,⟨true,14153233026⟩⟩, ⟨⟨false,1494172322⟩,⟨false,1501035522⟩⟩,
        ⟨⟨true,161186236⟩,⟨true,160311421⟩⟩, ⟨⟨false,17428236⟩,⟨false,17538844⟩⟩,
        ⟨⟨true,1927839⟩,⟨true,1913552⟩⟩, ⟨⟨false,211687⟩,⟨false,213950⟩⟩,
        ⟨⟨true,24119⟩,⟨true,23337⟩⟩, ⟨⟨false,2425⟩,⟨false,3036⟩⟩, ⟨⟨true,609⟩,⟨true,18⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15147661558670⟩,⟨false,15162604082979⟩⟩, [
        ⟨⟨false,15078942022619⟩,⟨false,15093915695710⟩⟩,
        ⟨⟨true,1373289456753⟩,⟨true,1370534602788⟩⟩,
        ⟨⟨false,136838106274⟩,⟨false,137231954802⟩⟩,
        ⟨⟨true,14122321493⟩,⟨true,14069599977⟩⟩, ⟨⟨false,1485714930⟩,⟨false,1492551864⟩⟩,
        ⟨⟨true,160210202⟩,⟨true,159339118⟩⟩, ⟨⟨false,17323568⟩,⟨false,17433724⟩⟩,
        ⟨⟨true,1915922⟩,⟨true,1901648⟩⟩, ⟨⟨false,210351⟩,⟨false,212646⟩⟩,
        ⟨⟨true,23983⟩,⟨true,23158⟩⟩, ⟨⟨false,2393⟩,⟨false,3047⟩⟩, ⟨⟨true,624⟩,⟨false,15⟩⟩], [
        ⟨⟨false,15147661558670⟩,⟨false,15162604082979⟩⟩,
        ⟨⟨true,1380359163304⟩,⟨true,1377600858891⟩⟩,
        ⟨⟨false,137584328813⟩,⟨false,137979215951⟩⟩,
        ⟨⟨true,14202539025⟩,⟨true,14149634855⟩⟩, ⟨⟨false,1494416925⟩,⟨false,1501281413⟩⟩,
        ⟨⟨true,161169491⟩,⟨true,160294525⟩⟩, ⟨⟨false,17429367⟩,⟨false,17540030⟩⟩,
        ⟨⟨true,1927782⟩,⟨true,1913447⟩⟩, ⟨⟨false,211671⟩,⟨false,213982⟩⟩,
        ⟨⟨true,24135⟩,⟨true,23305⟩⟩, ⟨⟨false,2409⟩,⟨false,3068⟩⟩, ⟨⟨true,625⟩,⟨false,14⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15154152414427⟩,⟨false,15169101449250⟩⟩, [
        ⟨⟨false,15085410439441⟩,⟨false,15100390644931⟩⟩,
        ⟨⟨true,1372752426769⟩,⟨true,1369996564469⟩⟩,
        ⟨⟨false,136882821444⟩,⟨false,137276794768⟩⟩,
        ⟨⟨true,14118587549⟩,⟨true,14065851995⟩⟩, ⟨⟨false,1486027637⟩,⟨false,1492866065⟩⟩,
        ⟨⟨true,160183958⟩,⟨true,159312681⟩⟩, ⟨⟨false,17325756⟩,⟨false,17435976⟩⟩,
        ⟨⟨true,1915760⟩,⟨true,1901437⟩⟩, ⟨⟨false,210342⟩,⟨false,212686⟩⟩,
        ⟨⟨true,23999⟩,⟨true,23126⟩⟩, ⟨⟨false,2377⟩,⟨false,3079⟩⟩, ⟨⟨true,640⟩,⟨false,47⟩⟩], [
        ⟨⟨false,15154152414427⟩,⟨false,15169101449250⟩⟩,
        ⟨⟨true,1379820259485⟩,⟨true,1377060946857⟩⟩,
        ⟨⟨false,137629200912⟩,⟨false,138024212992⟩⟩,
        ⟨⟨true,14198791900⟩,⟨true,14145873667⟩⟩, ⟨⟨false,1494730740⟩,⟨false,1501596727⟩⟩,
        ⟨⟨true,161143154⟩,⟨true,160267994⟩⟩, ⟨⟨false,17431562⟩,⟨false,17542289⟩⟩,
        ⟨⟨true,1927620⟩,⟨true,1913234⟩⟩, ⟨⟨false,211662⟩,⟨false,214022⟩⟩,
        ⟨⟨true,24151⟩,⟨true,23273⟩⟩, ⟨⟨false,2393⟩,⟨false,3100⟩⟩, ⟨⟨true,641⟩,⟨false,46⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15157761703041⟩,⟨false,15172715015742⟩⟩, [
        ⟨⟨false,15089002104674⟩,⟨false,15103986598066⟩⟩,
        ⟨⟨true,1372397726449⟩,⟨true,1369641167142⟩⟩,
        ⟨⟨false,136917923076⟩,⟨false,137311993054⟩⟩,
        ⟨⟨true,14115106703⟩,⟨true,14062358582⟩⟩, ⟨⟨false,1486373526⟩,⟨false,1493213521⟩⟩,
        ⟨⟨true,160149534⟩,⟨true,159278031⟩⟩, ⟨⟨false,17329170⟩,⟨false,17439458⟩⟩,
        ⟨⟨true,1915439⟩,⟨true,1901067⟩⟩, ⟨⟨false,210351⟩,⟨false,212744⟩⟩,
        ⟨⟨true,24015⟩,⟨true,23094⟩⟩, ⟨⟨false,2361⟩,⟨false,3111⟩⟩, ⟨⟨true,656⟩,⟨false,79⟩⟩], [
        ⟨⟨false,15157761703041⟩,⟨false,15172715015742⟩⟩,
        ⟨⟨true,1379463811482⟩,⟨true,1376703801439⟩⟩,
        ⟨⟨false,137664476223⟩,⟨false,138059585136⟩⟩,
        ⟨⟨true,14195293757⟩,⟨true,14142362927⟩⟩, ⟨⟨false,1495078353⟩,⟨false,1501945914⟩⟩,
        ⟨⟨true,161108559⟩,⟨true,160233168⟩⟩, ⟨⟨false,17434994⟩,⟨false,17545790⟩⟩,
        ⟨⟨true,1927299⟩,⟨true,1912862⟩⟩, ⟨⟨false,211672⟩,⟨false,214080⟩⟩,
        ⟨⟨true,24167⟩,⟨true,23241⟩⟩, ⟨⟨false,2377⟩,⟨false,3132⟩⟩, ⟨⟨true,657⟩,⟨false,78⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15159750370817⟩,⟨false,15174706412228⟩⟩, [
        ⟨⟨false,15090977723262⟩,⟨false,15105964948222⟩⟩,
        ⟨⟨true,1372171379741⟩,⟨true,1369414348561⟩⟩,
        ⟨⟨false,136943895981⟩,⟨false,137338038691⟩⟩,
        ⟨⟨true,14112121743⟩,⟨true,14059363006⟩⟩, ⟨⟨false,1486717098⟩,⟨false,1493558609⟩⟩,
        ⟨⟨true,160109945⟩,⟨true,159238196⟩⟩, ⟨⟨false,17333720⟩,⟨false,17444084⟩⟩,
        ⟨⟨true,1914935⟩,⟨true,1900511⟩⟩, ⟨⟨false,210388⟩,⟨false,212830⟩⟩,
        ⟨⟨true,24031⟩,⟨true,23062⟩⟩, ⟨⟨false,2345⟩,⟨false,3143⟩⟩, ⟨⟨true,672⟩,⟨false,111⟩⟩], [
        ⟨⟨false,15159750370817⟩,⟨false,15174706412228⟩⟩,
        ⟨⟨true,1379235965042⟩,⟨true,1376475482370⟩⟩,
        ⟨⟨false,137690621761⟩,⟨false,138085803619⟩⟩,
        ⟨⟨true,14192288892⟩,⟨true,14139347408⟩⟩, ⟨⟨false,1495424223⟩,⟨false,1502293306⟩⟩,
        ⟨⟨true,161068706⟩,⟨true,160193067⟩⟩, ⟨⟨false,17439575⟩,⟨false,17550446⟩⟩,
        ⟨⟨true,1926791⟩,⟨true,1912302⟩⟩, ⟨⟨false,211710⟩,⟨false,214167⟩⟩,
        ⟨⟨true,24183⟩,⟨true,23209⟩⟩, ⟨⟨false,2361⟩,⟨false,3164⟩⟩, ⟨⟨true,673⟩,⟨false,110⟩⟩,
        ⟨⟨true,237⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,1050426287250⟩,⟨true,1040609219145⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1050426287250⟩,⟨true,1040609219145⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z2B1
