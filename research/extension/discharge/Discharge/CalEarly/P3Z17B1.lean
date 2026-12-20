import Discharge.CalEarly.P3Z17D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z17B1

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

private def midA : Iv := ⟨⟨false,22405862957465⟩,⟨false,22407902276659⟩⟩
private def halfA : Iv := ⟨⟨false,4006459609963⟩,⟨false,4006522982435⟩⟩
private def midB : Iv := ⟨⟨false,30592188897923⟩,⟨false,30593240243755⟩⟩
private def halfB : Iv := ⟨⟨false,4178814984661⟩,⟨false,4179866330493⟩⟩
private def midDiff : Iv := ⟨⟨true,8186325940460⟩,⟨true,8185337967094⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133511900801⟩,⟨true,4133459670879⟩⟩,
    ⟨⟨false,131922287763⟩,⟨false,131923216386⟩⟩, ⟨⟨false,1167316492⟩,⟨false,1167407409⟩⟩,
    ⟨⟨true,13629059⟩,⟨true,13628926⟩⟩, ⟨⟨true,1035999⟩,⟨true,1035907⟩⟩,
    ⟨⟨false,10993⟩,⟨false,10998⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133456656901⟩,⟨false,4133514950723⟩⟩,
    ⟨⟨false,133006737152⟩,⟨false,133042764312⟩⟩, ⟨⟨false,1477957034⟩,⟨false,1478629950⟩⟩,
    ⟨⟨true,12846822⟩,⟨true,12833956⟩⟩, ⟨⟨true,1349061⟩,⟨true,1347769⟩⟩,
    ⟨⟨false,6109⟩,⟨false,6133⟩⟩, ⟨⟨false,2111⟩,⟨false,2118⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1768565612901⟩,⟨false,1769144468220⟩⟩, [
        ⟨⟨false,1757475507951⟩,⟨false,1758059580818⟩⟩,
        ⟨⟨true,197059628485⟩,⟨true,196903939429⟩⟩,
        ⟨⟨false,22091060966⟩,⟨false,22118878747⟩⟩, ⟨⟨true,2486137053⟩,⟨true,2481823430⟩⟩,
        ⟨⟨false,279197472⟩,⟨false,279819362⟩⟩, ⟨⟨true,31536589⟩,⟨true,31450789⟩⟩,
        ⟨⟨false,3547494⟩,⟨false,3559016⟩⟩, ⟨⟨true,402188⟩,⟨true,400646⟩⟩,
        ⟨⟨false,45294⟩,⟨false,45520⟩⟩, ⟨⟨true,5178⟩,⟨true,5109⟩⟩,
        ⟨⟨false,557⟩,⟨false,608⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1768565612901⟩,⟨false,1769144468220⟩⟩,
        ⟨⟨true,198305568720⟩,⟨true,198149868820⟩⟩,
        ⟨⟨false,22231225304⟩,⟨false,22259112897⟩⟩, ⟨⟨true,2501942047⟩,⟨true,2497612674⟩⟩,
        ⟨⟨false,280978445⟩,⟨false,281603021⟩⟩, ⟨⟨true,31738146⟩,⟨true,31651934⟩⟩,
        ⟨⟨false,3570245⟩,⟨false,3581821⟩⟩, ⟨⟨true,404771⟩,⟨true,403225⟩⟩,
        ⟨⟨false,45584⟩,⟨false,45814⟩⟩, ⟨⟨true,5210⟩,⟨true,5140⟩⟩,
        ⟨⟨false,559⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3061871334538⟩,⟨false,3062824424669⟩⟩, [
        ⟨⟨false,3044628006922⟩,⟨false,3045590133548⟩⟩,
        ⟨⟨true,322692472436⟩,⟨true,322433875950⟩⟩,
        ⟨⟨false,34355840886⟩,⟨false,34400328862⟩⟩, ⟨⟨true,3688924126⟩,⟨true,3682315063⟩⟩,
        ⟨⟨false,396913495⟩,⟨false,397827181⟩⟩, ⟨⟨true,43135171⟩,⟨true,43013973⟩⟩,
        ⟨⟨false,4685297⟩,⟨false,4701008⟩⟩, ⟨⟨true,514837⟩,⟨true,512780⟩⟩,
        ⟨⟨false,56346⟩,⟨false,56668⟩⟩, ⟨⟨true,6303⟩,⟨true,6180⟩⟩,
        ⟨⟨false,640⟩,⟨false,742⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3061871334538⟩,⟨false,3062824424669⟩⟩,
        ⟨⟨true,324540661916⟩,⟨true,324282094900⟩⟩,
        ⟨⟨false,34555064106⟩,⟨false,34599651416⟩⟩, ⟨⟨true,3710536763⟩,⟨true,3703905683⟩⟩,
        ⟨⟨false,399265330⟩,⟨false,400182655⟩⟩, ⟨⟨true,43393125⟩,⟨true,43271386⟩⟩,
        ⟨⟨false,4713607⟩,⟨false,4729384⟩⟩, ⟨⟨true,517971⟩,⟨true,515908⟩⟩,
        ⟨⟨false,56690⟩,⟨false,57016⟩⟩, ⟨⟨true,6340⟩,⟨true,6215⟩⟩,
        ⟨⟨false,643⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3999821171258⟩,⟨false,4001010128109⟩⟩, [
        ⟨⟨false,3979345013879⟩,⟨false,3980545625855⟩⟩,
        ⟨⟨true,400288716769⟩,⟨true,399962411943⟩⟩,
        ⟨⟨false,40802758306⟩,⟨false,40856978863⟩⟩, ⟨⟨true,4227535678⟩,⟨true,4219763414⟩⟩,
        ⟨⟨false,441829112⟩,⟨false,442870266⟩⟩, ⟨⟨true,46911291⟩,⟨true,46776775⟩⟩,
        ⟨⟨false,5001260⟩,⟨false,5018345⟩⟩, ⟨⟨true,541580⟩,⟨true,539361⟩⟩,
        ⟨⟨false,58567⟩,⟨false,58949⟩⟩, ⟨⟨true,6518⟩,⟨true,6344⟩⟩,
        ⟨⟨false,632⟩,⟨false,782⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3999821171258⟩,⟨false,4001010128109⟩⟩,
        ⟨⟨true,402406372162⟩,⟨true,402080138157⟩⟩,
        ⟨⟨false,41024504944⟩,⟨false,41078836569⟩⟩, ⟨⟨true,4251037525⟩,⟨true,4243240956⟩⟩,
        ⟨⟨false,444339399⟩,⟨false,445384504⟩⟩, ⟨⟨true,47182617⟩,⟨true,47047526⟩⟩,
        ⟨⟨false,5030698⟩,⟨false,5047849⟩⟩, ⟨⟨true,544809⟩,⟨true,542585⟩⟩,
        ⟨⟨false,58918⟩,⟨false,59302⟩⟩, ⟨⟨true,6555⟩,⟨true,6379⟩⟩,
        ⟨⟨false,635⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4674436826835⟩,⟨false,4675769898241⟩⟩, [
        ⟨⟨false,4652381138857⟩,⟨false,4653727546058⟩⟩,
        ⟨⟨true,446296379252⟩,⟨true,445925599353⟩⟩,
        ⟨⟨false,43953638310⟩,⟨false,44013355808⟩⟩, ⟨⟨true,4444894792⟩,⟨true,4436570147⟩⟩,
        ⟨⟨false,456801647⟩,⟨false,457893397⟩⟩, ⟨⟨true,47953368⟩,⟨true,47814424⟩⟩,
        ⟨⟨false,5073406⟩,⟨false,5090894⟩⟩, ⟨⟨true,546671⟩,⟨true,544374⟩⟩,
        ⟨⟨false,58894⟩,⟨false,59328⟩⟩, ⟨⟨true,6567⟩,⟨true,6345⟩⟩,
        ⟨⟨false,616⟩,⟨false,814⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4674436826835⟩,⟨false,4675769898241⟩⟩,
        ⟨⟨true,448522692195⟩,⟨true,448152010983⟩⟩,
        ⟨⟨false,44182890745⟩,⟨false,44242723636⟩⟩, ⟨⟨true,4468917575⟩,⟨true,4460567879⟩⟩,
        ⟨⟨false,459348109⟩,⟨false,460443895⟩⟩, ⟨⟨true,48227225⟩,⟨true,48087700⟩⟩,
        ⟨⟨false,5103021⟩,⟨false,5120574⟩⟩, ⟨⟨true,549909⟩,⟨true,547610⟩⟩,
        ⟨⟨false,59246⟩,⟨false,59681⟩⟩, ⟨⟨true,6604⟩,⟨true,6380⟩⟩,
        ⟨⟨false,619⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5155643463462⟩,⟨false,5157061143294⟩⟩, [
        ⟨⟨false,5132892179720⟩,⟨false,5134324191592⟩⟩,
        ⟨⟨true,472067848431⟩,⟨true,471667832419⟩⟩,
        ⟨⟨false,45341324566⟩,⟨false,45404002299⟩⟩, ⟨⟨true,4520393208⟩,⟨true,4511829899⟩⟩,
        ⟨⟨false,460907165⟩,⟨false,462016391⟩⟩, ⟨⟨true,48179813⟩,⟨true,48039630⟩⟩,
        ⟨⟨false,5085810⟩,⟨false,5103413⟩⟩, ⟨⟨true,547388⟩,⟨true,545037⟩⟩,
        ⟨⟨false,58908⟩,⟨false,59390⟩⟩, ⟨⟨true,6599⟩,⟨true,6329⟩⟩,
        ⟨⟨false,600⟩,⟨false,846⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5155643463462⟩,⟨false,5157061143294⟩⟩,
        ⟨⟨true,474331871894⟩,⟨true,473931969031⟩⟩,
        ⟨⟨false,45572634962⟩,⟨false,45635429536⟩⟩, ⟨⟨true,4544529094⟩,⟨true,4535940528⟩⟩,
        ⟨⟨false,463459852⟩,⟨false,464573135⟩⟩, ⟨⟨true,48454015⟩,⟨true,48313250⟩⟩,
        ⟨⟨false,5115445⟩,⟨false,5133112⟩⟩, ⟨⟨true,550626⟩,⟨true,548275⟩⟩,
        ⟨⟨false,59260⟩,⟨false,59744⟩⟩, ⟨⟨true,6636⟩,⟨true,6364⟩⟩,
        ⟨⟨false,603⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5496055721199⟩,⟨false,5497520402826⟩⟩, [
        ⟨⟨false,5473044789277⟩,⟨false,5474524331475⟩⟩,
        ⟨⟨true,485279847674⟩,⟨true,484860535894⟩⟩,
        ⟨⟨false,45859146848⟩,⟨false,45923302082⟩⟩, ⟨⟨true,4541039014⟩,⟨true,4532387039⟩⟩,
        ⟨⟨false,461732011⟩,⟨false,462846087⟩⟩, ⟨⟨true,48213506⟩,⟨true,48073041⟩⟩,
        ⟨⟨false,5087155⟩,⟨false,5104815⟩⟩, ⟨⟨true,547468⟩,⟨true,545068⟩⟩,
        ⟨⟨false,58892⟩,⟨false,59422⟩⟩, ⟨⟨true,6631⟩,⟨true,6313⟩⟩,
        ⟨⟨false,584⟩,⟨false,878⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5496055721199⟩,⟨false,5497520402826⟩⟩,
        ⟨⟨true,487554173256⟩,⟨true,487134980220⟩⟩,
        ⟨⟨false,46090870838⟩,⟨false,46155143335⟩⟩, ⟨⟨true,4565191701⟩,⟨true,4556514431⟩⟩,
        ⟨⟨false,464285386⟩,⟨false,465403520⟩⟩, ⟨⟨true,48487735⟩,⟨true,48346690⟩⟩,
        ⟨⟨false,5116791⟩,⟨false,5134516⟩⟩, ⟨⟨true,550706⟩,⟨true,548306⟩⟩,
        ⟨⟨false,59244⟩,⟨false,59776⟩⟩, ⟨⟨true,6668⟩,⟨true,6348⟩⟩,
        ⟨⟨false,587⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5734879276765⟩,⟨false,5736367928469⟩⟩, [
        ⟨⟨false,5711797528412⟩,⟨false,5713301270645⟩⟩,
        ⟨⟨true,491005764132⟩,⟨true,490573622736⟩⟩,
        ⟨⟨false,46000207870⟩,⟨false,46065000096⟩⟩, ⟨⟨true,4544645157⟩,⟨true,4535968400⟩⟩,
        ⟨⟨false,461825142⟩,⟨false,462940127⟩⟩, ⟨⟨true,48216030⟩,⟨true,48075493⟩⟩,
        ⟨⟨false,5087198⟩,⟨false,5104906⟩⟩, ⟨⟨true,547500⟩,⟨true,545052⟩⟩,
        ⟨⟨false,58876⟩,⟨false,59454⟩⟩, ⟨⟨true,6663⟩,⟨true,6297⟩⟩,
        ⟨⟨false,568⟩,⟨false,910⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5734879276765⟩,⟨false,5736367928469⟩⟩,
        ⟨⟨true,493281886266⟩,⟨true,492849864872⟩⟩,
        ⟨⟨false,46231978614⟩,⟨false,46296888198⟩⟩, ⟨⟨true,4568799089⟩,⟨true,4560097037⟩⟩,
        ⟨⟨false,464378552⟩,⟨false,465497598⟩⟩, ⟨⟨true,48490259⟩,⟨true,48349143⟩⟩,
        ⟨⟨false,5116834⟩,⟨false,5134607⟩⟩, ⟨⟨true,550738⟩,⟨true,548290⟩⟩,
        ⟨⟨false,59228⟩,⟨false,59808⟩⟩, ⟨⟨true,6700⟩,⟨true,6332⟩⟩,
        ⟨⟨false,571⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5901047324255⟩,⟨false,5902546396052⟩⟩, [
        ⟨⟨false,5877957237310⟩,⟨false,5879471453835⟩⟩,
        ⟨⟨true,492510781719⟩,⟨true,492070020446⟩⟩,
        ⟨⟨false,46016740121⟩,⟨false,46081712534⟩⟩, ⟨⟨true,4544850667⟩,⟨true,4536170588⟩⟩,
        ⟨⟨false,461827746⟩,⟨false,462942824⟩⟩, ⟨⟨true,48216093⟩,⟨true,48075508⟩⟩,
        ⟨⟨false,5087182⟩,⟨false,5104938⟩⟩, ⟨⟨true,547532⟩,⟨true,545036⟩⟩,
        ⟨⟨false,58860⟩,⟨false,59486⟩⟩, ⟨⟨true,6695⟩,⟨true,6281⟩⟩,
        ⟨⟨false,552⟩,⟨false,942⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5901047324255⟩,⟨false,5902546396052⟩⟩,
        ⟨⟨true,494787005785⟩,⟨true,494346364506⟩⟩,
        ⟨⟨false,46248512184⟩,⟨false,46313601967⟩⟩, ⟨⟨true,4569004618⟩,⟨true,4560299243⟩⟩,
        ⟨⟨false,464381156⟩,⟨false,465500295⟩⟩, ⟨⟨true,48490322⟩,⟨true,48349158⟩⟩,
        ⟨⟨false,5116818⟩,⟨false,5134639⟩⟩, ⟨⟨true,550770⟩,⟨true,548274⟩⟩,
        ⟨⟨false,59212⟩,⟨false,59840⟩⟩, ⟨⟨true,6732⟩,⟨true,6316⟩⟩,
        ⟨⟨false,555⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6015706330329⟩,⟨false,6017212550232⟩⟩, [
        ⟨⟨false,5992613126327⟩,⟨false,5994134518339⟩⟩,
        ⟨⟨true,491830525654⟩,⟨true,491383886765⟩⟩,
        ⟨⟨false,46022907106⟩,⟨false,46087958701⟩⟩, ⟨⟨true,4544787614⟩,⟨true,4536106333⟩⟩,
        ⟨⟨false,461828417⟩,⟨false,462943559⟩⟩, ⟨⟨true,48216106⟩,⟨true,48075473⟩⟩,
        ⟨⟨false,5087166⟩,⟨false,5104970⟩⟩, ⟨⟨true,547549⟩,⟨true,545005⟩⟩,
        ⟨⟨false,58844⟩,⟨false,59518⟩⟩, ⟨⟨true,6712⟩,⟨true,6250⟩⟩,
        ⟨⟨false,536⟩,⟨false,974⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6015706330329⟩,⟨false,6017212550232⟩⟩,
        ⟨⟨true,494106717758⟩,⟨true,493660199139⟩⟩,
        ⟨⟨false,46254679522⟩,⟨false,46319848484⟩⟩, ⟨⟨true,4568941561⟩,⟨true,4560234983⟩⟩,
        ⟨⟨false,464381827⟩,⟨false,465501030⟩⟩, ⟨⟨true,48490335⟩,⟨true,48349123⟩⟩,
        ⟨⟨false,5116802⟩,⟨false,5134671⟩⟩, ⟨⟨true,550787⟩,⟨true,548243⟩⟩,
        ⟨⟨false,59196⟩,⟨false,59872⟩⟩, ⟨⟨true,6749⟩,⟨true,6285⟩⟩,
        ⟨⟨false,539⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6094168087320⟩,⟨false,6095682492729⟩⟩, [
        ⟨⟨false,6071056783551⟩,⟨false,6072586438591⟩⟩,
        ⟨⟨true,490184014398⟩,⟨true,489733302420⟩⟩,
        ⟨⟨false,46058943159⟩,⟨false,46124157019⟩⟩, ⟨⟨true,4543968665⟩,⟨true,4535281709⟩⟩,
        ⟨⟨false,461847641⟩,⟨false,462962988⟩⟩, ⟨⟨true,48215664⟩,⟨true,48074980⟩⟩,
        ⟨⟨false,5087156⟩,⟨false,5105008⟩⟩, ⟨⟨true,547565⟩,⟨true,544973⟩⟩,
        ⟨⟨false,58828⟩,⟨false,59550⟩⟩, ⟨⟨true,6728⟩,⟨true,6218⟩⟩,
        ⟨⟨false,520⟩,⟨false,1006⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6094168087320⟩,⟨false,6095682492729⟩⟩,
        ⟨⟨true,492459795034⟩,⟨true,492009204359⟩⟩,
        ⟨⟨false,46290725238⟩,⟨false,46356056466⟩⟩, ⟨⟨true,4568122377⟩,⟨true,4559410127⟩⟩,
        ⟨⟨false,464401057⟩,⟨false,465520467⟩⟩, ⟨⟨true,48489893⟩,⟨true,48348630⟩⟩,
        ⟨⟨false,5116792⟩,⟨false,5134709⟩⟩, ⟨⟨true,550803⟩,⟨true,548211⟩⟩,
        ⟨⟨false,59180⟩,⟨false,59904⟩⟩, ⟨⟨true,6765⟩,⟨true,6253⟩⟩,
        ⟨⟨false,523⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6147416444463⟩,⟨false,6148938657036⟩⟩, [
        ⟨⟨false,6124269832875⟩,⟨false,6125807385569⟩⟩,
        ⟨⟨true,488262379446⟩,⟨true,487808807132⟩⟩,
        ⟨⟨false,46129345896⟩,⟨false,46194755200⟩⟩, ⟨⟨true,4541352911⟩,⟨true,4532655297⟩⟩,
        ⟨⟨false,461946112⟩,⟨false,463062047⟩⟩, ⟨⟨true,48211930⟩,⟨true,48071173⟩⟩,
        ⟨⟨false,5087277⟩,⟨false,5105177⟩⟩, ⟨⟨true,547581⟩,⟨true,544941⟩⟩,
        ⟨⟨false,58812⟩,⟨false,59582⟩⟩, ⟨⟨true,6744⟩,⟨true,6186⟩⟩,
        ⟨⟨false,504⟩,⟨false,1038⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6147416444463⟩,⟨false,6148938657036⟩⟩,
        ⟨⟨true,490536848244⟩,⟨true,490083398888⟩⟩,
        ⟨⟨false,46361177380⟩,⟨false,46426704042⟩⟩, ⟨⟨true,4565504738⟩,⟨true,4556781829⟩⟩,
        ⟨⟨false,464499602⟩,⟨false,465619597⟩⟩, ⟨⟨true,48486158⟩,⟨true,48344822⟩⟩,
        ⟨⟨false,5116913⟩,⟨false,5134878⟩⟩, ⟨⟨true,550819⟩,⟨true,548179⟩⟩,
        ⟨⟨false,59164⟩,⟨false,59936⟩⟩, ⟨⟨true,6781⟩,⟨true,6221⟩⟩,
        ⟨⟨false,507⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6183255183783⟩,⟨false,6184784177817⟩⟩, [
        ⟨⟨false,6160061013825⟩,⟨false,6161605431779⟩⟩,
        ⟨⟨true,486426311018⟩,⟨true,485970706944⟩⟩,
        ⟨⟨false,46224216639⟩,⟨false,46289820668⟩⟩, ⟨⟨true,4536415549⟩,⟨true,4527703402⟩⟩,
        ⟨⟨false,462204858⟩,⟨false,463321826⟩⟩, ⟨⟨true,48198301⟩,⟨true,48057429⟩⟩,
        ⟨⟨false,5087978⟩,⟨false,5105931⟩⟩, ⟨⟨true,547566⟩,⟨true,544878⟩⟩,
        ⟨⟨false,58796⟩,⟨false,59614⟩⟩, ⟨⟨true,6760⟩,⟨true,6154⟩⟩,
        ⟨⟨false,488⟩,⟨false,1070⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6183255183783⟩,⟨false,6184784177817⟩⟩,
        ⟨⟨true,488698304833⟩,⟨true,488242825636⟩⟩,
        ⟨⟨false,46456177840⟩,⟨false,46521899238⟩⟩, ⟨⟨true,4560560528⟩,⟨true,4551823085⟩⟩,
        ⟨⟨false,464758711⟩,⟨false,465879741⟩⟩, ⟨⟨true,48472507⟩,⟨true,48331060⟩⟩,
        ⟨⟨false,5117614⟩,⟨false,5135633⟩⟩, ⟨⟨true,550804⟩,⟨true,548116⟩⟩,
        ⟨⟨false,59148⟩,⟨false,59968⟩⟩, ⟨⟨true,6797⟩,⟨true,6189⟩⟩,
        ⟨⟨false,491⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6207177187943⟩,⟨false,6208711735141⟩⟩, [
        ⟨⟨false,6183929793422⟩,⟨false,6185479833251⟩⟩,
        ⟨⟨true,484837817056⟩,⟨true,484380757349⟩⟩,
        ⟨⟨false,46330388437⟩,⟨false,46396168931⟩⟩, ⟨⟨true,4529288403⟩,⟨true,4520559334⟩⟩,
        ⟨⟨false,462685334⟩,⟨false,463803808⟩⟩, ⟨⟨true,48165796⟩,⟨true,48024754⟩⟩,
        ⟨⟨false,5090166⟩,⟨false,5108177⟩⟩, ⟨⟨true,547439⟩,⟨true,544703⟩⟩,
        ⟨⟨false,58782⟩,⟨false,59648⟩⟩, ⟨⟨true,6776⟩,⟨true,6122⟩⟩,
        ⟨⟨false,472⟩,⟨false,1102⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6207177187943⟩,⟨false,6208711735141⟩⟩,
        ⟨⟨true,487106238085⟩,⟨true,486649305067⟩⟩,
        ⟨⟨false,46562590512⟩,⟨false,46628488414⟩⟩, ⟨⟨true,4553417074⟩,⟨true,4544662693⟩⟩,
        ⟨⟨false,465240293⟩,⟨false,466362834⟩⟩, ⟨⟨true,48439925⟩,⟨true,48298309⟩⟩,
        ⟨⟨false,5119807⟩,⟨false,5137884⟩⟩, ⟨⟨true,550677⟩,⟨true,547940⟩⟩,
        ⟨⟨false,59134⟩,⟨false,60002⟩⟩, ⟨⟨true,6813⟩,⟨true,6157⟩⟩,
        ⟨⟨false,475⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6223013014055⟩,⟨false,6224551921830⟩⟩, [
        ⟨⟨false,6199712426281⟩,⟨false,6201266878474⟩⟩,
        ⟨⟨true,483545755734⟩,⟨true,483087638536⟩⟩,
        ⟨⟨false,46436466760⟩,⟨false,46502398580⟩⟩, ⟨⟨true,4520554123⟩,⟨true,4511807405⟩⟩,
        ⟨⟨false,463406563⟩,⟨false,464526932⟩⟩, ⟨⟨true,48106092⟩,⟨true,47964816⟩⟩,
        ⟨⟨false,5095103⟩,⟨false,5113179⟩⟩, ⟨⟨true,547050⟩,⟨true,544263⟩⟩,
        ⟨⟨false,58793⟩,⟨false,59707⟩⟩, ⟨⟨true,6792⟩,⟨true,6090⟩⟩,
        ⟨⟨false,456⟩,⟨false,1134⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6223013014055⟩,⟨false,6224551921830⟩⟩,
        ⟨⟨true,485809796890⟩,⟨true,485351808051⟩⟩,
        ⟨⟨false,46669030505⟩,⟨false,46735079818⟩⟩, ⟨⟨true,4544652842⟩,⟨true,4535880793⟩⟩,
        ⟨⟨false,465964009⟩,⟨false,467088448⟩⟩, ⟨⟨true,48380013⟩,⟨true,48238159⟩⟩,
        ⟨⟨false,5124760⟩,⟨false,5142903⟩⟩, ⟨⟨true,550286⟩,⟨true,547499⟩⟩,
        ⟨⟨false,59145⟩,⟨false,60061⟩⟩, ⟨⟨true,6829⟩,⟨true,6125⟩⟩,
        ⟨⟨false,459⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6233409395639⟩,⟨false,6234951618807⟩⟩, [
        ⟨⟨false,6210059618401⟩,⟨false,6211617422396⟩⟩,
        ⟨⟨true,482539563817⟩,⟨true,482080664223⟩⟩,
        ⟨⟨false,46534511909⟩,⟨false,46600568858⟩⟩, ⟨⟨true,4510980717⟩,⟨true,4502216907⟩⟩,
        ⟨⟨false,464343269⟩,⟨false,465465784⟩⟩, ⟨⟨true,48014273⟩,⟨true,47872700⟩⟩,
        ⟨⟨false,5104103⟩,⟨false,5122254⟩⟩, ⟨⟨true,546184⟩,⟨true,543346⟩⟩,
        ⟨⟨false,58856⟩,⟨false,59818⟩⟩, ⟨⟨true,6808⟩,⟨true,6058⟩⟩,
        ⟨⟨false,440⟩,⟨false,1166⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6233409395639⟩,⟨false,6234951618807⟩⟩,
        ⟨⟨true,484798801872⟩,⟨true,484340031863⟩⟩,
        ⟨⟨false,46767545610⟩,⟨false,46833720179⟩⟩, ⟨⟨true,4535033359⟩,⟨true,4526244183⟩⟩,
        ⟨⟨false,466905240⟩,⟨false,468031835⟩⟩, ⟨⟨true,48287748⟩,⟨true,48145595⟩⟩,
        ⟨⟨false,5133804⟩,⟨false,5152022⟩⟩, ⟨⟨true,549417⟩,⟨true,546580⟩⟩,
        ⟨⟨false,59208⟩,⟨false,60174⟩⟩, ⟨⟨true,6845⟩,⟨true,6093⟩⟩,
        ⟨⟨false,443⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6240178356798⟩,⟨false,6241723035378⟩⟩, [
        ⟨⟨false,6216785638728⟩,⟨false,6218345922069⟩⟩,
        ⟨⟨true,481781663910⟩,⟨true,481322187917⟩⟩,
        ⟨⟨false,46620044842⟩,⟨false,46686202456⟩⟩, ⟨⟨true,4501313035⟩,⟨true,4492533531⟩⟩,
        ⟨⟨false,465437678⟩,⟨false,466562484⟩⟩, ⟨⟨true,47890207⟩,⟨true,47748284⟩⟩,
        ⟨⟨false,5118171⟩,⟨false,5136409⟩⟩, ⟨⟨true,544607⟩,⟨true,541715⟩⟩,
        ⟨⟨false,59015⟩,⟨false,60027⟩⟩, ⟨⟨true,6811⟩,⟨true,6013⟩⟩,
        ⟨⟨false,424⟩,⟨false,1198⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6240178356798⟩,⟨false,6241723035378⟩⟩,
        ⟨⟨true,484036048289⟩,⟨true,483576702574⟩⟩,
        ⟨⟨false,46853628000⟩,⟨false,46919903412⟩⟩, ⟨⟨true,4525303377⟩,⟨true,4516498461⟩⟩,
        ⟨⟨false,468006725⟩,⟨false,469135619⟩⟩, ⟨⟨true,48162878⟩,⟨true,48020371⟩⟩,
        ⟨⟨false,5147964⟩,⟨false,5166271⟩⟩, ⟨⟨true,547825⟩,⟨true,544938⟩⟩,
        ⟨⟨false,59369⟩,⟨false,60383⟩⟩, ⟨⟨true,6848⟩,⟨true,6048⟩⟩,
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
    ⟨true, ⟨⟨false,5670746768395⟩,⟨false,5677596449698⟩⟩, [
        ⟨⟨false,5634632268014⟩,⟨false,5641488964862⟩⟩,
        ⟨⟨true,637300632431⟩,⟨true,636024738184⟩⟩,
        ⟨⟨false,71889660524⟩,⟨false,72091365522⟩⟩, ⟨⟨true,8165910682⟩,⟨true,8136487879⟩⟩,
        ⟨⟨false,922101945⟩,⟨false,926193654⟩⟩, ⟨⟨true,105188283⟩,⟨true,104636869⟩⟩,
        ⟨⟨false,11889008⟩,⟨false,11961720⟩⟩, ⟨⟨true,1361997⟩,⟨true,1352536⟩⟩,
        ⟨⟨false,154043⟩,⟨false,155289⟩⟩, ⟨⟨true,17744⟩,⟨true,17550⟩⟩,
        ⟨⟨false,1979⟩,⟨false,2050⟩⟩, ⟨⟨true,259⟩,⟨true,203⟩⟩], [
        ⟨⟨false,5670746768395⟩,⟨false,5677596449698⟩⟩,
        ⟨⟨true,641390624387⟩,⟨true,640112218653⟩⟩,
        ⟨⟨false,72352895348⟩,⟨false,72555264456⟩⟩, ⟨⟨true,8218596353⟩,⟨true,8189054569⟩⟩,
        ⟨⟨false,928074713⟩,⟨false,932184965⟩⟩, ⟨⟨true,105870465⟩,⟨true,105316367⟩⟩,
        ⟨⟨false,11966405⟩,⟨false,12039491⟩⟩, ⟨⟨true,1370874⟩,⟨true,1361361⟩⟩,
        ⟨⟨false,155051⟩,⟨false,156305⟩⟩, ⟨⟨true,17858⟩,⟨true,17666⟩⟩,
        ⟨⟨false,1996⟩,⟨false,2065⟩⟩, ⟨⟨true,260⟩,⟨true,205⟩⟩, ⟨⟨false,0⟩,⟨false,53⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9232126659277⟩,⟨false,9242749338584⟩⟩, [
        ⟨⟨false,9178764619431⟩,⟨false,9189402203313⟩⟩,
        ⟨⟨true,986599477394⟩,⟨true,984651078704⟩⟩,
        ⟨⟨false,106244521547⟩,⟨false,106542588934⟩⟩,
        ⟨⟨true,11569881878⟩,⟨true,11527928787⟩⟩, ⟨⟨false,1257481993⟩,⟨false,1263115965⟩⟩,
        ⟨⟨true,138594251⟩,⟨true,137859532⟩⟩, ⟨⟨false,15185565⟩,⟨false,15279570⟩⟩,
        ⟨⟨true,1692085⟩,⟨true,1680165⟩⟩, ⟨⟨false,186643⟩,⟨false,188196⟩⟩,
        ⟨⟨true,21051⟩,⟨true,20778⟩⟩, ⟨⟨false,2278⟩,⟨false,2405⟩⟩, ⟨⟨true,318⟩,⟨true,209⟩⟩], [
        ⟨⟨false,9232126659277⟩,⟨false,9242749338584⟩⟩,
        ⟨⟨true,992392857823⟩,⟨true,990441214027⟩⟩,
        ⟨⟨false,106876133487⟩,⟨false,107175089382⟩⟩,
        ⟨⟨true,11639284588⟩,⟨true,11597175015⟩⟩, ⟨⟨false,1265109829⟩,⟨false,1270767600⟩⟩,
        ⟨⟨true,139441608⟩,⟨true,138703529⟩⟩, ⟨⟨false,15279336⟩,⟨false,15373802⟩⟩,
        ⟨⟨true,1702605⟩,⟨true,1690623⟩⟩, ⟨⟨false,187814⟩,⟨false,189376⟩⟩,
        ⟨⟨true,21181⟩,⟨true,20910⟩⟩, ⟨⟨false,2296⟩,⟨false,2420⟩⟩, ⟨⟨true,319⟩,⟨true,211⟩⟩,
        ⟨⟨true,16⟩,⟨false,85⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11448676455900⟩,⟨false,11461318452994⟩⟩, [
        ⟨⟨false,11387517243228⟩,⟨false,11400180096617⟩⟩,
        ⟨⟨true,1171974530130⟩,⟨true,1169678283830⟩⟩,
        ⟨⟨false,121782998249⟩,⟨false,122125527313⟩⟩,
        ⟨⟨true,12883055302⟩,⟨true,12836051006⟩⟩, ⟨⟨false,1367873366⟩,⟨false,1374046103⟩⟩,
        ⟨⟨true,147987371⟩,⟨true,147197356⟩⟩, ⟨⟨false,15977244⟩,⟨false,16076802⟩⟩,
        ⟨⟨true,1759917⟩,⟨true,1747420⟩⟩, ⟨⟨false,192349⟩,⟨false,193999⟩⟩,
        ⟨⟨true,21570⟩,⟨true,21241⟩⟩, ⟨⟨false,2293⟩,⟨false,2473⟩⟩, ⟨⟨true,350⟩,⟨true,193⟩⟩], [
        ⟨⟨false,11448676455900⟩,⟨false,11461318452994⟩⟩,
        ⟨⟨true,1178424482997⟩,⟨true,1176124836645⟩⟩,
        ⟨⟨false,122470005142⟩,⟨false,122813492152⟩⟩,
        ⟨⟨true,12957154552⟩,⟨true,12909983043⟩⟩, ⟨⟨false,1375898480⟩,⟨false,1382096351⟩⟩,
        ⟨⟨true,148868637⟩,⟨true,148075115⟩⟩, ⟨⟨false,16073889⟩,⟨false,16173926⟩⟩,
        ⟨⟨true,1770686⟩,⟨true,1758124⟩⟩, ⟨⟨false,193541⟩,⟨false,195199⟩⟩,
        ⟨⟨true,21701⟩,⟨true,21374⟩⟩, ⟨⟨false,2311⟩,⟨false,2488⟩⟩, ⟨⟨true,351⟩,⟨true,195⟩⟩,
        ⟨⟨true,32⟩,⟨false,117⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12815831672334⟩,⟨false,12829516387850⟩⟩, [
        ⟨⟨false,12751394736268⟩,⟨false,12765104059216⟩⟩,
        ⟨⟨true,1266376896454⟩,⟨true,1263903538898⟩⟩,
        ⟨⟨false,128316871296⟩,⟨false,128679119730⟩⟩,
        ⟨⟨true,13339684237⟩,⟨true,13290777933⟩⟩, ⟨⟨false,1399632346⟩,⟨false,1405975788⟩⟩,
        ⟨⟨true,150227794⟩,⟨true,149423074⟩⟩, ⟨⟨false,16133729⟩,⟨false,16234550⟩⟩,
        ⟨⟨true,1771077⟩,⟨true,1758441⟩⟩, ⟨⟨false,193106⟩,⟨false,194813⟩⟩,
        ⟨⟨true,21651⟩,⟨true,21273⟩⟩, ⟨⟨false,2277⟩,⟨false,2505⟩⟩, ⟨⟨true,382⟩,⟨true,177⟩⟩], [
        ⟨⟨false,12815831672334⟩,⟨false,12829516387850⟩⟩,
        ⟨⟨true,1273054969714⟩,⟨true,1270578207162⟩⟩,
        ⟨⟨false,129019810303⟩,⟨false,129383036007⟩⟩,
        ⟨⟨true,13414902762⟩,⟨true,13365826531⟩⟩, ⟨⟨false,1407735975⟩,⟨false,1414104836⟩⟩,
        ⟨⟨true,151114628⟩,⟨true,150306373⟩⟩, ⟨⟨false,16230767⟩,⟨false,16332066⟩⟩,
        ⟨⟨true,1781873⟩,⟨true,1769173⟩⟩, ⟨⟨false,194299⟩,⟨false,196014⟩⟩,
        ⟨⟨true,21782⟩,⟨true,21406⟩⟩, ⟨⟨false,2295⟩,⟨false,2520⟩⟩, ⟨⟨true,383⟩,⟨true,179⟩⟩,
        ⟨⟨true,48⟩,⟨false,149⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13651510299202⟩,⟨false,13665708489999⟩⟩, [
        ⟨⟨false,13585830926354⟩,⟨false,13600055772480⟩⟩,
        ⟨⟨true,1311789497410⟩,⟨true,1309227209636⟩⟩,
        ⟨⟨false,130793666772⟩,⟨false,131164202191⟩⟩,
        ⟨⟨true,13476479645⟩,⟨true,13426923967⟩⟩, ⟨⟨false,1407158476⟩,⟨false,1413548866⟩⟩,
        ⟨⟨true,150649342⟩,⟨true,149841357⟩⟩, ⟨⟨false,16157082⟩,⟨false,16258150⟩⟩,
        ⟨⟨true,1772427⟩,⟨true,1759727⟩⟩, ⟨⟨false,193155⟩,⟨false,194911⟩⟩,
        ⟨⟨true,21683⟩,⟨true,21257⟩⟩, ⟨⟨false,2261⟩,⟨false,2537⟩⟩, ⟨⟨true,414⟩,⟨true,161⟩⟩], [
        ⟨⟨false,13651510299202⟩,⟨false,13665708489999⟩⟩,
        ⟨⟨true,1318535850977⟩,⟨true,1315970173046⟩⟩,
        ⟨⟨false,131500381142⟩,⟨false,131871898554⟩⟩,
        ⟨⟨true,13551908576⟩,⟨true,13502182402⟩⟩, ⟨⟨false,1415273827⟩,⟨false,1421689685⟩⟩,
        ⟨⟨true,151536842⟩,⟨true,150725310⟩⟩, ⟨⟨false,16254157⟩,⟨false,16355705⟩⟩,
        ⟨⟨true,1783225⟩,⟨true,1770462⟩⟩, ⟨⟨false,194348⟩,⟨false,196112⟩⟩,
        ⟨⟨true,21814⟩,⟨true,21390⟩⟩, ⟨⟨false,2279⟩,⟨false,2552⟩⟩, ⟨⟨true,415⟩,⟨true,163⟩⟩,
        ⟨⟨true,64⟩,⟨false,181⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14157733335428⟩,⟨false,14172167560605⟩⟩, [
        ⟨⟨false,14091654099013⟩,⟨false,14106115940502⟩⟩,
        ⟨⟨true,1331794102774⟩,⟨true,1329187486287⟩⟩,
        ⟨⟨false,131590495156⟩,⟨false,131964248636⟩⟩,
        ⟨⟨true,13508830910⟩,⟨true,13459084740⟩⟩, ⟨⟨false,1408469894⟩,⟨false,1414870637⟩⟩,
        ⟨⟨true,150703878⟩,⟨true,149895328⟩⟩, ⟨⟨false,16159301⟩,⟨false,16260442⟩⟩,
        ⟨⟨true,1772546⟩,⟨true,1759797⟩⟩, ⟨⟨false,193139⟩,⟨false,194943⟩⟩,
        ⟨⟨true,21715⟩,⟨true,21241⟩⟩, ⟨⟨false,2245⟩,⟨false,2569⟩⟩, ⟨⟨true,446⟩,⟨true,145⟩⟩], [
        ⟨⟨false,14157733335428⟩,⟨false,14172167560605⟩⟩,
        ⟨⟨true,1338556587123⟩,⟨true,1335946588401⟩⟩,
        ⟨⟨false,132297867614⟩,⟨false,132672604064⟩⟩,
        ⟨⟨true,13584287029⟩,⟨true,13534370267⟩⟩, ⟨⟨false,1416586370⟩,⟨false,1423012589⟩⟩,
        ⟨⟨true,151591427⟩,⟨true,150779331⟩⟩, ⟨⟨false,16256378⟩,⟨false,16357997⟩⟩,
        ⟨⟨true,1783344⟩,⟨true,1770532⟩⟩, ⟨⟨false,194332⟩,⟨false,196144⟩⟩,
        ⟨⟨true,21846⟩,⟨true,21374⟩⟩, ⟨⟨false,2263⟩,⟨false,2584⟩⟩, ⟨⟨true,447⟩,⟨true,147⟩⟩,
        ⟨⟨true,80⟩,⟨false,213⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14461629802210⟩,⟨false,14476160716745⟩⟩, [
        ⟨⟨false,14395455984961⟩,⟨false,14410014875828⟩⟩,
        ⟨⟨true,1339265538127⟩,⟨true,1336636721640⟩⟩,
        ⟨⟨false,131778722715⟩,⟨false,132153559372⟩⟩,
        ⟨⟨true,13513757370⟩,⟨true,13463968936⟩⟩, ⟨⟨false,1408599554⟩,⟨false,1415001840⟩⟩,
        ⟨⟨true,150707457⟩,⟨true,149898821⟩⟩, ⟨⟨false,16159373⟩,⟨false,16260565⟩⟩,
        ⟨⟨true,1772578⟩,⟨true,1759781⟩⟩, ⟨⟨false,193123⟩,⟨false,194975⟩⟩,
        ⟨⟨true,21747⟩,⟨true,21225⟩⟩, ⟨⟨false,2229⟩,⟨false,2601⟩⟩, ⟨⟨true,478⟩,⟨true,129⟩⟩], [
        ⟨⟨false,14461629802210⟩,⟨false,14476160716745⟩⟩,
        ⟨⟨true,1346030474626⟩,⟨true,1343398277791⟩⟩,
        ⟨⟨false,132486160323⟩,⟨false,132861980104⟩⟩,
        ⟨⟨true,13589215261⟩,⟨true,13539256229⟩⟩, ⟨⟨false,1416716079⟩,⟨false,1423143839⟩⟩,
        ⟨⟨true,151595008⟩,⟨true,150782825⟩⟩, ⟨⟨false,16256450⟩,⟨false,16358120⟩⟩,
        ⟨⟨true,1783376⟩,⟨true,1770516⟩⟩, ⟨⟨false,194316⟩,⟨false,196176⟩⟩,
        ⟨⟨true,21878⟩,⟨true,21358⟩⟩, ⟨⟨false,2247⟩,⟨false,2616⟩⟩, ⟨⟨true,479⟩,⟨true,131⟩⟩,
        ⟨⟨true,96⟩,⟨false,245⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14642426516320⟩,⟨false,14656988191710⟩⟩, [
        ⟨⟨false,14576242776703⟩,⟨false,14590832502464⟩⟩,
        ⟨⟨true,1340993329056⟩,⟨true,1338353138147⟩⟩,
        ⟨⟨false,131798370403⟩,⟨false,132173451483⟩⟩,
        ⟨⟨true,13514009441⟩,⟨true,13464216406⟩⟩, ⟨⟨false,1408602830⟩,⟨false,1415005233⟩⟩,
        ⟨⟨true,150707531⟩,⟨true,149898846⟩⟩, ⟨⟨false,16159357⟩,⟨false,16260597⟩⟩,
        ⟨⟨true,1772610⟩,⟨true,1759765⟩⟩, ⟨⟨false,193107⟩,⟨false,195007⟩⟩,
        ⟨⟨true,21779⟩,⟨true,21209⟩⟩, ⟨⟨false,2213⟩,⟨false,2633⟩⟩, ⟨⟨true,510⟩,⟨true,113⟩⟩], [
        ⟨⟨false,14642426516320⟩,⟨false,14656988191710⟩⟩,
        ⟨⟨true,1347758390434⟩,⟨true,1345114819196⟩⟩,
        ⟨⟨false,132505809672⟩,⟨false,132881873891⟩⟩,
        ⟨⟨true,13589467356⟩,⟨true,13539503722⟩⟩, ⟨⟨false,1416719355⟩,⟨false,1423147232⟩⟩,
        ⟨⟨true,151595082⟩,⟨true,150782850⟩⟩, ⟨⟨false,16256434⟩,⟨false,16358152⟩⟩,
        ⟨⟨true,1783408⟩,⟨true,1770500⟩⟩, ⟨⟨false,194300⟩,⟨false,196208⟩⟩,
        ⟨⟨true,21910⟩,⟨true,21342⟩⟩, ⟨⟨false,2231⟩,⟨false,2648⟩⟩, ⟨⟨true,511⟩,⟨true,115⟩⟩,
        ⟨⟨true,112⟩,⟨false,277⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14749014061937⟩,⟨false,14763592872087⟩⟩, [
        ⟨⟨false,14682827640269⟩,⟨false,14697434530379⟩⟩,
        ⟨⟨true,1340400980083⟩,⟨true,1337754291511⟩⟩,
        ⟨⟨false,131803664507⟩,⟨false,132178826155⟩⟩,
        ⟨⟨true,13513956171⟩,⟨true,13464161953⟩⟩, ⟨⟨false,1408603388⟩,⟨false,1415005850⟩⟩,
        ⟨⟨true,150707544⟩,⟨true,149898811⟩⟩, ⟨⟨false,16159341⟩,⟨false,16260629⟩⟩,
        ⟨⟨true,1772627⟩,⟨true,1759734⟩⟩, ⟨⟨false,193091⟩,⟨false,195039⟩⟩,
        ⟨⟨true,21796⟩,⟨true,21178⟩⟩, ⟨⟨false,2197⟩,⟨false,2665⟩⟩, ⟨⟨true,527⟩,⟨true,82⟩⟩], [
        ⟨⟨false,14749014061937⟩,⟨false,14763592872087⟩⟩,
        ⟨⟨true,1347166014405⟩,⟨true,1344515945757⟩⟩,
        ⟨⟨false,132511104067⟩,⟨false,132887248857⟩⟩,
        ⟨⟨true,13589414083⟩,⟨true,13539449266⟩⟩, ⟨⟨false,1416719913⟩,⟨false,1423147849⟩⟩,
        ⟨⟨true,151595095⟩,⟨true,150782815⟩⟩, ⟨⟨false,16256418⟩,⟨false,16358184⟩⟩,
        ⟨⟨true,1783425⟩,⟨true,1770469⟩⟩, ⟨⟨false,194284⟩,⟨false,196240⟩⟩,
        ⟨⟨true,21927⟩,⟨true,21311⟩⟩, ⟨⟨false,2215⟩,⟨false,2680⟩⟩, ⟨⟨true,528⟩,⟨true,84⟩⟩,
        ⟨⟨true,128⟩,⟨false,309⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14811282366498⟩,⟨false,14825881069369⟩⟩, [
        ⟨⟨false,14745081864983⟩,⟨false,14759708723177⟩⟩,
        ⟨⟨true,1339109007596⟩,⟨true,1336458081201⟩⟩,
        ⟨⟨false,131831662784⟩,⟨false,132206989178⟩⟩,
        ⟨⟨true,13513325079⟩,⟨true,13463525359⟩⟩, ⟨⟨false,1408618096⟩,⟨false,1415020763⟩⟩,
        ⟨⟨true,150707215⟩,⟨true,149898426⟩⟩, ⟨⟨false,16159328⟩,⟨false,16260664⟩⟩,
        ⟨⟨true,1772643⟩,⟨true,1759702⟩⟩, ⟨⟨false,193075⟩,⟨false,195071⟩⟩,
        ⟨⟨true,21812⟩,⟨true,21146⟩⟩, ⟨⟨false,2181⟩,⟨false,2697⟩⟩, ⟨⟨true,543⟩,⟨true,50⟩⟩], [
        ⟨⟨false,14811282366498⟩,⟨false,14825881069369⟩⟩,
        ⟨⟨true,1345873724517⟩,⟨true,1343219418917⟩⟩,
        ⟨⟨false,132539109756⟩,⟨false,132915419283⟩⟩,
        ⟨⟨true,13588782815⟩,⟨true,13538812493⟩⟩, ⟨⟨false,1416734626⟩,⟨false,1423162768⟩⟩,
        ⟨⟨true,151594766⟩,⟨true,150782430⟩⟩, ⟨⟨false,16256405⟩,⟨false,16358219⟩⟩,
        ⟨⟨true,1783441⟩,⟨true,1770437⟩⟩, ⟨⟨false,194268⟩,⟨false,196272⟩⟩,
        ⟨⟨true,21943⟩,⟨true,21279⟩⟩, ⟨⟨false,2199⟩,⟨false,2712⟩⟩, ⟨⟨true,544⟩,⟨true,52⟩⟩,
        ⟨⟨true,144⟩,⟨false,341⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14847332573725⟩,⟨false,14861948681585⟩⟩, [
        ⟨⟨false,14781108246458⟩,⟨false,14795752585443⟩⟩,
        ⟨⟨true,1337810894950⟩,⟨true,1335157086605⟩⟩,
        ⟨⟨false,131879127127⟩,⟨false,132254643056⟩⟩,
        ⟨⟨true,13511564370⟩,⟨true,13461754679⟩⟩, ⟨⟨false,1408684301⟩,⟨false,1415087494⟩⟩,
        ⟨⟨true,150704716⟩,⟨true,149895857⟩⟩, ⟨⟨false,16159403⟩,⟨false,16260788⟩⟩,
        ⟨⟨true,1772659⟩,⟨true,1759670⟩⟩, ⟨⟨false,193059⟩,⟨false,195103⟩⟩,
        ⟨⟨true,21828⟩,⟨true,21114⟩⟩, ⟨⟨false,2165⟩,⟨false,2729⟩⟩, ⟨⟨true,559⟩,⟨true,18⟩⟩], [
        ⟨⟨false,14847332573725⟩,⟨false,14861948681585⟩⟩,
        ⟨⟨true,1344574728122⟩,⟨true,1341917541748⟩⟩,
        ⟨⟨false,132586607341⟩,⟨false,132963106407⟩⟩,
        ⟨⟨true,13587020840⟩,⟨true,13537040542⟩⟩, ⟨⟨false,1416800879⟩,⟨false,1423229549⟩⟩,
        ⟨⟨true,151592265⟩,⟨true,150779860⟩⟩, ⟨⟨false,16256480⟩,⟨false,16358343⟩⟩,
        ⟨⟨true,1783457⟩,⟨true,1770405⟩⟩, ⟨⟨false,194252⟩,⟨false,196304⟩⟩,
        ⟨⟨true,21959⟩,⟨true,21247⟩⟩, ⟨⟨false,2183⟩,⟨false,2744⟩⟩, ⟨⟨true,560⟩,⟨true,20⟩⟩,
        ⟨⟨true,160⟩,⟨false,373⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14868016292964⟩,⟨false,14882645860802⟩⟩, [
        ⟨⟨false,14801764394258⟩,⟨false,14816422251605⟩⟩,
        ⟨⟨true,1336749289351⟩,⟨true,1334093476252⟩⟩,
        ⟨⟨false,131934084619⟩,⟨false,132309779111⟩⟩,
        ⟨⟨true,13508698456⟩,⟨true,13458875706⟩⟩, ⟨⟨false,1408834815⟩,⟨false,1415238920⟩⟩,
        ⟨⟨true,150696775⟩,⟨true,149887815⟩⟩, ⟨⟨false,16159802⟩,⟨false,16261238⟩⟩,
        ⟨⟨true,1772661⟩,⟨true,1759623⟩⟩, ⟨⟨false,193043⟩,⟨false,195135⟩⟩,
        ⟨⟨true,21844⟩,⟨true,21082⟩⟩, ⟨⟨false,2149⟩,⟨false,2761⟩⟩, ⟨⟨true,575⟩,⟨false,14⟩⟩], [
        ⟨⟨false,14868016292964⟩,⟨false,14882645860802⟩⟩,
        ⟨⟨true,1343511684784⟩,⟨true,1340852494698⟩⟩,
        ⟨⟨false,132641640352⟩,⟨false,133018318019⟩⟩,
        ⟨⟨true,13584150929⟩,⟨true,13534157569⟩⟩, ⟨⟨false,1416951604⟩,⟨false,1423381190⟩⟩,
        ⟨⟨true,151584314⟩,⟨true,150771806⟩⟩, ⟨⟨false,16256879⟩,⟨false,16358794⟩⟩,
        ⟨⟨true,1783459⟩,⟨true,1770358⟩⟩, ⟨⟨false,194236⟩,⟨false,196336⟩⟩,
        ⟨⟨true,21975⟩,⟨true,21215⟩⟩, ⟨⟨false,2167⟩,⟨false,2776⟩⟩, ⟨⟨true,576⟩,⟨false,12⟩⟩,
        ⟨⟨true,176⟩,⟨false,405⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14879776897456⟩,⟨false,14894416148178⟩⟩, [
        ⟨⟨false,14813498588168⟩,⟨false,14828166166453⟩⟩,
        ⟨⟨true,1335965009997⟩,⟨true,1333307770144⟩⟩,
        ⟨⟨false,131986730940⟩,⟨false,132362578514⟩⟩,
        ⟨⟨true,13505148972⟩,⟨true,13455312021⟩⟩, ⟨⟨false,1409075159⟩,⟨false,1415480511⟩⟩,
        ⟨⟨true,150680451⟩,⟨true,149871345⟩⟩, ⟨⟨false,16160897⟩,⟨false,16262385⟩⟩,
        ⟨⟨true,1772609⟩,⟨true,1759523⟩⟩, ⟨⟨false,193027⟩,⟨false,195167⟩⟩,
        ⟨⟨true,21860⟩,⟨true,21050⟩⟩, ⟨⟨false,2133⟩,⟨false,2793⟩⟩, ⟨⟨true,591⟩,⟨false,46⟩⟩], [
        ⟨⟨false,14879776897456⟩,⟨false,14894416148178⟩⟩,
        ⟨⟨true,1342725624750⟩,⟨true,1340065008593⟩⟩,
        ⟨⟨false,132694407249⟩,⟨false,133071238089⟩⟩,
        ⟨⟨true,13580593246⟩,⟨true,13530585667⟩⟩, ⟨⟨false,1417192509⟩,⟨false,1423623342⟩⟩,
        ⟨⟨true,151567952⟩,⟨true,150755297⟩⟩, ⟨⟨false,16257974⟩,⟨false,16359946⟩⟩,
        ⟨⟨true,1783407⟩,⟨true,1770258⟩⟩, ⟨⟨false,194220⟩,⟨false,196368⟩⟩,
        ⟨⟨true,21991⟩,⟨true,21183⟩⟩, ⟨⟨false,2151⟩,⟨false,2808⟩⟩, ⟨⟨true,592⟩,⟨false,44⟩⟩,
        ⟨⟨true,192⟩,⟨false,437⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14886403803246⟩,⟨false,14901049684459⟩⟩, [
        ⟨⟨false,14820102949172⟩,⟨false,14834777179171⟩⟩,
        ⟨⟨true,1335421070260⟩,⟨true,1332762819940⟩⟩,
        ⟨⟨false,132031659867⟩,⟨false,132407631215⟩⟩,
        ⟨⟨true,13501427131⟩,⟨true,13451576387⟩⟩, ⟨⟨false,1409384364⟩,⟨false,1415791173⟩⟩,
        ⟨⟨true,150654711⟩,⟨true,149845415⟩⟩, ⟨⟨false,16163027⟩,⟨false,16264576⟩⟩,
        ⟨⟨true,1772453⟩,⟨true,1759317⟩⟩, ⟨⟨false,193018⟩,⟨false,195206⟩⟩,
        ⟨⟨true,21876⟩,⟨true,21018⟩⟩, ⟨⟨false,2117⟩,⟨false,2825⟩⟩, ⟨⟨true,607⟩,⟨false,78⟩⟩], [
        ⟨⟨false,14886403803246⟩,⟨false,14901049684459⟩⟩,
        ⟨⟨true,1342179817367⟩,⟨true,1339518190834⟩⟩,
        ⟨⟨false,132739491340⟩,⟨false,133116446101⟩⟩,
        ⟨⟨true,13576858475⟩,⟨true,13526837078⟩⟩, ⟨⟨false,1417502792⟩,⟨false,1423935087⟩⟩,
        ⟨⟨true,151542118⟩,⟨true,150729274⟩⟩, ⟨⟨false,16260111⟩,⟨false,16362146⟩⟩,
        ⟨⟨true,1783250⟩,⟨true,1770050⟩⟩, ⟨⟨false,194211⟩,⟨false,196407⟩⟩,
        ⟨⟨true,22007⟩,⟨true,21151⟩⟩, ⟨⟨false,2135⟩,⟨false,2840⟩⟩, ⟨⟨true,608⟩,⟨false,76⟩⟩,
        ⟨⟨true,208⟩,⟨false,469⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14890104402761⟩,⟨false,14904754659490⟩⟩, [
        ⟨⟨false,14823785767939⟩,⟨false,14838464383091⟩⟩,
        ⟨⟨true,1335060284679⟩,⟨true,1332401331615⟩⟩,
        ⟨⟨false,132067077361⟩,⟨false,132443145127⟩⟩,
        ⟨⟨true,13497943128⟩,⟨true,13448079964⟩⟩, ⟨⟨false,1409727790⟩,⟨false,1416136134⟩⟩,
        ⟨⟨true,150620809⟩,⟨true,149811291⟩⟩, ⟨⟨false,16166360⟩,⟨false,16267978⟩⟩,
        ⟨⟨true,1772144⟩,⟨true,1758957⟩⟩, ⟨⟨false,193027⟩,⟨false,195263⟩⟩,
        ⟨⟨true,21892⟩,⟨true,20986⟩⟩, ⟨⟨false,2101⟩,⟨false,2857⟩⟩, ⟨⟨true,623⟩,⟨false,110⟩⟩], [
        ⟨⟨false,14890104402761⟩,⟨false,14904754659490⟩⟩,
        ⟨⟨true,1341817282637⟩,⟨true,1339154952936⟩⟩,
        ⟨⟨false,132775081259⟩,⟨false,133152132623⟩⟩,
        ⟨⟨true,13573357443⟩,⟨true,13523323593⟩⟩, ⟨⟨false,1417847904⟩,⟨false,1424281738⟩⟩,
        ⟨⟨true,151508048⟩,⟨true,150694980⟩⟩, ⟨⟨false,16263462⟩,⟨false,16365564⟩⟩,
        ⟨⟨true,1782940⟩,⟨true,1769689⟩⟩, ⟨⟨false,194220⟩,⟨false,196464⟩⟩,
        ⟨⟨true,22023⟩,⟨true,21119⟩⟩, ⟨⟨false,2119⟩,⟨false,2872⟩⟩, ⟨⟨true,624⟩,⟨false,108⟩⟩,
        ⟨⟨true,224⟩,⟨false,501⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14892152325255⟩,⟨false,14906805385293⟩⟩, [
        ⟨⟨false,14825820467533⟩,⟨false,14840501888612⟩⟩,
        ⟨⟨true,1334829045608⟩,⟨true,1332169614043⟩⟩,
        ⟨⟨false,132093398056⟩,⟨false,132469538804⟩⟩,
        ⟨⟨true,13494942551⟩,⟨true,13445068831⟩⟩, ⟨⟨false,1410070377⟩,⟨false,1416480215⟩⟩,
        ⟨⟨true,150581653⟩,⟨true,149771889⟩⟩, ⟨⟨false,16170824⟩,⟨false,16272514⟩⟩,
        ⟨⟨true,1771653⟩,⟨true,1758415⟩⟩, ⟨⟨false,193062⟩,⟨false,195347⟩⟩,
        ⟨⟨true,21908⟩,⟨true,20954⟩⟩, ⟨⟨false,2085⟩,⟨false,2889⟩⟩, ⟨⟨true,639⟩,⟨false,142⟩⟩], [
        ⟨⟨false,14892152325255⟩,⟨false,14906805385293⟩⟩,
        ⟨⟨true,1341584536106⟩,⟨true,1338921727133⟩⟩,
        ⟨⟨false,132801574076⟩,⟨false,133178698639⟩⟩,
        ⟨⟨true,13570337178⟩,⟨true,13520292735⟩⟩, ⟨⟨false,1418192748⟩,⟨false,1424628082⟩⟩,
        ⟨⟨true,151468632⟩,⟨true,150655323⟩⟩, ⟨⟨false,16267955⟩,⟨false,16370130⟩⟩,
        ⟨⟨true,1782446⟩,⟨true,1769144⟩⟩, ⟨⟨false,194256⟩,⟨false,196549⟩⟩,
        ⟨⟨true,22039⟩,⟨true,21087⟩⟩, ⟨⟨false,2103⟩,⟨false,2904⟩⟩, ⟨⟨true,640⟩,⟨false,140⟩⟩,
        ⟨⟨true,240⟩,⟨false,533⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,755914244096⟩,⟨true,746097175991⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,755914244096⟩,⟨true,746097175991⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z17B1
