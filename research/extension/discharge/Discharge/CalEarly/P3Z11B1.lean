import Discharge.CalEarly.P3Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z11B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z11D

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

private def midA : Iv := ⟨⟨false,22381451578199⟩,⟨false,22383491279391⟩⟩
private def halfA : Iv := ⟨⟨false,4005707064181⟩,⟨false,4005770486918⟩⟩
private def midB : Iv := ⟨⟨false,30579606935398⟩,⟨false,30580658497363⟩⟩
private def halfB : Iv := ⟨⟨false,4191396731053⟩,⟨false,4192448293018⟩⟩
private def midDiff : Iv := ⟨⟨true,8198155357203⟩,⟨true,8197167217970⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132885173974⟩,⟨true,4132832986307⟩⟩,
    ⟨⟨false,131911397608⟩,⟨false,131912327833⟩⟩, ⟨⟨false,1166229496⟩,⟨false,1166320438⟩⟩,
    ⟨⟨true,13630589⟩,⟨true,13630455⟩⟩, ⟨⟨true,1034976⟩,⟨true,1034883⟩⟩,
    ⟨⟨false,11001⟩,⟨false,11006⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132829497730⟩,⟨false,4132888698618⟩⟩,
    ⟨⟨false,133439097744⟩,⟨false,133475132577⟩⟩, ⟨⟨false,1486036259⟩,⟨false,1486710421⟩⟩,
    ⟨⟨true,13001783⟩,⟨true,12988810⟩⟩, ⟨⟨true,1364527⟩,⟨true,1363228⟩⟩,
    ⟨⟨false,6313⟩,⟨false,6338⟩⟩, ⟨⟨false,2148⟩,⟨false,2157⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1762421818093⟩,⟨false,1762998475948⟩⟩, [
        ⟨⟨false,1751372032245⟩,⟨false,1751953884144⟩⟩,
        ⟨⟨true,196359245052⟩,⟨true,196204196396⟩⟩,
        ⟨⟨false,22010771248⟩,⟨false,22038470814⟩⟩, ⟨⟨true,2476897950⟩,⟨true,2472603109⟩⟩,
        ⟨⟨false,278137731⟩,⟨false,278756856⟩⟩, ⟨⟨true,31414292⟩,⟨true,31328881⟩⟩,
        ⟨⟨false,3533462⟩,⟨false,3544925⟩⟩, ⟨⟨true,400563⟩,⟨true,399029⟩⟩,
        ⟨⟨false,45104⟩,⟨false,45334⟩⟩, ⟨⟨true,5158⟩,⟨true,5086⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1762421818093⟩,⟨false,1762998475948⟩⟩,
        ⟨⟨true,197600555170⟩,⟨true,197445495602⟩⟩,
        ⟨⟨false,22150403414⟩,⟨false,22178172489⟩⟩, ⟨⟨true,2492641658⟩,⟨true,2488331130⟩⟩,
        ⟨⟨false,279911652⟩,⟨false,280533454⟩⟩, ⟨⟨true,31615037⟩,⟨true,31529218⟩⟩,
        ⟨⟨false,3556117⟩,⟨false,3567640⟩⟩, ⟨⟨true,403135⟩,⟨true,401596⟩⟩,
        ⟨⟨false,45398⟩,⟨false,45623⟩⟩, ⟨⟨true,5189⟩,⟨true,5118⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3051817363058⟩,⟨false,3052766985986⟩⟩, [
        ⟨⟨false,3034634002211⟩,⟨false,3035592622908⟩⟩,
        ⟨⟨true,321601641373⟩,⟨true,321344067041⟩⟩,
        ⟨⟨false,34236402164⟩,⟨false,34280707961⟩⟩, ⟨⟨true,3675742618⟩,⟨true,3669161361⟩⟩,
        ⟨⟨false,395458139⟩,⟨false,396367877⟩⟩, ⟨⟨true,42972892⟩,⟨true,42852231⟩⟩,
        ⟨⟨false,4667250⟩,⟨false,4682886⟩⟩, ⟨⟨true,512802⟩,⟨true,510760⟩⟩,
        ⟨⟨false,56115⟩,⟨false,56441⟩⟩, ⟨⟨true,6278⟩,⟨true,6153⟩⟩,
        ⟨⟨false,639⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3051817363058⟩,⟨false,3052766985986⟩⟩,
        ⟨⟨true,323443226900⟩,⟨true,323185681766⟩⟩,
        ⟨⟨false,34434894657⟩,⟨false,34479299381⟩⟩, ⟨⟨true,3697273946⟩,⟨true,3690670765⟩⟩,
        ⟨⟨false,397800902⟩,⟨false,398714273⟩⟩, ⟨⟨true,43229836⟩,⟨true,43108627⟩⟩,
        ⟨⟨false,4695440⟩,⟨false,4711152⟩⟩, ⟨⟨true,515924⟩,⟨true,513875⟩⟩,
        ⟨⟨false,56463⟩,⟨false,56786⟩⟩, ⟨⟨true,6315⟩,⟨true,6189⟩⟩,
        ⟨⟨false,640⟩,⟨false,745⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3987357044066⟩,⟨false,3988541825978⟩⟩, [
        ⟨⟨false,3966949739351⟩,⟨false,3968146128594⟩⟩,
        ⟨⟨true,398991563593⟩,⟨true,398666504522⟩⟩,
        ⟨⟨false,40665606402⟩,⟨false,40719611521⟩⟩, ⟨⟨true,4212825603⟩,⟨true,4205085229⟩⟩,
        ⟨⟨false,440242365⟩,⟨false,441279115⟩⟩, ⟨⟨true,46737619⟩,⟨true,46603697⟩⟩,
        ⟨⟨false,4982235⟩,⟨false,4999238⟩⟩, ⟨⟨true,539460⟩,⟨true,537255⟩⟩,
        ⟨⟨false,58328⟩,⟨false,58713⟩⟩, ⟨⟨true,6492⟩,⟨true,6316⟩⟩,
        ⟨⟨false,630⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3987357044066⟩,⟨false,3988541825978⟩⟩,
        ⟨⟨true,401101850421⟩,⟨true,400776861754⟩⟩,
        ⟨⟨false,40886556404⟩,⟨false,40940672140⟩⟩, ⟨⟨true,4236240444⟩,⟨true,4228475864⟩⟩,
        ⟨⟨false,442743090⟩,⟨false,443783777⟩⟩, ⟨⟨true,47007895⟩,⟨true,46873385⟩⟩,
        ⟨⟨false,5011547⟩,⟨false,5028629⟩⟩, ⟨⟨true,542678⟩,⟨true,540466⟩⟩,
        ⟨⟨false,58684⟩,⟨false,59067⟩⟩, ⟨⟨true,6530⟩,⟨true,6353⟩⟩,
        ⟨⟨false,631⟩,⟨false,785⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4660547581070⟩,⟨false,4661876099025⟩⟩, [
        ⟨⟨false,4638564383767⟩,⟨false,4639906184733⟩⟩,
        ⟨⟨true,444897648130⟩,⟨true,444528242473⟩⟩,
        ⟨⟨false,43809232956⟩,⟨false,43868718568⟩⟩, ⟨⟨true,4429663425⟩,⟨true,4421372368⟩⟩,
        ⟨⟨false,455177607⟩,⟨false,456264792⟩⟩, ⟨⟨true,47777003⟩,⟨true,47638664⟩⟩,
        ⟨⟨false,5054191⟩,⟨false,5071592⟩⟩, ⟨⟨true,544532⟩,⟨true,542256⟩⟩,
        ⟨⟨false,58655⟩,⟨false,59089⟩⟩, ⟨⟨true,6541⟩,⟨true,6316⟩⟩,
        ⟨⟨false,614⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4660547581070⟩,⟨false,4661876099025⟩⟩,
        ⟨⟨true,447116331989⟩,⟨true,446747024521⟩⟩,
        ⟨⟨false,44037670049⟩,⟨false,44097270589⟩⟩, ⟨⟨true,4453597853⟩,⟨true,4445281847⟩⟩,
        ⟨⟨false,457714412⟩,⟨false,458805619⟩⟩, ⟨⟨true,48049803⟩,⟨true,47910872⟩⟩,
        ⟨⟨false,5083677⟩,⟨false,5101159⟩⟩, ⟨⟨true,547766⟩,⟨true,545479⟩⟩,
        ⟨⟨false,59011⟩,⟨false,59446⟩⟩, ⟨⟨true,6579⟩,⟨true,6353⟩⟩,
        ⟨⟨false,615⟩,⟨false,817⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5140959234430⟩,⟨false,5142372167441⟩⟩, [
        ⟨⟨false,5118281734258⟩,⟨false,5119708944026⟩⟩,
        ⟨⟨true,470623872399⟩,⟨true,470225302748⟩⟩,
        ⟨⟨false,45194341824⟩,⟨false,45256780098⟩⟩, ⟨⟨true,4505013759⟩,⟨true,4496484665⟩⟩,
        ⟨⟨false,459274662⟩,⟨false,460379279⟩⟩, ⟨⟨true,48002954⟩,⟨true,47863384⟩⟩,
        ⟨⟨false,5066567⟩,⟨false,5084083⟩⟩, ⟨⟨true,545249⟩,⟨true,542919⟩⟩,
        ⟨⟨false,58669⟩,⟨false,59151⟩⟩, ⟨⟨true,6573⟩,⟨true,6300⟩⟩,
        ⟨⟨false,598⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5140959234430⟩,⟨false,5142372167441⟩⟩,
        ⟨⟨true,472880192852⟩,⟨true,472481735816⟩⟩,
        ⟨⟨false,45424832633⟩,⟨false,45487387279⟩⟩, ⟨⟨true,4529061043⟩,⟨true,4520506796⟩⟩,
        ⟨⟨false,461817684⟩,⟨false,462926337⟩⟩, ⟨⟨true,48276102⟩,⟨true,48135937⟩⟩,
        ⟨⟨false,5096072⟩,⟨false,5113667⟩⟩, ⟨⟨true,548483⟩,⟨true,546142⟩⟩,
        ⟨⟨false,59025⟩,⟨false,59508⟩⟩, ⟨⟨true,6611⟩,⟨true,6337⟩⟩,
        ⟨⟨false,599⟩,⟨false,849⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5480966975863⟩,⟨false,5482426816352⟩⟩, [
        ⟨⟨false,5458030196144⟩,⟨false,5459504840825⟩⟩,
        ⟨⟨true,483818633419⟩,⟨true,483400807205⟩⟩,
        ⟨⟨false,45711429836⟩,⟨false,45775342487⟩⟩, ⟨⟨true,4525627896⟩,⟨true,4517010332⟩⟩,
        ⟨⟨false,460098154⟩,⟨false,461207608⟩⟩, ⟨⟨true,48036586⟩,⟨true,47896739⟩⟩,
        ⟨⟨false,5067909⟩,⟨false,5085483⟩⟩, ⟨⟨true,545329⟩,⟨true,542950⟩⟩,
        ⟨⟨false,58653⟩,⟨false,59183⟩⟩, ⟨⟨true,6605⟩,⟨true,6284⟩⟩,
        ⟨⟨false,582⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5480966975863⟩,⟨false,5482426816352⟩⟩,
        ⟨⟨true,486085240202⟩,⟨true,485667532191⟩⟩,
        ⟨⟨false,45942333567⟩,⟨false,46006363001⟩⟩, ⟨⟨true,4549691955⟩,⟨true,4541049197⟩⟩,
        ⟨⟨false,462641861⟩,⟨false,463755356⟩⟩, ⟨⟨true,48309766⟩,⟨true,48169317⟩⟩,
        ⟨⟨false,5097416⟩,⟨false,5115068⟩⟩, ⟨⟨true,548563⟩,⟨true,546173⟩⟩,
        ⟨⟨false,59009⟩,⟨false,59540⟩⟩, ⟨⟨true,6643⟩,⟨true,6321⟩⟩,
        ⟨⟨false,583⟩,⟨false,881⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5719618282863⟩,⟨false,5721102048786⟩⟩, [
        ⟨⟨false,5696610757650⟩,⟨false,5698109557341⟩⟩,
        ⟨⟨true,489539602783⟩,⟨true,489108967230⟩⟩,
        ⟨⟨false,45852349928⟩,⟨false,45916898512⟩⟩, ⟨⟨true,4529229942⟩,⟨true,4520587643⟩⟩,
        ⟨⟨false,460191169⟩,⟨false,461301530⟩⟩, ⟨⟨true,48039104⟩,⟨true,47899188⟩⟩,
        ⟨⟨false,5067952⟩,⟨false,5085574⟩⟩, ⟨⟨true,545361⟩,⟨true,542934⟩⟩,
        ⟨⟨false,58637⟩,⟨false,59215⟩⟩, ⟨⟨true,6637⟩,⟨true,6268⟩⟩,
        ⟨⟨false,566⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5719618282863⟩,⟨false,5721102048786⟩⟩,
        ⟨⟨true,491808004080⟩,⟨true,491377487988⟩⟩,
        ⟨⟨false,46083300354⟩,⟨false,46147965815⟩⟩, ⟨⟨true,4553295246⟩,⟨true,4544627745⟩⟩,
        ⟨⟨false,462734906⟩,⟨false,463849315⟩⟩, ⟨⟨true,48312286⟩,⟨true,48171766⟩⟩,
        ⟨⟨false,5097459⟩,⟨false,5115159⟩⟩, ⟨⟨true,548595⟩,⟨true,546157⟩⟩,
        ⟨⟨false,58993⟩,⟨false,59572⟩⟩, ⟨⟨true,6675⟩,⟨true,6305⟩⟩,
        ⟨⟨false,567⟩,⟨false,913⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5885744650114⟩,⟨false,5887238814205⟩⟩, [
        ⟨⟨false,5862728792005⟩,⟨false,5864238043990⟩⟩,
        ⟨⟨true,491043867535⟩,⟨true,490604621670⟩⟩,
        ⟨⟨false,45868870967⟩,⟨false,45933599517⟩⟩, ⟨⟨true,4529435279⟩,⟨true,4520789662⟩⟩,
        ⟨⟨false,460193768⟩,⟨false,461304223⟩⟩, ⟨⟨true,48039167⟩,⟨true,47899203⟩⟩,
        ⟨⟨false,5067936⟩,⟨false,5085606⟩⟩, ⟨⟨true,545393⟩,⟨true,542918⟩⟩,
        ⟨⟨false,58621⟩,⟨false,59247⟩⟩, ⟨⟨true,6669⟩,⟨true,6252⟩⟩,
        ⟨⟨false,550⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5885744650114⟩,⟨false,5887238814205⟩⟩,
        ⟨⟨true,493312370680⟩,⟨true,492873244262⟩⟩,
        ⟨⟨false,46099822710⟩,⟨false,46164668148⟩⟩, ⟨⟨true,4553500601⟩,⟨true,4544829781⟩⟩,
        ⟨⟨false,462737505⟩,⟨false,463852008⟩⟩, ⟨⟨true,48312349⟩,⟨true,48171781⟩⟩,
        ⟨⟨false,5097443⟩,⟨false,5115191⟩⟩, ⟨⟨true,548627⟩,⟨true,546141⟩⟩,
        ⟨⟨false,58977⟩,⟨false,59604⟩⟩, ⟨⟨true,6707⟩,⟨true,6289⟩⟩,
        ⟨⟨false,551⟩,⟨false,945⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6000429214637⟩,⟨false,6001930515081⟩⟩, [
        ⟨⟨false,5977410238262⟩,⟨false,5978926653962⟩⟩,
        ⟨⟨true,490363341781⟩,⟨true,489918221898⟩⟩,
        ⟨⟨false,45875040406⟩,⟨false,45939848111⟩⟩, ⟨⟨true,4529372203⟩,⟨true,4520725383⟩⟩,
        ⟨⟨false,460194439⟩,⟨false,461304958⟩⟩, ⟨⟨true,48039180⟩,⟨true,47899168⟩⟩,
        ⟨⟨false,5067920⟩,⟨false,5085638⟩⟩, ⟨⟨true,545410⟩,⟨true,542887⟩⟩,
        ⟨⟨false,58605⟩,⟨false,59279⟩⟩, ⟨⟨true,6686⟩,⟨true,6221⟩⟩,
        ⟨⟨false,534⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6000429214637⟩,⟨false,6001930515081⟩⟩,
        ⟨⟨true,492631812950⟩,⟨true,492186812787⟩⟩,
        ⟨⟨false,46105992497⟩,⟨false,46170917093⟩⟩, ⟨⟨true,4553437521⟩,⟨true,4544765495⟩⟩,
        ⟨⟨false,462738176⟩,⟨false,463852743⟩⟩, ⟨⟨true,48312362⟩,⟨true,48171746⟩⟩,
        ⟨⟨false,5097427⟩,⟨false,5115223⟩⟩, ⟨⟨true,548644⟩,⟨true,546110⟩⟩,
        ⟨⟨false,58961⟩,⟨false,59636⟩⟩, ⟨⟨true,6724⟩,⟨true,6258⟩⟩,
        ⟨⟨false,535⟩,⟨false,977⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6078945894123⟩,⟨false,6080455376273⟩⟩, [
        ⟨⟨false,6055908805929⟩,⟨false,6057433480836⟩⟩,
        ⟨⟨true,488715698597⟩,⟨true,488266505991⟩⟩,
        ⟨⟨false,45911100584⟩,⟨false,45976070535⟩⟩, ⟨⟨true,4528552724⟩,⟨true,4519900232⟩⟩,
        ⟨⟨false,460213674⟩,⟨false,461324401⟩⟩, ⟨⟨true,48038738⟩,⟨true,47898675⟩⟩,
        ⟨⟨false,5067910⟩,⟨false,5085676⟩⟩, ⟨⟨true,545426⟩,⟨true,542855⟩⟩,
        ⟨⟨false,58589⟩,⟨false,59311⟩⟩, ⟨⟨true,6702⟩,⟨true,6189⟩⟩,
        ⟨⟨false,518⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6078945894123⟩,⟨false,6080455376273⟩⟩,
        ⟨⟨true,490983758032⟩,⟨true,490534686181⟩⟩,
        ⟨⟨false,46142062345⟩,⟨false,46207149190⟩⟩, ⟨⟨true,4552617808⟩,⟨true,4543940110⟩⟩,
        ⟨⟨false,462757417⟩,⟨false,463872189⟩⟩, ⟨⟨true,48311920⟩,⟨true,48171253⟩⟩,
        ⟨⟨false,5097417⟩,⟨false,5115261⟩⟩, ⟨⟨true,548660⟩,⟨true,546078⟩⟩,
        ⟨⟨false,58945⟩,⟨false,59668⟩⟩, ⟨⟨true,6740⟩,⟨true,6226⟩⟩,
        ⟨⟨false,519⟩,⟨false,1009⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6132257106539⟩,⟨false,6133774398327⟩⟩, [
        ⟨⟨false,6109184672116⟩,⟨false,6110717247184⟩⟩,
        ⟨⟨true,486791881350⟩,⟨true,486339827117⟩⟩,
        ⟨⟨false,45981580048⟩,⟨false,46046745510⟩⟩, ⟨⟨true,4525934243⟩,⟨true,4517271089⟩⟩,
        ⟨⟨false,460312245⟩,⟨false,461423557⟩⟩, ⟨⟨true,48035002⟩,⟨true,47894867⟩⟩,
        ⟨⟨false,5068031⟩,⟨false,5085845⟩⟩, ⟨⟨true,545442⟩,⟨true,542823⟩⟩,
        ⟨⟨false,58573⟩,⟨false,59343⟩⟩, ⟨⟨true,6718⟩,⟨true,6157⟩⟩,
        ⟨⟨false,502⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6132257106539⟩,⟨false,6133774398327⟩⟩,
        ⟨⟨true,489058627577⟩,⟨true,488606695760⟩⟩,
        ⟨⟨false,46212591268⟩,⟨false,46277873606⟩⟩, ⟨⟨true,4549997443⟩,⟨true,4541309076⟩⟩,
        ⟨⟨false,462856060⟩,⟨false,463971418⟩⟩, ⟨⟨true,48308179⟩,⟨true,48167440⟩⟩,
        ⟨⟨false,5097538⟩,⟨false,5115430⟩⟩, ⟨⟨true,548676⟩,⟨true,546046⟩⟩,
        ⟨⟨false,58929⟩,⟨false,59700⟩⟩, ⟨⟨true,6756⟩,⟨true,6194⟩⟩,
        ⟨⟨false,503⟩,⟨false,1041⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6168155488405⟩,⟨false,6169679568238⟩⟩, [
        ⟨⟨false,6145035422180⟩,⟨false,6146574869146⟩⟩,
        ⟨⟨true,484952865814⟩,⟨true,484498777776⟩⟩,
        ⟨⟨false,46076597429⟩,⟨false,46141957779⟩⟩, ⟨⟨true,4520989547⟩,⟨true,4512311849⟩⟩,
        ⟨⟨false,460571359⟩,⟨false,461683706⟩⟩, ⟨⟨true,48021352⟩,⟨true,47881105⟩⟩,
        ⟨⟨false,5068732⟩,⟨false,5086600⟩⟩, ⟨⟨true,545427⟩,⟨true,542760⟩⟩,
        ⟨⟨false,58557⟩,⟨false,59375⟩⟩, ⟨⟨true,6734⟩,⟨true,6125⟩⟩,
        ⟨⟨false,486⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6168155488405⟩,⟨false,6169679568238⟩⟩,
        ⟨⟨true,487217133381⟩,⟨true,486763169687⟩⟩,
        ⟨⟨false,46307738551⟩,⟨false,46373215785⟩⟩, ⟨⟨true,4545045890⟩,⟨true,4536342975⟩⟩,
        ⟨⟨false,463115539⟩,⟨false,464231932⟩⟩, ⟨⟨true,48294510⟩,⟨true,48153658⟩⟩,
        ⟨⟨false,5098240⟩,⟨false,5116186⟩⟩, ⟨⟨true,548661⟩,⟨true,545983⟩⟩,
        ⟨⟨false,58913⟩,⟨false,59732⟩⟩, ⟨⟨true,6772⟩,⟨true,6162⟩⟩,
        ⟨⟨false,487⟩,⟨false,1073⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6192128956467⟩,⟨false,6193658598155⟩⟩, [
        ⟨⟨false,6168955558461⟩,⟨false,6170500636071⟩⟩,
        ⟨⟨true,483361061932⟩,⟨true,482905515984⟩⟩,
        ⟨⟨false,46182983236⟩,⟨false,46248520296⟩⟩, ⟨⟨true,4513848519⟩,⟨true,4505153877⟩⟩,
        ⟨⟨false,461052737⟩,⟨false,462166595⟩⟩, ⟨⟨true,47988787⟩,⟨true,47848369⟩⟩,
        ⟨⟨false,5070924⟩,⟨false,5088850⟩⟩, ⟨⟨true,545300⟩,⟨true,542584⟩⟩,
        ⟨⟨false,58543⟩,⟨false,59409⟩⟩, ⟨⟨true,6750⟩,⟨true,6093⟩⟩,
        ⟨⟨false,470⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6192128956467⟩,⟨false,6193658598155⟩⟩,
        ⟨⟨true,485621749759⟩,⟨true,485166329972⟩⟩,
        ⟨⟨false,46414365683⟩,⟨false,46480019666⟩⟩, ⟨⟨true,4537888525⟩,⟨true,4529168652⟩⟩,
        ⟨⟨false,463598027⟩,⟨false,464715932⟩⟩, ⟨⟨true,48261869⟩,⟨true,48120847⟩⟩,
        ⟨⟨false,5100438⟩,⟨false,5118439⟩⟩, ⟨⟨true,548534⟩,⟨true,545807⟩⟩,
        ⟨⟨false,58899⟩,⟨false,59766⟩⟩, ⟨⟨true,6788⟩,⟨true,6130⟩⟩,
        ⟨⟨false,471⟩,⟨false,1105⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6208006617779⟩,⟨false,6209540629332⟩⟩, [
        ⟨⟨false,6184779893908⟩,⟨false,6186329393258⟩⟩,
        ⟨⟨true,482065682282⟩,⟨true,481609076740⟩⟩,
        ⟨⟨false,46289326131⟩,⟨false,46355014805⟩⟩, ⟨⟨true,4505093105⟩,⟨true,4496380781⟩⟩,
        ⟨⟨false,461775657⟩,⟨false,462891415⟩⟩, ⟨⟨true,47928948⟩,⟨true,47788294⟩⟩,
        ⟨⟨false,5075872⟩,⟨false,5093864⟩⟩, ⟨⟨true,544910⟩,⟨true,542144⟩⟩,
        ⟨⟨false,58554⟩,⟨false,59468⟩⟩, ⟨⟨true,6766⟩,⟨true,6061⟩⟩,
        ⟨⟨false,454⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6208006617779⟩,⟨false,6209540629332⟩⟩,
        ⟨⟨true,484321979640⟩,⟨true,483865501939⟩⟩,
        ⟨⟨false,46521071092⟩,⟨false,46586876772⟩⟩, ⟨⟨true,4529103091⟩,⟨true,4520365514⟩⟩,
        ⟨⟨false,464323441⟩,⟨false,465443247⟩⟩, ⟨⟨true,48201820⟩,⟨true,48060563⟩⟩,
        ⟨⟨false,5105402⟩,⟨false,5123469⟩⟩, ⟨⟨true,548142⟩,⟨true,545366⟩⟩,
        ⟨⟨false,58910⟩,⟨false,59825⟩⟩, ⟨⟨true,6804⟩,⟨true,6098⟩⟩,
        ⟨⟨false,455⟩,⟨false,1137⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6218435598845⟩,⟨false,6219972934676⟩⟩, [
        ⟨⟨false,6195159539045⟩,⟨false,6196712399160⟩⟩,
        ⟨⟨true,481056413901⟩,⟨true,480599024016⟩⟩,
        ⟨⟨false,46387663317⟩,⟨false,46453477419⟩⟩, ⟨⟨true,4495491943⟩,⟨true,4486762485⟩⟩,
        ⟨⟨false,462715004⟩,⟨false,463832914⟩⟩, ⟨⟨true,47836876⟩,⟨true,47695924⟩⟩,
        ⟨⟨false,5084895⟩,⟨false,5102965⟩⟩, ⟨⟨true,544041⟩,⟨true,541226⟩⟩,
        ⟨⟨false,58617⟩,⟨false,59580⟩⟩, ⟨⟨true,6782⟩,⟨true,6029⟩⟩,
        ⟨⟨false,438⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6218435598845⟩,⟨false,6219972934676⟩⟩,
        ⟨⟨true,483307894234⟩,⟨true,482850633425⟩⟩,
        ⟨⟨false,46619879555⟩,⟨false,46685810799⟩⟩, ⟨⟨true,4519455722⟩,⟨true,4510700980⟩⟩,
        ⟨⟨false,465267326⟩,⟨false,466389290⟩⟩, ⟨⟨true,48109302⟩,⟨true,47967744⟩⟩,
        ⟨⟨false,5114471⟩,⟨false,5132613⟩⟩, ⟨⟨true,547271⟩,⟨true,544443⟩⟩,
        ⟨⟨false,58974⟩,⟨false,59938⟩⟩, ⟨⟨true,6820⟩,⟨true,6066⟩⟩,
        ⟨⟨false,439⟩,⟨false,1169⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6225229150779⟩,⟨false,6226768949934⟩⟩, [
        ⟨⟨false,6201910001274⟩,⟨false,6203465348704⟩⟩,
        ⟨⟨true,480295822664⟩,⟨true,479837854644⟩⟩,
        ⟨⟨false,46473492883⟩,⟨false,46539407949⟩⟩, ⟨⟨true,4485791533⟩,⟨true,4477046336⟩⟩,
        ⟨⟨false,463813029⟩,⟨false,464933234⟩⟩, ⟨⟨true,47712411⟩,⟨true,47571107⟩⟩,
        ⟨⟨false,5099005⟩,⟨false,5117166⟩⟩, ⟨⟨true,542458⟩,⟨true,539588⟩⟩,
        ⟨⟨false,58778⟩,⟨false,59789⟩⟩, ⟨⟨true,6785⟩,⟨true,5984⟩⟩,
        ⟨⟨false,422⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6225229150779⟩,⟨false,6226768949934⟩⟩,
        ⟨⟨true,482542432899⟩,⟨true,482084594647⟩⟩,
        ⟨⟨false,46706260387⟩,⟨false,46772292778⟩⟩, ⟨⟨true,4509692816⟩,⟨true,4500922287⟩⟩,
        ⟨⟨false,466372447⟩,⟨false,467496716⟩⟩, ⟨⟨true,47984028⟩,⟨true,47842117⟩⟩,
        ⟨⟨false,5128673⟩,⟨false,5146904⟩⟩, ⟨⟨true,545677⟩,⟨true,542797⟩⟩,
        ⟨⟨false,59135⟩,⟨false,60148⟩⟩, ⟨⟨true,6823⟩,⟨true,6021⟩⟩,
        ⟨⟨false,423⟩,⟨false,1201⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5720906966290⟩,⟨false,5727820248879⟩⟩, [
        ⟨⟨false,5684237118091⟩,⟨false,5691157859131⟩⟩,
        ⟨⟨true,644996342920⟩,⟨true,643701394999⟩⟩,
        ⟨⟨false,72992893247⟩,⟨false,73198474462⟩⟩, ⟨⟨true,8318195739⟩,⟨true,8288094500⟩⟩,
        ⟨⟨false,942323619⟩,⟨false,946524578⟩⟩, ⟨⟨true,107845715⟩,⟨true,107277625⟩⟩,
        ⟨⟨false,12228503⟩,⟨false,12303663⟩⟩, ⟨⟨true,1405468⟩,⟨true,1395662⟩⟩,
        ⟨⟨false,159469⟩,⟨false,160765⟩⟩, ⟨⟨true,18426⟩,⟨true,18228⟩⟩,
        ⟨⟨false,2063⟩,⟨false,2136⟩⟩, ⟨⟨true,271⟩,⟨true,212⟩⟩], [
        ⟨⟨false,5720906966290⟩,⟨false,5727820248879⟩⟩,
        ⟨⟨true,649162654514⟩,⟨true,647865165421⟩⟩,
        ⟨⟨false,73466301397⟩,⟨false,73672561721⟩⟩, ⟨⟨true,8372213041⟩,⟨true,8341989498⟩⟩,
        ⟨⟨false,948467129⟩,⟨false,952687227⟩⟩, ⟨⟨true,108549683⟩,⟨true,107978807⟩⟩,
        ⟨⟨false,12308630⟩,⟨false,12384177⟩⟩, ⟨⟨true,1414692⟩,⟨true,1404824⟩⟩,
        ⟨⟨false,160520⟩,⟨false,161821⟩⟩, ⟨⟨true,18548⟩,⟨true,18349⟩⟩,
        ⟨⟨false,2077⟩,⟨false,2152⟩⟩, ⟨⟨true,273⟩,⟨true,213⟩⟩, ⟨⟨false,0⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9310234245541⟩,⟨false,9320951996955⟩⟩, [
        ⟨⟨false,9256068399161⟩,⟨false,9266801800729⟩⟩,
        ⟨⟨true,998171687413⟩,⟨true,996194478656⟩⟩,
        ⟨⟨false,107841692851⟩,⟨false,108145453960⟩⟩,
        ⟨⟨true,11782391682⟩,⟨true,11739475657⟩⟩, ⟨⟨false,1284740167⟩,⟨false,1290524003⟩⟩,
        ⟨⟨true,142064390⟩,⟨true,141307523⟩⟩, ⟨⟨false,15616129⟩,⟨false,15713289⟩⟩,
        ⟨⟨true,1745791⟩,⟨true,1733436⟩⟩, ⟨⟨false,193188⟩,⟨false,194802⟩⟩,
        ⟨⟨true,21855⟩,⟨true,21577⟩⟩, ⟨⟨false,2375⟩,⟨false,2503⟩⟩, ⟨⟨true,331⟩,⟨true,220⟩⟩], [
        ⟨⟨false,9310234245541⟩,⟨false,9320951996955⟩⟩,
        ⟨⟨true,1004071532337⟩,⟨true,1002091044350⟩⟩,
        ⟨⟨false,108487015521⟩,⟨false,108791685018⟩⟩,
        ⟨⟨true,11853532795⟩,⟨true,11810455936⟩⟩, ⟨⟨false,1292584513⟩,⟨false,1298392915⟩⟩,
        ⟨⟨true,142938654⟩,⟨true,142178302⟩⟩, ⟨⟨false,15713195⟩,⟨false,15810829⟩⟩,
        ⟨⟨true,1756716⟩,⟨true,1744294⟩⟩, ⟨⟨false,194410⟩,⟨false,196028⟩⟩,
        ⟨⟨true,21997⟩,⟨true,21718⟩⟩, ⟨⟨false,2391⟩,⟨false,2522⟩⟩, ⟨⟨true,333⟩,⟨true,221⟩⟩,
        ⟨⟨true,16⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11541846629023⟩,⟨false,11554598563055⟩⟩, [
        ⟨⟨false,11479779258631⟩,⟨false,11492552977266⟩⟩,
        ⟨⟨true,1185412994894⟩,⟨true,1183083006879⟩⟩,
        ⟨⟨false,123587722548⟩,⟨false,123936770753⟩⟩,
        ⟨⟨true,13117478216⟩,⟨true,13069397926⟩⟩, ⟨⟨false,1397337501⟩,⟨false,1403674100⟩⟩,
        ⟨⟨true,151676816⟩,⟨true,150863025⟩⟩, ⟨⟨false,16428906⟩,⟨false,16531799⟩⟩,
        ⟨⟨true,1815661⟩,⟨true,1802710⟩⟩, ⟨⟨false,199087⟩,⟨false,200798⟩⟩,
        ⟨⟨true,22392⟩,⟨true,22060⟩⟩, ⟨⟨false,2394⟩,⟨false,2571⟩⟩, ⟨⟨true,363⟩,⟨true,204⟩⟩], [
        ⟨⟨false,11541846629023⟩,⟨false,11554598563055⟩⟩,
        ⟨⟨true,1191980367161⟩,⟨true,1189646946395⟩⟩,
        ⟨⟨false,124289548576⟩,⟨false,124639576052⟩⟩,
        ⟨⟨true,13193425514⟩,⟨true,13145173366⟩⟩, ⟨⟨false,1405589725⟩,⟨false,1411952263⟩⟩,
        ⟨⟨true,152586007⟩,⟨true,151768576⟩⟩, ⟨⟨false,16528939⟩,⟨false,16632329⟩⟩,
        ⟨⟨true,1826841⟩,⟨true,1813822⟩⟩, ⟨⟨false,200330⟩,⟨false,202045⟩⟩,
        ⟨⟨true,22536⟩,⟨true,22202⟩⟩, ⟨⟨false,2410⟩,⟨false,2590⟩⟩, ⟨⟨true,365⟩,⟨true,205⟩⟩,
        ⟨⟨true,32⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12916781077681⟩,⟨false,12930582358549⟩⟩, [
        ⟨⟨false,12851395622758⟩,⟨false,12865222539342⟩⟩,
        ⟨⟨true,1280663629761⟩,⟨true,1278154055653⟩⟩,
        ⟨⟨false,130201886237⟩,⟨false,130571015126⟩⟩,
        ⟨⟨true,13581247590⟩,⟨true,13531223301⟩⟩, ⟨⟨false,1429698068⟩,⟨false,1436209745⟩⟩,
        ⟨⟨true,153967268⟩,⟨true,153138341⟩⟩, ⟨⟨false,16589405⟩,⟨false,16693597⟩⟩,
        ⟨⟨true,1827142⟩,⟨true,1814054⟩⟩, ⟨⟨false,199870⟩,⟨false,201637⟩⟩,
        ⟨⟨true,22474⟩,⟨true,22093⟩⟩, ⟨⟨false,2378⟩,⟨false,2603⟩⟩, ⟨⟨true,395⟩,⟨true,188⟩⟩], [
        ⟨⟨false,12916781077681⟩,⟨false,12930582358549⟩⟩,
        ⟨⟨true,1287462687534⟩,⟨true,1284949677392⟩⟩,
        ⟨⟨false,130919946576⟩,⟨false,131290074445⟩⟩,
        ⟨⟨true,13658339145⟩,⟨true,13608140216⟩⟩, ⟨⟨false,1438030816⟩,⟨false,1444568731⟩⟩,
        ⟨⟨true,154882185⟩,⟨true,154049590⟩⟩, ⟨⟨false,16689844⟩,⟨false,16794534⟩⟩,
        ⟨⟨true,1838352⟩,⟨true,1825192⟩⟩, ⟨⟨false,201114⟩,⟨false,202885⟩⟩,
        ⟨⟨true,22618⟩,⟨true,22235⟩⟩, ⟨⟨false,2394⟩,⟨false,2622⟩⟩, ⟨⟨true,397⟩,⟨true,189⟩⟩,
        ⟨⟨true,48⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13756246379739⟩,⟨false,13770563882288⟩⟩, [
        ⟨⟨false,13689604568333⟩,⟨false,13703949803976⟩⟩,
        ⟨⟨true,1326432990688⟩,⟨true,1323833246694⟩⟩,
        ⟨⟨false,132706362693⟩,⟨false,133083928936⟩⟩,
        ⟨⟨true,13720033641⟩,⟨true,13669345837⟩⟩, ⟨⟨false,1437358676⟩,⟨false,1443918485⟩⟩,
        ⟨⟨true,154397792⟩,⟨true,153565501⟩⟩, ⟨⟨false,16613333⟩,⟨false,16717779⟩⟩,
        ⟨⟨true,1828529⟩,⟨true,1815380⟩⟩, ⟨⟨false,199921⟩,⟨false,201739⟩⟩,
        ⟨⟨true,22506⟩,⟨true,22077⟩⟩, ⟨⟨false,2362⟩,⟨false,2635⟩⟩, ⟨⟨true,427⟩,⟨true,172⟩⟩], [
        ⟨⟨false,13756246379739⟩,⟨false,13770563882288⟩⟩,
        ⟨⟨true,1333301321217⟩,⟨true,1330698156929⟩⟩,
        ⟨⟨false,133428265956⟩,⟨false,133806835995⟩⟩,
        ⟨⟨true,13797340086⟩,⟨true,13746477043⟩⟩, ⟨⟨false,1445703433⟩,⟨false,1452289537⟩⟩,
        ⟨⟨true,155313388⟩,⟨true,154477426⟩⟩, ⟨⟨false,16713810⟩,⟨false,16818755⟩⟩,
        ⟨⟨true,1839742⟩,⟨true,1826519⟩⟩, ⟨⟨false,201165⟩,⟨false,202987⟩⟩,
        ⟨⟨true,22650⟩,⟨true,22219⟩⟩, ⟨⟨false,2378⟩,⟨false,2654⟩⟩, ⟨⟨true,429⟩,⟨true,173⟩⟩,
        ⟨⟨true,64⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14264149676229⟩,⟨false,14278704247952⟩⟩, [
        ⟨⟨false,14197103975464⟩,⟨false,14211687262891⟩⟩,
        ⟨⟨true,1346571359591⟩,⟨true,1343926662263⟩⟩,
        ⟨⟨false,133511186524⟩,⟨false,133892028773⟩⟩,
        ⟨⟨true,13752820126⟩,⟨true,13701937733⟩⟩, ⟨⟨false,1438692103⟩,⟨false,1445262526⟩⟩,
        ⟨⟨true,154453433⟩,⟨true,153620561⟩⟩, ⟨⟨false,16615607⟩,⟨false,16720122⟩⟩,
        ⟨⟨true,1828651⟩,⟨true,1815453⟩⟩, ⟨⟨false,199905⟩,⟨false,201771⟩⟩,
        ⟨⟨true,22538⟩,⟨true,22061⟩⟩, ⟨⟨false,2346⟩,⟨false,2667⟩⟩, ⟨⟨true,459⟩,⟨true,156⟩⟩], [
        ⟨⟨false,14264149676229⟩,⟨false,14278704247952⟩⟩,
        ⟨⟨true,1353456037460⟩,⟨true,1350807928083⟩⟩,
        ⟨⟨false,134233758943⟩,⟨false,134615605981⟩⟩,
        ⟨⟨true,13830154306⟩,⟨true,13779096577⟩⟩, ⟨⟨false,1447038013⟩,⟨false,1453634735⟩⟩,
        ⟨⟨true,155369081⟩,⟨true,154532532⟩⟩, ⟨⟨false,16716087⟩,⟨false,16821100⟩⟩,
        ⟨⟨true,1839864⟩,⟨true,1826592⟩⟩, ⟨⟨false,201149⟩,⟨false,203019⟩⟩,
        ⟨⟨true,22682⟩,⟨true,22203⟩⟩, ⟨⟨false,2362⟩,⟨false,2686⟩⟩, ⟨⟨true,461⟩,⟨true,157⟩⟩,
        ⟨⟨true,80⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14568670388361⟩,⟨false,14583321997419⟩⟩, [
        ⟨⟨false,14501529259667⟩,⟨false,14516209952215⟩⟩,
        ⟨⟨true,1354083932013⟩,⟨true,1351416715747⟩⟩,
        ⟨⟨false,133701090352⟩,⟨false,134083035062⟩⟩,
        ⟨⟨true,13757807696⟩,⟨true,13706882158⟩⟩, ⟨⟨false,1438823806⟩,⟨false,1445395808⟩⟩,
        ⟨⟨true,154457082⟩,⟨true,153624119⟩⟩, ⟨⟨false,16615682⟩,⟨false,16720246⟩⟩,
        ⟨⟨true,1828683⟩,⟨true,1815437⟩⟩, ⟨⟨false,199889⟩,⟨false,201803⟩⟩,
        ⟨⟨true,22570⟩,⟨true,22045⟩⟩, ⟨⟨false,2330⟩,⟨false,2699⟩⟩, ⟨⟨true,491⟩,⟨true,140⟩⟩], [
        ⟨⟨false,14568670388361⟩,⟨false,14583321997419⟩⟩,
        ⟨⟨true,1360971092331⟩,⟨true,1358300465985⟩⟩,
        ⟨⟨false,134423728954⟩,⟨false,134806678604⟩⟩,
        ⟨⟨true,13835143682⟩,⟨true,13784042800⟩⟩, ⟨⟨false,1447169769⟩,⟨false,1453768068⟩⟩,
        ⟨⟨true,155372732⟩,⟨true,154536091⟩⟩, ⟨⟨false,16716162⟩,⟨false,16821224⟩⟩,
        ⟨⟨true,1839896⟩,⟨true,1826576⟩⟩, ⟨⟨false,201133⟩,⟨false,203051⟩⟩,
        ⟨⟨true,22714⟩,⟨true,22187⟩⟩, ⟨⟨false,2346⟩,⟨false,2718⟩⟩, ⟨⟨true,493⟩,⟨true,141⟩⟩,
        ⟨⟨true,96⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14749600213754⟩,⟨false,14764282694382⟩⟩, [
        ⟨⟨false,14682449082105⟩,⟨false,14697160721938⟩⟩,
        ⟨⟨true,1355819531691⟩,⟨true,1353140775323⟩⟩,
        ⟨⟨false,133720895439⟩,⟨false,134103088739⟩⟩,
        ⟨⟨true,13758062710⟩,⟨true,13707132481⟩⟩, ⟨⟨false,1438827128⟩,⟨false,1445399253⟩⟩,
        ⟨⟨true,154457157⟩,⟨true,153624145⟩⟩, ⟨⟨false,16615666⟩,⟨false,16720278⟩⟩,
        ⟨⟨true,1828715⟩,⟨true,1815421⟩⟩, ⟨⟨false,199873⟩,⟨false,201835⟩⟩,
        ⟨⟨true,22602⟩,⟨true,22029⟩⟩, ⟨⟨false,2314⟩,⟨false,2731⟩⟩, ⟨⟨true,523⟩,⟨true,124⟩⟩], [
        ⟨⟨false,14749600213754⟩,⟨false,14764282694382⟩⟩,
        ⟨⟨true,1362706818331⟩,⟨true,1360024651914⟩⟩,
        ⟨⟨false,134443535725⟩,⟨false,134826733980⟩⟩,
        ⟨⟨true,13835398720⟩,⟨true,13784293145⟩⟩, ⟨⟨false,1447173093⟩,⟨false,1453771514⟩⟩,
        ⟨⟨true,155372807⟩,⟨true,154536117⟩⟩, ⟨⟨false,16716146⟩,⟨false,16821256⟩⟩,
        ⟨⟨true,1839928⟩,⟨true,1826560⟩⟩, ⟨⟨false,201117⟩,⟨false,203083⟩⟩,
        ⟨⟨true,22746⟩,⟨true,22171⟩⟩, ⟨⟨false,2330⟩,⟨false,2750⟩⟩, ⟨⟨true,525⟩,⟨true,125⟩⟩,
        ⟨⟨true,112⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14856120156703⟩,⟨false,14870819812297⟩⟩, [
        ⟨⟨false,14788966329985⟩,⟨false,14803695174914⟩⟩,
        ⟨⟨true,1355226178942⟩,⟨true,1352540837846⟩⟩,
        ⟨⟨false,133726214439⟩,⟨false,134108489514⟩⟩,
        ⟨⟨true,13758009033⟩,⟨true,13707077601⟩⟩, ⟨⟨false,1438827692⟩,⟨false,1445399876⟩⟩,
        ⟨⟨true,154457170⟩,⟨true,153624110⟩⟩, ⟨⟨false,16615650⟩,⟨false,16720310⟩⟩,
        ⟨⟨true,1828732⟩,⟨true,1815390⟩⟩, ⟨⟨false,199857⟩,⟨false,201867⟩⟩,
        ⟨⟨true,22619⟩,⟨true,21998⟩⟩, ⟨⟨false,2298⟩,⟨false,2763⟩⟩, ⟨⟨true,540⟩,⟨true,93⟩⟩], [
        ⟨⟨false,14856120156703⟩,⟨false,14870819812297⟩⟩,
        ⟨⟨true,1362113438314⟩,⟨true,1359424687426⟩⟩,
        ⟨⟨false,134448855020⟩,⟨false,134832135051⟩⟩,
        ⟨⟨true,13835345037⟩,⟨true,13784238262⟩⟩, ⟨⟨false,1447173657⟩,⟨false,1453772137⟩⟩,
        ⟨⟨true,155372820⟩,⟨true,154536082⟩⟩, ⟨⟨false,16716130⟩,⟨false,16821288⟩⟩,
        ⟨⟨true,1839945⟩,⟨true,1826529⟩⟩, ⟨⟨false,201101⟩,⟨false,203115⟩⟩,
        ⟨⟨true,22763⟩,⟨true,22140⟩⟩, ⟨⟨false,2314⟩,⟨false,2782⟩⟩, ⟨⟨true,542⟩,⟨true,94⟩⟩,
        ⟨⟨true,128⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14918260365164⟩,⟨false,14932979906837⟩⟩, [
        ⟨⟨false,14851092401713⟩,⟨false,14865841209238⟩⟩,
        ⟨⟨true,1353932983654⟩,⟨true,1351243359979⟩⟩,
        ⟨⟨false,133754324119⟩,⟨false,134136766283⟩⟩,
        ⟨⟨true,13757373495⟩,⟨true,13706436470⟩⟩, ⟨⟨false,1438842552⟩,⟨false,1445414941⟩⟩,
        ⟨⟨true,154456835⟩,⟨true,153623722⟩⟩, ⟨⟨false,16615637⟩,⟨false,16720345⟩⟩,
        ⟨⟨true,1828748⟩,⟨true,1815358⟩⟩, ⟨⟨false,199841⟩,⟨false,201899⟩⟩,
        ⟨⟨true,22635⟩,⟨true,21966⟩⟩, ⟨⟨false,2282⟩,⟨false,2795⟩⟩, ⟨⟨true,556⟩,⟨true,61⟩⟩], [
        ⟨⟨false,14918260365164⟩,⟨false,14932979906837⟩⟩,
        ⟨⟨true,1360819923370⟩,⟨true,1358126890801⟩⟩,
        ⟨⟨false,134476972181⟩,⟨false,134860419305⟩⟩,
        ⟨⟨true,13834709323⟩,⟨true,13783596950⟩⟩, ⟨⟨false,1447188521⟩,⟨false,1453787206⟩⟩,
        ⟨⟨true,155372485⟩,⟨true,154535694⟩⟩, ⟨⟨false,16716117⟩,⟨false,16821323⟩⟩,
        ⟨⟨true,1839961⟩,⟨true,1826497⟩⟩, ⟨⟨false,201085⟩,⟨false,203147⟩⟩,
        ⟨⟨true,22779⟩,⟨true,22108⟩⟩, ⟨⟨false,2298⟩,⟨false,2814⟩⟩, ⟨⟨true,558⟩,⟨true,62⟩⟩,
        ⟨⟨true,144⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14954183234212⟩,⟨false,14968920142364⟩⟩, [
        ⟨⟨false,14886991379859⟩,⟨false,14901757630687⟩⟩,
        ⟨⟨true,1352635423544⟩,⟨true,1349942896427⟩⟩,
        ⟨⟨false,133801916511⟩,⟨false,134184550377⟩⟩,
        ⟨⟨true,13755602514⟩,⟨true,13704655364⟩⟩, ⟨⟨false,1438909351⟩,⟨false,1445482276⟩⟩,
        ⟨⟨true,154454303⟩,⟨true,153621118⟩⟩, ⟨⟨false,16615713⟩,⟨false,16720469⟩⟩,
        ⟨⟨true,1828764⟩,⟨true,1815326⟩⟩, ⟨⟨false,199825⟩,⟨false,201931⟩⟩,
        ⟨⟨true,22651⟩,⟨true,21934⟩⟩, ⟨⟨false,2266⟩,⟨false,2827⟩⟩, ⟨⟨true,572⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14954183234212⟩,⟨false,14968920142364⟩⟩,
        ⟨⟨true,1359521474323⟩,⟨true,1356825539508⟩⟩,
        ⟨⟨false,134524598113⟩,⟨false,134908236951⟩⟩,
        ⟨⟨true,13832937059⟩,⟨true,13781814560⟩⟩, ⟨⟨false,1447255369⟩,⟨false,1453854590⟩⟩,
        ⟨⟨true,155369952⟩,⟨true,154533089⟩⟩, ⟨⟨false,16716193⟩,⟨false,16821447⟩⟩,
        ⟨⟨true,1839977⟩,⟨true,1826465⟩⟩, ⟨⟨false,201069⟩,⟨false,203179⟩⟩,
        ⟨⟨true,22795⟩,⟨true,22076⟩⟩, ⟨⟨false,2282⟩,⟨false,2846⟩⟩, ⟨⟨true,574⟩,⟨true,30⟩⟩,
        ⟨⟨true,160⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14974762309282⟩,⟨false,14989512624600⟩⟩, [
        ⟨⟨false,14907542848235⟩,⟨false,14922322565318⟩⟩,
        ⟨⟨true,1351575849629⟩,⟨true,1348881308807⟩⟩,
        ⟨⟨false,133856942748⟩,⟨false,134239756721⟩⟩,
        ⟨⟨true,13752723910⟩,⟨true,13701763543⟩⟩, ⟨⟨false,1439061011⟩,⟨false,1445634864⟩⟩,
        ⟨⟨true,154446278⟩,⟨true,153612987⟩⟩, ⟨⟨false,16616119⟩,⟨false,16720927⟩⟩,
        ⟨⟨true,1828765⟩,⟨true,1815279⟩⟩, ⟨⟨false,199809⟩,⟨false,201963⟩⟩,
        ⟨⟨true,22667⟩,⟨true,21902⟩⟩, ⟨⟨false,2250⟩,⟨false,2859⟩⟩, ⟨⟨true,588⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14974762309282⟩,⟨false,14989512624600⟩⟩,
        ⟨⟨true,1358460456265⟩,⟨true,1355762508808⟩⟩,
        ⟨⟨false,134579700443⟩,⟨false,134963519430⟩⟩,
        ⟨⟨true,13830054415⟩,⟨true,13778918694⟩⟩, ⟨⟨false,1447407245⟩,⟨false,1454007392⟩⟩,
        ⟨⟨true,155361918⟩,⟨true,154524948⟩⟩, ⟨⟨false,16716600⟩,⟨false,16821907⟩⟩,
        ⟨⟨true,1839978⟩,⟨true,1826418⟩⟩, ⟨⟨false,201053⟩,⟨false,203211⟩⟩,
        ⟨⟨true,22811⟩,⟨true,22044⟩⟩, ⟨⟨false,2266⟩,⟨false,2878⟩⟩, ⟨⟨true,590⟩,⟨false,2⟩⟩,
        ⟨⟨true,176⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14986444847581⟩,⟨false,15001204791556⟩⟩, [
        ⟨⟨false,14919198982875⟩,⟨false,14933988367127⟩⟩,
        ⟨⟨true,1350794295795⟩,⟨true,1348098325634⟩⟩,
        ⟨⟨false,133909573943⟩,⟨false,134292541905⟩⟩,
        ⟨⟨true,13749164093⟩,⟨true,13698189385⟩⟩, ⟨⟨false,1439302827⟩,⟨false,1445877942⟩⟩,
        ⟨⟨true,154429799⟩,⟨true,153596364⟩⟩, ⟨⟨false,16617226⟩,⟨false,16722090⟩⟩,
        ⟨⟨true,1828711⟩,⟨true,1815176⟩⟩, ⟨⟨false,199793⟩,⟨false,201995⟩⟩,
        ⟨⟨true,22683⟩,⟨true,21870⟩⟩, ⟨⟨false,2234⟩,⟨false,2891⟩⟩, ⟨⟨true,604⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14986444847581⟩,⟨false,15001204791556⟩⟩,
        ⟨⟨true,1357677116520⟩,⟨true,1354977740428⟩⟩,
        ⟨⟨false,134632452956⟩,⟨false,135016426026⟩⟩,
        ⟨⟨true,13826486321⟩,⟨true,13775336246⟩⟩, ⟨⟨false,1447649627⟩,⟨false,1454251038⟩⟩,
        ⟨⟨true,155345405⟩,⟨true,154508283⟩⟩, ⟨⟨false,16717708⟩,⟨false,16823074⟩⟩,
        ⟨⟨true,1839923⟩,⟨true,1826315⟩⟩, ⟨⟨false,201037⟩,⟨false,203243⟩⟩,
        ⟨⟨true,22827⟩,⟨true,22012⟩⟩, ⟨⟨false,2250⟩,⟨false,2910⟩⟩, ⟨⟨true,606⟩,⟨false,34⟩⟩,
        ⟨⟨true,192⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14993016961751⟩,⟨false,15007783487922⟩⟩, [
        ⟨⟨false,14925748594436⟩,⟨false,14940544582379⟩⟩,
        ⟨⟨true,1350253129262⟩,⟨true,1347556149459⟩⟩,
        ⟨⟨false,133954417684⟩,⟨false,134337509832⟩⟩,
        ⟨⟨true,13745437352⟩,⟨true,13694448752⟩⟩, ⟨⟨false,1439613434⟩,⟨false,1446190023⟩⟩,
        ⟨⟨true,154403857⟩,⟨true,153570231⟩⟩, ⟨⟨false,16619379⟩,⟨false,16724306⟩⟩,
        ⟨⟨true,1828551⟩,⟨true,1814967⟩⟩, ⟨⟨false,199784⟩,⟨false,202034⟩⟩,
        ⟨⟨true,22699⟩,⟨true,21838⟩⟩, ⟨⟨false,2218⟩,⟨false,2923⟩⟩, ⟨⟨true,620⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14993016961751⟩,⟨false,15007783487922⟩⟩,
        ⟨⟨true,1357134079835⟩,⟨true,1354433694203⟩⟩,
        ⟨⟨false,134677452567⟩,⟨false,135061549968⟩⟩,
        ⟨⟨true,13822746550⟩,⟨true,13771582558⟩⟩, ⟨⟨false,1447961327⟩,⟨false,1454564212⟩⟩,
        ⟨⟨true,155319371⟩,⟨true,154482060⟩⟩, ⟨⟨false,16719869⟩,⟨false,16825296⟩⟩,
        ⟨⟨true,1839763⟩,⟨true,1826106⟩⟩, ⟨⟨false,201028⟩,⟨false,203282⟩⟩,
        ⟨⟨true,22843⟩,⟨true,21980⟩⟩, ⟨⟨false,2234⟩,⟨false,2942⟩⟩, ⟨⟨true,622⟩,⟨false,66⟩⟩,
        ⟨⟨true,208⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14996680742764⟩,⟨false,15011451605102⟩⟩, [
        ⟨⟨false,14929394657647⟩,⟨false,14944194991553⟩⟩,
        ⟨⟨true,1349894789521⟩,⟨true,1347197109257⟩⟩,
        ⟨⟨false,133989708824⟩,⟨false,134372897486⟩⟩,
        ⟨⟨true,13741954553⟩,⟨true,13690953474⟩⟩, ⟨⟨false,1439957848⟩,⟨false,1446535987⟩⟩,
        ⟨⟨true,154369746⟩,⟨true,153535897⟩⟩, ⟨⟨false,16622744⟩,⟨false,16727739⟩⟩,
        ⟨⟨true,1828237⟩,⟨true,1814603⟩⟩, ⟨⟨false,199793⟩,⟨false,202091⟩⟩,
        ⟨⟨true,22715⟩,⟨true,21806⟩⟩, ⟨⟨false,2202⟩,⟨false,2955⟩⟩, ⟨⟨true,636⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14996680742764⟩,⟨false,15011451605102⟩⟩,
        ⟨⟨true,1356773991500⟩,⟨true,1354072904993⟩⟩,
        ⟨⟨false,134712916634⟩,⟨false,135097110735⟩⟩,
        ⟨⟨true,13819246616⟩,⟨true,13768070111⟩⟩, ⟨⟨false,1448307447⟩,⟨false,1454911884⟩⟩,
        ⟨⟨true,155285090⟩,⟨true,154447555⟩⟩, ⟨⟨false,16723252⟩,⟨false,16828746⟩⟩,
        ⟨⟨true,1839448⟩,⟨true,1825741⟩⟩, ⟨⟨false,201037⟩,⟨false,203339⟩⟩,
        ⟨⟨true,22859⟩,⟨true,21948⟩⟩, ⟨⟨false,2218⟩,⟨false,2974⟩⟩, ⟨⟨true,638⟩,⟨false,98⟩⟩,
        ⟨⟨true,224⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14998704742428⟩,⟨false,15013478377975⟩⟩, [
        ⟨⟨false,14931405504052⟩,⟨false,14946208613885⟩⟩,
        ⟨⟨true,1349665519594⟩,⟨true,1346967363487⟩⟩,
        ⟨⟨false,134015890082⟩,⟨false,134399151627⟩⟩,
        ⟨⟨true,13738960182⟩,⟨true,13687948523⟩⟩, ⟨⟨false,1440300839⟩,⟨false,1446880482⟩⟩,
        ⟨⟨true,154330416⟩,⟨true,153496322⟩⟩, ⟨⟨false,16627244⟩,⟨false,16732310⟩⟩,
        ⟨⟨true,1827740⟩,⟨true,1814055⟩⟩, ⟨⟨false,199830⟩,⟨false,202176⟩⟩,
        ⟨⟨true,22731⟩,⟨true,21774⟩⟩, ⟨⟨false,2186⟩,⟨false,2987⟩⟩, ⟨⟨true,652⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14998704742428⟩,⟨false,15013478377975⟩⟩,
        ⟨⟨true,1356543217188⟩,⟨true,1353841654068⟩⟩,
        ⟨⟨false,134739270226⟩,⟨false,135123537422⟩⟩,
        ⟨⟨true,13816232473⟩,⟨true,13765045351⟩⟩, ⟨⟨false,1448652707⟩,⟨false,1455258655⟩⟩,
        ⟨⟨true,155245499⟩,⟨true,154407718⟩⟩, ⟨⟨false,16727782⟩,⟨false,16833347⟩⟩,
        ⟨⟨true,1838948⟩,⟨true,1825189⟩⟩, ⟨⟨false,201074⟩,⟨false,203424⟩⟩,
        ⟨⟨true,22875⟩,⟨true,21916⟩⟩, ⟨⟨false,2202⟩,⟨false,3006⟩⟩, ⟨⟨true,654⟩,⟨false,130⟩⟩,
        ⟨⟨true,240⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,873719061358⟩,⟨true,863901993253⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,873719061358⟩,⟨true,863901993253⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z11B1
