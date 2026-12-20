import Discharge.CalEarly.P3Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z13B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z13D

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

private def midA : Iv := ⟨⟨false,22389588195136⟩,⟨false,22391627768923⟩⟩
private def halfA : Iv := ⟨⟨false,4005957845680⟩,⟨false,4006021251629⟩⟩
private def midB : Iv := ⟨⟨false,30583800634616⟩,⟨false,30584852124484⟩⟩
private def halfB : Iv := ⟨⟨false,4187203103932⟩,⟨false,4188254593800⟩⟩
private def midDiff : Iv := ⟨⟨true,8194212439483⟩,⟨true,8193224355559⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133094026751⟩,⟨true,4133041825044⟩⟩,
    ⟨⟨false,131915025520⟩,⟨false,131915955212⟩⟩, ⟨⟨false,1166591795⟩,⟨false,1166682731⟩⟩,
    ⟨⟨true,13630077⟩,⟨true,13629942⟩⟩, ⟨⟨true,1035316⟩,⟨true,1035224⟩⟩,
    ⟨⟨false,10998⟩,⟨false,11003⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133038494765⟩,⟨false,4133097393091⟩⟩,
    ⟨⟨false,133294967639⟩,⟨false,133330999907⟩⟩, ⟨⟨false,1483341634⟩,⟨false,1484015378⟩⟩,
    ⟨⟨true,12949985⟩,⟨true,12937047⟩⟩, ⟨⟨true,1359359⟩,⟨true,1358062⟩⟩,
    ⟨⟨false,6245⟩,⟨false,6269⟩⟩, ⟨⟨false,2136⟩,⟨false,2143⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1764466969657⟩,⟨false,1765044358816⟩⟩, [
        ⟨⟨false,1753403763313⟩,⟨false,1753986354346⟩⟩,
        ⟨⟨true,196592380957⟩,⟨true,196437119241⟩⟩,
        ⟨⟨false,22037496273⟩,⟨false,22065235165⟩⟩, ⟨⟨true,2479973145⟩,⟨true,2475672051⟩⟩,
        ⟨⟨false,278490446⟩,⟨false,279110496⟩⟩, ⟨⟨true,31454995⟩,⟨true,31369452⟩⟩,
        ⟨⟨false,3538137⟩,⟨false,3549613⟩⟩, ⟨⟨true,401102⟩,⟨true,399568⟩⟩,
        ⟨⟨false,45169⟩,⟨false,45396⟩⟩, ⟨⟨true,5163⟩,⟨true,5092⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1764466969657⟩,⟨false,1765044358816⟩⟩,
        ⟨⟨true,197835232188⟩,⟨true,197679959579⟩⟩,
        ⟨⟨false,22177305566⟩,⟨false,22205114062⟩⟩, ⟨⟨true,2495737250⟩,⟨true,2491420452⟩⟩,
        ⟨⟨false,280266718⟩,⟨false,280889440⟩⟩, ⟨⟨true,31656009⟩,⟨true,31570061⟩⟩,
        ⟨⟨false,3560816⟩,⟨false,3572360⟩⟩, ⟨⟨true,403678⟩,⟨true,402138⟩⟩,
        ⟨⟨false,45462⟩,⟨false,45687⟩⟩, ⟨⟨true,5196⟩,⟨true,5127⟩⟩,
        ⟨⟨false,557⟩,⟨false,613⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3055164332919⟩,⟨false,3056115109723⟩⟩, [
        ⟨⟨false,3037961010761⟩,⟨false,3038920798210⟩⟩,
        ⟨⟨true,321964764358⟩,⟨true,321706849958⟩⟩,
        ⟨⟨false,34276160119⟩,⟨false,34320526526⟩⟩, ⟨⟨true,3680130210⟩,⟨true,3673539700⟩⟩,
        ⟨⟨false,395942543⟩,⟨false,396853606⟩⟩, ⟨⟨true,43026904⟩,⟨true,42906059⟩⟩,
        ⟨⟨false,4673260⟩,⟨false,4688913⟩⟩, ⟨⟨true,513476⟩,⟨true,511435⟩⟩,
        ⟨⟨false,56193⟩,⟨false,56517⟩⟩, ⟨⟨true,6285⟩,⟨true,6160⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3055164332919⟩,⟨false,3056115109723⟩⟩,
        ⟨⟨true,323808548077⟩,⟨true,323550662956⟩⟩,
        ⟨⟨false,34474895834⟩,⟨false,34519361296⟩⟩, ⟨⟨true,3701688602⟩,⟨true,3695076140⟩⟩,
        ⟨⟨false,398288333⟩,⟨false,399203019⟩⟩, ⟨⟨true,43284185⟩,⟨true,43162800⟩⟩,
        ⟨⟨false,4701482⟩,⟨false,4717220⟩⟩, ⟨⟨true,516604⟩,⟨true,514551⟩⟩,
        ⟨⟨false,56540⟩,⟨false,56862⟩⟩, ⟨⟨true,6324⟩,⟨true,6201⟩⟩,
        ⟨⟨false,640⟩,⟨false,748⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3991506550167⟩,⟨false,3992692721571⟩⟩, [
        ⟨⟨false,3971076325557⟩,⟨false,3972274120177⟩⟩,
        ⟨⟨true,399423385110⟩,⟨true,399097911567⟩⟩,
        ⟨⟨false,40711262038⟩,⟨false,40765338832⟩⟩, ⟨⟨true,4217722116⟩,⟨true,4209971132⟩⟩,
        ⟨⟨false,440770510⟩,⟨false,441808741⟩⟩, ⟨⟨true,46795426⟩,⟨true,46661299⟩⟩,
        ⟨⟨false,4988573⟩,⟨false,5005592⟩⟩, ⟨⟨true,540164⟩,⟨true,537960⟩⟩,
        ⟨⟨false,58408⟩,⟨false,58792⟩⟩, ⟨⟨true,6500⟩,⟨true,6323⟩⟩,
        ⟨⟨false,631⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3991506550167⟩,⟨false,3992692721571⟩⟩,
        ⟨⟨true,401536124699⟩,⟨true,401210721690⟩⟩,
        ⟨⟨false,40932477201⟩,⟨false,40986664760⟩⟩, ⟨⟨true,4241165915⟩,⟨true,4233390698⟩⟩,
        ⟨⟨false,443274426⟩,⟨false,444316587⟩⟩, ⟨⟨true,47066051⟩,⟨true,46931349⟩⟩,
        ⟨⟨false,5017916⟩,⟨false,5035026⟩⟩, ⟨⟨true,543388⟩,⟨true,541168⟩⟩,
        ⟨⟨false,58762⟩,⟨false,59146⟩⟩, ⟨⟨true,6539⟩,⟨true,6365⟩⟩,
        ⟨⟨false,631⟩,⟨false,788⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4665171696758⟩,⟨false,4666501730203⟩⟩, [
        ⟨⟨false,4643164368084⟩,⟨false,4644507702108⟩⟩,
        ⟨⟨true,445363296792⟩,⟨true,444993433906⟩⟩,
        ⟨⟨false,43857304009⟩,⟨false,43916866766⟩⟩, ⟨⟨true,4434733525⟩,⟨true,4426431290⟩⟩,
        ⟨⟨false,455718167⟩,⟨false,456806890⟩⟩, ⟨⟨true,47835704⟩,⟨true,47697156⟩⟩,
        ⟨⟨false,5060591⟩,⟨false,5078011⟩⟩, ⟨⟨true,545241⟩,⟨true,542966⟩⟩,
        ⟨⟨false,58735⟩,⟨false,59169⟩⟩, ⟨⟨true,6549⟩,⟨true,6323⟩⟩,
        ⟨⟨false,615⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4665171696758⟩,⟨false,4666501730203⟩⟩,
        ⟨⟨true,447584520159⟩,⟨true,447214755623⟩⟩,
        ⟨⟨false,44086012493⟩,⟨false,44145690333⟩⟩, ⟨⟨true,4458697356⟩,⟨true,4450370149⟩⟩,
        ⟨⟨false,458258196⟩,⟨false,459350931⟩⟩, ⟨⟨true,48108860⟩,⟨true,47969728⟩⟩,
        ⟨⟨false,5090110⟩,⟨false,5107620⟩⟩, ⟨⟨true,548479⟩,⟨true,546183⟩⟩,
        ⟨⟨false,59089⟩,⟨false,59525⟩⟩, ⟨⟨true,6588⟩,⟨true,6365⟩⟩,
        ⟨⟨false,615⟩,⟨false,820⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5145848145110⟩,⟨false,5147262658003⟩⟩, [
        ⟨⟨false,5123146082973⟩,⟨false,5124574891017⟩⟩,
        ⟨⟨true,471104590587⟩,⟨true,470705539706⟩⟩,
        ⟨⟨false,45243271276⟩,⟨false,45305789215⟩⟩, ⟨⟨true,4510133175⟩,⟨true,4501592695⟩⟩,
        ⟨⟨false,459818038⟩,⟨false,460924211⟩⟩, ⟨⟨true,48061822⟩,⟨true,47922037⟩⟩,
        ⟨⟨false,5072976⟩,⟨false,5090512⟩⟩, ⟨⟨true,545958⟩,⟨true,543629⟩⟩,
        ⟨⟨false,58749⟩,⟨false,59231⟩⟩, ⟨⟨true,6581⟩,⟨true,6307⟩⟩,
        ⟨⟨false,599⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5145848145110⟩,⟨false,5147262658003⟩⟩,
        ⟨⟨true,473363475170⟩,⟨true,472964537071⟩⟩,
        ⟨⟨false,45474034892⟩,⟨false,45536669356⟩⟩, ⟨⟨true,4534209946⟩,⟨true,4525644288⟩⟩,
        ⟨⟨false,462364287⟩,⟨false,463474484⟩⟩, ⟨⟨true,48335322⟩,⟨true,48194954⟩⟩,
        ⟨⟨false,5102513⟩,⟨false,5120141⟩⟩, ⟨⟨true,549196⟩,⟨true,546846⟩⟩,
        ⟨⟨false,59103⟩,⟨false,59587⟩⟩, ⟨⟨true,6620⟩,⟨true,6349⟩⟩,
        ⟨⟨false,599⟩,⟨false,852⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5485990644448⟩,⟨false,5487452096229⟩⟩, [
        ⟨⟨false,5463029179978⟩,⟨false,5464505454704⟩⟩,
        ⟨⟨true,484305093894⟩,⟨true,483886773410⟩⟩,
        ⟨⟨false,45760603873⟩,⟨false,45824597227⟩⟩, ⟨⟨true,4530757861⟩,⟨true,4522128847⟩⟩,
        ⟨⟨false,460641980⟩,⟨false,461752999⟩⟩, ⟨⟨true,48095476⟩,⟨true,47955408⟩⟩,
        ⟨⟨false,5074319⟩,⟨false,5091912⟩⟩, ⟨⟨true,546038⟩,⟨true,543660⟩⟩,
        ⟨⟨false,58733⟩,⟨false,59263⟩⟩, ⟨⟨true,6613⟩,⟨true,6291⟩⟩,
        ⟨⟨false,583⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5485990644448⟩,⟨false,5487452096229⟩⟩,
        ⟨⟨true,486574270066⟩,⟨true,486156067953⟩⟩,
        ⟨⟨false,45991780635⟩,⟨false,46055890927⟩⟩, ⟨⟨true,4554851414⟩,⟨true,4546197180⟩⟩,
        ⟨⟨false,463188916⟩,⟨false,464303955⟩⟩, ⟨⟨true,48369003⟩,⟨true,48228356⟩⟩,
        ⟨⟨false,5103858⟩,⟨false,5121543⟩⟩, ⟨⟨true,549276⟩,⟨true,546877⟩⟩,
        ⟨⟨false,59087⟩,⟨false,59619⟩⟩, ⟨⟨true,6652⟩,⟨true,6333⟩⟩,
        ⟨⟨false,583⟩,⟨false,884⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5724699341932⟩,⟨false,5726184734011⟩⟩, [
        ⟨⟨false,5701667108337⟩,⟨false,5703167553058⟩⟩,
        ⟨⟨true,490027711434⟩,⟨true,489596574862⟩⟩,
        ⟨⟨false,45901570912⟩,⟨false,45966200556⟩⟩, ⟨⟨true,4534361272⟩,⟨true,4525707502⟩⟩,
        ⟨⟨false,460735033⟩,⟨false,461846962⟩⟩, ⟨⟨true,48097996⟩,⟨true,47957857⟩⟩,
        ⟨⟨false,5074362⟩,⟨false,5092003⟩⟩, ⟨⟨true,546070⟩,⟨true,543644⟩⟩,
        ⟨⟨false,58717⟩,⟨false,59295⟩⟩, ⟨⟨true,6645⟩,⟨true,6275⟩⟩,
        ⟨⟨false,567⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5724699341932⟩,⟨false,5726184734011⟩⟩,
        ⟨⟨true,492298682799⟩,⟨true,491867665853⟩⟩,
        ⟨⟨false,46132794393⟩,⟨false,46197541062⟩⟩, ⟨⟨true,4558456072⟩,⟨true,4549777079⟩⟩,
        ⟨⟨false,463282001⟩,⟨false,464397953⟩⟩, ⟨⟨true,48371523⟩,⟨true,48230806⟩⟩,
        ⟨⟨false,5103901⟩,⟨false,5121634⟩⟩, ⟨⟨true,549308⟩,⟨true,546861⟩⟩,
        ⟨⟨false,59071⟩,⟨false,59651⟩⟩, ⟨⟨true,6684⟩,⟨true,6317⟩⟩,
        ⟨⟨false,567⟩,⟨false,916⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5890839598328⟩,⟨false,5892335395883⟩⟩, [
        ⟨⟨false,5867799029938⟩,⟨false,5869309934290⟩⟩,
        ⟨⟨true,491532227033⟩,⟨true,491092476971⟩⟩,
        ⟨⟨false,45918095686⟩,⟨false,45982905372⟩⟩, ⟨⟨true,4534566668⟩,⟨true,4525909578⟩⟩,
        ⟨⟨false,460737634⟩,⟨false,461849657⟩⟩, ⟨⟨true,48098059⟩,⟨true,47957872⟩⟩,
        ⟨⟨false,5074346⟩,⟨false,5092035⟩⟩, ⟨⟨true,546102⟩,⟨true,543628⟩⟩,
        ⟨⟨false,58701⟩,⟨false,59327⟩⟩, ⟨⟨true,6677⟩,⟨true,6259⟩⟩,
        ⟨⟨false,551⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5890839598328⟩,⟨false,5892335395883⟩⟩,
        ⟨⟨true,493803300275⟩,⟨true,493363669826⟩⟩,
        ⟨⟨false,46149320488⟩,⟨false,46214247202⟩⟩, ⟨⟨true,4558661486⟩,⟨true,4549979171⟩⟩,
        ⟨⟨false,463284602⟩,⟨false,464400648⟩⟩, ⟨⟨true,48371586⟩,⟨true,48230821⟩⟩,
        ⟨⟨false,5103885⟩,⟨false,5121666⟩⟩, ⟨⟨true,549340⟩,⟨true,546845⟩⟩,
        ⟨⟨false,59055⟩,⟨false,59683⟩⟩, ⟨⟨true,6716⟩,⟨true,6301⟩⟩,
        ⟨⟨false,551⟩,⟨false,948⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6005515644205⟩,⟨false,6007018582025⟩⟩, [
        ⟨⟨false,5982471957954⟩,⟨false,5983990029941⟩⟩,
        ⟨⟨true,490851791178⟩,⟨true,490406165906⟩⟩,
        ⟨⟨false,45924264308⟩,⟨false,45989153156⟩⟩, ⟨⟨true,4534503599⟩,⟨true,4525845305⟩⟩,
        ⟨⟨false,460738305⟩,⟨false,461850392⟩⟩, ⟨⟨true,48098072⟩,⟨true,47957837⟩⟩,
        ⟨⟨false,5074330⟩,⟨false,5092067⟩⟩, ⟨⟨true,546119⟩,⟨true,543597⟩⟩,
        ⟨⟨false,58685⟩,⟨false,59359⟩⟩, ⟨⟨true,6694⟩,⟨true,6228⟩⟩,
        ⟨⟨false,535⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6005515644205⟩,⟨false,6007018582025⟩⟩,
        ⟨⟨true,493122832445⟩,⟨true,492677327066⟩⟩,
        ⟨⟨false,46155489459⟩,⟨false,46220495339⟩⟩, ⟨⟨true,4558598414⟩,⟨true,4549914894⟩⟩,
        ⟨⟨false,463285273⟩,⟨false,464401383⟩⟩, ⟨⟨true,48371599⟩,⟨true,48230786⟩⟩,
        ⟨⟨false,5103869⟩,⟨false,5121698⟩⟩, ⟨⟨true,549357⟩,⟨true,546814⟩⟩,
        ⟨⟨false,59039⟩,⟨false,59715⟩⟩, ⟨⟨true,6733⟩,⟨true,6270⟩⟩,
        ⟨⟨false,535⟩,⟨false,980⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6084014015423⟩,⟨false,6085525136215⟩⟩, [
        ⟨⟨false,6060952221373⟩,⟨false,6062478553838⟩⟩,
        ⟨⟨true,489204525337⟩,⟨true,488754827221⟩⟩,
        ⟨⟨false,45960316441⟩,⟨false,46025367546⟩⟩, ⟨⟨true,4533684298⟩,⟨true,4525020329⟩⟩,
        ⟨⟨false,460757537⟩,⟨false,461869829⟩⟩, ⟨⟨true,48097630⟩,⟨true,47957344⟩⟩,
        ⟨⟨false,5074320⟩,⟨false,5092105⟩⟩, ⟨⟨true,546135⟩,⟨true,543565⟩⟩,
        ⟨⟨false,58669⟩,⟨false,59391⟩⟩, ⟨⟨true,6710⟩,⟨true,6196⟩⟩,
        ⟨⟨false,519⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6084014015423⟩,⟨false,6085525136215⟩⟩,
        ⟨⟨true,491475154958⟩,⟨true,491025577772⟩⟩,
        ⟨⟨false,46191551263⟩,⟨false,46256719396⟩⟩, ⟨⟨true,4557778879⟩,⟨true,4549089685⟩⟩,
        ⟨⟨false,463304509⟩,⟨false,464420827⟩⟩, ⟨⟨true,48371157⟩,⟨true,48230293⟩⟩,
        ⟨⟨false,5103859⟩,⟨false,5121736⟩⟩, ⟨⟨true,549373⟩,⟨true,546782⟩⟩,
        ⟨⟨false,59023⟩,⟨false,59747⟩⟩, ⟨⟨true,6749⟩,⟨true,6238⟩⟩,
        ⟨⟨false,519⟩,⟨false,1012⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6137304271930⟩,⟨false,6138823201538⟩⟩, [
        ⟨⟨false,6114207144461⟩,⟨false,6115741376249⟩⟩,
        ⟨⟨true,487281435675⟩,⟨true,486828876364⟩⟩,
        ⟨⟨false,46030770324⟩,⟨false,46096016914⟩⟩, ⟨⟨true,4531066728⟩,⟨true,4522392098⟩⟩,
        ⟨⟨false,460856074⟩,⟨false,461968952⟩⟩, ⟨⟨true,48093895⟩,⟨true,47953536⟩⟩,
        ⟨⟨false,5074441⟩,⟨false,5092274⟩⟩, ⟨⟨true,546151⟩,⟨true,543533⟩⟩,
        ⟨⟨false,58653⟩,⟨false,59423⟩⟩, ⟨⟨true,6726⟩,⟨true,6164⟩⟩,
        ⟨⟨false,503⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6137304271930⟩,⟨false,6138823201538⟩⟩,
        ⟨⟨true,489550752546⟩,⟨true,489098315825⟩⟩,
        ⟨⟨false,46262054583⟩,⟨false,46327418193⟩⟩, ⟨⟨true,4555159422⟩,⟨true,4546459563⟩⟩,
        ⟨⟨false,463403121⟩,⟨false,464520024⟩⟩, ⟨⟨true,48367419⟩,⟨true,48226481⟩⟩,
        ⟨⟨false,5103980⟩,⟨false,5121905⟩⟩, ⟨⟨true,549389⟩,⟨true,546750⟩⟩,
        ⟨⟨false,59007⟩,⟨false,59779⟩⟩, ⟨⟨true,6765⟩,⟨true,6206⟩⟩,
        ⟨⟨false,503⟩,⟨false,1044⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6173182765850⟩,⟨false,6174708481304⟩⟩, [
        ⟨⟨false,6150038031064⟩,⟨false,6151579132536⟩⟩,
        ⟨⟨true,485443402860⟩,⟨true,484988810426⟩⟩,
        ⟨⟨false,46125738809⟩,⟨false,46191180232⟩⟩, ⟨⟨true,4526124476⟩,⟨true,4517435310⟩⟩,
        ⟨⟨false,461115066⟩,⟨false,462228979⟩⟩, ⟨⟨true,48080251⟩,⟨true,47939781⟩⟩,
        ⟨⟨false,5075142⟩,⟨false,5093029⟩⟩, ⟨⟨true,546136⟩,⟨true,543470⟩⟩,
        ⟨⟨false,58637⟩,⟨false,59455⟩⟩, ⟨⟨true,6742⟩,⟨true,6132⟩⟩,
        ⟨⟨false,487⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6173182765850⟩,⟨false,6174708481304⟩⟩,
        ⟨⟨true,487710242299⟩,⟨true,487255774377⟩⟩,
        ⟨⟨false,46357152907⟩,⟨false,46422711359⟩⟩, ⟨⟨true,4550210317⟩,⟨true,4541495916⟩⟩,
        ⟨⟨false,463662477⟩,⟨false,464780416⟩⟩, ⟨⟨true,48353756⟩,⟨true,48212705⟩⟩,
        ⟨⟨false,5104682⟩,⟨false,5122661⟩⟩, ⟨⟨true,549374⟩,⟨true,546687⟩⟩,
        ⟨⟨false,58991⟩,⟨false,59811⟩⟩, ⟨⟨true,6781⟩,⟨true,6174⟩⟩,
        ⟨⟨false,487⟩,⟨false,1076⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6197139070397⟩,⟨false,6198670344804⟩⟩, [
        ⟨⟨false,6173941039583⟩,⟨false,6175487768778⟩⟩,
        ⟨⟨true,483852702852⟩,⟨true,483396653262⟩⟩,
        ⟨⟨false,46232053243⟩,⟨false,46297671298⟩⟩, ⟨⟨true,4518988078⟩,⟨true,4510281977⟩⟩,
        ⟨⟨false,461596143⟩,⟨false,462711565⟩⟩, ⟨⟨true,48047705⟩,⟨true,47907065⟩⟩,
        ⟨⟨false,5077331⟩,⟨false,5095278⟩⟩, ⟨⟨true,546009⟩,⟨true,543294⟩⟩,
        ⟨⟨false,58623⟩,⟨false,59489⟩⟩, ⟨⟨true,6758⟩,⟨true,6100⟩⟩,
        ⟨⟨false,471⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6197139070397⟩,⟨false,6198670344804⟩⟩,
        ⟨⟨true,486115964866⟩,⟨true,485660041608⟩⟩,
        ⟨⟨false,46463708514⟩,⟨false,46529443638⟩⟩, ⟨⟨true,4543057594⟩,⟨true,4534326240⟩⟩,
        ⟨⟨false,464144661⟩,⟨false,465264115⟩⟩, ⟨⟨true,48321134⟩,⟨true,48179915⟩⟩,
        ⟨⟨false,5106878⟩,⟨false,5124914⟩⟩, ⟨⟨true,549247⟩,⟨true,546511⟩⟩,
        ⟨⟨false,58977⟩,⟨false,59845⟩⟩, ⟨⟨true,6797⟩,⟨true,6142⟩⟩,
        ⟨⟨false,471⟩,⟨false,1108⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6213002777156⟩,⟨false,6214538418335⟩⟩, [
        ⟨⟨false,6189751464713⟩,⟨false,6191302612519⟩⟩,
        ⟨⟨true,482558430049⟩,⟨true,482101321567⟩⟩,
        ⟨⟨false,46338307888⟩,⟨false,46404077462⟩⟩, ⟨⟨true,4510239713⟩,⟨true,4501515941⟩⟩,
        ⟨⟨false,462318501⟩,⟨false,463435819⟩⟩, ⟨⟨true,47987911⟩,⟨true,47847034⟩⟩,
        ⟨⟨false,5082273⟩,⟨false,5100288⟩⟩, ⟨⟨true,545620⟩,⟨true,542854⟩⟩,
        ⟨⟨false,58634⟩,⟨false,59548⟩⟩, ⟨⟨true,6774⟩,⟨true,6068⟩⟩,
        ⟨⟨false,455⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6213002777156⟩,⟨false,6214538418335⟩⟩,
        ⟨⟨true,484817305129⟩,⟨true,484360324653⟩⟩,
        ⟨⟨false,46570325393⟩,⟨false,46636212118⟩⟩, ⟨⟨true,4534279233⟩,⟨true,4525530183⟩⟩,
        ⟨⟨false,464869510⟩,⟨false,465990863⟩⟩, ⟨⟨true,48261132⟩,⟨true,48119678⟩⟩,
        ⟨⟨false,5111839⟩,⟨false,5129942⟩⟩, ⟨⟨true,548855⟩,⟨true,546070⟩⟩,
        ⟨⟨false,58988⟩,⟨false,59904⟩⟩, ⟨⟨true,6813⟩,⟨true,6110⟩⟩,
        ⟨⟨false,455⟩,⟨false,1140⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6223420882563⟩,⟨false,6224959845052⟩⟩, [
        ⟨⟨false,6200120283047⟩,⟨false,6201674788631⟩⟩,
        ⟨⟨true,481550188001⟩,⟨true,481092295832⟩⟩,
        ⟨⟨false,46436547650⟩,⟨false,46502442550⟩⟩, ⟨⟨true,4500647808⟩,⟨true,4491906920⟩⟩,
        ⟨⟨false,463256966⟩,⟨false,464376435⟩⟩, ⟨⟨true,47895923⟩,⟨true,47754750⟩⟩,
        ⟨⟨false,5091287⟩,⟨false,5109380⟩⟩, ⟨⟨true,544752⟩,⟨true,541936⟩⟩,
        ⟨⟨false,58697⟩,⟨false,59660⟩⟩, ⟨⟨true,6790⟩,⟨true,6036⟩⟩,
        ⟨⟨false,439⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6223420882563⟩,⟨false,6224959845052⟩⟩,
        ⟨⟨true,483804250702⟩,⟨true,483346487769⟩⟩,
        ⟨⟨false,46669035993⟩,⟨false,46735048176⟩⟩, ⟨⟨true,4524641170⟩,⟨true,4515874966⟩⟩,
        ⟨⟨false,465812509⟩,⟨false,466936021⟩⟩, ⟨⟨true,48168698⟩,⟨true,48026944⟩⟩,
        ⟨⟨false,5120896⟩,⟨false,5139077⟩⟩, ⟨⟨true,547984⟩,⟨true,545148⟩⟩,
        ⟨⟨false,59052⟩,⟨false,60017⟩⟩, ⟨⟨true,6829⟩,⟨true,6078⟩⟩,
        ⟨⟨false,439⟩,⟨false,1172⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6230206229308⟩,⟨false,6231747652485⟩⟩, [
        ⟨⟨false,6206862589759⟩,⟨false,6208419579997⟩⟩,
        ⟨⟨true,480790494763⟩,⟨true,480332025032⟩⟩,
        ⟨⟨false,46522278240⟩,⟨false,46588274006⟩⟩, ⟨⟨true,4490958319⟩,⟨true,4482201705⟩⟩,
        ⟨⟨false,464353786⟩,⟨false,465475547⟩⟩, ⟨⟨true,47771591⟩,⟨true,47630068⟩⟩,
        ⟨⟨false,5105383⟩,⟨false,5123565⟩⟩, ⟨⟨true,543172⟩,⟨true,540299⟩⟩,
        ⟨⟨false,58858⟩,⟨false,59869⟩⟩, ⟨⟨true,6793⟩,⟨true,5991⟩⟩,
        ⟨⟨false,423⟩,⟨false,1196⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6230206229308⟩,⟨false,6231747652485⟩⟩,
        ⟨⟨true,483039692843⟩,⟨true,482581353047⟩⟩,
        ⟨⟨false,46755317245⟩,⟨false,46821430480⟩⟩, ⟨⟨true,4514889246⟩,⟨true,4506107272⟩⟩,
        ⟨⟨false,466916416⟩,⟨false,468042232⟩⟩, ⟨⟨true,48043560⟩,⟨true,47901453⟩⟩,
        ⟨⟨false,5135085⟩,⟨false,5153356⟩⟩, ⟨⟨true,546391⟩,⟨true,543503⟩⟩,
        ⟨⟨false,59213⟩,⟨false,60227⟩⟩, ⟨⟨true,6832⟩,⟨true,6033⟩⟩,
        ⟨⟨false,423⟩,⟨false,1204⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5704148104707⟩,⟨false,5711040134016⟩⟩, [
        ⟨⟨false,5667664168632⟩,⟨false,5674563507796⟩⟩,
        ⟨⟨true,642422710156⟩,⟨true,641134138800⟩⟩,
        ⟨⟨false,72623571698⟩,⟨false,72827854052⟩⟩, ⟨⟨true,8267163311⟩,⟨true,8237289679⟩⟩,
        ⟨⟨false,935540056⟩,⟨false,939704324⟩⟩, ⟨⟨true,106953308⟩,⟨true,106390826⟩⟩,
        ⟨⟨false,12114376⟩,⟨false,12188711⟩⟩, ⟨⟨true,1390838⟩,⟨true,1381149⟩⟩,
        ⟨⟨false,157643⟩,⟨false,158920⟩⟩, ⟨⟨true,18196⟩,⟨true,18000⟩⟩,
        ⟨⟨false,2039⟩,⟨false,2110⟩⟩, ⟨⟨true,263⟩,⟨true,210⟩⟩], [
        ⟨⟨false,5704148104707⟩,⟨false,5711040134016⟩⟩,
        ⟨⟨true,646563446027⟩,⟨true,645272343439⟩⟩,
        ⟨⟨false,73093567062⟩,⟨false,73298523490⟩⟩, ⟨⟨true,8320733429⟩,⟨true,8290738608⟩⟩,
        ⟨⟨false,941626170⟩,⟨false,945809370⟩⟩, ⟨⟨true,107649944⟩,⟨true,107084712⟩⟩,
        ⟨⟨false,12193583⟩,⟨false,12268301⟩⟩, ⟨⟨true,1399944⟩,⟨true,1390202⟩⟩,
        ⟨⟨false,158678⟩,⟨false,159963⟩⟩, ⟨⟨true,18313⟩,⟨true,18118⟩⟩,
        ⟨⟨false,2049⟩,⟨false,2120⟩⟩, ⟨⟨true,265⟩,⟨true,212⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9284140712138⟩,⟨false,9294826696760⟩⟩, [
        ⟨⟨false,9230243928117⟩,⟨false,9240945312527⟩⟩,
        ⟨⟨true,994302053492⟩,⟨true,992334485672⟩⟩,
        ⟨⟨false,107307069840⟩,⟨false,107608923205⟩⟩,
        ⟨⟨true,11711183453⟩,⟨true,11668590460⟩⟩, ⟨⟨false,1275596862⟩,⟨false,1281330363⟩⟩,
        ⟨⟨true,140899145⟩,⟨true,140149725⟩⟩, ⟨⟨false,15471392⟩,⟨false,15567499⟩⟩,
        ⟨⟨true,1727717⟩,⟨true,1715511⟩⟩, ⟨⟨false,190986⟩,⟨false,192574⟩⟩,
        ⟨⟨true,21583⟩,⟨true,21309⟩⟩, ⟨⟨false,2346⟩,⟨false,2474⟩⟩, ⟨⟨true,323⟩,⟨true,217⟩⟩], [
        ⟨⟨false,9284140712138⟩,⟨false,9294826696760⟩⟩,
        ⟨⟨true,1000166223884⟩,⟨true,998195388217⟩⟩,
        ⟨⟨false,107947793415⟩,⟨false,108250548494⟩⟩,
        ⟨⟨true,11781740826⟩,⟨true,11738988453⟩⟩, ⟨⟨false,1283368429⟩,⟨false,1289126236⟩⟩,
        ⟨⟨true,141764358⟩,⟨true,141011492⟩⟩, ⟨⟨false,15567353⟩,⟨false,15663919⟩⟩,
        ⟨⟨true,1738507⟩,⟨true,1726239⟩⟩, ⟨⟨false,192187⟩,⟨false,193788⟩⟩,
        ⟨⟨true,21720⟩,⟨true,21444⟩⟩, ⟨⟨false,2360⟩,⟨false,2487⟩⟩, ⟨⟨true,325⟩,⟨true,219⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11510723634211⟩,⟨false,11523438836860⟩⟩, [
        ⟨⟨false,11448960237136⟩,⟨false,11461696912804⟩⟩,
        ⟨⟨true,1180919634587⟩,⟨true,1178600937132⟩⟩,
        ⟨⟨false,122983662853⟩,⟨false,123330526859⟩⟩,
        ⟨⟨true,13038931320⟩,⟨true,12991211974⟩⟩, ⟨⟨false,1387454651⟩,⟨false,1393736216⟩⟩,
        ⟨⟨true,150437970⟩,⟨true,149632173⟩⟩, ⟨⟨false,16277080⟩,⟨false,16378863⟩⟩,
        ⟨⟨true,1796903⟩,⟨true,1784106⟩⟩, ⟨⟨false,196819⟩,⟨false,198506⟩⟩,
        ⟨⟨true,22114⟩,⟨true,21784⟩⟩, ⟨⟨false,2364⟩,⟨false,2542⟩⟩, ⟨⟨true,355⟩,⟨true,201⟩⟩], [
        ⟨⟨false,11510723634211⟩,⟨false,11523438836860⟩⟩,
        ⟨⟨true,1187447663529⟩,⟨true,1185125544227⟩⟩,
        ⟨⟨false,123680518189⟩,⟨false,124028354314⟩⟩,
        ⟨⟨true,13114258074⟩,⟨true,13066368433⟩⟩, ⟨⟨false,1395630536⟩,⟨false,1401937765⟩⟩,
        ⟨⟨true,151337767⟩,⟨true,150528371⟩⟩, ⟨⟨false,16375978⟩,⟨false,16478238⟩⟩,
        ⟨⟨true,1807945⟩,⟨true,1795085⟩⟩, ⟨⟨false,198043⟩,⟨false,199741⟩⟩,
        ⟨⟨true,22254⟩,⟨true,21921⟩⟩, ⟨⟨false,2378⟩,⟨false,2555⟩⟩, ⟨⟨true,357⟩,⟨true,203⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12883061426954⟩,⟨false,12896823763297⟩⟩, [
        ⟨⟨false,12817993443488⟩,⟨false,12831781070413⟩⟩,
        ⟨⟨true,1275886867216⟩,⟨true,1273389411249⟩⟩,
        ⟨⟨false,129570974901⟩,⟨false,129937798610⟩⟩,
        ⟨⟨true,13500310205⟩,⟨true,13450660941⟩⟩, ⟨⟨false,1419613605⟩,⟨false,1426068785⟩⟩,
        ⟨⟨true,152711634⟩,⟨true,151890852⟩⟩, ⟨⟨false,16436231⟩,⟨false,16539302⟩⟩,
        ⟨⟨true,1808274⟩,⟨true,1795340⟩⟩, ⟨⟨false,197594⟩,⟨false,199337⟩⟩,
        ⟨⟨true,22196⟩,⟨true,21817⟩⟩, ⟨⟨false,2348⟩,⟨false,2574⟩⟩, ⟨⟨true,387⟩,⟨true,185⟩⟩], [
        ⟨⟨false,12883061426954⟩,⟨false,12896823763297⟩⟩,
        ⟨⟨true,1282645388128⟩,⟨true,1280144506476⟩⟩,
        ⟨⟨false,130283963271⟩,⟨false,130651778681⟩⟩,
        ⟨⟨true,13576772836⟩,⟨true,13526950514⟩⟩, ⟨⟨false,1427869339⟩,⟨false,1434350473⟩⟩,
        ⟨⟨true,153617104⟩,⟨true,152792694⟩⟩, ⟨⟨false,16535528⟩,⟨false,16639078⟩⟩,
        ⟨⟨true,1819347⟩,⟨true,1806347⟩⟩, ⟨⟨false,198819⟩,⟨false,200572⟩⟩,
        ⟨⟨true,22336⟩,⟨true,21954⟩⟩, ⟨⟨false,2362⟩,⟨false,2587⟩⟩, ⟨⟨true,389⟩,⟨true,187⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13721263205513⟩,⟨false,13735540846844⟩⟩, [
        ⟨⟨false,13654943519004⟩,⟨false,13669248531736⟩⟩,
        ⟨⟨true,1321537081720⟩,⟨true,1318949870255⟩⟩,
        ⟨⟨false,132066197498⟩,⟨false,132441408229⟩⟩,
        ⟨⟨true,13638430071⟩,⟨true,13588122032⟩⟩, ⟨⟨false,1427229161⟩,⟨false,1433732075⟩⟩,
        ⟨⟨true,153139148⟩,⟨true,152315034⟩⟩, ⟨⟨false,16459964⟩,⟨false,16563287⟩⟩,
        ⟨⟨true,1809648⟩,⟨true,1796653⟩⟩, ⟨⟨false,197644⟩,⟨false,199438⟩⟩,
        ⟨⟨true,22228⟩,⟨true,21801⟩⟩, ⟨⟨false,2332⟩,⟨false,2606⟩⟩, ⟨⟨true,419⟩,⟨true,169⟩⟩], [
        ⟨⟨false,13721263205513⟩,⟨false,13735540846844⟩⟩,
        ⟨⟨true,1328364543260⟩,⟨true,1325773921542⟩⟩,
        ⟨⟨false,132783006154⟩,⟨false,133159213377⟩⟩,
        ⟨⟨true,13715106090⟩,⟨true,13664624402⟩⟩, ⟨⟨false,1435496807⟩,⟨false,1442025731⟩⟩,
        ⟨⟨true,154045294⟩,⟨true,153217546⟩⟩, ⟨⟨false,16559300⟩,⟨false,16663102⟩⟩,
        ⟨⟨true,1820723⟩,⟨true,1807662⟩⟩, ⟨⟨false,198869⟩,⟨false,200673⟩⟩,
        ⟨⟨true,22368⟩,⟨true,21938⟩⟩, ⟨⟨false,2346⟩,⟨false,2619⟩⟩, ⟨⟨true,421⟩,⟨true,171⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14228606045772⟩,⟨false,14243120410976⟩⟩, [
        ⟨⟨false,14161883815215⟩,⟨false,14176426527194⟩⟩,
        ⟨⟨true,1341630796189⟩,⟨true,1338998840093⟩⟩,
        ⟨⟨false,132868349491⟩,⟨false,133246816841⟩⟩,
        ⟨⟨true,13671070963⟩,⟨true,13620569706⟩⟩, ⟨⟨false,1428555216⟩,⟨false,1435068659⟩⟩,
        ⟨⟨true,153194422⟩,⟨true,152369728⟩⟩, ⟨⟨false,16462219⟩,⟨false,16565613⟩⟩,
        ⟨⟨true,1809770⟩,⟨true,1796726⟩⟩, ⟨⟨false,197628⟩,⟨false,199470⟩⟩,
        ⟨⟨true,22260⟩,⟨true,21785⟩⟩, ⟨⟨false,2316⟩,⟨false,2638⟩⟩, ⟨⟨true,451⟩,⟨true,153⟩⟩], [
        ⟨⟨false,14228606045772⟩,⟨false,14243120410976⟩⟩,
        ⟨⟨true,1348474532632⟩,⟨true,1345839174411⟩⟩,
        ⟨⟨false,133585823597⟩,⟨false,133965288424⟩⟩,
        ⟨⟨true,13747774534⟩,⟨true,13697099533⟩⟩, ⟨⟨false,1436824003⟩,⟨false,1443363463⟩⟩,
        ⟨⟨true,154100615⟩,⟨true,153272287⟩⟩, ⟨⟨false,16561557⟩,⟨false,16665431⟩⟩,
        ⟨⟨true,1820845⟩,⟨true,1807735⟩⟩, ⟨⟨false,198853⟩,⟨false,200705⟩⟩,
        ⟨⟨true,22400⟩,⟨true,21922⟩⟩, ⟨⟨false,2330⟩,⟨false,2651⟩⟩, ⟨⟨true,453⟩,⟨true,155⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14532918618594⟩,⟨false,14547529905019⟩⟩, [
        ⟨⟨false,14466101243070⟩,⟨false,14480741241466⟩⟩,
        ⟨⟨true,1349129641851⟩,⟨true,1346475273328⟩⟩,
        ⟨⟨false,133057693392⟩,⟨false,133437256753⟩⟩,
        ⟨⟨true,13676038095⟩,⟨true,13625493992⟩⟩, ⟨⟨false,1428686237⟩,⟨false,1435201244⟩⟩,
        ⟨⟨true,153198048⟩,⟨true,152373266⟩⟩, ⟨⟨false,16462294⟩,⟨false,16565737⟩⟩,
        ⟨⟨true,1809802⟩,⟨true,1796710⟩⟩, ⟨⟨false,197612⟩,⟨false,199502⟩⟩,
        ⟨⟨true,22292⟩,⟨true,21769⟩⟩, ⟨⟨false,2300⟩,⟨false,2670⟩⟩, ⟨⟨true,483⟩,⟨true,137⟩⟩], [
        ⟨⟨false,14532918618594⟩,⟨false,14547529905019⟩⟩,
        ⟨⟨true,1355975850611⟩,⟨true,1353318081903⟩⟩,
        ⟨⟨false,133775233331⟩,⟨false,134155794330⟩⟩,
        ⟨⟨true,13752743466⟩,⟨true,13702025601⟩⟩, ⟨⟨false,1436955075⟩,⟨false,1443496100⟩⟩,
        ⟨⟨true,154104243⟩,⟨true,153275826⟩⟩, ⟨⟨false,16561632⟩,⟨false,16665555⟩⟩,
        ⟨⟨true,1820877⟩,⟨true,1807719⟩⟩, ⟨⟨false,198837⟩,⟨false,200737⟩⟩,
        ⟨⟨true,22432⟩,⟨true,21906⟩⟩, ⟨⟨false,2314⟩,⟨false,2683⟩⟩, ⟨⟨true,485⟩,⟨true,139⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14713804077677⟩,⟨false,14728446198740⟩⟩, [
        ⟨⟨false,14646976726105⟩,⟨false,14661647634299⟩⟩,
        ⟨⟨true,1350862637021⟩,⟨true,1348196783685⟩⟩,
        ⟨⟨false,133077445919⟩,⟨false,133457256485⟩⟩,
        ⟨⟨true,13676292127⟩,⟨true,13625743358⟩⟩, ⟨⟨false,1428689544⟩,⟨false,1435204672⟩⟩,
        ⟨⟨true,153198122⟩,⟨true,152373292⟩⟩, ⟨⟨false,16462278⟩,⟨false,16565769⟩⟩,
        ⟨⟨true,1809834⟩,⟨true,1796694⟩⟩, ⟨⟨false,197596⟩,⟨false,199534⟩⟩,
        ⟨⟨true,22324⟩,⟨true,21753⟩⟩, ⟨⟨false,2284⟩,⟨false,2702⟩⟩, ⟨⟨true,515⟩,⟨true,121⟩⟩], [
        ⟨⟨false,14713804077677⟩,⟨false,14728446198740⟩⟩,
        ⟨⟨true,1357708971619⟩,⟨true,1355039718124⟩⟩,
        ⟨⟨false,133794987537⟩,⟨false,134175795748⟩⟩,
        ⟨⟨true,13752997520⟩,⟨true,13702274990⟩⟩, ⟨⟨false,1436958383⟩,⟨false,1443499528⟩⟩,
        ⟨⟨true,154104317⟩,⟨true,153275852⟩⟩, ⟨⟨false,16561616⟩,⟨false,16665587⟩⟩,
        ⟨⟨true,1820909⟩,⟨true,1807703⟩⟩, ⟨⟨false,198821⟩,⟨false,200769⟩⟩,
        ⟨⟨true,22464⟩,⟨true,21890⟩⟩, ⟨⟨false,2298⟩,⟨false,2715⟩⟩, ⟨⟨true,517⟩,⟨true,123⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14820346539857⟩,⟨false,14835005822478⟩⟩, [
        ⟨⟨false,14753516497559⟩,⟨false,14768204597258⟩⟩,
        ⟨⟨true,1350269618540⟩,⟨true,1347597209503⟩⟩,
        ⟨⟨false,133082756617⟩,⟨false,133462648554⟩⟩,
        ⟨⟨true,13676238587⟩,⟨true,13625688623⟩⟩, ⟨⟨false,1428690105⟩,⟨false,1435205294⟩⟩,
        ⟨⟨true,153198135⟩,⟨true,152373257⟩⟩, ⟨⟨false,16462262⟩,⟨false,16565801⟩⟩,
        ⟨⟨true,1809851⟩,⟨true,1796663⟩⟩, ⟨⟨false,197580⟩,⟨false,199566⟩⟩,
        ⟨⟨true,22341⟩,⟨true,21722⟩⟩, ⟨⟨false,2268⟩,⟨false,2734⟩⟩, ⟨⟨true,532⟩,⟨true,90⟩⟩], [
        ⟨⟨false,14820346539857⟩,⟨false,14835005822478⟩⟩,
        ⟨⟨true,1357115925940⟩,⟨true,1354440117001⟩⟩,
        ⟨⟨false,133800298530⟩,⟨false,134181188113⟩⟩,
        ⟨⟨true,13752943975⟩,⟨true,13702220250⟩⟩, ⟨⟨false,1436958944⟩,⟨false,1443500150⟩⟩,
        ⟨⟨true,154104330⟩,⟨true,153275817⟩⟩, ⟨⟨false,16561600⟩,⟨false,16665619⟩⟩,
        ⟨⟨true,1820926⟩,⟨true,1807672⟩⟩, ⟨⟨false,198805⟩,⟨false,200801⟩⟩,
        ⟨⟨true,22481⟩,⟨true,21859⟩⟩, ⟨⟨false,2282⟩,⟨false,2747⟩⟩, ⟨⟨true,534⟩,⟨true,92⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14882529401666⟩,⟨false,14897208572571⟩⟩, [
        ⟨⟨false,14815685241590⟩,⟨false,14830393305713⟩⟩,
        ⟨⟨true,1348976829963⟩,⟨true,1346300153258⟩⟩,
        ⟨⟨false,133110829163⟩,⟨false,133490887412⟩⟩,
        ⟨⟨true,13675604536⟩,⟨true,13625049008⟩⟩, ⟨⟨false,1428704913⟩,⟨false,1435220309⟩⟩,
        ⟨⟨true,153197801⟩,⟨true,152372870⟩⟩, ⟨⟨false,16462249⟩,⟨false,16565836⟩⟩,
        ⟨⟨true,1809867⟩,⟨true,1796631⟩⟩, ⟨⟨false,197564⟩,⟨false,199598⟩⟩,
        ⟨⟨true,22357⟩,⟨true,21690⟩⟩, ⟨⟨false,2252⟩,⟨false,2766⟩⟩, ⟨⟨true,548⟩,⟨true,58⟩⟩], [
        ⟨⟨false,14882529401666⟩,⟨false,14897208572571⟩⟩,
        ⟨⟨true,1355822818461⟩,⟨true,1353142742739⟩⟩,
        ⟨⟨false,133828378539⟩,⟨false,134209434421⟩⟩,
        ⟨⟨true,13752309741⟩,⟨true,13701580453⟩⟩, ⟨⟨false,1436973755⟩,⟨false,1443515169⟩⟩,
        ⟨⟨true,154103996⟩,⟨true,153275430⟩⟩, ⟨⟨false,16561587⟩,⟨false,16665654⟩⟩,
        ⟨⟨true,1820942⟩,⟨true,1807640⟩⟩, ⟨⟨false,198789⟩,⟨false,200833⟩⟩,
        ⟨⟨true,22497⟩,⟨true,21827⟩⟩, ⟨⟨false,2266⟩,⟨false,2779⟩⟩, ⟨⟨true,550⟩,⟨true,60⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14918494652215⟩,⟨false,14933191202417⟩⟩, [
        ⟨⟨false,14851626622933⟩,⟨false,14866352142837⟩⟩,
        ⟨⟨true,1347679084836⟩,⟨true,1344999511842⟩⟩,
        ⟨⟨false,133158378914⟩,⟨false,133538628147⟩⟩,
        ⟨⟨true,13673836979⟩,⟨true,13623271382⟩⟩, ⟨⟨false,1428771512⟩,⟨false,1435287441⟩⟩,
        ⟨⟨true,153195280⟩,⟨true,152370279⟩⟩, ⟨⟨false,16462325⟩,⟨false,16565960⟩⟩,
        ⟨⟨true,1809883⟩,⟨true,1796599⟩⟩, ⟨⟨false,197548⟩,⟨false,199630⟩⟩,
        ⟨⟨true,22373⟩,⟨true,21658⟩⟩, ⟨⟨false,2236⟩,⟨false,2798⟩⟩, ⟨⟨true,564⟩,⟨true,26⟩⟩], [
        ⟨⟨false,14918494652215⟩,⟨false,14933191202417⟩⟩,
        ⟨⟨true,1354524186129⟩,⟨true,1351841215305⟩⟩,
        ⟨⟨false,133875961735⟩,⟨false,134257208603⟩⟩,
        ⟨⟨true,13750540905⟩,⟨true,13699801546⟩⟩, ⟨⟨false,1437040403⟩,⟨false,1443582351⟩⟩,
        ⟨⟨true,154101475⟩,⟨true,153272837⟩⟩, ⟨⟨false,16561663⟩,⟨false,16665778⟩⟩,
        ⟨⟨true,1820958⟩,⟨true,1807608⟩⟩, ⟨⟨false,198773⟩,⟨false,200865⟩⟩,
        ⟨⟨true,22513⟩,⟨true,21795⟩⟩, ⟨⟨false,2250⟩,⟨false,2811⟩⟩, ⟨⟨true,566⟩,⟨true,28⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14939108538762⟩,⟨false,14953818513698⟩⟩, [
        ⟨⟨false,14872212914496⟩,⟨false,14886951917992⟩⟩,
        ⟨⟨true,1346618833547⟩,⟨true,1343937249815⟩⟩,
        ⟨⟨false,133213382317⟩,⟨false,133593811142⟩⟩,
        ⟨⟨true,13670962603⟩,⟨true,13620383843⟩⟩, ⟨⟨false,1428922788⟩,⟨false,1435439642⟩⟩,
        ⟨⟨true,153187282⟩,⟨true,152362179⟩⟩, ⟨⟨false,16462728⟩,⟨false,16566416⟩⟩,
        ⟨⟨true,1809884⟩,⟨true,1796552⟩⟩, ⟨⟨false,197532⟩,⟨false,199662⟩⟩,
        ⟨⟨true,22389⟩,⟨true,21626⟩⟩, ⟨⟨false,2220⟩,⟨false,2830⟩⟩, ⟨⟨true,580⟩,⟨false,6⟩⟩], [
        ⟨⟨false,14939108538762⟩,⟨false,14953818513698⟩⟩,
        ⟨⟨true,1353462492830⟩,⟨true,1350777512321⟩⟩,
        ⟨⟨false,133931041039⟩,⟨false,134312467541⟩⟩,
        ⟨⟨true,13747662505⟩,⟨true,13696909974⟩⟩, ⟨⟨false,1437191894⟩,⟨false,1443734766⟩⟩,
        ⟨⟨true,154093467⟩,⟨true,153264725⟩⟩, ⟨⟨false,16562067⟩,⟨false,16666235⟩⟩,
        ⟨⟨true,1820959⟩,⟨true,1807561⟩⟩, ⟨⟨false,198757⟩,⟨false,200897⟩⟩,
        ⟨⟨true,22529⟩,⟨true,21763⟩⟩, ⟨⟨false,2234⟩,⟨false,2843⟩⟩, ⟨⟨true,582⟩,⟨false,4⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14950817033847⟩,⟨false,14965536655477⟩⟩, [
        ⟨⟨false,14883895003573⟩,⟨false,14898643692123⟩⟩,
        ⟨⟨true,1345836371909⟩,⟨true,1343153359695⟩⟩,
        ⟨⟨false,133266018633⟩,⟨false,133646601145⟩⟩,
        ⟨⟨true,13667406225⟩,⟨true,13616813169⟩⟩, ⟨⟨false,1429164115⟩,⟨false,1435682224⟩⟩,
        ⟨⟨true,153170858⟩,⟨true,152345606⟩⟩, ⟨⟨false,16463828⟩,⟨false,16567574⟩⟩,
        ⟨⟨true,1809832⟩,⟨true,1796449⟩⟩, ⟨⟨false,197516⟩,⟨false,199694⟩⟩,
        ⟨⟨true,22405⟩,⟨true,21594⟩⟩, ⟨⟨false,2204⟩,⟨false,2862⟩⟩, ⟨⟨true,596⟩,⟨false,38⟩⟩], [
        ⟨⟨false,14950817033847⟩,⟨false,14965536655477⟩⟩,
        ⟨⟨true,1352678247024⟩,⟨true,1349991838727⟩⟩,
        ⟨⟨false,133983798426⟩,⟨false,134365378711⟩⟩,
        ⟨⟨true,13744097874⟩,⟨true,13693331034⟩⟩, ⟨⟨false,1437433783⟩,⟨false,1443977911⟩⟩,
        ⟨⟨true,154077001⟩,⟨true,153248113⟩⟩, ⟨⟨false,16563171⟩,⟨false,16667395⟩⟩,
        ⟨⟨true,1820907⟩,⟨true,1807458⟩⟩, ⟨⟨false,198741⟩,⟨false,200929⟩⟩,
        ⟨⟨true,22545⟩,⟨true,21731⟩⟩, ⟨⟨false,2218⟩,⟨false,2875⟩⟩, ⟨⟨true,598⟩,⟨false,36⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14957407356506⟩,⟨false,14972133576389⟩⟩, [
        ⟨⟨false,14890462809540⟩,⟨false,14905218117745⟩⟩,
        ⟨⟨true,1345294282351⟩,⟨true,1342610260216⟩⟩,
        ⟨⟨false,133310890819⟩,⟨false,133691597378⟩⟩,
        ⟨⟨true,13663681107⟩,⟨true,13613074194⟩⟩, ⟨⟨false,1429474254⟩,⟨false,1435993832⟩⟩,
        ⟨⟨true,153144982⟩,⟨true,152319542⟩⟩, ⟨⟨false,16465973⟩,⟨false,16569781⟩⟩,
        ⟨⟨true,1809673⟩,⟨true,1796241⟩⟩, ⟨⟨false,197507⟩,⟨false,199733⟩⟩,
        ⟨⟨true,22421⟩,⟨true,21562⟩⟩, ⟨⟨false,2188⟩,⟨false,2894⟩⟩, ⟨⟨true,612⟩,⟨false,70⟩⟩], [
        ⟨⟨false,14957407356506⟩,⟨false,14972133576389⟩⟩,
        ⟨⟨true,1352134288148⟩,⟨true,1349446870028⟩⟩,
        ⟨⟨false,134028826246⟩,⟨false,134410530725⟩⟩,
        ⟨⟨true,13740359760⟩,⟨true,13689579037⟩⟩, ⟨⟨false,1437745011⟩,⟨false,1444290609⟩⟩,
        ⟨⟨true,154051034⟩,⟨true,153221956⟩⟩, ⟨⟨false,16565323⟩,⟨false,16669610⟩⟩,
        ⟨⟨true,1820747⟩,⟨true,1807249⟩⟩, ⟨⟨false,198732⟩,⟨false,200968⟩⟩,
        ⟨⟨true,22561⟩,⟨true,21699⟩⟩, ⟨⟨false,2202⟩,⟨false,2907⟩⟩, ⟨⟨true,614⟩,⟨false,68⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14961083366469⟩,⟨false,14975813935598⟩⟩, [
        ⟨⟨false,14894121080724⟩,⟨false,14908880747910⟩⟩,
        ⟨⟨true,1344935129071⟩,⟨true,1342250405717⟩⟩,
        ⟨⟨false,133346224073⟩,⟨false,133727027120⟩⟩,
        ⟨⟨true,13660197901⟩,⟨true,13609578527⟩⟩, ⟨⟨false,1429818342⟩,⟨false,1436339463⟩⟩,
        ⟨⟨true,153110940⟩,⟨true,152285276⟩⟩, ⟨⟨false,16469328⟩,⟨false,16573205⟩⟩,
        ⟨⟨true,1809361⟩,⟨true,1795878⟩⟩, ⟨⟨false,197516⟩,⟨false,199790⟩⟩,
        ⟨⟨true,22437⟩,⟨true,21530⟩⟩, ⟨⟨false,2172⟩,⟨false,2926⟩⟩, ⟨⟨true,628⟩,⟨false,102⟩⟩], [
        ⟨⟨false,14961083366469⟩,⟨false,14975813935598⟩⟩,
        ⟨⟨true,1351773386086⟩,⟨true,1349085266327⟩⟩,
        ⟨⟨false,134064332262⟩,⟨false,134446133410⟩⟩,
        ⟨⟨true,13736859452⟩,⟨true,13686066236⟩⟩, ⟨⟨false,1438090794⟩,⟨false,1444637942⟩⟩,
        ⟨⟨true,154016824⟩,⟨true,153187520⟩⟩, ⟨⟨false,16568695⟩,⟨false,16673050⟩⟩,
        ⟨⟨true,1820432⟩,⟨true,1806885⟩⟩, ⟨⟨false,198741⟩,⟨false,201025⟩⟩,
        ⟨⟨true,22577⟩,⟨true,21667⟩⟩, ⟨⟨false,2186⟩,⟨false,2939⟩⟩, ⟨⟨true,630⟩,⟨false,100⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14963115307414⟩,⟨false,14977848659751⟩⟩, [
        ⟨⟨false,14896139845224⟩,⟨false,14910902298293⟩⟩,
        ⟨⟨true,1344705204574⟩,⟨true,1342020004498⟩⟩,
        ⟨⟨false,133372451764⟩,⟨false,133753327725⟩⟩,
        ⟨⟨true,13657201455⟩,⟨true,13606571508⟩⟩, ⟨⟨false,1430161199⟩,⟨false,1436683822⟩⟩,
        ⟨⟨true,153071668⟩,⟨true,152245759⟩⟩, ⟨⟨false,16473814⟩,⟨false,16577767⟩⟩,
        ⟨⟨true,1808867⟩,⟨true,1795332⟩⟩, ⟨⟨false,197552⟩,⟨false,199875⟩⟩,
        ⟨⟨true,22453⟩,⟨true,21498⟩⟩, ⟨⟨false,2156⟩,⟨false,2958⟩⟩, ⟨⟨true,644⟩,⟨false,134⟩⟩], [
        ⟨⟨false,14963115307414⟩,⟨false,14977848659751⟩⟩,
        ⟨⟨true,1351541956180⟩,⟨true,1348853358919⟩⟩,
        ⟨⟨false,134090732216⟩,⟨false,134472606494⟩⟩,
        ⟨⟨true,13733843264⟩,⟨true,13683039439⟩⟩, ⟨⟨false,1438435917⟩,⟨false,1444984573⟩⟩,
        ⟨⟨true,153977291⟩,⟨true,153147741⟩⟩, ⟨⟨false,16573211⟩,⟨false,16677641⟩⟩,
        ⟨⟨true,1819933⟩,⟨true,1806337⟩⟩, ⟨⟨false,198778⟩,⟨false,201110⟩⟩,
        ⟨⟨true,22593⟩,⟨true,21635⟩⟩, ⟨⟨false,2170⟩,⟨false,2971⟩⟩, ⟨⟨true,646⟩,⟨false,132⟩⟩,
        ⟨⟨true,240⟩,⟨false,535⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,834450788937⟩,⟨true,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,834450788937⟩,⟨true,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z13B1
