import Discharge.CalEarly.P3Z7D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z7B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z7D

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

private def midA : Iv := ⟨⟨false,22365179873224⟩,⟨false,22367219829283⟩⟩
private def halfA : Iv := ⟨⟨false,4005205702673⟩,⟨false,4005269159010⟩⟩
private def midB : Iv := ⟨⟨false,30571220402157⟩,⟨false,30572272108355⟩⟩
private def halfB : Iv := ⟨⟨false,4199783120061⟩,⟨false,4200834826259⟩⟩
private def midDiff : Iv := ⟨⟨true,8206040528935⟩,⟨true,8205052279071⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132467637055⟩,⟨true,4132415477504⟩⟩,
    ⟨⟨false,131904148200⟩,⟨false,131905079496⟩⟩, ⟨⟨false,1165504991⟩,⟨false,1165595950⟩⟩,
    ⟨⟨true,13631626⟩,⟨true,13631489⟩⟩, ⟨⟨true,1034294⟩,⟨true,1034200⟩⟩,
    ⟨⟨false,11007⟩,⟨false,11012⟩⟩, ⟨⟨false,1332⟩,⟨false,1336⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132411672202⟩,⟨false,4132471478444⟩⟩,
    ⟨⟨false,133727387641⟩,⟨false,133763427612⟩⟩, ⟨⟨false,1491430149⟩,⟨false,1492105146⟩⟩,
    ⟨⟨true,13105823⟩,⟨true,13092777⟩⟩, ⟨⟨true,1374906⟩,⟨true,1373599⟩⟩,
    ⟨⟨false,6452⟩,⟨false,6477⟩⟩, ⟨⟨false,2174⟩,⟨false,2184⟩⟩, ⟨⟨false,20⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1758339833752⟩,⟨false,1758915032250⟩⟩, [
        ⟨⟨false,1747316831448⟩,⟨false,1747897208399⟩⟩,
        ⟨⟨true,195893946230⟩,⟨true,195739322761⟩⟩,
        ⟨⟨false,21957435557⟩,⟨false,21985056648⟩⟩, ⟨⟨true,2470761055⟩,⟨true,2466478667⟩⟩,
        ⟨⟨false,277433872⟩,⟨false,278051168⟩⟩, ⟨⟨true,31333075⟩,⟨true,31247920⟩⟩,
        ⟨⟨false,3524142⟩,⟨false,3535569⟩⟩, ⟨⟨true,399484⟩,⟨true,397956⟩⟩,
        ⟨⟨false,44985⟩,⟨false,45208⟩⟩, ⟨⟨true,5141⟩,⟨true,5071⟩⟩,
        ⟨⟨false,553⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1758339833752⟩,⟨false,1758915032250⟩⟩,
        ⟨⟨true,197132180876⟩,⟨true,196977546458⟩⟩,
        ⟨⟨false,22096714272⟩,⟨false,22124404664⟩⟩, ⟨⟨true,2486464057⟩,⟨true,2482166034⟩⟩,
        ⟨⟨false,279203115⟩,⟨false,279823078⟩⟩, ⟨⟨true,31533276⟩,⟨true,31447718⟩⟩,
        ⟨⟨false,3546730⟩,⟨false,3558224⟩⟩, ⟨⟨true,402048⟩,⟨true,400513⟩⟩,
        ⟨⟨false,45271⟩,⟨false,45500⟩⟩, ⟨⟨true,5176⟩,⟨true,5105⟩⟩,
        ⟨⟨false,557⟩,⟨false,609⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3045136453398⟩,⟨false,3046083773464⟩⟩, [
        ⟨⟨false,3027992932637⟩,⟨false,3028949224756⟩⟩,
        ⟨⟨true,320876853518⟩,⟨true,320619957915⟩⟩,
        ⟨⟨false,34157050708⟩,⟨false,34201235564⟩⟩, ⟨⟨true,3666986111⟩,⟨true,3660423306⟩⟩,
        ⟨⟨false,394491420⟩,⟨false,395398559⟩⟩, ⟨⟨true,42865121⟩,⟨true,42744803⟩⟩,
        ⟨⟨false,4655264⟩,⟨false,4670850⟩⟩, ⟨⟨true,511455⟩,⟨true,509416⟩⟩,
        ⟨⟨false,55968⟩,⟨false,56287⟩⟩, ⟨⟨true,6258⟩,⟨true,6136⟩⟩,
        ⟨⟨false,635⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3045136453398⟩,⟨false,3046083773464⟩⟩,
        ⟨⟨true,322714052010⟩,⟨true,322457185441⟩⟩,
        ⟨⟨false,34355057836⟩,⟨false,34399341328⟩⟩, ⟨⟨true,3688463438⟩,⟨true,3681878771⟩⟩,
        ⟨⟨false,396828174⟩,⟨false,397738923⟩⟩, ⟨⟨true,43121373⟩,⟨true,43000531⟩⟩,
        ⟨⟨false,4683374⟩,⟨false,4699043⟩⟩, ⟨⟨true,514568⟩,⟨true,512519⟩⟩,
        ⟨⟨false,56310⟩,⟨false,56635⟩⟩, ⟨⟨true,6298⟩,⟨true,6173⟩⟩,
        ⟨⟨false,640⟩,⟨false,743⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3979073603820⟩,⟨false,3980255612536⟩⟩, [
        ⟨⟨false,3958712046317⟩,⟨false,3959905630612⟩⟩,
        ⟨⟨true,398129604653⟩,⟨true,397805372870⟩⟩,
        ⟨⟨false,40574479701⟩,⟨false,40628341777⟩⟩, ⟨⟨true,4203053046⟩,⟨true,4195333839⟩⟩,
        ⟨⟨false,439188316⟩,⟨false,440222165⟩⟩, ⟨⟨true,46622279⟩,⟨true,46488731⟩⟩,
        ⟨⟨false,4969597⟩,⟨false,4986548⟩⟩, ⟨⟨true,538056⟩,⟨true,535857⟩⟩,
        ⟨⟨false,58174⟩,⟨false,58554⟩⟩, ⟨⟨true,6472⟩,⟨true,6299⟩⟩,
        ⟨⟨false,626⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3979073603820⟩,⟨false,3980255612536⟩⟩,
        ⟨⟨true,400234996204⟩,⟨true,399910834560⟩⟩,
        ⟨⟨false,40794900527⟩,⟨false,40848872905⟩⟩, ⟨⟨true,4226410100⟩,⟨true,4218666753⟩⟩,
        ⟨⟨false,441682708⟩,⟨false,442720469⟩⟩, ⟨⟨true,46891835⟩,⟨true,46757724⟩⟩,
        ⟨⟨false,4998826⟩,⟨false,5015864⟩⟩, ⟨⟨true,541265⟩,⟨true,539053⟩⟩,
        ⟨⟨false,58525⟩,⟨false,58911⟩⟩, ⟨⟨true,6513⟩,⟨true,6337⟩⟩,
        ⟨⟨false,631⟩,⟨false,783⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4651316209203⟩,⟨false,4652641702335⟩⟩, [
        ⟨⟨false,4629381178443⟩,⟨false,4630719919493⟩⟩,
        ⟨⟨true,443968131178⟩,⟨true,443599638199⟩⟩,
        ⟨⟨false,43713282608⟩,⟨false,43772614252⟩⟩, ⟨⟨true,4419544237⟩,⟨true,4411275481⟩⟩,
        ⟨⟨false,454098762⟩,⟨false,455182943⟩⟩, ⟨⟨true,47659867⟩,⟨true,47521915⟩⟩,
        ⟨⟨false,5041422⟩,⟨false,5058772⟩⟩, ⟨⟨true,543121⟩,⟨true,540846⟩⟩,
        ⟨⟨false,58501⟩,⟨false,58930⟩⟩, ⟨⟨true,6521⟩,⟨true,6299⟩⟩,
        ⟨⟨false,610⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4651316209203⟩,⟨false,4652641702335⟩⟩,
        ⟨⟨true,446181746532⟩,⟨true,445813351424⟩⟩,
        ⟨⟨false,43941178089⟩,⟨false,44000624339⟩⟩, ⟨⟨true,4443419983⟩,⟨true,4435126346⟩⟩,
        ⟨⟨false,456629169⟩,⟨false,457717343⟩⟩, ⟨⟨true,47931946⟩,⟨true,47793421⟩⟩,
        ⟨⟨false,5070827⟩,⟨false,5088265⟩⟩, ⟨⟨true,546340⟩,⟨true,544056⟩⟩,
        ⟨⟨false,58852⟩,⟨false,59288⟩⟩, ⟨⟨true,6562⟩,⟨true,6337⟩⟩,
        ⟨⟨false,615⟩,⟨false,815⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5131198869995⟩,⟨false,5132608649608⟩⟩, [
        ⟨⟨false,5108570396474⟩,⟨false,5109994416077⟩⟩,
        ⟨⟨true,469664252642⟩,⟨true,469266643620⟩⟩,
        ⟨⟨false,45096676867⟩,⟨false,45158956138⟩⟩, ⟨⟨true,4494796068⟩,⟨true,4486289700⟩⟩,
        ⟨⟨false,458190192⟩,⟨false,459291773⟩⟩, ⟨⟨true,47885494⟩,⟨true,47746310⟩⟩,
        ⟨⟨false,5053780⟩,⟨false,5071243⟩⟩, ⟨⟨true,543836⟩,⟨true,541508⟩⟩,
        ⟨⟨false,58515⟩,⟨false,58992⟩⟩, ⟨⟨true,6553⟩,⟨true,6283⟩⟩,
        ⟨⟨false,594⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5131198869995⟩,⟨false,5132608649608⟩⟩,
        ⟨⟨true,471915455419⟩,⟨true,471517958657⟩⟩,
        ⟨⟨false,45326623241⟩,⟨false,45389018558⟩⟩, ⟨⟨true,4518784505⟩,⟨true,4510253054⟩⟩,
        ⟨⟨false,460726802⟩,⟨false,461832398⟩⟩, ⟨⟨true,48157918⟩,⟨true,48018161⟩⟩,
        ⟨⟨false,5083204⟩,⟨false,5100757⟩⟩, ⟨⟨true,547057⟩,⟨true,544719⟩⟩,
        ⟨⟨false,58866⟩,⟨false,59350⟩⟩, ⟨⟨true,6594⟩,⟨true,6321⟩⟩,
        ⟨⟨false,599⟩,⟨false,847⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5470937337939⟩,⟨false,5472393962297⟩⟩, [
        ⟨⟨false,5448049830189⟩,⟨false,5449521221243⟩⟩,
        ⟨⟨true,482847540391⟩,⟨true,482430700886⟩⟩,
        ⟨⟨false,45613276240⟩,⟨false,45677027802⟩⟩, ⟨⟨true,4515389135⟩,⟨true,4506794426⟩⟩,
        ⟨⟨false,459012783⟩,⟨false,460119194⟩⟩, ⟨⟨true,47919089⟩,⟨true,47779624⟩⟩,
        ⟨⟨false,5055120⟩,⟨false,5072641⟩⟩, ⟨⟨true,543916⟩,⟨true,541539⟩⟩,
        ⟨⟨false,58499⟩,⟨false,59024⟩⟩, ⟨⟨true,6585⟩,⟨true,6267⟩⟩,
        ⟨⟨false,578⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5470937337939⟩,⟨false,5472393962297⟩⟩,
        ⟨⟨true,485109018992⟩,⟨true,484692297324⟩⟩,
        ⟨⟨false,45843635077⟩,⟨false,45907503107⟩⟩, ⟨⟨true,4539394325⟩,⟨true,4530774494⟩⟩,
        ⟨⟨false,461550074⟩,⟨false,462660507⟩⟩, ⟨⟨true,48191539⟩,⟨true,48051505⟩⟩,
        ⟨⟨false,5084545⟩,⟨false,5102156⟩⟩, ⟨⟨true,547137⟩,⟨true,544750⟩⟩,
        ⟨⟨false,58850⟩,⟨false,59382⟩⟩, ⟨⟨true,6626⟩,⟨true,6305⟩⟩,
        ⟨⟨false,583⟩,⟨false,879⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5709473941021⟩,⟨false,5710954461118⟩⟩, [
        ⟨⟨false,5686515734996⟩,⟨false,5688011251112⟩⟩,
        ⟨⟨true,488565215963⟩,⟨true,488135580605⟩⟩,
        ⟨⟨false,45754102515⟩,⟨false,45818489306⟩⟩, ⟨⟨true,4518988455⟩,⟨true,4510369041⟩⟩,
        ⟨⟨false,459105720⟩,⟨false,460213040⟩⟩, ⟨⟨true,47921606⟩,⟨true,47782071⟩⟩,
        ⟨⟨false,5055162⟩,⟨false,5072732⟩⟩, ⟨⟨true,543948⟩,⟨true,541523⟩⟩,
        ⟨⟨false,58483⟩,⟨false,59056⟩⟩, ⟨⟨true,6617⟩,⟨true,6251⟩⟩,
        ⟨⟨false,562⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5709473941021⟩,⟨false,5710954461118⟩⟩,
        ⟨⟨true,490828487723⟩,⟨true,490398971459⟩⟩,
        ⟨⟨false,45984508012⟩,⟨false,46049011353⟩⟩, ⟨⟨true,4542994887⟩,⟨true,4534350346⟩⟩,
        ⟨⟨false,461643044⟩,⟨false,462754386⟩⟩, ⟨⟨true,48194056⟩,⟨true,48053953⟩⟩,
        ⟨⟨false,5084587⟩,⟨false,5102247⟩⟩, ⟨⟨true,547169⟩,⟨true,544734⟩⟩,
        ⟨⟨false,58834⟩,⟨false,59414⟩⟩, ⟨⟨true,6658⟩,⟨true,6289⟩⟩,
        ⟨⟨false,567⟩,⟨false,911⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5875572542784⟩,⟨false,5877063446455⟩⟩, [
        ⟨⟨false,5852606007656⟩,⟨false,5854111961428⟩⟩,
        ⟨⟨true,490068979298⟩,⟨true,489630739988⟩⟩,
        ⟨⟨false,45770616087⟩,⟨false,45835182701⟩⟩, ⟨⟨true,4519193679⟩,⟨true,4510570945⟩⟩,
        ⟨⟨false,459108318⟩,⟨false,460215732⟩⟩, ⟨⟨true,47921669⟩,⟨true,47782086⟩⟩,
        ⟨⟨false,5055146⟩,⟨false,5072764⟩⟩, ⟨⟨true,543980⟩,⟨true,541507⟩⟩,
        ⟨⟨false,58467⟩,⟨false,59088⟩⟩, ⟨⟨true,6649⟩,⟨true,6235⟩⟩,
        ⟨⟨false,546⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5875572542784⟩,⟨false,5877063446455⟩⟩,
        ⟨⟨true,492332352848⟩,⟨true,491894232623⟩⟩,
        ⟨⟨false,46001022902⟩,⟨false,46065706074⟩⟩, ⟨⟨true,4543200127⟩,⟨true,4534552267⟩⟩,
        ⟨⟨false,461645642⟩,⟨false,462757078⟩⟩, ⟨⟨true,48194119⟩,⟨true,48053968⟩⟩,
        ⟨⟨false,5084571⟩,⟨false,5102279⟩⟩, ⟨⟨true,547201⟩,⟨true,544718⟩⟩,
        ⟨⟨false,58818⟩,⟨false,59446⟩⟩, ⟨⟨true,6690⟩,⟨true,6273⟩⟩,
        ⟨⟨false,551⟩,⟨false,943⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5990274142114⟩,⟨false,5991772174312⟩⟩, [
        ⟨⟨false,5967304487910⟩,⟨false,5968817597560⟩⟩,
        ⟨⟨true,489388273724⟩,⟨true,488944162799⟩⟩,
        ⟨⟨false,45776787162⟩,⟨false,45841432914⟩⟩, ⟨⟨true,4519130585⟩,⟨true,4510506649⟩⟩,
        ⟨⟨false,459108989⟩,⟨false,460216467⟩⟩, ⟨⟨true,47921682⟩,⟨true,47782051⟩⟩,
        ⟨⟨false,5055130⟩,⟨false,5072796⟩⟩, ⟨⟨true,543997⟩,⟨true,541476⟩⟩,
        ⟨⟨false,58451⟩,⟨false,59120⟩⟩, ⟨⟨true,6666⟩,⟨true,6204⟩⟩,
        ⟨⟨false,530⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5990274142114⟩,⟨false,5991772174312⟩⟩,
        ⟨⟨true,491651615293⟩,⟨true,491207623719⟩⟩,
        ⟨⟨false,46007194327⟩,⟨false,46071956638⟩⟩, ⟨⟨true,4543137029⟩,⟨true,4534487965⟩⟩,
        ⟨⟨false,461646314⟩,⟨false,462757813⟩⟩, ⟨⟨true,48194132⟩,⟨true,48053933⟩⟩,
        ⟨⟨false,5084555⟩,⟨false,5102311⟩⟩, ⟨⟨true,547218⟩,⟨true,544687⟩⟩,
        ⟨⟨false,58802⟩,⟨false,59478⟩⟩, ⟨⟨true,6707⟩,⟨true,6242⟩⟩,
        ⟨⟨false,535⟩,⟨false,975⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6068827440435⟩,⟨false,6070333651807⟩⟩, [
        ⟨⟨false,6045839666372⟩,⟨false,6047361032690⟩⟩,
        ⟨⟨true,487739875749⟩,⟨true,487291692334⟩⟩,
        ⟨⟨false,45812863428⟩,⟨false,45877671420⟩⟩, ⟨⟨true,4518310754⟩,⟨true,4509681144⟩⟩,
        ⟨⟨false,459128232⟩,⟨false,460235916⟩⟩, ⟨⟨true,47921240⟩,⟨true,47781558⟩⟩,
        ⟨⟨false,5055120⟩,⟨false,5072834⟩⟩, ⟨⟨true,544013⟩,⟨true,541444⟩⟩,
        ⟨⟨false,58435⟩,⟨false,59152⟩⟩, ⟨⟨true,6682⟩,⟨true,6172⟩⟩,
        ⟨⟨false,514⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6068827440435⟩,⟨false,6070333651807⟩⟩,
        ⟨⟨true,490002805410⟩,⟨true,489554742383⟩⟩,
        ⟨⟨false,46043280264⟩,⟨false,46108204822⟩⟩, ⟨⟨true,4542316962⟩,⟨true,4533662226⟩⟩,
        ⟨⟨false,461665562⟩,⟨false,462777268⟩⟩, ⟨⟨true,48193690⟩,⟨true,48053440⟩⟩,
        ⟨⟨false,5084545⟩,⟨false,5102349⟩⟩, ⟨⟨true,547234⟩,⟨true,544655⟩⟩,
        ⟨⟨false,58786⟩,⟨false,59510⟩⟩, ⟨⟨true,6723⟩,⟨true,6210⟩⟩,
        ⟨⟨false,519⟩,⟨false,1007⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6122180577097⟩,⟨false,6123694599765⟩⟩, [
        ⟨⟨false,6099157431189⟩,⟨false,6100686699340⟩⟩,
        ⟨⟨true,485814602863⟩,⟨true,485363556956⟩⟩,
        ⟨⟨false,45883394079⟩,⟨false,45948397616⟩⟩, ⟨⟨true,4515690454⟩,⟨true,4507050181⟩⟩,
        ⟨⟨false,459226867⟩,⟨false,460335138⟩⟩, ⟨⟨true,47917501⟩,⟨true,47777746⟩⟩,
        ⟨⟨false,5055241⟩,⟨false,5073003⟩⟩, ⟨⟨true,544029⟩,⟨true,541412⟩⟩,
        ⟨⟨false,58419⟩,⟨false,59184⟩⟩, ⟨⟨true,6698⟩,⟨true,6140⟩⟩,
        ⟨⟨false,498⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6122180577097⟩,⟨false,6123694599765⟩⟩,
        ⟨⟨true,488076218406⟩,⟨true,487625294551⟩⟩,
        ⟨⟨false,46113860399⟩,⟨false,46178980498⟩⟩, ⟨⟨true,4539694779⟩,⟨true,4531029371⟩⟩,
        ⟨⟨false,461764271⟩,⟨false,462876565⟩⟩, ⟨⟨true,48189947⟩,⟨true,48049627⟩⟩,
        ⟨⟨false,5084666⟩,⟨false,5102519⟩⟩, ⟨⟨true,547250⟩,⟨true,544623⟩⟩,
        ⟨⟨false,58770⟩,⟨false,59542⟩⟩, ⟨⟨true,6739⟩,⟨true,6178⟩⟩,
        ⟨⟨false,503⟩,⟨false,1039⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6158118756164⟩,⟨false,6159639571258⟩⟩, [
        ⟨⟨false,6135047929450⟩,⟨false,6136584073929⟩⟩,
        ⟨⟨true,483973620829⟩,⟨true,483520539758⟩⟩,
        ⟨⟨false,45978509304⟩,⟨false,46043707840⟩⟩, ⟨⟨true,4510740863⟩,⟨true,4502086043⟩⟩,
        ⟨⟨false,459486229⟩,⟨false,460595536⟩⟩, ⟨⟨true,47903838⟩,⟨true,47763972⟩⟩,
        ⟨⟨false,5055942⟩,⟨false,5073759⟩⟩, ⟨⟨true,544014⟩,⟨true,541349⟩⟩,
        ⟨⟨false,58403⟩,⟨false,59216⟩⟩, ⟨⟨true,6714⟩,⟨true,6108⟩⟩,
        ⟨⟨false,482⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6158118756164⟩,⟨false,6159639571258⟩⟩,
        ⟨⟨true,486232755265⟩,⟨true,485779798167⟩⟩,
        ⟨⟨false,46209105650⟩,⟨false,46274420756⟩⟩, ⟨⟨true,4534738327⟩,⟨true,4526058362⟩⟩,
        ⟨⟨false,462023994⟩,⟨false,463137329⟩⟩, ⟨⟨true,48176263⟩,⟨true,48035834⟩⟩,
        ⟨⟨false,5085370⟩,⟨false,5103275⟩⟩, ⟨⟨true,547235⟩,⟨true,544560⟩⟩,
        ⟨⟨false,58754⟩,⟨false,59574⟩⟩, ⟨⟨true,6755⟩,⟨true,6146⟩⟩,
        ⟨⟨false,487⟩,⟨false,1071⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6182126577931⟩,⟨false,6183652960673⟩⟩, [
        ⟨⟨false,6159002347857⟩,⟨false,6160544128843⟩⟩,
        ⟨⟨true,482379607523⟩,⟨true,481925067014⟩⟩,
        ⟨⟨false,46085037965⟩,⟨false,46150413372⟩⟩, ⟨⟨true,4503590570⟩,⟨true,4494918794⟩⟩,
        ⟨⟨false,459968211⟩,⟨false,461079026⟩⟩, ⟨⟨true,47871235⟩,⟨true,47731197⟩⟩,
        ⟨⟨false,5058136⟩,⟨false,5076010⟩⟩, ⟨⟨true,543887⟩,⟨true,541173⟩⟩,
        ⟨⟨false,58389⟩,⟨false,59250⟩⟩, ⟨⟨true,6730⟩,⟨true,6076⟩⟩,
        ⟨⟨false,466⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6182126577931⟩,⟨false,6183652960673⟩⟩,
        ⟨⟨true,484635157576⟩,⟨true,484180742863⟩⟩,
        ⟨⟨false,46315875937⟩,⟨false,46381367954⟩⟩, ⟨⟨true,4527571678⟩,⟨true,4518874742⟩⟩,
        ⟨⟨false,462507087⟩,⟨false,463621933⟩⟩, ⟨⟨true,48143583⟩,⟨true,48002984⟩⟩,
        ⟨⟨false,5087571⟩,⟨false,5105532⟩⟩, ⟨⟨true,547108⟩,⟨true,544384⟩⟩,
        ⟨⟨false,58740⟩,⟨false,59608⟩⟩, ⟨⟨true,6771⟩,⟨true,6114⟩⟩,
        ⟨⟨false,471⟩,⟨false,1103⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6198032176817⟩,⟨false,6199562935627⟩⟩, [
        ⟨⟨false,6174854532320⟩,⟨false,6176400741309⟩⟩,
        ⟨⟨true,481082011963⟩,⟨true,480626410452⟩⟩,
        ⟨⟨false,46191557528⟩,⟨false,46257084740⟩⟩, ⟨⟨true,4494821041⟩,⟨true,4486131564⟩⟩,
        ⟨⟨false,460692262⟩,⟨false,461804977⟩⟩, ⟨⟨true,47811305⟩,⟨true,47671032⟩⟩,
        ⟨⟨false,5063090⟩,⟨false,5081032⟩⟩, ⟨⟨true,543496⟩,⟨true,540732⟩⟩,
        ⟨⟨false,58400⟩,⟨false,59309⟩⟩, ⟨⟨true,6746⟩,⟨true,6044⟩⟩,
        ⟨⟨false,450⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6198032176817⟩,⟨false,6199562935627⟩⟩,
        ⟨⟨true,483333164475⟩,⟨true,482877690441⟩⟩,
        ⟨⟨false,46422758581⟩,⟨false,46488402490⟩⟩, ⟨⟨true,4518772085⟩,⟨true,4510057421⟩⟩,
        ⟨⟨false,463233636⟩,⟨false,464350383⟩⟩, ⟨⟨true,48083444⟩,⟨true,47942611⟩⟩,
        ⟨⟨false,5092543⟩,⟨false,5110571⟩⟩, ⟨⟨true,546715⟩,⟨true,543943⟩⟩,
        ⟨⟨false,58751⟩,⟨false,59667⟩⟩, ⟨⟨true,6787⟩,⟨true,6082⟩⟩,
        ⟨⟨false,455⟩,⟨false,1135⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6208482936727⟩,⟨false,6210017025746⟩⟩, [
        ⟨⟨false,6185255858459⟩,⟨false,6186805434201⟩⟩,
        ⟨⟨true,480070688360⟩,⟨true,479614301213⟩⟩,
        ⟨⟨false,46290089797⟩,⟨false,46355742642⟩⟩, ⟨⟨true,4485201334⟩,⟨true,4476494701⟩⟩,
        ⟨⟨false,461633374⟩,⟨false,462748246⟩⟩, ⟨⟨true,47719066⟩,⟨true,47578493⟩⟩,
        ⟨⟨false,5072127⟩,⟨false,5090149⟩⟩, ⟨⟨true,542627⟩,⟨true,539813⟩⟩,
        ⟨⟨false,58463⟩,⟨false,59422⟩⟩, ⟨⟨true,6762⟩,⟨true,6012⟩⟩,
        ⟨⟨false,434⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6208482936727⟩,⟨false,6210017025746⟩⟩,
        ⟨⟨true,482317014550⟩,⟨true,481860756111⟩⟩,
        ⟨⟨false,46521763009⟩,⟨false,46587532694⟩⟩, ⟨⟨true,4509106090⟩,⟨true,4500374235⟩⟩,
        ⟨⟨false,464179295⟩,⟨false,465298204⟩⟩, ⟨⟨true,47990758⟩,⟨true,47849623⟩⟩,
        ⟨⟨false,5101628⟩,⟨false,5119731⟩⟩, ⟨⟨true,545844⟩,⟨true,543019⟩⟩,
        ⟨⟨false,58816⟩,⟨false,59780⟩⟩, ⟨⟨true,6803⟩,⟨true,6050⟩⟩,
        ⟨⟨false,439⟩,⟨false,1167⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6215292923861⟩,⟨false,6216829481483⟩⟩, [
        ⟨⟨false,6192022656397⟩,⟨false,6193574724774⟩⟩,
        ⟨⟨true,479308298468⟩,⟨true,478851332020⟩⟩,
        ⟨⟨false,46376117597⟩,⟨false,46441871607⟩⟩, ⟨⟨true,4475479053⟩,⟨true,4466756656⟩⟩,
        ⟨⟨false,462733814⟩,⟨false,463850986⟩⟩, ⟨⟨true,47594334⟩,⟨true,47453408⟩⟩,
        ⟨⟨false,5086269⟩,⟨false,5104379⟩⟩, ⟨⟨true,541040⟩,⟨true,538172⟩⟩,
        ⟨⟨false,58624⟩,⟨false,59631⟩⟩, ⟨⟨true,6765⟩,⟨true,5967⟩⟩,
        ⟨⟨false,418⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6215292923861⟩,⟨false,6216829481483⟩⟩,
        ⟨⟨true,481549743585⟩,⟨true,481092906536⟩⟩,
        ⟨⟨false,46608343288⟩,⟨false,46674214323⟩⟩, ⟨⟨true,4499321180⟩,⟨true,4490573507⟩⟩,
        ⟨⟨false,465286844⟩,⟨false,466408062⟩⟩, ⟨⟨true,47865217⟩,⟨true,47723729⟩⟩,
        ⟨⟨false,5115861⟩,⟨false,5134051⟩⟩, ⟨⟨true,544247⟩,⟨true,541370⟩⟩,
        ⟨⟨false,58978⟩,⟨false,59990⟩⟩, ⟨⟨true,6806⟩,⟨true,6005⟩⟩,
        ⟨⟨false,423⟩,⟨false,1199⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5754541351110⟩,⟨false,5761497299093⟩⟩, [
        ⟨⟨false,5717497275635⟩,⟨false,5724460982857⟩⟩,
        ⟨⟨true,650168896105⟩,⟨true,648861120712⟩⟩,
        ⟨⟨false,73736295495⟩,⟨false,73944494480⟩⟩, ⟨⟨true,8421078815⟩,⟨true,8390518022⟩⟩,
        ⟨⟨false,956020945⟩,⟨false,960296126⟩⟩, ⟨⟨true,109650536⟩,⟨true,109071090⟩⟩,
        ⟨⟨false,12459676⟩,⟨false,12536511⟩⟩, ⟨⟨true,1435152⟩,⟨true,1425102⟩⟩,
        ⟨⟨false,163185⟩,⟨false,164514⟩⟩, ⟨⟨true,18898⟩,⟨true,18693⟩⟩,
        ⟨⟨false,2122⟩,⟨false,2196⟩⟩, ⟨⟨true,279⟩,⟨true,220⟩⟩], [
        ⟨⟨false,5754541351110⟩,⟨false,5761497299093⟩⟩,
        ⟨⟨true,654386769718⟩,⟨true,653076433245⟩⟩,
        ⟨⟨false,74216594840⟩,⟨false,74425483098⟩⟩, ⟨⟨true,8476000524⟩,⟨true,8445315163⟩⟩,
        ⟨⟨false,962280726⟩,⟨false,966575452⟩⟩, ⟨⟨true,110369376⟩,⟨true,109787078⟩⟩,
        ⟨⟨false,12541672⟩,⟨false,12618906⟩⟩, ⟨⟨true,1444607⟩,⟨true,1434505⟩⟩,
        ⟨⟨false,164266⟩,⟨false,165600⟩⟩, ⟨⟨true,19023⟩,⟨true,18818⟩⟩,
        ⟨⟨false,2136⟩,⟨false,2208⟩⟩, ⟨⟨true,279⟩,⟨true,221⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9362594710154⟩,⟨false,9373376224157⟩⟩, [
        ⟨⟨false,9307887339627⟩,⟨false,9318685009492⟩⟩,
        ⟨⟨true,1005947787016⟩,⟨true,1003951186604⟩⟩,
        ⟨⟨false,108917674232⟩,⟨false,109225279833⟩⟩,
        ⟨⟨true,11925931100⟩,⟨true,11882362914⟩⟩, ⟨⟨false,1303200092⟩,⟨false,1309085725⟩⟩,
        ⟨⟨true,144420751⟩,⟨true,143648802⟩⟩, ⟨⟨false,15909266⟩,⟨false,16008588⟩⟩,
        ⟨⟨true,1782456⟩,⟨true,1769801⟩⟩, ⟨⟨false,197669⟩,⟨false,199325⟩⟩,
        ⟨⟨true,22414⟩,⟨true,22127⟩⟩, ⟨⟨false,2444⟩,⟨false,2571⟩⟩, ⟨⟨true,342⟩,⟨true,229⟩⟩], [
        ⟨⟨false,9362594710154⟩,⟨false,9373376224157⟩⟩,
        ⟨⟨true,1011919544256⟩,⟨true,1009919641769⟩⟩,
        ⟨⟨false,109572282422⟩,⟨false,109880809877⟩⟩,
        ⟨⟨true,11998252677⟩,⟨true,11954520696⟩⟩, ⟨⟨false,1311191852⟩,⟨false,1317102566⟩⟩,
        ⟨⟨true,145313383⟩,⟨true,144537865⟩⟩, ⟨⟨false,16008584⟩,⟨false,16108393⟩⟩,
        ⟨⟨true,1793660⟩,⟨true,1780938⟩⟩, ⟨⟨false,198926⟩,⟨false,200584⟩⟩,
        ⟨⟨true,22555⟩,⟨true,22273⟩⟩, ⟨⟨false,2461⟩,⟨false,2587⟩⟩, ⟨⟨true,342⟩,⟨true,230⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11604291851213⟩,⟨false,11617117505620⟩⟩, [
        ⟨⟨false,11541612751463⟩,⟨false,11554460819685⟩⟩,
        ⟨⟨true,1194441486306⟩,⟨true,1192088790909⟩⟩,
        ⟨⟨false,124803337966⟩,⟨false,125156787413⟩⟩,
        ⟨⟨true,13275798523⟩,⟨true,13226989570⟩⟩, ⟨⟨false,1417289293⟩,⟨false,1423737192⟩⟩,
        ⟨⟨true,154181887⟩,⟨true,153351905⟩⟩, ⟨⟨false,16736382⟩,⟨false,16841571⟩⟩,
        ⟨⟨true,1853716⟩,⟨true,1840451⟩⟩, ⟨⟨false,203698⟩,⟨false,205452⟩⟩,
        ⟨⟨true,22962⟩,⟨true,22621⟩⟩, ⟨⟨false,2463⟩,⟨false,2640⟩⟩, ⟨⟨true,374⟩,⟨true,213⟩⟩], [
        ⟨⟨false,11604291851213⟩,⟨false,11617117505620⟩⟩,
        ⟨⟨true,1201088160237⟩,⟨true,1198732010236⟩⟩,
        ⟨⟨false,125515199136⟩,⟨false,125869642297⟩⟩,
        ⟨⟨true,13353000628⟩,⟨true,13304016674⟩⟩, ⟨⟨false,1425696140⟩,⟨false,1432170516⟩⟩,
        ⟨⟨true,155110143⟩,⟨true,154276432⟩⟩, ⟨⟨false,16838739⟩,⟨false,16944430⟩⟩,
        ⟨⟨true,1865181⟩,⟨true,1851848⟩⟩, ⟨⟨false,204976⟩,⟨false,206736⟩⟩,
        ⟨⟨true,23106⟩,⟨true,22769⟩⟩, ⟨⟨false,2480⟩,⟨false,2656⟩⟩, ⟨⟨true,374⟩,⟨true,214⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12984430356865⟩,⟨false,12998309795204⟩⟩, [
        ⟨⟨false,12918406042594⟩,⟨false,12932311813349⟩⟩,
        ⟨⟨true,1290260868377⟩,⟨true,1287726924311⟩⟩,
        ⟨⟨false,131471470345⟩,⟨false,131845243989⟩⟩,
        ⟨⟨true,13744380067⟩,⟨true,13693598736⟩⟩, ⟨⟨false,1450056355⟩,⟨false,1456682295⟩⟩,
        ⟨⟨true,156506229⟩,⟨true,155660825⟩⟩, ⟨⟨false,16899607⟩,⟨false,17006122⟩⟩,
        ⟨⟨true,1865419⟩,⟨true,1852011⟩⟩, ⟨⟨false,204497⟩,⟨false,206308⟩⟩,
        ⟨⟨true,23045⟩,⟨true,22655⟩⟩, ⟨⟨false,2447⟩,⟨false,2672⟩⟩, ⟨⟨true,406⟩,⟨true,197⟩⟩], [
        ⟨⟨false,12984430356865⟩,⟨false,12998309795204⟩⟩,
        ⟨⟨true,1297141630443⟩,⟨true,1294604229641⟩⟩,
        ⟨⟨false,132199770024⟩,⟨false,132574557355⟩⟩,
        ⟨⟨true,13822743358⟩,⟨true,13771784187⟩⟩, ⟨⟨false,1458545097⟩,⟨false,1465197822⟩⟩,
        ⟨⟨true,157440324⟩,⟨true,156591161⟩⟩, ⟨⟨false,17002375⟩,⟨false,17109396⟩⟩,
        ⟨⟨true,1876914⟩,⟨true,1863438⟩⟩, ⟨⟨false,205778⟩,⟨false,207595⟩⟩,
        ⟨⟨true,23189⟩,⟨true,22803⟩⟩, ⟨⟨false,2464⟩,⟨false,2688⟩⟩, ⟨⟨true,406⟩,⟨true,198⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13826426602197⟩,⟨false,13840824099396⟩⟩, [
        ⟨⟨false,13759136583774⟩,⟨false,13773562544087⟩⟩,
        ⟨⟨true,1336269202566⟩,⟨true,1333644256625⟩⟩,
        ⟨⟨false,133994535406⟩,⟨false,134376847678⟩⟩,
        ⟨⟨true,13884506444⟩,⟨true,13833052040⟩⟩, ⟨⟨false,1457807747⟩,⟨false,1464482623⟩⟩,
        ⟨⟨true,156942828⟩,⟨true,156093996⟩⟩, ⟨⟨false,16923923⟩,⟨false,17030699⟩⟩,
        ⟨⟨true,1866830⟩,⟨true,1853362⟩⟩, ⟨⟨false,204550⟩,⟨false,206411⟩⟩,
        ⟨⟨true,23077⟩,⟨true,22639⟩⟩, ⟨⟨false,2431⟩,⟨false,2704⟩⟩, ⟨⟨true,438⟩,⟨true,181⟩⟩], [
        ⟨⟨false,13826426602197⟩,⟨false,13840824099396⟩⟩,
        ⟨⟨true,1343219905606⟩,⟨true,1340591519278⟩⟩,
        ⟨⟨false,134726723620⟩,⟨false,135110054456⟩⟩,
        ⟨⟨true,13963087647⟩,⟨true,13911454803⟩⟩, ⟨⟨false,1466308700⟩,⟨false,1473010408⟩⟩,
        ⟨⟨true,157877614⟩,⟨true,157025021⟩⟩, ⟨⟨false,17026731⟩,⟨false,17134014⟩⟩,
        ⟨⟨true,1878329⟩,⟨true,1864791⟩⟩, ⟨⟨false,205831⟩,⟨false,207698⟩⟩,
        ⟨⟨true,23221⟩,⟨true,22787⟩⟩, ⟨⟨false,2448⟩,⟨false,2720⟩⟩, ⟨⟨true,438⟩,⟨true,182⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14335451919034⟩,⟨false,14350087177193⟩⟩, [
        ⟨⟨false,14267755310480⟩,⟨false,14282420028891⟩⟩,
        ⟨⟨true,1356497080224⟩,⟨true,1353826762241⟩⟩,
        ⟨⟨false,134804723033⟩,⟨false,135190350291⟩⟩,
        ⟨⟨true,13917585682⟩,⟨true,13865933931⟩⟩, ⟨⟨false,1459156020⟩,⟨false,1465841681⟩⟩,
        ⟨⟨true,156999217⟩,⟨true,156149793⟩⟩, ⟨⟨false,16926232⟩,⟨false,17033082⟩⟩,
        ⟨⟨true,1866953⟩,⟨true,1853436⟩⟩, ⟨⟨false,204534⟩,⟨false,206443⟩⟩,
        ⟨⟨true,23109⟩,⟨true,22623⟩⟩, ⟨⟨false,2415⟩,⟨false,2736⟩⟩, ⟨⟨true,470⟩,⟨true,165⟩⟩], [
        ⟨⟨false,14335451919034⟩,⟨false,14350087177193⟩⟩,
        ⟨⟨true,1363464276270⟩,⟨true,1360790526373⟩⟩,
        ⟨⟨false,135537587868⟩,⟨false,135924234696⟩⟩,
        ⟨⟨true,13996194991⟩,⟨true,13944364704⟩⟩, ⟨⟨false,1467658141⟩,⟨false,1474370645⟩⟩,
        ⟨⟨true,157934053⟩,⟨true,157080867⟩⟩, ⟨⟨false,17029042⟩,⟨false,17136398⟩⟩,
        ⟨⟨true,1878452⟩,⟨true,1864865⟩⟩, ⟨⟨false,205815⟩,⟨false,207730⟩⟩,
        ⟨⟨true,23253⟩,⟨true,22771⟩⟩, ⟨⟨false,2432⟩,⟨false,2752⟩⟩, ⟨⟨true,470⟩,⟨true,166⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14640389082053⟩,⟨false,14655121610044⟩⟩, [
        ⟨⟨false,14572596477855⟩,⟨false,14587358839112⟩⟩,
        ⟨⟨true,1364037149322⟩,⟨true,1361344098919⟩⟩,
        ⟨⟨false,134995750237⟩,⟨false,135382492904⟩⟩,
        ⟨⟨true,13922614322⟩,⟨true,13870918827⟩⟩, ⟨⟨false,1459289100⟩,⟨false,1465976364⟩⟩,
        ⟨⟨true,157002916⟩,⟨true,156153397⟩⟩, ⟨⟨false,16926308⟩,⟨false,17033208⟩⟩,
        ⟨⟨true,1866985⟩,⟨true,1853420⟩⟩, ⟨⟨false,204518⟩,⟨false,206475⟩⟩,
        ⟨⟨true,23141⟩,⟨true,22607⟩⟩, ⟨⟨false,2399⟩,⟨false,2768⟩⟩, ⟨⟨true,502⟩,⟨true,149⟩⟩], [
        ⟨⟨false,14640389082053⟩,⟨false,14655121610044⟩⟩,
        ⟨⟨true,1371006848181⟩,⟨true,1368310367885⟩⟩,
        ⟨⟨false,135728681946⟩,⟨false,136116444342⟩⟩,
        ⟨⟨true,14001225461⟩,⟨true,13949351416⟩⟩, ⟨⟨false,1467791272⟩,⟨false,1474505380⟩⟩,
        ⟨⟨true,157937752⟩,⟨true,157084472⟩⟩, ⟨⟨false,17029118⟩,⟨false,17136524⟩⟩,
        ⟨⟨true,1878484⟩,⟨true,1864849⟩⟩, ⟨⟨false,205799⟩,⟨false,207762⟩⟩,
        ⟨⟨true,23285⟩,⟨true,22755⟩⟩, ⟨⟨false,2416⟩,⟨false,2784⟩⟩, ⟨⟨true,502⟩,⟨true,150⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14821407627686⟩,⟨false,14836171101192⟩⟩, [
        ⟨⟨false,14753604966578⟩,⟨false,14768398350183⟩⟩,
        ⟨⟨true,1365777962754⟩,⟨true,1363073261548⟩⟩,
        ⟨⟨false,135015660709⟩,⟨false,135402654762⟩⟩,
        ⟨⟨true,13922871315⟩,⟨true,13871171064⟩⟩, ⟨⟨false,1459292457⟩,⟨false,1465979844⟩⟩,
        ⟨⟨true,157002991⟩,⟨true,156153423⟩⟩, ⟨⟨false,16926292⟩,⟨false,17033240⟩⟩,
        ⟨⟨true,1867017⟩,⟨true,1853404⟩⟩, ⟨⟨false,204502⟩,⟨false,206507⟩⟩,
        ⟨⟨true,23173⟩,⟨true,22591⟩⟩, ⟨⟨false,2383⟩,⟨false,2800⟩⟩, ⟨⟨true,534⟩,⟨true,133⟩⟩], [
        ⟨⟨false,14821407627686⟩,⟨false,14836171101192⟩⟩,
        ⟨⟨true,1372747788906⟩,⟨true,1370039657844⟩⟩,
        ⟨⟨false,135748594122⟩,⟨false,136136607916⟩⟩,
        ⟨⟨true,14001482478⟩,⟨true,13949603676⟩⟩, ⟨⟨false,1467794630⟩,⟨false,1474508860⟩⟩,
        ⟨⟨true,157937827⟩,⟨true,157084498⟩⟩, ⟨⟨false,17029102⟩,⟨false,17136556⟩⟩,
        ⟨⟨true,1878516⟩,⟨true,1864833⟩⟩, ⟨⟨false,205783⟩,⟨false,207794⟩⟩,
        ⟨⟨true,23317⟩,⟨true,22739⟩⟩, ⟨⟨false,2400⟩,⟨false,2816⟩⟩, ⟨⟨true,534⟩,⟨true,134⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14927882577108⟩,⟨false,14942663252397⟩⟩, [
        ⟨⟨false,14860077212235⟩,⟨false,14874887828128⟩⟩,
        ⟨⟨true,1365183942429⟩,⟨true,1362472598443⟩⟩,
        ⟨⟨false,135020996320⟩,⟨false,135408072956⟩⟩,
        ⟨⟨true,13922817363⟩,⟨true,13871115898⟩⟩, ⟨⟨false,1459293024⟩,⟨false,1465980471⟩⟩,
        ⟨⟨true,157003004⟩,⟨true,156153388⟩⟩, ⟨⟨false,16926276⟩,⟨false,17033272⟩⟩,
        ⟨⟨true,1867034⟩,⟨true,1853373⟩⟩, ⟨⟨false,204486⟩,⟨false,206539⟩⟩,
        ⟨⟨true,23190⟩,⟨true,22560⟩⟩, ⟨⟨false,2367⟩,⟨false,2832⟩⟩, ⟨⟨true,551⟩,⟨true,102⟩⟩], [
        ⟨⟨false,14927882577108⟩,⟨false,14942663252397⟩⟩,
        ⟨⟨true,1372153741173⟩,⟨true,1369438967590⟩⟩,
        ⟨⟨false,135753930032⟩,⟨false,136142026407⟩⟩,
        ⟨⟨true,14001428524⟩,⟨true,13949548506⟩⟩, ⟨⟨false,1467795197⟩,⟨false,1474509487⟩⟩,
        ⟨⟨true,157937840⟩,⟨true,157084463⟩⟩, ⟨⟨false,17029086⟩,⟨false,17136588⟩⟩,
        ⟨⟨true,1878533⟩,⟨true,1864802⟩⟩, ⟨⟨false,205767⟩,⟨false,207826⟩⟩,
        ⟨⟨true,23334⟩,⟨true,22708⟩⟩, ⟨⟨false,2384⟩,⟨false,2848⟩⟩, ⟨⟨true,551⟩,⟨true,103⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14989937614652⟩,⟨false,15004738171628⟩⟩, [
        ⟨⟨false,14922118075128⟩,⟨false,14936948649992⟩⟩,
        ⟨⟨true,1363889936363⟩,⟨true,1361174280031⟩⟩,
        ⟨⟨false,135049180255⟩,⟨false,135436425556⟩⟩,
        ⟨⟨true,13922178857⟩,⟨true,13870471732⟩⟩, ⟨⟨false,1459307984⟩,⟨false,1465995640⟩⟩,
        ⟨⟨true,157002664⟩,⟨true,156152998⟩⟩, ⟨⟨false,16926263⟩,⟨false,17033307⟩⟩,
        ⟨⟨true,1867050⟩,⟨true,1853341⟩⟩, ⟨⟨false,204470⟩,⟨false,206571⟩⟩,
        ⟨⟨true,23206⟩,⟨true,22528⟩⟩, ⟨⟨false,2351⟩,⟨false,2864⟩⟩, ⟨⟨true,567⟩,⟨true,70⟩⟩], [
        ⟨⟨false,14989937614652⟩,⟨false,15004738171628⟩⟩,
        ⟨⟨true,1370859413942⟩,⟨true,1368140328920⟩⟩,
        ⟨⟨false,135782121500⟩,⟨false,136170386536⟩⟩,
        ⟨⟨true,14000789839⟩,⟨true,13948904160⟩⟩, ⟨⟨false,1467810161⟩,⟨false,1474524660⟩⟩,
        ⟨⟨true,157937500⟩,⟨true,157084073⟩⟩, ⟨⟨false,17029073⟩,⟨false,17136623⟩⟩,
        ⟨⟨true,1878549⟩,⟨true,1864770⟩⟩, ⟨⟨false,205751⟩,⟨false,207858⟩⟩,
        ⟨⟨true,23350⟩,⟨true,22676⟩⟩, ⟨⟨false,2368⟩,⟨false,2880⟩⟩, ⟨⟨true,567⟩,⟨true,71⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15025775913810⟩,⟨false,15040593811682⟩⟩, [
        ⟨⟨false,14957932440059⟩,⟨false,14972780433325⟩⟩,
        ⟨⟨true,1362592748776⟩,⟨true,1359874174750⟩⟩,
        ⟨⟨false,135096857789⟩,⟨false,135484296246⟩⟩,
        ⟨⟨true,13920401017⟩,⟨true,13868683668⟩⟩, ⟨⟨false,1459375183⟩,⟨false,1466063379⟩⟩,
        ⟨⟨true,157000111⟩,⟨true,156150375⟩⟩, ⟨⟨false,16926339⟩,⟨false,17033432⟩⟩,
        ⟨⟨true,1867066⟩,⟨true,1853309⟩⟩, ⟨⟨false,204454⟩,⟨false,206603⟩⟩,
        ⟨⟨true,23222⟩,⟨true,22496⟩⟩, ⟨⟨false,2335⟩,⟨false,2896⟩⟩, ⟨⟨true,583⟩,⟨true,38⟩⟩], [
        ⟨⟨false,15025775913810⟩,⟨false,15040593811682⟩⟩,
        ⟨⟨true,1369561333954⟩,⟨true,1366839332449⟩⟩,
        ⟨⟨false,135829832776⟩,⟨false,136218290975⟩⟩,
        ⟨⟨true,13999010705⟩,⟨true,13947114803⟩⟩, ⟨⟨false,1467877409⟩,⟨false,1474592449⟩⟩,
        ⟨⟨true,157934946⟩,⟨true,157081449⟩⟩, ⟨⟨false,17029149⟩,⟨false,17136748⟩⟩,
        ⟨⟨true,1878565⟩,⟨true,1864738⟩⟩, ⟨⟨false,205735⟩,⟨false,207890⟩⟩,
        ⟨⟨true,23366⟩,⟨true,22644⟩⟩, ⟨⟨false,2352⟩,⟨false,2912⟩⟩, ⟨⟨true,583⟩,⟨true,39⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15046285574904⟩,⟨false,15061116844874⟩⟩, [
        ⟨⟨false,14978414471144⟩,⟨false,14993275896090⟩⟩,
        ⟨⟨true,1361534530055⟩,⟨true,1358813936413⟩⟩,
        ⟨⟨false,135151929459⟩,⟨false,135539549046⟩⟩,
        ⟨⟨true,13917513964⟩,⟨true,13865783291⟩⟩, ⟨⟨false,1459527610⟩,⟨false,1466216740⟩⟩,
        ⟨⟨true,156992028⟩,⟨true,156142188⟩⟩, ⟨⟨false,16926750⟩,⟨false,17033894⟩⟩,
        ⟨⟨true,1867067⟩,⟨true,1853262⟩⟩, ⟨⟨false,204438⟩,⟨false,206635⟩⟩,
        ⟨⟨true,23238⟩,⟨true,22464⟩⟩, ⟨⟨false,2319⟩,⟨false,2928⟩⟩, ⟨⟨true,599⟩,⟨true,6⟩⟩], [
        ⟨⟨false,15046285574904⟩,⟨false,15061116844874⟩⟩,
        ⟨⟨true,1368501666821⟩,⟨true,1365777646777⟩⟩,
        ⟨⟨false,135884980927⟩,⟨false,136273620295⟩⟩,
        ⟨⟨true,13996119583⟩,⟨true,13944210351⟩⟩, ⟨⟨false,1468030054⟩,⟨false,1474746031⟩⟩,
        ⟨⟨true,157926852⟩,⟨true,157073249⟩⟩, ⟨⟨false,17029561⟩,⟨false,17137210⟩⟩,
        ⟨⟨true,1878566⟩,⟨true,1864691⟩⟩, ⟨⟨false,205719⟩,⟨false,207922⟩⟩,
        ⟨⟨true,23382⟩,⟨true,22612⟩⟩, ⟨⟨false,2336⟩,⟨false,2944⟩⟩, ⟨⟨true,599⟩,⟨true,7⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15057916394566⟩,⟨false,15072757257254⟩⟩, [
        ⟨⟨false,14990018891967⟩,⟨false,15004889948438⟩⟩,
        ⟨⟨true,1360754789713⟩,⟨true,1358032765036⟩⟩,
        ⟨⟨false,135204550169⟩,⟨false,135592324349⟩⟩,
        ⟨⟨true,13913947288⟩,⟨true,13862202182⟩⟩, ⟨⟨false,1459770409⟩,⟨false,1466460808⟩⟩,
        ⟨⟨true,156975451⟩,⟨true,156125460⟩⟩, ⟨⟨false,16927869⟩,⟨false,17035064⟩⟩,
        ⟨⟨true,1867012⟩,⟨true,1853159⟩⟩, ⟨⟨false,204422⟩,⟨false,206667⟩⟩,
        ⟨⟨true,23254⟩,⟨true,22432⟩⟩, ⟨⟨false,2303⟩,⟨false,2960⟩⟩, ⟨⟨true,615⟩,⟨false,26⟩⟩], [
        ⟨⟨false,15057916394566⟩,⟨false,15072757257254⟩⟩,
        ⟨⟨true,1367720137094⟩,⟨true,1364994686735⟩⟩,
        ⟨⟨false,135937723448⟩,⟨false,136326517505⟩⟩,
        ⟨⟨true,13992544578⟩,⟨true,13940620897⟩⟩, ⟨⟨false,1468273424⟩,⟨false,1474990673⟩⟩,
        ⟨⟨true,157910233⟩,⟨true,157056481⟩⟩, ⟨⟨false,17030680⟩,⟨false,17138383⟩⟩,
        ⟨⟨true,1878511⟩,⟨true,1864588⟩⟩, ⟨⟨false,205703⟩,⟨false,207954⟩⟩,
        ⟨⟨true,23398⟩,⟨true,22580⟩⟩, ⟨⟨false,2320⟩,⟨false,2976⟩⟩, ⟨⟨true,615⟩,⟨false,25⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15064452257000⟩,⟨false,15079299669915⟩⟩, [
        ⟨⟨false,14996532280032⟩,⟨false,15011409908401⟩⟩,
        ⟨⟨true,1360215465088⟩,⟨true,1357492431339⟩⟩,
        ⟨⟨false,135249336883⟩,⟨false,135637235520⟩⟩,
        ⟨⟨true,13910217325⟩,⟨true,13858458262⟩⟩, ⟨⟨false,1460081949⟩,⟨false,1466773832⟩⟩,
        ⟨⟨true,156949374⟩,⟨true,156099192⟩⟩, ⟨⟨false,16930038⟩,⟨false,17037296⟩⟩,
        ⟨⟨true,1866851⟩,⟨true,1852950⟩⟩, ⟨⟨false,204413⟩,⟨false,206706⟩⟩,
        ⟨⟨true,23270⟩,⟨true,22400⟩⟩, ⟨⟨false,2287⟩,⟨false,2992⟩⟩, ⟨⟨true,631⟩,⟨false,58⟩⟩], [
        ⟨⟨false,15064452257000⟩,⟨false,15079299669915⟩⟩,
        ⟨⟨true,1367178940667⟩,⟨true,1364452481350⟩⟩,
        ⟨⟨false,135982666502⟩,⟨false,136371585167⟩⟩,
        ⟨⟨true,13988801518⟩,⟨true,13936863857⟩⟩, ⟨⟨false,1468586066⟩,⟨false,1475304801⟩⟩,
        ⟨⟨true,157884064⟩,⟨true,157030120⟩⟩, ⟨⟨false,17032857⟩,⟨false,17140622⟩⟩,
        ⟨⟨true,1878350⟩,⟨true,1864378⟩⟩, ⟨⟨false,205694⟩,⟨false,207993⟩⟩,
        ⟨⟨true,23414⟩,⟨true,22548⟩⟩, ⟨⟨false,2304⟩,⟨false,3008⟩⟩, ⟨⟨true,631⟩,⟨false,57⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15068091710909⟩,⟨false,15082943433985⟩⟩, [
        ⟨⟨false,15000154058111⟩,⟨false,15015036006532⟩⟩,
        ⟨⟨true,1359858747202⟩,⟨true,1357135014524⟩⟩,
        ⟨⟨false,135284543796⟩,⟨false,135672539004⟩⟩,
        ⟨⟨true,13906735372⟩,⟨true,13854963792⟩⟩, ⟨⟨false,1460427022⟩,⟨false,1467120462⟩⟩,
        ⟨⟨true,156915125⟩,⟨true,156064718⟩⟩, ⟨⟨false,16933425⟩,⟨false,17040751⟩⟩,
        ⟨⟨true,1866535⟩,⟨true,1852584⟩⟩, ⟨⟨false,204422⟩,⟨false,206763⟩⟩,
        ⟨⟨true,23286⟩,⟨true,22368⟩⟩, ⟨⟨false,2271⟩,⟨false,3024⟩⟩, ⟨⟨true,647⟩,⟨false,90⟩⟩], [
        ⟨⟨false,15068091710909⟩,⟨false,15082943433985⟩⟩,
        ⟨⟨true,1366820474584⟩,⟨true,1364093315923⟩⟩,
        ⟨⟨false,136018046672⟩,⟨false,136407062098⟩⟩,
        ⟨⟨true,13985302358⟩,⟨true,13933352148⟩⟩, ⟨⟨false,1468932850⟩,⟨false,1475653149⟩⟩,
        ⟨⟨true,157849645⟩,⟨true,156995474⟩⟩, ⟨⟨false,17036260⟩,⟨false,17144094⟩⟩,
        ⟨⟨true,1878033⟩,⟨true,1864009⟩⟩, ⟨⟨false,205703⟩,⟨false,208050⟩⟩,
        ⟨⟨true,23430⟩,⟨true,22516⟩⟩, ⟨⟨false,2288⟩,⟨false,3040⟩⟩, ⟨⟨true,647⟩,⟨false,89⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15070099926270⟩,⟨false,15084954402687⟩⟩, [
        ⟨⟨false,15002149166528⟩,⟨false,15017033871060⟩⟩,
        ⟨⟨true,1359630780987⟩,⟨true,1356906574225⟩⟩,
        ⟨⟨false,135310632336⟩,⟨false,135698700358⟩⟩,
        ⟨⟨true,13903745168⟩,⟨true,13851962992⟩⟩, ⟨⟨false,1460770273⟩,⟨false,1467465222⟩⟩,
        ⟨⟨true,156875679⟩,⟨true,156025028⟩⟩, ⟨⟨false,16937946⟩,⟨false,17045347⟩⟩,
        ⟨⟨true,1866035⟩,⟨true,1852032⟩⟩, ⟨⟨false,204459⟩,⟨false,206848⟩⟩,
        ⟨⟨true,23302⟩,⟨true,22336⟩⟩, ⟨⟨false,2255⟩,⟨false,3056⟩⟩, ⟨⟨true,663⟩,⟨false,122⟩⟩], [
        ⟨⟨false,15070099926270⟩,⟨false,15084954402687⟩⟩,
        ⟨⟨true,1366591006045⟩,⟨true,1363863372541⟩⟩,
        ⟨⟨false,136044307678⟩,⟨false,136433396132⟩⟩,
        ⟨⟨true,13982292325⟩,⟨true,13930331478⟩⟩, ⟨⟨false,1469278385⟩,⟨false,1476000200⟩⟩,
        ⟨⟨true,157809937⟩,⟨true,156955519⟩⟩, ⟨⟨false,17040811⟩,⟨false,17148720⟩⟩,
        ⟨⟨true,1877529⟩,⟨true,1863453⟩⟩, ⟨⟨false,205740⟩,⟨false,208136⟩⟩,
        ⟨⟨true,23446⟩,⟨true,22484⟩⟩, ⟨⟨false,2272⟩,⟨false,3072⟩⟩, ⟨⟨true,663⟩,⟨false,121⟩⟩,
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
        (hz : (⟨⟨true,952255606199⟩,⟨true,942438538094⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,952255606199⟩,⟨true,942438538094⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z7B1
