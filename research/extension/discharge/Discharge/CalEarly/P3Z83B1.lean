import Discharge.CalEarly.P3Z83D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z83B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z83D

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

private def midA : Iv := ⟨⟨false,22674688522386⟩,⟨false,22676727174265⟩⟩
private def halfA : Iv := ⟨⟨false,4014777018883⟩,⟨false,4014840303926⟩⟩
private def midB : Iv := ⟨⟨false,30730760384843⟩,⟨false,30731811353304⟩⟩
private def halfB : Iv := ⟨⟨false,4040243875112⟩,⟨false,4041294843573⟩⟩
private def midDiff : Iv := ⟨⟨true,8056071862459⟩,⟨true,8055084179037⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140440697966⟩,⟨true,4140384409412⟩⟩,
    ⟨⟨false,132043338187⟩,⟨false,132044264016⟩⟩, ⟨⟨false,1179292656⟩,⟨false,1179383528⟩⟩,
    ⟨⟨true,13614015⟩,⟨true,13613885⟩⟩, ⟨⟨true,1047388⟩,⟨true,1047295⟩⟩,
    ⟨⟨false,10898⟩,⟨false,10902⟩⟩, ⟨⟨false,1361⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140386208685⟩,⟨false,4140438934551⟩⟩,
    ⟨⟨false,128256679385⟩,⟨false,128292693253⟩⟩, ⟨⟨false,1390020405⟩,⟨false,1390691189⟩⟩,
    ⟨⟨true,11227968⟩,⟨true,11215290⟩⟩, ⟨⟨true,1186715⟩,⟨true,1185441⟩⟩,
    ⟨⟨false,4138⟩,⟨false,4162⟩⟩, ⟨⟨false,1725⟩,⟨false,1734⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1837827688537⟩,⟨false,1838432786813⟩⟩, [
        ⟨⟨false,1826282123135⟩,⟨false,1826893368502⟩⟩,
        ⟨⟨true,204963677676⟩,⟨true,204794518699⟩⟩,
        ⟨⟨false,22996693388⟩,⟨false,23027219963⟩⟩, ⟨⟨true,2590610452⟩,⟨true,2585854746⟩⟩,
        ⟨⟨false,291157950⟩,⟨false,291845439⟩⟩, ⟨⟨true,32922090⟩,⟨true,32827067⟩⟩,
        ⟨⟨false,3705996⟩,⟨false,3718774⟩⟩, ⟨⟨true,420624⟩,⟨true,418915⟩⟩,
        ⟨⟨false,47401⟩,⟨false,47651⟩⟩, ⟨⟨true,5426⟩,⟨true,5354⟩⟩,
        ⟨⟨false,584⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1837827688537⟩,⟨false,1838432786813⟩⟩,
        ⟨⟨true,206261898366⟩,⟨true,206092765833⟩⟩,
        ⟨⟨false,23142872524⟩,⟨false,23173472439⟩⟩, ⟨⟨true,2607108831⟩,⟨true,2602336085⟩⟩,
        ⟨⟨false,293018626⟩,⟨false,293709051⟩⟩, ⟨⟨true,33132872⟩,⟨true,33037404⟩⟩,
        ⟨⟨false,3729808⟩,⟨false,3742643⟩⟩, ⟨⟨true,423330⟩,⟨true,421616⟩⟩,
        ⟨⟨false,47706⟩,⟨false,47959⟩⟩, ⟨⟨true,5459⟩,⟨true,5386⟩⟩,
        ⟨⟨false,587⟩,⟨false,642⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3175094945936⟩,⟨false,3176089484270⟩⟩, [
        ⟨⟨false,3157174745467⟩,⟨false,3158179843026⟩⟩,
        ⟨⟨true,334991572596⟩,⟨true,334710706073⟩⟩,
        ⟨⟨false,35701793035⟩,⟨false,35750576798⟩⟩, ⟨⟨true,3837875738⟩,⟨true,3830596264⟩⟩,
        ⟨⟨false,413325725⟩,⟨false,414334740⟩⟩, ⟨⟨true,44972691⟩,⟨true,44838609⟩⟩,
        ⟨⟨false,4889005⟩,⟨false,4906407⟩⟩, ⟨⟨true,537885⟩,⟨true,535614⟩⟩,
        ⟨⟨false,58915⟩,⟨false,59266⟩⟩, ⟨⟨true,6599⟩,⟨true,6472⟩⟩,
        ⟨⟨false,673⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3175094945936⟩,⟨false,3176089484270⟩⟩,
        ⟨⟨true,336914269608⟩,⟨true,336633492406⟩⟩,
        ⟨⟨false,35909269362⟩,⟨false,35958157350⟩⟩, ⟨⟨true,3860407678⟩,⟨true,3853104400⟩⟩,
        ⟨⟨false,415779990⟩,⟨false,416792979⟩⟩, ⟨⟨true,45242180⟩,⟨true,45107508⟩⟩,
        ⟨⟨false,4918606⟩,⟨false,4936083⟩⟩, ⟨⟨true,541167⟩,⟨true,538887⟩⟩,
        ⟨⟨false,59277⟩,⟨false,59631⟩⟩, ⟨⟨true,6637⟩,⟨true,6510⟩⟩,
        ⟨⟨false,676⟩,⟨false,780⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4140067727257⟩,⟨false,4141306637482⟩⟩, [
        ⟨⟨false,4118814789416⟩,⟨false,4120067239753⟩⟩,
        ⟨⟨true,414904468119⟩,⟨true,414550158306⟩⟩,
        ⟨⟨false,42347341196⟩,⟨false,42406761219⟩⟩, ⟨⟨true,4393696409⟩,⟨true,4385141859⟩⟩,
        ⟨⟨false,459715119⟩,⟨false,460864096⟩⟩, ⟨⟨true,48877348⟩,⟨true,48728638⟩⟩,
        ⟨⟨false,5215969⟩,⟨false,5234879⟩⟩, ⟨⟨true,565594⟩,⟨true,563146⟩⟩,
        ⟨⟨false,61218⟩,⟨false,61629⟩⟩, ⟨⟨true,6823⟩,⟨true,6644⟩⟩,
        ⟨⟨false,665⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4140067727257⟩,⟨false,4141306637482⟩⟩,
        ⟨⟨true,417105217384⟩,⟨true,416751050717⟩⟩,
        ⟨⟨false,42578082098⟩,⟨false,42637618554⟩⟩, ⟨⟨true,4418181705⟩,⟨true,4409600892⟩⟩,
        ⟨⟨false,462333372⟩,⟨false,463486647⟩⟩, ⟨⟨true,49160693⟩,⟨true,49011353⟩⟩,
        ⟨⟨false,5246736⟩,⟨false,5265724⟩⟩, ⟨⟨true,568974⟩,⟨true,566519⟩⟩,
        ⟨⟨false,61586⟩,⟨false,62004⟩⟩, ⟨⟨true,6862⟩,⟨true,6683⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4830618072418⟩,⟨false,4832005665569⟩⟩, [
        ⟨⟨false,4807744783822⟩,⟨false,4809147807773⟩⟩,
        ⟨⟨true,462049977985⟩,⟨true,461647461983⟩⟩,
        ⟨⟨false,45579298811⟩,⟨false,45644711382⟩⟩, ⟨⟨true,4616914132⟩,⟨true,4607756128⟩⟩,
        ⟨⟨false,475104476⟩,⟨false,476308780⟩⟩, ⟨⟨true,49949813⟩,⟨true,49796266⟩⟩,
        ⟨⟨false,5290274⟩,⟨false,5309623⟩⟩, ⟨⟨true,570840⟩,⟨true,568313⟩⟩,
        ⟨⟨false,61559⟩,⟨false,62021⟩⟩, ⟨⟨true,6872⟩,⟨true,6645⟩⟩,
        ⟨⟨false,649⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4830618072418⟩,⟨false,4832005665569⟩⟩,
        ⟨⟨true,464362301986⟩,⟨true,463959963226⟩⟩,
        ⟨⟨false,45817755297⟩,⟨false,45883288781⟩⟩, ⟨⟨true,4641935500⟩,⟨true,4632750439⟩⟩,
        ⟨⟨false,477759994⟩,⟨false,478968683⟩⟩, ⟨⟨true,50235771⟩,⟨true,50081584⟩⟩,
        ⟨⟨false,5321226⟩,⟨false,5340652⟩⟩, ⟨⟨true,574233⟩,⟨true,571701⟩⟩,
        ⟨⟨false,61927⟩,⟨false,62396⟩⟩, ⟨⟨true,6911⟩,⟨true,6684⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5320689135726⟩,⟨false,5322163680369⟩⟩, [
        ⟨⟨false,5297105766352⟩,⟨false,5298596851903⟩⟩,
        ⟨⟨true,488327215886⟩,⟨true,487893040500⟩⟩,
        ⟨⟨false,46995688757⟩,⟨false,47064319086⟩⟩, ⟨⟨true,4694075082⟩,⟨true,4684657366⟩⟩,
        ⟨⟨false,479304141⟩,⟨false,480527468⟩⟩, ⟨⟨true,50181783⟩,⟨true,50026885⟩⟩,
        ⟨⟨false,5302990⟩,⟨false,5322460⟩⟩, ⟨⟨true,571575⟩,⟨true,568995⟩⟩,
        ⟨⟨false,61574⟩,⟨false,62084⟩⟩, ⟨⟨true,6904⟩,⟨true,6629⟩⟩,
        ⟨⟨false,633⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5320689135726⟩,⟨false,5322163680369⟩⟩,
        ⟨⟨true,490678075716⟩,⟨true,490244094774⟩⟩,
        ⟨⟨false,47236250677⟩,⟨false,47305003416⟩⟩, ⟨⟨true,4719212290⟩,⟨true,4709767306⟩⟩,
        ⟨⟨false,481966042⟩,⟨false,483193774⟩⟩, ⟨⟨true,50468098⟩,⟨true,50312555⟩⟩,
        ⟨⟨false,5333962⟩,⟨false,5353513⟩⟩, ⟨⟨true,574970⟩,⟨true,572384⟩⟩,
        ⟨⟨false,61942⟩,⟨false,62459⟩⟩, ⟨⟨true,6943⟩,⟨true,6668⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5665599466556⟩,⟨false,5667122156850⟩⟩, [
        ⟨⟨false,5641752319730⟩,⟨false,5643292135453⟩⟩,
        ⟨⟨true,501731665209⟩,⟨true,501276623754⟩⟩,
        ⟨⟨false,47521648408⟩,⟨false,47591879016⟩⟩, ⟨⟨true,4715076656⟩,⟨true,4705562920⟩⟩,
        ⟨⟨false,480143979⟩,⟨false,481372548⟩⟩, ⟨⟨true,50216142⟩,⟨true,50060945⟩⟩,
        ⟨⟨false,5304362⟩,⟨false,5323892⟩⟩, ⟨⟨true,571658⟩,⟨true,569028⟩⟩,
        ⟨⟨false,61558⟩,⟨false,62116⟩⟩, ⟨⟨true,6936⟩,⟨true,6613⟩⟩,
        ⟨⟨false,617⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5665599466556⟩,⟨false,5667122156850⟩⟩,
        ⟨⟨true,504093002782⟩,⟨true,503638162367⟩⟩,
        ⟨⟨false,47762631517⟩,⟨false,47832984962⟩⟩, ⟨⟨true,4740231001⟩,⟨true,4730689943⟩⟩,
        ⟨⟨false,482806577⟩,⟨false,484039556⟩⟩, ⟨⟨true,50502486⟩,⟨true,50346644⟩⟩,
        ⟨⟨false,5335337⟩,⟨false,5354945⟩⟩, ⟨⟨true,575054⟩,⟨true,572417⟩⟩,
        ⟨⟨false,61926⟩,⟨false,62491⟩⟩, ⟨⟨true,6975⟩,⟨true,6652⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5906333101785⟩,⟨false,5907880298420⟩⟩, [
        ⟨⟨false,5882414340592⟩,⟨false,5883978915729⟩⟩,
        ⟨⟨true,507512904015⟩,⟨true,507044019076⟩⟩,
        ⟨⟨false,47664257041⟩,⟨false,47735174276⟩⟩, ⟨⟨true,4718729067⟩,⟨true,4709188664⟩⟩,
        ⟨⟨false,480238393⟩,⟨false,481467941⟩⟩, ⟨⟨true,50218705⟩,⟨true,50063435⟩⟩,
        ⟨⟨false,5304405⟩,⟨false,5323984⟩⟩, ⟨⟨true,571690⟩,⟨true,569012⟩⟩,
        ⟨⟨false,61542⟩,⟨false,62148⟩⟩, ⟨⟨true,6968⟩,⟨true,6597⟩⟩,
        ⟨⟨false,601⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5906333101785⟩,⟨false,5907880298420⟩⟩,
        ⟨⟨true,509876060676⟩,⟨true,509407378301⟩⟩,
        ⟨⟨false,47905287565⟩,⟨false,47976327725⟩⟩, ⟨⟨true,4743884680⟩,⟨true,4734316948⟩⟩,
        ⟨⟨false,482901024⟩,⟨false,484134985⟩⟩, ⟨⟨true,50505049⟩,⟨true,50349134⟩⟩,
        ⟨⟨false,5335380⟩,⟨false,5355037⟩⟩, ⟨⟨true,575086⟩,⟨true,572401⟩⟩,
        ⟨⟨false,61910⟩,⟨false,62523⟩⟩, ⟨⟨true,7007⟩,⟨true,6636⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6072962172884⟩,⟨false,6074520042980⟩⟩, [
        ⟨⟨false,6049035007417⟩,⟨false,6050610316009⟩⟩,
        ⟨⟨true,509026530731⟩,⟨true,508548375286⟩⟩,
        ⟨⟨false,47680908697⟩,⟨false,47752018437⟩⟩, ⟨⟨true,4718936595⟩,⟨true,4709392657⟩⟩,
        ⟨⟨false,480241023⟩,⟨false,481470668⟩⟩, ⟨⟨true,50218769⟩,⟨true,50063450⟩⟩,
        ⟨⟨false,5304389⟩,⟨false,5324016⟩⟩, ⟨⟨true,571722⟩,⟨true,568996⟩⟩,
        ⟨⟨false,61526⟩,⟨false,62180⟩⟩, ⟨⟨true,7000⟩,⟨true,6581⟩⟩,
        ⟨⟨false,585⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6072962172884⟩,⟨false,6074520042980⟩⟩,
        ⟨⟨true,511389790266⟩,⟨true,510911837399⟩⟩,
        ⟨⟨false,47921940556⟩,⟨false,47993173230⟩⟩, ⟨⟨true,4744092226⟩,⟨true,4734520959⟩⟩,
        ⟨⟨false,482903654⟩,⟨false,484137713⟩⟩, ⟨⟨true,50505113⟩,⟨true,50349149⟩⟩,
        ⟨⟨false,5335364⟩,⟨false,5355069⟩⟩, ⟨⟨true,575118⟩,⟨true,572385⟩⟩,
        ⟨⟨false,61894⟩,⟨false,62555⟩⟩, ⟨⟨true,7039⟩,⟨true,6620⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6187339539858⟩,⟨false,6188904694096⟩⟩, [
        ⟨⟨false,6163409269477⟩,⟨false,6164991892043⟩⟩,
        ⟨⟨true,508349424917⟩,⟨true,507864978395⟩⟩,
        ⟨⟨false,47687046550⟩,⟨false,47758240265⟩⟩, ⟨⟨true,4718873854⟩,⟨true,4709328650⟩⟩,
        ⟨⟨false,480241692⟩,⟨false,481471399⟩⟩, ⟨⟨true,50218782⟩,⟨true,50063415⟩⟩,
        ⟨⟨false,5304373⟩,⟨false,5324048⟩⟩, ⟨⟨true,571739⟩,⟨true,568965⟩⟩,
        ⟨⟨false,61510⟩,⟨false,62212⟩⟩, ⟨⟨true,7017⟩,⟨true,6550⟩⟩,
        ⟨⟨false,569⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6187339539858⟩,⟨false,6188904694096⟩⟩,
        ⟨⟨true,510712652621⟩,⟨true,510228408965⟩⟩,
        ⟨⟨false,47928078758⟩,⟨false,47999395408⟩⟩, ⟨⟨true,4744029479⟩,⟨true,4734456947⟩⟩,
        ⟨⟨false,482904323⟩,⟨false,484138444⟩⟩, ⟨⟨true,50505126⟩,⟨true,50349114⟩⟩,
        ⟨⟨false,5335348⟩,⟨false,5355101⟩⟩, ⟨⟨true,575135⟩,⟨true,572354⟩⟩,
        ⟨⟨false,61878⟩,⟨false,62587⟩⟩, ⟨⟨true,7056⟩,⟨true,6589⟩⟩,
        ⟨⟨false,572⟩,⟨false,1013⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6265197607613⟩,⟨false,6266771001357⟩⟩, [
        ⟨⟨false,6241249367019⟩,⟨false,6242840312130⟩⟩,
        ⟨⟨true,506715471336⟩,⟨true,506226692989⟩⟩,
        ⟨⟨false,47722812572⟩,⟨false,47794179422⟩⟩, ⟨⟨true,4718060873⟩,⟨true,4708509645⟩⟩,
        ⟨⟨false,480260781⟩,⟨false,481490703⟩⟩, ⟨⟨true,50218342⟩,⟨true,50062925⟩⟩,
        ⟨⟨false,5304363⟩,⟨false,5324086⟩⟩, ⟨⟨true,571755⟩,⟨true,568933⟩⟩,
        ⟨⟨false,61494⟩,⟨false,62244⟩⟩, ⟨⟨true,7033⟩,⟨true,6518⟩⟩,
        ⟨⟨false,553⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6265197607613⟩,⟨false,6266771001357⟩⟩,
        ⟨⟨true,509078290446⟩,⟨true,508589716049⟩⟩,
        ⟨⟨false,47963854378⟩,⟨false,48035344165⟩⟩, ⟨⟨true,4743216268⟩,⟨true,4733637710⟩⟩,
        ⟨⟨false,482923421⟩,⟨false,484157752⟩⟩, ⟨⟨true,50504686⟩,⟨true,50348623⟩⟩,
        ⟨⟨false,5335338⟩,⟨false,5355139⟩⟩, ⟨⟨true,575151⟩,⟨true,572322⟩⟩,
        ⟨⟨false,61862⟩,⟨false,62619⟩⟩, ⟨⟨true,7072⟩,⟨true,6557⟩⟩,
        ⟨⟨false,556⟩,⟨false,1045⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6317757021854⟩,⟨false,6319338209125⟩⟩, [
        ⟨⟨false,6293773891035⟩,⟨false,6295372726106⟩⟩,
        ⟨⟨true,504817835546⟩,⟨true,504326038621⟩⟩,
        ⟨⟨false,47792368576⟩,⟨false,47863942607⟩⟩, ⟨⟨true,4715475327⟩,⟨true,4705912795⟩⟩,
        ⟨⟨false,480358169⟩,⟨false,481588702⟩⟩, ⟨⟨true,50214649⟩,⟨true,50059157⟩⟩,
        ⟨⟨false,5304483⟩,⟨false,5324255⟩⟩, ⟨⟨true,571771⟩,⟨true,568901⟩⟩,
        ⟨⟨false,61478⟩,⟨false,62276⟩⟩, ⟨⟨true,7049⟩,⟨true,6486⟩⟩,
        ⟨⟨false,537⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6317757021854⟩,⟨false,6319338209125⟩⟩,
        ⟨⟨true,507179357712⟩,⟨true,506687766497⟩⟩,
        ⟨⟨false,48033459254⟩,⟨false,48105156210⟩⟩, ⟨⟨true,4740628854⟩,⟨true,4731038992⟩⟩,
        ⟨⟨false,483020881⟩,⟨false,484255824⟩⟩, ⟨⟨true,50500991⟩,⟨true,50344852⟩⟩,
        ⟨⟨false,5335458⟩,⟨false,5355308⟩⟩, ⟨⟨true,575167⟩,⟨true,572290⟩⟩,
        ⟨⟨false,61846⟩,⟨false,62651⟩⟩, ⟨⟨true,7088⟩,⟨true,6525⟩⟩,
        ⟨⟨false,540⟩,⟨false,1077⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6352943903403⟩,⟨false,6354531812949⟩⟩, [
        ⟨⟨false,6328914013851⟩,⟨false,6330519660196⟩⟩,
        ⟨⟨true,503014034759⟩,⟨true,502520112534⟩⟩,
        ⟨⟨false,47885630824⟩,⟨false,47957409638⟩⟩, ⟨⟨true,4710618585⟩,⟨true,4701040723⟩⟩,
        ⟨⟨false,480612854⟩,⟨false,481844478⟩⟩, ⟨⟨true,50201223⟩,⟨true,50045617⟩⟩,
        ⟨⟨false,5305176⟩,⟨false,5325000⟩⟩, ⟨⟨true,571756⟩,⟨true,568838⟩⟩,
        ⟨⟨false,61462⟩,⟨false,62308⟩⟩, ⟨⟨true,7065⟩,⟨true,6454⟩⟩,
        ⟨⟨false,521⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6352943903403⟩,⟨false,6354531812949⟩⟩,
        ⟨⟨true,505373122010⟩,⟨true,504879407548⟩⟩,
        ⟨⟨false,48126849206⟩,⟨false,48198750945⟩⟩, ⟨⟨true,4735765368⟩,⟨true,4726160170⟩⟩,
        ⟨⟨false,483275925⟩,⟨false,484511960⟩⟩, ⟨⟨true,50487548⟩,⟨true,50331291⟩⟩,
        ⟨⟨false,5336152⟩,⟨false,5356053⟩⟩, ⟨⟨true,575152⟩,⟨true,572227⟩⟩,
        ⟨⟨false,61830⟩,⟨false,62683⟩⟩, ⟨⟨true,7104⟩,⟨true,6493⟩⟩,
        ⟨⟨false,524⟩,⟨false,1109⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6376305063630⟩,⟨false,6377898442514⟩⟩, [
        ⟨⟨false,6352223115752⟩,⟨false,6353834304292⟩⟩,
        ⟨⟨true,501461655070⟩,⟨true,500966224738⟩⟩,
        ⟨⟨false,47989464675⟩,⟨false,48061427541⟩⟩, ⟨⟨true,4703643267⟩,⟨true,4694047688⟩⟩,
        ⟨⟨false,481083440⟩,⟨false,482316643⟩⟩, ⟨⟨true,50169361⟩,⟨true,50013581⟩⟩,
        ⟨⟨false,5307321⟩,⟨false,5327204⟩⟩, ⟨⟨true,571633⟩,⟨true,568666⟩⟩,
        ⟨⟨false,61448⟩,⟨false,62342⟩⟩, ⟨⟨true,7081⟩,⟨true,6422⟩⟩,
        ⟨⟨false,505⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6376305063630⟩,⟨false,6377898442514⟩⟩,
        ⟨⟨true,503817245257⟩,⟨true,503322024648⟩⟩,
        ⟨⟨false,48230918995⟩,⟨false,48303004827⟩⟩, ⟨⟨true,4728774062⟩,⟨true,4719151132⟩⟩,
        ⟨⟨false,483747600⟩,⟨false,484985216⟩⟩, ⟨⟨true,50455611⟩,⟨true,50299177⟩⟩,
        ⟨⟨false,5338301⟩,⟨false,5358262⟩⟩, ⟨⟨true,575029⟩,⟨true,572053⟩⟩,
        ⟨⟨false,61816⟩,⟨false,62717⟩⟩, ⟨⟨true,7120⟩,⟨true,6461⟩⟩,
        ⟨⟨false,508⟩,⟨false,1141⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6391686305554⟩,⟨false,6393283952861⟩⟩, [
        ⟨⟨false,6367552603995⟩,⟨false,6369168115890⟩⟩,
        ⟨⟨true,500205684690⟩,⟨true,499709168423⟩⟩,
        ⟨⟨false,48092662728⟩,⟨false,48164782086⟩⟩, ⟨⟨true,4695139306⟩,⟨true,4685525408⟩⟩,
        ⟨⟨false,481786216⟩,⟨false,483021393⟩⟩, ⟨⟨true,50111139⟩,⟨true,49955115⟩⟩,
        ⟨⟨false,5312137⟩,⟨false,5332085⟩⟩, ⟨⟨true,571254⟩,⟨true,568237⟩⟩,
        ⟨⟨false,61458⟩,⟨false,62400⟩⟩, ⟨⟨true,7097⟩,⟨true,6390⟩⟩,
        ⟨⟨false,489⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6391686305554⟩,⟨false,6393283952861⟩⟩,
        ⟨⟨true,502557010104⟩,⟨true,502060705388⟩⟩,
        ⟨⟨false,48334469494⟩,⟨false,48406711901⟩⟩, ⟨⟨true,4720240889⟩,⟨true,4710599618⟩⟩,
        ⟨⟨false,484452802⟩,⟨false,485692396⟩⟩, ⟨⟨true,50397185⟩,⟨true,50240507⟩⟩,
        ⟨⟨false,5343135⟩,⟨false,5363165⟩⟩, ⟨⟨true,574648⟩,⟨true,571623⟩⟩,
        ⟨⟨false,61826⟩,⟨false,62775⟩⟩, ⟨⟨true,7136⟩,⟨true,6429⟩⟩,
        ⟨⟨false,492⟩,⟨false,1173⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6401729497491⟩,⟨false,6403330370750⟩⟩, [
        ⟨⟨false,6377548192629⟩,⟨false,6379166969206⟩⟩,
        ⟨⟨true,499232850374⟩,⟨true,498735539103⟩⟩,
        ⟨⟨false,48187538842⟩,⟨false,48259786467⟩⟩, ⟨⟨true,4685867381⟩,⟨true,4676235874⟩⟩,
        ⟨⟨false,482694201⟩,⟨false,483931601⟩⟩, ⟨⟨true,50022058⟩,⟨true,49865726⟩⟩,
        ⟨⟨false,5320874⟩,⟨false,5340900⟩⟩, ⟨⟨true,570415⟩,⟨true,567343⟩⟩,
        ⟨⟨false,61519⟩,⟨false,62509⟩⟩, ⟨⟨true,7113⟩,⟨true,6358⟩⟩,
        ⟨⟨false,473⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6401729497491⟩,⟨false,6403330370750⟩⟩,
        ⟨⟨true,501579523573⟩,⟨true,501082425214⟩⟩,
        ⟨⟨false,48429801188⟩,⟨false,48502171996⟩⟩, ⟨⟨true,4710924258⟩,⟨true,4701265342⟩⟩,
        ⟨⟨false,485365182⟩,⟨false,486607007⟩⟩, ⟨⟨true,50307672⟩,⟨true,50150684⟩⟩,
        ⟨⟨false,5351915⟩,⟨false,5372025⟩⟩, ⟨⟨true,573802⟩,⟨true,570727⟩⟩,
        ⟨⟨false,61887⟩,⟨false,62884⟩⟩, ⟨⟨true,7152⟩,⟨true,6397⟩⟩,
        ⟨⟨false,476⟩,⟨false,1205⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6408232822912⟩,⟨false,6409836071310⟩⟩, [
        ⟨⟨false,6384010185334⟩,⟨false,6385631362678⟩⟩,
        ⟨⟨true,498504043772⟩,⟨true,498006152896⟩⟩,
        ⟨⟨false,48269862841⟩,⟨false,48342212743⟩⟩, ⟨⟨true,4676553986⟩,⟨true,4666906444⟩⟩,
        ⟨⟨false,483749460⟩,⟨false,484989205⟩⟩, ⟨⟨true,49902322⟩,⟨true,49745632⟩⟩,
        ⟨⟨false,5334461⟩,⟨false,5354578⟩⟩, ⟨⟨true,568891⟩,⟨true,565762⟩⟩,
        ⟨⟨false,61673⟩,⟨false,62711⟩⟩, ⟨⟨true,7117⟩,⟨true,6314⟩⟩,
        ⟨⟨false,457⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6408232822912⟩,⟨false,6409836071310⟩⟩,
        ⟨⟨true,500846040835⟩,⟨true,500348363685⟩⟩,
        ⟨⟨false,48512655026⟩,⟨false,48585128280⟩⟩, ⟨⟨true,4701550735⟩,⟨true,4691875736⟩⟩,
        ⟨⟨false,486427274⟩,⟨false,487671452⟩⟩, ⟨⟨true,50187160⟩,⟨true,50029809⟩⟩,
        ⟨⟨false,5365591⟩,⟨false,5385793⟩⟩, ⟨⟨true,572267⟩,⟨true,569139⟩⟩,
        ⟨⟨false,62041⟩,⟨false,63086⟩⟩, ⟨⟨true,7156⟩,⟨true,6353⟩⟩,
        ⟨⟨false,460⟩,⟨false,1237⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5141640900495⟩,⟨false,5147832762194⟩⟩, [
        ⟨⟨false,5111179726835⟩,⟨false,5117376517945⟩⟩,
        ⟨⟨true,557507098335⟩,⟨true,556404553945⟩⟩,
        ⟨⟨false,60652076545⟩,⟨false,60819556035⟩⟩, ⟨⟨true,6643854843⟩,⟨true,6620340603⟩⟩,
        ⟨⟨false,723582384⟩,⟨false,726732281⟩⟩, ⟨⟨true,79597389⟩,⟨true,79188310⟩⟩,
        ⟨⟨false,8677423⟩,⟨false,8729428⟩⟩, ⟨⟨true,958590⟩,⟨true,952058⟩⟩,
        ⟨⟨false,104570⟩,⟨false,105410⟩⟩, ⟨⟨true,11625⟩,⟨true,11481⟩⟩,
        ⟨⟨false,1242⟩,⟨false,1304⟩⟩, ⟨⟨true,168⟩,⟨true,114⟩⟩], [
        ⟨⟨false,5141640900495⟩,⟨false,5147832762194⟩⟩,
        ⟨⟨true,560834129015⟩,⟨true,559729499976⟩⟩,
        ⟨⟨false,61015485471⟩,⟨false,61183483302⟩⟩, ⟨⟨true,6683715300⟩,⟨true,6660112117⟩⟩,
        ⟨⟨false,727940572⟩,⟨false,731103793⟩⟩, ⟨⟨true,80077428⟩,⟨true,79666488⟩⟩,
        ⟨⟨false,8729954⟩,⟨false,8782208⟩⟩, ⟨⟨true,964397⟩,⟨true,957833⟩⟩,
        ⟨⟨false,105206⟩,⟨false,106051⟩⟩, ⟨⟨true,11694⟩,⟨true,11552⟩⟩,
        ⟨⟨false,1248⟩,⟨false,1314⟩⟩, ⟨⟨true,168⟩,⟨true,115⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8406656237228⟩,⟨false,8416294595910⟩⟩, [
        ⟨⟨false,8361490731466⟩,⟨false,8371140149344⟩⟩,
        ⟨⟨true,866392645985⟩,⟨true,864704352969⟩⟩,
        ⟨⟨false,89947600181⟩,⟨false,90195683381⟩⟩, ⟨⟨true,9442625663⟩,⟨true,9409025247⟩⟩,
        ⟨⟨false,989505805⟩,⟨false,993851411⟩⟩, ⟨⟨true,105135886⟩,⟨true,104589857⟩⟩,
        ⟨⟨false,11107914⟩,⟨false,11175262⟩⟩, ⟨⟨true,1193234⟩,⟨true,1184987⟩⟩,
        ⟨⟨false,126916⟩,⟨false,127973⟩⟩, ⟨⟨true,13819⟩,⟨true,13606⟩⟩,
        ⟨⟨false,1426⟩,⟨false,1538⟩⟩, ⟨⟨true,214⟩,⟨true,108⟩⟩], [
        ⟨⟨false,8406656237228⟩,⟨false,8416294595910⟩⟩,
        ⟨⟨true,871120040049⟩,⟨true,869429036662⟩⟩,
        ⟨⟨false,90444486309⟩,⟨false,90693264660⟩⟩, ⟨⟨true,9495264494⟩,⟨true,9461546879⟩⟩,
        ⟨⟨false,995083978⟩,⟨false,999446712⟩⟩, ⟨⟨true,105733325⟩,⟨true,105184961⟩⟩,
        ⟨⟨false,11171671⟩,⟨false,11239324⟩⟩, ⟨⟨true,1200126⟩,⟨true,1191841⟩⟩,
        ⟨⟨false,127654⟩,⟨false,128717⟩⟩, ⟨⟨true,13897⟩,⟨true,13688⟩⟩,
        ⟨⟨false,1432⟩,⟨false,1548⟩⟩, ⟨⟨true,214⟩,⟨true,109⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10462571628977⟩,⟨false,10474074658300⟩⟩, [
        ⟨⟨false,10410683388523⟩,⟨false,10422202263284⟩⟩,
        ⟨⟨true,1032197335974⟩,⟨true,1030203735249⟩⟩,
        ⟨⟨false,103347362627⟩,⟨false,103632908275⟩⟩,
        ⟨⟨true,10534317492⟩,⟨true,10496621732⟩⟩, ⟨⟨false,1077994637⟩,⟨false,1082760969⟩⟩,
        ⟨⟨true,112394157⟩,⟨true,111806511⟩⟩, ⟨⟨false,11697813⟩,⟨false,11769195⟩⟩,
        ⟨⟨true,1241959⟩,⟨true,1233302⟩⟩, ⟨⟨false,130862⟩,⟨false,131999⟩⟩,
        ⟨⟨true,14173⟩,⟨true,13909⟩⟩, ⟨⟨false,1427⟩,⟨false,1591⟩⟩, ⟨⟨true,246⟩,⟨true,92⟩⟩], [
        ⟨⟨false,10462571628977⟩,⟨false,10474074658300⟩⟩,
        ⟨⟨true,1037470527124⟩,⟨true,1035474075756⟩⟩,
        ⟨⟨false,103888644703⟩,⟨false,104174940745⟩⟩,
        ⟨⟨true,10590585190⟩,⟨true,10552764083⟩⟩, ⟨⟨false,1083868781⟩,⟨false,1088653210⟩⟩,
        ⟨⟨true,113015948⟩,⟨true,112425865⟩⟩, ⟨⟨false,11763561⟩,⟨false,11835263⟩⟩,
        ⟨⟨true,1249017⟩,⟨true,1240320⟩⟩, ⟨⟨false,131611⟩,⟨false,132756⟩⟩,
        ⟨⟨true,14251⟩,⟨true,13992⟩⟩, ⟨⟨false,1433⟩,⟨false,1601⟩⟩, ⟨⟨true,246⟩,⟨true,93⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11746266415878⟩,⟨false,11758743052735⟩⟩, [
        ⟨⟨false,11691518639188⟩,⟨false,11704014203675⟩⟩,
        ⟨⟨true,1117648351978⟩,⟨true,1115498162144⟩⟩,
        ⟨⟨false,109048530304⟩,⟨false,109350811482⟩⟩,
        ⟨⟨true,10918332864⟩,⟨true,10879083661⟩⟩, ⟨⟨false,1103743216⟩,⟨false,1108643854⟩⟩,
        ⟨⟨true,114144757⟩,⟨true,113545957⟩⟩, ⟨⟨false,11815699⟩,⟨false,11888010⟩⟩,
        ⟨⟨true,1250067⟩,⟨true,1241300⟩⟩, ⟨⟨false,131385⟩,⟨false,132575⟩⟩,
        ⟨⟨true,14235⟩,⟨true,13921⟩⟩, ⟨⟨false,1411⟩,⟨false,1623⟩⟩, ⟨⟨true,278⟩,⟨true,76⟩⟩], [
        ⟨⟨false,11746266415878⟩,⟨false,11758743052735⟩⟩,
        ⟨⟨true,1123113385172⟩,⟨true,1120960335196⟩⟩,
        ⟨⟨false,109602727251⟩,⟨false,109905774355⟩⟩,
        ⟨⟨true,10975475117⟩,⟨true,10936098489⟩⟩, ⟨⟨false,1109676499⟩,⟨false,1114595444⟩⟩,
        ⟨⟨true,114770588⟩,⟨true,114169329⟩⟩, ⟨⟨false,11881719⟩,⟨false,11954357⟩⟩,
        ⟨⟨true,1257143⟩,⟨true,1248336⟩⟩, ⟨⟨false,132136⟩,⟨false,133334⟩⟩,
        ⟨⟨true,14314⟩,⟨true,14004⟩⟩, ⟨⟨false,1417⟩,⟨false,1633⟩⟩, ⟨⟨true,278⟩,⟨true,77⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12541060898118⟩,⟨false,12554022338672⟩⟩, [
        ⟨⟨false,12485215867224⟩,⟨false,12498197945306⟩⟩,
        ⟨⟨true,1159270875211⟩,⟨true,1157041540113⟩⟩,
        ⟨⟨false,111236240255⟩,⟨false,111545603784⟩⟩,
        ⟨⟨true,11034754424⟩,⟨true,10994970958⟩⟩, ⟨⟨false,1109916868⟩,⟨false,1114854728⟩⟩,
        ⟨⟨true,114477925⟩,⟨true,113876614⟩⟩, ⟨⟨false,11833486⟩,⟨false,11905991⟩⟩,
        ⟨⟨true,1251062⟩,⟨true,1242240⟩⟩, ⟨⟨false,131413⟩,⟨false,132652⟩⟩,
        ⟨⟨true,14267⟩,⟨true,13905⟩⟩, ⟨⟨false,1395⟩,⟨false,1655⟩⟩, ⟨⟨true,310⟩,⟨true,60⟩⟩], [
        ⟨⟨false,12541060898118⟩,⟨false,12554022338672⟩⟩,
        ⟨⟨true,1164794021807⟩,⟨true,1162561836964⟩⟩,
        ⟨⟨false,111793533645⟩,⟨false,112103666932⟩⟩,
        ⟨⟨true,11092062980⟩,⟨true,11052151638⟩⟩, ⟨⟨false,1115859086⟩,⟨false,1120815282⟩⟩,
        ⟨⟨true,115104244⟩,⟨true,114500472⟩⟩, ⟨⟨false,11899531⟩,⟨false,11972363⟩⟩,
        ⟨⟨true,1258138⟩,⟨true,1249278⟩⟩, ⟨⟨false,132164⟩,⟨false,133411⟩⟩,
        ⟨⟨true,14346⟩,⟨true,13988⟩⟩, ⟨⟨false,1401⟩,⟨false,1665⟩⟩, ⟨⟨true,310⟩,⟨true,61⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13029021136267⟩,⟨false,13042207806740⟩⟩, [
        ⟨⟨false,12972818520686⟩,⟨false,12986026641395⟩⟩,
        ⟨⟨true,1177844248129⟩,⟨true,1175575234810⟩⟩,
        ⟨⟨false,111948939569⟩,⟨false,112261072165⟩⟩,
        ⟨⟨true,11062622093⟩,⟨true,11022680728⟩⟩, ⟨⟨false,1111005371⟩,⟨false,1115951512⟩⟩,
        ⟨⟨true,114521524⟩,⟨true,113919765⟩⟩, ⟨⟨false,11835189⟩,⟨false,11907760⟩⟩,
        ⟨⟨true,1251156⟩,⟨true,1242286⟩⟩, ⟨⟨false,131397⟩,⟨false,132684⟩⟩,
        ⟨⟨true,14299⟩,⟨true,13889⟩⟩, ⟨⟨false,1379⟩,⟨false,1687⟩⟩, ⟨⟨true,342⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13029021136267⟩,⟨false,13042207806740⟩⟩,
        ⟨⟨true,1183381291453⟩,⟨true,1181109434422⟩⟩,
        ⟨⟨false,112506779095⟩,⟨false,112819682252⟩⟩,
        ⟨⟨true,11119952381⟩,⟨true,11079883068⟩⟩, ⟨⟨false,1116948455⟩,⟨false,1121912937⟩⟩,
        ⟨⟨true,115147876⟩,⟨true,114543662⟩⟩, ⟨⟨false,11901237⟩,⟨false,11974134⟩⟩,
        ⟨⟨true,1258232⟩,⟨true,1249324⟩⟩, ⟨⟨false,132148⟩,⟨false,133443⟩⟩,
        ⟨⟨true,14378⟩,⟨true,13972⟩⟩, ⟨⟨false,1385⟩,⟨false,1697⟩⟩, ⟨⟨true,342⟩,⟨true,45⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13326085495668⟩,⟨false,13339365219698⟩⟩, [
        ⟨⟨false,13269797255288⟩,⟨false,13283098736902⟩⟩,
        ⟨⟨true,1184872281810⟩,⟨true,1182583295144⟩⟩,
        ⟨⟨false,112119385236⟩,⟨false,112432456458⟩⟩,
        ⟨⟨true,11066915102⟩,⟨true,11026938425⟩⟩, ⟨⟨false,1111114188⟩,⟨false,1116061585⟩⟩,
        ⟨⟨true,114524421⟩,⟨true,113922583⟩⟩, ⟨⟨false,11835243⟩,⟨false,11907862⟩⟩,
        ⟨⟨true,1251188⟩,⟨true,1242270⟩⟩, ⟨⟨false,131381⟩,⟨false,132716⟩⟩,
        ⟨⟨true,14331⟩,⟨true,13873⟩⟩, ⟨⟨false,1363⟩,⟨false,1719⟩⟩, ⟨⟨true,374⟩,⟨true,28⟩⟩], [
        ⟨⟨false,13326085495668⟩,⟨false,13339365219698⟩⟩,
        ⟨⟨true,1190411462437⟩,⟨true,1188119633505⟩⟩,
        ⟨⟨false,112677279432⟩,⟨false,112991121337⟩⟩,
        ⟨⟨true,11124246823⟩,⟨true,11084142191⟩⟩, ⟨⟨false,1117057312⟩,⟨false,1122023047⟩⟩,
        ⟨⟨true,115150774⟩,⟨true,114546480⟩⟩, ⟨⟨false,11901291⟩,⟨false,11974236⟩⟩,
        ⟨⟨true,1258264⟩,⟨true,1249308⟩⟩, ⟨⟨false,132132⟩,⟨false,133475⟩⟩,
        ⟨⟨true,14410⟩,⟨true,13956⟩⟩, ⟨⟨false,1369⟩,⟨false,1729⟩⟩, ⟨⟨true,374⟩,⟨true,29⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13505415594815⟩,⟨false,13518724905036⟩⟩, [
        ⟨⟨false,13449118287409⟩,⟨false,13462449418332⟩⟩,
        ⟨⟨true,1186515475559⟩,⟨true,1184216197952⟩⟩,
        ⟨⟨false,112137348636⟩,⟨false,112450633565⟩⟩,
        ⟨⟨true,11067136567⟩,⟨true,11027155998⟩⟩, ⟨⟨false,1111116954⟩,⟨false,1116064456⟩⟩,
        ⟨⟨true,114524487⟩,⟨true,113922599⟩⟩, ⟨⟨false,11835227⟩,⟨false,11907894⟩⟩,
        ⟨⟨true,1251220⟩,⟨true,1242254⟩⟩, ⟨⟨false,131365⟩,⟨false,132748⟩⟩,
        ⟨⟨true,14363⟩,⟨true,13857⟩⟩, ⟨⟨false,1347⟩,⟨false,1751⟩⟩, ⟨⟨true,406⟩,⟨true,12⟩⟩], [
        ⟨⟨false,13505415594815⟩,⟨false,13518724905036⟩⟩,
        ⟨⟨true,1192054765955⟩,⟨true,1189752646071⟩⟩,
        ⟨⟨false,112695244240⟩,⟨false,113009299855⟩⟩,
        ⟨⟨true,11124468307⟩,⟨true,11084359783⟩⟩, ⟨⟨false,1117060078⟩,⟨false,1122025918⟩⟩,
        ⟨⟨true,115150840⟩,⟨true,114546496⟩⟩, ⟨⟨false,11901275⟩,⟨false,11974268⟩⟩,
        ⟨⟨true,1258296⟩,⟨true,1249292⟩⟩, ⟨⟨false,132116⟩,⟨false,133507⟩⟩,
        ⟨⟨true,14442⟩,⟨true,13940⟩⟩, ⟨⟨false,1353⟩,⟨false,1761⟩⟩, ⟨⟨true,406⟩,⟨true,13⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13612755743714⟩,⟨false,13626081763289⟩⟩, [
        ⟨⟨false,13556455895217⟩,⟨false,13569803761581⟩⟩,
        ⟨⟨true,1185934575308⟩,⟨true,1183629332172⟩⟩,
        ⟨⟨false,112142368422⟩,⟨false,112455725756⟩⟩,
        ⟨⟨true,11067087697⟩,⟨true,11027106093⟩⟩, ⟨⟨false,1111117447⟩,⟨false,1116065006⟩⟩,
        ⟨⟨true,114524502⟩,⟨true,113922566⟩⟩, ⟨⟨false,11835211⟩,⟨false,11907926⟩⟩,
        ⟨⟨true,1251237⟩,⟨true,1242223⟩⟩, ⟨⟨false,131349⟩,⟨false,132780⟩⟩,
        ⟨⟨true,14380⟩,⟨true,13826⟩⟩, ⟨⟨false,1331⟩,⟨false,1783⟩⟩, ⟨⟨true,423⟩,⟨false,19⟩⟩], [
        ⟨⟨false,13612755743714⟩,⟨false,13626081763289⟩⟩,
        ⟨⟨true,1191473840895⟩,⟨true,1189165755712⟩⟩,
        ⟨⟨false,112700264287⟩,⟨false,113014392308⟩⟩,
        ⟨⟨true,11124419434⟩,⟨true,11084309876⟩⟩, ⟨⟨false,1117060571⟩,⟨false,1122026468⟩⟩,
        ⟨⟨true,115150855⟩,⟨true,114546463⟩⟩, ⟨⟨false,11901259⟩,⟨false,11974300⟩⟩,
        ⟨⟨true,1258313⟩,⟨true,1249261⟩⟩, ⟨⟨false,132100⟩,⟨false,133539⟩⟩,
        ⟨⟨true,14459⟩,⟨true,13909⟩⟩, ⟨⟨false,1337⟩,⟨false,1793⟩⟩, ⟨⟨true,423⟩,⟨false,18⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13676460426318⟩,⟨false,13689806441987⟩⟩, [
        ⟨⟨false,13620147121522⟩,⟨false,13633515051977⟩⟩,
        ⟨⟨true,1184656719374⟩,⟨true,1182347485901⟩⟩,
        ⟨⟨false,112169135010⟩,⟨false,112482641791⟩⟩,
        ⟨⟨true,11066504667⟩,⟨true,11026518216⟩⟩, ⟨⟨false,1111130573⟩,⟨false,1116078314⟩⟩,
        ⟨⟨true,114524219⟩,⟨true,113922234⟩⟩, ⟨⟨false,11835197⟩,⟨false,11907960⟩⟩,
        ⟨⟨true,1251253⟩,⟨true,1242191⟩⟩, ⟨⟨false,131333⟩,⟨false,132812⟩⟩,
        ⟨⟨true,14396⟩,⟨true,13794⟩⟩, ⟨⟨false,1315⟩,⟨false,1815⟩⟩, ⟨⟨true,439⟩,⟨false,51⟩⟩], [
        ⟨⟨false,13676460426318⟩,⟨false,13689806441987⟩⟩,
        ⟨⟨true,1190195691810⟩,⟨true,1187883617066⟩⟩,
        ⟨⟨false,112727037491⟩,⟨false,113041314949⟩⟩,
        ⟨⟨true,11123836249⟩,⟨true,11083721842⟩⟩, ⟨⟨false,1117073701⟩,⟨false,1122039781⟩⟩,
        ⟨⟨true,115150572⟩,⟨true,114546131⟩⟩, ⟨⟨false,11901245⟩,⟨false,11974334⟩⟩,
        ⟨⟨true,1258329⟩,⟨true,1249229⟩⟩, ⟨⟨false,132084⟩,⟨false,133571⟩⟩,
        ⟨⟨true,14475⟩,⟨true,13877⟩⟩, ⟨⟨false,1321⟩,⟨false,1825⟩⟩, ⟨⟨true,439⟩,⟨false,50⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13713950482040⟩,⟨false,13727314364305⟩⟩, [
        ⟨⟨false,13657614078709⟩,⟨false,13670999945433⟩⟩,
        ⟨⟨true,1183353122488⟩,⟨true,1181041103029⟩⟩,
        ⟨⟨false,112215159390⟩,⟨false,112528842221⟩⟩,
        ⟨⟨true,11064856215⟩,⟨true,11024860827⟩⟩, ⟨⟨false,1111190415⟩,⟨false,1116138618⟩⟩,
        ⟨⟨true,114522040⟩,⟨true,113919988⟩⟩, ⟨⟨false,11835254⟩,⟨false,11908065⟩⟩,
        ⟨⟨true,1251269⟩,⟨true,1242159⟩⟩, ⟨⟨false,131317⟩,⟨false,132844⟩⟩,
        ⟨⟨true,14412⟩,⟨true,13762⟩⟩, ⟨⟨false,1299⟩,⟨false,1847⟩⟩, ⟨⟨true,455⟩,⟨false,83⟩⟩], [
        ⟨⟨false,13713950482040⟩,⟨false,13727314364305⟩⟩,
        ⟨⟨true,1188891267669⟩,⟨true,1186576407982⟩⟩,
        ⟨⟨false,112773091914⟩,⟨false,113087545425⟩⟩,
        ⟨⟨true,11122186693⟩,⟨true,11082063348⟩⟩, ⟨⟨false,1117133587⟩,⟨false,1122100125⟩⟩,
        ⟨⟨true,115148391⟩,⟨true,114543884⟩⟩, ⟨⟨false,11901302⟩,⟨false,11974439⟩⟩,
        ⟨⟨true,1258345⟩,⟨true,1249197⟩⟩, ⟨⟨false,132068⟩,⟨false,133603⟩⟩,
        ⟨⟨true,14491⟩,⟨true,13845⟩⟩, ⟨⟨false,1305⟩,⟨false,1857⟩⟩, ⟨⟨true,455⟩,⟨false,82⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13735827915969⟩,⟨false,13749205881065⟩⟩, [
        ⟨⟨false,13679464351288⟩,⟨false,13692864355410⟩⟩,
        ⟨⟨true,1182269323818⟩,⟨true,1179955317023⟩⟩,
        ⟨⟨false,112269307961⟩,⟨false,112583160706⟩⟩,
        ⟨⟨true,11062131058⟩,⟨true,11022123710⟩⟩, ⟨⟨false,1111328533⟩,⟨false,1116277551⟩⟩,
        ⟨⟨true,114515014⟩,⟨true,113912866⟩⟩, ⟨⟨false,11835593⟩,⟨false,11908454⟩⟩,
        ⟨⟨true,1251275⟩,⟨true,1242117⟩⟩, ⟨⟨false,131301⟩,⟨false,132876⟩⟩,
        ⟨⟨true,14428⟩,⟨true,13730⟩⟩, ⟨⟨false,1283⟩,⟨false,1879⟩⟩, ⟨⟨true,471⟩,⟨false,115⟩⟩], [
        ⟨⟨false,13735827915969⟩,⟨false,13749205881065⟩⟩,
        ⟨⟨true,1187806102097⟩,⟨true,1185489255977⟩⟩,
        ⟨⟨false,112827309772⟩,⟨false,113141933238⟩⟩,
        ⟨⟨true,11119457999⟩,⟨true,11079322688⟩⟩, ⟨⟨false,1117271887⟩,⟨false,1122239239⟩⟩,
        ⟨⟨true,115141354⟩,⟨true,114536750⟩⟩, ⟨⟨false,11901641⟩,⟨false,11974829⟩⟩,
        ⟨⟨true,1258351⟩,⟨true,1249155⟩⟩, ⟨⟨false,132052⟩,⟨false,133635⟩⟩,
        ⟨⟨true,14507⟩,⟨true,13813⟩⟩, ⟨⟨false,1289⟩,⟨false,1889⟩⟩, ⟨⟨true,471⟩,⟨false,114⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13748487290259⟩,⟨false,13761875576881⟩⟩, [
        ⟨⟨false,13692097262104⟩,⟨false,13705507623877⟩⟩,
        ⟨⟨true,1181454683647⟩,⟨true,1179139231935⟩⟩,
        ⟨⟨false,112322068010⟩,⟨false,112636069921⟩⟩,
        ⟨⟨true,11058699088⟩,⟨true,11018678432⟩⟩, ⟨⟨false,1111552738⟩,⟨false,1116502884⟩⟩,
        ⟨⟨true,114500326⟩,⟨true,113898044⟩⟩, ⟨⟨false,11836539⟩,⟨false,11909453⟩⟩,
        ⟨⟨true,1251234⟩,⟨true,1242028⟩⟩, ⟨⟨false,131285⟩,⟨false,132908⟩⟩,
        ⟨⟨true,14444⟩,⟨true,13698⟩⟩, ⟨⟨false,1267⟩,⟨false,1911⟩⟩, ⟨⟨true,487⟩,⟨false,147⟩⟩], [
        ⟨⟨false,13748487290259⟩,⟨false,13761875576881⟩⟩,
        ⟨⟨true,1186989740469⟩,⟨true,1184671450037⟩⟩,
        ⟨⟨false,112880182284⟩,⟨false,113194955002⟩⟩,
        ⟨⟨true,11116018650⟩,⟨true,11075870021⟩⟩, ⟨⟨false,1117496578⟩,⟨false,1122465061⟩⟩,
        ⟨⟨true,115126633⟩,⟨true,114521896⟩⟩, ⟨⟨false,11902590⟩,⟨false,11975830⟩⟩,
        ⟨⟨true,1258310⟩,⟨true,1249066⟩⟩, ⟨⟨false,132036⟩,⟨false,133667⟩⟩,
        ⟨⟨true,14523⟩,⟨true,13781⟩⟩, ⟨⟨false,1273⟩,⟨false,1921⟩⟩, ⟨⟨true,487⟩,⟨false,146⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13755751086665⟩,⟨false,13769146574674⟩⟩, [
        ⟨⟨false,13699338063930⟩,⟨false,13712755647466⟩⟩,
        ⟨⟨true,1180879431605⟩,⟨true,1178562933017⟩⟩,
        ⟨⟨false,112367901492⟩,⟨false,112682026837⟩⟩,
        ⟨⟨true,11055036703⟩,⟨true,11015002817⟩⟩, ⟨⟨false,1111846229⟩,⟨false,1116797724⟩⟩,
        ⟨⟨true,114476759⟩,⟨true,113874304⟩⟩, ⟨⟨false,11838418⟩,⟨false,11911389⟩⟩,
        ⟨⟨true,1251104⟩,⟨true,1241849⟩⟩, ⟨⟨false,131272⟩,⟨false,132943⟩⟩,
        ⟨⟨true,14460⟩,⟨true,13666⟩⟩, ⟨⟨false,1251⟩,⟨false,1943⟩⟩, ⟨⟨true,503⟩,⟨false,179⟩⟩], [
        ⟨⟨false,13755751086665⟩,⟨false,13769146574674⟩⟩,
        ⟨⟨true,1186412650948⟩,⟨true,1184093313684⟩⟩,
        ⟨⟨false,112926163016⟩,⟨false,113241059311⟩⟩,
        ⟨⟨true,11112344426⟩,⟨true,11072182550⟩⟩, ⟨⟨false,1117791023⟩,⟨false,1122760857⟩⟩,
        ⟨⟨true,115102990⟩,⟨true,114498079⟩⟩, ⟨⟨false,11904473⟩,⟨false,11977776⟩⟩,
        ⟨⟨true,1258179⟩,⟨true,1248887⟩⟩, ⟨⟨false,132023⟩,⟨false,133702⟩⟩,
        ⟨⟨true,14539⟩,⟨true,13749⟩⟩, ⟨⟨false,1257⟩,⟨false,1953⟩⟩, ⟨⟨true,503⟩,⟨false,178⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13759883946222⟩,⟨false,13773284277783⟩⟩, [
        ⟨⟨false,13703452450392⟩,⟨false,13716874886744⟩⟩,
        ⟨⟨true,1180490696374⟩,⟨true,1178173453450⟩⟩,
        ⟨⟨false,112404706039⟩,⟨false,112718929616⟩⟩,
        ⟨⟨true,11051544980⟩,⟨true,11011498903⟩⟩, ⟨⟨false,1112178176⟩,⟨false,1117131127⟩⟩,
        ⟨⟨true,114445155⟩,⟨true,113842492⟩⟩, ⟨⟨false,11841415⟩,⟨false,11914452⟩⟩,
        ⟨⟨true,1250839⟩,⟨true,1241534⟩⟩, ⟨⟨false,131276⟩,⟨false,132995⟩⟩,
        ⟨⟨true,14476⟩,⟨true,13634⟩⟩, ⟨⟨false,1235⟩,⟨false,1975⟩⟩, ⟨⟨true,519⟩,⟨false,211⟩⟩], [
        ⟨⟨false,13759883946222⟩,⟨false,13773284277783⟩⟩,
        ⟨⟨true,1186022163074⟩,⟨true,1183702081008⟩⟩,
        ⟨⟨false,112963134191⟩,⟨false,113278128896⟩⟩,
        ⟨⟨true,11108836828⟩,⟨true,11068662736⟩⟩, ⟨⟨false,1118124486⟩,⟨false,1123095780⟩⟩,
        ⟨⟨true,115071241⟩,⟨true,114466123⟩⟩, ⟨⟨false,11907481⟩,⟨false,11980852⟩⟩,
        ⟨⟨true,1257914⟩,⟨true,1248571⟩⟩, ⟨⟨false,132027⟩,⟨false,133755⟩⟩,
        ⟨⟨true,14555⟩,⟨true,13717⟩⟩, ⟨⟨false,1241⟩,⟨false,1985⟩⟩, ⟨⟨true,519⟩,⟨false,210⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13762215649010⟩,⟨false,13775619144671⟩⟩, [
        ⟨⟨false,13705770150517⟩,⟨false,13719195753316⟩⟩,
        ⟨⟨true,1180236692741⟩,⟨true,1177918931862⟩⟩,
        ⟨⟨false,112432586332⟩,⟨false,112746885896⟩⟩,
        ⟨⟨true,11048480018⟩,⟨true,11008423349⟩⟩, ⟨⟨false,1112515630⟩,⟨false,1117470027⟩⟩,
        ⟨⟨true,114407962⟩,⟨true,113805069⟩⟩, ⟨⟨false,11845502⟩,⟨false,11918606⟩⟩,
        ⟨⟨true,1250407⟩,⟨true,1241053⟩⟩, ⟨⟨false,131301⟩,⟨false,133069⟩⟩,
        ⟨⟨true,14492⟩,⟨true,13602⟩⟩, ⟨⟨false,1219⟩,⟨false,2007⟩⟩, ⟨⟨true,535⟩,⟨false,243⟩⟩], [
        ⟨⟨false,13762215649010⟩,⟨false,13775619144671⟩⟩,
        ⟨⟨true,1185766620050⟩,⟨true,1183446019211⟩⟩,
        ⟨⟨false,112991183981⟩,⟨false,113306254883⟩⟩,
        ⟨⟨true,11105753175⟩,⟨true,11065568452⟩⟩, ⟨⟨false,1118464002⟩,⟨false,1123436749⟩⟩,
        ⟨⟨true,115033822⟩,⟨true,114428472⟩⟩, ⟨⟨false,11911593⟩,⟨false,11985035⟩⟩,
        ⟨⟨true,1257481⟩,⟨true,1248087⟩⟩, ⟨⟨false,132053⟩,⟨false,133829⟩⟩,
        ⟨⟨true,14571⟩,⟨true,13685⟩⟩, ⟨⟨false,1225⟩,⟨false,2017⟩⟩, ⟨⟨true,535⟩,⟨false,242⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,539938745783⟩,⟨false,549755813888⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,539938745783⟩,⟨false,549755813888⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z83B1
