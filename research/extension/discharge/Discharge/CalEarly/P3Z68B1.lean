import Discharge.CalEarly.P3Z68D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z68B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z68D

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

private def midA : Iv := ⟨⟨false,22613543778181⟩,⟨false,22615581477045⟩⟩
private def halfA : Iv := ⟨⟨false,4012880419881⟩,⟨false,4012943580158⟩⟩
private def midB : Iv := ⟨⟨false,30699239713239⟩,⟨false,30700290142809⟩⟩
private def halfB : Iv := ⟨⟨false,4071765085607⟩,⟨false,4072815515177⟩⟩
private def midDiff : Iv := ⟨⟨true,8085695935062⟩,⟨true,8084708665762⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138860140765⟩,⟨true,4138805900515⟩⟩,
    ⟨⟨false,132015625790⟩,⟨false,132016547629⟩⟩, ⟨⟨false,1176567681⟩,⟨false,1176658492⟩⟩,
    ⟨⟨true,13617144⟩,⟨true,13617019⟩⟩, ⟨⟨true,1044779⟩,⟨true,1044687⟩⟩,
    ⟨⟨false,10919⟩,⟨false,10923⟩⟩, ⟨⟨false,1355⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138806729071⟩,⟨false,4138859348082⟩⟩,
    ⟨⟨false,129335284546⟩,⟨false,129371279458⟩⟩, ⟨⟨false,1409853801⟩,⟨false,1410521550⟩⟩,
    ⟨⟨true,11582225⟩,⟨true,11569813⟩⟩, ⟨⟨true,1222362⟩,⟨true,1221113⟩⟩,
    ⟨⟨false,4547⟩,⟨false,4569⟩⟩, ⟨⟨false,1807⟩,⟨false,1815⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1821811971432⟩,⟨false,1822410550137⟩⟩, [
        ⟨⟨false,1810371923980⟩,⟨false,1810976226759⟩⟩,
        ⟨⟨true,203134174583⟩,⟨true,202970085112⟩⟩,
        ⟨⟨false,22787304847⟩,⟨false,22816774566⟩⟩, ⟨⟨true,2566383948⟩,⟨true,2561802576⟩⟩,
        ⟨⟨false,288392695⟩,⟨false,289054235⟩⟩, ⟨⟨true,32600243⟩,⟨true,32508872⟩⟩,
        ⟨⟨false,3669355⟩,⟨false,3681629⟩⟩, ⟨⟨true,416333⟩,⟨true,414694⟩⟩,
        ⟨⟨false,46914⟩,⟨false,47153⟩⟩, ⟨⟨true,5366⟩,⟨true,5295⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1821811971432⟩,⟨false,1822410550137⟩⟩,
        ⟨⟨true,204420295607⟩,⟨true,204256212466⟩⟩,
        ⟨⟨false,22932090679⟩,⟨false,22961632881⟩⟩, ⟨⟨true,2582721557⟩,⟨true,2578123599⟩⟩,
        ⟨⟨false,290234910⟩,⟨false,290899289⟩⟩, ⟨⟨true,32808885⟩,⟨true,32717080⟩⟩,
        ⟨⟨false,3692912⟩,⟨false,3705254⟩⟩, ⟨⟨true,419010⟩,⟨true,417363⟩⟩,
        ⟨⟨false,47217⟩,⟨false,47460⟩⟩, ⟨⟨true,5403⟩,⟨true,5330⟩⟩,
        ⟨⟨false,582⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3148933171693⟩,⟨false,3149917396127⟩⟩, [
        ⟨⟨false,3131169705568⟩,⟨false,3132163796981⟩⟩,
        ⟨⟨true,332146513760⟩,⟨true,331874157744⟩⟩,
        ⟨⟨false,35390818363⟩,⟨false,35437907458⟩⟩, ⟨⟨true,3803349337⟩,⟨true,3796336567⟩⟩,
        ⟨⟨false,409533658⟩,⟨false,410504682⟩⟩, ⟨⟨true,44545961⟩,⟨true,44417005⟩⟩,
        ⟨⟨false,4841937⟩,⟨false,4858662⟩⟩, ⟨⟨true,532520⟩,⟨true,530340⟩⟩,
        ⟨⟨false,58321⟩,⟨false,58659⟩⟩, ⟨⟨true,6525⟩,⟨true,6402⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3148933171693⟩,⟨false,3149917396127⟩⟩,
        ⟨⟨true,334051977028⟩,⟨true,333779678622⟩⟩,
        ⟨⟨false,35596383818⟩,⟨false,35643575953⟩⟩, ⟨⟨true,3825668208⟩,⟨true,3818632273⟩⟩,
        ⟨⟨false,411964204⟩,⟨false,412939079⟩⟩, ⟨⟨true,44812769⟩,⟨true,44683247⟩⟩,
        ⟨⟨false,4871230⟩,⟨false,4888038⟩⟩, ⟨⟨true,535770⟩,⟨true,533576⟩⟩,
        ⟨⟨false,58682⟩,⟨false,59023⟩⟩, ⟨⟨true,6570⟩,⟨true,6441⟩⟩,
        ⟨⟨false,671⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4107681164586⟩,⟨false,4108907627292⟩⟩, [
        ⟨⟨false,4086608039683⟩,⟨false,4087847185349⟩⟩,
        ⟨⟨true,411524976678⟩,⟨true,411181508008⟩⟩,
        ⟨⟨false,41990646799⟩,⟨false,42047997955⟩⟩, ⟨⟨true,4355189411⟩,⟨true,4346948018⟩⟩,
        ⟨⟨false,455584021⟩,⟨false,456689826⟩⟩, ⟨⟨true,48420816⟩,⟨true,48277773⟩⟩,
        ⟨⟨false,5166371⟩,⟨false,5184552⟩⟩, ⟨⟨true,560004⟩,⟨true,557654⟩⟩,
        ⟨⟨false,60605⟩,⟨false,61002⟩⟩, ⟨⟨true,6745⟩,⟨true,6574⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4107681164586⟩,⟨false,4108907627292⟩⟩,
        ⟨⟨true,413706512938⟩,⟨true,413363149479⟩⟩,
        ⟨⟨false,42219305755⟩,⟨false,42276772050⟩⟩, ⟨⟨true,4379446815⟩,⟨true,4371179857⟩⟩,
        ⟨⟨false,458177276⟩,⟨false,459287255⟩⟩, ⟨⟨true,48701366⟩,⟨true,48557722⟩⟩,
        ⟨⟨false,5196821⟩,⟨false,5215087⟩⟩, ⟨⟨true,563352⟩,⟨true,560989⟩⟩,
        ⟨⟨false,60974⟩,⟨false,61376⟩⟩, ⟨⟨true,6793⟩,⟨true,6613⟩⟩,
        ⟨⟨false,663⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4794568000758⟩,⟨false,4795941993622⟩⟩, [
        ⟨⟨false,4771883944655⟩,⟨false,4773272414748⟩⟩,
        ⟨⟨true,458408376744⟩,⟨true,458018277340⟩⟩,
        ⟨⟨false,45203991635⟩,⟨false,45267123873⟩⟩, ⟨⟨true,4577052935⟩,⟨true,4568229857⟩⟩,
        ⟨⟨false,470877794⟩,⟨false,472036920⟩⟩, ⟨⟨true,49486240⟩,⟨true,49338530⟩⟩,
        ⟨⟨false,5240181⟩,⟨false,5258784⟩⟩, ⟨⟨true,565213⟩,⟨true,562787⟩⟩,
        ⟨⟨false,60943⟩,⟨false,61391⟩⟩, ⟨⟨true,6794⟩,⟨true,6575⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4794568000758⟩,⟨false,4795941993622⟩⟩,
        ⟨⟨true,460700816756⟩,⟨true,460310853583⟩⟩,
        ⟨⟨false,45440317837⟩,⟨false,45503569658⟩⟩, ⟨⟨true,4601842917⟩,⟨true,4592993502⟩⟩,
        ⟨⟨false,473508063⟩,⟨false,474671451⟩⟩, ⟨⟨true,49769376⟩,⟨true,49621066⟩⟩,
        ⟨⟨false,5270816⟩,⟨false,5289503⟩⟩, ⟨⟨true,568576⟩,⟨true,566134⟩⟩,
        ⟨⟨false,61312⟩,⟨false,61765⟩⟩, ⟨⟨true,6842⟩,⟨true,6614⟩⟩,
        ⟨⟨false,647⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5282605016898⟩,⟨false,5284065366779⟩⟩, [
        ⟨⟨false,5259214221366⟩,⟨false,5260690105584⟩⟩,
        ⟨⟨true,484569232303⟩,⟨true,484148535993⟩⟩,
        ⟨⟨false,46613813954⟩,⟨false,46680050712⟩⟩, ⟨⟨true,4653829504⟩,⟨true,4644755931⟩⟩,
        ⟨⟨false,475055961⟩,⟨false,476233440⟩⟩, ⟨⟨true,49716924⟩,⟨true,49567913⟩⟩,
        ⟨⟨false,5252827⟩,⟨false,5271552⟩⟩, ⟨⟨true,565944⟩,⟨true,563466⟩⟩,
        ⟨⟨false,60958⟩,⟨false,61454⟩⟩, ⟨⟨true,6826⟩,⟨true,6559⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5282605016898⟩,⟨false,5284065366779⟩⟩,
        ⟨⟨true,486900018784⟩,⟨true,486479474551⟩⟩,
        ⟨⟨false,46852234673⟩,⟨false,46918592496⟩⟩, ⟨⟨true,4678734702⟩,⟨true,4669634570⟩⟩,
        ⟨⟨false,477692579⟩,⟨false,478874334⟩⟩, ⟨⟨true,50000417⟩,⟨true,49850801⟩⟩,
        ⟨⟨false,5283480⟩,⟨false,5302288⟩⟩, ⟨⟨true,569308⟩,⟨true,566815⟩⟩,
        ⟨⟨false,61327⟩,⟨false,61828⟩⟩, ⟨⟨true,6874⟩,⟨true,6598⟩⟩,
        ⟨⟨false,631⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5626485221435⟩,⟨false,5627993426167⟩⟩, [
        ⟨⟨false,5602831602310⟩,⟨false,5604355899387⟩⟩,
        ⟨⟨true,497929397748⟩,⟨true,497488549788⟩⟩,
        ⟨⟨false,47137921099⟩,⟨false,47205702489⟩⟩, ⟨⟨true,4674748625⟩,⟨true,4665582331⟩⟩,
        ⟨⟨false,475892398⟩,⟨false,477074945⟩⟩, ⟨⟨true,49751127⟩,⟨true,49601825⟩⟩,
        ⟨⟨false,5254195⟩,⟨false,5272976⟩⟩, ⟨⟨true,566027⟩,⟨true,563498⟩⟩,
        ⟨⟨false,60942⟩,⟨false,61486⟩⟩, ⟨⟨true,6858⟩,⟨true,6543⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5626485221435⟩,⟨false,5627993426167⟩⟩,
        ⟨⟨true,500270621800⟩,⟨true,499829932014⟩⟩,
        ⟨⟨false,47376761265⟩,⟨false,47444664142⟩⟩, ⟨⟨true,4699670881⟩,⟨true,4690477986⟩⟩,
        ⟨⟨false,478529713⟩,⟨false,479716539⟩⟩, ⟨⟨true,50034651⟩,⟨true,49884744⟩⟩,
        ⟨⟨false,5284848⟩,⟨false,5303713⟩⟩, ⟨⟨true,569391⟩,⟨true,566848⟩⟩,
        ⟨⟨false,61311⟩,⟨false,61860⟩⟩, ⟨⟨true,6906⟩,⟨true,6582⟩⟩,
        ⟨⟨false,615⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5866782267574⟩,⟨false,5868314843736⟩⟩, [
        ⟨⟨false,5843057219726⟩,⟨false,5844606130122⟩⟩,
        ⟨⟨true,503697856880⟩,⟨true,503243643954⟩⟩,
        ⟨⟨false,47280181300⟩,⟨false,47348626130⟩⟩, ⟨⟨true,4678390215⟩,⟨true,4669198124⟩⟩,
        ⟨⟨false,475986524⟩,⟨false,477170022⟩⟩, ⟨⟨true,49753681⟩,⟨true,49604306⟩⟩,
        ⟨⟨false,5254238⟩,⟨false,5273068⟩⟩, ⟨⟨true,566059⟩,⟨true,563482⟩⟩,
        ⟨⟨false,60926⟩,⟨false,61518⟩⟩, ⟨⟨true,6890⟩,⟨true,6527⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5866782267574⟩,⟨false,5868314843736⟩⟩,
        ⟨⟨true,506040894893⟩,⟨true,505586841529⟩⟩,
        ⟨⟨false,47519068729⟩,⟨false,47587635139⟩⟩, ⟨⟨true,4703313735⟩,⟨true,4694095036⟩⟩,
        ⟨⟨false,478623871⟩,⟨false,479811649⟩⟩, ⟨⟨true,50037206⟩,⟨true,49887226⟩⟩,
        ⟨⟨false,5284891⟩,⟨false,5303805⟩⟩, ⟨⟨true,569423⟩,⟨true,566832⟩⟩,
        ⟨⟨false,61295⟩,⟨false,61892⟩⟩, ⟨⟨true,6938⟩,⟨true,6566⟩⟩,
        ⟨⟨false,599⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6033306150896⟩,⟨false,6034849339589⟩⟩, [
        ⟨⟨false,6009572714559⟩,⟨false,6011132294615⟩⟩,
        ⟨⟨true,505209432565⟩,⟨true,504746267970⟩⟩,
        ⟨⟨false,47296807197⟩,⟨false,47365438637⟩⟩, ⟨⟨true,4678597254⟩,⟨true,4669401728⟩⟩,
        ⟨⟨false,475989147⟩,⟨false,477172744⟩⟩, ⟨⟨true,49753744⟩,⟨true,49604321⟩⟩,
        ⟨⟨false,5254222⟩,⟨false,5273100⟩⟩, ⟨⟨true,566091⟩,⟨true,563466⟩⟩,
        ⟨⟨false,60910⟩,⟨false,61550⟩⟩, ⟨⟨true,6922⟩,⟨true,6511⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6033306150896⟩,⟨false,6034849339589⟩⟩,
        ⟨⟨true,507552573244⟩,⟨true,507089568208⟩⟩,
        ⟨⟨false,47535695960⟩,⟨false,47604448986⟩⟩, ⟨⟨true,4703520793⟩,⟨true,4694298660⟩⟩,
        ⟨⟨false,478626495⟩,⟨false,479814372⟩⟩, ⟨⟨true,50037269⟩,⟨true,49887241⟩⟩,
        ⟨⟨false,5284875⟩,⟨false,5303837⟩⟩, ⟨⟨true,569455⟩,⟨true,566816⟩⟩,
        ⟨⟨false,61279⟩,⟨false,61924⟩⟩, ⟨⟨true,6970⟩,⟨true,6550⟩⟩,
        ⟨⟨false,583⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6147747606849⟩,⟨false,6149298046852⟩⟩, [
        ⟨⟨false,6124011063206⟩,⟨false,6125577923132⟩⟩,
        ⟨⟨true,504531552770⟩,⟨true,504062308131⟩⟩,
        ⟨⟨false,47302952360⟩,⟨false,47371665272⟩⟩, ⟨⟨true,4678534433⟩,⟨true,4669337673⟩⟩,
        ⟨⟨false,475989816⟩,⟨false,477173475⟩⟩, ⟨⟨true,49753757⟩,⟨true,49604286⟩⟩,
        ⟨⟨false,5254206⟩,⟨false,5273132⟩⟩, ⟨⟨true,566108⟩,⟨true,563435⟩⟩,
        ⟨⟨false,60894⟩,⟨false,61582⟩⟩, ⟨⟨true,6939⟩,⟨true,6480⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6147747606849⟩,⟨false,6149298046852⟩⟩,
        ⟨⟨true,506874661593⟩,⟨true,506405576787⟩⟩,
        ⟨⟨false,47541841473⟩,⟨false,47610675972⟩⟩, ⟨⟨true,4703457968⟩,⟨true,4694234601⟩⟩,
        ⟨⟨false,478627164⟩,⟨false,479815103⟩⟩, ⟨⟨true,50037282⟩,⟨true,49887206⟩⟩,
        ⟨⟨false,5284859⟩,⟨false,5303869⟩⟩, ⟨⟨true,569472⟩,⟨true,566785⟩⟩,
        ⟨⟨false,61263⟩,⟨false,61956⟩⟩, ⟨⟨true,6987⟩,⟨true,6519⟩⟩,
        ⟨⟨false,567⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6225742802835⟩,⟨false,6227301466327⟩⟩, [
        ⟨⟨false,6201988260426⟩,⟨false,6203563423956⟩⟩,
        ⟨⟨true,502894708707⟩,⟨true,502421270692⟩⟩,
        ⟨⟨false,47338781316⟩,⟨false,47407661543⟩⟩, ⟨⟨true,4677720046⟩,⟨true,4668517452⟩⟩,
        ⟨⟨false,476008937⟩,⟨false,477192809⟩⟩, ⟨⟨true,49753317⟩,⟨true,49603794⟩⟩,
        ⟨⟨false,5254196⟩,⟨false,5273170⟩⟩, ⟨⟨true,566124⟩,⟨true,563403⟩⟩,
        ⟨⟨false,60878⟩,⟨false,61614⟩⟩, ⟨⟨true,6955⟩,⟨true,6448⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6225742802835⟩,⟨false,6227301466327⟩⟩,
        ⟨⟨true,505237408292⟩,⟨true,504764131170⟩⟩,
        ⟨⟨false,47577680043⟩,⟨false,47646681858⟩⟩, ⟨⟨true,4702643349⟩,⟨true,4693414144⟩⟩,
        ⟨⟨false,478646290⟩,⟨false,479834442⟩⟩, ⟨⟨true,50036842⟩,⟨true,49886714⟩⟩,
        ⟨⟨false,5284849⟩,⟨false,5303907⟩⟩, ⟨⟨true,569488⟩,⟨true,566753⟩⟩,
        ⟨⟨false,61247⟩,⟨false,61988⟩⟩, ⟨⟨true,7003⟩,⟨true,6487⟩⟩,
        ⟨⟨false,551⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6278458398168⟩,⟨false,6280024854058⟩⟩, [
        ⟨⟨false,6254668871881⟩,⟨false,6256251920947⟩⟩,
        ⟨⟨true,500991606516⟩,⟨true,500515239704⟩⟩,
        ⟨⟨false,47408531140⟩,⟨false,47477611992⟩⟩, ⟨⟨true,4675127550⟩,⟨true,4665914014⟩⟩,
        ⟨⟨false,476106575⟩,⟨false,477291041⟩⟩, ⟨⟨true,49749613⟩,⟨true,49600020⟩⟩,
        ⟨⟨false,5254317⟩,⟨false,5273339⟩⟩, ⟨⟨true,566140⟩,⟨true,563371⟩⟩,
        ⟨⟨false,60862⟩,⟨false,61646⟩⟩, ⟨⟨true,6971⟩,⟨true,6416⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6278458398168⟩,⟨false,6280024854058⟩⟩,
        ⟨⟨true,503333005799⟩,⟨true,502856801584⟩⟩,
        ⟨⟨false,47647478854⟩,⟨false,47716681293⟩⟩, ⟨⟨true,4700048981⟩,⟨true,4690808830⟩⟩,
        ⟨⟨false,478744000⟩,⟨false,479932747⟩⟩, ⟨⟨true,50033136⟩,⟨true,49882936⟩⟩,
        ⟨⟨false,5284970⟩,⟨false,5304076⟩⟩, ⟨⟨true,569504⟩,⟨true,566721⟩⟩,
        ⟨⟨false,61231⟩,⟨false,62020⟩⟩, ⟨⟨true,7019⟩,⟨true,6455⟩⟩,
        ⟨⟨false,535⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6313792752430⟩,⟨false,6315365939998⟩⟩, [
        ⟨⟨false,6289956287430⟩,⟨false,6291546154162⟩⟩,
        ⟨⟨true,499180487653⟩,⟨true,498702052923⟩⟩,
        ⟨⟨false,47502159128⟩,⟨false,47571438780⟩⟩, ⟨⟨true,4670252425⟩,⟨true,4661024030⟩⟩,
        ⟨⟨false,476362187⟩,⟨false,477547713⟩⟩, ⟨⟨true,49736139⟩,⟨true,49586435⟩⟩,
        ⟨⟨false,5255012⟩,⟨false,5274084⟩⟩, ⟨⟨true,566125⟩,⟨true,563308⟩⟩,
        ⟨⟨false,60846⟩,⟨false,61678⟩⟩, ⟨⟨true,6987⟩,⟨true,6384⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6313792752430⟩,⟨false,6315365939998⟩⟩,
        ⟨⟨true,501519442980⟩,⟨true,501041172825⟩⟩,
        ⟨⟨false,47741235001⟩,⟨false,47810636244⟩⟩, ⟨⟨true,4695167090⟩,⟨true,4685912071⟩⟩,
        ⟨⟨false,478999974⟩,⟨false,480189778⟩⟩, ⟨⟨true,50019642⟩,⟨true,49869331⟩⟩,
        ⟨⟨false,5285666⟩,⟨false,5304822⟩⟩, ⟨⟨true,569489⟩,⟨true,566658⟩⟩,
        ⟨⟨false,61215⟩,⟨false,62052⟩⟩, ⟨⟨true,7035⟩,⟨true,6423⟩⟩,
        ⟨⟨false,519⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6337280533118⟩,⟨false,6338859205520⟩⟩, [
        ⟨⟨false,6313391747233⟩,⟨false,6314987169149⟩⟩,
        ⟨⟨true,497619941705⟩,⟨true,497140034875⟩⟩,
        ⟨⟨false,47606522506⟩,⟨false,47675981304⟩⟩, ⟨⟨true,4663242657⟩,⟨true,4653997047⟩⟩,
        ⟨⟨false,476835020⟩,⟨false,478022082⟩⟩, ⟨⟨true,49704132⟩,⟨true,49554253⟩⟩,
        ⟨⟨false,5257167⟩,⟨false,5276297⟩⟩, ⟨⟨true,566001⟩,⟨true,563133⟩⟩,
        ⟨⟨false,60832⟩,⟨false,61712⟩⟩, ⟨⟨true,7003⟩,⟨true,6352⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6337280533118⟩,⟨false,6338859205520⟩⟩,
        ⟨⟨true,499955382890⟩,⟨true,499475642519⟩⟩,
        ⟨⟨false,47845835434⟩,⟨false,47915415860⟩⟩, ⟨⟨true,4688141266⟩,⟨true,4678869015⟩⟩,
        ⟨⟨false,479473899⟩,⟨false,480665240⟩⟩, ⟨⟨true,49987560⟩,⟨true,49837077⟩⟩,
        ⟨⟨false,5287826⟩,⟨false,5307038⟩⟩, ⟨⟨true,569365⟩,⟨true,566483⟩⟩,
        ⟨⟨false,61201⟩,⟨false,62086⟩⟩, ⟨⟨true,7051⟩,⟨true,6391⟩⟩,
        ⟨⟨false,503⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6352764191726⟩,⟨false,6354347150540⟩⟩, [
        ⟨⟨false,6328823328366⟩,⟨false,6330423089638⟩⟩,
        ⟨⟨true,496355830842⟩,⟨true,495874860493⟩⟩,
        ⟨⟨false,47710370984⟩,⟨false,47779982511⟩⟩, ⟨⟨true,4654686619⟩,⟨true,4645423166⟩⟩,
        ⟨⟨false,477541974⟩,⟨false,478730956⟩⟩, ⟨⟨true,49645572⟩,⟨true,49495456⟩⟩,
        ⟨⟨false,5262010⟩,⟨false,5281209⟩⟩, ⟨⟨true,565620⟩,⟨true,562700⟩⟩,
        ⟨⟨false,60842⟩,⟨false,61770⟩⟩, ⟨⟨true,7019⟩,⟨true,6320⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6352764191726⟩,⟨false,6354347150540⟩⟩,
        ⟨⟨true,498686981336⟩,⟨true,498206179188⟩⟩,
        ⟨⟨false,47950038435⟩,⟨false,48019771676⟩⟩, ⟨⟨true,4679555851⟩,⟨true,4670265733⟩⟩,
        ⟨⟨false,480183294⟩,⟨false,481376558⟩⟩, ⟨⟨true,49928797⟩,⟨true,49778075⟩⟩,
        ⟨⟨false,5292688⟩,⟨false,5311966⟩⟩, ⟨⟨true,568981⟩,⟨true,566049⟩⟩,
        ⟨⟨false,61211⟩,⟨false,62144⟩⟩, ⟨⟨true,7067⟩,⟨true,6359⟩⟩,
        ⟨⟨false,487⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6362886789268⟩,⟨false,6364472991985⟩⟩, [
        ⟨⟨false,6338897966342⟩,⟨false,6340501008739⟩⟩,
        ⟨⟨true,495375490132⟩,⟨true,494893738138⟩⟩,
        ⟨⟨false,47805960880⟩,⟨false,47875697948⟩⟩, ⟨⟨true,4645346726⟩,⟨true,4636066072⟩⟩,
        ⟨⟨false,478456440⟩,⟨false,479647591⟩⟩, ⟨⟨true,49555873⟩,⟨true,49405455⟩⟩,
        ⟨⟨false,5270807⟩,⟨false,5290083⟩⟩, ⟨⟨true,564774⟩,⟨true,561803⟩⟩,
        ⟨⟨false,60903⟩,⟨false,61879⟩⟩, ⟨⟨true,7035⟩,⟨true,6288⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6362886789268⟩,⟨false,6364472991985⟩⟩,
        ⟨⟨true,497701954493⟩,⟨true,497220371982⟩⟩,
        ⟨⟨false,48046087149⟩,⟨false,48115946059⟩⟩, ⟨⟨true,4670170941⟩,⟨true,4660863588⟩⟩,
        ⟨⟨false,481102186⟩,⟨false,482297623⟩⟩, ⟨⟨true,49838662⟩,⟨true,49687641⟩⟩,
        ⟨⟨false,5301528⟩,⟨false,5320883⟩⟩, ⟨⟨true,568132⟩,⟨true,565148⟩⟩,
        ⟨⟨false,61272⟩,⟨false,62254⟩⟩, ⟨⟨true,7083⟩,⟨true,6327⟩⟩,
        ⟨⟨false,471⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6369449709588⟩,⟨false,6371038303832⟩⟩, [
        ⟨⟨false,6345419193360⟩,⟨false,6347024651792⟩⟩,
        ⟨⟨true,494640151494⟩,⟨true,494157827488⟩⟩,
        ⟨⟨false,47889005912⟩,⟨false,47958843373⟩⟩, ⟨⟨true,4635953662⟩,⟨true,4626657305⟩⟩,
        ⟨⟨false,479520508⟩,⟨false,480713955⟩⟩, ⟨⟨true,49435164⟩,⟨true,49284391⟩⟩,
        ⟨⟨false,5284503⟩,⟨false,5303869⟩⟩, ⟨⟨true,563237⟩,⟨true,560213⟩⟩,
        ⟨⟨false,61057⟩,⟨false,62081⟩⟩, ⟨⟨true,7039⟩,⟨true,6244⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6369449709588⟩,⟨false,6371038303832⟩⟩,
        ⟨⟨true,496961899885⟩,⟨true,496479746099⟩⟩,
        ⟨⟨false,48129666425⟩,⟨false,48199625901⟩⟩, ⟨⟨true,4660717260⟩,⟨true,4651394158⟩⟩,
        ⟨⟨false,482173146⟩,⟨false,483370882⟩⟩, ⟨⟨true,49717166⟩,⟨true,49565793⟩⟩,
        ⟨⟨false,5315312⟩,⟨false,5334756⟩⟩, ⟨⟨true,566585⟩,⟨true,563546⟩⟩,
        ⟨⟨false,61426⟩,⟨false,62458⟩⟩, ⟨⟨true,7087⟩,⟨true,6282⟩⟩,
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
    ⟨true, ⟨⟨false,5258296057919⟩,⟨false,5264629201446⟩⟩, [
        ⟨⟨false,5226621119230⟩,⟨false,5232958922239⟩⟩,
        ⟨⟨true,574876199080⟩,⟨true,573743145656⟩⟩,
        ⟨⟨false,63066558295⟩,⟨false,63239846127⟩⟩, ⟨⟨true,6966120324⟩,⟨true,6941607507⟩⟩,
        ⟨⟨false,765056661⟩,⟨false,768366105⟩⟩, ⟨⟨true,84862359⟩,⟨true,84429111⟩⟩,
        ⟨⟨false,9329259⟩,⟨false,9384780⟩⟩, ⟨⟨true,1039180⟩,⟨true,1032155⟩⟩,
        ⟨⟨false,114319⟩,⟨false,115229⟩⟩, ⟨⟨true,12810⟩,⟨true,12662⟩⟩,
        ⟨⟨false,1383⟩,⟨false,1447⟩⟩, ⟨⟨true,185⟩,⟨true,130⟩⟩], [
        ⟨⟨false,5258296057919⟩,⟨false,5264629201446⟩⟩,
        ⟨⟨true,578364835230⟩,⟨true,577229568644⟩⟩,
        ⟨⟨false,63450811075⟩,⟨false,63624647336⟩⟩, ⟨⟨true,7008620106⟩,⟨true,6984012709⟩⟩,
        ⟨⟨false,769742400⟩,⟨false,773066112⟩⟩, ⟨⟨true,85382792⟩,⟨true,84947536⟩⟩,
        ⟨⟨false,9386684⟩,⟨false,9442480⟩⟩, ⟨⟨true,1045586⟩,⟨true,1038522⟩⟩,
        ⟨⟨false,115027⟩,⟨false,115941⟩⟩, ⟨⟨true,12888⟩,⟨true,12738⟩⟩,
        ⟨⟨false,1389⟩,⟨false,1456⟩⟩, ⟨⟨true,185⟩,⟨true,131⟩⟩, ⟨⟨true,9⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8588907553737⟩,⟨false,8598757387274⟩⟩, [
        ⟨⟨false,8541980011551⟩,⟨false,8551840615389⟩⟩,
        ⟨⟨true,892594235285⟩,⟨true,890860961302⟩⟩,
        ⟨⟨false,93453708603⟩,⟨false,93710156568⟩⟩, ⟨⟨true,9893555288⟩,⟨true,9858557222⟩⟩,
        ⟨⟨false,1045552522⟩,⟨false,1050114851⟩⟩, ⟨⟨true,112026059⟩,⟨true,111448150⟩⟩,
        ⟨⟨false,11936273⟩,⟨false,12008134⟩⟩, ⟨⟨true,1292966⟩,⟨true,1284105⟩⟩,
        ⟨⟨false,138691⟩,⟨false,139833⟩⟩, ⟨⟨true,15220⟩,⟨true,15002⟩⟩,
        ⟨⟨false,1587⟩,⟨false,1705⟩⟩, ⟨⟨true,234⟩,⟨true,126⟩⟩], [
        ⟨⟨false,8588907553737⟩,⟨false,8598757387274⟩⟩,
        ⟨⟨true,897547690899⟩,⟨true,895811536470⟩⟩,
        ⟨⟨false,93978756330⟩,⟨false,94235939387⟩⟩, ⟨⟨true,9949647360⟩,⟨true,9914524749⟩⟩,
        ⟨⟨false,1051546877⟩,⟨false,1056127549⟩⟩, ⟨⟨true,112673477⟩,⟨true,112093048⟩⟩,
        ⟨⟨false,12005943⟩,⟨false,12078134⟩⟩, ⟨⟨true,1300570⟩,⟨true,1291656⟩⟩,
        ⟨⟨false,139516⟩,⟨false,140664⟩⟩, ⟨⟨true,15308⟩,⟨true,15090⟩⟩,
        ⟨⟨false,1593⟩,⟨false,1715⟩⟩, ⟨⟨true,234⟩,⟨true,127⟩⟩, ⟨⟨true,25⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10680524292224⟩,⟨false,10692272056282⟩⟩, [
        ⟨⟨false,10626641372514⟩,⟨false,10638404731629⟩⟩,
        ⟨⟨true,1062694538199⟩,⟨true,1060649389733⟩⟩,
        ⟨⟨false,107317025147⟩,⟨false,107612005724⟩⟩,
        ⟨⟨true,11032537854⟩,⟨true,10993294897⟩⟩, ⟨⟨false,1138657536⟩,⟨false,1143659463⟩⟩,
        ⟨⟨true,119727214⟩,⟨true,119105470⟩⟩, ⟨⟨false,12567483⟩,⟨false,12643632⟩⟩,
        ⟨⟨true,1345538⟩,⟨true,1336240⟩⟩, ⟨⟨false,142988⟩,⟨false,144214⟩⟩,
        ⟨⟨true,15607⟩,⟨true,15336⟩⟩, ⟨⟨false,1591⟩,⟨false,1759⟩⟩, ⟨⟨true,266⟩,⟨true,110⟩⟩], [
        ⟨⟨false,10680524292224⟩,⟨false,10692272056282⟩⟩,
        ⟨⟨true,1068217460024⟩,⟨true,1066169279117⟩⟩,
        ⟨⟨false,107888785337⟩,⟨false,108184559203⟩⟩,
        ⟨⟨true,11092480398⟩,⟨true,11053104274⟩⟩, ⟨⟨false,1144968594⟩,⟨false,1149989896⟩⟩,
        ⟨⟨true,120400913⟩,⟨true,119776534⟩⟩, ⟨⟨false,12639319⟩,⟨false,12715808⟩⟩,
        ⟨⟨true,1353326⟩,⟨true,1343971⟩⟩, ⟨⟨false,143828⟩,⟨false,145058⟩⟩,
        ⟨⟨true,15697⟩,⟨true,15425⟩⟩, ⟨⟨false,1597⟩,⟨false,1769⟩⟩, ⟨⟨true,266⟩,⟨true,111⟩⟩,
        ⟨⟨true,41⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11982849447773⟩,⟨false,11995585674756⟩⟩, [
        ⟨⟨false,11926016026242⟩,⟨false,11938770965705⟩⟩,
        ⟨⟨true,1150119339709⟩,⟨true,1147914776851⟩⟩,
        ⟨⟨false,113199558443⟩,⟨false,113511696774⟩⟩,
        ⟨⟨true,11432128260⟩,⟨true,11391280096⟩⟩, ⟨⟨false,1165679010⟩,⟨false,1170820850⟩⟩,
        ⟨⟨true,121579885⟩,⟨true,120946418⟩⟩, ⟨⟨false,12693309⟩,⟨false,12770440⟩⟩,
        ⟨⟨true,1354261⟩,⟨true,1344850⟩⟩, ⟨⟨false,143557⟩,⟨false,144838⟩⟩,
        ⟨⟨true,15673⟩,⟨true,15353⟩⟩, ⟨⟨false,1575⟩,⟨false,1791⟩⟩, ⟨⟨true,298⟩,⟨true,94⟩⟩], [
        ⟨⟨false,11982849447773⟩,⟨false,11995585674756⟩⟩,
        ⟨⟨true,1155841892239⟩,⟨true,1153634284731⟩⟩,
        ⟨⟨false,113784871951⟩,⟨false,114097819898⟩⟩,
        ⟨⟨true,11492996386⟩,⟨true,11452012862⟩⟩, ⟨⟨false,1172053188⟩,⟨false,1177214629⟩⟩,
        ⟨⟨true,122257934⟩,⟨true,121621810⟩⟩, ⟨⟨false,12765443⟩,⟨false,12842917⟩⟩,
        ⟨⟨true,1362070⟩,⟨true,1352601⟩⟩, ⟨⟨false,144401⟩,⟨false,145682⟩⟩,
        ⟨⟨true,15763⟩,⟨true,15443⟩⟩, ⟨⟨false,1581⟩,⟨false,1801⟩⟩, ⟨⟨true,298⟩,⟨true,95⟩⟩,
        ⟨⟨true,57⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12786812217778⟩,⟨false,12800039399526⟩⟩, [
        ⟨⟨false,12728849809482⟩,⟨false,12742097433897⟩⟩,
        ⟨⟨true,1192581626433⟩,⟨true,1190296785887⟩⟩,
        ⟨⟨false,115450564012⟩,⟨false,115769938745⟩⟩,
        ⟨⟨true,11552940409⟩,⟨true,11511541911⟩⟩, ⟨⟨false,1172140568⟩,⟨false,1177321068⟩⟩,
        ⟨⟨true,121931552⟩,⟨true,121295462⟩⟩, ⟨⟨false,12712247⟩,⟨false,12789579⟩⟩,
        ⟨⟨true,1355329⟩,⟨true,1345860⟩⟩, ⟨⟨false,143589⟩,⟨false,144919⟩⟩,
        ⟨⟨true,15705⟩,⟨true,15337⟩⟩, ⟨⟨false,1559⟩,⟨false,1823⟩⟩, ⟨⟨true,330⟩,⟨true,78⟩⟩], [
        ⟨⟨false,12786812217778⟩,⟨false,12800039399526⟩⟩,
        ⟨⟨true,1198364486176⟩,⟨true,1196076610921⟩⟩,
        ⟨⟨false,116039118323⟩,⟨false,116359306698⟩⟩,
        ⟨⟨true,11613984078⟩,⟨true,11572449751⟩⟩, ⟨⟨false,1178524253⟩,⟨false,1183724395⟩⟩,
        ⟨⟨true,122610125⟩,⟨true,121971375⟩⟩, ⟨⟨false,12784410⟩,⟨false,12862085⟩⟩,
        ⟨⟨true,1363142⟩,⟨true,1353611⟩⟩, ⟨⟨false,144433⟩,⟨false,145763⟩⟩,
        ⟨⟨true,15795⟩,⟨true,15427⟩⟩, ⟨⟨false,1565⟩,⟨false,1833⟩⟩, ⟨⟨true,330⟩,⟨true,79⟩⟩,
        ⟨⟨true,73⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13278887593691⟩,⟨false,13292342315343⟩⟩, [
        ⟨⟨false,13220558314745⟩,⟨false,13234034300502⟩⟩,
        ⟨⟨true,1211473713505⟩,⟨true,1209148785578⟩⟩,
        ⟨⟨false,116181789360⟩,⟨false,116503983564⟩⟩,
        ⟨⟨true,11581778826⟩,⟨true,11540218190⟩⟩, ⟨⟨false,1173276783⟩,⟨false,1178465859⟩⟩,
        ⟨⟨true,121977452⟩,⟨true,121340897⟩⟩, ⟨⟨false,12714060⟩,⟨false,12791458⟩⟩,
        ⟨⟨true,1355429⟩,⟨true,1345910⟩⟩, ⟨⟨false,143573⟩,⟨false,144951⟩⟩,
        ⟨⟨true,15737⟩,⟨true,15321⟩⟩, ⟨⟨false,1543⟩,⟨false,1855⟩⟩, ⟨⟨true,362⟩,⟨true,62⟩⟩], [
        ⟨⟨false,13278887593691⟩,⟨false,13292342315343⟩⟩,
        ⟨⟨true,1217270954606⟩,⟨true,1214942997939⟩⟩,
        ⟨⟨false,116770913732⟩,⟨false,117093922415⟩⟩,
        ⟨⟨true,11642845378⟩,⟨true,11601148837⟩⟩, ⟨⟨false,1179661387⟩,⟨false,1184870111⟩⟩,
        ⟨⟨true,122656062⟩,⟨true,122016845⟩⟩, ⟨⟨false,12786224⟩,⟨false,12863966⟩⟩,
        ⟨⟨true,1363242⟩,⟨true,1353662⟩⟩, ⟨⟨false,144417⟩,⟨false,145795⟩⟩,
        ⟨⟨true,15827⟩,⟨true,15411⟩⟩, ⟨⟨false,1549⟩,⟨false,1865⟩⟩, ⟨⟨true,362⟩,⟨true,63⟩⟩,
        ⟨⟨true,89⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13577499083008⟩,⟨false,13591047634005⟩⟩, [
        ⟨⟨false,13519082203437⟩,⟨false,13532652328538⟩⟩,
        ⟨⟨true,1218600969548⟩,⟨true,1216255946107⟩⟩,
        ⟨⟨false,116356175975⟩,⟨false,116679322659⟩⟩,
        ⟨⟨true,11586209547⟩,⟨true,11544612757⟩⟩, ⟨⟨false,1173390089⟩,⟨false,1178580454⟩⟩,
        ⟨⟨true,121980494⟩,⟨true,121343858⟩⟩, ⟨⟨false,12714116⟩,⟨false,12791563⟩⟩,
        ⟨⟨true,1355461⟩,⟨true,1345894⟩⟩, ⟨⟨false,143557⟩,⟨false,144983⟩⟩,
        ⟨⟨true,15769⟩,⟨true,15305⟩⟩, ⟨⟨false,1527⟩,⟨false,1887⟩⟩, ⟨⟨true,394⟩,⟨true,46⟩⟩], [
        ⟨⟨false,13577499083008⟩,⟨false,13591047634005⟩⟩,
        ⟨⟨true,1224400416618⟩,⟨true,1222052365870⟩⟩,
        ⟨⟨false,116945357267⟩,⟨false,117269318561⟩⟩,
        ⟨⟨true,11647277603⟩,⟨true,11605544902⟩⟩, ⟨⟨false,1179774734⟩,⟨false,1184984748⟩⟩,
        ⟨⟨true,122659104⟩,⟨true,122019807⟩⟩, ⟨⟨false,12786280⟩,⟨false,12864071⟩⟩,
        ⟨⟨true,1363274⟩,⟨true,1353646⟩⟩, ⟨⟨false,144401⟩,⟨false,145827⟩⟩,
        ⟨⟨true,15859⟩,⟨true,15395⟩⟩, ⟨⟨false,1533⟩,⟨false,1897⟩⟩, ⟨⟨true,394⟩,⟨true,47⟩⟩,
        ⟨⟨true,105⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13757162881986⟩,⟨false,13770741274964⟩⟩, [
        ⟨⟨false,13698736746436⟩,⟨false,13712336776967⟩⟩,
        ⟨⟨true,1220263126419⟩,⟨true,1217907792626⟩⟩,
        ⟨⟨false,116374515611⟩,⟨false,116697878631⟩⟩,
        ⟨⟨true,11586437673⟩,⟨true,11544836905⟩⟩, ⟨⟨false,1173392966⟩,⟨false,1178583438⟩⟩,
        ⟨⟨true,121980561⟩,⟨true,121343876⟩⟩, ⟨⟨false,12714100⟩,⟨false,12791595⟩⟩,
        ⟨⟨true,1355493⟩,⟨true,1345878⟩⟩, ⟨⟨false,143541⟩,⟨false,145015⟩⟩,
        ⟨⟨true,15801⟩,⟨true,15289⟩⟩, ⟨⟨false,1511⟩,⟨false,1919⟩⟩, ⟨⟨true,426⟩,⟨true,30⟩⟩], [
        ⟨⟨false,13757162881986⟩,⟨false,13770741274964⟩⟩,
        ⟨⟨true,1226062686564⟩,⟨true,1223704325456⟩⟩,
        ⟨⟨false,116963698361⟩,⟨false,117287876006⟩⟩,
        ⟨⟨true,11647505749⟩,⟨true,11605769072⟩⟩, ⟨⟨false,1179777611⟩,⟨false,1184987732⟩⟩,
        ⟨⟨true,122659171⟩,⟨true,122019825⟩⟩, ⟨⟨false,12786264⟩,⟨false,12864103⟩⟩,
        ⟨⟨true,1363306⟩,⟨true,1353630⟩⟩, ⟨⟨false,144385⟩,⟨false,145859⟩⟩,
        ⟨⟨true,15891⟩,⟨true,15379⟩⟩, ⟨⟨false,1517⟩,⟨false,1929⟩⟩, ⟨⟨true,426⟩,⟨true,31⟩⟩,
        ⟨⟨true,121⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13864330531231⟩,⟨false,13877925725352⟩⟩, [
        ⟨⟨false,13805901823103⟩,⟨false,13819518680895⟩⟩,
        ⟨⟨true,1219679525507⟩,⟨true,1217318238977⟩⟩,
        ⟨⟨false,116379598170⟩,⟨false,116703033920⟩⟩,
        ⟨⟨true,11586387812⟩,⟨true,11544785996⟩⟩, ⟨⟨false,1173393472⟩,⟨false,1178584002⟩⟩,
        ⟨⟨true,121980576⟩,⟨true,121343843⟩⟩, ⟨⟨false,12714084⟩,⟨false,12791627⟩⟩,
        ⟨⟨true,1355510⟩,⟨true,1345847⟩⟩, ⟨⟨false,143525⟩,⟨false,145047⟩⟩,
        ⟨⟨true,15818⟩,⟨true,15258⟩⟩, ⟨⟨false,1495⟩,⟨false,1951⟩⟩, ⟨⟨true,443⟩,⟨false,1⟩⟩], [
        ⟨⟨false,13864330531231⟩,⟨false,13877925725352⟩⟩,
        ⟨⟨true,1225479060344⟩,⟨true,1223114746735⟩⟩,
        ⟨⟨false,116968781186⟩,⟨false,117293031565⟩⟩,
        ⟨⟨true,11647455885⟩,⟨true,11605718160⟩⟩, ⟨⟨false,1179778117⟩,⟨false,1184988296⟩⟩,
        ⟨⟨true,122659186⟩,⟨true,122019792⟩⟩, ⟨⟨false,12786248⟩,⟨false,12864135⟩⟩,
        ⟨⟨true,1363323⟩,⟨true,1353599⟩⟩, ⟨⟨false,144369⟩,⟨false,145891⟩⟩,
        ⟨⟨true,15908⟩,⟨true,15348⟩⟩, ⟨⟨false,1501⟩,⟨false,1961⟩⟩, ⟨⟨true,443⟩,⟨true,0⟩⟩,
        ⟨⟨true,137⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13927704315887⟩,⟨false,13941319473510⟩⟩, [
        ⟨⟨false,13869262010480⟩,⟨false,13882898899832⟩⟩,
        ⟨⟨true,1218398332702⟩,⟨true,1216033078252⟩⟩,
        ⟨⟨false,116406646453⟩,⟨false,116730231881⟩⟩,
        ⟨⟨true,11585793967⟩,⟨true,11544187262⟩⟩, ⟨⟨false,1173406950⟩,⟨false,1178597661⟩⟩,
        ⟨⟨true,121980283⟩,⟨true,121343500⟩⟩, ⟨⟨false,12714070⟩,⟨false,12791662⟩⟩,
        ⟨⟨true,1355526⟩,⟨true,1345815⟩⟩, ⟨⟨false,143509⟩,⟨false,145079⟩⟩,
        ⟨⟨true,15834⟩,⟨true,15226⟩⟩, ⟨⟨false,1479⟩,⟨false,1983⟩⟩, ⟨⟨true,459⟩,⟨false,33⟩⟩], [
        ⟨⟨false,13927704315887⟩,⟨false,13941319473510⟩⟩,
        ⟨⟨true,1224197568969⟩,⟨true,1221829288220⟩⟩,
        ⟨⟨false,116995836262⟩,⟨false,117320236309⟩⟩,
        ⟨⟨true,11646861879⟩,⟨true,11605119266⟩⟩, ⟨⟨false,1179791597⟩,⟨false,1185001960⟩⟩,
        ⟨⟨true,122658893⟩,⟨true,122019449⟩⟩, ⟨⟨false,12786235⟩,⟨false,12864170⟩⟩,
        ⟨⟨true,1363339⟩,⟨true,1353567⟩⟩, ⟨⟨false,144353⟩,⟨false,145923⟩⟩,
        ⟨⟨true,15924⟩,⟨true,15316⟩⟩, ⟨⟨false,1485⟩,⟨false,1993⟩⟩, ⟨⟨true,459⟩,⟨false,32⟩⟩,
        ⟨⟨true,153⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13964860730812⟩,⟨false,13978493639713⟩⟩, [
        ⟨⟨false,13906395160293⟩,⟨false,13920049870361⟩⟩,
        ⟨⟨true,1217095871909⟩,⟨true,1214727855767⟩⟩,
        ⟨⟨false,116453003973⟩,⟨false,116776765246⟩⟩,
        ⟨⟨true,11584120088⟩,⟨true,11542504390⟩⟩, ⟨⟨false,1173468210⟩,⟨false,1178659388⟩⟩,
        ⟨⟨true,121978033⟩,⟨true,121341184⟩⟩, ⟨⟨false,12714130⟩,⟨false,12791771⟩⟩,
        ⟨⟨true,1355542⟩,⟨true,1345783⟩⟩, ⟨⟨false,143493⟩,⟨false,145111⟩⟩,
        ⟨⟨true,15850⟩,⟨true,15194⟩⟩, ⟨⟨false,1463⟩,⟨false,2015⟩⟩, ⟨⟨true,475⟩,⟨false,65⟩⟩], [
        ⟨⟨false,13964860730812⟩,⟨false,13978493639713⟩⟩,
        ⟨⟨true,1222894268188⟩,⟨true,1220523226783⟩⟩,
        ⟨⟨false,117042224539⟩,⟨false,117366800431⟩⟩,
        ⟨⟨true,11645186858⟩,⟨true,11603435251⟩⟩, ⟨⟨false,1179852901⟩,⟨false,1185063731⟩⟩,
        ⟨⟨true,122656640⟩,⟨true,122017132⟩⟩, ⟨⟨false,12786295⟩,⟨false,12864279⟩⟩,
        ⟨⟨true,1363355⟩,⟨true,1353535⟩⟩, ⟨⟨false,144337⟩,⟨false,145955⟩⟩,
        ⟨⟨true,15940⟩,⟨true,15284⟩⟩, ⟨⟨false,1469⟩,⟨false,2025⟩⟩, ⟨⟨true,475⟩,⟨false,64⟩⟩,
        ⟨⟨true,169⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13986459857106⟩,⟨false,14000106696892⟩⟩, [
        ⟨⟨false,13927967028731⟩,⟨false,13941635723799⟩⟩,
        ⟨⟨true,1216017082061⟩,⟨true,1213647101659⟩⟩,
        ⟨⟨false,116507345672⟩,⟨false,116831276133⟩⟩,
        ⟨⟨true,11581362702⟩,⟨true,11539735007⟩⟩, ⟨⟨false,1173609115⟩,⟨false,1178801112⟩⟩,
        ⟨⟨true,121970803⟩,⟨true,121333858⟩⟩, ⟨⟨false,12714484⟩,⟨false,12792174⟩⟩,
        ⟨⟨true,1355547⟩,⟨true,1345740⟩⟩, ⟨⟨false,143477⟩,⟨false,145143⟩⟩,
        ⟨⟨true,15866⟩,⟨true,15162⟩⟩, ⟨⟨false,1447⟩,⟨false,2047⟩⟩, ⟨⟨true,491⟩,⟨false,97⟩⟩], [
        ⟨⟨false,13986459857106⟩,⟨false,14000106696892⟩⟩,
        ⟨⟨true,1221814095293⟩,⟨true,1219441090523⟩⟩,
        ⟨⟨false,117096636921⟩,⟨false,117421382038⟩⟩,
        ⟨⟨true,11642425834⟩,⟨true,11600662223⟩⟩, ⟨⟨false,1179993995⟩,⟨false,1185205643⟩⟩,
        ⟨⟨true,122649401⟩,⟨true,122009796⟩⟩, ⟨⟨false,12786649⟩,⟨false,12864683⟩⟩,
        ⟨⟨true,1363360⟩,⟨true,1353491⟩⟩, ⟨⟨false,144321⟩,⟨false,145987⟩⟩,
        ⟨⟨true,15956⟩,⟨true,15252⟩⟩, ⟨⟨false,1453⟩,⟨false,2057⟩⟩, ⟨⟨true,491⟩,⟨false,96⟩⟩,
        ⟨⟨true,185⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13998908350179⟩,⟨false,14012565356708⟩⟩, [
        ⟨⟨false,13940389066732⟩,⟨false,13954067964121⟩⟩,
        ⟨⟨true,1215209397394⟩,⟨true,1212837991970⟩⟩,
        ⟨⟨false,116560089103⟩,⟨false,116884167608⟩⟩,
        ⟨⟨true,11577903354⟩,⟨true,11536262352⟩⟩, ⟨⟨false,1173836984⟩,⟨false,1179030121⟩⟩,
        ⟨⟨true,121955750⟩,⟨true,121318670⟩⟩, ⟨⟨false,12715463⟩,⟨false,12793205⟩⟩,
        ⟨⟨true,1355504⟩,⟨true,1345649⟩⟩, ⟨⟨false,143461⟩,⟨false,145175⟩⟩,
        ⟨⟨true,15882⟩,⟨true,15130⟩⟩, ⟨⟨false,1431⟩,⟨false,2079⟩⟩, ⟨⟨true,507⟩,⟨false,129⟩⟩], [
        ⟨⟨false,13998908350179⟩,⟨false,14012565356708⟩⟩,
        ⟨⟨true,1221004675443⟩,⟨true,1218630246239⟩⟩,
        ⟨⟨false,117149494654⟩,⟨false,117474387900⟩⟩,
        ⟨⟨true,11638958924⟩,⟨true,11597181993⟩⟩, ⟨⟨false,1180222366⟩,⟨false,1185435154⟩⟩,
        ⟨⟨true,122634316⟩,⟨true,121994573⟩⟩, ⟨⟨false,12787630⟩,⟨false,12865717⟩⟩,
        ⟨⟨true,1363317⟩,⟨true,1353399⟩⟩, ⟨⟨false,144305⟩,⟨false,146019⟩⟩,
        ⟨⟨true,15972⟩,⟨true,15220⟩⟩, ⟨⟨false,1437⟩,⟨false,2089⟩⟩, ⟨⟨true,507⟩,⟨false,128⟩⟩,
        ⟨⟨true,201⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14006021723423⟩,⟨false,14019685793086⟩⟩, [
        ⟨⟨false,13947479545369⟩,⟨false,13961165525770⟩⟩,
        ⟨⟨true,1214641389598⟩,⟨true,1212268954820⟩⟩,
        ⟨⟨false,116605722906⟩,⟨false,116929923502⟩⟩,
        ⟨⟨true,11574226505⟩,⟨true,11532572318⟩⟩, ⟨⟨false,1174134094⟩,⟨false,1179328586⟩⟩,
        ⟨⟨true,121931692⟩,⟨true,121294438⟩⟩, ⟨⟨false,12717396⟩,⟨false,12795198⟩⟩,
        ⟨⟨true,1355367⟩,⟨true,1345464⟩⟩, ⟨⟨false,143449⟩,⟨false,145211⟩⟩,
        ⟨⟨true,15898⟩,⟨true,15098⟩⟩, ⟨⟨false,1415⟩,⟨false,2111⟩⟩, ⟨⟨true,523⟩,⟨false,161⟩⟩], [
        ⟨⟨false,14006021723423⟩,⟨false,14019685793086⟩⟩,
        ⟨⟨true,1220434822898⟩,⟨true,1218059364362⟩⟩,
        ⟨⟨false,117195277527⟩,⟨false,117520293004⟩⟩,
        ⟨⟨true,11635269994⟩,⟨true,11593479857⟩⟩, ⟨⟨false,1180520456⟩,⟨false,1185734601⟩⟩,
        ⟨⟨true,122610178⟩,⟨true,121970261⟩⟩, ⟨⟨false,12789569⟩,⟨false,12867718⟩⟩,
        ⟨⟨true,1363180⟩,⟨true,1353214⟩⟩, ⟨⟨false,144293⟩,⟨false,146055⟩⟩,
        ⟨⟨true,15988⟩,⟨true,15188⟩⟩, ⟨⟨false,1421⟩,⟨false,2121⟩⟩, ⟨⟨true,523⟩,⟨false,160⟩⟩,
        ⟨⟨true,217⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14010051793777⟩,⟨false,14023720593438⟩⟩, [
        ⟨⟨false,13951491299954⟩,⟨false,13965182019238⟩⟩,
        ⟨⟨true,1214259175843⟩,⟨true,1211886011665⟩⟩,
        ⟨⟨false,116642213192⟩,⟨false,116966510635⟩⟩,
        ⟨⟨true,11570735591⟩,⟨true,11529069296⟩⟩, ⟨⟨false,1174468746⟩,⟨false,1179664694⟩⟩,
        ⟨⟨true,121899563⟩,⟨true,121262102⟩⟩, ⟨⟨false,12720466⟩,⟨false,12798336⟩⟩,
        ⟨⟨true,1355092⟩,⟨true,1345140⟩⟩, ⟨⟨false,143454⟩,⟨false,145264⟩⟩,
        ⟨⟨true,15914⟩,⟨true,15066⟩⟩, ⟨⟨false,1399⟩,⟨false,2143⟩⟩, ⟨⟨true,539⟩,⟨false,193⟩⟩], [
        ⟨⟨false,14010051793777⟩,⟨false,14023720593438⟩⟩,
        ⟨⟨true,1220050856865⟩,⟨true,1217674668451⟩⟩,
        ⟨⟨false,117231935802⟩,⟨false,117557048307⟩⟩,
        ⟨⟨true,11631762943⟩,⟨true,11589960668⟩⟩, ⟨⟨false,1180856660⟩,⟨false,1186072267⟩⟩,
        ⟨⟨true,122577898⟩,⟨true,121937776⟩⟩, ⟨⟨false,12792653⟩,⟨false,12870869⟩⟩,
        ⟨⟨true,1362905⟩,⟨true,1352887⟩⟩, ⟨⟨false,144298⟩,⟨false,146109⟩⟩,
        ⟨⟨true,16004⟩,⟨true,15156⟩⟩, ⟨⟨false,1405⟩,⟨false,2153⟩⟩, ⟨⟨true,539⟩,⟨false,192⟩⟩,
        ⟨⟨true,233⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14012315540696⟩,⟨false,14025987416619⟩⟩, [
        ⟨⟨false,13953741223632⟩,⟨false,13967435021300⟩⟩,
        ⟨⟨true,1214010526903⟩,⟨true,1211636857045⟩⟩,
        ⟨⟨false,116669735209⟩,⟨false,116994107307⟩⟩,
        ⟨⟨true,11567684574⟩,⟨true,11526007800⟩⟩, ⟨⟨false,1174807487⟩,⟨false,1180004877⟩⟩,
        ⟨⟨true,121861912⟩,⟨true,121224225⟩⟩, ⟨⟨false,12724636⟩,⟨false,12802580⟩⟩,
        ⟨⟨true,1354648⟩,⟨true,1344646⟩⟩, ⟨⟨false,143481⟩,⟨false,145340⟩⟩,
        ⟨⟨true,15930⟩,⟨true,15034⟩⟩, ⟨⟨false,1383⟩,⟨false,2175⟩⟩, ⟨⟨true,555⟩,⟨false,225⟩⟩], [
        ⟨⟨false,14012315540696⟩,⟨false,14025987416619⟩⟩,
        ⟨⟨true,1219800675478⟩,⟨true,1217423980561⟩⟩,
        ⟨⟨false,117259627971⟩,⟨false,117584815345⟩⟩,
        ⟨⟨true,11628693006⟩,⟨true,11586880212⟩⟩, ⟨⟨false,1181197509⟩,⟨false,1186414563⟩⟩,
        ⟨⟨true,122540015⟩,⟨true,121899659⟩⟩, ⟨⟨false,12796851⟩,⟨false,12875137⟩⟩,
        ⟨⟨true,1362459⟩,⟨true,1352389⟩⟩, ⟨⟨false,144326⟩,⟨false,146186⟩⟩,
        ⟨⟨true,16020⟩,⟨true,15124⟩⟩, ⟨⟨false,1389⟩,⟨false,2185⟩⟩, ⟨⟨true,555⟩,⟨false,224⟩⟩,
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
        (hz : (⟨⟨false,245426702628⟩,⟨false,255243770734⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,245426702628⟩,⟨false,255243770734⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z68B1
