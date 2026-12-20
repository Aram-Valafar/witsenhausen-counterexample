import Discharge.CalEarly.P3Z8D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z8B1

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

private def midA : Iv := ⟨⟨false,22369247608333⟩,⟨false,22371287500669⟩⟩
private def halfA : Iv := ⟨⟨false,4005331017853⟩,⟨false,4005394465788⟩⟩
private def midB : Iv := ⟨⟨false,30573316927302⟩,⟨false,30574368597436⟩⟩
private def halfB : Iv := ⟨⟨false,4197686630980⟩,⟨false,4198738301114⟩⟩
private def midDiff : Iv := ⟨⟨true,8204069318971⟩,⟨true,8203081096766⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132572000191⟩,⟨true,4132519833608⟩⟩,
    ⟨⟨false,131905959749⟩,⟨false,131906890779⟩⟩, ⟨⟨false,1165686106⟩,⟨false,1165777060⟩⟩,
    ⟨⟨true,13631365⟩,⟨true,13631228⟩⟩, ⟨⟨true,1034464⟩,⟨true,1034372⟩⟩,
    ⟨⟨false,11005⟩,⟨false,11010⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132516107502⟩,⟨false,4132575762376⟩⟩,
    ⟨⟨false,133655311458⟩,⟨false,133691350143⟩⟩, ⟨⟨false,1490081098⟩,⟨false,1490755885⟩⟩,
    ⟨⟨true,13079760⟩,⟨true,13066729⟩⟩, ⟨⟨true,1372306⟩,⟨true,1371001⟩⟩,
    ⟨⟨false,6417⟩,⟨false,6441⟩⟩, ⟨⟨false,2168⟩,⟨false,2176⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1759359291299⟩,⟨false,1759934854102⟩⟩, [
        ⟨⟨false,1748329600275⟩,⟨false,1748910345471⟩⟩,
        ⟨⟨true,196010149464⟩,⟨true,195855419821⟩⟩,
        ⟨⟨false,21970755206⟩,⟨false,21998395892⟩⟩, ⟨⟨true,2472293597⟩,⟨true,2468008097⟩⟩,
        ⟨⟨false,277609641⟩,⟨false,278227392⟩⟩, ⟨⟨true,31353357⟩,⟨true,31268136⟩⟩,
        ⟨⟨false,3526472⟩,⟨false,3537905⟩⟩, ⟨⟨true,399751⟩,⟨true,398224⟩⟩,
        ⟨⟨false,45013⟩,⟨false,45238⟩⟩, ⟨⟨true,5144⟩,⟨true,5076⟩⟩,
        ⟨⟨false,554⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1759359291299⟩,⟨false,1759934854102⟩⟩,
        ⟨⟨true,197249152126⟩,⟨true,197094411551⟩⟩,
        ⟨⟨false,22110122180⟩,⟨false,22137832222⟩⟩, ⟨⟨true,2488006765⟩,⟨true,2483705617⟩⟩,
        ⟨⟨false,279380053⟩,⟨false,280000469⟩⟩, ⟨⟨true,31553693⟩,⟨true,31468071⟩⟩,
        ⟨⟨false,3549073⟩,⟨false,3560575⟩⟩, ⟨⟨true,402319⟩,⟨true,400784⟩⟩,
        ⟨⟨false,45304⟩,⟨false,45530⟩⟩, ⟨⟨true,5178⟩,⟨true,5109⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3046805054057⟩,⟨false,3047752949015⟩⟩, [
        ⟨⟨false,3029651583545⟩,⟨false,3030608457069⟩⟩,
        ⟨⟨true,321057868435⟩,⟨true,320800803342⟩⟩,
        ⟨⟨false,34176868043⟩,⟨false,34221083099⟩⟩, ⟨⟨true,3669172903⟩,⟨true,3662605492⟩⟩,
        ⟨⟨false,394732840⟩,⟨false,395640623⟩⟩, ⟨⟨true,42892036⟩,⟨true,42771625⟩⟩,
        ⟨⟨false,4658256⟩,⟨false,4673853⟩⟩, ⟨⟨true,511790⟩,⟨true,509752⟩⟩,
        ⟨⟨false,56003⟩,⟨false,56323⟩⟩, ⟨⟨true,6263⟩,⟨true,6141⟩⟩,
        ⟨⟨false,637⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3046805054057⟩,⟨false,3047752949015⟩⟩,
        ⟨⟨true,322896162510⟩,⟨true,322639126500⟩⟩,
        ⟨⟨false,34374996374⟩,⟨false,34419310145⟩⟩, ⟨⟨true,3690663721⟩,⟨true,3684074429⟩⟩,
        ⟨⟨false,397071090⟩,⟨false,397982493⟩⟩, ⟨⟨true,43148461⟩,⟨true,43027526⟩⟩,
        ⟨⟨false,4686386⟩,⟨false,4702062⟩⟩, ⟨⟨true,514905⟩,⟨true,512859⟩⟩,
        ⟨⟨false,56348⟩,⟨false,56668⟩⟩, ⟨⟨true,6302⟩,⟨true,6178⟩⟩,
        ⟨⟨false,640⟩,⟨false,744⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3981142519719⟩,⟨false,3982325220780⟩⟩, [
        ⟨⟨false,3960769536952⟩,⟨false,3961963821594⟩⟩,
        ⟨⟨true,398344884123⟩,⟨true,398020445747⟩⟩,
        ⟨⟨false,40597238334⟩,⟨false,40651136134⟩⟩, ⟨⟨true,4205493625⟩,⟨true,4197769134⟩⟩,
        ⟨⟨false,439451550⟩,⟨false,440486118⟩⟩, ⟨⟨true,46651085⟩,⟨true,46517436⟩⟩,
        ⟨⟨false,4972753⟩,⟨false,4989713⟩⟩, ⟨⟨true,538407⟩,⟨true,536205⟩⟩,
        ⟨⟨false,58210⟩,⟨false,58591⟩⟩, ⟨⟨true,6477⟩,⟨true,6304⟩⟩,
        ⟨⟨false,628⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3981142519719⟩,⟨false,3982325220780⟩⟩,
        ⟨⟨true,400451498207⟩,⟨true,400127130042⟩⟩,
        ⟨⟨false,40817791307⟩,⟨false,40871799492⟩⟩, ⟨⟨true,4228865114⟩,⟨true,4221116467⟩⟩,
        ⟨⟨false,441947513⟩,⟨false,442986008⟩⟩, ⟨⟨true,46920819⟩,⟨true,46786606⟩⟩,
        ⟨⟨false,5002005⟩,⟨false,5019046⟩⟩, ⟨⟨true,541616⟩,⟨true,539404⟩⟩,
        ⟨⟨false,58566⟩,⟨false,58946⟩⟩, ⟨⟨true,6517⟩,⟨true,6342⟩⟩,
        ⟨⟨false,631⟩,⟨false,784⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4653621947198⟩,⟨false,4654948195486⟩⟩, [
        ⟨⟨false,4631674886796⟩,⟨false,4633014391826⟩⟩,
        ⟨⟨true,444200288120⟩,⟨true,443831567223⟩⟩,
        ⟨⟨false,43737246256⟩,⟨false,43796616349⟩⟩, ⟨⟨true,4422071404⟩,⟨true,4413797084⟩⟩,
        ⟨⟨false,454368193⟩,⟨false,455453115⟩⟩, ⟨⟨true,47689122⟩,⟨true,47551066⟩⟩,
        ⟨⟨false,5044610⟩,⟨false,5061970⟩⟩, ⟨⟨true,543473⟩,⟨true,541196⟩⟩,
        ⟨⟨false,58537⟩,⟨false,58967⟩⟩, ⟨⟨true,6526⟩,⟨true,6304⟩⟩,
        ⟨⟨false,612⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4653621947198⟩,⟨false,4654948195486⟩⟩,
        ⟨⟨true,446415169286⟩,⟨true,446046546336⟩⟩,
        ⟨⟨false,43965276988⟩,⟨false,44024761775⟩⟩, ⟨⟨true,4445961811⟩,⟨true,4437662591⟩⟩,
        ⟨⟨false,456900182⟩,⟨false,457989119⟩⟩, ⟨⟨true,47961378⟩,⟨true,47822750⟩⟩,
        ⟨⟨false,5074040⟩,⟨false,5091480⟩⟩, ⟨⟨true,546693⟩,⟨true,544410⟩⟩,
        ⟨⟨false,58893⟩,⟨false,59323⟩⟩, ⟨⟨true,6566⟩,⟨true,6342⟩⟩,
        ⟨⟨false,615⟩,⟨false,816⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5133636781499⟩,⟨false,5135047348394⟩⟩, [
        ⟨⟨false,5110996063439⟩,⟨false,5112420879578⟩⟩,
        ⟨⟨true,469903930760⟩,⟨true,469506081834⟩⟩,
        ⟨⟨false,45121068890⟩,⟨false,45183387872⟩⟩, ⟨⟨true,4497347846⟩,⟨true,4488835804⟩⟩,
        ⟨⟨false,458461028⟩,⟨false,459563359⟩⟩, ⟨⟨true,47914832⟩,⟨true,47775542⟩⟩,
        ⟨⟨false,5056972⟩,⟨false,5074447⟩⟩, ⟨⟨true,544188⟩,⟨true,541858⟩⟩,
        ⟨⟨false,58551⟩,⟨false,59029⟩⟩, ⟨⟨true,6558⟩,⟨true,6288⟩⟩,
        ⟨⟨false,596⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5133636781499⟩,⟨false,5135047348394⟩⟩,
        ⟨⟨true,472156411631⟩,⟨true,471758675058⟩⟩,
        ⟨⟨false,45351151222⟩,⟨false,45413586337⟩⟩, ⟨⟨true,4521350988⟩,⟨true,4512813841⟩⟩,
        ⟨⟨false,460999224⟩,⟨false,462105584⟩⟩, ⟨⟨true,48187431⟩,⟨true,48047572⟩⟩,
        ⟨⟨false,5086420⟩,⟨false,5103974⟩⟩, ⟨⟨true,547410⟩,⟨true,545073⟩⟩,
        ⟨⟨false,58907⟩,⟨false,59385⟩⟩, ⟨⟨true,6598⟩,⟨true,6326⟩⟩,
        ⟨⟨false,599⟩,⟨false,848⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5473442537550⟩,⟨false,5474899964864⟩⟩, [
        ⟨⟨false,5450542723970⟩,⟨false,5452014927412⟩⟩,
        ⟨⟨true,483090085414⟩,⟨true,482672999484⟩⟩,
        ⟨⟨false,45637790355⟩,⟨false,45701582153⟩⟩, ⟨⟨true,4517946178⟩,⟨true,4509345762⟩⟩,
        ⟨⟨false,459283844⟩,⟨false,460391008⟩⟩, ⟨⟨true,47948435⟩,⟨true,47808867⟩⟩,
        ⟨⟨false,5058313⟩,⟨false,5075845⟩⟩, ⟨⟨true,544268⟩,⟨true,541889⟩⟩,
        ⟨⟨false,58535⟩,⟨false,59061⟩⟩, ⟨⟨true,6590⟩,⟨true,6272⟩⟩,
        ⟨⟨false,580⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5473442537550⟩,⟨false,5474899964864⟩⟩,
        ⟨⟨true,485352844736⟩,⟨true,484935876739⟩⟩,
        ⟨⟨false,45868285266⟩,⟨false,45932193609⟩⟩, ⟨⟨true,4541966080⟩,⟨true,4533340517⟩⟩,
        ⟨⟨false,461822721⟩,⟨false,462933920⟩⟩, ⟨⟨true,48221063⟩,⟨true,48080925⟩⟩,
        ⟨⟨false,5087762⟩,⟨false,5105374⟩⟩, ⟨⟨true,547490⟩,⟨true,545104⟩⟩,
        ⟨⟨false,58891⟩,⟨false,59417⟩⟩, ⟨⟨true,6630⟩,⟨true,6310⟩⟩,
        ⟨⟨false,583⟩,⟨false,880⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5712007806993⟩,⟨false,5713489137458⟩⟩, [
        ⟨⟨false,5689037283347⟩,⟨false,5690533619314⟩⟩,
        ⟨⟨true,488808584114⟩,⟨true,488378698963⟩⟩,
        ⟨⟨false,45778640076⟩,⟨false,45843067274⟩⟩, ⟨⟨true,4521546182⟩,⟨true,4512921050⟩⟩,
        ⟨⟨false,459376798⟩,⟨false,460484872⟩⟩, ⟨⟨true,47950952⟩,⟨true,47811315⟩⟩,
        ⟨⟨false,5058355⟩,⟨false,5075936⟩⟩, ⟨⟨true,544300⟩,⟨true,541873⟩⟩,
        ⟨⟨false,58519⟩,⟨false,59093⟩⟩, ⟨⟨true,6622⟩,⟨true,6256⟩⟩,
        ⟨⟨false,564⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5712007806993⟩,⟨false,5713489137458⟩⟩,
        ⟨⟨true,491073136934⟩,⟨true,490643370974⟩⟩,
        ⟨⟨false,46009181652⟩,⟨false,46073725491⟩⟩, ⟨⟨true,4545567326⟩,⟨true,4536917042⟩⟩,
        ⟨⟨false,461915710⟩,⟨false,463027817⟩⟩, ⟨⟨true,48223580⟩,⟨true,48083374⟩⟩,
        ⟨⟨false,5087805⟩,⟨false,5105465⟩⟩, ⟨⟨true,547522⟩,⟨true,545088⟩⟩,
        ⟨⟨false,58875⟩,⟨false,59449⟩⟩, ⟨⟨true,6662⟩,⟨true,6294⟩⟩,
        ⟨⟨false,567⟩,⟨false,912⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5878113348525⟩,⟨false,5879605066216⟩⟩, [
        ⟨⟨false,5855134494830⟩,⟨false,5856641272111⟩⟩,
        ⟨⟨true,490312472769⟩,⟨true,489873982078⟩⟩,
        ⟨⟨false,45795155516⟩,⟨false,45859762569⟩⟩, ⟨⟨true,4521751433⟩,⟨true,4513122983⟩⟩,
        ⟨⟨false,459379397⟩,⟨false,460487564⟩⟩, ⟨⟨true,47951015⟩,⟨true,47811330⟩⟩,
        ⟨⟨false,5058339⟩,⟨false,5075968⟩⟩, ⟨⟨true,544332⟩,⟨true,541857⟩⟩,
        ⟨⟨false,58503⟩,⟨false,59125⟩⟩, ⟨⟨true,6654⟩,⟨true,6240⟩⟩,
        ⟨⟨false,548⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5878113348525⟩,⟨false,5879605066216⟩⟩,
        ⟨⟨true,492577127395⟩,⟨true,492138755880⟩⟩,
        ⟨⟨false,46025698407⟩,⟨false,46090422116⟩⟩, ⟨⟨true,4545772596⟩,⟨true,4537118992⟩⟩,
        ⟨⟨false,461918309⟩,⟨false,463030509⟩⟩, ⟨⟨true,48223643⟩,⟨true,48083389⟩⟩,
        ⟨⟨false,5087789⟩,⟨false,5105497⟩⟩, ⟨⟨true,547554⟩,⟨true,545072⟩⟩,
        ⟨⟨false,58859⟩,⟨false,59481⟩⟩, ⟨⟨true,6694⟩,⟨true,6278⟩⟩,
        ⟨⟨false,551⟩,⟨false,944⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5992810689467⟩,⟨false,5994309537637⟩⟩, [
        ⟨⟨false,5969828716901⟩,⟨false,5971342652011⟩⟩,
        ⟨⟨true,489631812155⟩,⟨true,489187449244⟩⟩,
        ⟨⟨false,45801326181⟩,⟨false,45866012379⟩⟩, ⟨⟨true,4521688344⟩,⟨true,4513058691⟩⟩,
        ⟨⟨false,459380068⟩,⟨false,460488299⟩⟩, ⟨⟨true,47951028⟩,⟨true,47811295⟩⟩,
        ⟨⟨false,5058323⟩,⟨false,5076000⟩⟩, ⟨⟨true,544349⟩,⟨true,541826⟩⟩,
        ⟨⟨false,58487⟩,⟨false,59157⟩⟩, ⟨⟨true,6671⟩,⟨true,6209⟩⟩,
        ⟨⟨false,532⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5992810689467⟩,⟨false,5994309537637⟩⟩,
        ⟨⟨true,491896434796⟩,⟨true,491452191337⟩⟩,
        ⟨⟨false,46031869423⟩,⟨false,46096672275⟩⟩, ⟨⟨true,4545709503⟩,⟨true,4537054695⟩⟩,
        ⟨⟨false,461918980⟩,⟨false,463031244⟩⟩, ⟨⟨true,48223656⟩,⟨true,48083354⟩⟩,
        ⟨⟨false,5087773⟩,⟨false,5105529⟩⟩, ⟨⟨true,547571⟩,⟨true,545041⟩⟩,
        ⟨⟨false,58843⟩,⟨false,59513⟩⟩, ⟨⟨true,6711⟩,⟨true,6247⟩⟩,
        ⟨⟨false,535⟩,⟨false,976⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6071354832795⟩,⟨false,6072861860768⟩⟩, [
        ⟨⟨false,6048354742381⟩,⟨false,6049876934792⟩⟩,
        ⟨⟨true,487983602893⟩,⟨true,487535167433⟩⟩,
        ⟨⟨false,45837398425⟩,⟨false,45902246865⟩⟩, ⟨⟨true,4520868598⟩,⟨true,4512233276⟩⟩,
        ⟨⟨false,459399309⟩,⟨false,460507745⟩⟩, ⟨⟨true,47950586⟩,⟨true,47810802⟩⟩,
        ⟨⟨false,5058313⟩,⟨false,5076038⟩⟩, ⟨⟨true,544365⟩,⟨true,541794⟩⟩,
        ⟨⟨false,58471⟩,⟨false,59189⟩⟩, ⟨⟨true,6687⟩,⟨true,6177⟩⟩,
        ⟨⟨false,516⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6071354832795⟩,⟨false,6072861860768⟩⟩,
        ⟨⟨true,490247813666⟩,⟨true,489799498699⟩⟩,
        ⟨⟨false,46067951339⟩,⟨false,46132916436⟩⟩, ⟨⟨true,4544889527⟩,⟨true,4536229044⟩⟩,
        ⟨⟨false,461938225⟩,⟨false,463050695⟩⟩, ⟨⟨true,48223214⟩,⟨true,48082861⟩⟩,
        ⟨⟨false,5087763⟩,⟨false,5105567⟩⟩, ⟨⟨true,547587⟩,⟨true,545009⟩⟩,
        ⟨⟨false,58827⟩,⟨false,59545⟩⟩, ⟨⟨true,6727⟩,⟨true,6215⟩⟩,
        ⟨⟨false,519⟩,⟨false,1008⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6124697486838⟩,⟨false,6126212325695⟩⟩, [
        ⟨⟨false,6101662030986⟩,⟨false,6103192124814⟩⟩,
        ⟨⟨true,486058693976⟩,⟨true,485607396240⟩⟩,
        ⟨⟨false,45907916277⟩,⟨false,45972960253⟩⟩, ⟨⟨true,4518248751⟩,⟨true,4509602769⟩⟩,
        ⟨⟨false,459497930⟩,⟨false,460606949⟩⟩, ⟨⟨true,47946848⟩,⟨true,47806990⟩⟩,
        ⟨⟨false,5058434⟩,⟨false,5076207⟩⟩, ⟨⟨true,544381⟩,⟨true,541762⟩⟩,
        ⟨⟨false,58455⟩,⟨false,59221⟩⟩, ⟨⟨true,6703⟩,⟨true,6145⟩⟩,
        ⟨⟨false,500⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6124697486838⟩,⟨false,6126212325695⟩⟩,
        ⟨⟨true,488321590859⟩,⟨true,487870415278⟩⟩,
        ⟨⟨false,46138518669⟩,⟨false,46203679294⟩⟩, ⟨⟨true,4542267798⟩,⟨true,4533596646⟩⟩,
        ⟨⟨false,462036915⟩,⟨false,463149975⟩⟩, ⟨⟨true,48219472⟩,⟨true,48079048⟩⟩,
        ⟨⟨false,5087884⟩,⟨false,5105737⟩⟩, ⟨⟨true,547603⟩,⟨true,544977⟩⟩,
        ⟨⟨false,58811⟩,⟨false,59577⟩⟩, ⟨⟨true,6743⟩,⟨true,6183⟩⟩,
        ⟨⟨false,503⟩,⟨false,1040⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6160625713941⟩,⟨false,6162147344129⟩⟩, [
        ⟨⟨false,6137542589538⟩,⟨false,6139079558586⟩⟩,
        ⟨⟨true,484218203698⟩,⟨true,483764871137⟩⟩,
        ⟨⟨false,46003007032⟩,⟨false,46068245983⟩⟩, ⟨⟨true,4513300384⟩,⟨true,4504639854⟩⟩,
        ⟨⟨false,459757230⟩,⟨false,460867285⟩⟩, ⟨⟨true,47933189⟩,⟨true,47793217⟩⟩,
        ⟨⟨false,5059135⟩,⟨false,5076963⟩⟩, ⟨⟨true,544366⟩,⟨true,541699⟩⟩,
        ⟨⟨false,58439⟩,⟨false,59253⟩⟩, ⟨⟨true,6719⟩,⟨true,6113⟩⟩,
        ⟨⟨false,484⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6160625713941⟩,⟨false,6162147344129⟩⟩,
        ⟨⟨true,486478620085⟩,⟨true,486025411607⟩⟩,
        ⟨⟨false,46233739419⟩,⟨false,46299095027⟩⟩, ⟨⟨true,4537312570⟩,⟨true,4528626864⟩⟩,
        ⟨⟨false,462296577⟩,⟨false,463410676⟩⟩, ⟨⟨true,48205790⟩,⟨true,48065258⟩⟩,
        ⟨⟨false,5088588⟩,⟨false,5106493⟩⟩, ⟨⟨true,547588⟩,⟨true,544914⟩⟩,
        ⟨⟨false,58795⟩,⟨false,59609⟩⟩, ⟨⟨true,6759⟩,⟨true,6151⟩⟩,
        ⟨⟨false,487⟩,⟨false,1072⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6184624943949⟩,⟨false,6186152140338⟩⟩, [
        ⟨⟨false,6161488434089⟩,⟨false,6163031038178⟩⟩,
        ⟨⟨true,482624742959⟩,⟨true,482169951344⟩⟩,
        ⟨⟨false,46109499965⟩,⟨false,46174915749⟩⟩, ⟨⟨true,4506152409⟩,⟨true,4497474925⟩⟩,
        ⟨⟨false,460239059⟩,⟨false,461350627⟩⟩, ⟨⟨true,47900593⟩,⟨true,47760453⟩⟩,
        ⟨⟨false,5061328⟩,⟨false,5079214⟩⟩, ⟨⟨true,544239⟩,⟨true,541523⟩⟩,
        ⟨⟨false,58425⟩,⟨false,59287⟩⟩, ⟨⟨true,6735⟩,⟨true,6081⟩⟩,
        ⟨⟨false,468⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6184624943949⟩,⟨false,6186152140338⟩⟩,
        ⟨⟨true,484881576121⟩,⟨true,484426910416⟩⟩,
        ⟨⟨false,46340473902⟩,⟨false,46406006382⟩⟩, ⟨⟨true,4530148244⟩,⟨true,4521445569⟩⟩,
        ⟨⟨false,462779517⟩,⟨false,463895130⟩⟩, ⟨⟨true,48173118⟩,⟨true,48032418⟩⟩,
        ⟨⟨false,5090787⟩,⟨false,5108749⟩⟩, ⟨⟨true,547461⟩,⟨true,544738⟩⟩,
        ⟨⟨false,58781⟩,⟨false,59643⟩⟩, ⟨⟨true,6775⟩,⟨true,6119⟩⟩,
        ⟨⟨false,471⟩,⟨false,1104⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6200523554878⟩,⟨false,6202055125788⟩⟩, [
        ⟨⟨false,6177333652749⟩,⟨false,6178880683276⟩⟩,
        ⟨⟨true,481327701650⟩,⟨true,480871849394⟩⟩,
        ⟨⟨false,46215975340⟩,⟨false,46281542880⟩⟩, ⟨⟨true,4497386413⟩,⟨true,4488691231⟩⟩,
        ⟨⟨false,460962827⟩,⟨false,462076295⟩⟩, ⟨⟨true,47840686⟩,⟨true,47700309⟩⟩,
        ⟨⟨false,5066280⟩,⟨false,5084231⟩⟩, ⟨⟨true,543848⟩,⟨true,541082⟩⟩,
        ⟨⟨false,58436⟩,⟨false,59346⟩⟩, ⟨⟨true,6751⟩,⟨true,6049⟩⟩,
        ⟨⟨false,452⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6200523554878⟩,⟨false,6202055125788⟩⟩,
        ⟨⟨true,483580139045⟩,⟨true,483124414365⟩⟩,
        ⟨⟨false,46447312214⟩,⟨false,46512996538⟩⟩, ⟨⟨true,4521352192⟩,⟨true,4512631795⟩⟩,
        ⟨⟨false,463505784⟩,⟨false,464623297⟩⟩, ⟨⟨true,48113004⟩,⟨true,47972067⟩⟩,
        ⟨⟨false,5095757⟩,⟨false,5113785⟩⟩, ⟨⟨true,547068⟩,⟨true,544297⟩⟩,
        ⟨⟨false,58792⟩,⟨false,59702⟩⟩, ⟨⟨true,6791⟩,⟨true,6087⟩⟩,
        ⟨⟨false,455⟩,⟨false,1136⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6210968866634⟩,⟨false,6212503766271⟩⟩, [
        ⟨⟨false,6187729555212⟩,⟨false,6189279950991⟩⟩,
        ⟨⟨true,480316892172⟩,⟨true,479860254606⟩⟩,
        ⟨⟨false,46314458810⟩,⟨false,46380151931⟩⟩, ⟨⟨true,4487771345⟩,⟨true,4479059013⟩⟩,
        ⟨⟨false,461903496⟩,⟨false,463019121⟩⟩, ⟨⟨true,47748488⟩,⟨true,47607812⟩⟩,
        ⟨⟨false,5075315⟩,⟨false,5093345⟩⟩, ⟨⟨true,542979⟩,⟨true,540163⟩⟩,
        ⟨⟨false,58499⟩,⟨false,59458⟩⟩, ⟨⟨true,6767⟩,⟨true,6017⟩⟩,
        ⟨⟨false,436⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6210968866634⟩,⟨false,6212503766271⟩⟩,
        ⟨⟨true,482564505568⟩,⟨true,482107996807⟩⟩,
        ⟨⟨false,46546267621⟩,⟨false,46612077669⟩⟩, ⟨⟨true,4511690857⟩,⟨true,4502953275⟩⟩,
        ⟨⟨false,464451000⟩,⟨false,465570673⟩⟩, ⟨⟨true,48020360⟩,⟨true,47879124⟩⟩,
        ⟨⟨false,5104836⟩,⟨false,5122942⟩⟩, ⟨⟨true,546197⟩,⟨true,543374⟩⟩,
        ⟨⟨false,58856⟩,⟨false,59815⟩⟩, ⟨⟨true,6807⟩,⟨true,6055⟩⟩,
        ⟨⟨false,439⟩,⟨false,1168⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6217774741860⟩,⟨false,6219312108783⟩⟩, [
        ⟨⟨false,6194492266137⟩,⟨false,6196045153216⟩⟩,
        ⟨⟨true,479554952276⟩,⟨true,479097735700⟩⟩,
        ⟨⟨false,46400437017⟩,⟨false,46466231253⟩⟩, ⟨⟨true,4478054538⟩,⟨true,4469326444⟩⟩,
        ⟨⟨false,463003332⟩,⟨false,464121254⟩⟩, ⟨⟨true,47623824⟩,⟨true,47482793⟩⟩,
        ⟨⟨false,5089447⟩,⟨false,5107567⟩⟩, ⟨⟨true,541394⟩,⟨true,538522⟩⟩,
        ⟨⟨false,58660⟩,⟨false,59667⟩⟩, ⟨⟨true,6770⟩,⟨true,5972⟩⟩,
        ⟨⟨false,420⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6217774741860⟩,⟨false,6219312108783⟩⟩,
        ⟨⟨true,481797687345⟩,⟨true,481340600268⟩⟩,
        ⟨⟨false,46632798003⟩,⟨false,46698709349⟩⟩, ⟨⟨true,4501911450⟩,⟨true,4493158058⟩⟩,
        ⟨⟨false,465557942⟩,⟨false,466679922⟩⟩, ⟨⟨true,47894885⟩,⟨true,47753295⟩⟩,
        ⟨⟨false,5119061⟩,⟨false,5137259⟩⟩, ⟨⟨true,544600⟩,⟨true,541725⟩⟩,
        ⟨⟨false,59017⟩,⟨false,60025⟩⟩, ⟨⟨true,6810⟩,⟨true,6010⟩⟩,
        ⟨⟨false,423⟩,⟨false,1200⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5746118155041⟩,⟨false,5753063416706⟩⟩, [
        ⟨⟨false,5709167937754⟩,⟨false,5716120882780⟩⟩,
        ⟨⟨true,648872590487⟩,⟨true,647568031324⟩⟩,
        ⟨⟨false,73549848344⟩,⟨false,73757390370⟩⟩, ⟨⟨true,8395255390⟩,⟨true,8364810029⟩⟩,
        ⟨⟨false,952580264⟩,⟨false,956836782⟩⟩, ⟨⟨true,109196817⟩,⟨true,108620226⟩⟩,
        ⟨⟨false,12401514⟩,⟨false,12477931⟩⟩, ⟨⟨true,1427678⟩,⟨true,1417689⟩⟩,
        ⟨⟨false,162248⟩,⟨false,163567⟩⟩, ⟨⟨true,18777⟩,⟨true,18577⟩⟩,
        ⟨⟨false,2110⟩,⟨false,2180⟩⟩, ⟨⟨true,277⟩,⟨true,217⟩⟩], [
        ⟨⟨false,5746118155041⟩,⟨false,5753063416706⟩⟩,
        ⟨⟨true,653077522094⟩,⟨true,651770406804⟩⟩,
        ⟨⟨false,74028416650⟩,⟨false,74236645390⟩⟩, ⟨⟨true,8449949735⟩,⟨true,8419380376⟩⟩,
        ⟨⟨false,958810795⟩,⟨false,963086755⟩⟩, ⟨⟨true,109911912⟩,⟨true,109332489⟩⟩,
        ⟨⟨false,12483038⟩,⟨false,12559848⟩⟩, ⟨⟨true,1437076⟩,⟨true,1427029⟩⟩,
        ⟨⟨false,163320⟩,⟨false,164648⟩⟩, ⟨⟨true,18902⟩,⟨true,18699⟩⟩,
        ⟨⟨false,2122⟩,⟨false,2197⟩⟩, ⟨⟨true,277⟩,⟨true,219⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9349482895416⟩,⟨false,9360248439920⟩⟩, [
        ⟨⟨false,9294911332233⟩,⟨false,9305692905287⟩⟩,
        ⟨⟨true,1003999149210⟩,⟨true,1002007410539⟩⟩,
        ⟨⟨false,108647834628⟩,⟨false,108954475466⟩⟩,
        ⟨⟨true,11889905365⟩,⟨true,11846500984⟩⟩, ⟨⟨false,1298563349⟩,⟨false,1304423387⟩⟩,
        ⟨⟨true,143828408⟩,⟨true,143060255⟩⟩, ⟨⟨false,15835516⟩,⟨false,15934300⟩⟩,
        ⟨⟨true,1773225⟩,⟨true,1760645⟩⟩, ⟨⟨false,196541⟩,⟨false,198183⟩⟩,
        ⟨⟨true,22272⟩,⟨true,21990⟩⟩, ⟨⟨false,2432⟩,⟨false,2553⟩⟩, ⟨⟨true,339⟩,⟨true,226⟩⟩], [
        ⟨⟨false,9349482895416⟩,⟨false,9360248439920⟩⟩,
        ⟨⟨true,1009952857716⟩,⟨true,1007957822660⟩⟩,
        ⟨⟨false,109300110475⟩,⟨false,109607669770⟩⟩,
        ⟨⟨true,11961930195⟩,⟨true,11918362763⟩⟩, ⟨⟨false,1306518025⟩,⟨false,1312403018⟩⟩,
        ⟨⟨true,144716416⟩,⟨true,143944718⟩⟩, ⟨⟨false,15934266⟩,⟨false,16033528⟩⟩,
        ⟨⟨true,1784358⟩,⟨true,1771710⟩⟩, ⟨⟨false,197785⟩,⟨false,199438⟩⟩,
        ⟨⟨true,22414⟩,⟨true,22127⟩⟩, ⟨⟨false,2444⟩,⟨false,2571⟩⟩, ⟨⟨true,339⟩,⟨true,228⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11588655615413⟩,⟨false,11601462807369⟩⟩, [
        ⟨⟨false,11526129922354⟩,⟨false,11538959369844⟩⟩,
        ⟨⟨true,1192179132235⟩,⟨true,1189832129567⟩⟩,
        ⟨⟨false,124498494547⟩,⟨false,124850839559⟩⟩,
        ⟨⟨true,13236064580⟩,⟨true,13187438641⟩⟩, ⟨⟨false,1412277981⟩,⟨false,1418697895⟩⟩,
        ⟨⟨true,153552181⟩,⟨true,152726269⟩⟩, ⟨⟨false,16659027⟩,⟨false,16763645⟩⟩,
        ⟨⟨true,1844133⟩,⟨true,1830947⟩⟩, ⟨⟨false,202536⟩,⟨false,204279⟩⟩,
        ⟨⟨true,22818⟩,⟨true,22482⟩⟩, ⟨⟨false,2451⟩,⟨false,2622⟩⟩, ⟨⟨true,371⟩,⟨true,210⟩⟩], [
        ⟨⟨false,11588655615413⟩,⟨false,11601462807369⟩⟩,
        ⟨⟨true,1198805903600⟩,⟨true,1196455451771⟩⟩,
        ⟨⟨false,125207835159⟩,⟨false,125561170246⟩⟩,
        ⟨⟨true,13312951256⟩,⟨true,13264151110⟩⟩, ⟨⟨false,1420645930⟩,⟨false,1427092191⟩⟩,
        ⟨⟨true,154475634⟩,⟨true,153646022⟩⟩, ⟨⟨false,16760799⟩,⟨false,16865909⟩⟩,
        ⟨⟨true,1855528⟩,⟨true,1842272⟩⟩, ⟨⟨false,203805⟩,⟨false,205554⟩⟩,
        ⟨⟨true,22962⟩,⟨true,22621⟩⟩, ⟨⟨false,2463⟩,⟨false,2640⟩⟩, ⟨⟨true,371⟩,⟨true,212⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12967491763055⟩,⟨false,12981351628334⟩⟩, [
        ⟨⟨false,12901627654753⟩,⟨false,12915513677208⟩⟩,
        ⟨⟨true,1287856084359⟩,⟨true,1285328249599⟩⟩,
        ⟨⟨false,131153101510⟩,⟨false,131525709643⟩⟩,
        ⟨⟨true,13703439171⟩,⟨true,13652847976⟩⟩, ⟨⟨false,1444943012⟩,⟨false,1451540218⟩⟩,
        ⟨⟨true,155868010⟩,⟨true,155026747⟩⟩, ⟨⟨false,16821566⟩,⟨false,16927502⟩⟩,
        ⟨⟨true,1855780⟩,⟨true,1842454⟩⟩, ⟨⟨false,203331⟩,⟨false,205131⟩⟩,
        ⟨⟨true,22901⟩,⟨true,22516⟩⟩, ⟨⟨false,2435⟩,⟨false,2654⟩⟩, ⟨⟨true,403⟩,⟨true,194⟩⟩], [
        ⟨⟨false,12967491763055⟩,⟨false,12981351628334⟩⟩,
        ⟨⟨true,1294716341256⟩,⟨true,1292185054900⟩⟩,
        ⟨⟨false,131878829377⟩,⟨false,132252447492⟩⟩,
        ⟨⟨true,13781482778⟩,⟨true,13730714556⟩⟩, ⟨⟨false,1453392512⟩,⟨false,1460016368⟩⟩,
        ⟨⟨true,156797273⟩,⟨true,155952280⟩⟩, ⟨⟨false,16923750⟩,⟨false,17030181⟩⟩,
        ⟨⟨true,1867203⟩,⟨true,1853808⟩⟩, ⟨⟨false,204602⟩,⟨false,206408⟩⟩,
        ⟨⟨true,23045⟩,⟨true,22655⟩⟩, ⟨⟨false,2447⟩,⟨false,2672⟩⟩, ⟨⟨true,403⟩,⟨true,196⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13808854785496⟩,⟨false,13823232249873⟩⟩, [
        ⟨⟨false,13741727315074⟩,⟨false,13756133058956⟩⟩,
        ⟨⟨true,1333804590098⟩,⟨true,1331185961868⟩⟩,
        ⟨⟨false,133671509293⟩,⟨false,134052630658⟩⟩,
        ⟨⟨true,13843229470⟩,⟨true,13791967601⟩⟩, ⟨⟨false,1452671622⟩,⟨false,1459317562⟩⟩,
        ⟨⟨true,156303082⟩,⟨true,155458408⟩⟩, ⟨⟨false,16845786⟩,⟨false,16951979⟩⟩,
        ⟨⟨true,1857183⟩,⟨true,1843798⟩⟩, ⟨⟨false,203384⟩,⟨false,205233⟩⟩,
        ⟨⟨true,22933⟩,⟨true,22500⟩⟩, ⟨⟨false,2419⟩,⟨false,2686⟩⟩, ⟨⟨true,435⟩,⟨true,178⟩⟩], [
        ⟨⟨false,13808854785496⟩,⟨false,13823232249873⟩⟩,
        ⟨⟨true,1340734620420⟩,⟨true,1338112556787⟩⟩,
        ⟨⟨false,134401114247⟩,⟨false,134783250455⟩⟩,
        ⟨⟨true,13921490230⟩,⟨true,13870050734⟩⟩, ⟨⟨false,1461133279⟩,⟨false,1467805921⟩⟩,
        ⟨⟨true,157233035⟩,⟨true,156384627⟩⟩, ⟨⟨false,16948010⟩,⟨false,17054696⟩⟩,
        ⟨⟨true,1868609⟩,⟨true,1855154⟩⟩, ⟨⟨false,204655⟩,⟨false,206510⟩⟩,
        ⟨⟨true,23077⟩,⟨true,22639⟩⟩, ⟨⟨false,2431⟩,⟨false,2704⟩⟩, ⟨⟨true,435⟩,⟨true,180⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14317599458813⟩,⟨false,14332214511059⟩⟩, [
        ⟨⟨false,14250066074721⟩,⟨false,14264710399973⟩⟩,
        ⟨⟨true,1354010065564⟩,⟨true,1351346170135⟩⟩,
        ⟨⟨false,134480353453⟩,⟨false,134864780030⟩⟩,
        ⟨⟨true,13876235324⟩,⟨true,13824776799⟩⟩, ⟨⟨false,1454016170⟩,⟨false,1460672855⟩⟩,
        ⟨⟨true,156359284⟩,⟨true,155514017⟩⟩, ⟨⟨false,16848085⟩,⟨false,16954350⟩⟩,
        ⟨⟨true,1857305⟩,⟨true,1843872⟩⟩, ⟨⟨false,203368⟩,⟨false,205265⟩⟩,
        ⟨⟨true,22965⟩,⟨true,22484⟩⟩, ⟨⟨false,2403⟩,⟨false,2718⟩⟩, ⟨⟨true,467⟩,⟨true,162⟩⟩], [
        ⟨⟨false,14317599458813⟩,⟨false,14332214511059⟩⟩,
        ⟨⟨true,1360956552381⟩,⟨true,1358289229958⟩⟩,
        ⟨⟨false,135210633150⟩,⟨false,135596075581⟩⟩,
        ⟨⟨true,13954524097⟩,⟨true,13902887849⟩⟩, ⟨⟨false,1462478994⟩,⟨false,1469162385⟩⟩,
        ⟨⟨true,157289286⟩,⟨true,156440284⟩⟩, ⟨⟨false,16950310⟩,⟨false,17057070⟩⟩,
        ⟨⟨true,1868732⟩,⟨true,1855228⟩⟩, ⟨⟨false,204639⟩,⟨false,206542⟩⟩,
        ⟨⟨true,23109⟩,⟨true,22623⟩⟩, ⟨⟨false,2415⟩,⟨false,2736⟩⟩, ⟨⟨true,467⟩,⟨true,164⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14622432487592⟩,⟨false,14637144751509⟩⟩, [
        ⟨⟨false,14554803250009⟩,⟨false,14569545158645⟩⟩,
        ⟨⟨true,1361543255096⟩,⟨true,1358856680679⟩⟩,
        ⟨⟨false,134671099371⟩,⟨false,135056638113⟩⟩,
        ⟨⟨true,13881253670⟩,⟨true,13829751551⟩⟩, ⟨⟨false,1454148904⟩,⟨false,1460807189⟩⟩,
        ⟨⟨true,156362967⟩,⟨true,155517611⟩⟩, ⟨⟨false,16848161⟩,⟨false,16954475⟩⟩,
        ⟨⟨true,1857337⟩,⟨true,1843856⟩⟩, ⟨⟨false,203352⟩,⟨false,205297⟩⟩,
        ⟨⟨true,22997⟩,⟨true,22468⟩⟩, ⟨⟨false,2387⟩,⟨false,2750⟩⟩, ⟨⟨true,499⟩,⟨true,146⟩⟩], [
        ⟨⟨false,14622432487592⟩,⟨false,14637144751509⟩⟩,
        ⟨⟨true,1368492239622⟩,⟨true,1365802240218⟩⟩,
        ⟨⟨false,135401445767⟩,⟨false,135788000526⟩⟩,
        ⟨⟨true,13959544269⟩,⟨true,13907864417⟩⟩, ⟨⟨false,1462611777⟩,⟨false,1469296767⟩⟩,
        ⟨⟨true,157292970⟩,⟨true,156443880⟩⟩, ⟨⟨false,16950386⟩,⟨false,17057195⟩⟩,
        ⟨⟨true,1868764⟩,⟨true,1855212⟩⟩, ⟨⟨false,204623⟩,⟨false,206574⟩⟩,
        ⟨⟨true,23141⟩,⟨true,22607⟩⟩, ⟨⟨false,2399⟩,⟨false,2768⟩⟩, ⟨⟨true,499⟩,⟨true,148⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14803428854714⟩,⟨false,14818172045651⟩⟩, [
        ⟨⟨false,14735789573727⟩,⟨false,14750562485935⟩⟩,
        ⟨⟨true,1363282764500⟩,⟨true,1360584566966⟩⟩,
        ⟨⟨false,134690983465⟩,⟨false,135076772891⟩⟩,
        ⟨⟨true,13881510165⟩,⟨true,13830003311⟩⟩, ⟨⟨false,1454152254⟩,⟨false,1460810661⟩⟩,
        ⟨⟨true,156363042⟩,⟨true,155517637⟩⟩, ⟨⟨false,16848145⟩,⟨false,16954507⟩⟩,
        ⟨⟨true,1857369⟩,⟨true,1843840⟩⟩, ⟨⟨false,203336⟩,⟨false,205329⟩⟩,
        ⟨⟨true,23029⟩,⟨true,22452⟩⟩, ⟨⟨false,2371⟩,⟨false,2782⟩⟩, ⟨⟨true,531⟩,⟨true,130⟩⟩], [
        ⟨⟨false,14803428854714⟩,⟨false,14818172045651⟩⟩,
        ⟨⟨true,1370231876075⟩,⟨true,1367530253590⟩⟩,
        ⟨⟨false,135421331561⟩,⟨false,135808137016⟩⟩,
        ⟨⟨true,13959800789⟩,⟨true,13908116197⟩⟩, ⟨⟨false,1462615128⟩,⟨false,1469300240⟩⟩,
        ⟨⟨true,157293045⟩,⟨true,156443906⟩⟩, ⟨⟨false,16950370⟩,⟨false,17057227⟩⟩,
        ⟨⟨true,1868796⟩,⟨true,1855196⟩⟩, ⟨⟨false,204607⟩,⟨false,206606⟩⟩,
        ⟨⟨true,23173⟩,⟨true,22591⟩⟩, ⟨⟨false,2383⟩,⟨false,2800⟩⟩, ⟨⟨true,531⟩,⟨true,132⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14909915046905⟩,⟨false,14924675432919⟩⟩, [
        ⟨⟨false,14842273064327⟩,⟨false,14857063202021⟩⟩,
        ⟨⟨true,1362688910951⟩,⟨true,1359984085143⟩⟩,
        ⟨⟨false,134696314922⟩,⟨false,135082186728⟩⟩,
        ⟨⟨true,13881456281⟩,⟨true,13829948218⟩⟩, ⟨⟨false,1454152821⟩,⟨false,1460811287⟩⟩,
        ⟨⟨true,156363055⟩,⟨true,155517602⟩⟩, ⟨⟨false,16848129⟩,⟨false,16954539⟩⟩,
        ⟨⟨true,1857386⟩,⟨true,1843809⟩⟩, ⟨⟨false,203320⟩,⟨false,205361⟩⟩,
        ⟨⟨true,23046⟩,⟨true,22421⟩⟩, ⟨⟨false,2355⟩,⟨false,2814⟩⟩, ⟨⟨true,548⟩,⟨true,99⟩⟩], [
        ⟨⟨false,14909915046905⟩,⟨false,14924675432919⟩⟩,
        ⟨⟨true,1369637995152⟩,⟨true,1366929744657⟩⟩,
        ⟨⟨false,135426663316⟩,⟨false,135813551151⟩⟩,
        ⟨⟨true,13959746902⟩,⟨true,13908061099⟩⟩, ⟨⟨false,1462615695⟩,⟨false,1469300867⟩⟩,
        ⟨⟨true,157293058⟩,⟨true,156443871⟩⟩, ⟨⟨false,16950354⟩,⟨false,17057259⟩⟩,
        ⟨⟨true,1868813⟩,⟨true,1855165⟩⟩, ⟨⟨false,204591⟩,⟨false,206638⟩⟩,
        ⟨⟨true,23190⟩,⟨true,22560⟩⟩, ⟨⟨false,2367⟩,⟨false,2832⟩⟩, ⟨⟨true,548⟩,⟨true,101⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14971991360220⟩,⟨false,14986771629021⟩⟩, [
        ⟨⟨false,14904335212473⟩,⟨false,14919145310045⟩⟩,
        ⟨⟨true,1361395107248⟩,⟨true,1358685976536⟩⟩,
        ⟨⟨false,134724480293⟩,⟨false,135110520370⟩⟩,
        ⟨⟨true,13880818517⟩,⟨true,13829304815⟩⟩, ⟨⟨false,1454167755⟩,⟨false,1460826430⟩⟩,
        ⟨⟨true,156362717⟩,⟨true,155517213⟩⟩, ⟨⟨false,16848116⟩,⟨false,16954574⟩⟩,
        ⟨⟨true,1857402⟩,⟨true,1843777⟩⟩, ⟨⟨false,203304⟩,⟨false,205393⟩⟩,
        ⟨⟨true,23062⟩,⟨true,22389⟩⟩, ⟨⟨false,2339⟩,⟨false,2846⟩⟩, ⟨⟨true,564⟩,⟨true,67⟩⟩], [
        ⟨⟨false,14971991360220⟩,⟨false,14986771629021⟩⟩,
        ⟨⟨true,1368343870662⟩,⟨true,1365631316164⟩⟩,
        ⟨⟨false,135454836212⟩,⟨false,135841892308⟩⟩,
        ⟨⟨true,13959108960⟩,⟨true,13907417510⟩⟩, ⟨⟨false,1462630634⟩,⟨false,1469316015⟩⟩,
        ⟨⟨true,157292720⟩,⟨true,156443482⟩⟩, ⟨⟨false,16950341⟩,⟨false,17057294⟩⟩,
        ⟨⟨true,1868829⟩,⟨true,1855133⟩⟩, ⟨⟨false,204575⟩,⟨false,206670⟩⟩,
        ⟨⟨true,23206⟩,⟨true,22528⟩⟩, ⟨⟨false,2351⟩,⟨false,2864⟩⟩, ⟨⟨true,564⟩,⟨true,69⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15007850777748⟩,⟨false,15022648393833⟩⟩, [
        ⟨⟨false,14940170706595⟩,⟨false,14954998228788⟩⟩,
        ⟨⟨true,1360097826221⟩,⟨true,1357385781370⟩⟩,
        ⟨⟨false,134772136556⟩,⟨false,135158369428⟩⟩,
        ⟨⟨true,13879042392⟩,⟨true,13827518496⟩⟩, ⟨⟨false,1454234854⟩,⟨false,1460894068⟩⟩,
        ⟨⟨true,156360172⟩,⟨true,155514598⟩⟩, ⟨⟨false,16848192⟩,⟨false,16954699⟩⟩,
        ⟨⟨true,1857418⟩,⟨true,1843745⟩⟩, ⟨⟨false,203288⟩,⟨false,205425⟩⟩,
        ⟨⟨true,23078⟩,⟨true,22357⟩⟩, ⟨⟨false,2323⟩,⟨false,2878⟩⟩, ⟨⟨true,580⟩,⟨true,35⟩⟩], [
        ⟨⟨false,15007850777748⟩,⟨false,15022648393833⟩⟩,
        ⟨⟨true,1367045698100⟩,⟨true,1364330230672⟩⟩,
        ⟨⟨false,135502526171⟩,⟨false,135889775062⟩⟩,
        ⟨⟨true,13957331542⟩,⟨true,13905629894⟩⟩, ⟨⟨false,1462697783⟩,⟨false,1469383704⟩⟩,
        ⟨⟨true,157290175⟩,⟨true,156440865⟩⟩, ⟨⟨false,16950417⟩,⟨false,17057419⟩⟩,
        ⟨⟨true,1868845⟩,⟨true,1855101⟩⟩, ⟨⟨false,204559⟩,⟨false,206702⟩⟩,
        ⟨⟨true,23222⟩,⟨true,22496⟩⟩, ⟨⟨false,2335⟩,⟨false,2896⟩⟩, ⟨⟨true,580⟩,⟨true,37⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15028377766260⟩,⟨false,15043188763204⟩⟩, [
        ⟨⟨false,14960670070913⟩,⟨false,14975511033423⟩⟩,
        ⟨⟨true,1359039268650⟩,⟨true,1356325205650⟩⟩,
        ⟨⟨false,134827196899⟩,⟨false,135213610646⟩⟩,
        ⟨⟨true,13876157452⟩,⟨true,13824620254⟩⟩, ⟨⟨false,1454387087⟩,⟨false,1461047236⟩⟩,
        ⟨⟨true,156352104⟩,⟨true,155506426⟩⟩, ⟨⟨false,16848602⟩,⟨false,16955159⟩⟩,
        ⟨⟨true,1857419⟩,⟨true,1843698⟩⟩, ⟨⟨false,203272⟩,⟨false,205457⟩⟩,
        ⟨⟨true,23094⟩,⟨true,22325⟩⟩, ⟨⟨false,2307⟩,⟨false,2910⟩⟩, ⟨⟨true,596⟩,⟨true,3⟩⟩], [
        ⟨⟨false,15028377766260⟩,⟨false,15043188763204⟩⟩,
        ⟨⟨true,1365985693182⟩,⟨true,1363268208685⟩⟩,
        ⟨⟨false,135557662894⟩,⟨false,135945092705⟩⟩,
        ⟨⟨true,13954442543⟩,⟨true,13902727587⟩⟩, ⟨⟨false,1462850234⟩,⟨false,1469537089⟩⟩,
        ⟨⟨true,157282095⟩,⟨true,156432682⟩⟩, ⟨⟨false,16950828⟩,⟨false,17057880⟩⟩,
        ⟨⟨true,1868846⟩,⟨true,1855054⟩⟩, ⟨⟨false,204543⟩,⟨false,206734⟩⟩,
        ⟨⟨true,23238⟩,⟨true,22464⟩⟩, ⟨⟨false,2319⟩,⟨false,2928⟩⟩, ⟨⟨true,596⟩,⟨true,5⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15040021491268⟩,⟨false,15054842089904⟩⟩, [
        ⟨⟨false,14972287395864⟩,⟨false,14987137998794⟩⟩,
        ⟨⟨true,1358259075200⟩,⟨true,1355543581586⟩⟩,
        ⟨⟨false,134879820260⟩,⟨false,135266388451⟩⟩,
        ⟨⟨true,13872592490⟩,⟨true,13821040879⟩⟩, ⟨⟨false,1454629637⟩,⟨false,1461291057⟩⟩,
        ⟨⟨true,156335551⟩,⟨true,155489722⟩⟩, ⟨⟨false,16849715⟩,⟨false,16956328⟩⟩,
        ⟨⟨true,1857364⟩,⟨true,1843595⟩⟩, ⟨⟨false,203256⟩,⟨false,205489⟩⟩,
        ⟨⟨true,23110⟩,⟨true,22293⟩⟩, ⟨⟨false,2291⟩,⟨false,2942⟩⟩, ⟨⟨true,612⟩,⟨false,29⟩⟩], [
        ⟨⟨false,15040021491268⟩,⟨false,15054842089904⟩⟩,
        ⟨⟨true,1365203711213⟩,⟨true,1362484796819⟩⟩,
        ⟨⟨false,135610407942⟩,⟨false,135997992290⟩⟩,
        ⟨⟨true,13950869265⟩,⟨true,13899139884⟩⟩, ⟨⟨false,1463093356⟩,⟨false,1469781481⟩⟩,
        ⟨⟨true,157265503⟩,⟨true,156415940⟩⟩, ⟨⟨false,16951947⟩,⟨false,17059050⟩⟩,
        ⟨⟨true,1868791⟩,⟨true,1854951⟩⟩, ⟨⟨false,204527⟩,⟨false,206766⟩⟩,
        ⟨⟨true,23254⟩,⟨true,22432⟩⟩, ⟨⟨false,2303⟩,⟨false,2960⟩⟩, ⟨⟨true,612⟩,⟨false,27⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15046566396037⟩,⟨false,15061393552874⟩⟩, [
        ⟨⟨false,14978809819196⟩,⟨false,14993667001950⟩⟩,
        ⟨⟨true,1357719290613⟩,⟨true,1355002787784⟩⟩,
        ⟨⟨false,134924621249⟩,⟨false,135311313826⟩⟩,
        ⟨⟨true,13868863329⟩,⟨true,13817297778⟩⟩, ⟨⟨false,1454940943⟩,⟨false,1461603845⟩⟩,
        ⟨⟨true,156309509⟩,⟨true,155463489⟩⟩, ⟨⟨false,16851881⟩,⟨false,16958555⟩⟩,
        ⟨⟨true,1857203⟩,⟨true,1843386⟩⟩, ⟨⟨false,203247⟩,⟨false,205528⟩⟩,
        ⟨⟨true,23126⟩,⟨true,22261⟩⟩, ⟨⟨false,2275⟩,⟨false,2974⟩⟩, ⟨⟨true,628⟩,⟨false,61⟩⟩], [
        ⟨⟨false,15046566396037⟩,⟨false,15061393552874⟩⟩,
        ⟨⟨true,1364662055238⟩,⟨true,1361942131737⟩⟩,
        ⟨⟨false,135655365154⟩,⟨false,136043074040⟩⟩,
        ⟨⟨true,13947127023⟩,⟨true,13895383678⟩⟩, ⟨⟨false,1463405764⟩,⟨false,1470095372⟩⟩,
        ⟨⟨true,157239369⟩,⟨true,156389612⟩⟩, ⟨⟨false,16954119⟩,⟨false,17061285⟩⟩,
        ⟨⟨true,1868630⟩,⟨true,1854741⟩⟩, ⟨⟨false,204518⟩,⟨false,206805⟩⟩,
        ⟨⟨true,23270⟩,⟨true,22400⟩⟩, ⟨⟨false,2287⟩,⟨false,2992⟩⟩, ⟨⟨true,628⟩,⟨false,59⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15050211915423⟩,⟨false,15065043388908⟩⟩, [
        ⟨⟨false,14982437652256⟩,⟨false,14997299161526⟩⟩,
        ⟨⟨true,1357362167916⟩,⟨true,1354644965772⟩⟩,
        ⟨⟨false,134959849217⟩,⟨false,135346638355⟩⟩,
        ⟨⟨true,13865381163⟩,⟨true,13813803105⟩⟩, ⟨⟨false,1455285853⟩,⟨false,1461950308⟩⟩,
        ⟨⟨true,156275295⟩,⟨true,155429049⟩⟩, ⟨⟨false,16855263⟩,⟨false,16962005⟩⟩,
        ⟨⟨true,1856887⟩,⟨true,1843021⟩⟩, ⟨⟨false,203256⟩,⟨false,205585⟩⟩,
        ⟨⟨true,23142⟩,⟨true,22229⟩⟩, ⟨⟨false,2259⟩,⟨false,3006⟩⟩, ⟨⟨true,644⟩,⟨false,93⟩⟩], [
        ⟨⟨false,15050211915423⟩,⟨false,15065043388908⟩⟩,
        ⟨⟨true,1364303184243⟩,⟨true,1361582561011⟩⟩,
        ⟨⟨false,135690766299⟩,⟨false,136078571929⟩⟩,
        ⟨⟨true,13943627665⟩,⟨true,13891871781⟩⟩, ⟨⟨false,1463752382⟩,⟨false,1470443550⟩⟩,
        ⟨⟨true,157204985⟩,⟨true,156355001⟩⟩, ⟨⟨false,16957517⟩,⟨false,17064753⟩⟩,
        ⟨⟨true,1868314⟩,⟨true,1854372⟩⟩, ⟨⟨false,204527⟩,⟨false,206862⟩⟩,
        ⟨⟨true,23286⟩,⟨true,22368⟩⟩, ⟨⟨false,2271⟩,⟨false,3024⟩⟩, ⟨⟨true,644⟩,⟨false,91⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15052224064620⟩,⟨false,15067058296399⟩⟩, [
        ⟨⟨false,14984436682939⟩,⟨false,14999300953261⟩⟩,
        ⟨⟨true,1357133876452⟩,⟨true,1354416199782⟩⟩,
        ⟨⟨false,134985960918⟩,⟨false,135372822888⟩⟩,
        ⟨⟨true,13862389915⟩,⟨true,13810801267⟩⟩, ⟨⟨false,1455629039⟩,⟨false,1462295001⟩⟩,
        ⟨⟨true,156235879⟩,⟨true,155389386⟩⟩, ⟨⟨false,16859779⟩,⟨false,16966595⟩⟩,
        ⟨⟨true,1856387⟩,⟨true,1842470⟩⟩, ⟨⟨false,203293⟩,⟨false,205670⟩⟩,
        ⟨⟨true,23158⟩,⟨true,22197⟩⟩, ⟨⟨false,2243⟩,⟨false,3038⟩⟩, ⟨⟨true,660⟩,⟨false,125⟩⟩], [
        ⟨⟨false,15052224064620⟩,⟨false,15067058296399⟩⟩,
        ⟨⟨true,1364073389935⟩,⟨true,1361352291415⟩⟩,
        ⟨⟨false,135717050432⟩,⟨false,136104929108⟩⟩,
        ⟨⟨true,13940616604⟩,⟨true,13888850086⟩⟩, ⟨⟨false,1464097850⟩,⟨false,1470790531⟩⟩,
        ⟨⟨true,157165307⟩,⟨true,156315074⟩⟩, ⟨⟨false,16962065⟩,⟨false,17069374⟩⟩,
        ⟨⟨true,1867810⟩,⟨true,1853816⟩⟩, ⟨⟨false,204564⟩,⟨false,206947⟩⟩,
        ⟨⟨true,23302⟩,⟨true,22336⟩⟩, ⟨⟨false,2255⟩,⟨false,3056⟩⟩, ⟨⟨true,660⟩,⟨false,123⟩⟩,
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
        (hz : (⟨⟨true,932621469988⟩,⟨true,922804401883⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,932621469988⟩,⟨true,922804401883⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z8B1
