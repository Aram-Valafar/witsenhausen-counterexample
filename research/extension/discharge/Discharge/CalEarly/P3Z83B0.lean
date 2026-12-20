import Discharge.CalEarly.P3Z83D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z83B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z83D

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

private def midA : Iv := ⟨⟨false,22672649904605⟩,⟨false,22674688524712⟩⟩
private def halfA : Iv := ⟨⟨false,4014713739057⟩,⟨false,4014777019939⟩⟩
private def midB : Iv := ⟨⟨false,30729709436039⟩,⟨false,30730760386533⟩⟩
private def halfB : Iv := ⟨⟨false,4041294841883⟩,⟨false,4042345792377⟩⟩
private def midDiff : Iv := ⟨⟨true,8057059531437⟩,⟨true,8056071861820⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140387981222⟩,⟨true,4140331725136⟩⟩,
    ⟨⟨false,132042412521⟩,⟨false,132043338216⟩⟩, ⟨⟨false,1179201793⟩,⟨false,1179292664⟩⟩,
    ⟨⟨true,13614117⟩,⟨true,13613987⟩⟩, ⟨⟨true,1047302⟩,⟨true,1047208⟩⟩,
    ⟨⟨false,10898⟩,⟨false,10902⟩⟩, ⟨⟨false,1361⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140333527869⟩,⟨false,4140386214347⟩⟩,
    ⟨⟨false,128292623669⟩,⟨false,128328636906⟩⟩, ⟨⟨false,1390680031⟩,⟨false,1391350714⟩⟩,
    ⟨⟨true,11239651⟩,⟨true,11226982⟩⟩, ⟨⟨true,1187893⟩,⟨true,1186619⟩⟩,
    ⟨⟨false,4151⟩,⟨false,4175⟩⟩, ⟨⟨false,1727⟩,⟨false,1737⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1837291185846⟩,⟨false,1837896065593⟩⟩, [
        ⟨⟨false,1825758967944⟩,⟨false,1826369986183⟩⟩,
        ⟨⟨true,204815980048⟩,⟨true,204646959946⟩⟩,
        ⟨⟨false,22970173285⟩,⟨false,23000661690⟩⟩, ⟨⟨true,2586505050⟩,⟨true,2581757317⟩⟩,
        ⟨⟨false,290571394⟩,⟨false,291257443⟩⟩, ⟨⟨true,32841643⟩,⟨true,32746863⟩⟩,
        ⟨⟨false,3695359⟩,⟨false,3708097⟩⟩, ⟨⟨true,419236⟩,⟨true,417537⟩⟩,
        ⟨⟨false,47224⟩,⟨false,47473⟩⟩, ⟨⟨true,5403⟩,⟨true,5328⟩⟩,
        ⟨⟨false,582⟩,⟨false,634⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1837291185846⟩,⟨false,1837896065593⟩⟩,
        ⟨⟨true,206112140049⟩,⟨true,205943146229⟩⟩,
        ⟨⟨false,23116057511⟩,⟨false,23146619122⟩⟩, ⟨⟨true,2602963078⟩,⟨true,2598198339⟩⟩,
        ⟨⟨false,292426724⟩,⟨false,293115699⟩⟩, ⟨⟨true,33051734⟩,⟨true,32956503⟩⟩,
        ⟨⟨false,3719079⟩,⟨false,3731875⟩⟩, ⟨⟨true,421933⟩,⟨true,420222⟩⟩,
        ⟨⟨false,47529⟩,⟨false,47779⟩⟩, ⟨⟨true,5437⟩,⟨true,5365⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3174218750966⟩,⟨false,3175212943653⟩⟩, [
        ⟨⟨false,3156319838057⟩,⟨false,3157324575294⟩⟩,
        ⟨⟨true,334746708504⟩,⟨true,334466071205⟩⟩,
        ⟨⟨false,35659478977⟩,⟨false,35708201020⟩⟩, ⟨⟨true,3831603751⟩,⟨true,3824336722⟩⟩,
        ⟨⟨false,412466871⟩,⟨false,413473716⟩⟩, ⟨⟨true,44859481⟩,⟨true,44725747⟩⟩,
        ⟨⟨false,4874574⟩,⟨false,4891923⟩⟩, ⟨⟨true,536064⟩,⟨true,533801⟩⟩,
        ⟨⟨false,58691⟩,⟨false,59039⟩⟩, ⟨⟨true,6570⟩,⟨true,6439⟩⟩,
        ⟨⟨false,671⟩,⟨false,771⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3174218750966⟩,⟨false,3175212943653⟩⟩,
        ⟨⟨true,336666258635⟩,⟨true,336385710336⟩⟩,
        ⟨⟨false,35866523616⟩,⟨false,35915349691⟩⟩, ⟨⟨true,3854078919⟩,⟨true,3846788137⟩⟩,
        ⟨⟨false,414913887⟩,⟨false,415924693⟩⟩, ⟨⟨true,45128060⟩,⟨true,44993733⟩⟩,
        ⟨⟨false,4904061⟩,⟨false,4921480⟩⟩, ⟨⟨true,539331⟩,⟨true,537059⟩⟩,
        ⟨⟨false,59051⟩,⟨false,59399⟩⟩, ⟨⟨true,6609⟩,⟨true,6482⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4138983239506⟩,⟨false,4140221732611⟩⟩, [
        ⟨⟨false,4117756187486⟩,⟨false,4119008201863⟩⟩,
        ⟨⟨true,414595959841⟩,⟨true,414241937596⟩⟩,
        ⟨⟨false,42295871397⟩,⟨false,42355215366⟩⟩, ⟨⟨true,4386337405⟩,⟨true,4377797734⟩⟩,
        ⟨⟨false,458738868⟩,⟨false,459885326⟩⟩, ⟨⟨true,48752026⟩,⟨true,48603708⟩⟩,
        ⟨⟨false,5200337⟩,⟨false,5219189⟩⟩, ⟨⟨true,563655⟩,⟨true,561218⟩⟩,
        ⟨⟨false,60983⟩,⟨false,61393⟩⟩, ⟨⟨true,6791⟩,⟨true,6611⟩⟩,
        ⟨⟨false,663⟩,⟨false,812⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4138983239506⟩,⟨false,4140221732611⟩⟩,
        ⟨⟨true,416793017873⟩,⟨true,416439138326⟩⟩,
        ⟨⟨false,42526121682⟩,⟨false,42585581871⟩⟩, ⟨⟨true,4410759863⟩,⟨true,4402193990⟩⟩,
        ⟨⟨false,461349266⟩,⟨false,462500014⟩⟩, ⟨⟨true,49034401⟩,⟨true,48885450⟩⟩,
        ⟨⟨false,5230986⟩,⟨false,5249912⟩⟩, ⟨⟨true,567022⟩,⟨true,564572⟩⟩,
        ⟨⟨false,61352⟩,⟨false,61761⟩⟩, ⟨⟨true,6832⟩,⟨true,6654⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4829411064714⟩,⟨false,4830798202145⟩⟩, [
        ⟨⟨false,4806566234146⟩,⟨false,4807968780719⟩⟩,
        ⟨⟨true,461699847303⟩,⟨true,461297656262⟩⟩,
        ⟨⟨false,45522703206⟩,⟨false,45588031104⟩⟩, ⟨⟨true,4609045547⟩,⟨true,4599903700⟩⟩,
        ⟨⟨false,474082437⟩,⟨false,475284069⟩⟩, ⟨⟨true,49820566⟩,⟨true,49667429⟩⟩,
        ⟨⟨false,5274319⟩,⟨false,5293609⟩⟩, ⟨⟨true,568875⟩,⟨true,566361⟩⟩,
        ⟨⟨false,61321⟩,⟨false,61782⟩⟩, ⟨⟨true,6840⟩,⟨true,6612⟩⟩,
        ⟨⟨false,647⟩,⟨false,844⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4829411064714⟩,⟨false,4830798202145⟩⟩,
        ⟨⟨true,464008225155⟩,⟨true,463606210816⟩⟩,
        ⟨⟨false,45760646106⟩,⟨false,45826094698⟩⟩, ⟨⟨true,4634002117⟩,⟨true,4624833270⟩⟩,
        ⟨⟨false,476729936⟩,⟨false,477935950⟩⟩, ⟨⟨true,50105541⟩,⟨true,49951758⟩⟩,
        ⟨⟨false,5305151⟩,⟨false,5324516⟩⟩, ⟨⟨true,572254⟩,⟨true,569727⟩⟩,
        ⟨⟨false,61690⟩,⟨false,62151⟩⟩, ⟨⟨true,6881⟩,⟨true,6655⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5319414140498⟩,⟨false,5320888209545⟩⟩, [
        ⟨⟨false,5295860598847⟩,⟨false,5297351185313⟩⟩,
        ⟨⟨true,487949814611⟩,⟨true,487515987953⟩⟩,
        ⟨⟨false,46936362009⟩,⟨false,47004902563⟩⟩, ⟨⟨true,4685990003⟩,⟨true,4676589080⟩⟩,
        ⟨⟨false,478266670⟩,⟨false,479487258⟩⟩, ⟨⟨true,50051485⟩,⟨true,49897002⟩⟩,
        ⟨⟨false,5286968⟩,⟨false,5306379⟩⟩, ⟨⟨true,569605⟩,⟨true,567039⟩⟩,
        ⟨⟨false,61336⟩,⟨false,61845⟩⟩, ⟨⟨true,6872⟩,⟨true,6596⟩⟩,
        ⟨⟨false,631⟩,⟨false,876⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5319414140498⟩,⟨false,5320888209545⟩⟩,
        ⟨⟨true,490296620107⟩,⟨true,489862987292⟩⟩,
        ⟨⟨false,47176402604⟩,⟨false,47245065344⟩⟩, ⟨⟨true,4711061895⟩,⟨true,4701633750⟩⟩,
        ⟨⟨false,480920516⟩,⟨false,482145511⟩⟩, ⟨⟨true,50336813⟩,⟨true,50181683⟩⟩,
        ⟨⟨false,5317818⟩,⟨false,5337308⟩⟩, ⟨⟨true,572986⟩,⟨true,570407⟩⟩,
        ⟨⟨false,61705⟩,⟨false,62214⟩⟩, ⟨⟨true,6913⟩,⟨true,6639⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5664290058804⟩,⟨false,5665812263768⟩⟩, [
        ⟨⟨false,5640473413215⟩,⟨false,5642012718963⟩⟩,
        ⟨⟨true,501336295744⟩,⟨true,500881617980⟩⟩,
        ⟨⟨false,47460978314⟩,⟨false,47531116166⟩⟩, ⟨⟨true,4706913137⟩,⟨true,4697416474⟩⟩,
        ⟨⟨false,479102391⟩,⟨false,480328202⟩⟩, ⟨⟨true,50085638⟩,⟨true,49930856⟩⟩,
        ⟨⟨false,5288331⟩,⟨false,5307802⟩⟩, ⟨⟨true,569688⟩,⟨true,567071⟩⟩,
        ⟨⟨false,61320⟩,⟨false,61877⟩⟩, ⟨⟨true,6904⟩,⟨true,6580⟩⟩,
        ⟨⟨false,615⟩,⟨false,908⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5664290058804⟩,⟨false,5665812263768⟩⟩,
        ⟨⟨true,503693539818⟩,⟨true,503239062471⟩⟩,
        ⟨⟨false,47701438035⟩,⟨false,47771698498⟩⟩, ⟨⟨true,4732002057⟩,⟨true,4722478130⟩⟩,
        ⟨⟨false,481756933⟩,⟨false,482987155⟩⟩, ⟨⟨true,50370997⟩,⟨true,50215567⟩⟩,
        ⟨⟨false,5319183⟩,⟨false,5338732⟩⟩, ⟨⟨true,573069⟩,⟨true,570439⟩⟩,
        ⟨⟨false,61689⟩,⟨false,62246⟩⟩, ⟨⟨true,6945⟩,⟨true,6623⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5905009117369⟩,⟨false,5906555824148⟩⟩, [
        ⟨⟨false,5881121140245⟩,⟨false,5882685200171⟩⟩,
        ⟨⟨true,507105583268⟩,⟨true,506637071341⟩⟩,
        ⟨⟨false,47603023033⟩,⟨false,47673845784⟩⟩, ⟨⟨true,4710544636⟩,⟨true,4701021420⟩⟩,
        ⟨⟨false,479196099⟩,⟨false,480422885⟩⟩, ⟨⟨true,50088177⟩,⟨true,49933322⟩⟩,
        ⟨⟨false,5288374⟩,⟨false,5307893⟩⟩, ⟨⟨true,569720⟩,⟨true,567055⟩⟩,
        ⟨⟨false,61304⟩,⟨false,61909⟩⟩, ⟨⟨true,6936⟩,⟨true,6564⟩⟩,
        ⟨⟨false,599⟩,⟨false,940⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5905009117369⟩,⟨false,5906555824148⟩⟩,
        ⟨⟨true,509464636004⟩,⟨true,508996326001⟩⟩,
        ⟨⟨false,47843529811⟩,⟨false,47914475271⟩⟩, ⟨⟨true,4735634809⟩,⟨true,4726084323⟩⟩,
        ⟨⟨false,481850677⟩,⟨false,483081875⟩⟩, ⟨⟨true,50373537⟩,⟨true,50218035⟩⟩,
        ⟨⟨false,5319226⟩,⟨false,5338823⟩⟩, ⟨⟨true,573101⟩,⟨true,570423⟩⟩,
        ⟨⟨false,61673⟩,⟨false,62278⟩⟩, ⟨⟨true,6977⟩,⟨true,6607⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6071634678299⟩,⟨false,6073192056503⟩⟩, [
        ⟨⟨false,6047738369716⟩,⟨false,6049313160644⟩⟩,
        ⟨⟨true,508611158681⟩,⟨true,508133381967⟩⟩,
        ⟨⟨false,47619529970⟩,⟨false,47690544245⟩⟩, ⟨⟨true,4710749739⟩,⟨true,4701223016⟩⟩,
        ⟨⟨false,479198690⟩,⟨false,480425574⟩⟩, ⟨⟨true,50088240⟩,⟨true,49933336⟩⟩,
        ⟨⟨false,5288358⟩,⟨false,5307925⟩⟩, ⟨⟨true,569752⟩,⟨true,567039⟩⟩,
        ⟨⟨false,61288⟩,⟨false,61941⟩⟩, ⟨⟨true,6968⟩,⟨true,6548⟩⟩,
        ⟨⟨false,583⟩,⟨false,972⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6071634678299⟩,⟨false,6073192056503⟩⟩,
        ⟨⟨true,510970313086⟩,⟨true,510492738311⟩⟩,
        ⟨⟨false,47860038068⟩,⟨false,47931175054⟩⟩, ⟨⟨true,4735839931⟩,⟨true,4726285936⟩⟩,
        ⟨⟨false,481853268⟩,⟨false,483084565⟩⟩, ⟨⟨true,50373600⟩,⟨true,50218049⟩⟩,
        ⟨⟨false,5319210⟩,⟨false,5338855⟩⟩, ⟨⟨true,573133⟩,⟨true,570407⟩⟩,
        ⟨⟨false,61657⟩,⟨false,62310⟩⟩, ⟨⟨true,7009⟩,⟨true,6591⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6186014182321⟩,⟨false,6187578843572⟩⟩, [
        ⟨⟨false,6162114735868⟩,⟨false,6163696839911⟩⟩,
        ⟨⟨true,507928547015⟩,⟨true,507444482662⟩⟩,
        ⟨⟨false,47625733296⟩,⟨false,47696831945⟩⟩, ⟨⟨true,4710686106⟩,⟨true,4701158108⟩⟩,
        ⟨⟨false,479199372⟩,⟨false,480426314⟩⟩, ⟨⟨true,50088253⟩,⟨true,49933301⟩⟩,
        ⟨⟨false,5288342⟩,⟨false,5307957⟩⟩, ⟨⟨true,569769⟩,⟨true,567008⟩⟩,
        ⟨⟨false,61272⟩,⟨false,61973⟩⟩, ⟨⟨true,6985⟩,⟨true,6517⟩⟩,
        ⟨⟨false,567⟩,⟨false,1004⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6186014182321⟩,⟨false,6187578843572⟩⟩,
        ⟨⟨true,510287669139⟩,⟨true,509803807018⟩⟩,
        ⟨⟨false,47866241748⟩,⟨false,47937463111⟩⟩, ⟨⟨true,4735776295⟩,⟨true,4726221023⟩⟩,
        ⟨⟨false,481853950⟩,⟨false,483085305⟩⟩, ⟨⟨true,50373613⟩,⟨true,50218014⟩⟩,
        ⟨⟨false,5319194⟩,⟨false,5338887⟩⟩, ⟨⟨true,573150⟩,⟨true,570376⟩⟩,
        ⟨⟨false,61641⟩,⟨false,62342⟩⟩, ⟨⟨true,7026⟩,⟨true,6560⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6263876820288⟩,⟨false,6265449720511⟩⟩, [
        ⟨⟨false,6239959324035⟩,⟨false,6241549750240⟩⟩,
        ⟨⟨true,506290768902⟩,⟨true,505802374740⟩⟩,
        ⟨⟨false,47661658150⟩,⟨false,47732930237⟩⟩, ⟨⟨true,4709867927⟩,⟨true,4700333882⟩⟩,
        ⟨⟨false,479218618⟩,⟨false,480445778⟩⟩, ⟨⟨true,50087811⟩,⟨true,49932808⟩⟩,
        ⟨⟨false,5288332⟩,⟨false,5307995⟩⟩, ⟨⟨true,569785⟩,⟨true,566976⟩⟩,
        ⟨⟨false,61256⟩,⟨false,62005⟩⟩, ⟨⟨true,7001⟩,⟨true,6485⟩⟩,
        ⟨⟨false,551⟩,⟨false,1036⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6263876820288⟩,⟨false,6265449720511⟩⟩,
        ⟨⟨true,508649479823⟩,⟨true,508161288985⟩⟩,
        ⟨⟨false,47902176281⟩,⟨false,47973571083⟩⟩, ⟨⟨true,4734957881⟩,⟨true,4725396562⟩⟩,
        ⟨⟨false,481873202⟩,⟨false,483104774⟩⟩, ⟨⟨true,50373171⟩,⟨true,50217520⟩⟩,
        ⟨⟨false,5319184⟩,⟨false,5338925⟩⟩, ⟨⟨true,573166⟩,⟨true,570344⟩⟩,
        ⟨⟨false,61625⟩,⟨false,62374⟩⟩, ⟨⟨true,7042⟩,⟨true,6528⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6316441436772⟩,⟨false,6318022130491⟩⟩, [
        ⟨⟨false,6292488955991⟩,⟨false,6294087272195⟩⟩,
        ⟨⟨true,504390437412⟩,⟨true,503899025806⟩⟩,
        ⟨⟨false,47731402467⟩,⟨false,47802881930⟩⟩, ⟨⟨true,4707272139⟩,⟨true,4697726771⟩⟩,
        ⟨⟨false,479316509⟩,⟨false,480544284⟩⟩, ⟨⟨true,50084094⟩,⟨true,49929015⟩⟩,
        ⟨⟨false,5288453⟩,⟨false,5308164⟩⟩, ⟨⟨true,569801⟩,⟨true,566944⟩⟩,
        ⟨⟨false,61240⟩,⟨false,62037⟩⟩, ⟨⟨true,7017⟩,⟨true,6453⟩⟩,
        ⟨⟨false,535⟩,⟨false,1068⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6316441436772⟩,⟨false,6318022130491⟩⟩,
        ⟨⟨true,506747846257⟩,⟨true,506256639747⟩⟩,
        ⟨⟨false,47971969718⟩,⟨false,48043571890⟩⟩, ⟨⟨true,4732360218⟩,⟨true,4722787570⟩⟩,
        ⟨⟨false,481971167⟩,⟨false,483203351⟩⟩, ⟨⟨true,50369452⟩,⟨true,50213725⟩⟩,
        ⟨⟨false,5319305⟩,⟨false,5339094⟩⟩, ⟨⟨true,573182⟩,⟨true,570312⟩⟩,
        ⟨⟨false,61609⟩,⟨false,62406⟩⟩, ⟨⟨true,7058⟩,⟨true,6496⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6351633227645⟩,⟨false,6353220643955⟩⟩, [
        ⟨⟨false,6327633895513⟩,⟨false,6329239023347⟩⟩,
        ⟨⟨true,502584713502⟩,⟨true,502091177201⟩⟩,
        ⟨⟨false,47824849615⟩,⟨false,47896533979⟩⟩, ⟨⟨true,4702401378⟩,⟨true,4692840657⟩⟩,
        ⟨⟨false,479572157⟩,⟨false,480801023⟩⟩, ⟨⟨true,50070606⟩,⟨true,49915409⟩⟩,
        ⟨⟨false,5289149⟩,⟨false,5308911⟩⟩, ⟨⟨true,569786⟩,⟨true,566881⟩⟩,
        ⟨⟨false,61224⟩,⟨false,62069⟩⟩, ⟨⟨true,7033⟩,⟨true,6421⟩⟩,
        ⟨⟨false,519⟩,⟨false,1100⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6351633227645⟩,⟨false,6353220643955⟩⟩,
        ⟨⟨true,504939680409⟩,⟨true,504446351259⟩⟩,
        ⟨⟨false,48065545047⟩,⟨false,48137352129⟩⟩, ⟨⟨true,4727482679⟩,⟨true,4717894676⟩⟩,
        ⟨⟨false,482227177⟩,⟨false,483460451⟩⟩, ⟨⟨true,50355945⟩,⟨true,50200100⟩⟩,
        ⟨⟨false,5320002⟩,⟨false,5339842⟩⟩, ⟨⟨true,573167⟩,⟨true,570249⟩⟩,
        ⟨⟨false,61593⟩,⟨false,62438⟩⟩, ⟨⟨true,7074⟩,⟨true,6464⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6374998600558⟩,⟨false,6376591486719⟩⟩, [
        ⟨⟨false,6350947126831⟩,⟨false,6352557797392⟩⟩,
        ⟨⟨true,501030950032⟩,⟨true,500535905910⟩⟩,
        ⟨⟨false,47928849588⟩,⟨false,48000718084⟩⟩, ⟨⟨true,4695409997⟩,⟨true,4685831538⟩⟩,
        ⟨⟨false,480044156⟩,⟨false,481274603⟩⟩, ⟨⟨true,50038626⟩,⟨true,49883256⟩⟩,
        ⟨⟨false,5291303⟩,⟨false,5311123⟩⟩, ⟨⟨true,569662⟩,⟨true,566706⟩⟩,
        ⟨⟨false,61210⟩,⟨false,62103⟩⟩, ⟨⟨true,7049⟩,⟨true,6389⟩⟩,
        ⟨⟨false,503⟩,⟨false,1132⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6374998600558⟩,⟨false,6376591486719⟩⟩,
        ⟨⟨true,503382411824⟩,⟨true,502887576815⟩⟩,
        ⟨⟨false,48169781665⟩,⟨false,48241772925⟩⟩, ⟨⟨true,4720475251⟩,⟨true,4710869499⟩⟩,
        ⟨⟨false,482700267⟩,⟨false,483935125⟩⟩, ⟨⟨true,50323890⟩,⟨true,50167869⟩⟩,
        ⟨⟨false,5322163⟩,⟨false,5342059⟩⟩, ⟨⟨true,573043⟩,⟨true,570074⟩⟩,
        ⟨⟨false,61579⟩,⟨false,62472⟩⟩, ⟨⟨true,7090⟩,⟨true,6432⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6390383247887⟩,⟨false,6391980403068⟩⟩, [
        ⟨⟨false,6366279949425⟩,⟨false,6367894943937⟩⟩,
        ⟨⟨true,499773979274⟩,⟨true,499277849256⟩⟩,
        ⟨⟨false,48032189278⟩,⟨false,48104214325⟩⟩, ⟨⟨true,4686889492⟩,⟨true,4677292702⟩⟩,
        ⟨⟨false,480748701⟩,⟨false,481981120⟩⟩, ⟨⟨true,49980224⟩,⟨true,49824612⟩⟩,
        ⟨⟨false,5296136⟩,⟨false,5316027⟩⟩, ⟨⟨true,569281⟩,⟨true,566273⟩⟩,
        ⟨⟨false,61220⟩,⟨false,62161⟩⟩, ⟨⟨true,7065⟩,⟨true,6357⟩⟩,
        ⟨⟨false,487⟩,⟨false,1164⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6390383247887⟩,⟨false,6391980403068⟩⟩,
        ⟨⟨true,502121167991⟩,⟨true,501625248919⟩⟩,
        ⟨⟨false,48273474687⟩,⟨false,48345622581⟩⟩, ⟨⟨true,4711925448⟩,⟨true,4702301337⟩⟩,
        ⟨⟨false,483407247⟩,⟨false,484644086⟩⟩, ⟨⟨true,50265283⟩,⟨true,50109019⟩⟩,
        ⟨⟨false,5327017⟩,⟨false,5346978⟩⟩, ⟨⟨true,572661⟩,⟨true,569640⟩⟩,
        ⟨⟨false,61589⟩,⟨false,62530⟩⟩, ⟨⟨true,7106⟩,⟨true,6400⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6400429078524⟩,⟨false,6402029460254⟩⟩, [
        ⟨⟨false,6376278118224⟩,⟨false,6377896378015⟩⟩,
        ⟨⟨true,498800421013⟩,⟨true,498303495947⟩⟩,
        ⟨⟨false,48127181941⟩,⟨false,48199335297⟩⟩, ⟨⟨true,4677601704⟩,⟨true,4667987293⟩⟩,
        ⟨⟨false,481658678⟩,⟨false,482893319⟩⟩, ⟨⟨true,49890908⟩,⟨true,49734987⟩⟩,
        ⟨⟨false,5304901⟩,⟨false,5324868⟩⟩, ⟨⟨true,568437⟩,⟨true,565377⟩⟩,
        ⟨⟨false,61281⟩,⟨false,62270⟩⟩, ⟨⟨true,7081⟩,⟨true,6325⟩⟩,
        ⟨⟨false,471⟩,⟨false,1196⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6400429078524⟩,⟨false,6402029460254⟩⟩,
        ⟨⟨true,501142949551⟩,⟨true,500646236789⟩⟩,
        ⟨⟨false,48368923927⟩,⟨false,48441200270⟩⟩, ⟨⟨true,4702592833⟩,⟨true,4692951066⟩⟩,
        ⟨⟨false,484321634⟩,⟨false,485560701⟩⟩, ⟨⟨true,50175531⟩,⟨true,50018958⟩⟩,
        ⟨⟨false,5335825⟩,⟨false,5355865⟩⟩, ⟨⟨true,571813⟩,⟨true,568743⟩⟩,
        ⟨⟨false,61650⟩,⟨false,62640⟩⟩, ⟨⟨true,7122⟩,⟨true,6368⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6406934383131⟩,⟨false,6408537140545⟩⟩, [
        ⟨⟨false,6382742043160⟩,⟨false,6384362704256⟩⟩,
        ⟨⟨true,498071091708⟩,⟨true,497573586957⟩⟩,
        ⟨⟨false,48209599318⟩,⟨false,48281854990⟩⟩, ⟨⟨true,4668273871⟩,⟨true,4658643416⟩⟩,
        ⟨⟨false,482716011⟩,⟨false,483952999⟩⟩, ⟨⟨true,49770890⟩,⟨true,49614608⟩⟩,
        ⟨⟨false,5318526⟩,⟨false,5338583⟩⟩, ⟨⟨true,566905⟩,⟨true,563794⟩⟩,
        ⟨⟨false,61435⟩,⟨false,62472⟩⟩, ⟨⟨true,7085⟩,⟨true,6281⟩⟩,
        ⟨⟨false,455⟩,⟨false,1228⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6406934383131⟩,⟨false,6408537140545⟩⟩,
        ⟨⟨true,500408936857⟩,⟨true,499911645221⟩⟩,
        ⟨⟨false,48451872185⟩,⟨false,48524251016⟩⟩, ⟨⟨true,4693204729⟩,⟨true,4683546870⟩⟩,
        ⟨⟨false,485385821⟩,⟨false,486627242⟩⟩, ⟨⟨true,50054733⟩,⟨true,49897797⟩⟩,
        ⟨⟨false,5349539⟩,⟨false,5369671⟩⟩, ⟨⟨true,570273⟩,⟨true,567149⟩⟩,
        ⟨⟨false,61804⟩,⟨false,62843⟩⟩, ⟨⟨true,7126⟩,⟨true,6324⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5145495857219⟩,⟨false,5151692387337⟩⟩, [
        ⟨⟨false,5114968157598⟩,⟨false,5121169576267⟩⟩,
        ⟨⟨true,558321493659⟩,⟨true,557217818796⟩⟩,
        ⟨⟨false,60784382093⟩,⟨false,60952121063⟩⟩, ⟨⟨true,6663107552⟩,⟨true,6639542556⟩⟩,
        ⟨⟨false,726200923⟩,⟨false,729359662⟩⟩, ⟨⟨true,79942224⟩,⟨true,79531723⟩⟩,
        ⟨⟨false,8721276⟩,⟨false,8773498⟩⟩, ⟨⟨true,964113⟩,⟨true,957549⟩⟩,
        ⟨⟨false,105247⟩,⟨false,106095⟩⟩, ⟨⟨true,11707⟩,⟨true,11564⟩⟩,
        ⟨⟨false,1252⟩,⟨false,1315⟩⟩, ⟨⟨true,168⟩,⟨true,114⟩⟩], [
        ⟨⟨false,5145495857219⟩,⟨false,5151692387337⟩⟩,
        ⟨⟨true,561658185500⟩,⟨true,560552417243⟩⟩,
        ⟨⟨false,61149107083⟩,⟨false,61317366238⟩⟩, ⟨⟨true,6703140934⟩,⟨true,6679486647⟩⟩,
        ⟨⟨false,730581144⟩,⟨false,733753268⟩⟩, ⟨⟨true,80425030⟩,⟨true,80012659⟩⟩,
        ⟨⟨false,8774146⟩,⟨false,8826619⟩⟩, ⟨⟨true,969964⟩,⟨true,963370⟩⟩,
        ⟨⟨false,105891⟩,⟨false,106739⟩⟩, ⟨⟨true,11779⟩,⟨true,11635⟩⟩,
        ⟨⟨false,1258⟩,⟨false,1324⟩⟩, ⟨⟨true,168⟩,⟨true,115⟩⟩, ⟨⟨true,11⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8412681269095⟩,⟨false,8422326618180⟩⟩, [
        ⟨⟨false,8367416430758⟩,⟨false,8377072782916⟩⟩,
        ⟨⟨true,867652810579⟩,⟨true,865962852431⟩⟩,
        ⟨⟨false,90145221028⟩,⟨false,90393683550⟩⟩, ⟨⟨true,9470304413⟩,⟨true,9436631463⟩⟩,
        ⟨⟨false,993133983⟩,⟨false,997491858⟩⟩, ⟨⟨true,105597522⟩,⟨true,105049572⟩⟩,
        ⟨⟨false,11164792⟩,⟨false,11232425⟩⟩, ⟨⟨true,1200194⟩,⟨true,1191907⟩⟩,
        ⟨⟨false,127747⟩,⟨false,128811⟩⟩, ⟨⟨true,13918⟩,⟨true,13705⟩⟩,
        ⟨⟨false,1436⟩,⟨false,1550⟩⟩, ⟨⟨true,214⟩,⟨true,109⟩⟩], [
        ⟨⟨false,8412681269095⟩,⟨false,8422326618180⟩⟩,
        ⟨⟨true,872394089567⟩,⟨true,870701409114⟩⟩,
        ⟨⟨false,90643930201⟩,⟨false,90893090371⟩⟩, ⟨⟨true,9523174682⟩,⟨true,9489384074⟩⟩,
        ⟨⟨false,998740719⟩,⟨false,1003115821⟩⟩, ⟨⟨true,106198447⟩,⟨true,105648154⟩⟩,
        ⟨⟨false,11228966⟩,⟨false,11296902⟩⟩, ⟨⟨true,1207142⟩,⟨true,1198817⟩⟩,
        ⟨⟨false,128496⟩,⟨false,129563⟩⟩, ⟨⟨true,14000⟩,⟨true,13786⟩⟩,
        ⟨⟨false,1442⟩,⟨false,1561⟩⟩, ⟨⟨true,214⟩,⟨true,110⟩⟩, ⟨⟨true,27⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10469779133801⟩,⟨false,10481290254821⟩⟩, [
        ⟨⟨false,10417775965272⟩,⟨false,10429302870812⟩⟩,
        ⟨⟨true,1033696972226⟩,⟨true,1031701467627⟩⟩,
        ⟨⟨false,103576062280⟩,⟨false,103862040864⟩⟩,
        ⟨⟨true,10565475744⟩,⟨true,10527698473⟩⟩, ⟨⟨false,1081982129⟩,⟨false,1086761990⟩⟩,
        ⟨⟨true,112891513⟩,⟨true,112301794⟩⟩, ⟨⟨false,11758108⟩,⟨false,11829793⟩⟩,
        ⟨⟨true,1249243⟩,⟨true,1240543⟩⟩, ⟨⟨false,131723⟩,⟨false,132868⟩⟩,
        ⟨⟨true,14275⟩,⟨true,14009⟩⟩, ⟨⟨false,1437⟩,⟨false,1603⟩⟩, ⟨⟨true,246⟩,⟨true,93⟩⟩], [
        ⟨⟨false,10469779133801⟩,⟨false,10481290254821⟩⟩,
        ⟨⟨true,1038985790797⟩,⟨true,1036987422576⟩⟩,
        ⟨⟨false,104119347696⟩,⟨false,104406079384⟩⟩,
        ⟨⟨true,10621992760⟩,⟨true,10584089648⟩⟩, ⟨⟨false,1087886556⟩,⟨false,1092684609⟩⟩,
        ⟨⟨true,113516958⟩,⟨true,112924781⟩⟩, ⟨⟨false,11824286⟩,⟨false,11896291⟩⟩,
        ⟨⟨true,1256358⟩,⟨true,1247615⟩⟩, ⟨⟨false,132486⟩,⟨false,133633⟩⟩,
        ⟨⟨true,14357⟩,⟨true,14092⟩⟩, ⟨⟨false,1443⟩,⟨false,1614⟩⟩, ⟨⟨true,246⟩,⟨true,94⟩⟩,
        ⟨⟨true,43⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11754091748290⟩,⟨false,11766576969277⟩⟩, [
        ⟨⟨false,11699221952986⟩,⟨false,11711726039715⟩⟩,
        ⟨⟨true,1119274395048⟩,⟨true,1117122203214⟩⟩,
        ⟨⟨false,109291371465⟩,⟨false,109594108917⟩⟩,
        ⟨⟨true,10950824030⟩,⟨true,10911489769⟩⟩, ⟨⟨false,1107845733⟩,⟨false,1112760330⟩⟩,
        ⟨⟨true,114651651⟩,⟨true,114050722⟩⟩, ⟨⟨false,11876750⟩,⟨false,11949370⟩⟩,
        ⟨⟨true,1257410⟩,⟨true,1248600⟩⟩, ⟨⟨false,132249⟩,⟨false,133447⟩⟩,
        ⟨⟨true,14337⟩,⟨true,14022⟩⟩, ⟨⟨false,1421⟩,⟨false,1635⟩⟩, ⟨⟨true,278⟩,⟨true,77⟩⟩], [
        ⟨⟨false,11754091748290⟩,⟨false,11766576969277⟩⟩,
        ⟨⟨true,1124755722571⟩,⟨true,1122600657324⟩⟩,
        ⟨⟨false,109847629433⟩,⟨false,110151135584⟩⟩,
        ⟨⟨true,11008220370⟩,⟨true,10968758182⟩⟩, ⟨⟨false,1113809679⟩,⟨false,1118742678⟩⟩,
        ⟨⟨true,115281164⟩,⟨true,114677764⟩⟩, ⟨⟨false,11943207⟩,⟨false,12016147⟩⟩,
        ⟨⟨true,1264543⟩,⟨true,1255691⟩⟩, ⟨⟨false,133015⟩,⟨false,134214⟩⟩,
        ⟨⟨true,14420⟩,⟨true,14105⟩⟩, ⟨⟨false,1427⟩,⟨false,1646⟩⟩, ⟨⟨true,278⟩,⟨true,78⟩⟩,
        ⟨⟨true,59⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12549190670441⟩,⟨false,12562160899178⟩⟩, [
        ⟨⟨false,12493220579505⟩,⟨false,12506211384200⟩⟩,
        ⟨⟨true,1160962674072⟩,⟨true,1158731302156⟩⟩,
        ⟨⟨false,111485151026⟩,⟨false,111794980780⟩⟩,
        ⟨⟨true,11067705561⟩,⟨true,11027835697⟩⟩, ⟨⟨false,1114051071⟩,⟨false,1119003025⟩⟩,
        ⟨⟨true,114986913⟩,⟨true,114383466⟩⟩, ⟨⟨false,11894669⟩,⟨false,11967484⟩⟩,
        ⟨⟨true,1258416⟩,⟨true,1249546⟩⟩, ⟨⟨false,132277⟩,⟨false,133525⟩⟩,
        ⟨⟨true,14369⟩,⟨true,14006⟩⟩, ⟨⟨false,1405⟩,⟨false,1667⟩⟩, ⟨⟨true,310⟩,⟨true,61⟩⟩], [
        ⟨⟨false,12549190670441⟩,⟨false,12562160899178⟩⟩,
        ⟨⟨true,1166502344941⟩,⟨true,1164268109951⟩⟩,
        ⟨⟨false,112044521316⟩,⟨false,112355123626⟩⟩,
        ⟨⟨true,11125269246⟩,⟨true,11085271008⟩⟩, ⟨⟨false,1120024010⟩,⟨false,1124994407⟩⟩,
        ⟨⟨true,115616918⟩,⟨true,115010993⟩⟩, ⟨⟨false,11961153⟩,⟨false,12034289⟩⟩,
        ⟨⟨true,1265550⟩,⟨true,1256638⟩⟩, ⟨⟨false,133043⟩,⟨false,134292⟩⟩,
        ⟨⟨true,14452⟩,⟨true,14089⟩⟩, ⟨⟨false,1411⟩,⟨false,1678⟩⟩, ⟨⟨true,310⟩,⟨true,62⟩⟩,
        ⟨⟨true,75⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13037287741858⟩,⟨false,13050483277249⟩⟩, [
        ⟨⟨false,12980958869153⟩,⟨false,12994175793732⟩⟩,
        ⟨⟨true,1179569957641⟩,⟨true,1177298899039⟩⟩,
        ⟨⟨false,112200240130⟩,⟨false,112512843212⟩⟩,
        ⟨⟨true,11095708163⟩,⟨true,11055679932⟩⟩, ⟨⟨false,1115146465⟩,⟨false,1120106737⟩⟩,
        ⟨⟨true,115030850⟩,⟨true,114426954⟩⟩, ⟨⟨false,11896390⟩,⟨false,11969269⟩⟩,
        ⟨⟨true,1258510⟩,⟨true,1249592⟩⟩, ⟨⟨false,132261⟩,⟨false,133557⟩⟩,
        ⟨⟨true,14401⟩,⟨true,13990⟩⟩, ⟨⟨false,1389⟩,⟨false,1699⟩⟩, ⟨⟨true,342⟩,⟨true,45⟩⟩], [
        ⟨⟨false,13037287741858⟩,⟨false,13050483277249⟩⟩,
        ⟨⟨true,1185123592631⟩,⟨true,1182849676984⟩⟩,
        ⟨⟨false,112760160010⟩,⟨false,113073536451⟩⟩,
        ⟨⟨true,11153293751⟩,⟨true,11113137070⟩⟩, ⟨⟨false,1121120279⟩,⟨false,1126098998⟩⟩,
        ⟨⟨true,115660891⟩,⟨true,115054520⟩⟩, ⟨⟨false,11962876⟩,⟨false,12036075⟩⟩,
        ⟨⟨true,1265644⟩,⟨true,1256684⟩⟩, ⟨⟨false,133027⟩,⟨false,134324⟩⟩,
        ⟨⟨true,14484⟩,⟨true,14073⟩⟩, ⟨⟨false,1395⟩,⟨false,1710⟩⟩, ⟨⟨true,342⟩,⟨true,46⟩⟩,
        ⟨⟨true,91⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13334403618092⟩,⟨false,13347692232828⟩⟩, [
        ⟨⟨false,13277988718183⟩,⟨false,13291299029917⟩⟩,
        ⟨⟨true,1186615513749⟩,⟨true,1184324482959⟩⟩,
        ⟨⟨false,112371488944⟩,⟨false,112685032561⟩⟩,
        ⟨⟨true,11100030404⟩,⟨true,11059966716⟩⟩, ⟨⟨false,1115256251⟩,⟨false,1120217783⟩⟩,
        ⟨⟨true,115033779⟩,⟨true,114429803⟩⟩, ⟨⟨false,11896444⟩,⟨false,11969371⟩⟩,
        ⟨⟨true,1258542⟩,⟨true,1249576⟩⟩, ⟨⟨false,132245⟩,⟨false,133589⟩⟩,
        ⟨⟨true,14433⟩,⟨true,13974⟩⟩, ⟨⟨false,1373⟩,⟨false,1731⟩⟩, ⟨⟨true,374⟩,⟨true,29⟩⟩], [
        ⟨⟨false,13334403618092⟩,⟨false,13347692232828⟩⟩,
        ⟨⟨true,1192171300622⟩,⟨true,1189877414231⟩⟩,
        ⟨⟨false,112931463974⟩,⟨false,113245781083⟩⟩,
        ⟨⟨true,11157617439⟩,⟨true,11117425296⟩⟩, ⟨⟨false,1121230104⟩,⟨false,1126210082⟩⟩,
        ⟨⟨true,115663822⟩,⟨true,115057369⟩⟩, ⟨⟨false,11962930⟩,⟨false,12036177⟩⟩,
        ⟨⟨true,1265676⟩,⟨true,1256668⟩⟩, ⟨⟨false,133011⟩,⟨false,134356⟩⟩,
        ⟨⟨true,14516⟩,⟨true,14057⟩⟩, ⟨⟨false,1379⟩,⟨false,1742⟩⟩, ⟨⟨true,374⟩,⟨true,30⟩⟩,
        ⟨⟨true,107⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13513744844008⟩,⟨false,13527063053443⟩⟩, [
        ⟨⟨false,13457320791912⟩,⟨false,13470660761793⟩⟩,
        ⟨⟨true,1188267931066⟩,⟨true,1185966613110⟩⟩,
        ⟨⟨false,112389621851⟩,⟨false,112703380133⟩⟩,
        ⟨⟨true,11100254711⟩,⟨true,11060187106⟩⟩, ⟨⟨false,1115259062⟩,⟨false,1120220700⟩⟩,
        ⟨⟨true,115033845⟩,⟨true,114429821⟩⟩, ⟨⟨false,11896428⟩,⟨false,11969403⟩⟩,
        ⟨⟨true,1258574⟩,⟨true,1249560⟩⟩, ⟨⟨false,132229⟩,⟨false,133621⟩⟩,
        ⟨⟨true,14465⟩,⟨true,13958⟩⟩, ⟨⟨false,1357⟩,⟨false,1763⟩⟩, ⟨⟨true,406⟩,⟨true,13⟩⟩], [
        ⟨⟨false,13513744844008⟩,⟨false,13527063053443⟩⟩,
        ⟨⟨true,1193823829115⟩,⟨true,1191519655558⟩⟩,
        ⟨⟨false,112949598307⟩,⟨false,113264130094⟩⟩,
        ⟨⟨true,11157841765⟩,⟨true,11117645705⟩⟩, ⟨⟨false,1121232915⟩,⟨false,1126213000⟩⟩,
        ⟨⟨true,115663888⟩,⟨true,115057387⟩⟩, ⟨⟨false,11962914⟩,⟨false,12036209⟩⟩,
        ⟨⟨true,1265708⟩,⟨true,1256652⟩⟩, ⟨⟨false,132995⟩,⟨false,134388⟩⟩,
        ⟨⟨true,14548⟩,⟨true,14041⟩⟩, ⟨⟨false,1363⟩,⟨false,1774⟩⟩, ⟨⟨true,406⟩,⟨true,14⟩⟩,
        ⟨⟨true,123⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13621079229021⟩,⟨false,13634414150860⟩⟩, [
        ⟨⟨false,13564652662781⟩,⟨false,13578009370892⟩⟩,
        ⟨⟨true,1187692083273⟩,⟨true,1185384803640⟩⟩,
        ⟨⟨false,112394588221⟩,⟨false,112708418476⟩⟩,
        ⟨⟨true,11100206527⟩,⟨true,11060137896⟩⟩, ⟨⟨false,1115259546⟩,⟨false,1120221243⟩⟩,
        ⟨⟨true,115033860⟩,⟨true,114429788⟩⟩, ⟨⟨false,11896412⟩,⟨false,11969435⟩⟩,
        ⟨⟨true,1258591⟩,⟨true,1249529⟩⟩, ⟨⟨false,132213⟩,⟨false,133653⟩⟩,
        ⟨⟨true,14482⟩,⟨true,13927⟩⟩, ⟨⟨false,1341⟩,⟨false,1795⟩⟩, ⟨⟨true,423⟩,⟨false,18⟩⟩], [
        ⟨⟨false,13621079229021⟩,⟨false,13634414150860⟩⟩,
        ⟨⟨true,1193247956859⟩,⟨true,1190937821855⟩⟩,
        ⟨⟨false,112954564931⟩,⟨false,113269168691⟩⟩,
        ⟨⟨true,11157793576⟩,⟨true,11117596492⟩⟩, ⟨⟨false,1121233399⟩,⟨false,1126213543⟩⟩,
        ⟨⟨true,115663903⟩,⟨true,115057354⟩⟩, ⟨⟨false,11962898⟩,⟨false,12036241⟩⟩,
        ⟨⟨true,1265725⟩,⟨true,1256621⟩⟩, ⟨⟨false,132979⟩,⟨false,134420⟩⟩,
        ⟨⟨true,14565⟩,⟨true,14010⟩⟩, ⟨⟨false,1347⟩,⟨false,1806⟩⟩, ⟨⟨true,423⟩,⟨false,17⟩⟩,
        ⟨⟨true,139⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13684772838919⟩,⟨false,13698127755757⟩⟩, [
        ⟨⟨false,13628332873053⟩,⟨false,13641709643966⟩⟩,
        ⟨⟨true,1186417165334⟩,⟨true,1184105898616⟩⟩,
        ⟨⟨false,112421241910⟩,⟨false,112735221159⟩⟩,
        ⟨⟨true,11099626977⟩,⟨true,11059553521⟩⟩, ⟨⟨false,1115272573⟩,⟨false,1120234448⟩⟩,
        ⟨⟨true,115033581⟩,⟨true,114429456⟩⟩, ⟨⟨false,11896398⟩,⟨false,11969469⟩⟩,
        ⟨⟨true,1258607⟩,⟨true,1249497⟩⟩, ⟨⟨false,132197⟩,⟨false,133685⟩⟩,
        ⟨⟨true,14498⟩,⟨true,13895⟩⟩, ⟨⟨false,1325⟩,⟨false,1827⟩⟩, ⟨⟨true,439⟩,⟨false,50⟩⟩], [
        ⟨⟨false,13684772838919⟩,⟨false,13698127755757⟩⟩,
        ⟨⟨true,1191972747514⟩,⟨true,1189658626205⟩⟩,
        ⟨⟨false,112981225180⟩,⟨false,113295977931⟩⟩,
        ⟨⟨true,11157213875⟩,⟨true,11117011962⟩⟩, ⟨⟨false,1121246430⟩,⟨false,1126226753⟩⟩,
        ⟨⟨true,115663624⟩,⟨true,115057022⟩⟩, ⟨⟨false,11962884⟩,⟨false,12036275⟩⟩,
        ⟨⟨true,1265741⟩,⟨true,1256589⟩⟩, ⟨⟨false,132963⟩,⟨false,134452⟩⟩,
        ⟨⟨true,14581⟩,⟨true,13978⟩⟩, ⟨⟨false,1331⟩,⟨false,1838⟩⟩, ⟨⟨true,439⟩,⟨false,49⟩⟩,
        ⟨⟨true,155⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13722251711390⟩,⟨false,13735624490967⟩⟩, [
        ⟨⟨false,13665788703987⟩,⟨false,13679183407166⟩⟩,
        ⟨⟨true,1185115398025⟩,⟨true,1182801347897⟩⟩,
        ⟨⟨false,112467152683⟩,⟨false,112781307624⟩⟩,
        ⟨⟨true,11097984286⟩,⟨true,11057901920⟩⟩, ⟨⟨false,1115332147⟩,⟨false,1120294482⟩⟩,
        ⟨⟨true,115031415⟩,⟨true,114427224⟩⟩, ⟨⟨false,11896455⟩,⟨false,11969574⟩⟩,
        ⟨⟨true,1258623⟩,⟨true,1249465⟩⟩, ⟨⟨false,132181⟩,⟨false,133717⟩⟩,
        ⟨⟨true,14514⟩,⟨true,13863⟩⟩, ⟨⟨false,1309⟩,⟨false,1859⟩⟩, ⟨⟨true,455⟩,⟨false,82⟩⟩], [
        ⟨⟨false,13722251711390⟩,⟨false,13735624490967⟩⟩,
        ⟨⟨true,1190670155844⟩,⟨true,1188353252157⟩⟩,
        ⟨⟨false,113027165863⟩,⟨false,113342094313⟩⟩,
        ⟨⟨true,11155570081⟩,⟨true,11115359259⟩⟩, ⟨⟨false,1121306043⟩,⟨false,1126286827⟩⟩,
        ⟨⟨true,115661456⟩,⟨true,115054790⟩⟩, ⟨⟨false,11962941⟩,⟨false,12036380⟩⟩,
        ⟨⟨true,1265757⟩,⟨true,1256557⟩⟩, ⟨⟨false,132947⟩,⟨false,134484⟩⟩,
        ⟨⟨true,14597⟩,⟨true,13946⟩⟩, ⟨⟨false,1315⟩,⟨false,1870⟩⟩, ⟨⟨true,455⟩,⟨false,81⟩⟩,
        ⟨⟨true,171⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13744119800301⟩,⟨false,13757506657601⟩⟩, [
        ⟨⟨false,13687629680279⟩,⟨false,13701038515674⟩⟩,
        ⟨⟨true,1184032810031⟩,⟨true,1181716774553⟩⟩,
        ⟨⟨false,112521204108⟩,⟨false,112835528676⟩⟩,
        ⟨⟨true,11095265824⟩,⟨true,11055171528⟩⟩, ⟨⟨false,1115469836⟩,⟨false,1120432984⟩⟩,
        ⟨⟨true,115024416⟩,⟨true,114420127⟩⟩, ⟨⟨false,11896793⟩,⟨false,11969962⟩⟩,
        ⟨⟨true,1258629⟩,⟨true,1249423⟩⟩, ⟨⟨false,132165⟩,⟨false,133749⟩⟩,
        ⟨⟨true,14530⟩,⟨true,13831⟩⟩, ⟨⟨false,1293⟩,⟨false,1891⟩⟩, ⟨⟨true,471⟩,⟨false,114⟩⟩], [
        ⟨⟨false,13744119800301⟩,⟨false,13757506657601⟩⟩,
        ⟨⟨true,1189586204306⟩,⟨true,1187267316173⟩⟩,
        ⟨⟨false,113081286361⟩,⟨false,113396384478⟩⟩,
        ⟨⟨true,11152848096⟩,⟨true,11112625338⟩⟩, ⟨⟨false,1121443912⟩,⟨false,1126425510⟩⟩,
        ⟨⟨true,115654446⟩,⟨true,115047684⟩⟩, ⟨⟨false,11963280⟩,⟨false,12036768⟩⟩,
        ⟨⟨true,1265763⟩,⟨true,1256515⟩⟩, ⟨⟨false,132931⟩,⟨false,134516⟩⟩,
        ⟨⟨true,14613⟩,⟨true,13914⟩⟩, ⟨⟨false,1299⟩,⟨false,1902⟩⟩, ⟨⟨true,471⟩,⟨false,113⟩⟩,
        ⟨⟨true,187⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13756772080593⟩,⟨false,13770169254212⟩⟩, [
        ⟨⟨false,13700255536406⟩,⟨false,13713674724191⟩⟩,
        ⟨⟨true,1183219004695⟩,⟨true,1180901525884⟩⟩,
        ⟨⟨false,112573885831⟩,⟨false,112888359341⟩⟩,
        ⟨⟨true,11091840506⟩,⟨true,11051732929⟩⟩, ⟨⟨false,1115693507⟩,⟨false,1120657784⟩⟩,
        ⟨⟨true,115009768⟩,⟨true,114405344⟩⟩, ⟨⟨false,11897736⟩,⟨false,11970959⟩⟩,
        ⟨⟨true,1258588⟩,⟨true,1249334⟩⟩, ⟨⟨false,132149⟩,⟨false,133781⟩⟩,
        ⟨⟨true,14546⟩,⟨true,13799⟩⟩, ⟨⟨false,1277⟩,⟨false,1923⟩⟩, ⟨⟨true,487⟩,⟨false,146⟩⟩], [
        ⟨⟨false,13756772080593⟩,⟨false,13770169254212⟩⟩,
        ⟨⟨true,1188770680851⟩,⟨true,1186450349985⟩⟩,
        ⟨⟨false,113134080281⟩,⟨false,113449327424⟩⟩,
        ⟨⟨true,11149415418⟩,⟨true,11109179370⟩⟩, ⟨⟨false,1121668066⟩,⟨false,1126650794⟩⟩,
        ⟨⟨true,115639767⟩,⟨true,115032870⟩⟩, ⟨⟨false,11964226⟩,⟨false,12037767⟩⟩,
        ⟨⟨true,1265722⟩,⟨true,1256426⟩⟩, ⟨⟨false,132915⟩,⟨false,134548⟩⟩,
        ⟨⟨true,14629⟩,⟨true,13882⟩⟩, ⟨⟨false,1283⟩,⟨false,1934⟩⟩, ⟨⟨true,487⟩,⟨false,145⟩⟩,
        ⟨⟨true,203⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13764030807146⟩,⟨false,13777435177493⟩⟩, [
        ⟨⟨false,13707491299266⟩,⟨false,13720917704128⟩⟩,
        ⟨⟨true,1182644339873⟩,⟨true,1180325815354⟩⟩,
        ⟨⟨false,112619657798⟩,⟨false,112934254568⟩⟩,
        ⟨⟨true,11088184198⟩,⟨true,11048063416⟩⟩, ⟨⟨false,1115986418⟩,⟨false,1120952042⟩⟩,
        ⟨⟨true,114986254⟩,⟨true,114381657⟩⟩, ⟨⟨false,11899607⟩,⟨false,11972890⟩⟩,
        ⟨⟨true,1258458⟩,⟨true,1249155⟩⟩, ⟨⟨false,132136⟩,⟨false,133816⟩⟩,
        ⟨⟨true,14562⟩,⟨true,13767⟩⟩, ⟨⟨false,1261⟩,⟨false,1955⟩⟩, ⟨⟨true,503⟩,⟨false,178⟩⟩], [
        ⟨⟨false,13764030807146⟩,⟨false,13777435177493⟩⟩,
        ⟨⟨true,1188194181600⟩,⟨true,1185872805070⟩⟩,
        ⟨⟨false,113179999207⟩,⟨false,113495369752⟩⟩,
        ⟨⟨true,11145747301⟩,⟨true,11105498029⟩⟩, ⟨⟨false,1121961928⟩,⟨false,1126946008⟩⟩,
        ⟨⟨true,115616176⟩,⟨true,115009107⟩⟩, ⟨⟨false,11966107⟩,⟨false,12039705⟩⟩,
        ⟨⟨true,1265592⟩,⟨true,1256247⟩⟩, ⟨⟨false,132902⟩,⟨false,134583⟩⟩,
        ⟨⟨true,14645⟩,⟨true,13850⟩⟩, ⟨⟨false,1267⟩,⟨false,1966⟩⟩, ⟨⟨true,503⟩,⟨false,177⟩⟩,
        ⟨⟨true,219⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13768160195460⟩,⟨false,13781569405531⟩⟩, [
        ⟨⟨false,13711602238365⟩,⟨false,13725033492191⟩⟩,
        ⟨⟨true,1182256018882⟩,⟨true,1179936750892⟩⟩,
        ⟨⟨false,112656414823⟩,⟨false,112971109682⟩⟩,
        ⟨⟨true,11084697762⟩,⟨true,11044564811⟩⟩, ⟨⟨false,1116317788⟩,⟨false,1121284865⟩⟩,
        ⟨⟨true,114954713⟩,⟨true,114349907⟩⟩, ⟨⟨false,11902597⟩,⟨false,11975945⟩⟩,
        ⟨⟨true,1258193⟩,⟨true,1248842⟩⟩, ⟨⟨false,132140⟩,⟨false,133868⟩⟩,
        ⟨⟨true,14578⟩,⟨true,13735⟩⟩, ⟨⟨false,1245⟩,⟨false,1987⟩⟩, ⟨⟨true,519⟩,⟨false,210⟩⟩], [
        ⟨⟨false,13768160195460⟩,⟨false,13781569405531⟩⟩,
        ⟨⟨true,1187804110620⟩,⟨true,1185481990161⟩⟩,
        ⟨⟨false,113216922569⟩,⟨false,113532391383⟩⟩,
        ⟨⟨true,11142245024⟩,⟨true,11101983553⟩⟩, ⟨⟨false,1122294813⟩,⟨false,1127280346⟩⟩,
        ⟨⟨true,115584489⟩,⟨true,114977214⟩⟩, ⟨⟨false,11969109⟩,⟨false,12042774⟩⟩,
        ⟨⟨true,1265327⟩,⟨true,1255932⟩⟩, ⟨⟨false,132906⟩,⟨false,134636⟩⟩,
        ⟨⟨true,14661⟩,⟨true,13818⟩⟩, ⟨⟨false,1251⟩,⟨false,1998⟩⟩, ⟨⟨true,519⟩,⟨false,209⟩⟩,
        ⟨⟨true,235⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13770489598664⟩,⟨false,13783901969866⟩⟩, [
        ⟨⟨false,13713917657076⟩,⟨false,13727352074386⟩⟩,
        ⟨⟨true,1182002305118⟩,⟨true,1179682519804⟩⟩,
        ⟨⟨false,112684258966⟩,⟨false,112999029701⟩⟩,
        ⟨⟨true,11081637246⟩,⟨true,11041493719⟩⟩, ⟨⟨false,1116654698⟩,⟨false,1121623218⟩⟩,
        ⟨⟨true,114917585⟩,⟨true,114312551⟩⟩, ⟨⟨false,11906675⟩,⟨false,11980096⟩⟩,
        ⟨⟨true,1257763⟩,⟨true,1248362⟩⟩, ⟨⟨false,132165⟩,⟨false,133941⟩⟩,
        ⟨⟨true,14594⟩,⟨true,13703⟩⟩, ⟨⟨false,1229⟩,⟨false,2019⟩⟩, ⟨⟨true,535⟩,⟨false,242⟩⟩], [
        ⟨⟨false,13770489598664⟩,⟨false,13783901969866⟩⟩,
        ⟨⟨true,1187548859691⟩,⟨true,1185226221110⟩⟩,
        ⟨⟨false,113244935939⟩,⟨false,113560480838⟩⟩,
        ⟨⟨true,11139165850⟩,⟨true,11098893767⟩⟩, ⟨⟨false,1122633783⟩,⟨false,1127620767⟩⟩,
        ⟨⟨true,115547134⟩,⟨true,114939631⟩⟩, ⟨⟨false,11973214⟩,⟨false,12046949⟩⟩,
        ⟨⟨true,1264895⟩,⟨true,1255449⟩⟩, ⟨⟨false,132931⟩,⟨false,134710⟩⟩,
        ⟨⟨true,14677⟩,⟨true,13786⟩⟩, ⟨⟨false,1235⟩,⟨false,2030⟩⟩, ⟨⟨true,535⟩,⟨false,241⟩⟩,
        ⟨⟨true,251⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,530121677678⟩,⟨false,539938745783⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,530121677678⟩,⟨false,539938745783⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z83B0
