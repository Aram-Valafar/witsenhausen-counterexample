import Discharge.CalEarly.P3Z69D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z69B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z69D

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

private def midA : Iv := ⟨⟨false,22615581476522⟩,⟨false,22617619207148⟩⟩
private def halfA : Iv := ⟨⟨false,4012943579918⟩,⟨false,4013006744350⟩⟩
private def midB : Iv := ⟨⟨false,30700290142428⟩,⟨false,30701340589957⟩⟩
private def halfB : Iv := ⟨⟨false,4070714638459⟩,⟨false,4071765085988⟩⟩
private def midDiff : Iv := ⟨⟨true,8084708665909⟩,⟨true,8083721382808⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138912794415⟩,⟨true,4138858450026⟩⟩,
    ⟨⟨false,132016547616⟩,⟨false,132017469587⟩⟩, ⟨⟨false,1176658483⟩,⟨false,1176749296⟩⟩,
    ⟨⟨true,13617036⟩,⟨true,13616912⟩⟩, ⟨⟨true,1044865⟩,⟨true,1044774⟩⟩,
    ⟨⟨false,10919⟩,⟨false,10923⟩⟩, ⟨⟨false,1356⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138859346811⟩,⟨false,4138911933504⟩⟩,
    ⟨⟨false,129299321838⟩,⟨false,129335317381⟩⟩, ⟨⟨false,1409191208⟩,⟨false,1409859057⟩⟩,
    ⟨⟨true,11570289⟩,⟨true,11557869⟩⟩, ⟨⟨true,1221162⟩,⟨true,1219912⟩⟩,
    ⟨⟨false,4533⟩,⟨false,4555⟩⟩, ⟨⟨false,1804⟩,⟨false,1813⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1822343192565⟩,⟨false,1822941987432⟩⟩, [
        ⟨⟨false,1810909358624⟩,⟨false,1811513897327⟩⟩,
        ⟨⟨true,203109302800⟩,⟨true,202945014272⟩⟩,
        ⟨⟨false,22774941315⟩,⟨false,22804443709⟩⟩, ⟨⟨true,2563927683⟩,⟨true,2559342522⟩⟩,
        ⟨⟨false,287995666⟩,⟨false,288657522⟩⟩, ⟨⟨true,32542005⟩,⟨true,32450617⟩⟩,
        ⟨⟨false,3661261⟩,⟨false,3673531⟩⟩, ⟨⟨true,415246⟩,⟨true,413606⟩⟩,
        ⟨⟨false,46773⟩,⟨false,47010⟩⟩, ⟨⟨true,5346⟩,⟨true,5274⟩⟩,
        ⟨⟨false,577⟩,⟨false,629⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1822343192565⟩,⟨false,1822941987432⟩⟩,
        ⟨⟨true,204394186840⟩,⟨true,204229905837⟩⟩,
        ⟨⟨false,22919527738⟩,⟨false,22949102531⟩⟩, ⟨⟨true,2580236028⟩,⟨true,2575634294⟩⟩,
        ⟨⟨false,289833819⟩,⟨false,290498512⟩⟩, ⟨⟨true,32750097⟩,⟨true,32658283⟩⟩,
        ⟨⟨false,3684752⟩,⟨false,3697086⟩⟩, ⟨⟨true,417914⟩,⟨true,416266⟩⟩,
        ⟨⟨false,47072⟩,⟨false,47315⟩⟩, ⟨⟨true,5384⟩,⟨true,5312⟩⟩,
        ⟨⟨false,579⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3149801109162⟩,⟨false,3150785675586⟩⟩, [
        ⟨⟨false,3132048325549⟩,⟨false,3133042790707⟩⟩,
        ⟨⟨true,332092740529⟩,⟨true,331820046441⟩⟩,
        ⟨⟨false,35369545717⟩,⟨false,35416686738⟩⟩, ⟨⟨true,3799430093⟩,⟨true,3792411759⟩⟩,
        ⟨⟨false,408935029⟩,⟨false,409906471⟩⟩, ⟨⟨true,44462235⟩,⟨true,44333267⟩⟩,
        ⟨⟨false,4830777⟩,⟨false,4847496⟩⟩, ⟨⟨true,531079⟩,⟨true,528893⟩⟩,
        ⟨⟨false,58140⟩,⟨false,58474⟩⟩, ⟨⟨true,6503⟩,⟨true,6376⟩⟩,
        ⟨⟨false,666⟩,⟨false,766⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3149801109162⟩,⟨false,3150785675586⟩⟩,
        ⟨⟨true,333996231378⟩,⟨true,333723596713⟩⟩,
        ⟨⟨false,35574810628⟩,⟨false,35622054561⟩⟩, ⟨⟨true,3821706907⟩,⟨true,3814665431⟩⟩,
        ⟨⟨false,411359979⟩,⟨false,412335262⟩⟩, ⟨⟨true,44728314⟩,⟨true,44598789⟩⟩,
        ⟨⟨false,4859986⟩,⟨false,4876780⟩⟩, ⟨⟨true,534311⟩,⟨true,532119⟩⟩,
        ⟨⟨false,58494⟩,⟨false,58833⟩⟩, ⟨⟨true,6545⟩,⟨true,6419⟩⟩,
        ⟨⟨false,668⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4108755797388⟩,⟨false,4109982672887⟩⟩, [
        ⟨⟨false,4087696383888⟩,⟨false,4088935981001⟩⟩,
        ⟨⟨true,411443546177⟩,⟨true,411099642430⟩⟩,
        ⟨⟨false,41963327569⟩,⟨false,42020741458⟩⟩, ⟨⟨true,4350456412⟩,⟨true,4342208736⟩⟩,
        ⟨⟨false,454891486⟩,⟨false,455997720⟩⟩, ⟨⟨true,48327059⟩,⟨true,48184015⟩⟩,
        ⟨⟨false,5154186⟩,⟨false,5172362⟩⟩, ⟨⟨true,558461⟩,⟨true,556107⟩⟩,
        ⟨⟨false,60414⟩,⟨false,60808⟩⟩, ⟨⟨true,6723⟩,⟨true,6545⟩⟩,
        ⟨⟨false,658⟩,⟨false,807⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4108755797388⟩,⟨false,4109982672887⟩⟩,
        ⟨⟨true,413622701562⟩,⟨true,413278905121⟩⟩,
        ⟨⟨false,42191638914⟩,⟨false,42249167791⟩⟩, ⟨⟨true,4374666728⟩,⟨true,4366393517⟩⟩,
        ⟨⟨false,457478635⟩,⟨false,458589029⟩⟩, ⟨⟨true,48606833⟩,⟨true,48463188⟩⟩,
        ⟨⟨false,5184547⟩,⟨false,5202800⟩⟩, ⟨⟨true,561793⟩,⟨true,559429⟩⟩,
        ⟨⟨false,60776⟩,⟨false,61173⟩⟩, ⟨⟨true,6766⟩,⟨true,6590⟩⟩,
        ⟨⟨false,660⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4795764348534⟩,⟨false,4797138792433⟩⟩, [
        ⟨⟨false,4773095932288⟩,⟨false,4774484895736⟩⟩,
        ⟨⟨true,458303019818⟩,⟨true,457912417710⟩⟩,
        ⟨⟨false,45172818815⟩,⟨false,45236019409⟩⟩, ⟨⟨true,4571903996⟩,⟨true,4563074429⟩⟩,
        ⟨⟨false,470146159⟩,⟨false,471305697⟩⟩, ⟨⟨true,49389052⟩,⟨true,49241346⟩⟩,
        ⟨⟨false,5227709⟩,⟨false,5246309⟩⟩, ⟨⟨true,563647⟩,⟨true,561219⟩⟩,
        ⟨⟨false,60749⟩,⟨false,61195⟩⟩, ⟨⟨true,6772⟩,⟨true,6546⟩⟩,
        ⟨⟨false,642⟩,⟨false,839⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4795764348534⟩,⟨false,4797138792433⟩⟩,
        ⟨⟨true,460592870443⟩,⟨true,460202406786⟩⟩,
        ⟨⟨false,45408777821⟩,⟨false,45472097836⟩⟩, ⟨⟨true,4596645175⟩,⟨true,4587789294⟩⟩,
        ⟨⟨false,472770175⟩,⟨false,473933965⟩⟩, ⟨⟨true,49671407⟩,⟨true,49523094⟩⟩,
        ⟨⟨false,5258251⟩,⟨false,5276928⟩⟩, ⟨⟨true,566991⟩,⟨true,564552⟩⟩,
        ⟨⟨false,61113⟩,⟨false,61561⟩⟩, ⟨⟨true,6815⟩,⟨true,6591⟩⟩,
        ⟨⟨false,644⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5283868980693⟩,⟨false,5285329801333⟩⟩, [
        ⟨⟨false,5260494964477⟩,⟨false,5261971363535⟩⟩,
        ⟨⟨true,484444496411⟩,⟨true,484023250345⟩⟩,
        ⟨⟨false,46580362662⟩,⟨false,46646670324⟩⟩, ⟨⟨true,4648490962⟩,⟨true,4639410899⟩⟩,
        ⟨⟨false,474310418⟩,⟨false,475488292⟩⟩, ⟨⟨true,49618781⟩,⟨true,49469774⟩⟩,
        ⟨⟨false,5240295⟩,⟨false,5259010⟩⟩, ⟨⟨true,564374⟩,⟨true,561893⟩⟩,
        ⟨⟨false,60764⟩,⟨false,61258⟩⟩, ⟨⟨true,6804⟩,⟨true,6530⟩⟩,
        ⟨⟨false,626⟩,⟨false,871⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5283868980693⟩,⟨false,5285329801333⟩⟩,
        ⟨⟨true,486772598564⟩,⟨true,486351506830⟩⟩,
        ⟨⟨false,46818409220⟩,⟨false,46884837779⟩⟩, ⟨⟨true,4673346872⟩,⟨true,4664240280⟩⟩,
        ⟨⟨false,476940750⟩,⟨false,478122895⟩⟩, ⟨⟨true,49901488⟩,⟨true,49751870⟩⟩,
        ⟨⟨false,5270851⟩,⟨false,5289649⟩⟩, ⟨⟨true,567721⟩,⟨true,565227⟩⟩,
        ⟨⟨false,61128⟩,⟨false,61624⟩⟩, ⟨⟨true,6847⟩,⟨true,6575⟩⟩,
        ⟨⟨false,628⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5627783447912⟩,⟨false,5629292133070⟩⟩, [
        ⟨⟨false,5604147214901⟩,⟨false,5605672037107⟩⟩,
        ⟨⟨true,497789721701⟩,⟨true,497348291322⟩⟩,
        ⟨⟨false,47103256173⟩,⟨false,47171109253⟩⟩, ⟨⟨true,4669337524⟩,⟨true,4660164805⟩⟩,
        ⟨⟨false,475142991⟩,⟨false,476325919⟩⟩, ⟨⟨true,49652789⟩,⟨true,49503494⟩⟩,
        ⟨⟨false,5241652⟩,⟨false,5260426⟩⟩, ⟨⟨true,564455⟩,⟨true,561925⟩⟩,
        ⟨⟨false,60748⟩,⟨false,61290⟩⟩, ⟨⟨true,6836⟩,⟨true,6514⟩⟩,
        ⟨⟨false,610⟩,⟨false,903⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5627783447912⟩,⟨false,5629292133070⟩⟩,
        ⟨⟨true,500128225134⟩,⟨true,499686955190⟩⟩,
        ⟨⟨false,47341720240⟩,⟨false,47409694641⟩⟩, ⟨⟨true,4694210398⟩,⟨true,4685011102⟩⟩,
        ⟨⟨false,477774014⟩,⟨false,478961219⟩⟩, ⟨⟨true,49935526⟩,⟨true,49785617⟩⟩,
        ⟨⟨false,5272209⟩,⟨false,5291066⟩⟩, ⟨⟨true,567802⟩,⟨true,565259⟩⟩,
        ⟨⟨false,61112⟩,⟨false,61656⟩⟩, ⟨⟨true,6879⟩,⟨true,6559⟩⟩,
        ⟨⟨false,612⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5868095023348⟩,⟨false,5869628084425⟩⟩, [
        ⟨⟨false,5844387631006⟩,⟨false,5845937071059⟩⟩,
        ⟨⟨true,503547121904⟩,⟨true,503092303968⟩⟩,
        ⟨⟨false,47244977786⟩,⟨false,47313494171⟩⟩, ⟨⟨true,4672959010⟩,⟨true,4663760550⟩⟩,
        ⟨⟨false,475236438⟩,⟨false,476420309⟩⟩, ⟨⟨true,49655320⟩,⟨true,49505952⟩⟩,
        ⟨⟨false,5241695⟩,⟨false,5260517⟩⟩, ⟨⟨true,564487⟩,⟨true,561909⟩⟩,
        ⟨⟨false,60732⟩,⟨false,61322⟩⟩, ⟨⟨true,6868⟩,⟨true,6498⟩⟩,
        ⟨⟨false,594⟩,⟨false,935⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5868095023348⟩,⟨false,5869628084425⟩⟩,
        ⟨⟨true,505887429254⟩,⟨true,505432773141⟩⟩,
        ⟨⟨false,47483488773⟩,⟨false,47552126573⟩⟩, ⟨⟨true,4697833133⟩,⟨true,4688608091⟩⟩,
        ⟨⟨false,477867493⟩,⟨false,479055644⟩⟩, ⟨⟨true,49938059⟩,⟨true,49788077⟩⟩,
        ⟨⟨false,5272252⟩,⟨false,5291157⟩⟩, ⟨⟨true,567834⟩,⟨true,565243⟩⟩,
        ⟨⟨false,61096⟩,⟨false,61688⟩⟩, ⟨⟨true,6911⟩,⟨true,6543⟩⟩,
        ⟨⟨false,596⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6034622409023⟩,⟨false,6036166084657⟩⟩, [
        ⟨⟨false,6010906699740⟩,⟨false,6012466811263⟩⟩,
        ⟨⟨true,505050802198⟩,⟨true,504587017049⟩⟩,
        ⟨⟨false,47261461105⟩,⟨false,47330163526⟩⟩, ⟨⟨true,4673163664⟩,⟨true,4663961789⟩⟩,
        ⟨⟨false,475239023⟩,⟨false,476422992⟩⟩, ⟨⟨true,49655383⟩,⟨true,49505966⟩⟩,
        ⟨⟨false,5241679⟩,⟨false,5260549⟩⟩, ⟨⟨true,564519⟩,⟨true,561893⟩⟩,
        ⟨⟨false,60716⟩,⟨false,61354⟩⟩, ⟨⟨true,6900⟩,⟨true,6482⟩⟩,
        ⟨⟨false,578⟩,⟨false,967⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6034622409023⟩,⟨false,6036166084657⟩⟩,
        ⟨⟨true,507391211021⟩,⟨true,506927587699⟩⟩,
        ⟨⟨false,47499973399⟩,⟨false,47568797250⟩⟩, ⟨⟨true,4698037805⟩,⟨true,4688809348⟩⟩,
        ⟨⟨false,477870079⟩,⟨false,479058328⟩⟩, ⟨⟨true,49938122⟩,⟨true,49788091⟩⟩,
        ⟨⟨false,5272236⟩,⟨false,5291189⟩⟩, ⟨⟨true,567866⟩,⟨true,565227⟩⟩,
        ⟨⟨false,61080⟩,⟨false,61720⟩⟩, ⟨⟨true,6943⟩,⟨true,6527⟩⟩,
        ⟨⟨false,580⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6149061729430⟩,⟨false,6150612657458⟩⟩, [
        ⟨⟨false,6125342880070⟩,⟨false,6126910272875⟩⟩,
        ⟨⟨true,504367475228⟩,⟨true,503897599399⟩⟩,
        ⟨⟨false,47267671200⟩,⟨false,47336455649⟩⟩, ⟨⟨true,4673099958⟩,⟨true,4663896838⟩⟩,
        ⟨⟨false,475239706⟩,⟨false,476423735⟩⟩, ⟨⟨true,49655396⟩,⟨true,49505931⟩⟩,
        ⟨⟨false,5241663⟩,⟨false,5260581⟩⟩, ⟨⟨true,564536⟩,⟨true,561862⟩⟩,
        ⟨⟨false,60700⟩,⟨false,61386⟩⟩, ⟨⟨true,6917⟩,⟨true,6451⟩⟩,
        ⟨⟨false,562⟩,⟨false,999⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6149061729430⟩,⟨false,6150612657458⟩⟩,
        ⟨⟨true,506707851743⟩,⟨true,506238138027⟩⟩,
        ⟨⟨false,47506183848⟩,⟨false,47575089726⟩⟩, ⟨⟨true,4697974094⟩,⟨true,4688744393⟩⟩,
        ⟨⟨false,477870762⟩,⟨false,479059071⟩⟩, ⟨⟨true,49938135⟩,⟨true,49788056⟩⟩,
        ⟨⟨false,5272220⟩,⟨false,5291221⟩⟩, ⟨⟨true,567883⟩,⟨true,565196⟩⟩,
        ⟨⟨false,61064⟩,⟨false,61752⟩⟩, ⟨⟨true,6960⟩,⟨true,6496⟩⟩,
        ⟨⟨false,564⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6227052353749⟩,⟨false,6228611505804⟩⟩, [
        ⟨⟨false,6203315427961⟩,⟨false,6204891125241⟩⟩,
        ⟨⟨true,502726999977⟩,⟨true,502252923549⟩⟩,
        ⟨⟨false,47303654765⟩,⟨false,47372607209⟩⟩, ⟨⟨true,4672280466⟩,⟨true,4663071477⟩⟩,
        ⟨⟨false,475258981⟩,⟨false,476443225⟩⟩, ⟨⟨true,49654953⟩,⟨true,49505436⟩⟩,
        ⟨⟨false,5241653⟩,⟨false,5260619⟩⟩, ⟨⟨true,564552⟩,⟨true,561830⟩⟩,
        ⟨⟨false,60684⟩,⟨false,61418⟩⟩, ⟨⟨true,6933⟩,⟨true,6419⟩⟩,
        ⟨⟨false,546⟩,⟨false,1031⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6227052353749⟩,⟨false,6228611505804⟩⟩,
        ⟨⟨true,505066964688⟩,⟨true,504593051442⟩⟩,
        ⟨⟨false,47542177109⟩,⟨false,47611250980⟩⟩, ⟨⟨true,4697154369⟩,⟨true,4687918797⟩⟩,
        ⟨⟨false,477890045⟩,⟨false,479078565⟩⟩, ⟨⟨true,49937691⟩,⟨true,49787561⟩⟩,
        ⟨⟨false,5272210⟩,⟨false,5291259⟩⟩, ⟨⟨true,567899⟩,⟨true,565164⟩⟩,
        ⟨⟨false,61048⟩,⟨false,61784⟩⟩, ⟨⟨true,6976⟩,⟨true,6464⟩⟩,
        ⟨⟨false,548⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6279762739257⟩,⟨false,6281329683746⟩⟩, [
        ⟨⟨false,6255990741452⟩,⟨false,6257574324598⟩⟩,
        ⟨⟨true,500821564112⟩,⟨true,500344554032⟩⟩,
        ⟨⟨false,47373580135⟩,⟨false,47442733835⟩⟩, ⟨⟨true,4669678183⟩,⟨true,4660458208⟩⟩,
        ⟨⟨false,475357108⟩,⟨false,476541948⟩⟩, ⟨⟨true,49651228⟩,⟨true,49501636⟩⟩,
        ⟨⟨false,5241774⟩,⟨false,5260788⟩⟩, ⟨⟨true,564568⟩,⟨true,561798⟩⟩,
        ⟨⟨false,60668⟩,⟨false,61450⟩⟩, ⟨⟨true,6949⟩,⟨true,6387⟩⟩,
        ⟨⟨false,530⟩,⟨false,1063⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6279762739257⟩,⟨false,6281329683746⟩⟩,
        ⟨⟨true,503160223609⟩,⟨true,502683378424⟩⟩,
        ⟨⟨false,47612151718⟩,⟨false,47681426829⟩⟩, ⟨⟨true,4694550208⟩,⟨true,4685303643⟩⟩,
        ⟨⟨false,477988244⟩,⟨false,479177363⟩⟩, ⟨⟨true,49933963⟩,⟨true,49783760⟩⟩,
        ⟨⟨false,5272331⟩,⟨false,5291428⟩⟩, ⟨⟨true,567915⟩,⟨true,565132⟩⟩,
        ⟨⟨false,61032⟩,⟨false,61816⟩⟩, ⟨⟨true,6992⟩,⟨true,6432⟩⟩,
        ⟨⟨false,532⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6315092171326⟩,⟨false,6316665847186⟩⟩, [
        ⟨⟨false,6291273154024⟩,⟨false,6292863554754⟩⟩,
        ⟨⟨true,499009006488⟩,⟨true,498529925257⟩⟩,
        ⟨⟨false,47467368978⟩,⟨false,47536721994⟩⟩, ⟨⟨true,4664790239⟩,⟨true,4655555351⟩⟩,
        ⟨⟨false,475613624⟩,⟨false,476799527⟩⟩, ⟨⟨true,49637696⟩,⟨true,49487990⟩⟩,
        ⟨⟨false,5242471⟩,⟨false,5261537⟩⟩, ⟨⟨true,564553⟩,⟨true,561735⟩⟩,
        ⟨⟨false,60652⟩,⟨false,61482⟩⟩, ⟨⟨true,6965⟩,⟨true,6355⟩⟩,
        ⟨⟨false,514⟩,⟨false,1095⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6315092171326⟩,⟨false,6316665847186⟩⟩,
        ⟨⟨true,501345215595⟩,⟨true,500866301245⟩⟩,
        ⟨⟨false,47706069170⟩,⟨false,47775543604⟩⟩, ⟨⟨true,4689655470⟩,⟨true,4680393988⟩⟩,
        ⟨⟨false,478245122⟩,⟨false,479435302⟩⟩, ⟨⟨true,49920411⟩,⟨true,49770095⟩⟩,
        ⟨⟨false,5273028⟩,⟨false,5292177⟩⟩, ⟨⟨true,567900⟩,⟨true,565069⟩⟩,
        ⟨⟨false,61016⟩,⟨false,61848⟩⟩, ⟨⟨true,7008⟩,⟨true,6400⟩⟩,
        ⟨⟨false,516⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6338575723333⟩,⟨false,6340154883509⟩⟩, [
        ⟨⟨false,6314704319156⟩,⟨false,6316300274727⟩⟩,
        ⟨⟨true,497447617575⟩,⟨true,496967062125⟩⟩,
        ⟨⟨false,47571863633⟩,⟨false,47641396202⟩⟩, ⟨⟨true,4657766664⟩,⟨true,4648514505⟩⟩,
        ⟨⟨false,476087723⟩,⟨false,477275168⟩⟩, ⟨⟨true,49605581⟩,⟨true,49455703⟩⟩,
        ⟨⟨false,5244635⟩,⟨false,5263760⟩⟩, ⟨⟨true,564427⟩,⟨true,561560⟩⟩,
        ⟨⟨false,60638⟩,⟨false,61516⟩⟩, ⟨⟨true,6981⟩,⟨true,6323⟩⟩,
        ⟨⟨false,498⟩,⟨false,1127⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6338575723333⟩,⟨false,6340154883509⟩⟩,
        ⟨⟨true,499780305609⟩,⟨true,499299918929⟩⟩,
        ⟨⟨false,47810801515⟩,⟨false,47880455539⟩⟩, ⟨⟨true,4682615780⟩,⟨true,4673337017⟩⟩,
        ⟨⟨false,478720319⟩,⟨false,479912041⟩⟩, ⟨⟨true,49888219⟩,⟨true,49737730⟩⟩,
        ⟨⟨false,5275196⟩,⟨false,5294404⟩⟩, ⟨⟨true,567773⟩,⟨true,564894⟩⟩,
        ⟨⟨false,61002⟩,⟨false,61882⟩⟩, ⟨⟨true,7024⟩,⟨true,6368⟩⟩,
        ⟨⟨false,500⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6354055959560⟩,⟨false,6355639405545⟩⟩, [
        ⟨⟨false,6330132428184⟩,⟨false,6331732722639⟩⟩,
        ⟨⟨true,496183045826⟩,⟨true,495701425405⟩⟩,
        ⟨⟨false,47675810893⟩,⟨false,47745496503⟩⟩, ⟨⟨true,4649197498⟩,⟨true,4639927441⟩⟩,
        ⟨⟨false,476796172⟩,⟨false,477985544⟩⟩, ⟨⟨true,49546866⟩,⟨true,49396748⟩⟩,
        ⟨⟨false,5249495⟩,⟨false,5268688⟩⟩, ⟨⟨true,564042⟩,⟨true,561125⟩⟩,
        ⟨⟨false,60648⟩,⟨false,61574⟩⟩, ⟨⟨true,6997⟩,⟨true,6291⟩⟩,
        ⟨⟨false,482⟩,⟨false,1159⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6354055959560⟩,⟨false,6355639405545⟩⟩,
        ⟨⟨true,498511436566⟩,⟨true,498029986664⟩⟩,
        ⟨⟨false,47915104051⟩,⟨false,47984911198⟩⟩, ⟨⟨true,4674017152⟩,⟨true,4664720476⟩⟩,
        ⟨⟨false,479431217⟩,⟨false,480624870⟩⟩, ⟨⟨true,49829297⟩,⟨true,49678570⟩⟩,
        ⟨⟨false,5280074⟩,⟨false,5299348⟩⟩, ⟨⟨true,567387⟩,⟨true,564458⟩⟩,
        ⟨⟨false,61012⟩,⟨false,61941⟩⟩, ⟨⟨true,7040⟩,⟨true,6336⟩⟩,
        ⟨⟨false,484⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6364175902082⟩,⟨false,6365762591370⟩⟩, [
        ⟨⟨false,6340204376109⟩,⟨false,6341807951181⟩⟩,
        ⟨⟨true,495202478963⟩,⟨true,494720075959⟩⟩,
        ⟨⟨false,47771470251⟩,⟨false,47841281630⟩⟩, ⟨⟨true,4639846203⟩,⟨true,4630558905⟩⟩,
        ⟨⟨false,477712205⟩,⟨false,478903751⟩⟩, ⟨⟨true,49456971⟩,⟨true,49306549⟩⟩,
        ⟨⟨false,5258317⟩,⟨false,5277588⟩⟩, ⟨⟨true,563193⟩,⟨true,560227⟩⟩,
        ⟨⟨false,60709⟩,⟨false,61684⟩⟩, ⟨⟨true,7013⟩,⟨true,6259⟩⟩,
        ⟨⟨false,466⟩,⟨false,1191⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6364175902082⟩,⟨false,6365762591370⟩⟩,
        ⟨⟨true,497526177832⟩,⟨true,497043946627⟩⟩,
        ⟨⟨false,48011223015⟩,⟨false,48081156057⟩⟩, ⟨⟨true,4664620740⟩,⟨true,4655306787⟩⟩,
        ⟨⟨false,480351688⟩,⟨false,481547518⟩⟩, ⟨⟨true,49738964⟩,⟨true,49587934⟩⟩,
        ⟨⟨false,5288938⟩,⟨false,5308287⟩⟩, ⟨⟨true,566536⟩,⟨true,563556⟩⟩,
        ⟨⟨false,61074⟩,⟨false,62052⟩⟩, ⟨⟨true,7056⟩,⟨true,6304⟩⟩,
        ⟨⟨false,468⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6370736828584⟩,⟨false,6372325908846⟩⟩, [
        ⟨⟨false,6346723586164⟩,⟨false,6348329576788⟩⟩,
        ⟨⟨true,494467051034⟩,⟨true,493984075434⟩⟩,
        ⟨⟨false,47854561048⟩,⟨false,47924472980⟩⟩, ⟨⟨true,4630443936⟩,⟨true,4621140904⟩⟩,
        ⟨⟨false,478777771⟩,⟨false,479971620⟩⟩, ⟨⟨true,49336042⟩,⟨true,49185264⟩⟩,
        ⟨⟨false,5272043⟩,⟨false,5291404⟩⟩, ⟨⟨true,561653⟩,⟨true,558633⟩⟩,
        ⟨⟨false,60863⟩,⟨false,61887⟩⟩, ⟨⟨true,7017⟩,⟨true,6215⟩⟩,
        ⟨⟨false,450⟩,⟨false,1223⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6370736828584⟩,⟨false,6372325908846⟩⟩,
        ⟨⟨true,496786029293⟩,⟨true,496303226239⟩⟩,
        ⟨⟨false,48094848807⟩,⟨false,48164882580⟩⟩, ⟨⟨true,4655157746⟩,⟨true,4645828010⟩⟩,
        ⟨⟨false,481424160⟩,⟨false,482622298⟩⟩, ⟨⟨true,49617247⟩,⟨true,49465862⟩⟩,
        ⟨⟨false,5302754⟩,⟨false,5322191⟩⟩, ⟨⟨true,564982⟩,⟨true,561951⟩⟩,
        ⟨⟨false,61230⟩,⟨false,62256⟩⟩, ⟨⟨true,7059⟩,⟨true,6259⟩⟩,
        ⟨⟨false,452⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5254373885877⟩,⟨false,5260702278958⟩⟩, [
        ⟨⟨false,5222712618297⟩,⟨false,5229045646925⟩⟩,
        ⟨⟨true,574537224665⟩,⟨true,573405072989⟩⟩,
        ⟨⟨false,63039326418⟩,⟨false,63212487869⟩⟩, ⟨⟨true,6964192912⟩,⟨true,6939695426⟩⟩,
        ⟨⟨false,764964709⟩,⟨false,768272488⟩⟩, ⟨⟨true,84865075⟩,⟨true,84431985⟩⟩,
        ⟨⟨false,9331004⟩,⟨false,9386514⟩⟩, ⟨⟨true,1039529⟩,⟨true,1032502⟩⟩,
        ⟨⟨false,114377⟩,⟨false,115284⟩⟩, ⟨⟨true,12820⟩,⟨true,12667⟩⟩,
        ⟨⟨false,1383⟩,⟨false,1448⟩⟩, ⟨⟨true,185⟩,⟨true,130⟩⟩], [
        ⟨⟨false,5254373885877⟩,⟨false,5260702278958⟩⟩,
        ⟨⟨true,578024901476⟩,⟨true,576890536285⟩⟩,
        ⟨⟨false,63423533087⟩,⟨false,63597242842⟩⟩, ⟨⟨true,7006694124⟩,⟨true,6982102080⟩⟩,
        ⟨⟨false,769651327⟩,⟨false,772973368⟩⟩, ⟨⟨true,85385682⟩,⟨true,84950585⟩⟩,
        ⟨⟨false,9388463⟩,⟨false,9444244⟩⟩, ⟨⟨true,1045940⟩,⟨true,1038876⟩⟩,
        ⟨⟨false,115084⟩,⟨false,115996⟩⟩, ⟨⟨true,12898⟩,⟨true,12747⟩⟩,
        ⟨⟨false,1391⟩,⟨false,1456⟩⟩, ⟨⟨true,185⟩,⟨true,132⟩⟩, ⟨⟨true,9⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8582782332180⟩,⟨false,8592625057556⟩⟩, [
        ⟨⟨false,8535871840812⟩,⟨false,8545725298154⟩⟩,
        ⟨⟨true,892114758220⟩,⟨true,890382815551⟩⟩,
        ⟨⟨false,93419741621⟩,⟨false,93676013222⟩⟩, ⟨⟨true,9891613782⟩,⟨true,9856635663⟩⟩,
        ⟨⟨false,1045520458⟩,⟨false,1050080804⟩⟩, ⟨⟨true,112040345⟩,⟨true,111462606⟩⟩,
        ⟨⟨false,11939692⟩,⟨false,12011542⟩⟩, ⟨⟨true,1293533⟩,⟨true,1284667⟩⟩,
        ⟨⟨false,138779⟩,⟨false,139918⟩⟩, ⟨⟨true,15234⟩,⟨true,15009⟩⟩,
        ⟨⟨false,1588⟩,⟨false,1706⟩⟩, ⟨⟨true,234⟩,⟨true,126⟩⟩], [
        ⟨⟨false,8582782332180⟩,⟨false,8592625057556⟩⟩,
        ⟨⟨true,897067250297⟩,⟨true,895332426356⟩⟩,
        ⟨⟨false,93944773313⟩,⟨false,94201779883⟩⟩, ⟨⟨true,9947713106⟩,⟨true,9912610454⟩⟩,
        ⟨⟨false,1051516540⟩,⟨false,1056095209⟩⟩, ⟨⟨true,112688049⟩,⟨true,112107792⟩⟩,
        ⟨⟨false,12009408⟩,⟨false,12081590⟩⟩, ⟨⟨true,1301140⟩,⟨true,1292226⟩⟩,
        ⟨⟨false,139598⟩,⟨false,140745⟩⟩, ⟨⟨true,15324⟩,⟨true,15102⟩⟩,
        ⟨⟨false,1597⟩,⟨false,1715⟩⟩, ⟨⟨true,234⟩,⟨true,128⟩⟩, ⟨⟨true,25⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10673201437344⟩,⟨false,10684940977216⟩⟩, [
        ⟨⟨false,10619335306047⟩,⟨false,10631090395067⟩⟩,
        ⟨⟨true,1062169539174⟩,⟨true,1060125920958⟩⟩,
        ⟨⟨false,107283584382⟩,⟨false,107578371106⟩⟩,
        ⟨⟨true,11030981416⟩,⟨true,10991759315⟩⟩, ⟨⟨false,1138685032⟩,⟨false,1143684998⟩⟩,
        ⟨⟨true,119748691⟩,⟨true,119127100⟩⟩, ⟨⟨false,12571679⟩,⟨false,12647817⟩⟩,
        ⟨⟨true,1346185⟩,⟨true,1336881⟩⟩, ⟨⟨false,143081⟩,⟨false,144304⟩⟩,
        ⟨⟨true,15623⟩,⟨true,15344⟩⟩, ⟨⟨false,1592⟩,⟨false,1760⟩⟩, ⟨⟨true,266⟩,⟨true,110⟩⟩], [
        ⟨⟨false,10673201437344⟩,⟨false,10684940977216⟩⟩,
        ⟨⟨true,1067691691263⟩,⟨true,1065645039497⟩⟩,
        ⟨⟨false,107855358409⟩,⟨false,108150938326⟩⟩,
        ⟨⟨true,11090934813⟩,⟨true,11051579553⟩⟩, ⟨⟨false,1144998206⟩,⟨false,1150017526⟩⟩,
        ⟨⟨true,120422711⟩,⟨true,119798491⟩⟩, ⟨⟨false,12643567⟩,⟨false,12720048⟩⟩,
        ⟨⟨true,1353976⟩,⟨true,1344621⟩⟩, ⟨⟨false,143915⟩,⟨false,145149⟩⟩,
        ⟨⟨true,15713⟩,⟨true,15437⟩⟩, ⟨⟨false,1601⟩,⟨false,1769⟩⟩, ⟨⟨true,266⟩,⟨true,112⟩⟩,
        ⟨⟨true,41⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11974902391536⟩,⟨false,11987629896330⟩⟩, [
        ⟨⟨false,11918084651799⟩,⟨false,11930830819877⟩⟩,
        ⟨⟨true,1149589868929⟩,⟨true,1147386926604⟩⟩,
        ⟨⟨false,113168328322⟩,⟨false,113480268084⟩⟩,
        ⟨⟨true,11430889144⟩,⟨true,11390061697⟩⟩, ⟨⟨false,1165739297⟩,⟨false,1170879243⟩⟩,
        ⟨⟨true,121604364⟩,⟨true,120971041⟩⟩, ⟨⟨false,12697762⟩,⟨false,12774884⟩⟩,
        ⟨⟨true,1354931⟩,⟨true,1345512⟩⟩, ⟨⟨false,143655⟩,⟨false,144928⟩⟩,
        ⟨⟨true,15690⟩,⟨true,15361⟩⟩, ⟨⟨false,1576⟩,⟨false,1792⟩⟩, ⟨⟨true,298⟩,⟨true,94⟩⟩], [
        ⟨⟨false,11974902391536⟩,⟨false,11987629896330⟩⟩,
        ⟨⟨true,1155311810781⟩,⟨true,1153105822585⟩⟩,
        ⟨⟨false,113753672109⟩,⟨false,114066421396⟩⟩,
        ⟨⟨true,11491769621⟩,⟨true,11450806829⟩⟩, ⟨⟨false,1172115720⟩,⟨false,1177275243⟩⟩,
        ⟨⟨true,122282743⟩,⟨true,121646771⟩⟩, ⟨⟨false,12769946⟩,⟨false,12847414⟩⟩,
        ⟨⟨true,1362743⟩,⟨true,1353273⟩⟩, ⟨⟨false,144490⟩,⟨false,145774⟩⟩,
        ⟨⟨true,15780⟩,⟨true,15455⟩⟩, ⟨⟨false,1585⟩,⟨false,1801⟩⟩, ⟨⟨true,298⟩,⟨true,96⟩⟩,
        ⟨⟨true,57⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12778558381665⟩,⟨false,12791776635259⟩⟩, [
        ⟨⟨false,12720610695479⟩,⟨false,12733849341440⟩⟩,
        ⟨⟨true,1192062263096⟩,⟨true,1189779083843⟩⟩,
        ⟨⟨false,115421251200⟩,⟨false,115740427082⟩⟩,
        ⟨⟨true,11551876452⟩,⟨true,11510498406⟩⟩, ⟨⟨false,1172214085⟩,⟨false,1177392734⟩⟩,
        ⟨⟨true,121956955⟩,⟨true,121321005⟩⟩, ⟨⟨false,12716759⟩,⟨false,12794083⟩⟩,
        ⟨⟨true,1356006⟩,⟨true,1346526⟩⟩, ⟨⟨false,143687⟩,⟨false,145009⟩⟩,
        ⟨⟨true,15722⟩,⟨true,15345⟩⟩, ⟨⟨false,1560⟩,⟨false,1824⟩⟩, ⟨⟨true,330⟩,⟨true,78⟩⟩], [
        ⟨⟨false,12778558381665⟩,⟨false,12791776635259⟩⟩,
        ⟨⟨true,1197844599808⟩,⟨true,1195558384590⟩⟩,
        ⟨⟨false,116009842421⟩,⟨false,116329831858⟩⟩,
        ⟨⟨true,11612932933⟩,⟨true,11571419067⟩⟩, ⟨⟨false,1178600045⟩,⟨false,1183798311⟩⟩,
        ⟨⟨true,122635858⟩,⟨true,121997254⟩⟩, ⟨⟨false,12788975⟩,⟨false,12866642⟩⟩,
        ⟨⟨true,1363818⟩,⟨true,1354290⟩⟩, ⟨⟨false,144522⟩,⟨false,145855⟩⟩,
        ⟨⟨true,15812⟩,⟨true,15439⟩⟩, ⟨⟨false,1569⟩,⟨false,1833⟩⟩, ⟨⟨true,330⟩,⟨true,80⟩⟩,
        ⟨⟨true,73⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13270496248555⟩,⟨false,13283941964755⟩⟩, [
        ⟨⟨false,13212181101098⟩,⟨false,13225648031054⟩⟩,
        ⟨⟨true,1210967153315⟩,⟨true,1208643905550⟩⟩,
        ⟨⟨false,116153656422⟩,⟨false,116475652684⟩⟩,
        ⟨⟨true,11580787380⟩,⟨true,11539247011⟩⟩, ⟨⟨false,1173354172⟩,⟨false,1178541415⟩⟩,
        ⟨⟨true,122003048⟩,⟨true,121366634⟩⟩, ⟨⟨false,12718579⟩,⟨false,12795969⟩⟩,
        ⟨⟨true,1356106⟩,⟨true,1346577⟩⟩, ⟨⟨false,143671⟩,⟨false,145041⟩⟩,
        ⟨⟨true,15754⟩,⟨true,15329⟩⟩, ⟨⟨false,1544⟩,⟨false,1856⟩⟩, ⟨⟨true,362⟩,⟨true,62⟩⟩], [
        ⟨⟨false,13270496248555⟩,⟨false,13283941964755⟩⟩,
        ⟨⟨true,1216763907615⟩,⟨true,1214437629862⟩⟩,
        ⟨⟨false,116742819647⟩,⟨false,117065630301⟩⟩,
        ⟨⟨true,11641866839⟩,⟨true,11600190574⟩⟩, ⟨⟨false,1179741058⟩,⟨false,1184947923⟩⟩,
        ⟨⟨true,122681991⟩,⟨true,122042923⟩⟩, ⟨⟨false,12790797⟩,⟨false,12868531⟩⟩,
        ⟨⟨true,1363918⟩,⟨true,1354341⟩⟩, ⟨⟨false,144506⟩,⟨false,145887⟩⟩,
        ⟨⟨true,15844⟩,⟨true,15423⟩⟩, ⟨⟨false,1553⟩,⟨false,1865⟩⟩, ⟨⟨true,362⟩,⟨true,64⟩⟩,
        ⟨⟨true,89⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13569056112874⟩,⟨false,13582595632475⟩⟩, [
        ⟨⟨false,13510653090298⟩,⟨false,13524214133936⟩⟩,
        ⟨⟨true,1218105359976⟩,⟨true,1215762026032⟩⟩,
        ⟨⟨false,116328591076⟩,⟨false,116651540816⟩⟩,
        ⟨⟨true,11585238636⟩,⟨true,11543662027⟩⟩, ⟨⟨false,1173468170⟩,⟨false,1178656708⟩⟩,
        ⟨⟨true,122006112⟩,⟨true,121369618⟩⟩, ⟨⟨false,12718636⟩,⟨false,12796076⟩⟩,
        ⟨⟨true,1356138⟩,⟨true,1346561⟩⟩, ⟨⟨false,143655⟩,⟨false,145073⟩⟩,
        ⟨⟨true,15786⟩,⟨true,15313⟩⟩, ⟨⟨false,1528⟩,⟨false,1888⟩⟩, ⟨⟨true,394⟩,⟨true,46⟩⟩], [
        ⟨⟨false,13569056112874⟩,⟨false,13582595632475⟩⟩,
        ⟨⟨true,1223904330491⟩,⟨true,1221557967995⟩⟩,
        ⟨⟨false,116917811570⟩,⟨false,117241575828⟩⟩,
        ⟨⟨true,11646319611⟩,⟨true,11604607096⟩⟩, ⟨⟨false,1179855095⟩,⟨false,1185063256⟩⟩,
        ⟨⟨true,122685055⟩,⟨true,122045907⟩⟩, ⟨⟨false,12790854⟩,⟨false,12868638⟩⟩,
        ⟨⟨true,1363950⟩,⟨true,1354325⟩⟩, ⟨⟨false,144490⟩,⟨false,145919⟩⟩,
        ⟨⟨true,15876⟩,⟨true,15407⟩⟩, ⟨⟨false,1537⟩,⟨false,1897⟩⟩, ⟨⟨true,394⟩,⟨true,48⟩⟩,
        ⟨⟨true,105⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13748708791987⟩,⟨false,13762278145034⟩⟩, [
        ⟨⟨false,13690296440161⟩,⟨false,13703887381006⟩⟩,
        ⟨⟨true,1219775475501⟩,⟨true,1217421836288⟩⟩,
        ⟨⟨false,116347076541⟩,⟨false,116670243406⟩⟩,
        ⟨⟨true,11585469208⟩,⟨true,11543888598⟩⟩, ⟨⟨false,1173471085⟩,⟨false,1178659732⟩⟩,
        ⟨⟨true,122006179⟩,⟨true,121369636⟩⟩, ⟨⟨false,12718620⟩,⟨false,12796108⟩⟩,
        ⟨⟨true,1356170⟩,⟨true,1346545⟩⟩, ⟨⟨false,143639⟩,⟨false,145105⟩⟩,
        ⟨⟨true,15818⟩,⟨true,15297⟩⟩, ⟨⟨false,1512⟩,⟨false,1920⟩⟩, ⟨⟨true,426⟩,⟨true,30⟩⟩], [
        ⟨⟨false,13748708791987⟩,⟨false,13762278145034⟩⟩,
        ⟨⟨true,1225574560309⟩,⟨true,1223217892536⟩⟩,
        ⟨⟨false,116936298511⟩,⟨false,117260279908⟩⟩,
        ⟨⟨true,11646550203⟩,⟨true,11604833688⟩⟩, ⟨⟨false,1179858011⟩,⟨false,1185066280⟩⟩,
        ⟨⟨true,122685122⟩,⟨true,122045925⟩⟩, ⟨⟨false,12790838⟩,⟨false,12868670⟩⟩,
        ⟨⟨true,1363982⟩,⟨true,1354309⟩⟩, ⟨⟨false,144474⟩,⟨false,145951⟩⟩,
        ⟨⟨true,15908⟩,⟨true,15391⟩⟩, ⟨⟨false,1521⟩,⟨false,1929⟩⟩, ⟨⟨true,426⟩,⟨true,32⟩⟩,
        ⟨⟨true,121⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13855882177343⟩,⟨false,13869468328462⟩⟩, [
        ⟨⟨false,13797467282054⟩,⟨false,13811075046838⟩⟩,
        ⟨⟨true,1219197090063⟩,⟨true,1216837501111⟩⟩,
        ⟨⟨false,116352101354⟩,⟨false,116675340500⟩⟩,
        ⟨⟨true,11585420106⟩,⟨true,11543838458⟩⟩, ⟨⟨false,1173471583⟩,⟨false,1178660287⟩⟩,
        ⟨⟨true,122006194⟩,⟨true,121369603⟩⟩, ⟨⟨false,12718604⟩,⟨false,12796140⟩⟩,
        ⟨⟨true,1356187⟩,⟨true,1346514⟩⟩, ⟨⟨false,143623⟩,⟨false,145137⟩⟩,
        ⟨⟨true,15835⟩,⟨true,15266⟩⟩, ⟨⟨false,1496⟩,⟨false,1952⟩⟩, ⟨⟨true,443⟩,⟨false,1⟩⟩], [
        ⟨⟨false,13855882177343⟩,⟨false,13869468328462⟩⟩,
        ⟨⟨true,1224996149951⟩,⟨true,1222633532660⟩⟩,
        ⟨⟨false,116941323583⟩,⟨false,117265377265⟩⟩,
        ⟨⟨true,11646501099⟩,⟨true,11604783545⟩⟩, ⟨⟨false,1179858509⟩,⟨false,1185066835⟩⟩,
        ⟨⟨true,122685137⟩,⟨true,122045892⟩⟩, ⟨⟨false,12790822⟩,⟨false,12868702⟩⟩,
        ⟨⟨true,1363999⟩,⟨true,1354278⟩⟩, ⟨⟨false,144458⟩,⟨false,145983⟩⟩,
        ⟨⟨true,15925⟩,⟨true,15360⟩⟩, ⟨⟨false,1505⟩,⟨false,1961⟩⟩, ⟨⟨true,443⟩,⟨true,1⟩⟩,
        ⟨⟨true,137⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13919266949284⟩,⟨false,13932873064981⟩⟩, [
        ⟨⟨false,13860838522826⟩,⟨false,13874466320047⟩⟩,
        ⟨⟨true,1217919037397⟩,⟨true,1215555482272⟩⟩,
        ⟨⟨false,116379017880⟩,⟨false,116702406242⟩⟩,
        ⟨⟨true,11584830493⟩,⟨true,11543243981⟩⟩, ⟨⟨false,1173484938⟩,⟨false,1178673822⟩⟩,
        ⟨⟨true,122005906⟩,⟨true,121369262⟩⟩, ⟨⟨false,12718590⟩,⟨false,12796175⟩⟩,
        ⟨⟨true,1356203⟩,⟨true,1346482⟩⟩, ⟨⟨false,143607⟩,⟨false,145169⟩⟩,
        ⟨⟨true,15851⟩,⟨true,15234⟩⟩, ⟨⟨false,1480⟩,⟨false,1984⟩⟩, ⟨⟨true,459⟩,⟨false,33⟩⟩], [
        ⟨⟨false,13919266949284⟩,⟨false,13932873064981⟩⟩,
        ⟨⟨true,1223717800836⟩,⟨true,1221351218151⟩⟩,
        ⟨⟨false,116968246835⟩,⟨false,117292449725⟩⟩,
        ⟨⟨true,11645911329⟩,⟨true,11604188910⟩⟩, ⟨⟨false,1179871867⟩,⟨false,1185080374⟩⟩,
        ⟨⟨true,122684849⟩,⟨true,122045551⟩⟩, ⟨⟨false,12790808⟩,⟨false,12868737⟩⟩,
        ⟨⟨true,1364015⟩,⟨true,1354246⟩⟩, ⟨⟨false,144442⟩,⟨false,146015⟩⟩,
        ⟨⟨true,15941⟩,⟨true,15328⟩⟩, ⟨⟨false,1489⟩,⟨false,1993⟩⟩, ⟨⟨true,459⟩,⟨false,31⟩⟩,
        ⟨⟨true,153⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13956434423939⟩,⟨false,13970058294735⟩⟩, [
        ⟨⟨false,13897982800302⟩,⟨false,13911628421942⟩⟩,
        ⟨⟨true,1216618312290⟩,⟨true,1214251996402⟩⟩,
        ⟨⟨false,116425239914⟩,⟨false,116748803777⟩⟩,
        ⟨⟨true,11583164101⟩,⟨true,11541568628⟩⟩, ⟨⟨false,1173545832⟩,⟨false,1178735180⟩⟩,
        ⟨⟨true,122003674⟩,⟨true,121366961⟩⟩, ⟨⟨false,12718649⟩,⟨false,12796283⟩⟩,
        ⟨⟨true,1356219⟩,⟨true,1346450⟩⟩, ⟨⟨false,143591⟩,⟨false,145201⟩⟩,
        ⟨⟨true,15867⟩,⟨true,15202⟩⟩, ⟨⟨false,1464⟩,⟨false,2016⟩⟩, ⟨⟨true,475⟩,⟨false,65⟩⟩], [
        ⟨⟨false,13956434423939⟩,⟨false,13970058294735⟩⟩,
        ⟨⟨true,1222416239493⟩,⟨true,1220046897085⟩⟩,
        ⟨⟨false,117014499437⟩,⟨false,117338877839⟩⟩,
        ⟨⟨true,11644243804⟩,⟨true,11602512423⟩⟩, ⟨⟨false,1179932801⟩,⟨false,1185141776⟩⟩,
        ⟨⟨true,122682615⟩,⟨true,122043249⟩⟩, ⟨⟨false,12790867⟩,⟨false,12868846⟩⟩,
        ⟨⟨true,1364031⟩,⟨true,1354214⟩⟩, ⟨⟨false,144426⟩,⟨false,146047⟩⟩,
        ⟨⟨true,15957⟩,⟨true,15296⟩⟩, ⟨⟨false,1473⟩,⟨false,2025⟩⟩, ⟨⟨true,475⟩,⟨false,63⟩⟩,
        ⟨⟨true,169⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13978042759407⟩,⟨false,13991680566123⟩⟩, [
        ⟨⟨false,13919563932770⟩,⟨false,13933223544384⟩⟩,
        ⟨⟨true,1215540384872⟩,⟨true,1213172105162⟩⟩,
        ⟨⟨false,116479472229⟩,⟨false,116803205043⟩⟩,
        ⟨⟨true,11580415571⟩,⟨true,11538808129⟩⟩, ⟨⟨false,1173686114⟩,⟨false,1178876285⟩⟩,
        ⟨⟨true,121996486⟩,⟨true,121359675⟩⟩, ⟨⟨false,12718997⟩,⟨false,12796685⟩⟩,
        ⟨⟨true,1356224⟩,⟨true,1346407⟩⟩, ⟨⟨false,143575⟩,⟨false,145233⟩⟩,
        ⟨⟨true,15883⟩,⟨true,15170⟩⟩, ⟨⟨false,1448⟩,⟨false,2048⟩⟩, ⟨⟨true,491⟩,⟨false,97⟩⟩], [
        ⟨⟨false,13978042759407⟩,⟨false,13991680566123⟩⟩,
        ⟨⟨true,1221336933471⟩,⟨true,1218965628131⟩⟩,
        ⟨⟨false,117068802128⟩,⟨false,117393349519⟩⟩,
        ⟨⟨true,11641491657⟩,⟨true,11599748301⟩⟩, ⟨⟨false,1180073272⟩,⟨false,1185283066⟩⟩,
        ⟨⟨true,122675416⟩,⟨true,122035954⟩⟩, ⟨⟨false,12791218⟩,⟨false,12869248⟩⟩,
        ⟨⟨true,1364036⟩,⟨true,1354171⟩⟩, ⟨⟨false,144410⟩,⟨false,146079⟩⟩,
        ⟨⟨true,15973⟩,⟨true,15264⟩⟩, ⟨⟨false,1457⟩,⟨false,2057⟩⟩, ⟨⟨true,491⟩,⟨false,95⟩⟩,
        ⟨⟨true,185⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13990498217644⟩,⟨false,14004146196218⟩⟩, [
        ⟨⟨false,13931992974306⟩,⟨false,13945662793338⟩⟩,
        ⟨⟨true,1214733060842⟩,⟨true,1212363356348⟩⟩,
        ⟨⟨false,116532139205⟩,⟨false,116856019915⟩⟩,
        ⟨⟨true,11576964681⟩,⟨true,11535343961⟩⟩, ⟨⟨false,1173913201⟩,⟨false,1179104507⟩⟩,
        ⟨⟨true,121981499⟩,⟨true,121344555⟩⟩, ⟨⟨false,12719968⟩,⟨false,12797713⟩⟩,
        ⟨⟨true,1356182⟩,⟨true,1346316⟩⟩, ⟨⟨false,143559⟩,⟨false,145265⟩⟩,
        ⟨⟨true,15899⟩,⟨true,15138⟩⟩, ⟨⟨false,1432⟩,⟨false,2080⟩⟩, ⟨⟨true,507⟩,⟨false,129⟩⟩], [
        ⟨⟨false,13990498217644⟩,⟨false,14004146196218⟩⟩,
        ⟨⟨true,1220527878503⟩,⟨true,1218155148964⟩⟩,
        ⟨⟨false,117121583014⟩,⟨false,117446278386⟩⟩,
        ⟨⟨true,11638033241⟩,⟨true,11596276591⟩⟩, ⟨⟨false,1180300857⟩,⟨false,1185511788⟩⟩,
        ⟨⟨true,122660395⟩,⟨true,122020800⟩⟩, ⟨⟨false,12792192⟩,⟨false,12870279⟩⟩,
        ⟨⟨true,1363993⟩,⟨true,1354080⟩⟩, ⟨⟨false,144394⟩,⟨false,146111⟩⟩,
        ⟨⟨true,15989⟩,⟨true,15232⟩⟩, ⟨⟨false,1441⟩,⟨false,2089⟩⟩, ⟨⟨true,507⟩,⟨false,127⟩⟩,
        ⟨⟨true,201⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13997616549671⟩,⟨false,14011271595940⟩⟩, [
        ⟨⟨false,13939088435573⟩,⟨false,13952765342185⟩⟩,
        ⟨⟨true,1214165149986⟩,⟨true,1211794416134⟩⟩,
        ⟨⟨false,116577725552⟩,⟨false,116901728268⟩⟩,
        ⟨⟨true,11573294836⟩,⟨true,11531660951⟩⟩, ⟨⟨false,1174209489⟩,⟨false,1179402146⟩⟩,
        ⟨⟨true,121957529⟩,⟨true,121320410⟩⟩, ⟨⟨false,12721892⟩,⟨false,12799698⟩⟩,
        ⟨⟨true,1356047⟩,⟨true,1346131⟩⟩, ⟨⟨false,143547⟩,⟨false,145301⟩⟩,
        ⟨⟨true,15915⟩,⟨true,15106⟩⟩, ⟨⟨false,1416⟩,⟨false,2112⟩⟩, ⟨⟨true,523⟩,⟨false,161⟩⟩], [
        ⟨⟨false,13997616549671⟩,⟨false,14011271595940⟩⟩,
        ⟨⟨true,1219958126415⟩,⟨true,1217584367538⟩⟩,
        ⟨⟨false,117167318020⟩,⟨false,117492135535⟩⟩,
        ⟨⟨true,11634351359⟩,⟨true,11592581524⟩⟩, ⟨⟨false,1180598120⟩,⟨false,1185810407⟩⟩,
        ⟨⟨true,122636345⟩,⟨true,121996577⟩⟩, ⟨⟨false,12794125⟩,⟨false,12872269⟩⟩,
        ⟨⟨true,1363856⟩,⟨true,1353895⟩⟩, ⟨⟨false,144382⟩,⟨false,146147⟩⟩,
        ⟨⟨true,16005⟩,⟨true,15200⟩⟩, ⟨⟨false,1425⟩,⟨false,2121⟩⟩, ⟨⟨true,523⟩,⟨false,159⟩⟩,
        ⟨⟨true,217⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14001650001798⟩,⟨false,14015309781803⟩⟩, [
        ⟨⟨false,13943103584994⟩,⟨false,13956785234232⟩⟩,
        ⟨⟨true,1213782910777⟩,⟨true,1211411447390⟩⟩,
        ⟨⟨false,116614189918⟩,⟨false,116938289433⟩⟩,
        ⟨⟨true,11569809106⟩,⟨true,11528163129⟩⟩, ⟨⟨false,1174543386⟩,⟨false,1179737494⟩⟩,
        ⟨⟨true,121925498⟩,⟨true,121288172⟩⟩, ⟨⟨false,12724952⟩,⟨false,12802823⟩⟩,
        ⟨⟨true,1355773⟩,⟨true,1345808⟩⟩, ⟨⟨false,143552⟩,⟨false,145354⟩⟩,
        ⟨⟨true,15931⟩,⟨true,15074⟩⟩, ⟨⟨false,1400⟩,⟨false,2144⟩⟩, ⟨⟨true,539⟩,⟨false,193⟩⟩], [
        ⟨⟨false,14001650001798⟩,⟨false,14015309781803⟩⟩,
        ⟨⟨true,1219574137535⟩,⟨true,1217199648646⟩⟩,
        ⟨⟨false,117203949993⟩,⟨false,117528864486⟩⟩,
        ⟨⟨true,11630849536⟩,⟨true,11589067582⟩⟩, ⟨⟨false,1180933566⟩,⟨false,1186147307⟩⟩,
        ⟨⟨true,122604164⟩,⟨true,121964189⟩⟩, ⟨⟨false,12797199⟩,⟨false,12875408⟩⟩,
        ⟨⟨true,1363581⟩,⟨true,1353571⟩⟩, ⟨⟨false,144387⟩,⟨false,146200⟩⟩,
        ⟨⟨true,16021⟩,⟨true,15168⟩⟩, ⟨⟨false,1409⟩,⟨false,2153⟩⟩, ⟨⟨true,539⟩,⟨false,191⟩⟩,
        ⟨⟨true,233⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14003915979876⟩,⟨false,14017578839028⟩⟩, [
        ⟨⟨false,13945355745784⟩,⟨false,13959040476292⟩⟩,
        ⟨⟨true,1213534191506⟩,⟨true,1211162222250⟩⟩,
        ⟨⟨false,116641700192⟩,⟨false,116965874341⟩⟩,
        ⟨⟨true,11566761550⟩,⟨true,11525105103⟩⟩, ⟨⟨false,1174881505⟩,⟨false,1180077053⟩⟩,
        ⟨⟨true,121887944⟩,⟨true,121250391⟩⟩, ⟨⟨false,12729110⟩,⟨false,12807053⟩⟩,
        ⟨⟨true,1355330⟩,⟨true,1345315⟩⟩, ⟨⟨false,143579⟩,⟨false,145430⟩⟩,
        ⟨⟨true,15947⟩,⟨true,15042⟩⟩, ⟨⟨false,1384⟩,⟨false,2176⟩⟩, ⟨⟨true,555⟩,⟨false,225⟩⟩], [
        ⟨⟨false,14003915979876⟩,⟨false,14017578839028⟩⟩,
        ⟨⟨true,1219323887563⟩,⟨true,1216948891984⟩⟩,
        ⟨⟨false,117231630103⟩,⟨false,117556619442⟩⟩,
        ⟨⟨true,11627783107⟩,⟨true,11585990645⟩⟩, ⟨⟨false,1181273783⟩,⟨false,1186488973⟩⟩,
        ⟨⟨true,122566379⟩,⟨true,121926172⟩⟩, ⟨⟨false,12801384⟩,⟨false,12879665⟩⟩,
        ⟨⟨true,1363136⟩,⟨true,1353075⟩⟩, ⟨⟨false,144414⟩,⟨false,146277⟩⟩,
        ⟨⟨true,16037⟩,⟨true,15136⟩⟩, ⟨⟨false,1393⟩,⟨false,2185⟩⟩, ⟨⟨true,555⟩,⟨false,223⟩⟩,
        ⟨⟨true,249⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,255243770734⟩,⟨false,265060838839⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,255243770734⟩,⟨false,265060838839⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z69B0
