import Discharge.CalEarly.P3Z108D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z108B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z108D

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

private def midA : Iv := ⟨⟨false,22774619586801⟩,⟨false,22776659797805⟩⟩
private def halfA : Iv := ⟨⟨false,4017882770072⟩,⟨false,4017946260046⟩⟩
private def midB : Iv := ⟨⟨false,30782278792645⟩,⟨false,30783330643133⟩⟩
private def halfB : Iv := ⟨⟨false,3988724585283⟩,⟨false,3989776435771⟩⟩
private def midDiff : Iv := ⟨⟨true,8007659205846⟩,⟨true,8006670845325⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143028859868⟩,⟨true,4142969191411⟩⟩,
    ⟨⟨false,132088857678⟩,⟨false,132089790046⟩⟩, ⟨⟨false,1183747524⟩,⟨false,1183838502⟩⟩,
    ⟨⟨true,13609263⟩,⟨true,13609125⟩⟩, ⟨⟨true,1051678⟩,⟨true,1051585⟩⟩,
    ⟨⟨false,10861⟩,⟨false,10865⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142972606048⟩,⟨false,4143025480906⟩⟩,
    ⟨⟨false,126496192403⟩,⟨false,126532237516⟩⟩, ⟨⟨false,1357825655⟩,⟨false,1358501493⟩⟩,
    ⟨⟨true,10666023⟩,⟨true,10652900⟩⟩, ⟨⟨true,1130027⟩,⟨true,1128712⟩⟩,
    ⟨⟨false,3521⟩,⟨false,3548⟩⟩, ⟨⟨false,1596⟩,⟨false,1606⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1864342071077⟩,⟨false,1864957993103⟩⟩, [
        ⟨⟨false,1852631683899⟩,⟨false,1853254464729⟩⟩,
        ⟨⟨true,207905598631⟩,⟨true,207727958931⟩⟩,
        ⟨⟨false,23323718042⟩,⟨false,23356003939⟩⟩, ⟨⟨true,2627406089⟩,⟨true,2622361816⟩⟩,
        ⟨⟨false,295238884⟩,⟨false,295969085⟩⟩, ⟨⟨true,33384852⟩,⟨true,33283859⟩⟩,
        ⟨⟨false,3757201⟩,⟨false,3770770⟩⟩, ⟨⟨true,426473⟩,⟨true,424662⟩⟩,
        ⟨⟨false,48048⟩,⟨false,48309⟩⟩, ⟨⟨true,5499⟩,⟨true,5423⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1864342071077⟩,⟨false,1864957993103⟩⟩,
        ⟨⟨true,209222185486⟩,⟨true,209044606350⟩⟩,
        ⟨⟨false,23471954104⟩,⟨false,23504314677⟩⟩, ⟨⟨true,2644135453⟩,⟨true,2639073403⟩⟩,
        ⟨⟨false,297125373⟩,⟨false,297858650⟩⟩, ⟨⟨true,33598556⟩,⟨true,33497094⟩⟩,
        ⟨⟨false,3781332⟩,⟨false,3794970⟩⟩, ⟨⟨true,429216⟩,⟨true,427400⟩⟩,
        ⟨⟨false,48357⟩,⟨false,48620⟩⟩, ⟨⟨true,5535⟩,⟨true,5459⟩⟩,
        ⟨⟨false,597⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3218381301408⟩,⟨false,3219392954208⟩⟩, [
        ⟨⟨false,3200217877768⟩,⟨false,3201241252579⟩⟩,
        ⟨⟨true,339548734054⟩,⟨true,339253639418⟩⟩,
        ⟨⟨false,36184272674⟩,⟨false,36235874432⟩⟩, ⟨⟨true,3889864929⟩,⟨true,3882144620⟩⟩,
        ⟨⟨false,418864525⟩,⟨false,419935950⟩⟩, ⟨⟨true,45579402⟩,⟨true,45436943⟩⟩,
        ⟨⟨false,4953975⟩,⟨false,4972451⟩⟩, ⟨⟨true,545107⟩,⟨true,542704⟩⟩,
        ⟨⟨false,59692⟩,⟨false,60058⟩⟩, ⟨⟨true,6683⟩,⟨true,6554⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3218381301408⟩,⟨false,3219392954208⟩⟩,
        ⟨⟨true,341497364008⟩,⟨true,341202412361⟩⟩,
        ⟨⟨false,36394541272⟩,⟨false,36446249080⟩⟩, ⟨⟨true,3912699534⟩,⟨true,3904954402⟩⟩,
        ⟨⟨false,421351547⟩,⟨false,422427137⟩⟩, ⟨⟨true,45852496⟩,⟨true,45709414⟩⟩,
        ⟨⟨false,4983961⟩,⟨false,5002523⟩⟩, ⟨⟨true,548430⟩,⟨true,546019⟩⟩,
        ⟨⟨false,60059⟩,⟨false,60426⟩⟩, ⟨⟨true,6727⟩,⟨true,6595⟩⟩,
        ⟨⟨false,687⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4193628545939⟩,⟨false,4194888103195⟩⟩, [
        ⟨⟨false,4172098141965⟩,⟨false,4173372677161⟩⟩,
        ⟨⟨true,420297711030⟩,⟨true,419925286858⟩⟩,
        ⟨⟨false,42897607917⟩,⟨false,42960464930⟩⟩, ⟨⟨true,4451295921⟩,⟨true,4442224367⟩⟩,
        ⟨⟨false,465706727⟩,⟨false,466926519⟩⟩, ⟨⟨true,49522063⟩,⟨true,49364100⟩⟩,
        ⟨⟨false,5283988⟩,⟨false,5304060⟩⟩, ⟨⟨true,573077⟩,⟨true,570485⟩⟩,
        ⟨⟨false,62015⟩,⟨false,62444⟩⟩, ⟨⟨true,6909⟩,⟨true,6729⟩⟩,
        ⟨⟨false,676⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4193628545939⟩,⟨false,4194888103195⟩⟩,
        ⟨⟨true,422527178824⟩,⟨true,422154961888⟩⟩,
        ⟨⟨false,43131369891⟩,⟨false,43194345343⟩⟩, ⟨⟨true,4476102750⟩,⟨true,4467003807⟩⟩,
        ⟨⟨false,468359273⟩,⟨false,469583583⟩⟩, ⟨⟨true,49809141⟩,⟨true,49650513⟩⟩,
        ⟨⟨false,5315153⟩,⟨false,5335311⟩⟩, ⟨⟨true,576499⟩,⟨true,573901⟩⟩,
        ⟨⟨false,62391⟩,⟨false,62819⟩⟩, ⟨⟨true,6953⟩,⟨true,6770⟩⟩,
        ⟨⟨false,680⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4890216649708⟩,⟨false,4891626795975⟩⟩, [
        ⟨⟨false,4867052642461⟩,⟨false,4868479817330⟩⟩,
        ⟨⟨true,467842139571⟩,⟨true,467418886892⟩⟩,
        ⟨⟨false,46155707404⟩,⟨false,46224905298⟩⟩, ⟨⟨true,4676278114⟩,⟨true,4666567649⟩⟩,
        ⟨⟨false,481210717⟩,⟨false,482489073⟩⟩, ⟨⟨true,50602422⟩,⟨true,50439347⟩⟩,
        ⟨⟨false,5358802⟩,⟨false,5379333⟩⟩, ⟨⟨true,578357⟩,⟨true,575689⟩⟩,
        ⟨⟨false,62358⟩,⟨false,62838⟩⟩, ⟨⟨true,6958⟩,⟨true,6730⟩⟩,
        ⟨⟨false,660⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4890216649708⟩,⟨false,4891626795975⟩⟩,
        ⟨⟨true,470184053884⟩,⟨true,469761047637⟩⟩,
        ⟨⟨false,46397243125⟩,⟨false,46466563990⟩⟩, ⟨⟨true,4701624917⟩,⟨true,4691886227⟩⟩,
        ⟨⟨false,483900785⟩,⟨false,485183753⟩⟩, ⟨⟨true,50892129⟩,⟨true,50728380⟩⟩,
        ⟨⟨false,5390150⟩,⟨false,5410770⟩⟩, ⟨⟨true,581795⟩,⟨true,579117⟩⟩,
        ⟨⟨false,62735⟩,⟨false,63214⟩⟩, ⟨⟨true,7002⟩,⟨true,6771⟩⟩,
        ⟨⟨false,664⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5383634902262⟩,⟨false,5385132981732⟩⟩, [
        ⟨⟨false,5359756581776⟩,⟨false,5361272887289⟩⟩,
        ⟨⟨true,494287371812⟩,⟨true,493830694655⟩⟩,
        ⟨⟨false,47580376927⟩,⟨false,47652978079⟩⟩, ⟨⟨true,4753866601⟩,⟨true,4743881562⟩⟩,
        ⟨⟨false,485430939⟩,⟨false,486729384⟩⟩, ⟨⟨true,50835485⟩,⟨true,50670989⟩⟩,
        ⟨⟨false,5371569⟩,⟨false,5392228⟩⟩, ⟨⟨true,579094⟩,⟨true,576374⟩⟩,
        ⟨⟨false,62373⟩,⟨false,62901⟩⟩, ⟨⟨true,6990⟩,⟨true,6714⟩⟩,
        ⟨⟨false,644⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5383634902262⟩,⟨false,5385132981732⟩⟩,
        ⟨⟨true,496668031032⟩,⟨true,496211619719⟩⟩,
        ⟨⟨false,47824028626⟩,⟨false,47896754260⟩⟩, ⟨⟨true,4779329785⟩,⟨true,4769316290⟩⟩,
        ⟨⟨false,488127418⟩,⟨false,489430495⟩⟩, ⟨⟨true,51125550⟩,⟨true,50960375⟩⟩,
        ⟨⟨false,5402937⟩,⟨false,5423685⟩⟩, ⟨⟨true,582534⟩,⟨true,579802⟩⟩,
        ⟨⟨false,62750⟩,⟨false,63278⟩⟩, ⟨⟨true,7034⟩,⟨true,6755⟩⟩,
        ⟨⟨false,648⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5730237811575⟩,⟨false,5731784516308⟩⟩, [
        ⟨⟨false,5706094791872⟩,⟨false,5707660350537⟩⟩,
        ⟨⟨true,507748000449⟩,⟨true,507269272735⟩⟩,
        ⟨⟨false,48108091121⟩,⟨false,48182382952⟩⟩, ⟨⟨true,4774927492⟩,⟨true,4764841164⟩⟩,
        ⟨⟨false,486272331⟩,⟨false,487576297⟩⟩, ⟨⟨true,50869897⟩,⟨true,50705088⟩⟩,
        ⟨⟨false,5372943⟩,⟨false,5393661⟩⟩, ⟨⟨true,579177⟩,⟨true,576407⟩⟩,
        ⟨⟨false,62357⟩,⟨false,62933⟩⟩, ⟨⟨true,7022⟩,⟨true,6698⟩⟩,
        ⟨⟨false,628⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5730237811575⟩,⟨false,5731784516308⟩⟩,
        ⟨⟨true,510139165351⟩,⟨true,509660710886⟩⟩,
        ⟨⟨false,48352164854⟩,⟨false,48426581598⟩⟩, ⟨⟨true,4800407835⟩,⟨true,4790292999⟩⟩,
        ⟨⟨false,488969511⟩,⟨false,490278112⟩⟩, ⟨⟨true,51159990⟩,⟨true,50994503⟩⟩,
        ⟨⟨false,5404313⟩,⟨false,5425120⟩⟩, ⟨⟨true,582617⟩,⟨true,579836⟩⟩,
        ⟨⟨false,62734⟩,⟨false,63310⟩⟩, ⟨⟨true,7066⟩,⟨true,6739⟩⟩,
        ⟨⟨false,632⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5971687712346⟩,⟨false,5973259145636⟩⟩, [
        ⟨⟨false,5947473051861⟩,⟨false,5949063610160⟩⟩,
        ⟨⟨true,513538622979⟩,⟨true,513045260089⟩⟩,
        ⟨⟨false,48250716118⟩,⟨false,48325731614⟩⟩, ⟨⟨true,4778576985⟩,⟨true,4768462645⟩⟩,
        ⟨⟨false,486366517⟩,⟨false,487671508⟩⟩, ⟨⟨true,50872451⟩,⟨true,50707569⟩⟩,
        ⟨⟨false,5372986⟩,⟨false,5393753⟩⟩, ⟨⟨true,579209⟩,⟨true,576391⟩⟩,
        ⟨⟨false,62341⟩,⟨false,62965⟩⟩, ⟨⟨true,7054⟩,⟨true,6682⟩⟩,
        ⟨⟨false,612⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5971687712346⟩,⟨false,5973259145636⟩⟩,
        ⟨⟨true,515931605064⟩,⟨true,515438517158⟩⟩,
        ⟨⟨false,48494837161⟩,⟨false,48569977663⟩⟩, ⟨⟨true,4804058591⟩,⟨true,4793915738⟩⟩,
        ⟨⟨false,489063731⟩,⟨false,490373356⟩⟩, ⟨⟨true,51162547⟩,⟨true,50996985⟩⟩,
        ⟨⟨false,5404356⟩,⟨false,5425212⟩⟩, ⟨⟨true,582649⟩,⟨true,579820⟩⟩,
        ⟨⟨false,62718⟩,⟨false,63342⟩⟩, ⟨⟨true,7098⟩,⟨true,6723⟩⟩,
        ⟨⟨false,616⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6138489112788⟩,⟨false,6140071319788⟩⟩, [
        ⟨⟨false,6114266094818⟩,⟨false,6115867491171⟩⟩,
        ⟨⟨true,515047594506⟩,⟨true,514544434749⟩⟩,
        ⟨⟨false,48267265444⟩,⟨false,48342482267⟩⟩, ⟨⟨true,4778782887⟩,⟨true,4768664877⟩⟩,
        ⟨⟨false,486369118⟩,⟨false,487674208⟩⟩, ⟨⟨true,50872514⟩,⟨true,50707584⟩⟩,
        ⟨⟨false,5372970⟩,⟨false,5393785⟩⟩, ⟨⟨true,579241⟩,⟨true,576375⟩⟩,
        ⟨⟨false,62325⟩,⟨false,62997⟩⟩, ⟨⟨true,7086⟩,⟨true,6666⟩⟩,
        ⟨⟨false,596⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6138489112788⟩,⟨false,6140071319788⟩⟩,
        ⟨⟨true,517440678601⟩,⟨true,516937793875⟩⟩,
        ⟨⟨false,48511387805⟩,⟨false,48586729649⟩⟩, ⟨⟨true,4804264509⟩,⟨true,4794117986⟩⟩,
        ⟨⟨false,489066332⟩,⟨false,490376057⟩⟩, ⟨⟨true,51162610⟩,⟨true,50997000⟩⟩,
        ⟨⟨false,5404340⟩,⟨false,5425244⟩⟩, ⟨⟨true,582681⟩,⟨true,579804⟩⟩,
        ⟨⟨false,62702⟩,⟨false,63374⟩⟩, ⟨⟨true,7130⟩,⟨true,6707⟩⟩,
        ⟨⟨false,600⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6252761701225⟩,⟨false,6254351246268⟩⟩, [
        ⟨⟨false,6228535549313⟩,⟨false,6230144315901⟩⟩,
        ⟨⟨true,514366259390⟩,⟨true,513856460961⟩⟩,
        ⟨⟨false,48273456696⟩,⟨false,48348762088⟩⟩, ⟨⟨true,4778719387⟩,⟨true,4768600043⟩⟩,
        ⟨⟨false,486369798⟩,⟨false,487674948⟩⟩, ⟨⟨true,50872527⟩,⟨true,50707549⟩⟩,
        ⟨⟨false,5372954⟩,⟨false,5393817⟩⟩, ⟨⟨true,579258⟩,⟨true,576344⟩⟩,
        ⟨⟨false,62309⟩,⟨false,63029⟩⟩, ⟨⟨true,7103⟩,⟨true,6635⟩⟩,
        ⟨⟨false,580⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6252761701225⟩,⟨false,6254351246268⟩⟩,
        ⟨⟨true,516759311255⟩,⟨true,516249788149⟩⟩,
        ⟨⟨false,48517579412⟩,⟨false,48593009825⟩⟩, ⟨⟨true,4804201004⟩,⟨true,4794053148⟩⟩,
        ⟨⟨false,489067012⟩,⟨false,490376797⟩⟩, ⟨⟨true,51162623⟩,⟨true,50996965⟩⟩,
        ⟨⟨false,5404324⟩,⟨false,5425276⟩⟩, ⟨⟨true,582698⟩,⟨true,579773⟩⟩,
        ⟨⟨false,62686⟩,⟨false,63406⟩⟩, ⟨⟨true,7147⟩,⟨true,6676⟩⟩,
        ⟨⟨false,584⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6330395890666⟩,⟨false,6331993701435⟩⟩, [
        ⟨⟨false,6306151736451⟩,⟨false,6307768856820⟩⟩,
        ⟨⟨true,512733292893⟩,⟨true,512218935119⟩⟩,
        ⟨⟨false,48309276870⟩,⟨false,48384765367⟩⟩, ⟨⟨true,4777903552⟩,⟨true,4767777840⟩⟩,
        ⟨⟨false,486388990⟩,⟨false,487694366⟩⟩, ⟨⟨true,50872085⟩,⟨true,50707056⟩⟩,
        ⟨⟨false,5372944⟩,⟨false,5393855⟩⟩, ⟨⟨true,579274⟩,⟨true,576312⟩⟩,
        ⟨⟨false,62293⟩,⟨false,63061⟩⟩, ⟨⟨true,7119⟩,⟨true,6603⟩⟩,
        ⟨⟨false,564⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6330395890666⟩,⟨false,6331993701435⟩⟩,
        ⟨⟨true,515125934619⟩,⟨true,514611853314⟩⟩,
        ⟨⟨false,48553409244⟩,⟨false,48629022756⟩⟩, ⟨⟨true,4803384937⟩,⟨true,4793230709⟩⟩,
        ⟨⟨false,489086210⟩,⟨false,490396223⟩⟩, ⟨⟨true,51162181⟩,⟨true,50996472⟩⟩,
        ⟨⟨false,5404314⟩,⟨false,5425314⟩⟩, ⟨⟨true,582714⟩,⟨true,579741⟩⟩,
        ⟨⟨false,62670⟩,⟨false,63438⟩⟩, ⟨⟨true,7163⟩,⟨true,6644⟩⟩,
        ⟨⟨false,568⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6382700715877⟩,⟨false,6384306322021⟩⟩, [
        ⟨⟨false,6358421733034⟩,⟨false,6360046750718⟩⟩,
        ⟨⟨true,510842056881⟩,⟨true,510324533335⟩⟩,
        ⟨⟨false,48378698632⟩,⟨false,48454405345⟩⟩, ⟨⟨true,4775319333⟩,⟨true,4765181700⟩⟩,
        ⟨⟨false,486486465⟩,⟨false,487792481⟩⟩, ⟨⟨true,50868383⟩,⟨true,50703279⟩⟩,
        ⟨⟨false,5373065⟩,⟨false,5394024⟩⟩, ⟨⟨true,579290⟩,⟨true,576280⟩⟩,
        ⟨⟨false,62277⟩,⟨false,63093⟩⟩, ⟨⟨true,7135⟩,⟨true,6571⟩⟩,
        ⟨⟨false,548⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6382700715877⟩,⟨false,6384306322021⟩⟩,
        ⟨⟨true,513233402117⟩,⟨true,512716156909⟩⟩,
        ⟨⟨false,48622879919⟩,⟨false,48698711650⟩⟩, ⟨⟨true,4800798848⟩,⟨true,4790632695⟩⟩,
        ⟨⟨false,489183757⟩,⟨false,490494409⟩⟩, ⟨⟨true,51158475⟩,⟨true,50992692⟩⟩,
        ⟨⟨false,5404435⟩,⟨false,5425483⟩⟩, ⟨⟨true,582730⟩,⟨true,579709⟩⟩,
        ⟨⟨false,62654⟩,⟨false,63470⟩⟩, ⟨⟨true,7179⟩,⟨true,6612⟩⟩,
        ⟨⟨false,552⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6417647583944⟩,⟨false,6419259896988⟩⟩, [
        ⟨⟨false,6393322048981⟩,⟨false,6394953867581⟩⟩,
        ⟨⟨true,509048492830⟩,⟨true,508528750153⟩⟩,
        ⟨⟨false,48471537788⟩,⟨false,48547459260⟩⟩, ⟨⟨true,4770479140⟩,⟨true,4760325383⟩⟩,
        ⟨⟨false,486740568⟩,⟨false,488047729⟩⟩, ⟨⟨true,50854973⟩,⟨true,50689751⟩⟩,
        ⟨⟨false,5373757⟩,⟨false,5394768⟩⟩, ⟨⟨true,579275⟩,⟨true,576217⟩⟩,
        ⟨⟨false,62261⟩,⟨false,63125⟩⟩, ⟨⟨true,7151⟩,⟨true,6539⟩⟩,
        ⟨⟨false,532⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6417647583944⟩,⟨false,6419259896988⟩⟩,
        ⟨⟨true,511437411167⟩,⟨true,510917949010⟩⟩,
        ⟨⟨false,48715846502⟩,⟨false,48791892994⟩⟩, ⟨⟨true,4795951919⟩,⟨true,4785769634⟩⟩,
        ⟨⟨false,489438218⟩,⟨false,490750017⟩⟩, ⟨⟨true,51145046⟩,⟨true,50979143⟩⟩,
        ⟨⟨false,5405129⟩,⟨false,5426228⟩⟩, ⟨⟨true,582715⟩,⟨true,579646⟩⟩,
        ⟨⟨false,62638⟩,⟨false,63502⟩⟩, ⟨⟨true,7195⟩,⟨true,6580⟩⟩,
        ⟨⟨false,536⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6440802997287⟩,⟨false,6442420754390⟩⟩, [
        ⟨⟨false,6416425756596⟩,⟨false,6418063096266⟩⟩,
        ⟨⟨true,507508277754⟩,⟨true,506986968239⟩⟩,
        ⟨⟨false,48574658785⟩,⟨false,48650772457⟩⟩, ⟨⟨true,4763544967⟩,⟨true,4753372650⟩⟩,
        ⟨⟨false,487208832⟩,⟨false,488517651⟩⟩, ⟨⟨true,50823239⟩,⟨true,50657834⟩⟩,
        ⟨⟨false,5375897⟩,⟨false,5396965⟩⟩, ⟨⟨true,579152⟩,⟨true,576046⟩⟩,
        ⟨⟨false,62247⟩,⟨false,63159⟩⟩, ⟨⟨true,7167⟩,⟨true,6507⟩⟩,
        ⟨⟨false,516⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6440802997287⟩,⟨false,6442420754390⟩⟩,
        ⟨⟨true,509893719334⟩,⟨true,509372692445⟩⟩,
        ⟨⟨false,48819202295⟩,⟨false,48895441026⟩⟩, ⟨⟨true,4789001821⟩,⟨true,4778800963⟩⟩,
        ⟨⟨false,489907564⟩,⟨false,491221024⟩⟩, ⟨⟨true,51113234⟩,⟨true,50947152⟩⟩,
        ⟨⟨false,5407272⟩,⟨false,5428432⟩⟩, ⟨⟨true,582592⟩,⟨true,579474⟩⟩,
        ⟨⟨false,62624⟩,⟨false,63536⟩⟩, ⟨⟨true,7211⟩,⟨true,6548⟩⟩,
        ⟨⟨false,520⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6456018089429⟩,⟨false,6457640085683⟩⟩, [
        ⟨⟨false,6431589560690⟩,⟨false,6433231197679⟩⟩,
        ⟨⟨true,506264791205⟩,⟨true,505742359185⟩⟩,
        ⟨⟨false,48676920522⟩,⟨false,48753196892⟩⟩, ⟨⟨true,4755110812⟩,⟨true,4744919389⟩⟩,
        ⟨⟨false,487906447⟩,⟨false,489217326⟩⟩, ⟨⟨true,50765392⟩,⟨true,50599734⟩⟩,
        ⟨⟨false,5380687⟩,⟨false,5401823⟩⟩, ⟨⟨true,578775⟩,⟨true,575619⟩⟩,
        ⟨⟨false,62257⟩,⟨false,63217⟩⟩, ⟨⟨true,7183⟩,⟨true,6475⟩⟩,
        ⟨⟨false,500⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6456018089429⟩,⟨false,6457640085683⟩⟩,
        ⟨⟨true,508646002688⟩,⟨true,508123855275⟩⟩,
        ⟨⟨false,48921813916⟩,⟨false,48998215426⟩⟩, ⟨⟨true,4780538642⟩,⟨true,4770318651⟩⟩,
        ⟨⟨false,490607593⟩,⟨false,491923116⟩⟩, ⟨⟨true,51055187⟩,⟨true,50888849⟩⟩,
        ⟨⟨false,5412080⟩,⟨false,5433307⟩⟩, ⟨⟨true,582214⟩,⟨true,579045⟩⟩,
        ⟨⟨false,62634⟩,⟨false,63594⟩⟩, ⟨⟨true,7227⟩,⟨true,6516⟩⟩,
        ⟨⟨false,504⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6465932671364⟩,⟨false,6467557864411⟩⟩, [
        ⟨⟨false,6441457070323⟩,⟨false,6443101945279⟩⟩,
        ⟨⟨true,505303646792⟩,⟨true,504780398045⟩⟩,
        ⟨⟨false,48770732131⟩,⟨false,48847141247⟩⟩, ⟨⟨true,4745935548⟩,⟨true,4735725833⟩⟩,
        ⟨⟨false,488805690⟩,⟨false,490118878⟩⟩, ⟨⟨true,50677100⟩,⟨true,50511121⟩⟩,
        ⟨⟨false,5389354⟩,⟨false,5410571⟩⟩, ⟨⟨true,577942⟩,⟨true,574736⟩⟩,
        ⟨⟨false,62318⟩,⟨false,63326⟩⟩, ⟨⟨true,7199⟩,⟨true,6443⟩⟩,
        ⟨⟨false,484⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6465932671364⟩,⟨false,6467557864411⟩⟩,
        ⟨⟨true,507680254254⟩,⟨true,507157291600⟩⟩,
        ⟨⟨false,49016076746⟩,⟨false,49092611133⟩⟩, ⟨⟨true,4771319063⟩,⟨true,4761080745⟩⟩,
        ⟨⟨false,491511194⟩,⟨false,492829038⟩⟩, ⟨⟨true,50966465⟩,⟨true,50799807⟩⟩,
        ⟨⟨false,5420790⟩,⟨false,5442095⟩⟩, ⟨⟨true,581379⟩,⟨true,578156⟩⟩,
        ⟨⟨false,62695⟩,⟨false,63703⟩⟩, ⟨⟨true,7243⟩,⟨true,6484⟩⟩,
        ⟨⟨false,488⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6472339631105⟩,⟨false,6473967172717⟩⟩, [
        ⟨⟨false,6447823246101⟩,⟨false,6449470497054⟩⟩,
        ⟨⟨true,504585102423⟩,⟨true,504061261767⟩⟩,
        ⟨⟨false,48851958404⟩,⟨false,48928472875⟩⟩, ⟨⟨true,4736739395⟩,⟨true,4726513095⟩⟩,
        ⟨⟨false,489848451⟩,⟨false,491164072⟩⟩, ⟨⟨true,50558694⟩,⟨true,50392343⟩⟩,
        ⟨⟨false,5402801⟩,⟨false,5424108⟩⟩, ⟨⟨true,576433⟩,⟨true,573170⟩⟩,
        ⟨⟨false,62468⟩,⟨false,63525⟩⟩, ⟨⟨true,7203⟩,⟨true,6399⟩⟩,
        ⟨⟨false,468⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6472339631105⟩,⟨false,6473967172717⟩⟩,
        ⟨⟨true,506957092347⟩,⟨true,506433538703⟩⟩,
        ⟨⟨false,49097826606⟩,⟨false,49174466526⟩⟩, ⟨⟨true,4762063447⟩,⟨true,4751808495⟩⟩,
        ⟨⟨false,492560721⟩,⟨false,493881002⟩⟩, ⟨⟨true,50847289⟩,⟨true,50680256⟩⟩,
        ⟨⟨false,5434324⟩,⟨false,5455722⟩⟩, ⟨⟨true,579859⟩,⟨true,576583⟩⟩,
        ⟨⟨false,62849⟩,⟨false,63905⟩⟩, ⟨⟨true,7247⟩,⟨true,6440⟩⟩,
        ⟨⟨false,472⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4955554119188⟩,⟨false,4961520649512⟩⟩, [
        ⟨⟨false,4926965215377⟩,⟨false,4932937044054⟩⟩,
        ⟨⟨true,530300182296⟩,⟨true,529245822311⟩⟩,
        ⟨⟨false,56927341131⟩,⟨false,57085765464⟩⟩, ⟨⟨true,6153440293⟩,⟨true,6131462772⟩⟩,
        ⟨⟨false,661272382⟩,⟨false,664179817⟩⟩, ⟨⟨true,71783324⟩,⟨true,71410528⟩⟩,
        ⟨⟨false,7721483⟩,⟨false,7768271⟩⟩, ⟨⟨true,841755⟩,⟨true,835949⟩⟩,
        ⟨⟨false,90601⟩,⟨false,91341⟩⟩, ⟨⟨true,9942⟩,⟨true,9812⟩⟩,
        ⟨⟨false,1042⟩,⟨false,1105⟩⟩, ⟨⟨true,144⟩,⟨true,90⟩⟩], [
        ⟨⟨false,4955554119188⟩,⟨false,4961520649512⟩⟩,
        ⟨⟨true,533381316828⟩,⟨true,532325064925⟩⟩,
        ⟨⟨false,57259436972⟩,⟨false,57418334444⟩⟩, ⟨⟨true,6189384001⟩,⟨true,6167325940⟩⟩,
        ⟨⟨false,665150238⟩,⟨false,668069601⟩⟩, ⟨⟨true,72204809⟩,⟨true,71830367⟩⟩,
        ⟨⟨false,7766994⟩,⟨false,7813999⟩⟩, ⟨⟨true,846719⟩,⟨true,840891⟩⟩,
        ⟨⟨false,91136⟩,⟨false,91879⟩⟩, ⟨⟨true,10002⟩,⟨true,9869⟩⟩,
        ⟨⟨false,1049⟩,⟨false,1114⟩⟩, ⟨⟨true,144⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8115615306853⟩,⟨false,8124916072948⟩⟩, [
        ⟨⟨false,8073167867548⟩,⟨false,8082480066928⟩⟩,
        ⟨⟨true,825337596444⟩,⟨true,823720414379⟩⟩,
        ⟨⟨false,84538753414⟩,⟨false,84773788427⟩⟩, ⟨⟨true,8756491029⟩,⟨true,8725042096⟩⟩,
        ⟨⟨false,905317176⟩,⟨false,909333384⟩⟩, ⟨⟨true,94911782⟩,⟨true,94413609⟩⟩,
        ⟨⟨false,9893345⟩,⟨false,9954003⟩⟩, ⟨⟨true,1048675⟩,⟨true,1041335⟩⟩,
        ⟨⟨false,110040⟩,⟨false,110977⟩⟩, ⟨⟨true,11830⟩,⟨true,11633⟩⟩,
        ⟨⟨false,1193⟩,⟨false,1308⟩⟩, ⟨⟨true,186⟩,⟨true,81⟩⟩], [
        ⟨⟨false,8115615306853⟩,⟨false,8124916072948⟩⟩,
        ⟨⟨true,829721055998⟩,⟨true,828101418275⟩⟩,
        ⟨⟨false,84993340354⟩,⟨false,85229010494⟩⟩, ⟨⟨true,8804006248⟩,⟨true,8772451076⟩⟩,
        ⟨⟨false,910285159⟩,⟨false,914316724⟩⟩, ⟨⟨true,95436780⟩,⟨true,94936548⟩⟩,
        ⟨⟨false,9948624⟩,⟨false,10009548⟩⟩, ⟨⟨true,1054570⟩,⟨true,1047202⟩⟩,
        ⟨⟨false,110664⟩,⟨false,111604⟩⟩, ⟨⟨true,11899⟩,⟨true,11699⟩⟩,
        ⟨⟨false,1200⟩,⟨false,1318⟩⟩, ⟨⟨true,186⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10114225269311⟩,⟨false,10125337360961⟩⟩, [
        ⟨⟨false,10065413602302⟩,⟨false,10076541842238⟩⟩,
        ⟨⟨true,984406667681⟩,⟨true,982494616792⟩⟩,
        ⟨⟨false,97224144977⟩,⟨false,97494968479⟩⟩, ⟨⟨true,9776365185⟩,⟨true,9741051316⟩⟩,
        ⟨⟨false,986889220⟩,⟨false,991297473⟩⟩, ⟨⟨true,101514719⟩,⟨true,100978259⟩⟩,
        ⟨⟨false,10422854⟩,⟨false,10487183⟩⟩, ⟨⟨true,1091838⟩,⟨true,1084127⟩⟩,
        ⟨⟨false,113485⟩,⟨false,114500⟩⟩, ⟨⟨true,12139⟩,⟨true,11891⟩⟩,
        ⟨⟨false,1190⟩,⟨false,1355⟩⟩, ⟨⟨true,218⟩,⟨true,65⟩⟩], [
        ⟨⟨false,10114225269311⟩,⟨false,10125337360961⟩⟩,
        ⟨⟨true,989299982640⟩,⟨true,987385353137⟩⟩,
        ⟨⟨false,97719656943⟩,⟨false,97991166379⟩⟩, ⟨⟨true,9827181392⟩,⟨true,9791753836⟩⟩,
        ⟨⟨false,992122874⟩,⟨false,996547359⟩⟩, ⟨⟨true,102061286⟩,⟨true,101522681⟩⟩,
        ⟨⟨false,10479872⟩,⟨false,10544479⟩⟩, ⟨⟨true,1097876⟩,⟨true,1090137⟩⟩,
        ⟨⟨false,114124⟩,⟨false,115138⟩⟩, ⟨⟨true,12208⟩,⟨true,11957⟩⟩,
        ⟨⟨false,1197⟩,⟨false,1365⟩⟩, ⟨⟨true,218⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11367914486442⟩,⟨false,11379976290832⟩⟩, [
        ⟨⟨false,11316383015533⟩,⟨false,11328463990666⟩⟩,
        ⟨⟨true,1066767554271⟩,⟨true,1064703423488⟩⟩,
        ⟨⟨false,102646714161⟩,⟨false,102933612511⟩⟩,
        ⟨⟨true,10136820945⟩,⟨true,10100033267⟩⟩, ⟨⟨false,1010738787⟩,⟨false,1015272838⟩⟩,
        ⟨⟨true,103114973⟩,⟨true,102568198⟩⟩, ⟨⟨false,10529186⟩,⟨false,10594367⟩⟩,
        ⟨⟨true,1099059⟩,⟨true,1091244⟩⟩, ⟨⟨false,113940⟩,⟨false,115009⟩⟩,
        ⟨⟨true,12196⟩,⟨true,11898⟩⟩, ⟨⟨false,1174⟩,⟨false,1387⟩⟩, ⟨⟨true,250⟩,⟨true,49⟩⟩], [
        ⟨⟨false,11367914486442⟩,⟨false,11379976290832⟩⟩,
        ⟨⟨true,1071840930677⟩,⟨true,1069774215690⟩⟩,
        ⟨⟨false,103154188508⟩,⟨false,103441787134⟩⟩,
        ⟨⟨true,10188436546⟩,⟨true,10151533277⟩⟩, ⟨⟨false,1016025783⟩,⟨false,1020576262⟩⟩,
        ⟨⟨true,103665135⟩,⟨true,103116200⟩⟩, ⟨⟨false,10586444⟩,⟨false,10651907⟩⟩,
        ⟨⟨true,1105113⟩,⟨true,1097269⟩⟩, ⟨⟨false,114581⟩,⟨false,115648⟩⟩,
        ⟨⟨true,12265⟩,⟨true,11964⟩⟩, ⟨⟨false,1181⟩,⟨false,1397⟩⟩, ⟨⟨true,250⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12147890090161⟩,⟨false,12160426776936⟩⟩, [
        ⟨⟨false,12095309747073⟩,⟨false,12107867281280⟩⟩,
        ⟨⟨true,1107082027451⟩,⟨true,1104940567863⟩⟩,
        ⟨⟨false,104737920294⟩,⟨false,105031660477⟩⟩,
        ⟨⟨true,10246656595⟩,⟨true,10209359224⟩⟩, ⟨⟨false,1016486683⟩,⟨false,1021055793⟩⟩,
        ⟨⟨true,103421136⟩,⟨true,102872022⟩⟩, ⟨⟨false,10545315⟩,⟨false,10610674⟩⟩,
        ⟨⟨true,1099955⟩,⟨true,1092081⟩⟩, ⟨⟨false,113961⟩,⟨false,115080⟩⟩,
        ⟨⟨true,12228⟩,⟨true,11882⟩⟩, ⟨⟨false,1158⟩,⟨false,1419⟩⟩, ⟨⟨true,282⟩,⟨true,33⟩⟩], [
        ⟨⟨false,12147890090161⟩,⟨false,12160426776936⟩⟩,
        ⟨⟨true,1112210226763⟩,⟨true,1110066194014⟩⟩,
        ⟨⟨false,105248277599⟩,⟨false,105542721606⟩⟩,
        ⟨⟨true,10298425007⟩,⟨true,10261011632⟩⟩, ⟨⟨false,1021781778⟩,⟨false,1026367348⟩⟩,
        ⟨⟨true,103971731⟩,⟨true,103420459⟩⟩, ⟨⟨false,10602594⟩,⟨false,10668238⟩⟩,
        ⟨⟨true,1106009⟩,⟨true,1098107⟩⟩, ⟨⟨false,114602⟩,⟨false,115719⟩⟩,
        ⟨⟨true,12297⟩,⟨true,11948⟩⟩, ⟨⟨false,1165⟩,⟨false,1429⟩⟩, ⟨⟨true,282⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12629174099067⟩,⟨false,12641932280988⟩⟩, [
        ⟨⟨false,12576250087732⟩,⟨false,12589029915917⟩⟩,
        ⟨⟨true,1125165739000⟩,⟨true,1122985262405⟩⟩,
        ⟨⟨false,105422856976⟩,⟨false,105719288232⟩⟩,
        ⟨⟨true,10273094391⟩,⟨true,10235645510⟩⟩, ⟨⟨false,1017505921⟩,⟨false,1022082873⟩⟩,
        ⟨⟨true,103461436⟩,⟨true,102911907⟩⟩, ⟨⟨false,10546870⟩,⟨false,10612292⟩⟩,
        ⟨⟨true,1100042⟩,⟨true,1092120⟩⟩, ⟨⟨false,113945⟩,⟨false,115112⟩⟩,
        ⟨⟨true,12260⟩,⟨true,11866⟩⟩, ⟨⟨false,1142⟩,⟨false,1451⟩⟩, ⟨⟨true,314⟩,⟨true,17⟩⟩], [
        ⟨⟨false,12629174099067⟩,⟨false,12641932280988⟩⟩,
        ⟨⟨true,1130307121257⟩,⟨true,1128124077596⟩⟩,
        ⟨⟨false,105933725677⟩,⟨false,106230861513⟩⟩,
        ⟨⟨true,10324882890⟩,⟨true,10287317938⟩⟩, ⟨⟨false,1022801803⟩,⟨false,1027395224⟩⟩,
        ⟨⟨true,104012063⟩,⟨true,103460378⟩⟩, ⟨⟨false,10604149⟩,⟨false,10669857⟩⟩,
        ⟨⟨true,1106096⟩,⟨true,1098146⟩⟩, ⟨⟨false,114586⟩,⟨false,115751⟩⟩,
        ⟨⟨true,12329⟩,⟨true,11932⟩⟩, ⟨⟨false,1149⟩,⟨false,1461⟩⟩, ⟨⟨true,314⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12923718742510⟩,⟨false,12936568721644⟩⟩, [
        ⟨⟨false,12870711935068⟩,⟨false,12883583863899⟩⟩,
        ⟨⟨true,1132047572551⟩,⟨true,1129847323009⟩⟩,
        ⟨⟨false,105587661125⟩,⟨false,105885010237⟩⟩,
        ⟨⟨true,10277193519⟩,⟨true,10239710549⟩⟩, ⟨⟨false,1017608508⟩,⟨false,1022186655⟩⟩,
        ⟨⟨true,103464134⟩,⟨true,102914528⟩⟩, ⟨⟨false,10546914⟩,⟨false,10612386⟩⟩,
        ⟨⟨true,1100074⟩,⟨true,1092104⟩⟩, ⟨⟨false,113929⟩,⟨false,115144⟩⟩,
        ⟨⟨true,12292⟩,⟨true,11850⟩⟩, ⟨⟨false,1126⟩,⟨false,1483⟩⟩, ⟨⟨true,346⟩,⟨true,1⟩⟩], [
        ⟨⟨false,12923718742510⟩,⟨false,12936568721644⟩⟩,
        ⟨⟨true,1137190995440⟩,⟨true,1134988180296⟩⟩,
        ⟨⟨false,106098581366⟩,⟨false,106396635180⟩⟩,
        ⟨⟨true,10328983350⟩,⟨true,10291384304⟩⟩, ⟨⟨false,1022904425⟩,⟨false,1027499040⟩⟩,
        ⟨⟨true,104014763⟩,⟨true,103463002⟩⟩, ⟨⟨false,10604193⟩,⟨false,10669951⟩⟩,
        ⟨⟨true,1106128⟩,⟨true,1098130⟩⟩, ⟨⟨false,114570⟩,⟨false,115783⟩⟩,
        ⟨⟨true,12361⟩,⟨true,11916⟩⟩, ⟨⟨false,1133⟩,⟨false,1493⟩⟩, ⟨⟨true,346⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13102503343238⟩,⟨false,13115382493830⟩⟩, [
        ⟨⟨false,13049487694301⟩,⟨false,13062388857481⟩⟩,
        ⟨⟨true,1133668578605⟩,⟨true,1131458072286⟩⟩,
        ⟨⟨false,105605175408⟩,⟨false,105902734875⟩⟩,
        ⟨⟨true,10277406962⟩,⟨true,10239920212⟩⟩, ⟨⟨false,1017611143⟩,⟨false,1022189392⟩⟩,
        ⟨⟨true,103464197⟩,⟨true,102914542⟩⟩, ⟨⟨false,10546898⟩,⟨false,10612418⟩⟩,
        ⟨⟨true,1100106⟩,⟨true,1092088⟩⟩, ⟨⟨false,113913⟩,⟨false,115176⟩⟩,
        ⟨⟨true,12324⟩,⟨true,11834⟩⟩, ⟨⟨false,1110⟩,⟨false,1515⟩⟩, ⟨⟨true,378⟩,⟨false,15⟩⟩], [
        ⟨⟨false,13102503343238⟩,⟨false,13115382493830⟩⟩,
        ⟨⟨true,1138812107275⟩,⟨true,1136599035352⟩⟩,
        ⟨⟨false,106116096984⟩,⟨false,106414361165⟩⟩,
        ⟨⟨true,10329196811⟩,⟨true,10291593986⟩⟩, ⟨⟨false,1022907060⟩,⟨false,1027501777⟩⟩,
        ⟨⟨true,104014826⟩,⟨true,103463016⟩⟩, ⟨⟨false,10604177⟩,⟨false,10669983⟩⟩,
        ⟨⟨true,1106160⟩,⟨true,1098114⟩⟩, ⟨⟨false,114554⟩,⟨false,115815⟩⟩,
        ⟨⟨true,12393⟩,⟨true,11900⟩⟩, ⟨⟨false,1117⟩,⟨false,1525⟩⟩, ⟨⟨true,378⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13210127103055⟩,⟨false,13223022813741⟩⟩, [
        ⟨⟨false,13157108992106⟩,⟨false,13170026741148⟩⟩,
        ⟨⟨true,1133097304532⟩,⟨true,1130880813999⟩⟩,
        ⟨⟨false,105610037855⟩,⟨false,105907668745⟩⟩,
        ⟨⟨true,10277360397⟩,⟨true,10239872639⟩⟩, ⟨⟨false,1017611605⟩,⟨false,1022189912⟩⟩,
        ⟨⟨true,103464212⟩,⟨true,102914509⟩⟩, ⟨⟨false,10546882⟩,⟨false,10612450⟩⟩,
        ⟨⟨true,1100123⟩,⟨true,1092057⟩⟩, ⟨⟨false,113897⟩,⟨false,115208⟩⟩,
        ⟨⟨true,12341⟩,⟨true,11803⟩⟩, ⟨⟨false,1094⟩,⟨false,1547⟩⟩, ⟨⟨true,395⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13210127103055⟩,⟨false,13223022813741⟩⟩,
        ⟨⟨true,1138240809559⟩,⟨true,1136021753641⟩⟩,
        ⟨⟨false,106120959674⟩,⟨false,106419295278⟩⟩,
        ⟨⟨true,10329150243⟩,⟨true,10291546410⟩⟩, ⟨⟨false,1022907522⟩,⟨false,1027502297⟩⟩,
        ⟨⟨true,104014841⟩,⟨true,103462983⟩⟩, ⟨⟨false,10604161⟩,⟨false,10670015⟩⟩,
        ⟨⟨true,1106177⟩,⟨true,1098083⟩⟩, ⟨⟨false,114538⟩,⟨false,115847⟩⟩,
        ⟨⟨true,12410⟩,⟨true,11869⟩⟩, ⟨⟨false,1101⟩,⟨false,1557⟩⟩, ⟨⟨true,395⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13274377991643⟩,⟨false,13287293752705⟩⟩, [
        ⟨⟨false,13221346716032⟩,⟨false,13234284583152⟩⟩,
        ⟨⟨true,1131828102505⟩,⟨true,1129607586539⟩⟩,
        ⟨⟨false,105636222053⟩,⟨false,105934001554⟩⟩,
        ⟨⟨true,10276798608⟩,⟨true,10239306099⟩⟩, ⟨⟨false,1017624061⟩,⟨false,1022202547⟩⟩,
        ⟨⟨true,103463949⟩,⟨true,102914196⟩⟩, ⟨⟨false,10546868⟩,⟨false,10612484⟩⟩,
        ⟨⟨true,1100139⟩,⟨true,1092025⟩⟩, ⟨⟨false,113881⟩,⟨false,115240⟩⟩,
        ⟨⟨true,12357⟩,⟨true,11771⟩⟩, ⟨⟨false,1078⟩,⟨false,1579⟩⟩, ⟨⟨true,411⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13274377991643⟩,⟨false,13287293752705⟩⟩,
        ⟨⟨true,1136971325037⟩,⟨true,1134748244444⟩⟩,
        ⟨⟨false,106147150148⟩,⟨false,106445634360⟩⟩,
        ⟨⟨true,10328588312⟩,⟨true,10290979728⟩⟩, ⟨⟨false,1022919983⟩,⟨false,1027514935⟩⟩,
        ⟨⟨true,104014578⟩,⟨true,103462669⟩⟩, ⟨⟨false,10604147⟩,⟨false,10670049⟩⟩,
        ⟨⟨true,1106193⟩,⟨true,1098051⟩⟩, ⟨⟨false,114522⟩,⟨false,115879⟩⟩,
        ⟨⟨true,12426⟩,⟨true,11837⟩⟩, ⟨⟨false,1085⟩,⟨false,1589⟩⟩, ⟨⟨true,411⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13312421315535⟩,⟨false,13325355134402⟩⟩, [
        ⟨⟨false,13259367279015⟩,⟨false,13272323273865⟩⟩,
        ⟨⟨true,1130524592608⟩,⟨true,1128301251838⟩⟩,
        ⟨⟨false,105681571585⟩,⟨false,105979527124⟩⟩,
        ⟨⟨true,10275198002⟩,⟨true,10237696684⟩⟩, ⟨⟨false,1017681317⟩,⟨false,1022260256⟩⟩,
        ⟨⟨true,103461896⟩,⟨true,102912076⟩⟩, ⟨⟨false,10546921⟩,⟨false,10612586⟩⟩,
        ⟨⟨true,1100155⟩,⟨true,1091993⟩⟩, ⟨⟨false,113865⟩,⟨false,115272⟩⟩,
        ⟨⟨true,12373⟩,⟨true,11739⟩⟩, ⟨⟨false,1062⟩,⟨false,1611⟩⟩, ⟨⟨true,427⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13312421315535⟩,⟨false,13325355134402⟩⟩,
        ⟨⟨true,1135667011859⟩,⟨true,1133441107500⟩⟩,
        ⟨⟨false,106192528424⟩,⟨false,106491188684⟩⟩,
        ⟨⟨true,10326986665⟩,⟨true,10289369266⟩⟩, ⟨⟨false,1022977278⟩,⟨false,1027572683⟩⟩,
        ⟨⟨true,104012524⟩,⟨true,103460548⟩⟩, ⟨⟨false,10604200⟩,⟨false,10670151⟩⟩,
        ⟨⟨true,1106209⟩,⟨true,1098019⟩⟩, ⟨⟨false,114506⟩,⟨false,115911⟩⟩,
        ⟨⟨true,12442⟩,⟨true,11805⟩⟩, ⟨⟨false,1069⟩,⟨false,1621⟩⟩, ⟨⟨true,427⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13334762495559⟩,⟨false,13347710650184⟩⟩, [
        ⟨⟨false,13281681512985⟩,⟨false,13294651898876⟩⟩,
        ⟨⟨true,1129433717061⟩,⟨true,1127208351591⟩⟩,
        ⟨⟨false,105735289630⟩,⟨false,106033416021⟩⟩,
        ⟨⟨true,10272533386⟩,⟨true,10235020209⟩⟩, ⟨⟨false,1017814426⟩,⟨false,1022394161⟩⟩,
        ⟨⟨true,103455223⟩,⟨true,102905307⟩⟩, ⟨⟨false,10547237⟩,⟨false,10612950⟩⟩,
        ⟨⟨true,1100163⟩,⟨true,1091953⟩⟩, ⟨⟨false,113849⟩,⟨false,115304⟩⟩,
        ⟨⟨true,12389⟩,⟨true,11707⟩⟩, ⟨⟨false,1046⟩,⟨false,1643⟩⟩, ⟨⟨true,443⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13334762495559⟩,⟨false,13347710650184⟩⟩,
        ⟨⟨true,1134574799753⟩,⟨true,1132346871587⟩⟩,
        ⟨⟨false,106246313249⟩,⟨false,106545144397⟩⟩,
        ⟨⟨true,10324318686⟩,⟨true,10286689423⟩⟩, ⟨⟨false,1023110556⟩,⟨false,1027706758⟩⟩,
        ⟨⟨true,104005841⟩,⟨true,103453772⟩⟩, ⟨⟨false,10604516⟩,⟨false,10670516⟩⟩,
        ⟨⟨true,1106217⟩,⟨true,1097979⟩⟩, ⟨⟨false,114490⟩,⟨false,115943⟩⟩,
        ⟨⟨true,12458⟩,⟨true,11773⟩⟩, ⟨⟨false,1053⟩,⟨false,1653⟩⟩, ⟨⟨true,443⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13347775036152⟩,⟨false,13360733771217⟩⟩, [
        ⟨⟨false,13294667621569⟩,⟨false,13307648624901⟩⟩,
        ⟨⟨true,1128608262195⟩,⟨true,1126381419414⟩⟩,
        ⟨⟨false,105787986697⟩,⟨false,106086263915⟩⟩,
        ⟨⟨true,10269154448⟩,⟨true,10231627991⟩⟩, ⟨⟨false,1018032013⟩,⟨false,1022612865⟩⟩,
        ⟨⟨true,103441172⟩,⟨true,102891126⟩⟩, ⟨⟨false,10548125⟩,⟨false,10613896⟩⟩,
        ⟨⟨true,1100127⟩,⟨true,1091868⟩⟩, ⟨⟨false,113833⟩,⟨false,115336⟩⟩,
        ⟨⟨true,12405⟩,⟨true,11675⟩⟩, ⟨⟨false,1030⟩,⟨false,1675⟩⟩, ⟨⟨true,459⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13347775036152⟩,⟨false,13360733771217⟩⟩,
        ⟨⟨true,1133747650028⟩,⟨true,1131518245168⟩⟩,
        ⟨⟨false,106299119465⟩,⟨false,106598101519⟩⟩,
        ⟨⟨true,10320932689⟩,⟨true,10283290135⟩⟩, ⟨⟨false,1023328606⟩,⟨false,1027925918⟩⟩,
        ⟨⟨true,103991762⟩,⟨true,103439560⟩⟩, ⟨⟨false,10605408⟩,⟨false,10671463⟩⟩,
        ⟨⟨true,1106181⟩,⟨true,1097894⟩⟩, ⟨⟨false,114474⟩,⟨false,115975⟩⟩,
        ⟨⟨true,12474⟩,⟨true,11741⟩⟩, ⟨⟨false,1037⟩,⟨false,1685⟩⟩, ⟨⟨true,459⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13355292068534⟩,⟨false,13368258237432⟩⟩, [
        ⟨⟨false,13302161527938⟩,⟨false,13315149986294⟩⟩,
        ⟨⟨true,1128021368388⟩,⟨true,1125793449901⟩⟩,
        ⟨⟨false,105834082854⟩,⟨false,106132485604⟩⟩,
        ⟨⟨true,10265523432⟩,⟨true,10227983701⟩⟩, ⟨⟨false,1018318853⟩,⟨false,1022901042⟩⟩,
        ⟨⟨true,103418467⟩,⟨true,102868250⟩⟩, ⟨⟨false,10549907⟩,⟨false,10615740⟩⟩,
        ⟨⟨true,1100007⟩,⟨true,1091699⟩⟩, ⟨⟨false,113819⟩,⟨false,115370⟩⟩,
        ⟨⟨true,12421⟩,⟨true,11643⟩⟩, ⟨⟨false,1014⟩,⟨false,1707⟩⟩, ⟨⟨true,475⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13355292068534⟩,⟨false,13368258237432⟩⟩,
        ⟨⟨true,1133158934512⟩,⟨true,1130928454008⟩⟩,
        ⟨⟨false,106345359532⟩,⟨false,106644467260⟩⟩,
        ⟨⟨true,10317290269⟩,⟨true,10279634423⟩⟩, ⟨⟨false,1023616353⟩,⟨false,1028215005⟩⟩,
        ⟨⟨true,103968985⟩,⟨true,103416614⟩⟩, ⟨⟨false,10607195⟩,⟨false,10673310⟩⟩,
        ⟨⟨true,1106061⟩,⟨true,1097725⟩⟩, ⟨⟨false,114460⟩,⟨false,116009⟩⟩,
        ⟨⟨true,12490⟩,⟨true,11709⟩⟩, ⟨⟨false,1021⟩,⟨false,1717⟩⟩, ⟨⟨true,475⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13359598911912⟩,⟨false,13372570116307⟩⟩, [
        ⟨⟨false,13306449661088⟩,⟨false,13319443164830⟩⟩,
        ⟨⟨true,1127621963791⟩,⟨true,1125393276173⟩⟩,
        ⟨⟨false,105871361237⟩,⟨false,106169864441⟩⟩,
        ⟨⟨true,10262036908⟩,⟨true,10224484869⟩⟩, ⟨⟨false,1018645607⟩,⟨false,1023229243⟩⟩,
        ⟨⟨true,103387798⟩,⟨true,102837380⟩⟩, ⟨⟨false,10552771⟩,⟨false,10618670⟩⟩,
        ⟨⟨true,1099759⟩,⟨true,1091402⟩⟩, ⟨⟨false,113822⟩,⟨false,115421⟩⟩,
        ⟨⟨true,12437⟩,⟨true,11611⟩⟩, ⟨⟨false,998⟩,⟨false,1739⟩⟩, ⟨⟨true,491⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13359598911912⟩,⟨false,13372570116307⟩⟩,
        ⟨⟨true,1132757779941⟩,⟨true,1130526529874⟩⟩,
        ⟨⟨false,106382801929⟩,⟨false,106682010286⟩⟩,
        ⟨⟨true,10313788344⟩,⟨true,10276120157⟩⟩, ⟨⟨false,1023944557⟩,⟨false,1028544660⟩⟩,
        ⟨⟨true,103938183⟩,⟨true,103385607⟩⟩, ⟨⟨false,10610072⟩,⟨false,10676253⟩⟩,
        ⟨⟨true,1105812⟩,⟨true,1097425⟩⟩, ⟨⟨false,114463⟩,⟨false,116060⟩⟩,
        ⟨⟨true,12506⟩,⟨true,11677⟩⟩, ⟨⟨false,1005⟩,⟨false,1749⟩⟩, ⟨⟨true,491⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13362046284371⟩,⟨false,13375020802162⟩⟩, [
        ⟨⟨false,13308882748034⟩,⟨false,13321879567947⟩⟩,
        ⟨⟨true,1127359090927⟩,⟨true,1125129864825⟩⟩,
        ⟨⟨false,105899806438⟩,⟨false,106198387790⟩⟩,
        ⟨⟨true,10258954128⟩,⟨true,10221391324⟩⟩, ⟨⟨false,1018980215⟩,⟨false,1023565302⟩⟩,
        ⟨⟨true,103351440⟩,⟨true,102800795⟩⟩, ⟨⟨false,10556708⟩,⟨false,10622679⟩⟩,
        ⟨⟨true,1099352⟩,⟨true,1090943⟩⟩, ⟨⟨false,113845⟩,⟨false,115493⟩⟩,
        ⟨⟨true,12453⟩,⟨true,11579⟩⟩, ⟨⟨false,982⟩,⟨false,1771⟩⟩, ⟨⟨true,507⟩,⟨false,270⟩⟩], [
        ⟨⟨false,13362046284371⟩,⟨false,13375020802162⟩⟩,
        ⟨⟨true,1132493358826⟩,⟨true,1130261569483⟩⟩,
        ⟨⟨false,106411415192⟩,⟨false,106710701903⟩⟩,
        ⟨⟨true,10310687290⟩,⟨true,10273008305⟩⟩, ⟨⟨false,1024281153⟩,⟨false,1028882711⟩⟩,
        ⟨⟨true,103901612⟩,⟨true,103348805⟩⟩, ⟨⟨false,10614033⟩,⟨false,10680284⟩⟩,
        ⟨⟨true,1105401⟩,⟨true,1096964⟩⟩, ⟨⟨false,114487⟩,⟨false,116132⟩⟩,
        ⟨⟨true,12522⟩,⟨true,11645⟩⟩, ⟨⟨false,989⟩,⟨false,1781⟩⟩, ⟨⟨true,507⟩,⟨false,270⟩⟩,
        ⟨⟨true,253⟩,⟨false,519⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1020975082935⟩,⟨false,1030792151040⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1020975082935⟩,⟨false,1030792151040⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z108B0
