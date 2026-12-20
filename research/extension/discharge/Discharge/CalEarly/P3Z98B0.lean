import Discharge.CalEarly.P3Z98D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z98B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z98D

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

private def midA : Iv := ⟨⟨false,22733822217124⟩,⟨false,22735861790911⟩⟩
private def halfA : Iv := ⟨⟨false,4016613925048⟩,⟨false,4016677330997⟩⟩
private def midB : Iv := ⟨⟨false,30761245685294⟩,⟨false,30762297175162⟩⟩
private def halfB : Iv := ⟨⟨false,4009758053254⟩,⟨false,4010809543122⟩⟩
private def midDiff : Iv := ⟨⟨true,8027423468172⟩,⟨true,8026435384248⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141971495189⟩,⟨true,4141913191940⟩⟩,
    ⟨⟨false,132070240013⟩,⟨false,132071169705⟩⟩, ⟨⟨false,1181928596⟩,⟨false,1182019532⟩⟩,
    ⟨⟨true,13611150⟩,⟨true,13611015⟩⟩, ⟨⟨true,1049923⟩,⟨true,1049831⟩⟩,
    ⟨⟨false,10875⟩,⟨false,10880⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141915963033⟩,⟨false,4141968759817⟩⟩,
    ⟨⟨false,127214572812⟩,⟨false,127250605080⟩⟩, ⟨⟨false,1370936195⟩,⟨false,1371609939⟩⟩,
    ⟨⟨true,10892910⟩,⟨true,10879972⟩⟩, ⟨⟨true,1152936⟩,⟨true,1151639⟩⟩,
    ⟨⟨false,3766⟩,⟨false,3790⟩⟩, ⟨⟨false,1649⟩,⟨false,1656⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1853466226681⟩,⟨false,1854077704007⟩⟩, [
        ⟨⟨false,1841827492346⟩,⟨false,1842445537843⟩⟩,
        ⟨⟨true,206663243310⟩,⟨true,206489078754⟩⟩,
        ⟨⟨false,23181538035⟩,⟨false,23213099042⟩⟩, ⟨⟨true,2610955055⟩,⟨true,2606030393⟩⟩,
        ⟨⟨false,293361348⟩,⟨false,294073732⟩⟩, ⟨⟨true,33166304⟩,⟨true,33067821⟩⟩,
        ⟨⟨false,3732320⟩,⟨false,3745549⟩⟩, ⟨⟨true,423560⟩,⟨true,421795⟩⟩,
        ⟨⟨false,47717⟩,⟨false,47973⟩⟩, ⟨⟨true,5459⟩,⟨true,5385⟩⟩,
        ⟨⟨false,587⟩,⟨false,642⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1853466226681⟩,⟨false,1854077704007⟩⟩,
        ⟨⟨true,207971614265⟩,⟨true,207797496433⟩⟩,
        ⟨⟨false,23328828040⟩,⟨false,23360463129⟩⟩, ⟨⟨true,2627575253⟩,⟨true,2622633128⟩⟩,
        ⟨⟨false,295235296⟩,⟨false,295950704⟩⟩, ⟨⟨true,33378555⟩,⟨true,33279610⟩⟩,
        ⟨⟨false,3756285⟩,⟨false,3769584⟩⟩, ⟨⟨true,426283⟩,⟨true,424512⟩⟩,
        ⟨⟨false,48024⟩,⟨false,48282⟩⟩, ⟨⟨true,5495⟩,⟨true,5421⟩⟩,
        ⟨⟨false,593⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3200629573048⟩,⟨false,3201634199124⟩⟩, [
        ⟨⟨false,3182572506446⟩,⟨false,3183588379661⟩⟩,
        ⟨⟨true,337618191266⟩,⟨true,337328923416⟩⟩,
        ⟨⟨false,35973261695⟩,⟨false,36023702503⟩⟩, ⟨⟨true,3866435141⟩,⟨true,3858897605⟩⟩,
        ⟨⟨false,416291387⟩,⟨false,417336765⟩⟩, ⟨⟨true,45289795⟩,⟨true,45150861⟩⟩,
        ⟨⟨false,4922034⟩,⟨false,4940049⟩⟩, ⟨⟨true,541468⟩,⟨true,539121⟩⟩,
        ⟨⟨false,59289⟩,⟨false,59648⟩⟩, ⟨⟨true,6639⟩,⟨true,6508⟩⟩,
        ⟨⟨false,676⟩,⟨false,781⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3200629573048⟩,⟨false,3201634199124⟩⟩,
        ⟨⟨true,339555126885⟩,⟨true,339265980240⟩⟩,
        ⟨⟨false,36182233603⟩,⟨false,36232779642⟩⟩, ⟨⟨true,3889125148⟩,⟨true,3881563233⟩⟩,
        ⟨⟨false,418762310⟩,⟨false,419811775⟩⟩, ⟨⟨true,45561074⟩,⟨true,45421528⟩⟩,
        ⟨⟨false,4951817⟩,⟨false,4969918⟩⟩, ⟨⟨true,544769⟩,⟨true,542413⟩⟩,
        ⟨⟨false,59654⟩,⟨false,60014⟩⟩, ⟨⟨true,6679⟩,⟨true,6550⟩⟩,
        ⟨⟨false,682⟩,⟨false,787⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4171666984866⟩,⟨false,4172918066165⟩⟩, [
        ⟨⟨false,4150258541273⟩,⟨false,4151524013247⟩⟩,
        ⟨⟨true,418005785078⟩,⟨true,417640775283⟩⟩,
        ⟨⟨false,42655687868⟩,⟨false,42717128979⟩⟩, ⟨⟨true,4425175257⟩,⟨true,4416318122⟩⟩,
        ⟨⟨false,462904463⟩,⟨false,464094682⟩⟩, ⟨⟨true,49212314⟩,⟨true,49058248⟩⟩,
        ⟨⟨false,5250339⟩,⟨false,5269911⟩⟩, ⟨⟨true,569285⟩,⟨true,566756⟩⟩,
        ⟨⟨false,61598⟩,⟨false,62021⟩⟩, ⟨⟨true,6863⟩,⟨true,6680⟩⟩,
        ⟨⟨false,669⟩,⟨false,822⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4171666984866⟩,⟨false,4172918066165⟩⟩,
        ⟨⟨true,420222220646⟩,⟨true,419857392055⟩⟩,
        ⟨⟨false,42888037536⟩,⟨false,42949596174⟩⟩, ⟨⟨true,4449827465⟩,⟨true,4440943438⟩⟩,
        ⟨⟨false,465540051⟩,⟨false,466734699⟩⟩, ⟨⟨true,49497500⟩,⟨true,49342784⟩⟩,
        ⟨⟨false,5281293⟩,⟨false,5300955⟩⟩, ⟨⟨true,572685⟩,⟨true,570145⟩⟩,
        ⟨⟨false,61972⟩,⟨false,62394⟩⟩, ⟨⟨true,6905⟩,⟨true,6725⟩⟩,
        ⟨⟨false,675⟩,⟨false,828⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4865782560468⟩,⟨false,4867183449169⟩⟩, [
        ⟨⟨false,4842746867261⟩,⟨false,4844164131834⟩⟩,
        ⟨⟨true,465373364817⟩,⟨true,464958595959⟩⟩,
        ⟨⟨false,45901233528⟩,⟨false,45968871965⟩⟩, ⟨⟨true,4649244262⟩,⟨true,4639762993⟩⟩,
        ⟨⟨false,478344025⟩,⟨false,479591445⟩⟩, ⟨⟨true,50287927⟩,⟨true,50128862⟩⟩,
        ⟨⟨false,5324821⟩,⟨false,5344839⟩⟩, ⟨⟨true,574544⟩,⟨true,571936⟩⟩,
        ⟨⟨false,61939⟩,⟨false,62413⟩⟩, ⟨⟨true,6912⟩,⟨true,6681⟩⟩,
        ⟨⟨false,653⟩,⟨false,854⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4865782560468⟩,⟨false,4867183449169⟩⟩,
        ⟨⟨true,467701794463⟩,⟨true,467287243919⟩⟩,
        ⟨⟨false,46141324360⟩,⟨false,46209084828⟩⟩, ⟨⟨true,4674434090⟩,⟨true,4664925108⟩⟩,
        ⟨⟨false,481016965⟩,⟨false,482268907⟩⟩, ⟨⟨true,50575728⟩,⟨true,50416009⟩⟩,
        ⟨⟨false,5355953⟩,⟨false,5376070⟩⟩, ⟨⟨true,577955⟩,⟨true,575337⟩⟩,
        ⟨⟨false,62315⟩,⟨false,62787⟩⟩, ⟨⟨true,6954⟩,⟨true,6726⟩⟩,
        ⟨⟨false,659⟩,⟨false,860⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5357830864411⟩,⟨false,5359319283969⟩⟩, [
        ⟨⟨false,5334083106017⟩,⟨false,5335589063078⟩⟩,
        ⟨⟨true,491740254307⟩,⟨true,491292779521⟩⟩,
        ⟨⟨false,47321484683⟩,⟨false,47392449803⟩⟩, ⟨⟨true,4726574264⟩,⟨true,4716824645⟩⟩,
        ⟨⟨false,482549797⟩,⟨false,483816857⟩⟩, ⟨⟨true,50520132⟩,⟨true,50359671⟩⟩,
        ⟨⟨false,5337541⟩,⟨false,5357683⟩⟩, ⟨⟨true,575279⟩,⟨true,572618⟩⟩,
        ⟨⟨false,61954⟩,⟨false,62476⟩⟩, ⟨⟨true,6944⟩,⟨true,6665⟩⟩,
        ⟨⟨false,637⟩,⟨false,886⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5357830864411⟩,⟨false,5359319283969⟩⟩,
        ⟨⟨true,494107301525⟩,⟨true,493660063552⟩⟩,
        ⟨⟨false,47563684158⟩,⟨false,47634772803⟩⟩, ⟨⟨true,4751880046⟩,⟨true,4742102489⟩⟩,
        ⟨⟨false,485229124⟩,⟨false,486500723⟩⟩, ⟨⟨true,50808287⟩,⟨true,50647172⟩⟩,
        ⟨⟨false,5368691⟩,⟨false,5388935⟩⟩, ⟨⟨true,578692⟩,⟨true,576019⟩⟩,
        ⟨⟨false,62330⟩,⟨false,62850⟩⟩, ⟨⟨true,6986⟩,⟨true,6710⟩⟩,
        ⟨⟨false,643⟩,⟨false,892⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5703741415929⟩,⟨false,5705278264294⟩⟩, [
        ⟨⟨false,5679729598156⟩,⟨false,5681284594026⟩⟩,
        ⟨⟨true,505171150318⟩,⟨true,504702106257⟩⟩,
        ⟨⟨false,47847956412⟩,⟨false,47920574729⟩⟩, ⟨⟨true,4747579891⟩,⟨true,4737731210⟩⟩,
        ⟨⟨false,483388914⟩,⟨false,484661377⟩⟩, ⟨⟨true,50554439⟩,⟨true,50393672⟩⟩,
        ⟨⟨false,5338908⟩,⟨false,5359110⟩⟩, ⟨⟨true,575362⟩,⟨true,572651⟩⟩,
        ⟨⟨false,61938⟩,⟨false,62508⟩⟩, ⟨⟨true,6976⟩,⟨true,6649⟩⟩,
        ⟨⟨false,621⟩,⟨false,918⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5703741415929⟩,⟨false,5705278264294⟩⟩,
        ⟨⟨true,507548676301⟩,⟨true,507079876121⟩⟩,
        ⟨⟨false,48090576757⟩,⟨false,48163319024⟩⟩, ⟨⟨true,4772902782⟩,⟨true,4763026115⟩⟩,
        ⟨⟨false,486068938⟩,⟨false,487345942⟩⟩, ⟨⟨true,50842625⟩,⟨true,50681204⟩⟩,
        ⟨⟨false,5370062⟩,⟨false,5390364⟩⟩, ⟨⟨true,578775⟩,⟨true,576052⟩⟩,
        ⟨⟨false,62314⟩,⟨false,62882⟩⟩, ⟨⟨true,7018⟩,⟨true,6694⟩⟩,
        ⟨⟨false,627⟩,⟨false,924⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5944898487211⟩,⟨false,5946459973137⟩⟩, [
        ⟨⟨false,5920815152629⟩,⟨false,5922395049627⟩⟩,
        ⟨⟨true,510953222188⟩,⟨true,510469864003⟩⟩,
        ⟨⟨false,47990348787⟩,⟨false,48063675229⟩⟩, ⟨⟨true,4751222170⟩,⟨true,4741346062⟩⟩,
        ⟨⟨false,483482910⟩,⟨false,484756373⟩⟩, ⟨⟨true,50556987⟩,⟨true,50396148⟩⟩,
        ⟨⟨false,5338951⟩,⟨false,5359202⟩⟩, ⟨⟨true,575394⟩,⟨true,572635⟩⟩,
        ⟨⟨false,61922⟩,⟨false,62540⟩⟩, ⟨⟨true,7008⟩,⟨true,6633⟩⟩,
        ⟨⟨false,605⟩,⟨false,950⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5944898487211⟩,⟨false,5946459973137⟩⟩,
        ⟨⟨true,513332561939⟩,⟨true,512849449276⟩⟩,
        ⟨⟨false,48233016348⟩,⟨false,48306466826⟩⟩, ⟨⟨true,4776546320⟩,⟨true,4766642220⟩⟩,
        ⟨⟨false,486162968⟩,⟨false,487440976⟩⟩, ⟨⟨true,50845174⟩,⟨true,50683680⟩⟩,
        ⟨⟨false,5370105⟩,⟨false,5390456⟩⟩, ⟨⟨true,578807⟩,⟨true,576036⟩⟩,
        ⟨⟨false,62298⟩,⟨false,62914⟩⟩, ⟨⟨true,7050⟩,⟨true,6678⟩⟩,
        ⟨⟨false,611⟩,⟨false,956⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6111629470710⟩,⟨false,6113201689317⟩⟩, [
        ⟨⟨false,6087537789072⟩,⟨false,6089128481183⟩⟩,
        ⟨⟨true,512460833387⟩,⟨true,511967891353⟩⟩,
        ⟨⟨false,48006881127⟩,⟨false,48080404972⟩⟩, ⟨⟨true,4751427751⟩,⟨true,4741548038⟩⟩,
        ⟨⟨false,483485507⟩,⟨false,484759070⟩⟩, ⟨⟨true,50557050⟩,⟨true,50396163⟩⟩,
        ⟨⟨false,5338935⟩,⟨false,5359234⟩⟩, ⟨⟨true,575426⟩,⟨true,572619⟩⟩,
        ⟨⟨false,61906⟩,⟨false,62572⟩⟩, ⟨⟨true,7040⟩,⟨true,6617⟩⟩,
        ⟨⟨false,589⟩,⟨false,982⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6111629470710⟩,⟨false,6113201689317⟩⟩,
        ⟨⟨true,514840275018⟩,⟨true,514347578530⟩⟩,
        ⟨⟨false,48249550007⟩,⟨false,48323197892⟩⟩, ⟨⟨true,4776751919⟩,⟨true,4766844215⟩⟩,
        ⟨⟨false,486165567⟩,⟨false,487443674⟩⟩, ⟨⟨true,50845237⟩,⟨true,50683695⟩⟩,
        ⟨⟨false,5370089⟩,⟨false,5390488⟩⟩, ⟨⟨true,578839⟩,⟨true,576020⟩⟩,
        ⟨⟨false,62282⟩,⟨false,62946⟩⟩, ⟨⟨true,7082⟩,⟨true,6662⟩⟩,
        ⟨⟨false,595⟩,⟨false,988⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6225944840836⟩,⟨false,6227524375453⟩⟩, [
        ⟨⟨false,6201850023689⟩,⟨false,6203448063143⟩⟩,
        ⟨⟨true,511778987747⟩,⟨true,511279547399⟩⟩,
        ⟨⟨false,48013077204⟩,⟨false,48086687944⟩⟩, ⟨⟨true,4751364198⟩,⟨true,4741483174⟩⟩,
        ⟨⟨false,483486187⟩,⟨false,484759810⟩⟩, ⟨⟨true,50557063⟩,⟨true,50396128⟩⟩,
        ⟨⟨false,5338919⟩,⟨false,5359266⟩⟩, ⟨⟨true,575443⟩,⟨true,572588⟩⟩,
        ⟨⟨false,61890⟩,⟨false,62604⟩⟩, ⟨⟨true,7057⟩,⟨true,6586⟩⟩,
        ⟨⟨false,573⟩,⟨false,1014⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6225944840836⟩,⟨false,6227524375453⟩⟩,
        ⟨⟨true,514158397128⟩,⟨true,513659202618⟩⟩,
        ⟨⟨false,48255746438⟩,⟨false,48329481221⟩⟩, ⟨⟨true,4776688361⟩,⟨true,4766779347⟩⟩,
        ⟨⟨false,486166247⟩,⟨false,487444414⟩⟩, ⟨⟨true,50845250⟩,⟨true,50683660⟩⟩,
        ⟨⟨false,5370073⟩,⟨false,5390520⟩⟩, ⟨⟨true,578856⟩,⟨true,575989⟩⟩,
        ⟨⟨false,62266⟩,⟨false,62978⟩⟩, ⟨⟨true,7099⟩,⟨true,6631⟩⟩,
        ⟨⟨false,579⟩,⟨false,1020⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6303670394428⟩,⟨false,6305258184061⟩⟩, [
        ⟨⟨false,6279557555993⟩,⟨false,6281163936567⟩⟩,
        ⟨⟨true,510144097310⟩,⟨true,509640189280⟩⟩,
        ⟨⟨false,48048939226⟩,⟨false,48122729212⟩⟩, ⟨⟨true,4750547428⟩,⟨true,4740660162⟩⟩,
        ⟨⟨false,483505401⟩,⟨false,484779247⟩⟩, ⟨⟨true,50556621⟩,⟨true,50395635⟩⟩,
        ⟨⟨false,5338909⟩,⟨false,5359304⟩⟩, ⟨⟨true,575459⟩,⟨true,572556⟩⟩,
        ⟨⟨false,61874⟩,⟨false,62636⟩⟩, ⟨⟨true,7073⟩,⟨true,6554⟩⟩,
        ⟨⟨false,557⟩,⟨false,1046⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6303670394428⟩,⟨false,6305258184061⟩⟩,
        ⟨⟨true,512523096127⟩,⟨true,512019435058⟩⟩,
        ⟨⟨false,48291618127⟩,⟨false,48365532155⟩⟩, ⟨⟨true,4775871355⟩,⟨true,4765956100⟩⟩,
        ⟨⟨false,486185466⟩,⟨false,487463858⟩⟩, ⟨⟨true,50844808⟩,⟨true,50683167⟩⟩,
        ⟨⟨false,5370063⟩,⟨false,5390558⟩⟩, ⟨⟨true,578872⟩,⟨true,575957⟩⟩,
        ⟨⟨false,62250⟩,⟨false,63010⟩⟩, ⟨⟨true,7115⟩,⟨true,6599⟩⟩,
        ⟨⟨false,563⟩,⟨false,1052⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6356079057500⟩,⟨false,6357674641756⟩⟩, [
        ⟨⟨false,6331931328131⟩,⟨false,6333545603093⟩⟩,
        ⟨⟨true,508249226090⟩,⟨true,507742211449⟩⟩,
        ⟨⟨false,48118489891⟩,⟨false,48192493776⟩⟩, ⟨⟨true,4747958583⟩,⟨true,4738059638⟩⟩,
        ⟨⟨false,483603043⟩,⟨false,484877517⟩⟩, ⟨⟨true,50552914⟩,⟨true,50391851⟩⟩,
        ⟨⟨false,5339030⟩,⟨false,5359473⟩⟩, ⟨⟨true,575475⟩,⟨true,572524⟩⟩,
        ⟨⟨false,61858⟩,⟨false,62668⟩⟩, ⟨⟨true,7089⟩,⟨true,6522⟩⟩,
        ⟨⟨false,541⟩,⟨false,1078⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6356079057500⟩,⟨false,6357674641756⟩⟩,
        ⟨⟨true,510626926189⟩,⟨true,510120160331⟩⟩,
        ⟨⟨false,48361217794⟩,⟨false,48435345710⟩⟩, ⟨⟨true,4773280638⟩,⟨true,4763353702⟩⟩,
        ⟨⟨false,486283178⟩,⟨false,487562200⟩⟩, ⟨⟨true,50841096⟩,⟨true,50679382⟩⟩,
        ⟨⟨false,5370184⟩,⟨false,5390727⟩⟩, ⟨⟨true,578888⟩,⟨true,575925⟩⟩,
        ⟨⟨false,62234⟩,⟨false,63042⟩⟩, ⟨⟨true,7131⟩,⟨true,6567⟩⟩,
        ⟨⟨false,547⟩,⟨false,1084⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6391123761610⟩,⟨false,6392726059045⟩⟩, [
        ⟨⟨false,6366929360591⟩,⟨false,6368550440761⟩⟩,
        ⟨⟨true,506450804731⟩,⟨true,505941608567⟩⟩,
        ⟨⟨false,48211571910⟩,⟨false,48285786629⟩⟩, ⟨⟨true,4743106179⟩,⟨true,4733191417⟩⟩,
        ⟨⟨false,483857760⟩,⟨false,485133362⟩⟩, ⟨⟨true,50539471⟩,⟨true,50378291⟩⟩,
        ⟨⟨false,5339724⟩,⟨false,5360218⟩⟩, ⟨⟨true,575460⟩,⟨true,572461⟩⟩,
        ⟨⟨false,61842⟩,⟨false,62700⟩⟩, ⟨⟨true,7105⟩,⟨true,6490⟩⟩,
        ⟨⟨false,525⟩,⟨false,1110⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6391123761610⟩,⟨false,6392726059045⟩⟩,
        ⟨⟨true,508826071922⟩,⟨true,508317126673⟩⟩,
        ⟨⟨false,48454427542⟩,⟨false,48528766296⟩⟩, ⟨⟨true,4768421483⟩,⟨true,4758478724⟩⟩,
        ⟨⟨false,486538258⟩,⟨false,487818406⟩⟩, ⟨⟨true,50827634⟩,⟨true,50665802⟩⟩,
        ⟨⟨false,5370879⟩,⟨false,5391473⟩⟩, ⟨⟨true,578873⟩,⟨true,575862⟩⟩,
        ⟨⟨false,62218⟩,⟨false,63074⟩⟩, ⟨⟨true,7147⟩,⟨true,6535⟩⟩,
        ⟨⟨false,531⟩,⟨false,1116⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6414362993645⟩,⟨false,6415970745445⟩⟩, [
        ⟨⟨false,6390116712884⟩,⟨false,6391743322778⟩⟩,
        ⟨⟨true,504905180814⟩,⟨true,504394441276⟩⟩,
        ⟨⟨false,48315043821⟩,⟨false,48389447534⟩⟩, ⟨⟨true,4736149166⟩,⟨true,4726216172⟩⟩,
        ⟨⟨false,484327515⟩,⟨false,485604744⟩⟩, ⟨⟨true,50507639⟩,⟨true,50346280⟩⟩,
        ⟨⟨false,5341868⟩,⟨false,5362423⟩⟩, ⟨⟨true,575337⟩,⟨true,572289⟩⟩,
        ⟨⟨false,61828⟩,⟨false,62734⟩⟩, ⟨⟨true,7121⟩,⟨true,6458⟩⟩,
        ⟨⟨false,509⟩,⟨false,1142⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6414362993645⟩,⟨false,6415970745445⟩⟩,
        ⟨⟨true,507276959925⟩,⟨true,506766473353⟩⟩,
        ⟨⟨false,48558134989⟩,⟨false,48632662776⟩⟩, ⟨⟨true,4761448498⟩,⟨true,4751487492⟩⟩,
        ⟨⟨false,487009100⟩,⟨false,488290877⟩⟩, ⟨⟨true,50795728⟩,⟨true,50633717⟩⟩,
        ⟨⟨false,5373028⟩,⟨false,5393683⟩⟩, ⟨⟨true,578750⟩,⟨true,575688⟩⟩,
        ⟨⟨false,62204⟩,⟨false,63108⟩⟩, ⟨⟨true,7163⟩,⟨true,6503⟩⟩,
        ⟨⟨false,515⟩,⟨false,1148⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6429645732933⟩,⟨false,6431257735812⟩⟩, [
        ⟨⟨false,6405347949972⟩,⟨false,6406978867833⟩⟩,
        ⟨⟨true,503656314242⟩,⟨true,503144466734⟩⟩,
        ⟨⟨false,48417735666⟩,⟨false,48492299636⟩⟩, ⟨⟨true,4727680558⟩,⟨true,4717728762⟩⟩,
        ⟨⟨false,485027895⟩,⟨false,486307151⟩⟩, ⟨⟨true,50449572⟩,⟨true,50287962⟩⟩,
        ⟨⟨false,5346677⟩,⟨false,5367298⟩⟩, ⟨⟨true,574959⟩,⟨true,571860⟩⟩,
        ⟨⟨false,61838⟩,⟨false,62792⟩⟩, ⟨⟨true,7137⟩,⟨true,6426⟩⟩,
        ⟨⟨false,493⟩,⟨false,1174⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6429645732933⟩,⟨false,6431257735812⟩⟩,
        ⟨⟨true,506023846102⟩,⟨true,505512253488⟩⟩,
        ⟨⟨false,48661178095⟩,⟨false,48735866220⟩⟩, ⟨⟨true,4752950752⟩,⟨true,4742970924⟩⟩,
        ⟨⟨false,487711902⟩,⟨false,488995710⟩⟩, ⟨⟨true,50737460⟩,⟨true,50575196⟩⟩,
        ⟨⟨false,5377853⟩,⟨false,5398575⟩⟩, ⟨⟨true,578370⟩,⟨true,575258⟩⟩,
        ⟨⟨false,62214⟩,⟨false,63166⟩⟩, ⟨⟨true,7179⟩,⟨true,6471⟩⟩,
        ⟨⟨false,499⟩,⟨false,1180⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6439612646523⟩,⟨false,6441227858067⟩⟩, [
        ⟨⟨false,6415267556164⟩,⟨false,6416901722902⟩⟩,
        ⟨⟨true,502690219862⟩,⟨true,502177564213⟩⟩,
        ⟨⟨false,48512018241⟩,⟨false,48586713202⟩⟩, ⟨⟨true,4718460420⟩,⟨true,4708490597⟩⟩,
        ⟨⟨false,485931416⟩,⟨false,487212950⟩⟩, ⟨⟨true,50360872⟩,⟨true,50198946⟩⟩,
        ⟨⟨false,5355383⟩,⟨false,5376083⟩⟩, ⟨⟨true,574124⟩,⟨true,570971⟩⟩,
        ⟨⟨false,61899⟩,⟨false,62901⟩⟩, ⟨⟨true,7153⟩,⟨true,6394⟩⟩,
        ⟨⟨false,477⟩,⟨false,1206⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6439612646523⟩,⟨false,6441227858067⟩⟩,
        ⟨⟨true,505053125306⟩,⟨true,504540725986⟩⟩,
        ⟨⟨false,48755914032⟩,⟨false,48830733272⟩⟩, ⟨⟨true,4743686094⟩,⟨true,4733688204⟩⟩,
        ⟨⟨false,488619804⟩,⟨false,489905895⟩⟩, ⟨⟨true,50648328⟩,⟨true,50485747⟩⟩,
        ⟨⟨false,5386603⟩,⟨false,5407401⟩⟩, ⟨⟨true,577529⟩,⟨true,574364⟩⟩,
        ⟨⟨false,62275⟩,⟨false,63275⟩⟩, ⟨⟨true,7195⟩,⟨true,6439⟩⟩,
        ⟨⟨false,483⟩,⟨false,1212⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6446058794001⟩,⟨false,6447676364929⟩⟩, [
        ⟨⟨false,6421672682267⟩,⟨false,6423309235104⟩⟩,
        ⟨⟨true,501967377683⟩,⟨true,501454134951⟩⟩,
        ⟨⟨false,48593719201⟩,⟨false,48668518319⟩⟩, ⟨⟨true,4709211786⟩,⟨true,4699225591⟩⟩,
        ⟨⟨false,486979986⟩,⟨false,488263916⟩⟩, ⟨⟨true,50241823⟩,⟨true,50079529⟩⟩,
        ⟨⟨false,5368901⟩,⟨false,5389694⟩⟩, ⟨⟨true,572606⟩,⟨true,569401⟩⟩,
        ⟨⟨false,62050⟩,⟨false,63103⟩⟩, ⟨⟨true,7157⟩,⟨true,6350⟩⟩,
        ⟨⟨false,461⟩,⟨false,1238⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6446058794001⟩,⟨false,6447676364929⟩⟩,
        ⟨⟨true,504325639341⟩,⟨true,503812653817⟩⟩,
        ⟨⟨false,48838141492⟩,⟨false,48913065058⟩⟩, ⟨⟨true,4734377673⟩,⟨true,4724363365⟩⟩,
        ⟨⟨false,489675173⟩,⟨false,490963668⟩⟩, ⟨⟨true,50528504⟩,⟨true,50365554⟩⟩,
        ⟨⟨false,5400209⟩,⟨false,5421099⟩⟩, ⟨⟨true,576001⟩,⟨true,572781⟩⟩,
        ⟨⟨false,62429⟩,⟨false,63477⟩⟩, ⟨⟨true,7199⟩,⟨true,6395⟩⟩,
        ⟨⟨false,467⟩,⟨false,1244⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5030846147526⟩,⟨false,5036903840553⟩⟩, [
        ⟨⟨false,5001494643164⟩,⟨false,5007557476440⟩⟩,
        ⟨⟨true,541366553663⟩,⟨true,540292707115⟩⟩,
        ⟨⟨false,58444506161⟩,⟨false,58606599363⟩⟩, ⟨⟨true,6353097178⟩,⟨true,6330496579⟩⟩,
        ⟨⟨false,686601441⟩,⟨false,689607149⟩⟩, ⟨⟨true,74952813⟩,⟨true,74565335⟩⟩,
        ⟨⟨false,8108223⟩,⟨false,8157117⟩⟩, ⟨⟨true,888884⟩,⟨true,882785⟩⟩,
        ⟨⟨false,96217⟩,⟨false,97000⟩⟩, ⟨⟨true,10618⟩,⟨true,10480⟩⟩,
        ⟨⟨false,1121⟩,⟨false,1185⟩⟩, ⟨⟨true,152⟩,⟨true,99⟩⟩], [
        ⟨⟨false,5030846147526⟩,⟨false,5036903840553⟩⟩,
        ⟨⟨true,544547796342⟩,⟨true,543471979221⟩⟩,
        ⟨⟨false,58789330502⟩,⟨false,58951915185⟩⟩, ⟨⟨true,6390629540⟩,⟨true,6367945002⟩⟩,
        ⟨⟨false,690673618⟩,⟨false,693691815⟩⟩, ⟨⟨true,75397920⟩,⟨true,75008704⟩⟩,
        ⟨⟨false,8156557⟩,⟨false,8205678⟩⟩, ⟨⟨true,894190⟩,⟨true,888063⟩⟩,
        ⟨⟨false,96793⟩,⟨false,97581⟩⟩, ⟨⟨true,10679⟩,⟨true,10545⟩⟩,
        ⟨⟨false,1129⟩,⟨false,1191⟩⟩, ⟨⟨true,152⟩,⟨true,102⟩⟩, ⟨⟨true,12⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8233420202897⟩,⟨false,8242857595946⟩⟩, [
        ⟨⟨false,8189864148118⟩,⟨false,8199312809669⟩⟩,
        ⟨⟨true,842055860499⟩,⟨true,840409911432⟩⟩,
        ⟨⟨false,86744900679⟩,⟨false,86985226473⟩⟩, ⟨⟨true,9036218427⟩,⟨true,9003896262⟩⟩,
        ⟨⟨false,939586029⟩,⟨false,943735892⟩⟩, ⟨⟨true,99064068⟩,⟨true,98546507⟩⟩,
        ⟨⟨false,10385296⟩,⟨false,10448656⟩⟩, ⟨⟨true,1107048⟩,⟨true,1099343⟩⟩,
        ⟨⟨false,116832⟩,⟨false,117819⟩⟩, ⟨⟨true,12629⟩,⟨true,12423⟩⟩,
        ⟨⟨false,1284⟩,⟨false,1401⟩⟩, ⟨⟨true,196⟩,⟨true,92⟩⟩], [
        ⟨⟨false,8233420202897⟩,⟨false,8242857595946⟩⟩,
        ⟨⟨true,846579536393⟩,⟨true,844931027567⟩⟩,
        ⟨⟨false,87216705046⟩,⟨false,87457690349⟩⟩, ⟨⟨true,9085814442⟩,⟨true,9053381602⟩⟩,
        ⟨⟨false,944801156⟩,⟨false,948967092⟩⟩, ⟨⟨true,99618320⟩,⟨true,99098581⟩⟩,
        ⟨⟨false,10443986⟩,⟨false,10507622⟩⟩, ⟨⟨true,1113352⟩,⟨true,1105610⟩⟩,
        ⟨⟨false,117503⟩,⟨false,118495⟩⟩, ⟨⟨true,12698⟩,⟨true,12497⟩⟩,
        ⟨⟨false,1292⟩,⟨false,1408⟩⟩, ⟨⟨true,196⟩,⟨true,95⟩⟩, ⟨⟨true,28⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10255269990393⟩,⟨false,10266540335892⟩⟩, [
        ⟨⟨false,10205202182835⟩,⟨false,10216488538656⟩⟩,
        ⟨⟨true,1003886505324⟩,⟨true,1001941459333⟩⟩,
        ⟨⟨false,99724260727⟩,⟨false,100001057111⟩⟩,
        ⟨⟨true,10085664434⟩,⟨true,10049383133⟩⟩, ⟨⟨false,1024003695⟩,⟨false,1028557338⟩⟩,
        ⟨⟨true,105936132⟩,⟨true,105378922⟩⟩, ⟨⟨false,10939546⟩,⟨false,11006727⟩⟩,
        ⟨⟨true,1152488⟩,⟨true,1144390⟩⟩, ⟨⟨false,120481⟩,⟨false,121547⟩⟩,
        ⟨⟨true,12958⟩,⟨true,12698⟩⟩, ⟨⟨false,1284⟩,⟨false,1450⟩⟩, ⟨⟨true,228⟩,⟨true,76⟩⟩], [
        ⟨⟨false,10255269990393⟩,⟨false,10266540335892⟩⟩,
        ⟨⟨true,1008934836171⟩,⟨true,1006987100305⟩⟩,
        ⟨⟨false,100238418060⟩,⟨false,100515926574⟩⟩,
        ⟨⟨true,10138696086⟩,⟨true,10102296377⟩⟩, ⟨⟨false,1029496907⟩,⟨false,1034067538⟩⟩,
        ⟨⟨true,106513091⟩,⟨true,105953609⟩⟩, ⟨⟨false,11000078⟩,⟨false,11067548⟩⟩,
        ⟨⟨true,1158941⟩,⟨true,1150809⟩⟩, ⟨⟨false,121165⟩,⟨false,122235⟩⟩,
        ⟨⟨true,13027⟩,⟨true,12773⟩⟩, ⟨⟨false,1292⟩,⟨false,1457⟩⟩, ⟨⟨true,228⟩,⟨true,79⟩⟩,
        ⟨⟨true,44⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11521143034943⟩,⟨false,11533372790770⟩⟩, [
        ⟨⟨false,11468297443391⟩,⟨false,11480546255449⟩⟩,
        ⟨⟨true,1087522651427⟩,⟨true,1085423699455⟩⟩,
        ⟨⟨false,105262433659⟩,⟨false,105555575293⟩⟩,
        ⟨⟨true,10455909928⟩,⟨true,10418122047⟩⟩, ⟨⟨false,1048642013⟩,⟨false,1053324960⟩⟩,
        ⟨⟨true,107598735⟩,⟨true,107030859⟩⟩, ⟨⟨false,11050661⟩,⟨false,11118724⟩⟩,
        ⟨⟨true,1160074⟩,⟨true,1151867⟩⟩, ⟨⟨false,120965⟩,⟨false,122086⟩⟩,
        ⟨⟨true,13017⟩,⟨true,12707⟩⟩, ⟨⟨false,1268⟩,⟨false,1482⟩⟩, ⟨⟨true,260⟩,⟨true,60⟩⟩], [
        ⟨⟨false,11521143034943⟩,⟨false,11533372790770⟩⟩,
        ⟨⟨true,1092755938983⟩,⟨true,1090654289916⟩⟩,
        ⟨⟨false,105788948976⟩,⟨false,106082817581⟩⟩,
        ⟨⟨true,10509772144⟩,⟨true,10471863874⟩⟩, ⟨⟨false,1054190965⟩,⟨false,1058891104⟩⟩,
        ⟨⟨true,108179475⟩,⟨true,107609309⟩⟩, ⟨⟨false,11111447⟩,⟨false,11179798⟩⟩,
        ⟨⟨true,1166545⟩,⟨true,1158308⟩⟩, ⟨⟨false,121649⟩,⟨false,122774⟩⟩,
        ⟨⟨true,13087⟩,⟨true,12782⟩⟩, ⟨⟨false,1276⟩,⟨false,1489⟩⟩, ⟨⟨true,260⟩,⟨true,63⟩⟩,
        ⟨⟨true,60⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12307143813675⟩,⟨false,12319852482521⟩⟩, [
        ⟨⟨false,12253229012628⟩,⟨false,12265958427755⟩⟩,
        ⟨⟨true,1128382608601⟩,⟨true,1126205593653⟩⟩,
        ⟨⟨false,107394206491⟩,⟨false,107694289096⟩⟩,
        ⟨⟨true,10568520627⟩,⟨true,10530212833⟩⟩, ⟨⟨false,1054569314⟩,⟨false,1059288217⟩⟩,
        ⟨⟨true,107916258⟩,⟨true,107345977⟩⟩, ⟨⟨false,11067483⟩,⟨false,11135733⟩⟩,
        ⟨⟨true,1161013⟩,⟨true,1152746⟩⟩, ⟨⟨false,120989⟩,⟨false,122159⟩⟩,
        ⟨⟨true,13049⟩,⟨true,12691⟩⟩, ⟨⟨false,1252⟩,⟨false,1514⟩⟩, ⟨⟨true,292⟩,⟨true,44⟩⟩], [
        ⟨⟨false,12307143813675⟩,⟨false,12319852482521⟩⟩,
        ⟨⟨true,1133672105586⟩,⟨true,1131492404308⟩⟩,
        ⟨⟨false,107923694720⟩,⟨false,108224507961⟩⟩,
        ⟨⟨true,10622541333⟩,⟨true,10584112719⟩⟩, ⟨⟨false,1060126711⟩,⟨false,1064862844⟩⟩,
        ⟨⟨true,108497457⟩,⟨true,107924882⟩⟩, ⟨⟨false,11128296⟩,⟨false,11196832⟩⟩,
        ⟨⟨true,1167485⟩,⟨true,1159189⟩⟩, ⟨⟨false,121673⟩,⟨false,122847⟩⟩,
        ⟨⟨true,13119⟩,⟨true,12766⟩⟩, ⟨⟨false,1260⟩,⟨false,1521⟩⟩, ⟨⟨true,292⟩,⟨true,47⟩⟩,
        ⟨⟨true,76⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12791146038896⟩,⟨false,12804077721524⟩⟩, [
        ⟨⟨false,12736881583019⟩,⟨false,12749834816500⟩⟩,
        ⟨⟨true,1146674542805⟩,⟨true,1144458245355⟩⟩,
        ⟨⟨false,108091086826⟩,⟨false,108393893096⟩⟩,
        ⟨⟨true,10595575663⟩,⟨true,10557113648⟩⟩, ⟨⟨false,1055618462⟩,⟨false,1060345396⟩⟩,
        ⟨⟨true,107957980⟩,⟨true,107387271⟩⟩, ⟨⟨false,11069103⟩,⟨false,11137415⟩⟩,
        ⟨⟨true,1161101⟩,⟨true,1152786⟩⟩, ⟨⟨false,120973⟩,⟨false,122191⟩⟩,
        ⟨⟨true,13081⟩,⟨true,12675⟩⟩, ⟨⟨false,1236⟩,⟨false,1546⟩⟩, ⟨⟨true,324⟩,⟨true,28⟩⟩], [
        ⟨⟨false,12791146038896⟩,⟨false,12804077721524⟩⟩,
        ⟨⟨true,1151977530866⟩,⟨true,1149758553159⟩⟩,
        ⟨⟨false,108621101453⟩,⟨false,108924639131⟩⟩,
        ⟨⟨true,10649617165⟩,⟨true,10611034261⟩⟩, ⟨⟨false,1061176682⟩,⟨false,1065920850⟩⟩,
        ⟨⟨true,108539213⟩,⟨true,107966210⟩⟩, ⟨⟨false,11129916⟩,⟨false,11198518⟩⟩,
        ⟨⟨true,1167574⟩,⟨true,1159229⟩⟩, ⟨⟨false,121657⟩,⟨false,122879⟩⟩,
        ⟨⟨true,13151⟩,⟨true,12750⟩⟩, ⟨⟨false,1244⟩,⟨false,1553⟩⟩, ⟨⟨true,324⟩,⟨true,31⟩⟩,
        ⟨⟨true,92⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13086718043606⟩,⟨false,13099742034613⟩⟩, [
        ⟨⟨false,13032369509700⟩,⟨false,13045415356731⟩⟩,
        ⟨⟨true,1153621600287⟩,⟨true,1151385451171⟩⟩,
        ⟨⟨false,108258447874⟩,⟨false,108562180994⟩⟩,
        ⟨⟨true,10599762929⟩,⟨true,10561266288⟩⟩, ⟨⟨false,1055723881⟩,⟨false,1060452035⟩⟩,
        ⟨⟨true,107960769⟩,⟨true,107389980⟩⟩, ⟨⟨false,11069149⟩,⟨false,11137513⟩⟩,
        ⟨⟨true,1161133⟩,⟨true,1152770⟩⟩, ⟨⟨false,120957⟩,⟨false,122223⟩⟩,
        ⟨⟨true,13113⟩,⟨true,12659⟩⟩, ⟨⟨false,1220⟩,⟨false,1578⟩⟩, ⟨⟨true,356⟩,⟨true,12⟩⟩], [
        ⟨⟨false,13086718043606⟩,⟨false,13099742034613⟩⟩,
        ⟨⟨true,1158926672926⟩,⟨true,1156687845015⟩⟩,
        ⟨⟨false,108788515461⟩,⟨false,109092980113⟩⟩,
        ⟨⟨true,10653805810⟩,⟨true,10615188270⟩⟩, ⟨⟨false,1061282136⟩,⟨false,1066027525⟩⟩,
        ⟨⟨true,108542003⟩,⟨true,107968921⟩⟩, ⟨⟨false,11129962⟩,⟨false,11198616⟩⟩,
        ⟨⟨true,1167606⟩,⟨true,1159213⟩⟩, ⟨⟨false,121641⟩,⟨false,122911⟩⟩,
        ⟨⟨true,13183⟩,⟨true,12734⟩⟩, ⟨⟨false,1228⟩,⟨false,1585⟩⟩, ⟨⟨true,356⟩,⟨true,15⟩⟩,
        ⟨⟨true,108⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13265725364119⟩,⟨false,13278778695400⟩⟩, [
        ⟨⟨false,13211367865284⟩,⟨false,13224443115693⟩⟩,
        ⟨⟨true,1155255141071⟩,⟨true,1153008723510⟩⟩,
        ⟨⟨false,108276207928⟩,⟨false,108580153116⟩⟩,
        ⟨⟨true,10599980671⟩,⟨true,10561480195⟩⟩, ⟨⟨false,1055726587⟩,⟨false,1060454840⟩⟩,
        ⟨⟨true,107960833⟩,⟨true,107389995⟩⟩, ⟨⟨false,11069133⟩,⟨false,11137545⟩⟩,
        ⟨⟨true,1161165⟩,⟨true,1152754⟩⟩, ⟨⟨false,120941⟩,⟨false,122255⟩⟩,
        ⟨⟨true,13145⟩,⟨true,12643⟩⟩, ⟨⟨false,1204⟩,⟨false,1610⟩⟩, ⟨⟨true,388⟩,⟨false,4⟩⟩], [
        ⟨⟨false,13265725364119⟩,⟨false,13278778695400⟩⟩,
        ⟨⟨true,1160560321623⟩,⟨true,1158311225267⟩⟩,
        ⟨⟨false,108806276888⟩,⟨false,109110953617⟩⟩,
        ⟨⟨true,10654023569⟩,⟨true,10615402193⟩⟩, ⟨⟨false,1061284842⟩,⟨false,1066030330⟩⟩,
        ⟨⟨true,108542067⟩,⟨true,107968936⟩⟩, ⟨⟨false,11129946⟩,⟨false,11198648⟩⟩,
        ⟨⟨true,1167638⟩,⟨true,1159197⟩⟩, ⟨⟨false,121625⟩,⟨false,122943⟩⟩,
        ⟨⟨true,13215⟩,⟨true,12718⟩⟩, ⟨⟨false,1212⟩,⟨false,1617⟩⟩, ⟨⟨true,388⟩,⟨false,1⟩⟩,
        ⟨⟨true,124⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13373233084481⟩,⟨false,13386303036678⟩⟩, [
        ⟨⟨false,13318873102817⟩,⟨false,13331964999932⟩⟩,
        ⟨⟨true,1154682030907⟩,⟨true,1152429638453⟩⟩,
        ⟨⟨false,108281111877⟩,⟨false,108585128703⟩⟩,
        ⟨⟨true,10599933460⟩,⟨true,10561431971⟩⟩, ⟨⟨false,1055727058⟩,⟨false,1060455369⟩⟩,
        ⟨⟨true,107960848⟩,⟨true,107389962⟩⟩, ⟨⟨false,11069117⟩,⟨false,11137577⟩⟩,
        ⟨⟨true,1161182⟩,⟨true,1152723⟩⟩, ⟨⟨false,120925⟩,⟨false,122287⟩⟩,
        ⟨⟨true,13162⟩,⟨true,12612⟩⟩, ⟨⟨false,1188⟩,⟨false,1642⟩⟩, ⟨⟨true,405⟩,⟨false,35⟩⟩], [
        ⟨⟨false,13373233084481⟩,⟨false,13386303036678⟩⟩,
        ⟨⟨true,1159987187489⟩,⟨true,1157732116461⟩⟩,
        ⟨⟨false,108811181086⟩,⟨false,109115929456⟩⟩,
        ⟨⟨true,10653976356⟩,⟨true,10615353967⟩⟩, ⟨⟨false,1061285313⟩,⟨false,1066030859⟩⟩,
        ⟨⟨true,108542082⟩,⟨true,107968903⟩⟩, ⟨⟨false,11129930⟩,⟨false,11198680⟩⟩,
        ⟨⟨true,1167655⟩,⟨true,1159166⟩⟩, ⟨⟨false,121609⟩,⟨false,122975⟩⟩,
        ⟨⟨true,13232⟩,⟨true,12687⟩⟩, ⟨⟨false,1196⟩,⟨false,1649⟩⟩, ⟨⟨true,405⟩,⟨false,32⟩⟩,
        ⟨⟨true,140⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13437260166625⟩,⟨false,13450350146888⟩⟩, [
        ⟨⟨false,13382886926311⟩,⟨false,13395998919218⟩⟩,
        ⟨⟨true,1153410524115⟩,⟨true,1151154121793⟩⟩,
        ⟨⟨false,108307483894⟩,⟨false,108611649477⟩⟩,
        ⟨⟨true,10599364600⟩,⟨true,10560858327⟩⟩, ⟨⟨false,1055739744⟩,⟨false,1060468231⟩⟩,
        ⟨⟨true,107960580⟩,⟨true,107389642⟩⟩, ⟨⟨false,11069103⟩,⟨false,11137611⟩⟩,
        ⟨⟨true,1161198⟩,⟨true,1152691⟩⟩, ⟨⟨false,120909⟩,⟨false,122319⟩⟩,
        ⟨⟨true,13178⟩,⟨true,12580⟩⟩, ⟨⟨false,1172⟩,⟨false,1674⟩⟩, ⟨⟨true,421⟩,⟨false,67⟩⟩], [
        ⟨⟨false,13437260166625⟩,⟨false,13450350146888⟩⟩,
        ⟨⟨true,1158715394657⟩,⟨true,1156456314523⟩⟩,
        ⟨⟨false,108837559491⟩,⟨false,109142456614⟩⟩,
        ⟨⟨true,10653407350⟩,⟨true,10614780175⟩⟩, ⟨⟨false,1061298000⟩,⟨false,1066043723⟩⟩,
        ⟨⟨true,108541814⟩,⟨true,107968583⟩⟩, ⟨⟨false,11129916⟩,⟨false,11198714⟩⟩,
        ⟨⟨true,1167671⟩,⟨true,1159134⟩⟩, ⟨⟨false,121593⟩,⟨false,123007⟩⟩,
        ⟨⟨true,13248⟩,⟨true,12655⟩⟩, ⟨⟨false,1180⟩,⟨false,1681⟩⟩, ⟨⟨true,421⟩,⟨false,64⟩⟩,
        ⟨⟨true,156⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13475076409130⟩,⟨false,13488184368724⟩⟩, [
        ⟨⟨false,13420680295244⟩,⟨false,13433810337240⟩⟩,
        ⟨⟨true,1152107692688⟩,⟨true,1149848482304⟩⟩,
        ⟨⟨false,108353058758⟩,⟨false,108657400240⟩⟩,
        ⟨⟨true,10597747197⟩,⟨true,10559232072⟩⟩, ⟨⟨false,1055797922⟩,⟨false,1060526862⟩⟩,
        ⟨⟨true,107958483⟩,⟨true,107387479⟩⟩, ⟨⟨false,11069158⟩,⟨false,11137715⟩⟩,
        ⟨⟨true,1161214⟩,⟨true,1152659⟩⟩, ⟨⟨false,120893⟩,⟨false,122351⟩⟩,
        ⟨⟨true,13194⟩,⟨true,12548⟩⟩, ⟨⟨false,1156⟩,⟨false,1706⟩⟩, ⟨⟨true,437⟩,⟨false,99⟩⟩], [
        ⟨⟨false,13475076409130⟩,⟨false,13488184368724⟩⟩,
        ⟨⟨true,1157411751531⟩,⟨true,1155149864375⟩⟩,
        ⟨⟨false,108883163563⟩,⟨false,109188236594⟩⟩,
        ⟨⟨true,10651788882⟩,⟨true,10613152852⟩⟩, ⟨⟨false,1061356217⟩,⟨false,1066102395⟩⟩,
        ⟨⟨true,108539715⟩,⟨true,107966418⟩⟩, ⟨⟨false,11129971⟩,⟨false,11198818⟩⟩,
        ⟨⟨true,1167687⟩,⟨true,1159102⟩⟩, ⟨⟨false,121577⟩,⟨false,123039⟩⟩,
        ⟨⟨true,13264⟩,⟨true,12623⟩⟩, ⟨⟨false,1164⟩,⟨false,1713⟩⟩, ⟨⟨true,437⟩,⟨false,96⟩⟩,
        ⟨⟨true,172⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13497226914704⟩,⟨false,13510349106094⟩⟩, [
        ⟨⟨false,13442803787342⟩,⟨false,13455948116093⟩⟩,
        ⟨⟨true,1151020126442⟩,⟨true,1148758907270⟩⟩,
        ⟨⟨false,108406911765⟩,⟨false,108711423603⟩⟩,
        ⟨⟨true,10595061020⟩,⟨true,10556534004⟩⟩, ⟨⟨false,1055932855⟩,⟨false,1060662597⟩⟩,
        ⟨⟨true,107951681⟩,⟨true,107380581⟩⟩, ⟨⟨false,11069483⟩,⟨false,11138091⟩⟩,
        ⟨⟨true,1161221⟩,⟨true,1152617⟩⟩, ⟨⟨false,120877⟩,⟨false,122383⟩⟩,
        ⟨⟨true,13210⟩,⟨true,12516⟩⟩, ⟨⟨false,1140⟩,⟨false,1738⟩⟩, ⟨⟨true,453⟩,⟨false,131⟩⟩], [
        ⟨⟨false,13497226914704⟩,⟨false,13510349106094⟩⟩,
        ⟨⟨true,1156322837915⟩,⟨true,1154058942882⟩⟩,
        ⟨⟨false,108937084263⟩,⟨false,109242327684⟩⟩,
        ⟨⟨true,10649099281⟩,⟨true,10610451353⟩⟩, ⟨⟨false,1061491324⟩,⟨false,1066238306⟩⟩,
        ⟨⟨true,108532901⟩,⟨true,107959510⟩⟩, ⟨⟨false,11130298⟩,⟨false,11199194⟩⟩,
        ⟨⟨true,1167694⟩,⟨true,1159060⟩⟩, ⟨⟨false,121561⟩,⟨false,123071⟩⟩,
        ⟨⟨true,13280⟩,⟨true,12591⟩⟩, ⟨⟨false,1148⟩,⟨false,1745⟩⟩, ⟨⟨true,453⟩,⟨false,128⟩⟩,
        ⟨⟨true,188⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13510093980338⟩,⟨false,13523226645557⟩⟩, [
        ⟨⟨false,13455644423250⟩,⟨false,13468799262454⟩⟩,
        ⟨⟨true,1150199342827⟩,⟨true,1147936660084⟩⟩,
        ⟨⟨false,108459604411⟩,⟨false,108764266317⟩⟩,
        ⟨⟨true,10591663420⟩,⟨true,10553123123⟩⟩, ⟨⟨false,1056152873⟩,⟨false,1060883734⟩⟩,
        ⟨⟨true,107937395⟩,⟨true,107366160⟩⟩, ⟨⟨false,11070396⟩,⟨false,11139055⟩⟩,
        ⟨⟨true,1161184⟩,⟨true,1152532⟩⟩, ⟨⟨false,120861⟩,⟨false,122415⟩⟩,
        ⟨⟨true,13226⟩,⟨true,12484⟩⟩, ⟨⟨false,1124⟩,⟨false,1770⟩⟩, ⟨⟨true,469⟩,⟨false,163⟩⟩], [
        ⟨⟨false,13510093980338⟩,⟨false,13523226645557⟩⟩,
        ⟨⟨true,1155500350085⟩,⟨true,1153234992088⟩⟩,
        ⟨⟨false,108989887274⟩,⟨false,109295280846⟩⟩,
        ⟨⟨true,10645694501⟩,⟨true,10607033281⟩⟩, ⟨⟨false,1061711812⟩,⟨false,1066459913⟩⟩,
        ⟨⟨true,108518583⟩,⟨true,107945058⟩⟩, ⟨⟨false,11131212⟩,⟨false,11200160⟩⟩,
        ⟨⟨true,1167657⟩,⟨true,1158975⟩⟩, ⟨⟨false,121545⟩,⟨false,123103⟩⟩,
        ⟨⟨true,13296⟩,⟨true,12559⟩⟩, ⟨⟨false,1132⟩,⟨false,1777⟩⟩, ⟨⟨true,469⟩,⟨false,160⟩⟩,
        ⟨⟨true,204⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13517506502280⟩,⟨false,13530646505440⟩⟩, [
        ⟨⟨false,13463033883533⟩,⟨false,13476196081529⟩⟩,
        ⟨⟨true,1149617366508⟩,⟨true,1147353620197⟩⟩,
        ⟨⟨false,108505572041⟩,⟨false,108810358565⟩⟩,
        ⟨⟨true,10588022115⟩,⟨true,10549468571⟩⟩, ⟨⟨false,1056442150⟩,⟨false,1061174352⟩⟩,
        ⟨⟨true,107914368⟩,⟨true,107342962⟩⟩, ⟨⟨false,11072213⟩,⟨false,11140933⟩⟩,
        ⟨⟨true,1161060⟩,⟨true,1152360⟩⟩, ⟨⟨false,120847⟩,⟨false,122449⟩⟩,
        ⟨⟨true,13242⟩,⟨true,12452⟩⟩, ⟨⟨false,1108⟩,⟨false,1802⟩⟩, ⟨⟨true,485⟩,⟨false,195⟩⟩], [
        ⟨⟨false,13517506502280⟩,⟨false,13530646505440⟩⟩,
        ⟨⟨true,1154916546884⟩,⟨true,1152650125373⟩⟩,
        ⟨⟨false,109036000041⟩,⟨false,109341518365⟩⟩,
        ⟨⟨true,10642041629⟩,⟨true,10603367144⟩⟩, ⟨⟨false,1062002016⟩,⟨false,1066751456⟩⟩,
        ⟨⟨true,108495483⟩,⟨true,107921787⟩⟩, ⟨⟨false,11133035⟩,⟨false,11202042⟩⟩,
        ⟨⟨true,1167533⟩,⟨true,1158803⟩⟩, ⟨⟨false,121531⟩,⟨false,123137⟩⟩,
        ⟨⟨true,13312⟩,⟨true,12527⟩⟩, ⟨⟨false,1116⟩,⟨false,1809⟩⟩, ⟨⟨true,485⟩,⟨false,192⟩⟩,
        ⟨⟨true,220⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13521741401400⟩,⟨false,13534886360717⟩⟩, [
        ⟨⟨false,13467250176715⟩,⟨false,13480417340505⟩⟩,
        ⟨⟨true,1149222429927⟩,⟨true,1146957924877⟩⟩,
        ⟨⟨false,108542642103⟩,⟨false,108847528126⟩⟩,
        ⟨⟨true,10584535445⟩,⟨true,10545969650⟩⟩, ⟨⟨false,1056770766⟩,⟨false,1061504419⟩⟩,
        ⟨⟨true,107883350⟩,⟨true,107311739⟩⟩, ⟨⟨false,11075127⟩,⟨false,11143912⟩⟩,
        ⟨⟨true,1160805⟩,⟨true,1152056⟩⟩, ⟨⟨false,120850⟩,⟨false,122500⟩⟩,
        ⟨⟨true,13258⟩,⟨true,12420⟩⟩, ⟨⟨false,1092⟩,⟨false,1834⟩⟩, ⟨⟨true,501⟩,⟨false,227⟩⟩], [
        ⟨⟨false,13521741401400⟩,⟨false,13534886360717⟩⟩,
        ⟨⟨true,1154519860238⟩,⟨true,1152252679535⟩⟩,
        ⟨⟨false,109073235057⟩,⟨false,109378853056⟩⟩,
        ⟨⟨true,10638539379⟩,⟨true,10599852610⟩⟩, ⟨⟨false,1062332108⟩,⟨false,1067083002⟩⟩,
        ⟨⟨true,108464327⟩,⟨true,107890423⟩⟩, ⟨⟨false,11135962⟩,⟨false,11205034⟩⟩,
        ⟨⟨true,1167277⟩,⟨true,1158497⟩⟩, ⟨⟨false,121534⟩,⟨false,123189⟩⟩,
        ⟨⟨true,13328⟩,⟨true,12495⟩⟩, ⟨⟨false,1100⟩,⟨false,1841⟩⟩, ⟨⟨true,501⟩,⟨false,224⟩⟩,
        ⟨⟨true,236⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13524140846107⟩,⟨false,13537289056990⟩⟩, [
        ⟨⟨false,13469635456684⟩,⟨false,13482805874643⟩⟩,
        ⟨⟨true,1148963258087⟩,⟨true,1146698223138⟩⟩,
        ⟨⟨false,108570846151⟩,⟨false,108875809407⟩⟩,
        ⟨⟨true,10581461435⟩,⟨true,10542884949⟩⟩, ⟨⟨false,1057106318⟩,⟨false,1061841421⟩⟩,
        ⟨⟨true,107846683⟩,⟨true,107274843⟩⟩, ⟨⟨false,11079121⟩,⟨false,11147977⟩⟩,
        ⟨⟨true,1160389⟩,⟨true,1151587⟩⟩, ⟨⟨false,120874⟩,⟨false,122572⟩⟩,
        ⟨⟨true,13274⟩,⟨true,12388⟩⟩, ⟨⟨false,1076⟩,⟨false,1866⟩⟩, ⟨⟨true,517⟩,⟨false,259⟩⟩], [
        ⟨⟨false,13524140846107⟩,⟨false,13537289056990⟩⟩,
        ⟨⟨true,1154259144516⟩,⟨true,1151991433110⟩⟩,
        ⟨⟨false,109101607645⟩,⟨false,109407303082⟩⟩,
        ⟨⟨true,10635446939⟩,⟨true,10596749446⟩⟩, ⟨⟨false,1062669676⟩,⟨false,1067422024⟩⟩,
        ⟨⟨true,108427438⟩,⟨true,107853307⟩⟩, ⟨⟨false,11139981⟩,⟨false,11209124⟩⟩,
        ⟨⟨true,1166856⟩,⟨true,1158028⟩⟩, ⟨⟨false,121558⟩,⟨false,123261⟩⟩,
        ⟨⟨true,13344⟩,⟨true,12463⟩⟩, ⟨⟨false,1084⟩,⟨false,1873⟩⟩, ⟨⟨true,517⟩,⟨false,256⟩⟩,
        ⟨⟨true,252⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,824633720832⟩,⟨false,834450788937⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,824633720832⟩,⟨false,834450788937⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z98B0
