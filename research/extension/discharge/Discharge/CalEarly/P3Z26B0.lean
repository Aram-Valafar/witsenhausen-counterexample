import Discharge.CalEarly.P3Z26D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z26B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z26D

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

private def midA : Iv := ⟨⟨false,22440453591904⟩,⟨false,22442492370877⟩⟩
private def halfA : Iv := ⟨⟨false,4007526749206⟩,⟨false,4007590050895⟩⟩
private def midB : Iv := ⟨⟨false,30610017784763⟩,⟨false,30611068825095⟩⟩
private def halfB : Iv := ⟨⟨false,4160986403321⟩,⟨false,4162037443653⟩⟩
private def midDiff : Iv := ⟨⟨true,8169564192861⟩,⟨true,8168576454215⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134400645379⟩,⟨true,4134348319088⟩⟩,
    ⟨⟨false,131937748411⟩,⟨false,131938674772⟩⟩, ⟨⟨false,1168856897⟩,⟨false,1168947779⟩⟩,
    ⟨⟨true,13626936⟩,⟨true,13626806⟩⟩, ⟨⟨true,1037454⟩,⟨true,1037360⟩⟩,
    ⟨⟨false,10981⟩,⟨false,10985⟩⟩, ⟨⟨false,1338⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134346012408⟩,⟨false,4134402987984⟩⟩,
    ⟨⟨false,132394379216⟩,⟨false,132430395614⟩⟩, ⟨⟨false,1466535431⟩,⟨false,1467206621⟩⟩,
    ⟨⟨true,12629540⟩,⟨true,12616826⟩⟩, ⟨⟨true,1327351⟩,⟨true,1326073⟩⟩,
    ⟨⟨false,5828⟩,⟨false,5852⟩⟩, ⟨⟨false,2056⟩,⟨false,2065⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1777312287579⟩,⟨false,1777894273423⟩⟩, [
        ⟨⟨false,1766174180476⟩,⟨false,1766761423254⟩⟩,
        ⟨⟨true,197973902872⟩,⟨true,197817269555⟩⟩,
        ⟨⟨false,22186682491⟩,⟨false,22214667147⟩⟩, ⟨⟨true,2496138191⟩,⟨true,2491799577⟩⟩,
        ⟨⟨false,280233835⟩,⟨false,280859169⟩⟩, ⟨⟨true,31644135⟩,⟨true,31557883⟩⟩,
        ⟨⟨false,3558493⟩,⟨false,3570068⟩⟩, ⟨⟨true,403314⟩,⟨true,401768⟩⟩,
        ⟨⟨false,45407⟩,⟨false,45636⟩⟩, ⟨⟨true,5190⟩,⟨true,5118⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1777312287579⟩,⟨false,1777894273423⟩⟩,
        ⟨⟨true,199224850560⟩,⟨true,199068207009⟩⟩,
        ⟨⟨false,22327367091⟩,⟨false,22355421879⟩⟩, ⟨⟨true,2511997022⟩,⟨true,2507642583⟩⟩,
        ⟨⟨false,282020327⟩,⟨false,282648356⟩⟩, ⟨⟨true,31846258⟩,⟨true,31759595⟩⟩,
        ⟨⟨false,3581299⟩,⟨false,3592927⟩⟩, ⟨⟨true,405901⟩,⟨true,404349⟩⟩,
        ⟨⟨false,45699⟩,⟨false,45925⟩⟩, ⟨⟨true,5224⟩,⟨true,5153⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3076181744390⟩,⟨false,3077139773100⟩⟩, [
        ⟨⟨false,3058868448077⟩,⟨false,3059835577392⟩⟩,
        ⟨⟨true,324101479546⟩,⟨true,323841369722⟩⟩,
        ⟨⟨false,34495242009⟩,⟨false,34539986550⟩⟩, ⟨⟨true,3702783532⟩,⟨true,3696137771⟩⟩,
        ⟨⟨false,398284221⟩,⟨false,399202742⟩⟩, ⟨⟨true,43271533⟩,⟨true,43149723⟩⟩,
        ⟨⟨false,4698706⟩,⟨false,4714487⟩⟩, ⟨⟨true,516158⟩,⟨true,514102⟩⟩,
        ⟨⟨false,56474⟩,⟨false,56799⟩⟩, ⟨⟨true,6317⟩,⟨true,6189⟩⟩,
        ⟨⟨false,641⟩,⟨false,745⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3076181744390⟩,⟨false,3077139773100⟩⟩,
        ⟨⟨true,325956606028⟩,⟨true,325696526796⟩⟩,
        ⟨⟨false,34695153257⟩,⟨false,34739997579⟩⟩, ⟨⟨true,3724464410⟩,⟨true,3717796527⟩⟩,
        ⟨⟨false,400642783⟩,⟨false,401564960⟩⟩, ⟨⟨true,43530153⟩,⟨true,43407800⟩⟩,
        ⟨⟨false,4727076⟩,⟨false,4742923⟩⟩, ⟨⟨true,519299⟩,⟨true,517232⟩⟩,
        ⟨⟨false,56820⟩,⟨false,57142⟩⟩, ⟨⟨true,6355⟩,⟨true,6230⟩⟩,
        ⟨⟨false,645⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4017559081246⟩,⟨false,4018753984013⟩⟩, [
        ⟨⟨false,3997004016633⟩,⟨false,3998210653111⟩⟩,
        ⟨⟨true,401946862904⟩,⟨true,401618706421⟩⟩,
        ⟨⟨false,40959977766⟩,⟨false,41014500974⟩⟩, ⟨⟨true,4242647749⟩,⟨true,4234833723⟩⟩,
        ⟨⟨false,443284344⟩,⟨false,444330840⟩⟩, ⟨⟨true,47053131⟩,⟨true,46917961⟩⟩,
        ⟨⟨false,5014991⟩,⟨false,5032148⟩⟩, ⟨⟨true,542917⟩,⟨true,540698⟩⟩,
        ⟨⟨false,58695⟩,⟨false,59080⟩⟩, ⟨⟨true,6532⟩,⟨true,6353⟩⟩,
        ⟨⟨false,632⟩,⟨false,785⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4017559081246⟩,⟨false,4018753984013⟩⟩,
        ⟨⟨true,404072080890⟩,⟨true,403743996666⟩⟩,
        ⟨⟨false,41182454838⟩,⟨false,41237089594⟩⟩, ⟨⟨true,4266220574⟩,⟨true,4258382125⟩⟩,
        ⟨⟨false,445801520⟩,⟨false,446851981⟩⟩, ⟨⟨true,47325132⟩,⟨true,47189383⟩⟩,
        ⟨⟨false,5044485⟩,⟨false,5061714⟩⟩, ⟨⟨true,546153⟩,⟨true,543922⟩⟩,
        ⟨⟨false,59047⟩,⟨false,59429⟩⟩, ⟨⟨true,6570⟩,⟨true,6394⟩⟩,
        ⟨⟨false,636⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4694200293062⟩,⟨false,4695539849015⟩⟩, [
        ⟨⟨false,4672062718796⟩,⟨false,4673415696863⟩⟩,
        ⟨⟨true,448066964890⟩,⟨true,447694134958⟩⟩,
        ⟨⟨false,44116794057⟩,⟨false,44176836437⟩⟩, ⟨⟨true,4460297390⟩,⟨true,4451929030⟩⟩,
        ⟨⟨false,458268601⟩,⟨false,459365840⟩⟩, ⟨⟨true,48095468⟩,⟨true,47955859⟩⟩,
        ⟨⟨false,5087118⟩,⟨false,5104674⟩⟩, ⟨⟨true,547999⟩,⟨true,545707⟩⟩,
        ⟨⟨false,59022⟩,⟨false,59458⟩⟩, ⟨⟨true,6581⟩,⟨true,6353⟩⟩,
        ⟨⟨false,616⟩,⟨false,817⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4694200293062⟩,⟨false,4695539849015⟩⟩,
        ⟨⟨true,450300985156⟩,⟨true,449928255504⟩⟩,
        ⟨⟨false,44346782818⟩,⟨false,44406941077⟩⟩, ⟨⟨true,4484391273⟩,⟨true,4475997751⟩⟩,
        ⟨⟨false,460821942⟩,⟨false,461923234⟩⟩, ⟨⟨true,48369998⟩,⟨true,48229803⟩⟩,
        ⟨⟨false,5116787⟩,⟨false,5134417⟩⟩, ⟨⟨true,551249⟩,⟨true,548944⟩⟩,
        ⟨⟨false,59374⟩,⟨false,59807⟩⟩, ⟨⟨true,6619⟩,⟨true,6395⟩⟩,
        ⟨⟨false,620⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5176536234188⟩,⟨false,5177960673630⟩⟩, [
        ⟨⟨false,5153702454672⟩,⟨false,5155141316110⟩⟩,
        ⟨⟨true,473879875422⟩,⟨true,473477694888⟩⟩,
        ⟨⟨false,45505691378⟩,⟨false,45568703694⟩⟩, ⟨⟨true,4535807727⟩,⟨true,4527200088⟩⟩,
        ⟨⟨false,462371810⟩,⟨false,463486553⟩⟩, ⟨⟨true,48321628⟩,⟨true,48180778⟩⟩,
        ⟨⟨false,5099499⟩,⟨false,5117169⟩⟩, ⟨⟨true,548715⟩,⟨true,546370⟩⟩,
        ⟨⟨false,59036⟩,⟨false,59520⟩⟩, ⟨⟨true,6613⟩,⟨true,6337⟩⟩,
        ⟨⟨false,600⟩,⟨false,849⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5176536234188⟩,⟨false,5177960673630⟩⟩,
        ⟨⟨true,476151611954⟩,⟨true,475749546210⟩⟩,
        ⟨⟨false,45737736949⟩,⟨false,45800866591⟩⟩, ⟨⟨true,4560014565⟩,⟨true,4551381563⟩⟩,
        ⟨⟨false,464931363⟩,⟨false,466050180⟩⟩, ⟨⟨true,48596503⟩,⟨true,48455069⟩⟩,
        ⟨⟨false,5129186⟩,⟨false,5146931⟩⟩, ⟨⟨true,551966⟩,⟨true,549607⟩⟩,
        ⟨⟨false,59388⟩,⟨false,59869⟩⟩, ⟨⟨true,6651⟩,⟨true,6379⟩⟩,
        ⟨⟨false,604⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5517522804408⟩,⟨false,5518994379711⟩⟩, [
        ⟨⟨false,5494429482066⟩,⟨false,5495916009255⟩⟩,
        ⟨⟨true,487100172789⟩,⟨true,486678631722⟩⟩,
        ⟨⟨false,46023300338⟩,⟨false,46087793636⟩⟩, ⟨⟨true,4556424414⟩,⟨true,4547727989⟩⟩,
        ⟨⟨false,463194667⟩,⟨false,464314263⟩⟩, ⟨⟨true,48355208⟩,⟨true,48214080⟩⟩,
        ⟨⟨false,5100835⟩,⟨false,5118567⟩⟩, ⟨⟨true,548795⟩,⟨true,546401⟩⟩,
        ⟨⟨false,59020⟩,⟨false,59552⟩⟩, ⟨⟨true,6645⟩,⟨true,6321⟩⟩,
        ⟨⟨false,584⟩,⟨false,881⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5517522804408⟩,⟨false,5518994379711⟩⟩,
        ⟨⟨true,489382196831⟩,⟨true,488960776160⟩⟩,
        ⟨⟨false,46255758511⟩,⟨false,46320369553⟩⟩, ⟨⟨true,4580647998⟩,⟨true,4571926171⟩⟩,
        ⟨⟨false,465754902⟩,⟨false,466878576⟩⟩, ⟨⟨true,48630112⟩,⟨true,48488396⟩⟩,
        ⟨⟨false,5130525⟩,⟨false,5148329⟩⟩, ⟨⟨true,552046⟩,⟨true,549638⟩⟩,
        ⟨⟨false,59372⟩,⟨false,59901⟩⟩, ⟨⟨true,6683⟩,⟨true,6363⟩⟩,
        ⟨⟨false,588⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5756590775213⟩,⟨false,5758086384064⟩⟩, [
        ⟨⟨false,5733426808031⟩,⟨false,5734937598980⟩⟩,
        ⟨⟨true,492821750753⟩,⟨true,492387344495⟩⟩,
        ⟨⟨false,46164017717⟩,⟨false,46229148674⟩⟩, ⟨⟨true,4560016171⟩,⟨true,4551294979⟩⟩,
        ⟨⟨false,463287285⟩,⟨false,464407790⟩⟩, ⟨⟨true,48357712⟩,⟨true,48216516⟩⟩,
        ⟨⟨false,5100877⟩,⟨false,5118658⟩⟩, ⟨⟨true,548827⟩,⟨true,546385⟩⟩,
        ⟨⟨false,59004⟩,⟨false,59584⟩⟩, ⟨⟨true,6677⟩,⟨true,6305⟩⟩,
        ⟨⟨false,568⟩,⟨false,913⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5756590775213⟩,⟨false,5758086384064⟩⟩,
        ⟨⟨true,495105564157⟩,⟨true,494671279550⟩⟩,
        ⟨⟨false,46396522387⟩,⟨false,46461771180⟩⟩, ⟨⟨true,4584240990⟩,⟨true,4575494395⟩⟩,
        ⟨⟨false,465847552⟩,⟨false,466972135⟩⟩, ⟨⟨true,48632618⟩,⟨true,48490833⟩⟩,
        ⟨⟨false,5130567⟩,⟨false,5148420⟩⟩, ⟨⟨true,552078⟩,⟨true,549622⟩⟩,
        ⟨⟨false,59356⟩,⟨false,59933⟩⟩, ⟨⟨true,6715⟩,⟨true,6347⟩⟩,
        ⟨⟨false,572⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5922817935515⟩,⟨false,5924323995601⟩⟩, [
        ⟨⟨false,5899645693056⟩,⟨false,5901166989256⟩⟩,
        ⟨⟨true,494319931969⟩,⟨true,493876887258⟩⟩,
        ⟨⟨false,46180423737⟩,⟨false,46245734477⟩⟩, ⟨⟨true,4560219553⟩,⟨true,4551495057⟩⟩,
        ⟨⟨false,463289852⟩,⟨false,464410453⟩⟩, ⟨⟨true,48357775⟩,⟨true,48216530⟩⟩,
        ⟨⟨false,5100861⟩,⟨false,5118690⟩⟩, ⟨⟨true,548859⟩,⟨true,546369⟩⟩,
        ⟨⟨false,58988⟩,⟨false,59616⟩⟩, ⟨⟨true,6709⟩,⟨true,6289⟩⟩,
        ⟨⟨false,552⟩,⟨false,945⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5922817935515⟩,⟨false,5924323995601⟩⟩,
        ⟨⟨true,496603846248⟩,⟨true,496160923171⟩⟩,
        ⟨⟨false,46412929708⟩,⟨false,46478358290⟩⟩, ⟨⟨true,4584444389⟩,⟨true,4575694491⟩⟩,
        ⟨⟨false,465850119⟩,⟨false,466974798⟩⟩, ⟨⟨true,48632681⟩,⟨true,48490847⟩⟩,
        ⟨⟨false,5130551⟩,⟨false,5148452⟩⟩, ⟨⟨true,552110⟩,⟨true,549606⟩⟩,
        ⟨⟨false,59340⟩,⟨false,59965⟩⟩, ⟨⟨true,6747⟩,⟨true,6331⟩⟩,
        ⟨⟨false,556⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6037440720952⟩,⟨false,6038953945832⟩⟩, [
        ⟨⟨false,6014265330412⟩,⟨false,6015793819067⟩⟩,
        ⟨⟨true,493634607153⟩,⟨true,493185676055⟩⟩,
        ⟨⟨false,46186652248⟩,⟨false,46252042659⟩⟩, ⟨⟨true,4560155654⟩,⟨true,4551429940⟩⟩,
        ⟨⟨false,463290538⟩,⟨false,464411197⟩⟩, ⟨⟨true,48357788⟩,⟨true,48216495⟩⟩,
        ⟨⟨false,5100845⟩,⟨false,5118722⟩⟩, ⟨⟨true,548876⟩,⟨true,546338⟩⟩,
        ⟨⟨false,58972⟩,⟨false,59648⟩⟩, ⟨⟨true,6726⟩,⟨true,6258⟩⟩,
        ⟨⟨false,536⟩,⟨false,977⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6037440720952⟩,⟨false,6038953945832⟩⟩,
        ⟨⟨true,495918489037⟩,⟨true,495469679856⟩⟩,
        ⟨⟨false,46419158575⟩,⟨false,46484666827⟩⟩, ⟨⟨true,4584380485⟩,⟨true,4575629371⟩⟩,
        ⟨⟨false,465850805⟩,⟨false,466975542⟩⟩, ⟨⟨true,48632694⟩,⟨true,48490812⟩⟩,
        ⟨⟨false,5130535⟩,⟨false,5148484⟩⟩, ⟨⟨true,552127⟩,⟨true,549575⟩⟩,
        ⟨⟨false,59324⟩,⟨false,59997⟩⟩, ⟨⟨true,6764⟩,⟨true,6300⟩⟩,
        ⟨⟨false,540⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6115824682944⟩,⟨false,6117346098738⟩⟩, [
        ⟨⟨false,6092631131148⟩,⟨false,6094167888494⟩⟩,
        ⟨⟨true,491985973746⟩,⟨true,491532966395⟩⟩,
        ⟨⟨false,46222810739⟩,⟨false,46288363910⟩⟩, ⟨⟨true,4559332309⟩,⟨true,4550600891⟩⟩,
        ⟨⟨false,463309899⟩,⟨false,464430768⟩⟩, ⟨⟨true,48357343⟩,⟨true,48215998⟩⟩,
        ⟨⟨false,5100835⟩,⟨false,5118760⟩⟩, ⟨⟨true,548892⟩,⟨true,546306⟩⟩,
        ⟨⟨false,58956⟩,⟨false,59680⟩⟩, ⟨⟨true,6742⟩,⟨true,6226⟩⟩,
        ⟨⟨false,520⟩,⟨false,1009⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6115824682944⟩,⟨false,6117346098738⟩⟩,
        ⟨⟨true,494269441953⟩,⟨true,493816557559⟩⟩,
        ⟨⟨false,46455326802⟩,⟨false,46520997813⟩⟩, ⟨⟨true,4583556901⟩,⟨true,4574800087⟩⟩,
        ⟨⟨false,465870173⟩,⟨false,466995117⟩⟩, ⟨⟨true,48632249⟩,⟨true,48490315⟩⟩,
        ⟨⟨false,5130525⟩,⟨false,5148522⟩⟩, ⟨⟨true,552143⟩,⟨true,549543⟩⟩,
        ⟨⟨false,59308⟩,⟨false,60029⟩⟩, ⟨⟨true,6780⟩,⟨true,6268⟩⟩,
        ⟨⟨false,524⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6168984059066⟩,⟨false,6170513278516⟩⟩, [
        ⟨⟨false,6145755162321⟩,⟨false,6147299813966⟩⟩,
        ⟨⟨true,490064904882⟩,⟨true,489609037123⟩⟩,
        ⟨⟨false,46293287339⟩,⟨false,46359036259⟩⟩, ⟨⟨true,4556710379⟩,⟨true,4547968273⟩⟩,
        ⟨⟨false,463408732⟩,⟨false,464530187⟩⟩, ⟨⟨true,48353592⟩,⟨true,48212173⟩⟩,
        ⟨⟨false,5100956⟩,⟨false,5118930⟩⟩, ⟨⟨true,548908⟩,⟨true,546274⟩⟩,
        ⟨⟨false,58940⟩,⟨false,59712⟩⟩, ⟨⟨true,6758⟩,⟨true,6194⟩⟩,
        ⟨⟨false,504⟩,⟨false,1041⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6168984059066⟩,⟨false,6170513278516⟩⟩,
        ⟨⟨true,492347058145⟩,⟨true,491891315013⟩⟩,
        ⟨⟨false,46525852987⟩,⟨false,46591719737⟩⟩, ⟨⟨true,4580933075⟩,⟨true,4572165573⟩⟩,
        ⟨⟨false,465969076⟩,⟨false,467094612⟩⟩, ⟨⟨true,48628492⟩,⟨true,48486487⟩⟩,
        ⟨⟨false,5130646⟩,⟨false,5148692⟩⟩, ⟨⟨true,552159⟩,⟨true,549511⟩⟩,
        ⟨⟨false,59292⟩,⟨false,60061⟩⟩, ⟨⟨true,6796⟩,⟨true,6236⟩⟩,
        ⟨⟨false,508⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6204738414142⟩,⟨false,6206274405751⟩⟩, [
        ⟨⟨false,6181461975626⟩,⟨false,6183013483273⟩⟩,
        ⟨⟨true,488231312484⟩,⟨true,487773414513⟩⟩,
        ⟨⟨false,46388124699⟩,⟨false,46454068426⟩⟩, ⟨⟨true,4551769890⟩,⟨true,4543013231⟩⟩,
        ⟨⟨false,463667895⟩,⟨false,464790386⟩⟩, ⟨⟨true,48339925⟩,⟨true,48198395⟩⟩,
        ⟨⟨false,5101659⟩,⟨false,5119686⟩⟩, ⟨⟨true,548893⟩,⟨true,546211⟩⟩,
        ⟨⟨false,58924⟩,⟨false,59744⟩⟩, ⟨⟨true,6774⟩,⟨true,6162⟩⟩,
        ⟨⟨false,488⟩,⟨false,1073⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6204738414142⟩,⟨false,6206274405751⟩⟩,
        ⟨⟨true,490510989187⟩,⟨true,490053217770⟩⟩,
        ⟨⟨false,46620820275⟩,⟨false,46686881841⟩⟩, ⟨⟨true,4575985723⟩,⟨true,4567203662⟩⟩,
        ⟨⟨false,466228605⟩,⟨false,467355175⟩⟩, ⟨⟨true,48614806⟩,⟨true,48472689⟩⟩,
        ⟨⟨false,5131351⟩,⟨false,5149448⟩⟩, ⟨⟨true,552144⟩,⟨true,549448⟩⟩,
        ⟨⟨false,59276⟩,⟨false,60093⟩⟩, ⟨⟨true,6812⟩,⟨true,6204⟩⟩,
        ⟨⟨false,492⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6228587647930⟩,⟨false,6230129180412⟩⟩, [
        ⟨⟨false,6205258061015⟩,⟨false,6206815178219⟩⟩,
        ⟨⟨true,486646372252⟩,⟨true,486187020927⟩⟩,
        ⟨⟨false,46494144223⟩,⟨false,46560264317⟩⟩, ⟨⟨true,4544647279⟩,⟨true,4535873692⟩⟩,
        ⟨⟨false,464148445⟩,⟨false,465272445⟩⟩, ⟨⟨true,48307387⟩,⟨true,48165688⟩⟩,
        ⟨⟨false,5103851⟩,⟨false,5121935⟩⟩, ⟨⟨true,548766⟩,⟨true,546035⟩⟩,
        ⟨⟨false,58910⟩,⟨false,59778⟩⟩, ⟨⟨true,6790⟩,⟨true,6130⟩⟩,
        ⟨⟨false,472⟩,⟨false,1105⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6228587647930⟩,⟨false,6230129180412⟩⟩,
        ⟨⟨true,488922478429⟩,⟨true,488463255477⟩⟩,
        ⟨⟨false,46727080710⟩,⟨false,46793318684⟩⟩, ⟨⟨true,4568846786⟩,⟨true,4560047784⟩⟩,
        ⟨⟨false,466710266⟩,⟨false,467838346⟩⟩, ⟨⟨true,48582193⟩,⟨true,48439905⟩⟩,
        ⟨⟨false,5133548⟩,⟨false,5151701⟩⟩, ⟨⟨true,552017⟩,⟨true,549272⟩⟩,
        ⟨⟨false,59262⟩,⟨false,60127⟩⟩, ⟨⟨true,6828⟩,⟨true,6172⟩⟩,
        ⟨⟨false,476⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6244364353503⟩,⟨false,6245910233434⟩⟩, [
        ⟨⟨false,6220981699435⟩,⟨false,6222543215818⟩⟩,
        ⟨⟨true,485358257810⟩,⟨true,484897851256⟩⟩,
        ⟨⟨false,46599970692⟩,⟨false,46666241890⟩⟩, ⟨⟨true,4535927819⟩,⟨true,4527136593⟩⟩,
        ⟨⟨false,464868937⟩,⟨false,465994834⟩⟩, ⟨⟨true,48247704⟩,⟨true,48105769⟩⟩,
        ⟨⟨false,5108789⟩,⟨false,5126938⟩⟩, ⟨⟨true,548377⟩,⟨true,545595⟩⟩,
        ⟨⟨false,58921⟩,⟨false,59837⟩⟩, ⟨⟨true,6806⟩,⟨true,6098⟩⟩,
        ⟨⟨false,456⟩,⟨false,1137⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6244364353503⟩,⟨false,6245910233434⟩⟩,
        ⟨⟨true,487629991531⟩,⟨true,487169715018⟩⟩,
        ⟨⟨false,46833268481⟩,⟨false,46899657642⟩⟩, ⟨⟨true,4560097382⟩,⟨true,4551280721⟩⟩,
        ⟨⟨false,467433245⟩,⟨false,468563224⟩⟩, ⟨⟨true,48522302⟩,⟨true,48379777⟩⟩,
        ⟨⟨false,5138503⟩,⟨false,5156724⟩⟩, ⟨⟨true,551625⟩,⟨true,548831⟩⟩,
        ⟨⟨false,59273⟩,⟨false,60186⟩⟩, ⟨⟨true,6844⟩,⟨true,6140⟩⟩,
        ⟨⟨false,460⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6254714693533⟩,⟨false,6256263876304⟩⟩, [
        ⟨⟨false,6231283009172⟩,⟨false,6232847864734⟩⟩,
        ⟨⟨true,484355925935⟩,⟨true,483894739230⟩⟩,
        ⟨⟨false,46697698198⟩,⟨false,46764094229⟩⟩, ⟨⟨true,4526379735⟩,⟨true,4517571444⟩⟩,
        ⟨⟨false,465803719⟩,⟨false,466931763⟩⟩, ⟨⟨true,48156018⟩,⟨true,48013786⟩⟩,
        ⟨⟨false,5117778⟩,⟨false,5136004⟩⟩, ⟨⟨true,547511⟩,⟨true,544678⟩⟩,
        ⟨⟨false,58984⟩,⟨false,59948⟩⟩, ⟨⟨true,6822⟩,⟨true,6066⟩⟩,
        ⟨⟨false,440⟩,⟨false,1169⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6254714693533⟩,⟨false,6256263876304⟩⟩,
        ⟨⟨true,486622869235⟩,⟨true,486161813802⟩⟩,
        ⟨⟨false,46931464977⟩,⟨false,46997979102⟩⟩, ⟨⟨true,4550503288⟩,⟨true,4541669527⟩⟩,
        ⟨⟨false,468372551⟩,⟨false,469504680⟩⟩, ⟨⟨true,48430171⟩,⟨true,48287348⟩⟩,
        ⟨⟨false,5147539⟩,⟨false,5165837⟩⟩, ⟨⟨true,550756⟩,⟨true,547912⟩⟩,
        ⟨⟨false,59336⟩,⟨false,60299⟩⟩, ⟨⟨true,6860⟩,⟨true,6108⟩⟩,
        ⟨⟨false,444⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6261448944859⟩,⟨false,6263000571883⟩⟩, [
        ⟨⟨false,6237974493923⟩,⟨false,6239541817614⟩⟩,
        ⟨⟨true,483601510937⟩,⟨true,483139749943⟩⟩,
        ⟨⟨false,46782883658⟩,⟨false,46849380028⟩⟩, ⟨⟨true,4516746158⟩,⟨true,4507922210⟩⟩,
        ⟨⟨false,466894853⟩,⟨false,468025180⟩⟩, ⟨⟨true,48032258⟩,⟨true,47889673⟩⟩,
        ⟨⟨false,5131818⟩,⟨false,5150130⟩⟩, ⟨⟨true,545934⟩,⟨true,543051⟩⟩,
        ⟨⟨false,59143⟩,⟨false,60157⟩⟩, ⟨⟨true,6825⟩,⟨true,6021⟩⟩,
        ⟨⟨false,424⟩,⟨false,1201⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6261448944859⟩,⟨false,6263000571883⟩⟩,
        ⟨⟨true,485863617664⟩,⟨true,485401988637⟩⟩,
        ⟨⟨false,47017198251⟩,⟨false,47083812897⟩⟩, ⟨⟨true,4540807567⟩,⟨true,4531958103⟩⟩,
        ⟨⟨false,469470745⟩,⟨false,470605168⟩⟩, ⟨⟨true,48305607⟩,⟨true,48162432⟩⟩,
        ⟨⟨false,5161669⟩,⟨false,5180058⟩⟩, ⟨⟨true,549169⟩,⟨true,546271⟩⟩,
        ⟨⟨false,59497⟩,⟨false,60508⟩⟩, ⟨⟨true,6863⟩,⟨true,6063⟩⟩,
        ⟨⟨false,428⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5600282416744⟩,⟨false,5607042807740⟩⟩, [
        ⟨⟨false,5564912714450⟩,⟨false,5571679475373⟩⟩,
        ⟨⟨true,626788684855⟩,⟨true,625539264290⟩⟩,
        ⟨⟨false,70410022062⟩,⟨false,70606415817⟩⟩, ⟨⟨true,7964332264⟩,⟨true,7935827474⟩⟩,
        ⟨⟨false,895614438⟩,⟨false,899559939⟩⟩, ⟨⟨true,101737013⟩,⟨true,101207697⟩⟩,
        ⟨⟨false,11451460⟩,⟨false,11520950⟩⟩, ⟨⟨true,1306333⟩,⟨true,1297328⟩⟩,
        ⟨⟨false,147140⟩,⟨false,148322⟩⟩, ⟨⟨true,16875⟩,⟨true,16694⟩⟩,
        ⟨⟨false,1875⟩,⟨false,1943⟩⟩, ⟨⟨true,247⟩,⟨true,189⟩⟩], [
        ⟨⟨false,5600282416744⟩,⟨false,5607042807740⟩⟩,
        ⟨⟨true,630777667876⟩,⟨true,629525772372⟩⟩,
        ⟨⟨false,70859931438⟩,⟨false,71056969588⟩⟩, ⟨⟨true,8015288701⟩,⟨true,7986669294⟩⟩,
        ⟨⟨false,901367151⟩,⟨false,905330412⟩⟩, ⟨⟨true,102391309⟩,⟨true,101859429⟩⟩,
        ⟨⟨false,11525388⟩,⟨false,11595229⟩⟩, ⟨⟨true,1314776⟩,⟨true,1305724⟩⟩,
        ⟨⟨false,148096⟩,⟨false,149283⟩⟩, ⟨⟨true,16984⟩,⟨true,16803⟩⟩,
        ⟨⟨false,1888⟩,⟨false,1957⟩⟩, ⟨⟨true,248⟩,⟨true,190⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9122360276827⟩,⟨false,9132849440023⟩⟩, [
        ⟨⟨false,9070073621008⟩,⟨false,9080576608240⟩⟩,
        ⟨⟨true,970819897719⟩,⟨true,968911548570⟩⟩,
        ⟨⟨false,104107681850⟩,⟨false,104397949260⟩⟩,
        ⟨⟨true,11289328916⟩,⟨true,11248677874⟩⟩, ⟨⟨false,1221871834⟩,⟨false,1227305447⟩⟩,
        ⟨⟨true,134098780⟩,⟨true,133393380⟩⟩, ⟨⟨false,14631946⟩,⟨false,14721804⟩⟩,
        ⟨⟨true,1623463⟩,⟨true,1612117⟩⟩, ⟨⟨false,178333⟩,⟨false,179810⟩⟩,
        ⟨⟨true,20027⟩,⟨true,19768⟩⟩, ⟨⟨false,2159⟩,⟨false,2280⟩⟩, ⟨⟨true,304⟩,⟨true,194⟩⟩], [
        ⟨⟨false,9122360276827⟩,⟨false,9132849440023⟩⟩,
        ⟨⟨true,976472745555⟩,⟨true,974561192157⟩⟩,
        ⟨⟨false,104721382076⟩,⟨false,105012511925⟩⟩,
        ⟨⟨true,11356479812⟩,⟨true,11315677995⟩⟩, ⟨⟨false,1229221279⟩,⟨false,1234677694⟩⟩,
        ⟨⟨true,134911772⟩,⟨true,134203159⟩⟩, ⟨⟨false,14721541⟩,⟨false,14811833⟩⟩,
        ⟨⟨true,1633473⟩,⟨true,1622070⟩⟩, ⟨⟨false,179443⟩,⟨false,180924⟩⟩,
        ⟨⟨true,20150⟩,⟨true,19892⟩⟩, ⟨⟨false,2172⟩,⟨false,2296⟩⟩, ⟨⟨true,305⟩,⟨true,195⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11317703650180⟩,⟨false,11330191220290⟩⟩, [
        ⟨⟨false,11257757018869⟩,⟨false,11270264104733⟩⟩,
        ⟨⟨true,1153679685668⟩,⟨true,1151430365838⟩⟩,
        ⟨⟨false,119373295863⟩,⟨false,119706895895⟩⟩,
        ⟨⟨true,12574160659⟩,⟨true,12528610489⟩⟩, ⟨⟨false,1329445526⟩,⟨false,1335399347⟩⟩,
        ⟨⟨true,143214442⟩,⟨true,142455884⟩⟩, ⟨⟨false,15397160⟩,⟨false,15492333⟩⟩,
        ⟨⟨true,1688754⟩,⟨true,1676859⟩⟩, ⟨⟨false,183802⟩,⟨false,185375⟩⟩,
        ⟨⟨true,20524⟩,⟨true,20210⟩⟩, ⟨⟨false,2173⟩,⟨false,2346⟩⟩, ⟨⟨true,336⟩,⟨true,178⟩⟩], [
        ⟨⟨false,11317703650180⟩,⟨false,11330191220290⟩⟩,
        ⟨⟨true,1159974939875⟩,⟨true,1157722258230⟩⟩,
        ⟨⟨false,120040975177⟩,⟨false,120375505219⟩⟩,
        ⟨⟨true,12645869393⟩,⟨true,12600158100⟩⟩, ⟨⟨false,1337178961⟩,⟨false,1343156856⟩⟩,
        ⟨⟨true,144060077⟩,⟨true,143298156⟩⟩, ⟨⟨false,15489508⟩,⟨false,15585135⟩⟩,
        ⟨⟨true,1699002⟩,⟨true,1687047⟩⟩, ⟨⟨false,184933⟩,⟨false,186510⟩⟩,
        ⟨⟨true,20649⟩,⟨true,20336⟩⟩, ⟨⟨false,2186⟩,⟨false,2362⟩⟩, ⟨⟨true,337⟩,⟨true,179⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12673893356791⟩,⟨false,12687414311327⟩⟩, [
        ⟨⟨false,12610721069382⟩,⟨false,12624265149480⟩⟩,
        ⟨⟨true,1246954343777⟩,⟨true,1244531374364⟩⟩,
        ⟨⟨false,125803610830⟩,⟨false,126156436944⟩⟩,
        ⟨⟨true,13021750151⟩,⟨true,12974354127⟩⟩, ⟨⟨false,1360453437⟩,⟨false,1366572215⟩⟩,
        ⟨⟨true,145393044⟩,⟨true,144620328⟩⟩, ⟨⟨false,15548733⟩,⟨false,15645116⟩⟩,
        ⟨⟨true,1699521⟩,⟨true,1687489⟩⟩, ⟨⟨false,184530⟩,⟨false,186158⟩⟩,
        ⟨⟨true,20603⟩,⟨true,20237⟩⟩, ⟨⟨false,2157⟩,⟨false,2378⟩⟩, ⟨⟨true,368⟩,⟨true,162⟩⟩], [
        ⟨⟨false,12673893356791⟩,⟨false,12687414311327⟩⟩,
        ⟨⟨true,1253473206265⟩,⟨true,1251046867582⟩⟩,
        ⟨⟨false,126486844913⟩,⟨false,126840619879⟩⟩,
        ⟨⟨true,13094547290⟩,⟨true,13046987518⟩⟩, ⟨⟨false,1368262916⟩,⟨false,1374406048⟩⟩,
        ⟨⟨true,146244043⟩,⟨true,145467944⟩⟩, ⟨⟨false,15641456⟩,⟨false,15738295⟩⟩,
        ⟨⟨true,1709794⟩,⟨true,1697705⟩⟩, ⟨⟨false,185662⟩,⟨false,187294⟩⟩,
        ⟨⟨true,20728⟩,⟨true,20363⟩⟩, ⟨⟨false,2170⟩,⟨false,2394⟩⟩, ⟨⟨true,369⟩,⟨true,163⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13504227524138⟩,⟨false,13518258082612⟩⟩, [
        ⟨⟨false,13439830176464⟩,⟨false,13453885839168⟩⟩,
        ⟨⟨true,1291904351423⟩,⟨true,1289394193383⟩⟩,
        ⟨⟨false,128245865348⟩,⟨false,128606773910⟩⟩,
        ⟨⟨true,13156114761⟩,⟨true,13108088098⟩⟩, ⟨⟨false,1367817904⟩,⟨false,1373982098⟩⟩,
        ⟨⟨true,145803922⟩,⟨true,145028053⟩⟩, ⟨⟨false,15571410⟩,⟨false,15668032⟩⟩,
        ⟨⟨true,1700828⟩,⟨true,1688734⟩⟩, ⟨⟨false,184578⟩,⟨false,186254⟩⟩,
        ⟨⟨true,20635⟩,⟨true,20221⟩⟩, ⟨⟨false,2141⟩,⟨false,2410⟩⟩, ⟨⟨true,400⟩,⟨true,146⟩⟩], [
        ⟨⟨false,13504227524138⟩,⟨false,13518258082612⟩⟩,
        ⟨⟨true,1298490282827⟩,⟨true,1295976769063⟩⟩,
        ⟨⟨false,128932793549⟩,⟨false,129294655576⟩⟩,
        ⟨⟨true,13229116987⟩,⟨true,13180926022⟩⟩, ⟨⟨false,1375638766⟩,⟨false,1381827362⟩⟩,
        ⟨⟨true,146655560⟩,⟨true,145876305⟩⟩, ⟨⟨false,15664170⟩,⟨false,15761247⟩⟩,
        ⟨⟨true,1711103⟩,⟨true,1698952⟩⟩, ⟨⟨false,185710⟩,⟨false,187391⟩⟩,
        ⟨⟨true,20760⟩,⟨true,20347⟩⟩, ⟨⟨false,2154⟩,⟨false,2426⟩⟩, ⟨⟨true,401⟩,⟨true,147⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14008075887655⟩,⟨false,14022341020414⟩⟩, [
        ⟨⟨false,13943283385326⟩,⟨false,13957574553422⟩⟩,
        ⟨⟨true,1311744398190⟩,⟨true,1309190794260⟩⟩,
        ⟨⟨false,129033351043⟩,⟨false,129397399505⟩⟩,
        ⟨⟨true,13187970048⟩,⟨true,13139758204⟩⟩, ⟨⟨false,1369104674⟩,⟨false,1375278901⟩⟩,
        ⟨⟨true,145857239⟩,⟨true,145080819⟩⟩, ⟨⟨false,15573572⟩,⟨false,15670266⟩⟩,
        ⟨⟨true,1700945⟩,⟨true,1688799⟩⟩, ⟨⟨false,184562⟩,⟨false,186286⟩⟩,
        ⟨⟨true,20667⟩,⟨true,20205⟩⟩, ⟨⟨false,2125⟩,⟨false,2442⟩⟩, ⟨⟨true,432⟩,⟨true,130⟩⟩], [
        ⟨⟨false,14008075887655⟩,⟨false,14022341020414⟩⟩,
        ⟨⟨true,1318346213800⟩,⟨true,1315789261594⟩⟩,
        ⟨⟨false,129720924934⟩,⟨false,130085927811⟩⟩,
        ⟨⟨true,13260998853⟩,⟨true,13212622617⟩⟩, ⟨⟨false,1376926633⟩,⟨false,1383125270⟩⟩,
        ⟨⟨true,146708920⟩,⟨true,145929116⟩⟩, ⟨⟨false,15666333⟩,⟨false,15763483⟩⟩,
        ⟨⟨true,1711220⟩,⟨true,1699017⟩⟩, ⟨⟨false,185694⟩,⟨false,187423⟩⟩,
        ⟨⟨true,20792⟩,⟨true,20331⟩⟩, ⟨⟨false,2138⟩,⟨false,2458⟩⟩, ⟨⟨true,433⟩,⟨true,131⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14311088895455⟩,⟨false,14325450226201⟩⟩, [
        ⟨⟨false,14246202650496⟩,⟨false,14260590366153⟩⟩,
        ⟨⟨true,1319172178867⟩,⟨true,1316596829255⟩⟩,
        ⟨⟨false,129219925823⟩,⟨false,129585032053⟩⟩,
        ⟨⟨true,13192837648⟩,⟨true,13144584644⟩⟩, ⟨⟨false,1369232400⟩,⟨false,1375408128⟩⟩,
        ⟨⟨true,145860755⟩,⟨true,145084248⟩⟩, ⟨⟨false,15573643⟩,⟨false,15670386⟩⟩,
        ⟨⟨true,1700977⟩,⟨true,1688783⟩⟩, ⟨⟨false,184546⟩,⟨false,186318⟩⟩,
        ⟨⟨true,20699⟩,⟨true,20189⟩⟩, ⟨⟨false,2109⟩,⟨false,2474⟩⟩, ⟨⟨true,464⟩,⟨true,114⟩⟩], [
        ⟨⟨false,14311088895455⟩,⟨false,14325450226201⟩⟩,
        ⟨⟨true,1325776417516⟩,⟨true,1323197721407⟩⟩,
        ⟨⟨false,129907563890⟩,⟨false,130273624682⟩⟩,
        ⟨⟨true,13265868194⟩,⟨true,13217450789⟩⟩, ⟨⟨false,1377054405⟩,⟨false,1383254545⟩⟩,
        ⟨⟨true,146712439⟩,⟨true,145932546⟩⟩, ⟨⟨false,15666404⟩,⟨false,15763603⟩⟩,
        ⟨⟨true,1711252⟩,⟨true,1699001⟩⟩, ⟨⟨false,185678⟩,⟨false,187455⟩⟩,
        ⟨⟨true,20824⟩,⟨true,20315⟩⟩, ⟨⟨false,2122⟩,⟨false,2490⟩⟩, ⟨⟨true,465⟩,⟨true,115⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14491696972170⟩,⟨false,14506088907336⟩⟩, [
        ⟨⟨false,14426800836478⟩,⟨false,14441219228625⟩⟩,
        ⟨⟨true,1320897520864⟩,⟨true,1318311035104⟩⟩,
        ⟨⟨false,129239514667⟩,⟨false,129604860416⟩⟩,
        ⟨⟨true,13193088413⟩,⟨true,13144830899⟩⟩, ⟨⟨false,1369235652⟩,⟨false,1375411498⟩⟩,
        ⟨⟨true,145860829⟩,⟨true,145084273⟩⟩, ⟨⟨false,15573627⟩,⟨false,15670418⟩⟩,
        ⟨⟨true,1701009⟩,⟨true,1688767⟩⟩, ⟨⟨false,184530⟩,⟨false,186350⟩⟩,
        ⟨⟨true,20731⟩,⟨true,20173⟩⟩, ⟨⟨false,2093⟩,⟨false,2506⟩⟩, ⟨⟨true,496⟩,⟨true,98⟩⟩], [
        ⟨⟨false,14491696972170⟩,⟨false,14506088907336⟩⟩,
        ⟨⟨true,1327501883763⟩,⟨true,1324912051522⟩⟩,
        ⟨⟨false,129927154380⟩,⟨false,130293454706⟩⟩,
        ⟨⟨true,13266118982⟩,⟨true,13217697067⟩⟩, ⟨⟨false,1377057657⟩,⟨false,1383257915⟩⟩,
        ⟨⟨true,146712513⟩,⟨true,145932571⟩⟩, ⟨⟨false,15666388⟩,⟨false,15763635⟩⟩,
        ⟨⟨true,1711284⟩,⟨true,1698985⟩⟩, ⟨⟨false,185662⟩,⟨false,187487⟩⟩,
        ⟨⟨true,20856⟩,⟨true,20299⟩⟩, ⟨⟨false,2106⟩,⟨false,2522⟩⟩, ⟨⟨true,497⟩,⟨true,99⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14598380519573⟩,⟨false,14612789532608⟩⟩, [
        ⟨⟨false,14533481748534⟩,⟨false,14547917247087⟩⟩,
        ⟨⟨true,1320311672397⟩,⟨true,1317718815607⟩⟩,
        ⟨⟨false,129244717497⟩,⟨false,129610141660⟩⟩,
        ⟨⟨true,13193036467⟩,⟨true,13144777806⟩⟩, ⟨⟨false,1369236190⟩,⟨false,1375412096⟩⟩,
        ⟨⟨true,145860842⟩,⟨true,145084238⟩⟩, ⟨⟨false,15573611⟩,⟨false,15670450⟩⟩,
        ⟨⟨true,1701026⟩,⟨true,1688736⟩⟩, ⟨⟨false,184514⟩,⟨false,186382⟩⟩,
        ⟨⟨true,20748⟩,⟨true,20142⟩⟩, ⟨⟨false,2077⟩,⟨false,2538⟩⟩, ⟨⟨true,513⟩,⟨true,67⟩⟩], [
        ⟨⟨false,14598380519573⟩,⟨false,14612789532608⟩⟩,
        ⟨⟨true,1326916008913⟩,⟨true,1324319805888⟩⟩,
        ⟨⟨false,129932357495⟩,⟨false,130298736234⟩⟩,
        ⟨⟨true,13266067030⟩,⟨true,13217643971⟩⟩, ⟨⟨false,1377058195⟩,⟨false,1383258513⟩⟩,
        ⟨⟨true,146712526⟩,⟨true,145932536⟩⟩, ⟨⟨false,15666372⟩,⟨false,15763667⟩⟩,
        ⟨⟨true,1711301⟩,⟨true,1698954⟩⟩, ⟨⟨false,185646⟩,⟨false,187519⟩⟩,
        ⟨⟨true,20873⟩,⟨true,20268⟩⟩, ⟨⟨false,2090⟩,⟨false,2554⟩⟩, ⟨⟨true,514⟩,⟨true,68⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14660830994148⟩,⟨false,14675259909385⟩⟩, [
        ⟨⟨false,14595918285364⟩,⟨false,14610373759656⟩⟩,
        ⟨⟨true,1319024414097⟩,⟨true,1316427385486⟩⟩,
        ⟨⟨false,129272435375⟩,⟨false,129638020491⟩⟩,
        ⟨⟨true,13192415608⟩,⟨true,13144151599⟩⟩, ⟨⟨false,1369250571⟩,⟨false,1375426676⟩⟩,
        ⟨⟨true,145860522⟩,⟨true,145083866⟩⟩, ⟨⟨false,15573598⟩,⟨false,15670485⟩⟩,
        ⟨⟨true,1701042⟩,⟨true,1688704⟩⟩, ⟨⟨false,184498⟩,⟨false,186414⟩⟩,
        ⟨⟨true,20764⟩,⟨true,20110⟩⟩, ⟨⟨false,2061⟩,⟨false,2570⟩⟩, ⟨⟨true,529⟩,⟨true,35⟩⟩], [
        ⟨⟨false,14660830994148⟩,⟨false,14675259909385⟩⟩,
        ⟨⟨true,1325628438376⟩,⟨true,1323028064386⟩⟩,
        ⟨⟨false,129960082616⟩,⟨false,130326622301⟩⟩,
        ⟨⟨true,13265446000⟩,⟨true,13217017590⟩⟩, ⟨⟨false,1377072580⟩,⟨false,1383273096⟩⟩,
        ⟨⟨true,146712206⟩,⟨true,145932164⟩⟩, ⟨⟨false,15666359⟩,⟨false,15763702⟩⟩,
        ⟨⟨true,1711317⟩,⟨true,1698922⟩⟩, ⟨⟨false,185630⟩,⟨false,187551⟩⟩,
        ⟨⟨true,20889⟩,⟨true,20236⟩⟩, ⟨⟨false,2074⟩,⟨false,2586⟩⟩, ⟨⟨true,530⟩,⟨true,36⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14697062595360⟩,⟨false,14711508970420⟩⟩, [
        ⟨⟨false,14632126215348⟩,⟨false,14646599223679⟩⟩,
        ⟨⟨true,1317727251477⟩,⟨true,1315127373269⟩⟩,
        ⟨⟨false,129319594266⟩,⟨false,129685365487⟩⟩,
        ⟨⟨true,13190676162⟩,⟨true,13142402422⟩⟩, ⟨⟨false,1369315606⟩,⟨false,1375492224⟩⟩,
        ⟨⟨true,145858079⟩,⟨true,145081356⟩⟩, ⟨⟨false,15573666⟩,⟨false,15670604⟩⟩,
        ⟨⟨true,1701058⟩,⟨true,1688672⟩⟩, ⟨⟨false,184482⟩,⟨false,186446⟩⟩,
        ⟨⟨true,20780⟩,⟨true,20078⟩⟩, ⟨⟨false,2045⟩,⟨false,2602⟩⟩, ⟨⟨true,545⟩,⟨true,3⟩⟩], [
        ⟨⟨false,14697062595360⟩,⟨false,14711508970420⟩⟩,
        ⟨⟨true,1324330402726⟩,⟨true,1321727180280⟩⟩,
        ⟨⟨false,130007274160⟩,⟨false,130373999957⟩⟩,
        ⟨⟨true,13263705318⟩,⟨true,13215267174⟩⟩, ⟨⟨false,1377137662⟩,⟨false,1383338691⟩⟩,
        ⟨⟨true,146709763⟩,⟨true,145929652⟩⟩, ⟨⟨false,15666427⟩,⟨false,15763821⟩⟩,
        ⟨⟨true,1711333⟩,⟨true,1698890⟩⟩, ⟨⟨false,185614⟩,⟨false,187583⟩⟩,
        ⟨⟨true,20905⟩,⟨true,20204⟩⟩, ⟨⟨false,2058⟩,⟨false,2618⟩⟩, ⟨⟨true,546⟩,⟨true,4⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14717895642683⟩,⟨false,14732355553047⟩⟩, [
        ⟨⟨false,14652931792514⟩,⟨false,14667418393424⟩⟩,
        ⟨⟨true,1316663756954⟩,⟨true,1314061888024⟩⟩,
        ⟨⟨false,129374352076⟩,⟨false,129740299398⟩⟩,
        ⟨⟨true,13187836055⟩,⟨true,13139549519⟩⟩, ⟨⟨false,1369463960⟩,⟨false,1375641469⟩⟩,
        ⟨⟨true,145850296⟩,⟨true,145073473⟩⟩, ⟨⟨false,15574055⟩,⟨false,15671046⟩⟩,
        ⟨⟨true,1701060⟩,⟨true,1688626⟩⟩, ⟨⟨false,184466⟩,⟨false,186478⟩⟩,
        ⟨⟨true,20796⟩,⟨true,20046⟩⟩, ⟨⟨false,2029⟩,⟨false,2634⟩⟩, ⟨⟨true,561⟩,⟨false,29⟩⟩], [
        ⟨⟨false,14717895642683⟩,⟨false,14732355553047⟩⟩,
        ⟨⟨true,1323265483470⟩,⟨true,1320660271310⟩⟩,
        ⟨⟨false,130062106399⟩,⟨false,130429008341⟩⟩,
        ⟨⟨true,13260861297⟩,⟨true,13212410347⟩⟩, ⟨⟨false,1377286222⟩,⟨false,1383488145⟩⟩,
        ⟨⟨true,146701971⟩,⟨true,145921759⟩⟩, ⟨⟨false,15666816⟩,⟨false,15764264⟩⟩,
        ⟨⟨true,1711335⟩,⟨true,1698844⟩⟩, ⟨⟨false,185598⟩,⟨false,187615⟩⟩,
        ⟨⟨true,20921⟩,⟨true,20172⟩⟩, ⟨⟨false,2042⟩,⟨false,2650⟩⟩, ⟨⟨true,562⟩,⟨false,28⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14729767852413⟩,⟨false,14744237523111⟩⟩, [
        ⟨⟨false,14664777620010⟩,⟨false,14679274018630⟩⟩,
        ⟨⟨true,1315876166479⟩,⟨true,1313272875431⟩⟩,
        ⟨⟨false,129426943817⟩,⟨false,129793042730⟩⟩,
        ⟨⟨true,13184308799⟩,⟨true,13136008279⟩⟩, ⟨⟨false,1369701552⟩,⟨false,1375880279⟩⟩,
        ⟨⟨true,145834245⟩,⟨true,145057277⟩⟩, ⟨⟨false,15575124⟩,⟨false,15672170⟩⟩,
        ⟨⟨true,1701010⟩,⟨true,1688526⟩⟩, ⟨⟨false,184450⟩,⟨false,186510⟩⟩,
        ⟨⟨true,20812⟩,⟨true,20014⟩⟩, ⟨⟨false,2013⟩,⟨false,2666⟩⟩, ⟨⟨true,577⟩,⟨false,61⟩⟩], [
        ⟨⟨false,14729767852413⟩,⟨false,14744237523111⟩⟩,
        ⟨⟨true,1322476123528⟩,⟨true,1319869489915⟩⟩,
        ⟨⟨false,130114817330⟩,⟨false,130481870958⟩⟩,
        ⟨⟨true,13257325976⟩,⟨true,13208861032⟩⟩, ⟨⟨false,1377524360⟩,⟨false,1383727505⟩⟩,
        ⟨⟨true,146685882⟩,⟨true,145905526⟩⟩, ⟨⟨false,15667888⟩,⟨false,15765391⟩⟩,
        ⟨⟨true,1711285⟩,⟨true,1698744⟩⟩, ⟨⟨false,185582⟩,⟨false,187647⟩⟩,
        ⟨⟨true,20937⟩,⟨true,20140⟩⟩, ⟨⟨false,2026⟩,⟨false,2682⟩⟩, ⟨⟨true,578⟩,⟨false,60⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14736473238750⟩,⟨false,14750949609035⟩⟩, [
        ⟨⟨false,14671460428261⟩,⟨false,14685963547301⟩⟩,
        ⟨⟨true,1315328592441⟩,⟨true,1312724290355⟩⟩,
        ⟨⟨false,129471940776⟩,⟨false,129838162734⟩⟩,
        ⟨⟨true,13180600445⟩,⟨true,13132286291⟩⟩, ⟨⟨false,1370008053⟩,⟨false,1376188215⟩⟩,
        ⟨⟨true,145808859⟩,⟨true,145031706⟩⟩, ⟨⟨false,15577212⟩,⟨false,15674320⟩⟩,
        ⟨⟨true,1700858⟩,⟨true,1688325⟩⟩, ⟨⟨false,184440⟩,⟨false,186548⟩⟩,
        ⟨⟨true,20828⟩,⟨true,19982⟩⟩, ⟨⟨false,1997⟩,⟨false,2698⟩⟩, ⟨⟨true,593⟩,⟨false,93⟩⟩], [
        ⟨⟨false,14736473238750⟩,⟨false,14750949609035⟩⟩,
        ⟨⟨true,1321926688680⟩,⟨true,1319319044107⟩⟩,
        ⟨⟨false,130159968092⟩,⟨false,130527144906⟩⟩,
        ⟨⟨true,13253604870⟩,⟨true,13205126272⟩⟩, ⟨⟨false,1377831923⟩,⟨false,1384036504⟩⟩,
        ⟨⟨true,146660410⟩,⟨true,145879864⟩⟩, ⟨⟨false,15669984⟩,⟨false,15767550⟩⟩,
        ⟨⟨true,1711132⟩,⟨true,1698543⟩⟩, ⟨⟨false,185572⟩,⟨false,187685⟩⟩,
        ⟨⟨true,20953⟩,⟨true,20108⟩⟩, ⟨⟨false,2010⟩,⟨false,2714⟩⟩, ⟨⟨true,594⟩,⟨false,92⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14740226679230⟩,⟨false,14754707481450⟩⟩, [
        ⟨⟨false,14675196016163⟩,⟨false,14689703576538⟩⟩,
        ⟨⟨true,1314964490926⟩,⟨true,1312359483222⟩⟩,
        ⟨⟨false,129507502809⟩,⟨false,129873820951⟩⟩,
        ⟨⟨true,13177119936⟩,⟨true,13128793459⟩⟩, ⟨⟨false,1370349396⟩,⟨false,1376531076⟩⟩,
        ⟨⟨true,145775331⟩,⟨true,144997960⟩⟩, ⟨⟨false,15580493⟩,⟨false,15677669⟩⟩,
        ⟨⟨true,1700556⟩,⟨true,1687973⟩⟩, ⟨⟨false,184448⟩,⟨false,186604⟩⟩,
        ⟨⟨true,20844⟩,⟨true,19950⟩⟩, ⟨⟨false,1981⟩,⟨false,2730⟩⟩, ⟨⟨true,609⟩,⟨false,125⟩⟩], [
        ⟨⟨false,14740226679230⟩,⟨false,14754707481450⟩⟩,
        ⟨⟨true,1321560839845⟩,⟨true,1318952489204⟩⟩,
        ⟨⟨false,130195701498⟩,⟨false,130562974682⟩⟩,
        ⟨⟨true,13250107517⟩,⟨true,13201616564⟩⟩, ⟨⟨false,1378174927⟩,⟨false,1384381029⟩⟩,
        ⟨⟨true,146626721⟩,⟨true,145845951⟩⟩, ⟨⟨false,15673280⟩,⟨false,15770914⟩⟩,
        ⟨⟨true,1710828⟩,⟨true,1698190⟩⟩, ⟨⟨false,185580⟩,⟨false,187741⟩⟩,
        ⟨⟨true,20969⟩,⟨true,20076⟩⟩, ⟨⟨false,1994⟩,⟨false,2746⟩⟩, ⟨⟨true,610⟩,⟨false,124⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14742309005337⟩,⟨false,14756792654118⟩⟩, [
        ⟨⟨false,14677265031505⟩,⟨false,14691775440902⟩⟩,
        ⟨⟨true,1314730531252⟩,⟨true,1312125041487⟩⟩,
        ⟨⟨false,129533999644⟩,⟨false,129900390846⟩⟩,
        ⟨⟨true,13174114419⟩,⟨true,13125777436⟩⟩, ⟨⟨false,1370690828⟩,⟨false,1376873989⟩⟩,
        ⟨⟨true,145736502⟩,⟨true,144958892⟩⟩, ⟨⟨false,15584897⟩,⟨false,15682145⟩⟩,
        ⟨⟨true,1700075⟩,⟨true,1687440⟩⟩, ⟨⟨false,184482⟩,⟨false,186687⟩⟩,
        ⟨⟨true,20860⟩,⟨true,19918⟩⟩, ⟨⟨false,1965⟩,⟨false,2762⟩⟩, ⟨⟨true,625⟩,⟨false,157⟩⟩], [
        ⟨⟨false,14742309005337⟩,⟨false,14756792654118⟩⟩,
        ⟨⟨true,1321325370302⟩,⟨true,1318716536811⟩⟩,
        ⟨⟨false,130222369866⟩,⟨false,130589716324⟩⟩,
        ⟨⟨true,13247082486⟩,⟨true,13198580984⟩⟩, ⟨⟨false,1378518583⟩,⟨false,1384726173⟩⟩,
        ⟨⟨true,146587638⟩,⟨true,145806629⟩⟩, ⟨⟨false,15677713⟩,⟨false,15775419⟩⟩,
        ⟨⟨true,1710343⟩,⟨true,1697654⟩⟩, ⟨⟨false,185615⟩,⟨false,187824⟩⟩,
        ⟨⟨true,20985⟩,⟨true,20044⟩⟩, ⟨⟨false,1978⟩,⟨false,2778⟩⟩, ⟨⟨true,626⟩,⟨false,156⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,589024086309⟩,⟨true,579207018204⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,589024086309⟩,⟨true,579207018204⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z26B0
