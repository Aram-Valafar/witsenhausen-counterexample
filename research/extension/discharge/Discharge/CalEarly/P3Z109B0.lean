import Discharge.CalEarly.P3Z109D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z109B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z109D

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

private def midA : Iv := ⟨⟨false,22778700019768⟩,⟨false,22780740294521⟩⟩
private def halfA : Iv := ⟨⟨false,4018009744773⟩,⟨false,4018073243161⟩⟩
private def midB : Iv := ⟨⟨false,30784382496479⟩,⟨false,30785434383048⟩⟩
private def halfB : Iv := ⟨⟨false,3986620845368⟩,⟨false,3987672731937⟩⟩
private def midDiff : Iv := ⟨⟨true,8005682476713⟩,⟨true,8004694088525⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143134670289⟩,⟨true,4143074865329⟩⟩,
    ⟨⟨false,132090722343⟩,⟨false,132091654979⟩⟩, ⟨⟨false,1183929464⟩,⟨false,1184020446⟩⟩,
    ⟨⟨true,13609079⟩,⟨true,13608939⟩⟩, ⟨⟨true,1051854⟩,⟨true,1051761⟩⟩,
    ⟨⟨false,10859⟩,⟨false,10864⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143078344257⟩,⟨false,4143131227035⟩⟩,
    ⟨⟨false,126424368497⟩,⟨false,126460414900⟩⟩, ⟨⟨false,1356516906⟩,⟨false,1357192955⟩⟩,
    ⟨⟨true,10643520⟩,⟨true,10630379⟩⟩, ⟨⟨true,1127752⟩,⟨true,1126436⟩⟩,
    ⟨⟨false,3499⟩,⟨false,3523⟩⟩, ⟨⟨false,1591⟩,⟨false,1600⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1865433751911⟩,⟨false,1866050120281⟩⟩, [
        ⟨⟨false,1853716171027⟩,⟨false,1854339427377⟩⟩,
        ⟨⟨true,208030314600⟩,⟨true,207852325458⟩⟩,
        ⟨⟨false,23337992323⟩,⟨false,23370351133⟩⟩, ⟨⟨true,2629057886⟩,⟨true,2624001580⟩⟩,
        ⟨⟨false,295427419⟩,⟨false,296159410⟩⟩, ⟨⟨true,33406793⟩,⟨true,33305558⟩⟩,
        ⟨⟨false,3759699⟩,⟨false,3773305⟩⟩, ⟨⟨true,426766⟩,⟨true,424953⟩⟩,
        ⟨⟨false,48081⟩,⟨false,48343⟩⟩, ⟨⟨true,5504⟩,⟨true,5427⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1865433751911⟩,⟨false,1866050120281⟩⟩,
        ⟨⟨true,209347726385⟩,⟨true,209169799195⟩⟩,
        ⟨⟨false,23486323388⟩,⟨false,23518756929⟩⟩, ⟨⟨true,2645798209⟩,⟨true,2640724098⟩⟩,
        ⟨⟨false,297315161⟩,⟨false,298050240⟩⟩, ⟨⟨true,33620647⟩,⟨true,33518933⟩⟩,
        ⟨⟨false,3783848⟩,⟨false,3797523⟩⟩, ⟨⟨true,429512⟩,⟨true,427686⟩⟩,
        ⟨⟨false,48391⟩,⟨false,48653⟩⟩, ⟨⟨true,5538⟩,⟨true,5462⟩⟩,
        ⟨⟨false,598⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3220162873599⟩,⟨false,3221175231949⟩⟩, [
        ⟨⟨false,3201988773465⟩,⟨false,3203012901521⟩⟩,
        ⟨⟨true,339742506662⟩,⟨true,339446826248⟩⟩,
        ⟨⟨false,36205454515⟩,⟨false,36257173013⟩⟩, ⟨⟨true,3892217163⟩,⟨true,3884478470⟩⟩,
        ⟨⟨false,419122880⟩,⟨false,420196922⟩⟩, ⟨⟨true,45608475⟩,⟨true,45465673⟩⟩,
        ⟨⟨false,4957183⟩,⟨false,4975705⟩⟩, ⟨⟨true,545473⟩,⟨true,543062⟩⟩,
        ⟨⟨false,59732⟩,⟨false,60099⟩⟩, ⟨⟨true,6690⟩,⟨true,6559⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3220162873599⟩,⟨false,3221175231949⟩⟩,
        ⟨⟨true,341692310659⟩,⟨true,341396775428⟩⟩,
        ⟨⟨false,36415853306⟩,⟨false,36467677941⟩⟩, ⟨⟨true,3915066283⟩,⟨true,3907302727⟩⟩,
        ⟨⟨false,421611515⟩,⟨false,422689736⟩⟩, ⟨⟨true,45881756⟩,⟨true,45738324⟩⟩,
        ⟨⟨false,4987189⟩,⟨false,5005803⟩⟩, ⟨⟨true,548800⟩,⟨true,546375⟩⟩,
        ⟨⟨false,60100⟩,⟨false,60467⟩⟩, ⟨⟨true,6730⟩,⟨true,6599⟩⟩,
        ⟨⟨false,688⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4195832334796⟩,⟨false,4197092743065⟩⟩, [
        ⟨⟨false,4174289689048⟩,⟨false,4175565134248⟩⟩,
        ⟨⟨true,420527732014⟩,⟨true,420154562613⟩⟩,
        ⟨⟨false,42921890397⟩,⟨false,42984889761⟩⟩, ⟨⟨true,4453918121⟩,⟨true,4444825003⟩⟩,
        ⟨⟨false,465988069⟩,⟨false,467210837⟩⟩, ⟨⟨true,49553154⟩,⟨true,49394815⟩⟩,
        ⟨⟨false,5287368⟩,⟨false,5307488⟩⟩, ⟨⟨true,573457⟩,⟨true,570860⟩⟩,
        ⟨⟨false,62056⟩,⟨false,62485⟩⟩, ⟨⟨true,6916⟩,⟨true,6734⟩⟩,
        ⟨⟨false,676⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4195832334796⟩,⟨false,4197092743065⟩⟩,
        ⟨⟨true,422758508076⟩,⟨true,422385548536⟩⟩,
        ⟨⟨false,43155794167⟩,⟨false,43218912057⟩⟩, ⟨⟨true,4478740471⟩,⟨true,4469619921⟩⟩,
        ⟨⟨false,468642317⟩,⟨false,469869610⟩⟩, ⟨⟨true,49840428⟩,⟨true,49681415⟩⟩,
        ⟨⟨false,5318553⟩,⟨false,5338769⟩⟩, ⟨⟨true,576886⟩,⟨true,574272⟩⟩,
        ⟨⟨false,62432⟩,⟨false,62863⟩⟩, ⟨⟨true,6956⟩,⟨true,6774⟩⟩,
        ⟨⟨false,681⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4892668311429⟩,⟨false,4894079387129⟩⟩, [
        ⟨⟨false,4869491425288⟩,⟨false,4870919595157⟩⟩,
        ⟨⟨true,468089892014⟩,⟨true,467665786781⟩⟩,
        ⟨⟨false,46181248715⟩,⟨false,46250603368⟩⟩, ⟨⟨true,4678991897⟩,⟨true,4669258382⟩⟩,
        ⟨⟨false,481498520⟩,⟨false,482779993⟩⟩, ⟨⟨true,50633990⟩,⟨true,50470526⟩⟩,
        ⟨⟨false,5362217⟩,⟨false,5382795⟩⟩, ⟨⟨true,578740⟩,⟨true,576066⟩⟩,
        ⟨⟨false,62399⟩,⟨false,62879⟩⟩, ⟨⟨true,6965⟩,⟨true,6735⟩⟩,
        ⟨⟨false,660⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4892668311429⟩,⟨false,4894079387129⟩⟩,
        ⟨⟨true,470433159968⟩,⟨true,470009304001⟩⟩,
        ⟨⟨false,46422929500⟩,⟨false,46492407214⟩⟩, ⟨⟨true,4704354456⟩,⟨true,4694592675⟩⟩,
        ⟨⟨false,484190305⟩,⟨false,485476397⟩⟩, ⟨⟨true,50923896⟩,⟨true,50759746⟩⟩,
        ⟨⟨false,5393584⟩,⟨false,5414261⟩⟩, ⟨⟨true,582183⟩,⟨true,579492⟩⟩,
        ⟨⟨false,62776⟩,⟨false,63258⟩⟩, ⟨⟨true,7005⟩,⟨true,6775⟩⟩,
        ⟨⟨false,665⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5386223844307⟩,⟨false,5387722893569⟩⟩, [
        ⟨⟨false,5362332419582⟩,⟨false,5363849764050⟩⟩,
        ⟨⟨true,494542975953⟩,⟨true,494085374183⟩⟩,
        ⟨⟨false,47606361114⟩,⟨false,47679126703⟩⟩, ⟨⟨true,4756606298⟩,⟨true,4746597583⟩⟩,
        ⟨⟨false,485720191⟩,⟨false,487021800⟩⟩, ⟨⟨true,50867140⟩,⟨true,50702250⟩⟩,
        ⟨⟨false,5374990⟩,⟨false,5395694⟩⟩, ⟨⟨true,579477⟩,⟨true,576751⟩⟩,
        ⟨⟨false,62414⟩,⟨false,62942⟩⟩, ⟨⟨true,6997⟩,⟨true,6719⟩⟩,
        ⟨⟨false,644⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5386223844307⟩,⟨false,5387722893569⟩⟩,
        ⟨⟨true,496925001581⟩,⟨true,496467668579⟩⟩,
        ⟨⟨false,47850158615⟩,⟨false,47923048772⟩⟩, ⟨⟨true,4782085280⟩,⟨true,4772048068⟩⟩,
        ⟨⟨false,488418390⟩,⟨false,489724632⟩⟩, ⟨⟨true,51157403⟩,⟨true,50991825⟩⟩,
        ⟨⟨false,5406375⟩,⟨false,5427179⟩⟩, ⟨⟨true,582923⟩,⟨true,580177⟩⟩,
        ⟨⟨false,62791⟩,⟨false,63322⟩⟩, ⟨⟨true,7037⟩,⟨true,6759⟩⟩,
        ⟨⟨false,649⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5732896104255⟩,⟨false,5734443798506⟩⟩, [
        ⟨⟨false,5708739916202⟩,⟨false,5710306535332⟩⟩,
        ⟨⟨true,508006583267⟩,⟨true,507526882707⟩⟩,
        ⟨⟨false,48134199802⟩,⟨false,48208659820⟩⟩, ⟨⟨true,4777672727⟩,⟨true,4767562496⟩⟩,
        ⟨⟨false,486561811⟩,⟨false,487868955⟩⟩, ⟨⟨true,50901563⟩,⟨true,50736357⟩⟩,
        ⟨⟨false,5376364⟩,⟨false,5397128⟩⟩, ⟨⟨true,579560⟩,⟨true,576784⟩⟩,
        ⟨⟨false,62398⟩,⟨false,62974⟩⟩, ⟨⟨true,7029⟩,⟨true,6703⟩⟩,
        ⟨⟨false,628⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5732896104255⟩,⟨false,5734443798506⟩⟩,
        ⟨⟨true,510399117272⟩,⟨true,509919692924⟩⟩,
        ⟨⟨false,48378419454⟩,⟨false,48453004472⟩⟩, ⟨⟨true,4803168872⟩,⟨true,4793030099⟩⟩,
        ⟨⟨false,489260709⟩,⟨false,490572492⟩⟩, ⟨⟨true,51191854⟩,⟨true,51025963⟩⟩,
        ⟨⟨false,5407751⟩,⟨false,5428614⟩⟩, ⟨⟨true,583006⟩,⟨true,580211⟩⟩,
        ⟨⟨false,62775⟩,⟨false,63354⟩⟩, ⟨⟨true,7069⟩,⟨true,6743⟩⟩,
        ⟨⟨false,633⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5974375324183⟩,⟨false,5975947756126⟩⟩, [
        ⟨⟨false,5950147482930⟩,⟨false,5951739111579⟩⟩,
        ⟨⟨true,513798062084⟩,⟨true,513303694201⟩⟩,
        ⟨⟨false,48276848098⟩,⟨false,48352033337⟩⟩, ⟨⟨true,4781322944⟩,⟨true,4771184643⟩⟩,
        ⟨⟨false,486656018⟩,⟨false,487964187⟩⟩, ⟨⟨true,50904118⟩,⟨true,50738839⟩⟩,
        ⟨⟨false,5376407⟩,⟨false,5397220⟩⟩, ⟨⟨true,579592⟩,⟨true,576768⟩⟩,
        ⟨⟨false,62382⟩,⟨false,63006⟩⟩, ⟨⟨true,7061⟩,⟨true,6687⟩⟩,
        ⟨⟨false,612⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5974375324183⟩,⟨false,5975947756126⟩⟩,
        ⟨⟨true,516192413613⟩,⟨true,515698323686⟩⟩,
        ⟨⟨false,48521115068⟩,⟨false,48596425403⟩⟩, ⟨⟨true,4806820351⟩,⟨true,4796653501⟩⟩,
        ⟨⟨false,489354948⟩,⟨false,490667755⟩⟩, ⟨⟨true,51194411⟩,⟨true,51028447⟩⟩,
        ⟨⟨false,5407794⟩,⟨false,5428706⟩⟩, ⟨⟨true,583038⟩,⟨true,580195⟩⟩,
        ⟨⟨false,62759⟩,⟨false,63386⟩⟩, ⟨⟨true,7101⟩,⟨true,6727⟩⟩,
        ⟨⟨false,617⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6141183772283⟩,⟨false,6142766982038⟩⟩, [
        ⟨⟨false,6116947572500⟩,⟨false,6118550043494⟩⟩,
        ⟨⟨true,515307169778⟩,⟨true,514802983722⟩⟩,
        ⟨⟨false,48293399122⟩,⟨false,48368786087⟩⟩, ⟨⟨true,4781528878⟩,⟨true,4771386899⟩⟩,
        ⟨⟨false,486658619⟩,⟨false,487966888⟩⟩, ⟨⟨true,50904181⟩,⟨true,50738854⟩⟩,
        ⟨⟨false,5376391⟩,⟨false,5397252⟩⟩, ⟨⟨true,579624⟩,⟨true,576752⟩⟩,
        ⟨⟨false,62366⟩,⟨false,63038⟩⟩, ⟨⟨true,7093⟩,⟨true,6671⟩⟩,
        ⟨⟨false,596⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6141183772283⟩,⟨false,6142766982038⟩⟩,
        ⟨⟨true,517701623332⟩,⟨true,517197715277⟩⟩,
        ⟨⟨false,48537667415⟩,⟨false,48613179481⟩⟩, ⟨⟨true,4807026303⟩,⟨true,4796855774⟩⟩,
        ⟨⟨false,489357549⟩,⟨false,490670456⟩⟩, ⟨⟨true,51194474⟩,⟨true,51028462⟩⟩,
        ⟨⟨false,5407778⟩,⟨false,5428738⟩⟩, ⟨⟨true,583070⟩,⟨true,580179⟩⟩,
        ⟨⟨false,62743⟩,⟨false,63418⟩⟩, ⟨⟨true,7133⟩,⟨true,6711⟩⟩,
        ⟨⟨false,601⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6255452081415⟩,⟨false,6257042631428⟩⟩, [
        ⟨⟨false,6231212747849⟩,⟨false,6232822591372⟩⟩,
        ⟨⟨true,514625885710⟩,⟨true,514115046945⟩⟩,
        ⟨⟨false,48299589893⟩,⟨false,48375065590⟩⟩, ⟨⟨true,4781465383⟩,⟨true,4771322068⟩⟩,
        ⟨⟨false,486659299⟩,⟨false,487967628⟩⟩, ⟨⟨true,50904194⟩,⟨true,50738819⟩⟩,
        ⟨⟨false,5376375⟩,⟨false,5397284⟩⟩, ⟨⟨true,579641⟩,⟨true,576721⟩⟩,
        ⟨⟨false,62350⟩,⟨false,63070⟩⟩, ⟨⟨true,7110⟩,⟨true,6640⟩⟩,
        ⟨⟨false,580⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6255452081415⟩,⟨false,6257042631428⟩⟩,
        ⟨⟨true,517020307032⟩,⟨true,516509746569⟩⟩,
        ⟨⟨false,48543858539⟩,⟨false,48619459342⟩⟩, ⟨⟨true,4806962806⟩,⟨true,4796790939⟩⟩,
        ⟨⟨false,489358229⟩,⟨false,490671196⟩⟩, ⟨⟨true,51194487⟩,⟨true,51028427⟩⟩,
        ⟨⟨false,5407762⟩,⟨false,5428770⟩⟩, ⟨⟨true,583087⟩,⟨true,580148⟩⟩,
        ⟨⟨false,62727⟩,⟨false,63450⟩⟩, ⟨⟨true,7150⟩,⟨true,6680⟩⟩,
        ⟨⟨false,585⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6333077135564⟩,⟨false,6334675952377⟩⟩, [
        ⟨⟨false,6308819801599⟩,⟨false,6310438000162⟩⟩,
        ⟨⟨true,512993111553⟩,⟨true,512477704290⟩⟩,
        ⟨⟨false,48335405886⟩,⟨false,48411065071⟩⟩, ⟨⟨true,4780649643⟩,⟨true,4770499946⟩⟩,
        ⟨⟨false,486678489⟩,⟨false,487987046⟩⟩, ⟨⟨true,50903752⟩,⟨true,50738326⟩⟩,
        ⟨⟨false,5376365⟩,⟨false,5397322⟩⟩, ⟨⟨true,579657⟩,⟨true,576689⟩⟩,
        ⟨⟨false,62334⟩,⟨false,63102⟩⟩, ⟨⟨true,7126⟩,⟨true,6608⟩⟩,
        ⟨⟨false,564⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6333077135564⟩,⟨false,6334675952377⟩⟩,
        ⟨⟨true,515387122778⟩,⟨true,514871994968⟩⟩,
        ⟨⟨false,48579684186⟩,⟨false,48655468474⟩⟩, ⟨⟨true,4806146832⟩,⟨true,4795968583⟩⟩,
        ⟨⟨false,489377425⟩,⟨false,490690619⟩⟩, ⟨⟨true,51194045⟩,⟨true,51027934⟩⟩,
        ⟨⟨false,5407752⟩,⟨false,5428808⟩⟩, ⟨⟨true,583103⟩,⟨true,580116⟩⟩,
        ⟨⟨false,62711⟩,⟨false,63482⟩⟩, ⟨⟨true,7166⟩,⟨true,6648⟩⟩,
        ⟨⟨false,569⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6385371582761⟩,⟨false,6386978195026⟩⟩, [
        ⟨⟨false,6361079426397⟩,⟨false,6362705522569⟩⟩,
        ⟨⟨true,511102238836⟩,⟨true,510583659910⟩⟩,
        ⟨⟨false,48404814764⟩,⟨false,48480692598⟩⟩, ⟨⟨true,4778065883⟩,⟨true,4767904243⟩⟩,
        ⟨⟨false,486775947⟩,⟨false,488085144⟩⟩, ⟨⟨true,50900050⟩,⟨true,50734549⟩⟩,
        ⟨⟨false,5376486⟩,⟨false,5397491⟩⟩, ⟨⟨true,579673⟩,⟨true,576657⟩⟩,
        ⟨⟨false,62318⟩,⟨false,63134⟩⟩, ⟨⟨true,7142⟩,⟨true,6576⟩⟩,
        ⟨⟨false,548⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6385371582761⟩,⟨false,6386978195026⟩⟩,
        ⟨⟨true,513494953799⟩,⟨true,512976656191⟩⟩,
        ⟨⟨false,48649141972⟩,⟨false,48725144909⟩⟩, ⟨⟨true,4803561203⟩,⟨true,4793371009⟩⟩,
        ⟨⟨false,489474954⟩,⟨false,490788790⟩⟩, ⟨⟨true,51190341⟩,⟨true,51024154⟩⟩,
        ⟨⟨false,5407873⟩,⟨false,5428977⟩⟩, ⟨⟨true,583119⟩,⟨true,580084⟩⟩,
        ⟨⟨false,62695⟩,⟨false,63514⟩⟩, ⟨⟨true,7182⟩,⟨true,6616⟩⟩,
        ⟨⟨false,553⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6420308676980⟩,⟨false,6421921995518⟩⟩, [
        ⟨⟨false,6395969980442⟩,⟨false,6397602877097⟩⟩,
        ⟨⟨true,509309160030⟩,⟨true,508788358227⟩⟩,
        ⟨⟨false,48497629658⟩,⟨false,48573722644⟩⟩, ⟨⟨true,4773226910⟩,⟨true,4763049115⟩⟩,
        ⟨⟨false,487029988⟩,⟨false,488340334⟩⟩, ⟨⟨true,50886642⟩,⟨true,50721024⟩⟩,
        ⟨⟨false,5377178⟩,⟨false,5398234⟩⟩, ⟨⟨true,579658⟩,⟨true,576594⟩⟩,
        ⟨⟨false,62302⟩,⟨false,63166⟩⟩, ⟨⟨true,7158⟩,⟨true,6544⟩⟩,
        ⟨⟨false,532⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6420308676980⟩,⟨false,6421921995518⟩⟩,
        ⟨⟨true,511699448688⟩,⟨true,511178930395⟩⟩,
        ⟨⟨false,48742084264⟩,⟨false,48818302351⟩⟩, ⟨⟨true,4798715494⟩,⟨true,4788509139⟩⟩,
        ⟨⟨false,489729353⟩,⟨false,491044336⟩⟩, ⟨⟨true,51176916⟩,⟨true,51010610⟩⟩,
        ⟨⟨false,5408566⟩,⟨false,5429722⟩⟩, ⟨⟨true,583104⟩,⟨true,580021⟩⟩,
        ⟨⟨false,62679⟩,⟨false,63546⟩⟩, ⟨⟨true,7198⟩,⟨true,6584⟩⟩,
        ⟨⟨false,537⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6443455720554⟩,⟨false,6445074482119⟩⟩, [
        ⟨⟨false,6419065335667⟩,⟨false,6420703752518⟩⟩,
        ⟨⟨true,507769485072⟩,⟨true,507247114090⟩⟩,
        ⟨⟨false,48600715611⟩,⟨false,48677001116⟩⟩, ⟨⟨true,4766295017⟩,⟨true,4756098631⟩⟩,
        ⟨⟨false,487498102⟩,⟨false,488810108⟩⟩, ⟨⟨true,50854918⟩,⟨true,50689119⟩⟩,
        ⟨⟨false,5379318⟩,⟨false,5400431⟩⟩, ⟨⟨true,579535⟩,⟨true,576423⟩⟩,
        ⟨⟨false,62288⟩,⟨false,63200⟩⟩, ⟨⟨true,7174⟩,⟨true,6512⟩⟩,
        ⟨⟨false,516⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6443455720554⟩,⟨false,6445074482119⟩⟩,
        ⟨⟨true,510156298099⟩,⟨true,509634212747⟩⟩,
        ⟨⟨false,48845404942⟩,⟨false,48921815586⟩⟩, ⟨⟨true,4791767684⟩,⟨true,4781542720⟩⟩,
        ⟨⟨false,490198550⟩,⟨false,491515197⟩⟩, ⟨⟨true,51145119⟩,⟨true,50978627⟩⟩,
        ⟨⟨false,5410708⟩,⟨false,5431924⟩⟩, ⟨⟨true,582981⟩,⟨true,579849⟩⟩,
        ⟨⟨false,62665⟩,⟨false,63580⟩⟩, ⟨⟨true,7214⟩,⟨true,6552⟩⟩,
        ⟨⟨false,521⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6458664060789⟩,⟨false,6460287060310⟩⟩, [
        ⟨⟨false,6434222409225⟩,⟨false,6435865122331⟩⟩,
        ⟨⟨true,506526535524⟩,⟨true,506003040595⟩⟩,
        ⟨⟨false,48702934410⟩,⟨false,48779382863⟩⟩, ⟨⟨true,4757864303⟩,⟨true,4747648777⟩⟩,
        ⟨⟨false,488195439⟩,⟨false,489509510⟩⟩, ⟨⟨true,50797092⟩,⟨true,50631044⟩⟩,
        ⟨⟨false,5384106⟩,⟨false,5405287⟩⟩, ⟨⟨true,579158⟩,⟨true,575996⟩⟩,
        ⟨⟨false,62298⟩,⟨false,63258⟩⟩, ⟨⟨true,7190⟩,⟨true,6480⟩⟩,
        ⟨⟨false,500⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6458664060789⟩,⟨false,6460287060310⟩⟩,
        ⟨⟨true,508909120169⟩,⟨true,508385912850⟩⟩,
        ⟨⟨false,48947973492⟩,⟨false,49024547158⟩⟩, ⟨⟨true,4783307957⟩,⟨true,4773063829⟩⟩,
        ⟨⟨false,490898302⟩,⟨false,492217016⟩⟩, ⟨⟨true,51087095⟩,⟨true,50920349⟩⟩,
        ⟨⟨false,5415515⟩,⟨false,5436799⟩⟩, ⟨⟨true,582603⟩,⟨true,579420⟩⟩,
        ⟨⟨false,62675⟩,⟨false,63638⟩⟩, ⟨⟨true,7230⟩,⟨true,6520⟩⟩,
        ⟨⟨false,505⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6468573421834⟩,⟨false,6470199616959⟩⟩, [
        ⟨⟨false,6444084721420⟩,⟨false,6445730671411⟩⟩,
        ⟨⟨true,505565884968⟩,⟨true,505041572462⟩⟩,
        ⟨⟨false,48796699025⟩,⟨false,48873280399⟩⟩, ⟨⟨true,4748693516⟩,⟨true,4738459673⟩⟩,
        ⟨⟨false,489094251⟩,⟨false,490410639⟩⟩, ⟨⟨true,50708840⟩,⟨true,50542473⟩⟩,
        ⟨⟨false,5392770⟩,⟨false,5414028⟩⟩, ⟨⟨true,578326⟩,⟨true,575113⟩⟩,
        ⟨⟨false,62359⟩,⟨false,63367⟩⟩, ⟨⟨true,7206⟩,⟨true,6448⟩⟩,
        ⟨⟨false,484⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6468573421834⟩,⟨false,6470199616959⟩⟩,
        ⟨⟨true,507943867826⟩,⟨true,507419844422⟩⟩,
        ⟨⟨false,49042189119⟩,⟨false,49118895837⟩⟩, ⟨⟨true,4774092878⟩,⟨true,4763830392⟩⟩,
        ⟨⟨false,491801476⟩,⟨false,493122509⟩⟩, ⟨⟨true,50998414⟩,⟨true,50831347⟩⟩,
        ⟨⟨false,5424221⟩,⟨false,5445584⟩⟩, ⟨⟨true,581768⟩,⟨true,578531⟩⟩,
        ⟨⟨false,62736⟩,⟨false,63747⟩⟩, ⟨⟨true,7246⟩,⟨true,6488⟩⟩,
        ⟨⟨false,489⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6474976473778⟩,⟨false,6476605016392⟩⟩, [
        ⟨⟨false,6450447013081⟩,⟨false,6452095338058⟩⟩,
        ⟨⟨true,504847769200⟩,⟨true,504322864306⟩⟩,
        ⟨⟨false,48877877955⟩,⟨false,48954564805⟩⟩, ⟨⟨true,4739502598⟩,⟨true,4729252147⟩⟩,
        ⟨⟨false,490136433⟩,⟨false,491455252⟩⟩, ⟨⟨true,50590497⟩,⟨true,50423757⟩⟩,
        ⟨⟨false,5406208⟩,⟨false,5427559⟩⟩, ⟨⟨true,576817⟩,⟨true,573547⟩⟩,
        ⟨⟨false,62509⟩,⟨false,63566⟩⟩, ⟨⟨true,7210⟩,⟨true,6404⟩⟩,
        ⟨⟨false,468⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6474976473778⟩,⟨false,6476605016392⟩⟩,
        ⟨⟨true,507221137142⟩,⟨true,506696522266⟩⟩,
        ⟨⟨false,49123891351⟩,⟨false,49200703720⟩⟩, ⟨⟨true,4764842530⟩,⟨true,4754563386⟩⟩,
        ⟨⟨false,492850419⟩,⟨false,494173893⟩⟩, ⟨⟨true,50879303⟩,⟨true,50711861⟩⟩,
        ⟨⟨false,5437750⟩,⟨false,5459203⟩⟩, ⟨⟨true,580248⟩,⟨true,576958⟩⟩,
        ⟨⟨false,62890⟩,⟨false,63949⟩⟩, ⟨⟨true,7250⟩,⟨true,6444⟩⟩,
        ⟨⟨false,473⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4948074791496⟩,⟨false,4954032266337⟩⟩, [
        ⟨⟨false,4919561215036⟩,⟨false,4925524003806⟩⟩,
        ⟨⟨true,529203855220⟩,⟨true,528151426952⟩⟩,
        ⟨⟨false,56777476735⟩,⟨false,56935538204⟩⟩, ⟨⟨true,6133777163⟩,⟨true,6111861115⟩⟩,
        ⟨⟨false,658785428⟩,⟨false,661683193⟩⟩, ⟨⟨true,71473068⟩,⟨true,71101718⟩⟩,
        ⟨⟨false,7683743⟩,⟨false,7730322⟩⟩, ⟨⟨true,837169⟩,⟨true,831392⟩⟩,
        ⟨⟨false,90053⟩,⟨false,90792⟩⟩, ⟨⟨true,9878⟩,⟨true,9749⟩⟩,
        ⟨⟨false,1035⟩,⟨false,1098⟩⟩, ⟨⟨true,144⟩,⟨true,89⟩⟩], [
        ⟨⟨false,4948074791496⟩,⟨false,4954032266337⟩⟩,
        ⟨⟨true,532275130905⟩,⟨true,531220818464⟩⟩,
        ⟨⟨false,57108322841⟩,⟨false,57266855651⟩⟩, ⟨⟨true,6169565365⟩,⟨true,6147569110⟩⟩,
        ⟨⟨false,662644319⟩,⟨false,665553960⟩⟩, ⟨⟨true,71892256⟩,⟨true,71519267⟩⟩,
        ⟨⟨false,7728980⟩,⟨false,7775773⟩⟩, ⟨⟨true,842103⟩,⟨true,836302⟩⟩,
        ⟨⟨false,90586⟩,⟨false,91330⟩⟩, ⟨⟨true,9935⟩,⟨true,9806⟩⟩,
        ⟨⟨false,1041⟩,⟨false,1105⟩⟩, ⟨⟨true,144⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8103909258199⟩,⟨false,8113196449012⟩⟩, [
        ⟨⟨false,8061571355463⟩,⟨false,8070869995728⟩⟩,
        ⟨⟨true,823680848844⟩,⟨true,822066519283⟩⟩,
        ⟨⟨false,84320770793⟩,⟨false,84555282376⟩⟩, ⟨⟨true,8728935121⟩,⟨true,8697572364⟩⟩,
        ⟨⟨false,901951677⟩,⟨false,905954736⟩⟩, ⟨⟨true,94505236⟩,⟨true,94008974⟩⟩,
        ⟨⟨false,9845331⟩,⟨false,9905719⟩⟩, ⟨⟨true,1042992⟩,⟨true,1035687⟩⟩,
        ⟨⟨false,109378⟩,⟨false,110312⟩⟩, ⟨⟨true,11754⟩,⟨true,11561⟩⟩,
        ⟨⟨false,1184⟩,⟨false,1299⟩⟩, ⟨⟨true,186⟩,⟨true,80⟩⟩], [
        ⟨⟨false,8103909258199⟩,⟨false,8113196449012⟩⟩,
        ⟨⟨true,828050496057⟩,⟨true,826433721093⟩⟩,
        ⟨⟨false,84773666862⟩,⟨false,85008811178⟩⟩, ⟨⟨true,8776246615⟩,⟨true,8744778060⟩⟩,
        ⟨⟨false,906895535⟩,⟨false,910913883⟩⟩, ⟨⟨true,95027391⟩,⟨true,94529075⟩⟩,
        ⟨⟨false,9900276⟩,⟨false,9960927⟩⟩, ⟨⟨true,1048854⟩,⟨true,1041518⟩⟩,
        ⟨⟨false,109998⟩,⟨false,110937⟩⟩, ⟨⟨true,11818⟩,⟨true,11624⟩⟩,
        ⟨⟨false,1190⟩,⟨false,1308⟩⟩, ⟨⟨true,186⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10100206582439⟩,⟨false,10111302947135⟩⟩, [
        ⟨⟨false,10051519051277⟩,⟨false,10062631577807⟩⟩,
        ⟨⟨true,982475832456⟩,⟨true,980567053935⟩⟩,
        ⟨⟨false,96977070434⟩,⟨false,97247302910⟩⟩, ⟨⟨true,9745891518⟩,⟨true,9710673128⟩⟩,
        ⟨⟨false,983243809⟩,⟨false,987637755⟩⟩, ⟨⟨true,101081777⟩,⟨true,100547371⟩⟩,
        ⟨⟨false,10372421⟩,⟨false,10436464⟩⟩, ⟨⟨true,1085935⟩,⟨true,1078260⟩⟩,
        ⟨⟨false,112801⟩,⟨false,113816⟩⟩, ⟨⟨true,12061⟩,⟨true,11817⟩⟩,
        ⟨⟨false,1181⟩,⟨false,1346⟩⟩, ⟨⟨true,218⟩,⟨true,64⟩⟩], [
        ⟨⟨false,10100206582439⟩,⟨false,10111302947135⟩⟩,
        ⟨⟨true,987353874876⟩,⟨true,985442528699⟩⟩,
        ⟨⟨false,97470751066⟩,⟨false,97741666906⟩⟩, ⟨⟨true,9796490792⟩,⟨true,9761159195⟩⟩,
        ⟨⟨false,988452123⟩,⟨false,992862231⟩⟩, ⟨⟨true,101625392⟩,⟨true,101088837⟩⟩,
        ⟨⟨false,10429097⟩,⟨false,10493411⟩⟩, ⟨⟨true,1091939⟩,⟨true,1084232⟩⟩,
        ⟨⟨false,113437⟩,⟨false,114452⟩⟩, ⟨⟨true,12126⟩,⟨true,11880⟩⟩,
        ⟨⟨false,1187⟩,⟨false,1355⟩⟩, ⟨⟨true,218⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11352682209693⟩,⟨false,11364727321493⟩⟩, [
        ⟨⟨false,11301280618315⟩,⟨false,11313344912130⟩⟩,
        ⟨⟨true,1064710020029⟩,⟨true,1062649343100⟩⟩,
        ⟨⟨false,102388187460⟩,⟨false,102674467960⟩⟩,
        ⟨⟨true,10105380374⟩,⟨true,10068691422⟩⟩, ⟨⟨false,1007015715⟩,⟨false,1011535108⟩⟩,
        ⟨⟨true,102675912⟩,⟨true,102131220⟩⟩, ⟨⟨false,10478286⟩,⟨false,10543175⟩⟩,
        ⟨⟨true,1093119⟩,⟨true,1085341⟩⟩, ⟨⟨false,113255⟩,⟨false,114323⟩⟩,
        ⟨⟨true,12118⟩,⟨true,11824⟩⟩, ⟨⟨false,1165⟩,⟨false,1378⟩⟩, ⟨⟨true,250⟩,⟨true,48⟩⟩], [
        ⟨⟨false,11352682209693⟩,⟨false,11364727321493⟩⟩,
        ⟨⟨true,1069767640410⟩,⟨true,1067704390398⟩⟩,
        ⟨⟨false,102893791525⟩,⟨false,103180769680⟩⟩,
        ⟨⟨true,10156775985⟩,⟨true,10119971924⟩⟩, ⟨⟨false,1012277135⟩,⟨false,1016812884⟩⟩,
        ⟨⟨true,103223106⟩,⟨true,102676249⟩⟩, ⟨⟨false,10535202⟩,⟨false,10600363⟩⟩,
        ⟨⟨true,1099140⟩,⟨true,1091328⟩⟩, ⟨⟨false,113891⟩,⟨false,114959⟩⟩,
        ⟨⟨true,12183⟩,⟨true,11887⟩⟩, ⟨⟨false,1171⟩,⟨false,1387⟩⟩, ⟨⟨true,250⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12132057065318⟩,⟨false,12144576657827⟩⟩, [
        ⟨⟨false,12079608618626⟩,⟨false,12092149068493⟩⟩,
        ⟨⟨true,1104970239366⟩,⟨true,1102832306659⟩⟩,
        ⟨⟨false,104475370534⟩,⟨false,104768483019⟩⟩,
        ⟨⟨true,10214941650⟩,⟨true,10177744017⟩⟩, ⟨⟨false,1012745931⟩,⟨false,1017300288⟩⟩,
        ⟨⟨true,102980954⟩,⟨true,102433936⟩⟩, ⟨⟨false,10494348⟩,⟨false,10559413⟩⟩,
        ⟨⟨true,1094009⟩,⟨true,1086176⟩⟩, ⟨⟨false,113276⟩,⟨false,114394⟩⟩,
        ⟨⟨true,12150⟩,⟨true,11808⟩⟩, ⟨⟨false,1149⟩,⟨false,1410⟩⟩, ⟨⟨true,282⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12132057065318⟩,⟨false,12144576657827⟩⟩,
        ⟨⟨true,1110082545566⟩,⟨true,1107942050848⟩⟩,
        ⟨⟨false,104983848688⟩,⟨false,105277662372⟩⟩,
        ⟨⟨true,10266489515⟩,⟨true,10229176361⟩⟩, ⟨⟨false,1018015415⟩,⟨false,1022586161⟩⟩,
        ⟨⟨true,103528582⟩,⟨true,102979396⟩⟩, ⟨⟨false,10551284⟩,⟨false,10616625⟩⟩,
        ⟨⟨true,1100031⟩,⟨true,1092164⟩⟩, ⟨⟨false,113912⟩,⟨false,115030⟩⟩,
        ⟨⟨true,12215⟩,⟨true,11871⟩⟩, ⟨⟨false,1155⟩,⟨false,1419⟩⟩, ⟨⟨true,282⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12613069767120⟩,⟨false,12625810703341⟩⟩, [
        ⟨⟨false,12560278246566⟩,⟨false,12573040838397⟩⟩,
        ⟨⟨true,1123033216779⟩,⟨true,1120856293478⟩⟩,
        ⟨⟨false,105159121388⟩,⟨false,105454921712⟩⟩,
        ⟨⟨true,10241318350⟩,⟨true,10203969474⟩⟩, ⟨⟨false,1013762217⟩,⟨false,1018324398⟩⟩,
        ⟨⟨true,103021115⟩,⟨true,102473684⟩⟩, ⟨⟨false,10495897⟩,⟨false,10561022⟩⟩,
        ⟨⟨true,1094096⟩,⟨true,1086215⟩⟩, ⟨⟨false,113260⟩,⟨false,114426⟩⟩,
        ⟨⟨true,12182⟩,⟨true,11792⟩⟩, ⟨⟨false,1133⟩,⟨false,1442⟩⟩, ⟨⟨true,314⟩,⟨true,16⟩⟩], [
        ⟨⟨false,12613069767120⟩,⟨false,12625810703341⟩⟩,
        ⟨⟨true,1128158675419⟩,⟨true,1125979196215⟩⟩,
        ⟨⟨false,105668109462⟩,⟨false,105964611727⟩⟩,
        ⟨⟨true,10292886231⟩,⟨true,10255421769⟩⟩, ⟨⟨false,1019032487⟩,⟨false,1023611064⟩⟩,
        ⟨⟨true,103568773⟩,⟨true,103019173⟩⟩, ⟨⟨false,10552833⟩,⟨false,10618235⟩⟩,
        ⟨⟨true,1100118⟩,⟨true,1092203⟩⟩, ⟨⟨false,113896⟩,⟨false,115062⟩⟩,
        ⟨⟨true,12247⟩,⟨true,11855⟩⟩, ⟨⟨false,1139⟩,⟨false,1451⟩⟩, ⟨⟨true,314⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12907511757814⟩,⟨false,12920344440284⟩⟩, [
        ⟨⟨false,12854637568584⟩,⟨false,12867492209913⟩⟩,
        ⟨⟨true,1129908547338⟩,⟨true,1127711858913⟩⟩,
        ⟨⟨false,105323671375⟩,⟨false,105620388664⟩⟩,
        ⟨⟨true,10245408744⟩,⟨true,10208025834⟩⟩, ⟨⟨false,1013864524⟩,⟨false,1018427897⟩⟩,
        ⟨⟨true,103023803⟩,⟨true,102476298⟩⟩, ⟨⟨false,10495941⟩,⟨false,10561115⟩⟩,
        ⟨⟨true,1094128⟩,⟨true,1086199⟩⟩, ⟨⟨false,113244⟩,⟨false,114458⟩⟩,
        ⟨⟨true,12214⟩,⟨true,11776⟩⟩, ⟨⟨false,1117⟩,⟨false,1474⟩⟩, ⟨⟨true,346⟩,⟨true,0⟩⟩], [
        ⟨⟨false,12907511757814⟩,⟨false,12920344440284⟩⟩,
        ⟨⟨true,1135036042254⟩,⟨true,1132836799391⟩⟩,
        ⟨⟨false,105832710854⟩,⟨false,106130130198⟩⟩,
        ⟨⟨true,10296977952⟩,⟨true,10259479451⟩⟩, ⟨⟨false,1019134829⟩,⟨false,1023714599⟩⟩,
        ⟨⟨true,103571463⟩,⟨true,103021787⟩⟩, ⟨⟨false,10552877⟩,⟨false,10618328⟩⟩,
        ⟨⟨true,1100150⟩,⟨true,1092187⟩⟩, ⟨⟨false,113880⟩,⟨false,115094⟩⟩,
        ⟨⟨true,12279⟩,⟨true,11839⟩⟩, ⟨⟨false,1123⟩,⟨false,1483⟩⟩, ⟨⟨true,346⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13086274081512⟩,⟨false,13099135918589⟩⟩, [
        ⟨⟨false,13033391063069⟩,⟨false,13046274921873⟩⟩,
        ⟨⟨true,1131528302100⟩,⟨true,1129321358040⟩⟩,
        ⟨⟨false,105341161205⟩,⟨false,105638088676⟩⟩,
        ⟨⟨true,10245621761⟩,⟨true,10208235078⟩⟩, ⟨⟨false,1013867153⟩,⟨false,1018430625⟩⟩,
        ⟨⟨true,103023866⟩,⟨true,102476312⟩⟩, ⟨⟨false,10495925⟩,⟨false,10561147⟩⟩,
        ⟨⟨true,1094160⟩,⟨true,1086183⟩⟩, ⟨⟨false,113228⟩,⟨false,114490⟩⟩,
        ⟨⟨true,12246⟩,⟨true,11760⟩⟩, ⟨⟨false,1101⟩,⟨false,1506⟩⟩, ⟨⟨true,378⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13086274081512⟩,⟨false,13099135918589⟩⟩,
        ⟨⟨true,1136655902583⟩,⟨true,1134446404087⟩⟩,
        ⟨⟨false,105850202017⟩,⟨false,106147831551⟩⟩,
        ⟨⟨true,10297190986⟩,⟨true,10259688712⟩⟩, ⟨⟨false,1019137458⟩,⟨false,1023717327⟩⟩,
        ⟨⟨true,103571526⟩,⟨true,103021801⟩⟩, ⟨⟨false,10552861⟩,⟨false,10618360⟩⟩,
        ⟨⟨true,1100182⟩,⟨true,1092171⟩⟩, ⟨⟨false,113864⟩,⟨false,115126⟩⟩,
        ⟨⟨true,12311⟩,⟨true,11823⟩⟩, ⟨⟨false,1107⟩,⟨false,1515⟩⟩, ⟨⟨true,378⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13193909466571⟩,⟨false,13206787857666⟩⟩, [
        ⟨⟨false,13141023988195⟩,⟨false,13153924426784⟩⟩,
        ⟨⟨true,1130957212121⟩,⟨true,1128744282898⟩⟩,
        ⟨⟨false,105346019508⟩,⟨false,105643018376⟩⟩,
        ⟨⟨true,10245575256⟩,⟨true,10208187568⟩⟩, ⟨⟨false,1013867613⟩,⟨false,1018431144⟩⟩,
        ⟨⟨true,103023881⟩,⟨true,102476279⟩⟩, ⟨⟨false,10495909⟩,⟨false,10561179⟩⟩,
        ⟨⟨true,1094177⟩,⟨true,1086152⟩⟩, ⟨⟨false,113212⟩,⟨false,114522⟩⟩,
        ⟨⟨true,12263⟩,⟨true,11729⟩⟩, ⟨⟨false,1085⟩,⟨false,1538⟩⟩, ⟨⟨true,395⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13193909466571⟩,⟨false,13206787857666⟩⟩,
        ⟨⟨true,1136084788994⟩,⟨true,1133869305553⟩⟩,
        ⟨⟨false,105855060561⟩,⟨false,106152761496⟩⟩,
        ⟨⟨true,10297144479⟩,⟨true,10259641200⟩⟩, ⟨⟨false,1019137918⟩,⟨false,1023717846⟩⟩,
        ⟨⟨true,103571541⟩,⟨true,103021768⟩⟩, ⟨⟨false,10552845⟩,⟨false,10618392⟩⟩,
        ⟨⟨true,1100199⟩,⟨true,1092140⟩⟩, ⟨⟨false,113848⟩,⟨false,115158⟩⟩,
        ⟨⟨true,12328⟩,⟨true,11792⟩⟩, ⟨⟨false,1091⟩,⟨false,1547⟩⟩, ⟨⟨true,395⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13258182801792⟩,⟨false,13271081245506⟩⟩, [
        ⟨⟨false,13205284168153⟩,⟨false,13218204727055⟩⟩,
        ⟨⟨true,1129688241932⟩,⟨true,1127471285702⟩⟩,
        ⟨⟨false,105372184923⟩,⟨false,105669332384⟩⟩,
        ⟨⟨true,10245014171⟩,⟨true,10207621737⟩⟩, ⟨⟨false,1013880050⟩,⟨false,1018443757⟩⟩,
        ⟨⟨true,103023619⟩,⟨true,102475966⟩⟩, ⟨⟨false,10495895⟩,⟨false,10561213⟩⟩,
        ⟨⟨true,1094193⟩,⟨true,1086120⟩⟩, ⟨⟨false,113196⟩,⟨false,114554⟩⟩,
        ⟨⟨true,12279⟩,⟨true,11697⟩⟩, ⟨⟨false,1069⟩,⟨false,1570⟩⟩, ⟨⟨true,411⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13258182801792⟩,⟨false,13271081245506⟩⟩,
        ⟨⟨true,1134815536661⟩,⟨true,1132596026974⟩⟩,
        ⟨⟨false,105881232240⟩,⟨false,106179081768⟩⟩,
        ⟨⟨true,10296583253⟩,⟨true,10259075223⟩⟩, ⟨⟨false,1019150358⟩,⟨false,1023730463⟩⟩,
        ⟨⟨true,103571279⟩,⟨true,103021455⟩⟩, ⟨⟨false,10552831⟩,⟨false,10618426⟩⟩,
        ⟨⟨true,1100215⟩,⟨true,1092108⟩⟩, ⟨⟨false,113832⟩,⟨false,115190⟩⟩,
        ⟨⟨true,12344⟩,⟨true,11760⟩⟩, ⟨⟨false,1075⟩,⟨false,1579⟩⟩, ⟨⟨true,411⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13296248929946⟩,⟨false,13309165439347⟩⟩, [
        ⟨⟨false,13243327546693⟩,⟨false,13256266241226⟩⟩,
        ⟨⟨true,1128384665570⟩,⟨true,1126164882853⟩⟩,
        ⟨⟨false,105417511857⟩,⟨false,105714835374⟩⟩,
        ⟨⟨true,10243415244⟩,⟨true,10206014001⟩⟩, ⟨⟨false,1013937217⟩,⟨false,1018501371⟩⟩,
        ⟨⟨true,103021572⟩,⟨true,102473852⟩⟩, ⟨⟨false,10495947⟩,⟨false,10561314⟩⟩,
        ⟨⟨true,1094209⟩,⟨true,1086088⟩⟩, ⟨⟨false,113180⟩,⟨false,114586⟩⟩,
        ⟨⟨true,12295⟩,⟨true,11665⟩⟩, ⟨⟨false,1053⟩,⟨false,1602⟩⟩, ⟨⟨true,427⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13296248929946⟩,⟨false,13309165439347⟩⟩,
        ⟨⟨true,1133511157854⟩,⟨true,1131288822722⟩⟩,
        ⟨⟨false,105926587876⟩,⟨false,106224613467⟩⟩,
        ⟨⟨true,10294983284⟩,⟨true,10257466443⟩⟩, ⟨⟨false,1019207564⟩,⟨false,1023788119⟩⟩,
        ⟨⟨true,103569231⟩,⟨true,103019338⟩⟩, ⟨⟨false,10552883⟩,⟨false,10618528⟩⟩,
        ⟨⟨true,1100231⟩,⟨true,1092076⟩⟩, ⟨⟨false,113816⟩,⟨false,115222⟩⟩,
        ⟨⟨true,12360⟩,⟨true,11728⟩⟩, ⟨⟨false,1059⟩,⟨false,1611⟩⟩, ⟨⟨true,427⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13318609283908⟩,⟨false,13331540139517⟩⟩, [
        ⟨⟨false,13265660961403⟩,⟨false,13278614057458⟩⟩,
        ⟨⟨true,1127293459537⟩,⟨true,1125071650509⟩⟩,
        ⟨⟨false,105471216290⟩,⟨false,105768710709⟩⟩,
        ⟨⟨true,10240752785⟩,⟨true,10203339684⟩⟩, ⟨⟨false,1014070144⟩,⟨false,1018635093⟩⟩,
        ⟨⟨true,103014909⟩,⟨true,102467094⟩⟩, ⟨⟨false,10496263⟩,⟨false,10561678⟩⟩,
        ⟨⟨true,1094217⟩,⟨true,1086048⟩⟩, ⟨⟨false,113164⟩,⟨false,114618⟩⟩,
        ⟨⟨true,12311⟩,⟨true,11633⟩⟩, ⟨⟨false,1037⟩,⟨false,1634⟩⟩, ⟨⟨true,443⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13318609283908⟩,⟨false,13331540139517⟩⟩,
        ⟨⟨true,1132418616339⟩,⟨true,1130194255799⟩⟩,
        ⟨⟨false,105980358998⟩,⟨false,106278555522⟩⟩,
        ⟨⟨true,10292317471⟩,⟨true,10254788766⟩⟩, ⟨⟨false,1019340661⟩,⟨false,1023922009⟩⟩,
        ⟨⟨true,103562562⟩,⟨true,103012574⟩⟩, ⟨⟨false,10553199⟩,⟨false,10618892⟩⟩,
        ⟨⟨true,1100239⟩,⟨true,1092036⟩⟩, ⟨⟨false,113800⟩,⟨false,115254⟩⟩,
        ⟨⟨true,12376⟩,⟨true,11696⟩⟩, ⟨⟨false,1043⟩,⟨false,1643⟩⟩, ⟨⟨true,443⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13331636473737⟩,⟨false,13344577920521⟩⟩, [
        ⟨⟨false,13278661719061⟩,⟨false,13291625443327⟩⟩,
        ⟨⟨true,1126467536719⟩,⟨true,1124244249000⟩⟩,
        ⟨⟨false,105523913675⟩,⟨false,105821558994⟩⟩,
        ⟨⟨true,10237375721⟩,⟨true,10199949340⟩⟩, ⟨⟨false,1014287491⟩,⟨false,1018853552⟩⟩,
        ⟨⟨true,103000883⟩,⟨true,102452936⟩⟩, ⟨⟨false,10497150⟩,⟨false,10562622⟩⟩,
        ⟨⟨true,1094181⟩,⟨true,1085963⟩⟩, ⟨⟨false,113148⟩,⟨false,114650⟩⟩,
        ⟨⟨true,12327⟩,⟨true,11601⟩⟩, ⟨⟨false,1021⟩,⟨false,1666⟩⟩, ⟨⟨true,459⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13331636473737⟩,⟨false,13344577920521⟩⟩,
        ⟨⟨true,1131590999603⟩,⟨true,1129365160987⟩⟩,
        ⟨⟨false,106033165407⟩,⟨false,106331512913⟩⟩,
        ⟨⟨true,10288933362⟩,⟨true,10251391364⟩⟩, ⟨⟨false,1019558465⟩,⟨false,1024140928⟩⟩,
        ⟨⟨true,103548505⟩,⟨true,102998385⟩⟩, ⟨⟨false,10554087⟩,⟨false,10619837⟩⟩,
        ⟨⟨true,1100203⟩,⟨true,1091951⟩⟩, ⟨⟨false,113784⟩,⟨false,115286⟩⟩,
        ⟨⟨true,12392⟩,⟨true,11664⟩⟩, ⟨⟨false,1027⟩,⟨false,1675⟩⟩, ⟨⟨true,459⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13339164045543⟩,⟨false,13352112935824⟩⟩, [
        ⟨⟨false,13286166158460⟩,⟨false,13299137347451⟩⟩,
        ⟨⟨true,1125880149264⟩,⟨true,1123655784616⟩⟩,
        ⟨⟨false,105570022597⟩,⟨false,105867793539⟩⟩,
        ⟨⟨true,10233745748⟩,⟨true,10196306090⟩⟩, ⟨⟨false,1014574087⟩,⟨false,1019141485⟩⟩,
        ⟨⟨true,102978209⟩,⟨true,102430092⟩⟩, ⟨⟨false,10498930⟩,⟨false,10564459⟩⟩,
        ⟨⟨true,1094061⟩,⟨true,1085794⟩⟩, ⟨⟨false,113134⟩,⟨false,114684⟩⟩,
        ⟨⟨true,12343⟩,⟨true,11569⟩⟩, ⟨⟨false,1005⟩,⟨false,1698⟩⟩, ⟨⟨true,475⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13339164045543⟩,⟨false,13352112935824⟩⟩,
        ⟨⟨true,1131001790962⟩,⟨true,1128774875482⟩⟩,
        ⟨⟨false,106079418117⟩,⟨false,106377891387⟩⟩,
        ⟨⟨true,10285291999⟩,⟨true,10247736705⟩⟩, ⟨⟨false,1019845966⟩,⟨false,1024429768⟩⟩,
        ⟨⟨true,103525762⟩,⟨true,102975472⟩⟩, ⟨⟨false,10555870⟩,⟨false,10621682⟩⟩,
        ⟨⟨true,1100083⟩,⟨true,1091782⟩⟩, ⟨⟨false,113770⟩,⟨false,115320⟩⟩,
        ⟨⟨true,12408⟩,⟨true,11632⟩⟩, ⟨⟨false,1011⟩,⟨false,1707⟩⟩, ⟨⟨true,475⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13343478155089⟩,⟨false,13356432088875⟩⟩, [
        ⟨⟨false,13290461547355⟩,⟨false,13303437789773⟩⟩,
        ⟨⟨true,1125480295313⟩,⟨true,1123255160487⟩⟩,
        ⟨⟨false,105607321797⟩,⟨false,105905193282⟩⟩,
        ⟨⟨true,10230259254⟩,⟨true,10192807282⟩⟩, ⟨⟨false,1014900653⟩,⟨false,1019469500⟩⟩,
        ⟨⟨true,102947579⟩,⟨true,102399257⟩⟩, ⟨⟨false,10501789⟩,⟨false,10567384⟩⟩,
        ⟨⟨true,1093814⟩,⟨true,1085497⟩⟩, ⟨⟨false,113136⟩,⟨false,114735⟩⟩,
        ⟨⟨true,12359⟩,⟨true,11537⟩⟩, ⟨⟨false,989⟩,⟨false,1730⟩⟩, ⟨⟨true,491⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13343478155089⟩,⟨false,13356432088875⟩⟩,
        ⟨⟨true,1130600187058⟩,⟨true,1128372500964⟩⟩,
        ⟨⟨false,106116881238⟩,⟨false,106415455223⟩⟩,
        ⟨⟨true,10281790118⟩,⟨true,10244222478⟩⟩, ⟨⟨false,1020173978⟩,⟨false,1024759235⟩⟩,
        ⟨⟨true,103494994⟩,⟨true,102944501⟩⟩, ⟨⟨false,10558743⟩,⟨false,10624621⟩⟩,
        ⟨⟨true,1099835⟩,⟨true,1091483⟩⟩, ⟨⟨false,113773⟩,⟨false,115371⟩⟩,
        ⟨⟨true,12424⟩,⟨true,11600⟩⟩, ⟨⟨false,995⟩,⟨false,1739⟩⟩, ⟨⟨true,491⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13345930375630⟩,⟨false,13358887629065⟩⟩, [
        ⟨⟨false,13292899470279⟩,⟨false,13305879035135⟩⟩,
        ⟨⟨true,1125217049577⟩,⟨true,1122991375403⟩⟩,
        ⟨⟨false,105635791167⟩,⟨false,105933740890⟩⟩,
        ⟨⟨true,10227175607⟩,⟨true,10189712864⟩⟩, ⟨⟨false,1015235164⟩,⟨false,1019805462⟩⟩,
        ⟨⟨true,102911253⟩,⟨true,102362704⟩⟩, ⟨⟨false,10505720⟩,⟨false,10571388⟩⟩,
        ⟨⟨true,1093408⟩,⟨true,1085038⟩⟩, ⟨⟨false,113159⟩,⟨false,114806⟩⟩,
        ⟨⟨true,12375⟩,⟨true,11505⟩⟩, ⟨⟨false,973⟩,⟨false,1762⟩⟩, ⟨⟨true,507⟩,⟨false,271⟩⟩], [
        ⟨⟨false,13345930375630⟩,⟨false,13358887629065⟩⟩,
        ⟨⟨true,1130335392642⟩,⟨true,1128107166404⟩⟩,
        ⟨⟨false,106145518617⟩,⟨false,106444171051⟩⟩,
        ⟨⟨true,10278688215⟩,⟨true,10241109767⟩⟩, ⟨⟨false,1020510477⟩,⟨false,1025097190⟩⟩,
        ⟨⟨true,103458454⟩,⟨true,102907731⟩⟩, ⟨⟨false,10562700⟩,⟨false,10628647⟩⟩,
        ⟨⟨true,1099424⟩,⟨true,1091024⟩⟩, ⟨⟨false,113796⟩,⟨false,115443⟩⟩,
        ⟨⟨true,12440⟩,⟨true,11568⟩⟩, ⟨⟨false,979⟩,⟨false,1771⟩⟩, ⟨⟨true,507⟩,⟨false,270⟩⟩,
        ⟨⟨true,253⟩,⟨false,518⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1040609219145⟩,⟨false,1050426287250⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1040609219145⟩,⟨false,1050426287250⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z109B0
