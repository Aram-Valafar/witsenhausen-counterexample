import Discharge.CalEarly.P3Z3D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z3B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z3D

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

private def midA : Iv := ⟨⟨false,22348910207255⟩,⟨false,22350950418259⟩⟩
private def halfA : Iv := ⟨⟨false,4004704610035⟩,⟨false,4004768100008⟩⟩
private def midB : Iv := ⟨⟨false,30562835022853⟩,⟨false,30563886873341⟩⟩
private def halfB : Iv := ⟨⟨false,4208168355075⟩,⟨false,4209220205563⟩⟩
private def midDiff : Iv := ⟨⟨true,8213924815601⟩,⟨true,8212936455081⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132050325305⟩,⟨true,4131998193910⟩⟩,
    ⟨⟨false,131896907355⟩,⟨false,131897839723⟩⟩, ⟨⟨false,1164780612⟩,⟨false,1164871590⟩⟩,
    ⟨⟨true,13632673⟩,⟨true,13632535⟩⟩, ⟨⟨true,1033613⟩,⟨true,1033520⟩⟩,
    ⟨⟨false,11013⟩,⟨false,11017⟩⟩, ⟨⟨false,1330⟩,⟨false,1334⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131994071696⟩,⟨false,4132054483617⟩⟩,
    ⟨⟨false,134015717070⟩,⟨false,134051762183⟩⟩, ⟨⟨false,1496830203⟩,⟨false,1497506041⟩⟩,
    ⟨⟨true,13210452⟩,⟨true,13197329⟩⟩, ⟨⟨true,1385337⟩,⟨true,1384022⟩⟩,
    ⟨⟨false,6592⟩,⟨false,6619⟩⟩, ⟨⟨false,2200⟩,⟨false,2210⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1754268913332⟩,⟨false,1754842656744⟩⟩, [
        ⟨⟨false,1743272618206⟩,⟨false,1743851524506⟩⟩,
        ⟨⟨true,195429941396⟩,⟨true,195275741876⟩⟩,
        ⟨⟨false,21904251952⟩,⟨false,21931794791⟩⟩, ⟨⟨true,2464642085⟩,⟨true,2460372118⟩⟩,
        ⟨⟨false,276732120⟩,⟨false,277347591⟩⟩, ⟨⟨true,31252110⟩,⟨true,31167206⟩⟩,
        ⟨⟨false,3514854⟩,⟨false,3526245⟩⟩, ⟨⟨true,398408⟩,⟨true,396886⟩⟩,
        ⟨⟨false,44860⟩,⟨false,45083⟩⟩, ⟨⟨true,5129⟩,⟨true,5057⟩⟩,
        ⟨⟨false,551⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1754268913332⟩,⟨false,1754842656744⟩⟩,
        ⟨⟨true,196665109553⟩,⟨true,196510899048⟩⟩,
        ⟨⟨false,22043178262⟩,⟨false,22070790208⟩⟩, ⟨⟨true,2480304511⟩,⟨true,2476018954⟩⟩,
        ⟨⟨false,278496700⟩,⟨false,279114823⟩⟩, ⟨⟨true,31451771⟩,⟨true,31366465⟩⟩,
        ⟨⟨false,3537375⟩,⟨false,3548836⟩⟩, ⟨⟨true,400968⟩,⟨true,399435⟩⟩,
        ⟨⟨false,45149⟩,⟨false,45373⟩⟩, ⟨⟨true,5161⟩,⟨true,5092⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3038472875006⟩,⟨false,3039417898697⟩⟩, [
        ⟨⟨false,3021369084468⟩,⟨false,3022323054600⟩⟩,
        ⟨⟨true,320154004968⟩,⟨true,319897786211⟩⟩,
        ⟨⟨false,34077917989⟩,⟨false,34121982229⟩⟩, ⟨⟨true,3658254434⟩,⟨true,3651710029⟩⟩,
        ⟨⟨false,393527527⟩,⟨false,394432062⟩⟩, ⟨⟨true,42757665⟩,⟨true,42637697⟩⟩,
        ⟨⟨false,4643316⟩,⟨false,4658855⟩⟩, ⟨⟨true,510109⟩,⟨true,508079⟩⟩,
        ⟨⟨false,55817⟩,⟨false,56133⟩⟩, ⟨⟨true,6244⟩,⟨true,6121⟩⟩,
        ⟨⟨false,633⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3038472875006⟩,⟨false,3039417898697⟩⟩,
        ⟨⟨true,321986828868⟩,⟨true,321730638974⟩⟩,
        ⟨⟨false,34275441147⟩,⟨false,34319603758⟩⟩, ⟨⟨true,3679677925⟩,⟨true,3673111722⟩⟩,
        ⟨⟨false,395858279⟩,⟨false,396766413⟩⟩, ⟨⟨true,43013247⟩,⟨true,42892753⟩⟩,
        ⟨⟨false,4671345⟩,⟨false,4686970⟩⟩, ⟨⟨true,513215⟩,⟨true,511171⟩⟩,
        ⟨⟨false,56160⟩,⟨false,56479⟩⟩, ⟨⟨true,6281⟩,⟨true,6159⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3970810877144⟩,⟨false,3971990120403⟩⟩, [
        ⟨⟨false,3950494943562⟩,⟨false,3951685730745⟩⟩,
        ⟨⟨true,397269885685⟩,⟨true,396946478972⟩⟩,
        ⟨⟨false,40483598487⟩,⟨false,40537317902⟩⟩, ⟨⟨true,4193307710⟩,⟨true,4185609605⟩⟩,
        ⟨⟨false,438137306⟩,⟨false,439168247⟩⟩, ⟨⟨true,46507271⟩,⟨true,46374111⟩⟩,
        ⟨⟨false,4957000⟩,⟨false,4973903⟩⟩, ⟨⟨true,536656⟩,⟨true,534463⟩⟩,
        ⟨⟨false,58020⟩,⟨false,58397⟩⟩, ⟨⟨true,6458⟩,⟨true,6284⟩⟩,
        ⟨⟨false,624⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3970810877144⟩,⟨false,3971990120403⟩⟩,
        ⟨⟨true,399370395606⟩,⟨true,399047058751⟩⟩,
        ⟨⟨false,40703491641⟩,⟨false,40757321068⟩⟩, ⟨⟨true,4216607151⟩,⟨true,4208884981⟩⟩,
        ⟨⟨false,440625367⟩,⟨false,441660214⟩⟩, ⟨⟨true,46776131⟩,⟨true,46642401⟩⟩,
        ⟨⟨false,4986148⟩,⟨false,5003134⟩⟩, ⟨⟨true,539855⟩,⟨true,537649⟩⟩,
        ⟨⟨false,58370⟩,⟨false,58749⟩⟩, ⟨⟨true,6495⟩,⟨true,6322⟩⟩,
        ⟨⟨false,631⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4642107264723⟩,⟨false,4643429741288⟩⟩, [
        ⟨⟨false,4620220272421⟩,⟨false,4621555961911⟩⟩,
        ⟨⟨true,443040982336⟩,⟨true,442673399671⟩⟩,
        ⟨⟨false,43617587316⟩,⟨false,43676765388⟩⟩, ⟨⟨true,4409452986⟩,⟨true,4401206462⟩⟩,
        ⟨⟨false,453023011⟩,⟨false,454104177⟩⟩, ⟨⟨true,47543073⟩,⟨true,47405515⟩⟩,
        ⟨⟨false,5028699⟩,⟨false,5045995⟩⟩, ⟨⟨true,541711⟩,⟨true,539445⟩⟩,
        ⟨⟨false,58345⟩,⟨false,58772⟩⟩, ⟨⟨true,6507⟩,⟨true,6284⟩⟩,
        ⟨⟨false,608⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4642107264723⟩,⟨false,4643429741288⟩⟩,
        ⟨⟨true,445249543195⟩,⟨true,444882058053⟩⟩,
        ⟨⟨false,43844942718⟩,⟨false,43904235097⟩⟩, ⟨⟨true,4433270228⟩,⟨true,4424998896⟩⟩,
        ⟨⟨false,455547024⟩,⟨false,456632174⟩⟩, ⟨⟨true,47814449⟩,⟨true,47676312⟩⟩,
        ⟨⟨false,5058019⟩,⟨false,5075405⟩⟩, ⟨⟨true,544923⟩,⟨true,542641⟩⟩,
        ⟨⟨false,58697⟩,⟨false,59125⟩⟩, ⟨⟨true,6544⟩,⟨true,6322⟩⟩,
        ⟨⟨false,615⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5121461728349⟩,⟨false,5122868363078⟩⟩, [
        ⟨⟨false,5098882151934⟩,⟨false,5100302989992⟩⟩,
        ⟨⟨true,468707049242⟩,⟨true,468310398410⟩⟩,
        ⟨⟨false,44999269876⟩,⟨false,45061390548⟩⟩, ⟨⟨true,4484606491⟩,⟨true,4476122774⟩⟩,
        ⟨⟨false,457108827⟩,⟨false,458207355⟩⟩, ⟨⟨true,47768374⟩,⟨true,47629588⟩⟩,
        ⟨⟨false,5041038⟩,⟨false,5058448⟩⟩, ⟨⟨true,542422⟩,⟨true,540107⟩⟩,
        ⟨⟨false,58359⟩,⟨false,58834⟩⟩, ⟨⟨true,6539⟩,⟨true,6268⟩⟩,
        ⟨⟨false,592⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5121461728349⟩,⟨false,5122868363078⟩⟩,
        ⟨⟨true,470953148435⟩,⟨true,470556609494⟩⟩,
        ⟨⟨false,45228673355⟩,⟨false,45290909771⟩⟩, ⟨⟨true,4508536264⟩,⟨true,4500027533⟩⟩,
        ⟨⟨false,459639029⟩,⟨false,460741569⟩⟩, ⟨⟨true,48040098⟩,⟨true,47900727⟩⟩,
        ⟨⟨false,5070377⟩,⟨false,5087877⟩⟩, ⟨⟨true,545637⟩,⟨true,543303⟩⟩,
        ⟨⟨false,58711⟩,⟨false,59187⟩⟩, ⟨⟨true,6576⟩,⟨true,6306⟩⟩,
        ⟨⟨false,599⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5460931245478⟩,⟨false,5462384662368⟩⟩, [
        ⟨⟨false,5438092879813⟩,⟨false,5439561025996⟩⟩,
        ⟨⟨true,481878878781⟩,⟨true,481463023517⟩⟩,
        ⟨⟨false,45515381298⟩,⟨false,45578972189⟩⟩, ⟨⟨true,4505178519⟩,⟨true,4496606588⟩⟩,
        ⟨⟨false,457930517⟩,⟨false,459033870⟩⟩, ⟨⟨true,47801929⟩,⟨true,47662866⟩⟩,
        ⟨⟨false,5042375⟩,⟨false,5059844⟩⟩, ⟨⟨true,542502⟩,⟨true,540138⟩⟩,
        ⟨⟨false,58343⟩,⟨false,58866⟩⟩, ⟨⟨true,6571⟩,⟨true,6252⟩⟩,
        ⟨⟨false,576⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5460931245478⟩,⟨false,5462384662368⟩⟩,
        ⟨⟨true,484135243314⟩,⟨true,483719505502⟩⟩,
        ⟨⟨false,45745196794⟩,⟨false,45808903836⟩⟩, ⟨⟨true,4529125025⟩,⟨true,4520528042⟩⟩,
        ⟨⟨false,460461401⟩,⟨false,461568771⟩⟩, ⟨⟨true,48073682⟩,⟨true,47934030⟩⟩,
        ⟨⟨false,5071715⟩,⟨false,5089275⟩⟩, ⟨⟨true,545717⟩,⟨true,543334⟩⟩,
        ⟨⟨false,58695⟩,⟨false,59219⟩⟩, ⟨⟨true,6608⟩,⟨true,6290⟩⟩,
        ⟨⟨false,583⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5699353247288⟩,⟨false,5700830530256⟩⟩, [
        ⟨⟨false,5676444230515⟩,⟨false,5677936471849⟩⟩,
        ⟨⟨true,487593263958⟩,⟨true,487164626329⟩⟩,
        ⟨⟨false,45656113868⟩,⟨false,45720339274⟩⟩, ⟨⟨true,4508775113⟩,⟨true,4500178509⟩⟩,
        ⟨⟨false,458023374⟩,⟨false,459127637⟩⟩, ⟨⟨true,47804444⟩,⟨true,47665311⟩⟩,
        ⟨⟨false,5042417⟩,⟨false,5059935⟩⟩, ⟨⟨true,542534⟩,⟨true,540122⟩⟩,
        ⟨⟨false,58327⟩,⟨false,58898⟩⟩, ⟨⟨true,6603⟩,⟨true,6236⟩⟩,
        ⟨⟨false,560⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5699353247288⟩,⟨false,5700830530256⟩⟩,
        ⟨⟨true,489851420298⟩,⟨true,489422901372⟩⟩,
        ⟨⟨false,45885975983⟩,⟨false,45950317631⟩⟩, ⟨⟨true,4532722867⟩,⟨true,4524101201⟩⟩,
        ⟨⟨false,460554291⟩,⟨false,461662572⟩⟩, ⟨⟨true,48076199⟩,⟨true,47936475⟩⟩,
        ⟨⟨false,5071757⟩,⟨false,5089366⟩⟩, ⟨⟨true,545749⟩,⟨true,543318⟩⟩,
        ⟨⟨false,58679⟩,⟨false,59251⟩⟩, ⟨⟨true,6640⟩,⟨true,6274⟩⟩,
        ⟨⟨false,567⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5865424100614⟩,⟨false,5866911752594⟩⟩, [
        ⟨⟨false,5842506758534⟩,⟨false,5844009422903⟩⟩,
        ⟨⟨true,489096526244⟩,⟨true,488659291029⟩⟩,
        ⟨⟨false,45672619981⟩,⟨false,45737025064⟩⟩, ⟨⟨true,4508980218⟩,⟨true,4500380303⟩⟩,
        ⟨⟨false,458025970⟩,⟨false,459130327⟩⟩, ⟨⟨true,47804507⟩,⟨true,47665326⟩⟩,
        ⟨⟨false,5042401⟩,⟨false,5059967⟩⟩, ⟨⟨true,542566⟩,⟨true,540106⟩⟩,
        ⟨⟨false,58311⟩,⟨false,58930⟩⟩, ⟨⟨true,6635⟩,⟨true,6220⟩⟩,
        ⟨⟨false,544⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5865424100614⟩,⟨false,5866911752594⟩⟩,
        ⟨⟨true,491354784316⟩,⟨true,490917667795⟩⟩,
        ⟨⟨false,45902483415⟩,⟨false,45967004744⟩⟩, ⟨⟨true,4532927990⟩,⟨true,4524303010⟩⟩,
        ⟨⟨false,460556887⟩,⟨false,461665262⟩⟩, ⟨⟨true,48076262⟩,⟨true,47936490⟩⟩,
        ⟨⟨false,5071741⟩,⟨false,5089398⟩⟩, ⟨⟨true,545781⟩,⟨true,543302⟩⟩,
        ⟨⟨false,58663⟩,⟨false,59283⟩⟩, ⟨⟨true,6672⟩,⟨true,6258⟩⟩,
        ⟨⟨false,551⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5980142731410⟩,⟨false,5981637504106⟩⟩, [
        ⟨⟨false,5957222269449⟩,⟨false,5958732081873⟩⟩,
        ⟨⟨true,488415640833⟩,⟨true,487972536392⟩⟩,
        ⟨⟨false,45678792692⟩,⟨false,45743276899⟩⟩, ⟨⟨true,4508917106⟩,⟨true,4500315990⟩⟩,
        ⟨⟨false,458026642⟩,⟨false,459131062⟩⟩, ⟨⟨true,47804520⟩,⟨true,47665291⟩⟩,
        ⟨⟨false,5042385⟩,⟨false,5059999⟩⟩, ⟨⟨true,542583⟩,⟨true,540075⟩⟩,
        ⟨⟨false,58295⟩,⟨false,58962⟩⟩, ⟨⟨true,6652⟩,⟨true,6189⟩⟩,
        ⟨⟨false,528⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5980142731410⟩,⟨false,5981637504106⟩⟩,
        ⟨⟨true,490673866909⟩,⟨true,490230881440⟩⟩,
        ⟨⟨false,45908656477⟩,⟨false,45973256930⟩⟩, ⟨⟨true,4532864875⟩,⟨true,4524238690⟩⟩,
        ⟨⟨false,460557559⟩,⟨false,461665997⟩⟩, ⟨⟨true,48076275⟩,⟨true,47936455⟩⟩,
        ⟨⟨false,5071725⟩,⟨false,5089430⟩⟩, ⟨⟨true,545798⟩,⟨true,543271⟩⟩,
        ⟨⟨false,58647⟩,⟨false,59315⟩⟩, ⟨⟨true,6689⟩,⟨true,6227⟩⟩,
        ⟨⟨false,535⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6058732651629⟩,⟨false,6060235600965⟩⟩, [
        ⟨⟨false,6035794061769⟩,⟨false,6037312128320⟩⟩,
        ⟨⟨true,486766487921⟩,⟨true,486319311242⟩⟩,
        ⟨⟨false,45714885049⟩,⟨false,45779531492⟩⟩, ⟨⟨true,4508096922⟩,⟨true,4499490132⟩⟩,
        ⟨⟨false,458045893⟩,⟨false,459150519⟩⟩, ⟨⟨true,47804078⟩,⟨true,47664798⟩⟩,
        ⟨⟨false,5042375⟩,⟨false,5060037⟩⟩, ⟨⟨true,542599⟩,⟨true,540043⟩⟩,
        ⟨⟨false,58279⟩,⟨false,58994⟩⟩, ⟨⟨true,6668⟩,⟨true,6157⟩⟩,
        ⟨⟨false,512⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6058732651629⟩,⟨false,6060235600965⟩⟩,
        ⟨⟨true,489024301915⟩,⟨true,488577245238⟩⟩,
        ⟨⟨false,45944758512⟩,⟨false,46009521201⟩⟩, ⟨⟨true,4532044456⟩,⟨true,4523412599⟩⟩,
        ⟨⟨false,460576818⟩,⟨false,461685462⟩⟩, ⟨⟨true,48075833⟩,⟨true,47935961⟩⟩,
        ⟨⟨false,5071715⟩,⟨false,5089468⟩⟩, ⟨⟨true,545814⟩,⟨true,543239⟩⟩,
        ⟨⟨false,58631⟩,⟨false,59347⟩⟩, ⟨⟨true,6705⟩,⟨true,6195⟩⟩,
        ⟨⟨false,519⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6112127729114⟩,⟨false,6113638491405⟩⟩, [
        ⟨⟨false,6089153741779⟩,⟨false,6090679711839⟩⟩,
        ⟨⟨true,484839758773⟩,⟨true,484389718742⟩⟩,
        ⟨⟨false,45785466905⟩,⟨false,45850308937⟩⟩, ⟨⟨true,4505474801⟩,⟨true,4496857345⟩⟩,
        ⟨⟨false,458144594⟩,⟨false,459249807⟩⟩, ⟨⟨true,47800336⟩,⟨true,47660985⟩⟩,
        ⟨⟨false,5042496⟩,⟨false,5060206⟩⟩, ⟨⟨true,542615⟩,⟨true,540011⟩⟩,
        ⟨⟨false,58263⟩,⟨false,59026⟩⟩, ⟨⟨true,6684⟩,⟨true,6125⟩⟩,
        ⟨⟨false,496⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6112127729114⟩,⟨false,6113638491405⟩⟩,
        ⟨⟨true,487096257739⟩,⟨true,486646339376⟩⟩,
        ⟨⟨false,46015389885⟩,⟨false,46080348156⟩⟩, ⟨⟨true,4529420447⟩,⟨true,4520777920⟩⟩,
        ⟨⟨false,460675591⟩,⟨false,461784822⟩⟩, ⟨⟨true,48072089⟩,⟨true,47932147⟩⟩,
        ⟨⟨false,5071836⟩,⟨false,5089638⟩⟩, ⟨⟨true,545830⟩,⟨true,543207⟩⟩,
        ⟨⟨false,58615⟩,⟨false,59379⟩⟩, ⟨⟨true,6721⟩,⟨true,6163⟩⟩,
        ⟨⟨false,503⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6148105733772⟩,⟨false,6149623292886⟩⟩, [
        ⟨⟨false,6125084016596⟩,⟨false,6126616867418⟩⟩,
        ⟨⟨true,482996808832⟩,⟨true,482544732284⟩⟩,
        ⟨⟨false,45880680044⟩,⟨false,45945717188⟩⟩, ⟨⟨true,4500520310⟩,⟨true,4491888300⟩⟩,
        ⟨⟨false,458404201⟩,⟨false,459510448⟩⟩, ⟨⟨true,47786663⟩,⟨true,47647197⟩⟩,
        ⟨⟨false,5043199⟩,⟨false,5060962⟩⟩, ⟨⟨true,542600⟩,⟨true,539948⟩⟩,
        ⟨⟨false,58247⟩,⟨false,59058⟩⟩, ⟨⟨true,6700⟩,⟨true,6093⟩⟩,
        ⟨⟨false,480⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6148105733772⟩,⟨false,6149623292886⟩⟩,
        ⟨⟨true,485250824243⟩,⟨true,484798871275⟩⟩,
        ⟨⟨false,46110733174⟩,⟨false,46175886562⟩⟩, ⟨⟨true,4524459089⟩,⟨true,4515802001⟩⟩,
        ⟨⟨false,460935563⟩,⟨false,462045831⟩⟩, ⟨⟨true,48058395⟩,⟨true,47918339⟩⟩,
        ⟨⟨false,5072542⟩,⟨false,5090395⟩⟩, ⟨⟨true,545815⟩,⟨true,543144⟩⟩,
        ⟨⟨false,58599⟩,⟨false,59411⟩⟩, ⟨⟨true,6737⟩,⟨true,6131⟩⟩,
        ⟨⟨false,487⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6172147944804⟩,⟨false,6173671077373⟩⟩, [
        ⟨⟨false,6149072752633⟩,⟨false,6150611245816⟩⟩,
        ⟨⟨true,481400583838⟩,⟨true,480947046339⟩⟩,
        ⟨⟨false,45987351703⟩,⟨false,46052565875⟩⟩, ⟨⟨true,4493360746⟩,⟨true,4484711761⟩⟩,
        ⟨⟨false,458886781⟩,⟨false,459994544⟩⟩, ⟨⟨true,47754017⟩,⟨true,47614382⟩⟩,
        ⟨⟨false,5045397⟩,⟨false,5063215⟩⟩, ⟨⟨true,542473⟩,⟨true,539772⟩⟩,
        ⟨⟨false,58233⟩,⟨false,59092⟩⟩, ⟨⟨true,6716⟩,⟨true,6061⟩⟩,
        ⟨⟨false,464⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6172147944804⟩,⟨false,6173671077373⟩⟩,
        ⟨⟨true,483651010220⟩,⟨true,483197598125⟩⟩,
        ⟨⟨false,46217646759⟩,⟨false,46282977218⟩⟩, ⟨⟨true,4517283145⟩,⟨true,4508609073⟩⟩,
        ⟨⟨false,461419259⟩,⟨false,462531042⟩⟩, ⟨⟨true,48025674⟩,⟨true,47885446⟩⟩,
        ⟨⟨false,5074745⟩,⟨false,5092653⟩⟩, ⟨⟨true,545688⟩,⟨true,542968⟩⟩,
        ⟨⟨false,58585⟩,⟨false,59445⟩⟩, ⟨⟨true,6753⟩,⟨true,6099⟩⟩,
        ⟨⟨false,471⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6188081519247⟩,⟨false,6189609034098⟩⟩, [
        ⟨⟨false,6164952823992⟩,⟨false,6166495751438⟩⟩,
        ⟨⟨true,480100769411⟩,⟨true,479646169509⟩⟩,
        ⟨⟨false,46094048164⟩,⟨false,46159414338⟩⟩, ⟨⟨true,4484577086⟩,⟨true,4475910376⟩⟩,
        ⟨⟨false,459611964⟩,⟨false,460721628⟩⟩, ⟨⟨true,47693995⟩,⟨true,47554125⟩⟩,
        ⟨⟨false,5050358⟩,⟨false,5068244⟩⟩, ⟨⟨true,542081⟩,⟨true,539331⟩⟩,
        ⟨⟨false,58244⟩,⟨false,59151⟩⟩, ⟨⟨true,6732⟩,⟨true,6029⟩⟩,
        ⟨⟨false,448⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6188081519247⟩,⟨false,6189609034098⟩⟩,
        ⟨⟨true,482346791171⟩,⟨true,481892318347⟩⟩,
        ⟨⟨false,46324706870⟩,⟨false,46390189412⟩⟩, ⟨⟨true,4508469374⟩,⟨true,4499777555⟩⟩,
        ⟨⟨false,462146943⟩,⟨false,463260628⟩⟩, ⟨⟨true,47965445⟩,⟨true,47824980⟩⟩,
        ⟨⟨false,5079724⟩,⟨false,5097699⟩⟩, ⟨⟨true,545295⟩,⟨true,542527⟩⟩,
        ⟨⟨false,58596⟩,⟨false,59505⟩⟩, ⟨⟨true,6769⟩,⟨true,6067⟩⟩,
        ⟨⟨false,455⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6198554094739⟩,⟨false,6200084945737⟩⟩, [
        ⟨⟨false,6175375867713⟩,⟨false,6176922167902⟩⟩,
        ⟨⟨true,479087387188⟩,⟨true,478632000352⟩⟩,
        ⟨⟨false,46192775832⟩,⟨false,46258267847⟩⟩, ⟨⟨true,4474938809⟩,⟨true,4466254912⟩⟩,
        ⟨⟨false,460554843⟩,⟨false,461666664⟩⟩, ⟨⟨true,47601590⟩,⟨true,47461417⟩⟩,
        ⟨⟨false,5059413⟩,⟨false,5077377⟩⟩, ⟨⟨true,541210⟩,⟨true,538410⟩⟩,
        ⟨⟨false,58307⟩,⟨false,59264⟩⟩, ⟨⟨true,6748⟩,⟨true,5997⟩⟩,
        ⟨⟨false,432⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6198554094739⟩,⟨false,6200084945737⟩⟩,
        ⟨⟨true,481328573313⟩,⟨true,480873314784⟩⟩,
        ⟨⟨false,46423907587⟩,⟨false,46489516109⟩⟩, ⟨⟨true,4498784722⟩,⟨true,4490075686⟩⟩,
        ⟨⟨false,463094377⟩,⟨false,464210227⟩⟩, ⟨⟨true,47872587⟩,⟨true,47731823⟩⟩,
        ⟨⟨false,5088822⟩,⟨false,5106876⟩⟩, ⟨⟨true,544420⟩,⟨true,541603⟩⟩,
        ⟨⟨false,58661⟩,⟨false,59618⟩⟩, ⟨⟨true,6785⟩,⟨true,6035⟩⟩,
        ⟨⟨false,439⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6205380550199⟩,⟨false,6206913875102⟩⟩, [
        ⟨⟨false,6182159034300⟩,⟨false,6183707832455⟩⟩,
        ⟨⟨true,478323195079⟩,⟨true,477867227781⟩⟩,
        ⟨⟨false,46279002248⟩,⟨false,46344595637⟩⟩, ⟨⟨true,4465194622⟩,⟨true,4456494921⟩⟩,
        ⟨⟨false,461657701⟩,⟨false,462771825⟩⟩, ⟨⟨true,47476592⟩,⟨true,47336064⟩⟩,
        ⟨⟨false,5073583⟩,⟨false,5091636⟩⟩, ⟨⟨true,539618⟩,⟨true,536767⟩⟩,
        ⟨⟨false,58468⟩,⟨false,59474⟩⟩, ⟨⟨true,6751⟩,⟨true,5952⟩⟩,
        ⟨⟨false,416⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6205380550199⟩,⟨false,6206913875102⟩⟩,
        ⟨⟨true,480559489135⟩,⟨true,480103650833⟩⟩,
        ⟨⟨false,46510687702⟩,⟨false,46576397774⟩⟩, ⟨⟨true,4488977766⟩,⟨true,4480252883⟩⟩,
        ⟨⟨false,464204361⟩,⟨false,465322524⟩⟩, ⟨⟨true,47746778⟩,⟨true,47605658⟩⟩,
        ⟨⟨false,5103085⟩,⟨false,5121228⟩⟩, ⟨⟨true,542821⟩,⟨true,539951⟩⟩,
        ⟨⟨false,58823⟩,⟨false,59828⟩⟩, ⟨⟨true,6788⟩,⟨true,5990⟩⟩,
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
    ⟨true, ⟨⟨false,5788331650720⟩,⟨false,5795330475429⟩⟩, [
        ⟨⟨false,5750910126443⟩,⟨false,5757917015437⟩⟩,
        ⟨⟨true,655375301321⟩,⟨true,654054598942⟩⟩,
        ⟨⟨false,74486079496⟩,⟨false,74696923143⟩⟩, ⟨⟨true,8525060965⟩,⟨true,8494034785⟩⟩,
        ⟨⟨false,969893467⟩,⟨false,974243983⟩⟩, ⟨⟨true,111482321⟩,⟨true,110891317⟩⟩,
        ⟨⟨false,12694800⟩,⟨false,12773342⟩⟩, ⟨⟨true,1465406⟩,⟨true,1455111⟩⟩,
        ⟨⟨false,166980⟩,⟨false,168343⟩⟩, ⟨⟨true,19376⟩,⟨true,19172⟩⟩,
        ⟨⟨false,2181⟩,⟨false,2257⟩⟩, ⟨⟨true,283⟩,⟨true,229⟩⟩], [
        ⟨⟨false,5788331650720⟩,⟨false,5795330475429⟩⟩,
        ⟨⟨true,659645288430⟩,⟨true,658322004944⟩⟩,
        ⟨⟨false,74973358342⟩,⟨false,75184901562⟩⟩, ⟨⟨true,8580900598⟩,⟨true,8549747552⟩⟩,
        ⟨⟨false,976271508⟩,⟨false,980641981⟩⟩, ⟨⟨true,112216323⟩,⟨true,111622399⟩⟩,
        ⟨⟨false,12778706⟩,⟨false,12857655⟩⟩, ⟨⟨true,1475104⟩,⟨true,1464749⟩⟩,
        ⟨⟨false,168089⟩,⟨false,169458⟩⟩, ⟨⟨true,19506⟩,⟨true,19299⟩⟩,
        ⟨⟨false,2196⟩,⟨false,2268⟩⟩, ⟨⟨true,284⟩,⟨true,230⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9415186882928⟩,⟨false,9426032463952⟩⟩, [
        ⟨⟨false,9359933430844⟩,⟨false,9370795680286⟩⟩,
        ⟨⟨true,1013773185556⟩,⟨true,1011757046430⟩⟩,
        ⟨⟨false,110002686099⟩,⟨false,110314175092⟩⟩,
        ⟨⟨true,12070978731⟩,⟨true,12026750198⟩⟩, ⟨⟨false,1321893184⟩,⟨false,1327882133⟩⟩,
        ⟨⟨true,146811984⟩,⟨true,146024685⟩⟩, ⟨⟨false,16207375⟩,⟨false,16308897⟩⟩,
        ⟨⟨true,1819823⟩,⟨true,1806857⟩⟩, ⟨⟨false,202245⟩,⟨false,203941⟩⟩,
        ⟨⟨true,22977⟩,⟨true,22694⟩⟩, ⟨⟨false,2513⟩,⟨false,2641⟩⟩, ⟨⟨true,347⟩,⟨true,238⟩⟩], [
        ⟨⟨false,9415186882928⟩,⟨false,9426032463952⟩⟩,
        ⟨⟨true,1019817611536⟩,⟨true,1017798147401⟩⟩,
        ⟨⟨false,110666697317⟩,⟨false,110979121794⟩⟩,
        ⟨⟨true,12144498247⟩,⟨true,12100102914⟩⟩, ⟨⟨false,1330034857⟩,⟨false,1336049425⟩⟩,
        ⟨⟨true,147723337⟩,⟨true,146932384⟩⟩, ⟨⟨false,16308994⟩,⟨false,16411021⟩⟩,
        ⟨⟨true,1831311⟩,⟨true,1818276⟩⟩, ⟨⟨false,203534⟩,⟨false,205237⟩⟩,
        ⟨⟨true,23127⟩,⟨true,22839⟩⟩, ⟨⟨false,2531⟩,⟨false,2652⟩⟩, ⟨⟨true,348⟩,⟨true,239⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11667003277058⟩,⟨false,11679902994826⟩⟩, [
        ⟨⟨false,11603707376776⟩,⟨false,11616630145931⟩⟩,
        ⟨⟨true,1203525882175⟩,⟨true,1201150310232⟩⟩,
        ⟨⟨false,126029002882⟩,⟨false,126386897614⟩⟩,
        ⟨⟨true,13435765986⟩,⟨true,13386219299⟩⟩, ⟨⟨false,1437491428⟩,⟨false,1444052280⟩⟩,
        ⟨⟨true,156723868⟩,⟨true,155877408⟩⟩, ⟨⟨false,17049067⟩,⟨false,17156577⟩⟩,
        ⟨⟨true,1892497⟩,⟨true,1878908⟩⟩, ⟨⟨false,208408⟩,⟨false,210204⟩⟩,
        ⟨⟨true,23537⟩,⟨true,23201⟩⟩, ⟨⟨false,2533⟩,⟨false,2713⟩⟩, ⟨⟨true,379⟩,⟨true,222⟩⟩], [
        ⟨⟨false,11667003277058⟩,⟨false,11679902994826⟩⟩,
        ⟨⟨true,1210252683677⟩,⟨true,1207873635237⟩⟩,
        ⟨⟨false,126751025347⟩,⟨false,127109928411⟩⟩,
        ⟨⟨true,13514241403⟩,⟨true,13464516500⟩⟩, ⟨⟨false,1446055512⟩,⟨false,1452643401⟩⟩,
        ⟨⟨true,157671550⟩,⟨true,156821277⟩⟩, ⟨⟨false,17153789⟩,⟨false,17261820⟩⟩,
        ⟨⟨true,1904253⟩,⟨true,1890593⟩⟩, ⟨⟨false,209720⟩,⟨false,211523⟩⟩,
        ⟨⟨true,23690⟩,⟨true,23347⟩⟩, ⟨⟨false,2551⟩,⟨false,2724⟩⟩, ⟨⟨true,380⟩,⟨true,223⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13052360179297⟩,⟨false,13066318132706⟩⟩, [
        ⟨⟨false,12985691755432⟩,⟨false,12999676746968⟩⟩,
        ⟨⟨true,1299916608271⟩,⟨true,1297358115149⟩⟩,
        ⟨⟨false,132751459277⟩,⟨false,133129923828⟩⟩,
        ⟨⟨true,13909201549⟩,⟨true,13857653773⟩⟩, ⟨⟨false,1470669380⟩,⟨false,1477411283⟩⟩,
        ⟨⟨true,159082545⟩,⟨true,158220368⟩⟩, ⟨⟨false,17215058⟩,⟨false,17323922⟩⟩,
        ⟨⟨true,1904422⟩,⟨true,1890691⟩⟩, ⟨⟨false,209225⟩,⟨false,211079⟩⟩,
        ⟨⟨true,23621⟩,⟨true,23236⟩⟩, ⟨⟨false,2517⟩,⟨false,2745⟩⟩, ⟨⟨true,411⟩,⟨true,206⟩⟩], [
        ⟨⟨false,13052360179297⟩,⟨false,13066318132706⟩⟩,
        ⟨⟨true,1306879921437⟩,⟨true,1304317950833⟩⟩,
        ⟨⟨false,133490126665⟩,⟨false,133869619783⟩⟩,
        ⟨⟨true,13988855293⟩,⟨true,13937126423⟩⟩, ⟨⟨false,1479316751⟩,⟨false,1486085997⟩⟩,
        ⟨⟨true,160036176⟩,⟨true,159170158⟩⟩, ⟨⟨false,17320200⟩,⟨false,17429591⟩⟩,
        ⟨⟨true,1916210⟩,⟨true,1902406⟩⟩, ⟨⟨false,210541⟩,⟨false,212399⟩⟩,
        ⟨⟨true,23775⟩,⟨true,23383⟩⟩, ⟨⟨false,2535⟩,⟨false,2756⟩⟩, ⟨⟨true,412⟩,⟨true,207⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13896892564449⟩,⟨false,13911370418832⟩⟩, [
        ⟨⟨false,13828949034167⟩,⟨false,13843456091020⟩⟩,
        ⟨⟨true,1346164824679⟩,⟨true,1343514493403⟩⟩,
        ⟨⟨false,135293221186⟩,⟨false,135680326430⟩⟩,
        ⟨⟨true,14050678904⟩,⟨true,13998448398⟩⟩, ⟨⟨false,1478512472⟩,⟨false,1485304124⟩⟩,
        ⟨⟨true,159525288⟩,⟨true,158659625⟩⟩, ⟨⟨false,17239770⟩,⟨false,17348900⟩⟩,
        ⟨⟨true,1905860⟩,⟨true,1892067⟩⟩, ⟨⟨false,209279⟩,⟨false,211186⟩⟩,
        ⟨⟨true,23653⟩,⟨true,23220⟩⟩, ⟨⟨false,2501⟩,⟨false,2777⟩⟩, ⟨⟨true,443⟩,⟨true,190⟩⟩], [
        ⟨⟨false,13896892564449⟩,⟨false,13911370418832⟩⟩,
        ⟨⟨true,1353198752347⟩,⟨true,1350544960556⟩⟩,
        ⟨⟨false,136035823180⟩,⟨false,136423961926⟩⟩,
        ⟨⟨true,14130553628⟩,⟨true,14078141417⟩⟩, ⟨⟨false,1487172249⟩,⟨false,1493991296⟩⟩,
        ⟨⟨true,160479626⟩,⟨true,159610114⟩⟩, ⟨⟨false,17344952⟩,⟨false,17454611⟩⟩,
        ⟨⟨true,1917651⟩,⟨true,1903787⟩⟩, ⟨⟨false,210595⟩,⟨false,212506⟩⟩,
        ⟨⟨true,23807⟩,⟨true,23367⟩⟩, ⟨⟨false,2519⟩,⟨false,2788⟩⟩, ⟨⟨true,444⟩,⟨true,191⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14407041378001⟩,⟨false,14421757686655⟩⟩, [
        ⟨⟨false,14338688543209⟩,⟨false,14353435066132⟩⟩,
        ⟨⟨true,1366482477956⟩,⟨true,1363786354179⟩⟩,
        ⟨⟨false,136108799513⟩,⟨false,136499259005⟩⟩,
        ⟨⟨true,14084052994⟩,⟨true,14031622360⟩⟩, ⟨⟨false,1479875727⟩,⟨false,1486678343⟩⟩,
        ⟨⟨true,159582433⟩,⟨true,158716165⟩⟩, ⟨⟨false,17242115⟩,⟨false,17351318⟩⟩,
        ⟨⟨true,1905986⟩,⟨true,1892143⟩⟩, ⟨⟨false,209263⟩,⟨false,211218⟩⟩,
        ⟨⟨true,23685⟩,⟨true,23204⟩⟩, ⟨⟨false,2485⟩,⟨false,2809⟩⟩, ⟨⟨true,475⟩,⟨true,174⟩⟩], [
        ⟨⟨false,14407041378001⟩,⟨false,14421757686655⟩⟩,
        ⟨⟨true,1373533045341⟩,⟨true,1370833469748⟩⟩,
        ⟨⟨false,136852085664⟩,⟨false,137243579675⟩⟩,
        ⟨⟨true,14163956203⟩,⟨true,14111343761⟩⟩, ⟨⟨false,1488536695⟩,⟨false,1495366707⟩⟩,
        ⟨⟨true,160536820⟩,⟨true,159666706⟩⟩, ⟨⟨false,17347300⟩,⟨false,17457031⟩⟩,
        ⟨⟨true,1917777⟩,⟨true,1903863⟩⟩, ⟨⟨false,210579⟩,⟨false,212538⟩⟩,
        ⟨⟨true,23839⟩,⟨true,23351⟩⟩, ⟨⟨false,2503⟩,⟨false,2820⟩⟩, ⟨⟨true,476⟩,⟨true,175⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14712395221077⟩,⟨false,14727209032474⟩⟩, [
        ⟨⟨false,14643945820542⟩,⟨false,14658790224478⟩⟩,
        ⟨⟨true,1374050101308⟩,⟨true,1371331031000⟩⟩,
        ⟨⟨false,136300954787⟩,⟨false,136692542731⟩⟩,
        ⟨⟨true,14089122967⟩,⟨true,14036647981⟩⟩, ⟨⟨false,1480010196⟩,⟨false,1486814442⟩⟩,
        ⟨⟨true,159586176⟩,⟨true,158719816⟩⟩, ⟨⟨false,17242192⟩,⟨false,17351447⟩⟩,
        ⟨⟨true,1906018⟩,⟨true,1892127⟩⟩, ⟨⟨false,209247⟩,⟨false,211250⟩⟩,
        ⟨⟨true,23717⟩,⟨true,23188⟩⟩, ⟨⟨false,2469⟩,⟨false,2841⟩⟩, ⟨⟨true,507⟩,⟨true,158⟩⟩], [
        ⟨⟨false,14712395221077⟩,⟨false,14727209032474⟩⟩,
        ⟨⟨true,1381103192001⟩,⟨true,1378380671948⟩⟩,
        ⟨⟨false,137044308513⟩,⟨false,137436931132⟩⟩,
        ⟨⟨true,14169028030⟩,⟨true,14116371227⟩⟩, ⟨⟨false,1488671216⟩,⟨false,1495502857⟩⟩,
        ⟨⟨true,160540565⟩,⟨true,159670360⟩⟩, ⟨⟨false,17347377⟩,⟨false,17457160⟩⟩,
        ⟨⟨true,1917809⟩,⟨true,1903847⟩⟩, ⟨⟨false,210563⟩,⟨false,212570⟩⟩,
        ⟨⟨true,23871⟩,⟨true,23335⟩⟩, ⟨⟨false,2487⟩,⟨false,2852⟩⟩, ⟨⟨true,508⟩,⟨true,159⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14893502470369⟩,⟨false,14908347301316⟩⟩, [
        ⟨⟨false,14825042958778⟩,⟨false,14839918460222⟩⟩,
        ⟨⟨true,1375796134810⟩,⟨true,1373065302833⟩⟩,
        ⟨⟨false,136320971009⟩,⟨false,136712813159⟩⟩,
        ⟨⟨true,14089381948⟩,⟨true,14036902140⟩⟩, ⟨⟨false,1480013587⟩,⟨false,1486817956⟩⟩,
        ⟨⟨true,159586252⟩,⟨true,158719843⟩⟩, ⟨⟨false,17242176⟩,⟨false,17351479⟩⟩,
        ⟨⟨true,1906050⟩,⟨true,1892111⟩⟩, ⟨⟨false,209231⟩,⟨false,211282⟩⟩,
        ⟨⟨true,23749⟩,⟨true,23172⟩⟩, ⟨⟨false,2453⟩,⟨false,2873⟩⟩, ⟨⟨true,539⟩,⟨true,142⟩⟩], [
        ⟨⟨false,14893502470369⟩,⟨false,14908347301316⟩⟩,
        ⟨⟨true,1382849353776⟩,⟨true,1380115072089⟩⟩,
        ⟨⟨false,137064326459⟩,⟨false,137457203288⟩⟩,
        ⟨⟨true,14169287037⟩,⟨true,14116625411⟩⟩, ⟨⟨false,1488674607⟩,⟨false,1495506372⟩⟩,
        ⟨⟨true,160540641⟩,⟨true,159670387⟩⟩, ⟨⟨false,17347361⟩,⟨false,17457192⟩⟩,
        ⟨⟨true,1917841⟩,⟨true,1903831⟩⟩, ⟨⟨false,210547⟩,⟨false,212602⟩⟩,
        ⟨⟨true,23903⟩,⟨true,23319⟩⟩, ⟨⟨false,2471⟩,⟨false,2884⟩⟩, ⟨⟨true,540⟩,⟨true,143⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14999932486093⟩,⟨false,15014794545663⟩⟩, [
        ⟨⟨false,14931470262041⟩,⟨false,14946363022973⟩⟩,
        ⟨⟨true,1375201448177⟩,⟨true,1372463915380⟩⟩,
        ⟨⟨false,136326323247⟩,⟨false,136718248786⟩⟩,
        ⟨⟨true,14089327724⟩,⟨true,14036846688⟩⟩, ⟨⟨false,1480014158⟩,⟨false,1486818588⟩⟩,
        ⟨⟨true,159586265⟩,⟨true,158719808⟩⟩, ⟨⟨false,17242160⟩,⟨false,17351511⟩⟩,
        ⟨⟨true,1906067⟩,⟨true,1892080⟩⟩, ⟨⟨false,209215⟩,⟨false,211314⟩⟩,
        ⟨⟨true,23766⟩,⟨true,23141⟩⟩, ⟨⟨false,2437⟩,⟨false,2905⟩⟩, ⟨⟨true,556⟩,⟨true,111⟩⟩], [
        ⟨⟨false,14999932486093⟩,⟨false,15014794545663⟩⟩,
        ⟨⟨true,1382254639591⟩,⟨true,1379513657351⟩⟩,
        ⟨⟨false,137069678994⟩,⟨false,137462639217⟩⟩,
        ⟨⟨true,14169232808⟩,⟨true,14116569956⟩⟩, ⟨⟨false,1488675178⟩,⟨false,1495507004⟩⟩,
        ⟨⟨true,160540654⟩,⟨true,159670352⟩⟩, ⟨⟨false,17347345⟩,⟨false,17457224⟩⟩,
        ⟨⟨true,1917858⟩,⟨true,1903800⟩⟩, ⟨⟨false,210531⟩,⟨false,212634⟩⟩,
        ⟨⟨true,23920⟩,⟨true,23288⟩⟩, ⟨⟨false,2455⟩,⟨false,2916⟩⟩, ⟨⟨true,557⟩,⟨true,112⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15061902533388⟩,⟨false,15076784470260⟩⟩, [
        ⟨⟨false,14993426096769⟩,⟨false,15008338813066⟩⟩,
        ⟨⟨true,1373906634841⟩,⟨true,1371164760003⟩⟩,
        ⟨⟨false,136354581429⟩,⟨false,136746677203⟩⟩,
        ⟨⟨true,14088686243⟩,⟨true,14036199485⟩⟩, ⟨⟨false,1480029217⟩,⟨false,1486833862⟩⟩,
        ⟨⟨true,159585924⟩,⟨true,158719415⟩⟩, ⟨⟨false,17242147⟩,⟨false,17351547⟩⟩,
        ⟨⟨true,1906083⟩,⟨true,1892048⟩⟩, ⟨⟨false,209199⟩,⟨false,211346⟩⟩,
        ⟨⟨true,23782⟩,⟨true,23109⟩⟩, ⟨⟨false,2421⟩,⟨false,2937⟩⟩, ⟨⟨true,572⟩,⟨true,79⟩⟩], [
        ⟨⟨false,15061902533388⟩,⟨false,15076784470260⟩⟩,
        ⟨⟨true,1380959503581⟩,⟨true,1378214180216⟩⟩,
        ⟨⟨false,137097944759⟩,⟨false,137491075216⟩⟩,
        ⟨⟨true,14168591143⟩,⟨true,14115922569⟩⟩, ⟨⟨false,1488690241⟩,⟨false,1495522279⟩⟩,
        ⟨⟨true,160540313⟩,⟨true,159669958⟩⟩, ⟨⟨false,17347332⟩,⟨false,17457260⟩⟩,
        ⟨⟨true,1917874⟩,⟨true,1903768⟩⟩, ⟨⟨false,210515⟩,⟨false,212666⟩⟩,
        ⟨⟨true,23936⟩,⟨true,23256⟩⟩, ⟨⟨false,2439⟩,⟨false,2948⟩⟩, ⟨⟨true,573⟩,⟨true,80⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15097656519397⟩,⟨false,15112555771647⟩⟩, [
        ⟨⟨false,15029156105311⟩,⟨false,15044086215182⟩⟩,
        ⟨⟨true,1372609823070⟩,⟨true,1369865016361⟩⟩,
        ⟨⟨false,136402343932⟩,⟨false,136794634309⟩⟩,
        ⟨⟨true,14086901539⟩,⟨true,14034404457⟩⟩, ⟨⟨false,1480096813⟩,⟨false,1486902008⟩⟩,
        ⟨⟨true,159583353⟩,⟨true,158716770⟩⟩, ⟨⟨false,17242224⟩,⟨false,17351673⟩⟩,
        ⟨⟨true,1906099⟩,⟨true,1892016⟩⟩, ⟨⟨false,209183⟩,⟨false,211378⟩⟩,
        ⟨⟨true,23798⟩,⟨true,23077⟩⟩, ⟨⟨false,2405⟩,⟨false,2969⟩⟩, ⟨⟨true,588⟩,⟨true,47⟩⟩], [
        ⟨⟨false,15097656519397⟩,⟨false,15112555771647⟩⟩,
        ⟨⟨true,1379661795944⟩,⟨true,1376913541931⟩⟩,
        ⟨⟨false,137145741206⟩,⟨false,137539066271⟩⟩,
        ⟨⟨true,14166805135⟩,⟨true,14114126235⟩⟩, ⟨⟨false,1488757889⟩,⟨false,1495590476⟩⟩,
        ⟨⟨true,160537738⟩,⟨true,159667312⟩⟩, ⟨⟨false,17347409⟩,⟨false,17457386⟩⟩,
        ⟨⟨true,1917890⟩,⟨true,1903736⟩⟩, ⟨⟨false,210499⟩,⟨false,212698⟩⟩,
        ⟨⟨true,23952⟩,⟨true,23224⟩⟩, ⟨⟨false,2423⟩,⟨false,2980⟩⟩, ⟨⟨true,589⟩,⟨true,48⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15118097044090⟩,⟨false,15133009633503⟩⟩, [
        ⟨⟨false,15049568976849⟩,⟨false,15064512483942⟩⟩,
        ⟨⟨true,1371552960097⟩,⟨true,1368806127912⟩⟩,
        ⟨⟨false,136457460711⟩,⟨false,136849933250⟩⟩,
        ⟨⟨true,14084006041⟩,⟨true,14031495527⟩⟩, ⟨⟨false,1480250007⟩,⟨false,1487056145⟩⟩,
        ⟨⟨true,159575213⟩,⟨true,158708521⟩⟩, ⟨⟨false,17242638⟩,⟨false,17352138⟩⟩,
        ⟨⟨true,1906100⟩,⟨true,1891969⟩⟩, ⟨⟨false,209167⟩,⟨false,211410⟩⟩,
        ⟨⟨true,23814⟩,⟨true,23045⟩⟩, ⟨⟨false,2389⟩,⟨false,3001⟩⟩, ⟨⟨true,604⟩,⟨true,15⟩⟩], [
        ⟨⟨false,15118097044090⟩,⟨false,15133009633503⟩⟩,
        ⟨⟨true,1378603480298⟩,⟨true,1375853201898⟩⟩,
        ⟨⟨false,137200934854⟩,⟨false,137594442120⟩⟩,
        ⟨⟨true,14163905543⟩,⟨true,14111213201⟩⟩, ⟨⟨false,1488911302⟩,⟨false,1495744836⟩⟩,
        ⟨⟨true,160529584⟩,⟨true,159659054⟩⟩, ⟨⟨false,17347823⟩,⟨false,17457851⟩⟩,
        ⟨⟨true,1917891⟩,⟨true,1903689⟩⟩, ⟨⟨false,210483⟩,⟨false,212730⟩⟩,
        ⟨⟨true,23968⟩,⟨true,23192⟩⟩, ⟨⟨false,2407⟩,⟨false,3012⟩⟩, ⟨⟨true,605⟩,⟨true,16⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15129676403847⟩,⟨false,15144598550194⟩⟩, [
        ⟨⟨false,15061121942749⟩,⟨false,15076075045877⟩⟩,
        ⟨⟨true,1370775030398⟩,⟨true,1368026765530⟩⟩,
        ⟨⟨false,136510070616⟩,⟨false,136902698353⟩⟩,
        ⟨⟨true,14080432530⟩,⟨true,14027907491⟩⟩, ⟨⟨false,1480493785⟩,⟨false,1487301207⟩⟩,
        ⟨⟨true,159558530⟩,⟨true,158691688⟩⟩, ⟨⟨false,17243762⟩,⟨false,17353321⟩⟩,
        ⟨⟨true,1906045⟩,⟨true,1891864⟩⟩, ⟨⟨false,209151⟩,⟨false,211442⟩⟩,
        ⟨⟨true,23830⟩,⟨true,23013⟩⟩, ⟨⟨false,2373⟩,⟨false,3033⟩⟩, ⟨⟨true,620⟩,⟨false,17⟩⟩], [
        ⟨⟨false,15129676403847⟩,⟨false,15144598550194⟩⟩,
        ⟨⟨true,1377823757755⟩,⟨true,1375072047403⟩⟩,
        ⟨⟨false,137253667068⟩,⟨false,137647329622⟩⟩,
        ⟨⟨true,14160323652⟩,⟨true,14107616768⟩⟩, ⟨⟨false,1489155657⟩,⟨false,1495990476⟩⟩,
        ⟨⟨true,160512863⟩,⟨true,159642182⟩⟩, ⟨⟨false,17348950⟩,⟨false,17459035⟩⟩,
        ⟨⟨true,1917835⟩,⟨true,1903584⟩⟩, ⟨⟨false,210467⟩,⟨false,212762⟩⟩,
        ⟨⟨true,23984⟩,⟨true,23160⟩⟩, ⟨⟨false,2391⟩,⟨false,3044⟩⟩, ⟨⟨true,621⟩,⟨false,16⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15136176233681⟩,⟨false,15151104898464⟩⟩, [
        ⟨⟨false,15067599326550⟩,⟨false,15082558969955⟩⟩,
        ⟨⟨true,1370237542173⟩,⟨true,1367488268823⟩⟩,
        ⟨⟨false,136554800115⟩,⟨false,136947552585⟩⟩,
        ⟨⟨true,14076699380⟩,⟨true,14024160316⟩⟩, ⟨⟨false,1480806256⟩,⟨false,1487615172⟩⟩,
        ⟨⟨true,159532319⟩,⟨true,158665285⟩⟩, ⟨⟨false,17245947⟩,⟨false,17355567⟩⟩,
        ⟨⟨true,1905883⟩,⟨true,1891653⟩⟩, ⟨⟨false,209142⟩,⟨false,211482⟩⟩,
        ⟨⟨true,23846⟩,⟨true,22981⟩⟩, ⟨⟨false,2357⟩,⟨false,3065⟩⟩, ⟨⟨true,636⟩,⟨false,49⟩⟩], [
        ⟨⟨false,15136176233681⟩,⟨false,15151104898464⟩⟩,
        ⟨⟨true,1377284396097⟩,⟨true,1374531677387⟩⟩,
        ⟨⟨false,137298553380⟩,⟨false,137692340808⟩⟩,
        ⟨⟨true,14156577335⟩,⟨true,14103856403⟩⟩, ⟨⟨false,1489469238⟩,⟨false,1496305554⟩⟩,
        ⟨⟨true,160486560⟩,⟨true,159615686⟩⟩, ⟨⟨false,17351143⟩,⟨false,17461290⟩⟩,
        ⟨⟨true,1917673⟩,⟨true,1903372⟩⟩, ⟨⟨false,210458⟩,⟨false,212802⟩⟩,
        ⟨⟨true,24000⟩,⟨true,23128⟩⟩, ⟨⟨false,2375⟩,⟨false,3076⟩⟩, ⟨⟨true,637⟩,⟨false,48⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15139791533814⟩,⟨false,15154724482912⟩⟩, [
        ⟨⟨false,15071196992810⟩,⟨false,15086160930528⟩⟩,
        ⟨⟨true,1369882439205⟩,⟨true,1367132468463⟩⟩,
        ⟨⟨false,136589922804⟩,⟨false,136982771911⟩⟩,
        ⟨⟨true,14073218306⟩,⟨true,14020666689⟩⟩, ⟨⟨false,1481151981⟩,⟨false,1487962462⟩⟩,
        ⟨⟨true,159497930⟩,⟨true,158630669⟩⟩, ⟨⟨false,17249355⟩,⟨false,17359044⟩⟩,
        ⟨⟨true,1905564⟩,⟨true,1891284⟩⟩, ⟨⟨false,209151⟩,⟨false,211540⟩⟩,
        ⟨⟨true,23862⟩,⟨true,22949⟩⟩, ⟨⟨false,2341⟩,⟨false,3097⟩⟩, ⟨⟨true,652⟩,⟨false,81⟩⟩], [
        ⟨⟨false,15139791533814⟩,⟨false,15154724482912⟩⟩,
        ⟨⟨true,1376927545340⟩,⟨true,1374174128828⟩⟩,
        ⟨⟨false,137333849661⟩,⟨false,137727733909⟩⟩,
        ⟨⟨true,14153078985⟩,⟨true,14100345464⟩⟩, ⟨⟨false,1489816688⟩,⟨false,1496654574⟩⟩,
        ⟨⟨true,160452000⟩,⟨true,159580897⟩⟩, ⟨⟨false,17354568⟩,⟨false,17464784⟩⟩,
        ⟨⟨true,1917352⟩,⟨true,1903001⟩⟩, ⟨⟨false,210468⟩,⟨false,212860⟩⟩,
        ⟨⟨true,24016⟩,⟨true,23096⟩⟩, ⟨⟨false,2359⟩,⟨false,3108⟩⟩, ⟨⟨true,653⟩,⟨false,80⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15141784094954⟩,⟨false,15156719777663⟩⟩, [
        ⟨⟨false,15073176493220⟩,⟨false,15088143167397⟩⟩,
        ⟨⟨true,1369655769490⟩,⟨true,1366905326435⟩⟩,
        ⟨⟨false,136615918811⟩,⟨false,137008840666⟩⟩,
        ⟨⟨true,14070232293⟩,⟨true,14017670065⟩⟩, ⟨⟨false,1481495489⟩,⟨false,1488307486⟩⟩,
        ⟨⟨true,159458371⟩,⟨true,158590860⟩⟩, ⟨⟨false,17253900⟩,⟨false,17363660⟩⟩,
        ⟨⟨true,1905060⟩,⟨true,1890728⟩⟩, ⟨⟨false,209188⟩,⟨false,211626⟩⟩,
        ⟨⟨true,23878⟩,⟨true,22917⟩⟩, ⟨⟨false,2325⟩,⟨false,3129⟩⟩, ⟨⟨true,668⟩,⟨false,113⟩⟩], [
        ⟨⟨false,15141784094954⟩,⟨false,15156719777663⟩⟩,
        ⟨⟨true,1376699375375⟩,⟨true,1373945485795⟩⟩,
        ⟨⟨false,137360018268⟩,⟨false,137753975477⟩⟩,
        ⟨⟨true,14150073085⟩,⟨true,14097328911⟩⟩, ⟨⟨false,1490162491⟩,⟨false,1497001898⟩⟩,
        ⟨⟨true,160412176⟩,⟨true,159540825⟩⟩, ⟨⟨false,17359143⟩,⟨false,17469432⟩⟩,
        ⟨⟨true,1916844⟩,⟨true,1902441⟩⟩, ⟨⟨false,210506⟩,⟨false,212946⟩⟩,
        ⟨⟨true,24032⟩,⟨true,23064⟩⟩, ⟨⟨false,2343⟩,⟨false,3140⟩⟩, ⟨⟨true,669⟩,⟨false,112⟩⟩,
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
        (hz : (⟨⟨true,1030792151040⟩,⟨true,1020975082935⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1030792151040⟩,⟨true,1020975082935⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z3B1
