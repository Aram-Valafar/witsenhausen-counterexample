import Discharge.CalEarly.P3Z24D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z24B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z24D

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

private def midA : Iv := ⟨⟨false,22432313791603⟩,⟨false,22434352697677⟩⟩
private def halfA : Iv := ⟨⟨false,4007275548783⟩,⟨false,4007338867123⟩⟩
private def midB : Iv := ⟨⟨false,30605822284401⟩,⟨false,30606873396608⟩⟩
private def halfB : Iv := ⟨⟨false,4165181831808⟩,⟨false,4166232944015⟩⟩
private def midDiff : Iv := ⟨⟨true,8173508492800⟩,⟨true,8172520698929⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134191442368⟩,⟨true,4134139130232⟩⟩,
    ⟨⟨false,131934107141⟩,⟨false,131935034034⟩⟩, ⟨⟨false,1168494396⟩,⟨false,1168585287⟩⟩,
    ⟨⟨true,13627431⟩,⟨true,13627301⟩⟩, ⟨⟨true,1037110⟩,⟨true,1037019⟩⟩,
    ⟨⟨false,10984⟩,⟨false,10988⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134136665667⟩,⟨false,4134193942865⟩⟩,
    ⟨⟨false,132538447275⟩,⟨false,132574466206⟩⟩, ⟨⟨false,1469220328⟩,⟨false,1469891924⟩⟩,
    ⟨⟨true,12680428⟩,⟨true,12667678⟩⟩, ⟨⟨true,1332437⟩,⟨true,1331157⟩⟩,
    ⟨⟨false,5894⟩,⟨false,5917⟩⟩, ⟨⟨false,2069⟩,⟨false,2078⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1775249700234⟩,⟨false,1775830947618⟩⟩, [
        ⟨⟨false,1764125120396⟩,⟨false,1764711616777⟩⟩,
        ⟨⟨true,197738845496⟩,⟨true,197582427554⟩⟩,
        ⟨⟨false,22159744936⟩,⟨false,22187689840⟩⟩, ⟨⟨true,2493039400⟩,⟨true,2488707099⟩⟩,
        ⟨⟨false,279878510⟩,⟨false,280502917⟩⟩, ⟨⟨true,31603141⟩,⟨true,31517023⟩⟩,
        ⟨⟨false,3553788⟩,⟨false,3565347⟩⟩, ⟨⟨true,402769⟩,⟨true,401226⟩⟩,
        ⟨⟨false,45343⟩,⟨false,45571⟩⟩, ⟨⟨true,5183⟩,⟨true,5112⟩⟩,
        ⟨⟨false,557⟩,⟨false,609⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1775249700234⟩,⟨false,1775830947618⟩⟩,
        ⟨⟨true,198988240251⟩,⟨true,198831812046⟩⟩,
        ⟨⟨false,22300251102⟩,⟨false,22328266032⟩⟩, ⟨⟨true,2508877694⟩,⟨true,2504529584⟩⟩,
        ⟨⟨false,281662641⟩,⟨false,282289739⟩⟩, ⟨⟨true,31804989⟩,⟨true,31718462⟩⟩,
        ⟨⟨false,3576564⟩,⟨false,3588176⟩⟩, ⟨⟨true,405354⟩,⟨true,403802⟩⟩,
        ⟨⟨false,45635⟩,⟨false,45864⟩⟩, ⟨⟨true,5217⟩,⟨true,5145⟩⟩,
        ⟨⟨false,561⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3072807470568⟩,⟨false,3073764334492⟩⟩, [
        ⟨⟨false,3055514287225⟩,⟨false,3056480238710⟩⟩,
        ⟨⟨true,323735496380⟩,⟨true,323475730232⟩⟩,
        ⟨⟨false,34455182131⟩,⟨false,34499865436⟩⟩, ⟨⟨true,3698363798⟩,⟨true,3691727376⟩⟩,
        ⟨⟨false,397796393⟩,⟨false,398713592⟩⟩, ⟨⟨true,43217154⟩,⟨true,43095525⟩⟩,
        ⟨⟨false,4692655⟩,⟨false,4708415⟩⟩, ⟨⟨true,515478⟩,⟨true,513424⟩⟩,
        ⟨⟨false,56397⟩,⟨false,56720⟩⟩, ⟨⟨true,6307⟩,⟨true,6182⟩⟩,
        ⟨⟨false,641⟩,⟨false,742⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3072807470568⟩,⟨false,3073764334492⟩⟩,
        ⟨⟨true,325588408580⟩,⟨true,325328672922⟩⟩,
        ⟨⟨false,34654848450⟩,⟨false,34699631387⟩⟩, ⟨⟨true,3720017433⟩,⟨true,3713358925⟩⟩,
        ⟨⟨false,400151916⟩,⟨false,401072767⟩⟩, ⟨⟨true,43475428⟩,⟨true,43353264⟩⟩,
        ⟨⟨false,4720989⟩,⟨false,4736818⟩⟩, ⟨⟨true,518616⟩,⟨true,516548⟩⟩,
        ⟨⟨false,56742⟩,⟨false,57070⟩⟩, ⟨⟨true,6347⟩,⟨true,6219⟩⟩,
        ⟨⟨false,645⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4013376950215⟩,⟨false,4014570450671⟩⟩, [
        ⟨⟨false,3992844974015⟩,⟨false,3994050192091⟩⟩,
        ⟨⟨true,401511757853⟩,⟨true,401184020152⟩⟩,
        ⟨⟨false,40913986631⟩,⟨false,40968437437⟩⟩, ⟨⟨true,4237716424⟩,⟨true,4229913107⟩⟩,
        ⟨⟨false,442752565⟩,⟨false,443797585⟩⟩, ⟨⟨true,46994945⟩,⟨true,46859972⟩⟩,
        ⟨⟨false,5008613⟩,⟨false,5025748⟩⟩, ⟨⟨true,542209⟩,⟨true,539990⟩⟩,
        ⟨⟨false,58616⟩,⟨false,58998⟩⟩, ⟨⟨true,6522⟩,⟨true,6346⟩⟩,
        ⟨⟨false,632⟩,⟨false,782⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4013376950215⟩,⟨false,4014570450671⟩⟩,
        ⟨⟨true,403634505654⟩,⟨true,403306840064⟩⟩,
        ⟨⟨false,41136196723⟩,⟨false,41190758916⟩⟩, ⟨⟨true,4261260100⟩,⟨true,4253432398⟩⟩,
        ⟨⟨false,445266537⟩,⟨false,446315516⟩⟩, ⟨⟨true,47266583⟩,⟨true,47131042⟩⟩,
        ⟨⟨false,5038072⟩,⟨false,5055276⟩⟩, ⟨⟨true,545444⟩,⟨true,543211⟩⟩,
        ⟨⟨false,58968⟩,⟨false,59356⟩⟩, ⟨⟨true,6562⟩,⟨true,6383⟩⟩,
        ⟨⟨false,636⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4689540858837⟩,⟨false,4690878885522⟩⟩, [
        ⟨⟨false,4667427589812⟩,⟨false,4668779020833⟩⟩,
        ⟨⟨true,447597862252⟩,⟨true,447225494231⟩⟩,
        ⟨⟨false,44068376858⟩,⟨false,44128341315⟩⟩, ⟨⟨true,4455191819⟩,⟨true,4446834738⟩⟩,
        ⟨⟨false,457724360⟩,⟨false,458820079⟩⟩, ⟨⟨true,48036380⟩,⟨true,47896974⟩⟩,
        ⟨⟨false,5080673⟩,⟨false,5098209⟩⟩, ⟨⟨true,547285⟩,⟨true,544996⟩⟩,
        ⟨⟨false,58943⟩,⟨false,59376⟩⟩, ⟨⟨true,6571⟩,⟨true,6346⟩⟩,
        ⟨⟨false,616⟩,⟨false,814⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4689540858837⟩,⟨false,4690878885522⟩⟩,
        ⟨⟨true,449829325252⟩,⟨true,449457057335⟩⟩,
        ⟨⟨false,44298092391⟩,⟨false,44358172562⟩⟩, ⟨⟨true,4479256108⟩,⟨true,4470873895⟩⟩,
        ⟨⟨false,460274466⟩,⟨false,461374224⟩⟩, ⟨⟨true,48310548⟩,⟨true,48170565⟩⟩,
        ⟨⟨false,5110308⟩,⟨false,5127916⟩⟩, ⟨⟨true,550536⟩,⟨true,548229⟩⟩,
        ⟨⟨false,59295⟩,⟨false,59734⟩⟩, ⟨⟨true,6611⟩,⟨true,6384⟩⟩,
        ⟨⟨false,620⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5171610755971⟩,⟨false,5173033601315⟩⟩, [
        ⟨⟨false,5148801713553⟩,⟨false,5150238962268⟩⟩,
        ⟨⟨true,473395646136⟩,⟨true,472993951703⟩⟩,
        ⟨⟨false,45456413299⟩,⟨false,45519345150⟩⟩, ⟨⟨true,4530652734⟩,⟨true,4522056591⟩⟩,
        ⟨⟨false,461824747⟩,⟨false,462937957⟩⟩, ⟨⟨true,48262375⟩,⟨true,48121731⟩⟩,
        ⟨⟨false,5093044⟩,⟨false,5110695⟩⟩, ⟨⟨true,548000⟩,⟨true,545659⟩⟩,
        ⟨⟨false,58957⟩,⟨false,59438⟩⟩, ⟨⟨true,6603⟩,⟨true,6330⟩⟩,
        ⟨⟨false,600⟩,⟨false,846⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5171610755971⟩,⟨false,5173033601315⟩⟩,
        ⟨⟨true,475664800732⟩,⟨true,475263220899⟩⟩,
        ⟨⟨false,45688184223⟩,⟨false,45751233242⟩⟩, ⟨⟨true,4554829901⟩,⟨true,4546208418⟩⟩,
        ⟨⟨false,464381064⟩,⟨false,465498328⟩⟩, ⟨⟨true,48536889⟩,⟨true,48395667⟩⟩,
        ⟨⟨false,5122699⟩,⟨false,5140422⟩⟩, ⟨⟨true,551253⟩,⟨true,548892⟩⟩,
        ⟨⟨false,59309⟩,⟨false,59796⟩⟩, ⟨⟨true,6643⟩,⟨true,6368⟩⟩,
        ⟨⟨false,604⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5512462062037⟩,⟨false,5513932011652⟩⟩, [
        ⟨⟨false,5489393599688⟩,⟨false,5490878482203⟩⟩,
        ⟨⟨true,486610188291⟩,⟨true,486189146468⟩⟩,
        ⟨⟨false,45973777468⟩,⟨false,46038189259⟩⟩, ⟨⟨true,4551258875⟩,⟨true,4542574014⟩⟩,
        ⟨⟨false,462647156⟩,⟨false,463765212⟩⟩, ⟨⟨true,48295934⟩,⟨true,48155011⟩⟩,
        ⟨⟨false,5094380⟩,⟨false,5112090⟩⟩, ⟨⟨true,548079⟩,⟨true,545690⟩⟩,
        ⟨⟨false,58941⟩,⟨false,59470⟩⟩, ⟨⟨true,6635⟩,⟨true,6314⟩⟩,
        ⟨⟨false,584⟩,⟨false,878⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5512462062037⟩,⟨false,5513932011652⟩⟩,
        ⟨⟨true,488889625140⟩,⟨true,488468703520⟩⟩,
        ⟨⟨false,46205960770⟩,⟨false,46270490143⟩⟩, ⟨⟨true,4575452783⟩,⟨true,4566742538⟩⟩,
        ⟨⟨false,465204153⟩,⟨false,466326270⟩⟩, ⟨⟨true,48570477⟩,⟨true,48428975⟩⟩,
        ⟨⟨false,5124036⟩,⟨false,5141819⟩⟩, ⟨⟨true,551333⟩,⟨true,548923⟩⟩,
        ⟨⟨false,59293⟩,⟨false,59828⟩⟩, ⟨⟨true,6675⟩,⟨true,6352⟩⟩,
        ⟨⟨false,588⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5751472481507⟩,⟨false,5752966449714⟩⟩, [
        ⟨⟨false,5728333397887⟩,⟨false,5729842529077⟩⟩,
        ⟨⟨true,492330118499⟩,⟨true,491896218281⟩⟩,
        ⟨⟨false,46114448030⟩,⟨false,46179497124⟩⟩, ⟨⟨true,4554849274⟩,⟨true,4546139660⟩⟩,
        ⟨⟨false,462739735⟩,⟨false,463858699⟩⟩, ⟨⟨true,48298438⟩,⟨true,48157445⟩⟩,
        ⟨⟨false,5094422⟩,⟨false,5112181⟩⟩, ⟨⟨true,548111⟩,⟨true,545674⟩⟩,
        ⟨⟨false,58925⟩,⟨false,59502⟩⟩, ⟨⟨true,6667⟩,⟨true,6298⟩⟩,
        ⟨⟨false,568⟩,⟨false,910⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5751472481507⟩,⟨false,5752966449714⟩⟩,
        ⟨⟨true,494611344033⟩,⟨true,494177565275⟩⟩,
        ⟨⟨false,46346677809⟩,⟨false,46411844578⟩⟩, ⟨⟨true,4579044422⟩,⟨true,4570309418⟩⟩,
        ⟨⟨false,465296765⟩,⟨false,466419790⟩⟩, ⟨⟨true,48572981⟩,⟨true,48431411⟩⟩,
        ⟨⟨false,5124078⟩,⟨false,5141910⟩⟩, ⟨⟨true,551365⟩,⟨true,548907⟩⟩,
        ⟨⟨false,59277⟩,⟨false,59860⟩⟩, ⟨⟨true,6707⟩,⟨true,6336⟩⟩,
        ⟨⟨false,572⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5917685725967⟩,⟨false,5919190138071⟩⟩, [
        ⟨⟨false,5894538368939⟩,⟨false,5896057998019⟩⟩,
        ⟨⟨true,493828051051⟩,⟨true,493385515582⟩⟩,
        ⟨⟨false,46130850368⟩,⟨false,46196079166⟩⟩, ⟨⟨true,4555052598⟩,⟨true,4546339684⟩⟩,
        ⟨⟨false,462742302⟩,⟨false,463861361⟩⟩, ⟨⟨true,48298501⟩,⟨true,48157459⟩⟩,
        ⟨⟨false,5094406⟩,⟨false,5112213⟩⟩, ⟨⟨true,548143⟩,⟨true,545658⟩⟩,
        ⟨⟨false,58909⟩,⟨false,59534⟩⟩, ⟨⟨true,6699⟩,⟨true,6282⟩⟩,
        ⟨⟨false,552⟩,⟨false,942⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5917685725967⟩,⟨false,5919190138071⟩⟩,
        ⟨⟨true,496109377434⟩,⟨true,495666963402⟩⟩,
        ⟨⟨false,46363081447⟩,⟨false,46428427935⟩⟩, ⟨⟨true,4579247764⟩,⟨true,4570509459⟩⟩,
        ⟨⟨false,465299332⟩,⟨false,466422452⟩⟩, ⟨⟨true,48573044⟩,⟨true,48431425⟩⟩,
        ⟨⟨false,5124062⟩,⟨false,5141942⟩⟩, ⟨⟨true,551397⟩,⟨true,548891⟩⟩,
        ⟨⟨false,59261⟩,⟨false,59892⟩⟩, ⟨⟨true,6739⟩,⟨true,6320⟩⟩,
        ⟨⟨false,556⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6032317035261⟩,⟨false,6033828608228⟩⟩, [
        ⟨⟨false,6009166529750⟩,⟨false,6010693347355⟩⟩,
        ⟨⟨true,493142637414⟩,⟨true,492694216769⟩⟩,
        ⟨⟨false,46137079686⟩,⟨false,46202388144⟩⟩, ⟨⟨true,4554988691⟩,⟨true,4546274560⟩⟩,
        ⟨⟨false,462742988⟩,⟨false,463862105⟩⟩, ⟨⟨true,48298514⟩,⟨true,48157424⟩⟩,
        ⟨⟨false,5094390⟩,⟨false,5112245⟩⟩, ⟨⟨true,548160⟩,⟨true,545627⟩⟩,
        ⟨⟨false,58893⟩,⟨false,59566⟩⟩, ⟨⟨true,6716⟩,⟨true,6251⟩⟩,
        ⟨⟨false,536⟩,⟨false,974⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6032317035261⟩,⟨false,6033828608228⟩⟩,
        ⟨⟨true,495423931398⟩,⟨true,494975632472⟩⟩,
        ⟨⟨false,46369311118⟩,⟨false,46434737274⟩⟩, ⟨⟨true,4579183853⟩,⟨true,4570444331⟩⟩,
        ⟨⟨false,465300018⟩,⟨false,466423196⟩⟩, ⟨⟨true,48573057⟩,⟨true,48431390⟩⟩,
        ⟨⟨false,5124046⟩,⟨false,5141974⟩⟩, ⟨⟨true,551414⟩,⟨true,548860⟩⟩,
        ⟨⟨false,59245⟩,⟨false,59924⟩⟩, ⟨⟨true,6756⟩,⟨true,6289⟩⟩,
        ⟨⟨false,540⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6110719300703⟩,⟨false,6112239063309⟩⟩, [
        ⟨⟨false,6087550629920⟩,⟨false,6089085714943⟩⟩,
        ⟨⟨true,491493627007⟩,⟨true,491041130232⟩⟩,
        ⟨⟨false,46173246208⟩,⟨false,46238717420⟩⟩, ⟨⟨true,4554165167⟩,⟨true,4545445334⟩⟩,
        ⟨⟨false,462762355⟩,⟨false,463881678⟩⟩, ⟨⟨true,48298069⟩,⟨true,48156927⟩⟩,
        ⟨⟨false,5094380⟩,⟨false,5112283⟩⟩, ⟨⟨true,548176⟩,⟨true,545595⟩⟩,
        ⟨⟨false,58877⟩,⟨false,59598⟩⟩, ⟨⟨true,6732⟩,⟨true,6219⟩⟩,
        ⟨⟨false,520⟩,⟨false,1006⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6110719300703⟩,⟨false,6112239063309⟩⟩,
        ⟨⟨true,493774507227⟩,⟨true,493322133209⟩⟩,
        ⟨⟨false,46405487379⟩,⟨false,46471076283⟩⟩, ⟨⟨true,4578360094⟩,⟨true,4569614871⟩⟩,
        ⟨⟨false,465319392⟩,⟨false,466442777⟩⟩, ⟨⟨true,48572612⟩,⟨true,48430893⟩⟩,
        ⟨⟨false,5124036⟩,⟨false,5142012⟩⟩, ⟨⟨true,551430⟩,⟨true,548828⟩⟩,
        ⟨⟨false,59229⟩,⟨false,59956⟩⟩, ⟨⟨true,6772⟩,⟨true,6257⟩⟩,
        ⟨⟨false,524⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6163899606786⟩,⟨false,6165427173874⟩⟩, [
        ⟨⟨false,6140695578260⟩,⟨false,6142238558412⟩⟩,
        ⟨⟨true,489571831204⟩,⟨true,489116473596⟩⟩,
        ⟨⟨false,46243748372⟩,⟨false,46309415358⟩⟩, ⟨⟨true,4551542327⟩,⟨true,4542811805⟩⟩,
        ⟨⟨false,462861220⟩,⟨false,463981130⟩⟩, ⟨⟨true,48294315⟩,⟨true,48153101⟩⟩,
        ⟨⟨false,5094501⟩,⟨false,5112453⟩⟩, ⟨⟨true,548192⟩,⟨true,545563⟩⟩,
        ⟨⟨false,58861⟩,⟨false,59630⟩⟩, ⟨⟨true,6748⟩,⟨true,6187⟩⟩,
        ⟨⟨false,504⟩,⟨false,1038⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6163899606786⟩,⟨false,6165427173874⟩⟩,
        ⟨⟨true,491851396030⟩,⟨true,491396162842⟩⟩,
        ⟨⟨false,46476039148⟩,⟨false,46541823813⟩⟩, ⟨⟨true,4575735360⟩,⟨true,4566979446⟩⟩,
        ⟨⟨false,465418330⟩,⟨false,466542301⟩⟩, ⟨⟨true,48568853⟩,⟨true,48427065⟩⟩,
        ⟨⟨false,5124157⟩,⟨false,5142182⟩⟩, ⟨⟨true,551446⟩,⟨true,548796⟩⟩,
        ⟨⟨false,59213⟩,⟨false,59988⟩⟩, ⟨⟨true,6788⟩,⟨true,6225⟩⟩,
        ⟨⟨false,508⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6199673805443⟩,⟨false,6201208146881⟩⟩, [
        ⟨⟨false,6176422210689⟩,⟨false,6177972049053⟩⟩,
        ⟨⟨true,487737257792⟩,⟨true,487279869296⟩⟩,
        ⟨⟨false,46338634565⟩,⟨false,46404496412⟩⟩, ⟨⟨true,4546599392⟩,⟨true,4537854314⟩⟩,
        ⟨⟨false,463120505⟩,⟨false,464241453⟩⟩, ⟨⟨true,48280643⟩,⟨true,48139317⟩⟩,
        ⟨⟨false,5095205⟩,⟨false,5113209⟩⟩, ⟨⟨true,548177⟩,⟨true,545500⟩⟩,
        ⟨⟨false,58845⟩,⟨false,59662⟩⟩, ⟨⟨true,6764⟩,⟨true,6155⟩⟩,
        ⟨⟨false,488⟩,⟨false,1070⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6199673805443⟩,⟨false,6201208146881⟩⟩,
        ⟨⟨true,490014344840⟩,⟨true,489557082677⟩⟩,
        ⟨⟨false,46571055328⟩,⟨false,46637034866⟩⟩, ⟨⟨true,4570785559⟩,⟨true,4562015082⟩⟩,
        ⟨⟨false,465677982⟩,⟨false,466802990⟩⟩, ⟨⟨true,48555159⟩,⟨true,48413262⟩⟩,
        ⟨⟨false,5124863⟩,⟨false,5142938⟩⟩, ⟨⟨true,551431⟩,⟨true,548733⟩⟩,
        ⟨⟨false,59197⟩,⟨false,60020⟩⟩, ⟨⟨true,6804⟩,⟨true,6193⟩⟩,
        ⟨⟨false,492⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6223540147246⟩,⟨false,6225080032448⟩⟩, [
        ⟨⟨false,6200235368411⟩,⟨false,6201790819256⟩⟩,
        ⟨⟨true,486151216699⟩,⟨true,485692374095⟩⟩,
        ⟨⟨false,46444725302⟩,⟨false,46510763596⟩⟩, ⟨⟨true,4539472160⟩,⟨true,4530710146⟩⟩,
        ⟨⟨false,463601355⟩,⟨false,464723814⟩⟩, ⟨⟨true,48248087⟩,⟨true,48106590⟩⟩,
        ⟨⟨false,5097397⟩,⟨false,5115459⟩⟩, ⟨⟨true,548050⟩,⟨true,545324⟩⟩,
        ⟨⟨false,58831⟩,⟨false,59696⟩⟩, ⟨⟨true,6780⟩,⟨true,6123⟩⟩,
        ⟨⟨false,472⟩,⟨false,1102⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6223540147246⟩,⟨false,6225080032448⟩⟩,
        ⟨⟨true,488424730908⟩,⟨true,487966016453⟩⟩,
        ⟨⟨false,46677387123⟩,⟨false,46743543151⟩⟩, ⟨⟨true,4563641994⟩,⟨true,4554854571⟩⟩,
        ⟨⟨false,466159945⟩,⟨false,467286464⟩⟩, ⟨⟨true,48522527⟩,⟨true,48380458⟩⟩,
        ⟨⟨false,5127063⟩,⟨false,5145194⟩⟩, ⟨⟨true,551304⟩,⟨true,548557⟩⟩,
        ⟨⟨false,59183⟩,⟨false,60054⟩⟩, ⟨⟨true,6820⟩,⟨true,6161⟩⟩,
        ⟨⟨false,476⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6239330748148⟩,⟨false,6240874983885⟩⟩, [
        ⟨⟨false,6215972858072⟩,⟨false,6217532711211⟩⟩,
        ⟨⟨true,484861999561⟩,⟨true,484402101031⟩⟩,
        ⟨⟨false,46550639730⟩,⟨false,46616829225⟩⟩, ⟨⟨true,4530745669⟩,⟨true,4521966005⟩⟩,
        ⟨⟨false,464322413⟩,⟨false,465446766⟩⟩, ⟨⟨true,48188356⟩,⟨true,48046626⟩⟩,
        ⟨⟨false,5102338⟩,⟨false,5120466⟩⟩, ⟨⟨true,547660⟩,⟨true,544884⟩⟩,
        ⟨⟨false,58842⟩,⟨false,59755⟩⟩, ⟨⟨true,6796⟩,⟨true,6091⟩⟩,
        ⟨⟨false,456⟩,⟨false,1134⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6239330748148⟩,⟨false,6240874983885⟩⟩,
        ⟨⟨true,487131137789⟩,⟨true,486671369078⟩⟩,
        ⟨⟨false,46783663135⟩,⟨false,46849970445⟩⟩, ⟨⟨true,4554885539⟩,⟨true,4546080444⟩⟩,
        ⟨⟨false,466883490⟩,⟨false,468011908⟩⟩, ⟨⟨true,48462589⟩,⟨true,48320286⟩⟩,
        ⟨⟨false,5132022⟩,⟨false,5150219⟩⟩, ⟨⟨true,550912⟩,⟨true,548116⟩⟩,
        ⟨⟨false,59194⟩,⟨false,60113⟩⟩, ⟨⟨true,6836⟩,⟨true,6129⟩⟩,
        ⟨⟨false,460⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6249691906625⟩,⟨false,6251239448152⟩⟩, [
        ⟨⟨false,6226284937602⟩,⟨false,6227848132903⟩⟩,
        ⟨⟨true,483858646262⟩,⟨true,483397966936⟩⟩,
        ⟨⟨false,46648464237⟩,⟨false,46714778668⟩⟩, ⟨⟨true,4521188362⟩,⟨true,4512391618⟩⟩,
        ⟨⟨false,465258075⟩,⟨false,466384574⟩⟩, ⟨⟨true,48096588⟩,⟨true,47954559⟩⟩,
        ⟨⟨false,5111338⟩,⟨false,5129542⟩⟩, ⟨⟨true,546794⟩,⟨true,543967⟩⟩,
        ⟨⟨false,58905⟩,⟨false,59867⟩⟩, ⟨⟨true,6812⟩,⟨true,6059⟩⟩,
        ⟨⟨false,440⟩,⟨false,1166⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6249691906625⟩,⟨false,6251239448152⟩⟩,
        ⟨⟨true,486122989447⟩,⟨true,485662441170⟩⟩,
        ⟨⟨false,46881957077⟩,⟨false,46948389452⟩⟩, ⟨⟨true,4545282176⟩,⟨true,4536459970⟩⟩,
        ⟨⟨false,467823678⟩,⟨false,468954250⟩⟩, ⟨⟨true,48370373⟩,⟨true,48227772⟩⟩,
        ⟨⟨false,5141065⟩,⟨false,5159339⟩⟩, ⟨⟨true,550042⟩,⟨true,547197⟩⟩,
        ⟨⟨false,59258⟩,⟨false,60226⟩⟩, ⟨⟨true,6852⟩,⟨true,6097⟩⟩,
        ⟨⟨false,444⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6256434311585⟩,⟨false,6257984299988⟩⟩, [
        ⟨⟨false,6232984526581⟩,⟨false,6234550192650⟩⟩,
        ⟨⟨true,483103338504⟩,⟨true,482642084316⟩⟩,
        ⟨⟨false,46733748139⟩,⟨false,46800163010⟩⟩, ⟨⟨true,4511543922⟩,⟨true,4502731505⟩⟩,
        ⟨⟨false,466350411⟩,⟨false,467479196⟩⟩, ⟨⟨true,47972696⟩,⟨true,47830316⟩⟩,
        ⟨⟨false,5125394⟩,⟨false,5143684⟩⟩, ⟨⟨true,545217⟩,⟨true,542336⟩⟩,
        ⟨⟨false,59064⟩,⟨false,60076⟩⟩, ⟨⟨true,6815⟩,⟨true,6014⟩⟩,
        ⟨⟨false,424⟩,⟨false,1198⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6256434311585⟩,⟨false,6257984299988⟩⟩,
        ⟨⟨true,485362839666⟩,⟨true,484901717215⟩⟩,
        ⟨⟨false,46967789392⟩,⟨false,47034322389⟩⟩, ⟨⟨true,4535575524⟩,⟨true,4526737599⟩⟩,
        ⟨⟨false,468923080⟩,⟨false,470055948⟩⟩, ⟨⟨true,48245676⟩,⟨true,48102721⟩⟩,
        ⟨⟨false,5155211⟩,⟨false,5173573⟩⟩, ⟨⟨true,548452⟩,⟨true,545556⟩⟩,
        ⟨⟨false,59419⟩,⟨false,60436⟩⟩, ⟨⟨true,6855⟩,⟨true,6052⟩⟩,
        ⟨⟨false,428⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5616799593712⟩,⟨false,5623580909428⟩⟩, [
        ⟨⟨false,5581248805394⟩,⟨false,5588036632535⟩⟩,
        ⟨⟨true,629310824003⟩,⟨true,628055181994⟩⟩,
        ⟨⟨false,70769783546⟩,⟨false,70967434939⟩⟩, ⟨⟨true,8013738257⟩,⟨true,7985014671⟩⟩,
        ⟨⟨false,902141484⟩,⟨false,906122017⟩⟩, ⟨⟨true,102590301⟩,⟨true,102055664⟩⟩,
        ⟨⟨false,11559907⟩,⟨false,11630175⟩⟩, ⟨⟨true,1320145⟩,⟨true,1311032⟩⟩,
        ⟨⟨false,148856⟩,⟨false,150052⟩⟩, ⟨⟨true,17092⟩,⟨true,16904⟩⟩,
        ⟨⟨false,1901⟩,⟨false,1971⟩⟩, ⟨⟨true,250⟩,⟨true,192⟩⟩], [
        ⟨⟨false,5616799593712⟩,⟨false,5623580909428⟩⟩,
        ⟨⟨true,633324566802⟩,⟨true,632066440020⟩⟩,
        ⟨⟨false,71222976421⟩,⟨false,71421277039⟩⟩, ⟨⟨true,8065122259⟩,⟨true,8036282999⟩⟩,
        ⟨⟨false,907948736⟩,⟨false,911947216⟩⟩, ⟨⟨true,103251518⟩,⟨true,102714294⟩⟩,
        ⟨⟨false,11634698⟩,⟨false,11705326⟩⟩, ⟨⟨true,1328697⟩,⟨true,1319535⟩⟩,
        ⟨⟨false,149822⟩,⟨false,151025⟩⟩, ⟨⟨true,17204⟩,⟨true,17016⟩⟩,
        ⟨⟨false,1915⟩,⟨false,1985⟩⟩, ⟨⟨true,251⟩,⟨true,194⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9148094465191⟩,⟨false,9158614921908⟩⟩, [
        ⟨⟨false,9095545568079⟩,⟨false,9106080087855⟩⟩,
        ⟨⟨true,974614572507⟩,⟨true,972696812094⟩⟩,
        ⟨⟨false,104628789785⟩,⟨false,104920905264⟩⟩,
        ⟨⟨true,11358307881⟩,⟨true,11317346172⟩⟩, ⟨⟨false,1230674173⟩,⟨false,1236155854⟩⟩,
        ⟨⟨true,135213508⟩,⟨true,134501032⟩⟩, ⟨⟨false,14769541⟩,⟨false,14860398⟩⟩,
        ⟨⟨true,1640536⟩,⟨true,1629052⟩⟩, ⟨⟨false,180403⟩,⟨false,181897⟩⟩,
        ⟨⟨true,20282⟩,⟨true,20017⟩⟩, ⟨⟨false,2187⟩,⟨false,2313⟩⟩, ⟨⟨true,308⟩,⟨true,197⟩⟩], [
        ⟨⟨false,9148094465191⟩,⟨false,9158614921908⟩⟩,
        ⟨⟨true,980301977004⟩,⟨true,978381000994⟩⟩,
        ⟨⟨false,105246917282⟩,⟨false,105539901613⟩⟩,
        ⟨⟨true,11426017193⟩,⟨true,11384903322⟩⟩, ⟨⟨false,1238092802⟩,⟨false,1243597532⟩⟩,
        ⟨⟨true,136035048⟩,⟨true,135319332⟩⟩, ⟨⟨false,14860177⟩,⟨false,14951476⟩⟩,
        ⟨⟨true,1650673⟩,⟨true,1639130⟩⟩, ⟨⟨false,181527⟩,⟨false,183027⟩⟩,
        ⟨⟨true,20410⟩,⟨true,20146⟩⟩, ⟨⟨false,2202⟩,⟨false,2328⟩⟩, ⟨⟨true,309⟩,⟨true,199⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11348413661954⟩,⟨false,11360937430368⟩⟩, [
        ⟨⟨false,11288170641537⟩,⟨false,11300714223824⟩⟩,
        ⟨⟨true,1158088075581⟩,⟨true,1155827729776⟩⟩,
        ⟨⟨false,119962326701⟩,⟨false,120298043326⟩⟩,
        ⟨⟨true,12650274924⟩,⟨true,12604377522⟩⟩, ⟨⟨false,1338962580⟩,⟨false,1344968970⟩⟩,
        ⟨⟨true,144399863⟩,⟨true,143633700⟩⟩, ⟨⟨false,15541519⟩,⟨false,15637754⟩⟩,
        ⟨⟨true,1706481⟩,⟨true,1694438⟩⟩, ⟨⟨false,185933⟩,⟨false,187521⟩⟩,
        ⟨⟨true,20785⟩,⟨true,20464⟩⟩, ⟨⟨false,2201⟩,⟨false,2379⟩⟩, ⟨⟨true,340⟩,⟨true,181⟩⟩], [
        ⟨⟨false,11348413661954⟩,⟨false,11360937430368⟩⟩,
        ⟨⟨true,1164421453547⟩,⟨true,1162157735004⟩⟩,
        ⟨⟨false,120634792380⟩,⟨false,120971445896⟩⟩,
        ⟨⟨true,12722577415⟩,⟨true,12676517412⟩⟩, ⟨⟨false,1346768595⟩,⟨false,1352799321⟩⟩,
        ⟨⟨true,145254366⟩,⟨true,144484822⟩⟩, ⟨⟨false,15634939⟩,⟨false,15731633⟩⟩,
        ⟨⟨true,1716855⟩,⟨true,1704754⟩⟩, ⟨⟨false,187077⟩,⟨false,188673⟩⟩,
        ⟨⟨true,20916⟩,⟨true,20594⟩⟩, ⟨⟨false,2216⟩,⟨false,2394⟩⟩, ⟨⟨true,341⟩,⟨true,183⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12707177686541⟩,⟨false,12720737029752⟩⟩, [
        ⟨⟨false,12643695775756⟩,⟨false,12657278575117⟩⟩,
        ⟨⟨true,1251642215832⟩,⟨true,1249207408776⟩⟩,
        ⟨⟨false,126418969866⟩,⟨false,126774030311⟩⟩,
        ⟨⟨true,13100194307⟩,⟨true,13052437452⟩⟩, ⟨⟨false,1370165824⟩,⟨false,1376338579⟩⟩,
        ⟨⟨true,146594620⟩,⟨true,145814169⟩⟩, ⟨⟨false,15694379⟩,⟨false,15791838⟩⟩,
        ⟨⟨true,1717349⟩,⟨true,1705172⟩⟩, ⟨⟨false,186669⟩,⟨false,188312⟩⟩,
        ⟨⟨true,20866⟩,⟨true,20493⟩⟩, ⟨⟨false,2185⟩,⟨false,2411⟩⟩, ⟨⟨true,372⟩,⟨true,165⟩⟩], [
        ⟨⟨false,12707177686541⟩,⟨false,12720737029752⟩⟩,
        ⟨⟨true,1258200365370⟩,⟨true,1255762178651⟩⟩,
        ⟨⟨false,127107088432⟩,⟨false,127463104735⟩⟩,
        ⟨⟨true,13173593271⟩,⟨true,13125671175⟩⟩, ⟨⟨false,1378048531⟩,⟨false,1384245902⟩⟩,
        ⟨⟨true,147454542⟩,⟨true,146670683⟩⟩, ⟨⟨false,15788179⟩,⟨false,15886101⟩⟩,
        ⟨⟨true,1727752⟩,⟨true,1715517⟩⟩, ⟨⟨false,187813⟩,⟨false,189465⟩⟩,
        ⟨⟨true,20997⟩,⟨true,20623⟩⟩, ⟨⟨false,2200⟩,⟨false,2426⟩⟩, ⟨⟨true,373⟩,⟨true,167⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13538767265273⟩,⟨false,13552837121303⟩⟩, [
        ⟨⟨false,13474055720043⟩,⟨false,13488151027001⟩⟩,
        ⟨⟨true,1296710007171⟩,⟨true,1294187604092⟩⟩,
        ⟨⟨false,128870321127⟩,⟨false,129233513113⟩⟩,
        ⟨⟨true,13235209951⟩,⟨true,13186817866⟩⟩, ⟨⟨false,1377574061⟩,⟨false,1383792611⟩⟩,
        ⟨⟨true,147008401⟩,⟨true,146224773⟩⟩, ⟨⟨false,15717239⟩,⟨false,15814942⟩⟩,
        ⟨⟨true,1718667⟩,⟨true,1706432⟩⟩, ⟨⟨false,186717⟩,⟨false,188409⟩⟩,
        ⟨⟨true,20898⟩,⟨true,20477⟩⟩, ⟨⟨false,2169⟩,⟨false,2443⟩⟩, ⟨⟨true,404⟩,⟨true,149⟩⟩], [
        ⟨⟨false,13538767265273⟩,⟨false,13552837121303⟩⟩,
        ⟨⟨true,1303335550208⟩,⟨true,1300809781307⟩⟩,
        ⟨⟨false,129562155804⟩,⟨false,129926308289⟩⟩,
        ⟨⟨true,13308815450⟩,⟨true,13260257565⟩⟩, ⟨⟨false,1385468246⟩,⟨false,1391711461⟩⟩,
        ⟨⟨true,147868967⟩,⟨true,147081930⟩⟩, ⟨⟨false,15811077⟩,⟨false,15909241⟩⟩,
        ⟨⟨true,1729070⟩,⟨true,1716778⟩⟩, ⟨⟨false,187861⟩,⟨false,189562⟩⟩,
        ⟨⟨true,21029⟩,⟨true,20607⟩⟩, ⟨⟨false,2184⟩,⟨false,2458⟩⟩, ⟨⟨true,405⟩,⟨true,151⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14043173774102⟩,⟨false,14057478547394⟩⟩, [
        ⟨⟨false,13978065748092⟩,⟨false,13992396910499⟩⟩,
        ⟨⟨true,1316594313015⟩,⟨true,1314028258269⟩⟩,
        ⟨⟨false,129660440703⟩,⟨false,130026791551⟩⟩,
        ⟨⟨true,13267207949⟩,⟨true,13218629344⟩⟩, ⟨⟨false,1378868018⟩,⟨false,1385096682⟩⟩,
        ⟨⟨true,147062072⟩,⟨true,146277892⟩⟩, ⟨⟨false,15719417⟩,⟨false,15817191⟩⟩,
        ⟨⟨true,1718784⟩,⟨true,1706500⟩⟩, ⟨⟨false,186701⟩,⟨false,188441⟩⟩,
        ⟨⟨true,20930⟩,⟨true,20461⟩⟩, ⟨⟨false,2153⟩,⟨false,2475⟩⟩, ⟨⟨true,436⟩,⟨true,133⟩⟩], [
        ⟨⟨false,14043173774102⟩,⟨false,14057478547394⟩⟩,
        ⟨⟨true,1323235811274⟩,⟨true,1320666398257⟩⟩,
        ⟨⟨false,130352924681⟩,⟨false,130720236991⟩⟩,
        ⟨⟨true,13340840200⟩,⟨true,13292095713⟩⟩, ⟨⟨false,1386763308⟩,⟨false,1393016643⟩⟩,
        ⟨⟨true,147922685⟩,⟨true,147135097⟩⟩, ⟨⟨false,15813258⟩,⟨false,15911492⟩⟩,
        ⟨⟨true,1729188⟩,⟨true,1716846⟩⟩, ⟨⟨false,187845⟩,⟨false,189594⟩⟩,
        ⟨⟨true,21061⟩,⟨true,20591⟩⟩, ⟨⟨false,2168⟩,⟨false,2490⟩⟩, ⟨⟨true,437⟩,⟨true,135⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14346394560643⟩,⟨false,14360795647353⟩⟩, [
        ⟨⟨false,14281192512186⟩,⟨false,14295620340150⟩⟩,
        ⟨⟨true,1324035736568⟩,⟨true,1321447830742⟩⟩,
        ⟨⟨false,129847569215⟩,⟨false,130214984163⟩⟩,
        ⟨⟨true,13272095649⟩,⟨true,13223475598⟩⟩, ⟨⟨false,1378996416⟩,⟨false,1385226591⟩⟩,
        ⟨⟨true,147065610⟩,⟨true,146281339⟩⟩, ⟨⟨false,15719489⟩,⟨false,15817312⟩⟩,
        ⟨⟨true,1718816⟩,⟨true,1706484⟩⟩, ⟨⟨false,186685⟩,⟨false,188473⟩⟩,
        ⟨⟨true,20962⟩,⟨true,20445⟩⟩, ⟨⟨false,2137⟩,⟨false,2507⟩⟩, ⟨⟨true,468⟩,⟨true,117⟩⟩], [
        ⟨⟨false,14346394560643⟩,⟨false,14360795647353⟩⟩,
        ⟨⟨true,1330679667833⟩,⟨true,1328088405546⟩⟩,
        ⟨⟨false,130540117706⟩,⟨false,130908494269⟩⟩,
        ⟨⟨true,13345729653⟩,⟨true,13296943710⟩⟩, ⟨⟨false,1386891752⟩,⟨false,1393146598⟩⟩,
        ⟨⟨true,147926226⟩,⟨true,147138547⟩⟩, ⟨⟨false,15813330⟩,⟨false,15911613⟩⟩,
        ⟨⟨true,1729220⟩,⟨true,1716830⟩⟩, ⟨⟨false,187829⟩,⟨false,189626⟩⟩,
        ⟨⟨true,21093⟩,⟨true,20575⟩⟩, ⟨⟨false,2152⟩,⟨false,2522⟩⟩, ⟨⟨true,469⟩,⟨true,119⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14527047029247⟩,⟨false,14541478757139⟩⟩, [
        ⟨⟨false,14461835063346⟩,⟨false,14476293605107⟩⟩,
        ⟨⟨true,1325763672969⟩,⟨true,1323164576038⟩⟩,
        ⟨⟨false,129867210242⟩,⟨false,130234866089⟩⟩,
        ⟨⟨true,13272347387⟩,⟨true,13223722794⟩⟩, ⟨⟨false,1378999686⟩,⟨false,1385229977⟩⟩,
        ⟨⟨true,147065684⟩,⟨true,146281364⟩⟩, ⟨⟨false,15719473⟩,⟨false,15817344⟩⟩,
        ⟨⟨true,1718848⟩,⟨true,1706468⟩⟩, ⟨⟨false,186669⟩,⟨false,188505⟩⟩,
        ⟨⟨true,20994⟩,⟨true,20429⟩⟩, ⟨⟨false,2121⟩,⟨false,2539⟩⟩, ⟨⟨true,500⟩,⟨true,101⟩⟩], [
        ⟨⟨false,14527047029247⟩,⟨false,14541478757139⟩⟩,
        ⟨⟨true,1332407728960⟩,⟨true,1329805275588⟩⟩,
        ⟨⟨false,130559760390⟩,⟨false,130928377866⟩⟩,
        ⟨⟨true,13345981412⟩,⟨true,13297190931⟩⟩, ⟨⟨false,1386895022⟩,⟨false,1393149984⟩⟩,
        ⟨⟨true,147926300⟩,⟨true,147138572⟩⟩, ⟨⟨false,15813314⟩,⟨false,15911645⟩⟩,
        ⟨⟨true,1729252⟩,⟨true,1716814⟩⟩, ⟨⟨false,187813⟩,⟨false,189658⟩⟩,
        ⟨⟨true,21125⟩,⟨true,20559⟩⟩, ⟨⟨false,2136⟩,⟨false,2554⟩⟩, ⟨⟨true,501⟩,⟨true,103⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14633707963553⟩,⟨false,14648156782700⟩⟩, [
        ⟨⟨false,14568493357981⟩,⟨false,14582969019720⟩⟩,
        ⟨⟨true,1325177485781⟩,⟨true,1322571988815⟩⟩,
        ⟨⟨false,129872421339⟩,⟨false,130240155994⟩⟩,
        ⟨⟨true,13272295306⟩,⟨true,13223669560⟩⟩, ⟨⟨false,1379000227⟩,⟨false,1385230578⟩⟩,
        ⟨⟨true,147065697⟩,⟨true,146281329⟩⟩, ⟨⟨false,15719457⟩,⟨false,15817376⟩⟩,
        ⟨⟨true,1718865⟩,⟨true,1706437⟩⟩, ⟨⟨false,186653⟩,⟨false,188537⟩⟩,
        ⟨⟨true,21011⟩,⟨true,20398⟩⟩, ⟨⟨false,2105⟩,⟨false,2571⟩⟩, ⟨⟨true,517⟩,⟨true,70⟩⟩], [
        ⟨⟨false,14633707963553⟩,⟨false,14648156782700⟩⟩,
        ⟨⟨true,1331821515320⟩,⟨true,1329212662157⟩⟩,
        ⟨⟨false,130564971771⟩,⟨false,130933668055⟩⟩,
        ⟨⟨true,13345929327⟩,⟨true,13297137693⟩⟩, ⟨⟨false,1386895563⟩,⟨false,1393150585⟩⟩,
        ⟨⟨true,147926313⟩,⟨true,147138537⟩⟩, ⟨⟨false,15813298⟩,⟨false,15911677⟩⟩,
        ⟨⟨true,1729269⟩,⟨true,1716783⟩⟩, ⟨⟨false,187797⟩,⟨false,189690⟩⟩,
        ⟨⟨true,21142⟩,⟨true,20528⟩⟩, ⟨⟨false,2120⟩,⟨false,2586⟩⟩, ⟨⟨true,518⟩,⟨true,72⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14696115500515⟩,⟨false,14710584219623⟩⟩, [
        ⟨⟨false,14630886938237⟩,⟨false,14645382573854⟩⟩,
        ⟨⟨true,1323889812365⟩,⟨true,1321280128589⟩⟩,
        ⟨⟨false,129900176352⟩,⟨false,130268072744⟩⟩,
        ⟨⟨true,13271672978⟩,⟨true,13223041854⟩⟩, ⟨⟨false,1379014656⟩,⟨false,1385245207⟩⟩,
        ⟨⟨true,147065374⟩,⟨true,146280956⟩⟩, ⟨⟨false,15719444⟩,⟨false,15817411⟩⟩,
        ⟨⟨true,1718881⟩,⟨true,1706405⟩⟩, ⟨⟨false,186637⟩,⟨false,188569⟩⟩,
        ⟨⟨true,21027⟩,⟨true,20366⟩⟩, ⟨⟨false,2089⟩,⟨false,2603⟩⟩, ⟨⟨true,533⟩,⟨true,38⟩⟩], [
        ⟨⟨false,14696115500515⟩,⟨false,14710584219623⟩⟩,
        ⟨⟨true,1330533528923⟩,⟨true,1327920489811⟩⟩,
        ⟨⟨false,130592734056⟩,⟨false,130961592064⟩⟩,
        ⟨⟨true,13345306827⟩,⟨true,13296509815⟩⟩, ⟨⟨false,1386909996⟩,⟨false,1393165219⟩⟩,
        ⟨⟨true,147925990⟩,⟨true,147138164⟩⟩, ⟨⟨false,15813285⟩,⟨false,15911712⟩⟩,
        ⟨⟨true,1729285⟩,⟨true,1716751⟩⟩, ⟨⟨false,187781⟩,⟨false,189722⟩⟩,
        ⟨⟨true,21158⟩,⟨true,20496⟩⟩, ⟨⟨false,2104⟩,⟨false,2618⟩⟩, ⟨⟨true,534⟩,⟨true,40⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14732304315116⟩,⟨false,14746790481110⟩⟩, [
        ⟨⟨false,14667052059750⟩,⟨false,14681565216818⟩⟩,
        ⟨⟨true,1322592826996⟩,⟨true,1319980286375⟩⟩,
        ⟨⟨false,129947378206⟩,⟨false,130315461427⟩⟩,
        ⟨⟨true,13269930121⟩,⟨true,13221289214⟩⟩, ⟨⟨false,1379079888⟩,⟨false,1385310954⟩⟩,
        ⟨⟨true,147062922⟩,⟨true,146278435⟩⟩, ⟨⟨false,15719514⟩,⟨false,15817531⟩⟩,
        ⟨⟨true,1718897⟩,⟨true,1706373⟩⟩, ⟨⟨false,186621⟩,⟨false,188601⟩⟩,
        ⟨⟨true,21043⟩,⟨true,20334⟩⟩, ⟨⟨false,2073⟩,⟨false,2635⟩⟩, ⟨⟨true,549⟩,⟨true,6⟩⟩], [
        ⟨⟨false,14732304315116⟩,⟨false,14746790481110⟩⟩,
        ⟨⟨true,1329235668800⟩,⟨true,1326619773988⟩⟩,
        ⟨⟨false,130639968665⟩,⟨false,131009013503⟩⟩,
        ⟨⟨true,13343562727⟩,⟨true,13294755934⟩⟩, ⟨⟨false,1386975274⟩,⟨false,1393231014⟩⟩,
        ⟨⟨true,147923538⟩,⟨true,147135642⟩⟩, ⟨⟨false,15813355⟩,⟨false,15911832⟩⟩,
        ⟨⟨true,1729301⟩,⟨true,1716719⟩⟩, ⟨⟨false,187765⟩,⟨false,189754⟩⟩,
        ⟨⟨true,21174⟩,⟨true,20464⟩⟩, ⟨⟨false,2088⟩,⟨false,2650⟩⟩, ⟨⟨true,550⟩,⟨true,8⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14753102111739⟩,⟨false,14767601795260⟩⟩, [
        ⟨⟨false,14687822374202⟩,⟨false,14702349106321⟩⟩,
        ⟨⟨true,1321530006931⟩,⟨true,1318915472537⟩⟩,
        ⟨⟨false,130002159440⟩,⟨false,130370419284⟩⟩,
        ⟨⟨true,13267085780⟩,⟨true,13218432019⟩⟩, ⟨⟨false,1379228620⟩,⟨false,1385460582⟩⟩,
        ⟨⟨true,147055113⟩,⟨true,146270524⟩⟩, ⟨⟨false,15719905⟩,⟨false,15817976⟩⟩,
        ⟨⟨true,1718899⟩,⟨true,1706327⟩⟩, ⟨⟨false,186605⟩,⟨false,188633⟩⟩,
        ⟨⟨true,21059⟩,⟨true,20302⟩⟩, ⟨⟨false,2057⟩,⟨false,2667⟩⟩, ⟨⟨true,565⟩,⟨false,26⟩⟩], [
        ⟨⟨false,14753102111739⟩,⟨false,14767601795260⟩⟩,
        ⟨⟨true,1328171421858⟩,⟨true,1325553534296⟩⟩,
        ⟨⟨false,130694824521⟩,⟨false,131064046023⟩⟩,
        ⟨⟨true,13340714455⟩,⟨true,13291894803⟩⟩, ⟨⟨false,1387124217⟩,⟨false,1393380853⟩⟩,
        ⟨⟨true,147915715⟩,⟨true,147127717⟩⟩, ⟨⟨false,15813746⟩,⟨false,15912277⟩⟩,
        ⟨⟨true,1729303⟩,⟨true,1716673⟩⟩, ⟨⟨false,187749⟩,⟨false,189786⟩⟩,
        ⟨⟨true,21190⟩,⟨true,20432⟩⟩, ⟨⟨false,2072⟩,⟨false,2682⟩⟩, ⟨⟨true,566⟩,⟨false,24⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14764947954116⟩,⟨false,14779457379678⟩⟩, [
        ⟨⟨false,14699641836381⟩,⟨false,14714178348077⟩⟩,
        ⟨⟨true,1320743327232⟩,⟨true,1318127369817⟩⟩,
        ⟨⟨false,130054746670⟩,⟨false,130423158415⟩⟩,
        ⟨⟨true,13263555047⟩,⟨true,13214887256⟩⟩, ⟨⟨false,1379466702⟩,⟨false,1385699888⟩⟩,
        ⟨⟨true,147039011⟩,⟨true,146254277⟩⟩, ⟨⟨false,15720978⟩,⟨false,15819104⟩⟩,
        ⟨⟨true,1718847⟩,⟨true,1706227⟩⟩, ⟨⟨false,186589⟩,⟨false,188665⟩⟩,
        ⟨⟨true,21075⟩,⟨true,20270⟩⟩, ⟨⟨false,2041⟩,⟨false,2699⟩⟩, ⟨⟨true,581⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14764947954116⟩,⟨false,14779457379678⟩⟩,
        ⟨⟨true,1327382970932⟩,⟨true,1324763661014⟩⟩,
        ⟨⟨false,130747531187⟩,⟨false,131116904684⟩⟩,
        ⟨⟨true,13337175632⟩,⟨true,13288341936⟩⟩, ⟨⟨false,1387362848⟩,⟨false,1393620709⟩⟩,
        ⟨⟨true,147899576⟩,⟨true,147111434⟩⟩, ⟨⟨false,15814822⟩,⟨false,15913406⟩⟩,
        ⟨⟨true,1729251⟩,⟨true,1716573⟩⟩, ⟨⟨false,187733⟩,⟨false,189818⟩⟩,
        ⟨⟨true,21206⟩,⟨true,20400⟩⟩, ⟨⟨false,2056⟩,⟨false,2714⟩⟩, ⟨⟨true,582⟩,⟨false,56⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14771634783212⟩,⟨false,14786150892029⟩⟩, [
        ⟨⟨false,14706306101270⟩,⟨false,14720849317146⟩⟩,
        ⟨⟨true,1320196683872⟩,⟨true,1317579715674⟩⟩,
        ⟨⟨false,130099715587⟩,⟨false,130468250520⟩⟩,
        ⟨⟨true,13259845006⟩,⟨true,13211163552⟩⟩, ⟨⟨false,1379773674⟩,⟨false,1386008299⟩⟩,
        ⟨⟨true,147013557⟩,⟨true,146228638⟩⟩, ⟨⟨false,15723073⟩,⟨false,15821262⟩⟩,
        ⟨⟨true,1718694⟩,⟨true,1706026⟩⟩, ⟨⟨false,186579⟩,⟨false,188703⟩⟩,
        ⟨⟨true,21091⟩,⟨true,20238⟩⟩, ⟨⟨false,2025⟩,⟨false,2731⟩⟩, ⟨⟨true,597⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14771634783212⟩,⟨false,14786150892029⟩⟩,
        ⟨⟨true,1326834465904⟩,⟨true,1324214145280⟩⟩,
        ⟨⟨false,130792654142⟩,⟨false,131162150970⟩⟩,
        ⟨⟨true,13333452809⟩,⟨true,13284605425⟩⟩, ⟨⟨false,1387670886⟩,⟨false,1393930187⟩⟩,
        ⟨⟨true,147874035⟩,⟨true,147085707⟩⟩, ⟨⟨false,15816925⟩,⟨false,15915572⟩⟩,
        ⟨⟨true,1729098⟩,⟨true,1716370⟩⟩, ⟨⟨false,187723⟩,⟨false,189856⟩⟩,
        ⟨⟨true,21222⟩,⟨true,20368⟩⟩, ⟨⟨false,2040⟩,⟨false,2746⟩⟩, ⟨⟨true,598⟩,⟨false,88⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14775375718078⟩,⟨false,14789896245488⟩⟩, [
        ⟨⟨false,14710029204499⟩,⟨false,14724576848416⟩⟩,
        ⟨⟨true,1319833406196⟩,⟨true,1317215733122⟩⟩,
        ⟨⟨false,130135235587⟩,⟨false,130503866739⟩⟩,
        ⟨⟨true,13256364844⟩,⟨true,13207671047⟩⟩, ⟨⟨false,1380115354⟩,⟨false,1386351499⟩⟩,
        ⟨⟨true,146979963⟩,⟨true,146194823⟩⟩, ⟨⟨false,15726363⟩,⟨false,15824620⟩⟩,
        ⟨⟨true,1718390⟩,⟨true,1705673⟩⟩, ⟨⟨false,186587⟩,⟨false,188759⟩⟩,
        ⟨⟨true,21107⟩,⟨true,20206⟩⟩, ⟨⟨false,2009⟩,⟨false,2763⟩⟩, ⟨⟨true,613⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14775375718078⟩,⟨false,14789896245488⟩⟩,
        ⟨⟨true,1326469441059⟩,⟨true,1323848415126⟩⟩,
        ⟨⟨false,130828345687⟩,⟨false,131197938917⟩⟩,
        ⟨⟨true,13329955768⟩,⟨true,13281096012⟩⟩, ⟨⟨false,1388014230⟩,⟨false,1394275057⟩⟩,
        ⟨⟨true,147840275⟩,⟨true,147051727⟩⟩, ⟨⟨false,15820231⟩,⟨false,15918946⟩⟩,
        ⟨⟨true,1728793⟩,⟨true,1716015⟩⟩, ⟨⟨false,187731⟩,⟨false,189912⟩⟩,
        ⟨⟨true,21238⟩,⟨true,20336⟩⟩, ⟨⟨false,2024⟩,⟨false,2778⟩⟩, ⟨⟨true,614⟩,⟨false,120⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14777449894620⟩,⟨false,14791973258355⟩⟩, [
        ⟨⟨false,14712090093578⟩,⟨false,14726640576315⟩⟩,
        ⟨⟨true,1319600112086⟩,⟨true,1316981957837⟩⟩,
        ⟨⟨false,130161685766⟩,⟨false,130530389947⟩⟩,
        ⟨⟨true,13253361360⟩,⟨true,13204657047⟩⟩, ⟨⟨false,1380456926⟩,⟨false,1386694556⟩⟩,
        ⟨⟨true,146941073⟩,⟨true,146155696⟩⟩, ⟨⟨false,15730778⟩,⟨false,15829108⟩⟩,
        ⟨⟨true,1717906⟩,⟨true,1705138⟩⟩, ⟨⟨false,186622⟩,⟨false,188842⟩⟩,
        ⟨⟨true,21123⟩,⟨true,20174⟩⟩, ⟨⟨false,1993⟩,⟨false,2795⟩⟩, ⟨⟨true,629⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14777449894620⟩,⟨false,14791973258355⟩⟩,
        ⟨⟨true,1326234638086⟩,⟨true,1323613130193⟩⟩,
        ⟨⟨false,130854967475⟩,⟨false,131224633944⟩⟩,
        ⟨⟨true,13326932732⟩,⟨true,13278062425⟩⟩, ⟨⟨false,1388358031⟩,⟨false,1394620351⟩⟩,
        ⟨⟨true,147801135⟩,⟨true,147012344⟩⟩, ⟨⟨false,15824676⟩,⟨false,15923463⟩⟩,
        ⟨⟨true,1728306⟩,⟨true,1715477⟩⟩, ⟨⟨false,187766⟩,⟨false,189995⟩⟩,
        ⟨⟨true,21254⟩,⟨true,20304⟩⟩, ⟨⟨false,2008⟩,⟨false,2810⟩⟩, ⟨⟨true,630⟩,⟨false,152⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,628292358729⟩,⟨true,618475290624⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,628292358729⟩,⟨true,618475290624⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z24B0
