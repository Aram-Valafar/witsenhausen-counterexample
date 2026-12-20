import Discharge.CalEarly.P3Z14D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z14B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z14D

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

private def midA : Iv := ⟨⟨false,22391622428989⟩,⟨false,22393661970928⟩⟩
private def halfA : Iv := ⟨⟨false,4006020551544⟩,⟨false,4006083953297⟩⟩
private def midB : Iv := ⟨⟨false,30584849104475⟩,⟨false,30585900576321⟩⟩
private def halfB : Iv := ⟨⟨false,4186154652095⟩,⟨false,4187206123941⟩⟩
private def midDiff : Iv := ⟨⟨true,8193226675488⟩,⟨true,8192238605390⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133146266747⟩,⟨true,4133094025478⟩⟩,
    ⟨⟨false,131915932833⟩,⟨false,131916862391⟩⟩, ⟨⟨false,1166682376⟩,⟨false,1166773308⟩⟩,
    ⟨⟨true,13629949⟩,⟨true,13629814⟩⟩, ⟨⟨true,1035402⟩,⟨true,1035310⟩⟩,
    ⟨⟨false,10998⟩,⟨false,11002⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133090770820⟩,⟨false,4133149557463⟩⟩,
    ⟨⟨false,133258936661⟩,⟨false,133294968287⟩⟩, ⟨⟨false,1482668221⟩,⟨false,1483341860⟩⟩,
    ⟨⟨true,12937057⟩,⟨true,12924128⟩⟩, ⟨⟨true,1358069⟩,⟨true,1356772⟩⟩,
    ⟨⟨false,6228⟩,⟨false,6251⟩⟩, ⟨⟨false,2133⟩,⟨false,2140⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1764978691567⟩,⟨false,1765556263767⟩⟩, [
        ⟨⟨false,1753921458661⟩,⟨false,1754504240423⟩⟩,
        ⟨⟨true,196568461242⟩,⟨true,196413115234⟩⟩,
        ⟨⟨false,22025633183⟩,⟨false,22053380233⟩⟩, ⟨⟨true,2477613343⟩,⟨true,2473312442⟩⟩,
        ⟨⟨false,278109858⟩,⟨false,278729640⟩⟩, ⟨⟨true,31399124⟩,⟨true,31313652⟩⟩,
        ⟨⟨false,3530385⟩,⟨false,3541855⟩⟩, ⟨⟨true,400062⟩,⟨true,398527⟩⟩,
        ⟨⟨false,45032⟩,⟨false,45260⟩⟩, ⟨⟨true,5144⟩,⟨true,5076⟩⟩,
        ⟨⟨false,555⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1764978691567⟩,⟨false,1765556263767⟩⟩,
        ⟨⟨true,197810125353⟩,⟨true,197654768979⟩⟩,
        ⟨⟨false,22165251181⟩,⟨false,22193067759⟩⟩, ⟨⟨true,2493349387⟩,⟨true,2489032805⟩⟩,
        ⟨⟨false,279882230⟩,⟨false,280504694⟩⟩, ⟨⟨true,31599613⟩,⟨true,31513739⟩⟩,
        ⟨⟨false,3553002⟩,⟨false,3564528⟩⟩, ⟨⟨true,402631⟩,⟨true,401089⟩⟩,
        ⟨⟨false,45322⟩,⟨false,45550⟩⟩, ⟨⟨true,5177⟩,⟨true,5109⟩⟩,
        ⟨⟨false,557⟩,⟨false,608⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3056001755133⟩,⟨false,3056952820745⟩⟩, [
        ⟨⟨false,3038808720637⟩,⟨false,3039768808964⟩⟩,
        ⟨⟨true,321912925373⟩,⟨true,321654870064⟩⟩,
        ⟨⟨false,34255710909⟩,⟨false,34300089348⟩⟩, ⟨⟨true,3676359129⟩,⟨true,3669769217⟩⟩,
        ⟨⟨false,395367908⟩,⟨false,396278522⟩⟩, ⟨⟨true,42946485⟩,⟨true,42825749⟩⟩,
        ⟨⟨false,4662564⟩,⟨false,4678203⟩⟩, ⟨⟨true,512094⟩,⟨true,510046⟩⟩,
        ⟨⟨false,56016⟩,⟨false,56342⟩⟩, ⟨⟨true,6262⟩,⟨true,6141⟩⟩,
        ⟨⟨false,638⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3056001755133⟩,⟨false,3056952820745⟩⟩,
        ⟨⟨true,323754813233⟩,⟨true,323496787987⟩⟩,
        ⟨⟨false,34454157909⟩,⟨false,34498635293⟩⟩, ⟨⟨true,3697877150⟩,⟨true,3691265314⟩⟩,
        ⟨⟨false,397708314⟩,⟨false,398622565⟩⟩, ⟨⟨true,43203066⟩,⟨true,43081793⟩⟩,
        ⟨⟨false,4690700⟩,⟨false,4706413⟩⟩, ⟨⟨true,515210⟩,⟨true,513158⟩⟩,
        ⟨⟨false,56361⟩,⟨false,56686⟩⟩, ⟨⟨true,6299⟩,⟨true,6177⟩⟩,
        ⟨⟨false,641⟩,⟨false,741⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3992544739007⟩,⟨false,3993731258153⟩⟩, [
        ⟨⟨false,3972127738257⟩,⟨false,3973325894948⟩⟩,
        ⟨⟨true,399344714003⟩,⟨true,399019061319⟩⟩,
        ⟨⟨false,40684960216⟩,⟨false,40739050514⟩⟩, ⟨⟨true,4213162819⟩,⟨true,4205412839⟩⟩,
        ⟨⟨false,440105116⟩,⟨false,441142782⟩⟩, ⟨⟨true,46705304⟩,⟨true,46571311⟩⟩,
        ⟨⟨false,4976891⟩,⟨false,4993895⟩⟩, ⟨⟨true,538685⟩,⟨true,536473⟩⟩,
        ⟨⟨false,58222⟩,⟨false,58608⟩⟩, ⟨⟨true,6474⟩,⟨true,6304⟩⟩,
        ⟨⟨false,629⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3992544739007⟩,⟨false,3993731258153⟩⟩,
        ⟨⟨true,401455162463⟩,⟨true,401129581197⟩⟩,
        ⟨⟨false,40905841144⟩,⟨false,40960042075⟩⟩, ⟨⟨true,4236561390⟩,⟨true,4228787206⟩⟩,
        ⟨⟨false,442603152⟩,⟨false,443644759⟩⟩, ⟨⟨true,46975184⟩,⟨true,46840612⟩⟩,
        ⟨⟨false,5006146⟩,⟨false,5023226⟩⟩, ⟨⟨true,541896⟩,⟨true,539679⟩⟩,
        ⟨⟨false,58575⟩,⟨false,58959⟩⟩, ⟨⟨true,6513⟩,⟨true,6340⟩⟩,
        ⟨⟨false,632⟩,⟨false,781⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4666328605126⟩,⟨false,4667659017862⟩⟩, [
        ⟨⟨false,4644336377535⟩,⟨false,4645680106090⟩⟩,
        ⟨⟨true,445261314252⟩,⟨true,444891246244⟩⟩,
        ⟨⟨false,43827256224⟩,⟨false,43886832668⟩⟩, ⟨⟨true,4429769688⟩,⟨true,4421468788⟩⟩,
        ⟨⟨false,455014830⟩,⟨false,456102918⟩⟩, ⟨⟨true,47742255⟩,⟨true,47603851⟩⟩,
        ⟨⟨false,5048628⟩,⟨false,5066035⟩⟩, ⟨⟨true,543741⟩,⟨true,541456⟩⟩,
        ⟨⟨false,58547⟩,⟨false,58983⟩⟩, ⟨⟨true,6523⟩,⟨true,6304⟩⟩,
        ⟨⟨false,613⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4666328605126⟩,⟨false,4667659017862⟩⟩,
        ⟨⟨true,447480043878⟩,⟨true,447110075126⟩⟩,
        ⟨⟨false,44055611448⟩,⟨false,44115302837⟩⟩, ⟨⟨true,4453686626⟩,⟨true,4445360785⟩⟩,
        ⟨⟨false,457548832⟩,⟨false,458640955⟩⟩, ⟨⟨true,48014651⟩,⟨true,47875660⟩⟩,
        ⟨⟨false,5078060⟩,⟨false,5095541⟩⟩, ⟨⟨true,546965⟩,⟨true,544671⟩⟩,
        ⟨⟨false,58902⟩,⟨false,59335⟩⟩, ⟨⟨true,6562⟩,⟨true,6340⟩⟩,
        ⟨⟨false,616⟩,⟨false,813⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5147071283353⟩,⟨false,5148486191656⟩⟩, [
        ⟨⟨false,5124385436109⟩,⟨false,5125814655061⟩⟩,
        ⟨⟨true,470983646816⟩,⟨true,470584373069⟩⟩,
        ⟨⟨false,45210999232⟩,⟨false,45273530405⟩⟩, ⟨⟨true,4504984175⟩,⟨true,4496445266⟩⟩,
        ⟨⟨false,459101148⟩,⟨false,460206656⟩⟩, ⟨⟨true,47967440⟩,⟨true,47827800⟩⟩,
        ⟨⟨false,5060951⟩,⟨false,5078473⟩⟩, ⟨⟨true,544452⟩,⟨true,542116⟩⟩,
        ⟨⟨false,58561⟩,⟨false,59045⟩⟩, ⟨⟨true,6555⟩,⟨true,6288⟩⟩,
        ⟨⟨false,597⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5147071283353⟩,⟨false,5148486191656⟩⟩,
        ⟨⟨true,473239945021⟩,⟨true,472840784956⟩⟩,
        ⟨⟨false,45441402791⟩,⟨false,45504050361⟩⟩, ⟨⟨true,4529013588⟩,⟨true,4520449528⟩⟩,
        ⟨⟨false,461641340⟩,⟨false,462750896⟩⟩, ⟨⟨true,48240177⟩,⟨true,48099952⟩⟩,
        ⟨⟨false,5090403⟩,⟨false,5107998⟩⟩, ⟨⟨true,547678⟩,⟨true,545333⟩⟩,
        ⟨⟨false,58916⟩,⟨false,59397⟩⟩, ⟨⟨true,6594⟩,⟨true,6324⟩⟩,
        ⟨⟨false,600⟩,⟨false,845⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5487247484810⟩,⟨false,5488709339842⟩⟩, [
        ⟨⟨false,5464302830803⟩,⟨false,5465779524181⟩⟩,
        ⟨⟨true,484169469631⟩,⟨true,483750914099⟩⟩,
        ⟨⟨false,45727142072⟩,⟨false,45791147956⟩⟩, ⟨⟨true,4525537720⟩,⟨true,4516910421⟩⟩,
        ⟨⟨false,459921310⟩,⟨false,461031647⟩⟩, ⟨⟨true,48000903⟩,⟨true,47860981⟩⟩,
        ⟨⟨false,5062285⟩,⟨false,5079865⟩⟩, ⟨⟨true,544531⟩,⟨true,542147⟩⟩,
        ⟨⟨false,58545⟩,⟨false,59077⟩⟩, ⟨⟨true,6587⟩,⟨true,6272⟩⟩,
        ⟨⟨false,581⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5487247484810⟩,⟨false,5488709339842⟩⟩,
        ⟨⟨true,486436023871⟩,⟨true,486017587601⟩⟩,
        ⟨⟨false,45957956882⟩,⟨false,46022079576⟩⟩, ⟨⟨true,4549583821⟩,⟨true,4540931326⟩⟩,
        ⟨⟨false,462462182⟩,⟨false,463576568⟩⟩, ⟨⟨true,48273665⟩,⟨true,48133164⟩⟩,
        ⟨⟨false,5091739⟩,⟨false,5109391⟩⟩, ⟨⟨true,547757⟩,⟨true,545364⟩⟩,
        ⟨⟨false,58900⟩,⟨false,59429⟩⟩, ⟨⟨true,6626⟩,⟨true,6308⟩⟩,
        ⟨⟨false,584⟩,⟨false,877⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5725970533936⟩,⟨false,5727456332985⟩⟩, [
        ⟨⟨false,5702955376278⟩,⟨false,5704456243125⟩⟩,
        ⟨⟨true,489881173874⟩,⟨true,489449793879⟩⟩,
        ⟨⟨false,45867578955⟩,⟨false,45932220369⟩⟩, ⟨⟨true,4529121341⟩,⟨true,4520469371⟩⟩,
        ⟨⟨false,460013696⟩,⟨false,461124938⟩⟩, ⟨⟨true,48003401⟩,⟨true,47863409⟩⟩,
        ⟨⟨false,5062327⟩,⟨false,5079956⟩⟩, ⟨⟨true,544563⟩,⟨true,542131⟩⟩,
        ⟨⟨false,58529⟩,⟨false,59109⟩⟩, ⟨⟨true,6619⟩,⟨true,6256⟩⟩,
        ⟨⟨false,565⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5725970533936⟩,⟨false,5727456332985⟩⟩,
        ⟨⟨true,492149513429⟩,⟨true,491718253953⟩⟩,
        ⟨⟨false,46098440147⟩,⟨false,46163198464⟩⟩, ⟨⟨true,4553168679⟩,⟨true,4544491505⟩⟩,
        ⟨⟨false,462554601⟩,⟨false,463669891⟩⟩, ⟨⟨true,48276163⟩,⟨true,48135593⟩⟩,
        ⟨⟨false,5091781⟩,⟨false,5109482⟩⟩, ⟨⟨true,547789⟩,⟨true,545348⟩⟩,
        ⟨⟨false,58884⟩,⟨false,59461⟩⟩, ⟨⟨true,6658⟩,⟨true,6292⟩⟩,
        ⟨⟨false,568⟩,⟨false,909⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5892114263290⟩,⟨false,5893610469631⟩⟩, [
        ⟨⟨false,5869090841578⟩,⟨false,5870602169581⟩⟩,
        ⟨⟨true,491377864510⟩,⟨true,490937865276⟩⟩,
        ⟨⟨false,45883962897⟩,⟨false,45948783647⟩⟩, ⟨⟨true,4529324381⟩,⟨true,4520669118⟩⟩,
        ⟨⟨false,460016260⟩,⟨false,461127595⟩⟩, ⟨⟨true,48003464⟩,⟨true,47863423⟩⟩,
        ⟨⟨false,5062311⟩,⟨false,5079988⟩⟩, ⟨⟨true,544595⟩,⟨true,542115⟩⟩,
        ⟨⟨false,58513⟩,⟨false,59141⟩⟩, ⟨⟨true,6651⟩,⟨true,6240⟩⟩,
        ⟨⟨false,549⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5892114263290⟩,⟨false,5893610469631⟩⟩,
        ⟨⟨true,493646304773⟩,⟨true,493206426040⟩⟩,
        ⟨⟨false,46114825387⟩,⟨false,46179763052⟩⟩, ⟨⟨true,4553371737⟩,⟨true,4544691269⟩⟩,
        ⟨⟨false,462557165⟩,⟨false,463672550⟩⟩, ⟨⟨true,48276226⟩,⟨true,48135607⟩⟩,
        ⟨⟨false,5091765⟩,⟨false,5109514⟩⟩, ⟨⟨true,547821⟩,⟨true,545332⟩⟩,
        ⟨⟨false,58868⟩,⟨false,59493⟩⟩, ⟨⟨true,6690⟩,⟨true,6276⟩⟩,
        ⟨⟨false,552⟩,⟨false,941⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6006788179375⟩,⟨false,6008291526962⟩⟩, [
        ⟨⟨false,5983761607184⟩,⟨false,5985280104064⟩⟩,
        ⟨⟨true,490692006713⟩,⟨true,490246128339⟩⟩,
        ⟨⟨false,45890196260⟩,⟨false,45955096622⟩⟩, ⟨⟨true,4529260431⟩,⟨true,4520603955⟩⟩,
        ⟨⟨false,460016947⟩,⟨false,461128340⟩⟩, ⟨⟨true,48003477⟩,⟨true,47863388⟩⟩,
        ⟨⟨false,5062295⟩,⟨false,5080020⟩⟩, ⟨⟨true,544612⟩,⟨true,542084⟩⟩,
        ⟨⟨false,58497⟩,⟨false,59173⟩⟩, ⟨⟨true,6668⟩,⟨true,6209⟩⟩,
        ⟨⟨false,533⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6006788179375⟩,⟨false,6008291526962⟩⟩,
        ⟨⟨true,492960414557⟩,⟨true,492514656962⟩⟩,
        ⟨⟨false,46121059104⟩,⟨false,46186076385⟩⟩, ⟨⟨true,4553307784⟩,⟨true,4544626101⟩⟩,
        ⟨⟨false,462557852⟩,⟨false,463673295⟩⟩, ⟨⟨true,48276239⟩,⟨true,48135572⟩⟩,
        ⟨⟨false,5091749⟩,⟨false,5109546⟩⟩, ⟨⟨true,547838⟩,⟨true,545301⟩⟩,
        ⟨⟨false,58852⟩,⟨false,59525⟩⟩, ⟨⟨true,6707⟩,⟨true,6245⟩⟩,
        ⟨⟨false,536⟩,⟨false,973⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6085281973643⟩,⟨false,6086793504520⟩⟩, [
        ⟨⟨false,6062237216119⟩,⟨false,6063763974039⟩⟩,
        ⟨⟨true,489041110795⟩,⟨true,488591156914⟩⟩,
        ⟨⟨false,45926402949⟩,⟨false,45991466034⟩⟩, ⟨⟨true,4528436028⟩,⟨true,4519773851⟩⟩,
        ⟨⟨false,460036336⟩,⟨false,461147932⟩⟩, ⟨⟨true,48003032⟩,⟨true,47862890⟩⟩,
        ⟨⟨false,5062285⟩,⟨false,5080058⟩⟩, ⟨⟨true,544628⟩,⟨true,542052⟩⟩,
        ⟨⟨false,58481⟩,⟨false,59205⟩⟩, ⟨⟨true,6684⟩,⟨true,6177⟩⟩,
        ⟨⟨false,517⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6085281973643⟩,⟨false,6086793504520⟩⟩,
        ⟨⟨true,491309104434⟩,⟨true,490859272373⟩⟩,
        ⟨⟨false,46157275541⟩,⟨false,46222455542⟩⟩, ⟨⟨true,4552483146⟩,⟨true,4543795761⟩⟩,
        ⟨⟨false,462577245⟩,⟨false,463692896⟩⟩, ⟨⟨true,48275794⟩,⟨true,48135074⟩⟩,
        ⟨⟨false,5091739⟩,⟨false,5109584⟩⟩, ⟨⟨true,547854⟩,⟨true,545269⟩⟩,
        ⟨⟨false,58836⟩,⟨false,59557⟩⟩, ⟨⟨true,6723⟩,⟨true,6213⟩⟩,
        ⟨⟨false,520⟩,⟨false,1005⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6138566991823⟩,⟨false,6140086331305⟩⟩, [
        ⟨⟨false,6115486812531⟩,⟨false,6117021469750⟩⟩,
        ⟨⟨true,487115677991⟩,⟨true,486662861139⟩⟩,
        ⟨⟨false,45997033030⟩,⟨false,46062291993⟩⟩, ⟨⟨true,4525808641⟩,⟨true,4517135769⟩⟩,
        ⟨⟨false,460135362⟩,⟨false,461247547⟩⟩, ⟨⟨true,47999272⟩,⟨true,47859060⟩⟩,
        ⟨⟨false,5062406⟩,⟨false,5080228⟩⟩, ⟨⟨true,544644⟩,⟨true,542020⟩⟩,
        ⟨⟨false,58465⟩,⟨false,59237⟩⟩, ⟨⟨true,6700⟩,⟨true,6145⟩⟩,
        ⟨⟨false,501⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6138566991823⟩,⟨false,6140086331305⟩⟩,
        ⟨⟨true,489382353959⟩,⟨true,488929660591⟩⟩,
        ⟨⟨false,46227955306⟩,⟨false,46293331174⟩⟩, ⟨⟨true,4549853861⟩,⟨true,4541155780⟩⟩,
        ⟨⟨false,462676346⟩,⟨false,463792585⟩⟩, ⟨⟨true,48272034⟩,⟨true,48131240⟩⟩,
        ⟨⟨false,5091860⟩,⟨false,5109755⟩⟩, ⟨⟨true,547870⟩,⟨true,545237⟩⟩,
        ⟨⟨false,58820⟩,⟨false,59589⟩⟩, ⟨⟨true,6739⟩,⟨true,6181⟩⟩,
        ⟨⟨false,504⟩,⟨false,1037⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6174440514867⟩,⟨false,6175966639642⟩⟩, [
        ⟨⟨false,6151312646932⟩,⟨false,6152854173418⟩⟩,
        ⟨⟨true,485276194249⟩,⟨true,484821343115⟩⟩,
        ⟨⟨false,46092163649⟩,⟨false,46157617747⟩⟩, ⟨⟨true,4520853477⟩,⟨true,4512166026⟩⟩,
        ⟨⟨false,460395263⟩,⟨false,461508485⟩⟩, ⟨⟨true,47985570⟩,⟨true,47845245⟩⟩,
        ⟨⟨false,5063112⟩,⟨false,5080986⟩⟩, ⟨⟨true,544629⟩,⟨true,541957⟩⟩,
        ⟨⟨false,58449⟩,⟨false,59269⟩⟩, ⟨⟨true,6716⟩,⟨true,6113⟩⟩,
        ⟨⟨false,485⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6174440514867⟩,⟨false,6175966639642⟩⟩,
        ⟨⟨true,487540386311⟩,⟨true,487085660583⟩⟩,
        ⟨⟨false,46323216221⟩,⟨false,46388787237⟩⟩, ⟨⟨true,4544891812⟩,⟨true,4536179155⟩⟩,
        ⟨⟨false,462936613⟩,⟨false,464053890⟩⟩, ⟨⟨true,48258310⟩,⟨true,48117404⟩⟩,
        ⟨⟨false,5092568⟩,⟨false,5110513⟩⟩, ⟨⟨true,547855⟩,⟨true,545174⟩⟩,
        ⟨⟨false,58804⟩,⟨false,59621⟩⟩, ⟨⟨true,6755⟩,⟨true,6149⟩⟩,
        ⟨⟨false,488⟩,⟨false,1069⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6198392529923⟩,⟨false,6199924212920⟩⟩, [
        ⟨⟨false,6175211299251⟩,⟨false,6176758452819⟩⟩,
        ⟨⟨true,483684640426⟩,⟨true,483228331390⟩⟩,
        ⟨⟨false,46198610985⟩,⟨false,46264241936⟩⟩, ⟨⟨true,4513703108⟩,⟨true,4504998685⟩⟩,
        ⟨⟨false,460877620⟩,⟨false,461992354⟩⟩, ⟨⟨true,47952913⟩,⟨true,47812418⟩⟩,
        ⟨⟨false,5065312⟩,⟨false,5083243⟩⟩, ⟨⟨true,544502⟩,⟨true,541781⟩⟩,
        ⟨⟨false,58435⟩,⟨false,59303⟩⟩, ⟨⟨true,6732⟩,⟨true,6081⟩⟩,
        ⟨⟨false,469⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6198392529923⟩,⟨false,6199924212920⟩⟩,
        ⟨⟨true,485945248053⟩,⟨true,485489066254⟩⟩,
        ⟨⟨false,46429905371⟩,⟨false,46495653281⟩⟩, ⟨⟨true,4537725059⟩,⟨true,4528995418⟩⟩,
        ⟨⟨false,463420086⟩,⟨false,464538875⟩⟩, ⟨⟨true,48225577⟩,⟨true,48084504⟩⟩,
        ⟨⟨false,5094772⟩,⟨false,5112775⟩⟩, ⟨⟨true,547727⟩,⟨true,544997⟩⟩,
        ⟨⟨false,58790⟩,⟨false,59655⟩⟩, ⟨⟨true,6771⟩,⟨true,6117⟩⟩,
        ⟨⟨false,472⟩,⟨false,1101⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6214252749529⟩,⟨false,6215788798524⟩⟩, [
        ⟨⟨false,6191018186744⟩,⟨false,6192569758204⟩⟩,
        ⟨⟨true,482389898762⟩,⟨true,481932530301⟩⟩,
        ⟨⟨false,46304966071⟩,⟨false,46370748704⟩⟩, ⟨⟨true,4504941400⟩,⟨true,4496219274⟩⟩,
        ⟨⟨false,461601496⟩,⟨false,462718130⟩⟩, ⟨⟨true,47892960⟩,⟨true,47752228⟩⟩,
        ⟨⟨false,5070271⟩,⟨false,5088268⟩⟩, ⟨⟨true,544110⟩,⟨true,541340⟩⟩,
        ⟨⟨false,58446⟩,⟨false,59362⟩⟩, ⟨⟨true,6748⟩,⟨true,6049⟩⟩,
        ⟨⟨false,453⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6214252749529⟩,⟨false,6215788798524⟩⟩,
        ⟨⟨true,484646112756⟩,⟨true,484188873205⟩⟩,
        ⟨⟨false,46536623454⟩,⟨false,46602523129⟩⟩, ⟨⟨true,4528933273⟩,⟨true,4520185909⟩⟩,
        ⟨⟨false,464146462⟩,⟨false,465267153⟩⟩, ⟨⟨true,48165414⟩,⟨true,48024103⟩⟩,
        ⟨⟨false,5099750⟩,⟨false,5117818⟩⟩, ⟨⟨true,547334⟩,⟨true,544556⟩⟩,
        ⟨⟨false,58801⟩,⟨false,59715⟩⟩, ⟨⟨true,6787⟩,⟨true,6085⟩⟩,
        ⟨⟨false,456⟩,⟨false,1133⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6224668137453⟩,⟨false,6226207507018⟩⟩, [
        ⟨⟨false,6201384251884⟩,⟨false,6202939180412⟩⟩,
        ⟨⟨true,481381425666⟩,⟨true,480923273176⟩⟩,
        ⟨⟨false,46403276773⟩,⟨false,46469184847⟩⟩, ⟨⟨true,4495337858⟩,⟨true,4486598590⟩⟩,
        ⟨⟨false,462541559⟩,⟨false,463660348⟩⟩, ⟨⟨true,47800771⟩,⟨true,47659741⟩⟩,
        ⟨⟨false,5079311⟩,⟨false,5097385⟩⟩, ⟨⟨true,543241⟩,⟨true,540421⟩⟩,
        ⟨⟨false,58509⟩,⟨false,59475⟩⟩, ⟨⟨true,6764⟩,⟨true,6017⟩⟩,
        ⟨⟨false,437⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6224668137453⟩,⟨false,6226207507018⟩⟩,
        ⟨⟨true,483632821430⟩,⟨true,483174799079⟩⟩,
        ⟨⟨false,46635405797⟩,⟨false,46701431044⟩⟩, ⟨⟨true,4519283471⟩,⟨true,4510518927⟩⟩,
        ⟨⟨false,465091072⟩,⟨false,466213925⟩⟩, ⟨⟨true,48072779⟩,⟨true,47931166⟩⟩,
        ⟨⟨false,5108834⟩,⟨false,5126977⟩⟩, ⟨⟨true,546461⟩,⟨true,543632⟩⟩,
        ⟨⟨false,58866⟩,⟨false,59828⟩⟩, ⟨⟨true,6803⟩,⟨true,6053⟩⟩,
        ⟨⟨false,440⟩,⟨false,1165⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6231451434197⟩,⟨false,6232993263782⟩⟩, [
        ⟨⟨false,6208124484898⟩,⟨false,6209681897442⟩⟩,
        ⟨⟨true,480621640837⟩,⟨true,480162910601⟩⟩,
        ⟨⟨false,46489054311⟩,⟨false,46555063324⟩⟩, ⟨⟨true,4485638935⟩,⟨true,4476883926⟩⟩,
        ⟨⟨false,463639909⟩,⟨false,464760998⟩⟩, ⟨⟨true,47676213⟩,⟨true,47534829⟩⟩,
        ⟨⟨false,5093438⟩,⟨false,5111603⟩⟩, ⟨⟨true,541655⟩,⟨true,538780⟩⟩,
        ⟨⟨false,58670⟩,⟨false,59684⟩⟩, ⟨⟨true,6767⟩,⟨true,5972⟩⟩,
        ⟨⟨false,421⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6231451434197⟩,⟨false,6232993263782⟩⟩,
        ⟨⟨true,482868167240⟩,⟨true,482409567822⟩⟩,
        ⟨⟨false,46721734768⟩,⟨false,46787861137⟩⟩, ⟨⟨true,4509522004⟩,⟨true,4500741669⟩⟩,
        ⟨⟨false,466196530⟩,⟨false,467321690⟩⟩, ⟨⟨true,47947415⟩,⟨true,47805446⟩⟩,
        ⟨⟨false,5123052⟩,⟨false,5141288⟩⟩, ⟨⟨true,544864⟩,⟨true,541983⟩⟩,
        ⟨⟨false,59028⟩,⟨false,60038⟩⟩, ⟨⟨true,6806⟩,⟨true,6008⟩⟩,
        ⟨⟨false,424⟩,⟨false,1197⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5699964456043⟩,⟨false,5706851180686⟩⟩, [
        ⟨⟨false,5663496434119⟩,⟨false,5670390394966⟩⟩,
        ⟨⟨true,642046387339⟩,⟨true,640759271551⟩⟩,
        ⟨⟨false,72591972123⟩,⟨false,72796009898⟩⟩, ⟨⟨true,8264767620⟩,⟨true,8234928910⟩⟩,
        ⟨⟨false,935409912⟩,⟨false,939569607⟩⟩, ⟨⟨true,106953526⟩,⟨true,106391612⟩⟩,
        ⟨⟨false,12116228⟩,⟨false,12190492⟩⟩, ⟨⟨true,1391241⟩,⟨true,1381559⟩⟩,
        ⟨⟨false,157712⟩,⟨false,158989⟩⟩, ⟨⟨true,18206⟩,⟨true,18011⟩⟩,
        ⟨⟨false,2038⟩,⟨false,2109⟩⟩, ⟨⟨true,263⟩,⟨true,210⟩⟩], [
        ⟨⟨false,5699964456043⟩,⟨false,5706851180686⟩⟩,
        ⟨⟨true,646185935637⟩,⟨true,644896285713⟩⟩,
        ⟨⟨false,73061901595⟩,⟨false,73266613268⟩⟩, ⟨⟨true,8318338009⟩,⟨true,8288378173⟩⟩,
        ⟨⟨false,941496948⟩,⟨false,945675569⟩⟩, ⟨⟨true,107650370⟩,⟨true,107085699⟩⟩,
        ⟨⟨false,12195469⟩,⟨false,12270122⟩⟩, ⟨⟨true,1400352⟩,⟨true,1390616⟩⟩,
        ⟨⟨false,158751⟩,⟨false,160033⟩⟩, ⟨⟨true,18327⟩,⟨true,18130⟩⟩,
        ⟨⟨false,2048⟩,⟨false,2123⟩⟩, ⟨⟨true,265⟩,⟨true,212⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9277626346848⟩,⟨false,9288304401916⟩⟩, [
        ⟨⟨false,9223749535718⟩,⟨false,9234442875363⟩⟩,
        ⟨⟨true,993769899050⟩,⟨true,991804540476⟩⟩,
        ⟨⟨false,107267434318⟩,⟨false,107568932280⟩⟩,
        ⟨⟨true,11708694012⟩,⟨true,11666149296⟩⟩, ⟨⟨false,1275529040⟩,⟨false,1281256529⟩⟩,
        ⟨⟨true,140912334⟩,⟨true,140163625⟩⟩, ⟨⟨false,15475233⟩,⟨false,15571252⟩⟩,
        ⟨⟨true,1728384⟩,⟨true,1716185⟩⟩, ⟨⟨false,191089⟩,⟨false,192679⟩⟩,
        ⟨⟨true,21599⟩,⟨true,21325⟩⟩, ⟨⟨false,2346⟩,⟨false,2473⟩⟩, ⟨⟨true,323⟩,⟨true,217⟩⟩], [
        ⟨⟨false,9277626346848⟩,⟨false,9288304401916⟩⟩,
        ⟨⟨true,999632840838⟩,⟨true,997664209782⟩⟩,
        ⟨⟨false,107908123051⟩,⟨false,108210522550⟩⟩,
        ⟨⟨true,11779258204⟩,⟨true,11736554187⟩⟩, ⟨⟨false,1283302526⟩,⟨false,1289054312⟩⟩,
        ⟨⟨true,141777885⟩,⟨true,141025726⟩⟩, ⟨⟨false,15571243⟩,⟨false,15667729⟩⟩,
        ⟨⟨true,1739183⟩,⟨true,1726917⟩⟩, ⟨⟨false,192294⟩,⟨false,193891⟩⟩,
        ⟨⟨true,21737⟩,⟨true,21463⟩⟩, ⟨⟨false,2360⟩,⟨false,2489⟩⟩, ⟨⟨true,325⟩,⟨true,219⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11502953247893⟩,⟨false,11515659281215⟩⟩, [
        ⟨⟨false,11441209684635⟩,⟨false,11453937053816⟩⟩,
        ⟨⟨true,1180336439427⟩,⟨true,1178020340224⟩⟩,
        ⟨⟨false,122944334841⟩,⟨false,123290795449⟩⟩,
        ⟨⟨true,13036845377⟩,⟨true,12989178908⟩⟩, ⟨⟨false,1387453381⟩,⟨false,1393728561⟩⟩,
        ⟨⟨true,150459470⟩,⟨true,149654407⟩⟩, ⟨⟨false,16281855⟩,⟨false,16383552⟩⟩,
        ⟨⟨true,1797667⟩,⟨true,1784880⟩⟩, ⟨⟨false,196932⟩,⟨false,198619⟩⟩,
        ⟨⟨true,22132⟩,⟨true,21801⟩⟩, ⟨⟨false,2363⟩,⟨false,2541⟩⟩, ⟨⟨true,355⟩,⟨true,201⟩⟩], [
        ⟨⟨false,11502953247893⟩,⟨false,11515659281215⟩⟩,
        ⟨⟨true,1186863444148⟩,⟨true,1184543917581⟩⟩,
        ⟨⟨false,123641188625⟩,⟨false,123988621197⟩⟩,
        ⟨⟨true,13112183126⟩,⟨true,13064346440⟩⟩, ⟨⟨false,1395631653⟩,⟨false,1401932488⟩⟩,
        ⟨⟨true,151359654⟩,⟨true,150550992⟩⟩, ⟨⟨false,16380808⟩,⟨false,16482989⟩⟩,
        ⟨⟨true,1808721⟩,⟨true,1795862⟩⟩, ⟨⟨false,198161⟩,⟨false,199854⟩⟩,
        ⟨⟨true,22273⟩,⟨true,21940⟩⟩, ⟨⟨false,2378⟩,⟨false,2557⟩⟩, ⟨⟨true,357⟩,⟨true,203⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12874642435976⟩,⟨false,12888395050274⟩⟩, [
        ⟨⟨false,12809593150502⟩,⟨false,12823370907756⟩⟩,
        ⟨⟨true,1275297628769⟩,⟨true,1272802973070⟩⟩,
        ⟨⟨false,129533929487⟩,⟨false,129900330312⟩⟩,
        ⟨⟨true,13498567532⟩,⟨true,13448972464⟩⟩, ⟨⟨false,1419649289⟩,⟨false,1426098022⟩⟩,
        ⟨⟨true,152736621⟩,⟨true,151916575⟩⟩, ⟨⟨false,16441315⟩,⟨false,16544299⟩⟩,
        ⟨⟨true,1809065⟩,⟨true,1796140⟩⟩, ⟨⟨false,197709⟩,⟨false,199451⟩⟩,
        ⟨⟨true,22214⟩,⟨true,21834⟩⟩, ⟨⟨false,2347⟩,⟨false,2573⟩⟩, ⟨⟨true,387⟩,⟨true,185⟩⟩], [
        ⟨⟨false,12874642435976⟩,⟨false,12888395050274⟩⟩,
        ⟨⟨true,1282055298040⟩,⟨true,1279557210785⟩⟩,
        ⟨⟨false,130246934796⟩,⟨false,130614327184⟩⟩,
        ⟨⟨true,13575042899⟩,⟨true,13525274861⟩⟩, ⟨⟨false,1427907565⟩,⟨false,1434382245⟩⟩,
        ⟨⟨true,153642492⟩,⟨true,152818815⟩⟩, ⟨⟨false,16540665⟩,⟨false,16644141⟩⟩,
        ⟨⟨true,1820148⟩,⟨true,1807152⟩⟩, ⟨⟨false,198939⟩,⟨false,200687⟩⟩,
        ⟨⟨true,22355⟩,⟨true,21973⟩⟩, ⟨⟨false,2362⟩,⟨false,2589⟩⟩, ⟨⟨true,389⟩,⟨true,187⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13712528536559⟩,⟨false,13726796226853⟩⟩, [
        ⟨⟨false,13646226543865⟩,⟨false,13660521453485⟩⟩,
        ⟨⟨true,1320957720562⟩,⟨true,1318373415861⟩⟩,
        ⟨⟨false,132031164686⟩,⟨false,132405945492⟩⟩,
        ⟨⟨true,13636877490⟩,⟨true,13586623877⟩⟩, ⟨⟨false,1427279723⟩,⟨false,1433776198⟩⟩,
        ⟨⟨true,153165207⟩,⟨true,152341823⟩⟩, ⟨⟨false,16465123⟩,⟨false,16568359⟩⟩,
        ⟨⟨true,1810442⟩,⟨true,1797460⟩⟩, ⟨⟨false,197759⟩,⟨false,199553⟩⟩,
        ⟨⟨true,22246⟩,⟨true,21818⟩⟩, ⟨⟨false,2331⟩,⟨false,2605⟩⟩, ⟨⟨true,419⟩,⟨true,169⟩⟩], [
        ⟨⟨false,13712528536559⟩,⟨false,13726796226853⟩⟩,
        ⟨⟨true,1327784425753⟩,⟨true,1325196704818⟩⟩,
        ⟨⟨false,132747997734⟩,⟨false,133123774891⟩⟩,
        ⟨⟨true,13713566776⟩,⟨true,13663139605⟩⟩, ⟨⟨false,1435549951⟩,⟨false,1442072421⟩⟩,
        ⟨⟨true,154071754⟩,⟨true,153244736⟩⟩, ⟨⟨false,16564511⟩,⟨false,16668238⟩⟩,
        ⟨⟨true,1821527⟩,⟨true,1808474⟩⟩, ⟨⟨false,198989⟩,⟨false,200789⟩⟩,
        ⟨⟨true,22387⟩,⟨true,21957⟩⟩, ⟨⟨false,2346⟩,⟨false,2621⟩⟩, ⟨⟨true,421⟩,⟨true,171⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14219731320477⟩,⟨false,14234235648367⟩⟩, [
        ⟨⟨false,14153026166016⟩,⟨false,14167558687141⟩⟩,
        ⟨⟨true,1341064317361⟩,⟨true,1338435325527⟩⟩,
        ⟨⟨false,132834553446⟩,⟨false,133212588956⟩⟩,
        ⟨⟨true,13669596761⟩,⟨true,13619149890⟩⟩, ⟨⟨false,1428610109⟩,⟨false,1435117123⟩⟩,
        ⟨⟨true,153220706⟩,⟨true,152396740⟩⟩, ⟨⟨false,16467389⟩,⟨false,16570695⟩⟩,
        ⟨⟨true,1810564⟩,⟨true,1797533⟩⟩, ⟨⟨false,197743⟩,⟨false,199585⟩⟩,
        ⟨⟨true,22278⟩,⟨true,21802⟩⟩, ⟨⟨false,2315⟩,⟨false,2637⟩⟩, ⟨⟨true,451⟩,⟨true,153⟩⟩], [
        ⟨⟨false,14219731320477⟩,⟨false,14234235648367⟩⟩,
        ⟨⟨true,1347907336666⟩,⟨true,1345274936711⟩⟩,
        ⟨⟨false,133552054109⟩,⟨false,133931086958⟩⟩,
        ⟨⟨true,13746313710⟩,⟨true,13695693184⟩⟩, ⟨⟨false,1436881484⟩,⟨false,1443414501⟩⟩,
        ⟨⟨true,154127302⟩,⟨true,153299702⟩⟩, ⟨⟨false,16566780⟩,⟨false,16670577⟩⟩,
        ⟨⟨true,1821649⟩,⟨true,1808547⟩⟩, ⟨⟨false,198973⟩,⟨false,200821⟩⟩,
        ⟨⟨true,22419⟩,⟨true,21941⟩⟩, ⟨⟨false,2330⟩,⟨false,2653⟩⟩, ⟨⟨true,453⟩,⟨true,155⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14523991867451⟩,⟨false,14538593087561⟩⟩, [
        ⟨⟨false,14457191282639⟩,⟨false,14471821060964⟩⟩,
        ⟨⟨true,1348574170691⟩,⟨true,1345922798400⟩⟩,
        ⟨⟨false,133024468119⟩,⟨false,133403599665⟩⟩,
        ⟨⟨true,13674585947⟩,⟨true,13624096161⟩⟩, ⟨⟨false,1428741896⟩,⟨false,1435250480⟩⟩,
        ⟨⟨true,153224357⟩,⟨true,152400303⟩⟩, ⟨⟨false,16467464⟩,⟨false,16570819⟩⟩,
        ⟨⟨true,1810596⟩,⟨true,1797517⟩⟩, ⟨⟨false,197727⟩,⟨false,199617⟩⟩,
        ⟨⟨true,22310⟩,⟨true,21786⟩⟩, ⟨⟨false,2299⟩,⟨false,2669⟩⟩, ⟨⟨true,483⟩,⟨true,137⟩⟩], [
        ⟨⟨false,14523991867451⟩,⟨false,14538593087561⟩⟩,
        ⟨⟨true,1355419673327⟩,⟨true,1352764894852⟩⟩,
        ⟨⟨false,133742035005⟩,⟨false,134122164039⟩⟩,
        ⟨⟨true,13751304706⟩,⟨true,13700641253⟩⟩, ⟨⟨false,1437013322⟩,⟨false,1443547908⟩⟩,
        ⟨⟨true,154130956⟩,⟨true,153303268⟩⟩, ⟨⟨false,16566855⟩,⟨false,16670701⟩⟩,
        ⟨⟨true,1821681⟩,⟨true,1808531⟩⟩, ⟨⟨false,198957⟩,⟨false,200853⟩⟩,
        ⟨⟨true,22451⟩,⟨true,21925⟩⟩, ⟨⟨false,2314⟩,⟨false,2685⟩⟩, ⟨⟨true,485⟩,⟨true,139⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14704866234310⟩,⟨false,14719498279826⟩⟩, [
        ⟨⟨false,14638055597769⟩,⟨false,14652716276897⟩⟩,
        ⟨⟨true,1350315102796⟩,⟨true,1347652263972⟩⟩,
        ⟨⟨false,133044371444⟩,⟨false,133423750816⟩⟩,
        ⟨⟨true,13674842589⟩,⟨true,13624348118⟩⟩, ⟨⟨false,1428745246⟩,⟨false,1435253953⟩⟩,
        ⟨⟨true,153224432⟩,⟨true,152400329⟩⟩, ⟨⟨false,16467448⟩,⟨false,16570851⟩⟩,
        ⟨⟨true,1810628⟩,⟨true,1797501⟩⟩, ⟨⟨false,197711⟩,⟨false,199649⟩⟩,
        ⟨⟨true,22342⟩,⟨true,21770⟩⟩, ⟨⟨false,2283⟩,⟨false,2701⟩⟩, ⟨⟨true,515⟩,⟨true,121⟩⟩], [
        ⟨⟨false,14704866234310⟩,⟨false,14719498279826⟩⟩,
        ⟨⟨true,1357160732570⟩,⟨true,1354494487591⟩⟩,
        ⟨⟨false,133761940030⟩,⟨false,134142316901⟩⟩,
        ⟨⟨true,13751561374⟩,⟨true,13700893231⟩⟩, ⟨⟨false,1437016673⟩,⟨false,1443551381⟩⟩,
        ⟨⟨true,154131031⟩,⟨true,153303294⟩⟩, ⟨⟨false,16566839⟩,⟨false,16670733⟩⟩,
        ⟨⟨true,1821713⟩,⟨true,1808515⟩⟩, ⟨⟨false,198941⟩,⟨false,200885⟩⟩,
        ⟨⟨true,22483⟩,⟨true,21909⟩⟩, ⟨⟨false,2298⟩,⟨false,2717⟩⟩, ⟨⟨true,517⟩,⟨true,123⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14811414328639⟩,⟨false,14826063532362⟩⟩, [
        ⟨⟨false,14744601030795⟩,⟨false,14759278897751⟩⟩,
        ⟨⟨true,1349727226829⟩,⟨true,1347057842957⟩⟩,
        ⟨⟨false,133049623914⟩,⟨false,133429084080⟩⟩,
        ⟨⟨true,13674789836⟩,⟨true,13624294180⟩⟩, ⟨⟨false,1428745796⟩,⟨false,1435254564⟩⟩,
        ⟨⟨true,153224445⟩,⟨true,152400294⟩⟩, ⟨⟨false,16467432⟩,⟨false,16570883⟩⟩,
        ⟨⟨true,1810645⟩,⟨true,1797470⟩⟩, ⟨⟨false,197695⟩,⟨false,199681⟩⟩,
        ⟨⟨true,22359⟩,⟨true,21739⟩⟩, ⟨⟨false,2267⟩,⟨false,2733⟩⟩, ⟨⟨true,532⟩,⟨true,90⟩⟩], [
        ⟨⟨false,14811414328639⟩,⟨false,14826063532362⟩⟩,
        ⟨⟨true,1356572829800⟩,⟨true,1353900040029⟩⟩,
        ⟨⟨false,133767192788⟩,⟨false,134147650456⟩⟩,
        ⟨⟨true,13751508618⟩,⟨true,13700839288⟩⟩, ⟨⟨false,1437017224⟩,⟨false,1443551993⟩⟩,
        ⟨⟨true,154131044⟩,⟨true,153303259⟩⟩, ⟨⟨false,16566823⟩,⟨false,16670765⟩⟩,
        ⟨⟨true,1821730⟩,⟨true,1808484⟩⟩, ⟨⟨false,198925⟩,⟨false,200917⟩⟩,
        ⟨⟨true,22500⟩,⟨true,21878⟩⟩, ⟨⟨false,2282⟩,⟨false,2749⟩⟩, ⟨⟨true,534⟩,⟨true,92⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14873607860866⟩,⟨false,14888276953423⟩⟩, [
        ⟨⟨false,14806780511523⟩,⟨false,14821478343139⟩⟩,
        ⟨⟨true,1348437491240⟩,⟨true,1345763845871⟩⟩,
        ⟨⟨false,133077564592⟩,⟨false,133457190393⟩⟩,
        ⟨⟨true,13674160141⟩,⟨true,13623658955⟩⟩, ⟨⟨false,1428760474⟩,⟨false,1435269445⟩⟩,
        ⟨⟨true,153224116⟩,⟨true,152399912⟩⟩, ⟨⟨false,16467419⟩,⟨false,16570918⟩⟩,
        ⟨⟨true,1810661⟩,⟨true,1797438⟩⟩, ⟨⟨false,197679⟩,⟨false,199713⟩⟩,
        ⟨⟨true,22375⟩,⟨true,21707⟩⟩, ⟨⟨false,2251⟩,⟨false,2765⟩⟩, ⟨⟨true,548⟩,⟨true,58⟩⟩], [
        ⟨⟨false,14873607860866⟩,⟨false,14888276953423⟩⟩,
        ⟨⟨true,1355282777496⟩,⟨true,1352605727110⟩⟩,
        ⟨⟨false,133795140859⟩,⟨false,134175764157⟩⟩,
        ⟨⟨true,13750878746⟩,⟨true,13700203885⟩⟩, ⟨⟨false,1437031903⟩,⟨false,1443566878⟩⟩,
        ⟨⟨true,154130715⟩,⟨true,153302877⟩⟩, ⟨⟨false,16566810⟩,⟨false,16670800⟩⟩,
        ⟨⟨true,1821746⟩,⟨true,1808452⟩⟩, ⟨⟨false,198909⟩,⟨false,200949⟩⟩,
        ⟨⟨true,22516⟩,⟨true,21846⟩⟩, ⟨⟨false,2266⟩,⟨false,2781⟩⟩, ⟨⟨true,550⟩,⟨true,60⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14909583716869⟩,⟨false,14924270191926⟩⟩, [
        ⟨⟨false,14842732565477⟩,⟨false,14857447855864⟩⟩,
        ⟨⟨true,1347141404871⟩,⟨true,1344464866680⟩⟩,
        ⟨⟨false,133124980608⟩,⟨false,133504796848⟩⟩,
        ⟨⟨true,13672400201⟩,⟨true,13621888986⟩⟩, ⟨⟨false,1428826691⟩,⟨false,1435336192⟩⟩,
        ⟨⟨true,153221615⟩,⟨true,152397341⟩⟩, ⟨⟨false,16467494⟩,⟨false,16571042⟩⟩,
        ⟨⟨true,1810677⟩,⟨true,1797406⟩⟩, ⟨⟨false,197663⟩,⟨false,199745⟩⟩,
        ⟨⟨true,22391⟩,⟨true,21675⟩⟩, ⟨⟨false,2235⟩,⟨false,2797⟩⟩, ⟨⟨true,564⟩,⟨true,26⟩⟩], [
        ⟨⟨false,14909583716869⟩,⟨false,14924270191926⟩⟩,
        ⟨⟨true,1353985807741⟩,⟨true,1351305865719⟩⟩,
        ⟨⟨false,133842590124⟩,⟨false,134223403867⟩⟩,
        ⟨⟨true,13749117538⟩,⟨true,13698432646⟩⟩, ⟨⟨false,1437098167⟩,⟨false,1443633676⟩⟩,
        ⟨⟨true,154128211⟩,⟨true,153300303⟩⟩, ⟨⟨false,16566885⟩,⟨false,16670924⟩⟩,
        ⟨⟨true,1821762⟩,⟨true,1808420⟩⟩, ⟨⟨false,198893⟩,⟨false,200981⟩⟩,
        ⟨⟨true,22532⟩,⟨true,21814⟩⟩, ⟨⟨false,2250⟩,⟨false,2813⟩⟩, ⟨⟨true,566⟩,⟨true,28⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14930206317190⟩,⟨false,14944906221386⟩⟩, [
        ⟨⟨false,14863327624177⟩,⟨false,14878056402424⟩⟩,
        ⟨⟨true,1346081959557⟩,⟨true,1343403412538⟩⟩,
        ⟨⟨false,133179877776⟩,⟨false,133559873219⟩⟩,
        ⟨⟨true,13669534700⟩,⟨true,13619010367⟩⟩, ⟨⟨false,1428977328⟩,⟨false,1435487748⟩⟩,
        ⟨⟨true,153213662⟩,⟨true,152389283⟩⟩, ⟨⟨false,16467894⟩,⟨false,16571494⟩⟩,
        ⟨⟨true,1810679⟩,⟨true,1797359⟩⟩, ⟨⟨false,197647⟩,⟨false,199777⟩⟩,
        ⟨⟨true,22407⟩,⟨true,21643⟩⟩, ⟨⟨false,2219⟩,⟨false,2829⟩⟩, ⟨⟨true,580⟩,⟨false,6⟩⟩], [
        ⟨⟨false,14930206317190⟩,⟨false,14944906221386⟩⟩,
        ⟨⟨true,1352924924874⟩,⟨true,1350242975075⟩⟩,
        ⟨⟨false,133897562874⟩,⟨false,134278555861⟩⟩,
        ⟨⟨true,13746248037⟩,⟨true,13695550016⟩⟩, ⟨⟨false,1437249017⟩,⟨false,1443785443⟩⟩,
        ⟨⟨true,154120247⟩,⟨true,153292236⟩⟩, ⟨⟨false,16567286⟩,⟨false,16671377⟩⟩,
        ⟨⟨true,1821764⟩,⟨true,1808373⟩⟩, ⟨⟨false,198877⟩,⟨false,201013⟩⟩,
        ⟨⟨true,22548⟩,⟨true,21782⟩⟩, ⟨⟨false,2234⟩,⟨false,2845⟩⟩, ⟨⟨true,582⟩,⟨false,4⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14941921311654⟩,⟨false,14956630867058⟩⟩, [
        ⟨⟨false,14875016249269⟩,⟨false,14889754717007⟩⟩,
        ⟨⟨true,1345299823323⟩,⟨true,1342619848881⟩⟩,
        ⟨⟨false,133232441232⟩,⟨false,133612590105⟩⟩,
        ⟨⟨true,13665986664⟩,⟨true,13615448072⟩⟩, ⟨⟨false,1429217857⟩,⟨false,1435729529⟩⟩,
        ⟨⟨true,153197306⟩,⟨true,152372781⟩⟩, ⟨⟨false,16468990⟩,⟨false,16572646⟩⟩,
        ⟨⟨true,1810627⟩,⟨true,1797259⟩⟩, ⟨⟨false,197631⟩,⟨false,199809⟩⟩,
        ⟨⟨true,22423⟩,⟨true,21611⟩⟩, ⟨⟨false,2203⟩,⟨false,2861⟩⟩, ⟨⟨true,596⟩,⟨false,38⟩⟩], [
        ⟨⟨false,14941921311654⟩,⟨false,14956630867058⟩⟩,
        ⟨⟨true,1352141008658⟩,⟨true,1349457632130⟩⟩,
        ⟨⟨false,133950247002⟩,⟨false,134331393508⟩⟩,
        ⟨⟨true,13742691784⟩,⟨true,13691979492⟩⟩, ⟨⟨false,1437490110⟩,⟨false,1444027788⟩⟩,
        ⟨⟨true,154103854⟩,⟨true,153275696⟩⟩, ⟨⟨false,16568383⟩,⟨false,16672531⟩⟩,
        ⟨⟨true,1821712⟩,⟨true,1808272⟩⟩, ⟨⟨false,198861⟩,⟨false,201045⟩⟩,
        ⟨⟨true,22564⟩,⟨true,21750⟩⟩, ⟨⟨false,2218⟩,⟨false,2877⟩⟩, ⟨⟨true,598⟩,⟨false,36⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14948516195075⟩,⟨false,14963232352747⟩⟩, [
        ⟨⟨false,14881588638257⟩,⟨false,14896333729638⟩⟩,
        ⟨⟨true,1344757812713⟩,⟨true,1342076828807⟩⟩,
        ⟨⟨false,133277269212⟩,⟨false,133657541973⟩⟩,
        ⟨⟨true,13662268329⟩,⟨true,13611715910⟩⟩, ⟨⟨false,1429527174⟩,⟨false,1436040309⟩⟩,
        ⟨⟨true,153171519⟩,⟨true,152346807⟩⟩, ⟨⟨false,16471126⟩,⟨false,16574845⟩⟩,
        ⟨⟨true,1810470⟩,⟨true,1797051⟩⟩, ⟨⟨false,197622⟩,⟨false,199848⟩⟩,
        ⟨⟨true,22439⟩,⟨true,21579⟩⟩, ⟨⟨false,2187⟩,⟨false,2893⟩⟩, ⟨⟨true,612⟩,⟨false,70⟩⟩], [
        ⟨⟨false,14948516195075⟩,⟨false,14963232352747⟩⟩,
        ⟨⟨true,1351597132138⟩,⟨true,1348912746247⟩⟩,
        ⟨⟨false,133995230204⟩,⟨false,134376500745⟩⟩,
        ⟨⟨true,13738960498⟩,⟨true,13688234354⟩⟩, ⟨⟨false,1437800510⟩,⟨false,1444339656⟩⟩,
        ⟨⟨true,154077977⟩,⟨true,153249630⟩⟩, ⟨⟨false,16570526⟩,⟨false,16674735⟩⟩,
        ⟨⟨true,1821554⟩,⟨true,1808064⟩⟩, ⟨⟨false,198852⟩,⟨false,201084⟩⟩,
        ⟨⟨true,22580⟩,⟨true,21718⟩⟩, ⟨⟨false,2202⟩,⟨false,2909⟩⟩, ⟨⟨true,614⟩,⟨false,68⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14952195269120⟩,⟨false,14966915779306⟩⟩, [
        ⟨⟨false,14885249985360⟩,⟨false,14899999438976⟩⟩,
        ⟨⟨true,1344398627933⟩,⟨true,1341716942945⟩⟩,
        ⟨⟨false,133312579047⟩,⟨false,133692948196⟩⟩,
        ⟨⟨true,13658790036⟩,⟨true,13608225179⟩⟩, ⟨⟨false,1429870519⟩,⟨false,1436385194⟩⟩,
        ⟨⟨true,153137576⟩,⟨true,152312639⟩⟩, ⟨⟨false,16474470⟩,⟨false,16578257⟩⟩,
        ⟨⟨true,1810160⟩,⟨true,1796691⟩⟩, ⟨⟨false,197631⟩,⟨false,199905⟩⟩,
        ⟨⟨true,22455⟩,⟨true,21547⟩⟩, ⟨⟨false,2171⟩,⟨false,2925⟩⟩, ⟨⟨true,628⟩,⟨false,102⟩⟩], [
        ⟨⟨false,14952195269120⟩,⟨false,14966915779306⟩⟩,
        ⟨⟨true,1351236201056⟩,⟨true,1348551113656⟩⟩,
        ⟨⟨false,134030712428⟩,⟨false,134412079538⟩⟩,
        ⟨⟨true,13735465151⟩,⟨true,13684726539⟩⟩, ⟨⟨false,1438145544⟩,⟨false,1444686235⟩⟩,
        ⟨⟨true,154043867⟩,⟨true,153215296⟩⟩, ⟨⟨false,16573886⟩,⟨false,16678163⟩⟩,
        ⟨⟨true,1821242⟩,⟨true,1807701⟩⟩, ⟨⟨false,198861⟩,⟨false,201141⟩⟩,
        ⟨⟨true,22596⟩,⟨true,21686⟩⟩, ⟨⟨false,2186⟩,⟨false,2941⟩⟩, ⟨⟨true,630⟩,⟨false,100⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14954229200525⟩,⟨false,14968952496427⟩⟩, [
        ⟨⟨false,14887270745455⟩,⟨false,14902022987455⟩⟩,
        ⟨⟨true,1344168634213⟩,⟨true,1341486472473⟩⟩,
        ⟨⟨false,133338796651⟩,⟨false,133719238665⟩⟩,
        ⟨⟨true,13655796793⟩,⟨true,13605221379⟩⟩, ⟨⟨false,1430212775⟩,⟨false,1436728948⟩⟩,
        ⟨⟨true,153098399⟩,⟨true,152273216⟩⟩, ⟨⟨false,16478942⟩,⟨false,16582803⟩⟩,
        ⟨⟨true,1809668⟩,⟨true,1796148⟩⟩, ⟨⟨false,197666⟩,⟨false,199990⟩⟩,
        ⟨⟨true,22471⟩,⟨true,21515⟩⟩, ⟨⟨false,2155⟩,⟨false,2957⟩⟩, ⟨⟨true,644⟩,⟨false,134⟩⟩], [
        ⟨⟨false,14954229200525⟩,⟨false,14968952496427⟩⟩,
        ⟨⟨true,1351004703536⟩,⟨true,1348319138615⟩⟩,
        ⟨⟨false,134057101993⟩,⟨false,134438542179⟩⟩,
        ⟨⟨true,13732452213⟩,⟨true,13681703004⟩⟩, ⟨⟨false,1438490061⟩,⟨false,1445032255⟩⟩,
        ⟨⟨true,154004432⟩,⟨true,153175616⟩⟩, ⟨⟨false,16578388⟩,⟨false,16682740⟩⟩,
        ⟨⟨true,1820746⟩,⟨true,1807153⟩⟩, ⟨⟨false,198897⟩,⟨false,201226⟩⟩,
        ⟨⟨true,22612⟩,⟨true,21654⟩⟩, ⟨⟨false,2170⟩,⟨false,2973⟩⟩, ⟨⟨true,646⟩,⟨false,132⟩⟩,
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
        (hz : (⟨⟨true,824633720832⟩,⟨true,814816652727⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,824633720832⟩,⟨true,814816652727⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z14B0
