import Discharge.CalEarly.P3Z36D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z36B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z36D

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

private def midA : Iv := ⟨⟨false,22481160228489⟩,⟨false,22483198372051⟩⟩
private def halfA : Iv := ⟨⟨false,4008783754447⟩,⟨false,4008846972929⟩⟩
private def midB : Iv := ⟨⟨false,30630999605676⟩,⟨false,30632050286698⟩⟩
private def halfB : Iv := ⟨⟨false,4140004941718⟩,⟨false,4141055622740⟩⟩
private def midDiff : Iv := ⟨⟨true,8149839377189⟩,⟨true,8148851914644⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135447497063⟩,⟨true,4135395100360⟩⟩,
    ⟨⟨false,131955986782⟩,⟨false,131956910482⟩⟩, ⟨⟨false,1170669884⟩,⟨false,1170760724⟩⟩,
    ⟨⟨true,13624508⟩,⟨true,13624381⟩⟩, ⟨⟨true,1039168⟩,⟨true,1039076⟩⟩,
    ⟨⟨false,10967⟩,⟨false,10971⟩⟩, ⟨⟨false,1342⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135393582591⟩,⟨false,4135449050745⟩⟩,
    ⟨⟨false,131674188477⟩,⟨false,131710192232⟩⟩, ⟨⟨false,1453134512⟩,⟨false,1453803677⟩⟩,
    ⟨⟨true,12377258⟩,⟨true,12364722⟩⟩, ⟨⟨true,1302113⟩,⟨true,1300853⟩⟩,
    ⟨⟨false,5509⟩,⟨false,5532⟩⟩, ⟨⟨false,1995⟩,⟨false,2003⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1787667387048⟩,⟨false,1788253081152⟩⟩, [
        ⟨⟨false,1776461352735⟩,⟨false,1777052343521⟩⟩,
        ⟨⟨true,199154120092⟩,⟨true,198996405634⟩⟩,
        ⟨⟨false,22321949722⟩,⟨false,22350133938⟩⟩, ⟨⟨true,2511700431⟩,⟨true,2507330133⟩⟩,
        ⟨⟨false,282018472⟩,⟨false,282648470⟩⟩, ⟨⟨true,31850043⟩,⟨true,31763137⟩⟩,
        ⟨⟨false,3582120⟩,⟨false,3593782⟩⟩, ⟨⟨true,406046⟩,⟨true,404488⟩⟩,
        ⟨⟨false,45720⟩,⟨false,45950⟩⟩, ⟨⟨true,5226⟩,⟨true,5154⟩⟩,
        ⟨⟨false,563⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1787667387048⟩,⟨false,1788253081152⟩⟩,
        ⟨⟨true,200412866673⟩,⟨true,200255142084⟩⟩,
        ⟨⟨false,22463530515⟩,⟨false,22491785373⟩⟩, ⟨⟨true,2527662453⟩,⟨true,2523276208⟩⟩,
        ⟨⟨false,283816829⟩,⟨false,284449540⟩⟩, ⟨⟨true,32053530⟩,⟨true,31966215⟩⟩,
        ⟨⟨false,3605081⟩,⟨false,3616805⟩⟩, ⟨⟨true,408657⟩,⟨true,407088⟩⟩,
        ⟨⟨false,46014⟩,⟨false,46245⟩⟩, ⟨⟨true,5260⟩,⟨true,5189⟩⟩,
        ⟨⟨false,566⟩,⟨false,621⟩⟩, ⟨⟨true,91⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3093119121218⟩,⟨false,3094082998668⟩⟩, [
        ⟨⟨false,3075704841983⟩,⟨false,3076677885392⟩⟩,
        ⟨⟨true,325938780375⟩,⟨true,325676945701⟩⟩,
        ⟨⟨false,34696374324⟩,⟨false,34741426254⟩⟩, ⟨⟨true,3724976747⟩,⟨true,3718284076⟩⟩,
        ⟨⟨false,400734091⟩,⟨false,401659254⟩⟩, ⟨⟨true,43544647⟩,⟨true,43421940⟩⟩,
        ⟨⟨false,4729081⟩,⟨false,4744976⟩⟩, ⟨⟨true,519576⟩,⟨true,517501⟩⟩,
        ⟨⟨false,56855⟩,⟨false,57182⟩⟩, ⟨⟨true,6359⟩,⟨true,6233⟩⟩,
        ⟨⟨false,647⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3093119121218⟩,⟨false,3094082998668⟩⟩,
        ⟨⟨true,327805025670⟩,⟨true,327543222014⟩⟩,
        ⟨⟨false,34897515630⟩,⟨false,34942668040⟩⟩, ⟨⟨true,3746794467⟩,⟨true,3740079514⟩⟩,
        ⟨⟨false,403107903⟩,⟨false,404036744⟩⟩, ⟨⟨true,43804974⟩,⟨true,43681728⟩⟩,
        ⟨⟨false,4757640⟩,⟨false,4773616⟩⟩, ⟨⟨true,522743⟩,⟨true,520655⟩⟩,
        ⟨⟨false,57203⟩,⟨false,57534⟩⟩, ⟨⟨true,6400⟩,⟨true,6273⟩⟩,
        ⟨⟨false,651⟩,⟨false,757⟩⟩, ⟨⟨true,127⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4038548591436⟩,⟨false,4039750534811⟩⟩, [
        ⟨⟨false,4017877615650⟩,⟨false,4019091373423⟩⟩,
        ⟨⟨true,404130914777⟩,⟨true,403800656863⟩⟩,
        ⟨⟨false,41190867948⟩,⟨false,41245754549⟩⟩, ⟨⟨true,4267407987⟩,⟨true,4259540175⟩⟩,
        ⟨⟨false,445954785⟩,⟨false,447008695⟩⟩, ⟨⟨true,47345357⟩,⟨true,47209210⟩⟩,
        ⟨⟨false,5047011⟩,⟨false,5064291⟩⟩, ⟨⟨true,546478⟩,⟨true,544236⟩⟩,
        ⟨⟨false,59087⟩,⟨false,59476⟩⟩, ⟨⟨true,6575⟩,⟨true,6398⟩⟩,
        ⟨⟨false,638⟩,⟨false,791⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4038548591436⟩,⟨false,4039750534811⟩⟩,
        ⟨⟨true,406268535625⟩,⟨true,405938350656⟩⟩,
        ⟨⟨false,41414685723⟩,⟨false,41469684645⟩⟩, ⟨⟨true,4291127213⟩,⟨true,4283234806⟩⟩,
        ⟨⟨false,448488036⟩,⟨false,449545933⟩⟩, ⟨⟨true,47619138⟩,⟨true,47482415⟩⟩,
        ⟨⟨false,5076703⟩,⟨false,5094064⟩⟩, ⟨⟨true,549742⟩,⟨true,547488⟩⟩,
        ⟨⟨false,59443⟩,⟨false,59835⟩⟩, ⟨⟨true,6617⟩,⟨true,6440⟩⟩,
        ⟨⟨false,642⟩,⟨false,798⟩⟩, ⟨⟨true,159⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4717582817684⟩,⟨false,4718930051168⟩⟩, [
        ⟨⟨false,4695323229965⟩,⟨false,4696683974716⟩⟩,
        ⟨⟨true,450421490370⟩,⟨true,450046342891⟩⟩,
        ⟨⟨false,44359850836⟩,⟨false,44420284251⟩⟩, ⟨⟨true,4485931568⟩,⟨true,4477506568⟩⟩,
        ⟨⟨false,461001531⟩,⟨false,462106453⟩⟩, ⟨⟨true,48392207⟩,⟨true,48251599⟩⟩,
        ⟨⟨false,5119460⟩,⟨false,5137143⟩⟩, ⟨⟨true,551584⟩,⟨true,549267⟩⟩,
        ⟨⟨false,59415⟩,⟨false,59855⟩⟩, ⟨⟨true,6624⟩,⟨true,6399⟩⟩,
        ⟨⟨false,622⟩,⟨false,823⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4717582817684⟩,⟨false,4718930051168⟩⟩,
        ⟨⟨true,452668350248⟩,⟨true,452293303875⟩⟩,
        ⟨⟨false,44591211637⟩,⟨false,44651761734⟩⟩, ⟨⟨true,4510174116⟩,⟨true,4501723763⟩⟩,
        ⟨⟨false,463571108⟩,⟨false,464680104⟩⟩, ⟨⟨true,48668530⟩,⟨true,48527339⟩⟩,
        ⟨⟨false,5149328⟩,⟨false,5167093⟩⟩, ⟨⟨true,554860⟩,⟨true,552534⟩⟩,
        ⟨⟨false,59773⟩,⟨false,60216⟩⟩, ⟨⟨true,6666⟩,⟨true,6441⟩⟩,
        ⟨⟨false,626⟩,⟨false,830⟩⟩, ⟨⟨true,191⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5201251989588⟩,⟨false,5202684431633⟩⟩, [
        ⟨⟨false,5178294031839⟩,⟨false,5179740989255⟩⟩,
        ⟨⟨true,476310216648⟩,⟨true,475905597437⟩⟩,
        ⟨⟨false,45753063593⟩,⟨false,45816479650⟩⟩, ⟨⟨true,4561689663⟩,⟨true,4553024327⟩⟩,
        ⟨⟨false,465118882⟩,⟨false,466241390⟩⟩, ⟨⟨true,48619188⟩,⟨true,48477330⟩⟩,
        ⟨⟨false,5131888⟩,⟨false,5149686⟩⟩, ⟨⟨true,552301⟩,⟨true,549932⟩⟩,
        ⟨⟨false,59429⟩,⟨false,59917⟩⟩, ⟨⟨true,6656⟩,⟨true,6383⟩⟩,
        ⟨⟨false,606⟩,⟨false,855⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5201251989588⟩,⟨false,5202684431633⟩⟩,
        ⟨⟨true,478594916476⟩,⟨true,478190412947⟩⟩,
        ⟨⟨false,45986488291⟩,⟨false,46050022496⟩⟩, ⟨⟨true,4586045579⟩,⟨true,4577354679⟩⟩,
        ⟨⟨false,467694695⟩,⟨false,468821298⟩⟩, ⟨⟨true,48895861⟩,⟨true,48753416⟩⟩,
        ⟨⟨false,5161775⟩,⟨false,5179656⟩⟩, ⟨⟨true,555578⟩,⟨true,553200⟩⟩,
        ⟨⟨false,59787⟩,⟨false,60279⟩⟩, ⟨⟨true,6698⟩,⟨true,6425⟩⟩,
        ⟨⟨false,610⟩,⟨false,862⟩⟩, ⟨⟨true,223⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5542916099841⟩,⟨false,5544395836174⟩⟩, [
        ⟨⟨false,5519697983466⟩,⟨false,5521192766908⟩⟩,
        ⟨⟨true,489559346929⟩,⟨true,489135301438⟩⟩,
        ⟨⟨false,46271899121⟩,⟨false,46336801403⟩⟩, ⟨⟨true,4582359184⟩,⟨true,4573604740⟩⟩,
        ⟨⟨false,465944001⟩,⟨false,467071376⟩⟩, ⟨⟨true,48652866⟩,⟨true,48510724⟩⟩,
        ⟨⟨false,5133232⟩,⟨false,5151086⟩⟩, ⟨⟨true,552381⟩,⟨true,549963⟩⟩,
        ⟨⟨false,59413⟩,⟨false,59949⟩⟩, ⟨⟨true,6688⟩,⟨true,6367⟩⟩,
        ⟨⟨false,590⟩,⟨false,887⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5542916099841⟩,⟨false,5544395836174⟩⟩,
        ⟨⟨true,491854360605⟩,⟨true,491430436422⟩⟩,
        ⟨⟨false,46505737553⟩,⟨false,46570758402⟩⟩, ⟨⟨true,4606731901⟩,⟨true,4597951846⟩⟩,
        ⟨⟨false,468520495⟩,⟨false,469651975⟩⟩, ⟨⟨true,48929566⟩,⟨true,48786842⟩⟩,
        ⟨⟨false,5163120⟩,⟨false,5181057⟩⟩, ⟨⟨true,555658⟩,⟨true,553231⟩⟩,
        ⟨⟨false,59771⟩,⟨false,60311⟩⟩, ⟨⟨true,6730⟩,⟨true,6409⟩⟩,
        ⟨⟨false,594⟩,⟨false,894⟩⟩, ⟨⟨true,255⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5782272214387⟩,⟨false,5783776059201⟩⟩, [
        ⟨⟨false,5758983335136⟩,⟨false,5760502457916⟩⟩,
        ⟨⟨true,495289176471⟩,⟨true,494852231848⟩⟩,
        ⟨⟨false,46412850996⟩,⟨false,46478392716⟩⟩, ⟨⟨true,4585957740⟩,⟨true,4577178458⟩⟩,
        ⟨⟨false,466036811⟩,⟨false,467165101⟩⟩, ⟨⟨true,48655375⟩,⟨true,48513166⟩⟩,
        ⟨⟨false,5133274⟩,⟨false,5151177⟩⟩, ⟨⟨true,552413⟩,⟨true,549947⟩⟩,
        ⟨⟨false,59397⟩,⟨false,59981⟩⟩, ⟨⟨true,6720⟩,⟨true,6351⟩⟩,
        ⟨⟨false,574⟩,⟨false,919⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5782272214387⟩,⟨false,5783776059201⟩⟩,
        ⟨⟨true,497585982889⟩,⟨true,497149160831⟩⟩,
        ⟨⟨false,46646736027⟩,⟨false,46712396399⟩⟩, ⟨⟨true,4610331697⟩,⟨true,4601526802⟩⟩,
        ⟨⟨false,468613339⟩,⟨false,469745733⟩⟩, ⟨⟨true,48932078⟩,⟨true,48789284⟩⟩,
        ⟨⟨false,5163162⟩,⟨false,5181148⟩⟩, ⟨⟨true,555690⟩,⟨true,553215⟩⟩,
        ⟨⟨false,59755⟩,⟨false,60343⟩⟩, ⟨⟨true,6762⟩,⟨true,6393⟩⟩,
        ⟨⟨false,578⟩,⟨false,926⟩⟩, ⟨⟨true,287⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5948569018090⟩,⟨false,5950083350897⟩⟩, [
        ⟨⟨false,5925271854179⟩,⟨false,5926801519098⟩⟩,
        ⟨⟨true,496788602402⟩,⟨true,496343003354⟩⟩,
        ⟨⟨false,46429275464⟩,⟨false,46494997330⟩⟩, ⟨⟨true,4586161406⟩,⟨true,4577378814⟩⟩,
        ⟨⟨false,466039383⟩,⟨false,467167766⟩⟩, ⟨⟨true,48655438⟩,⟨true,48513180⟩⟩,
        ⟨⟨false,5133258⟩,⟨false,5151209⟩⟩, ⟨⟨true,552445⟩,⟨true,549931⟩⟩,
        ⟨⟨false,59381⟩,⟨false,60013⟩⟩, ⟨⟨true,6752⟩,⟨true,6335⟩⟩,
        ⟨⟨false,558⟩,⟨false,951⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5948569018090⟩,⟨false,5950083350897⟩⟩,
        ⟨⟨true,499085509835⟩,⟨true,498640033338⟩⟩,
        ⟨⟨false,46663161799⟩,⟨false,46729002328⟩⟩, ⟨⟨true,4610535382⟩,⟨true,4601727175⟩⟩,
        ⟨⟨false,468615912⟩,⟨false,469748398⟩⟩, ⟨⟨true,48932141⟩,⟨true,48789298⟩⟩,
        ⟨⟨false,5163146⟩,⟨false,5181180⟩⟩, ⟨⟨true,555722⟩,⟨true,553199⟩⟩,
        ⟨⟨false,59739⟩,⟨false,60375⟩⟩, ⟨⟨true,6794⟩,⟨true,6377⟩⟩,
        ⟨⟨false,562⟩,⟨false,958⟩⟩, ⟨⟨true,319⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6063149171785⟩,⟨false,6064670689064⟩⟩, [
        ⟨⟨false,6039848861781⟩,⟨false,6041385738869⟩⟩,
        ⟨⟨true,496103721591⟩,⟨true,495652230184⟩⟩,
        ⟨⟨false,46435499939⟩,⟨false,46501301516⟩⟩, ⟨⟨true,4586097548⟩,⟨true,4577313742⟩⟩,
        ⟨⟨false,466040068⟩,⟨false,467168510⟩⟩, ⟨⟨true,48655451⟩,⟨true,48513145⟩⟩,
        ⟨⟨false,5133242⟩,⟨false,5151241⟩⟩, ⟨⟨true,552462⟩,⟨true,549900⟩⟩,
        ⟨⟨false,59365⟩,⟨false,60045⟩⟩, ⟨⟨true,6769⟩,⟨true,6304⟩⟩,
        ⟨⟨false,542⟩,⟨false,983⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6063149171785⟩,⟨false,6064670689064⟩⟩,
        ⟨⟨true,498400596657⟩,⟨true,497949228073⟩⟩,
        ⟨⟨false,46669386628⟩,⟨false,46735306873⟩⟩, ⟨⟨true,4610471521⟩,⟨true,4601662098⟩⟩,
        ⟨⟨false,468616597⟩,⟨false,469749142⟩⟩, ⟨⟨true,48932154⟩,⟨true,48789263⟩⟩,
        ⟨⟨false,5163130⟩,⟨false,5181212⟩⟩, ⟨⟨true,555739⟩,⟨true,553168⟩⟩,
        ⟨⟨false,59723⟩,⟨false,60407⟩⟩, ⟨⟨true,6811⟩,⟨true,6346⟩⟩,
        ⟨⟨false,546⟩,⟨false,990⟩⟩, ⟨⟨true,336⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6141441628182⟩,⟨false,6142971342746⟩⟩, [
        ⟨⟨false,6118123176971⟩,⟨false,6119668329145⟩⟩,
        ⟨⟨true,494456972653⟩,⟨true,494001404414⟩⟩,
        ⟨⟨false,46471618303⟩,⟨false,46537582663⟩⟩, ⟨⟨true,4585275078⟩,⟨true,4576485572⟩⟩,
        ⟨⟨false,466059408⟩,⟨false,467188059⟩⟩, ⟨⟨true,48655007⟩,⟨true,48512649⟩⟩,
        ⟨⟨false,5133232⟩,⟨false,5151279⟩⟩, ⟨⟨true,552478⟩,⟨true,549868⟩⟩,
        ⟨⟨false,59349⟩,⟨false,60077⟩⟩, ⟨⟨true,6785⟩,⟨true,6272⟩⟩,
        ⟨⟨false,526⟩,⟨false,1015⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6141441628182⟩,⟨false,6142971342746⟩⟩,
        ⟨⟨true,496753434484⟩,⟨true,496297990108⟩⟩,
        ⟨⟨false,46705514716⟩,⟨false,46771597744⟩⟩, ⟨⟨true,4609648818⟩,⟨true,4600833691⟩⟩,
        ⟨⟨false,468635946⟩,⟨false,469768699⟩⟩, ⟨⟨true,48931710⟩,⟨true,48788767⟩⟩,
        ⟨⟨false,5163120⟩,⟨false,5181250⟩⟩, ⟨⟨true,555755⟩,⟨true,553136⟩⟩,
        ⟨⟨false,59707⟩,⟨false,60439⟩⟩, ⟨⟨true,6827⟩,⟨true,6314⟩⟩,
        ⟨⟨false,530⟩,⟨false,1022⟩⟩, ⟨⟨true,352⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6194496416831⟩,⟨false,6196033930935⟩⟩, [
        ⟨⟨false,6171142684616⟩,⟨false,6172695726928⟩⟩,
        ⟨⟨true,492539536136⟩,⟨true,492081109664⟩⟩,
        ⟨⟨false,46541967164⟩,⟨false,46608127164⟩⟩, ⟨⟨true,4582657688⟩,⟨true,4573857501⟩⟩,
        ⟨⟨false,466158077⟩,⟨false,467287315⟩⟩, ⟨⟨true,48651263⟩,⟨true,48508831⟩⟩,
        ⟨⟨false,5133353⟩,⟨false,5151449⟩⟩, ⟨⟨true,552494⟩,⟨true,549836⟩⟩,
        ⟨⟨false,59333⟩,⟨false,60109⟩⟩, ⟨⟨true,6801⟩,⟨true,6240⟩⟩,
        ⟨⟨false,510⟩,⟨false,1047⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6194496416831⟩,⟨false,6196033930935⟩⟩,
        ⟨⟨true,494834685303⟩,⟨true,494376384353⟩⟩,
        ⟨⟨false,46775913078⟩,⟨false,46842191739⟩⟩, ⟨⟨true,4607029536⟩,⟨true,4598203728⟩⟩,
        ⟨⟨false,468734688⟩,⟨false,469868029⟩⟩, ⟨⟨true,48927963⟩,⟨true,48784946⟩⟩,
        ⟨⟨false,5163241⟩,⟨false,5181420⟩⟩, ⟨⟨true,555771⟩,⟨true,553104⟩⟩,
        ⟨⟨false,59691⟩,⟨false,60471⟩⟩, ⟨⟨true,6843⟩,⟨true,6282⟩⟩,
        ⟨⟨false,514⟩,⟨false,1054⟩⟩, ⟨⟨true,368⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6230151660496⟩,⟨false,6231695935826⟩⟩, [
        ⟨⟨false,6206750508662⟩,⟨false,6208310395929⟩⟩,
        ⟨⟨true,490710843536⟩,⟨true,490250390263⟩⟩,
        ⟨⟨false,46636560623⟩,⟨false,46702915155⟩⟩, ⟨⟨true,4577729405⟩,⟨true,4568914680⟩⟩,
        ⟨⟨false,466416624⟩,⟨false,467546897⟩⟩, ⟨⟨true,48637628⟩,⟨true,48495084⟩⟩,
        ⟨⟨false,5134054⟩,⟨false,5152205⟩⟩, ⟨⟨true,552479⟩,⟨true,549773⟩⟩,
        ⟨⟨false,59317⟩,⟨false,60141⟩⟩, ⟨⟨true,6817⟩,⟨true,6208⟩⟩,
        ⟨⟨false,494⟩,⟨false,1079⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6230151660496⟩,⟨false,6231695935826⟩⟩,
        ⟨⟨true,493003522259⟩,⟨true,492543196426⟩⟩,
        ⟨⟨false,46870636157⟩,⟨false,46937109359⟩⟩, ⟨⟨true,4602094403⟩,⟨true,4593254056⟩⟩,
        ⟨⟨false,468993601⟩,⟨false,470127977⟩⟩, ⟨⟨true,48914307⟩,⟨true,48771180⟩⟩,
        ⟨⟨false,5163942⟩,⟨false,5182176⟩⟩, ⟨⟨true,555756⟩,⟨true,553041⟩⟩,
        ⟨⟨false,59675⟩,⟨false,60503⟩⟩, ⟨⟨true,6859⟩,⟨true,6250⟩⟩,
        ⟨⟨false,498⟩,⟨false,1086⟩⟩, ⟨⟨true,384⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6253915487269⟩,⟨false,6255465289044⟩⟩, [
        ⟨⟨false,6230461365155⟩,⟨false,6232026847417⟩⟩,
        ⟨⟨true,489131399168⟩,⟨true,488669496337⟩⟩,
        ⟨⟨false,46742224624⟩,⟨false,46808755121⟩⟩, ⟨⟨true,4570629865⟩,⟨true,4561798245⟩⟩,
        ⟨⟨false,466895671⟩,⟨false,468027452⟩⟩, ⟨⟨true,48605187⟩,⟨true,48462475⟩⟩,
        ⟨⟨false,5136237⟩,⟨false,5154448⟩⟩, ⟨⟨true,552352⟩,⟨true,549597⟩⟩,
        ⟨⟨false,59303⟩,⟨false,60175⟩⟩, ⟨⟨true,6833⟩,⟨true,6176⟩⟩,
        ⟨⟨false,478⟩,⟨false,1111⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6253915487269⟩,⟨false,6255465289044⟩⟩,
        ⟨⟨true,491420518923⟩,⟨true,490958745347⟩⟩,
        ⟨⟨false,46976540319⟩,⟨false,47043189519⟩⟩, ⟨⟨true,4594978585⟩,⟨true,4586121332⟩⟩,
        ⟨⟨false,469473756⟩,⟨false,470609643⟩⟩, ⟨⟨true,48881792⟩,⟨true,48738493⟩⟩,
        ⟨⟨false,5166134⟩,⟨false,5184424⟩⟩, ⟨⟨true,555629⟩,⟨true,552865⟩⟩,
        ⟨⟨false,59661⟩,⟨false,60537⟩⟩, ⟨⟨true,6875⟩,⟨true,6218⟩⟩,
        ⟨⟨false,482⟩,⟨false,1118⟩⟩, ⟨⟨true,400⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6269622858054⟩,⟨false,6271176991865⟩⟩, [
        ⟨⟨false,6246115888794⟩,⟨false,6247685754685⟩⟩,
        ⟨⟨true,487848787167⟩,⟨true,487385832585⟩⟩,
        ⟨⟨false,46847612167⟩,⟨false,46914293286⟩⟩, ⟨⟨true,4561945483⟩,⟨true,4553096280⟩⟩,
        ⟨⟨false,467613357⟩,⟨false,468747025⟩⟩, ⟨⟨true,48545730⟩,⟨true,48402780⟩⟩,
        ⟨⟨false,5141154⟩,⟨false,5159435⟩⟩, ⟨⟨true,551963⟩,⟨true,549159⟩⟩,
        ⟨⟨false,59314⟩,⟨false,60234⟩⟩, ⟨⟨true,6849⟩,⟨true,6144⟩⟩,
        ⟨⟨false,462⟩,⟨false,1143⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6269622858054⟩,⟨false,6271176991865⟩⟩,
        ⟨⟨true,490133552037⟩,⟨true,489670728396⟩⟩,
        ⟨⟨false,47082287754⟩,⟨false,47149087657⟩⟩, ⟨⟨true,4586264376⟩,⟨true,4577389517⟩⟩,
        ⟨⟨false,470193917⟩,⟨false,471331695⟩⟩, ⟨⟨true,48822127⟩,⟨true,48678593⟩⟩,
        ⟨⟨false,5171072⟩,⟨false,5189427⟩⟩, ⟨⟨true,555240⟩,⟨true,552425⟩⟩,
        ⟨⟨false,59672⟩,⟨false,60596⟩⟩, ⟨⟨true,6891⟩,⟨true,6186⟩⟩,
        ⟨⟨false,466⟩,⟨false,1150⟩⟩, ⟨⟨true,416⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6279919242763⟩,⟨false,6281476664697⟩⟩, [
        ⟨⟨false,6256363485864⟩,⟨false,6257936676093⟩⟩,
        ⟨⟨true,486851549722⟩,⟨true,486387818217⟩⟩,
        ⟨⟨false,46944855844⟩,⟨false,47011661281⟩⟩, ⟨⟨true,4552443412⟩,⟨true,4543577209⟩⟩,
        ⟨⟨false,468543759⟩,⟨false,469679566⟩⟩, ⟨⟨true,48454462⟩,⟨true,48311214⟩⟩,
        ⟨⟨false,5150106⟩,⟨false,5168465⟩⟩, ⟨⟨true,551103⟩,⟨true,548245⟩⟩,
        ⟨⟨false,59377⟩,⟨false,60345⟩⟩, ⟨⟨true,6865⟩,⟨true,6112⟩⟩,
        ⟨⟨false,446⟩,⟨false,1175⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6279919242763⟩,⟨false,6281476664697⟩⟩,
        ⟨⟨true,489131547249⟩,⟨true,488667947910⟩⟩,
        ⟨⟨false,47179998225⟩,⟨false,47246922578⟩⟩, ⟨⟨true,4576716504⟩,⟨true,4567824610⟩⟩,
        ⟨⟨false,471128823⟩,⟨false,472268744⟩⟩, ⟨⟨true,48730418⟩,⟨true,48586584⟩⟩,
        ⟨⟨false,5180068⟩,⟨false,5198499⟩⟩, ⟨⟨true,554374⟩,⟨true,551508⟩⟩,
        ⟨⟨false,59735⟩,⟨false,60708⟩⟩, ⟨⟨true,6907⟩,⟨true,6154⟩⟩,
        ⟨⟨false,450⟩,⟨false,1182⟩⟩, ⟨⟨true,432⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6286612849193⟩,⟨false,6288172702300⟩⟩, [
        ⟨⟨false,6263014572029⟩,⟨false,6264590217207⟩⟩,
        ⟨⟨true,486101585278⟩,⟨true,485637282372⟩⟩,
        ⟨⟨false,47029550536⟩,⟨false,47096455810⟩⟩, ⟨⟨true,4542864007⟩,⟨true,4533982222⟩⟩,
        ⟨⟨false,469628907⟩,⟨false,470766990⟩⟩, ⟨⟨true,48331363⟩,⟨true,48187765⟩⟩,
        ⟨⟨false,5164072⟩,⟨false,5182521⟩⟩, ⟨⟨true,549533⟩,⟨true,546624⟩⟩,
        ⟨⟨false,59534⟩,⟨false,60551⟩⟩, ⟨⟨true,6868⟩,⟨true,6067⟩⟩,
        ⟨⟨false,430⟩,⟨false,1207⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6286612849193⟩,⟨false,6288172702300⟩⟩,
        ⟨⟨true,488376773420⟩,⟨true,487912603373⟩⟩,
        ⟨⟨false,47265237724⟩,⟨false,47332262096⟩⟩, ⟨⟨true,4567075285⟩,⟨true,4558167760⟩⟩,
        ⟨⟨false,472220997⟩,⟨false,473363200⟩⟩, ⟨⟨true,48606520⟩,⟨true,48462336⟩⟩,
        ⟨⟨false,5194127⟩,⟨false,5212645⟩⟩, ⟨⟨true,552797⟩,⟨true,549877⟩⟩,
        ⟨⟨false,59894⟩,⟨false,60917⟩⟩, ⟨⟨true,6910⟩,⟨true,6109⟩⟩,
        ⟨⟨false,434⟩,⟨false,1214⟩⟩, ⟨⟨true,448⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5518272477077⟩,⟨false,5524929024398⟩⟩, [
        ⟨⟨false,5483796551755⟩,⟨false,5490458775168⟩⟩,
        ⟨⟨true,614301750076⟩,⟨true,613083077856⟩⟩,
        ⟨⟨false,68634302960⟩,⟨false,68824504519⟩⟩, ⟨⟨true,7721236527⟩,⟨true,7693805134⟩⟩,
        ⟨⟨false,863599734⟩,⟨false,867373993⟩⟩, ⟨⟨true,97565061⟩,⟨true,97061642⟩⟩,
        ⟨⟨false,10922894⟩,⟨false,10988614⟩⟩, ⟨⟨true,1239221⟩,⟨true,1230746⟩⟩,
        ⟨⟨false,138832⟩,⟨false,139941⟩⟩, ⟨⟨true,15838⟩,⟨true,15663⟩⟩,
        ⟨⟨false,1748⟩,⟨false,1814⟩⟩, ⟨⟨true,227⟩,⟨true,175⟩⟩], [
        ⟨⟨false,5518272477077⟩,⟨false,5524929024398⟩⟩,
        ⟨⟨true,618168908286⟩,⟨true,616947809698⟩⟩,
        ⟨⟨false,69068107590⟩,⟨false,69258929846⟩⟩, ⟨⟨true,7770102502⟩,⟨true,7742561677⟩⟩,
        ⟨⟨false,869086639⟩,⟨false,872877736⟩⟩, ⟨⟨true,98185733⟩,⟨true,97679898⟩⟩,
        ⟨⟨false,10992651⟩,⟨false,11058697⟩⟩, ⟨⟨true,1247143⟩,⟨true,1238628⟩⟩,
        ⟨⟨false,139723⟩,⟨false,140834⟩⟩, ⟨⟨true,15939⟩,⟨true,15764⟩⟩,
        ⟨⟨false,1761⟩,⟨false,1830⟩⟩, ⟨⟨true,231⟩,⟨true,176⟩⟩, ⟨⟨true,5⟩,⟨false,50⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8994546034913⟩,⟨false,9004879855586⟩⟩, [
        ⟨⟨false,8943554085350⟩,⟨false,8953900557994⟩⟩,
        ⟨⟨true,952026920575⟩,⟨true,950165097235⟩⟩,
        ⟨⟨false,101534842632⟩,⟨false,101816008578⟩⟩,
        ⟨⟨true,10949837525⟩,⟨true,10910710875⟩⟩, ⟨⟨false,1178686690⟩,⟨false,1183885269⟩⟩,
        ⟨⟨true,128647447⟩,⟨true,127976454⟩⟩, ⟨⟨false,13961200⟩,⟨false,14046196⟩⟩,
        ⟨⟨true,1540509⟩,⟨true,1529828⟩⟩, ⟨⟨false,168307⟩,⟨false,169691⟩⟩,
        ⟨⟨true,18803⟩,⟨true,18551⟩⟩, ⟨⟨false,2008⟩,⟨false,2132⟩⟩, ⟨⟨true,282⟩,⟨true,176⟩⟩], [
        ⟨⟨false,8994546034913⟩,⟨false,9004879855586⟩⟩,
        ⟨⟨true,957509695067⟩,⟨true,955644723735⟩⟩,
        ⟨⟨false,102126822946⟩,⟨false,102408819913⟩⟩,
        ⟨⟨true,11014257618⟩,⟨true,10974986986⟩⟩, ⟨⟨false,1185698874⟩,⟨false,1190919081⟩⟩,
        ⟨⟨true,129418881⟩,⟨true,128744866⟩⟩, ⟨⟨false,14045761⟩,⟨false,14131160⟩⟩,
        ⟨⟨true,1549903⟩,⟨true,1539173⟩⟩, ⟨⟨false,169342⟩,⟨false,170732⟩⟩,
        ⟨⟨true,18916⟩,⟨true,18667⟩⟩, ⟨⟨false,2023⟩,⟨false,2150⟩⟩, ⟨⟨true,286⟩,⟨true,177⟩⟩,
        ⟨⟨true,21⟩,⟨false,82⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11165138465164⟩,⟨false,11177446310912⟩⟩, [
        ⟨⟨false,11106655409549⟩,⟨false,11118981308208⟩⟩,
        ⟨⟨true,1131842428636⟩,⟨true,1129647628605⟩⟩,
        ⟨⟨false,116464552551⟩,⟨false,116787726891⟩⟩,
        ⟨⟨true,12199493464⟩,⟨true,12155647308⟩⟩, ⟨⟨false,1282748070⟩,⟨false,1288444824⟩⟩,
        ⟨⟨true,137416847⟩,⟨true,136695227⟩⟩, ⟨⟨false,14693372⟩,⟨false,14783406⟩⟩,
        ⟨⟨true,1602636⟩,⟨true,1591437⟩⟩, ⟨⟨false,173482⟩,⟨false,174958⟩⟩,
        ⟨⟨true,19272⟩,⟨true,18963⟩⟩, ⟨⟨false,2020⟩,⟨false,2194⟩⟩, ⟨⟨true,314⟩,⟨true,160⟩⟩], [
        ⟨⟨false,11165138465164⟩,⟨false,11177446310912⟩⟩,
        ⟨⟨true,1137950024381⟩,⟨true,1135751916740⟩⟩,
        ⟨⟨false,117108747285⟩,⟨false,117432817929⟩⟩,
        ⟨⟨true,12268298281⟩,⟨true,12224298242⟩⟩, ⟨⟨false,1290127645⟩,⟨false,1295847239⟩⟩,
        ⟨⟨true,138219334⟩,⟨true,137494562⟩⟩, ⟨⟨false,14780540⟩,⟨false,14870993⟩⟩,
        ⟨⟨true,1612253⟩,⟨true,1601003⟩⟩, ⟨⟨false,174537⟩,⟨false,176017⟩⟩,
        ⟨⟨true,19387⟩,⟨true,19083⟩⟩, ⟨⟨false,2035⟩,⟨false,2212⟩⟩, ⟨⟨true,318⟩,⟨true,161⟩⟩,
        ⟨⟨true,37⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12508510047949⟩,⟨false,12521840380118⟩⟩, [
        ⟨⟨false,12446866853322⟩,⟨false,12460218688216⟩⟩,
        ⟨⟨true,1223729260532⟩,⟨true,1221364833501⟩⟩,
        ⟨⟨false,122764525124⟩,⟨false,123106344389⟩⟩,
        ⟨⟨true,12635584838⟩,⟨true,12589959701⟩⟩, ⟨⟨false,1312795061⟩,⟨false,1318649867⟩⟩,
        ⟨⟨true,139516202⟩,⟨true,138781093⟩⟩, ⟨⟨false,14838642⟩,⟨false,14929819⟩⟩,
        ⟨⟨true,1612895⟩,⟨true,1601569⟩⟩, ⟨⟨false,174168⟩,⟨false,175700⟩⟩,
        ⟨⟨true,19347⟩,⟨true,18988⟩⟩, ⟨⟨false,2004⟩,⟨false,2226⟩⟩, ⟨⟨true,346⟩,⟨true,144⟩⟩], [
        ⟨⟨false,12508510047949⟩,⟨false,12521840380118⟩⟩,
        ⟨⟨true,1230054723658⟩,⟨true,1227686978971⟩⟩,
        ⟨⟨false,123423791958⟩,⟨false,123766525755⟩⟩,
        ⟨⟨true,12705438485⟩,⟨true,12659656956⟩⟩, ⟨⟨false,1320247512⟩,⟨false,1326125424⟩⟩,
        ⟨⟨true,140323805⟩,⟨true,139585521⟩⟩, ⟨⟨false,14926165⟩,⟨false,15017768⟩⟩,
        ⟨⟨true,1622539⟩,⟨true,1611162⟩⟩, ⟨⟨false,175225⟩,⟨false,176761⟩⟩,
        ⟨⟨true,19462⟩,⟨true,19108⟩⟩, ⟨⟨false,2019⟩,⟨false,2244⟩⟩, ⟨⟨true,350⟩,⟨true,145⟩⟩,
        ⟨⟨true,53⟩,⟨false,146⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13332586611142⟩,⟨false,13346422021180⟩⟩, [
        ⟨⟨false,13269741026992⟩,⟨false,13283599838900⟩⟩,
        ⟨⟨true,1268093717199⟩,⟨true,1265644123088⟩⟩,
        ⟨⟨false,125161693099⟩,⟨false,125511352191⟩⟩,
        ⟨⟨true,12766732981⟩,⟨true,12720499805⟩⟩, ⟨⟨false,1319943964⟩,⟨false,1325842311⟩⟩,
        ⟨⟨true,139912816⟩,⟨true,139174698⟩⟩, ⟨⟨false,14860412⟩,⟨false,14951817⟩⟩,
        ⟨⟨true,1614144⟩,⟨true,1602757⟩⟩, ⟨⟨false,174211⟩,⟨false,175794⟩⟩,
        ⟨⟨true,19379⟩,⟨true,18972⟩⟩, ⟨⟨false,1988⟩,⟨false,2258⟩⟩, ⟨⟨true,378⟩,⟨true,128⟩⟩], [
        ⟨⟨false,13332586611142⟩,⟨false,13346422021180⟩⟩,
        ⟨⟨true,1274484645601⟩,⟨true,1272031745962⟩⟩,
        ⟨⟨false,125824545759⟩,⟨false,126175123852⟩⟩,
        ⟨⟨true,12836784605⟩,⟨true,12790394496⟩⟩, ⟨⟨false,1327407343⟩,⟨false,1333328841⟩⟩,
        ⟨⟨true,140721031⟩,⟨true,139979736⟩⟩, ⟨⟨false,14947970⟩,⟨false,15039800⟩⟩,
        ⟨⟨true,1623789⟩,⟨true,1612351⟩⟩, ⟨⟨false,175268⟩,⟨false,176855⟩⟩,
        ⟨⟨true,19494⟩,⟨true,19092⟩⟩, ⟨⟨false,2003⟩,⟨false,2276⟩⟩, ⟨⟨true,382⟩,⟨true,129⟩⟩,
        ⟨⟨true,69⟩,⟨false,178⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13833649802633⟩,⟨false,13847718077890⟩⟩, [
        ⟨⟨false,13770415644307⟩,⟨false,13784508217623⟩⟩,
        ⟨⟨true,1287713461217⟩,⟨true,1285221443900⟩⟩,
        ⟨⟨false,125936108556⟩,⟨false,126288813719⟩⟩,
        ⟨⟨true,12797882396⟩,⟨true,12751470594⟩⟩, ⟨⟨false,1321195309⟩,⟨false,1327103287⟩⟩,
        ⟨⟨true,139964367⟩,⟨true,139225724⟩⟩, ⟨⟨false,14862492⟩,⟨false,14953965⟩⟩,
        ⟨⟨true,1614256⟩,⟨true,1602820⟩⟩, ⟨⟨false,174195⟩,⟨false,175826⟩⟩,
        ⟨⟨true,19411⟩,⟨true,18956⟩⟩, ⟨⟨false,1972⟩,⟨false,2290⟩⟩, ⟨⟨true,410⟩,⟨true,112⟩⟩], [
        ⟨⟨false,13833649802633⟩,⟨false,13847718077890⟩⟩,
        ⟨⟨true,1294119922574⟩,⟨true,1291624606655⟩⟩,
        ⟨⟨false,126599589095⟩,⟨false,126953214187⟩⟩,
        ⟨⟨true,12867959718⟩,⟨true,12821390894⟩⟩, ⟨⟨false,1328659743⟩,⟨false,1334590877⟩⟩,
        ⟨⟨true,140772628⟩,⟨true,140030804⟩⟩, ⟨⟨false,14950051⟩,⟨false,15041950⟩⟩,
        ⟨⟨true,1623901⟩,⟨true,1612414⟩⟩, ⟨⟨false,175252⟩,⟨false,176887⟩⟩,
        ⟨⟨true,19526⟩,⟨true,19076⟩⟩, ⟨⟨false,1987⟩,⟨false,2308⟩⟩, ⟨⟨true,414⟩,⟨true,113⟩⟩,
        ⟨⟨true,85⟩,⟨false,210⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14135624787341⟩,⟨false,14149788684847⟩⟩, [
        ⟨⟨false,14072298276574⟩,⟨false,14086486809111⟩⟩,
        ⟨⟨true,1295073242589⟩,⟨true,1292560004372⟩⟩,
        ⟨⟨false,126119932067⟩,⟨false,126473663645⟩⟩,
        ⟨⟨true,12802650444⟩,⟨true,12756198917⟩⟩, ⟨⟨false,1321319730⟩,⟨false,1327229154⟩⟩,
        ⟨⟨true,139967773⟩,⟨true,139229043⟩⟩, ⟨⟨false,14862558⟩,⟨false,14954081⟩⟩,
        ⟨⟨true,1614288⟩,⟨true,1602804⟩⟩, ⟨⟨false,174179⟩,⟨false,175858⟩⟩,
        ⟨⟨true,19443⟩,⟨true,18940⟩⟩, ⟨⟨false,1956⟩,⟨false,2322⟩⟩, ⟨⟨true,442⟩,⟨true,96⟩⟩], [
        ⟨⟨false,14135624787341⟩,⟨false,14149788684847⟩⟩,
        ⟨⟨true,1301482077618⟩,⟨true,1298965542452⟩⟩,
        ⟨⟨false,126783475119⟩,⟨false,127138126765⟩⟩,
        ⟨⟨true,12872729454⟩,⟨true,12826120894⟩⟩, ⟨⟨false,1328784208⟩,⟨false,1334716788⟩⟩,
        ⟨⟨true,140776034⟩,⟨true,140034126⟩⟩, ⟨⟨false,14950117⟩,⟨false,15042066⟩⟩,
        ⟨⟨true,1623933⟩,⟨true,1612398⟩⟩, ⟨⟨false,175236⟩,⟨false,176919⟩⟩,
        ⟨⟨true,19558⟩,⟨true,19060⟩⟩, ⟨⟨false,1971⟩,⟨false,2340⟩⟩, ⟨⟨true,446⟩,⟨true,97⟩⟩,
        ⟨⟨true,101⟩,⟨false,242⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14316010843954⟩,⟨false,14330205162419⟩⟩, [
        ⟨⟨false,14252674575330⟩,⟨false,14266893598155⟩⟩,
        ⟨⟨true,1296785636224⟩,⟨true,1294261536116⟩⟩,
        ⟨⟨false,126139261333⟩,⟨false,126493225603⟩⟩,
        ⟨⟨true,12802896383⟩,⟨true,12756440499⟩⟩, ⟨⟨false,1321322901⟩,⟨false,1327232440⟩⟩,
        ⟨⟨true,139967846⟩,⟨true,139229065⟩⟩, ⟨⟨false,14862542⟩,⟨false,14954113⟩⟩,
        ⟨⟨true,1614320⟩,⟨true,1602788⟩⟩, ⟨⟨false,174163⟩,⟨false,175890⟩⟩,
        ⟨⟨true,19475⟩,⟨true,18924⟩⟩, ⟨⟨false,1940⟩,⟨false,2354⟩⟩, ⟨⟨true,474⟩,⟨true,80⟩⟩], [
        ⟨⟨false,14316010843954⟩,⟨false,14330205162419⟩⟩,
        ⟨⟨true,1303194593133⟩,⟨true,1300667196080⟩⟩,
        ⟨⟨false,126802805993⟩,⟨false,127157690344⟩⟩,
        ⟨⟨true,12872975415⟩,⟨true,12826362498⟩⟩, ⟨⟨false,1328787379⟩,⟨false,1334720074⟩⟩,
        ⟨⟨true,140776107⟩,⟨true,140034148⟩⟩, ⟨⟨false,14950101⟩,⟨false,15042098⟩⟩,
        ⟨⟨true,1623965⟩,⟨true,1612382⟩⟩, ⟨⟨false,175220⟩,⟨false,176951⟩⟩,
        ⟨⟨true,19590⟩,⟨true,19044⟩⟩, ⟨⟨false,1955⟩,⟨false,2372⟩⟩, ⟨⟨true,478⟩,⟨true,81⟩⟩,
        ⟨⟨true,117⟩,⟨false,274⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14422807682889⟩,⟨false,14437019012403⟩⟩, [
        ⟨⟨false,14359468800498⟩,⟨false,14373704862013⟩⟩,
        ⟨⟨true,1296201486186⟩,⟨true,1293671160192⟩⟩,
        ⟨⟨false,126144422891⟩,⟨false,126498463597⟩⟩,
        ⟨⟨true,12802845103⟩,⟨true,12756388104⟩⟩, ⟨⟨false,1321323431⟩,⟨false,1327233029⟩⟩,
        ⟨⟨true,139967859⟩,⟨true,139229030⟩⟩, ⟨⟨false,14862526⟩,⟨false,14954145⟩⟩,
        ⟨⟨true,1614337⟩,⟨true,1602757⟩⟩, ⟨⟨false,174147⟩,⟨false,175922⟩⟩,
        ⟨⟨true,19492⟩,⟨true,18893⟩⟩, ⟨⟨false,1924⟩,⟨false,2386⟩⟩, ⟨⟨true,491⟩,⟨true,49⟩⟩], [
        ⟨⟨false,14422807682889⟩,⟨false,14437019012403⟩⟩,
        ⟨⟨true,1302610417057⟩,⟨true,1300076794353⟩⟩,
        ⟨⟨false,126807967832⟩,⟨false,127162928619⟩⟩,
        ⟨⟨true,12872924134⟩,⟨true,12826310100⟩⟩, ⟨⟨false,1328787909⟩,⟨false,1334720663⟩⟩,
        ⟨⟨true,140776120⟩,⟨true,140034113⟩⟩, ⟨⟨false,14950085⟩,⟨false,15042130⟩⟩,
        ⟨⟨true,1623982⟩,⟨true,1612351⟩⟩, ⟨⟨false,175204⟩,⟨false,176983⟩⟩,
        ⟨⟨true,19607⟩,⟨true,19013⟩⟩, ⟨⟨false,1939⟩,⟨false,2404⟩⟩, ⟨⟨true,495⟩,⟨true,50⟩⟩,
        ⟨⟨true,133⟩,⟨false,306⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14485473531980⟩,⟨false,14499704774980⟩⟩, [
        ⟨⟨false,14422120806654⟩,⟨false,14436376853294⟩⟩,
        ⟨⟨true,1294916316952⟩,⟨true,1292381894355⟩⟩,
        ⟨⟨false,126171955051⟩,⟨false,126526152818⟩⟩,
        ⟨⟨true,12802231562⟩,⟨true,12755769366⟩⟩, ⟨⟨false,1321337569⟩,⟨false,1327247359⟩⟩,
        ⟨⟨true,139967547⟩,⟨true,139228666⟩⟩, ⟨⟨false,14862513⟩,⟨false,14954180⟩⟩,
        ⟨⟨true,1614353⟩,⟨true,1602725⟩⟩, ⟨⟨false,174131⟩,⟨false,175954⟩⟩,
        ⟨⟨true,19508⟩,⟨true,18861⟩⟩, ⟨⟨false,1908⟩,⟨false,2418⟩⟩, ⟨⟨true,507⟩,⟨true,17⟩⟩], [
        ⟨⟨false,14485473531980⟩,⟨false,14499704774980⟩⟩,
        ⟨⟨true,1301324939294⟩,⟨true,1298787220825⟩⟩,
        ⟨⟨false,126835507111⟩,⟨false,127190624959⟩⟩,
        ⟨⟨true,12872310421⟩,⟨true,12825691192⟩⟩, ⟨⟨false,1328802051⟩,⟨false,1334734998⟩⟩,
        ⟨⟨true,140775808⟩,⟨true,140033749⟩⟩, ⟨⟨false,14950072⟩,⟨false,15042165⟩⟩,
        ⟨⟨true,1623998⟩,⟨true,1612319⟩⟩, ⟨⟨false,175188⟩,⟨false,177015⟩⟩,
        ⟨⟨true,19623⟩,⟨true,18981⟩⟩, ⟨⟨false,1923⟩,⟨false,2436⟩⟩, ⟨⟨true,511⟩,⟨true,18⟩⟩,
        ⟨⟨true,149⟩,⟨false,338⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14521920046973⟩,⟨false,14536168814719⟩⟩, [
        ⟨⟨false,14458543760044⟩,⟨false,14472817403928⟩⟩,
        ⟨⟨true,1293618281004⟩,⟨true,1291081045320⟩⟩,
        ⟨⟨false,126218898467⟩,⟨false,126573278715⟩⟩,
        ⟨⟨true,12800509148⟩,⟨true,12754037464⟩⟩, ⟨⟨false,1321401628⟩,⟨false,1327311918⟩⟩,
        ⟨⟨true,139965153⟩,⟨true,139226205⟩⟩, ⟨⟨false,14862580⟩,⟨false,14954295⟩⟩,
        ⟨⟨true,1614369⟩,⟨true,1602693⟩⟩, ⟨⟨false,174115⟩,⟨false,175986⟩⟩,
        ⟨⟨true,19524⟩,⟨true,18829⟩⟩, ⟨⟨false,1892⟩,⟨false,2450⟩⟩, ⟨⟨true,523⟩,⟨false,15⟩⟩], [
        ⟨⟨false,14521920046973⟩,⟨false,14536168814719⟩⟩,
        ⟨⟨true,1300026038912⟩,⟨true,1297485508468⟩⟩,
        ⟨⟨false,126882482692⟩,⟨false,127237783025⟩⟩,
        ⟨⟨true,12870586795⟩,⟨true,12823958076⟩⟩, ⟨⟨false,1328866159⟩,⟨false,1334799604⟩⟩,
        ⟨⟨true,140773414⟩,⟨true,140031287⟩⟩, ⟨⟨false,14950139⟩,⟨false,15042281⟩⟩,
        ⟨⟨true,1624014⟩,⟨true,1612287⟩⟩, ⟨⟨false,175172⟩,⟨false,177047⟩⟩,
        ⟨⟨true,19639⟩,⟨true,18949⟩⟩, ⟨⟨false,1907⟩,⟨false,2468⟩⟩, ⟨⟨true,527⟩,⟨false,14⟩⟩,
        ⟨⟨true,165⟩,⟨false,370⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14542930413751⟩,⟨false,14557192806137⟩⟩, [
        ⟨⟨false,14479526717330⟩,⟨false,14493814041927⟩⟩,
        ⟨⟨true,1292551416848⟩,⟨true,1290012205870⟩⟩,
        ⟨⟨false,126273537925⟩,⟨false,126628091678⟩⟩,
        ⟨⟨true,12797690244⟩,⟨true,12751206029⟩⟩, ⟨⟨false,1321548089⟩,⟨false,1327459250⟩⟩,
        ⟨⟨true,139957513⟩,⟨true,139218462⟩⟩, ⟨⟨false,14862960⟩,⟨false,14954726⟩⟩,
        ⟨⟨true,1614372⟩,⟨true,1602648⟩⟩, ⟨⟨false,174099⟩,⟨false,176018⟩⟩,
        ⟨⟨true,19540⟩,⟨true,18797⟩⟩, ⟨⟨false,1876⟩,⟨false,2482⟩⟩, ⟨⟨true,539⟩,⟨false,47⟩⟩], [
        ⟨⟨false,14542930413751⟩,⟨false,14557192806137⟩⟩,
        ⟨⟨true,1298957760731⟩,⟨true,1296415255958⟩⟩,
        ⟨⟨false,126937195629⟩,⟨false,127292669506⟩⟩,
        ⟨⟨true,12867764046⟩,⟨true,12821122788⟩⟩, ⟨⟨false,1329012826⟩,⟨false,1334947139⟩⟩,
        ⟨⟨true,140765761⟩,⟨true,140023536⟩⟩, ⟨⟨false,14950519⟩,⟨false,15042713⟩⟩,
        ⟨⟨true,1624017⟩,⟨true,1612242⟩⟩, ⟨⟨false,175156⟩,⟨false,177079⟩⟩,
        ⟨⟨true,19655⟩,⟨true,18917⟩⟩, ⟨⟨false,1891⟩,⟨false,2500⟩⟩, ⟨⟨true,543⟩,⟨false,46⟩⟩,
        ⟨⟨true,181⟩,⟨false,402⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14554935459139⟩,⟨false,14569207703930⟩⟩, [
        ⟨⟨false,14491505370894⟩,⟨false,14505802584519⟩⟩,
        ⟨⟨true,1291759262160⟩,⟨true,1289218633740⟩⟩,
        ⟨⟨false,126326150986⟩,⟨false,126680854790⟩⟩,
        ⟨⟨true,12794180466⟩,⟨true,12747682503⟩⟩, ⟨⟨false,1321783234⟩,⟨false,1327695591⟩⟩,
        ⟨⟨true,139941710⟩,⟨true,139202519⟩⟩, ⟨⟨false,14864005⟩,⟨false,14955829⟩⟩,
        ⟨⟨true,1614324⟩,⟨true,1602551⟩⟩, ⟨⟨false,174083⟩,⟨false,176050⟩⟩,
        ⟨⟨true,19556⟩,⟨true,18765⟩⟩, ⟨⟨false,1860⟩,⟨false,2514⟩⟩, ⟨⟨true,555⟩,⟨false,79⟩⟩], [
        ⟨⟨false,14554935459139⟩,⟨false,14569207703930⟩⟩,
        ⟨⟨true,1298163845417⟩,⟨true,1295619923838⟩⟩,
        ⟨⟨false,126989926654⟩,⟨false,127345550665⟩⟩,
        ⟨⟨true,12864246333⟩,⟨true,12817591309⟩⟩, ⟨⟨false,1329248510⟩,⟨false,1335184015⟩⟩,
        ⟨⟨true,140749925⟩,⟨true,140007557⟩⟩, ⟨⟨false,14951566⟩,⟨false,15043817⟩⟩,
        ⟨⟨true,1623969⟩,⟨true,1612145⟩⟩, ⟨⟨false,175140⟩,⟨false,177111⟩⟩,
        ⟨⟨true,19671⟩,⟨true,18885⟩⟩, ⟨⟨false,1875⟩,⟨false,2532⟩⟩, ⟨⟨true,559⟩,⟨false,78⟩⟩,
        ⟨⟨true,197⟩,⟨false,434⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14561734482337⟩,⟨false,14576013509063⟩⟩, [
        ⟨⟨false,14498281746980⟩,⟨false,14512585762920⟩⟩,
        ⟨⟨true,1291207014011⟩,⟨true,1288665373374⟩⟩,
        ⟨⟨false,126371287415⟩,⟨false,126726113537⟩⟩,
        ⟨⟨true,12790480665⟩,⟨true,12743969243⟩⟩, ⟨⟨false,1322087382⟩,⟨false,1328001143⟩⟩,
        ⟨⟨true,139916655⟩,⟨true,139177282⟩⟩, ⟨⟨false,14866054⟩,⟨false,14957940⟩⟩,
        ⟨⟨true,1614177⟩,⟨true,1602354⟩⟩, ⟨⟨false,174073⟩,⟨false,176088⟩⟩,
        ⟨⟨true,19572⟩,⟨true,18733⟩⟩, ⟨⟨false,1844⟩,⟨false,2546⟩⟩, ⟨⟨true,571⟩,⟨false,111⟩⟩], [
        ⟨⟨false,14561734482337⟩,⟨false,14576013509063⟩⟩,
        ⟨⟨true,1297609740830⟩,⟨true,1295064807089⟩⟩,
        ⟨⟨false,127035215691⟩,⟨false,127390962171⟩⟩,
        ⟨⟨true,12860533949⟩,⟨true,12813865441⟩⟩, ⟨⟨false,1329553700⟩,⟨false,1335490611⟩⟩,
        ⟨⟨true,140724786⟩,⟨true,139982232⟩⟩, ⟨⟨false,14953622⟩,⟨false,15045936⟩⟩,
        ⟨⟨true,1623821⟩,⟨true,1611946⟩⟩, ⟨⟨false,175130⟩,⟨false,177149⟩⟩,
        ⟨⟨true,19687⟩,⟨true,18853⟩⟩, ⟨⟨false,1859⟩,⟨false,2564⟩⟩, ⟨⟨true,575⟩,⟨false,110⟩⟩,
        ⟨⟨true,213⟩,⟨false,466⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14565551127482⟩,⟨false,14579834653531⟩⟩, [
        ⟨⟨false,14502080434863⟩,⟨false,14516388959262⟩⟩,
        ⟨⟨true,1290838766930⟩,⟨true,1288296416927⟩⟩,
        ⟨⟨false,126407059595⟩,⟨false,126761981721⟩⟩,
        ⟨⟨true,12786998544⟩,⟨true,12740474904⟩⟩, ⟨⟨false,1322427034⟩,⟨false,1328342292⟩⟩,
        ⟨⟨true,139883474⟩,⟨true,139143885⟩⟩, ⟨⟨false,14869282⟩,⟨false,14961235⟩⟩,
        ⟨⟨true,1613882⟩,⟨true,1602007⟩⟩, ⟨⟨false,174080⟩,⟨false,176143⟩⟩,
        ⟨⟨true,19588⟩,⟨true,18701⟩⟩, ⟨⟨false,1828⟩,⟨false,2578⟩⟩, ⟨⟨true,587⟩,⟨false,143⟩⟩], [
        ⟨⟨false,14565551127482⟩,⟨false,14579834653531⟩⟩,
        ⟨⟨true,1297239745700⟩,⟨true,1294694102131⟩⟩,
        ⟨⟨false,127071158392⟩,⟨false,127427001051⟩⟩,
        ⟨⟨true,12857035162⟩,⟨true,12810354400⟩⟩, ⟨⟨false,1329894984⟩,⟨false,1335833396⟩⟩,
        ⟨⟨true,140691447⟩,⟨true,139948675⟩⟩, ⟨⟨false,14956867⟩,⟨false,15049246⟩⟩,
        ⟨⟨true,1623524⟩,⟨true,1611599⟩⟩, ⟨⟨false,175137⟩,⟨false,177205⟩⟩,
        ⟨⟨true,19703⟩,⟨true,18821⟩⟩, ⟨⟨false,1843⟩,⟨false,2596⟩⟩, ⟨⟨true,591⟩,⟨false,142⟩⟩,
        ⟨⟨true,229⟩,⟨false,498⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14567674712164⟩,⟨false,14581961136567⟩⟩, [
        ⟨⟨false,14504190591936⟩,⟨false,14518502016982⟩⟩,
        ⟨⟨true,1290601451741⟩,⟨true,1288058615241⟩⟩,
        ⟨⟨false,126433790392⟩,⟨false,126788785729⟩⟩,
        ⟨⟨true,12783982970⟩,⟨true,12737448866⟩⟩, ⟨⟨false,1322767745⟩,⟨false,1328684469⟩⟩,
        ⟨⟨true,139844937⟩,⟨true,139105110⟩⟩, ⟨⟨false,14873628⟩,⟨false,14965655⟩⟩,
        ⟨⟨true,1613410⟩,⟨true,1601484⟩⟩, ⟨⟨false,174113⟩,⟨false,176224⟩⟩,
        ⟨⟨true,19604⟩,⟨true,18669⟩⟩, ⟨⟨false,1812⟩,⟨false,2610⟩⟩, ⟨⟨true,603⟩,⟨false,175⟩⟩], [
        ⟨⟨false,14567674712164⟩,⟨false,14581961136567⟩⟩,
        ⟨⟨true,1297000915671⟩,⟨true,1294454784803⟩⟩,
        ⟨⟨false,127098060355⟩,⟨false,127453976438⟩⟩,
        ⟨⟨true,12854000217⟩,⟨true,12807308953⟩⟩, ⟨⟨false,1330237892⟩,⟨false,1336177774⟩⟩,
        ⟨⟨true,140652664⟩,⟨true,139909652⟩⟩, ⟨⟨false,14961242⟩,⟨false,15053695⟩⟩,
        ⟨⟨true,1623049⟩,⟨true,1611073⟩⟩, ⟨⟨false,175170⟩,⟨false,177286⟩⟩,
        ⟨⟨true,19719⟩,⟨true,18789⟩⟩, ⟨⟨false,1827⟩,⟨false,2628⟩⟩, ⟨⟨true,607⟩,⟨false,174⟩⟩,
        ⟨⟨true,245⟩,⟨false,530⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,392682724206⟩,⟨true,382865656100⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,392682724206⟩,⟨true,382865656100⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z36B0
