import Discharge.CalEarly.P3Z76D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z76B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z76D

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

private def midA : Iv := ⟨⟨false,22646150757525⟩,⟨false,22648188964621⟩⟩
private def halfA : Iv := ⟨⟨false,4013891476733⟩,⟨false,4013954703531⟩⟩
private def midB : Iv := ⟨⟨false,30716048731337⟩,⟨false,30717099448284⟩⟩
private def halfB : Iv := ⟨⟨false,4054955780132⟩,⟨false,4056006497079⟩⟩
private def midDiff : Iv := ⟨⟨true,8069897973815⟩,⟨true,8068910483661⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139702722656⟩,⟨true,4139647389793⟩⟩,
    ⟨⟨false,132030390902⟩,⟨false,132031314867⟩⟩, ⟨⟨false,1178020766⟩,⟨false,1178111610⟩⟩,
    ⟨⟨true,13615453⟩,⟨true,13615326⟩⟩, ⟨⟨true,1046169⟩,⟨true,1046077⟩⟩,
    ⟨⟨false,10908⟩,⟨false,10912⟩⟩, ⟨⟨false,1359⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139648736323⟩,⟨false,4139701411992⟩⟩,
    ⟨⟨false,128759957302⟩,⟨false,128795962318⟩⟩, ⟨⟨false,1399264528⟩,⟨false,1399933895⟩⟩,
    ⟨⟨true,11392313⟩,⟨true,11379761⟩⟩, ⟨⟨true,1203260⟩,⟨true,1201997⟩⟩,
    ⟨⟨false,4327⟩,⟨false,4349⟩⟩, ⟨⟨false,1763⟩,⟨false,1771⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1830333287280⟩,⟨false,1830935333133⟩⟩, [
        ⟨⟨false,1818837105165⟩,⟨false,1819445099850⟩⟩,
        ⟨⟨true,204107517041⟩,⟨true,203940733334⟩⟩,
        ⟨⟨false,22898698437⟩,⟨false,22928729758⟩⟩, ⟨⟨true,2579271427⟩,⟨true,2574597429⟩⟩,
        ⟨⟨false,289863620⟩,⟨false,290538947⟩⟩, ⟨⟨true,32771431⟩,⟨true,32678119⟩⟩,
        ⟨⟨false,3688847⟩,⟨false,3701383⟩⟩, ⟨⟨true,418613⟩,⟨true,416942⟩⟩,
        ⟨⟨false,47172⟩,⟨false,47418⟩⟩, ⟨⟨true,5399⟩,⟨true,5322⟩⟩,
        ⟨⟨false,582⟩,⟨false,635⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1830333287280⟩,⟨false,1830935333133⟩⟩,
        ⟨⟨true,205400074610⟩,⟨true,205233307921⟩⟩,
        ⟨⟨false,23044225402⟩,⟨false,23074329667⟩⟩, ⟨⟨true,2595694553⟩,⟨true,2591003723⟩⟩,
        ⟨⟨false,291715656⟩,⟨false,292393870⟩⟩, ⟨⟨true,32981209⟩,⟨true,32887461⟩⟩,
        ⟨⟨false,3712540⟩,⟨false,3725139⟩⟩, ⟨⟨true,421309⟩,⟨true,419626⟩⟩,
        ⟨⟨false,47480⟩,⟨false,47725⟩⟩, ⟨⟨true,5432⟩,⟨true,5357⟩⟩,
        ⟨⟨false,584⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3162854223331⟩,⟨false,3163843933279⟩⟩, [
        ⟨⟨false,3145007368833⟩,⟨false,3146007313661⟩⟩,
        ⟨⟨true,333660298576⟩,⟨true,333383418830⟩⟩,
        ⟨⟨false,35556269119⟩,⟨false,35604258885⟩⟩, ⟨⟨true,3821717316⟩,⟨true,3814562821⟩⟩,
        ⟨⟨false,411550910⟩,⟨false,412542124⟩⟩, ⟨⟨true,44772950⟩,⟨true,44641268⟩⟩,
        ⟨⟨false,4866979⟩,⟨false,4884055⟩⟩, ⟨⟨true,535373⟩,⟨true,533146⟩⟩,
        ⟨⟨false,58636⟩,⟨false,58981⟩⟩, ⟨⟨true,6567⟩,⟨true,6433⟩⟩,
        ⟨⟨false,671⟩,⟨false,772⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3162854223331⟩,⟨false,3163843933279⟩⟩,
        ⟨⟨true,335574930206⟩,⟨true,335298124926⟩⟩,
        ⟨⟨false,35762851081⟩,⟨false,35810944532⟩⟩, ⟨⟨true,3844149529⟩,⟨true,3836971521⟩⟩,
        ⟨⟨false,413994078⟩,⟨false,414989202⟩⟩, ⟨⟨true,45041181⟩,⟨true,44908927⟩⟩,
        ⟨⟨false,4896433⟩,⟨false,4913590⟩⟩, ⟨⟨true,538640⟩,⟨true,536402⟩⟩,
        ⟨⟨false,59000⟩,⟨false,59345⟩⟩, ⟨⟨true,6604⟩,⟨true,6475⟩⟩,
        ⟨⟨false,673⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4124915933315⟩,⟨false,4126149016753⟩⟩, [
        ⟨⟨false,4103747136112⟩,⟨false,4104993358114⟩⟩,
        ⟨⟨true,413323241628⟩,⟨true,412974009556⟩⟩,
        ⟨⟨false,42180432703⟩,⟨false,42238883545⟩⟩, ⟨⟨true,4375675970⟩,⟨true,4367268152⟩⟩,
        ⟨⟨false,457781707⟩,⟨false,458910454⟩⟩, ⟨⟨true,48663667⟩,⟨true,48517608⟩⟩,
        ⟨⟨false,5192758⟩,⟨false,5211320⟩⟩, ⟨⟨true,562978⟩,⟨true,560578⟩⟩,
        ⟨⟨false,60928⟩,⟨false,61335⟩⟩, ⟨⟨true,6790⟩,⟨true,6605⟩⟩,
        ⟨⟨false,663⟩,⟨false,813⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4124915933315⟩,⟨false,4126149016753⟩⟩,
        ⟨⟨true,415514999673⟩,⟨true,415165892980⟩⟩,
        ⟨⟨false,42410199209⟩,⟨false,42468765897⟩⟩, ⟨⟨true,4400054601⟩,⟨true,4391620839⟩⟩,
        ⟨⟨false,460388263⟩,⟨false,461521246⟩⟩, ⟨⟨true,48945696⟩,⟨true,48799032⟩⟩,
        ⟨⟨false,5223375⟩,⟨false,5242018⟩⟩, ⟨⟨true,566344⟩,⟨true,563930⟩⟩,
        ⟨⟨false,61303⟩,⟨false,61708⟩⟩, ⟨⟨true,6828⟩,⟨true,6647⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4813753531849⟩,⟨false,4815134758924⟩⟩, [
        ⟨⟨false,4790968788483⟩,⟨false,4792364999698⟩⟩,
        ⟨⟨true,460346200004⟩,⟨true,459949498825⟩⟩,
        ⟨⟨false,45403687061⟩,⟨false,45468031500⟩⟩, ⟨⟨true,4598260414⟩,⟨true,4589259333⟩⟩,
        ⟨⟨false,473126362⟩,⟨false,474309498⟩⟩, ⟨⟨true,49732836⟩,⟨true,49582025⟩⟩,
        ⟨⟨false,5266831⟩,⟨false,5285826⟩⟩, ⟨⟨true,568206⟩,⟨true,565731⟩⟩,
        ⟨⟨false,61267⟩,⟨false,61724⟩⟩, ⟨⟨true,6839⟩,⟨true,6606⟩⟩,
        ⟨⟨false,647⟩,⟨false,845⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4813753531849⟩,⟨false,4815134758924⟩⟩,
        ⟨⟨true,462649219009⟩,⟨true,462252675862⟩⟩,
        ⟨⟨false,45641146544⟩,⟨false,45705611294⟩⟩, ⟨⟨true,4623173484⟩,⟨true,4614145672⟩⟩,
        ⟨⟨false,475770065⟩,⟨false,476957524⟩⟩, ⟨⟨true,50017469⟩,⟨true,49866040⟩⟩,
        ⟨⟨false,5297630⟩,⟨false,5316706⟩⟩, ⟨⟨true,571584⟩,⟨true,569094⟩⟩,
        ⟨⟨false,61644⟩,⟨false,62099⟩⟩, ⟨⟨true,6877⟩,⟨true,6648⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5302873938272⟩,⟨false,5304341838810⟩⟩, [
        ⟨⟨false,5279380676086⟩,⟨false,5280864646082⟩⟩,
        ⟨⟨true,486569038557⟩,⟨true,486141174801⟩⟩,
        ⟨⟨false,46817006893⟩,⟨false,46884516136⟩⟩, ⟨⟨true,4675241661⟩,⟨true,4665985183⟩⟩,
        ⟨⟨false,477315979⟩,⟨false,478517819⟩⟩, ⟨⟨true,49964205⟩,⟨true,49812066⟩⟩,
        ⟨⟨false,5279512⟩,⟨false,5298632⟩⟩, ⟨⟨true,568939⟩,⟨true,566413⟩⟩,
        ⟨⟨false,61282⟩,⟨false,61787⟩⟩, ⟨⟨true,6871⟩,⟨true,6590⟩⟩,
        ⟨⟨false,631⟩,⟨false,877⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5302873938272⟩,⟨false,5304341838810⟩⟩,
        ⟨⟨true,488910504865⟩,⟨true,488482815709⟩⟩,
        ⟨⟨false,47056566705⟩,⟨false,47124197747⟩⟩, ⟨⟨true,4700270284⟩,⟨true,4690986851⟩⟩,
        ⟨⟨false,479966046⟩,⟨false,481172232⟩⟩, ⟨⟨true,50249193⟩,⟨true,50096435⟩⟩,
        ⟨⟨false,5310334⟩,⟨false,5329529⟩⟩, ⟨⟨true,572317⟩,⟨true,569776⟩⟩,
        ⟨⟨false,61659⟩,⟨false,62162⟩⟩, ⟨⟨true,6909⟩,⟨true,6632⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5647302964776⟩,⟨false,5648818875000⟩⟩, [
        ⟨⟨false,5623546370913⟩,⟨false,5625078922708⟩⟩,
        ⟨⟨true,499952794812⟩,⟨true,499504398854⟩⟩,
        ⟨⟨false,47342100810⟩,⟨false,47411184325⟩⟩, ⟨⟨true,4696204698⟩,⟨true,4686853740⟩⟩,
        ⟨⟨false,478154227⟩,⟨false,479361227⟩⟩, ⟨⟨true,49998492⟩,⟨true,49846059⟩⟩,
        ⟨⟨false,5280882⟩,⟨false,5300061⟩⟩, ⟨⟨true,569022⟩,⟨true,566446⟩⟩,
        ⟨⟨false,61266⟩,⟨false,61819⟩⟩, ⟨⟨true,6903⟩,⟨true,6574⟩⟩,
        ⟨⟨false,615⟩,⟨false,909⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5647302964776⟩,⟨false,5648818875000⟩⟩,
        ⟨⟨true,502304720089⟩,⟨true,501856505091⟩⟩,
        ⟨⟨false,47582080996⟩,⟨false,47651286734⟩⟩, ⟨⟨true,4721250421⟩,⟨true,4711872464⟩⟩,
        ⟨⟨false,480804992⟩,⟨false,482016341⟩⟩, ⟨⟨true,50283509⟩,⟨true,50130455⟩⟩,
        ⟨⟨false,5311705⟩,⟨false,5330958⟩⟩, ⟨⟨true,572400⟩,⟨true,569809⟩⟩,
        ⟨⟨false,61643⟩,⟨false,62194⟩⟩, ⟨⟨true,6941⟩,⟨true,6616⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5887832675507⟩,⟨false,5889373029005⟩⟩, [
        ⟨⟨false,5864004554014⟩,⟨false,5865561796932⟩⟩,
        ⟨⟨true,505728063618⟩,⟨true,505266047662⟩⟩,
        ⟨⟨false,47484546651⟩,⟨false,47554305962⟩⟩, ⟨⟨true,4699852054⟩,⟨true,4690474836⟩⟩,
        ⟨⟨false,478248507⟩,⟨false,479456472⟩⟩, ⟨⟨true,50001051⟩,⟨true,49848545⟩⟩,
        ⟨⟨false,5280925⟩,⟨false,5300153⟩⟩, ⟨⟨true,569054⟩,⟨true,566430⟩⟩,
        ⟨⟨false,61250⟩,⟨false,61851⟩⟩, ⟨⟨true,6935⟩,⟨true,6558⟩⟩,
        ⟨⟨false,599⟩,⟨false,941⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5887832675507⟩,⟨false,5889373029005⟩⟩,
        ⟨⟨true,508081805585⟩,⟨true,507619972055⟩⟩,
        ⟨⟨false,47724574184⟩,⟨false,47794455799⟩⟩, ⟨⟨true,4724899041⟩,⟨true,4715494817⟩⟩,
        ⟨⟨false,480899304⟩,⟨false,482111621⟩⟩, ⟨⟨true,50286071⟩,⟨true,50132942⟩⟩,
        ⟨⟨false,5311748⟩,⟨false,5331050⟩⟩, ⟨⟨true,572432⟩,⟨true,569793⟩⟩,
        ⟨⟨false,61627⟩,⟨false,62226⟩⟩, ⟨⟨true,6973⟩,⟨true,6600⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6054412628785⟩,⟨false,6055963627271⟩⟩, [
        ⟨⟨false,6030576110388⟩,⟨false,6032144056953⟩⟩,
        ⟨⟨true,507240732519⟩,⟨true,506769594869⟩⟩,
        ⟨⟨false,47501186277⟩,⟨false,47571135338⟩⟩, ⟨⟨true,4700059353⟩,⟨true,4690678649⟩⟩,
        ⟨⟨false,478251135⟩,⟨false,479459198⟩⟩, ⟨⟨true,50001115⟩,⟨true,49848560⟩⟩,
        ⟨⟨false,5280909⟩,⟨false,5300185⟩⟩, ⟨⟨true,569086⟩,⟨true,566414⟩⟩,
        ⟨⟨false,61234⟩,⟨false,61883⟩⟩, ⟨⟨true,6967⟩,⟨true,6542⟩⟩,
        ⟨⟨false,583⟩,⟨false,973⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6054412628785⟩,⟨false,6055963627271⟩⟩,
        ⟨⟨true,509594577260⟩,⟨true,509123622047⟩⟩,
        ⟨⟨false,47741215141⟩,⟨false,47811286519⟩⟩, ⟨⟨true,4725106357⟩,⟨true,4715698647⟩⟩,
        ⟨⟨false,480901932⟩,⟨false,482114347⟩⟩, ⟨⟨true,50286135⟩,⟨true,50132957⟩⟩,
        ⟨⟨false,5311732⟩,⟨false,5331082⟩⟩, ⟨⟨true,572464⟩,⟨true,569777⟩⟩,
        ⟨⟨false,61611⟩,⟨false,62258⟩⟩, ⟨⟨true,7005⟩,⟨true,6584⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6168819909735⟩,⟨false,6170378177030⟩⟩, [
        ⟨⟨false,6144980285305⟩,⟨false,6146555529919⟩⟩,
        ⟨⟨true,506563265576⟩,⟨true,506085935281⟩⟩,
        ⟨⟨false,47507327545⟩,⟨false,47577359406⟩⟩, ⟨⟨true,4699996575⟩,⟨true,4690614618⟩⟩,
        ⟨⟨false,478251804⟩,⟨false,479459929⟩⟩, ⟨⟨true,50001128⟩,⟨true,49848525⟩⟩,
        ⟨⟨false,5280893⟩,⟨false,5300217⟩⟩, ⟨⟨true,569103⟩,⟨true,566383⟩⟩,
        ⟨⟨false,61218⟩,⟨false,61915⟩⟩, ⟨⟨true,6984⟩,⟨true,6511⟩⟩,
        ⟨⟨false,567⟩,⟨false,1005⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6168819909735⟩,⟨false,6170378177030⟩⟩,
        ⟨⟨true,508917078476⟩,⟨true,508439930899⟩⟩,
        ⟨⟨false,47747356755⟩,⟨false,47817510939⟩⟩, ⟨⟨true,4725043574⟩,⟨true,4715634614⟩⟩,
        ⟨⟨false,480902601⟩,⟨false,482115078⟩⟩, ⟨⟨true,50286148⟩,⟨true,50132922⟩⟩,
        ⟨⟨false,5311716⟩,⟨false,5331114⟩⟩, ⟨⟨true,572481⟩,⟨true,569746⟩⟩,
        ⟨⟨false,61595⟩,⟨false,62290⟩⟩, ⟨⟨true,7022⟩,⟨true,6553⟩⟩,
        ⟨⟨false,569⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6246741965046⟩,⟨false,6248308464372⟩⟩, [
        ⟨⟨false,6222884357088⟩,⟨false,6224467915399⟩⟩,
        ⟨⟨true,504927963390⟩,⟨true,504446365798⟩⟩,
        ⟨⟨false,47543122926⟩,⟨false,47613325211⟩⟩, ⟨⟨true,4699182942⟩,⟨true,4689795045⟩⟩,
        ⟨⟨false,478270905⟩,⟨false,479479246⟩⟩, ⟨⟨true,50000688⟩,⟨true,49848034⟩⟩,
        ⟨⟨false,5280883⟩,⟨false,5300255⟩⟩, ⟨⟨true,569119⟩,⟨true,566351⟩⟩,
        ⟨⟨false,61202⟩,⟨false,61947⟩⟩, ⟨⟨true,7000⟩,⟨true,6479⟩⟩,
        ⟨⟨false,551⟩,⟨false,1037⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6246741965046⟩,⟨false,6248308464372⟩⟩,
        ⟨⟨true,507281367395⟩,⟨true,506799953599⟩⟩,
        ⟨⟨false,47783161742⟩,⟨false,47853486352⟩⟩, ⟨⟨true,4724229705⟩,⟨true,4714814807⟩⟩,
        ⟨⟨false,480921709⟩,⟨false,482134402⟩⟩, ⟨⟨true,50285708⟩,⟨true,50132430⟩⟩,
        ⟨⟨false,5311706⟩,⟨false,5331152⟩⟩, ⟨⟨true,572497⟩,⟨true,569714⟩⟩,
        ⟨⟨false,61579⟩,⟨false,62322⟩⟩, ⟨⟨true,7038⟩,⟨true,6521⟩⟩,
        ⟨⟨false,553⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6299374234513⟩,⟨false,6300948526844⟩⟩, [
        ⟨⟨false,6275481692644⟩,⟨false,6277073138859⟩⟩,
        ⟨⟨true,503027777738⟩,⟨true,502543203388⟩⟩,
        ⟨⟨false,47612769334⟩,⟨false,47683175750⟩⟩, ⟨⟨true,4696594153⟩,⟨true,4687195123⟩⟩,
        ⟨⟨false,478368409⟩,⟨false,479577355⟩⟩, ⟨⟨true,49996991⟩,⟨true,49844263⟩⟩,
        ⟨⟨false,5281003⟩,⟨false,5300424⟩⟩, ⟨⟨true,569135⟩,⟨true,566319⟩⟩,
        ⟨⟨false,61186⟩,⟨false,61979⟩⟩, ⟨⟨true,7016⟩,⟨true,6447⟩⟩,
        ⟨⟨false,535⟩,⟨false,1069⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6299374234513⟩,⟨false,6300948526844⟩⟩,
        ⟨⟨true,505379883236⟩,⟨true,504895494414⟩⟩,
        ⟨⟨false,47852857077⟩,⟨false,47923385809⟩⟩, ⟨⟨true,4721639051⟩,⟨true,4712213016⟩⟩,
        ⟨⟨false,481019285⟩,⟨false,482232584⟩⟩, ⟨⟨true,50282007⟩,⟨true,50128657⟩⟩,
        ⟨⟨false,5311827⟩,⟨false,5331321⟩⟩, ⟨⟨true,572513⟩,⟨true,569682⟩⟩,
        ⟨⟨false,61563⟩,⟨false,62354⟩⟩, ⟨⟨true,7054⟩,⟨true,6489⟩⟩,
        ⟨⟨false,537⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6334629886973⟩,⟨false,6336210905971⟩⟩, [
        ⟨⟨false,6310690502441⟩,⟨false,6312288762917⟩⟩,
        ⟨⟨true,501220564335⟩,⟨true,500733891396⟩⟩,
        ⟨⟨false,47706202136⟩,⟨false,47776810550⟩⟩, ⟨⟨true,4691728838⟩,⟨true,4682314697⟩⟩,
        ⟨⟨false,478623526⟩,⟨false,479833549⟩⟩, ⟨⟨true,49983543⟩,⟨true,49830699⟩⟩,
        ⟨⟨false,5281697⟩,⟨false,5301169⟩⟩, ⟨⟨true,569120⟩,⟨true,566256⟩⟩,
        ⟨⟨false,61170⟩,⟨false,62011⟩⟩, ⟨⟨true,7032⟩,⟨true,6415⟩⟩,
        ⟨⟨false,519⟩,⟨false,1101⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6334629886973⟩,⟨false,6336210905971⟩⟩,
        ⟨⟨true,503570230705⟩,⟨true,503083745308⟩⟩,
        ⟨⟨false,47946417796⟩,⟨false,48017148528⟩⟩, ⟨⟨true,4716766983⟩,⟨true,4707325832⟩⟩,
        ⟨⟨false,481274766⟩,⟨false,482489137⟩⟩, ⟨⟨true,50268540⟩,⟨true,50115075⟩⟩,
        ⟨⟨false,5312522⟩,⟨false,5332066⟩⟩, ⟨⟨true,572498⟩,⟨true,569619⟩⟩,
        ⟨⟨false,61547⟩,⟨false,62386⟩⟩, ⟨⟨true,7070⟩,⟨true,6457⟩⟩,
        ⟨⟨false,521⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6358050074963⟩,⟨false,6359636570529⟩⟩, [
        ⟨⟨false,6334058509697⟩,⟨false,6335662318433⟩⟩,
        ⟨⟨true,499664377666⟩,⟨true,499176213363⟩⟩,
        ⟨⟨false,47810282848⟩,⟨false,47881073028⟩⟩, ⟨⟨true,4684737459⟩,⟨true,4675305834⟩⟩,
        ⟨⟨false,479095161⟩,⟨false,480306743⟩⟩, ⟨⟨true,49951612⟩,⟨true,49798596⟩⟩,
        ⟨⟨false,5283846⟩,⟨false,5303378⟩⟩, ⟨⟨true,568997⟩,⟨true,566084⟩⟩,
        ⟨⟨false,61156⟩,⟨false,62045⟩⟩, ⟨⟨true,7048⟩,⟨true,6383⟩⟩,
        ⟨⟨false,503⟩,⟨false,1133⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6358050074963⟩,⟨false,6359636570529⟩⟩,
        ⟨⟨true,502010539014⟩,⟨true,501522564173⟩⟩,
        ⟨⟨false,48050734967⟩,⟨false,48121647504⟩⟩, ⟨⟨true,4709759585⟩,⟨true,4700300936⟩⟩,
        ⟨⟨false,481747491⟩,⟨false,482963422⟩⟩, ⟨⟨true,50236536⟩,⟨true,50082896⟩⟩,
        ⟨⟨false,5314676⟩,⟨false,5334279⟩⟩, ⟨⟨true,572374⟩,⟨true,569444⟩⟩,
        ⟨⟨false,61533⟩,⟨false,62420⟩⟩, ⟨⟨true,7086⟩,⟨true,6425⟩⟩,
        ⟨⟨false,505⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6373479045765⟩,⟨false,6375069818142⟩⟩, [
        ⟨⟨false,6349435575913⟩,⟨false,6351043715466⟩⟩,
        ⟨⟨true,498404613519⟩,⟨true,497915373695⟩⟩,
        ⟨⟨false,47913784028⟩,⟨false,47984728956⟩⟩, ⟨⟨true,4676209229⟩,⟨true,4666759505⟩⟩,
        ⟨⟨false,479799886⟩,⟨false,481013413⟩⟩, ⟨⟨true,49893234⟩,⟨true,49739976⟩⟩,
        ⟨⟨false,5288676⟩,⟨false,5308274⟩⟩, ⟨⟨true,568617⟩,⟨true,565654⟩⟩,
        ⟨⟨false,61166⟩,⟨false,62103⟩⟩, ⟨⟨true,7064⟩,⟨true,6351⟩⟩,
        ⟨⟨false,487⟩,⟨false,1165⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6373479045765⟩,⟨false,6375069818142⟩⟩,
        ⟨⟨true,500746498013⟩,⟨true,500257449440⟩⟩,
        ⟨⟨false,48154589564⟩,⟨false,48225656930⟩⟩, ⟨⟨true,4701202065⟩,⟨true,4691725294⟩⟩,
        ⟨⟨false,482454650⟩,⟨false,483672529⟩⟩, ⟨⟨true,50177953⟩,⟨true,50024074⟩⟩,
        ⟨⟨false,5319522⟩,⟨false,5339193⟩⟩, ⟨⟨true,571993⟩,⟨true,569010⟩⟩,
        ⟨⟨false,61543⟩,⟨false,62478⟩⟩, ⟨⟨true,7102⟩,⟨true,6393⟩⟩,
        ⟨⟨false,489⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6383559230626⟩,⟨false,6385153237319⟩⟩, [
        ⟨⟨false,6359467991485⟩,⟨false,6361079403389⟩⟩,
        ⟨⟨true,497428282071⟩,⟨true,496938253440⟩⟩,
        ⟨⟨false,48008992694⟩,⟨false,48080064625⟩⟩, ⟨⟨true,4666905636⟩,⟨true,4657438495⟩⟩,
        ⟨⟨false,480710893⟩,⟨false,481926616⟩⟩, ⟨⟨true,49803865⟩,⟨true,49650303⟩⟩,
        ⟨⟨false,5297440⟩,⟨false,5317117⟩⟩, ⟨⟨true,567775⟩,⟨true,564759⟩⟩,
        ⟨⟨false,61227⟩,⟨false,62212⟩⟩, ⟨⟨true,7080⟩,⟨true,6319⟩⟩,
        ⟨⟨false,471⟩,⟨false,1197⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6383559230626⟩,⟨false,6385153237319⟩⟩,
        ⟨⟨true,499765498546⟩,⟨true,499275662488⟩⟩,
        ⟨⟨false,48250255320⟩,⟨false,48321449815⟩⟩, ⟨⟨true,4691853620⟩,⟨true,4682359395⟩⟩,
        ⟨⟨false,483370065⟩,⟨false,484590143⟩⟩, ⟨⟨true,50088149⟩,⟨true,49933966⟩⟩,
        ⟨⟨false,5328329⟩,⟨false,5348078⟩⟩, ⟨⟨true,571145⟩,⟨true,568113⟩⟩,
        ⟨⟨false,61604⟩,⟨false,62588⟩⟩, ⟨⟨true,7118⟩,⟨true,6361⟩⟩,
        ⟨⟨false,473⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6390090310493⟩,⟨false,6391686699958⟩⟩, [
        ⟨⟨false,6365957570687⟩,⟨false,6367571390475⟩⟩,
        ⟨⟨true,496696433266⟩,⟨true,496205828544⟩⟩,
        ⟨⟨false,48091652518⟩,⟨false,48162825851⟩⟩, ⟨⟨true,4657555133⟩,⟨true,4648072111⟩⟩,
        ⟨⟨false,481770256⟩,⟨false,482988299⟩⟩, ⟨⟨true,49683676⟩,⟨true,49529758⟩⟩,
        ⟨⟨false,5311078⟩,⟨false,5330846⟩⟩, ⟨⟨true,566242⟩,⟨true,563176⟩⟩,
        ⟨⟨false,61381⟩,⟨false,62414⟩⟩, ⟨⟨true,7084⟩,⟨true,6275⟩⟩,
        ⟨⟨false,455⟩,⟨false,1229⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6390090310493⟩,⟨false,6391686699958⟩⟩,
        ⟨⟨true,499028955053⟩,⟨true,498538543685⟩⟩,
        ⟨⟨false,48333447032⟩,⟨false,48404743105⟩⟩, ⟨⟨true,4682442764⟩,⟨true,4672932608⟩⟩,
        ⟨⟨false,484436287⟩,⟨false,485658696⟩⟩, ⟨⟨true,49967179⟩,⟨true,49812637⟩⟩,
        ⟨⟨false,5342057⟩,⟨false,5361894⟩⟩, ⟨⟨true,569605⟩,⟨true,566518⟩⟩,
        ⟨⟨false,61758⟩,⟨false,62791⟩⟩, ⟨⟨true,7122⟩,⟨true,6317⟩⟩,
        ⟨⟨false,457⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5195820415450⟩,⟨false,5202077892508⟩⟩, [
        ⟨⟨false,5164797815265⟩,⟨false,5171060098202⟩⟩,
        ⟨⟨true,565558253265⟩,⟨true,564441559424⟩⟩,
        ⟨⟨false,61768912447⟩,⟨false,61939081241⟩⟩, ⟨⟨true,6792600200⟩,⟨true,6768624471⟩⟩,
        ⟨⟨false,742683376⟩,⟨false,745906865⟩⟩, ⟨⟨true,82016842⟩,⟨true,81596639⟩⟩,
        ⟨⟨false,8976301⟩,⟨false,9029916⟩⟩, ⟨⟨true,995462⟩,⟨true,988698⟩⟩,
        ⟨⟨false,109022⟩,⟨false,109891⟩⟩, ⟨⟨true,12164⟩,⟨true,12017⟩⟩,
        ⟨⟨false,1306⟩,⟨false,1371⟩⟩, ⟨⟨true,173⟩,⟨true,119⟩⟩], [
        ⟨⟨false,5195820415450⟩,⟨false,5202077892508⟩⟩,
        ⟨⟨true,568959873277⟩,⟨true,567841035569⟩⟩,
        ⟨⟨false,62141920873⟩,⟨false,62312621873⟩⟩, ⟨⟨true,6833673500⟩,⟨true,6809606237⟩⟩,
        ⟨⟨false,747191751⟩,⟨false,750428993⟩⟩, ⟨⟨true,82515359⟩,⟨true,82093224⟩⟩,
        ⟨⟨false,9031063⟩,⟨false,9084944⟩⟩, ⟨⟨true,1001544⟩,⟨true,994746⟩⟩,
        ⟨⟨false,109689⟩,⟨false,110563⟩⟩, ⟨⟨true,12237⟩,⟨true,12094⟩⟩,
        ⟨⟨false,1314⟩,⟨false,1377⟩⟩, ⟨⟨true,175⟩,⟨true,122⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8491319956916⟩,⟨false,8501056548844⟩⟩, [
        ⟨⟨false,8445339257242⟩,⟨false,8455086776845⟩⟩,
        ⟨⟨true,878540559761⟩,⟨true,876831401249⟩⟩,
        ⟨⟨false,91569701478⟩,⟨false,91821658441⟩⟩, ⟨⟨true,9650795718⟩,⟨true,9616549250⟩⟩,
        ⟨⟨false,1015322435⟩,⟨false,1019768026⟩⟩, ⟨⟨true,108302656⟩,⟨true,107741947⟩⟩,
        ⟨⟨false,11487781⟩,⟨false,11557197⟩⟩, ⟨⟨true,1238871⟩,⟨true,1230331⟩⟩,
        ⟨⟨false,132294⟩,⟨false,133388⟩⟩, ⟨⟨true,14457⟩,⟨true,14242⟩⟩,
        ⟨⟨false,1496⟩,⟨false,1615⟩⟩, ⟨⟨true,219⟩,⟨true,114⟩⟩], [
        ⟨⟨false,8491319956916⟩,⟨false,8501056548844⟩⟩,
        ⟨⟨true,883372312274⟩,⟨true,881660365030⟩⟩,
        ⟨⟨false,92079559415⟩,⟨false,92332229935⟩⟩, ⟨⟨true,9705021641⟩,⟨true,9670654608⟩⟩,
        ⟨⟨false,1021091462⟩,⟨false,1025554728⟩⟩, ⟨⟨true,108922958⟩,⟨true,108359833⟩⟩,
        ⟨⟨false,11554235⟩,⟨false,11623973⟩⟩, ⟨⟨true,1246088⟩,⟨true,1237510⟩⟩,
        ⟨⟨false,133069⟩,⟨false,134167⟩⟩, ⟨⟨true,14541⟩,⟨true,14329⟩⟩,
        ⟨⟨false,1505⟩,⟨false,1622⟩⟩, ⟨⟨true,221⟩,⟨true,117⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10563837431424⟩,⟨false,10575454158477⟩⟩, [
        ⟨⟨false,10511026243592⟩,⟨false,10522658702738⟩⟩,
        ⟨⟨true,1046339037944⟩,⟨true,1044321522227⟩⟩,
        ⟨⟨false,105184170503⟩,⟨false,105474086116⟩⟩,
        ⟨⟨true,10764344208⟩,⟨true,10725933183⟩⟩, ⟨⟨false,1105940060⟩,⟨false,1110815093⟩⟩,
        ⟨⟨true,115764716⟩,⟨true,115161366⟩⟩, ⟨⟨false,12096644⟩,⟨false,12170215⟩⟩,
        ⟨⟨true,1289360⟩,⟨true,1280396⟩⟩, ⟨⟨false,136400⟩,⟨false,137576⟩⟩,
        ⟨⟨true,14826⟩,⟨true,14560⟩⟩, ⟨⟨false,1499⟩,⟨false,1668⟩⟩, ⟨⟨true,251⟩,⟨true,98⟩⟩], [
        ⟨⟨false,10563837431424⟩,⟨false,10575454158477⟩⟩,
        ⟨⟨true,1051727526707⟩,⟨true,1049707076593⟩⟩,
        ⟨⟨false,105739492664⟩,⟨false,106030178435⟩⟩,
        ⟨⟨true,10822300966⟩,⟨true,10783761006⟩⟩, ⟨⟨false,1112014576⟩,⟨false,1116908282⟩⟩,
        ⟨⟨true,116410253⟩,⟨true,115804378⟩⟩, ⟨⟨false,12165170⟩,⟨false,12239073⟩⟩,
        ⟨⟨true,1296747⟩,⟨true,1287744⟩⟩, ⟨⟨false,137187⟩,⟨false,138370⟩⟩,
        ⟨⟨true,14910⟩,⟨true,14648⟩⟩, ⟨⟨false,1508⟩,⟨false,1675⟩⟩, ⟨⟨true,253⟩,⟨true,101⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11856201775465⟩,⟨false,11868799021244⟩⟩, [
        ⟨⟨false,11800488887595⟩,⟨false,11813104964163⟩⟩,
        ⟨⟨true,1132706847817⟩,⟨true,1130531430090⟩⟩,
        ⟨⟨false,110969403984⟩,⟨false,111276251048⟩⟩,
        ⟨⟨true,11155563241⟩,⟨true,11115574793⟩⟩, ⟨⟨false,1132276070⟩,⟨false,1137287999⟩⟩,
        ⟨⟨true,117562316⟩,⟨true,116947548⟩⟩, ⟨⟨false,12218177⟩,⟨false,12292701⟩⟩,
        ⟨⟨true,1297751⟩,⟨true,1288673⟩⟩, ⟨⟨false,136944⟩,⟨false,138175⟩⟩,
        ⟨⟨true,14889⟩,⟨true,14574⟩⟩, ⟨⟨false,1483⟩,⟨false,1700⟩⟩, ⟨⟨true,283⟩,⟨true,82⟩⟩], [
        ⟨⟨false,11856201775465⟩,⟨false,11868799021244⟩⟩,
        ⟨⟨true,1138290780945⟩,⟨true,1136112418076⟩⟩,
        ⟨⟨false,111537935652⟩,⟨false,111845568772⟩⟩,
        ⟨⟨true,11214418046⟩,⟨true,11174298539⟩⟩, ⟨⟨false,1138411548⟩,⟨false,1143442375⟩⟩,
        ⟨⟨true,118212033⟩,⟨true,117594724⟩⟩, ⟨⟨false,12286990⟩,⟨false,12361845⟩⟩,
        ⟨⟨true,1305157⟩,⟨true,1296043⟩⟩, ⟨⟨false,137731⟩,⟨false,138971⟩⟩,
        ⟨⟨true,14974⟩,⟨true,14662⟩⟩, ⟨⟨false,1492⟩,⟨false,1707⟩⟩, ⟨⟨true,285⟩,⟨true,85⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12655265754952⟩,⟨false,12668350667701⟩⟩, [
        ⟨⟨false,12598440892860⟩,⟨false,12611546355778⟩⟩,
        ⟨⟨true,1174719735071⟩,⟨true,1172464645505⟩⟩,
        ⟨⟨false,113186475394⟩,⟨false,113500476349⟩⟩,
        ⟨⟨true,11274017066⟩,⟨true,11233486906⟩⟩, ⟨⟨false,1138582688⟩,⟨false,1143632501⟩⟩,
        ⟨⟨true,117904008⟩,⟨true,117286681⟩⟩, ⟨⟨false,12236492⟩,⟨false,12311215⟩⟩,
        ⟨⟨true,1298780⟩,⟨true,1289645⟩⟩, ⟨⟨false,136973⟩,⟨false,138254⟩⟩,
        ⟨⟨true,14921⟩,⟨true,14558⟩⟩, ⟨⟨false,1467⟩,⟨false,1732⟩⟩, ⟨⟨true,315⟩,⟨true,66⟩⟩], [
        ⟨⟨false,12655265754952⟩,⟨false,12668350667701⟩⟩,
        ⟨⟨true,1180362797040⟩,⟨true,1178104772514⟩⟩,
        ⟨⟨false,113758170172⟩,⟨false,114072961110⟩⟩,
        ⟨⟨true,11333042434⟩,⟨true,11292380750⟩⟩, ⟨⟨false,1144727360⟩,⟨false,1149796115⟩⟩,
        ⟨⟨true,118554227⟩,⟨true,117934356⟩⟩, ⟨⟨false,12305331⟩,⟨false,12380386⟩⟩,
        ⟨⟨true,1306190⟩,⟨true,1297018⟩⟩, ⟨⟨false,137760⟩,⟨false,139050⟩⟩,
        ⟨⟨true,15006⟩,⟨true,14646⟩⟩, ⟨⟨false,1476⟩,⟨false,1739⟩⟩, ⟨⟨true,317⟩,⟨true,69⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13145143780868⟩,⟨false,13158454999356⟩⟩, [
        ⟨⟨false,13087957022999⟩,⟨false,13101289608417⟩⟩,
        ⟨⟨true,1193441387502⟩,⟨true,1191146429369⟩⟩,
        ⟨⟨false,113907775622⟩,⟨false,114224569076⟩⟩,
        ⟨⟨true,11302334424⟩,⟨true,11261644395⟩⟩, ⟨⟨false,1139693244⟩,⟨false,1144751470⟩⟩,
        ⟨⟨true,117948666⟩,⟨true,117330887⟩⟩, ⟨⟨false,12238247⟩,⟨false,12313035⟩⟩,
        ⟨⟨true,1298877⟩,⟨true,1289692⟩⟩, ⟨⟨false,136957⟩,⟨false,138286⟩⟩,
        ⟨⟨true,14953⟩,⟨true,14542⟩⟩, ⟨⟨false,1451⟩,⟨false,1764⟩⟩, ⟨⟨true,347⟩,⟨true,50⟩⟩], [
        ⟨⟨false,13145143780868⟩,⟨false,13158454999356⟩⟩,
        ⟨⟨true,1199098570697⟩,⟨true,1196800683604⟩⟩,
        ⟨⟨false,114480027597⟩,⟨false,114797611843⟩⟩,
        ⟨⟨true,11361382052⟩,⟨true,11320560428⟩⟩, ⟨⟨false,1145838807⟩,⟨false,1150915982⟩⟩,
        ⟨⟨true,118598920⟩,⟨true,117978599⟩⟩, ⟨⟨false,12307087⟩,⟨false,12382208⟩⟩,
        ⟨⟨true,1306287⟩,⟨true,1297066⟩⟩, ⟨⟨false,137744⟩,⟨false,139082⟩⟩,
        ⟨⟨true,15038⟩,⟨true,14630⟩⟩, ⟨⟨false,1460⟩,⟨false,1771⟩⟩, ⟨⟨true,349⟩,⟨true,53⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13442929716447⟩,⟨false,13456334349901⟩⟩, [
        ⟨⟨false,13385656415701⟩,⟨false,13399082724667⟩⟩,
        ⟨⟨true,1200515625710⟩,⟨true,1198200637397⟩⟩,
        ⟨⟨false,114080052470⟩,⟨false,114397790987⟩⟩,
        ⟨⟨true,11306691278⟩,⟨true,11265965544⟩⟩, ⟨⟨false,1139804139⟩,⟨false,1144863636⟩⟩,
        ⟨⟨true,117951629⟩,⟨true,117333771⟩⟩, ⟨⟨false,12238301⟩,⟨false,12313137⟩⟩,
        ⟨⟨true,1298909⟩,⟨true,1289676⟩⟩, ⟨⟨false,136941⟩,⟨false,138318⟩⟩,
        ⟨⟨true,14985⟩,⟨true,14526⟩⟩, ⟨⟨false,1435⟩,⟨false,1796⟩⟩, ⟨⟨true,379⟩,⟨true,34⟩⟩], [
        ⟨⟨false,13442929716447⟩,⟨false,13456334349901⟩⟩,
        ⟨⟨true,1206174978036⟩,⟨true,1203857062203⟩⟩,
        ⟨⟨false,114652360152⟩,⟨false,114970889597⟩⟩,
        ⟨⟨true,11365740371⟩,⟨true,11324883037⟩⟩, ⟨⟨false,1145949739⟩,⟨false,1151028185⟩⟩,
        ⟨⟨true,118601885⟩,⟨true,117981484⟩⟩, ⟨⟨false,12307141⟩,⟨false,12382310⟩⟩,
        ⟨⟨true,1306319⟩,⟨true,1297050⟩⟩, ⟨⟨false,137728⟩,⟨false,139114⟩⟩,
        ⟨⟨true,15070⟩,⟨true,14614⟩⟩, ⟨⟨false,1444⟩,⟨false,1803⟩⟩, ⟨⟨true,381⟩,⟨true,37⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13622415568884⟩,⟨false,13635849907724⟩⟩, [
        ⟨⟨false,13565133113257⟩,⟨false,13578589190876⟩⟩,
        ⟨⟨true,1202167657864⟩,⟨true,1199842369618⟩⟩,
        ⟨⟨false,114098190814⟩,⟨false,114416144263⟩⟩,
        ⟨⟨true,11306915833⟩,⟨true,11266186171⟩⟩, ⟨⟨false,1139806956⟩,⟨false,1144866558⟩⟩,
        ⟨⟨true,117951695⟩,⟨true,117333789⟩⟩, ⟨⟨false,12238285⟩,⟨false,12313169⟩⟩,
        ⟨⟨true,1298941⟩,⟨true,1289660⟩⟩, ⟨⟨false,136925⟩,⟨false,138350⟩⟩,
        ⟨⟨true,15017⟩,⟨true,14510⟩⟩, ⟨⟨false,1419⟩,⟨false,1828⟩⟩, ⟨⟨true,411⟩,⟨true,18⟩⟩], [
        ⟨⟨false,13622415568884⟩,⟨false,13635849907724⟩⟩,
        ⟨⟨true,1207827121491⟩,⟨true,1205498905716⟩⟩,
        ⟨⟨false,114670499925⟩,⟨false,114989244313⟩⟩,
        ⟨⟨true,11365964945⟩,⟨true,11325103682⟩⟩, ⟨⟨false,1145952557⟩,⟨false,1151031109⟩⟩,
        ⟨⟨true,118601951⟩,⟨true,117981502⟩⟩, ⟨⟨false,12307125⟩,⟨false,12382342⟩⟩,
        ⟨⟨true,1306351⟩,⟨true,1297034⟩⟩, ⟨⟨false,137712⟩,⟨false,139146⟩⟩,
        ⟨⟨true,15102⟩,⟨true,14598⟩⟩, ⟨⟨false,1428⟩,⟨false,1835⟩⟩, ⟨⟨true,413⟩,⟨true,21⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13729675110636⟩,⟨false,13743126201624⟩⟩, [
        ⟨⟨false,13672390099237⟩,⟨false,13685862955101⟩⟩,
        ⟨⟨true,1201585494911⟩,⟨true,1199254247156⟩⟩,
        ⟨⟨false,114103239870⟩,⟨false,114421265876⟩⟩,
        ⟨⟨true,11306866505⟩,⟨true,11266135798⟩⟩, ⟨⟨false,1139807454⟩,⟨false,1144867116⟩⟩,
        ⟨⟨true,117951710⟩,⟨true,117333756⟩⟩, ⟨⟨false,12238269⟩,⟨false,12313201⟩⟩,
        ⟨⟨true,1298958⟩,⟨true,1289629⟩⟩, ⟨⟨false,136909⟩,⟨false,138382⟩⟩,
        ⟨⟨true,15034⟩,⟨true,14479⟩⟩, ⟨⟨false,1403⟩,⟨false,1860⟩⟩, ⟨⟨true,428⟩,⟨false,13⟩⟩], [
        ⟨⟨false,13729675110636⟩,⟨false,13743126201624⟩⟩,
        ⟨⟨true,1207244933500⟩,⟨true,1204910758445⟩⟩,
        ⟨⟨false,114675549243⟩,⟨false,114994366191⟩⟩,
        ⟨⟨true,11365915615⟩,⟨true,11325053304⟩⟩, ⟨⟨false,1145953055⟩,⟨false,1151031667⟩⟩,
        ⟨⟨true,118601966⟩,⟨true,117981469⟩⟩, ⟨⟨false,12307109⟩,⟨false,12382374⟩⟩,
        ⟨⟨true,1306368⟩,⟨true,1297003⟩⟩, ⟨⟨false,137696⟩,⟨false,139178⟩⟩,
        ⟨⟨true,15119⟩,⟨true,14567⟩⟩, ⟨⟨false,1412⟩,⟨false,1867⟩⟩, ⟨⟨true,430⟩,⟨false,10⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13793225044255⟩,⟨false,13806696116070⟩⟩, [
        ⟨⟨false,13735926510762⟩,⟨false,13749419415476⟩⟩,
        ⟨⟨true,1200306075084⟩,⟨true,1197970847496⟩⟩,
        ⟨⟨false,114130137932⟩,⟨false,114448313484⟩⟩,
        ⟨⟨true,11306278439⟩,⟨true,11265542867⟩⟩, ⟨⟨false,1139820743⟩,⟨false,1144880588⟩⟩,
        ⟨⟨true,117951425⟩,⟨true,117333417⟩⟩, ⟨⟨false,12238255⟩,⟨false,12313235⟩⟩,
        ⟨⟨true,1298974⟩,⟨true,1289597⟩⟩, ⟨⟨false,136893⟩,⟨false,138414⟩⟩,
        ⟨⟨true,15050⟩,⟨true,14447⟩⟩, ⟨⟨false,1387⟩,⟨false,1892⟩⟩, ⟨⟨true,444⟩,⟨false,45⟩⟩], [
        ⟨⟨false,13793225044255⟩,⟨false,13806696116070⟩⟩,
        ⟨⟨true,1205965217994⟩,⟨true,1203627063886⟩⟩,
        ⟨⟨false,114702453994⟩,⟨false,115021420489⟩⟩,
        ⟨⟨true,11365327394⟩,⟨true,11324460217⟩⟩, ⟨⟨false,1145966348⟩,⟨false,1151045141⟩⟩,
        ⟨⟨true,118601681⟩,⟨true,117981130⟩⟩, ⟨⟨false,12307095⟩,⟨false,12382408⟩⟩,
        ⟨⟨true,1306384⟩,⟨true,1296971⟩⟩, ⟨⟨false,137680⟩,⟨false,139210⟩⟩,
        ⟨⟨true,15135⟩,⟨true,14535⟩⟩, ⟨⟨false,1396⟩,⟨false,1899⟩⟩, ⟨⟨true,446⟩,⟨false,42⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13830558923829⟩,⟨false,13844047808273⟩⟩, [
        ⟨⟨false,13773237213915⟩,⟨false,13786748000813⟩⟩,
        ⟨⟨true,1199003001733⟩,⟨true,1196664999537⟩⟩,
        ⟨⟨false,114176318088⟩,⟨false,114494669597⟩⟩,
        ⟨⟨true,11304618133⟩,⟨true,11263873599⟩⟩, ⟨⟨false,1139881244⟩,⟨false,1144941553⟩⟩,
        ⟨⟨true,117949215⟩,⟨true,117331138⟩⟩, ⟨⟨false,12238313⟩,⟨false,12313342⟩⟩,
        ⟨⟨true,1298990⟩,⟨true,1289565⟩⟩, ⟨⟨false,136877⟩,⟨false,138446⟩⟩,
        ⟨⟨true,15066⟩,⟨true,14415⟩⟩, ⟨⟨false,1371⟩,⟨false,1924⟩⟩, ⟨⟨true,460⟩,⟨false,77⟩⟩], [
        ⟨⟨false,13830558923829⟩,⟨false,13844047808273⟩⟩,
        ⟨⟨true,1204661311448⟩,⟨true,1202320383779⟩⟩,
        ⟨⟨false,114748664524⟩,⟨false,115067806980⟩⟩,
        ⟨⟨true,11363665967⟩,⟨true,11322789829⟩⟩, ⟨⟨false,1146026889⟩,⟨false,1151106148⟩⟩,
        ⟨⟨true,118599470⟩,⟨true,117978849⟩⟩, ⟨⟨false,12307153⟩,⟨false,12382515⟩⟩,
        ⟨⟨true,1306400⟩,⟨true,1296939⟩⟩, ⟨⟨false,137664⟩,⟨false,139242⟩⟩,
        ⟨⟨true,15151⟩,⟨true,14503⟩⟩, ⟨⟨false,1380⟩,⟨false,1931⟩⟩, ⟨⟨true,462⟩,⟨false,74⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13852305956104⟩,⟨false,13865808852206⟩⟩, [
        ⟨⟨false,13794957039510⟩,⟨false,13808481892419⟩⟩,
        ⟨⟨true,1197921538674⟩,⟨true,1195581559956⟩⟩,
        ⟨⟨false,114230557378⟩,⟨false,114549078455⟩⟩,
        ⟨⟨true,11301877928⟩,⟨true,11261121416⟩⟩, ⟨⟨false,1140020659⟩,⟨false,1145081782⟩⟩,
        ⟨⟨true,117942095⟩,⟨true,117323923⟩⟩, ⟨⟨false,12238657⟩,⟨false,12313736⟩⟩,
        ⟨⟨true,1298996⟩,⟨true,1289523⟩⟩, ⟨⟨false,136861⟩,⟨false,138478⟩⟩,
        ⟨⟨true,15082⟩,⟨true,14383⟩⟩, ⟨⟨false,1355⟩,⟨false,1956⟩⟩, ⟨⟨true,476⟩,⟨false,109⟩⟩], [
        ⟨⟨false,13852305956104⟩,⟨false,13865808852206⟩⟩,
        ⟨⟨true,1203578473948⟩,⟨true,1201235570658⟩⟩,
        ⟨⟨false,114802973754⟩,⟨false,115122285814⟩⟩,
        ⟨⟨true,11360922175⟩,⟨true,11320034058⟩⟩, ⟨⟨false,1146166490⟩,⟨false,1151246568⟩⟩,
        ⟨⟨true,118592339⟩,⟨true,117971621⟩⟩, ⟨⟨false,12307498⟩,⟨false,12382910⟩⟩,
        ⟨⟨true,1306406⟩,⟨true,1296896⟩⟩, ⟨⟨false,137648⟩,⟨false,139274⟩⟩,
        ⟨⟨true,15167⟩,⟨true,14471⟩⟩, ⟨⟨false,1364⟩,⟨false,1963⟩⟩, ⟨⟨true,478⟩,⟨false,106⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13864866421471⟩,⟨false,13878379566524⟩⟩, [
        ⟨⟨false,13807491045015⟩,⟨false,13821026182742⟩⟩,
        ⟨⟨true,1197110148868⟩,⟨true,1194768734566⟩⟩,
        ⟨⟨false,114283310289⟩,⟨false,114601980010⟩⟩,
        ⟨⟨true,11298433143⟩,⟨true,11257663324⟩⟩, ⟨⟨false,1140246573⟩,⟨false,1145308828⟩⟩,
        ⟨⟨true,117927236⟩,⟨true,117308930⟩⟩, ⟨⟨false,12239619⟩,⟨false,12314751⟩⟩,
        ⟨⟨true,1298955⟩,⟨true,1289434⟩⟩, ⟨⟨false,136845⟩,⟨false,138510⟩⟩,
        ⟨⟨true,15098⟩,⟨true,14351⟩⟩, ⟨⟨false,1339⟩,⟨false,1988⟩⟩, ⟨⟨true,492⟩,⟨false,141⟩⟩], [
        ⟨⟨false,13864866421471⟩,⟨false,13878379566524⟩⟩,
        ⟨⟨true,1202765356260⟩,⟨true,1200421017979⟩⟩,
        ⟨⟨false,114855839987⟩,⟨false,115175300776⟩⟩,
        ⟨⟨true,11357469923⟩,⟨true,11316568488⟩⟩, ⟨⟨false,1146392900⟩,⟨false,1151474110⟩⟩,
        ⟨⟨true,118577450⟩,⟨true,117956596⟩⟩, ⟨⟨false,12308461⟩,⟨false,12383927⟩⟩,
        ⟨⟨true,1306365⟩,⟨true,1296807⟩⟩, ⟨⟨false,137632⟩,⟨false,139306⟩⟩,
        ⟨⟨true,15183⟩,⟨true,14439⟩⟩, ⟨⟨false,1348⟩,⟨false,1995⟩⟩, ⟨⟨true,494⟩,⟨false,138⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13872059591315⟩,⟨false,13885579872862⟩⟩, [
        ⟨⟨false,13814661266730⟩,⟨false,13828203561094⟩⟩,
        ⟨⟨true,1196538287164⟩,⟨true,1194195834208⟩⟩,
        ⟨⟨false,114329050992⟩,⟨false,114647843520⟩⟩,
        ⟨⟨true,11294763942⟩,⟨true,11253980916⟩⟩, ⟨⟨false,1140541755⟩,⟨false,1145605364⟩⟩,
        ⟨⟨true,117903440⟩,⟨true,117284961⟩⟩, ⟨⟨false,12241521⟩,⟨false,12316716⟩⟩,
        ⟨⟨true,1298824⟩,⟨true,1289253⟩⟩, ⟨⟨false,136832⟩,⟨false,138546⟩⟩,
        ⟨⟨true,15114⟩,⟨true,14319⟩⟩, ⟨⟨false,1323⟩,⟨false,2020⟩⟩, ⟨⟨true,508⟩,⟨false,173⟩⟩], [
        ⟨⟨false,13872059591315⟩,⟨false,13885579872862⟩⟩,
        ⟨⟨true,1202191653651⟩,⟨true,1199846276747⟩⟩,
        ⟨⟨false,114901728791⟩,⟨false,115221312526⟩⟩,
        ⟨⟨true,11353788773⟩,⟨true,11312874108⟩⟩, ⟨⟨false,1146689050⟩,⟨false,1151771614⟩⟩,
        ⟨⟨true,118553576⟩,⟨true,117932548⟩⟩, ⟨⟨false,12310371⟩,⟨false,12385896⟩⟩,
        ⟨⟨true,1306233⟩,⟨true,1296626⟩⟩, ⟨⟨false,137620⟩,⟨false,139342⟩⟩,
        ⟨⟨true,15199⟩,⟨true,14407⟩⟩, ⟨⟨false,1332⟩,⟨false,2027⟩⟩, ⟨⟨true,510⟩,⟨false,170⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13876144136938⟩,⟨false,13889669208677⟩⟩, [
        ⟨⟨false,13818727412650⟩,⟨false,13832274506290⟩⟩,
        ⟨⟨true,1196152608039⟩,⟨true,1193809417757⟩⟩,
        ⟨⟨false,114365708943⟩,⟨false,114684599051⟩⟩,
        ⟨⟨true,11291272530⟩,⟨true,11250477354⟩⟩, ⟨⟨false,1140874970⟩,⟨false,1145940033⟩⟩,
        ⟨⟨true,117871591⟩,⟨true,117252905⟩⟩, ⟨⟨false,12244553⟩,⟨false,12319812⟩⟩,
        ⟨⟨true,1298554⟩,⟨true,1288934⟩⟩, ⟨⟨false,136837⟩,⟨false,138599⟩⟩,
        ⟨⟨true,15130⟩,⟨true,14287⟩⟩, ⟨⟨false,1307⟩,⟨false,2052⟩⟩, ⟨⟨true,524⟩,⟨false,205⟩⟩], [
        ⟨⟨false,13876144136938⟩,⟨false,13889669208677⟩⟩,
        ⟨⟨true,1201804222019⟩,⟨true,1199458107324⟩⟩,
        ⟨⟨false,114938554007⟩,⟨false,115258235502⟩⟩,
        ⟨⟨true,11350281366⟩,⟨true,11309354518⟩⟩, ⟨⟨false,1147023801⟩,⟨false,1152107823⟩⟩,
        ⟨⟨true,118521582⟩,⟨true,117900346⟩⟩, ⟨⟨false,12313416⟩,⟨false,12389006⟩⟩,
        ⟨⟨true,1305962⟩,⟨true,1296305⟩⟩, ⟨⟨false,137625⟩,⟨false,139395⟩⟩,
        ⟨⟨true,15215⟩,⟨true,14375⟩⟩, ⟨⟨false,1316⟩,⟨false,2059⟩⟩, ⟨⟨true,526⟩,⟨false,202⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13878443862635⟩,⟨false,13891972057153⟩⟩, [
        ⟨⟨false,13821013219556⟩,⟨false,13834563438222⟩⟩,
        ⟨⟨true,1195901116919⟩,⟨true,1193557414444⟩⟩,
        ⟨⟨false,114393421752⟩,⟨false,114712387222⟩⟩,
        ⟨⟨true,11288214027⟩,⟨true,11247408311⟩⟩, ⟨⟨false,1141213031⟩,⟨false,1146279539⟩⟩,
        ⟨⟨true,117834184⟩,⟨true,117215268⟩⟩, ⟨⟨false,12248679⟩,⟨false,12324010⟩⟩,
        ⟨⟨true,1298117⟩,⟨true,1288446⟩⟩, ⟨⟨false,136864⟩,⟨false,138674⟩⟩,
        ⟨⟨true,15146⟩,⟨true,14255⟩⟩, ⟨⟨false,1291⟩,⟨false,2084⟩⟩, ⟨⟨true,540⟩,⟨false,237⟩⟩], [
        ⟨⟨false,13878443862635⟩,⟨false,13891972057153⟩⟩,
        ⟨⟨true,1201551194721⟩,⟨true,1199204567025⟩⟩,
        ⟨⟨false,114966436622⟩,⟨false,115286193692⟩⟩,
        ⟨⟨true,11347204068⟩,⟨true,11306266637⟩⟩, ⟨⟨false,1147363947⟩,⟨false,1152449420⟩⟩,
        ⟨⟨true,118483944⟩,⟨true,117862479⟩⟩, ⟨⟨false,12317568⟩,⟨false,12393229⟩⟩,
        ⟨⟨true,1305522⟩,⟨true,1295815⟩⟩, ⟨⟨false,137652⟩,⟨false,139470⟩⟩,
        ⟨⟨true,15231⟩,⟨true,14343⟩⟩, ⟨⟨false,1300⟩,⟨false,2091⟩⟩, ⟨⟨true,542⟩,⟨false,234⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,402499792311⟩,⟨false,412316860416⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,402499792311⟩,⟨false,412316860416⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z76B1
