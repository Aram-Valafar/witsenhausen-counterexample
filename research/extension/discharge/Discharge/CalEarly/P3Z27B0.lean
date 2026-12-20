import Discharge.CalEarly.P3Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z27B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z27D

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

private def midA : Iv := ⟨⟨false,22444523682972⟩,⟨false,22446562398397⟩⟩
private def halfA : Iv := ⟨⟨false,4007652374513⟩,⟨false,4007715667879⟩⟩
private def midB : Iv := ⟨⟨false,30612115642951⟩,⟨false,30613166647347⟩⟩
private def halfB : Iv := ⟨⟨false,4158888581069⟩,⟨false,4159939585465⟩⟩
private def midDiff : Iv := ⟨⟨true,8167591959982⟩,⟨true,8166604248947⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134505267828⟩,⟨true,4134452934469⟩⟩,
    ⟨⟨false,131939569848⟩,⟨false,131940495942⟩⟩, ⟨⟨false,1169038159⟩,⟨false,1169129036⟩⟩,
    ⟨⟨true,13626690⟩,⟨true,13626559⟩⟩, ⟨⟨true,1037625⟩,⟨true,1037532⟩⟩,
    ⟨⟨false,10980⟩,⟨false,10984⟩⟩, ⟨⟨false,1339⟩,⟨false,1342⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134450706721⟩,⟨false,4134507531502⟩⟩,
    ⟨⟨false,132322348920⟩,⟨false,132358364054⟩⟩, ⟨⟨false,1465193571⟩,⟨false,1465864558⟩⟩,
    ⟨⟨true,12604149⟩,⟨true,12591453⟩⟩, ⟨⟨true,1324813⟩,⟨true,1323537⟩⟩,
    ⟨⟨false,5795⟩,⟨false,5819⟩⟩, ⟨⟨false,2050⟩,⟨false,2058⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1778344632912⟩,⟨false,1778926988286⟩⟩, [
        ⟨⟨false,1767199754918⟩,⟨false,1767787371224⟩⟩,
        ⟨⟨true,198091554521⟩,⟨true,197934813427⟩⟩,
        ⟨⟨false,22200165722⟩,⟨false,22228170272⟩⟩, ⟨⟨true,2497689288⟩,⟨true,2493347517⟩⟩,
        ⟨⟨false,280411696⟩,⟨false,281037496⟩⟩, ⟨⟨true,31664655⟩,⟨true,31578338⟩⟩,
        ⟨⟨false,3560847⟩,⟨false,3572431⟩⟩, ⟨⟨true,403586⟩,⟨true,402036⟩⟩,
        ⟨⟨false,45436⟩,⟨false,45667⟩⟩, ⟨⟨true,5194⟩,⟨true,5121⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1778344632912⟩,⟨false,1778926988286⟩⟩,
        ⟨⟨true,199343279527⟩,⟨true,199186528210⟩⟩,
        ⟨⟨false,22340939640⟩,⟨false,22369014368⟩⟩, ⟨⟨true,2513558404⟩,⟨true,2509200795⟩⟩,
        ⟨⟨false,282199367⟩,⟨false,282827872⟩⟩, ⟨⟨true,31866914⟩,⟨true,31780184⟩⟩,
        ⟨⟨false,3583664⟩,⟨false,3595308⟩⟩, ⟨⟨true,406177⟩,⟨true,404620⟩⟩,
        ⟨⟨false,45730⟩,⟨false,45960⟩⟩, ⟨⟨true,5228⟩,⟨true,5156⟩⟩,
        ⟨⟨false,562⟩,⟨false,615⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3077870527895⟩,⟨false,3078829139526⟩⟩, [
        ⟨⟨false,3060547164663⟩,⟨false,3061514883483⟩⟩,
        ⟨⟨true,324284655330⟩,⟨true,324024373530⟩⟩,
        ⟨⟨false,34515292717⟩,⟨false,34560067915⟩⟩, ⟨⟨true,3704995758⟩,⟨true,3698345316⟩⟩,
        ⟨⟨false,398528402⟩,⟨false,399447588⟩⟩, ⟨⟨true,43298749⟩,⟨true,43176850⟩⟩,
        ⟨⟨false,4701731⟩,⟨false,4717523⟩⟩, ⟨⟨true,516499⟩,⟨true,514437⟩⟩,
        ⟨⟨false,56511⟩,⟨false,56837⟩⟩, ⟨⟨true,6321⟩,⟨true,6193⟩⟩,
        ⟨⟨false,641⟩,⟨false,745⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3077870527895⟩,⟨false,3078829139526⟩⟩,
        ⟨⟨true,326140890135⟩,⟨true,325880638968⟩⟩,
        ⟨⟨false,34715326574⟩,⟨false,34760201611⟩⟩, ⟨⟨true,3726690270⟩,⟨true,3720017702⟩⟩,
        ⟨⟨false,400888480⟩,⟨false,401811330⟩⟩, ⟨⟨true,43557541⟩,⟨true,43435100⟩⟩,
        ⟨⟨false,4730118⟩,⟨false,4745985⟩⟩, ⟨⟨true,519643⟩,⟨true,517572⟩⟩,
        ⟨⟨false,56860⟩,⟨false,57185⟩⟩, ⟨⟨true,6361⟩,⟨true,6233⟩⟩,
        ⟨⟨false,646⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4019652113928⟩,⟨false,4020847718478⟩⟩, [
        ⟨⟨false,3999085493397⟩,⟨false,4000292839749⟩⟩,
        ⟨⟨true,402164628111⟩,⟨true,401836262074⟩⟩,
        ⟨⟨false,40982996634⟩,⟨false,41037556094⟩⟩, ⟨⟨true,4245115999⟩,⟨true,4237296602⟩⟩,
        ⟨⟨false,443550522⟩,⟨false,444597760⟩⟩, ⟨⟨true,47082252⟩,⟨true,46946987⟩⟩,
        ⟨⟨false,5018179⟩,⟨false,5035347⟩⟩, ⟨⟨true,543274⟩,⟨true,541048⟩⟩,
        ⟨⟨false,58732⟩,⟨false,59118⟩⟩, ⟨⟨true,6536⟩,⟨true,6357⟩⟩,
        ⟨⟨false,632⟩,⟨false,786⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4019652113928⟩,⟨false,4020847718478⟩⟩,
        ⟨⟨true,404291082481⟩,⟨true,403962788781⟩⟩,
        ⟨⟨false,41205607349⟩,⟨false,41260278421⟩⟩, ⟨⟨true,4268703407⟩,⟨true,4260859590⟩⟩,
        ⟨⟨false,446069297⟩,⟨false,447120506⟩⟩, ⟨⟨true,47354432⟩,⟨true,47218590⟩⟩,
        ⟨⟨false,5047692⟩,⟨false,5064939⟩⟩, ⟨⟨true,546511⟩,⟨true,544278⟩⟩,
        ⟨⟨false,59090⟩,⟨false,59474⟩⟩, ⟨⟨true,6576⟩,⟨true,6397⟩⟩,
        ⟨⟨false,637⟩,⟨false,791⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4696532139540⟩,⟨false,4697872460817⟩⟩, [
        ⟨⟨false,4674382400500⟩,⟨false,4675736152820⟩⟩,
        ⟨⟨true,448301741014⟩,⟨true,447928679955⟩⟩,
        ⟨⟨false,44141026863⟩,⟨false,44201108253⟩⟩, ⟨⟨true,4462852828⟩,⟨true,4454478814⟩⟩,
        ⟨⟨false,458541013⟩,⟨false,459639021⟩⟩, ⟨⟨true,48125038⟩,⟨true,47985332⟩⟩,
        ⟨⟨false,5090336⟩,⟨false,5107907⟩⟩, ⟨⟨true,548360⟩,⟨true,546061⟩⟩,
        ⟨⟨false,59059⟩,⟨false,59497⟩⟩, ⟨⟨true,6585⟩,⟨true,6358⟩⟩,
        ⟨⟨false,616⟩,⟨false,818⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4696532139540⟩,⟨false,4697872460817⟩⟩,
        ⟨⟨true,450537041238⟩,⟨true,450164080544⟩⟩,
        ⟨⟨false,44371152393⟩,⟨false,44431349730⟩⟩, ⟨⟨true,4486961523⟩,⟨true,4478562343⟩⟩,
        ⟨⟨false,461095969⟩,⟨false,462198034⟩⟩, ⟨⟨true,48399748⟩,⟨true,48259460⟩⟩,
        ⟨⟨false,5120026⟩,⟨false,5137677⟩⟩, ⟨⟨true,551610⟩,⟨true,549302⟩⟩,
        ⟨⟨false,59417⟩,⟨false,59853⟩⟩, ⟨⟨true,6625⟩,⟨true,6398⟩⟩,
        ⟨⟨false,621⟩,⟨false,823⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5179001177846⟩,⟨false,5180426415026⟩⟩, [
        ⟨⟨false,5156155017500⟩,⟨false,5157594686017⟩⟩,
        ⟨⟨true,474122219429⟩,⟨true,473719795668⟩⟩,
        ⟨⟨false,45530354902⟩,⟨false,45593407496⟩⟩, ⟨⟨true,4538387889⟩,⟨true,4529774491⟩⟩,
        ⟨⟨false,462645634⟩,⟨false,463761152⟩⟩, ⟨⟨true,48351281⟩,⟨true,48210332⟩⟩,
        ⟨⟨false,5102720⟩,⟨false,5120406⟩⟩, ⟨⟨true,549076⟩,⟨true,546724⟩⟩,
        ⟨⟨false,59073⟩,⟨false,59559⟩⟩, ⟨⟨true,6617⟩,⟨true,6342⟩⟩,
        ⟨⟨false,600⟩,⟨false,850⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5179001177846⟩,⟨false,5180426415026⟩⟩,
        ⟨⟨true,476395248258⟩,⟨true,475992939381⟩⟩,
        ⟨⟨false,45762537949⟩,⟨false,45825707939⟩⟩, ⟨⟨true,4562609582⟩,⟨true,4553970814⟩⟩,
        ⟨⟨false,465206805⟩,⟨false,466326403⟩⟩, ⟨⟨true,48626336⟩,⟨true,48484804⟩⟩,
        ⟨⟨false,5132429⟩,⟨false,5150196⟩⟩, ⟨⟨true,552327⟩,⟨true,549965⟩⟩,
        ⟨⟨false,59431⟩,⟨false,59915⟩⟩, ⟨⟨true,6657⟩,⟨true,6382⟩⟩,
        ⟨⟨false,605⟩,⟨false,855⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5520055410595⟩,⟨false,5521527799437⟩⟩, [
        ⟨⟨false,5496949645940⟩,⟨false,5498436996194⟩⟩,
        ⟨⟨true,487345395823⟩,⟨true,486923604961⟩⟩,
        ⟨⟨false,46048086320⟩,⟨false,46112620422⟩⟩, ⟨⟨true,4559009848⟩,⟨true,4550307637⟩⟩,
        ⟨⟨false,463468719⟩,⟨false,464589088⟩⟩, ⟨⟨true,48384871⟩,⟨true,48243641⟩⟩,
        ⟨⟨false,5104057⟩,⟨false,5121804⟩⟩, ⟨⟨true,549156⟩,⟨true,546755⟩⟩,
        ⟨⟨false,59057⟩,⟨false,59591⟩⟩, ⟨⟨true,6649⟩,⟨true,6326⟩⟩,
        ⟨⟨false,584⟩,⟨false,882⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5520055410595⟩,⟨false,5521527799437⟩⟩,
        ⟨⟨true,489628714793⟩,⟨true,489207044413⟩⟩,
        ⟨⟨false,46280682084⟩,⟨false,46345333997⟩⟩, ⟨⟨true,4583248291⟩,⟨true,4574520669⟩⟩,
        ⟨⟨false,466030572⟩,⟨false,467155027⟩⟩, ⟨⟨true,48659954⟩,⟨true,48518140⟩⟩,
        ⟨⟨false,5133768⟩,⟨false,5151595⟩⟩, ⟨⟨true,552407⟩,⟨true,549996⟩⟩,
        ⟨⟨false,59415⟩,⟨false,59947⟩⟩, ⟨⟨true,6689⟩,⟨true,6366⟩⟩,
        ⟨⟨false,589⟩,⟨false,887⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5759152166737⟩,⟨false,5760648596595⟩⟩, [
        ⟨⟨false,5735975745453⟩,⟨false,5737487366996⟩⟩,
        ⟨⟨true,493067797983⟩,⟨true,492633138535⟩⟩,
        ⟨⟨false,46188827115⟩,⟨false,46253999057⟩⟩, ⟨⟨true,4562602284⟩,⟨true,4553875297⟩⟩,
        ⟨⟨false,463561356⟩,⟨false,464682633⟩⟩, ⟨⟨true,48387375⟩,⟨true,48246078⟩⟩,
        ⟨⟨false,5104099⟩,⟨false,5121895⟩⟩, ⟨⟨true,549188⟩,⟨true,546739⟩⟩,
        ⟨⟨false,59041⟩,⟨false,59623⟩⟩, ⟨⟨true,6681⟩,⟨true,6310⟩⟩,
        ⟨⟨false,568⟩,⟨false,914⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5759152166737⟩,⟨false,5760648596595⟩⟩,
        ⟨⟨true,495352906649⟩,⟨true,494918368944⟩⟩,
        ⟨⟨false,46421469386⟩,⟨false,46486759232⟩⟩, ⟨⟨true,4586841966⟩,⟨true,4578089564⟩⟩,
        ⟨⟨false,466123242⟩,⟨false,467248608⟩⟩, ⟨⟨true,48662460⟩,⟨true,48520577⟩⟩,
        ⟨⟨false,5133810⟩,⟨false,5151686⟩⟩, ⟨⟨true,552439⟩,⟨true,549980⟩⟩,
        ⟨⟨false,59399⟩,⟨false,59979⟩⟩, ⟨⟨true,6721⟩,⟨true,6350⟩⟩,
        ⟨⟨false,573⟩,⟨false,919⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5925386286568⟩,⟨false,5926893171330⟩⟩, [
        ⟨⟨false,5902201589070⟩,⟨false,5903723719546⟩⟩,
        ⟨⟨true,494566103565⟩,⟨true,494122804067⟩⟩,
        ⟨⟨false,46205234976⟩,⟨false,46270586738⟩⟩, ⟨⟨true,4562805695⟩,⟨true,4554075402⟩⟩,
        ⟨⟨false,463563923⟩,⟨false,464685297⟩⟩, ⟨⟨true,48387438⟩,⟨true,48246092⟩⟩,
        ⟨⟨false,5104083⟩,⟨false,5121927⟩⟩, ⟨⟨true,549220⟩,⟨true,546723⟩⟩,
        ⟨⟨false,59025⟩,⟨false,59655⟩⟩, ⟨⟨true,6713⟩,⟨true,6294⟩⟩,
        ⟨⟨false,552⟩,⟨false,946⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5925386286568⟩,⟨false,5926893171330⟩⟩,
        ⟨⟨true,496851313121⟩,⟨true,496408135346⟩⟩,
        ⟨⟨false,46437878555⟩,⟨false,46503348223⟩⟩, ⟨⟨true,4587045394⟩,⟨true,4578289686⟩⟩,
        ⟨⟨false,466125809⟩,⟨false,467251272⟩⟩, ⟨⟨true,48662523⟩,⟨true,48520591⟩⟩,
        ⟨⟨false,5133794⟩,⟨false,5151718⟩⟩, ⟨⟨true,552471⟩,⟨true,549964⟩⟩,
        ⟨⟨false,59383⟩,⟨false,60011⟩⟩, ⟨⟨true,6753⟩,⟨true,6334⟩⟩,
        ⟨⟨false,557⟩,⟨false,951⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6040004809769⟩,⟨false,6041518861288⟩⟩, [
        ⟨⟨false,6016816964386⟩,⟨false,6018346289292⟩⟩,
        ⟨⟨true,493880823152⟩,⟨true,493431636675⟩⟩,
        ⟨⟨false,46211463081⟩,⟨false,46276894521⟩⟩, ⟨⟨true,4562741800⟩,⟨true,4554010291⟩⟩,
        ⟨⟨false,463564609⟩,⟨false,464686041⟩⟩, ⟨⟨true,48387451⟩,⟨true,48246057⟩⟩,
        ⟨⟨false,5104067⟩,⟨false,5121959⟩⟩, ⟨⟨true,549237⟩,⟨true,546692⟩⟩,
        ⟨⟨false,59009⟩,⟨false,59687⟩⟩, ⟨⟨true,6730⟩,⟨true,6263⟩⟩,
        ⟨⟨false,536⟩,⟨false,978⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6040004809769⟩,⟨false,6041518861288⟩⟩,
        ⟨⟨true,496166000317⟩,⟨true,495716935840⟩⟩,
        ⟨⟨false,46444107016⟩,⟨false,46509656361⟩⟩, ⟨⟨true,4586981496⟩,⟨true,4578224570⟩⟩,
        ⟨⟨false,466126495⟩,⟨false,467252016⟩⟩, ⟨⟨true,48662536⟩,⟨true,48520556⟩⟩,
        ⟨⟨false,5133778⟩,⟨false,5151750⟩⟩, ⟨⟨true,552488⟩,⟨true,549933⟩⟩,
        ⟨⟨false,59367⟩,⟨false,60043⟩⟩, ⟨⟨true,6770⟩,⟨true,6303⟩⟩,
        ⟨⟨false,541⟩,⟨false,983⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6118379620333⟩,⟨false,6119901863397⟩⟩, [
        ⟨⟨false,6095173615691⟩,⟨false,6096711209935⟩⟩,
        ⟨⟨true,492232378231⟩,⟨true,491779115436⟩⟩,
        ⟨⟨false,46247617559⟩,⟨false,46313211761⟩⟩, ⟨⟨true,4561918541⟩,⟨true,4553181331⟩⟩,
        ⟨⟨false,463583970⟩,⟨false,464705611⟩⟩, ⟨⟨true,48387007⟩,⟨true,48245560⟩⟩,
        ⟨⟨false,5104057⟩,⟨false,5121997⟩⟩, ⟨⟨true,549253⟩,⟨true,546660⟩⟩,
        ⟨⟨false,58993⟩,⟨false,59719⟩⟩, ⟨⟨true,6746⟩,⟨true,6231⟩⟩,
        ⟨⟨false,520⟩,⟨false,1010⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6118379620333⟩,⟨false,6119901863397⟩⟩,
        ⟨⟨true,494517141760⟩,⟨true,494064002015⟩⟩,
        ⟨⟨false,46480271231⟩,⟨false,46545983334⟩⟩, ⟨⟨true,4586158000⟩,⟨true,4577395373⟩⟩,
        ⟨⟨false,466145861⟩,⟨false,467271589⟩⟩, ⟨⟨true,48662091⟩,⟨true,48520059⟩⟩,
        ⟨⟨false,5133768⟩,⟨false,5151788⟩⟩, ⟨⟨true,552504⟩,⟨true,549901⟩⟩,
        ⟨⟨false,59351⟩,⟨false,60075⟩⟩, ⟨⟨true,6786⟩,⟨true,6271⟩⟩,
        ⟨⟨false,525⟩,⟨false,1015⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6171528533030⟩,⟨false,6173058579338⟩⟩, [
        ⟨⟨false,6148287189836⟩,⟨false,6149832677962⟩⟩,
        ⟨⟨true,490311672771⟩,⟨true,489855549793⟩⟩,
        ⟨⟨false,46318081379⟩,⟨false,46383871321⟩⟩, ⟨⟨true,4559297065⟩,⟨true,4550549168⟩⟩,
        ⟨⟨false,463682786⟩,⟨false,464805014⟩⟩, ⟨⟨true,48383256⟩,⟨true,48241738⟩⟩,
        ⟨⟨false,5104178⟩,⟨false,5122167⟩⟩, ⟨⟨true,549269⟩,⟨true,546628⟩⟩,
        ⟨⟨false,58977⟩,⟨false,59751⟩⟩, ⟨⟨true,6762⟩,⟨true,6199⟩⟩,
        ⟨⟨false,504⟩,⟨false,1042⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6171528533030⟩,⟨false,6173058579338⟩⟩,
        ⟨⟨true,492595121590⟩,⟨true,492139123322⟩⟩,
        ⟨⟨false,46550784626⟩,⟨false,46616692460⟩⟩, ⟨⟨true,4583534632⟩,⟨true,4574761315⟩⟩,
        ⟨⟨false,466244750⟩,⟨false,467371066⟩⟩, ⟨⟨true,48658334⟩,⟨true,48516232⟩⟩,
        ⟨⟨false,5133889⟩,⟨false,5151958⟩⟩, ⟨⟨true,552520⟩,⟨true,549869⟩⟩,
        ⟨⟨false,59335⟩,⟨false,60107⟩⟩, ⟨⟨true,6802⟩,⟨true,6239⟩⟩,
        ⟨⟨false,509⟩,⟨false,1047⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6207272968980⟩,⟨false,6208809786353⟩⟩, [
        ⟨⟨false,6183984096240⟩,⟨false,6185536439258⟩⟩,
        ⟨⟨true,488478570748⟩,⟨true,488020417900⟩⟩,
        ⟨⟨false,46412894330⟩,⟨false,46478879053⟩⟩, ⟨⟨true,4554357800⟩,⟨true,4545595349⟩⟩,
        ⟨⟨false,463941886⟩,⟨false,465065150⟩⟩, ⟨⟨true,48369592⟩,⟨true,48227961⟩⟩,
        ⟨⟨false,5104880⟩,⟨false,5122923⟩⟩, ⟨⟨true,549254⟩,⟨true,546565⟩⟩,
        ⟨⟨false,58961⟩,⟨false,59783⟩⟩, ⟨⟨true,6778⟩,⟨true,6167⟩⟩,
        ⟨⟨false,488⟩,⟨false,1074⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6207272968980⟩,⟨false,6208809786353⟩⟩,
        ⟨⟨true,490759543624⟩,⟨true,490301517401⟩⟩,
        ⟨⟨false,46645727470⟩,⟨false,46711830099⟩⟩, ⟨⟨true,4578588502⟩,⟨true,4569800631⟩⟩,
        ⟨⟨false,466504218⟩,⟨false,467631569⟩⟩, ⟨⟨true,48644653⟩,⟨true,48502437⟩⟩,
        ⟨⟨false,5134594⟩,⟨false,5152714⟩⟩, ⟨⟨true,552505⟩,⟨true,549806⟩⟩,
        ⟨⟨false,59319⟩,⟨false,60139⟩⟩, ⟨⟨true,6818⟩,⟨true,6207⟩⟩,
        ⟨⟨false,493⟩,⟨false,1079⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6231113652087⟩,⟨false,6232656008888⟩⟩, [
        ⟨⟨false,6207771648776⟩,⟨false,6209329599904⟩⟩,
        ⟨⟨true,486894180735⟩,⟨true,486434574914⟩⟩,
        ⟨⟨false,46518878260⟩,⟨false,46585039315⟩⟩, ⟨⟨true,4547237496⟩,⟨true,4538458122⟩⟩,
        ⟨⟨false,464422285⟩,⟨false,465547059⟩⟩, ⟨⟨true,48337064⟩,⟨true,48195261⟩⟩,
        ⟨⟨false,5107072⟩,⟨false,5125172⟩⟩, ⟨⟨true,549127⟩,⟨true,546389⟩⟩,
        ⟨⟨false,58947⟩,⟨false,59817⟩⟩, ⟨⟨true,6794⟩,⟨true,6135⟩⟩,
        ⟨⟨false,472⟩,⟨false,1106⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6231113652087⟩,⟨false,6232656008888⟩⟩,
        ⟨⟨true,489171584243⟩,⟨true,488712106864⟩⟩,
        ⟨⟨false,46751952234⟩,⟨false,46818231233⟩⟩, ⟨⟨true,4571451879⟩,⟨true,4562647071⟩⟩,
        ⟨⟨false,466985729⟩,⟨false,468114591⟩⟩, ⟨⟨true,48612050⟩,⟨true,48469663⟩⟩,
        ⟨⟨false,5136790⟩,⟨false,5154967⟩⟩, ⟨⟨true,552378⟩,⟨true,549630⟩⟩,
        ⟨⟨false,59305⟩,⟨false,60173⟩⟩, ⟨⟨true,6834⟩,⟨true,6175⟩⟩,
        ⟨⟨false,477⟩,⟨false,1111⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6246883413545⟩,⟨false,6248430116249⟩⟩, [
        ⟨⟨false,6223488365113⟩,⟨false,6225050713864⟩⟩,
        ⟨⟨true,485606617365⟩,⟨true,485145956659⟩⟩,
        ⟨⟨false,46624660772⟩,⟨false,46690972886⟩⟩, ⟨⟨true,4538521548⟩,⟨true,4529724541⟩⟩,
        ⟨⟨false,465142497⟩,⟨false,466269165⟩⟩, ⟨⟨true,48277404⟩,⟨true,48135364⟩⟩,
        ⟨⟨false,5112007⟩,⟨false,5130174⟩⟩, ⟨⟨true,548738⟩,⟨true,545949⟩⟩,
        ⟨⟨false,58958⟩,⟨false,59876⟩⟩, ⟨⟨true,6810⟩,⟨true,6103⟩⟩,
        ⟨⟨false,456⟩,⟨false,1138⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6246883413545⟩,⟨false,6248430116249⟩⟩,
        ⟨⟨true,487879650175⟩,⟨true,487419119585⟩⟩,
        ⟨⟨false,46858095908⟩,⟨false,46924526046⟩⟩, ⟨⟨true,4562705999⟩,⟨true,4553883538⟩⟩,
        ⟨⟨false,467708429⟩,⟨false,468839184⟩⟩, ⟨⟨true,48552182⟩,⟨true,48409559⟩⟩,
        ⟨⟨false,5141743⟩,⟨false,5159986⟩⟩, ⟨⟨true,551986⟩,⟨true,549189⟩⟩,
        ⟨⟨false,59316⟩,⟨false,60232⟩⟩, ⟨⟨true,6850⟩,⟨true,6143⟩⟩,
        ⟨⟨false,461⟩,⟨false,1143⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6257228347779⟩,⟨false,6258778351846⟩⟩, [
        ⟨⟨false,6233784293357⟩,⟨false,6235349979807⟩⟩,
        ⟨⟨true,484604795881⟩,⟨true,484143355348⟩⟩,
        ⟨⟨false,46722339807⟩,⟨false,46788776702⟩⟩, ⟨⟨true,4528978073⟩,⟨true,4520164010⟩⟩,
        ⟨⟨false,466076842⟩,⟨false,467205653⟩⟩, ⟨⟨true,48185760⟩,⟨true,48043423⟩⟩,
        ⟨⟨false,5120994⟩,⟨false,5139239⟩⟩, ⟨⟨true,547872⟩,⟨true,545032⟩⟩,
        ⟨⟨false,59021⟩,⟨false,59987⟩⟩, ⟨⟨true,6826⟩,⟨true,6071⟩⟩,
        ⟨⟨false,440⟩,⟨false,1170⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6257228347779⟩,⟨false,6258778351846⟩⟩,
        ⟨⟨true,486873040585⟩,⟨true,486411731396⟩⟩,
        ⟨⟨false,46956243716⟩,⟨false,47022798766⟩⟩, ⟨⟨true,4553116536⟩,⟨true,4544276984⟩⟩,
        ⟨⟨false,468647294⟩,⟨false,469780200⟩⟩, ⟨⟨true,48460092⟩,⟨true,48317172⟩⟩,
        ⟨⟨false,5150775⟩,⟨false,5169095⟩⟩, ⟨⟨true,551117⟩,⟨true,548270⟩⟩,
        ⟨⟨false,59379⟩,⟨false,60345⟩⟩, ⟨⟨true,6866⟩,⟨true,6111⟩⟩,
        ⟨⟨false,445⟩,⟨false,1175⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6263958525370⟩,⟨false,6265510972384⟩⟩, [
        ⟨⟨false,6240471729063⟩,⟨false,6242039882318⟩⟩,
        ⟨⟨true,483850826927⟩,⟨true,483388812400⟩⟩,
        ⟨⟨false,46807476083⟩,⟨false,46874013270⟩⟩, ⟨⟨true,4519349925⟩,⟨true,4510520215⟩⟩,
        ⟨⟨false,467167376⟩,⟨false,468298470⟩⟩, ⟨⟨true,48062066⟩,⟨true,47919377⟩⟩,
        ⟨⟨false,5135026⟩,⟨false,5153360⟩⟩, ⟨⟨true,546296⟩,⟨true,543405⟩⟩,
        ⟨⟨false,59179⟩,⟨false,60196⟩⟩, ⟨⟨true,6829⟩,⟨true,6026⟩⟩,
        ⟨⟨false,424⟩,⟨false,1202⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6263958525370⟩,⟨false,6265510972384⟩⟩,
        ⟨⟨true,486114237786⟩,⟨true,485652355293⟩⟩,
        ⟨⟨false,47041927504⟩,⟨false,47108583023⟩⟩, ⟨⟨true,4543426277⟩,⟨true,4534571030⟩⟩,
        ⟨⟨false,469744886⟩,⟨false,470880084⟩⟩, ⟨⟨true,48335594⟩,⟨true,48192323⟩⟩,
        ⟨⟨false,5164900⟩,⟨false,5183306⟩⟩, ⟨⟨true,549532⟩,⟨true,546629⟩⟩,
        ⟨⟨false,59540⟩,⟨false,60554⟩⟩, ⟨⟨true,6869⟩,⟨true,6066⟩⟩,
        ⟨⟨false,429⟩,⟨false,1207⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5592038257923⟩,⟨false,5598788206198⟩⟩, [
        ⟨⟨false,5556758805883⟩,⟨false,5563515053534⟩⟩,
        ⟨⟨true,625530720578⟩,⟨true,624284401729⟩⟩,
        ⟨⟨false,70230721506⟩,⟨false,70426488863⟩⟩, ⟨⟨true,7939728284⟩,⟨true,7911332376⟩⟩,
        ⟨⟨false,892366554⟩,⟨false,896294642⟩⟩, ⟨⟨true,101312755⟩,⟨true,100786079⟩⟩,
        ⟨⟨false,11397578⟩,⟨false,11466684⟩⟩, ⟨⟨true,1299474⟩,⟨true,1290526⟩⟩,
        ⟨⟨false,146290⟩,⟨false,147461⟩⟩, ⟨⟨true,16772⟩,⟨true,16587⟩⟩,
        ⟨⟨false,1861⟩,⟨false,1933⟩⟩, ⟨⟨true,246⟩,⟨true,186⟩⟩], [
        ⟨⟨false,5592038257923⟩,⟨false,5598788206198⟩⟩,
        ⟨⟨true,629507373402⟩,⟨true,628258584497⟩⟩,
        ⟨⟨false,70678997021⟩,⟨false,70875406367⟩⟩, ⟨⟨true,7990472131⟩,⟨true,7961962136⟩⟩,
        ⟨⟨false,898092173⟩,⟨false,902037923⟩⟩, ⟨⟨true,101963615⟩,⟨true,101434392⟩⟩,
        ⟨⟨false,11471080⟩,⟨false,11540536⟩⟩, ⟨⟨true,1307862⟩,⟨true,1298870⟩⟩,
        ⟨⟨false,147240⟩,⟨false,148417⟩⟩, ⟨⟨true,16881⟩,⟨true,16696⟩⟩,
        ⟨⟨false,1873⟩,⟨false,1942⟩⟩, ⟨⟨true,247⟩,⟨true,187⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9109514643406⟩,⟨false,9119988188322⟩⟩, [
        ⟨⟨false,9057358693849⟩,⟨false,9067845943648⟩⟩,
        ⟨⟨true,968927086102⟩,⟨true,967023429256⟩⟩,
        ⟨⟨false,103847949516⟩,⟨false,104137296386⟩⟩,
        ⟨⟨true,11254975418⟩,⟨true,11214478971⟩⟩, ⟨⟨false,1217491497⟩,⟨false,1222901211⟩⟩,
        ⟨⟨true,133544508⟩,⟨true,132842612⟩⟩, ⟨⟨false,14563581⟩,⟨false,14652943⟩⟩,
        ⟨⟨true,1614988⟩,⟨true,1603711⟩⟩, ⟨⟨false,177306⟩,⟨false,178769⟩⟩,
        ⟨⟨true,19903⟩,⟨true,19643⟩⟩, ⟨⟨false,2142⟩,⟨false,2266⟩⟩, ⟨⟨true,302⟩,⟨true,191⟩⟩], [
        ⟨⟨false,9109514643406⟩,⟨false,9119988188322⟩⟩,
        ⟨⟨true,974562723802⟩,⟨true,972655868351⟩⟩,
        ⟨⟨false,104459446601⟩,⟨false,104749652721⟩⟩,
        ⟨⟨true,11321848647⟩,⟨true,11281202123⟩⟩, ⟨⟨false,1224806569⟩,⟨false,1230238962⟩⟩,
        ⟨⟨true,134353255⟩,⟨true,133648166⟩⟩, ⟨⟨false,14652661⟩,⟨false,14742457⟩⟩,
        ⟨⟨true,1624929⟩,⟨true,1613602⟩⟩, ⟨⟨false,178411⟩,⟨false,179880⟩⟩,
        ⟨⟨true,20029⟩,⟨true,19766⟩⟩, ⟨⟨false,2156⟩,⟨false,2276⟩⟩, ⟨⟨true,303⟩,⟨true,192⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11302373313568⟩,⟨false,11314842816604⟩⟩, [
        ⟨⟨false,11242574415577⟩,⟨false,11255063285747⟩⟩,
        ⟨⟨true,1151480625567⟩,⟨true,1149236803399⟩⟩,
        ⟨⟨false,119079695235⟩,⟨false,119412240927⟩⟩,
        ⟨⟨true,12536252103⟩,⟨true,12490874726⟩⟩, ⟨⟨false,1324709378⟩,⟨false,1330637059⟩⟩,
        ⟨⟨true,142625011⟩,⟨true,141870209⟩⟩, ⟨⟨false,15325426⟩,⟨false,15420082⟩⟩,
        ⟨⟨true,1679958⟩,⟨true,1668136⟩⟩, ⟨⟨false,182746⟩,⟨false,184303⟩⟩,
        ⟨⟨true,20397⟩,⟨true,20082⟩⟩, ⟨⟨false,2155⟩,⟨false,2331⟩⟩, ⟨⟨true,334⟩,⟨true,175⟩⟩], [
        ⟨⟨false,11302373313568⟩,⟨false,11314842816604⟩⟩,
        ⟨⟨true,1157756892378⟩,⟨true,1155509713826⟩⟩,
        ⟨⟨false,119744992635⟩,⟨false,120078464913⟩⟩,
        ⟨⟨true,12607665590⟩,⟨true,12562127835⟩⟩, ⟨⟨false,1332406746⟩,⟨false,1338358376⟩⟩,
        ⟨⟨true,143466233⟩,⟨true,142708098⟩⟩, ⟨⟨false,15417249⟩,⟨false,15512353⟩⟩,
        ⟨⟨true,1690134⟩,⟨true,1678259⟩⟩, ⟨⟨false,183873⟩,⟨false,185433⟩⟩,
        ⟨⟨true,20524⟩,⟨true,20207⟩⟩, ⟨⟨false,2169⟩,⟨false,2341⟩⟩, ⟨⟨true,335⟩,⟨true,176⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12657277198933⟩,⟨false,12670778992525⟩⟩, [
        ⟨⟨false,12594259245565⟩,⟨false,12607783999973⟩⟩,
        ⟨⟨true,1244615782756⟩,⟨true,1242198715951⟩⟩,
        ⟨⟨false,125496878687⟩,⟨false,125848591783⟩⟩,
        ⟨⟨true,12982680450⟩,⟨true,12935463992⟩⟩, ⟨⟨false,1355620020⟩,⟨false,1361711958⟩⟩,
        ⟨⟨true,144795569⟩,⟨true,144026680⟩⟩, ⟨⟨false,15476357⟩,⟨false,15572215⟩⟩,
        ⟨⟨true,1690672⟩,⟨true,1678719⟩⟩, ⟨⟨false,183467⟩,⟨false,185081⟩⟩,
        ⟨⟨true,20475⟩,⟨true,20109⟩⟩, ⟨⟨false,2139⟩,⟨false,2363⟩⟩, ⟨⟨true,366⟩,⟨true,159⟩⟩], [
        ⟨⟨false,12657277198933⟩,⟨false,12670778992525⟩⟩,
        ⟨⟨true,1251115078099⟩,⟨true,1248694647191⟩⟩,
        ⟨⟨false,126177681998⟩,⟨false,126530340456⟩⟩,
        ⟨⟨true,13055178327⟩,⟨true,13007798882⟩⟩, ⟨⟨false,1363393108⟩,⟨false,1369509272⟩⟩,
        ⟨⟨true,145642133⟩,⟨true,144869883⟩⟩, ⟨⟨false,15568556⟩,⟨false,15664865⟩⟩,
        ⟨⟨true,1700874⟩,⟨true,1688868⟩⟩, ⟨⟨false,184595⟩,⟨false,186213⟩⟩,
        ⟨⟨true,20603⟩,⟨true,20234⟩⟩, ⟨⟨false,2153⟩,⟨false,2373⟩⟩, ⟨⟨true,367⟩,⟨true,160⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13486984147055⟩,⟨false,13500995090545⟩⟩, [
        ⟨⟨false,13422743415506⟩,⟨false,13436779290455⟩⟩,
        ⟨⟨true,1289506982887⟩,⟨true,1287002930769⟩⟩,
        ⟨⟨false,127934594797⟩,⟨false,128294365860⟩⟩,
        ⟨⟨true,13116720514⟩,⟨true,13068875708⟩⟩, ⟨⟨false,1362962689⟩,⟨false,1369099845⟩⟩,
        ⟨⟨true,145204999⟩,⟨true,144432973⟩⟩, ⟨⟨false,15498940⟩,⟨false,15595038⟩⟩,
        ⟨⟨true,1691974⟩,⟨true,1679959⟩⟩, ⟨⟨false,183515⟩,⟨false,185177⟩⟩,
        ⟨⟨true,20507⟩,⟨true,20093⟩⟩, ⟨⟨false,2123⟩,⟨false,2395⟩⟩, ⟨⟨true,398⟩,⟨true,143⟩⟩], [
        ⟨⟨false,13486984147055⟩,⟨false,13500995090545⟩⟩,
        ⟨⟨true,1296073185335⟩,⟨true,1293565782516⟩⟩,
        ⟨⟨false,128619081273⟩,⟨false,128979802296⟩⟩,
        ⟨⟨true,13189422759⟩,⟨true,13141414405⟩⟩, ⟨⟨false,1370747108⟩,⟨false,1376908547⟩⟩,
        ⟨⟨true,146052200⟩,⟨true,145276811⟩⟩, ⟨⟨false,15591175⟩,⟨false,15687722⟩⟩,
        ⟨⟨true,1702178⟩,⟨true,1690110⟩⟩, ⟨⟨false,184643⟩,⟨false,186309⟩⟩,
        ⟨⟨true,20635⟩,⟨true,20218⟩⟩, ⟨⟨false,2137⟩,⟨false,2405⟩⟩, ⟨⟨true,399⟩,⟨true,144⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13990553576688⟩,⟨false,14004798923161⟩⟩, [
        ⟨⟨false,13925918352276⟩,⟨false,13940189557801⟩⟩,
        ⟨⟨true,1309324924954⟩,⟨true,1306777529684⟩⟩,
        ⟨⟨false,128720766037⟩,⟨false,129083667545⟩⟩,
        ⟨⟨true,13148504641⟩,⟨true,13100475313⟩⟩, ⟨⟨false,1364245880⟩,⟨false,1370393028⟩⟩,
        ⟨⟨true,145258133⟩,⟨true,144485561⟩⟩, ⟨⟨false,15501093⟩,⟨false,15597261⟩⟩,
        ⟨⟨true,1692091⟩,⟨true,1680024⟩⟩, ⟨⟨false,183499⟩,⟨false,185209⟩⟩,
        ⟨⟨true,20539⟩,⟨true,20077⟩⟩, ⟨⟨false,2107⟩,⟨false,2427⟩⟩, ⟨⟨true,430⟩,⟨true,127⟩⟩], [
        ⟨⟨false,13990553576688⟩,⟨false,14004798923161⟩⟩,
        ⟨⟨true,1315906976199⟩,⟨true,1313356237624⟩⟩,
        ⟨⟨false,129405896397⟩,⟨false,129769748822⟩⟩,
        ⟨⟨true,13221233371⟩,⟨true,13173040410⟩⟩, ⟨⟨false,1372031392⟩,⟨false,1378202829⟩⟩,
        ⟨⟨true,146105381⟩,⟨true,145329444⟩⟩, ⟨⟨false,15593331⟩,⟨false,15689946⟩⟩,
        ⟨⟨true,1702295⟩,⟨true,1690175⟩⟩, ⟨⟨false,184627⟩,⟨false,186341⟩⟩,
        ⟨⟨true,20667⟩,⟨true,20202⟩⟩, ⟨⟨false,2121⟩,⟨false,2437⟩⟩, ⟨⟨true,431⟩,⟨true,128⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14293462716836⟩,⟨false,14307804203609⟩⟩, [
        ⟨⟨false,14228733889476⟩,⟨false,14243101583615⟩⟩,
        ⟨⟨true,1316745889574⟩,⟨true,1314176801261⟩⟩,
        ⟨⟨false,128907064388⟩,⟨false,129271020503⟩⟩,
        ⟨⟨true,13153362213⟩,⟨true,13105291870⟩⟩, ⟨⟨false,1364373273⟩,⟨false,1370521916⟩⟩,
        ⟨⟨true,145261640⟩,⟨true,144488976⟩⟩, ⟨⟨false,15501164⟩,⟨false,15597381⟩⟩,
        ⟨⟨true,1692123⟩,⟨true,1680008⟩⟩, ⟨⟨false,183483⟩,⟨false,185241⟩⟩,
        ⟨⟨true,20571⟩,⟨true,20061⟩⟩, ⟨⟨false,2091⟩,⟨false,2459⟩⟩, ⟨⟨true,462⟩,⟨true,111⟩⟩], [
        ⟨⟨false,14293462716836⟩,⟨false,14307804203609⟩⟩,
        ⟨⟨true,1323330358883⟩,⟨true,1320757929039⟩⟩,
        ⟨⟨false,129592258753⟩,⟨false,129957165936⟩⟩,
        ⟨⟨true,13226092677⟩,⟨true,13177858695⟩⟩, ⟨⟨false,1372158832⟩,⟨false,1378331763⟩⟩,
        ⟨⟨true,146108889⟩,⟨true,145332861⟩⟩, ⟨⟨false,15593402⟩,⟨false,15690066⟩⟩,
        ⟨⟨true,1702327⟩,⟨true,1690159⟩⟩, ⟨⟨false,184611⟩,⟨false,186373⟩⟩,
        ⟨⟨true,20699⟩,⟨true,20186⟩⟩, ⟨⟨false,2105⟩,⟨false,2469⟩⟩, ⟨⟨true,463⟩,⟨true,112⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14474048596089⟩,⟨false,14488420668901⟩⟩, [
        ⟨⟨false,14409309891342⟩,⟨false,14423708243303⟩⟩,
        ⟨⟨true,1318469934957⟩,⟨true,1315889737966⟩⟩,
        ⟨⟨false,128926627167⟩,⟨false,129290822121⟩⟩,
        ⟨⟨true,13153612490⟩,⟨true,13105537656⟩⟩, ⟨⟨false,1364376517⟩,⟨false,1370525276⟩⟩,
        ⟨⟨true,145261714⟩,⟨true,144489001⟩⟩, ⟨⟨false,15501148⟩,⟨false,15597413⟩⟩,
        ⟨⟨true,1692155⟩,⟨true,1679992⟩⟩, ⟨⟨false,183467⟩,⟨false,185273⟩⟩,
        ⟨⟨true,20603⟩,⟨true,20045⟩⟩, ⟨⟨false,2075⟩,⟨false,2491⟩⟩, ⟨⟨true,494⟩,⟨true,95⟩⟩], [
        ⟨⟨false,14474048596089⟩,⟨false,14488420668901⟩⟩,
        ⟨⟨true,1325054528279⟩,⟨true,1322470989768⟩⟩,
        ⟨⟨false,129611823180⟩,⟨false,129976969209⟩⟩,
        ⟨⟨true,13226342976⟩,⟨true,13178104505⟩⟩, ⟨⟨false,1372162077⟩,⟨false,1378335123⟩⟩,
        ⟨⟨true,146108963⟩,⟨true,145332886⟩⟩, ⟨⟨false,15593386⟩,⟨false,15690098⟩⟩,
        ⟨⟨true,1702359⟩,⟨true,1690143⟩⟩, ⟨⟨false,184595⟩,⟨false,186405⟩⟩,
        ⟨⟨true,20731⟩,⟨true,20170⟩⟩, ⟨⟨false,2089⟩,⟨false,2501⟩⟩, ⟨⟨true,495⟩,⟨true,96⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14580743455679⟩,⟨false,14595132599682⟩⟩, [
        ⟨⟨false,14516002117743⟩,⟨false,14530417569343⟩⟩,
        ⟨⟨true,1317884255971⟩,⟨true,1315297702457⟩⟩,
        ⟨⟨false,128931825868⟩,⟨false,129296099035⟩⟩,
        ⟨⟨true,13153560609⟩,⟨true,13105484633⟩⟩, ⟨⟨false,1364377054⟩,⟨false,1370525873⟩⟩,
        ⟨⟨true,145261727⟩,⟨true,144488966⟩⟩, ⟨⟨false,15501132⟩,⟨false,15597445⟩⟩,
        ⟨⟨true,1692172⟩,⟨true,1679961⟩⟩, ⟨⟨false,183451⟩,⟨false,185305⟩⟩,
        ⟨⟨true,20620⟩,⟨true,20014⟩⟩, ⟨⟨false,2059⟩,⟨false,2523⟩⟩, ⟨⟨true,511⟩,⟨true,64⟩⟩], [
        ⟨⟨false,14580743455679⟩,⟨false,14595132599682⟩⟩,
        ⟨⟨true,1324468822947⟩,⟨true,1321878928153⟩⟩,
        ⟨⟨false,129617022161⟩,⟨false,129982246408⟩⟩,
        ⟨⟨true,13226291093⟩,⟨true,13178051479⟩⟩, ⟨⟨false,1372162614⟩,⟨false,1378335720⟩⟩,
        ⟨⟨true,146108976⟩,⟨true,145332851⟩⟩, ⟨⟨false,15593370⟩,⟨false,15690130⟩⟩,
        ⟨⟨true,1702376⟩,⟨true,1690112⟩⟩, ⟨⟨false,184579⟩,⟨false,186437⟩⟩,
        ⟨⟨true,20748⟩,⟨true,20139⟩⟩, ⟨⟨false,2073⟩,⟨false,2533⟩⟩, ⟨⟨true,512⟩,⟨true,65⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14643215416187⟩,⟨false,14657624463521⟩⟩, [
        ⟨⟨false,14578460149989⟩,⟨false,14592895578261⟩⟩,
        ⟨⟨true,1316597205562⟩,⟨true,1314006487730⟩⟩,
        ⟨⟨false,128959525176⟩,⟨false,129323958903⟩⟩,
        ⟨⟨true,13152940482⟩,⟨true,13104859176⟩⟩, ⟨⟨false,1364391409⟩,⟨false,1370540428⟩⟩,
        ⟨⟨true,145261407⟩,⟨true,144488595⟩⟩, ⟨⟨false,15501119⟩,⟨false,15597480⟩⟩,
        ⟨⟨true,1692188⟩,⟨true,1679929⟩⟩, ⟨⟨false,183435⟩,⟨false,185337⟩⟩,
        ⟨⟨true,20636⟩,⟨true,19982⟩⟩, ⟨⟨false,2043⟩,⟨false,2555⟩⟩, ⟨⟨true,527⟩,⟨true,32⟩⟩], [
        ⟨⟨false,14643215416187⟩,⟨false,14657624463521⟩⟩,
        ⟨⟨true,1323181460674⟩,⟨true,1320587402417⟩⟩,
        ⟨⟨false,129644728700⟩,⟨false,130010113502⟩⟩,
        ⟨⟨true,13225670793⟩,⟨true,13177425849⟩⟩, ⟨⟨false,1372176975⟩,⟨false,1378350280⟩⟩,
        ⟨⟨true,146108656⟩,⟨true,145332480⟩⟩, ⟨⟨false,15593357⟩,⟨false,15690165⟩⟩,
        ⟨⟨true,1702392⟩,⟨true,1690080⟩⟩, ⟨⟨false,184563⟩,⟨false,186469⟩⟩,
        ⟨⟨true,20764⟩,⟨true,20107⟩⟩, ⟨⟨false,2057⟩,⟨false,2565⟩⟩, ⟨⟨true,528⟩,⟨true,33⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14679468435160⟩,⟨false,14693894948783⟩⟩, [
        ⟨⟨false,14614689508673⟩,⟨false,14629142477280⟩⟩,
        ⟨⟨true,1315299954639⟩,⟨true,1312706390842⟩⟩,
        ⟨⟨false,129006662569⟩,⟨false,129371282039⟩⟩,
        ⟨⟨true,13151202741⟩,⟨true,13103111728⟩⟩, ⟨⟨false,1364456344⟩,⟨false,1370605877⟩⟩,
        ⟨⟨true,145258972⟩,⟨true,144486087⟩⟩, ⟨⟨false,15501187⟩,⟨false,15597599⟩⟩,
        ⟨⟨true,1692204⟩,⟨true,1679897⟩⟩, ⟨⟨false,183419⟩,⟨false,185369⟩⟩,
        ⟨⟨true,20652⟩,⟨true,19950⟩⟩, ⟨⟨false,2027⟩,⟨false,2587⟩⟩, ⟨⟨true,543⟩,⟨true,0⟩⟩], [
        ⟨⟨false,14679468435160⟩,⟨false,14693894948783⟩⟩,
        ⟨⟨true,1321883337580⟩,⟨true,1319286434494⟩⟩,
        ⟨⟨false,129691898700⟩,⟨false,130057469245⟩⟩,
        ⟨⟨true,13223931818⟩,⟨true,13175677165⟩⟩, ⟨⟨false,1372241961⟩,⟨false,1378415776⟩⟩,
        ⟨⟨true,146106216⟩,⟨true,145329970⟩⟩, ⟨⟨false,15593425⟩,⟨false,15690284⟩⟩,
        ⟨⟨true,1702408⟩,⟨true,1690048⟩⟩, ⟨⟨false,184547⟩,⟨false,186501⟩⟩,
        ⟨⟨true,20780⟩,⟨true,20075⟩⟩, ⟨⟨false,2041⟩,⟨false,2597⟩⟩, ⟨⟨true,544⟩,⟨true,1⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14700319134390⟩,⟨false,14714759192222⟩⟩, [
        ⟨⟨false,14635512743772⟩,⟨false,14649979313736⟩⟩,
        ⟨⟨true,1314236122949⟩,⟨true,1311640569965⟩⟩,
        ⟨⟨false,129061408633⟩,⟨false,129426203948⟩⟩,
        ⟨⟨true,13148364753⟩,⟨true,13100260971⟩⟩, ⟨⟨false,1364604509⟩,⟨false,1370754932⟩⟩,
        ⟨⟨true,145251203⟩,⟨true,144478217⟩⟩, ⟨⟨false,15501575⟩,⟨false,15598038⟩⟩,
        ⟨⟨true,1692206⟩,⟨true,1679851⟩⟩, ⟨⟨false,183403⟩,⟨false,185401⟩⟩,
        ⟨⟨true,20668⟩,⟨true,19918⟩⟩, ⟨⟨false,2011⟩,⟨false,2619⟩⟩, ⟨⟨true,559⟩,⟨false,32⟩⟩], [
        ⟨⟨false,14700319134390⟩,⟨false,14714759192222⟩⟩,
        ⟨⟨true,1320818082226⟩,⟨true,1318219190957⟩⟩,
        ⟨⟨false,129746719101⟩,⟨false,130112465530⟩⟩,
        ⟨⟨true,13221089922⟩,⟨true,13172822489⟩⟩, ⟨⟨false,1372390332⟩,⟨false,1378565038⟩⟩,
        ⟨⟨true,146098439⟩,⟨true,145322090⟩⟩, ⟨⟨false,15593814⟩,⟨false,15690726⟩⟩,
        ⟨⟨true,1702410⟩,⟨true,1690002⟩⟩, ⟨⟨false,184531⟩,⟨false,186533⟩⟩,
        ⟨⟨true,20796⟩,⟨true,20043⟩⟩, ⟨⟨false,2025⟩,⟨false,2629⟩⟩, ⟨⟨true,560⟩,⟨false,31⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14712204552664⟩,⟨false,14726654379993⟩⟩, [
        ⟨⟨false,14647371778804⟩,⟨false,14661848155573⟩⟩,
        ⟨⟨true,1313448076827⟩,⟨true,1310851102185⟩⟩,
        ⟨⟨false,129114002599⟩,⟨false,129478949351⟩⟩,
        ⟨⟨true,13144839235⟩,⟨true,13096721497⟩⟩, ⟨⟨false,1364841856⟩,⟨false,1370993495⟩⟩,
        ⟨⟨true,145235176⟩,⟨true,144462046⟩⟩, ⟨⟨false,15502641⟩,⟨false,15599159⟩⟩,
        ⟨⟨true,1692156⟩,⟨true,1679751⟩⟩, ⟨⟨false,183387⟩,⟨false,185433⟩⟩,
        ⟨⟨true,20684⟩,⟨true,19886⟩⟩, ⟨⟨false,1995⟩,⟨false,2651⟩⟩, ⟨⟨true,575⟩,⟨false,64⟩⟩], [
        ⟨⟨false,14712204552664⟩,⟨false,14726654379993⟩⟩,
        ⟨⟨true,1320028267515⟩,⟨true,1317427955248⟩⟩,
        ⟨⟨false,129799432135⟩,⟨false,130165330095⟩⟩,
        ⟨⟨true,13217556357⟩,⟨true,13169274949⟩⟩, ⟨⟨false,1372628225⟩,⟨false,1378804149⟩⟩,
        ⟨⟨true,146082375⟩,⟨true,145305883⟩⟩, ⟨⟨false,15594883⟩,⟨false,15691850⟩⟩,
        ⟨⟨true,1702360⟩,⟨true,1689902⟩⟩, ⟨⟨false,184515⟩,⟨false,186565⟩⟩,
        ⟨⟨true,20812⟩,⟨true,20011⟩⟩, ⟨⟨false,2009⟩,⟨false,2661⟩⟩, ⟨⟨true,576⟩,⟨false,63⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14718919238779⟩,⟨false,14733375773885⟩⟩, [
        ⟨⟨false,14654063879903⟩,⟨false,14668546985236⟩⟩,
        ⟨⟨true,1312900036927⟩,⟨true,1310302051129⟩⟩,
        ⟨⟨false,129159013561⟩,⟨false,129524083286⟩⟩,
        ⟨⟨true,13141131722⟩,⟨true,13093000372⟩⟩, ⟨⟨false,1365148125⟩,⟨false,1371301195⟩⟩,
        ⟨⟨true,145209823⟩,⟨true,144436508⟩⟩, ⟨⟨false,15504727⟩,⟨false,15601304⟩⟩,
        ⟨⟨true,1692004⟩,⟨true,1679550⟩⟩, ⟨⟨false,183377⟩,⟨false,185471⟩⟩,
        ⟨⟨true,20700⟩,⟨true,19854⟩⟩, ⟨⟨false,1979⟩,⟨false,2683⟩⟩, ⟨⟨true,591⟩,⟨false,96⟩⟩], [
        ⟨⟨false,14718919238779⟩,⟨false,14733375773885⟩⟩,
        ⟨⟨true,1319478367240⟩,⟨true,1316877043886⟩⟩,
        ⟨⟨false,129844596780⟩,⟨false,130210617859⟩⟩,
        ⟨⟨true,13213836113⟩,⟨true,13165541068⟩⟩, ⟨⟨false,1372935552⟩,⟨false,1379112909⟩⟩,
        ⟨⟨true,146056936⟩,⟨true,145280257⟩⟩, ⟨⟨false,15596975⟩,⟨false,15694002⟩⟩,
        ⟨⟨true,1702208⟩,⟨true,1689701⟩⟩, ⟨⟨false,184505⟩,⟨false,186603⟩⟩,
        ⟨⟨true,20828⟩,⟨true,19979⟩⟩, ⟨⟨false,1993⟩,⟨false,2693⟩⟩, ⟨⟨true,592⟩,⟨false,95⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14722678948882⟩,⟨false,14737139922615⟩⟩, [
        ⟨⟨false,14657805726960⟩,⟨false,14672293280291⟩⟩,
        ⟨⟨true,1312535522843⟩,⟨true,1309936831040⟩⟩,
        ⟨⟨false,129194596611⟩,⟨false,129559762500⟩⟩,
        ⟨⟨true,13137651039⟩,⟨true,13089507380⟩⟩, ⟨⟨false,1365489300⟩,⟨false,1371643884⟩⟩,
        ⟨⟨true,145176331⟩,⟨true,144402795⟩⟩, ⟨⟨false,15508003⟩,⟨false,15604646⟩⟩,
        ⟨⟨true,1691703⟩,⟨true,1679198⟩⟩, ⟨⟨false,183385⟩,⟨false,185527⟩⟩,
        ⟨⟨true,20716⟩,⟨true,19822⟩⟩, ⟨⟨false,1963⟩,⟨false,2715⟩⟩, ⟨⟨true,607⟩,⟨false,128⟩⟩], [
        ⟨⟨false,14722678948882⟩,⟨false,14737139922615⟩⟩,
        ⟨⟨true,1319112105754⟩,⟨true,1316510075951⟩⟩,
        ⟨⟨false,129880351119⟩,⟨false,130246468545⟩⟩,
        ⟨⟨true,13210338606⟩,⟨true,13162031216⟩⟩, ⟨⟨false,1373278383⟩,⟨false,1379457259⟩⟩,
        ⟨⟨true,146023281⟩,⟨true,145246381⟩⟩, ⟨⟨false,15600266⟩,⟨false,15697360⟩⟩,
        ⟨⟨true,1701904⟩,⟨true,1689348⟩⟩, ⟨⟨false,184513⟩,⟨false,186659⟩⟩,
        ⟨⟨true,20844⟩,⟨true,19947⟩⟩, ⟨⟨false,1977⟩,⟨false,2725⟩⟩, ⟨⟨true,608⟩,⟨false,127⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14724765362459⟩,⟨false,14739229187882⟩⟩, [
        ⟨⟨false,14659878818109⟩,⟨false,14674369225580⟩⟩,
        ⟨⟨true,1312301229696⟩,⟨true,1309702055386⟩⟩,
        ⟨⟨false,129221116790⟩,⟨false,129586355753⟩⟩,
        ⟨⟨true,13134644511⟩,⟨true,13086490349⟩⟩, ⟨⟨false,1365830662⟩,⟨false,1371986723⟩⟩,
        ⟨⟨true,145137533⟩,⟨true,144363758⟩⟩, ⟨⟨false,15512401⟩,⟨false,15609117⟩⟩,
        ⟨⟨true,1691223⟩,⟨true,1678665⟩⟩, ⟨⟨false,183418⟩,⟨false,185610⟩⟩,
        ⟨⟨true,20732⟩,⟨true,19790⟩⟩, ⟨⟨false,1947⟩,⟨false,2747⟩⟩, ⟨⟨true,623⟩,⟨false,160⟩⟩], [
        ⟨⟨false,14724765362459⟩,⟨false,14739229187882⟩⟩,
        ⟨⟨true,1318876302238⟩,⟨true,1316273789141⟩⟩,
        ⟨⟨false,129907042797⟩,⟨false,130273233513⟩⟩,
        ⟨⟨true,13207312576⟩,⟨true,13158994642⟩⟩, ⟨⟨false,1373621965⟩,⟨false,1379802327⟩⟩,
        ⟨⟨true,145984229⟩,⟨true,145207089⟩⟩, ⟨⟨false,15604692⟩,⟨false,15701861⟩⟩,
        ⟨⟨true,1701420⟩,⟨true,1688813⟩⟩, ⟨⟨false,184548⟩,⟨false,186742⟩⟩,
        ⟨⟨true,20860⟩,⟨true,19915⟩⟩, ⟨⟨false,1961⟩,⟨false,2757⟩⟩, ⟨⟨true,624⟩,⟨false,159⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,569389950098⟩,⟨true,559572881993⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,569389950098⟩,⟨true,559572881993⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z27B0
