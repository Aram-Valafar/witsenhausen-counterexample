import Discharge.CalEarly.P3Z90D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z90B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z90D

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

private def midA : Iv := ⟨⟨false,22701193436674⟩,⟨false,22703232501633⟩⟩
private def halfA : Iv := ⟨⟨false,4015600031609⟩,⟨false,4015663370765⟩⟩
private def midB : Iv := ⟨⟨false,30744424348350⟩,⟨false,30745475550407⟩⟩
private def halfB : Iv := ⟨⟨false,4026579678009⟩,⟨false,4027630880066⟩⟩
private def midDiff : Iv := ⟨⟨true,8043230911679⟩,⟨true,8042243048772⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141126575037⟩,⟨true,4141069363583⟩⟩,
    ⟨⟨false,132055383885⟩,⟨false,132056311444⟩⟩, ⟨⟨false,1180474064⟩,⟨false,1180564965⟩⟩,
    ⟨⟨true,13612710⟩,⟨true,13612579⟩⟩, ⟨⟨true,1048523⟩,⟨true,1048431⟩⟩,
    ⟨⟨false,10888⟩,⟨false,10892⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141071618614⟩,⟨false,4141124355853⟩⟩,
    ⟨⟨false,127789461715⟩,⟨false,127825483810⟩⟩, ⟨⟨false,1381454645⟩,⟨false,1382126748⟩⟩,
    ⟨⟨true,11076877⟩,⟨true,11064082⟩⟩, ⟨⟨true,1171491⟩,⟨true,1170206⟩⟩,
    ⟨⟨false,3969⟩,⟨false,3992⟩⟩, ⟨⟨false,1690⟩,⟨false,1698⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1844818916680⟩,⟨false,1845426865018⟩⟩, [
        ⟨⟨false,1833237134169⟩,⟨false,1833851420638⟩⟩,
        ⟨⟨true,205675618114⟩,⟨true,205504207182⟩⟩,
        ⟨⟨false,23068526986⟩,⟨false,23099513797⟩⟩, ⟨⟨true,2597881387⟩,⟨true,2593051456⟩⟩,
        ⟨⟨false,291869455⟩,⟨false,292567742⟩⟩, ⟨⟨true,32992686⟩,⟨true,32896182⟩⟩,
        ⟨⟨false,3712553⟩,⟨false,3725519⟩⟩, ⟨⟨true,421248⟩,⟨true,419515⟩⟩,
        ⟨⟨false,47455⟩,⟨false,47706⟩⟩, ⟨⟨true,5429⟩,⟨true,5356⟩⟩,
        ⟨⟨false,584⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1844818916680⟩,⟨false,1845426865018⟩⟩,
        ⟨⟨true,206977459781⟩,⟨true,206806084631⟩⟩,
        ⟨⟨false,23215065264⟩,⟨false,23246125691⟩⟩, ⟨⟨true,2614414864⟩,⟨true,2609567706⟩⟩,
        ⟨⟨false,293733446⟩,⟨false,294434704⟩⟩, ⟨⟨true,33203776⟩,⟨true,33106824⟩⟩,
        ⟨⟨false,3736386⟩,⟨false,3749421⟩⟩, ⟨⟨true,423956⟩,⟨true,422217⟩⟩,
        ⟨⟨false,47759⟩,⟨false,48014⟩⟩, ⟨⟨true,5464⟩,⟨true,5389⟩⟩,
        ⟨⟨false,587⟩,⟨false,643⟩⟩, ⟨⟨true,94⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3186511572898⟩,⟨false,3187510618854⟩⟩, [
        ⟨⟨false,3168539060256⟩,⟨false,3169548977340⟩⟩,
        ⟨⟨true,336083116957⟩,⟨true,335798467949⟩⟩,
        ⟨⟨false,35805504525⟩,⟨false,35855025373⟩⟩, ⟨⟨true,3847811839⟩,⟨true,3840419111⟩⟩,
        ⟨⟨false,414246412⟩,⟨false,415271168⟩⟩, ⟨⟨true,45059690⟩,⟨true,44923538⟩⟩,
        ⟨⟨false,4896654⟩,⟨false,4914312⟩⟩, ⟨⟨true,538580⟩,⟨true,536277⟩⟩,
        ⟨⟨false,58969⟩,⟨false,59324⟩⟩, ⟨⟨true,6602⟩,⟨true,6474⟩⟩,
        ⟨⟨false,673⟩,⟨false,774⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3186511572898⟩,⟨false,3187510618854⟩⟩,
        ⟨⟨true,338010757122⟩,⟨true,337726212089⟩⟩,
        ⟨⟨false,36013445913⟩,⟨false,36063071356⟩⟩, ⟨⟨true,3870386968⟩,⟨true,3862970185⟩⟩,
        ⟨⟨false,416704549⟩,⟨false,417733324⟩⟩, ⟨⟨true,45329520⟩,⟨true,45192771⟩⟩,
        ⟨⟨false,4926276⟩,⟨false,4944017⟩⟩, ⟨⟨true,541862⟩,⟨true,539550⟩⟩,
        ⟨⟨false,59332⟩,⟨false,59688⟩⟩, ⟨⟨true,6642⟩,⟨true,6513⟩⟩,
        ⟨⟨false,676⟩,⟨false,782⟩⟩, ⟨⟨true,130⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4154197202308⟩,⟨false,4155441551498⟩⟩, [
        ⟨⟨false,4132885731079⟩,⟨false,4134144005685⟩⟩,
        ⟨⟨true,416183039567⟩,⟨true,415823909196⟩⟩,
        ⟨⟨false,42463330289⟩,⟨false,42523649045⟩⟩, ⟨⟨true,4404410735⟩,⟨true,4395723527⟩⟩,
        ⟨⟨false,460677191⟩,⟨false,461843991⟩⟩, ⟨⟨true,48966188⟩,⟨true,48815198⟩⟩,
        ⟨⟨false,5223599⟩,⟨false,5242786⟩⟩, ⟨⟨true,566277⟩,⟨true,563796⟩⟩,
        ⟨⟨false,61271⟩,⟨false,61686⟩⟩, ⟨⟨true,6825⟩,⟨true,6646⟩⟩,
        ⟨⟨false,665⟩,⟨false,815⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4154197202308⟩,⟨false,4155441551498⟩⟩,
        ⟨⟨true,418389115058⟩,⟨true,418030145288⟩⟩,
        ⟨⟨false,42694557445⟩,⟨false,42754993041⟩⟩, ⟨⟨true,4428940098⟩,⟨true,4420226352⟩⟩,
        ⟨⟨false,463299306⟩,⟨false,464470459⟩⟩, ⟨⟨true,49249863⟩,⟨true,49098238⟩⟩,
        ⟨⟨false,5254389⟩,⟨false,5273658⟩⟩, ⟨⟨true,569657⟩,⟨true,567168⟩⟩,
        ⟨⟨false,61640⟩,⟨false,62059⟩⟩, ⟨⟨true,6866⟩,⟨true,6685⟩⟩,
        ⟨⟨false,669⟩,⟨false,823⟩⟩, ⟨⟨true,162⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4846342845356⟩,⟨false,4847736380277⟩⟩, [
        ⟨⟨false,4823409184593⟩,⟨false,4824818578099⟩⟩,
        ⟨⟨true,463409748147⟩,⟨true,463001708842⟩⟩,
        ⟨⟨false,45698877825⟩,⟨false,45765279819⟩⟩, ⟨⟨true,4627752622⟩,⟨true,4618453016⟩⟩,
        ⟨⟨false,476065460⟩,⟨false,477288379⟩⟩, ⟨⟨true,50038022⟩,⟨true,49882126⟩⟩,
        ⟨⟨false,5297813⟩,⟨false,5317443⟩⟩, ⟨⟨true,571515⟩,⟨true,568960⟩⟩,
        ⟨⟨false,61610⟩,⟨false,62077⟩⟩, ⟨⟨true,6874⟩,⟨true,6647⟩⟩,
        ⟨⟨false,649⟩,⟨false,847⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4846342845356⟩,⟨false,4847736380277⟩⟩,
        ⟨⟨true,465727457458⟩,⟨true,465319614204⟩⟩,
        ⟨⟨false,45937820202⟩,⟨false,46004343527⟩⟩, ⟨⟨true,4652817726⟩,⟨true,4643490781⟩⟩,
        ⟨⟨false,478724795⟩,⟨false,479952153⟩⟩, ⟨⟨true,50324304⟩,⟨true,50167765⟩⟩,
        ⟨⟨false,5328785⟩,⟨false,5348496⟩⟩, ⟨⟨true,574906⟩,⟨true,572340⟩⟩,
        ⟨⟨false,61981⟩,⟨false,62451⟩⟩, ⟨⟨true,6915⟩,⟨true,6686⟩⟩,
        ⟨⟨false,653⟩,⟨false,855⟩⟩, ⟨⟨true,194⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5337298917046⟩,⟨false,5338779662587⟩⟩, [
        ⟨⟨false,5313654982645⟩,⟨false,5315152719877⟩⟩,
        ⟨⟨true,489714191010⟩,⟨true,489274017679⟩⟩,
        ⟨⟨false,47115607817⟩,⟨false,47185275556⟩⟩, ⟨⟨true,4704876674⟩,⟨true,4695313669⟩⟩,
        ⟨⟨false,480259724⟩,⟨false,481501917⟩⟩, ⟨⟨true,50269539⟩,⟨true,50112276⟩⟩,
        ⟨⟨false,5310493⟩,⟨false,5330247⟩⟩, ⟨⟨true,572248⟩,⟨true,569642⟩⟩,
        ⟨⟨false,61625⟩,⟨false,62140⟩⟩, ⟨⟨true,6906⟩,⟨true,6631⟩⟩,
        ⟨⟨false,633⟩,⟨false,879⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5337298917046⟩,⟨false,5338779662587⟩⟩,
        ⟨⟨true,492070416437⟩,⟨true,491630456929⟩⟩,
        ⟨⟨false,47356652987⟩,⟨false,47426443553⟩⟩, ⟨⟨true,4730057391⟩,⟨true,4720466831⟩⟩,
        ⟨⟨false,482925425⟩,⟨false,484172085⟩⟩, ⟨⟨true,50556178⟩,⟨true,50398267⟩⟩,
        ⟨⟨false,5341485⟩,⟨false,5361319⟩⟩, ⟨⟨true,575639⟩,⟨true,573022⟩⟩,
        ⟨⟨false,61996⟩,⟨false,62514⟩⟩, ⟨⟨true,6947⟩,⟨true,6670⟩⟩,
        ⟨⟨false,637⟩,⟨false,887⟩⟩, ⟨⟨true,226⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5682657082528⟩,⟨false,5684186100396⟩⟩, [
        ⟨⟨false,5658749598962⟩,⟨false,5660296204281⟩⟩,
        ⟨⟨true,503121371676⟩,⟨true,502660012621⟩⟩,
        ⟨⟨false,47641088753⟩,⟨false,47712379830⟩⟩, ⟨⟨true,4725838247⟩,⟨true,4716177952⟩⟩,
        ⟨⟨false,481097029⟩,⟨false,482344527⟩⟩, ⟨⟨true,50303762⟩,⟨true,50146199⟩⟩,
        ⟨⟨false,5311859⟩,⟨false,5331671⟩⟩, ⟨⟨true,572331⟩,⟨true,569674⟩⟩,
        ⟨⟨false,61609⟩,⟨false,62172⟩⟩, ⟨⟨true,6938⟩,⟨true,6615⟩⟩,
        ⟨⟨false,617⟩,⟨false,911⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5682657082528⟩,⟨false,5684186100396⟩⟩,
        ⟨⟨true,505488054405⟩,⟨true,505026915973⟩⟩,
        ⟨⟨false,47882553858⟩,⟨false,47953968195⟩⟩, ⟨⟨true,4751036029⟩,⟨true,4741348136⟩⟩,
        ⟨⟨false,483763425⟩,⟨false,485015396⟩⟩, ⟨⟨true,50590432⟩,⟨true,50432219⟩⟩,
        ⟨⟨false,5342851⟩,⟨false,5362743⟩⟩, ⟨⟨true,575722⟩,⟨true,573055⟩⟩,
        ⟨⟨false,61980⟩,⟨false,62546⟩⟩, ⟨⟨true,6979⟩,⟨true,6654⟩⟩,
        ⟨⟨false,621⟩,⟨false,919⟩⟩, ⟨⟨true,258⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5923580363414⟩,⟨false,5925133946337⟩⟩, [
        ⟨⟨false,5899601461948⟩,⟨false,5901172889926⟩⟩,
        ⟨⟨true,508896619032⟩,⟨true,508421202041⟩⟩,
        ⟨⟨false,47783295524⟩,⟨false,47855282324⟩⟩, ⟨⟨true,4729474772⟩,⟨true,4719787516⟩⟩,
        ⟨⟨false,481190871⟩,⟨false,482439358⟩⟩, ⟨⟨true,50306306⟩,⟨true,50148669⟩⟩,
        ⟨⟨false,5311902⟩,⟨false,5331763⟩⟩, ⟨⟨true,572363⟩,⟨true,569658⟩⟩,
        ⟨⟨false,61593⟩,⟨false,62204⟩⟩, ⟨⟨true,6970⟩,⟨true,6599⟩⟩,
        ⟨⟨false,601⟩,⟨false,943⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5923580363414⟩,⟨false,5925133946337⟩⟩,
        ⟨⟨true,511265112803⟩,⟨true,510789918010⟩⟩,
        ⟨⟨false,48024807759⟩,⟨false,48096917913⟩⟩, ⟨⟨true,4754673812⟩,⟨true,4744958948⟩⟩,
        ⟨⟨false,483857300⟩,⟨false,485110261⟩⟩, ⟨⟨true,50592976⟩,⟨true,50434689⟩⟩,
        ⟨⟨false,5342894⟩,⟨false,5362835⟩⟩, ⟨⟨true,575754⟩,⟨true,573039⟩⟩,
        ⟨⟨false,61964⟩,⟨false,62578⟩⟩, ⟨⟨true,7011⟩,⟨true,6638⟩⟩,
        ⟨⟨false,605⟩,⟨false,951⟩⟩, ⟨⟨true,290⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6090255091280⟩,⟨false,6091819374172⟩⟩, [
        ⟨⟨false,6066267851082⟩,⟨false,6067850039941⟩⟩,
        ⟨⟨true,510403143787⟩,⟨true,509918313161⟩⟩,
        ⟨⟨false,47799814309⟩,⟨false,47871995370⟩⟩, ⟨⟨true,4729680099⟩,⟨true,4719989289⟩⟩,
        ⟨⟨false,481193466⟩,⟨false,482442050⟩⟩, ⟨⟨true,50306369⟩,⟨true,50148684⟩⟩,
        ⟨⟨false,5311886⟩,⟨false,5331795⟩⟩, ⟨⟨true,572395⟩,⟨true,569642⟩⟩,
        ⟨⟨false,61577⟩,⟨false,62236⟩⟩, ⟨⟨true,7002⟩,⟨true,6583⟩⟩,
        ⟨⟨false,585⟩,⟨false,975⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6090255091280⟩,⟨false,6091819374172⟩⟩,
        ⟨⟨true,512771739323⟩,⟨true,512287130920⟩⟩,
        ⟨⟨false,48041327858⟩,⟨false,48113632281⟩⟩, ⟨⟨true,4754879158⟩,⟨true,4745160737⟩⟩,
        ⟨⟨false,483859895⟩,⟨false,485112953⟩⟩, ⟨⟨true,50593039⟩,⟨true,50434704⟩⟩,
        ⟨⟨false,5342878⟩,⟨false,5362867⟩⟩, ⟨⟨true,575786⟩,⟨true,573023⟩⟩,
        ⟨⟨false,61948⟩,⟨false,62610⟩⟩, ⟨⟨true,7043⟩,⟨true,6622⟩⟩,
        ⟨⟨false,589⟩,⟨false,983⟩⟩, ⟨⟨true,322⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6204604671926⟩,⟨false,6206176253230⟩⟩, [
        ⟨⟨false,6180614294959⟩,⟨false,6182203812892⟩⟩,
        ⟨⟨true,509720889638⟩,⟨true,509229673031⟩⟩,
        ⟨⟨false,47806014251⟩,⟨false,47878280863⟩⟩, ⟨⟨true,4729616505⟩,⟨true,4719924402⟩⟩,
        ⟨⟨false,481194148⟩,⟨false,482442790⟩⟩, ⟨⟨true,50306382⟩,⟨true,50148649⟩⟩,
        ⟨⟨false,5311870⟩,⟨false,5331827⟩⟩, ⟨⟨true,572412⟩,⟨true,569611⟩⟩,
        ⟨⟨false,61561⟩,⟨false,62268⟩⟩, ⟨⟨true,7019⟩,⟨true,6552⟩⟩,
        ⟨⟨false,569⟩,⟨false,1007⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6204604671926⟩,⟨false,6206176253230⟩⟩,
        ⟨⟨true,512089452907⟩,⟨true,511598458813⟩⟩,
        ⟨⟨false,48047528154⟩,⟨false,48119918130⟩⟩, ⟨⟨true,4754815559⟩,⟨true,4745095845⟩⟩,
        ⟨⟨false,483860577⟩,⟨false,485113693⟩⟩, ⟨⟨true,50593052⟩,⟨true,50434669⟩⟩,
        ⟨⟨false,5342862⟩,⟨false,5362899⟩⟩, ⟨⟨true,575803⟩,⟨true,572992⟩⟩,
        ⟨⟨false,61932⟩,⟨false,62642⟩⟩, ⟨⟨true,7060⟩,⟨true,6591⟩⟩,
        ⟨⟨false,573⟩,⟨false,1015⟩⟩, ⟨⟨true,339⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6282403331511⟩,⟨false,6283983159271⟩⟩, [
        ⟨⟨false,6258394918053⟩,⟨false,6259992766991⟩⟩,
        ⟨⟨true,508084459375⟩,⟨true,507588848552⟩⟩,
        ⟨⟨false,47841909779⟩,⟨false,47914352535⟩⟩, ⟨⟨true,4728798984⟩,⟨true,4719100742⟩⟩,
        ⟨⟨false,481213377⟩,⟨false,482462242⟩⟩, ⟨⟨true,50305940⟩,⟨true,50148156⟩⟩,
        ⟨⟨false,5311860⟩,⟨false,5331865⟩⟩, ⟨⟨true,572428⟩,⟨true,569579⟩⟩,
        ⟨⟨false,61545⟩,⟨false,62300⟩⟩, ⟨⟨true,7035⟩,⟨true,6520⟩⟩,
        ⟨⟨false,553⟩,⟨false,1039⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6282403331511⟩,⟨false,6283983159271⟩⟩,
        ⟨⟨true,510452611736⟩,⟨true,509957224537⟩⟩,
        ⟨⟨false,48083433353⟩,⟨false,48155999476⟩⟩, ⟨⟨true,4753997805⟩,⟨true,4744271950⟩⟩,
        ⟨⟨false,483879812⟩,⟨false,485133152⟩⟩, ⟨⟨true,50592610⟩,⟨true,50434176⟩⟩,
        ⟨⟨false,5342852⟩,⟨false,5362937⟩⟩, ⟨⟨true,575819⟩,⟨true,572960⟩⟩,
        ⟨⟨false,61916⟩,⟨false,62674⟩⟩, ⟨⟨true,7076⟩,⟨true,6559⟩⟩,
        ⟨⟨false,557⟩,⟨false,1047⟩⟩, ⟨⟨true,355⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6334895140399⟩,⟨false,6336482762182⟩⟩, [
        ⟨⟨false,6310851786109⟩,⟨false,6312457527099⟩⟩,
        ⟨⟨true,506186677129⟩,⟨true,505688007175⟩⟩,
        ⟨⟨false,47911563683⟩,⟨false,47984216864⟩⟩, ⟨⟨true,4726206436⟩,⟨true,4716496707⟩⟩,
        ⟨⟨false,481311152⟩,⟨false,482560638⟩⟩, ⟨⟨true,50302227⟩,⟨true,50144369⟩⟩,
        ⟨⟨false,5311981⟩,⟨false,5332034⟩⟩, ⟨⟨true,572444⟩,⟨true,569547⟩⟩,
        ⟨⟨false,61529⟩,⟨false,62332⟩⟩, ⟨⟨true,7051⟩,⟨true,6488⟩⟩,
        ⟨⟨false,537⟩,⟨false,1071⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6334895140399⟩,⟨false,6336482762182⟩⟩,
        ⟨⟨true,508553528981⟩,⟨true,508055084449⟩⟩,
        ⟨⟨false,48153136323⟩,⟨false,48225912860⟩⟩, ⟨⟨true,4751403388⟩,⟨true,4741666035⟩⟩,
        ⟨⟨false,483977659⟩,⟨false,485231620⟩⟩, ⟨⟨true,50588894⟩,⟨true,50430386⟩⟩,
        ⟨⟨false,5342973⟩,⟨false,5363106⟩⟩, ⟨⟨true,575835⟩,⟨true,572928⟩⟩,
        ⟨⟨false,61900⟩,⟨false,62706⟩⟩, ⟨⟨true,7092⟩,⟨true,6527⟩⟩,
        ⟨⟨false,541⟩,⟨false,1079⟩⟩, ⟨⟨true,371⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6370018241100⟩,⟨false,6371612581080⟩⟩, [
        ⟨⟨false,6345928119379⟩,⟨false,6347540669007⟩⟩,
        ⟨⟨true,504384363554⟩,⟨true,503883542320⟩⟩,
        ⟨⟨false,48004840312⟩,⟨false,48077701168⟩⟩, ⟨⟨true,4721344249⟩,⟨true,4711618949⟩⟩,
        ⟨⟨false,481566367⟩,⟨false,482816960⟩⟩, ⟨⟨true,50288761⟩,⟨true,50130785⟩⟩,
        ⟨⟨false,5312676⟩,⟨false,5332781⟩⟩, ⟨⟨true,572429⟩,⟨true,569484⟩⟩,
        ⟨⟨false,61513⟩,⟨false,62364⟩⟩, ⟨⟨true,7067⟩,⟨true,6456⟩⟩,
        ⟨⟨false,521⟩,⟨false,1103⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6370018241100⟩,⟨false,6371612581080⟩⟩,
        ⟨⟨true,506748777688⟩,⟨true,506248183965⟩⟩,
        ⟨⟨false,48246540921⟩,⟨false,48319525143⟩⟩, ⟨⟨true,4746534437⟩,⟨true,4736781507⟩⟩,
        ⟨⟨false,484233233⟩,⟨false,485488301⟩⟩, ⟨⟨true,50575407⟩,⟨true,50416782⟩⟩,
        ⟨⟨false,5343669⟩,⟨false,5363853⟩⟩, ⟨⟨true,575820⟩,⟨true,572865⟩⟩,
        ⟨⟨false,61884⟩,⟨false,62738⟩⟩, ⟨⟨true,7108⟩,⟨true,6495⟩⟩,
        ⟨⟨false,525⟩,⟨false,1111⟩⟩, ⟨⟨true,387⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6393324686579⟩,⟨false,6394924489181⟩⟩, [
        ⟨⟨false,6369182545584⟩,⟨false,6370800631872⟩⟩,
        ⟨⟨true,502834402469⟩,⟨true,502332056771⟩⟩,
        ⟨⟨false,48108593605⟩,⟨false,48181640868⟩⟩, ⟨⟨true,4714368921⟩,⟨true,4704625652⟩⟩,
        ⟨⟨false,482037317⟩,⟨false,483289516⟩⟩, ⟨⟨true,50256850⟩,⟨true,50098696⟩⟩,
        ⟨⟨false,5314825⟩,⟨false,5334991⟩⟩, ⟨⟨true,572306⟩,⟨true,569311⟩⟩,
        ⟨⟨false,61499⟩,⟨false,62398⟩⟩, ⟨⟨true,7083⟩,⟨true,6424⟩⟩,
        ⟨⟨false,505⟩,⟨false,1135⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6393324686579⟩,⟨false,6394924489181⟩⟩,
        ⟨⟨true,505195319449⟩,⟨true,504693203260⟩⟩,
        ⟨⟨false,48350530341⟩,⟨false,48423701012⟩⟩, ⟨⟨true,4739543098⟩,⟨true,4729772188⟩⟩,
        ⟨⟨false,484705273⟩,⟨false,485961948⟩⟩, ⟨⟨true,50543421⟩,⟨true,50384619⟩⟩,
        ⟨⟨false,5345825⟩,⟨false,5366067⟩⟩, ⟨⟨true,575696⟩,⟨true,572690⟩⟩,
        ⟨⟨false,61870⟩,⟨false,62772⟩⟩, ⟨⟨true,7124⟩,⟨true,6463⟩⟩,
        ⟨⟨false,509⟩,⟨false,1143⟩⟩, ⟨⟨true,403⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6408661711431⟩,⟨false,6410265774678⟩⟩, [
        ⟨⟨false,6384467896421⟩,⟨false,6386090299193⟩⟩,
        ⟨⟨true,501581218765⟩,⟨true,501077776837⟩⟩,
        ⟨⟨false,48211630568⟩,⟨false,48284836114⟩⟩, ⟨⟨true,4705872664⟩,⟨true,4696110846⟩⟩,
        ⟨⟨false,482739916⟩,⟨false,483994113⟩⟩, ⟨⟨true,50198604⟩,⟨true,50040203⟩⟩,
        ⟨⟨false,5319649⟩,⟨false,5339883⟩⟩, ⟨⟨true,571927⟩,⟨true,568881⟩⟩,
        ⟨⟨false,61509⟩,⟨false,62456⟩⟩, ⟨⟨true,7099⟩,⟨true,6392⟩⟩,
        ⟨⟨false,489⟩,⟨false,1167⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6408661711431⟩,⟨false,6410265774678⟩⟩,
        ⟨⟨true,503937874744⟩,⟨true,503434664193⟩⟩,
        ⟨⟨false,48453919665⟩,⟨false,48527248710⟩⟩, ⟨⟨true,4731017620⟩,⟨true,4721228133⟩⟩,
        ⟨⟨false,485410302⟩,⟨false,486668979⟩⟩, ⟨⟨true,50484973⟩,⟨true,50325925⟩⟩,
        ⟨⟨false,5350666⟩,⟨false,5370973⟩⟩, ⟨⟨true,575315⟩,⟨true,572257⟩⟩,
        ⟨⟨false,61880⟩,⟨false,62830⟩⟩, ⟨⟨true,7140⟩,⟨true,6431⟩⟩,
        ⟨⟨false,493⟩,⟨false,1175⟩⟩, ⟨⟨true,419⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6418670651343⟩,⟨false,6420277932789⟩⟩, [
        ⟨⟨false,6394429340175⟩,⟨false,6396055000564⟩⟩,
        ⟨⟨true,500611149472⟩,⟨true,500106906355⟩⟩,
        ⟨⟨false,48306291313⟩,⟨false,48379626424⟩⟩, ⟨⟨true,4696616499⟩,⟨true,4686836866⟩⟩,
        ⟨⟨false,483646877⟩,⟨false,484903322⟩⟩, ⟨⟨true,50109574⟩,⟨true,49950861⟩⟩,
        ⟨⟨false,5328387⟩,⟨false,5348699⟩⟩, ⟨⟨true,571087⟩,⟨true,567987⟩⟩,
        ⟨⟨false,61570⟩,⟨false,62565⟩⟩, ⟨⟨true,7115⟩,⟨true,6360⟩⟩,
        ⟨⟨false,473⟩,⟨false,1199⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6418670651343⟩,⟨false,6420277932789⟩⟩,
        ⟨⟨true,502963161054⟩,⟨true,502459150706⟩⟩,
        ⟨⟨false,48549035488⟩,⟨false,48622494227⟩⟩, ⟨⟨true,4721716772⟩,⟨true,4711909435⟩⟩,
        ⟨⟨false,486321658⟩,⟨false,487582588⟩⟩, ⟨⟨true,50395509⟩,⟨true,50236149⟩⟩,
        ⟨⟨false,5359445⟩,⟨false,5379833⟩⟩, ⟨⟨true,574469⟩,⟨true,571361⟩⟩,
        ⟨⟨false,61941⟩,⟨false,62939⟩⟩, ⟨⟨true,7156⟩,⟨true,6399⟩⟩,
        ⟨⟨false,477⟩,⟨false,1207⟩⟩, ⟨⟨true,435⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6425148293084⟩,⟨false,6426757942598⟩⟩, [
        ⟨⟨false,6400865769777⟩,⟨false,6402493824364⟩⟩,
        ⟨⟨true,499884853537⟩,⟨true,499380027264⟩⟩,
        ⟨⟨false,48388373707⟩,⟨false,48461811998⟩⟩, ⟨⟨true,4687325697⟩,⟨true,4677529862⟩⟩,
        ⟨⟨false,484700112⟩,⟨false,485958929⟩⟩, ⟨⟨true,49990008⟩,⟨true,49830931⟩⟩,
        ⟨⟨false,5341963⟩,⟨false,5362365⟩⟩, ⟨⟨true,569564⟩,⟨true,566406⟩⟩,
        ⟨⟨false,61724⟩,⟨false,62767⟩⟩, ⟨⟨true,7119⟩,⟨true,6316⟩⟩,
        ⟨⟨false,457⟩,⟨false,1231⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6425148293084⟩,⟨false,6426757942598⟩⟩,
        ⟨⟨true,502232200250⟩,⟨true,501727607583⟩⟩,
        ⟨⟨false,48631646711⟩,⟨false,48705208803⟩⟩, ⟨⟨true,4712365925⟩,⟨true,4702542342⟩⟩,
        ⟨⟨false,487381721⟩,⟨false,488645031⟩⟩, ⟨⟨true,50275167⟩,⟨true,50115439⟩⟩,
        ⟨⟨false,5373111⟩,⟨false,5393587⟩⟩, ⟨⟨true,572934⟩,⟨true,569773⟩⟩,
        ⟨⟨false,62095⟩,⟨false,63141⟩⟩, ⟨⟨true,7160⟩,⟨true,6355⟩⟩,
        ⟨⟨false,461⟩,⟨false,1239⟩⟩, ⟨⟨true,451⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5091735873432⟩,⟨false,5097867299635⟩⟩, [
        ⟨⟨false,5061761939646⟩,⟨false,5067898374212⟩⟩,
        ⟨⟨true,550355714331⟩,⟨true,549266047879⟩⟩,
        ⟨⟨false,59682760341⟩,⟨false,59847843444⟩⟩, ⟨⟨true,6516842407⟩,⟨true,6493731920⟩⟩,
        ⟨⟨false,707477226⟩,⟨false,710563700⟩⟩, ⟨⟨true,77577995⟩,⟨true,77178390⟩⟩,
        ⟨⟨false,8430146⟩,⟨false,8480791⟩⟩, ⟨⟨true,928312⟩,⟨true,921966⟩⟩,
        ⟨⟨false,100940⟩,⟨false,101757⟩⟩, ⟨⟨true,11185⟩,⟨true,11049⟩⟩,
        ⟨⟨false,1189⟩,⟨false,1251⟩⟩, ⟨⟨true,161⟩,⟨true,106⟩⟩], [
        ⟨⟨false,5091735873432⟩,⟨false,5097867299635⟩⟩,
        ⟨⟨true,553619062652⟩,⟨true,552527360871⟩⟩,
        ⟨⟨false,60038075632⟩,⟨false,60203665349⟩⟩, ⟨⟨true,6555690660⟩,⟨true,6532493415⟩⟩,
        ⟨⟨false,711711163⟩,⟨false,714810596⟩⟩, ⟨⟨true,78042857⟩,⟨true,77641447⟩⟩,
        ⟨⟨false,8480856⟩,⟨false,8531736⟩⟩, ⟨⟨true,933902⟩,⟨true,927526⟩⟩,
        ⟨⟨false,101552⟩,⟨false,102369⟩⟩, ⟨⟨true,11253⟩,⟨true,11115⟩⟩,
        ⟨⟨false,1196⟩,⟨false,1260⟩⟩, ⟨⟨true,162⟩,⟨true,107⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8328643097586⟩,⟨false,8338190949406⟩⟩, [
        ⟨⟨false,8284182611991⟩,⟨false,8293741593846⟩⟩,
        ⟨⟨true,855629412032⟩,⟨true,853960118135⟩⟩,
        ⟨⟨false,88544657801⟩,⟨false,88789293428⟩⟩, ⟨⟨true,9265536781⟩,⟨true,9232500320⟩⟩,
        ⟨⟨false,967819227⟩,⟨false,972078900⟩⟩, ⟨⟨true,102502101⟩,⟨true,101968536⟩⟩,
        ⟨⟨false,10794671⟩,⟨false,10860277⟩⟩, ⟨⟨true,1155873⟩,⟨true,1147856⟩⟩,
        ⟨⟨false,122541⟩,⟨false,123569⟩⟩, ⟨⟨true,13300⟩,⟨true,13098⟩⟩,
        ⟨⟨false,1363⟩,⟨false,1478⟩⟩, ⟨⟨true,205⟩,⟨true,99⟩⟩], [
        ⟨⟨false,8328643097586⟩,⟨false,8338190949406⟩⟩,
        ⟨⟨true,860268041027⟩,⟨true,858596101682⟩⟩,
        ⟨⟨false,89030647582⟩,⟨false,89275962817⟩⟩, ⟨⟨true,9316855746⟩,⟨true,9283704931⟩⟩,
        ⟨⟨false,973240029⟩,⟨false,977516366⟩⟩, ⟨⟨true,103080817⟩,⟨true,102544985⟩⟩,
        ⟨⟨false,10856230⟩,⟨false,10922129⟩⟩, ⟨⟨true,1162511⟩,⟨true,1154457⟩⟩,
        ⟨⟨false,123254⟩,⟨false,124280⟩⟩, ⟨⟨true,13380⟩,⟨true,13172⟩⟩,
        ⟨⟨false,1370⟩,⟨false,1488⟩⟩, ⟨⟨true,206⟩,⟨true,100⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10369233701912⟩,⟨false,10380631953194⟩⟩, [
        ⟨⟨false,10318141419116⟩,⟨false,10329555563613⟩⟩,
        ⟨⟨true,1019696578476⟩,⟨true,1017724763461⟩⟩,
        ⟨⟨false,101763221614⟩,⟨false,102044882143⟩⟩,
        ⟨⟨true,10339162959⟩,⟨true,10302090510⟩⟩, ⟨⟨false,1054575249⟩,⟨false,1059248322⟩⟩,
        ⟨⟨true,109596420⟩,⟨true,109022085⟩⟩, ⟨⟨false,11369457⟩,⟨false,11439011⟩⟩,
        ⟨⟨true,1203205⟩,⟨true,1194785⟩⟩, ⟨⟨false,126359⟩,⟨false,127470⟩⟩,
        ⟨⟨true,13645⟩,⟨true,13389⟩⟩, ⟨⟨false,1363⟩,⟨false,1528⟩⟩, ⟨⟨true,237⟩,⟨true,83⟩⟩], [
        ⟨⟨false,10369233701912⟩,⟨false,10380631953194⟩⟩,
        ⟨⟨true,1024871963983⟩,⟨true,1022897367513⟩⟩,
        ⟨⟨false,102292737773⟩,⟨false,102575132030⟩⟩,
        ⟨⟨true,10394028763⟩,⟨true,10356833991⟩⟩, ⟨⟨false,1060284439⟩,⟨false,1064975122⟩⟩,
        ⟨⟨true,110198793⟩,⟨true,109622087⟩⟩, ⟨⟨false,11432946⟩,⟨false,11502801⟩⟩,
        ⟨⟨true,1210002⟩,⟨true,1201543⟩⟩, ⟨⟨false,127089⟩,⟨false,128192⟩⟩,
        ⟨⟨true,13726⟩,⟨true,13464⟩⟩, ⟨⟨false,1370⟩,⟨false,1538⟩⟩, ⟨⟨true,238⟩,⟨true,84⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11644916673643⟩,⟨false,11657282148397⟩⟩, [
        ⟨⟨false,11590999505860⟩,⟨false,11603383938542⟩⟩,
        ⟨⟨true,1104363812962⟩,⟨true,1102236614597⟩⟩,
        ⟨⟨false,107395305756⟩,⟨false,107693530973⟩⟩,
        ⟨⟨true,10717400146⟩,⟨true,10678794415⟩⟩, ⟨⟨false,1079860667⟩,⟨false,1084665919⟩⟩,
        ⟨⟨true,111310431⟩,⟨true,110725146⟩⟩, ⟨⟨false,11484532⟩,⟨false,11554996⟩⟩,
        ⟨⟨true,1211097⟩,⟨true,1202568⟩⟩, ⟨⟨false,126864⟩,⟨false,128030⟩⟩,
        ⟨⟨true,13706⟩,⟨true,13401⟩⟩, ⟨⟨false,1347⟩,⟨false,1560⟩⟩, ⟨⟨true,269⟩,⟨true,67⟩⟩], [
        ⟨⟨false,11644916673643⟩,⟨false,11657282148397⟩⟩,
        ⟨⟨true,1109728151438⟩,⟨true,1107598163043⟩⟩,
        ⟨⟨false,107937504465⟩,⟨false,108236478655⟩⟩,
        ⟨⟨true,10773122215⟩,⟨true,10734392123⟩⟩, ⟨⟨false,1085627581⟩,⟨false,1090450656⟩⟩,
        ⟨⟨true,111916737⟩,⟨true,111329064⟩⟩, ⟨⟨false,11548286⟩,⟨false,11619056⟩⟩,
        ⟨⟨true,1217911⟩,⟨true,1209343⟩⟩, ⟨⟨false,127598⟩,⟨false,128752⟩⟩,
        ⟨⟨true,13787⟩,⟨true,13476⟩⟩, ⟨⟨false,1354⟩,⟨false,1570⟩⟩, ⟨⟨true,270⟩,⟨true,68⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12435760772486⟩,⟨false,12448608403522⟩⟩, [
        ⟨⟨false,12380757903158⟩,⟨false,12393626192894⟩⟩,
        ⟨⟨true,1145664028774⟩,⟨true,1143458173797⟩⟩,
        ⟨⟨false,109559974964⟩,⟨false,109865221487⟩⟩,
        ⟨⟨true,10832272301⟩,⟨true,10793138336⟩⟩, ⟨⟨false,1085934899⟩,⟨false,1090776854⟩⟩,
        ⟨⟨true,111637311⟩,⟨true,111049562⟩⟩, ⟨⟨false,11501933⟩,⟨false,11572587⟩⟩,
        ⟨⟨true,1212070⟩,⟨true,1203486⟩⟩, ⟨⟨false,126890⟩,⟨false,128106⟩⟩,
        ⟨⟨true,13738⟩,⟨true,13385⟩⟩, ⟨⟨false,1331⟩,⟨false,1592⟩⟩, ⟨⟨true,301⟩,⟨true,51⟩⟩], [
        ⟨⟨false,12435760772486⟩,⟨false,12448608403522⟩⟩,
        ⟨⟨true,1151085706602⟩,⟨true,1148877072140⟩⟩,
        ⟨⟨false,110105220262⟩,⟨false,110411219519⟩⟩,
        ⟨⟨true,10888157528⟩,⟨true,10848898768⟩⟩, ⟨⟨false,1091710552⟩,⟨false,1096570361⟩⟩,
        ⟨⟨true,112244090⟩,⟨true,111653951⟩⟩, ⟨⟨false,11565713⟩,⟨false,11636672⟩⟩,
        ⟨⟨true,1218885⟩,⟨true,1210261⟩⟩, ⟨⟨false,127624⟩,⟨false,128828⟩⟩,
        ⟨⟨true,13819⟩,⟨true,13460⟩⟩, ⟨⟨false,1338⟩,⟨false,1602⟩⟩, ⟨⟨true,302⟩,⟨true,52⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12921944301043⟩,⟨false,12935016166529⟩⟩, [
        ⟨⟨false,12866586931255⟩,⟨false,12879680264630⟩⟩,
        ⟨⟨true,1164123697990⟩,⟨true,1161878345705⟩⟩,
        ⟨⟨false,110266522607⟩,⟨false,110574519175⟩⟩,
        ⟨⟨true,10859829437⟩,⟨true,10820539052⟩⟩, ⟨⟨false,1087008504⟩,⟨false,1091858641⟩⟩,
        ⟨⟨true,111680204⟩,⟨true,111092012⟩⟩, ⟨⟨false,11503605⟩,⟨false,11574323⟩⟩,
        ⟨⟨true,1212164⟩,⟨true,1203530⟩⟩, ⟨⟨false,126874⟩,⟨false,128138⟩⟩,
        ⟨⟨true,13770⟩,⟨true,13369⟩⟩, ⟨⟨false,1315⟩,⟨false,1624⟩⟩, ⟨⟨true,333⟩,⟨true,35⟩⟩], [
        ⟨⟨false,12921944301043⟩,⟨false,12935016166529⟩⟩,
        ⟨⟨true,1169559117552⟩,⟨true,1167310991829⟩⟩,
        ⟨⟨false,110812306567⟩,⟨false,111121056660⟩⟩,
        ⟨⟨true,10915736044⟩,⟨true,10876320791⟩⟩, ⟨⟨false,1092785010⟩,⟨false,1097653003⟩⟩,
        ⟨⟨true,112287016⟩,⟨true,111696438⟩⟩, ⟨⟨false,11567387⟩,⟨false,11638409⟩⟩,
        ⟨⟨true,1218979⟩,⟨true,1210305⟩⟩, ⟨⟨false,127608⟩,⟨false,128860⟩⟩,
        ⟨⟨true,13851⟩,⟨true,13444⟩⟩, ⟨⟨false,1322⟩,⟨false,1634⟩⟩, ⟨⟨true,334⟩,⟨true,36⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13218339282760⟩,⟨false,13231503867165⟩⟩, [
        ⟨⟨false,13162896799317⟩,⟨false,13176083158200⟩⟩,
        ⟨⟨true,1171123189039⟩,⟨true,1168857921094⟩⟩,
        ⟨⟨false,110435949267⟩,⟨false,110744879961⟩⟩,
        ⟨⟨true,10864088275⟩,⟨true,10824762820⟩⟩, ⟨⟨false,1087116234⟩,⟨false,1091967612⟩⟩,
        ⟨⟨true,111683066⟩,⟨true,111094796⟩⟩, ⟨⟨false,11503655⟩,⟨false,11574425⟩⟩,
        ⟨⟨true,1212196⟩,⟨true,1203514⟩⟩, ⟨⟨false,126858⟩,⟨false,128170⟩⟩,
        ⟨⟨true,13802⟩,⟨true,13353⟩⟩, ⟨⟨false,1299⟩,⟨false,1656⟩⟩, ⟨⟨true,365⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13218339282760⟩,⟨false,13231503867165⟩⟩,
        ⟨⟨true,1176560728871⟩,⟨true,1174292688938⟩⟩,
        ⟨⟨false,110981787349⟩,⟨false,111291471690⟩⟩,
        ⟨⟨true,10919996298⟩,⟨true,10880545969⟩⟩, ⟨⟨false,1092892779⟩,⟨false,1097762012⟩⟩,
        ⟨⟨true,112289878⟩,⟨true,111699222⟩⟩, ⟨⟨false,11567437⟩,⟨false,11638511⟩⟩,
        ⟨⟨true,1219011⟩,⟨true,1210289⟩⟩, ⟨⟨false,127592⟩,⟨false,128892⟩⟩,
        ⟨⟨true,13883⟩,⟨true,13428⟩⟩, ⟨⟨false,1306⟩,⟨false,1666⟩⟩, ⟨⟨true,366⟩,⟨true,20⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13397524712382⟩,⟨false,13410718772579⟩⟩, [
        ⟨⟨false,13342073164455⟩,⟨false,13355289062422⟩⟩,
        ⟨⟨true,1172766786218⟩,⟨true,1170491239979⟩⟩,
        ⟨⟨false,110453907544⟩,⟨false,110763051695⟩⟩,
        ⟨⟨true,10864309497⟩,⟨true,10824980170⟩⟩, ⟨⟨false,1087118995⟩,⟨false,1091970478⟩⟩,
        ⟨⟨true,111683131⟩,⟨true,111094812⟩⟩, ⟨⟨false,11503639⟩,⟨false,11574457⟩⟩,
        ⟨⟨true,1212228⟩,⟨true,1203498⟩⟩, ⟨⟨false,126842⟩,⟨false,128202⟩⟩,
        ⟨⟨true,13834⟩,⟨true,13337⟩⟩, ⟨⟨false,1283⟩,⟨false,1688⟩⟩, ⟨⟨true,397⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13397524712382⟩,⟨false,13410718772579⟩⟩,
        ⟨⟨true,1178204435698⟩,⟨true,1175926117465⟩⟩,
        ⟨⟨false,110999747029⟩,⟨false,111309644835⟩⟩,
        ⟨⟨true,10920217539⟩,⟨true,10880763338⟩⟩, ⟨⟨false,1092895540⟩,⟨false,1097764878⟩⟩,
        ⟨⟨true,112289943⟩,⟨true,111699238⟩⟩, ⟨⟨false,11567421⟩,⟨false,11638543⟩⟩,
        ⟨⟨true,1219043⟩,⟨true,1210273⟩⟩, ⟨⟨false,127576⟩,⟨false,128924⟩⟩,
        ⟨⟨true,13915⟩,⟨true,13412⟩⟩, ⟨⟨false,1290⟩,⟨false,1698⟩⟩, ⟨⟨true,398⟩,⟨true,4⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13504939879363⟩,⟨false,13518150609237⟩⟩, [
        ⟨⟨false,13449485831921⟩,⟨false,13462718425369⟩⟩,
        ⟨⟨true,1172192213543⟩,⟨true,1169910699546⟩⟩,
        ⟨⟨false,110458844760⟩,⟨false,110768060727⟩⟩,
        ⟨⟨true,10864261769⟩,⟨true,10824931422⟩⟩, ⟨⟨false,1087119473⟩,⟨false,1091971013⟩⟩,
        ⟨⟨true,111683146⟩,⟨true,111094779⟩⟩, ⟨⟨false,11503623⟩,⟨false,11574489⟩⟩,
        ⟨⟨true,1212245⟩,⟨true,1203467⟩⟩, ⟨⟨false,126826⟩,⟨false,128234⟩⟩,
        ⟨⟨true,13851⟩,⟨true,13306⟩⟩, ⟨⟨false,1267⟩,⟨false,1720⟩⟩, ⟨⟨true,414⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13504939879363⟩,⟨false,13518150609237⟩⟩,
        ⟨⟨true,1177629838792⟩,⟨true,1175345553028⟩⟩,
        ⟨⟨false,111004684495⟩,⟨false,111314654118⟩⟩,
        ⟨⟨true,10920169807⟩,⟨true,10880714587⟩⟩, ⟨⟨false,1092896018⟩,⟨false,1097765413⟩⟩,
        ⟨⟨true,112289958⟩,⟨true,111699205⟩⟩, ⟨⟨false,11567405⟩,⟨false,11638575⟩⟩,
        ⟨⟨true,1219060⟩,⟨true,1210242⟩⟩, ⟨⟨false,127560⟩,⟨false,128956⟩⟩,
        ⟨⟨true,13932⟩,⟨true,13381⟩⟩, ⟨⟨false,1274⟩,⟨false,1730⟩⟩, ⟨⟨true,415⟩,⟨false,27⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13568788776774⟩,⟨false,13582019517014⟩⟩, [
        ⟨⟨false,13513321395491⟩,⟨false,13526574067073⟩⟩,
        ⟨⟨true,1170918880655⟩,⟨true,1168633369004⟩⟩,
        ⟨⟨false,110485367012⟩,⟨false,110794731858⟩⟩,
        ⟨⟨true,10863687220⟩,⟨true,10824352068⟩⟩, ⟨⟨false,1087132339⟩,⟨false,1091984058⟩⟩,
        ⟨⟨true,111682872⟩,⟨true,111094453⟩⟩, ⟨⟨false,11503609⟩,⟨false,11574523⟩⟩,
        ⟨⟨true,1212261⟩,⟨true,1203435⟩⟩, ⟨⟨false,126810⟩,⟨false,128266⟩⟩,
        ⟨⟨true,13867⟩,⟨true,13274⟩⟩, ⟨⟨false,1251⟩,⟨false,1752⟩⟩, ⟨⟨true,430⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13568788776774⟩,⟨false,13582019517014⟩⟩,
        ⟨⟨true,1176356217006⟩,⟨true,1174067934362⟩⟩,
        ⟨⟨false,111031213226⟩,⟨false,111341331726⟩⟩,
        ⟨⟨true,10919595108⟩,⟨true,10880135081⟩⟩, ⟨⟨false,1092908887⟩,⟨false,1097778463⟩⟩,
        ⟨⟨true,112289683⟩,⟨true,111698879⟩⟩, ⟨⟨false,11567391⟩,⟨false,11638609⟩⟩,
        ⟨⟨true,1219076⟩,⟨true,1210210⟩⟩, ⟨⟨false,127544⟩,⟨false,128988⟩⟩,
        ⟨⟨true,13948⟩,⟨true,13349⟩⟩, ⟨⟨false,1258⟩,⟨false,1762⟩⟩, ⟨⟨true,431⟩,⟨false,59⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13606424605518⟩,⟨false,13619673262738⟩⟩, [
        ⟨⟨false,13550934260922⟩,⟨false,13564204919126⟩⟩,
        ⟨⟨true,1169616609909⟩,⟨true,1167328303396⟩⟩,
        ⟨⟨false,110531121341⟩,⟨false,110840661972⟩⟩,
        ⟨⟨true,10862056343⟩,⟨true,10822712307⟩⟩, ⟨⟨false,1087191258⟩,⟨false,1092043436⟩⟩,
        ⟨⟨true,111680736⟩,⟨true,111092251⟩⟩, ⟨⟨false,11503666⟩,⟨false,11574628⟩⟩,
        ⟨⟨true,1212277⟩,⟨true,1203403⟩⟩, ⟨⟨false,126794⟩,⟨false,128298⟩⟩,
        ⟨⟨true,13883⟩,⟨true,13242⟩⟩, ⟨⟨false,1235⟩,⟨false,1784⟩⟩, ⟨⟨true,446⟩,⟨false,92⟩⟩], [
        ⟨⟨false,13606424605518⟩,⟨false,13619673262738⟩⟩,
        ⟨⟨true,1175053127810⟩,⟨true,1172762051348⟩⟩,
        ⟨⟨false,111076997134⟩,⟨false,111387291432⟩⟩,
        ⟨⟨true,10917963150⟩,⟨true,10878494238⟩⟩, ⟨⟨false,1092967848⟩,⟨false,1097837880⟩⟩,
        ⟨⟨true,112287547⟩,⟨true,111696677⟩⟩, ⟨⟨false,11567448⟩,⟨false,11638714⟩⟩,
        ⟨⟨true,1219092⟩,⟨true,1210178⟩⟩, ⟨⟨false,127528⟩,⟨false,129020⟩⟩,
        ⟨⟨true,13964⟩,⟨true,13317⟩⟩, ⟨⟨false,1242⟩,⟨false,1794⟩⟩, ⟨⟨true,447⟩,⟨false,91⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13628423955652⟩,⟨false,13641686762220⟩⟩, [
        ⟨⟨false,13572906544407⟩,⟨false,13586191406668⟩⟩,
        ⟨⟨true,1168531696675⟩,⟨true,1166241393934⟩⟩,
        ⟨⟨false,110585080767⟩,⟨false,110894791367⟩⟩,
        ⟨⟨true,10859352938⟩,⟨true,10819996991⟩⟩, ⟨⟨false,1087327658⟩,⟨false,1092180643⟩⟩,
        ⟨⟨true,111673826⟩,⟨true,111085246⟩⟩, ⟨⟨false,11503996⟩,⟨false,11575010⟩⟩,
        ⟨⟨true,1212283⟩,⟨true,1203361⟩⟩, ⟨⟨false,126778⟩,⟨false,128330⟩⟩,
        ⟨⟨true,13899⟩,⟨true,13210⟩⟩, ⟨⟨false,1219⟩,⟨false,1816⟩⟩, ⟨⟨true,462⟩,⟨false,124⟩⟩], [
        ⟨⟨false,13628423955652⟩,⟨false,13641686762220⟩⟩,
        ⟨⟨true,1173966858578⟩,⟨true,1171673786790⟩⟩,
        ⟨⟨false,111131024986⟩,⟨false,111441489294⟩⟩,
        ⟨⟨true,10915256268⟩,⟨true,10875775440⟩⟩, ⟨⟨false,1093104425⟩,⟨false,1097975263⟩⟩,
        ⟨⟨true,112280629⟩,⟨true,111689665⟩⟩, ⟨⟨false,11567779⟩,⟨false,11639096⟩⟩,
        ⟨⟨true,1219098⟩,⟨true,1210136⟩⟩, ⟨⟨false,127512⟩,⟨false,129052⟩⟩,
        ⟨⟨true,13980⟩,⟨true,13285⟩⟩, ⟨⟨false,1226⟩,⟨false,1826⟩⟩, ⟨⟨true,463⟩,⟨false,123⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13641175961565⟩,⟨false,13654449157605⟩⟩, [
        ⟨⟨false,13585632123246⟩,⟨false,13598927411302⟩⟩,
        ⟨⟨true,1167714639132⟩,⟨true,1165422883662⟩⟩,
        ⟨⟨false,110637768223⟩,⟨false,110947628290⟩⟩,
        ⟨⟨true,10855940514⟩,⟨true,10816571284⟩⟩, ⟨⟨false,1087549623⟩,⟨false,1092403731⟩⟩,
        ⟨⟨true,111659348⟩,⟨true,111070633⟩⟩, ⟨⟨false,11504925⟩,⟨false,11575992⟩⟩,
        ⟨⟨true,1212244⟩,⟨true,1203273⟩⟩, ⟨⟨false,126762⟩,⟨false,128362⟩⟩,
        ⟨⟨true,13915⟩,⟨true,13178⟩⟩, ⟨⟨false,1203⟩,⟨false,1848⟩⟩, ⟨⟨true,478⟩,⟨false,156⟩⟩], [
        ⟨⟨false,13641175961565⟩,⟨false,13654449157605⟩⟩,
        ⟨⟨true,1173148089386⟩,⟨true,1170853565471⟩⟩,
        ⟨⟨false,111183823783⟩,⟨false,111494437641⟩⟩,
        ⟨⟨true,10911836568⟩,⟨true,10872342446⟩⟩, ⟨⟨false,1093326867⟩,⟨false,1098198830⟩⟩,
        ⟨⟨true,112266121⟩,⟨true,111675021⟩⟩, ⟨⟨false,11568709⟩,⟨false,11640080⟩⟩,
        ⟨⟨true,1219059⟩,⟨true,1210048⟩⟩, ⟨⟨false,127496⟩,⟨false,129084⟩⟩,
        ⟨⟨true,13996⟩,⟨true,13253⟩⟩, ⟨⟨false,1210⟩,⟨false,1858⟩⟩, ⟨⟨true,479⟩,⟨false,155⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13648506020104⟩,⟨false,13661786478389⟩⟩, [
        ⟨⟨false,13592939172164⟩,⟨false,13606241743047⟩⟩,
        ⟨⟨true,1167136571944⟩,⟨true,1164843762481⟩⟩,
        ⟨⟨false,110683631921⟩,⟨false,110993615879⟩⟩,
        ⟨⟨true,10852291143⟩,⟨true,10812908688⟩⟩, ⟨⟨false,1087840843⟩,⟨false,1092696293⟩⟩,
        ⟨⟨true,111636060⟩,⟨true,111047176⟩⟩, ⟨⟨false,11506773⟩,⟨false,11577899⟩⟩,
        ⟨⟨true,1212118⟩,⟨true,1203098⟩⟩, ⟨⟨false,126749⟩,⟨false,128397⟩⟩,
        ⟨⟨true,13931⟩,⟨true,13146⟩⟩, ⟨⟨false,1187⟩,⟨false,1880⟩⟩, ⟨⟨true,494⟩,⟨false,188⟩⟩], [
        ⟨⟨false,13648506020104⟩,⟨false,13661786478389⟩⟩,
        ⟨⟨true,1172568191261⟩,⟨true,1170272613402⟩⟩,
        ⟨⟨false,111229833593⟩,⟨false,111540571476⟩⟩,
        ⟨⟨true,10908175502⟩,⟨true,10868668134⟩⟩, ⟨⟨false,1093619023⟩,⟨false,1098492334⟩⟩,
        ⟨⟨true,112242759⟩,⟨true,111651488⟩⟩, ⟨⟨false,11570561⟩,⟨false,11641993⟩⟩,
        ⟨⟨true,1218933⟩,⟨true,1209871⟩⟩, ⟨⟨false,127483⟩,⟨false,129119⟩⟩,
        ⟨⟨true,14012⟩,⟨true,13221⟩⟩, ⟨⟨false,1194⟩,⟨false,1890⟩⟩, ⟨⟨true,495⟩,⟨false,187⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13652684291670⟩,⟨false,13665969643639⟩⟩, [
        ⟨⟨false,13597098921337⟩,⟨false,13610406395331⟩⟩,
        ⟨⟨true,1166745176534⟩,⟨true,1164451616519⟩⟩,
        ⟨⟨false,110720535107⟩,⟨false,111030617810⟩⟩,
        ⟨⟨true,10848804529⟩,⟨true,10809409869⟩⟩, ⟨⟨false,1088170935⟩,⟨false,1093027837⟩⟩,
        ⟨⟨true,111604764⟩,⟨true,111015674⟩⟩, ⟨⟨false,11509727⟩,⟨false,11580919⟩⟩,
        ⟨⟨true,1211858⟩,⟨true,1202788⟩⟩, ⟨⟨false,126753⟩,⟨false,128449⟩⟩,
        ⟨⟨true,13947⟩,⟨true,13114⟩⟩, ⟨⟨false,1171⟩,⟨false,1912⟩⟩, ⟨⟨true,510⟩,⟨false,220⟩⟩], [
        ⟨⟨false,13652684291670⟩,⟨false,13665969643639⟩⟩,
        ⟨⟨true,1172175045790⟩,⟨true,1169878716929⟩⟩,
        ⟨⟨false,111266902474⟩,⟨false,111577739274⟩⟩,
        ⟨⟨true,10904673170⟩,⟨true,10865153563⟩⟩, ⟨⟨false,1093950609⟩,⟨false,1098825376⟩⟩,
        ⟨⟨true,112211322⟩,⟨true,111619843⟩⟩, ⟨⟨false,11573528⟩,⟨false,11645025⟩⟩,
        ⟨⟨true,1218672⟩,⟨true,1209560⟩⟩, ⟨⟨false,127487⟩,⟨false,129171⟩⟩,
        ⟨⟨true,14028⟩,⟨true,13189⟩⟩, ⟨⟨false,1178⟩,⟨false,1922⟩⟩, ⟨⟨true,511⟩,⟨false,219⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13655046108239⟩,⟨false,13668334663203⟩⟩, [
        ⟨⟨false,13599446669437⟩,⟨false,13612757348892⟩⟩,
        ⟨⟨true,1166488929533⟩,⟨true,1164194846362⟩⟩,
        ⟨⟨false,110748546927⟩,⟨false,111058706139⟩⟩,
        ⟨⟨true,10845737665⟩,⟨true,10806332377⟩⟩, ⟨⟨false,1088507219⟩,⟨false,1093365568⟩⟩,
        ⟨⟨true,111567852⟩,⟨true,110978534⟩⟩, ⟨⟨false,11513766⟩,⟨false,11585026⟩⟩,
        ⟨⟨true,1211435⟩,⟨true,1202313⟩⟩, ⟨⟨false,126778⟩,⟨false,128522⟩⟩,
        ⟨⟨true,13963⟩,⟨true,13082⟩⟩, ⟨⟨false,1155⟩,⟨false,1944⟩⟩, ⟨⟨true,526⟩,⟨false,252⟩⟩], [
        ⟨⟨false,13655046108239⟩,⟨false,13668334663203⟩⟩,
        ⟨⟨true,1171917258463⟩,⟨true,1169620405645⟩⟩,
        ⟨⟨false,111295083205⟩,⟨false,111605996719⟩⟩,
        ⟨⟨true,10901587753⟩,⟨true,10862057482⟩⟩, ⟨⟨false,1094288934⟩,⟨false,1099165155⟩⟩,
        ⟨⟨true,112174183⟩,⟨true,111582478⟩⟩, ⟨⟨false,11577593⟩,⟨false,11649159⟩⟩,
        ⟨⟨true,1218245⟩,⟨true,1209083⟩⟩, ⟨⟨false,127512⟩,⟨false,129244⟩⟩,
        ⟨⟨true,14044⟩,⟨true,13157⟩⟩, ⟨⟨false,1162⟩,⟨false,1954⟩⟩, ⟨⟨true,527⟩,⟨false,251⟩⟩,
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
        (hz : (⟨⟨false,667560631150⟩,⟨false,677377699255⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,667560631150⟩,⟨false,677377699255⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z90B0
