import Discharge.CalEarly.P3Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z17B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z17D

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

private def midA : Iv := ⟨⟨false,22403828500749⟩,⟨false,22405867851724⟩⟩
private def halfA : Iv := ⟨⟨false,4006396874762⟩,⟨false,4006460251399⟩⟩
private def midB : Iv := ⟨⟨false,30591140301964⟩,⟨false,30592191665770⟩⟩
private def halfB : Iv := ⟨⟨false,4179863562646⟩,⟨false,4180914926452⟩⟩
private def midDiff : Iv := ⟨⟨true,8187311801217⟩,⟨true,8186323814044⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133459672279⟩,⟨true,4133407409878⟩⟩,
    ⟨⟨false,131921379515⟩,⟨false,131922308272⟩⟩, ⟨⟨false,1167225899⟩,⟨false,1167316818⟩⟩,
    ⟨⟨true,13629186⟩,⟨true,13629052⟩⟩, ⟨⟨true,1035913⟩,⟨true,1035821⟩⟩,
    ⟨⟨false,10994⟩,⟨false,10999⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133404392434⟩,⟨false,4133462725666⟩⟩,
    ⟨⟨false,133042763796⟩,⟨false,133078791591⟩⟩, ⟨⟨false,1478629771⟩,⟨false,1479302789⟩⟩,
    ⟨⟨true,12859686⟩,⟨true,12846811⟩⟩, ⟨⟨true,1350346⟩,⟨true,1349053⟩⟩,
    ⟨⟨false,6126⟩,⟨false,6150⟩⟩, ⟨⟨false,2114⟩,⟨false,2121⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1768052673542⟩,⟨false,1768631345257⟩⟩, [
        ⟨⟨false,1756975287045⟩,⟨false,1757559180141⟩⟩,
        ⟨⟨true,196918720461⟩,⟨true,196763053958⟩⟩,
        ⟨⟨false,22065766178⟩,⟨false,22093572368⟩⟩, ⟨⟨true,2482229307⟩,⟨true,2477919017⟩⟩,
        ⟨⟨false,278639063⟩,⟨false,279260227⟩⟩, ⟨⟨true,31460165⟩,⟨true,31374500⟩⟩,
        ⟨⟨false,3537384⟩,⟨false,3548884⟩⟩, ⟨⟨true,400874⟩,⟨true,399334⟩⟩,
        ⟨⟨false,45125⟩,⟨false,45353⟩⟩, ⟨⟨true,5159⟩,⟨true,5088⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1768052673542⟩,⟨false,1768631345257⟩⟩,
        ⟨⟨true,198162697821⟩,⟨true,198007020993⟩⟩,
        ⟨⟨false,22205649926⟩,⟨false,22233525798⟩⟩, ⟨⟨true,2497995942⟩,⟨true,2493669934⟩⟩,
        ⟨⟨false,280414955⟩,⟨false,281038798⟩⟩, ⟨⟨true,31661062⟩,⟨true,31574989⟩⟩,
        ⟨⟨false,3560051⟩,⟨false,3571604⟩⟩, ⟨⟨true,403443⟩,⟨true,401901⟩⟩,
        ⟨⟨false,45417⟩,⟨false,45645⟩⟩, ⟨⟨true,5192⟩,⟨true,5118⟩⟩,
        ⟨⟨false,557⟩,⟨false,610⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3061032005677⟩,⟨false,3061984806169⟩⟩, [
        ⟨⟨false,3043808999195⟩,⟨false,3044770841753⟩⟩,
        ⟨⟨true,322458414055⟩,⟨true,322199847207⟩⟩,
        ⟨⟨false,34315407734⟩,⟨false,34359877311⟩⟩, ⟨⟨true,3682944116⟩,⟨true,3676340298⟩⟩,
        ⟨⟨false,396094592⟩,⟨false,397007174⟩⟩, ⟨⟨true,43027472⟩,⟨true,42906469⟩⟩,
        ⟨⟨false,4671563⟩,⟨false,4687245⟩⟩, ⟨⟨true,513106⟩,⟨true,511058⟩⟩,
        ⟨⟨false,56132⟩,⟨false,56455⟩⟩, ⟨⟨true,6278⟩,⟨true,6154⟩⟩,
        ⟨⟨false,639⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3061032005677⟩,⟨false,3061984806169⟩⟩,
        ⟨⟨true,324303600990⟩,⟨true,324045064331⟩⟩,
        ⟨⟨false,34514219596⟩,⟨false,34558788324⟩⟩, ⟨⟨true,3704502715⟩,⟨true,3697876922⟩⟩,
        ⟨⟨false,398439526⟩,⟨false,399355741⟩⟩, ⟨⟨true,43284560⟩,⟨true,43163022⟩⟩,
        ⟨⟨false,4699765⟩,⟨false,4715511⟩⟩, ⟨⟨true,516225⟩,⟨true,514173⟩⟩,
        ⟨⟨false,56478⟩,⟨false,56799⟩⟩, ⟨⟨true,6317⟩,⟨true,6188⟩⟩,
        ⟨⟨false,641⟩,⟨false,745⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3998780704053⟩,⟨false,3999969312158⟩⟩, [
        ⟨⟨false,3978329292198⟩,⟨false,3979529561734⟩⟩,
        ⟨⟨true,399993345957⟩,⟨true,399667069838⟩⟩,
        ⟨⟨false,40753505956⟩,⟨false,40807704026⟩⟩, ⟨⟨true,4220510911⟩,⟨true,4212744982⟩⟩,
        ⟨⟨false,440897350⟩,⟨false,441937212⟩⟩, ⟨⟨true,46791971⟩,⟨true,46657682⟩⟩,
        ⟨⟨false,4986377⟩,⟨false,5003427⟩⟩, ⟨⟨true,539738⟩,⟨true,537527⟩⟩,
        ⟨⟨false,58339⟩,⟨false,58724⟩⟩, ⟨⟨true,6491⟩,⟨true,6317⟩⟩,
        ⟨⟨false,630⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3998780704053⟩,⟨false,3999969312158⟩⟩,
        ⟨⟨true,402107475202⟩,⟨true,401781270710⟩⟩,
        ⟨⟨false,40974784629⟩,⟨false,41029093556⟩⟩, ⟨⟨true,4243952904⟩,⟨true,4236162710⟩⟩,
        ⟨⟨false,443400159⟩,⟨false,444443961⟩⟩, ⟨⟨true,47062375⟩,⟨true,46927515⟩⟩,
        ⟨⟨false,5015700⟩,⟨false,5032815⟩⟩, ⟨⟨true,542953⟩,⟨true,540736⟩⟩,
        ⟨⟨false,58697⟩,⟨false,59076⟩⟩, ⟨⟨true,6532⟩,⟨true,6352⟩⟩,
        ⟨⟨false,632⟩,⟨false,785⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4673277451856⟩,⟨false,4674610142952⟩⟩, [
        ⟨⟨false,4651248996531⟩,⟨false,4652595029858⟩⟩,
        ⟨⟨true,445960712882⟩,⟨true,445589957148⟩⟩,
        ⟨⟨false,43899423930⟩,⟨false,43959116367⟩⟩, ⟨⟨true,4437377864⟩,⟨true,4429060167⟩⟩,
        ⟨⟨false,455825652⟩,⟨false,456916022⟩⟩, ⟨⟨true,47830266⟩,⟨true,47691557⟩⟩,
        ⟨⟨false,5058211⟩,⟨false,5075661⟩⟩, ⟨⟨true,544800⟩,⟨true,542514⟩⟩,
        ⟨⟨false,58665⟩,⟨false,59100⟩⟩, ⟨⟨true,6540⟩,⟨true,6317⟩⟩,
        ⟨⟨false,614⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4673277451856⟩,⟨false,4674610142952⟩⟩,
        ⟨⟨true,448183253269⟩,⟨true,447812597045⟩⟩,
        ⟨⟨false,44128186224⟩,⟨false,44187993839⟩⟩, ⟨⟨true,4461338901⟩,⟨true,4452996194⟩⟩,
        ⟨⟨false,458364483⟩,⟨false,459458873⟩⟩, ⟨⟨true,48103186⟩,⟨true,47963903⟩⟩,
        ⟨⟨false,5087709⟩,⟨false,5105226⟩⟩, ⟨⟨true,548028⟩,⟨true,545739⟩⟩,
        ⟨⟨false,59024⟩,⟨false,59452⟩⟩, ⟨⟨true,6581⟩,⟨true,6352⟩⟩,
        ⟨⟨false,616⟩,⟨false,817⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5154417771290⟩,⟨false,5155835054679⟩⟩, [
        ⟨⟨false,5131695051159⟩,⟨false,5133126672858⟩⟩,
        ⟨⟨true,471705649023⟩,⟨true,471305651457⟩⟩,
        ⟨⟨false,45284453051⟩,⟨false,45347104008⟩⟩, ⟨⟨true,4512666163⟩,⟨true,4504110141⟩⟩,
        ⟨⟨false,459916185⟩,⟨false,461023994⟩⟩, ⟨⟨true,48055692⟩,⟨true,47915748⟩⟩,
        ⟨⟨false,5070548⟩,⟨false,5088113⟩⟩, ⟨⟨true,545512⟩,⟨true,543176⟩⟩,
        ⟨⟨false,58679⟩,⟨false,59162⟩⟩, ⟨⟨true,6572⟩,⟨true,6301⟩⟩,
        ⟨⟨false,598⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5154417771290⟩,⟨false,5155835054679⟩⟩,
        ⟨⟨true,473965794831⟩,⟨true,473565911235⟩⟩,
        ⟨⟨false,45515265796⟩,⟨false,45578033378⟩⟩, ⟨⟨true,4536739793⟩,⟨true,4528158558⟩⟩,
        ⟨⟨false,462461210⟩,⟨false,463573056⟩⟩, ⟨⟨true,48328955⟩,⟨true,48188438⟩⟩,
        ⟨⟨false,5100065⟩,⟨false,5117698⟩⟩, ⟨⟨true,548742⟩,⟨true,546401⟩⟩,
        ⟨⟨false,59038⟩,⟨false,59514⟩⟩, ⟨⟨true,6613⟩,⟨true,6336⟩⟩,
        ⟨⟨false,600⟩,⟨false,849⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5494796291552⟩,⟨false,5496260568832⟩⟩, [
        ⟨⟨false,5471814580943⟩,⟨false,5473293724770⟩⟩,
        ⟨⟨true,484900077703⟩,⟨true,484480778737⟩⟩,
        ⟨⟨false,45800961833⟩,⟨false,45865089066⟩⟩, ⟨⟨true,4533235465⟩,⟨true,4524590954⟩⟩,
        ⟨⟨false,460737019⟩,⟨false,461849661⟩⟩, ⟨⟨true,48089181⟩,⟨true,47948959⟩⟩,
        ⟨⟨false,5071884⟩,⟨false,5089506⟩⟩, ⟨⟨true,545591⟩,⟨true,543207⟩⟩,
        ⟨⟨false,58663⟩,⟨false,59194⟩⟩, ⟨⟨true,6604⟩,⟨true,6285⟩⟩,
        ⟨⟨false,582⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5494796291552⟩,⟨false,5496260568832⟩⟩,
        ⟨⟨true,487170487400⟩,⟨true,486751307992⟩⟩,
        ⟨⟨false,46032186163⟩,⟨false,46096430441⟩⟩, ⟨⟨true,4557325800⟩,⟨true,4548656033⟩⟩,
        ⟨⟨false,463282725⟩,⟨false,464399408⟩⟩, ⟨⟨true,48362473⟩,⟨true,48221679⟩⟩,
        ⟨⟨false,5101401⟩,⟨false,5119092⟩⟩, ⟨⟨true,548821⟩,⟨true,546432⟩⟩,
        ⟨⟨false,59022⟩,⟨false,59546⟩⟩, ⟨⟨true,6645⟩,⟨true,6320⟩⟩,
        ⟨⟨false,584⟩,⟨false,881⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5733605484236⟩,⟨false,5735093727865⟩⟩, [
        ⟨⟨false,5710553234726⟩,⟨false,5712056574548⟩⟩,
        ⟨⟨true,490614247484⟩,⟨true,490182113912⟩⟩,
        ⟨⟨false,45941468748⟩,⟨false,46006232046⟩⟩, ⟨⟨true,4536821116⟩,⟨true,4528151912⟩⟩,
        ⟨⟨false,460829461⟩,⟨false,461943012⟩⟩, ⟨⟨true,48091681⟩,⟨true,47951390⟩⟩,
        ⟨⟨false,5071926⟩,⟨false,5089597⟩⟩, ⟨⟨true,545623⟩,⟨true,543191⟩⟩,
        ⟨⟨false,58647⟩,⟨false,59226⟩⟩, ⟨⟨true,6636⟩,⟨true,6269⟩⟩,
        ⟨⟨false,566⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5733605484236⟩,⟨false,5735093727865⟩⟩,
        ⟨⟨true,492886443504⟩,⟨true,492454430749⟩⟩,
        ⟨⟨false,46172739492⟩,⟨false,46237619918⟩⟩, ⟨⟨true,4560912690⟩,⟨true,4552218218⟩⟩,
        ⟨⟨false,463375200⟩,⟨false,464492793⟩⟩, ⟨⟨true,48364974⟩,⟨true,48224111⟩⟩,
        ⟨⟨false,5101443⟩,⟨false,5119183⟩⟩, ⟨⟨true,548853⟩,⟨true,546416⟩⟩,
        ⟨⟨false,59006⟩,⟨false,59578⟩⟩, ⟨⟨true,6677⟩,⟨true,6304⟩⟩,
        ⟨⟨false,568⟩,⟨false,913⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5899770056909⟩,⟨false,5901268718798⟩⟩, [
        ⟨⟨false,5876709540549⟩,⟨false,5878223352530⟩⟩,
        ⟨⟨true,492111310441⟩,⟨true,491670552846⟩⟩,
        ⟨⟨false,45957858202⟩,⟨false,46022800951⟩⟩, ⟨⟨true,4537024240⟩,⟨true,4528351740⟩⟩,
        ⟨⟨false,460832026⟩,⟨false,461945672⟩⟩, ⟨⟨true,48091744⟩,⟨true,47951404⟩⟩,
        ⟨⟨false,5071910⟩,⟨false,5089629⟩⟩, ⟨⟨true,545655⟩,⟨true,543175⟩⟩,
        ⟨⟨false,58631⟩,⟨false,59258⟩⟩, ⟨⟨true,6668⟩,⟨true,6253⟩⟩,
        ⟨⟨false,550⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5899770056909⟩,⟨false,5901268718798⟩⟩,
        ⟨⟨true,494383607206⟩,⟨true,493942970417⟩⟩,
        ⟨⟨false,46189130247⟩,⟨false,46254190130⟩⟩, ⟨⟨true,4561115832⟩,⟨true,4552418065⟩⟩,
        ⟨⟨false,463377765⟩,⟨false,464495453⟩⟩, ⟨⟨true,48365037⟩,⟨true,48224125⟩⟩,
        ⟨⟨false,5101427⟩,⟨false,5119215⟩⟩, ⟨⟨true,548885⟩,⟨true,546400⟩⟩,
        ⟨⟨false,58990⟩,⟨false,59610⟩⟩, ⟨⟨true,6709⟩,⟨true,6288⟩⟩,
        ⟨⟨false,552⟩,⟨false,945⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6014431193144⟩,⟨false,6015937002155⟩⟩, [
        ⟨⟨false,5991367526904⟩,⟨false,5992888513649⟩⟩,
        ⟨⟨true,491425585895⟩,⟨true,490978947365⟩⟩,
        ⟨⟨false,45964090350⟩,⟨false,46029112726⟩⟩, ⟨⟨true,4536960304⟩,⟨true,4528286588⟩⟩,
        ⟨⟨false,460832713⟩,⟨false,461946417⟩⟩, ⟨⟨true,48091757⟩,⟨true,47951369⟩⟩,
        ⟨⟨false,5071894⟩,⟨false,5089661⟩⟩, ⟨⟨true,545672⟩,⟨true,543144⟩⟩,
        ⟨⟨false,58615⟩,⟨false,59290⟩⟩, ⟨⟨true,6685⟩,⟨true,6222⟩⟩,
        ⟨⟨false,534⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6014431193144⟩,⟨false,6015937002155⟩⟩,
        ⟨⟨true,493697850251⟩,⟨true,493251332800⟩⟩,
        ⟨⟨false,46195362749⟩,⟨false,46260502263⟩⟩, ⟨⟨true,4561051893⟩,⟨true,4552352907⟩⟩,
        ⟨⟨false,463378452⟩,⟨false,464496198⟩⟩, ⟨⟨true,48365050⟩,⟨true,48224090⟩⟩,
        ⟨⟨false,5101411⟩,⟨false,5119247⟩⟩, ⟨⟨true,548902⟩,⟨true,546369⟩⟩,
        ⟨⟨false,58974⟩,⟨false,59642⟩⟩, ⟨⟨true,6726⟩,⟨true,6257⟩⟩,
        ⟨⟨false,536⟩,⟨false,977⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6092897526744⟩,⟨false,6094411520947⟩⟩, [
        ⟨⟨false,6069815681184⟩,⟨false,6071344930888⟩⟩,
        ⟨⟨true,489775255715⟩,⟨true,489324541501⟩⟩,
        ⟨⟨false,46000284985⟩,⟨false,46065470093⟩⟩, ⟨⟨true,4536136164⟩,⟨true,4527456749⟩⟩,
        ⟨⟨false,460852094⟩,⟨false,461966006⟩⟩, ⟨⟨true,48091312⟩,⟨true,47950871⟩⟩,
        ⟨⟨false,5071884⟩,⟨false,5089699⟩⟩, ⟨⟨true,545688⟩,⟨true,543112⟩⟩,
        ⟨⟨false,58599⟩,⟨false,59322⟩⟩, ⟨⟨true,6701⟩,⟨true,6190⟩⟩,
        ⟨⟨false,518⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6092897526744⟩,⟨false,6094411520947⟩⟩,
        ⟨⟨true,492047106001⟩,⟨true,491596513901⟩⟩,
        ⟨⟨false,46231567132⟩,⟨false,46296869373⟩⟩, ⟨⟨true,4560227518⟩,⟨true,4551522832⟩⟩,
        ⟨⟨false,463397841⟩,⟨false,464515791⟩⟩, ⟨⟨true,48364605⟩,⟨true,48223592⟩⟩,
        ⟨⟨false,5101401⟩,⟨false,5119285⟩⟩, ⟨⟨true,548918⟩,⟨true,546337⟩⟩,
        ⟨⟨false,58958⟩,⟨false,59674⟩⟩, ⟨⟨true,6742⟩,⟨true,6225⟩⟩,
        ⟨⟨false,520⟩,⟨false,1009⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6146151120396⟩,⟨false,6147672921970⟩⟩, [
        ⟨⟨false,6123033872286⟩,⟨false,6124571020035⟩⟩,
        ⟨⟨true,487850914414⟩,⟨true,487397337876⟩⟩,
        ⟨⟨false,46070876678⟩,⟨false,46136257629⟩⟩, ⟨⟨true,4533510141⟩,⟨true,4524820034⟩⟩,
        ⟨⟨false,460951074⟩,⟨false,462065573⟩⟩, ⟨⟨true,48087553⟩,⟨true,47947042⟩⟩,
        ⟨⟨false,5072005⟩,⟨false,5089869⟩⟩, ⟨⟨true,545704⟩,⟨true,543080⟩⟩,
        ⟨⟨false,58583⟩,⟨false,59354⟩⟩, ⟨⟨true,6717⟩,⟨true,6158⟩⟩,
        ⟨⟨false,502⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6146151120396⟩,⟨false,6147672921970⟩⟩,
        ⟨⟨true,490121447712⟩,⟨true,489667994950⟩⟩,
        ⟨⟨false,46302208483⟩,⟨false,46367706560⟩⟩, ⟨⟨true,4557599601⟩,⟨true,4548884218⟩⟩,
        ⟨⟨false,463496893⟩,⟨false,464615434⟩⟩, ⟨⟨true,48360845⟩,⟨true,48219760⟩⟩,
        ⟨⟨false,5101522⟩,⟨false,5119456⟩⟩, ⟨⟨true,548934⟩,⟨true,546305⟩⟩,
        ⟨⟨false,58942⟩,⟨false,59706⟩⟩, ⟨⟨true,6758⟩,⟨true,6193⟩⟩,
        ⟨⟨false,504⟩,⟨false,1041⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6181994827487⟩,⟨false,6183523411073⟩⟩, [
        ⟨⟨false,6158829927489⟩,⟨false,6160373941176⟩⟩,
        ⟨⟨true,486012904691⟩,⟨true,485557294891⟩⟩,
        ⟨⟨false,46165933924⟩,⟨false,46231509929⟩⟩, ⟨⟨true,4528558648⟩,⟨true,4519853973⟩⟩,
        ⟨⟨false,461210790⟩,⟨false,462326325⟩⟩, ⟨⟨true,48073858⟩,⟨true,47933236⟩⟩,
        ⟨⟨false,5072711⟩,⟨false,5090626⟩⟩, ⟨⟨true,545689⟩,⟨true,543017⟩⟩,
        ⟨⟨false,58567⟩,⟨false,59386⟩⟩, ⟨⟨true,6733⟩,⟨true,6126⟩⟩,
        ⟨⟨false,486⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6181994827487⟩,⟨false,6183523411073⟩⟩,
        ⟨⟨true,488280955919⟩,⟨true,487825471823⟩⟩,
        ⟨⟨false,46397395934⟩,⟨false,46463089073⟩⟩, ⟨⟨true,4552641231⟩,⟨true,4543911273⟩⟩,
        ⟨⟨false,463756974⟩,⟨false,464876553⟩⟩, ⟨⟨true,48347131⟩,⟨true,48205934⟩⟩,
        ⟨⟨false,5102229⟩,⟨false,5120214⟩⟩, ⟨⟨true,548919⟩,⟨true,546242⟩⟩,
        ⟨⟨false,58926⟩,⟨false,59738⟩⟩, ⟨⟨true,6774⟩,⟨true,6161⟩⟩,
        ⟨⟨false,488⟩,⟨false,1073⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6205921117254⟩,⟨false,6207455254726⟩⟩, [
        ⟨⟨false,6182702908164⟩,⟨false,6184252544553⟩⟩,
        ⟨⟨true,484423006163⟩,⟨true,483965939605⟩⟩,
        ⟨⟨false,46272274187⟩,⟨false,46338026920⟩⟩, ⟨⟨true,4521415224⟩,⟨true,4512693590⟩⟩,
        ⟨⟨false,461692693⟩,⟨false,462809741⟩⟩, ⟨⟨true,48041232⟩,⟨true,47900440⟩⟩,
        ⟨⟨false,5074908⟩,⟨false,5092881⟩⟩, ⟨⟨true,545562⟩,⟨true,542841⟩⟩,
        ⟨⟨false,58553⟩,⟨false,59420⟩⟩, ⟨⟨true,6749⟩,⟨true,6094⟩⟩,
        ⟨⟨false,470⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6205921117254⟩,⟨false,6207455254726⟩⟩,
        ⟨⟨true,486687476439⟩,⟨true,486230537406⟩⟩,
        ⟨⟨false,46503977784⟩,⟨false,46569847694⟩⟩, ⟨⟨true,4545481441⟩,⟨true,4536734510⟩⟩,
        ⟨⟨false,464239992⟩,⟨false,465361083⟩⟩, ⟨⟨true,48314429⟩,⟨true,48173062⟩⟩,
        ⟨⟨false,5104432⟩,⟨false,5122472⟩⟩, ⟨⟨true,548791⟩,⟨true,546065⟩⟩,
        ⟨⟨false,58912⟩,⟨false,59772⟩⟩, ⟨⟨true,6790⟩,⟨true,6129⟩⟩,
        ⟨⟨false,472⟩,⟨false,1105⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6221760426370⟩,⟨false,6223298925200⟩⟩, [
        ⟨⟨false,6198488951507⟩,⟨false,6200043001103⟩⟩,
        ⟨⟨true,483129923794⟩,⟨true,482671798859⟩⟩,
        ⟨⟨false,46378496925⟩,⟨false,46444401194⟩⟩, ⟨⟨true,4512664094⟩,⟨true,4503924772⟩⟩,
        ⟨⟨false,462415722⟩,⟨false,463534668⟩⟩, ⟨⟨true,47981343⟩,⟨true,47840317⟩⟩,
        ⟨⟨false,5079862⟩,⟨false,5097902⟩⟩, ⟨⟨true,545170⟩,⟨true,542400⟩⟩,
        ⟨⟨false,58564⟩,⟨false,59479⟩⟩, ⟨⟨true,6765⟩,⟨true,6062⟩⟩,
        ⟨⟨false,454⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6221760426370⟩,⟨false,6223298925200⟩⟩,
        ⟨⟨true,485390005738⟩,⟨true,484932010003⟩⟩,
        ⟨⟨false,46610563093⟩,⟨false,46676584621⟩⟩, ⟨⟨true,4536700267⟩,⟨true,4527935625⟩⟩,
        ⟨⟨false,464965517⟩,⟨false,466088509⟩⟩, ⟨⟨true,48254335⟩,⟨true,48112729⟩⟩,
        ⟨⟨false,5109403⟩,⟨false,5127509⟩⟩, ⟨⟨true,548398⟩,⟨true,545624⟩⟩,
        ⟨⟨false,58923⟩,⟨false,59832⟩⟩, ⟨⟨true,6806⟩,⟨true,6097⟩⟩,
        ⟨⟨false,456⟩,⟨false,1137⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6232159521432⟩,⟨false,6233701336387⟩⟩, [
        ⟨⟨false,6208838797035⟩,⟨false,6210396199221⟩⟩,
        ⟨⟨true,482122988858⟩,⟨true,481664080870⟩⟩,
        ⟨⟨false,46476661561⟩,⟨false,46542691118⟩⟩, ⟨⟨true,4503074444⟩,⟨true,4494318000⟩⟩,
        ⟨⟨false,463354460⟩,⟨false,464475562⟩⟩, ⟨⟨true,47889278⟩,⟨true,47747954⟩⟩,
        ⟨⟨false,5088888⟩,⟨false,5107007⟩⟩, ⟨⟨true,544301⟩,⟨true,541481⟩⟩,
        ⟨⟨false,58627⟩,⟨false,59592⟩⟩, ⟨⟨true,6781⟩,⟨true,6030⟩⟩,
        ⟨⟨false,438⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6232159521432⟩,⟨false,6233701336387⟩⟩,
        ⟨⟨true,484378259539⟩,⟨true,483919481979⟩⟩,
        ⟨⟨false,46709198710⟩,⟨false,46775345655⟩⟩, ⟨⟨true,4527064415⟩,⟨true,4518282618⟩⟩,
        ⟨⟨false,465908798⟩,⟨false,467033950⟩⟩, ⟨⟨true,48161826⟩,⟨true,48019919⟩⟩,
        ⟨⟨false,5118473⟩,⟨false,5136658⟩⟩, ⟨⟨true,547527⟩,⟨true,544701⟩⟩,
        ⟨⟨false,58988⟩,⟨false,59945⟩⟩, ⟨⟨true,6822⟩,⟨true,6065⟩⟩,
        ⟨⟨false,440⟩,⟨false,1169⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6238930528980⟩,⟨false,6240474800015⟩⟩, [
        ⟨⟨false,6215566815308⟩,⟨false,6217126697532⟩⟩,
        ⟨⟨true,481364549478⟩,⟨true,480905064607⟩⟩,
        ⟨⟨false,46562290756⟩,⟨false,46628421103⟩⟩, ⟨⟨true,4493391894⟩,⟨true,4484619727⟩⟩,
        ⟨⟨false,464451004⟩,⟨false,465574400⟩⟩, ⟨⟨true,47764920⟩,⟨true,47623244⟩⟩,
        ⟨⟨false,5102993⟩,⟨false,5121201⟩⟩, ⟨⟨true,542718⟩,⟨true,539843⟩⟩,
        ⟨⟨false,58788⟩,⟨false,59801⟩⟩, ⟨⟨true,6784⟩,⟨true,5985⟩⟩,
        ⟨⟨false,422⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6238930528980⟩,⟨false,6240474800015⟩⟩,
        ⟨⟨true,483614959008⟩,⟨true,483155605257⟩⟩,
        ⟨⟨false,46795378435⟩,⟨false,46861626347⟩⟩, ⟨⟨true,4517319418⟩,⟨true,4508521853⟩⟩,
        ⟨⟨false,467012436⟩,⟨false,468139890⟩⟩, ⟨⟨true,48036659⟩,⟨true,47894399⟩⟩,
        ⟨⟨false,5132670⟩,⟨false,5150944⟩⟩, ⟨⟨true,545933⟩,⟨true,543054⟩⟩,
        ⟨⟨false,59149⟩,⟨false,60155⟩⟩, ⟨⟨true,6825⟩,⟨true,6020⟩⟩,
        ⟨⟨false,424⟩,⟨false,1201⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5674913459910⟩,⟨false,5681768423247⟩⟩, [
        ⟨⟨false,5638722684266⟩,⟨false,5645584663527⟩⟩,
        ⟨⟨true,638203786330⟩,⟨true,636926179051⟩⟩,
        ⟨⟨false,72041202982⟩,⟨false,72243307119⟩⟩, ⟨⟨true,8188754188⟩,⟨true,8159253813⟩⟩,
        ⟨⟨false,925317664⟩,⟨false,929422888⟩⟩, ⟨⟨true,105627452⟩,⟨true,105073846⟩⟩,
        ⟨⟨false,11946844⟩,⟨false,12019886⟩⟩, ⟨⟨true,1369557⟩,⟨true,1360042⟩⟩,
        ⟨⟨false,155005⟩,⟨false,156257⟩⟩, ⟨⟨true,17864⟩,⟨true,17671⟩⟩,
        ⟨⟨false,1998⟩,⟨false,2069⟩⟩, ⟨⟨true,261⟩,⟨true,203⟩⟩], [
        ⟨⟨false,5674913459910⟩,⟨false,5681768423247⟩⟩,
        ⟨⟨true,642305239440⟩,⟨true,641025112909⟩⟩,
        ⟨⟨false,72506055169⟩,⟨false,72708825705⟩⟩, ⟨⟨true,8241660084⟩,⟨true,8212040236⟩⟩,
        ⟨⟨false,931319511⟩,⟨false,935443364⟩⟩, ⟨⟨true,106313426⟩,⟨true,105757120⟩⟩,
        ⟨⟨false,12024722⟩,⟨false,12098147⟩⟩, ⟨⟨true,1378497⟩,⟨true,1368934⟩⟩,
        ⟨⟨false,156021⟩,⟨false,157281⟩⟩, ⟨⟨true,17982⟩,⟨true,17788⟩⟩,
        ⟨⟨false,2009⟩,⟨false,2081⟩⟩, ⟨⟨true,262⟩,⟨true,205⟩⟩, ⟨⟨false,0⟩,⟨false,54⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9238615815747⟩,⟨false,9249246391612⟩⟩, [
        ⟨⟨false,9185140317366⟩,⟨false,9195785806573⟩⟩,
        ⟨⟨true,987991346495⟩,⟨true,986040365774⟩⟩,
        ⟨⟨false,106470018824⟩,⟨false,106768676354⟩⟩,
        ⟨⟨true,11602610812⟩,⟨true,11560546336⟩⟩, ⟨⟨false,1261923826⟩,⟨false,1267576594⟩⟩,
        ⟨⟨true,139180556⟩,⟨true,138442884⟩⟩, ⟨⟨false,15260393⟩,⟨false,15354834⟩⟩,
        ⟨⟨true,1701596⟩,⟨true,1689603⟩⟩, ⟨⟨false,187821⟩,⟨false,189382⟩⟩,
        ⟨⟨true,21197⟩,⟨true,20923⟩⟩, ⟨⟨false,2300⟩,⟨false,2424⟩⟩, ⟨⟨true,320⟩,⟨true,209⟩⟩], [
        ⟨⟨false,9238615815747⟩,⟨false,9249246391612⟩⟩,
        ⟨⟨true,993801141968⟩,⟨true,991846905870⟩⟩,
        ⟨⟨false,107103864236⟩,⟨false,107403413368⟩⟩,
        ⟨⟨true,11672307445⟩,⟨true,11630085834⟩⟩, ⟨⟨false,1269589279⟩,⟨false,1275265961⟩⟩,
        ⟨⟨true,140032683⟩,⟨true,139291629⟩⟩, ⟨⟨false,15354760⟩,⟨false,15449661⟩⟩,
        ⟨⟨true,1712189⟩,⟨true,1700143⟩⟩, ⟨⟨false,189003⟩,⟨false,190573⟩⟩,
        ⟨⟨true,21330⟩,⟨true,21055⟩⟩, ⟨⟨false,2312⟩,⟨false,2440⟩⟩, ⟨⟨true,321⟩,⟨true,211⟩⟩,
        ⟨⟨true,16⟩,⟨false,86⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11456417873531⟩,⟨false,11469069002562⟩⟩, [
        ⟨⟨false,11395127743703⟩,⟨false,11407799746337⟩⟩,
        ⟨⟨true,1173625682740⟩,⟨true,1171326423016⟩⟩,
        ⟨⟨false,122043251445⟩,⟨false,122386459739⟩⟩,
        ⟨⟨true,12919817487⟩,⟨true,12872687669⟩⟩, ⟨⟨false,1372746393⟩,⟨false,1378939873⟩⟩,
        ⟨⟨true,148618162⟩,⟨true,147824947⟩⟩, ⟨⟨false,16056480⟩,⟨false,16156501⟩⟩,
        ⟨⟨true,1769861⟩,⟨true,1757287⟩⟩, ⟨⟨false,193568⟩,⟨false,195224⟩⟩,
        ⟨⟨true,21719⟩,⟨true,21392⟩⟩, ⟨⟨false,2316⟩,⟨false,2492⟩⟩, ⟨⟨true,352⟩,⟨true,193⟩⟩], [
        ⟨⟨false,11456417873531⟩,⟨false,11469069002562⟩⟩,
        ⟨⟨true,1180094069605⟩,⟨true,1177791398939⟩⟩,
        ⟨⟨false,122732708317⟩,⟨false,123076877906⟩⟩,
        ⟨⟨true,12994232915⟩,⟨true,12946935188⟩⟩, ⟨⟨false,1380811343⟩,⟨false,1387030068⟩⟩,
        ⟨⟨true,149504411⟩,⟨true,148707669⟩⟩, ⟨⟨false,16153741⟩,⟨false,16254241⟩⟩,
        ⟨⟨true,1780705⟩,⟨true,1768076⟩⟩, ⟨⟨false,194774⟩,⟨false,196439⟩⟩,
        ⟨⟨true,21854⟩,⟨true,21526⟩⟩, ⟨⟨false,2329⟩,⟨false,2508⟩⟩, ⟨⟨true,353⟩,⟨true,195⟩⟩,
        ⟨⟨true,32⟩,⟨false,118⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12824220129594⟩,⟨false,12837914528142⟩⟩, [
        ⟨⟨false,12759644443160⟩,⟨false,12773363472475⟩⟩,
        ⟨⟨true,1268163066617⟩,⟨true,1265686485898⟩⟩,
        ⟨⟨false,128592730488⟩,⟨false,128955698669⟩⟩,
        ⟨⟨true,13377971838⟩,⟨true,13328934375⟩⟩, ⟨⟨false,1404641683⟩,⟨false,1411006532⟩⟩,
        ⟨⟨true,150870317⟩,⟨true,150062326⟩⟩, ⟨⟨false,16213934⟩,⟨false,16315221⟩⟩,
        ⟨⟨true,1781099⟩,⟨true,1768387⟩⟩, ⟨⟨false,194332⟩,⟨false,196045⟩⟩,
        ⟨⟨true,21800⟩,⟨true,21425⟩⟩, ⟨⟨false,2300⟩,⟨false,2524⟩⟩, ⟨⟨true,384⟩,⟨true,177⟩⟩], [
        ⟨⟨false,12824220129594⟩,⟨false,12837914528142⟩⟩,
        ⟨⟨true,1274860336676⟩,⟨true,1272380339982⟩⟩,
        ⟨⟨false,129298187877⟩,⟨false,129662136756⟩⟩,
        ⟨⟨true,13453512401⟩,⟨true,13404304304⟩⟩, ⟨⟨false,1412785631⟩,⟨false,1419176012⟩⟩,
        ⟨⟨true,151762171⟩,⟨true,150950623⟩⟩, ⟨⟨false,16311589⟩,⟨false,16413358⟩⟩,
        ⟨⟨true,1791971⟩,⟨true,1779204⟩⟩, ⟨⟨false,195540⟩,⟨false,197262⟩⟩,
        ⟨⟨true,21935⟩,⟨true,21559⟩⟩, ⟨⟨false,2313⟩,⟨false,2540⟩⟩, ⟨⟨true,385⟩,⟨true,179⟩⟩,
        ⟨⟨true,48⟩,⟨false,150⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13660213866392⟩,⟨false,13674421968737⟩⟩, [
        ⟨⟨false,13594392430020⟩,⟨false,13608627214817⟩⟩,
        ⟨⟨true,1313644875288⟩,⟨true,1311079264543⟩⟩,
        ⟨⟨false,131076130262⟩,⟨false,131447403344⟩⟩,
        ⟨⟨true,13515286614⟩,⟨true,13465597670⟩⟩, ⟨⟨false,1412204869⟩,⟨false,1418616872⟩⟩,
        ⟨⟨true,151294415⟩,⟨true,150483131⟩⟩, ⟨⟨false,16237453⟩,⟨false,16338988⟩⟩,
        ⟨⟨true,1782459⟩,⟨true,1769688⟩⟩, ⟨⟨false,194382⟩,⟨false,196145⟩⟩,
        ⟨⟨true,21832⟩,⟨true,21409⟩⟩, ⟨⟨false,2284⟩,⟨false,2556⟩⟩, ⟨⟨true,416⟩,⟨true,161⟩⟩], [
        ⟨⟨false,13660213866392⟩,⟨false,13674421968737⟩⟩,
        ⟨⟨true,1320410685112⟩,⟨true,1317841673259⟩⟩,
        ⟨⟨false,131785381607⟩,⟨false,132157640125⟩⟩,
        ⟨⟨true,13591038859⟩,⟨true,13541178705⟩⟩, ⟨⟨false,1420360626⟩,⟨false,1426798208⟩⟩,
        ⟨⟨true,152186937⟩,⟨true,151372093⟩⟩, ⟨⟨false,16335145⟩,⟨false,16437163⟩⟩,
        ⟨⟨true,1793335⟩,⟨true,1780505⟩⟩, ⟨⟨false,195590⟩,⟨false,197362⟩⟩,
        ⟨⟨true,21967⟩,⟨true,21543⟩⟩, ⟨⟨false,2297⟩,⟨false,2572⟩⟩, ⟨⟨true,417⟩,⟨true,163⟩⟩,
        ⟨⟨true,64⟩,⟨false,182⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14166576797265⟩,⟨false,14181021020087⟩⟩, [
        ⟨⟨false,14100354212279⟩,⟨false,14114826080676⟩⟩,
        ⟨⟨true,1333684610312⟩,⟨true,1331074624389⟩⟩,
        ⟨⟨false,131875520769⟩,⟨false,132250019613⟩⟩,
        ⟨⟨true,13547788143⟩,⟨true,13497907981⟩⟩, ⟨⟨false,1413524236⟩,⟨false,1419946653⟩⟩,
        ⟨⟨true,151349359⟩,⟨true,150537505⟩⟩, ⟨⟨false,16239694⟩,⟨false,16341300⟩⟩,
        ⟨⟨true,1782580⟩,⟨true,1769758⟩⟩, ⟨⟨false,194366⟩,⟨false,196177⟩⟩,
        ⟨⟨true,21864⟩,⟨true,21393⟩⟩, ⟨⟨false,2268⟩,⟨false,2588⟩⟩, ⟨⟨true,448⟩,⟨true,145⟩⟩], [
        ⟨⟨false,14166576797265⟩,⟨false,14181021020087⟩⟩,
        ⟨⟨true,1340466625910⟩,⟨true,1337853246820⟩⟩,
        ⟨⟨false,132585434191⟩,⟨false,132960919447⟩⟩,
        ⟨⟨true,13623567777⟩,⟨true,13573516311⟩⟩, ⟨⟨false,1421681128⟩,⟨false,1428129127⟩⟩,
        ⟨⟨true,152241930⟩,⟨true,151426515⟩⟩, ⟨⟨false,16337388⟩,⟨false,16439476⟩⟩,
        ⟨⟨true,1793456⟩,⟨true,1780575⟩⟩, ⟨⟨false,195574⟩,⟨false,197394⟩⟩,
        ⟨⟨true,21999⟩,⟨true,21527⟩⟩, ⟨⟨false,2281⟩,⟨false,2604⟩⟩, ⟨⟨true,449⟩,⟨true,147⟩⟩,
        ⟨⟨true,80⟩,⟨false,214⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14470525264704⟩,⟨false,14485066205829⟩⟩, [
        ⟨⟨false,14404207673303⟩,⟨false,14418776621100⟩⟩,
        ⟨⟨true,1341173896954⟩,⟨true,1338541689904⟩⟩,
        ⟨⟨false,132064596534⟩,⟨false,132440181772⟩⟩,
        ⟨⟨true,13552746711⟩,⟨true,13502824082⟩⟩, ⟨⟨false,1413655000⟩,⟨false,1420078968⟩⟩,
        ⟨⟨true,151352976⟩,⟨true,150541035⟩⟩, ⟨⟨false,16239768⟩,⟨false,16341423⟩⟩,
        ⟨⟨true,1782612⟩,⟨true,1769742⟩⟩, ⟨⟨false,194350⟩,⟨false,196209⟩⟩,
        ⟨⟨true,21896⟩,⟨true,21377⟩⟩, ⟨⟨false,2252⟩,⟨false,2620⟩⟩, ⟨⟨true,480⟩,⟨true,129⟩⟩], [
        ⟨⟨false,14470525264704⟩,⟨false,14485066205829⟩⟩,
        ⟨⟨true,1347958380703⟩,⟨true,1345322782385⟩⟩,
        ⟨⟨false,132774575656⟩,⟨false,133151147465⟩⟩,
        ⟨⟨true,13628528139⟩,⟨true,13578434192⟩⟩, ⟨⟨false,1421811940⟩,⟨false,1428261491⟩⟩,
        ⟨⟨true,152245548⟩,⟨true,151430045⟩⟩, ⟨⟨false,16337462⟩,⟨false,16439599⟩⟩,
        ⟨⟨true,1793488⟩,⟨true,1780559⟩⟩, ⟨⟨false,195558⟩,⟨false,197426⟩⟩,
        ⟨⟨true,22031⟩,⟨true,21511⟩⟩, ⟨⟨false,2265⟩,⟨false,2636⟩⟩, ⟨⟨true,481⟩,⟨true,131⟩⟩,
        ⟨⟨true,96⟩,⟨false,246⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14651333072835⟩,⟨false,14665904784031⟩⟩, [
        ⟨⟨false,14585005470118⟩,⟨false,14599605262538⟩⟩,
        ⟨⟨true,1342910926179⟩,⟨true,1340267335393⟩⟩,
        ⟨⟨false,132084420931⟩,⟨false,132460251907⟩⟩,
        ⟨⟨true,13553001877⟩,⟨true,13503074604⟩⟩, ⟨⟨false,1413658326⟩,⟨false,1420082414⟩⟩,
        ⟨⟨true,151353051⟩,⟨true,150541061⟩⟩, ⟨⟨false,16239752⟩,⟨false,16341455⟩⟩,
        ⟨⟨true,1782644⟩,⟨true,1769726⟩⟩, ⟨⟨false,194334⟩,⟨false,196241⟩⟩,
        ⟨⟨true,21928⟩,⟨true,21361⟩⟩, ⟨⟨false,2236⟩,⟨false,2652⟩⟩, ⟨⟨true,512⟩,⟨true,113⟩⟩], [
        ⟨⟨false,14651333072835⟩,⟨false,14665904784031⟩⟩,
        ⟨⟨true,1349695536340⟩,⟨true,1347048554312⟩⟩,
        ⟨⟨false,132794401741⟩,⟨false,133171219298⟩⟩,
        ⟨⟨true,13628783328⟩,⟨true,13578684737⟩⟩, ⟨⟨false,1421815266⟩,⟨false,1428264938⟩⟩,
        ⟨⟨true,152245623⟩,⟨true,151430071⟩⟩, ⟨⟨false,16337446⟩,⟨false,16439631⟩⟩,
        ⟨⟨true,1793520⟩,⟨true,1780543⟩⟩, ⟨⟨false,195542⟩,⟨false,197458⟩⟩,
        ⟨⟨true,22063⟩,⟨true,21495⟩⟩, ⟨⟨false,2249⟩,⟨false,2668⟩⟩, ⟨⟨true,513⟩,⟨true,115⟩⟩,
        ⟨⟨true,112⟩,⟨false,278⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14757914979737⟩,⟨false,14772503829049⟩⟩, [
        ⟨⟨false,14691584722211⟩,⟨false,14706201682093⟩⟩,
        ⟨⟨true,1342323555986⟩,⟨true,1339673463686⟩⟩,
        ⟨⟨false,132089660978⟩,⟨false,132465572155⟩⟩,
        ⟨⟨true,13552949325⟩,⟨true,13503020878⟩⟩, ⟨⟨false,1413658874⟩,⟨false,1420083023⟩⟩,
        ⟨⟨true,151353064⟩,⟨true,150541026⟩⟩, ⟨⟨false,16239736⟩,⟨false,16341487⟩⟩,
        ⟨⟨true,1782661⟩,⟨true,1769695⟩⟩, ⟨⟨false,194318⟩,⟨false,196273⟩⟩,
        ⟨⟨true,21945⟩,⟨true,21330⟩⟩, ⟨⟨false,2220⟩,⟨false,2684⟩⟩, ⟨⟨true,529⟩,⟨true,82⟩⟩], [
        ⟨⟨false,14757914979737⟩,⟨false,14772503829049⟩⟩,
        ⟨⟨true,1349108139455⟩,⟨true,1346454656162⟩⟩,
        ⟨⟨false,132799642074⟩,⟨false,133176539835⟩⟩,
        ⟨⟨true,13628730771⟩,⟨true,13578631008⟩⟩, ⟨⟨false,1421815814⟩,⟨false,1428265547⟩⟩,
        ⟨⟨true,152245636⟩,⟨true,151430036⟩⟩, ⟨⟨false,16337430⟩,⟨false,16439663⟩⟩,
        ⟨⟨true,1793537⟩,⟨true,1780512⟩⟩, ⟨⟨false,195526⟩,⟨false,197490⟩⟩,
        ⟨⟨true,22080⟩,⟨true,21464⟩⟩, ⟨⟨false,2233⟩,⟨false,2700⟩⟩, ⟨⟨true,530⟩,⟨true,84⟩⟩,
        ⟨⟨true,128⟩,⟨false,310⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14820172594026⟩,⟨false,14834781335498⟩⟩, [
        ⟨⟨false,14753828313435⟩,⟨false,14768465240732⟩⟩,
        ⟨⟨true,1341034436704⟩,⟨true,1338380105286⟩⟩,
        ⟨⟨false,132117545967⟩,⟨false,132493621598⟩⟩,
        ⟨⟨true,13552321844⟩,⟨true,13502387914⟩⟩, ⟨⟨false,1413673478⟩,⟨false,1420097829⟩⟩,
        ⟨⟨true,151352739⟩,⟨true,150540647⟩⟩, ⟨⟨false,16239723⟩,⟨false,16341522⟩⟩,
        ⟨⟨true,1782677⟩,⟨true,1769663⟩⟩, ⟨⟨false,194302⟩,⟨false,196305⟩⟩,
        ⟨⟨true,21961⟩,⟨true,21298⟩⟩, ⟨⟨false,2204⟩,⟨false,2716⟩⟩, ⟨⟨true,545⟩,⟨true,50⟩⟩], [
        ⟨⟨false,14820172594026⟩,⟨false,14834781335498⟩⟩,
        ⟨⟨true,1347818704576⟩,⟨true,1345160983048⟩⟩,
        ⟨⟨false,132827534414⟩,⟨false,133204596631⟩⟩,
        ⟨⟨true,13628103115⟩,⟨true,13577997865⟩⟩, ⟨⟨false,1421830420⟩,⟨false,1428280357⟩⟩,
        ⟨⟨true,152245311⟩,⟨true,151429657⟩⟩, ⟨⟨false,16337417⟩,⟨false,16439698⟩⟩,
        ⟨⟨true,1793553⟩,⟨true,1780480⟩⟩, ⟨⟨false,195510⟩,⟨false,197522⟩⟩,
        ⟨⟨true,22096⟩,⟨true,21432⟩⟩, ⟨⟨false,2217⟩,⟨false,2732⟩⟩, ⟨⟨true,546⟩,⟨true,52⟩⟩,
        ⟨⟨true,144⟩,⟨false,342⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14856212167525⟩,⟨false,14870838310767⟩⟩, [
        ⟨⟨false,14789844117518⟩,⟨false,14804498522339⟩⟩,
        ⟨⟨true,1339738078411⟩,⟨true,1337080864930⟩⟩,
        ⟨⟨false,132164897848⟩,⟨false,132541162836⟩⟩,
        ⟨⟨true,13550567034⟩,⟨true,13500623149⟩⟩, ⟨⟨false,1413739399⟩,⟨false,1420164274⟩⟩,
        ⟨⟨true,151350252⟩,⟨true,150538089⟩⟩, ⟨⟨false,16239797⟩,⟨false,16341645⟩⟩,
        ⟨⟨true,1782693⟩,⟨true,1769631⟩⟩, ⟨⟨false,194286⟩,⟨false,196337⟩⟩,
        ⟨⟨true,21977⟩,⟨true,21266⟩⟩, ⟨⟨false,2188⟩,⟨false,2748⟩⟩, ⟨⟨true,561⟩,⟨true,18⟩⟩], [
        ⟨⟨false,14856212167525⟩,⟨false,14870838310767⟩⟩,
        ⟨⟨true,1346521465485⟩,⟨true,1343860863077⟩⟩,
        ⟨⟨false,132874919396⟩,⟨false,133252170976⟩⟩,
        ⟨⟨true,13626347043⟩,⟨true,13576231840⟩⟩, ⟨⟨false,1421896387⟩,⟨false,1428346851⟩⟩,
        ⟨⟨true,152242820⟩,⟨true,151427098⟩⟩, ⟨⟨false,16337491⟩,⟨false,16439821⟩⟩,
        ⟨⟨true,1793569⟩,⟨true,1780448⟩⟩, ⟨⟨false,195494⟩,⟨false,197554⟩⟩,
        ⟨⟨true,22112⟩,⟨true,21400⟩⟩, ⟨⟨false,2201⟩,⟨false,2764⟩⟩, ⟨⟨true,562⟩,⟨true,20⟩⟩,
        ⟨⟨true,160⟩,⟨false,374⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14876887142350⟩,⟨false,14891526741161⟩⟩, [
        ⟨⟨false,14810491568451⟩,⟨false,14825159487203⟩⟩,
        ⟨⟨true,1338677620248⟩,⟨true,1336018402429⟩⟩,
        ⟨⟨false,132219760445⟩,⟨false,132596203865⟩⟩,
        ⟨⟨true,13547707878⟩,⟨true,13497750954⟩⟩, ⟨⟨false,1413889464⟩,⟨false,1420315252⟩⟩,
        ⟨⟨true,151342343⟩,⟨true,150530074⟩⟩, ⟨⟨false,16240195⟩,⟨false,16342093⟩⟩,
        ⟨⟨true,1782695⟩,⟨true,1769585⟩⟩, ⟨⟨false,194270⟩,⟨false,196369⟩⟩,
        ⟨⟨true,21993⟩,⟨true,21234⟩⟩, ⟨⟨false,2172⟩,⟨false,2780⟩⟩, ⟨⟨true,577⟩,⟨false,14⟩⟩], [
        ⟨⟨false,14876887142350⟩,⟨false,14891526741161⟩⟩,
        ⟨⟨true,1345459572970⟩,⟨true,1342796967267⟩⟩,
        ⟨⟨false,132929857292⟩,⟨false,133307287339⟩⟩,
        ⟨⟨true,13623483905⟩,⟨true,13573355659⟩⟩, ⟨⟨false,1422046664⟩,⟨false,1428498038⟩⟩,
        ⟨⟨true,152234898⟩,⟨true,151419074⟩⟩, ⟨⟨false,16337890⟩,⟨false,16440270⟩⟩,
        ⟨⟨true,1793571⟩,⟨true,1780402⟩⟩, ⟨⟨false,195478⟩,⟨false,197586⟩⟩,
        ⟨⟨true,22128⟩,⟨true,21368⟩⟩, ⟨⟨false,2185⟩,⟨false,2796⟩⟩, ⟨⟨true,578⟩,⟨false,12⟩⟩,
        ⟨⟨true,176⟩,⟨false,406⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14888641218847⟩,⟨false,14903290496014⟩⟩, [
        ⟨⟨false,14822219272224⟩,⟨false,14836896907386⟩⟩,
        ⟨⟨true,1337894122805⟩,⟨true,1335233478859⟩⟩,
        ⟨⟨false,132272331244⟩,⟨false,132648927638⟩⟩,
        ⟨⟨true,13544165014⟩,⟨true,13494193902⟩⟩, ⟨⟨false,1414129260⟩,⟨false,1420556289⟩⟩,
        ⟨⟨true,151326064⟩,⟨true,150513648⟩⟩, ⟨⟨false,16241283⟩,⟨false,16343237⟩⟩,
        ⟨⟨true,1782643⟩,⟨true,1769485⟩⟩, ⟨⟨false,194254⟩,⟨false,196401⟩⟩,
        ⟨⟨true,22009⟩,⟨true,21202⟩⟩, ⟨⟨false,2156⟩,⟨false,2812⟩⟩, ⟨⟨true,593⟩,⟨false,46⟩⟩], [
        ⟨⟨false,14888641218847⟩,⟨false,14903290496014⟩⟩,
        ⟨⟨true,1344674298159⟩,⟨true,1342010267025⟩⟩,
        ⟨⟨false,132982548394⟩,⟨false,133360131504⟩⟩,
        ⟨⟨true,13619932864⟩,⟨true,13569790416⟩⟩, ⟨⟨false,1422287017⟩,⟨false,1428739636⟩⟩,
        ⟨⟨true,152218581⟩,⟨true,151402609⟩⟩, ⟨⟨false,16338985⟩,⟨false,16441417⟩⟩,
        ⟨⟨true,1793519⟩,⟨true,1780302⟩⟩, ⟨⟨false,195462⟩,⟨false,197618⟩⟩,
        ⟨⟨true,22144⟩,⟨true,21336⟩⟩, ⟨⟨false,2169⟩,⟨false,2828⟩⟩, ⟨⟨true,594⟩,⟨false,44⟩⟩,
        ⟨⟨true,192⟩,⟨false,438⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14895263539593⟩,⟨false,14909919443211⟩⟩, [
        ⟨⟨false,14828819077547⟩,⟨false,14843503360394⟩⟩,
        ⟨⟨true,1337350725984⟩,⟨true,1334689072172⟩⟩,
        ⟨⟨false,132317201628⟩,⟨false,132693921703⟩⟩,
        ⟨⟨true,13540449143⟩,⟨true,13490464251⟩⟩, ⟨⟨false,1414437875⟩,⟨false,1420866361⟩⟩,
        ⟨⟨true,151300377⟩,⟨true,150487775⟩⟩, ⟨⟨false,16243407⟩,⟨false,16345421⟩⟩,
        ⟨⟨true,1782488⟩,⟨true,1769280⟩⟩, ⟨⟨false,194245⟩,⟨false,196440⟩⟩,
        ⟨⟨true,22025⟩,⟨true,21170⟩⟩, ⟨⟨false,2140⟩,⟨false,2844⟩⟩, ⟨⟨true,609⟩,⟨false,78⟩⟩], [
        ⟨⟨false,14895263539593⟩,⟨false,14909919443211⟩⟩,
        ⟨⟨true,1344129036688⟩,⟨true,1341463995779⟩⟩,
        ⟨⟨false,133027573645⟩,⟨false,133405280583⟩⟩,
        ⟨⟨true,13616204092⟩,⟨true,13566047843⟩⟩, ⟨⟨false,1422596710⟩,⟨false,1429050786⟩⟩,
        ⟨⟨true,152192806⟩,⟨true,151376646⟩⟩, ⟨⟨false,16341116⟩,⟨false,16443611⟩⟩,
        ⟨⟨true,1793363⟩,⟨true,1780096⟩⟩, ⟨⟨false,195453⟩,⟨false,197657⟩⟩,
        ⟨⟨true,22160⟩,⟨true,21304⟩⟩, ⟨⟨false,2153⟩,⟨false,2860⟩⟩, ⟨⟨true,610⟩,⟨false,76⟩⟩,
        ⟨⟨true,208⟩,⟨false,470⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14898961055780⟩,⟨false,14913621331623⟩⟩, [
        ⟨⟨false,14832498835381⟩,⟨false,14847187500098⟩⟩,
        ⟨⟨true,1336990317919⟩,⟨true,1334327961885⟩⟩,
        ⟨⟨false,132352574511⟩,⟨false,132729390924⟩⟩,
        ⟨⟨true,13536970266⟩,⟨true,13486972966⟩⟩, ⟨⟨false,1414780722⟩,⟨false,1421210745⟩⟩,
        ⟨⟨true,151266538⟩,⟨true,150453715⟩⟩, ⟨⟨false,16246734⟩,⟨false,16348816⟩⟩,
        ⟨⟨true,1782179⟩,⟨true,1768922⟩⟩, ⟨⟨false,194253⟩,⟨false,196497⟩⟩,
        ⟨⟨true,22041⟩,⟨true,21138⟩⟩, ⟨⟨false,2124⟩,⟨false,2876⟩⟩, ⟨⟨true,625⟩,⟨false,110⟩⟩], [
        ⟨⟨false,14898961055780⟩,⟨false,14913621331623⟩⟩,
        ⟨⟨true,1343766882051⟩,⟨true,1341101138491⟩⟩,
        ⟨⟨false,133063118667⟩,⟨false,133440922120⟩⟩,
        ⟨⟨true,13612708215⟩,⟨true,13562539525⟩⟩, ⟨⟨false,1422941241⟩,⟨false,1429396856⟩⟩,
        ⟨⟨true,152158801⟩,⟨true,151342417⟩⟩, ⟨⟨false,16344460⟩,⟨false,16447023⟩⟩,
        ⟨⟨true,1793053⟩,⟨true,1779736⟩⟩, ⟨⟨false,195462⟩,⟨false,197714⟩⟩,
        ⟨⟨true,22176⟩,⟨true,21272⟩⟩, ⟨⟨false,2137⟩,⟨false,2892⟩⟩, ⟨⟨true,626⟩,⟨false,108⟩⟩,
        ⟨⟨true,224⟩,⟨false,502⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14901006973331⟩,⟨false,14915670049969⟩⟩, [
        ⟨⟨false,14834531546834⟩,⟨false,14849223014968⟩⟩,
        ⟨⟨true,1336759338866⟩,⟨true,1334096504755⟩⟩,
        ⟨⟨false,132378861766⟩,⟨false,132755751093⟩⟩,
        ⟨⟨true,13533973934⟩,⟨true,13483966090⟩⟩, ⟨⟨false,1415122777⟩,⟨false,1421554295⟩⟩,
        ⟨⟨true,151227447⟩,⟨true,150414382⟩⟩, ⟨⟨false,16251188⟩,⟨false,16353346⟩⟩,
        ⟨⟨true,1781689⟩,⟨true,1768381⟩⟩, ⟨⟨false,194288⟩,⟨false,196580⟩⟩,
        ⟨⟨true,22057⟩,⟨true,21106⟩⟩, ⟨⟨false,2108⟩,⟨false,2908⟩⟩, ⟨⟨true,641⟩,⟨false,142⟩⟩], [
        ⟨⟨false,14901006973331⟩,⟨false,14915670049969⟩⟩,
        ⟨⟨true,1343534397671⟩,⟨true,1340868175264⟩⟩,
        ⟨⟨false,133089577776⟩,⟨false,133467454360⟩⟩,
        ⟨⟨true,13609692232⟩,⟨true,13559512958⟩⟩, ⟨⟨false,1423285544⟩,⟨false,1429742662⟩⟩,
        ⟨⟨true,152119451⟩,⟨true,151302825⟩⟩, ⟨⟨false,16348946⟩,⟨false,16451582⟩⟩,
        ⟨⟨true,1792560⟩,⟨true,1779192⟩⟩, ⟨⟨false,195497⟩,⟨false,197798⟩⟩,
        ⟨⟨true,22192⟩,⟨true,21240⟩⟩, ⟨⟨false,2121⟩,⟨false,2924⟩⟩, ⟨⟨true,642⟩,⟨false,140⟩⟩,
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
        (hz : (⟨⟨true,765731312201⟩,⟨true,755914244096⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,765731312201⟩,⟨true,755914244096⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z17B0
