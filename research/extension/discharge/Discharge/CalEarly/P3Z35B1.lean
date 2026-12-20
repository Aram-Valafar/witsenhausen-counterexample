import Discharge.CalEarly.P3Z35D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z35B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z35D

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

private def midA : Iv := ⟨⟨false,22479124594519⟩,⟨false,22481162769848⟩⟩
private def halfA : Iv := ⟨⟨false,4008720864515⟩,⟨false,4008784087155⟩⟩
private def midB : Iv := ⟨⟨false,30629950343725⟩,⟨false,30631001042710⟩⟩
private def halfB : Iv := ⟨⟨false,4141054185706⟩,⟨false,4142104884691⟩⟩
private def midDiff : Iv := ⟨⟨true,8150825749208⟩,⟨true,8149838272859⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135395103432⟩,⟨true,4135342746209⟩⟩,
    ⟨⟨false,131955073597⟩,⟨false,131955997428⟩⟩, ⟨⟨false,1170579214⟩,⟨false,1170670057⟩⟩,
    ⟨⟨true,13624628⟩,⟨true,13624501⟩⟩, ⟨⟨true,1039082⟩,⟨true,1038990⟩⟩,
    ⟨⟨false,10967⟩,⟨false,10972⟩⟩, ⟨⟨false,1342⟩,⟨false,1346⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135341153042⟩,⟨false,4135396732512⟩⟩,
    ⟨⟨false,131710192086⟩,⟨false,131746196471⟩⟩, ⟨⟨false,1453803622⟩,⟨false,1454472888⟩⟩,
    ⟨⟨true,12389786⟩,⟨true,12377241⟩⟩, ⟨⟨true,1303367⟩,⟨true,1302106⟩⟩,
    ⟨⟨false,5525⟩,⟨false,5548⟩⟩, ⟨⟨false,1999⟩,⟨false,2006⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1787147958204⟩,⟨false,1787733466276⟩⟩, [
        ⟨⟨false,1775935853139⟩,⟨false,1776526650094⟩⟩,
        ⟨⟨true,199178439896⟩,⟨true,199020810792⟩⟩,
        ⟨⟨false,22334005999⟩,⟨false,22362182018⟩⟩, ⟨⟨true,2514099172⟩,⟨true,2509728660⟩⟩,
        ⟨⟨false,282405446⟩,⟨false,283035709⟩⟩, ⟨⟨true,31906866⟩,⟨true,31819887⟩⟩,
        ⟨⟨false,3590003⟩,⟨false,3601677⟩⟩, ⟨⟨true,407108⟩,⟨true,405545⟩⟩,
        ⟨⟨false,45859⟩,⟨false,46090⟩⟩, ⟨⟨true,5243⟩,⟨true,5172⟩⟩,
        ⟨⟨false,565⟩,⟨false,618⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1787147958204⟩,⟨false,1787733466276⟩⟩,
        ⟨⟨true,200438393186⟩,⟨true,200280753414⟩⟩,
        ⟨⟨false,22475781299⟩,⟨false,22504028026⟩⟩, ⟨⟨true,2530089730⟩,⟨true,2525703254⟩⟩,
        ⟨⟨false,284207763⟩,⟨false,284840746⟩⟩, ⟨⟨true,32110890⟩,⟨true,32023497⟩⟩,
        ⟨⟨false,3613031⟩,⟨false,3624771⟩⟩, ⟨⟨true,409723⟩,⟨true,408155⟩⟩,
        ⟨⟨false,46155⟩,⟨false,46383⟩⟩, ⟨⟨true,5279⟩,⟨true,5205⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3092269632152⟩,⟨false,3093233216262⟩⟩, [
        ⟨⟨false,3074844905089⟩,⟨false,3075817642990⟩⟩,
        ⟨⟨true,325991425290⟩,⟨true,325729733164⟩⟩,
        ⟨⟨false,34717141640⟩,⟨false,34762181498⟩⟩, ⟨⟨true,3728807677⟩,⟨true,3722114374⟩⟩,
        ⟨⟨false,401318046⟩,⟨false,402243658⟩⟩, ⟨⟨true,43626401⟩,⟨true,43503577⟩⟩,
        ⟨⟨false,4739959⟩,⟨false,4755870⟩⟩, ⟨⟨true,520988⟩,⟨true,518906⟩⟩,
        ⟨⟨false,57038⟩,⟨false,57364⟩⟩, ⟨⟨true,6382⟩,⟨true,6255⟩⟩,
        ⟨⟨false,650⟩,⟨false,754⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3092269632152⟩,⟨false,3093233216262⟩⟩,
        ⟨⟨true,327859596525⟩,⟨true,327597934642⟩⟩,
        ⟨⟨false,34918576345⟩,⟨false,34963716790⟩⟩, ⟨⟨true,3750666435⟩,⟨true,3743950818⟩⟩,
        ⟨⟨false,403697320⟩,⟨false,404626617⟩⟩, ⟨⟨true,43887435⟩,⟨true,43764073⟩⟩,
        ⟨⟨false,4768601⟩,⟨false,4784600⟩⟩, ⟨⟨true,524160⟩,⟨true,522071⟩⟩,
        ⟨⟨false,57387⟩,⟨false,57712⟩⟩, ⟨⟨true,6422⟩,⟨true,6293⟩⟩,
        ⟨⟨false,656⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4037495985958⟩,⟨false,4038697576298⟩⟩, [
        ⟨⟨false,4016811588464⟩,⟨false,4018024978753⟩⟩,
        ⟨⟨true,404210731079⟩,⟨true,403880654261⟩⟩,
        ⟨⟨false,41217562969⟩,⟨false,41272436052⟩⟩, ⟨⟨true,4272037490⟩,⟨true,4264168625⟩⟩,
        ⟨⟨false,446630723⟩,⟨false,447685195⟩⟩, ⟨⟨true,47436946⟩,⟨true,47300661⟩⟩,
        ⟨⟨false,5058891⟩,⟨false,5076185⟩⟩, ⟨⟨true,547989⟩,⟨true,545744⟩⟩,
        ⟨⟨false,59279⟩,⟨false,59666⟩⟩, ⟨⟨true,6599⟩,⟨true,6421⟩⟩,
        ⟨⟨false,642⟩,⟨false,795⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4037495985958⟩,⟨false,4038697576298⟩⟩,
        ⟨⟨true,406350678327⟩,⟨true,406020673580⟩⟩,
        ⟨⟨false,41441720283⟩,⟨false,41496705808⟩⟩, ⟨⟨true,4295802676⟩,⟨true,4287909188⟩⟩,
        ⟨⟨false,449169940⟩,⟨false,450228403⟩⟩, ⟨⟨true,47711482⟩,⟨true,47574622⟩⟩,
        ⟨⟨false,5088669⟩,⟨false,5106056⟩⟩, ⟨⟨true,551257⟩,⟨true,549004⟩⟩,
        ⟨⟨false,59638⟩,⟨false,60024⟩⟩, ⟨⟨true,6639⟩,⟨true,6461⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4716410303713⟩,⟨false,4717757152243⟩⟩, [
        ⟨⟨false,4694135396203⟩,⟨false,4695495740545⟩⟩,
        ⟨⟨true,450524870884⟩,⟨true,450149930646⟩⟩,
        ⟨⟨false,44390333490⟩,⟨false,44450753232⟩⟩, ⟨⟨true,4490970248⟩,⟨true,4482543857⟩⟩,
        ⟨⟨false,461715861⟩,⟨false,462821417⟩⟩, ⟨⟨true,48487164⟩,⟨true,48346414⟩⟩,
        ⟨⟨false,5131624⟩,⟨false,5149321⟩⟩, ⟨⟨true,553118⟩,⟨true,550800⟩⟩,
        ⟨⟨false,59610⟩,⟨false,60048⟩⟩, ⟨⟨true,6648⟩,⟨true,6422⟩⟩,
        ⟨⟨false,626⟩,⟨false,827⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4716410303713⟩,⟨false,4717757152243⟩⟩,
        ⟨⟨true,452774262102⟩,⟨true,452399422070⟩⟩,
        ⟨⟨false,44622053074⟩,⟨false,44682589624⟩⟩, ⟨⟨true,4515260443⟩,⟨true,4506808668⟩⟩,
        ⟨⟨false,464291546⟩,⟨false,465401178⟩⟩, ⟨⟨true,48764254⟩,⟨true,48622920⟩⟩,
        ⟨⟨false,5161577⟩,⟨false,5179369⟩⟩, ⟨⟨true,556397⟩,⟨true,554073⟩⟩,
        ⟨⟨false,59970⟩,⟨false,60407⟩⟩, ⟨⟨true,6688⟩,⟨true,6462⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5200012694672⟩,⟨false,5201444735503⟩⟩, [
        ⟨⟨false,5177038292820⟩,⟨false,5178484833296⟩⟩,
        ⟨⟨true,476432730583⟩,⟨true,476028336438⟩⟩,
        ⟨⟨false,45785791475⟩,⟨false,45849194332⟩⟩, ⟨⟨true,4566915321⟩,⟨true,4558248356⟩⟩,
        ⟨⟨false,465846899⟩,⟨false,466970079⟩⟩, ⟨⟨true,48715089⟩,⟨true,48573086⟩⟩,
        ⟨⟨false,5144113⟩,⟨false,5161927⟩⟩, ⟨⟨true,553841⟩,⟨true,551469⟩⟩,
        ⟨⟨false,59624⟩,⟨false,60111⟩⟩, ⟨⟨true,6680⟩,⟨true,6406⟩⟩,
        ⟨⟨false,610⟩,⟨false,859⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5200012694672⟩,⟨false,5201444735503⟩⟩,
        ⟨⟨true,478720055301⟩,⟨true,478315775933⟩⟩,
        ⟨⟨false,46019581821⟩,⟨false,46083102944⟩⟩, ⟨⟨true,4591319353⟩,⟨true,4582626799⟩⟩,
        ⟨⟨false,468428853⟩,⟨false,469556127⟩⟩, ⟨⟨true,48992528⟩,⟨true,48849939⟩⟩,
        ⟨⟨false,5174084⟩,⟨false,5191991⟩⟩, ⟨⟨true,557120⟩,⟨true,554742⟩⟩,
        ⟨⟨false,59984⟩,⟨false,60470⟩⟩, ⟨⟨true,6720⟩,⟨true,6446⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5541642879585⟩,⟨false,5543122206768⟩⟩, [
        ⟨⟨false,5518407718916⟩,⟨false,5519902077579⟩⟩,
        ⟨⟨true,489696649059⟩,⟨true,489272840841⟩⟩,
        ⟨⟨false,46305825977⟩,⟨false,46370715775⟩⟩, ⟨⟨true,4587656563⟩,⟨true,4578900349⟩⟩,
        ⟨⟨false,466675831⟩,⟨false,467803893⟩⟩, ⟨⟨true,48748961⟩,⟨true,48606674⟩⟩,
        ⟨⟨false,5145465⟩,⟨false,5163337⟩⟩, ⟨⟨true,553922⟩,⟨true,551501⟩⟩,
        ⟨⟨false,59608⟩,⟨false,60143⟩⟩, ⟨⟨true,6712⟩,⟨true,6390⟩⟩,
        ⟨⟨false,594⟩,⟨false,891⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5541642879585⟩,⟨false,5543122206768⟩⟩,
        ⟨⟨true,491994323471⟩,⟨true,491570635660⟩⟩,
        ⟨⟨false,46540031972⟩,⟨false,46605040453⟩⟩, ⟨⟨true,4612077493⟩,⟨true,4603295639⟩⟩,
        ⟨⟨false,469258473⟩,⟨false,470390632⟩⟩, ⟨⟨true,49026427⟩,⟨true,48883555⟩⟩,
        ⟨⟨false,5175437⟩,⟨false,5193402⟩⟩, ⟨⟨true,557201⟩,⟨true,554774⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60502⟩⟩, ⟨⟨true,6752⟩,⟨true,6430⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5780984571607⟩,⟨false,5782488003517⟩⟩, [
        ⟨⟨false,5757678380960⟩,⟨false,5759197075461⟩⟩,
        ⟨⟨true,495437453012⟩,⟨true,495000754027⟩⟩,
        ⟨⟨false,46447311255⟩,⟨false,46512841248⟩⟩, ⟨⟨true,4591275036⟩,⟨true,4582493912⟩⟩,
        ⟨⟨false,466769315⟩,⟨false,467898293⟩⟩, ⟨⟨true,48751494⟩,⟨true,48609135⟩⟩,
        ⟨⟨false,5145508⟩,⟨false,5163428⟩⟩, ⟨⟨true,553954⟩,⟨true,551485⟩⟩,
        ⟨⟨false,59592⟩,⟨false,60175⟩⟩, ⟨⟨true,6744⟩,⟨true,6374⟩⟩,
        ⟨⟨false,578⟩,⟨false,923⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5780984571607⟩,⟨false,5782488003517⟩⟩,
        ⟨⟨true,497736930100⟩,⟨true,497300352799⟩⟩,
        ⟨⟨false,46681564184⟩,⟨false,46747212954⟩⟩, ⟨⟨true,4615697218⟩,⟨true,4606890451⟩⟩,
        ⟨⟨false,469351991⟩,⟨false,470485069⟩⟩, ⟨⟨true,49028962⟩,⟨true,48886017⟩⟩,
        ⟨⟨false,5175480⟩,⟨false,5193493⟩⟩, ⟨⟨true,557233⟩,⟨true,554758⟩⟩,
        ⟨⟨false,59952⟩,⟨false,60534⟩⟩, ⟨⟨true,6784⟩,⟨true,6414⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5947277890600⟩,⟨false,5948791808663⟩⟩, [
        ⟨⟨false,5923963344215⟩,⟨false,5925492579305⟩⟩,
        ⟨⟨true,496944734161⟩,⟨true,496499386491⟩⟩,
        ⟨⟨false,46463877229⟩,⟨false,46529588074⟩⟩, ⟨⟨true,4591481072⟩,⟨true,4582696611⟩⟩,
        ⟨⟨false,466771924⟩,⟨false,467900998⟩⟩, ⟨⟨true,48751557⟩,⟨true,48609150⟩⟩,
        ⟨⟨false,5145492⟩,⟨false,5163460⟩⟩, ⟨⟨true,553986⟩,⟨true,551469⟩⟩,
        ⟨⟨false,59576⟩,⟨false,60207⟩⟩, ⟨⟨true,6776⟩,⟨true,6358⟩⟩,
        ⟨⟨false,562⟩,⟨false,955⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5947277890600⟩,⟨false,5948791808663⟩⟩,
        ⟨⟨true,499244313443⟩,⟨true,498799087445⟩⟩,
        ⟨⟨false,46698131480⟩,⟨false,46763961116⟩⟩, ⟨⟨true,4615903273⟩,⟨true,4607093169⟩⟩,
        ⟨⟨false,469354600⟩,⟨false,470487774⟩⟩, ⟨⟨true,49029025⟩,⟨true,48886032⟩⟩,
        ⟨⟨false,5175464⟩,⟨false,5193525⟩⟩, ⟨⟨true,557265⟩,⟨true,554742⟩⟩,
        ⟨⟨false,59936⟩,⟨false,60566⟩⟩, ⟨⟨true,6816⟩,⟨true,6398⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6061860176376⟩,⟨false,6063381277922⟩⟩, [
        ⟨⟨false,6038542516562⟩,⟨false,6040078962573⟩⟩,
        ⟨⟨true,496265286879⟩,⟨true,495814050762⟩⟩,
        ⟨⟨false,46470036869⟩,⟨false,46535826966⟩⟩, ⟨⟨true,4591418098⟩,⟨true,4582632433⟩⟩,
        ⟨⟨false,466772595⟩,⟨false,467901731⟩⟩, ⟨⟨true,48751570⟩,⟨true,48609115⟩⟩,
        ⟨⟨false,5145476⟩,⟨false,5163492⟩⟩, ⟨⟨true,554003⟩,⟨true,551438⟩⟩,
        ⟨⟨false,59560⟩,⟨false,60239⟩⟩, ⟨⟨true,6793⟩,⟨true,6327⟩⟩,
        ⟨⟨false,546⟩,⟨false,987⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6061860176376⟩,⟨false,6063381277922⟩⟩,
        ⟨⟨true,498564834235⟩,⟨true,498113720065⟩⟩,
        ⟨⟨false,46704291472⟩,⟨false,46770200359⟩⟩, ⟨⟨true,4615840293⟩,⟨true,4607028986⟩⟩,
        ⟨⟨false,469355271⟩,⟨false,470488508⟩⟩, ⟨⟨true,49029038⟩,⟨true,48885997⟩⟩,
        ⟨⟨false,5175448⟩,⟨false,5193557⟩⟩, ⟨⟨true,557282⟩,⟨true,554711⟩⟩,
        ⟨⟨false,59920⟩,⟨false,60598⟩⟩, ⟨⟨true,6833⟩,⟨true,6367⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6140157207593⟩,⟨false,6141686506100⟩⟩, [
        ⟨⟨false,6116821484139⟩,⟨false,6118366204678⟩⟩,
        ⟨⟨true,494622169509⟩,⟨true,494166859199⟩⟩,
        ⟨⟨false,46506000609⟩,⟨false,46571953019⟩⟩, ⟨⟨true,4590600734⟩,⟨true,4581809394⟩⟩,
        ⟨⟨false,466791785⟩,⟨false,467921127⟩⟩, ⟨⟨true,48751128⟩,⟨true,48608623⟩⟩,
        ⟨⟨false,5145466⟩,⟨false,5163530⟩⟩, ⟨⟨true,554019⟩,⟨true,551406⟩⟩,
        ⟨⟨false,59544⟩,⟨false,60271⟩⟩, ⟨⟨true,6809⟩,⟨true,6295⟩⟩,
        ⟨⟨false,530⟩,⟨false,1019⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6140157207593⟩,⟨false,6141686506100⟩⟩,
        ⟨⟨true,496921306185⟩,⟨true,496466118865⟩⟩,
        ⟨⟨false,46740264860⟩,⟨false,46806336059⟩⟩, ⟨⟨true,4615022696⟩,⟨true,4606205714⟩⟩,
        ⟨⟨false,469374466⟩,⟨false,470507908⟩⟩, ⟨⟨true,49028596⟩,⟨true,48885505⟩⟩,
        ⟨⟨false,5175438⟩,⟨false,5193595⟩⟩, ⟨⟨true,557298⟩,⟨true,554679⟩⟩,
        ⟨⟨false,59904⟩,⟨false,60630⟩⟩, ⟨⟨true,6849⟩,⟨true,6335⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6193217223150⟩,⟨false,6194754321399⟩⟩, [
        ⟨⟨false,6169846306929⟩,⟨false,6171398917633⟩⟩,
        ⟨⟨true,492707073057⟩,⟨true,492248906275⟩⟩,
        ⟨⟨false,46576173480⟩,⟨false,46642321138⟩⟩, ⟨⟨true,4587993149⟩,⟨true,4579191162⟩⟩,
        ⟨⟨false,466889965⟩,⟨false,468019889⟩⟩, ⟨⟨true,48747405⟩,⟨true,48604829⟩⟩,
        ⟨⟨false,5145587⟩,⟨false,5163699⟩⟩, ⟨⟨true,554035⟩,⟨true,551374⟩⟩,
        ⟨⟨false,59528⟩,⟨false,60303⟩⟩, ⟨⟨true,6825⟩,⟨true,6263⟩⟩,
        ⟨⟨false,514⟩,⟨false,1051⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6193217223150⟩,⟨false,6194754321399⟩⟩,
        ⟨⟨true,495004901982⟩,⟨true,494546859847⟩⟩,
        ⟨⟨false,46810486991⟩,⟨false,46876753427⟩⟩, ⟨⟨true,4612413233⟩,⟨true,4603585600⟩⟩,
        ⟨⟨false,469472717⟩,⟨false,470606747⟩⟩, ⟨⟨true,49024872⟩,⟨true,48881709⟩⟩,
        ⟨⟨false,5175559⟩,⟨false,5193764⟩⟩, ⟨⟨true,557314⟩,⟨true,554647⟩⟩,
        ⟨⟨false,59888⟩,⟨false,60662⟩⟩, ⟨⟨true,6865⟩,⟨true,6303⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6228877418170⟩,⟨false,6230421278191⟩⟩, [
        ⟨⟨false,6205459163412⟩,⟨false,6207018619501⟩⟩,
        ⟨⟨true,490879826987⟩,⟨true,490419634554⟩⟩,
        ⟨⟨false,46670605266⟩,⟨false,46736947158⟩⟩, ⟨⟨true,4583077746⟩,⟨true,4574261259⟩⟩,
        ⟨⟨false,467147607⟩,⟨false,468278563⟩⟩, ⟨⟨true,48733831⟩,⟨true,48591143⟩⟩,
        ⟨⟨false,5146284⟩,⟨false,5164448⟩⟩, ⟨⟨true,554020⟩,⟨true,551311⟩⟩,
        ⟨⟨false,59512⟩,⟨false,60335⟩⟩, ⟨⟨true,6841⟩,⟨true,6231⟩⟩,
        ⟨⟨false,498⟩,⟨false,1083⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6228877418170⟩,⟨false,6230421278191⟩⟩,
        ⟨⟨true,493175191922⟩,⟨true,492715126055⟩⟩,
        ⟨⟨false,46905047943⟩,⟨false,46971508621⟩⟩, ⟨⟨true,4607491012⟩,⟨true,4598648874⟩⟩,
        ⟨⟨false,469730722⟩,⟨false,470865786⟩⟩, ⟨⟨true,49011277⟩,⟨true,48868002⟩⟩,
        ⟨⟨false,5176259⟩,⟨false,5194513⟩⟩, ⟨⟨true,557299⟩,⟨true,554584⟩⟩,
        ⟨⟨false,59872⟩,⟨false,60694⟩⟩, ⟨⟨true,6881⟩,⟨true,6271⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6252645510030⟩,⟨false,6254194897214⟩⟩, [
        ⟨⟨false,6229174351392⟩,⟨false,6230739403115⟩⟩,
        ⟨⟨true,489301232400⟩,⟨true,488839591142⟩⟩,
        ⟨⟨false,46776136975⟩,⟨false,46842654609⟩⟩, ⟨⟨true,4575992113⟩,⟨true,4567158769⟩⟩,
        ⟨⟨false,467625382⟩,⟨false,468757839⟩⟩, ⟨⟨true,48701501⟩,⟨true,48558642⟩⟩,
        ⟨⟨false,5148462⟩,⟨false,5166680⟩⟩, ⟨⟨true,553893⟩,⟨true,551136⟩⟩,
        ⟨⟨false,59498⟩,⟨false,60369⟩⟩, ⟨⟨true,6857⟩,⟨true,6199⟩⟩,
        ⟨⟨false,482⟩,⟨false,1115⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6252645510030⟩,⟨false,6254194897214⟩⟩,
        ⟨⟨true,491593045345⟩,⟨true,491131532468⟩⟩,
        ⟨⟨false,47010819172⟩,⟨false,47077455627⟩⟩, ⟨⟨true,4600389160⟩,⟨true,4591530150⟩⟩,
        ⟨⟨false,470209597⟩,⟨false,471346168⟩⟩, ⟨⟨true,48978870⟩,⟨true,48835427⟩⟩,
        ⟨⟨false,5178439⟩,⟨false,5196753⟩⟩, ⟨⟨true,557172⟩,⟨true,554409⟩⟩,
        ⟨⟨false,59858⟩,⟨false,60728⟩⟩, ⟨⟨true,6897⟩,⟨true,6239⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6268356341942⟩,⟨false,6269910061939⟩⟩, [
        ⟨⟨false,6244832386327⟩,⟨false,6246401822382⟩⟩,
        ⟨⟨true,488019086263⟩,⟨true,487556393791⟩⟩,
        ⟨⟨false,46881424706⟩,⟨false,46948092803⟩⟩, ⟨⟨true,4567320994⟩,⟨true,4558470096⟩⟩,
        ⟨⟨false,468341555⟩,⟨false,469475900⟩⟩, ⟨⟨true,48642202⟩,⟨true,48499109⟩⟩,
        ⟨⟨false,5153366⟩,⟨false,5171650⟩⟩, ⟨⟨true,553505⟩,⟨true,550699⟩⟩,
        ⟨⟨false,59508⟩,⟨false,60428⟩⟩, ⟨⟨true,6873⟩,⟨true,6167⟩⟩,
        ⟨⟨false,466⟩,⟨false,1147⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6268356341942⟩,⟨false,6269910061939⟩⟩,
        ⟨⟨true,490306550989⟩,⟨true,489843988574⟩⟩,
        ⟨⟨false,47116466039⟩,⟨false,47183253039⟩⟩, ⟨⟨true,4591688294⟩,⟨true,4582811709⟩⟩,
        ⟨⟨false,470928241⟩,⟨false,472066700⟩⟩, ⟨⟨true,48919364⟩,⟨true,48775689⟩⟩,
        ⟨⟨false,5183359⟩,⟨false,5201741⟩⟩, ⟨⟨true,556783⟩,⟨true,553972⟩⟩,
        ⟨⟨false,59869⟩,⟨false,60787⟩⟩, ⟨⟨true,6913⟩,⟨true,6207⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6278655419005⟩,⟨false,6280212427858⟩⟩, [
        ⟨⟨false,6255082711178⟩,⟨false,6256655472274⟩⟩,
        ⟨⟨true,487022078036⟩,⟨true,486558608980⟩⟩,
        ⟨⟨false,46978598010⟩,⟨false,47045390315⟩⟩, ⟨⟨true,4557830473⟩,⟨true,4548962598⟩⟩,
        ⟨⟨false,469270369⟩,⟨false,470406850⟩⟩, ⟨⟨true,48551134⟩,⟨true,48407746⟩⟩,
        ⟨⟨false,5162294⟩,⟨false,5180654⟩⟩, ⟨⟨true,552649⟩,⟨true,549791⟩⟩,
        ⟨⟨false,59571⟩,⟨false,60539⟩⟩, ⟨⟨true,6889⟩,⟨true,6135⟩⟩,
        ⟨⟨false,450⟩,⟨false,1179⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6278655419005⟩,⟨false,6280212427858⟩⟩,
        ⟨⟨true,489304781230⟩,⟨true,488841443450⟩⟩,
        ⟨⟨false,47214105336⟩,⟨false,47281016682⟩⟩, ⟨⟨true,4582152071⟩,⟨true,4573258475⟩⟩,
        ⟨⟨false,471861550⟩,⟨false,473002145⟩⟩, ⟨⟨true,48827856⟩,⟨true,48683882⟩⟩,
        ⟨⟨false,5192330⟩,⟨false,5210790⟩⟩, ⟨⟨true,555922⟩,⟨true,553057⟩⟩,
        ⟨⟨false,59932⟩,⟨false,60898⟩⟩, ⟨⟨true,6929⟩,⟨true,6175⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6285351052807⟩,⟨false,6286910493488⟩⟩, [
        ⟨⟨false,6261735848181⟩,⟨false,6263311064857⟩⟩,
        ⟨⟨true,486272204347⟩,⟨true,485808164078⟩⟩,
        ⟨⟨false,47063246211⟩,⟨false,47130138281⟩⟩, ⟨⟨true,4548260408⟩,⟨true,4539376971⟩⟩,
        ⟨⟨false,470353998⟩,⟨false,471492750⟩⟩, ⟨⟨true,48428260⟩,⟨true,48284524⟩⟩,
        ⟨⟨false,5176229⟩,⟨false,5194677⟩⟩, ⟨⟨true,551086⟩,⟨true,548171⟩⟩,
        ⟨⟨false,59727⟩,⟨false,60744⟩⟩, ⟨⟨true,6892⟩,⟨true,6090⟩⟩,
        ⟨⟨false,434⟩,⟨false,1211⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6285351052807⟩,⟨false,6286910493488⟩⟩,
        ⟨⟨true,488550102864⟩,⟨true,488086194556⟩⟩,
        ⟨⟨false,47299297579⟩,⟨false,47366308871⟩⟩, ⟨⟨true,4572520306⟩,⟨true,4563611103⟩⟩,
        ⟨⟨false,472952189⟩,⟨false,474095062⟩⟩, ⟨⟨true,48704187⟩,⟨true,48559861⟩⟩,
        ⟨⟨false,5206356⟩,⟨false,5224903⟩⟩, ⟨⟨true,554348⟩,⟨true,551431⟩⟩,
        ⟨⟨false,60090⟩,⟨false,61106⟩⟩, ⟨⟨true,6932⟩,⟨true,6130⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5522350239254⟩,⟨false,5529011947873⟩⟩, [
        ⟨⟨false,5487859320401⟩,⟨false,5494526774749⟩⟩,
        ⟨⟨true,614662874750⟩,⟨true,613442810649⟩⟩,
        ⟨⟨false,68664076350⟩,⟨false,68854508730⟩⟩, ⟨⟨true,7723438407⟩,⟨true,7695974470⟩⟩,
        ⟨⟨false,863713058⟩,⟨false,867491518⟩⟩, ⟨⟨true,97563783⟩,⟨true,97059853⟩⟩,
        ⟨⟨false,10921072⟩,⟨false,10986849⟩⟩, ⟨⟨true,1238841⟩,⟨true,1230361⟩⟩,
        ⟨⟨false,138769⟩,⟨false,139874⟩⟩, ⟨⟨true,15828⟩,⟨true,15654⟩⟩,
        ⟨⟨false,1745⟩,⟨false,1814⟩⟩, ⟨⟨true,229⟩,⟨true,174⟩⟩], [
        ⟨⟨false,5522350239254⟩,⟨false,5529011947873⟩⟩,
        ⟨⟨true,618531124183⟩,⟨true,617308636447⟩⟩,
        ⟨⟨false,69097938387⟩,⟨false,69288991621⟩⟩, ⟨⟨true,7772303596⟩,⟨true,7744730169⟩⟩,
        ⟨⟨false,869199051⟩,⟨false,872994361⟩⟩, ⟨⟨true,98184260⟩,⟨true,97677915⟩⟩,
        ⟨⟨false,10990789⟩,⟨false,11056901⟩⟩, ⟨⟨true,1246759⟩,⟨true,1238233⟩⟩,
        ⟨⟨false,139663⟩,⟨false,140772⟩⟩, ⟨⟨true,15928⟩,⟨true,15755⟩⟩,
        ⟨⟨false,1758⟩,⟨false,1828⟩⟩, ⟨⟨true,231⟩,⟨true,175⟩⟩, ⟨⟨true,5⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9000902924027⟩,⟨false,9011244467241⟩⟩, [
        ⟨⟨false,8949892199414⟩,⟨false,8960246503792⟩⟩,
        ⟨⟨true,952537663873⟩,⟨true,950673725929⟩⟩,
        ⟨⟨false,101572102349⟩,⟨false,101853604058⟩⟩,
        ⟨⟨true,10952100457⟩,⟨true,10912928761⟩⟩, ⟨⟨false,1178738352⟩,⟨false,1183942473⟩⟩,
        ⟨⟨true,128633782⟩,⟨true,127962154⟩⟩, ⟨⟨false,13957516⟩,⟨false,14042580⟩⟩,
        ⟨⟨true,1539888⟩,⟨true,1529200⟩⟩, ⟨⟨false,168214⟩,⟨false,169596⟩⟩,
        ⟨⟨true,18787⟩,⟨true,18538⟩⟩, ⟨⟨false,2004⟩,⟨false,2131⟩⟩, ⟨⟨true,284⟩,⟨true,175⟩⟩], [
        ⟨⟨false,9000902924027⟩,⟨false,9011244467241⟩⟩,
        ⟨⟨true,958021554604⟩,⟨true,956154473043⟩⟩,
        ⟨⟨false,102164109334⟩,⟨false,102446442227⟩⟩,
        ⟨⟨true,11016513509⟩,⟨true,10977197767⟩⟩, ⟨⟨false,1185748699⟩,⟨false,1190974449⟩⟩,
        ⟨⟨true,129404901⟩,⟨true,128730243⟩⟩, ⟨⟨false,14042023⟩,⟨false,14127498⟩⟩,
        ⟨⟨true,1549276⟩,⟨true,1538531⟩⟩, ⟨⟨false,169251⟩,⟨false,170639⟩⟩,
        ⟨⟨true,18901⟩,⟨true,18654⟩⟩, ⟨⟨false,2020⟩,⟨false,2147⟩⟩, ⟨⟨true,286⟩,⟨true,176⟩⟩,
        ⟨⟨true,21⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11172727836397⟩,⟨false,11185044618333⟩⟩, [
        ⟨⟨false,11114226194441⟩,⟨false,11126561159366⟩⟩,
        ⟨⟨true,1132401990098⟩,⟨true,1130204701153⟩⟩,
        ⟨⟨false,116501407100⟩,⟨false,116824962861⟩⟩,
        ⟨⟨true,12201360655⟩,⟨true,12157465120⟩⟩, ⟨⟨false,1282735956⟩,⟨false,1288438602⟩⟩,
        ⟨⟨true,137395341⟩,⟨true,136673065⟩⟩, ⟨⟨false,14688816⟩,⟨false,14778923⟩⟩,
        ⟨⟨true,1601925⟩,⟨true,1590719⟩⟩, ⟨⟨false,173382⟩,⟨false,174854⟩⟩,
        ⟨⟨true,19256⟩,⟨true,18950⟩⟩, ⟨⟨false,2016⟩,⟨false,2193⟩⟩, ⟨⟨true,316⟩,⟨true,159⟩⟩], [
        ⟨⟨false,11172727836397⟩,⟨false,11185044618333⟩⟩,
        ⟨⟨true,1138510501731⟩,⟨true,1136309910372⟩⟩,
        ⟨⟨false,117145596604⟩,⟨false,117470048809⟩⟩,
        ⟨⟨true,12270154492⟩,⟨true,12226105012⟩⟩, ⟨⟨false,1290113263⟩,⟨false,1295838742⟩⟩,
        ⟨⟨true,138197471⟩,⟨true,137472033⟩⟩, ⟨⟨false,14775929⟩,⟨false,14866457⟩⟩,
        ⟨⟨true,1611538⟩,⟨true,1600268⟩⟩, ⟨⟨false,174437⟩,⟨false,175918⟩⟩,
        ⟨⟨true,19371⟩,⟨true,19066⟩⟩, ⟨⟨false,2032⟩,⟨false,2209⟩⟩, ⟨⟨true,318⟩,⟨true,160⟩⟩,
        ⟨⟨true,37⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12516738211278⟩,⟨false,12530078022356⟩⟩, [
        ⟨⟨false,12455077553656⟩,⟨false,12468439007636⟩⟩,
        ⟨⟨true,1224294241355⟩,⟨true,1221927130219⟩⟩,
        ⟨⟨false,122799122431⟩,⟨false,123141341766⟩⟩,
        ⟨⟨true,12637119518⟩,⟨true,12591443749⟩⟩, ⟨⟨false,1312747675⟩,⟨false,1318608432⟩⟩,
        ⟨⟨true,139491411⟩,⟨true,138755646⟩⟩, ⟨⟨false,14833799⟩,⟨false,14925049⟩⟩,
        ⟨⟨true,1612163⟩,⟨true,1600828⟩⟩, ⟨⟨false,174068⟩,⟨false,175595⟩⟩,
        ⟨⟨true,19331⟩,⟨true,18975⟩⟩, ⟨⟨false,2000⟩,⟨false,2225⟩⟩, ⟨⟨true,348⟩,⟨true,143⟩⟩], [
        ⟨⟨false,12516738211278⟩,⟨false,12530078022356⟩⟩,
        ⟨⟨true,1230620453216⟩,⟨true,1228250029962⟩⟩,
        ⟨⟨false,123458366378⟩,⟨false,123801500376⟩⟩,
        ⟨⟨true,12706960540⟩,⟨true,12661128317⟩⟩, ⟨⟨false,1320197714⟩,⟨false,1326081571⟩⟩,
        ⟨⟨true,140298645⟩,⟨true,139559696⟩⟩, ⟨⟨false,14921268⟩,⟨false,15012943⟩⟩,
        ⟨⟨true,1621801⟩,⟨true,1610401⟩⟩, ⟨⟨false,175123⟩,⟨false,176660⟩⟩,
        ⟨⟨true,19446⟩,⟨true,19091⟩⟩, ⟨⟨false,2016⟩,⟨false,2241⟩⟩, ⟨⟨true,350⟩,⟨true,144⟩⟩,
        ⟨⟨true,53⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13341126884947⟩,⟨false,13354971999446⟩⟩, [
        ⟨⟨false,13278264823583⟩,⟨false,13292133484426⟩⟩,
        ⟨⟨true,1268648736179⟩,⟨true,1266196354540⟩⟩,
        ⟨⟨false,125194314706⟩,⟨false,125544380679⟩⟩,
        ⟨⟨true,12768083737⟩,⟨true,12721799695⟩⟩, ⟨⟨false,1319882369⟩,⟨false,1325786659⟩⟩,
        ⟨⟨true,139887018⟩,⟨true,139148247⟩⟩, ⟨⟨false,14855500⟩,⟨false,14946979⟩⟩,
        ⟨⟨true,1613406⟩,⟨true,1602009⟩⟩, ⟨⟨false,174110⟩,⟨false,175688⟩⟩,
        ⟨⟨true,19363⟩,⟨true,18959⟩⟩, ⟨⟨false,1984⟩,⟨false,2257⟩⟩, ⟨⟨true,380⟩,⟨true,127⟩⟩], [
        ⟨⟨false,13341126884947⟩,⟨false,13354971999446⟩⟩,
        ⟨⟨true,1275040321108⟩,⟨true,1272584639597⟩⟩,
        ⟨⟨false,125857137364⟩,⟨false,126208122469⟩⟩,
        ⟨⟨true,12838122231⟩,⟨true,12791681195⟩⟩, ⟨⟨false,1327343302⟩,⟨false,1333270737⟩⟩,
        ⟨⟨true,140694860⟩,⟨true,139952900⟩⟩, ⟨⟨false,14943005⟩,⟨false,15034907⟩⟩,
        ⟨⟨true,1623048⟩,⟨true,1611587⟩⟩, ⟨⟨false,175165⟩,⟨false,176753⟩⟩,
        ⟨⟨true,19478⟩,⟨true,19075⟩⟩, ⟨⟨false,2000⟩,⟨false,2273⟩⟩, ⟨⟨true,382⟩,⟨true,128⟩⟩,
        ⟨⟨true,69⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13842329115027⟩,⟨false,13856407179983⟩⟩, [
        ⟨⟨false,13779079086043⟩,⟨false,13793181595007⟩⟩,
        ⟨⟨true,1288255635272⟩,⟨true,1285760774226⟩⟩,
        ⟨⟨false,125967515671⟩,⟨false,126320629610⟩⟩,
        ⟨⟨true,12799157186⟩,⟨true,12752694553⟩⟩, ⟨⟨false,1321129571⟩,⟨false,1327043479⟩⟩,
        ⟨⟨true,139938357⟩,⟨true,139199061⟩⟩, ⟨⟨false,14857567⟩,⟨false,14949115⟩⟩,
        ⟨⟨true,1613518⟩,⟨true,1602072⟩⟩, ⟨⟨false,174094⟩,⟨false,175720⟩⟩,
        ⟨⟨true,19395⟩,⟨true,18943⟩⟩, ⟨⟨false,1968⟩,⟨false,2289⟩⟩, ⟨⟨true,412⟩,⟨true,111⟩⟩], [
        ⟨⟨false,13842329115027⟩,⟨false,13856407179983⟩⟩,
        ⟨⟨true,1294662715140⟩,⟨true,1292164561174⟩⟩,
        ⟨⟨false,126630964130⟩,⟨false,126984998124⟩⟩,
        ⟨⟨true,12869221274⟩,⟨true,12822601557⟩⟩, ⟨⟨false,1328591551⟩,⟨false,1334528612⟩⟩,
        ⟨⟨true,140746243⟩,⟨true,140003759⟩⟩, ⟨⟨false,14945075⟩,⟨false,15037044⟩⟩,
        ⟨⟨true,1623160⟩,⟨true,1611650⟩⟩, ⟨⟨false,175149⟩,⟨false,176785⟩⟩,
        ⟨⟨true,19510⟩,⟨true,19059⟩⟩, ⟨⟨false,1984⟩,⟨false,2305⟩⟩, ⟨⟨true,414⟩,⟨true,112⟩⟩,
        ⟨⟨true,85⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14144355966343⟩,⟨false,14158529682278⟩⟩, [
        ⟨⟨false,14081013865837⟩,⟨false,14095212362979⟩⟩,
        ⟨⟨true,1295604435436⟩,⟨true,1293088322016⟩⟩,
        ⟨⟨false,126150777307⟩,⟨false,126504917669⟩⟩,
        ⟨⟨true,12803903808⟩,⟨true,12757401500⟩⟩, ⟨⟨false,1321253255⟩,⟨false,1327168605⟩⟩,
        ⟨⟨true,139941739⟩,⟨true,139202357⟩⟩, ⟨⟨false,14857632⟩,⟨false,14949230⟩⟩,
        ⟨⟨true,1613550⟩,⟨true,1602056⟩⟩, ⟨⟨false,174078⟩,⟨false,175752⟩⟩,
        ⟨⟨true,19427⟩,⟨true,18927⟩⟩, ⟨⟨false,1952⟩,⟨false,2321⟩⟩, ⟨⟨true,444⟩,⟨true,95⟩⟩], [
        ⟨⟨false,14144355966343⟩,⟨false,14158529682278⟩⟩,
        ⟨⟨true,1302013878272⟩,⟨true,1299494473590⟩⟩,
        ⟨⟨false,126814287905⟩,⟨false,127169348475⟩⟩,
        ⟨⟨true,12873969567⟩,⟨true,12827310170⟩⟩, ⟨⟨false,1328715280⟩,⟨false,1334653786⟩⟩,
        ⟨⟨true,140749626⟩,⟨true,140007056⟩⟩, ⟨⟨false,14945140⟩,⟨false,15037159⟩⟩,
        ⟨⟨true,1623192⟩,⟨true,1611634⟩⟩, ⟨⟨false,175133⟩,⟨false,176817⟩⟩,
        ⟨⟨true,19542⟩,⟨true,19043⟩⟩, ⟨⟨false,1968⟩,⟨false,2337⟩⟩, ⟨⟨true,446⟩,⟨true,96⟩⟩,
        ⟨⟨true,101⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14324753126358⟩,⟨false,14338957272399⟩⟩, [
        ⟨⟨false,14261401342678⟩,⟨false,14275630339057⟩⟩,
        ⟨⟨true,1297308885726⟩,⟨true,1294781892268⟩⟩,
        ⟨⟨false,126169957704⟩,⟨false,126524330181⟩⟩,
        ⟨⟨true,12804147204⟩,⟨true,12757640560⟩⟩, ⟨⟨false,1321256386⟩,⟨false,1327171849⟩⟩,
        ⟨⟨true,139941812⟩,⟨true,139202379⟩⟩, ⟨⟨false,14857616⟩,⟨false,14949262⟩⟩,
        ⟨⟨true,1613582⟩,⟨true,1602040⟩⟩, ⟨⟨false,174062⟩,⟨false,175784⟩⟩,
        ⟨⟨true,19459⟩,⟨true,18911⟩⟩, ⟨⟨false,1936⟩,⟨false,2353⟩⟩, ⟨⟨true,476⟩,⟨true,79⟩⟩], [
        ⟨⟨false,14324753126358⟩,⟨false,14338957272399⟩⟩,
        ⟨⟨true,1303718449176⟩,⟨true,1301188164458⟩⟩,
        ⟨⟨false,126833469892⟩,⟨false,127188762584⟩⟩,
        ⟨⟨true,12874212986⟩,⟨true,12827549251⟩⟩, ⟨⟨false,1328718411⟩,⟨false,1334657032⟩⟩,
        ⟨⟨true,140749699⟩,⟨true,140007078⟩⟩, ⟨⟨false,14945124⟩,⟨false,15037191⟩⟩,
        ⟨⟨true,1623224⟩,⟨true,1611618⟩⟩, ⟨⟨false,175117⟩,⟨false,176849⟩⟩,
        ⟨⟨true,19574⟩,⟨true,19027⟩⟩, ⟨⟨false,1952⟩,⟨false,2369⟩⟩, ⟨⟨true,478⟩,⟨true,80⟩⟩,
        ⟨⟨true,117⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14431544291752⟩,⟨false,14445765452182⟩⟩, [
        ⟨⟨false,14368189864991⟩,⟨false,14382435903720⟩⟩,
        ⟨⟨true,1296719565549⟩,⟨true,1294186335537⟩⟩,
        ⟨⟨false,126175177286⟩,⟨false,126529626763⟩⟩,
        ⟨⟨true,12804095151⟩,⟨true,12757587377⟩⟩, ⟨⟨false,1321256926⟩,⟨false,1327172447⟩⟩,
        ⟨⟨true,139941825⟩,⟨true,139202344⟩⟩, ⟨⟨false,14857600⟩,⟨false,14949294⟩⟩,
        ⟨⟨true,1613599⟩,⟨true,1602009⟩⟩, ⟨⟨false,174046⟩,⟨false,175816⟩⟩,
        ⟨⟨true,19476⟩,⟨true,18880⟩⟩, ⟨⟨false,1920⟩,⟨false,2385⟩⟩, ⟨⟨true,493⟩,⟨true,48⟩⟩], [
        ⟨⟨false,14431544291752⟩,⟨false,14445765452182⟩⟩,
        ⟨⟨true,1303129102564⟩,⟨true,1300592581543⟩⟩,
        ⟨⟨false,126838689758⟩,⟨false,127194059449⟩⟩,
        ⟨⟨true,12874160930⟩,⟨true,12827496066⟩⟩, ⟨⟨false,1328718951⟩,⟨false,1334657630⟩⟩,
        ⟨⟨true,140749712⟩,⟨true,140007043⟩⟩, ⟨⟨false,14945108⟩,⟨false,15037223⟩⟩,
        ⟨⟨true,1623241⟩,⟨true,1611587⟩⟩, ⟨⟨false,175101⟩,⟨false,176881⟩⟩,
        ⟨⟨true,19591⟩,⟨true,18996⟩⟩, ⟨⟨false,1936⟩,⟨false,2401⟩⟩, ⟨⟨true,495⟩,⟨true,49⟩⟩,
        ⟨⟨true,133⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14494199344880⟩,⟨false,14508440418227⟩⟩, [
        ⟨⟨false,14430831008951⟩,⟨false,14445097032538⟩⟩,
        ⟨⟨true,1295431309660⟩,⟨true,1292893976813⟩⟩,
        ⟨⟨false,126202841244⟩,⟨false,126557448447⟩⟩,
        ⟨⟨true,12803477302⟩,⟨true,12756964299⟩⟩, ⟨⟨false,1321271193⟩,⟨false,1327186909⟩⟩,
        ⟨⟨true,139941509⟩,⟨true,139201975⟩⟩, ⟨⟨false,14857587⟩,⟨false,14949329⟩⟩,
        ⟨⟨true,1613615⟩,⟨true,1601977⟩⟩, ⟨⟨false,174030⟩,⟨false,175848⟩⟩,
        ⟨⟨true,19492⟩,⟨true,18848⟩⟩, ⟨⟨false,1904⟩,⟨false,2417⟩⟩, ⟨⟨true,509⟩,⟨true,16⟩⟩], [
        ⟨⟨false,14494199344880⟩,⟨false,14508440418227⟩⟩,
        ⟨⟨true,1301840535982⟩,⟨true,1299299912968⟩⟩,
        ⟨⟨false,126866360902⟩,⟨false,127221888317⟩⟩,
        ⟨⟨true,12873542909⟩,⟨true,12826872814⟩⟩, ⟨⟨false,1328733224⟩,⟨false,1334672097⟩⟩,
        ⟨⟨true,140749396⟩,⟨true,140006674⟩⟩, ⟨⟨false,14945095⟩,⟨false,15037258⟩⟩,
        ⟨⟨true,1623257⟩,⟨true,1611555⟩⟩, ⟨⟨false,175085⟩,⟨false,176913⟩⟩,
        ⟨⟨true,19607⟩,⟨true,18964⟩⟩, ⟨⟨false,1920⟩,⟨false,2433⟩⟩, ⟨⟨true,511⟩,⟨true,17⟩⟩,
        ⟨⟨true,149⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14530635075233⟩,⟨false,14544893670070⟩⟩, [
        ⟨⟨false,14467243110209⟩,⟨false,14481526727995⟩⟩,
        ⟨⟨true,1294131585150⟩,⟨true,1291591435675⟩⟩,
        ⟨⟨false,126249919066⟩,⟨false,126604709292⟩⟩,
        ⟨⟨true,12801747326⟩,⟨true,12755224790⟩⟩, ⟨⟨false,1321335629⟩,⟨false,1327251845⟩⟩,
        ⟨⟨true,139939100⟩,⟨true,139199497⟩⟩, ⟨⟨false,14857654⟩,⟨false,14949445⟩⟩,
        ⟨⟨true,1613631⟩,⟨true,1601945⟩⟩, ⟨⟨false,174014⟩,⟨false,175880⟩⟩,
        ⟨⟨true,19508⟩,⟨true,18816⟩⟩, ⟨⟨false,1888⟩,⟨false,2449⟩⟩, ⟨⟨true,525⟩,⟨false,16⟩⟩], [
        ⟨⟨false,14530635075233⟩,⟨false,14544893670070⟩⟩,
        ⟨⟨true,1300539943243⟩,⟨true,1297996504712⟩⟩,
        ⟨⟨false,126913471077⟩,⟨false,127269181519⟩⟩,
        ⟨⟨true,12871811711⟩,⟨true,12825132084⟩⟩, ⟨⟨false,1328797707⟩,⟨false,1334737079⟩⟩,
        ⟨⟨true,140746984⟩,⟨true,140004192⟩⟩, ⟨⟨false,14945162⟩,⟨false,15037374⟩⟩,
        ⟨⟨true,1623273⟩,⟨true,1611523⟩⟩, ⟨⟨false,175069⟩,⟨false,176945⟩⟩,
        ⟨⟨true,19623⟩,⟨true,18932⟩⟩, ⟨⟨false,1904⟩,⟨false,2465⟩⟩, ⟨⟨true,527⟩,⟨false,15⟩⟩,
        ⟨⟨true,165⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14551636533658⟩,⟨false,14565908748657⟩⟩, [
        ⟨⟨false,14488217105173⟩,⟨false,14502514399316⟩⟩,
        ⟨⟨true,1293063893200⟩,⟨true,1290521766478⟩⟩,
        ⟨⟨false,126304665987⟩,⟨false,126659630101⟩⟩,
        ⟨⟨true,12798919555⟩,⟨true,12752384444⟩⟩, ⟨⟨false,1321482726⟩,⟨false,1327399813⟩⟩,
        ⟨⟨true,139931417⟩,⟨true,139191716⟩⟩, ⟨⟨false,14858037⟩,⟨false,14949879⟩⟩,
        ⟨⟨true,1613634⟩,⟨true,1601900⟩⟩, ⟨⟨false,173998⟩,⟨false,175912⟩⟩,
        ⟨⟨true,19524⟩,⟨true,18784⟩⟩, ⟨⟨false,1872⟩,⟨false,2481⟩⟩, ⟨⟨true,541⟩,⟨false,48⟩⟩], [
        ⟨⟨false,14551636533658⟩,⟨false,14565908748657⟩⟩,
        ⟨⟨true,1299470832813⟩,⟨true,1296925418004⟩⟩,
        ⟨⟨false,126968291790⟩,⟨false,127324176165⟩⟩,
        ⟨⟨true,12868980073⟩,⟨true,12822287868⟩⟩, ⟨⟨false,1328945007⟩,⟨false,1334885250⟩⟩,
        ⟨⟨true,140739289⟩,⟨true,139996398⟩⟩, ⟨⟨false,14945545⟩,⟨false,15037808⟩⟩,
        ⟨⟨true,1623276⟩,⟨true,1611478⟩⟩, ⟨⟨false,175053⟩,⟨false,176977⟩⟩,
        ⟨⟨true,19639⟩,⟨true,18900⟩⟩, ⟨⟨false,1888⟩,⟨false,2497⟩⟩, ⟨⟨true,543⟩,⟨false,47⟩⟩,
        ⟨⟨true,181⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14563634897513⟩,⟨false,14577916960290⟩⟩, [
        ⟨⟨false,14500189039873⟩,⟨false,14514496218488⟩⟩,
        ⟨⟨true,1292271399586⟩,⟨true,1289727854320⟩⟩,
        ⟨⟨false,126357353311⟩,⟨false,126712467730⟩⟩,
        ⟨⟨true,12795401392⟩,⟨true,12748852493⟩⟩, ⟨⟨false,1321718665⟩,⟨false,1327636950⟩⟩,
        ⟨⟨true,139915548⟩,⟨true,139175704⟩⟩, ⟨⟨false,14859089⟩,⟨false,14950985⟩⟩,
        ⟨⟨true,1613585⟩,⟨true,1601802⟩⟩, ⟨⟨false,173982⟩,⟨false,175944⟩⟩,
        ⟨⟨true,19540⟩,⟨true,18752⟩⟩, ⟨⟨false,1856⟩,⟨false,2513⟩⟩, ⟨⟨true,557⟩,⟨false,80⟩⟩], [
        ⟨⟨false,14563634897513⟩,⟨false,14577916960290⟩⟩,
        ⟨⟨true,1298676574364⟩,⟨true,1296129741646⟩⟩,
        ⟨⟨false,127021097471⟩,⟨false,127377132245⟩⟩,
        ⟨⟨true,12865453939⟩,⟨true,12818747930⟩⟩, ⟨⟨false,1329181481⟩,⟨false,1335122924⟩⟩,
        ⟨⟨true,140723383⟩,⟨true,139980350⟩⟩, ⟨⟨false,14946601⟩,⟨false,15038916⟩⟩,
        ⟨⟨true,1623227⟩,⟨true,1611380⟩⟩, ⟨⟨false,175037⟩,⟨false,177009⟩⟩,
        ⟨⟨true,19655⟩,⟨true,18868⟩⟩, ⟨⟨false,1872⟩,⟨false,2529⟩⟩, ⟨⟨true,559⟩,⟨false,79⟩⟩,
        ⟨⟨true,197⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14570429204985⟩,⟨false,14584718045555⟩⟩, [
        ⟨⟨false,14506960677334⟩,⟨false,14521274654158⟩⟩,
        ⟨⟨true,1291719065679⟩,⟨true,1289174507707⟩⟩,
        ⟨⟨false,126402535205⟩,⟨false,126757772108⟩⟩,
        ⟨⟨true,12791694723⟩,⟨true,12745132334⟩⟩, ⟨⟨false,1322023634⟩,⟨false,1327943331⟩⟩,
        ⟨⟨true,139890402⟩,⟨true,139150378⟩⟩, ⟨⟨false,14861147⟩,⟨false,14953105⟩⟩,
        ⟨⟨true,1613436⟩,⟨true,1601603⟩⟩, ⟨⟨false,173972⟩,⟨false,175982⟩⟩,
        ⟨⟨true,19556⟩,⟨true,18720⟩⟩, ⟨⟨false,1840⟩,⟨false,2545⟩⟩, ⟨⟨true,573⟩,⟨false,112⟩⟩], [
        ⟨⟨false,14570429204985⟩,⟨false,14584718045555⟩⟩,
        ⟨⟨true,1298122380566⟩,⟨true,1295574535195⟩⟩,
        ⟨⟨false,127066432388⟩,⟨false,127422589795⟩⟩,
        ⟨⟨true,12861734642⟩,⟨true,12815015119⟩⟩, ⟨⟨false,1329487496⟩,⟨false,1335430353⟩⟩,
        ⟨⟨true,140698151⟩,⟨true,139954937⟩⟩, ⟨⟨false,14948668⟩,⟨false,15041042⟩⟩,
        ⟨⟨true,1623078⟩,⟨true,1611180⟩⟩, ⟨⟨false,175027⟩,⟨false,177047⟩⟩,
        ⟨⟨true,19671⟩,⟨true,18836⟩⟩, ⟨⟨false,1856⟩,⟨false,2561⟩⟩, ⟨⟨true,575⟩,⟨false,111⟩⟩,
        ⟨⟨true,213⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14574242662916⟩,⟨false,14588535999418⟩⟩, [
        ⟨⟨false,14510756165685⟩,⟨false,14525074647592⟩⟩,
        ⟨⟨true,1291350847906⟩,⟨true,1288805580413⟩⟩,
        ⟨⟨false,126438331772⟩,⟨false,126793664776⟩⟩,
        ⟨⟨true,12788207585⟩,⟨true,12741632952⟩⟩, ⟨⟨false,1322364033⟩,⟨false,1328285231⟩⟩,
        ⟨⟨true,139857123⟩,⟨true,139116884⟩⟩, ⟨⟨false,14864387⟩,⟨false,14956413⟩⟩,
        ⟨⟨true,1613140⟩,⟨true,1601256⟩⟩, ⟨⟨false,173979⟩,⟨false,176038⟩⟩,
        ⟨⟨true,19572⟩,⟨true,18688⟩⟩, ⟨⟨false,1824⟩,⟨false,2577⟩⟩, ⟨⟨true,589⟩,⟨false,144⟩⟩], [
        ⟨⟨false,14574242662916⟩,⟨false,14588535999418⟩⟩,
        ⟨⟨true,1297752412213⟩,⟨true,1295203856863⟩⟩,
        ⟨⟨false,127102399849⟩,⟨false,127458653537⟩⟩,
        ⟨⟨true,12858230787⟩,⟨true,12811498987⟩⟩, ⟨⟨false,1329829536⟩,⟨false,1335773895⟩⟩,
        ⟨⟨true,140664712⟩,⟨true,139921282⟩⟩, ⟨⟨false,14951925⟩,⟨false,15044365⟩⟩,
        ⟨⟨true,1622779⟩,⟨true,1610832⟩⟩, ⟨⟨false,175035⟩,⟨false,177103⟩⟩,
        ⟨⟨true,19687⟩,⟨true,18804⟩⟩, ⟨⟨false,1840⟩,⟨false,2593⟩⟩, ⟨⟨true,591⟩,⟨false,143⟩⟩,
        ⟨⟨true,229⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14576364164279⟩,⟨false,14590660396523⟩⟩, [
        ⟨⟨false,14512864233991⟩,⟨false,14527185613937⟩⟩,
        ⟨⟨true,1291113602495⟩,⟨true,1288567848516⟩⟩,
        ⟨⟨false,126465073288⟩,⟨false,126820479557⟩⟩,
        ⟨⟨true,12785188712⟩,⟨true,12738603596⟩⟩, ⟨⟨false,1322705356⟩,⟨false,1328628024⟩⟩,
        ⟨⟨true,139818492⟩,⟨true,139078015⟩⟩, ⟨⟨false,14868747⟩,⟨false,14960847⟩⟩,
        ⟨⟨true,1612666⟩,⟨true,1600731⟩⟩, ⟨⟨false,174012⟩,⟨false,176119⟩⟩,
        ⟨⟨true,19588⟩,⟨true,18656⟩⟩, ⟨⟨false,1808⟩,⟨false,2609⟩⟩, ⟨⟨true,605⟩,⟨false,176⟩⟩], [
        ⟨⟨false,14576364164279⟩,⟨false,14590660396523⟩⟩,
        ⟨⟨true,1297513650291⟩,⟨true,1294964607656⟩⟩,
        ⟨⟨false,127129312837⟩,⟨false,127485640003⟩⟩,
        ⟨⟨true,12855192491⟩,⟨true,12808450172⟩⟩, ⟨⟨false,1330173060⟩,⟨false,1336118894⟩⟩,
        ⟨⟨true,140625830⟩,⟨true,139882163⟩⟩, ⟨⟨false,14956313⟩,⟨false,15048827⟩⟩,
        ⟨⟨true,1622302⟩,⟨true,1610304⟩⟩, ⟨⟨false,175068⟩,⟨false,177184⟩⟩,
        ⟨⟨true,19703⟩,⟨true,18772⟩⟩, ⟨⟨false,1824⟩,⟨false,2625⟩⟩, ⟨⟨true,607⟩,⟨false,175⟩⟩,
        ⟨⟨true,245⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,402499792311⟩,⟨true,392682724206⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,402499792311⟩,⟨true,392682724206⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z35B1
