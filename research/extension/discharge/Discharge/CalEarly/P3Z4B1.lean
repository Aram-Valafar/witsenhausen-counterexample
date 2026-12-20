import Discharge.CalEarly.P3Z4D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z4B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z4D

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

private def midA : Iv := ⟨⟨false,22352977432560⟩,⟨false,22355017579820⟩⟩
private def halfA : Iv := ⟨⟨false,4004829857973⟩,⟨false,4004893339534⟩⟩
private def midB : Iv := ⟨⟨false,30564931259474⟩,⟨false,30565983073885⟩⟩
private def halfB : Iv := ⟨⟨false,4206072154531⟩,⟨false,4207123968942⟩⟩
private def midDiff : Iv := ⟨⟨true,8211953826918⟩,⟨true,8210965494064⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132154632113⟩,⟨true,4132102493674⟩⟩,
    ⟨⟨false,131898716764⟩,⟨false,131899648864⟩⟩, ⟨⟨false,1164961695⟩,⟨false,1165052668⟩⟩,
    ⟨⟨true,13632410⟩,⟨true,13632272⟩⟩, ⟨⟨true,1033783⟩,⟨true,1033689⟩⟩,
    ⟨⟨false,11011⟩,⟨false,11016⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132098450706⟩,⟨false,4132158711176⟩⟩,
    ⟨⟨false,133943631009⟩,⟨false,133979674836⟩⟩, ⟨⟨false,1495479612⟩,⟨false,1496155241⟩⟩,
    ⟨⟨true,13184240⟩,⟨true,13171136⟩⟩, ⟨⟨true,1382725⟩,⟨true,1381411⟩⟩,
    ⟨⟨false,6557⟩,⟨false,6583⟩⟩, ⟨⟨false,2195⟩,⟨false,2203⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1755285608014⟩,⟨false,1755859714745⟩⟩, [
        ⟨⟨false,1744282643266⟩,⟨false,1744861916727⟩⟩,
        ⟨⟨true,195545821507⟩,⟨true,195391516119⟩⟩,
        ⟨⟨false,21917533619⟩,⟨false,21945096002⟩⟩, ⟨⟨true,2466170149⟩,⟨true,2461897081⟩⟩,
        ⟨⟨false,276907363⟩,⟨false,277523290⟩⟩, ⟨⟨true,31272324⟩,⟨true,31187364⟩⟩,
        ⟨⟨false,3517169⟩,⟨false,3528574⟩⟩, ⟨⟨true,398677⟩,⟨true,397152⟩⟩,
        ⟨⟨false,44890⟩,⟨false,45116⟩⟩, ⟨⟨true,5132⟩,⟨true,5060⟩⟩,
        ⟨⟨false,552⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1755285608014⟩,⟨false,1755859714745⟩⟩,
        ⟨⟨true,196781755447⟩,⟨true,196627439079⟩⟩,
        ⟨⟨false,22056547933⟩,⟨false,22084179472⟩⟩, ⟨⟨true,2481842707⟩,⟨true,2477554039⟩⟩,
        ⟨⟨false,278673106⟩,⟨false,279291689⟩⟩, ⟨⟨true,31472124⟩,⟨true,31386757⟩⟩,
        ⟨⟨false,3539714⟩,⟨false,3551178⟩⟩, ⟨⟨true,401239⟩,⟨true,399705⟩⟩,
        ⟨⟨false,45177⟩,⟨false,45404⟩⟩, ⟨⟨true,5165⟩,⟨true,5092⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3040137147544⟩,⟨false,3041082744696⟩⟩, [
        ⟨⟨false,3023023434733⟩,⟨false,3023977984706⟩⟩,
        ⟨⟨true,320334535617⟩,⟨true,320078147815⟩⟩,
        ⟨⟨false,34097680697⟩,⟨false,34141775064⟩⟩, ⟨⟨true,3660435029⟩,⟨true,3653886029⟩⟩,
        ⟨⟨false,393768238⟩,⟨false,394673425⟩⟩, ⟨⟨true,42784493⟩,⟨true,42664446⟩⟩,
        ⟨⟨false,4646293⟩,⟨false,4661851⟩⟩, ⟨⟨true,510443⟩,⟨true,508413⟩⟩,
        ⟨⟨false,55853⟩,⟨false,56174⟩⟩, ⟨⟨true,6247⟩,⟨true,6124⟩⟩,
        ⟨⟨false,634⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3040137147544⟩,⟨false,3041082744696⟩⟩,
        ⟨⟨true,322168451998⟩,⟨true,321912093108⟩⟩,
        ⟨⟨false,34295324715⟩,⟨false,34339517523⟩⟩, ⟨⟨true,3681871964⟩,⟨true,3675301152⟩⟩,
        ⟨⟨false,396100485⟩,⟨false,397009277⟩⟩, ⟨⟨true,43040252⟩,⟨true,42919669⟩⟩,
        ⟨⟨false,4674350⟩,⟨false,4689981⟩⟩, ⟨⟨true,513553⟩,⟨true,511510⟩⟩,
        ⟨⟨false,56194⟩,⟨false,56517⟩⟩, ⟨⟨true,6285⟩,⟨true,6159⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3972874620062⟩,⟨false,3974054553964⟩⟩, [
        ⟨⟨false,3952547292025⟩,⟨false,3953738777757⟩⟩,
        ⟨⟨true,397484605793⟩,⟨true,397160993003⟩⟩,
        ⟨⟨false,40506295813⟩,⟨false,40560050867⟩⟩, ⟨⟨true,4195741496⟩,⟨true,4188038123⟩⟩,
        ⟨⟨false,438399774⟩,⟨false,439431449⟩⟩, ⟨⟨true,46535985⟩,⟨true,46402735⟩⟩,
        ⟨⟨false,4960139⟩,⟨false,4977059⟩⟩, ⟨⟨true,537003⟩,⟨true,534809⟩⟩,
        ⟨⟨false,58059⟩,⟨false,58438⟩⟩, ⟨⟨true,6461⟩,⟨true,6287⟩⟩,
        ⟨⟨false,625⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3972874620062⟩,⟨false,3974054553964⟩⟩,
        ⟨⟨true,399586334840⟩,⟨true,399262791990⟩⟩,
        ⟨⟨false,40726320744⟩,⟨false,40780185879⟩⟩, ⟨⟨true,4219055323⟩,⟨true,4211327869⟩⟩,
        ⟨⟨false,440889417⟩,⟨false,441924994⟩⟩, ⟨⟨true,46805028⟩,⟨true,46671203⟩⟩,
        ⟨⟨false,4989315⟩,⟨false,5006308⟩⟩, ⟨⟨true,540209⟩,⟨true,538003⟩⟩,
        ⟨⟨false,58407⟩,⟨false,58788⟩⟩, ⟨⟨true,6500⟩,⟨true,6322⟩⟩,
        ⟨⟨false,631⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4644407401627⟩,⟨false,4645730631571⟩⟩, [
        ⟨⟨false,4622508411670⟩,⟨false,4623844863283⟩⟩,
        ⟨⟨true,443272547914⟩,⟨true,442904737876⟩⟩,
        ⟨⟨false,43641487266⟩,⟨false,43700703703⟩⟩, ⟨⟨true,4411973186⟩,⟨true,4403721110⟩⟩,
        ⟨⟨false,453291657⟩,⟨false,454373585⟩⟩, ⟨⟨true,47572233⟩,⟨true,47434583⟩⟩,
        ⟨⟨false,5031867⟩,⟨false,5049185⟩⟩, ⟨⟨true,542059⟩,⟨true,539792⟩⟩,
        ⟨⟨false,58385⟩,⟨false,58814⟩⟩, ⟨⟨true,6510⟩,⟨true,6287⟩⟩,
        ⟨⟨false,609⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4644407401627⟩,⟨false,4645730631571⟩⟩,
        ⟨⟨true,445482371084⟩,⟨true,445114658667⟩⟩,
        ⟨⟨false,43868977545⟩,⟨false,43928308360⟩⟩, ⟨⟨true,4435805034⟩,⟨true,4427528136⟩⟩,
        ⟨⟨false,455817270⟩,⟨false,456903179⟩⟩, ⟨⟨true,47843792⟩,⟨true,47705560⟩⟩,
        ⟨⟨false,5061219⟩,⟨false,5078614⟩⟩, ⟨⟨true,545279⟩,⟨true,542997⟩⟩,
        ⟨⟨false,58734⟩,⟨false,59164⟩⟩, ⟨⟨true,6549⟩,⟨true,6322⟩⟩,
        ⟨⟨false,615⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5123893840038⟩,⟨false,5125301260215⟩⟩, [
        ⟨⟨false,5101302051445⟩,⟨false,5102723684121⟩⟩,
        ⟨⟨true,468946123945⟩,⟨true,468549233770⟩⟩,
        ⟨⟨false,45023597477⟩,⟨false,45085757771⟩⟩, ⟨⟨true,4487151258⟩,⟨true,4478661878⟩⟩,
        ⟨⟨false,457378875⟩,⟨false,458478176⟩⟩, ⟨⟨true,47797617⟩,⟨true,47658735⟩⟩,
        ⟨⟨false,5044209⟩,⟨false,5061643⟩⟩, ⟨⟨true,542773⟩,⟨true,540454⟩⟩,
        ⟨⟨false,58399⟩,⟨false,58876⟩⟩, ⟨⟨true,6542⟩,⟨true,6271⟩⟩,
        ⟨⟨false,593⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5123893840038⟩,⟨false,5125301260215⟩⟩,
        ⟨⟨true,471193497707⟩,⟨true,470796719537⟩⟩,
        ⟨⟨false,45253136536⟩,⟨false,45315412646⟩⟩, ⟨⟨true,4511095674⟩,⟨true,4502581274⟩⟩,
        ⟨⟨false,459910682⟩,⟨false,461013985⟩⟩, ⟨⟨true,48069520⟩,⟨true,47930058⟩⟩,
        ⟨⟨false,5073581⟩,⟨false,5091092⟩⟩, ⟨⟨true,545994⟩,⟨true,543659⟩⟩,
        ⟨⟨false,58748⟩,⟨false,59226⟩⟩, ⟨⟨true,6581⟩,⟨true,6306⟩⟩,
        ⟨⟨false,599⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5463430564632⟩,⟨false,5464884782621⟩⟩, [
        ⟨⟨false,5440579925573⟩,⟨false,5442048882216⟩⟩,
        ⟨⟨true,482120816625⟩,⟨true,481704715507⟩⟩,
        ⟨⟨false,45539830825⟩,⟨false,45603461851⟩⟩, ⟨⟨true,4507728537⟩,⟨true,4499150920⟩⟩,
        ⟨⟨false,458200791⟩,⟨false,459304916⟩⟩, ⟨⟨true,47831180⟩,⟨true,47692019⟩⟩,
        ⟨⟨false,5045546⟩,⟨false,5063040⟩⟩, ⟨⟨true,542853⟩,⟨true,540485⟩⟩,
        ⟨⟨false,58383⟩,⟨false,58908⟩⟩, ⟨⟨true,6574⟩,⟨true,6255⟩⟩,
        ⟨⟨false,577⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5463430564632⟩,⟨false,5464884782621⟩⟩,
        ⟨⟨true,484378458348⟩,⟨true,483962474801⟩⟩,
        ⟨⟨false,45769782007⟩,⟨false,45833529270⟩⟩, ⟨⟨true,4531689696⟩,⟨true,4523087014⟩⟩,
        ⟨⟨false,460733279⟩,⟨false,461841411⟩⟩, ⟨⟨true,48103112⟩,⟨true,47963369⟩⟩,
        ⟨⟨false,5074921⟩,⟨false,5092490⟩⟩, ⟨⟨true,546074⟩,⟨true,543690⟩⟩,
        ⟨⟨false,58732⟩,⟨false,59258⟩⟩, ⟨⟨true,6613⟩,⟨true,6290⟩⟩,
        ⟨⟨false,583⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5701881207150⟩,⟨false,5703359298620⟩⟩, [
        ⟨⟨false,5678959905199⟩,⟨false,5680452964452⟩⟩,
        ⟨⟨true,487836024082⟩,⟨true,487407137230⟩⟩,
        ⟨⟨false,45680586812⟩,⟨false,45744852527⟩⟩, ⟨⟨true,4511325813⟩,⟨true,4502723517⟩⟩,
        ⟨⟨false,458293667⟩,⟨false,459398702⟩⟩, ⟨⟨true,47833696⟩,⟨true,47694464⟩⟩,
        ⟨⟨false,5045588⟩,⟨false,5063131⟩⟩, ⟨⟨true,542885⟩,⟨true,540469⟩⟩,
        ⟨⟨false,58367⟩,⟨false,58940⟩⟩, ⟨⟨true,6606⟩,⟨true,6239⟩⟩,
        ⟨⟨false,561⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5701881207150⟩,⟨false,5703359298620⟩⟩,
        ⟨⟨true,490095457952⟩,⟨true,489666689923⟩⟩,
        ⟨⟨false,45910584619⟩,⟨false,45974966671⟩⟩, ⟨⟨true,4535288217⟩,⟨true,4526660846⟩⟩,
        ⟨⟨false,460826190⟩,⟨false,461935231⟩⟩, ⟨⟨true,48105629⟩,⟨true,47965815⟩⟩,
        ⟨⟨false,5074963⟩,⟨false,5092581⟩⟩, ⟨⟨true,546106⟩,⟨true,543674⟩⟩,
        ⟨⟨false,58716⟩,⟨false,59290⟩⟩, ⟨⟨true,6645⟩,⟨true,6274⟩⟩,
        ⟨⟨false,567⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5867958995982⟩,⟨false,5869447460117⟩⟩, [
        ⟨⟨false,5845029367776⟩,⟨false,5846532853728⟩⟩,
        ⟨⟨true,489339411593⟩,⟨true,488901925568⟩⟩,
        ⟨⟨false,45697094793⟩,⟨false,45761540214⟩⟩, ⟨⟨true,4511530948⟩,⟨true,4502925337⟩⟩,
        ⟨⟨false,458296263⟩,⟨false,459401392⟩⟩, ⟨⟨true,47833759⟩,⟨true,47694479⟩⟩,
        ⟨⟨false,5045572⟩,⟨false,5063163⟩⟩, ⟨⟨true,542917⟩,⟨true,540453⟩⟩,
        ⟨⟨false,58351⟩,⟨false,58972⟩⟩, ⟨⟨true,6638⟩,⟨true,6223⟩⟩,
        ⟨⟨false,545⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5867958995982⟩,⟨false,5869447460117⟩⟩,
        ⟨⟨true,491598947212⟩,⟨true,491161579998⟩⟩,
        ⟨⟨false,45927093915⟩,⟨false,45991655685⟩⟩, ⟨⟨true,4535493371⟩,⟨true,4526862684⟩⟩,
        ⟨⟨false,460828788⟩,⟨false,461937921⟩⟩, ⟨⟨true,48105692⟩,⟨true,47965830⟩⟩,
        ⟨⟨false,5074947⟩,⟨false,5092613⟩⟩, ⟨⟨true,546138⟩,⟨true,543658⟩⟩,
        ⟨⟨false,58700⟩,⟨false,59322⟩⟩, ⟨⟨true,6677⟩,⟨true,6258⟩⟩,
        ⟨⟨false,551⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5982673369228⟩,⟨false,5984168956026⟩⟩, [
        ⟨⟨false,5959740621342⟩,⟨false,5961251257298⟩⟩,
        ⟨⟨true,488658571145⟩,⟨true,488215215292⟩⟩,
        ⟨⟨false,45703267092⟩,⟨false,45767791643⟩⟩, ⟨⟨true,4511467842⟩,⟨true,4502861028⟩⟩,
        ⟨⟨false,458296935⟩,⟨false,459402127⟩⟩, ⟨⟨true,47833772⟩,⟨true,47694444⟩⟩,
        ⟨⟨false,5045556⟩,⟨false,5063195⟩⟩, ⟨⟨true,542934⟩,⟨true,540422⟩⟩,
        ⟨⟨false,58335⟩,⟨false,59004⟩⟩, ⟨⟨true,6655⟩,⟨true,6192⟩⟩,
        ⟨⟨false,529⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5982673369228⟩,⟨false,5984168956026⟩⟩,
        ⟨⟨true,490918074770⟩,⟨true,490474838010⟩⟩,
        ⟨⟨false,45933266565⟩,⟨false,45997907466⟩⟩, ⟨⟨true,4535430261⟩,⟨true,4526798370⟩⟩,
        ⟨⟨false,460829460⟩,⟨false,461938656⟩⟩, ⟨⟨true,48105705⟩,⟨true,47965795⟩⟩,
        ⟨⟨false,5074931⟩,⟨false,5092645⟩⟩, ⟨⟨true,546155⟩,⟨true,543627⟩⟩,
        ⟨⟨false,58684⟩,⟨false,59354⟩⟩, ⟨⟨true,6694⟩,⟨true,6227⟩⟩,
        ⟨⟨false,535⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6061254133687⟩,⟨false,6062757897755⟩⟩, [
        ⟨⟨false,6038303259911⟩,⟨false,6039822150631⟩⟩,
        ⟨⟨true,487009606982⟩,⟨true,486562178826⟩⟩,
        ⟨⟨false,45739355426⟩,⟨false,45804042213⟩⟩, ⟨⟨true,4510647747⟩,⟨true,4502035257⟩⟩,
        ⟨⟨false,458316183⟩,⟨false,459421582⟩⟩, ⟨⟨true,47833330⟩,⟨true,47693951⟩⟩,
        ⟨⟨false,5045546⟩,⟨false,5063233⟩⟩, ⟨⟨true,542950⟩,⟨true,540390⟩⟩,
        ⟨⟨false,58319⟩,⟨false,59036⟩⟩, ⟨⟨true,6671⟩,⟨true,6160⟩⟩,
        ⟨⟨false,513⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6061254133687⟩,⟨false,6062757897755⟩⟩,
        ⟨⟨true,489268698566⟩,⟨true,488821390541⟩⟩,
        ⟨⟨false,45969364575⟩,⟨false,46034167715⟩⟩, ⟨⟨true,4534609931⟩,⟨true,4525972367⟩⟩,
        ⟨⟨false,460848715⟩,⟨false,461958116⟩⟩, ⟨⟨true,48105263⟩,⟨true,47965301⟩⟩,
        ⟨⟨false,5074921⟩,⟨false,5092683⟩⟩, ⟨⟨true,546171⟩,⟨true,543595⟩⟩,
        ⟨⟨false,58668⟩,⟨false,59386⟩⟩, ⟨⟨true,6710⟩,⟨true,6195⟩⟩,
        ⟨⟨false,519⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6114638724412⟩,⟨false,6116150301019⟩⟩, [
        ⟨⟨false,6091652459569⟩,⟨false,6093179253382⟩⟩,
        ⟨⟨true,485083241957⟩,⟨true,484632950664⟩⟩,
        ⟨⟨false,45809924477⟩,⟨false,45874806845⟩⟩, ⟨⟨true,4508026084⟩,⟨true,4499402925⟩⟩,
        ⟨⟨false,458414867⟩,⟨false,459520854⟩⟩, ⟨⟨true,47829589⟩,⟨true,47690138⟩⟩,
        ⟨⟨false,5045667⟩,⟨false,5063402⟩⟩, ⟨⟨true,542966⟩,⟨true,540358⟩⟩,
        ⟨⟨false,58303⟩,⟨false,59068⟩⟩, ⟨⟨true,6687⟩,⟨true,6128⟩⟩,
        ⟨⟨false,497⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6114638724412⟩,⟨false,6116150301019⟩⟩,
        ⟨⟨true,487341018741⟩,⟨true,486890849243⟩⟩,
        ⟨⟨false,46039983137⟩,⟨false,46104981848⟩⟩, ⟨⟨true,4531986380⟩,⟨true,4523338144⟩⟩,
        ⟨⟨false,460947474⟩,⟨false,462057461⟩⟩, ⟨⟨true,48101520⟩,⟨true,47961487⟩⟩,
        ⟨⟨false,5075042⟩,⟨false,5092853⟩⟩, ⟨⟨true,546187⟩,⟨true,543563⟩⟩,
        ⟨⟨false,58652⟩,⟨false,59418⟩⟩, ⟨⟨true,6726⟩,⟨true,6163⟩⟩,
        ⟨⟨false,503⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6150606770010⟩,⟨false,6152125142341⟩⟩, [
        ⟨⟨false,6127572787586⟩,⟨false,6129106461055⟩⟩,
        ⟨⟨true,483240784126⟩,⟨true,482788456653⟩⟩,
        ⟨⟨false,45905113128⟩,⟨false,45970190583⟩⟩, ⟨⟨true,4503072817⟩,⟨true,4494435105⟩⟩,
        ⟨⟨false,458674413⟩,⟨false,459781436⟩⟩, ⟨⟨true,47815918⟩,⟨true,47676355⟩⟩,
        ⟨⟨false,5046369⟩,⟨false,5064158⟩⟩, ⟨⟨true,542951⟩,⟨true,540295⟩⟩,
        ⟨⟨false,58287⟩,⟨false,59100⟩⟩, ⟨⟨true,6703⟩,⟨true,6096⟩⟩,
        ⟨⟨false,481⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6150606770010⟩,⟨false,6152125142341⟩⟩,
        ⟨⟨true,485496077966⟩,⟨true,485043874205⟩⟩,
        ⟨⟨false,46135301909⟩,⟨false,46200495710⟩⟩, ⟨⟨true,4527026249⟩,⟨true,4518363451⟩⟩,
        ⟨⟨false,461207383⟩,⟨false,462318408⟩⟩, ⟨⟨true,48087828⟩,⟨true,47947683⟩⟩,
        ⟨⟨false,5075746⟩,⟨false,5093609⟩⟩, ⟨⟨true,546172⟩,⟨true,543500⟩⟩,
        ⟨⟨false,58636⟩,⟨false,59450⟩⟩, ⟨⟨true,6742⟩,⟨true,6131⟩⟩,
        ⟨⟨false,487⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6174640380389⟩,⟨false,6176164324725⟩⟩, [
        ⟨⟨false,6151552940887⟩,⟨false,6153092255252⟩⟩,
        ⟨⟨true,481645112265⟩,⟨true,481191324221⟩⟩,
        ⟨⟨false,46011749024⟩,⟨false,46077003467⟩⟩, ⟨⟨true,4495915569⟩,⟨true,4487260890⟩⟩,
        ⟨⟨false,459156845⟩,⟨false,460265382⟩⟩, ⟨⟨true,47783284⟩,⟨true,47643550⟩⟩,
        ⟨⟨false,5048565⟩,⟨false,5066411⟩⟩, ⟨⟨true,542824⟩,⟨true,540119⟩⟩,
        ⟨⟨false,58273⟩,⟨false,59134⟩⟩, ⟨⟨true,6719⟩,⟨true,6064⟩⟩,
        ⟨⟨false,465⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6174640380389⟩,⟨false,6176164324725⟩⟩,
        ⟨⟨true,483896818242⟩,⟨true,483443155726⟩⟩,
        ⟨⟨false,46242179654⟩,⟨false,46307550487⟩⟩, ⟨⟨true,4519852630⟩,⟨true,4511172848⟩⟩,
        ⟨⟨false,461690927⟩,⟨false,462803468⟩⟩, ⟨⟨true,48055115⟩,⟨true,47914802⟩⟩,
        ⟨⟨false,5077949⟩,⟨false,5095867⟩⟩, ⟨⟨true,546045⟩,⟨true,543324⟩⟩,
        ⟨⟨false,58622⟩,⟨false,59484⟩⟩, ⟨⟨true,6758⟩,⟨true,6099⟩⟩,
        ⟨⟨false,471⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6190566957380⟩,⟨false,6192095282443⟩⟩, [
        ⟨⟨false,6167426036966⟩,⟨false,6168969784035⟩⟩,
        ⟨⟨true,480345852831⟩,⟨true,479891002736⟩⟩,
        ⟨⟨false,46118401238⟩,⟨false,46183807636⟩⟩, ⟨⟨true,4487135442⟩,⟨true,4478463047⟩⟩,
        ⟨⟨false,459881743⟩,⟨false,460992182⟩⟩, ⟨⟨true,47723285⟩,⟨true,47583317⟩⟩,
        ⟨⟨false,5053526⟩,⟨false,5071437⟩⟩, ⟨⟨true,542432⟩,⟨true,539678⟩⟩,
        ⟨⟨false,58284⟩,⟨false,59193⟩⟩, ⟨⟨true,6735⟩,⟨true,6032⟩⟩,
        ⟨⟨false,449⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6190566957380⟩,⟨false,6192095282443⟩⟩,
        ⟨⟨true,482593155957⟩,⟨true,482138433065⟩⟩,
        ⟨⟨false,46349195374⟩,⟨false,46414718248⟩⟩, ⟨⟨true,4511042405⟩,⟨true,4502344883⟩⟩,
        ⟨⟨false,462418325⟩,⟨false,463532769⟩⟩, ⟨⟨true,47994908⟩,⟨true,47854358⟩⟩,
        ⟨⟨false,5082927⟩,⟨false,5100910⟩⟩, ⟨⟨true,545652⟩,⟨true,542883⟩⟩,
        ⟨⟨false,58633⟩,⟨false,59544⟩⟩, ⟨⟨true,6774⟩,⟨true,6067⟩⟩,
        ⟨⟨false,455⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6201034075530⟩,⟨false,6202565735254⟩⟩, [
        ⟨⟨false,6177843647858⟩,⟨false,6179390766175⟩⟩,
        ⟨⟨true,479332985585⟩,⟨true,478877348878⟩⟩,
        ⟨⟨false,46217080028⟩,⟨false,46282612214⟩⟩, ⟨⟨true,4477501812⟩,⟨true,4468812237⟩⟩,
        ⟨⟨false,460824180⟩,⟨false,461936775⟩⟩, ⟨⟨true,47630919⟩,⟨true,47490650⟩⟩,
        ⟨⟨false,5062577⟩,⟨false,5080568⟩⟩, ⟨⟨true,541562⟩,⟨true,538759⟩⟩,
        ⟨⟨false,58347⟩,⟨false,59306⟩⟩, ⟨⟨true,6751⟩,⟨true,6000⟩⟩,
        ⟨⟨false,433⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6201034075530⟩,⟨false,6202565735254⟩⟩,
        ⟨⟨true,481575455401⟩,⟨true,481119947131⟩⟩,
        ⟨⟨false,46448346988⟩,⟨false,46513995790⟩⟩, ⟨⟨true,4501362421⟩,⟨true,4492647688⟩⟩,
        ⟨⟨false,463365314⟩,⟨false,464481923⟩⟩, ⟨⟨true,47902094⟩,⟨true,47761244⟩⟩,
        ⟨⟨false,5092022⟩,⟨false,5110083⟩⟩, ⟨⟨true,544778⟩,⟨true,541959⟩⟩,
        ⟨⟨false,58698⟩,⟨false,59657⟩⟩, ⟨⟨true,6790⟩,⟨true,6035⟩⟩,
        ⟨⟨false,439⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6207856410805⟩,⟨false,6209390543102⟩⟩, [
        ⟨⟨false,6184622719190⟩,⟨false,6186172334146⟩⟩,
        ⟨⟨true,478569244362⟩,⟨true,478113027485⟩⟩,
        ⟨⟨false,46303256754⟩,⟨false,46368890261⟩⟩, ⟨⟨true,4467763105⟩,⟨true,4459057737⟩⟩,
        ⟨⟨false,461926433⟩,⟨false,463041331⟩⟩, ⟨⟨true,47505988⟩,⟨true,47365365⟩⟩,
        ⟨⟨false,5076740⟩,⟨false,5094819⟩⟩, ⟨⟨true,539970⟩,⟨true,537117⟩⟩,
        ⟨⟨false,58508⟩,⟨false,59515⟩⟩, ⟨⟨true,6754⟩,⟨true,5955⟩⟩,
        ⟨⟨false,417⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6207856410805⟩,⟨false,6209390543102⟩⟩,
        ⟨⟨true,480806824859⟩,⟨true,480350737110⟩⟩,
        ⟨⟨false,46535077106⟩,⟨false,46600827409⟩⟩, ⟨⟨true,4491560979⟩,⟨true,4482830409⟩⟩,
        ⟨⟨false,464474690⟩,⟨false,465593609⟩⟩, ⟨⟨true,47776352⟩,⟨true,47635147⟩⟩,
        ⟨⟨false,5106277⟩,⟨false,5124427⟩⟩, ⟨⟨true,543180⟩,⟨true,540308⟩⟩,
        ⟨⟨false,58860⟩,⟨false,59867⟩⟩, ⟨⟨true,6793⟩,⟨true,5990⟩⟩,
        ⟨⟨false,423⟩,⟨false,1196⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5779869434892⟩,⟨false,5786857520100⟩⟩, [
        ⟨⟨false,5742542576108⟩,⟨false,5749538649072⟩⟩,
        ⟨⟨true,654070517479⟩,⟨true,652753056254⟩⟩,
        ⟨⟨false,74298032826⟩,⟨false,74508212767⟩⟩, ⟨⟨true,8498961851⟩,⟨true,8468052575⟩⟩,
        ⟨⟨false,966408807⟩,⟨false,970740385⟩⟩, ⟨⟨true,111021827⟩,⟨true,110433733⟩⟩,
        ⟨⟨false,12635648⟩,⟨false,12713757⟩⟩, ⟨⟨true,1457788⟩,⟨true,1447555⟩⟩,
        ⟨⟨false,166023⟩,⟨false,167377⟩⟩, ⟨⟨true,19256⟩,⟨true,19049⟩⟩,
        ⟨⟨false,2165⟩,⟨false,2238⟩⟩, ⟨⟨true,281⟩,⟨true,226⟩⟩], [
        ⟨⟨false,5779869434892⟩,⟨false,5786857520100⟩⟩,
        ⟨⟨true,658327424226⟩,⟨true,657007386919⟩⟩,
        ⟨⟨false,74783558462⟩,⟨false,74994435388⟩⟩, ⟨⟨true,8554570726⟩,⟨true,8523535160⟩⟩,
        ⟨⟨false,972757095⟩,⟨false,977108526⟩⟩, ⟨⟨true,111752010⟩,⟨true,111161015⟩⟩,
        ⟨⟨false,12719068⟩,⟨false,12797588⟩⟩, ⟨⟨true,1467426⟩,⟨true,1457135⟩⟩,
        ⟨⟨false,167125⟩,⟨false,168487⟩⟩, ⟨⟨true,19383⟩,⟨true,19176⟩⟩,
        ⟨⟨false,2182⟩,⟨false,2255⟩⟩, ⟨⟨true,283⟩,⟨true,228⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9402017083782⟩,⟨false,9412846618905⟩⟩, [
        ⟨⟨false,9346900580999⟩,⟨false,9357746655932⟩⟩,
        ⟨⟨true,1011812201639⟩,⟨true,1009800961074⟩⟩,
        ⟨⟨false,109730583238⟩,⟨false,110041097707⟩⟩,
        ⟨⟨true,12034574704⟩,⟨true,11990512038⟩⟩, ⟨⟨false,1317197914⟩,⟨false,1323160890⟩⟩,
        ⟨⟨true,146210882⟩,⟨true,145427446⟩⟩, ⟨⟨false,16132382⟩,⟨false,16233345⟩⟩,
        ⟨⟨true,1810414⟩,⟨true,1797526⟩⟩, ⟨⟨false,201093⟩,⟨false,202779⟩⟩,
        ⟨⟨true,22836⟩,⟨true,22549⟩⟩, ⟨⟨false,2492⟩,⟨false,2622⟩⟩, ⟨⟨true,344⟩,⟨true,235⟩⟩], [
        ⟨⟨false,9402017083782⟩,⟨false,9412846618905⟩⟩,
        ⟨⟨true,1017838389141⟩,⟨true,1015823829326⟩⟩,
        ⟨⟨false,110392232608⟩,⟨false,110703679145⟩⟩,
        ⟨⟨true,12107793086⟩,⟨true,12063564373⟩⟩, ⟨⟨false,1325301872⟩,⟨false,1331290332⟩⟩,
        ⟨⟨true,147117521⟩,⟨true,146330455⟩⟩, ⟨⟨false,16233418⟩,⟨false,16334882⟩⟩,
        ⟨⟨true,1821834⟩,⟨true,1808874⟩⟩, ⟨⟨false,202373⟩,⟨false,204067⟩⟩,
        ⟨⟨true,22981⟩,⟨true,22692⟩⟩, ⟨⟨false,2515⟩,⟨false,2639⟩⟩, ⟨⟨true,346⟩,⟨true,237⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11651300427430⟩,⟨false,11664181596567⟩⟩, [
        ⟨⟨false,11588159204553⟩,⟨false,11601063265022⟩⟩,
        ⟨⟨true,1201249528325⟩,⟨true,1198879691493⟩⟩,
        ⟨⟨false,125721640913⟩,⟨false,126078420156⟩⟩,
        ⟨⟨true,13395618917⟩,⟨true,13346257527⟩⟩, ⟨⟨false,1432417283⟩,⟨false,1438949735⟩⟩,
        ⟨⟨true,156084889⟩,⟨true,155242573⟩⟩, ⟨⟨false,16970408⟩,⟨false,17077332⟩⟩,
        ⟨⟨true,1882732⟩,⟨true,1869224⟩⟩, ⟨⟨false,207221⟩,⟨false,209009⟩⟩,
        ⟨⟨true,23395⟩,⟨true,23053⟩⟩, ⟨⟨false,2511⟩,⟨false,2694⟩⟩, ⟨⟨true,376⟩,⟨true,219⟩⟩], [
        ⟨⟨false,11651300427430⟩,⟨false,11664181596567⟩⟩,
        ⟨⟨true,1207956220106⟩,⟨true,1205582912255⟩⟩,
        ⟨⟨false,126441111149⟩,⟨false,126798895063⟩⟩,
        ⟨⟨true,13473774258⟩,⟨true,13424235462⟩⟩, ⟨⟨false,1440941805⟩,⟨false,1447501161⟩⟩,
        ⟨⟨true,157027681⟩,⟨true,156181574⟩⟩, ⟨⟨false,17074532⟩,⟨false,17181971⟩⟩,
        ⟨⟨true,1894419⟩,⟨true,1880835⟩⟩, ⟨⟨false,208523⟩,⟨false,210320⟩⟩,
        ⟨⟨true,23541⟩,⟨true,23199⟩⟩, ⟨⟨false,2534⟩,⟨false,2711⟩⟩, ⟨⟨true,378⟩,⟨true,221⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13035351385335⟩,⟨false,13049289675823⟩⟩, [
        ⟨⟨false,12968844482956⟩,⟨false,12982809634448⟩⟩,
        ⟨⟨true,1297497174533⟩,⟨true,1294944835585⟩⟩,
        ⟨⟨false,132430482893⟩,⟨false,132807770357⟩⟩,
        ⟨⟨true,13867837036⟩,⟨true,13816481764⟩⟩, ⟨⟨false,1465492098⟩,⟨false,1472204845⟩⟩,
        ⟨⟨true,158434944⟩,⟨true,157576978⟩⟩, ⟨⟨false,17135702⟩,⟨false,17243972⟩⟩,
        ⟨⟨true,1894602⟩,⟨true,1880952⟩⟩, ⟨⟨false,208032⟩,⟨false,209881⟩⟩,
        ⟨⟨true,23479⟩,⟨true,23088⟩⟩, ⟨⟨false,2495⟩,⟨false,2726⟩⟩, ⟨⟨true,408⟩,⟨true,203⟩⟩], [
        ⟨⟨false,13035351385335⟩,⟨false,13049289675823⟩⟩,
        ⟨⟨true,1304439770134⟩,⟨true,1301883958889⟩⟩,
        ⟨⟨false,133166546243⟩,⟨false,133544858542⟩⟩,
        ⟨⟨true,13947166398⟩,⟨true,13895630852⟩⟩, ⟨⟨false,1474099557⟩,⟨false,1480839516⟩⟩,
        ⟨⟨true,159383656⟩,⟨true,158521874⟩⟩, ⟨⟨false,17240246⟩,⟨false,17349036⟩⟩,
        ⟨⟨true,1906320⟩,⟨true,1892590⟩⟩, ⟨⟨false,209336⟩,⟨false,211194⟩⟩,
        ⟨⟨true,23625⟩,⟨true,23235⟩⟩, ⟨⟨false,2518⟩,⟨false,2743⟩⟩, ⟨⟨true,410⟩,⟨true,205⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13879249248264⟩,⟨false,13893706978755⟩⟩, [
        ⟨⟨false,13811469595167⟩,⟨false,13825956342544⟩⟩,
        ⟨⟨true,1343685335056⟩,⟨true,1341041367429⟩⟩,
        ⟨⟨false,134967560420⟩,⟨false,135353462979⟩⟩,
        ⟨⟨true,14008975644⟩,⟨true,13956940064⟩⟩, ⟨⟨false,1473312180⟩,⟨false,1480074469⟩⟩,
        ⟨⟨true,158876147⟩,⟨true,158014705⟩⟩, ⟨⟨false,17160316⟩,⟨false,17268850⟩⟩,
        ⟨⟨true,1896033⟩,⟨true,1882321⟩⟩, ⟨⟨false,208085⟩,⟨false,209986⟩⟩,
        ⟨⟨true,23511⟩,⟨true,23072⟩⟩, ⟨⟨false,2479⟩,⟨false,2758⟩⟩, ⟨⟨true,440⟩,⟨true,187⟩⟩], [
        ⟨⟨false,13879249248264⟩,⟨false,13893706978755⟩⟩,
        ⟨⟨true,1350698376282⟩,⟨true,1348050953167⟩⟩,
        ⟨⟨false,135707546814⟩,⟨false,136094479135⟩⟩,
        ⟨⟨true,14088525216⟩,⟨true,14036308755⟩⟩, ⟨⟨false,1481931993⟩,⟨false,1488721551⟩⟩,
        ⟨⟨true,159825560⟩,⟨true,158960300⟩⟩, ⟨⟨false,17264900⟩,⟨false,17373955⟩⟩,
        ⟨⟨true,1907753⟩,⟨true,1893962⟩⟩, ⟨⟨false,209389⟩,⟨false,211299⟩⟩,
        ⟨⟨true,23657⟩,⟨true,23219⟩⟩, ⟨⟨false,2502⟩,⟨false,2775⟩⟩, ⟨⟨true,442⟩,⟨true,189⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14389117049277⟩,⟨false,14403813060569⟩⟩, [
        ⟨⟨false,14320928771551⟩,⟨false,14335654807850⟩⟩,
        ⟨⟨true,1363980519388⟩,⟨true,1361290864539⟩⟩,
        ⟨⟨false,135781788547⟩,⟨false,136171035510⟩⟩,
        ⟨⟨true,14042275825⟩,⟨true,13990040811⟩⟩, ⟨⟨false,1474671678⟩,⟨false,1481444886⟩⟩,
        ⟨⟨true,158933100⟩,⟨true,158071058⟩⟩, ⟨⟨false,17162651⟩,⟨false,17271258⟩⟩,
        ⟨⟨true,1896159⟩,⟨true,1882395⟩⟩, ⟨⟨false,208069⟩,⟨false,210018⟩⟩,
        ⟨⟨true,23543⟩,⟨true,23056⟩⟩, ⟨⟨false,2463⟩,⟨false,2790⟩⟩, ⟨⟨true,472⟩,⟨true,171⟩⟩], [
        ⟨⟨false,14389117049277⟩,⟨false,14403813060569⟩⟩,
        ⟨⟨true,1371010163557⟩,⟨true,1368317061857⟩⟩,
        ⟨⟨false,136522457206⟩,⟨false,136912734941⟩⟩,
        ⟨⟨true,14121853790⟩,⟨true,14069437791⟩⟩, ⟨⟨false,1483292676⟩,⟨false,1490093156⟩⟩,
        ⟨⟨true,159882567⟩,⟨true,159016704⟩⟩, ⟨⟨false,17267240⟩,⟨false,17376365⟩⟩,
        ⟨⟨true,1907879⟩,⟨true,1894036⟩⟩, ⟨⟨false,209373⟩,⟨false,211331⟩⟩,
        ⟨⟨true,23689⟩,⟨true,23203⟩⟩, ⟨⟨false,2486⟩,⟨false,2807⟩⟩, ⟨⟨true,474⟩,⟨true,173⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14694366700883⟩,⟨false,14709160156642⟩⟩, [
        ⟨⟨false,14626082000172⟩,⟨false,14640905857886⟩⟩,
        ⟨⟨true,1371541248775⟩,⟨true,1368828700983⟩⟩,
        ⟨⟨false,135973661365⟩,⟨false,136364033504⟩⟩,
        ⟨⟨true,14047335441⟩,⟨true,13995056224⟩⟩, ⟨⟨false,1474805797⟩,⟨false,1481580630⟩⟩,
        ⟨⟨true,158936830⟩,⟨true,158074697⟩⟩, ⟨⟨false,17162728⟩,⟨false,17271386⟩⟩,
        ⟨⟨true,1896191⟩,⟨true,1882379⟩⟩, ⟨⟨false,208053⟩,⟨false,210050⟩⟩,
        ⟨⟨true,23575⟩,⟨true,23040⟩⟩, ⟨⟨false,2447⟩,⟨false,2822⟩⟩, ⟨⟨true,504⟩,⟨true,155⟩⟩], [
        ⟨⟨false,14694366700883⟩,⟨false,14709160156642⟩⟩,
        ⟨⟨true,1378573411119⟩,⟨true,1375857418534⟩⟩,
        ⟨⟨false,136714397421⟩,⟨false,137105800492⟩⟩,
        ⟨⟨true,14126915254⟩,⟨true,14074455044⟩⟩, ⟨⟨false,1483426847⟩,⟨false,1490228952⟩⟩,
        ⟨⟨true,159886299⟩,⟨true,159020344⟩⟩, ⟨⟨false,17267317⟩,⟨false,17376493⟩⟩,
        ⟨⟨true,1907911⟩,⟨true,1894020⟩⟩, ⟨⟨false,209357⟩,⟨false,211363⟩⟩,
        ⟨⟨true,23721⟩,⟨true,23187⟩⟩, ⟨⟨false,2470⟩,⟨false,2839⟩⟩, ⟨⟨true,506⟩,⟨true,157⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14875451775813⟩,⟨false,14890276232610⟩⟩, [
        ⟨⟨false,14807156977596⟩,⟨false,14822011914026⟩⟩,
        ⟨⟨true,1373285976670⟩,⟨true,1370561694941⟩⟩,
        ⟨⟨false,135993651115⟩,⟨false,136384276758⟩⟩,
        ⟨⟨true,14047593922⟩,⟨true,13995309900⟩⟩, ⟨⟨false,1474809180⟩,⟨false,1481584135⟩⟩,
        ⟨⟨true,158936906⟩,⟨true,158074724⟩⟩, ⟨⟨false,17162712⟩,⟨false,17271418⟩⟩,
        ⟨⟨true,1896223⟩,⟨true,1882363⟩⟩, ⟨⟨false,208037⟩,⟨false,210082⟩⟩,
        ⟨⟨true,23607⟩,⟨true,23024⟩⟩, ⟨⟨false,2431⟩,⟨false,2854⟩⟩, ⟨⟨true,536⟩,⟨true,139⟩⟩], [
        ⟨⟨false,14875451775813⟩,⟨false,14890276232610⟩⟩,
        ⟨⟨true,1380318267039⟩,⟨true,1377590540551⟩⟩,
        ⟨⟨false,136734388890⟩,⟨false,137126045471⟩⟩,
        ⟨⟨true,14127173764⟩,⟨true,14074708745⟩⟩, ⟨⟨false,1483430230⟩,⟨false,1490232457⟩⟩,
        ⟨⟨true,159886375⟩,⟨true,159020371⟩⟩, ⟨⟨false,17267301⟩,⟨false,17376525⟩⟩,
        ⟨⟨true,1907943⟩,⟨true,1894004⟩⟩, ⟨⟨false,209341⟩,⟨false,211395⟩⟩,
        ⟨⟨true,23753⟩,⟨true,23171⟩⟩, ⟨⟨false,2454⟩,⟨false,2871⟩⟩, ⟨⟨true,538⟩,⟨true,141⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14981893019354⟩,⟨false,14996734698071⟩⟩, [
        ⟨⟨false,14913595510852⟩,⟨false,14928467699971⟩⟩,
        ⟨⟨true,1372691456496⟩,⟨true,1369960488453⟩⟩,
        ⟨⟨false,135998999196⟩,⟨false,136389708023⟩⟩,
        ⟨⟨true,14047539766⟩,⟨true,13995254520⟩⟩, ⟨⟨false,1474809750⟩,⟨false,1481584765⟩⟩,
        ⟨⟨true,158936919⟩,⟨true,158074689⟩⟩, ⟨⟨false,17162696⟩,⟨false,17271450⟩⟩,
        ⟨⟨true,1896240⟩,⟨true,1882332⟩⟩, ⟨⟨false,208021⟩,⟨false,210114⟩⟩,
        ⟨⟨true,23624⟩,⟨true,22993⟩⟩, ⟨⟨false,2415⟩,⟨false,2886⟩⟩, ⟨⟨true,553⟩,⟨true,108⟩⟩], [
        ⟨⟨false,14981893019354⟩,⟨false,14996734698071⟩⟩,
        ⟨⟨true,1379723719347⟩,⟨true,1376989306815⟩⟩,
        ⟨⟨false,136739737269⟩,⟨false,137131477038⟩⟩,
        ⟨⟨true,14127119604⟩,⟨true,14074653362⟩⟩, ⟨⟨false,1483430800⟩,⟨false,1490233087⟩⟩,
        ⟨⟨true,159886388⟩,⟨true,159020336⟩⟩, ⟨⟨false,17267285⟩,⟨false,17376557⟩⟩,
        ⟨⟨true,1907960⟩,⟨true,1893973⟩⟩, ⟨⟨false,209325⟩,⟨false,211427⟩⟩,
        ⟨⟨true,23770⟩,⟨true,23140⟩⟩, ⟨⟨false,2438⟩,⟨false,2903⟩⟩, ⟨⟨true,555⟩,⟨true,110⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15043884297295⟩,⟨false,15058745854415⟩⟩, [
        ⟨⟨false,14975572585709⟩,⟨false,14990464731089⟩⟩,
        ⟨⟨true,1371396844647⟩,⟨true,1368661541985⟩⟩,
        ⟨⟨false,136027238814⟩,⟨false,136418117489⟩⟩,
        ⟨⟨true,14046899029⟩,⟨true,13994608079⟩⟩, ⟨⟨false,1474824783⟩,⟨false,1481600009⟩⟩,
        ⟨⟨true,158936578⟩,⟨true,158074297⟩⟩, ⟨⟨false,17162683⟩,⟨false,17271486⟩⟩,
        ⟨⟨true,1896256⟩,⟨true,1882300⟩⟩, ⟨⟨false,208005⟩,⟨false,210146⟩⟩,
        ⟨⟨true,23640⟩,⟨true,22961⟩⟩, ⟨⟨false,2399⟩,⟨false,2918⟩⟩, ⟨⟨true,569⟩,⟨true,76⟩⟩], [
        ⟨⟨false,15043884297295⟩,⟨false,15058745854415⟩⟩,
        ⟨⟨true,1378428785203⟩,⟨true,1375690038964⟩⟩,
        ⟨⟨false,136767984463⟩,⟨false,137159894068⟩⟩,
        ⟨⟨true,14126478684⟩,⟨true,14074006736⟩⟩, ⟨⟨false,1483445839⟩,⟨false,1490248336⟩⟩,
        ⟨⟨true,159886047⟩,⟨true,159019944⟩⟩, ⟨⟨false,17267272⟩,⟨false,17376593⟩⟩,
        ⟨⟨true,1907976⟩,⟨true,1893941⟩⟩, ⟨⟨false,209309⟩,⟨false,211459⟩⟩,
        ⟨⟨true,23786⟩,⟨true,23108⟩⟩, ⟨⟨false,2422⟩,⟨false,2935⟩⟩, ⟨⟨true,571⟩,⟨true,78⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15079659337573⟩,⟨false,15094538216441⟩⟩, [
        ⟨⟨false,15011323659317⟩,⟨false,15026233204473⟩⟩,
        ⟨⟨true,1370099938619⟩,⟨true,1367361707617⟩⟩,
        ⟨⟨false,136074980092⟩,⟨false,136466053003⟩⟩,
        ⟨⟨true,14045116040⟩,⟨true,13992814793⟩⟩, ⟨⟨false,1474892280⟩,⟨false,1481668051⟩⟩,
        ⟨⟨true,158934012⟩,⟨true,158071660⟩⟩, ⟨⟨false,17162759⟩,⟨false,17271612⟩⟩,
        ⟨⟨true,1896272⟩,⟨true,1882268⟩⟩, ⟨⟨false,207989⟩,⟨false,210178⟩⟩,
        ⟨⟨true,23656⟩,⟨true,22929⟩⟩, ⟨⟨false,2383⟩,⟨false,2950⟩⟩, ⟨⟨true,585⟩,⟨true,44⟩⟩], [
        ⟨⟨false,15079659337573⟩,⟨false,15094538216441⟩⟩,
        ⟨⟨true,1377130984173⟩,⟨true,1374389310817⟩⟩,
        ⟨⟨false,136815759635⟩,⟨false,137207863484⟩⟩,
        ⟨⟨true,14124694394⟩,⟨true,14072212148⟩⟩, ⟨⟨false,1483513387⟩,⟨false,1490316432⟩⟩,
        ⟨⟨true,159883480⟩,⟨true,159017303⟩⟩, ⟨⟨false,17267348⟩,⟨false,17376719⟩⟩,
        ⟨⟨true,1907992⟩,⟨true,1893909⟩⟩, ⟨⟨false,209293⟩,⟨false,211491⟩⟩,
        ⟨⟨true,23802⟩,⟨true,23076⟩⟩, ⟨⟨false,2406⟩,⟨false,2967⟩⟩, ⟨⟨true,587⟩,⟨true,46⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15100117120408⟩,⟨false,15115009345166⟩⟩, [
        ⟨⟨false,15031753794769⟩,⟨false,15046676745752⟩⟩,
        ⟨⟨true,1369042736656⟩,⟨true,1366302481640⟩⟩,
        ⟨⟨false,136130085624⟩,⟨false,136521340438⟩⟩,
        ⟨⟨true,14042222653⟩,⟨true,13989908000⟩⟩, ⟨⟨false,1475045279⟩,⟨false,1481821995⟩⟩,
        ⟨⟨true,158925886⟩,⟨true,158063428⟩⟩, ⟨⟨false,17163171⟩,⟨false,17272077⟩⟩,
        ⟨⟨true,1896273⟩,⟨true,1882221⟩⟩, ⟨⟨false,207973⟩,⟨false,210210⟩⟩,
        ⟨⟨true,23672⟩,⟨true,22897⟩⟩, ⟨⟨false,2367⟩,⟨false,2982⟩⟩, ⟨⟨true,601⟩,⟨true,12⟩⟩], [
        ⟨⟨false,15100117120408⟩,⟨false,15115009345166⟩⟩,
        ⟨⟨true,1376072330605⟩,⟨true,1373328634319⟩⟩,
        ⟨⟨false,136870941939⟩,⟨false,137263227729⟩⟩,
        ⟨⟨true,14121796919⟩,⟨true,14069301260⟩⟩, ⟨⟨false,1483666607⟩,⟨false,1490470595⟩⟩,
        ⟨⟨true,159875343⟩,⟨true,159009056⟩⟩, ⟨⟨false,17267762⟩,⟨false,17377184⟩⟩,
        ⟨⟨true,1907993⟩,⟨true,1893862⟩⟩, ⟨⟨false,209277⟩,⟨false,211523⟩⟩,
        ⟨⟨true,23818⟩,⟨true,23044⟩⟩, ⟨⟨false,2390⟩,⟨false,2999⟩⟩, ⟨⟨true,603⟩,⟨true,14⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15111709320964⟩,⟨false,15126611111584⟩⟩, [
        ⟨⟨false,15043319600205⟩,⟨false,15058252156084⟩⟩,
        ⟨⟨true,1368264354561⟩,⟨true,1365522667274⟩⟩,
        ⟨⟨false,136182698261⟩,⟨false,136574108122⟩⟩,
        ⟨⟨true,14038650847⟩,⟨true,13986321694⟩⟩, ⟨⟨false,1475288812⟩,⟨false,1482066809⟩⟩,
        ⟨⟨true,158909230⟩,⟨true,158046623⟩⟩, ⟨⟨false,17164292⟩,⟨false,17273260⟩⟩,
        ⟨⟨true,1896218⟩,⟨true,1882116⟩⟩, ⟨⟨false,207957⟩,⟨false,210242⟩⟩,
        ⟨⟨true,23688⟩,⟨true,22865⟩⟩, ⟨⟨false,2351⟩,⟨false,3014⟩⟩, ⟨⟨true,617⟩,⟨false,20⟩⟩], [
        ⟨⟨false,15111709320964⟩,⟨false,15126611111584⟩⟩,
        ⟨⟨true,1375292156534⟩,⟨true,1372547028700⟩⟩,
        ⟨⟨false,136923676760⟩,⟨false,137316117689⟩⟩,
        ⟨⟨true,14118216747⟩,⟨true,14065706570⟩⟩, ⟨⟨false,1483910716⟩,⟨false,1490715987⟩⟩,
        ⟨⟨true,159858648⟩,⟨true,158992212⟩⟩, ⟨⟨false,17268887⟩,⟨false,17378367⟩⟩,
        ⟨⟨true,1907938⟩,⟨true,1893757⟩⟩, ⟨⟨false,209261⟩,⟨false,211555⟩⟩,
        ⟨⟨true,23834⟩,⟨true,23012⟩⟩, ⟨⟨false,2374⟩,⟨false,3031⟩⟩, ⟨⟨true,619⟩,⟨false,18⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15118218138483⟩,⟨false,15133126455467⟩⟩, [
        ⟨⟨false,15049805964598⟩,⟨false,15064745068638⟩⟩,
        ⟨⟨true,1367726407754⟩,⟨true,1364983711832⟩⟩,
        ⟨⟨false,136227442083⟩,⟨false,136618976602⟩⟩,
        ⟨⟨true,14034918488⟩,⟨true,13982575330⟩⟩, ⟨⟨false,1475601054⟩,⟨false,1482380541⟩⟩,
        ⟨⟨true,158883053⟩,⟨true,158020252⟩⟩, ⟨⟨false,17166473⟩,⟨false,17275503⟩⟩,
        ⟨⟨true,1896057⟩,⟨true,1881906⟩⟩, ⟨⟨false,207948⟩,⟨false,210281⟩⟩,
        ⟨⟨true,23704⟩,⟨true,22833⟩⟩, ⟨⟨false,2335⟩,⟨false,3046⟩⟩, ⟨⟨true,633⟩,⟨false,52⟩⟩], [
        ⟨⟨false,15118218138483⟩,⟨false,15133126455467⟩⟩,
        ⟨⟨true,1374752336701⟩,⟨true,1372006200352⟩⟩,
        ⟨⟨false,136968577280⟩,⟨false,137361143014⟩⟩,
        ⟨⟨true,14114471240⟩,⟨true,14061947033⟩⟩, ⟨⟨false,1484224065⟩,⟨false,1491030828⟩⟩,
        ⟨⟨true,159832378⟩,⟨true,158965749⟩⟩, ⟨⟨false,17271075⟩,⟨false,17380619⟩⟩,
        ⟨⟨true,1907776⟩,⟨true,1893546⟩⟩, ⟨⟨false,209252⟩,⟨false,211595⟩⟩,
        ⟨⟨true,23850⟩,⟨true,22980⟩⟩, ⟨⟨false,2358⟩,⟨false,3063⟩⟩, ⟨⟨true,635⟩,⟨false,50⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15121839460884⟩,⟨false,15136752068626⟩⟩, [
        ⟨⟨false,15053409642638⟩,⟨false,15068353047405⟩⟩,
        ⟨⟨true,1367370901706⟩,⟨true,1364627508007⟩⟩,
        ⟨⟨false,136262585825⟩,⟨false,136654216969⟩⟩,
        ⟨⟨true,14031437192⟩,⟨true,13979081487⟩⟩, ⟨⟨false,1475946617⟩,⟨false,1482727669⟩⟩,
        ⟨⟨true,158848699⟩,⟨true,157985672⟩⟩, ⟨⟨false,17169876⟩,⟨false,17278974⟩⟩,
        ⟨⟨true,1895739⟩,⟨true,1881537⟩⟩, ⟨⟨false,207957⟩,⟨false,210339⟩⟩,
        ⟨⟨true,23720⟩,⟨true,22801⟩⟩, ⟨⟨false,2319⟩,⟨false,3078⟩⟩, ⟨⟨true,649⟩,⟨false,84⟩⟩], [
        ⟨⟨false,15121839460884⟩,⟨false,15136752068626⟩⟩,
        ⟨⟨true,1374395082759⟩,⟨true,1371648248226⟩⟩,
        ⟨⟨false,137003894535⟩,⟨false,137396557072⟩⟩,
        ⟨⟨true,14110972684⟩,⟨true,14058435898⟩⟩, ⟨⟨false,1484571347⟩,⟨false,1491379677⟩⟩,
        ⟨⟨true,159797854⟩,⟨true,158930999⟩⟩, ⟨⟨false,17274496⟩,⟨false,17384107⟩⟩,
        ⟨⟨true,1907455⟩,⟨true,1893176⟩⟩, ⟨⟨false,209261⟩,⟨false,211653⟩⟩,
        ⟨⟨true,23866⟩,⟨true,22948⟩⟩, ⟨⟨false,2342⟩,⟨false,3095⟩⟩, ⟨⟨true,651⟩,⟨false,82⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15123835923446⟩,⟨false,15138751269718⟩⟩, [
        ⟨⟨false,15055393032923⟩,⟨false,15070339179053⟩⟩,
        ⟨⟨true,1367143908540⟩,⟨true,1364400042085⟩⟩,
        ⟨⟨false,136288604947⟩,⟨false,136680308857⟩⟩,
        ⟨⟨true,14028450129⟩,⟨true,13976083819⟩⟩, ⟨⟨false,1476290061⟩,⟨false,1483072627⟩⟩,
        ⟨⟨true,158809169⟩,⟨true,157945894⟩⟩, ⟨⟨false,17174413⟩,⟨false,17283587⟩⟩,
        ⟨⟨true,1895235⟩,⟨true,1880982⟩⟩, ⟨⟨false,207994⟩,⟨false,210425⟩⟩,
        ⟨⟨true,23736⟩,⟨true,22769⟩⟩, ⟨⟨false,2303⟩,⟨false,3110⟩⟩, ⟨⟨true,665⟩,⟨false,116⟩⟩], [
        ⟨⟨false,15123835923446⟩,⟨false,15138751269718⟩⟩,
        ⟨⟨true,1374166588822⟩,⟨true,1371419280776⟩⟩,
        ⟨⟨false,137030086224⟩,⟨false,137422821739⟩⟩,
        ⟨⟨true,14107965750⟩,⟨true,14055418315⟩⟩, ⟨⟨false,1484917081⟩,⟨false,1491726936⟩⟩,
        ⟨⟨true,159758059⟩,⟨true,158890955⟩⟩, ⟨⟨false,17279063⟩,⟨false,17388752⟩⟩,
        ⟨⟨true,1906947⟩,⟨true,1892618⟩⟩, ⟨⟨false,209299⟩,⟨false,211739⟩⟩,
        ⟨⟨true,23882⟩,⟨true,22916⟩⟩, ⟨⟨false,2326⟩,⟨false,3127⟩⟩, ⟨⟨true,667⟩,⟨false,114⟩⟩,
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
        (hz : (⟨⟨true,1011158014830⟩,⟨true,1001340946725⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1011158014830⟩,⟨true,1001340946725⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z4B1
