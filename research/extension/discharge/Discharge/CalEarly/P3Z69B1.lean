import Discharge.CalEarly.P3Z69D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z69B1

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

private def midA : Iv := ⟨⟨false,22617619206584⟩,⟨false,22619656968972⟩⟩
private def halfA : Iv := ⟨⟨false,4013006744093⟩,⟨false,4013069912681⟩⟩
private def midB : Iv := ⟨⟨false,30701340589546⟩,⟨false,30702391055034⟩⟩
private def halfB : Iv := ⟨⟨false,4069664173382⟩,⟨false,4070714638870⟩⟩
private def midDiff : Iv := ⟨⟨true,8083721382965⟩,⟨true,8082734086061⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138965415648⟩,⟨true,4138911038801⟩⟩,
    ⟨⟨false,132017469574⟩,⟨false,132018391677⟩⟩, ⟨⟨false,1176749287⟩,⟨false,1176840102⟩⟩,
    ⟨⟨true,13616929⟩,⟨true,13616805⟩⟩, ⟨⟨true,1044953⟩,⟨true,1044860⟩⟩,
    ⟨⟨false,10918⟩,⟨false,10922⟩⟩, ⟨⟨false,1356⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138911932135⟩,⟨false,4138964558189⟩⟩,
    ⟨⟨false,129263359762⟩,⟨false,129299355937⟩⟩, ⟨⟨false,1408528715⟩,⟨false,1409196667⟩⟩,
    ⟨⟨true,11558363⟩,⟨true,11545934⟩⟩, ⟨⟨true,1219963⟩,⟨true,1218712⟩⟩,
    ⟨⟨false,4518⟩,⟨false,4541⟩⟩, ⟨⟨false,1802⟩,⟨false,1810⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1822874594999⟩,⟨false,1823473605869⟩⟩, [
        ⟨⟨false,1811427548324⟩,⟨false,1812032311307⟩⟩,
        ⟨⟨true,203255544415⟩,⟨true,203091119347⟩⟩,
        ⟨⟨false,22801194141⟩,⟨false,22830733802⟩⟩, ⟨⟨true,2567990734⟩,⟨true,2563397826⟩⟩,
        ⟨⟨false,288576079⟩,⟨false,289239335⟩⟩, ⟨⟨true,32621584⟩,⟨true,32529968⟩⟩,
        ⟨⟨false,3671785⟩,⟨false,3684091⟩⟩, ⟨⟨true,416616⟩,⟨true,414974⟩⟩,
        ⟨⟨false,46947⟩,⟨false,47186⟩⟩, ⟨⟨true,5369⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1822874594999⟩,⟨false,1823473605869⟩⟩,
        ⟨⟨true,204542467931⟩,⟨true,204378050532⟩⟩,
        ⟨⟨false,22946072370⟩,⟨false,22975684572⟩⟩, ⟨⟨true,2584339003⟩,⟨true,2579729483⟩⟩,
        ⟨⟨false,290419520⟩,⟨false,291085621⟩⟩, ⟨⟨true,32830366⟩,⟨true,32738321⟩⟩,
        ⟨⟨false,3695361⟩,⟨false,3707734⟩⟩, ⟨⟨true,419296⟩,⟨true,417643⟩⟩,
        ⟨⟨false,47248⟩,⟨false,47491⟩⟩, ⟨⟨true,5404⟩,⟨true,5332⟩⟩,
        ⟨⟨false,582⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3150669330041⟩,⟨false,3151654238268⟩⟩, [
        ⟨⟨false,3132895465661⟩,⟨false,3133890286741⟩⟩,
        ⟨⟨true,332335290952⟩,⟨true,332062371369⟩⟩,
        ⟨⟨false,35411449591⟩,⟨false,35458650877⟩⟩, ⟨⟨true,3805639593⟩,⟨true,3798609172⟩⟩,
        ⟨⟨false,409785168⟩,⟨false,410758710⟩⟩, ⟨⟨true,44574259⟩,⟨true,44444960⟩⟩,
        ⟨⟨false,4845061⟩,⟨false,4861826⟩⟩, ⟨⟨true,532876⟩,⟨true,530688⟩⟩,
        ⟨⟨false,58361⟩,⟨false,58697⟩⟩, ⟨⟨true,6529⟩,⟨true,6404⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3150669330041⟩,⟨false,3151654238268⟩⟩,
        ⟨⟨true,334241897398⟩,⟨true,333969037534⟩⟩,
        ⟨⟨false,35617141786⟩,⟨false,35664446188⟩⟩, ⟨⟨true,3827972593⟩,⟨true,3820918969⟩⟩,
        ⟨⟨false,412217294⟩,⟨false,413194691⟩⟩, ⟨⟨true,44841245⟩,⟨true,44711383⟩⟩,
        ⟨⟨false,4874374⟩,⟨false,4891225⟩⟩, ⟨⟨true,536125⟩,⟨true,533925⟩⟩,
        ⟨⟨false,58718⟩,⟨false,59061⟩⟩, ⟨⟨true,6571⟩,⟨true,6444⟩⟩,
        ⟨⟨false,671⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4109830768481⟩,⟨false,4111058056558⟩⟩, [
        ⟨⟨false,4088745712923⟩,⟨false,4089985740735⟩⟩,
        ⟨⟨true,411749245256⟩,⟨true,411405058491⟩⟩,
        ⟨⟨false,42014313851⟩,⟨false,42071802002⟩⟩, ⟨⟨true,4357743940⟩,⟨true,4349481820⟩⟩,
        ⟨⟨false,455858035⟩,⟨false,456966704⟩⟩, ⟨⟨true,48451092⟩,⟨true,48307670⟩⟩,
        ⟨⟨false,5169662⟩,⟨false,5187887⟩⟩, ⟨⟨true,560376⟩,⟨true,558017⟩⟩,
        ⟨⟨false,60645⟩,⟨false,61042⟩⟩, ⟨⟨true,6750⟩,⟨true,6576⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4109830768481⟩,⟨false,4111058056558⟩⟩,
        ⟨⟨true,413932056109⟩,⟨true,413587977057⟩⟩,
        ⟨⟨false,42243110908⟩,⟨false,42300714276⟩⟩, ⟨⟨true,4382016453⟩,⟨true,4373728728⟩⟩,
        ⟨⟨false,458452956⟩,⟨false,459565802⟩⟩, ⟨⟨true,48731825⟩,⟨true,48587804⟩⟩,
        ⟨⟨false,5200132⟩,⟨false,5218447⟩⟩, ⟨⟨true,563721⟩,⟨true,561352⟩⟩,
        ⟨⟨false,61010⟩,⟨false,61415⟩⟩, ⟨⟨true,6794⟩,⟨true,6616⟩⟩,
        ⟨⟨false,663⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4796961062239⟩,⟨false,4798335957010⟩⟩, [
        ⟨⟨false,4774264449727⟩,⟨false,4775653884876⟩⟩,
        ⟨⟨true,458650060983⟩,⟨true,458259138926⟩⟩,
        ⟨⟨false,45228895219⟩,⟨false,45292178488⟩⟩, ⟨⟨true,4579697417⟩,⟨true,4570852167⟩⟩,
        ⟨⟨false,471158157⟩,⟨false,472320280⟩⟩, ⟨⟨true,49516979⟩,⟨true,49368885⟩⟩,
        ⟨⟨false,5243505⟩,⟨false,5262154⟩⟩, ⟨⟨true,565587⟩,⟨true,563153⟩⟩,
        ⟨⟨false,60983⟩,⟨false,61431⟩⟩, ⟨⟨true,6799⟩,⟨true,6577⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4796961062239⟩,⟨false,4798335957010⟩⟩,
        ⟨⟨true,460943820161⟩,⟨true,460553037034⟩⟩,
        ⟨⟨false,45465362735⟩,⟨false,45528765662⟩⟩, ⟨⟨true,4604502740⟩,⟨true,4595631106⟩⟩,
        ⟨⟨false,473790105⟩,⟨false,474956494⟩⟩, ⟨⟨true,49800307⟩,⟨true,49651603⟩⟩,
        ⟨⟨false,5274157⟩,⟨false,5292896⟩⟩, ⟨⟨true,568947⟩,⟨true,566500⟩⟩,
        ⟨⟨false,61348⟩,⟨false,61804⟩⟩, ⟨⟨true,6843⟩,⟨true,6617⟩⟩,
        ⟨⟨false,647⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5285133323189⟩,⟨false,5286594614440⟩⟩, [
        ⟨⟨false,5261729749155⟩,⟨false,5263206641418⟩⟩,
        ⟨⟨true,484818653490⟩,⟨true,484397063944⟩⟩,
        ⟨⟨false,46639154074⟩,⟨false,46705549390⟩⟩, ⟨⟨true,4656499531⟩,⟨true,4647403173⟩⟩,
        ⟨⟨false,475337754⟩,⟨false,476518271⟩⟩, ⟨⟨true,49747751⟩,⟨true,49598352⟩⟩,
        ⟨⟨false,5256156⟩,⟨false,5274923⟩⟩, ⟨⟨true,566318⟩,⟨true,563832⟩⟩,
        ⟨⟨false,60998⟩,⟨false,61494⟩⟩, ⟨⟨true,6831⟩,⟨true,6561⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5285133323189⟩,⟨false,5286594614440⟩⟩,
        ⟨⟨true,487150771721⟩,⟨true,486729337041⟩⟩,
        ⟨⟨false,46877716831⟩,⟨false,46944233287⟩⟩, ⟨⟨true,4681420107⟩,⟨true,4672297150⟩⟩,
        ⟨⟨false,477976052⟩,⟨false,479160851⟩⟩, ⟨⟨true,50031435⟩,⟨true,49881423⟩⟩,
        ⟨⟨false,5286828⟩,⟨false,5305684⟩⟩, ⟨⟨true,569679⟩,⟨true,567181⟩⟩,
        ⟨⟨false,61363⟩,⟨false,61867⟩⟩, ⟨⟨true,6875⟩,⟨true,6601⟩⟩,
        ⟨⟨false,631⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5629082058254⟩,⟨false,5630591223677⟩⟩, [
        ⟨⟨false,5605415597199⟩,⟨false,5606940923393⟩⟩,
        ⟨⟨true,498181764385⟩,⟨true,497739975677⟩⟩,
        ⟨⟨false,47163384415⟩,⟨false,47231328062⟩⟩, ⟨⟨true,4677424131⟩,⟨true,4668234838⟩⟩,
        ⟨⟨false,476174416⟩,⟨false,477360012⟩⟩, ⟨⟨true,49781965⟩,⟨true,49632278⟩⟩,
        ⟨⟨false,5257524⟩,⟨false,5276347⟩⟩, ⟨⟨true,566401⟩,⟨true,563864⟩⟩,
        ⟨⟨false,60982⟩,⟨false,61526⟩⟩, ⟨⟨true,6863⟩,⟨true,6545⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5629082058254⟩,⟨false,5630591223677⟩⟩,
        ⟨⟨true,500524322859⟩,⟨true,500082695147⟩⟩,
        ⟨⟨false,47402366731⟩,⟨false,47470431946⟩⟩, ⟨⟨true,4702361774⟩,⟨true,4693145834⟩⟩,
        ⟨⟨false,478813412⟩,⟨false,480003293⟩⟩, ⟨⟨true,50065679⟩,⟨true,49915376⟩⟩,
        ⟨⟨false,5288196⟩,⟨false,5307109⟩⟩, ⟨⟨true,569762⟩,⟨true,567214⟩⟩,
        ⟨⟨false,61347⟩,⟨false,61899⟩⟩, ⟨⟨true,6907⟩,⟨true,6585⟩⟩,
        ⟨⟨false,615⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5869408164627⟩,⟨false,5870941710449⟩⟩, [
        ⟨⟨false,5845670262494⟩,⟨false,5847220211723⟩⟩,
        ⟨⟨true,503951073957⟩,⟨true,503495888427⟩⟩,
        ⟨⟨false,47305667797⟩,⟨false,47374276428⟩⟩, ⟨⟨true,4681066443⟩,⟨true,4671851294⟩⟩,
        ⟨⟨false,476268561⟩,⟨false,477455110⟩⟩, ⟨⟨true,49784520⟩,⟨true,49634759⟩⟩,
        ⟨⟨false,5257567⟩,⟨false,5276439⟩⟩, ⟨⟨true,566433⟩,⟨true,563848⟩⟩,
        ⟨⟨false,60966⟩,⟨false,61558⟩⟩, ⟨⟨true,6895⟩,⟨true,6529⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5869408164627⟩,⟨false,5870941710449⟩⟩,
        ⟨⟨true,506295446734⟩,⟨true,505840423594⟩⟩,
        ⟨⟨false,47544697385⟩,⟨false,47613427676⟩⟩, ⟨⟨true,4706005349⟩,⟨true,4696763547⟩⟩,
        ⟨⟨false,478907593⟩,⟨false,480098425⟩⟩, ⟨⟨true,50068234⟩,⟨true,49917859⟩⟩,
        ⟨⟨false,5288239⟩,⟨false,5307201⟩⟩, ⟨⟨true,569794⟩,⟨true,567198⟩⟩,
        ⟨⟨false,61331⟩,⟨false,61931⟩⟩, ⟨⟨true,6939⟩,⟨true,6569⟩⟩,
        ⟨⟨false,599⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6035939052923⟩,⟨false,6037483215333⟩⟩, [
        ⟨⟨false,6012192761250⟩,⟨false,6013753384387⟩⟩,
        ⟨⟨true,505462786212⟩,⟨true,504998627762⟩⟩,
        ⟨⟨false,47322295410⟩,⟨false,47391091042⟩⟩, ⟨⟨true,4681273514⟩,⟨true,4672054925⟩⟩,
        ⟨⟨false,476271185⟩,⟨false,477457833⟩⟩, ⟨⟨true,49784584⟩,⟨true,49634774⟩⟩,
        ⟨⟨false,5257551⟩,⟨false,5276471⟩⟩, ⟨⟨true,566465⟩,⟨true,563832⟩⟩,
        ⟨⟨false,60950⟩,⟨false,61590⟩⟩, ⟨⟨true,6927⟩,⟨true,6513⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6035939052923⟩,⟨false,6037483215333⟩⟩,
        ⟨⟨true,507807261664⟩,⟨true,507343265608⟩⟩,
        ⟨⟨false,47561326330⟩,⟨false,47630243632⟩⟩, ⟨⟨true,4706212440⟩,⟨true,4696967196⟩⟩,
        ⟨⟨false,478910217⟩,⟨false,480101148⟩⟩, ⟨⟨true,50068298⟩,⟨true,49917874⟩⟩,
        ⟨⟨false,5288223⟩,⟨false,5307233⟩⟩, ⟨⟨true,569826⟩,⟨true,567182⟩⟩,
        ⟨⟨false,61315⟩,⟨false,61963⟩⟩, ⟨⟨true,6971⟩,⟨true,6553⟩⟩,
        ⟨⟨false,583⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6150376237730⟩,⟨false,6151927653625⟩⟩, [
        ⟨⟨false,6126626838903⟩,⟨false,6128194744184⟩⟩,
        ⟨⟨true,504784958033⟩,⟨true,504314705455⟩⟩,
        ⟨⟨false,47328440087⟩,⟨false,47397317357⟩⟩, ⟨⟨true,4681210697⟩,⟨true,4671990875⟩⟩,
        ⟨⟨false,476271854⟩,⟨false,477458564⟩⟩, ⟨⟨true,49784597⟩,⟨true,49634739⟩⟩,
        ⟨⟨false,5257535⟩,⟨false,5276503⟩⟩, ⟨⟨true,566482⟩,⟨true,563801⟩⟩,
        ⟨⟨false,60934⟩,⟨false,61622⟩⟩, ⟨⟨true,6944⟩,⟨true,6482⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6150376237730⟩,⟨false,6151927653625⟩⟩,
        ⟨⟨true,507129401628⟩,⟨true,506659311725⟩⟩,
        ⟨⟨false,47567471355⟩,⟨false,47636470298⟩⟩, ⟨⟨true,4706149620⟩,⟨true,4696903141⟩⟩,
        ⟨⟨false,478910886⟩,⟨false,480101879⟩⟩, ⟨⟨true,50068311⟩,⟨true,49917839⟩⟩,
        ⟨⟨false,5288207⟩,⟨false,5307265⟩⟩, ⟨⟨true,569843⟩,⟨true,567151⟩⟩,
        ⟨⟨false,61299⟩,⟨false,61995⟩⟩, ⟨⟨true,6988⟩,⟨true,6522⟩⟩,
        ⟨⟨false,567⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6228362290431⟩,⟨false,6229921930888⟩⟩, [
        ⟨⟨false,6204594894743⟩,⟨false,6206171104894⟩⟩,
        ⟨⟨true,503148306742⟩,⟨true,502673851536⟩⟩,
        ⟨⟨false,47364264843⟩,⟨false,47433309822⟩⟩, ⟨⟨true,4680396403⟩,⟨true,4671170733⟩⟩,
        ⟨⟨false,476290972⟩,⟨false,477477894⟩⟩, ⟨⟨true,49784157⟩,⟨true,49634247⟩⟩,
        ⟨⟨false,5257525⟩,⟨false,5276541⟩⟩, ⟨⟨true,566498⟩,⟨true,563769⟩⟩,
        ⟨⟨false,60918⟩,⟨false,61654⟩⟩, ⟨⟨true,6960⟩,⟨true,6450⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6228362290431⟩,⟨false,6229921930888⟩⟩,
        ⟨⟨true,505492341137⟩,⟨true,505018049674⟩⟩,
        ⟨⟨false,47603305727⟩,⟨false,47672472374⟩⟩, ⟨⟨true,4705335097⟩,⟨true,4696082764⟩⟩,
        ⟨⟨false,478930009⟩,⟨false,480121215⟩⟩, ⟨⟨true,50067871⟩,⟨true,49917347⟩⟩,
        ⟨⟨false,5288197⟩,⟨false,5307303⟩⟩, ⟨⟨true,569859⟩,⟨true,567119⟩⟩,
        ⟨⟨false,61283⟩,⟨false,62027⟩⟩, ⟨⟨true,7004⟩,⟨true,6490⟩⟩,
        ⟨⟨false,551⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6281067466370⟩,⟨false,6282634899305⟩⟩, [
        ⟨⟨false,6257265093054⟩,⟨false,6258849189039⟩⟩,
        ⟨⟨true,501245569261⟩,⟨true,500768179251⟩⟩,
        ⟨⟨false,47434001736⟩,⟨false,47503247778⟩⟩, ⟨⟨true,4677804369⟩,⟨true,4668567735⟩⟩,
        ⟨⟨false,476388593⟩,⟨false,477576113⟩⟩, ⟨⟨true,49780455⟩,⟨true,49630473⟩⟩,
        ⟨⟨false,5257646⟩,⟨false,5276710⟩⟩, ⟨⟨true,566514⟩,⟨true,563737⟩⟩,
        ⟨⟨false,60902⟩,⟨false,61686⟩⟩, ⟨⟨true,6976⟩,⟨true,6418⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6281067466370⟩,⟨false,6282634899305⟩⟩,
        ⟨⟨true,503588303576⟩,⟨true,503111079018⟩⟩,
        ⟨⟨false,47673091599⟩,⟨false,47742459308⟩⟩, ⟨⟨true,4702741197⟩,⟨true,4693477894⟩⟩,
        ⟨⟨false,479027703⟩,⟨false,480219505⟩⟩, ⟨⟨true,50064165⟩,⟨true,49913570⟩⟩,
        ⟨⟨false,5288318⟩,⟨false,5307472⟩⟩, ⟨⟨true,569875⟩,⟨true,567087⟩⟩,
        ⟨⟨false,61267⟩,⟨false,62059⟩⟩, ⟨⟨true,7020⟩,⟨true,6458⟩⟩,
        ⟨⟨false,535⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6316391976694⟩,⟨false,6317966140685⟩⟩, [
        ⟨⟨false,6292542676681⟩,⟨false,6294133589903⟩⟩,
        ⟨⟨true,499434938890⟩,⟨true,498955477121⟩⟩,
        ⟨⟨false,47527605310⟩,⟨false,47597050554⟩⟩, ⟨⟨true,4672930473⟩,⟨true,4663678945⟩⟩,
        ⟨⟨false,476644144⟩,⟨false,477832724⟩⟩, ⟨⟨true,49766983⟩,⟨true,49616889⟩⟩,
        ⟨⟨false,5258341⟩,⟨false,5277455⟩⟩, ⟨⟨true,566499⟩,⟨true,563674⟩⟩,
        ⟨⟨false,60886⟩,⟨false,61718⟩⟩, ⟨⟨true,6992⟩,⟨true,6386⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6316391976694⟩,⟨false,6317966140685⟩⟩,
        ⟨⟨true,501775229855⟩,⟨true,501295935519⟩⟩,
        ⟨⟨false,47766823301⟩,⟨false,47836390215⟩⟩, ⟨⟨true,4697860537⟩,⟨true,4688582334⟩⟩,
        ⟨⟨false,479283616⟩,⟨false,480476474⟩⟩, ⟨⟨true,50050675⟩,⟨true,49899967⟩⟩,
        ⟨⟨false,5289014⟩,⟨false,5308218⟩⟩, ⟨⟨true,569860⟩,⟨true,567024⟩⟩,
        ⟨⟨false,61251⟩,⟨false,62091⟩⟩, ⟨⟨true,7036⟩,⟨true,6426⟩⟩,
        ⟨⟨false,519⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6339871300565⟩,⟨false,6341450948365⟩⟩, [
        ⟨⟨false,6315969697201⟩,⟨false,6317566164742⟩⟩,
        ⟨⟨true,497874938345⟩,⟨true,497394002061⟩⟩,
        ⟨⟨false,47631933323⟩,⟨false,47701558040⟩⟩, ⟨⟨true,4665923005⟩,⟨true,4656654227⟩⟩,
        ⟨⟨false,477116826⟩,⟨false,478306946⟩⟩, ⟨⟨true,49734985⟩,⟨true,49584718⟩⟩,
        ⟨⟨false,5260494⟩,⟨false,5279668⟩⟩, ⟨⟨true,566375⟩,⟨true,563499⟩⟩,
        ⟨⟨false,60872⟩,⟨false,61752⟩⟩, ⟨⟨true,7008⟩,⟨true,6354⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6339871300565⟩,⟨false,6341450948365⟩⟩,
        ⟨⟨true,500211716312⟩,⟨true,499730949344⟩⟩,
        ⟨⟨false,47871388296⟩,⟨false,47941134718⟩⟩, ⟨⟨true,4690837016⟩,⟨true,4681541549⟩⟩,
        ⟨⟨false,479757393⟩,⟨false,480951789⟩⟩, ⟨⟨true,50018602⟩,⟨true,49867721⟩⟩,
        ⟨⟨false,5291174⟩,⟨false,5310434⟩⟩, ⟨⟨true,569736⟩,⟨true,566849⟩⟩,
        ⟨⟨false,61237⟩,⟨false,62125⟩⟩, ⟨⟨true,7052⟩,⟨true,6394⟩⟩,
        ⟨⟨false,503⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6355348114995⟩,⟨false,6356932048004⟩⟩, [
        ⟨⟨false,6331394455789⟩,⟨false,6332995261616⟩⟩,
        ⟨⟨true,496611371463⟩,⟨true,496129370155⟩⟩,
        ⟨⟨false,47735738338⟩,⟨false,47805516037⟩⟩, ⟨⟨true,4657370448⟩,⟨true,4648083794⟩⟩,
        ⟨⟨false,477823500⟩,⟨false,479015545⟩⟩, ⟨⟨true,49676449⟩,⟨true,49525943⟩⟩,
        ⟨⟨false,5265336⟩,⟨false,5284576⟩⟩, ⟨⟨true,565994⟩,⟨true,563066⟩⟩,
        ⟨⟨false,60882⟩,⟨false,61810⟩⟩, ⟨⟨true,7024⟩,⟨true,6322⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6355348114995⟩,⟨false,6356932048004⟩⟩,
        ⟨⟨true,498943860467⟩,⟨true,498462030227⟩⟩,
        ⟨⟨false,47975547697⟩,⟨false,48045447185⟩⟩, ⟨⟨true,4682255093⟩,⟨true,4672941726⟩⟩,
        ⟨⟨false,480466509⟩,⟨false,481662831⟩⟩, ⟨⟨true,49959862⟩,⟨true,49808743⟩⟩,
        ⟨⟨false,5296032⟩,⟨false,5315360⟩⟩, ⟨⟨true,569352⟩,⟨true,566415⟩⟩,
        ⟨⟨false,61247⟩,⟨false,62183⟩⟩, ⟨⟨true,7068⟩,⟨true,6362⟩⟩,
        ⟨⟨false,487⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6365465403065⟩,⟨false,6367052578773⟩⟩, [
        ⟨⟨false,6341463808105⟩,⟨false,6343067893966⟩⟩,
        ⟨⟨true,495631532643⟩,⟨true,495148748792⟩⟩,
        ⟨⟨false,47831280515⟩,⟨false,47901183935⟩⟩, ⟨⟨true,4648035099⟩,⟨true,4638731217⟩⟩,
        ⟨⟨false,478737532⟩,⟨false,479931750⟩⟩, ⟨⟨true,49586792⟩,⟨true,49435984⟩⟩,
        ⟨⟨false,5274132⟩,⟨false,5293447⟩⟩, ⟨⟨true,565148⟩,⟨true,562169⟩⟩,
        ⟨⟨false,60943⟩,⟨false,61919⟩⟩, ⟨⟨true,7040⟩,⟨true,6290⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6365465403065⟩,⟨false,6367052578773⟩⟩,
        ⟨⟨true,497959337779⟩,⟨true,497476726284⟩⟩,
        ⟨⟨false,48071548473⟩,⟨false,48141573813⟩⟩, ⟨⟨true,4672874746⟩,⟨true,4663544119⟩⟩,
        ⟨⟨false,481384967⟩,⟨false,482583466⟩⟩, ⟨⟨true,49869768⟩,⟨true,49718347⟩⟩,
        ⟨⟨false,5304868⟩,⟨false,5324274⟩⟩, ⟨⟨true,568503⟩,⟨true,565515⟩⟩,
        ⟨⟨false,61308⟩,⟨false,62293⟩⟩, ⟨⟨true,7084⟩,⟨true,6330⟩⟩,
        ⟨⟨false,471⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6372024336253⟩,⟨false,6373613902393⟩⟩, [
        ⟨⟨false,6347981072112⟩,⟨false,6349587572988⟩⟩,
        ⟨⟨true,494896630995⟩,⟨true,494413274619⟩⟩,
        ⟨⟨false,47914277316⟩,⟨false,47984281252⟩⟩, ⟨⟨true,4638647364⟩,⟨true,4629327756⟩⟩,
        ⟨⟨false,479801011⟩,⟨false,480997530⟩⟩, ⟨⟨true,49466146⟩,⟨true,49314986⟩⟩,
        ⟨⟨false,5287820⟩,⟨false,5307223⟩⟩, ⟨⟨true,563611⟩,⟨true,560581⟩⟩,
        ⟨⟨false,61097⟩,⟨false,62121⟩⟩, ⟨⟨true,7044⟩,⟨true,6246⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6372024336253⟩,⟨false,6373613902393⟩⟩,
        ⟨⟨true,497219722825⟩,⟨true,496736539551⟩⟩,
        ⟨⟨false,48155079219⟩,⟨false,48225205253⟩⟩, ⟨⟨true,4663426428⟩,⟨true,4654080028⟩⟩,
        ⟨⟨false,482455335⟩,⟨false,483656136⟩⟩, ⟨⟨true,49748339⟩,⟨true,49596564⟩⟩,
        ⟨⟨false,5318648⟩,⟨false,5338140⟩⟩, ⟨⟨true,566957⟩,⟨true,563913⟩⟩,
        ⟨⟨false,61462⟩,⟨false,62497⟩⟩, ⟨⟨true,7088⟩,⟨true,6285⟩⟩,
        ⟨⟨false,455⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5250454043809⟩,⟨false,5256777689367⟩⟩, [
        ⟨⟨false,5218861277288⟩,⟨false,5225189600964⟩⟩,
        ⟨⟨true,573704612893⟩,⟨true,572573615463⟩⟩,
        ⟨⟨false,62903102013⟩,⟨false,63075997294⟩⟩, ⟨⟨true,6944222450⟩,⟨true,6919777337⟩⟩,
        ⟨⟨false,762227869⟩,⟨false,765526461⟩⟩, ⟨⟨true,84501906⟩,⟨true,84070308⟩⟩,
        ⟨⟨false,9284462⟩,⟨false,9339745⟩⟩, ⟨⟨true,1033623⟩,⟨true,1026628⟩⟩,
        ⟨⟨false,113645⟩,⟨false,114549⟩⟩, ⟨⟨true,12727⟩,⟨true,12577⟩⟩,
        ⟨⟨false,1373⟩,⟨false,1436⟩⟩, ⟨⟨true,185⟩,⟨true,128⟩⟩], [
        ⟨⟨false,5250454043809⟩,⟨false,5256777689367⟩⟩,
        ⟨⟨true,577182267592⟩,⟨true,576049065760⟩⟩,
        ⟨⟨false,63285933084⟩,⟨false,63459374742⟩⟩, ⟨⟨true,6986541527⟩,⟨true,6962002221⟩⟩,
        ⟨⟨false,766891096⟩,⟨false,770203893⟩⟩, ⟨⟨true,85019548⟩,⟨true,84585957⟩⟩,
        ⟨⟨false,9341552⟩,⟨false,9397103⟩⟩, ⟨⟨true,1039986⟩,⟨true,1032956⟩⟩,
        ⟨⟨false,114345⟩,⟨false,115258⟩⟩, ⟨⟨true,12805⟩,⟨true,12656⟩⟩,
        ⟨⟨false,1383⟩,⟨false,1447⟩⟩, ⟨⟨true,185⟩,⟨true,130⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8576660582555⟩,⟨false,8586496203933⟩⟩, [
        ⟨⟨false,8529852289074⟩,⟨false,8539698700880⟩⟩,
        ⟨⟨true,890827533014⟩,⟨true,889097289203⟩⟩,
        ⟨⟨false,93216433169⟩,⟨false,93472316019⟩⟩, ⟨⟨true,9862924385⟩,⟨true,9828021047⟩⟩,
        ⟨⟨false,1041730894⟩,⟨false,1046278486⟩⟩, ⟨⟨true,111554459⟩,⟨true,110978725⟩⟩,
        ⟨⟨false,11879356⟩,⟨false,11950912⟩⟩, ⟨⟨true,1286091⟩,⟨true,1277267⟩⟩,
        ⟨⟨false,137879⟩,⟨false,139014⟩⟩, ⟨⟨true,15123⟩,⟨true,14901⟩⟩,
        ⟨⟨false,1577⟩,⟨false,1694⟩⟩, ⟨⟨true,233⟩,⟨true,124⟩⟩], [
        ⟨⟨false,8576660582555⟩,⟨false,8586496203933⟩⟩,
        ⟨⟨true,895765632120⟩,⟨true,894032519457⟩⟩,
        ⟨⟨false,93739560613⟩,⟨false,93996175831⟩⟩, ⟨⟨true,9918780090⟩,⟨true,9883752707⟩⟩,
        ⟨⟨false,1047696655⟩,⟨false,1052262504⟩⟩, ⟨⟨true,112198428⟩,⟨true,111620191⟩⟩,
        ⟨⟨false,11948618⟩,⟨false,12020503⟩⟩, ⟨⟨true,1293641⟩,⟨true,1284774⟩⟩,
        ⟨⟨false,138692⟩,⟨false,139839⟩⟩, ⟨⟨true,15214⟩,⟨true,14994⟩⟩,
        ⟨⟨false,1587⟩,⟨false,1705⟩⟩, ⟨⟨true,233⟩,⟨true,126⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10665882578965⟩,⟨false,10677613899272⟩⟩, [
        ⟨⟨false,10612134621479⟩,⟨false,10623881554496⟩⟩,
        ⟨⟨true,1060638747919⟩,⟨true,1058597071154⟩⟩,
        ⟨⟨false,107048440059⟩,⟨false,107342783374⟩⟩,
        ⟨⟨true,10998700905⟩,⟨true,10959562787⟩⟩, ⟨⟨false,1134521769⟩,⟨false,1139507682⟩⟩,
        ⟨⟨true,119225365⟩,⟨true,118605941⟩⟩, ⟨⟨false,12507734⟩,⟨false,12583559⟩⟩,
        ⟨⟨true,1338400⟩,⟨true,1329141⟩⟩, ⟨⟨false,142151⟩,⟨false,143369⟩⟩,
        ⟨⟨true,15508⟩,⟨true,15232⟩⟩, ⟨⟨false,1581⟩,⟨false,1747⟩⟩, ⟨⟨true,265⟩,⟨true,108⟩⟩], [
        ⟨⟨false,10665882578965⟩,⟨false,10677613899272⟩⟩,
        ⟨⟨true,1066144708554⟩,⟨true,1064100011762⟩⟩,
        ⟨⟨false,107618122323⟩,⟨false,107913256002⟩⟩,
        ⟨⟨true,11058391939⟩,⟨true,11019121192⟩⟩, ⟨⟨false,1140802812⟩,⟨false,1145808004⟩⟩,
        ⟨⟨true,119895477⟩,⟨true,119273444⟩⟩, ⟨⟨false,12579150⟩,⟨false,12655316⟩⟩,
        ⟨⟨true,1346130⟩,⟨true,1336824⟩⟩, ⟨⟨false,142975⟩,⟨false,144207⟩⟩,
        ⟨⟨true,15602⟩,⟨true,15327⟩⟩, ⟨⟨false,1591⟩,⟨false,1758⟩⟩, ⟨⟨true,265⟩,⟨true,110⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11966959551930⟩,⟨false,11979678339516⟩⟩, [
        ⟨⟨false,11910267228898⟩,⟨false,11923004744312⟩⟩,
        ⟨⟨true,1147930885259⟩,⟨true,1145729983835⟩⟩,
        ⟨⟨false,112918739015⟩,⟨false,113230211656⟩⟩,
        ⟨⟨true,11397236738⟩,⟨true,11356496904⟩⟩, ⟨⟨false,1161456725⟩,⟨false,1166582173⟩⟩,
        ⟨⟨true,121071070⟩,⟨true,120439965⟩⟩, ⟨⟨false,12633015⟩,⟨false,12709823⟩⟩,
        ⟨⟨true,1347081⟩,⟨true,1337709⟩⟩, ⟨⟨false,142718⟩,⟨false,143992⟩⟩,
        ⟨⟨true,15574⟩,⟨true,15248⟩⟩, ⟨⟨false,1565⟩,⟨false,1779⟩⟩, ⟨⟨true,297⟩,⟨true,92⟩⟩], [
        ⟨⟨false,11966959551930⟩,⟨false,11979678339516⟩⟩,
        ⟨⟨true,1153635949217⟩,⟨true,1151432015755⟩⟩,
        ⟨⟨false,113501931202⟩,⟨false,113814210480⟩⟩,
        ⟨⟨true,11457849872⟩,⟨true,11416975226⟩⟩, ⟨⟨false,1167800617⟩,⟨false,1172945567⟩⟩,
        ⟨⟨true,121745512⟩,⟨true,121111774⟩⟩, ⟨⟨false,12704729⟩,⟨false,12781874⟩⟩,
        ⟨⟨true,1354833⟩,⟨true,1345414⟩⟩, ⟨⟨false,143542⟩,⟨false,144831⟩⟩,
        ⟨⟨true,15668⟩,⟨true,15343⟩⟩, ⟨⟨false,1575⟩,⟨false,1790⟩⟩, ⟨⟨true,297⟩,⟨true,94⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12770308842942⟩,⟨false,12783518173406⟩⟩, [
        ⟨⟨false,12712489670862⟩,⟨false,12725719457966⟩⟩,
        ⟨⟨true,1190336805819⟩,⟨true,1188055702671⟩⟩,
        ⟨⟨false,115165480639⟩,⟨false,115484179328⟩⟩,
        ⟨⟨true,11517751996⟩,⟨true,11476462916⟩⟩, ⟨⟨false,1167898741⟩,⟨false,1173062753⟩⟩,
        ⟨⟨true,121421477⟩,⟨true,120787757⟩⟩, ⟨⟨false,12651873⟩,⟨false,12728883⟩⟩,
        ⟨⟨true,1348145⟩,⟨true,1338714⟩⟩, ⟨⟨false,142750⟩,⟨false,144073⟩⟩,
        ⟨⟨true,15606⟩,⟨true,15232⟩⟩, ⟨⟨false,1549⟩,⟨false,1811⟩⟩, ⟨⟨true,329⟩,⟨true,76⟩⟩], [
        ⟨⟨false,12770308842942⟩,⟨false,12783518173406⟩⟩,
        ⟨⟨true,1196102028645⟩,⟨true,1193817903430⟩⟩,
        ⟨⟨false,115751903830⟩,⟨false,116071413163⟩⟩,
        ⟨⟨true,11578540045⟩,⟨true,11537115679⟩⟩, ⟨⟨false,1174252102⟩,⟨false,1179435650⟩⟩,
        ⟨⟨true,122096437⟩,⟨true,121460083⟩⟩, ⟨⟨false,12723616⟩,⟨false,12800963⟩⟩,
        ⟨⟨true,1355899⟩,⟨true,1346420⟩⟩, ⟨⟨false,143574⟩,⟨false,144912⟩⟩,
        ⟨⟨true,15700⟩,⟨true,15327⟩⟩, ⟨⟨false,1559⟩,⟨false,1822⟩⟩, ⟨⟨true,329⟩,⟨true,78⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13262109224078⟩,⟨false,13275545939904⟩⟩, [
        ⟨⟨false,13203923806014⟩,⟨false,13217381799326⟩⟩,
        ⟨⟨true,1209207531739⟩,⟨true,1206886368632⟩⟩,
        ⟨⟨false,115895459751⟩,⟨false,116216974529⟩⟩,
        ⟨⟨true,11546524860⟩,⟨true,11505073929⟩⟩, ⟨⟨false,1169031721⟩,⟨false,1174204289⟩⟩,
        ⟨⟨true,121467216⟩,⟨true,120833038⟩⟩, ⟨⟨false,12653677⟩,⟨false,12730751⟩⟩,
        ⟨⟨true,1348245⟩,⟨true,1338764⟩⟩, ⟨⟨false,142734⟩,⟨false,144105⟩⟩,
        ⟨⟨true,15638⟩,⟨true,15216⟩⟩, ⟨⟨false,1533⟩,⟨false,1843⟩⟩, ⟨⟨true,361⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13262109224078⟩,⟨false,13275545939904⟩⟩,
        ⟨⟨true,1214987103199⟩,⟨true,1212662923996⟩⟩,
        ⟨⟨false,116482451380⟩,⟨false,116804777638⟩⟩,
        ⟨⟨true,11607335712⟩,⟨true,11565749421⟩⟩, ⟨⟨false,1175385997⟩,⟨false,1180578110⟩⟩,
        ⟨⟨true,122142216⟩,⟨true,121505400⟩⟩, ⟨⟨false,12725421⟩,⟨false,12802834⟩⟩,
        ⟨⟨true,1355999⟩,⟨true,1346470⟩⟩, ⟨⟨false,143558⟩,⟨false,144944⟩⟩,
        ⟨⟨true,15732⟩,⟨true,15311⟩⟩, ⟨⟨false,1543⟩,⟨false,1854⟩⟩, ⟨⟨true,361⟩,⟨true,62⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13560617467088⟩,⟨false,13574147960388⟩⟩, [
        ⟨⟨false,13502344581118⟩,⟨false,13515896661729⟩⟩,
        ⟨⟨true,1216328148135⟩,⟨true,1213986897707⟩⟩,
        ⟨⟨false,116069581651⟩,⟨false,116392047980⟩⟩,
        ⟨⟨true,11550946293⟩,⟨true,11509459267⟩⟩, ⟨⟨false,1169144724⟩,⟨false,1174318580⟩⟩,
        ⟨⟨true,121470248⟩,⟨true,120835990⟩⟩, ⟨⟨false,12653733⟩,⟨false,12730856⟩⟩,
        ⟨⟨true,1348277⟩,⟨true,1338748⟩⟩, ⟨⟨false,142718⟩,⟨false,144137⟩⟩,
        ⟨⟨true,15670⟩,⟨true,15200⟩⟩, ⟨⟨false,1517⟩,⟨false,1875⟩⟩, ⟨⟨true,393⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13560617467088⟩,⟨false,13574147960388⟩⟩,
        ⟨⟨true,1222109920935⟩,⟨true,1219765655840⟩⟩,
        ⟨⟨false,116656630042⟩,⟨false,116979907990⟩⟩,
        ⟨⟨true,11611758648⟩,⟨true,11570136249⟩⟩, ⟨⟨false,1175499040⟩,⟨false,1180692442⟩⟩,
        ⟨⟨true,122145250⟩,⟨true,121508352⟩⟩, ⟨⟨false,12725477⟩,⟨false,12802939⟩⟩,
        ⟨⟨true,1356031⟩,⟨true,1346454⟩⟩, ⟨⟨false,143542⟩,⟨false,144976⟩⟩,
        ⟨⟨true,15764⟩,⟨true,15295⟩⟩, ⟨⟨false,1527⟩,⟨false,1886⟩⟩, ⟨⟨true,393⟩,⟨true,46⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13740259026106⟩,⟨false,13753819344294⟩⟩, [
        ⟨⟨false,13681976896842⟩,⟨false,13695558865751⟩⟩,
        ⟨⟨true,1217989038036⟩,⟨true,1215637478566⟩⟩,
        ⟨⟨false,116087896043⟩,⟨false,116410578540⟩⟩,
        ⟨⟨true,11551173970⟩,⟨true,11509682975⟩⟩, ⟨⟨false,1169147595⟩,⟨false,1174321555⟩⟩,
        ⟨⟨true,121470315⟩,⟨true,120836008⟩⟩, ⟨⟨false,12653717⟩,⟨false,12730888⟩⟩,
        ⟨⟨true,1348309⟩,⟨true,1338732⟩⟩, ⟨⟨false,142702⟩,⟨false,144169⟩⟩,
        ⟨⟨true,15702⟩,⟨true,15184⟩⟩, ⟨⟨false,1501⟩,⟨false,1907⟩⟩, ⟨⟨true,425⟩,⟨true,28⟩⟩], [
        ⟨⟨false,13740259026106⟩,⟨false,13753819344294⟩⟩,
        ⟨⟨true,1223770923686⟩,⟨true,1221416349545⟩⟩,
        ⟨⟨false,116674945892⟩,⟨false,116998440016⟩⟩,
        ⟨⟨true,11611986343⟩,⟨true,11570359974⟩⟩, ⟨⟨false,1175501911⟩,⟨false,1180695418⟩⟩,
        ⟨⟨true,122145317⟩,⟨true,121508370⟩⟩, ⟨⟨false,12725461⟩,⟨false,12802971⟩⟩,
        ⟨⟨true,1356063⟩,⟨true,1346438⟩⟩, ⟨⟨false,143526⟩,⟨false,145008⟩⟩,
        ⟨⟨true,15796⟩,⟨true,15279⟩⟩, ⟨⟨false,1511⟩,⟨false,1918⟩⟩, ⟨⟨true,425⟩,⟨true,30⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13847438148525⟩,⟨false,13861015261723⟩⟩, [
        ⟨⟨false,13789153448785⟩,⟨false,13802752238823⟩⟩,
        ⟨⟨true,1217405616572⟩,⟨true,1215048103521⟩⟩,
        ⟨⟨false,116092974412⟩,⟨false,116415729617⟩⟩,
        ⟨⟨true,11551124178⟩,⟨true,11509632133⟩⟩, ⟨⟨false,1169148100⟩,⟨false,1174322119⟩⟩,
        ⟨⟨true,121470330⟩,⟨true,120835975⟩⟩, ⟨⟨false,12653701⟩,⟨false,12730920⟩⟩,
        ⟨⟨true,1348326⟩,⟨true,1338701⟩⟩, ⟨⟨false,142686⟩,⟨false,144201⟩⟩,
        ⟨⟨true,15719⟩,⟨true,15153⟩⟩, ⟨⟨false,1485⟩,⟨false,1939⟩⟩, ⟨⟨true,442⟩,⟨false,3⟩⟩], [
        ⟨⟨false,13847438148525⟩,⟨false,13861015261723⟩⟩,
        ⟨⟨true,1223187476948⟩,⟨true,1220826949457⟩⟩,
        ⟨⟨false,116680024525⟩,⟨false,117003591360⟩⟩,
        ⟨⟨true,11611936548⟩,⟨true,11570309129⟩⟩, ⟨⟨false,1175502416⟩,⟨false,1180695982⟩⟩,
        ⟨⟨true,122145332⟩,⟨true,121508337⟩⟩, ⟨⟨false,12725445⟩,⟨false,12803003⟩⟩,
        ⟨⟨true,1356080⟩,⟨true,1346407⟩⟩, ⟨⟨false,143510⟩,⟨false,145040⟩⟩,
        ⟨⟨true,15813⟩,⟨true,15248⟩⟩, ⟨⟨false,1495⟩,⟨false,1950⟩⟩, ⟨⟨true,442⟩,⟨false,1⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13910833910680⟩,⟨false,13924430989537⟩⟩, [
        ⟨⟨false,13852535623059⟩,⟨false,13866154446808⟩⟩,
        ⟨⟨true,1216124644560⟩,⟨true,1213763162104⟩⟩,
        ⟨⟨false,116120003924⟩,⟨false,116442908781⟩⟩,
        ⟨⟨true,11550531056⟩,⟨true,11509034124⟩⟩, ⟨⟨false,1169161552⟩,⟨false,1174335756⟩⟩,
        ⟨⟨true,121470038⟩,⟨true,120835633⟩⟩, ⟨⟨false,12653687⟩,⟨false,12730955⟩⟩,
        ⟨⟨true,1348342⟩,⟨true,1338669⟩⟩, ⟨⟨false,142670⟩,⟨false,144233⟩⟩,
        ⟨⟨true,15735⟩,⟨true,15121⟩⟩, ⟨⟨false,1469⟩,⟨false,1971⟩⟩, ⟨⟨true,458⟩,⟨false,35⟩⟩], [
        ⟨⟨false,13910833910680⟩,⟨false,13924430989537⟩⟩,
        ⟨⟨true,1221906206725⟩,⟨true,1219541710610⟩⟩,
        ⟨⟨false,116707060811⟩,⟨false,117030777298⟩⟩,
        ⟨⟨true,11611343267⟩,⟨true,11569710962⟩⟩, ⟨⟨false,1175515876⟩,⟨false,1180709625⟩⟩,
        ⟨⟨true,122145040⟩,⟨true,121507995⟩⟩, ⟨⟨false,12725431⟩,⟨false,12803038⟩⟩,
        ⟨⟨true,1356096⟩,⟨true,1346375⟩⟩, ⟨⟨false,143494⟩,⟨false,145072⟩⟩,
        ⟨⟨true,15829⟩,⟨true,15216⟩⟩, ⟨⟨false,1479⟩,⟨false,1982⟩⟩, ⟨⟨true,458⟩,⟨false,33⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13948012449296⟩,⟨false,13961627287073⟩⟩, [
        ⟨⟨false,13889690907628⟩,⟨false,13903327559752⟩⟩,
        ⟨⟨true,1214822106374⟩,⟨true,1212457860615⟩⟩,
        ⟨⟨false,116166339315⟩,⟨false,116489420025⟩⟩,
        ⟨⟨true,11548858875⟩,⟨true,11507352954⟩⟩, ⟨⟨false,1169222719⟩,⟨false,1174397388⟩⟩,
        ⟨⟨true,121467793⟩,⟨true,120833322⟩⟩, ⟨⟨false,12653747⟩,⟨false,12731064⟩⟩,
        ⟨⟨true,1348358⟩,⟨true,1338637⟩⟩, ⟨⟨false,142654⟩,⟨false,144265⟩⟩,
        ⟨⟨true,15751⟩,⟨true,15089⟩⟩, ⟨⟨false,1453⟩,⟨false,2003⟩⟩, ⟨⟨true,474⟩,⟨false,67⟩⟩], [
        ⟨⟨false,13948012449296⟩,⟨false,13961627287073⟩⟩,
        ⟨⟨true,1220602829399⟩,⟨true,1218235571024⟩⟩,
        ⟨⟨false,116753426906⟩,⟨false,117077319257⟩⟩,
        ⟨⟨true,11609669948⟩,⟨true,11568028653⟩⟩, ⟨⟨false,1175577084⟩,⟨false,1180771301⟩⟩,
        ⟨⟨true,122142793⟩,⟨true,121505680⟩⟩, ⟨⟨false,12725491⟩,⟨false,12803147⟩⟩,
        ⟨⟨true,1356112⟩,⟨true,1346343⟩⟩, ⟨⟨false,143478⟩,⟨false,145104⟩⟩,
        ⟨⟨true,15845⟩,⟨true,15184⟩⟩, ⟨⟨false,1463⟩,⟨false,2014⟩⟩, ⟨⟨true,474⟩,⟨false,65⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13969629998590⟩,⟨false,13983258777313⟩⟩, [
        ⟨⟨false,13911281205425⟩,⟨false,13924931852643⟩⟩,
        ⟨⟨true,1213742982151⟩,⟨true,1211376770608⟩⟩,
        ⟨⟨false,116220668283⟩,⟨false,116543918232⟩⟩,
        ⟨⟨true,11546103635⟩,⟨true,11504585719⟩⟩, ⟨⟨false,1169363437⟩,⟨false,1174538925⟩⟩,
        ⟨⟨true,121460577⟩,⟨true,120826010⟩⟩, ⟨⟨false,12654099⟩,⟨false,12731467⟩⟩,
        ⟨⟨true,1348363⟩,⟨true,1338594⟩⟩, ⟨⟨false,142638⟩,⟨false,144297⟩⟩,
        ⟨⟨true,15767⟩,⟨true,15057⟩⟩, ⟨⟨false,1437⟩,⟨false,2035⟩⟩, ⟨⟨true,490⟩,⟨false,99⟩⟩], [
        ⟨⟨false,13969629998590⟩,⟨false,13983258777313⟩⟩,
        ⟨⟨true,1219522323206⟩,⟨true,1217153099940⟩⟩,
        ⟨⟨false,116807826470⟩,⟨false,117131888092⟩⟩,
        ⟨⟨true,11606911079⟩,⟨true,11565257781⟩⟩, ⟨⟨false,1175717989⟩,⟨false,1180913027⟩⟩,
        ⟨⟨true,122135566⟩,⟨true,121498359⟩⟩, ⟨⟨false,12725845⟩,⟨false,12803550⟩⟩,
        ⟨⟨true,1356117⟩,⟨true,1346300⟩⟩, ⟨⟨false,143462⟩,⟨false,145136⟩⟩,
        ⟨⟨true,15861⟩,⟨true,15152⟩⟩, ⟨⟨false,1447⟩,⟨false,2046⟩⟩, ⟨⟨true,490⟩,⟨false,97⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13982092426390⟩,⟨false,13995731382085⟩⟩, [
        ⟨⟨false,13923717177516⟩,⟨false,13937378037322⟩⟩,
        ⟨⟨true,1212934834905⟩,⟨true,1210567197025⟩⟩,
        ⟨⟨false,116273412975⟩,⟨false,116596811044⟩⟩,
        ⟨⟨true,11542646103⟩,⟨true,11501114879⟩⟩, ⟨⟨false,1169591061⟩,⟨false,1174767686⟩⟩,
        ⟨⟨true,121445549⟩,⟨true,120810846⟩⟩, ⟨⟨false,12655075⟩,⟨false,12732498⟩⟩,
        ⟨⟨true,1348320⟩,⟨true,1338503⟩⟩, ⟨⟨false,142622⟩,⟨false,144329⟩⟩,
        ⟨⟨true,15783⟩,⟨true,15025⟩⟩, ⟨⟨false,1421⟩,⟨false,2067⟩⟩, ⟨⟨true,506⟩,⟨false,131⟩⟩], [
        ⟨⟨false,13982092426390⟩,⟨false,13995731382085⟩⟩,
        ⟨⟨true,1218712441687⟩,⟨true,1216341792670⟩⟩,
        ⟨⟨false,116860685342⟩,⟨false,117184895167⟩⟩,
        ⟨⟨true,11603445997⟩,⟨true,11561779378⟩⟩, ⟨⟨false,1175946115⟩,⟨false,1181142293⟩⟩,
        ⟨⟨true,122120501⟩,⟨true,121483163⟩⟩, ⟨⟨false,12726825⟩,⟨false,12804581⟩⟩,
        ⟨⟨true,1356074⟩,⟨true,1346209⟩⟩, ⟨⟨false,143446⟩,⟨false,145168⟩⟩,
        ⟨⟨true,15877⟩,⟨true,15120⟩⟩, ⟨⟨false,1431⟩,⟨false,2078⟩⟩, ⟨⟨true,506⟩,⟨false,129⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13989215720983⟩,⟨false,14002861748939⟩⟩, [
        ⟨⟨false,13930817570781⟩,⟨false,13944485522762⟩⟩,
        ⟨⟨true,1212366346579⟩,⟨true,1209997678193⟩⟩,
        ⟨⟨false,116319060188⟩,⟨false,116642580440⟩⟩,
        ⟨⟨true,11538970203⟩,⟨true,11497425790⟩⟩, ⟨⟨false,1169887928⟩,⟨false,1175065910⟩⟩,
        ⟨⟨true,121421525⟩,⟨true,120786647⟩⟩, ⟨⟨false,12657008⟩,⟨false,12734485⟩⟩,
        ⟨⟨true,1348184⟩,⟨true,1338318⟩⟩, ⟨⟨false,142610⟩,⟨false,144365⟩⟩,
        ⟨⟨true,15799⟩,⟨true,14993⟩⟩, ⟨⟨false,1405⟩,⟨false,2099⟩⟩, ⟨⟨true,522⟩,⟨false,163⟩⟩], [
        ⟨⟨false,13989215720983⟩,⟨false,14002861748939⟩⟩,
        ⟨⟨true,1218142109089⟩,⟨true,1215770429588⟩⟩,
        ⟨⟨false,116906481507⟩,⟨false,117230813651⟩⟩,
        ⟨⟨true,11599758029⟩,⟨true,11558078204⟩⟩, ⟨⟨false,1176243963⟩,⟨false,1181441501⟩⟩,
        ⟨⟨true,122096395⟩,⟨true,121458884⟩⟩, ⟨⟨false,12728762⟩,⟨false,12806577⟩⟩,
        ⟨⟨true,1355937⟩,⟨true,1346024⟩⟩, ⟨⟨false,143434⟩,⟨false,145204⟩⟩,
        ⟨⟨true,15893⟩,⟨true,15088⟩⟩, ⟨⟨false,1415⟩,⟨false,2110⟩⟩, ⟨⟨true,522⟩,⟨false,161⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13993252557925⟩,⟨false,14006903323358⟩⟩, [
        ⟨⟨false,13934836081457⟩,⟨false,13948508779827⟩⟩,
        ⟨⟨true,1211983701239⟩,⟨true,1209614302470⟩⟩,
        ⟨⟨false,116355571440⟩,⟨false,116679188629⟩⟩,
        ⟨⟨true,11535479219⟩,⟨true,11493922694⟩⟩, ⟨⟨false,1170222401⟩,⟨false,1175401836⟩⟩,
        ⟨⟨true,121389431⟩,⟨true,120754347⟩⟩, ⟨⟨false,12660075⟩,⟨false,12737617⟩⟩,
        ⟨⟨true,1347909⟩,⟨true,1337995⟩⟩, ⟨⟨false,142615⟩,⟨false,144418⟩⟩,
        ⟨⟨true,15815⟩,⟨true,14961⟩⟩, ⟨⟨false,1389⟩,⟨false,2131⟩⟩, ⟨⟨true,538⟩,⟨false,195⟩⟩], [
        ⟨⟨false,13993252557925⟩,⟨false,14006903323358⟩⟩,
        ⟨⟨true,1217757711440⟩,⟨true,1215385301080⟩⟩,
        ⟨⟨false,116943160658⟩,⟨false,117267589918⟩⟩,
        ⟨⟨true,11596250925⟩,⟨true,11554558958⟩⟩, ⟨⟨false,1176579985⟩,⟨false,1181778982⟩⟩,
        ⟨⟨true,122064155⟩,⟨true,121426434⟩⟩, ⟨⟨false,12731844⟩,⟨false,12809723⟩⟩,
        ⟨⟨true,1355662⟩,⟨true,1345699⟩⟩, ⟨⟨false,143439⟩,⟨false,145258⟩⟩,
        ⟨⟨true,15909⟩,⟨true,15056⟩⟩, ⟨⟨false,1399⟩,⟨false,2142⟩⟩, ⟨⟨true,538⟩,⟨false,193⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13995520769483⟩,⟨false,14009174616952⟩⟩, [
        ⟨⟨false,13937090457854⟩,⟨false,13950766240390⟩⟩,
        ⟨⟨true,1211734698725⟩,⟨true,1209364793465⟩⟩,
        ⟨⟨false,116383117268⟩,⟨false,116706809203⟩⟩,
        ⟨⟨true,11532427261⟩,⟨true,11490860247⟩⟩, ⟨⟨false,1170561057⟩,⟨false,1175741935⟩⟩,
        ⟨⟨true,121351813⟩,⟨true,120716500⟩⟩, ⟨⟨false,12664242⟩,⟨false,12741852⟩⟩,
        ⟨⟨true,1347466⟩,⟨true,1337501⟩⟩, ⟨⟨false,142642⟩,⟨false,144494⟩⟩,
        ⟨⟨true,15831⟩,⟨true,14929⟩⟩, ⟨⟨false,1373⟩,⟨false,2163⟩⟩, ⟨⟨true,554⟩,⟨false,227⟩⟩], [
        ⟨⟨false,13995520769483⟩,⟨false,14009174616952⟩⟩,
        ⟨⟨true,1217507176010⟩,⟨true,1215134258341⟩⟩,
        ⟨⟨false,116970876599⟩,⟨false,117295380814⟩⟩,
        ⟨⟨true,11593180063⟩,⟨true,11551477568⟩⟩, ⟨⟨false,1176920748⟩,⟨false,1182121192⟩⟩,
        ⟨⟨true,122026301⟩,⟨true,121388350⟩⟩, ⟨⟨false,12736037⟩,⟨false,12813987⟩⟩,
        ⟨⟨true,1355216⟩,⟨true,1345201⟩⟩, ⟨⟨false,143467⟩,⟨false,145335⟩⟩,
        ⟨⟨true,15925⟩,⟨true,15024⟩⟩, ⟨⟨false,1383⟩,⟨false,2174⟩⟩, ⟨⟨true,554⟩,⟨false,225⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,265060838839⟩,⟨false,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,265060838839⟩,⟨false,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z69B1
