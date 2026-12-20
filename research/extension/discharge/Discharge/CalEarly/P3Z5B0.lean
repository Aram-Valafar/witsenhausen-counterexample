import Discharge.CalEarly.P3Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z5B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z5D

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

private def midA : Iv := ⟨⟨false,22355011093012⟩,⟨false,22357051208402⟩⟩
private def halfA : Iv := ⟨⟨false,4004892488249⟩,⟨false,4004955965605⟩⟩
private def midB : Iv := ⟨⟨false,30565979404838⟩,⟨false,30567031201211⟩⟩
private def halfB : Iv := ⟨⟨false,4205024027205⟩,⟨false,4206075823578⟩⟩
private def midDiff : Iv := ⟨⟨true,8210968311830⟩,⟨true,8209979992808⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132206808846⟩,⟨true,4132154630800⟩⟩,
    ⟨⟨false,131899621669⟩,⟨false,131900553635⟩⟩, ⟨⟨false,1165052240⟩,⟨false,1165143210⟩⟩,
    ⟨⟨true,13632279⟩,⟨true,13632142⟩⟩, ⟨⟨true,1033868⟩,⟨true,1033775⟩⟩,
    ⟨⟨false,11011⟩,⟨false,11015⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132150663534⟩,⟨false,4132210812199⟩⟩,
    ⟨⟨false,133907588906⟩,⟨false,133943632089⟩⟩, ⟨⟨false,1494804463⟩,⟨false,1495479983⟩⟩,
    ⟨⟨true,13171147⟩,⟨true,13158054⟩⟩, ⟨⟨true,1381419⟩,⟨true,1380108⟩⟩,
    ⟨⟨false,6540⟩,⟨false,6564⟩⟩, ⟨⟨false,2191⟩,⟨false,2200⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1755794214039⟩,⟨false,1756368502636⟩⟩, [
        ⟨⟨false,1744797183277⟩,⟨false,1745376646345⟩⟩,
        ⟨⟨true,195522064252⟩,⟨true,195367674971⟩⟩,
        ⟨⟨false,21905748756⟩,⟨false,21933319286⟩⟩, ⟨⟨true,2463826106⟩,⟨true,2459553226⟩⟩,
        ⟨⟨false,276529348⟩,⟨false,277145016⟩⟩, ⟨⟨true,31216842⟩,⟨true,31131943⟩⟩,
        ⟨⟨false,3509476⟩,⟨false,3520867⟩⟩, ⟨⟨true,397643⟩,⟨true,396120⟩⟩,
        ⟨⟨false,44755⟩,⟨false,44980⟩⟩, ⟨⟨true,5116⟩,⟨true,5043⟩⟩,
        ⟨⟨false,547⟩,⟨false,603⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1755794214039⟩,⟨false,1756368502636⟩⟩,
        ⟨⟨true,196756818993⟩,⟨true,196602419264⟩⟩,
        ⟨⟨false,22044573072⟩,⟨false,22072212676⟩⟩, ⟨⟨true,2479470796⟩,⟨true,2475182337⟩⟩,
        ⟨⟨false,278291227⟩,⟨false,278909548⟩⟩, ⟨⟨true,31416118⟩,⟨true,31330823⟩⟩,
        ⟨⟨false,3531954⟩,⟨false,3543404⟩⟩, ⟨⟨true,400194⟩,⟨true,398665⟩⟩,
        ⟨⟨false,45042⟩,⟨false,45269⟩⟩, ⟨⟨true,5145⟩,⟨true,5077⟩⟩,
        ⟨⟨false,553⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3040969689067⟩,⟨false,3041915573165⟩⟩, [
        ⟨⟨false,3023866199014⟩,⟨false,3024821048033⟩⟩,
        ⟨⟨true,320283023872⟩,⟨true,320026495806⟩⟩,
        ⟨⟨false,34077360354⟩,⟨false,34121466750⟩⟩, ⟨⟨true,3656688180⟩,⟨true,3650139765⟩⟩,
        ⟨⟨false,393197362⟩,⟨false,394102109⟩⟩, ⟨⟨true,42704618⟩,⟨true,42584669⟩⟩,
        ⟨⟨false,4635673⟩,⟨false,4651209⟩⟩, ⟨⟨true,509072⟩,⟨true,507039⟩⟩,
        ⟨⟨false,55681⟩,⟨false,56000⟩⟩, ⟨⟨true,6229⟩,⟨true,6100⟩⟩,
        ⟨⟨false,629⟩,⟨false,734⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3040969689067⟩,⟨false,3041915573165⟩⟩,
        ⟨⟨true,322115056578⟩,⟨true,321858558191⟩⟩,
        ⟨⟨false,34274717550⟩,⟨false,34318922267⟩⟩, ⟨⟨true,3678085011⟩,⟨true,3671514815⟩⟩,
        ⟨⟨false,395524274⟩,⟨false,396432625⟩⟩, ⟨⟨true,42959677⟩,⟨true,42839208⟩⟩,
        ⟨⟨false,4663643⟩,⟨false,4679253⟩⟩, ⟨⟨true,512164⟩,⟨true,510125⟩⟩,
        ⟨⟨false,56023⟩,⟨false,56343⟩⟩, ⟨⟨true,6261⟩,⟨true,6142⟩⟩,
        ⟨⟨false,635⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3973906975948⟩,⟨false,3975087255366⟩⟩, [
        ⟨⟨false,3953592791566⟩,⟨false,3954784637131⟩⟩,
        ⟨⟨true,397406399793⟩,⟨true,397082608634⟩⟩,
        ⟨⟨false,40480153342⟩,⟨false,40533921904⟩⟩, ⟨⟨true,4191210633⟩,⟨true,4183508247⟩⟩,
        ⟨⟨false,437738636⟩,⟨false,438769753⟩⟩, ⟨⟨true,46446466⟩,⟨true,46313332⟩⟩,
        ⟨⟨false,4948538⟩,⟨false,4965433⟩⟩, ⟨⟨true,535535⟩,⟨true,533338⟩⟩,
        ⟨⟨false,57878⟩,⟨false,58254⟩⟩, ⟨⟨true,6440⟩,⟨true,6262⟩⟩,
        ⟨⟨false,620⟩,⟨false,774⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3973906975948⟩,⟨false,3975087255366⟩⟩,
        ⟨⟨true,399505852002⟩,⟨true,399182131650⟩⟩,
        ⟨⟨false,40699846174⟩,⟨false,40753724683⟩⟩, ⟨⟨true,4214479529⟩,⟨true,4206753089⟩⟩,
        ⟨⟨false,440222447⟩,⟨false,441257473⟩⟩, ⟨⟨true,46714758⟩,⟨true,46581068⟩⟩,
        ⟨⟨false,4977620⟩,⟨false,4994595⟩⟩, ⟨⟨true,538719⟩,⟨true,536519⟩⟩,
        ⟨⟨false,58226⟩,⟨false,58606⟩⟩, ⟨⟨true,6473⟩,⟨true,6304⟩⟩,
        ⟨⟨false,626⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4645557994603⟩,⟨false,4646881601415⟩⟩, [
        ⟨⟨false,4623674017038⟩,⟨false,4625010860751⟩⟩,
        ⟨⟨true,443171133327⟩,⟨true,442803119003⟩⟩,
        ⟨⟨false,43611615772⟩,⟨false,43670845905⟩⟩, ⟨⟨true,4407039673⟩,⟨true,4398788905⟩⟩,
        ⟨⟨false,452592755⟩,⟨false,453674061⟩⟩, ⟨⟨true,47479402⟩,⟨true,47341879⟩⟩,
        ⟨⟨false,5019989⟩,⟨false,5037282⟩⟩, ⟨⟨true,540568⟩,⟨true,538300⟩⟩,
        ⟨⟨false,58201⟩,⟨false,58629⟩⟩, ⟨⟨true,6489⟩,⟨true,6262⟩⟩,
        ⟨⟨false,604⟩,⟨false,806⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4645557994603⟩,⟨false,4646881601415⟩⟩,
        ⟨⟨true,445378477986⟩,⟨true,445010562180⟩⟩,
        ⟨⟨false,43838755022⟩,⟨false,43898099391⟩⟩, ⟨⟨true,4430824931⟩,⟨true,4422549376⟩⟩,
        ⟨⟨false,455112395⟩,⟨false,456197691⟩⟩, ⟨⟨true,47750203⟩,⟨true,47612110⟩⟩,
        ⟨⟨false,5049246⟩,⟨false,5066621⟩⟩, ⟨⟨true,543767⟩,⟨true,541490⟩⟩,
        ⟨⟨false,58550⟩,⟨false,58981⟩⟩, ⟨⟨true,6522⟩,⟨true,6304⟩⟩,
        ⟨⟨false,610⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5125110439034⟩,⟨false,5126518252120⟩⟩, [
        ⟨⟨false,5102534772383⟩,⟨false,5103956813435⟩⟩,
        ⟨⟨true,468825818294⟩,⟨true,468428706108⟩⟩,
        ⟨⟨false,44991510256⟩,⟨false,45053683808⟩⟩, ⟨⟨true,4482033324⟩,⟨true,4473545484⟩⟩,
        ⟨⟨false,456666480⟩,⟨false,457765124⟩⟩, ⟨⟨true,47703856⟩,⟨true,47565106⟩⟩,
        ⟨⟨false,5032273⟩,⟨false,5049679⟩⟩, ⟨⟨true,541278⟩,⟨true,538959⟩⟩,
        ⟨⟨false,58215⟩,⟨false,58691⟩⟩, ⟨⟨true,6521⟩,⟨true,6246⟩⟩,
        ⟨⟨false,588⟩,⟨false,838⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5125110439034⟩,⟨false,5126518252120⟩⟩,
        ⟨⟨true,471070621277⟩,⟨true,470673621990⟩⟩,
        ⟨⟨false,45220691526⟩,⟨false,45282980747⟩⟩, ⟨⟨true,4505930687⟩,⟨true,4497417858⟩⟩,
        ⟨⟨false,459192285⟩,⟨false,460294937⟩⟩, ⟨⟨true,47974998⟩,⟨true,47835677⟩⟩,
        ⟨⟨false,5061547⟩,⟨false,5079038⟩⟩, ⟨⟨true,544478⟩,⟨true,542150⟩⟩,
        ⟨⟨false,58564⟩,⟨false,59043⟩⟩, ⟨⟨true,6554⟩,⟨true,6288⟩⟩,
        ⟨⟨false,594⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5464680774933⟩,⟨false,5466135393643⟩⟩, [
        ⟨⟨false,5441846851508⟩,⟨false,5443316224237⟩⟩,
        ⟨⟨true,481985874445⟩,⟨true,481569539138⟩⟩,
        ⟨⟨false,45506557603⟩,⟨false,45570201195⟩⟩, ⟨⟨true,4502539701⟩,⟨true,4493963766⟩⟩,
        ⟨⟨false,457484625⟩,⟨false,458588083⟩⟩, ⟨⟨true,47737231⟩,⟨true,47598201⟩⟩,
        ⟨⟨false,5033604⟩,⟨false,5051065⟩⟩, ⟨⟨true,541357⟩,⟨true,538990⟩⟩,
        ⟨⟨false,58199⟩,⟨false,58723⟩⟩, ⟨⟨true,6553⟩,⟨true,6230⟩⟩,
        ⟨⟨false,572⟩,⟨false,870⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5464680774933⟩,⟨false,5466135393643⟩⟩,
        ⟨⟨true,484240909949⟩,⟨true,483824693106⟩⟩,
        ⟨⟨false,45736149114⟩,⟨false,45799908786⟩⟩, ⟨⟨true,4526453711⟩,⟨true,4517852743⟩⟩,
        ⟨⟨false,460011110⟩,⟨false,461118578⟩⟩, ⟨⟨true,48008399⟩,⟨true,47868801⟩⟩,
        ⟨⟨false,5062879⟩,⟨false,5080427⟩⟩, ⟨⟨true,544557⟩,⟨true,542181⟩⟩,
        ⟨⟨false,58548⟩,⟨false,59075⟩⟩, ⟨⟨true,6586⟩,⟨true,6272⟩⟩,
        ⟨⟨false,578⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5703145740204⟩,⟨false,5704624236103⟩⟩, [
        ⟨⟨false,5680241418697⟩,⟨false,5681734897501⟩⟩,
        ⟨⟨true,487690193608⟩,⟨true,487261064190⟩⟩,
        ⟨⟨false,45646784756⟩,⟨false,45711062291⟩⟩, ⟨⟨true,4506117245⟩,⟨true,4497516703⟩⟩,
        ⟨⟨false,457576834⟩,⟨false,458681198⟩⟩, ⟨⟨true,47739725⟩,⟨true,47600622⟩⟩,
        ⟨⟨false,5033646⟩,⟨false,5051156⟩⟩, ⟨⟨true,541389⟩,⟨true,538974⟩⟩,
        ⟨⟨false,58183⟩,⟨false,58755⟩⟩, ⟨⟨true,6585⟩,⟨true,6214⟩⟩,
        ⟨⟨false,556⟩,⟨false,902⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5703145740204⟩,⟨false,5704624236103⟩⟩,
        ⟨⟨true,489947011411⟩,⟨true,489518001702⟩⟩,
        ⟨⟨false,45876422562⟩,⟨false,45940816266⟩⟩, ⟨⟨true,4530032489⟩,⟨true,4521406904⟩⟩,
        ⟨⟨false,460103354⟩,⟨false,461211727⟩⟩, ⟨⟨true,48010894⟩,⟨true,47871225⟩⟩,
        ⟨⟨false,5062921⟩,⟨false,5080518⟩⟩, ⟨⟨true,544589⟩,⟨true,542165⟩⟩,
        ⟨⟨false,58532⟩,⟨false,59107⟩⟩, ⟨⟨true,6618⟩,⟨true,6256⟩⟩,
        ⟨⟨false,562⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5869226997190⟩,⟨false,5870715867569⟩⟩, [
        ⟨⟨false,5846314420032⟩,⟨false,5847818327062⟩⟩,
        ⟨⟨true,489185768580⟩,⟨true,488748034237⟩⟩,
        ⟨⟨false,45663152176⟩,⟨false,45727608722⟩⟩, ⟨⟨true,4506320031⟩,⟨true,4497716196⟩⟩,
        ⟨⟨false,457579393⟩,⟨false,458683852⟩⟩, ⟨⟨true,47739788⟩,⟨true,47600635⟩⟩,
        ⟨⟨false,5033630⟩,⟨false,5051188⟩⟩, ⟨⟨true,541421⟩,⟨true,538958⟩⟩,
        ⟨⟨false,58167⟩,⟨false,58787⟩⟩, ⟨⟨true,6617⟩,⟨true,6198⟩⟩,
        ⟨⟨false,540⟩,⟨false,934⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5869226997190⟩,⟨false,5870715867569⟩⟩,
        ⟨⟨true,491442686960⟩,⟨true,491005072313⟩⟩,
        ⟨⟨false,45892791281⟩,⟨false,45957364004⟩⟩, ⟨⟨true,4530235292⟩,⟨true,4521606415⟩⟩,
        ⟨⟨false,460105914⟩,⟨false,461214381⟩⟩, ⟨⟨true,48010957⟩,⟨true,47871238⟩⟩,
        ⟨⟨false,5062905⟩,⟨false,5080550⟩⟩, ⟨⟨true,544621⟩,⟨true,542149⟩⟩,
        ⟨⟨false,58516⟩,⟨false,59139⟩⟩, ⟨⟨true,6650⟩,⟨true,6240⟩⟩,
        ⟨⟨false,546⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5983939241576⟩,⟨false,5985435235597⟩⟩, [
        ⟨⟨false,5961023512144⟩,⟨false,5962534570418⟩⟩,
        ⟨⟨true,488499510980⟩,⟨true,488055902873⟩⟩,
        ⟨⟨false,45669389175⟩,⟨false,45733925297⟩⟩, ⟨⟨true,4506256043⟩,⟨true,4497650994⟩⟩,
        ⟨⟨false,457580080⟩,⟨false,458684597⟩⟩, ⟨⟨true,47739801⟩,⟨true,47600600⟩⟩,
        ⟨⟨false,5033614⟩,⟨false,5051220⟩⟩, ⟨⟨true,541438⟩,⟨true,538927⟩⟩,
        ⟨⟨false,58151⟩,⟨false,58819⟩⟩, ⟨⟨true,6634⟩,⟨true,6167⟩⟩,
        ⟨⟨false,524⟩,⟨false,966⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5983939241576⟩,⟨false,5985435235597⟩⟩,
        ⟨⟨true,490756396927⟩,⟨true,490312908792⟩⟩,
        ⟨⟨false,45899028635⟩,⟨false,45963680939⟩⟩, ⟨⟨true,4530171301⟩,⟨true,4521541209⟩⟩,
        ⟨⟨false,460106601⟩,⟨false,461215126⟩⟩, ⟨⟨true,48010970⟩,⟨true,47871203⟩⟩,
        ⟨⟨false,5062889⟩,⟨false,5080582⟩⟩, ⟨⟨true,544638⟩,⟨true,542118⟩⟩,
        ⟨⟨false,58500⟩,⟨false,59171⟩⟩, ⟨⟨true,6667⟩,⟨true,6209⟩⟩,
        ⟨⟨false,530⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6062515428225⟩,⟨false,6064019599833⟩⟩, [
        ⟨⟨false,6039581495382⟩,⟨false,6041100808981⟩⟩,
        ⟨⟨true,486846917390⟩,⟨true,486399234313⟩⟩,
        ⟨⟨false,45705632033⟩,⟨false,45770330858⟩⟩, ⟨⟨true,4505430847⟩,⟨true,4496820098⟩⟩,
        ⟨⟨false,457599483⟩,⟨false,458704208⟩⟩, ⟨⟨true,47739356⟩,⟨true,47600101⟩⟩,
        ⟨⟨false,5033604⟩,⟨false,5051258⟩⟩, ⟨⟨true,541454⟩,⟨true,538895⟩⟩,
        ⟨⟨false,58135⟩,⟨false,58851⟩⟩, ⟨⟨true,6650⟩,⟨true,6135⟩⟩,
        ⟨⟨false,508⟩,⟨false,998⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6062515428225⟩,⟨false,6064019599833⟩⟩,
        ⟨⟨true,489103388735⟩,⟨true,488655826673⟩⟩,
        ⟨⟨false,45935281248⟩,⟨false,46000096255⟩⟩, ⟨⟨true,4529345870⟩,⟨true,4520710077⟩⟩,
        ⟨⟨false,460126012⟩,⟨false,461234743⟩⟩, ⟨⟨true,48010525⟩,⟨true,47870704⟩⟩,
        ⟨⟨false,5062879⟩,⟨false,5080620⟩⟩, ⟨⟨true,544654⟩,⟨true,542086⟩⟩,
        ⟨⟨false,58484⟩,⟨false,59203⟩⟩, ⟨⟨true,6683⟩,⟨true,6177⟩⟩,
        ⟨⟨false,514⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6115894775960⟩,⟨false,6117406759901⟩⟩, [
        ⟨⟨false,6092925363664⟩,⟨false,6094452580319⟩⟩,
        ⟨⟨true,484918207994⟩,⟨true,484467660003⟩⟩,
        ⟨⟨false,45776377363⟩,⟨false,45841272162⟩⟩, ⟨⟨true,4502799362⟩,⟨true,4494177912⟩⟩,
        ⟨⟨false,457698658⟩,⟨false,458803972⟩⟩, ⟨⟨true,47735591⟩,⟨true,47596265⟩⟩,
        ⟨⟨false,5033725⟩,⟨false,5051429⟩⟩, ⟨⟨true,541470⟩,⟨true,538863⟩⟩,
        ⟨⟨false,58119⟩,⟨false,58883⟩⟩, ⟨⟨true,6666⟩,⟨true,6103⟩⟩,
        ⟨⟨false,492⟩,⟨false,1030⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6115894775960⟩,⟨false,6117406759901⟩⟩,
        ⟨⟨true,487173359619⟩,⟨true,486722934302⟩⟩,
        ⟨⟨false,46006076335⟩,⟨false,46071087306⟩⟩, ⟨⟨true,4526712489⟩,⟨true,4518065990⟩⟩,
        ⟨⟨false,460225261⟩,⟨false,461334581⟩⟩, ⟨⟨true,48006759⟩,⟨true,47866865⟩⟩,
        ⟨⟨false,5063001⟩,⟨false,5080791⟩⟩, ⟨⟨true,544670⟩,⟨true,542054⟩⟩,
        ⟨⟨false,58468⟩,⟨false,59235⟩⟩, ⟨⟨true,6699⟩,⟨true,6145⟩⟩,
        ⟨⟨false,498⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6151857842690⟩,⟨false,6153376621812⟩⟩, [
        ⟨⟨false,6128840631401⟩,⟨false,6130374727291⟩⟩,
        ⟨⟨true,483074297462⟩,⟨true,482621712119⟩⟩,
        ⟨⟨false,45871728342⟩,⟨false,45936818524⟩⟩, ⟨⟨true,4497833171⟩,⟨true,4489197127⟩⟩,
        ⟨⟨false,457959114⟩,⟨false,459065465⟩⟩, ⟨⟨true,47721859⟩,⟨true,47582423⟩⟩,
        ⟨⟨false,5034433⟩,⟨false,5052187⟩⟩, ⟨⟨true,541455⟩,⟨true,538800⟩⟩,
        ⟨⟨false,58103⟩,⟨false,58915⟩⟩, ⟨⟨true,6682⟩,⟨true,6071⟩⟩,
        ⟨⟨false,476⟩,⟨false,1062⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6151857842690⟩,⟨false,6153376621812⟩⟩,
        ⟨⟨true,485326959659⟩,⟨true,484874498917⟩⟩,
        ⟨⟨false,46101557887⟩,⟨false,46166764251⟩⟩, ⟨⟨true,4521739402⟩,⟨true,4513078304⟩⟩,
        ⟨⟨false,460486081⟩,⟨false,461596442⟩⟩, ⟨⟨true,47993008⟩,⟨true,47853001⟩⟩,
        ⟨⟨false,5063709⟩,⟨false,5081551⟩⟩, ⟨⟨true,544655⟩,⟨true,541991⟩⟩,
        ⟨⟨false,58452⟩,⟨false,59267⟩⟩, ⟨⟨true,6715⟩,⟨true,6113⟩⟩,
        ⟨⟨false,482⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6175887153578⟩,⟨false,6177411503977⟩⟩, [
        ⟨⟨false,6152816418376⟩,⟨false,6154356154524⟩⟩,
        ⟨⟨true,481477770152⟩,⟨true,481023723488⟩⟩,
        ⟨⟨false,45978497388⟩,⟨false,46043764779⟩⟩, ⟨⟨true,4490661927⟩,⟨true,4482008884⟩⟩,
        ⟨⟨false,458442829⟩,⟨false,459550696⟩⟩, ⟨⟨true,47689116⟩,⟨true,47549509⟩⟩,
        ⟨⟨false,5036638⟩,⟨false,5054449⟩⟩, ⟨⟨true,541327⟩,⟨true,538623⟩⟩,
        ⟨⟨false,58089⟩,⟨false,58949⟩⟩, ⟨⟨true,6698⟩,⟨true,6039⟩⟩,
        ⟨⟨false,460⟩,⟨false,1094⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6175887153578⟩,⟨false,6177411503977⟩⟩,
        ⟨⟨true,483726837459⟩,⟨true,483272917220⟩⟩,
        ⟨⟨false,46208569423⟩,⟨false,46273953044⟩⟩, ⟨⟨true,4514551731⟩,⟨true,4505873617⟩⟩,
        ⟨⟨false,460970911⟩,⟨false,462082793⟩⟩, ⟨⟨true,47960187⟩,⟨true,47820010⟩⟩,
        ⟨⟨false,5065919⟩,⟨false,5083820⟩⟩, ⟨⟨true,544527⟩,⟨true,541813⟩⟩,
        ⟨⟨false,58438⟩,⟨false,59301⟩⟩, ⟨⟨true,6731⟩,⟨true,6081⟩⟩,
        ⟨⟨false,466⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6191810232730⟩,⟨false,6193338963084⟩⟩, [
        ⟨⟨false,6168685966012⟩,⟨false,6170230134138⟩⟩,
        ⟨⟨true,480178040643⟩,⟨true,479722931384⟩⟩,
        ⟨⟨false,46085250302⟩,⟨false,46150669807⟩⟩, ⟨⟨true,4481868428⟩,⟨true,4473197634⟩⟩,
        ⟨⟨false,459169250⟩,⟨false,460279023⟩⟩, ⟨⟨true,47628958⟩,⟨true,47489115⟩⟩,
        ⟨⟨false,5041615⟩,⟨false,5059492⟩⟩, ⟨⟨true,540934⟩,⟨true,538182⟩⟩,
        ⟨⟨false,58100⟩,⟨false,59009⟩⟩, ⟨⟨true,6714⟩,⟨true,6007⟩⟩,
        ⟨⟨false,444⟩,⟨false,1126⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6191810232730⟩,⟨false,6193338963084⟩⟩,
        ⟨⟨true,482422698378⟩,⟨true,481967717228⟩⟩,
        ⟨⟨false,46315686608⟩,⟨false,46381222430⟩⟩, ⟨⟨true,4505728049⟩,⟨true,4497032166⟩⟩,
        ⟨⟨false,461699841⟩,⟨false,462813631⟩⟩, ⟨⟨true,47899819⟩,⟨true,47759404⟩⟩,
        ⟨⟨false,5070912⟩,⟨false,5088880⟩⟩, ⟨⟨true,544134⟩,⟨true,541370⟩⟩,
        ⟨⟨false,58449⟩,⟨false,59361⟩⟩, ⟨⟨true,6747⟩,⟨true,6049⟩⟩,
        ⟨⟨false,450⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6202274623071⟩,⟨false,6203806687344⟩⟩, [
        ⟨⟨false,6179100813260⟩,⟨false,6180648351930⟩⟩,
        ⟨⟨true,479164941598⟩,⟨true,478709045387⟩⟩,
        ⟨⟨false,46184000267⟩,⟨false,46249545670⟩⟩, ⟨⟨true,4472223121⟩,⟨true,4463535122⟩⟩,
        ⟨⟨false,460113289⟩,⟨false,461225224⟩⟩, ⟨⟨true,47536388⟩,⟨true,47396247⟩⟩,
        ⟨⟨false,5050688⟩,⟨false,5068643⟩⟩, ⟨⟨true,540063⟩,⟨true,537259⟩⟩,
        ⟨⟨false,58165⟩,⟨false,59122⟩⟩, ⟨⟨true,6730⟩,⟨true,5975⟩⟩,
        ⟨⟨false,428⟩,⟨false,1158⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6202274623071⟩,⟨false,6203806687344⟩⟩,
        ⟨⟨true,481404760155⟩,⟨true,480948993288⟩⟩,
        ⟨⟨false,46414910201⟩,⟨false,46480572065⟩⟩, ⟨⟨true,4496036287⟩,⟨true,4487323170⟩⟩,
        ⟨⟨false,462648446⟩,⟨false,463764403⟩⟩, ⟨⟨true,47806801⟩,⟨true,47666086⟩⟩,
        ⟨⟨false,5080033⟩,⟨false,5098076⟩⟩, ⟨⟨true,543258⟩,⟨true,540443⟩⟩,
        ⟨⟨false,58514⟩,⟨false,59474⟩⟩, ⟨⟨true,6763⟩,⟨true,6017⟩⟩,
        ⟨⟨false,434⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6209094899024⟩,⟨false,6210629435210⟩⟩, [
        ⟨⟨false,6185877801485⟩,⟨false,6187427836148⟩⟩,
        ⟨⟨true,478401108452⟩,⟨true,477944631870⟩⟩,
        ⟨⟨false,46270224127⟩,⟨false,46335870924⟩⟩, ⟨⟨true,4462474945⟩,⟨true,4453771136⟩⟩,
        ⟨⟨false,461217081⟩,⟨false,462331323⟩⟩, ⟨⟨true,47411231⟩,⟨true,47270733⟩⟩,
        ⟨⟨false,5064882⟩,⟨false,5082927⟩⟩, ⟨⟨true,538470⟩,⟨true,535614⟩⟩,
        ⟨⟨false,58326⟩,⟨false,59332⟩⟩, ⟨⟨true,6733⟩,⟨true,5930⟩⟩,
        ⟨⟨false,412⟩,⟨false,1190⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6209094899024⟩,⟨false,6210629435210⟩⟩,
        ⟨⟨true,480636032921⟩,⟨true,480179686382⟩⟩,
        ⟨⟨false,46501688226⟩,⟨false,46567451668⟩⟩, ⟨⟨true,4486225263⟩,⟨true,4477496288⟩⟩,
        ⟨⟨false,463759377⟩,⟨false,464877648⟩⟩, ⟨⟨true,47680832⟩,⟨true,47539759⟩⟩,
        ⟨⟨false,5094319⟩,⟨false,5112451⟩⟩, ⟨⟨true,541655⟩,⟨true,538784⟩⟩,
        ⟨⟨false,58676⟩,⟨false,59684⟩⟩, ⟨⟨true,6766⟩,⟨true,5972⟩⟩,
        ⟨⟨false,418⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5775641989429⟩,⟨false,5782624710358⟩⟩, [
        ⟨⟨false,5738331433805⟩,⟨false,5745322067228⟩⟩,
        ⟨⟨true,653687845293⟩,⟨true,652371866178⟩⟩,
        ⟨⟨false,74265661528⟩,⟨false,74475591107⟩⟩, ⟨⟨true,8496483139⟩,⟨true,8465609786⟩⟩,
        ⟨⟨false,966271310⟩,⟨false,970598162⟩⟩, ⟨⟨true,111021563⟩,⟨true,110434052⟩⟩,
        ⟨⟨false,12637504⟩,⟨false,12715547⟩⟩, ⟨⟨true,1458201⟩,⟨true,1447976⟩⟩,
        ⟨⟨false,166098⟩,⟨false,167448⟩⟩, ⟨⟨true,19266⟩,⟨true,19059⟩⟩,
        ⟨⟨false,2167⟩,⟨false,2240⟩⟩, ⟨⟨true,282⟩,⟨true,226⟩⟩], [
        ⟨⟨false,5775641989429⟩,⟨false,5782624710358⟩⟩,
        ⟨⟨true,657943523177⟩,⟨true,656624965024⟩⟩,
        ⟨⟨false,74751117565⟩,⟨false,74961743934⟩⟩, ⟨⟨true,8552092042⟩,⟨true,8521092473⟩⟩,
        ⟨⟨false,972620525⟩,⟨false,976967216⟩⟩, ⟨⟨true,111751959⟩,⟨true,111161544⟩⟩,
        ⟨⟨false,12720963⟩,⟨false,12799410⟩⟩, ⟨⟨true,1467844⟩,⟨true,1457558⟩⟩,
        ⟨⟨false,167198⟩,⟨false,168558⟩⟩, ⟨⟨true,19394⟩,⟨true,19188⟩⟩,
        ⟨⟨false,2183⟩,⟨false,2257⟩⟩, ⟨⟨true,283⟩,⟨true,227⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9395437626139⟩,⟨false,9406259146011⟩⟩, [
        ⟨⟨false,9340341602794⟩,⟨false,9351179544573⟩⟩,
        ⟨⟨true,1011271105141⟩,⟨true,1009262113213⟩⟩,
        ⟨⟨false,109689943220⟩,⟨false,110000094039⟩⟩,
        ⟨⟨true,12031987976⟩,⟨true,11987974959⟩⟩, ⟨⟨false,1317122952⟩,⟨false,1323079718⟩⟩,
        ⟨⟨true,146223831⟩,⟨true,145441127⟩⟩, ⟨⟨false,16136279⟩,⟨false,16237161⟩⟩,
        ⟨⟨true,1811102⟩,⟨true,1798221⟩⟩, ⟨⟨false,201203⟩,⟨false,202884⟩⟩,
        ⟨⟨true,22850⟩,⟨true,22562⟩⟩, ⟨⟨false,2494⟩,⟨false,2624⟩⟩, ⟨⟨true,346⟩,⟨true,235⟩⟩], [
        ⟨⟨false,9395437626139⟩,⟨false,9406259146011⟩⟩,
        ⟨⟨true,1017296015767⟩,⟨true,1015283699835⟩⟩,
        ⟨⟨false,110351554143⟩,⟨false,110662636831⟩⟩,
        ⟨⟨true,12105213060⟩,⟨true,12061034079⟩⟩, ⟨⟨false,1325228863⟩,⟨false,1331211092⟩⟩,
        ⟨⟨true,147130824⟩,⟨true,146344482⟩⟩, ⟨⟨false,16237373⟩,⟨false,16338752⟩⟩,
        ⟨⟨true,1822525⟩,⟨true,1809576⟩⟩, ⟨⟨false,202480⟩,⟨false,204174⟩⟩,
        ⟨⟨true,22996⟩,⟨true,22710⟩⟩, ⟨⟨false,2516⟩,⟨false,2641⟩⟩, ⟨⟨true,347⟩,⟨true,236⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11643455254129⟩,⟨false,11656327157639⟩⟩, [
        ⟨⟨false,11580334392894⟩,⟨false,11593229047538⟩⟩,
        ⟨⟨true,1200656464092⟩,⟨true,1198289270950⟩⟩,
        ⟨⟨false,125681266374⟩,⟨false,126037632998⟩⟩,
        ⟨⟨true,13393438761⟩,⟨true,13344131739⟩⟩, ⟨⟨false,1432410027⟩,⟨false,1438935884⟩⟩,
        ⟨⟨true,156106346⟩,⟨true,155264791⟩⟩, ⟨⟨false,16975269⟩,⟨false,17082110⟩⟩,
        ⟨⟨true,1883520⟩,⟨true,1870021⟩⟩, ⟨⟨false,207343⟩,⟨false,209123⟩⟩,
        ⟨⟨true,23409⟩,⟨true,23066⟩⟩, ⟨⟨false,2513⟩,⟨false,2696⟩⟩, ⟨⟨true,378⟩,⟨true,219⟩⟩], [
        ⟨⟨false,11643455254129⟩,⟨false,11656327157639⟩⟩,
        ⟨⟨true,1207362084971⟩,⟨true,1204991415178⟩⟩,
        ⟨⟨false,126400732028⟩,⟨false,126758103147⟩⟩,
        ⟨⟨true,13471605078⟩,⟨true,13422120731⟩⟩, ⟨⟨false,1440936985⟩,⟨false,1447489726⟩⟩,
        ⟨⟨true,157049543⟩,⟨true,156204185⟩⟩, ⟨⟨false,17079455⟩,⟨false,17186807⟩⟩,
        ⟨⟨true,1895213⟩,⟨true,1881643⟩⟩, ⟨⟨false,208641⟩,⟨false,210437⟩⟩,
        ⟨⟨true,23556⟩,⟨true,23218⟩⟩, ⟨⟨false,2535⟩,⟨false,2713⟩⟩, ⟨⟨true,379⟩,⟨true,220⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13026853576202⟩,⟨false,13040782044307⟩⟩, [
        ⟨⟨false,12960365894781⟩,⟨false,12974321072964⟩⟩,
        ⟨⟨true,1296897806233⟩,⟨true,1294348315799⟩⟩,
        ⟨⟨false,132392400964⟩,⟨false,132769255976⟩⟩,
        ⟨⟨true,13866004596⟩,⟨true,13814705042⟩⟩, ⟨⟨false,1465522499⟩,⟨false,1472228592⟩⟩,
        ⟨⟨true,158459973⟩,⟨true,157602771⟩⟩, ⟨⟨false,17140881⟩,⟨false,17249071⟩⟩,
        ⟨⟨true,1895418⟩,⟨true,1881775⟩⟩, ⟨⟨false,208156⟩,⟨false,209997⟩⟩,
        ⟨⟨true,23493⟩,⟨true,23101⟩⟩, ⟨⟨false,2497⟩,⟨false,2728⟩⟩, ⟨⟨true,410⟩,⟨true,203⟩⟩], [
        ⟨⟨false,13026853576202⟩,⟨false,13040782044307⟩⟩,
        ⟨⟨true,1303839505754⟩,⟨true,1301286537027⟩⟩,
        ⟨⟨false,133128478574⟩,⟨false,133506358266⟩⟩,
        ⟨⟨true,13945346726⟩,⟨true,13893866973⟩⟩, ⟨⟨false,1474132551⟩,⟨false,1480865834⟩⟩,
        ⟨⟨true,159409104⟩,⟨true,158548070⟩⟩, ⟨⟨false,17245486⟩,⟨false,17354190⟩⟩,
        ⟨⟨true,1907140⟩,⟨true,1893426⟩⟩, ⟨⟨false,209459⟩,⟨false,211312⟩⟩,
        ⟨⟨true,23640⟩,⟨true,23254⟩⟩, ⟨⟨false,2519⟩,⟨false,2745⟩⟩, ⟨⟨true,411⟩,⟨true,204⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13870434299861⟩,⟨false,13884881977568⟩⟩, [
        ⟨⟨false,13802672855996⟩,⟨false,13817149395183⟩⟩,
        ⟨⟨true,1343095807869⟩,⟨true,1340454796504⟩⟩,
        ⟨⟨false,134931506201⟩,⟨false,135316969164⟩⟩,
        ⟨⟨true,14007335842⟩,⟨true,13955356225⟩⟩, ⟨⟨false,1473357743⟩,⟨false,1480113383⟩⟩,
        ⟨⟨true,158902268⟩,⟨true,158041589⟩⟩, ⟨⟨false,17165569⟩,⟨false,17274022⟩⟩,
        ⟨⟨true,1896855⟩,⟨true,1883151⟩⟩, ⟨⟨false,208210⟩,⟨false,210103⟩⟩,
        ⟨⟨true,23525⟩,⟨true,23085⟩⟩, ⟨⟨false,2481⟩,⟨false,2760⟩⟩, ⟨⟨true,442⟩,⟨true,187⟩⟩], [
        ⟨⟨false,13870434299861⟩,⟨false,13884881977568⟩⟩,
        ⟨⟨true,1350108049590⟩,⟨true,1347463576622⟩⟩,
        ⟨⟨false,135671514444⟩,⟨false,136058007017⟩⟩,
        ⟨⟨true,14086898735⟩,⟨true,14034738303⟩⟩, ⟨⟨false,1481980183⟩,⟨false,1488763074⟩⟩,
        ⟨⟨true,159852106⟩,⟨true,158987588⟩⟩, ⟨⟨false,17270214⟩,⟨false,17379184⟩⟩,
        ⟨⟨true,1908579⟩,⟨true,1894803⟩⟩, ⟨⟨false,209513⟩,⟨false,211419⟩⟩,
        ⟨⟨true,23672⟩,⟨true,23238⟩⟩, ⟨⟨false,2503⟩,⟨false,2777⟩⟩, ⟨⟨true,443⟩,⟨true,188⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14380161629197⟩,⟨false,14394847500989⟩⟩, [
        ⟨⟨false,14311990938408⟩,⟨false,14326706678343⟩⟩,
        ⟨⟨true,1363403889311⟩,⟨true,1360717248753⟩⟩,
        ⟨⟨false,135746980230⟩,⟨false,136135785674⟩⟩,
        ⟨⟨true,14040715402⟩,⟨true,13988536309⟩⟩, ⟨⟨false,1474721651⟩,⟨false,1481488216⟩⟩,
        ⟨⟨true,158959454⟩,⟨true,158098173⟩⟩, ⟨⟨false,17167918⟩,⟨false,17276442⟩⟩,
        ⟨⟨true,1896981⟩,⟨true,1883227⟩⟩, ⟨⟨false,208194⟩,⟨false,210135⟩⟩,
        ⟨⟨true,23557⟩,⟨true,23069⟩⟩, ⟨⟨false,2465⟩,⟨false,2792⟩⟩, ⟨⟨true,474⟩,⟨true,171⟩⟩], [
        ⟨⟨false,14380161629197⟩,⟨false,14394847500989⟩⟩,
        ⟨⟨true,1370432773691⟩,⟨true,1367742680152⟩⟩,
        ⟨⟨false,136487672941⟩,⟨false,136877509012⟩⟩,
        ⟨⟨true,14120306800⟩,⟨true,14067946789⟩⟩, ⟨⟨false,1483345277⟩,⟨false,1490139104⟩⟩,
        ⟨⟨true,159909343⟩,⟨true,159044221⟩⟩, ⟨⟨false,17272565⟩,⟨false,17381604⟩⟩,
        ⟨⟨true,1908705⟩,⟨true,1894879⟩⟩, ⟨⟨false,209497⟩,⟨false,211451⟩⟩,
        ⟨⟨true,23704⟩,⟨true,23222⟩⟩, ⟨⟨false,2487⟩,⟨false,2809⟩⟩, ⟨⟨true,475⟩,⟨true,172⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14685359190427⟩,⟨false,14700142477567⟩⟩, [
        ⟨⟨false,14617091789434⟩,⟨false,14631905321474⟩⟩,
        ⟨⟨true,1370975636950⟩,⟨true,1368266135621⟩⟩,
        ⟨⟨false,135939427461⟩,⟨false,136329358122⟩⟩,
        ⟨⟨true,14045797323⟩,⟨true,13993573971⟩⟩, ⟨⟨false,1474856552⟩,⟨false,1481624743⟩⟩,
        ⟨⟨true,158963211⟩,⟨true,158101840⟩⟩, ⟨⟨false,17167997⟩,⟨false,17276571⟩⟩,
        ⟨⟨true,1897013⟩,⟨true,1883211⟩⟩, ⟨⟨false,208178⟩,⟨false,210167⟩⟩,
        ⟨⟨true,23589⟩,⟨true,23053⟩⟩, ⟨⟨false,2449⟩,⟨false,2824⟩⟩, ⟨⟨true,506⟩,⟨true,155⟩⟩], [
        ⟨⟨false,14685359190427⟩,⟨false,14700142477567⟩⟩,
        ⟨⟨true,1378007050643⟩,⟨true,1375294098393⟩⟩,
        ⟨⟨false,136680187958⟩,⟨false,137071149410⟩⟩,
        ⟨⟨true,14125390583⟩,⟨true,14072986298⟩⟩, ⟨⟨false,1483480231⟩,⟨false,1490275682⟩⟩,
        ⟨⟨true,159913102⟩,⟨true,159047889⟩⟩, ⟨⟨false,17272644⟩,⟨false,17381733⟩⟩,
        ⟨⟨true,1908737⟩,⟨true,1894863⟩⟩, ⟨⟨false,209481⟩,⟨false,211483⟩⟩,
        ⟨⟨true,23736⟩,⟨true,23206⟩⟩, ⟨⟨false,2471⟩,⟨false,2841⟩⟩, ⟨⟨true,507⟩,⟨true,156⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14866433177792⟩,⟨false,14881247456711⟩⟩, [
        ⟨⟨false,14798155603220⟩,⟨false,14813000204952⟩⟩,
        ⟨⟨true,1372728299048⟩,⟨true,1370007082115⟩⟩,
        ⟨⟨false,135959568798⟩,⟨false,136349753600⟩⟩,
        ⟨⟨true,14046058446⟩,⟨true,13993830264⟩⟩, ⟨⟨false,1474859980⟩,⟨false,1481628294⟩⟩,
        ⟨⟨true,158963287⟩,⟨true,158101867⟩⟩, ⟨⟨false,17167981⟩,⟨false,17276603⟩⟩,
        ⟨⟨true,1897045⟩,⟨true,1883195⟩⟩, ⟨⟨false,208162⟩,⟨false,210199⟩⟩,
        ⟨⟨true,23621⟩,⟨true,23037⟩⟩, ⟨⟨false,2433⟩,⟨false,2856⟩⟩, ⟨⟨true,538⟩,⟨true,139⟩⟩], [
        ⟨⟨false,14866433177792⟩,⟨false,14881247456711⟩⟩,
        ⟨⟨true,1379759842077⟩,⟨true,1377035174262⟩⟩,
        ⟨⟨false,136700331033⟩,⟨false,137091546641⟩⟩,
        ⟨⟨true,14125651732⟩,⟨true,14073242616⟩⟩, ⟨⟨false,1483483659⟩,⟨false,1490279234⟩⟩,
        ⟨⟨true,159913178⟩,⟨true,159047916⟩⟩, ⟨⟨false,17272628⟩,⟨false,17381765⟩⟩,
        ⟨⟨true,1908769⟩,⟨true,1894847⟩⟩, ⟨⟨false,209465⟩,⟨false,211515⟩⟩,
        ⟨⟨true,23768⟩,⟨true,23190⟩⟩, ⟨⟨false,2455⟩,⟨false,2873⟩⟩, ⟨⟨true,539⟩,⟨true,140⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14972880036645⟩,⟨false,14987711534123⟩⟩, [
        ⟨⟨false,14904599781253⟩,⟨false,14919461631990⟩⟩,
        ⟨⟨true,1372138910097⟩,⟨true,1369411017497⟩⟩,
        ⟨⟨false,135964858572⟩,⟨false,136355125970⟩⟩,
        ⟨⟨true,14046005080⟩,⟨true,13993775688⟩⟩, ⟨⟨false,1474860539⟩,⟨false,1481628914⟩⟩,
        ⟨⟨true,158963300⟩,⟨true,158101832⟩⟩, ⟨⟨false,17167965⟩,⟨false,17276635⟩⟩,
        ⟨⟨true,1897062⟩,⟨true,1883164⟩⟩, ⟨⟨false,208146⟩,⟨false,210231⟩⟩,
        ⟨⟨true,23638⟩,⟨true,23006⟩⟩, ⟨⟨false,2417⟩,⟨false,2888⟩⟩, ⟨⟨true,555⟩,⟨true,108⟩⟩], [
        ⟨⟨false,14972880036645⟩,⟨false,14987711534123⟩⟩,
        ⟨⟨true,1379170426007⟩,⟨true,1376439082788⟩⟩,
        ⟨⟨false,136705621102⟩,⟨false,137096919306⟩⟩,
        ⟨⟨true,14125598364⟩,⟨true,14073188035⟩⟩, ⟨⟨false,1483484218⟩,⟨false,1490279854⟩⟩,
        ⟨⟨true,159913191⟩,⟨true,159047881⟩⟩, ⟨⟨false,17272612⟩,⟨false,17381797⟩⟩,
        ⟨⟨true,1908786⟩,⟨true,1894816⟩⟩, ⟨⟨false,209449⟩,⟨false,211547⟩⟩,
        ⟨⟨true,23785⟩,⟨true,23159⟩⟩, ⟨⟨false,2439⟩,⟨false,2905⟩⟩, ⟨⟨true,556⟩,⟨true,109⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15034881934135⟩,⟨false,15049733310564⟩⟩, [
        ⟨⟨false,14966587541947⟩,⟨false,14981469349182⟩⟩,
        ⟨⟨true,1370847337569⟩,⟨true,1368115116489⟩⟩,
        ⟨⟨false,135992966300⟩,⟨false,136383402860⟩⟩,
        ⟨⟨true,14045368723⟩,⟨true,13993133660⟩⟩, ⟨⟨false,1474875438⟩,⟨false,1481644026⟩⟩,
        ⟨⟨true,158962965⟩,⟨true,158101443⟩⟩, ⟨⟨false,17167952⟩,⟨false,17276670⟩⟩,
        ⟨⟨true,1897078⟩,⟨true,1883132⟩⟩, ⟨⟨false,208130⟩,⟨false,210263⟩⟩,
        ⟨⟨true,23654⟩,⟨true,22974⟩⟩, ⟨⟨false,2401⟩,⟨false,2920⟩⟩, ⟨⟨true,571⟩,⟨true,76⟩⟩], [
        ⟨⟨false,15034881934135⟩,⟨false,15049733310564⟩⟩,
        ⟨⟨true,1377878533385⟩,⟨true,1375142862597⟩⟩,
        ⟨⟨false,136733736333⟩,⟨false,137125203700⟩⟩,
        ⟨⟨true,14124961824⟩,⟨true,14072545824⟩⟩, ⟨⟨false,1483499123⟩,⟨false,1490294970⟩⟩,
        ⟨⟨true,159912855⟩,⟨true,159047492⟩⟩, ⟨⟨false,17272599⟩,⟨false,17381832⟩⟩,
        ⟨⟨true,1908802⟩,⟨true,1894784⟩⟩, ⟨⟨false,209433⟩,⟨false,211579⟩⟩,
        ⟨⟨true,23801⟩,⟨true,23127⟩⟩, ⟨⟨false,2423⟩,⟨false,2937⟩⟩, ⟨⟨true,572⟩,⟨true,77⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15070667507545⟩,⟨false,15085536208914⟩⟩, [
        ⟨⟨false,15002349215718⟩,⟨false,15017248425690⟩⟩,
        ⟨⟨true,1369552078258⟩,⟨true,1366816932286⟩⟩,
        ⟨⟨false,136040574119⟩,⟨false,136431204373⟩⟩,
        ⟨⟨true,14043593371⟩,⟨true,13991348055⟩⟩, ⟨⟨false,1474942549⟩,⟨false,1481711680⟩⟩,
        ⟨⟨true,158960419⟩,⟨true,158098824⟩⟩, ⟨⟨false,17168028⟩,⟨false,17276795⟩⟩,
        ⟨⟨true,1897094⟩,⟨true,1883100⟩⟩, ⟨⟨false,208114⟩,⟨false,210295⟩⟩,
        ⟨⟨true,23670⟩,⟨true,22942⟩⟩, ⟨⟨false,2385⟩,⟨false,2952⟩⟩, ⟨⟨true,587⟩,⟨true,44⟩⟩], [
        ⟨⟨false,15070667507545⟩,⟨false,15085536208914⟩⟩,
        ⟨⟨true,1376582382905⟩,⟨true,1373843788443⟩⟩,
        ⟨⟨false,136781377850⟩,⟨false,137173038922⟩⟩,
        ⟨⟨true,14123185181⟩,⟨true,14070758929⟩⟩, ⟨⟨false,1483566283⟩,⟨false,1490362674⟩⟩,
        ⟨⟨true,159910305⟩,⟨true,159044869⟩⟩, ⟨⟨false,17272675⟩,⟨false,17381957⟩⟩,
        ⟨⟨true,1908818⟩,⟨true,1894752⟩⟩, ⟨⟨false,209417⟩,⟨false,211611⟩⟩,
        ⟨⟨true,23817⟩,⟨true,23095⟩⟩, ⟨⟨false,2407⟩,⟨false,2969⟩⟩, ⟨⟨true,588⟩,⟨true,45⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15091133925937⟩,⟨false,15106015977559⟩⟩, [
        ⟨⟨false,15022788039836⟩,⟨false,15037700659867⟩⟩,
        ⟨⟨true,1368495673515⟩,⟨true,1365758505414⟩⟩,
        ⟨⟨false,136095573920⟩,⟨false,136486385685⟩⟩,
        ⟨⟨true,14040708865⟩,⟨true,13988450185⟩⟩, ⟨⟨false,1475094906⟩,⟨false,1481864978⟩⟩,
        ⟨⟨true,158952336⟩,⟨true,158090636⟩⟩, ⟨⟨false,17168440⟩,⟨false,17277257⟩⟩,
        ⟨⟨true,1897095⟩,⟨true,1883053⟩⟩, ⟨⟨false,208098⟩,⟨false,210327⟩⟩,
        ⟨⟨true,23686⟩,⟨true,22910⟩⟩, ⟨⟨false,2369⟩,⟨false,2984⟩⟩, ⟨⟨true,603⟩,⟨true,12⟩⟩], [
        ⟨⟨false,15091133925937⟩,⟨false,15106015977559⟩⟩,
        ⟨⟨true,1375524531018⟩,⟨true,1372783915506⟩⟩,
        ⟨⟨false,136836454097⟩,⟨false,137228296722⟩⟩,
        ⟨⟨true,14120296606⟩,⟨true,14067856985⟩⟩, ⟨⟨false,1483718857⟩,⟨false,1490516191⟩⟩,
        ⟨⟨true,159902212⟩,⟨true,159036668⟩⟩, ⟨⟨false,17273087⟩,⟨false,17382419⟩⟩,
        ⟨⟨true,1908819⟩,⟨true,1894705⟩⟩, ⟨⟨false,209401⟩,⟨false,211643⟩⟩,
        ⟨⟨true,23833⟩,⟨true,23063⟩⟩, ⟨⟨false,2391⟩,⟨false,3001⟩⟩, ⟨⟨true,604⟩,⟨true,13⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15102732552926⟩,⟨false,15117624174885⟩⟩, [
        ⟨⟨false,15034360308057⟩,⟨false,15049282537378⟩⟩,
        ⟨⟨true,1367717611436⟩,⟨true,1364979012101⟩⟩,
        ⟨⟨false,136148114263⟩,⟨false,136539080814⟩⟩,
        ⟨⟨true,14037145385⟩,⟨true,13984872238⟩⟩, ⟨⟨false,1475337643⟩,⟨false,1482108988⟩⟩,
        ⟨⟨true,158935752⟩,⟨true,158073902⟩⟩, ⟨⟨false,17169559⟩,⟨false,17278429⟩⟩,
        ⟨⟨true,1897040⟩,⟨true,1882950⟩⟩, ⟨⟨false,208082⟩,⟨false,210359⟩⟩,
        ⟨⟨true,23702⟩,⟨true,22878⟩⟩, ⟨⟨false,2353⟩,⟨false,3016⟩⟩, ⟨⟨true,619⟩,⟨false,20⟩⟩], [
        ⟨⟨false,15102732552926⟩,⟨false,15117624174885⟩⟩,
        ⟨⟨true,1374744681140⟩,⟨true,1372002635117⟩⟩,
        ⟨⟨false,136889116222⟩,⟨false,137281113727⟩⟩,
        ⟨⟨true,14116724794⟩,⟨true,14064270690⟩⟩, ⟨⟨false,1483962164⟩,⟨false,1490760777⟩⟩,
        ⟨⟨true,159885588⟩,⟨true,159019895⟩⟩, ⟨⟨false,17274206⟩,⟨false,17383594⟩⟩,
        ⟨⟨true,1908764⟩,⟨true,1894601⟩⟩, ⟨⟨false,209385⟩,⟨false,211675⟩⟩,
        ⟨⟨true,23849⟩,⟨true,23031⟩⟩, ⟨⟨false,2375⟩,⟨false,3033⟩⟩, ⟨⟨true,620⟩,⟨false,19⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15109245869398⟩,⟨false,15124144021688⟩⟩, [
        ⟨⟨false,15040851193412⟩,⟨false,15055779974830⟩⟩,
        ⟨⟨true,1367179740890⟩,⟨true,1364440133371⟩⟩,
        ⟨⟨false,136192814386⟩,⟨false,136583905438⟩⟩,
        ⟨⟨true,14033419773⟩,⟨true,13981132649⟩⟩, ⟨⟨false,1475649061⟩,⟨false,1482421891⟩⟩,
        ⟨⟨true,158909666⟩,⟨true,158047624⟩⟩, ⟨⟨false,17171730⟩,⟨false,17280662⟩⟩,
        ⟨⟨true,1896879⟩,⟨true,1882740⟩⟩, ⟨⟨false,208073⟩,⟨false,210398⟩⟩,
        ⟨⟨true,23718⟩,⟨true,22846⟩⟩, ⟨⟨false,2337⟩,⟨false,3048⟩⟩, ⟨⟨true,635⟩,⟨false,52⟩⟩], [
        ⟨⟨false,15109245869398⟩,⟨false,15124144021688⟩⟩,
        ⟨⟨true,1374204940962⟩,⟨true,1371461886870⟩⟩,
        ⟨⟨false,136933972628⟩,⟨false,137326094781⟩⟩,
        ⟨⟨true,14112986078⟩,⟨true,14060517977⟩⟩, ⟨⟨false,1484274682⟩,⟨false,1491074787⟩⟩,
        ⟨⟨true,159859408⟩,⟨true,158993523⟩⟩, ⟨⟨false,17276386⟩,⟨false,17385836⟩⟩,
        ⟨⟨true,1908603⟩,⟨true,1894391⟩⟩, ⟨⟨false,209376⟩,⟨false,211714⟩⟩,
        ⟨⟨true,23865⟩,⟨true,22999⟩⟩, ⟨⟨false,2359⟩,⟨false,3065⟩⟩, ⟨⟨true,636⟩,⟨false,51⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15112870206972⟩,⟨false,15127772653246⟩⟩, [
        ⟨⟨false,15044457898266⟩,⟨false,15059390983625⟩⟩,
        ⟨⟨true,1366824202506⟩,⟨true,1364083897339⟩⟩,
        ⟨⟨false,136227935095⟩,⟨false,136619122670⟩⟩,
        ⟨⟨true,14029943349⟩,⟨true,13977643701⟩⟩, ⟨⟨false,1475993883⟩,⟨false,1482768275⟩⟩,
        ⟨⟨true,158875413⟩,⟨true,158013142⟩⟩, ⟨⟨false,17175121⟩,⟨false,17284122⟩⟩,
        ⟨⟨true,1896563⟩,⟨true,1882373⟩⟩, ⟨⟨false,208082⟩,⟨false,210455⟩⟩,
        ⟨⟨true,23734⟩,⟨true,22814⟩⟩, ⟨⟨false,2321⟩,⟨false,3080⟩⟩, ⟨⟨true,651⟩,⟨false,84⟩⟩], [
        ⟨⟨false,15112870206972⟩,⟨false,15127772653246⟩⟩,
        ⟨⟨true,1373847657140⟩,⟨true,1371103904988⟩⟩,
        ⟨⟨false,136969266474⟩,⟨false,137361485335⟩⟩,
        ⟨⟨true,14109492446⟩,⟨true,14057011784⟩⟩, ⟨⟨false,1484621219⟩,⟨false,1491422890⟩⟩,
        ⟨⟨true,159824981⟩,⟨true,158958872⟩⟩, ⟨⟨false,17279793⟩,⟨false,17389312⟩⟩,
        ⟨⟨true,1908285⟩,⟨true,1894022⟩⟩, ⟨⟨false,209385⟩,⟨false,211772⟩⟩,
        ⟨⟨true,23881⟩,⟨true,22967⟩⟩, ⟨⟨false,2343⟩,⟨false,3097⟩⟩, ⟨⟨true,652⟩,⟨false,83⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15114868623272⟩,⟨false,15129773810537⟩⟩, [
        ⟨⟨false,15046443247302⟩,⟨false,15061379076473⟩⟩,
        ⟨⟨true,1366597140354⟩,⟨true,1363856362413⟩⟩,
        ⟨⟨false,136253944381⟩,⟨false,136645204674⟩⟩,
        ⟨⟨true,14026959449⟩,⟨true,13974649207⟩⟩, ⟨⟨false,1476336729⟩,⟨false,1483112634⟩⟩,
        ⟨⟨true,158835977⟩,⟨true,157973462⟩⟩, ⟨⟨false,17179646⟩,⟨false,17288720⟩⟩,
        ⟨⟨true,1896062⟩,⟨true,1881821⟩⟩, ⟨⟨false,208119⟩,⟨false,210540⟩⟩,
        ⟨⟨true,23750⟩,⟨true,22782⟩⟩, ⟨⟨false,2305⟩,⟨false,3112⟩⟩, ⟨⟨true,667⟩,⟨false,116⟩⟩], [
        ⟨⟨false,15114868623272⟩,⟨false,15129773810537⟩⟩,
        ⟨⟨true,1373619095821⟩,⟨true,1370874870123⟩⟩,
        ⟨⟨false,136995448026⟩,⟨false,137387739813⟩⟩,
        ⟨⟨true,14106488718⟩,⟨true,14053997425⟩⟩, ⟨⟨false,1484966352⟩,⟨false,1491769538⟩⟩,
        ⟨⟨true,159785283⟩,⟨true,158918925⟩⟩, ⟨⟨false,17284346⟩,⟨false,17393941⟩⟩,
        ⟨⟨true,1907781⟩,⟨true,1893466⟩⟩, ⟨⟨false,209422⟩,⟨false,211858⟩⟩,
        ⟨⟨true,23897⟩,⟨true,22935⟩⟩, ⟨⟨false,2327⟩,⟨false,3129⟩⟩, ⟨⟨true,668⟩,⟨false,115⟩⟩,
        ⟨⟨true,237⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,1001340946725⟩,⟨true,991523878620⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1001340946725⟩,⟨true,991523878620⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z5B0
