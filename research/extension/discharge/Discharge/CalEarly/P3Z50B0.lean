import Discharge.CalEarly.P3Z50D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z50B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z50D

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

private def midA : Iv := ⟨⟨false,22538170884835⟩,⟨false,22540208139076⟩⟩
private def halfA : Iv := ⟨⟨false,4010546364567⟩,⟨false,4010609466672⟩⟩
private def midB : Iv := ⟨⟨false,30660386238909⟩,⟨false,30661436417083⟩⟩
private def halfB : Iv := ⟨⟨false,4110618811333⟩,⟨false,4111668989507⟩⟩
private def midDiff : Iv := ⟨⟨true,8122215354077⟩,⟨true,8121228278004⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136915422995⟩,⟨true,4136862928758⟩⟩,
    ⟨⟨false,131981610026⟩,⟨false,131982530003⟩⟩, ⟨⟨false,1173209431⟩,⟨false,1173300214⟩⟩,
    ⟨⟨true,13621236⟩,⟨true,13621115⟩⟩, ⟨⟨true,1041578⟩,⟨true,1041486⟩⟩,
    ⟨⟨false,10946⟩,⟨false,10950⟩⟩, ⟨⟨false,1348⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136862513983⟩,⟨false,4136915873670⟩⟩,
    ⟨⟨false,130666341712⟩,⟨false,130702327791⟩⟩, ⟨⟨false,1434439723⟩,⟨false,1435106061⟩⟩,
    ⟨⟨true,12030092⟩,⟨true,12017805⟩⟩, ⟨⟨true,1267331⟩,⟨true,1266092⟩⟩,
    ⟨⟨false,5081⟩,⟨false,5102⟩⟩, ⟨⟨false,1912⟩,⟨false,1920⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1802283363656⟩,⟨false,1802874295911⟩⟩, [
        ⟨⟨false,1790981410790⟩,⟨false,1791577695685⟩⟩,
        ⟨⟨true,200820322886⟩,⟨true,200661082507⟩⟩,
        ⟨⟨false,22512957554⟩,⟨false,22541423438⟩⟩, ⟨⟨true,2533680126⟩,⟨true,2529265102⟩⟩,
        ⟨⟨false,284539578⟩,⟨false,285176155⟩⟩, ⟨⟨true,32140979⟩,⟨true,32053147⟩⟩,
        ⟨⟨false,3615506⟩,⟨false,3627300⟩⟩, ⟨⟨true,409913⟩,⟨true,408337⟩⟩,
        ⟨⟨false,46164⟩,⟨false,46395⟩⟩, ⟨⟨true,5278⟩,⟨true,5204⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1802283363656⟩,⟨false,1802874295911⟩⟩,
        ⟨⟨true,202090084455⟩,⟨true,201930834078⟩⟩,
        ⟨⟨false,22655804380⟩,⟨false,22684341616⟩⟩, ⟨⟨true,2549787952⟩,⟨true,2545356816⟩⟩,
        ⟨⟨false,286354702⟩,⟨false,286994027⟩⟩, ⟨⟨true,32346406⟩,⟨true,32258156⟩⟩,
        ⟨⟨false,3638691⟩,⟨false,3650543⟩⟩, ⟨⟨true,412543⟩,⟨true,410960⟩⟩,
        ⟨⟨false,46463⟩,⟨false,46695⟩⟩, ⟨⟨true,5311⟩,⟨true,5240⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3117017448615⟩,⟨false,3117989585447⟩⟩, [
        ⟨⟨false,3099460614403⟩,⟨false,3100442009184⟩⟩,
        ⟨⟨true,328531815219⟩,⟨true,328267547111⟩⟩,
        ⟨⟨false,34980307518⟩,⟨false,35025793119⟩⟩, ⟨⟨true,3756313783⟩,⟨true,3749554926⟩⟩,
        ⟨⟨false,404194151⟩,⟨false,405128680⟩⟩, ⟨⟨true,43930467⟩,⟨true,43806488⟩⟩,
        ⟨⟨false,4771996⟩,⟨false,4788065⟩⟩, ⟨⟨true,524410⟩,⟨true,522311⟩⟩,
        ⟨⟨false,57399⟩,⟨false,57725⟩⟩, ⟨⟨true,6421⟩,⟨true,6292⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3117017448615⟩,⟨false,3117989585447⟩⟩,
        ⟨⟨true,330413760430⟩,⟨true,330149523937⟩⟩,
        ⟨⟨false,35183186090⟩,⟨false,35228773156⟩⟩, ⟨⟨true,3778324812⟩,⟨true,3771543449⟩⟩,
        ⟨⟨false,406589514⟩,⟨false,407527767⟩⟩, ⟨⟨true,44193219⟩,⟨true,44068686⟩⟩,
        ⟨⟨false,4800823⟩,⟨false,4816975⟩⟩, ⟨⟨true,527601⟩,⟨true,525490⟩⟩,
        ⟨⟨false,57752⟩,⟨false,58079⟩⟩, ⟨⟨true,6461⟩,⟨true,6334⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4068156067078⟩,⟨false,4069367950947⟩⟩, [
        ⟨⟨false,4047321493304⟩,⟨false,4048545305098⟩⟩,
        ⟨⟨true,407212615061⟩,⟨true,406879393461⟩⟩,
        ⟨⟨false,41516748194⟩,⟨false,41572147321⟩⟩, ⟨⟨true,4302364378⟩,⟨true,4294420701⟩⟩,
        ⟨⟨false,449725913⟩,⟨false,450790271⟩⟩, ⟨⟨true,47758140⟩,⟨true,47620602⟩⟩,
        ⟨⟨false,5092248⟩,⟨false,5109708⟩⟩, ⟨⟨true,551514⟩,⟨true,549247⟩⟩,
        ⟨⟨false,59650⟩,⟨false,60036⟩⟩, ⟨⟨true,6638⟩,⟨true,6459⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4068156067078⟩,⟨false,4069367950947⟩⟩,
        ⟨⟨true,409367746262⟩,⟨true,409034598578⟩⟩,
        ⟨⟨false,41742459282⟩,⟨false,41797971813⟩⟩, ⟨⟨true,4326290400⟩,⟨true,4318321888⟩⟩,
        ⟨⟨false,452281875⟩,⟨false,453350276⟩⟩, ⟨⟨true,48034444⟩,⟨true,47896320⟩⟩,
        ⟨⟨false,5122210⟩,⟨false,5139766⟩⟩, ⟨⟨true,554804⟩,⟨true,552523⟩⟩,
        ⟨⟨false,60011⟩,⟨false,60397⟩⟩, ⟨⟨true,6681⟩,⟨true,6503⟩⟩,
        ⟨⟨false,653⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4750558792182⟩,⟨false,4751916863908⟩⟩, [
        ⟨⟨false,4728127012164⟩,⟨false,4729498720543⟩⟩,
        ⟨⟨true,453743219976⟩,⟨true,453364804931⟩⟩,
        ⟨⟨false,44702866362⟩,⟨false,44763851185⟩⟩, ⟨⟨true,4522119125⟩,⟨true,4513614231⟩⟩,
        ⟨⟨false,464860711⟩,⟨false,465976462⟩⟩, ⟨⟨true,48811354⟩,⟨true,48669323⟩⟩,
        ⟨⟨false,5165154⟩,⟨false,5183018⟩⟩, ⟨⟨true,556652⟩,⟨true,554313⟩⟩,
        ⟨⟨false,59980⟩,⟨false,60419⟩⟩, ⟨⟨true,6687⟩,⟨true,6460⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4750558792182⟩,⟨false,4751916863908⟩⟩,
        ⟨⟨true,456008205465⟩,⟨true,455629892711⟩⟩,
        ⟨⟨false,44936164641⟩,⟨false,44997267255⟩⟩, ⟨⟨true,4546571646⟩,⟨true,4538041160⟩⟩,
        ⟨⟨false,467453229⟩,⟨false,468573112⟩⟩, ⟨⟨true,49090217⟩,⟨true,48947592⟩⟩,
        ⟨⟨false,5195292⟩,⟨false,5213257⟩⟩, ⟨⟨true,559956⟩,⟨true,557600⟩⟩,
        ⟨⟨false,60343⟩,⟨false,60781⟩⟩, ⟨⟨true,6730⟩,⟨true,6504⟩⟩,
        ⟨⟨false,637⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5236102949832⟩,⟨false,5237546688067⟩⟩, [
        ⟨⟨false,5212969753569⟩,⟨false,5214428138492⟩⟩,
        ⟨⟨true,479738601338⟩,⟨true,479330544511⟩⟩,
        ⟨⟨false,46102151707⟩,⟨false,46166137027⟩⟩, ⟨⟨true,4598225954⟩,⟨true,4589479241⟩⟩,
        ⟨⟨false,468997973⟩,⟨false,470131429⟩⟩, ⟨⟨true,49039488⟩,⟨true,48896199⟩⟩,
        ⟨⟨false,5177648⟩,⟨false,5195627⟩⟩, ⟨⟨true,557374⟩,⟨true,554982⟩⟩,
        ⟨⟨false,59994⟩,⟨false,60482⟩⟩, ⟨⟨true,6719⟩,⟨true,6444⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5236102949832⟩,⟨false,5237546688067⟩⟩,
        ⟨⟨true,482041600868⟩,⟨true,481633661006⟩⟩,
        ⟨⟨false,46337523874⟩,⟨false,46401628454⟩⟩, ⟨⟨true,4622792420⟩,⟨true,4614019900⟩⟩,
        ⟨⟨false,471596761⟩,⟨false,472734366⟩⟩, ⟨⟨true,49318702⟩,⟨true,49174816⟩⟩,
        ⟨⟨false,5207803⟩,⟨false,5225887⟩⟩, ⟨⟨true,560679⟩,⟨true,558269⟩⟩,
        ⟨⟨false,60357⟩,⟨false,60844⟩⟩, ⟨⟨true,6762⟩,⟨true,6488⟩⟩,
        ⟨⟨false,621⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5578719040790⟩,⟨false,5580210296350⟩⟩, [
        ⟨⟨false,5555324820100⟩,⟨false,5556831256652⟩⟩,
        ⟨⟨true,493028257384⟩,⟨true,492600682154⟩⟩,
        ⟨⟨false,46622711805⟩,⟨false,46688190693⟩⟩, ⟨⟨true,4618969792⟩,⟨true,4610133511⟩⟩,
        ⟨⟨false,469826265⟩,⟨false,470964620⟩⟩, ⟨⟨true,49073305⟩,⟨true,48929734⟩⟩,
        ⟨⟨false,5178997⟩,⟨false,5197034⟩⟩, ⟨⟨true,557454⟩,⟨true,555013⟩⟩,
        ⟨⟨false,59978⟩,⟨false,60514⟩⟩, ⟨⟨true,6751⟩,⟨true,6428⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5578719040790⟩,⟨false,5580210296350⟩⟩,
        ⟨⟨true,495341607805⟩,⟨true,494914155197⟩⟩,
        ⟨⟨false,46858499302⟩,⟨false,46924097872⟩⟩, ⟨⟨true,4643553124⟩,⟨true,4634690992⟩⟩,
        ⟨⟨false,472425745⟩,⟨false,473568243⟩⟩, ⟨⟨true,49352545⟩,⟨true,49208378⟩⟩,
        ⟨⟨false,5209152⟩,⟨false,5227295⟩⟩, ⟨⟨true,560760⟩,⟨true,558300⟩⟩,
        ⟨⟨false,60341⟩,⟨false,60876⟩⟩, ⟨⟨true,6794⟩,⟨true,6472⟩⟩,
        ⟨⟨false,605⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5818479642880⟩,⟨false,5819995112382⟩⟩, [
        ⟨⟨false,5795014493491⟩,⟨false,5796545375719⟩⟩,
        ⟨⟨true,498769675079⟩,⟨true,498329153278⟩⟩,
        ⟨⟨false,46763993135⟩,⟨false,46830113945⟩⟩, ⟨⟨true,4622577902⟩,⟨true,4613716688⟩⟩,
        ⟨⟨false,469919349⟩,⟨false,471058622⟩⟩, ⟨⟨true,49075824⟩,⟨true,48932183⟩⟩,
        ⟨⟨false,5179040⟩,⟨false,5197125⟩⟩, ⟨⟨true,557486⟩,⟨true,554997⟩⟩,
        ⟨⟨false,59962⟩,⟨false,60546⟩⟩, ⟨⟨true,6783⟩,⟨true,6412⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5818479642880⟩,⟨false,5819995112382⟩⟩,
        ⟨⟨true,501084822989⟩,⟨true,500644425081⟩⟩,
        ⟨⟨false,46999827365⟩,⟨false,47066067946⟩⟩, ⟨⟨true,4647162480⟩,⟨true,4638275407⟩⟩,
        ⟨⟨false,472518863⟩,⟨false,473662279⟩⟩, ⟨⟨true,49355065⟩,⟨true,49210829⟩⟩,
        ⟨⟨false,5209195⟩,⟨false,5227386⟩⟩, ⟨⟨true,560792⟩,⟨true,558284⟩⟩,
        ⟨⟨false,60325⟩,⟨false,60908⟩⟩, ⟨⟨true,6826⟩,⟨true,6456⟩⟩,
        ⟨⟨false,589⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5984874127325⟩,⟨false,5986400136515⟩⟩, [
        ⟨⟨false,5961400680101⟩,⟨false,5962942156348⟩⟩,
        ⟨⟨true,500270847509⟩,⟨true,499821649053⟩⟩,
        ⟨⟨false,46780443503⟩,⟨false,46846744968⟩⟩, ⟨⟨true,4622781969⟩,⟨true,4613917436⟩⟩,
        ⟨⟨false,469921926⟩,⟨false,471061294⟩⟩, ⟨⟨true,49075887⟩,⟨true,48932197⟩⟩,
        ⟨⟨false,5179024⟩,⟨false,5197157⟩⟩, ⟨⟨true,557518⟩,⟨true,554981⟩⟩,
        ⟨⟨false,59946⟩,⟨false,60578⟩⟩, ⟨⟨true,6815⟩,⟨true,6396⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5984874127325⟩,⟨false,5986400136515⟩⟩,
        ⟨⟨true,502586096632⟩,⟨true,502137022059⟩⟩,
        ⟨⟨false,47016279043⟩,⟨false,47082700289⟩⟩, ⟨⟨true,4647366565⟩,⟨true,4638476172⟩⟩,
        ⟨⟨false,472521441⟩,⟨false,473664951⟩⟩, ⟨⟨true,49355128⟩,⟨true,49210843⟩⟩,
        ⟨⟨false,5209179⟩,⟨false,5227418⟩⟩, ⟨⟨true,560824⟩,⟨true,558268⟩⟩,
        ⟨⟨false,60309⟩,⟨false,60940⟩⟩, ⟨⟨true,6858⟩,⟨true,6440⟩⟩,
        ⟨⟨false,573⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6099394561690⟩,⟨false,6100927782984⟩⟩, [
        ⟨⟨false,6075917971161⟩,⟨false,6077466687253⟩⟩,
        ⟨⟨true,499586588092⟩,⟨true,499131489021⟩⟩,
        ⟨⟨false,46786662334⟩,⟨false,46853043568⟩⟩, ⟨⟨true,4622718170⟩,⟨true,4613852423⟩⟩,
        ⟨⟨false,469922610⟩,⟨false,471062037⟩⟩, ⟨⟨true,49075900⟩,⟨true,48932162⟩⟩,
        ⟨⟨false,5179008⟩,⟨false,5197189⟩⟩, ⟨⟨true,557535⟩,⟨true,554950⟩⟩,
        ⟨⟨false,59930⟩,⟨false,60610⟩⟩, ⟨⟨true,6832⟩,⟨true,6365⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6099394561690⟩,⟨false,6100927782984⟩⟩,
        ⟨⟨true,501901804873⟩,⟨true,501446829965⟩⟩,
        ⟨⟨false,47022498229⟩,⟨false,47088999247⟩⟩, ⟨⟨true,4647302763⟩,⟨true,4638411153⟩⟩,
        ⟨⟨false,472522125⟩,⟨false,473665694⟩⟩, ⟨⟨true,49355141⟩,⟨true,49210808⟩⟩,
        ⟨⟨false,5209163⟩,⟨false,5227450⟩⟩, ⟨⟨true,560841⟩,⟨true,558237⟩⟩,
        ⟨⟨false,60293⟩,⟨false,60972⟩⟩, ⟨⟨true,6875⟩,⟨true,6409⟩⟩,
        ⟨⟨false,557⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6177558943077⟩,⟨false,6179100370582⟩⟩, [
        ⟨⟨false,6154064239380⟩,⟨false,6155621239531⟩⟩,
        ⟨⟨true,497942475951⟩,⟨true,497483299328⟩⟩,
        ⟨⟨false,46822724564⟩,⟨false,46889268608⟩⟩, ⟨⟨true,4621896928⟩,⟨true,4613025482⟩⟩,
        ⟨⟨false,469941924⟩,⟨false,471081561⟩⟩, ⟨⟨true,49075456⟩,⟨true,48931667⟩⟩,
        ⟨⟨false,5178998⟩,⟨false,5197227⟩⟩, ⟨⟨true,557551⟩,⟨true,554918⟩⟩,
        ⟨⟨false,59914⟩,⟨false,60642⟩⟩, ⟨⟨true,6848⟩,⟨true,6333⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6177558943077⟩,⟨false,6179100370582⟩⟩,
        ⟨⟨true,500257280111⟩,⟨true,499798228688⟩⟩,
        ⟨⟨false,47058570172⟩,⟨false,47125234000⟩⟩, ⟨⟨true,4646481287⟩,⟨true,4637583976⟩⟩,
        ⟨⟨false,472541445⟩,⟨false,473685224⟩⟩, ⟨⟨true,49354697⟩,⟨true,49210313⟩⟩,
        ⟨⟨false,5209153⟩,⟨false,5227488⟩⟩, ⟨⟨true,560857⟩,⟨true,558205⟩⟩,
        ⟨⟨false,60277⟩,⟨false,61004⟩⟩, ⟨⟨true,6891⟩,⟨true,6377⟩⟩,
        ⟨⟨false,541⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6230467484045⟩,⟨false,6232016705333⟩⟩, [
        ⟨⟨false,6206937588730⟩,⟨false,6208502473203⟩⟩,
        ⟨⟨true,496030118209⟩,⟨true,495568086456⟩⟩,
        ⟨⟨false,46892894832⟩,⟨false,46959634368⟩⟩, ⟨⟨true,4619285884⟩,⟨true,4610403766⟩⟩,
        ⟨⟨false,470040364⟩,⟨false,471180588⟩⟩, ⟨⟨true,49071719⟩,⟨true,48927859⟩⟩,
        ⟨⟨false,5179119⟩,⟨false,5197397⟩⟩, ⟨⟨true,557567⟩,⟨true,554886⟩⟩,
        ⟨⟨false,59898⟩,⟨false,60674⟩⟩, ⟨⟨true,6864⟩,⟨true,6301⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6230467484045⟩,⟨false,6232016705333⟩⟩,
        ⟨⟨true,498343612879⟩,⟨true,497881707988⟩⟩,
        ⟨⟨false,47128789832⟩,⟨false,47195649140⟩⟩, ⟨⟨true,4643868357⟩,⟨true,4634960372⟩⟩,
        ⟨⟨false,472639957⟩,⟨false,473784323⟩⟩, ⟨⟨true,49350956⟩,⟨true,49206504⟩⟩,
        ⟨⟨false,5209274⟩,⟨false,5227658⟩⟩, ⟨⟨true,560873⟩,⟨true,558173⟩⟩,
        ⟨⟨false,60261⟩,⟨false,61036⟩⟩, ⟨⟨true,6907⟩,⟨true,6345⟩⟩,
        ⟨⟨false,525⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6265984269884⟩,⟨false,6267540237115⟩⟩, [
        ⟨⟨false,6242407125589⟩,⟨false,6243978839593⟩⟩,
        ⟨⟨true,494208270585⟩,⟨true,493744216841⟩⟩,
        ⟨⟨false,46987147567⟩,⟨false,47054081245⟩⟩, ⟨⟨true,4614374648⟩,⟨true,4605478023⟩⟩,
        ⟨⟨false,470298056⟩,⟨false,471439312⟩⟩, ⟨⟨true,49058127⟩,⟨true,48914157⟩⟩,
        ⟨⟨false,5179819⟩,⟨false,5198148⟩⟩, ⟨⟨true,557552⟩,⟨true,554823⟩⟩,
        ⟨⟨false,59882⟩,⟨false,60706⟩⟩, ⟨⟨true,6880⟩,⟨true,6269⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6265984269884⟩,⟨false,6267540237115⟩⟩,
        ⟨⟨true,496519303352⟩,⟨true,496055378382⟩⟩,
        ⟨⟨false,47223171758⟩,⟨false,47290225214⟩⟩, ⟨⟨true,4638950298⟩,⟨true,4630027797⟩⟩,
        ⟨⟨false,472898010⟩,⟨false,474043410⟩⟩, ⟨⟨true,49337345⟩,⟨true,49192781⟩⟩,
        ⟨⟨false,5209975⟩,⟨false,5228411⟩⟩, ⟨⟨true,560858⟩,⟨true,558110⟩⟩,
        ⟨⟨false,60245⟩,⟨false,61068⟩⟩, ⟨⟨true,6923⟩,⟨true,6313⟩⟩,
        ⟨⟨false,509⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6289628899091⟩,⟨false,6291190372607⟩⟩, [
        ⟨⟨false,6265999033133⟩,⟨false,6267576321775⟩⟩,
        ⟨⟨true,492636496844⟩,⟨true,492170998868⟩⟩,
        ⟨⟨false,47092315340⟩,⟨false,47159424410⟩⟩, ⟨⟨true,4607307307⟩,⟨true,4598393836⟩⟩,
        ⟨⟨false,470775010⟩,⟨false,471917768⟩⟩, ⟨⟨true,49025823⟩,⟨true,48881684⟩⟩,
        ⟨⟨false,5181998⟩,⟨false,5200381⟩⟩, ⟨⟨true,557425⟩,⟨true,554648⟩⟩,
        ⟨⟨false,59868⟩,⟨false,60740⟩⟩, ⟨⟨true,6896⟩,⟨true,6237⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6289628899091⟩,⟨false,6291190372607⟩⟩,
        ⟨⟨true,494943986774⟩,⟨true,494478619384⟩⟩,
        ⟨⟨false,47328578640⟩,⟨false,47395807529⟩⟩, ⟨⟨true,4631866747⟩,⟨true,4622927392⟩⟩,
        ⟨⟨false,473376066⟩,⟨false,474522970⟩⟩, ⟨⟨true,49304967⟩,⟨true,49160233⟩⟩,
        ⟨⟨false,5212154⟩,⟨false,5230651⟩⟩, ⟨⟨true,560731⟩,⟨true,557935⟩⟩,
        ⟨⟨false,60231⟩,⟨false,61102⟩⟩, ⟨⟨true,6939⟩,⟨true,6281⟩⟩,
        ⟨⟨false,493⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6305239597676⟩,⟨false,6306805381729⟩⟩, [
        ⟨⟨false,6281557191375⟩,⟨false,6283138841941⟩⟩,
        ⟨⟨true,491361557395⟩,⟨true,490895012545⟩⟩,
        ⟨⟨false,47197090796⟩,⟨false,47264349815⟩⟩, ⟨⟨true,4598671852⟩,⟨true,4589740870⟩⟩,
        ⟨⟨false,471488776⟩,⟨false,472633415⟩⟩, ⟨⟨true,48966678⟩,⟨true,48822305⟩⟩,
        ⟨⟨false,5186892⟩,⟨false,5205341⟩⟩, ⟨⟨true,557038⟩,⟨true,554212⟩⟩,
        ⟨⟨false,59878⟩,⟨false,60799⟩⟩, ⟨⟨true,6912⟩,⟨true,6205⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6305239597676⟩,⟨false,6306805381729⟩⟩,
        ⟨⟨true,493664716965⟩,⟨true,493198304381⟩⟩,
        ⟨⟨false,47433712028⟩,⟨false,47501090943⟩⟩, ⟨⟨true,4623201617⟩,⟨true,4614244734⟩⟩,
        ⟨⟨false,474092297⟩,⟨false,475241085⟩⟩, ⟨⟨true,49245618⟩,⟨true,49100648⟩⟩,
        ⟨⟨false,5217066⟩,⟨false,5235628⟩⟩, ⟨⟨true,560343⟩,⟨true,557498⟩⟩,
        ⟨⟨false,60242⟩,⟨false,61161⟩⟩, ⟨⟨true,6955⟩,⟨true,6249⟩⟩,
        ⟨⟨false,477⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6315460827352⟩,⟨false,6317029879010⟩⟩, [
        ⟨⟨false,6291729971472⟩,⟨false,6293314925686⟩⟩,
        ⟨⟨true,490371416761⟩,⟨true,489904099503⟩⟩,
        ⟨⟨false,47293660402⟩,⟨false,47361043032⟩⟩, ⟨⟨true,4589233893⟩,⟨true,4580286001⟩⟩,
        ⟨⟨false,472413072⟩,⟨false,473559839⟩⟩, ⟨⟨true,48875993⟩,⟨true,48731323⟩⟩,
        ⟨⟨false,5195786⟩,⟨false,5214312⟩⟩, ⟨⟨true,556184⟩,⟨true,553307⟩⟩,
        ⟨⟨false,59940⟩,⟨false,60910⟩⟩, ⟨⟨true,6928⟩,⟨true,6173⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6315460827352⟩,⟨false,6317029879010⟩⟩,
        ⟨⟨true,492669841147⟩,⟨true,492202657369⟩⟩,
        ⟨⟨false,47530745366⟩,⟨false,47598248021⟩⟩, ⟨⟨true,4613718146⟩,⟨true,4604744322⟩⟩,
        ⟨⟨false,475021068⟩,⟨false,476171989⟩⟩, ⟨⟨true,49154492⟩,⟨true,49009223⟩⟩,
        ⟨⟨false,5226004⟩,⟨false,5244644⟩⟩, ⟨⟨true,559485⟩,⟨true,556587⟩⟩,
        ⟨⟨false,60305⟩,⟨false,61272⟩⟩, ⟨⟨true,6971⟩,⟨true,6217⟩⟩,
        ⟨⟨false,461⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6322097874965⟩,⟨false,6323669339590⟩⟩, [
        ⟨⟨false,6298324841655⟩,⟨false,6299912232466⟩⟩,
        ⟨⟨true,489627646152⟩,⟨true,489159761515⟩⟩,
        ⟨⟨false,47377672004⟩,⟨false,47445153779⟩⟩, ⟨⟨true,4579729895⟩,⟨true,4570766522⟩⟩,
        ⟨⟨false,473489889⟩,⟨false,474638919⟩⟩, ⟨⟨true,48753815⟩,⟨true,48608797⟩⟩,
        ⟨⟨false,5209653⟩,⟨false,5228264⟩⟩, ⟨⟨true,554627⟩,⟨true,551699⟩⟩,
        ⟨⟨false,60096⟩,⟨false,61114⟩⟩, ⟨⟨true,6931⟩,⟨true,6128⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6322097874965⟩,⟨false,6323669339590⟩⟩,
        ⟨⟨true,491921299003⟩,⟨true,491453548531⟩⟩,
        ⟨⟨false,47615297600⟩,⟨false,47682899573⟩⟩, ⟨⟨true,4604152796⟩,⟨true,4595163449⟩⟩,
        ⟨⟨false,476104858⟩,⟨false,477258048⟩⟩, ⟨⟨true,49031522⟩,⟨true,48885903⟩⟩,
        ⟨⟨false,5239962⟩,⟨false,5258687⟩⟩, ⟨⟨true,557917⟩,⟨true,554966⟩⟩,
        ⟨⟨false,60462⟩,⟨false,61478⟩⟩, ⟨⟨true,6974⟩,⟨true,6172⟩⟩,
        ⟨⟨false,445⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5405061146904⟩,⟨false,5411574481192⟩⟩, [
        ⟨⟨false,5371804365160⟩,⟨false,5378322446395⟩⟩,
        ⟨⟨true,597162934701⟩,⟨true,595986317427⟩⟩,
        ⟨⟨false,66211983530⟩,⟨false,66393780083⟩⟩, ⟨⟨true,7391706298⟩,⟨true,7365721262⟩⟩,
        ⟨⟨false,820475567⟩,⟨false,824020713⟩⟩, ⟨⟨true,91981458⟩,⟨true,91512449⟩⟩,
        ⟨⟨false,10219979⟩,⟨false,10280721⟩⟩, ⟨⟨true,1150547⟩,⟨true,1142775⟩⟩,
        ⟨⟨false,127928⟩,⟨false,128937⟩⟩, ⟨⟨true,14486⟩,⟨true,14320⟩⟩,
        ⟨⟨false,1584⟩,⟨false,1652⟩⟩, ⟨⟨true,210⟩,⟨true,155⟩⟩], [
        ⟨⟨false,5405061146904⟩,⟨false,5411574481192⟩⟩,
        ⟨⟨true,600864958610⟩,⟨true,599685981921⟩⟩,
        ⟨⟨false,66624096401⟩,⟨false,66806481764⟩⟩, ⟨⟨true,7437774559⟩,⟨true,7411687001⟩⟩,
        ⟨⟨false,825609000⟩,⟨false,829169774⟩⟩, ⟨⟨true,92557700⟩,⟨true,92086476⟩⟩,
        ⟨⟨false,10284245⟩,⟨false,10345293⟩⟩, ⟨⟨true,1157793⟩,⟨true,1149977⟩⟩,
        ⟨⟨false,128734⟩,⟨false,129748⟩⟩, ⟨⟨true,14576⟩,⟨true,14412⟩⟩,
        ⟨⟨false,1594⟩,⟨false,1663⟩⟩, ⟨⟨true,210⟩,⟨true,155⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8817990789173⟩,⟨false,8828110256076⟩⟩, [
        ⟨⟨false,8768765897870⟩,⟨false,8778896442358⟩⟩,
        ⟨⟨true,926216748644⟩,⟨true,924418593965⟩⟩,
        ⟨⟨false,98023102488⟩,⟨false,98291908622⟩⟩, ⟨⟨true,10489393066⟩,⟨true,10452321329⟩⟩,
        ⟨⟨false,1120487816⟩,⟨false,1125371834⟩⟩, ⟨⟨true,121348412⟩,⟨true,120723164⟩⟩,
        ⟨⟨false,13068859⟩,⟨false,13147435⟩⟩, ⟨⟨true,1430868⟩,⟨true,1421066⟩⟩,
        ⟨⟨false,155140⟩,⟨false,156404⟩⟩, ⟨⟨true,17202⟩,⟨true,16966⟩⟩,
        ⟨⟨false,1822⟩,⟨false,1942⟩⟩, ⟨⟨true,262⟩,⟨true,156⟩⟩], [
        ⟨⟨false,8817990789173⟩,⟨false,8828110256076⟩⟩,
        ⟨⟨true,931468864408⟩,⟨true,929667639577⟩⟩,
        ⟨⟨false,98585813737⟩,⟨false,98855408601⟩⟩, ⟨⟨true,10550156880⟩,⟨true,10512950213⟩⟩,
        ⟨⟨false,1127051345⟩,⟨false,1131955434⟩⟩, ⟨⟨true,122064927⟩,⟨true,121436899⟩⟩,
        ⟨⟨false,13146795⟩,⟨false,13225743⟩⟩, ⟨⟨true,1439463⟩,⟨true,1429608⟩⟩,
        ⟨⟨false,156078⟩,⟨false,157350⟩⟩, ⟨⟨true,17305⟩,⟨true,17070⟩⟩,
        ⟨⟨false,1834⟩,⟨false,1954⟩⟩, ⟨⟨true,262⟩,⟨true,156⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10954289412914⟩,⟨false,10966349165887⟩⟩, [
        ⟨⟨false,10897804661431⟩,⟨false,10909880499096⟩⟩,
        ⟨⟨true,1101837747918⟩,⟨true,1099717587448⟩⟩,
        ⟨⟨false,112492808403⟩,⟨false,112801819798⟩⟩,
        ⟨⟨true,11691181477⟩,⟨true,11649632985⟩⟩, ⟨⟨false,1219799863⟩,⟨false,1225152501⟩⟩,
        ⟨⟨true,129652620⟩,⟨true,128980133⟩⟩, ⟨⟨false,13756928⟩,⟨false,13840168⟩⟩,
        ⟨⟨true,1488801⟩,⟨true,1478520⟩⟩, ⟨⟨false,159925⟩,⟨false,161279⟩⟩,
        ⟨⟨true,17635⟩,⟨true,17344⟩⟩, ⟨⟨false,1830⟩,⟨false,1999⟩⟩, ⟨⟨true,294⟩,⟨true,140⟩⟩], [
        ⟨⟨false,10954289412914⟩,⟨false,10966349165887⟩⟩,
        ⟨⟨true,1107690755175⟩,⟨true,1105567362372⟩⟩,
        ⟨⟨false,113105348030⟩,⟨false,113415210333⟩⟩,
        ⟨⟨true,11756097442⟩,⟨true,11714404726⟩⟩, ⟨⟨false,1226708634⟩,⟨false,1232082463⟩⟩,
        ⟨⟨true,130398094⟩,⟨true,129722705⟩⟩, ⟨⟨false,13837277⟩,⟨false,13920904⟩⟩,
        ⟨⟨true,1497599⟩,⟨true,1487262⟩⟩, ⟨⟨false,160884⟩,⟨false,162244⟩⟩,
        ⟨⟨true,17740⟩,⟨true,17450⟩⟩, ⟨⟨false,1842⟩,⟨false,2011⟩⟩, ⟨⟨true,294⟩,⟨true,140⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12279864967067⟩,⟨false,12292932099437⟩⟩, [
        ⟨⟨false,12220309988202⟩,⟨false,12233396437497⟩⟩,
        ⟨⟨true,1191808283137⟩,⟨true,1189524027948⟩⟩,
        ⟨⟨false,118613898563⟩,⟨false,118940762013⟩⟩,
        ⟨⟨true,12111592837⟩,⟨true,12068355893⟩⟩, ⟨⟨false,1248544762⟩,⟨false,1254046187⟩⟩,
        ⟨⟨true,131645300⟩,⟨true,130960212⟩⟩, ⟨⟨false,13893765⟩,⟨false,13978069⟩⟩,
        ⟨⟨true,1498392⟩,⟨true,1487990⟩⟩, ⟨⟨false,160563⟩,⟨false,161969⟩⟩,
        ⟨⟨true,17705⟩,⟨true,17364⟩⟩, ⟨⟨false,1814⟩,⟨false,2031⟩⟩, ⟨⟨true,326⟩,⟨true,124⟩⟩], [
        ⟨⟨false,12279864967067⟩,⟨false,12292932099437⟩⟩,
        ⟨⟨true,1197871328854⟩,⟨true,1195583827840⟩⟩,
        ⟨⟨false,119240856283⟩,⟨false,119568588044⟩⟩,
        ⟨⟨true,12177504357⟩,⟨true,12134120830⟩⟩, ⟨⟨false,1255522177⟩,⟨false,1261045041⟩⟩,
        ⟨⟨true,132395554⟩,⟨true,131707545⟩⟩, ⟨⟨false,13974442⟩,⟨false,14059138⟩⟩,
        ⟨⟨true,1507213⟩,⟨true,1496753⟩⟩, ⟨⟨false,161522⟩,⟨false,162937⟩⟩,
        ⟨⟨true,17811⟩,⟨true,17470⟩⟩, ⟨⟨false,1826⟩,⟨false,2043⟩⟩, ⟨⟨true,326⟩,⟨true,124⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13095235310268⟩,⟨false,13108801235586⟩⟩, [
        ⟨⟨false,13034509125454⟩,⟨false,13048096158307⟩⟩,
        ⟨⟨true,1235362350176⟩,⟨true,1232995715198⟩⟩,
        ⟨⟨false,120949047259⟩,⟨false,121283418803⟩⟩,
        ⟨⟨true,12238344828⟩,⟨true,12194530493⟩⟩, ⟨⟨false,1255400924⟩,⟨false,1260943365⟩⟩,
        ⟨⟨true,132022668⟩,⟨true,131334771⟩⟩, ⟨⟨false,13914318⟩,⟨false,13998837⟩⟩,
        ⟨⟨true,1499561⟩,⟨true,1489101⟩⟩, ⟨⟨false,160601⟩,⟨false,162056⟩⟩,
        ⟨⟨true,17737⟩,⟨true,17348⟩⟩, ⟨⟨false,1798⟩,⟨false,2063⟩⟩, ⟨⟨true,358⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13095235310268⟩,⟨false,13108801235586⟩⟩,
        ⟨⟨true,1241488669317⟩,⟨true,1239118798739⟩⟩,
        ⟨⟨false,121579443748⟩,⟨false,121914687882⟩⟩,
        ⟨⟨true,12304444724⟩,⟨true,12260483299⟩⟩, ⟨⟨false,1262388658⟩,⟨false,1267952579⟩⟩,
        ⟨⟨true,132773494⟩,⟨true,132082674⟩⟩, ⟨⟨false,13995027⟩,⟨false,14079940⟩⟩,
        ⟨⟨true,1508383⟩,⟨true,1497866⟩⟩, ⟨⟨false,161560⟩,⟨false,163024⟩⟩,
        ⟨⟨true,17843⟩,⟨true,17454⟩⟩, ⟨⟨false,1810⟩,⟨false,2075⟩⟩, ⟨⟨true,358⟩,⟨true,108⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13592414833997⟩,⟨false,13606211247549⟩⟩, [
        ⟨⟨false,13531309148489⟩,⟨false,13545127517943⟩⟩,
        ⟨⟨true,1254676440696⟩,⟨true,1252268796946⟩⟩,
        ⟨⟨false,121705440017⟩,⟨false,122042729005⟩⟩,
        ⟨⟨true,12268527231⟩,⟨true,12224543173⟩⟩, ⟨⟨false,1256604057⟩,⟨false,1262155576⟩⟩,
        ⟨⟨true,132071837⟩,⟨true,131383450⟩⟩, ⟨⟨false,13916283⟩,⟨false,14000870⟩⟩,
        ⟨⟨true,1499668⟩,⟨true,1489159⟩⟩, ⟨⟨false,160585⟩,⟨false,162088⟩⟩,
        ⟨⟨true,17769⟩,⟨true,17332⟩⟩, ⟨⟨false,1782⟩,⟨false,2095⟩⟩, ⟨⟨true,390⟩,⟨true,92⟩⟩], [
        ⟨⟨false,13592414833997⟩,⟨false,13606211247549⟩⟩,
        ⟨⟨true,1260817811579⟩,⟨true,1258406938439⟩⟩,
        ⟨⟨false,122336440143⟩,⟨false,122674602609⟩⟩,
        ⟨⟨true,12334651638⟩,⟨true,12290520413⟩⟩, ⟨⟨false,1263592791⟩,⟨false,1269165792⟩⟩,
        ⟨⟨true,132822703⟩,⟨true,132131391⟩⟩, ⟨⟨false,13996994⟩,⟨false,14081975⟩⟩,
        ⟨⟨true,1508490⟩,⟨true,1497924⟩⟩, ⟨⟨false,161544⟩,⟨false,163056⟩⟩,
        ⟨⟨true,17875⟩,⟨true,17438⟩⟩, ⟨⟨false,1794⟩,⟨false,2107⟩⟩, ⟨⟨true,390⟩,⟨true,92⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13892939036759⟩,⟨false,13906830270817⟩⟩, [
        ⟨⟨false,13831742920474⟩,⟨false,13845656430069⟩⟩,
        ⟨⟨true,1261941624454⟩,⟨true,1259513488348⟩⟩,
        ⟨⟨false,121885460239⟩,⟨false,122223732519⟩⟩,
        ⟨⟨true,12273158587⟩,⟨true,12229136748⟩⟩, ⟨⟨false,1256723970⟩,⟨false,1262276854⟩⟩,
        ⟨⟨true,132075094⟩,⟨true,131386622⟩⟩, ⟨⟨false,13916344⟩,⟨false,14000982⟩⟩,
        ⟨⟨true,1499700⟩,⟨true,1489143⟩⟩, ⟨⟨false,160569⟩,⟨false,162120⟩⟩,
        ⟨⟨true,17801⟩,⟨true,17316⟩⟩, ⟨⟨false,1766⟩,⟨false,2127⟩⟩, ⟨⟨true,422⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13892939036759⟩,⟨false,13906830270817⟩⟩,
        ⟨⟨true,1268085301218⟩,⟨true,1265653937203⟩⟩,
        ⟨⟨false,122516520604⟩,⟨false,122855666503⟩⟩,
        ⟨⟨true,12339284607⟩,⟨true,12295115588⟩⟩, ⟨⟨false,1263712752⟩,⟨false,1269287114⟩⟩,
        ⟨⟨true,132825961⟩,⟨true,132134565⟩⟩, ⟨⟨false,13997055⟩,⟨false,14082087⟩⟩,
        ⟨⟨true,1508522⟩,⟨true,1497908⟩⟩, ⟨⟨false,161528⟩,⟨false,163088⟩⟩,
        ⟨⟨true,17907⟩,⟨true,17422⟩⟩, ⟨⟨false,1778⟩,⟨false,2139⟩⟩, ⟨⟨true,422⟩,⟨true,76⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14073014097140⟩,⟨false,14086935496387⟩⟩, [
        ⟨⟨false,14011808407047⟩,⟨false,14025752147411⟩⟩,
        ⟨⟨true,1263635956719⟩,⟨true,1261197341188⟩⟩,
        ⟨⟨false,121904429882⟩,⟨false,122242925456⟩⟩,
        ⟨⟨true,12273397894⟩,⟨true,12229371895⟩⟩, ⟨⟨false,1256727032⟩,⟨false,1262280025⟩⟩,
        ⟨⟨true,132075164⟩,⟨true,131386643⟩⟩, ⟨⟨false,13916328⟩,⟨false,14001014⟩⟩,
        ⟨⟨true,1499732⟩,⟨true,1489127⟩⟩, ⟨⟨false,160553⟩,⟨false,162152⟩⟩,
        ⟨⟨true,17833⟩,⟨true,17300⟩⟩, ⟨⟨false,1750⟩,⟨false,2159⟩⟩, ⟨⟨true,454⟩,⟨true,60⟩⟩], [
        ⟨⟨false,14073014097140⟩,⟨false,14086935496387⟩⟩,
        ⟨⟨true,1269779752105⟩,⟨true,1267337908653⟩⟩,
        ⟨⟨false,122535491803⟩,⟨false,122874860999⟩⟩,
        ⟨⟨true,12339523936⟩,⟨true,12295350756⟩⟩, ⟨⟨false,1263715815⟩,⟨false,1269290286⟩⟩,
        ⟨⟨true,132826031⟩,⟨true,132134586⟩⟩, ⟨⟨false,13997039⟩,⟨false,14082119⟩⟩,
        ⟨⟨true,1508554⟩,⟨true,1497892⟩⟩, ⟨⟨false,161512⟩,⟨false,163120⟩⟩,
        ⟨⟨true,17939⟩,⟨true,17406⟩⟩, ⟨⟨false,1762⟩,⟨false,2171⟩⟩, ⟨⟨true,454⟩,⟨true,60⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14179970179197⟩,⟨false,14193908496120⟩⟩, [
        ⟨⟨false,14118761905466⟩,⟨false,14132722589905⟩⟩,
        ⟨⟨true,1263054198090⟩,⟨true,1260609560149⟩⟩,
        ⟨⟨false,121909533798⟩,⟨false,122248103066⟩⟩,
        ⟨⟨true,12273347536⟩,⟨true,12229320473⟩⟩, ⟨⟨false,1256727547⟩,⟨false,1262280598⟩⟩,
        ⟨⟨true,132075179⟩,⟨true,131386608⟩⟩, ⟨⟨false,13916312⟩,⟨false,14001046⟩⟩,
        ⟨⟨true,1499749⟩,⟨true,1489096⟩⟩, ⟨⟨false,160537⟩,⟨false,162184⟩⟩,
        ⟨⟨true,17850⟩,⟨true,17269⟩⟩, ⟨⟨false,1734⟩,⟨false,2191⟩⟩, ⟨⟨true,471⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14179970179197⟩,⟨false,14193908496120⟩⟩,
        ⟨⟨true,1269197967911⟩,⟨true,1266750102287⟩⟩,
        ⟨⟨false,122540595989⟩,⟨false,122880038880⟩⟩,
        ⟨⟨true,12339473576⟩,⟨true,12295299331⟩⟩, ⟨⟨false,1263716330⟩,⟨false,1269290859⟩⟩,
        ⟨⟨true,132826046⟩,⟨true,132134551⟩⟩, ⟨⟨false,13997023⟩,⟨false,14082151⟩⟩,
        ⟨⟨true,1508571⟩,⟨true,1497861⟩⟩, ⟨⟨false,161496⟩,⟨false,163152⟩⟩,
        ⟨⟨true,17956⟩,⟨true,17375⟩⟩, ⟨⟨false,1746⟩,⟨false,2203⟩⟩, ⟨⟨true,471⟩,⟨true,29⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14242939485049⟩,⟨false,14256897731473⟩⟩, [
        ⟨⟨false,14181717501145⟩,⟨false,14195698184078⟩⟩,
        ⟨⟨true,1261771991671⟩,⟨true,1259323363231⟩⟩,
        ⟨⟨false,121936805875⟩,⟨false,122275526778⟩⟩,
        ⟨⟨true,12272744167⟩,⟨true,12228712118⟩⟩, ⟨⟨false,1256741350⟩,⟨false,1262294588⟩⟩,
        ⟨⟨true,132074878⟩,⟨true,131386254⟩⟩, ⟨⟨false,13916299⟩,⟨false,14001081⟩⟩,
        ⟨⟨true,1499765⟩,⟨true,1489064⟩⟩, ⟨⟨false,160521⟩,⟨false,162216⟩⟩,
        ⟨⟨true,17866⟩,⟨true,17237⟩⟩, ⟨⟨false,1718⟩,⟨false,2223⟩⟩, ⟨⟨true,487⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14242939485049⟩,⟨false,14256897731473⟩⟩,
        ⟨⟨true,1267915458124⟩,⟨true,1265463602795⟩⟩,
        ⟨⟨false,122567875011⟩,⟨false,122907469541⟩⟩,
        ⟨⟨true,12338870043⟩,⟨true,12294690812⟩⟩, ⟨⟨false,1263730137⟩,⟨false,1269304853⟩⟩,
        ⟨⟨true,132825745⟩,⟨true,132134197⟩⟩, ⟨⟨false,13997010⟩,⟨false,14082186⟩⟩,
        ⟨⟨true,1508587⟩,⟨true,1497829⟩⟩, ⟨⟨false,161480⟩,⟨false,163184⟩⟩,
        ⟨⟨true,17972⟩,⟨true,17343⟩⟩, ⟨⟨false,1730⟩,⟨false,2235⟩⟩, ⟨⟨true,487⟩,⟨false,3⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14279689646288⟩,⟨false,14293665509088⟩⟩, [
        ⟨⟨false,14218444255176⟩,⟨false,14232442624585⟩⟩,
        ⟨⟨true,1260472769820⟩,⟨true,1258021380193⟩⟩,
        ⟨⟨false,121983445773⟩,⟨false,122322344090⟩⟩,
        ⟨⟨true,12271045523⟩,⟨true,12227004325⟩⟩, ⟨⟨false,1256804059⟩,⟨false,1262357775⟩⟩,
        ⟨⟨true,132072555⟩,⟨true,131383862⟩⟩, ⟨⟨false,13916365⟩,⟨false,14001196⟩⟩,
        ⟨⟨true,1499781⟩,⟨true,1489032⟩⟩, ⟨⟨false,160505⟩,⟨false,162248⟩⟩,
        ⟨⟨true,17882⟩,⟨true,17205⟩⟩, ⟨⟨false,1702⟩,⟨false,2255⟩⟩, ⟨⟨true,503⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14279689646288⟩,⟨false,14293665509088⟩⟩,
        ⟨⟨true,1266615383842⟩,⟨true,1264160768385⟩⟩,
        ⟨⟨false,122614546391⟩,⟨false,122954318335⟩⟩,
        ⟨⟨true,12337170221⟩,⟨true,12292981839⟩⟩, ⟨⟨false,1263792888⟩,⟨false,1269368085⟩⟩,
        ⟨⟨true,132823421⟩,⟨true,132131804⟩⟩, ⟨⟨false,13997076⟩,⟨false,14082301⟩⟩,
        ⟨⟨true,1508603⟩,⟨true,1497797⟩⟩, ⟨⟨false,161464⟩,⟨false,163216⟩⟩,
        ⟨⟨true,17988⟩,⟨true,17311⟩⟩, ⟨⟨false,1714⟩,⟨false,2267⟩⟩, ⟨⟨true,503⟩,⟨false,35⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14300951274200⟩,⟨false,14314940888062⟩⟩, [
        ⟨⟨false,14239678560255⟩,⟨false,14253690735088⟩⟩,
        ⟨⟨true,1259401196165⟩,⟨true,1256947853412⟩⟩,
        ⟨⟨false,122037916122⟩,⟨false,122376984272⟩⟩,
        ⟨⟨true,12268256359⟩,⟨true,12224203008⟩⟩, ⟨⟨false,1256947891⟩,⟨false,1262502447⟩⟩,
        ⟨⟨true,132065109⟩,⟨true,131376317⟩⟩, ⟨⟨false,13916732⟩,⟨false,14001613⟩⟩,
        ⟨⟨true,1499785⟩,⟨true,1488988⟩⟩, ⟨⟨false,160489⟩,⟨false,162280⟩⟩,
        ⟨⟨true,17898⟩,⟨true,17173⟩⟩, ⟨⟨false,1686⟩,⟨false,2287⟩⟩, ⟨⟨true,519⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14300951274200⟩,⟨false,14314940888062⟩⟩,
        ⟨⟨true,1265542411169⟩,⟨true,1263085843509⟩⟩,
        ⟨⟨false,122669088893⟩,⟨false,123009030709⟩⟩,
        ⟨⟨true,12334377308⟩,⟨true,12290176768⟩⟩, ⟨⟨false,1263936916⟩,⟨false,1269512953⟩⟩,
        ⟨⟨true,132815962⟩,⟨true,132124245⟩⟩, ⟨⟨false,13997443⟩,⟨false,14082719⟩⟩,
        ⟨⟨true,1508607⟩,⟨true,1497753⟩⟩, ⟨⟨false,161448⟩,⟨false,163248⟩⟩,
        ⟨⟨true,18004⟩,⟨true,17279⟩⟩, ⟨⟨false,1698⟩,⟨false,2299⟩⟩, ⟨⟨true,519⟩,⟨false,67⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14313145119990⟩,⟨false,14327144716928⟩⟩, [
        ⟨⟨false,14251846002566⟩,⟨false,14265868196010⟩⟩,
        ⟨⟨true,1258602622997⟩,⟨true,1256147869730⟩⟩,
        ⟨⟨false,122090555550⟩,⟨false,122429771529⟩⟩,
        ⟨⟨true,12264771303⟩,⟨true,12220704528⟩⟩, ⟨⟨false,1257179620⟩,⟨false,1262735333⟩⟩,
        ⟨⟨true,132049656⟩,⟨true,131360725⟩⟩, ⟨⟨false,13917747⟩,⟨false,14002682⟩⟩,
        ⟨⟨true,1499740⟩,⟨true,1488894⟩⟩, ⟨⟨false,160473⟩,⟨false,162312⟩⟩,
        ⟨⟨true,17914⟩,⟨true,17141⟩⟩, ⟨⟨false,1670⟩,⟨false,2319⟩⟩, ⟨⟨true,535⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14313145119990⟩,⟨false,14327144716928⟩⟩,
        ⟨⟨true,1264742089880⟩,⟨true,1262284112302⟩⟩,
        ⟨⟨false,122721844560⟩,⟨false,123061934297⟩⟩,
        ⟨⟨true,12330884491⟩,⟨true,12286670514⟩⟩, ⟨⟨false,1264169166⟩,⟨false,1269746362⟩⟩,
        ⟨⟨true,132800476⟩,⟨true,132108620⟩⟩, ⟨⟨false,13998461⟩,⟨false,14083790⟩⟩,
        ⟨⟨true,1508562⟩,⟨true,1497658⟩⟩, ⟨⟨false,161432⟩,⟨false,163280⟩⟩,
        ⟨⟨true,18020⟩,⟨true,17247⟩⟩, ⟨⟨false,1682⟩,⟨false,2331⟩⟩, ⟨⟨true,535⟩,⟨false,99⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14320077650699⟩,⟨false,14334084146803⟩⟩, [
        ⟨⟨false,14258755790611⟩,⟨false,14272784902943⟩⟩,
        ⟨⟨true,1258043773075⟩,⟨true,1255588006151⟩⟩,
        ⟨⟨false,122135885096⟩,⟨false,122475222340⟩⟩,
        ⟨⟨true,12261083857⟩,⟨true,12217003858⟩⟩, ⟨⟨false,1257480452⟩,⟨false,1263037537⟩⟩,
        ⟨⟨true,132025062⟩,⟨true,131335953⟩⟩, ⟨⟨false,13919742⟩,⟨false,14004740⟩⟩,
        ⟨⟨true,1499596⟩,⟨true,1488701⟩⟩, ⟨⟨false,160462⟩,⟨false,162349⟩⟩,
        ⟨⟨true,17930⟩,⟨true,17109⟩⟩, ⟨⟨false,1654⟩,⟨false,2351⟩⟩, ⟨⟨true,551⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14320077650699⟩,⟨false,14334084146803⟩⟩,
        ⟨⟨true,1264181389832⟩,⟨true,1261722398620⟩⟩,
        ⟨⟨false,122767325044⟩,⟨false,123107536194⟩⟩,
        ⟨⟨true,12327184693⟩,⟨true,12282957471⟩⟩, ⟨⟨false,1264471011⟩,⟨false,1270049581⟩⟩,
        ⟨⟨true,132775801⟩,⟨true,132083766⟩⟩, ⟨⟨false,14000463⟩,⟨false,14085854⟩⟩,
        ⟨⟨true,1508417⟩,⟨true,1497465⟩⟩, ⟨⟨false,161421⟩,⟨false,163317⟩⟩,
        ⟨⟨true,18036⟩,⟨true,17215⟩⟩, ⟨⟨false,1666⟩,⟨false,2363⟩⟩, ⟨⟨true,551⟩,⟨false,131⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14323984708384⟩,⟨false,14337995800064⟩⟩, [
        ⟨⟨false,14262644744552⟩,⟨false,14276678461194⟩⟩,
        ⟨⟨true,1257669647764⟩,⟨true,1255213166315⟩⟩,
        ⟨⟨false,122171951396⟩,⟨false,122511384356⟩⟩,
        ⟨⟨true,12257599857⟩,⟨true,12213507782⟩⟩, ⟨⟨false,1257817698⟩,⟨false,1263376250⟩⟩,
        ⟨⟨true,131992368⟩,⟨true,131303050⟩⟩, ⟨⟨false,13922898⟩,⟨false,14007964⟩⟩,
        ⟨⟨true,1499311⟩,⟨true,1488365⟩⟩, ⟨⟨false,160468⟩,⟨false,162404⟩⟩,
        ⟨⟨true,17946⟩,⟨true,17077⟩⟩, ⟨⟨false,1638⟩,⟨false,2383⟩⟩, ⟨⟨true,567⟩,⟨false,163⟩⟩], [
        ⟨⟨false,14323984708384⟩,⟨false,14337995800064⟩⟩,
        ⟨⟨true,1263805515642⟩,⟨true,1261345809418⟩⟩,
        ⟨⟨false,122803560641⟩,⟨false,123143867689⟩⟩,
        ⟨⟨true,12323684271⟩,⟨true,12279444941⟩⟩, ⟨⟨false,1264809853⟩,⟨false,1270389895⟩⟩,
        ⟨⟨true,132742952⟩,⟨true,132050706⟩⟩, ⟨⟨false,14003635⟩,⟨false,14089092⟩⟩,
        ⟨⟨true,1508129⟩,⟨true,1497128⟩⟩, ⟨⟨false,161428⟩,⟨false,163372⟩⟩,
        ⟨⟨true,18052⟩,⟨true,17183⟩⟩, ⟨⟨false,1650⟩,⟨false,2395⟩⟩, ⟨⟨true,567⟩,⟨false,163⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14326167512476⟩,⟨false,14340181576737⟩⟩, [
        ⟨⟨false,14264813956537⟩,⟨false,14278850647785⟩⟩,
        ⟨⟨true,1257427556545⟩,⟨true,1254970582373⟩⟩,
        ⟨⟨false,122199011635⟩,⟨false,122538517998⟩⟩,
        ⟨⟨true,12254570465⟩,⟨true,12210467989⟩⟩, ⟨⟨false,1258157353⟩,⟨false,1263717353⟩⟩,
        ⟨⟨true,131954246⟩,⟨true,131264692⟩⟩, ⟨⟨false,13927164⟩,⟨false,14012303⟩⟩,
        ⟨⟨true,1498852⟩,⟨true,1487855⟩⟩, ⟨⟨false,160499⟩,⟨false,162483⟩⟩,
        ⟨⟨true,17962⟩,⟨true,17045⟩⟩, ⟨⟨false,1622⟩,⟨false,2415⟩⟩, ⟨⟨true,583⟩,⟨false,195⟩⟩], [
        ⟨⟨false,14326167512476⟩,⟨false,14340181576737⟩⟩,
        ⟨⟨true,1263561902750⟩,⟨true,1261101702982⟩⟩,
        ⟨⟨false,122830791503⟩,⟨false,123171172164⟩⟩,
        ⟨⟨true,12320635718⟩,⟨true,12276385951⟩⟩, ⟨⟨false,1265151663⟩,⟨false,1270733158⟩⟩,
        ⟨⟨true,132704585⟩,⟨true,132012106⟩⟩, ⟨⟨false,14007930⟩,⟨false,14093458⟩⟩,
        ⟨⟨true,1507666⟩,⟨true,1496615⟩⟩, ⟨⟨false,161459⟩,⟨false,163451⟩⟩,
        ⟨⟨true,18068⟩,⟨true,17151⟩⟩, ⟨⟨false,1634⟩,⟨false,2427⟩⟩, ⟨⟨true,583⟩,⟨false,195⟩⟩,
        ⟨⟨true,247⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,117804817262⟩,⟨true,107987749156⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,117804817262⟩,⟨true,107987749156⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z50B0
