import Discharge.CalEarly.P3Z92D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z92B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z92D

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

private def midA : Iv := ⟨⟨false,22709349871889⟩,⟨false,22711389063962⟩⟩
private def halfA : Iv := ⟨⟨false,4015853406291⟩,⟨false,4015916762103⟩⟩
private def midB : Iv := ⟨⟨false,30748629253298⟩,⟨false,30749680527241⟩⟩
private def halfB : Iv := ⟨⟨false,4022374701175⟩,⟨false,4023425975118⟩⟩
private def midDiff : Iv := ⟨⟨true,8039279381412⟩,⟨true,8038291463276⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141337723876⟩,⟨true,4141280239518⟩⟩,
    ⟨⟨false,132059094747⟩,⟨false,132060022837⟩⟩, ⟨⟨false,1180837646⟩,⟨false,1180928556⟩⟩,
    ⟨⟨true,13612316⟩,⟨true,13612183⟩⟩, ⟨⟨true,1048872⟩,⟨true,1048780⟩⟩,
    ⟨⟨false,10885⟩,⟨false,10889⟩⟩, ⟨⟨false,1365⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141282623694⟩,⟨false,4141335375545⟩⟩,
    ⟨⟨false,127645724141⟩,⟨false,127681748768⟩⟩, ⟨⟨false,1378822543⟩,⟨false,1379495052⟩⟩,
    ⟨⟨true,11030679⟩,⟨true,11017849⟩⟩, ⟨⟨true,1166833⟩,⟨true,1165545⟩⟩,
    ⟨⟨false,3918⟩,⟨false,3942⟩⟩, ⟨⟨false,1679⟩,⟨false,1688⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1846976315175⟩,⟨false,1847585143535⟩⟩, [
        ⟨⟨false,1835380325454⟩,⟨false,1835995549254⟩⟩,
        ⟨⟨true,205922004970⟩,⟨true,205749907863⟩⟩,
        ⟨⟨false,23096718928⟩,⟨false,23127848810⟩⟩, ⟨⟨true,2601142575⟩,⟨true,2596289033⟩⟩,
        ⟨⟨false,292241587⟩,⟨false,292943386⟩⟩, ⟨⟨true,33035989⟩,⟨true,32938995⟩⟩,
        ⟨⟨false,3717484⟩,⟨false,3730512⟩⟩, ⟨⟨true,421826⟩,⟨true,420084⟩⟩,
        ⟨⟨false,47517⟩,⟨false,47773⟩⟩, ⟨⟨true,5436⟩,⟨true,5365⟩⟩,
        ⟨⟨false,585⟩,⟨false,639⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1846976315175⟩,⟨false,1847585143535⟩⟩,
        ⟨⟨true,207225475359⟩,⟨true,207053416752⟩⟩,
        ⟨⟨false,23243444714⟩,⟨false,23274648326⟩⟩, ⟨⟨true,2617697681⟩,⟨true,2612826858⟩⟩,
        ⟨⟨false,294108061⟩,⟨false,294812844⟩⟩, ⟨⟨true,33247373⟩,⟨true,33149919⟩⟩,
        ⟨⟨false,3741351⟩,⟨false,3754448⟩⟩, ⟨⟨true,424538⟩,⟨true,422788⟩⟩,
        ⟨⟨false,47825⟩,⟨false,48080⟩⟩, ⟨⟨true,5471⟩,⟨true,5397⟩⟩,
        ⟨⟨false,588⟩,⟨false,643⟩⟩, ⟨⟨true,94⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3190034151663⟩,⟨false,3191034589210⟩⟩, [
        ⟨⟨false,3172040544672⟩,⟨false,3173051947044⟩⟩,
        ⟨⟨true,336466108639⟩,⟨true,336180308508⟩⟩,
        ⟨⟨false,35847356546⟩,⟨false,35897106644⟩⟩, ⟨⟨true,3852457666⟩,⟨true,3845028844⟩⟩,
        ⟨⟨false,414756533⟩,⟨false,415786423⟩⟩, ⟨⟨true,45117086⟩,⟨true,44980242⟩⟩,
        ⟨⟨false,4902989⟩,⟨false,4920728⟩⟩, ⟨⟨true,539299⟩,⟨true,536985⟩⟩,
        ⟨⟨false,59045⟩,⟨false,59404⟩⟩, ⟨⟨true,6609⟩,⟨true,6484⟩⟩,
        ⟨⟨false,674⟩,⟨false,777⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3190034151663⟩,⟨false,3191034589210⟩⟩,
        ⟨⟨true,338396067691⟩,⟨true,338110375816⟩⟩,
        ⟨⟨false,36055554993⟩,⟨false,36105409848⟩⟩, ⟨⟨true,3875061451⟩,⟨true,3867608496⟩⟩,
        ⟨⟨false,417217858⟩,⟨false,418251791⟩⟩, ⟨⟨true,45387278⟩,⟨true,45249829⟩⟩,
        ⟨⟨false,4932648⟩,⟨false,4950479⟩⟩, ⟨⟨true,542588⟩,⟨true,540263⟩⟩,
        ⟨⟨false,59410⟩,⟨false,59767⟩⟩, ⟨⟨true,6652⟩,⟨true,6521⟩⟩,
        ⟨⟨false,677⟩,⟨false,782⟩⟩, ⟨⟨true,130⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4158556390707⟩,⟨false,4159802418865⟩⟩, [
        ⟨⟨false,4137220725872⟩,⟨false,4138480795396⟩⟩,
        ⟨⟨true,416637829827⟩,⟨true,416277233989⟩⟩,
        ⟨⟨false,42511321877⟩,⟨false,42571920354⟩⟩, ⟨⟨true,4409590914⟩,⟨true,4400861350⟩⟩,
        ⟨⟨false,461232802⟩,⟨false,462405437⟩⟩, ⟨⟨true,49027579⟩,⟨true,48875825⟩⟩,
        ⟨⟨false,5230274⟩,⟨false,5249549⟩⟩, ⟨⟨true,567027⟩,⟨true,564534⟩⟩,
        ⟨⟨false,61350⟩,⟨false,61767⟩⟩, ⟨⟨true,6832⟩,⟨true,6656⟩⟩,
        ⟨⟨false,666⟩,⟨false,818⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4158556390707⟩,⟨false,4159802418865⟩⟩,
        ⟨⟨true,418846489885⟩,⟨true,418486059774⟩⟩,
        ⟨⟨false,42742829050⟩,⟨false,42803544539⟩⟩, ⟨⟨true,4434150921⟩,⟨true,4425394732⟩⟩,
        ⟨⟨false,463858281⟩,⟨false,465035288⟩⟩, ⟨⟨true,49311632⟩,⟨true,49159236⟩⟩,
        ⟨⟨false,5261100⟩,⟨false,5280470⟩⟩, ⟨⟨true,570412⟩,⟨true,567910⟩⟩,
        ⟨⟨false,61721⟩,⟨false,62140⟩⟩, ⟨⟨true,6877⟩,⟨true,6694⟩⟩,
        ⟨⟨false,670⟩,⟨false,823⟩⟩, ⟨⟨true,162⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4851193844637⟩,⟨false,4852589213647⟩⟩, [
        ⟨⟨false,4828234727155⟩,⟨false,4829646083663⟩⟩,
        ⟨⟨true,463899705679⟩,⟨true,463489988841⟩⟩,
        ⟨⟨false,45749365213⟩,⟨false,45816075383⟩⟩, ⟨⟨true,4633114295⟩,⟨true,4623769407⟩⟩,
        ⟨⟨false,476633874⟩,⟨false,477862898⟩⟩, ⟨⟨true,50100357⟩,⟨true,49943675⟩⟩,
        ⟨⟨false,5304553⟩,⟨false,5324277⟩⟩, ⟨⟨true,572268⟩,⟨true,569698⟩⟩,
        ⟨⟨false,61689⟩,⟨false,62158⟩⟩, ⟨⟨true,6881⟩,⟨true,6657⟩⟩,
        ⟨⟨false,650⟩,⟨false,850⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4851193844637⟩,⟨false,4852589213647⟩⟩,
        ⟨⟨true,466220089483⟩,⟨true,465810574229⟩⟩,
        ⟨⟨false,45988594080⟩,⟨false,46055425758⟩⟩, ⟨⟨true,4658210514⟩,⟨true,4648838191⟩⟩,
        ⟨⟨false,479296602⟩,⟨false,480530093⟩⟩, ⟨⟨true,50387018⟩,⟨true,50229687⟩⟩,
        ⟨⟨false,5335561⟩,⟨false,5355381⟩⟩, ⟨⟨true,575668⟩,⟨true,573088⟩⟩,
        ⟨⟨false,62062⟩,⟨false,62532⟩⟩, ⟨⟨true,6926⟩,⟨true,6695⟩⟩,
        ⟨⟨false,654⟩,⟨false,855⟩⟩, ⟨⟨true,194⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5342422664558⟩,⟨false,5343905324127⟩⟩, [
        ⟨⟨false,5318752826133⟩,⟨false,5320252613413⟩⟩,
        ⟨⟨true,490219741272⟩,⟨true,489777747685⟩⟩,
        ⟨⟨false,47166974371⟩,⟨false,47236965493⟩⟩, ⟨⟨true,4710289763⟩,⟨true,4700680245⟩⟩,
        ⟨⟨false,480831012⟩,⟨false,482079401⟩⟩, ⟨⟨true,50332045⟩,⟨true,50173988⟩⟩,
        ⟨⟨false,5317245⟩,⟨false,5337091⟩⟩, ⟨⟨true,573001⟩,⟨true,570380⟩⟩,
        ⟨⟨false,61704⟩,⟨false,62221⟩⟩, ⟨⟨true,6913⟩,⟨true,6641⟩⟩,
        ⟨⟨false,634⟩,⟨false,882⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5342422664558⟩,⟨false,5343905324127⟩⟩,
        ⟨⟨true,492578666527⟩,⟨true,492136892474⟩⟩,
        ⟨⟨false,47408307490⟩,⟨false,47478421618⟩⟩, ⟨⟨true,4735501680⟩,⟨true,4725864505⟩⟩,
        ⟨⟨false,483500113⟩,⟨false,484752987⟩⟩, ⟨⟨true,50619063⟩,⟨true,50460354⟩⟩,
        ⟨⟨false,5348272⟩,⟨false,5368216⟩⟩, ⟨⟨true,576402⟩,⟨true,573770⟩⟩,
        ⟨⟨false,62077⟩,⟨false,62595⟩⟩, ⟨⟨true,6958⟩,⟨true,6679⟩⟩,
        ⟨⟨false,638⟩,⟨false,887⟩⟩, ⟨⟨true,226⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5687918801772⟩,⟨false,5689449772715⟩⟩, [
        ⟨⟨false,5663985286756⟩,⟨false,5665533984740⟩⟩,
        ⟨⟨true,503632844888⟩,⟨true,503169569811⟩⟩,
        ⟨⟨false,47692702740⟩,⟨false,47764324657⟩⟩, ⟨⟨true,4731262336⟩,⟨true,4721555086⟩⟩,
        ⟨⟨false,481668771⟩,⟨false,482922485⟩⟩, ⟨⟨true,50366290⟩,⟨true,50207930⟩⟩,
        ⟨⟨false,5318611⟩,⟨false,5338515⟩⟩, ⟨⟨true,573084⟩,⟨true,570413⟩⟩,
        ⟨⟨false,61688⟩,⟨false,62253⟩⟩, ⟨⟨true,6945⟩,⟨true,6625⟩⟩,
        ⟨⟨false,618⟩,⟨false,914⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5687918801772⟩,⟨false,5689449772715⟩⟩,
        ⟨⟨true,506002232800⟩,⟨true,505539184134⟩⟩,
        ⟨⟨false,47934456028⟩,⟨false,48006201379⟩⟩, ⟨⟨true,4756491329⟩,⟨true,4746756377⟩⟩,
        ⟨⟨false,484338567⟩,⟨false,485596774⟩⟩, ⟨⟨true,50653339⟩,⟨true,50494325⟩⟩,
        ⟨⟨false,5349639⟩,⟨false,5369643⟩⟩, ⟨⟨true,576485⟩,⟨true,573803⟩⟩,
        ⟨⟨false,62061⟩,⟨false,62627⟩⟩, ⟨⟨true,6990⟩,⟨true,6663⟩⟩,
        ⟨⟨false,622⟩,⟨false,919⟩⟩, ⟨⟨true,258⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5928900490881⟩,⟨false,5930456044981⟩⟩, [
        ⟨⟨false,5904895533263⟩,⟨false,5906469073489⟩⟩,
        ⟨⟨true,509409797037⟩,⟨true,508932400037⟩⟩,
        ⟨⟨false,47834955870⟩,⟨false,47907276612⟩⟩, ⟨⟨true,4734900296⟩,⟨true,4725165971⟩⟩,
        ⟨⟨false,481762651⟩,⟨false,483017357⟩⟩, ⟨⟨true,50368834⟩,⟨true,50210401⟩⟩,
        ⟨⟨false,5318654⟩,⟨false,5338607⟩⟩, ⟨⟨true,573116⟩,⟨true,570397⟩⟩,
        ⟨⟨false,61672⟩,⟨false,62285⟩⟩, ⟨⟨true,6977⟩,⟨true,6609⟩⟩,
        ⟨⟨false,602⟩,⟨false,946⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5928900490881⟩,⟨false,5930456044981⟩⟩,
        ⟨⟨true,511780996672⟩,⟨true,511303827671⟩⟩,
        ⟨⟨false,48076756308⟩,⟨false,48149200577⟩⟩, ⟨⟨true,4760130550⟩,⟨true,4750368512⟩⟩,
        ⟨⟨false,484432482⟩,⟨false,485691679⟩⟩, ⟨⟨true,50655883⟩,⟨true,50496796⟩⟩,
        ⟨⟨false,5349682⟩,⟨false,5369735⟩⟩, ⟨⟨true,576517⟩,⟨true,573787⟩⟩,
        ⟨⟨false,62045⟩,⟨false,62659⟩⟩, ⟨⟨true,7022⟩,⟨true,6647⟩⟩,
        ⟨⟨false,606⟩,⟨false,951⟩⟩, ⟨⟨true,290⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6095589276165⟩,⟨false,6097155538402⟩⟩, [
        ⟨⟨false,6071575977736⟩,⟨false,6073160287392⟩⟩,
        ⟨⟨true,510916593251⟩,⟨true,510429740079⟩⟩,
        ⟨⟨false,47851478041⟩,⟨false,47923993827⟩⟩, ⟨⟨true,4735105687⟩,⟨true,4725367791⟩⟩,
        ⟨⟨false,481765247⟩,⟨false,483020050⟩⟩, ⟨⟨true,50368897⟩,⟨true,50210416⟩⟩,
        ⟨⟨false,5318638⟩,⟨false,5338639⟩⟩, ⟨⟨true,573148⟩,⟨true,570381⟩⟩,
        ⟨⟨false,61656⟩,⟨false,62317⟩⟩, ⟨⟨true,7009⟩,⟨true,6593⟩⟩,
        ⟨⟨false,586⟩,⟨false,978⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6095589276165⟩,⟨false,6097155538402⟩⟩,
        ⟨⟨true,513287894681⟩,⟨true,512801269530⟩⟩,
        ⟨⟨false,48093279793⟩,⟨false,48165919119⟩⟩, ⟨⟨true,4760335957⟩,⟨true,4750570351⟩⟩,
        ⟨⟨false,484435078⟩,⟨false,485694372⟩⟩, ⟨⟨true,50655946⟩,⟨true,50496811⟩⟩,
        ⟨⟨false,5349666⟩,⟨false,5369767⟩⟩, ⟨⟨true,576549⟩,⟨true,573771⟩⟩,
        ⟨⟨false,62029⟩,⟨false,62691⟩⟩, ⟨⟨true,7054⟩,⟨true,6631⟩⟩,
        ⟨⟨false,590⟩,⟨false,983⟩⟩, ⟨⟨true,322⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6209930305422⟩,⟨false,6211503870464⟩⟩, [
        ⟨⟨false,6185913870536⟩,⟨false,6187505513831⟩⟩,
        ⟨⟨true,510234441235⟩,⟨true,509741173994⟩⟩,
        ⟨⟨false,47857677016⟩,⟨false,47930278691⟩⟩, ⟨⟨true,4735042102⟩,⟨true,4725302910⟩⟩,
        ⟨⟨false,481765929⟩,⟨false,483020790⟩⟩, ⟨⟨true,50368910⟩,⟨true,50210381⟩⟩,
        ⟨⟨false,5318622⟩,⟨false,5338671⟩⟩, ⟨⟨true,573165⟩,⟨true,570350⟩⟩,
        ⟨⟨false,61640⟩,⟨false,62349⟩⟩, ⟨⟨true,7026⟩,⟨true,6562⟩⟩,
        ⟨⟨false,570⟩,⟨false,1010⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6209930305422⟩,⟨false,6211503870464⟩⟩,
        ⟨⟨true,512605710403⟩,⟨true,512112671478⟩⟩,
        ⟨⟨false,48099479120⟩,⟨false,48172204337⟩⟩, ⟨⟨true,4760272369⟩,⟨true,4750505465⟩⟩,
        ⟨⟨false,484435760⟩,⟨false,485695112⟩⟩, ⟨⟨true,50655959⟩,⟨true,50496776⟩⟩,
        ⟨⟨false,5349650⟩,⟨false,5369799⟩⟩, ⟨⟨true,576566⟩,⟨true,573740⟩⟩,
        ⟨⟨false,62013⟩,⟨false,62723⟩⟩, ⟨⟨true,7071⟩,⟨true,6600⟩⟩,
        ⟨⟨false,574⟩,⟨false,1015⟩⟩, ⟨⟨true,339⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6287710687293⟩,⟨false,6289292500926⟩⟩, [
        ⟨⟨false,6263676219716⟩,⟨false,6265276196544⟩⟩,
        ⟨⟨true,508598395984⟩,⟨true,508100716149⟩⟩,
        ⟨⟨false,47893564162⟩,⟨false,47966342763⟩⟩, ⟨⟨true,4734224768⟩,⟨true,4724479413⟩⟩,
        ⟨⟨false,481785156⟩,⟨false,483040237⟩⟩, ⟨⟨true,50368468⟩,⟨true,50209888⟩⟩,
        ⟨⟨false,5318612⟩,⟨false,5338709⟩⟩, ⟨⟨true,573181⟩,⟨true,570318⟩⟩,
        ⟨⟨false,61624⟩,⟨false,62381⟩⟩, ⟨⟨true,7042⟩,⟨true,6530⟩⟩,
        ⟨⟨false,554⟩,⟨false,1042⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6287710687293⟩,⟨false,6289292500926⟩⟩,
        ⟨⟨true,510969254331⟩,⟨true,510471803928⟩⟩,
        ⟨⟨false,48135375938⟩,⟨false,48208278078⟩⟩, ⟨⟨true,4759454803⟩,⟨true,4749681734⟩⟩,
        ⟨⟨false,484454991⟩,⟨false,485714567⟩⟩, ⟨⟨true,50655517⟩,⟨true,50496283⟩⟩,
        ⟨⟨false,5349640⟩,⟨false,5369837⟩⟩, ⟨⟨true,576582⟩,⟨true,573708⟩⟩,
        ⟨⟨false,61997⟩,⟨false,62755⟩⟩, ⟨⟨true,7087⟩,⟨true,6568⟩⟩,
        ⟨⟨false,558⟩,⟨false,1047⟩⟩, ⟨⟨true,355⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6340181703437⟩,⟨false,6341771311243⟩⟩, [
        ⟨⟨false,6316112307502⟩,⟨false,6317720176974⟩⟩,
        ⟨⟨true,506701341737⟩,⟨true,506200590882⟩⟩,
        ⟨⟨false,47963192246⟩,⟨false,48036182144⟩⟩, ⟨⟨true,4731633146⟩,⟨true,4721876258⟩⟩,
        ⟨⟨false,481882899⟩,⟨false,483138603⟩⟩, ⟨⟨true,50364756⟩,⟨true,50206103⟩⟩,
        ⟨⟨false,5318733⟩,⟨false,5338878⟩⟩, ⟨⟨true,573197⟩,⟨true,570286⟩⟩,
        ⟨⟨false,61608⟩,⟨false,62413⟩⟩, ⟨⟨true,7058⟩,⟨true,6498⟩⟩,
        ⟨⟨false,538⟩,⟨false,1074⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6340181703437⟩,⟨false,6341771311243⟩⟩,
        ⟨⟨true,509070900017⟩,⟨true,508570380404⟩⟩,
        ⟨⟨false,48205053073⟩,⟨false,48278166495⟩⟩, ⟨⟨true,4756861309⟩,⟨true,4747076698⟩⟩,
        ⟨⟨false,484552806⟩,⟨false,485813003⟩⟩, ⟨⟨true,50651802⟩,⟨true,50492495⟩⟩,
        ⟨⟨false,5349761⟩,⟨false,5370006⟩⟩, ⟨⟨true,576598⟩,⟨true,573676⟩⟩,
        ⟨⟨false,61981⟩,⟨false,62787⟩⟩, ⟨⟨true,7103⟩,⟨true,6536⟩⟩,
        ⟨⟨false,542⟩,⟨false,1079⟩⟩, ⟨⟨true,371⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6375285194342⟩,⟨false,6376881519089⟩⟩, [
        ⟨⟨false,6351169054935⟩,⟨false,6352783732186⟩⟩,
        ⟨⟨true,504900001747⟩,⟨true,504397092039⟩⟩,
        ⟨⟨false,48056420197⟩,⟨false,48129618561⟩⟩, ⟨⟨true,4726773407⟩,⟨true,4717000886⟩⟩,
        ⟨⟨false,482137991⟩,⟨false,483394804⟩⟩, ⟨⟨true,50351294⟩,⟨true,50192526⟩⟩,
        ⟨⟨false,5319428⟩,⟨false,5339623⟩⟩, ⟨⟨true,573182⟩,⟨true,570223⟩⟩,
        ⟨⟨false,61592⟩,⟨false,62445⟩⟩, ⟨⟨true,7074⟩,⟨true,6466⟩⟩,
        ⟨⟨false,522⟩,⟨false,1106⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6375285194342⟩,⟨false,6376881519089⟩⟩,
        ⟨⟨true,507267123512⟩,⟨true,506764447147⟩⟩,
        ⟨⟨false,48298408934⟩,⟨false,48371730828⟩⟩, ⟨⟨true,4751994808⟩,⟨true,4742194560⟩⟩,
        ⟨⟨false,484808256⟩,⟨false,486069566⟩⟩, ⟨⟨true,50638321⟩,⟨true,50478899⟩⟩,
        ⟨⟨false,5350456⟩,⟨false,5370753⟩⟩, ⟨⟨true,576583⟩,⟨true,573613⟩⟩,
        ⟨⟨false,61965⟩,⟨false,62819⟩⟩, ⟨⟨true,7119⟩,⟨true,6504⟩⟩,
        ⟨⟨false,526⟩,⟨false,1111⟩⟩, ⟨⟨true,387⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6398574823242⟩,⟨false,6400176608549⟩⟩, [
        ⟨⟨false,6374406699470⟩,⟨false,6376026911653⟩⟩,
        ⟨⟨true,503351125796⟩,⟨true,502846686885⟩⟩,
        ⟨⟨false,48160103092⟩,⟨false,48233488509⟩⟩, ⟨⟨true,4719802662⟩,⟨true,4710012106⟩⟩,
        ⟨⟨false,482608641⟩,⟨false,483867063⟩⟩, ⟨⟨true,50319405⟩,⟨true,50160457⟩⟩,
        ⟨⟨false,5321577⟩,⟨false,5341832⟩⟩, ⟨⟨true,573059⟩,⟨true,570050⟩⟩,
        ⟨⟨false,61578⟩,⟨false,62479⟩⟩, ⟨⟨true,7090⟩,⟨true,6434⟩⟩,
        ⟨⟨false,506⟩,⟨false,1138⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6398574823242⟩,⟨false,6400176608549⟩⟩,
        ⟨⟨true,505714752678⟩,⟨true,505210549119⟩⟩,
        ⟨⟨false,48402327806⟩,⟨false,48475836796⟩⟩, ⟨⟨true,4745008061⟩,⟨true,4735189767⟩⟩,
        ⟨⟨false,485279997⟩,⟨false,486542916⟩⟩, ⟨⟨true,50606356⟩,⟨true,50446753⟩⟩,
        ⟨⟨false,5352610⟩,⟨false,5372964⟩⟩, ⟨⟨true,576459⟩,⟨true,573438⟩⟩,
        ⟨⟨false,61951⟩,⟨false,62853⟩⟩, ⟨⟨true,7135⟩,⟨true,6472⟩⟩,
        ⟨⟨false,510⟩,⟨false,1143⟩⟩, ⟨⟨true,403⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6413898262704⟩,⟨false,6415504306257⟩⟩, [
        ⟨⟨false,6389678507907⟩,⟨false,6391303034449⟩⟩,
        ⟨⟨true,502099022466⟩,⟨true,501593484386⟩⟩,
        ⟨⟨false,48263053688⟩,⟨false,48336597886⟩⟩, ⟨⟨true,4711313325⟩,⟨true,4701504153⟩⟩,
        ⟨⟨false,483310683⟩,⟨false,484571113⟩⟩, ⟨⟨true,50261204⟩,⟨true,50102008⟩⟩,
        ⟨⟨false,5326394⟩,⟨false,5346718⟩⟩, ⟨⟨true,572680⟩,⟨true,569621⟩⟩,
        ⟨⟨false,61588⟩,⟨false,62537⟩⟩, ⟨⟨true,7106⟩,⟨true,6402⟩⟩,
        ⟨⟨false,490⟩,⟨false,1170⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6413898262704⟩,⟨false,6415504306257⟩⟩,
        ⟨⟨true,504458391791⟩,⟨true,503953090943⟩⟩,
        ⟨⟨false,48505630491⟩,⟨false,48579298345⟩⟩, ⟨⟨true,4736489522⟩,⟨true,4726652590⟩⟩,
        ⟨⟨false,485984468⟩,⟨false,487249397⟩⟩, ⟨⟨true,50547952⟩,⟨true,50388101⟩⟩,
        ⟨⟨false,5357443⟩,⟨false,5377868⟩⟩, ⟨⟨true,576078⟩,⟨true,573005⟩⟩,
        ⟨⟨false,61961⟩,⟨false,62911⟩⟩, ⟨⟨true,7151⟩,⟨true,6440⟩⟩,
        ⟨⟨false,494⟩,⟨false,1175⟩⟩, ⟨⟨true,419⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6423896682601⟩,⟨false,6425505941965⟩⟩, [
        ⟨⟨false,6399629478890⟩,⟨false,6401257260863⟩⟩,
        ⟨⟨true,501129948149⟩,⟨true,500623607132⟩⟩,
        ⟨⟨false,48357619775⟩,⟨false,48431293895⟩⟩, ⟨⟨true,4702066177⟩,⟨true,4692239137⟩⟩,
        ⟨⟨false,484216783⟩,⟨false,485479468⟩⟩, ⟨⟨true,50172258⟩,⟨true,50012747⟩⟩,
        ⟨⟨false,5335124⟩,⟨false,5355526⟩⟩, ⟨⟨true,571842⟩,⟨true,568729⟩⟩,
        ⟨⟨false,61649⟩,⟨false,62646⟩⟩, ⟨⟨true,7122⟩,⟨true,6370⟩⟩,
        ⟨⟨false,474⟩,⟨false,1202⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6423896682601⟩,⟨false,6425505941965⟩⟩,
        ⟨⟨true,503484677575⟩,⟨true,502978575195⟩⟩,
        ⟨⟨false,48600651226⟩,⟨false,48674449127⟩⟩, ⟨⟨true,4727197732⟩,⟨true,4717342896⟩⟩,
        ⟨⟨false,486894961⟩,⟨false,488162151⟩⟩, ⟨⟨true,50458572⟩,⟨true,50298405⟩⟩,
        ⟨⟨false,5366218⟩,⟨false,5386718⟩⟩, ⟨⟨true,575232⟩,⟨true,572109⟩⟩,
        ⟨⟨false,62022⟩,⟨false,63020⟩⟩, ⟨⟨true,7167⟩,⟨true,6408⟩⟩,
        ⟨⟨false,478⟩,⟨false,1207⟩⟩, ⟨⟨true,435⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6430366438749⟩,⟨false,6431978063999⟩⟩, [
        ⟨⟨false,6406058070654⟩,⟨false,6407688244801⟩⟩,
        ⟨⟨true,500404516949⟩,⟨true,499897591785⟩⟩,
        ⟨⟨false,48439606672⟩,⟨false,48513384216⟩⟩, ⟨⟨true,4692785933⟩,⟨true,4682942652⟩⟩,
        ⟨⟨false,485268848⟩,⟨false,486533914⟩⟩, ⟨⟨true,50052820⟩,⟨true,49892946⟩⟩,
        ⟨⟨false,5348685⟩,⟨false,5369177⟩⟩, ⟨⟨true,570320⟩,⟨true,567153⟩⟩,
        ⟨⟨false,61803⟩,⟨false,62848⟩⟩, ⟨⟨true,7126⟩,⟨true,6326⟩⟩,
        ⟨⟨false,458⟩,⟨false,1234⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6430366438749⟩,⟨false,6431978063999⟩⟩,
        ⟨⟨true,502754586783⟩,⟨true,502247901111⟩⟩,
        ⟨⟨false,48683166368⟩,⟨false,48757067869⟩⟩, ⟨⟨true,4717857510⟩,⟨true,4707986380⟩⟩,
        ⟨⟨false,487953848⟩,⟨false,489223424⟩⟩, ⟨⟨true,50338359⟩,⟨true,50177824⟩⟩,
        ⟨⟨false,5379869⟩,⟨false,5400456⟩⟩, ⟨⟨true,573697⟩,⟨true,570522⟩⟩,
        ⟨⟨false,62176⟩,⟨false,63222⟩⟩, ⟨⟨true,7171⟩,⟨true,6364⟩⟩,
        ⟨⟨false,462⟩,⟨false,1239⟩⟩, ⟨⟨true,451⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5076458542548⟩,⟨false,5082571468098⟩⟩, [
        ⟨⟨false,5046641255037⟩,⟨false,5052759222426⟩⟩,
        ⟨⟨true,548097008509⟩,⟨true,547011316562⟩⟩,
        ⟨⟨false,59371133733⟩,⟨false,59535464711⟩⟩, ⟨⟨true,6475566960⟩,⟨true,6452584911⟩⟩,
        ⟨⟨false,702206453⟩,⟨false,705272554⟩⟩, ⟨⟨true,76914100⟩,⟨true,76517557⟩⟩,
        ⟨⟨false,8348599⟩,⟨false,8398798⟩⟩, ⟨⟨true,918309⟩,⟨true,912027⟩⟩,
        ⟨⟨false,99741⟩,⟨false,100546⟩⟩, ⟨⟨true,11040⟩,⟨true,10903⟩⟩,
        ⟨⟨false,1174⟩,⟨false,1236⟩⟩, ⟨⟨true,158⟩,⟨true,106⟩⟩], [
        ⟨⟨false,5076458542548⟩,⟨false,5082571468098⟩⟩,
        ⟨⟨true,551339660066⟩,⟨true,550251949142⟩⟩,
        ⟨⟨false,59723800214⟩,⟨false,59888633985⟩⟩, ⟨⟨true,6514082429⟩,⟨true,6491014332⟩⟩,
        ⟨⟨false,706399414⟩,⟨false,709478352⟩⟩, ⟨⟨true,77373946⟩,⟨true,76975619⟩⟩,
        ⟨⟨false,8398706⟩,⟨false,8449142⟩⟩, ⟨⟨true,923823⟩,⟨true,917515⟩⟩,
        ⟨⟨false,100343⟩,⟨false,101152⟩⟩, ⟨⟨true,11106⟩,⟨true,10970⟩⟩,
        ⟨⟨false,1175⟩,⟨false,1242⟩⟩, ⟨⟨true,160⟩,⟨true,107⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8304755477904⟩,⟨false,8314275617924⟩⟩, [
        ⟨⟨false,8260522575280⟩,⟨false,8270053880578⟩⟩,
        ⟨⟨true,852219337212⟩,⟨true,850555907602⟩⟩,
        ⟨⟨false,88091788168⟩,⟨false,88335339786⟩⟩, ⟨⟨true,9207740193⟩,⟨true,9174883635⟩⟩,
        ⟨⟨false,960691722⟩,⟨false,964923698⟩⟩, ⟨⟨true,101632739⟩,⟨true,101103209⟩⟩,
        ⟨⟨false,10690978⟩,⟨false,10756017⟩⟩, ⟨⟨true,1143490⟩,⟨true,1135550⟩⟩,
        ⟨⟨false,121092⟩,⟨false,122106⟩⟩, ⟨⟨true,13130⟩,⟨true,12923⟩⟩,
        ⟨⟨false,1345⟩,⟨false,1461⟩⟩, ⟨⟨true,202⟩,⟨true,99⟩⟩], [
        ⟨⟨false,8304755477904⟩,⟨false,8314275617924⟩⟩,
        ⟨⟨true,856828993427⟩,⟨true,855162939997⟩⟩,
        ⟨⟨false,88574196787⟩,⟨false,88818422940⟩⟩, ⟨⟨true,9258623477⟩,⟨true,9225653494⟩⟩,
        ⟨⟨false,966060429⟩,⟨false,970308917⟩⟩, ⟨⟨true,102205241⟩,⟨true,101673479⟩⟩,
        ⟨⟨false,10751814⟩,⟨false,10817139⟩⟩, ⟨⟨true,1150037⟩,⟨true,1142065⟩⟩,
        ⟨⟨false,121792⟩,⟨false,122811⟩⟩, ⟨⟨true,13205⟩,⟨true,13001⟩⟩,
        ⟨⟨false,1346⟩,⟨false,1467⟩⟩, ⟨⟨true,204⟩,⟨true,100⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10340648433332⟩,⟨false,10352014598945⟩⟩, [
        ⟨⟨false,10289813914683⟩,⟨false,10301196003385⟩⟩,
        ⟨⟨true,1015725089583⟩,⟨true,1013759998460⟩⟩,
        ⟨⟨false,101250212649⟩,⟨false,101530649859⟩⟩,
        ⟨⟨true,10275277303⟩,⟨true,10238404100⟩⟩, ⟨⟨false,1046857929⟩,⟨false,1051500880⟩⟩,
        ⟨⟨true,108670905⟩,⟨true,108100890⟩⟩, ⟨⟨false,11260566⟩,⟨false,11329522⟩⟩,
        ⟨⟨true,1190343⟩,⟨true,1182003⟩⟩, ⟨⟨false,124869⟩,⟨false,125960⟩⟩,
        ⟨⟨true,13470⟩,⟨true,13212⟩⟩, ⟨⟨false,1345⟩,⟨false,1510⟩⟩, ⟨⟨true,234⟩,⟨true,83⟩⟩], [
        ⟨⟨false,10340648433332⟩,⟨false,10352014598945⟩⟩,
        ⟨⟨true,1020868454862⟩,⟨true,1018900605391⟩⟩,
        ⟨⟨false,101775851669⟩,⟨false,102057017155⟩⟩,
        ⟨⟨true,10329679333⟩,⟨true,10292684790⟩⟩, ⟨⟨false,1052512420⟩,⟨false,1057172818⟩⟩,
        ⟨⟨true,109266822⟩,⟨true,108694476⟩⟩, ⟨⟨false,11323311⟩,⟨false,11392562⟩⟩,
        ⟨⟨true,1197045⟩,⟨true,1188674⟩⟩, ⟨⟨false,125582⟩,⟨false,126680⟩⟩,
        ⟨⟨true,13545⟩,⟨true,13290⟩⟩, ⟨⟨false,1346⟩,⟨false,1516⟩⟩, ⟨⟨true,236⟩,⟨true,84⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11613873675896⟩,⟨false,11626205107080⟩⟩, [
        ⟨⟨false,11560226107636⟩,⟨false,11572576521980⟩⟩,
        ⟨⟨true,1100133641368⟩,⟨true,1098013537656⟩⟩,
        ⟨⟨false,106858699147⟩,⟨false,107155645924⟩⟩,
        ⟨⟨true,10651503113⟩,⟨true,10613103341⟩⟩, ⟨⟨false,1071980212⟩,⟨false,1076754618⟩⟩,
        ⟨⟨true,110371936⟩,⟨true,109791041⟩⟩, ⟨⟨false,11374641⟩,⟨false,11444496⟩⟩,
        ⟨⟨true,1198156⟩,⟨true,1189708⟩⟩, ⟨⟨false,125369⟩,⟨false,126513⟩⟩,
        ⟨⟨true,13531⟩,⟨true,13224⟩⟩, ⟨⟨false,1329⟩,⟨false,1542⟩⟩, ⟨⟨true,266⟩,⟨true,67⟩⟩], [
        ⟨⟨false,11613873675896⟩,⟨false,11626205107080⟩⟩,
        ⟨⟨true,1105464953818⟩,⟨true,1103342083527⟩⟩,
        ⟨⟨false,107396938897⟩,⟨false,107694629086⟩⟩,
        ⟨⟨true,10706754914⟩,⟨true,10668231789⟩⟩, ⟨⟨false,1077691933⟩,⟨false,1082483986⟩⟩,
        ⟨⟨true,110971746⟩,⟨true,110388503⟩⟩, ⟨⟨false,11437648⟩,⟨false,11507802⟩⟩,
        ⟨⟨true,1204878⟩,⟨true,1196397⟩⟩, ⟨⟨false,126083⟩,⟨false,127236⟩⟩,
        ⟨⟨true,13606⟩,⟨true,13302⟩⟩, ⟨⟨false,1330⟩,⟨false,1548⟩⟩, ⟨⟨true,268⟩,⟨true,68⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12403505011869⟩,⟨false,12416317786923⟩⟩, [
        ⟨⟨false,12348775883722⟩,⟨false,12361609340006⟩⟩,
        ⟨⟨true,1141323468839⟩,⟨true,1139124857475⟩⟩,
        ⟨⟨false,109015107130⟩,⟨false,109319055038⟩⟩,
        ⟨⟨true,10765806424⟩,⟨true,10726880510⟩⟩, ⟨⟨false,1078017423⟩,⟨false,1082828347⟩⟩,
        ⟨⟨true,110696452⟩,⟨true,110113113⟩⟩, ⟨⟨false,11391895⟩,⟨false,11461941⟩⟩,
        ⟨⟨true,1199122⟩,⟨true,1190615⟩⟩, ⟨⟨false,125395⟩,⟨false,126589⟩⟩,
        ⟨⟨true,13563⟩,⟨true,13208⟩⟩, ⟨⟨false,1313⟩,⟨false,1574⟩⟩, ⟨⟨true,298⟩,⟨true,51⟩⟩], [
        ⟨⟨false,12403505011869⟩,⟨false,12416317786923⟩⟩,
        ⟨⟨true,1146711836417⟩,⟨true,1144510469079⟩⟩,
        ⟨⟨false,109556374905⟩,⟨false,109861069963⟩⟩,
        ⟨⟨true,10821220203⟩,⟨true,10782170502⟩⟩, ⟨⟨false,1083737810⟩,⟨false,1088566411⟩⟩,
        ⟨⟨true,111296733⟩,⟨true,110711041⟩⟩, ⟨⟨false,11454929⟩,⟨false,11525272⟩⟩,
        ⟨⟨true,1205844⟩,⟨true,1197305⟩⟩, ⟨⟨false,126109⟩,⟨false,127312⟩⟩,
        ⟨⟨true,13638⟩,⟨true,13286⟩⟩, ⟨⟨false,1314⟩,⟨false,1580⟩⟩, ⟨⟨true,300⟩,⟨true,52⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12889142654100⟩,⟨false,12902179357958⟩⟩, [
        ⟨⟨false,12834060241629⟩,⟨false,12847118434733⟩⟩,
        ⟨⟨true,1159741107675⟩,⟨true,1157503052922⟩⟩,
        ⟨⟨false,109719228539⟩,⟨false,110025919866⟩⟩,
        ⟨⟨true,10793237337⟩,⟨true,10754155557⟩⟩, ⟨⟨false,1079084871⟩,⟨false,1083903938⟩⟩,
        ⟨⟨true,110739048⟩,⟨true,110155274⟩⟩, ⟨⟨false,11393553⟩,⟨false,11463664⟩⟩,
        ⟨⟨true,1199214⟩,⟨true,1190659⟩⟩, ⟨⟨false,125379⟩,⟨false,126621⟩⟩,
        ⟨⟨true,13595⟩,⟨true,13192⟩⟩, ⟨⟨false,1297⟩,⟨false,1606⟩⟩, ⟨⟨true,330⟩,⟨true,35⟩⟩], [
        ⟨⟨false,12889142654100⟩,⟨false,12902179357958⟩⟩,
        ⟨⟨true,1165143153978⟩,⟨true,1162902349301⟩⟩,
        ⟨⟨false,110261031885⟩,⟨false,110568471150⟩⟩,
        ⟨⟨true,10848672351⟩,⟨true,10809466711⟩⟩, ⟨⟨false,1084806100⟩,⟨false,1089642847⟩⟩,
        ⟨⟨true,111339363⟩,⟨true,110753235⟩⟩, ⟨⟨false,11456590⟩,⟨false,11526997⟩⟩,
        ⟨⟨true,1205936⟩,⟨true,1197349⟩⟩, ⟨⟨false,126093⟩,⟨false,127344⟩⟩,
        ⟨⟨true,13670⟩,⟨true,13270⟩⟩, ⟨⟨false,1298⟩,⟨false,1612⟩⟩, ⟨⟨true,332⟩,⟨true,36⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13185331801164⟩,⟨false,13198461121171⟩⟩, [
        ⟨⟨false,13130164534788⟩,⟨false,13143315650275⟩⟩,
        ⟨⟨true,1166727469103⟩,⟨true,1164469514784⟩⟩,
        ⟨⟨false,109888137115⟩,⟨false,110195760740⟩⟩,
        ⟨⟨true,10797478193⟩,⟨true,10758361455⟩⟩, ⟨⟨false,1079192020⟩,⟨false,1084012320⟩⟩,
        ⟨⟨true,110741893⟩,⟨true,110158039⟩⟩, ⟨⟨false,11393603⟩,⟨false,11463764⟩⟩,
        ⟨⟨true,1199246⟩,⟨true,1190643⟩⟩, ⟨⟨false,125363⟩,⟨false,126653⟩⟩,
        ⟨⟨true,13627⟩,⟨true,13176⟩⟩, ⟨⟨false,1281⟩,⟨false,1638⟩⟩, ⟨⟨true,362⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13185331801164⟩,⟨false,13198461121171⟩⟩,
        ⟨⟨true,1172131626711⟩,⟨true,1169870923917⟩⟩,
        ⟨⟨false,110429994288⟩,⟨false,110738365983⟩⟩,
        ⟨⟨true,10852914615⟩,⟨true,10813674006⟩⟩, ⟨⟨false,1084913285⟩,⟨false,1089751269⟩⟩,
        ⟨⟨true,111342209⟩,⟨true,110756001⟩⟩, ⟨⟨false,11456640⟩,⟨false,11527098⟩⟩,
        ⟨⟨true,1205968⟩,⟨true,1197333⟩⟩, ⟨⟨false,126077⟩,⟨false,127376⟩⟩,
        ⟨⟨true,13702⟩,⟨true,13254⟩⟩, ⟨⟨false,1282⟩,⟨false,1644⟩⟩, ⟨⟨true,364⟩,⟨true,20⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13364472709109⟩,⟨false,13377631470983⟩⟩, [
        ⟨⟨false,13309296403203⟩,⟨false,13322477023805⟩⟩,
        ⟨⟨true,1168368549796⟩,⟨true,1166100319690⟩⟩,
        ⟨⟨false,109906045703⟩,⟨false,110213882433⟩⟩,
        ⟨⟨true,10797698543⟩,⟨true,10758577939⟩⟩, ⟨⟨false,1079194768⟩,⟨false,1084015173⟩⟩,
        ⟨⟨true,110741957⟩,⟨true,110158055⟩⟩, ⟨⟨false,11393587⟩,⟨false,11463796⟩⟩,
        ⟨⟨true,1199278⟩,⟨true,1190627⟩⟩, ⟨⟨false,125347⟩,⟨false,126685⟩⟩,
        ⟨⟨true,13659⟩,⟨true,13160⟩⟩, ⟨⟨false,1265⟩,⟨false,1670⟩⟩, ⟨⟨true,394⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13364472709109⟩,⟨false,13377631470983⟩⟩,
        ⟨⟨true,1173772816615⟩,⟨true,1171501838035⟩⟩,
        ⟨⟨false,110447904270⟩,⟨false,110756489083⟩⟩,
        ⟨⟨true,10853134983⟩,⟨true,10813890510⟩⟩, ⟨⟨false,1084916033⟩,⟨false,1089754122⟩⟩,
        ⟨⟨true,111342273⟩,⟨true,110756017⟩⟩, ⟨⟨false,11456624⟩,⟨false,11527130⟩⟩,
        ⟨⟨true,1206000⟩,⟨true,1197317⟩⟩, ⟨⟨false,126061⟩,⟨false,127408⟩⟩,
        ⟨⟨true,13734⟩,⟨true,13238⟩⟩, ⟨⟨false,1266⟩,⟨false,1676⟩⟩, ⟨⟨true,396⟩,⟨true,4⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13471910991300⟩,⟨false,13485086410647⟩⟩, [
        ⟨⟨false,13416732190052⟩,⟨false,13429929493932⟩⟩,
        ⟨⟨true,1167794342217⟩,⟨true,1165520142601⟩⟩,
        ⟨⟨false,109910974599⟩,⟨false,110218883096⟩⟩,
        ⟨⟨true,10797650946⟩,⟨true,10758529323⟩⟩, ⟨⟨false,1079195244⟩,⟨false,1084015707⟩⟩,
        ⟨⟨true,110741972⟩,⟨true,110158022⟩⟩, ⟨⟨false,11393571⟩,⟨false,11463828⟩⟩,
        ⟨⟨true,1199295⟩,⟨true,1190596⟩⟩, ⟨⟨false,125331⟩,⟨false,126717⟩⟩,
        ⟨⟨true,13676⟩,⟨true,13129⟩⟩, ⟨⟨false,1249⟩,⟨false,1702⟩⟩, ⟨⟨true,411⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13471910991300⟩,⟨false,13485086410647⟩⟩,
        ⟨⟨true,1173198584871⟩,⟨true,1170921637005⟩⟩,
        ⟨⟨false,110452833416⟩,⟨false,110761489998⟩⟩,
        ⟨⟨true,10853087383⟩,⟨true,10813841890⟩⟩, ⟨⟨false,1084916509⟩,⟨false,1089754656⟩⟩,
        ⟨⟨true,111342288⟩,⟨true,110755984⟩⟩, ⟨⟨false,11456608⟩,⟨false,11527162⟩⟩,
        ⟨⟨true,1206017⟩,⟨true,1197286⟩⟩, ⟨⟨false,126045⟩,⟨false,127440⟩⟩,
        ⟨⟨true,13751⟩,⟨true,13207⟩⟩, ⟨⟨false,1250⟩,⟨false,1708⟩⟩, ⟨⟨true,413⟩,⟨false,27⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13535804363432⟩,⟨false,13548999797557⟩⟩, [
        ⟨⟨false,13480612247136⟩,⟨false,13493829633556⟩⟩,
        ⟨⟨true,1166521464382⟩,⟨true,1164243264081⟩⟩,
        ⟨⟨false,109937459292⟩,⟨false,110245516639⟩⟩,
        ⟨⟨true,10797077822⟩,⟨true,10757951401⟩⟩, ⟨⟨false,1079208065⟩,⟨false,1084028705⟩⟩,
        ⟨⟨true,110741700⟩,⟨true,110157698⟩⟩, ⟨⟨false,11393557⟩,⟨false,11463862⟩⟩,
        ⟨⟨true,1199311⟩,⟨true,1190564⟩⟩, ⟨⟨false,125315⟩,⟨false,126749⟩⟩,
        ⟨⟨true,13692⟩,⟨true,13097⟩⟩, ⟨⟨false,1233⟩,⟨false,1734⟩⟩, ⟨⟨true,427⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13535804363432⟩,⟨false,13548999797557⟩⟩,
        ⟨⟨true,1171925418856⟩,⟨true,1169644471075⟩⟩,
        ⟨⟨false,110479324567⟩,⟨false,110788129995⟩⟩,
        ⟨⟨true,10852514110⟩,⟨true,10813263814⟩⟩, ⟨⟨false,1084929336⟩,⟨false,1089767659⟩⟩,
        ⟨⟨true,111342016⟩,⟨true,110755660⟩⟩, ⟨⟨false,11456594⟩,⟨false,11527196⟩⟩,
        ⟨⟨true,1206033⟩,⟨true,1197254⟩⟩, ⟨⟨false,126029⟩,⟨false,127472⟩⟩,
        ⟨⟨true,13767⟩,⟨true,13175⟩⟩, ⟨⟨false,1234⟩,⟨false,1740⟩⟩, ⟨⟨true,429⟩,⟨false,59⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13573485191825⟩,⟨false,13586698558482⟩⟩, [
        ⟨⟨false,13518270134615⟩,⟨false,13531505523243⟩⟩,
        ⟨⟨true,1165219051984⟩,⟨true,1162938053540⟩⟩,
        ⟨⟨false,109983168820⟩,⟨false,110291401982⟩⟩,
        ⟨⟨true,10795450316⟩,⟨true,10756315020⟩⟩, ⟨⟨false,1079266797⟩,⟨false,1084087895⟩⟩,
        ⟨⟨true,110739577⟩,⟨true,110155507⟩⟩, ⟨⟨false,11393613⟩,⟨false,11463967⟩⟩,
        ⟨⟨true,1199327⟩,⟨true,1190532⟩⟩, ⟨⟨false,125299⟩,⟨false,126781⟩⟩,
        ⟨⟨true,13708⟩,⟨true,13065⟩⟩, ⟨⟨false,1217⟩,⟨false,1766⟩⟩, ⟨⟨true,443⟩,⟨false,92⟩⟩], [
        ⟨⟨false,13573485191825⟩,⟨false,13586698558482⟩⟩,
        ⟨⟨true,1170622189702⟩,⟨true,1168338444816⟩⟩,
        ⟨⟨false,110525063584⟩,⟨false,110834044832⟩⟩,
        ⟨⟨true,10850885524⟩,⟨true,10811626354⟩⟩, ⟨⟨false,1084988109⟩,⟨false,1089826890⟩⟩,
        ⟨⟨true,111339891⟩,⟨true,110753468⟩⟩, ⟨⟨false,11456650⟩,⟨false,11527301⟩⟩,
        ⟨⟨true,1206049⟩,⟨true,1197222⟩⟩, ⟨⟨false,126013⟩,⟨false,127504⟩⟩,
        ⟨⟨true,13783⟩,⟨true,13143⟩⟩, ⟨⟨false,1218⟩,⟨false,1772⟩⟩, ⟨⟨true,445⟩,⟨false,91⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13595522216171⟩,⟨false,13608749752727⟩⟩, [
        ⟨⟨false,13540280105543⟩,⟨false,13553529718843⟩⟩,
        ⟨⟨true,1164133475052⟩,⟨true,1161850477248⟩⟩,
        ⟨⟨false,110037101769⟩,⟨false,110345504997⟩⟩,
        ⟨⟨true,10792751215⟩,⟨true,10753604014⟩⟩, ⟨⟨false,1079402830⟩,⟨false,1084224734⟩⟩,
        ⟨⟨true,110732693⟩,⟨true,110148529⟩⟩, ⟨⟨false,11393942⟩,⟨false,11464346⟩⟩,
        ⟨⟨true,1199333⟩,⟨true,1190490⟩⟩, ⟨⟨false,125283⟩,⟨false,126813⟩⟩,
        ⟨⟨true,13724⟩,⟨true,13033⟩⟩, ⟨⟨false,1201⟩,⟨false,1798⟩⟩, ⟨⟨true,459⟩,⟨false,124⟩⟩], [
        ⟨⟨false,13595522216171⟩,⟨false,13608749752727⟩⟩,
        ⟨⟨true,1169535258924⟩,⟨true,1167249515589⟩⟩,
        ⟨⟨false,110579064777⟩,⟨false,110888216128⟩⟩,
        ⟨⟨true,10848182958⟩,⟨true,10808911879⟩⟩, ⟨⟨false,1085124318⟩,⟨false,1089963905⟩⟩,
        ⟨⟨true,111333001⟩,⟨true,110746482⟩⟩, ⟨⟨false,11456979⟩,⟨false,11527681⟩⟩,
        ⟨⟨true,1206055⟩,⟨true,1197180⟩⟩, ⟨⟨false,125997⟩,⟨false,127536⟩⟩,
        ⟨⟨true,13799⟩,⟨true,13111⟩⟩, ⟨⟨false,1202⟩,⟨false,1804⟩⟩, ⟨⟨true,461⟩,⟨false,123⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13608302877803⟩,⟨false,13621540824844⟩⟩, [
        ⟨⟨false,13553034339369⟩,⟨false,13566294399559⟩⟩,
        ⟨⟨true,1163315486911⟩,⟨true,1161031033681⟩⟩,
        ⟨⟨false,110089790656⟩,⟨false,110398343503⟩⟩,
        ⟨⟨true,10789342486⟩,⟨true,10750182003⟩⟩, ⟨⟨false,1079624308⟩,⟨false,1084447335⟩⟩,
        ⟨⟨true,110718262⟩,⟨true,110133965⟩⟩, ⟨⟨false,11394866⟩,⟨false,11465324⟩⟩,
        ⟨⟨true,1199295⟩,⟨true,1190403⟩⟩, ⟨⟨false,125267⟩,⟨false,126845⟩⟩,
        ⟨⟨true,13740⟩,⟨true,13001⟩⟩, ⟨⟨false,1185⟩,⟨false,1830⟩⟩, ⟨⟨true,475⟩,⟨false,156⟩⟩], [
        ⟨⟨false,13608302877803⟩,⟨false,13621540824844⟩⟩,
        ⟨⟨true,1168715560987⟩,⟨true,1166428362832⟩⟩,
        ⟨⟨false,110631864762⟩,⟨false,110941165813⟩⟩,
        ⟨⟨true,10844766978⟩,⟨true,10805482606⟩⟩, ⟨⟨false,1085346270⟩,⟨false,1090186984⟩⟩,
        ⟨⟨true,111318538⟩,⟨true,110731888⟩⟩, ⟨⟨false,11457905⟩,⟨false,11528660⟩⟩,
        ⟨⟨true,1206017⟩,⟨true,1197092⟩⟩, ⟨⟨false,125981⟩,⟨false,127568⟩⟩,
        ⟨⟨true,13815⟩,⟨true,13079⟩⟩, ⟨⟨false,1186⟩,⟨false,1836⟩⟩, ⟨⟨true,477⟩,⟨false,155⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13615653457614⟩,⟨false,13628898685741⟩⟩, [
        ⟨⟨false,13560361896509⟩,⟨false,13573629258425⟩⟩,
        ⟨⟨true,1162736444513⟩,⟨true,1160450934904⟩⟩,
        ⟨⟨false,110135680429⟩,⟨false,110444357348⟩⟩,
        ⟨⟨true,10785695117⟩,⟨true,10746521402⟩⟩, ⟨⟨false,1079915043⟩,⟨false,1084739409⟩⟩,
        ⟨⟨true,110695040⟩,⟨true,110110572⟩⟩, ⟨⟨false,11396705⟩,⟨false,11467223⟩⟩,
        ⟨⟨true,1199169⟩,⟨true,1190229⟩⟩, ⟨⟨false,125254⟩,⟨false,126880⟩⟩,
        ⟨⟨true,13756⟩,⟨true,12969⟩⟩, ⟨⟨false,1169⟩,⟨false,1862⟩⟩, ⟨⟨true,491⟩,⟨false,188⟩⟩], [
        ⟨⟨false,13615653457614⟩,⟨false,13628898685741⟩⟩,
        ⟨⟨true,1168134688658⟩,⟨true,1165846434176⟩⟩,
        ⟨⟨false,110677900405⟩,⟨false,110987325661⟩⟩,
        ⟨⟨true,10841107946⟩,⟨true,10801810324⟩⟩, ⟨⟨false,1085637938⟩,⟨false,1090479997⟩⟩,
        ⟨⟨true,111295241⟩,⟨true,110708419⟩⟩, ⟨⟨false,11459753⟩,⟨false,11530564⟩⟩,
        ⟨⟨true,1205891⟩,⟨true,1196917⟩⟩, ⟨⟨false,125968⟩,⟨false,127603⟩⟩,
        ⟨⟨true,13831⟩,⟨true,13047⟩⟩, ⟨⟨false,1170⟩,⟨false,1868⟩⟩, ⟨⟨true,493⟩,⟨false,187⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13619845809532⟩,⟨false,13633095946883⟩⟩, [
        ⟨⟨false,13564535705145⟩,⟨false,13577807985754⟩⟩,
        ⟨⟨true,1162344166568⟩,⟨true,1160057904379⟩⟩,
        ⟨⟨false,110172625351⟩,⟨false,110481401199⟩⟩,
        ⟨⟨true,10782208477⟩,⟨true,10743022541⟩⟩, ⟨⟨false,1080244767⟩,⟨false,1085070584⟩⟩,
        ⟨⟨true,110663813⟩,⟨true,110079141⟩⟩, ⟨⟨false,11399649⟩,⟨false,11470232⟩⟩,
        ⟨⟨true,1198911⟩,⟨true,1189921⟩⟩, ⟨⟨false,125258⟩,⟨false,126932⟩⟩,
        ⟨⟨true,13772⟩,⟨true,12937⟩⟩, ⟨⟨false,1153⟩,⟨false,1894⟩⟩, ⟨⟨true,507⟩,⟨false,220⟩⟩], [
        ⟨⟨false,13619845809532⟩,⟨false,13633095946883⟩⟩,
        ⟨⟨true,1167740660646⟩,⟨true,1165451653126⟩⟩,
        ⟨⟨false,110715010838⟩,⟨false,111024535201⟩⟩,
        ⟨⟨true,10837605619⟩,⟨true,10798295748⟩⟩, ⟨⟨false,1085969153⟩,⟨false,1090812666⟩⟩,
        ⟨⟨true,111263871⟩,⟨true,110676845⟩⟩, ⟨⟨false,11462711⟩,⟨false,11533587⟩⟩,
        ⟨⟨true,1205631⟩,⟨true,1196607⟩⟩, ⟨⟨false,125972⟩,⟨false,127655⟩⟩,
        ⟨⟨true,13847⟩,⟨true,13015⟩⟩, ⟨⟨false,1154⟩,⟨false,1900⟩⟩, ⟨⟨true,509⟩,⟨false,219⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13622216974323⟩,⟨false,13635470326738⟩⟩, [
        ⟨⟨false,13566892777430⟩,⟨false,13580168275602⟩⟩,
        ⟨⟨true,1162087191336⟩,⟨true,1159800404316⟩⟩,
        ⟨⟨false,110200685170⟩,⟨false,110509537708⟩⟩,
        ⟨⟨true,10779139815⟩,⟨true,10739943235⟩⟩, ⟨⟨false,1080580871⟩,⟨false,1085408135⟩⟩,
        ⟨⟨true,110626963⟩,⟨true,110042060⟩⟩, ⟨⟨false,11403675⟩,⟨false,11474332⟩⟩,
        ⟨⟨true,1198490⟩,⟨true,1189446⟩⟩, ⟨⟨false,125283⟩,⟨false,127005⟩⟩,
        ⟨⟨true,13788⟩,⟨true,12905⟩⟩, ⟨⟨false,1137⟩,⟨false,1926⟩⟩, ⟨⟨true,523⟩,⟨false,252⟩⟩], [
        ⟨⟨false,13622216974323⟩,⟨false,13635470326738⟩⟩,
        ⟨⟨true,1167482144195⟩,⟨true,1165192611041⟩⟩,
        ⟨⟨false,110743239478⟩,⟨false,111052840733⟩⟩,
        ⟨⟨true,10834518436⟩,⟨true,10795197884⟩⟩, ⟨⟨false,1086307292⟩,⟨false,1091152256⟩⟩,
        ⟨⟨true,111226798⟩,⟨true,110639541⟩⟩, ⟨⟨false,11466765⟩,⟨false,11537709⟩⟩,
        ⟨⟨true,1205205⟩,⟨true,1196132⟩⟩, ⟨⟨false,125997⟩,⟨false,127728⟩⟩,
        ⟨⟨true,13863⟩,⟨true,12983⟩⟩, ⟨⟨false,1138⟩,⟨false,1932⟩⟩, ⟨⟨true,525⟩,⟨false,251⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,706828903570⟩,⟨false,716645971676⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,706828903570⟩,⟨false,716645971676⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z92B0
