import Discharge.CalEarly.P3Z101D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z101B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z101D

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

private def midA : Iv := ⟨⟨false,22746060099036⟩,⟨false,22748099863938⟩⟩
private def halfA : Iv := ⟨⟨false,4016994406239⟩,⟨false,4017057837374⟩⟩
private def midB : Iv := ⟨⟨false,30767554866846⟩,⟨false,30768606464864⟩⟩
private def halfB : Iv := ⟨⟨false,4003448763552⟩,⟨false,4004500361570⟩⟩
private def midDiff : Iv := ⟨⟨true,8021494767812⟩,⟨true,8020506600923⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142288563212⟩,⟨true,4142229850364⟩⟩,
    ⟨⟨false,132075819774⟩,⟨false,132076750268⟩⟩, ⟨⟨false,1182474186⟩,⟨false,1182565132⟩⟩,
    ⟨⟨true,13610575⟩,⟨true,13610441⟩⟩, ⟨⟨true,1050448⟩,⟨true,1050356⟩⟩,
    ⟨⟨false,10871⟩,⟨false,10875⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142232814647⟩,⟨false,4142285634639⟩⟩,
    ⟨⟨false,126999031727⟩,⟨false,127035067844⟩⟩, ⟨⟨false,1366998640⟩,⟨false,1367673010⟩⟩,
    ⟨⟨true,10824486⟩,⟨true,10811494⟩⟩, ⟨⟨true,1146030⟩,⟨true,1144728⟩⟩,
    ⟨⟨false,3692⟩,⟨false,3716⟩⟩, ⟨⟨false,1633⟩,⟨false,1641⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1856721175740⟩,⟨false,1857333982571⟩⟩, [
        ⟨⟨false,1845060999681⟩,⟨false,1845680461577⟩⟩,
        ⟨⟨true,207035034583⟩,⟨true,206859831205⟩⟩,
        ⟨⟨false,23224084817⟩,⟨false,23255862487⟩⟩, ⟨⟨true,2615877619⟩,⟨true,2610917208⟩⟩,
        ⟨⟨false,293923124⟩,⟨false,294640836⟩⟩, ⟨⟨true,33231691⟩,⟨true,33132462⟩⟩,
        ⟨⟨false,3739762⟩,⟨false,3753097⟩⟩, ⟨⟨true,424432⟩,⟨true,422653⟩⟩,
        ⟨⟨false,47817⟩,⟨false,48075⟩⟩, ⟨⟨true,5470⟩,⟨true,5397⟩⟩,
        ⟨⟨false,589⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1856721175740⟩,⟨false,1857333982571⟩⟩,
        ⟨⟨true,208345863958⟩,⟨true,208170711441⟩⟩,
        ⟨⟨false,23371657894⟩,⟨false,23403509820⟩⟩, ⟨⟨true,2632530475⟩,⟨true,2627552510⟩⟩,
        ⟨⟨false,295800826⟩,⟨false,296521573⟩⟩, ⟨⟨true,33444375⟩,⟨true,33344679⟩⟩,
        ⟨⟨false,3763780⟩,⟨false,3777179⟩⟩, ⟨⟨true,427163⟩,⟨true,425377⟩⟩,
        ⟨⟨false,48123⟩,⟨false,48383⟩⟩, ⟨⟨true,5507⟩,⟨true,5431⟩⟩,
        ⟨⟨false,594⟩,⟨false,650⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3205942898813⟩,⟨false,3206949626945⟩⟩, [
        ⟨⟨false,3187854002736⟩,⟨false,3188872120075⟩⟩,
        ⟨⟨true,338195985466⟩,⟨true,337904975529⟩⟩,
        ⟨⟨false,36036411165⟩,⟨false,36087199022⟩⟩, ⟨⟨true,3873446453⟩,⟨true,3865854284⟩⟩,
        ⟨⟨false,417061349⟩,⟨false,418114509⟩⟩, ⟨⟨true,45376450⟩,⟨true,45236463⟩⟩,
        ⟨⟨false,4931590⟩,⟨false,4949745⟩⟩, ⟨⟨true,542559⟩,⟨true,540191⟩⟩,
        ⟨⟨false,59411⟩,⟨false,59774⟩⟩, ⟨⟨true,6652⟩,⟨true,6521⟩⟩,
        ⟨⟨false,678⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3205942898813⟩,⟨false,3206949626945⟩⟩,
        ⟨⟨true,340136420610⟩,⟨true,339845538396⟩⟩,
        ⟨⟨false,36245771079⟩,⟨false,36296664418⟩⟩, ⟨⟨true,3896179725⟩,⟨true,3888563040⟩⟩,
        ⟨⟨false,419537086⟩,⟨false,420594362⟩⟩, ⟨⟨true,45648265⟩,⟨true,45507668⟩⟩,
        ⟨⟨false,4961436⟩,⟨false,4979674⟩⟩, ⟨⟨true,545865⟩,⟨true,543494⟩⟩,
        ⟨⟨false,59773⟩,⟨false,60137⟩⟩, ⟨⟨true,6693⟩,⟨true,6563⟩⟩,
        ⟨⟨false,683⟩,⟨false,790⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4178240909654⟩,⟨false,4179494526737⟩⟩, [
        ⟨⟨false,4156795964975⟩,⟨false,4158064148423⟩⟩,
        ⟨⟨true,418691784465⟩,⟨true,418324557614⟩⟩,
        ⟨⟨false,42728091513⟩,⟨false,42789955935⟩⟩, ⟨⟨true,4432992153⟩,⟨true,4424070923⟩⟩,
        ⟨⟨false,463743016⟩,⟨false,464942072⟩⟩, ⟨⟨true,49304995⟩,⟨true,49149769⟩⟩,
        ⟨⟨false,5260408⟩,⟨false,5280132⟩⟩, ⟨⟨true,570422⟩,⟨true,567873⟩⟩,
        ⟨⟨false,61725⟩,⟨false,62151⟩⟩, ⟨⟨true,6877⟩,⟨true,6694⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4178240909654⟩,⟨false,4179494526737⟩⟩,
        ⟨⟨true,420912120096⟩,⟨true,420545082240⟩⟩,
        ⟨⟨false,42960863794⟩,⟨false,43022846031⟩⟩, ⟨⟨true,4457690628⟩,⟨true,4448742345⟩⟩,
        ⟨⟨false,466383675⟩,⟨false,467587191⟩⟩, ⟨⟨true,49590746⟩,⟨true,49434862⟩⟩,
        ⟨⟨false,5291425⟩,⟨false,5311236⟩⟩, ⟨⟨true,573829⟩,⟨true,571274⟩⟩,
        ⟨⟨false,62096⟩,⟨false,62522⟩⟩, ⟨⟨true,6919⟩,⟨true,6738⟩⟩,
        ⟨⟨false,676⟩,⟨false,832⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4873097061635⟩,⟨false,4874500720100⟩⟩, [
        ⟨⟨false,4850022964593⟩,⟨false,4851443194199⟩⟩,
        ⟨⟨true,466112330045⟩,⟨true,465695024032⟩⟩,
        ⟨⟨false,45977396751⟩,⟨false,46045501462⟩⟩, ⟨⟨true,4657334612⟩,⟨true,4647784825⟩⟩,
        ⟨⟨false,479201867⟩,⟨false,480458537⟩⟩, ⟨⟨true,50382029⟩,⟨true,50221771⟩⟩,
        ⟨⟨false,5334988⟩,⟨false,5355165⟩⟩, ⟨⟨true,575686⟩,⟨true,573059⟩⟩,
        ⟨⟨false,62066⟩,⟨false,62544⟩⟩, ⟨⟨true,6926⟩,⟨true,6695⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4873097061635⟩,⟨false,4874500720100⟩⟩,
        ⟨⟨true,468444795238⟩,⟨true,468027715958⟩⟩,
        ⟨⟨false,46217919955⟩,⟨false,46286146991⟩⟩, ⟨⟨true,4682571411⟩,⟨true,4672993751⟩⟩,
        ⟨⟨false,481879931⟩,⟨false,483141152⟩⟩, ⟨⟨true,50670400⟩,⟨true,50509474⟩⟩,
        ⟨⟨false,5366187⟩,⟨false,5386452⟩⟩, ⟨⟨true,579107⟩,⟨true,576471⟩⟩,
        ⟨⟨false,62439⟩,⟨false,62916⟩⟩, ⟨⟨true,6968⟩,⟨true,6739⟩⟩,
        ⟨⟨false,660⟩,⟨false,864⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5365555805795⟩,⟨false,5367047115577⟩⟩, [
        ⟨⟨false,5341768970158⟩,⟨false,5343278023442⟩⟩,
        ⟨⟨true,492502689130⟩,⟨true,492052462019⟩⟩,
        ⟨⟨false,47398971439⟩,⟨false,47470425760⟩⟩, ⟨⟨true,4734742036⟩,⟨true,4724922037⟩⟩,
        ⟨⟨false,483411968⟩,⟨false,484688411⟩⟩, ⟨⟨true,50614490⟩,⟨true,50452830⟩⟩,
        ⟨⟨false,5347721⟩,⟨false,5368025⟩⟩, ⟨⟨true,576422⟩,⟨true,573741⟩⟩,
        ⟨⟨false,62081⟩,⟨false,62607⟩⟩, ⟨⟨true,6958⟩,⟨true,6679⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5365555805795⟩,⟨false,5367047115577⟩⟩,
        ⟨⟨true,494873810040⟩,⟨true,494423828430⟩⟩,
        ⟨⟨false,47641605483⟩,⟨false,47713183627⟩⟩, ⟨⟨true,4760094915⟩,⟨true,4750246817⟩⟩,
        ⟨⟨false,486096426⟩,⟨false,487377440⟩⟩, ⟨⟨true,50903218⟩,⟨true,50740887⟩⟩,
        ⟨⟨false,5378943⟩,⟨false,5399329⟩⟩, ⟨⟨true,579844⟩,⟨true,577155⟩⟩,
        ⟨⟨false,62454⟩,⟨false,62979⟩⟩, ⟨⟨true,7000⟩,⟨true,6723⟩⟩,
        ⟨⟨false,644⟩,⟨false,896⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5711673845595⟩,⟨false,5713213643008⟩⟩, [
        ⟨⟨false,5687622758867⟩,⟨false,5689180915141⟩⟩,
        ⟨⟨true,505942494610⟩,⟨true,505470554025⟩⟩,
        ⟨⟨false,47925815442⟩,⟨false,47998934189⟩⟩, ⟨⟨true,4755764220⟩,⟨true,4745844494⟩⟩,
        ⟨⟨false,484251767⟩,⟨false,485533648⟩⟩, ⟨⟨true,50648829⟩,⟨true,50486861⟩⟩,
        ⟨⟨false,5349092⟩,⟨false,5369454⟩⟩, ⟨⟨true,576505⟩,⟨true,573774⟩⟩,
        ⟨⟨false,62065⟩,⟨false,62639⟩⟩, ⟨⟨true,6990⟩,⟨true,6663⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5711673845595⟩,⟨false,5713213643008⟩⟩,
        ⟨⟨true,508324102344⟩,⟨true,507852414440⟩⟩,
        ⟨⟨false,48168870705⟩,⟨false,48242113703⟩⟩, ⟨⟨true,4781134220⟩,⟨true,4771186350⟩⟩,
        ⟨⟨false,486936924⟩,⟨false,488223380⟩⟩, ⟨⟨true,50937586⟩,⟨true,50774946⟩⟩,
        ⟨⟨false,5380315⟩,⟨false,5400760⟩⟩, ⟨⟨true,579927⟩,⟨true,577188⟩⟩,
        ⟨⟨false,62438⟩,⟨false,63011⟩⟩, ⟨⟨true,7032⟩,⟨true,6707⟩⟩,
        ⟨⟨false,628⟩,⟨false,928⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5952918696648⟩,⟨false,5954483158876⟩⟩, [
        ⟨⟨false,5928796055957⟩,⟨false,5930379142868⟩⟩,
        ⟨⟨true,511727129353⟩,⟨true,511240778400⟩⟩,
        ⟨⟨false,48068277532⟩,⟨false,48142109065⟩⟩, ⟨⟨true,4759408663⟩,⟨true,4749461334⟩⟩,
        ⟨⟨false,484345819⟩,⟨false,485628710⟩⟩, ⟨⟨true,50651379⟩,⟨true,50489338⟩⟩,
        ⟨⟨false,5349135⟩,⟨false,5369546⟩⟩, ⟨⟨true,576537⟩,⟨true,573758⟩⟩,
        ⟨⟨false,62049⟩,⟨false,62671⟩⟩, ⟨⟨true,7022⟩,⟨true,6647⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5952918696648⟩,⟨false,5954483158876⟩⟩,
        ⟨⟨true,514110551872⟩,⟨true,513624455277⟩⟩,
        ⟨⟨false,48311380035⟩,⟨false,48385335911⟩⟩, ⟨⟨true,4784779919⟩,⟨true,4774804445⟩⟩,
        ⟨⟨false,487031011⟩,⟨false,488318477⟩⟩, ⟨⟨true,50940137⟩,⟨true,50777423⟩⟩,
        ⟨⟨false,5380358⟩,⟨false,5400852⟩⟩, ⟨⟨true,579959⟩,⟨true,577172⟩⟩,
        ⟨⟨false,62422⟩,⟨false,63043⟩⟩, ⟨⟨true,7064⟩,⟨true,6691⟩⟩,
        ⟨⟨false,612⟩,⟨false,960⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6119670793868⟩,⟨false,6121246001068⟩⟩, [
        ⟨⟨false,6095539802992⟩,⟨false,6097133697883⟩⟩,
        ⟨⟨true,513235148395⟩,⟨true,512739149698⟩⟩,
        ⟨⟨false,48084814964⟩,⟨false,48158845076⟩⟩, ⟨⟨true,4759614340⟩,⟨true,4749663386⟩⟩,
        ⟨⟨false,484348418⟩,⟨false,485631408⟩⟩, ⟨⟨true,50651442⟩,⟨true,50489353⟩⟩,
        ⟨⟨false,5349119⟩,⟨false,5369578⟩⟩, ⟨⟨true,576569⟩,⟨true,573742⟩⟩,
        ⟨⟨false,62033⟩,⟨false,62703⟩⟩, ⟨⟨true,7054⟩,⟨true,6631⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6119670793868⟩,⟨false,6121246001068⟩⟩,
        ⟨⟨true,515618672827⟩,⟨true,515122928528⟩⟩,
        ⟨⟨false,48327918786⟩,⟨false,48402073250⟩⟩, ⟨⟨true,4784985614⟩,⟨true,4775006514⟩⟩,
        ⟨⟨false,487033610⟩,⟨false,488321175⟩⟩, ⟨⟨true,50940200⟩,⟨true,50777438⟩⟩,
        ⟨⟨false,5380342⟩,⟨false,5400884⟩⟩, ⟨⟨true,579991⟩,⟨true,577156⟩⟩,
        ⟨⟨false,62406⟩,⟨false,63075⟩⟩, ⟨⟨true,7096⟩,⟨true,6675⟩⟩,
        ⟨⟨false,596⟩,⟨false,992⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6233973331653⟩,⟨false,6235555861459⟩⟩, [
        ⟨⟨false,6209839205735⟩,⟨false,6211440454827⟩⟩,
        ⟨⟨true,512553455927⟩,⟨true,512050916795⟩⟩,
        ⟨⟨false,48091009595⟩,⟨false,48165127099⟩⟩, ⟨⟨true,4759550802⟩,⟨true,4749598530⟩⟩,
        ⟨⟨false,484349098⟩,⟨false,485632148⟩⟩, ⟨⟨true,50651455⟩,⟨true,50489318⟩⟩,
        ⟨⟨false,5349103⟩,⟨false,5369610⟩⟩, ⟨⟨true,576586⟩,⟨true,573711⟩⟩,
        ⟨⟨false,62017⟩,⟨false,62735⟩⟩, ⟨⟨true,7071⟩,⟨true,6600⟩⟩,
        ⟨⟨false,575⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6233973331653⟩,⟨false,6235555861459⟩⟩,
        ⟨⟨true,514936948113⟩,⟨true,514434663677⟩⟩,
        ⟨⟨false,48334113768⟩,⟨false,48408355632⟩⟩, ⟨⟨true,4784922072⟩,⟨true,4774941654⟩⟩,
        ⟨⟨false,487034290⟩,⟨false,488321915⟩⟩, ⟨⟨true,50940213⟩,⟨true,50777403⟩⟩,
        ⟨⟨false,5380326⟩,⟨false,5400916⟩⟩, ⟨⟨true,580008⟩,⟨true,577125⟩⟩,
        ⟨⟨false,62390⟩,⟨false,63107⟩⟩, ⟨⟨true,7113⟩,⟨true,6644⟩⟩,
        ⟨⟨false,580⟩,⟨false,1024⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6311671473858⟩,⟨false,6313262261887⟩⟩, [
        ⟨⟨false,6287519332344⟩,⟨false,6289128926353⟩⟩,
        ⟨⟨true,510919142774⟩,⟨true,510412108435⟩⟩,
        ⟨⟨false,48126859061⟩,⟨false,48201156966⟩⟩, ⟨⟨true,4758734313⟩,⟨true,4748775762⟩⟩,
        ⟨⟨false,484368305⟩,⟨false,485651579⟩⟩, ⟨⟨true,50651013⟩,⟨true,50488825⟩⟩,
        ⟨⟨false,5349093⟩,⟨false,5369648⟩⟩, ⟨⟨true,576602⟩,⟨true,573679⟩⟩,
        ⟨⟨false,62001⟩,⟨false,62767⟩⟩, ⟨⟨true,7087⟩,⟨true,6568⟩⟩,
        ⟨⟨false,559⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6311671473858⟩,⟨false,6313262261887⟩⟩,
        ⟨⟨true,513302224525⟩,⟨true,512795446011⟩⟩,
        ⟨⟨false,48369972895⟩,⟨false,48444395163⟩⟩, ⟨⟨true,4784105347⟩,⟨true,4774118650⟩⟩,
        ⟨⟨false,487053504⟩,⟨false,488341351⟩⟩, ⟨⟨true,50939771⟩,⟨true,50776910⟩⟩,
        ⟨⟨false,5380316⟩,⟨false,5400954⟩⟩, ⟨⟨true,580024⟩,⟨true,577093⟩⟩,
        ⟨⟨false,62374⟩,⟨false,63139⟩⟩, ⟨⟨true,7129⟩,⟨true,6612⟩⟩,
        ⟨⟨false,564⟩,⟨false,1056⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6364048974553⟩,⟨false,6365647557430⟩⟩, [
        ⟨⟨false,6339861960804⟩,⟨false,6341479450084⟩⟩,
        ⟨⟨true,509025362536⟩,⟨true,508515203807⟩⟩,
        ⟨⟨false,48196371040⟩,⟨false,48270884139⟩⟩, ⟨⟨true,4756146855⟩,⟨true,4746176553⟩⟩,
        ⟨⟨false,484465896⟩,⟨false,485749802⟩⟩, ⟨⟨true,50647307⟩,⟨true,50485043⟩⟩,
        ⟨⟨false,5349214⟩,⟨false,5369817⟩⟩, ⟨⟨true,576618⟩,⟨true,573647⟩⟩,
        ⟨⟨false,61985⟩,⟨false,62799⟩⟩, ⟨⟨true,7103⟩,⟨true,6536⟩⟩,
        ⟨⟨false,543⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6364048974553⟩,⟨false,6365647557430⟩⟩,
        ⟨⟨true,511407146237⟩,⟨true,510897245173⟩⟩,
        ⟨⟨false,48439533848⟩,⟨false,48514171303⟩⟩, ⟨⟨true,4781516019⟩,⟨true,4771517569⟩⟩,
        ⟨⟨false,487151165⟩,⟨false,488439647⟩⟩, ⟨⟨true,50936064⟩,⟨true,50773126⟩⟩,
        ⟨⟨false,5380437⟩,⟨false,5401123⟩⟩, ⟨⟨true,580040⟩,⟨true,577061⟩⟩,
        ⟨⟨false,62358⟩,⟨false,63171⟩⟩, ⟨⟨true,7145⟩,⟨true,6580⟩⟩,
        ⟨⟨false,548⟩,⟨false,1088⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6399064309218⟩,⟨false,6400669603394⟩⟩, [
        ⟨⟨false,6374830659703⟩,⟨false,6376454952903⟩⟩,
        ⟨⟨true,507228399301⟩,⟨true,506716047739⟩⟩,
        ⟨⟨false,48289380156⟩,⟨false,48364105266⟩⟩, ⟨⟨true,4751298116⟩,⟨true,4741311907⟩⟩,
        ⟨⟨false,484720427⟩,⟨false,486005468⟩⟩, ⟨⟨true,50633875⟩,⟨true,50471490⟩⟩,
        ⟨⟨false,5349908⟩,⟨false,5370562⟩⟩, ⟨⟨true,576603⟩,⟨true,573584⟩⟩,
        ⟨⟨false,61969⟩,⟨false,62831⟩⟩, ⟨⟨true,7119⟩,⟨true,6504⟩⟩,
        ⟨⟨false,527⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6399064309218⟩,⟨false,6400669603394⟩⟩,
        ⟨⟨true,509607751896⟩,⟨true,509095660149⟩⟩,
        ⟨⟨false,48532670599⟩,⟨false,48607520071⟩⟩, ⟨⟨true,4776660534⟩,⟨true,4766646170⟩⟩,
        ⟨⟨false,487406057⟩,⟨false,488695674⟩⟩, ⟨⟨true,50922614⟩,⟨true,50759555⟩⟩,
        ⟨⟨false,5381132⟩,⟨false,5401868⟩⟩, ⟨⟨true,580025⟩,⟨true,576998⟩⟩,
        ⟨⟨false,62342⟩,⟨false,63203⟩⟩, ⟨⟨true,7161⟩,⟨true,6548⟩⟩,
        ⟨⟨false,532⟩,⟨false,1120⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6422278372540⟩,⟨false,6423889117988⟩⟩, [
        ⟨⟨false,6397992895533⟩,⟨false,6399622715863⟩⟩,
        ⟨⟨true,505684399509⟩,⟨true,505170497512⟩⟩,
        ⟨⟨false,48392746699⟩,⟨false,48467661766⟩⟩, ⟨⟨true,4744347962⟩,⟨true,4734343420⟩⟩,
        ⟨⟨false,485189734⟩,⟨false,486476409⟩⟩, ⟨⟨true,50602073⟩,⟨true,50439508⟩⟩,
        ⟨⟨false,5352050⟩,⟨false,5372763⟩⟩, ⟨⟨true,576480⟩,⟨true,573412⟩⟩,
        ⟨⟨false,61955⟩,⟨false,62865⟩⟩, ⟨⟨true,7135⟩,⟨true,6472⟩⟩,
        ⟨⟨false,511⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6422278372540⟩,⟨false,6423889117988⟩⟩,
        ⟨⟨true,508060267420⟩,⟨true,507546627309⟩⟩,
        ⟨⟨false,48636272459⟩,⟨false,48711311923⟩⟩, ⟨⟨true,4769694421⟩,⟨true,4759661713⟩⟩,
        ⟨⟨false,487876451⟩,⟨false,489167707⟩⟩, ⟨⟨true,50890736⟩,⟨true,50727499⟩⟩,
        ⟨⟨false,5383281⟩,⟨false,5404076⟩⟩, ⟨⟨true,579902⟩,⟨true,576825⟩⟩,
        ⟨⟨false,62328⟩,⟨false,63237⟩⟩, ⟨⟨true,7177⟩,⟨true,6516⟩⟩,
        ⟨⟨false,516⟩,⟨false,1152⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6437540793219⟩,⟨false,6439155786170⟩⟩, [
        ⟨⟨false,6413203878335⟩,⟨false,6414838003439⟩⟩,
        ⟨⟨true,504437148852⟩,⟨true,503922134509⟩⟩,
        ⟨⟨false,48495309361⟩,⟨false,48570385420⟩⟩, ⟨⟨true,4735889702⟩,⟨true,4725866268⟩⟩,
        ⟨⟨false,485889283⟩,⟨false,487177995⟩⟩, ⟨⟨true,50544071⟩,⟨true,50381255⟩⟩,
        ⟨⟨false,5356854⟩,⟨false,5377636⟩⟩, ⟨⟨true,576102⟩,⟨true,572983⟩⟩,
        ⟨⟨false,61965⟩,⟨false,62923⟩⟩, ⟨⟨true,7151⟩,⟨true,6440⟩⟩,
        ⟨⟨false,495⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6437540793219⟩,⟨false,6439155786170⟩⟩,
        ⟨⟨true,506808774666⟩,⟨true,506294024153⟩⟩,
        ⟨⟨false,48739185967⟩,⟨false,48814386510⟩⟩, ⟨⟨true,4761207059⟩,⟨true,4751155433⟩⟩,
        ⟨⟨false,488578419⟩,⟨false,489871718⟩⟩, ⟨⟨true,50832534⟩,⟨true,50669046⟩⟩,
        ⟨⟨false,5388098⟩,⟨false,5408964⟩⟩, ⟨⟨true,579523⟩,⟨true,576396⟩⟩,
        ⟨⟨false,62338⟩,⟨false,63295⟩⟩, ⟨⟨true,7193⟩,⟨true,6484⟩⟩,
        ⟨⟨false,500⟩,⟨false,1184⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6447491983858⟩,⟨false,6449110181908⟩⟩, [
        ⟨⟨false,6423107832203⟩,⟨false,6424745202910⟩⟩,
        ⟨⟨true,503472541636⟩,⟨true,502956716568⟩⟩,
        ⟨⟨false,48589450439⟩,⟨false,48664658023⟩⟩, ⟨⟨true,4726683046⟩,⟨true,4716641505⟩⟩,
        ⟨⟨false,486791520⟩,⟨false,488082519⟩⟩, ⟨⟨true,50455491⟩,⟨true,50292363⟩⟩,
        ⟨⟨false,5365547⟩,⟨false,5386409⟩⟩, ⟨⟨true,575267⟩,⟨true,572096⟩⟩,
        ⟨⟨false,62026⟩,⟨false,63032⟩⟩, ⟨⟨true,7167⟩,⟨true,6408⟩⟩,
        ⟨⟨false,479⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6447491983858⟩,⟨false,6449110181908⟩⟩,
        ⟨⟨true,505839547762⟩,⟨true,505323987973⟩⟩,
        ⟨⟨false,48833779768⟩,⟨false,48909111960⟩⟩, ⟨⟨true,4751955944⟩,⟨true,4741886174⟩⟩,
        ⟨⟨false,489485029⟩,⟨false,490780623⟩⟩, ⟨⟨true,50743524⟩,⟨true,50579720⟩⟩,
        ⟨⟨false,5396835⟩,⟨false,5417779⟩⟩, ⟨⟨true,578683⟩,⟨true,575502⟩⟩,
        ⟨⟨false,62399⟩,⟨false,63404⟩⟩, ⟨⟨true,7209⟩,⟨true,6452⟩⟩,
        ⟨⟨false,484⟩,⟨false,1216⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6453926354035⟩,⟨false,6455546908216⟩⟩, [
        ⟨⟨false,6429501252350⟩,⟨false,6431141006120⟩⟩,
        ⟨⟨true,502750991056⟩,⟨true,502234577452⟩⟩,
        ⟨⟨false,48671008750⟩,⟨false,48746320851⟩⟩, ⟨⟨true,4717450184⟩,⟨true,4707392205⟩⟩,
        ⟨⟨false,487838342⟩,⟨false,489131751⟩⟩, ⟨⟨true,50336637⟩,⟨true,50173137⟩⟩,
        ⟨⟨false,5379045⟩,⟨false,5399996⟩⟩, ⟨⟨true,573749⟩,⟨true,570527⟩⟩,
        ⟨⟨false,62177⟩,⟨false,63234⟩⟩, ⟨⟨true,7171⟩,⟨true,6364⟩⟩,
        ⟨⟨false,463⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6453926354035⟩,⟨false,6455546908216⟩⟩,
        ⟨⟨true,505113361288⟩,⟨true,504597213850⟩⟩,
        ⟨⟨false,48915863703⟩,⟨false,48991300585⟩⟩, ⟨⟨true,4742663390⟩,⟨true,4732577140⟩⟩,
        ⟨⟨false,490538641⟩,⟨false,491836651⟩⟩, ⟨⟨true,50623895⟩,⟨true,50459718⟩⟩,
        ⟨⟨false,5410419⟩,⟨false,5431457⟩⟩, ⟨⟨true,577157⟩,⟨true,573921⟩⟩,
        ⟨⟨false,62553⟩,⟨false,63606⟩⟩, ⟨⟨true,7213⟩,⟨true,6408⟩⟩,
        ⟨⟨false,468⟩,⟨false,1248⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5008163127057⟩,⟨false,5014193354683⟩⟩, [
        ⟨⟨false,4979042191734⟩,⟨false,4985077608002⟩⟩,
        ⟨⟨true,538026892492⟩,⟨true,536958924331⟩⟩,
        ⟨⟨false,57985803847⟩,⟨false,58146788669⟩⟩, ⟨⟨true,6292618902⟩,⟨true,6270206845⟩⟩,
        ⟨⟨false,678914327⟩,⟨false,681890248⟩⟩, ⟨⟨true,73989071⟩,⟨true,73606045⟩⟩,
        ⟨⟨false,7990403⟩,⟨false,8038651⟩⟩, ⟨⟨true,874500⟩,⟨true,868488⟩⟩,
        ⟨⟨false,94498⟩,⟨false,95269⟩⟩, ⟨⟨true,10411⟩,⟨true,10275⟩⟩,
        ⟨⟨false,1098⟩,⟨false,1160⟩⟩, ⟨⟨true,151⟩,⟨true,96⟩⟩], [
        ⟨⟨false,5008163127057⟩,⟨false,5014193354683⟩⟩,
        ⟨⟨true,541177810776⟩,⟨true,540107895930⟩⟩,
        ⟨⟨false,58326765169⟩,⟨false,58488235910⟩⟩, ⟨⟨true,6329668196⟩,⟨true,6307173229⟩⟩,
        ⟨⟨false,682927303⟩,⟨false,685915541⟩⟩, ⟨⟨true,74426964⟩,⟨true,74042231⟩⟩,
        ⟨⟨false,8037871⟩,⟨false,8086347⟩⟩, ⟨⟨true,879700⟩,⟨true,873661⟩⟩,
        ⟨⟨false,95064⟩,⟨false,95838⟩⟩, ⟨⟨true,10471⟩,⟨true,10338⟩⟩,
        ⟨⟨false,1104⟩,⟨false,1168⟩⟩, ⟨⟨true,151⟩,⟨true,97⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8197936344837⟩,⟨false,8207332581921⟩⟩, [
        ⟨⟨false,8154715415734⟩,⟨false,8164122971984⟩⟩,
        ⟨⟨true,837011500112⟩,⟨true,835374227499⟩⟩,
        ⟨⟨false,86078008077⟩,⟨false,86316735794⟩⟩, ⟨⟨true,8951499570⟩,⟨true,8919441601⟩⟩,
        ⟨⟨false,929187291⟩,⟨false,933296651⟩⟩, ⟨⟨true,97801647⟩,⟨true,97289968⟩⟩,
        ⟨⟨false,10235437⟩,⟨false,10297971⟩⟩, ⟨⟨true,1089237⟩,⟨true,1081637⟩⟩,
        ⟨⟨false,114754⟩,⟨false,115726⟩⟩, ⟨⟨true,12385⟩,⟨true,12180⟩⟩,
        ⟨⟨false,1258⟩,⟨false,1371⟩⟩, ⟨⟨true,195⟩,⟨true,88⟩⟩], [
        ⟨⟨false,8197936344837⟩,⟨false,8207332581921⟩⟩,
        ⟨⟨true,841492709066⟩,⟨true,839852908309⟩⟩,
        ⟨⟨false,86544587826⟩,⟨false,86783967663⟩⟩, ⟨⟨true,9000462952⟩,⟨true,8968295651⟩⟩,
        ⟨⟨false,934327136⟩,⟨false,938452342⟩⟩, ⟨⟨true,98346974⟩,⟨true,97833152⟩⟩,
        ⟨⟨false,10293081⟩,⟨false,10355894⟩⟩, ⟨⟨true,1095409⟩,⟨true,1087779⟩⟩,
        ⟨⟨false,115413⟩,⟨false,116388⟩⟩, ⟨⟨true,12453⟩,⟨true,12254⟩⟩,
        ⟨⟨false,1265⟩,⟨false,1380⟩⟩, ⟨⟨true,195⟩,⟨true,89⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10212792499787⟩,⟨false,10224015180262⟩⟩, [
        ⟨⟨false,10163104369042⟩,⟨false,10174343102516⟩⟩,
        ⟨⟨true,998009711318⟩,⟨true,996074615854⟩⟩,
        ⟨⟨false,98968593159⟩,⟨false,99243585644⟩⟩, ⟨⟨true,9991998357⟩,⟨true,9956009721⟩⟩,
        ⟨⟨false,1012742336⟩,⟨false,1017251917⟩⟩, ⟨⟨true,104591971⟩,⟨true,104041056⟩⟩,
        ⟨⟨false,10782160⟩,⟨false,10848467⟩⟩, ⟨⟨true,1133979⟩,⟨true,1126000⟩⟩,
        ⟨⟨false,118339⟩,⟨false,119390⟩⟩, ⟨⟨true,12705⟩,⟨true,12448⟩⟩,
        ⟨⟨false,1258⟩,⟨false,1420⟩⟩, ⟨⟨true,227⟩,⟨true,72⟩⟩], [
        ⟨⟨false,10212792499787⟩,⟨false,10224015180262⟩⟩,
        ⟨⟨true,1003011097440⟩,⟨true,1001073345890⟩⟩,
        ⟨⟨false,99477093003⟩,⟨false,99752789686⟩⟩, ⟨⟨true,10044356479⟩,⟨true,10008250866⟩⟩,
        ⟨⟨false,1018156482⟩,⟨false,1022682822⟩⟩, ⟨⟨true,105159660⟩,⟨true,104606506⟩⟩,
        ⟨⟨false,10841616⟩,⟨false,10908212⟩⟩, ⟨⟨true,1140301⟩,⟨true,1132288⟩⟩,
        ⟨⟨false,119011⟩,⟨false,120067⟩⟩, ⟨⟨true,12775⟩,⟨true,12523⟩⟩,
        ⟨⟨false,1265⟩,⟨false,1429⟩⟩, ⟨⟨true,227⟩,⟨true,73⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11475001238615⟩,⟨false,11487180412161⟩⟩, [
        ⟨⟨false,11422552821953⟩,⟨false,11434751087388⟩⟩,
        ⟨⟨true,1081261697523⟩,⟨true,1079173246052⟩⟩,
        ⟨⟨false,104471877652⟩,⟨false,104763133850⟩⟩,
        ⟨⟨true,10359283767⟩,⟨true,10321798448⟩⟩, ⟨⟨false,1037141700⟩,⟨false,1041779525⟩⟩,
        ⟨⟨true,106235649⟩,⟨true,105674173⟩⟩, ⟨⟨false,10891818⟩,⟨false,10958999⟩⟩,
        ⟨⟨true,1141455⟩,⟨true,1133370⟩⟩, ⟨⟨false,118816⟩,⟨false,119921⟩⟩,
        ⟨⟨true,12763⟩,⟨true,12457⟩⟩, ⟨⟨false,1242⟩,⟨false,1452⟩⟩, ⟨⟨true,259⟩,⟨true,56⟩⟩], [
        ⟨⟨false,11475001238615⟩,⟨false,11487180412161⟩⟩,
        ⟨⟨true,1086446560181⟩,⟨true,1084355445899⟩⟩,
        ⟨⟨false,104992615636⟩,⟨false,105284590722⟩⟩,
        ⟨⟨true,10412462991⟩,⟨true,10374858739⟩⟩, ⟨⟨false,1042610856⟩,⟨false,1047265642⟩⟩,
        ⟨⟨true,106807062⟩,⟨true,106243331⟩⟩, ⟨⟨false,10951526⟩,⟨false,11018996⟩⟩,
        ⟨⟨true,1147791⟩,⟨true,1139675⟩⟩, ⟨⟨false,119488⟩,⟨false,120598⟩⟩,
        ⟨⟨true,12833⟩,⟨true,12532⟩⟩, ⟨⟨false,1249⟩,⟨false,1461⟩⟩, ⟨⟨true,259⟩,⟨true,57⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12259191085859⟩,⟨false,12271847960482⟩⟩, [
        ⟨⟨false,12205679593156⟩,⟨false,12218357245709⟩⟩,
        ⟨⟨true,1121957446237⟩,⟨true,1119791152806⟩⟩,
        ⟨⟨false,106591416123⟩,⟨false,106889583413⟩⟩,
        ⟨⟨true,10471055948⟩,⟨true,10433053802⟩⟩, ⟨⟨false,1043014685⟩,⟨false,1047688196⟩⟩,
        ⟨⟨true,106549722⟩,⟨true,105985868⟩⟩, ⟨⟨false,10908432⟩,⟨false,10975795⟩⟩,
        ⟨⟨true,1142380⟩,⟨true,1134236⟩⟩, ⟨⟨false,118839⟩,⟨false,119993⟩⟩,
        ⟨⟨true,12795⟩,⟨true,12441⟩⟩, ⟨⟨false,1226⟩,⟨false,1484⟩⟩, ⟨⟨true,291⟩,⟨true,40⟩⟩], [
        ⟨⟨false,12259191085859⟩,⟨false,12271847960482⟩⟩,
        ⟨⟨true,1127198099365⟩,⟨true,1125029153975⟩⟩,
        ⟨⟨false,107115099783⟩,⟨false,107413989592⟩⟩,
        ⟨⟨true,10524391938⟩,⟨true,10486270435⟩⟩, ⟨⟨false,1048492179⟩,⟨false,1053182690⟩⟩,
        ⟨⟨true,107121587⟩,⟨true,106555472⟩⟩, ⟨⟨false,10968161⟩,⟨false,11035818⟩⟩,
        ⟨⟨true,1148716⟩,⟨true,1140546⟩⟩, ⟨⟨false,119511⟩,⟨false,120670⟩⟩,
        ⟨⟨true,12865⟩,⟨true,12516⟩⟩, ⟨⟨false,1233⟩,⟨false,1493⟩⟩, ⟨⟨true,291⟩,⟨true,41⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12742376864222⟩,⟨false,12755256296221⟩⟩, [
        ⟨⟨false,12688517520864⟩,⟨false,12701418533626⟩⟩,
        ⟨⟨true,1140186745222⟩,⟨true,1137981249191⟩⟩,
        ⟨⟨false,107284697021⟩,⟨false,107585578162⟩⟩,
        ⟨⟨true,10497924603⟩,⟨true,10459769059⟩⟩, ⟨⟨false,1044054783⟩,⟨false,1048736270⟩⟩,
        ⟨⟨true,106591014⟩,⟨true,106026737⟩⟩, ⟨⟨false,10910031⟩,⟨false,10977457⟩⟩,
        ⟨⟨true,1142468⟩,⟨true,1134276⟩⟩, ⟨⟨false,118823⟩,⟨false,120025⟩⟩,
        ⟨⟨true,12827⟩,⟨true,12425⟩⟩, ⟨⟨false,1210⟩,⟨false,1516⟩⟩, ⟨⟨true,323⟩,⟨true,24⟩⟩], [
        ⟨⟨false,12742376864222⟩,⟨false,12755256296221⟩⟩,
        ⟨⟨true,1145440796382⟩,⟨true,1143232654479⟩⟩,
        ⟨⟨false,107808902542⟩,⟨false,108110506968⟩⟩,
        ⟨⟨true,10551281181⟩,⟨true,10513006201⟩⟩, ⟨⟨false,1049533088⟩,⟨false,1054231580⟩⟩,
        ⟨⟨true,107162910⟩,⟨true,106596373⟩⟩, ⟨⟨false,10969761⟩,⟨false,11037482⟩⟩,
        ⟨⟨true,1148804⟩,⟨true,1140586⟩⟩, ⟨⟨false,119495⟩,⟨false,120702⟩⟩,
        ⟨⟨true,12897⟩,⟨true,12500⟩⟩, ⟨⟨false,1217⟩,⟨false,1525⟩⟩, ⟨⟨true,323⟩,⟨true,25⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13037640501557⟩,⟨false,13050612088348⟩⟩, [
        ⟨⟨false,12983697466210⟩,⟨false,12996690938406⟩⟩,
        ⟨⟨true,1147114198471⟩,⟨true,1144888874483⟩⟩,
        ⟨⟨false,107451288074⟩,⟨false,107753093358⟩⟩,
        ⟨⟨true,10502085274⟩,⟨true,10463895263⟩⟩, ⟨⟨false,1044159347⟩,⟨false,1048842043⟩⟩,
        ⟨⟨true,106593776⟩,⟨true,106029419⟩⟩, ⟨⟨false,10910077⟩,⟨false,10977551⟩⟩,
        ⟨⟨true,1142500⟩,⟨true,1134260⟩⟩, ⟨⟨false,118807⟩,⟨false,120057⟩⟩,
        ⟨⟨true,12859⟩,⟨true,12409⟩⟩, ⟨⟨false,1194⟩,⟨false,1548⟩⟩, ⟨⟨true,355⟩,⟨true,8⟩⟩], [
        ⟨⟨false,13037640501557⟩,⟨false,13050612088348⟩⟩,
        ⟨⟨true,1152370320949⟩,⟨true,1150142352549⟩⟩,
        ⟨⟨false,107975546127⟩,⟨false,108278074816⟩⟩,
        ⟨⟨true,10555443219⟩,⟨true,10517133762⟩⟩, ⟨⟨false,1049637687⟩,⟨false,1054337389⟩⟩,
        ⟨⟨true,107165674⟩,⟨true,106599057⟩⟩, ⟨⟨false,10969807⟩,⟨false,11037576⟩⟩,
        ⟨⟨true,1148836⟩,⟨true,1140570⟩⟩, ⟨⟨false,119479⟩,⟨false,120734⟩⟩,
        ⟨⟨true,12929⟩,⟨true,12484⟩⟩, ⟨⟨false,1201⟩,⟨false,1557⟩⟩, ⟨⟨true,355⟩,⟨true,9⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13216581015813⟩,⟨false,13229581892168⟩⟩, [
        ⟨⟨false,13162629052690⟩,⟨false,13175651877488⟩⟩,
        ⟨⟨true,1148743974678⟩,⟨true,1146508385785⟩⟩,
        ⟨⟨false,107468974166⟩,⟨false,107770991000⟩⟩,
        ⟨⟨true,10502301720⟩,⟨true,10464107886⟩⟩, ⟨⟨false,1044162030⟩,⟨false,1048844828⟩⟩,
        ⟨⟨true,106593839⟩,⟨true,106029434⟩⟩, ⟨⟨false,10910061⟩,⟨false,10977583⟩⟩,
        ⟨⟨true,1142532⟩,⟨true,1134244⟩⟩, ⟨⟨false,118791⟩,⟨false,120089⟩⟩,
        ⟨⟨true,12891⟩,⟨true,12393⟩⟩, ⟨⟨false,1178⟩,⟨false,1580⟩⟩, ⟨⟨true,387⟩,⟨false,8⟩⟩], [
        ⟨⟨false,13216581015813⟩,⟨false,13229581892168⟩⟩,
        ⟨⟨true,1154000204426⟩,⟨true,1151761971122⟩⟩,
        ⟨⟨false,107993233575⟩,⟨false,108295973831⟩⟩,
        ⟨⟨true,10555659684⟩,⟨true,10517346403⟩⟩, ⟨⟨false,1049640371⟩,⟨false,1054340175⟩⟩,
        ⟨⟨true,107165737⟩,⟨true,106599072⟩⟩, ⟨⟨false,10969791⟩,⟨false,11037608⟩⟩,
        ⟨⟨true,1148868⟩,⟨true,1140554⟩⟩, ⟨⟨false,119463⟩,⟨false,120766⟩⟩,
        ⟨⟨true,12961⟩,⟨true,12468⟩⟩, ⟨⟨false,1185⟩,⟨false,1589⟩⟩, ⟨⟨true,387⟩,⟨false,7⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13324123507390⟩,⟨false,13337140986400⟩⟩, [
        ⟨⟨false,13270169067688⟩,⟨false,13283208520921⟩⟩,
        ⟨⟨true,1148171414420⟩,⟨true,1145929847863⟩⟩,
        ⟨⟨false,107473865657⟩,⟨false,107775954062⟩⟩,
        ⟨⟨true,10502254703⟩,⟨true,10464059858⟩⟩, ⟨⟨false,1044162496⟩,⟨false,1048845353⟩⟩,
        ⟨⟨true,106593854⟩,⟨true,106029401⟩⟩, ⟨⟨false,10910045⟩,⟨false,10977615⟩⟩,
        ⟨⟨true,1142549⟩,⟨true,1134213⟩⟩, ⟨⟨false,118775⟩,⟨false,120121⟩⟩,
        ⟨⟨true,12908⟩,⟨true,12362⟩⟩, ⟨⟨false,1162⟩,⟨false,1612⟩⟩, ⟨⟨true,404⟩,⟨false,39⟩⟩], [
        ⟨⟨false,13324123507390⟩,⟨false,13337140986400⟩⟩,
        ⟨⟨true,1153427620303⟩,⟨true,1151183409545⟩⟩,
        ⟨⟨false,107998125310⟩,⟨false,108300937140⟩⟩,
        ⟨⟨true,10555612665⟩,⟨true,10517298371⟩⟩, ⟨⟨false,1049640837⟩,⟨false,1054340700⟩⟩,
        ⟨⟨true,107165752⟩,⟨true,106599039⟩⟩, ⟨⟨false,10969775⟩,⟨false,11037640⟩⟩,
        ⟨⟨true,1148885⟩,⟨true,1140523⟩⟩, ⟨⟨false,119447⟩,⟨false,120798⟩⟩,
        ⟨⟨true,12978⟩,⟨true,12437⟩⟩, ⟨⟨false,1169⟩,⟨false,1621⟩⟩, ⟨⟨true,404⟩,⟨false,38⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13388217605706⟩,⟨false,13401255119451⟩⟩, [
        ⟨⟨false,13334249935548⟩,⟨false,13347309491240⟩⟩,
        ⟨⟨true,1146900596470⟩,⟨true,1144655015397⟩⟩,
        ⟨⟨false,107500181333⟩,⟨false,107802418448⟩⟩,
        ⟨⟨true,10501687970⟩,⟨true,10463488352⟩⟩, ⟨⟨false,1044175113⟩,⟨false,1048858145⟩⟩,
        ⟨⟨true,106593588⟩,⟨true,106029084⟩⟩, ⟨⟨false,10910031⟩,⟨false,10977649⟩⟩,
        ⟨⟨true,1142565⟩,⟨true,1134181⟩⟩, ⟨⟨false,118759⟩,⟨false,120153⟩⟩,
        ⟨⟨true,12924⟩,⟨true,12330⟩⟩, ⟨⟨false,1146⟩,⟨false,1644⟩⟩, ⟨⟨true,420⟩,⟨false,71⟩⟩], [
        ⟨⟨false,13388217605706⟩,⟨false,13401255119451⟩⟩,
        ⟨⟨true,1152156517379⟩,⟨true,1149908292866⟩⟩,
        ⟨⟨false,108024447337⟩,⟨false,108327407878⟩⟩,
        ⟨⟨true,10555045785⟩,⟨true,10516726718⟩⟩, ⟨⟨false,1049653457⟩,⟨false,1054353496⟩⟩,
        ⟨⟨true,107165486⟩,⟨true,106598722⟩⟩, ⟨⟨false,10969761⟩,⟨false,11037674⟩⟩,
        ⟨⟨true,1148901⟩,⟨true,1140491⟩⟩, ⟨⟨false,119431⟩,⟨false,120830⟩⟩,
        ⟨⟨true,12994⟩,⟨true,12405⟩⟩, ⟨⟨false,1153⟩,⟨false,1653⟩⟩, ⟨⟨true,420⟩,⟨false,70⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13426101789551⟩,⟨false,13439157306109⟩⟩, [
        ⟨⟨false,13372111279557⟩,⟨false,13385188907874⟩⟩,
        ⟨⟨true,1145597558877⟩,⟨true,1143349164739⟩⟩,
        ⟨⟨false,107545688717⟩,⟨false,107848101764⟩⟩,
        ⟨⟨true,10500075612⟩,⟨true,10461867152⟩⟩, ⟨⟨false,1044233014⟩,⟨false,1048916499⟩⟩,
        ⟨⟨true,106591504⟩,⟨true,106026934⟩⟩, ⟨⟨false,10910085⟩,⟨false,10977752⟩⟩,
        ⟨⟨true,1142581⟩,⟨true,1134149⟩⟩, ⟨⟨false,118743⟩,⟨false,120185⟩⟩,
        ⟨⟨true,12940⟩,⟨true,12298⟩⟩, ⟨⟨false,1130⟩,⟨false,1676⟩⟩, ⟨⟨true,436⟩,⟨false,103⟩⟩], [
        ⟨⟨false,13426101789551⟩,⟨false,13439157306109⟩⟩,
        ⟨⟨true,1150852670616⟩,⟨true,1148601634078⟩⟩,
        ⟨⟨false,108069983789⟩,⟨false,108373120273⟩⟩,
        ⟨⟨true,10553432368⟩,⟨true,10515104457⟩⟩, ⟨⟨false,1049711398⟩,⟨false,1054411890⟩⟩,
        ⟨⟨true,107163401⟩,⟨true,106596568⟩⟩, ⟨⟨false,10969815⟩,⟨false,11037777⟩⟩,
        ⟨⟨true,1148917⟩,⟨true,1140459⟩⟩, ⟨⟨false,119415⟩,⟨false,120862⟩⟩,
        ⟨⟨true,13010⟩,⟨true,12373⟩⟩, ⟨⟨false,1137⟩,⟨false,1685⟩⟩, ⟨⟨true,436⟩,⟨false,102⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13448309294774⟩,⟨false,13461379074211⟩⟩, [
        ⟨⟨false,13394291791414⟩,⟨false,13407383737668⟩⟩,
        ⟨⟨true,1144508999009⟩,⟨true,1142258591336⟩⟩,
        ⟨⟨false,107599501461⟩,⟨false,107902085013⟩⟩,
        ⟨⟨true,10497395900⟩,⟨true,10459175560⟩⟩, ⟨⟨false,1044367398⟩,⟨false,1049051683⟩⟩,
        ⟨⟨true,106584739⟩,⟨true,106020074⟩⟩, ⟨⟨false,10910404⟩,⟨false,10978126⟩⟩,
        ⟨⟨true,1142589⟩,⟨true,1134108⟩⟩, ⟨⟨false,118727⟩,⟨false,120217⟩⟩,
        ⟨⟨true,12956⟩,⟨true,12266⟩⟩, ⟨⟨false,1114⟩,⟨false,1708⟩⟩, ⟨⟨true,452⟩,⟨false,135⟩⟩], [
        ⟨⟨false,13448309294774⟩,⟨false,13461379074211⟩⟩,
        ⟨⟨true,1149762766618⟩,⟨true,1147509717454⟩⟩,
        ⟨⟨false,108123863955⟩,⟨false,108427170971⟩⟩,
        ⟨⟨true,10550749248⟩,⟨true,10512409454⟩⟩, ⟨⟨false,1049845956⟩,⟨false,1054547248⟩⟩,
        ⟨⟨true,107156627⟩,⟨true,106589702⟩⟩, ⟨⟨false,10970135⟩,⟨false,11038153⟩⟩,
        ⟨⟨true,1148925⟩,⟨true,1140418⟩⟩, ⟨⟨false,119399⟩,⟨false,120894⟩⟩,
        ⟨⟨true,13026⟩,⟨true,12341⟩⟩, ⟨⟨false,1121⟩,⟨false,1717⟩⟩, ⟨⟨true,452⟩,⟨false,134⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13461219809378⟩,⟨false,13474300094493⟩⟩, [
        ⟨⟨false,13407175875488⟩,⟨false,13420278364158⟩⟩,
        ⟨⟨true,1143686815604⟩,⟨true,1141434940258⟩⟩,
        ⟨⟨false,107652195675⟩,⟨false,107954929524⟩⟩,
        ⟨⟨true,10494003882⟩,⟨true,10455770263⟩⟩, ⟨⟨false,1044586687⟩,⟨false,1049272090⟩⟩,
        ⟨⟨true,106570522⟩,⟨true,106005724⟩⟩, ⟨⟨false,10911309⟩,⟨false,10979088⟩⟩,
        ⟨⟨true,1142552⟩,⟨true,1134023⟩⟩, ⟨⟨false,118711⟩,⟨false,120249⟩⟩,
        ⟨⟨true,12972⟩,⟨true,12234⟩⟩, ⟨⟨false,1098⟩,⟨false,1740⟩⟩, ⟨⟨true,468⟩,⟨false,167⟩⟩], [
        ⟨⟨false,13461219809378⟩,⟨false,13474300094493⟩⟩,
        ⟨⟨true,1148938881798⟩,⟨true,1146684365568⟩⟩,
        ⟨⟨false,108176668169⟩,⟨false,108480125564⟩⟩,
        ⟨⟨true,10547350090⟩,⟨true,10508997001⟩⟩, ⟨⟨false,1050065710⟩,⟨false,1054768123⟩⟩,
        ⟨⟨true,107142379⟩,⟨true,106575323⟩⟩, ⟨⟨false,10971040⟩,⟨false,11039115⟩⟩,
        ⟨⟨true,1148888⟩,⟨true,1140333⟩⟩, ⟨⟨false,119383⟩,⟨false,120926⟩⟩,
        ⟨⟨true,13042⟩,⟨true,12309⟩⟩, ⟨⟨false,1105⟩,⟨false,1749⟩⟩, ⟨⟨true,468⟩,⟨false,166⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13468663516469⟩,⟨false,13481751168147⟩⟩, [
        ⟨⟨false,13414596501534⟩,⟨false,13427706377716⟩⟩,
        ⟨⟨true,1143103367662⟩,⟨true,1140850425126⟩⟩,
        ⟨⟨false,107698202030⟩,⟨false,108001060766⟩⟩,
        ⟨⟨true,10490365638⟩,⟨true,10452118765⟩⟩, ⟨⟨false,1044875233⟩,⟨false,1049561976⟩⟩,
        ⟨⟨true,106547592⟩,⟨true,105982621⟩⟩, ⟨⟨false,10913116⟩,⟨false,10980953⟩⟩,
        ⟨⟨true,1142428⟩,⟨true,1133851⟩⟩, ⟨⟨false,118697⟩,⟨false,120283⟩⟩,
        ⟨⟨true,12988⟩,⟨true,12202⟩⟩, ⟨⟨false,1082⟩,⟨false,1772⟩⟩, ⟨⟨true,484⟩,⟨false,199⟩⟩], [
        ⟨⟨false,13468663516469⟩,⟨false,13481751168147⟩⟩,
        ⟨⟨true,1148353608516⟩,⟨true,1146098025154⟩⟩,
        ⟨⟨false,108222819291⟩,⟨false,108526401713⟩⟩,
        ⟨⟨true,10543700330⟩,⟨true,10505333965⟩⟩, ⟨⟨false,1050355175⟩,⟨false,1055058930⟩⟩,
        ⟨⟨true,107119376⟩,⟨true,106552147⟩⟩, ⟨⟨false,10972854⟩,⟨false,11040987⟩⟩,
        ⟨⟨true,1148764⟩,⟨true,1140161⟩⟩, ⟨⟨false,119369⟩,⟨false,120960⟩⟩,
        ⟨⟨true,13058⟩,⟨true,12277⟩⟩, ⟨⟨false,1089⟩,⟨false,1781⟩⟩, ⟨⟨true,484⟩,⟨false,198⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13472919862600⟩,⟨false,13486012494096⟩⟩, [
        ⟨⟨false,13418834210425⟩,⟨false,13431949076134⟩⟩,
        ⟨⟨true,1142707095534⟩,⟨true,1140453391165⟩⟩,
        ⟨⟨false,107735334623⟩,⟨false,108038293141⟩⟩,
        ⟨⟨true,10486878986⟩,⟨true,10448619843⟩⟩, ⟨⟨false,1045203294⟩,⟨false,1049891486⟩⟩,
        ⟨⟨true,106516681⟩,⟨true,105951505⟩⟩, ⟨⟨false,10916015⟩,⟨false,10983918⟩⟩,
        ⟨⟨true,1142175⟩,⟨true,1133548⟩⟩, ⟨⟨false,118700⟩,⟨false,120334⟩⟩,
        ⟨⟨true,13004⟩,⟨true,12170⟩⟩, ⟨⟨false,1066⟩,⟨false,1804⟩⟩, ⟨⟨true,500⟩,⟨false,231⟩⟩], [
        ⟨⟨false,13472919862600⟩,⟨false,13486012494096⟩⟩,
        ⟨⟨true,1147955586340⟩,⟨true,1145699240692⟩⟩,
        ⟨⟨false,108260116555⟩,⟨false,108563798937⟩⟩,
        ⟨⟨true,10540198152⟩,⟨true,10501819486⟩⟩, ⟨⟨false,1050684702⟩,⟨false,1055389912⟩⟩,
        ⟨⟨true,107088325⟩,⟨true,106520890⟩⟩, ⟨⟨false,10975766⟩,⟨false,11043964⟩⟩,
        ⟨⟨true,1148510⟩,⟨true,1139857⟩⟩, ⟨⟨false,119372⟩,⟨false,121011⟩⟩,
        ⟨⟨true,13074⟩,⟨true,12245⟩⟩, ⟨⟨false,1073⟩,⟨false,1813⟩⟩, ⟨⟨true,500⟩,⟨false,230⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13475333580660⟩,⟨false,13488429482143⟩⟩, [
        ⟨⟨false,13421233727568⟩,⟨false,13434351865910⟩⟩,
        ⟨⟨true,1142446818653⟩,⟨true,1140192581831⟩⟩,
        ⟨⟨false,107763610919⟩,⟨false,108066646939⟩⟩,
        ⟨⟨true,10483802323⟩,⟨true,10445532468⟩⟩, ⟨⟨false,1045538566⟩,⟨false,1050228206⟩⟩,
        ⟨⟨true,106480105⟩,⟨true,105914705⟩⟩, ⟨⟨false,10919992⟩,⟨false,10987966⟩⟩,
        ⟨⟨true,1141759⟩,⟨true,1133084⟩⟩, ⟨⟨false,118724⟩,⟨false,120406⟩⟩,
        ⟨⟨true,13020⟩,⟨true,12138⟩⟩, ⟨⟨false,1050⟩,⟨false,1836⟩⟩, ⟨⟨true,516⟩,⟨false,263⟩⟩], [
        ⟨⟨false,13475333580660⟩,⟨false,13488429482143⟩⟩,
        ⟨⟨true,1147693764261⟩,⟨true,1145436885353⟩⟩,
        ⟨⟨false,108288561245⟩,⟨false,108592321342⟩⟩,
        ⟨⟨true,10537103109⟩,⟨true,10498713694⟩⟩, ⟨⟨false,1051021982⟩,⟨false,1055728649⟩⟩,
        ⟨⟨true,107051532⟩,⟨true,106483868⟩⟩, ⟨⟨false,10979767⟩,⟨false,11048036⟩⟩,
        ⟨⟨true,1148094⟩,⟨true,1139388⟩⟩, ⟨⟨false,119396⟩,⟨false,121083⟩⟩,
        ⟨⟨true,13090⟩,⟨true,12213⟩⟩, ⟨⟨false,1057⟩,⟨false,1845⟩⟩, ⟨⟨true,516⟩,⟨false,262⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,883536129463⟩,⟨false,893353197568⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,883536129463⟩,⟨false,893353197568⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z101B0
