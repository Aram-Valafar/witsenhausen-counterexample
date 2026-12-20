import Discharge.CalEarly.P3Z9D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z9B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z9D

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

private def midA : Iv := ⟨⟨false,22373315470871⟩,⟨false,22375355299487⟩⟩
private def halfA : Iv := ⟨⟨false,4005456349834⟩,⟨false,4005519789368⟩⟩
private def midB : Iv := ⟨⟨false,30575413524561⟩,⟨false,30576465158636⟩⟩
private def halfB : Iv := ⟨⟨false,4195590069780⟩,⟨false,4196641703855⟩⟩
private def midDiff : Iv := ⟨⟨true,8202098053693⟩,⟨true,8201109859146⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132676377393⟩,⟨true,4132624203778⟩⟩,
    ⟨⟨false,131907771833⟩,⟨false,131908702594⟩⟩, ⟨⟨false,1165867228⟩,⟨false,1165958178⟩⟩,
    ⟨⟨true,13631105⟩,⟨true,13630970⟩⟩, ⟨⟨true,1034635⟩,⟨true,1034542⟩⟩,
    ⟨⟨false,11004⟩,⟨false,11009⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132620556861⟩,⟨false,4132680060389⟩⟩,
    ⟨⟨false,133583237747⟩,⟨false,133619275149⟩⟩, ⟨⟨false,1488732432⟩,⟨false,1489407011⟩⟩,
    ⟨⟨true,13053730⟩,⟨true,13040720⟩⟩, ⟨⟨true,1369709⟩,⟨true,1368406⟩⟩,
    ⟨⟨false,6383⟩,⟨false,6406⟩⟩, ⟨⟨false,2161⟩,⟨false,2170⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1760379440778⟩,⟨false,1760955368449⟩⟩, [
        ⟨⟨false,1749343056243⟩,⟨false,1749924170201⟩⟩,
        ⟨⟨true,196126433641⟩,⟨true,195971597726⟩⟩,
        ⟨⟨false,21984084363⟩,⟨false,22011744661⟩⟩, ⟨⟨true,2473827258⟩,⟨true,2469538647⟩⟩,
        ⟨⟨false,277785539⟩,⟨false,278403749⟩⟩, ⟨⟨true,31373656⟩,⟨true,31288368⟩⟩,
        ⟨⟨false,3528799⟩,⟨false,3540243⟩⟩, ⟨⟨true,400023⟩,⟨true,398492⟩⟩,
        ⟨⟨false,45044⟩,⟨false,45272⟩⟩, ⟨⟨true,5153⟩,⟨true,5079⟩⟩,
        ⟨⟨false,555⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1760379440778⟩,⟨false,1760955368449⟩⟩,
        ⟨⟨true,197366204895⟩,⟨true,197211358054⟩⟩,
        ⟨⟨false,22123539667⟩,⟨false,22151269374⟩⟩, ⟨⟨true,2489550596⟩,⟨true,2485246329⟩⟩,
        ⟨⟨false,279557120⟩,⟨false,280177999⟩⟩, ⟨⟨true,31574124⟩,⟨true,31488439⟩⟩,
        ⟨⟨false,3551420⟩,⟨false,3562928⟩⟩, ⟨⟨true,402590⟩,⟨true,401054⟩⟩,
        ⟨⟨false,45336⟩,⟨false,45562⟩⟩, ⟨⟨true,5183⟩,⟨true,5111⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3048474738579⟩,⟨false,3049423209273⟩⟩, [
        ⟨⟨false,3031311311496⟩,⟨false,3032268767107⟩⟩,
        ⟨⟨true,321239004658⟩,⟨true,320981769927⟩⟩,
        ⟨⟨false,34196699051⟩,⟨false,34240944337⟩⟩, ⟨⟨true,3671361254⟩,⟨true,3664789229⟩⟩,
        ⟨⟨false,394974428⟩,⟨false,395882866⟩⟩, ⟨⟨true,42918971⟩,⟨true,42798473⟩⟩,
        ⟨⟨false,4661253⟩,⟨false,4676862⟩⟩, ⟨⟨true,512127⟩,⟨true,510087⟩⟩,
        ⟨⟨false,56043⟩,⟨false,56364⟩⟩, ⟨⟨true,6272⟩,⟨true,6145⟩⟩,
        ⟨⟨false,638⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3048474738579⟩,⟨false,3049423209273⟩⟩,
        ⟨⟨true,323078395111⟩,⟨true,322821189497⟩⟩,
        ⟨⟨false,34394948681⟩,⟨false,34439292752⟩⟩, ⟨⟨true,3692865562⟩,⟨true,3686271648⟩⟩,
        ⟨⟨false,397314184⟩,⟨false,398226245⟩⟩, ⟨⟨true,43175562⟩,⟨true,43054543⟩⟩,
        ⟨⟨false,4689403⟩,⟨false,4705090⟩⟩, ⟨⟨true,515244⟩,⟨true,513198⟩⟩,
        ⟨⟨false,56388⟩,⟨false,56709⟩⟩, ⟨⟨true,6307⟩,⟨true,6182⟩⟩,
        ⟨⟨false,640⟩,⟨false,744⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3983212731006⟩,⟨false,3984396125372⟩⟩, [
        ⟨⟨false,3962828315305⟩,⟨false,3964023301133⟩⟩,
        ⟨⟨true,398560303707⟩,⟨true,398235658556⟩⟩,
        ⟨⟨false,40620012316⟩,⟨false,40673945869⟩⟩, ⟨⟨true,4207935919⟩,⟨true,4200206131⟩⟩,
        ⟨⟨false,439714965⟩,⟨false,440750257⟩⟩, ⟨⟨true,46679911⟩,⟨true,46546170⟩⟩,
        ⟨⟨false,4975913⟩,⟨false,4992888⟩⟩, ⟨⟨true,538758⟩,⟨true,536554⟩⟩,
        ⟨⟨false,58252⟩,⟨false,58633⟩⟩, ⟨⟨true,6486⟩,⟨true,6308⟩⟩,
        ⟨⟨false,629⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3983212731006⟩,⟨false,3984396125372⟩⟩,
        ⟨⟨true,400668141191⟩,⟨true,400343566314⟩⟩,
        ⟨⟨false,40840697535⟩,⟨false,40894741553⟩⟩, ⟨⟨true,4231321841⟩,⟨true,4223567889⟩⟩,
        ⟨⟨false,442212514⟩,⟨false,443251744⟩⟩, ⟨⟨true,46949822⟩,⟨true,46815517⟩⟩,
        ⟨⟨false,5005183⟩,⟨false,5022237⟩⟩, ⟨⟨true,541970⟩,⟨true,539759⟩⟩,
        ⟨⟨false,58607⟩,⟨false,58987⟩⟩, ⟨⟨true,6522⟩,⟨true,6346⟩⟩,
        ⟨⟨false,631⟩,⟨false,784⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4655929087743⟩,⟨false,4657256092271⟩⟩, [
        ⟨⟨false,4633969989735⟩,⟨false,4635310259710⟩⟩,
        ⟨⟨true,444432593201⟩,⟨true,444063644177⟩⟩,
        ⟨⟨false,43761225848⟩,⟨false,43820634426⟩⟩, ⟨⟨true,4424600336⟩,⟨true,4416320432⟩⟩,
        ⟨⟨false,454637804⟩,⟨false,455723478⟩⟩, ⟨⟨true,47718398⟩,⟨true,47580245⟩⟩,
        ⟨⟨false,5047801⟩,⟨false,5065178⟩⟩, ⟨⟨true,543826⟩,⟨true,541547⟩⟩,
        ⟨⟨false,58579⟩,⟨false,59009⟩⟩, ⟨⟨true,6535⟩,⟨true,6308⟩⟩,
        ⟨⟨false,613⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4655929087743⟩,⟨false,4657256092271⟩⟩,
        ⟨⟨true,446648741060⟩,⟨true,446279890067⟩⟩,
        ⟨⟨false,43989391939⟩,⟨false,44048915289⟩⟩, ⟨⟨true,4448505397⟩,⟨true,4440200587⟩⟩,
        ⟨⟨false,457171396⟩,⟨false,458261096⟩⟩, ⟨⟨true,47990829⟩,⟨true,47852108⟩⟩,
        ⟨⟨false,5077246⟩,⟨false,5094701⟩⟩, ⟨⟨true,547050⟩,⟨true,544768⟩⟩,
        ⟨⟨false,58934⟩,⟨false,59366⟩⟩, ⟨⟨true,6571⟩,⟨true,6346⟩⟩,
        ⟨⟨false,615⟩,⟨false,816⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5136076145294⟩,⟨false,5137487500575⟩⟩, [
        ⟨⟨false,5113423174659⟩,⟨false,5114848788294⟩⟩,
        ⟨⟨true,470143760031⟩,⟨true,469745670995⟩⟩,
        ⟨⟨false,45145477045⟩,⟨false,45207835770⟩⟩, ⟨⟨true,4499901395⟩,⟨true,4491383667⟩⟩,
        ⟨⟨false,458732043⟩,⟨false,459835137⟩⟩, ⟨⟨true,47944187⟩,⟨true,47804803⟩⟩,
        ⟨⟨false,5060169⟩,⟨false,5077661⟩⟩, ⟨⟨true,544541⟩,⟨true,542210⟩⟩,
        ⟨⟨false,58593⟩,⟨false,59071⟩⟩, ⟨⟨true,6567⟩,⟨true,6292⟩⟩,
        ⟨⟨false,597⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5136076145294⟩,⟨false,5137487500575⟩⟩,
        ⟨⟨true,472397519888⟩,⟨true,471999543290⟩⟩,
        ⟨⟨false,45375695444⟩,⟨false,45438170378⟩⟩, ⟨⟨true,4523919235⟩,⟨true,4515376390⟩⟩,
        ⟨⟨false,461271847⟩,⟨false,462378980⟩⟩, ⟨⟨true,48216965⟩,⟨true,48077008⟩⟩,
        ⟨⟨false,5089632⟩,⟨false,5107204⟩⟩, ⟨⟨true,547767⟩,⟨true,545431⟩⟩,
        ⟨⟨false,58948⟩,⟨false,59428⟩⟩, ⟨⟨true,6603⟩,⟨true,6330⟩⟩,
        ⟨⟨false,599⟩,⟨false,848⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5475949209612⟩,⟨false,5477407440997⟩⟩, [
        ⟨⟨false,5453037082133⟩,⟨false,5454510098937⟩⟩,
        ⟨⟨true,483332782530⟩,⟨true,482915449977⟩⟩,
        ⟨⟨false,45662320652⟩,⟨false,45726152709⟩⟩, ⟨⟨true,4520504990⟩,⟨true,4511898861⟩⟩,
        ⟨⟨false,459555084⟩,⟨false,460663012⟩⟩, ⟨⟨true,47977801⟩,⟨true,47838137⟩⟩,
        ⟨⟨false,5061510⟩,⟨false,5079059⟩⟩, ⟨⟨true,544621⟩,⟨true,542241⟩⟩,
        ⟨⟨false,58577⟩,⟨false,59103⟩⟩, ⟨⟨true,6599⟩,⟨true,6276⟩⟩,
        ⟨⟨false,581⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5475949209612⟩,⟨false,5477407440997⟩⟩,
        ⟨⟨true,485596823462⟩,⟨true,485179608927⟩⟩,
        ⟨⟨false,45892951740⟩,⟨false,45956900426⟩⟩, ⟨⟨true,4544539596⟩,⟨true,4535908307⟩⟩,
        ⟨⟨false,462095573⟩,⟨false,463207543⟩⟩, ⟨⟨true,48250606⟩,⟨true,48110370⟩⟩,
        ⟨⟨false,5090975⟩,⟨false,5108604⟩⟩, ⟨⟨true,547847⟩,⟨true,545462⟩⟩,
        ⟨⟨false,58932⟩,⟨false,59460⟩⟩, ⟨⟨true,6635⟩,⟨true,6314⟩⟩,
        ⟨⟨false,583⟩,⟨false,880⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5714543151825⟩,⟨false,5716025293781⟩⟩, [
        ⟨⟨false,5691560302468⟩,⟨false,5693057459296⟩⟩,
        ⟨⟨true,489052104571⟩,⟨true,488621969425⟩⟩,
        ⟨⟨false,45803193821⟩,⟨false,45867661457⟩⟩, ⟨⟨true,4524105672⟩,⟨true,4515474823⟩⟩,
        ⟨⟨false,459648060⟩,⟨false,460756897⟩⟩, ⟨⟨true,47980318⟩,⟨true,47840585⟩⟩,
        ⟨⟨false,5061552⟩,⟨false,5079150⟩⟩, ⟨⟨true,544653⟩,⟨true,542225⟩⟩,
        ⟨⟨false,58561⟩,⟨false,59135⟩⟩, ⟨⟨true,6631⟩,⟨true,6260⟩⟩,
        ⟨⟨false,565⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5714543151825⟩,⟨false,5716025293781⟩⟩,
        ⟨⟨true,491317939343⟩,⟨true,490887923469⟩⟩,
        ⟨⟨false,46033871586⟩,⟨false,46098455943⟩⟩, ⟨⟨true,4548141526⟩,⟨true,4539485507⟩⟩,
        ⟨⟨false,462188581⟩,⟨false,463301462⟩⟩, ⟨⟨true,48253124⟩,⟨true,48112819⟩⟩,
        ⟨⟨false,5091018⟩,⟨false,5108695⟩⟩, ⟨⟨true,547879⟩,⟨true,545446⟩⟩,
        ⟨⟨false,58916⟩,⟨false,59492⟩⟩, ⟨⟨true,6667⟩,⟨true,6298⟩⟩,
        ⟨⟨false,567⟩,⟨false,912⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5880655634192⟩,⟨false,5882148167032⟩⟩, [
        ⟨⟨false,5857664453841⟩,⟨false,5859172055650⟩⟩,
        ⟨⟨true,490556118568⟩,⟨true,490117376292⟩⟩,
        ⟨⟨false,45819711127⟩,⟨false,45884358658⟩⟩, ⟨⟨true,4524310955⟩,⟨true,4515676785⟩⟩,
        ⟨⟨false,459650659⟩,⟨false,460759590⟩⟩, ⟨⟨true,47980381⟩,⟨true,47840600⟩⟩,
        ⟨⟨false,5061536⟩,⟨false,5079182⟩⟩, ⟨⟨true,544685⟩,⟨true,542209⟩⟩,
        ⟨⟨false,58545⟩,⟨false,59167⟩⟩, ⟨⟨true,6663⟩,⟨true,6244⟩⟩,
        ⟨⟨false,549⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5880655634192⟩,⟨false,5882148167032⟩⟩,
        ⟨⟨true,492822055160⟩,⟨true,492383432143⟩⟩,
        ⟨⟨false,46050390211⟩,⟨false,46115154470⟩⟩, ⟨⟨true,4548346825⟩,⟨true,4539687488⟩⟩,
        ⟨⟨false,462191180⟩,⟨false,463304155⟩⟩, ⟨⟨true,48253187⟩,⟨true,48112834⟩⟩,
        ⟨⟨false,5091002⟩,⟨false,5108727⟩⟩, ⟨⟨true,547911⟩,⟨true,545430⟩⟩,
        ⟨⟨false,58900⟩,⟨false,59524⟩⟩, ⟨⟨true,6699⟩,⟨true,6282⟩⟩,
        ⟨⟨false,551⟩,⟨false,944⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5995348716534⟩,⟨false,5996848381819⟩⟩, [
        ⟨⟨false,5972354417513⟩,⟨false,5973869179125⟩⟩,
        ⟨⟨true,489875502912⟩,⟨true,489430887810⟩⟩,
        ⟨⟨false,45825881385⟩,⟨false,45890608059⟩⟩, ⟨⟨true,4524247869⟩,⟨true,4515612497⟩⟩,
        ⟨⟨false,459651330⟩,⟨false,460760325⟩⟩, ⟨⟨true,47980394⟩,⟨true,47840565⟩⟩,
        ⟨⟨false,5061520⟩,⟨false,5079214⟩⟩, ⟨⟨true,544702⟩,⟨true,542178⟩⟩,
        ⟨⟨false,58529⟩,⟨false,59199⟩⟩, ⟨⟨true,6680⟩,⟨true,6213⟩⟩,
        ⟨⟨false,533⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,5995348716534⟩,⟨false,5996848381819⟩⟩,
        ⟨⟨true,492141407522⟩,⟨true,491696911956⟩⟩,
        ⟨⟨false,46056560818⟩,⟨false,46121404224⟩⟩, ⟨⟨true,4548283736⟩,⟨true,4539623195⟩⟩,
        ⟨⟨false,462191851⟩,⟨false,463304890⟩⟩, ⟨⟨true,48253200⟩,⟨true,48112799⟩⟩,
        ⟨⟨false,5090986⟩,⟨false,5108759⟩⟩, ⟨⟨true,547928⟩,⟨true,545399⟩⟩,
        ⟨⟨false,58884⟩,⟨false,59556⟩⟩, ⟨⟨true,6716⟩,⟨true,6251⟩⟩,
        ⟨⟨false,535⟩,⟨false,976⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6073883705055⟩,⟨false,6075391550778⟩⟩, [
        ⟨⟨false,6050871290193⟩,⟨false,6052394309749⟩⟩,
        ⟨⟨true,488227482351⟩,⟨true,487778794640⟩⟩,
        ⟨⟨false,45861949606⟩,⟨false,45926838527⟩⟩, ⟨⟨true,4523428215⟩,⟨true,4514787169⟩⟩,
        ⟨⟨false,459670569⟩,⟨false,460779771⟩⟩, ⟨⟨true,47979952⟩,⟨true,47840072⟩⟩,
        ⟨⟨false,5061510⟩,⟨false,5079252⟩⟩, ⟨⟨true,544718⟩,⟨true,542146⟩⟩,
        ⟨⟨false,58513⟩,⟨false,59231⟩⟩, ⟨⟨true,6696⟩,⟨true,6181⟩⟩,
        ⟨⟨false,517⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6073883705055⟩,⟨false,6075391550778⟩⟩,
        ⟨⟨true,490492975140⟩,⟨true,490044408007⟩⟩,
        ⟨⟨false,46092638710⟩,⟨false,46157644363⟩⟩, ⟨⟨true,4547463847⟩,⟨true,4538797631⟩⟩,
        ⟨⟨false,462211094⟩,⟨false,463324340⟩⟩, ⟨⟨true,48252758⟩,⟨true,48112306⟩⟩,
        ⟨⟨false,5090976⟩,⟨false,5108797⟩⟩, ⟨⟨true,547944⟩,⟨true,545367⟩⟩,
        ⟨⟨false,58868⟩,⟨false,59588⟩⟩, ⟨⟨true,6732⟩,⟨true,6219⟩⟩,
        ⟨⟨false,519⟩,⟨false,1008⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6127215877518⟩,⟨false,6128731533709⟩⟩, [
        ⟨⟨false,6104168103626⟩,⟨false,6105699024172⟩⟩,
        ⟨⟨true,486302937363⟩,⟨true,485851387590⟩⟩,
        ⟨⟨false,45932454662⟩,⟨false,45997539109⟩⟩, ⟨⟨true,4520808825⟩,⟨true,4512157116⟩⟩,
        ⟨⟨false,459769173⟩,⟨false,460878961⟩⟩, ⟨⟨true,47976215⟩,⟨true,47836264⟩⟩,
        ⟨⟨false,5061631⟩,⟨false,5079421⟩⟩, ⟨⟨true,544734⟩,⟨true,542114⟩⟩,
        ⟨⟨false,58497⟩,⟨false,59263⟩⟩, ⟨⟨true,6712⟩,⟨true,6149⟩⟩,
        ⟨⟨false,501⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6127215877518⟩,⟨false,6128731533709⟩⟩,
        ⟨⟨true,488567116490⟩,⟨true,488115688959⟩⟩,
        ⟨⟨false,46163193233⟩,⟨false,46228394406⟩⟩, ⟨⟨true,4544842571⟩,⟨true,4536165688⟩⟩,
        ⟨⟨false,462309770⟩,⟨false,463423602⟩⟩, ⟨⟨true,48249016⟩,⟨true,48108493⟩⟩,
        ⟨⟨false,5091097⟩,⟨false,5108966⟩⟩, ⟨⟨true,547960⟩,⟨true,545335⟩⟩,
        ⟨⟨false,58852⟩,⟨false,59620⟩⟩, ⟨⟨true,6748⟩,⟨true,6187⟩⟩,
        ⟨⟨false,503⟩,⟨false,1040⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6163134154434⟩,⟨false,6164656600864⟩⟩, [
        ⟨⟨false,6140038724243⟩,⟨false,6141576518905⟩⟩,
        ⟨⟨true,484462938752⟩,⟨true,484009354498⟩⟩,
        ⟨⟨false,46027520955⟩,⟨false,46092800348⟩⟩, ⟨⟨true,4515861683⟩,⟨true,4507195428⟩⟩,
        ⟨⟨false,460028413⟩,⟨false,461139233⟩⟩, ⟨⟨true,47962559⟩,⟨true,47822495⟩⟩,
        ⟨⟨false,5062332⟩,⟨false,5080176⟩⟩, ⟨⟨true,544719⟩,⟨true,542051⟩⟩,
        ⟨⟨false,58481⟩,⟨false,59295⟩⟩, ⟨⟨true,6728⟩,⟨true,6117⟩⟩,
        ⟨⟨false,485⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6163134154434⟩,⟨false,6164656600864⟩⟩,
        ⟨⟨true,486724637999⟩,⟨true,486271177906⟩⟩,
        ⟨⟨false,46258389490⟩,⟨false,46323785616⟩⟩, ⟨⟨true,4539888569⟩,⟨true,4531197134⟩⟩,
        ⟨⟨false,462569370⟩,⟨false,463684242⟩⟩, ⟨⟨true,48235342⟩,⟨true,48094704⟩⟩,
        ⟨⟨false,5091800⟩,⟨false,5109722⟩⟩, ⟨⟨true,547945⟩,⟨true,545272⟩⟩,
        ⟨⟨false,58836⟩,⟨false,59652⟩⟩, ⟨⟨true,6764⟩,⟨true,6155⟩⟩,
        ⟨⟨false,487⟩,⟨false,1072⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6187124794905⟩,⟨false,6188652806085⟩⟩, [
        ⟨⟨false,6163975997156⟩,⟨false,6165519425387⟩⟩,
        ⟨⟨true,482870030441⟩,⟨true,482414987512⟩⟩,
        ⟨⟨false,46133978172⟩,⟨false,46199434356⟩⟩, ⟨⟨true,4508716026⟩,⟨true,4500032819⟩⟩,
        ⟨⟨false,460510090⟩,⟨false,461622422⟩⟩, ⟨⟨true,47929974⟩,⟨true,47789739⟩⟩,
        ⟨⟨false,5064525⟩,⟨false,5082426⟩⟩, ⟨⟨true,544592⟩,⟨true,541875⟩⟩,
        ⟨⟨false,58467⟩,⟨false,59329⟩⟩, ⟨⟨true,6744⟩,⟨true,6085⟩⟩,
        ⟨⟨false,469⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6187124794905⟩,⟨false,6188652806085⟩⟩,
        ⟨⟨true,485128147626⟩,⟨true,484673230679⟩⟩,
        ⟨⟨false,46365088182⟩,⟨false,46430661138⟩⟩, ⟨⟨true,4532726564⟩,⟨true,4524018163⟩⟩,
        ⟨⟨false,463052160⟩,⟨false,464168541⟩⟩, ⟨⟨true,48202681⟩,⟨true,48061871⟩⟩,
        ⟨⟨false,5093999⟩,⟨false,5111978⟩⟩, ⟨⟨true,547818⟩,⟨true,545096⟩⟩,
        ⟨⟨false,58822⟩,⟨false,59686⟩⟩, ⟨⟨true,6780⟩,⟨true,6123⟩⟩,
        ⟨⟨false,471⟩,⟨false,1104⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6203016420260⟩,⟨false,6204548804402⟩⟩, [
        ⟨⟨false,6179814252380⟩,⟨false,6181362105477⟩⟩,
        ⟨⟨true,481573543205⟩,⟨true,481117439979⟩⟩,
        ⟨⟨false,46240409370⟩,⟨false,46306017262⟩⟩, ⟨⟨true,4499953556⟩,⟨true,4491252658⟩⟩,
        ⟨⟨false,461233576⟩,⟨false,462347808⟩⟩, ⟨⟨true,47870087⟩,⟨true,47729617⟩⟩,
        ⟨⟨false,5069475⟩,⟨false,5087443⟩⟩, ⟨⟨true,544201⟩,⟨true,541434⟩⟩,
        ⟨⟨false,58478⟩,⟨false,59388⟩⟩, ⟨⟨true,6760⟩,⟨true,6053⟩⟩,
        ⟨⟨false,453⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6203016420260⟩,⟨false,6204548804402⟩⟩,
        ⟨⟨true,483827266385⟩,⟨true,483371290819⟩⟩,
        ⟨⟨false,46471882179⟩,⟨false,46537606930⟩⟩, ⟨⟨true,4523934053⟩,⟨true,4515207936⟩⟩,
        ⟨⟨false,463778139⟩,⟨false,464896424⟩⟩, ⟨⟨true,48142588⟩,⟨true,48001540⟩⟩,
        ⟨⟨false,5098967⟩,⟨false,5117013⟩⟩, ⟨⟨true,547425⟩,⟨true,544655⟩⟩,
        ⟨⟨false,58833⟩,⟨false,59745⟩⟩, ⟨⟨true,6796⟩,⟨true,6091⟩⟩,
        ⟨⟨false,455⟩,⟨false,1136⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6213456286161⟩,⟨false,6214991997541⟩⟩, [
        ⟨⟨false,6190204733449⟩,⟨false,6191755950300⟩⟩,
        ⟨⟨true,480563247635⟩,⟨true,480106359427⟩⟩,
        ⟨⟨false,46338844056⟩,⟨false,46404577481⟩⟩, ⟨⟨true,4490343126⟩,⟨true,4481625082⟩⟩,
        ⟨⟨false,462173803⟩,⟨false,463290191⟩⟩, ⟨⟨true,47777933⟩,⟨true,47637163⟩⟩,
        ⟨⟨false,5078506⟩,⟨false,5096551⟩⟩, ⟨⟨true,543332⟩,⟨true,540515⟩⟩,
        ⟨⟨false,58541⟩,⟨false,59500⟩⟩, ⟨⟨true,6776⟩,⟨true,6021⟩⟩,
        ⟨⟨false,437⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6213456286161⟩,⟨false,6214991997541⟩⟩,
        ⟨⟨true,482812149144⟩,⟨true,482355389823⟩⟩,
        ⟨⟨false,46570788583⟩,⟨false,46636639009⟩⟩, ⟨⟨true,4514277374⟩,⟨true,4505534077⟩⟩,
        ⟨⟨false,464722909⟩,⟨false,465843354⟩⟩, ⟨⟨true,48049985⟩,⟨true,47908638⟩⟩,
        ⟨⟨false,5108043⟩,⟨false,5126167⟩⟩, ⟨⟨true,546554⟩,⟨true,543732⟩⟩,
        ⟨⟨false,58897⟩,⟨false,59858⟩⟩, ⟨⟨true,6812⟩,⟨true,6059⟩⟩,
        ⟨⟨false,439⟩,⟨false,1168⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6220258051556⟩,⟨false,6221796228898⟩⟩, [
        ⟨⟨false,6196963359417⟩,⟨false,6198517066247⟩⟩,
        ⟨⟨true,479801757512⟩,⟨true,479344290589⟩⟩,
        ⟨⟨false,46424772693⟩,⟨false,46490607182⟩⟩, ⟨⟨true,4480631788⟩,⟨true,4471897991⟩⟩,
        ⟨⟨false,463273036⟩,⟨false,464391719⟩⟩, ⟨⟨true,47653335⟩,⟨true,47512211⟩⟩,
        ⟨⟨false,5092632⟩,⟨false,5110766⟩⟩, ⟨⟨true,541748⟩,⟨true,538875⟩⟩,
        ⟨⟨false,58702⟩,⟨false,59709⟩⟩, ⟨⟨true,6779⟩,⟨true,5976⟩⟩,
        ⟨⟨false,421⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6220258051556⟩,⟨false,6221796228898⟩⟩,
        ⟨⟨true,482045783441⟩,⟨true,481588446094⟩⟩,
        ⟨⟨false,46657269093⟩,⟨false,46723220766⟩⟩, ⟨⟨true,4504503472⟩,⟨true,4495744370⟩⟩,
        ⟨⟨false,465829245⟩,⟨false,466951993⟩⟩, ⟨⟨true,47924577⟩,⟨true,47782880⟩⟩,
        ⟨⟨false,5122260⟩,⟨false,5140472⟩⟩, ⟨⟨true,544957⟩,⟨true,542085⟩⟩,
        ⟨⟨false,59058⟩,⟨false,60068⟩⟩, ⟨⟨true,6815⟩,⟨true,6014⟩⟩,
        ⟨⟨false,423⟩,⟨false,1200⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5737704696951⟩,⟨false,5744639285670⟩⟩, [
        ⟨⟨false,5700848136549⟩,⟨false,5707790333519⟩⟩,
        ⟨⟨true,647578398156⟩,⟨true,646277048916⟩⟩,
        ⟨⟨false,73363799375⟩,⟨false,73570686122⟩⟩, ⟨⟨true,8369500502⟩,⟨true,8339170212⟩⟩,
        ⟨⟨false,949150504⟩,⟨false,953388433⟩⟩, ⟨⟨true,108744777⟩,⟨true,108171034⟩⟩,
        ⟨⟨false,12343601⟩,⟨false,12419592⟩⟩, ⟨⟨true,1420243⟩,⟨true,1410310⟩⟩,
        ⟨⟨false,161321⟩,⟨false,162630⟩⟩, ⟨⟨true,18661⟩,⟨true,18460⟩⟩,
        ⟨⟨false,2091⟩,⟨false,2166⟩⟩, ⟨⟨true,274⟩,⟨true,216⟩⟩], [
        ⟨⟨false,5737704696951⟩,⟨false,5744639285670⟩⟩,
        ⟨⟨true,651770422127⟩,⟨true,650466521765⟩⟩,
        ⟨⟨false,73840642142⟩,⟨false,74048213066⟩⟩, ⟨⟨true,8423968328⟩,⟨true,8393514605⟩⟩,
        ⟨⟨false,955351903⟩,⟨false,959609172⟩⟩, ⟨⟨true,109456144⟩,⟨true,108879584⟩⟩,
        ⟨⟨false,12424655⟩,⟨false,12501043⟩⟩, ⟨⟨true,1429578⟩,⟨true,1419595⟩⟩,
        ⟨⟨false,162383⟩,⟨false,163702⟩⟩, ⟨⟨true,18781⟩,⟨true,18582⟩⟩,
        ⟨⟨false,2107⟩,⟨false,2179⟩⟩, ⟨⟨true,275⟩,⟨true,219⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9336385552953⟩,⟨false,9347135147308⟩⟩, [
        ⟨⟨false,9281949512498⟩,⟨false,9292715008852⟩⟩,
        ⟨⟨true,1002053589102⟩,⟨true,1000066702883⟩⟩,
        ⟨⟨false,108378558492⟩,⟨false,108684236998⟩⟩,
        ⟨⟨true,11853973686⟩,⟨true,11810732598⟩⟩, ⟨⟨false,1293941142⟩,⟨false,1299775683⟩⟩,
        ⟨⟨true,143238240⟩,⟨true,142473865⟩⟩, ⟨⟨false,15762082⟩,⟨false,15860316⟩⟩,
        ⟨⟨true,1764039⟩,⟨true,1751528⟩⟩, ⟨⟨false,195420⟩,⟨false,197050⟩⟩,
        ⟨⟨true,22132⟩,⟨true,21852⟩⟩, ⟨⟨false,2409⟩,⟨false,2537⟩⟩, ⟨⟨true,335⟩,⟨true,225⟩⟩], [
        ⟨⟨false,9336385552953⟩,⟨false,9347135147308⟩⟩,
        ⟨⟨true,1007989296039⟩,⟨true,1005999119161⟩⟩,
        ⟨⟨false,109028509311⟩,⟨false,109335102912⟩⟩,
        ⟨⟨true,11925702858⟩,⟨true,11882299465⟩⟩, ⟨⟨false,1301858884⟩,⟨false,1307718251⟩⟩,
        ⟨⟨true,144121644⟩,⟨true,143353743⟩⟩, ⟨⟨false,15860265⟩,⟨false,15958985⟩⟩,
        ⟨⟨true,1775099⟩,⟨true,1762530⟩⟩, ⟨⟨false,196654⟩,⟨false,198296⟩⟩,
        ⟨⟨true,22273⟩,⟨true,21991⟩⟩, ⟨⟨false,2426⟩,⟨false,2552⟩⟩, ⟨⟨true,336⟩,⟨true,228⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11573036007043⟩,⟨false,11585824758130⟩⟩, [
        ⟨⟨false,11510663403996⟩,⟨false,11523474253137⟩⟩,
        ⟨⟨true,1189920268320⟩,⟨true,1187578947726⟩⟩,
        ⟨⟨false,124194278193⟩,⟨false,124545521525⟩⟩,
        ⟨⟨true,13196433363⟩,⟨true,13147989867⟩⟩, ⟨⟨false,1407282271⟩,⟨false,1413674313⟩⟩,
        ⟨⟨true,152924769⟩,⟨true,152102916⟩⟩, ⟨⟨false,16582001⟩,⟨false,16686038⟩⟩,
        ⟨⟨true,1834601⟩,⟨true,1821486⟩⟩, ⟨⟨false,201385⟩,⟨false,203112⟩⟩,
        ⟨⟨true,22675⟩,⟨true,22341⟩⟩, ⟨⟨false,2428⟩,⟨false,2606⟩⟩, ⟨⟨true,367⟩,⟨true,209⟩⟩], [
        ⟨⟨false,11573036007043⟩,⟨false,11585824758130⟩⟩,
        ⟨⟨true,1196527188626⟩,⟨true,1194182424341⟩⟩,
        ⟨⟨false,124901106105⟩,⟨false,125253335904⟩⟩,
        ⟨⟨true,13273005766⟩,⟨true,13224388854⟩⟩, ⟨⟨false,1415611486⟩,⟨false,1422029731⟩⟩,
        ⟨⟨true,153843449⟩,⟨true,153017908⟩⟩, ⟨⟨false,16683188⟩,⟨false,16787727⟩⟩,
        ⟨⟨true,1845921⟩,⟨true,1832748⟩⟩, ⟨⟨false,202642⟩,⟨false,204380⟩⟩,
        ⟨⟨true,22818⟩,⟨true,22482⟩⟩, ⟨⟨false,2445⟩,⟨false,2621⟩⟩, ⟨⟨true,368⟩,⟨true,212⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12950570692705⟩,⟨false,12964411007354⟩⟩, [
        ⟨⟨false,12884866462434⟩,⟨false,12898732759937⟩⟩,
        ⟨⟨true,1285454952675⟩,⟨true,1282933215935⟩⟩,
        ⟨⟨false,130835381920⟩,⟨false,131206827433⟩⟩,
        ⟨⟨true,13662603608⟩,⟨true,13612201967⟩⟩, ⟨⟨false,1439845541⟩,⟨false,1446414135⟩⟩,
        ⟨⟨true,155232112⟩,⟨true,154394981⟩⟩, ⟨⟨false,16743858⟩,⟨false,16849205⟩⟩,
        ⟨⟨true,1846194⟩,⟨true,1832936⟩⟩, ⟨⟨false,202176⟩,⟨false,203960⟩⟩,
        ⟨⟨true,22757⟩,⟨true,22374⟩⟩, ⟨⟨false,2412⟩,⟨false,2638⟩⟩, ⟨⟨true,399⟩,⟨true,193⟩⟩], [
        ⟨⟨false,12950570692705⟩,⟨false,12964411007354⟩⟩,
        ⟨⟨true,1292294757203⟩,⟨true,1289769574062⟩⟩,
        ⟨⟨false,131558545965⟩,⟨false,131930997789⟩⟩,
        ⟨⟨true,13740328706⟩,⟨true,13689750836⟩⟩, ⟨⟨false,1448255961⟩,⟨false,1454851064⟩⟩,
        ⟨⟨true,156156572⟩,⟨true,155315727⟩⟩, ⟨⟨false,16845453⟩,⟨false,16951307⟩⟩,
        ⟨⟨true,1857542⟩,⟨true,1844227⟩⟩, ⟨⟨false,203434⟩,⟨false,205230⟩⟩,
        ⟨⟨true,22901⟩,⟨true,22515⟩⟩, ⟨⟨false,2429⟩,⟨false,2653⟩⟩, ⟨⟨true,400⟩,⟨true,196⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13791300816936⟩,⟨false,13805658271234⟩⟩, [
        ⟨⟨false,13724335563179⟩,⟨false,13738721114300⟩⟩,
        ⟨⟨true,1331343686738⟩,⟨true,1328731364661⟩⟩,
        ⟨⟨false,133349139175⟩,⟨false,133729072585⟩⟩,
        ⟨⟨true,13802058496⟩,⟨true,13750988571⟩⟩, ⟨⟨false,1447551424⟩,⟨false,1454168553⟩⟩,
        ⟨⟨true,155665663⟩,⟨true,154825136⟩⟩, ⟨⟨false,16767980⟩,⟨false,16873587⟩⟩,
        ⟨⟨true,1847593⟩,⟨true,1834275⟩⟩, ⟨⟨false,202228⟩,⟨false,204062⟩⟩,
        ⟨⟨true,22789⟩,⟨true,22358⟩⟩, ⟨⟨false,2396⟩,⟨false,2670⟩⟩, ⟨⟨true,431⟩,⟨true,177⟩⟩], [
        ⟨⟨false,13791300816936⟩,⟨false,13805658271234⟩⟩,
        ⟨⟨true,1338253097471⟩,⟨true,1335637345032⟩⟩,
        ⟨⟨false,134076168894⟩,⟨false,134457113453⟩⟩,
        ⟨⟨true,13879999991⟩,⟨true,13828753237⟩⟩, ⟨⟨false,1455973955⟩,⟨false,1462617644⟩⟩,
        ⟨⟨true,156590813⟩,⟨true,155746565⟩⟩, ⟨⟨false,16869612⟩,⟨false,16975726⟩⟩,
        ⟨⟨true,1858943⟩,⟨true,1845567⟩⟩, ⟨⟨false,203486⟩,⟨false,205332⟩⟩,
        ⟨⟨true,22933⟩,⟨true,22499⟩⟩, ⟨⟨false,2413⟩,⟨false,2685⟩⟩, ⟨⟨true,432⟩,⟨true,180⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14299764938992⟩,⟨false,14314359808181⟩⟩, [
        ⟨⟨false,14232394447170⟩,⟨false,14247018403062⟩⟩,
        ⟨⟨true,1351526776689⟩,⟨true,1348869292136⟩⟩,
        ⟨⟨false,134156641548⟩,⟨false,134539870417⟩⟩,
        ⟨⟨true,13834991094⟩,⟨true,13783725211⟩⟩, ⟨⟨false,1448892256⟩,⟨false,1455520085⟩⟩,
        ⟨⟨true,155721677⟩,⟨true,154880563⟩⟩, ⟨⟨false,16770270⟩,⟨false,16875948⟩⟩,
        ⟨⟨true,1847715⟩,⟨true,1834349⟩⟩, ⟨⟨false,202212⟩,⟨false,204094⟩⟩,
        ⟨⟨true,22821⟩,⟨true,22342⟩⟩, ⟨⟨false,2380⟩,⟨false,2702⟩⟩, ⟨⟨true,463⟩,⟨true,161⟩⟩], [
        ⟨⟨false,14299764938992⟩,⟨false,14314359808181⟩⟩,
        ⟨⟨true,1358452607468⟩,⟨true,1355791700908⟩⟩,
        ⟨⟨false,134884344143⟩,⟨false,135268585165⟩⟩,
        ⟨⟨true,13912960513⟩,⟨true,13861517696⟩⟩, ⟨⟨false,1457315947⟩,⟨false,1463970344⟩⟩,
        ⟨⟨true,156646878⟩,⟨true,155802041⟩⟩, ⟨⟨false,16871905⟩,⟨false,16978090⟩⟩,
        ⟨⟨true,1859065⟩,⟨true,1845641⟩⟩, ⟨⟨false,203470⟩,⟨false,205364⟩⟩,
        ⟨⟨true,22965⟩,⟨true,22483⟩⟩, ⟨⟨false,2397⟩,⟨false,2717⟩⟩, ⟨⟨true,464⟩,⟨true,164⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14604493847878⟩,⟨false,14619185870590⟩⟩, [
        ⟨⟨false,14537027644567⟩,⟨false,14551749124379⟩⟩,
        ⟨⟨true,1359053090252⟩,⟨true,1356372980103⟩⟩,
        ⟨⟨false,134347106480⟩,⟨false,134731444270⟩⟩,
        ⟨⟨true,13839999166⟩,⟨true,13788689838⟩⟩, ⟨⟨false,1449024645⟩,⟨false,1455654068⟩⟩,
        ⟨⟨true,155725346⟩,⟨true,154884145⟩⟩, ⟨⟨false,16770346⟩,⟨false,16876073⟩⟩,
        ⟨⟨true,1847747⟩,⟨true,1834333⟩⟩, ⟨⟨false,202196⟩,⟨false,204126⟩⟩,
        ⟨⟨true,22853⟩,⟨true,22326⟩⟩, ⟨⟨false,2364⟩,⟨false,2734⟩⟩, ⟨⟨true,495⟩,⟨true,145⟩⟩], [
        ⟨⟨false,14604493847878⟩,⟨false,14619185870590⟩⟩,
        ⟨⟨true,1365981413645⟩,⟨true,1363297883483⟩⟩,
        ⟨⟨false,135074875597⟩,⟨false,135460225704⟩⟩,
        ⟨⟨true,13917970402⟩,⟨true,13866484133⟩⟩, ⟨⟨false,1457448388⟩,⟨false,1464104376⟩⟩,
        ⟨⟨true,156650550⟩,⟨true,155805624⟩⟩, ⟨⟨false,16871981⟩,⟨false,16978215⟩⟩,
        ⟨⟨true,1859097⟩,⟨true,1845625⟩⟩, ⟨⟨false,203454⟩,⟨false,205396⟩⟩,
        ⟨⟨true,22997⟩,⟨true,22467⟩⟩, ⟨⟨false,2381⟩,⟨false,2749⟩⟩, ⟨⟨true,496⟩,⟨true,148⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14785468035461⟩,⟨false,14800190966700⟩⟩, [
        ⟨⟨false,14717991802238⟩,⟨false,14732744266852⟩⟩,
        ⟨⟨true,1360791296020⟩,⟨true,1358099590434⟩⟩,
        ⟨⟨false,134366964214⟩,⟨false,134751551991⟩⟩,
        ⟨⟨true,13840255166⟩,⟨true,13788941120⟩⟩, ⟨⟨false,1449027987⟩,⟨false,1455657531⟩⟩,
        ⟨⟨true,155725421⟩,⟨true,154884171⟩⟩, ⟨⟨false,16770330⟩,⟨false,16876105⟩⟩,
        ⟨⟨true,1847779⟩,⟨true,1834317⟩⟩, ⟨⟨false,202180⟩,⟨false,204158⟩⟩,
        ⟨⟨true,22885⟩,⟨true,22310⟩⟩, ⟨⟨false,2348⟩,⟨false,2766⟩⟩, ⟨⟨true,527⟩,⟨true,129⟩⟩], [
        ⟨⟨false,14785468035461⟩,⟨false,14800190966700⟩⟩,
        ⟨⟨true,1367719746217⟩,⟨true,1365024620655⟩⟩,
        ⟨⟨false,135094735027⟩,⟨false,135480335130⟩⟩,
        ⟨⟨true,13918226425⟩,⟨true,13866735435⟩⟩, ⟨⟨false,1457451730⟩,⟨false,1464107839⟩⟩,
        ⟨⟨true,156650625⟩,⟨true,155805650⟩⟩, ⟨⟨false,16871965⟩,⟨false,16978247⟩⟩,
        ⟨⟨true,1859129⟩,⟨true,1845609⟩⟩, ⟨⟨false,203438⟩,⟨false,205428⟩⟩,
        ⟨⟨true,23029⟩,⟨true,22451⟩⟩, ⟨⟨false,2365⟩,⟨false,2781⟩⟩, ⟨⟨true,528⟩,⟨true,132⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14891965474158⟩,⟨false,14906705593779⟩⟩, [
        ⟨⟨false,14824486541519⟩,⟨false,14839256224828⟩⟩,
        ⟨⟨true,1360197609326⟩,⟨true,1357499289981⟩⟩,
        ⟨⟨false,134372291519⟩,⟨false,134756961473⟩⟩,
        ⟨⟨true,13840201349⟩,⟨true,13788886098⟩⟩, ⟨⟨false,1449028552⟩,⟨false,1455658157⟩⟩,
        ⟨⟨true,155725434⟩,⟨true,154884136⟩⟩, ⟨⟨false,16770314⟩,⟨false,16876137⟩⟩,
        ⟨⟨true,1847796⟩,⟨true,1834286⟩⟩, ⟨⟨false,202164⟩,⟨false,204190⟩⟩,
        ⟨⟨true,22902⟩,⟨true,22279⟩⟩, ⟨⟨false,2332⟩,⟨false,2798⟩⟩, ⟨⟨true,544⟩,⟨true,98⟩⟩], [
        ⟨⟨false,14891965474158⟩,⟨false,14906705593779⟩⟩,
        ⟨⟨true,1367126032181⟩,⟨true,1364424293124⟩⟩,
        ⟨⟨false,135100062625⟩,⟨false,135485744912⟩⟩,
        ⟨⟨true,13918172606⟩,⟨true,13866680409⟩⟩, ⟨⟨false,1457452295⟩,⟨false,1464108465⟩⟩,
        ⟨⟨true,156650638⟩,⟨true,155805615⟩⟩, ⟨⟨false,16871949⟩,⟨false,16978279⟩⟩,
        ⟨⟨true,1859146⟩,⟨true,1845578⟩⟩, ⟨⟨false,203422⟩,⟨false,205460⟩⟩,
        ⟨⟨true,23046⟩,⟨true,22420⟩⟩, ⟨⟨false,2349⟩,⟨false,2813⟩⟩, ⟨⟨true,545⟩,⟨true,101⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14954063074546⟩,⟨false,14968823078054⟩⟩, [
        ⟨⟨false,14886569986221⟩,⟨false,14901359630308⟩⟩,
        ⟨⟨true,1358904008208⟩,⟨true,1356201391394⟩⟩,
        ⟨⟨false,134400438330⟩,⟨false,134785276157⟩⟩,
        ⟨⟨true,13839564330⟩,⟨true,13788243452⟩⟩, ⟨⟨false,1449043460⟩,⟨false,1455673276⟩⟩,
        ⟨⟨true,155725097⟩,⟨true,154883747⟩⟩, ⟨⟨false,16770301⟩,⟨false,16876172⟩⟩,
        ⟨⟨true,1847812⟩,⟨true,1834254⟩⟩, ⟨⟨false,202148⟩,⟨false,204222⟩⟩,
        ⟨⟨true,22918⟩,⟨true,22247⟩⟩, ⟨⟨false,2316⟩,⟨false,2830⟩⟩, ⟨⟨true,560⟩,⟨true,66⟩⟩], [
        ⟨⟨false,14954063074546⟩,⟨false,14968823078054⟩⟩,
        ⟨⟨true,1365832110653⟩,⟨true,1363126075028⟩⟩,
        ⟨⟨false,135128216945⟩,⟨false,135514067103⟩⟩,
        ⟨⟨true,13917535406⟩,⟨true,13866037582⟩⟩, ⟨⟨false,1457467209⟩,⟨false,1464123587⟩⟩,
        ⟨⟨true,156650301⟩,⟨true,155805226⟩⟩, ⟨⟨false,16871936⟩,⟨false,16978314⟩⟩,
        ⟨⟨true,1859162⟩,⟨true,1845546⟩⟩, ⟨⟨false,203406⟩,⟨false,205492⟩⟩,
        ⟨⟨true,23062⟩,⟨true,22388⟩⟩, ⟨⟨false,2333⟩,⟨false,2845⟩⟩, ⟨⟨true,561⟩,⟨true,69⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14989943626499⟩,⟨false,15004720983685⟩⟩, [
        ⟨⟨false,14922426625598⟩,⟨false,14937233700532⟩⟩,
        ⟨⟨true,1357606633947⟩,⟨true,1354901106557⟩⟩,
        ⟨⟨false,134448073314⟩,⟨false,134833103571⟩⟩,
        ⟨⟨true,13837789919⟩,⟨true,13786458869⟩⟩, ⟨⟨false,1449110457⟩,⟨false,1455740814⟩⟩,
        ⟨⟨true,155722556⟩,⟨true,154881134⟩⟩, ⟨⟨false,16770377⟩,⟨false,16876296⟩⟩,
        ⟨⟨true,1847828⟩,⟨true,1834222⟩⟩, ⟨⟨false,202132⟩,⟨false,204254⟩⟩,
        ⟨⟨true,22934⟩,⟨true,22215⟩⟩, ⟨⟨false,2300⟩,⟨false,2862⟩⟩, ⟨⟨true,576⟩,⟨true,34⟩⟩], [
        ⟨⟨false,14989943626499⟩,⟨false,15004720983685⟩⟩,
        ⟨⟨true,1364533845721⟩,⟨true,1361824900725⟩⟩,
        ⟨⟨false,135175885574⟩,⟨false,135561928166⟩⟩,
        ⟨⟨true,13915759709⟩,⟨true,13864251710⟩⟩, ⟨⟨false,1457534260⟩,⟨false,1464191176⟩⟩,
        ⟨⟨true,156647758⟩,⟨true,155802613⟩⟩, ⟨⟨false,16872012⟩,⟨false,16978438⟩⟩,
        ⟨⟨true,1859178⟩,⟨true,1845514⟩⟩, ⟨⟨false,203390⟩,⟨false,205524⟩⟩,
        ⟨⟨true,23078⟩,⟨true,22356⟩⟩, ⟨⟨false,2317⟩,⟨false,2877⟩⟩, ⟨⟨true,577⟩,⟨true,37⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15010487959808⟩,⟨false,15025278706605⟩⟩, [
        ⟨⟨false,14942943340532⟩,⟨false,14957763864420⟩⟩,
        ⟨⟨true,1356547737561⟩,⟨true,1353840193498⟩⟩,
        ⟨⟨false,134503122306⟩,⟨false,134888333184⟩⟩,
        ⟨⟨true,13834907090⟩,⟨true,13783562768⟩⟩, ⟨⟨false,1449262499⟩,⟨false,1455893787⟩⟩,
        ⟨⟨true,155714501⟩,⟨true,154872975⟩⟩, ⟨⟨false,16770786⟩,⟨false,16876756⟩⟩,
        ⟨⟨true,1847829⟩,⟨true,1834175⟩⟩, ⟨⟨false,202116⟩,⟨false,204286⟩⟩,
        ⟨⟨true,22950⟩,⟨true,22183⟩⟩, ⟨⟨false,2284⟩,⟨false,2894⟩⟩, ⟨⟨true,592⟩,⟨true,2⟩⟩], [
        ⟨⟨false,15010487959808⟩,⟨false,15025278706605⟩⟩,
        ⟨⟨true,1363473503055⟩,⟨true,1360762542461⟩⟩,
        ⟨⟨false,135231010854⟩,⟨false,135617234108⟩⟩,
        ⟨⟨true,13912872828⟩,⟨true,13861351549⟩⟩, ⟨⟨false,1457686520⟩,⟨false,1464344364⟩⟩,
        ⟨⟨true,156639694⟩,⟨true,155794443⟩⟩, ⟨⟨false,16872422⟩,⟨false,16978898⟩⟩,
        ⟨⟨true,1859179⟩,⟨true,1845467⟩⟩, ⟨⟨false,203374⟩,⟨false,205556⟩⟩,
        ⟨⟨true,23094⟩,⟨true,22324⟩⟩, ⟨⟨false,2301⟩,⟨false,2909⟩⟩, ⟨⟨true,593⟩,⟨true,5⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15022144606357⟩,⟨false,15036944963825⟩⟩, [
        ⟨⟨false,14954573585813⟩,⟨false,14969403759026⟩⟩,
        ⟨⟨true,1355767090828⟩,⟨true,1353058116572⟩⟩,
        ⟨⟨false,134555748296⟩,⟨false,134941113467⟩⟩,
        ⟨⟨true,13831343841⟩,⟨true,13779985133⟩⟩, ⟨⟨false,1449504806⟩,⟨false,1456137362⟩⟩,
        ⟨⟨true,155697973⟩,⟨true,154856300⟩⟩, ⟨⟨false,16771898⟩,⟨false,16877923⟩⟩,
        ⟨⟨true,1847774⟩,⟨true,1834072⟩⟩, ⟨⟨false,202100⟩,⟨false,204318⟩⟩,
        ⟨⟨true,22966⟩,⟨true,22151⟩⟩, ⟨⟨false,2268⟩,⟨false,2926⟩⟩, ⟨⟨true,608⟩,⟨false,30⟩⟩], [
        ⟨⟨false,15022144606357⟩,⟨false,15036944963825⟩⟩,
        ⟨⟨true,1362691068671⟩,⟨true,1359978678595⟩⟩,
        ⟨⟨false,135283758411⟩,⟨false,135670136053⟩⟩,
        ⟨⟨true,13909301277⟩,⟨true,13857765595⟩⟩, ⟨⟨false,1457929397⟩,⟨false,1464588508⟩⟩,
        ⟨⟨true,156623129⟩,⟨true,155777729⟩⟩, ⟨⟨false,16873536⟩,⟨false,16980067⟩⟩,
        ⟨⟨true,1859124⟩,⟨true,1845364⟩⟩, ⟨⟨false,203358⟩,⟨false,205588⟩⟩,
        ⟨⟨true,23110⟩,⟨true,22292⟩⟩, ⟨⟨false,2285⟩,⟨false,2941⟩⟩, ⟨⟨true,609⟩,⟨false,27⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15028698567173⟩,⟨false,15043505490835⟩⟩, [
        ⟨⟨false,14961105058133⟩,⟨false,14975941819115⟩⟩,
        ⟨⟨true,1355226845936⟩,⟨true,1352516862322⟩⟩,
        ⟨⟨false,134600563546⟩,⟨false,134986053040⟩⟩,
        ⟨⟨true,13827615484⟩,⟨true,13776242851⟩⟩, ⟨⟨false,1449815883⟩,⟨false,1456449915⟩⟩,
        ⟨⟨true,155671964⟩,⟨true,154830100⟩⟩, ⟨⟨false,16774059⟩,⟨false,16880146⟩⟩,
        ⟨⟨true,1847614⟩,⟨true,1833863⟩⟩, ⟨⟨false,202091⟩,⟨false,204357⟩⟩,
        ⟨⟨true,22982⟩,⟨true,22119⟩⟩, ⟨⟨false,2252⟩,⟨false,2958⟩⟩, ⟨⟨true,624⟩,⟨false,62⟩⟩], [
        ⟨⟨false,15028698567173⟩,⟨false,15043505490835⟩⟩,
        ⟨⟨true,1362148952799⟩,⟨true,1359435553475⟩⟩,
        ⟨⟨false,135328729767⟩,⟨false,135715231878⟩⟩,
        ⟨⟨true,13905559857⟩,⟨true,13854010225⟩⟩, ⟨⟨false,1458241568⟩,⟨false,1464902159⟩⟩,
        ⟨⟨true,156597028⟩,⟨true,155751437⟩⟩, ⟨⟨false,16875705⟩,⟨false,16982297⟩⟩,
        ⟨⟨true,1858963⟩,⟨true,1845155⟩⟩, ⟨⟨false,203349⟩,⟨false,205627⟩⟩,
        ⟨⟨true,23126⟩,⟨true,22260⟩⟩, ⟨⟨false,2269⟩,⟨false,2973⟩⟩, ⟨⟨true,625⟩,⟨false,59⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15032350162888⟩,⟨false,15047161409691⟩⟩, [
        ⟨⟨false,14964738957031⟩,⟨false,14979580050998⟩⟩,
        ⟨⟨true,1354869317989⟩,⟨true,1352158634682⟩⟩,
        ⟨⟨false,134635812571⟩,⟨false,135021398608⟩⟩,
        ⟨⟨true,13824133104⟩,⟨true,13772747975⟩⟩, ⟨⟨false,1450160630⟩,⟨false,1456796212⟩⟩,
        ⟨⟨true,155637785⟩,⟨true,154795692⟩⟩, ⟨⟨false,16777436⟩,⟨false,16883591⟩⟩,
        ⟨⟨true,1847299⟩,⟨true,1833499⟩⟩, ⟨⟨false,202100⟩,⟨false,204414⟩⟩,
        ⟨⟨true,22998⟩,⟨true,22087⟩⟩, ⟨⟨false,2236⟩,⟨false,2990⟩⟩, ⟨⟨true,640⟩,⟨false,94⟩⟩], [
        ⟨⟨false,15032350162888⟩,⟨false,15047161409691⟩⟩,
        ⟨⟨true,1361789676455⟩,⟨true,1359075577021⟩⟩,
        ⟨⟨false,135364151884⟩,⟨false,135750750725⟩⟩,
        ⟨⟨true,13902060305⟩,⟨true,13850498144⟩⟩, ⟨⟨false,1458588021⟩,⟨false,1465250169⟩⟩,
        ⟨⟨true,156562679⟩,⟨true,155716861⟩⟩, ⟨⟨false,16879099⟩,⟨false,16985759⟩⟩,
        ⟨⟨true,1858647⟩,⟨true,1844789⟩⟩, ⟨⟨false,203358⟩,⟨false,205684⟩⟩,
        ⟨⟨true,23142⟩,⟨true,22228⟩⟩, ⟨⟨false,2253⟩,⟨false,3005⟩⟩, ⟨⟨true,641⟩,⟨false,91⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15034366254069⟩,⟨false,15049180264128⟩⟩, [
        ⟨⟨false,14966741918119⟩,⟨false,14981585778092⟩⟩,
        ⟨⟨true,1354640700823⟩,⟨true,1351929542547⟩⟩,
        ⟨⟨false,134661947444⟩,⟨false,135047606330⟩⟩,
        ⟨⟨true,13821140813⟩,⟨true,13769745098⟩⟩, ⟨⟨false,1450503750⟩,⟨false,1457140842⟩⟩,
        ⟨⟨true,155598396⟩,⟨true,154756060⟩⟩, ⟨⟨false,16781946⟩,⟨false,16888175⟩⟩,
        ⟨⟨true,1846800⟩,⟨true,1832949⟩⟩, ⟨⟨false,202137⟩,⟨false,204499⟩⟩,
        ⟨⟨true,23014⟩,⟨true,22055⟩⟩, ⟨⟨false,2220⟩,⟨false,3022⟩⟩, ⟨⟨true,656⟩,⟨false,126⟩⟩], [
        ⟨⟨false,15034366254069⟩,⟨false,15049180264128⟩⟩,
        ⟨⟨true,1361559555928⟩,⟨true,1358844980769⟩⟩,
        ⟨⟨false,135390459162⟩,⟨false,135777131062⟩⟩,
        ⟨⟨true,13899048215⟩,⟨true,13847475426⟩⟩, ⟨⟨false,1458933416⟩,⟨false,1465597080⟩⟩,
        ⟨⟨true,156523029⟩,⟨true,155676964⟩⟩, ⟨⟨false,16883640⟩,⟨false,16990373⟩⟩,
        ⟨⟨true,1858145⟩,⟨true,1844237⟩⟩, ⟨⟨false,203395⟩,⟨false,205769⟩⟩,
        ⟨⟨true,23158⟩,⟨true,22196⟩⟩, ⟨⟨false,2237⟩,⟨false,3037⟩⟩, ⟨⟨true,657⟩,⟨false,123⟩⟩,
        ⟨⟨true,239⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,912987333778⟩,⟨true,903170265673⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,912987333778⟩,⟨true,903170265673⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z9B1
