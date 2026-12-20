import Discharge.CalEarly.P3Z45D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z45B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z45D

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

private def midA : Iv := ⟨⟨false,22517807076026⟩,⟨false,22519844647847⟩⟩
private def halfA : Iv := ⟨⟨false,4009916486166⟩,⟨false,4009979629819⟩⟩
private def midB : Iv := ⟨⟨false,30649889395305⟩,⟨false,30650939753041⟩⟩
private def halfB : Iv := ⟨⟨false,4121115475375⟩,⟨false,4122165833111⟩⟩
private def midDiff : Iv := ⟨⟨true,8132082319280⟩,⟨true,8131095105191⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136390852088⟩,⟨true,4136338392544⟩⟩,
    ⟨⟨false,131972446889⟩,⟨false,131973368195⟩⟩, ⟨⟨false,1172302267⟩,⟨false,1172393069⟩⟩,
    ⟨⟨true,13622388⟩,⟨true,13622265⟩⟩, ⟨⟨true,1040716⟩,⟨true,1040625⟩⟩,
    ⟨⟨false,10954⟩,⟨false,10958⟩⟩, ⟨⟨false,1346⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136337584043⟩,⟨false,4136391696496⟩⟩,
    ⟨⟨false,131026230553⟩,⟨false,131062222941⟩⟩, ⟨⟨false,1441107477⟩,⟨false,1441774824⟩⟩,
    ⟨⟨true,12153276⟩,⟨true,12140901⟩⟩, ⟨⟨true,1279680⟩,⟨true,1278434⟩⟩,
    ⟨⟨false,5232⟩,⟨false,5253⟩⟩, ⟨⟨false,1941⟩,⟨false,1949⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1797047379394⟩,⟨false,1797636434616⟩⟩, [
        ⟨⟨false,1785779793593⟩,⟨false,1786374181410⟩⟩,
        ⟨⟨true,200223379820⟩,⟨true,200064686067⟩⟩,
        ⟨⟨false,22444520563⟩,⟨false,22472885542⟩⟩, ⟨⟨true,2525804310⟩,⟨true,2521405310⟩⟩,
        ⟨⟨false,283636137⟩,⟨false,284270358⟩⟩, ⟨⟨true,32036715⟩,⟨true,31949210⟩⟩,
        ⟨⟨false,3603538⟩,⟨false,3615288⟩⟩, ⟨⟨true,408524⟩,⟨true,406957⟩⟩,
        ⟨⟨false,46006⟩,⟨false,46234⟩⟩, ⟨⟨true,5260⟩,⟨true,5188⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1797047379394⟩,⟨false,1797636434616⟩⟩,
        ⟨⟨true,201489194472⟩,⟨true,201330490676⟩⟩,
        ⟨⟨false,22586913706⟩,⟨false,22615349782⟩⟩, ⟨⟨true,2541859885⟩,⟨true,2537444832⟩⟩,
        ⟨⟨false,285445256⟩,⟨false,286082207⟩⟩, ⟨⟨true,32241443⟩,⟨true,32153530⟩⟩,
        ⟨⟨false,3626645⟩,⟨false,3638451⟩⟩, ⟨⟨true,411151⟩,⟨true,409573⟩⟩,
        ⟨⟨false,46302⟩,⟨false,46534⟩⟩, ⟨⟨true,5291⟩,⟨true,5220⟩⟩,
        ⟨⟨false,571⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3108457305020⟩,⟨false,3109426482538⟩⟩, [
        ⟨⟨false,3090951541957⟩,⟨false,3091929944483⟩⟩,
        ⟨⟨true,327602930462⟩,⟨true,327339533932⟩⟩,
        ⟨⟨false,34878586804⟩,⟨false,34923917069⟩⟩, ⟨⟨true,3745086105⟩,⟨true,3738350957⟩⟩,
        ⟨⟨false,402954343⟩,⟨false,403885518⟩⟩, ⟨⟨true,43792209⟩,⟨true,43668680⟩⟩,
        ⟨⟨false,4756614⟩,⟨false,4772625⟩⟩, ⟨⟨true,522672⟩,⟨true,520586⟩⟩,
        ⟨⟨false,57204⟩,⟨false,57528⟩⟩, ⟨⟨true,6402⟩,⟨true,6274⟩⟩,
        ⟨⟨false,650⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3108457305020⟩,⟨false,3109426482538⟩⟩,
        ⟨⟨true,329479250580⟩,⟨true,329215885460⟩⟩,
        ⟨⟨false,35080842878⟩,⟨false,35126274259⟩⟩, ⟨⟨true,3767027861⟩,⟨true,3760270288⟩⟩,
        ⟨⟨false,405341984⟩,⟨false,406276864⟩⟩, ⟨⟨true,44054088⟩,⟨true,43930020⟩⟩,
        ⟨⟨false,4785349⟩,⟨false,4801434⟩⟩, ⟨⟨true,525858⟩,⟨true,523758⟩⟩,
        ⟨⟨false,57557⟩,⟨false,57883⟩⟩, ⟨⟨true,6436⟩,⟨true,6311⟩⟩,
        ⟨⟨false,658⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4057552080266⟩,⟨false,4058760402804⟩⟩, [
        ⟨⟨false,4036776112296⟩,⟨false,4037996322135⟩⟩,
        ⟨⟨true,406108774786⟩,⟨true,405776614542⟩⟩,
        ⟨⟨false,41400007924⟩,⟨false,41455223495⟩⟩, ⟨⟨true,4289840641⟩,⟨true,4281924137⟩⟩,
        ⟨⟨false,448374700⟩,⟨false,449435323⟩⟩, ⟨⟨true,47610222⟩,⟨true,47473182⟩⟩,
        ⟨⟨false,5076031⟩,⟨false,5093434⟩⟩, ⟨⟨true,549705⟩,⟨true,547455⟩⟩,
        ⟨⟨false,59448⟩,⟨false,59831⟩⟩, ⟨⟨true,6619⟩,⟨true,6441⟩⟩,
        ⟨⟨false,641⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4057552080266⟩,⟨false,4058760402804⟩⟩,
        ⟨⟨true,408257632590⟩,⟨true,407925545923⟩⟩,
        ⟨⟨false,41625040631⟩,⟨false,41680369215⟩⟩, ⟨⟨true,4313692559⟩,⟨true,4305751306⟩⟩,
        ⟨⟨false,450922531⟩,⟨false,451987163⟩⟩, ⟨⟨true,47885617⟩,⟨true,47748002⟩⟩,
        ⟨⟨false,5105903⟩,⟨false,5123385⟩⟩, ⟨⟨true,552988⟩,⟨true,550722⟩⟩,
        ⟨⟨false,59810⟩,⟨false,60196⟩⟩, ⟨⟨true,6654⟩,⟨true,6479⟩⟩,
        ⟨⟨false,649⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4738749313884⟩,⟨false,4740103502831⟩⟩, [
        ⟨⟨false,4716379215944⟩,⟨false,4717746996658⟩⟩,
        ⟨⟨true,452553471326⟩,⟨true,452176226346⟩⟩,
        ⟨⟨false,44579992629⟩,⟨false,44640779989⟩⟩, ⟨⟨true,4509154657⟩,⟨true,4500678380⟩⟩,
        ⟨⟨false,463477973⟩,⟨false,464589853⟩⟩, ⟨⟨true,48661159⟩,⟨true,48519635⟩⟩,
        ⟨⟨false,5148773⟩,⟨false,5166581⟩⟩, ⟨⟨true,554834⟩,⟨true,552511⟩⟩,
        ⟨⟨false,59778⟩,⟨false,60213⟩⟩, ⟨⟨true,6668⟩,⟨true,6442⟩⟩,
        ⟨⟨false,625⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4738749313884⟩,⟨false,4740103502831⟩⟩,
        ⟨⟨true,454811963173⟩,⟨true,454434820065⟩⟩,
        ⟨⟨false,44812596716⟩,⟨false,44873501469⟩⟩, ⟨⟨true,4533531936⟩,⟨true,4525030156⟩⟩,
        ⟨⟨false,466062276⟩,⟨false,467178257⟩⟩, ⟨⟨true,48939105⟩,⟨true,48797002⟩⟩,
        ⟨⟨false,5178822⟩,⟨false,5196712⟩⟩, ⟨⟨true,558127⟩,⟨true,555789⟩⟩,
        ⟨⟨false,60140⟩,⟨false,60579⟩⟩, ⟨⟨true,6703⟩,⟨true,6480⟩⟩,
        ⟨⟨false,633⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5223622697177⟩,⟨false,5225062388711⟩⟩, [
        ⟨⟨false,5200552273018⟩,⟨false,5202006564226⟩⟩,
        ⟨⟨true,478510692675⟩,⟨true,478103866708⟩⟩,
        ⟨⟨false,45977105027⟩,⟨false,46040886502⟩⟩, ⟨⟨true,4585136689⟩,⟨true,4576419117⟩⟩,
        ⟨⟨false,467608107⟩,⟨false,468737651⟩⟩, ⟨⟨true,48888883⟩,⟨true,48746102⟩⟩,
        ⟨⟨false,5161242⟩,⟨false,5179165⟩⟩, ⟨⟨true,555554⟩,⟨true,553179⟩⟩,
        ⟨⟨false,59792⟩,⟨false,60276⟩⟩, ⟨⟨true,6700⟩,⟨true,6426⟩⟩,
        ⟨⟨false,609⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5223622697177⟩,⟨false,5225062388711⟩⟩,
        ⟨⟨true,480807136261⟩,⟨true,480400426800⟩⟩,
        ⟨⟨false,46211779431⟩,⟨false,46275679760⟩⟩, ⟨⟨true,4609627705⟩,⟨true,4600884423⟩⟩,
        ⟨⟨false,470198669⟩,⟨false,471332333⟩⟩, ⟨⟨true,49167173⟩,⟨true,49023811⟩⟩,
        ⟨⟨false,5191309⟩,⟨false,5209317⟩⟩, ⟨⟨true,558848⟩,⟨true,556458⟩⟩,
        ⟨⟨false,60154⟩,⟨false,60642⟩⟩, ⟨⟨true,6735⟩,⟨true,6464⟩⟩,
        ⟨⟨false,617⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5565898335325⟩,⟨false,5567385464364⟩⟩, [
        ⟨⟨false,5542567196453⟩,⟨false,5544069458544⟩⟩,
        ⟨⟨true,491785853795⟩,⟨true,491359542336⟩⟩,
        ⟨⟨false,46497048217⟩,⟨false,46562320634⟩⟩, ⟨⟨true,4605853940⟩,⟨true,4597046965⟩⟩,
        ⟨⟨false,468435263⟩,⟨false,469569695⟩⟩, ⟨⟨true,48922649⟩,⟨true,48779587⟩⟩,
        ⟨⟨false,5162588⟩,⟨false,5180570⟩⟩, ⟨⟨true,555634⟩,⟨true,553210⟩⟩,
        ⟨⟨false,59776⟩,⟨false,60308⟩⟩, ⟨⟨true,6732⟩,⟨true,6410⟩⟩,
        ⟨⟨false,593⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5565898335325⟩,⟨false,5567385464364⟩⟩,
        ⟨⟨true,494092635022⟩,⟨true,493666445714⟩⟩,
        ⟨⟨false,46732137382⟩,⟨false,46797529068⟩⟩, ⟨⟨true,4630361797⟩,⟨true,4621529067⟩⟩,
        ⟨⟨false,471026514⟩,⟨false,472165068⟩⟩, ⟨⟨true,49200968⟩,⟨true,49057325⟩⟩,
        ⟨⟨false,5192657⟩,⟨false,5210724⟩⟩, ⟨⟨true,558928⟩,⟨true,556489⟩⟩,
        ⟨⟨false,60138⟩,⟨false,60674⟩⟩, ⟨⟨true,6767⟩,⟨true,6448⟩⟩,
        ⟨⟨false,601⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5805514331842⟩,⟨false,5807025637097⟩⟩, [
        ⟨⟨false,5782112323569⟩,⟨false,5783638993297⟩⟩,
        ⟨⟨true,497523128040⟩,⟨true,497083886941⟩⟩,
        ⟨⟨false,46638211729⟩,⟨false,46704125180⟩⟩, ⟨⟨true,4609458635⟩,⟨true,4600626760⟩⟩,
        ⟨⟨false,468528249⟩,⟨false,469663598⟩⟩, ⟨⟨true,48925166⟩,⟨true,48782036⟩⟩,
        ⟨⟨false,5162631⟩,⟨false,5180661⟩⟩, ⟨⟨true,555666⟩,⟨true,553194⟩⟩,
        ⟨⟨false,59760⟩,⟨false,60340⟩⟩, ⟨⟨true,6764⟩,⟨true,6394⟩⟩,
        ⟨⟨false,577⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5805514331842⟩,⟨false,5807025637097⟩⟩,
        ⟨⟨true,499831705059⟩,⟨true,499392587380⟩⟩,
        ⟨⟨false,46873347581⟩,⟨false,46939380387⟩⟩, ⟨⟨true,4633967734⟩,⟨true,4625110097⟩⟩,
        ⟨⟨false,471119537⟩,⟨false,472259006⟩⟩, ⟨⟨true,49203486⟩,⟨true,49059774⟩⟩,
        ⟨⟨false,5192700⟩,⟨false,5210815⟩⟩, ⟨⟨true,558960⟩,⟨true,556473⟩⟩,
        ⟨⟨false,60122⟩,⟨false,60706⟩⟩, ⟨⟨true,6799⟩,⟨true,6432⟩⟩,
        ⟨⟨false,585⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5971873906179⟩,⟨false,5973395732625⟩⟩, [
        ⟨⟨false,5948463604785⟩,⟨false,5950000849972⟩⟩,
        ⟨⟨true,499023676200⟩,⟨true,498575766367⟩⟩,
        ⟨⟨false,46654652838⟩,⟨false,46720746764⟩⟩, ⟨⟨true,4609662560⟩,⟨true,4600827368⟩⟩,
        ⟨⟨false,468530826⟩,⟨false,469666268⟩⟩, ⟨⟨true,48925229⟩,⟨true,48782050⟩⟩,
        ⟨⟨false,5162615⟩,⟨false,5180693⟩⟩, ⟨⟨true,555698⟩,⟨true,553178⟩⟩,
        ⟨⟨false,59744⟩,⟨false,60372⟩⟩, ⟨⟨true,6796⟩,⟨true,6378⟩⟩,
        ⟨⟨false,561⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5971873906179⟩,⟨false,5973395732625⟩⟩,
        ⟨⟨true,501332354360⟩,⟨true,500884567937⟩⟩,
        ⟨⟨false,46889789997⟩,⟨false,46956003288⟩⟩, ⟨⟨true,4634171676⟩,⟨true,4625310721⟩⟩,
        ⟨⟨false,471122114⟩,⟨false,472261677⟩⟩, ⟨⟨true,49203549⟩,⟨true,49059788⟩⟩,
        ⟨⟨false,5192684⟩,⟨false,5210847⟩⟩, ⟨⟨true,558992⟩,⟨true,556457⟩⟩,
        ⟨⟨false,60106⟩,⟨false,60738⟩⟩, ⟨⟨true,6831⟩,⟨true,6416⟩⟩,
        ⟨⟨false,569⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6086415673544⟩,⟨false,6087944702217⟩⟩, [
        ⟨⟨false,6063002227851⟩,⟨false,6064546702987⟩⟩,
        ⟨⟨true,498339194887⟩,⟨true,497885387374⟩⟩,
        ⟨⟨false,46660873682⟩,⟨false,46727047358⟩⟩, ⟨⟨true,4609598741⟩,⟨true,4600762331⟩⟩,
        ⟨⟨false,468531510⟩,⟨false,469667011⟩⟩, ⟨⟨true,48925242⟩,⟨true,48782015⟩⟩,
        ⟨⟨false,5162599⟩,⟨false,5180725⟩⟩, ⟨⟨true,555715⟩,⟨true,553147⟩⟩,
        ⟨⟨false,59728⟩,⟨false,60404⟩⟩, ⟨⟨true,6813⟩,⟨true,6347⟩⟩,
        ⟨⟨false,545⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6086415673544⟩,⟨false,6087944702217⟩⟩,
        ⟨⟨true,500647840694⟩,⟨true,500194156866⟩⟩,
        ⟨⟨false,46896011199⟩,⟨false,46962304237⟩⟩, ⟨⟨true,4634107852⟩,⟨true,4625245680⟩⟩,
        ⟨⟨false,471122798⟩,⟨false,472262420⟩⟩, ⟨⟨true,49203562⟩,⟨true,49059753⟩⟩,
        ⟨⟨false,5192668⟩,⟨false,5210879⟩⟩, ⟨⟨true,559009⟩,⟨true,556426⟩⟩,
        ⟨⟨false,60090⟩,⟨false,60770⟩⟩, ⟨⟨true,6848⟩,⟨true,6385⟩⟩,
        ⟨⟨false,553⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6164625791591⟩,⟨false,6166163023283⟩⟩, [
        ⟨⟨false,6141194222721⟩,⟨false,6142746978705⟩⟩,
        ⟨⟨true,496694141231⟩,⟨true,496236256410⟩⟩,
        ⟨⟨false,46696955951⟩,⟨false,46763292433⟩⟩, ⟨⟨true,4608777065⟩,⟨true,4599934951⟩⟩,
        ⟨⟨false,468550836⟩,⟨false,469686544⟩⟩, ⟨⟨true,48924798⟩,⟨true,48781519⟩⟩,
        ⟨⟨false,5162589⟩,⟨false,5180763⟩⟩, ⟨⟨true,555731⟩,⟨true,553115⟩⟩,
        ⟨⟨false,59712⟩,⟨false,60436⟩⟩, ⟨⟨true,6829⟩,⟨true,6315⟩⟩,
        ⟨⟨false,529⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6164625791591⟩,⟨false,6166163023283⟩⟩,
        ⟨⟨true,499002374194⟩,⟨true,498544614099⟩⟩,
        ⟨⟨false,46932103185⟩,⟨false,46998559025⟩⟩, ⟨⟨true,4633285937⟩,⟨true,4624418067⟩⟩,
        ⟨⟨false,471142132⟩,⟨false,472281961⟩⟩, ⟨⟨true,49203118⟩,⟨true,49059257⟩⟩,
        ⟨⟨false,5192658⟩,⟨false,5210917⟩⟩, ⟨⟨true,559025⟩,⟨true,556394⟩⟩,
        ⟨⟨false,60074⟩,⟨false,60802⟩⟩, ⟨⟨true,6864⟩,⟨true,6353⟩⟩,
        ⟨⟨false,537⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6217586540445⟩,⟨false,6219131567974⟩⟩, [
        ⟨⟨false,6194119748052⟩,⟨false,6195680390429⟩⟩,
        ⟨⟨true,494779970514⟩,⟨true,494319229444⟩⟩,
        ⟨⟨false,46767189965⟩,⟨false,46833721998⟩⟩, ⟨⟨true,4606163760⟩,⟨true,4597310968⟩⟩,
        ⟨⟨false,468649360⟩,⟨false,469785654⟩⟩, ⟨⟨true,48921057⟩,⟨true,48777710⟩⟩,
        ⟨⟨false,5162710⟩,⟨false,5180933⟩⟩, ⟨⟨true,555747⟩,⟨true,553083⟩⟩,
        ⟨⟨false,59696⟩,⟨false,60468⟩⟩, ⟨⟨true,6845⟩,⟨true,6283⟩⟩,
        ⟨⟨false,513⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6217586540445⟩,⟨false,6219131567974⟩⟩,
        ⟨⟨true,497086892854⟩,⟨true,496626278173⟩⟩,
        ⟨⟨false,47002386637⟩,⟨false,47069038007⟩⟩, ⟨⟨true,4630670740⟩,⟨true,4621792192⟩⟩,
        ⟨⟨false,471240730⟩,⟨false,472381142⟩⟩, ⟨⟨true,49199376⟩,⟨true,49055442⟩⟩,
        ⟨⟨false,5192779⟩,⟨false,5211087⟩⟩, ⟨⟨true,559041⟩,⟨true,556362⟩⟩,
        ⟨⟨false,60058⟩,⟨false,60834⟩⟩, ⟨⟨true,6880⟩,⟨true,6321⟩⟩,
        ⟨⟨false,521⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6253152735576⟩,⟨false,6254704514505⟩⟩, [
        ⟨⟨false,6229638633308⟩,⟨false,6231206110726⟩⟩,
        ⟨⟨true,492955680228⟩,⟨true,492492915445⟩⟩,
        ⟨⟨false,46861564289⟩,⟨false,46928290604⟩⟩, ⟨⟨true,4601246443⟩,⟨true,4592379132⟩⟩,
        ⟨⟨false,468907357⟩,⟨false,470044687⟩⟩, ⟨⟨true,48907452⟩,⟨true,48763990⟩⟩,
        ⟨⟨false,5163411⟩,⟨false,5181686⟩⟩, ⟨⟨true,555732⟩,⟨true,553020⟩⟩,
        ⟨⟨false,59680⟩,⟨false,60500⟩⟩, ⟨⟨true,6861⟩,⟨true,6251⟩⟩,
        ⟨⟨false,497⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6253152735576⟩,⟨false,6254704514505⟩⟩,
        ⟨⟨true,495260137617⟩,⟨true,494797501139⟩⟩,
        ⟨⟨false,47096890304⟩,⟨false,47163735965⟩⟩, ⟨⟨true,4625746589⟩,⟨true,4616853517⟩⟩,
        ⟨⟨false,471499091⟩,⟨false,472640538⟩⟩, ⟨⟨true,49185748⟩,⟨true,49041704⟩⟩,
        ⟨⟨false,5193480⟩,⟨false,5211842⟩⟩, ⟨⟨true,559026⟩,⟨true,556299⟩⟩,
        ⟨⟨false,60042⟩,⟨false,60866⟩⟩, ⟨⟨true,6896⟩,⟨true,6289⟩⟩,
        ⟨⟨false,505⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6276839885521⟩,⟨false,6278397177931⟩⟩, [
        ⟨⟨false,6253272972900⟩,⟨false,6254846032220⟩⟩,
        ⟨⟨true,491381170133⟩,⟨true,490916959214⟩⟩,
        ⟨⟨false,46966909090⟩,⟨false,47033810996⟩⟩, ⟨⟨true,4594167613⟩,⟨true,4585283440⟩⟩,
        ⟨⟨false,469385060⟩,⟨false,470523891⟩⟩, ⟨⟨true,48875099⟩,⟨true,48731469⟩⟩,
        ⟨⟨false,5165590⟩,⟨false,5183925⟩⟩, ⟨⟨true,555605⟩,⟨true,552845⟩⟩,
        ⟨⟨false,59666⟩,⟨false,60534⟩⟩, ⟨⟨true,6877⟩,⟨true,6219⟩⟩,
        ⟨⟨false,481⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6276839885521⟩,⟨false,6278397177931⟩⟩,
        ⟨⟨true,493682078930⟩,⟨true,493217998127⟩⟩,
        ⟨⟨false,47202474585⟩,⟨false,47269495880⟩⟩, ⟨⟨true,4618651529⟩,⟨true,4609741584⟩⟩,
        ⟨⟨false,471977897⟩,⟨false,473120847⟩⟩, ⟨⟨true,49153321⟩,⟨true,49009106⟩⟩,
        ⟨⟨false,5195663⟩,⟨false,5214085⟩⟩, ⟨⟨true,558899⟩,⟨true,556124⟩⟩,
        ⟨⟨false,60028⟩,⟨false,60900⟩⟩, ⟨⟨true,6912⟩,⟨true,6257⟩⟩,
        ⟨⟨false,489⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6292485056855⟩,⟨false,6294046667473⟩⟩, [
        ⟨⟨false,6268865494484⟩,⟨false,6270442923466⟩⟩,
        ⟨⟨true,490103494613⟩,⟨true,489638235078⟩⟩,
        ⟨⟨false,47071902825⟩,⟨false,47138954919⟩⟩, ⟨⟨true,4585514711⟩,⟨true,4576613001⟩⟩,
        ⟨⟨false,470100223⟩,⟨false,471240941⟩⟩, ⟨⟨true,48815843⟩,⟨true,48671977⟩⟩,
        ⟨⟨false,5170494⟩,⟨false,5188896⟩⟩, ⟨⟨true,555217⟩,⟨true,552408⟩⟩,
        ⟨⟨false,59677⟩,⟨false,60593⟩⟩, ⟨⟨true,6893⟩,⟨true,6187⟩⟩,
        ⟨⟨false,465⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6292485056855⟩,⟨false,6294046667473⟩⟩,
        ⟨⟨true,492400064309⟩,⟨true,491934936564⟩⟩,
        ⟨⟨false,47307826951⟩,⟨false,47374998515⟩⟩, ⟨⟨true,4609968899⟩,⟨true,4601041396⟩⟩,
        ⟨⟨false,472695532⟩,⟨false,473840367⟩⟩, ⟨⟨true,49093858⟩,⟨true,48949410⟩⟩,
        ⟨⟨false,5200581⟩,⟨false,5219073⟩⟩, ⟨⟨true,558510⟩,⟨true,555686⟩⟩,
        ⟨⟨false,60039⟩,⟨false,60959⟩⟩, ⟨⟨true,6928⟩,⟨true,6225⟩⟩,
        ⟨⟨false,473⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6302733076491⟩,⟨false,6304297962031⟩⟩, [
        ⟨⟨false,6279064944027⟩,⟨false,6280645684035⟩⟩,
        ⟨⟨true,489110824137⟩,⟨true,488644790578⟩⟩,
        ⟨⟨false,47168712733⟩,⟨false,47235888689⟩⟩, ⟨⟨true,4576053894⟩,⟨true,4567135245⟩⟩,
        ⟨⟨false,471026695⟩,⟨false,472169545⟩⟩, ⟨⟨true,48724950⟩,⟨true,48580788⟩⟩,
        ⟨⟨false,5179410⟩,⟨false,5197888⟩⟩, ⟨⟨true,554362⟩,⟨true,551500⟩⟩,
        ⟨⟨false,59740⟩,⟨false,60704⟩⟩, ⟨⟨true,6909⟩,⟨true,6155⟩⟩,
        ⟨⟨false,449⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6302733076491⟩,⟨false,6304297962031⟩⟩,
        ⟨⟨true,491402647181⟩,⟨true,490936746639⟩⟩,
        ⟨⟨false,47405101683⟩,⟨false,47472397238⟩⟩, ⟨⟨true,4600462470⟩,⟨true,4591517991⟩⟩,
        ⟨⟨false,473626489⟩,⟨false,474773462⟩⟩, ⟨⟨true,49002524⟩,⟨true,48857777⟩⟩,
        ⟨⟨false,5209539⟩,⟨false,5228110⟩⟩, ⟨⟨true,557650⟩,⟨true,554772⟩⟩,
        ⟨⟨false,60102⟩,⟨false,61070⟩⟩, ⟨⟨true,6944⟩,⟨true,6193⟩⟩,
        ⟨⟨false,457⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6309390277714⟩,⟨false,6310957582712⟩⟩, [
        ⟨⟨false,6285679845646⟩,⟨false,6287263028793⟩⟩,
        ⟨⟨true,488364846384⟩,⟨true,487898244008⟩⟩,
        ⟨⟨false,47252967764⟩,⟨false,47320243109⟩⟩, ⟨⟨true,4566523021⟩,⟨true,4557588858⟩⟩,
        ⟨⟨false,472106480⟩,⟨false,473251597⟩⟩, ⟨⟨true,48602442⟩,⟨true,48457935⟩⟩,
        ⟨⟨false,5193309⟩,⟨false,5211879⟩⟩, ⟨⟨true,552802⟩,⟨true,549885⟩⟩,
        ⟨⟨false,59896⟩,⟨false,60908⟩⟩, ⟨⟨true,6912⟩,⟨true,6110⟩⟩,
        ⟨⟨false,433⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6309390277714⟩,⟨false,6310957582712⟩⟩,
        ⟨⟨true,490651884402⟩,⟨true,490185415731⟩⟩,
        ⟨⟨false,47489898833⟩,⟨false,47557293954⟩⟩, ⟨⟨true,4590870082⟩,⟨true,4581910041⟩⟩,
        ⟨⟨false,474713269⟩,⟨false,475862514⟩⟩, ⟨⟨true,48879225⟩,⟨true,48734125⟩⟩,
        ⟨⟨false,5223530⟩,⟨false,5242190⟩⟩, ⟨⟨true,556077⟩,⟨true,553147⟩⟩,
        ⟨⟨false,60260⟩,⟨false,61277⟩⟩, ⟨⟨true,6947⟩,⟨true,6148⟩⟩,
        ⟨⟨false,441⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5445280118982⟩,⟨false,5451844311661⟩⟩, [
        ⟨⟨false,5411592186579⟩,⟨false,5418161452528⟩⟩,
        ⟨⟨true,603238371908⟩,⟨true,602046866775⟩⟩,
        ⟨⟨false,67068661435⟩,⟨false,67253424864⟩⟩, ⟨⟨true,7507969292⟩,⟨true,7481475127⟩⟩,
        ⟨⟨false,835653828⟩,⟨false,839279404⟩⟩, ⟨⟨true,93941884⟩,⟨true,93460826⟩⟩,
        ⟨⟨false,10466181⟩,⟨false,10528655⟩⟩, ⟨⟨true,1181526⟩,⟨true,1173516⟩⟩,
        ⟨⟨false,131727⟩,⟨false,132771⟩⟩, ⟨⟨true,14955⟩,⟨true,14789⟩⟩,
        ⟨⟨false,1640⟩,⟨false,1706⟩⟩, ⟨⟨true,215⟩,⟨true,161⟩⟩], [
        ⟨⟨false,5445280118982⟩,⟨false,5451844311661⟩⟩,
        ⟨⟨true,606998656721⟩,⟨true,605804768418⟩⟩,
        ⟨⟨false,67488408876⟩,⟨false,67673772329⟩⟩, ⟨⟨true,7555019831⟩,⟨true,7528420720⟩⟩,
        ⟨⟨false,840911064⟩,⟨false,844552688⟩⟩, ⟨⟨true,94533648⟩,⟨true,94050301⟩⟩,
        ⟨⟨false,10532356⟩,⟨false,10595149⟩⟩, ⟨⟨true,1189006⟩,⟨true,1180952⟩⟩,
        ⟨⟨false,132565⟩,⟨false,133614⟩⟩, ⟨⟨true,15049⟩,⟨true,14884⟩⟩,
        ⟨⟨false,1652⟩,⟨false,1717⟩⟩, ⟨⟨true,216⟩,⟨true,162⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8880728234971⟩,⟨false,8890923839974⟩⟩, [
        ⟨⟨false,8830878284020⟩,⟨false,8841085520032⟩⟩,
        ⟨⟨true,935368202605⟩,⟨true,933547503950⟩⟩,
        ⟨⟨false,99265339434⟩,⟨false,99538509229⟩⟩, ⟨⟨true,10651877296⟩,⟨true,10614082104⟩⟩,
        ⟨⟨false,1140975624⟩,⟨false,1145970087⟩⟩, ⟨⟨true,123911556⟩,⟨true,123270285⟩⟩,
        ⟨⟨false,13381455⟩,⟨false,13462264⟩⟩, ⟨⟨true,1469180⟩,⟨true,1459076⟩⟩,
        ⟨⟨false,159728⟩,⟨false,161035⟩⟩, ⟨⟨true,17757⟩,⟨true,17516⟩⟩,
        ⟨⟨false,1886⟩,⟨false,2004⟩⟩, ⟨⟨true,267⟩,⟨true,162⟩⟩], [
        ⟨⟨false,8880728234971⟩,⟨false,8890923839974⟩⟩,
        ⟨⟨true,940701713458⟩,⟨true,938877916979⟩⟩,
        ⟨⟨false,99838354031⟩,⟨false,100112327445⟩⟩,
        ⟨⟨true,10713925047⟩,⟨true,10675991740⟩⟩, ⟨⟨false,1147696319⟩,⟨false,1152711388⟩⟩,
        ⟨⟨true,124647261⟩,⟨true,124003118⟩⟩, ⟨⟨false,13461693⟩,⟨false,13542896⟩⟩,
        ⟨⟨true,1478047⟩,⟨true,1467896⟩⟩, ⟨⟨false,160703⟩,⟨false,162016⟩⟩,
        ⟨⟨true,17866⟩,⟨true,17628⟩⟩, ⟨⟨false,1898⟩,⟨false,2016⟩⟩, ⟨⟨true,268⟩,⟨true,163⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11029226900402⟩,⟨false,11041374788497⟩⟩, [
        ⟨⟨false,10972035187776⟩,⟨false,10984199852853⟩⟩,
        ⟨⟨true,1112478256097⟩,⟨true,1110331662800⟩⟩,
        ⟨⟨false,113897970562⟩,⟨false,114211982870⟩⟩,
        ⟨⟨true,11870578879⟩,⟨true,11828221394⟩⟩, ⟨⟨false,1241961725⟩,⟨false,1247435191⟩⟩,
        ⟨⟨true,132379330⟩,⟨true,131689634⟩⟩, ⟨⟨false,14084989⟩,⟨false,14170601⟩⟩,
        ⟨⟨true,1528581⟩,⟨true,1517983⟩⟩, ⟨⟨false,164651⟩,⟨false,166048⟩⟩,
        ⟨⟨true,18203⟩,⟨true,17909⟩⟩, ⟨⟨false,1895⟩,⟨false,2065⟩⟩, ⟨⟨true,299⟩,⟨true,146⟩⟩], [
        ⟨⟨false,11029226900402⟩,⟨false,11041374788497⟩⟩,
        ⟨⟨true,1118421113589⟩,⟨true,1116271261162⟩⟩,
        ⟨⟨false,114521654556⟩,⟨false,114836533750⟩⟩,
        ⟨⟨true,11936860558⟩,⟨true,11894355446⟩⟩, ⟨⟨false,1249035429⟩,⟨false,1254530657⟩⟩,
        ⟨⟨true,133144725⟩,⟨true,132452031⟩⟩, ⟨⟨false,14167711⟩,⟨false,14253728⟩⟩,
        ⟨⟨true,1537658⟩,⟨true,1527010⟩⟩, ⟨⟨false,165646⟩,⟨false,167046⟩⟩,
        ⟨⟨true,18314⟩,⟨true,18021⟩⟩, ⟨⟨false,1907⟩,⟨false,2077⟩⟩, ⟨⟨true,300⟩,⟨true,147⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12361138213124⟩,⟨false,12374298855900⟩⟩, [
        ⟨⟨false,12300844402603⟩,⟨false,12314025131421⟩⟩,
        ⟨⟨true,1203129629727⟩,⟨true,1200816979118⟩⟩,
        ⟨⟨false,120082469390⟩,⟨false,120414614164⟩⟩,
        ⟨⟨true,12296534967⟩,⟨true,12252457115⟩⟩, ⟨⟨false,1271165951⟩,⟨false,1276791467⟩⟩,
        ⟨⟨true,134409544⟩,⟨true,133706940⟩⟩, ⟨⟨false,14224782⟩,⟨false,14311492⟩⟩,
        ⟨⟨true,1538406⟩,⟨true,1527684⟩⟩, ⟨⟨false,165307⟩,⟨false,166758⟩⟩,
        ⟨⟨true,18276⟩,⟨true,17932⟩⟩, ⟨⟨false,1879⟩,⟨false,2097⟩⟩, ⟨⟨true,331⟩,⟨true,130⟩⟩], [
        ⟨⟨false,12361138213124⟩,⟨false,12374298855900⟩⟩,
        ⟨⟨true,1209285294129⟩,⟨true,1206969372108⟩⟩,
        ⟨⟨false,120720802179⟩,⟨false,121053831535⟩⟩,
        ⟨⟨true,12363830954⟩,⟨true,12319603056⟩⟩, ⟨⟨false,1278309787⟩,⟨false,1283957316⟩⟩,
        ⟨⟨true,135179839⟩,⟨true,134474212⟩⟩, ⟨⟨false,14307845⟩,⟨false,14394962⟩⟩,
        ⟨⟨true,1547506⟩,⟨true,1536736⟩⟩, ⟨⟨false,166303⟩,⟨false,167759⟩⟩,
        ⟨⟨true,18387⟩,⟨true,18045⟩⟩, ⟨⟨false,1891⟩,⟨false,2109⟩⟩, ⟨⟨true,332⟩,⟨true,131⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13179610635646⟩,⟨false,13193272309074⟩⟩, [
        ⟨⟨false,13118134556086⟩,⟨false,13131818144542⟩⟩,
        ⟨⟨true,1246971869773⟩,⟨true,1244575849630⟩⟩,
        ⟨⟨false,122439621249⟩,⟨false,122779391539⟩⟩,
        ⟨⟨true,12424842838⟩,⟨true,12380176781⟩⟩, ⟨⟨false,1278125468⟩,⟨false,1283792890⟩⟩,
        ⟨⟨true,134793689⟩,⟨true,134088207⟩⟩, ⟨⟨false,14245763⟩,⟨false,14332693⟩⟩,
        ⟨⟨true,1539603⟩,⟨true,1528822⟩⟩, ⟨⟨false,165346⟩,⟨false,166848⟩⟩,
        ⟨⟨true,18308⟩,⟨true,17916⟩⟩, ⟨⟨false,1863⟩,⟨false,2129⟩⟩, ⟨⟨true,363⟩,⟨true,114⟩⟩], [
        ⟨⟨false,13179610635646⟩,⟨false,13193272309074⟩⟩,
        ⟨⟨true,1253191583344⟩,⟨true,1250792302683⟩⟩,
        ⟨⟨false,123081444724⟩,⟨false,123422103943⟩⟩,
        ⟨⟨true,12492330581⟩,⟨true,12447513960⟩⟩, ⟨⟨false,1285279839⟩,⟨false,1290969311⟩⟩,
        ⟨⟨true,135564569⟩,⟨true,134856060⟩⟩, ⟨⟨false,14328858⟩,⟨false,14416193⟩⟩,
        ⟨⟨true,1548706⟩,⟨true,1537876⟩⟩, ⟨⟨false,166343⟩,⟨false,167849⟩⟩,
        ⟨⟨true,18419⟩,⟨true,18029⟩⟩, ⟨⟨false,1875⟩,⟨false,2141⟩⟩, ⟨⟨true,364⟩,⟨true,115⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13678175095979⟩,⟨false,13692068104439⟩⟩, [
        ⟨⟨false,13616316293734⟩,⟨false,13630232082525⟩⟩,
        ⟨⟨true,1266394752120⟩,⟨true,1263957220366⟩⟩,
        ⟨⟨false,123202413972⟩,⟨false,123545147278⟩⟩,
        ⟨⟨true,12455367783⟩,⟨true,12410528866⟩⟩, ⟨⟨false,1279345639⟩,⟨false,1285022334⟩⟩,
        ⟨⟨true,134843698⟩,⟨true,134137713⟩⟩, ⟨⟨false,14247771⟩,⟨false,14334767⟩⟩,
        ⟨⟨true,1539712⟩,⟨true,1528881⟩⟩, ⟨⟨false,165330⟩,⟨false,166880⟩⟩,
        ⟨⟨true,18340⟩,⟨true,17900⟩⟩, ⟨⟨false,1847⟩,⟨false,2161⟩⟩, ⟨⟨true,395⟩,⟨true,98⟩⟩], [
        ⟨⟨false,13678175095979⟩,⟨false,13692068104439⟩⟩,
        ⟨⟨true,1272629687895⟩,⟨true,1270188902083⟩⟩,
        ⟨⟨false,123844849648⟩,⟨false,124188472786⟩⟩,
        ⟨⟨true,12522880460⟩,⟨true,12477890889⟩⟩, ⟨⟨false,1286501023⟩,⟨false,1292199780⟩⟩,
        ⟨⟨true,135614620⟩,⟨true,134905607⟩⟩, ⟨⟨false,14330867⟩,⟨false,14418269⟩⟩,
        ⟨⟨true,1548815⟩,⟨true,1537935⟩⟩, ⟨⟨false,166327⟩,⟨false,167881⟩⟩,
        ⟨⟨true,18451⟩,⟨true,18013⟩⟩, ⟨⟨false,1859⟩,⟨false,2173⟩⟩, ⟨⟨true,396⟩,⟨true,99⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13979217105736⟩,⟨false,13993205220474⟩⟩, [
        ⟨⟨false,13917267189691⟩,⟨false,13931278410536⟩⟩,
        ⟨⟨true,1273693640273⟩,⟨true,1271235356785⟩⟩,
        ⟨⟨false,123383786043⟩,⟨false,123727517939⟩⟩,
        ⟨⟨true,12460047604⟩,⟨true,12415170214⟩⟩, ⟨⟨false,1279467146⟩,⟨false,1285145236⟩⟩,
        ⟨⟨true,134847007⟩,⟨true,134140937⟩⟩, ⟨⟨false,14247835⟩,⟨false,14334880⟩⟩,
        ⟨⟨true,1539744⟩,⟨true,1528865⟩⟩, ⟨⟨false,165314⟩,⟨false,166912⟩⟩,
        ⟨⟨true,18372⟩,⟨true,17884⟩⟩, ⟨⟨false,1831⟩,⟨false,2193⟩⟩, ⟨⟨true,427⟩,⟨true,82⟩⟩], [
        ⟨⟨false,13979217105736⟩,⟨false,13993205220474⟩⟩,
        ⟨⟨true,1279930905961⟩,⟨true,1277469369966⟩⟩,
        ⟨⟨false,124026282765⟩,⟨false,124370904630⟩⟩,
        ⟨⟨true,12527561919⟩,⟨true,12482533866⟩⟩, ⟨⟨false,1286622575⟩,⟨false,1292322727⟩⟩,
        ⟨⟨true,135617931⟩,⟨true,134908831⟩⟩, ⟨⟨false,14330931⟩,⟨false,14418382⟩⟩,
        ⟨⟨true,1548847⟩,⟨true,1537919⟩⟩, ⟨⟨false,166311⟩,⟨false,167913⟩⟩,
        ⟨⟨true,18483⟩,⟨true,17997⟩⟩, ⟨⟨false,1843⟩,⟨false,2205⟩⟩, ⟨⟨true,428⟩,⟨true,83⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14159403258548⟩,⟨false,14173421629667⟩⟩, [
        ⟨⟨false,14097443703224⟩,⟨false,14111485247365⟩⟩,
        ⟨⟨true,1275394414136⟩,⟨true,1272925514823⟩⟩,
        ⟨⟨false,123402883618⟩,⟨false,123746842140⟩⟩,
        ⟨⟨true,12460289263⟩,⟨true,12415407643⟩⟩, ⟨⟨false,1279470247⟩,⟨false,1285148447⟩⟩,
        ⟨⟨true,134847077⟩,⟨true,134140958⟩⟩, ⟨⟨false,14247819⟩,⟨false,14334912⟩⟩,
        ⟨⟨true,1539776⟩,⟨true,1528849⟩⟩, ⟨⟨false,165298⟩,⟨false,166944⟩⟩,
        ⟨⟨true,18404⟩,⟨true,17868⟩⟩, ⟨⟨false,1815⟩,⟨false,2225⟩⟩, ⟨⟨true,459⟩,⟨true,66⟩⟩], [
        ⟨⟨false,14159403258548⟩,⟨false,14173421629667⟩⟩,
        ⟨⟨true,1281631799602⟩,⟨true,1279159647778⟩⟩,
        ⟨⟨false,124045381912⟩,⟨false,124390230416⟩⟩,
        ⟨⟨true,12527803598⟩,⟨true,12482771318⟩⟩, ⟨⟨false,1286625676⟩,⟨false,1292325938⟩⟩,
        ⟨⟨true,135618001⟩,⟨true,134908852⟩⟩, ⟨⟨false,14330915⟩,⟨false,14418414⟩⟩,
        ⟨⟨true,1548879⟩,⟨true,1537903⟩⟩, ⟨⟨false,166295⟩,⟨false,167945⟩⟩,
        ⟨⟨true,18515⟩,⟨true,17981⟩⟩, ⟨⟨false,1827⟩,⟨false,2237⟩⟩, ⟨⟨true,460⟩,⟨true,67⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14266302382827⟩,⟨false,14280337704943⟩⟩, [
        ⟨⟨false,14204340233115⟩,⟨false,14218398755095⟩⟩,
        ⟨⟨true,1274811799599⟩,⟨true,1272336805170⟩⟩,
        ⟨⟨false,123408008098⟩,⟨false,123752041297⟩⟩,
        ⟨⟨true,12460238577⟩,⟨true,12415355872⟩⟩, ⟨⟨false,1279470767⟩,⟨false,1285149026⟩⟩,
        ⟨⟨true,134847092⟩,⟨true,134140923⟩⟩, ⟨⟨false,14247803⟩,⟨false,14334944⟩⟩,
        ⟨⟨true,1539793⟩,⟨true,1528818⟩⟩, ⟨⟨false,165282⟩,⟨false,166976⟩⟩,
        ⟨⟨true,18421⟩,⟨true,17837⟩⟩, ⟨⟨false,1799⟩,⟨false,2257⟩⟩, ⟨⟨true,476⟩,⟨true,35⟩⟩], [
        ⟨⟨false,14266302382827⟩,⟨false,14280337704943⟩⟩,
        ⟨⟨true,1281049159332⟩,⟨true,1278570912630⟩⟩,
        ⟨⟨false,124050506665⟩,⟨false,124395429847⟩⟩,
        ⟨⟨true,12527752910⟩,⟨true,12482719545⟩⟩, ⟨⟨false,1286626196⟩,⟨false,1292326517⟩⟩,
        ⟨⟨true,135618016⟩,⟨true,134908817⟩⟩, ⟨⟨false,14330899⟩,⟨false,14418446⟩⟩,
        ⟨⟨true,1548896⟩,⟨true,1537872⟩⟩, ⟨⟨false,166279⟩,⟨false,167977⟩⟩,
        ⟨⟨true,18532⟩,⟨true,17950⟩⟩, ⟨⟨false,1811⟩,⟨false,2269⟩⟩, ⟨⟨true,477⟩,⟨true,36⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14329163051434⟩,⟨false,14343218297304⟩⟩, [
        ⟨⟨false,14267187144132⟩,⟨false,14281265659799⟩⟩,
        ⟨⟨true,1273528529894⟩,⟨true,1271049506958⟩⟩,
        ⟨⟨false,123435373068⟩,⟨false,123779559839⟩⟩,
        ⟨⟨true,12459631583⟩,⟨true,12414743819⟩⟩, ⟨⟨false,1279484687⟩,⟨false,1285163137⟩⟩,
        ⟨⟨true,134846786⟩,⟨true,134140567⟩⟩, ⟨⟨false,14247790⟩,⟨false,14334979⟩⟩,
        ⟨⟨true,1539809⟩,⟨true,1528786⟩⟩, ⟨⟨false,165266⟩,⟨false,167008⟩⟩,
        ⟨⟨true,18437⟩,⟨true,17805⟩⟩, ⟨⟨false,1783⟩,⟨false,2289⟩⟩, ⟨⟨true,492⟩,⟨true,3⟩⟩], [
        ⟨⟨false,14329163051434⟩,⟨false,14343218297304⟩⟩,
        ⟨⟨true,1279765584416⟩,⟨true,1277283310025⟩⟩,
        ⟨⟨false,124077878646⟩,⟨false,124422955398⟩⟩,
        ⟨⟨true,12527145752⟩,⟨true,12482107324⟩⟩, ⟨⟨false,1286640121⟩,⟨false,1292340631⟩⟩,
        ⟨⟨true,135617710⟩,⟨true,134908461⟩⟩, ⟨⟨false,14330886⟩,⟨false,14418481⟩⟩,
        ⟨⟨true,1548912⟩,⟨true,1537840⟩⟩, ⟨⟨false,166263⟩,⟨false,168009⟩⟩,
        ⟨⟨true,18548⟩,⟨true,17918⟩⟩, ⟨⟨false,1795⟩,⟨false,2301⟩⟩, ⟨⟨true,493⟩,⟨true,4⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14365804394956⟩,⟨false,14379877224374⟩⟩, [
        ⟨⟨false,14303805025178⟩,⟨false,14317901195356⟩⟩,
        ⟨⟨true,1272229726596⟩,⟨true,1269747923832⟩⟩,
        ⟨⟨false,123482121611⟩,⟨false,123826487610⟩⟩,
        ⟨⟨true,12457924459⟩,⟨true,12413027426⟩⟩, ⟨⟨false,1279547876⟩,⟨false,1285226811⟩⟩,
        ⟨⟨true,134844439⟩,⟨true,134138149⟩⟩, ⟨⟨false,14247857⟩,⟨false,14335094⟩⟩,
        ⟨⟨true,1539825⟩,⟨true,1528754⟩⟩, ⟨⟨false,165250⟩,⟨false,167040⟩⟩,
        ⟨⟨true,18453⟩,⟨true,17773⟩⟩, ⟨⟨false,1767⟩,⟨false,2321⟩⟩, ⟨⟨true,508⟩,⟨false,29⟩⟩], [
        ⟨⟨false,14365804394956⟩,⟨false,14379877224374⟩⟩,
        ⟨⟨true,1278465924406⟩,⟨true,1275980871265⟩⟩,
        ⟨⟨false,124124658914⟩,⟨false,124469914898⟩⟩,
        ⟨⟨true,12525437437⟩,⟨true,12480389741⟩⟩, ⟨⟨false,1286703355⟩,⟨false,1292404351⟩⟩,
        ⟨⟨true,135615362⟩,⟨true,134906042⟩⟩, ⟨⟨false,14330953⟩,⟨false,14418596⟩⟩,
        ⟨⟨true,1548928⟩,⟨true,1537808⟩⟩, ⟨⟨false,166247⟩,⟨false,168041⟩⟩,
        ⟨⟨true,18564⟩,⟨true,17886⟩⟩, ⟨⟨false,1779⟩,⟨false,2333⟩⟩, ⟨⟨true,509⟩,⟨false,28⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14386975880219⟩,⟨false,14401062415372⟩⟩, [
        ⟨⟨false,14324949156428⟩,⟨false,14339059087310⟩⟩,
        ⟨⟨true,1271159833779⟩,⟨true,1268676069890⟩⟩,
        ⟨⟨false,123536652816⟩,⟨false,123881189959⟩⟩,
        ⟨⟨true,12455124667⟩,⟨true,12410215345⟩⟩, ⟨⟨false,1279692647⟩,⟨false,1285372430⟩⟩,
        ⟨⟨true,134836924⟩,⟨true,134130532⟩⟩, ⟨⟨false,14248227⟩,⟨false,14335516⟩⟩,
        ⟨⟨true,1539829⟩,⟨true,1528709⟩⟩, ⟨⟨false,165234⟩,⟨false,167072⟩⟩,
        ⟨⟨true,18469⟩,⟨true,17741⟩⟩, ⟨⟨false,1751⟩,⟨false,2353⟩⟩, ⟨⟨true,524⟩,⟨false,61⟩⟩], [
        ⟨⟨false,14386975880219⟩,⟨false,14401062415372⟩⟩,
        ⟨⟨true,1277394627206⟩,⟨true,1274907613881⟩⟩,
        ⟨⟨false,124179262745⟩,⟨false,124524689914⟩⟩,
        ⟨⟨true,12522633861⟩,⟨true,12477573871⟩⟩, ⟨⟨false,1286848322⟩,⟨false,1292550170⟩⟩,
        ⟨⟨true,135607834⟩,⟨true,134898416⟩⟩, ⟨⟨false,14331324⟩,⟨false,14419018⟩⟩,
        ⟨⟨true,1548932⟩,⟨true,1537763⟩⟩, ⟨⟨false,166231⟩,⟨false,168073⟩⟩,
        ⟨⟨true,18580⟩,⟨true,17854⟩⟩, ⟨⟨false,1763⟩,⟨false,2365⟩⟩, ⟨⟨true,525⟩,⟨false,60⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14399101914895⟩,⟨false,14413198386219⟩⟩, [
        ⟨⟨false,14337048791547⟩,⟨false,14351168694528⟩⟩,
        ⟨⟨true,1270363556720⟩,⟨true,1267878379791⟩⟩,
        ⟨⟨false,123589283302⟩,⟨false,123933969070⟩⟩,
        ⟨⟨true,12451630751⟩,⟨true,12406707886⟩⟩, ⟨⟨false,1279925595⟩,⟨false,1285606547⟩⟩,
        ⟨⟨true,134821347⟩,⟨true,134114818⟩⟩, ⟨⟨false,14249252⟩,⟨false,14336598⟩⟩,
        ⟨⟨true,1539782⟩,⟨true,1528614⟩⟩, ⟨⟨false,165218⟩,⟨false,167104⟩⟩,
        ⟨⟨true,18485⟩,⟨true,17709⟩⟩, ⟨⟨false,1735⟩,⟨false,2385⟩⟩, ⟨⟨true,540⟩,⟨false,93⟩⟩], [
        ⟨⟨false,14399101914895⟩,⟨false,14413198386219⟩⟩,
        ⟨⟨true,1276596597547⟩,⟨true,1274108171788⟩⟩,
        ⟨⟨false,124232010085⟩,⟨false,124577585967⟩⟩,
        ⟨⟨true,12519132118⟩,⟨true,12474058572⟩⟩, ⟨⟨false,1287081795⟩,⟨false,1292784817⟩⟩,
        ⟨⟨true,135592220⟩,⟨true,134882664⟩⟩, ⟨⟨false,14332351⟩,⟨false,14420101⟩⟩,
        ⟨⟨true,1548885⟩,⟨true,1537668⟩⟩, ⟨⟨false,166215⟩,⟨false,168105⟩⟩,
        ⟨⟨true,18596⟩,⟨true,17822⟩⟩, ⟨⟨false,1747⟩,⟨false,2397⟩⟩, ⟨⟨true,541⟩,⟨false,92⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14405986437430⟩,⟨false,14420089765790⟩⟩, [
        ⟨⟨false,14343910605393⟩,⟨false,14358037385371⟩⟩,
        ⟨⟨true,1269807072354⟩,⟨true,1267320882249⟩⟩,
        ⟨⟨false,123634544166⟩,⟨false,123979351586⟩⟩,
        ⟨⟨true,12447938842⟩,⟨true,12403002667⟩⟩, ⟨⟨false,1280227613⟩,⟨false,1285909950⟩⟩,
        ⟨⟨true,134796590⟩,⟨true,134089881⟩⟩, ⟨⟨false,14251267⟩,⟨false,14338674⟩⟩,
        ⟨⟨true,1539637⟩,⟨true,1528421⟩⟩, ⟨⟨false,165207⟩,⟨false,167141⟩⟩,
        ⟨⟨true,18501⟩,⟨true,17677⟩⟩, ⟨⟨false,1719⟩,⟨false,2417⟩⟩, ⟨⟨true,556⟩,⟨false,125⟩⟩], [
        ⟨⟨false,14405986437430⟩,⟨false,14420089765790⟩⟩,
        ⟨⟨true,1276038260775⟩,⟨true,1273548821875⟩⟩,
        ⟨⟨false,124277422490⟩,⟨false,124623120166⟩⟩,
        ⟨⟨true,12515427777⟩,⟨true,12470340898⟩⟩, ⟨⟨false,1287384836⟩,⟨false,1293089244⟩⟩,
        ⟨⟨true,135567377⟩,⟨true,134857643⟩⟩, ⟨⟨false,14334373⟩,⟨false,14422182⟩⟩,
        ⟨⟨true,1548740⟩,⟨true,1537474⟩⟩, ⟨⟨false,166204⟩,⟨false,168142⟩⟩,
        ⟨⟨true,18612⟩,⟨true,17790⟩⟩, ⟨⟨false,1731⟩,⟨false,2429⟩⟩, ⟨⟨true,557⟩,⟨false,124⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14409860943853⟩,⟨false,14423968833156⟩⟩, [
        ⟨⟨false,14347767060377⟩,⟨false,14361898410176⟩⟩,
        ⟨⟨true,1269435056428⟩,⟨true,1266948153625⟩⟩,
        ⟨⟨false,123670505441⟩,⟨false,124015408684⟩⟩,
        ⟨⟨true,12444455462⟩,⟨true,12399507159⟩⟩, ⟨⟨false,1280565724⟩,⟨false,1286249538⟩⟩,
        ⟨⟨true,134763722⟩,⟨true,134056800⟩⟩, ⟨⟨false,14254449⟩,⟨false,14341923⟩⟩,
        ⟨⟨true,1539348⟩,⟨true,1528083⟩⟩, ⟨⟨false,165214⟩,⟨false,167196⟩⟩,
        ⟨⟨true,18517⟩,⟨true,17645⟩⟩, ⟨⟨false,1703⟩,⟨false,2449⟩⟩, ⟨⟨true,572⟩,⟨false,157⟩⟩], [
        ⟨⟨false,14409860943853⟩,⟨false,14423968833156⟩⟩,
        ⟨⟨true,1275664496232⟩,⟨true,1273174344175⟩⟩,
        ⟨⟨false,124313553501⟩,⟨false,124659347181⟩⟩,
        ⟨⟨true,12511927887⟩,⟨true,12466828849⟩⟩, ⟨⟨false,1287724557⟩,⟨false,1293430446⟩⟩,
        ⟨⟨true,135534353⟩,⟨true,134824406⟩⟩, ⟨⟨false,14337571⟩,⟨false,14425446⟩⟩,
        ⟨⟨true,1548451⟩,⟨true,1537132⟩⟩, ⟨⟨false,166211⟩,⟨false,168197⟩⟩,
        ⟨⟨true,18628⟩,⟨true,17758⟩⟩, ⟨⟨false,1715⟩,⟨false,2461⟩⟩, ⟨⟨true,573⟩,⟨false,156⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14412022400264⟩,⟨false,14426133235407⟩⟩, [
        ⟨⟨false,14349914983554⟩,⟨false,14364049281312⟩⟩,
        ⟨⟨true,1269194681506⟩,⟨true,1266707288199⟩⟩,
        ⟨⟨false,123697447769⟩,⟨false,124042424352⟩⟩,
        ⟨⟨true,12441430968⟩,⟨true,12396472240⟩⟩, ⟨⟨false,1280905763⟩,⟨false,1286591030⟩⟩,
        ⟨⟨true,134725451⟩,⟨true,134018294⟩⟩, ⟨⟨false,14258744⟩,⟨false,14346291⟩⟩,
        ⟨⟨true,1538884⟩,⟨true,1527567⟩⟩, ⟨⟨false,165245⟩,⟨false,167275⟩⟩,
        ⟨⟨true,18533⟩,⟨true,17613⟩⟩, ⟨⟨false,1687⟩,⟨false,2481⟩⟩, ⟨⟨true,588⟩,⟨false,189⟩⟩], [
        ⟨⟨false,14412022400264⟩,⟨false,14426133235407⟩⟩,
        ⟨⟨true,1275422602052⟩,⟨true,1272931958686⟩⟩,
        ⟨⟨false,124340666648⟩,⟨false,124686533881⟩⟩,
        ⟨⟨true,12508884157⟩,⟨true,12463774657⟩⟩, ⟨⟨false,1288066765⟩,⟨false,1293774114⟩⟩,
        ⟨⟨true,135495835⟩,⟨true,134785656⟩⟩, ⟨⟨false,14341895⟩,⟨false,14429840⟩⟩,
        ⟨⟨true,1547983⟩,⟨true,1536614⟩⟩, ⟨⟨false,166242⟩,⟨false,168276⟩⟩,
        ⟨⟨true,18644⟩,⟨true,17726⟩⟩, ⟨⟨false,1699⟩,⟨false,2493⟩⟩, ⟨⟨true,589⟩,⟨false,188⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,215975498313⟩,⟨true,206158430208⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,215975498313⟩,⟨true,206158430208⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z45B0
