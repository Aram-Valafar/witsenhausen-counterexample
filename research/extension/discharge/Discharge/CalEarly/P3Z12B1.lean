import Discharge.CalEarly.P3Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z12B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z12D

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

private def midA : Iv := ⟨⟨false,22385519822970⟩,⟨false,22387559460458⟩⟩
private def halfA : Iv := ⟨⟨false,4005832446538⟩,⟨false,4005895860880⟩⟩
private def midB : Iv := ⟨⟨false,30581703748963⟩,⟨false,30582755274878⟩⟩
private def halfB : Iv := ⟨⟨false,4189299953538⟩,⟨false,4190351479453⟩⟩
private def midDiff : Iv := ⟨⟨true,8196183925995⟩,⟨true,8195195814418⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132989593340⟩,⟨true,4132937398651⟩⟩,
    ⟨⟨false,131913211296⟩,⟨false,131914141255⟩⟩, ⟨⟨false,1166410642⟩,⟨false,1166501580⟩⟩,
    ⟨⟨true,13630332⟩,⟨true,13630197⟩⟩, ⟨⟨true,1035146⟩,⟨true,1035053⟩⟩,
    ⟨⟨false,11000⟩,⟨false,11004⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132933989231⟩,⟨false,4132993038828⟩⟩,
    ⟨⟨false,133367031454⟩,⟨false,133403065004⟩⟩, ⟨⟨false,1484688753⟩,⟨false,1485362706⟩⟩,
    ⟨⟨true,12975865⟩,⟨true,12962910⟩⟩, ⟨⟨true,1361941⟩,⟨true,1360642⟩⟩,
    ⟨⟨false,6280⟩,⟨false,6303⟩⟩, ⟨⟨false,2142⟩,⟨false,2150⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1763444046877⟩,⟨false,1764021070175⟩⟩, [
        ⟨⟨false,1752387553170⟩,⟨false,1752969774438⟩⟩,
        ⟨⟨true,196475772410⟩,⟨true,196320617269⟩⟩,
        ⟨⟨false,22024128989⟩,⟨false,22051848211⟩⟩, ⟨⟨true,2478434987⟩,⟨true,2474137022⟩⟩,
        ⟨⟨false,278314024⟩,⟨false,278933609⟩⟩, ⟨⟨true,31434637⟩,⟨true,31349160⟩⟩,
        ⟨⟨false,3535800⟩,⟨false,3547270⟩⟩, ⟨⟨true,400833⟩,⟨true,399299⟩⟩,
        ⟨⟨false,45137⟩,⟨false,45364⟩⟩, ⟨⟨true,5160⟩,⟨true,5091⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1763444046877⟩,⟨false,1764021070175⟩⟩,
        ⟨⟨true,197717852803⟩,⟨true,197562686760⟩⟩,
        ⟨⟨false,22163849684⟩,⟨false,22191638462⟩⟩, ⟨⟨true,2494188888⟩,⟨true,2489875225⟩⟩,
        ⟨⟨false,280089118⟩,⟨false,280711382⟩⟩, ⟨⟨true,31635515⟩,⟨true,31549632⟩⟩,
        ⟨⟨false,3558467⟩,⟨false,3569998⟩⟩, ⟨⟨true,403408⟩,⟨true,401864⟩⟩,
        ⟨⟨false,45429⟩,⟨false,45658⟩⟩, ⟨⟨true,5194⟩,⟨true,5121⟩⟩,
        ⟨⟨false,557⟩,⟨false,612⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3053490304495⟩,⟨false,3054440504040⟩⟩, [
        ⟨⟨false,3036296966476⟩,⟨false,3037256170196⟩⟩,
        ⟨⟨true,321783142032⟩,⟨true,321525397736⟩⟩,
        ⟨⟨false,34256274279⟩,⟨false,34300610371⟩⟩, ⟨⟨true,3677935637⟩,⟨true,3671349759⟩⟩,
        ⟨⟨false,395700253⟩,⟨false,396610657⟩⟩, ⟨⟨true,42999891⟩,⟨true,42879135⟩⟩,
        ⟨⟨false,4670258⟩,⟨false,4685899⟩⟩, ⟨⟨true,513140⟩,⟨true,511095⟩⟩,
        ⟨⟨false,56155⟩,⟨false,56478⟩⟩, ⟨⟨true,6281⟩,⟨true,6158⟩⟩,
        ⟨⟨false,640⟩,⟨false,739⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3053490304495⟩,⟨false,3054440504040⟩⟩,
        ⟨⟨true,323625826265⟩,⟨true,323368111211⟩⟩,
        ⟨⟨false,34454888339⟩,⟨false,34499323420⟩⟩, ⟨⟨true,3699480493⟩,⟨true,3692872667⟩⟩,
        ⟨⟨false,398044528⟩,⟨false,398958559⟩⟩, ⟨⟨true,43256999⟩,⟨true,43135704⟩⟩,
        ⟨⟨false,4698462⟩,⟨false,4714184⟩⟩, ⟨⟨true,516266⟩,⟨true,514211⟩⟩,
        ⟨⟨false,56504⟩,⟨false,56827⟩⟩, ⟨⟨true,6322⟩,⟨true,6193⟩⟩,
        ⟨⟨false,640⟩,⟨false,747⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3989431147578⟩,⟨false,3990616623922⟩⟩, [
        ⟨⟨false,3969012386813⟩,⟨false,3970209478404⟩⟩,
        ⟨⟨true,399207404095⟩,⟨true,398882137861⟩⟩,
        ⟨⟨false,40688426517⟩,⟨false,40742467466⟩⟩, ⟨⟨true,4215273005⟩,⟨true,4207527337⟩⟩,
        ⟨⟨false,440506345⟩,⟨false,441543833⟩⟩, ⟨⟨true,46766514⟩,⟨true,46632488⟩⟩,
        ⟨⟨false,4985407⟩,⟨false,5002414⟩⟩, ⟨⟨true,539812⟩,⟨true,537606⟩⟩,
        ⟨⟨false,58370⟩,⟨false,58750⟩⟩, ⟨⟨true,6496⟩,⟨true,6321⟩⟩,
        ⟨⟨false,631⟩,⟨false,779⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3989431147578⟩,⟨false,3990616623922⟩⟩,
        ⟨⟨true,401318916873⟩,⟨true,400993721118⟩⟩,
        ⟨⟨false,40909509054⟩,⟨false,40963660684⟩⟩, ⟨⟨true,4238702323⟩,⟨true,4230932417⟩⟩,
        ⟨⟨false,443008663⟩,⟨false,444050088⟩⟩, ⟨⟨true,47036961⟩,⟨true,46902357⟩⟩,
        ⟨⟨false,5014734⟩,⟨false,5031824⟩⟩, ⟨⟨true,543035⟩,⟨true,540815⟩⟩,
        ⟨⟨false,58725⟩,⟨false,59109⟩⟩, ⟨⟨true,6537⟩,⟨true,6357⟩⟩,
        ⟨⟨false,631⟩,⟨false,787⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4662858935675⟩,⟨false,4664188211027⟩⟩, [
        ⟨⟨false,4640863676730⟩,⟨false,4642206243850⟩⟩,
        ⟨⟨true,445130398186⟩,⟨true,444760763990⟩⟩,
        ⟨⟨false,43833260478⟩,⟨false,43892784657⟩⟩, ⟨⟨true,4432197597⟩,⟨true,4423900963⟩⟩,
        ⟨⟨false,455447794⟩,⟨false,456535747⟩⟩, ⟨⟨true,47806345⟩,⟨true,47667900⟩⟩,
        ⟨⟨false,5057393⟩,⟨false,5074799⟩⟩, ⟨⟨true,544884⟩,⟨true,542609⟩⟩,
        ⟨⟨false,58697⟩,⟨false,59126⟩⟩, ⟨⟨true,6545⟩,⟨true,6321⟩⟩,
        ⟨⟨false,615⟩,⟨false,811⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4662858935675⟩,⟨false,4664188211027⟩⟩,
        ⟨⟨true,447350351358⟩,⟨true,446980815443⟩⟩,
        ⟨⟨false,44061833222⟩,⟨false,44121472395⟩⟩, ⟨⟨true,4456146726⟩,⟨true,4447825113⟩⟩,
        ⟨⟨false,457986205⟩,⟨false,459078182⟩⟩, ⟨⟨true,48079319⟩,⟨true,47940289⟩⟩,
        ⟨⟨false,5086895⟩,⟨false,5104387⟩⟩, ⟨⟨true,548126⟩,⟨true,545829⟩⟩,
        ⟨⟨false,59052⟩,⟨false,59488⟩⟩, ⟨⟨true,6586⟩,⟨true,6357⟩⟩,
        ⟨⟨false,615⟩,⟨false,819⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5143402961598⟩,⟨false,5144816684196⟩⟩, [
        ⟨⟨false,5120713184538⟩,⟨false,5122141193061⟩⟩,
        ⟨⟨true,470864155706⟩,⟨true,470465345517⟩⟩,
        ⟨⟨false,45218798452⟩,⟨false,45281276560⟩⟩, ⟨⟨true,4507572582⟩,⟨true,4499037809⟩⟩,
        ⟨⟨false,459546258⟩,⟨false,460651651⟩⟩, ⟨⟨true,48032380⟩,⟨true,47892701⟩⟩,
        ⟨⟨false,5069774⟩,⟨false,5087293⟩⟩, ⟨⟨true,545601⟩,⟨true,543272⟩⟩,
        ⟨⟨false,58711⟩,⟨false,59188⟩⟩, ⟨⟨true,6577⟩,⟨true,6305⟩⟩,
        ⟨⟨false,599⟩,⟨false,843⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5143402961598⟩,⟨false,5144816684196⟩⟩,
        ⟨⟨true,473121757779⟩,⟨true,472723060297⟩⟩,
        ⟨⟨false,45449425621⟩,⟨false,45512020161⟩⟩, ⟨⟨true,4531634610⟩,⟨true,4523074650⟩⟩,
        ⟨⟨false,462090888⟩,⟨false,463200317⟩⟩, ⟨⟨true,48305701⟩,⟨true,48165433⟩⟩,
        ⟨⟨false,5099295⟩,⟨false,5116901⟩⟩, ⟨⟨true,548843⟩,⟨true,546492⟩⟩,
        ⟨⟨false,59066⟩,⟨false,59550⟩⟩, ⟨⟨true,6618⟩,⟨true,6341⟩⟩,
        ⟨⟨false,599⟩,⟨false,851⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5483478071888⟩,⟨false,5484938717667⟩⟩, [
        ⟨⟨false,5460528953901⟩,⟨false,5462004413218⟩⟩,
        ⟨⟨true,484061787398⟩,⟨true,483643714128⟩⟩,
        ⟨⟨false,45736008734⟩,⟨false,45799961736⟩⟩, ⟨⟨true,4528191994⟩,⟨true,4519568719⟩⟩,
        ⟨⟨false,460369973⟩,⟨false,461480209⟩⟩, ⟨⟨true,48066023⟩,⟨true,47926063⟩⟩,
        ⟨⟨false,5071117⟩,⟨false,5088693⟩⟩, ⟨⟨true,545681⟩,⟨true,543303⟩⟩,
        ⟨⟨false,58695⟩,⟨false,59220⟩⟩, ⟨⟨true,6609⟩,⟨true,6289⟩⟩,
        ⟨⟨false,583⟩,⟨false,875⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5483478071888⟩,⟨false,5484938717667⟩⟩,
        ⟨⟨true,486329678431⟩,⟨true,485911723453⟩⟩,
        ⟨⟨false,45967048935⟩,⟨false,46031118787⟩⟩, ⟨⟨true,4552270800⟩,⟨true,4543622297⟩⟩,
        ⟨⟨false,462915289⟩,⟨false,464029561⟩⟩, ⟨⟨true,48339373⟩,⟨true,48198826⟩⟩,
        ⟨⟨false,5100639⟩,⟨false,5118302⟩⟩, ⟨⟨true,548923⟩,⟨true,546523⟩⟩,
        ⟨⟨false,59050⟩,⟨false,59582⟩⟩, ⟨⟨true,6650⟩,⟨true,6325⟩⟩,
        ⟨⟨false,583⟩,⟨false,883⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5722158070913⟩,⟨false,5723642649557⟩⟩, [
        ⟨⟨false,5699138195620⟩,⟨false,5700637817442⟩⟩,
        ⟨⟨true,489783580742⟩,⟨true,489352694758⟩⟩,
        ⟨⟨false,45876952299⟩,⟨false,45941541405⟩⟩, ⟨⟨true,4531794725⟩,⟨true,4523146702⟩⟩,
        ⟨⟨false,460463008⟩,⟨false,461574154⟩⟩, ⟨⟨true,48068542⟩,⟨true,47928512⟩⟩,
        ⟨⟨false,5071160⟩,⟨false,5088784⟩⟩, ⟨⟨true,545713⟩,⟨true,543287⟩⟩,
        ⟨⟨false,58679⟩,⟨false,59252⟩⟩, ⟨⟨true,6641⟩,⟨true,6273⟩⟩,
        ⟨⟨false,567⟩,⟨false,907⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5722158070913⟩,⟨false,5723642649557⟩⟩,
        ⟨⟨true,492053266631⟩,⟨true,491622500194⟩⟩,
        ⟨⟨false,46108039207⟩,⟨false,46172745254⟩⟩, ⟨⟨true,4555874776⟩,⟨true,4547201522⟩⟩,
        ⟨⟨false,463008357⟩,⟨false,464123540⟩⟩, ⟨⟨true,48341893⟩,⟨true,48201275⟩⟩,
        ⟨⟨false,5100682⟩,⟨false,5118393⟩⟩, ⟨⟨true,548955⟩,⟨true,546507⟩⟩,
        ⟨⟨false,59034⟩,⟨false,59614⟩⟩, ⟨⟨true,6682⟩,⟨true,6309⟩⟩,
        ⟨⟨false,567⟩,⟨false,915⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5888291382195⟩,⟨false,5889786362669⟩⟩, [
        ⟨⟨false,5865263173055⟩,⟨false,5866773250847⟩⟩,
        ⟨⟨true,491287970905⟩,⟨true,490848473019⟩⟩,
        ⟨⟨false,45893475210⟩,⟨false,45958244314⟩⟩, ⟨⟨true,4532000093⟩,⟨true,4523348747⟩⟩,
        ⟨⟨false,460465607⟩,⟨false,461576847⟩⟩, ⟨⟨true,48068605⟩,⟨true,47928527⟩⟩,
        ⟨⟨false,5071144⟩,⟨false,5088816⟩⟩, ⟨⟨true,545745⟩,⟨true,543271⟩⟩,
        ⟨⟨false,58663⟩,⟨false,59284⟩⟩, ⟨⟨true,6673⟩,⟨true,6257⟩⟩,
        ⟨⟨false,551⟩,⟨false,939⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5888291382195⟩,⟨false,5889786362669⟩⟩,
        ⟨⟨true,493557758659⟩,⟨true,493118380306⟩⟩,
        ⟨⟨false,46124563433⟩,⟨false,46189449492⟩⟩, ⟨⟨true,4556080160⟩,⟨true,4547403586⟩⟩,
        ⟨⟨false,463010957⟩,⟨false,464126234⟩⟩, ⟨⟨true,48341956⟩,⟨true,48201290⟩⟩,
        ⟨⟨false,5100666⟩,⟨false,5118425⟩⟩, ⟨⟨true,548987⟩,⟨true,546491⟩⟩,
        ⟨⟨false,59018⟩,⟨false,59646⟩⟩, ⟨⟨true,6714⟩,⟨true,6293⟩⟩,
        ⟨⟨false,551⟩,⟨false,947⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6002971687496⟩,⟨false,6004473806286⟩⟩, [
        ⟨⟨false,5979940360292⟩,⟨false,5981457603763⟩⟩,
        ⟨⟨true,490607490101⟩,⟨true,490162117602⟩⟩,
        ⟨⟨false,45899644242⟩,⟨false,45964492505⟩⟩, ⟨⟨true,4531937021⟩,⟨true,4523284470⟩⟩,
        ⟨⟨false,460466278⟩,⟨false,461577582⟩⟩, ⟨⟨true,48068618⟩,⟨true,47928492⟩⟩,
        ⟨⟨false,5071128⟩,⟨false,5088848⟩⟩, ⟨⟨true,545762⟩,⟨true,543240⟩⟩,
        ⟨⟨false,58647⟩,⟨false,59316⟩⟩, ⟨⟨true,6690⟩,⟨true,6226⟩⟩,
        ⟨⟨false,535⟩,⟨false,971⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6002971687496⟩,⟨false,6004473806286⟩⟩,
        ⟨⟨true,492877245884⟩,⟨true,492431993188⟩⟩,
        ⟨⟨false,46130732811⟩,⟨false,46195698033⟩⟩, ⟨⟨true,4556017085⟩,⟨true,4547339305⟩⟩,
        ⟨⟨false,463011628⟩,⟨false,464126969⟩⟩, ⟨⟨true,48341969⟩,⟨true,48201255⟩⟩,
        ⟨⟨false,5100650⟩,⟨false,5118457⟩⟩, ⟨⟨true,549004⟩,⟨true,546460⟩⟩,
        ⟨⟨false,59002⟩,⟨false,59678⟩⟩, ⟨⟨true,6731⟩,⟨true,6262⟩⟩,
        ⟨⟨false,535⟩,⟨false,979⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6081479212752⟩,⟨false,6082989513882⟩⟩, [
        ⟨⟨false,6058429775738⟩,⟨false,6059955279057⟩⟩,
        ⟨⟨true,488960035594⟩,⟨true,488510590311⟩⟩,
        ⟨⟨false,45935700399⟩,⟨false,46000710914⟩⟩, ⟨⟨true,4531117632⟩,⟨true,4522459405⟩⟩,
        ⟨⟨false,460485511⟩,⟨false,461597022⟩⟩, ⟨⟨true,48068176⟩,⟨true,47927999⟩⟩,
        ⟨⟨false,5071118⟩,⟨false,5088886⟩⟩, ⟨⟨true,545778⟩,⟨true,543208⟩⟩,
        ⟨⟨false,58631⟩,⟨false,59348⟩⟩, ⟨⟨true,6706⟩,⟨true,6194⟩⟩,
        ⟨⟨false,519⟩,⟨false,1003⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6081479212752⟩,⟨false,6082989513882⟩⟩,
        ⟨⟨true,491229379687⟩,⟨true,490780055243⟩⟩,
        ⟨⟨false,46166798634⟩,⟨false,46231926111⟩⟩, ⟨⟨true,4555197463⟩,⟨true,4546514008⟩⟩,
        ⟨⟨false,463030866⟩,⟨false,464146415⟩⟩, ⟨⟨true,48341527⟩,⟨true,48200762⟩⟩,
        ⟨⟨false,5100640⟩,⟨false,5118495⟩⟩, ⟨⟨true,549020⟩,⟨true,546428⟩⟩,
        ⟨⟨false,58986⟩,⟨false,59710⟩⟩, ⟨⟨true,6747⟩,⟨true,6230⟩⟩,
        ⟨⟨false,519⟩,⟨false,1011⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6134779946693⟩,⟨false,6136298057050⟩⟩, [
        ⟨⟨false,6111695169857⟩,⟨false,6113228572916⟩⟩,
        ⟨⟨true,487036582160⟩,⟨true,486584275463⟩⟩,
        ⟨⟨false,46006167074⟩,⟨false,46071373085⟩⟩, ⟨⟨true,4528499604⟩,⟨true,4519830718⟩⟩,
        ⟨⟨false,460584064⟩,⟨false,461696163⟩⟩, ⟨⟨true,48064441⟩,⟨true,47924191⟩⟩,
        ⟨⟨false,5071239⟩,⟨false,5089055⟩⟩, ⟨⟨true,545794⟩,⟨true,543176⟩⟩,
        ⟨⟨false,58615⟩,⟨false,59380⟩⟩, ⟨⟨true,6722⟩,⟨true,6162⟩⟩,
        ⟨⟨false,503⟩,⟨false,1035⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6134779946693⟩,⟨false,6136298057050⟩⟩,
        ⟨⟨true,489304613276⟩,⟨true,488852429076⟩⟩,
        ⟨⟨false,46237314756⟩,⟨false,46302637718⟩⟩, ⟨⟨true,4552577553⟩,⟨true,4543883431⟩⟩,
        ⟨⟨false,463129493⟩,⟨false,464245629⟩⟩, ⟨⟨true,48337788⟩,⟨true,48196950⟩⟩,
        ⟨⟨false,5100761⟩,⟨false,5118664⟩⟩, ⟨⟨true,549036⟩,⟨true,546396⟩⟩,
        ⟨⟨false,58970⟩,⟨false,59742⟩⟩, ⟨⟨true,6763⟩,⟨true,6198⟩⟩,
        ⟨⟨false,503⟩,⟨false,1043⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6170668383697⟩,⟨false,6172193281001⟩⟩, [
        ⟨⟨false,6147535987300⟩,⟨false,6149076261157⟩⟩,
        ⟨⟨true,485198058025⟩,⟨true,484743717870⟩⟩,
        ⟨⟨false,46101160004⟩,⟨false,46166560877⟩⟩, ⟨⟨true,4523556131⟩,⟨true,4514872705⟩⟩,
        ⟨⟨false,460843115⟩,⟨false,461956249⟩⟩, ⟨⟨true,48050793⟩,⟨true,47910429⟩⟩,
        ⟨⟨false,5071940⟩,⟨false,5089810⟩⟩, ⟨⟨true,545779⟩,⟨true,543113⟩⟩,
        ⟨⟨false,58599⟩,⟨false,59412⟩⟩, ⟨⟨true,6738⟩,⟨true,6130⟩⟩,
        ⟨⟨false,487⟩,⟨false,1067⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6170668383697⟩,⟨false,6172193281001⟩⟩,
        ⟨⟨true,487463611094⟩,⟨true,487009395361⟩⟩,
        ⟨⟨false,46332437557⟩,⟨false,46397955392⟩⟩, ⟨⟨true,4547627225⟩,⟨true,4538918558⟩⟩,
        ⟨⟨false,463388911⟩,⟨false,464506082⟩⟩, ⟨⟨true,48324122⟩,⟨true,48183172⟩⟩,
        ⟨⟨false,5101463⟩,⟨false,5119420⟩⟩, ⟨⟨true,549021⟩,⟨true,546333⟩⟩,
        ⟨⟨false,58954⟩,⟨false,59774⟩⟩, ⟨⟨true,6779⟩,⟨true,6166⟩⟩,
        ⟨⟨false,487⟩,⟨false,1075⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6194633268891⟩,⟨false,6196163726597⟩⟩, [
        ⟨⟨false,6171447558590⟩,⟨false,6172993461632⟩⟩,
        ⟨⟨true,483606806151⟩,⟨true,483151008464⟩⟩,
        ⟨⟨false,46207510121⟩,⟨false,46273087663⟩⟩, ⟨⟨true,4516417418⟩,⟨true,4507717053⟩⟩,
        ⟨⟨false,461324340⟩,⟨false,462438984⟩⟩, ⟨⟨true,48018239⟩,⟨true,47877703⟩⟩,
        ⟨⟨false,5074130⟩,⟨false,5092059⟩⟩, ⟨⟨true,545652⟩,⟨true,542937⟩⟩,
        ⟨⟨false,58585⟩,⟨false,59446⟩⟩, ⟨⟨true,6754⟩,⟨true,6098⟩⟩,
        ⟨⟨false,471⟩,⟨false,1099⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6194633268891⟩,⟨false,6196163726597⟩⟩,
        ⟨⟨true,485868780637⟩,⟨true,485413109190⟩⟩,
        ⟨⟨false,46439028922⟩,⟨false,46504723467⟩⟩, ⟨⟨true,4540472182⟩,⟨true,4531746557⟩⟩,
        ⟨⟨false,463871249⟩,⟨false,464989932⟩⟩, ⟨⟨true,48291490⟩,⟨true,48150372⟩⟩,
        ⟨⟨false,5103659⟩,⟨false,5121673⟩⟩, ⟨⟨true,548894⟩,⟨true,546157⟩⟩,
        ⟨⟨false,58940⟩,⟨false,59808⟩⟩, ⟨⟨true,6795⟩,⟨true,6134⟩⟩,
        ⟨⟨false,471⟩,⟨false,1107⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6210503951740⟩,⟨false,6212038777767⟩⟩, [
        ⟨⟨false,6187264937696⟩,⟨false,6188815260912⟩⟩,
        ⟨⟨true,482311980015⟩,⟨true,481855123089⟩⟩,
        ⟨⟨false,46313808882⟩,⟨false,46379537991⟩⟩, ⟨⟨true,4507665529⟩,⟨true,4498947487⟩⟩,
        ⟨⟨false,462046981⟩,⟨false,463163519⟩⟩, ⟨⟨true,47958423⟩,⟨true,47817652⟩⟩,
        ⟨⟨false,5079075⟩,⟨false,5097070⟩⟩, ⟨⟨true,545262⟩,⟨true,542497⟩⟩,
        ⟨⟨false,58596⟩,⟨false,59505⟩⟩, ⟨⟨true,6770⟩,⟨true,6066⟩⟩,
        ⟨⟨false,455⟩,⟨false,1131⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6210503951740⟩,⟨false,6212038777767⟩⟩,
        ⟨⟨true,484569565803⟩,⟨true,484112836788⟩⟩,
        ⟨⟨false,46545690060⟩,⟨false,46611536254⟩⟩, ⟨⟨true,4531690284⟩,⟨true,4522946959⟩⟩,
        ⟨⟨false,464596380⟩,⟨false,465716965⟩⟩, ⟨⟨true,48231464⟩,⟨true,48090113⟩⟩,
        ⟨⟨false,5108620⟩,⟨false,5126702⟩⟩, ⟨⟨true,548502⟩,⟨true,545716⟩⟩,
        ⟨⟨false,58951⟩,⟨false,59867⟩⟩, ⟨⟨true,6811⟩,⟨true,6102⟩⟩,
        ⟨⟨false,455⟩,⟨false,1139⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6220927493832⟩,⟨false,6222465642650⟩⟩, [
        ⟨⟨false,6197639168290⟩,⟨false,6199192850777⟩⟩,
        ⟨⟨true,481303224911⟩,⟨true,480845583963⟩⟩,
        ⟨⟨false,46412097345⟩,⟨false,46477951835⟩⟩, ⟨⟨true,4498068998⟩,⟨true,4489333832⟩⟩,
        ⟨⟨false,462985887⟩,⟨false,464104576⟩⟩, ⟨⟨true,47866394⟩,⟨true,47725326⟩⟩,
        ⟨⟨false,5088095⟩,⟨false,5106166⟩⟩, ⟨⟨true,544393⟩,⟨true,541579⟩⟩,
        ⟨⟨false,58659⟩,⟨false,59617⟩⟩, ⟨⟨true,6786⟩,⟨true,6034⟩⟩,
        ⟨⟨false,439⟩,⟨false,1163⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6220927493832⟩,⟨false,6222465642650⟩⟩,
        ⟨⟨true,483555995993⟩,⟨true,483098484193⟩⟩,
        ⟨⟨false,46644449581⟩,⟨false,46710421286⟩⟩, ⟨⟨true,4522047569⟩,⟨true,4513287082⟩⟩,
        ⟨⟨false,465539821⟩,⟨false,466662564⟩⟩, ⟨⟨true,48138987⟩,⟨true,47997338⟩⟩,
        ⟨⟨false,5117686⟩,⟨false,5135843⟩⟩, ⟨⟨true,547631⟩,⟨true,544793⟩⟩,
        ⟨⟨false,59015⟩,⟨false,59980⟩⟩, ⟨⟨true,6827⟩,⟨true,6070⟩⟩,
        ⟨⟨false,439⟩,⟨false,1171⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6227716942140⟩,⟨false,6229257552960⟩⟩, [
        ⟨⟨false,6204385551736⟩,⟨false,6205941720204⟩⟩,
        ⟨⟨true,480543082785⟩,⟨true,480084863989⟩⟩,
        ⟨⟨false,46497877411⟩,⟨false,46563832816⟩⟩, ⟨⟨true,4488374049⟩,⟨true,4479623153⟩⟩,
        ⟨⟨false,464083309⟩,⟨false,465204293⟩⟩, ⟨⟨true,47741995⟩,⟨true,47600575⟩⟩,
        ⟨⟨false,5102200⟩,⟨false,5120358⟩⟩, ⟨⟨true,542811⟩,⟨true,539941⟩⟩,
        ⟨⟨false,58820⟩,⟨false,59826⟩⟩, ⟨⟨true,6789⟩,⟨true,5989⟩⟩,
        ⟨⟨false,423⟩,⟨false,1195⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6227716942140⟩,⟨false,6229257552960⟩⟩,
        ⟨⟨true,482790986508⟩,⟨true,482332897556⟩⟩,
        ⟨⟨false,46730780613⟩,⟨false,46796853416⟩⟩, ⟨⟨true,4512290154⟩,⟨true,4503513891⟩⟩,
        ⟨⟨false,466644335⟩,⟨false,467769382⟩⟩, ⟨⟨true,48013783⟩,⟨true,47871777⟩⟩,
        ⟨⟨false,5131884⟩,⟨false,5150126⟩⟩, ⟨⟨true,546038⟩,⟨true,543147⟩⟩,
        ⟨⟨false,59176⟩,⟨false,60190⟩⟩, ⟨⟨true,6830⟩,⟨true,6025⟩⟩,
        ⟨⟨false,423⟩,⟨false,1203⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5712522680173⟩,⟨false,5719425329799⟩⟩, [
        ⟨⟨false,5675945887801⟩,⟨false,5682855921512⟩⟩,
        ⟨⟨true,643708475000⟩,⟨true,642416718417⟩⟩,
        ⟨⟨false,72808034738⟩,⟨false,73012965691⟩⟩, ⟨⟨true,8292645561⟩,⟨true,8262658301⟩⟩,
        ⟨⟨false,938926437⟩,⟨false,943109018⟩⟩, ⟨⟨true,107398680⟩,⟨true,106833404⟩⟩,
        ⟨⟨false,12171316⟩,⟨false,12246064⟩⟩, ⟨⟨true,1398136⟩,⟨true,1388388⟩⟩,
        ⟨⟨false,158554⟩,⟨false,159840⟩⟩, ⟨⟨true,18310⟩,⟨true,18114⟩⟩,
        ⟨⟨false,2049⟩,⟨false,2123⟩⟩, ⟨⟨true,266⟩,⟨true,211⟩⟩], [
        ⟨⟨false,5712522680173⟩,⟨false,5719425329799⟩⟩,
        ⟨⟨true,647861981689⟩,⟨true,646567688910⟩⟩,
        ⟨⟨false,73279733772⟩,⟨false,73485341317⟩⟩, ⟨⟨true,8346438853⟩,⟨true,8316329848⟩⟩,
        ⟨⟨false,945041188⟩,⟨false,949242802⟩⟩, ⟨⟨true,108098975⟩,⟨true,107530930⟩⟩,
        ⟨⟨false,12250982⟩,⟨false,12326116⟩⟩, ⟨⟨true,1407298⟩,⟨true,1397496⟩⟩,
        ⟨⟨false,159599⟩,⟨false,160890⟩⟩, ⟨⟨true,18431⟩,⟨true,18234⟩⟩,
        ⟨⟨false,2063⟩,⟨false,2135⟩⟩, ⟨⟨true,268⟩,⟨true,212⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9297180261744⟩,⟨false,9307882120523⟩⟩, [
        ⟨⟨false,9243149087637⟩,⟨false,9253866471366⟩⟩,
        ⟨⟨true,996235338755⟩,⟨true,994262954991⟩⟩,
        ⟨⟨false,107574101482⟩,⟨false,107876907517⟩⟩,
        ⟨⟨true,11746740954⟩,⟨true,11703986686⟩⟩, ⟨⟨false,1280161325⟩,⟨false,1285919951⟩⟩,
        ⟨⟨true,141480691⟩,⟨true,140727561⟩⟩, ⟨⟨false,15543607⟩,⟨false,15640238⟩⟩,
        ⟨⟨true,1736729⟩,⟨true,1724455⟩⟩, ⟨⟨false,192087⟩,⟨false,193686⟩⟩,
        ⟨⟨true,21720⟩,⟨true,21447⟩⟩, ⟨⟨false,2360⟩,⟨false,2489⟩⟩, ⟨⟨true,326⟩,⟨true,218⟩⟩], [
        ⟨⟨false,9297180261744⟩,⟨false,9307882120523⟩⟩,
        ⟨⟨true,1002117323028⟩,⟨true,1000141665747⟩⟩,
        ⟨⟨false,108217120979⟩,⟨false,108520832063⟩⟩,
        ⟨⟨true,11817589653⟩,⟨true,11774675288⟩⟩, ⟨⟨false,1287969205⟩,⟨false,1293752265⟩⟩,
        ⟨⟨true,142350423⟩,⟨true,141593822⟩⟩, ⟨⟨false,15640115⟩,⟨false,15737217⟩⟩,
        ⟨⟨true,1747587⟩,⟨true,1735244⟩⟩, ⟨⟨false,193297⟩,⟨false,194908⟩⟩,
        ⟨⟨true,21859⟩,⟨true,21579⟩⟩, ⟨⟨false,2376⟩,⟨false,2503⟩⟩, ⟨⟨true,328⟩,⟨true,219⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11526276838868⟩,⟨false,11539010396770⟩⟩, [
        ⟨⟨false,11464361612121⟩,⟨false,11477116798839⟩⟩,
        ⟨⟨true,1183164577566⟩,⟨true,1180840240036⟩⟩,
        ⟨⟨false,123285381217⟩,⟨false,123633335962⟩⟩,
        ⟨⟨true,13078153855⟩,⟨true,13030254300⟩⟩, ⟨⟨false,1392388352⟩,⟨false,1398697394⟩⟩,
        ⟨⟨true,151056256⟩,⟨true,150246473⟩⟩, ⟨⟨false,16352832⟩,⟨false,16455170⟩⟩,
        ⟨⟨true,1806255⟩,⟨true,1793390⟩⟩, ⟨⟨false,197954⟩,⟨false,199649⟩⟩,
        ⟨⟨true,22255⟩,⟨true,21924⟩⟩, ⟨⟨false,2378⟩,⟨false,2557⟩⟩, ⟨⟨true,358⟩,⟨true,202⟩⟩], [
        ⟨⟨false,11526276838868⟩,⟨false,11539010396770⟩⟩,
        ⟨⟨true,1189712252634⟩,⟨true,1187384487832⟩⟩,
        ⟨⟨false,123984718004⟩,⟨false,124333648443⟩⟩,
        ⟨⟨true,13153790307⟩,⟨true,13105719687⟩⟩, ⟨⟨false,1400602332⟩,⟨false,1406937166⟩⟩,
        ⟨⟨true,151960743⟩,⟨true,151147335⟩⟩, ⟨⟨false,16452296⟩,⟨false,16555120⟩⟩,
        ⟨⟨true,1817368⟩,⟨true,1804430⟩⟩, ⟨⟨false,199186⟩,⟨false,200893⟩⟩,
        ⟨⟨true,22396⟩,⟨true,22058⟩⟩, ⟨⟨false,2394⟩,⟨false,2571⟩⟩, ⟨⟨true,360⟩,⟨true,203⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12899912512044⟩,⟨false,12913694309762⟩⟩, [
        ⟨⟨false,12834685955406⟩,⟨false,12848493216261⟩⟩,
        ⟨⟨true,1278273430469⟩,⟨true,1275769920943⟩⟩,
        ⟨⟨false,129886108053⟩,⟨false,130254082920⟩⟩,
        ⟨⟨true,13540726687⟩,⟨true,13490890181⟩⟩, ⟨⟨false,1424647981⟩,⟨false,1431131361⟩⟩,
        ⟨⟨true,153338301⟩,⟨true,152513460⟩⟩, ⟨⟨false,16512652⟩,⟨false,16616286⟩⟩,
        ⟨⟨true,1817681⟩,⟨true,1804680⟩⟩, ⟨⟨false,198734⟩,⟨false,200482⟩⟩,
        ⟨⟨true,22337⟩,⟨true,21957⟩⟩, ⟨⟨false,2362⟩,⟨false,2589⟩⟩, ⟨⟨true,390⟩,⟨true,186⟩⟩], [
        ⟨⟨false,12899912512044⟩,⟨false,12913694309762⟩⟩,
        ⟨⟨true,1285052193625⟩,⟨true,1282545253270⟩⟩,
        ⟨⟨false,130601628446⟩,⟨false,130970598655⟩⟩,
        ⟨⟨true,13617503202⟩,⟨true,13567492858⟩⟩, ⟨⟨false,1432942145⟩,⟨false,1439451619⟩⟩,
        ⟨⟨true,154248491⟩,⟨true,153419988⟩⟩, ⟨⟨false,16612522⟩,⟨false,16716642⟩⟩,
        ⟨⟨true,1828822⟩,⟨true,1815748⟩⟩, ⟨⟨false,199968⟩,⟨false,201730⟩⟩,
        ⟨⟨true,22478⟩,⟨true,22091⟩⟩, ⟨⟨false,2378⟩,⟨false,2603⟩⟩, ⟨⟨true,392⟩,⟨true,187⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13738745890011⟩,⟨false,13753043450879⟩⟩, [
        ⟨⟨false,13672265305316⟩,⟨false,13686590418409⟩⟩,
        ⟨⟨true,1323983189857⟩,⟨true,1321389717775⟩⟩,
        ⟨⟨false,132385954212⟩,⟨false,132762341245⟩⟩,
        ⟨⟨true,13679179315⟩,⟨true,13628681671⟩⟩, ⟨⟨false,1432286034⟩,⟨false,1438817348⟩⟩,
        ⟨⟨true,153767317⟩,⟨true,152939127⟩⟩, ⟨⟨false,16536483⟩,⟨false,16640368⟩⟩,
        ⟨⟨true,1819059⟩,⟨true,1806001⟩⟩, ⟨⟨false,198784⟩,⟨false,200583⟩⟩,
        ⟨⟨true,22369⟩,⟨true,21941⟩⟩, ⟨⟨false,2346⟩,⟨false,2621⟩⟩, ⟨⟨true,422⟩,⟨true,170⟩⟩], [
        ⟨⟨false,13738745890011⟩,⟨false,13753043450879⟩⟩,
        ⟨⟨true,1330831059541⟩,⟨true,1328234172213⟩⟩,
        ⟨⟨false,133105306197⟩,⟨false,133482693375⟩⟩,
        ⟨⟨true,13756169971⟩,⟨true,13705497890⟩⟩, ⟨⟨false,1440592161⟩,⟨false,1447149619⟩⟩,
        ⟨⟨true,154678186⟩,⟨true,153846329⟩⟩, ⟨⟨false,16636390⟩,⟨false,16740764⟩⟩,
        ⟨⟨true,1830204⟩,⟨true,1817070⟩⟩, ⟨⟨false,200018⟩,⟨false,201831⟩⟩,
        ⟨⟨true,22510⟩,⟨true,22075⟩⟩, ⟨⟨false,2362⟩,⟨false,2635⟩⟩, ⟨⟨true,424⟩,⟨true,171⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14246368912220⟩,⟨false,14260903369562⟩⟩, [
        ⟨⟨false,14179485111238⟩,⟨false,14194048099801⟩⟩,
        ⟨⟨true,1344099223219⟩,⟨true,1341460902208⟩⟩,
        ⟨⟨false,133189441285⟩,⟨false,133569094623⟩⟩,
        ⟨⟨true,13711892937⟩,⟨true,13661201393⟩⟩, ⟨⟨false,1433615770⟩,⟨false,1440157655⟩⟩,
        ⟨⟨true,153822773⟩,⟨true,152994001⟩⟩, ⟨⟨false,16538748⟩,⟨false,16642701⟩⟩,
        ⟨⟨true,1819181⟩,⟨true,1806074⟩⟩, ⟨⟨false,198768⟩,⟨false,200615⟩⟩,
        ⟨⟨true,22401⟩,⟨true,21925⟩⟩, ⟨⟨false,2330⟩,⟨false,2653⟩⟩, ⟨⟨true,454⟩,⟨true,154⟩⟩], [
        ⟨⟨false,14246368912220⟩,⟨false,14260903369562⟩⟩,
        ⟨⟨true,1350963403988⟩,⟨true,1348321675924⟩⟩,
        ⟨⟨false,133909460570⟩,⟨false,134290115047⟩⟩,
        ⟨⟨true,13788911237⟩,⟨true,13738045159⟩⟩, ⟨⟨false,1441923044⟩,⟨false,1448491081⟩⟩,
        ⟨⟨true,154733691⟩,⟨true,153901256⟩⟩, ⟨⟨false,16638655⟩,⟨false,16743100⟩⟩,
        ⟨⟨true,1830326⟩,⟨true,1817143⟩⟩, ⟨⟨false,200002⟩,⟨false,201863⟩⟩,
        ⟨⟨true,22542⟩,⟨true,22059⟩⟩, ⟨⟨false,2346⟩,⟨false,2667⟩⟩, ⟨⟨true,456⟩,⟨true,155⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14550785547515⟩,⟨false,14565416984119⟩⟩, [
        ⟨⟨false,14483806460152⟩,⟨false,14498466794478⟩⟩,
        ⟨⟨true,1351604930461⟩,⟨true,1348944143791⟩⟩,
        ⟨⟨false,133379065005⟩,⟨false,133759817574⟩⟩,
        ⟨⟨true,13716870281⟩,⟨true,13666135739⟩⟩, ⟨⟨false,1433747131⟩,⟨false,1440290587⟩⟩,
        ⟨⟨true,153826411⟩,⟨true,152997549⟩⟩, ⟨⟨false,16538823⟩,⟨false,16642825⟩⟩,
        ⟨⟨true,1819213⟩,⟨true,1806058⟩⟩, ⟨⟨false,198752⟩,⟨false,200647⟩⟩,
        ⟨⟨true,22433⟩,⟨true,21909⟩⟩, ⟨⟨false,2314⟩,⟨false,2685⟩⟩, ⟨⟨true,486⟩,⟨true,138⟩⟩], [
        ⟨⟨false,14550785547515⟩,⟨false,14565416984119⟩⟩,
        ⟨⟨true,1358471588612⟩,⟨true,1355807396836⟩⟩,
        ⟨⟨false,134099150298⟩,⟨false,134480904161⟩⟩,
        ⟨⟨true,13793890386⟩,⟨true,13742981296⟩⟩, ⟨⟨false,1442054456⟩,⟨false,1448624065⟩⟩,
        ⟨⟨true,154737331⟩,⟨true,153904806⟩⟩, ⟨⟨false,16638730⟩,⟨false,16743224⟩⟩,
        ⟨⟨true,1830358⟩,⟨true,1817127⟩⟩, ⟨⟨false,199986⟩,⟨false,201895⟩⟩,
        ⟨⟨true,22574⟩,⟨true,22043⟩⟩, ⟨⟨false,2330⟩,⟨false,2699⟩⟩, ⟨⟨true,488⟩,⟨true,139⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14731693190267⟩,⟨false,14746355479976⟩⟩, [
        ⟨⟨false,14664704113414⟩,⟨false,14679395376272⟩⟩,
        ⟨⟨true,1353339227688⟩,⟨true,1350666928562⟩⟩,
        ⟨⟨false,133398843805⟩,⟨false,133779844264⟩⟩,
        ⟨⟨true,13717124803⟩,⟨true,13666385583⟩⟩, ⟨⟨false,1433750447⟩,⟨false,1440294024⟩⟩,
        ⟨⟨true,153826486⟩,⟨true,152997575⟩⟩, ⟨⟨false,16538807⟩,⟨false,16642857⟩⟩,
        ⟨⟨true,1819245⟩,⟨true,1806042⟩⟩, ⟨⟨false,198736⟩,⟨false,200679⟩⟩,
        ⟨⟨true,22465⟩,⟨true,21893⟩⟩, ⟨⟨false,2298⟩,⟨false,2717⟩⟩, ⟨⟨true,518⟩,⟨true,122⟩⟩], [
        ⟨⟨false,14731693190267⟩,⟨false,14746355479976⟩⟩,
        ⟨⟨true,1360206011921⟩,⟨true,1357530307717⟩⟩,
        ⟨⟨false,134118930775⟩,⟨false,134500932547⟩⟩,
        ⟨⟨true,13794144931⟩,⟨true,13743231167⟩⟩, ⟨⟨false,1442057772⟩,⟨false,1448627502⟩⟩,
        ⟨⟨true,154737406⟩,⟨true,153904832⟩⟩, ⟨⟨false,16638714⟩,⟨false,16743256⟩⟩,
        ⟨⟨true,1830390⟩,⟨true,1817111⟩⟩, ⟨⟨false,199970⟩,⟨false,201927⟩⟩,
        ⟨⟨true,22606⟩,⟨true,22027⟩⟩, ⟨⟨false,2314⟩,⟨false,2731⟩⟩, ⟨⟨true,520⟩,⟨true,123⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14838224390962⟩,⟨false,14852903848926⟩⟩, [
        ⟨⟨false,14771232621206⟩,⟨false,14785941082363⟩⟩,
        ⟨⟨true,1352746042035⟩,⟨true,1350067172691⟩⟩,
        ⟨⟨false,133404158652⟩,⟨false,133785240685⟩⟩,
        ⟨⟨true,13717071192⟩,⟨true,13666330775⟩⟩, ⟨⟨false,1433751010⟩,⟨false,1440294646⟩⟩,
        ⟨⟨true,153826499⟩,⟨true,152997540⟩⟩, ⟨⟨false,16538791⟩,⟨false,16642889⟩⟩,
        ⟨⟨true,1819262⟩,⟨true,1806011⟩⟩, ⟨⟨false,198720⟩,⟨false,200711⟩⟩,
        ⟨⟨true,22482⟩,⟨true,21862⟩⟩, ⟨⟨false,2282⟩,⟨false,2749⟩⟩, ⟨⟨true,535⟩,⟨true,91⟩⟩], [
        ⟨⟨false,14838224390962⟩,⟨false,14852903848926⟩⟩,
        ⟨⟨true,1359612799033⟩,⟨true,1356930524872⟩⟩,
        ⟨⟨false,134124245918⟩,⟨false,134506329265⟩⟩,
        ⟨⟨true,13794091318⟩,⟨true,13743176355⟩⟩, ⟨⟨false,1442058335⟩,⟨false,1448628124⟩⟩,
        ⟨⟨true,154737419⟩,⟨true,153904797⟩⟩, ⟨⟨false,16638698⟩,⟨false,16743288⟩⟩,
        ⟨⟨true,1830407⟩,⟨true,1817080⟩⟩, ⟨⟨false,199954⟩,⟨false,201959⟩⟩,
        ⟨⟨true,22623⟩,⟨true,21996⟩⟩, ⟨⟨false,2298⟩,⟨false,2763⟩⟩, ⟨⟨true,537⟩,⟨true,92⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14900385920433⟩,⟨false,14915085265579⟩⟩, [
        ⟨⟨false,14833380023421⟩,⟨false,14848108448090⟩⟩,
        ⟨⟨true,1351453049992⟩,⟨true,1348769905525⟩⟩,
        ⟨⟨false,133432249765⟩,⟨false,133813498499⟩⟩,
        ⟨⟨true,13716436398⟩,⟨true,13665690402⟩⟩, ⟨⟨false,1433765843⟩,⟨false,1440309687⟩⟩,
        ⟨⟨true,153826165⟩,⟨true,152997152⟩⟩, ⟨⟨false,16538778⟩,⟨false,16642924⟩⟩,
        ⟨⟨true,1819278⟩,⟨true,1805979⟩⟩, ⟨⟨false,198704⟩,⟨false,200743⟩⟩,
        ⟨⟨true,22498⟩,⟨true,21830⟩⟩, ⟨⟨false,2266⟩,⟨false,2781⟩⟩, ⟨⟨true,551⟩,⟨true,59⟩⟩], [
        ⟨⟨false,14900385920433⟩,⟨false,14915085265579⟩⟩,
        ⟨⟨true,1358319487709⟩,⟨true,1355632939317⟩⟩,
        ⟨⟨false,134152344503⟩,⟨false,134534594548⟩⟩,
        ⟨⟨true,13793456345⟩,⟨true,13742535802⟩⟩, ⟨⟨false,1442073173⟩,⟨false,1448643170⟩⟩,
        ⟨⟨true,154737085⟩,⟨true,153904409⟩⟩, ⟨⟨false,16638685⟩,⟨false,16743323⟩⟩,
        ⟨⟨true,1830423⟩,⟨true,1817048⟩⟩, ⟨⟨false,199938⟩,⟨false,201991⟩⟩,
        ⟨⟨true,22639⟩,⟨true,21964⟩⟩, ⟨⟨false,2282⟩,⟨false,2795⟩⟩, ⟨⟨true,553⟩,⟨true,60⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14936329972174⟩,⟨false,14951046690204⟩⟩, [
        ⟨⟨false,14869300195103⟩,⟨false,14884046069314⟩⟩,
        ⟨⟨true,1350155397272⟩,⟨true,1347469352937⟩⟩,
        ⟨⟨false,133479820841⟩,⟨false,133861260920⟩⟩,
        ⟨⟨true,13714667128⟩,⟨true,13663911036⟩⟩, ⟨⟨false,1433832542⟩,⟨false,1440376922⟩⟩,
        ⟨⟨true,153823642⟩,⟨true,152994557⟩⟩, ⟨⟨false,16538854⟩,⟨false,16643048⟩⟩,
        ⟨⟨true,1819294⟩,⟨true,1805947⟩⟩, ⟨⟨false,198688⟩,⟨false,200775⟩⟩,
        ⟨⟨true,22514⟩,⟨true,21798⟩⟩, ⟨⟨false,2250⟩,⟨false,2813⟩⟩, ⟨⟨true,567⟩,⟨true,27⟩⟩], [
        ⟨⟨false,14936329972174⟩,⟨false,14951046690204⟩⟩,
        ⟨⟨true,1357020946916⟩,⟨true,1354331499848⟩⟩,
        ⟨⟨false,134199949070⟩,⟨false,134582390467⟩⟩,
        ⟨⟨true,13791685795⟩,⟨true,13740755153⟩⟩, ⟨⟨false,1442139922⟩,⟨false,1448710454⟩⟩,
        ⟨⟨true,154734556⟩,⟨true,153901810⟩⟩, ⟨⟨false,16638761⟩,⟨false,16743447⟩⟩,
        ⟨⟨true,1830439⟩,⟨true,1817016⟩⟩, ⟨⟨false,199922⟩,⟨false,202023⟩⟩,
        ⟨⟨true,22655⟩,⟨true,21932⟩⟩, ⟨⟨false,2266⟩,⟨false,2827⟩⟩, ⟨⟨true,569⟩,⟨true,28⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14956926444260⟩,⟨false,14971656578234⟩⟩, [
        ⟨⟨false,14889869066342⟩,⟨false,14904628415474⟩⟩,
        ⟨⟨true,1349095484650⟩,⟨true,1346407428094⟩⟩,
        ⟨⟨false,133534835671⟩,⟨false,133916455602⟩⟩,
        ⟨⟨true,13711790637⟩,⟨true,13661021356⟩⟩, ⟨⟨false,1433984009⟩,⟨false,1440529317⟩⟩,
        ⟨⟨true,153815632⟩,⟨true,152986441⟩⟩, ⟨⟨false,16539258⟩,⟨false,16643506⟩⟩,
        ⟨⟨true,1819295⟩,⟨true,1805900⟩⟩, ⟨⟨false,198672⟩,⟨false,200807⟩⟩,
        ⟨⟨true,22530⟩,⟨true,21766⟩⟩, ⟨⟨false,2234⟩,⟨false,2845⟩⟩, ⟨⟨true,583⟩,⟨false,5⟩⟩], [
        ⟨⟨false,14956926444260⟩,⟨false,14971656578234⟩⟩,
        ⟨⟨true,1355959591219⟩,⟨true,1353268132987⟩⟩,
        ⟨⟨false,134255039899⟩,⟨false,134637661186⟩⟩,
        ⟨⟨true,13788805274⟩,⟨true,13737861436⟩⟩, ⟨⟨false,1442291604⟩,⟨false,1448863061⟩⟩,
        ⟨⟨true,154726535⟩,⟨true,153893682⟩⟩, ⟨⟨false,16639167⟩,⟨false,16743905⟩⟩,
        ⟨⟨true,1830440⟩,⟨true,1816969⟩⟩, ⟨⟨false,199906⟩,⟨false,202055⟩⟩,
        ⟨⟨true,22671⟩,⟨true,21900⟩⟩, ⟨⟨false,2250⟩,⟨false,2859⟩⟩, ⟨⟨true,585⟩,⟨false,4⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14968621952809⟩,⟨false,14983361724458⟩⟩, [
        ⟨⟨false,14901538170054⟩,⟨false,14916307195293⟩⟩,
        ⟨⟨true,1348313477006⟩,⟨true,1345623991534⟩⟩,
        ⟨⟨false,133587469437⟩,⟨false,133969243207⟩⟩,
        ⟨⟨true,13708232537⟩,⟨true,13657448937⟩⟩, ⟨⟨false,1434225579⟩,⟨false,1440772146⟩⟩,
        ⟨⟨true,153799183⟩,⟨true,152969842⟩⟩, ⟨⟨false,16540362⟩,⟨false,16644666⟩⟩,
        ⟨⟨true,1819243⟩,⟨true,1805797⟩⟩, ⟨⟨false,198656⟩,⟨false,200839⟩⟩,
        ⟨⟨true,22546⟩,⟨true,21734⟩⟩, ⟨⟨false,2218⟩,⟨false,2877⟩⟩, ⟨⟨true,599⟩,⟨false,37⟩⟩], [
        ⟨⟨false,14968621952809⟩,⟨false,14983361724458⟩⟩,
        ⟨⟨true,1355175798529⟩,⟨true,1352482912084⟩⟩,
        ⟨⟨false,134307794860⟩,⟨false,134690570077⟩⟩,
        ⟨⟨true,13785238911⟩,⟨true,13734280740⟩⟩, ⟨⟨false,1442533743⟩,⟨false,1449106457⟩⟩,
        ⟨⟨true,154710044⟩,⟨true,153877043⟩⟩, ⟨⟨false,16640274⟩,⟨false,16745071⟩⟩,
        ⟨⟨true,1830387⟩,⟨true,1816866⟩⟩, ⟨⟨false,199890⟩,⟨false,202087⟩⟩,
        ⟨⟨true,22687⟩,⟨true,21868⟩⟩, ⟨⟨false,2234⟩,⟨false,2891⟩⟩, ⟨⟨true,601⟩,⟨false,36⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14975203164316⟩,⟨false,14989949526188⟩⟩, [
        ⟨⟨false,14908096871913⟩,⟨false,14922872508816⟩⟩,
        ⟨⟨true,1347771849133⟩,⟨true,1345081353878⟩⟩,
        ⟨⟨false,133632327408⟩,⟨false,134014225290⟩⟩,
        ⟨⟨true,13704506606⟩,⟨true,13653709132⟩⟩, ⟨⟨false,1434535952⟩,⟨false,1441083990⟩⟩,
        ⟨⟨true,153773275⟩,⟨true,152943744⟩⟩, ⟨⟨false,16542510⟩,⟨false,16646877⟩⟩,
        ⟨⟨true,1819083⟩,⟨true,1805589⟩⟩, ⟨⟨false,198647⟩,⟨false,200878⟩⟩,
        ⟨⟨true,22562⟩,⟨true,21702⟩⟩, ⟨⟨false,2202⟩,⟨false,2909⟩⟩, ⟨⟨true,615⟩,⟨false,69⟩⟩], [
        ⟨⟨false,14975203164316⟩,⟨false,14989949526188⟩⟩,
        ⟨⟨true,1354632300919⟩,⟨true,1351938404795⟩⟩,
        ⟨⟨false,134352808583⟩,⟨false,134735708060⟩⟩,
        ⟨⟨true,13781499968⟩,⟨true,13730527896⟩⟩, ⟨⟨false,1442845207⟩,⟨false,1449419393⟩⟩,
        ⟨⟨true,154684043⟩,⟨true,153850852⟩⟩, ⟨⟨false,16642430⟩,⟨false,16747290⟩⟩,
        ⟨⟨true,1830227⟩,⟨true,1816657⟩⟩, ⟨⟨false,199881⟩,⟨false,202126⟩⟩,
        ⟨⟨true,22703⟩,⟨true,21836⟩⟩, ⟨⟨false,2218⟩,⟨false,2923⟩⟩, ⟨⟨true,617⟩,⟨false,68⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14978873054336⟩,⟨false,14993623758909⟩⟩, [
        ⟨⟨false,14911749033640⟩,⟨false,14926529023015⟩⟩,
        ⟨⟨true,1347413102837⟩,⟨true,1344721906744⟩⟩,
        ⟨⟨false,133667639608⟩,⟨false,134049633986⟩⟩,
        ⟨⟨true,13701023602⟩,⟨true,13650213659⟩⟩, ⟨⟨false,1434880203⟩,⟨false,1441429788⟩⟩,
        ⟨⟨true,153739199⟩,⟨true,152909446⟩⟩, ⟨⟨false,16545870⟩,⟨false,16650306⟩⟩,
        ⟨⟨true,1818771⟩,⟨true,1805226⟩⟩, ⟨⟨false,198656⟩,⟨false,200935⟩⟩,
        ⟨⟨true,22578⟩,⟨true,21670⟩⟩, ⟨⟨false,2186⟩,⟨false,2941⟩⟩, ⟨⟨true,631⟩,⟨false,101⟩⟩], [
        ⟨⟨false,14978873054336⟩,⟨false,14993623758909⟩⟩,
        ⟨⟨true,1354271805939⟩,⟨true,1351577208553⟩⟩,
        ⟨⟨false,134388293624⟩,⟨false,134771289784⟩⟩,
        ⟨⟨true,13777999844⟩,⟨true,13727015273⟩⟩, ⟨⟨false,1443191159⟩,⟨false,1449766897⟩⟩,
        ⟨⟨true,154649797⟩,⟨true,153816383⟩⟩, ⟨⟨false,16645808⟩,⟨false,16750736⟩⟩,
        ⟨⟨true,1829912⟩,⟨true,1816293⟩⟩, ⟨⟨false,199890⟩,⟨false,202183⟩⟩,
        ⟨⟨true,22719⟩,⟨true,21804⟩⟩, ⟨⟨false,2202⟩,⟨false,2955⟩⟩, ⟨⟨true,633⟩,⟨false,100⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14980901020531⟩,⟨false,14995654503307⟩⟩, [
        ⟨⟨false,14913763834987⟩,⟨false,14928546605259⟩⟩,
        ⟨⟨true,1347183505851⟩,⟨true,1344491833480⟩⟩,
        ⟨⟨false,133693844075⟩,⟨false,134075911355⟩⟩,
        ⟨⟨true,13698028193⟩,⟨true,13647207674⟩⟩, ⟨⟨false,1435223124⟩,⟨false,1441774215⟩⟩,
        ⟨⟨true,153699898⟩,⟨true,152869901⟩⟩, ⟨⟨false,16550363⟩,⟨false,16654872⟩⟩,
        ⟨⟨true,1818276⟩,⟨true,1804678⟩⟩, ⟨⟨false,198693⟩,⟨false,201020⟩⟩,
        ⟨⟨true,22594⟩,⟨true,21638⟩⟩, ⟨⟨false,2170⟩,⟨false,2973⟩⟩, ⟨⟨true,647⟩,⟨false,133⟩⟩], [
        ⟨⟨false,14980901020531⟩,⟨false,14995654503307⟩⟩,
        ⟨⟨true,1354040704055⟩,⟨true,1351345629612⟩⟩,
        ⟨⟨false,134414670390⟩,⟨false,134797739662⟩⟩,
        ⟨⟨true,13774984677⟩,⟨true,13723989493⟩⟩, ⟨⟨false,1443536350⟩,⟨false,1450113599⟩⟩,
        ⟨⟨true,154610235⟩,⟨true,153776575⟩⟩, ⟨⟨false,16650330⟩,⟨false,16755333⟩⟩,
        ⟨⟨true,1829412⟩,⟨true,1815741⟩⟩, ⟨⟨false,199927⟩,⟨false,202268⟩⟩,
        ⟨⟨true,22735⟩,⟨true,21772⟩⟩, ⟨⟨false,2186⟩,⟨false,2987⟩⟩, ⟨⟨true,649⟩,⟨false,132⟩⟩,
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
        (hz : (⟨⟨true,854084925148⟩,⟨true,844267857042⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,854084925148⟩,⟨true,844267857042⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z12B1
