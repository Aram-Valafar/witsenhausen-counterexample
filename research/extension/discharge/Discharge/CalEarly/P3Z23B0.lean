import Discharge.CalEarly.P3Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z23B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z23D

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

private def midA : Iv := ⟨⟨false,22428244082388⟩,⟨false,22430283052014⟩⟩
private def halfA : Iv := ⟨⟨false,4007149973676⟩,⟨false,4007213300342⟩⟩
private def midB : Iv := ⟨⟨false,30603724642240⟩,⟨false,30604775790386⟩⟩
private def halfB : Iv := ⟨⟨false,4167279438030⟩,⟨false,4168330586176⟩⟩
private def midDiff : Iv := ⟨⟨true,8175480559855⟩,⟨true,8174492738370⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134086861819⟩,⟨true,4134034556769⟩⟩,
    ⟨⟨false,131932287305⟩,⟨false,131933214466⟩⟩, ⟨⟨false,1168313159⟩,⟨false,1168404052⟩⟩,
    ⟨⟨true,13627679⟩,⟨true,13627548⟩⟩, ⟨⟨true,1036940⟩,⟨true,1036847⟩⟩,
    ⟨⟨false,10986⟩,⟨false,10990⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134032013247⟩,⟨false,4134089441274⟩⟩,
    ⟨⟨false,132610485037⟩,⟨false,132646505234⟩⟩, ⟨⟨false,1470563363⟩,⟨false,1471235162⟩⟩,
    ⟨⟨true,12705927⟩,⟨true,12693160⟩⟩, ⟨⟨true,1334985⟩,⟨true,1333704⟩⟩,
    ⟨⟨false,5927⟩,⟨false,5951⟩⟩, ⟨⟨false,2076⟩,⟨false,2083⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1774219457150⟩,⟨false,1774800335790⟩⟩, [
        ⟨⟨false,1763101633673⟩,⟨false,1763687757399⟩⟩,
        ⟨⟨true,197621439668⟩,⟨true,197465129284⟩⟩,
        ⟨⟨false,22146290597⟩,⟨false,22174215643⟩⟩, ⟨⟨true,2491491709⟩,⟨true,2487162555⟩⟩,
        ⟨⟨false,279701049⟩,⟨false,280324991⟩⟩, ⟨⟨true,31582675⟩,⟨true,31496615⟩⟩,
        ⟨⟨false,3551439⟩,⟨false,3562991⟩⟩, ⟨⟨true,402496⟩,⟨true,400954⟩⟩,
        ⟨⟨false,45313⟩,⟨false,45540⟩⟩, ⟨⟨true,5178⟩,⟨true,5110⟩⟩,
        ⟨⟨false,557⟩,⟨false,609⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1774219457150⟩,⟨false,1774800335790⟩⟩,
        ⟨⟨true,198870058802⟩,⟨true,198713738158⟩⟩,
        ⟨⟨false,22286707649⟩,⟨false,22314702669⟩⟩, ⟨⟨true,2507319739⟩,⟨true,2502974795⟩⟩,
        ⟨⟨false,281483996⟩,⟨false,282110634⟩⟩, ⟨⟨true,31784383⟩,⟨true,31697917⟩⟩,
        ⟨⟨false,3574199⟩,⟨false,3585805⟩⟩, ⟨⟨true,405081⟩,⟨true,403530⟩⟩,
        ⟨⟨false,45603⟩,⟨false,45832⟩⟩, ⟨⟨true,5210⟩,⟨true,5140⟩⟩,
        ⟨⟨false,560⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3071121978630⟩,⟨false,3072078260827⟩⟩, [
        ⟨⟨false,3053838841340⟩,⟨false,3054804204618⟩⟩,
        ⟨⟨true,323552688842⟩,⟨true,323293094332⟩⟩,
        ⟨⟨false,34435172950⟩,⟨false,34479825660⟩⟩, ⟨⟨true,3696156285⟩,⟨true,3689524535⟩⟩,
        ⟨⟨false,397552745⟩,⟨false,398469285⟩⟩, ⟨⟨true,43190001⟩,⟨true,43068453⟩⟩,
        ⟨⟨false,4689636⟩,⟨false,4705386⟩⟩, ⟨⟨true,515140⟩,⟨true,513082⟩⟩,
        ⟨⟨false,56360⟩,⟨false,56685⟩⟩, ⟨⟨true,6301⟩,⟨true,6180⟩⟩,
        ⟨⟨false,640⟩,⟨false,742⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3071121978630⟩,⟨false,3072078260827⟩⟩,
        ⟨⟨true,325404495067⟩,⟨true,325144931025⟩⟩,
        ⟨⟨false,34634716939⟩,⟨false,34679469212⟩⟩, ⟨⟨true,3717796314⟩,⟨true,3711142491⟩⟩,
        ⟨⟨false,399906751⟩,⟨false,400826942⟩⟩, ⟨⟨true,43448101⟩,⟨true,43326022⟩⟩,
        ⟨⟨false,4717950⟩,⟨false,4733768⟩⟩, ⟨⟨true,518272⟩,⟨true,516207⟩⟩,
        ⟨⟨false,56705⟩,⟨false,57031⟩⟩, ⟨⟨true,6340⟩,⟨true,6214⟩⟩,
        ⟨⟨false,644⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4011287849987⟩,⟨false,4012480650106⟩⟩, [
        ⟨⟨false,3990767406317⟩,⟨false,3991971916018⟩⟩,
        ⟨⟨true,401294417844⟩,⟨true,400966889297⟩⟩,
        ⟨⟨false,40891014356⟩,⟨false,40945428983⟩⟩, ⟨⟨true,4235253341⟩,⟨true,4227455381⟩⟩,
        ⟨⟨false,442486959⟩,⟨false,443531241⟩⟩, ⟨⟨true,46965889⟩,⟨true,46831005⟩⟩,
        ⟨⟨false,5005429⟩,⟨false,5022553⟩⟩, ⟨⟨true,541855⟩,⟨true,539636⟩⟩,
        ⟨⟨false,58578⟩,⟨false,58961⟩⟩, ⟨⟨true,6516⟩,⟨true,6344⟩⟩,
        ⟨⟨false,631⟩,⟨false,782⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4011287849987⟩,⟨false,4012480650106⟩⟩,
        ⟨⟨true,403415931828⟩,⟨true,403088475346⟩⟩,
        ⟨⟨false,41113091103⟩,⟨false,41167617042⟩⟩, ⟨⟨true,4258782462⟩,⟨true,4250960132⟩⟩,
        ⟨⟨false,444999334⟩,⟨false,446047574⟩⟩, ⟨⟨true,47237348⟩,⟨true,47101899⟩⟩,
        ⟨⟨false,5034868⟩,⟨false,5052060⟩⟩, ⟨⟨true,545082⟩,⟨true,542855⟩⟩,
        ⟨⟨false,58930⟩,⟨false,59315⟩⟩, ⟨⟨true,6555⟩,⟨true,6378⟩⟩,
        ⟨⟨false,635⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4687213269120⟩,⟨false,4688550532000⟩⟩, [
        ⟨⟨false,4665112140587⟩,⟨false,4666462798908⟩⟩,
        ⟨⟨true,447363535558⟩,⟨true,446991398245⟩⟩,
        ⟨⟨false,44044192455⟩,⟨false,44104117975⟩⟩, ⟨⟨true,4452641677⟩,⟨true,4444290244⟩⟩,
        ⟨⟨false,457452531⟩,⟨false,458547486⟩⟩, ⟨⟨true,48006875⟩,⟨true,47867558⟩⟩,
        ⟨⟨false,5077456⟩,⟨false,5094981⟩⟩, ⟨⟨true,546931⟩,⟨true,544640⟩⟩,
        ⟨⟨false,58905⟩,⟨false,59338⟩⟩, ⟨⟨true,6565⟩,⟨true,6344⟩⟩,
        ⟨⟨false,615⟩,⟨false,814⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4687213269120⟩,⟨false,4688550532000⟩⟩,
        ⟨⟨true,449593721238⟩,⟨true,449221683966⟩⟩,
        ⟨⟨false,44273771520⟩,⟨false,44333812679⟩⟩, ⟨⟨true,4476691188⟩,⟨true,4468314635⟩⟩,
        ⟨⟨false,460001022⟩,⟨false,461100018⟩⟩, ⟨⟨true,48280863⟩,⟨true,48140975⟩⟩,
        ⟨⟨false,5107074⟩,⟨false,5124667⟩⟩, ⟨⟨true,550171⟩,⟨true,547869⟩⟩,
        ⟨⟨false,59257⟩,⟨false,59693⟩⟩, ⟨⟨true,6604⟩,⟨true,6379⟩⟩,
        ⟨⟨false,619⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5169150219408⟩,⟨false,5170572268544⟩⟩, [
        ⟨⟨false,5146353533262⟩,⟨false,5147789976461⟩⟩,
        ⟨⟨true,473153760674⟩,⟨true,472752309033⟩⟩,
        ⟨⟨false,45431798728⟩,⟨false,45494690377⟩⟩, ⟨⟨true,4528077901⟩,⟨true,4519487504⟩⟩,
        ⟨⟨false,461551508⟩,⟨false,462663946⟩⟩, ⟨⟨true,48232790⟩,⟨true,48092235⟩⟩,
        ⟨⟨false,5089822⟩,⟨false,5107459⟩⟩, ⟨⟨true,547645⟩,⟨true,545303⟩⟩,
        ⟨⟨false,58919⟩,⟨false,59400⟩⟩, ⟨⟨true,6597⟩,⟨true,6328⟩⟩,
        ⟨⟨false,599⟩,⟨false,846⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5169150219408⟩,⟨false,5170572268544⟩⟩,
        ⟨⟨true,475421625620⟩,⟨true,475020288517⟩⟩,
        ⟨⟨false,45663432480⟩,⟨false,45726441214⟩⟩, ⟨⟨true,4552240254⟩,⟨true,4543624528⟩⟩,
        ⟨⟨false,464106206⟩,⟨false,465222704⟩⟩, ⟨⟨true,48507123⟩,⟨true,48365995⟩⟩,
        ⟨⟨false,5119458⟩,⟨false,5137166⟩⟩, ⟨⟨true,550888⟩,⟨true,548532⟩⟩,
        ⟨⟨false,59271⟩,⟨false,59755⟩⟩, ⟨⟨true,6636⟩,⟨true,6363⟩⟩,
        ⟨⟨false,603⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5509933923857⟩,⟨false,5511403061460⟩⟩, [
        ⟨⟨false,5486877879197⟩,⟨false,5488361940205⟩⟩,
        ⟨⟨true,486365426641⟩,⟨true,485944634181⟩⟩,
        ⟨⟨false,45949040567⟩,⟨false,46013411630⟩⟩, ⟨⟨true,4548678774⟩,⟨true,4539999693⟩⟩,
        ⟨⟨false,462373691⟩,⟨false,463490975⟩⟩, ⟨⟨true,48266340⟩,⟨true,48125504⟩⟩,
        ⟨⟨false,5091158⟩,⟨false,5108853⟩⟩, ⟨⟨true,547724⟩,⟨true,545334⟩⟩,
        ⟨⟨false,58903⟩,⟨false,59432⟩⟩, ⟨⟨true,6629⟩,⟨true,6312⟩⟩,
        ⟨⟨false,583⟩,⟨false,878⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5509933923857⟩,⟨false,5511403061460⟩⟩,
        ⟨⟨true,488643571215⟩,⟨true,488222898893⟩⟩,
        ⟨⟨false,46181086587⟩,⟨false,46245575150⟩⟩, ⟨⟨true,4572857863⟩,⟨true,4564153406⟩⟩,
        ⟨⟨false,464929071⟩,⟨false,466050419⟩⟩, ⟨⟨true,48540701⟩,⟨true,48399294⟩⟩,
        ⟨⟨false,5120794⟩,⟨false,5138563⟩⟩, ⟨⟨true,550968⟩,⟨true,548563⟩⟩,
        ⟨⟨false,59255⟩,⟨false,59787⟩⟩, ⟨⟨true,6668⟩,⟨true,6347⟩⟩,
        ⟨⟨false,587⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5748915577329⟩,⟨false,5750408726049⟩⟩, [
        ⟨⟨false,5725788923173⟩,⟨false,5727297225321⟩⟩,
        ⟨⟨true,492084533292⟩,⟨true,491650885835⟩⟩,
        ⟨⟨false,46089687730⟩,⟨false,46154695918⟩⟩, ⟨⟨true,4552268497⟩,⟨true,4543564667⟩⟩,
        ⟨⟨false,462466251⟩,⟨false,463584442⟩⟩, ⟨⟨true,48268844⟩,⟨true,48127938⟩⟩,
        ⟨⟨false,5091200⟩,⟨false,5108944⟩⟩, ⟨⟨true,547756⟩,⟨true,545318⟩⟩,
        ⟨⟨false,58887⟩,⟨false,59464⟩⟩, ⟨⟨true,6661⟩,⟨true,6296⟩⟩,
        ⟨⟨false,567⟩,⟨false,910⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5748915577329⟩,⟨false,5750408726049⟩⟩,
        ⟨⟨true,494364466216⟩,⟨true,493930940148⟩⟩,
        ⟨⟨false,46321780219⟩,⟨false,46386905999⟩⟩, ⟨⟨true,4576448818⟩,⟨true,4567719613⟩⟩,
        ⟨⟨false,465021663⟩,⟨false,466143921⟩⟩, ⟨⟨true,48543205⟩,⟨true,48401729⟩⟩,
        ⟨⟨false,5120836⟩,⟨false,5138654⟩⟩, ⟨⟨true,551000⟩,⟨true,548547⟩⟩,
        ⟨⟨false,59239⟩,⟨false,59819⟩⟩, ⟨⟨true,6700⟩,⟨true,6331⟩⟩,
        ⟨⟨false,571⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5915121865473⟩,⟨false,5916625454424⟩⟩, [
        ⟨⟨false,5891986938845⟩,⟨false,5893505735209⟩⟩,
        ⟨⟨true,493582341545⟩,⟨true,493140060438⟩⟩,
        ⟨⟨false,46106088226⟩,⟨false,46171276082⟩⟩, ⟨⟨true,4552471793⟩,⟨true,4543764663⟩⟩,
        ⟨⟨false,462468817⟩,⟨false,463587104⟩⟩, ⟨⟨true,48268907⟩,⟨true,48127952⟩⟩,
        ⟨⟨false,5091184⟩,⟨false,5108976⟩⟩, ⟨⟨true,547788⟩,⟨true,545302⟩⟩,
        ⟨⟨false,58871⟩,⟨false,59496⟩⟩, ⟨⟨true,6693⟩,⟨true,6280⟩⟩,
        ⟨⟨false,551⟩,⟨false,942⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5915121865473⟩,⟨false,5916625454424⟩⟩,
        ⟨⟨true,495862375301⟩,⟨true,495420215570⟩⟩,
        ⟨⟨false,46338182018⟩,⟨false,46403487471⟩⟩, ⟨⟨true,4576652131⟩,⟨true,4567919626⟩⟩,
        ⟨⟨false,465024230⟩,⟨false,466146583⟩⟩, ⟨⟨true,48543268⟩,⟨true,48401743⟩⟩,
        ⟨⟨false,5120820⟩,⟨false,5138686⟩⟩, ⟨⟨true,551032⟩,⟨true,548531⟩⟩,
        ⟨⟨false,59223⟩,⟨false,59851⟩⟩, ⟨⟨true,6732⟩,⟨true,6315⟩⟩,
        ⟨⟨false,555⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6029757436385⟩,⟨false,6031268184232⟩⟩, [
        ⟨⟨false,6006619361077⟩,⟨false,6008145343992⟩⟩,
        ⟨⟨true,492896883496⟩,⟨true,492448717817⟩⟩,
        ⟨⟨false,46112317945⟩,⟨false,46177585460⟩⟩, ⟨⟨true,4552407881⟩,⟨true,4543699536⟩⟩,
        ⟨⟨false,462469503⟩,⟨false,463587848⟩⟩, ⟨⟨true,48268920⟩,⟨true,48127917⟩⟩,
        ⟨⟨false,5091168⟩,⟨false,5109008⟩⟩, ⟨⟨true,547805⟩,⟨true,545271⟩⟩,
        ⟨⟨false,58855⟩,⟨false,59528⟩⟩, ⟨⟨true,6710⟩,⟨true,6249⟩⟩,
        ⟨⟨false,535⟩,⟨false,974⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6029757436385⟩,⟨false,6031268184232⟩⟩,
        ⟨⟨true,495176884855⟩,⟨true,494728840829⟩⟩,
        ⟨⟨false,46344412094⟩,⟨false,46409797209⟩⟩, ⟨⟨true,4576588215⟩,⟨true,4567854493⟩⟩,
        ⟨⟨false,465024916⟩,⟨false,466147327⟩⟩, ⟨⟨true,48543281⟩,⟨true,48401708⟩⟩,
        ⟨⟨false,5120804⟩,⟨false,5138718⟩⟩, ⟨⟨true,551049⟩,⟨true,548500⟩⟩,
        ⟨⟨false,59207⟩,⟨false,59883⟩⟩, ⟨⟨true,6749⟩,⟨true,6284⟩⟩,
        ⟨⟨false,539⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6108168853841⟩,⟨false,6109687790688⟩⟩, [
        ⟨⟨false,6085012611254⟩,⟨false,6086546860948⟩⟩,
        ⟨⟨true,491247684575⟩,⟨true,490795442828⟩⟩,
        ⟨⟨false,46148488481⟩,⟨false,46213918747⟩⟩, ⟨⟨true,4551584270⟩,⟨true,4542870226⟩⟩,
        ⟨⟨false,462488872⟩,⟨false,463607423⟩⟩, ⟨⟨true,48268475⟩,⟨true,48127420⟩⟩,
        ⟨⟨false,5091158⟩,⟨false,5109046⟩⟩, ⟨⟨true,547821⟩,⟨true,545239⟩⟩,
        ⟨⟨false,58839⟩,⟨false,59560⟩⟩, ⟨⟨true,6726⟩,⟨true,6217⟩⟩,
        ⟨⟨false,519⟩,⟨false,1006⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6108168853841⟩,⟨false,6109687790688⟩⟩,
        ⟨⟨true,493527272127⟩,⟨true,493075153071⟩⟩,
        ⟨⟨false,46380592371⟩,⟨false,46446140234⟩⟩, ⟨⟨true,4575764368⟩,⟨true,4567024944⟩⟩,
        ⟨⟨false,465044290⟩,⟨false,466166908⟩⟩, ⟨⟨true,48542836⟩,⟨true,48401210⟩⟩,
        ⟨⟨false,5120794⟩,⟨false,5138756⟩⟩, ⟨⟨true,551065⟩,⟨true,548468⟩⟩,
        ⟨⟨false,59191⟩,⟨false,59915⟩⟩, ⟨⟨true,6765⟩,⟨true,6252⟩⟩,
        ⟨⟨false,523⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6161359626464⟩,⟨false,6162886368204⟩⟩, [
        ⟨⟨false,6138168019733⟩,⟨false,6139710164974⟩⟩,
        ⟨⟨true,489325525250⟩,⟨true,488870422449⟩⟩,
        ⟨⟨false,46219003431⟩,⟨false,46284629478⟩⟩, ⟨⟨true,4548960975⟩,⟨true,4540236241⟩⟩,
        ⟨⟨false,462587753⟩,⟨false,463706892⟩⟩, ⟨⟨true,48264720⟩,⟨true,48123593⟩⟩,
        ⟨⟨false,5091279⟩,⟨false,5109216⟩⟩, ⟨⟨true,547837⟩,⟨true,545207⟩⟩,
        ⟨⟨false,58823⟩,⟨false,59592⟩⟩, ⟨⟨true,6742⟩,⟨true,6185⟩⟩,
        ⟨⟨false,503⟩,⟨false,1038⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6161359626464⟩,⟨false,6162886368204⟩⟩,
        ⟨⟨true,491603797174⟩,⟨true,491148818737⟩⟩,
        ⟨⟨false,46451156932⟩,⟨false,46516900565⟩⟩, ⟨⟨true,4573139181⟩,⟨true,4564389065⟩⟩,
        ⟨⟨false,465143244⟩,⟨false,466266450⟩⟩, ⟨⟨true,48539077⟩,⟨true,48397382⟩⟩,
        ⟨⟨false,5120915⟩,⟨false,5138926⟩⟩, ⟨⟨true,551081⟩,⟨true,548436⟩⟩,
        ⟨⟨false,59175⟩,⟨false,59947⟩⟩, ⟨⟨true,6781⟩,⟨true,6220⟩⟩,
        ⟨⟨false,507⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6197143749571⟩,⟨false,6198677266757⟩⟩, [
        ⟨⟨false,6173904564385⟩,⟨false,6175453568934⟩⟩,
        ⟨⟨true,487490461200⟩,⟨true,487033327169⟩⟩,
        ⟨⟨false,46313914047⟩,⟨false,46379734981⟩⟩, ⟨⟨true,4544016821⟩,⟨true,4535277526⟩⟩,
        ⟨⟨false,462847102⟩,⟨false,463967275⟩⟩, ⟨⟨true,48251044⟩,⟨true,48109804⟩⟩,
        ⟨⟨false,5091984⟩,⟨false,5109972⟩⟩, ⟨⟨true,547822⟩,⟨true,545144⟩⟩,
        ⟨⟨false,58807⟩,⟨false,59624⟩⟩, ⟨⟨true,6758⟩,⟨true,6153⟩⟩,
        ⟨⟨false,487⟩,⟨false,1070⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6197143749571⟩,⟨false,6198677266757⟩⟩,
        ⟨⟨true,489766254731⟩,⟨true,489309246989⟩⟩,
        ⟨⟨false,46546197565⟩,⟨false,46612136099⟩⟩, ⟨⟨true,4568188159⟩,⟨true,4559423477⟩⟩,
        ⟨⟨false,465402955⟩,⟨false,466527199⟩⟩, ⟨⟨true,48525381⟩,⟨true,48383575⟩⟩,
        ⟨⟨false,5121621⟩,⟨false,5139683⟩⟩, ⟨⟨true,551066⟩,⟨true,548373⟩⟩,
        ⟨⟨false,59159⟩,⟨false,59979⟩⟩, ⟨⟨true,6797⟩,⟨true,6188⟩⟩,
        ⟨⟨false,491⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6221018648709⟩,⟨false,6222557711106⟩⟩, [
        ⟨⟨false,6197726261600⟩,⟨false,6199280880086⟩⟩,
        ⟨⟨true,485903869468⟩,⟨true,485445280949⟩⟩,
        ⟨⟨false,46420040400⟩,⟨false,46486037825⟩⟩, ⟨⟨true,4536887278⟩,⟨true,4528131043⟩⟩,
        ⟨⟨false,463328102⟩,⟨false,464449785⟩⟩, ⟨⟨true,48218478⟩,⟨true,48077067⟩⟩,
        ⟨⟨false,5094177⟩,⟨false,5112223⟩⟩, ⟨⟨true,547695⟩,⟨true,544968⟩⟩,
        ⟨⟨false,58793⟩,⟨false,59658⟩⟩, ⟨⟨true,6774⟩,⟨true,6121⟩⟩,
        ⟨⟨false,471⟩,⟨false,1102⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6221018648709⟩,⟨false,6222557711106⟩⟩,
        ⟨⟨true,488176089002⟩,⟨true,487717628589⟩⟩,
        ⟨⟨false,46652565057⟩,⟨false,46718680118⟩⟩, ⟨⟨true,4561042278⟩,⟨true,4552260644⟩⟩,
        ⟨⟨false,465885068⟩,⟨false,467010824⟩⟩, ⟨⟨true,48492738⟩,⟨true,48350762⟩⟩,
        ⟨⟨false,5123821⟩,⟨false,5141939⟩⟩, ⟨⟨true,550939⟩,⟨true,548197⟩⟩,
        ⟨⟨false,59145⟩,⟨false,60013⟩⟩, ⟨⟨true,6813⟩,⟨true,6156⟩⟩,
        ⟨⟨false,475⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6236816200823⟩,⟨false,6238359615301⟩⟩, [
        ⟨⟨false,6213470680420⟩,⟨false,6215029702757⟩⟩,
        ⟨⟨true,484614100708⟩,⟨true,484154455911⟩⟩,
        ⟨⟨false,46525998830⟩,⟨false,46592147502⟩⟩, ⟨⟨true,4528157273⟩,⟨true,4519383381⟩⟩,
        ⟨⟨false,464049438⟩,⟨false,465173016⟩⟩, ⟨⟨true,48158726⟩,⟨true,48017079⟩⟩,
        ⟨⟨false,5099120⟩,⟨false,5117233⟩⟩, ⟨⟨true,547305⟩,⟨true,544528⟩⟩,
        ⟨⟨false,58804⟩,⟨false,59717⟩⟩, ⟨⟨true,6790⟩,⟨true,6089⟩⟩,
        ⟨⟨false,455⟩,⟨false,1134⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6236816200823⟩,⟨false,6238359615301⟩⟩,
        ⟨⟨true,486881942498⟩,⟨true,486422427482⟩⟩,
        ⟨⟨false,46758885212⟩,⟨false,46825151602⟩⟩, ⟨⟨true,4552282293⟩,⟨true,4543482986⟩⟩,
        ⟨⟨false,466608897⟩,⟨false,467736550⟩⟩, ⟨⟨true,48432779⟩,⟨true,48290567⟩⟩,
        ⟨⟨false,5128782⟩,⟨false,5146964⟩⟩, ⟨⟨true,550547⟩,⟨true,547756⟩⟩,
        ⟨⟨false,59156⟩,⟨false,60072⟩⟩, ⟨⟨true,6829⟩,⟨true,6124⟩⟩,
        ⟨⟨false,459⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6247182771955⟩,⟨false,6248729493695⟩⟩, [
        ⟨⟨false,6223788148261⟩,⟨false,6225350514253⟩⟩,
        ⟨⟨true,483610236383⟩,⟨true,483149810466⟩⟩,
        ⟨⟨false,46623871867⟩,⟨false,46690145525⟩⟩, ⟨⟨true,4518595347⟩,⟨true,4509804374⟩⟩,
        ⟨⟨false,464985536⟩,⟨false,466111267⟩⟩, ⟨⟨true,48066915⟩,⟨true,47924970⟩⟩,
        ⟨⟨false,5108122⟩,⟨false,5126314⟩⟩, ⟨⟨true,546438⟩,⟨true,543611⟩⟩,
        ⟨⟨false,58867⟩,⟨false,59829⟩⟩, ⟨⟨true,6806⟩,⟨true,6057⟩⟩,
        ⟨⟨false,439⟩,⟨false,1166⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6247182771955⟩,⟨false,6248729493695⟩⟩,
        ⟨⟨true,485873280814⟩,⟨true,485412985907⟩⟩,
        ⟨⟨false,46857227902⟩,⟨false,46923619411⟩⟩, ⟨⟨true,4542674296⟩,⟨true,4533857872⟩⟩,
        ⟨⟨false,467549525⟩,⟨false,468679334⟩⟩, ⟨⟨true,48340522⟩,⟨true,48198011⟩⟩,
        ⟨⟨false,5137830⟩,⟨false,5156087⟩⟩, ⟨⟨true,549677⟩,⟨true,546837⟩⟩,
        ⟨⟨false,59220⟩,⟨false,60185⟩⟩, ⟨⟨true,6845⟩,⟨true,6092⟩⟩,
        ⟨⟨false,443⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6253929256822⟩,⟨false,6255478426746⟩⟩, [
        ⟨⟨false,6230491792424⟩,⟨false,6232056630508⟩⟩,
        ⟨⟨true,482854481912⟩,⟨true,482393480846⟩⟩,
        ⟨⟨false,46709205025⟩,⟨false,46775579171⟩⟩, ⟨⟨true,4508945470⟩,⟨true,4500138817⟩⟩,
        ⟨⟨false,466078470⟩,⟨false,467206491⟩⟩, ⟨⟨true,47942955⟩,⟨true,47800659⟩⟩,
        ⟨⟨false,5122183⟩,⟨false,5140465⟩⟩, ⟨⟨true,544861⟩,⟨true,541980⟩⟩,
        ⟨⟨false,59026⟩,⟨false,60038⟩⟩, ⟨⟨true,6809⟩,⟨true,6012⟩⟩,
        ⟨⟨false,423⟩,⟨false,1198⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6253929256822⟩,⟨false,6255478426746⟩⟩,
        ⟨⟨true,485112681594⟩,⟨true,484651812222⟩⟩,
        ⟨⟨false,46943109777⟩,⟨false,47009601953⟩⟩, ⟨⟨true,4532962171⟩,⟨true,4524130025⟩⟩,
        ⟨⟨false,468649533⟩,⟨false,469781638⟩⟩, ⟨⟨true,48215759⟩,⟨true,48072893⟩⟩,
        ⟨⟨false,5151983⟩,⟨false,5170329⟩⟩, ⟨⟨true,548085⟩,⟨true,545195⟩⟩,
        ⟨⟨false,59381⟩,⟨false,60395⟩⟩, ⟨⟨true,6848⟩,⟨true,6047⟩⟩,
        ⟨⟨false,427⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5625072625807⟩,⟨false,5631864423190⟩⟩, [
        ⟨⟨false,5589431000816⟩,⟨false,5596229381083⟩⟩,
        ⟨⟨true,630575003913⟩,⟨true,629316242153⟩⟩,
        ⟨⟨false,70950245823⟩,⟨false,71148528449⟩⟩, ⟨⟨true,8038540566⟩,⟨true,8009707060⟩⟩,
        ⟨⟨false,905420706⟩,⟨false,909418855⟩⟩, ⟨⟨true,103019341⟩,⟨true,102482031⟩⟩,
        ⟨⟨false,11614479⟩,⟨false,11685141⟩⟩, ⟨⟨true,1327105⟩,⟨true,1317934⟩⟩,
        ⟨⟨false,149720⟩,⟨false,150922⟩⟩, ⟨⟨true,17199⟩,⟨true,17013⟩⟩,
        ⟨⟨false,1914⟩,⟨false,1985⟩⟩, ⟨⟨true,250⟩,⟨true,194⟩⟩], [
        ⟨⟨false,5625072625807⟩,⟨false,5631864423190⟩⟩,
        ⟨⟨true,634601176405⟩,⟨true,633339924993⟩⟩,
        ⟨⟨false,71405088356⟩,⟨false,71604022640⟩⟩, ⟨⟨true,8090139560⟩,⟨true,8061189837⟩⟩,
        ⟨⟨false,911255405⟩,⟨false,915271593⟩⟩, ⟨⟨true,103684044⟩,⟨true,103144127⟩⟩,
        ⟨⟨false,11689706⟩,⟨false,11760723⟩⟩, ⟨⟨true,1335708⟩,⟨true,1326489⟩⟩,
        ⟨⟨false,150698⟩,⟨false,151906⟩⟩, ⟨⟨true,17314⟩,⟨true,17123⟩⟩,
        ⟨⟨false,1926⟩,⟨false,1997⟩⟩, ⟨⟨true,252⟩,⟨true,196⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9160983039790⟩,⟨false,9171519171126⟩⟩, [
        ⟨⟨false,9108302606265⟩,⟨false,9118852921187⟩⟩,
        ⟨⟨true,976516442741⟩,⟨true,974593963362⟩⟩,
        ⟨⟨false,104890167236⟩,⟨false,105183210248⟩⟩,
        ⟨⟨true,11392933740⟩,⟨true,11351815965⟩⟩, ⟨⟨false,1235096247⟩,⟨false,1240602104⟩⟩,
        ⟨⟨true,135773968⟩,⟨true,135057945⟩⟩, ⟨⟨false,14838773⟩,⟨false,14930143⟩⟩,
        ⟨⟨true,1649137⟩,⟨true,1637581⟩⟩, ⟨⟨false,181448⟩,⟨false,182946⟩⟩,
        ⟨⟨true,20409⟩,⟨true,20146⟩⟩, ⟨⟨false,2202⟩,⟨false,2327⟩⟩, ⟨⟨true,308⟩,⟨true,199⟩⟩], [
        ⟨⟨false,9160983039790⟩,⟨false,9171519171126⟩⟩,
        ⟨⟨true,982221193946⟩,⟨true,980295493331⟩⟩,
        ⟨⟨false,105510518909⟩,⟨false,105804433986⟩⟩,
        ⟨⟨true,11460923820⟩,⟨true,11419653178⟩⟩, ⟨⟨false,1242549695⟩,⟨false,1248078710⟩⟩,
        ⟨⟨true,136599813⟩,⟨true,135880527⟩⟩, ⟨⟨false,14929938⟩,⟨false,15021742⟩⟩,
        ⟨⟨true,1659333⟩,⟨true,1647720⟩⟩, ⟨⟨false,182580⟩,⟨false,184089⟩⟩,
        ⟨⟨true,20540⟩,⟨true,20271⟩⟩, ⟨⟨false,2216⟩,⟨false,2340⟩⟩, ⟨⟨true,310⟩,⟨true,201⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11363793358756⟩,⟨false,11376335257756⟩⟩, [
        ⟨⟨false,11303401680966⟩,⟨false,11315963543967⟩⟩,
        ⟨⟨true,1160297413217⟩,⟨true,1158031539085⟩⟩,
        ⟨⟨false,120257758932⟩,⟨false,120594537820⟩⟩,
        ⟨⟨true,12688481051⟩,⟨true,12642409229⟩⟩, ⟨⟨false,1343743558⟩,⟨false,1349776385⟩⟩,
        ⟨⟨true,144995849⟩,⟨true,144225879⟩⟩, ⟨⟨false,15614151⟩,⟨false,15710931⟩⟩,
        ⟨⟨true,1715408⟩,⟨true,1703294⟩⟩, ⟨⟨false,187010⟩,⟨false,188603⟩⟩,
        ⟨⟨true,20915⟩,⟨true,20596⟩⟩, ⟨⟨false,2216⟩,⟨false,2394⟩⟩, ⟨⟨true,340⟩,⟨true,183⟩⟩], [
        ⟨⟨false,11363793358756⟩,⟨false,11376335257756⟩⟩,
        ⟨⟨true,1166649927758⟩,⟨true,1164380675466⟩⟩,
        ⟨⟨false,120932629116⟩,⟨false,121270348342⟩⟩,
        ⟨⟨true,12761082075⟩,⟨true,12714846890⟩⟩, ⟨⟨false,1351586104⟩,⟨false,1357643384⟩⟩,
        ⟨⟨true,145854816⟩,⟨true,145081444⟩⟩, ⟨⟨false,15708119⟩,⟨false,15805348⟩⟩,
        ⟨⟨true,1725843⟩,⟨true,1713668⟩⟩, ⟨⟨false,188160⟩,⟨false,189766⟩⟩,
        ⟨⟨true,21048⟩,⟨true,20723⟩⟩, ⟨⟨false,2230⟩,⟨false,2407⟩⟩, ⟨⟨true,342⟩,⟨true,185⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12723845880581⟩,⟨false,12737424450916⟩⟩, [
        ⟨⟨false,12660208678824⟩,⟨false,12673810871743⟩⟩,
        ⟨⟨true,1253991534943⟩,⟨true,1251550792828⟩⟩,
        ⟨⟨false,126727598838⟩,⟨false,127083780606⟩⟩,
        ⟨⟨true,13139569193⟩,⟨true,13091631090⟩⟩, ⟨⟨false,1375044865⟩,⟨false,1381244766⟩⟩,
        ⟨⟨true,147198726⟩,⟨true,146414400⟩⟩, ⟨⟨false,15767659⟩,⟨false,15865672⟩⟩,
        ⟨⟨true,1726329⟩,⟨true,1714080⟩⟩, ⟨⟨false,187751⟩,⟨false,189395⟩⟩,
        ⟨⟨true,20996⟩,⟨true,20625⟩⟩, ⟨⟨false,2200⟩,⟨false,2426⟩⟩, ⟨⟨true,372⟩,⟨true,167⟩⟩], [
        ⟨⟨false,12723845880581⟩,⟨false,12737424450916⟩⟩,
        ⟨⟨true,1260569404603⟩,⟨true,1258125277673⟩⟩,
        ⟨⟨false,127418171170⟩,⟨false,127775312299⟩⟩,
        ⟨⟨true,13213270741⟩,⟨true,13165166630⟩⟩, ⟨⟨false,1382964429⟩,⟨false,1389189063⟩⟩,
        ⟨⟨true,148063140⟩,⟨true,147275385⟩⟩, ⟨⟨false,15862011⟩,⟨false,15960472⟩⟩,
        ⟨⟨true,1736791⟩,⟨true,1724481⟩⟩, ⟨⟨false,188902⟩,⟨false,190561⟩⟩,
        ⟨⟨true,21129⟩,⟨true,20752⟩⟩, ⟨⟨false,2214⟩,⟨false,2439⟩⟩, ⟨⟨true,374⟩,⟨true,169⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13556063651509⟩,⟨false,13570153189606⟩⟩, [
        ⟨⟨false,13491194523185⟩,⟨false,13505309686697⟩⟩,
        ⟨⟨true,1299118302530⟩,⟨true,1296589760308⟩⟩,
        ⟨⟨false,129183508446⟩,⟨false,129547846374⟩⟩,
        ⟨⟨true,13274911323⟩,⟨true,13226335694⟩⟩, ⟨⟨false,1382475072⟩,⟨false,1388720960⟩⟩,
        ⟨⟨true,147613968⟩,⟨true,146826448⟩⟩, ⟨⟨false,15790614⟩,⟨false,15888869⟩⟩,
        ⟨⟨true,1727652⟩,⟨true,1715341⟩⟩, ⟨⟨false,187799⟩,⟨false,189492⟩⟩,
        ⟨⟨true,21028⟩,⟨true,20609⟩⟩, ⟨⟨false,2184⟩,⟨false,2458⟩⟩, ⟨⟨true,404⟩,⟨true,151⟩⟩], [
        ⟨⟨false,13556063651509⟩,⟨false,13570153189606⟩⟩,
        ⟨⟨true,1305763728465⟩,⟨true,1303231815414⟩⟩,
        ⟨⟨false,129877807922⟩,⟨false,130243109873⟩⟩,
        ⟨⟨true,13348820138⟩,⟨true,13300077932⟩⟩, ⟨⟨false,1390406161⟩,⟨false,1396676827⟩⟩,
        ⟨⟨true,148479029⟩,⟨true,147688080⟩⟩, ⟨⟨false,15885000⟩,⟨false,15983705⟩⟩,
        ⟨⟨true,1738115⟩,⟨true,1725747⟩⟩, ⟨⟨false,188950⟩,⟨false,190658⟩⟩,
        ⟨⟨true,21161⟩,⟨true,20736⟩⟩, ⟨⟨false,2198⟩,⟨false,2471⟩⟩, ⟨⟨true,406⟩,⟨true,153⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14060749371779⟩,⟨false,14075073998715⟩⟩, [
        ⟨⟨false,13995483098369⟩,⟨false,14009834292444⟩⟩,
        ⟨⟨true,1319024762775⟩,⟨true,1316452465835⟩⟩,
        ⟨⟨false,129974947451⟩,⟨false,130342453751⟩⟩,
        ⟨⟨true,13306980865⟩,⟨true,13258218058⟩⟩, ⟨⟨false,1383772630⟩,⟨false,1390028677⟩⟩,
        ⟨⟨true,147667819⟩,⟨true,146879745⟩⟩, ⟨⟨false,15792803⟩,⟨false,15891126⟩⟩,
        ⟨⟨true,1727770⟩,⟨true,1715409⟩⟩, ⟨⟨false,187783⟩,⟨false,189524⟩⟩,
        ⟨⟨true,21060⟩,⟨true,20593⟩⟩, ⟨⟨false,2168⟩,⟨false,2490⟩⟩, ⟨⟨true,436⟩,⟨true,135⟩⟩], [
        ⟨⟨false,14060749371779⟩,⟨false,14075073998715⟩⟩,
        ⟨⟨true,1325686179530⟩,⟨true,1323110519372⟩⟩,
        ⟨⟨false,130669898043⟩,⟨false,131038369325⟩⟩,
        ⟨⟨true,13380916523⟩,⟨true,13331987049⟩⟩, ⟨⟨false,1391704827⟩,⟨false,1397985662⟩⟩,
        ⟨⟨true,148532927⟩,⟨true,147741424⟩⟩, ⟨⟨false,15887191⟩,⟨false,15985963⟩⟩,
        ⟨⟨true,1738233⟩,⟨true,1725815⟩⟩, ⟨⟨false,188934⟩,⟨false,190690⟩⟩,
        ⟨⟨true,21193⟩,⟨true,20720⟩⟩, ⟨⟨false,2182⟩,⟨false,2503⟩⟩, ⟨⟨true,438⟩,⟨true,137⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14364074069384⟩,⟨false,14378495067516⟩⟩, [
        ⟨⟨false,14298713633405⟩,⟨false,14313161552084⟩⟩,
        ⟨⟨true,1326473013146⟩,⟨true,1323878812373⟩⟩,
        ⟨⟨false,130162353272⟩,⟨false,130530926837⟩⟩,
        ⟨⟨true,13311878641⟩,⟨true,13263074240⟩⟩, ⟨⟨false,1383901363⟩,⟨false,1390158926⟩⟩,
        ⟨⟨true,147671369⟩,⟨true,146883207⟩⟩, ⟨⟨false,15792875⟩,⟨false,15891247⟩⟩,
        ⟨⟨true,1727802⟩,⟨true,1715393⟩⟩, ⟨⟨false,187767⟩,⟨false,189556⟩⟩,
        ⟨⟨true,21092⟩,⟨true,20577⟩⟩, ⟨⟨false,2152⟩,⟨false,2522⟩⟩, ⟨⟨true,468⟩,⟨true,119⟩⟩], [
        ⟨⟨false,14364074069384⟩,⟨false,14378495067516⟩⟩,
        ⟨⟨true,1333136867905⟩,⟨true,1330539305733⟩⟩,
        ⟨⟨false,130857368542⟩,⟨false,131226907243⟩⟩,
        ⟨⟨true,13385816053⟩,⟨true,13336844980⟩⟩, ⟨⟨false,1391833607⟩,⟨false,1398115959⟩⟩,
        ⟨⟨true,148536479⟩,⟨true,147744887⟩⟩, ⟨⟨false,15887263⟩,⟨false,15986084⟩⟩,
        ⟨⟨true,1738265⟩,⟨true,1725799⟩⟩, ⟨⟨false,188918⟩,⟨false,190722⟩⟩,
        ⟨⟨true,21225⟩,⟨true,20704⟩⟩, ⟨⟨false,2166⟩,⟨false,2535⟩⟩, ⟨⟨true,470⟩,⟨true,121⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14544748732410⟩,⟨false,14559200390115⟩⟩, [
        ⟨⟨false,14479378365612⟩,⟨false,14493857016756⟩⟩,
        ⟨⟨true,1328202247338⟩,⟨true,1325596827974⟩⟩,
        ⟨⟨false,130182020425⟩,⟨false,130550835578⟩⟩,
        ⟨⟨true,13312130866⟩,⟨true,13263321913⟩⟩, ⟨⟨false,1383904639⟩,⟨false,1390162322⟩⟩,
        ⟨⟨true,147671443⟩,⟨true,146883232⟩⟩, ⟨⟨false,15792859⟩,⟨false,15891279⟩⟩,
        ⟨⟨true,1727834⟩,⟨true,1715377⟩⟩, ⟨⟨false,187751⟩,⟨false,189588⟩⟩,
        ⟨⟨true,21124⟩,⟨true,20561⟩⟩, ⟨⟨false,2136⟩,⟨false,2554⟩⟩, ⟨⟨true,500⟩,⟨true,103⟩⟩], [
        ⟨⟨false,14544748732410⟩,⟨false,14559200390115⟩⟩,
        ⟨⟨true,1334866227067⟩,⟨true,1332257446316⟩⟩,
        ⟨⟨false,130877037359⟩,⟨false,131246817657⟩⟩,
        ⟨⟨true,13386068300⟩,⟨true,13337092674⟩⟩, ⟨⟨false,1391836883⟩,⟨false,1398119355⟩⟩,
        ⟨⟨true,148536553⟩,⟨true,147744912⟩⟩, ⟨⟨false,15887247⟩,⟨false,15986116⟩⟩,
        ⟨⟨true,1738297⟩,⟨true,1725783⟩⟩, ⟨⟨false,188902⟩,⟨false,190754⟩⟩,
        ⟨⟨true,21257⟩,⟨true,20688⟩⟩, ⟨⟨false,2150⟩,⟨false,2567⟩⟩, ⟨⟨true,502⟩,⟨true,105⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14651398365816⟩,⟨false,14665867121463⟩⟩, [
        ⟨⟨false,14586025357188⟩,⟨false,14600521135083⟩⟩,
        ⟨⟨true,1327615890910⟩,⟨true,1325004057004⟩⟩,
        ⟨⟨false,130187235657⟩,⟨false,130556129813⟩⟩,
        ⟨⟨true,13312078717⟩,⟨true,13263268608⟩⟩, ⟨⟨false,1383905181⟩,⟨false,1390162924⟩⟩,
        ⟨⟨true,147671456⟩,⟨true,146883197⟩⟩, ⟨⟨false,15792843⟩,⟨false,15891311⟩⟩,
        ⟨⟨true,1727851⟩,⟨true,1715346⟩⟩, ⟨⟨false,187735⟩,⟨false,189620⟩⟩,
        ⟨⟨true,21141⟩,⟨true,20530⟩⟩, ⟨⟨false,2120⟩,⟨false,2586⟩⟩, ⟨⟨true,517⟩,⟨true,72⟩⟩], [
        ⟨⟨false,14651398365816⟩,⟨false,14665867121463⟩⟩,
        ⟨⟨true,1334279844156⟩,⟨true,1331664649107⟩⟩,
        ⟨⟨false,130882252877⟩,⟨false,131252112176⟩⟩,
        ⟨⟨true,13386016149⟩,⟨true,13337039368⟩⟩, ⟨⟨false,1391837425⟩,⟨false,1398119957⟩⟩,
        ⟨⟨true,148536566⟩,⟨true,147744877⟩⟩, ⟨⟨false,15887231⟩,⟨false,15986148⟩⟩,
        ⟨⟨true,1738314⟩,⟨true,1725752⟩⟩, ⟨⟨false,188886⟩,⟨false,190786⟩⟩,
        ⟨⟨true,21274⟩,⟨true,20657⟩⟩, ⟨⟨false,2134⟩,⟨false,2599⟩⟩, ⟨⟨true,519⟩,⟨true,74⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14713784451086⟩,⟨false,14728273105581⟩⟩, [
        ⟨⟨false,14648397476273⟩,⟨false,14662913227119⟩⟩,
        ⟨⟨true,1326328010274⟩,⟨true,1323711982069⟩⟩,
        ⟨⟨false,130215009237⟩,⟨false,130584065518⟩⟩,
        ⟨⟨true,13311455655⟩,⟨true,13262640152⟩⟩, ⟨⟨false,1383919636⟩,⟨false,1390177579⟩⟩,
        ⟨⟨true,147671133⟩,⟨true,146882824⟩⟩, ⟨⟨false,15792830⟩,⟨false,15891346⟩⟩,
        ⟨⟨true,1727867⟩,⟨true,1715314⟩⟩, ⟨⟨false,187719⟩,⟨false,189652⟩⟩,
        ⟨⟨true,21157⟩,⟨true,20498⟩⟩, ⟨⟨false,2104⟩,⟨false,2618⟩⟩, ⟨⟨true,533⟩,⟨true,40⟩⟩], [
        ⟨⟨false,14713784451086⟩,⟨false,14728273105581⟩⟩,
        ⟨⟨true,1332991650164⟩,⟨true,1330372261684⟩⟩,
        ⟨⟨false,130910033738⟩,⟨false,131280055158⟩⟩,
        ⟨⟨true,13385392915⟩,⟨true,13336410739⟩⟩, ⟨⟨false,1391851883⟩,⟨false,1398134617⟩⟩,
        ⟨⟨true,148536243⟩,⟨true,147744504⟩⟩, ⟨⟨false,15887218⟩,⟨false,15986183⟩⟩,
        ⟨⟨true,1738330⟩,⟨true,1725720⟩⟩, ⟨⟨false,188870⟩,⟨false,190818⟩⟩,
        ⟨⟨true,21290⟩,⟨true,20625⟩⟩, ⟨⟨false,2118⟩,⟨false,2631⟩⟩, ⟨⟨true,535⟩,⟨true,42⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14749951896802⟩,⟨false,14764457991734⟩⟩, [
        ⟨⟨false,14684541217985⟩,⟨false,14699074483992⟩⟩,
        ⟨⟨true,1325031113850⟩,⟨true,1322412225184⟩⟩,
        ⟨⟨false,130262232559⟩,⟨false,130631476025⟩⟩,
        ⟨⟨true,13309711092⟩,⟨true,13260885783⟩⟩, ⟨⟨false,1383984964⟩,⟨false,1390243425⟩⟩,
        ⟨⟨true,147668676⟩,⟨true,146880297⟩⟩, ⟨⟨false,15792901⟩,⟨false,15891467⟩⟩,
        ⟨⟨true,1727883⟩,⟨true,1715282⟩⟩, ⟨⟨false,187703⟩,⟨false,189684⟩⟩,
        ⟨⟨true,21173⟩,⟨true,20466⟩⟩, ⟨⟨false,2088⟩,⟨false,2650⟩⟩, ⟨⟨true,549⟩,⟨true,8⟩⟩], [
        ⟨⟨false,14749951896802⟩,⟨false,14764457991734⟩⟩,
        ⟨⟨true,1331693878123⟩,⟨true,1329071630334⟩⟩,
        ⟨⟨false,130957289858⟩,⟨false,131327498475⟩⟩,
        ⟨⟨true,13383647106⟩,⟨true,13334655125⟩⟩, ⟨⟨false,1391917260⟩,⟨false,1398200510⟩⟩,
        ⟨⟨true,148533783⟩,⟨true,147741974⟩⟩, ⟨⟨false,15887289⟩,⟨false,15986304⟩⟩,
        ⟨⟨true,1738346⟩,⟨true,1725688⟩⟩, ⟨⟨false,188854⟩,⟨false,190850⟩⟩,
        ⟨⟨true,21306⟩,⟨true,20593⟩⟩, ⟨⟨false,2102⟩,⟨false,2663⟩⟩, ⟨⟨true,551⟩,⟨true,10⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14770732094593⟩,⟨false,14785251698178⟩⟩, [
        ⟨⟨false,14705293927614⟩,⟨false,14719840759920⟩⟩,
        ⟨⟨true,1323968631078⟩,⟨true,1321347747117⟩⟩,
        ⟨⟨false,130317025478⟩,⟨false,130686445826⟩⟩,
        ⟨⟨true,13306864631⟩,⟨true,13258026445⟩⟩, ⟨⟨false,1384133887⟩,⟨false,1390393248⟩⟩,
        ⟨⟨true,147660850⟩,⟨true,146872371⟩⟩, ⟨⟨false,15793295⟩,⟨false,15891912⟩⟩,
        ⟨⟨true,1727885⟩,⟨true,1715236⟩⟩, ⟨⟨false,187687⟩,⟨false,189716⟩⟩,
        ⟨⟨true,21189⟩,⟨true,20434⟩⟩, ⟨⟨false,2072⟩,⟨false,2682⟩⟩, ⟨⟨true,565⟩,⟨false,24⟩⟩], [
        ⟨⟨false,14770732094593⟩,⟨false,14785251698178⟩⟩,
        ⟨⟨true,1330629967406⟩,⟨true,1328005725347⟩⟩,
        ⟨⟨false,131012157497⟩,⟨false,131382543034⟩⟩,
        ⟨⟨true,13380796710⟩,⟨true,13331791843⟩⟩, ⟨⟨false,1392066392⟩,⟨false,1398350543⟩⟩,
        ⟨⟨true,148525946⟩,⟨true,147734037⟩⟩, ⟨⟨false,15887684⟩,⟨false,15986749⟩⟩,
        ⟨⟨true,1738348⟩,⟨true,1725642⟩⟩, ⟨⟨false,188838⟩,⟨false,190882⟩⟩,
        ⟨⟨true,21322⟩,⟨true,20561⟩⟩, ⟨⟨false,2086⟩,⟨false,2695⟩⟩, ⟨⟨true,567⟩,⟨false,22⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14782564778117⟩,⟨false,14797094114611⟩⟩, [
        ⟨⟨false,14717100231977⟩,⟨false,14731656834804⟩⟩,
        ⟨⟨true,1323182406509⟩,⟨true,1320560099077⟩⟩,
        ⟨⟨false,130369610419⟩,⟨false,130739182823⟩⟩,
        ⟨⟨true,13303332159⟩,⟨true,13254479922⟩⟩, ⟨⟨false,1384372212⟩,⟨false,1390632801⟩⟩,
        ⟨⟨true,147644722⟩,⟨true,146856099⟩⟩, ⟨⟨false,15794370⟩,⟨false,15893042⟩⟩,
        ⟨⟨true,1727833⟩,⟨true,1715136⟩⟩, ⟨⟨false,187671⟩,⟨false,189748⟩⟩,
        ⟨⟨true,21205⟩,⟨true,20402⟩⟩, ⟨⟨false,2056⟩,⟨false,2714⟩⟩, ⟨⟨true,581⟩,⟨false,56⟩⟩], [
        ⟨⟨false,14782564778117⟩,⟨false,14797094114611⟩⟩,
        ⟨⟨true,1329841970728⟩,⟨true,1327216305873⟩⟩,
        ⟨⟨false,131064862000⟩,⟨false,131435399687⟩⟩,
        ⟨⟨true,13377256137⟩,⟨true,13328237204⟩⟩, ⟨⟨false,1392305269⟩,⟨false,1398590648⟩⟩,
        ⟨⟨true,148509779⟩,⟨true,147717726⟩⟩, ⟨⟨false,15888763⟩,⟨false,15987882⟩⟩,
        ⟨⟨true,1738296⟩,⟨true,1725542⟩⟩, ⟨⟨false,188822⟩,⟨false,190914⟩⟩,
        ⟨⟨true,21338⟩,⟨true,20529⟩⟩, ⟨⟨false,2070⟩,⟨false,2727⟩⟩, ⟨⟨true,583⟩,⟨false,54⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14789242349708⟩,⟨false,14803778361310⟩⟩, [
        ⟨⟨false,14723755246315⟩,⟨false,14738318545214⟩⟩,
        ⟨⟨true,1322636227975⟩,⟨true,1320012909891⟩⟩,
        ⟨⟨false,130414565298⟩,⟨false,130784260957⟩⟩,
        ⟨⟨true,13299621279⟩,⟨true,13250755361⟩⟩, ⟨⟨false,1384679421⟩,⟨false,1390941451⟩⟩,
        ⟨⟨true,147619236⟩,⟨true,146830427⟩⟩, ⟨⟨false,15796471⟩,⟨false,15895203⟩⟩,
        ⟨⟨true,1727680⟩,⟨true,1714933⟩⟩, ⟨⟨false,187661⟩,⟨false,189786⟩⟩,
        ⟨⟨true,21221⟩,⟨true,20370⟩⟩, ⟨⟨false,2040⟩,⟨false,2746⟩⟩, ⟨⟨true,597⟩,⟨false,88⟩⟩], [
        ⟨⟨false,14789242349708⟩,⟨false,14803778361310⟩⟩,
        ⟨⟨true,1329293930096⟩,⟨true,1326667254663⟩⟩,
        ⟨⟨false,131109971035⟩,⟨false,131480632124⟩⟩,
        ⟨⟨true,13373532456⟩,⟨true,13324499819⟩⟩, ⟨⟨false,1392613539⟩,⟨false,1398900365⟩⟩,
        ⟨⟨true,148484204⟩,⟨true,147691964⟩⟩, ⟨⟨false,15890871⟩,⟨false,15990050⟩⟩,
        ⟨⟨true,1738143⟩,⟨true,1725339⟩⟩, ⟨⟨false,188812⟩,⟨false,190952⟩⟩,
        ⟨⟨true,21354⟩,⟨true,20497⟩⟩, ⟨⟨false,2054⟩,⟨false,2759⟩⟩, ⟨⟨true,599⟩,⟨false,86⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14792977048549⟩,⟨false,14807517472079⟩⟩, [
        ⟨⟨false,14727472123982⟩,⟨false,14742039844293⟩⟩,
        ⟨⟨true,1322273361554⟩,⟨true,1319649338975⟩⟩,
        ⟨⟨false,130450064282⟩,⟨false,130819856175⟩⟩,
        ⟨⟨true,13296141293⟩,⟨true,13247263027⟩⟩, ⟨⟨false,1385021267⟩,⟨false,1391284819⟩⟩,
        ⟨⟨true,147585606⟩,⟨true,146796573⟩⟩, ⟨⟨false,15799767⟩,⟨false,15898567⟩⟩,
        ⟨⟨true,1727376⟩,⟨true,1714580⟩⟩, ⟨⟨false,187669⟩,⟨false,189842⟩⟩,
        ⟨⟨true,21237⟩,⟨true,20338⟩⟩, ⟨⟨false,2024⟩,⟨false,2778⟩⟩, ⟨⟨true,613⟩,⟨false,120⟩⟩], [
        ⟨⟨false,14792977048549⟩,⟨false,14807517472079⟩⟩,
        ⟨⟨true,1328929316593⟩,⟨true,1326301936222⟩⟩,
        ⟨⟨false,131145641648⟩,⟨false,131516399155⟩⟩,
        ⟨⟨true,13370035575⟩,⟨true,13320990556⟩⟩, ⟨⟨false,1392957054⟩,⟨false,1399245406⟩⟩,
        ⟨⟨true,148450407⟩,⟨true,147657950⟩⟩, ⟨⟨false,15894183⟩,⟨false,15993430⟩⟩,
        ⟨⟨true,1737838⟩,⟨true,1724982⟩⟩, ⟨⟨false,188820⟩,⟨false,191008⟩⟩,
        ⟨⟨true,21370⟩,⟨true,20465⟩⟩, ⟨⟨false,2038⟩,⟨false,2791⟩⟩, ⟨⟨true,615⟩,⟨false,118⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14795047162963⟩,⟨false,14809590417705⟩⟩, [
        ⟨⟨false,14729528962570⟩,⟨false,14744099516610⟩⟩,
        ⟨⟨true,1322040399538⟩,⟨true,1319415896226⟩⟩,
        ⟨⟨false,130476491149⟩,⟨false,130846356060⟩⟩,
        ⟨⟨true,13293138824⟩,⟨true,13244250039⟩⟩, ⟨⟨false,1385362909⟩,⟨false,1391627944⟩⟩,
        ⟨⟨true,147546689⟩,⟨true,146757415⟩⟩, ⟨⟨false,15804188⟩,⟨false,15903062⟩⟩,
        ⟨⟨true,1726891⟩,⟨true,1714045⟩⟩, ⟨⟨false,187704⟩,⟨false,189925⟩⟩,
        ⟨⟨true,21253⟩,⟨true,20306⟩⟩, ⟨⟨false,2008⟩,⟨false,2810⟩⟩, ⟨⟨true,629⟩,⟨false,152⟩⟩], [
        ⟨⟨false,14795047162963⟩,⟨false,14809590417705⟩⟩,
        ⟨⟨true,1328694846216⟩,⟨true,1326066984332⟩⟩,
        ⟨⟨false,131172240161⟩,⟨false,131543070895⟩⟩,
        ⟨⟨true,13367013547⟩,⟨true,13317957969⟩⟩, ⟨⟨false,1393300928⟩,⟨false,1399590770⟩⟩,
        ⟨⟨true,148411235⟩,⟨true,147618540⟩⟩, ⟨⟨false,15898635⟩,⟨false,15997953⟩⟩,
        ⟨⟨true,1737350⟩,⟨true,1724443⟩⟩, ⟨⟨false,188855⟩,⟨false,191091⟩⟩,
        ⟨⟨true,21386⟩,⟨true,20433⟩⟩, ⟨⟨false,2022⟩,⟨false,2823⟩⟩, ⟨⟨true,631⟩,⟨false,150⟩⟩,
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
        (hz : (⟨⟨true,647926494939⟩,⟨true,638109426834⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,647926494939⟩,⟨true,638109426834⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z23B0
