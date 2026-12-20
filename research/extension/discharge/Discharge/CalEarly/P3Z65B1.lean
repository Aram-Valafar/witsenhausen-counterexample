import Discharge.CalEarly.P3Z65D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z65B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z65D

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

private def midA : Iv := ⟨⟨false,22601318254339⟩,⟨false,22603355762641⟩⟩
private def halfA : Iv := ⟨⟨false,4012501546591⟩,⟨false,4012564681932⟩⟩
private def midB : Iv := ⟨⟨false,30692937514673⟩,⟨false,30693987836495⟩⟩
private def halfB : Iv := ⟨⟨false,4078067391921⟩,⟨false,4079117713743⟩⟩
private def midDiff : Iv := ⟨⟨true,8091619260337⟩,⟨true,8090632073852⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138544398286⟩,⟨true,4138490567873⟩⟩,
    ⟨⟨false,132010097623⟩,⟨false,132011018663⟩⟩, ⟨⟨false,1176022911⟩,⟨false,1176113710⟩⟩,
    ⟨⟨true,13617789⟩,⟨true,13617666⟩⟩, ⟨⟨true,1044258⟩,⟨true,1044167⟩⟩,
    ⟨⟨false,10924⟩,⟨false,10928⟩⟩, ⟨⟨false,1354⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138491202042⟩,⟨false,4138543800000⟩⟩,
    ⟨⟨false,129551074094⟩,⟨false,129587065220⟩⟩, ⟨⟨false,1413831498⟩,⟨false,1414498642⟩⟩,
    ⟨⟨true,11654017⟩,⟨true,11641658⟩⟩, ⟨⟨true,1229578⟩,⟨true,1228333⟩⟩,
    ⟨⟨false,4630⟩,⟨false,4653⟩⟩, ⟨⟨false,1824⟩,⟨false,1832⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1818628444488⟩,⟨false,1819225728887⟩⟩, [
        ⟨⟨false,1807209364517⟩,⟨false,1807812289199⟩⟩,
        ⟨⟨true,202770574453⟩,⟨true,202607489750⟩⟩,
        ⟨⟨false,22745696643⟩,⟨false,22774956960⟩⟩, ⟨⟨true,2561570677⟩,⟨true,2557023841⟩⟩,
        ⟨⟨false,287843379⟩,⟨false,288499768⟩⟩, ⟨⟨true,32536322⟩,⟨true,32445671⟩⟩,
        ⟨⟨false,3662077⟩,⟨false,3674252⟩⟩, ⟨⟨true,415477⟩,⟨true,413856⟩⟩,
        ⟨⟨false,46819⟩,⟨false,47056⟩⟩, ⟨⟨true,5358⟩,⟨true,5283⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1818628444488⟩,⟨false,1819225728887⟩⟩,
        ⟨⟨true,204054291503⟩,⟨true,203891209156⟩⟩,
        ⟨⟨false,22890205696⟩,⟨false,22919538327⟩⟩, ⟨⟨true,2577876359⟩,⟨true,2573313022⟩⟩,
        ⟨⟨false,289681925⟩,⟨false,290341143⟩⟩, ⟨⟨true,32744534⟩,⟨true,32653456⟩⟩,
        ⟨⟨false,3685590⟩,⟨false,3697828⟩⟩, ⟨⟨true,418154⟩,⟨true,416519⟩⟩,
        ⟨⟨false,47120⟩,⟨false,47358⟩⟩, ⟨⟨true,5389⟩,⟨true,5317⟩⟩,
        ⟨⟨false,582⟩,⟨false,633⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3143731489760⟩,⟨false,3144713666110⟩⟩, [
        ⟨⟨false,3125999174999⟩,⟨false,3126991081199⟩⟩,
        ⟨⟨true,331580944505⟩,⟨true,331310275964⟩⟩,
        ⟨⟨false,35329010364⟩,⟨false,35375763548⟩⟩, ⟨⟨true,3796488378⟩,⟨true,3789528461⟩⟩,
        ⟨⟨false,408780232⟩,⟨false,409743721⟩⟩, ⟨⟨true,44461192⟩,⟨true,44333253⟩⟩,
        ⟨⟨false,4832589⟩,⟨false,4849178⟩⟩, ⟨⟨true,531453⟩,⟨true,529292⟩⟩,
        ⟨⟨false,58207⟩,⟨false,58539⟩⟩, ⟨⟨true,6516⟩,⟨true,6387⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3143731489760⟩,⟨false,3144713666110⟩⟩,
        ⟨⟨true,333482983092⟩,⟨true,333212365896⟩⟩,
        ⟨⟨false,35534196165⟩,⟨false,35581052150⟩⟩, ⟨⟨true,3818764927⟩,⟨true,3811781965⟩⟩,
        ⟨⟨false,411206068⟩,⟨false,412173386⟩⟩, ⟨⟨true,44727466⟩,⟨true,44598966⟩⟩,
        ⟨⟨false,4861824⟩,⟨false,4878494⟩⟩, ⟨⟨true,534697⟩,⟨true,532522⟩⟩,
        ⟨⟨false,58562⟩,⟨false,58899⟩⟩, ⟨⟨true,6553⟩,⟨true,6427⟩⟩,
        ⟨⟨false,671⟩,⟨false,770⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4101240461536⟩,⟨false,4102464451973⟩⟩, [
        ⟨⟨false,4080203080007⟩,⟨false,4081439583507⟩⟩,
        ⟨⟨true,410853050597⟩,⟨true,410511732340⟩⟩,
        ⟨⟨false,41919741713⟩,⟨false,41976682647⟩⟩, ⟨⟨true,4347536570⟩,⟨true,4339357248⟩⟩,
        ⟨⟨false,454763159⟩,⟨false,455860403⟩⟩, ⟨⟨true,48330118⟩,⟨true,48188207⟩⟩,
        ⟨⟨false,5156520⟩,⟨false,5174554⟩⟩, ⟨⟨true,558893⟩,⟨true,556562⟩⟩,
        ⟨⟨false,60487⟩,⟨false,60879⟩⟩, ⟨⟨true,6736⟩,⟨true,6558⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4101240461536⟩,⟨false,4102464451973⟩⟩,
        ⟨⟨true,413030768430⟩,⟨true,412689547874⟩⟩,
        ⟨⟨false,42147986988⟩,⟨false,42205042801⟩⟩, ⟨⟨true,4371748702⟩,⟨true,4363543952⟩⟩,
        ⟨⟨false,457351451⟩,⟨false,458452844⟩⟩, ⟨⟨true,48610116⟩,⟨true,48467598⟩⟩,
        ⟨⟨false,5186910⟩,⟨false,5205027⟩⟩, ⟨⟨true,562236⟩,⟨true,559890⟩⟩,
        ⟨⟨false,60854⟩,⟨false,61250⟩⟩, ⟨⟨true,6774⟩,⟨true,6599⟩⟩,
        ⟨⟨false,663⟩,⟨false,811⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4787397588210⟩,⟨false,4788768879493⟩⟩, [
        ⟨⟨false,4764751150933⟩,⟨false,4766136730384⟩⟩,
        ⟨⟨true,457684253490⟩,⟨true,457296617797⟩⟩,
        ⟨⟨false,45129380635⟩,⟨false,45192060611⟩⟩, ⟨⟨true,4569130522⟩,⟨true,4560373844⟩⟩,
        ⟨⟨false,470037911⟩,⟨false,471188073⟩⟩, ⟨⟨true,49394137⟩,⟨true,49247596⟩⟩,
        ⟨⟨false,5230231⟩,⟨false,5248685⟩⟩, ⟨⟨true,564095⟩,⟨true,561689⟩⟩,
        ⟨⟨false,60824⟩,⟨false,61268⟩⟩, ⟨⟨true,6785⟩,⟨true,6559⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4787397588210⟩,⟨false,4788768879493⟩⟩,
        ⟨⟨true,459972741500⟩,⟨true,459585233922⟩⟩,
        ⟨⟨false,45365283538⟩,⟨false,45428082825⟩⟩, ⟨⟨true,4593874539⟩,⟨true,4585091660⟩⟩,
        ⟨⟨false,472663164⟩,⟨false,473817565⟩⟩, ⟨⟨true,49676724⟩,⟨true,49529570⟩⟩,
        ⟨⟨false,5260803⟩,⟨false,5279341⟩⟩, ⟨⟨true,567449⟩,⟨true,565029⟩⟩,
        ⟨⟨false,61192⟩,⟨false,61639⟩⟩, ⟨⟨true,6823⟩,⟨true,6600⟩⟩,
        ⟨⟨false,647⟩,⟨false,843⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5275029176304⟩,⟨false,5276486706294⟩⟩, [
        ⟨⟨false,5251676665286⟩,⟨false,5253149530003⟩⟩,
        ⟨⟨true,483821916894⟩,⟨true,483403895843⟩⟩,
        ⟨⟨false,46537894451⟩,⟨false,46603656411⟩⟩, ⟨⟨true,4645830527⟩,⟨true,4636825184⟩⟩,
        ⟨⟨false,474211797⟩,⟨false,475380177⟩⟩, ⟨⟨true,49624569⟩,⟨true,49476736⟩⟩,
        ⟨⟨false,5242862⟩,⟨false,5261436⟩⟩, ⟨⟨true,564825⟩,⟨true,562366⟩⟩,
        ⟨⟨false,60839⟩,⟨false,61331⟩⟩, ⟨⟨true,6817⟩,⟨true,6543⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5275029176304⟩,⟨false,5276486706294⟩⟩,
        ⟨⟨true,486148713654⟩,⟨true,485730836295⟩⟩,
        ⟨⟨false,46775889697⟩,⟨false,46841772447⟩⟩, ⟨⟨true,4670689628⟩,⟨true,4661657877⟩⟩,
        ⟨⟨false,476843389⟩,⟨false,478016027⟩⟩, ⟨⟨true,49907508⟩,⟨true,49759060⟩⟩,
        ⟨⟨false,5273455⟩,⟨false,5292111⟩⟩, ⟨⟨true,568180⟩,⟨true,565708⟩⟩,
        ⟨⟨false,61207⟩,⟨false,61702⟩⟩, ⟨⟨true,6855⟩,⟨true,6584⟩⟩,
        ⟨⟨false,631⟩,⟨false,875⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5618703912911⟩,⟨false,5620209239846⟩⟩, [
        ⟨⟨false,5595088768461⟩,⟨false,5596609982842⟩⟩,
        ⟨⟨true,497173251810⟩,⟨true,496735221540⟩⟩,
        ⟨⟨false,47061632284⟩,⟨false,47128927783⟩⟩, ⟨⟨true,4666733208⟩,⟨true,4657635811⟩⟩,
        ⟨⟨false,475047556⟩,⟨false,476220968⟩⟩, ⟨⟨true,49658741⟩,⟨true,49510622⟩⟩,
        ⟨⟨false,5244227⟩,⟨false,5262860⟩⟩, ⟨⟨true,564908⟩,⟨true,562398⟩⟩,
        ⟨⟨false,60823⟩,⟨false,61363⟩⟩, ⟨⟨true,6849⟩,⟨true,6527⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5618703912911⟩,⟨false,5620209239846⟩⟩,
        ⟨⟨true,499510478134⟩,⟨true,499072597562⟩⟩,
        ⟨⟨false,47300046626⟩,⟨false,47367463341⟩⟩, ⟨⟨true,4691609355⟩,⟨true,4682485502⟩⟩,
        ⟨⟨false,477679846⟩,⟨false,478857518⟩⟩, ⟨⟨true,49941710⟩,⟨true,49792972⟩⟩,
        ⟨⟨false,5274823⟩,⟨false,5293535⟩⟩, ⟨⟨true,568263⟩,⟨true,565740⟩⟩,
        ⟨⟨false,61191⟩,⟨false,61734⟩⟩, ⟨⟨true,6887⟩,⟨true,6568⟩⟩,
        ⟨⟨false,615⟩,⟨false,907⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5858913817446⟩,⟨false,5860443488946⟩⟩, [
        ⟨⟨false,5835227281305⟩,⟨false,5836773079907⟩⟩,
        ⟨⟨true,502939160933⟩,⟨true,502487861227⟩⟩,
        ⟨⟨false,47203822982⟩,⟨false,47271777291⟩⟩, ⟨⟨true,4670372639⟩,⟨true,4661249624⟩⟩,
        ⟨⟨false,475141624⟩,⟨false,476315981⟩⟩, ⟨⟨true,49661293⟩,⟨true,49513102⟩⟩,
        ⟨⟨false,5244270⟩,⟨false,5262952⟩⟩, ⟨⟨true,564940⟩,⟨true,562382⟩⟩,
        ⟨⟨false,60807⟩,⟨false,61395⟩⟩, ⟨⟨true,6881⟩,⟨true,6511⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5858913817446⟩,⟨false,5860443488946⟩⟩,
        ⟨⟨true,505278200195⟩,⟨true,504827051546⟩⟩,
        ⟨⟨false,47442284554⟩,⟨false,47510360177⟩⟩, ⟨⟨true,4695250047⟩,⟨true,4686100567⟩⟩,
        ⟨⟨false,477773950⟩,⟨false,478952565⟩⟩, ⟨⟨true,49944263⟩,⟨true,49795453⟩⟩,
        ⟨⟨false,5274866⟩,⟨false,5293627⟩⟩, ⟨⟨true,568295⟩,⟨true,565724⟩⟩,
        ⟨⟨false,61175⟩,⟨false,61766⟩⟩, ⟨⟨true,6919⟩,⟨true,6552⟩⟩,
        ⟨⟨false,599⟩,⟨false,939⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6025416692311⟩,⟨false,6026956964195⟩⟩, [
        ⟨⟨false,6001721770832⟩,⟨false,6003278226377⟩⟩,
        ⟨⟨true,504450327054⟩,⟨true,503990139425⟩⟩,
        ⟨⟨false,47220443737⟩,⟨false,47288583482⟩⟩, ⟨⟨true,4670579580⟩,⟨true,4661453151⟩⟩,
        ⟨⟨false,475144247⟩,⟨false,476318701⟩⟩, ⟨⟨true,49661356⟩,⟨true,49513117⟩⟩,
        ⟨⟨false,5244254⟩,⟨false,5262984⟩⟩, ⟨⟨true,564972⟩,⟨true,562366⟩⟩,
        ⟨⟨false,60791⟩,⟨false,61427⟩⟩, ⟨⟨true,6913⟩,⟨true,6495⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6025416692311⟩,⟨false,6026956964195⟩⟩,
        ⟨⟨true,506789468940⟩,⟨true,506329432362⟩⟩,
        ⟨⟨false,47458906646⟩,⟨false,47527167705⟩⟩, ⟨⟨true,4695457008⟩,⟨true,4686304113⟩⟩,
        ⟨⟨false,477776573⟩,⟨false,478955286⟩⟩, ⟨⟨true,49944326⟩,⟨true,49795468⟩⟩,
        ⟨⟨false,5274850⟩,⟨false,5293659⟩⟩, ⟨⟨true,568327⟩,⟨true,565708⟩⟩,
        ⟨⟨false,61159⟩,⟨false,61798⟩⟩, ⟨⟨true,6951⟩,⟨true,6536⟩⟩,
        ⟨⟨false,583⟩,⟨false,971⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6139870960488⟩,⟨false,6141418477118⟩⟩, [
        ⟨⟨false,6116172931215⟩,⟨false,6117736659827⟩⟩,
        ⟨⟨true,503772292404⟩,⟨true,503306066983⟩⟩,
        ⟨⟨false,47226590367⟩,⟨false,47294811081⟩⟩, ⟨⟨true,4670516743⟩,⟨true,4661389088⟩⟩,
        ⟨⟨false,475144917⟩,⟨false,476319432⟩⟩, ⟨⟨true,49661369⟩,⟨true,49513082⟩⟩,
        ⟨⟨false,5244238⟩,⟨false,5263016⟩⟩, ⟨⟨true,564989⟩,⟨true,562335⟩⟩,
        ⟨⟨false,60775⟩,⟨false,61459⟩⟩, ⟨⟨true,6930⟩,⟨true,6464⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6139870960488⟩,⟨false,6141418477118⟩⟩,
        ⟨⟨true,506111402427⟩,⟨true,505645328334⟩⟩,
        ⟨⟨false,47465053624⟩,⟨false,47533395654⟩⟩, ⟨⟨true,4695394167⟩,⟨true,4686240044⟩⟩,
        ⟨⟨false,477777243⟩,⟨false,478956017⟩⟩, ⟨⟨true,49944339⟩,⟨true,49795433⟩⟩,
        ⟨⟨false,5274834⟩,⟨false,5293691⟩⟩, ⟨⟨true,568344⟩,⟨true,565677⟩⟩,
        ⟨⟨false,61143⟩,⟨false,61830⟩⟩, ⟨⟨true,6968⟩,⟨true,6505⟩⟩,
        ⟨⟨false,567⟩,⟨false,1003⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6217893587525⟩,⟨false,6219449324444⟩⟩, [
        ⟨⟨false,6194177553773⟩,⟨false,6195749582200⟩⟩,
        ⟨⟨true,502134869972⟩,⟨true,501664478937⟩⟩,
        ⟨⟨false,47262431920⟩,⟨false,47330818780⟩⟩, ⟨⟨true,4669702074⟩,⟨true,4660568620⟩⟩,
        ⟨⟨false,475164045⟩,⟨false,476338770⟩⟩, ⟨⟨true,49660929⟩,⟨true,49512590⟩⟩,
        ⟨⟨false,5244228⟩,⟨false,5263054⟩⟩, ⟨⟨true,565005⟩,⟨true,562303⟩⟩,
        ⟨⟨false,60759⟩,⟨false,61491⟩⟩, ⟨⟨true,6946⟩,⟨true,6432⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6217893587525⟩,⟨false,6219449324444⟩⟩,
        ⟨⟨true,504473570629⟩,⟨true,504003331974⟩⟩,
        ⟨⟨false,47500904793⟩,⟨false,47569412970⟩⟩, ⟨⟨true,4694579266⟩,⟨true,4685419344⟩⟩,
        ⟨⟨false,477796376⟩,⟨false,478975359⟩⟩, ⟨⟨true,49943899⟩,⟨true,49794941⟩⟩,
        ⟨⟨false,5274824⟩,⟨false,5293729⟩⟩, ⟨⟨true,568360⟩,⟨true,565645⟩⟩,
        ⟨⟨false,61127⟩,⟨false,61862⟩⟩, ⟨⟨true,6984⟩,⟨true,6473⟩⟩,
        ⟨⟨false,551⟩,⟨false,1035⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6270640447296⟩,⟨false,6272203976388⟩⟩, [
        ⟨⟨false,6246889410916⟩,⟨false,6248469323997⟩⟩,
        ⟨⟨true,500230673412⟩,⟨true,499757371616⟩⟩,
        ⟨⟨false,47332220548⟩,⟨false,47400806721⟩⟩, ⟨⟨true,4667108185⟩,⟨true,4657963862⟩⟩,
        ⟨⟨false,475261734⟩,⟨false,476437050⟩⟩, ⟨⟨true,49657223⟩,⟨true,49508814⟩⟩,
        ⟨⟨false,5244349⟩,⟨false,5263223⟩⟩, ⟨⟨true,565021⟩,⟨true,562271⟩⟩,
        ⟨⟨false,60743⟩,⟨false,61523⟩⟩, ⟨⟨true,6962⟩,⟨true,6400⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6270640447296⟩,⟨false,6272203976388⟩⟩,
        ⟨⟨true,502568073098⟩,⟨true,502094925369⟩⟩,
        ⟨⟨false,47570742435⟩,⟨false,47639449920⟩⟩, ⟨⟨true,4691983507⟩,⟨true,4682812711⟩⟩,
        ⟨⟨false,477894137⟩,⟨false,479073710⟩⟩, ⟨⟨true,49940191⟩,⟨true,49791162⟩⟩,
        ⟨⟨false,5274945⟩,⟨false,5293898⟩⟩, ⟨⟨true,568376⟩,⟨true,565613⟩⟩,
        ⟨⟨false,61111⟩,⟨false,61894⟩⟩, ⟨⟨true,7000⟩,⟨true,6441⟩⟩,
        ⟨⟨false,535⟩,⟨false,1067⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6306004344014⟩,⟨false,6307574606664⟩⟩, [
        ⟨⟨false,6282206332868⟩,⟨false,6283793064884⟩⟩,
        ⟨⟨true,498418088532⟩,⟨true,497942730365⟩⟩,
        ⟨⟨false,47425921806⟩,⟨false,47494705577⟩⟩, ⟨⟨true,4662229378⟩,⟨true,4653070289⟩⟩,
        ⟨⟨false,475517531⟩,⟨false,476693901⟩⟩, ⟨⟨true,49643740⟩,⟨true,49495216⟩⟩,
        ⟨⟨false,5245044⟩,⟨false,5263968⟩⟩, ⟨⟨true,565006⟩,⟨true,562208⟩⟩,
        ⟨⟨false,60727⟩,⟨false,61555⟩⟩, ⟨⟨true,6978⟩,⟨true,6368⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6306004344014⟩,⟨false,6307574606664⟩⟩,
        ⟨⟨true,500753042454⟩,⟨true,500277840314⟩⟩,
        ⟨⟨false,47664571941⟩,⟨false,47733477031⟩⟩, ⟨⟨true,4687097930⟩,⟨true,4677912359⟩⟩,
        ⟨⟨false,478150297⟩,⟨false,479330918⟩⟩, ⟨⟨true,49926690⟩,⟨true,49777549⟩⟩,
        ⟨⟨false,5275642⟩,⟨false,5294644⟩⟩, ⟨⟨true,568361⟩,⟨true,565550⟩⟩,
        ⟨⟨false,61095⟩,⟨false,61926⟩⟩, ⟨⟨true,7016⟩,⟨true,6409⟩⟩,
        ⟨⟨false,519⟩,⟨false,1099⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6329517508400⟩,⟨false,6331093258986⟩⟩, [
        ⟨⟨false,6305667123736⟩,⟨false,6307259413529⟩⟩,
        ⟨⟨true,496855905529⟩,⟨true,496379082518⟩⟩,
        ⟨⟨false,47530391335⟩,⟨false,47599353260⟩⟩, ⟨⟨true,4655212707⟩,⟨true,4646036503⟩⟩,
        ⟨⟨false,475990816⟩,⟨false,477168711⟩⟩, ⟨⟨true,49611703⟩,⟨true,49463008⟩⟩,
        ⟨⟨false,5247201⟩,⟨false,5266183⟩⟩, ⟨⟨true,564882⟩,⟨true,562033⟩⟩,
        ⟨⟨false,60713⟩,⟨false,61589⟩⟩, ⟨⟨true,6994⟩,⟨true,6336⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6329517508400⟩,⟨false,6331093258986⟩⟩,
        ⟨⟨true,499187341891⟩,⟨true,498710676769⟩⟩,
        ⟨⟨false,47769278747⟩,⟨false,47838362028⟩⟩, ⟨⟨true,4680065186⟩,⟨true,4670862483⟩⟩,
        ⟨⟨false,478624676⟩,⟨false,479806824⟩⟩, ⟨⟨true,49894578⟩,⟨true,49745266⟩⟩,
        ⟨⟨false,5277805⟩,⟨false,5296862⟩⟩, ⟨⟨true,568236⟩,⟨true,565375⟩⟩,
        ⟨⟨false,61081⟩,⟨false,61960⟩⟩, ⟨⟨true,7032⟩,⟨true,6377⟩⟩,
        ⟨⟨false,503⟩,⟨false,1131⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6345021713627⟩,⟨false,6346601754226⟩⟩, [
        ⟨⟨false,6321119186536⟩,⟨false,6322715818884⟩⟩,
        ⟨⟨true,495590161621⟩,⟨true,495112279621⟩⟩,
        ⟨⟨false,47634370285⟩,⟨false,47703484183⟩⟩, ⟨⟨true,4646646225⟩,⟨true,4637452270⟩⟩,
        ⟨⟨false,476698608⟩,⟨false,477878411⟩⟩, ⟨⟨true,49553076⟩,⟨true,49404143⟩⟩,
        ⟨⟨false,5252050⟩,⟨false,5271097⟩⟩, ⟨⟨true,564501⟩,⟨true,561599⟩⟩,
        ⟨⟨false,60723⟩,⟨false,61647⟩⟩, ⟨⟨true,7010⟩,⟨true,6304⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6345021713627⟩,⟨false,6346601754226⟩⟩,
        ⟨⟨true,497917302094⟩,⟨true,497439579710⟩⟩,
        ⟨⟨false,47873612638⟩,⟨false,47942847977⟩⟩, ⟨⟨true,4671469290⟩,⟨true,4662248817⟩⟩,
        ⟨⟨false,479334910⟩,⟨false,480518973⟩⟩, ⟨⟨true,49835748⟩,⟨true,49686199⟩⟩,
        ⟨⟨false,5282671⟩,⟨false,5301796⟩⟩, ⟨⟨true,567851⟩,⟨true,564940⟩⟩,
        ⟨⟨false,61091⟩,⟨false,62018⟩⟩, ⟨⟨true,7048⟩,⟨true,6345⟩⟩,
        ⟨⟨false,487⟩,⟨false,1163⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6355160253129⟩,⟨false,6356743541228⟩⟩, [
        ⟨⟨false,6331209694953⟩,⟨false,6332809611727⟩⟩,
        ⟨⟨true,494608313986⟩,⟨true,494129653048⟩⟩,
        ⟨⟨false,47730103468⟩,⟨false,47799342353⟩⟩, ⟨⟨true,4637292690⟩,⟨true,4628081618⟩⟩,
        ⟨⟨false,477614376⟩,⟨false,478796334⟩⟩, ⟨⟨true,49463254⟩,⟨true,49314020⟩⟩,
        ⟨⟨false,5260858⟩,⟨false,5279982⟩⟩, ⟨⟨true,563653⟩,⟨true,560702⟩⟩,
        ⟨⟨false,60784⟩,⟨false,61757⟩⟩, ⟨⟨true,7026⟩,⟨true,6272⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6355160253129⟩,⟨false,6356743541228⟩⟩,
        ⟨⟨true,496930761515⟩,⟨true,496452261459⟩⟩,
        ⟨⟨false,47969805286⟩,⟨false,48039165741⟩⟩, ⟨⟨true,4662070676⟩,⟨true,4652833051⟩⟩,
        ⟨⟨false,480255110⟩,⟨false,481441333⟩⟩, ⟨⟨true,49745487⟩,⟨true,49595637⟩⟩,
        ⟨⟨false,5291523⟩,⟨false,5310727⟩⟩, ⟨⟨true,567001⟩,⟨true,564038⟩⟩,
        ⟨⟨false,61153⟩,⟨false,62128⟩⟩, ⟨⟨true,7064⟩,⟨true,6313⟩⟩,
        ⟨⟨false,471⟩,⟨false,1195⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6361735146997⟩,⟨false,6363320829908⟩⟩, [
        ⟨⟨false,6337742823078⟩,⟨false,6339345158956⟩⟩,
        ⟨⟨true,493871663069⟩,⟨true,493392431662⟩⟩,
        ⟨⟨false,47813293344⟩,⟨false,47882632240⟩⟩, ⟨⟨true,4627883621⟩,⟨true,4618656915⟩⟩,
        ⟨⟨false,478680215⟩,⟨false,479864456⟩⟩, ⟨⟨true,49342350⟩,⟨true,49192761⟩⟩,
        ⟨⟨false,5274576⟩,⟨false,5293789⟩⟩, ⟨⟨true,562114⟩,⟨true,559110⟩⟩,
        ⟨⟨false,60938⟩,⟨false,61959⟩⟩, ⟨⟨true,7030⟩,⟨true,6228⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6361735146997⟩,⟨false,6363320829908⟩⟩,
        ⟨⟨true,496189386624⟩,⟨true,495710316830⟩⟩,
        ⟨⟨false,48053530287⟩,⟨false,48122990930⟩⟩, ⟨⟨true,4652600895⟩,⟨true,4643347587⟩⟩,
        ⟨⟨false,481327850⟩,⟨false,482516366⟩⟩, ⟨⟨true,49623796⟩,⟨true,49473594⟩⟩,
        ⟨⟨false,5305331⟩,⟨false,5324622⟩⟩, ⟨⟨true,565448⟩,⟨true,562434⟩⟩,
        ⟨⟨false,61308⟩,⟨false,62332⟩⟩, ⟨⟨true,7068⟩,⟨true,6268⟩⟩,
        ⟨⟨false,455⟩,⟨false,1227⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5281878068449⟩,⟨false,5288239774307⟩⟩, [
        ⟨⟨false,5249955526717⟩,⟨false,5256321835555⟩⟩,
        ⟨⟨true,578402742225⟩,⟨true,577263501659⟩⟩,
        ⟨⟨false,63559084823⟩,⟨false,63733554939⟩⟩, ⟨⟨true,7032173277⟩,⟨true,7007456360⟩⟩,
        ⟨⟨false,773598675⟩,⟨false,776940877⟩⟩, ⟨⟨true,85951999⟩,⟨true,85513767⟩⟩,
        ⟨⟨false,9464823⟩,⟨false,9521077⟩⟩, ⟨⟨true,1056027⟩,⟨true,1048894⟩⟩,
        ⟨⟨false,116368⟩,⟨false,117291⟩⟩, ⟨⟨true,13059⟩,⟨true,12911⟩⟩,
        ⟨⟨false,1411⟩,⟨false,1479⟩⟩, ⟨⟨true,188⟩,⟨true,135⟩⟩], [
        ⟨⟨false,5281878068449⟩,⟨false,5288239774307⟩⟩,
        ⟨⟨true,581924503267⟩,⟨true,580783023085⟩⟩,
        ⟨⟨false,63947630729⟩,⟨false,64122655473⟩⟩, ⟨⟨true,7075219322⟩,⟨true,7050406653⟩⟩,
        ⟨⟨false,778352540⟩,⟨false,781709202⟩⟩, ⟨⟨true,86480871⟩,⟨true,86040602⟩⟩,
        ⟨⟨false,9523284⟩,⟨false,9579809⟩⟩, ⟨⟨true,1062556⟩,⟨true,1055387⟩⟩,
        ⟨⟨false,117092⟩,⟨false,118016⟩⟩, ⟨⟨true,13143⟩,⟨true,12989⟩⟩,
        ⟨⟨false,1421⟩,⟨false,1486⟩⟩, ⟨⟨true,189⟩,⟨true,135⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8625731861964⟩,⟨false,8635624430651⟩⟩, [
        ⟨⟨false,8578445032415⟩,⟨false,8588348310486⟩⟩,
        ⟨⟨true,897911548475⟩,⟨true,896169156617⟩⟩,
        ⟨⟨false,94168596176⟩,⟨false,94426745990⟩⟩, ⟨⟨true,9985942254⟩,⟨true,9950658650⟩⟩,
        ⟨⟨false,1057091634⟩,⟨false,1061698442⟩⟩, ⟨⟨true,113451580⟩,⟨true,112867098⟩⟩,
        ⟨⟨false,12108500⟩,⟨false,12181293⟩⟩, ⟨⟨true,1313810⟩,⟨true,1304810⟩⟩,
        ⟨⟨false,141167⟩,⟨false,142325⟩⟩, ⟨⟨true,15515⟩,⟨true,15295⟩⟩,
        ⟨⟨false,1621⟩,⟨false,1741⟩⟩, ⟨⟨true,237⟩,⟨true,133⟩⟩], [
        ⟨⟨false,8625731861964⟩,⟨false,8635624430651⟩⟩,
        ⟨⟨true,902911321860⟩,⟨true,901166014562⟩⟩,
        ⟨⟨false,94699442100⟩,⟨false,94958335229⟩⟩, ⟨⟨true,10042748811⟩,⟨true,10007339132⟩⟩,
        ⟨⟨false,1063172525⟩,⟨false,1067797919⟩⟩, ⟨⟨true,114109439⟩,⟨true,113522405⟩⟩,
        ⟨⟨false,12179419⟩,⟨false,12252547⟩⟩, ⟨⟨true,1321556⟩,⟨true,1312515⟩⟩,
        ⟨⟨false,142008⟩,⟨false,143169⟩⟩, ⟨⟨true,15608⟩,⟨true,15386⟩⟩,
        ⟨⟨false,1632⟩,⟨false,1748⟩⟩, ⟨⟨true,238⟩,⟨true,133⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10724545420719⟩,⟨false,10736342626880⟩⟩, [
        ⟨⟨false,10670255896764⟩,⟨false,10682068644549⟩⟩,
        ⟨⟨true,1068881454877⟩,⟨true,1066825860645⟩⟩,
        ⟨⟨false,108126192759⟩,⟨false,108423092327⟩⟩,
        ⟨⟨true,11134589224⟩,⟨true,11095030263⟩⟩, ⟨⟨false,1151144630⟩,⟨false,1156194895⟩⟩,
        ⟨⟨true,121244134⟩,⟨true,120615357⟩⟩, ⟨⟨false,12748278⟩,⟨false,12825406⟩⟩,
        ⟨⟨true,1367187⟩,⟨true,1357743⟩⟩, ⟨⟨false,145535⟩,⟨false,146778⟩⟩,
        ⟨⟨true,15909⟩,⟨true,15636⟩⟩, ⟨⟨false,1626⟩,⟨false,1795⟩⟩, ⟨⟨true,269⟩,⟨true,117⟩⟩], [
        ⟨⟨false,10724545420719⟩,⟨false,10736342626880⟩⟩,
        ⟨⟨true,1074455531664⟩,⟨true,1072396867593⟩⟩,
        ⟨⟨false,108704226873⟩,⟨false,109001928563⟩⟩,
        ⟨⟨true,11195291984⟩,⟨true,11155598232⟩⟩, ⟨⟨false,1157546525⟩,⟨false,1162616420⟩⟩,
        ⟨⟨true,121928675⟩,⟨true,121297228⟩⟩, ⟨⟨false,12821400⟩,⟨false,12898876⟩⟩,
        ⟨⟨true,1375116⟩,⟨true,1365629⟩⟩, ⟨⟨false,146393⟩,⟨false,147638⟩⟩,
        ⟨⟨true,16002⟩,⟨true,15729⟩⟩, ⟨⟨false,1637⟩,⟨false,1803⟩⟩, ⟨⟨true,270⟩,⟨true,117⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12030620411511⟩,⟨false,12043409072391⟩⟩, [
        ⟨⟨false,11973361914666⟩,⟨false,11986169241671⟩⟩,
        ⟨⟨true,1156705177657⟩,⟨true,1154489598581⟩⟩,
        ⟨⟨false,114045552842⟩,⟨false,114359695694⟩⟩,
        ⟨⟨true,11537357429⟩,⟨true,11496182731⟩⟩, ⟨⟨false,1178427087⟩,⟨false,1183618417⟩⟩,
        ⟨⟨true,123117836⟩,⟨true,122477222⟩⟩, ⟨⟨false,12875751⟩,⟨false,12953868⟩⟩,
        ⟨⟨true,1376040⟩,⟨true,1366479⟩⟩, ⟨⟨false,146112⟩,⟨false,147410⟩⟩,
        ⟨⟨true,15976⟩,⟨true,15654⟩⟩, ⟨⟨false,1610⟩,⟨false,1827⟩⟩, ⟨⟨true,301⟩,⟨true,101⟩⟩], [
        ⟨⟨false,12030620411511⟩,⟨false,12043409072391⟩⟩,
        ⟨⟨true,1162480474320⟩,⟨true,1160261812641⟩⟩,
        ⟨⟨false,114637271182⟩,⟨false,114952232641⟩⟩,
        ⟨⟨true,11598996287⟩,⟨true,11557684581⟩⟩, ⟨⟨false,1184892933⟩,⟨false,1190104114⟩⟩,
        ⟨⟨true,123806789⟩,⟨true,123163486⟩⟩, ⟨⟨false,12949172⟩,⟨false,13027646⟩⟩,
        ⟨⟨true,1383990⟩,⟨true,1374389⟩⟩, ⟨⟨false,146973⟩,⟨false,148271⟩⟩,
        ⟨⟨true,16069⟩,⟨true,15747⟩⟩, ⟨⟨false,1621⟩,⟨false,1835⟩⟩, ⟨⟨true,302⟩,⟨true,101⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12836425556678⟩,⟨false,12849706409543⟩⟩, [
        ⟨⟨false,12778031640874⟩,⟨false,12791332894095⟩⟩,
        ⟨⟨true,1199336891413⟩,⟨true,1197040806340⟩⟩,
        ⟨⟨false,116309388405⟩,⟨false,116630798810⟩⟩,
        ⟨⟨true,11659063870⟩,⟨true,11617335584⟩⟩, ⟨⟨false,1184947579⟩,⟨false,1190177865⟩⟩,
        ⟨⟨true,123473306⟩,⟨true,122830047⟩⟩, ⟨⟨false,12894926⟩,⟨false,12973245⟩⟩,
        ⟨⟨true,1377124⟩,⟨true,1367504⟩⟩, ⟨⟨false,146144⟩,⟨false,147493⟩⟩,
        ⟨⟨true,16008⟩,⟨true,15638⟩⟩, ⟨⟨false,1594⟩,⟨false,1859⟩⟩, ⟨⟨true,333⟩,⟨true,85⟩⟩], [
        ⟨⟨false,12836425556678⟩,⟨false,12849706409543⟩⟩,
        ⟨⟨true,1205172942151⟩,⟨true,1202873784308⟩⟩,
        ⟨⟨false,116904377099⟩,⟨false,117226610173⟩⟩,
        ⟨⟨true,11720880170⟩,⟨true,11679014404⟩⟩, ⟨⟨false,1191423052⟩,⟨false,1196673224⟩⟩,
        ⟨⟨true,124162789⟩,⟨true,123516837⟩⟩, ⟨⟨false,12968377⟩,⟨false,13047054⟩⟩,
        ⟨⟨true,1385076⟩,⟨true,1375418⟩⟩, ⟨⟨false,147005⟩,⟨false,148354⟩⟩,
        ⟨⟨true,16101⟩,⟨true,15731⟩⟩, ⟨⟨false,1605⟩,⟨false,1867⟩⟩, ⟨⟨true,334⟩,⟨true,85⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13329326475562⟩,⟨false,13342835332427⟩⟩, [
        ⟨⟨false,13270563810313⟩,⟨false,13284093890714⟩⟩,
        ⟨⟨true,1218293159491⟩,⟨true,1215956904638⟩⟩,
        ⟨⟨false,117044362070⟩,⟨false,117368602121⟩⟩,
        ⟨⟨true,11688099661⟩,⟨true,11646208384⟩⟩, ⟨⟨false,1186093542⟩,⟨false,1191332467⟩⟩,
        ⟨⟨true,123519677⟩,⟨true,122875950⟩⟩, ⟨⟨false,12896762⟩,⟨false,12975144⟩⟩,
        ⟨⟨true,1377225⟩,⟨true,1367556⟩⟩, ⟨⟨false,146128⟩,⟨false,147525⟩⟩,
        ⟨⟨true,16040⟩,⟨true,15622⟩⟩, ⟨⟨false,1578⟩,⟨false,1891⟩⟩, ⟨⟨true,365⟩,⟨true,69⟩⟩], [
        ⟨⟨false,13329326475562⟩,⟨false,13342835332427⟩⟩,
        ⟨⟨true,1224143690122⟩,⟨true,1221804368462⟩⟩,
        ⟨⟨false,117639925710⟩,⟨false,117964989279⟩⟩,
        ⟨⟨true,11749939080⟩,⟨true,11707910239⟩⟩, ⟨⟨false,1192569947⟩,⟨false,1197828764⟩⟩,
        ⟨⟨true,124209197⟩,⟨true,123562779⟩⟩, ⟨⟨false,12970214⟩,⟨false,13048956⟩⟩,
        ⟨⟨true,1385177⟩,⟨true,1375470⟩⟩, ⟨⟨false,146989⟩,⟨false,148386⟩⟩,
        ⟨⟨true,16133⟩,⟨true,15715⟩⟩, ⟨⟨false,1589⟩,⟨false,1899⟩⟩, ⟨⟨true,366⟩,⟨true,69⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13628247792897⟩,⟨false,13641850634846⟩⟩, [
        ⟨⟨false,13569397128011⟩,⟨false,13583021504029⟩⟩,
        ⟨⟨true,1225440355764⟩,⟨true,1223083980791⟩⟩,
        ⟨⟨false,117219544540⟩,⟨false,117544739867⟩⟩,
        ⟨⟨true,11692558333⟩,⟨true,11650630734⟩⟩, ⟨⟨false,1186207763⟩,⟨false,1191447987⟩⟩,
        ⟨⟨true,123522749⟩,⟨true,122878941⟩⟩, ⟨⟨false,12896819⟩,⟨false,12975251⟩⟩,
        ⟨⟨true,1377257⟩,⟨true,1367540⟩⟩, ⟨⟨false,146112⟩,⟨false,147557⟩⟩,
        ⟨⟨true,16072⟩,⟨true,15606⟩⟩, ⟨⟨false,1562⟩,⟨false,1923⟩⟩, ⟨⟨true,397⟩,⟨true,53⟩⟩], [
        ⟨⟨false,13628247792897⟩,⟨false,13641850634846⟩⟩,
        ⟨⟨true,1231293106305⟩,⟨true,1228933665946⟩⟩,
        ⟨⟨false,117815165559⟩,⟨false,118141184537⟩⟩,
        ⟨⟨true,11754399271⟩,⟨true,11712334099⟩⟩, ⟨⟨false,1192684211⟩,⟨false,1197944322⟩⟩,
        ⟨⟨true,124212269⟩,⟨true,123565771⟩⟩, ⟨⟨false,12970271⟩,⟨false,13049063⟩⟩,
        ⟨⟨true,1385209⟩,⟨true,1375454⟩⟩, ⟨⟨false,146973⟩,⟨false,148418⟩⟩,
        ⟨⟨true,16165⟩,⟨true,15699⟩⟩, ⟨⟨false,1573⟩,⟨false,1931⟩⟩, ⟨⟨true,398⟩,⟨true,53⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13807978305974⟩,⟨false,13821611041233⟩⟩, [
        ⟨⟨false,13749118347015⟩,⟨false,13762772679855⟩⟩,
        ⟨⟨true,1227106315911⟩,⟨true,1224739626637⟩⟩,
        ⟨⟨false,117237960032⟩,⟨false,117563372229⟩⟩,
        ⟨⟨true,11692787807⟩,⟨true,11650856218⟩⟩, ⟨⟨false,1186210661⟩,⟨false,1191450992⟩⟩,
        ⟨⟨true,123522816⟩,⟨true,122878959⟩⟩, ⟨⟨false,12896803⟩,⟨false,12975283⟩⟩,
        ⟨⟨true,1377289⟩,⟨true,1367524⟩⟩, ⟨⟨false,146096⟩,⟨false,147589⟩⟩,
        ⟨⟨true,16104⟩,⟨true,15590⟩⟩, ⟨⟨false,1546⟩,⟨false,1955⟩⟩, ⟨⟨true,429⟩,⟨true,37⟩⟩], [
        ⟨⟨false,13807978305974⟩,⟨false,13821611041233⟩⟩,
        ⟨⟨true,1232959180200⟩,⟨true,1230589425529⟩⟩,
        ⟨⟨false,117833582524⟩,⟨false,118159818376⟩⟩,
        ⟨⟨true,11754628767⟩,⟨true,11712559604⟩⟩, ⟨⟨false,1192687109⟩,⟨false,1197947327⟩⟩,
        ⟨⟨true,124212336⟩,⟨true,123565789⟩⟩, ⟨⟨false,12970255⟩,⟨false,13049095⟩⟩,
        ⟨⟨true,1385241⟩,⟨true,1375438⟩⟩, ⟨⟨false,146957⟩,⟨false,148450⟩⟩,
        ⟨⟨true,16197⟩,⟨true,15683⟩⟩, ⟨⟨false,1557⟩,⟨false,1963⟩⟩, ⟨⟨true,430⟩,⟨true,37⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13915111558633⟩,⟨false,13928761113420⟩⟩, [
        ⟨⟨false,13856249020789⟩,⟨false,13869920199278⟩⟩,
        ⟨⟨true,1226522177166⟩,⟨true,1224149537673⟩⟩,
        ⟨⟨false,117243055169⟩,⟨false,117568540162⟩⟩,
        ⟨⟨true,11692737748⟩,⟨true,11650805106⟩⟩, ⟨⟨false,1186211170⟩,⟨false,1191451560⟩⟩,
        ⟨⟨true,123522831⟩,⟨true,122878926⟩⟩, ⟨⟨false,12896787⟩,⟨false,12975315⟩⟩,
        ⟨⟨true,1377306⟩,⟨true,1367493⟩⟩, ⟨⟨false,146080⟩,⟨false,147621⟩⟩,
        ⟨⟨true,16121⟩,⟨true,15559⟩⟩, ⟨⟨false,1530⟩,⟨false,1987⟩⟩, ⟨⟨true,446⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13915111558633⟩,⟨false,13928761113420⟩⟩,
        ⟨⟨true,1232375016045⟩,⟨true,1229999311385⟩⟩,
        ⟨⟨false,117838677925⟩,⟨false,118164986581⟩⟩,
        ⟨⟨true,11754578704⟩,⟨true,11712508488⟩⟩, ⟨⟨false,1192687618⟩,⟨false,1197947895⟩⟩,
        ⟨⟨true,124212351⟩,⟨true,123565756⟩⟩, ⟨⟨false,12970239⟩,⟨false,13049127⟩⟩,
        ⟨⟨true,1385258⟩,⟨true,1375407⟩⟩, ⟨⟨false,146941⟩,⟨false,148482⟩⟩,
        ⟨⟨true,16214⟩,⟨true,15652⟩⟩, ⟨⟨false,1541⟩,⟨false,1995⟩⟩, ⟨⟨true,447⟩,⟨true,6⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13978419481134⟩,⟨false,13992088992957⟩⟩, [
        ⟨⟨false,13919543317823⟩,⟨false,13933234521416⟩⟩,
        ⟨⟨true,1225240323414⟩,⟨true,1222863720445⟩⟩,
        ⟨⟨false,117270159782⟩,⟨false,117595794498⟩⟩,
        ⟨⟨true,11692141726⟩,⟨true,11650204189⟩⟩, ⟨⟨false,1186224717⟩,⟨false,1191465294⟩⟩,
        ⟨⟨true,123522537⟩,⟨true,122878581⟩⟩, ⟨⟨false,12896774⟩,⟨false,12975350⟩⟩,
        ⟨⟨true,1377322⟩,⟨true,1367461⟩⟩, ⟨⟨false,146064⟩,⟨false,147653⟩⟩,
        ⟨⟨true,16137⟩,⟨true,15527⟩⟩, ⟨⟨false,1514⟩,⟨false,2019⟩⟩, ⟨⟨true,462⟩,⟨false,26⟩⟩], [
        ⟨⟨false,13978419481134⟩,⟨false,13992088992957⟩⟩,
        ⟨⟨true,1231092862627⟩,⟨true,1228713195276⟩⟩,
        ⟨⟨false,117865789364⟩,⟨false,118192247737⟩⟩,
        ⟨⟨true,11753982525⟩,⟨true,11711907409⟩⟩, ⟨⟨false,1192701170⟩,⟨false,1197961630⟩⟩,
        ⟨⟨true,124212057⟩,⟨true,123565411⟩⟩, ⟨⟨false,12970226⟩,⟨false,13049162⟩⟩,
        ⟨⟨true,1385274⟩,⟨true,1375375⟩⟩, ⟨⟨false,146925⟩,⟨false,148514⟩⟩,
        ⟨⟨true,16230⟩,⟨true,15620⟩⟩, ⟨⟨false,1525⟩,⟨false,2027⟩⟩, ⟨⟨true,463⟩,⟨false,26⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14015509626488⟩,⟨false,14029196866683⟩⟩, [
        ⟨⟨false,13956610164900⟩,⟨false,13970319166253⟩⟩,
        ⟨⟨true,1223938096206⟩,⟨true,1221558736357⟩⟩,
        ⟨⟨false,117316583628⟩,⟨false,117642394151⟩⟩,
        ⟨⟨true,11690462752⟩,⟨true,11648516205⟩⟩, ⟨⟨false,1186286263⟩,⟨false,1191527309⟩⟩,
        ⟨⟨true,123520273⟩,⟨true,122876250⟩⟩, ⟨⟨false,12896835⟩,⟨false,12975462⟩⟩,
        ⟨⟨true,1377338⟩,⟨true,1367429⟩⟩, ⟨⟨false,146048⟩,⟨false,147685⟩⟩,
        ⟨⟨true,16153⟩,⟨true,15495⟩⟩, ⟨⟨false,1498⟩,⟨false,2051⟩⟩, ⟨⟨true,478⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14015509626488⟩,⟨false,14029196866683⟩⟩,
        ⟨⟨true,1229789792875⟩,⟨true,1227407369687⟩⟩,
        ⟨⟨false,117912244107⟩,⟨false,118238878296⟩⟩,
        ⟨⟨true,11752302400⟩,⟨true,11710218278⟩⟩, ⟨⟨false,1192762758⟩,⟨false,1198023688⟩⟩,
        ⟨⟨true,124209792⟩,⟨true,123563077⟩⟩, ⟨⟨false,12970287⟩,⟨false,13049274⟩⟩,
        ⟨⟨true,1385290⟩,⟨true,1375343⟩⟩, ⟨⟨false,146909⟩,⟨false,148546⟩⟩,
        ⟨⟨true,16246⟩,⟨true,15588⟩⟩, ⟨⟨false,1509⟩,⟨false,2059⟩⟩, ⟨⟨true,479⟩,⟨false,58⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14037053595177⟩,⟨false,14050754736138⟩⟩, [
        ⟨⟨false,13978126856718⟩,⟨false,13991849812852⟩⟩,
        ⟨⟨true,1222860309859⟩,⟨true,1220478990305⟩⟩,
        ⟨⟨false,117370963384⟩,⟨false,117696942950⟩⟩,
        ⟨⟨true,11687698931⟩,⟨true,11645740378⟩⟩, ⟨⟨false,1186427725⟩,⟨false,1191669595⟩⟩,
        ⟨⟨true,123513003⟩,⟨true,122868883⟩⟩, ⟨⟨false,12897190⟩,⟨false,12975867⟩⟩,
        ⟨⟨true,1377343⟩,⟨true,1367385⟩⟩, ⟨⟨false,146032⟩,⟨false,147717⟩⟩,
        ⟨⟨true,16169⟩,⟨true,15463⟩⟩, ⟨⟨false,1482⟩,⟨false,2083⟩⟩, ⟨⟨true,494⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14037053595177⟩,⟨false,14050754736138⟩⟩,
        ⟨⟨true,1228710620249⟩,⟨true,1226326238265⟩⟩,
        ⟨⟨false,117966694829⟩,⟨false,118293498099⟩⟩,
        ⟨⟨true,11749534921⟩,⟨true,11707438787⟩⟩, ⟨⟨false,1192904413⟩,⟨false,1198166163⟩⟩,
        ⟨⟨true,124202512⟩,⟨true,123555701⟩⟩, ⟨⟨false,12970643⟩,⟨false,13049679⟩⟩,
        ⟨⟨true,1385295⟩,⟨true,1375299⟩⟩, ⟨⟨false,146893⟩,⟨false,148578⟩⟩,
        ⟨⟨true,16262⟩,⟨true,15556⟩⟩, ⟨⟨false,1493⟩,⟨false,2091⟩⟩, ⟨⟨true,495⟩,⟨false,90⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14049460389495⟩,⟨false,14063171666575⟩⟩, [
        ⟨⟨false,13990507197944⟩,⟨false,14004240325665⟩⟩,
        ⟨⟨true,1222054011967⟩,⟨true,1219671271323⟩⟩,
        ⟨⟨false,117423702897⟩,⟨false,117749830282⟩⟩,
        ⟨⟨true,11684234145⟩,⟨true,11642262287⟩⟩, ⟨⟨false,1186656327⟩,⟨false,1191899336⟩⟩,
        ⟨⟨true,123497874⟩,⟨true,122853622⟩⟩, ⟨⟨false,12898173⟩,⟨false,12976906⟩⟩,
        ⟨⟨true,1377300⟩,⟨true,1367293⟩⟩, ⟨⟨false,146016⟩,⟨false,147749⟩⟩,
        ⟨⟨true,16185⟩,⟨true,15431⟩⟩, ⟨⟨false,1466⟩,⟨false,2115⟩⟩, ⟨⟨true,510⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14049460389495⟩,⟨false,14063171666575⟩⟩,
        ⟨⟨true,1227902584448⟩,⟨true,1225516781959⟩⟩,
        ⟨⟨false,118019549011⟩,⟨false,118346500185⟩⟩,
        ⟨⟨true,11746062538⟩,⟨true,11703953083⟩⟩, ⟨⟨false,1193133521⟩,⟨false,1198396411⟩⟩,
        ⟨⟨true,124187351⟩,⟨true,123540405⟩⟩, ⟨⟨false,12971629⟩,⟨false,13050720⟩⟩,
        ⟨⟨true,1385251⟩,⟨true,1375207⟩⟩, ⟨⟨false,146877⟩,⟨false,148610⟩⟩,
        ⟨⟨true,16278⟩,⟨true,15524⟩⟩, ⟨⟨false,1477⟩,⟨false,2123⟩⟩, ⟨⟨true,511⟩,⟨false,122⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14056544089389⟩,⟨false,14070262402317⟩⟩, [
        ⟨⟨false,13997568023416⟩,⟨false,14011308206757⟩⟩,
        ⟨⟨true,1221487443677⟩,⟨true,1219103677145⟩⟩,
        ⟨⟨false,117469296378⟩,⟨false,117795545591⟩⟩,
        ⟨⟨true,11680554467⟩,⟨true,11638569430⟩⟩, ⟨⟨false,1186954157⟩,⟨false,1192198523⟩⟩,
        ⟨⟨true,123473717⟩,⟨true,122829290⟩⟩, ⟨⟨false,12900117⟩,⟨false,12978911⟩⟩,
        ⟨⟨true,1377163⟩,⟨true,1367107⟩⟩, ⟨⟨false,146004⟩,⟨false,147785⟩⟩,
        ⟨⟨true,16201⟩,⟨true,15399⟩⟩, ⟨⟨false,1450⟩,⟨false,2147⟩⟩, ⟨⟨true,526⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14056544089389⟩,⟨false,14070262402317⟩⟩,
        ⟨⟨true,1227334169986⟩,⟨true,1224947341625⟩⟩,
        ⟨⟨false,118065291925⟩,⟨false,118392365064⟩⟩,
        ⟨⟨true,11742370727⟩,⟨true,11700248077⟩⟩, ⟨⟨false,1193432337⟩,⟨false,1198696589⟩⟩,
        ⟨⟨true,124163115⟩,⟨true,123515992⟩⟩, ⟨⟨false,12973582⟩,⟨false,13052731⟩⟩,
        ⟨⟨true,1385114⟩,⟨true,1375021⟩⟩, ⟨⟨false,146865⟩,⟨false,148646⟩⟩,
        ⟨⟨true,16294⟩,⟨true,15492⟩⟩, ⟨⟨false,1461⟩,⟨false,2155⟩⟩, ⟨⟨true,527⟩,⟨false,154⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14060553932874⟩,⟨false,14074276953446⟩⟩, [
        ⟨⟨false,14001559582625⟩,⟨false,14015304482415⟩⟩,
        ⟨⟨true,1221106521954⟩,⟨true,1218722028967⟩⟩,
        ⟨⟨false,117505723761⟩,⟨false,117832069545⟩⟩,
        ⟨⟨true,11677063778⟩,⟨true,11635066651⟩⟩, ⟨⟨false,1187289343⟩,⟨false,1192535166⟩⟩,
        ⟨⟨true,123441484⟩,⟨true,122796850⟩⟩, ⟨⟨false,12903203⟩,⟨false,12982064⟩⟩,
        ⟨⟨true,1376887⟩,⟨true,1366780⟩⟩, ⟨⟨false,146009⟩,⟨false,147839⟩⟩,
        ⟨⟨true,16217⟩,⟨true,15367⟩⟩, ⟨⟨false,1434⟩,⟨false,2179⟩⟩, ⟨⟨true,542⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14060553932874⟩,⟨false,14074276953446⟩⟩,
        ⟨⟨true,1226951496089⟩,⟨true,1224563940797⟩⟩,
        ⟨⟨false,118101887565⟩,⟨false,118429057454⟩⟩,
        ⟨⟨true,11738863849⟩,⟨true,11696729078⟩⟩, ⟨⟨false,1193769083⟩,⟨false,1199034796⟩⟩,
        ⟨⟨true,124130733⟩,⟨true,123483398⟩⟩, ⟨⟨false,12976684⟩,⟨false,13055898⟩⟩,
        ⟨⟨true,1384835⟩,⟨true,1374694⟩⟩, ⟨⟨false,146871⟩,⟨false,148700⟩⟩,
        ⟨⟨true,16310⟩,⟨true,15460⟩⟩, ⟨⟨false,1445⟩,⟨false,2187⟩⟩, ⟨⟨true,543⟩,⟨false,186⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14062804341505⟩,⟨false,14076530421081⟩⟩, [
        ⟨⟨false,14003796203757⟩,⟨false,14017544164628⟩⟩,
        ⟨⟨true,1220858930845⟩,⟨true,1218473934588⟩⟩,
        ⟨⟨false,117533174399⟩,⟨false,117859594581⟩⟩,
        ⟨⟨true,11674015598⟩,⟨true,11632008014⟩⟩, ⟨⟨false,1187628332⟩,⟨false,1192875600⟩⟩,
        ⟨⟨true,123403744⟩,⟨true,122758879⟩⟩, ⟨⟨false,12907389⟩,⟨false,12986325⟩⟩,
        ⟨⟨true,1376441⟩,⟨true,1366282⟩⟩, ⟨⟨false,146037⟩,⟨false,147916⟩⟩,
        ⟨⟨true,16233⟩,⟨true,15335⟩⟩, ⟨⟨false,1418⟩,⟨false,2211⟩⟩, ⟨⟨true,558⟩,⟨false,218⟩⟩], [
        ⟨⟨false,14062804341505⟩,⟨false,14076530421081⟩⟩,
        ⟨⟨true,1226702373948⟩,⟨true,1224314314565⟩⟩,
        ⟨⟨false,118129508485⟩,⟨false,118456752979⟩⟩,
        ⟨⟨true,11735796701⟩,⟨true,11693651434⟩⟩, ⟨⟨false,1194110189⟩,⟨false,1199377350⟩⟩,
        ⟨⟨true,124092757⟩,⟨true,123445191⟩⟩, ⟨⟨false,12980899⟩,⟨false,13060185⟩⟩,
        ⟨⟨true,1384385⟩,⟨true,1374193⟩⟩, ⟨⟨false,146900⟩,⟨false,148777⟩⟩,
        ⟨⟨true,16326⟩,⟨true,15428⟩⟩, ⟨⟨false,1429⟩,⟨false,2219⟩⟩, ⟨⟨true,559⟩,⟨false,218⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,186524293998⟩,⟨false,196341362103⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,186524293998⟩,⟨false,196341362103⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z65B1
