import Discharge.CalEarly.P3Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z15B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z15D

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

private def midA : Iv := ⟨⟨false,22397725321614⟩,⟨false,22399764768015⟩⟩
private def halfA : Iv := ⟨⟨false,4006208694300⟩,⟨false,4006272083470⟩⟩
private def midB : Iv := ⟨⟨false,30587994622165⟩,⟨false,30589046039950⟩⟩
private def halfB : Iv := ⟨⟨false,4183009188466⟩,⟨false,4184060606251⟩⟩
private def midDiff : Iv := ⟨⟨true,8190269300554⟩,⟨true,8189281271934⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133302935676⟩,⟨true,4133250719941⟩⟩,
    ⟨⟨false,131918655573⟩,⟨false,131919584730⟩⟩, ⟨⟨false,1166954128⟩,⟨false,1167045054⟩⟩,
    ⟨⟨true,13629567⟩,⟨true,13629431⟩⟩, ⟨⟨true,1035657⟩,⟨true,1035565⟩⟩,
    ⟨⟨false,10995⟩,⟨false,11000⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133247547912⟩,⟨false,4133306143753⟩⟩,
    ⟨⟨false,133150847441⟩,⟨false,133186877145⟩⟩, ⟨⟨false,1480648559⟩,⟨false,1481321886⟩⟩,
    ⟨⟨true,12898330⟩,⟨true,12885429⟩⟩, ⟨⟨true,1354203⟩,⟨true,1352909⟩⟩,
    ⟨⟨false,6176⟩,⟨false,6200⟩⟩, ⟨⟨false,2123⟩,⟨false,2131⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1766514899890⟩,⟨false,1767093021466⟩⟩, [
        ⟨⟨false,1755438253863⟩,⟨false,1756021585111⟩⟩,
        ⟨⟨true,196825841874⟩,⟨true,196670366794⟩⟩,
        ⟨⟨false,22064259501⟩,⟨false,22092037779⟩⟩, ⟨⟨true,2483052841⟩,⟨true,2478745494⟩⟩,
        ⟨⟨false,278843698⟩,⟨false,279464663⟩⟩, ⟨⟨true,31495760⟩,⟨true,31410090⟩⟩,
        ⟨⟨false,3542809⟩,⟨false,3554317⟩⟩, ⟨⟨true,401645⟩,⟨true,400106⟩⟩,
        ⟨⟨false,45230⟩,⟨false,45458⟩⟩, ⟨⟨true,5171⟩,⟨true,5099⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1766514899890⟩,⟨false,1767093021466⟩⟩,
        ⟨⟨true,198070236481⟩,⟨true,197914750527⟩⟩,
        ⟨⟨false,22204246186⟩,⟨false,22232094165⟩⟩, ⟨⟨true,2498837369⟩,⟨true,2494514301⟩⟩,
        ⟨⟨false,280622315⟩,⟨false,281245964⟩⟩, ⟨⟨true,31697047⟩,⟨true,31610969⟩⟩,
        ⟨⟨false,3565527⟩,⟨false,3577085⟩⟩, ⟨⟨true,404224⟩,⟨true,402680⟩⟩,
        ⟨⟨false,45523⟩,⟨false,45748⟩⟩, ⟨⟨true,5204⟩,⟨true,5133⟩⟩,
        ⟨⟨false,557⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3058515654633⟩,⟨false,3059467587112⟩⟩, [
        ⟨⟨false,3041292343577⟩,⟨false,3042253299550⟩⟩,
        ⟨⟨true,322328374371⟩,⟨true,322070119415⟩⟩,
        ⟨⟨false,34315973011⟩,⟨false,34360400112⟩⟩, ⟨⟨true,3684524041⟩,⟨true,3677924270⟩⟩,
        ⟨⟨false,396427668⟩,⟨false,397340041⟩⟩, ⟨⟨true,43080997⟩,⟨true,42959976⟩⟩,
        ⟨⟨false,4679273⟩,⟨false,4694960⟩⟩, ⟨⟨true,514154⟩,⟨true,512102⟩⟩,
        ⟨⟨false,56269⟩,⟨false,56592⟩⟩, ⟨⟨true,6294⟩,⟨true,6168⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3058515654633⟩,⟨false,3059467587112⟩⟩,
        ⟨⟨true,324174359409⟩,⟨true,323916133826⟩⟩,
        ⟨⟨false,34514952304⟩,⟨false,34559478595⟩⟩, ⟨⟨true,3706109528⟩,⟨true,3699487779⟩⟩,
        ⟨⟨false,398776475⟩,⟨false,399692479⟩⟩, ⟨⟨true,43338615⟩,⟨true,43217054⟩⟩,
        ⟨⟨false,4707537⟩,⟨false,4723295⟩⟩, ⟨⟨true,517287⟩,⟨true,515228⟩⟩,
        ⟨⟨false,56616⟩,⟨false,56939⟩⟩, ⟨⟨true,6333⟩,⟨true,6207⟩⟩,
        ⟨⟨false,641⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3995661256788⟩,⟨false,3996848819734⟩⟩, [
        ⟨⟨false,3975208081316⟩,⟨false,3976407283334⟩⟩,
        ⟨⟨true,399855769099⟩,⟨true,399529880515⟩⟩,
        ⟨⟨false,40756979324⟩,⟨false,40811127890⟩⟩, ⟨⟨true,4222625470⟩,⟨true,4214863864⟩⟩,
        ⟨⟨false,441299436⟩,⟨false,442339123⟩⟩, ⟨⟨true,46853317⟩,⟨true,46718994⟩⟩,
        ⟨⟨false,4994911⟩,⟨false,5011969⟩⟩, ⟨⟨true,540871⟩,⟨true,538654⟩⟩,
        ⟨⟨false,58487⟩,⟨false,58870⟩⟩, ⟨⟨true,6509⟩,⟨true,6332⟩⟩,
        ⟨⟨false,632⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3995661256788⟩,⟨false,3996848819734⟩⟩,
        ⟨⟨true,401970964877⟩,⟨true,401645146975⟩⟩,
        ⟨⟨false,40978460039⟩,⟨false,41032719514⟩⟩, ⟨⟨true,4246098265⟩,⟨true,4238312393⟩⟩,
        ⟨⟨false,443806532⟩,⟨false,444850156⟩⟩, ⟨⟨true,47124288⟩,⟨true,46989397⟩⟩,
        ⟨⟨false,5024301⟩,⟨false,5041432⟩⟩, ⟨⟨true,544100⟩,⟨true,541874⟩⟩,
        ⟨⟨false,58842⟩,⟨false,59224⟩⟩, ⟨⟨true,6548⟩,⟨true,6371⟩⟩,
        ⟨⟨false,633⟩,⟨false,789⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4669801442754⟩,⟨false,4671132993922⟩⟩, [
        ⟨⟨false,4647769950545⟩,⟨false,4649114819807⟩⟩,
        ⟨⟨true,445829540065⟩,⟨true,445459219342⟩⟩,
        ⟨⟨false,43905439109⟩,⟨false,43965079125⟩⟩, ⟨⟨true,4439810642⟩,⟨true,4431497220⟩⟩,
        ⟨⟨false,456259526⟩,⟨false,457349759⟩⟩, ⟨⟨true,47894495⟩,⟨true,47755748⟩⟩,
        ⟨⟨false,5066994⟩,⟨false,5084454⟩⟩, ⟨⟨true,545955⟩,⟨true,543663⟩⟩,
        ⟨⟨false,58814⟩,⟨false,59248⟩⟩, ⟨⟨true,6558⟩,⟨true,6333⟩⟩,
        ⟨⟨false,616⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4669801442754⟩,⟨false,4671132993922⟩⟩,
        ⟨⟨true,448053306462⟩,⟨true,447683084263⟩⟩,
        ⟨⟨false,44134419382⟩,⟨false,44194174624⟩⟩, ⟨⟨true,4463803921⟩,⟨true,4455465491⟩⟩,
        ⟨⟨false,458802769⟩,⟨false,459897014⟩⟩, ⟨⟨true,48167995⟩,⟨true,48028673⟩⟩,
        ⟨⟨false,5096559⟩,⟨false,5114091⟩⟩, ⟨⟨true,549196⟩,⟨true,546895⟩⟩,
        ⟨⟨false,59170⟩,⟨false,59603⟩⟩, ⟨⟨true,6597⟩,⟨true,6372⟩⟩,
        ⟨⟨false,617⟩,⟨false,821⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5150742885466⟩,⟨false,5152158980534⟩⟩, [
        ⟨⟨false,5128016228832⟩,⟨false,5129446637397⟩⟩,
        ⟨⟨true,471585915473⟩,⟨true,471186382745⟩⟩,
        ⟨⟨false,45292265507⟩,⟨false,45354863229⟩⟩, ⟨⟨true,4515259655⟩,⟨true,4506707777⟩⟩,
        ⟨⟨false,460362220⟩,⟨false,461469914⟩⟩, ⟨⟨true,48120777⟩,⟨true,47980789⟩⟩,
        ⟨⟨false,5079390⟩,⟨false,5096963⟩⟩, ⟨⟨true,546672⟩,⟨true,544326⟩⟩,
        ⟨⟨false,58828⟩,⟨false,59310⟩⟩, ⟨⟨true,6590⟩,⟨true,6317⟩⟩,
        ⟨⟨false,600⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5150742885466⟩,⟨false,5152158980534⟩⟩,
        ⟨⟨true,473847367731⟩,⟨true,473447947971⟩⟩,
        ⟨⟨false,45523302322⟩,⟨false,45586016716⟩⟩, ⟨⟨true,4539365954⟩,⟨true,4530788860⟩⟩,
        ⟨⟨false,462911687⟩,⟨false,464023405⟩⟩, ⟨⟨true,48394622⟩,⟨true,48254060⟩⟩,
        ⟨⟨false,5108973⟩,⟨false,5126620⟩⟩, ⟨⟨true,549913⟩,⟨true,547560⟩⟩,
        ⟨⟨false,59184⟩,⟨false,59666⟩⟩, ⟨⟨true,6629⟩,⟨true,6356⟩⟩,
        ⟨⟨false,601⟩,⟨false,853⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5491020223560⟩,⟨false,5492483288946⟩⟩, [
        ⟨⟨false,5468034041708⟩,⟨false,5469511948765⟩⟩,
        ⟨⟨true,484792164846⟩,⟨true,484373349460⟩⟩,
        ⟨⟨false,45809842859⟩,⟨false,45873917036⟩⟩, ⟨⟨true,4535894900⟩,⟨true,4527254418⟩⟩,
        ⟨⟨false,461186617⟩,⟨false,462299155⟩⟩, ⟨⟨true,48154450⟩,⟨true,48014182⟩⟩,
        ⟨⟨false,5080735⟩,⟨false,5098364⟩⟩, ⟨⟨true,546752⟩,⟨true,544357⟩⟩,
        ⟨⟨false,58812⟩,⟨false,59342⟩⟩, ⟨⟨true,6622⟩,⟨true,6301⟩⟩,
        ⟨⟨false,584⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5491020223560⟩,⟨false,5492483288946⟩⟩,
        ⟨⟨true,487063913954⟩,⟨true,486645217128⟩⟩,
        ⟨⟨false,46041293044⟩,⟨false,46105484311⟩⟩, ⟨⟨true,4560017992⟩,⟨true,4551352250⟩⟩,
        ⟨⟨false,463736767⟩,⟨false,464853336⟩⟩, ⟨⟨true,48428322⟩,⟨true,48287483⟩⟩,
        ⟨⟨false,5110318⟩,⟨false,5128022⟩⟩, ⟨⟨true,549993⟩,⟨true,547591⟩⟩,
        ⟨⟨false,59168⟩,⟨false,59698⟩⟩, ⟨⟨true,6661⟩,⟨true,6340⟩⟩,
        ⟨⟨false,585⟩,⟨false,885⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5729786337229⟩,⟨false,5731273357796⟩⟩, [
        ⟨⟨false,5706729362603⟩,⟨false,5708231454676⟩⟩,
        ⟨⟨true,490516431410⟩,⟨true,490084793188⟩⟩,
        ⟨⟨false,45950856877⟩,⟨false,46015567692⟩⟩, ⟨⟨true,4539499678⟩,⟨true,4530834424⟩⟩,
        ⟨⟨false,461279707⟩,⟨false,462393156⟩⟩, ⟨⟨true,48156971⟩,⟨true,48016632⟩⟩,
        ⟨⟨false,5080778⟩,⟨false,5098455⟩⟩, ⟨⟨true,546784⟩,⟨true,544341⟩⟩,
        ⟨⟨false,58796⟩,⟨false,59374⟩⟩, ⟨⟨true,6654⟩,⟨true,6285⟩⟩,
        ⟨⟨false,568⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5729786337229⟩,⟨false,5731273357796⟩⟩,
        ⟨⟨true,492789976387⟩,⟨true,492358457986⟩⟩,
        ⟨⟨false,46182353795⟩,⟨false,46247181798⟩⟩, ⟨⟨true,4563624014⟩,⟨true,4554933500⟩⟩,
        ⟨⟨false,463829891⟩,⟨false,464947376⟩⟩, ⟨⟨true,48430846⟩,⟨true,48289935⟩⟩,
        ⟨⟨false,5110361⟩,⟨false,5128113⟩⟩, ⟨⟨true,550025⟩,⟨true,547575⟩⟩,
        ⟨⟨false,59152⟩,⟨false,59730⟩⟩, ⟨⟨true,6693⟩,⟨true,6324⟩⟩,
        ⟨⟨false,569⟩,⟨false,917⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5895940487040⟩,⟨false,5897437920385⟩⟩, [
        ⟨⟨false,5872875175724⟩,⟨false,5874387734749⟩⟩,
        ⟨⟨true,492021197947⟩,⟨true,491580943059⟩⟩,
        ⟨⟨false,45967385390⟩,⟨false,46032276317⟩⟩, ⟨⟨true,4539705131⟩,⟨true,4531036555⟩⟩,
        ⟨⟨false,461282310⟩,⟨false,462395852⟩⟩, ⟨⟨true,48157034⟩,⟨true,48016647⟩⟩,
        ⟨⟨false,5080762⟩,⟨false,5098487⟩⟩, ⟨⟨true,546816⟩,⟨true,544325⟩⟩,
        ⟨⟨false,58780⟩,⟨false,59406⟩⟩, ⟨⟨true,6686⟩,⟨true,6269⟩⟩,
        ⟨⟨false,552⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5895940487040⟩,⟨false,5897437920385⟩⟩,
        ⟨⟨true,494294844830⟩,⟨true,493854709747⟩⟩,
        ⟨⟨false,46198883626⟩,⟨false,46263891753⟩⟩, ⟨⟨true,4563829487⟩,⟨true,4555135648⟩⟩,
        ⟨⟨false,463832495⟩,⟨false,464950073⟩⟩, ⟨⟨true,48430909⟩,⟨true,48289950⟩⟩,
        ⟨⟨false,5110345⟩,⟨false,5128145⟩⟩, ⟨⟨true,550057⟩,⟨true,547559⟩⟩,
        ⟨⟨false,59136⟩,⟨false,59762⟩⟩, ⟨⟨true,6725⟩,⟨true,6308⟩⟩,
        ⟨⟨false,553⟩,⟨false,949⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6010608013431⟩,⟨false,6012112590962⟩⟩, [
        ⟨⟨false,5987539584658⟩,⟨false,5989059315242⟩⟩,
        ⟨⟨true,491340851986⟩,⟨true,490894720694⟩⟩,
        ⟨⟨false,45973553195⟩,⟨false,46038523292⟩⟩, ⟨⟨true,4539642070⟩,⟨true,4530972291⟩⟩,
        ⟨⟨false,461282981⟩,⟨false,462396587⟩⟩, ⟨⟨true,48157047⟩,⟨true,48016612⟩⟩,
        ⟨⟨false,5080746⟩,⟨false,5098519⟩⟩, ⟨⟨true,546833⟩,⟨true,544294⟩⟩,
        ⟨⟨false,58764⟩,⟨false,59438⟩⟩, ⟨⟨true,6703⟩,⟨true,6238⟩⟩,
        ⟨⟨false,536⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6010608013431⟩,⟨false,6012112590962⟩⟩,
        ⟨⟨true,493614466899⟩,⟨true,493168455690⟩⟩,
        ⟨⟨false,46205051779⟩,⟨false,46270139078⟩⟩, ⟨⟨true,4563766424⟩,⟨true,4555071380⟩⟩,
        ⟨⟨false,463833166⟩,⟨false,464950808⟩⟩, ⟨⟨true,48430922⟩,⟨true,48289915⟩⟩,
        ⟨⟨false,5110329⟩,⟨false,5128177⟩⟩, ⟨⟨true,550074⟩,⟨true,547528⟩⟩,
        ⟨⟨false,59120⟩,⟨false,59794⟩⟩, ⟨⟨true,6742⟩,⟨true,6277⟩⟩,
        ⟨⟨false,537⟩,⟨false,981⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6089088077152⟩,⟨false,6090600838919⟩⟩, [
        ⟨⟨false,6066001544596⟩,⟨false,6067529536928⟩⟩,
        ⟨⟨true,489693963452⟩,⟨true,489243759198⟩⟩,
        ⟨⟨false,46009597289⟩,⟨false,46074729645⟩⟩, ⟨⟨true,4538822941⟩,⟨true,4530147491⟩⟩,
        ⟨⟨false,461302208⟩,⟨false,462416023⟩⟩, ⟨⟨true,48156605⟩,⟨true,48016119⟩⟩,
        ⟨⟨false,5080736⟩,⟨false,5098557⟩⟩, ⟨⟨true,546849⟩,⟨true,544262⟩⟩,
        ⟨⟨false,58748⟩,⟨false,59470⟩⟩, ⟨⟨true,6719⟩,⟨true,6206⟩⟩,
        ⟨⟨false,520⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6089088077152⟩,⟨false,6090600838919⟩⟩,
        ⟨⟨true,491967166806⟩,⟨true,491517083676⟩⟩,
        ⟨⟨false,46241105540⟩,⟨false,46306355098⟩⟩, ⟨⟨true,4562947064⟩,⟨true,4554246344⟩⟩,
        ⟨⟨false,463852399⟩,⟨false,464970247⟩⟩, ⟨⟨true,48430480⟩,⟨true,48289422⟩⟩,
        ⟨⟨false,5110319⟩,⟨false,5128215⟩⟩, ⟨⟨true,550090⟩,⟨true,547496⟩⟩,
        ⟨⟨false,59104⟩,⟨false,59826⟩⟩, ⟨⟨true,6758⟩,⟨true,6245⟩⟩,
        ⟨⟨false,521⟩,⟨false,1013⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6142357381906⟩,⟨false,6143877951654⟩⟩, [
        ⟨⟨false,6119235528729⟩,⟨false,6120771419550⟩⟩,
        ⟨⟨true,487771601222⟩,⟨true,487318536205⟩⟩,
        ⟨⟨false,46080025597⟩,⟨false,46145353418⟩⟩, ⟨⟨true,4536206278⟩,⟨true,4527520170⟩⟩,
        ⟨⟨false,461400711⟩,⟨false,462515115⟩⟩, ⟨⟨true,48152870⟩,⟨true,48012312⟩⟩,
        ⟨⟨false,5080857⟩,⟨false,5098726⟩⟩, ⟨⟨true,546865⟩,⟨true,544230⟩⟩,
        ⟨⟨false,58732⟩,⟨false,59502⟩⟩, ⟨⟨true,6735⟩,⟨true,6174⟩⟩,
        ⟨⟨false,504⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6142357381906⟩,⟨false,6143877951654⟩⟩,
        ⟨⟨true,490043492282⟩,⟨true,489590550046⟩⟩,
        ⟨⟨false,46311583270⟩,⟨false,46377028282⟩⟩, ⟨⟨true,4560328518⟩,⟨true,4551617136⟩⟩,
        ⟨⟨false,463950977⟩,⟨false,465069411⟩⟩, ⟨⟨true,48426743⟩,⟨true,48285614⟩⟩,
        ⟨⟨false,5110440⟩,⟨false,5128384⟩⟩, ⟨⟨true,550106⟩,⟨true,547464⟩⟩,
        ⟨⟨false,59088⟩,⟨false,59858⟩⟩, ⟨⟨true,6774⟩,⟨true,6213⟩⟩,
        ⟨⟨false,505⟩,⟨false,1045⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6178215994975⟩,⟨false,6179743348379⟩⟩, [
        ⟨⟨false,6155046558957⟩,⟨false,6156589317256⟩⟩,
        ⟨⟨true,485934550773⟩,⟨true,485479453319⟩⟩,
        ⟨⟨false,46174945201⟩,⟨false,46240467802⟩⟩, ⟨⟨true,4531266470⟩,⟨true,4522565830⟩⟩,
        ⟨⟨false,461659579⟩,⟨false,462775019⟩⟩, ⟨⟨true,48139233⟩,⟨true,47998563⟩⟩,
        ⟨⟨false,5081558⟩,⟨false,5099480⟩⟩, ⟨⟨true,546850⟩,⟨true,544167⟩⟩,
        ⟨⟨false,58716⟩,⟨false,59534⟩⟩, ⟨⟨true,6751⟩,⟨true,6142⟩⟩,
        ⟨⟨false,488⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6178215994975⟩,⟨false,6179743348379⟩⟩,
        ⟨⟨true,488203965626⟩,⟨true,487748992874⟩⟩,
        ⟨⟨false,46406632654⟩,⟨false,46472272453⟩⟩, ⟨⟨true,4555381862⟩,⟨true,4546655942⟩⟩,
        ⟨⟨false,464210211⟩,⟨false,465329680⟩⟩, ⟨⟨true,48413087⟩,⟨true,48271845⟩⟩,
        ⟨⟨false,5111141⟩,⟨false,5129139⟩⟩, ⟨⟨true,550091⟩,⟨true,547401⟩⟩,
        ⟨⟨false,59072⟩,⟨false,59890⟩⟩, ⟨⟨true,6790⟩,⟨true,6181⟩⟩,
        ⟨⟨false,489⟩,⟨false,1077⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6202155144888⟩,⟨false,6203688054345⟩⟩, [
        ⟨⟨false,6178932448584⟩,⟨false,6180480831678⟩⟩,
        ⟨⟨true,484344954068⟩,⟨true,483888400222⟩⟩,
        ⟨⟨false,46281188297⟩,⟨false,46346887450⟩⟩, ⟨⟨true,4524134698⟩,⟨true,4515417126⟩⟩,
        ⟨⟨false,462140354⟩,⟨false,463257303⟩⟩, ⟨⟨true,48106705⟩,⟨true,47965868⟩⟩,
        ⟨⟨false,5083747⟩,⟨false,5101728⟩⟩, ⟨⟨true,546723⟩,⟨true,543992⟩⟩,
        ⟨⟨false,58702⟩,⟨false,59568⟩⟩, ⟨⟨true,6767⟩,⟨true,6110⟩⟩,
        ⟨⟨false,472⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6202155144888⟩,⟨false,6203688054345⟩⟩,
        ⟨⟨true,486610793815⟩,⟨true,486154366486⟩⟩,
        ⟨⟨false,46513116777⟩,⟨false,46578933161⟩⟩, ⟨⟨true,4548233772⟩,⟨true,4539490909⟩⟩,
        ⟨⟨false,464692094⟩,⟨false,465813076⟩⟩, ⟨⟨true,48380484⟩,⟨true,48239073⟩⟩,
        ⟨⟨false,5113335⟩,⟨false,5131390⟩⟩, ⟨⟨true,549964⟩,⟨true,547225⟩⟩,
        ⟨⟨false,59058⟩,⟨false,59924⟩⟩, ⟨⟨true,6806⟩,⟨true,6149⟩⟩,
        ⟨⟨false,473⟩,⟨false,1109⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6218004906583⟩,⟨false,6219542179713⟩⟩, [
        ⟨⟨false,6194728972848⟩,⟨false,6196281771431⟩⟩,
        ⟨⟨true,483051787372⟩,⟨true,482594175341⟩⟩,
        ⟨⟨false,46387354752⟩,⟨false,46453205328⟩⟩, ⟨⟨true,4515393378⟩,⟨true,4506658144⟩⟩,
        ⟨⟨false,462862147⟩,⟨false,463980990⟩⟩, ⟨⟨true,48046955⟩,⟨true,47905883⟩⟩,
        ⟨⟨false,5088686⟩,⟨false,5106735⟩⟩, ⟨⟨true,546334⟩,⟨true,543552⟩⟩,
        ⟨⟨false,58713⟩,⟨false,59627⟩⟩, ⟨⟨true,6783⟩,⟨true,6078⟩⟩,
        ⟨⟨false,456⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6218004906583⟩,⟨false,6219542179713⟩⟩,
        ⟨⟨true,485313243717⟩,⟨true,484855759874⟩⟩,
        ⟨⟨false,46619645186⟩,⟨false,46685613074⟩⟩, ⟨⟨true,4539462477⟩,⟨true,4530701932⟩⟩,
        ⟨⟨false,465416375⟩,⟨false,466539257⟩⟩, ⟨⟨true,48320528⟩,⟨true,48178880⟩⟩,
        ⟨⟨false,5118294⟩,⟨false,5136413⟩⟩, ⟨⟨true,549572⟩,⟨true,546784⟩⟩,
        ⟨⟨false,59069⟩,⟨false,59983⟩⟩, ⟨⟨true,6822⟩,⟨true,6117⟩⟩,
        ⟨⟨false,457⟩,⟨false,1141⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6228412145500⟩,⟨false,6229952736977⟩⟩, [
        ⟨⟨false,6205086973516⟩,⟨false,6206643126884⟩⟩,
        ⟨⟨true,482044570814⟩,⟨true,481586175740⟩⟩,
        ⟨⟨false,46485497168⟩,⟨false,46551472969⟩⟩, ⟨⟨true,4505810728⟩,⟨true,4497058389⟩⟩,
        ⟨⟨false,463799731⟩,⟨false,464920724⟩⟩, ⟨⟨true,47955052⟩,⟨true,47813681⟩⟩,
        ⟨⟨false,5097693⟩,⟨false,5115821⟩⟩, ⟨⟨true,545466⟩,⟨true,542635⟩⟩,
        ⟨⟨false,58776⟩,⟨false,59738⟩⟩, ⟨⟨true,6799⟩,⟨true,6046⟩⟩,
        ⟨⟨false,440⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6228412145500⟩,⟨false,6229952736977⟩⟩,
        ⟨⟨true,484301219419⟩,⟨true,483842953766⟩⟩,
        ⟨⟨false,46718257997⟩,⟨false,46784351244⟩⟩, ⟨⟨true,4529833708⟩,⟨true,4521056023⟩⟩,
        ⟨⟨false,466358491⟩,⟨false,467483527⟩⟩, ⟨⟨true,48228177⟩,⟨true,48086233⟩⟩,
        ⟨⟨false,5127347⟩,⟨false,5145544⟩⟩, ⟨⟨true,548702⟩,⟨true,545865⟩⟩,
        ⟨⟨false,59132⟩,⟨false,60096⟩⟩, ⟨⟨true,6838⟩,⟨true,6085⟩⟩,
        ⟨⟨false,441⟩,⟨false,1173⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6235189295320⟩,⟨false,6236732344850⟩⟩, [
        ⟨⟨false,6211821132933⟩,⟨false,6213379768297⟩⟩,
        ⟨⟨true,481285774686⟩,⟨true,480826802631⟩⟩,
        ⟨⟨false,46571128884⟩,⟨false,46637205448⟩⟩, ⟨⟨true,4496132148⟩,⟨true,4487364097⟩⟩,
        ⟨⟨false,464895346⟩,⟨false,466018632⟩⟩, ⟨⟨true,47830854⟩,⟨true,47689129⟩⟩,
        ⟨⟨false,5111775⟩,⟨false,5129991⟩⟩, ⟨⟨true,543888⟩,⟨true,541003⟩⟩,
        ⟨⟨false,58935⟩,⟨false,59947⟩⟩, ⟨⟨true,6802⟩,⟨true,6001⟩⟩,
        ⟨⟨false,424⟩,⟨false,1196⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6235189295320⟩,⟨false,6236732344850⟩⟩,
        ⟨⟨true,483537564148⟩,⟨true,483078722206⟩⟩,
        ⟨⟨false,46804439770⟩,⟨false,46870633963⟩⟩, ⟨⟨true,4520092762⟩,⟨true,4511299320⟩⟩,
        ⟨⟨false,467461187⟩,⟨false,468588521⟩⟩, ⟨⟨true,48103173⟩,⟨true,47960877⟩⟩,
        ⟨⟨false,5141521⟩,⟨false,5159807⟩⟩, ⟨⟨true,547110⟩,⟨true,544220⟩⟩,
        ⟨⟨false,59293⟩,⟨false,60306⟩⟩, ⟨⟨true,6841⟩,⟨true,6040⟩⟩,
        ⟨⟨false,425⟩,⟨false,1205⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5687428057102⟩,⟨false,5694298885901⟩⟩, [
        ⟨⟨false,5651129236156⟩,⟨false,5658007226956⟩⟩,
        ⟨⟨true,639857479637⟩,⟨true,638575260222⟩⟩,
        ⟨⟨false,72255829325⟩,⟨false,72458819450⟩⟩, ⟨⟨true,8216402011⟩,⟨true,8186754550⟩⟩,
        ⟨⟨false,928799578⟩,⟨false,932927424⟩⟩, ⟨⟨true,106067512⟩,⟨true,105510586⟩⟩,
        ⟨⟨false,12001211⟩,⟨false,12074731⟩⟩, ⟨⟨true,1376351⟩,⟨true,1366772⟩⟩,
        ⟨⟨false,155837⟩,⟨false,157096⟩⟩, ⟨⟨true,17968⟩,⟨true,17774⟩⟩,
        ⟨⟨false,2008⟩,⟨false,2080⟩⟩, ⟨⟨true,261⟩,⟨true,207⟩⟩], [
        ⟨⟨false,5687428057102⟩,⟨false,5694298885901⟩⟩,
        ⟨⟨true,643972775845⟩,⟨true,642688035065⟩⟩,
        ⟨⟨false,72722433621⟩,⟨false,72926092825⟩⟩, ⟨⟨true,8269528260⟩,⟨true,8239760715⟩⟩,
        ⟨⟨false,934828776⟩,⟨false,938975360⟩⟩, ⟨⟨true,106756886⟩,⟨true,106197246⟩⟩,
        ⟨⟨false,12079514⟩,⟨false,12153407⟩⟩, ⟨⟨true,1385336⟩,⟨true,1375714⟩⟩,
        ⟨⟨false,156856⟩,⟨false,158124⟩⟩, ⟨⟨true,18085⟩,⟨true,17894⟩⟩,
        ⟨⟨false,2020⟩,⟨false,2093⟩⟩, ⟨⟨true,263⟩,⟨true,211⟩⟩, ⟨⟨false,0⟩,⟨false,54⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9258104875858⟩,⟨false,9268759169485⟩⟩, [
        ⟨⟨false,9204476026114⟩,⟨false,9215145470840⟩⟩,
        ⟨⟨true,990444658940⟩,⟨true,988486695630⟩⟩,
        ⟨⟨false,106774681996⟩,⟨false,107074637209⟩⟩,
        ⟨⟨true,11640347371⟩,⟨true,11598075394⟩⟩, ⟨⟨false,1266510909⟩,⟨false,1272194450⟩⟩,
        ⟨⟨true,139742452⟩,⟨true,139000410⟩⟩, ⟨⟨false,15327875⟩,⟨false,15422922⟩⟩,
        ⟨⟨true,1709819⟩,⟨true,1697753⟩⟩, ⟨⟨false,188807⟩,⟨false,190376⟩⟩,
        ⟨⟨true,21316⟩,⟨true,21042⟩⟩, ⟨⟨false,2311⟩,⟨false,2440⟩⟩, ⟨⟨true,321⟩,⟨true,213⟩⟩], [
        ⟨⟨false,9258104875858⟩,⟨false,9268759169485⟩⟩,
        ⟨⟨true,996273341453⟩,⟨true,994312121656⟩⟩,
        ⟨⟨false,107410835380⟩,⟨false,107711685689⟩⟩,
        ⟨⟨true,11710325281⟩,⟨true,11667895376⟩⟩, ⟨⟨false,1274210307⟩,⟨false,1279917897⟩⟩,
        ⟨⟨true,140598692⟩,⟨true,139853256⟩⟩, ⟨⟨false,15422736⟩,⟨false,15518246⟩⟩,
        ⟨⟨true,1720467⟩,⟨true,1708349⟩⟩, ⟨⟨false,189991⟩,⟨false,191571⟩⟩,
        ⟨⟨true,21448⟩,⟨true,21179⟩⟩, ⟨⟨false,2324⟩,⟨false,2455⟩⟩, ⟨⟨true,323⟩,⟨true,217⟩⟩,
        ⟨⟨true,16⟩,⟨false,86⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11479666938112⟩,⟨false,11492345494729⟩⟩, [
        ⟨⟨false,11418206258941⟩,⟨false,11430905978951⟩⟩,
        ⟨⟨true,1176440155955⟩,⟨true,1174132707176⟩⟩,
        ⟨⟨false,122382090935⟩,⟨false,122726781606⟩⟩,
        ⟨⟨true,12960790907⟩,⟨true,12913430272⟩⟩, ⟨⟨false,1377633383⟩,⟨false,1383860323⟩⟩,
        ⟨⟨true,149208178⟩,⟨true,148410299⟩⟩, ⟨⟨false,16126529⟩,⟨false,16227193⟩⟩,
        ⟨⟨true,1778326⟩,⟨true,1765676⟩⟩, ⟨⟨false,194578⟩,⟨false,196242⟩⟩,
        ⟨⟨true,21841⟩,⟨true,21511⟩⟩, ⟨⟨false,2327⟩,⟨false,2508⟩⟩, ⟨⟨true,353⟩,⟨true,197⟩⟩], [
        ⟨⟨false,11479666938112⟩,⟨false,11492345494729⟩⟩,
        ⟨⟨true,1182929045411⟩,⟨true,1180618185661⟩⟩,
        ⟨⟨false,123074006615⟩,⟨false,123419662301⟩⟩,
        ⟨⟨true,13035501657⟩,⟨true,12987972265⟩⟩, ⟨⟨false,1385733569⟩,⟨false,1391985899⟩⟩,
        ⟨⟨true,150098660⟩,⟨true,149297239⟩⟩, ⟨⟨false,16224298⟩,⟨false,16325439⟩⟩,
        ⟨⟨true,1789221⟩,⟨true,1776521⟩⟩, ⟨⟨false,195782⟩,⟨false,197459⟩⟩,
        ⟨⟨true,21974⟩,⟨true,21650⟩⟩, ⟨⟨false,2341⟩,⟨false,2523⟩⟩, ⟨⟨true,355⟩,⟨true,201⟩⟩,
        ⟨⟨true,32⟩,⟨false,118⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12849411654119⟩,⟨false,12863135134906⟩⟩, [
        ⟨⟨false,12784659842228⟩,⟨false,12798408270648⟩⟩,
        ⟨⟨true,1271124632630⟩,⟨true,1268639250451⟩⟩,
        ⟨⟨false,128942639523⟩,⟨false,129307169429⟩⟩,
        ⟨⟨true,13419789658⟩,⟨true,13370513101⟩⟩, ⟨⟨false,1409591811⟩,⟨false,1415990906⟩⟩,
        ⟨⟨true,151465170⟩,⟨true,150652441⟩⟩, ⟨⟨false,16284343⟩,⟨false,16386279⟩⟩,
        ⟨⟨true,1789591⟩,⟨true,1776804⟩⟩, ⟨⟨false,195344⟩,⟨false,197064⟩⟩,
        ⟨⟨true,21922⟩,⟨true,21544⟩⟩, ⟨⟨false,2311⟩,⟨false,2540⟩⟩, ⟨⟨true,385⟩,⟨true,181⟩⟩], [
        ⟨⟨false,12849411654119⟩,⟨false,12863135134906⟩⟩,
        ⟨⟨true,1277842825693⟩,⟨true,1275354028149⟩⟩,
        ⟨⟨false,129650587503⟩,⟨false,130016101885⟩⟩,
        ⟨⟨true,13495627958⟩,⟨true,13446179904⟩⟩, ⟨⟨false,1417771175⟩,⟨false,1424195952⟩⟩,
        ⟨⟨true,152361271⟩,⟨true,151544974⟩⟩, ⟨⟨false,16382509⟩,⟨false,16484923⟩⟩,
        ⟨⟨true,1800514⟩,⟨true,1787674⟩⟩, ⟨⟨false,196549⟩,⟨false,198283⟩⟩,
        ⟨⟨true,22056⟩,⟨true,21683⟩⟩, ⟨⟨false,2325⟩,⟨false,2555⟩⟩, ⟨⟨true,387⟩,⟨true,185⟩⟩,
        ⟨⟨true,48⟩,⟨false,150⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13686351207691⟩,⟨false,13700589077994⟩⟩, [
        ⟨⟨false,13620352332679⟩,⟨false,13634617214930⟩⟩,
        ⟨⟨true,1316655927170⟩,⟨true,1314081202820⟩⟩,
        ⟨⟨false,131428635148⟩,⟨false,131801501946⟩⟩,
        ⟨⟨true,13557245981⟩,⟨true,13507315361⟩⟩, ⟨⟨false,1417162541⟩,⟨false,1423608978⟩⟩,
        ⟨⟨true,151889693⟩,⟨true,151073662⟩⟩, ⟨⟨false,16307884⟩,⟨false,16410073⟩⟩,
        ⟨⟨true,1790953⟩,⟨true,1778105⟩⟩, ⟨⟨false,195394⟩,⟨false,197164⟩⟩,
        ⟨⟨true,21954⟩,⟨true,21528⟩⟩, ⟨⟨false,2295⟩,⟨false,2572⟩⟩, ⟨⟨true,417⟩,⟨true,165⟩⟩], [
        ⟨⟨false,13686351207691⟩,⟨false,13700589077994⟩⟩,
        ⟨⟨true,1323442730042⟩,⟨true,1320864605464⟩⟩,
        ⟨⟨false,132140380899⟩,⟨false,132514236924⟩⟩,
        ⟨⟨true,13633296173⟩,⟨true,13583193475⟩⟩, ⟨⟨false,1425353723⟩,⟨false,1431825888⟩⟩,
        ⟨⟨true,152786464⟩,⟨true,151966860⟩⟩, ⟨⟨false,16406090⟩,⟨false,16508753⟩⟩,
        ⟨⟨true,1801879⟩,⟨true,1788978⟩⟩, ⟨⟨false,196599⟩,⟨false,198383⟩⟩,
        ⟨⟨true,22088⟩,⟨true,21667⟩⟩, ⟨⟨false,2309⟩,⟨false,2587⟩⟩, ⟨⟨true,419⟩,⟨true,169⟩⟩,
        ⟨⟨true,64⟩,⟨false,182⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14193133961144⟩,⟨false,14207608210361⟩⟩, [
        ⟨⟨false,14126733884004⟩,⟨false,14141236113350⟩⟩,
        ⟨⟨true,1336705053776⟩,⟨true,1334085793063⟩⟩,
        ⟨⟨false,132228122000⟩,⟨false,132604226097⟩⟩,
        ⟨⟨true,13589741804⟩,⟨true,13539619327⟩⟩, ⟨⟨false,1418481262⟩,⟨false,1424938141⟩⟩,
        ⟨⟨true,151944598⟩,⟨true,151127993⟩⟩, ⟨⟨false,16310121⟩,⟨false,16412381⟩⟩,
        ⟨⟨true,1791074⟩,⟨true,1778175⟩⟩, ⟨⟨false,195378⟩,⟨false,197196⟩⟩,
        ⟨⟨true,21986⟩,⟨true,21512⟩⟩, ⟨⟨false,2279⟩,⟨false,2604⟩⟩, ⟨⟨true,449⟩,⟨true,149⟩⟩], [
        ⟨⟨false,14193133961144⟩,⟨false,14207608210361⟩⟩,
        ⟨⟨true,1343508059361⟩,⟨true,1340885406439⟩⟩,
        ⟨⟨false,132940529510⟩,⟨false,133317623815⟩⟩,
        ⟨⟨true,13665819364⟩,⟨true,13615524714⟩⟩, ⟨⟨false,1426673576⟩,⟨false,1433156188⟩⟩,
        ⟨⟨true,152841416⟩,⟨true,152021238⟩⟩, ⟨⟨false,16408331⟩,⟨false,16511063⟩⟩,
        ⟨⟨true,1802000⟩,⟨true,1789048⟩⟩, ⟨⟨false,196583⟩,⟨false,198415⟩⟩,
        ⟨⟨true,22120⟩,⟨true,21651⟩⟩, ⟨⟨false,2293⟩,⟨false,2619⟩⟩, ⟨⟨true,451⟩,⟨true,153⟩⟩,
        ⟨⟨true,80⟩,⟨false,214⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14497238452152⟩,⟨false,14511809506611⟩⟩, [
        ⟨⟨false,14430743512408⟩,⟨false,14445342909592⟩⟩,
        ⟨⟨true,1344190187063⟩,⟨true,1341548620269⟩⟩,
        ⟨⟨false,132416907147⟩,⟨false,132794100826⟩⟩,
        ⟨⟨true,13594688567⟩,⟨true,13544523539⟩⟩, ⟨⟨false,1418611599⟩,⟨false,1425070036⟩⟩,
        ⟨⟨true,151948200⟩,⟨true,151131508⟩⟩, ⟨⟨false,16310194⟩,⟨false,16412504⟩⟩,
        ⟨⟨true,1791106⟩,⟨true,1778159⟩⟩, ⟨⟨false,195362⟩,⟨false,197228⟩⟩,
        ⟨⟨true,22018⟩,⟨true,21496⟩⟩, ⟨⟨false,2263⟩,⟨false,2636⟩⟩, ⟨⟨true,481⟩,⟨true,133⟩⟩], [
        ⟨⟨false,14497238452152⟩,⟨false,14511809506611⟩⟩,
        ⟨⟨true,1350995654862⟩,⟨true,1348350697778⟩⟩,
        ⟨⟨false,133129380149⟩,⟨false,133507564188⟩⟩,
        ⟨⟨true,13670767912⟩,⟨true,13620430701⟩⟩, ⟨⟨false,1426803963⟩,⟨false,1433288133⟩⟩,
        ⟨⟨true,152845020⟩,⟨true,152024754⟩⟩, ⟨⟨false,16408404⟩,⟨false,16511186⟩⟩,
        ⟨⟨true,1802032⟩,⟨true,1789032⟩⟩, ⟨⟨false,196567⟩,⟨false,198447⟩⟩,
        ⟨⟨true,22152⟩,⟨true,21635⟩⟩, ⟨⟨false,2277⟩,⟨false,2651⟩⟩, ⟨⟨true,483⟩,⟨true,137⟩⟩,
        ⟨⟨true,96⟩,⟨false,246⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14678079540804⟩,⟨false,14692681392989⟩⟩, [
        ⟨⟨false,14611574651873⟩,⟨false,14626204921385⟩⟩,
        ⟨⟨true,1345920579305⟩,⟨true,1343267582940⟩⟩,
        ⟨⟨false,132436607212⟩,⟨false,132814046696⟩⟩,
        ⟨⟨true,13594941619⟩,⟨true,13544771958⟩⟩, ⟨⟨false,1418614890⟩,⟨false,1425073446⟩⟩,
        ⟨⟨true,151948274⟩,⟨true,151131533⟩⟩, ⟨⟨false,16310178⟩,⟨false,16412536⟩⟩,
        ⟨⟨true,1791138⟩,⟨true,1778143⟩⟩, ⟨⟨false,195346⟩,⟨false,197260⟩⟩,
        ⟨⟨true,22050⟩,⟨true,21480⟩⟩, ⟨⟨false,2247⟩,⟨false,2668⟩⟩, ⟨⟨true,513⟩,⟨true,117⟩⟩], [
        ⟨⟨false,14678079540804⟩,⟨false,14692681392989⟩⟩,
        ⟨⟨true,1352726172457⟩,⟨true,1350069785834⟩⟩,
        ⟨⟨false,133149081883⟩,⟨false,133527511742⟩⟩,
        ⟨⟨true,13671020986⟩,⟨true,13620679140⟩⟩, ⟨⟨false,1426807255⟩,⟨false,1433291543⟩⟩,
        ⟨⟨true,152845094⟩,⟨true,152024779⟩⟩, ⟨⟨false,16408388⟩,⟨false,16511218⟩⟩,
        ⟨⟨true,1802064⟩,⟨true,1789016⟩⟩, ⟨⟨false,196551⟩,⟨false,198479⟩⟩,
        ⟨⟨true,22184⟩,⟨true,21619⟩⟩, ⟨⟨false,2261⟩,⟨false,2683⟩⟩, ⟨⟨true,515⟩,⟨true,121⟩⟩,
        ⟨⟨true,112⟩,⟨false,278⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14784644537200⟩,⟨false,14799263537546⟩⟩, [
        ⟨⟨false,14718136961880⟩,⟨false,14732784409322⟩⟩,
        ⟨⟨true,1345327895406⟩,⟨true,1342668372378⟩⟩,
        ⟨⟨false,132441909610⟩,⟨false,132819430069⟩⟩,
        ⟨⟨true,13594888215⟩,⟨true,13544717362⟩⟩, ⟨⟨false,1418615450⟩,⟨false,1425074065⟩⟩,
        ⟨⟨true,151948287⟩,⟨true,151131498⟩⟩, ⟨⟨false,16310162⟩,⟨false,16412568⟩⟩,
        ⟨⟨true,1791155⟩,⟨true,1778112⟩⟩, ⟨⟨false,195330⟩,⟨false,197292⟩⟩,
        ⟨⟨true,22067⟩,⟨true,21449⟩⟩, ⟨⟨false,2231⟩,⟨false,2700⟩⟩, ⟨⟨true,530⟩,⟨true,86⟩⟩], [
        ⟨⟨false,14784644537200⟩,⟨false,14799263537546⟩⟩,
        ⟨⟨true,1352133461435⟩,⟨true,1349470548397⟩⟩,
        ⟨⟨false,133154384573⟩,⟨false,133532895409⟩⟩,
        ⟨⟨true,13670967577⟩,⟨true,13620624541⟩⟩, ⟨⟨false,1426807815⟩,⟨false,1433292162⟩⟩,
        ⟨⟨true,152845107⟩,⟨true,152024744⟩⟩, ⟨⟨false,16408372⟩,⟨false,16511250⟩⟩,
        ⟨⟨true,1802081⟩,⟨true,1788985⟩⟩, ⟨⟨false,196535⟩,⟨false,198511⟩⟩,
        ⟨⟨true,22201⟩,⟨true,21588⟩⟩, ⟨⟨false,2245⟩,⟨false,2715⟩⟩, ⟨⟨true,532⟩,⟨true,90⟩⟩,
        ⟨⟨true,128⟩,⟨false,310⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14846870097690⟩,⟨false,14861508988533⟩⟩, [
        ⟨⟨false,14780348423555⟩,⟨false,14795015837247⟩⟩,
        ⟨⟨true,1344035514425⟩,⟨true,1341371738653⟩⟩,
        ⟨⟨false,132469945026⟩,⟨false,132847631005⟩⟩,
        ⟨⟨true,13594255645⟩,⟨true,13544079258⟩⟩, ⟨⟨false,1418630210⟩,⟨false,1425089030⟩⟩,
        ⟨⟨true,151947956⟩,⟨true,151131113⟩⟩, ⟨⟨false,16310149⟩,⟨false,16412603⟩⟩,
        ⟨⟨true,1791171⟩,⟨true,1778080⟩⟩, ⟨⟨false,195314⟩,⟨false,197324⟩⟩,
        ⟨⟨true,22083⟩,⟨true,21417⟩⟩, ⟨⟨false,2215⟩,⟨false,2732⟩⟩, ⟨⟨true,546⟩,⟨true,54⟩⟩], [
        ⟨⟨false,14846870097690⟩,⟨false,14861508988533⟩⟩,
        ⟨⟨true,1350840762301⟩,⟨true,1348173597404⟩⟩,
        ⟨⟨false,133182427421⟩,⟨false,133561103779⟩⟩,
        ⟨⟨true,13670334828⟩,⟨true,13619986259⟩⟩, ⟨⟨false,1426822577⟩,⟨false,1433307132⟩⟩,
        ⟨⟨true,152844776⟩,⟨true,152024359⟩⟩, ⟨⟨false,16408359⟩,⟨false,16511285⟩⟩,
        ⟨⟨true,1802097⟩,⟨true,1788953⟩⟩, ⟨⟨false,196519⟩,⟨false,198543⟩⟩,
        ⟨⟨true,22217⟩,⟨true,21556⟩⟩, ⟨⟨false,2229⟩,⟨false,2747⟩⟩, ⟨⟨true,548⟩,⟨true,58⟩⟩,
        ⟨⟨true,144⟩,⟨false,342⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14882877794260⟩,⟨false,14897534077239⟩⟩, [
        ⟨⟨false,14816332272636⟩,⟨false,14831017154604⟩⟩,
        ⟨⟨true,1342737585118⟩,⟨true,1340070920225⟩⟩,
        ⟨⟨false,132517452095⟩,⟨false,132895328329⟩⟩,
        ⟨⟨true,13592491512⟩,⟨true,13542305104⟩⟩, ⟨⟨false,1418696614⟩,⟨false,1425155962⟩⟩,
        ⟨⟨true,151945445⟩,⟨true,151128532⟩⟩, ⟨⟨false,16310224⟩,⟨false,16412727⟩⟩,
        ⟨⟨true,1791187⟩,⟨true,1778048⟩⟩, ⟨⟨false,195298⟩,⟨false,197356⟩⟩,
        ⟨⟨true,22099⟩,⟨true,21385⟩⟩, ⟨⟨false,2199⟩,⟨false,2764⟩⟩, ⟨⟨true,562⟩,⟨true,22⟩⟩], [
        ⟨⟨false,14882877794260⟩,⟨false,14897534077239⟩⟩,
        ⟨⟨true,1349541947513⟩,⟨true,1346871894678⟩⟩,
        ⟨⟨false,133229967833⟩,⟨false,133608834455⟩⟩,
        ⟨⟨true,13668569425⟩,⟨true,13618210831⟩⟩, ⟨⟨false,1426889027⟩,⟨false,1433374115⟩⟩,
        ⟨⟨true,152842265⟩,⟨true,152021775⟩⟩, ⟨⟨false,16408434⟩,⟨false,16511409⟩⟩,
        ⟨⟨true,1802113⟩,⟨true,1788921⟩⟩, ⟨⟨false,196503⟩,⟨false,198575⟩⟩,
        ⟨⟨true,22233⟩,⟨true,21524⟩⟩, ⟨⟨false,2213⟩,⟨false,2779⟩⟩, ⟨⟨true,564⟩,⟨true,26⟩⟩,
        ⟨⟨true,160⟩,⟨false,374⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14903526562143⟩,⟨false,14918196287462⟩⟩, [
        ⟨⟨false,14836953457287⟩,⟨false,14851651840215⟩⟩,
        ⟨⟨true,1341676656594⟩,⟨true,1339007983958⟩⟩,
        ⟨⟨false,132572432583⟩,⟨false,132950487896⟩⟩,
        ⟨⟨true,13589621366⟩,⟨true,13539421847⟩⟩, ⟨⟨false,1418847509⟩,⟨false,1425307775⟩⟩,
        ⟨⟨true,151937477⟩,⟨true,151120460⟩⟩, ⟨⟨false,16310625⟩,⟨false,16413181⟩⟩,
        ⟨⟨true,1791189⟩,⟨true,1778001⟩⟩, ⟨⟨false,195282⟩,⟨false,197388⟩⟩,
        ⟨⟨true,22115⟩,⟨true,21353⟩⟩, ⟨⟨false,2183⟩,⟨false,2796⟩⟩, ⟨⟨true,578⟩,⟨false,10⟩⟩], [
        ⟨⟨false,14903526562143⟩,⟨false,14918196287462⟩⟩,
        ⟨⟨true,1348479579115⟩,⟨true,1345807519581⟩⟩,
        ⟨⟨false,133285024030⟩,⟨false,133664069770⟩⟩,
        ⟨⟨true,13665695270⟩,⟨true,13615323557⟩⟩, ⟨⟨false,1427040134⟩,⟨false,1433526142⟩⟩,
        ⟨⟨true,152834287⟩,⟨true,152013695⟩⟩, ⟨⟨false,16408836⟩,⟨false,16511863⟩⟩,
        ⟨⟨true,1802115⟩,⟨true,1788874⟩⟩, ⟨⟨false,196487⟩,⟨false,198607⟩⟩,
        ⟨⟨true,22249⟩,⟨true,21492⟩⟩, ⟨⟨false,2197⟩,⟨false,2811⟩⟩, ⟨⟨true,580⟩,⟨false,6⟩⟩,
        ⟨⟨true,176⟩,⟨false,406⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14915261079234⟩,⟨false,14929940469318⟩⟩, [
        ⟨⟨false,14848661566063⟩,⟨false,14863369651962⟩⟩,
        ⟨⟨true,1340893286450⟩,⟨true,1338223186192⟩⟩,
        ⟨⟨false,132625073943⟩,⟨false,133003282638⟩⟩,
        ⟨⟨true,13586068432⟩,⟨true,13535854662⟩⟩, ⟨⟨false,1419088343⟩,⟨false,1425549859⟩⟩,
        ⟨⟨true,151921102⟩,⟨true,151103938⟩⟩, ⟨⟨false,16311722⟩,⟨false,16414333⟩⟩,
        ⟨⟨true,1791137⟩,⟨true,1777901⟩⟩, ⟨⟨false,195266⟩,⟨false,197420⟩⟩,
        ⟨⟨true,22131⟩,⟨true,21321⟩⟩, ⟨⟨false,2167⟩,⟨false,2828⟩⟩, ⟨⟨true,594⟩,⟨false,42⟩⟩], [
        ⟨⟨false,14915261079234⟩,⟨false,14929940469318⟩⟩,
        ⟨⟨true,1347694426539⟩,⟨true,1345020940080⟩⟩,
        ⟨⟨false,133337786215⟩,⟨false,133716985428⟩⟩,
        ⟨⟨true,13662134109⟩,⟨true,13611748131⟩⟩, ⟨⟨false,1427281532⟩,⟨false,1433768793⟩⟩,
        ⟨⟨true,152817873⟩,⟨true,151997137⟩⟩, ⟨⟨false,16409935⟩,⟨false,16513019⟩⟩,
        ⟨⟨true,1802063⟩,⟨true,1788772⟩⟩, ⟨⟨false,196471⟩,⟨false,198639⟩⟩,
        ⟨⟨true,22265⟩,⟨true,21460⟩⟩, ⟨⟨false,2181⟩,⟨false,2843⟩⟩, ⟨⟨true,596⟩,⟨false,38⟩⟩,
        ⟨⟨true,192⟩,⟨false,438⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14921869665709⟩,⟨false,14936555670139⟩⟩, [
        ⟨⟨false,14855247621785⟩,⟨false,14869962343343⟩⟩,
        ⟨⟨true,1340350272491⟩,⟨true,1337679162039⟩⟩,
        ⟨⟨false,132669974525⟩,⟨false,133048307126⟩⟩,
        ⟨⟨true,13582344949⟩,⟨true,13532117352⟩⟩, ⟨⟨false,1419398018⟩,⟨false,1425860994⟩⟩,
        ⟨⟨true,151895294⟩,⟨true,151077938⟩⟩, ⟨⟨false,16313858⟩,⟨false,16416532⟩⟩,
        ⟨⟨true,1790980⟩,⟨true,1777693⟩⟩, ⟨⟨false,195257⟩,⟨false,197459⟩⟩,
        ⟨⟨true,22147⟩,⟨true,21289⟩⟩, ⟨⟨false,2151⟩,⟨false,2860⟩⟩, ⟨⟨true,610⟩,⟨false,74⟩⟩], [
        ⟨⟨false,14921869665709⟩,⟨false,14936555670139⟩⟩,
        ⟨⟨true,1347149544094⟩,⟨true,1344475047537⟩⟩,
        ⟨⟨false,133382842193⟩,⟨false,133762165464⟩⟩,
        ⟨⟨true,13658397663⟩,⟨true,13607997835⟩⟩, ⟨⟨false,1427592289⟩,⟨false,1434081015⟩⟩,
        ⟨⟨true,152791975⟩,⟨true,151971049⟩⟩, ⟨⟨false,16412080⟩,⟨false,16515225⟩⟩,
        ⟨⟨true,1801905⟩,⟨true,1788564⟩⟩, ⟨⟨false,196462⟩,⟨false,198678⟩⟩,
        ⟨⟨true,22281⟩,⟨true,21428⟩⟩, ⟨⟨false,2165⟩,⟨false,2875⟩⟩, ⟨⟨true,612⟩,⟨false,70⟩⟩,
        ⟨⟨true,208⟩,⟨false,470⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14925557948455⟩,⟨false,14940248315241⟩⟩, [
        ⟨⟨false,14858918144763⟩,⟨false,14873637238370⟩⟩,
        ⟨⟨true,1339990303930⟩,⟨true,1337318491503⟩⟩,
        ⟨⟨false,132705349900⟩,⟨false,133083778955⟩⟩,
        ⟨⟨true,13578861341⟩,⟨true,13528621303⟩⟩, ⟨⟨false,1419741773⟩,⟨false,1426206290⟩⟩,
        ⟨⟨true,151861321⟩,⟨true,151043743⟩⟩, ⟨⟨false,16317202⟩,⟨false,16419944⟩⟩,
        ⟨⟨true,1790670⟩,⟨true,1777332⟩⟩, ⟨⟨false,195266⟩,⟨false,197516⟩⟩,
        ⟨⟨true,22163⟩,⟨true,21257⟩⟩, ⟨⟨false,2135⟩,⟨false,2892⟩⟩, ⟨⟨true,626⟩,⟨false,106⟩⟩], [
        ⟨⟨false,14925557948455⟩,⟨false,14940248315241⟩⟩,
        ⟨⟨true,1346787826568⟩,⟨true,1344112627604⟩⟩,
        ⟨⟨false,133418390162⟩,⟨false,133797810065⟩⟩,
        ⟨⟨true,13654896988⟩,⟨true,13604484687⟩⟩, ⟨⟨false,1427937736⟩,⟨false,1434428007⟩⟩,
        ⟨⟨true,152757834⟩,⟨true,151936688⟩⟩, ⟨⟨false,16415442⟩,⟨false,16518655⟩⟩,
        ⟨⟨true,1801593⟩,⟨true,1788201⟩⟩, ⟨⟨false,196471⟩,⟨false,198735⟩⟩,
        ⟨⟨true,22297⟩,⟨true,21396⟩⟩, ⟨⟨false,2149⟩,⟨false,2907⟩⟩, ⟨⟨true,628⟩,⟨false,102⟩⟩,
        ⟨⟨true,224⟩,⟨false,502⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14927597863630⟩,⟨false,14942291023653⟩⟩, [
        ⟨⟨false,14860944860279⟩,⟨false,14875666749768⟩⟩,
        ⟨⟨true,1339759723052⟩,⟨true,1337087433016⟩⟩,
        ⟨⟨false,132731624068⟩,⟨false,133110126075⟩⟩,
        ⟨⟨true,13575862827⟩,⟨true,13525612225⟩⟩, ⟨⟨false,1420084496⟩,⟨false,1426550511⟩⟩,
        ⟨⟨true,151822106⟩,⟨true,151004285⟩⟩, ⟨⟨false,16321676⟩,⟨false,16424493⟩⟩,
        ⟨⟨true,1790178⟩,⟨true,1776789⟩⟩, ⟨⟨false,195301⟩,⟨false,197601⟩⟩,
        ⟨⟨true,22179⟩,⟨true,21225⟩⟩, ⟨⟨false,2119⟩,⟨false,2924⟩⟩, ⟨⟨true,642⟩,⟨false,138⟩⟩], [
        ⟨⟨false,14927597863630⟩,⟨false,14942291023653⟩⟩,
        ⟨⟨true,1346555739256⟩,⟨true,1343880061907⟩⟩,
        ⟨⟨false,133444836526⟩,⟨false,133824329591⟩⟩,
        ⟨⟨true,13651878758⟩,⟨true,13601455857⟩⟩, ⟨⟨false,1428282717⟩,⟨false,1434774493⟩⟩,
        ⟨⟨true,152718359⟩,⟨true,151896969⟩⟩, ⟨⟨false,16419945⟩,⟨false,16523235⟩⟩,
        ⟨⟨true,1801097⟩,⟨true,1787653⟩⟩, ⟨⟨false,196507⟩,⟨false,198820⟩⟩,
        ⟨⟨true,22313⟩,⟨true,21364⟩⟩, ⟨⟨false,2133⟩,⟨false,2939⟩⟩, ⟨⟨true,644⟩,⟨false,134⟩⟩,
        ⟨⟨true,240⟩,⟨false,534⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,795182516516⟩,⟨true,785365448411⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,795182516516⟩,⟨true,785365448411⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z15B1
