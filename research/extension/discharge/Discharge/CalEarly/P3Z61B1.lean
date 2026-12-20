import Discharge.CalEarly.P3Z61D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z61B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z61D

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

private def midA : Iv := ⟨⟨false,22585019332758⟩,⟨false,22587056586999⟩⟩
private def halfA : Iv := ⟨⟨false,4011996614155⟩,⟨false,4012059716260⟩⟩
private def midB : Iv := ⟨⟨false,30684535587664⟩,⟨false,30685585765838⟩⟩
private def halfB : Iv := ⟨⟨false,4086469462578⟩,⟨false,4087519640752⟩⟩
private def midDiff : Iv := ⟨⟨true,8099516254910⟩,⟨true,8098529178837⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138123600305⟩,⟨true,4138070316430⟩⟩,
    ⟨⟨false,132002734162⟩,⟨false,132003654139⟩⟩, ⟨⟨false,1175296668⟩,⟨false,1175387451⟩⟩,
    ⟨⟨true,13618661⟩,⟨true,13618540⟩⟩, ⟨⟨true,1043565⟩,⟨true,1043473⟩⟩,
    ⟨⟨false,10930⟩,⟨false,10934⟩⟩, ⟨⟨false,1353⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138070691287⟩,⟨false,4138123261336⟩⟩,
    ⟨⟨false,129838828914⟩,⟨false,129874814993⟩⟩, ⟨⟨false,1419140771⟩,⟨false,1419807109⟩⟩,
    ⟨⟨true,11750231⟩,⟨true,11737944⟩⟩, ⟨⟨true,1239244⟩,⟨true,1238005⟩⟩,
    ⟨⟨false,4744⟩,⟨false,4765⟩⟩, ⟨⟨false,1847⟩,⟨false,1855⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1814393856622⟩,⟨false,1814989420172⟩⟩, [
        ⟨⟨false,1803002663085⟩,⟨false,1803603755651⟩⟩,
        ⟨⟨true,202286960306⟩,⟨true,202125210593⟩⟩,
        ⟨⟨false,22690357959⟩,⟨false,22719340091⟩⟩, ⟨⟨true,2555169496⟩,⟨true,2550668531⟩⟩,
        ⟨⟨false,287112868⟩,⟨false,287762436⟩⟩, ⟨⟨true,32451320⟩,⟨true,32361630⟩⟩,
        ⟨⟨false,3652399⟩,⟨false,3664446⟩⟩, ⟨⟨true,414348⟩,⟨true,412740⟩⟩,
        ⟨⟨false,46690⟩,⟨false,46925⟩⟩, ⟨⟨true,5340⟩,⟨true,5267⟩⟩,
        ⟨⟨false,576⟩,⟨false,626⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1814393856622⟩,⟨false,1814989420172⟩⟩,
        ⟨⟨true,203567480298⟩,⟨true,203405727655⟩⟩,
        ⟨⟨false,22834498950⟩,⟨false,22863553163⟩⟩, ⟨⟨true,2571432715⟩,⟨true,2566915374⟩⟩,
        ⟨⟨false,288946537⟩,⟨false,289598911⟩⟩, ⟨⟨true,32658968⟩,⟨true,32568851⟩⟩,
        ⟨⟨false,3675847⟩,⟨false,3687955⟩⟩, ⟨⟨true,417014⟩,⟨true,415397⟩⟩,
        ⟨⟨false,46991⟩,⟨false,47227⟩⟩, ⟨⟨true,5376⟩,⟨true,5303⟩⟩,
        ⟨⟨false,578⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3136811732755⟩,⟨false,3137791185844⟩⟩, [
        ⟨⟨false,3119120852411⟩,⟨false,3120109853106⟩⟩,
        ⟨⟨true,330828627301⟩,⟨true,330560201204⟩⟩,
        ⟨⟨false,35246799192⟩,⟨false,35293106054⟩⟩, ⟨⟨true,3787363281⟩,⟨true,3780473575⟩⟩,
        ⟨⟨false,407778221⟩,⟨false,408731716⟩⟩, ⟨⟨true,44348464⟩,⟨true,44221880⟩⟩,
        ⟨⟨false,4820153⟩,⟨false,4836572⟩⟩, ⟨⟨true,530041⟩,⟨true,527898⟩⟩,
        ⟨⟨false,58047⟩,⟨false,58381⟩⟩, ⟨⟨true,6497⟩,⟨true,6369⟩⟩,
        ⟨⟨false,665⟩,⟨false,763⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3136811732755⟩,⟨false,3137791185844⟩⟩,
        ⟨⟨true,332726111039⟩,⟨true,332457727946⟩⟩,
        ⟨⟨false,35451480083⟩,⟨false,35497889427⟩⟩, ⟨⟨true,3809583543⟩,⟨true,3802670967⟩⟩,
        ⟨⟨false,410197792⟩,⟨false,411155087⟩⟩, ⟨⟨true,44614034⟩,⟨true,44486887⟩⟩,
        ⟨⟨false,4849313⟩,⟨false,4865806⟩⟩, ⟨⟨true,533274⟩,⟨true,531121⟩⟩,
        ⟨⟨false,58406⟩,⟨false,58739⟩⟩, ⟨⟨true,6536⟩,⟨true,6411⟩⟩,
        ⟨⟨false,667⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4092671740775⟩,⟨false,4093892443850⟩⟩, [
        ⟨⟨false,4071681904062⟩,⟨false,4072914894444⟩⟩,
        ⟨⟨true,409959197712⟩,⟨true,409620737466⟩⟩,
        ⟨⟨false,41825425269⟩,⟨false,41881821083⟩⟩, ⟨⟨true,4337357817⟩,⟨true,4329260966⟩⟩,
        ⟨⟨false,453671424⟩,⟨false,454757311⟩⟩, ⟨⟨true,48209504⟩,⟨true,48069091⟩⟩,
        ⟨⟨false,5143414⟩,⟨false,5161261⟩⟩, ⟨⟨true,557422⟩,⟨true,555109⟩⟩,
        ⟨⟨false,60321⟩,⟨false,60717⟩⟩, ⟨⟨true,6717⟩,⟨true,6539⟩⟩,
        ⟨⟨false,657⟩,⟨false,804⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4092671740775⟩,⟨false,4093892443850⟩⟩,
        ⟨⟨true,412131836776⟩,⟨true,411793464251⟩⟩,
        ⟨⟨false,42053120366⟩,⟨false,42109630704⟩⟩, ⟨⟨true,4361509741⟩,⟨true,4353387651⟩⟩,
        ⟨⟨false,456253111⟩,⟨false,457343117⟩⟩, ⟨⟨true,48488766⟩,⟨true,48347749⟩⟩,
        ⟨⟨false,5173726⟩,⟨false,5191653⟩⟩, ⟨⟨true,560752⟩,⟨true,558430⟩⟩,
        ⟨⟨false,60689⟩,⟨false,61080⟩⟩, ⟨⟨true,6756⟩,⟨true,6583⟩⟩,
        ⟨⟨false,659⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4777857467021⟩,⟨false,4779225165930⟩⟩, [
        ⟨⟨false,4755261070808⟩,⟨false,4756642806609⟩⟩,
        ⟨⟨true,456720920471⟩,⟨true,456336559582⟩⟩,
        ⟨⟨false,45030131569⟩,⟨false,45092210502⟩⟩, ⟨⟨true,4558592997⟩,⟨true,4549924543⟩⟩,
        ⟨⟨false,468920854⟩,⟨false,470059138⟩⟩, ⟨⟨true,49271656⟩,⟨true,49126661⟩⟩,
        ⟨⟨false,5216995⟩,⟨false,5235259⟩⟩, ⟨⟨true,562614⟩,⟨true,560225⟩⟩,
        ⟨⟨false,60658⟩,⟨false,61105⟩⟩, ⟨⟨true,6766⟩,⟨true,6540⟩⟩,
        ⟨⟨false,641⟩,⟨false,836⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4777857467021⟩,⟨false,4779225165930⟩⟩,
        ⟨⟨true,459004151946⟩,⟨true,458619908378⟩⟩,
        ⟨⟨false,45265471488⟩,⟨false,45327669371⟩⟩, ⟨⟨true,4583275882⟩,⟨true,4574581417⟩⟩,
        ⟨⟨false,471539441⟩,⟨false,472681921⟩⟩, ⟨⟨true,49553505⟩,⟨true,49407896⟩⟩,
        ⟨⟨false,5247488⟩,⟨false,5265832⟩⟩, ⟨⟨true,565957⟩,⟨true,563559⟩⟩,
        ⟨⟨false,61026⟩,⟨false,61469⟩⟩, ⟨⟨true,6805⟩,⟨true,6584⟩⟩,
        ⟨⟨false,643⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5264949198319⟩,⟨false,5266402978494⟩⟩, [
        ⟨⟨false,5241647614653⟩,⟨false,5243116464237⟩⟩,
        ⟨⟨true,482827704576⟩,⟨true,482413239905⟩⟩,
        ⟨⟨false,46436903317⟩,⟨false,46502034236⟩⟩, ⟨⟨true,4635191078⟩,⟨true,4626276397⟩⟩,
        ⟨⟨false,473089042⟩,⟨false,474245364⟩⟩, ⟨⟨true,49501748⟩,⟨true,49355474⟩⟩,
        ⟨⟨false,5229607⟩,⟨false,5247988⟩⟩, ⟨⟨true,563344⟩,⟨true,560901⟩⟩,
        ⟨⟨false,60673⟩,⟨false,61168⟩⟩, ⟨⟨true,6798⟩,⟨true,6524⟩⟩,
        ⟨⟨false,625⟩,⟨false,868⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5264949198319⟩,⟨false,5266402978494⟩⟩,
        ⟨⟨true,485149194588⟩,⟨true,484734862452⟩⟩,
        ⟨⟨false,46674332680⟩,⟨false,46739584028⟩⟩, ⟨⟨true,4659988884⟩,⟨true,4651047981⟩⟩,
        ⟨⟨false,475713959⟩,⟨false,476874496⟩⟩, ⟨⟨true,49783948⟩,⟨true,49637059⟩⟩,
        ⟨⟨false,5260119⟩,⟨false,5278583⟩⟩, ⟨⟨true,566688⟩,⟨true,564236⟩⟩,
        ⟨⟨false,61041⟩,⟨false,61532⟩⟩, ⟨⟨true,6837⟩,⟨true,6568⟩⟩,
        ⟨⟨false,627⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5608350265930⟩,⟨false,5609851765974⟩⟩, [
        ⟨⟨false,5584786302059⟩,⟨false,5586303417187⟩⟩,
        ⟨⟨true,496167279026⟩,⟨true,495732994818⟩⟩,
        ⟨⟨false,46960149339⟩,⟨false,47026799034⟩⟩, ⟨⟨true,4656071878⟩,⟨true,4647066019⟩⟩,
        ⟨⟨false,473923901⟩,⟨false,475085202⟩⟩, ⟨⟨true,49535878⟩,⟨true,49389319⟩⟩,
        ⟨⟨false,5230970⟩,⟨false,5249410⟩⟩, ⟨⟨true,563427⟩,⟨true,560933⟩⟩,
        ⟨⟨false,60657⟩,⟨false,61200⟩⟩, ⟨⟨true,6830⟩,⟨true,6508⟩⟩,
        ⟨⟨false,609⟩,⟨false,900⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5608350265930⟩,⟨false,5609851765974⟩⟩,
        ⟨⟨true,498499187944⟩,⟨true,498065042135⟩⟩,
        ⟨⟨false,47197997340⟩,⟨false,47264767884⟩⟩, ⟨⟨true,4680886709⟩,⟨true,4671854581⟩⟩,
        ⟨⟨false,476549513⟩,⟨false,477715037⟩⟩, ⟨⟨true,49818108⟩,⟨true,49670934⟩⟩,
        ⟨⟨false,5261484⟩,⟨false,5280007⟩⟩, ⟨⟨true,566771⟩,⟨true,564268⟩⟩,
        ⟨⟨false,61025⟩,⟨false,61564⟩⟩, ⟨⟨true,6869⟩,⟨true,6552⟩⟩,
        ⟨⟨false,611⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5848444072866⟩,⟨false,5849969881690⟩⟩, [
        ⟨⟨false,5824808766638⟩,⟨false,5826350427211⟩⟩,
        ⟨⟨true,501929791202⟩,⟨true,501482364849⟩⟩,
        ⟨⟨false,47102247457⟩,⟨false,47169549802⟩⟩, ⟨⟨true,4659708437⟩,⟨true,4650677187⟩⟩,
        ⟨⟨false,474017894⟩,⟨false,475180130⟩⟩, ⟨⟨true,49538426⟩,⟨true,49391797⟩⟩,
        ⟨⟨false,5231013⟩,⟨false,5249502⟩⟩, ⟨⟨true,563459⟩,⟨true,560917⟩⟩,
        ⟨⟨false,60641⟩,⟨false,61232⟩⟩, ⟨⟨true,6862⟩,⟨true,6492⟩⟩,
        ⟨⟨false,593⟩,⟨false,932⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5848444072866⟩,⟨false,5849969881690⟩⟩,
        ⟨⟨true,504263511697⟩,⟨true,503816225063⟩⟩,
        ⟨⟨false,47340142653⟩,⟨false,47407565938⟩⟩, ⟨⟨true,4684524522⟩,⟨true,4675467005⟩⟩,
        ⟨⟨false,476643540⟩,⟨false,477810003⟩⟩, ⟨⟨true,49820658⟩,⟨true,49673413⟩⟩,
        ⟨⟨false,5261527⟩,⟨false,5280099⟩⟩, ⟨⟨true,566803⟩,⟨true,564252⟩⟩,
        ⟨⟨false,61009⟩,⟨false,61596⟩⟩, ⟨⟨true,6901⟩,⟨true,6536⟩⟩,
        ⟨⟨false,595⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6014918951518⟩,⟨false,6016455344557⟩⟩, [
        ⟨⟨false,5991275264148⟩,⟨false,5992827564735⟩⟩,
        ⟨⟨true,503440411573⟩,⟨true,502984182277⟩⟩,
        ⟨⟨false,47118861368⟩,⟨false,47186347569⟩⟩, ⟨⟨true,4659915251⟩,⟨true,4650880612⟩⟩,
        ⟨⟨false,474020515⟩,⟨false,475182847⟩⟩, ⟨⟨true,49538489⟩,⟨true,49391812⟩⟩,
        ⟨⟨false,5230997⟩,⟨false,5249534⟩⟩, ⟨⟨true,563491⟩,⟨true,560901⟩⟩,
        ⟨⟨false,60625⟩,⟨false,61264⟩⟩, ⟨⟨true,6894⟩,⟨true,6476⟩⟩,
        ⟨⟨false,577⟩,⟨false,964⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6014918951518⟩,⟨false,6016455344557⟩⟩,
        ⟨⟨true,505774234636⟩,⟨true,505318145049⟩⟩,
        ⟨⟨false,47356757893⟩,⟨false,47424365044⟩⟩, ⟨⟨true,4684731354⟩,⟨true,4675670449⟩⟩,
        ⟨⟨false,476646162⟩,⟨false,477812721⟩⟩, ⟨⟨true,49820721⟩,⟨true,49673428⟩⟩,
        ⟨⟨false,5261511⟩,⟨false,5280131⟩⟩, ⟨⟨true,566835⟩,⟨true,564236⟩⟩,
        ⟨⟨false,60993⟩,⟨false,61628⟩⟩, ⟨⟨true,6933⟩,⟨true,6520⟩⟩,
        ⟨⟨false,579⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6129390299748⟩,⟨false,6130933928810⟩⟩, [
        ⟨⟨false,6105743503950⟩,⟨false,6107303068531⟩⟩,
        ⟨⟨true,502762170415⟩,⟨true,502299959694⟩⟩,
        ⟨⟨false,47125009950⟩,⟨false,47192576449⟩⟩, ⟨⟨true,4659852393⟩,⟨true,4650816535⟩⟩,
        ⟨⟨false,474021185⟩,⟨false,475183578⟩⟩, ⟨⟨true,49538502⟩,⟨true,49391777⟩⟩,
        ⟨⟨false,5230981⟩,⟨false,5249566⟩⟩, ⟨⟨true,563508⟩,⟨true,560870⟩⟩,
        ⟨⟨false,60609⟩,⟨false,61296⟩⟩, ⟨⟨true,6911⟩,⟨true,6445⟩⟩,
        ⟨⟨false,561⟩,⟨false,996⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6129390299748⟩,⟨false,6130933928810⟩⟩,
        ⟨⟨true,505095961609⟩,⟨true,504633890869⟩⟩,
        ⟨⟨false,47362906824⟩,⟨false,47430594274⟩⟩, ⟨⟨true,4684668492⟩,⟨true,4675606369⟩⟩,
        ⟨⟨false,476646832⟩,⟨false,477813452⟩⟩, ⟨⟨true,49820734⟩,⟨true,49673393⟩⟩,
        ⟨⟨false,5261495⟩,⟨false,5280163⟩⟩, ⟨⟨true,566852⟩,⟨true,564205⟩⟩,
        ⟨⟨false,60977⟩,⟨false,61660⟩⟩, ⟨⟨true,6950⟩,⟨true,6489⟩⟩,
        ⟨⟨false,563⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6207449504310⟩,⟨false,6209001349395⟩⟩, [
        ⟨⟨false,6183784696410⟩,⟨false,6185352555763⟩⟩,
        ⟨⟨true,501123976682⟩,⟨true,500657637403⟩⟩,
        ⟨⟨false,47160868300⟩,⟨false,47228599393⟩⟩, ⟨⟨true,4659037347⟩,⟨true,4649995743⟩⟩,
        ⟨⟨false,474040320⟩,⟨false,475202924⟩⟩, ⟨⟨true,49538062⟩,⟨true,49391285⟩⟩,
        ⟨⟨false,5230971⟩,⟨false,5249604⟩⟩, ⟨⟨true,563524⟩,⟨true,560838⟩⟩,
        ⟨⟨false,60593⟩,⟨false,61328⟩⟩, ⟨⟨true,6927⟩,⟨true,6413⟩⟩,
        ⟨⟨false,545⟩,⟨false,1028⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6207449504310⟩,⟨false,6209001349395⟩⟩,
        ⟨⟨true,503457358339⟩,⟨true,502991160083⟩⟩,
        ⟨⟨false,47398774790⟩,⟨false,47466626841⟩⟩, ⟨⟨true,4683853215⟩,⟨true,4674785341⟩⟩,
        ⟨⟨false,476665973⟩,⟨false,477832802⟩⟩, ⟨⟨true,49820293⟩,⟨true,49672901⟩⟩,
        ⟨⟨false,5261485⟩,⟨false,5280201⟩⟩, ⟨⟨true,566868⟩,⟨true,564173⟩⟩,
        ⟨⟨false,60961⟩,⟨false,61692⟩⟩, ⟨⟨true,6966⟩,⟨true,6457⟩⟩,
        ⟨⟨false,547⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6260238064628⟩,⟨false,6261797701571⟩⟩, [
        ⟨⟨false,6236538229087⟩,⟨false,6238113971904⟩⟩,
        ⟨⟨true,499218320399⟩,⟨true,498749094446⟩⟩,
        ⟨⟨false,47230708693⟩,⟨false,47298637339⟩⟩, ⟨⟨true,4656441601⟩,⟨true,4647389228⟩⟩,
        ⟨⟨false,474138076⟩,⟨false,475301267⟩⟩, ⟨⟨true,49534356⟩,⟨true,49387506⟩⟩,
        ⟨⟨false,5231092⟩,⟨false,5249773⟩⟩, ⟨⟨true,563540⟩,⟨true,560806⟩⟩,
        ⟨⟨false,60577⟩,⟨false,61360⟩⟩, ⟨⟨true,6943⟩,⟨true,6381⟩⟩,
        ⟨⟨false,529⟩,⟨false,1060⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6260238064628⟩,⟨false,6261797701571⟩⟩,
        ⟨⟨true,501550400187⟩,⟨true,501081316931⟩⟩,
        ⟨⟨false,47468664228⟩,⟨false,47536713824⟩⟩, ⟨⟨true,4681255599⟩,⟨true,4672176948⟩⟩,
        ⟨⟨false,476763802⟩,⟨false,477931217⟩⟩, ⟨⟨true,49816585⟩,⟨true,49669118⟩⟩,
        ⟨⟨false,5261606⟩,⟨false,5280370⟩⟩, ⟨⟨true,566884⟩,⟨true,564141⟩⟩,
        ⟨⟨false,60945⟩,⟨false,61724⟩⟩, ⟨⟨true,6982⟩,⟨true,6425⟩⟩,
        ⟨⟨false,531⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6295641376126⟩,⟨false,6297207749143⟩⟩, [
        ⟨⟨false,6271894517721⟩,⟨false,6273477081172⟩⟩,
        ⟨⟨true,497403779590⟩,⟨true,496932512692⟩⟩,
        ⟨⟨false,47324507706⟩,⟨false,47392632344⟩⟩, ⟨⟨true,4651557881⟩,⟨true,4642490869⟩⟩,
        ⟨⟨false,474394123⟩,⟨false,475558355⟩⟩, ⟨⟨true,49520861⟩,⟨true,49373899⟩⟩,
        ⟨⟨false,5231788⟩,⟨false,5250519⟩⟩, ⟨⟨true,563525⟩,⟨true,560743⟩⟩,
        ⟨⟨false,60561⟩,⟨false,61392⟩⟩, ⟨⟨true,6959⟩,⟨true,6349⟩⟩,
        ⟨⟨false,513⟩,⟨false,1092⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6295641376126⟩,⟨false,6297207749143⟩⟩,
        ⟨⟨true,499733411195⟩,⟨true,499262288937⟩⟩,
        ⟨⟨false,47562591610⟩,⟨false,47630837204⟩⟩, ⟨⟨true,4676365104⟩,⟨true,4667271803⟩⟩,
        ⟨⟨false,477020211⟩,⟨false,478188666⟩⟩, ⟨⟨true,49803069⟩,⟨true,49655490⟩⟩,
        ⟨⟨false,5262303⟩,⟨false,5281118⟩⟩, ⟨⟨true,566869⟩,⟨true,564078⟩⟩,
        ⟨⟨false,60929⟩,⟨false,61756⟩⟩, ⟨⟨true,6998⟩,⟨true,6393⟩⟩,
        ⟨⟨false,515⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6319188416366⟩,⟨false,6320760281461⟩⟩, [
        ⟨⟨false,6295389114210⟩,⟨false,6296977238897⟩⟩,
        ⟨⟨true,495839411875⟩,⟨true,495366689846⟩⟩,
        ⟨⟨false,47429118895⟩,⟨false,47497420364⟩⟩, ⟨⟨true,4644531995⟩,⟨true,4635448001⟩⟩,
        ⟨⟨false,474868007⟩,⟨false,476033757⟩⟩, ⟨⟨true,49488786⟩,⟨true,49341652⟩⟩,
        ⟨⟨false,5233948⟩,⟨false,5252735⟩⟩, ⟨⟨true,563401⟩,⟨true,560568⟩⟩,
        ⟨⟨false,60547⟩,⟨false,61426⟩⟩, ⟨⟨true,6975⟩,⟨true,6317⟩⟩,
        ⟨⟨false,497⟩,⟨false,1124⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6319188416366⟩,⟨false,6320760281461⟩⟩,
        ⟨⟨true,498165521353⟩,⟨true,497692945797⟩⟩,
        ⟨⟨false,47667440371⟩,⟨false,47735862837⟩⟩, ⟨⟨true,4669323124⟩,⟨true,4660212830⟩⟩,
        ⟨⟨false,477495190⟩,⟨false,478665164⟩⟩, ⟨⟨true,49770916⟩,⟨true,49623168⟩⟩,
        ⟨⟨false,5264469⟩,⟨false,5283342⟩⟩, ⟨⟨true,566743⟩,⟨true,563903⟩⟩,
        ⟨⟨false,60915⟩,⟨false,61790⟩⟩, ⟨⟨true,7014⟩,⟨true,6361⟩⟩,
        ⟨⟨false,499⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6334720049941⟩,⟨false,6336296209857⟩⟩, [
        ⟨⟨false,6310868518657⟩,⟨false,6312460990171⟩⟩,
        ⟨⟨true,494571488014⟩,⟨true,494097713054⟩⟩,
        ⟨⟨false,47533272009⟩,⟨false,47601724436⟩⟩, ⟨⟨true,4635951568⟩,⟨true,4626849951⟩⟩,
        ⟨⟨false,475576917⟩,⟨false,476744562⟩⟩, ⟨⟨true,49430068⟩,⟨true,49282700⟩⟩,
        ⟨⟨false,5238805⟩,⟨false,5257659⟩⟩, ⟨⟨true,563019⟩,⟨true,560134⟩⟩,
        ⟨⟨false,60557⟩,⟨false,61484⟩⟩, ⟨⟨true,6991⟩,⟨true,6285⟩⟩,
        ⟨⟨false,481⟩,⟨false,1156⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6334720049941⟩,⟨false,6336296209857⟩⟩,
        ⟨⟨true,496893294654⟩,⟨true,496419667882⟩⟩,
        ⟨⟨false,47771948987⟩,⟨false,47840522490⟩⟩, ⟨⟨true,4660713242⟩,⟨true,4651585302⟩⟩,
        ⟨⟨false,478206548⟩,⟨false,479378418⟩⟩, ⟨⟨true,49711995⟩,⟨true,49564013⟩⟩,
        ⟨⟨false,5269343⟩,⟨false,5288282⟩⟩, ⟨⟨true,566357⟩,⟨true,563468⟩⟩,
        ⟨⟨false,60925⟩,⟨false,61848⟩⟩, ⟨⟨true,7030⟩,⟨true,6329⟩⟩,
        ⟨⟨false,483⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6344879877002⟩,⟨false,6346459289221⟩⟩, [
        ⟨⟨false,6320980219149⟩,⟨false,6322575979477⟩⟩,
        ⟨⟨true,493587628212⟩,⟨true,493113077939⟩⟩,
        ⟨⟨false,47629196511⟩,⟨false,47697773186⟩⟩, ⟨⟨true,4626579815⟩,⟨true,4617461193⟩⟩,
        ⟨⟨false,476494423⟩,⟨false,477664205⟩⟩, ⟨⟨true,49340079⟩,⟨true,49192414⟩⟩,
        ⟨⟨false,5247629⟩,⟨false,5266561⟩⟩, ⟨⟨true,562170⟩,⟨true,559236⟩⟩,
        ⟨⟨false,60618⟩,⟨false,61594⟩⟩, ⟨⟨true,7007⟩,⟨true,6253⟩⟩,
        ⟨⟨false,465⟩,⟨false,1188⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6344879877002⟩,⟨false,6346459289221⟩⟩,
        ⟨⟨true,495904732817⟩,⟨true,495430331977⟩⟩,
        ⟨⟨false,47868333816⟩,⟨false,47937031705⟩⟩, ⟨⟨true,4651296328⟩,⟨true,4642151348⟩⟩,
        ⟨⟨false,479128492⟩,⟨false,480302507⟩⟩, ⟨⟨true,49621569⟩,⟨true,49473290⟩⟩,
        ⟨⟨false,5278214⟩,⟨false,5297227⟩⟩, ⟨⟨true,565506⟩,⟨true,562566⟩⟩,
        ⟨⟨false,60987⟩,⟨false,61958⟩⟩, ⟨⟨true,7046⟩,⟨true,6297⟩⟩,
        ⟨⟨false,467⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6351470763969⟩,⟨false,6353052575394⟩⟩, [
        ⟨⟨false,6327529243640⟩,⟨false,6329127427145⟩⟩,
        ⟨⟨true,492849224538⟩,⟨true,492374105864⟩⟩,
        ⟨⟨false,47712579842⟩,⟨false,47781256014⟩⟩, ⟨⟨true,4617149373⟩,⟨true,4608015208⟩⟩,
        ⟨⟨false,477562627⟩,⟨false,478734680⟩⟩, ⟨⟨true,49218912⟩,⟨true,49070897⟩⟩,
        ⟨⟨false,5261375⟩,⟨false,5280396⟩⟩, ⟨⟨true,560628⟩,⟨true,557639⟩⟩,
        ⟨⟨false,60772⟩,⟨false,61797⟩⟩, ⟨⟨true,7011⟩,⟨true,6209⟩⟩,
        ⟨⟨false,449⟩,⟨false,1220⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6351470763969⟩,⟨false,6353052575394⟩⟩,
        ⟨⟨true,495161594483⟩,⟨true,494686625952⟩⟩,
        ⟨⟨false,47952253455⟩,⟨false,48021051020⟩⟩, ⟨⟨true,4641805041⟩,⟨true,4632644470⟩⟩,
        ⟨⟨false,480203607⟩,⟨false,481379901⟩⟩, ⟨⟨true,49499615⟩,⟨true,49350986⟩⟩,
        ⟨⟨false,5292051⟩,⟨false,5311152⟩⟩, ⟨⟨true,563952⟩,⟨true,560961⟩⟩,
        ⟨⟨false,61143⟩,⟨false,62162⟩⟩, ⟨⟨true,7050⟩,⟨true,6252⟩⟩,
        ⟨⟨false,451⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5313451602577⟩,⟨false,5319851550057⟩⟩, [
        ⟨⟨false,5281196375739⟩,⟨false,5287600849552⟩⟩,
        ⟨⟨true,583132388374⟩,⟨true,581984853805⟩⟩,
        ⟨⟨false,64220845202⟩,⟨false,64396902489⟩⟩, ⟨⟨true,7121087444⟩,⟨true,7096096082⟩⟩,
        ⟨⟨false,785118858⟩,⟨false,788505177⟩⟩, ⟨⟨true,87424326⟩,⟨true,86979365⟩⟩,
        ⟨⟨false,9648354⟩,⟨false,9705591⟩⟩, ⟨⟨true,1078874⟩,⟨true,1071595⟩⟩,
        ⟨⟨false,119151⟩,⟨false,120094⟩⟩, ⟨⟨true,13400⟩,⟨true,13246⟩⟩,
        ⟨⟨false,1451⟩,⟨false,1519⟩⟩, ⟨⟨true,191⟩,⟨true,136⟩⟩], [
        ⟨⟨false,5313451602577⟩,⟨false,5319851550057⟩⟩,
        ⟨⟨true,586698739777⟩,⟨true,585548929922⟩⟩,
        ⟨⟨false,64615181104⟩,⟨false,64791801372⟩⟩, ⟨⟨true,7164871605⟩,⟨true,7139782923⟩⟩,
        ⟨⟨false,789964948⟩,⟨false,793365996⟩⟩, ⟨⟨true,87964647⟩,⟨true,87517611⟩⟩,
        ⟨⟨false,9708209⟩,⟨false,9765727⟩⟩, ⟨⟨true,1085577⟩,⟨true,1078259⟩⟩,
        ⟨⟨false,119894⟩,⟨false,120840⟩⟩, ⟨⟨true,13485⟩,⟨true,13330⟩⟩,
        ⟨⟨false,1463⟩,⟨false,1528⟩⟩, ⟨⟨true,192⟩,⟨true,138⟩⟩, ⟨⟨true,8⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8675025891787⟩,⟨false,8684975669251⟩⟩, [
        ⟨⟨false,8627256399775⟩,⟨false,8637216803388⟩⟩,
        ⟨⟨true,905041575959⟩,⟨true,903286963517⟩⟩,
        ⟨⟨false,95128955444⟩,⟨false,95389389511⟩⟩, ⟨⟨true,10110285080⟩,⟨true,10074617585⟩⟩,
        ⟨⟨false,1072651624⟩,⟨false,1077318329⟩⟩, ⟨⟨true,115377508⟩,⟨true,114784153⟩⟩,
        ⟨⟨false,12341636⟩,⟨false,12415695⟩⟩, ⟨⟨true,1342076⟩,⟨true,1332892⟩⟩,
        ⟨⟨false,144528⟩,⟨false,145712⟩⟩, ⟨⟨true,15919⟩,⟨true,15693⟩⟩,
        ⟨⟨false,1667⟩,⟨false,1787⟩⟩, ⟨⟨true,240⟩,⟨true,134⟩⟩], [
        ⟨⟨false,8675025891787⟩,⟨false,8684975669251⟩⟩,
        ⟨⟨true,910103689114⟩,⟨true,908346114009⟩⟩,
        ⟨⟨false,95667620064⟩,⟨false,95928808548⟩⟩, ⟨⟨true,10168056934⟩,⟨true,10132261317⟩⟩,
        ⟨⟨false,1078849652⟩,⟨false,1083535279⟩⟩, ⟨⟨true,116049528⟩,⟨true,115453571⟩⟩,
        ⟨⟨false,12414240⟩,⟨false,12488642⟩⟩, ⟨⟨true,1350028⟩,⟨true,1340798⟩⟩,
        ⟨⟨false,145391⟩,⟨false,146581⟩⟩, ⟨⟨true,16015⟩,⟨true,15788⟩⟩,
        ⟨⟨false,1679⟩,⟨false,1797⟩⟩, ⟨⟨true,241⟩,⟨true,136⟩⟩, ⟨⟨true,24⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10783464633220⟩,⟨false,10795328019223⟩⟩, [
        ⟨⟨false,10728628944278⟩,⟨false,10740507798611⟩⟩,
        ⟨⟨true,1077176426145⟩,⟨true,1075106833266⟩⟩,
        ⟨⟨false,109213081117⟩,⟨false,109512556092⟩⟩,
        ⟨⟨true,11271926424⟩,⟨true,11231942658⟩⟩, ⟨⟨false,1167981662⟩,⟨false,1173097022⟩⟩,
        ⟨⟨true,123293420⟩,⟨true,122655152⟩⟩, ⟨⟨false,12992996⟩,⟨false,13071467⟩⟩,
        ⟨⟨true,1396539⟩,⟨true,1386902⟩⟩, ⟨⟨false,148997⟩,⟨false,150265⟩⟩,
        ⟨⟨true,16321⟩,⟨true,16042⟩⟩, ⟨⟨false,1672⟩,⟨false,1844⟩⟩, ⟨⟨true,272⟩,⟨true,118⟩⟩], [
        ⟨⟨false,10783464633220⟩,⟨false,10795328019223⟩⟩,
        ⟨⟨true,1082819346691⟩,⟨true,1080746633493⟩⟩,
        ⟨⟨false,109799574792⟩,⟨false,110099863808⟩⟩,
        ⟨⟨true,11333656208⟩,⟨true,11293535465⟩⟩, ⟨⟨false,1174506504⟩,⟨false,1179641851⟩⟩,
        ⟨⟨true,123992664⟩,⟨true,123351679⟩⟩, ⟨⟨false,13067854⟩,⟨false,13146678⟩⟩,
        ⟨⟨true,1404682⟩,⟨true,1394996⟩⟩, ⟨⟨false,149875⟩,⟨false,151151⟩⟩,
        ⟨⟨true,16417⟩,⟨true,16139⟩⟩, ⟨⟨false,1684⟩,⟨false,1854⟩⟩, ⟨⟨true,273⟩,⟨true,120⟩⟩,
        ⟨⟨true,40⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12094551751975⟩,⟨false,12107410592377⟩⟩, [
        ⟨⟨false,12036722316713⟩,⟨false,12049599759287⟩⟩,
        ⟨⟨true,1165534215528⟩,⟨true,1163303874413⟩⟩,
        ⟨⟨false,115181833374⟩,⟨false,115498666225⟩⟩,
        ⟨⟨true,11678964686⟩,⟨true,11637351048⟩⟩, ⟨⟨false,1195615485⟩,⟨false,1200873446⟩⟩,
        ⟨⟨true,125195484⟩,⟨true,124545231⟩⟩, ⟨⟨false,13122690⟩,⟨false,13202168⟩⟩,
        ⟨⟨true,1405568⟩,⟨true,1395813⟩⟩, ⟨⟨false,149589⟩,⟨false,150912⟩⟩,
        ⟨⟨true,16388⟩,⟨true,16060⟩⟩, ⟨⟨false,1656⟩,⟨false,1876⟩⟩, ⟨⟨true,304⟩,⟨true,102⟩⟩], [
        ⟨⟨false,12094551751975⟩,⟨false,12107410592377⟩⟩,
        ⟨⟨true,1171380491361⟩,⟨true,1169147016406⟩⟩,
        ⟨⟨false,115782187511⟩,⟨false,116099851107⟩⟩,
        ⟨⟨true,11741644751⟩,⟨true,11699891888⟩⟩, ⟨⟨false,1202205383⟩,⟨false,1207483570⟩⟩,
        ⟨⟨true,125899229⟩,⟨true,125246237⟩⟩, ⟨⟨false,13197856⟩,⟨false,13277689⟩⟩,
        ⟨⟨true,1413729⟩,⟨true,1403927⟩⟩, ⟨⟨false,150468⟩,⟨false,151801⟩⟩,
        ⟨⟨true,16484⟩,⟨true,16157⟩⟩, ⟨⟨false,1668⟩,⟨false,1886⟩⟩, ⟨⟨true,305⟩,⟨true,104⟩⟩,
        ⟨⟨true,56⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12902817921111⟩,⟨false,12916170606748⟩⟩, [
        ⟨⟨false,12843844445832⟩,⟨false,12857217473294⟩⟩,
        ⟨⟨true,1208392599809⟩,⟨true,1206081447325⟩⟩,
        ⟨⟨false,117462864905⟩,⟨false,117787007016⟩⟩,
        ⟨⟨true,11801872009⟩,⟨true,11759700403⟩⟩, ⟨⟨false,1202215265⟩,⟨false,1207512575⟩⟩,
        ⟨⟨true,125556088⟩,⟨true,124903151⟩⟩, ⟨⟨false,13142187⟩,⟨false,13221872⟩⟩,
        ⟨⟨true,1406672⟩,⟨true,1396859⟩⟩, ⟨⟨false,149624⟩,⟨false,150997⟩⟩,
        ⟨⟨true,16420⟩,⟨true,16044⟩⟩, ⟨⟨false,1640⟩,⟨false,1908⟩⟩, ⟨⟨true,336⟩,⟨true,86⟩⟩], [
        ⟨⟨false,12902817921111⟩,⟨false,12916170606748⟩⟩,
        ⟨⟨true,1214300229766⟩,⟨true,1211985953146⟩⟩,
        ⟨⟨false,118066529154⟩,⟨false,118391506122⟩⟩,
        ⟨⟨true,11864732077⟩,⟨true,11822420768⟩⟩, ⟨⟨false,1208814950⟩,⟨false,1214132524⟩⟩,
        ⟨⟨true,126260373⟩,⟨true,125604693⟩⟩, ⟨⟨false,13217381⟩,⟨false,13297422⟩⟩,
        ⟨⟨true,1414834⟩,⟨true,1404975⟩⟩, ⟨⟨false,150503⟩,⟨false,151886⟩⟩,
        ⟨⟨true,16516⟩,⟨true,16141⟩⟩, ⟨⟨false,1652⟩,⟨false,1918⟩⟩, ⟨⟨true,337⟩,⟨true,88⟩⟩,
        ⟨⟨true,72⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13396820866940⟩,⟨false,13410402176498⟩⟩, [
        ⟨⟨false,13337476125886⟩,⟨false,13351078602765⟩⟩,
        ⟨⟨true,1227434670416⟩,⟨true,1225083237992⟩⟩,
        ⟨⟨false,118202858827⟩,⟨false,118529844197⟩⟩,
        ⟨⟨true,11831172662⟩,⟨true,11788836909⟩⟩, ⟨⟨false,1203374338⟩,⟨false,1208680364⟩⟩,
        ⟨⟨true,125603095⟩,⟨true,124949688⟩⟩, ⟨⟨false,13144049⟩,⟨false,13223802⟩⟩,
        ⟨⟨true,1406773⟩,⟨true,1396912⟩⟩, ⟨⟨false,149608⟩,⟨false,151029⟩⟩,
        ⟨⟨true,16452⟩,⟨true,16028⟩⟩, ⟨⟨false,1624⟩,⟨false,1940⟩⟩, ⟨⟨true,368⟩,⟨true,70⟩⟩], [
        ⟨⟨false,13396820866940⟩,⟨false,13410402176498⟩⟩,
        ⟨⟨true,1233356912500⟩,⟨true,1231002361879⟩⟩,
        ⟨⟨false,118807104598⟩,⟨false,119134925680⟩⟩,
        ⟨⟨true,11894056162⟩,⟨true,11851580632⟩⟩, ⟨⟨false,1209974969⟩,⟨false,1215301266⟩⟩,
        ⟨⟨true,126307418⟩,⟨true,125651270⟩⟩, ⟨⟨false,13219244⟩,⟨false,13299355⟩⟩,
        ⟨⟨true,1414935⟩,⟨true,1405028⟩⟩, ⟨⟨false,150487⟩,⟨false,151918⟩⟩,
        ⟨⟨true,16548⟩,⟨true,16125⟩⟩, ⟨⟨false,1636⟩,⟨false,1950⟩⟩, ⟨⟨true,369⟩,⟨true,72⟩⟩,
        ⟨⟨true,88⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13696155495862⟩,⟨false,13709830998496⟩⟩, [
        ⟨⟨false,13636722221167⟩,⟨false,13650419202356⟩⟩,
        ⟨⟨true,1234608503367⟩,⟨true,1232236917934⟩⟩,
        ⟨⟨false,118379106433⟩,⟨false,118707050809⟩⟩,
        ⟨⟨true,11835668815⟩,⟨true,11793296511⟩⟩, ⟨⟨false,1203489790⟩,⟨false,1208797123⟩⟩,
        ⟨⟨true,125606207⟩,⟨true,124952718⟩⟩, ⟨⟨false,13144108⟩,⟨false,13223910⟩⟩,
        ⟨⟨true,1406805⟩,⟨true,1396896⟩⟩, ⟨⟨false,149592⟩,⟨false,151061⟩⟩,
        ⟨⟨true,16484⟩,⟨true,16012⟩⟩, ⟨⟨false,1608⟩,⟨false,1972⟩⟩, ⟨⟨true,400⟩,⟨true,54⟩⟩], [
        ⟨⟨false,13696155495862⟩,⟨false,13709830998496⟩⟩,
        ⟨⟨true,1240532984056⟩,⟨true,1238158281840⟩⟩,
        ⟨⟨false,118983410199⟩,⟨false,119312190423⟩⟩,
        ⟨⟨true,11898553851⟩,⟨true,11856041764⟩⟩, ⟨⟨false,1210090461⟩,⟨false,1215418068⟩⟩,
        ⟨⟨true,126310530⟩,⟨true,125654300⟩⟩, ⟨⟨false,13219303⟩,⟨false,13299463⟩⟩,
        ⟨⟨true,1414967⟩,⟨true,1405012⟩⟩, ⟨⟨false,150471⟩,⟨false,151950⟩⟩,
        ⟨⟨true,16580⟩,⟨true,16109⟩⟩, ⟨⟨false,1620⟩,⟨false,1982⟩⟩, ⟨⟨true,401⟩,⟨true,56⟩⟩,
        ⟨⟨true,104⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13875974947530⟩,⟨false,13889680411995⟩⟩, [
        ⟨⟨false,13816532327809⟩,⟨false,13830259334424⟩⟩,
        ⟨⟨true,1236279540068⟩,⟨true,1233897635037⟩⟩,
        ⟨⟨false,118397623384⟩,⟨false,118725785337⟩⟩,
        ⟨⟨true,11835900100⟩,⟨true,11793523782⟩⟩, ⟨⟨false,1203492720⟩,⟨false,1208800159⟩⟩,
        ⟨⟨true,125606274⟩,⟨true,124952737⟩⟩, ⟨⟨false,13144092⟩,⟨false,13223942⟩⟩,
        ⟨⟨true,1406837⟩,⟨true,1396880⟩⟩, ⟨⟨false,149576⟩,⟨false,151093⟩⟩,
        ⟨⟨true,16516⟩,⟨true,15996⟩⟩, ⟨⟨false,1592⟩,⟨false,2004⟩⟩, ⟨⟨true,432⟩,⟨true,38⟩⟩], [
        ⟨⟨false,13875974947530⟩,⟨false,13889680411995⟩⟩,
        ⟨⟨true,1242204135407⟩,⟨true,1239819113578⟩⟩,
        ⟨⟨false,119001928639⟩,⟨false,119330926448⟩⟩,
        ⟨⟨true,11898785156⟩,⟨true,11856269057⟩⟩, ⟨⟨false,1210093391⟩,⟨false,1215421104⟩⟩,
        ⟨⟨true,126310597⟩,⟨true,125654319⟩⟩, ⟨⟨false,13219287⟩,⟨false,13299495⟩⟩,
        ⟨⟨true,1414999⟩,⟨true,1404996⟩⟩, ⟨⟨false,150455⟩,⟨false,151982⟩⟩,
        ⟨⟨true,16612⟩,⟨true,16093⟩⟩, ⟨⟨false,1604⟩,⟨false,2014⟩⟩, ⟨⟨true,433⟩,⟨true,40⟩⟩,
        ⟨⟨true,120⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13983062391512⟩,⟨false,13996784700056⟩⟩, [
        ⟨⟨false,13923617184488⟩,⟨false,13937361061314⟩⟩,
        ⟨⟨true,1235694685397⟩,⟨true,1233306833473⟩⟩,
        ⟨⟨false,118402735305⟩,⟨false,118730970141⟩⟩,
        ⟨⟨true,11835849775⟩,⟨true,11793472398⟩⟩, ⟨⟨false,1203493233⟩,⟨false,1208800731⟩⟩,
        ⟨⟨true,125606289⟩,⟨true,124952703⟩⟩, ⟨⟨false,13144076⟩,⟨false,13223974⟩⟩,
        ⟨⟨true,1406854⟩,⟨true,1396849⟩⟩, ⟨⟨false,149560⟩,⟨false,151125⟩⟩,
        ⟨⟨true,16533⟩,⟨true,15965⟩⟩, ⟨⟨false,1576⟩,⟨false,2036⟩⟩, ⟨⟨true,449⟩,⟨true,7⟩⟩], [
        ⟨⟨false,13983062391512⟩,⟨false,13996784700056⟩⟩,
        ⟨⟨true,1241619255194⟩,⟨true,1239228286700⟩⟩,
        ⟨⟨false,119007040827⟩,⟨false,119336111523⟩⟩,
        ⟨⟨true,11898734826⟩,⟨true,11856217671⟩⟩, ⟨⟨false,1210093904⟩,⟨false,1215421676⟩⟩,
        ⟨⟨true,126310612⟩,⟨true,125654285⟩⟩, ⟨⟨false,13219271⟩,⟨false,13299527⟩⟩,
        ⟨⟨true,1415016⟩,⟨true,1404965⟩⟩, ⟨⟨false,150439⟩,⟨false,152014⟩⟩,
        ⟨⟨true,16629⟩,⟨true,16062⟩⟩, ⟨⟨false,1588⟩,⟨false,2046⟩⟩, ⟨⟨true,450⟩,⟨true,9⟩⟩,
        ⟨⟨true,136⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14046282661649⟩,⟨false,14060024918639⟩⟩, [
        ⟨⟨false,13986823791569⟩,⟨false,14000587684929⟩⟩,
        ⟨⟨true,1234411953688⟩,⟨true,1232020144186⟩⟩,
        ⟨⟨false,118429915023⟩,⟨false,118758299641⟩⟩,
        ⟨⟨true,11835250851⟩,⟨true,11792868564⟩⟩, ⟨⟨false,1203506879⟩,⟨false,1208814559⟩⟩,
        ⟨⟨true,125605992⟩,⟨true,124952355⟩⟩, ⟨⟨false,13144063⟩,⟨false,13224009⟩⟩,
        ⟨⟨true,1406870⟩,⟨true,1396817⟩⟩, ⟨⟨false,149544⟩,⟨false,151157⟩⟩,
        ⟨⟨true,16549⟩,⟨true,15933⟩⟩, ⟨⟨false,1560⟩,⟨false,2068⟩⟩, ⟨⟨true,465⟩,⟨false,25⟩⟩], [
        ⟨⟨false,14046282661649⟩,⟨false,14060024918639⟩⟩,
        ⟨⟨true,1240336222364⟩,⟨true,1237941297079⟩⟩,
        ⟨⟨false,119034227412⟩,⟨false,119363447888⟩⟩,
        ⟨⟨true,11898135740⟩,⟨true,11855613675⟩⟩, ⟨⟨false,1210107551⟩,⟨false,1215435508⟩⟩,
        ⟨⟨true,126310315⟩,⟨true,125653937⟩⟩, ⟨⟨false,13219258⟩,⟨false,13299562⟩⟩,
        ⟨⟨true,1415032⟩,⟨true,1404933⟩⟩, ⟨⟨false,150423⟩,⟨false,152046⟩⟩,
        ⟨⟨true,16645⟩,⟨true,16030⟩⟩, ⟨⟨false,1572⟩,⟨false,2078⟩⟩, ⟨⟨true,466⟩,⟨false,23⟩⟩,
        ⟨⟨true,152⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14083284683836⟩,⟨false,14097044638727⟩⟩, [
        ⟨⟨false,14023802471335⟩,⟨false,14037584131920⟩⟩,
        ⟨⟨true,1233110041181⟩,⟨true,1230715481197⟩⟩,
        ⟨⟨false,118476427152⟩,⟨false,118804987516⟩⟩,
        ⟨⟨true,11833565068⟩,⟨true,11791173762⟩⟩, ⟨⟨false,1203568809⟩,⟨false,1208876958⟩⟩,
        ⟨⟨true,125603710⟩,⟨true,124950004⟩⟩, ⟨⟨false,13144127⟩,⟨false,13224123⟩⟩,
        ⟨⟨true,1406886⟩,⟨true,1396785⟩⟩, ⟨⟨false,149528⟩,⟨false,151189⟩⟩,
        ⟨⟨true,16565⟩,⟨true,15901⟩⟩, ⟨⟨false,1544⟩,⟨false,2100⟩⟩, ⟨⟨true,481⟩,⟨false,57⟩⟩], [
        ⟨⟨false,14083284683836⟩,⟨false,14097044638727⟩⟩,
        ⟨⟨true,1239033463905⟩,⟨true,1236635789178⟩⟩,
        ⟨⟨false,119080770633⟩,⟨false,119410166859⟩⟩,
        ⟨⟨true,11896448804⟩,⟨true,11853917714⟩⟩, ⟨⟨false,1210169522⟩,⟨false,1215497949⟩⟩,
        ⟨⟨true,126308031⟩,⟨true,125651584⟩⟩, ⟨⟨false,13219323⟩,⟨false,13299676⟩⟩,
        ⟨⟨true,1415048⟩,⟨true,1404901⟩⟩, ⟨⟨false,150407⟩,⟨false,152078⟩⟩,
        ⟨⟨true,16661⟩,⟨true,15998⟩⟩, ⟨⟨false,1556⟩,⟨false,2110⟩⟩, ⟨⟨true,482⟩,⟨false,55⟩⟩,
        ⟨⟨true,168⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14104755368195⟩,⟨false,14118529183817⟩⟩, [
        ⟨⟨false,14045245853616⟩,⟨false,14059041428825⟩⟩,
        ⟨⟨true,1232033593689⟩,⟨true,1229637080049⟩⟩,
        ⟨⟨false,118530857362⟩,⟨false,118859586571⟩⟩,
        ⟨⟨true,11830792670⟩,⟨true,11788389347⟩⟩, ⟨⟨false,1203711020⟩,⟨false,1209019993⟩⟩,
        ⟨⟨true,125596385⟩,⟨true,124942583⟩⟩, ⟨⟨false,13144484⟩,⟨false,13224532⟩⟩,
        ⟨⟨true,1406890⟩,⟨true,1396741⟩⟩, ⟨⟨false,149512⟩,⟨false,151221⟩⟩,
        ⟨⟨true,16581⟩,⟨true,15869⟩⟩, ⟨⟨false,1528⟩,⟨false,2132⟩⟩, ⟨⟨true,497⟩,⟨false,89⟩⟩], [
        ⟨⟨false,14104755368195⟩,⟨false,14118529183817⟩⟩,
        ⟨⟨true,1237955625835⟩,⟨true,1235555998359⟩⟩,
        ⟨⟨false,119135272183⟩,⟨false,119464837294⟩⟩,
        ⟨⟨true,11893672718⟩,⟨true,11851129607⟩⟩, ⟨⟨false,1210311926⟩,⟨false,1215641177⟩⟩,
        ⟨⟨true,126300697⟩,⟨true,125644151⟩⟩, ⟨⟨false,13219681⟩,⟨false,13300087⟩⟩,
        ⟨⟨true,1415052⟩,⟨true,1404857⟩⟩, ⟨⟨false,150391⟩,⟨false,152110⟩⟩,
        ⟨⟨true,16677⟩,⟨true,15966⟩⟩, ⟨⟨false,1540⟩,⟨false,2142⟩⟩, ⟨⟨true,498⟩,⟨false,87⟩⟩,
        ⟨⟨true,184⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14117106809265⟩,⟨false,14130890720346⟩⟩, [
        ⟨⟨false,14057570844382⟩,⟨false,14071376550371⟩⟩,
        ⟨⟨true,1231229142552⟩,⟨true,1228831213041⟩⟩,
        ⟨⟨false,118583591344⟩,⟨false,118912468077⟩⟩,
        ⟨⟨true,11827320660⟩,⟨true,11784904030⟩⟩, ⟨⟨false,1203940599⟩,⟨false,1209250717⟩⟩,
        ⟨⟨true,125581162⟩,⟨true,124927223⟩⟩, ⟨⟨false,13145476⟩,⟨false,13225581⟩⟩,
        ⟨⟨true,1406846⟩,⟨true,1396648⟩⟩, ⟨⟨false,149496⟩,⟨false,151253⟩⟩,
        ⟨⟨true,16597⟩,⟨true,15837⟩⟩, ⟨⟨false,1512⟩,⟨false,2164⟩⟩, ⟨⟨true,513⟩,⟨false,121⟩⟩], [
        ⟨⟨false,14117106809265⟩,⟨false,14130890720346⟩⟩,
        ⟨⟨true,1237149433164⟩,⟨true,1234748390402⟩⟩,
        ⟨⟨false,119188121325⟩,⟨false,119517834045⟩⟩,
        ⟨⟨true,11890193059⟩,⟨true,11847636629⟩⟩, ⟨⟨false,1210542019⟩,⟨false,1215872412⟩⟩,
        ⟨⟨true,126285438⟩,⟨true,125628755⟩⟩, ⟨⟨false,13220679⟩,⟨false,13301137⟩⟩,
        ⟨⟨true,1415007⟩,⟨true,1404764⟩⟩, ⟨⟨false,150375⟩,⟨false,152142⟩⟩,
        ⟨⟨true,16693⟩,⟨true,15934⟩⟩, ⟨⟨false,1524⟩,⟨false,2174⟩⟩, ⟨⟨true,514⟩,⟨false,119⟩⟩,
        ⟨⟨true,200⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14124151155397⟩,⟨false,14137942066120⟩⟩, [
        ⟨⟨false,14064592343099⟩,⟨false,14078405068385⟩⟩,
        ⟨⟨true,1230664488766⟩,⟨true,1228265537960⟩⟩,
        ⟨⟨false,118629130872⟩,⟨false,118958129073⟩⟩,
        ⟨⟨true,11823637239⟩,⟨true,11781207443⟩⟩, ⟨⟨false,1204239387⟩,⟨false,1209550867⟩⟩,
        ⟨⟨true,125556876⟩,⟨true,124902761⟩⟩, ⟨⟨false,13147434⟩,⟨false,13227602⟩⟩,
        ⟨⟨true,1406708⟩,⟨true,1396462⟩⟩, ⟨⟨false,149484⟩,⟨false,151289⟩⟩,
        ⟨⟨true,16613⟩,⟨true,15805⟩⟩, ⟨⟨false,1496⟩,⟨false,2196⟩⟩, ⟨⟨true,529⟩,⟨false,153⟩⟩], [
        ⟨⟨false,14124151155397⟩,⟨false,14137942066120⟩⟩,
        ⟨⟨true,1236582931323⟩,⟨true,1234180867277⟩⟩,
        ⟨⟨false,119233810763⟩,⟨false,119563645097⟩⟩,
        ⟨⟨true,11886497439⟩,⟨true,11843927827⟩⟩, ⟨⟨false,1210841805⟩,⟨false,1216173557⟩⟩,
        ⟨⟨true,126261069⟩,⟨true,125604212⟩⟩, ⟨⟨false,13222645⟩,⟨false,13303163⟩⟩,
        ⟨⟨true,1414869⟩,⟨true,1404578⟩⟩, ⟨⟨false,150363⟩,⟨false,152179⟩⟩,
        ⟨⟨true,16709⟩,⟨true,15902⟩⟩, ⟨⟨false,1508⟩,⟨false,2206⟩⟩, ⟨⟨true,530⟩,⟨false,151⟩⟩,
        ⟨⟨true,216⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14128134198955⟩,⟨false,14141929787685⟩⟩, [
        ⟨⟨false,14068557144382⟩,⟨false,14082374556379⟩⟩,
        ⟨⟨true,1230285283424⟩,⟨true,1227885610077⟩⟩,
        ⟨⟨false,118665474361⟩,⟨false,118994568765⟩⟩,
        ⟨⟨true,11820146883⟩,⟨true,11777705019⟩⟩, ⟨⟨false,1204575281⟩,⟨false,1209888219⟩⟩,
        ⟨⟨true,125524503⟩,⟨true,124870179⟩⟩, ⟨⟨false,13150541⟩,⟨false,13230774⟩⟩,
        ⟨⟨true,1406429⟩,⟨true,1396133⟩⟩, ⟨⟨false,149490⟩,⟨false,151343⟩⟩,
        ⟨⟨true,16629⟩,⟨true,15773⟩⟩, ⟨⟨false,1480⟩,⟨false,2228⟩⟩, ⟨⟨true,545⟩,⟨false,185⟩⟩], [
        ⟨⟨false,14128134198955⟩,⟨false,14141929787685⟩⟩,
        ⟨⟨true,1236201973960⟩,⟨true,1233799186897⟩⟩,
        ⟨⟨false,119270322865⟩,⟨false,119600253586⟩⟩,
        ⟨⟨true,11882990823⟩,⟨true,11840409112⟩⟩, ⟨⟨false,1211179273⟩,⟨false,1216512485⟩⟩,
        ⟨⟨true,126228545⟩,⟨true,125571480⟩⟩, ⟨⟨false,13225766⟩,⟨false,13306351⟩⟩,
        ⟨⟨true,1414588⟩,⟨true,1404246⟩⟩, ⟨⟨false,150369⟩,⟨false,152233⟩⟩,
        ⟨⟨true,16725⟩,⟨true,15870⟩⟩, ⟨⟨false,1492⟩,⟨false,2238⟩⟩, ⟨⟨true,546⟩,⟨false,183⟩⟩,
        ⟨⟨true,232⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14130366952230⟩,⟨false,14144165577128⟩⟩, [
        ⟨⟨false,14070776157749⟩,⟨false,14084596607920⟩⟩,
        ⟨⟨true,1230039096010⟩,⟨true,1227638922600⟩⟩,
        ⟨⟨false,118692829987⟩,⟨false,119021998433⟩⟩,
        ⟨⟨true,11817102507⟩,⟨true,11774650216⟩⟩, ⟨⟨false,1204914603⟩,⟨false,1210228978⟩⟩,
        ⟨⟨true,125486644⟩,⟨true,124832087⟩⟩, ⟨⟨false,13154754⟩,⟨false,13235056⟩⟩,
        ⟨⟨true,1405979⟩,⟨true,1395632⟩⟩, ⟨⟨false,149519⟩,⟨false,151420⟩⟩,
        ⟨⟨true,16645⟩,⟨true,15741⟩⟩, ⟨⟨false,1464⟩,⟨false,2260⟩⟩, ⟨⟨true,561⟩,⟨false,217⟩⟩], [
        ⟨⟨false,14130366952230⟩,⟨false,14144165577128⟩⟩,
        ⟨⟨true,1235954257407⟩,⟨true,1233550969457⟩⟩,
        ⟨⟨false,119297848935⟩,⟨false,119627853913⟩⟩,
        ⟨⟨true,11879927418⟩,⟨true,11837335243⟩⟩, ⟨⟨false,1211520720⟩,⟨false,1216855378⟩⟩,
        ⟨⟨true,126190446⟩,⟨true,125533150⟩⟩, ⟨⟨false,13230005⟩,⟨false,13310662⟩⟩,
        ⟨⟨true,1414134⟩,⟨true,1403742⟩⟩, ⟨⟨false,150398⟩,⟨false,152310⟩⟩,
        ⟨⟨true,16741⟩,⟨true,15838⟩⟩, ⟨⟨false,1476⟩,⟨false,2270⟩⟩, ⟨⟨true,562⟩,⟨false,215⟩⟩,
        ⟨⟨true,248⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,107987749156⟩,⟨false,117804817262⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,107987749156⟩,⟨false,117804817262⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z61B1
