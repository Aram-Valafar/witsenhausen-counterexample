import Discharge.CalEarly.P3Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z19B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z19D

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

private def midA : Iv := ⟨⟨false,22411966518635⟩,⟨false,22414005742487⟩⟩
private def halfA : Iv := ⟨⟨false,4006647840711⟩,⟨false,4006711200688⟩⟩
private def midB : Iv := ⟨⟨false,30595334793881⟩,⟨false,30596386085796⟩⟩
private def halfB : Iv := ⟨⟨false,4175669142620⟩,⟨false,4176720434535⟩⟩
private def midDiff : Iv := ⟨⟨true,8183368275249⟩,⟨true,8182380343306⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133668679463⟩,⟨true,4133616402824⟩⟩,
    ⟨⟨false,131925013309⟩,⟨false,131925941532⟩⟩, ⟨⟨false,1167588286⟩,⟨false,1167679197⟩⟩,
    ⟨⟨true,13628681⟩,⟨true,13628548⟩⟩, ⟨⟨true,1036255⟩,⟨true,1036163⟩⟩,
    ⟨⟨false,10991⟩,⟨false,10996⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133613543389⟩,⟨false,4133671574840⟩⟩,
    ⟨⟨false,132898660943⟩,⟨false,132934686204⟩⟩, ⟨⟨false,1475939409⟩,⟨false,1476612021⟩⟩,
    ⟨⟨true,12808288⟩,⟨true,12795449⟩⟩, ⟨⟨true,1345212⟩,⟨true,1343923⟩⟩,
    ⟨⟨false,6059⟩,⟨false,6083⟩⟩, ⟨⟨false,2101⟩,⟨false,2109⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1770105476449⟩,⟨false,1770684882713⟩⟩, [
        ⟨⟨false,1759014630198⟩,⟨false,1759599265728⟩⟩,
        ⟨⟨true,197152633797⟩,⟨true,196996752958⟩⟩,
        ⟨⟨false,22092569296⟩,⟨false,22120415050⟩⟩, ⟨⟨true,2485312252⟩,⟨true,2480995691⟩⟩,
        ⟨⟨false,278992524⟩,⟨false,279614616⟩⟩, ⟨⟨true,31500937⟩,⟨true,31415143⟩⟩,
        ⟨⟨false,3542062⟩,⟨false,3553581⟩⟩, ⟨⟨true,401415⟩,⟨true,399876⟩⟩,
        ⟨⟨false,45189⟩,⟨false,45416⟩⟩, ⟨⟨true,5166⟩,⟨true,5092⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1770105476449⟩,⟨false,1770684882713⟩⟩,
        ⟨⟨true,198398156148⟩,⟨true,198242265017⟩⟩,
        ⟨⟨false,22232630545⟩,⟨false,22260546081⟩⟩, ⟨⟨true,2501099322⟩,⟨true,2496767012⟩⟩,
        ⟨⟨false,280770769⟩,⟨false,281395541⟩⟩, ⟨⟨true,31702108⟩,⟨true,31615902⟩⟩,
        ⟨⟨false,3564760⟩,⟨false,3576328⟩⟩, ⟨⟨true,403989⟩,⟨true,402442⟩⟩,
        ⟨⟨false,45478⟩,⟨false,45706⟩⟩, ⟨⟨true,5199⟩,⟨true,5126⟩⟩,
        ⟨⟨false,557⟩,⟨false,613⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3064390958496⟩,⟨false,3065344917839⟩⟩, [
        ⟨⟨false,3047147936026⟩,⟨false,3048110950453⟩⟩,
        ⟨⟨true,322822683299⟩,⟨true,322563774342⟩⟩,
        ⟨⟨false,34355274331⟩,⟨false,34399804869⟩⟩, ⟨⟨true,3687341915⟩,⟨true,3680728802⟩⟩,
        ⟨⟨false,396579931⟩,⟨false,397493832⟩⟩, ⟨⟨true,43081564⟩,⟨true,42960386⟩⟩,
        ⟨⟨false,4677581⟩,⟨false,4693284⟩⟩, ⟨⟨true,513785⟩,⟨true,511734⟩⟩,
        ⟨⟨false,56209⟩,⟨false,56531⟩⟩, ⟨⟨true,6286⟩,⟨true,6160⟩⟩,
        ⟨⟨false,640⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3064390958496⟩,⟨false,3065344917839⟩⟩,
        ⟨⟨true,324670073529⟩,⟨true,324411194874⟩⟩,
        ⟨⟨false,34554329874⟩,⟨false,34598959706⟩⟩, ⟨⟨true,3708927613⟩,⟨true,3702292491⟩⟩,
        ⟨⟨false,398927889⟩,⟨false,399845423⟩⟩, ⟨⟨true,43338994⟩,⟨true,43217274⟩⟩,
        ⟨⟨false,4705819⟩,⟨false,4721585⟩⟩, ⟨⟨true,516908⟩,⟨true,514846⟩⟩,
        ⟨⟨false,56552⟩,⟨false,56875⟩⟩, ⟨⟨true,6326⟩,⟨true,6199⟩⟩,
        ⟨⟨false,641⟩,⟨false,748⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4002944529369⟩,⟨false,4004134532816⟩⟩, [
        ⟨⟨false,3982470137890⟩,⟨false,3983671818843⟩⟩,
        ⟨⟨true,400426471884⟩,⟨true,400099778806⟩⟩,
        ⟨⟨false,40799280214⟩,⟨false,40853550375⟩⟩, ⟨⟨true,4225418199⟩,⟨true,4217641608⟩⟩,
        ⟨⟨false,441426452⟩,⟨false,442467791⟩⟩, ⟨⟨true,46849856⟩,⟨true,46715372⟩⟩,
        ⟨⟨false,4992723⟩,⟨false,5009791⟩⟩, ⟨⟨true,540444⟩,⟨true,538232⟩⟩,
        ⟨⟨false,58422⟩,⟨false,58802⟩⟩, ⟨⟨true,6499⟩,⟨true,6323⟩⟩,
        ⟨⟨false,631⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4002944529369⟩,⟨false,4004134532816⟩⟩,
        ⟨⟨true,402543059276⟩,⟨true,402216437989⟩⟩,
        ⟨⟨false,41020824521⟩,⟨false,41075205702⟩⟩, ⟨⟨true,4248889185⟩,⟨true,4241088293⟩⟩,
        ⟨⟨false,443932453⟩,⟨false,444977727⟩⟩, ⟨⟨true,47120618⟩,⟨true,46985556⟩⟩,
        ⟨⟨false,5022078⟩,⟨false,5039218⟩⟩, ⟨⟨true,543663⟩,⟨true,541437⟩⟩,
        ⟨⟨false,58772⟩,⟨false,59156⟩⟩, ⟨⟨true,6541⟩,⟨true,6363⟩⟩,
        ⟨⟨false,632⟩,⟨false,789⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4677917069755⟩,⟨false,4679251282651⟩⟩, [
        ⟨⟨false,4655864422208⟩,⟨false,4657211995092⟩⟩,
        ⟨⟨true,446427723522⟩,⟨true,446056507805⟩⟩,
        ⟨⟨false,43947615821⟩,⟨false,44007385862⟩⟩, ⟨⟨true,4442458765⟩,⟨true,4434129838⟩⟩,
        ⟨⟨false,456367162⟩,⟨false,457459064⟩⟩, ⟨⟨true,47889047⟩,⟨true,47750140⟩⟩,
        ⟨⟨false,5064622⟩,⟨false,5082092⟩⟩, ⟨⟨true,545512⟩,⟨true,543223⟩⟩,
        ⟨⟨false,58749⟩,⟨false,59178⟩⟩, ⟨⟨true,6548⟩,⟨true,6323⟩⟩,
        ⟨⟨false,615⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4677917069755⟩,⟨false,4679251282651⟩⟩,
        ⟨⟨true,448652808814⟩,⟨true,448281692809⟩⟩,
        ⟨⟨false,44176649981⟩,⟨false,44236535351⟩⟩, ⟨⟨true,4466449242⟩,⟨true,4458095271⟩⟩,
        ⟨⟨false,458909217⟩,⟨false,460005133⟩⟩, ⟨⟨true,48162329⟩,⟨true,48022837⟩⟩,
        ⟨⟨false,5094152⟩,⟨false,5111695⟩⟩, ⟨⟨true,548739⟩,⟨true,546443⟩⟩,
        ⟨⟨false,59099⟩,⟨false,59532⟩⟩, ⟨⟨true,6590⟩,⟨true,6363⟩⟩,
        ⟨⟨false,616⟩,⟨false,821⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5159322732873⟩,⟨false,5160741602671⟩⟩, [
        ⟨⟨false,5136575389955⟩,⟨false,5138008616670⟩⟩,
        ⟨⟨true,472187743870⟩,⟨true,471787262172⟩⟩,
        ⟨⟨false,45333503264⟩,⟨false,45396234354⟩⟩, ⟨⟨true,4517796327⟩,⟨true,4509228864⟩⟩,
        ⟨⟨false,460460507⟩,⟨false,461569864⟩⟩, ⟨⟨true,48114636⟩,⟨true,47974496⟩⟩,
        ⟨⟨false,5076968⟩,⟨false,5094555⟩⟩, ⟨⟨true,546225⟩,⟨true,543885⟩⟩,
        ⟨⟨false,58763⟩,⟨false,59240⟩⟩, ⟨⟨true,6580⟩,⟨true,6307⟩⟩,
        ⟨⟨false,599⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5159322732873⟩,⟨false,5160741602671⟩⟩,
        ⟨⟨true,474450459174⟩,⟨true,474050091657⟩⟩,
        ⟨⟨false,45564589285⟩,⟨false,45627437155⟩⟩, ⟨⟨true,4541899482⟩,⟨true,4533306765⟩⟩,
        ⟨⟨false,463008761⟩,⟨false,464122147⟩⟩, ⟨⟨true,48388264⟩,⟨true,48247534⟩⟩,
        ⟨⟨false,5106517⟩,⟨false,5124174⟩⟩, ⟨⟨true,549453⟩,⟨true,547106⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59594⟩⟩, ⟨⟨true,6622⟩,⟨true,6347⟩⟩,
        ⟨⟨false,600⟩,⟨false,853⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5499836233496⟩,⟨false,5501302128697⟩⟩, [
        ⟨⟨false,5476829777499⟩,⟨false,5478310558232⟩⟩,
        ⟨⟨true,485387914536⟩,⟨true,484968118298⟩⟩,
        ⟨⟨false,45850256229⟩,⟨false,45914464634⟩⟩, ⟨⟨true,4538376144⟩,⟨true,4529720129⟩⟩,
        ⟨⟨false,461281793⟩,⟨false,462395985⟩⟩, ⟨⟨true,48148146⟩,⟨true,48007728⟩⟩,
        ⟨⟨false,5078304⟩,⟨false,5095949⟩⟩, ⟨⟨true,546304⟩,⟨true,543916⟩⟩,
        ⟨⟨false,58747⟩,⟨false,59272⟩⟩, ⟨⟨true,6612⟩,⟨true,6291⟩⟩,
        ⟨⟨false,583⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5499836233496⟩,⟨false,5501302128697⟩⟩,
        ⟨⟨true,487660898973⟩,⟨true,487241222507⟩⟩,
        ⟨⟨false,46081754058⟩,⟨false,46146079665⟩⟩, ⟨⟨true,4562496016⟩,⟨true,4553814697⟩⟩,
        ⟨⟨false,463830725⟩,⟨false,464948953⟩⟩, ⟨⟨true,48421803⟩,⟨true,48280794⟩⟩,
        ⟨⟨false,5107853⟩,⟨false,5125568⟩⟩, ⟨⟨true,549532⟩,⟨true,547137⟩⟩,
        ⟨⟨false,59097⟩,⟨false,59626⟩⟩, ⟨⟨true,6654⟩,⟨true,6331⟩⟩,
        ⟨⟨false,584⟩,⟨false,885⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5738702887361⟩,⟨false,5740192763828⟩⟩, [
        ⟨⟨false,5715625868944⟩,⟨false,5717130860711⟩⟩,
        ⟨⟨true,491103729088⟩,⟨true,490671091443⟩⟩,
        ⟨⟨false,45990809865⟩,⟨false,46055654687⟩⟩, ⟨⟨true,4541963152⟩,⟨true,4533282425⟩⟩,
        ⟨⟨false,461374275⟩,⟨false,462489373⟩⟩, ⟨⟨true,48150647⟩,⟨true,48010161⟩⟩,
        ⟨⟨false,5078346⟩,⟨false,5096040⟩⟩, ⟨⟨true,546336⟩,⟨true,543900⟩⟩,
        ⟨⟨false,58731⟩,⟨false,59304⟩⟩, ⟨⟨true,6644⟩,⟨true,6275⟩⟩,
        ⟨⟨false,567⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5738702887361⟩,⟨false,5740192763828⟩⟩,
        ⟨⟨true,493378500523⟩,⟨true,492945983910⟩⟩,
        ⟨⟨false,46222354122⟩,⟨false,46287316240⟩⟩, ⟨⟨true,4566084262⟩,⟨true,4557378222⟩⟩,
        ⟨⟨false,463923239⟩,⟨false,465042376⟩⟩, ⟨⟨true,48424306⟩,⟨true,48283227⟩⟩,
        ⟨⟨false,5107895⟩,⟨false,5125659⟩⟩, ⟨⟨true,549564⟩,⟨true,547121⟩⟩,
        ⟨⟨false,59081⟩,⟨false,59658⟩⟩, ⟨⟨true,6686⟩,⟨true,6315⟩⟩,
        ⟨⟨false,568⟩,⟨false,917⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5904881360917⟩,⟨false,5906381662958⟩⟩, [
        ⟨⟨false,5881796073773⟩,⟨false,5883311545051⟩⟩,
        ⟨⟨true,492601040386⟩,⟨true,492159775503⟩⟩,
        ⟨⟨false,46007202998⟩,⟨false,46072227345⟩⟩, ⟨⟨true,4542166336⟩,⟨true,4533482309⟩⟩,
        ⟨⟨false,461376840⟩,⟨false,462492033⟩⟩, ⟨⟨true,48150710⟩,⟨true,48010175⟩⟩,
        ⟨⟨false,5078330⟩,⟨false,5096072⟩⟩, ⟨⟨true,546368⟩,⟨true,543884⟩⟩,
        ⟨⟨false,58715⟩,⟨false,59336⟩⟩, ⟨⟨true,6676⟩,⟨true,6259⟩⟩,
        ⟨⟨false,551⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5904881360917⟩,⟨false,5906381662958⟩⟩,
        ⟨⟨true,494875912593⟩,⟨true,494434768735⟩⟩,
        ⟨⟨false,46238748557⟩,⟨false,46303890205⟩⟩, ⟨⟨true,4566287461⟩,⟨true,4557578124⟩⟩,
        ⟨⟨false,463925805⟩,⟨false,465045036⟩⟩, ⟨⟨true,48424369⟩,⟨true,48283241⟩⟩,
        ⟨⟨false,5107879⟩,⟨false,5125691⟩⟩, ⟨⟨true,549596⟩,⟨true,547105⟩⟩,
        ⟨⟨false,59065⟩,⟨false,59690⟩⟩, ⟨⟨true,6718⟩,⟨true,6299⟩⟩,
        ⟨⟨false,552⟩,⟨false,949⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6019533976207⟩,⟨false,6021041429295⟩⟩, [
        ⟨⟨false,5996445539589⟩,⟨false,5997968189555⟩⟩,
        ⟨⟨true,491915404682⟩,⟨true,491468257642⟩⟩,
        ⟨⟨false,46013434336⟩,⟨false,46078538323⟩⟩, ⟨⟨true,4542102407⟩,⟨true,4533417165⟩⟩,
        ⟨⟨false,461377527⟩,⟨false,462492777⟩⟩, ⟨⟨true,48150723⟩,⟨true,48010140⟩⟩,
        ⟨⟨false,5078314⟩,⟨false,5096104⟩⟩, ⟨⟨true,546385⟩,⟨true,543853⟩⟩,
        ⟨⟨false,58699⟩,⟨false,59368⟩⟩, ⟨⟨true,6693⟩,⟨true,6228⟩⟩,
        ⟨⟨false,535⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6019533976207⟩,⟨false,6021041429295⟩⟩,
        ⟨⟨true,494190244477⟩,⟨true,493743218748⟩⟩,
        ⟨⟨false,46244980253⟩,⟨false,46310201539⟩⟩, ⟨⟨true,4566223530⟩,⟨true,4557512976⟩⟩,
        ⟨⟨false,463926492⟩,⟨false,465045781⟩⟩, ⟨⟨true,48424382⟩,⟨true,48283206⟩⟩,
        ⟨⟨false,5107863⟩,⟨false,5125723⟩⟩, ⟨⟨true,549613⟩,⟨true,547074⟩⟩,
        ⟨⟨false,59049⟩,⟨false,59722⟩⟩, ⟨⟨true,6735⟩,⟨true,6268⟩⟩,
        ⟨⟨false,536⟩,⟨false,981⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6097982003654⟩,⟨false,6099497643199⟩⟩, [
        ⟨⟨false,6074875391733⟩,⟨false,6076406305922⟩⟩,
        ⟨⟨true,490265451622⟩,⟨true,489814228769⟩⟩,
        ⟨⟨false,46049620940⟩,⟨false,46114887662⟩⟩, ⟨⟨true,4541278443⟩,⟨true,4532587501⟩⟩,
        ⟨⟨false,461396903⟩,⟨false,462512361⟩⟩, ⟨⟨true,48150278⟩,⟨true,48009642⟩⟩,
        ⟨⟨false,5078304⟩,⟨false,5096142⟩⟩, ⟨⟨true,546401⟩,⟨true,543821⟩⟩,
        ⟨⟨false,58683⟩,⟨false,59400⟩⟩, ⟨⟨true,6709⟩,⟨true,6196⟩⟩,
        ⟨⟨false,519⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6097982003654⟩,⟨false,6099497643199⟩⟩,
        ⟨⟨true,492539877430⟩,⟨true,492088776931⟩⟩,
        ⟨⟨false,46281176597⟩,⟨false,46346560621⟩⟩, ⟨⟨true,4565399330⟩,⟨true,4556683074⟩⟩,
        ⟨⟨false,463945874⟩,⟨false,465065372⟩⟩, ⟨⟨true,48423937⟩,⟨true,48282708⟩⟩,
        ⟨⟨false,5107853⟩,⟨false,5125761⟩⟩, ⟨⟨true,549629⟩,⟨true,547042⟩⟩,
        ⟨⟨false,59033⟩,⟨false,59754⟩⟩, ⟨⟨true,6751⟩,⟨true,6236⟩⟩,
        ⟨⟨false,520⟩,⟨false,1013⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6151214652812⟩,⟨false,6152738098904⟩⟩, [
        ⟨⟨false,6128072651146⟩,⟨false,6129611462547⟩⟩,
        ⟨⟨true,488341837800⟩,⟨true,487887753048⟩⟩,
        ⟨⟨false,46120187045⟩,⟨false,46185649591⟩⟩, ⟨⟨true,4538653328⟩,⟨true,4529951697⟩⟩,
        ⟨⟨false,461495848⟩,⟨false,462611897⟩⟩, ⟨⟨true,48146519⟩,⟨true,48005814⟩⟩,
        ⟨⟨false,5078425⟩,⟨false,5096312⟩⟩, ⟨⟨true,546417⟩,⟨true,543789⟩⟩,
        ⟨⟨false,58667⟩,⟨false,59432⟩⟩, ⟨⟨true,6725⟩,⟨true,6164⟩⟩,
        ⟨⟨false,503⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6151214652812⟩,⟨false,6152738098904⟩⟩,
        ⟨⟨true,490614947075⟩,⟨true,490160986341⟩⟩,
        ⟨⟨false,46351792346⟩,⟨false,46417372184⟩⟩, ⟨⟨true,4562772321⟩,⟨true,4554045372⟩⟩,
        ⟨⟨false,464044893⟩,⟨false,465164981⟩⟩, ⟨⟨true,48420177⟩,⟨true,48278877⟩⟩,
        ⟨⟨false,5107974⟩,⟨false,5125931⟩⟩, ⟨⟨true,549645⟩,⟨true,547010⟩⟩,
        ⟨⟨false,59017⟩,⟨false,59786⟩⟩, ⟨⟨true,6767⟩,⟨true,6204⟩⟩,
        ⟨⟨false,504⟩,⟨false,1045⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6187038491478⟩,⟨false,6188568717385⟩⟩, [
        ⟨⟨false,6163848862404⟩,⟨false,6165394537537⟩⟩,
        ⟨⟨true,486504810322⟩,⟨true,486048692981⟩⟩,
        ⟨⟨false,46215195395⟩,⟨false,46280852942⟩⟩, ⟨⟨true,4533704282⟩,⟨true,4524988086⟩⟩,
        ⟨⟨false,461755441⟩,⟨false,462872526⟩⟩, ⟨⟨true,48132831⟩,⟨true,47992013⟩⟩,
        ⟨⟨false,5079130⟩,⟨false,5097068⟩⟩, ⟨⟨true,546402⟩,⟨true,543726⟩⟩,
        ⟨⟨false,58651⟩,⟨false,59464⟩⟩, ⟨⟨true,6741⟩,⟨true,6132⟩⟩,
        ⟨⟨false,487⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6187038491478⟩,⟨false,6188568717385⟩⟩,
        ⟨⟨true,488775438751⟩,⟨true,488319447355⟩⟩,
        ⟨⟨false,46446930840⟩,⟨false,46512705688⟩⟩, ⟨⟨true,4557816401⟩,⟨true,4549074879⟩⟩,
        ⟨⟨false,464304854⟩,⟨false,465425974⟩⟩, ⟨⟨true,48406473⟩,⟨true,48265056⟩⟩,
        ⟨⟨false,5108681⟩,⟨false,5126689⟩⟩, ⟨⟨true,549630⟩,⟨true,546947⟩⟩,
        ⟨⟨false,59001⟩,⟨false,59818⟩⟩, ⟨⟨true,6783⟩,⟨true,6172⟩⟩,
        ⟨⟨false,488⟩,⟨false,1077⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6210947642157⟩,⟨false,6212483419057⟩⟩, [
        ⟨⟨false,6187704739730⟩,⟨false,6189256034643⟩⟩,
        ⟨⟨true,484916014622⟩,⟨true,484458441277⟩⟩,
        ⟨⟨false,46321464316⟩,⟨false,46387298517⟩⟩, ⟨⟨true,4526565489⟩,⟨true,4517832338⟩⟩,
        ⟨⟨false,462237044⟩,⟨false,463355639⟩⟩, ⟨⟨true,48100226⟩,⟨true,47959237⟩⟩,
        ⟨⟨false,5081326⟩,⟨false,5099321⟩⟩, ⟨⟨true,546275⟩,⟨true,543550⟩⟩,
        ⟨⟨false,58637⟩,⟨false,59498⟩⟩, ⟨⟨true,6757⟩,⟨true,6100⟩⟩,
        ⟨⟨false,471⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6210947642157⟩,⟨false,6212483419057⟩⟩,
        ⟨⟨true,487183064419⟩,⟨true,486725618841⟩⟩,
        ⟨⟨false,46553441201⟩,⟨false,46619392739⟩⟩, ⟨⟨true,4550661249⟩,⟨true,4541902761⟩⟩,
        ⟨⟨false,464787569⟩,⟨false,465910204⟩⟩, ⟨⟨true,48373792⟩,⟨true,48232204⟩⟩,
        ⟨⟨false,5110883⟩,⟨false,5128947⟩⟩, ⟨⟨true,549503⟩,⟨true,546771⟩⟩,
        ⟨⟨false,58987⟩,⟨false,59852⟩⟩, ⟨⟨true,6799⟩,⟨true,6140⟩⟩,
        ⟨⟨false,472⟩,⟨false,1109⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6226773022799⟩,⟨false,6228313157961⟩⟩, [
        ⟨⟨false,6203476898788⟩,⟨false,6205032603789⟩⟩,
        ⟨⟨true,483624037525⟩,⟨true,483165406505⟩⟩,
        ⟨⟨false,46427598895⟩,⟨false,46493584534⟩⟩, ⟨⟨true,4517821404⟩,⟨true,4509070578⟩⟩,
        ⟨⟨false,462959507⟩,⟨false,464080003⟩⟩, ⟨⟨true,48040383⟩,⟨true,47899161⟩⟩,
        ⟨⟨false,5086278⟩,⟨false,5104338⟩⟩, ⟨⟨true,545884⟩,⟨true,543109⟩⟩,
        ⟨⟨false,58648⟩,⟨false,59557⟩⟩, ⟨⟨true,6773⟩,⟨true,6068⟩⟩,
        ⟨⟨false,455⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6226773022799⟩,⟨false,6228313157961⟩⟩,
        ⟨⟨true,485886702521⟩,⟨true,485428200943⟩⟩,
        ⟨⟨false,46659938067⟩,⟨false,46726041128⟩⟩, ⟨⟨true,4541887142⟩,⟨true,4533110957⟩⟩,
        ⟨⟨false,465512527⟩,⟨false,466637064⟩⟩, ⟨⟨true,48313742⟩,⟨true,48171917⟩⟩,
        ⟨⟨false,5115852⟩,⟨false,5133982⟩⟩, ⟨⟨true,549110⟩,⟨true,546330⟩⟩,
        ⟨⟨false,58998⟩,⟨false,59911⟩⟩, ⟨⟨true,6815⟩,⟨true,6108⟩⟩,
        ⟨⟨false,456⟩,⟨false,1141⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6237161267398⟩,⟨false,6238704715732⟩⟩, [
        ⟨⟨false,6213815942640⟩,⟨false,6215374997252⟩⟩,
        ⟨⟨true,482618126974⟩,⟨true,482158713544⟩⟩,
        ⟨⟨false,46525666254⟩,⟨false,46591777080⟩⟩, ⟨⟨true,4508241003⟩,⟨true,4499473070⟩⟩,
        ⟨⟨false,463897367⟩,⟨false,465020013⟩⟩, ⟨⟨true,47948403⟩,⟨true,47806884⟩⟩,
        ⟨⟨false,5095298⟩,⟨false,5113435⟩⟩, ⟨⟨true,545015⟩,⟨true,542191⟩⟩,
        ⟨⟨false,58711⟩,⟨false,59669⟩⟩, ⟨⟨true,6789⟩,⟨true,6036⟩⟩,
        ⟨⟨false,439⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6237161267398⟩,⟨false,6238704715732⟩⟩,
        ⟨⟨true,484875985343⟩,⟨true,484416702585⟩⟩,
        ⟨⟨false,46758475964⟩,⟨false,46824704341⟩⟩, ⟨⟨true,4532260581⟩,⟨true,4523467255⟩⟩,
        ⟨⟨false,466454921⟩,⟨false,467581618⟩⟩, ⟨⟨true,48221318⟩,⟨true,48079193⟩⟩,
        ⟨⟨false,5124917⟩,⟨false,5143121⟩⟩, ⟨⟨true,548239⟩,⟨true,545407⟩⟩,
        ⟨⟨false,59062⟩,⟨false,60024⟩⟩, ⟨⟨true,6831⟩,⟨true,6076⟩⟩,
        ⟨⟨false,440⟩,⟨false,1173⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6243924092473⟩,⟨false,6245469994247⟩⟩, [
        ⟨⟨false,6220535828013⟩,⟨false,6222097360009⟩⟩,
        ⟨⟨true,481860583450⟩,⟨true,481400593714⟩⟩,
        ⟨⟨false,46611196672⟩,⟨false,46677408191⟩⟩, ⟨⟨true,4498569355⟩,⟨true,4489785714⟩⟩,
        ⟨⟨false,464992705⟩,⟨false,466117646⟩⟩, ⟨⟨true,47824177⟩,⟨true,47682308⟩⟩,
        ⟨⟨false,5109389⟩,⟨false,5127616⟩⟩, ⟨⟨true,543435⟩,⟨true,540553⟩⟩,
        ⟨⟨false,58872⟩,⟨false,59878⟩⟩, ⟨⟨true,6792⟩,⟨true,5991⟩⟩,
        ⟨⟨false,423⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6243924092473⟩,⟨false,6245469994247⟩⟩,
        ⟨⟨true,484113586138⟩,⟨true,483653727769⟩⟩,
        ⟨⟨false,46844556307⟩,⟨false,46910885555⟩⟩, ⟨⟨true,4522526552⟩,⟨true,4513717473⟩⟩,
        ⟨⟨false,467557348⟩,⟨false,468686344⟩⟩, ⟨⟨true,48096287⟩,⟨true,47953807⟩⟩,
        ⟨⟨false,5139100⟩,⟨false,5157394⟩⟩, ⟨⟨true,546646⟩,⟨true,543762⟩⟩,
        ⟨⟨false,59223⟩,⟨false,60234⟩⟩, ⟨⟨true,6834⟩,⟨true,6031⟩⟩,
        ⟨⟨false,424⟩,⟨false,1205⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5658261204036⟩,⟨false,5665095059493⟩⟩, [
        ⟨⟨false,5622254267797⟩,⟨false,5629094993694⟩⟩,
        ⟨⟨true,635652517661⟩,⟨true,634381216503⟩⟩,
        ⟨⟨false,71675987369⟩,⟨false,71876811145⟩⟩, ⟨⟨true,8138415366⟩,⟨true,8109138687⟩⟩,
        ⟨⟨false,918642941⟩,⟨false,922712200⟩⟩, ⟨⟨true,104751593⟩,⟨true,104203467⟩⟩,
        ⟨⟨false,11835109⟩,⟨false,11907356⟩⟩, ⟨⟨true,1355268⟩,⟨true,1345873⟩⟩,
        ⟨⟨false,153226⟩,⟨false,154460⟩⟩, ⟨⟨true,17642⟩,⟨true,17452⟩⟩,
        ⟨⟨false,1969⟩,⟨false,2039⟩⟩, ⟨⟨true,257⟩,⟨true,202⟩⟩], [
        ⟨⟨false,5658261204036⟩,⟨false,5665095059493⟩⟩,
        ⟨⟨true,639728742957⟩,⟨true,638454932423⟩⟩,
        ⟨⟨false,72137481625⟩,⟨false,72338966863⟩⟩, ⟨⟨true,8190882370⟩,⟨true,8161487321⟩⟩,
        ⟨⟨false,924588591⟩,⟨false,928676291⟩⟩, ⟨⟨true,105430406⟩,⟨true,104879614⟩⟩,
        ⟨⟨false,11912098⟩,⟨false,11984710⟩⟩, ⟨⟨true,1364095⟩,⟨true,1354650⟩⟩,
        ⟨⟨false,154228⟩,⟨false,155472⟩⟩, ⟨⟨true,17756⟩,⟨true,17563⟩⟩,
        ⟨⟨false,1980⟩,⟨false,2052⟩⟩, ⟨⟨true,259⟩,⟨true,204⟩⟩, ⟨⟨false,0⟩,⟨false,53⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9212680763607⟩,⟨false,9223279782276⟩⟩, [
        ⟨⟨false,9159471403772⟩,⟨false,9170085090818⟩⟩,
        ⟨⟨true,984154224977⟩,⟨true,982212780552⟩⟩,
        ⟨⟨false,105941188437⟩,⟨false,106237965030⟩⟩,
        ⟨⟨true,11532351035⟩,⟨true,11490604099⟩⟩, ⟨⟨false,1252924834⟩,⟨false,1258528261⟩⟩,
        ⟨⟨true,138036631⟩,⟨true,137306238⟩⟩, ⟨⟨false,15118660⟩,⟨false,15212078⟩⟩,
        ⟨⟨true,1683937⟩,⟨true,1672099⟩⟩, ⟨⟨false,185678⟩,⟨false,187215⟩⟩,
        ⟨⟨true,20929⟩,⟨true,20664⟩⟩, ⟨⟨false,2265⟩,⟨false,2390⟩⟩, ⟨⟨true,316⟩,⟨true,207⟩⟩], [
        ⟨⟨false,9212680763607⟩,⟨false,9223279782276⟩⟩,
        ⟨⟨true,989928821427⟩,⟨true,987984133015⟩⟩,
        ⟨⟨false,106570507476⟩,⟨false,106868169127⟩⟩,
        ⟨⟨true,11601474603⟩,⟨true,11559571978⟩⟩, ⟨⟨false,1260519016⟩,⟨false,1266146114⟩⟩,
        ⟨⟨true,138879917⟩,⟨true,138146177⟩⟩, ⟨⟨false,15211951⟩,⟨false,15305812⟩⟩,
        ⟨⟨true,1694401⟩,⟨true,1682503⟩⟩, ⟨⟨false,186842⟩,⟨false,188393⟩⟩,
        ⟨⟨true,21064⟩,⟨true,20790⟩⟩, ⟨⟨false,2277⟩,⟨false,2405⟩⟩, ⟨⟨true,318⟩,⟨true,209⟩⟩,
        ⟨⟨true,16⟩,⟨false,85⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11425476996456⟩,⟨false,11438091630233⟩⟩, [
        ⟨⟨false,11364487593903⟩,⟨false,11377122796014⟩⟩,
        ⟨⟨true,1169169139395⟩,⟨true,1166881049418⟩⟩,
        ⟨⟨false,121445623550⟩,⟨false,121786678022⟩⟩,
        ⟨⟨true,12842303958⟩,⟨true,12795528995⟩⟩, ⟨⟨false,1363018141⟩,⟨false,1369157669⟩⟩,
        ⟨⟨true,147401834⟩,⟨true,146616442⟩⟩, ⟨⟨false,15907790⟩,⟨false,16006731⟩⟩,
        ⟨⟨true,1751534⟩,⟨true,1739123⟩⟩, ⟨⟨false,191363⟩,⟨false,192998⟩⟩,
        ⟨⟨true,21445⟩,⟨true,21125⟩⟩, ⟨⟨false,2280⟩,⟨false,2458⟩⟩, ⟨⟨true,348⟩,⟨true,191⟩⟩], [
        ⟨⟨false,11425476996456⟩,⟨false,11438091630233⟩⟩,
        ⟨⟨true,1175598700899⟩,⟨true,1173307210905⟩⟩,
        ⟨⟨false,122130187626⟩,⟨false,122472196381⟩⟩,
        ⟨⟨true,12916110124⟩,⟨true,12869168797⟩⟩, ⟨⟨false,1371008329⟩,⟨false,1377172841⟩⟩,
        ⟨⟨true,148278911⟩,⟨true,147490019⟩⟩, ⟨⟨false,16003946⟩,⟨false,16103344⟩⟩,
        ⟨⟨true,1762241⟩,⟨true,1749768⟩⟩, ⟨⟨false,192547⟩,⟨false,194195⟩⟩,
        ⟨⟨true,21582⟩,⟨true,21253⟩⟩, ⟨⟨false,2292⟩,⟨false,2473⟩⟩, ⟨⟨true,350⟩,⟨true,193⟩⟩,
        ⟨⟨true,32⟩,⟨false,117⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12790692434572⟩,⟨false,12804348134884⟩⟩, [
        ⟨⟨false,12726430863707⟩,⟨false,12740110856502⟩⟩,
        ⟨⟨true,1263424792545⟩,⟨true,1260960201649⟩⟩,
        ⟨⟨false,127968468664⟩,⟨false,128329163510⟩⟩,
        ⟨⟨true,13298092655⟩,⟨true,13249423911⟩⟩, ⟨⟨false,1394714368⟩,⟨false,1401023821⟩⟩,
        ⟨⟨true,149637457⟩,⟨true,148837426⟩⟩, ⟨⟨false,16063917⟩,⟨false,16164115⟩⟩,
        ⟨⟨true,1762664⟩,⟨true,1750118⟩⟩, ⟨⟨false,192119⟩,⟨false,193810⟩⟩,
        ⟨⟨true,21526⟩,⟨true,21156⟩⟩, ⟨⟨false,2264⟩,⟨false,2490⟩⟩, ⟨⟨true,380⟩,⟨true,175⟩⟩], [
        ⟨⟨false,12790692434572⟩,⟨false,12804348134884⟩⟩,
        ⟨⟨true,1270082056101⟩,⟨true,1267614059611⟩⟩,
        ⟨⟨false,128668933261⟩,⟨false,129030601667⟩⟩,
        ⟨⟨true,13373015701⟩,⟨true,13324177892⟩⟩, ⟨⟨false,1402782888⟩,⟨false,1409117610⟩⟩,
        ⟨⟨true,150520085⟩,⟨true,149716528⟩⟩, ⟨⟨false,16160467⟩,⟨false,16261121⟩⟩,
        ⟨⟨true,1773401⟩,⟨true,1760791⟩⟩, ⟨⟨false,193304⟩,⟨false,195009⟩⟩,
        ⟨⟨true,21663⟩,⟨true,21284⟩⟩, ⟨⟨false,2276⟩,⟨false,2505⟩⟩, ⟨⟨true,382⟩,⟨true,177⟩⟩,
        ⟨⟨true,48⟩,⟨false,149⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13625426218239⟩,⟨false,13639594709084⟩⟩, [
        ⟨⟨false,13559923518687⟩,⟨false,13574118337360⟩⟩,
        ⟨⟨true,1308788028521⟩,⟨true,1306234818603⟩⟩,
        ⟨⟨false,130442678320⟩,⟨false,130811628294⟩⟩,
        ⟨⟨true,13434747266⟩,⟨true,13385431717⟩⟩, ⟨⟨false,1402233004⟩,⟨false,1408589219⟩⟩,
        ⟨⟨true,150058581⟩,⟨true,149255297⟩⟩, ⟨⟨false,16087248⟩,⟨false,16187691⟩⟩,
        ⟨⟨true,1764014⟩,⟨true,1751404⟩⟩, ⟨⟨false,192168⟩,⟨false,193908⟩⟩,
        ⟨⟨true,21558⟩,⟨true,21140⟩⟩, ⟨⟨false,2248⟩,⟨false,2522⟩⟩, ⟨⟨true,412⟩,⟨true,159⟩⟩], [
        ⟨⟨false,13625426218239⟩,⟨false,13639594709084⟩⟩,
        ⟨⟨true,1315513502710⟩,⟨true,1312956901771⟩⟩,
        ⟨⟨false,131146914488⟩,⟨false,131516842735⟩⟩,
        ⟨⟨true,13509880515⟩,⟨true,13460395324⟩⟩, ⟨⟨false,1410313238⟩,⟨false,1416694768⟩⟩,
        ⟨⟨true,150941872⟩,⟨true,150135058⟩⟩, ⟨⟨false,16183834⟩,⟨false,16284736⟩⟩,
        ⟨⟨true,1774752⟩,⟨true,1762077⟩⟩, ⟨⟨false,193353⟩,⟨false,195107⟩⟩,
        ⟨⟨true,21695⟩,⟨true,21268⟩⟩, ⟨⟨false,2260⟩,⟨false,2537⟩⟩, ⟨⟨true,414⟩,⟨true,161⟩⟩,
        ⟨⟨true,64⟩,⟨false,181⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14131229709096⟩,⟨false,14145633976183⟩⟩, [
        ⟨⟨false,14065327198815⟩,⟨false,14079758749680⟩⟩,
        ⟨⟨true,1328783272219⟩,⟨true,1326185894356⟩⟩,
        ⟨⟨false,131239411664⟩,⟨false,131611568201⟩⟩,
        ⟨⟨true,13467104281⟩,⟨true,13417598870⟩⟩, ⟨⟨false,1403545068⟩,⟨false,1409911611⟩⟩,
        ⟨⟨true,150113158⟩,⟨true,149309309⟩⟩, ⟨⟨false,16089470⟩,⟨false,16189984⟩⟩,
        ⟨⟨true,1764133⟩,⟨true,1751474⟩⟩, ⟨⟨false,192152⟩,⟨false,193940⟩⟩,
        ⟨⟨true,21590⟩,⟨true,21124⟩⟩, ⟨⟨false,2232⟩,⟨false,2554⟩⟩, ⟨⟨true,444⟩,⟨true,143⟩⟩], [
        ⟨⟨false,14131229709096⟩,⟨false,14145633976183⟩⟩,
        ⟨⟨true,1335524880272⟩,⟨true,1332924119221⟩⟩,
        ⟨⟨false,131944306238⟩,⟨false,132317442023⟩⟩,
        ⟨⟨true,13542264736⟩,⟨true,13492589589⟩⟩, ⟨⟨false,1411626429⟩,⟨false,1418018290⟩⟩,
        ⟨⟨true,150996496⟩,⟨true,150189118⟩⟩, ⟨⟨false,16186058⟩,⟨false,16287030⟩⟩,
        ⟨⟨true,1774872⟩,⟨true,1762147⟩⟩, ⟨⟨false,193337⟩,⟨false,195139⟩⟩,
        ⟨⟨true,21727⟩,⟨true,21252⟩⟩, ⟨⟨false,2244⟩,⟨false,2569⟩⟩, ⟨⟨true,446⟩,⟨true,145⟩⟩,
        ⟨⟨true,80⟩,⟨false,213⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14434970195533⟩,⟨false,14449471065134⟩⟩, [
        ⟨⟨false,14368972960710⟩,⟨false,14383501472611⟩⟩,
        ⟨⟨true,1336258865747⟩,⟨true,1333639372667⟩⟩,
        ⟨⟨false,131427929609⟩,⟨false,131801166153⟩⟩,
        ⟨⟨true,13472042520⟩,⟨true,13422494932⟩⟩, ⟨⟨false,1403675149⟩,⟨false,1410043234⟩⟩,
        ⟨⟨true,150116751⟩,⟨true,149312815⟩⟩, ⟨⟨false,16089543⟩,⟨false,16190107⟩⟩,
        ⟨⟨true,1764165⟩,⟨true,1751458⟩⟩, ⟨⟨false,192136⟩,⟨false,193972⟩⟩,
        ⟨⟨true,21622⟩,⟨true,21108⟩⟩, ⟨⟨false,2216⟩,⟨false,2586⟩⟩, ⟨⟨true,476⟩,⟨true,127⟩⟩], [
        ⟨⟨false,14434970195533⟩,⟨false,14449471065134⟩⟩,
        ⟨⟨true,1343002931870⟩,⟨true,1340380057476⟩⟩,
        ⟨⟨false,132132889548⟩,⟨false,132507105485⟩⟩,
        ⟨⟨true,13547204758⟩,⟨true,13497487423⟩⟩, ⟨⟨false,1411756560⟩,⟨false,1418149963⟩⟩,
        ⟨⟨true,151000092⟩,⟨true,150192626⟩⟩, ⟨⟨false,16186131⟩,⟨false,16287153⟩⟩,
        ⟨⟨true,1774904⟩,⟨true,1762131⟩⟩, ⟨⟨false,193321⟩,⟨false,195171⟩⟩,
        ⟨⟨true,21759⟩,⟨true,21236⟩⟩, ⟨⟨false,2228⟩,⟨false,2601⟩⟩, ⟨⟨true,478⟩,⟨true,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,245⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14615733626049⟩,⟨false,14630265228864⟩⟩, [
        ⟨⟨false,14549726406791⟩,⟨false,14564285725899⟩⟩,
        ⟨⟨true,1337993295053⟩,⟨true,1335362473320⟩⟩,
        ⟨⟨false,131447701501⟩,⟨false,131821182394⟩⟩,
        ⟨⟨true,13472296703⟩,⟨true,13422744502⟩⟩, ⟨⟨false,1403678458⟩,⟨false,1410046664⟩⟩,
        ⟨⟨true,150116825⟩,⟨true,149312841⟩⟩, ⟨⟨false,16089527⟩,⟨false,16190139⟩⟩,
        ⟨⟨true,1764197⟩,⟨true,1751442⟩⟩, ⟨⟨false,192120⟩,⟨false,194004⟩⟩,
        ⟨⟨true,21654⟩,⟨true,21092⟩⟩, ⟨⟨false,2200⟩,⟨false,2618⟩⟩, ⟨⟨true,508⟩,⟨true,111⟩⟩], [
        ⟨⟨false,14615733626049⟩,⟨false,14630265228864⟩⟩,
        ⟨⟨true,1344737487106⟩,⟨true,1342103284082⟩⟩,
        ⟨⟨false,132152663117⟩,⟨false,132527123419⟩⟩,
        ⟨⟨true,13547458964⟩,⟨true,13497737017⟩⟩, ⟨⟨false,1411759869⟩,⟨false,1418153393⟩⟩,
        ⟨⟨true,151000166⟩,⟨true,150192652⟩⟩, ⟨⟨false,16186115⟩,⟨false,16287185⟩⟩,
        ⟨⟨true,1774936⟩,⟨true,1762115⟩⟩, ⟨⟨false,193305⟩,⟨false,195203⟩⟩,
        ⟨⟨true,21791⟩,⟨true,21220⟩⟩, ⟨⟨false,2212⟩,⟨false,2633⟩⟩, ⟨⟨true,510⟩,⟨true,113⟩⟩,
        ⟨⟨true,112⟩,⟨false,277⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14722338093432⟩,⟨false,14736886820960⟩⟩, [
        ⟨⟨false,14656328223691⟩,⟨false,14670904696685⟩⟩,
        ⟨⟨true,1337406262465⟩,⟨true,1334768968201⟩⟩,
        ⟨⟨false,131452933278⟩,⟨false,131826493966⟩⟩,
        ⟨⟨true,13472244287⟩,⟨true,13422690915⟩⟩, ⟨⟨false,1403679004⟩,⟨false,1410047271⟩⟩,
        ⟨⟨true,150116838⟩,⟨true,149312806⟩⟩, ⟨⟨false,16089511⟩,⟨false,16190171⟩⟩,
        ⟨⟨true,1764214⟩,⟨true,1751411⟩⟩, ⟨⟨false,192104⟩,⟨false,194036⟩⟩,
        ⟨⟨true,21671⟩,⟨true,21061⟩⟩, ⟨⟨false,2184⟩,⟨false,2650⟩⟩, ⟨⟨true,525⟩,⟨true,80⟩⟩], [
        ⟨⟨false,14722338093432⟩,⟨false,14736886820960⟩⟩,
        ⟨⟨true,1344150427890⟩,⟨true,1341509752588⟩⟩,
        ⟨⟨false,132157895178⟩,⟨false,132532435278⟩⟩,
        ⟨⟨true,13547406543⟩,⟨true,13497683428⟩⟩, ⟨⟨false,1411760415⟩,⟨false,1418154000⟩⟩,
        ⟨⟨true,151000179⟩,⟨true,150192617⟩⟩, ⟨⟨false,16186099⟩,⟨false,16287217⟩⟩,
        ⟨⟨true,1774953⟩,⟨true,1762084⟩⟩, ⟨⟨false,193289⟩,⟨false,195235⟩⟩,
        ⟨⟨true,21808⟩,⟨true,21189⟩⟩, ⟨⟨false,2196⟩,⟨false,2665⟩⟩, ⟨⟨true,527⟩,⟨true,82⟩⟩,
        ⟨⟨true,128⟩,⟨false,309⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14784638485872⟩,⟨false,14799207107784⟩⟩, [
        ⟨⟨false,14718614612024⟩,⟨false,14733211054278⟩⟩,
        ⟨⟨true,1336117555172⟩,⟨true,1333476036714⟩⟩,
        ⟨⟨false,131480781129⟩,⟨false,131854505499⟩⟩,
        ⟨⟨true,13471618282⟩,⟨true,13422059453⟩⟩, ⟨⟨false,1403693555⟩,⟨false,1410062026⟩⟩,
        ⟨⟨true,150116513⟩,⟨true,149312429⟩⟩, ⟨⟨false,16089498⟩,⟨false,16190206⟩⟩,
        ⟨⟨true,1764230⟩,⟨true,1751379⟩⟩, ⟨⟨false,192088⟩,⟨false,194068⟩⟩,
        ⟨⟨true,21687⟩,⟨true,21029⟩⟩, ⟨⟨false,2168⟩,⟨false,2682⟩⟩, ⟨⟨true,541⟩,⟨true,48⟩⟩], [
        ⟨⟨false,14784638485872⟩,⟨false,14799207107784⟩⟩,
        ⟨⟨true,1342861405754⟩,⟨true,1340216507125⟩⟩,
        ⟨⟨false,132185750358⟩,⟨false,132560454144⟩⟩,
        ⟨⟨true,13546780362⟩,⟨true,13497051790⟩⟩, ⟨⟨false,1411774971⟩,⟨false,1418168758⟩⟩,
        ⟨⟨true,150999854⟩,⟨true,150192240⟩⟩, ⟨⟨false,16186086⟩,⟨false,16287252⟩⟩,
        ⟨⟨true,1774969⟩,⟨true,1762052⟩⟩, ⟨⟨false,193273⟩,⟨false,195267⟩⟩,
        ⟨⟨true,21824⟩,⟨true,21157⟩⟩, ⟨⟨false,2180⟩,⟨false,2697⟩⟩, ⟨⟨true,543⟩,⟨true,50⟩⟩,
        ⟨⟨true,144⟩,⟨false,341⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14820720618575⟩,⟨false,14835306655124⟩⟩, [
        ⟨⟨false,14754672997092⟩,⟨false,14769286929397⟩⟩,
        ⟨⟨true,1334821016655⟩,⟨true,1332176623317⟩⟩,
        ⟨⟨false,131528090199⟩,⟨false,131902003205⟩⟩,
        ⟨⟨true,13469866889⟩,⟨true,13420298155⟩⟩, ⟨⟨false,1403759275⟩,⟨false,1410128271⟩⟩,
        ⟨⟨true,150114036⟩,⟨true,149309885⟩⟩, ⟨⟨false,16089571⟩,⟨false,16190329⟩⟩,
        ⟨⟨true,1764246⟩,⟨true,1751347⟩⟩, ⟨⟨false,192072⟩,⟨false,194100⟩⟩,
        ⟨⟨true,21703⟩,⟨true,20997⟩⟩, ⟨⟨false,2152⟩,⟨false,2714⟩⟩, ⟨⟨true,557⟩,⟨true,16⟩⟩], [
        ⟨⟨false,14820720618575⟩,⟨false,14835306655124⟩⟩,
        ⟨⟨true,1341563988168⟩,⟨true,1338916215829⟩⟩,
        ⟨⟨false,132233092429⟩,⟨false,132607984856⟩⟩,
        ⟨⟨true,13545027714⟩,⟨true,13495289234⟩⟩, ⟨⟨false,1411840742⟩,⟨false,1418235050⟩⟩,
        ⟨⟨true,150997375⟩,⟨true,150189692⟩⟩, ⟨⟨false,16186160⟩,⟨false,16287375⟩⟩,
        ⟨⟨true,1774985⟩,⟨true,1762020⟩⟩, ⟨⟨false,193257⟩,⟨false,195299⟩⟩,
        ⟨⟨true,21840⟩,⟨true,21125⟩⟩, ⟨⟨false,2164⟩,⟨false,2729⟩⟩, ⟨⟨true,559⟩,⟨true,18⟩⟩,
        ⟨⟨true,160⟩,⟨false,373⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14841430597374⟩,⟨false,14856030107156⟩⟩, [
        ⟨⟨false,14775355463866⟩,⟨false,14789982927530⟩⟩,
        ⟨⟨true,1333759883460⟩,⟨true,1331113488786⟩⟩,
        ⟨⟨false,131582929653⟩,⟨false,131957020571⟩⟩,
        ⟨⟨true,13467011963⟩,⟨true,13417430243⟩⟩, ⟨⟨false,1403908960⟩,⟨false,1410278861⟩⟩,
        ⟨⟨true,150106153⟩,⟨true,149301900⟩⟩, ⟨⟨false,16089968⟩,⟨false,16190776⟩⟩,
        ⟨⟨true,1764248⟩,⟨true,1751301⟩⟩, ⟨⟨false,192056⟩,⟨false,194132⟩⟩,
        ⟨⟨true,21719⟩,⟨true,20965⟩⟩, ⟨⟨false,2136⟩,⟨false,2746⟩⟩, ⟨⟨true,573⟩,⟨false,16⟩⟩], [
        ⟨⟨false,14841430597374⟩,⟨false,14856030107156⟩⟩,
        ⟨⟨true,1340501422757⟩,⟨true,1337851650117⟩⟩,
        ⟨⟨false,132288006983⟩,⟨false,132663077364⟩⟩,
        ⟨⟨true,13542168821⟩,⟨true,13492417349⟩⟩, ⟨⟨false,1411990637⟩,⟨false,1418385851⟩⟩,
        ⟨⟨true,150989484⟩,⟨true,150181693⟩⟩, ⟨⟨false,16186557⟩,⟨false,16287822⟩⟩,
        ⟨⟨true,1774987⟩,⟨true,1761974⟩⟩, ⟨⟨false,193241⟩,⟨false,195331⟩⟩,
        ⟨⟨true,21856⟩,⟨true,21093⟩⟩, ⟨⟨false,2148⟩,⟨false,2761⟩⟩, ⟨⟨true,575⟩,⟨false,14⟩⟩,
        ⟨⟨true,176⟩,⟨false,405⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14853210810445⟩,⟨false,14867820016719⟩⟩, [
        ⟨⟨false,14787109302021⟩,⟨false,14801746500094⟩⟩,
        ⟨⟨true,1332975477671⟩,⟨true,1330327657748⟩⟩,
        ⟨⟨false,131635505246⟩,⟨false,132009748834⟩⟩,
        ⟨⟨true,13463472559⟩,⟨true,13413876697⟩⟩, ⟨⟨false,1404148264⟩,⟨false,1410519407⟩⟩,
        ⟨⟨true,150089924⟩,⟨true,149285525⟩⟩, ⟨⟨false,16091051⟩,⟨false,16191919⟩⟩,
        ⟨⟨true,1764196⟩,⟨true,1751201⟩⟩, ⟨⟨false,192040⟩,⟨false,194164⟩⟩,
        ⟨⟨true,21735⟩,⟨true,20933⟩⟩, ⟨⟨false,2120⟩,⟨false,2778⟩⟩, ⟨⟨true,589⟩,⟨false,48⟩⟩], [
        ⟨⟨false,14853210810445⟩,⟨false,14867820016719⟩⟩,
        ⟨⟨true,1339715241356⟩,⟨true,1337064044146⟩⟩,
        ⟨⟨false,132340702634⟩,⟨false,132715925776⟩⟩,
        ⟨⟨true,13538621264⟩,⟨true,13488855636⟩⟩, ⟨⟨false,1412230498⟩,⟨false,1418626953⟩⟩,
        ⟨⟨true,150973218⟩,⟨true,150165279⟩⟩, ⟨⟨false,16187642⟩,⟨false,16288965⟩⟩,
        ⟨⟨true,1774935⟩,⟨true,1761874⟩⟩, ⟨⟨false,193225⟩,⟨false,195363⟩⟩,
        ⟨⟨true,21872⟩,⟨true,21061⟩⟩, ⟨⟨false,2132⟩,⟨false,2793⟩⟩, ⟨⟨true,591⟩,⟨false,46⟩⟩,
        ⟨⟨true,192⟩,⟨false,437⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14859851492257⟩,⟨false,14874467341157⟩⟩, [
        ⟨⟨false,14793727454444⟩,⟨false,14808371316282⟩⟩,
        ⟨⟨true,1332431154991⟩,⟨true,1329782324933⟩⟩,
        ⟨⟨false,131680403840⟩,⟨false,132054770976⟩⟩,
        ⟨⟨true,13459758341⟩,⟨true,13410148735⟩⟩, ⟨⟨false,1404456410⟩,⟨false,1410829004⟩⟩,
        ⟨⟨true,150064305⟩,⟨true,149259718⟩⟩, ⟨⟨false,16093168⟩,⟨false,16194097⟩⟩,
        ⟨⟨true,1764041⟩,⟨true,1750997⟩⟩, ⟨⟨false,192030⟩,⟨false,194203⟩⟩,
        ⟨⟨true,21751⟩,⟨true,20901⟩⟩, ⟨⟨false,2104⟩,⟨false,2810⟩⟩, ⟨⟨true,605⟩,⟨false,80⟩⟩], [
        ⟨⟨false,14859851492257⟩,⟨false,14874467341157⟩⟩,
        ⟨⟨true,1339169054874⟩,⟨true,1336516847615⟩⟩,
        ⟨⟨false,132385755862⟩,⟨false,132761102691⟩⟩,
        ⟨⟨true,13534894182⟩,⟨true,13485114783⟩⟩, ⟨⟨false,1412539718⟩,⟨false,1418937626⟩⟩,
        ⟨⟨true,150947508⟩,⟨true,150139383⟩⟩, ⟨⟨false,16189767⟩,⟨false,16291150⟩⟩,
        ⟨⟨true,1774780⟩,⟨true,1761669⟩⟩, ⟨⟨false,193216⟩,⟨false,195402⟩⟩,
        ⟨⟨true,21888⟩,⟨true,21029⟩⟩, ⟨⟨false,2116⟩,⟨false,2825⟩⟩, ⟨⟨true,607⟩,⟨false,78⟩⟩,
        ⟨⟨true,208⟩,⟨false,469⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14863561358322⟩,⟨false,14878181592637⟩⟩, [
        ⟨⟨false,14797419541215⟩,⟨false,14812067798058⟩⟩,
        ⟨⟨true,1332069929225⟩,⟨true,1329420396182⟩⟩,
        ⟨⟨false,131715818755⟩,⟨false,132090282194⟩⟩,
        ⟨⟨true,13456279085⟩,⟨true,13406657093⟩⟩, ⟨⟨false,1404798924⟩,⟨false,1411173049⟩⟩,
        ⟨⟨true,150030536⟩,⟨true,149225727⟩⟩, ⟨⟨false,16096485⟩,⟨false,16197483⟩⟩,
        ⟨⟨true,1763734⟩,⟨true,1750640⟩⟩, ⟨⟨false,192038⟩,⟨false,194260⟩⟩,
        ⟨⟨true,21767⟩,⟨true,20869⟩⟩, ⟨⟨false,2088⟩,⟨false,2842⟩⟩, ⟨⟨true,621⟩,⟨false,112⟩⟩], [
        ⟨⟨false,14863561358322⟩,⟨false,14878181592637⟩⟩,
        ⟨⟨true,1338806082356⟩,⟨true,1336153171688⟩⟩,
        ⟨⟨false,132421342749⟩,⟨false,132796786061⟩⟩,
        ⟨⟨true,13531397962⟩,⟨true,13481606142⟩⟩, ⟨⟨false,1412883911⟩,⟨false,1419283354⟩⟩,
        ⟨⟨true,150913573⟩,⟨true,150105226⟩⟩, ⟨⟨false,16193099⟩,⟨false,16294551⟩⟩,
        ⟨⟨true,1774471⟩,⟨true,1761311⟩⟩, ⟨⟨false,193224⟩,⟨false,195459⟩⟩,
        ⟨⟨true,21904⟩,⟨true,20997⟩⟩, ⟨⟨false,2100⟩,⟨false,2857⟩⟩, ⟨⟨true,623⟩,⟨false,110⟩⟩,
        ⟨⟨true,224⟩,⟨false,501⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14865615308109⟩,⟨false,14880238353310⟩⟩, [
        ⟨⟨false,14799460261683⟩,⟨false,14814111332003⟩⟩,
        ⟨⟨true,1331838291009⟩,⟨true,1329188279006⟩⟩,
        ⟨⟨false,131742152501⟩,⟨false,132116688887⟩⟩,
        ⟨⟨true,13453280703⟩,⟨true,13403648175⟩⟩, ⟨⟨false,1405140841⟩,⟨false,1411516461⟩⟩,
        ⟨⟨true,149991502⟩,⟨true,149186453⟩⟩, ⟨⟨false,16100929⟩,⟨false,16202000⟩⟩,
        ⟨⟨true,1763247⟩,⟨true,1750101⟩⟩, ⟨⟨false,192073⟩,⟨false,194343⟩⟩,
        ⟨⟨true,21783⟩,⟨true,20837⟩⟩, ⟨⟨false,2072⟩,⟨false,2874⟩⟩, ⟨⟨true,637⟩,⟨false,144⟩⟩], [
        ⟨⟨false,14865615308109⟩,⟨false,14880238353310⟩⟩,
        ⟨⟨true,1338572937803⟩,⟨true,1335919547395⟩⟩,
        ⟨⟨false,132447848280⟩,⟨false,132823364755⟩⟩,
        ⟨⟨true,13528379957⟩,⟨true,13478577562⟩⟩, ⟨⟨false,1413228075⟩,⟨false,1419629015⟩⟩,
        ⟨⟨true,150874284⟩,⟨true,150065694⟩⟩, ⟨⟨false,16197570⟩,⟨false,16299099⟩⟩,
        ⟨⟨true,1773980⟩,⟨true,1760768⟩⟩, ⟨⟨false,193259⟩,⟨false,195543⟩⟩,
        ⟨⟨true,21920⟩,⟨true,20965⟩⟩, ⟨⟨false,2084⟩,⟨false,2889⟩⟩, ⟨⟨true,639⟩,⟨false,142⟩⟩,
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
        (hz : (⟨⟨true,726463039781⟩,⟨true,716645971676⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,726463039781⟩,⟨true,716645971676⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z19B0
