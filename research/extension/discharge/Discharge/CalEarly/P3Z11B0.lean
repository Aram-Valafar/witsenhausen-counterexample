import Discharge.CalEarly.P3Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z11B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z11D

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

private def midA : Iv := ⟨⟨false,22379417503588⟩,⟨false,22381457236635⟩⟩
private def halfA : Iv := ⟨⟨false,4005644379297⟩,⟨false,4005707806233⟩⟩
private def midB : Iv := ⟨⟨false,30578558555651⟩,⟨false,30579610135641⟩⟩
private def halfB : Iv := ⟨⟨false,4192445092775⟩,⟨false,4193496672765⟩⟩
private def midDiff : Iv := ⟨⟨true,8199141052066⟩,⟨true,8198152899005⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132832987591⟩,⟨true,4132780767371⟩⟩,
    ⟨⟨false,131910490962⟩,⟨false,131911421323⟩⟩, ⟨⟨false,1166138925⟩,⟨false,1166229870⟩⟩,
    ⟨⟨true,13630718⟩,⟨true,13630584⟩⟩, ⟨⟨true,1034890⟩,⟨true,1034798⟩⟩,
    ⟨⟨false,11002⟩,⟨false,11006⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132777275278⟩,⟨false,4132836515753⟩⟩,
    ⟨⟨false,133475131817⟩,⟨false,133511167292⟩⟩, ⟨⟨false,1486710158⟩,⟨false,1487384422⟩⟩,
    ⟨⟨true,13014757⟩,⟨true,13001773⟩⟩, ⟨⟨true,1365822⟩,⟨true,1364521⟩⟩,
    ⟨⟨false,6331⟩,⟨false,6355⟩⟩, ⟨⟨false,2151⟩,⟨false,2160⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1761910963774⟩,⟨false,1762487438987⟩⟩, [
        ⟨⟨false,1750873841216⟩,⟨false,1751455514283⟩⟩,
        ⟨⟨true,196218933315⟩,⟨true,196063906918⟩⟩,
        ⟨⟨false,21985586076⟩,⟨false,22013274157⟩⟩, ⟨⟨true,2473007508⟩,⟨true,2468715969⟩⟩,
        ⟨⟨false,277581836⟩,⟨false,278200245⟩⟩, ⟨⟨true,31338224⟩,⟨true,31252942⟩⟩,
        ⟨⟨false,3523400⟩,⟨false,3534841⟩⟩, ⟨⟨true,399255⟩,⟨true,397724⟩⟩,
        ⟨⟨false,44938⟩,⟨false,45168⟩⟩, ⟨⟨true,5136⟩,⟨true,5066⟩⟩,
        ⟨⟨false,553⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1761910963774⟩,⟨false,1762487438987⟩⟩,
        ⟨⟨true,197458289249⟩,⟨true,197303252458⟩⟩,
        ⟨⟨false,22124938918⟩,⟨false,22152696376⟩⟩, ⟨⟨true,2488713034⟩,⟨true,2484405842⟩⟩,
        ⟨⟨false,279350703⟩,⟨false,279971785⟩⟩, ⟨⟨true,31538309⟩,⟨true,31452626⟩⟩,
        ⟨⟨false,3545969⟩,⟨false,3557472⟩⟩, ⟨⟨true,401816⟩,⟨true,400278⟩⟩,
        ⟨⟨false,45230⟩,⟨false,45457⟩⟩, ⟨⟨true,5167⟩,⟨true,5096⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3050981299755⟩,⟨false,3051930634444⟩⟩, [
        ⟨⟨false,3033818175192⟩,⟨false,3034776513328⟩⟩,
        ⟨⟨true,321368532519⟩,⟨true,321110987353⟩⟩,
        ⟨⟨false,34196137572⟩,⟨false,34240425152⟩⟩, ⟨⟨true,3669788174⟩,⟨true,3663212123⟩⟩,
        ⟨⟨false,394642804⟩,⟨false,395551462⟩⟩, ⟨⟨true,42865685⟩,⟨true,42745205⟩⟩,
        ⟨⟨false,4653581⟩,⟨false,4669184⟩⟩, ⟨⟨true,511083⟩,⟨true,509044⟩⟩,
        ⟨⟨false,55903⟩,⟨false,56228⟩⟩, ⟨⟨true,6251⟩,⟨true,6129⟩⟩,
        ⟨⟨false,636⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3050981299755⟩,⟨false,3051930634444⟩⟩,
        ⟨⟨true,323207128329⟩,⟨true,322949613100⟩⟩,
        ⟨⟨false,34394220513⟩,⟨false,34438606818⟩⟩, ⟨⟨true,3691265709⟩,⟨true,3684667775⟩⟩,
        ⟨⟨false,396978707⟩,⟨false,397890987⟩⟩, ⟨⟨true,43121754⟩,⟨true,43000749⟩⟩,
        ⟨⟨false,4681663⟩,⟨false,4697342⟩⟩, ⟨⟨true,514192⟩,⟨true,512144⟩⟩,
        ⟨⟨false,56249⟩,⟨false,56572⟩⟩, ⟨⟨true,6288⟩,⟨true,6163⟩⟩,
        ⟨⟨false,640⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3986320479140⟩,⟨false,3987504914008⟩⟩, [
        ⟨⟨false,3965937819834⟩,⟨false,3967133868478⟩⟩,
        ⟨⟨true,398697347638⟩,⟨true,398372316700⟩⟩,
        ⟨⟨false,40616553053⟩,⟨false,40670535898⟩⟩, ⟨⟨true,4205830109⟩,⟨true,4198096023⟩⟩,
        ⟨⟨false,439314580⟩,⟨false,440350062⟩⟩, ⟨⟨true,46618835⟩,⟨true,46485123⟩⟩,
        ⟨⟨false,4967419⟩,⟨false,4984387⟩⟩, ⟨⟨true,537629⟩,⟨true,535428⟩⟩,
        ⟨⟨false,58106⟩,⟨false,58491⟩⟩, ⟨⟨true,6463⟩,⟨true,6292⟩⟩,
        ⟨⟨false,627⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3986320479140⟩,⟨false,3987504914008⟩⟩,
        ⟨⟨true,400804123003⟩,⟨true,400479163295⟩⟩,
        ⟨⟨false,40837037099⟩,⟨false,40891130334⟩⟩, ⟨⟨true,4229185362⟩,⟨true,4221427114⟩⟩,
        ⟨⟨false,441807869⟩,⟨false,442847280⟩⟩, ⟨⟨true,46888182⟩,⟨true,46753905⟩⟩,
        ⟨⟨false,4996619⟩,⟨false,5013662⟩⟩, ⟨⟨true,540834⟩,⟨true,538622⟩⟩,
        ⟨⟨false,58458⟩,⟨false,58841⟩⟩, ⟨⟨true,6501⟩,⟨true,6326⟩⟩,
        ⟨⟨false,631⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4659392430850⟩,⟨false,4660720570251⟩⟩, [
        ⟨⟨false,4637436358621⟩,⟨false,4638777787581⟩⟩,
        ⟨⟨true,444563253528⟩,⟨true,444193871408⟩⟩,
        ⟨⟨false,43755232485⟩,⟨false,43814693274⟩⟩, ⟨⟨true,4422177297⟩,⟨true,4413893142⟩⟩,
        ⟨⟨false,454205731⟩,⟨false,455291558⟩⟩, ⟨⟨true,47654446⟩,⟨true,47516332⟩⟩,
        ⟨⟨false,5039061⟩,⟨false,5056431⟩⟩, ⟨⟨true,542678⟩,⟨true,540402⟩⟩,
        ⟨⟨false,58431⟩,⟨false,58866⟩⟩, ⟨⟨true,6512⟩,⟨true,6292⟩⟩,
        ⟨⟨false,611⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4659392430850⟩,⟨false,4660720570251⟩⟩,
        ⟨⟨true,446778180281⟩,⟨true,446408897195⟩⟩,
        ⟨⟨false,43983181523⟩,⟨false,44042757003⟩⟩, ⟨⟨true,4446050250⟩,⟨true,4437741195⟩⟩,
        ⟨⟨false,456734942⟩,⟨false,457824785⟩⟩, ⟨⟨true,47926305⟩,⟨true,47787614⟩⟩,
        ⟨⟨false,5068437⟩,⟨false,5085883⟩⟩, ⟨⟨true,545895⟩,⟨true,543608⟩⟩,
        ⟨⟨false,58784⟩,⟨false,59217⟩⟩, ⟨⟨true,6550⟩,⟨true,6326⟩⟩,
        ⟨⟨false,615⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5139737916593⟩,⟨false,5141150454968⟩⟩, [
        ⟨⟨false,5117088869059⟩,⟨false,5118515690561⟩⟩,
        ⟨⟨true,470263009746⟩,⟨true,469864457885⟩⟩,
        ⟨⟨false,45137691014⟩,⟨false,45200102759⟩⟩, ⟨⟨true,4497318073⟩,⟨true,4488796222⟩⟩,
        ⟨⟨false,458287847⟩,⟨false,459391062⟩⟩, ⟨⟨true,47879386⟩,⟨true,47740041⟩⟩,
        ⟨⟨false,5051370⟩,⟨false,5068857⟩⟩, ⟨⟨true,543389⟩,⟨true,541062⟩⟩,
        ⟨⟨false,58445⟩,⟨false,58928⟩⟩, ⟨⟨true,6544⟩,⟨true,6276⟩⟩,
        ⟨⟨false,595⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5139737916593⟩,⟨false,5141150454968⟩⟩,
        ⟨⟨true,472515468276⟩,⟨true,472117029865⟩⟩,
        ⟨⟨false,45367686280⟩,⟨false,45430214158⟩⟩, ⟨⟨true,4521303376⟩,⟨true,4512756418⟩⟩,
        ⟨⟨false,460823237⟩,⟨false,461930491⟩⟩, ⟨⟨true,48151588⟩,⟨true,48011664⟩⟩,
        ⟨⟨false,5080764⟩,⟨false,5098326⟩⟩, ⟨⟨true,546606⟩,⟨true,544269⟩⟩,
        ⟨⟨false,58798⟩,⟨false,59279⟩⟩, ⟨⟨true,6582⟩,⟨true,6310⟩⟩,
        ⟨⟨false,599⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5479711981171⟩,⟨false,5481171419192⟩⟩, [
        ⟨⟨false,5456804310413⟩,⟨false,5458278558702⟩⟩,
        ⟨⟨true,483440235202⟩,⟨true,483022421123⟩⟩,
        ⟨⟨false,45653468299⟩,⟨false,45717353196⟩⟩, ⟨⟨true,4517855879⟩,⟨true,4509245733⟩⟩,
        ⟨⟨false,459107336⟩,⟨false,460215377⟩⟩, ⟨⟨true,47912820⟩,⟨true,47773194⟩⟩,
        ⟨⟨false,5052703⟩,⟨false,5070247⟩⟩, ⟨⟨true,543468⟩,⟨true,541093⟩⟩,
        ⟨⟨false,58429⟩,⟨false,58960⟩⟩, ⟨⟨true,6576⟩,⟨true,6260⟩⟩,
        ⟨⟨false,579⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5479711981171⟩,⟨false,5481171419192⟩⟩,
        ⟨⟨true,485702941922⟩,⟨true,485285246864⟩⟩,
        ⟨⟨false,45883874480⟩,⟨false,45947875921⟩⟩, ⟨⟨true,4541857857⟩,⟨true,4533222560⟩⟩,
        ⟨⟨false,461643404⟩,⟨false,462755486⟩⟩, ⟨⟨true,48185047⟩,⟨true,48044845⟩⟩,
        ⟨⟨false,5082098⟩,⟨false,5099718⟩⟩, ⟨⟨true,546685⟩,⟨true,544300⟩⟩,
        ⟨⟨false,58782⟩,⟨false,59311⟩⟩, ⟨⟨true,6614⟩,⟨true,6294⟩⟩,
        ⟨⟨false,583⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5718348944576⟩,⟨false,5719832304306⟩⟩, [
        ⟨⟨false,5695370805385⟩,⟨false,5696869204645⟩⟩,
        ⟨⟨true,489149475837⟩,⟨true,488718847414⟩⟩,
        ⟨⟨false,45793835211⟩,⟨false,45858355109⟩⟩, ⟨⟨true,4521437472⟩,⟨true,4512802675⟩⟩,
        ⟨⟨false,459199663⟩,⟨false,460308612⟩⟩, ⟨⟨true,47915317⟩,⟨true,47775622⟩⟩,
        ⟨⟨false,5052745⟩,⟨false,5070338⟩⟩, ⟨⟨true,543500⟩,⟨true,541077⟩⟩,
        ⟨⟨false,58413⟩,⟨false,58992⟩⟩, ⟨⟨true,6608⟩,⟨true,6244⟩⟩,
        ⟨⟨false,563⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5718348944576⟩,⟨false,5719832304306⟩⟩,
        ⟨⟨true,491413966868⟩,⟨true,490983458717⟩⟩,
        ⟨⟨false,46024287747⟩,⟨false,46088924276⟩⟩, ⟨⟨true,4545440687⟩,⟨true,4536780729⟩⟩,
        ⟨⟨false,461735762⟩,⟨false,462848752⟩⟩, ⟨⟨true,48187544⟩,⟨true,48047273⟩⟩,
        ⟨⟨false,5082140⟩,⟨false,5099809⟩⟩, ⟨⟨true,546717⟩,⟨true,544284⟩⟩,
        ⟨⟨false,58766⟩,⟨false,59343⟩⟩, ⟨⟨true,6646⟩,⟨true,6278⟩⟩,
        ⟨⟨false,567⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5884471840209⟩,⟨false,5885965596284⟩⟩, [
        ⟨⟨false,5861485439769⟩,⟨false,5862994289199⟩⟩,
        ⟨⟨true,490645794374⟩,⟨true,490206551483⟩⟩,
        ⟨⟨false,45810213641⟩,⟨false,45874912769⟩⟩, ⟨⟨true,4521640427⟩,⟨true,4513002337⟩⟩,
        ⟨⟨false,459202226⟩,⟨false,460311267⟩⟩, ⟨⟨true,47915380⟩,⟨true,47775636⟩⟩,
        ⟨⟨false,5052729⟩,⟨false,5070370⟩⟩, ⟨⟨true,543532⟩,⟨true,541061⟩⟩,
        ⟨⟨false,58397⟩,⟨false,59024⟩⟩, ⟨⟨true,6640⟩,⟨true,6228⟩⟩,
        ⟨⟨false,547⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5884471840209⟩,⟨false,5885965596284⟩⟩,
        ⟨⟨true,492910386070⟩,⟨true,492471263436⟩⟩,
        ⟨⟨false,46040667475⟩,⟨false,46105483244⟩⟩, ⟨⟨true,4545643659⟩,⟨true,4536980408⟩⟩,
        ⟨⟨false,461738326⟩,⟨false,462851407⟩⟩, ⟨⟨true,48187607⟩,⟨true,48047287⟩⟩,
        ⟨⟨false,5082124⟩,⟨false,5099841⟩⟩, ⟨⟨true,546749⟩,⟨true,544268⟩⟩,
        ⟨⟨false,58750⟩,⟨false,59375⟩⟩, ⟨⟨true,6678⟩,⟨true,6262⟩⟩,
        ⟨⟨false,551⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5999158534266⟩,⟨false,6000659425720⟩⟩, [
        ⟨⟨false,5976168982752⟩,⟨false,5977684995179⟩⟩,
        ⟨⟨true,489959803318⟩,⟨true,489514683080⟩⟩,
        ⟨⟨false,45816448214⟩,⟨false,45881226946⟩⟩, ⟨⟨true,4521576463⟩,⟨true,4512937160⟩⟩,
        ⟨⟨false,459202913⟩,⟨false,460312012⟩⟩, ⟨⟨true,47915393⟩,⟨true,47775601⟩⟩,
        ⟨⟨false,5052713⟩,⟨false,5070402⟩⟩, ⟨⟨true,543549⟩,⟨true,541030⟩⟩,
        ⟨⟨false,58381⟩,⟨false,59056⟩⟩, ⟨⟨true,6657⟩,⟨true,6197⟩⟩,
        ⟨⟨false,531⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,5999158534266⟩,⟨false,6000659425720⟩⟩,
        ⟨⟨true,492224362592⟩,⟨true,491779362888⟩⟩,
        ⟨⟨false,46046902403⟩,⟨false,46111797777⟩⟩, ⟨⟨true,4545579693⟩,⟨true,4536915226⟩⟩,
        ⟨⟨false,461739013⟩,⟨false,462852152⟩⟩, ⟨⟨true,48187620⟩,⟨true,48047252⟩⟩,
        ⟨⟨false,5082108⟩,⟨false,5099873⟩⟩, ⟨⟨true,546766⟩,⟨true,544237⟩⟩,
        ⟨⟨false,58734⟩,⟨false,59407⟩⟩, ⟨⟨true,6695⟩,⟨true,6231⟩⟩,
        ⟨⟨false,535⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6077679790939⟩,⟨false,6079188863779⟩⟩, [
        ⟨⟨false,6054672048070⟩,⟨false,6056196319624⟩⟩,
        ⟨⟨true,488308341586⟩,⟨true,487859146017⟩⟩,
        ⟨⟨false,45852666960⟩,⟨false,45917608402⟩⟩, ⟨⟨true,4520751794⟩,⟨true,4512106791⟩⟩,
        ⟨⟨false,459222306⟩,⟨false,460331612⟩⟩, ⟨⟨true,47914948⟩,⟨true,47775103⟩⟩,
        ⟨⟨false,5052703⟩,⟨false,5070440⟩⟩, ⟨⟨true,543565⟩,⟨true,540998⟩⟩,
        ⟨⟨false,58365⟩,⟨false,59088⟩⟩, ⟨⟨true,6673⟩,⟨true,6165⟩⟩,
        ⟨⟨false,515⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6077679790939⟩,⟨false,6079188863779⟩⟩,
        ⟨⟨true,490572486523⟩,⟨true,490123412530⟩⟩,
        ⟨⟨false,46083130893⟩,⟨false,46148188988⟩⟩, ⟨⟨true,4544754789⟩,⟨true,4536084622⟩⟩,
        ⟨⟨false,461758411⟩,⟨false,462871758⟩⟩, ⟨⟨true,48187175⟩,⟨true,48046753⟩⟩,
        ⟨⟨false,5082098⟩,⟨false,5099911⟩⟩, ⟨⟨true,546782⟩,⟨true,544205⟩⟩,
        ⟨⟨false,58718⟩,⟨false,59439⟩⟩, ⟨⟨true,6711⟩,⟨true,6199⟩⟩,
        ⟨⟨false,519⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6130996242975⟩,⟨false,6132513125664⟩⟩, [
        ⟨⟨false,6107953059114⟩,⟨false,6109485231219⟩⟩,
        ⟨⟨true,486381816933⟩,⟨true,485929757744⟩⟩,
        ⟨⟨false,45923335443⟩,⟨false,45988472795⟩⟩, ⟨⟨true,4518123041⟩,⟨true,4509467343⟩⟩,
        ⟨⟨false,459321382⟩,⟨false,460431278⟩⟩, ⟨⟨true,47911188⟩,⟨true,47771270⟩⟩,
        ⟨⟨false,5052824⟩,⟨false,5070611⟩⟩, ⟨⟨true,543581⟩,⟨true,540966⟩⟩,
        ⟨⟨false,58349⟩,⟨false,59120⟩⟩, ⟨⟨true,6689⟩,⟨true,6133⟩⟩,
        ⟨⟨false,499⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6130996242975⟩,⟨false,6132513125664⟩⟩,
        ⟨⟨true,488644643517⟩,⟨true,488192707566⟩⟩,
        ⟨⟨false,46153849087⟩,⟨false,46219103080⟩⟩, ⟨⟨true,4542124139⟩,⟨true,4533443272⟩⟩,
        ⟨⟨false,461857560⟩,⟨false,462971500⟩⟩, ⟨⟨true,48183411⟩,⟨true,48042917⟩⟩,
        ⟨⟨false,5082219⟩,⟨false,5100082⟩⟩, ⟨⟨true,546798⟩,⟨true,544173⟩⟩,
        ⟨⟨false,58702⟩,⟨false,59471⟩⟩, ⟨⟨true,6727⟩,⟨true,6167⟩⟩,
        ⟨⟨false,503⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6166899597938⟩,⟨false,6168423269222⟩⟩, [
        ⟨⟨false,6143808688676⟩,⟨false,6145347733365⟩⟩,
        ⟨⟨true,484540858385⟩,⟨true,484086763891⟩⟩,
        ⟨⟨false,46018539478⟩,⟨false,46083872046⟩⟩, ⟨⟨true,4513164203⟩,⟨true,4504493923⟩⟩,
        ⟨⟨false,459581466⟩,⟨false,460692400⟩⟩, ⟨⟨true,47897474⟩,⟨true,47757445⟩⟩,
        ⟨⟨false,5053531⟩,⟨false,5071369⟩⟩, ⟨⟨true,543566⟩,⟨true,540903⟩⟩,
        ⟨⟨false,58333⟩,⟨false,59152⟩⟩, ⟨⟨true,6705⟩,⟨true,6101⟩⟩,
        ⟨⟨false,483⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6166899597938⟩,⟨false,6168423269222⟩⟩,
        ⟨⟨true,486801199224⟩,⟨true,486347229890⟩⟩,
        ⟨⟨false,46249183510⟩,⟨false,46314632730⟩⟩, ⟨⟨true,4537158411⟩,⟨true,4528462960⟩⟩,
        ⟨⟨false,462118011⟩,⟨false,463232990⟩⟩, ⟨⟨true,48169678⟩,⟨true,48029074⟩⟩,
        ⟨⟨false,5082927⟩,⟨false,5100840⟩⟩, ⟨⟨true,546783⟩,⟨true,544110⟩⟩,
        ⟨⟨false,58686⟩,⟨false,59503⟩⟩, ⟨⟨true,6743⟩,⟨true,6135⟩⟩,
        ⟨⟨false,487⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6190877358272⟩,⟨false,6192406592131⟩⟩, [
        ⟨⟨false,6167733032585⟩,⟨false,6169277708747⟩⟩,
        ⟨⟨true,482947648002⟩,⟨true,482492094463⟩⟩,
        ⟨⟨false,46125093968⟩,⟨false,46190603512⟩⟩, ⟨⟨true,4506006880⟩,⟨true,4497319616⟩⟩,
        ⟨⟨false,460064273⟩,⟨false,461176722⟩⟩, ⟨⟨true,47864789⟩,⟨true,47724590⟩⟩,
        ⟨⟨false,5055732⟩,⟨false,5073627⟩⟩, ⟨⟨true,543438⟩,⟨true,540727⟩⟩,
        ⟨⟨false,58319⟩,⟨false,59186⟩⟩, ⟨⟨true,6721⟩,⟨true,6069⟩⟩,
        ⟨⟨false,467⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6190877358272⟩,⟨false,6192406592131⟩⟩,
        ⟨⟨true,485204400920⟩,⟨true,484748974374⟩⟩,
        ⟨⟨false,46355980043⟩,⟨false,46421606275⟩⟩, ⟨⟨true,4529984693⟩,⟨true,4521272245⟩⟩,
        ⟨⟨false,462601932⟩,⟨false,463718430⟩⟩, ⟨⟨true,48136917⟩,⟨true,47996141⟩⟩,
        ⟨⟨false,5085132⟩,⟨false,5103104⟩⟩, ⟨⟨true,546655⟩,⟨true,543933⟩⟩,
        ⟨⟨false,58672⟩,⟨false,59537⟩⟩, ⟨⟨true,6759⟩,⟨true,6103⟩⟩,
        ⟨⟨false,471⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6206758509700⟩,⟨false,6208292114209⟩⟩, [
        ⟨⟨false,6183560785497⟩,⟨false,6185109884251⟩⟩,
        ⟨⟨true,481651245384⟩,⟨true,481194631363⟩⟩,
        ⟨⟨false,46231581536⟩,⟨false,46297242904⟩⟩, ⟨⟨true,4497234585⟩,⟨true,4488529602⟩⟩,
        ⟨⟨false,460788997⟩,⟨false,461903347⟩⟩, ⟨⟨true,47804767⟩,⟨true,47664331⟩⟩,
        ⟨⟨false,5060697⟩,⟨false,5078659⟩⟩, ⟨⟨true,543046⟩,⟨true,540286⟩⟩,
        ⟨⟨false,58330⟩,⟨false,59245⟩⟩, ⟨⟨true,6737⟩,⟨true,6037⟩⟩,
        ⟨⟨false,451⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6206758509700⟩,⟨false,6208292114209⟩⟩,
        ⟨⟨true,483903599361⟩,⟨true,483447114015⟩⟩,
        ⟨⟨false,46462831034⟩,⟨false,46528609170⟩⟩, ⟨⟨true,4521182284⟩,⟨true,4512452097⟩⟩,
        ⟨⟨false,463329158⟩,⟨false,464447561⟩⟩, ⟨⟨true,48076686⟩,⟨true,47935674⟩⟩,
        ⟨⟨false,5090114⟩,⟨false,5108153⟩⟩, ⟨⟨true,546262⟩,⟨true,543491⟩⟩,
        ⟨⟨false,58683⟩,⟨false,59597⟩⟩, ⟨⟨true,6775⟩,⟨true,6071⟩⟩,
        ⟨⟨false,455⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6217190211116⟩,⟨false,6218727140640⟩⟩, [
        ⟨⟨false,6193943090779⟩,⟨false,6195495551087⟩⟩,
        ⟨⟨true,480641232214⟩,⟨true,480183833191⟩⟩,
        ⟨⟨false,46330038482⟩,⟨false,46395825444⟩⟩, ⟨⟨true,4487617140⟩,⟨true,4478894992⟩⟩,
        ⟨⟨false,461730385⟩,⟨false,462846890⟩⟩, ⟨⟨true,47712451⟩,⟨true,47571717⟩⟩,
        ⟨⟨false,5069748⟩,⟨false,5087790⟩⟩, ⟨⟨true,542176⟩,⟨true,539365⟩⟩,
        ⟨⟨false,58394⟩,⟨false,59358⟩⟩, ⟨⟨true,6753⟩,⟨true,6005⟩⟩,
        ⟨⟨false,435⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6217190211116⟩,⟨false,6218727140640⟩⟩,
        ⟨⟨true,482888760988⟩,⟨true,482431491872⟩⟩,
        ⟨⟨false,46561760282⟩,⟨false,46627664147⟩⟩, ⟨⟨true,4511518510⟩,⟨true,4502771126⟩⟩,
        ⟨⟨false,464275099⟩,⟨false,465395664⟩⟩, ⟨⟨true,47983923⟩,⟨true,47842611⟩⟩,
        ⟨⟨false,5099209⟩,⟨false,5117326⟩⟩, ⟨⟨true,545387⟩,⟨true,542567⟩⟩,
        ⟨⟨false,58748⟩,⟨false,59710⟩⟩, ⟨⟨true,6791⟩,⟨true,6039⟩⟩,
        ⟨⟨false,439⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6223985815641⟩,⟨false,6225525209147⟩⟩, [
        ⟨⟨false,6200695557015⟩,⟨false,6202250505333⟩⟩,
        ⟨⟨true,479880099946⟩,⟨true,479422122297⟩⟩,
        ⟨⟨false,46415964578⟩,⟨false,46481852631⟩⟩, ⟨⟨true,4477901824⟩,⟨true,4469163911⟩⟩,
        ⟨⟨false,462830550⟩,⟨false,463949356⟩⟩, ⟨⟨true,47587692⟩,⟨true,47446605⟩⟩,
        ⟨⟨false,5083898⟩,⟨false,5102028⟩⟩, ⟨⟨true,540586⟩,⟨true,537724⟩⟩,
        ⟨⟨false,58555⟩,⟨false,59568⟩⟩, ⟨⟨true,6756⟩,⟨true,5960⟩⟩,
        ⟨⟨false,419⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6223985815641⟩,⟨false,6225525209147⟩⟩,
        ⟨⟨true,482122751127⟩,⟨true,481664904080⟩⟩,
        ⟨⟨false,46648238719⟩,⟨false,46714243860⟩⟩, ⟨⟨true,4501740544⟩,⟨true,4492977350⟩⟩,
        ⟨⟨false,465382380⟩,⟨false,466505254⟩⟩, ⟨⟨true,47858355⟩,⟨true,47716690⟩⟩,
        ⟨⟨false,5113451⟩,⟨false,5131660⟩⟩, ⟨⟨true,543789⟩,⟨true,540916⟩⟩,
        ⟨⟨false,58910⟩,⟨false,59920⟩⟩, ⟨⟨true,6794⟩,⟨true,5994⟩⟩,
        ⟨⟨false,423⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5725102752839⟩,⟨false,5732021357056⟩⟩, [
        ⟨⟨false,5688355691543⟩,⟨false,5695281755044⟩⟩,
        ⟨⟨true,645907885734⟩,⟨true,644611204619⟩⟩,
        ⟨⟨false,73146292686⟩,⟨false,73352279345⟩⟩, ⟨⟨true,8341390884⟩,⟨true,8311210554⟩⟩,
        ⟨⟨false,945599065⟩,⟨false,949813856⟩⟩, ⟨⟨true,108294473⟩,⟨true,107724136⟩⟩,
        ⟨⟨false,12287779⟩,⟨false,12363293⟩⟩, ⟨⟨true,1413244⟩,⟨true,1403379⟩⟩,
        ⟨⟨false,160462⟩,⟨false,161765⟩⟩, ⟨⟨true,18555⟩,⟨true,18352⟩⟩,
        ⟨⟨false,2078⟩,⟨false,2152⟩⟩, ⟨⟨true,271⟩,⟨true,213⟩⟩], [
        ⟨⟨false,5725102752839⟩,⟨false,5732021357056⟩⟩,
        ⟨⟨true,650085835174⟩,⟨true,648786605026⟩⟩,
        ⟨⟨false,73621348300⟩,⟨false,73828016404⟩⟩, ⟨⟨true,8395633219⟩,⟨true,8365330091⟩⟩,
        ⟨⟨false,951772386⟩,⟨false,956006400⟩⟩, ⟨⟨true,109002334⟩,⟨true,108429202⟩⟩,
        ⟨⟨false,12368409⟩,⟨false,12444306⟩⟩, ⟨⟨true,1422526⟩,⟨true,1412611⟩⟩,
        ⟨⟨false,161519⟩,⟨false,162830⟩⟩, ⟨⟨true,18677⟩,⟨true,18476⟩⟩,
        ⟨⟨false,2092⟩,⟨false,2167⟩⟩, ⟨⟨true,274⟩,⟨true,216⟩⟩, ⟨⟨false,0⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9316766653062⟩,⟨false,9327492358247⟩⟩, [
        ⟨⟨false,9262485991823⟩,⟨false,9273227356916⟩⟩,
        ⟨⟨true,999575979742⟩,⟨true,997596159116⟩⟩,
        ⟨⟨false,108069876638⟩,⟨false,108374237115⟩⟩,
        ⟨⟨true,11815614296⟩,⟨true,11772584724⟩⟩, ⟨⟨false,1289263256⟩,⟨false,1295066329⟩⟩,
        ⟨⟨true,142663346⟩,⟨true,141903454⟩⟩, ⟨⟨false,15692805⟩,⟨false,15790427⟩⟩,
        ⟨⟨true,1755567⟩,⟨true,1743143⟩⟩, ⟨⟨false,194405⟩,⟨false,196025⟩⟩,
        ⟨⟨true,22010⟩,⟨true,21728⟩⟩, ⟨⟨false,2394⟩,⟨false,2522⟩⟩, ⟨⟨true,332⟩,⟨true,222⟩⟩], [
        ⟨⟨false,9316766653062⟩,⟨false,9327492358247⟩⟩,
        ⟨⟨true,1005492487647⟩,⟨true,1003509377429⟩⟩,
        ⟨⟨false,108717473721⟩,⟨false,109022745737⟩⟩,
        ⟨⟨true,11887055680⟩,⟨true,11843864615⟩⟩, ⟨⟨false,1297146157⟩,⟨false,1302973903⟩⟩,
        ⟨⟨true,143542512⟩,⟨true,142779114⟩⟩, ⟨⟨false,15790485⟩,⟨false,15888579⟩⟩,
        ⟨⟨true,1766567⟩,⟨true,1754079⟩⟩, ⟨⟨false,195634⟩,⟨false,197264⟩⟩,
        ⟨⟨true,22149⟩,⟨true,21868⟩⟩, ⟨⟨false,2411⟩,⟨false,2537⟩⟩, ⟨⟨true,335⟩,⟨true,225⟩⟩,
        ⟨⟨true,16⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11549637746814⟩,⟨false,11562398877221⟩⟩, [
        ⟨⟨false,11487437926190⟩,⟨false,11500220859707⟩⟩,
        ⟨⟨true,1187078418680⟩,⟨true,1184745382915⟩⟩,
        ⟨⟨false,123851013257⟩,⟨false,124200751223⟩⟩,
        ⟨⟨true,13154787618⟩,⟨true,13106579374⟩⟩, ⟨⟨false,1402298891⟩,⟨false,1408656718⟩⟩,
        ⟨⟨true,152321140⟩,⟨true,151504067⟩⟩, ⟨⟨false,16510089⟩,⟨false,16613480⟩⟩,
        ⟨⟨true,1825881⟩,⟨true,1812861⟩⟩, ⟨⟨false,200345⟩,⟨false,202063⟩⟩,
        ⟨⟨true,22551⟩,⟨true,22217⟩⟩, ⟨⟨false,2413⟩,⟨false,2591⟩⟩, ⟨⟨true,364⟩,⟨true,206⟩⟩], [
        ⟨⟨false,11549637746814⟩,⟨false,11562398877221⟩⟩,
        ⟨⟨true,1193664499689⟩,⟨true,1191328020186⟩⟩,
        ⟨⟨false,124555333779⟩,⟨false,124906054435⟩⟩,
        ⟨⟨true,13231057880⟩,⟨true,13182677080⟩⟩, ⟨⟨false,1410591937⟩,⟨false,1416975810⟩⟩,
        ⟨⟨true,153235452⟩,⟨true,152414724⟩⟩, ⟨⟨false,16610761⟩,⟨false,16714642⟩⟩,
        ⟨⟨true,1837141⟩,⟨true,1824050⟩⟩, ⟨⟨false,201598⟩,⟨false,203326⟩⟩,
        ⟨⟨true,22692⟩,⟨true,22357⟩⟩, ⟨⟨false,2430⟩,⟨false,2606⟩⟩, ⟨⟨true,367⟩,⟨true,209⟩⟩,
        ⟨⟨true,32⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12925221918930⟩,⟨false,12939032950016⟩⟩, [
        ⟨⟨false,12859696110558⟩,⟨false,12873532802084⟩⟩,
        ⟨⟨true,1282464867470⟩,⟨true,1279952033844⟩⟩,
        ⟨⟨false,130480921860⟩,⟨false,130850781594⟩⟩,
        ⟨⟨true,13620100875⟩,⟨true,13569942899⟩⟩, ⟨⟨false,1434797858⟩,⟨false,1441331441⟩⟩,
        ⟨⟨true,154623540⟩,⟨true,153791259⟩⟩, ⟨⟨false,16671576⟩,⟨false,16776276⟩⟩,
        ⟨⟨true,1837445⟩,⟨true,1824283⟩⟩, ⟨⟨false,201133⟩,⟨false,202908⟩⟩,
        ⟨⟨true,22633⟩,⟨true,22250⟩⟩, ⟨⟨false,2397⟩,⟨false,2623⟩⟩, ⟨⟨true,396⟩,⟨true,190⟩⟩], [
        ⟨⟨false,12925221918930⟩,⟨false,12939032950016⟩⟩,
        ⟨⟨true,1289283406021⟩,⟨true,1286767125300⟩⟩,
        ⟨⟨false,131201546143⟩,⟨false,131572408362⟩⟩,
        ⟨⟨true,13697521368⟩,⟨true,13647188034⟩⟩, ⟨⟨false,1443171928⟩,⟨false,1449731853⟩⟩,
        ⟨⟨true,155543618⟩,⟨true,154707656⟩⟩, ⟨⟨false,16772656⟩,⟨false,16877847⟩⟩,
        ⟨⟨true,1848734⟩,⟨true,1835502⟩⟩, ⟨⟨false,202389⟩,⟨false,204175⟩⟩,
        ⟨⟨true,22775⟩,⟨true,22390⟩⟩, ⟨⟨false,2414⟩,⟨false,2638⟩⟩, ⟨⟨true,399⟩,⟨true,193⟩⟩,
        ⟨⟨true,48⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13765003304756⟩,⟨false,13779330786913⟩⟩, [
        ⟨⟨false,13698217801408⟩,⟨false,13712573045224⟩⟩,
        ⟨⟨true,1328303751946⟩,⟨true,1325700647750⟩⟩,
        ⟨⟨false,132992052983⟩,⟨false,133370368241⟩⟩,
        ⟨⟨true,13759411950⟩,⟨true,13708588318⟩⟩, ⟨⟨false,1442496048⟩,⟨false,1449077971⟩⟩,
        ⟨⟨true,155056655⟩,⟨true,154220990⟩⟩, ⟨⟨false,16695673⟩,⟨false,16800628⟩⟩,
        ⟨⟨true,1838844⟩,⟨true,1825618⟩⟩, ⟨⟨false,201185⟩,⟨false,203010⟩⟩,
        ⟨⟨true,22665⟩,⟨true,22234⟩⟩, ⟨⟨false,2381⟩,⟨false,2655⟩⟩, ⟨⟨true,428⟩,⟨true,174⟩⟩], [
        ⟨⟨false,13765003304756⟩,⟨false,13779330786913⟩⟩,
        ⟨⟨true,1335191825536⟩,⟨true,1332585290010⟩⟩,
        ⟨⟨false,133716539042⟩,⟨false,134095861622⟩⟩,
        ⟨⟨true,13837048623⟩,⟨true,13786049032⟩⟩, ⟨⟨false,1450882214⟩,⟨false,1457490531⟩⟩,
        ⟨⟨true,155977418⟩,⟨true,155138069⟩⟩, ⟨⟨false,16796793⟩,⟨false,16902240⟩⟩,
        ⟨⟨true,1850133⟩,⟨true,1836841⟩⟩, ⟨⟨false,202441⟩,⟨false,204277⟩⟩,
        ⟨⟨true,22807⟩,⟨true,22374⟩⟩, ⟨⟨false,2398⟩,⟨false,2670⟩⟩, ⟨⟨true,431⟩,⟨true,177⟩⟩,
        ⟨⟨true,64⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14273046773025⟩,⟨false,14287611410753⟩⟩, [
        ⟨⟨false,14205856087161⟩,⟨false,14220449471303⟩⟩,
        ⟨⟨true,1348477360330⟩,⟨true,1345829255964⟩⟩,
        ⟨⟨false,133799455051⟩,⟨false,134181054125⟩⟩,
        ⟨⟨true,13792350140⟩,⟨true,13741331189⟩⟩, ⟨⟨false,1443837529⟩,⟨false,1450430122⟩⟩,
        ⟨⟨true,155112710⟩,⟨true,154276460⟩⟩, ⟨⟨false,16697965⟩,⟨false,16802994⟩⟩,
        ⟨⟨true,1838966⟩,⟨true,1825692⟩⟩, ⟨⟨false,201169⟩,⟨false,203042⟩⟩,
        ⟨⟨true,22697⟩,⟨true,22218⟩⟩, ⟨⟨false,2365⟩,⟨false,2687⟩⟩, ⟨⟨true,460⟩,⟨true,158⟩⟩], [
        ⟨⟨false,14273046773025⟩,⟨false,14287611410753⟩⟩,
        ⟨⟨true,1355381856968⟩,⟨true,1352730329545⟩⟩,
        ⟨⟨false,134524614311⟩,⟨false,134907221696⟩⟩,
        ⟨⟨true,13870014753⟩,⟨true,13818819748⟩⟩, ⟨⟨false,1452224858⟩,⟨false,1458843850⟩⟩,
        ⟨⟨true,156033524⟩,⟨true,155193586⟩⟩, ⟨⟨false,16799088⟩,⟨false,16904607⟩⟩,
        ⟨⟨true,1850255⟩,⟨true,1836915⟩⟩, ⟨⟨false,202425⟩,⟨false,204309⟩⟩,
        ⟨⟨true,22839⟩,⟨true,22358⟩⟩, ⟨⟨false,2382⟩,⟨false,2702⟩⟩, ⟨⟨true,463⟩,⟨true,161⟩⟩,
        ⟨⟨true,80⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14577619528965⟩,⟨false,14592281233071⟩⟩, [
        ⟨⟨false,14510332987477⟩,⟨false,14525023806885⟩⟩,
        ⟨⟨true,1356007812734⟩,⟨true,1353337168160⟩⟩,
        ⟨⟨false,133990211270⟩,⟨false,134372916059⟩⟩,
        ⟨⟨true,13797370092⟩,⟨true,13746307775⟩⟩, ⟨⟨false,1443970346⟩,⟨false,1450564530⟩⟩,
        ⟨⟨true,155116399⟩,⟨true,154280058⟩⟩, ⟨⟨false,16698041⟩,⟨false,16803120⟩⟩,
        ⟨⟨true,1838998⟩,⟨true,1825676⟩⟩, ⟨⟨false,201153⟩,⟨false,203074⟩⟩,
        ⟨⟨true,22729⟩,⟨true,22202⟩⟩, ⟨⟨false,2349⟩,⟨false,2719⟩⟩, ⟨⟨true,492⟩,⟨true,142⟩⟩], [
        ⟨⟨false,14577619528965⟩,⟨false,14592281233071⟩⟩,
        ⟨⟨true,1362914807956⟩,⟨true,1360240742306⟩⟩,
        ⟨⟨false,134715437267⟩,⟨false,135099150528⟩⟩,
        ⟨⟨true,13875036530⟩,⟨true,13823798155⟩⟩, ⟨⟨false,1452357725⟩,⟨false,1458978309⟩⟩,
        ⟨⟨true,156037214⟩,⟨true,155197184⟩⟩, ⟨⟨false,16799164⟩,⟨false,16904733⟩⟩,
        ⟨⟨true,1850287⟩,⟨true,1836899⟩⟩, ⟨⟨false,202409⟩,⟨false,204341⟩⟩,
        ⟨⟨true,22871⟩,⟨true,22342⟩⟩, ⟨⟨false,2366⟩,⟨false,2734⟩⟩, ⟨⟨true,495⟩,⟨true,145⟩⟩,
        ⟨⟨true,96⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14758560445295⟩,⟨false,14773253030208⟩⟩, [
        ⟨⟨false,14691263811568⟩,⟨false,14705985588015⟩⟩,
        ⟨⟨true,1357752651291⟩,⟨true,1355070457253⟩⟩,
        ⟨⟨false,134010193727⟩,⟨false,134393148440⟩⟩,
        ⟨⟨true,13797628220⟩,⟨true,13746561173⟩⟩, ⟨⟨false,1443973722⟩,⟨false,1450568027⟩⟩,
        ⟨⟨true,155116474⟩,⟨true,154280085⟩⟩, ⟨⟨false,16698025⟩,⟨false,16803152⟩⟩,
        ⟨⟨true,1839030⟩,⟨true,1825660⟩⟩, ⟨⟨false,201137⟩,⟨false,203106⟩⟩,
        ⟨⟨true,22761⟩,⟨true,22186⟩⟩, ⟨⟨false,2333⟩,⟨false,2751⟩⟩, ⟨⟨true,524⟩,⟨true,126⟩⟩], [
        ⟨⟨false,14758560445295⟩,⟨false,14773253030208⟩⟩,
        ⟨⟨true,1364659774383⟩,⟨true,1361974159299⟩⟩,
        ⟨⟨false,134735421438⟩,⟨false,135119384632⟩⟩,
        ⟨⟨true,13875294684⟩,⟨true,13824051575⟩⟩, ⟨⟨false,1452361101⟩,⟨false,1458981807⟩⟩,
        ⟨⟨true,156037289⟩,⟨true,155197211⟩⟩, ⟨⟨false,16799148⟩,⟨false,16904765⟩⟩,
        ⟨⟨true,1850319⟩,⟨true,1836883⟩⟩, ⟨⟨false,202393⟩,⟨false,204373⟩⟩,
        ⟨⟨true,22903⟩,⟨true,22326⟩⟩, ⟨⟨false,2350⟩,⟨false,2766⟩⟩, ⟨⟨true,527⟩,⟨true,129⟩⟩,
        ⟨⟨true,112⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14865074760782⟩,⟨false,14879784524011⟩⟩, [
        ⟨⟨false,14797775459246⟩,⟨false,14812514443909⟩⟩,
        ⟨⟨true,1357164270276⟩,⟨true,1354475487648⟩⟩,
        ⟨⟨false,134015458623⟩,⟨false,134398494733⟩⟩,
        ⟨⟨true,13797575262⟩,⟨true,13746507024⟩⟩, ⟨⟨false,1443974276⟩,⟨false,1450568640⟩⟩,
        ⟨⟨true,155116487⟩,⟨true,154280050⟩⟩, ⟨⟨false,16698009⟩,⟨false,16803184⟩⟩,
        ⟨⟨true,1839047⟩,⟨true,1825629⟩⟩, ⟨⟨false,201121⟩,⟨false,203138⟩⟩,
        ⟨⟨true,22778⟩,⟨true,22155⟩⟩, ⟨⟨false,2317⟩,⟨false,2783⟩⟩, ⟨⟨true,541⟩,⟨true,95⟩⟩], [
        ⟨⟨false,14865074760782⟩,⟨false,14879784524011⟩⟩,
        ⟨⟨true,1364071366465⟩,⟨true,1361379163045⟩⟩,
        ⟨⟨false,134740686622⟩,⟨false,135124731218⟩⟩,
        ⟨⟨true,13875241722⟩,⟨true,13823997421⟩⟩, ⟨⟨false,1452361656⟩,⟨false,1458982420⟩⟩,
        ⟨⟨true,156037302⟩,⟨true,155197176⟩⟩, ⟨⟨false,16799132⟩,⟨false,16904797⟩⟩,
        ⟨⟨true,1850336⟩,⟨true,1836852⟩⟩, ⟨⟨false,202377⟩,⟨false,204405⟩⟩,
        ⟨⟨true,22920⟩,⟨true,22295⟩⟩, ⟨⟨false,2334⟩,⟨false,2798⟩⟩, ⟨⟨true,544⟩,⟨true,98⟩⟩,
        ⟨⟨true,128⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14927204312981⟩,⟨false,14941933961743⟩⟩, [
        ⟨⟨false,14859890931511⟩,⟨false,14874649878107⟩⟩,
        ⟨⟨true,1355873920389⟩,⟨true,1353180853894⟩⟩,
        ⟨⟨false,134043454989⟩,⟨false,134426657905⟩⟩,
        ⟨⟨true,13796943349⟩,⟨true,13745869536⟩⟩, ⟨⟨false,1443989028⟩,⟨false,1450583598⟩⟩,
        ⟨⟨true,155116157⟩,⟨true,154279665⟩⟩, ⟨⟨false,16697996⟩,⟨false,16803219⟩⟩,
        ⟨⟨true,1839063⟩,⟨true,1825597⟩⟩, ⟨⟨false,201105⟩,⟨false,203170⟩⟩,
        ⟨⟨true,22794⟩,⟨true,22123⟩⟩, ⟨⟨false,2301⟩,⟨false,2815⟩⟩, ⟨⟨true,557⟩,⟨true,63⟩⟩], [
        ⟨⟨false,14927204312981⟩,⟨false,14941933961743⟩⟩,
        ⟨⟨true,1362780698737⟩,⟨true,1360084212348⟩⟩,
        ⟨⟨false,134768690420⟩,⟨false,135152901819⟩⟩,
        ⟨⟨true,13874609632⟩,⟨true,13823359755⟩⟩, ⟨⟨false,1452376412⟩,⟨false,1458997382⟩⟩,
        ⟨⟨true,156036971⟩,⟨true,155196791⟩⟩, ⟨⟨false,16799119⟩,⟨false,16904832⟩⟩,
        ⟨⟨true,1850352⟩,⟨true,1836820⟩⟩, ⟨⟨false,202361⟩,⟨false,204437⟩⟩,
        ⟨⟨true,22936⟩,⟨true,22263⟩⟩, ⟨⟨false,2318⟩,⟨false,2830⟩⟩, ⟨⟨true,560⟩,⟨true,66⟩⟩,
        ⟨⟨true,144⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14963116596722⟩,⟨false,14977863608761⟩⟩, [
        ⟨⟨false,14895779380625⟩,⟨false,14910555767275⟩⟩,
        ⟨⟨true,1354578107834⟩,⟨true,1351882137788⟩⟩,
        ⟨⟨false,134090935034⟩,⟨false,134474329479⟩⟩,
        ⟨⟨true,13795178275⟩,⟨true,13744094363⟩⟩, ⟨⟨false,1444055543⟩,⟨false,1450650646⟩⟩,
        ⟨⟨true,155113639⟩,⟨true,154277076⟩⟩, ⟨⟨false,16698072⟩,⟨false,16803343⟩⟩,
        ⟨⟨true,1839079⟩,⟨true,1825565⟩⟩, ⟨⟨false,201089⟩,⟨false,203202⟩⟩,
        ⟨⟨true,22810⟩,⟨true,22091⟩⟩, ⟨⟨false,2285⟩,⟨false,2847⟩⟩, ⟨⟨true,573⟩,⟨true,31⟩⟩], [
        ⟨⟨false,14963116596722⟩,⟨false,14977863608761⟩⟩,
        ⟨⟨true,1361484000207⟩,⟨true,1358784611460⟩⟩,
        ⟨⟨false,134816203866⟩,⟨false,135200606801⟩⟩,
        ⟨⟨true,13872843281⟩,⟨true,13821583303⟩⟩, ⟨⟨false,1452442976⟩,⟨false,1459064482⟩⟩,
        ⟨⟨true,156034451⟩,⟨true,155194200⟩⟩, ⟨⟨false,16799195⟩,⟨false,16904956⟩⟩,
        ⟨⟨true,1850368⟩,⟨true,1836788⟩⟩, ⟨⟨false,202345⟩,⟨false,204469⟩⟩,
        ⟨⟨true,22952⟩,⟨true,22231⟩⟩, ⟨⟨false,2302⟩,⟨false,2862⟩⟩, ⟨⟨true,576⟩,⟨true,34⟩⟩,
        ⟨⟨true,160⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14983686979827⟩,⟨false,14998447394635⟩⟩, [
        ⟨⟨false,14916322204465⟩,⟨false,14931112052971⟩⟩,
        ⟨⟨true,1353519675715⟩,⟨true,1350821692378⟩⟩,
        ⟨⟨false,134145866592⟩,⟨false,134529441011⟩⟩,
        ⟨⟨true,13792306439⟩,⟨true,13741209323⟩⟩, ⟨⟨false,1444206752⟩,⟨false,1450802780⟩⟩,
        ⟨⟨true,155105643⟩,⟨true,154268975⟩⟩, ⟨⟨false,16698475⟩,⟨false,16803800⟩⟩,
        ⟨⟨true,1839080⟩,⟨true,1825518⟩⟩, ⟨⟨false,201073⟩,⟨false,203234⟩⟩,
        ⟨⟨true,22826⟩,⟨true,22059⟩⟩, ⟨⟨false,2269⟩,⟨false,2879⟩⟩, ⟨⟨true,589⟩,⟨false,1⟩⟩], [
        ⟨⟨false,14983686979827⟩,⟨false,14998447394635⟩⟩,
        ⟨⟨true,1360424127333⟩,⟨true,1357722726358⟩⟩,
        ⟨⟨false,134871211293⟩,⟨false,135255794243⟩⟩,
        ⟨⟨true,13869967417⟩,⟨true,13818694233⟩⟩, ⟨⟨false,1452594402⟩,⟨false,1459216831⟩⟩,
        ⟨⟨true,156026443⟩,⟨true,155186088⟩⟩, ⟨⟨false,16799599⟩,⟨false,16905414⟩⟩,
        ⟨⟨true,1850369⟩,⟨true,1836741⟩⟩, ⟨⟨false,202329⟩,⟨false,204501⟩⟩,
        ⟨⟨true,22968⟩,⟨true,22199⟩⟩, ⟨⟨false,2286⟩,⟨false,2894⟩⟩, ⟨⟨true,592⟩,⟨true,2⟩⟩,
        ⟨⟨true,176⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14995363039099⟩,⟨false,15010133078065⟩⟩, [
        ⟨⟨false,14927971897806⟩,⟨false,14942771408979⟩⟩,
        ⟨⟨true,1352738899120⟩,⟨true,1350039487066⟩⟩,
        ⟨⟨false,134198422523⟩,⟨false,134582150824⟩⟩,
        ⟨⟨true,13788753241⟩,⟨true,13737641801⟩⟩, ⟨⟨false,1444448015⟩,⟨false,1451045305⟩⟩,
        ⟨⟨true,155089211⟩,⟨true,154252395⟩⟩, ⟨⟨false,16699579⟩,⟨false,16804960⟩⟩,
        ⟨⟨true,1839028⟩,⟨true,1825415⟩⟩, ⟨⟨false,201057⟩,⟨false,203266⟩⟩,
        ⟨⟨true,22842⟩,⟨true,22027⟩⟩, ⟨⟨false,2253⟩,⟨false,2911⟩⟩, ⟨⟨true,605⟩,⟨false,33⟩⟩], [
        ⟨⟨false,14995363039099⟩,⟨false,15010133078065⟩⟩,
        ⟨⟨true,1359641568141⟩,⟨true,1356938739159⟩⟩,
        ⟨⟨false,134923888267⟩,⟨false,135308625191⟩⟩,
        ⟨⟨true,13866405961⟩,⟨true,13815118440⟩⟩, ⟨⟨false,1452836232⟩,⟨false,1459459924⟩⟩,
        ⟨⟨true,156009974⟩,⟨true,155169468⟩⟩, ⟨⟨false,16800704⟩,⟨false,16906576⟩⟩,
        ⟨⟨true,1850317⟩,⟨true,1836638⟩⟩, ⟨⟨false,202313⟩,⟨false,204533⟩⟩,
        ⟨⟨true,22984⟩,⟨true,22167⟩⟩, ⟨⟨false,2270⟩,⟨false,2926⟩⟩, ⟨⟨true,608⟩,⟨false,30⟩⟩,
        ⟨⟨true,192⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15001930609766⟩,⟨false,15016707226925⟩⟩, [
        ⟨⟨false,14934516995098⟩,⟨false,14949323105960⟩⟩,
        ⟨⟨true,1352198271623⟩,⟨true,1349497850528⟩⟩,
        ⟨⟨false,134243207987⟩,⟨false,134627060383⟩⟩,
        ⟨⟨true,13785032461⟩,⟨true,13733907142⟩⟩, ⟨⟨false,1444758033⟩,⟨false,1451356795⟩⟩,
        ⟨⟨true,155063326⟩,⟨true,154226318⟩⟩, ⟨⟨false,16701726⟩,⟨false,16807169⟩⟩,
        ⟨⟨true,1838868⟩,⟨true,1825207⟩⟩, ⟨⟨false,201048⟩,⟨false,203305⟩⟩,
        ⟨⟨true,22858⟩,⟨true,21995⟩⟩, ⟨⟨false,2237⟩,⟨false,2943⟩⟩, ⟨⟨true,621⟩,⟨false,65⟩⟩], [
        ⟨⟨false,15001930609766⟩,⟨false,15016707226925⟩⟩,
        ⟨⟨true,1359099073486⟩,⟨true,1356395235563⟩⟩,
        ⟨⟨false,134968829307⟩,⟨false,135353690472⟩⟩,
        ⟨⟨true,13862672179⟩,⟨true,13811370754⟩⟩, ⟨⟨false,1453147339⟩,⟨false,1459772505⟩⟩,
        ⟨⟨true,155983999⟩,⟨true,155143299⟩⟩, ⟨⟨false,16802859⟩,⟨false,16908793⟩⟩,
        ⟨⟨true,1850157⟩,⟨true,1836429⟩⟩, ⟨⟨false,202304⟩,⟨false,204572⟩⟩,
        ⟨⟨true,23000⟩,⟨true,22135⟩⟩, ⟨⟨false,2254⟩,⟨false,2958⟩⟩, ⟨⟨true,624⟩,⟨false,62⟩⟩,
        ⟨⟨true,208⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15005591340363⟩,⟨false,15020372290435⟩⟩, [
        ⟨⟨false,14938160030164⟩,⟨false,14952970483733⟩⟩,
        ⟨⟨true,1351840306215⟩,⟨true,1349139185177⟩⟩,
        ⟨⟨false,134278454778⟩,⟨false,134662403605⟩⟩,
        ⟨⟨true,13781554774⟩,⟨true,13730416988⟩⟩, ⟨⟨false,1445101873⟩,⟨false,1451702182⟩⟩,
        ⟨⟨true,155029279⟩,⟨true,154192050⟩⟩, ⟨⟨false,16705085⟩,⟨false,16810597⟩⟩,
        ⟨⟨true,1838556⟩,⟨true,1824844⟩⟩, ⟨⟨false,201057⟩,⟨false,203362⟩⟩,
        ⟨⟨true,22874⟩,⟨true,21963⟩⟩, ⟨⟨false,2221⟩,⟨false,2975⟩⟩, ⟨⟨true,637⟩,⟨false,97⟩⟩], [
        ⟨⟨false,15005591340363⟩,⟨false,15020372290435⟩⟩,
        ⟨⟨true,1358739362048⟩,⟨true,1356034823769⟩⟩,
        ⟨⟨false,135004248735⟩,⟨false,135389206518⟩⟩,
        ⟨⟨true,13859177385⟩,⟨true,13807863462⟩⟩, ⟨⟨false,1453492877⟩,⟨false,1460119595⟩⟩,
        ⟨⟨true,155949782⟩,⟨true,155108859⟩⟩, ⟨⟨false,16806235⟩,⟨false,16912238⟩⟩,
        ⟨⟨true,1849842⟩,⟨true,1836065⟩⟩, ⟨⟨false,202313⟩,⟨false,204629⟩⟩,
        ⟨⟨true,23016⟩,⟨true,22103⟩⟩, ⟨⟨false,2238⟩,⟨false,2990⟩⟩, ⟨⟨true,640⟩,⟨false,94⟩⟩,
        ⟨⟨true,224⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15007613359834⟩,⟨false,15022397080625⟩⟩, [
        ⟨⟨false,14940168913059⟩,⟨false,14954982140069⟩⟩,
        ⟨⟨true,1351611293742⟩,⟨true,1348909697283⟩⟩,
        ⟨⟨false,134304602836⟩,⟨false,134688624478⟩⟩,
        ⟨⟨true,13778564629⟩,⟨true,13727416277⟩⟩, ⟨⟨false,1445444330⟩,⟨false,1452046140⟩⟩,
        ⟨⟨true,154990015⟩,⟨true,154152541⟩⟩, ⟨⟨false,16709574⟩,⟨false,16815162⟩⟩,
        ⟨⟨true,1838061⟩,⟨true,1824296⟩⟩, ⟨⟨false,201094⟩,⟨false,203447⟩⟩,
        ⟨⟨true,22890⟩,⟨true,21931⟩⟩, ⟨⟨false,2205⟩,⟨false,3007⟩⟩, ⟨⟨true,653⟩,⟨false,129⟩⟩], [
        ⟨⟨false,15007613359834⟩,⟨false,15022397080625⟩⟩,
        ⟨⟨true,1358508847315⟩,⟨true,1355803832845⟩⟩,
        ⟨⟨false,135030568858⟩,⟨false,135415599667⟩⟩,
        ⟨⟨true,13856167504⟩,⟨true,13804842972⟩⟩, ⟨⟨false,1453837600⟩,⟨false,1460465827⟩⟩,
        ⟨⟨true,155910255⟩,⟨true,155069090⟩⟩, ⟨⟨false,16810754⟩,⟨false,16916834⟩⟩,
        ⟨⟨true,1849342⟩,⟨true,1835514⟩⟩, ⟨⟨false,202350⟩,⟨false,204714⟩⟩,
        ⟨⟨true,23032⟩,⟨true,22071⟩⟩, ⟨⟨false,2222⟩,⟨false,3022⟩⟩, ⟨⟨true,656⟩,⟨false,126⟩⟩,
        ⟨⟨true,240⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,883536129463⟩,⟨true,873719061358⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,883536129463⟩,⟨true,873719061358⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z11B0
