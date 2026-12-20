import Discharge.CalEarly.P3Z99D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z99B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z99D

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

private def midA : Iv := ⟨⟨false,22739941015659⟩,⟨false,22741980684997⟩⟩
private def halfA : Iv := ⟨⟨false,4016804147168⟩,⟨false,4016867565708⟩⟩
private def midB : Iv := ⟨⟨false,30764400195622⟩,⟨false,30765451739561⟩⟩
private def halfB : Iv := ⟨⟨false,4006603488855⟩,⟨false,4007655032794⟩⟩
private def midDiff : Iv := ⟨⟨true,8024459179965⟩,⟨true,8023471054560⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142129996171⟩,⟨true,4142071523836⟩⟩,
    ⟨⟨false,132073029299⟩,⟨false,132073959392⟩⟩, ⟨⟨false,1182201382⟩,⟨false,1182292321⟩⟩,
    ⟨⟨true,13610861⟩,⟨true,13610727⟩⟩, ⟨⟨true,1050186⟩,⟨true,1050093⟩⟩,
    ⟨⟨false,10873⟩,⟨false,10878⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142074355820⟩,⟨false,4142127199904⟩⟩,
    ⟨⟨false,127106799384⟩,⟨false,127142833575⟩⟩, ⟨⟨false,1368966948⟩,⟨false,1369641003⟩⟩,
    ⟨⟨true,10858658⟩,⟨true,10845694⟩⟩, ⟨⟨true,1149479⟩,⟨true,1148180⟩⟩,
    ⟨⟨false,3729⟩,⟨false,3753⟩⟩, ⟨⟨false,1641⟩,⟨false,1649⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1855092866910⟩,⟨false,1855705008528⟩⟩, [
        ⟨⟨false,1843433487181⟩,⟨false,1844052234828⟩⟩,
        ⟨⟨true,206936466584⟩,⟨true,206761814401⟩⟩,
        ⟨⟨false,23222539009⟩,⟨false,23254211402⟩⟩, ⟨⟨true,2616749031⟩,⟨true,2611804244⟩⟩,
        ⟨⟨false,294142125⟩,⟨false,294857780⟩⟩, ⟨⟨true,33269523⟩,⟨true,33170547⟩⟩,
        ⟨⟨false,3745569⟩,⟨false,3758878⟩⟩, ⟨⟨true,425256⟩,⟨true,423480⟩⟩,
        ⟨⟨false,47927⟩,⟨false,48186⟩⟩, ⟨⟨true,5488⟩,⟨true,5410⟩⟩,
        ⟨⟨false,592⟩,⟨false,646⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1855092866910⟩,⟨false,1855705008528⟩⟩,
        ⟨⟨true,208247741630⟩,⟨true,208073137728⟩⟩,
        ⟨⟨false,23370221782⟩,⟨false,23401968457⟩⟩, ⟨⟨true,2633420964⟩,⟨true,2628458639⟩⟩,
        ⟨⟨false,296022738⟩,⟨false,296741426⟩⟩, ⟨⟨true,33482624⟩,⟨true,33383179⟩⟩,
        ⟨⟨false,3769643⟩,⟨false,3783014⟩⟩, ⟨⟨true,427994⟩,⟨true,426207⟩⟩,
        ⟨⟨false,48237⟩,⟨false,48495⟩⟩, ⟨⟨true,5523⟩,⟨true,5447⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3203284932289⟩,⟨false,3204290608790⟩⟩, [
        ⟨⟨false,3185195736803⟩,⟨false,3186212723028⟩⟩,
        ⟨⟨true,338058195099⟩,⟨true,337768113332⟩⟩,
        ⟨⟨false,36037084637⟩,⟨false,36087704453⟩⟩, ⟨⟨true,3875114722⟩,⟨true,3867546162⟩⟩,
        ⟨⟨false,417416783⟩,⟨false,418466996⟩⟩, ⟨⟨true,45433233⟩,⟨true,45293589⟩⟩,
        ⟨⟨false,4939824⟩,⟨false,4957947⟩⟩, ⟨⟨true,543676⟩,⟨true,541312⟩⟩,
        ⟨⟨false,59555⟩,⟨false,59919⟩⟩, ⟨⟨true,6672⟩,⟨true,6540⟩⟩,
        ⟨⟨false,681⟩,⟨false,785⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3203284932289⟩,⟨false,3204290608790⟩⟩,
        ⟨⟨true,339999479414⟩,⟨true,339709521389⟩⟩,
        ⟨⟨false,36246622537⟩,⟨false,36297347877⟩⟩, ⟨⟨true,3897876605⟩,⟨true,3890283550⟩⟩,
        ⟨⟨false,419896650⟩,⟨false,420950972⟩⟩, ⟨⟨true,45705612⟩,⟨true,45565358⟩⟩,
        ⟨⟨false,4969743⟩,⟨false,4987945⟩⟩, ⟨⟨true,546992⟩,⟨true,544620⟩⟩,
        ⟨⟨false,59922⟩,⟨false,60283⟩⟩, ⟨⟨true,6715⟩,⟨true,6582⟩⟩,
        ⟨⟨false,685⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4174952392138⟩,⟨false,4176204740655⟩⟩, [
        ⟨⟨false,4153505622518⟩,⟨false,4154772439857⟩⟩,
        ⟨⟨true,418546052431⟩,⟨true,418180011158⟩⟩,
        ⟨⟨false,42731833998⟩,⟨false,42793494245⟩⟩, ⟨⟨true,4435220579⟩,⟨true,4426326753⟩⟩,
        ⟨⟨false,464171247⟩,⟨false,465367017⟩⟩, ⟨⟨true,49369995⟩,⟨true,49215139⟩⟩,
        ⟨⟨false,5269513⟩,⟨false,5289202⟩⟩, ⟨⟨true,571629⟩,⟨true,569079⟩⟩,
        ⟨⟨false,61879⟩,⟨false,62304⟩⟩, ⟨⟨true,6898⟩,⟨true,6715⟩⟩,
        ⟨⟨false,674⟩,⟨false,826⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4174952392138⟩,⟨false,4176204740655⟩⟩,
        ⟨⟨true,420767519640⟩,⟨true,420401662677⟩⟩,
        ⟨⟨false,42964820679⟩,⟨false,43026598798⟩⟩, ⟨⟨true,4459951785⟩,⟨true,4451030939⟩⟩,
        ⟨⟨false,466816475⟩,⟨false,468016689⟩⟩, ⟨⟨true,49656350⟩,⟨true,49500839⟩⟩,
        ⟨⟨false,5300608⟩,⟨false,5320380⟩⟩, ⟨⟨true,575043⟩,⟨true,572488⟩⟩,
        ⟨⟨false,62253⟩,⟨false,62676⟩⟩, ⟨⟨true,6941⟩,⟨true,6758⟩⟩,
        ⟨⟨false,678⟩,⟨false,832⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4869438129456⟩,⟨false,4870840402291⟩⟩, [
        ⟨⟨false,4846360883408⟩,⟨false,4847779619691⟩⟩,
        ⟨⟨true,465973223833⟩,⟨true,465557278902⟩⟩,
        ⟨⟨false,45983799084⟩,⟨false,46051679819⟩⟩, ⟨⟨true,4659894511⟩,⟨true,4650373758⟩⟩,
        ⟨⟨false,479663414⟩,⟨false,480916682⟩⟩, ⟨⟨true,50450043⟩,⟨true,50290163⟩⟩,
        ⟨⟨false,5344351⟩,⟨false,5364493⟩⟩, ⟨⟨true,576915⟩,⟨true,574289⟩⟩,
        ⟨⟨false,62222⟩,⟨false,62698⟩⟩, ⟨⟨true,6947⟩,⟨true,6716⟩⟩,
        ⟨⟨false,658⟩,⟨false,858⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4869438129456⟩,⟨false,4870840402291⟩⟩,
        ⟨⟨true,468306987288⟩,⟨true,467891264076⟩⟩,
        ⟨⟨false,46224553339⟩,⟨false,46292556470⟩⟩, ⟨⟨true,4685165546⟩,⟨true,4675616959⟩⟩,
        ⟨⟨false,482346172⟩,⟨false,483603978⟩⟩, ⟨⟨true,50739030⟩,⟨true,50578484⟩⟩,
        ⟨⟨false,5375630⟩,⟨false,5395857⟩⟩, ⟨⟨true,580342⟩,⟨true,577710⟩⟩,
        ⟨⟨false,62597⟩,⟨false,63071⟩⟩, ⟨⟨true,6990⟩,⟨true,6759⟩⟩,
        ⟨⟨false,662⟩,⟨false,864⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5361691595264⟩,⟨false,5363181459142⟩⟩, [
        ⟨⟨false,5337900680625⟩,⟨false,5339408175046⟩⟩,
        ⟨⟨true,492375381551⟩,⟨true,491926634922⟩⟩,
        ⟨⟨false,47407240897⟩,⟨false,47478461201⟩⟩, ⟨⟨true,4737468342⟩,⟨true,4727677967⟩⟩,
        ⟨⟨false,483886176⟩,⟨false,485159188⟩⟩, ⟨⟨true,50683391⟩,⟨true,50522109⟩⟩,
        ⟨⟨false,5357144⟩,⟨false,5377412⟩⟩, ⟨⟨true,577656⟩,⟨true,574975⟩⟩,
        ⟨⟨false,62237⟩,⟨false,62762⟩⟩, ⟨⟨true,6979⟩,⟨true,6700⟩⟩,
        ⟨⟨false,642⟩,⟨false,890⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5361691595264⟩,⟨false,5363181459142⟩⟩,
        ⟨⟨true,494747884246⟩,⟨true,494299377987⟩⟩,
        ⟨⟨false,47650112325⟩,⟨false,47721456524⟩⟩, ⟨⟨true,4762855905⟩,⟨true,4753037470⟩⟩,
        ⟨⟨false,486575359⟩,⟨false,487852929⟩⟩, ⟨⟨true,50972735⟩,⟨true,50810787⟩⟩,
        ⟨⟨false,5388445⟩,⟨false,5408795⟩⟩, ⟨⟨true,581085⟩,⟨true,578397⟩⟩,
        ⟨⟨false,62612⟩,⟨false,63135⟩⟩, ⟨⟨true,7022⟩,⟨true,6743⟩⟩,
        ⟨⟨false,646⟩,⟨false,896⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5707705867473⟩,⟨false,5709244189551⟩⟩, [
        ⟨⟨false,5683650152269⟩,⟨false,5685206717898⟩⟩,
        ⟨⟨true,505827309227⟩,⟨true,505356930145⟩⟩,
        ⟨⟨false,47935187487⟩,⟨false,48008067800⟩⟩, ⟨⟨true,4758558400⟩,⟨true,4748668440⟩⟩,
        ⟨⟨false,484729659⟩,⟨false,486008108⟩⟩, ⟨⟨true,50717919⟩,⟨true,50556327⟩⟩,
        ⟨⟨false,5358523⟩,⟨false,5378850⟩⟩, ⟨⟨true,577740⟩,⟨true,575010⟩⟩,
        ⟨⟨false,62221⟩,⟨false,62794⟩⟩, ⟨⟨true,7011⟩,⟨true,6684⟩⟩,
        ⟨⟨false,626⟩,⟨false,922⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5707705867473⟩,⟨false,5709244189551⟩⟩,
        ⟨⟨true,508210332763⟩,⟨true,507740201188⟩⟩,
        ⟨⟨false,48178481976⟩,⟨false,48251486611⟩⟩, ⟨⟨true,4783963180⟩,⟨true,4774045113⟩⟩,
        ⟨⟨false,487419544⟩,⟨false,488702557⟩⟩, ⟨⟨true,51007291⟩,⟨true,50845034⟩⟩,
        ⟨⟨false,5389824⟩,⟨false,5410235⟩⟩, ⟨⟨true,581169⟩,⟨true,578432⟩⟩,
        ⟨⟨false,62596⟩,⟨false,63167⟩⟩, ⟨⟨true,7054⟩,⟨true,6727⟩⟩,
        ⟨⟨false,630⟩,⟨false,928⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5948906821244⟩,⟨false,5950469794507⟩⟩, [
        ⟨⟨false,5924779292762⟩,⟨false,5926360774636⟩⟩,
        ⟨⟨true,511622234347⟩,⟨true,511137499671⟩⟩,
        ⟨⟨false,48078169462⟩,⟨false,48151761231⟩⟩, ⟨⟨true,4762222410⟩,⟨true,4752304851⟩⟩,
        ⟨⟨false,484824379⟩,⟨false,486103839⟩⟩, ⟨⟨true,50720492⟩,⟨true,50558824⟩⟩,
        ⟨⟨false,5358566⟩,⟨false,5378942⟩⟩, ⟨⟨true,577772⟩,⟨true,574994⟩⟩,
        ⟨⟨false,62205⟩,⟨false,62826⟩⟩, ⟨⟨true,7043⟩,⟨true,6668⟩⟩,
        ⟨⟨false,610⟩,⟨false,954⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5948906821244⟩,⟨false,5950469794507⟩⟩,
        ⟨⟨true,514007082462⟩,⟨true,513522596958⟩⟩,
        ⟨⟨false,48321511527⟩,⟨false,48395227712⟩⟩, ⟨⟨true,4787628463⟩,⟨true,4777682789⟩⟩,
        ⟨⟨false,487514299⟩,⟨false,488798325⟩⟩, ⟨⟨true,51009864⟩,⟨true,50847533⟩⟩,
        ⟨⟨false,5389867⟩,⟨false,5410327⟩⟩, ⟨⟨true,581201⟩,⟨true,578416⟩⟩,
        ⟨⟨false,62580⟩,⟨false,63199⟩⟩, ⟨⟨true,7086⟩,⟨true,6711⟩⟩,
        ⟨⟨false,614⟩,⟨false,960⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6115648360378⟩,⟨false,6117222072467⟩⟩, [
        ⟨⟨false,6091512410718⟩,⟨false,6093104694490⟩⟩,
        ⟨⟨true,513138054790⟩,⟨true,512643709221⟩⟩,
        ⟨⟨false,48094848694⟩,⟨false,48168639272⟩⟩, ⟨⟨true,4762430459⟩,⟨true,4752509259⟩⟩,
        ⟨⟨false,484827015⟩,⟨false,486106575⟩⟩, ⟨⟨true,50720556⟩,⟨true,50558839⟩⟩,
        ⟨⟨false,5358550⟩,⟨false,5378974⟩⟩, ⟨⟨true,577804⟩,⟨true,574978⟩⟩,
        ⟨⟨false,62189⟩,⟨false,62858⟩⟩, ⟨⟨true,7075⟩,⟨true,6652⟩⟩,
        ⟨⟨false,594⟩,⟨false,986⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6115648360378⟩,⟨false,6117222072467⟩⟩,
        ⟨⟨true,515523006008⟩,⟨true,515028909639⟩⟩,
        ⟨⟨false,48338192093⟩,⟨false,48412107107⟩⟩, ⟨⟨true,4787836529⟩,⟨true,4777887213⟩⟩,
        ⟨⟨false,487516935⟩,⟨false,488801061⟩⟩, ⟨⟨true,51009928⟩,⟨true,50847548⟩⟩,
        ⟨⟨false,5389851⟩,⟨false,5410359⟩⟩, ⟨⟨true,581233⟩,⟨true,578400⟩⟩,
        ⟨⟨false,62564⟩,⟨false,63231⟩⟩, ⟨⟨true,7118⟩,⟨true,6695⟩⟩,
        ⟨⟨false,598⟩,⟨false,992⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6229957314564⟩,⟨false,6231538345960⟩⟩, [
        ⟨⟨false,6205818262545⟩,⟨false,6207417896799⟩⟩,
        ⟨⟨true,512461774041⟩,⟨true,511960912672⟩⟩,
        ⟨⟨false,48100978761⟩,⟨false,48174855980⟩⟩, ⟨⟨true,4762367802⟩,⟨true,4752445298⟩⟩,
        ⟨⟨false,484827683⟩,⟨false,486107306⟩⟩, ⟨⟨true,50720569⟩,⟨true,50558804⟩⟩,
        ⟨⟨false,5358534⟩,⟨false,5379006⟩⟩, ⟨⟨true,577821⟩,⟨true,574947⟩⟩,
        ⟨⟨false,62173⟩,⟨false,62890⟩⟩, ⟨⟨true,7092⟩,⟨true,6621⟩⟩,
        ⟨⟨false,578⟩,⟨false,1018⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6229957314564⟩,⟨false,6231538345960⟩⟩,
        ⟨⟨true,514846693458⟩,⟨true,514346081581⟩⟩,
        ⟨⟨false,48344322509⟩,⟨false,48418324164⟩⟩, ⟨⟨true,4787773867⟩,⟨true,4777823248⟩⟩,
        ⟨⟨false,487517603⟩,⟨false,488801792⟩⟩, ⟨⟨true,51009941⟩,⟨true,50847513⟩⟩,
        ⟨⟨false,5389835⟩,⟨false,5410391⟩⟩, ⟨⟨true,581250⟩,⟨true,578369⟩⟩,
        ⟨⟨false,62548⟩,⟨false,63263⟩⟩, ⟨⟨true,7135⟩,⟨true,6664⟩⟩,
        ⟨⟨false,582⟩,⟨false,1024⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6307669162233⟩,⟨false,6309258450252⟩⟩, [
        ⟨⟨false,6283512170430⟩,⟨false,6285120147448⟩⟩,
        ⟨⟨true,510830901155⟩,⟨true,510325560912⟩⟩,
        ⟨⟨false,48136677742⟩,⟨false,48210734272⟩⟩, ⟨⟨true,4761556324⟩,⟨true,4751627590⟩⟩,
        ⟨⟨false,484846738⟩,⟨false,486126583⟩⟩, ⟨⟨true,50720131⟩,⟨true,50558314⟩⟩,
        ⟨⟨false,5358524⟩,⟨false,5379044⟩⟩, ⟨⟨true,577837⟩,⟨true,574915⟩⟩,
        ⟨⟨false,62157⟩,⟨false,62922⟩⟩, ⟨⟨true,7108⟩,⟨true,6589⟩⟩,
        ⟨⟨false,562⟩,⟨false,1050⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6307669162233⟩,⟨false,6309258450252⟩⟩,
        ⟨⟨true,513215412655⟩,⟨true,512710323031⟩⟩,
        ⟨⟨false,48380031072⟩,⟨false,48454212041⟩⟩, ⟨⟨true,4786962156⟩,⟨true,4777005308⟩⟩,
        ⟨⟨false,487536665⟩,⟨false,488821075⟩⟩, ⟨⟨true,51009503⟩,⟨true,50847023⟩⟩,
        ⟨⟨false,5389825⟩,⟨false,5410429⟩⟩, ⟨⟨true,581266⟩,⟨true,578337⟩⟩,
        ⟨⟨false,62532⟩,⟨false,63295⟩⟩, ⟨⟨true,7151⟩,⟨true,6632⟩⟩,
        ⟨⟨false,566⟩,⟨false,1056⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6360062242934⟩,⟨false,6361659325693⟩⟩, [
        ⟨⟨false,6335870460648⟩,⟨false,6337486332304⟩⟩,
        ⟨⟨true,508939086213⟩,⟨true,508430632306⟩⟩,
        ⟨⟨false,48206027395⟩,⟨false,48280298053⟩⟩, ⟨⟨true,4758978172⟩,⟨true,4749037758⟩⟩,
        ⟨⟨false,484943858⟩,⟨false,486224330⟩⟩, ⟨⟨true,50716446⟩,⟨true,50554556⟩⟩,
        ⟨⟨false,5358643⟩,⟨false,5379213⟩⟩, ⟨⟨true,577853⟩,⟨true,574883⟩⟩,
        ⟨⟨false,62141⟩,⟨false,62954⟩⟩, ⟨⟨true,7124⟩,⟨true,6557⟩⟩,
        ⟨⟨false,546⟩,⟨false,1082⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6360062242934⟩,⟨false,6361659325693⟩⟩,
        ⟨⟨true,511322304345⟩,⟨true,510814102878⟩⟩,
        ⟨⟨false,48449429466⟩,⟨false,48523824547⟩⟩, ⟨⟨true,4784382143⟩,⟨true,4774413615⟩⟩,
        ⟨⟨false,487633857⟩,⟨false,488918893⟩⟩, ⟨⟨true,51005815⟩,⟨true,50843262⟩⟩,
        ⟨⟨false,5389945⟩,⟨false,5410598⟩⟩, ⟨⟨true,581282⟩,⟨true,578305⟩⟩,
        ⟨⟨false,62516⟩,⟨false,63327⟩⟩, ⟨⟨true,7167⟩,⟨true,6600⟩⟩,
        ⟨⟨false,550⟩,⟨false,1088⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6395092260327⟩,⟨false,6396696055321⟩⟩, [
        ⟨⟨false,6370853910761⟩,⟨false,6372476586841⟩⟩,
        ⟨⟨true,507143069346⟩,⟨true,506632429552⟩⟩,
        ⟨⟨false,48298900639⟩,⟨false,48373382393⟩⟩, ⟨⟨true,4754140980⟩,⟨true,4744184741⟩⟩,
        ⟨⟨false,485197555⟩,⟨false,486479151⟩⟩, ⟨⟨true,50703071⟩,⟨true,50541062⟩⟩,
        ⟨⟨false,5359331⟩,⟨false,5379955⟩⟩, ⟨⟨true,577838⟩,⟨true,574820⟩⟩,
        ⟨⟨false,62125⟩,⟨false,62986⟩⟩, ⟨⟨true,7140⟩,⟨true,6525⟩⟩,
        ⟨⟨false,530⟩,⟨false,1114⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6395092260327⟩,⟨false,6396696055321⟩⟩,
        ⟨⟨true,509523862179⟩,⟨true,509013476965⟩⟩,
        ⟨⟨false,48542429923⟩,⟨false,48617036110⟩⟩, ⟨⟨true,4779538233⟩,⟨true,4769553874⟩⟩,
        ⟨⟨false,487887908⟩,⟨false,489174072⟩⟩, ⟨⟨true,50992422⟩,⟨true,50829749⟩⟩,
        ⟨⟨false,5390635⟩,⟨false,5411341⟩⟩, ⟨⟨true,581267⟩,⟨true,578242⟩⟩,
        ⟨⟨false,62500⟩,⟨false,63359⟩⟩, ⟨⟨true,7183⟩,⟨true,6568⟩⟩,
        ⟨⟨false,534⟩,⟨false,1120⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6418318905530⟩,⟨false,6419928153341⟩⟩, [
        ⟨⟨false,6394028776605⟩,⟨false,6395656981019⟩⟩,
        ⟨⟨true,505599365470⟩,⟨true,505087179672⟩⟩,
        ⟨⟨false,48402171898⟩,⟨false,48476842875⟩⟩, ⟨⟨true,4747202260⟩,⟨true,4737227776⟩⟩,
        ⟨⟨false,485665753⟩,⟨false,486948976⟩⟩, ⟨⟨true,50671366⟩,⟨true,50509180⟩⟩,
        ⟨⟨false,5361469⟩,⟨false,5382148⟩⟩, ⟨⟨true,577716⟩,⟨true,574649⟩⟩,
        ⟨⟨false,62111⟩,⟨false,63020⟩⟩, ⟨⟨true,7156⟩,⟨true,6493⟩⟩,
        ⟨⟨false,514⟩,⟨false,1146⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6418318905530⟩,⟨false,6419928153341⟩⟩,
        ⟨⟨true,507976679380⟩,⟨true,507464750215⟩⟩,
        ⟨⟨false,48645935937⟩,⟨false,48720731391⟩⟩, ⟨⟨true,4772583602⟩,⟨true,4762580987⟩⟩,
        ⟨⟨false,488357190⟩,⟨false,489644982⟩⟩, ⟨⟨true,50960644⟩,⟨true,50797791⟩⟩,
        ⟨⟨false,5392775⟩,⟨false,5413538⟩⟩, ⟨⟨true,581144⟩,⟨true,578071⟩⟩,
        ⟨⟨false,62486⟩,⟨false,63393⟩⟩, ⟨⟨true,7199⟩,⟨true,6536⟩⟩,
        ⟨⟨false,518⟩,⟨false,1152⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6433591482892⟩,⟨false,6435204979988⟩⟩, [
        ⟨⟨false,6409249943923⟩,⟨false,6410882454637⟩⟩,
        ⟨⟨true,504352032967⟩,⟨true,503838737712⟩⟩,
        ⟨⟨false,48504679723⟩,⟨false,48579511145⟩⟩, ⟨⟨true,4738753565⟩,⟨true,4728760268⟩⟩,
        ⟨⟨false,486364096⟩,⟨false,487649346⟩⟩, ⟨⟨true,50613498⟩,⟨true,50451062⟩⟩,
        ⟨⟨false,5366258⟩,⟨false,5387006⟩⟩, ⟨⟨true,577339⟩,⟨true,574223⟩⟩,
        ⟨⟨false,62121⟩,⟨false,63078⟩⟩, ⟨⟨true,7172⟩,⟨true,6461⟩⟩,
        ⟨⟨false,498⟩,⟨false,1178⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6433591482892⟩,⟨false,6435204979988⟩⟩,
        ⟨⟨true,506725109609⟩,⟨true,506212072912⟩⟩,
        ⟨⟨false,48748794005⟩,⟨false,48823749980⟩⟩, ⟨⟨true,4764105876⟩,⟨true,4754084424⟩⟩,
        ⟨⟨false,489057947⟩,⟨false,490347766⟩⟩, ⟨⟨true,50902576⟩,⟨true,50739474⟩⟩,
        ⟨⟨false,5397581⟩,⟨false,5418412⟩⟩, ⟨⟨true,580766⟩,⟨true,577642⟩⟩,
        ⟨⟨false,62496⟩,⟨false,63451⟩⟩, ⟨⟨true,7215⟩,⟨true,6504⟩⟩,
        ⟨⟨false,502⟩,⟨false,1184⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6443550532493⟩,⟨false,6445167236470⟩⟩, [
        ⟨⟨false,6419161767848⟩,⟨false,6420797525755⟩⟩,
        ⟨⟨true,503387153790⟩,⟨true,502873049576⟩⟩,
        ⟨⟨false,48598799293⟩,⟨false,48673761831⟩⟩, ⟨⟨true,4729553689⟩,⟨true,4719542354⟩⟩,
        ⟨⟨false,487265211⟩,⟨false,488552740⟩⟩, ⟨⟨true,50525075⟩,⟨true,50362322⟩⟩,
        ⟨⟨false,5374932⟩,⟨false,5395760⟩⟩, ⟨⟨true,576506⟩,⟨true,573340⟩⟩,
        ⟨⟨false,62182⟩,⟨false,63187⟩⟩, ⟨⟨true,7188⟩,⟨true,6429⟩⟩,
        ⟨⟨false,482⟩,⟨false,1210⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6443550532493⟩,⟨false,6445167236470⟩⟩,
        ⟨⟨true,505755614174⟩,⟨true,505241769959⟩⟩,
        ⟨⟨false,48843365729⟩,⟨false,48918452947⟩⟩, ⟨⟨true,4754861624⟩,⟨true,4744822094⟩⟩,
        ⟨⟨false,489963428⟩,⟨false,491255529⟩⟩, ⟨⟨true,50813721⟩,⟨true,50650303⟩⟩,
        ⟨⟨false,5406299⟩,⟨false,5427209⟩⟩, ⟨⟨true,579930⟩,⟨true,576753⟩⟩,
        ⟨⟨false,62557⟩,⟨false,63560⟩⟩, ⟨⟨true,7231⟩,⟨true,6472⟩⟩,
        ⟨⟨false,486⟩,⟨false,1216⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6449990789073⟩,⟨false,6451609850805⟩⟩, [
        ⟨⟨false,6425561073444⟩,⟨false,6427199215904⟩⟩,
        ⟨⟨true,502665260989⟩,⟨true,502150569289⟩⟩,
        ⟨⟨false,48680360008⟩,⟨false,48755426783⟩⟩, ⟨⟨true,4720324647⟩,⟨true,4710296930⟩⟩,
        ⟨⟨false,488311140⟩,⟨false,489601064⟩⟩, ⟨⟨true,50406373⟩,⟨true,50243252⟩⟩,
        ⟨⟨false,5388404⟩,⟨false,5409324⟩⟩, ⟨⟨true,574993⟩,⟨true,571774⟩⟩,
        ⟨⟨false,62332⟩,⟨false,63386⟩⟩, ⟨⟨true,7192⟩,⟨true,6385⟩⟩,
        ⟨⟨false,466⟩,⟨false,1242⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6449990789073⟩,⟨false,6451609850805⟩⟩,
        ⟨⟨true,505029087424⟩,⟨true,504514656604⟩⟩,
        ⟨⟨false,48925451617⟩,⟨false,49000643241⟩⟩, ⟨⟨true,4745572969⟩,⟨true,4735517009⟩⟩,
        ⟨⟨false,491016136⟩,⟨false,492310639⟩⟩, ⟨⟨true,50694251⟩,⟨true,50530460⟩⟩,
        ⟨⟨false,5419862⟩,⟨false,5440859⟩⟩, ⟨⟨true,578408⟩,⟨true,575177⟩⟩,
        ⟨⟨false,62711⟩,⟨false,63762⟩⟩, ⟨⟨true,7235⟩,⟨true,6428⟩⟩,
        ⟨⟨false,470⟩,⟨false,1248⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5019494391964⟩,⟨false,5025538340022⟩⟩, [
        ⟨⟨false,4990284240014⟩,⟨false,4996333383392⟩⟩,
        ⟨⟨true,539457504275⟩,⟨true,538386723194⟩⟩,
        ⟨⟨false,58163327656⟩,⟨false,58324798837⟩⟩, ⟨⟨true,6314423205⟩,⟨true,6291934523⟩⟩,
        ⟨⟨false,681541854⟩,⟨false,684529142⟩⟩, ⟨⟨true,74305451⟩,⟨true,73920810⟩⟩,
        ⟨⟨false,8027823⟩,⟨false,8076301⟩⟩, ⟨⟨true,878953⟩,⟨true,872911⟩⟩,
        ⟨⟨false,95020⟩,⟨false,95793⟩⟩, ⟨⟨true,10471⟩,⟨true,10338⟩⟩,
        ⟨⟨false,1105⟩,⟨false,1168⟩⟩, ⟨⟨true,152⟩,⟨true,97⟩⟩], [
        ⟨⟨false,5019494391964⟩,⟨false,5025538340022⟩⟩,
        ⟨⟨true,542619348870⟩,⟨true,541546613511⟩⟩,
        ⟨⟨false,58505609308⟩,⟨false,58667568357⟩⟩, ⟨⟨true,6351631022⟩,⟨true,6329059072⟩⟩,
        ⟨⟨false,685573630⟩,⟨false,688573306⟩⟩, ⟨⟨true,74745576⟩,⟨true,74359220⟩⟩,
        ⟨⟨false,8075554⟩,⟨false,8124260⟩⟩, ⟨⟨true,884183⟩,⟨true,878114⟩⟩,
        ⟨⟨false,95585⟩,⟨false,96365⟩⟩, ⟨⟨true,10535⟩,⟨true,10400⟩⟩,
        ⟨⟨false,1112⟩,⟨false,1173⟩⟩, ⟨⟨true,152⟩,⟨true,98⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8215662986225⟩,⟨false,8225079783630⟩⟩, [
        ⟨⟨false,8172315020023⟩,⟨false,8181743156416⟩⟩,
        ⟨⟨true,839141890711⟩,⟨true,837500463995⟩⟩,
        ⟨⟨false,86330843417⟩,⟨false,86570266993⟩⟩, ⟨⟨true,8981341977⟩,⟨true,8949178063⟩⟩,
        ⟨⟨false,932657487⟩,⟨false,936782053⟩⟩, ⟨⟨true,98206441⟩,⟨true,97692664⟩⟩,
        ⟨⟨false,10281974⟩,⟨false,10344797⟩⟩, ⟨⟨true,1094635⟩,⟨true,1086998⟩⟩,
        ⟨⟨false,115374⟩,⟨false,116345⟩⟩, ⟨⟨true,12453⟩,⟨true,12254⟩⟩,
        ⟨⟨false,1266⟩,⟨false,1380⟩⟩, ⟨⟨true,196⟩,⟨true,89⟩⟩], [
        ⟨⟨false,8215662986225⟩,⟨false,8225079783630⟩⟩,
        ⟨⟨true,843638049789⟩,⟨true,841994085234⟩⟩,
        ⟨⟨false,86799166638⟩,⟨false,87039244875⟩⟩, ⟨⟨true,9030508135⟩,⟨true,8998234432⟩⟩,
        ⟨⟨false,937820707⟩,⟨false,941961211⟩⟩, ⟨⟨true,98754465⟩,⟨true,98238543⟩⟩,
        ⟨⟨false,10339929⟩,⟨false,10403031⟩⟩, ⟨⟨true,1100845⟩,⟨true,1093178⟩⟩,
        ⟨⟨false,116030⟩,⟨false,117011⟩⟩, ⟨⟨true,12528⟩,⟨true,12327⟩⟩,
        ⟨⟨false,1274⟩,⟨false,1385⟩⟩, ⟨⟨true,196⟩,⟨true,90⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10234013630946⟩,⟨false,10245260123864⟩⟩, [
        ⟨⟨false,10184183959539⟩,⟨false,10195446535165⟩⟩,
        ⟨⟨true,1000459828306⟩,⟨true,998519963978⟩⟩,
        ⟨⟨false,99250325415⟩,⟨false,99526098485⟩⟩, ⟨⟨true,10024442944⟩,⟨true,9988338115⟩⟩,
        ⟨⟨false,1016443307⟩,⟨false,1020969257⟩⟩, ⟨⟨true,105017315⟩,⟨true,104464186⟩⟩,
        ⟨⟨false,10830495⟩,⟨false,10897105⟩⟩, ⟨⟨true,1139539⟩,⟨true,1131516⟩⟩,
        ⟨⟨false,118973⟩,⟨false,120025⟩⟩, ⟨⟨true,12774⟩,⟨true,12523⟩⟩,
        ⟨⟨false,1266⟩,⟨false,1429⟩⟩, ⟨⟨true,228⟩,⟨true,73⟩⟩], [
        ⟨⟨false,10234013630946⟩,⟨false,10245260123864⟩⟩,
        ⟨⟨true,1005477465877⟩,⟨true,1003534935308⟩⟩,
        ⟨⟨false,99760684554⟩,⟨false,100037164523⟩⟩,
        ⟨⟨true,10077014119⟩,⟨true,10040791834⟩⟩, ⟨⟨false,1021881737⟩,⟨false,1026424529⟩⟩,
        ⟨⟨true,105587779⟩,⟨true,105032408⟩⟩, ⟨⟨false,10890270⟩,⟨false,10957167⟩⟩,
        ⟨⟨true,1145899⟩,⟨true,1137844⟩⟩, ⟨⟨false,119643⟩,⟨false,120701⟩⟩,
        ⟨⟨true,12851⟩,⟨true,12597⟩⟩, ⟨⟨false,1274⟩,⟨false,1434⟩⟩, ⟨⟨true,228⟩,⟨true,74⟩⟩,
        ⟨⟨true,45⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11498053540600⟩,⟨false,11510257984404⟩⟩, [
        ⟨⟨false,11445458847181⟩,⟨false,11457682418056⟩⟩,
        ⟨⟨true,1083843384415⟩,⟨true,1081749894064⟩⟩,
        ⟨⟨false,104763048643⟩,⟨false,105055116860⟩⟩,
        ⟨⟨true,10392410083⟩,⟨true,10354805437⟩⟩, ⟨⟨false,1040891470⟩,⟨false,1045545953⟩⟩,
        ⟨⟨true,106664527⟩,⟨true,106100815⟩⟩, ⟨⟨false,10940406⟩,⟨false,11007893⟩⟩,
        ⟨⟨true,1147030⟩,⟨true,1138904⟩⟩, ⟨⟨false,119451⟩,⟨false,120556⟩⟩,
        ⟨⟨true,12832⟩,⟨true,12532⟩⟩, ⟨⟨false,1250⟩,⟨false,1461⟩⟩, ⟨⟨true,260⟩,⟨true,57⟩⟩], [
        ⟨⟨false,11498053540600⟩,⟨false,11510257984404⟩⟩,
        ⟨⟨true,1089044839077⟩,⟨true,1086948675696⟩⟩,
        ⟨⟨false,105285670408⟩,⟨false,105578460239⟩⟩,
        ⟨⟨true,10445804132⟩,⟨true,10408080061⟩⟩, ⟨⟨false,1046385037⟩,⟨false,1051056564⟩⟩,
        ⟨⟨true,107238725⟩,⟨true,106672753⟩⟩, ⟨⟨false,11000436⟩,⟨false,11068209⟩⟩,
        ⟨⟨true,1153410⟩,⟨true,1145249⟩⟩, ⟨⟨false,120121⟩,⟨false,121232⟩⟩,
        ⟨⟨true,12909⟩,⟨true,12606⟩⟩, ⟨⟨false,1258⟩,⟨false,1466⟩⟩, ⟨⟨true,260⟩,⟨true,58⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12283148491423⟩,⟨false,12295831242005⟩⟩, [
        ⟨⟨false,12229489614369⟩,⟨false,12242193180376⟩⟩,
        ⟨⟨true,1124583611178⟩,⟨true,1122412165863⟩⟩,
        ⟨⟨false,106884793522⟩,⟨false,107183782926⟩⟩,
        ⟨⟨true,10504294260⟩,⟨true,10466172031⟩⟩, ⟨⟨false,1046770140⟩,⟨false,1051460363⟩⟩,
        ⟨⟨true,106978902⟩,⟨true,106412804⟩⟩, ⟨⟨false,10957035⟩,⟨false,11024708⟩⟩,
        ⟨⟨true,1147955⟩,⟨true,1139773⟩⟩, ⟨⟨false,119474⟩,⟨false,120628⟩⟩,
        ⟨⟨true,12864⟩,⟨true,12516⟩⟩, ⟨⟨false,1234⟩,⟨false,1493⟩⟩, ⟨⟨true,292⟩,⟨true,41⟩⟩], [
        ⟨⟨false,12283148491423⟩,⟨false,12295831242005⟩⟩,
        ⟨⟨true,1129840912160⟩,⟨true,1127666804661⟩⟩,
        ⟨⟨false,107410363815⟩,⟨false,107710078479⟩⟩,
        ⟨⟨true,10557845223⟩,⟨true,10519603146⟩⟩, ⟨⟨false,1052272058⟩,⟨false,1056979358⟩⟩,
        ⟨⟨true,107553552⟩,⟨true,106985188⟩⟩, ⟨⟨false,11017089⟩,⟨false,11085045⟩⟩,
        ⟨⟨true,1154336⟩,⟨true,1146120⟩⟩, ⟨⟨false,120144⟩,⟨false,121304⟩⟩,
        ⟨⟨true,12941⟩,⟨true,12590⟩⟩, ⟨⟨false,1242⟩,⟨false,1498⟩⟩, ⟨⟨true,292⟩,⟨true,42⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12766742388042⟩,⟨false,12779647924104⟩⟩, [
        ⟨⟨false,12712735634837⟩,⟨false,12725662789754⟩⟩,
        ⟨⟨true,1142821029529⟩,⟨true,1140610336680⟩⟩,
        ⟨⟨false,107578123816⟩,⟨false,107879829392⟩⟩,
        ⟨⟨true,10531155644⟩,⟨true,10492879921⟩⟩, ⟨⟨false,1047809614⟩,⟨false,1052507813⟩⟩,
        ⟨⟨true,107020157⟩,⟨true,106453635⟩⟩, ⟨⟨false,10958631⟩,⟨false,11026368⟩⟩,
        ⟨⟨true,1148043⟩,⟨true,1139813⟩⟩, ⟨⟨false,119458⟩,⟨false,120660⟩⟩,
        ⟨⟨true,12896⟩,⟨true,12500⟩⟩, ⟨⟨false,1218⟩,⟨false,1525⟩⟩, ⟨⟨true,324⟩,⟨true,25⟩⟩], [
        ⟨⟨false,12766742388042⟩,⟨false,12779647924104⟩⟩,
        ⟨⟨true,1148091724880⟩,⟨true,1145878375928⟩⟩,
        ⟨⟨false,108104215660⟩,⟨false,108406647259⟩⟩,
        ⟨⟨true,10584727166⟩,⟨true,10546331533⟩⟩, ⟨⟨false,1053312347⟩,⟨false,1058027627⟩⟩,
        ⟨⟨true,107594841⟩,⟨true,107026053⟩⟩, ⟨⟨false,11018686⟩,⟨false,11086706⟩⟩,
        ⟨⟨true,1154424⟩,⟨true,1146160⟩⟩, ⟨⟨false,120128⟩,⟨false,121336⟩⟩,
        ⟨⟨true,12973⟩,⟨true,12574⟩⟩, ⟨⟨false,1226⟩,⟨false,1530⟩⟩, ⟨⟨true,324⟩,⟨true,26⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13062160192062⟩,⟨false,13075157959677⟩⟩, [
        ⟨⟨false,13008069886576⟩,⟨false,13021089577576⟩⟩,
        ⟨⟨true,1149744104143⟩,⟨true,1147513566332⟩⟩,
        ⟨⟨false,107744435709⟩,⟨false,108047065324⟩⟩,
        ⟨⟨true,10535305466⟩,⟨true,10496995306⟩⟩, ⟨⟨false,1047913812⟩,⟨false,1052613219⟩⟩,
        ⟨⟨true,107022907⟩,⟨true,106456306⟩⟩, ⟨⟨false,10958677⟩,⟨false,11026462⟩⟩,
        ⟨⟨true,1148075⟩,⟨true,1139797⟩⟩, ⟨⟨false,119442⟩,⟨false,120692⟩⟩,
        ⟨⟨true,12928⟩,⟨true,12484⟩⟩, ⟨⟨false,1202⟩,⟨false,1557⟩⟩, ⟨⟨true,356⟩,⟨true,9⟩⟩], [
        ⟨⟨false,13062160192062⟩,⟨false,13075157959677⟩⟩,
        ⟨⟨true,1155016865401⟩,⟨true,1152783672933⟩⟩,
        ⟨⟨false,108270579902⟩,⟨false,108573935660⟩⟩,
        ⟨⟨true,10588878349⟩,⟨true,10550448272⟩⟩, ⟨⟨false,1053416578⟩,⟨false,1058133068⟩⟩,
        ⟨⟨true,107597591⟩,⟨true,107028724⟩⟩, ⟨⟨false,11018732⟩,⟨false,11086800⟩⟩,
        ⟨⟨true,1154456⟩,⟨true,1146144⟩⟩, ⟨⟨false,120112⟩,⟨false,121368⟩⟩,
        ⟨⟨true,13005⟩,⟨true,12558⟩⟩, ⟨⟨false,1210⟩,⟨false,1562⟩⟩, ⟨⟨true,356⟩,⟨true,10⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13241134110487⟩,⟨false,13254161193013⟩⟩, [
        ⟨⟨false,13187034936745⟩,⟨false,13200084005405⟩⟩,
        ⟨⟨true,1151367168692⟩,⟨true,1149126359806⟩⟩,
        ⟨⟨false,107762003372⟩,⟨false,108064843916⟩⟩,
        ⟨⟨true,10535519984⟩,⟨true,10497206028⟩⟩, ⟨⟨false,1047916467⟩,⟨false,1052615973⟩⟩,
        ⟨⟨true,107022970⟩,⟨true,106456321⟩⟩, ⟨⟨false,10958661⟩,⟨false,11026494⟩⟩,
        ⟨⟨true,1148107⟩,⟨true,1139781⟩⟩, ⟨⟨false,119426⟩,⟨false,120724⟩⟩,
        ⟨⟨true,12960⟩,⟨true,12468⟩⟩, ⟨⟨false,1186⟩,⟨false,1589⟩⟩, ⟨⟨true,388⟩,⟨false,7⟩⟩], [
        ⟨⟨false,13241134110487⟩,⟨false,13254161193013⟩⟩,
        ⟨⟨true,1156640036262⟩,⟨true,1154396572718⟩⟩,
        ⟨⟨false,108288148915⟩,⟨false,108591715608⟩⟩,
        ⟨⟨true,10589092887⟩,⟨true,10550659010⟩⟩, ⟨⟨false,1053419233⟩,⟨false,1058135823⟩⟩,
        ⟨⟨true,107597654⟩,⟨true,107028739⟩⟩, ⟨⟨false,11018716⟩,⟨false,11086832⟩⟩,
        ⟨⟨true,1154488⟩,⟨true,1146128⟩⟩, ⟨⟨false,120096⟩,⟨false,121400⟩⟩,
        ⟨⟨true,13037⟩,⟨true,12542⟩⟩, ⟨⟨false,1194⟩,⟨false,1594⟩⟩, ⟨⟨true,388⟩,⟨false,6⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13348659212111⟩,⟨false,13361702906420⟩⟩, [
        ⟨⟨false,13294557530759⟩,⟨false,13307623237240⟩⟩,
        ⟨⟨true,1150789170526⟩,⟨true,1148542381938⟩⟩,
        ⟨⟨false,107766956431⟩,⟨false,108069869019⟩⟩,
        ⟨⟨true,10535472161⟩,⟨true,10497157179⟩⟩, ⟨⟨false,1047916944⟩,⟨false,1052616509⟩⟩,
        ⟨⟨true,107022985⟩,⟨true,106456288⟩⟩, ⟨⟨false,10958645⟩,⟨false,11026526⟩⟩,
        ⟨⟨true,1148124⟩,⟨true,1139750⟩⟩, ⟨⟨false,119410⟩,⟨false,120756⟩⟩,
        ⟨⟨true,12977⟩,⟨true,12437⟩⟩, ⟨⟨false,1170⟩,⟨false,1621⟩⟩, ⟨⟨true,405⟩,⟨false,38⟩⟩], [
        ⟨⟨false,13348659212111⟩,⟨false,13361702906420⟩⟩,
        ⟨⟨true,1156062013820⟩,⟨true,1153812570792⟩⟩,
        ⟨⟨false,108293102224⟩,⟨false,108596740965⟩⟩,
        ⟨⟨true,10589045060⟩,⟨true,10550610158⟩⟩, ⟨⟨false,1053419710⟩,⟨false,1058136359⟩⟩,
        ⟨⟨true,107597669⟩,⟨true,107028706⟩⟩, ⟨⟨false,11018700⟩,⟨false,11086864⟩⟩,
        ⟨⟨true,1154505⟩,⟨true,1146097⟩⟩, ⟨⟨false,120080⟩,⟨false,121432⟩⟩,
        ⟨⟨true,13054⟩,⟨true,12511⟩⟩, ⟨⟨false,1178⟩,⟨false,1626⟩⟩, ⟨⟨true,405⟩,⟨false,37⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13412719788892⟩,⟨false,13425783514594⟩⟩, [
        ⟨⟨false,13358604801653⟩,⟨false,13371690607466⟩⟩,
        ⟨⟨true,1149514933680⟩,⟨true,1147264130380⟩⟩,
        ⟨⟨false,107793422471⟩,⟨false,108096484253⟩⟩,
        ⟨⟨true,10534900560⟩,⟨true,10496580778⟩⟩, ⟨⟨false,1047929703⟩,⟨false,1052629446⟩⟩,
        ⟨⟨true,107022716⟩,⟨true,106455966⟩⟩, ⟨⟨false,10958631⟩,⟨false,11026560⟩⟩,
        ⟨⟨true,1148140⟩,⟨true,1139718⟩⟩, ⟨⟨false,119394⟩,⟨false,120788⟩⟩,
        ⟨⟨true,12993⟩,⟨true,12405⟩⟩, ⟨⟨false,1154⟩,⟨false,1653⟩⟩, ⟨⟨true,421⟩,⟨false,70⟩⟩], [
        ⟨⟨false,13412719788892⟩,⟨false,13425783514594⟩⟩,
        ⟨⟨true,1154787489553⟩,⟨true,1152534032585⟩⟩,
        ⟨⟨false,108319574691⟩,⟨false,108623362620⟩⟩,
        ⟨⟨true,10588473311⟩,⟨true,10550033610⟩⟩, ⟨⟨false,1053432473⟩,⟨false,1058149302⟩⟩,
        ⟨⟨true,107597400⟩,⟨true,107028384⟩⟩, ⟨⟨false,11018686⟩,⟨false,11086898⟩⟩,
        ⟨⟨true,1154521⟩,⟨true,1146065⟩⟩, ⟨⟨false,120064⟩,⟨false,121464⟩⟩,
        ⟨⟨true,13070⟩,⟨true,12479⟩⟩, ⟨⟨false,1162⟩,⟨false,1658⟩⟩, ⟨⟨true,421⟩,⟨false,69⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13450569982501⟩,⟨false,13463651699271⟩⟩, [
        ⟨⟨false,13396432075794⟩,⟨false,13409535942589⟩⟩,
        ⟨⟨true,1148210184658⟩,⟨true,1145956569025⟩⟩,
        ⟨⟨false,107839088733⟩,⟨false,108142326794⟩⟩,
        ⟨⟨true,10533279114⟩,⟨true,10494950454⟩⟩, ⟨⟨false,1047988052⟩,⟨false,1052688252⟩⟩,
        ⟨⟨true,107020609⟩,⟨true,106453795⟩⟩, ⟨⟨false,10958687⟩,⟨false,11026664⟩⟩,
        ⟨⟨true,1148156⟩,⟨true,1139686⟩⟩, ⟨⟨false,119378⟩,⟨false,120820⟩⟩,
        ⟨⟨true,13009⟩,⟨true,12373⟩⟩, ⟨⟨false,1138⟩,⟨false,1685⟩⟩, ⟨⟨true,437⟩,⟨false,102⟩⟩], [
        ⟨⟨false,13450569982501⟩,⟨false,13463651699271⟩⟩,
        ⟨⟨true,1153481926805⟩,⟨true,1151225658542⟩⟩,
        ⟨⟨false,108365270253⟩,⟨false,108669234458⟩⟩,
        ⟨⟨true,10586850796⟩,⟨true,10548402217⟩⟩, ⟨⟨false,1053490862⟩,⟨false,1058208148⟩⟩,
        ⟨⟨true,107595293⟩,⟨true,107026210⟩⟩, ⟨⟨false,11018742⟩,⟨false,11087002⟩⟩,
        ⟨⟨true,1154537⟩,⟨true,1146033⟩⟩, ⟨⟨false,120048⟩,⟨false,121496⟩⟩,
        ⟨⟨true,13086⟩,⟨true,12447⟩⟩, ⟨⟨false,1146⟩,⟨false,1690⟩⟩, ⟨⟨true,437⟩,⟨false,101⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13472748966251⟩,⟨false,13485844930347⟩⟩, [
        ⟨⟨false,13418584003742⟩,⟨false,13431702172944⟩⟩,
        ⟨⟨true,1147121060401⟩,⟨true,1144865432374⟩⟩,
        ⟨⟨false,107893026042⟩,⟨false,108196434794⟩⟩,
        ⟨⟨true,10530588411⟩,⟨true,10492247839⟩⟩, ⟨⟨false,1048123228⟩,⟨false,1052824230⟩⟩,
        ⟨⟨true,107013794⟩,⟨true,106446884⟩⟩, ⟨⟨false,10959015⟩,⟨false,11027040⟩⟩,
        ⟨⟨true,1148163⟩,⟨true,1139644⟩⟩, ⟨⟨false,119362⟩,⟨false,120852⟩⟩,
        ⟨⟨true,13025⟩,⟨true,12341⟩⟩, ⟨⟨false,1122⟩,⟨false,1717⟩⟩, ⟨⟨true,453⟩,⟨false,134⟩⟩], [
        ⟨⟨false,13472748966251⟩,⟨false,13485844930347⟩⟩,
        ⟨⟨true,1152391452906⟩,⟨true,1150133173162⟩⟩,
        ⟨⟨false,108419275374⟩,⟨false,108723410308⟩⟩,
        ⟨⟨true,10584156663⟩,⟨true,10545696163⟩⟩, ⟨⟨false,1053626209⟩,⟨false,1058344301⟩⟩,
        ⟨⟨true,107588466⟩,⟨true,107019289⟩⟩, ⟨⟨false,11019070⟩,⟨false,11087378⟩⟩,
        ⟨⟨true,1154544⟩,⟨true,1145991⟩⟩, ⟨⟨false,120032⟩,⟨false,121528⟩⟩,
        ⟨⟨true,13102⟩,⟨true,12415⟩⟩, ⟨⟨false,1130⟩,⟨false,1722⟩⟩, ⟨⟨true,453⟩,⟨false,133⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13485637735713⟩,⟨false,13498744189557⟩⟩, [
        ⟨⟨false,13431446303541⟩,⟨false,13444574999203⟩⟩,
        ⟨⟨true,1146298962018⟩,⟨true,1144041867449⟩⟩,
        ⟨⟨false,107945798252⟩,⟨false,108249357377⟩⟩,
        ⟨⟨true,10527186017⟩,⟨true,10488832135⟩⟩, ⟨⟨false,1048343535⟩,⟨false,1053045657⟩⟩,
        ⟨⟨true,106999491⟩,⟨true,106432445⟩⟩, ⟨⟨false,10959929⟩,⟨false,11028005⟩⟩,
        ⟨⟨true,1148126⟩,⟨true,1139559⟩⟩, ⟨⟨false,119346⟩,⟨false,120884⟩⟩,
        ⟨⟨true,13041⟩,⟨true,12309⟩⟩, ⟨⟨false,1106⟩,⟨false,1749⟩⟩, ⟨⟨true,469⟩,⟨false,166⟩⟩], [
        ⟨⟨false,13485637735713⟩,⟨false,13498744189557⟩⟩,
        ⟨⟨true,1151567647899⟩,⟨true,1149307902222⟩⟩,
        ⟨⟨false,108472158095⟩,⟨false,108776443483⟩⟩,
        ⟨⟨true,10580747081⟩,⟨true,10542273259⟩⟩, ⟨⟨false,1053846985⟩,⟨false,1058566199⟩⟩,
        ⟨⟨true,107574131⟩,⟨true,107004819⟩⟩, ⟨⟨false,11019985⟩,⟨false,11088345⟩⟩,
        ⟨⟨true,1154507⟩,⟨true,1145906⟩⟩, ⟨⟨false,120016⟩,⟨false,121560⟩⟩,
        ⟨⟨true,13118⟩,⟨true,12383⟩⟩, ⟨⟨false,1114⟩,⟨false,1754⟩⟩, ⟨⟨true,469⟩,⟨false,165⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13493065832316⟩,⟨false,13506179638395⟩⟩, [
        ⟨⟨false,13438851300753⟩,⟨false,13451987369566⟩⟩,
        ⟨⟨true,1145715896941⟩,⟨true,1143457736398⟩⟩,
        ⟨⟨false,107991841060⟩,⟨false,108295525075⟩⟩,
        ⟨⟨true,10523539625⟩,⟨true,10485172469⟩⟩, ⟨⟨false,1048633144⟩,⟨false,1053336609⟩⟩,
        ⟨⟨true,106976443⟩,⟨true,106409225⟩⟩, ⟨⟨false,10961746⟩,⟨false,11029883⟩⟩,
        ⟨⟨true,1148002⟩,⟨true,1139387⟩⟩, ⟨⟨false,119332⟩,⟨false,120918⟩⟩,
        ⟨⟨true,13057⟩,⟨true,12277⟩⟩, ⟨⟨false,1090⟩,⟨false,1781⟩⟩, ⟨⟨true,485⟩,⟨false,198⟩⟩], [
        ⟨⟨false,13493065832316⟩,⟨false,13506179638395⟩⟩,
        ⟨⟨true,1150982753389⟩,⟨true,1148721941792⟩⟩,
        ⟨⟨false,108518346210⟩,⟨false,108822756622⟩⟩,
        ⟨⟨true,10577089116⟩,⟨true,10538601998⟩⟩, ⟨⟨false,1054137521⟩,⟨false,1058858080⟩⟩,
        ⟨⟨true,107551012⟩,⟨true,106981523⟩⟩, ⟨⟨false,11021810⟩,⟨false,11090229⟩⟩,
        ⟨⟨true,1154383⟩,⟨true,1145734⟩⟩, ⟨⟨false,120002⟩,⟨false,121594⟩⟩,
        ⟨⟨true,13134⟩,⟨true,12351⟩⟩, ⟨⟨false,1098⟩,⟨false,1786⟩⟩, ⟨⟨true,485⟩,⟨false,197⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13497311440419⟩,⟨false,13510430214475⟩⟩, [
        ⟨⟨false,13443078268240⟩,⟨false,13456219314705⟩⟩,
        ⟨⟨true,1145320091936⟩,⟨true,1143061170729⟩⟩,
        ⟨⟨false,108028980223⟩,⟨false,108332763975⟩⟩,
        ⟨⟨true,10520047630⟩,⟨true,10481668195⟩⟩, ⟨⟨false,1048962150⟩,⟨false,1053667069⟩⟩,
        ⟨⟨true,106945400⟩,⟨true,106377978⟩⟩, ⟨⟨false,10964661⟩,⟨false,11032863⟩⟩,
        ⟨⟨true,1147747⟩,⟨true,1139083⟩⟩, ⟨⟨false,119335⟩,⟨false,120969⟩⟩,
        ⟨⟨true,13073⟩,⟨true,12245⟩⟩, ⟨⟨false,1074⟩,⟨false,1813⟩⟩, ⟨⟨true,501⟩,⟨false,230⟩⟩], [
        ⟨⟨false,13497311440419⟩,⟨false,13510430214475⟩⟩,
        ⟨⟨true,1150585195645⟩,⟨true,1148323622938⟩⟩,
        ⟨⟨false,108555650522⟩,⟨false,108860160848⟩⟩,
        ⟨⟨true,10573581528⟩,⟨true,10535082101⟩⟩, ⟨⟨false,1054468004⟩,⟨false,1059190018⟩⟩,
        ⟨⟨true,107519830⟩,⟨true,106950136⟩⟩, ⟨⟨false,11024738⟩,⟨false,11093222⟩⟩,
        ⟨⟨true,1154127⟩,⟨true,1145428⟩⟩, ⟨⟨false,120005⟩,⟨false,121646⟩⟩,
        ⟨⟨true,13150⟩,⟨true,12319⟩⟩, ⟨⟨false,1082⟩,⟨false,1818⟩⟩, ⟨⟨true,501⟩,⟨false,229⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13499718010624⟩,⟨false,13512840045443⟩⟩, [
        ⟨⟨false,13445470643133⟩,⟨false,13458614952984⟩⟩,
        ⟨⟨true,1145060254628⟩,⟨true,1142800802009⟩⟩,
        ⟨⟨false,108057245181⟩,⟨false,108361106369⟩⟩,
        ⟨⟨true,10516968235⟩,⟨true,10478578089⟩⟩, ⟨⟨false,1049298152⟩,⟨false,1054004521⟩⟩,
        ⟨⟨true,106908700⟩,⟨true,106341049⟩⟩, ⟨⟨false,10968655⟩,⟨false,11036931⟩⟩,
        ⟨⟨true,1147331⟩,⟨true,1138614⟩⟩, ⟨⟨false,119359⟩,⟨false,121041⟩⟩,
        ⟨⟨true,13089⟩,⟨true,12213⟩⟩, ⟨⟨false,1058⟩,⟨false,1845⟩⟩, ⟨⟨true,517⟩,⟨false,262⟩⟩], [
        ⟨⟨false,13499718010624⟩,⟨false,13512840045443⟩⟩,
        ⟨⟨true,1150323811753⟩,⟨true,1148061706835⟩⟩,
        ⟨⟨false,108584084247⟩,⟨false,108888672217⟩⟩,
        ⟨⟨true,10570483689⟩,⟨true,10531973511⟩⟩, ⟨⟨false,1054806023⟩,⟨false,1059529496⟩⟩,
        ⟨⟨true,107482908⟩,⟨true,106912987⟩⟩, ⟨⟨false,11028760⟩,⟨false,11097312⟩⟩,
        ⟨⟨true,1153706⟩,⟨true,1144959⟩⟩, ⟨⟨false,120029⟩,⟨false,121718⟩⟩,
        ⟨⟨true,13166⟩,⟨true,12287⟩⟩, ⟨⟨false,1066⟩,⟨false,1850⟩⟩, ⟨⟨true,517⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,854084925148⟩,⟨false,863901993253⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,854084925148⟩,⟨false,863901993253⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z99B1
