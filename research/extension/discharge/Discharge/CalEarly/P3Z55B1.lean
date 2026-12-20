import Discharge.CalEarly.P3Z55D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z55B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z55D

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

private def midA : Iv := ⟨⟨false,22560574743299⟩,⟨false,22562611648244⟩⟩
private def halfA : Iv := ⟨⟨false,4011239711008⟩,⟨false,4011302767430⟩⟩
private def midB : Iv := ⟨⟨false,30671934841362⟩,⟨false,30672984822045⟩⟩
private def halfB : Iv := ⟨⟨false,4099070406371⟩,⟨false,4100120387054⟩⟩
private def midDiff : Iv := ⟨⟨true,8111360098065⟩,⟨true,8110373173799⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137492831805⟩,⟨true,4137440335483⟩⟩,
    ⟨⟨false,131991704837⟩,⟨false,131992623351⟩⟩, ⟨⟨false,1174207552⟩,⟨false,1174298310⟩⟩,
    ⟨⟨true,13619991⟩,⟨true,13619873⟩⟩, ⟨⟨true,1042528⟩,⟨true,1042437⟩⟩,
    ⟨⟨false,10939⟩,⟨false,10942⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137440317656⟩,⟨false,4137492885527⟩⟩,
    ⟨⟨false,130270536603⟩,⟨false,130306515746⟩⟩, ⟨⟨false,1427116752⟩,⟨false,1427781981⟩⟩,
    ⟨⟨true,11895613⟩,⟨true,11883425⟩⟩, ⟨⟨true,1253839⟩,⟨true,1252612⟩⟩,
    ⟨⟨false,4919⟩,⟨false,4939⟩⟩, ⟨⟨false,1881⟩,⟨false,1888⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1808063571714⟩,⟨false,1808656576919⟩⟩, [
        ⟨⟨false,1796714055033⟩,⟨false,1797312429093⟩⟩,
        ⟨⟨true,201564099665⟩,⟨true,201404287112⟩⟩,
        ⟨⟨false,22607640527⟩,⟨false,22636219715⟩⟩, ⟨⟨true,2545603998⟩,⟨true,2541169436⟩⟩,
        ⟨⟨false,286021056⟩,⟨false,286660748⟩⟩, ⟨⟨true,32324329⟩,⟨true,32236029⟩⟩,
        ⟨⟨false,3637938⟩,⟨false,3649795⟩⟩, ⟨⟨true,412658⟩,⟨true,411074⟩⟩,
        ⟨⟨false,46494⟩,⟨false,46727⟩⟩, ⟨⟨true,5317⟩,⟨true,5245⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1808063571714⟩,⟨false,1808656576919⟩⟩,
        ⟨⟨true,202839841479⟩,⟨true,202680018443⟩⟩,
        ⟨⟨false,22751231488⟩,⟨false,22779882420⟩⟩, ⟨⟨true,2561803772⟩,⟨true,2557353008⟩⟩,
        ⟨⟨false,287847447⟩,⟨false,288489897⟩⟩, ⟨⟨true,32531136⟩,⟨true,32442411⟩⟩,
        ⟨⟨false,3661288⟩,⟨false,3673206⟩⟩, ⟨⟨true,415308⟩,⟨true,413719⟩⟩,
        ⟨⟨false,46798⟩,⟨false,47031⟩⟩, ⟨⟨true,5353⟩,⟨true,5281⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3126465877186⟩,⟨false,3127441281782⟩⟩, [
        ⟨⟨false,3108836928297⟩,⟨false,3109821618174⟩⟩,
        ⟨⟨true,329703990600⟩,⟨true,329438816800⟩⟩,
        ⟨⟨false,35123898567⟩,⟨false,35169559135⟩⟩, ⟨⟨true,3773726010⟩,⟨true,3766937926⟩⟩,
        ⟨⟨false,406280463⟩,⟨false,407219503⟩⟩, ⟨⟨true,44180040⟩,⟨true,44055406⟩⟩,
        ⟨⟨false,4801573⟩,⟨false,4817737⟩⟩, ⟨⟨true,527927⟩,⟨true,525815⟩⟩,
        ⟨⟨false,57809⟩,⟨false,58139⟩⟩, ⟨⟨true,6469⟩,⟨true,6344⟩⟩,
        ⟨⟨false,662⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3126465877186⟩,⟨false,3127441281782⟩⟩,
        ⟨⟨true,331594666120⟩,⟨true,331329523394⟩⟩,
        ⟨⟨false,35327824853⟩,⟨false,35373587440⟩⟩, ⟨⟨true,3795862162⟩,⟨true,3789051449⟩⟩,
        ⟨⟨false,408690681⟩,⟨false,409633456⟩⟩, ⟨⟨true,44444560⟩,⟨true,44319365⟩⟩,
        ⟨⟨false,4830610⟩,⟨false,4846850⟩⟩, ⟨⟨true,531143⟩,⟨true,529024⟩⟩,
        ⟨⟨false,58170⟩,⟨false,58502⟩⟩, ⟨⟨true,6510⟩,⟨true,6385⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4079858986917⟩,⟨false,4081074802921⟩⟩, [
        ⟨⟨false,4058940219972⟩,⟨false,4060167998215⟩⟩,
        ⟨⟨true,408622856124⟩,⟨true,408288539295⟩⟩,
        ⟨⟨false,41684416050⟩,⟨false,41740022679⟩⟩, ⟨⟨true,4322145028⟩,⟨true,4314167525⟩⟩,
        ⟨⟨false,452039456⟩,⟨false,453108911⟩⟩, ⟨⟨true,48029293⟩,⟨true,47891036⟩⟩,
        ⟨⟨false,5123835⟩,⟨false,5141404⟩⟩, ⟨⟨true,555220⟩,⟨true,552939⟩⟩,
        ⟨⟨false,60076⟩,⟨false,60467⟩⟩, ⟨⟨true,6689⟩,⟨true,6513⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4079858986917⟩,⟨false,4081074802921⟩⟩,
        ⟨⟨true,410787903366⟩,⟨true,410453659964⟩⟩,
        ⟨⟨false,41911288837⟩,⟨false,41967009484⟩⟩, ⟨⟨true,4346206972⟩,⟨true,4338204504⟩⟩,
        ⟨⟨false,454611291⟩,⟨false,455684791⟩⟩, ⟨⟨true,48307458⟩,⟨true,48168605⟩⟩,
        ⟨⟨false,5154022⟩,⟨false,5171670⟩⟩, ⟨⟨true,558535⟩,⟨true,556248⟩⟩,
        ⟨⟨false,60445⟩,⟨false,60839⟩⟩, ⟨⟨true,6730⟩,⟨true,6555⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4763590915590⟩,⟨false,4764953274023⟩⟩, [
        ⟨⟨false,4741069323480⟩,⟨false,4742445356993⟩⟩,
        ⟨⟨true,455280617099⟩,⟨true,454901002375⟩⟩,
        ⟨⟨false,44881740395⟩,⟨false,44942949320⟩⟩, ⟨⟨true,4542843588⟩,⟨true,4534302798⟩⟩,
        ⟨⟨false,467250999⟩,⟨false,468372080⟩⟩, ⟨⟨true,49088657⟩,⟨true,48945884⟩⟩,
        ⟨⟨false,5197221⟩,⟨false,5215201⟩⟩, ⟨⟨true,560396⟩,⟨true,558043⟩⟩,
        ⟨⟨false,60411⟩,⟨false,60853⟩⟩, ⟨⟨true,6738⟩,⟨true,6514⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4763590915590⟩,⟨false,4764953274023⟩⟩,
        ⟨⟨true,457555990766⟩,⟨true,457176477896⟩⟩,
        ⟨⟨false,45116238855⟩,⟨false,45177566209⟩⟩, ⟨⟨true,4567435109⟩,⟨true,4558868593⟩⟩,
        ⟨⟨false,469859632⟩,⟨false,470984843⟩⟩, ⟨⟨true,49369400⟩,⟨true,49226019⟩⟩,
        ⟨⟨false,5227588⟩,⟨false,5245646⟩⟩, ⟨⟨true,563726⟩,⟨true,561363⟩⟩,
        ⟨⟨false,60781⟩,⟨false,61226⟩⟩, ⟨⟨true,6779⟩,⟨true,6556⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5249874387886⟩,⟨false,5251322593573⟩⟩, [
        ⟨⟨false,5226648934511⟩,⟨false,5228111827575⟩⟩,
        ⟨⟨true,481341182680⟩,⟨true,480931870999⟩⟩,
        ⟨⟨false,46285903817⟩,⟨false,46350121397⟩⟩, ⟨⟨true,4619289189⟩,⟨true,4610505695⟩⟩,
        ⟨⟨false,471410653⟩,⟨false,472549517⟩⟩, ⟨⟨true,49318241⟩,⟨true,49174201⟩⟩,
        ⟨⟨false,5209803⟩,⟨false,5227903⟩⟩, ⟨⟨true,561124⟩,⟨true,558717⟩⟩,
        ⟨⟨false,60426⟩,⟨false,60916⟩⟩, ⟨⟨true,6770⟩,⟨true,6498⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5249874387886⟩,⟨false,5251322593573⟩⟩,
        ⟨⟨true,483654739718⟩,⟨true,483245544595⟩⟩,
        ⟨⟨false,46522487392⟩,⟨false,46586824874⟩⟩, ⟨⟨true,4643995379⟩,⟨true,4635185950⟩⟩,
        ⟨⟨false,474025604⟩,⟨false,475168614⟩⟩, ⟨⟨true,49599336⟩,⟨true,49454690⟩⟩,
        ⟨⟨false,5240191⟩,⟨false,5258365⟩⟩, ⟨⟨true,564456⟩,⟨true,562038⟩⟩,
        ⟨⟨false,60796⟩,⟨false,61289⟩⟩, ⟨⟨true,6811⟩,⟨true,6540⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5592865568263⟩,⟨false,5594361379293⟩⟩, [
        ⟨⟨false,5569378113661⟩,⟨false,5570889147586⟩⟩,
        ⟨⟨true,494663150561⟩,⟨true,494234293183⟩⟩,
        ⟨⟨false,46808413049⟩,⟨false,46874128080⟩⟩, ⟨⟨true,4640137248⟩,⟨true,4631263846⟩⟩,
        ⟨⟨false,472244162⟩,⟨false,473387942⟩⟩, ⟨⟨true,49352312⟩,⟨true,49207988⟩⟩,
        ⟨⟨false,5211164⟩,⟨false,5229321⟩⟩, ⟨⟨true,561206⟩,⟨true,558749⟩⟩,
        ⟨⟨false,60410⟩,⟨false,60948⟩⟩, ⟨⟨true,6802⟩,⟨true,6482⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5592865568263⟩,⟨false,5594361379293⟩⟩,
        ⟨⟨true,496987110538⟩,⟨true,496558375393⟩⟩,
        ⟨⟨false,47045414566⟩,⟨false,47111249927⟩⟩, ⟨⟨true,4664860435⟩,⟨true,4655961048⟩⟩,
        ⟨⟨false,474859804⟩,⟨false,476007733⟩⟩, ⟨⟨true,49633434⟩,⟨true,49488506⟩⟩,
        ⟨⟨false,5241552⟩,⟨false,5259784⟩⟩, ⟨⟨true,564538⟩,⟨true,562070⟩⟩,
        ⟨⟨false,60780⟩,⟨false,61321⟩⟩, ⟨⟨true,6843⟩,⟨true,6524⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5832785423814⟩,⟨false,5834305490401⟩⟩, [
        ⟨⟨false,5809226700658⟩,⟨false,5810762222517⟩⟩,
        ⟨⟨true,500420577431⟩,⟨true,499978761546⟩⟩,
        ⟨⟨false,46950372336⟩,⟨false,47016731122⟩⟩, ⟨⟨true,4643769505⟩,⟨true,4634871050⟩⟩,
        ⟨⟨false,472338039⟩,⟨false,473482745⟩⟩, ⟨⟨true,49354856⟩,⟨true,49210462⟩⟩,
        ⟨⟨false,5211207⟩,⟨false,5229413⟩⟩, ⟨⟨true,561238⟩,⟨true,558733⟩⟩,
        ⟨⟨false,60394⟩,⟨false,60980⟩⟩, ⟨⟨true,6834⟩,⟨true,6466⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5832785423814⟩,⟨false,5834305490401⟩⟩,
        ⟨⟨true,502746346944⟩,⟨true,502304654567⟩⟩,
        ⟨⟨false,47187420987⟩,⟨false,47253900191⟩⟩, ⟨⟨true,4668493950⟩,⟨true,4659569504⟩⟩,
        ⟨⟨false,474953716⟩,⟨false,476102570⟩⟩, ⟨⟨true,49635979⟩,⟨true,49490980⟩⟩,
        ⟨⟨false,5241595⟩,⟨false,5259876⟩⟩, ⟨⟨true,564570⟩,⟨true,562054⟩⟩,
        ⟨⟨false,60764⟩,⟨false,61353⟩⟩, ⟨⟨true,6875⟩,⟨true,6508⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5999218340375⟩,⟨false,6000748967035⟩⟩, [
        ⟨⟨false,5975651242350⟩,⟨false,5977197378978⟩⟩,
        ⟨⟨true,501930382348⟩,⟨true,501479886046⟩⟩,
        ⟨⟨false,46966975944⟩,⟨false,47033516320⟩⟩, ⟨⟨true,4643976124⟩,⟨true,4635074321⟩⟩,
        ⟨⟨false,472340657⟩,⟨false,473485459⟩⟩, ⟨⟨true,49354919⟩,⟨true,49210477⟩⟩,
        ⟨⟨false,5211191⟩,⟨false,5229445⟩⟩, ⟨⟨true,561270⟩,⟨true,558717⟩⟩,
        ⟨⟨false,60378⟩,⟨false,61012⟩⟩, ⟨⟨true,6866⟩,⟨true,6450⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5999218340375⟩,⟨false,6000748967035⟩⟩,
        ⟨⟨true,504256254343⟩,⟨true,503805881538⟩⟩,
        ⟨⟨false,47204025921⟩,⟨false,47270686725⟩⟩, ⟨⟨true,4668700589⟩,⟨true,4659772793⟩⟩,
        ⟨⟨false,474956334⟩,⟨false,476105285⟩⟩, ⟨⟨true,49636042⟩,⟨true,49490995⟩⟩,
        ⟨⟨false,5241579⟩,⟨false,5259908⟩⟩, ⟨⟨true,564602⟩,⟨true,562038⟩⟩,
        ⟨⟨false,60748⟩,⟨false,61385⟩⟩, ⟨⟨true,6907⟩,⟨true,6492⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6113715302455⟩,⟨false,6115253152105⟩⟩, [
        ⟨⟨false,6090145095028⟩,⟨false,6091698482136⟩⟩,
        ⟨⟨true,501251833060⟩,⟨true,500795436544⟩⟩,
        ⟨⟨false,46973127438⟩,⟨false,47039747143⟩⟩, ⟨⟨true,4643913233⟩,⟨true,4635010227⟩⟩,
        ⟨⟨false,472341327⟩,⟨false,473486190⟩⟩, ⟨⟨true,49354932⟩,⟨true,49210442⟩⟩,
        ⟨⟨false,5211175⟩,⟨false,5229477⟩⟩, ⟨⟨true,561287⟩,⟨true,558686⟩⟩,
        ⟨⟨false,60362⟩,⟨false,61044⟩⟩, ⟨⟨true,6883⟩,⟨true,6419⟩⟩,
        ⟨⟨false,558⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6113715302455⟩,⟨false,6115253152105⟩⟩,
        ⟨⟨true,503577673171⟩,⟨true,503121400426⟩⟩,
        ⟨⟨false,47210177763⟩,⟨false,47276917901⟩⟩, ⟨⟨true,4668637694⟩,⟨true,4659708696⟩⟩,
        ⟨⟨false,474957004⟩,⟨false,476106017⟩⟩, ⟨⟨true,49636055⟩,⟨true,49490960⟩⟩,
        ⟨⟨false,5241563⟩,⟨false,5259940⟩⟩, ⟨⟨true,564619⟩,⟨true,562007⟩⟩,
        ⟨⟨false,60732⟩,⟨false,61417⟩⟩, ⟨⟨true,6924⟩,⟨true,6461⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6191829379199⟩,⟨false,6193375438586⟩⟩, [
        ⟨⟨false,6168241148215⟩,⟨false,6169802822677⟩⟩,
        ⟨⟨true,499612483225⟩,⟨true,499152011506⟩⟩,
        ⟨⟨false,47009010943⟩,⟨false,47075793010⟩⟩, ⟨⟨true,4643097627⟩,⟨true,4634188945⟩⟩,
        ⟨⟨false,472360475⟩,⟨false,473505546⟩⟩, ⟨⟨true,49354491⟩,⟨true,49209950⟩⟩,
        ⟨⟨false,5211165⟩,⟨false,5229515⟩⟩, ⟨⟨true,561303⟩,⟨true,558654⟩⟩,
        ⟨⟨false,60346⟩,⟨false,61076⟩⟩, ⟨⟨true,6899⟩,⟨true,6387⟩⟩,
        ⟨⟨false,542⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6191829379199⟩,⟨false,6193375438586⟩⟩,
        ⟨⟨true,501937913538⟩,⟨true,501477566630⟩⟩,
        ⟨⟨false,47246070899⟩,⟨false,47312973392⟩⟩, ⟨⟨true,4667821851⟩,⟨true,4658887183⟩⟩,
        ⟨⟨false,474976158⟩,⟨false,476125379⟩⟩, ⟨⟨true,49635614⟩,⟨true,49490468⟩⟩,
        ⟨⟨false,5241553⟩,⟨false,5259978⟩⟩, ⟨⟨true,564635⟩,⟨true,561975⟩⟩,
        ⟨⟨false,60716⟩,⟨false,61449⟩⟩, ⟨⟨true,6940⟩,⟨true,6429⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6244680521580⟩,⟨false,6246234372490⟩⟩, [
        ⟨⟨false,6221057225390⟩,⟨false,6222626781709⟩⟩,
        ⟨⟨true,497704636935⟩,⟨true,497241313187⟩⟩,
        ⟨⟨false,47078928967⟩,⟨false,47145906065⟩⟩, ⟨⟨true,4640499097⟩,⟨true,4631579783⟩⟩,
        ⟨⟨false,472458332⟩,⟨false,473603982⟩⟩, ⟨⟨true,49350783⟩,⟨true,49206166⟩⟩,
        ⟨⟨false,5211286⟩,⟨false,5229684⟩⟩, ⟨⟨true,561319⟩,⟨true,558622⟩⟩,
        ⟨⟨false,60330⟩,⟨false,61108⟩⟩, ⟨⟨true,6915⟩,⟨true,6355⟩⟩,
        ⟨⟨false,526⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6244680521580⟩,⟨false,6246234372490⟩⟩,
        ⟨⟨true,500028764033⟩,⟨true,499565566750⟩⟩,
        ⟨⟨false,47316038025⟩,⟨false,47383135530⟩⟩, ⟨⟨true,4665221448⟩,⟨true,4656276144⟩⟩,
        ⟨⟨false,475074084⟩,⟨false,476223889⟩⟩, ⟨⟨true,49631903⟩,⟨true,49486683⟩⟩,
        ⟨⟨false,5241674⟩,⟨false,5260147⟩⟩, ⟨⟨true,564651⟩,⟨true,561943⟩⟩,
        ⟨⟨false,60700⟩,⟨false,61481⟩⟩, ⟨⟨true,6956⟩,⟨true,6397⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6280143008441⟩,⟨false,6281703599292⟩⟩, [
        ⟨⟨false,6256472617143⟩,⟨false,6258048996803⟩⟩,
        ⟨⟨true,495887160086⟩,⟨true,495421817563⟩⟩,
        ⟨⟨false,47172874693⟩,⟨false,47240045470⟩⟩, ⟨⟨true,4635608007⟩,⟨true,4626674229⟩⟩,
        ⟨⟨false,472714753⟩,⟨false,473861432⟩⟩, ⟨⟨true,49337270⟩,⟨true,49192541⟩⟩,
        ⟨⟨false,5211983⟩,⟨false,5230431⟩⟩, ⟨⟨true,561304⟩,⟨true,558559⟩⟩,
        ⟨⟨false,60314⟩,⟨false,61140⟩⟩, ⟨⟨true,6931⟩,⟨true,6323⟩⟩,
        ⟨⟨false,510⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6280143008441⟩,⟨false,6281703599292⟩⟩,
        ⟨⟨true,498208835372⟩,⟨true,497743621227⟩⟩,
        ⟨⟨false,47410112307⟩,⟨false,47477403493⟩⟩, ⟨⟨true,4660323568⟩,⟨true,4651363798⟩⟩,
        ⟨⟨false,475330865⟩,⟨false,476481698⟩⟩, ⟨⟨true,49618370⟩,⟨true,49473036⟩⟩,
        ⟨⟨false,5242371⟩,⟨false,5260896⟩⟩, ⟨⟨true,564636⟩,⟨true,561880⟩⟩,
        ⟨⟨false,60684⟩,⟨false,61513⟩⟩, ⟨⟨true,6972⟩,⟨true,6365⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6303740928728⟩,⟨false,6305307017961⟩⟩, [
        ⟨⟨false,6280017988173⟩,⟨false,6281599934400⟩⟩,
        ⟨⟨true,494319511425⟩,⟨true,493852727687⟩⟩,
        ⟨⟨false,47277698598⟩,⟨false,47345044303⟩⟩, ⟨⟨true,4628568284⟩,⟨true,4619617719⟩⟩,
        ⟨⟨false,473189540⟩,⟨false,474337720⟩⟩, ⟨⟨true,49305134⟩,⟨true,49160235⟩⟩,
        ⟨⟨false,5214148⟩,⟨false,5232651⟩⟩, ⟨⟨true,561179⟩,⟨true,558384⟩⟩,
        ⟨⟨false,60300⟩,⟨false,61174⟩⟩, ⟨⟨true,6947⟩,⟨true,6291⟩⟩,
        ⟨⟨false,494⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6303740928728⟩,⟨false,6305307017961⟩⟩,
        ⟨⟨true,496637657722⟩,⟨true,496171004170⟩⟩,
        ⟨⟨false,47515174235⟩,⟨false,47582640391⟩⟩, ⟨⟨true,4653267724⟩,⟨true,4644291150⟩⟩,
        ⟨⟨false,475806749⟩,⟨false,476959082⟩⟩, ⟨⟨true,49586161⟩,⟨true,49440654⟩⟩,
        ⟨⟨false,5244539⟩,⟨false,5263123⟩⟩, ⟨⟨true,564509⟩,⟨true,561705⟩⟩,
        ⟨⟨false,60670⟩,⟨false,61547⟩⟩, ⟨⟨true,6988⟩,⟨true,6333⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6319313775261⟩,⟨false,6320884166612⟩⟩, [
        ⟨⟨false,6295538475296⟩,⟨false,6297124774876⟩⟩,
        ⟨⟨true,493048312355⟩,⟨true,492580484353⟩⟩,
        ⟨⟨false,47382113360⟩,⟨false,47449608564⟩⟩, ⟨⟨true,4619966916⟩,⟨true,4610998904⟩⟩,
        ⟨⟨false,473900130⟩,⟨false,475050184⟩⟩, ⟨⟨true,49246284⟩,⟨true,49101149⟩⟩,
        ⟨⟨false,5219014⟩,⟨false,5237585⟩⟩, ⟨⟨true,560794⟩,⟨true,557949⟩⟩,
        ⟨⟨false,60310⟩,⟨false,61232⟩⟩, ⟨⟨true,6963⟩,⟨true,6259⟩⟩,
        ⟨⟨false,478⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6319313775261⟩,⟨false,6320884166612⟩⟩,
        ⟨⟨true,495362145385⟩,⟨true,494894449257⟩⟩,
        ⟨⟨false,47619945332⟩,⟨false,47687561070⟩⟩, ⟨⟨true,4644636831⟩,⟨true,4635642795⟩⟩,
        ⟨⟨false,476519792⟩,⟨false,477674002⟩⟩, ⟨⟨true,49527107⟩,⟨true,49381365⟩⟩,
        ⟨⟨false,5249425⟩,⟨false,5268075⟩⟩, ⟨⟨true,564123⟩,⟨true,561269⟩⟩,
        ⟨⟨false,60680⟩,⟨false,61606⟩⟩, ⟨⟨true,7004⟩,⟨true,6301⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6329505601461⟩,⟨false,6331079252386⟩⟩, [
        ⟨⟨false,6305682031388⟩,⟨false,6307271626475⟩⟩,
        ⟨⟨true,492061428162⟩,⟨true,491592830011⟩⟩,
        ⟨⟨false,47478325398⟩,⟨false,47545943794⟩⟩, ⟨⟨true,4610567787⟩,⟨true,4601582930⟩⟩,
        ⟨⟨false,474820244⟩,⟨false,475972417⟩⟩, ⟨⟨true,49156047⟩,⟨true,49010617⟩⟩,
        ⟨⟨false,5227862⟩,⟨false,5246509⟩⟩, ⟨⟨true,559944⟩,⟨true,557048⟩⟩,
        ⟨⟨false,60372⟩,⟨false,61342⟩⟩, ⟨⟨true,6979⟩,⟨true,6227⟩⟩,
        ⟨⟨false,462⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6329505601461⟩,⟨false,6331079252386⟩⟩,
        ⟨⟨true,494370545491⟩,⟨true,493902080435⟩⟩,
        ⟨⟨false,47716619002⟩,⟨false,47784358066⟩⟩, ⟨⟨true,4635192416⟩,⟨true,4626181502⟩⟩,
        ⟨⟨false,477444357⟩,⟨false,478600694⟩⟩, ⟨⟨true,49436433⟩,⟨true,49290393⟩⟩,
        ⟨⟨false,5258315⟩,⟨false,5277042⟩⟩, ⟨⟨true,563269⟩,⟨true,560366⟩⟩,
        ⟨⟨false,60742⟩,⟨false,61717⟩⟩, ⟨⟨true,7020⟩,⟨true,6269⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6336120538953⟩,⟨false,6337696595722⟩⟩, [
        ⟨⟨false,6312254960920⟩,⟨false,6313846985397⟩⟩,
        ⟨⟨true,491320388901⟩,⟨true,490851225279⟩⟩,
        ⟨⟨false,47561999597⟩,⟨false,47629716761⟩⟩, ⟨⟨true,4601105213⟩,⟨true,4592104936⟩⟩,
        ⟨⟨false,475892000⟩,⟨false,477046426⟩⟩, ⟨⟨true,49034485⟩,⟨true,48888708⟩⟩,
        ⟨⟨false,5241651⟩,⟨false,5260388⟩⟩, ⟨⟨true,558396⟩,⟨true,555446⟩⟩,
        ⟨⟨false,60526⟩,⟨false,61546⟩⟩, ⟨⟨true,6983⟩,⟨true,6182⟩⟩,
        ⟨⟨false,446⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6336120538953⟩,⟨false,6337696595722⟩⟩,
        ⟨⟨true,493624755500⟩,⟨true,493155725655⟩⟩,
        ⟨⟨false,47800831288⟩,⟨false,47868669297⟩⟩, ⟨⟨true,4625668800⟩,⟨true,4616642424⟩⟩,
        ⟨⟨false,478523048⟩,⟨false,479681644⟩⟩, ⟨⟨true,49314083⟩,⟨true,49167694⟩⟩,
        ⟨⟨false,5272196⟩,⟨false,5291009⟩⟩, ⟨⟨true,561712⟩,⟨true,558755⟩⟩,
        ⟨⟨false,60898⟩,⟨false,61921⟩⟩, ⟨⟨true,7023⟩,⟨true,6224⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5361093155311⟩,⟨false,5367550913207⟩⟩, [
        ⟨⟨false,5328333389241⟩,⟨false,5334795576566⟩⟩,
        ⟨⟨true,590286399287⟩,⟨true,589126119663⟩⟩,
        ⟨⟨false,65224385732⟩,⟨false,65402891567⟩⟩, ⟨⟨true,7256287931⟩,⟨true,7230872613⟩⟩,
        ⟨⟨false,802682377⟩,⟨false,806136916⟩⟩, ⟨⟨true,89675228⟩,⟨true,89219853⟩⟩,
        ⟨⟨false,9929677⟩,⟨false,9988445⟩⟩, ⟨⟨true,1113989⟩,⟨true,1106499⟩⟩,
        ⟨⟨false,123441⟩,⟨false,124411⟩⟩, ⟨⟨true,13929⟩,⟨true,13769⟩⟩,
        ⟨⟨false,1517⟩,⟨false,1583⟩⟩, ⟨⟨true,203⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5361093155311⟩,⟨false,5367550913207⟩⟩,
        ⟨⟨true,593920552946⟩,⟨true,592757944788⟩⟩,
        ⟨⟨false,65627549402⟩,⟨false,65806630986⟩⟩, ⟨⟨true,7301200534⟩,⟨true,7275685477⟩⟩,
        ⟨⟨false,807669851⟩,⟨false,811139522⟩⟩, ⟨⟨true,90233148⟩,⟨true,89775639⟩⟩,
        ⟨⟨false,9991693⟩,⟨false,10050746⟩⟩, ⟨⟨true,1120956⟩,⟨true,1113424⟩⟩,
        ⟨⟨false,124214⟩,⟨false,125190⟩⟩, ⟨⟨true,14017⟩,⟨true,13856⟩⟩,
        ⟨⟨false,1526⟩,⟨false,1592⟩⟩, ⟨⟨true,203⟩,⟨true,147⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8749385877088⟩,⟨false,8759422122809⟩⟩, [
        ⟨⟨false,8700884575620⟩,⟨false,8710931351476⟩⟩,
        ⟨⟨true,915823541926⟩,⟨true,914050124675⟩⟩,
        ⟨⟨false,96584951449⟩,⟨false,96848913284⟩⟩, ⟨⟨true,10299315101⟩,⟨true,10263054158⟩⟩,
        ⟨⟨false,1096369312⟩,⟨false,1101128679⟩⟩, ⟨⟨true,118321339⟩,⟨true,117714252⟩⟩,
        ⟨⟨false,12698942⟩,⟨false,12774958⟩⟩, ⟨⟨true,1385508⟩,⟨true,1376063⟩⟩,
        ⟨⟨false,149710⟩,⟨false,150926⟩⟩, ⟨⟨true,16543⟩,⟨true,16310⟩⟩,
        ⟨⟨false,1743⟩,⟨false,1861⟩⟩, ⟨⟨true,253⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8749385877088⟩,⟨false,8759422122809⟩⟩,
        ⟨⟨true,920980424806⟩,⟨true,919203974602⟩⟩,
        ⟨⟨false,97135534489⟩,⟨false,97400267673⟩⟩, ⟨⟨true,10358562433⟩,⟨true,10322170219⟩⟩,
        ⟨⟨false,1102746878⟩,⟨false,1107525682⟩⟩, ⟨⟨true,119015128⟩,⟨true,118405361⟩⟩,
        ⟨⟨false,12774145⟩,⟨false,12850525⟩⟩, ⟨⟨true,1393772⟩,⟨true,1384276⟩⟩,
        ⟨⟨false,150608⟩,⟨false,151832⟩⟩, ⟨⟨true,16646⟩,⟨true,16411⟩⟩,
        ⟨⟨false,1753⟩,⟨false,1872⟩⟩, ⟨⟨true,253⟩,⟨true,145⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10872325550375⟩,⟨false,10884288953062⟩⟩, [
        ⟨⟨false,10816661904212⟩,⟨false,10828640700031⟩⟩,
        ⟨⟨true,1089717622541⟩,⟨true,1087626461857⟩⟩,
        ⟨⟨false,110860637681⟩,⟨false,111164093478⟩⟩,
        ⟨⟨true,11480683293⟩,⟨true,11440042488⟩⟩, ⟨⟨false,1193643130⟩,⟨false,1198859220⟩⟩,
        ⟨⟨true,126425540⟩,⟨true,125772587⟩⟩, ⟨⟨false,13368036⟩,⟨false,13448569⟩⟩,
        ⟨⟨true,1441639⟩,⟨true,1431731⟩⟩, ⟨⟨false,154332⟩,⟨false,155635⟩⟩,
        ⟨⟨true,16960⟩,⟨true,16674⟩⟩, ⟨⟨false,1750⟩,⟨false,1918⟩⟩, ⟨⟨true,285⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10872325550375⟩,⟨false,10884288953062⟩⟩,
        ⟨⟨true,1095465186209⟩,⟨true,1093370830186⟩⟩,
        ⟨⟨false,111460025286⟩,⟨false,111764313303⟩⟩,
        ⟨⟨true,11543982767⟩,⟨true,11503201641⟩⟩, ⟨⟨false,1200356411⟩,⟨false,1205593029⟩⟩,
        ⟨⟨true,127147389⟩,⟨true,126491631⟩⟩, ⟨⟨false,13445569⟩,⟨false,13526478⟩⟩,
        ⟨⟨true,1450097⟩,⟨true,1440137⟩⟩, ⟨⟨false,155244⟩,⟨false,156555⟩⟩,
        ⟨⟨true,17063⟩,⟨true,16776⟩⟩, ⟨⟨false,1761⟩,⟨false,1929⟩⟩, ⟨⟨true,285⟩,⟨true,129⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12190957345652⟩,⟨false,12203922240815⟩⟩, [
        ⟨⟨false,12132262477987⟩,⟨false,12145245917275⟩⟩,
        ⟨⟨true,1178881205310⟩,⟨true,1176628096432⟩⟩,
        ⟨⟨false,116904099333⟩,⟨false,117225092635⟩⟩,
        ⟨⟨true,11894198214⟩,⟨true,11851905480⟩⟩, ⟨⟨false,1221811282⟩,⟨false,1227172376⟩⟩,
        ⟨⟨true,128370870⟩,⟨true,127705685⟩⟩, ⟨⟨false,13501130⟩,⟨false,13582690⟩⟩,
        ⟨⟨true,1450935⟩,⟨true,1440906⟩⟩, ⟨⟨false,154947⟩,⟨false,156302⟩⟩,
        ⟨⟨true,17029⟩,⟨true,16693⟩⟩, ⟨⟨false,1734⟩,⟨false,1950⟩⟩, ⟨⟨true,317⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12190957345652⟩,⟨false,12203922240815⟩⟩,
        ⟨⟨true,1184835362991⟩,⟨true,1182579044214⟩⟩,
        ⟨⟨false,117517615419⟩,⟨false,117839457989⟩⟩,
        ⟨⟨true,11958469593⟩,⟨true,11916034246⟩⟩, ⟨⟨false,1228591328⟩,⟨false,1233973187⟩⟩,
        ⟨⟨true,129097353⟩,⟨true,128429343⟩⟩, ⟨⟨false,13578980⟩,⟨false,13660920⟩⟩,
        ⟨⟨true,1459414⟩,⟨true,1449335⟩⟩, ⟨⟨false,155859⟩,⟨false,157224⟩⟩,
        ⟨⟨true,17132⟩,⟨true,16795⟩⟩, ⟨⟨false,1745⟩,⟨false,1961⟩⟩, ⟨⟨true,317⟩,⟨true,113⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13002924744825⟩,⟨false,13016385980285⟩⟩, [
        ⟨⟨false,12943072808398⟩,⟨false,12956554337270⟩⟩,
        ⟨⟨true,1222081259768⟩,⟨true,1219746849673⟩⟩,
        ⟨⟨false,119211115514⟩,⟨false,119539484158⟩⟩,
        ⟨⟨true,12018925289⟩,⟨true,11976067721⟩⟩, ⟨⟨false,1228531527⟩,⟨false,1233932584⟩⟩,
        ⟨⟨true,128739290⟩,⟨true,128071373⟩⟩, ⟨⟨false,13521119⟩,⟨false,13602889⟩⟩,
        ⟨⟨true,1452067⟩,⟨true,1441982⟩⟩, ⟨⟨false,154984⟩,⟨false,156387⟩⟩,
        ⟨⟨true,17061⟩,⟨true,16677⟩⟩, ⟨⟨false,1718⟩,⟨false,1982⟩⟩, ⟨⟨true,349⟩,⟨true,92⟩⟩], [
        ⟨⟨false,13002924744825⟩,⟨false,13016385980285⟩⟩,
        ⟨⟨true,1228097680784⟩,⟨true,1225760070342⟩⟩,
        ⟨⟨false,119828002117⟩,⟨false,120157224223⟩⟩,
        ⟨⟨true,12083380577⟩,⟨true,12040379911⟩⟩, ⟨⟨false,1235321604⟩,⟨false,1240743471⟩⟩,
        ⟨⟨true,129466330⟩,⟨true,128795584⟩⟩, ⟨⟨false,13598999⟩,⟨false,13681148⟩⟩,
        ⟨⟨true,1460547⟩,⟨true,1450412⟩⟩, ⟨⟨false,155896⟩,⟨false,157309⟩⟩,
        ⟨⟨true,17164⟩,⟨true,16779⟩⟩, ⟨⟨false,1729⟩,⟨false,1993⟩⟩, ⟨⟨true,349⟩,⟨true,97⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13498583519946⟩,⟨false,13512274314797⟩⟩, [
        ⟨⟨false,13438356518625⟩,⟨false,13452068436595⟩⟩,
        ⟨⟨true,1241252532252⟩,⟨true,1238877658329⟩⟩,
        ⟨⟨false,119958687520⟩,⟨false,120289921336⟩⟩,
        ⟨⟨true,12048626911⟩,⟨true,12005603378⟩⟩, ⟨⟨false,1229710499⟩,⟨false,1235120392⟩⟩,
        ⟨⟨true,128787265⟩,⟨true,128118870⟩⟩, ⟨⟨false,13523031⟩,⟨false,13604865⟩⟩,
        ⟨⟨true,1452171⟩,⟨true,1442036⟩⟩, ⟨⟨false,154968⟩,⟨false,156419⟩⟩,
        ⟨⟨true,17093⟩,⟨true,16661⟩⟩, ⟨⟨false,1702⟩,⟨false,2014⟩⟩, ⟨⟨true,381⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13498583519946⟩,⟨false,13512274314797⟩⟩,
        ⟨⟨true,1247283765549⟩,⟨true,1244905697211⟩⟩,
        ⟨⟨false,120576165624⟩,⟨false,120908253772⟩⟩,
        ⟨⟨true,12113106120⟩,⟨true,12069939406⟩⟩, ⟨⟨false,1236501544⟩,⟨false,1241932258⟩⟩,
        ⟨⟨true,129514345⟩,⟨true,128843119⟩⟩, ⟨⟨false,13600911⟩,⟨false,13683125⟩⟩,
        ⟨⟨true,1460652⟩,⟨true,1450466⟩⟩, ⟨⟨false,155880⟩,⟨false,157341⟩⟩,
        ⟨⟨true,17196⟩,⟨true,16763⟩⟩, ⟨⟨false,1713⟩,⟨false,2025⟩⟩, ⟨⟨true,381⟩,⟨true,81⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13798538559364⟩,⟨false,13812323861119⟩⟩, [
        ⟨⟨false,13738222218955⟩,⟨false,13752028956387⟩⟩,
        ⟨⟨true,1248466432238⟩,⟨true,1246071344943⟩⟩,
        ⟨⟨false,120136541152⟩,⟨false,120468740120⟩⟩,
        ⟨⟨true,12053179757⟩,⟨true,12010119306⟩⟩, ⟨⟨false,1229827813⟩,⟨false,1235239040⟩⟩,
        ⟨⟨true,128790436⟩,⟨true,128121960⟩⟩, ⟨⟨false,13523091⟩,⟨false,13604974⟩⟩,
        ⟨⟨true,1452203⟩,⟨true,1442020⟩⟩, ⟨⟨false,154952⟩,⟨false,156451⟩⟩,
        ⟨⟨true,17125⟩,⟨true,16645⟩⟩, ⟨⟨false,1686⟩,⟨false,2046⟩⟩, ⟨⟨true,413⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13798538559364⟩,⟨false,13812323861119⟩⟩,
        ⟨⟨true,1254499932403⟩,⟨true,1252101652104⟩⟩,
        ⟨⟨false,120754078190⟩,⟨false,121087131620⟩⟩,
        ⟨⟨true,12117660536⟩,⟨true,12074456897⟩⟩, ⟨⟨false,1236618902⟩,⟨false,1242050946⟩⟩,
        ⟨⟨true,129517518⟩,⟨true,128846211⟩⟩, ⟨⟨false,13600971⟩,⟨false,13683234⟩⟩,
        ⟨⟨true,1460684⟩,⟨true,1450450⟩⟩, ⟨⟨false,155864⟩,⟨false,157373⟩⟩,
        ⟨⟨true,17228⟩,⟨true,16747⟩⟩, ⟨⟨false,1697⟩,⟨false,2057⟩⟩, ⟨⟨true,413⟩,⟨true,65⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13978491389633⟩,⟨false,13992306756439⟩⟩, [
        ⟨⟨false,13918165627395⟩,⟨false,13932002493668⟩⟩,
        ⟨⟨true,1250145098817⟩,⟨true,1247739677437⟩⟩,
        ⟨⟨false,120155210920⟩,⟨false,120487628646⟩⟩,
        ⟨⟨true,12053413776⟩,⟨true,12010349274⟩⟩, ⟨⟨false,1229830787⟩,⟨false,1235242124⟩⟩,
        ⟨⟨true,128790505⟩,⟨true,128121979⟩⟩, ⟨⟨false,13523075⟩,⟨false,13605006⟩⟩,
        ⟨⟨true,1452235⟩,⟨true,1442004⟩⟩, ⟨⟨false,154936⟩,⟨false,156483⟩⟩,
        ⟨⟨true,17157⟩,⟨true,16629⟩⟩, ⟨⟨false,1670⟩,⟨false,2078⟩⟩, ⟨⟨true,445⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13978491389633⟩,⟨false,13992306756439⟩⟩,
        ⟨⟨true,1256178714992⟩,⟨true,1253770100591⟩⟩,
        ⟨⟨false,120772749463⟩,⟨false,121106021665⟩⟩,
        ⟨⟨true,12117894575⟩,⟨true,12074686886⟩⟩, ⟨⟨false,1236621876⟩,⟨false,1242054031⟩⟩,
        ⟨⟨true,129517587⟩,⟨true,128846230⟩⟩, ⟨⟨false,13600955⟩,⟨false,13683266⟩⟩,
        ⟨⟨true,1460716⟩,⟨true,1450434⟩⟩, ⟨⟨false,155848⟩,⟨false,157405⟩⟩,
        ⟨⟨true,17260⟩,⟨true,16731⟩⟩, ⟨⟨false,1681⟩,⟨false,2089⟩⟩, ⟨⟨true,445⟩,⟨true,49⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14085510234887⟩,⟨false,14099342482743⟩⟩, [
        ⟨⟨false,14025181872694⟩,⟨false,14039035646187⟩⟩,
        ⟨⟨true,1249559174705⟩,⟨true,1247147807534⟩⟩,
        ⟨⟨false,120160348016⟩,⟨false,120492838806⟩⟩,
        ⟨⟨true,12053363044⟩,⟨true,12010297488⟩⟩, ⟨⟨false,1229831306⟩,⟨false,1235242702⟩⟩,
        ⟨⟨true,128790520⟩,⟨true,128121944⟩⟩, ⟨⟨false,13523059⟩,⟨false,13605038⟩⟩,
        ⟨⟨true,1452252⟩,⟨true,1441973⟩⟩, ⟨⟨false,154920⟩,⟨false,156515⟩⟩,
        ⟨⟨true,17174⟩,⟨true,16598⟩⟩, ⟨⟨false,1654⟩,⟨false,2110⟩⟩, ⟨⟨true,462⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14085510234887⟩,⟨false,14099342482743⟩⟩,
        ⟨⟨true,1255592765133⟩,⟨true,1253178205178⟩⟩,
        ⟨⟨false,120777886831⟩,⟨false,121111232098⟩⟩,
        ⟨⟨true,12117843841⟩,⟨true,12074635098⟩⟩, ⟨⟨false,1236622395⟩,⟨false,1242054609⟩⟩,
        ⟨⟨true,129517602⟩,⟨true,128846195⟩⟩, ⟨⟨false,13600939⟩,⟨false,13683298⟩⟩,
        ⟨⟨true,1460733⟩,⟨true,1450403⟩⟩, ⟨⟨false,155832⟩,⟨false,157437⟩⟩,
        ⟨⟨true,17277⟩,⟨true,16700⟩⟩, ⟨⟨false,1665⟩,⟨false,2121⟩⟩, ⟨⟨true,462⟩,⟨true,18⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14148599376501⟩,⟨false,14162451560225⟩⟩, [
        ⟨⟨false,14088257294860⟩,⟨false,14102131072374⟩⟩,
        ⟨⟨true,1248275134243⟩,⟨true,1245859816033⟩⟩,
        ⟨⟨false,120187640327⟩,⟨false,120520281090⟩⟩,
        ⟨⟨true,12052759750⟩,⟨true,12009689264⟩⟩, ⟨⟨false,1229845091⟩,⟨false,1235256673⟩⟩,
        ⟨⟨true,128790220⟩,⟨true,128121591⟩⟩, ⟨⟨false,13523046⟩,⟨false,13605073⟩⟩,
        ⟨⟨true,1452268⟩,⟨true,1441941⟩⟩, ⟨⟨false,154904⟩,⟨false,156547⟩⟩,
        ⟨⟨true,17190⟩,⟨true,16566⟩⟩, ⟨⟨false,1638⟩,⟨false,2142⟩⟩, ⟨⟨true,478⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14148599376501⟩,⟨false,14162451560225⟩⟩,
        ⟨⟨true,1254308421360⟩,⟨true,1251889911156⟩⟩,
        ⟨⟨false,120805186085⟩,⟨false,121138681316⟩⟩,
        ⟨⟨true,12117240384⟩,⟨true,12074026711⟩⟩, ⟨⟨false,1236636184⟩,⟨false,1242068585⟩⟩,
        ⟨⟨true,129517302⟩,⟨true,128845842⟩⟩, ⟨⟨false,13600926⟩,⟨false,13683333⟩⟩,
        ⟨⟨true,1460749⟩,⟨true,1450371⟩⟩, ⟨⟨false,155816⟩,⟨false,157469⟩⟩,
        ⟨⟨true,17293⟩,⟨true,16668⟩⟩, ⟨⟨false,1649⟩,⟨false,2153⟩⟩, ⟨⟨true,478⟩,⟨false,14⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14185469718165⟩,⟨false,14199339554503⟩⟩, [
        ⟨⟨false,14125104228029⟩,⟨false,14138995727439⟩⟩,
        ⟨⟨true,1246973701373⟩,⟨true,1244555640900⟩⟩,
        ⟨⟨false,120234284499⟩,⟨false,120567101019⟩⟩,
        ⟨⟨true,12051063751⟩,⟨true,12007984220⟩⟩, ⟨⟨false,1229907593⟩,⟨false,1235319649⟩⟩,
        ⟨⟨true,128787909⟩,⟨true,128119210⟩⟩, ⟨⟨false,13523112⟩,⟨false,13605187⟩⟩,
        ⟨⟨true,1452284⟩,⟨true,1441909⟩⟩, ⟨⟨false,154888⟩,⟨false,156579⟩⟩,
        ⟨⟨true,17206⟩,⟨true,16534⟩⟩, ⟨⟨false,1622⟩,⟨false,2174⟩⟩, ⟨⟨true,494⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14185469718165⟩,⟨false,14199339554503⟩⟩,
        ⟨⟨true,1253006137419⟩,⟨true,1250584885992⟩⟩,
        ⟨⟨false,120851861630⟩,⟨false,121185532634⟩⟩,
        ⟨⟨true,12115543213⟩,⟨true,12072320491⟩⟩, ⟨⟨false,1236698733⟩,⟨false,1242131609⟩⟩,
        ⟨⟨true,129514989⟩,⟨true,128843461⟩⟩, ⟨⟨false,13600992⟩,⟨false,13683447⟩⟩,
        ⟨⟨true,1460765⟩,⟨true,1450339⟩⟩, ⟨⟨false,155800⟩,⟨false,157501⟩⟩,
        ⟨⟨true,17309⟩,⟨true,16636⟩⟩, ⟨⟨false,1633⟩,⟨false,2185⟩⟩, ⟨⟨true,494⟩,⟨false,46⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14206831028526⟩,⟨false,14220714666031⟩⟩, [
        ⟨⟨false,14146438198789⟩,⟨false,14160343553114⟩⟩,
        ⟨⟨true,1245899264315⟩,⟨true,1243479258433⟩⟩,
        ⟨⟨false,120288789723⟩,⟨false,120621774875⟩⟩,
        ⟨⟨true,12048278499⟩,⟨true,12005186930⟩⟩, ⟨⟨false,1230050928⟩,⟨false,1235463813⟩⟩,
        ⟨⟨true,128780504⟩,⟨true,128111705⟩⟩, ⟨⟨false,13523478⟩,⟨false,13605602⟩⟩,
        ⟨⟨true,1452288⟩,⟨true,1441865⟩⟩, ⟨⟨false,154872⟩,⟨false,156611⟩⟩,
        ⟨⟨true,17222⟩,⟨true,16502⟩⟩, ⟨⟨false,1606⟩,⟨false,2206⟩⟩, ⟨⟨true,510⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14206831028526⟩,⟨false,14220714666031⟩⟩,
        ⟨⟨true,1251930303343⟩,⟨true,1249507107415⟩⟩,
        ⟨⟨false,120906438756⟩,⟨false,121240278435⟩⟩,
        ⟨⟨true,12112754236⟩,⟨true,12069519468⟩⟩, ⟨⟨false,1236842263⟩,⟨false,1242275969⟩⟩,
        ⟨⟨true,129507572⟩,⟨true,128835948⟩⟩, ⟨⟨false,13601358⟩,⟨false,13683862⟩⟩,
        ⟨⟨true,1460769⟩,⟨true,1450295⟩⟩, ⟨⟨false,155784⟩,⟨false,157533⟩⟩,
        ⟨⟨true,17325⟩,⟨true,16604⟩⟩, ⟨⟨false,1617⟩,⟨false,2217⟩⟩, ⟨⟨true,510⟩,⟨false,78⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14219099961701⟩,⟨false,14232993634189⟩⟩, [
        ⟨⟨false,14158680686150⟩,⟨false,14172596110595⟩⟩,
        ⟨⟨true,1245097578638⟩,⟨true,1242676164218⟩⟩,
        ⟨⟨false,120341514732⟩,⟨false,120674647018⟩⟩,
        ⟨⟨true,12044795699⟩,⟨true,12001690809⟩⟩, ⟨⟨false,1230281979⟩,⟨false,1235696010⟩⟩,
        ⟨⟨true,128765132⟩,⟨true,128096195⟩⟩, ⟨⟨false,13524484⟩,⟨false,13606665⟩⟩,
        ⟨⟨true,1452243⟩,⟨true,1441772⟩⟩, ⟨⟨false,154856⟩,⟨false,156643⟩⟩,
        ⟨⟨true,17238⟩,⟨true,16470⟩⟩, ⟨⟨false,1590⟩,⟨false,2238⟩⟩, ⟨⟨true,526⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14219099961701⟩,⟨false,14232993634189⟩⟩,
        ⟨⟨true,1251126870716⟩,⟨true,1248702266831⟩⟩,
        ⟨⟨false,120959279662⟩,⟨false,121293266562⟩⟩,
        ⟨⟨true,12109263712⟩,⟨true,12066015615⟩⟩, ⟨⟨false,1237073832⟩,⟨false,1242508683⟩⟩,
        ⟨⟨true,129492165⟩,⟨true,128820404⟩⟩, ⟨⟨false,13602367⟩,⟨false,13684928⟩⟩,
        ⟨⟨true,1460724⟩,⟨true,1450202⟩⟩, ⟨⟨false,155768⟩,⟨false,157565⟩⟩,
        ⟨⟨true,17341⟩,⟨true,16572⟩⟩, ⟨⟨false,1601⟩,⟨false,2249⟩⟩, ⟨⟨true,526⟩,⟨false,110⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14226085725442⟩,⟨false,14239986343774⟩⟩, [
        ⟨⟨false,14165643643186⟩,⟨false,14179566032961⟩⟩,
        ⟨⟨true,1244535786365⟩,⟨true,1242113357236⟩⟩,
        ⟨⟨false,120386972890⟩,⟨false,120720226154⟩⟩,
        ⟨⟨true,12041106734⟩,⟨true,11997988692⟩⟩, ⟨⟨false,1230582205⟩,⟨false,1235997597⟩⟩,
        ⟨⟨true,128740648⟩,⟨true,128071535⟩⟩, ⟨⟨false,13526465⟩,⟨false,13608707⟩⟩,
        ⟨⟨true,1452103⟩,⟨true,1441581⟩⟩, ⟨⟨false,154845⟩,⟨false,156680⟩⟩,
        ⟨⟨true,17254⟩,⟨true,16438⟩⟩, ⟨⟨false,1574⟩,⟨false,2270⟩⟩, ⟨⟨true,542⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14226085725442⟩,⟨false,14239986343774⟩⟩,
        ⟨⟨true,1250563227599⟩,⟨true,1248137609005⟩⟩,
        ⟨⟨false,121004888455⟩,⟨false,121338996471⟩⟩,
        ⟨⟨true,12105562450⟩,⟨true,12062301178⟩⟩, ⟨⟨false,1237375064⟩,⟨false,1242811278⟩⟩,
        ⟨⟨true,129467597⟩,⟨true,128795662⟩⟩, ⟨⟨false,13604357⟩,⟨false,13686977⟩⟩,
        ⟨⟨true,1460584⟩,⟨true,1450009⟩⟩, ⟨⟨false,155757⟩,⟨false,157602⟩⟩,
        ⟨⟨true,17357⟩,⟨true,16540⟩⟩, ⟨⟨false,1585⟩,⟨false,2281⟩⟩, ⟨⟨true,542⟩,⟨false,142⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14230028928723⟩,⟨false,14243934181058⟩⟩, [
        ⟨⟨false,14169568667198⟩,⟨false,14183495699561⟩⟩,
        ⟨⟨true,1244159142159⟩,⟨true,1241735996159⟩⟩,
        ⟨⟨false,120423190475⟩,⟨false,120756539433⟩⟩,
        ⟨⟨true,12037616948⟩,⟨true,11994486870⟩⟩, ⟨⟨false,1230919159⟩,⟨false,1236336006⟩⟩,
        ⟨⟨true,128708065⟩,⟨true,128038745⟩⟩, ⟨⟨false,13529603⟩,⟨false,13611911⟩⟩,
        ⟨⟨true,1451819⟩,⟨true,1441248⟩⟩, ⟨⟨false,154851⟩,⟨false,156734⟩⟩,
        ⟨⟨true,17270⟩,⟨true,16406⟩⟩, ⟨⟨false,1558⟩,⟨false,2302⟩⟩, ⟨⟨true,558⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14230028928723⟩,⟨false,14243934181058⟩⟩,
        ⟨⟨true,1250184831644⟩,⟨true,1247758495689⟩⟩,
        ⟨⟨false,121041275189⟩,⟨false,121375479072⟩⟩,
        ⟨⟨true,12102056297⟩,⟨true,12058782959⟩⟩, ⟨⟨false,1237713604⟩,⟨false,1243151279⟩⟩,
        ⟨⟨true,129434861⟩,⟨true,128762715⟩⟩, ⟨⟨false,13607507⟩,⟨false,13690197⟩⟩,
        ⟨⟨true,1460299⟩,⟨true,1449675⟩⟩, ⟨⟨false,155763⟩,⟨false,157656⟩⟩,
        ⟨⟨true,17373⟩,⟨true,16508⟩⟩, ⟨⟨false,1569⟩,⟨false,2313⟩⟩, ⟨⟨true,558⟩,⟨false,174⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14232235472854⟩,⟨false,14246143727478⟩⟩, [
        ⟨⟨false,14171761542632⟩,⟨false,14185691579211⟩⟩,
        ⟨⟨true,1243915045966⟩,⟨true,1241491404574⟩⟩,
        ⟨⟨false,120450403884⟩,⟨false,120783826385⟩⟩,
        ⟨⟨true,12034578333⟩,⟨true,11991437866⟩⟩, ⟨⟨false,1231258963⟩,⟨false,1236677248⟩⟩,
        ⟨⟨true,128670025⟩,⟨true,128000475⟩⟩, ⟨⟨false,13533850⟩,⟨false,13616228⟩⟩,
        ⟨⟨true,1451363⟩,⟨true,1440742⟩⟩, ⟨⟨false,154880⟩,⟨false,156812⟩⟩,
        ⟨⟨true,17286⟩,⟨true,16374⟩⟩, ⟨⟨false,1542⟩,⟨false,2334⟩⟩, ⟨⟨true,574⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14232235472854⟩,⟨false,14246143727478⟩⟩,
        ⟨⟨true,1249939209179⟩,⟨true,1247512377009⟩⟩,
        ⟨⟨false,121068659293⟩,⟨false,121402936925⟩⟩,
        ⟨⟨true,12098998562⟩,⟨true,12055714800⟩⟩, ⟨⟨false,1238055552⟩,⟨false,1243494673⟩⟩,
        ⟨⟨true,129396580⟩,⟨true,128724201⟩⟩, ⟨⟨false,13611781⟩,⟨false,13694541⟩⟩,
        ⟨⟨true,1459841⟩,⟨true,1449165⟩⟩, ⟨⟨false,155793⟩,⟨false,157735⟩⟩,
        ⟨⟨true,17389⟩,⟨true,16476⟩⟩, ⟨⟨false,1553⟩,⟨false,2345⟩⟩, ⟨⟨true,574⟩,⟨false,206⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,9817068105⟩,⟨false,0⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,9817068105⟩,⟨false,0⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z55B1
