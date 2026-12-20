import Discharge.CalEarly.P3Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z8B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z8D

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

private def midA : Iv := ⟨⟨false,22367213724850⟩,⟨false,22369253649046⟩⟩
private def halfA : Iv := ⟨⟨false,4005268358163⟩,⟨false,4005331810299⟩⟩
private def midB : Iv := ⟨⟨false,30572268655714⟩,⟨false,30573320343880⟩⟩
private def halfB : Iv := ⟨⟨false,4198734884536⟩,⟨false,4199786572702⟩⟩
private def midDiff : Iv := ⟨⟨true,8205054930868⟩,⟨true,8204066694833⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132519834903⟩,⟨true,4132467635759⟩⟩,
    ⟨⟨false,131905053908⟩,⟨false,131905985071⟩⟩, ⟨⟨false,1165595547⟩,⟨false,1165686504⟩⟩,
    ⟨⟨true,13631495⟩,⟨true,13631358⟩⟩, ⟨⟨true,1034380⟩,⟨true,1034286⟩⟩,
    ⟨⟨false,11006⟩,⟨false,11011⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132463906133⟩,⟨false,4132523600611⟩⟩,
    ⟨⟨false,133691349242⟩,⟨false,133727388568⟩⟩, ⟨⟨false,1490755575⟩,⟨false,1491430467⟩⟩,
    ⟨⟨true,13092786⟩,⟨true,13079749⟩⟩, ⟨⟨true,1373605⟩,⟨true,1372300⟩⟩,
    ⟨⟨false,6435⟩,⟨false,6459⟩⟩, ⟨⟨false,2170⟩,⟨false,2179⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1758849476033⟩,⟨false,1759424856647⟩⟩, [
        ⟨⟨false,1747832420841⟩,⟨false,1748412987592⟩⟩,
        ⟨⟨true,195870134888⟩,⟨true,195715427399⟩⟩,
        ⟨⟨false,21945624673⟩,⟨false,21973253907⟩⟩, ⟨⟨true,2468411772⟩,⟨true,2464129569⟩⟩,
        ⟨⟨false,277055005⟩,⟨false,277672039⟩⟩, ⟨⟨true,31277458⟩,⟨true,31192378⟩⟩,
        ⟨⟨false,3516432⟩,⟨false,3527845⟩⟩, ⟨⟨true,398447⟩,⟨true,396923⟩⟩,
        ⟨⟨false,44848⟩,⟨false,45073⟩⟩, ⟨⟨true,5126⟩,⟨true,5053⟩⟩,
        ⟨⟨false,548⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1758849476033⟩,⟨false,1759424856647⟩⟩,
        ⟨⟨true,197107187700⟩,⟨true,196952469796⟩⟩,
        ⟨⟨false,22084712952⟩,⟨false,22112411418⟩⟩, ⟨⟨true,2484086845⟩,⟨true,2479789025⟩⟩,
        ⟨⟨false,278820371⟩,⟨false,279440071⟩⟩, ⟨⟨true,31477144⟩,⟨true,31391655⟩⟩,
        ⟨⟨false,3538950⟩,⟨false,3550430⟩⟩, ⟨⟨true,401004⟩,⟨true,399471⟩⟩,
        ⟨⟨false,45138⟩,⟨false,45363⟩⟩, ⟨⟨true,5159⟩,⟨true,5091⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3045970618212⟩,⟨false,3046918225750⟩⟩, [
        ⟨⟨false,3028837341762⟩,⟨false,3029793933479⟩⟩,
        ⟨⟨true,320825232853⟩,⟨true,320568196754⟩⟩,
        ⟨⟨false,34136687493⟩,⟨false,34180884374⟩⟩, ⟨⟨true,3663231203⟩,⟨true,3656668983⟩⟩,
        ⟨⟨false,393919293⟩,⟨false,394825992⟩⟩, ⟨⟨true,42785055⟩,⟨true,42664853⟩⟩,
        ⟨⟨false,4644617⟩,⟨false,4660185⟩⟩, ⟨⟨true,510074⟩,⟨true,508042⟩⟩,
        ⟨⟨false,55794⟩,⟨false,56114⟩⟩, ⟨⟨true,6240⟩,⟨true,6113⟩⟩,
        ⟨⟨false,630⟩,⟨false,737⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3045970618212⟩,⟨false,3046918225750⟩⟩,
        ⟨⟨true,322660543609⟩,⟨true,322403537333⟩⟩,
        ⟨⟨false,34334407162⟩,⟨false,34378702570⟩⟩, ⟨⟨true,3684668342⟩,⟨true,3678084285⟩⟩,
        ⟨⟨false,396250697⟩,⟨false,397161007⟩⟩, ⟨⟨true,43040628⟩,⟨true,42919890⟩⟩,
        ⟨⟨false,4672639⟩,⟨false,4688287⟩⟩, ⟨⟨true,513178⟩,⟨true,511133⟩⟩,
        ⟨⟨false,56136⟩,⟨false,56457⟩⟩, ⟨⟨true,6278⟩,⟨true,6157⟩⟩,
        ⟨⟨false,638⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3980107899812⟩,⟨false,3981290254740⟩⟩, [
        ⟨⟨false,3959759512597⟩,⟨false,3960953457460⟩⟩,
        ⟨⟨true,398051243839⟩,⟨true,397726833404⟩⟩,
        ⟨⟨false,40548284208⟩,⟨false,40602159790⟩⟩, ⟨⟨true,4198512727⟩,⟨true,4190794503⟩⟩,
        ⟨⟨false,438525758⟩,⟨false,439559057⟩⟩, ⟨⟨true,46532549⟩,⟨true,46399139⟩⟩,
        ⟨⟨false,4957967⟩,⟨false,4974897⟩⟩, ⟨⟨true,536578⟩,⟨true,534383⟩⟩,
        ⟨⟨false,57993⟩,⟨false,58370⟩⟩, ⟨⟨true,6451⟩,⟨true,6276⟩⟩,
        ⟨⟨false,621⟩,⟨false,777⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3980107899812⟩,⟨false,3981290254740⟩⟩,
        ⟨⟨true,400154353792⟩,⟨true,399830014382⟩⟩,
        ⟨⟨false,40768372220⟩,⟨false,40822357974⟩⟩, ⟨⟨true,4221824750⟩,⟨true,4214082421⟩⟩,
        ⟨⟨false,441014305⟩,⟨false,442051516⟩⟩, ⟨⟨true,46801376⟩,⟨true,46667391⟩⟩,
        ⟨⟨false,4987105⟩,⟨false,5004117⟩⟩, ⟨⟨true,539778⟩,⟨true,537569⟩⟩,
        ⟨⟨false,58342⟩,⟨false,58723⟩⟩, ⟨⟨true,6491⟩,⟨true,6320⟩⟩,
        ⟨⟨false,629⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4652468902873⟩,⟨false,4653794773615⟩⟩, [
        ⟨⟨false,4630548913959⟩,⟨false,4631888047880⟩⟩,
        ⟨⟨true,443866527531⟩,⟨true,443497829965⟩⟩,
        ⟨⟨false,43683352449⟩,⟨false,43742697787⟩⟩, ⟨⟨true,4414600639⟩,⟨true,4406333192⟩⟩,
        ⟨⟨false,453398376⟩,⟨false,454481947⟩⟩, ⟨⟨true,47566820⟩,⟨true,47429015⟩⟩,
        ⟨⟨false,5029514⟩,⟨false,5046841⟩⟩, ⟨⟨true,541618⟩,⟨true,539351⟩⟩,
        ⟨⟨false,58316⟩,⟨false,58745⟩⟩, ⟨⟨true,6500⟩,⟨true,6276⟩⟩,
        ⟨⟨false,605⟩,⟨false,809⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4652468902873⟩,⟨false,4653794773615⟩⟩,
        ⟨⟨true,446077659303⟩,⟨true,445709060518⟩⟩,
        ⟨⟨false,43910896159⟩,⟨false,43970355961⟩⟩, ⟨⟨true,4438429693⟩,⟨true,4430137402⟩⟩,
        ⟨⟨false,455922798⟩,⟨false,457010365⟩⟩, ⟨⟨true,47838160⟩,⟨true,47699766⟩⟩,
        ⟨⟨false,5058827⟩,⟨false,5076240⟩⟩, ⟨⟨true,544832⟩,⟨true,542549⟩⟩,
        ⟨⟨false,58667⟩,⟨false,59098⟩⟩, ⟨⟨true,6540⟩,⟨true,6320⟩⟩,
        ⟨⟨false,613⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5132417644184⟩,⟨false,5133827817473⟩⟩, [
        ⟨⟨false,5109805323475⟩,⟨false,5111229752270⟩⟩,
        ⟨⟨true,469543734560⟩,⟨true,469145903214⟩⟩,
        ⟨⟨false,45064528139⟩,⟨false,45126820657⟩⟩, ⟨⟨true,4489667804⟩,⟨true,4481162969⟩⟩,
        ⟨⟨false,457476293⟩,⟨false,458577228⟩⟩, ⟨⟨true,47791515⟩,⟨true,47652480⟩⟩,
        ⟨⟨false,5041808⟩,⟨false,5059251⟩⟩, ⟨⟨true,542329⟩,⟨true,540011⟩⟩,
        ⟨⟨false,58330⟩,⟨false,58807⟩⟩, ⟨⟨true,6532⟩,⟨true,6260⟩⟩,
        ⟨⟨false,589⟩,⟨false,841⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5132417644184⟩,⟨false,5133827817473⟩⟩,
        ⟨⟨true,471792361362⟩,⟨true,471394643187⟩⟩,
        ⟨⟨false,45294115969⟩,⟨false,45356524395⟩⟩, ⟨⟨true,4513609085⟩,⟨true,4505079205⟩⟩,
        ⟨⟨false,460006882⟩,⟨false,461111839⟩⟩, ⟨⟨true,48063201⟩,⟨true,47923572⟩⟩,
        ⟨⟨false,5071142⟩,⟨false,5088669⟩⟩, ⟨⟨true,545543⟩,⟨true,543209⟩⟩,
        ⟨⟨false,58681⟩,⟨false,59160⟩⟩, ⟨⟨true,6572⟩,⟨true,6304⟩⟩,
        ⟨⟨false,597⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5472189753651⟩,⟨false,5473646779538⟩⟩, [
        ⟨⟨false,5449318993040⟩,⟨false,5450790801020⟩⟩,
        ⟨⟨true,482712371131⟩,⟨true,482295297122⟩⟩,
        ⟨⟨false,45579940261⟩,⟨false,45643704376⟩⟩, ⟨⟨true,4510189886⟩,⟨true,4501596857⟩⟩,
        ⟨⟨false,458295110⟩,⟨false,459400866⟩⟩, ⟨⟨true,47824918⟩,⟨true,47685607⟩⟩,
        ⟨⟨false,5043140⟩,⟨false,5060640⟩⟩, ⟨⟨true,542408⟩,⟨true,540042⟩⟩,
        ⟨⟨false,58314⟩,⟨false,58839⟩⟩, ⟨⟨true,6564⟩,⟨true,6244⟩⟩,
        ⟨⟨false,573⟩,⟨false,873⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5472189753651⟩,⟨false,5473646779538⟩⟩,
        ⟨⟨true,484971238282⟩,⟨true,484554283016⟩⟩,
        ⟨⟨false,45809938668⟩,⟨false,45873819102⟩⟩, ⟨⟨true,4534147829⟩,⟨true,4525529708⟩⟩,
        ⟨⟨false,460826378⟩,⟨false,461936157⟩⟩, ⟨⟨true,48096632⟩,⟨true,47956724⟩⟩,
        ⟨⟨false,5072474⟩,⟨false,5090059⟩⟩, ⟨⟨true,545622⟩,⟨true,543240⟩⟩,
        ⟨⟨false,58665⟩,⟨false,59192⟩⟩, ⟨⟨true,6604⟩,⟨true,6288⟩⟩,
        ⟨⟨false,581⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5710740689108⟩,⟨false,5712221614445⟩⟩, [
        ⟨⟨false,5687799495261⟩,⟨false,5689295431754⟩⟩,
        ⟨⟨true,488419150075⟩,⟨true,487989271841⟩⟩,
        ⟨⟨false,45720237263⟩,⟨false,45784635849⟩⟩, ⟨⟨true,4513769455⟩,⟨true,4505151794⟩⟩,
        ⟨⟨false,458387379⟩,⟨false,459494038⟩⟩, ⟨⟨true,47827414⟩,⟨true,47688032⟩⟩,
        ⟨⟨false,5043182⟩,⟨false,5060731⟩⟩, ⟨⟨true,542440⟩,⟨true,540026⟩⟩,
        ⟨⟨false,58298⟩,⟨false,58871⟩⟩, ⟨⟨true,6596⟩,⟨true,6228⟩⟩,
        ⟨⟨false,557⟩,⟨false,905⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5710740689108⟩,⟨false,5712221614445⟩⟩,
        ⟨⟨true,490679800527⟩,⟨true,490250042285⟩⟩,
        ⟨⟨false,45950281993⟩,⟨false,46014796988⟩⟩, ⟨⟨true,4537728628⟩,⟨true,4529085875⟩⟩,
        ⟨⟨false,460918677⟩,⟨false,462029364⟩⟩, ⟨⟨true,48099129⟩,⟨true,47959149⟩⟩,
        ⟨⟨false,5072516⟩,⟨false,5090150⟩⟩, ⟨⟨true,545654⟩,⟨true,543224⟩⟩,
        ⟨⟨false,58649⟩,⟨false,59224⟩⟩, ⟨⟨true,6636⟩,⟨true,6272⟩⟩,
        ⟨⟨false,565⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5876842760617⟩,⟨false,5878334071356⟩⟩, [
        ⟨⟨false,5853893308321⟩,⟨false,5855399684006⟩⟩,
        ⟨⟨true,489915096727⟩,⟨true,489476608791⟩⟩,
        ⟨⟨false,45736610184⟩,⟨false,45801187896⟩⟩, ⟨⟨true,4513972325⟩,⟨true,4505351373⟩⟩,
        ⟨⟨false,458389940⟩,⟨false,459496693⟩⟩, ⟨⟨true,47827477⟩,⟨true,47688046⟩⟩,
        ⟨⟨false,5043166⟩,⟨false,5060763⟩⟩, ⟨⟨true,542472⟩,⟨true,540010⟩⟩,
        ⟨⟨false,58282⟩,⟨false,58903⟩⟩, ⟨⟨true,6628⟩,⟨true,6212⟩⟩,
        ⟨⟨false,541⟩,⟨false,937⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5876842760617⟩,⟨false,5878334071356⟩⟩,
        ⟨⟨true,492175847800⟩,⟨true,491737479842⟩⟩,
        ⟨⟨false,45966656213⟩,⟨false,46031350339⟩⟩, ⟨⟨true,4537931514⟩,⟨true,4529285471⟩⟩,
        ⟨⟨false,460921239⟩,⟨false,462032019⟩⟩, ⟨⟨true,48099192⟩,⟨true,47959163⟩⟩,
        ⟨⟨false,5072500⟩,⟨false,5090182⟩⟩, ⟨⟨true,545686⟩,⟨true,543208⟩⟩,
        ⟨⟨false,58633⟩,⟨false,59256⟩⟩, ⟨⟨true,6668⟩,⟨true,6256⟩⟩,
        ⟨⟨false,549⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5991542230780⟩,⟨false,5993040671020⟩⟩, [
        ⟨⟨false,5968589626806⟩,⟨false,5970103159611⟩⟩,
        ⟨⟨true,489228972406⟩,⟨true,488784608910⟩⟩,
        ⟨⟨false,45742845969⟩,⟨false,45807503273⟩⟩, ⟨⟨true,4513908351⟩,⟨true,4505286184⟩⟩,
        ⟨⟨false,458390627⟩,⟨false,459497438⟩⟩, ⟨⟨true,47827490⟩,⟨true,47688011⟩⟩,
        ⟨⟨false,5043150⟩,⟨false,5060795⟩⟩, ⟨⟨true,542489⟩,⟨true,539979⟩⟩,
        ⟨⟨false,58266⟩,⟨false,58935⟩⟩, ⟨⟨true,6645⟩,⟨true,6181⟩⟩,
        ⟨⟨false,525⟩,⟨false,969⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5991542230780⟩,⟨false,5993040671020⟩⟩,
        ⟨⟨true,491489691048⟩,⟨true,491045447812⟩⟩,
        ⟨⟨false,45972892354⟩,⟨false,46037666072⟩⟩, ⟨⟨true,4537867536⟩,⟨true,4529220278⟩⟩,
        ⟨⟨false,460921926⟩,⟨false,462032764⟩⟩, ⟨⟨true,48099205⟩,⟨true,47959128⟩⟩,
        ⟨⟨false,5072484⟩,⟨false,5090214⟩⟩, ⟨⟨true,545703⟩,⟨true,543177⟩⟩,
        ⟨⟨false,58617⟩,⟨false,59288⟩⟩, ⟨⟨true,6685⟩,⟨true,6225⟩⟩,
        ⟨⟨false,533⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6070090951583⟩,⟨false,6071597571309⟩⟩, [
        ⟨⟨false,6047120150230⟩,⟨false,6048641940253⟩⟩,
        ⟨⟨true,487576944785⟩,⟨true,487128506137⟩⟩,
        ⟨⟨false,45779076770⟩,⟨false,45843896783⟩⟩, ⟨⟨true,4513083419⟩,⟨true,4504455554⟩⟩,
        ⟨⟨false,458410025⟩,⟨false,459517044⟩⟩, ⟨⟨true,47827045⟩,⟨true,47687512⟩⟩,
        ⟨⟨false,5043140⟩,⟨false,5060833⟩⟩, ⟨⟨true,542505⟩,⟨true,539947⟩⟩,
        ⟨⟨false,58250⟩,⟨false,58967⟩⟩, ⟨⟨true,6661⟩,⟨true,6149⟩⟩,
        ⟨⟨false,509⟩,⟨false,1001⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6070090951583⟩,⟨false,6071597571309⟩⟩,
        ⟨⟨true,489837248956⟩,⟨true,489388931612⟩⟩,
        ⟨⟨false,46009132904⟩,⟨false,46074069336⟩⟩, ⟨⟨true,4537042367⟩,⟨true,4528389409⟩⟩,
        ⟨⟨false,460941329⟩,⟨false,462052375⟩⟩, ⟨⟨true,48098760⟩,⟨true,47958629⟩⟩,
        ⟨⟨false,5072474⟩,⟨false,5090252⟩⟩, ⟨⟨true,545719⟩,⟨true,543145⟩⟩,
        ⟨⟨false,58601⟩,⟨false,59320⟩⟩, ⟨⟨true,6701⟩,⟨true,6193⟩⟩,
        ⟨⟨false,517⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6123438846806⟩,⟨false,6124953277622⟩⟩, [
        ⟨⟨false,6100432585235⟩,⟨false,6101962277058⟩⟩,
        ⟨⟨true,485649327939⟩,⟨true,485198025015⟩⟩,
        ⟨⟨false,45849783672⟩,⟨false,45914799624⟩⟩, ⟨⟨true,4510453300⟩,⟨true,4501814737⟩⟩,
        ⟨⟨false,458509147⟩,⟨false,459616759⟩⟩, ⟨⟨true,47823284⟩,⟨true,47683676⟩⟩,
        ⟨⟨false,5043261⟩,⟨false,5061004⟩⟩, ⟨⟨true,542521⟩,⟨true,539915⟩⟩,
        ⟨⟨false,58234⟩,⟨false,58999⟩⟩, ⟨⟨true,6677⟩,⟨true,6117⟩⟩,
        ⟨⟨false,493⟩,⟨false,1033⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6123438846806⟩,⟨false,6124953277622⟩⟩,
        ⟨⟨true,487908313066⟩,⟨true,487457133121⟩⟩,
        ⟨⟨false,46079889539⟩,⟨false,46145021902⟩⟩, ⟨⟨true,4534410351⟩,⟨true,4525746690⟩⟩,
        ⟨⟨false,461040528⟩,⟨false,462152166⟩⟩, ⟨⟨true,48094995⟩,⟨true,47954791⟩⟩,
        ⟨⟨false,5072595⟩,⟨false,5090423⟩⟩, ⟨⟨true,545735⟩,⟨true,543113⟩⟩,
        ⟨⟨false,58585⟩,⟨false,59352⟩⟩, ⟨⟨true,6717⟩,⟨true,6161⟩⟩,
        ⟨⟨false,501⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6159372049667⟩,⟨false,6160893272366⟩⟩, [
        ⟨⟨false,6136318025907⟩,⟨false,6137854593638⟩⟩,
        ⟨⟨true,483806893793⟩,⟨true,483353554541⟩⟩,
        ⟨⟨false,45945061160⟩,⟨false,46010272412⟩⟩, ⟨⟨true,4505490784⟩,⟨true,4496837636⟩⟩,
        ⟨⟨false,458769416⟩,⟨false,459878067⟩⟩, ⟨⟨true,47809561⟩,⟨true,47669841⟩⟩,
        ⟨⟨false,5043968⟩,⟨false,5061762⟩⟩, ⟨⟨true,542506⟩,⟨true,539852⟩⟩,
        ⟨⟨false,58218⟩,⟨false,59031⟩⟩, ⟨⟨true,6693⟩,⟨true,6085⟩⟩,
        ⟨⟨false,477⟩,⟨false,1065⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6159372049667⟩,⟨false,6160893272366⟩⟩,
        ⟨⟨true,486063391333⟩,⟨true,485610176983⟩⟩,
        ⟨⟨false,46175297505⟩,⟨false,46240625180⟩⟩, ⟨⟨true,4529440944⟩,⟨true,4520762693⟩⟩,
        ⟨⟨false,461301164⟩,⟨false,462413842⟩⟩, ⟨⟨true,48081253⟩,⟨true,47940936⟩⟩,
        ⟨⟨false,5073303⟩,⟨false,5091183⟩⟩, ⟨⟨true,545720⟩,⟨true,543050⟩⟩,
        ⟨⟨false,58569⟩,⟨false,59384⟩⟩, ⟨⟨true,6733⟩,⟨true,6129⟩⟩,
        ⟨⟨false,485⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6183375575275⟩,⟨false,6184902364902⟩⟩, [
        ⟨⟨false,6160268081367⟩,⟨false,6161810284964⟩⟩,
        ⟨⟨true,482212025578⟩,⟨true,481757226146⟩⟩,
        ⟨⟨false,46051722887⟩,⟨false,46117111233⟩⟩, ⟨⟨true,4498326505⟩,⟨true,4489656365⟩⟩,
        ⟨⟨false,459252677⟩,⟨false,460362842⟩⟩, ⟨⟨true,47776847⟩,⟨true,47636956⟩⟩,
        ⟨⟨false,5046171⟩,⟨false,5064021⟩⟩, ⟨⟨true,542378⟩,⟨true,539675⟩⟩,
        ⟨⟨false,58204⟩,⟨false,59065⟩⟩, ⟨⟨true,6709⟩,⟨true,6053⟩⟩,
        ⟨⟨false,461⟩,⟨false,1097⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6183375575275⟩,⟨false,6184902364902⟩⟩,
        ⟨⟨true,484464931718⟩,⟨true,484010259012⟩⟩,
        ⟨⟨false,46282201498⟩,⟨false,46347706309⟩⟩, ⟨⟨true,4522260252⟩,⟨true,4513564995⟩⟩,
        ⟨⟨false,461785541⟩,⟨false,462899739⟩⟩, ⟨⟨true,48048462⟩,⟨true,47907976⟩⟩,
        ⟨⟨false,5075511⟩,⟨false,5093449⟩⟩, ⟨⟨true,545592⟩,⟨true,542872⟩⟩,
        ⟨⟨false,58555⟩,⟨false,59418⟩⟩, ⟨⟨true,6749⟩,⟨true,6097⟩⟩,
        ⟨⟨false,469⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6199277679885⟩,⟨false,6200808844811⟩⟩, [
        ⟨⟨false,6176116720991⟩,⟨false,6177663351871⟩⟩,
        ⟨⟨true,480913960343⟩,⟨true,480458099379⟩⟩,
        ⟨⟨false,46158343064⟩,⟨false,46223883377⟩⟩, ⟨⟨true,4489543611⟩,⟨true,4480855738⟩⟩,
        ⟨⟨false,459978248⟩,⟨false,461090317⟩⟩, ⟨⟨true,47716756⟩,⟨true,47576631⟩⟩,
        ⟨⟨false,5051140⟩,⟨false,5069058⟩⟩, ⟨⟨true,541985⟩,⟨true,539234⟩⟩,
        ⟨⟨false,58215⟩,⟨false,59124⟩⟩, ⟨⟨true,6725⟩,⟨true,6021⟩⟩,
        ⟨⟨false,445⟩,⟨false,1129⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6199277679885⟩,⟨false,6200808844811⟩⟩,
        ⟨⟨true,483162462236⟩,⟨true,482706729667⟩⟩,
        ⟨⟨false,46389185521⟩,⟨false,46454842386⟩⟩, ⟨⟨true,4513447211⟩,⟨true,4504734199⟩⟩,
        ⟨⟨false,462513618⟩,⟨false,463629722⟩⟩, ⟨⟨true,47988162⟩,⟨true,47847441⟩⟩,
        ⟨⟨false,5080499⟩,⟨false,5098503⟩⟩, ⟨⟨true,545199⟩,⟨true,542430⟩⟩,
        ⟨⟨false,58566⟩,⟨false,59478⟩⟩, ⟨⟨true,6765⟩,⟨true,6065⟩⟩,
        ⟨⟨false,453⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6209725715429⟩,⟨false,6211260209826⟩⟩, [
        ⟨⟨false,6186515286975⟩,⟨false,6188065283895⟩⟩,
        ⟨⟨true,479902405194⟩,⟨true,479445758249⟩⟩,
        ⟨⟨false,46256946427⟩,⟨false,46322612489⟩⟩, ⟨⟨true,4479912243⟩,⟨true,4471207187⟩⟩,
        ⟨⟨false,460920960⟩,⟨false,462035188⟩⟩, ⟨⟨true,47624315⟩,⟨true,47483889⟩⟩,
        ⟨⟨false,5060205⟩,⟨false,5078196⟩⟩, ⟨⟨true,541114⟩,⟨true,538311⟩⟩,
        ⟨⟨false,58279⟩,⟨false,59237⟩⟩, ⟨⟨true,6741⟩,⟨true,5989⟩⟩,
        ⟨⟨false,429⟩,⟨false,1161⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6209725715429⟩,⟨false,6211260209826⟩⟩,
        ⟨⟨true,482146074898⟩,⟨true,481689557584⟩⟩,
        ⟨⟨false,46488261850⟩,⟨false,46554044604⟩⟩, ⟨⟨true,4503769452⟩,⟨true,4495039222⟩⟩,
        ⟨⟨false,463460891⟩,⟨false,464579160⟩⟩, ⟨⟨true,47895271⟩,⟨true,47754248⟩⟩,
        ⟨⟨false,5089608⟩,⟨false,5107688⟩⟩, ⟨⟨true,544324⟩,⟨true,541504⟩⟩,
        ⟨⟨false,58631⟩,⟨false,59591⟩⟩, ⟨⟨true,6781⟩,⟨true,6033⟩⟩,
        ⟨⟨false,437⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6216533646350⟩,⟨false,6218070608694⟩⟩, [
        ⟨⟨false,6193280004940⟩,⟨false,6194832493862⟩⟩,
        ⟨⟨true,479139923490⟩,⟨true,478682697046⟩⟩,
        ⟨⟨false,46343021297⟩,⟨false,46408788601⟩⟩, ⟨⟨true,4470180507⟩,⟨true,4461459665⟩⟩,
        ⟨⟨false,462022938⟩,⟨false,463139469⟩⟩, ⟨⟨true,47499358⟩,⟨true,47358577⟩⟩,
        ⟨⟨false,5074378⟩,⟨false,5092456⟩⟩, ⟨⟨true,539521⟩,⟨true,536666⟩⟩,
        ⟨⟨false,58440⟩,⟨false,59447⟩⟩, ⟨⟨true,6744⟩,⟨true,5944⟩⟩,
        ⟨⟨false,413⟩,⟨false,1193⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6216533646350⟩,⟨false,6218070608694⟩⟩,
        ⟨⟨true,481378707358⟩,⟨true,480921611239⟩⟩,
        ⟨⟨false,46574889974⟩,⟨false,46640774152⟩⟩, ⟨⟨true,4493974970⟩,⟨true,4485228904⟩⟩,
        ⟨⟨false,464569996⟩,⟨false,465690575⟩⟩, ⟨⟨true,47769503⟩,⟨true,47628122⟩⟩,
        ⟨⟨false,5103875⟩,⟨false,5122041⟩⟩, ⟨⟨true,542723⟩,⟨true,539849⟩⟩,
        ⟨⟨false,58793⟩,⟨false,59801⟩⟩, ⟨⟨true,6784⟩,⟨true,5988⟩⟩,
        ⟨⟨false,421⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5750328535575⟩,⟨false,5757279138478⟩⟩, [
        ⟨⟨false,5713300632946⟩,⟨false,5720258920356⟩⟩,
        ⟨⟨true,649788348891⟩,⟨true,648482046804⟩⟩,
        ⟨⟨false,73704183053⟩,⟨false,73912133602⟩⟩, ⟨⟨true,8418628023⟩,⟨true,8388102819⟩⟩,
        ⟨⟨false,955885930⟩,⟨false,960156436⟩⟩, ⟨⟨true,109650434⟩,⟨true,109071568⟩⟩,
        ⟨⟨false,12461531⟩,⟨false,12538299⟩⟩, ⟨⟨true,1435562⟩,⟨true,1425521⟩⟩,
        ⟨⟨false,163256⟩,⟨false,164585⟩⟩, ⟨⟨true,18905⟩,⟨true,18705⟩⟩,
        ⟨⟨false,2124⟩,⟨false,2197⟩⟩, ⟨⟨true,279⟩,⟨true,219⟩⟩], [
        ⟨⟨false,5750328535575⟩,⟨false,5757279138478⟩⟩,
        ⟨⟨true,654005007514⟩,⟨true,652696141400⟩⟩,
        ⟨⟨false,74184414047⟩,⟨false,74393053680⟩⟩, ⟨⟨true,8473549842⟩,⟨true,8442900138⟩⟩,
        ⟨⟨false,962146640⟩,⟨false,966436677⟩⟩, ⟨⟨true,110369483⟩,⟨true,109787767⟩⟩,
        ⟨⟨false,12543563⟩,⟨false,12620729⟩⟩, ⟨⟨true,1445025⟩,⟨true,1434927⟩⟩,
        ⟨⟨false,164336⟩,⟨false,165669⟩⟩, ⟨⟨true,19033⟩,⟨true,18830⟩⟩,
        ⟨⟨false,2136⟩,⟨false,2210⟩⟩, ⟨⟨true,279⟩,⟨true,221⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9356036993283⟩,⟨false,9366810519941⟩⟩, [
        ⟨⟨false,9301349932446⟩,⟨false,9312139497871⟩⟩,
        ⟨⟨true,1005409683027⟩,⟨true,1003415318149⟩⟩,
        ⟨⟨false,108877371178⟩,⟨false,109184615881⟩⟩,
        ⟨⟨true,11923377106⟩,⟨true,11879858111⟩⟩, ⟨⟨false,1303127544⟩,⟨false,1309007035⟩⟩,
        ⟨⟨true,144433785⟩,⟨true,143662559⟩⟩, ⟨⟨false,15913143⟩,⟨false,16012385⟩⟩,
        ⟨⟨true,1783135⟩,⟨true,1770489⟩⟩, ⟨⟨false,197777⟩,⟨false,199429⟩⟩,
        ⟨⟨true,22426⟩,⟨true,22143⟩⟩, ⟨⟨false,2446⟩,⟨false,2572⟩⟩, ⟨⟨true,342⟩,⟨true,228⟩⟩], [
        ⟨⟨false,9356036993283⟩,⟨false,9366810519941⟩⟩,
        ⟨⟨true,1011380179624⟩,⟨true,1009382507950⟩⟩,
        ⟨⟨false,109531942143⟩,⟨false,109840108503⟩⟩,
        ⟨⟨true,11995705425⟩,⟨true,11952022715⟩⟩, ⟨⟨false,1311121247⟩,⟨false,1317025805⟩⟩,
        ⟨⟨true,145326762⟩,⟨true,144551967⟩⟩, ⟨⟨false,16012517⟩,⟨false,16112246⟩⟩,
        ⟨⟨true,1794350⟩,⟨true,1781632⟩⟩, ⟨⟨false,199028⟩,⟨false,200690⟩⟩,
        ⟨⟨true,22570⟩,⟨true,22286⟩⟩, ⟨⟨false,2460⟩,⟨false,2589⟩⟩, ⟨⟨true,342⟩,⟨true,230⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11596471654428⟩,⟨false,11609288074729⟩⟩, [
        ⟨⟨false,11533812739336⟩,⟨false,11546651434231⟩⟩,
        ⟨⟨true,1193851724751⟩,⟨true,1191501657905⟩⟩,
        ⟨⟨false,124763314541⟩,⟨false,125116354439⟩⟩,
        ⟨⟨true,13273650084⟩,⟨true,13224895000⟩⟩, ⟨⟨false,1417284063⟩,⟨false,1423725443⟩⟩,
        ⟨⟨true,154203364⟩,⟨true,153374133⟩⟩, ⟨⟨false,16741216⟩,⟨false,16846321⟩⟩,
        ⟨⟨true,1854496⟩,⟨true,1841237⟩⟩, ⟨⟨false,203817⟩,⟨false,205569⟩⟩,
        ⟨⟨true,22977⟩,⟨true,22639⟩⟩, ⟨⟨false,2465⟩,⟨false,2642⟩⟩, ⟨⟨true,374⟩,⟨true,212⟩⟩], [
        ⟨⟨false,11596471654428⟩,⟨false,11609288074729⟩⟩,
        ⟨⟨true,1200497343488⟩,⟨true,1198143816443⟩⟩,
        ⟨⟨false,125475172159⟩,⟨false,125829205599⟩⟩,
        ⟨⟨true,13350863170⟩,⟨true,13301933168⟩⟩, ⟨⟨false,1425693333⟩,⟨false,1432161174⟩⟩,
        ⟨⟨true,155132016⟩,⟨true,154299052⟩⟩, ⟨⟨false,16843629⟩,⟨false,16949240⟩⟩,
        ⟨⟨true,1865973⟩,⟨true,1852644⟩⟩, ⟨⟨false,205091⟩,⟨false,206849⟩⟩,
        ⟨⟨true,23122⟩,⟨true,22785⟩⟩, ⟨⟨false,2479⟩,⟨false,2659⟩⟩, ⟨⟨true,374⟩,⟨true,214⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12975958869044⟩,⟨false,12989828517813⟩⟩, [
        ⟨⟨false,12909953600351⟩,⟨false,12923849431671⟩⟩,
        ⟨⟨true,1289664890033⟩,⟨true,1287133778416⟩⟩,
        ⟨⟨false,131433736210⟩,⟨false,131807080596⟩⟩,
        ⟨⟨true,13742577862⟩,⟨true,13691851730⟩⟩, ⟨⟨false,1450088546⟩,⟨false,1456707910⟩⟩,
        ⟨⟨true,156531251⟩,⟨true,155686598⟩⟩, ⟨⟨false,16904752⟩,⟨false,17011186⟩⟩,
        ⟨⟨true,1866224⟩,⟨true,1852823⟩⟩, ⟨⟨false,204620⟩,⟨false,206427⟩⟩,
        ⟨⟨true,23061⟩,⟨true,22674⟩⟩, ⟨⟨false,2449⟩,⟨false,2674⟩⟩, ⟨⟨true,406⟩,⟨true,196⟩⟩], [
        ⟨⟨false,12975958869044⟩,⟨false,12989828517813⟩⟩,
        ⟨⟨true,1296544770988⟩,⟨true,1294010196662⟩⟩,
        ⟨⟨false,132162051065⟩,⟨false,132536408984⟩⟩,
        ⟨⟨true,13820953904⟩,⟨true,13770050027⟩⟩, ⟨⟨false,1458579869⟩,⟨false,1465225994⟩⟩,
        ⟨⟨true,157465753⟩,⟨true,156617338⟩⟩, ⟨⟨false,17007581⟩,⟨false,17114521⟩⟩,
        ⟨⟨true,1877732⟩,⟨true,1864261⟩⟩, ⟨⟨false,205895⟩,⟨false,207709⟩⟩,
        ⟨⟨true,23206⟩,⟨true,22820⟩⟩, ⟨⟨false,2463⟩,⟨false,2691⟩⟩, ⟨⟨true,406⟩,⟨true,198⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13817638462328⟩,⟨false,13832025939995⟩⟩, [
        ⟨⟨false,13750366480258⟩,⟨false,13764782266713⟩⟩,
        ⟨⟨true,1335683077492⟩,⟨true,1333061071338⟩⟩,
        ⟨⟨false,133958823949⟩,⟨false,134340699849⟩⟩,
        ⟨⟨true,13882896029⟩,⟨true,13831497058⟩⟩, ⟨⟨false,1457855002⟩,⟨false,1464523311⟩⟩,
        ⟨⟨true,156968932⟩,⟨true,156120853⟩⟩, ⟨⟨false,16929143⟩,⟨false,17035838⟩⟩,
        ⟨⟨true,1867641⟩,⟨true,1854176⟩⟩, ⟨⟨false,204673⟩,⟨false,206530⟩⟩,
        ⟨⟨true,23093⟩,⟨true,22658⟩⟩, ⟨⟨false,2433⟩,⟨false,2706⟩⟩, ⟨⟨true,438⟩,⟨true,180⟩⟩], [
        ⟨⟨false,13817638462328⟩,⟨false,13832025939995⟩⟩,
        ⟨⟨true,1342632995574⟩,⟨true,1340007542934⟩⟩,
        ⟨⟨false,134691034878⟩,⟨false,135073929194⟩⟩,
        ⟨⟨true,13961490530⟩,⟨true,13909913210⟩⟩, ⟨⟨false,1466358570⟩,⟨false,1473053691⟩⟩,
        ⟨⟨true,157904131⟩,⟨true,157052283⟩⟩, ⟨⟨false,17032014⟩,⟨false,17139211⟩⟩,
        ⟨⟨true,1879151⟩,⟨true,1865616⟩⟩, ⟨⟨false,205948⟩,⟨false,207812⟩⟩,
        ⟨⟨true,23238⟩,⟨true,22804⟩⟩, ⟨⟨false,2447⟩,⟨false,2723⟩⟩, ⟨⟨true,438⟩,⟨true,182⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14326523445850⟩,⟨false,14341148597950⟩⟩, [
        ⟨⟨false,14258844252892⟩,⟨false,14273498709439⟩⟩,
        ⟨⟨true,1355923847363⟩,⟨true,1353256527025⟩⟩,
        ⟨⟨false,134770254430⟩,⟨false,135155443397⟩⟩,
        ⟨⟨true,13916054311⟩,⟨true,13864457952⟩⟩, ⟨⟨false,1459207653⟩,⟨false,1465886769⟩⟩,
        ⟨⟨true,157025548⟩,⟨true,156176874⟩⟩, ⟨⟨false,16931464⟩,⟨false,17038230⟩⟩,
        ⟨⟨true,1867765⟩,⟨true,1854250⟩⟩, ⟨⟨false,204657⟩,⟨false,206562⟩⟩,
        ⟨⟨true,23125⟩,⟨true,22642⟩⟩, ⟨⟨false,2417⟩,⟨false,2738⟩⟩, ⟨⟨true,470⟩,⟨true,164⟩⟩], [
        ⟨⟨false,14326523445850⟩,⟨false,14341148597950⟩⟩,
        ⟨⟨true,1362890298007⟩,⟨true,1360219539624⟩⟩,
        ⟨⟨false,135503144171⟩,⟨false,135889352563⟩⟩,
        ⟨⟨true,13994677036⟩,⟨true,13942902226⟩⟩, ⟨⟨false,1467712400⟩,⟨false,1474418328⟩⟩,
        ⟨⟨true,157960799⟩,⟨true,157108357⟩⟩, ⟨⟨false,17034336⟩,⟨false,17141604⟩⟩,
        ⟨⟨true,1879275⟩,⟨true,1865690⟩⟩, ⟨⟨false,205932⟩,⟨false,207844⟩⟩,
        ⟨⟨true,23270⟩,⟨true,22788⟩⟩, ⟨⟨false,2431⟩,⟨false,2755⟩⟩, ⟨⟨true,470⟩,⟨true,166⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14631408539954⟩,⟨false,14646130932797⟩⟩, [
        ⟨⟨false,14563633064752⟩,⟨false,14578385134850⟩⟩,
        ⟨⟨true,1363474931197⟩,⟨true,1360784910548⟩⟩,
        ⟨⟨false,134961854831⟩,⟨false,135348159244⟩⟩,
        ⟨⟨true,13921105177⟩,⟨true,13869465004⟩⟩, ⟨⟨false,1459341508⟩,⟨false,1466022231⟩⟩,
        ⟨⟨true,157029269⟩,⟨true,156180504⟩⟩, ⟨⟨false,16931541⟩,⟨false,17038358⟩⟩,
        ⟨⟨true,1867797⟩,⟨true,1854234⟩⟩, ⟨⟨false,204641⟩,⟨false,206594⟩⟩,
        ⟨⟨true,23157⟩,⟨true,22626⟩⟩, ⟨⟨false,2401⟩,⟨false,2770⟩⟩, ⟨⟨true,502⟩,⟨true,148⟩⟩], [
        ⟨⟨false,14631408539954⟩,⟨false,14646130932797⟩⟩,
        ⟨⟨true,1370443895754⟩,⟨true,1367750439077⟩⟩,
        ⟨⟨false,135694811834⟩,⟨false,136082135832⟩⟩,
        ⟨⟨true,13999729741⟩,⟨true,13947911113⟩⟩, ⟨⟨false,1467846305⟩,⟨false,1474553845⟩⟩,
        ⟨⟨true,157964522⟩,⟨true,157111988⟩⟩, ⟨⟨false,17034413⟩,⟨false,17141732⟩⟩,
        ⟨⟨true,1879307⟩,⟨true,1865674⟩⟩, ⟨⟨false,205916⟩,⟨false,207876⟩⟩,
        ⟨⟨true,23302⟩,⟨true,22772⟩⟩, ⟨⟨false,2415⟩,⟨false,2787⟩⟩, ⟨⟨true,502⟩,⟨true,150⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14812415996462⟩,⟨false,14827169325572⟩⟩, [
        ⟨⟨false,14744630388407⟩,⟨false,14759413471844⟩⟩,
        ⟨⟨true,1365223679750⟩,⟨true,1362522026617⟩⟩,
        ⟨⟨false,134981916627⟩,⟨false,135368473064⟩⟩,
        ⟨⟨true,13921364802⟩,⟨true,13869719846⟩⟩, ⟨⟨false,1459344910⟩,⟨false,1466025755⟩⟩,
        ⟨⟨true,157029345⟩,⟨true,156180531⟩⟩, ⟨⟨false,16931525⟩,⟨false,17038390⟩⟩,
        ⟨⟨true,1867829⟩,⟨true,1854218⟩⟩, ⟨⟨false,204625⟩,⟨false,206626⟩⟩,
        ⟨⟨true,23189⟩,⟨true,22610⟩⟩, ⟨⟨false,2385⟩,⟨false,2802⟩⟩, ⟨⟨true,534⟩,⟨true,132⟩⟩], [
        ⟨⟨false,14812415996462⟩,⟨false,14827169325572⟩⟩,
        ⟨⟨true,1372192772911⟩,⟨true,1369487683781⟩⟩,
        ⟨⟨false,135714875352⟩,⟨false,136102451393⟩⟩,
        ⟨⟨true,13999989390⟩,⟨true,13948165976⟩⟩, ⟨⟨false,1467849706⟩,⟨false,1474557370⟩⟩,
        ⟨⟨true,157964598⟩,⟨true,157112015⟩⟩, ⟨⟨false,17034397⟩,⟨false,17141764⟩⟩,
        ⟨⟨true,1879339⟩,⟨true,1865658⟩⟩, ⟨⟨false,205900⟩,⟨false,207908⟩⟩,
        ⟨⟨true,23334⟩,⟨true,22756⟩⟩, ⟨⟨false,2399⟩,⟨false,2819⟩⟩, ⟨⟨true,534⟩,⟨true,134⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14918896566798⟩,⟨false,14933667094343⟩⟩, [
        ⟨⟨false,14851108284436⟩,⟨false,14865908596473⟩⟩,
        ⟨⟨true,1364634794406⟩,⟨true,1361926509146⟩⟩,
        ⟨⟨false,134987193960⟩,⟨false,135373832391⟩⟩,
        ⟨⟨true,13921311641⟩,⟨true,13869665484⟩⟩, ⟨⟨false,1459345466⟩,⟨false,1466026371⟩⟩,
        ⟨⟨true,157029358⟩,⟨true,156180496⟩⟩, ⟨⟨false,16931509⟩,⟨false,17038422⟩⟩,
        ⟨⟨true,1867846⟩,⟨true,1854187⟩⟩, ⟨⟨false,204609⟩,⟨false,206658⟩⟩,
        ⟨⟨true,23206⟩,⟨true,22579⟩⟩, ⟨⟨false,2369⟩,⟨false,2834⟩⟩, ⟨⟨true,551⟩,⟨true,101⟩⟩], [
        ⟨⟨false,14918896566798⟩,⟨false,14933667094343⟩⟩,
        ⟨⟨true,1371603860557⟩,⟨true,1368892139559⟩⟩,
        ⟨⟨false,135720152978⟩,⟨false,136107811013⟩⟩,
        ⟨⟨true,13999936225⟩,⟨true,13948111611⟩⟩, ⟨⟨false,1467850263⟩,⟨false,1474557986⟩⟩,
        ⟨⟨true,157964611⟩,⟨true,157111980⟩⟩, ⟨⟨false,17034381⟩,⟨false,17141796⟩⟩,
        ⟨⟨true,1879356⟩,⟨true,1865627⟩⟩, ⟨⟨false,205884⟩,⟨false,207940⟩⟩,
        ⟨⟨true,23351⟩,⟨true,22725⟩⟩, ⟨⟨false,2383⟩,⟨false,2851⟩⟩, ⟨⟨true,551⟩,⟨true,103⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14980962240817⟩,⟨false,14995752650596⟩⟩, [
        ⟨⟨false,14913159850089⟩,⟨false,14927980121333⟩⟩,
        ⟨⟨true,1363343832207⟩,⟨true,1360631240756⟩⟩,
        ⟨⟨false,135015246013⟩,⟨false,135402052423⟩⟩,
        ⟨⟨true,13920677508⟩,⟨true,13869025726⟩⟩, ⟨⟨false,1459360292⟩,⟨false,1466041405⟩⟩,
        ⟨⟨true,157029024⟩,⟨true,156180108⟩⟩, ⟨⟨false,16931496⟩,⟨false,17038457⟩⟩,
        ⟨⟨true,1867862⟩,⟨true,1854155⟩⟩, ⟨⟨false,204593⟩,⟨false,206690⟩⟩,
        ⟨⟨true,23222⟩,⟨true,22547⟩⟩, ⟨⟨false,2353⟩,⟨false,2866⟩⟩, ⟨⟨true,567⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14980962240817⟩,⟨false,14995752650596⟩⟩,
        ⟨⟨true,1370312579392⟩,⟨true,1367596553106⟩⟩,
        ⟨⟨false,135748212496⟩,⟨false,136136038510⟩⟩,
        ⟨⟨true,13999301912⟩,⟨true,13947471671⟩⟩, ⟨⟨false,1467865093⟩,⟨false,1474573025⟩⟩,
        ⟨⟨true,157964277⟩,⟨true,157111592⟩⟩, ⟨⟨false,17034368⟩,⟨false,17141831⟩⟩,
        ⟨⟨true,1879372⟩,⟨true,1865595⟩⟩, ⟨⟨false,205868⟩,⟨false,207972⟩⟩,
        ⟨⟨true,23367⟩,⟨true,22693⟩⟩, ⟨⟨false,2367⟩,⟨false,2883⟩⟩, ⟨⟨true,567⟩,⟨true,71⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15016811097156⟩,⟨false,15031618851021⟩⟩, [
        ⟨⟨false,14948984839269⟩,⟨false,14963822531888⟩⟩,
        ⟨⟨true,1362048295343⟩,⟨true,1359332789648⟩⟩,
        ⟨⟨false,135062789994⟩,⟨false,135449789015⟩⟩,
        ⟨⟨true,13918907296⟩,⟨true,13867245338⟩⟩, ⟨⟨false,1459427104⟩,⟨false,1466108756⟩⟩,
        ⟨⟨true,157026491⟩,⟨true,156177503⟩⟩, ⟨⟨false,16931572⟩,⟨false,17038581⟩⟩,
        ⟨⟨true,1867878⟩,⟨true,1854123⟩⟩, ⟨⟨false,204577⟩,⟨false,206722⟩⟩,
        ⟨⟨true,23238⟩,⟨true,22515⟩⟩, ⟨⟨false,2337⟩,⟨false,2898⟩⟩, ⟨⟨true,583⟩,⟨true,37⟩⟩], [
        ⟨⟨false,15016811097156⟩,⟨false,15031618851021⟩⟩,
        ⟨⟨true,1369016153954⟩,⟨true,1366297214635⟩⟩,
        ⟨⟨false,135795790028⟩,⟨false,136183808657⟩⟩,
        ⟨⟨true,13997530418⟩,⟨true,13945689999⟩⟩, ⟨⟨false,1467931952⟩,⟨false,1474640425⟩⟩,
        ⟨⟨true,157961743⟩,⟨true,157108987⟩⟩, ⟨⟨false,17034444⟩,⟨false,17141955⟩⟩,
        ⟨⟨true,1879388⟩,⟨true,1865563⟩⟩, ⟨⟨false,205852⟩,⟨false,208004⟩⟩,
        ⟨⟨true,23383⟩,⟨true,22661⟩⟩, ⟨⟨false,2351⟩,⟨false,2915⟩⟩, ⟨⟨true,583⟩,⟨true,39⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15037329419788⟩,⟨false,15052150550132⟩⟩, [
        ⟨⟨false,14969475585092⟩,⟨false,14984326713631⟩⟩,
        ⟨⟨true,1360990876751⟩,⟨true,1358273353330⟩⟩,
        ⟨⟨false,135117755763⟩,⟨false,135504935529⟩⟩,
        ⟨⟨true,13916029121⟩,⟨true,13864353881⟩⟩, ⟨⟨false,1459578888⟩,⟨false,1466261472⟩⟩,
        ⟨⟨true,157018450⟩,⟨true,156169358⟩⟩, ⟨⟨false,16931979⟩,⟨false,17039041⟩⟩,
        ⟨⟨true,1867879⟩,⟨true,1854076⟩⟩, ⟨⟨false,204561⟩,⟨false,206754⟩⟩,
        ⟨⟨true,23254⟩,⟨true,22483⟩⟩, ⟨⟨false,2321⟩,⟨false,2930⟩⟩, ⟨⟨true,599⟩,⟨true,5⟩⟩], [
        ⟨⟨false,15037329419788⟩,⟨false,15052150550132⟩⟩,
        ⟨⟨true,1367957291410⟩,⟨true,1365236335439⟩⟩,
        ⟨⟨false,135850831956⟩,⟨false,136239031369⟩⟩,
        ⟨⟨true,13994648197⟩,⟨true,13942794491⟩⟩, ⟨⟨false,1468083949⟩,⟨false,1474793357⟩⟩,
        ⟨⟨true,157953691⟩,⟨true,157100833⟩⟩, ⟨⟨false,17034852⟩,⟨false,17142415⟩⟩,
        ⟨⟨true,1879389⟩,⟨true,1865516⟩⟩, ⟨⟨false,205836⟩,⟨false,208036⟩⟩,
        ⟨⟨true,23399⟩,⟨true,22629⟩⟩, ⟨⟨false,2335⟩,⟨false,2947⟩⟩, ⟨⟨true,599⟩,⟨true,7⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15048966690100⟩,⟨false,15063797417645⟩⟩, [
        ⟨⟨false,14981086493013⟩,⟨false,14995947257478⟩⟩,
        ⟨⟨true,1360211458210⟩,⟨true,1357492504800⟩⟩,
        ⟨⟨false,135170303988⟩,⟨false,135557638090⟩⟩,
        ⟨⟨true,13912470775⟩,⟨true,13860781138⟩⟩, ⟨⟨false,1459820887⟩,⟨false,1466504739⟩⟩,
        ⟨⟨true,157001942⟩,⟨true,156152700⟩⟩, ⟨⟨false,16933089⟩,⟨false,17040208⟩⟩,
        ⟨⟨true,1867824⟩,⟨true,1853973⟩⟩, ⟨⟨false,204545⟩,⟨false,206786⟩⟩,
        ⟨⟨true,23270⟩,⟨true,22451⟩⟩, ⟨⟨false,2305⟩,⟨false,2962⟩⟩, ⟨⟨true,615⟩,⟨false,27⟩⟩], [
        ⟨⟨false,15048966690100⟩,⟨false,15063797417645⟩⟩,
        ⟨⟨true,1367176087667⟩,⟨true,1364453702425⟩⟩,
        ⟨⟨false,135903501595⟩,⟨false,136291855435⟩⟩,
        ⟨⟨true,13991081557⟩,⟨true,13939213441⟩⟩, ⟨⟨false,1468326518⟩,⟨false,1475037197⟩⟩,
        ⟨⟨true,157937144⟩,⟨true,157084137⟩⟩, ⟨⟨false,17035964⟩,⟨false,17143584⟩⟩,
        ⟨⟨true,1879334⟩,⟨true,1865413⟩⟩, ⟨⟨false,205820⟩,⟨false,208068⟩⟩,
        ⟨⟨true,23415⟩,⟨true,22597⟩⟩, ⟨⟨false,2319⟩,⟨false,2979⟩⟩, ⟨⟨true,615⟩,⟨false,25⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15055507071988⟩,⟨false,15070344353743⟩⟩, [
        ⟨⟨false,14987604422629⟩,⟨false,15002471762937⟩⟩,
        ⟨⟨true,1359672210733⟩,⟨true,1356952248710⟩⟩,
        ⟨⟨false,135215046837⟩,⟨false,135602505233⟩⟩,
        ⟨⟨true,13908747567⟩,⟨true,13857044004⟩⟩, ⟨⟨false,1460131605⟩,⟨false,1466816937⟩⟩,
        ⟨⟨true,156975956⟩,⟨true,156126522⟩⟩, ⟨⟨false,16935248⟩,⟨false,17042428⟩⟩,
        ⟨⟨true,1867664⟩,⟨true,1853764⟩⟩, ⟨⟨false,204536⟩,⟨false,206825⟩⟩,
        ⟨⟨true,23286⟩,⟨true,22419⟩⟩, ⟨⟨false,2289⟩,⟨false,2994⟩⟩, ⟨⟨true,631⟩,⟨false,59⟩⟩], [
        ⟨⟨false,15055507071988⟩,⟨false,15070344353743⟩⟩,
        ⟨⟨true,1366634971789⟩,⟨true,1363911578042⟩⟩,
        ⟨⟨false,135948400372⟩,⟨false,136336878657⟩⟩,
        ⟨⟨true,13987345298⟩,⟨true,13935463229⟩⟩, ⟨⟨false,1468638333⟩,⟨false,1475350492⟩⟩,
        ⟨⟨true,157911066⟩,⟨true,157057867⟩⟩, ⟨⟨false,17038132⟩,⟨false,17145813⟩⟩,
        ⟨⟨true,1879173⟩,⟨true,1865204⟩⟩, ⟨⟨false,205811⟩,⟨false,208107⟩⟩,
        ⟨⟨true,23431⟩,⟨true,22565⟩⟩, ⟨⟨false,2303⟩,⟨false,3011⟩⟩, ⟨⟨true,631⟩,⟨false,57⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15059149557283⟩,⟨false,15073991152435⟩⟩, [
        ⟨⟨false,14991229243800⟩,⟨false,15006100907380⟩⟩,
        ⟨⟨true,1359315460783⟩,⟨true,1356594799968⟩⟩,
        ⟨⟨false,135250230586⟩,⟨false,135637785455⟩⟩,
        ⟨⟨true,13905270503⟩,⟨true,13853554443⟩⟩, ⟨⟨false,1460475939⟩,⟨false,1467162823⟩⟩,
        ⟨⟨true,156941805⟩,⟨true,156092146⟩⟩, ⟨⟨false,16938623⟩,⟨false,17045871⟩⟩,
        ⟨⟨true,1867349⟩,⟨true,1853400⟩⟩, ⟨⟨false,204545⟩,⟨false,206882⟩⟩,
        ⟨⟨true,23302⟩,⟨true,22387⟩⟩, ⟨⟨false,2273⟩,⟨false,3026⟩⟩, ⟨⟨true,647⟩,⟨false,91⟩⟩], [
        ⟨⟨false,15059149557283⟩,⟨false,15073991152435⟩⟩,
        ⟨⟨true,1366276476104⟩,⟨true,1363552383147⟩⟩,
        ⟨⟨false,135983757008⟩,⟨false,136372331955⟩⟩,
        ⟨⟨true,13983851073⟩,⟨true,13931956477⟩⟩, ⟨⟨false,1468984368⟩,⟨false,1475698088⟩⟩,
        ⟨⟨true,157876746⟩,⟨true,157023322⟩⟩, ⟨⟨false,17041524⟩,⟨false,17149273⟩⟩,
        ⟨⟨true,1878857⟩,⟨true,1864838⟩⟩, ⟨⟨false,205820⟩,⟨false,208164⟩⟩,
        ⟨⟨true,23447⟩,⟨true,22533⟩⟩, ⟨⟨false,2287⟩,⟨false,3043⟩⟩, ⟨⟨true,647⟩,⟨false,89⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15061159738543⟩,⟨false,15076004089511⟩⟩, [
        ⟨⟨false,14993226323165⟩,⟨false,15008100745333⟩⟩,
        ⟨⟨true,1359087425495⟩,⟨true,1356366290585⟩⟩,
        ⟨⟨false,135276309205⟩,⟨false,135663936838⟩⟩,
        ⟨⟨true,13902283475⟩,⟨true,13850556834⟩⟩, ⟨⟨false,1460818590⟩,⟨false,1467506981⟩⟩,
        ⟨⟨true,156902456⟩,⟨true,156052549⟩⟩, ⟨⟨false,16943129⟩,⟨false,17050452⟩⟩,
        ⟨⟨true,1866850⟩,⟨true,1852850⟩⟩, ⟨⟨false,204582⟩,⟨false,206967⟩⟩,
        ⟨⟨true,23318⟩,⟨true,22355⟩⟩, ⟨⟨false,2257⟩,⟨false,3058⟩⟩, ⟨⟨true,663⟩,⟨false,123⟩⟩], [
        ⟨⟨false,15061159738543⟩,⟨false,15076004089511⟩⟩,
        ⟨⟨true,1366046940099⟩,⟨true,1363322372278⟩⟩,
        ⟨⟨false,136010007792⟩,⟨false,136398655713⟩⟩,
        ⟨⟨true,13980844261⟩,⟨true,13928939046⟩⟩, ⟨⟨false,1469329298⟩,⟨false,1476044531⟩⟩,
        ⟨⟨true,157837134⟩,⟨true,156983464⟩⟩, ⟨⟨false,17046059⟩,⟨false,17153886⟩⟩,
        ⟨⟨true,1878356⟩,⟨true,1864286⟩⟩, ⟨⟨false,205857⟩,⟨false,208249⟩⟩,
        ⟨⟨true,23463⟩,⟨true,22501⟩⟩, ⟨⟨false,2271⟩,⟨false,3075⟩⟩, ⟨⟨true,663⟩,⟨false,121⟩⟩,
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
        (hz : (⟨⟨true,942438538094⟩,⟨true,932621469988⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,942438538094⟩,⟨true,932621469988⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z8B0
